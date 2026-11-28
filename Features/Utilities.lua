local _, ns = ...

local L = ns.L

local bit_band = bit.band
local string_find = string.find

--------------------------------------------------------------------------------
-- Colors
--------------------------------------------------------------------------------

local COLORS = {}
for key, hex in pairs(ns.PALETTE) do
	COLORS[key] = "|cff" .. hex
end

function ns.GetColor(key)
	return COLORS[key] or COLORS.TEXT
end

local CLASS_COLORS = {}
for class, hex in pairs(ns.CLASS_COLORS) do
	CLASS_COLORS[class] = "|cff" .. hex
end

-- A plain find, not sub(): this runs on every combat-log line and sub() would allocate a string each time.
function ns.IsPlayerGUID(guid)
	return type(guid) == "string" and string_find(guid, "Player", 1, true) == 1
end

-- A pet's guid carries no class, so a pet is colored by the class of the ability it cast (Growl is a hunter's, Torment a warlock's).
function ns.GetClassColor(guid, class)
	if ns.IsPlayerGUID(guid) then
		local _, guidClass = GetPlayerInfoByGUID(guid)
		local color = guidClass and CLASS_COLORS[guidClass]
		if color then
			return color
		end
	end
	return (class and CLASS_COLORS[class]) or COLORS.MUTED
end

--------------------------------------------------------------------------------
-- Spell API Shims
--------------------------------------------------------------------------------

-- Era hands back a bare spell name where a link belongs: test the SHAPE of the answer and rebuild the link from the id.
local function AsSpellLink(answer, spellId)
	if type(answer) == "string" and answer:find("|Hspell:", 1, true) then
		return answer
	end
	local name = (type(answer) == "string" and answer ~= "") and answer or ns.GetSpellNameAndIcon(spellId)
	if not name then
		return nil
	end
	return "|cff" .. ns.SPELL_LINK_COLOR .. "|Hspell:" .. spellId .. ":0|h[" .. name .. "]|h|r"
end

local function GetSpellLink(spellId)
	return AsSpellLink(C_Spell.GetSpellLink(spellId), spellId)
end

function ns.GetSpellNameAndIcon(spellId)
	local info = C_Spell.GetSpellInfo(spellId)
	if not info then
		return nil
	end
	return info.name, info.iconID
end

--[[
    A zero id counts as none: Era reports a SPELL_INTERRUPT's interrupted spell
    as 0, which printed a literal "[0]". The log's name covers an id this client
    never cached. unknownText stands in for a spell with neither (sent lines pass
    the other players' language).
]]
function ns.GetSpellDisplay(spellId, fallbackName, unknownText)
	local known = spellId and spellId ~= 0
	if known then
		local link = GetSpellLink(spellId)
		if link then
			return link
		end
	end
	local name = (known and ns.GetSpellNameAndIcon(spellId)) or fallbackName
	if name and name ~= "" then
		return "[" .. name .. "]"
	end
	return unknownText or L["UNKNOWN_SPELL"]
end

--------------------------------------------------------------------------------
-- Tooltip Text
--------------------------------------------------------------------------------

--[[
    kind is "item" or "spell". C_TooltipInfo where the client ships the ByID
    getters (WoW Forever); elsewhere a hidden scan tooltip (Era, TBC Anniversary).
    A read can throw on an odd id, so callers protect it. Diagnostics is the only
    reader.
]]
local SCAN_TOOLTIP_NAME = "ControlFreakScanTooltip"
local TOOLTIP_DATA_GETTERS = C_TooltipInfo
	and C_TooltipInfo.GetItemByID
	and C_TooltipInfo.GetSpellByID
	and { item = C_TooltipInfo.GetItemByID, spell = C_TooltipInfo.GetSpellByID }
local scanTooltip

local function PlainText(text)
	if type(text) ~= "string" then
		return nil
	end
	return (text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|cn[^:]*:", ""):gsub("|r", ""))
end

local function JoinTooltipLine(left, right)
	left = PlainText(left) or ""
	right = PlainText(right)
	if right and right ~= "" then
		return left .. " >> " .. right
	end
	return left
end

local function ReadTooltipData(kind, id)
	local lines = {}
	local data = TOOLTIP_DATA_GETTERS[kind](id)
	for _, line in ipairs(data and data.lines or {}) do
		lines[#lines + 1] = JoinTooltipLine(line.leftText, line.rightText)
	end
	return lines
end

local function ReadScanTooltip(kind, id)
	if not scanTooltip then
		scanTooltip = CreateFrame("GameTooltip", SCAN_TOOLTIP_NAME, nil, "GameTooltipTemplate")
	end
	scanTooltip:SetOwner(WorldFrame, "ANCHOR_NONE")
	scanTooltip:ClearLines()
	scanTooltip:SetHyperlink(kind .. ":" .. id)
	local lines = {}
	for index = 1, scanTooltip:NumLines() do
		local left = _G[SCAN_TOOLTIP_NAME .. "TextLeft" .. index]
		local right = _G[SCAN_TOOLTIP_NAME .. "TextRight" .. index]
		lines[#lines + 1] = JoinTooltipLine(left and left:GetText(), right and right:IsShown() and right:GetText())
	end
	scanTooltip:Hide()
	return lines
end

ns.GetTooltipLines = TOOLTIP_DATA_GETTERS and ReadTooltipData or ReadScanTooltip

-- WoW Forever ships C_Item.GetItemStats; Era and TBC Anniversary have only the legacy global, which returns the same table. Diagnostics is the only reader.
ns.GetItemStats = C_Item.GetItemStats or GetItemStats

--------------------------------------------------------------------------------
-- Formatting
--------------------------------------------------------------------------------

function ns:FormatCommaNumber(number)
	return (tostring(number):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
end

--------------------------------------------------------------------------------
-- Names
--------------------------------------------------------------------------------

-- unknownText, when given, stands in for a missing name: a sent line passes it in the language other players read.
function ns.ShortName(name, unknownText)
	if not name then
		return unknownText or L["UNKNOWN_SOURCE"]
	end
	return Ambiguate(name, "short")
end

--------------------------------------------------------------------------------
-- Combat Log Flags
--------------------------------------------------------------------------------

-- Affiliation runs MINE 1, PARTY 2, RAID 4, OUTSIDER 8, so below OUTSIDER is us or our group. Flags beat UnitInParty/UnitInRaid: no API call, and correct for pets.
function ns.IsGroupSource(sourceFlags)
	if not sourceFlags then
		return false
	end
	return bit_band(sourceFlags, COMBATLOG_OBJECT_AFFILIATION_MASK) < COMBATLOG_OBJECT_AFFILIATION_OUTSIDER
end

function ns.IsPetSource(sourceFlags)
	if not sourceFlags then
		return false
	end
	if bit_band(sourceFlags, COMBATLOG_OBJECT_TYPE_PET) ~= 0 then
		return true
	end
	return bit_band(sourceFlags, COMBATLOG_OBJECT_TYPE_GUARDIAN) ~= 0
end

-- MINE covers the player's own pet too, so the pet case needs no handling.
function ns.IsMineSource(sourceFlags)
	if not sourceFlags then
		return false
	end
	return bit_band(sourceFlags, COMBATLOG_OBJECT_AFFILIATION_MASK) == COMBATLOG_OBJECT_AFFILIATION_MINE
end

--------------------------------------------------------------------------------
-- Group Lookups
--------------------------------------------------------------------------------

-- Built once: a group walk on a combat path indexes these rather than allocating a token per member.
local UNIT_TOKENS = { raid = {}, party = {}, raidpet = {}, partypet = {}, raidTarget = {}, partyTarget = {} }
for index = 1, 40 do
	UNIT_TOKENS.raid[index] = "raid" .. index
	UNIT_TOKENS.raidpet[index] = "raidpet" .. index
	UNIT_TOKENS.raidTarget[index] = "raid" .. index .. "target"
end
for index = 1, 4 do
	UNIT_TOKENS.party[index] = "party" .. index
	UNIT_TOKENS.partypet[index] = "partypet" .. index
	UNIT_TOKENS.partyTarget[index] = "party" .. index .. "target"
end
ns.UNIT_TOKENS = UNIT_TOKENS

--[[
    In a raid only the Main Tank assignment counts (maintainer's rule): the
    group finder's TANK role is a dungeon-queue tag that sticks to the character,
    so a healer who last queued as a tank would have their death reported as
    "Tank Down!". A raid with nobody assigned has no tank, and every tab gated on
    one stays quiet until somebody assigns it. In a party the TANK role is the
    only signal. Main Assist is deliberately not one (kill-order lead).
    UnitGroupRolesAssigned is guarded by availability, so a client without the
    group finder falls back to the assignment alone.
]]
local HAS_ROLES = type(UnitGroupRolesAssigned) == "function"

function ns.IsUnitTank(unit)
	if GetPartyAssignment("MAINTANK", unit) then
		return true
	end
	if IsInRaid() then
		return false
	end
	if HAS_ROLES and UnitGroupRolesAssigned(unit) == "TANK" then
		return true
	end
	return false
end

function ns.IsPlayerTank()
	return ns.IsUnitTank("player")
end

-- Thinner than the tank half: no raid assignment exists for healing, so the group finder's role is the only signal and counts in a raid too. No role set means not a healer.
function ns.IsPlayerHealer()
	return HAS_ROLES and UnitGroupRolesAssigned("player") == "HEALER"
end

-- Players only: pet tokens aren't walked, so a dying pet answers nil. "player" is checked first because the loops never contain it (raid1..N do in a raid, party1..4 don't).
function ns.FindGroupUnit(guid)
	if not guid then
		return nil
	end

	if UnitGUID("player") == guid then
		return "player"
	end

	local tokens, count
	if IsInRaid() then
		tokens, count = UNIT_TOKENS.raid, GetNumGroupMembers()
	elseif IsInGroup() then
		tokens, count = UNIT_TOKENS.party, 4
	else
		return nil
	end

	for index = 1, count do
		local unit = tokens[index]
		if UnitGUID(unit) == guid then
			return unit
		end
	end

	return nil
end

--[[
    The client's own class names, not our locale files: a translation of our own
    could disagree with the tooltip beside it. Falls back to the token. The Tank
    Deaths panel sorts its class rows on this, so the list is alphabetical in
    every language.
    sex 3 (UnitSex, GetPlayerInfoByGUID) reads the female table, which differs in
    deDE, esES, esMX, frFR, ptBR and ruRU; anything else reads the male one. The
    female column is blank in enUS and itIT, so blank falls through to male.
]]
local function NonBlank(names, class)
	local name = names and names[class]
	if name and name ~= "" then
		return name
	end
	return nil
end

function ns.ClassName(class, sex)
	return (sex == 3 and NonBlank(LOCALIZED_CLASS_NAMES_FEMALE, class))
		or NonBlank(LOCALIZED_CLASS_NAMES_MALE, class)
		or class
end

--[[
    Alive is the load-bearing word: a dead tank is when a pet holding a mob is
    doing the group a favor, so a gated feature must go quiet then. Answered once
    per frame: it walks the raid with several API calls per member, and the
    answer can't change within one timestamp.
]]
local groupHasTankFrame, groupHasTankAnswer

function ns.GroupHasTank()
	local now = GetTime()
	if groupHasTankFrame == now then
		return groupHasTankAnswer
	end

	local answer = false
	if ns.IsUnitTank("player") and not UnitIsDeadOrGhost("player") then
		answer = true
	else
		local tokens, count
		if IsInRaid() then
			tokens, count = UNIT_TOKENS.raid, GetNumGroupMembers()
		elseif IsInGroup() then
			tokens, count = UNIT_TOKENS.party, 4
		end

		if tokens then
			for index = 1, count do
				local unit = tokens[index]
				if ns.IsUnitTank(unit) and UnitIsConnected(unit) and not UnitIsDeadOrGhost(unit) then
					answer = true
					break
				end
			end
		end
	end

	groupHasTankFrame, groupHasTankAnswer = now, answer
	return answer
end

-- The walk is ns.FindGroupUnit's, so the two can't disagree about who is in the group.
function ns.FindTankUnit(guid)
	local unit = ns.FindGroupUnit(guid)
	if unit and ns.IsUnitTank(unit) then
		return unit
	end
	return nil
end

--------------------------------------------------------------------------------
-- Choices
--------------------------------------------------------------------------------

--[[
    A stored value its list no longer offers resolves to the default. Read by the
    dropdown AND the code acting on it, so they can't disagree: trimming 15s off
    the cooldown ladder would otherwise leave a blank dropdown still waiting 15.
]]
function ns.ResolveChoice(value, ladder, default)
	for _, seconds in ipairs(ladder) do
		if value == seconds then
			return value
		end
	end
	return default
end

local ADDON_NAME, ns = ...

local L = ns.L
local GetColor = ns.GetColor

local LibSharedMedia = LibStub("LibSharedMedia-3.0")

local string_byte = string.byte
local string_format = string.format
local string_gsub = string.gsub
local string_sub = string.sub
local unpack = unpack

--------------------------------------------------------------------------------
-- Sound Registration
--------------------------------------------------------------------------------

for _, row in ipairs(ns.SOUNDS) do
	local name, file = ns.SOUND_NAMES[row[1]], row[2]
	LibSharedMedia:Register("sound", name, "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Sounds\\" .. file)
end

function ns:PlayAlertSound(soundName)
	if not soundName or soundName == "" or soundName == ns.SOUND_NONE then
		return
	end
	local file = LibSharedMedia:Fetch("sound", soundName, true)
	if file then
		PlaySoundFile(file, "Master")
	end
end

--------------------------------------------------------------------------------
-- Player Prints
--------------------------------------------------------------------------------

function ns:PrintMessage(message)
	print(
		GetColor("INFO")
			.. L["ADDON_TITLE"]
			.. "|r "
			.. GetColor("SEPARATOR")
			.. "//"
			.. "|r "
			.. GetColor("TEXT")
			.. message
			.. "|r"
	)
end

-- A brand suffix follows the sentence, so its closing period goes. 。 is the same mark for zhCN and zhTW.
local function TrimClosingPeriod(body)
	local trimmed = string_gsub(body, "%.$", "")
	trimmed = string_gsub(trimmed, "。$", "")
	return trimmed
end

-- Branded as a suffix so the body's raid-icon mark reads as the only target; the options panel's print-only Example is this exact string.
function ns.BuildAlertLine(body)
	return TrimClosingPeriod(body)
		.. " "
		.. GetColor("SEPARATOR")
		.. "//"
		.. "|r "
		.. GetColor("INFO")
		.. L["ADDON_TITLE"]
		.. "|r"
end

function ns:PrintAlert(body)
	print(ns.BuildAlertLine(body))
end

function ns:PrintWelcome()
	if not ns.db.profile.showWelcome then
		return
	end
	ns:PrintMessage(string_format(L["CHAT_LOADED"], ns.Version))
end

--------------------------------------------------------------------------------
-- Raid Icons
--------------------------------------------------------------------------------

-- Texture escapes are for local prints only; they don't survive SendChatMessage, so sent chat uses the {rtN} token.
local RAID_ICON_TEXTURES = {}
local RAID_ICON_TOKENS = {}
for index, texture in ipairs(ns.RAID_ICONS) do
	RAID_ICON_TEXTURES[index] = "|T" .. texture .. ":0|t"
	RAID_ICON_TOKENS[index] = "{rt" .. index .. "}"
end

function ns.GetRaidIconTexture(index)
	return index and RAID_ICON_TEXTURES[index] or ""
end

local function GetRaidIconToken(index)
	return index and RAID_ICON_TOKENS[index] or ""
end

--------------------------------------------------------------------------------
-- Chat Formatting
--------------------------------------------------------------------------------

--[[
    Only raid-icon textures become {rtN}. Never strip colors or pipes: a spell
    link is one escape, and a malformed one makes the client drop the whole
    message with no error.
]]
local function StripChatFormatting(text)
	if not text then
		return nil
	end
	return (string_gsub(text, "|T[Ii]nterface[\\/]TargetingFrame[\\/]UI%-RaidTargetingIcon_(%d)[^|]*|t", "{rt%1}"))
end

--------------------------------------------------------------------------------
-- Sent Messages
--------------------------------------------------------------------------------

function ns:GetGroupChatChannel()
	if IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then
		return "INSTANCE_CHAT"
	end
	if IsInRaid() then
		return "RAID"
	end
	if IsInGroup() then
		return "PARTY"
	end
	return nil
end

-- A raid answers nil, not its /party subgroup (four people hear it, nobody else); the row falls back to its print.
local function GetPartyChatChannel()
	if IsInRaid() then
		return nil
	end
	if IsInGroup(LE_PARTY_CATEGORY_HOME) then
		return "PARTY"
	end
	if IsInGroup(LE_PARTY_CATEGORY_INSTANCE) and not IsInRaid(LE_PARTY_CATEGORY_INSTANCE) then
		return "INSTANCE_CHAT"
	end
	return nil
end

local MARKER_PREFIX = ns.TARGET_MARKER .. " "

local function SignOffSuffix()
	return " // " .. ns.GetSentString("ADDON_SHORT_NAME")
end

-- Every sent line, group or whisper: "{rt7} Body // Control Freak".
local function SignOff(body)
	return MARKER_PREFIX .. TrimClosingPeriod(body) .. SignOffSuffix()
end

-- Sent lines read Send Messages In (Data/Message-Languages.lua); the print reads ns.L.
function ns:BuildAnnounceMessage(formatKey, ...)
	local template = ns.GetSentString(formatKey)
	if not template then
		return nil
	end
	return SignOff(StripChatFormatting(string_format(template, ...)))
end

--[[
    A byte cut fails silently two ways: inside a spell link the client drops the
    whole message; inside a multi-byte character it leaves a mangled letter. So
    walk the length: the answer is the last point with no escape open and no
    half-written character. One depth counter serves all three escape kinds
    because they nest.
]]
local ESCAPE_DEPTH = {
	["|"] = 0, -- an escaped pipe, complete in itself
	c = 1,
	r = -1,
	H = 2, -- two |h close a link
	h = -1,
	T = 1,
	t = -1,
}

local function SafeCutLength(text, limit)
	if #text <= limit then
		return #text
	end

	local depth = 0
	local safe = 0
	local index = 1

	while index <= limit do
		if string_byte(text, index) == 124 then -- "|"
			local delta = ESCAPE_DEPTH[string_sub(text, index + 1, index + 1)]
			if delta then
				depth = depth + delta
				if depth < 0 then
					depth = 0
				end
			end
			index = index + 2
		else
			index = index + 1
		end

		-- A two-byte escape read at the limit lands one past it; that isn't a length to cut to.
		if depth == 0 and index - 1 <= limit then
			-- A continuation byte at the cut means the character runs on past it.
			local nextByte = string_byte(text, index)
			if not nextByte or nextByte < 128 or nextByte > 191 then
				safe = index - 1
			end
		end
	end

	return safe
end

-- Modern first: WoW Forever's Retail engine keeps the send in C_ChatInfo, and an add-on restoring the old global proves nothing.
local SendChat = C_ChatInfo.SendChatMessage or SendChatMessage

function ns:Announce(channel, target, formatKey, ...)
	if not channel then
		return
	end
	local message = ns:BuildAnnounceMessage(formatKey, ...)
	if not message then
		return
	end
	if #message > ns.CHAT_MESSAGE_MAX_LENGTH then
		-- Drop the brand before cutting the body: the body is the information.
		message = StripChatFormatting(string_format(ns.GetSentString(formatKey), ...))
		if #message > ns.CHAT_MESSAGE_MAX_LENGTH then
			local length = SafeCutLength(message, ns.CHAT_MESSAGE_MAX_LENGTH)
			if length <= 0 then
				return
			end
			message = string_sub(message, 1, length)
		end
	end
	SendChat(message, channel, nil, target)
end

--------------------------------------------------------------------------------
-- Whispers
--------------------------------------------------------------------------------

--[[
    values maps each token the panel lists to a plain string; an unlisted {word}
    stays as typed. FillWhisper builds the text however long so the panel can
    flag it; BuildWhisper is what's sent: nil for empty, the language's default
    when over the byte ceiling. Tokens fill through a function so a % in a name
    or link isn't read as a pattern.
]]
function ns.FillWhisper(template, values)
	local body = string_gsub(template, "{(%a+)}", function(token)
		return values[token]
	end)
	return SignOff(StripChatFormatting(body))
end

function ns:BuildWhisper(kind, template, values)
	if not template or template == "" then
		return nil
	end
	local message = ns.FillWhisper(template, values)
	if #message > ns.CHAT_MESSAGE_MAX_LENGTH then
		message = ns.FillWhisper(ns.GetDefaultWhisper(kind), values)
	end
	return message
end

function ns:BuildSavedWhisper(kind, values)
	return ns:BuildWhisper(kind, ns.GetWhisperSettings(kind).whisperMessage, values)
end

-- A default can still overrun with a long name, and the client drops an over-long line silently: marker and sign-off go first, then a safe cut, as in ns:Announce.
function ns:SendWhisper(target, message)
	if not target or not message then
		return
	end
	local suffix = SignOffSuffix()
	if #message > ns.CHAT_MESSAGE_MAX_LENGTH and string_sub(message, -#suffix) == suffix then
		message = string_sub(message, 1, #message - #suffix)
		if string_sub(message, 1, #MARKER_PREFIX) == MARKER_PREFIX then
			message = string_sub(message, #MARKER_PREFIX + 1)
		end
	end
	if #message > ns.CHAT_MESSAGE_MAX_LENGTH then
		local length = SafeCutLength(message, ns.CHAT_MESSAGE_MAX_LENGTH)
		if length <= 0 then
			return
		end
		message = string_sub(message, 1, length)
	end
	SendChat(message, "WHISPER", nil, target)
end

function ns:WhisperTest(message)
	local me = GetUnitName("player", true)
	if me then
		ns:SendWhisper(me, message)
	end
end

--------------------------------------------------------------------------------
-- Alerts
--------------------------------------------------------------------------------

-- Parts let one locale format render twice: rich for the print, plain for chat.
function ns.PlayerPart(name, guid, class)
	return { kind = "player", name = name, guid = guid, class = class }
end

function ns.SpellPart(spellId, spellName)
	return { kind = "spell", spellId = spellId, spellName = spellName }
end

function ns.TargetPart(name, raidIconIndex)
	return { kind = "target", name = name, raidIconIndex = raidIconIndex }
end

-- A locale word (seat, seconds, dispel type): the print reads ns.L, the sent line reads Send Messages In.
function ns.LocalePart(key, ...)
	return { kind = "locale", key = key, n = select("#", ...), ... }
end

-- A class name: the print reads the client's, the sent line reads Send Messages In.
function ns.ClassPart(class, sex)
	return { kind = "class", class = class, sex = sex }
end

local function RenderPart(part, rich)
	if type(part) ~= "table" then
		return part
	end

	if part.kind == "player" then
		local name = ns.ShortName(part.name, not rich and ns.GetSentString("UNKNOWN_SOURCE") or nil)
		if rich then
			return ns.GetClassColor(part.guid, part.class) .. name .. "|r"
		end
		return name
	end

	if part.kind == "spell" then
		return ns.GetSpellDisplay(part.spellId, part.spellName, not rich and ns.GetSentString("UNKNOWN_SPELL") or nil)
	end

	if part.kind == "target" then
		local name = part.name or (rich and L["UNKNOWN_TARGET"] or ns.GetSentString("UNKNOWN_TARGET"))
		local icon = rich and ns.GetRaidIconTexture(part.raidIconIndex) or GetRaidIconToken(part.raidIconIndex)
		if icon == "" then
			return name
		end
		return icon .. " " .. name
	end

	if part.kind == "locale" then
		local word = rich and L[part.key] or ns.GetSentString(part.key)
		if part.n > 0 then
			return string_format(word, unpack(part, 1, part.n))
		end
		return word
	end

	if part.kind == "class" then
		if rich then
			return ns.ClassName(part.class, part.sex)
		end
		return ns.GetSentClassName(part.class, part.sex)
	end

	return tostring(part)
end

-- Diagnostics' Message Length report renders through this, so it measures exactly what ns:Alert sends.
ns.RenderAlertPart = RenderPart

-- True while the game holds add-on chat back (boss fights on WoW Forever); a hidden answer counts as held.
local function InChatLockdown()
	local lockdown = C_ChatInfo.InChatMessagingLockdown
	if not lockdown then
		return false
	end
	local locked = lockdown()
	if issecretvalue and issecretvalue(locked) then
		return true
	end
	return locked and true or false
end

-- Group chat only: the client silently drops add-on SAY/YELL outside a dungeon or raid, and a battleground or arena is strangers, not the group.
local function AnnounceChannel(announce)
	if announce == "NEVER" then
		return nil
	end
	if InChatLockdown() then
		return nil
	end
	local _, instanceType = IsInInstance()
	if instanceType == "pvp" or instanceType == "arena" then
		return nil
	end
	if announce == "PARTY" then
		return GetPartyChatChannel()
	end
	return ns:GetGroupChatChannel()
end

--[[
    The print is the row's fallback, so a line never shows twice: it prints only
    when the announce found no channel. rowKey names the row outright for
    sections that don't split on whose cast it was (Incapacitated, Tank Deaths).
]]
function ns.ResolveAlertDestination(settings, sourceFlags, rowKey)
	local row = rowKey and settings[rowKey] or (ns.IsMineSource(sourceFlags) and settings.mine or settings.others)
	if not row then
		return false, nil
	end
	local channel = AnnounceChannel(ns.ResolveChoice(row.announce, ns.ANNOUNCE_SCOPES, ns.ANNOUNCE_SCOPE_DEFAULT))
	return channel == nil and row.print == true, channel
end

--[[
    The mark is tested first and overrides the rung (the group saying which mob
    matters); it is also one nil check where the rung may walk every name plate.
    An unclassifiable mob passes: GetEnemyTier answers nil, and going quiet
    would swallow the boss taunt the filter exists for. Test nil by name, never
    falsy. A section naming no mob carries neither key and passes.
]]
local function PassesTargetFilter(settings, destGUID, raidIconIndex)
	if settings.alwaysWhenMarked and raidIconIndex then
		return true
	end

	if not settings.against then
		return true
	end
	local threshold = ns.TARGET_TIER[settings.against] or ns.TARGET_TIER[ns.TARGET_RUNG_DEFAULT]
	if threshold <= ns.TARGET_TIER.ALL then
		return true
	end
	local tier = ns.GetEnemyTier(destGUID)
	return tier == nil or tier >= threshold
end

--[[
    Whisper features ask this directly, BEFORE their cooldown, so an event the
    filters drop neither whispers nor uses the cooldown up. The group test is
    repeated from Combat-Log's early outsider bail so a dispatch missing it
    can't announce a mob's cast as a member's. A member's pet counts as the
    group (a Felhunter's Spell Lock is a real interrupt).
]]
function ns:PassesAlertGates(settings, sourceFlags, destGUID, raidIconIndex)
	if not settings or not settings.enabled then
		return false
	end
	if not ns.IsGroupSource(sourceFlags) then
		return false
	end
	return PassesTargetFilter(settings, destGUID, raidIconIndex)
end

local function Deliver(settings, formatKey, parts, doPrint, channel)
	-- A sound with no line to explain it is the noise this add-on exists to cut.
	local doAnnounce = channel ~= nil
	if not doPrint and not doAnnounce then
		return
	end

	if settings.sound then
		ns:PlayAlertSound(settings.soundName)
	end

	local count = #parts

	if doPrint then
		local rendered = {}
		for index = 1, count do
			rendered[index] = RenderPart(parts[index], true)
		end
		ns:PrintAlert(string_format(L[formatKey], unpack(rendered, 1, count)))
	end

	if doAnnounce then
		local rendered = {}
		for index = 1, count do
			rendered[index] = RenderPart(parts[index], false)
		end
		ns:Announce(channel, nil, formatKey, unpack(rendered, 1, count))
	end
end

--[[
    Render buffers are built per call, not shared: a shared one is a nested
    alert away from rendering the wrong line. A caller with no enemy target (a
    bad shield lands on a friendly tank) passes nil for destGUID and
    raidIconIndex, and the rung filter lets it through.
]]
function ns:Alert(settings, formatKey, parts, sourceFlags, destGUID, raidIconIndex, rowKey)
	if not ns:PassesAlertGates(settings, sourceFlags, destGUID, raidIconIndex) then
		return
	end

	local doPrint, channel = ns.ResolveAlertDestination(settings, sourceFlags, rowKey)
	Deliver(settings, formatKey, parts, doPrint, channel)
end

--[[
    WoW Forever's way in (Forever-Casts.lua): no combat log, so no gates; the
    handler checked the section's switch and names the row. printOnly is a hidden
    mob name: it can't go to group chat, so the group hears nothing and the
    player still sees the line.
]]
function ns:DeliverAlert(settings, formatKey, parts, rowKey, printOnly)
	local doPrint, channel = ns.ResolveAlertDestination(settings, nil, rowKey)
	if printOnly then
		doPrint = doPrint or channel ~= nil
		channel = nil
	end
	Deliver(settings, formatKey, parts, doPrint, channel)
end

--[[
    Tank Deaths' class log, a personal watch list with no print box or announce
    dropdown. No alert gates (a death has no caster or mob; the handler asks the
    scope gates) and no sound (the tank death beside it brings its own).
]]
function ns:PrintLine(formatKey, parts)
	local count = #parts
	local rendered = {}
	for index = 1, count do
		rendered[index] = RenderPart(parts[index], true)
	end
	ns:PrintAlert(string_format(L[formatKey], unpack(rendered, 1, count)))
end

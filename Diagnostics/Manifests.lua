local _, ns = ...

local L = ns.L
local GetClientHeader = ns.GetDiagnosticClientHeader

--------------------------------------------------------------------------------
-- API Endpoints
--------------------------------------------------------------------------------

-- Existence and shape checks only: read-only, no protected calls. One row per API actually called or guarded; a FAIL on a guarded API names the guard that is about to go quiet.
ns.DIAGNOSTIC_API_CHECKS = {
	-- { label, testFunction }
	{
		"C_AddOns.GetAddOnMetadata",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.GetAddOnMetadata) == "function"
		end,
	},
	{
		"C_AddOns.GetAddOnInfo",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.GetAddOnInfo) == "function"
		end,
	},
	{
		"C_AddOns.GetNumAddOns",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.GetNumAddOns) == "function"
		end,
	},
	{
		"C_Seasons.GetActiveSeason",
		function()
			return type(C_Seasons) == "table" and type(C_Seasons.GetActiveSeason) == "function"
		end,
	},
	{
		"Enum.SeasonID.SeasonOfDiscovery",
		function()
			return type(Enum) == "table" and type(Enum.SeasonID) == "table" and Enum.SeasonID.SeasonOfDiscovery ~= nil
		end,
	},
	{
		"C_Secrets.ShouldAurasBeSecret (Incapacitated dispel types)",
		function()
			return type(C_Secrets) == "table" and type(C_Secrets.ShouldAurasBeSecret) == "function"
		end,
	},
	{
		"CombatLogGetCurrentEventInfo",
		function()
			return type(CombatLogGetCurrentEventInfo) == "function"
		end,
	},
	{
		"C_EventUtils.IsEventValid",
		function()
			return type(C_EventUtils) == "table" and type(C_EventUtils.IsEventValid) == "function"
		end,
	},
	{
		"C_Spell.GetSpellLink",
		function()
			return type(C_Spell) == "table" and type(C_Spell.GetSpellLink) == "function"
		end,
	},
	{
		"C_Spell.GetSpellInfo",
		function()
			return type(C_Spell) == "table" and type(C_Spell.GetSpellInfo) == "function"
		end,
	},
	{
		"C_Spell.RequestLoadSpellData (Game Names, Validate Data)",
		function()
			return type(C_Spell) == "table" and type(C_Spell.RequestLoadSpellData) == "function"
		end,
	},
	-- Validate Data's spell STATUS: without these every spell row reads NOT ON CLIENT or loses its name.
	{
		"C_Spell.DoesSpellExist (Validate Data)",
		function()
			return type(C_Spell) == "table" and type(C_Spell.DoesSpellExist) == "function"
		end,
	},
	{
		"C_Spell.GetSpellName (Validate Data)",
		function()
			return type(C_Spell) == "table" and type(C_Spell.GetSpellName) == "function"
		end,
	},
	{
		"C_Spell.GetSpellDescription (Validate Data)",
		function()
			return type(C_Spell) == "table" and type(C_Spell.GetSpellDescription) == "function"
		end,
	},
	{
		"C_Spell.IsSpellDataCached (Validate Data)",
		function()
			return type(C_Spell) == "table" and type(C_Spell.IsSpellDataCached) == "function"
		end,
	},
	-- Validate Data's item reads. ns.GetItemStats takes C_Item.GetItemStats or the legacy global, so the pair is listed as both halves.
	{
		"C_Item.RequestLoadItemDataByID (Validate Data)",
		function()
			return type(C_Item) == "table" and type(C_Item.RequestLoadItemDataByID) == "function"
		end,
	},
	{
		"C_Item.DoesItemExistByID (Validate Data)",
		function()
			return type(C_Item) == "table" and type(C_Item.DoesItemExistByID) == "function"
		end,
	},
	{
		"C_Item.GetItemInfo (Validate Data)",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemInfo) == "function"
		end,
	},
	{
		"C_Item.GetItemInfoInstant (Validate Data)",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemInfoInstant) == "function"
		end,
	},
	{
		"C_Item.GetItemSpell (Validate Data)",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemSpell) == "function"
		end,
	},
	{
		"C_Item.GetDetailedItemLevelInfo (Validate Data)",
		function()
			return type(C_Item) == "table" and type(C_Item.GetDetailedItemLevelInfo) == "function"
		end,
	},
	{
		"C_Item.GetItemStats (Validate Data)",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemStats) == "function"
		end,
	},
	{
		"GetItemStats (legacy, Validate Data)",
		function()
			return type(GetItemStats) == "function"
		end,
	},
	{
		"C_Item.GetItemClassInfo (Validate Data)",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemClassInfo) == "function"
		end,
	},
	{
		"C_Item.GetItemSubClassInfo (Validate Data)",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemSubClassInfo) == "function"
		end,
	},
	{
		"C_UnitAuras.GetDebuffDataByIndex (Incapacitated dispel types)",
		function()
			return type(C_UnitAuras) == "table" and type(C_UnitAuras.GetDebuffDataByIndex) == "function"
		end,
	},
	{
		"C_LossOfControl (Incapacitated)",
		function()
			return type(C_LossOfControl) == "table"
				and type(C_LossOfControl.GetActiveLossOfControlDataCount) == "function"
				and type(C_LossOfControl.GetActiveLossOfControlData) == "function"
		end,
	},
	{
		"Settings.OpenToCategory",
		function()
			return type(Settings) == "table" and type(Settings.OpenToCategory) == "function"
		end,
	},
	-- A FAIL here only costs the options panel's Example lines the client's own chat colour and prefix.
	{
		"ChatTypeInfo, CHAT_PARTY_GET and CHAT_WHISPER_GET (Example lines)",
		function()
			return type(ChatTypeInfo) == "table"
				and type(CHAT_PARTY_GET) == "string"
				and type(CHAT_WHISPER_GET) == "string"
		end,
	},
	{
		"C_NamePlate.GetNamePlates (Against ladder enemy lookup)",
		function()
			return type(C_NamePlate) == "table" and type(C_NamePlate.GetNamePlates) == "function"
		end,
	},
	{
		"GetPartyAssignment",
		function()
			return type(GetPartyAssignment) == "function"
		end,
	},
	{
		"UnitGroupRolesAssigned (group finder role)",
		function()
			return type(UnitGroupRolesAssigned) == "function"
		end,
	},
	{
		"UnitIsFeignDeath (Tank Deaths feign check)",
		function()
			return type(UnitIsFeignDeath) == "function"
		end,
	},
	{
		"LOCALIZED_CLASS_NAMES_MALE (localized class names)",
		function()
			return type(LOCALIZED_CLASS_NAMES_MALE) == "table"
		end,
	},
	{
		"LOCALIZED_CLASS_NAMES_FEMALE (female class names)",
		function()
			return type(LOCALIZED_CLASS_NAMES_FEMALE) == "table"
		end,
	},
	{
		"LE_PARTY_CATEGORY_HOME and LE_PARTY_CATEGORY_INSTANCE (group chat channel)",
		function()
			return type(LE_PARTY_CATEGORY_HOME) == "number" and type(LE_PARTY_CATEGORY_INSTANCE) == "number"
		end,
	},
	{
		"bit.band (combat log flags)",
		function()
			return type(bit) == "table" and type(bit.band) == "function"
		end,
	},
	{
		"GetPlayerInfoByGUID",
		function()
			return type(GetPlayerInfoByGUID) == "function"
		end,
	},
	{
		"Ambiguate",
		function()
			return type(Ambiguate) == "function"
		end,
	},
	{
		"PlaySoundFile",
		function()
			return type(PlaySoundFile) == "function"
		end,
	},
	-- Features/Announcements.lua sends through whichever of these two the client ships, modern first.
	{
		"C_ChatInfo.SendChatMessage (announced lines, modern path)",
		function()
			return type(C_ChatInfo) == "table" and type(C_ChatInfo.SendChatMessage) == "function"
		end,
	},
	{
		"SendChatMessage (announced lines, legacy path)",
		function()
			return type(SendChatMessage) == "function"
		end,
	},
	-- Absent on Classic, where nothing holds add-on chat back; on WoW Forever a boss fight does.
	{
		"C_ChatInfo.InChatMessagingLockdown (announced lines held in a boss fight)",
		function()
			return type(C_ChatInfo) == "table" and type(C_ChatInfo.InChatMessagingLockdown) == "function"
		end,
	},
	-- Absent on Classic, where no value is ever hidden; on WoW Forever every hidden-value check reads through it.
	{
		"issecretvalue (hidden values, WoW Forever)",
		function()
			return type(issecretvalue) == "function"
		end,
	},
	{
		"GetPetActionInfo (pet check)",
		function()
			return type(GetPetActionInfo) == "function"
		end,
	},
	{
		"IsPlayerSpell (Alert Context's known spells)",
		function()
			return type(IsPlayerSpell) == "function"
		end,
	},
	{
		"C_ChatInfo.SendAddonMessage",
		function()
			return type(C_ChatInfo) == "table" and type(C_ChatInfo.SendAddonMessage) == "function"
		end,
	},
	{
		"C_ChatInfo.RegisterAddonMessagePrefix",
		function()
			return type(C_ChatInfo) == "table" and type(C_ChatInfo.RegisterAddonMessagePrefix) == "function"
		end,
	},
	{
		"C_ChatInfo.IsAddonMessagePrefixRegistered",
		function()
			return type(C_ChatInfo) == "table" and type(C_ChatInfo.IsAddonMessagePrefixRegistered) == "function"
		end,
	},
	{
		"C_Timer.After",
		function()
			return type(C_Timer) == "table" and type(C_Timer.After) == "function"
		end,
	},
	{
		"C_TooltipInfo.GetItemByID and GetSpellByID (tooltip text, modern path)",
		function()
			return type(C_TooltipInfo) == "table"
				and type(C_TooltipInfo.GetItemByID) == "function"
				and type(C_TooltipInfo.GetSpellByID) == "function"
		end,
	},
	{
		"GameTooltip:SetHyperlink (tooltip text, scan-tooltip path)",
		function()
			return type(GameTooltip) == "table" and type(GameTooltip.SetHyperlink) == "function"
		end,
	},
	{
		"LibSharedMedia-3.0",
		function()
			return LibStub("LibSharedMedia-3.0") ~= nil
		end,
	},
	{
		"LibDataBroker-1.1",
		function()
			return LibStub("LibDataBroker-1.1") ~= nil
		end,
	},
	{
		"LibDBIcon-1.0",
		function()
			return LibStub("LibDBIcon-1.0") ~= nil
		end,
	},
	{
		"Combat log affiliation and type constants",
		function()
			return type(COMBATLOG_OBJECT_AFFILIATION_MASK) == "number"
				and type(COMBATLOG_OBJECT_AFFILIATION_MINE) == "number"
				and type(COMBATLOG_OBJECT_AFFILIATION_OUTSIDER) == "number"
				and type(COMBATLOG_OBJECT_REACTION_FRIENDLY) == "number"
				and type(COMBATLOG_OBJECT_CONTROL_PLAYER) == "number"
				and type(COMBATLOG_OBJECT_TYPE_PLAYER) == "number"
				and type(COMBATLOG_OBJECT_TYPE_PET) == "number"
				and type(COMBATLOG_OBJECT_TYPE_GUARDIAN) == "number"
		end,
	},
	{
		"Combat log raid target constants (raid marks)",
		function()
			if type(COMBATLOG_OBJECT_RAIDTARGET_MASK) ~= "number" then
				return false
			end
			for index = 1, 8 do
				if type(_G["COMBATLOG_OBJECT_RAIDTARGET" .. index]) ~= "number" then
					return false
				end
			end
			return true
		end,
	},
}

--------------------------------------------------------------------------------
-- Alert Context
--------------------------------------------------------------------------------

-- The privacy note its chat capture needs is the shared EVENT_LOG_PRIVACY line beneath the box.
if ns.FLAVOR == "Camelot" then
	ns.DiagnosticsStrings.EVENT_LOG_EXAMPLES =
		"Best for 'it never fires' reports. Other units' interrupted and ended casts are left out, so an interrupt that never reported shows only your own cast."
else
	ns.DiagnosticsStrings.EVENT_LOG_EXAMPLES = "Best for 'it never fires' reports. The raw combat log, other add-ons' messages and other units' interrupted casts are left out; the ones "
		.. ns.ADDON_TITLE
		.. " acted on are written in as they happen."
end

-- WoW Forever can hide a value mid-fight, and a hidden one errors when turned into text, so every read that can come back hidden prints through this. Classic has no issecretvalue.
local function Shown(value)
	if issecretvalue and issecretvalue(value) then
		return "<secret>"
	end
	return tostring(value)
end

--[[
    ns:Alert skips group chat in a battleground or arena; on WoW Forever the game
    also holds add-on chat in a boss fight and a held line falls back to its
    print. A whisper election that never hears other bids (prefix unregistered)
    sends one whisper per user. Each Announce choice resolves through
    ns.ResolveAlertDestination on a row with print ticked, so "announced nowhere"
    and "printed instead" read apart.
]]
local function AppendAnnounceContext(lines)
	local _, instanceType = IsInInstance()
	lines[#lines + 1] = ""
	lines[#lines + 1] = string.format(
		"ns:GetGroupChatChannel() = %s (instance type %s%s)",
		tostring(ns:GetGroupChatChannel()),
		tostring(instanceType),
		(instanceType == "pvp" or instanceType == "arena") and ", announcing is skipped here" or ""
	)
	if type(C_ChatInfo.InChatMessagingLockdown) == "function" then
		lines[#lines + 1] = string.format(
			"C_ChatInfo.InChatMessagingLockdown() = %s (true or <secret> holds every announced line)",
			Shown(C_ChatInfo.InChatMessagingLockdown())
		)
	end
	local choices = {}
	for _, scope in ipairs(ns.ANNOUNCE_SCOPES) do
		local doPrint, channel = ns.ResolveAlertDestination({ row = { print = true, announce = scope } }, nil, "row")
		choices[#choices + 1] = string.format("%s -> %s", scope, channel or (doPrint and "print" or "nothing"))
	end
	lines[#lines + 1] = "Announce choices resolve now to: " .. table.concat(choices, ", ")
	lines[#lines + 1] = string.format(
		"Add-on message prefix %s registered = %s",
		ns.ADDON_MESSAGE_PREFIX,
		tostring(C_ChatInfo.IsAddonMessagePrefixRegistered(ns.ADDON_MESSAGE_PREFIX))
	)
end

-- Sections are found by the rows they carry, not listed by name, so a new one shows up without an edit. A sound whose stored name LibSharedMedia no longer knows plays nothing behind a blank picker. A feature's own settings beyond its scope questions print on a line of their own.
-- pet is WoW Forever's Taunts row for the player's own pet.
local SECTION_ROW_KEYS = { "mine", "others", "short", "long", "pet" }

-- Printed by SectionLine in a fixed order, so the catch-all below skips them.
local SECTION_SHOWN_KEYS = {
	enabled = true,
	against = true,
	alwaysWhenMarked = true,
	sound = true,
	soundName = true,
}
for _, rowKey in ipairs(SECTION_ROW_KEYS) do
	SECTION_SHOWN_KEYS[rowKey] = true
end

local function SortedKeys(value)
	local keys = {}
	for key in pairs(value) do
		keys[#keys + 1] = key
	end
	table.sort(keys, function(a, b)
		return tostring(a) < tostring(b)
	end)
	return keys
end

local function CountKeys(value)
	local count = 0
	for _ in pairs(value) do
		count = count + 1
	end
	return count
end

-- One level of a settings table on one line; anything deeper reads as {...}.
local function SettingText(value)
	if type(value) ~= "table" then
		return tostring(value)
	end
	local parts = {}
	for _, key in ipairs(SortedKeys(value)) do
		local entry = value[key]
		parts[#parts + 1] = tostring(key) .. "=" .. (type(entry) == "table" and "{...}" or tostring(entry))
	end
	return "{" .. table.concat(parts, ",") .. "}"
end

-- Every key in settings that skip does not claim, as key=value.
local function OtherSettings(settings, skip)
	local parts = {}
	for _, key in ipairs(SortedKeys(settings)) do
		if not skip[key] then
			parts[#parts + 1] = tostring(key) .. "=" .. SettingText(settings[key])
		end
	end
	return parts
end

local function SoundText(section)
	if section.sound == nil then
		return nil
	end
	if not section.sound then
		return "sound=off"
	end
	local name = section.soundName
	if name == nil or name == "" or name == ns.SOUND_NONE then
		return "sound=on name=" .. tostring(name) .. " (plays nothing)"
	end
	local resolves = LibStub("LibSharedMedia-3.0"):Fetch("sound", name, true) ~= nil
	return string.format("sound=on name=%s resolves=%s", name, tostring(resolves))
end

local function SectionLine(featureKey, sectionKey, section)
	local rows = {}
	for _, rowKey in ipairs(SECTION_ROW_KEYS) do
		local row = section[rowKey]
		if type(row) == "table" then
			rows[#rows + 1] = string.format(
				"%s=print:%s/announce:%s",
				rowKey,
				tostring(row.print),
				ns.ResolveChoice(row.announce, ns.ANNOUNCE_SCOPES, ns.ANNOUNCE_SCOPE_DEFAULT)
			)
		end
	end
	if #rows == 0 then
		return nil
	end
	local parts = { featureKey .. "." .. sectionKey .. ":", "enabled=" .. tostring(section.enabled) }
	parts[#parts + 1] = table.concat(rows, " ")
	if section.against ~= nil then
		parts[#parts + 1] = "against=" .. tostring(section.against)
		parts[#parts + 1] = "alwaysWhenMarked=" .. tostring(section.alwaysWhenMarked)
	end
	parts[#parts + 1] = SoundText(section)
	for _, part in ipairs(OtherSettings(section, SECTION_SHOWN_KEYS)) do
		parts[#parts + 1] = part
	end
	return table.concat(parts, " ")
end

local function IsSection(value)
	if type(value) ~= "table" then
		return false
	end
	for _, rowKey in ipairs(SECTION_ROW_KEYS) do
		if type(value[rowKey]) == "table" then
			return true
		end
	end
	return false
end

local function AppendSectionLines(lines, profile)
	lines[#lines + 1] = ""
	lines[#lines + 1] = "Alert sections (row=enabled/output):"
	for _, featureKey in ipairs(ns.FEATURE_KEYS) do
		local feature = profile[featureKey]
		if type(feature) == "table" then
			-- The scope questions and the switch print in the gate block above.
			local skip = { enabled = true }
			for _, option in ipairs(ns.FEATURE_SCOPE_OPTIONS[featureKey] or {}) do
				skip[option] = true
			end
			local sectionKeys = {}
			for key, value in pairs(feature) do
				if IsSection(value) then
					sectionKeys[#sectionKeys + 1] = key
					skip[key] = true
				end
			end
			table.sort(sectionKeys)
			local extras = OtherSettings(feature, skip)
			if #extras > 0 then
				lines[#lines + 1] = featureKey .. ": " .. table.concat(extras, " ")
			end
			for _, key in ipairs(sectionKeys) do
				lines[#lines + 1] = SectionLine(featureKey, key, feature[key])
			end
		end
	end
end

-- Every alert plays on the Master channel, so these two decide whether any sound is heard at all.
local function AppendSoundContext(lines)
	lines[#lines + 1] = ""
	lines[#lines + 1] = string.format("Sound_EnableAllSound CVar = %s", tostring(GetCVar("Sound_EnableAllSound")))
	lines[#lines + 1] = string.format("Sound_MasterVolume CVar = %s", tostring(GetCVar("Sound_MasterVolume")))
	lines[#lines + 1] =
		string.format("LibSharedMedia sounds available = %d", #LibStub("LibSharedMedia-3.0"):List("sound"))
end

-- Incapacitated rides along: its trigger is not an ability, so a client without the loss-of-control pair keeps that tab silent, and an effect the panel offers no box for is dropped.
local function AppendAbilityContext(lines)
	lines[#lines + 1] = ""
	lines[#lines + 1] = string.format(
		"Ability rows: %d drawn of %d entries in Data/%s (ns.ABILITY_GROUPS; %d of them Peer Pressure's)",
		#ns.ABILITY_GROUPS,
		#ns.ABILITIES + #(ns.PEER_PRESSURE_ABILITIES or {}),
		tostring(ns.DATA_FOLDER),
		#(ns.PEER_PRESSURE_ABILITIES or {})
	)

	local drawn, ignored = {}, {}
	for _, group in ipairs(ns.ABILITY_GROUPS) do
		local featureKey = ns.CATEGORY_FEATURE[group.category]
		drawn[featureKey] = (drawn[featureKey] or 0) + 1
		ignored[featureKey] = (ignored[featureKey] or 0) + (ns.IsAbilityIgnored(group.entry) and 1 or 0)
	end
	local counts = {}
	for _, featureKey in pairs(ns.CATEGORY_FEATURE) do
		if not drawn[featureKey] then
			drawn[featureKey], ignored[featureKey] = 0, 0
		end
	end
	for _, featureKey in ipairs(ns.FEATURE_KEYS) do
		if drawn[featureKey] then
			counts[#counts + 1] = string.format("%s=%d/%d", featureKey, drawn[featureKey], ignored[featureKey])
		end
	end
	lines[#lines + 1] = "Ability rows per tab (drawn/ignored): " .. table.concat(counts, " ")

	-- By name: an unticked row is the commonest reason one ability never fires while its tab does. A row whose data ships it unticked says so.
	local ignoredNames = {}
	for _, group in ipairs(ns.ABILITY_GROUPS) do
		if ns.IsAbilityIgnored(group.entry) then
			ignoredNames[#ignoredNames + 1] = string.format(
				"%s %s (%d)%s",
				ns.CATEGORY_FEATURE[group.category],
				tostring(group.name),
				group.maxRankId,
				group.entry.shipsOff and " ships unticked" or ""
			)
		end
	end
	lines[#lines + 1] = "Unticked ability rows: " .. (#ignoredNames > 0 and table.concat(ignoredNames, ", ") or "none")

	for _, group in ipairs(ns.ABILITY_GROUPS) do
		if group.entry.kindChoice then
			lines[#lines + 1] = string.format(
				"Taunt kind for %s (%d) = %s",
				tostring(group.name),
				group.maxRankId,
				ns.GetTauntKind(group.entry)
			)
		end
	end

	local hasLossOfControl = type(C_LossOfControl) == "table"
		and type(C_LossOfControl.GetActiveLossOfControlDataCount) == "function"
		and type(C_LossOfControl.GetActiveLossOfControlData) == "function"
	lines[#lines + 1] = string.format("C_LossOfControl pair present (Incapacitated) = %s", tostring(hasLossOfControl))
	if hasLossOfControl then
		local count = C_LossOfControl.GetActiveLossOfControlDataCount() or 0
		lines[#lines + 1] = string.format("Active losses of control = %d", count)
		for index = 1, count do
			local data = C_LossOfControl.GetActiveLossOfControlData(index)
			if data then
				local boxes = data.locType and ns.INCAPACITATED_EFFECTS[data.locType]
				lines[#lines + 1] = string.format(
					"  locType=%s spellID=%s duration=%s timeRemaining=%s -> boxes %s",
					tostring(data.locType),
					tostring(data.spellID),
					tostring(data.duration),
					tostring(data.timeRemaining),
					boxes and table.concat(boxes, ",") or "none (dropped)"
				)
			end
		end
	end
end

-- A report that never prints is usually an extra still waited on: it waits only when its box is ticked AND somebody in the group could cast it.
local function AppendArmorContext(lines, profile)
	local armor = profile.tankingTools and profile.tankingTools.armor
	if type(armor) ~= "table" then
		return
	end
	lines[#lines + 1] = ""
	for _, debuff in ipairs(ns.ARMOR_DEBUFFS or {}) do
		if debuff.setting then
			lines[#lines + 1] = string.format(
				"Armor extra %s: %s=%s, ns.GroupHasClass(%s)=%s, %d stack(s) needed",
				tostring(debuff.key),
				debuff.setting,
				tostring(armor[debuff.setting]),
				tostring(debuff.requiresClass),
				tostring(ns.GroupHasClass(debuff.requiresClass)),
				debuff.stacks or 0
			)
		end
	end
end

-- Peer Pressure only reports the player's own class, so a tab with every switch on stays quiet for a class with no rows (or all unticked), and Others' stays quiet with no other player of that class.
local function AppendPeerPressureContext(lines)
	local _, playerClass = UnitClass("player")
	local drawn, ticked = 0, 0
	for _, group in ipairs(ns.ABILITY_GROUPS) do
		if ns.CATEGORY_FEATURE[group.category] == "peerPressure" and group.class == playerClass then
			drawn = drawn + 1
			if not ns.IsAbilityIgnored(group.entry) then
				ticked = ticked + 1
			end
		end
	end
	lines[#lines + 1] = ""
	lines[#lines + 1] =
		string.format("Peer Pressure rows for %s: %d drawn, %d ticked", tostring(playerClass), drawn, ticked)

	local prefix, count = "party", 0
	if IsInRaid() then
		prefix, count = "raid", GetNumGroupMembers()
	elseif IsInGroup() then
		count = 4
	end
	local classmates = {}
	for index = 1, count do
		local unit = prefix .. index
		if UnitExists(unit) and UnitGUID(unit) ~= UnitGUID("player") and select(2, UnitClass(unit)) == playerClass then
			classmates[#classmates + 1] = tostring(GetUnitName(unit, true))
		end
	end
	lines[#lines + 1] = "Other "
		.. tostring(playerClass)
		.. " players in the group: "
		.. (#classmates > 0 and table.concat(classmates, ", ") or "none")
end

-- Runs only on a real zone-in, never after /reload, and waits for PET_BAR_UPDATE while the bar is empty. The bar is read as Features/Bad-Pets.lua reads it: a PET_TAUNT row by spell id, else by name, skipping unticked rows.
local function AppendPetCheckContext(lines, profile)
	lines[#lines + 1] = ""
	if ns.FLAVOR == "Camelot" then
		local taunts = profile.forever and profile.forever.taunts
		lines[#lines + 1] = string.format(
			"Pet check: forever.taunts.enabled=%s taunt.enabled=%s pet.print=%s pet.announce=%s petCheck=%s -> on=%s",
			tostring(taunts and taunts.enabled),
			tostring(taunts and taunts.taunt and taunts.taunt.enabled),
			tostring(taunts and taunts.taunt and taunts.taunt.pet and taunts.taunt.pet.print),
			tostring(taunts and taunts.taunt and taunts.taunt.pet and taunts.taunt.pet.announce),
			tostring(taunts and taunts.petCheck),
			tostring(ns.IsForeverPetCheckOn ~= nil and ns.IsForeverPetCheckOn())
		)
	else
		local feature = profile.badPets
		local on = type(feature) == "table"
			and feature.enabled
			and feature.alert.enabled
			and feature.petCheck == true
			and ns.IsFeatureGroupOn("badPets")
		lines[#lines + 1] = string.format(
			"Pet check: badPets.enabled=%s alert.enabled=%s petCheck=%s featureGroups.naughtyList=%s -> on=%s",
			tostring(feature and feature.enabled),
			tostring(feature and feature.alert and feature.alert.enabled),
			tostring(feature and feature.petCheck),
			tostring(ns.IsFeatureGroupOn("badPets")),
			tostring(on and true or false)
		)
	end
	local inInstance, instanceType = IsInInstance()
	lines[#lines + 1] = string.format(
		"Pet check: in a dungeon or raid = %s, pet = %s, waiting for the pet bar = %s",
		tostring(inInstance and (instanceType == "party" or instanceType == "raid") or false),
		UnitExists("pet") and Shown(GetUnitName("pet", false)) or "none",
		tostring(ns.eventFrame:IsEventRegistered("PET_BAR_UPDATE") and true or false)
	)
	if type(GetPetActionInfo) ~= "function" then
		return
	end
	local filled, taunts = 0, {}
	for slot = 1, NUM_PET_ACTION_SLOTS or 10 do
		local name, _, isToken, _, _, autoCastEnabled, spellId = GetPetActionInfo(slot)
		if name ~= nil and not (issecretvalue and issecretvalue(name)) then
			filled = filled + 1
			local entry = type(spellId) == "number" and ns.ABILITY_MAP[spellId]
			if not entry then
				for _, group in ipairs(ns.ABILITY_GROUPS) do
					if group.category == "PET_TAUNT" then
						for _, triggerId in ipairs(group.entry.triggers) do
							if ns.GetSpellNameAndIcon(triggerId) == name then
								entry = group.entry
							end
						end
					end
				end
			end
			if entry and entry.category == "PET_TAUNT" and not isToken then
				taunts[#taunts + 1] = string.format(
					"%s auto-cast=%s%s",
					name,
					Shown(autoCastEnabled),
					ns.IsAbilityIgnored(entry) and " (row unticked)" or ""
				)
			end
		end
	end
	lines[#lines + 1] = string.format(
		"Pet bar: %d slot(s) filled, taunts: %s",
		filled,
		#taunts > 0 and table.concat(taunts, ", ") or "none"
	)
end

-- WoW Forever has no combat log: only the player's and pet's own casts are read, with no scope gate or target filter. A player who knows no interrupt on the list never sees an interrupt line.
local function AppendForeverContext(lines, profile)
	local forever = profile.forever
	if type(forever) ~= "table" then
		lines[#lines + 1] = "forever: missing from the profile"
		return
	end
	for _, featureKey in ipairs({ "taunts", "interrupts" }) do
		local feature = forever[featureKey]
		if type(feature) ~= "table" then
			lines[#lines + 1] = string.format("forever.%s: missing from the profile", featureKey)
		else
			local skip, sectionKeys = { enabled = true }, {}
			for key, value in pairs(feature) do
				if IsSection(value) then
					sectionKeys[#sectionKeys + 1] = key
					skip[key] = true
				end
			end
			table.sort(sectionKeys)
			local extras = OtherSettings(feature, skip)
			lines[#lines + 1] = string.format(
				"forever.%s: enabled=%s%s",
				featureKey,
				tostring(feature.enabled),
				#extras > 0 and (" " .. table.concat(extras, " ")) or ""
			)
			for _, key in ipairs(sectionKeys) do
				lines[#lines + 1] = SectionLine("forever." .. featureKey, key, feature[key])
			end
		end
	end

	lines[#lines + 1] = ""
	for _, event in ipairs({ "UNIT_SPELLCAST_SENT", "UNIT_SPELLCAST_SUCCEEDED" }) do
		lines[#lines + 1] = string.format(
			"%s registered (player and pet) = %s",
			event,
			tostring(ns.eventFrame:IsEventRegistered(event) and true or false)
		)
	end
	lines[#lines + 1] = string.format(
		"issecretvalue present = %s (a hidden mob name sends the line to you alone)",
		tostring(type(issecretvalue) == "function")
	)

	if type(IsPlayerSpell) ~= "function" then
		return
	end
	local _, playerClass = UnitClass("player")
	local taunts = {}
	for _, group in ipairs(ns.ABILITY_GROUPS) do
		if group.category == "TAUNT" and group.class == playerClass then
			local known = false
			for _, spellId in ipairs(group.entry.triggers) do
				known = known or IsPlayerSpell(spellId)
			end
			taunts[#taunts + 1] =
				string.format("%s (%d) known=%s", tostring(group.name), group.maxRankId, tostring(known))
		end
	end
	lines[#lines + 1] = "Your taunt rows: " .. (#taunts > 0 and table.concat(taunts, ", ") or "none for your class")
	local interrupts = {}
	for spellId in pairs(ns.INTERRUPT_SPELLS or {}) do
		if IsPlayerSpell(spellId) then
			interrupts[#interrupts + 1] = string.format("%s (%d)", tostring(ns.GetSpellNameAndIcon(spellId)), spellId)
		end
	end
	table.sort(interrupts)
	lines[#lines + 1] = string.format(
		"Interrupts you know (of %d in ns.INTERRUPT_SPELLS): %s",
		CountKeys(ns.INTERRUPT_SPELLS or {}),
		#interrupts > 0 and table.concat(interrupts, ", ") or "none"
	)
end

--[[
    The first thing to read on a "nothing ever fires" report. Scope is per
    feature, so it prints each feature's own scope settings (only the questions
    its tab asks), the verdict, the player's seat and the live world state they
    were measured against, and whether COMBAT_LOG_EVENT_UNFILTERED is on the
    frame. Tanks ride along because the tank rungs and When Group Has a Tank read
    them. On WoW Forever the Forever page's switches and reacted-to spells replace
    the tabs, seats, tanks and combat log. All reads.
]]
function ns:BuildAlertContextReport()
	local lines = { GetClientHeader(), "" }
	local profile = ns.db and ns.db.profile

	if not profile then
		lines[#lines + 1] = "ns.db is not initialized."
		return table.concat(lines, "\n")
	end

	local inInstance, instanceType = IsInInstance()
	-- Every setting below is this profile's, so a character on the wrong one reads as settings that never took.
	lines[#lines + 1] = string.format("profile = %s", tostring(ns.db:GetCurrentProfile()))
	lines[#lines + 1] = string.format("enabled (all alerts) = %s", tostring(profile.enabled))

	if ns.FLAVOR == "Camelot" then
		lines[#lines + 1] = string.format("showWelcome (login line) = %s", tostring(profile.showWelcome))
		lines[#lines + 1] = ""
		AppendForeverContext(lines, profile)
		lines[#lines + 1] = ""
		local _, playerClass = UnitClass("player")
		lines[#lines + 1] = string.format(
			"player = %s level %s, ns.playerGUID matches = %s",
			tostring(playerClass),
			tostring(UnitLevel("player")),
			tostring(ns.playerGUID ~= nil and ns.playerGUID == UnitGUID("player"))
		)
		lines[#lines + 1] = string.format("IsInGroup() = %s", tostring(IsInGroup()))
		lines[#lines + 1] = string.format("IsInRaid() = %s", tostring(IsInRaid()))
		lines[#lines + 1] = string.format("IsInInstance() = %s, %s", tostring(inInstance), tostring(instanceType))
		-- A single-target taunt's line names the target it was sent at, with the mark it wears.
		if UnitExists("target") then
			lines[#lines + 1] = string.format(
				"target = %s, mark = %s",
				Shown(GetUnitName("target", false)),
				Shown(GetRaidTargetIndex("target"))
			)
		else
			lines[#lines + 1] = "target = none"
		end
		AppendAnnounceContext(lines)
		AppendSoundContext(lines)
		AppendPetCheckContext(lines, profile)
		AppendAbilityContext(lines)
		return table.concat(lines, "\n")
	end

	-- The group switches sit between All Alerts and each feature's own, and IsFeatureGateOpen below reads them.
	for _, group in ipairs(ns.FEATURE_GROUPS) do
		lines[#lines + 1] =
			string.format("featureGroups.%s = %s", group.key, tostring(ns.IsFeatureGroupOn(group.features[1])))
	end
	lines[#lines + 1] = string.format("showWelcome (login line) = %s", tostring(profile.showWelcome))
	lines[#lines + 1] = ""
	for _, key in ipairs(ns.FEATURE_KEYS) do
		local feature = profile[key]
		if type(feature) ~= "table" then
			lines[#lines + 1] = string.format("%s: missing from the profile", key)
		else
			-- Only the questions this feature asks, in tab order: a key for a tab that never shows it reads as a setting the player could not find.
			local scope = {}
			for _, option in ipairs(ns.FEATURE_SCOPE_OPTIONS[key]) do
				scope[#scope + 1] = option .. "=" .. tostring(feature[option])
			end
			lines[#lines + 1] = string.format(
				"%s: enabled=%s %s -> IsFeatureGateOpen=%s",
				key,
				tostring(feature.enabled),
				table.concat(scope, " "),
				tostring(ns:IsFeatureGateOpen(feature))
			)
		end
	end
	lines[#lines + 1] = ""

	-- The seat every role dropdown reads (Healer rungs count only the group finder's Healer role; Incapacitated opens its line on it). ns.playerGUID tells the player's own casts, deaths and whisper bids from everybody else's.
	local _, playerClass = UnitClass("player")
	lines[#lines + 1] = string.format(
		"player = %s level %s, ns.playerGUID matches = %s",
		tostring(playerClass),
		tostring(UnitLevel("player")),
		tostring(ns.playerGUID ~= nil and ns.playerGUID == UnitGUID("player"))
	)
	lines[#lines + 1] = string.format(
		"ns.IsPlayerTank() = %s, ns.IsPlayerHealer() = %s, UnitGroupRolesAssigned(player) = %s",
		tostring(ns.IsPlayerTank()),
		tostring(ns.IsPlayerHealer()),
		tostring(type(UnitGroupRolesAssigned) == "function" and UnitGroupRolesAssigned("player") or nil)
	)
	lines[#lines + 1] = string.format("IsInGroup() = %s", tostring(IsInGroup()))
	lines[#lines + 1] = string.format("IsInRaid() = %s", tostring(IsInRaid()))
	lines[#lines + 1] = string.format("IsInInstance() = %s, %s", tostring(inInstance), tostring(instanceType))
	lines[#lines + 1] = ""

	-- The cheapest way to see which rung a mob lands on. A mob nobody targets is classified off its name plate, so with no plates it goes unanswered and passes every rung.
	if type(C_NamePlate) == "table" and type(C_NamePlate.GetNamePlates) == "function" then
		lines[#lines + 1] = string.format("Name plates on screen = %d", #C_NamePlate.GetNamePlates())
	end
	if UnitExists("target") then
		local targetGUID = UnitGUID("target")
		local tier = ns.GetEnemyTier(targetGUID)
		lines[#lines + 1] = string.format(
			"target = %s (%s, level %s) -> Against rung %s",
			tostring(GetUnitName("target")),
			tostring(UnitClassification("target")),
			tostring(UnitLevel("target")),
			tier and ns.TARGET_RUNGS[tier] or "nil (not an enemy, or unanswerable)"
		)
		-- Your taunt on a mob already on you is a refresh, a parry on a mob with nobody on record, and your cold opener on a mob on somebody else: all stay quiet.
		local holder = "nobody yet"
		if ns.EnemyWasAlreadyOn(targetGUID, ns.playerGUID) then
			holder = "you"
		elseif ns.EnemyIsOnSomeoneElse(targetGUID, ns.playerGUID) then
			holder = "somebody else"
		end
		lines[#lines + 1] = "Target last seen swinging at (combat log) = " .. holder
	else
		lines[#lines + 1] = "target = none"
	end
	lines[#lines + 1] = ""
	lines[#lines + 1] = string.format("ns:IsAlertGateOpen() = %s", tostring(ns:IsAlertGateOpen()))
	lines[#lines + 1] = string.format(
		"COMBAT_LOG_EVENT_UNFILTERED registered = %s",
		tostring(ns.eventFrame:IsEventRegistered("COMBAT_LOG_EVENT_UNFILTERED") and true or false)
	)

	-- Secret auras, where this client has them, are why an Incapacitated line drops its dispel type.
	if type(C_Secrets) == "table" and type(C_Secrets.ShouldAurasBeSecret) == "function" then
		lines[#lines + 1] =
			string.format("C_Secrets.ShouldAurasBeSecret() = %s", tostring(C_Secrets.ShouldAurasBeSecret()))
	end

	lines[#lines + 1] = ""

	--[[
	    Which signal is in force comes first (raid: only the Main Tank assignment
	    counts and the TANK role is ignored; else the role; Features/Utilities.lua
	    says why), and in a raid the ignored tags are listed so a healer still
	    wearing a dungeon-queue Tank tag shows up as that. Each carries its class:
	    Bad Priests only warns about a shield on a tank of a rage class.
	]]
	local inRaid = IsInRaid()
	local hasRoles = type(UnitGroupRolesAssigned) == "function"
	local tanks, ignoredTags = {}, {}
	local function NoteUnit(unit)
		local _, class = UnitClass(unit)
		local entry = string.format(
			"%s (%s, %s%s)",
			unit,
			tostring(GetUnitName(unit, true)),
			tostring(class),
			class and ns.RAGE_TANK_CLASSES[class] and ", rage" or ""
		)
		-- ns.GroupHasTank skips a tank who is dead or offline.
		if UnitIsDeadOrGhost(unit) then
			entry = entry .. " dead"
		elseif not UnitIsConnected(unit) then
			entry = entry .. " offline"
		end
		if ns.IsUnitTank(unit) then
			tanks[#tanks + 1] = entry
		elseif inRaid and hasRoles and UnitGroupRolesAssigned(unit) == "TANK" then
			ignoredTags[#ignoredTags + 1] = entry
		end
	end
	NoteUnit("player")
	if inRaid then
		for index = 1, GetNumGroupMembers() do
			local unit = "raid" .. index
			if UnitGUID(unit) ~= UnitGUID("player") then
				NoteUnit(unit)
			end
		end
	elseif IsInGroup() then
		for index = 1, 4 do
			NoteUnit("party" .. index)
		end
	end
	local rule = inRaid and "in a raid only the Main Tank assignment counts"
		or "outside a raid the group finder's Tank role counts"
	if #tanks == 0 then
		lines[#lines + 1] = "Tanks: none (" .. rule .. "; a tab with either tank scope set never fires without one)"
	else
		lines[#lines + 1] = "Tanks (" .. rule .. "): " .. table.concat(tanks, ", ")
	end
	if #ignoredTags > 0 then
		lines[#lines + 1] = "Tank role tags ignored in a raid: " .. table.concat(ignoredTags, ", ")
	end
	lines[#lines + 1] = string.format("ns.GroupHasTank() = %s (a tank must also be alive)", tostring(ns.GroupHasTank()))

	AppendAnnounceContext(lines)
	AppendSectionLines(lines, profile)
	AppendArmorContext(lines, profile)
	AppendSoundContext(lines)
	AppendPetCheckContext(lines, profile)
	AppendAbilityContext(lines)
	AppendPeerPressureContext(lines)

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Name Lookups
--------------------------------------------------------------------------------

-- Records shown by this client's name, for the Localization tab's Game Names report. Class names in both genders (ns.ClassName); a spell can load late, so its row asks for every trigger and the report polls.
local function AbilityLookup(listName, index, entry)
	return {
		constant = string.format("%s[%d] %s %s", listName, index, entry.class, entry.category),
		kind = "spell",
		id = entry.triggers[1],
		lookup = function()
			local name
			for _, spellId in ipairs(entry.triggers) do
				name = ns.GetSpellNameAndIcon(spellId) or name
			end
			return name
		end,
		request = function()
			for _, spellId in ipairs(entry.triggers) do
				C_Spell.RequestLoadSpellData(spellId)
			end
		end,
	}
end

local function ClassLookup(class, sex)
	return {
		constant = (sex == 3 and "CLASS_FEMALE " or "CLASS ") .. class,
		kind = "class",
		id = class,
		lookup = function()
			return ns.ClassName(class, sex)
		end,
	}
end

-- ns.SampleSpell answers L["UNKNOWN_SPELL"] for a spell this client cannot name, so that answer is the NIL here.
local function SampleLookup(key, spellId)
	return {
		constant = "SAMPLE_SPELL_IDS." .. key,
		kind = "spell",
		id = spellId,
		lookup = function()
			local name = ns.SampleSpell(spellId)
			if name == L["UNKNOWN_SPELL"] then
				return nil
			end
			return name
		end,
		request = function()
			C_Spell.RequestLoadSpellData(spellId)
		end,
	}
end

local function InterruptLookup(spellId)
	return {
		constant = "INTERRUPT_SPELLS[" .. spellId .. "]",
		kind = "spell",
		id = spellId,
		lookup = function()
			return (ns.GetSpellNameAndIcon(spellId))
		end,
		request = function()
			C_Spell.RequestLoadSpellData(spellId)
		end,
	}
end

ns.DIAGNOSTIC_NAME_LOOKUPS = {}
for _, listName in ipairs({ "ABILITIES", "PEER_PRESSURE_ABILITIES" }) do
	for index, entry in ipairs(ns[listName] or {}) do
		ns.DIAGNOSTIC_NAME_LOOKUPS[#ns.DIAGNOSTIC_NAME_LOOKUPS + 1] = AbilityLookup(listName, index, entry)
	end
end
for _, class in ipairs(ns.DEATH_CLASSES) do
	ns.DIAGNOSTIC_NAME_LOOKUPS[#ns.DIAGNOSTIC_NAME_LOOKUPS + 1] = ClassLookup(class)
	ns.DIAGNOSTIC_NAME_LOOKUPS[#ns.DIAGNOSTIC_NAME_LOOKUPS + 1] = ClassLookup(class, 3)
end
for _, key in ipairs(SortedKeys(ns.SAMPLE_SPELL_IDS)) do
	ns.DIAGNOSTIC_NAME_LOOKUPS[#ns.DIAGNOSTIC_NAME_LOOKUPS + 1] = SampleLookup(key, ns.SAMPLE_SPELL_IDS[key])
end
-- Only WoW Forever names these; the other folders' tables are there for the shape every folder shares.
if ns.FLAVOR == "Camelot" then
	for _, spellId in ipairs(SortedKeys(ns.INTERRUPT_SPELLS or {})) do
		ns.DIAGNOSTIC_NAME_LOOKUPS[#ns.DIAGNOSTIC_NAME_LOOKUPS + 1] = InterruptLookup(spellId)
	end
end

--------------------------------------------------------------------------------
-- Message Length
--------------------------------------------------------------------------------

--[[
    Alert lines are announced through ns:Alert (WoW Forever's through
    ns:DeliverAlert) and end in ns:BuildAnnounceMessage, which this measures in
    the Send Messages In language. Tank Deaths' class log is print-only and left
    out. Whispers are the player's own words, so each default is measured in
    every language it can be sent in, through ns.FillWhisper (WHISPER_TOKENS).
]]
local ALERT_FORMATS = {
	{ "TAUNT_SUCCESS", "player", "spell", "target" },
	{ "TAUNT_MISSED", "player", "spell", "target" },
	{ "TAUNT_RESISTED", "player", "spell", "target" },
	{ "TAUNT_FAILED", "player", "spell", "target" },
	{ "TAUNT_IMMUNE", "target", "player", "spell" },
	{ "TAUNT_AOE", "player", "spell" },
	{ "INTERRUPT", "player", "spell", "target", "spell" },
	{ "FEAR_SUCCESS", "player", "spell", "target" },
	{ "FEAR_AOE", "player", "spell" },
	{ "NOVA", "player", "spell", "target" },
	{ "NOVA_AOE", "player", "spell" },
	{ "SHIELD_WARNING", "player", "spell", "player" },
	{ "BAD_PET", "player", "player", "spell", "target" },
	{ "BAD_PET_AOE", "player", "player", "spell" },
	{ "BAD_PET_UNKNOWN_OWNER", "player", "spell", "target" },
	{ "BAD_PET_UNKNOWN_OWNER_AOE", "player", "spell" },
	{ "PARRY_WARNING", "player", "target" },
	{ "ARMOR_REPORT", "target", "elapsed" },
	{ "COLD_OPENER_MISS", "player", "spell", "target" },
	{ "COLD_OPENER_DODGE", "player", "spell", "target" },
	{ "COLD_OPENER_PARRY", "player", "spell", "target" },
	{ "COLD_OPENER_BLOCK", "player", "spell", "target" },
	{ "COLD_OPENER_IMMUNE", "player", "spell", "target" },
	{ "COLD_OPENER_RESIST", "player", "spell", "target" },
	{ "INCAPACITATED", "seat", "seconds", "player", "spell", "dispel", "boss" },
	{ "INCAPACITATED_PLAIN", "seat", "seconds", "player", "spell", "boss" },
	{ "INCAPACITATED_INDEFINITE", "seat", "player", "spell", "dispel", "boss" },
	{ "INCAPACITATED_PLAIN_INDEFINITE", "seat", "player", "spell", "boss" },
	{ "TANK_DEATHS_TANK_LINE", "player" },
	{ "PEER_PRESSURE", "player", "spell" },
	{ "PEER_PRESSURE_TARGET", "player", "spell", "player" },
	{ "PARRY_CONFESSION", "confession", "count" },
	{ "FOREVER_TAUNT_NO_TARGET", "player", "spell" },
	{ "FOREVER_INTERRUPT", "player", "spell", "target" },
	{ "FOREVER_INTERRUPT_NO_TARGET", "player", "spell" },
}

-- Each whisper's tokens and the widest part each one becomes (the pet's AOE {target} is measured as a mob's name).
local WHISPER_TOKENS = {
	nova = { name = "name", spell = "spell" },
	parry = { name = "name", target = "boss" },
	pet = { name = "name", pet = "name", spell = "spell", target = "boss" },
	shield = { name = "name", spell = "spell", tank = "name" },
}

-- Twelve two-byte letters is the longest name a line can carry (a name is at most twelve letters, a Latin or Cyrillic letter at most two bytes); no player name is stored to measure instead.
local LONGEST_PLAYER_NAME = string.rep("Ж", 12)

local function Longest(values)
	local best = ""
	for _, value in ipairs(values) do
		if type(value) == "string" and #value > #best then
			best = value
		end
	end
	return best
end

-- The widest value each kind of part takes, rendered the way the line will be: names from this client, words in the language sent lines go out in.
local function WidestParts()
	local spells = {}
	for _, group in ipairs(ns.ABILITY_GROUPS) do
		spells[#spells + 1] = ns.RenderAlertPart(ns.SpellPart(group.maxRankId, group.name), false)
	end
	-- WoW Forever's interrupt line names the player's interrupt, which no ability row carries.
	if ns.FLAVOR == "Camelot" then
		for spellId in pairs(ns.INTERRUPT_SPELLS or {}) do
			spells[#spells + 1] = ns.RenderAlertPart(ns.SpellPart(spellId), false)
		end
	end
	local bosses = {}
	for _, boss in ipairs(ns.SAMPLE_BOSSES) do
		bosses[#bosses + 1] = boss
	end
	local seats = { ns.GetSentString("INCAPACITATED_ROLE_TANK"), ns.GetSentString("INCAPACITATED_ROLE_HEALER") }
	for _, class in ipairs(ns.DEATH_CLASSES) do
		seats[#seats + 1] = ns.RenderAlertPart(ns.ClassPart(class, 2), false)
		seats[#seats + 1] = ns.RenderAlertPart(ns.ClassPart(class, 3), false)
	end
	local dispels = {}
	for _, suffix in pairs(ns.DISPEL_TYPES) do
		dispels[#dispels + 1] = ns.GetSentString("DISPEL_" .. suffix)
	end
	local boss = Longest(bosses)
	return {
		player = ns.RenderAlertPart(ns.PlayerPart(LONGEST_PLAYER_NAME), false),
		name = ns.ShortName(LONGEST_PLAYER_NAME),
		spell = Longest(spells),
		target = ns.RenderAlertPart(ns.TargetPart(boss, 8), false),
		boss = boss,
		seat = Longest(seats),
		seconds = string.format(
			ns.GetSentString("INCAPACITATED_SECONDS"),
			ns.INCAPACITATED_LONG_THRESHOLDS[#ns.INCAPACITATED_LONG_THRESHOLDS]
		),
		dispel = Longest(dispels),
		elapsed = "99.9",
		confession = ns.RenderAlertPart(ns.GetParryConfession(ns.db.profile.badParryMonkeys.monkey), false),
		count = 9999,
	}
end

function ns:BuildMessageLengthReport()
	local lines = { GetClientHeader(), "" }
	local widest = WidestParts()
	local limit = ns.CHAT_MESSAGE_MAX_LENGTH
	for _, row in ipairs(ALERT_FORMATS) do
		local args = {}
		for index = 2, #row do
			args[#args + 1] = widest[row[index]]
		end
		local message = ns:BuildAnnounceMessage(row[1], unpack(args))
		if message then
			lines[#lines + 1] = string.format(
				"[%s] %s: %d / %d bytes: %s",
				#message > limit and "OVER" or "OK",
				row[1],
				#message,
				limit,
				(message:gsub("|", "||"))
			)
		else
			lines[#lines + 1] = string.format("[MISSING] %s: no format in this locale", row[1])
		end
	end
	for _, kind in ipairs(ns.WHISPER_KINDS) do
		local values = {}
		for token, part in pairs(WHISPER_TOKENS[kind]) do
			values[token] = widest[part]
		end
		for _, language in ipairs(ns.MESSAGE_LANGUAGES) do
			local message = ns.FillWhisper(language[kind], values)
			lines[#lines + 1] = string.format(
				"[%s] WHISPER %s %s: %d / %d bytes: %s",
				#message > limit and "OVER" or "OK",
				kind,
				language.locale,
				#message,
				limit,
				(message:gsub("|", "||"))
			)
		end
	end
	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Validate Data Sources
--------------------------------------------------------------------------------

--[[
    One report row per entry on the Data tab (Diagnostics/Options-Diagnostics.lua).
    The label is the file's table-name part, so ns.DataSourceFileName can name the
    file this client's folder built. Abilities, Peer Pressure Abilities and Armor
    Debuffs list spell ids inside each row, so their sources answer once per id,
    keyed by rank; Items is keyed by item id, Sample Spells by name, Interrupts by
    spell id. DATA_ROW_NAME is the client's name for the row's first resolving id,
    so a disagreeing NAME is an id from a different spell unless marked renamed.
]]
local function IdCollector(field)
	return function(rows)
		local entries = {}
		for _, row in ipairs(rows) do
			for rank, id in ipairs(row[field] or {}) do
				entries[#entries + 1] = { id = id, key = rank, row = row }
			end
		end
		return entries
	end
end

local function RowField(field)
	return function(_, row)
		return row[field]
	end
end

local function Rank(rank)
	return rank
end

local function RowName(field)
	return function(_, row)
		for _, spellId in ipairs(row[field] or {}) do
			local name = ns.GetSpellNameAndIcon(spellId)
			if name then
				return name
			end
		end
		return nil
	end
end

local function Tracked(field, isTracked)
	return function(rank, row)
		return isTracked(row[field][rank])
	end
end

ns.DIAGNOSTIC_DATA_SOURCES = {
	-- { label, sources = { { table, kind, rowId or collect, dataColumns } } }
	{
		label = "Abilities",
		sources = {
			{
				table = "ABILITIES",
				kind = "spell",
				collect = IdCollector("triggers"),
				dataColumns = {
					{ "DATA_CLASS", RowField("class") },
					{ "DATA_CATEGORY", RowField("category") },
					{ "DATA_DETECTION", RowField("detection") },
					{ "DATA_IS_AOE", RowField("isAoe") },
					{ "DATA_KIND_CHOICE", RowField("kindChoice") },
					{ "DATA_RENAMED", RowField("renamed") },
					{ "DATA_RANK", Rank },
					{ "DATA_ROW_NAME", RowName("triggers") },
					{
						"DATA_TRACKED",
						Tracked("triggers", function(spellId)
							return ns.ABILITY_MAP[spellId] ~= nil
						end),
					},
				},
			},
		},
	},
	-- Abilities' shape less the three columns that never vary here (COOLDOWN, CAST, not AOE), plus shipsOff.
	{
		label = "Peer-Pressure-Abilities",
		sources = {
			{
				table = "PEER_PRESSURE_ABILITIES",
				kind = "spell",
				collect = IdCollector("triggers"),
				dataColumns = {
					{ "DATA_CLASS", RowField("class") },
					{ "DATA_SHIPS_OFF", RowField("shipsOff") },
					{ "DATA_RANK", Rank },
					{ "DATA_ROW_NAME", RowName("triggers") },
					{
						"DATA_TRACKED",
						Tracked("triggers", function(spellId)
							return ns.ABILITY_MAP[spellId] ~= nil
						end),
					},
				},
			},
		},
	},
	{
		label = "Armor-Debuffs",
		sources = {
			{
				table = "ARMOR_DEBUFFS",
				kind = "spell",
				collect = IdCollector("ids"),
				dataColumns = {
					{ "DATA_KEY", RowField("key") },
					{ "DATA_SATISFIES", RowField("satisfies") },
					{ "DATA_STACKS", RowField("stacks") },
					{ "DATA_REQUIRES_CLASS", RowField("requiresClass") },
					{ "DATA_SETTING", RowField("setting") },
					{ "DATA_RENAMED", RowField("renamed") },
					{ "DATA_RANK", Rank },
					{ "DATA_ROW_NAME", RowName("ids") },
					{ "DATA_TRACKED", Tracked("ids", ns.IsArmorDebuffSpell) },
				},
			},
		},
	},
	-- DATA_SPELL is the spell the row records, so a disagreement with the item's own spell is an item id belonging to another item. DATA_TRACKED marks items whose spell an Abilities row listens for.
	{
		label = "Items",
		sources = {
			{
				table = "ITEMS",
				kind = "item",
				rowId = function(itemId)
					return itemId
				end,
				dataColumns = {
					{ "DATA_KIND", RowField("kind") },
					{ "DATA_VIA", RowField("via") },
					{ "DATA_ON", RowField("on") },
					{ "DATA_SPELL", RowField("spell") },
					{
						"DATA_TRACKED",
						function(_, row)
							return ns.ABILITY_MAP[row.spell] ~= nil
						end,
					},
				},
			},
		},
	},
	-- Keyed by the name each Options/ file asks for; the key is the row's whole story, so the only shipped column.
	{
		label = "Sample-Spells",
		sources = {
			{
				table = "SAMPLE_SPELL_IDS",
				kind = "spell",
				rowId = function(_, spellId)
					return spellId
				end,
				dataColumns = {
					{
						"DATA_KEY",
						function(key)
							return key
						end,
					},
				},
			},
		},
	},
	-- Only WoW Forever reads these; other folders ship the table for the shared shape, empty on some. The id is the whole story, so no shipped column.
	{
		label = "Interrupts",
		sources = {
			{
				table = "INTERRUPT_SPELLS",
				kind = "spell",
				rowId = function(spellId)
					return spellId
				end,
			},
		},
	},
}

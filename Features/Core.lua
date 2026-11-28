local ADDON_NAME, ns = ...

--------------------------------------------------------------------------------
-- Version
--------------------------------------------------------------------------------

-- The nil branch is load-bearing: an unpackaged metadata read is nil, and testing "@" first would error on the local-dev path.
local version = C_AddOns.GetAddOnMetadata(ADDON_NAME, "Version")
if not version or version:find("@", 1, true) then
	version = "Dev"
end
ns.Version = version

--------------------------------------------------------------------------------
-- Event Dispatch
--------------------------------------------------------------------------------

-- WoW Forever forbids the combat log: registering it raises ADDON_ACTION_FORBIDDEN, which pcall can't catch. Its list is the player's own casts (Forever-Casts.lua).
local HAS_COMBAT_LOG = ns.FLAVOR ~= "Camelot"

local UNIT_EVENTS = {
	UNIT_SPELLCAST_SENT = true,
	UNIT_SPELLCAST_SUCCEEDED = true,
}

if HAS_COMBAT_LOG then
	ns.EVENT_NAMES = {
		"PLAYER_LOGIN",
		"PLAYER_ENTERING_WORLD",
		"ZONE_CHANGED_NEW_AREA",
		"CHAT_MSG_ADDON",
		"UNIT_SPELLCAST_INTERRUPTED",
		-- Joining a raid group restarts Parry Monkey's count.
		"GROUP_ROSTER_UPDATE",
		-- Registered flat, not through UpdateCombatLogRegistration: it fires only when crowd controlled, and its handler asks the Incapacitated tab's own gates.
		"LOSS_OF_CONTROL_ADDED",
		"COMBAT_LOG_EVENT_UNFILTERED",
		-- Registered only while the pet check waits for a pet bar (ns.ListenForPetBar).
		"PET_BAR_UPDATE",
	}
else
	ns.EVENT_NAMES = {
		"PLAYER_LOGIN",
		"PLAYER_ENTERING_WORLD",
		"ZONE_CHANGED_NEW_AREA",
		"UNIT_SPELLCAST_SENT",
		"UNIT_SPELLCAST_SUCCEEDED",
		-- Every unit's, nameplates included: the enemy whose cast an interrupt stopped.
		"UNIT_SPELLCAST_INTERRUPTED",
		"UNIT_SPELLCAST_CHANNEL_STOP",
		-- Registered only while the pet check waits for a pet bar (ns.ListenForPetBar).
		"PET_BAR_UPDATE",
	}
end

-- Feature files append per-fight resets; Core runs them on PLAYER_ENTERING_WORLD.
ns.stateResets = {}

-- Each event's handler name, built once: PLAYER_LOGIN is handled by ns:OnPlayerLogin.
local EVENT_HANDLERS = {}
for _, event in ipairs(ns.EVENT_NAMES) do
	EVENT_HANDLERS[event] = "On"
		.. event:lower():gsub("(%a)(%a*)_?", function(first, rest)
			return first:upper() .. rest
		end)
end

local frame = CreateFrame("Frame")
ns.eventFrame = frame

frame:SetScript("OnEvent", function(_, event, ...)
	if ns.diagnostics and ns.diagnostics.logging then
		ns:LogEvent(event, ...)
	end
	local name = EVENT_HANDLERS[event]
	local handler = name and ns[name]
	if handler then
		handler(ns, ...)
	end
end)

-- Owned by UpdateCombatLogRegistration and ns.ListenForPetBar, so they're heard only while needed.
local ON_DEMAND_EVENTS = {
	COMBAT_LOG_EVENT_UNFILTERED = true,
	PET_BAR_UPDATE = true,
}

for _, event in ipairs(ns.EVENT_NAMES) do
	if UNIT_EVENTS[event] then
		frame:RegisterUnitEvent(event, "player", "pet")
	elseif not ON_DEMAND_EVENTS[event] then
		frame:RegisterEvent(event)
	end
end

function ns.ListenForPetBar(on)
	if on then
		frame:RegisterEvent("PET_BAR_UPDATE")
	else
		frame:UnregisterEvent("PET_BAR_UPDATE")
	end
end

local function UpdateCombatLogRegistration()
	if not HAS_COMBAT_LOG then
		return
	end
	if ns:IsAlertGateOpen() then
		frame:RegisterEvent("COMBAT_LOG_EVENT_UNFILTERED")
	else
		frame:UnregisterEvent("COMBAT_LOG_EVENT_UNFILTERED")
	end
end

-- For an option whose switch decides whether the combat log is registered: it runs this, then ns.RefreshSettings().
ns.UpdateCombatLogRegistration = UpdateCombatLogRegistration

--------------------------------------------------------------------------------
-- Saved Variables
--------------------------------------------------------------------------------

--[[
    MIGRATION (remove after 2026-11-27): Parries left Tanking Tools for the Bad
    Parry Monkeys tab. A player who tuned the section keeps their settings, and
    one who had it running (Tanking Tools on, Parries not switched off) keeps it
    running, with Tanking Tools' scope answers and the whisper the old section
    shipped on. The flag stops it running twice,
    since a profile that never saved a Parries change leaves nothing to clear.
]]
local function MergeInto(target, source)
	for key, value in pairs(source) do
		if type(value) == "table" and type(target[key]) == "table" then
			MergeInto(target[key], value)
		else
			target[key] = value
		end
	end
end

local function MigrateParries(profile)
	if profile.parriesMigrated then
		return
	end
	profile.parriesMigrated = true

	local tankingTools = profile.tankingTools
	local old = tankingTools.parry
	tankingTools.parry = nil

	local feature = profile.badParryMonkeys
	if old then
		MergeInto(feature.alert, old)
	end
	if tankingTools.enabled then
		feature.enabled = true
		feature.alert.whisper = not (old and old.whisper == false)
		feature.roleScope = tankingTools.roleScope
		feature.groupHasTank = tankingTools.groupHasTank
		feature.instanceOnly = tankingTools.instanceOnly
	end
end

--[[
    MIGRATION (remove after 2026-11-27): an alert row's one destination,
    { enabled, output }, became { print, announce }. A row switched off stays
    off. Otherwise it keeps printing, and an old Party Only or whole-group
    announce keeps announcing there, with the print as its fallback. A row the
    profile never changed holds neither old key, and the new defaults already
    mean what the old ones did. Runs after MigrateParries, which can carry an
    old-shape row into Bad Parry Monkeys.
]]
local OLD_OUTPUT_ANNOUNCE = { PRINT = "NEVER", PARTY = "PARTY", ANNOUNCE = "GROUP" }
local ROW_KEYS = { "mine", "others", "short", "long" }

local function MigrateRowOutputs(profile)
	for _, featureKey in ipairs(ns.FEATURE_KEYS) do
		for _, section in pairs(profile[featureKey]) do
			if type(section) == "table" then
				for _, rowKey in ipairs(ROW_KEYS) do
					local row = section[rowKey]
					if type(row) == "table" and (row.output ~= nil or row.enabled ~= nil) then
						if row.enabled == false then
							row.print, row.announce = false, "NEVER"
						else
							row.print, row.announce = true, OLD_OUTPUT_ANNOUNCE[row.output] or "NEVER"
						end
						row.enabled, row.output = nil, nil
					end
				end
			end
		end
	end
end

function ns:ApplyProfile()
	MigrateParries(ns.db.profile) -- MIGRATION (remove after 2026-11-27)
	MigrateRowOutputs(ns.db.profile) -- MIGRATION (remove after 2026-11-27)
	UpdateCombatLogRegistration()
	ns:ApplyMinimapButton()
	ns.RefreshSettings()
end

--------------------------------------------------------------------------------
-- Other-Client Characters
--------------------------------------------------------------------------------

--[[
    AceDB keys a character "Name - Realm" on realm clients and "First Last" on
    realm-free ones (WoW Forever), so a key shaped the other way came from a
    copied WTF folder: its char section, profile choice and, unless in use, its
    profile go.
]]
local REALM_KEY_SEPARATOR = " - "

---@param characterKey any
---@param realmClient boolean
---@return boolean
local function IsOtherClientKey(characterKey, realmClient)
	if type(characterKey) ~= "string" then
		return true
	end
	return (characterKey:find(REALM_KEY_SEPARATOR, 1, true) ~= nil) ~= realmClient
end

---@param sv table # the saved table, or one of its namespaces
---@param realmClient boolean
---@param profilesInUse table<string, boolean>
---@return nil
local function PruneSavedTable(sv, realmClient, profilesInUse)
	local pruned = {}
	for _, section in ipairs({ "char", "profileKeys" }) do
		local characters = sv[section]
		if type(characters) == "table" then
			for characterKey in pairs(characters) do
				if IsOtherClientKey(characterKey, realmClient) then
					characters[characterKey] = nil
					pruned[characterKey] = true
				end
			end
		end
	end
	if type(sv.profiles) == "table" then
		for characterKey in pairs(pruned) do
			if not profilesInUse[characterKey] then
				sv.profiles[characterKey] = nil
			end
		end
	end
end

---@return nil
local function PruneOtherClientCharacters()
	local currentKey = ns.db.keys and ns.db.keys.char
	local sv = ns.db.sv
	if type(currentKey) ~= "string" or type(sv) ~= "table" then
		return
	end
	local realmClient = currentKey:find(REALM_KEY_SEPARATOR, 1, true) ~= nil
	local profilesInUse = { [ns.db.keys.profile or ""] = true }
	for characterKey, profileName in pairs(sv.profileKeys or {}) do
		if not IsOtherClientKey(characterKey, realmClient) then
			profilesInUse[profileName] = true
		end
	end
	PruneSavedTable(sv, realmClient, profilesInUse)
	for _, namespace in pairs(sv.namespaces or {}) do
		if type(namespace) == "table" then
			PruneSavedTable(namespace, realmClient, profilesInUse)
		end
	end
end

--------------------------------------------------------------------------------
-- Message Language
--------------------------------------------------------------------------------

--[[
    MIGRATION (remove after 2026-12-27): before Send Messages In, every whisper
    and every announced line went out in the client's own language. A profile
    that had a whisper switched on, or any row announcing, keeps sending in that
    language: it gets the client's locale as its message language, when
    Data/Message-Languages.lua lists it, and that language's default for each
    whisper whose text it never saved. Read from the raw saved table before
    AceDB fills in defaults, since a value left at its default is simply absent
    there: a whisper or an announce missing from the raw profile is on when it
    ships on. A row is counted whether or not its section is switched on, so
    switching one on later never changes its language either. Runs once per
    account, stamped in OnPlayerLogin, so a player who later picks English is
    never switched back.
]]
local function RawWhisperSettings(profile, kind, create)
	local node = profile
	for _, key in ipairs(ns.WHISPER_PATHS[kind]) do
		if node[key] == nil and create then
			node[key] = {}
		end
		node = node[key]
		if type(node) ~= "table" then
			return nil
		end
	end
	return node
end

local function HasWhisperOn(profile)
	for _, kind in ipairs(ns.WHISPER_KINDS) do
		local settings = RawWhisperSettings(profile, kind)
		local on = settings and settings.whisper
		if on == nil then
			on = ns.GetWhisperSettings(kind, ns.DATABASE_DEFAULTS.profile).whisper
		end
		if on == true then
			return true
		end
	end
	return false
end

--[[
    Whether any row under a raw saved node announces, walking the shipped
    defaults so every row is found, Forever's and Tanking Tools' included. A
    row still in the shape before Print and Announce ({ enabled, output }) is
    read the way MigrateRowOutputs will read it.
]]

local function HasAnnounceOn(raw, defaults)
	for key, default in pairs(defaults) do
		if type(default) == "table" then
			local node = type(raw) == "table" and raw[key] or nil
			if default.announce ~= nil then
				local row = type(node) == "table" and node or {}
				local announce = row.announce
				if announce == nil and (row.output ~= nil or row.enabled ~= nil) then
					announce = row.enabled ~= false and OLD_OUTPUT_ANNOUNCE[row.output] or "NEVER"
				end
				if announce == nil then
					announce = default.announce
				end
				if ns.ResolveChoice(announce, ns.ANNOUNCE_SCOPES, ns.ANNOUNCE_SCOPE_DEFAULT) ~= "NEVER" then
					return true
				end
			elseif HasAnnounceOn(node, default) then
				return true
			end
		end
	end
	return false
end

local function MigrateMessageLanguage()
	local sv = _G[ns.SAVED_VARIABLES_NAME]
	if type(sv) ~= "table" or sv.messageLanguageMigrated then
		return
	end
	local locale = GetLocale()
	if locale == ns.DEFAULT_MESSAGE_LANGUAGE or not ns.GetMessageLanguageInfo(locale) then
		return
	end
	for _, profile in pairs(type(sv.profiles) == "table" and sv.profiles or {}) do
		if
			type(profile) == "table"
			and profile.messageLanguage == nil
			and (HasWhisperOn(profile) or HasAnnounceOn(profile, ns.DATABASE_DEFAULTS.profile))
		then
			profile.messageLanguage = locale
			for _, kind in ipairs(ns.WHISPER_KINDS) do
				local settings = RawWhisperSettings(profile, kind, true)
				if settings and settings.whisperMessage == nil then
					settings.whisperMessage = ns.GetDefaultWhisper(kind, locale)
				end
			end
		end
	end
end

--------------------------------------------------------------------------------
-- PLAYER_LOGIN
--------------------------------------------------------------------------------

function ns:OnPlayerLogin()
	MigrateMessageLanguage() -- MIGRATION (remove after 2026-12-27)
	ns.db = LibStub("AceDB-3.0"):New(ns.SAVED_VARIABLES_NAME, ns.DATABASE_DEFAULTS, true)
	PruneOtherClientCharacters()
	-- MIGRATION (remove after 2026-12-27): stamps the account so MigrateMessageLanguage runs once, fresh installs included.
	ns.db.sv.messageLanguageMigrated = true

	for _, message in ipairs({ "OnProfileChanged", "OnProfileReset", "OnProfileCopied" }) do
		ns.db.RegisterCallback(ns, message, "ApplyProfile")
	end

	ns.playerGUID = UnitGUID("player")

	C_ChatInfo.RegisterAddonMessagePrefix(ns.ADDON_MESSAGE_PREFIX)

	-- Before the panels, which draw the ability rows it produces.
	ns.BuildAbilityIndex()

	ns.RegisterOptionsPanels()
	ns:RegisterMinimapButton()
	ns:ApplyProfile()
	ns:PrintWelcome()
end

--------------------------------------------------------------------------------
-- PLAYER_ENTERING_WORLD, ZONE_CHANGED_NEW_AREA
--------------------------------------------------------------------------------

function ns:OnPlayerEnteringWorld(_, isReloadingUi)
	for _, reset in ipairs(ns.stateResets) do
		reset()
	end
	UpdateCombatLogRegistration()
	ns:CheckPetOnZoneIn(isReloadingUi)
end

function ns:OnZoneChangedNewArea()
	UpdateCombatLogRegistration()
end

local ADDON_NAME, ns = ...

local L = ns.L
local Kit = ns.MenuKit

--[[
    Drawn by the shared kit (Menu-Kit.lua); blocks mirror the root panel's
    Features section. Every switch decides whether the combat log is registered,
    so each row writes then runs ns:ApplyProfile, and the kit's afterChange ends
    every click in ns.RefreshSettings.
]]

Kit.SetText({
	on = L["MENU_ON"],
	off = L["MENU_OFF"],
	toggle = L["MENU_TOGGLE"],
	more = L["MENU_MORE"],
	moreFeatures = L["MENU_MORE_FEATURES"],
	featuresOn = L["MENU_FEATURE_COUNT_ON"],
	featuresOff = L["MENU_FEATURE_COUNT_OFF"],
})

--------------------------------------------------------------------------------
-- Settings
--------------------------------------------------------------------------------

-- A dotted path under the profile ("tankingTools.armor.enabled"): the table holding it and its last key.
local function Resolve(path)
	local node = ns.db.profile
	local parts = {}
	for part in string.gmatch(path, "[^%.]+") do
		parts[#parts + 1] = part
	end
	for index = 1, #parts - 1 do
		node = node[parts[index]]
	end
	return node, parts[#parts]
end

local function IsOn(path)
	local node, key = Resolve(path)
	return node[key] and true or false
end

local function Flip(path)
	local node, key = Resolve(path)
	node[key] = not node[key]
	ns:ApplyProfile()
end

-- A switch row; muted draws it gray while the block over it is off, and it still switches.
local function Switch(path, name, desc, muted)
	return {
		kind = "toggle",
		left = name,
		on = IsOn(path),
		leftColor = muted and "MUTED" or nil,
		rightColor = muted and "MUTED" or nil,
		tooltip = Kit.OptionTooltip(name, desc),
		onClick = function()
			Flip(path)
		end,
	}
end

--------------------------------------------------------------------------------
-- Flyouts
--------------------------------------------------------------------------------

-- The switches their group page draws, same order, captions and tooltips. Empty while the group is off, so its title loses the arrow.
local FLYOUTS = {}

for _, group in ipairs(ns.FEATURE_GROUPS) do
	FLYOUTS[group.key] = function()
		if not IsOn("featureGroups." .. group.key) then
			return {}
		end
		local entries = {}
		for _, key in ipairs(group.features) do
			entries[#entries + 1] = Switch(key .. ".enabled", L[ns.FEATURE_CAPTION_KEYS[key]], L["SCOPE_ENABLE_DESC"])
		end
		return entries
	end
end

--------------------------------------------------------------------------------
-- Tanking Tools
--------------------------------------------------------------------------------

-- Inline, not a flyout: it ships off, and a flyout would hide all of this until it was on.
local ARMOR_EXTRAS = {
	{ key = "includeFaerieFire", label = "TANKING_TOOLS_ARMOR_FAERIE_FIRE" },
	{ key = "includeRecklessness", label = "TANKING_TOOLS_ARMOR_RECKLESSNESS" },
}

local function TankingToolsRows()
	local tools = ns.db.profile.tankingTools
	local muted = not tools.enabled
	local rows = {
		Switch("tankingTools.groupHasTank", L["SCOPE_GROUP_HAS_TANK"], L["SCOPE_GROUP_HAS_TANK_DESC"], muted),
	}
	for _, tool in ipairs(ns.TANKING_TOOLS) do
		rows[#rows + 1] =
			Switch("tankingTools." .. tool.key .. ".enabled", L[tool.headerKey], L["ALERT_SECTION_ENABLE_DESC"], muted)
	end
	if tools.armor.enabled then
		for _, extra in ipairs(ARMOR_EXTRAS) do
			rows[#rows + 1] =
				Switch("tankingTools.armor." .. extra.key, L[extra.label], L[extra.label .. "_DESC"], muted)
		end
	end
	return rows
end

--------------------------------------------------------------------------------
-- Main Menu
--------------------------------------------------------------------------------

-- What each ns.FEATURES record adds to its block, keyed by its setting.
local BLOCKS = {
	["featureGroups.monitoring"] = { summary = "MONITORING_MINIMAP_SUMMARY", flyout = "monitoring" },
	["featureGroups.naughtyList"] = { summary = "NAUGHTY_LIST_MINIMAP_SUMMARY", flyout = "naughtyList" },
	["tankingTools.enabled"] = { summary = "TANKING_TOOLS_MINIMAP_SUMMARY", rows = TankingToolsRows },
	["forever.taunts.enabled"] = { summary = "FOREVER_TAUNTS_MINIMAP_SUMMARY" },
	["forever.interrupts.enabled"] = { summary = "FOREVER_INTERRUPTS_MINIMAP_SUMMARY" },
}

-- A record's switch tooltip, as the options panel draws it: a group's names the group.
local function FeatureDesc(feature)
	if feature.descName then
		return string.format(L[feature.desc], L[feature.descName])
	end
	return L[feature.desc]
end

local function BuildMainEntries()
	local profile = ns.db.profile
	local entries = {
		{ kind = "header", left = L["ADDON_TITLE"], right = ns.Version },
		Kit.Spacer(),
	}

	-- The master switch: no description, and while it's off the blocks it silences give way to a note.
	local state, stateColor = Kit.OnOff(profile.enabled)
	Kit.FeatureBlock(entries, {
		title = L["KILL_SWITCH"],
		state = state,
		stateColor = stateColor,
		note = not profile.enabled and L["MINIMAP_ALL_ALERTS_OFF"] or nil,
		toggle = {
			name = L["KILL_SWITCH_ENABLE"],
			desc = L["KILL_SWITCH_ENABLE_DESC"],
			flip = function()
				Flip("enabled")
			end,
		},
	})

	if profile.enabled then
		for _, feature in ipairs(ns.FEATURES) do
			local block = BLOCKS[feature.setting]
			state, stateColor = Kit.OnOff(IsOn(feature.setting))
			Kit.FeatureBlock(entries, {
				key = block.flyout,
				title = L[feature.name],
				state = state,
				stateColor = stateColor,
				description = L[block.summary],
				rows = block.rows and block.rows() or nil,
				toggle = {
					name = L[feature.caption],
					desc = FeatureDesc(feature),
					flip = function()
						Flip(feature.setting)
					end,
				},
			})
		end
	end

	Kit.OptionsRow(entries, L["MENU_OPTIONS"])
	return entries
end

--------------------------------------------------------------------------------
-- The Menu
--------------------------------------------------------------------------------

-- Named, so Escape closes it. ns.RefreshSettings is looked up at click time: Options-Kit defines it later in the load order.
local menu = Kit.CreateMenu({
	name = ADDON_NAME .. "Menu",
	build = BuildMainEntries,
	flyouts = FLYOUTS,
	afterChange = function()
		ns.RefreshSettings()
	end,
})

-- The button hands every click here (Minimap-Button.lua).
function ns.HandleMenuClick(anchor, button)
	return menu:HandleClick(anchor, button)
end

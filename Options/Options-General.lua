local _, ns = ...

local L = ns.L
local Kit = ns.OptionsKit

-- Keyed like ns.FEATURE_KEYS; the mini-map flyouts caption the same switches with it.
ns.FEATURE_CAPTION_KEYS = {
	taunts = "TAB_TAUNTS",
	interrupts = "TAB_INTERRUPTS",
	fears = "TAB_FEARS",
	incapacitated = "TAB_INCAPACITATED",
	tankDeaths = "TAB_TANK_DEATHS",
	badMages = "TAB_BAD_MAGES",
	badParryMonkeys = "TAB_BAD_PARRY_MONKEYS",
	badPets = "TAB_BAD_PETS",
	badPriests = "TAB_BAD_PRIESTS",
	peerPressure = "TAB_PEER_PRESSURE",
}

local FEATURE_ICONS = {
	taunts = 136080,
	interrupts = 132219, -- Kick
	fears = 136183,
	incapacitated = 135860,
	tankDeaths = 132293,
	badMages = "Interface\\Icons\\Spell_Frost_FrostNova",
	badParryMonkeys = "Interface\\Icons\\Ability_Parry",
	badPets = 132270, -- Growl
	badPriests = 135940, -- Power Word: Shield
	peerPressure = 136146,
}

local function AllAlertsOff()
	return not ns.db.profile.enabled
end

local function ChildSwitch(key)
	local toggle = ns.FeatureEnableToggle(function()
		return ns.db.profile[key]
	end, ns.FEATURE_CAPTION_KEYS[key])
	toggle.name = "|T" .. FEATURE_ICONS[key] .. ":16|t " .. toggle.name
	return toggle
end

-- A group's page: the group switch silences every feature under it without touching their own switches, so their rows stay drawn, grayed, showing what will come back. Nothing hides; the status line says when All Alerts has the page silenced.
function ns.BuildFeatureGroupOptions(group)
	local args = {
		summary = Kit.Desc(L[group.summaryKey], 1),
		summarySpace = Kit.Spacer(2),
		groupSwitch = ns.FeatureSwitch("featureGroups." .. group.key, 3),
	}
	ns.AddQuietStatus(args, 0.4)

	local function GroupOff()
		return not ns.IsFeatureGroupOn(group.features[1])
	end
	local children = {}
	for _, key in ipairs(group.features) do
		local child = ChildSwitch(key)
		child.disabled = GroupOff
		children[#children + 1] = child
	end
	args.groupFeatures = Kit.Pairs(4, nil, children)
	-- Each pair leads with a sub-option's indent cell, so the features read as the group switch's own.
	for _, pair in pairs(args.groupFeatures.args) do
		pair.args.indent = { type = "description", name = " ", width = Kit.SUB_INDENT_WIDTH, order = 0 }
	end

	return {
		type = "group",
		name = L[group.labelKey],
		args = args,
	}
end

-- Root panel; the Master Switch and Features rows follow README-Notes. Features hide while All Alerts is off.
function ns.BuildGeneralOptions()
	local args = {
		descAddon = Kit.Desc(L[ns.FLAVOR == "Camelot" and "FOREVER_DESCRIPTION" or "OPTIONS_DESCRIPTION"], 1),
		spaceWelcome0 = Kit.Spacer(2),
		showWelcome = {
			type = "toggle",
			name = L["ENABLE_WELCOME_MESSAGE"],
			desc = L["ENABLE_WELCOME_MESSAGE_DESC"],
			width = "full",
			order = 3,
			get = Kit.Get("profile", "showWelcome"),
			set = Kit.Set("profile", "showWelcome"),
		},
		toggleMinimap = {
			type = "toggle",
			name = L["ENABLE_MINIMAP_BUTTON"],
			desc = L["ENABLE_MINIMAP_BUTTON_DESC"],
			width = "full",
			order = 4,
			get = function()
				return not ns.db.profile.minimap.hide
			end,
			set = function(_, value)
				ns.db.profile.minimap.hide = not value
				ns:ApplyMinimapButton()
				ns.RefreshSettings()
			end,
		},
	}

	Kit.Section(args, "masterSwitch", 20, L["OPTIONS_MASTER_SWITCH_HEADER"])
	args.masterSwitch = {
		type = "toggle",
		name = L["KILL_SWITCH_ENABLE"],
		desc = L["KILL_SWITCH_ENABLE_DESC"],
		width = "full",
		order = 21,
		get = Kit.Get("profile", "enabled"),
		-- Decides whether the combat log is registered at all, so the write re-runs that test.
		set = Kit.Set("profile", "enabled", ns.UpdateCombatLogRegistration),
	}

	Kit.Section(args, "features", 30, L["OPTIONS_FEATURES_HEADER"], nil, AllAlertsOff)
	args.features = ns.FeatureSwitches(31)
	args.features.hidden = AllAlertsOff

	Kit.Section(args, "commands", 90, L["OPTIONS_COMMANDS_HEADER"])
	args.descCommands =
		Kit.Desc(Kit.Color("INFO", L["OPTIONS_COMMAND"]) .. "  " .. L["OPTIONS_COMMAND_DESCRIPTION"], 91)

	return {
		type = "group",
		name = L["ADDON_TITLE"],
		args = args,
	}
end

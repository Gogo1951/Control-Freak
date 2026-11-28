local _, ns = ...

local L = ns.L
local Kit = ns.OptionsKit

local LibSharedMedia = LibStub("LibSharedMedia-3.0")

--------------------------------------------------------------------------------
-- The Kit's Strings
--------------------------------------------------------------------------------

-- No item list here, so the kit's "Loading ID" line is never drawn and keeps its own default.
Kit.SetText({
	example = L["SAMPLE_EXAMPLE"],
	soundPreview = L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"],
	inCombat = L["CHAT_OPTIONS_IN_COMBAT"],
	reset = L["OPTIONS_RESET"],
})

--------------------------------------------------------------------------------
-- Control Freak's Widths
--------------------------------------------------------------------------------

--[[
    The kit owns the grid (Options/Options-Kit.lua); these derive from it here
    because the kit loads after Data/. In an inline group, AceGUI insets content
    10 px and AceConfigDialog draws 170 px to the unit, so a label that much
    narrower puts its dropdown in the shared column.
]]
ns.OPTIONS_GROUP_LABEL_WIDTH = Kit.LABEL_WIDTH - 10 / Kit.UNIT_POINTS

-- 25/170: AceConfig starts a checkbox's caption one pixel past a 24 px box and one unit is 170 px, so this blank cell lines a no-box caption up with those beside boxes; the caption gives up that width so the row still ends with its neighbors.
ns.OPTIONS_SUB_CAPTION_INDENT_WIDTH = 0.15
ns.OPTIONS_SUB_CAPTION_WIDTH = Kit.SUB_LABEL_WIDTH - ns.OPTIONS_SUB_CAPTION_INDENT_WIDTH

--------------------------------------------------------------------------------
-- Features
--------------------------------------------------------------------------------

-- Each decides whether the combat log is registered, so each writes then re-runs that test. Child features' switches live on their own tab and group page.
local function FeatureApply(write)
	return function(value)
		write(ns.db.profile, value)
		ns.UpdateCombatLogRegistration()
	end
end

ns.FEATURES = {}

if ns.FLAVOR == "Camelot" then
	for _, key in ipairs({ "taunts", "interrupts" }) do
		local tabKey = key == "taunts" and "TAB_TAUNTS" or "TAB_INTERRUPTS"
		ns.FEATURES[#ns.FEATURES + 1] = {
			store = "profile",
			setting = "forever." .. key .. ".enabled",
			name = tabKey,
			caption = tabKey,
			desc = "SCOPE_ENABLE_DESC",
			block = true,
			apply = FeatureApply(function(profile, value)
				profile.forever[key].enabled = value
			end),
		}
	end
else
	for _, group in ipairs(ns.FEATURE_GROUPS) do
		ns.FEATURES[#ns.FEATURES + 1] = {
			store = "profile",
			setting = "featureGroups." .. group.key,
			name = group.labelKey,
			caption = group.enableKey,
			desc = "OPTIONS_GROUP_ENABLE_DESC",
			-- The tooltip's %s: the group's own name.
			descName = group.labelKey,
			block = true,
			apply = FeatureApply(function(profile, value)
				profile.featureGroups[group.key] = value
			end),
		}
	end
	ns.FEATURES[#ns.FEATURES + 1] = {
		store = "profile",
		setting = "tankingTools.enabled",
		name = "TAB_TANKING_TOOLS",
		caption = "TANKING_TOOLS_ENABLE",
		desc = "SCOPE_ENABLE_DESC",
		block = true,
		apply = FeatureApply(function(profile, value)
			profile.tankingTools.enabled = value
		end),
	}
end

-- Kit.FeatureSwitch reads desc as a plain key, so a record with descName gets its tooltip filled in here.
local function FillFeatureTooltips(node)
	if node.type == "toggle" then
		for _, feature in ipairs(ns.FEATURES) do
			if feature.descName and node.name == L[feature.caption] then
				node.desc = string.format(L[feature.desc], L[feature.descName])
			end
		end
	end
	for _, child in pairs(node.args or {}) do
		FillFeatureTooltips(child)
	end
	return node
end

function ns.FeatureSwitch(setting, order, width)
	return FillFeatureTooltips(Kit.FeatureSwitch(setting, order, width))
end

function ns.FeatureSwitches(order)
	return FillFeatureTooltips(Kit.FeatureSwitches(order))
end

--------------------------------------------------------------------------------
-- Status and Headers
--------------------------------------------------------------------------------

--[[
    The status line for a page a switch elsewhere has silenced; without it a
    player can tick every box and never learn why nothing fires. featureKey is
    for a feature's own page (no parentKey), tabKey is the parent's TAB_* key,
    and every such switch ends in ns.RefreshSettings, so the line follows them.
]]
function ns.AddQuietStatus(args, order, parentKey, tabKey, featureKey)
	featureKey = featureKey or parentKey
	local function GroupOff()
		return featureKey and not ns.IsFeatureGroupOn(featureKey)
	end
	local function Silenced()
		return not ns.db.profile.enabled or GroupOff() or (parentKey and not ns.db.profile[parentKey].enabled)
	end

	-- Silver throughout, the switch's name in gold; nil while nothing is silenced, which hides the line.
	local function Text()
		if not Silenced() then
			return nil
		end
		if not ns.db.profile.enabled then
			return string.format(
				L["STATUS_ALL_ALERTS_OFF"],
				Kit.Color("TITLE", L["KILL_SWITCH"]),
				L["STATUS_OFF"],
				L["KILL_SWITCH_ENABLE"],
				L["ADDON_TITLE"]
			)
		elseif GroupOff() then
			-- The group's switch is on the group's own page, this page's parent, named with the group's own label.
			local label = L[ns.FEATURE_GROUP_OF[featureKey].labelKey]
			return string.format(L["STATUS_FEATURE_OFF"], Kit.Color("TITLE", label), L["STATUS_OFF"], label)
		end
		return string.format(L["STATUS_FEATURE_OFF"], Kit.Color("TITLE", L[tabKey]), L["STATUS_OFF"], L[tabKey])
	end

	args.quietStatus = Kit.StatusLine(Text, order)
	args.quietStatusSpace = Kit.Spacer(order + 0.3, function()
		return not Silenced()
	end)
end

--[[
    Both carry the tab's hidden predicate so a spacer cannot outlive its controls.
    trailingSpace: a notifications header omits it (the alert section opens with
    its own), an abilities header wants it. Keys are "Header..."-suffixed, apart
    from the ones Kit.Section writes, so a header and a section must not share a
    prefix.
]]
function ns.AddGatedHeader(args, key, titleKey, order, hidden, trailingSpace)
	args[key .. "HeaderSpace"] = Kit.Spacer(order, hidden)
	args[key .. "Header"] = Kit.Header(L[titleKey], order + 1, hidden)
	if trailingSpace then
		args[key .. "HeaderSpaceAfter"] = Kit.Spacer(order + 2, hidden)
	end
end

-- The caption sits behind a blank checkbox-width cell (ns.OPTIONS_SUB_CAPTION_INDENT_WIDTH) so it lines up with captions beside boxes, and gives up that width so the row ends where its neighbors do.
function ns.OptionsSubCaptionRow(order, hidden, caption, control)
	return Kit.SubRow(order, hidden, {
		{ type = "description", name = " ", width = ns.OPTIONS_SUB_CAPTION_INDENT_WIDTH },
		{
			type = "description",
			name = Kit.SubLabel(caption),
			fontSize = "medium",
			width = ns.OPTIONS_SUB_CAPTION_WIDTH,
		},
		control,
	})
end

--------------------------------------------------------------------------------
-- Sound List
--------------------------------------------------------------------------------

local soundValues = {}
local soundCount = -1

function ns.GetSoundValues()
	local list = LibSharedMedia:List("sound")
	if #list ~= soundCount then
		wipe(soundValues)
		soundValues[ns.SOUND_NONE] = L["SOUND_NONE"]
		for _, name in ipairs(list) do
			soundValues[name] = name
		end
		soundCount = #list
	end
	return soundValues
end

--------------------------------------------------------------------------------
-- Cooldown Values
--------------------------------------------------------------------------------

-- Whole minutes read as minutes and zero as "No Cooldown": "300 Second Cooldown" is arithmetic nobody should do.
function ns.BuildCooldownValues(seconds)
	local values = {}
	for _, count in ipairs(seconds) do
		if count == 0 then
			values[count] = L["COOLDOWN_NONE"]
		elseif count < 60 then
			values[count] = string.format(L["COOLDOWN_SECONDS"], count)
		else
			values[count] = string.format(L["COOLDOWN_MINUTES"], count / 60)
		end
	end
	return values
end

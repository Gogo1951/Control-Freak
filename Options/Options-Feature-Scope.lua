local _, ns = ...

local L = ns.L
local Kit = ns.OptionsKit

--------------------------------------------------------------------------------
-- Feature Scope
--------------------------------------------------------------------------------

--[[
    The block at the top of every feature tab. Everything a tab draws after it
    hides when the feature is off; the hidden predicate is baked into the
    builders rather than repeated per widget.
]]
-- Keyed as Data/Data.lua names them. gated ones decide whether COMBAT_LOG_EVENT_UNFILTERED is registered at all, so setting them re-runs that test.
local SCOPE_ROWS = {
	groupHasTank = { label = "SCOPE_GROUP_HAS_TANK", desc = "SCOPE_GROUP_HAS_TANK_DESC" },
	instanceOnly = { label = "SCOPE_INSTANCE_ONLY", desc = "SCOPE_INSTANCE_ONLY_DESC", gated = true },
}

--[[
    Scope questions that are a choice go in the slot BESIDE the feature's enable,
    as with an alert's target ladder (Options/Options-Alert-Section.lua). The slot
    holds one widget and the loop in ns.AddFeatureScope keeps the last choice it
    finds, so a tab asking two would quietly drop the first.
]]
local SCOPE_CHOICES = {
	roleScope = {
		desc = "SCOPE_ROLE_DESC",
		ladder = ns.ROLE_SCOPES,
		default = ns.ROLE_SCOPE_DEFAULT,
		labelPrefix = "SCOPE_ROLE_",
	},
}

local CHOICE_VALUES = {}
for option, choice in pairs(SCOPE_CHOICES) do
	local values = {}
	for _, rung in ipairs(choice.ladder) do
		values[rung] = L[choice.labelPrefix .. rung]
	end
	CHOICE_VALUES[option] = values
end

-- Shared by the feature's own tab and its group page's list: one setting, one tooltip. The flag decides whether the combat log is registered, so the write re-runs that test.
function ns.FeatureEnableToggle(getFeature, enableKey, width, order)
	return {
		type = "toggle",
		name = L[enableKey],
		desc = L["SCOPE_ENABLE_DESC"],
		width = width,
		order = order,
		get = function()
			return getFeature().enabled
		end,
		set = function(_, value)
			getFeature().enabled = value
			ns.UpdateCombatLogRegistration()
			ns.RefreshSettings()
		end,
	}
end

-- No header: AceConfigDialog already draws the tab's name. scopeKey names the entry in ns.FEATURE_SCOPE_OPTIONS; only tabs whose alerts are a tank's own instrument ask who is tanking.
function ns.AddFeatureScope(args, getFeature, summaryKey, enableKey, order, scopeKey)
	local hidden = function()
		return not getFeature().enabled
	end

	-- This feature's own switch being off already collapses the page to that switch.
	ns.AddQuietStatus(args, order - 0.6, nil, nil, scopeKey)

	args.scopeSummary = Kit.Desc(L[summaryKey], order)
	args.scopeSpace0 = Kit.Spacer(order + 1)

	local choiceOption
	for _, option in ipairs(ns.FEATURE_SCOPE_OPTIONS[scopeKey]) do
		if SCOPE_CHOICES[option] then
			choiceOption = option
		end
	end

	local choiceControl
	if choiceOption then
		local choice = SCOPE_CHOICES[choiceOption]
		choiceControl = {
			type = "select",
			desc = L[choice.desc],
			values = CHOICE_VALUES[choiceOption],
			sorting = choice.ladder,
			get = function()
				return ns.ResolveChoice(getFeature()[choiceOption], choice.ladder, choice.default)
			end,
			set = function(_, value)
				getFeature()[choiceOption] = value
				ns.RefreshSettings()
			end,
		}
	end
	args.scopeEnabled =
		Kit.ToggleRow(order + 2, ns.FeatureEnableToggle(getFeature, enableKey), { control = choiceControl })

	-- Each narrows the enable above, so indented and silver, marked twice over.
	local rowOrder = order + 3
	for _, option in ipairs(ns.FEATURE_SCOPE_OPTIONS[scopeKey]) do
		local row = SCOPE_ROWS[option]
		if row then
			args["scope" .. option .. "Row"] = Kit.SubToggleRow(rowOrder, hidden, {
				type = "toggle",
				name = L[row.label],
				desc = L[row.desc],
				get = function()
					return getFeature()[option]
				end,
				set = function(_, value)
					getFeature()[option] = value
					if row.gated then
						ns.UpdateCombatLogRegistration()
					end
					ns.RefreshSettings()
				end,
			})
			rowOrder = rowOrder + 1
		end
	end

	return hidden
end

local _, ns = ...

local L = ns.L
local Kit = ns.OptionsKit

local function Feature()
	return ns.db.profile.tankingTools
end

local function Section(key)
	return function()
		return ns.db.profile.tankingTools[key]
	end
end

-- Built once from ns.COLD_OPENER_WINDOWS so the ladder is declared in one place.
local coldOpenerWindows = {}
for _, seconds in ipairs(ns.COLD_OPENER_WINDOWS) do
	coldOpenerWindows[seconds] = string.format(L["TANKING_TOOLS_COLD_OPENER_WINDOW"], seconds)
end

-- The parent keeps only the feature's switch and scope rows. Options/Options.lua registers the sub-panels in this order.
ns.TANKING_TOOLS = {
	{ key = "coldOpener", headerKey = "TANKING_TOOLS_COLD_OPENER_HEADER", registry = "TankingToolsColdOpener" },
	{ key = "armor", headerKey = "TANKING_TOOLS_ARMOR_HEADER", registry = "TankingToolsArmor" },
}

function ns.BuildTankingToolsOptions()
	local args = {}
	ns.AddFeatureScope(args, Feature, "TANKING_TOOLS_SUMMARY", "TANKING_TOOLS_ENABLE", 1, "tankingTools")

	return {
		type = "group",
		name = L["TAB_TANKING_TOOLS"],
		args = args,
	}
end

-- No block header (the page title names it). Not hidden behind the Tanking Tools switch, like Tracked Abilities; a status line says when Tanking Tools or All Alerts has the tool silenced.
local function NeverHidden()
	return false
end

local function ToolPanel(key, options)
	local args = {}
	ns.AddQuietStatus(args, 0.4, "tankingTools", "TAB_TANKING_TOOLS")
	options.noHeader = true
	ns.AddWhoseAlertSection(args, key, Section(key), 1, NeverHidden, options)
	return {
		type = "group",
		name = Kit.SubPanelTitle(L["TAB_TANKING_TOOLS"], L[options.headerKey]),
		args = args,
	}
end

-- My row only. The window is a detection parameter, not a filter, so a caption row; the slot beside the switch belongs to the target ladder.
-- Classes whose opener in the Example is a melee swing, which a mob blocks; every other class's is a spell, which it resists.
local MELEE_OPENER_CLASSES = { DRUID = true, ROGUE = true, WARRIOR = true }

function ns.BuildTankingToolsColdOpenerOptions()
	-- Every class has an OPENER row, so the Example always lands on the My row this section draws.
	local caster, opener = ns.SampleCaster("OPENER", "WARRIOR")
	local _, playerClass = UnitClass("player")
	return ToolPanel("coldOpener", {
		headerKey = "TANKING_TOOLS_COLD_OPENER_HEADER",
		enableKey = "TANKING_TOOLS_COLD_OPENER_ENABLE",
		descKey = "TANKING_TOOLS_COLD_OPENER_DESC",
		mineKey = "TANKING_TOOLS_COLD_OPENER_MINE",
		mineDescKey = "TANKING_TOOLS_COLD_OPENER_MINE_DESC",
		-- BLOCK or RESIST of the six outcomes: the one this class's opener meets most often on a pull.
		sample = {
			key = MELEE_OPENER_CLASSES[playerClass] and "COLD_OPENER_BLOCK" or "COLD_OPENER_RESIST",
			args = { caster, opener, ns.SampleTarget() },
		},
		captionRow = {
			labelKey = "TANKING_TOOLS_COLD_OPENER_WITHIN",
			control = {
				type = "select",
				name = "",
				desc = L["TANKING_TOOLS_COLD_OPENER_WINDOW_DESC"],
				width = Kit.CONTROL_WIDTH,
				values = coldOpenerWindows,
				sorting = ns.COLD_OPENER_WINDOWS,
				get = function()
					return ns.ResolveChoice(
						Section("coldOpener")().window,
						ns.COLD_OPENER_WINDOWS,
						ns.COLD_OPENER_WINDOW_DEFAULT
					)
				end,
				set = function(_, value)
					Section("coldOpener")().window = value
					ns.RefreshSettings()
				end,
			},
		},
	})
end

-- No whose: the report is the group's, so one row for where it goes and the handler files every report under it.
function ns.BuildTankingToolsArmorOptions()
	return ToolPanel("armor", {
		headerKey = "TANKING_TOOLS_ARMOR_HEADER",
		enableKey = "TANKING_TOOLS_ARMOR_ENABLE",
		descKey = "TANKING_TOOLS_ARMOR_DESC",
		mineKey = "TANKING_TOOLS_ARMOR_REPORT",
		mineDescKey = "TANKING_TOOLS_ARMOR_REPORT_DESC",
		-- Under a second: everything in the first global is the result worth showing.
		sample = { key = "ARMOR_REPORT", args = { ns.SampleTarget(), "0.8" } },
		-- Fires once per target, after the fact. Nothing to react to.
		noSound = true,
		-- Under the indent: they narrow what counts. They take rowsHidden to collapse with the alert.
		extraRow = function(rowArgs, order, rowsHidden)
			local extras = {
				{ key = "includeFaerieFire", label = "TANKING_TOOLS_ARMOR_FAERIE_FIRE" },
				{ key = "includeRecklessness", label = "TANKING_TOOLS_ARMOR_RECKLESSNESS" },
			}
			for index, extra in ipairs(extras) do
				rowArgs["armor" .. extra.key] = Kit.SubToggleRow(order + index, rowsHidden, {
					type = "toggle",
					name = L[extra.label],
					desc = L[extra.label .. "_DESC"],
					get = function()
						return Section("armor")()[extra.key]
					end,
					set = function(_, value)
						Section("armor")()[extra.key] = value
						ns.RefreshSettings()
					end,
				})
			end
		end,
	})
end

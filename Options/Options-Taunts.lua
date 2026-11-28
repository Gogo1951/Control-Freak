local _, ns = ...

local L = ns.L
local Kit = ns.OptionsKit

local function Feature()
	return ns.db.profile.taunts
end

local function Section(key)
	return function()
		return ns.db.profile.taunts[key]
	end
end

function ns.BuildTauntsOptions()
	local args = {}
	local hidden = ns.AddFeatureScope(args, Feature, "TAUNTS_SUMMARY", "TAUNTS_ENABLE", 1, "taunts")

	-- Own class's taunt, or Prima on the Others' row for a class with none (ns.SampleCaster); Successful and Failed share caster and spell.
	local caster, taunt, tauntRow = ns.SampleCaster("TAUNT", "WARRIOR")
	local aoeCaster, aoeTaunt, aoeRow = ns.SampleCaster("AOE_TAUNT", "WARRIOR")

	-- Three sections, spaced 20 of order apart; the ability list is its own sub-panel.
	ns.AddWhoseAlertSection(args, "success", Section("success"), 20, hidden, {
		headerKey = "TAUNTS_SUCCESS_HEADER",
		enableKey = "TAUNTS_SUCCESS_ENABLE",
		descKey = "TAUNTS_SUCCESS_DESC",
		mineKey = "TAUNTS_SUCCESS_MINE",
		othersKey = "TAUNTS_SUCCESS_OTHERS",
		sample = { key = "TAUNT_SUCCESS", row = tauntRow, args = { caster, taunt, ns.SampleTarget() } },
	})

	ns.AddWhoseAlertSection(args, "failed", Section("failed"), 40, hidden, {
		headerKey = "TAUNTS_FAILED_HEADER",
		enableKey = "TAUNTS_FAILED_ENABLE",
		descKey = "TAUNTS_FAILED_DESC",
		mineKey = "TAUNTS_FAILED_MINE",
		othersKey = "TAUNTS_FAILED_OTHERS",
		-- RESISTED of the four outcomes: the one a player is most likely to see.
		sample = { key = "TAUNT_RESISTED", row = tauntRow, args = { caster, taunt, ns.SampleTarget() } },
	})

	-- No mob in this line, so no Against or raid mark.
	ns.AddWhoseAlertSection(args, "aoe", Section("aoe"), 60, hidden, {
		headerKey = "TAUNTS_AOE_HEADER",
		enableKey = "TAUNTS_AOE_ENABLE",
		descKey = "TAUNTS_AOE_DESC",
		mineKey = "TAUNTS_AOE_MINE",
		othersKey = "TAUNTS_AOE_OTHERS",
		noTarget = true,
		sample = {
			key = "TAUNT_AOE",
			row = aoeRow,
			args = { aoeCaster, aoeTaunt },
		},
	})

	return {
		type = "group",
		name = L["TAB_TAUNTS"],
		args = args,
	}
end

--[[
    One list, each taunt with its kind; the pick routes a taunt to Successful and
    Failed or to AOE (whether a taunt that grabs a few mobs is worth naming them
    is the player's call). Not hidden behind the Taunts switch: settle which
    taunts count before turning it on; a status line says when it or All Alerts
    has the list silenced.
]]
function ns.BuildTauntsTrackedOptions()
	local anyChoice = false
	for _, group in ipairs(ns.ABILITY_GROUPS) do
		if group.category == "TAUNT" and not ns.IsTauntKindLocked(group.entry) then
			anyChoice = true
		end
	end

	local args = {
		abilitiesDesc = Kit.Desc(L[anyChoice and "TAUNTS_ABILITIES_DESC" or "TAUNTS_ABILITIES_DESC_NO_CHOICE"], 1),
		abilitiesDescSpace = Kit.Spacer(2),
	}
	ns.AddQuietStatus(args, 0.4, "taunts", "TAB_TAUNTS")

	for key, value in
		pairs(ns.BuildAbilityToggles({
			categories = { TAUNT = true },
			order = 3,
			kindPicker = true,
		}))
	do
		args[key] = value
	end

	return {
		type = "group",
		name = Kit.SubPanelTitle(L["TAB_TAUNTS"], L["TRACKED_HEADER"]),
		args = args,
	}
end

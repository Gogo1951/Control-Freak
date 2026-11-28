local _, ns = ...

local L = ns.L
local Kit = ns.OptionsKit

--[[
    WoW Forever's one page (Options.lua): the whose blocks cut to what
    Features/Forever-Casts.lua can see. Own casts and pet only, and no ladder or
    marked row, since the game hides a mob's rank mid-fight.
]]

local function Section(featureKey, sectionKey)
	return function()
		return ns.db.profile.forever[featureKey][sectionKey]
	end
end

local function FeatureOff(key)
	return function()
		return not ns.db.profile.enabled or not ns.db.profile.forever[key].enabled
	end
end

-- One line per feature switched off, since each has its own switch (ns.FEATURES); a page-wide "nothing fires" would be wrong while the other still runs.
local function AddFeatureStatus(args, key, tabKey, order)
	args[key .. "Status"] = Kit.StatusLine(function()
		if not ns.db.profile.enabled or ns.db.profile.forever[key].enabled then
			return nil
		end
		return string.format(L["FOREVER_FEATURE_OFF"], Kit.Color("TITLE", L[tabKey]), L["ADDON_TITLE"])
	end, order)
end

function ns.BuildForeverOptions()
	local args = {
		summary = Kit.Desc(L["FOREVER_SUMMARY"], 1),
		summarySpace = Kit.Spacer(2),
	}
	ns.AddQuietStatus(args, 0.4)
	AddFeatureStatus(args, "taunts", "TAB_TAUNTS", 3)
	AddFeatureStatus(args, "interrupts", "TAB_INTERRUPTS", 4)

	-- Always the My row, even where ns.SampleCaster falls back to a roster player.
	local caster, taunt = ns.SampleCaster("TAUNT", "WARRIOR")
	local aoeCaster, aoeTaunt = ns.SampleCaster("AOE_TAUNT", "WARRIOR")
	local kicker, kick = ns.SampleCaster("INTERRUPT", "ROGUE")

	ns.AddWhoseAlertSection(args, "taunt", Section("taunts", "taunt"), 20, FeatureOff("taunts"), {
		headerKey = "TAB_TAUNTS",
		enableKey = "FOREVER_TAUNTS_ENABLE",
		descKey = "FOREVER_TAUNTS_DESC",
		noTarget = true,
		rows = {
			{ key = "mine", labelKey = "FOREVER_TAUNTS_MINE", descKey = "FOREVER_MINE_DESC" },
			{ key = "pet", labelKey = "FOREVER_TAUNTS_PET", descKey = "FOREVER_TAUNTS_PET_DESC" },
		},
		sample = { key = "TAUNT_SUCCESS", row = "mine", args = { caster, taunt, ns.SampleTarget() } },
		extraRow = function(rowArgs, order, rowsHidden)
			rowArgs.petCheckRow = ns.PetCheckRow(order, rowsHidden, function()
				return ns.db.profile.forever.taunts
			end)
		end,
	})

	ns.AddWhoseAlertSection(args, "aoe", Section("taunts", "aoe"), 40, FeatureOff("taunts"), {
		headerKey = "TAUNTS_AOE_HEADER",
		enableKey = "TAUNTS_AOE_ENABLE",
		descKey = "FOREVER_AOE_DESC",
		noTarget = true,
		rows = {
			{ key = "mine", labelKey = "TAUNTS_AOE_MINE", descKey = "FOREVER_MINE_DESC" },
		},
		sample = { key = "TAUNT_AOE", row = "mine", args = { aoeCaster, aoeTaunt } },
	})

	ns.AddWhoseAlertSection(args, "interrupt", Section("interrupts", "alert"), 60, FeatureOff("interrupts"), {
		headerKey = "INTERRUPTS_ALERT_HEADER",
		enableKey = "FOREVER_INTERRUPTS_ENABLE",
		descKey = "FOREVER_INTERRUPTS_DESC",
		noTarget = true,
		rows = {
			{ key = "mine", labelKey = "INTERRUPTS_ALERT_MINE", descKey = "FOREVER_MINE_DESC" },
		},
		sample = { key = "FOREVER_INTERRUPT", row = "mine", args = { kicker, kick, ns.SampleTarget() } },
	})

	return {
		type = "group",
		name = L["TAB_FOREVER"],
		args = args,
	}
end

local _, ns = ...

local L = ns.L
local Kit = ns.OptionsKit

local function Feature()
	return ns.db.profile.tankDeaths
end

local function Section()
	return ns.db.profile.tankDeaths.alert
end

-- Sorted by this client's class names so the list reads alphabetically in the player's language (German puts Jäger before Krieger). Built once: names do not change in a session.
local classRows = {}
for _, class in ipairs(ns.DEATH_CLASSES) do
	classRows[#classRows + 1] = { class = class, name = ns.ClassName(class) }
end
table.sort(classRows, function(a, b)
	return a.name < b.name
end)

-- The color is decoration; the row says the class in words because color is not readable to everybody.
local function ClassLabel(row)
	local hex = ns.CLASS_COLORS[row.class]
	if hex then
		return "|cff" .. hex .. row.name .. "|r"
	end
	return row.name
end

--[[
    An ALERT bent like Fears (a death names no mob: no ladder, no marked row, whose
    rows kept) plus a LOG of nine class rows with no sounds or destination: nine
    class sounds would play a wipe as a drum solo. The rows ARE the switches, so no
    section switch above them.
]]
function ns.BuildTankDeathsOptions()
	local args = {}
	local hidden = ns.AddFeatureScope(args, Feature, "TANK_DEATHS_SUMMARY", "TANK_DEATHS_ENABLE", 1, "tankDeaths")

	-- Own tooltips since the shared pair describes casts. Both ship printing (Data/Default-Settings.lua says why). The Example names the player: My Death is the row read first.
	ns.AddWhoseAlertSection(args, "alert", Section, 20, hidden, {
		headerKey = "TANK_DEATHS_ALERT_HEADER",
		enableKey = "TANK_DEATHS_ALERT_ENABLE",
		descKey = "TANK_DEATHS_ALERT_DESC",
		mineKey = "TANK_DEATHS_ALERT_MINE",
		mineDescKey = "TANK_DEATHS_ALERT_MINE_DESC",
		othersKey = "TANK_DEATHS_ALERT_OTHERS",
		othersDescKey = "TANK_DEATHS_ALERT_OTHERS_DESC",
		noTarget = true,
		sample = {
			key = "TANK_DEATHS_TANK_LINE",
			args = { ns.SamplePlayer() },
		},
	})

	--------------------------------------------------------------------------------
	-- Deaths by Class
	--------------------------------------------------------------------------------

	ns.AddGatedHeader(args, "byClass", "TANK_DEATHS_CLASS_HEADER", 40, hidden, true)
	args.byClassDesc = Kit.Desc(L["TANK_DEATHS_CLASS_DESC"], 43, hidden)
	args.byClassDescSpace = Kit.Spacer(44, hidden)

	-- Orders step by tenths: nine whole steps would run through the sample below.
	for index, row in ipairs(classRows) do
		local class = row.class
		args["class" .. class] = Kit.SubToggleRow(45 + index / 10, hidden, {
			type = "toggle",
			name = ClassLabel(row),
			desc = string.format(L["TANK_DEATHS_CLASS_ROW_DESC"], row.name),
			get = function()
				return Feature().classes[class]
			end,
			set = function(_, value)
				Feature().classes[class] = value
				ns.RefreshSettings()
			end,
		})
	end

	-- Built every time the panel draws, as every other Example is.
	args.classSample = Kit.Example(47, hidden, function()
		return ns.RenderSample({
			key = "TANK_DEATHS_CLASS_LINE",
			args = { ns.ClassName("WARLOCK"), ns.SampleOther("WARLOCK") },
		}, "PRINT")
	end)

	return {
		type = "group",
		name = L["TAB_TANK_DEATHS"],
		args = args,
	}
end

local _, ns = ...

local L = ns.L
local Kit = ns.OptionsKit

local function Feature()
	return ns.db.profile.incapacitated
end

local function Section()
	return ns.db.profile.incapacitated.alert
end

-- One second reads as "1 Second"; the ladder starts there, so the singular is real.
local thresholdValues = {}
for _, seconds in ipairs(ns.INCAPACITATED_LONG_THRESHOLDS) do
	local format = seconds == 1 and L["INCAPACITATED_THRESHOLD_ONE"] or L["INCAPACITATED_THRESHOLD"]
	thresholdValues[seconds] = string.format(format, seconds)
end

--[[
    A feature, not a Tanking Tools section: its scope question is about the
    PLAYER's own seat, and only a feature can answer a scope question of its own.

    No target (C_LossOfControl names no caster or mob), so the switch spans the
    row. SHORT and LONG replace My and Others': the game reports only the
    player's own losses, so duration is the question with two answers, and
    ns:Alert is handed the row by name since affiliation would always pick the
    same one. The nine effect boxes come from ns.INCAPACITATED_ROWS so the panel
    and the defaults read one list. No whisper: the effect is on the player.
]]
function ns.BuildIncapacitatedOptions()
	local args = {}
	local hidden =
		ns.AddFeatureScope(args, Feature, "INCAPACITATED_SUMMARY", "INCAPACITATED_ENABLE", 1, "incapacitated")

	ns.AddWhoseAlertSection(args, "alert", Section, 20, hidden, {
		headerKey = "INCAPACITATED_HEADER",
		enableKey = "INCAPACITATED_ALERT_ENABLE",
		descKey = "INCAPACITATED_DESC",
		noTarget = true,
		rows = {
			{ key = "short", labelKey = "INCAPACITATED_SHORT", descKey = "INCAPACITATED_SHORT_DESC" },
			{ key = "long", labelKey = "INCAPACITATED_LONG", descKey = "INCAPACITATED_LONG_DESC" },
		},
		-- Dispellable Magic fear: naming the type is the point. Opens on Tank because the sample must pick a seat; a healer sees Healer when it fires.
		sample = {
			key = "INCAPACITATED",
			-- Six seconds is past the shipped Long threshold, so the Long row decides the form.
			row = "long",
			args = {
				ns.LocalePart("INCAPACITATED_ROLE_TANK"),
				ns.LocalePart("INCAPACITATED_SECONDS", 6),
				ns.SamplePlayer(),
				ns.SpellPart(ns.SAMPLE_SPELL_IDS.FEAR),
				ns.LocalePart("DISPEL_MAGIC"),
				ns.SampleBoss(),
			},
		},
		-- Leads: the two rows are named after it, unlike Cold Openers' window.
		captionRowFirst = true,
		captionRow = {
			labelKey = "INCAPACITATED_LONG_CAPTION",
			control = {
				type = "select",
				name = "",
				desc = L["INCAPACITATED_LONG_CAPTION_DESC"],
				width = Kit.CONTROL_WIDTH,
				values = thresholdValues,
				sorting = ns.INCAPACITATED_LONG_THRESHOLDS,
				get = function()
					return ns.ResolveChoice(
						Section().longThreshold,
						ns.INCAPACITATED_LONG_THRESHOLDS,
						ns.INCAPACITATED_LONG_DEFAULT
					)
				end,
				set = function(_, value)
					Section().longThreshold = value
					ns.RefreshSettings()
				end,
			},
		},
	})

	-- Under a header of their own: nine rows inside the indent buried the sound and Example. They narrow the alert, so they go when it does. Worst cost first (ns.INCAPACITATED_ROWS order).
	local function EffectsHidden()
		return hidden() or not Section().enabled
	end

	ns.AddGatedHeader(args, "effects", "INCAPACITATED_EFFECTS_HEADER", 40, EffectsHidden, true)
	args.effectsDesc = Kit.Desc(L["INCAPACITATED_EFFECTS_DESC"], 43, EffectsHidden)
	args.effectsDescSpace = Kit.Spacer(44, EffectsHidden)

	local toggles = {}
	for index, row in ipairs(ns.INCAPACITATED_ROWS) do
		local key, localeSuffix = row[1], row[2]
		toggles[index] = {
			type = "toggle",
			name = L["INCAPACITATED_" .. localeSuffix],
			desc = L["INCAPACITATED_" .. localeSuffix .. "_DESC"],
			get = function()
				return Section().effects[key]
			end,
			set = function(_, value)
				Section().effects[key] = value
				ns.RefreshSettings()
			end,
		}
	end
	args.effects = Kit.Pairs(45, EffectsHidden, toggles)

	-- No ability list: the client hands over an effect TYPE, not a tracked spell; the nine boxes above thin it out.

	return {
		type = "group",
		name = L["TAB_INCAPACITATED"],
		args = args,
	}
end

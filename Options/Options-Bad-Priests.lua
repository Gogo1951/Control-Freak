local _, ns = ...

local L = ns.L
local Kit = ns.OptionsKit

local function Feature()
	return ns.db.profile.badPriests
end

local function Section()
	return ns.db.profile.badPriests.alert
end

-- Zero is the "Always" end of the health ladder, not a percentage, so it takes its own string.
local healthValues = {}
for _, percent in ipairs(ns.SHIELD_HEALTH_THRESHOLDS) do
	if percent == 0 then
		healthValues[percent] = L["BAD_PRIESTS_HEALTH_ALWAYS"]
	else
		healthValues[percent] = string.format(L["BAD_PRIESTS_HEALTH_EXCEPT"], percent)
	end
end

--[[
    Reads a FRIENDLY target, so no target filter and noTarget: the slot beside the
    switch (the Against ladder everywhere else) takes the health choice. One row,
    like Armor Debuffs: the cast is the healer's and the problem is the tank's.
]]
function ns.BuildBadPriestsOptions()
	local args = {}
	local hidden = ns.AddFeatureScope(args, Feature, "BAD_PRIESTS_SUMMARY", "BAD_PRIESTS_ENABLE", 1, "badPriests")

	-- No Power Word: Shield row means this tab can never fire, so say so. Read from the data, not the flavor (COMPATIBILITY: data first); Season of Discovery is the shipping client that omits it.
	local hasShield = false
	for _, group in ipairs(ns.ABILITY_GROUPS) do
		if group.category == "SHIELD" then
			hasShield = true
		end
	end
	args.discoveryStatus = Kit.StatusLine(function()
		return not hasShield and L["BAD_PRIESTS_DISCOVERY_STATUS"] or nil
	end, 2.3)
	args.discoveryStatusSpace = Kit.Spacer(2.6, function()
		return hasShield
	end)

	ns.AddWhoseAlertSection(args, "alert", Section, 20, hidden, {
		headerKey = "BAD_PRIESTS_HEADER",
		enableKey = "BAD_PRIESTS_ALERT_ENABLE",
		descKey = "BAD_PRIESTS_DESC",
		mineKey = "BAD_PRIESTS_REPORT",
		mineDescKey = "BAD_PRIESTS_REPORT_DESC",
		noTarget = true,
		sample = {
			key = "SHIELD_WARNING",
			args = { ns.SampleOther("PRIEST"), ns.SpellPart(ns.SAMPLE_SPELL_IDS.POWER_WORD_SHIELD), ns.SamplePlayer() },
		},
		control = {
			type = "select",
			name = "",
			desc = L["BAD_PRIESTS_HEALTH_DESC"],
			width = ns.OPTIONS_CONTROL_WIDTH,
			values = healthValues,
			sorting = ns.SHIELD_HEALTH_THRESHOLDS,
			get = function()
				return ns.ResolveChoice(
					Section().health,
					ns.SHIELD_HEALTH_THRESHOLDS,
					ns.SHIELD_HEALTH_THRESHOLD_DEFAULT
				)
			end,
			set = function(_, value)
				Section().health = value
				ns.RefreshSettings()
			end,
		},
		-- Narrows who counts, like Ignore Tanks on Parries.
		extraRow = function(rowArgs, order, rowsHidden)
			rowArgs.selfOnlyRow = Kit.SubToggleRow(order + 1, rowsHidden, {
				type = "toggle",
				name = L["BAD_PRIESTS_SELF_ONLY"],
				desc = L["BAD_PRIESTS_SELF_ONLY_DESC"],
				get = function()
					return Section().selfOnly
				end,
				set = function(_, value)
					Section().selfOnly = value
					ns.RefreshSettings()
				end,
			})
		end,
		-- The whisper goes to the healer, not an alert output, so it sits below the example with one of its own.
		afterSample = function(rowArgs, order, rowsHidden)
			ns.AddWhisperRow(rowArgs, "alert", order, rowsHidden, {
				labelKey = "BAD_PRIESTS_WHISPER",
				descKey = "BAD_PRIESTS_WHISPER_DESC",
				cooldownDescKey = "BAD_PRIESTS_COOLDOWN_DESC",
				cooldowns = ns.BAD_PET_COOLDOWNS,
				composer = {
					kind = "shield",
					values = function()
						return {
							name = ns.SampleOther("PRIEST"),
							spell = ns.SpellPart(ns.SAMPLE_SPELL_IDS.POWER_WORD_SHIELD),
							tank = ns.SamplePlayer(),
						}
					end,
					tokens = {
						{ "name", "MESSAGE_TOKEN_SHIELD_NAME" },
						{ "spell", "MESSAGE_TOKEN_SHIELD_SPELL" },
						{ "tank", "MESSAGE_TOKEN_SHIELD_TANK" },
					},
				},
				getWhisper = function()
					return Section().whisper
				end,
				setWhisper = function(_, value)
					Section().whisper = value
				end,
				getCooldown = function()
					return ns.ResolveChoice(Section().cooldown, ns.BAD_PET_COOLDOWNS, ns.SHIELD_COOLDOWN_DEFAULT)
				end,
				setCooldown = function(_, value)
					Section().cooldown = value
				end,
			})
		end,
	})

	return {
		type = "group",
		name = L["TAB_BAD_PRIESTS"],
		args = args,
	}
end

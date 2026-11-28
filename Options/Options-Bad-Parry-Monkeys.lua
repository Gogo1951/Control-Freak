local _, ns = ...

local L = ns.L
local Kit = ns.OptionsKit

local function Feature()
	return ns.db.profile.badParryMonkeys
end

local function Section()
	return ns.db.profile.badParryMonkeys.alert
end

local function Monkey()
	return ns.db.profile.badParryMonkeys.monkey
end

local MESSAGE_CAPTION_WIDTH = 0.5
local MESSAGE_INPUT_WIDTH = Kit.ROW_WIDTH
	- Kit.SUB_INDENT_WIDTH
	- ns.OPTIONS_SUB_CAPTION_INDENT_WIDTH
	- MESSAGE_CAPTION_WIDTH
	- 0.1

local function DefaultMessage()
	return ns.DATABASE_DEFAULTS.profile.badParryMonkeys.monkey.message
end

local function MessageRow(order, rowsHidden)
	return Kit.SubRow(order, rowsHidden, {
		{ type = "description", name = " ", width = ns.OPTIONS_SUB_CAPTION_INDENT_WIDTH },
		{
			type = "description",
			name = Kit.SubLabel(L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE"]),
			fontSize = "medium",
			width = MESSAGE_CAPTION_WIDTH,
		},
		{
			type = "input",
			name = "",
			desc = L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE_DESC"],
			width = MESSAGE_INPUT_WIDTH,
			get = function()
				return Monkey().message
			end,
			set = function(_, value)
				Monkey().message = value
				ns.RefreshSettings()
			end,
		},
	})
end

local function MessageResetRow(order, rowsHidden)
	return Kit.ResetRow(order, rowsHidden, nil, nil, function()
		return Monkey().message == DefaultMessage()
	end, function()
		Monkey().message = DefaultMessage()
	end)
end

-- Two sections with their own switches, rows and filters so they never overlap: Parries warns about anybody in front of a boss; Parry Monkey is the player owning up to their own.
function ns.BuildBadParryMonkeysOptions()
	local args = {}
	local hidden =
		ns.AddFeatureScope(args, Feature, "BAD_PARRY_MONKEYS_SUMMARY", "BAD_PARRY_MONKEYS_ENABLE", 1, "badParryMonkeys")

	-- One mob for both examples: the warning and the whisper describe the same swing.
	local BOSS = ns.SampleBoss()

	ns.AddWhoseAlertSection(args, "alert", Section, 20, hidden, {
		headerKey = "BAD_PARRY_MONKEYS_ALERT_HEADER",
		enableKey = "BAD_PARRY_MONKEYS_ALERT_ENABLE",
		descKey = "BAD_PARRY_MONKEYS_ALERT_DESC",
		mineKey = "BAD_PARRY_MONKEYS_ALERT_MINE",
		mineDescKey = "BAD_PARRY_MONKEYS_ALERT_MINE_DESC",
		othersKey = "BAD_PARRY_MONKEYS_ALERT_OTHERS",
		othersDescKey = "BAD_PARRY_MONKEYS_ALERT_OTHERS_DESC",
		sample = {
			key = "PARRY_WARNING",
			row = "others",
			args = { ns.SampleOther("ROGUE"), ns.SampleTarget(BOSS) },
		},
		-- Both narrow who counts: an off-tank in front for a taunt swap is no mistake, and a pet is where its owner sent it.
		extraRow = function(rowArgs, order, rowsHidden)
			local extras = {
				{ key = "ignoreTanks", label = "BAD_PARRY_MONKEYS_IGNORE_TANKS" },
				{ key = "ignorePets", label = "BAD_PARRY_MONKEYS_IGNORE_PETS" },
			}
			for index, extra in ipairs(extras) do
				rowArgs["alert" .. extra.key] = Kit.SubToggleRow(order + index, rowsHidden, {
					type = "toggle",
					name = L[extra.label],
					desc = L[extra.label .. "_DESC"],
					get = function()
						return Section()[extra.key]
					end,
					set = function(_, value)
						Section()[extra.key] = value
						ns.RefreshSettings()
					end,
				})
			end
		end,
		-- The whisper goes to the culprit, not an alert output, so it sits below the example with one of its own.
		afterSample = function(rowArgs, order, rowsHidden)
			ns.AddWhisperRow(rowArgs, "alert", order, rowsHidden, {
				labelKey = "BAD_PARRY_MONKEYS_WHISPER",
				descKey = "BAD_PARRY_MONKEYS_WHISPER_DESC",
				cooldownDescKey = "BAD_PARRY_MONKEYS_COOLDOWN_DESC",
				cooldowns = ns.PARRY_COOLDOWNS,
				composer = {
					kind = "parry",
					values = function()
						return { name = ns.SampleOther("ROGUE"), target = BOSS }
					end,
					tokens = { { "name", "MESSAGE_TOKEN_PARRY_NAME" }, { "target", "MESSAGE_TOKEN_PARRY_TARGET" } },
				},
				getWhisper = function()
					return Section().whisper
				end,
				setWhisper = function(_, value)
					Section().whisper = value
				end,
				getCooldown = function()
					return ns.ResolveChoice(Section().whisperCooldown, ns.PARRY_COOLDOWNS, ns.PARRY_COOLDOWN_DEFAULT)
				end,
				setCooldown = function(_, value)
					Section().whisperCooldown = value
				end,
			})
		end,
	})

	-- One row, the player's own (nobody else's parry is theirs to confess), raid bosses only, so noTarget. The Example reads the message and live count each draw.
	ns.AddWhoseAlertSection(args, "monkey", Monkey, 40, hidden, {
		headerKey = "BAD_PARRY_MONKEYS_MONKEY_HEADER",
		enableKey = "BAD_PARRY_MONKEYS_MONKEY_ENABLE",
		descKey = "BAD_PARRY_MONKEYS_MONKEY_DESC",
		mineKey = "BAD_PARRY_MONKEYS_MONKEY_MINE",
		mineDescKey = "BAD_PARRY_MONKEYS_MONKEY_MINE_DESC",
		noTarget = true,
		noSound = true,
		sample = {
			key = "PARRY_CONFESSION",
			args = function()
				return { ns.GetParryConfession(Monkey()), Monkey().count + 1 }
			end,
		},
		extraRow = function(rowArgs, order, rowsHidden)
			rowArgs.monkeyMessageRow = MessageRow(order + 1, rowsHidden)
			rowArgs.monkeyMessageResetRow = MessageResetRow(order + 1.5, rowsHidden)
			rowArgs.monkeyCooldownRow =
				ns.OptionsSubCaptionRow(order + 2, rowsHidden, L["BAD_PARRY_MONKEYS_MONKEY_COOLDOWN"], {
					type = "select",
					name = "",
					desc = L["BAD_PARRY_MONKEYS_MONKEY_COOLDOWN_DESC"],
					width = Kit.CONTROL_WIDTH,
					values = ns.BuildCooldownValues(ns.PARRY_MONKEY_COOLDOWNS),
					sorting = ns.PARRY_MONKEY_COOLDOWNS,
					get = function()
						return ns.ResolveChoice(
							Monkey().cooldown,
							ns.PARRY_MONKEY_COOLDOWNS,
							ns.PARRY_MONKEY_COOLDOWN_DEFAULT
						)
					end,
					set = function(_, value)
						Monkey().cooldown = value
						ns.RefreshSettings()
					end,
				})
		end,
	})

	return {
		type = "group",
		name = L["TAB_BAD_PARRY_MONKEYS"],
		args = args,
	}
end

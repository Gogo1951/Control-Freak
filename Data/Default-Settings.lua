local _, ns = ...

--[[
    A ladder-shaped scope question has no off state, so it ships its own rung
    rather than false: nil is what the gate reads as "this tab does not ask".
]]
local SCOPE_DEFAULTS = {
	roleScope = ns.ROLE_SCOPE_DEFAULT,
}

local function FeatureDefaults(scopeKey, sections)
	local feature = { enabled = true }
	for _, option in ipairs(ns.FEATURE_SCOPE_OPTIONS[scopeKey]) do
		feature[option] = SCOPE_DEFAULTS[option] or false
	end
	for key, value in pairs(sections) do
		feature[key] = value
	end
	return feature
end

--[[
    Both rows ship printing and announcing nowhere; each exception says why
    where it is set. On the sections that ship narrowed (Successful and Failed
    Taunts, Cold Openers, Armor Debuffs) alwaysWhenMarked is live from the first
    pull, so a marked mob below the rung fires: read this before changing
    either. An override that names mine or others replaces the whole row, so
    pass both fields.

    rowKeys must match the panel's rows (ns.AddWhoseAlertSection) and the
    rowKey the handler hands ns:Alert.
]]
local function WhoseAlertDefaults(soundName, overrides, noTarget, rowKeys)
	local alert = {
		enabled = true,
		sound = true,
		soundName = soundName,
	}
	for _, key in ipairs(rowKeys or { "mine", "others" }) do
		alert[key] = { print = true, announce = ns.ANNOUNCE_SCOPE_DEFAULT }
	end
	if not noTarget then
		alert.against = ns.TARGET_RUNG_DEFAULT
		alert.alwaysWhenMarked = true
	end
	for key, value in pairs(overrides or {}) do
		alert[key] = value
	end
	return alert
end

local function IncapacitatedEffectDefaults()
	local effects = {}
	for _, row in ipairs(ns.INCAPACITATED_ROWS) do
		effects[row[1]] = row[3]
	end
	return effects
end

-- Every class off: each row is a deliberate choice of a class to watch.
local function DeathClassDefaults()
	local classes = {}
	for _, class in ipairs(ns.DEATH_CLASSES) do
		classes[class] = false
	end
	return classes
end

ns.DATABASE_DEFAULTS = {
	profile = {
		showWelcome = true,
		enabled = true,
		minimap = {}, -- LibDBIcon owns this subtable

		-- Read through ns.GetMessageLanguage(); each whisper's text ships as its English default.
		messageLanguage = ns.DEFAULT_MESSAGE_LANGUAGE,

		featureGroups = {
			monitoring = true,
			naughtyList = true,
		},

		taunts = FeatureDefaults("taunts", {
			-- Keeps the tab quiet while questing and solo, where a taunt is just another button.
			groupHasTank = true,

			success = WhoseAlertDefaults(ns.SOUND_NAMES["Taunt"], { against = "ELITE" }),
			--[[
			    The player's own resist announces with print off, copied from the
			    maintainer's own profile: the group needs it, the tank already
			    knows, and a solo resist says nothing.
			]]
			failed = WhoseAlertDefaults(ns.SOUND_NAMES["Failure 4"], {
				mine = { print = false, announce = "GROUP" },
				others = { print = true, announce = ns.ANNOUNCE_SCOPE_DEFAULT },
				against = "ELITE",
			}),
			-- The player's own announces: a pack changing hands is the group's news.
			aoe = WhoseAlertDefaults(ns.SOUND_NAMES["AOE Taunt"], {
				mine = { print = true, announce = "GROUP" },
			}, true),
		}),
		interrupts = FeatureDefaults("interrupts", {
			alert = WhoseAlertDefaults(ns.SOUND_NAMES["Interrupt"]),
		}),
		fears = FeatureDefaults("fears", {
			-- The player's own fear announces with print off, copied from the maintainer's own profile.
			alert = WhoseAlertDefaults(ns.SOUND_NAMES["Fear"], {
				mine = { print = false, announce = "GROUP" },
			}, true),
		}),
		incapacitated = FeatureDefaults("incapacitated", {
			--[[
			    The one tab narrowed to TANK_HEALER: the alert is about the player.
			    Never add a groupHasTank default here: the tab draws no such row,
			    but ns:IsFeatureGateOpen would still read it.
			]]
			roleScope = "TANK_HEALER",

			--[[
			    Short and Long instead of mine and others': the game reports only
			    the player's own losses of control. Long announces in a party only,
			    a maintainer decision (2026-10-28), so ask before widening it to
			    raids. Points at Negative Beeps but ships silent.
			]]
			alert = WhoseAlertDefaults(ns.SOUND_NAMES["Negative Beeps"], {
				short = { print = true, announce = "NEVER" },
				long = { print = true, announce = "PARTY" },
				sound = false,
				longThreshold = ns.INCAPACITATED_LONG_DEFAULT,
				effects = IncapacitatedEffectDefaults(),
			}, true, { "short", "long" }),
		}),
		--[[
		    Both rows ship printing; My Death printing is a recorded maintainer
		    decision, so ask before switching it to announce. An announcing Others'
		    row would put one copy in raid chat per Control Freak in the group.
		    Failure 2 is copied from the maintainer's own profile.
		]]
		tankDeaths = FeatureDefaults("tankDeaths", {
			alert = WhoseAlertDefaults(ns.SOUND_NAMES["Failure 2"], nil, true),
			classes = DeathClassDefaults(),
		}),
		badPriests = FeatureDefaults("badPriests", {
			roleScope = "TANK",
			groupHasTank = true,

			--[[
			    The whisper ships on, copied from the maintainer's own profile;
			    with selfOnly ticked it only reaches somebody who shielded the
			    player, so unticking selfOnly widens the whisper too.
			]]
			alert = WhoseAlertDefaults(ns.SOUND_NAMES["Magic 2"], {
				selfOnly = true,
				health = ns.SHIELD_HEALTH_THRESHOLD_DEFAULT,
				whisper = true,
				whisperMessage = ns.GetDefaultWhisper("shield", ns.DEFAULT_MESSAGE_LANGUAGE),
				cooldown = ns.SHIELD_COOLDOWN_DEFAULT,
			}, true),
		}),
		badMages = FeatureDefaults("badMages", {
			-- Ships on, copied from the maintainer's own profile.

			groupHasTank = true,

			alert = WhoseAlertDefaults(ns.SOUND_NAMES["Nova"], nil, true),

			-- Off, a maintainer decision: a nova is often the right call.
			whisper = false,
			whisperMessage = ns.GetDefaultWhisper("nova", ns.DEFAULT_MESSAGE_LANGUAGE),
			cooldown = ns.NOVA_COOLDOWN_DEFAULT,
		}),
		-- Ships on like the other Bad tabs, copied from the maintainer's own profile.
		badParryMonkeys = FeatureDefaults("badParryMonkeys", {
			groupHasTank = true,

			--[[
			    The whisper ships off, a maintainer decision. alwaysWhenMarked off
			    is copied from the maintainer's own profile: a marked mob below
			    Bosses still gives no parry haste worth hearing about.
			]]
			alert = WhoseAlertDefaults(ns.SOUND_NAMES["Parry"], {
				against = "BOSS",
				alwaysWhenMarked = false,
				whisper = false,
				whisperMessage = ns.GetDefaultWhisper("parry", ns.DEFAULT_MESSAGE_LANGUAGE),
				whisperCooldown = ns.PARRY_COOLDOWN_DEFAULT,
				ignoreTanks = true,
				ignorePets = true,
			}),

			--[[
			    Announces to the group and counts raid bosses only, both maintainer
			    decisions (the boss rung is held in the handler, hence noTarget).
			    count is saved state, not a setting.
			]]
			monkey = WhoseAlertDefaults(ns.SOUND_NONE, {
				mine = { print = true, announce = "GROUP" },
				others = { print = false, announce = ns.ANNOUNCE_SCOPE_DEFAULT },
				sound = false,
				message = ns.L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE_DEFAULT"],
				cooldown = ns.PARRY_MONKEY_COOLDOWN_DEFAULT,
				count = 0,
			}, true),
		}),
		badPets = FeatureDefaults("badPets", {
			-- A hunter soloing with Growl on is playing correctly.
			groupHasTank = true,

			-- No sound of its own yet, so it ships silent.
			alert = WhoseAlertDefaults(ns.SOUND_NONE, { sound = false }),
			whisper = true,
			whisperMessage = ns.GetDefaultWhisper("pet", ns.DEFAULT_MESSAGE_LANGUAGE),
			cooldown = ns.BAD_PET_COOLDOWN_DEFAULT,
			petCheck = true,
		}),
		--[[
		    Ships as Thanks for the Buff ran it, with its Thunder sound; its saved
		    choices are not carried over. Both rows on and printing, copied from
		    the maintainer's own profile.
		]]
		peerPressure = FeatureDefaults("peerPressure", {
			alert = WhoseAlertDefaults(ns.SOUND_NAMES["Thunder"], nil, true),
		}),
		tankingTools = FeatureDefaults("tankingTools", {
			--[[
			    Off while the tools are in beta, and that switch is the whole
			    opt-in: everything under it ships narrowed or off, since both read
			    ordinary combat outcomes that would narrate every dodge.
			]]
			enabled = false,

			groupHasTank = true,

			-- The handler reports only the player's casts, so the others' row is stored off and never drawn.
			coldOpener = WhoseAlertDefaults(ns.SOUND_NAMES["Parry"], {
				enabled = false,
				against = "ELITE_0",
				mine = { print = true, announce = "GROUP" },
				others = { print = false, announce = ns.ANNOUNCE_SCOPE_DEFAULT },
				window = ns.COLD_OPENER_WINDOW_DEFAULT,
			}),
			--[[
			    Draws no sound row (noSound in Options-Tanking-Tools.lua), so it
			    must ship silent. The handler files every report under mine.
			]]
			armor = WhoseAlertDefaults(ns.SOUND_NONE, {
				against = "BOSS",
				others = { print = false, announce = ns.ANNOUNCE_SCOPE_DEFAULT },
				sound = false,
				includeFaerieFire = true,
				includeRecklessness = true,
			}),
		}),

		-- Read only by Features/Forever-Casts.lua; no Classic scope or target filter gates it.
		forever = {
			taunts = {
				enabled = true,
				petCheck = true,
				taunt = WhoseAlertDefaults(ns.SOUND_NAMES["Taunt"], nil, true, { "mine", "pet" }),
				aoe = WhoseAlertDefaults(ns.SOUND_NAMES["AOE Taunt"], {
					mine = { print = true, announce = "GROUP" },
				}, true, { "mine" }),
			},
			interrupts = {
				enabled = true,
				alert = WhoseAlertDefaults(ns.SOUND_NAMES["Interrupt"], nil, true, { "mine" }),
			},
		},

		-- true unticks a row, false ticks a shipsOff row. Empty, so Reset Profile restores the data.
		ignoredSpells = {},

		-- Single Target or AOE picks, keyed by the entry's first trigger id; a diff against isAoe.
		tauntKinds = {},
	},
}

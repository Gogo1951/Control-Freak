local ADDON_NAME, ns = ...

--------------------------------------------------------------------------------
-- Identity
--------------------------------------------------------------------------------

--[[
    The brand, not the folder name (Control-Freak): the locale, LDB object,
    LibDBIcon key and add-on message prefix all use it. ADDON_NAME stays for
    what is keyed off the packaged folder: metadata, registry names, paths.
]]
ns.LOCALE_NAME = "ControlFreak"
ns.L = LibStub("AceLocale-3.0"):GetLocale(ns.LOCALE_NAME)
local L = ns.L

ns.ADDON_TITLE = L["ADDON_TITLE"]
ns.SAVED_VARIABLES_NAME = "ControlFreakDB"

ns.ADDON_MESSAGE_PREFIX = ns.LOCALE_NAME

--------------------------------------------------------------------------------
-- Colors
--------------------------------------------------------------------------------

ns.PALETTE = {
	TITLE = "FFD100", -- Gold: Titles, Headers, Section Names, Field Titles
	INFO = "00BBFF", -- Blue: Interactions, Toggles, Links, Keybinds, Slash Commands
	BODY = "FFFFFF", -- White: Descriptions, Options Body Text
	HELP = "CCCCCC", -- Silver: Pro Tips, Helper Text
	TEXT = "FFFFFF", -- White: Messages, Values, Spell Names
	ON = "33CC33", -- Green: On
	OFF = "CC3333", -- Red: Off
	SEPARATOR = "AAAAAA", -- Gray: Separators, Dividers
	MUTED = "808080", -- Dark Gray: Meta-data, Version Numbers
}

ns.CLASS_COLORS = {
	DEATHKNIGHT = "C41E3A",
	DRUID = "FF7C0A",
	HUNTER = "AAD372",
	MAGE = "3FC7EB",
	PALADIN = "F48CBA",
	PRIEST = "FFFFFF",
	ROGUE = "FFF468",
	SHAMAN = "0070DD",
	WARLOCK = "8788EE",
	WARRIOR = "C69B6D",
}

-- The client's own spell-link blue. Not a class color, kept separate.
ns.SPELL_LINK_COLOR = "71D5FF"

--------------------------------------------------------------------------------
-- Options
--------------------------------------------------------------------------------

ns.OPTIONS_REGISTRY = {
	General = ADDON_NAME .. "_General",
	Taunts = ADDON_NAME .. "_Taunts",
	TauntsTracked = ADDON_NAME .. "_TauntsTracked",
	Interrupts = ADDON_NAME .. "_Interrupts",
	Fears = ADDON_NAME .. "_Fears",
	FearsTracked = ADDON_NAME .. "_FearsTracked",
	Incapacitated = ADDON_NAME .. "_Incapacitated",
	TankDeaths = ADDON_NAME .. "_TankDeaths",
	Monitoring = ADDON_NAME .. "_Monitoring",
	NaughtyList = ADDON_NAME .. "_NaughtyList",
	BadMages = ADDON_NAME .. "_BadMages",
	BadParryMonkeys = ADDON_NAME .. "_BadParryMonkeys",
	BadPets = ADDON_NAME .. "_BadPets",
	BadPetsTracked = ADDON_NAME .. "_BadPetsTracked",
	BadPriests = ADDON_NAME .. "_BadPriests",
	PeerPressure = ADDON_NAME .. "_PeerPressure",
	PeerPressureTracked = ADDON_NAME .. "_PeerPressureTracked",
	TankingTools = ADDON_NAME .. "_TankingTools",
	TankingToolsColdOpener = ADDON_NAME .. "_TankingToolsColdOpener",
	TankingToolsArmor = ADDON_NAME .. "_TankingToolsArmor",
	-- WoW Forever's one page, in place of every feature page above.
	Forever = ADDON_NAME .. "_Forever",
	Profiles = ADDON_NAME .. "_Profiles",
	FeedbackSupport = ADDON_NAME .. "_FeedbackSupport",
	Diagnostics = ADDON_NAME .. "_Diagnostics",
}

--[[
    A ladder, not boxes: nobody tanks and heals at once. Narrowest first, the
    opposite of ns.TARGET_RUNGS, in the maintainer's order. The default is also
    the fallback for a dropped rung, so a stale value widens a tab, never
    silences it.
]]
ns.ROLE_SCOPES = { "TANK", "HEALER", "TANK_HEALER", "ALWAYS" }
ns.ROLE_SCOPE_DEFAULT = "ALWAYS"

--[[
    Data/Default-Settings.lua builds each tab's scope keys from this and
    ns.AddFeatureScope draws a control per entry, so a tab can't store a
    setting it never shows. groupHasTank is only on alerts about a mob a tank
    should be holding.
]]
ns.FEATURE_SCOPE_OPTIONS = {
	taunts = { "roleScope", "groupHasTank", "instanceOnly" },
	interrupts = { "roleScope", "instanceOnly" },
	fears = { "roleScope", "instanceOnly" },
	incapacitated = { "roleScope", "instanceOnly" },
	-- No groupHasTank: a tank dying is the moment the group stops having one.
	tankDeaths = { "roleScope", "instanceOnly" },
	tankingTools = { "roleScope", "groupHasTank", "instanceOnly" },
	badMages = { "roleScope", "groupHasTank", "instanceOnly" },
	badParryMonkeys = { "roleScope", "groupHasTank", "instanceOnly" },
	badPets = { "roleScope", "groupHasTank", "instanceOnly" },
	badPriests = { "roleScope", "groupHasTank", "instanceOnly" },
	-- No groupHasTank: Thanks for the Buff, where this tab came from, fired with or without a tank.
	peerPressure = { "roleScope", "instanceOnly" },
}

--[[
    Tab order, matching ns.FEATURE_GROUPS and the registration order in
    Options/Options.lua; keep the three in step. Tanking Tools is last because
    it ships off while in beta.
]]
ns.FEATURE_KEYS = {
	"taunts",
	"interrupts",
	"fears",
	"incapacitated",
	"tankDeaths",
	"peerPressure",
	"badMages",
	"badParryMonkeys",
	"badPets",
	"badPriests",
	"tankingTools",
}

--[[
    A group switch silences its features without touching their own switches.
    ns.FEATURES (Options/Options-Utilities.lua) and the mini-map menu's
    flyouts are built from this list. Tanking Tools belongs to no group.
]]
ns.FEATURE_GROUPS = {
	{
		key = "monitoring",
		labelKey = "OPTIONS_MONITORING_LABEL",
		enableKey = "OPTIONS_ENABLE_MONITORING",
		summaryKey = "OPTIONS_MONITORING_SUMMARY",
		registry = "Monitoring",
		features = { "taunts", "interrupts", "fears", "incapacitated", "tankDeaths", "peerPressure" },
	},
	{
		key = "naughtyList",
		labelKey = "OPTIONS_NAUGHTY_LIST_LABEL",
		enableKey = "OPTIONS_ENABLE_NAUGHTY_LIST",
		summaryKey = "OPTIONS_NAUGHTY_LIST_SUMMARY",
		registry = "NaughtyList",
		features = { "badMages", "badParryMonkeys", "badPets", "badPriests" },
	},
}

-- Which group each feature belongs to, by feature key; a feature in none is absent.
ns.FEATURE_GROUP_OF = {}
for _, group in ipairs(ns.FEATURE_GROUPS) do
	for _, featureKey in ipairs(group.features) do
		ns.FEATURE_GROUP_OF[featureKey] = group
	end
end

--------------------------------------------------------------------------------
-- Constants
--------------------------------------------------------------------------------

ns.CHAT_MESSAGE_MAX_LENGTH = 255

-- Per pet, covering the whole alert. Thirty seconds is roughly a pull; shorter tells the same hunter twice in one fight.
ns.BAD_PET_COOLDOWNS = { 30, 60, 300 }
ns.BAD_PET_COOLDOWN_DEFAULT = 60

-- Seconds between Bad Mages alerts for the same mage, whisper included, on the Bad Pets ladder for the same reasons.
ns.NOVA_COOLDOWN_DEFAULT = 60

ns.WHISPER_ELECTION_DELAY = 1

--------------------------------------------------------------------------------
-- Tanking Tools
--------------------------------------------------------------------------------

-- Past ten seconds a dodge is just a dodge, not a cold start.
ns.COLD_OPENER_WINDOWS = { 3, 5, 10 }
ns.COLD_OPENER_WINDOW_DEFAULT = 5

--[[
    A full format per outcome, since word order around a verb differs by
    language. ABSORB, REFLECT and EVADE are left out on purpose: none is the
    target avoiding the hit.
]]
ns.COLD_OPENER_MISS_FORMATS = {
	MISS = "COLD_OPENER_MISS",
	DODGE = "COLD_OPENER_DODGE",
	PARRY = "COLD_OPENER_PARRY",
	BLOCK = "COLD_OPENER_BLOCK",
	IMMUNE = "COLD_OPENER_IMMUNE",
	RESIST = "COLD_OPENER_RESIST",
}

--[[
    The maintainer's three rungs. Stored as the whisper's cooldown, but it
    covers the whole alert, so it is how often one culprit can set the section
    off at all.
]]
ns.PARRY_COOLDOWNS = { 0, 15, 30 }
ns.PARRY_COOLDOWN_DEFAULT = 30

-- Seconds between Parry Monkey's confessions, the maintainer's two rungs. Every parry still counts in between.
ns.PARRY_MONKEY_COOLDOWNS = { 15, 30 }
ns.PARRY_MONKEY_COOLDOWN_DEFAULT = 30

--[[
    Bad Shields goes quiet below this health; zero is Always. Fifty ships, a
    maintainer decision: below half the shield is a save. Whole percentages,
    because the label prints the number.
]]
ns.SHIELD_HEALTH_THRESHOLDS = { 0, 50, 40, 30, 10 }
ns.SHIELD_HEALTH_THRESHOLD_DEFAULT = 50

-- On the Bad Pets ladder; a minute, copied from the maintainer's own profile.
ns.SHIELD_COOLDOWN_DEFAULT = 60

-- The classes that take rage from damage taken, and so lose it to an absorb.
ns.RAGE_TANK_CLASSES = { DRUID = true, WARRIOR = true }

--[[
    locType to the panel's boxes, paired as the reference aura does
    (wago.io/qhD2-4WN6). PACIFYSILENCE passes when either box is ticked. An
    unmapped locType stays quiet rather than announcing under a name nobody chose.
]]
ns.INCAPACITATED_EFFECTS = {
	CHARM = { "charm" },
	POSSESS = { "charm" },
	CONFUSE = { "confuse" },
	DISARM = { "disarm" },
	FEAR = { "fear" },
	FEAR_MECHANIC = { "fear" },
	PACIFY = { "pacify" },
	PACIFYSILENCE = { "pacify", "silence" },
	ROOT = { "root" },
	SCHOOL_INTERRUPT = { "schoolInterrupt" },
	SILENCE = { "silence" },
	STUN = { "stun" },
	STUN_MECHANIC = { "stun" },
}

--[[
    Data/Default-Settings.lua seeds a key per row and Options-Incapacitated.lua
    draws one, so the two can't disagree. Ordered by what each costs a tank.
]]
-- { settings key, locale suffix, ships on }
ns.INCAPACITATED_ROWS = {
	{ "stun", "STUN", true },
	{ "fear", "FEAR", true },
	{ "charm", "CHARM", true },
	{ "confuse", "CONFUSE", true },
	{ "silence", "SILENCE", true },
	{ "pacify", "PACIFY", true },
	{ "schoolInterrupt", "SCHOOL_INTERRUPT", true },
	{ "root", "ROOT", true },
	{ "disarm", "DISARM", true },
}

--[[
    Picks the Short or Long row; it routes, never filters. No zero: "nothing is
    ever short" is what switching the Short row off already does.
]]
ns.INCAPACITATED_LONG_THRESHOLDS = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 }
ns.INCAPACITATED_LONG_DEFAULT = 5

--[[
    The aura API's dispelName to our locale suffix. Any other answer drops the
    clause (Features/Incapacitated.lua picks a _PLAIN format). The client has no
    global label for these.
]]
ns.DISPEL_TYPES = {
	Magic = "MAGIC",
	Curse = "CURSE",
	Disease = "DISEASE",
	Poison = "POISON",
}

-- C_LossOfControl names no caster; the combat log's stamp is read back only inside this window.
ns.INCAPACITATED_AURA_WINDOW = 1

-- Not a setting: it only collapses back-to-back effects; anything long enough to tune would swallow the next real one.
ns.INCAPACITATED_COOLDOWN = 1.5

--------------------------------------------------------------------------------
-- Tank Deaths
--------------------------------------------------------------------------------

--[[
    Era and TBC classes; Paladin and Shaman both stay so the panel doesn't
    change shape by faction. Options/Options-Tank-Deaths.lua sorts by the
    localized class name, so order here doesn't matter.
]]
ns.DEATH_CLASSES = {
	"DRUID",
	"HUNTER",
	"MAGE",
	"PALADIN",
	"PRIEST",
	"ROGUE",
	"SHAMAN",
	"WARLOCK",
	"WARRIOR",
}

-- Per class, so a wipe isn't a wall of text. The tank line has no cooldown on purpose: every tank death is wanted.
ns.DEATH_CLASS_COOLDOWN = 3

--[[
    A row's announce. PARTY finds no channel in a raid. A row's print is only
    the fallback when the announce found no channel, so a line never shows twice.
]]
ns.ANNOUNCE_SCOPES = { "NEVER", "PARTY", "GROUP" }
ns.ANNOUNCE_SCOPE_DEFAULT = "NEVER"

--[[
    A threshold, widest first, so a section can never be set to match nothing.
    ELITE_0 (elite at or above the player's level) exists because a dungeon
    boss carries no skull. Every rung that includes bosses says so in its label.
]]
ns.TARGET_RUNGS = { "ALL", "ELITE", "ELITE_0", "BOSS" }
ns.TARGET_RUNG_DEFAULT = "ALL"

ns.SOUND_NONE = "None"

--[[
    A stock game icon, apart from the TOC's IconTexture on purpose. The coords
    crop the frame stock icons carry, which LibDBIcon's own 5% inset leaves
    showing inside the ring.
]]
ns.MINIMAP_ICON = "Interface\\Icons\\Spell_Nature_Reincarnation"
ns.MINIMAP_ICON_COORDS = { 0.05, 0.95, 0.05, 0.95 }

-- One texture per index, 1-8; Features/Announcements.lua builds the print texture and the chat {rtN} token from these.
ns.RAID_ICONS = {
	"Interface\\TargetingFrame\\UI-RaidTargetingIcon_1", -- Star
	"Interface\\TargetingFrame\\UI-RaidTargetingIcon_2", -- Circle
	"Interface\\TargetingFrame\\UI-RaidTargetingIcon_3", -- Diamond
	"Interface\\TargetingFrame\\UI-RaidTargetingIcon_4", -- Triangle
	"Interface\\TargetingFrame\\UI-RaidTargetingIcon_5", -- Moon
	"Interface\\TargetingFrame\\UI-RaidTargetingIcon_6", -- Square
	"Interface\\TargetingFrame\\UI-RaidTargetingIcon_7", -- Cross
	"Interface\\TargetingFrame\\UI-RaidTargetingIcon_8", -- Skull
}

-- Leads every line sent to other players (Cross); prints carry none.
ns.TARGET_MARKER = "{rt7}"

-- Molten Core and Blackwing Lair bosses for the Example lines; locale keys, since each client names them differently.
ns.SAMPLE_BOSSES = {
	L["SAMPLE_BOSS_LUCIFRON"],
	L["SAMPLE_BOSS_MAGMADAR"],
	L["SAMPLE_BOSS_GEHENNAS"],
	L["SAMPLE_BOSS_GARR"],
	L["SAMPLE_BOSS_SHAZZRAH"],
	L["SAMPLE_BOSS_GEDDON"],
	L["SAMPLE_BOSS_GOLEMAGG"],
	L["SAMPLE_BOSS_SULFURON"],
	L["SAMPLE_BOSS_MAJORDOMO"],
	L["SAMPLE_BOSS_RAGNAROS"],
	L["SAMPLE_BOSS_RAZORGORE"],
	L["SAMPLE_BOSS_VAELASTRASZ"],
	L["SAMPLE_BOSS_BROODLORD"],
	L["SAMPLE_BOSS_FIREMAW"],
	L["SAMPLE_BOSS_EBONROC"],
	L["SAMPLE_BOSS_FLAMEGOR"],
	L["SAMPLE_BOSS_CHROMAGGUS"],
	L["SAMPLE_BOSS_NEFARIAN"],
}

-- One roster name per class, so name and class color agree. Proper names: never localized.
ns.SAMPLE_NAMES = {
	DRUID = "Aero",
	HUNTER = "Spek",
	MAGE = "Portalrico",
	PALADIN = "Aiek",
	PRIEST = "Katz",
	ROGUE = "Fathom",
	SHAMAN = "Moondragon",
	WARLOCK = "Greasy",
	WARRIOR = "Prima",
}

ns.SPELL_TOGGLE_WIDGET_TYPE = ADDON_NAME .. "_SpellToggle"

ns.LINKS = {
	CURSEFORGE = "https://www.curseforge.com/wow/addons/control-freak",
	GITHUB = "https://github.com/Gogo1951/Control-Freak",
	DISCORD = "https://discord.gg/eh8hKq992Q",
	WAGO = "https://addons.wago.io/addons/control-freak",
}

--------------------------------------------------------------------------------
-- Sounds
--------------------------------------------------------------------------------

--[[
    A suffix names the alert the sound was made for (a spare names how it
    sounds); which alert plays it is Data/Default-Settings.lua's call. Never
    rename a suffix: profiles store the full picker name, and an unregistered
    name leaves that alert silent. One to two seconds, .ogg only (a third to a
    quarter of the mp3's size; macOS: afconvert -f Oggf -d vorb in.mp3 out.ogg).
]]
-- { picker name suffix, file name under Includes/Sounds/ }
ns.SOUNDS = {
	{ "Taunt", "cf-taunt.ogg" },
	{ "AOE Taunt", "cf-aoe-taunt.ogg" },
	{ "Interrupt", "cf-interrupt.ogg" },
	{ "Fear", "cf-fears.ogg" },
	{ "Nova", "cf-nova.ogg" },
	{ "Parry", "cf-parry.ogg" },
	-- Spares that became defaults, keeping their names; Thunder keeps Thanks for the Buff's.
	{ "Failure 4", "cf-failure-4.ogg" },
	{ "Failure 2", "cf-failure-2.ogg" },
	{ "Magic 2", "cf-magic-2.ogg" },
	{ "Thunder", "cf-thunder.ogg" },
	--[[
	    Nothing below plays out of the box (Incapacitated points at Negative
	    Beeps but ships silent). Taunt Resist and Tank Death keep their names
	    though their alerts play spares.
	]]
	{ "Taunt Resist", "cf-taunt-resist.ogg" },
	{ "Tank Death", "cf-tank-death.ogg" },
	{ "Magic", "cf-magic.ogg" },
	{ "Failure", "cf-failure.ogg" },
	{ "Failure 3", "cf-failure-3.ogg" },
	{ "Negative Beeps", "cf-negative-beeps.ogg" },
	{ "Defeat", "cf-defeat.ogg" },
	{ "Game Over", "cf-game-over.ogg" },
	{ "Sad Trumpet", "cf-sad-trumpet.ogg" },
}

-- Suffix -> full picker name, the name LibSharedMedia registers and a profile stores.
ns.SOUND_NAMES = {}
for _, row in ipairs(ns.SOUNDS) do
	ns.SOUND_NAMES[row[1]] = L["ADDON_TITLE"] .. ": " .. row[1]
end

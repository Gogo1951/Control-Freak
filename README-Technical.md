# Control Freak // Technical Reference

> Code map for working on Control Freak: where things live, how they connect, and the traps. Where this and the code disagree, the code wins.

## File Map

```text
Control-Freak/
├── .github/
│   ├── ISSUE_TEMPLATE/  config.yml per add-on; defect.yml and request.yml shared from Common-Core
│   └── workflows/
│       ├── ci.yml  Calls Common-Core: shared-file, kit, lint and StyLua checks
│       ├── issue-labels.yml  Calls Common-Core: labels new issues
│       └── package.yml  Calls Common-Core: CurseForge and Wago release on a tag
├── .gitattributes, .gitignore  Shared from Common-Core
├── .luacheckrc
├── .pkgmeta  Externals; ignore list also keeps Data/Wrath, Data/Mists, Data/Mainline out of the zip
├── Control-Freak_Vanilla.toc  Classic Era; lists Data/Vanilla then Data/Discovery
├── Control-Freak_TBC.toc  TBC Anniversary
├── Control-Freak_Camelot.toc  WoW Forever: Forever-Casts and Options-Forever in place of the combat-log files
├── Data/
│   ├── Flavor.lua  ns.FLAVOR from X-Flavor, ns.IS_DISCOVERY, ns.DATA_FOLDER
│   ├── Data.lua  Locale init, palette, registry names, ladders, feature keys and groups, sample roster, sounds
│   ├── Message-Languages.lua  Send Messages In: every language's whisper defaults and sent strings
│   ├── Default-Settings.lua  ns.DATABASE_DEFAULTS, with why each default ships as it does
│   └── {Flavor}/  Vanilla, Discovery, TBC, Camelot, Wrath, Mists, Mainline; six files each:
│       Abilities, Peer-Pressure-Abilities, Armor-Debuffs, Items, Sample-Spells, Interrupts-{Flavor}.lua
├── Diagnostics/  Magic Eraser's framework, copied whole; Manifests.lua is Control Freak's part
├── Features/
│   ├── Core.lua  Version, ns.EVENT_NAMES, dispatcher, combat-log registration, AceDB, prune, migrations, login
│   ├── Utilities.lua  Colors, spell links, combat-log flag tests, group/tank/class lookups, ns.ResolveChoice
│   ├── Announcements.lua  Sounds, prints, parts, sent chat and the safe cut, whispers, ns:Alert
│   ├── Ability-Index.lua  ns.ABILITY_MAP/GROUPS, ignore list, taunt kinds, ns.CATEGORY_FEATURE
│   ├── Alert-Gates.lua  Group switches, per-feature scope gates, the registration test
│   ├── Enemy-Tier.lua  Against-ladder rung per mob, cached
│   ├── Enemy-Target.lua  Who each mob was last seen swinging at
│   ├── Whisper-Election.lua  One whisper per culprit however many Control Freak clients see it
│   ├── Combat-Log.lua, Taunts.lua, Interrupts.lua  Combat-log handler, dedupe, dispatch; not on Camelot
│   ├── Fears.lua, Incapacitated.lua, Tank-Deaths.lua, Peer-Pressure.lua
│   ├── Tanking-Tools-Cold-Opener.lua, Tanking-Tools-Armor.lua
│   ├── Bad-Mages.lua, Bad-Parry-Monkeys.lua, Bad-Priests.lua
│   ├── Bad-Pets.lua  Pet taunts on auto-cast, and the zone-in pet check (Camelot too)
│   ├── Forever-Casts.lua  Camelot only: the player's and pet's taunts, the player's interrupts
│   ├── Menu-Kit.lua  Kit copy from Common-Core, never edited here
│   ├── Minimap-Menu.lua  What the mini-map menu holds
│   └── Minimap-Button.lua  LDB launcher, LibDBIcon registration
├── Includes/
│   ├── Images/  Icon; Menu-Arrow and Menu-Plate belong to Menu-Kit
│   ├── Libraries/  Rewritten from .pkgmeta on every tag; hand edits are lost
│   └── Sounds/  .ogg only
├── Locales/  enUS plus ten
├── Options/
│   ├── Options-Kit.lua  Kit copy from Common-Core, never edited here
│   ├── Options-Utilities.lua  Kit strings, widths, ns.FEATURES, status line, sound list, cooldown labels
│   ├── Options-Feature-Scope.lua  Every tab's opening block: summary, enable, role ladder, scope rows
│   ├── Options-Alert-Section.lua  The alert block, samples, the whisper composer, the pet-check row
│   ├── Options-Ability-Toggles.lua  Spell-toggle widget, per-class ability lists, taunt kind column
│   ├── Options-General.lua  Root panel and the two group pages
│   ├── Options-{Tab}.lua  One per feature tab; Tracked Abilities sub-panels live in their tab's file
│   ├── Options-Forever.lua  Camelot's one page, in place of every feature page
│   ├── Options-Tanking-Tools.lua  ns.TANKING_TOOLS, the parent tab, one sub-panel per tool
│   └── Options.lua  Panel registration and /freak; Profiles and Feedback & Support are stock
├── LICENSE
├── README.md, README-Notes.md, README-Technical.md, README-Testing.md
```

No `Tests/`. Data, Features and Options load in TOC order because later files alias what earlier ones build (`ns.ABILITY_MAP`, `ns.UNIT_TOKENS`, `ns.stateResets`). Must stay gone: `Features/Tanking-Tools-{Parry,Nova,Bubble}.lua`, `Features/Bad-Pet.lua` and `Options/Options-Bad-Pet.lua` (singular), an unsuffixed `Control-Freak.toc`, `Data/Abilities.lua`, `Features/Diagnostics.lua`, `Options/Options-Apology.lua`, root `Core.lua`/`Options.lua`, `.mp3` sounds.

## Architecture

### Event Loop

- One frame in `Features/Core.lua`. The dispatcher logs (when Diagnostics logging is on) and calls `ns:On<EventInCamelCase>`, built once from `ns.EVENT_NAMES`, which has a Classic and a Camelot list (`HAS_COMBAT_LOG`). `UNIT_EVENTS` register for player and pet only.
- On-demand (`ON_DEMAND_EVENTS`): `COMBAT_LOG_EVENT_UNFILTERED`, owned by `UpdateCombatLogRegistration`, registered only while `ns:IsAlertGateOpen()`; `PET_BAR_UPDATE`, owned by `ns.ListenForPetBar`, only while the pet check waits for a bar.
- The registration test is re-run by `ns:ApplyProfile`, `PLAYER_ENTERING_WORLD`, `ZONE_CHANGED_NEW_AREA`, and every switch that feeds it (All Alerts, group switches, feature enables, While in Instances) through `ns.UpdateCombatLogRegistration`. It reads `enabled`, group switch and `instanceOnly` only (`FeatureCouldFire`); seat questions stay out because the Main Tank assignment fires no reliable event to re-test on.
- `LOSS_OF_CONTROL_ADDED` (flat) and `ns:HandleUnitDeath` (ahead of the ability lookup) check All Alerts and their tab's gates themselves.
- Per-fight state: each file appends a reset to `ns.stateResets`; Core runs them on `PLAYER_ENTERING_WORLD`. The tables that grow per mob or bid empty whole at a cap rather than pruning.

### Combat Lockdown

- No macros, no protected frames, nothing deferred. The only guard is the kit's `ns:OpenOptionsPanel`; `/freak` and the menu's Options row add none.

### Main Pipeline: Classify, Gate, Dispatch, Render

`ns:OnCombatLogEventUnfiltered` (`Features/Combat-Log.lua`) reads `CombatLogGetCurrentEventInfo` once, then:

1. **Branches with no tracked ability first**, since the lookup drops every ID the add-on doesn't own: Incapacitated caster stamps, `SPELL_INTERRUPT` → `ns:HandleInterrupt`, melee swings → `ns.RememberEnemyTarget`, Cold Openers' pull clock, `UNIT_DIED`, misses → `DispatchMiss`, armor auras → `ns:HandleArmorDebuffs`. Each asks its own `ns:IsFeatureGateOpen`.
2. **Classify** via `ns.ABILITY_MAP`, or drop.
3. **Gate**: `ns.IsAbilityIgnored`, `ns.IsGroupSource`, pet test for `PET_TAUNT`, then the feature gate via `ns.CATEGORY_FEATURE`. AOE taunts pass `skipTankCheck`: the press that matters comes as the tank dies.
4. **Outcome**: `AURA` succeeds on applied/refresh, `CAST` on cast success, `SHIELD` on applied only; a miss on a Single Target taunt is a failure. Then the dedupe.
5. **Dispatch** to the owning `ns:Handle*`; **render** through `ns:Alert`.

Handler signatures are long and positional on purpose: a table would allocate on the hottest path.

### Scope Gates

- `ns.FEATURE_SCOPE_OPTIONS` names the questions each tab asks; `FeatureDefaults` builds keys from it and `ns.AddFeatureScope` draws from it, so a tab can't store what it doesn't show. A missing key means "not asked".
- `roleScope` is a ladder (`ns.ROLE_SCOPES`); `TANK_HEALER` is an OR. A dropped rung resolves to `ALWAYS` (widens, never silences).
- Tank = `ns.IsUnitTank`: raid Main Tank assignment in a raid (role tag ignored there, maintainer's rule; an unassigned raid has no tank), group-finder TANK role in a party. Healer is the HEALER role everywhere, raids included: there is no raid healing assignment.
- Group switches (`ns.FEATURE_GROUPS`, `profile.featureGroups`): anything but stored `false` is on. Tanking Tools belongs to no group.

### Enemy Classification

- `ns.GetEnemyTier` finds a unit token for the GUID (target, focus, mouseover, boss1–5, name plates, group targets) and returns a `ns.TARGET_RUNGS` position. `ELITE_0` exists because dungeon bosses carry no skull.
- **`nil` passes**: unclassifiable mobs never silence a section. Parry Monkey alone wants proven `BOSS`. A mid-session level-up leaves cached `ELITE_0` answers stale until the next loading screen.

### Dedupe Keys

- Combat log: timestamp, caster GUID, spell ID, **outcome**, plus mob GUID for a Single Target taunt. The outcome is what lets a resist through after its cast; a time-window throttle would eat it.
- Interrupts key separately (they return before the shared dedupe). Incapacitated keys on `spellID`+`startTime`. Whispers key `kind:id`.

### Alert Sections and Rows

- Every alert is `ns.AddWhoseAlertSection` (panel) + `ns:Alert` (runtime), defaults from `WhoseAlertDefaults` in `Data/Default-Settings.lua`.
- A row is `{ print, announce }`. `announce` is `ns.ANNOUNCE_SCOPES`; `PARTY` finds nothing in a raid. **`print` is only the fallback** when the announce finds no channel (`ns.ResolveAlertDestination`), so a line never shows twice. Battlegrounds, arenas and WoW Forever's chat lockdown find no channel.
- `against` is a threshold; `alwaysWhenMarked` overrides it and is tested first: the log carries the mark on every line, while the rung may walk every name plate. `noTarget` sections carry neither key.
- Builder bends: `rows` (Incapacitated Short/Long), `rowKey` (Tank Deaths), one-row sections, `control` (noTarget only), `captionRow`/`captionRowFirst`, `extraRow`, `afterSample` (whispers), `noSound`, `noHeader`.
- Sound plays only with a line. `ns:Alert` re-checks the group (`ns:PassesAlertGates`) on purpose, so a dispatch missing its early outsider bail still can't announce a mob's cast as a member's.

### Messages and Languages

- Arguments reach `ns:Alert` as parts (`ns.PlayerPart`, `SpellPart`, `TargetPart`, `LocalePart`), rendered rich for the print and plain for chat. `ns.RenderAlertPart` is exported for Diagnostics.
- **Two languages per line**: prints read `ns.L` (client language); sent lines and whispers read `ns.GetSentString` / `ns.GetDefaultWhisper` in `profile.messageLanguage` (`Data/Message-Languages.lua`, which loads every language because AceLocale loads only the client's). `LocalePart` exists so a seat, seconds, dispel type or stand-in follows the same split.
- Brand last: `ns.BuildAlertLine` for prints, `SignOff` for chat; the closing period (or `。`) is trimmed.
- 255 bytes (`ns.CHAT_MESSAGE_MAX_LENGTH`): overflow drops the sign-off, then `SafeCutLength` cuts at the last point with no open escape and no half-written character, or sends nothing.

### Whispers

- Four editable whispers (`ns.WHISPER_KINDS`: nova, parry, pet, shield), stored as `whisper` + `whisperMessage` at `ns.WHISPER_PATHS`. `{word}` tokens filled by `ns.FillWhisper`; an over-long text falls back to the language's default (`ns:BuildWhisper`). Empty text sends nothing.
- Composer (`AddWhisperComposer`): Send Messages In, the box, tokens, Too Long, Reset, Example, Send Test to Me. `ns.SetMessageLanguage` swaps only texts still equal to the old language's default.
- Election (`ns:QueueGroupWhisper`): random bid broadcast as `kind:id:priority:senderGUID`, held `ns.WHISPER_ELECTION_DELAY`; higher bid wins, ties break on GUID; bids heard early are kept in `heard`. Each client builds its own text before bidding and only bids when it has text.

### Features With Non-Obvious Behavior

- **Taunts**: a success reports only if the mob wasn't already hitting the taunter (`enemyTarget`, melee swings only; unknown → report). Failures and AOE never suppressed. Single Target/AOE (`ns.GetTauntKind`, `ns.IsAoeTaunt`) decides section, miss reporting, dedupe key and tank-check skip. No steal detection: the log carries no intent, so don't build it.
- **Interrupts**: watched on `SPELL_INTERRUPT` directly, no ability list. Era's interrupted ID can be `0`; `UNIT_SPELLCAST_INTERRUPTED` lends the real one inside `INTERRUPTED_CAST_WINDOW`.
- **Incapacitated**: `C_LossOfControl` for what/how long, the player's debuff for the dispel type, a combat-log stamp for the caster (one slot, so only debuffs and interrupts stamp it: a HoT would overwrite the fear's caster). Longest effect wins. Short/Long route rather than filter. Seat opener read live. Its own tab, not a Tanking Tool, because only a feature can ask a scope question (the player's seat).
- **Tank Deaths**: alert (tank) plus print-only class log (`ns:PrintLine`). The handler resolves the tank row first, so a tank death the section won't report falls through to the class log. No `groupHasTank`.
- **Bad Parry Monkeys**: Parries reports only a mob with a known *other* holder (`ns.EnemyIsOnSomeoneElse`; unknown → quiet), reads both swing and spell misses. Parry Monkey counts the player's own parries on proven bosses; `monkey.count` is saved state, zeroed on joining a raid.
- **Bad Pets**: owner via `partypetN`/`raidpetN`. The **pet check** (`ns:CheckPetOnZoneIn`) prints, on a dungeon/raid zone-in (not a reload), each of the player's own pet taunts on auto-cast; with an empty bar it waits for one `PET_BAR_UPDATE`. Camelot asks `ns.IsForeverPetCheckOn`.
- **Bad Priests**: absent from Discovery and Wrath-onward data; the tab still registers and a status line says it can't fire.
- **Tanking Tools**: ships off as the opt-in. Cold Openers' pull clock starts when the section is switched on (mobs already up are clocked from then) and never stamps players, so they can't evict mobs from the capped table. Armor counts stacks rather than reading the dose slot; `ns.GroupHasClass` ignores alive/connected on purpose (could the debuff ever land), unlike `ns.GroupHasTank`.

### WoW Forever (Camelot)

- Registering the combat log raises `ADDON_ACTION_FORBIDDEN`; most in-combat values are secret. `Features/Forever-Casts.lua` reports only the player's taunts and interrupts and their pet's taunts, from `UNIT_SPELLCAST_*`.
- Every value goes through `issecretvalue`; secret = missing. A hidden mob name switches to the `_NO_TARGET` format and prints only.
- Interrupts: a cast in `ns.INTERRUPT_SPELLS` counts when an enemy's cast stops in the same `GetTime` frame. Known miss: an interrupt that hits nothing in the frame a teammate's lands takes the credit. Other folders' `Interrupts-{Flavor}.lua` feed only Diagnostics.
- Delivery is `ns:DeliverAlert`; settings in `profile.forever`, never gated by Classic scope or target filters.

### Options Panels (Options-Kit)

- Every panel registers as its builder function (`Kit.RegisterPanel`), so **every repaint rebuilds it**. Every write ends in `ns.RefreshSettings`, which repaints all panels, the menu and the icon.
- Settings are read by path or getter on every call, never captured: a profile switch replaces `ns.db.profile`.
- `ns.AddFeatureScope` returns the tab's `hidden` predicate; sections hang a second predicate on their rows. Sub-panels and group pages never hide; `ns.AddQuietStatus` says what silenced them.
- Args are one flat table per panel: prefixes keep builders apart; `ns.BuildAbilityToggles` writes fixed `class<CLASS>` keys, so call it once per panel.
- Orders: a section owns 20; the whisper runs +17 to +19 in fractions.
- Sample bosses: `ns.BeginSampleDeal(key)` opens each build so a panel's Examples hold still across repaints.
- Unticking an ability writes every trigger into `ignoredSpells` (`ns.SetAbilityTracked`); a row is ignored if any trigger is.

### Mini-map Button and Menu

- `Features/Minimap-Button.lua`: hover opens the menu; Left-Click holds it; no other click has a job (Shift + Left-Click is swallowed).
- `Features/Minimap-Menu.lua` builds entries for Menu-Kit: All Alerts, then one block per `ns.FEATURES` record (Monitoring and Naughty List with flyouts of their tabs, Tanking Tools inline; Camelot: Taunts and Interrupts), then Options. Every switch flips through `ns:ApplyProfile`.

### Diagnostics

- `Diagnostics/Manifests.lua`: `ns.DIAGNOSTIC_API_CHECKS`, `ns:BuildAlertContextReport` (first read for "nothing fires"), `ns.DIAGNOSTIC_NAME_LOOKUPS`, `ALERT_FORMATS` and `WHISPER_TOKENS` for Message Length, `ns.DIAGNOSTIC_DATA_SOURCES` (one row per flavor-folder file).
- Firehoses in `ns.DIAGNOSTIC_EVENT_EXCLUDE` are written back by their handlers through `ns:LogEventNow`; the election logs steps via `ns.LogWhisperStep`.
- `ns.ITEMS` has no feature reader; it exists for the Data Review.

## Files That Change Together

- **New registered event**: `ns.EVENT_NAMES` (both lists if both flavors) + `ns:On<Event>` in its file; a firehose also goes in `ns.DIAGNOSTIC_EVENT_EXCLUDE` with a `ns:LogEventNow` write-back.
- **New alert section**: `WhoseAlertDefaults` in `Data/Default-Settings.lua`, `_HEADER`/`_ENABLE`/`_DESC`/`_MINE`/`_OTHERS` and the format in `Locales/`, the format in every `sent` table in `Data/Message-Languages.lua`, `ALERT_FORMATS` in `Diagnostics/Manifests.lua`, `ns.AddWhoseAlertSection` call, `ns:Alert` call.
- **New row key**: panel `rows`, `WhoseAlertDefaults` 4th argument, handler `rowKey`, `ROW_KEYS` in `Features/Core.lua`, `SECTION_ROW_KEYS` in `Diagnostics/Manifests.lua`.
- **New feature tab**: `ns.FEATURE_KEYS`, `ns.FEATURE_SCOPE_OPTIONS`, `ns.OPTIONS_REGISTRY`, a group's `features` in `Data/Data.lua`; `FeatureDefaults`; feature and options files in every TOC; `Register` in `Options/Options.lua`; `ns.FEATURE_CAPTION_KEYS` and `FEATURE_ICONS` in `Options/Options-General.lua`; `TAB_*` and the group's `*_MINIMAP_SUMMARY` in `Locales/`.
- **New Tanking Tool**: `ns.TANKING_TOOLS`, `ns.OPTIONS_REGISTRY`, `ns.Build<registry>Options`.
- **New whisper**: `ns.WHISPER_KINDS`, `ns.WHISPER_PATHS`, a default per language in `ns.MESSAGE_LANGUAGES`, `whisperMessage` default, `WHISPER_TOKENS` in Manifests.
- **Changed enUS sent format or word**: the matching key in every `sent` table of `Data/Message-Languages.lua`.
- **New ability**: the row in every flavor folder where it's live (and none where its ID means something else); a new category also needs `ns.CATEGORY_FEATURE`, a dispatch branch, and the Tracked Abilities `BuildAbilityToggles` call.
- **New sound**: `.ogg` in `Includes/Sounds/` + `ns.SOUNDS` row.

## Saved Variables

- `ControlFreakDB` (`ns.SAVED_VARIABLES_NAME`), AceDB-3.0, created on `PLAYER_LOGIN`. Every setting, Parry Monkey's count, migration flags; `sv.messageLanguageMigrated` sits at the root.
- **Model: Simple** (`AceDB:New(..., true)`): one `Default` profile, everything in `ns.db.profile`, `ns.db.global` unused. Reset Profile clears everything: mini-map position, ignored abilities, taunt kinds, whisper texts, message language, the Parry Monkey count. New settings go in `profile`.
- No default-list seeding: `ignoredSpells` and `tauntKinds` are diff maps against the data, shipping empty, never refilled.
- `PruneOtherClientCharacters` runs right after `AceDB:New`; not a migration.

### Migration Chain

1. `MigrateMessageLanguage` (remove after 2026-12-27): before `AceDB:New`, on the raw table, once per account. A profile with a whisper on or any row announcing gets the client locale and that language's whisper defaults.
2. `MigrateParries` (remove after 2026-11-27), top of `ns:ApplyProfile`: Tanking Tools' Parries into Bad Parry Monkeys; `parriesMigrated` flag.
3. `MigrateRowOutputs` (remove after 2026-11-27), after it: `{ enabled, output }` rows to `{ print, announce }`.

Older shape changes shipped with no bridge (maintainer's call); their stale keys stay unread until a reset.

## Pitfalls & Why

- **Stripping pipes or colors from a sent body**: a spell link is one escape; the client drops the whole message silently. `StripChatFormatting` converts only raid-icon textures.
- **Cutting at 255 with `string.sub`**: lands inside a link or a multi-byte character. Use `SafeCutLength`.
- **Reading the miss type from the wrong slot**: 12th on `SWING_MISSED`, 15th on `SPELL_MISSED`; the wrong one compares a number to `"PARRY"` forever. Combat-Log normalizes before `DispatchMiss`.
- **Replacing `ns.ABILITY_MAP` instead of wiping it**: `Features/Combat-Log.lua` aliases it at load.
- **Treating `ns.GetEnemyTier` as boolean**: `nil` must pass; test `tier == nil` by name.
- **Throttling alerts on a time window**: merges a cast with its miss and eats resists.
- **Starting a cooldown before the gates**: a filtered event swallows the next real one. Whispering handlers call `ns:PassesAlertGates` first; Incapacitated and Tank Deaths resolve the row destination first.
- **Reading `row.print` as "will show"**: ask `ns.ResolveAlertDestination`.
- **Comparing names in the election**: `CHAT_MSG_ADDON` gives `Name-Realm`, own-name APIs drop the realm; the echo filter fails. Compare GUIDs.
- **Sending a sent line through `ns.L`**: it goes out in the client's language, not Send Messages In. Sent text uses `ns.GetSentString` or a `LocalePart`.
- **Changing an enUS sent string without `Data/Message-Languages.lua`**: other players keep reading the old words; English players too, since `enUS` has its own `sent` row.
- **`control` on a targeted section**: overwritten by the Against ladder. Use `captionRow`.
- **A `groupHasTank` default on a tab that doesn't ask it**: gates the tab on an invisible switch.
- **Reusing a retired saved key**: AceDB won't fill a table default into a slot holding a scalar; the first read errors. Use a fresh key.
- **Flipping `enabled`, a group switch or `instanceOnly` without `ns.UpdateCombatLogRegistration`**: the combat log stays hooked for a dead feature or unhooked for a live one.
- **Two builders writing the same args key**: the later one silently wins.
- **Reading `ability.isAoe` for a taunt**: ignores the player's pick; use `ns.IsAoeTaunt`.
- **`LibDBIcon:Show`/`Hide`**: a profile reset replaces `profile.minimap`, so the button writes to the detached old table. `ns:ApplyMinimapButton` uses `Refresh`.
- **`RegisterEvent` in a feature file**: the dispatcher never routes it and the probe never tests it.
- **`spellId` on `LossOfControlData`**: it's `spellID` there, `spellId` on `AuraData`.
- **`dialogControl = "LSM30_Sound"`**: that widget isn't shipped; the picker is a plain `select` over `ns.GetSoundValues`.
- **Renaming an `ns.SOUNDS` suffix**: profiles store the full picker name and go silent.
- **Registering the combat log on Camelot**: `ADDON_ACTION_FORBIDDEN`, uncatchable. `HAS_COMBAT_LOG` guards it.
- **Testing a Camelot value without `issecretvalue`**: comparing a secret errors.
- **A retired locale key name reused**: a stale translation would win over the English fallback.

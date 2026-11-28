local L = LibStub("AceLocale-3.0"):NewLocale("ControlFreak", "deDE")
if not L then
	return
end

--------------------------------------------------------------------------------
-- Identity
--------------------------------------------------------------------------------

L["ADDON_TITLE"] = "Control Freak"
L["ADDON_SHORT_NAME"] = "Control Freak"
L["OPTIONS_DESCRIPTION"] =
	"Kampfansagen zu Spott, Unterbrechungen, Furcht, Tank-Toden, bösen Begleitern, parierten Angriffen, Rüstungsschwächungen und anderen kritischen Kampfereignissen. Verfolge mit anpassbaren Meldungen, wer gespottet hat, was fehlgeschlagen ist, wer einen Zauber unterbrochen hat und was passiert ist."

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"Version %s. Die Einstellungen (einschließlich der Option, diese Nachricht abzuschalten) findest du unter Optionen > AddOns > Control Freak. Gefällt dir dieses Add-on? Erzähl einem Freund davon, markiere es auf CurseForge als Favorit oder gib ihm auf GitHub einen Stern. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "Aus Sicherheitsgründen kann das Optionsfenster im Kampf nicht geöffnet werden."

--------------------------------------------------------------------------------
-- General Panel
--------------------------------------------------------------------------------

L["ENABLE_WELCOME_MESSAGE"] = "Willkommensnachricht aktivieren"
L["ENABLE_WELCOME_MESSAGE_DESC"] = "Zeigt beim Einloggen die Begrüßung von Control Freak."
L["ENABLE_MINIMAP_BUTTON"] = "Minikartensymbol aktivieren"
L["ENABLE_MINIMAP_BUTTON_DESC"] = "Zeigt das Symbol von Control Freak an deiner Minikarte."

L["OPTIONS_MASTER_SWITCH_HEADER"] = "Hauptschalter"
L["OPTIONS_FEATURES_HEADER"] = "Funktionen"
-- Each group's name, its switch's caption (on the root panel's Features and its own page), and that switch's tooltip, whose %s is the group's own name, then each group's page summary. The group page's other switches read each tab's own name (TAB_*).
L["OPTIONS_MONITORING_LABEL"] = "Überwachung"
L["OPTIONS_NAUGHTY_LIST_LABEL"] = "Sündenregister"
L["OPTIONS_ENABLE_MONITORING"] = "Überwachung aktivieren"
L["OPTIONS_ENABLE_NAUGHTY_LIST"] = "Sündenregister aktivieren"
L["OPTIONS_GROUP_ENABLE_DESC"] =
	"Schaltet alles unter %s auf einmal aus oder wieder ein. Jede Funktion behält ihren eigenen Schalter, also bringt das Wiedereinschalten genau das zurück, was du vorher hattest."
L["OPTIONS_MONITORING_SUMMARY"] =
	'Was im Kampf passiert ist: Spott, Unterbrechungen, Furcht, der Verlust der Kontrolle über deinen Charakter, Tank-Tode und die Abklingzeiten eines Klassenkameraden. Schaltest du "Überwachung" aus, verstummen alle sechs auf einmal, und jede Funktion behält ihren eigenen Schalter.'
L["OPTIONS_NAUGHTY_LIST_SUMMARY"] =
	'Jemand in der Gruppe, der dem Tank die Arbeit schwerer macht: die Nova eines Magiers, jemand, der kein Tank ist und von einem Boss pariert wird, ein Begleiter mit aktivem Spott, ein Priesterschild auf einem Wut-Tank. Schaltest du "Sündenregister" aus, verstummen alle vier auf einmal, und jede Funktion behält ihren eigenen Schalter.'

L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/freak"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Öffnet das Optionsfenster dieses Add-ons."

--[[
    The add-on's own switch. KILL_SWITCH names it in the status line a silenced
    page opens on, naming its REACH rather than the act of throwing it.
    KILL_SWITCH_ENABLE captions it under the General panel's Master Switch
    header, and KILL_SWITCH_ENABLE_DESC is that switch's tooltip.
]]
L["KILL_SWITCH"] = "Alle Meldungen"
L["KILL_SWITCH_ENABLE"] = "Control Freak aktivieren"
L["KILL_SWITCH_ENABLE_DESC"] = "Schaltet alle Meldungen von Control Freak ein oder aus."

--------------------------------------------------------------------------------
-- Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Hilf Control Freak beim Aufleveln"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Dieses Add-on wurde von Spielern gebaut, die dieses Spiel lieben und es für alle so unterhaltsam wie möglich machen wollen. Wir werden nie um Spenden bitten. Die eigentliche Belohnung ist das Wissen, dass unsere Arbeit das Spiel für dich ein kleines bisschen besser macht. Wenn sie das tut, freuen wir uns, davon zu hören!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Hier ein paar Möglichkeiten, wie du uns helfen kannst, mehr Spieler zu erreichen."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Feedback geben: Einen Fehler gefunden oder eine Idee? Sag uns auf Discord Bescheid. Dein Feedback hilft uns, das Add-on zu verbessern, und Pull Requests sind immer willkommen."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Freunden davon erzählen: Kennst du jemanden, dem dieses Add-on gefallen könnte? Dann erzähl davon. Mundpropaganda hilft mehr Spielern, großartige Add-ons zu entdecken."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	'• Auf CurseForge favorisieren: Öffne unten den CurseForge-Link, melde dich an und klicke auf den Stern unter dem Button "Download". Favoriten helfen mehr Spielern, das Add-on zu entdecken.'
L["OPTIONS_LEVEL_UP_GITHUB"] =
	'• Stern auf GitHub vergeben: Öffne unten den GitHub-Link, melde dich an und klicke oben rechts auf "Star". Sterne helfen dem Projekt, sich für mehr kostenlose Entwicklerwerkzeuge zu qualifizieren.'
L["OPTIONS_LEVEL_UP_THANKS"] = "Danke, dass du Control Freak gewählt hast!"

L["OPTIONS_FEEDBACK"] = "Feedback & Unterstützung"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Links für Feedback & Unterstützung"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Um einen Link zu kopieren, klicke in sein Feld und drücke dann Strg+A und Strg+C."
L["OPTIONS_VERSION"] = "Version %s"

--------------------------------------------------------------------------------
-- Mini-map Button
--------------------------------------------------------------------------------

-- The menu kit's words (Features/Menu-Kit.lua), under the same keys in every add-on that draws one.
L["MENU_ON"] = "An"
L["MENU_OFF"] = "Aus"
L["MENU_TOGGLE"] = "Ein/Aus"
L["MENU_MORE"] = "%d weitere"
L["MENU_MORE_FEATURES"] = "Weitere Funktionen"
L["MENU_FEATURE_COUNT_ON"] = "%d an"
L["MENU_FEATURE_COUNT_OFF"] = "%d aus"
L["MENU_OPTIONS"] = "Optionen für Control Freak"
--[[
    Each block's summary names everything its switch reaches, to show a player
    what there is to turn on. TRANSLATORS: keep each to two lines in the
    menu. TANKING_TOOLS_MINIMAP_SUMMARY, the third, sits with its tab below.
]]
L["MONITORING_MINIMAP_SUMMARY"] = "Spott, Unterbrechungen, Furcht, Handlungsunfähigkeit, Tank-Tode und Gruppenzwang."
L["NAUGHTY_LIST_MINIMAP_SUMMARY"] = "Frostnovas, Parieraffen, Begleiter mit aktivem Spott und Schilde auf Wut-Tanks."
-- The gray note under All Alerts in the menu while it's off, in place of the blocks it silences.
L["MINIMAP_ALL_ALERTS_OFF"] = '"Alle Meldungen" ist aus, also wird nichts gemeldet.'

--------------------------------------------------------------------------------
-- Feature Tabs
--------------------------------------------------------------------------------

-- In tab order.
L["TAB_TAUNTS"] = "Spott"
L["TAB_INTERRUPTS"] = "Unterbrechungen"
L["TAB_FEARS"] = "Furcht"
L["TAB_INCAPACITATED"] = "Handlungsunfähig"
L["TAB_TANK_DEATHS"] = "Tank-Tode"
L["TAB_PEER_PRESSURE"] = "Gruppenzwang"
L["TAB_BAD_MAGES"] = "Böse Magier"
L["TAB_BAD_PARRY_MONKEYS"] = "Böse Parieraffen"
L["TAB_BAD_PETS"] = "Böse Begleiter"
L["TAB_BAD_PRIESTS"] = "Böse Priester"
L["TAB_TANKING_TOOLS"] = "Tank-Werkzeuge"

--------------------------------------------------------------------------------
-- Feature Scope
--------------------------------------------------------------------------------

L["SCOPE_ENABLE_DESC"] = "Schaltet diese Funktion ein oder aus."
--[[
    The dropdown beside every feature tab's enable, asking which seat the player
    has to be in. Always is the widest rung and the one most tabs ship on: it
    asks nothing about the seat at all.

    TRANSLATORS: these four sit beside a feature's enable and finish its sentence
    -- "Enable Incapacitation Monitoring" + "As a Tank" -- so they carry their
    own preposition rather than expecting one from the label, which lets each
    language put it where it belongs. They must also read on their own, since a
    closed dropdown shows the value without the label beside it. Keep them short:
    they share a 1.3-unit dropdown with "Elites Your Level+ & Bosses".
]]
L["SCOPE_ROLE_TANK"] = "Als Tank"
L["SCOPE_ROLE_HEALER"] = "Als Heiler"
L["SCOPE_ROLE_TANK_HEALER"] = "Als Tank oder Heiler"
L["SCOPE_ROLE_ALWAYS"] = "Immer"
L["SCOPE_ROLE_DESC"] =
	'Welche Rolle du spielen musst, damit diese Funktion überhaupt etwas sagt. Als Tank zählst du, wenn du im Schlachtzug als Haupttank eingeteilt bist oder in einer Gruppe in der Gruppensuche die Tank-Rolle gewählt hast. Im Schlachtzug bedeutet die Tank-Rolle nichts. Als Heiler zählst du nur, wenn du in der Gruppensuche die Heiler-Rolle gewählt hast, denn fürs Heilen gibt es keine Zuweisung im Schlachtzug. "Immer" lässt die Frage weg und löst aus, egal was du spielst.'
L["SCOPE_GROUP_HAS_TANK"] = "Wenn die Gruppe einen Tank hat"
L["SCOPE_GROUP_HAS_TANK_DESC"] =
	"Löst nur aus, während jemand in deiner Gruppe tankt und noch lebt. Im Schlachtzug heißt das ein eingeteilter Haupttank, ein Schlachtzug ohne Haupttank hat für Control Freak also keinen Tank. Ein Tank, der am Boden liegt, zählt nicht als Tank, denn genau dann hilft es, wenn jemand anderes die Bedrohung hält."
L["SCOPE_INSTANCE_ONLY"] = "Wenn du in einer Instanz bist"
L["SCOPE_INSTANCE_ONLY_DESC"] = "Löst nur in Dungeons und Schlachtzügen aus."

--[[
    The line at the top of a page that a switch somewhere else has silenced:
    All Alerts on any feature page, the group a feature tab sits under, or the
    feature a sub-page belongs to. A group uses STATUS_FEATURE_OFF too.

    TRANSLATORS: in both, the first %s is the name of the switch that is off
    (drawn gold) and the second is STATUS_OFF (drawn red). The rest are plain
    names: in STATUS_ALL_ALERTS_OFF the switch's caption and then the page it
    is on, in STATUS_FEATURE_OFF the page it is on. STATUS_OFF is the single
    word for a switch being off.
]]
L["STATUS_OFF"] = "aus"
L["STATUS_ALL_ALERTS_OFF"] =
	"%s: %s, daher löst auf dieser Seite nichts aus. Der Schalter dafür, %s, ist auf der Seite %s."
L["STATUS_FEATURE_OFF"] = "%s: %s, daher löst auf dieser Seite nichts aus. Der Schalter dafür ist auf der Seite %s."

--------------------------------------------------------------------------------
-- Alert Sections
--------------------------------------------------------------------------------

--[[
    Every alert on every tab is drawn as the same block, so each one owns five
    strings: a HEADER naming the thing that happened; an ENABLE reading "Enable
    Alerts for <that thing> On" -- the switch turns the telling on, not the
    event, and the target dropdown beside it finishes the sentence, so the
    string ENDS on the preposition (a section with no target drops the word); a
    DESC of one or two sentences; and a MINE and an OTHERS naming the two rows.
    ns.AddWhoseAlertSection in Options-Alert-Section.lua is where that shape
    lives.

    The ENABLE is the longest label in the add-on and fits its column with
    little to spare, so keep translations short -- a longer one clips with an
    ellipsis.
]]
L["ALERT_SECTION_ENABLE_DESC"] = "Schaltet diese Meldung ein oder aus."
L["ALERT_SOUND"] = "Ton abspielen"
L["ALERT_SOUND_DESC"] = "Spielt einen Ton ab, wenn diese Meldung ausgelöst wird."
L["ALERT_SOUND_FILE_DESC"] = "Wähle den Ton, den diese Meldung abspielt. Beim Auswählen wird er abgespielt."
-- The button under every alert's Example: prints that line to the player alone and plays its sound.
L["TRY_IT"] = "Ausprobieren"
L["TRY_IT_DESCRIPTION"] =
	"Schreibt die Zeile dieser Meldung in dein eigenes Fenster und spielt ihren Ton ab, so wie im Kampf. Niemand sonst sieht sie."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Spielt diesen Ton jetzt ab, egal ob der Ton eingeschaltet ist oder nicht."
-- The button on a Reset row, under a text box the player can edit.
L["OPTIONS_RESET"] = "Rücksetzen"
L["SOUND_NONE"] = "Kein Ton"

--[[
    The block every tab draws: whose cast is the row, beside it a Print box and
    an Announce dropdown, and the target filter is a ladder rather than a
    switch. Each section names its own two rows -- see
    TAUNTS_SUCCESS_MINE below -- because "My" and "Others'" agree with the noun
    in some languages and a shared "%s" template could not.

    TRANSLATORS: ALERT_AGAINST_DESC quotes one rung and one row by name; that
    wording must match your TARGET_RUNG_ELITE_0 and ALERT_MARKED_ALWAYS, or the
    tooltip explains a choice the player cannot find. ALERT_PRINT_DESC and
    ALERT_ANNOUNCE_DESC quote the Announce choices the same way. Keep
    ALERT_PRINT_HEADER short: it heads a narrow column of boxes. The four
    rungs are a threshold, widest first: each one counts itself and the ones
    after it, which is why every rung that includes bosses says so. Keep that
    in your translations -- a rung reading only "Elites" beside a separate
    "Bosses" reads as two disjoint sets.

    ALERT_MARKED_ALWAYS is the one control that WIDENS a section rather than
    narrowing it: a marked target counts whatever the rung says. Keep "Always"
    in it, and keep it distinct from the Announce choices -- this row decides
    WHETHER the alert fires, never where its line goes.
]]
L["ALERT_MINE_DESC"] = "Deine eigenen Zauber und Fähigkeiten, auch die deines Begleiters."
L["ALERT_OTHERS_DESC"] = "Die Zauber und Fähigkeiten aller anderen in deiner Gruppe."
-- The two column headers over a section's rows, then the Announce dropdown's three choices.
L["ALERT_PRINT_HEADER"] = "Anzeigen (nur ich)"
L["ALERT_ANNOUNCE_HEADER"] = "Ansagen"
L["ALERT_ANNOUNCE_NEVER"] = "Nie"
L["ALERT_ANNOUNCE_PARTY"] = "In einer Gruppe"
L["ALERT_ANNOUNCE_GROUP"] = "In Gruppe oder Schlachtzug"
L["ALERT_PRINT_DESC"] =
	'Ist das Kästchen angehakt, wird die Zeile in deinem eigenen Fenster angezeigt, wann immer sie nicht angesagt wird: wenn du allein bist, wenn "Ansagen" auf "Nie" steht, wenn "In einer Gruppe" auf einen Schlachtzug trifft, oder auf einem Schlachtfeld oder in einer Arena. Eine angesagte Zeile steht schon in deinem Chat, also wird sie nie doppelt angezeigt.'
L["ALERT_ANNOUNCE_DESC"] =
	'Wer die Zeile sonst noch sieht. "In einer Gruppe" schickt sie in einer Gruppe aus fünf oder weniger Spielern in den Gruppenchat und bleibt im Schlachtzug stumm. "In Gruppe oder Schlachtzug" schickt sie in den Gruppen- oder Schlachtzugchat, je nachdem, wo du gerade bist. Andere Leute vor dem ganzen Schlachtzug zu kommentieren ist genau das, womit sich ein Add-on unbeliebt macht, also ist diese Wahl einen Gedanken wert. Angesagt wird nichts, wenn du in keiner Gruppe bist, sowie auf Schlachtfeldern und in Arenen.'
L["ALERT_AGAINST_DESC"] =
	'Welche Gegner zählen, wobei jede Auswahl die nach ihr folgenden einschließt. Bosse sind Gegner mit Totenkopf-Stufe (??). Ein Dungeonboss trägt keinen eigenen Totenkopf und zählt deshalb als Elitegegner: "Elite deiner Stufe+ & Bosse" ist die Auswahl, die ihn behält und dabei das niedrigstufige Fußvolk um ihn herum weglässt. Solange "Bei markierten Zielen immer melden" angehakt ist, hat eine Zielmarkierung Vorrang vor alldem.'
L["TARGET_RUNG_ALL"] = "Alles"
L["TARGET_RUNG_ELITE"] = "Elite & Bosse"
L["TARGET_RUNG_ELITE_0"] = "Elite deiner Stufe+ & Bosse"
L["TARGET_RUNG_BOSS"] = "Bosse"
L["ALERT_MARKED_ALWAYS"] = "Bei markierten Zielen immer melden"
L["ALERT_MARKED_ALWAYS_DESC"] =
	"Ein Ziel mit Zielmarkierung (Totenschädel, Kreuz, jede der acht) zählt, egal was im Auswahlmenü neben dem Schalter steht. Mit Markierungen zeigt eine Gruppe auf die Gegner, auf die es ankommt, also fällt ein Ziel, das jemand markiert hat, nie heraus, nur weil es den falschen Rang oder die falsche Stufe hat."

--[[
    The cooldown dropdown's own entries, built by ns.BuildCooldownValues from a
    list of seconds. Whole minutes read as minutes, and zero reads as "No
    Cooldown" rather than "0 Second Cooldown".

    TRANSLATORS: one format serves every count it is given, one minute and five
    alike, so word each to read for any number. An abbreviated unit does.
]]
L["COOLDOWN_NONE"] = "Keine Abklingzeit"
L["COOLDOWN_SECONDS"] = "%d Sek. Abklingzeit"
L["COOLDOWN_MINUTES"] = "%d Min. Abklingzeit"

--------------------------------------------------------------------------------
-- Sample Lines
--------------------------------------------------------------------------------

--[[
    Only the "Example" label is written here. The line under it is rendered
    from the real message format below, so a reworded alert cannot leave a
    hand-copied example quoting the old text. The player's own name is the
    character they are on; SAMPLE_PLAYER stands in only until the client knows
    it. The other players' names are proper names in Data/Data.lua, the same in
    every locale. The pet's is translatable because it sits inside a sentence
    whose grammar a locale may want to agree with.
]]
L["SAMPLE_EXAMPLE"] = "Beispiel"
L["SAMPLE_PLAYER"] = "Gogo"
L["SAMPLE_PET"] = "Bello"

--[[
    The Molten Core and Blackwing Lair bosses the Example lines name, dealt one
    per line.

    TRANSLATORS: use each boss's name exactly as your client writes it, title
    included, not a translation of the English.
]]
L["SAMPLE_BOSS_LUCIFRON"] = "Lucifron"
L["SAMPLE_BOSS_MAGMADAR"] = "Magmadar"
L["SAMPLE_BOSS_GEHENNAS"] = "Gehennas"
L["SAMPLE_BOSS_GARR"] = "Garr"
L["SAMPLE_BOSS_SHAZZRAH"] = "Shazzrah"
L["SAMPLE_BOSS_GEDDON"] = "Baron Geddon"
L["SAMPLE_BOSS_GOLEMAGG"] = "Golemagg der Verbrenner"
L["SAMPLE_BOSS_SULFURON"] = "Sulfuronherold"
L["SAMPLE_BOSS_MAJORDOMO"] = "Majordomus Executus"
L["SAMPLE_BOSS_RAGNAROS"] = "Ragnaros"
L["SAMPLE_BOSS_RAZORGORE"] = "Razorgore der Ungezähmte"
L["SAMPLE_BOSS_VAELASTRASZ"] = "Vaelastrasz der Verdorbene"
L["SAMPLE_BOSS_BROODLORD"] = "Brutwächter Dreschbringer"
L["SAMPLE_BOSS_FIREMAW"] = "Feuerschwinge"
L["SAMPLE_BOSS_EBONROC"] = "Schattenschwinge"
L["SAMPLE_BOSS_FLAMEGOR"] = "Flammenmaul"
L["SAMPLE_BOSS_CHROMAGGUS"] = "Chromaggus"
L["SAMPLE_BOSS_NEFARIAN"] = "Nefarian"

--------------------------------------------------------------------------------
-- Ability Lists
--------------------------------------------------------------------------------

L["TRACKED_HEADER"] = "Verfolgte Fähigkeiten"
L["ABILITIES_ITEMS"] = "Gegenstände"
L["ABILITIES_CLASS_PET"] = "%s-Begleiter"

--------------------------------------------------------------------------------
-- Taunts
--------------------------------------------------------------------------------

L["TAUNTS_SUMMARY"] = "Spottfähigkeiten entreißen die Bedrohung dem, der sie gerade hält."
L["TAUNTS_ENABLE"] = "Spott-Überwachung aktivieren"

L["TAUNTS_SUCCESS_HEADER"] = "Erfolgreicher Spott"
L["TAUNTS_SUCCESS_DESC"] =
	"Ein Spott, der getroffen und jemand anderem den Gegner abgenommen hat. Ein Spott auf einen Gegner, der schon auf den Spottenden einschlägt, frischt nur die Bedrohung auf und rettet niemanden, deshalb bleiben solche still."
L["TAUNTS_SUCCESS_ENABLE"] = "Erfolgreichen Spott melden gegen"
L["TAUNTS_SUCCESS_MINE"] = "Mein erfolgreicher Spott"
L["TAUNTS_SUCCESS_OTHERS"] = "Erfolgreicher Spott anderer"

L["TAUNTS_FAILED_HEADER"] = "Fehlgeschlagener Spott"
L["TAUNTS_FAILED_DESC"] =
	"Ein Spott, der verfehlt hat, dem widerstanden wurde oder der auf etwas Immunes traf. Der Gegner hat sein Ziel nicht gewechselt, und nichts auf dem Bildschirm verrät es dir."
L["TAUNTS_FAILED_ENABLE"] = "Fehlgeschlagenen Spott melden gegen"
L["TAUNTS_FAILED_MINE"] = "Mein fehlgeschlagener Spott"
L["TAUNTS_FAILED_OTHERS"] = "Fehlgeschlagener Spott anderer"

L["TAUNTS_AOE_HEADER"] = "Flächenspott"
L["TAUNTS_AOE_DESC"] =
	"Ein Spott, der alles um sich herum auf einmal packt statt nur ein einzelnes Ziel. Jedes Wirken wird gemeldet, egal was es trifft, auch wenn die Gruppe keinen Tank hat."
L["TAUNTS_AOE_ENABLE"] = "Flächenspott melden"
L["TAUNTS_AOE_MINE"] = "Mein Flächenspott"
L["TAUNTS_AOE_OTHERS"] = "Flächenspott anderer"

L["TAUNTS_ABILITIES_DESC"] =
	'Entferne den Haken bei einem Spott, um ihn nicht mehr zu verfolgen. Im Auswahlmenü daneben wählst du "Einzelziel" oder "Fläche".'
-- The same intro on a client where no taunt's kind can be picked, so no row carries a dropdown.
L["TAUNTS_ABILITIES_DESC_NO_CHOICE"] = "Entferne den Haken bei einem Spott, um ihn nicht mehr zu verfolgen."
L["TAUNTS_KIND_SINGLE"] = "Einzelziel"
L["TAUNTS_KIND_AOE"] = "Fläche"
L["TAUNTS_KIND_DESC"] =
	'Dieser Spott packt einige wenige Gegner auf einmal und kann daher so oder so gemeldet werden. "Einzelziel" nennt jeden gepackten Gegner unter "Erfolgreicher Spott" und meldet seine Fehlschläge unter "Fehlgeschlagener Spott". "Fläche" meldet nur das Wirken, unter "Flächenspott", und lässt die Fehlschläge weg.'

--------------------------------------------------------------------------------
-- Interrupts
--------------------------------------------------------------------------------

L["INTERRUPTS_SUMMARY"] = "Unterbrechungen stoppen einen gegnerischen Zauber mitten im Wirken."
L["INTERRUPTS_ENABLE"] = "Unterbrechungs-Überwachung aktivieren"

L["INTERRUPTS_ALERT_HEADER"] = "Erfolgreiche Unterbrechungen"
L["INTERRUPTS_ALERT_DESC"] =
	"Ein Zauber, der mitten im Wirken unterbrochen wurde. Nennt, wer ihn unterbrochen hat und was unterbrochen wurde."
L["INTERRUPTS_ALERT_ENABLE"] = "Erfolgreiche Unterbrechungen melden gegen"
L["INTERRUPTS_ALERT_MINE"] = "Meine erfolgreichen Unterbrechungen"
L["INTERRUPTS_ALERT_OTHERS"] = "Erfolgreiche Unterbrechungen anderer"

--------------------------------------------------------------------------------
-- WoW Forever
--------------------------------------------------------------------------------

--[[
    WoW Forever's own page, which stands in for every feature page above on
    that client. FOREVER_DESCRIPTION replaces OPTIONS_DESCRIPTION on its
    General panel. In FOREVER_FEATURE_OFF, %s is the feature's tab name (Taunts
    or Interrupts), then the General panel's title. The section headers and the
    My AOE Taunts and My Successful Interrupts rows reuse the Classic strings
    above.
]]
L["FOREVER_DESCRIPTION"] =
	"Kampfansagen zu deinem eigenen Spott und deinen Unterbrechungen. WoW Forever hält den Rest des Kampfes vor Add-ons verborgen, daher ist das alles, was Control Freak hier sehen kann."
L["TAB_FOREVER"] = "WoW Forever"
L["FOREVER_SUMMARY"] =
	"WoW Forever hält den Großteil des Kampfes vor Add-ons verborgen, daher meldet Control Freak hier nur deinen eigenen Spott und deine Unterbrechungen. Es kann nicht erkennen, ob ein Spott gesessen hat, und sieht die Zauber anderer nicht."
L["FOREVER_FEATURE_OFF"] = "%s ist auf der Seite %s ausgeschaltet."
L["FOREVER_MINE_DESC"] = "Deine eigenen Zauber und Fähigkeiten, ohne die deines Begleiters."

L["FOREVER_TAUNTS_DESC"] =
	"Dein eigener Spott, mit dem Gegner, auf den du ihn eingesetzt hast. WoW Forever verrät Add-ons nicht, ob er gesessen hat, daher wird jeder gemeldet, den du wirkst."
L["FOREVER_TAUNTS_ENABLE"] = "Spott melden"
L["FOREVER_TAUNTS_MINE"] = "Mein Spott"
L["FOREVER_TAUNTS_PET"] = "Spott meines Begleiters"
L["FOREVER_TAUNTS_PET_DESC"] =
	"Die Zauber deines Begleiters: Knurren beim Begleiter eines Jägers, Leiden beim Leerwandler."
L["FOREVER_AOE_DESC"] =
	"Ein Spott, der alles um sich herum auf einmal packt statt nur ein einzelnes Ziel. Jedes Wirken wird gemeldet."

L["FOREVER_INTERRUPTS_DESC"] =
	"Ein Zauber, den du mitten im Wirken unterbrochen hast. WoW Forever verbirgt, welcher Zauber es war, daher nennt die Zeile deine Unterbrechung und den Gegner."
L["FOREVER_INTERRUPTS_ENABLE"] = "Erfolgreiche Unterbrechungen melden"

L["FOREVER_TAUNTS_MINIMAP_SUMMARY"] = "Dein eigener Spott, der deines Begleiters und Flächenspott."
L["FOREVER_INTERRUPTS_MINIMAP_SUMMARY"] = "Deine eigenen Unterbrechungen."

--------------------------------------------------------------------------------
-- Fears
--------------------------------------------------------------------------------

L["FEARS_SUMMARY"] = "Furchteffekte lassen Gegner davonrennen und verstreuen eine Gegnergruppe im ganzen Raum."
L["FEARS_ENABLE"] = "Furcht-Überwachung aktivieren"

L["FEARS_ALERT_HEADER"] = "Erfolgreiche Furchtzauber"
L["FEARS_ALERT_DESC"] =
	"Eine Furcht, die den Pull aus der Reichweite des Tanks verstreut. Eine Flächenfurcht wird bei jedem Wirken gemeldet, egal was sie trifft. Eine Furcht auf ein einzelnes Ziel wird nur gemeldet, wenn sie trifft, denn ein Widerstehen oder eine Immunität hat nichts bewegt."
L["FEARS_ALERT_ENABLE"] = "Erfolgreiche Furchtzauber melden"
L["FEARS_ALERT_MINE"] = "Meine erfolgreichen Furchtzauber"
L["FEARS_ALERT_OTHERS"] = "Erfolgreiche Furchtzauber anderer"

L["FEARS_ABILITIES_DESC"] = "Entferne den Haken bei einem Furchtzauber, um ihn nicht mehr zu verfolgen."

--------------------------------------------------------------------------------
-- Incapacitated
--------------------------------------------------------------------------------

L["INCAPACITATED_SUMMARY"] =
	"Sagt deiner Gruppe sofort Bescheid, wenn du die Kontrolle über deinen Charakter verlierst, damit jemand anderes für dich einspringen kann. Ein in Furcht versetzter Tank und ein zum Schweigen gebrachter Heiler sind die beiden, die es am dringendsten sagen müssten, und genau die beiden, die es in dem Moment am wenigsten können."
L["INCAPACITATED_ENABLE"] = "Überwachung der Handlungsunfähigkeit aktivieren"

L["INCAPACITATED_HEADER"] = "Handlungsunfähigkeit"
L["INCAPACITATED_DESC"] =
	"Sagt der Gruppe Bescheid, wenn du betäubt, in Furcht versetzt, zum Schweigen gebracht oder anderweitig außer Gefecht gesetzt wurdest: was dich getroffen hat, wer es gewirkt hat, wie lange es dauert und ob es jemand entfernen kann."
--[[
    No trailing preposition and nothing beside it: this alert has no target
    ladder, and its "Long" threshold is a row of its own, above the two rows it
    names.
]]
L["INCAPACITATED_ALERT_ENABLE"] = "Handlungsunfähigkeit melden"
--[[
    The only pair of rows in the add-on that is not My and Others'. The game
    reports the player's own losses of control and nobody else's, so "whose"
    has one answer; how LONG it lasts is the question with two.

    TRANSLATORS: keep the quotes around Long in the caption. They mark it as the
    word the two rows below are named after rather than as an adjective.
]]
L["INCAPACITATED_LONG_CAPTION"] = 'Mindestdauer für "lange" Effekte'
L["INCAPACITATED_LONG_CAPTION_DESC"] =
	"Wie lange ein Kontrollverlust dauern muss, um als lang zu gelten. Alles darunter ist kurz. Keiner von beiden wird verworfen. Die zwei Zeilen darunter legen fest, wohin jeder davon geht, und ab Werk sind sie auf unterschiedliche Ausgaben eingestellt."
-- The caption's dropdown: the first reads for 1 only, the second for 2 to 10.
L["INCAPACITATED_THRESHOLD_ONE"] = "%d Sekunde"
L["INCAPACITATED_THRESHOLD"] = "%d Sekunden"
L["INCAPACITATED_SHORT"] = "Meine kurze Handlungsunfähigkeit"
L["INCAPACITATED_SHORT_DESC"] =
	"Kürzer als die Dauer darüber außer Gefecht gesetzt. Ab Werk wird das nur in deinem eigenen Fenster angezeigt: Eine Betäubung, die vorbei ist, bevor jemand für dich hätte einspringen können, erklärt die globale Abklingzeit, die du gerade verloren hast, und ist niemandes Problem außer deinem."
L["INCAPACITATED_LONG"] = "Meine lange Handlungsunfähigkeit"
L["INCAPACITATED_LONG_DESC"] =
	"Mindestens für die Dauer darüber außer Gefecht gesetzt. Ab Werk wird das in einer Gruppe angesagt und im Schlachtzug angezeigt: Das ist der Fall, bei dem jemand anderes noch Zeit hat zu reagieren, und du bist genau die Person, die es nicht sagen kann. Ein Effekt ganz ohne Dauer, etwa eine Gedankenkontrolle, zählt als lang."

L["INCAPACITATED_EFFECTS_HEADER"] = "Erfasste Effekte"
L["INCAPACITATED_EFFECTS_DESC"] = "Entferne den Haken bei einem Effekt, um ihn nicht mehr zu melden."

L["INCAPACITATED_STUN"] = "Betäubungen einbeziehen"
L["INCAPACITATED_STUN_DESC"] = "Völliger Kontrollverlust, du stehst still. Schlaf zählt als Betäubung."
L["INCAPACITATED_FEAR"] = "Furcht einbeziehen"
L["INCAPACITATED_FEAR_DESC"] = "Völliger Kontrollverlust, du rennst in zufällige Richtungen. Der Gegner kommt mit."
L["INCAPACITATED_CHARM"] = "Gedankenkontrolle einbeziehen"
L["INCAPACITATED_CHARM_DESC"] =
	"Vollständig unter der Kontrolle von jemand anderem. Meist das Schlimmste auf dieser Liste, und meist ohne feste Dauer."
L["INCAPACITATED_CONFUSE"] = "Verwirrung einbeziehen"
L["INCAPACITATED_CONFUSE_DESC"] = "Völliger Kontrollverlust, du gehst in zufällige Richtungen."
L["INCAPACITATED_SILENCE"] = "Stille einbeziehen"
L["INCAPACITATED_SILENCE_DESC"] =
	"Du kannst keine Zauber wirken. Der Spott eines Druiden oder Paladins ist ein Zauber, also ist das ein Spott, der nicht kommt."
L["INCAPACITATED_PACIFY"] = "Befriedungen einbeziehen"
L["INCAPACITATED_PACIFY_DESC"] = "Du kannst nicht angreifen, Zauber funktionieren aber noch."
L["INCAPACITATED_SCHOOL_INTERRUPT"] = "Zaubersperren einbeziehen"
L["INCAPACITATED_SCHOOL_INTERRUPT_DESC"] =
	"Du kannst keine Zauber einer bestimmten Schule wirken. Sinnvoll, wenn du mit einem Zauber spottest, denn ein Druide oder Paladin, für den Natur oder Heilig gesperrt ist, hat keinen Spott."
L["INCAPACITATED_ROOT"] = "Wurzeleffekte einbeziehen"
L["INCAPACITATED_ROOT_DESC"] =
	"Du kannst dich nicht bewegen. Ein festgewurzelter Tank hat noch seine Spott-Taste, also geht der Gegner nirgendwohin."
L["INCAPACITATED_DISARM"] = "Entwaffnungen einbeziehen"
L["INCAPACITATED_DISARM_DESC"] =
	"Du kannst nicht mit Waffen angreifen. Wie bei Wurzeleffekten funktioniert die Spott-Taste weiterhin."

--------------------------------------------------------------------------------
-- Tank Deaths
--------------------------------------------------------------------------------

--[[
    One alert and one list: the tank going down is an alert section, with a row
    for your own death and one for every other tank's, and Deaths by Class is
    the log beside it.

    TRANSLATORS: the MINE and OTHERS rows name a death rather than a cast, which
    is why each carries a tooltip of its own. CLASS_ROW_DESC's %s is a class
    name, from the client.
]]
L["TANK_DEATHS_SUMMARY"] =
	"Erfahre sofort, wenn ein Tank in deiner Gruppe stirbt. Es ist der eine Tod, der ändert, was alle anderen als Nächstes tun sollten, und vierzig Schlachtzugsporträts sind der schlechteste Ort, um ihn zu bemerken."
L["TANK_DEATHS_ENABLE"] = "Überwachung von Tank-Toden aktivieren"

L["TANK_DEATHS_ALERT_HEADER"] = "Tank-Tode"
L["TANK_DEATHS_ALERT_DESC"] =
	"Im Schlachtzug zählen nur die als Haupttank eingeteilten Spieler, dich eingeschlossen, und eine Rolle aus der Gruppensuche bedeutet dort nichts. In einer Gruppe zählt, wer in der Gruppensuche die Tank-Rolle gewählt hat. Ein Tank ohne beides stirbt ungemeldet."
L["TANK_DEATHS_ALERT_ENABLE"] = "Tank-Tode melden"
L["TANK_DEATHS_ALERT_MINE"] = "Mein Tod"
L["TANK_DEATHS_ALERT_MINE_DESC"] = "Dein eigener Tod, während du tankst."
L["TANK_DEATHS_ALERT_OTHERS"] = "Tank-Tode anderer"
L["TANK_DEATHS_ALERT_OTHERS_DESC"] = "Der Tod von jemand anderem in deiner Gruppe, der gerade tankt."

L["TANK_DEATHS_CLASS_HEADER"] = "Tode nach Klasse"
L["TANK_DEATHS_CLASS_DESC"] = "Alle übrigen Tode, nach Klasse, für die, die du im Auge behalten willst."
L["TANK_DEATHS_CLASS_ROW_DESC"] = "Meldet es, wenn ein %s in deiner Gruppe stirbt."

--------------------------------------------------------------------------------
-- Peer Pressure
--------------------------------------------------------------------------------

--[[
    The alert is the whose shape with no target, like Fears: the line names a
    classmate and a cooldown.

    TRANSLATORS: the two rows' tooltips each say what they count, because
    neither is "everybody's casts": only the player's own class ever reports,
    and the My row has no pet to include.
]]
L["PEER_PRESSURE_SUMMARY"] =
	"Lass dich benachrichtigen, wenn andere Spieler deiner Klasse ihre Abklingzeiten einsetzen, damit du dem Gruppenzwang nachgeben kannst."
L["PEER_PRESSURE_ENABLE"] = "Gruppenzwang aktivieren"

L["PEER_PRESSURE_ALERT_HEADER"] = "Abklingzeiten"
L["PEER_PRESSURE_ALERT_DESC"] =
	"Eine Abklingzeit, die ein Spieler deiner Klasse in deiner Gruppe zündet: das Zeichen, deine eigene zu zünden. Nur deine eigene Klasse wird gemeldet, und unter Verfolgte Fähigkeiten legst du fest, welche Abklingzeiten zählen."
L["PEER_PRESSURE_ALERT_ENABLE"] = "Abklingzeiten melden"
L["PEER_PRESSURE_ALERT_MINE"] = "Meine Abklingzeiten"
L["PEER_PRESSURE_ALERT_MINE_DESC"] = "Deine eigenen verfolgten Abklingzeiten."
L["PEER_PRESSURE_ALERT_OTHERS"] = "Abklingzeiten anderer"
L["PEER_PRESSURE_ALERT_OTHERS_DESC"] =
	"Eine verfolgte Abklingzeit, die jemand anderes deiner Klasse in deiner Gruppe einsetzt."

L["PEER_PRESSURE_ABILITIES_DESC"] =
	"Entferne den Haken bei einer Abklingzeit, um sie nicht mehr zu verfolgen. Gemeldet werden immer nur die Abklingzeiten deiner eigenen Klasse."

--------------------------------------------------------------------------------
-- Bad Mages
--------------------------------------------------------------------------------

L["BAD_MAGES_SUMMARY"] = "Magier, die etwas tun, das einen Pull außer Reichweite des Tanks festsetzt."
L["BAD_MAGES_ENABLE"] = "Überwachung böser Magier aktivieren"

L["BAD_MAGES_ALERT_HEADER"] = "Frostnovas"
L["BAD_MAGES_ALERT_DESC"] =
	"Meldet eine Frostnova, die einen Pull dort festfriert, wo er steht, außer Reichweite des Tanks."
L["BAD_MAGES_ALERT_ENABLE"] = "Frostnovas melden"
L["BAD_MAGES_ALERT_MINE"] = "Meine Frostnovas"
L["BAD_MAGES_ALERT_OTHERS"] = "Frostnovas anderer"
L["BAD_MAGES_WHISPER_ENABLE"] = "Den Magier anflüstern"
L["BAD_MAGES_WHISPER_ENABLE_DESC"] =
	"Schickt dem Magier eine Nachricht mit der Bitte, Frostnova für Notfälle aufzuheben. Es wird nur eine geschickt, auch wenn mehrere Leute in deiner Gruppe Control Freak nutzen."
L["BAD_MAGES_COOLDOWN_DESC"] =
	"Wie lange ein Magier verschont bleibt, nachdem er eine Nova-Meldung ausgelöst hat. Das gilt für die Anzeige, den Ton, die Ansage und das Flüstern, damit ein Magier, der bei jedem Pull eine Nova wirkt, nicht dein Fenster füllt."

--------------------------------------------------------------------------------
-- Bad Parry Monkeys
--------------------------------------------------------------------------------

L["BAD_PARRY_MONKEYS_SUMMARY"] =
	"Spieler, die nicht tanken, vor einem Boss stehen und pariert werden. Jedes Parieren beschleunigt den nächsten Schlag des Bosses gegen den Tank."
L["BAD_PARRY_MONKEYS_ENABLE"] = "Überwachung böser Parieraffen aktivieren"

L["BAD_PARRY_MONKEYS_ALERT_HEADER"] = "Parierte Angriffe"
L["BAD_PARRY_MONKEYS_ALERT_DESC"] =
	"Wer von einem Gegner pariert wird, den er nicht tankt, steht vor ihm. Jedes Parieren beschleunigt den nächsten Schlag dieses Gegners gegen den, der ihn hält."
L["BAD_PARRY_MONKEYS_ALERT_ENABLE"] = "Parierte Angriffe melden gegen"
L["BAD_PARRY_MONKEYS_ALERT_MINE"] = "Meine parierten Angriffe"
L["BAD_PARRY_MONKEYS_ALERT_MINE_DESC"] = "Ein Gegner, der deine Angriffe pariert."
L["BAD_PARRY_MONKEYS_ALERT_OTHERS"] = "Parierte Angriffe anderer"
L["BAD_PARRY_MONKEYS_ALERT_OTHERS_DESC"] = "Ein Gegner, der die Angriffe von jemand anderem in deiner Gruppe pariert."
L["BAD_PARRY_MONKEYS_IGNORE_TANKS"] = "Tanks ignorieren"
L["BAD_PARRY_MONKEYS_IGNORE_TANKS_DESC"] =
	"Bleibt still, wenn der Spieler, dessen Angriff pariert wurde, ein Tank ist: im Schlachtzug als Haupttank eingeteilt oder in einer Gruppe mit in der Gruppensuche gewählter Tank-Rolle. Ein Offtank steht für einen Spottwechsel vor dem Boss, und das ist kein Fehler, für den man jemanden anflüstern sollte. Deine eigenen parierten Angriffe werden weiterhin gemeldet."
L["BAD_PARRY_MONKEYS_IGNORE_PETS"] = "Begleiter ignorieren"
L["BAD_PARRY_MONKEYS_IGNORE_PETS_DESC"] =
	"Bleibt still, wenn ein Begleiter pariert wurde, auch dein eigener. Ein Begleiter steht dort, wo sein Besitzer ihn hingeschickt hat, und eine Zeile mit dem Namen des Begleiters gibt niemandem in der Gruppe etwas zu tun. Begleiter werden so oder so nie angeflüstert."
L["BAD_PARRY_MONKEYS_WHISPER"] = "Den Übeltäter anflüstern"
L["BAD_PARRY_MONKEYS_WHISPER_DESC"] =
	"Schickt dem Übeltäter eine Nachricht mit der Bitte, sich hinter den Gegner zu stellen. Es wird nur eine geschickt, auch wenn mehrere Leute in deiner Gruppe Control Freak nutzen."
L["BAD_PARRY_MONKEYS_COOLDOWN_DESC"] =
	"Wie lange ein Übeltäter verschont bleibt, nachdem er eine Parierwarnung ausgelöst hat. Das gilt für die Anzeige, den Ton, die Ansage und das Flüstern, denn wer sich noch nicht bewegt hat, muss es nicht bei jedem Schlag gesagt bekommen."

--[[
    Parry Monkey, the section under Parries: the player owning up to their own
    parries, with a running count, every so often. TRANSLATORS: the message is
    the player's own words, so its default is a line a player would say about
    themselves.
]]
L["BAD_PARRY_MONKEYS_MONKEY_HEADER"] = "Parieraffe"
L["BAD_PARRY_MONKEYS_MONKEY_DESC"] =
	"Gib es zu, wenn ein Schlachtzugsboss, den du nicht tankst, dich pariert, mit der Zahl aller Paraden, seit du der Schlachtzugsgruppe beigetreten bist. Jedes Parieren zählt, und die Abklingzeit darunter legt fest, wie oft du es sagst."
L["BAD_PARRY_MONKEYS_MONKEY_ENABLE"] = "Parieraffe melden"
L["BAD_PARRY_MONKEYS_MONKEY_MINE"] = "Meine Geständnisse"
L["BAD_PARRY_MONKEYS_MONKEY_MINE_DESC"] = "Deine eigenen parierten Angriffe, in deinen eigenen Worten."
L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE"] = "Nachricht"
L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE_DESC"] =
	"Was in deinem Geständnis steht. Die Zahl folgt dahinter und beginnt wieder bei null, sobald du einer Schlachtzugsgruppe beitrittst."
L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE_DEFAULT"] = "Ich bin ein ungezogener Parieraffe!"
L["BAD_PARRY_MONKEYS_MONKEY_COOLDOWN"] = "Abklingzeit"
L["BAD_PARRY_MONKEYS_MONKEY_COOLDOWN_DESC"] =
	"Wie lange du nach einem Geständnis still bleibst. Paraden dazwischen zählen trotzdem, also trägt das nächste die ganze Summe."

--------------------------------------------------------------------------------
-- Bad Pets
--------------------------------------------------------------------------------

L["BAD_PETS_SUMMARY"] =
	"Begleiter von Jägern und Hexenmeistern, deren Bedrohungsfähigkeiten noch auf automatischem Wirken stehen."
L["BAD_PETS_ENABLE"] = "Überwachung böser Begleiter aktivieren"

L["BAD_PETS_ALERT_HEADER"] = "Begleiter-Spott"
L["BAD_PETS_ALERT_DESC"] =
	"Ein Begleiter, der dem Tank mit eingeschaltetem automatischem Wirken den Gegner wegzieht, meist ohne dass sein Besitzer es merkt."
L["BAD_PETS_ALERT_ENABLE"] = "Begleiter-Spott melden gegen"
L["BAD_PETS_ALERT_MINE"] = "Spott meines Begleiters"
L["BAD_PETS_ALERT_OTHERS"] = "Begleiter-Spott anderer"
-- Check My Pet When I Enter a Dungeon, on the Bad Pets tab and the WoW Forever page.
L["PET_CHECK"] = "Begleiter beim Betreten eines Dungeons prüfen"
L["PET_CHECK_DESCRIPTION"] =
	"Wenn du mit einem Begleiter, dessen Spott automatisch gewirkt wird, einen Dungeon oder Schlachtzug betrittst, erhältst du eine Erinnerung. Niemand sonst sieht sie."
-- Printed to the player alone. TRANSLATORS: %s is the pet's name, then the taunt's spell link.
L["PET_CHECK_LINE"] =
	"Dein Begleiter %s hat %s auf automatischem Wirken. Ein Rechtsklick darauf in deiner Begleiterleiste schaltet es ab."
L["BAD_PETS_WHISPER_ENABLE"] = "Den Besitzer des Begleiters anflüstern"
L["BAD_PETS_WHISPER_ENABLE_DESC"] =
	"Schickt dem Besitzer des Begleiters eine Nachricht, die erklärt, wie man das automatische Wirken abschaltet. Es wird nur eine geschickt, auch wenn mehrere Leute in deiner Gruppe Control Freak nutzen."
L["BAD_PETS_COOLDOWN_DESC"] =
	"Wie lange ein Begleiter verschont bleibt, nachdem er eine Meldung ausgelöst hat. Das gilt für die Anzeige, den Ton, die Ansage und das Flüstern, damit ein Begleiter mit eingeschaltetem automatischem Wirken nicht dein Fenster füllt und sein Besitzer nicht alle paar Sekunden erneut angeflüstert wird."

L["BAD_PETS_ABILITIES_DESC"] = "Entferne den Haken bei einer Begleiterfähigkeit, um sie nicht mehr zu verfolgen."

--------------------------------------------------------------------------------
-- Bad Priests
--------------------------------------------------------------------------------

L["BAD_PRIESTS_SUMMARY"] = "Heiler, die etwas tun, das einem Tank mehr schadet als hilft."
-- Shown only on a client whose data has no Power Word: Shield row, which among the shipped ones is Season of Discovery's.
L["BAD_PRIESTS_DISCOVERY_STATUS"] =
	"In der Saison der Entdeckungen wird nie ein schlechter Schild gemeldet: Die Rune Kraftvolle Seele gibt Tanks ihre Wut zurück, und kein Add-on kann die Runen anderer Spieler sehen."
L["BAD_PRIESTS_ENABLE"] = "Überwachung böser Priester aktivieren"

L["BAD_PRIESTS_HEADER"] = "Schlechte Schilde"
L["BAD_PRIESTS_DESC"] =
	"Meldet ein Machtwort: Schild, das auf einem tankenden Druiden oder Krieger landet. Wut entsteht durch erlittenen Schaden, und Schaden, den ein Schild absorbiert, erzeugt keine, also raubt ein gut gemeinter Schild dem Tank die Wut, mit der er die Bedrohung hält. Ein Schild vor dem Pull, auf einem Tank, der noch nicht im Kampf ist, wird ignoriert."
L["BAD_PRIESTS_ALERT_ENABLE"] = "Schlechte Schilde melden"
L["BAD_PRIESTS_HEALTH_DESC"] =
	'Wie tief die Gesundheit des Tanks fallen muss, bevor ein Schild kein Fehler mehr ist. Ein Schild auf jemandem, der gleich stirbt, ist die richtige Entscheidung, also bleibt die Warnung unterhalb des hier gewählten Werts still. Wähle "Immer", um von jedem Schild zu erfahren.'
L["BAD_PRIESTS_HEALTH_ALWAYS"] = "Immer"
L["BAD_PRIESTS_HEALTH_EXCEPT"] = "Außer unter %d%% Gesundheit"
-- The one row: the report is about somebody else's cast, so it is not "My" anything.
L["BAD_PRIESTS_REPORT"] = "Warnungen bei schlechten Schilden"
L["BAD_PRIESTS_REPORT_DESC"] =
	"Jemand belegt einen Tank, der auf Wut angewiesen ist, mit einem Schild. Getrennte Zeilen für eigene und fremde Zauber gibt es hier nicht: Der Zauber gehört dem Heiler, das Problem dem Tank."
L["BAD_PRIESTS_SELF_ONLY"] = "Wenn du als Druide oder Krieger tankst"
L["BAD_PRIESTS_SELF_ONLY_DESC"] =
	"Warnt nur vor Schilden, die auf dir landen, und nur, während du als Druide oder Krieger tankst. Schalte das aus, um von einem Schild auf jedem in deiner Gruppe zu erfahren, der als eine dieser Klassen tankt."
L["BAD_PRIESTS_WHISPER"] = "Den Zaubernden anflüstern"
L["BAD_PRIESTS_WHISPER_DESC"] =
	"Schickt dem, der den Schild gewirkt hat, eine Nachricht, die erklärt, warum er schadet. Es wird nur eine geschickt, auch wenn mehrere Leute in deiner Gruppe Control Freak nutzen."
L["BAD_PRIESTS_COOLDOWN_DESC"] =
	"Wie lange ein Zaubernder verschont bleibt, nachdem er eine Schildwarnung ausgelöst hat. Das gilt für die Anzeige, den Ton, die Ansage und das Flüstern, denn ein Heiler, der Schilde wirkt, sobald die Abklingzeit um ist, darf dein Fenster nicht füllen."

--------------------------------------------------------------------------------
-- Tanking Tools
--------------------------------------------------------------------------------

--[[
    The tab's summary says it ships off and where its two tools live, since
    each tool is a page of its own and the tab page holds only the switch.

    The mini-map menu carries its own shorter one, under the Tanking Tools
    title, to say what its Toggle turns on. TRANSLATORS: it lists the two
    section headers below in your own words for them; keep it to two lines in
    the menu.
]]
L["TANKING_TOOLS_SUMMARY"] =
	"Noch in der Beta, daher ab Werk ausgeschaltet. Verpatzte Eröffnungen und Rüstungsschwächungen haben unter Tank-Werkzeuge jeweils eine eigene Seite."
L["TANKING_TOOLS_ENABLE"] = "Tank-Werkzeuge aktivieren"
L["TANKING_TOOLS_MINIMAP_SUMMARY"] = "Verpatzte Eröffnungen und Rüstungsschwächungen."

L["TANKING_TOOLS_COLD_OPENER_HEADER"] = "Verpatzte Eröffnungen"
L["TANKING_TOOLS_COLD_OPENER_DESC"] =
	"Meldet deine eigenen Eröffnungsangriffe, die nicht getroffen haben: ein Verfehlen, Ausweichen, Parieren, Blocken, Widerstehen oder eine Immunität in den ersten Sekunden eines Kampfes. Bedrohung, die nie entstanden ist, genau in dem Moment, in dem sie am meisten zählt."
L["TANKING_TOOLS_COLD_OPENER_ENABLE"] = "Verpatzte Eröffnungen melden gegen"
L["TANKING_TOOLS_COLD_OPENER_MINE"] = "Meine verpatzten Eröffnungen"
L["TANKING_TOOLS_COLD_OPENER_MINE_DESC"] = "Deine eigenen Eröffnungsfähigkeiten, die nicht getroffen haben."
-- The caption before the window dropdown: "Within [10 Seconds of the Pull]".
L["TANKING_TOOLS_COLD_OPENER_WITHIN"] = "In den ersten"
L["TANKING_TOOLS_COLD_OPENER_WINDOW"] = "%d Sekunden des Kampfes"
L["TANKING_TOOLS_COLD_OPENER_WINDOW_DESC"] =
	"Wie lange nach Kampfbeginn eine abgewehrte Fähigkeit noch zählt. Die Uhr startet, sobald Control Freak diesen Gegner zum ersten Mal sieht, und nur Fähigkeiten zählen: Ein automatischer Angriff geht zu oft daneben, um eine Meldung wert zu sein."

L["TANKING_TOOLS_ARMOR_HEADER"] = "Rüstungsschwächungen"
L["TANKING_TOOLS_ARMOR_DESC"] =
	"Meldet, wie lange die Gruppe gebraucht hat, um die Rüstung eines Ziels abzubauen: fünf Stapel Rüstung zerreißen oder Rüstung schwächen von einem Schurken. Hakst du unten eine Schwächung zum Einbeziehen an, wartet die Meldung auch auf sie, aber nur, wenn jemand in der Gruppe sie tatsächlich wirken kann."
L["TANKING_TOOLS_ARMOR_ENABLE"] = "Rüstungsschwächungen melden gegen"
-- The one row: the report is the group's, so it is not "My" anything.
L["TANKING_TOOLS_ARMOR_REPORT"] = "Berichte zu Rüstungsschwächungen"
L["TANKING_TOOLS_ARMOR_REPORT_DESC"] =
	"Die Gruppe baut die Rüstung eines Ziels ab. Getrennte Zeilen für eigene und fremde Zauber gibt es hier nicht: Es ist die Arbeit der Gruppe, über die dir berichtet wird."
L["TANKING_TOOLS_ARMOR_FAERIE_FIRE"] = "Feenfeuer einbeziehen"
L["TANKING_TOOLS_ARMOR_FAERIE_FIRE_DESC"] =
	"Wartet vor dem Bericht auf Feenfeuer, egal in welcher Form der Druide es wirkt. Wird ignoriert, wenn kein Druide in der Gruppe ist."
L["TANKING_TOOLS_ARMOR_RECKLESSNESS"] = "Fluch der Tollkühnheit einbeziehen"
L["TANKING_TOOLS_ARMOR_RECKLESSNESS_DESC"] =
	"Wartet vor dem Bericht auf Fluch der Tollkühnheit. Wird ignoriert, wenn kein Hexenmeister in der Gruppe ist."

--------------------------------------------------------------------------------
-- Whisper Messages
--------------------------------------------------------------------------------

--[[
    The composer under each whisper switch: the language whispers and
    announced lines go out in, the box, the tokens line, the Too Long line and
    the test button. The whispers' own default texts, and a copy of every
    announced line, live in Data/Message-Languages.lua, one per language, since
    a player may send in a language other than their game's.

    TRANSLATORS: each MESSAGE_TOKEN_ string says what one {word} becomes. The
    tokens line prints it right after the token ("{spell} the nova"), so keep
    it a short noun phrase.
]]
L["MESSAGE_LANGUAGE"] = "Nachrichten senden auf"
L["MESSAGE_LANGUAGE_DESCRIPTION"] =
	"Die Sprache, die andere Spieler lesen: jede Flüsternachricht, die Control Freak sendet, und jede Zeile, die es deiner Gruppe oder deinem Schlachtzug meldet. Dein eigenes Chatfenster bleibt in der Sprache deines Spiels, und Zaubernamen in Links kommen aus deinem Spiel, darum bleiben sie, wie sie sind."
L["MESSAGE_CAPTION"] = "Flüstern"
L["MESSAGE_CAPTION_DESCRIPTION"] = "Was die Flüsternachricht sagt. Leer lassen, um nichts zu senden."
L["MESSAGE_SIGN_DESCRIPTION"] =
	"Wird an jede Nachricht von Control Freak angehängt, damit der Empfänger weiß, woher sie kommt. Es gehört nicht zum Textfeld und lässt sich daher nicht löschen."
L["MESSAGE_RESET_DESCRIPTION"] = "Den Standardtext dieser Sprache wiederherstellen."
L["MESSAGE_TOKENS"] = "Platzhalter:"
L["MESSAGE_TOKEN_NOVA_NAME"] = "der Name des Magiers"
L["MESSAGE_TOKEN_NOVA_SPELL"] = "die Nova"
L["MESSAGE_TOKEN_PARRY_NAME"] = "der Name des Übeltäters"
L["MESSAGE_TOKEN_PARRY_TARGET"] = "der Gegner, vor dem er steht"
L["MESSAGE_TOKEN_PET_NAME"] = "der Name des Besitzers"
L["MESSAGE_TOKEN_PET_PET"] = "der Name des Begleiters"
L["MESSAGE_TOKEN_PET_SPELL"] = "die Fähigkeit"
L["MESSAGE_TOKEN_PET_TARGET"] = "der getroffene Gegner oder alles um ihn herum"
L["MESSAGE_TOKEN_SHIELD_NAME"] = "der Name des Zaubernden"
L["MESSAGE_TOKEN_SHIELD_SPELL"] = "der Schild"
L["MESSAGE_TOKEN_SHIELD_TANK"] = "der Tank, auf dem er landete"
L["MESSAGE_TOO_LONG"] = "Zu lang zum Senden: Stattdessen geht der Standardtext raus, und dein Text bleibt erhalten."
L["MESSAGE_SEND_TEST"] = "Test an mich senden"
L["MESSAGE_SEND_TEST_DESCRIPTION"] =
	"Diese Nachricht an dich selbst flüstern, damit du sie so siehst wie der andere Spieler."

--------------------------------------------------------------------------------
-- Message Formats
--------------------------------------------------------------------------------

-- The lines other players read are copied, with the words they carry, into Data/Message-Languages.lua's sent tables, in every language: a change here goes there too.

--[[
    UNKNOWN_SOURCE opens a sentence ("Someone used..."). UNKNOWN_CASTER finishes
    one, after "from" in the INCAPACITATED lines below, whenever the game never
    named the mob that cast it.

    TRANSLATORS: word each for its own place in the sentence, including any case
    your "from" needs.
]]
L["UNKNOWN_SOURCE"] = "Jemand"
L["UNKNOWN_CASTER"] = "einem unbekannten Zaubernden"
L["UNKNOWN_TARGET"] = "ein unbekanntes Ziel"
L["UNKNOWN_SPELL"] = "einen unbekannten Zauber"

L["TAUNT_SUCCESS"] = "Spott! %s hat %s auf %s eingesetzt."
L["TAUNT_AOE"] = "Flächenspott! %s hat %s eingesetzt."
L["TAUNT_MISSED"] = "Spott fehlgeschlagen! %s hat %s auf %s eingesetzt: verfehlt."
L["TAUNT_RESISTED"] = "Spott fehlgeschlagen! %s hat %s auf %s eingesetzt: widerstanden."
--[[
    The one failure format that leads with the MOB rather than the taunter,
    because the immunity is the news and the other three formats have no news
    beyond "it did not land".

    TRANSLATORS: %s is, in order: mob, taunter, taunt. This is the ONLY taunt
    format whose first %s is not the player who cast it.
]]
L["TAUNT_IMMUNE"] = "Spott fehlgeschlagen! %s ist immun: %s hat %s eingesetzt."
L["TAUNT_FAILED"] = "Spott fehlgeschlagen! %s hat %s auf %s eingesetzt: wirkungslos."
L["INTERRUPT"] = "Unterbrechung! %s hat mit %s auf %s %s unterbrochen."
--[[
    WoW Forever's lines. The game hides which spell an interrupt stopped, so
    "a cast" stands where INTERRUPT names it. The _NO_TARGET pair is for a mob
    whose name the game hid; those print to the player alone.

    TRANSLATORS: %s is, in order: player, spell, [mob].
]]
L["FOREVER_TAUNT_NO_TARGET"] = "Spott! %s hat %s eingesetzt."
L["FOREVER_INTERRUPT"] = "Unterbrechung! %s hat mit %s auf %s einen Zauber unterbrochen."
L["FOREVER_INTERRUPT_NO_TARGET"] = "Unterbrechung! %s hat mit %s einen Zauber unterbrochen."

L["FEAR_SUCCESS"] = "Furcht! %s hat %s auf %s eingesetzt."
L["FEAR_AOE"] = "Flächenfurcht! %s hat %s eingesetzt."

--[[
    Four formats for one line, because two clauses of it are optional and an
    empty pair of brackets reads worse than no brackets: the length, only when
    the effect has one (a Mind Control runs until somebody breaks it), and the
    (dispel type), only when the debuff has one a player could remove.

    TRANSLATORS: %s is, in order: role, [length,] player, spell, [dispel type,]
    caster. The role is INCAPACITATED_ROLE_TANK or _HEALER below, whichever seat
    the player is actually in, or the client's own class name for a player in
    neither seat. The length is a whole phrase from
    INCAPACITATED_SECOND / INCAPACITATED_SECONDS below, in whole seconds rounded
    up, and the two INDEFINITE formats have none. The two PLAIN formats have no
    dispel type.

    It names the player even though chat shows who sent it: several people in a
    raid may run Control Freak, and a bare "Incapacitated!" leaves the group
    working out who to cover for.
]]
L["INCAPACITATED"] = "%s für %s handlungsunfähig! %s erleidet %s (%s) von %s."
L["INCAPACITATED_PLAIN"] = "%s für %s handlungsunfähig! %s erleidet %s von %s."
L["INCAPACITATED_INDEFINITE"] = "%s handlungsunfähig! %s erleidet %s (%s) von %s."
L["INCAPACITATED_PLAIN_INDEFINITE"] = "%s handlungsunfähig! %s erleidet %s von %s."

--[[
    The seat the line opens on, as its own phrase rather than a format per role,
    which would be eight copies of the four above.

    TRANSLATORS: this is our own word for the person in that seat, not the
    client's group finder role label, which names a role rather than a person.
    It opens a sentence as its subject. "Afflicted by" in the formats above is
    deliberately the phrasing Blizzard's combat log uses for a debuff landing
    (AURAADDEDOTHERHARMFUL), so a player reads the same words here as in the
    log they already watch -- use your client's wording for both if it has one.
]]
L["INCAPACITATED_ROLE_TANK"] = "Tank"
L["INCAPACITATED_ROLE_HEALER"] = "Heiler"

--[[
    The length, as its own phrase rather than a bare number with "seconds" in the
    format, so the singular does not need two more formats beside the four
    above. Always a whole number: the handler rounds UP, because a fear reported
    as 5.9 promises a taunt back sooner than it is coming.

    TRANSLATORS: the handler reads exactly these two, the first for 1 and the
    second for every other count, so a language with more number forms words
    the second to read for any count. An abbreviated unit does.
]]
L["INCAPACITATED_SECOND"] = "%d Sekunde"
L["INCAPACITATED_SECONDS"] = "%d Sekunden"

--[[
    The four debuff types a player can take off. They name the class that can
    help -- Magic is a priest or paladin, Curse a mage or druid -- so they are
    the half of the line a tank cannot act on alone.

    TRANSLATORS: use the client's own words for these, the ones on the debuff
    tooltips, not a literal translation of the English.
]]
L["DISPEL_MAGIC"] = "Magie"
L["DISPEL_CURSE"] = "Fluch"
L["DISPEL_DISEASE"] = "Krankheit"
L["DISPEL_POISON"] = "Gift"

--[[
    BOTH lines open on a bang, and the bang names the seat or the class that
    just went down: "Tank Down!" and "Mage Down!" read as one family, with the
    answer to "who died" in the first two words rather than in the middle of a
    sentence. What keeps the class rows quiet is that all nine ship OFF and
    none of them can play a sound, never a meeker wording.

    TRANSLATORS: %s in TANK_DEATHS_TANK_LINE is the dead player's name. In
    _CLASS_LINE it is the CLASS first and the name second. The class comes from
    the client rather than from this file, and it has to read as the subject of
    "Down!" in your language, so word the line around that order.
]]
L["TANK_DEATHS_TANK_LINE"] = "Tank am Boden! %s ist gestorben."
L["TANK_DEATHS_CLASS_LINE"] = "%s am Boden! %s ist gestorben."

--[[
    Kept short on purpose: it renders with a real spell link and two real names
    inside the 255 byte chat limit, and the widest locale runs close to twice the
    English.

    It carries no explanation and the shield whisper (its defaults live in
    Data/Message-Languages.lua) carries all of it. The warning fires mid-pull
    in front of a tank who already knows what a shield does; the whisper goes
    to the healer who does not, and is read after the fact. The tab
    description explains it at length for whoever wants it.
]]
L["SHIELD_WARNING"] = "Schlechter Schild! %s hat %s auf %s gewirkt."

L["BAD_PET"] = "Böser Begleiter! Der Begleiter von %s, %s, hat %s auf %s eingesetzt."
L["BAD_PET_AOE"] = "Böser Begleiter! Der Begleiter von %s, %s, hat %s eingesetzt."
L["BAD_PET_UNKNOWN_OWNER"] = "Böser Begleiter! %s hat %s auf %s eingesetzt."
L["BAD_PET_UNKNOWN_OWNER_AOE"] = "Böser Begleiter! %s hat %s eingesetzt."

L["COLD_OPENER_MISS"] = "Vorsicht! %s hat %s auf %s eingesetzt: verfehlt."
L["COLD_OPENER_DODGE"] = "Vorsicht! %s hat %s auf %s eingesetzt: ausgewichen."
L["COLD_OPENER_PARRY"] = "Vorsicht! %s hat %s auf %s eingesetzt: pariert."
L["COLD_OPENER_BLOCK"] = "Vorsicht! %s hat %s auf %s eingesetzt: geblockt."
L["COLD_OPENER_IMMUNE"] = "Vorsicht! %s hat %s auf %s eingesetzt: ignoriert."
L["COLD_OPENER_RESIST"] = "Vorsicht! %s hat %s auf %s eingesetzt: widerstanden."

L["ARMOR_REPORT"] = "Rüstung abgebaut! %s war nach %s Sekunden verwundbar."

L["PARRY_WARNING"] = "Parierhast! %s steht vor %s."
-- Parry Monkey's line. TRANSLATORS: %s is the player's own message, %d the count since joining the raid group.
L["PARRY_CONFESSION"] = "%s (x%d)"

L["NOVA"] = "Nova! %s hat %s auf %s eingesetzt."
L["NOVA_AOE"] = "Flächennova! %s hat %s eingesetzt."

--[[
    Opens on a bang naming the news, like every other alert line.

    TRANSLATORS: %s in PEER_PRESSURE_TARGET is, in order: caster, spell, and
    the friendly player it was cast on. The target is a player, never a mob.
]]
L["PEER_PRESSURE"] = "Gruppenzwang! %s hat %s eingesetzt."
L["PEER_PRESSURE_TARGET"] = "Gruppenzwang! %s hat %s auf %s eingesetzt."

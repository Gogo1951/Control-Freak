local L = LibStub("AceLocale-3.0"):NewLocale("ControlFreak", "itIT")
if not L then
	return
end

--------------------------------------------------------------------------------
-- Identity
--------------------------------------------------------------------------------

L["ADDON_TITLE"] = "Control Freak"
L["ADDON_SHORT_NAME"] = "Control Freak"
L["OPTIONS_DESCRIPTION"] =
	"Annunciatore di combattimento per provocazioni, interruzioni, paure, morti del difensore, famigli cattivi, parate, penalità all'armatura e altri eventi critici dello scontro. Tieni traccia di chi ha provocato, di cosa è fallito, di chi ha interrotto un lancio e di cosa è successo, con avvisi personalizzabili."

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"Versione %s. Le impostazioni (compresa l'opzione per disattivare questo messaggio) si trovano in Opzioni > Add-on > Control Freak. Ti piace questo add-on? Parlane a un amico, aggiungilo ai preferiti su CurseForge o dagli una stella su GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "Per precauzione, il pannello delle opzioni non si può aprire durante il combattimento."

--------------------------------------------------------------------------------
-- General Panel
--------------------------------------------------------------------------------

L["ENABLE_WELCOME_MESSAGE"] = "Attiva il messaggio di benvenuto"
L["ENABLE_WELCOME_MESSAGE_DESC"] = "Mostra il saluto di Control Freak quando accedi."
L["ENABLE_MINIMAP_BUTTON"] = "Attiva il pulsante sulla minimappa"
L["ENABLE_MINIMAP_BUTTON_DESC"] = "Mostra il pulsante di Control Freak sulla tua minimappa."

L["OPTIONS_MASTER_SWITCH_HEADER"] = "Interruttore generale"
L["OPTIONS_FEATURES_HEADER"] = "Funzionalità"
-- Each group's name, its switch's caption (on the root panel's Features and its own page), and that switch's tooltip, whose %s is the group's own name, then each group's page summary. The group page's other switches read each tab's own name (TAB_*).
L["OPTIONS_MONITORING_LABEL"] = "Monitoraggio"
L["OPTIONS_NAUGHTY_LIST_LABEL"] = "Lista dei cattivi"
L["OPTIONS_ENABLE_MONITORING"] = "Attiva il monitoraggio"
L["OPTIONS_ENABLE_NAUGHTY_LIST"] = "Attiva la lista dei cattivi"
L["OPTIONS_GROUP_ENABLE_DESC"] =
	"Disattiva in un colpo tutto quello che sta sotto %s, o lo riattiva. Ogni funzione conserva il proprio interruttore, quindi riattivando questo ritrovi esattamente quello che avevi."
L["OPTIONS_MONITORING_SUMMARY"] =
	'Quello che è successo in combattimento: provocazioni, interruzioni, paure, la perdita del controllo del tuo personaggio, morti del difensore e i tempi di recupero di un compagno di classe. Disattivando "Monitoraggio" le zittisci tutte e sei in un colpo, e ognuna conserva il proprio interruttore.'
L["OPTIONS_NAUGHTY_LIST_SUMMARY"] =
	'Qualcuno nel gruppo che complica il lavoro del difensore: l\'Esplosione Gelida di un mago, qualcuno che non fa da difensore e si fa parare da un boss, un famiglio con la provocazione attiva, lo scudo di un sacerdote su un difensore che usa la rabbia. Disattivando "Lista dei cattivi" le zittisci tutte e quattro in un colpo, e ognuna conserva il proprio interruttore.'

L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/freak"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Apre il pannello delle opzioni di questo add-on."

--[[
    The add-on's own switch. KILL_SWITCH names it in the status line a silenced
    page opens on, naming its REACH rather than the act of throwing it.
    KILL_SWITCH_ENABLE captions it under the General panel's Master Switch
    header, and KILL_SWITCH_ENABLE_DESC is that switch's tooltip.
]]
L["KILL_SWITCH"] = "Tutti gli avvisi"
L["KILL_SWITCH_ENABLE"] = "Attiva Control Freak"
L["KILL_SWITCH_ENABLE_DESC"] = "Attiva o disattiva tutti gli avvisi di Control Freak."

--------------------------------------------------------------------------------
-- Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Aiuta Control Freak a salire di livello"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Questo add-on è stato creato da giocatori che amano questo gioco e vogliono renderlo il più divertente possibile per tutti. Non chiederemo mai donazioni. La vera soddisfazione è sapere che il nostro lavoro rende il gioco un po' migliore per te. Se è così, ci farebbe piacere saperlo!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Ecco alcuni modi in cui puoi aiutarci a raggiungere più giocatori."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Condividi un commento: hai trovato un bug o hai un'idea? Faccelo sapere su Discord. I tuoi commenti ci aiutano a migliorare l'add-on, e le pull request sono sempre benvenute."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Parlane a un amico: conosci qualcuno a cui potrebbe piacere questo add-on? Parlagliene. Il passaparola aiuta più giocatori a scoprire ottimi add-on."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	'• Preferito su CurseForge: apri il link di CurseForge qui sotto, accedi e clicca sulla stella sotto il pulsante "Download". I preferiti aiutano più giocatori a scoprire l\'add-on.'
L["OPTIONS_LEVEL_UP_GITHUB"] =
	'• Stella su GitHub: apri il link di GitHub qui sotto, accedi e clicca su "Star" in alto a destra. Le stelle aiutano il progetto ad accedere a più strumenti gratuiti per sviluppatori.'
L["OPTIONS_LEVEL_UP_THANKS"] = "Grazie per aver scelto Control Freak!"

L["OPTIONS_FEEDBACK"] = "Commenti e supporto"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Link per commenti e supporto"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Per copiare un link, clicca nel suo riquadro, poi premi Ctrl+A e Ctrl+C."
L["OPTIONS_VERSION"] = "Versione %s"

--------------------------------------------------------------------------------
-- Mini-map Button
--------------------------------------------------------------------------------

-- The menu kit's words (Features/Menu-Kit.lua), under the same keys in every add-on that draws one.
L["MENU_ON"] = "Attivo"
L["MENU_OFF"] = "Disattivo"
L["MENU_TOGGLE"] = "Attiva/Disattiva"
L["MENU_MORE"] = "Altri %d"
L["MENU_MORE_FEATURES"] = "Altre Funzionalità"
L["MENU_FEATURE_COUNT_ON"] = "%d attive"
L["MENU_FEATURE_COUNT_OFF"] = "%d disattivate"
L["MENU_OPTIONS"] = "Opzioni di Control Freak"
--[[
    Each block's summary names everything its switch reaches, to show a player
    what there is to turn on. TRANSLATORS: keep each to two lines in the
    menu. TANKING_TOOLS_MINIMAP_SUMMARY, the third, sits with its tab below.
]]
L["MONITORING_MINIMAP_SUMMARY"] =
	"Provocazioni, interruzioni, paure, perdita di controllo, morti del difensore e pressione sociale."
L["NAUGHTY_LIST_MINIMAP_SUMMARY"] =
	"Esplosioni gelide, scimmie da parata, famigli con la provocazione attiva e scudi sui difensori che usano la rabbia."
-- The gray note under All Alerts in the menu while it's off, in place of the blocks it silences.
L["MINIMAP_ALL_ALERTS_OFF"] = '"Tutti gli avvisi" è disattivato, quindi non scatta niente.'

--------------------------------------------------------------------------------
-- Feature Tabs
--------------------------------------------------------------------------------

-- In tab order.
L["TAB_TAUNTS"] = "Provocazioni"
L["TAB_INTERRUPTS"] = "Interruzioni"
L["TAB_FEARS"] = "Paure"
L["TAB_INCAPACITATED"] = "Inabilitato"
L["TAB_TANK_DEATHS"] = "Morti del difensore"
L["TAB_PEER_PRESSURE"] = "Pressione sociale"
L["TAB_BAD_MAGES"] = "Maghi cattivi"
L["TAB_BAD_PARRY_MONKEYS"] = "Scimmie da parata cattive"
L["TAB_BAD_PETS"] = "Famigli cattivi"
L["TAB_BAD_PRIESTS"] = "Sacerdoti cattivi"
L["TAB_TANKING_TOOLS"] = "Strumenti di difesa"

--------------------------------------------------------------------------------
-- Feature Scope
--------------------------------------------------------------------------------

L["SCOPE_ENABLE_DESC"] = "Attiva o disattiva questa funzione."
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
L["SCOPE_ROLE_TANK"] = "Come difensore"
L["SCOPE_ROLE_HEALER"] = "Come guaritore"
L["SCOPE_ROLE_TANK_HEALER"] = "Come difensore o guaritore"
L["SCOPE_ROLE_ALWAYS"] = "Sempre"
L["SCOPE_ROLE_DESC"] =
	"Il ruolo che devi ricoprire perché questa funzione dica qualcosa. Conti come difensore se in un'incursione sei incaricato come difensore principale, o se in un gruppo hai selezionato il ruolo di difensore nella Ricerca gruppi. In un'incursione il ruolo di difensore non conta nulla. Conti come guaritore solo se hai selezionato il ruolo di guaritore nella Ricerca gruppi, perché per chi cura non esiste un incarico d'incursione. \"Sempre\" mette da parte la domanda e scatta qualunque ruolo tu abbia."
L["SCOPE_GROUP_HAS_TANK"] = "Quando il gruppo ha un difensore"
L["SCOPE_GROUP_HAS_TANK_DESC"] =
	"Scatta solo mentre qualcuno del tuo gruppo fa da difensore ed è ancora vivo. In un'incursione questo significa un difensore principale incaricato, quindi per Control Freak un'incursione senza nessuno incaricato non ha difensori. Un difensore a terra conta come nessun difensore, perché è proprio allora che chiunque altro tenga la minaccia sta dando una mano."
L["SCOPE_INSTANCE_ONLY"] = "Quando sei in un'istanza"
L["SCOPE_INSTANCE_ONLY_DESC"] = "Scatta solo nelle spedizioni e nelle incursioni."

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
L["STATUS_OFF"] = "disattivato"
L["STATUS_ALL_ALERTS_OFF"] =
	"%s: %s, quindi su questa pagina non scatta nulla. L'interruttore, %s, si trova nella pagina %s."
L["STATUS_FEATURE_OFF"] = "%s: %s, quindi su questa pagina non scatta nulla. L'interruttore si trova nella pagina %s."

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
L["ALERT_SECTION_ENABLE_DESC"] = "Attiva o disattiva questo avviso."
L["ALERT_SOUND"] = "Riproduci un suono"
L["ALERT_SOUND_DESC"] = "Riproduce un suono quando questo avviso scatta."
L["ALERT_SOUND_FILE_DESC"] = "Scegli il suono che questo avviso riproduce. Quando ne scegli uno, lo senti subito."
-- The button under every alert's Example: prints that line to the player alone and plays its sound.
L["TRY_IT"] = "Prova"
L["TRY_IT_DESCRIPTION"] =
	"Scrive la riga di questo avviso nella tua finestra e ne riproduce il suono, come appare in combattimento. Nessun altro la vede."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Riproduce subito questo suono, che il suono sia attivo o no."
-- The button on a Reset row, under a text box the player can edit.
L["OPTIONS_RESET"] = "Reimposta"
L["SOUND_NONE"] = "Nessuno"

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
L["ALERT_MINE_DESC"] = "I tuoi lanci, compresi quelli del tuo famiglio."
L["ALERT_OTHERS_DESC"] = "I lanci di tutti gli altri nel tuo gruppo."
-- The two column headers over a section's rows, then the Announce dropdown's three choices.
L["ALERT_PRINT_HEADER"] = "Mostra (solo io)"
L["ALERT_ANNOUNCE_HEADER"] = "Annuncia"
L["ALERT_ANNOUNCE_NEVER"] = "Mai"
L["ALERT_ANNOUNCE_PARTY"] = "In un gruppo"
L["ALERT_ANNOUNCE_GROUP"] = "In gruppo o incursione"
L["ALERT_PRINT_DESC"] =
	'Se è spuntata, la riga viene mostrata nella tua finestra ogni volta che non viene annunciata: quando sei da solo, quando "Annuncia" è su "Mai", quando "In un gruppo" incontra un\'incursione, o dentro un campo di battaglia o un\'arena. Una riga annunciata compare già nella tua chat, quindi non viene mai mostrata due volte.'
L["ALERT_ANNOUNCE_DESC"] =
	'Chi altro vede la riga. "In un gruppo" la manda nella chat di gruppo in un gruppo di cinque o meno, e resta in silenzio in un\'incursione. "In gruppo o incursione" la manda nella chat di gruppo o d\'incursione, a seconda di dove sei. Raccontare a tutta l\'incursione quello che fanno gli altri è il modo in cui un add-on si rende antipatico, quindi su quella scelta conviene pensarci. Non viene annunciato niente quando non sei in un gruppo, né nei campi di battaglia e nelle arene.'
L["ALERT_AGAINST_DESC"] =
	'Quali nemici contano: ogni scelta include anche quelle che la seguono. I boss sono i nemici di livello teschio (??). Un boss di spedizione non ha un teschio suo, quindi conta come élite: "Élite del tuo livello+ e boss" è la scelta che lo tiene scartando la marmaglia di livello inferiore che lo circonda. Un\'icona del bersaglio prevale su tutto questo finché la casella "Avvisa sempre sui bersagli contrassegnati" è spuntata.'
L["TARGET_RUNG_ALL"] = "Tutti i nemici"
L["TARGET_RUNG_ELITE"] = "Élite e boss"
L["TARGET_RUNG_ELITE_0"] = "Élite del tuo livello+ e boss"
L["TARGET_RUNG_BOSS"] = "Boss"
L["ALERT_MARKED_ALWAYS"] = "Avvisa sempre sui bersagli contrassegnati"
L["ALERT_MARKED_ALWAYS_DESC"] =
	"Un bersaglio contrassegnato con un'icona (teschio, croce, una qualsiasi delle otto) conta a prescindere da quello che dice il menu a tendina accanto all'interruttore. Le icone sono il modo in cui un gruppo indica i nemici che contano, quindi un bersaglio che qualcuno ha contrassegnato non viene mai scartato per rango o livello sbagliato."

--[[
    The cooldown dropdown's own entries, built by ns.BuildCooldownValues from a
    list of seconds. Whole minutes read as minutes, and zero reads as "No
    Cooldown" rather than "0 Second Cooldown".

    TRANSLATORS: one format serves every count it is given, one minute and five
    alike, so word each to read for any number. An abbreviated unit does.
]]
L["COOLDOWN_NONE"] = "Nessun tempo di recupero"
L["COOLDOWN_SECONDS"] = "%d s di recupero"
L["COOLDOWN_MINUTES"] = "%d min di recupero"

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
L["SAMPLE_EXAMPLE"] = "Esempio"
L["SAMPLE_PLAYER"] = "Gogo"
L["SAMPLE_PET"] = "Fido"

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
L["SAMPLE_BOSS_GEDDON"] = "Barone Geddon"
L["SAMPLE_BOSS_GOLEMAGG"] = "Golemagg il Crematore"
L["SAMPLE_BOSS_SULFURON"] = "Sulfuron l'Araldo"
L["SAMPLE_BOSS_MAJORDOMO"] = "Maggiordomo Executus"
L["SAMPLE_BOSS_RAGNAROS"] = "Ragnaros"
L["SAMPLE_BOSS_RAZORGORE"] = "Alafurion l'Indomabile"
L["SAMPLE_BOSS_VAELASTRASZ"] = "Vaelastrasz il Corrotto"
L["SAMPLE_BOSS_BROODLORD"] = "Fustigor il Signore della Progenie"
L["SAMPLE_BOSS_FIREMAW"] = "Piragon"
L["SAMPLE_BOSS_EBONROC"] = "Ebagon"
L["SAMPLE_BOSS_FLAMEGOR"] = "Ardigon"
L["SAMPLE_BOSS_CHROMAGGUS"] = "Cromaggus"
L["SAMPLE_BOSS_NEFARIAN"] = "Nefarian"

--------------------------------------------------------------------------------
-- Ability Lists
--------------------------------------------------------------------------------

L["TRACKED_HEADER"] = "Abilità tracciate"
L["ABILITIES_ITEMS"] = "Oggetti"
L["ABILITIES_CLASS_PET"] = "%s (famiglio)"

--------------------------------------------------------------------------------
-- Taunts
--------------------------------------------------------------------------------

L["TAUNTS_SUMMARY"] = "Le provocazioni sono abilità che tolgono la minaccia a chiunque la stia tenendo."
L["TAUNTS_ENABLE"] = "Attiva il monitoraggio delle provocazioni"

L["TAUNTS_SUCCESS_HEADER"] = "Provocazioni riuscite"
L["TAUNTS_SUCCESS_DESC"] =
	"Una provocazione andata a segno che ha tolto il nemico a qualcun altro. Una provocazione su un nemico che sta già colpendo chi provoca è un rinnovo della minaccia, non un salvataggio, quindi quelle restano in silenzio."
L["TAUNTS_SUCCESS_ENABLE"] = "Segnala le provocazioni riuscite contro"
L["TAUNTS_SUCCESS_MINE"] = "Le mie provocazioni riuscite"
L["TAUNTS_SUCCESS_OTHERS"] = "Provocazioni riuscite degli altri"

L["TAUNTS_FAILED_HEADER"] = "Provocazioni fallite"
L["TAUNTS_FAILED_DESC"] =
	"Una provocazione che ha mancato il colpo, a cui il nemico ha resistito o che ha colpito qualcosa di immune. Il nemico non ha cambiato padrone, e niente sullo schermo te lo dice."
L["TAUNTS_FAILED_ENABLE"] = "Segnala le provocazioni fallite contro"
L["TAUNTS_FAILED_MINE"] = "Le mie provocazioni fallite"
L["TAUNTS_FAILED_OTHERS"] = "Provocazioni fallite degli altri"

L["TAUNTS_AOE_HEADER"] = "Provocazioni ad area"
L["TAUNTS_AOE_DESC"] =
	"Una provocazione che agguanta in un colpo solo tutto ciò che ha intorno, anziché un solo bersaglio. Ogni lancio viene segnalato, qualunque cosa colpisca, anche quando il gruppo non ha un difensore."
L["TAUNTS_AOE_ENABLE"] = "Segnala le provocazioni ad area"
L["TAUNTS_AOE_MINE"] = "Le mie provocazioni ad area"
L["TAUNTS_AOE_OTHERS"] = "Provocazioni ad area degli altri"

L["TAUNTS_ABILITIES_DESC"] =
	'Togli la spunta a una provocazione per non tracciarla più. Il menu a tendina accanto sceglie tra "Bersaglio singolo" e "Area".'
-- The same intro on a client where no taunt's kind can be picked, so no row carries a dropdown.
L["TAUNTS_ABILITIES_DESC_NO_CHOICE"] = "Togli la spunta a una provocazione per non tracciarla più."
L["TAUNTS_KIND_SINGLE"] = "Bersaglio singolo"
L["TAUNTS_KIND_AOE"] = "Area"
L["TAUNTS_KIND_DESC"] =
	'Questa provocazione attira pochi nemici alla volta, quindi può essere segnalata in entrambi i modi. "Bersaglio singolo" nomina ogni nemico attirato in "Provocazioni riuscite" e segnala i suoi fallimenti in "Provocazioni fallite". "Area" segnala solo il lancio, in "Provocazioni ad area", e tralascia i fallimenti.'

--------------------------------------------------------------------------------
-- Interrupts
--------------------------------------------------------------------------------

L["INTERRUPTS_SUMMARY"] = "Le interruzioni fermano un incantesimo nemico a metà del lancio."
L["INTERRUPTS_ENABLE"] = "Attiva il monitoraggio delle interruzioni"

L["INTERRUPTS_ALERT_HEADER"] = "Interruzioni riuscite"
L["INTERRUPTS_ALERT_DESC"] = "Un lancio fermato a metà. Indica chi l'ha fermato e che cosa ha fermato."
L["INTERRUPTS_ALERT_ENABLE"] = "Segnala le interruzioni riuscite contro"
L["INTERRUPTS_ALERT_MINE"] = "Le mie interruzioni riuscite"
L["INTERRUPTS_ALERT_OTHERS"] = "Interruzioni riuscite degli altri"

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
	"Annunciatore di combattimento per le tue provocazioni e interruzioni. WoW Forever nasconde agli add-on il resto dello scontro, quindi questo è tutto ciò che Control Freak può vedere qui."
L["TAB_FOREVER"] = "WoW Forever"
L["FOREVER_SUMMARY"] =
	"WoW Forever nasconde agli add-on quasi tutto lo scontro, quindi qui Control Freak segnala solo le tue provocazioni e interruzioni. Non può sapere se una provocazione è andata a segno, né vedere i lanci degli altri."
L["FOREVER_FEATURE_OFF"] = "%s è disattivato nella pagina %s."
L["FOREVER_MINE_DESC"] = "I tuoi lanci, senza quelli del tuo famiglio."

L["FOREVER_TAUNTS_DESC"] =
	"La tua provocazione, con il nemico su cui l'hai usata. WoW Forever non dice agli add-on se è andata a segno, quindi viene segnalata ognuna che lanci."
L["FOREVER_TAUNTS_ENABLE"] = "Segnala le provocazioni"
L["FOREVER_TAUNTS_MINE"] = "Le mie provocazioni"
L["FOREVER_TAUNTS_PET"] = "Provocazioni del mio famiglio"
L["FOREVER_TAUNTS_PET_DESC"] =
	"I lanci del tuo famiglio: il Ringhio del famiglio di un cacciatore, la Sofferenza di un'Ombra del Vuoto."
L["FOREVER_AOE_DESC"] =
	"Una provocazione che agguanta in un colpo solo tutto ciò che ha intorno, anziché un solo bersaglio. Ogni lancio viene segnalato."

L["FOREVER_INTERRUPTS_DESC"] =
	"Un lancio che hai fermato a metà. WoW Forever nasconde quale incantesimo fosse, quindi la riga nomina la tua interruzione e il nemico."
L["FOREVER_INTERRUPTS_ENABLE"] = "Segnala le interruzioni riuscite"

L["FOREVER_TAUNTS_MINIMAP_SUMMARY"] = "Le tue provocazioni, quelle del tuo famiglio e le provocazioni ad area."
L["FOREVER_INTERRUPTS_MINIMAP_SUMMARY"] = "Le tue interruzioni."

--------------------------------------------------------------------------------
-- Fears
--------------------------------------------------------------------------------

L["FEARS_SUMMARY"] = "Le paure mettono in fuga i nemici e li sparpagliano per tutta la stanza."
L["FEARS_ENABLE"] = "Attiva il monitoraggio delle paure"

L["FEARS_ALERT_HEADER"] = "Paure riuscite"
L["FEARS_ALERT_DESC"] =
	"Una paura che sparpaglia i nemici fuori dalla portata del difensore. Una paura ad area viene segnalata a ogni lancio, qualunque cosa colpisca. Una paura a bersaglio singolo viene segnalata solo quando va a segno, perché una resistenza o un'immunità non hanno spostato niente."
L["FEARS_ALERT_ENABLE"] = "Segnala le paure riuscite"
L["FEARS_ALERT_MINE"] = "Le mie paure riuscite"
L["FEARS_ALERT_OTHERS"] = "Paure riuscite degli altri"

L["FEARS_ABILITIES_DESC"] = "Togli la spunta a una paura per non tracciarla più."

--------------------------------------------------------------------------------
-- Incapacitated
--------------------------------------------------------------------------------

L["INCAPACITATED_SUMMARY"] =
	"Avvisa il gruppo nel momento in cui perdi il controllo del personaggio, così qualcun altro può coprirti. Un difensore impaurito e un guaritore silenziato sono le due persone che più hanno bisogno di dirlo, e le due meno in grado di farlo in quel momento."
L["INCAPACITATED_ENABLE"] = "Attiva il monitoraggio della perdita di controllo"

L["INCAPACITATED_HEADER"] = "Perdita di controllo"
L["INCAPACITATED_DESC"] =
	"Avvisa il gruppo quando subisci uno stordimento, una paura, un silenzio, o quando qualcos'altro ti mette fuori gioco: cosa ti ha colpito, chi l'ha lanciato, quanto dura e se qualcuno può rimuoverlo."
--[[
    No trailing preposition and nothing beside it: this alert has no target
    ladder, and its "Long" threshold is a row of its own, above the two rows it
    names.
]]
L["INCAPACITATED_ALERT_ENABLE"] = "Segnala quando perdi il controllo"
--[[
    The only pair of rows in the add-on that is not My and Others'. The game
    reports the player's own losses of control and nobody else's, so "whose"
    has one answer; how LONG it lasts is the question with two.

    TRANSLATORS: keep the quotes around Long in the caption. They mark it as the
    word the two rows below are named after rather than as an adjective.
]]
L["INCAPACITATED_LONG_CAPTION"] = 'Minimo per perdita di controllo "lunga"'
L["INCAPACITATED_LONG_CAPTION_DESC"] =
	"Quanto deve durare una perdita di controllo per contare come lunga. Tutto ciò che dura meno è breve. Nessuna delle due viene scartata. Le due righe qui sotto dicono dove va ciascuna, e di serie puntano a posti diversi."
-- The caption's dropdown: the first reads for 1 only, the second for 2 to 10.
L["INCAPACITATED_THRESHOLD_ONE"] = "%d secondo"
L["INCAPACITATED_THRESHOLD"] = "%d secondi"
L["INCAPACITATED_SHORT"] = "La mia perdita di controllo breve"
L["INCAPACITATED_SHORT_DESC"] =
	"Messo fuori combattimento per meno della durata qui sopra. Di serie viene mostrato solo nella tua finestra: uno stordimento da cui ti riprendi prima che qualcuno possa coprirti spiega il recupero globale che hai appena perso, e non è un problema di nessun altro."
L["INCAPACITATED_LONG"] = "La mia perdita di controllo lunga"
L["INCAPACITATED_LONG_DESC"] =
	"Messo fuori combattimento almeno per la durata qui sopra. Di serie viene annunciato in un gruppo e mostrato in un'incursione: è il caso su cui qualcun altro ha il tempo di intervenire, e tu sei l'unica persona che non può dirlo. Un effetto senza alcuna durata, come un Controllo Mentale, conta come lungo."

L["INCAPACITATED_EFFECTS_HEADER"] = "Effetti inclusi"
L["INCAPACITATED_EFFECTS_DESC"] = "Togli la spunta a un effetto per non segnalarlo più."

L["INCAPACITATED_STUN"] = "Includi stordimenti"
L["INCAPACITATED_STUN_DESC"] = "Perdita totale del controllo, restando immobile. Il sonno conta come stordimento."
L["INCAPACITATED_FEAR"] = "Includi paure"
L["INCAPACITATED_FEAR_DESC"] = "Perdita totale del controllo, correndo in direzioni casuali. Il nemico ti segue."
L["INCAPACITATED_CHARM"] = "Includi controllo mentale"
L["INCAPACITATED_CHARM_DESC"] =
	"Completamente sotto il controllo di qualcun altro. Di solito la cosa peggiore di questo elenco, e di solito a tempo indeterminato."
L["INCAPACITATED_CONFUSE"] = "Includi confusione"
L["INCAPACITATED_CONFUSE_DESC"] = "Perdita totale del controllo, camminando in direzioni casuali."
L["INCAPACITATED_SILENCE"] = "Includi silenzi"
L["INCAPACITATED_SILENCE_DESC"] =
	"Impossibile lanciare incantesimi. La provocazione di un druido o di un paladino è un incantesimo, quindi questa è una provocazione che non arriverà."
L["INCAPACITATED_PACIFY"] = "Includi pacificazioni"
L["INCAPACITATED_PACIFY_DESC"] = "Impossibile attaccare, anche se gli incantesimi funzionano ancora."
L["INCAPACITATED_SCHOOL_INTERRUPT"] = "Includi incantesimi bloccati"
L["INCAPACITATED_SCHOOL_INTERRUPT_DESC"] =
	"Impossibile lanciare incantesimi di una scuola. Utile se provochi con un incantesimo, perché un druido o un paladino con la Natura o il Sacro bloccati resta senza provocazione."
L["INCAPACITATED_ROOT"] = "Includi immobilizzazioni"
L["INCAPACITATED_ROOT_DESC"] =
	"Impossibile muoversi. Un difensore immobilizzato ha ancora il pulsante della provocazione, quindi il nemico non va da nessuna parte."
L["INCAPACITATED_DISARM"] = "Includi disarmi"
L["INCAPACITATED_DISARM_DESC"] =
	"Impossibile attaccare con le armi. Come per le immobilizzazioni, il pulsante della provocazione funziona ancora."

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
	"Scopri all'istante quando muore un difensore del tuo gruppo. È l'unica morte che cambia ciò che tutti gli altri devono fare subito dopo, e quaranta ritratti d'incursione sono il posto peggiore per accorgersene."
L["TANK_DEATHS_ENABLE"] = "Attiva il monitoraggio delle morti del difensore"

L["TANK_DEATHS_ALERT_HEADER"] = "Morti del difensore"
L["TANK_DEATHS_ALERT_DESC"] =
	"In un'incursione conta solo i giocatori incaricati come difensore principale, te compreso, e lì un ruolo della Ricerca gruppi non conta nulla. In un gruppo conta chiunque abbia selezionato il ruolo di difensore nella Ricerca gruppi. Un difensore senza nessuno dei due muore senza essere segnalato."
L["TANK_DEATHS_ALERT_ENABLE"] = "Segnala le morti del difensore"
L["TANK_DEATHS_ALERT_MINE"] = "La mia morte"
L["TANK_DEATHS_ALERT_MINE_DESC"] = "La tua morte mentre fai da difensore."
L["TANK_DEATHS_ALERT_OTHERS"] = "Morti degli altri difensori"
L["TANK_DEATHS_ALERT_OTHERS_DESC"] = "La morte di chiunque altro nel tuo gruppo stia facendo da difensore."

L["TANK_DEATHS_CLASS_HEADER"] = "Morti per classe"
L["TANK_DEATHS_CLASS_DESC"] = "Tutte le altre morti, per classe, per quelle che vuoi tenere d'occhio."
L["TANK_DEATHS_CLASS_ROW_DESC"] = "Segnala la morte di un membro del tuo gruppo di classe %s."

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
	"Ricevi una notifica quando altri giocatori della tua classe usano le loro abilità con tempo di recupero, così puoi cedere alla pressione sociale."
L["PEER_PRESSURE_ENABLE"] = "Attiva la pressione sociale"

L["PEER_PRESSURE_ALERT_HEADER"] = "Tempi di recupero"
L["PEER_PRESSURE_ALERT_DESC"] =
	"Un'abilità con tempo di recupero usata da un giocatore della tua classe nel tuo gruppo: il segnale per usare la tua. Viene segnalata solo la tua classe, e Abilità tracciate sceglie quali contano."
L["PEER_PRESSURE_ALERT_ENABLE"] = "Segnala i tempi di recupero"
L["PEER_PRESSURE_ALERT_MINE"] = "I miei tempi di recupero"
L["PEER_PRESSURE_ALERT_MINE_DESC"] = "Le tue abilità con tempo di recupero tracciate."
L["PEER_PRESSURE_ALERT_OTHERS"] = "Tempi di recupero degli altri"
L["PEER_PRESSURE_ALERT_OTHERS_DESC"] =
	"Un'abilità con tempo di recupero tracciata usata da chiunque altro della tua classe nel tuo gruppo."

L["PEER_PRESSURE_ABILITIES_DESC"] =
	"Togli la spunta a un'abilità con tempo di recupero per non tracciarla più. Vengono segnalate solo quelle della tua classe."

--------------------------------------------------------------------------------
-- Bad Mages
--------------------------------------------------------------------------------

L["BAD_MAGES_SUMMARY"] = "Maghi che fanno qualcosa che blocca i nemici fuori dalla portata del difensore."
L["BAD_MAGES_ENABLE"] = "Attiva il monitoraggio dei maghi cattivi"

L["BAD_MAGES_ALERT_HEADER"] = "Esplosioni gelide"
L["BAD_MAGES_ALERT_DESC"] =
	"Segnala un'Esplosione Gelida, che blocca i nemici sul posto, fuori dalla portata del difensore."
L["BAD_MAGES_ALERT_ENABLE"] = "Segnala le esplosioni gelide"
L["BAD_MAGES_ALERT_MINE"] = "Le mie esplosioni gelide"
L["BAD_MAGES_ALERT_OTHERS"] = "Esplosioni gelide degli altri"
L["BAD_MAGES_WHISPER_ENABLE"] = "Sussurra al mago"
L["BAD_MAGES_WHISPER_ENABLE_DESC"] =
	"Manda al mago un messaggio che gli chiede di tenere Esplosione Gelida per le emergenze. Ne parte uno solo anche quando più persone nel tuo gruppo usano Control Freak."
L["BAD_MAGES_COOLDOWN_DESC"] =
	"Per quanto tempo lo stesso mago non viene più segnalato dopo aver fatto scattare un avviso di Esplosione Gelida. Vale per la riga mostrata, il suono, l'annuncio e il sussurro, così un mago che la lancia a ogni pull non ti riempie la finestra."

--------------------------------------------------------------------------------
-- Bad Parry Monkeys
--------------------------------------------------------------------------------

L["BAD_PARRY_MONKEYS_SUMMARY"] =
	"Giocatori che non fanno da difensore, stanno davanti a un boss e si fanno parare. Ogni parata accelera il colpo successivo del boss contro il difensore."
L["BAD_PARRY_MONKEYS_ENABLE"] = "Attiva il monitoraggio delle scimmie da parata"

L["BAD_PARRY_MONKEYS_ALERT_HEADER"] = "Parate"
L["BAD_PARRY_MONKEYS_ALERT_DESC"] =
	"Chi si fa parare un colpo da un nemico che non sta tenendo gli sta davanti. Ogni parata accelera il colpo successivo di quel nemico contro chi lo sta tenendo."
L["BAD_PARRY_MONKEYS_ALERT_ENABLE"] = "Segnala le parate contro"
L["BAD_PARRY_MONKEYS_ALERT_MINE"] = "Le mie parate"
L["BAD_PARRY_MONKEYS_ALERT_MINE_DESC"] = "Un nemico che para i tuoi attacchi."
L["BAD_PARRY_MONKEYS_ALERT_OTHERS"] = "Parate degli altri"
L["BAD_PARRY_MONKEYS_ALERT_OTHERS_DESC"] = "Un nemico che para gli attacchi di chiunque altro nel tuo gruppo."
L["BAD_PARRY_MONKEYS_IGNORE_TANKS"] = "Ignora i difensori"
L["BAD_PARRY_MONKEYS_IGNORE_TANKS_DESC"] =
	"Resta in silenzio quando il giocatore il cui attacco è stato parato è un difensore: incaricato come difensore principale in un'incursione, o con il ruolo di difensore selezionato nella Ricerca gruppi in un gruppo. Un secondo difensore sta davanti al boss per uno scambio di provocazione, e non è un errore su cui mandargli un sussurro. Le tue parate vengono comunque segnalate."
L["BAD_PARRY_MONKEYS_IGNORE_PETS"] = "Ignora i famigli"
L["BAD_PARRY_MONKEYS_IGNORE_PETS_DESC"] =
	"Resta in silenzio quando a farsi parare è un famiglio, il tuo compreso. Un famiglio sta dove il suo padrone l'ha mandato, e una riga che nomina il famiglio non dà niente da fare a nessuno del gruppo. A un famiglio non viene mai mandato un sussurro, in ogni caso."
L["BAD_PARRY_MONKEYS_WHISPER"] = "Sussurra al colpevole"
L["BAD_PARRY_MONKEYS_WHISPER_DESC"] =
	"Manda al colpevole un messaggio che gli chiede di spostarsi dietro al nemico. Ne parte uno solo anche quando più persone nel tuo gruppo usano Control Freak."
L["BAD_PARRY_MONKEYS_COOLDOWN_DESC"] =
	"Per quanto tempo lo stesso colpevole non viene più segnalato dopo aver fatto scattare un avviso di parata. Vale per la riga mostrata, il suono, l'annuncio e il sussurro, perché a chi non si è ancora spostato non serve sentirselo dire a ogni colpo."

--[[
    Parry Monkey, the section under Parries: the player owning up to their own
    parries, with a running count, every so often. TRANSLATORS: the message is
    the player's own words, so its default is a line a player would say about
    themselves.
]]
L["BAD_PARRY_MONKEYS_MONKEY_HEADER"] = "Scimmia da parata"
L["BAD_PARRY_MONKEYS_MONKEY_DESC"] =
	"Confessa quando un boss d'incursione che non stai tenendo ti para un colpo, con il conto di tutte le parate da quando sei entrato nel gruppo d'incursione. Ogni parata conta, e il tempo di recupero qui sotto decide quanto spesso lo dici."
L["BAD_PARRY_MONKEYS_MONKEY_ENABLE"] = "Segnala la scimmia da parata"
L["BAD_PARRY_MONKEYS_MONKEY_MINE"] = "Le mie confessioni"
L["BAD_PARRY_MONKEYS_MONKEY_MINE_DESC"] = "Le tue parate, con parole tue."
L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE"] = "Messaggio"
L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE_DESC"] =
	"Cosa dice la tua confessione. Il conto viene dopo, e riparte da zero ogni volta che entri in un gruppo d'incursione."
L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE_DEFAULT"] = "Sono una scimmia da parata cattiva!"
L["BAD_PARRY_MONKEYS_MONKEY_COOLDOWN"] = "Tempo di recupero"
L["BAD_PARRY_MONKEYS_MONKEY_COOLDOWN_DESC"] =
	"Per quanto tempo resti in silenzio dopo una confessione. Le parate nel frattempo contano comunque, quindi la confessione successiva porta tutto il conto."

--------------------------------------------------------------------------------
-- Bad Pets
--------------------------------------------------------------------------------

L["BAD_PETS_SUMMARY"] = "Famigli di cacciatori e stregoni con abilità di minaccia lasciate in lancio automatico."
L["BAD_PETS_ENABLE"] = "Attiva il monitoraggio dei famigli cattivi"

L["BAD_PETS_ALERT_HEADER"] = "Provocazioni dei famigli"
L["BAD_PETS_ALERT_DESC"] =
	"Un famiglio che strappa il nemico al difensore con il lancio automatico lasciato attivo, di solito senza che il padrone se ne accorga."
L["BAD_PETS_ALERT_ENABLE"] = "Segnala le provocazioni dei famigli contro"
L["BAD_PETS_ALERT_MINE"] = "Le provocazioni del mio famiglio"
L["BAD_PETS_ALERT_OTHERS"] = "Provocazioni dei famigli degli altri"
-- Check My Pet When I Enter a Dungeon, on the Bad Pets tab and the WoW Forever page.
L["PET_CHECK"] = "Controlla il mio famiglio entrando in una spedizione"
L["PET_CHECK_DESCRIPTION"] =
	"Quando entri in una spedizione o incursione con un famiglio la cui provocazione è in lancio automatico, ti mostra un promemoria. Nessun altro lo vede."
-- Printed to the player alone. TRANSLATORS: %s is the pet's name, then the taunt's spell link.
L["PET_CHECK_LINE"] =
	"Il tuo famiglio %s ha %s in lancio automatico. Clicca col destro sull'abilità nella barra del famiglio per disattivarlo."
L["BAD_PETS_WHISPER_ENABLE"] = "Sussurra al padrone del famiglio"
L["BAD_PETS_WHISPER_ENABLE_DESC"] =
	"Manda al padrone del famiglio un messaggio che spiega come disattivare il lancio automatico. Ne parte uno solo anche quando più persone nel tuo gruppo usano Control Freak."
L["BAD_PETS_COOLDOWN_DESC"] =
	"Per quanto tempo lo stesso famiglio non viene più segnalato dopo aver fatto scattare un avviso. Vale per la riga mostrata, il suono, l'annuncio e il sussurro, così un famiglio con il lancio automatico attivo non ti riempie la finestra e il suo padrone non riceve un sussurro ogni pochi secondi."

L["BAD_PETS_ABILITIES_DESC"] = "Togli la spunta a un'abilità del famiglio per non tracciarla più."

--------------------------------------------------------------------------------
-- Bad Priests
--------------------------------------------------------------------------------

L["BAD_PRIESTS_SUMMARY"] = "Guaritori che fanno qualcosa che danneggia un difensore più di quanto lo aiuti."
-- Shown only on a client whose data has no Power Word: Shield row, which among the shipped ones is Season of Discovery's.
L["BAD_PRIESTS_DISCOVERY_STATUS"] =
	"La Stagione della Scoperta non segnala mai uno scudo sbagliato: la runa Strength of Soul restituisce la rabbia ai difensori, e nessun add-on può vedere le rune di un altro giocatore."
L["BAD_PRIESTS_ENABLE"] = "Attiva il monitoraggio dei sacerdoti cattivi"

L["BAD_PRIESTS_HEADER"] = "Scudi sbagliati"
L["BAD_PRIESTS_DESC"] =
	"Segnala una Parola del Potere: Scudo che finisce su un druido o un guerriero che fa da difensore. La rabbia viene dai danni subiti, e i danni assorbiti da uno scudo non ne generano, quindi uno scudo lanciato con le migliori intenzioni lascia il difensore senza la rabbia con cui tiene la minaccia. Uno scudo prima del pull, su un difensore non ancora in combattimento, viene lasciato stare."
L["BAD_PRIESTS_ALERT_ENABLE"] = "Segnala gli scudi sbagliati"
L["BAD_PRIESTS_HEALTH_DESC"] =
	'Quanto deve scendere la salute del difensore prima che uno scudo smetta di essere un errore. Uno scudo su qualcuno che sta per morire è la scelta giusta, quindi l\'avviso resta in silenzio sotto il livello che scegli qui. Scegli "Sempre" per ricevere un avviso a ogni scudo.'
L["BAD_PRIESTS_HEALTH_ALWAYS"] = "Sempre"
L["BAD_PRIESTS_HEALTH_EXCEPT"] = "Dal %d%% di salute in su"
-- The one row: the report is about somebody else's cast, so it is not "My" anything.
L["BAD_PRIESTS_REPORT"] = "Avvisi di scudo sbagliato"
L["BAD_PRIESTS_REPORT_DESC"] =
	"Qualcuno che mette uno scudo su un difensore che usa la rabbia. Qui non c'è una riga per te e una per gli altri: il lancio è del guaritore e il problema è del difensore."
L["BAD_PRIESTS_SELF_ONLY"] = "Quando sei un difensore druido o guerriero"
L["BAD_PRIESTS_SELF_ONLY_DESC"] =
	"Avvisa solo degli scudi che finiscono su di te, e solo mentre sei un druido o un guerriero che fa da difensore. Disattiva questa opzione per ricevere avvisi anche sugli scudi lanciati su chiunque nel tuo gruppo faccia da difensore con una di queste classi."
L["BAD_PRIESTS_WHISPER"] = "Sussurra all'incantatore"
L["BAD_PRIESTS_WHISPER_DESC"] =
	"Manda a chi ha lanciato lo scudo un messaggio che spiega perché è controproducente. Ne parte uno solo anche quando più persone nel tuo gruppo usano Control Freak."
L["BAD_PRIESTS_COOLDOWN_DESC"] =
	"Per quanto tempo lo stesso incantatore non viene più segnalato dopo aver fatto scattare un avviso di scudo. Vale per la riga mostrata, il suono, l'annuncio e il sussurro, perché un guaritore che lancia lo scudo appena è pronto non deve riempirti la finestra."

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
	"Questa funzione è ancora in beta, quindi parte disattivata. Aperture a vuoto e Penalità all'armatura hanno ciascuna una pagina propria sotto Strumenti di difesa."
L["TANKING_TOOLS_ENABLE"] = "Attiva gli strumenti di difesa"
L["TANKING_TOOLS_MINIMAP_SUMMARY"] = "Aperture a vuoto e penalità all'armatura."

L["TANKING_TOOLS_COLD_OPENER_HEADER"] = "Aperture a vuoto"
L["TANKING_TOOLS_COLD_OPENER_DESC"] =
	"Segnala i tuoi attacchi d'apertura che non sono andati a segno: un colpo mancato, una schivata, una parata, un blocco, una resistenza o un'immunità nei primi secondi di uno scontro. Minaccia mai generata, proprio nel momento in cui conta di più."
L["TANKING_TOOLS_COLD_OPENER_ENABLE"] = "Segnala le aperture a vuoto contro"
L["TANKING_TOOLS_COLD_OPENER_MINE"] = "Le mie aperture a vuoto"
L["TANKING_TOOLS_COLD_OPENER_MINE_DESC"] = "Le tue abilità d'apertura che non sono andate a segno."
-- The caption before the window dropdown: "Within [10 Seconds of the Pull]".
L["TANKING_TOOLS_COLD_OPENER_WITHIN"] = "Entro i primi"
L["TANKING_TOOLS_COLD_OPENER_WINDOW"] = "%d secondi dello scontro"
L["TANKING_TOOLS_COLD_OPENER_WINDOW_DESC"] =
	"Per quanto tempo, dall'inizio di uno scontro, un'abilità evitata conta ancora. Il cronometro parte la prima volta che Control Freak vede quel nemico, e contano solo le abilità: un attacco automatico va a vuoto troppo spesso per fare notizia."

L["TANKING_TOOLS_ARMOR_HEADER"] = "Penalità all'armatura"
L["TANKING_TOOLS_ARMOR_DESC"] =
	"Riferisce quanto ci ha messo il gruppo ad abbattere l'armatura di un bersaglio: cinque accumuli di Incrinatura o uno Smantella Armatura di un ladro. Spunta una delle righe Includi qui sotto e aspetterà anche quella penalità, ma solo se nel gruppo c'è qualcuno che può davvero lanciarla."
L["TANKING_TOOLS_ARMOR_ENABLE"] = "Segnala le penalità all'armatura contro"
-- The one row: the report is the group's, so it is not "My" anything.
L["TANKING_TOOLS_ARMOR_REPORT"] = "Rapporti sulle penalità all'armatura"
L["TANKING_TOOLS_ARMOR_REPORT_DESC"] =
	"Il gruppo che abbatte l'armatura di un bersaglio. Qui non c'è una riga per te e una per gli altri: è il lavoro del gruppo, riferito a te."
L["TANKING_TOOLS_ARMOR_FAERIE_FIRE"] = "Includi Fuoco Fatato"
L["TANKING_TOOLS_ARMOR_FAERIE_FIRE_DESC"] =
	"Aspetta Fuoco Fatato prima di riferire, in qualunque forma lo lanci il druido. Ignorato quando nel gruppo non c'è un druido."
L["TANKING_TOOLS_ARMOR_RECKLESSNESS"] = "Includi Maledizione dell'Avventatezza"
L["TANKING_TOOLS_ARMOR_RECKLESSNESS_DESC"] =
	"Aspetta Maledizione dell'Avventatezza prima di riferire. Ignorata quando nel gruppo non c'è uno stregone."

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
L["MESSAGE_LANGUAGE"] = "Invia messaggi in"
L["MESSAGE_LANGUAGE_DESCRIPTION"] =
	"La lingua che leggono gli altri giocatori: ogni sussurro che Control Freak invia e ogni riga che annuncia al tuo gruppo o alla tua incursione. La tua finestra resta nella lingua del tuo gioco, e i nomi degli incantesimi nei link vengono dal tuo gioco, quindi restano come sono."
L["MESSAGE_CAPTION"] = "Sussurro"
L["MESSAGE_CAPTION_DESCRIPTION"] = "Cosa dice il sussurro. Lascialo vuoto per non inviare nulla."
L["MESSAGE_SIGN_DESCRIPTION"] =
	"Aggiunto a ogni messaggio inviato da Control Freak, così chi legge sa da dove viene. Non fa parte della casella, quindi non si può cancellare."
L["MESSAGE_RESET_DESCRIPTION"] = "Ripristina il testo predefinito di questa lingua."
L["MESSAGE_TOKENS"] = "Segnaposto:"
L["MESSAGE_TOKEN_NOVA_NAME"] = "il nome del mago"
L["MESSAGE_TOKEN_NOVA_SPELL"] = "la nova"
L["MESSAGE_TOKEN_PARRY_NAME"] = "il nome del colpevole"
L["MESSAGE_TOKEN_PARRY_TARGET"] = "il nemico davanti a cui si trova"
L["MESSAGE_TOKEN_PET_NAME"] = "il nome del padrone"
L["MESSAGE_TOKEN_PET_PET"] = "il nome del famiglio"
L["MESSAGE_TOKEN_PET_SPELL"] = "l'abilità"
L["MESSAGE_TOKEN_PET_TARGET"] = "il nemico colpito, o tutto ciò che ha intorno"
L["MESSAGE_TOKEN_SHIELD_NAME"] = "il nome di chi l'ha lanciato"
L["MESSAGE_TOKEN_SHIELD_SPELL"] = "lo scudo"
L["MESSAGE_TOKEN_SHIELD_TANK"] = "il difensore su cui è finito"
L["MESSAGE_TOO_LONG"] =
	"Troppo lungo da inviare: parte invece il testo predefinito, e quello che hai scritto resta salvato."
L["MESSAGE_SEND_TEST"] = "Invia una prova a me"
L["MESSAGE_SEND_TEST_DESCRIPTION"] =
	"Sussurra questo messaggio a te stesso, così lo vedi come lo vedrà l'altro giocatore."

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
L["UNKNOWN_SOURCE"] = "Qualcuno"
L["UNKNOWN_CASTER"] = "un incantatore sconosciuto"
L["UNKNOWN_TARGET"] = "un bersaglio sconosciuto"
L["UNKNOWN_SPELL"] = "un incantesimo sconosciuto"

L["TAUNT_SUCCESS"] = "Provocazione! %s ha usato %s su %s."
L["TAUNT_AOE"] = "Provocazione ad area! %s ha usato %s."
L["TAUNT_MISSED"] = "Provocazione fallita! %s ha usato %s su %s, ma ha mancato."
L["TAUNT_RESISTED"] = "Provocazione fallita! %s ha usato %s su %s, che ha resistito."
--[[
    The one failure format that leads with the MOB rather than the taunter,
    because the immunity is the news and the other three formats have no news
    beyond "it did not land".

    TRANSLATORS: %s is, in order: mob, taunter, taunt. This is the ONLY taunt
    format whose first %s is not the player who cast it.
]]
L["TAUNT_IMMUNE"] = "Provocazione fallita! %s è immune: %s ha usato %s."
L["TAUNT_FAILED"] = "Provocazione fallita! %s ha usato %s su %s, ma non è andata a segno."
L["INTERRUPT"] = "Interruzione! %s ha usato %s su %s e ha fermato %s."
--[[
    WoW Forever's lines. The game hides which spell an interrupt stopped, so
    "a cast" stands where INTERRUPT names it. The _NO_TARGET pair is for a mob
    whose name the game hid; those print to the player alone.

    TRANSLATORS: %s is, in order: player, spell, [mob].
]]
L["FOREVER_TAUNT_NO_TARGET"] = "Provocazione! %s ha usato %s."
L["FOREVER_INTERRUPT"] = "Interruzione! %s ha usato %s su %s e ha fermato un lancio."
L["FOREVER_INTERRUPT_NO_TARGET"] = "Interruzione! %s ha usato %s e ha fermato un lancio."

L["FEAR_SUCCESS"] = "Paura! %s ha usato %s su %s."
L["FEAR_AOE"] = "Paura ad area! %s ha usato %s."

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
L["INCAPACITATED"] = "%s inabilitato per %s! %s subisce %s (%s) da %s."
L["INCAPACITATED_PLAIN"] = "%s inabilitato per %s! %s subisce %s da %s."
L["INCAPACITATED_INDEFINITE"] = "%s inabilitato! %s subisce %s (%s) da %s."
L["INCAPACITATED_PLAIN_INDEFINITE"] = "%s inabilitato! %s subisce %s da %s."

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
L["INCAPACITATED_ROLE_TANK"] = "Difensore"
L["INCAPACITATED_ROLE_HEALER"] = "Guaritore"

--[[
    The length, as its own phrase rather than a bare number with "seconds" in the
    format, so the singular does not need two more formats beside the four
    above. Always a whole number: the handler rounds UP, because a fear reported
    as 5.9 promises a taunt back sooner than it is coming.

    TRANSLATORS: the handler reads exactly these two, the first for 1 and the
    second for every other count, so a language with more number forms words
    the second to read for any count. An abbreviated unit does.
]]
L["INCAPACITATED_SECOND"] = "%d secondo"
L["INCAPACITATED_SECONDS"] = "%d secondi"

--[[
    The four debuff types a player can take off. They name the class that can
    help -- Magic is a priest or paladin, Curse a mage or druid -- so they are
    the half of the line a tank cannot act on alone.

    TRANSLATORS: use the client's own words for these, the ones on the debuff
    tooltips, not a literal translation of the English.
]]
L["DISPEL_MAGIC"] = "Magia"
L["DISPEL_CURSE"] = "Maledizione"
L["DISPEL_DISEASE"] = "Malattia"
L["DISPEL_POISON"] = "Veleno"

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
L["TANK_DEATHS_TANK_LINE"] = "Difensore a terra! %s muore."
L["TANK_DEATHS_CLASS_LINE"] = "%s a terra! %s muore."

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
L["SHIELD_WARNING"] = "Scudo sbagliato! %s ha lanciato %s su %s."

L["BAD_PET"] = "Famiglio cattivo! Il famiglio di %s, %s, ha usato %s su %s."
L["BAD_PET_AOE"] = "Famiglio cattivo! Il famiglio di %s, %s, ha usato %s."
L["BAD_PET_UNKNOWN_OWNER"] = "Famiglio cattivo! %s ha usato %s su %s."
L["BAD_PET_UNKNOWN_OWNER_AOE"] = "Famiglio cattivo! %s ha usato %s."

L["COLD_OPENER_MISS"] = "Attenzione! %s ha usato %s, ma ha mancato %s."
L["COLD_OPENER_DODGE"] = "Attenzione! %s ha usato %s, ma %s ha schivato."
L["COLD_OPENER_PARRY"] = "Attenzione! %s ha usato %s, ma %s ha parato."
L["COLD_OPENER_BLOCK"] = "Attenzione! %s ha usato %s, ma %s ha bloccato."
L["COLD_OPENER_IMMUNE"] = "Attenzione! %s ha usato %s, ma %s è immune."
L["COLD_OPENER_RESIST"] = "Attenzione! %s ha usato %s, ma %s ha resistito."

L["ARMOR_REPORT"] = "Armatura abbattuta! %s: vulnerabile in %s secondi."

L["PARRY_WARNING"] = "Celerità da parata! %s sta davanti a %s."
-- Parry Monkey's line. TRANSLATORS: %s is the player's own message, %d the count since joining the raid group.
L["PARRY_CONFESSION"] = "%s (x%d)"

L["NOVA"] = "Esplosione Gelida! %s ha usato %s su %s."
L["NOVA_AOE"] = "Esplosione Gelida ad area! %s ha usato %s."

--[[
    Opens on a bang naming the news, like every other alert line.

    TRANSLATORS: %s in PEER_PRESSURE_TARGET is, in order: caster, spell, and
    the friendly player it was cast on. The target is a player, never a mob.
]]
L["PEER_PRESSURE"] = "Pressione sociale! %s ha usato %s."
L["PEER_PRESSURE_TARGET"] = "Pressione sociale! %s ha usato %s su %s."

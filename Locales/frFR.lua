local L = LibStub("AceLocale-3.0"):NewLocale("ControlFreak", "frFR")
if not L then
	return
end

--------------------------------------------------------------------------------
-- Identity
--------------------------------------------------------------------------------

L["ADDON_TITLE"] = "Control Freak"
L["ADDON_SHORT_NAME"] = "Control Freak"
L["OPTIONS_DESCRIPTION"] =
	"Annonceur de combat pour les provocations, les interruptions, les peurs, les morts de tank, les vilains familiers, les parades, les affaiblissements d'armure et d'autres événements critiques du combat. Suivez qui a provoqué, ce qui a échoué, qui a interrompu une incantation et ce qui s'est passé, grâce à des alertes personnalisables."

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"Version %s. Les réglages (dont l'option pour désactiver ce message) se trouvent dans Options > AddOns > Control Freak. Cet add-on vous plaît ? Parlez-en à un ami, ajoutez-le à vos favoris sur CurseForge ou donnez-lui une étoile sur GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "Par mesure de sécurité, la fenêtre des options ne peut pas être ouverte en combat."

--------------------------------------------------------------------------------
-- General Panel
--------------------------------------------------------------------------------

L["ENABLE_WELCOME_MESSAGE"] = "Activer le message d'accueil"
L["ENABLE_WELCOME_MESSAGE_DESC"] = "Affiche le message d'accueil de Control Freak à la connexion."
L["ENABLE_MINIMAP_BUTTON"] = "Activer le bouton de la minicarte"
L["ENABLE_MINIMAP_BUTTON_DESC"] = "Affiche le bouton Control Freak sur votre minicarte."

L["OPTIONS_MASTER_SWITCH_HEADER"] = "Interrupteur général"
L["OPTIONS_FEATURES_HEADER"] = "Fonctionnalités"
-- Each group's name, its switch's caption (on the root panel's Features and its own page), and that switch's tooltip, whose %s is the group's own name, then each group's page summary. The group page's other switches read each tab's own name (TAB_*).
L["OPTIONS_MONITORING_LABEL"] = "Surveillance"
L["OPTIONS_NAUGHTY_LIST_LABEL"] = "Liste des vilains"
L["OPTIONS_ENABLE_MONITORING"] = "Activer la surveillance"
L["OPTIONS_ENABLE_NAUGHTY_LIST"] = "Activer la liste des vilains"
L["OPTIONS_GROUP_ENABLE_DESC"] =
	"Désactive d'un coup tout ce qui figure sous %s, ou le réactive. Chaque fonction garde son propre interrupteur : en réactivant celui-ci, vous retrouvez exactement ce que vous aviez."
L["OPTIONS_MONITORING_SUMMARY"] =
	"Ce qui s'est passé pendant le combat : provocations, interruptions, peurs, perte de contrôle de votre personnage, morts du tank et temps de recharge d'un camarade de classe. Désactiver \"Surveillance\" les fait taire toutes les six d'un coup, et chacune garde son propre interrupteur."
L["OPTIONS_NAUGHTY_LIST_SUMMARY"] =
	"Quelqu'un dans le groupe qui complique la tâche du tank : la nova d'un mage, quelqu'un qui ne tanke pas et se fait parer par un boss, un familier laissé en provocation, le bouclier d'un prêtre sur un tank à rage. Désactiver \"Liste des vilains\" les fait taire toutes les quatre d'un coup, et chacune garde son propre interrupteur."

L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/freak"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Ouvre la fenêtre des options de cet add-on."

--[[
    The add-on's own switch. KILL_SWITCH names it in the status line a silenced
    page opens on, naming its REACH rather than the act of throwing it.
    KILL_SWITCH_ENABLE captions it under the General panel's Master Switch
    header, and KILL_SWITCH_ENABLE_DESC is that switch's tooltip.
]]
L["KILL_SWITCH"] = "Toutes les alertes"
L["KILL_SWITCH_ENABLE"] = "Activer Control Freak"
L["KILL_SWITCH_ENABLE_DESC"] = "Active ou désactive toutes les alertes de Control Freak."

--------------------------------------------------------------------------------
-- Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Aidez Control Freak à monter de niveau"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Cet add-on a été créé par des joueurs qui adorent ce jeu et veulent le rendre aussi amusant que possible pour tout le monde. Nous ne demanderons jamais de dons. Notre vraie récompense, c'est de savoir que notre travail rend le jeu un peu meilleur pour vous. Si c'est le cas, nous serions ravis de l'apprendre !"
L["OPTIONS_LEVEL_UP_WAYS"] = "Voici quelques façons de nous aider à toucher plus de joueurs."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Donnez votre avis : un bug ou une idée ? Dites-le-nous sur Discord. Vos retours nous aident à améliorer l'add-on, et les pull requests sont toujours les bienvenues."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Parlez-en à un ami : vous connaissez quelqu'un à qui cet add-on pourrait plaire ? Parlez-lui-en. Le bouche-à-oreille aide plus de joueurs à découvrir de bons add-ons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Favori sur CurseForge : ouvrez le lien CurseForge ci-dessous, connectez-vous et cliquez sur l'étoile sous le bouton \"Download\". Les favoris aident plus de joueurs à découvrir l'add-on."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	'• Étoile sur GitHub : ouvrez le lien GitHub ci-dessous, connectez-vous et cliquez sur "Star" en haut à droite. Les étoiles aident le projet à accéder à davantage d\'outils de développement gratuits.'
L["OPTIONS_LEVEL_UP_THANKS"] = "Merci d'avoir choisi Control Freak !"

L["OPTIONS_FEEDBACK"] = "Retours et assistance"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Liens de retours et d'assistance"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Pour copier un lien, cliquez dans son champ, puis appuyez sur Ctrl+A et Ctrl+C."
L["OPTIONS_VERSION"] = "Version %s"

--------------------------------------------------------------------------------
-- Mini-map Button
--------------------------------------------------------------------------------

-- The menu kit's words (Features/Menu-Kit.lua), under the same keys in every add-on that draws one.
L["MENU_ON"] = "Activé"
L["MENU_OFF"] = "Désactivé"
L["MENU_TOGGLE"] = "Activer/désactiver"
L["MENU_MORE"] = "%d de plus"
L["MENU_MORE_FEATURES"] = "Autres fonctionnalités"
L["MENU_FEATURE_COUNT_ON"] = "%d activées"
L["MENU_FEATURE_COUNT_OFF"] = "%d désactivées"
L["MENU_OPTIONS"] = "Options de Control Freak"
--[[
    Each block's summary names everything its switch reaches, to show a player
    what there is to turn on. TRANSLATORS: keep each to two lines in the
    menu. TANKING_TOOLS_MINIMAP_SUMMARY, the third, sits with its tab below.
]]
L["MONITORING_MINIMAP_SUMMARY"] =
	"Provocations, interruptions, peurs, neutralisation, morts de tank et pression sociale."
L["NAUGHTY_LIST_MINIMAP_SUMMARY"] =
	"Novas de givre, singes à parades, familiers laissés en provocation et boucliers sur les tanks à rage."
-- The gray note under All Alerts in the menu while it's off, in place of the blocks it silences.
L["MINIMAP_ALL_ALERTS_OFF"] = '"Toutes les alertes" est désactivé, rien ne se déclenche donc.'

--------------------------------------------------------------------------------
-- Feature Tabs
--------------------------------------------------------------------------------

-- In tab order.
L["TAB_TAUNTS"] = "Provocations"
L["TAB_INTERRUPTS"] = "Interruptions"
L["TAB_FEARS"] = "Peurs"
L["TAB_INCAPACITATED"] = "Neutralisé"
L["TAB_TANK_DEATHS"] = "Morts de tank"
L["TAB_PEER_PRESSURE"] = "Pression sociale"
L["TAB_BAD_MAGES"] = "Vilains mages"
L["TAB_BAD_PARRY_MONKEYS"] = "Vilains singes à parades"
L["TAB_BAD_PETS"] = "Vilains familiers"
L["TAB_BAD_PRIESTS"] = "Vilains prêtres"
L["TAB_TANKING_TOOLS"] = "Outils de tank"

--------------------------------------------------------------------------------
-- Feature Scope
--------------------------------------------------------------------------------

L["SCOPE_ENABLE_DESC"] = "Active ou désactive cette fonction."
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
L["SCOPE_ROLE_TANK"] = "Comme tank"
L["SCOPE_ROLE_HEALER"] = "Comme soigneur"
L["SCOPE_ROLE_TANK_HEALER"] = "Comme tank ou soigneur"
L["SCOPE_ROLE_ALWAYS"] = "Toujours"
L["SCOPE_ROLE_DESC"] =
	"Le rôle que vous devez occuper pour que cette fonction dise quoi que ce soit. Vous comptez comme tank quand vous êtes désigné tank principal dans un raid, ou quand vous avez sélectionné le rôle Tank dans la recherche de groupe au sein d'un groupe. En raid, le rôle Tank ne compte pour rien. Vous comptez comme soigneur uniquement quand vous avez sélectionné le rôle Soigneur dans la recherche de groupe, car il n'existe pas d'assignation de raid pour les soins. Avec \"Toujours\", la question ne se pose plus : la fonction se déclenche quel que soit votre rôle."
L["SCOPE_GROUP_HAS_TANK"] = "Quand le groupe a un tank"
L["SCOPE_GROUP_HAS_TANK_DESC"] =
	"Ne se déclenche que lorsqu'un membre de votre groupe tanke et est encore en vie. En raid, cela veut dire un tank principal désigné : pour Control Freak, un raid sans tank principal n'a pas de tank. Un tank à terre revient à ne pas avoir de tank, car c'est justement là que quelqu'un d'autre qui tient la menace rend service."
L["SCOPE_INSTANCE_ONLY"] = "Quand vous êtes en instance"
L["SCOPE_INSTANCE_ONLY_DESC"] = "Ne se déclenche que dans les donjons et les raids."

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
L["STATUS_OFF"] = "désactivé"
L["STATUS_ALL_ALERTS_OFF"] =
	"%s : %s, donc rien ne se déclenche sur cette page. L'interrupteur, %s, se trouve sur la page %s."
L["STATUS_FEATURE_OFF"] = "%s : %s, donc rien ne se déclenche sur cette page. L'interrupteur se trouve sur la page %s."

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
L["ALERT_SECTION_ENABLE_DESC"] = "Active ou désactive cette alerte."
L["ALERT_SOUND"] = "Jouer un son"
L["ALERT_SOUND_DESC"] = "Joue un son quand cette alerte se déclenche."
L["ALERT_SOUND_FILE_DESC"] = "Choisissez le son joué par cette alerte. En sélectionner un le fait entendre."
-- The button under every alert's Example: prints that line to the player alone and plays its sound.
L["TRY_IT"] = "Essayer"
L["TRY_IT_DESCRIPTION"] =
	"Affiche la ligne de cette alerte dans votre propre fenêtre et joue son son, comme en plein combat. Personne d'autre ne la voit."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Joue ce son maintenant, que le son soit activé ou non."
-- The button on a Reset row, under a text box the player can edit.
L["OPTIONS_RESET"] = "Réinitialiser"
L["SOUND_NONE"] = "Aucun"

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
L["ALERT_MINE_DESC"] = "Vos propres sorts, y compris ceux de votre familier."
L["ALERT_OTHERS_DESC"] = "Les sorts de tous les autres membres de votre groupe."
-- The two column headers over a section's rows, then the Announce dropdown's three choices.
L["ALERT_PRINT_HEADER"] = "Afficher (moi seul)"
L["ALERT_ANNOUNCE_HEADER"] = "Annoncer"
L["ALERT_ANNOUNCE_NEVER"] = "Jamais"
L["ALERT_ANNOUNCE_PARTY"] = "En groupe"
L["ALERT_ANNOUNCE_GROUP"] = "En groupe ou raid"
L["ALERT_PRINT_DESC"] =
	'Cochée, la ligne s\'affiche dans votre propre fenêtre chaque fois qu\'elle n\'est pas annoncée : quand vous êtes seul, quand "Annoncer" est sur "Jamais", quand "En groupe" rencontre un raid, ou dans un champ de bataille ou une arène. Une ligne annoncée apparaît déjà dans votre discussion, elle n\'est donc jamais affichée deux fois.'
L["ALERT_ANNOUNCE_DESC"] =
	"Qui d'autre voit la ligne. \"En groupe\" l'envoie sur le canal de groupe dans un groupe de cinq ou moins, et reste muet en raid. \"En groupe ou raid\" l'envoie sur le canal de groupe ou de raid, selon celui où vous êtes. Commenter les faits et gestes des autres devant tout le raid, c'est ainsi qu'un add-on finit par lasser tout le monde : ce choix mérite donc réflexion. Rien n'est annoncé quand vous n'êtes pas en groupe, ni dans les champs de bataille et les arènes."
L["ALERT_AGAINST_DESC"] =
	'Quels ennemis comptent, chaque choix incluant ceux qui le suivent. Les boss sont les ennemis de niveau crâne (??). Un boss de donjon n\'affiche pas de crâne, il compte donc parmi les élites : "Élites de votre niv+ et boss" est le choix qui le garde tout en écartant le menu fretin de niveau inférieur au vôtre qui l\'entoure. Une marque de raid l\'emporte sur tout cela tant que la case "Toujours alerter sur les cibles marquées" est cochée.'
L["TARGET_RUNG_ALL"] = "Tout"
L["TARGET_RUNG_ELITE"] = "Élites et boss"
L["TARGET_RUNG_ELITE_0"] = "Élites de votre niv+ et boss"
L["TARGET_RUNG_BOSS"] = "Boss"
L["ALERT_MARKED_ALWAYS"] = "Toujours alerter sur les cibles marquées"
L["ALERT_MARKED_ALWAYS_DESC"] =
	"Une cible portant une marque de raid (crâne, croix, n'importe laquelle des huit) compte, quoi qu'indique le menu déroulant à côté de l'interrupteur de la section. Les marques servent au groupe à désigner le pull qui compte : une cible que quelqu'un a marquée n'est donc jamais écartée pour un mauvais rang ou un mauvais niveau."

--[[
    The cooldown dropdown's own entries, built by ns.BuildCooldownValues from a
    list of seconds. Whole minutes read as minutes, and zero reads as "No
    Cooldown" rather than "0 Second Cooldown".

    TRANSLATORS: one format serves every count it is given, one minute and five
    alike, so word each to read for any number. An abbreviated unit does.
]]
L["COOLDOWN_NONE"] = "Aucune recharge"
L["COOLDOWN_SECONDS"] = "%d s de recharge"
L["COOLDOWN_MINUTES"] = "%d min de recharge"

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
L["SAMPLE_EXAMPLE"] = "Exemple"
L["SAMPLE_PLAYER"] = "Gogo"
L["SAMPLE_PET"] = "Médor"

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
L["SAMPLE_BOSS_GOLEMAGG"] = "Golemagg l'Incinérateur"
L["SAMPLE_BOSS_SULFURON"] = "Messager de Sulfuron"
L["SAMPLE_BOSS_MAJORDOMO"] = "Chambellan Executus"
L["SAMPLE_BOSS_RAGNAROS"] = "Ragnaros"
L["SAMPLE_BOSS_RAZORGORE"] = "Tranchetripe l'Indompté"
L["SAMPLE_BOSS_VAELASTRASZ"] = "Vaelastrasz le Corrompu"
L["SAMPLE_BOSS_BROODLORD"] = "Seigneur des couvées Lashlayer"
L["SAMPLE_BOSS_FIREMAW"] = "Gueule-de-feu"
L["SAMPLE_BOSS_EBONROC"] = "Rochébène"
L["SAMPLE_BOSS_FLAMEGOR"] = "Flamegor"
L["SAMPLE_BOSS_CHROMAGGUS"] = "Chromaggus"
L["SAMPLE_BOSS_NEFARIAN"] = "Nefarian"

--------------------------------------------------------------------------------
-- Ability Lists
--------------------------------------------------------------------------------

L["TRACKED_HEADER"] = "Capacités suivies"
L["ABILITIES_ITEMS"] = "Objets"
L["ABILITIES_CLASS_PET"] = "Familier de %s"

--------------------------------------------------------------------------------
-- Taunts
--------------------------------------------------------------------------------

L["TAUNTS_SUMMARY"] = "Les provocations sont des capacités qui prennent la menace à celui qui la détient."
L["TAUNTS_ENABLE"] = "Activer la surveillance des provocations"

L["TAUNTS_SUCCESS_HEADER"] = "Provocations réussies"
L["TAUNTS_SUCCESS_DESC"] =
	"Une provocation qui a porté et a repris l'ennemi à quelqu'un d'autre. Une provocation sur un ennemi qui frappait déjà son auteur n'est qu'un rafraîchissement de menace, pas un sauvetage : celles-là ne sont donc pas signalées."
L["TAUNTS_SUCCESS_ENABLE"] = "Signaler les provocations réussies sur"
L["TAUNTS_SUCCESS_MINE"] = "Mes provocations réussies"
L["TAUNTS_SUCCESS_OTHERS"] = "Provocations réussies des autres"

L["TAUNTS_FAILED_HEADER"] = "Provocations ratées"
L["TAUNTS_FAILED_DESC"] =
	"Une provocation qui a raté, à laquelle l'ennemi a résisté ou qui a touché une cible insensible. L'ennemi n'a pas changé de mains, et rien à l'écran ne l'indique."
L["TAUNTS_FAILED_ENABLE"] = "Signaler les provocations ratées sur"
L["TAUNTS_FAILED_MINE"] = "Mes provocations ratées"
L["TAUNTS_FAILED_OTHERS"] = "Provocations ratées des autres"

L["TAUNTS_AOE_HEADER"] = "Provocations de zone"
L["TAUNTS_AOE_DESC"] =
	"Une provocation qui attire tout ce qui l'entoure d'un coup, plutôt qu'une seule cible. Chaque incantation est signalée, quoi qu'elle touche, même quand le groupe n'a pas de tank."
L["TAUNTS_AOE_ENABLE"] = "Signaler les provocations de zone"
L["TAUNTS_AOE_MINE"] = "Mes provocations de zone"
L["TAUNTS_AOE_OTHERS"] = "Provocations de zone des autres"

L["TAUNTS_ABILITIES_DESC"] =
	'Décochez une provocation pour ne plus la suivre. Le menu déroulant à côté choisit entre "Cible unique" et "Zone".'
-- The same intro on a client where no taunt's kind can be picked, so no row carries a dropdown.
L["TAUNTS_ABILITIES_DESC_NO_CHOICE"] = "Décochez une provocation pour ne plus la suivre."
L["TAUNTS_KIND_SINGLE"] = "Cible unique"
L["TAUNTS_KIND_AOE"] = "Zone"
L["TAUNTS_KIND_DESC"] =
	'Cette provocation attire quelques monstres à la fois, elle peut donc être signalée des deux façons. "Cible unique" nomme chaque monstre pris dans "Provocations réussies" et signale ses ratés dans "Provocations ratées". "Zone" ne signale que le lancement, dans "Provocations de zone", sans les ratés.'

--------------------------------------------------------------------------------
-- Interrupts
--------------------------------------------------------------------------------

L["INTERRUPTS_SUMMARY"] = "Les interruptions stoppent un sort ennemi en pleine incantation."
L["INTERRUPTS_ENABLE"] = "Activer la surveillance des interruptions"

L["INTERRUPTS_ALERT_HEADER"] = "Interruptions réussies"
L["INTERRUPTS_ALERT_DESC"] =
	"Une incantation stoppée en cours de route. Indique qui l'a interrompue et ce qui a été interrompu."
L["INTERRUPTS_ALERT_ENABLE"] = "Signaler les interruptions réussies sur"
L["INTERRUPTS_ALERT_MINE"] = "Mes interruptions réussies"
L["INTERRUPTS_ALERT_OTHERS"] = "Interruptions réussies des autres"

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
	"Annonceur de combat pour vos propres provocations et interruptions. WoW Forever cache le reste du combat aux add-ons, c'est donc tout ce que Control Freak peut voir ici."
L["TAB_FOREVER"] = "WoW Forever"
L["FOREVER_SUMMARY"] =
	"WoW Forever cache l'essentiel du combat aux add-ons, donc ici Control Freak ne signale que vos propres provocations et interruptions. Il ne peut pas savoir si une provocation a porté, ni voir les sorts des autres."
L["FOREVER_FEATURE_OFF"] = "%s est désactivé sur la page %s."
L["FOREVER_MINE_DESC"] = "Vos propres sorts, sans ceux de votre familier."

L["FOREVER_TAUNTS_DESC"] =
	"Votre propre provocation, avec le monstre sur lequel vous l'avez utilisée. WoW Forever ne dit pas aux add-ons si elle a porté, donc chacune de vos incantations est signalée."
L["FOREVER_TAUNTS_ENABLE"] = "Signaler les provocations"
L["FOREVER_TAUNTS_MINE"] = "Mes provocations"
L["FOREVER_TAUNTS_PET"] = "Provocations de mon familier"
L["FOREVER_TAUNTS_PET_DESC"] =
	"Les sorts de votre familier : le Grondement du familier d'un chasseur, la Souffrance d'un marcheur du Vide."
L["FOREVER_AOE_DESC"] =
	"Une provocation qui attire tout ce qui l'entoure d'un coup, plutôt qu'une seule cible. Chaque incantation est signalée."

L["FOREVER_INTERRUPTS_DESC"] =
	"Une incantation que vous avez stoppée en cours de route. WoW Forever cache de quel sort il s'agissait, donc la ligne nomme votre interruption et le monstre."
L["FOREVER_INTERRUPTS_ENABLE"] = "Signaler les interruptions réussies"

L["FOREVER_TAUNTS_MINIMAP_SUMMARY"] = "Vos propres provocations, celles de votre familier et les provocations de zone."
L["FOREVER_INTERRUPTS_MINIMAP_SUMMARY"] = "Vos propres interruptions."

--------------------------------------------------------------------------------
-- Fears
--------------------------------------------------------------------------------

L["FEARS_SUMMARY"] = "Les peurs font fuir les ennemis et éparpillent un pull dans toute la salle."
L["FEARS_ENABLE"] = "Activer la surveillance des peurs"

L["FEARS_ALERT_HEADER"] = "Peurs réussies"
L["FEARS_ALERT_DESC"] =
	"Une peur qui éparpille le pull hors de portée du tank. Une peur de zone est signalée à chaque incantation, quoi qu'elle touche. Une peur sur une seule cible n'est signalée que si elle porte, car une résistance ou une immunité ne déplacent rien."
L["FEARS_ALERT_ENABLE"] = "Signaler les peurs réussies"
L["FEARS_ALERT_MINE"] = "Mes peurs réussies"
L["FEARS_ALERT_OTHERS"] = "Peurs réussies des autres"

L["FEARS_ABILITIES_DESC"] = "Décochez une peur pour ne plus la suivre."

--------------------------------------------------------------------------------
-- Incapacitated
--------------------------------------------------------------------------------

L["INCAPACITATED_SUMMARY"] =
	"Prévient votre groupe dès que vous perdez le contrôle de votre personnage, pour que quelqu'un d'autre puisse prendre le relais. Un tank apeuré et un soigneur réduit au silence sont les deux personnes qui ont le plus besoin de le signaler, et les deux qui en sont le moins capables sur le moment."
L["INCAPACITATED_ENABLE"] = "Activer la surveillance des neutralisations"

L["INCAPACITATED_HEADER"] = "Être neutralisé"
L["INCAPACITATED_DESC"] =
	"Prévient le groupe quand vous êtes étourdi, apeuré, réduit au silence ou mis hors jeu d'une autre façon : ce qui vous a touché, qui l'a lancé, combien de temps cela dure et si quelqu'un peut le dissiper."
--[[
    No trailing preposition and nothing beside it: this alert has no target
    ladder, and its "Long" threshold is a row of its own, above the two rows it
    names.
]]
L["INCAPACITATED_ALERT_ENABLE"] = "Signaler quand vous êtes neutralisé"
--[[
    The only pair of rows in the add-on that is not My and Others'. The game
    reports the player's own losses of control and nobody else's, so "whose"
    has one answer; how LONG it lasts is the question with two.

    TRANSLATORS: keep the quotes around Long in the caption. They mark it as the
    word the two rows below are named after rather than as an adjective.
]]
L["INCAPACITATED_LONG_CAPTION"] = 'Neutralisation "longue" à partir de'
L["INCAPACITATED_LONG_CAPTION_DESC"] =
	"Durée qu'une perte de contrôle doit atteindre pour compter comme longue. En dessous, elle est courte. Aucune n'est ignorée : les deux lignes ci-dessous indiquent où va chacune, et elles sont réglées par défaut sur des destinations différentes."
-- The caption's dropdown: the first reads for 1 only, the second for 2 to 10.
L["INCAPACITATED_THRESHOLD_ONE"] = "%d seconde"
L["INCAPACITATED_THRESHOLD"] = "%d secondes"
L["INCAPACITATED_SHORT"] = "Ma neutralisation courte"
L["INCAPACITATED_SHORT_DESC"] =
	"Mis hors de combat moins longtemps que la durée ci-dessus. Par défaut, cela s'affiche seulement dans votre propre fenêtre : un étourdissement dont vous êtes sorti avant que quiconque ait pu vous couvrir explique le temps de recharge global que vous venez de perdre, et ne concerne personne d'autre."
L["INCAPACITATED_LONG"] = "Ma neutralisation longue"
L["INCAPACITATED_LONG_DESC"] =
	"Mis hors de combat au moins aussi longtemps que la durée ci-dessus. Par défaut, cela est annoncé en groupe et affiché en raid : c'est le cas où quelqu'un d'autre a le temps d'agir, et vous êtes la seule personne à ne pas pouvoir le dire. Un effet sans aucune durée, comme un Contrôle mental, compte comme une neutralisation longue."

L["INCAPACITATED_EFFECTS_HEADER"] = "Effets inclus"
L["INCAPACITATED_EFFECTS_DESC"] = "Décochez un effet pour ne plus le signaler."

L["INCAPACITATED_STUN"] = "Inclure les étourdissements"
L["INCAPACITATED_STUN_DESC"] = "Perte totale de contrôle, sur place. Le sommeil compte comme un étourdissement."
L["INCAPACITATED_FEAR"] = "Inclure les peurs"
L["INCAPACITATED_FEAR_DESC"] = "Perte totale de contrôle, en courant au hasard. L'ennemi vous suit."
L["INCAPACITATED_CHARM"] = "Inclure le contrôle mental"
L["INCAPACITATED_CHARM_DESC"] =
	"Entièrement sous le contrôle de quelqu'un d'autre. En général le pire de cette liste, et le plus souvent sans limite de durée."
L["INCAPACITATED_CONFUSE"] = "Inclure la désorientation"
L["INCAPACITATED_CONFUSE_DESC"] = "Perte totale de contrôle, en marchant au hasard."
L["INCAPACITATED_SILENCE"] = "Inclure les silences"
L["INCAPACITATED_SILENCE_DESC"] =
	"Impossible de lancer des sorts. La provocation d'un druide ou d'un paladin est un sort : c'est donc une provocation qui ne viendra pas."
L["INCAPACITATED_PACIFY"] = "Inclure les pacifications"
L["INCAPACITATED_PACIFY_DESC"] = "Impossible d'attaquer, mais les sorts fonctionnent encore."
L["INCAPACITATED_SCHOOL_INTERRUPT"] = "Inclure les verrouillages de sorts"
L["INCAPACITATED_SCHOOL_INTERRUPT_DESC"] =
	"Impossible de lancer les sorts d'une école. Utile si vous provoquez avec un sort, car un druide ou un paladin verrouillé en Nature ou en Sacré n'a plus de provocation."
L["INCAPACITATED_ROOT"] = "Inclure les immobilisations"
L["INCAPACITATED_ROOT_DESC"] =
	"Impossible de bouger. Un tank immobilisé a toujours son bouton de provocation, l'ennemi ne va donc nulle part."
L["INCAPACITATED_DISARM"] = "Inclure les désarmements"
L["INCAPACITATED_DISARM_DESC"] =
	"Impossible d'attaquer avec ses armes. Comme pour les immobilisations, le bouton de provocation fonctionne toujours."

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
	"Soyez prévenu dès qu'un tank de votre groupe meurt. C'est la seule mort qui change ce que tous les autres doivent faire ensuite, et quarante portraits de raid sont le pire endroit pour s'en apercevoir."
L["TANK_DEATHS_ENABLE"] = "Activer la surveillance des morts de tank"

L["TANK_DEATHS_ALERT_HEADER"] = "Morts de tank"
L["TANK_DEATHS_ALERT_DESC"] =
	"En raid, ne compte que les joueurs désignés tank principal, vous compris, et un rôle de la recherche de groupe n'y compte pour rien. En groupe, compte quiconque a sélectionné le rôle Tank dans la recherche de groupe. Un tank qui n'a ni l'un ni l'autre meurt sans être signalé."
L["TANK_DEATHS_ALERT_ENABLE"] = "Signaler les morts de tank"
L["TANK_DEATHS_ALERT_MINE"] = "Ma mort"
L["TANK_DEATHS_ALERT_MINE_DESC"] = "Votre propre mort lorsque vous tankez."
L["TANK_DEATHS_ALERT_OTHERS"] = "Morts de tank des autres"
L["TANK_DEATHS_ALERT_OTHERS_DESC"] = "La mort de tout autre membre de votre groupe qui tanke."

L["TANK_DEATHS_CLASS_HEADER"] = "Morts par classe"
L["TANK_DEATHS_CLASS_DESC"] = "Toutes les autres morts, par classe, pour celles que vous voulez suivre."
L["TANK_DEATHS_CLASS_ROW_DESC"] = "Signale la mort d'un %s de votre groupe."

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
	"Recevez une alerte quand d'autres joueurs de votre classe utilisent leurs capacités à temps de recharge, pour pouvoir céder à la pression sociale."
L["PEER_PRESSURE_ENABLE"] = "Activer la pression sociale"

L["PEER_PRESSURE_ALERT_HEADER"] = "Temps de recharge"
L["PEER_PRESSURE_ALERT_DESC"] =
	"Une capacité à temps de recharge utilisée par un joueur de votre classe dans votre groupe : le signal pour utiliser la vôtre. Seule votre propre classe est signalée, et Capacités suivies choisit lesquelles comptent."
L["PEER_PRESSURE_ALERT_ENABLE"] = "Signaler les temps de recharge"
L["PEER_PRESSURE_ALERT_MINE"] = "Mes temps de recharge"
L["PEER_PRESSURE_ALERT_MINE_DESC"] = "Vos propres capacités à temps de recharge suivies."
L["PEER_PRESSURE_ALERT_OTHERS"] = "Temps de recharge des autres"
L["PEER_PRESSURE_ALERT_OTHERS_DESC"] =
	"Une capacité à temps de recharge suivie utilisée par tout autre joueur de votre classe dans votre groupe."

L["PEER_PRESSURE_ABILITIES_DESC"] =
	"Décochez une capacité à temps de recharge pour ne plus la suivre. Seules celles de votre propre classe sont signalées."

--------------------------------------------------------------------------------
-- Bad Mages
--------------------------------------------------------------------------------

L["BAD_MAGES_SUMMARY"] = "Des mages qui font quelque chose qui fige un pull hors de portée du tank."
L["BAD_MAGES_ENABLE"] = "Activer la surveillance des vilains mages"

L["BAD_MAGES_ALERT_HEADER"] = "Novas"
L["BAD_MAGES_ALERT_DESC"] = "Signale une Nova de givre, qui gèle un pull sur place, hors de portée du tank."
L["BAD_MAGES_ALERT_ENABLE"] = "Signaler les novas"
L["BAD_MAGES_ALERT_MINE"] = "Mes novas"
L["BAD_MAGES_ALERT_OTHERS"] = "Novas des autres"
L["BAD_MAGES_WHISPER_ENABLE"] = "Chuchoter au mage"
L["BAD_MAGES_WHISPER_ENABLE_DESC"] =
	"Envoie au mage un mot lui demandant de garder Nova de givre pour les urgences. Un seul message est envoyé, même si plusieurs personnes de votre groupe utilisent Control Freak."
L["BAD_MAGES_COOLDOWN_DESC"] =
	"Durée pendant laquelle un même mage n'est plus signalé après avoir déclenché une alerte de nova. Cela couvre l'affichage, le son, l'annonce et le chuchotement, pour qu'un mage qui lance une nova à chaque pull ne remplisse pas votre fenêtre."

--------------------------------------------------------------------------------
-- Bad Parry Monkeys
--------------------------------------------------------------------------------

L["BAD_PARRY_MONKEYS_SUMMARY"] =
	"Des joueurs qui ne tankent pas, se tiennent devant un boss et se font parer. Chaque parade accélère le prochain coup du boss sur le tank."
L["BAD_PARRY_MONKEYS_ENABLE"] = "Activer la surveillance des singes à parades"

L["BAD_PARRY_MONKEYS_ALERT_HEADER"] = "Parades"
L["BAD_PARRY_MONKEYS_ALERT_DESC"] =
	"Quelqu'un qui se fait parer par un ennemi qu'il ne tanke pas se tient devant lui. Chaque parade accélère le prochain coup de cet ennemi sur celui qui le tient."
L["BAD_PARRY_MONKEYS_ALERT_ENABLE"] = "Signaler les parades sur"
L["BAD_PARRY_MONKEYS_ALERT_MINE"] = "Mes parades"
L["BAD_PARRY_MONKEYS_ALERT_MINE_DESC"] = "Un ennemi qui pare vos attaques."
L["BAD_PARRY_MONKEYS_ALERT_OTHERS"] = "Parades des autres"
L["BAD_PARRY_MONKEYS_ALERT_OTHERS_DESC"] = "Un ennemi qui pare les attaques de tout autre membre de votre groupe."
L["BAD_PARRY_MONKEYS_IGNORE_TANKS"] = "Ignorer les tanks"
L["BAD_PARRY_MONKEYS_IGNORE_TANKS_DESC"] =
	"Reste silencieux quand le joueur dont l'attaque a été parée est un tank : désigné tank principal en raid, ou avec le rôle Tank sélectionné dans la recherche de groupe en groupe. Un second tank se tient devant le boss pour un échange de provocation, et ce n'est pas une erreur qui mérite un chuchotement. Vos propres parades sont toujours signalées."
L["BAD_PARRY_MONKEYS_IGNORE_PETS"] = "Ignorer les familiers"
L["BAD_PARRY_MONKEYS_IGNORE_PETS_DESC"] =
	"Reste silencieux quand celui qui se fait parer est un familier, le vôtre compris. Un familier se tient là où son maître l'a envoyé, et une ligne qui nomme le familier ne donne rien à faire à personne dans le groupe. Aucun chuchotement n'est envoyé pour un familier, quoi qu'il en soit."
L["BAD_PARRY_MONKEYS_WHISPER"] = "Chuchoter au fautif"
L["BAD_PARRY_MONKEYS_WHISPER_DESC"] =
	"Envoie au fautif un mot lui demandant de se placer derrière l'ennemi. Un seul message est envoyé, même si plusieurs personnes de votre groupe utilisent Control Freak."
L["BAD_PARRY_MONKEYS_COOLDOWN_DESC"] =
	"Durée pendant laquelle un même fautif n'est plus signalé après avoir déclenché un avertissement de parade. Cela couvre l'affichage, le son, l'annonce et le chuchotement, car quelqu'un qui n'a pas encore bougé n'a pas besoin qu'on le lui répète à chaque coup."

--[[
    Parry Monkey, the section under Parries: the player owning up to their own
    parries, with a running count, every so often. TRANSLATORS: the message is
    the player's own words, so its default is a line a player would say about
    themselves.
]]
L["BAD_PARRY_MONKEYS_MONKEY_HEADER"] = "Singe à parades"
L["BAD_PARRY_MONKEYS_MONKEY_DESC"] =
	"Avouez-le quand un boss de raid que vous ne tankez pas vous pare, avec le compte de toutes les parades depuis que vous avez rejoint le groupe de raid. Chaque parade compte, et le temps de recharge ci-dessous décide à quelle fréquence vous le dites."
L["BAD_PARRY_MONKEYS_MONKEY_ENABLE"] = "Signaler le singe à parades"
L["BAD_PARRY_MONKEYS_MONKEY_MINE"] = "Mes aveux"
L["BAD_PARRY_MONKEYS_MONKEY_MINE_DESC"] = "Vos propres parades, avec vos propres mots."
L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE"] = "Message"
L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE_DESC"] =
	"Ce que disent vos aveux. Le compte vient après, et repart de zéro chaque fois que vous rejoignez un groupe de raid."
L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE_DEFAULT"] = "Je suis un vilain singe à parades !"
L["BAD_PARRY_MONKEYS_MONKEY_COOLDOWN"] = "Temps de recharge"
L["BAD_PARRY_MONKEYS_MONKEY_COOLDOWN_DESC"] =
	"Durée pendant laquelle vous restez silencieux après des aveux. Les parades entre-temps comptent quand même, les aveux suivants portent donc le total complet."

--------------------------------------------------------------------------------
-- Bad Pets
--------------------------------------------------------------------------------

L["BAD_PETS_SUMMARY"] =
	"Familiers de chasseur et de démoniste dont les capacités de menace sont restées en lancement automatique."
L["BAD_PETS_ENABLE"] = "Activer la surveillance des vilains familiers"

L["BAD_PETS_ALERT_HEADER"] = "Provocations de familier"
L["BAD_PETS_ALERT_DESC"] =
	"Un familier qui arrache l'ennemi au tank parce que son lancement automatique est resté activé, généralement sans que son maître s'en aperçoive."
L["BAD_PETS_ALERT_ENABLE"] = "Signaler les provocations de familier sur"
L["BAD_PETS_ALERT_MINE"] = "Provocations de mon familier"
L["BAD_PETS_ALERT_OTHERS"] = "Provocations des familiers des autres"
-- Check My Pet When I Enter a Dungeon, on the Bad Pets tab and the WoW Forever page.
L["PET_CHECK"] = "Vérifier mon familier en entrant dans un donjon"
L["PET_CHECK_DESCRIPTION"] =
	"Quand vous entrez dans un donjon ou un raid avec un familier dont la provocation est en lancement automatique, un rappel s'affiche pour vous. Personne d'autre ne le voit."
-- Printed to the player alone. TRANSLATORS: %s is the pet's name, then the taunt's spell link.
L["PET_CHECK_LINE"] =
	"Votre familier %s a %s en lancement automatique. Faites un clic droit dessus dans votre barre de familier pour le couper."
L["BAD_PETS_WHISPER_ENABLE"] = "Chuchoter au maître du familier"
L["BAD_PETS_WHISPER_ENABLE_DESC"] =
	"Envoie au maître du familier un mot expliquant comment couper le lancement automatique. Un seul message est envoyé, même si plusieurs personnes de votre groupe utilisent Control Freak."
L["BAD_PETS_COOLDOWN_DESC"] =
	"Durée pendant laquelle un même familier n'est plus signalé après avoir déclenché une alerte. Cela couvre l'affichage, le son, l'annonce et le chuchotement, pour qu'un familier resté en lancement automatique ne remplisse pas votre fenêtre et que son maître ne reçoive pas un nouveau chuchotement toutes les quelques secondes."

L["BAD_PETS_ABILITIES_DESC"] = "Décochez une capacité de familier pour ne plus la suivre."

--------------------------------------------------------------------------------
-- Bad Priests
--------------------------------------------------------------------------------

L["BAD_PRIESTS_SUMMARY"] = "Des soigneurs qui font plus de mal que de bien au tank."
-- Shown only on a client whose data has no Power Word: Shield row, which among the shipped ones is Season of Discovery's.
L["BAD_PRIESTS_DISCOVERY_STATUS"] =
	"La Saison de la Découverte ne signale jamais de mauvais bouclier : la rune Force d'âme rend leur rage aux tanks, et aucun add-on ne peut voir les runes d'un autre joueur."
L["BAD_PRIESTS_ENABLE"] = "Activer la surveillance des vilains prêtres"

L["BAD_PRIESTS_HEADER"] = "Mauvais boucliers"
L["BAD_PRIESTS_DESC"] =
	"Signale un Mot de pouvoir : Bouclier posé sur un druide ou un guerrier en train de tanker. La rage vient des dégâts subis, et les dégâts absorbés par un bouclier n'en génèrent aucune : un bouclier bien intentionné prive donc le tank de la rage qui lui sert à tenir la menace. Un bouclier avant le pull, sur un tank qui n'est pas encore en combat, est ignoré."
L["BAD_PRIESTS_ALERT_ENABLE"] = "Signaler les mauvais boucliers"
L["BAD_PRIESTS_HEALTH_DESC"] =
	"Jusqu'où la vie du tank doit descendre avant qu'un bouclier cesse d'être une erreur. Un bouclier sur quelqu'un sur le point de mourir est le bon réflexe, l'avertissement se tait donc en dessous du niveau choisi ici. Choisissez \"Toujours\" pour être averti de chaque bouclier."
L["BAD_PRIESTS_HEALTH_ALWAYS"] = "Toujours"
L["BAD_PRIESTS_HEALTH_EXCEPT"] = "Sauf sous %d %% de vie"
-- The one row: the report is about somebody else's cast, so it is not "My" anything.
L["BAD_PRIESTS_REPORT"] = "Avertissements de mauvais bouclier"
L["BAD_PRIESTS_REPORT_DESC"] =
	"Quelqu'un qui pose un bouclier sur un tank à rage. Il n'y a pas ici une ligne pour vous et une pour les autres : le sort est celui du soigneur et le problème, celui du tank."
L["BAD_PRIESTS_SELF_ONLY"] = "Quand vous tankez en druide ou guerrier"
L["BAD_PRIESTS_SELF_ONLY_DESC"] =
	"N'avertit que des boucliers posés sur vous, et seulement quand vous êtes un druide ou un guerrier en train de tanker. Désactivez cette option pour être averti d'un bouclier posé sur n'importe quel membre de votre groupe qui tanke avec l'une de ces classes."
L["BAD_PRIESTS_WHISPER"] = "Chuchoter au lanceur"
L["BAD_PRIESTS_WHISPER_DESC"] =
	"Envoie à celui qui a posé le bouclier un mot expliquant pourquoi il est nuisible. Un seul message est envoyé, même si plusieurs personnes de votre groupe utilisent Control Freak."
L["BAD_PRIESTS_COOLDOWN_DESC"] =
	"Durée pendant laquelle un même lanceur n'est plus signalé après avoir déclenché un avertissement de bouclier. Cela couvre l'affichage, le son, l'annonce et le chuchotement, car un soigneur qui pose ses boucliers à chaque recharge ne doit pas remplir votre fenêtre."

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
	"Cette fonction est encore en bêta, elle est donc désactivée par défaut. Ouvertures ratées et Affaiblissements d'armure ont chacun leur propre page sous Outils de tank."
L["TANKING_TOOLS_ENABLE"] = "Activer les outils de tank"
L["TANKING_TOOLS_MINIMAP_SUMMARY"] = "Ouvertures ratées et affaiblissements d'armure."

L["TANKING_TOOLS_COLD_OPENER_HEADER"] = "Ouvertures ratées"
L["TANKING_TOOLS_COLD_OPENER_DESC"] =
	"Signale vos propres attaques d'ouverture qui n'ont pas porté : un raté, une esquive, une parade, un blocage, une résistance ou une immunité dans les premières secondes d'un pull. De la menace qui n'a jamais existé, au moment où elle compte le plus."
L["TANKING_TOOLS_COLD_OPENER_ENABLE"] = "Signaler les ouvertures ratées sur"
L["TANKING_TOOLS_COLD_OPENER_MINE"] = "Mes ouvertures ratées"
L["TANKING_TOOLS_COLD_OPENER_MINE_DESC"] = "Vos propres capacités d'ouverture qui n'ont pas porté."
-- The caption before the window dropdown: "Within [10 Seconds of the Pull]".
L["TANKING_TOOLS_COLD_OPENER_WITHIN"] = "Dans les"
L["TANKING_TOOLS_COLD_OPENER_WINDOW"] = "%d secondes du pull"
L["TANKING_TOOLS_COLD_OPENER_WINDOW_DESC"] =
	"Combien de temps après le début d'un pull une capacité évitée compte encore. Le chrono démarre la première fois que Control Freak voit cet ennemi, et seules les capacités comptent : une attaque automatique rate bien trop souvent pour faire l'événement."

L["TANKING_TOOLS_ARMOR_HEADER"] = "Affaiblissements d'armure"
L["TANKING_TOOLS_ARMOR_DESC"] =
	"Indique combien de temps le groupe a mis pour réduire l'armure d'une cible : cinq Fracasser armure ou un Exposer l'armure de voleur. Cochez l'une des lignes Inclure ci-dessous et le rapport attendra aussi cet affaiblissement, mais seulement si quelqu'un du groupe peut réellement le lancer."
L["TANKING_TOOLS_ARMOR_ENABLE"] = "Signaler les affaiblissements d'armure sur"
-- The one row: the report is the group's, so it is not "My" anything.
L["TANKING_TOOLS_ARMOR_REPORT"] = "Rapports d'affaiblissement d'armure"
L["TANKING_TOOLS_ARMOR_REPORT_DESC"] =
	"Le groupe qui réduit l'armure d'une cible. Il n'y a pas ici une ligne pour vous et une pour les autres : c'est le travail du groupe, qui vous est rapporté."
L["TANKING_TOOLS_ARMOR_FAERIE_FIRE"] = "Inclure Lucioles"
L["TANKING_TOOLS_ARMOR_FAERIE_FIRE_DESC"] =
	"Attend Lucioles avant de faire le rapport, quelle que soit la forme sous laquelle le druide le lance. Ignoré s'il n'y a aucun druide dans le groupe."
L["TANKING_TOOLS_ARMOR_RECKLESSNESS"] = "Inclure Malédiction de témérité"
L["TANKING_TOOLS_ARMOR_RECKLESSNESS_DESC"] =
	"Attend Malédiction de témérité avant de faire le rapport. Ignoré s'il n'y a aucun démoniste dans le groupe."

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
L["MESSAGE_LANGUAGE"] = "Envoyer les messages en"
L["MESSAGE_LANGUAGE_DESCRIPTION"] =
	"La langue que lisent les autres joueurs : chaque chuchotement envoyé par Control Freak, et chaque ligne qu'il annonce à votre groupe ou votre raid. Votre propre fenêtre reste dans la langue de votre jeu, et les noms de sorts des liens viennent de votre jeu, donc ils restent tels quels."
L["MESSAGE_CAPTION"] = "Chuchotement"
L["MESSAGE_CAPTION_DESCRIPTION"] = "Ce que dit le chuchotement. Laissez-le vide pour ne rien envoyer."
L["MESSAGE_SIGN_DESCRIPTION"] =
	"Ajouté à chaque message envoyé par Control Freak, pour que le lecteur sache d'où il vient. Il ne fait pas partie de la zone de texte, donc il ne peut pas être effacé."
L["MESSAGE_RESET_DESCRIPTION"] = "Remet le texte par défaut de cette langue."
L["MESSAGE_TOKENS"] = "Balises :"
L["MESSAGE_TOKEN_NOVA_NAME"] = "le nom du mage"
L["MESSAGE_TOKEN_NOVA_SPELL"] = "la nova"
L["MESSAGE_TOKEN_PARRY_NAME"] = "le nom du coupable"
L["MESSAGE_TOKEN_PARRY_TARGET"] = "le monstre devant lequel il se tient"
L["MESSAGE_TOKEN_PET_NAME"] = "le nom du maître"
L["MESSAGE_TOKEN_PET_PET"] = "le nom du familier"
L["MESSAGE_TOKEN_PET_SPELL"] = "la capacité"
L["MESSAGE_TOKEN_PET_TARGET"] = "le monstre touché, ou tout ce qui l'entoure"
L["MESSAGE_TOKEN_SHIELD_NAME"] = "le nom du lanceur"
L["MESSAGE_TOKEN_SHIELD_SPELL"] = "le bouclier"
L["MESSAGE_TOKEN_SHIELD_TANK"] = "le tank qui l'a reçu"
L["MESSAGE_TOO_LONG"] =
	"Trop long pour être envoyé : le texte par défaut part à la place, et ce que vous avez écrit est conservé."
L["MESSAGE_SEND_TEST"] = "M'envoyer un test"
L["MESSAGE_SEND_TEST_DESCRIPTION"] = "Vous chuchote ce message, pour que vous le voyiez comme l'autre joueur le verra."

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
L["UNKNOWN_SOURCE"] = "Quelqu'un"
L["UNKNOWN_CASTER"] = "source inconnue"
L["UNKNOWN_TARGET"] = "une cible inconnue"
L["UNKNOWN_SPELL"] = "un sort inconnu"

L["TAUNT_SUCCESS"] = "Provocation ! %s a utilisé %s sur %s."
L["TAUNT_AOE"] = "Provocation de zone ! %s a utilisé %s."
L["TAUNT_MISSED"] = "Provocation ratée ! %s a utilisé %s sur %s et a raté."
L["TAUNT_RESISTED"] = "Provocation ratée ! %s a utilisé %s sur %s, qui a résisté."
--[[
    The one failure format that leads with the MOB rather than the taunter,
    because the immunity is the news and the other three formats have no news
    beyond "it did not land".

    TRANSLATORS: %s is, in order: mob, taunter, taunt. This is the ONLY taunt
    format whose first %s is not the player who cast it.
]]
L["TAUNT_IMMUNE"] = "Provocation ratée ! %s est insensible : %s a utilisé %s."
L["TAUNT_FAILED"] = "Provocation ratée ! %s a utilisé %s sur %s, en vain."
L["INTERRUPT"] = "Interruption ! %s a utilisé %s sur %s et a interrompu %s."
--[[
    WoW Forever's lines. The game hides which spell an interrupt stopped, so
    "a cast" stands where INTERRUPT names it. The _NO_TARGET pair is for a mob
    whose name the game hid; those print to the player alone.

    TRANSLATORS: %s is, in order: player, spell, [mob].
]]
L["FOREVER_TAUNT_NO_TARGET"] = "Provocation ! %s a utilisé %s."
L["FOREVER_INTERRUPT"] = "Interruption ! %s a utilisé %s sur %s et a interrompu une incantation."
L["FOREVER_INTERRUPT_NO_TARGET"] = "Interruption ! %s a utilisé %s et a interrompu une incantation."

L["FEAR_SUCCESS"] = "Peur ! %s a utilisé %s sur %s."
L["FEAR_AOE"] = "Peur de zone ! %s a utilisé %s."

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
L["INCAPACITATED"] = "%s neutralisé pendant %s ! %s subit %s (%s) de %s."
L["INCAPACITATED_PLAIN"] = "%s neutralisé pendant %s ! %s subit %s de %s."
L["INCAPACITATED_INDEFINITE"] = "%s neutralisé ! %s subit %s (%s) de %s."
L["INCAPACITATED_PLAIN_INDEFINITE"] = "%s neutralisé ! %s subit %s de %s."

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
L["INCAPACITATED_ROLE_HEALER"] = "Soigneur"

--[[
    The length, as its own phrase rather than a bare number with "seconds" in the
    format, so the singular does not need two more formats beside the four
    above. Always a whole number: the handler rounds UP, because a fear reported
    as 5.9 promises a taunt back sooner than it is coming.

    TRANSLATORS: the handler reads exactly these two, the first for 1 and the
    second for every other count, so a language with more number forms words
    the second to read for any count. An abbreviated unit does.
]]
L["INCAPACITATED_SECOND"] = "%d seconde"
L["INCAPACITATED_SECONDS"] = "%d secondes"

--[[
    The four debuff types a player can take off. They name the class that can
    help -- Magic is a priest or paladin, Curse a mage or druid -- so they are
    the half of the line a tank cannot act on alone.

    TRANSLATORS: use the client's own words for these, the ones on the debuff
    tooltips, not a literal translation of the English.
]]
L["DISPEL_MAGIC"] = "Magie"
L["DISPEL_CURSE"] = "Malédiction"
L["DISPEL_DISEASE"] = "Maladie"
L["DISPEL_POISON"] = "Poison"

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
L["TANK_DEATHS_TANK_LINE"] = "Tank à terre ! %s vient de mourir."
L["TANK_DEATHS_CLASS_LINE"] = "%s à terre ! %s vient de mourir."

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
L["SHIELD_WARNING"] = "Mauvais bouclier ! %s a lancé %s sur %s."

L["BAD_PET"] = "Vilain familier ! Le familier de %s, %s, a utilisé %s sur %s."
L["BAD_PET_AOE"] = "Vilain familier ! Le familier de %s, %s, a utilisé %s."
L["BAD_PET_UNKNOWN_OWNER"] = "Vilain familier ! %s a utilisé %s sur %s."
L["BAD_PET_UNKNOWN_OWNER_AOE"] = "Vilain familier ! %s a utilisé %s."

L["COLD_OPENER_MISS"] = "Attention ! %s a lancé %s et a raté %s."
L["COLD_OPENER_DODGE"] = "Attention ! %s a lancé %s et %s a esquivé."
L["COLD_OPENER_PARRY"] = "Attention ! %s a lancé %s et %s a paré."
L["COLD_OPENER_BLOCK"] = "Attention ! %s a lancé %s et %s a bloqué."
L["COLD_OPENER_IMMUNE"] = "Attention ! %s a lancé %s et %s y est insensible."
L["COLD_OPENER_RESIST"] = "Attention ! %s a lancé %s et %s a résisté."

L["ARMOR_REPORT"] = "Armure réduite ! %s : vulnérable en %s s."

L["PARRY_WARNING"] = "Hâte de parade ! %s se tient devant %s."
-- Parry Monkey's line. TRANSLATORS: %s is the player's own message, %d the count since joining the raid group.
L["PARRY_CONFESSION"] = "%s (x%d)"

L["NOVA"] = "Nova ! %s a utilisé %s sur %s."
L["NOVA_AOE"] = "Nova de zone ! %s a utilisé %s."

--[[
    Opens on a bang naming the news, like every other alert line.

    TRANSLATORS: %s in PEER_PRESSURE_TARGET is, in order: caster, spell, and
    the friendly player it was cast on. The target is a player, never a mob.
]]
L["PEER_PRESSURE"] = "Pression sociale ! %s a utilisé %s."
L["PEER_PRESSURE_TARGET"] = "Pression sociale ! %s a utilisé %s sur %s."

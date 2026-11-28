local L = LibStub("AceLocale-3.0"):NewLocale("ControlFreak", "ruRU")
if not L then
	return
end

--------------------------------------------------------------------------------
-- Identity
--------------------------------------------------------------------------------

L["ADDON_TITLE"] = "Control Freak"
L["ADDON_SHORT_NAME"] = "Control Freak"
L["OPTIONS_DESCRIPTION"] =
	"Боевой глашатай: сообщает о провокациях, прерываниях, страхе, смертях танка, плохих питомцах, парированиях, снижении брони и других критических событиях боя. Отслеживайте, кто спровоцировал, что не сработало, кто прервал заклинание и что произошло, с помощью настраиваемых оповещений."

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"Версия %s. Настройки (включая возможность отключить это сообщение) находятся в разделе Настройки > Модификации > Control Freak. Нравится этот аддон? Расскажите о нём другу, добавьте его в избранное на CurseForge или поставьте ему звезду на GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] =
	"В целях безопасности окно настроек нельзя открыть в бою."

--------------------------------------------------------------------------------
-- General Panel
--------------------------------------------------------------------------------

L["ENABLE_WELCOME_MESSAGE"] = "Включить приветствие"
L["ENABLE_WELCOME_MESSAGE_DESC"] =
	"Показывать приветствие Control Freak при входе в игру."
L["ENABLE_MINIMAP_BUTTON"] = "Включить кнопку на миникарте"
L["ENABLE_MINIMAP_BUTTON_DESC"] = "Показывать кнопку Control Freak на вашей миникарте."

L["OPTIONS_MASTER_SWITCH_HEADER"] = "Главный переключатель"
L["OPTIONS_FEATURES_HEADER"] = "Функции"
-- Each group's name, its switch's caption (on the root panel's Features and its own page), and that switch's tooltip, whose %s is the group's own name, then each group's page summary. The group page's other switches read each tab's own name (TAB_*).
L["OPTIONS_MONITORING_LABEL"] = "Отслеживание"
L["OPTIONS_NAUGHTY_LIST_LABEL"] = "Чёрный список"
L["OPTIONS_ENABLE_MONITORING"] = "Включить отслеживание"
L["OPTIONS_ENABLE_NAUGHTY_LIST"] = "Включить чёрный список"
L["OPTIONS_GROUP_ENABLE_DESC"] =
	'Выключает разом всё, что находится в разделе "%s", или включает обратно. У каждой функции остаётся свой переключатель, так что после повторного включения всё вернётся как было.'
L["OPTIONS_MONITORING_SUMMARY"] =
	'Что произошло в бою: провокации, прерывания, страх, потеря контроля над персонажем, смерти танков и кулдауны игрока вашего класса. Если выключить "Отслеживание", замолчат сразу все шесть, а у каждой функции останется свой переключатель.'
L["OPTIONS_NAUGHTY_LIST_SUMMARY"] =
	'Кто-то в группе усложняет танку работу: кольцо мага, не-танк, чьи удары парирует босс, питомец с включённой провокацией, щит жреца на танке, которому нужна ярость. Если выключить "Чёрный список", замолчат сразу все четыре, а у каждой функции останется свой переключатель.'

L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/freak"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Открывает окно настроек этого аддона."

--[[
    The add-on's own switch. KILL_SWITCH names it in the status line a silenced
    page opens on, naming its REACH rather than the act of throwing it.
    KILL_SWITCH_ENABLE captions it under the General panel's Master Switch
    header, and KILL_SWITCH_ENABLE_DESC is that switch's tooltip.
]]
L["KILL_SWITCH"] = "Все оповещения"
L["KILL_SWITCH_ENABLE"] = "Включить Control Freak"
L["KILL_SWITCH_ENABLE_DESC"] = "Включает или выключает все оповещения Control Freak."

--------------------------------------------------------------------------------
-- Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Помогите Control Freak поднять уровень"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Этот аддон создали игроки, которые любят эту игру и хотят сделать её как можно интереснее для всех. Мы никогда не будем просить пожертвований. Для нас настоящая награда в том, что наша работа делает игру для вас чуточку лучше. Если это так, мы будем рады об этом услышать!"
L["OPTIONS_LEVEL_UP_WAYS"] =
	"Вот несколько способов помочь нам рассказать об аддоне большему числу игроков."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Поделитесь отзывом: нашли ошибку или есть идея? Сообщите нам в Discord. Ваши отзывы помогают нам улучшать аддон, а пул-реквесты всегда приветствуются."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Расскажите другу: знаете кого-то, кому может понравиться этот аддон? Расскажите о нём. Сарафанное радио помогает большему числу игроков находить отличные аддоны."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	'• Избранное на CurseForge: откройте ссылку на CurseForge ниже, войдите в аккаунт и нажмите на звезду под кнопкой "Download". Избранное помогает большему числу игроков находить аддон.'
L["OPTIONS_LEVEL_UP_GITHUB"] =
	'• Звезда на GitHub: откройте ссылку на GitHub ниже, войдите в аккаунт и нажмите "Star" в правом верхнем углу. Звёзды помогают проекту получить доступ к большему числу бесплатных инструментов для разработчиков.'
L["OPTIONS_LEVEL_UP_THANKS"] = "Спасибо, что выбрали Control Freak!"

L["OPTIONS_FEEDBACK"] = "Отзывы и поддержка"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Ссылки для отзывов и поддержки"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] =
	"Чтобы скопировать ссылку, щёлкните по её полю, затем нажмите Ctrl+A и Ctrl+C."
L["OPTIONS_VERSION"] = "Версия %s"

--------------------------------------------------------------------------------
-- Mini-map Button
--------------------------------------------------------------------------------

-- The menu kit's words (Features/Menu-Kit.lua), under the same keys in every add-on that draws one.
L["MENU_ON"] = "Вкл."
L["MENU_OFF"] = "Выкл."
L["MENU_TOGGLE"] = "Переключить"
L["MENU_MORE"] = "Еще: %d"
L["MENU_MORE_FEATURES"] = "Другие функции"
L["MENU_FEATURE_COUNT_ON"] = "Вкл.: %d"
L["MENU_FEATURE_COUNT_OFF"] = "Выкл.: %d"
L["MENU_OPTIONS"] = "Настройки Control Freak"
--[[
    Each block's summary names everything its switch reaches, to show a player
    what there is to turn on. TRANSLATORS: keep each to two lines in the
    menu. TANKING_TOOLS_MINIMAP_SUMMARY, the third, sits with its tab below.
]]
L["MONITORING_MINIMAP_SUMMARY"] =
	"Провокации, прерывания, страх, потеря контроля, смерти танков и групповое давление."
L["NAUGHTY_LIST_MINIMAP_SUMMARY"] =
	"Кольца льда, парируемые мартышки, питомцы с провокацией и щиты на танках с яростью."
-- The gray note under All Alerts in the menu while it's off, in place of the blocks it silences.
L["MINIMAP_ALL_ALERTS_OFF"] =
	'"Все оповещения" выключены, так что ничего не срабатывает.'

--------------------------------------------------------------------------------
-- Feature Tabs
--------------------------------------------------------------------------------

-- In tab order.
L["TAB_TAUNTS"] = "Провокации"
L["TAB_INTERRUPTS"] = "Прерывания"
L["TAB_FEARS"] = "Страх"
L["TAB_INCAPACITATED"] = "Потеря контроля"
L["TAB_TANK_DEATHS"] = "Смерти танка"
L["TAB_PEER_PRESSURE"] = "Групповое давление"
L["TAB_BAD_MAGES"] = "Плохие маги"
L["TAB_BAD_PARRY_MONKEYS"] = "Плохие мартышки"
L["TAB_BAD_PETS"] = "Плохие питомцы"
L["TAB_BAD_PRIESTS"] = "Плохие жрецы"
L["TAB_TANKING_TOOLS"] = "Инструменты танка"

--------------------------------------------------------------------------------
-- Feature Scope
--------------------------------------------------------------------------------

L["SCOPE_ENABLE_DESC"] = "Включает или выключает эту функцию."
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
L["SCOPE_ROLE_TANK"] = "Как танк"
L["SCOPE_ROLE_HEALER"] = "Как лекарь"
L["SCOPE_ROLE_TANK_HEALER"] = "Как танк или лекарь"
L["SCOPE_ROLE_ALWAYS"] = "Всегда"
L["SCOPE_ROLE_DESC"] =
	'Какую роль вы должны занимать, чтобы эта функция вообще что-то говорила. Танком вы считаетесь, если в рейде вы назначены главным танком или если в группе выбрали роль танка в поиске группы. В рейде роль танка ничего не значит. Лекарем вы считаетесь только тогда, когда выбрали роль лекаря в поиске группы, так как рейдового назначения для лечения нет. Вариант "Всегда" снимает этот вопрос: функция срабатывает при любой вашей роли.'
L["SCOPE_GROUP_HAS_TANK"] = "Когда в группе есть танк"
L["SCOPE_GROUP_HAS_TANK_DESC"] =
	"Срабатывает, только пока кто-то в вашей группе танкует и ещё жив. В рейде это значит назначенный главный танк, поэтому для Control Freak рейд без назначенного главного танка остаётся без танка. Павший танк приравнивается к отсутствию танка: именно тогда и полезно, что угрозу держит кто-то другой."
L["SCOPE_INSTANCE_ONLY"] = "В подземельях и рейдах"
L["SCOPE_INSTANCE_ONLY_DESC"] = "Срабатывает только в подземельях и рейдах."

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
L["STATUS_OFF"] = "выключено"
L["STATUS_ALL_ALERTS_OFF"] =
	'%s: %s, поэтому на этой странице ничего не срабатывает. Переключатель "%s" находится на странице "%s".'
L["STATUS_FEATURE_OFF"] =
	'%s: %s, поэтому на этой странице ничего не срабатывает. Переключатель находится на странице "%s".'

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
L["ALERT_SECTION_ENABLE_DESC"] = "Включает или выключает это оповещение."
L["ALERT_SOUND"] = "Воспроизводить звук"
L["ALERT_SOUND_DESC"] =
	"Воспроизводит звук, когда срабатывает это оповещение."
L["ALERT_SOUND_FILE_DESC"] =
	"Выберите звук для этого оповещения. Выбранный звук сразу проигрывается."
-- The button under every alert's Example: prints that line to the player alone and plays its sound.
L["TRY_IT"] = "Попробовать"
L["TRY_IT_DESCRIPTION"] =
	"Выводит строку этого оповещения в ваше окно чата и проигрывает его звук, как в бою. Больше никто этого не видит."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] =
	"Проиграть этот звук сейчас, независимо от того, включён звук или нет."
-- The button on a Reset row, under a text box the player can edit.
L["OPTIONS_RESET"] = "Сброс"
L["SOUND_NONE"] = "Нет"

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
L["ALERT_MINE_DESC"] =
	"Ваши собственные действия, включая действия вашего питомца."
L["ALERT_OTHERS_DESC"] = "Действия всех остальных в вашей группе."
-- The two column headers over a section's rows, then the Announce dropdown's three choices.
L["ALERT_PRINT_HEADER"] = "Вывод (только себе)"
L["ALERT_ANNOUNCE_HEADER"] = "Объявлять"
L["ALERT_ANNOUNCE_NEVER"] = "Никогда"
L["ALERT_ANNOUNCE_PARTY"] = "В группе"
L["ALERT_ANNOUNCE_GROUP"] = "В группе или рейде"
L["ALERT_PRINT_DESC"] =
	'Если отмечено, строка выводится в ваше собственное окно всякий раз, когда её не объявляют: когда вы одни, когда в "Объявлять" выбрано "Никогда", когда "В группе" встречает рейд, а также на поле боя или арене. Объявленная строка и так видна в вашем чате, поэтому дважды она не выводится.'
L["ALERT_ANNOUNCE_DESC"] =
	'Кто ещё видит строку. "В группе" отправляет её в чат группы, когда в группе пять человек или меньше, и молчит в рейде. "В группе или рейде" отправляет её в чат группы или рейда, смотря где вы. Аддон, который пересказывает чужие действия всему рейду, быстро всем надоедает, так что над этим вариантом стоит подумать. Ничего не объявляется, когда вы не в группе, а также на полях боя и аренах.'
L["ALERT_AGAINST_DESC"] =
	'Какие противники учитываются; каждый вариант включает и все следующие за ним. Боссами считаются противники с черепом вместо уровня (??). У босса подземелья нет собственного черепа, поэтому он считается элитным: вариант "Элита своего ур+ и боссы" оставляет его, отсекая противников пониже уровнем вокруг. Рейдовая метка перекрывает всё это, пока отмечен пункт "Всегда учитывать помеченные цели".'
L["TARGET_RUNG_ALL"] = "Все"
L["TARGET_RUNG_ELITE"] = "Элита и боссы"
L["TARGET_RUNG_ELITE_0"] = "Элита своего ур+ и боссы"
L["TARGET_RUNG_BOSS"] = "Боссы"
L["ALERT_MARKED_ALWAYS"] = "Всегда учитывать помеченные цели"
L["ALERT_MARKED_ALWAYS_DESC"] =
	"Цель с рейдовой меткой (череп, крест, любая из восьми) учитывается, что бы ни было выбрано в списке рядом с переключателем. Метками группа показывает, какой противник важен, поэтому помеченную кем-то цель никогда не отбросят из-за неподходящего ранга или уровня."

--[[
    The cooldown dropdown's own entries, built by ns.BuildCooldownValues from a
    list of seconds. Whole minutes read as minutes, and zero reads as "No
    Cooldown" rather than "0 Second Cooldown".

    TRANSLATORS: one format serves every count it is given, one minute and five
    alike, so word each to read for any number. An abbreviated unit does.
]]
L["COOLDOWN_NONE"] = "Без задержки"
L["COOLDOWN_SECONDS"] = "Задержка %d сек."
L["COOLDOWN_MINUTES"] = "Задержка %d мин."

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
L["SAMPLE_EXAMPLE"] = "Пример"
L["SAMPLE_PLAYER"] = "Gogo"
L["SAMPLE_PET"] = "Шарик"

--[[
    The Molten Core and Blackwing Lair bosses the Example lines name, dealt one
    per line.

    TRANSLATORS: use each boss's name exactly as your client writes it, title
    included, not a translation of the English.
]]
L["SAMPLE_BOSS_LUCIFRON"] = "Люцифрон"
L["SAMPLE_BOSS_MAGMADAR"] = "Магмадар"
L["SAMPLE_BOSS_GEHENNAS"] = "Гееннас"
L["SAMPLE_BOSS_GARR"] = "Гарр"
L["SAMPLE_BOSS_SHAZZRAH"] = "Шаззрах"
L["SAMPLE_BOSS_GEDDON"] = "Барон Геддон"
L["SAMPLE_BOSS_GOLEMAGG"] = "Големагг Испепелитель"
L["SAMPLE_BOSS_SULFURON"] = "Предвестник Сульфурон"
L["SAMPLE_BOSS_MAJORDOMO"] = "Мажордом Экзекутус"
L["SAMPLE_BOSS_RAGNAROS"] = "Рагнарос"
L["SAMPLE_BOSS_RAZORGORE"] = "Бритвосмерт Неукротимый"
L["SAMPLE_BOSS_VAELASTRASZ"] = "Валестраз Порочный"
L["SAMPLE_BOSS_BROODLORD"] = "Предводитель драконов Разящий Бич"
L["SAMPLE_BOSS_FIREMAW"] = "Огнечрев"
L["SAMPLE_BOSS_EBONROC"] = "Черноскал"
L["SAMPLE_BOSS_FLAMEGOR"] = "Пламегор"
L["SAMPLE_BOSS_CHROMAGGUS"] = "Хроммагус"
L["SAMPLE_BOSS_NEFARIAN"] = "Нефариан"

--------------------------------------------------------------------------------
-- Ability Lists
--------------------------------------------------------------------------------

L["TRACKED_HEADER"] = "Отслеживаемые способности"
L["ABILITIES_ITEMS"] = "Предметы"
L["ABILITIES_CLASS_PET"] = "%s (питомец)"

--------------------------------------------------------------------------------
-- Taunts
--------------------------------------------------------------------------------

L["TAUNTS_SUMMARY"] =
	"Провокациями называются способности, которые забирают угрозу у того, кто держит её сейчас."
L["TAUNTS_ENABLE"] = "Включить отслеживание провокаций"

L["TAUNTS_SUCCESS_HEADER"] = "Удачные провокации"
L["TAUNTS_SUCCESS_DESC"] =
	"Провокация, которая прошла и забрала противника у кого-то другого. Провокация на противника, который и так бьёт провоцирующего, лишь обновляет угрозу, а не спасает положение, поэтому о таких не сообщается."
L["TAUNTS_SUCCESS_ENABLE"] = "Сообщать об удачных провокациях, цели:"
L["TAUNTS_SUCCESS_MINE"] = "Мои удачные провокации"
L["TAUNTS_SUCCESS_OTHERS"] = "Чужие удачные провокации"

L["TAUNTS_FAILED_HEADER"] = "Неудачные провокации"
L["TAUNTS_FAILED_DESC"] =
	"Провокация, которая промахнулась, встретила сопротивление или попала по цели с иммунитетом. Противник не сменил хозяина, и на экране об этом ничего не сказано."
L["TAUNTS_FAILED_ENABLE"] = "Сообщать о неудачных провокациях, цели:"
L["TAUNTS_FAILED_MINE"] = "Мои неудачные провокации"
L["TAUNTS_FAILED_OTHERS"] = "Чужие неудачные провокации"

L["TAUNTS_AOE_HEADER"] = "Провокации по площади"
L["TAUNTS_AOE_DESC"] =
	"Провокация, которая разом привлекает к себе всех вокруг, а не одну цель. Сообщается о каждом применении, независимо от того, в кого оно попало, даже когда в группе нет танка."
L["TAUNTS_AOE_ENABLE"] = "Сообщать о провокациях по площади"
L["TAUNTS_AOE_MINE"] = "Мои провокации по площади"
L["TAUNTS_AOE_OTHERS"] = "Чужие провокации по площади"

L["TAUNTS_ABILITIES_DESC"] =
	'Снимите галочку с провокации, чтобы перестать её отслеживать. В выпадающем списке рядом выбирается "Одна цель" или "По площади".'
-- The same intro on a client where no taunt's kind can be picked, so no row carries a dropdown.
L["TAUNTS_ABILITIES_DESC_NO_CHOICE"] =
	"Снимите галочку с провокации, чтобы перестать её отслеживать."
L["TAUNTS_KIND_SINGLE"] = "Одна цель"
L["TAUNTS_KIND_AOE"] = "По площади"
L["TAUNTS_KIND_DESC"] =
	'Эта провокация забирает сразу нескольких противников, поэтому о ней можно сообщать любым способом. "Одна цель" называет каждого перехваченного противника в разделе "Удачные провокации", а промахи отмечает в разделе "Неудачные провокации". "По площади" сообщает только о применении, в разделе "Провокации по площади", без промахов.'

--------------------------------------------------------------------------------
-- Interrupts
--------------------------------------------------------------------------------

L["INTERRUPTS_SUMMARY"] =
	"Прерывания останавливают вражеское заклинание посреди его произнесения."
L["INTERRUPTS_ENABLE"] = "Включить отслеживание прерываний"

L["INTERRUPTS_ALERT_HEADER"] = "Удачные прерывания"
L["INTERRUPTS_ALERT_DESC"] =
	"Заклинание, остановленное на середине. Называет, кто его остановил и что именно."
L["INTERRUPTS_ALERT_ENABLE"] = "Сообщать об удачных прерываниях, цели:"
L["INTERRUPTS_ALERT_MINE"] = "Мои удачные прерывания"
L["INTERRUPTS_ALERT_OTHERS"] = "Чужие удачные прерывания"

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
	"Боевой глашатай для ваших собственных провокаций и прерываний. WoW Forever скрывает от аддонов остальной бой, так что это все, что Control Freak может здесь увидеть."
L["TAB_FOREVER"] = "WoW Forever"
L["FOREVER_SUMMARY"] =
	"WoW Forever скрывает от аддонов большую часть боя, поэтому здесь Control Freak сообщает только о ваших собственных провокациях и прерываниях. Он не может узнать, сработала ли провокация, и не видит чужих действий."
L["FOREVER_FEATURE_OFF"] = '%s: выключено на странице "%s".'
L["FOREVER_MINE_DESC"] =
	"Ваши собственные действия, без действий вашего питомца."

L["FOREVER_TAUNTS_DESC"] =
	"Ваша собственная провокация и противник, на которого вы ее применили. WoW Forever не сообщает аддонам, сработала ли она, поэтому сообщается о каждом применении."
L["FOREVER_TAUNTS_ENABLE"] = "Сообщать о провокациях"
L["FOREVER_TAUNTS_MINE"] = "Мои провокации"
L["FOREVER_TAUNTS_PET"] = "Провокации моего питомца"
L["FOREVER_TAUNTS_PET_DESC"] =
	'Действия вашего питомца: "Рык" питомца охотника, "Муки" демона Бездны.'
L["FOREVER_AOE_DESC"] =
	"Провокация, которая разом привлекает к себе всех вокруг, а не одну цель. Сообщается о каждом применении."

L["FOREVER_INTERRUPTS_DESC"] =
	"Заклинание, которое вы остановили на середине. WoW Forever скрывает, какое именно, поэтому в строке названы ваше прерывание и противник."
L["FOREVER_INTERRUPTS_ENABLE"] = "Сообщать об удачных прерываниях"

L["FOREVER_TAUNTS_MINIMAP_SUMMARY"] =
	"Ваши собственные провокации, провокации питомца и провокации по площади."
L["FOREVER_INTERRUPTS_MINIMAP_SUMMARY"] = "Ваши собственные прерывания."

--------------------------------------------------------------------------------
-- Fears
--------------------------------------------------------------------------------

L["FEARS_SUMMARY"] =
	"Страх заставляет противников разбегаться и разбрасывает пачку по всему залу."
L["FEARS_ENABLE"] = "Включить отслеживание страха"

L["FEARS_ALERT_HEADER"] = "Сработавший страх"
L["FEARS_ALERT_DESC"] =
	"Страх, который разбрасывает пачку за пределы досягаемости танка. О страхе по площади сообщается при каждом применении, независимо от того, в кого он попал. О страхе на одну цель сообщается, только когда он прошёл: сопротивление или иммунитет ничего не сдвинули."
L["FEARS_ALERT_ENABLE"] = "Сообщать о сработавшем страхе"
L["FEARS_ALERT_MINE"] = "Мой сработавший страх"
L["FEARS_ALERT_OTHERS"] = "Чужой сработавший страх"

L["FEARS_ABILITIES_DESC"] =
	"Снимите галочку с эффекта страха, чтобы перестать его отслеживать."

--------------------------------------------------------------------------------
-- Incapacitated
--------------------------------------------------------------------------------

L["INCAPACITATED_SUMMARY"] =
	"Сообщает группе, как только вы теряете контроль над персонажем, чтобы кто-то другой мог вас подстраховать. Танку под страхом и лекарю под немотой нужнее всех сказать об этом, и именно они меньше всех способны сделать это в тот момент."
L["INCAPACITATED_ENABLE"] = "Включить отслеживание потери контроля"

L["INCAPACITATED_HEADER"] = "Потеря контроля"
L["INCAPACITATED_DESC"] =
	"Сообщает группе, когда вас оглушили, напугали, заставили замолчать или иначе вывели из боя: что сработало, кто это применил, сколько это длится и может ли кто-нибудь это снять."
--[[
    No trailing preposition and nothing beside it: this alert has no target
    ladder, and its "Long" threshold is a row of its own, above the two rows it
    names.
]]
L["INCAPACITATED_ALERT_ENABLE"] = "Сообщать о потере контроля"
--[[
    The only pair of rows in the add-on that is not My and Others'. The game
    reports the player's own losses of control and nobody else's, so "whose"
    has one answer; how LONG it lasts is the question with two.

    TRANSLATORS: keep the quotes around Long in the caption. They mark it as the
    word the two rows below are named after rather than as an adjective.
]]
L["INCAPACITATED_LONG_CAPTION"] = '"Долгая" потеря контроля от'
L["INCAPACITATED_LONG_CAPTION_DESC"] =
	"Сколько должна длиться потеря контроля, чтобы считаться долгой. Всё, что короче, считается короткой потерей контроля. Ни та, ни другая не пропадает: два пункта ниже задают, куда уходит каждая, и изначально они направлены в разные места."
-- The caption's dropdown: the first reads for 1 only, the second for 2 to 10.
L["INCAPACITATED_THRESHOLD_ONE"] = "%d сек."
L["INCAPACITATED_THRESHOLD"] = "%d сек."
L["INCAPACITATED_SHORT"] = "Моя короткая потеря контроля"
L["INCAPACITATED_SHORT_DESC"] =
	"Вас вывели из боя на время меньше указанного выше. Изначально строка выводится только в ваше собственное окно: оглушение, из которого вы вышли раньше, чем кто-то успел бы вас подстраховать, объясняет только что потерянное общее время восстановления и больше никого не касается."
L["INCAPACITATED_LONG"] = "Моя долгая потеря контроля"
L["INCAPACITATED_LONG_DESC"] =
	"Вас вывели из боя хотя бы на указанное выше время. Изначально строка объявляется в группе и выводится в окно в рейде: именно на это у кого-то другого есть время отреагировать, а сами вы сказать об этом не можете. Эффект вовсе без длительности, например Контроль над разумом, считается долгим."

L["INCAPACITATED_EFFECTS_HEADER"] = "Учитываемые эффекты"
L["INCAPACITATED_EFFECTS_DESC"] =
	"Снимите галочку с эффекта, чтобы перестать о нём сообщать."

L["INCAPACITATED_STUN"] = "Учитывать оглушения"
L["INCAPACITATED_STUN_DESC"] =
	"Полная потеря контроля, персонаж стоит на месте. Сон считается оглушением."
L["INCAPACITATED_FEAR"] = "Учитывать страх"
L["INCAPACITATED_FEAR_DESC"] =
	"Полная потеря контроля, персонаж бегает в случайных направлениях. Противник бежит за вами."
L["INCAPACITATED_CHARM"] = "Учитывать контроль над разумом"
L["INCAPACITATED_CHARM_DESC"] =
	"Персонаж полностью под чужим контролем. Обычно худшее в этом списке и обычно бессрочное."
L["INCAPACITATED_CONFUSE"] = "Учитывать дезориентацию"
L["INCAPACITATED_CONFUSE_DESC"] =
	"Полная потеря контроля, персонаж бродит в случайных направлениях."
L["INCAPACITATED_SILENCE"] = "Учитывать немоту"
L["INCAPACITATED_SILENCE_DESC"] =
	"Нельзя произносить заклинания. Провокация друида или паладина является заклинанием, так что провокации не будет."
L["INCAPACITATED_PACIFY"] = "Учитывать усмирение"
L["INCAPACITATED_PACIFY_DESC"] =
	"Нельзя атаковать, но заклинания по-прежнему работают."
L["INCAPACITATED_SCHOOL_INTERRUPT"] = "Учитывать блокировку школ магии"
L["INCAPACITATED_SCHOOL_INTERRUPT_DESC"] =
	"Нельзя произносить заклинания одной школы. Стоит включить, если вы провоцируете заклинанием: друид или паладин, у которого заблокирована школа природы или света, остаётся без провокации."
L["INCAPACITATED_ROOT"] = "Учитывать обездвиживание"
L["INCAPACITATED_ROOT_DESC"] =
	"Нельзя двигаться. У обездвиженного танка остаётся кнопка провокации, так что противник никуда не денется."
L["INCAPACITATED_DISARM"] = "Учитывать разоружение"
L["INCAPACITATED_DISARM_DESC"] =
	"Нельзя атаковать оружием. Как и при обездвиживании, кнопка провокации по-прежнему работает."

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
	"Узнайте в тот же миг, когда погибает танк вашей группы. Это единственная смерть, которая меняет то, что всем остальным делать дальше, а среди сорока рейдовых портретов её труднее всего заметить."
L["TANK_DEATHS_ENABLE"] = "Включить отслеживание смертей танка"

L["TANK_DEATHS_ALERT_HEADER"] = "Смерти танка"
L["TANK_DEATHS_ALERT_DESC"] =
	"В рейде учитываются только игроки, назначенные главными танками, включая вас, а роль из поиска группы там ничего не значит. В группе учитываются все, кто выбрал роль танка в поиске группы. О смерти танка без того и другого не сообщается."
L["TANK_DEATHS_ALERT_ENABLE"] = "Сообщать о смерти танка"
L["TANK_DEATHS_ALERT_MINE"] = "Моя смерть"
L["TANK_DEATHS_ALERT_MINE_DESC"] = "Ваша собственная смерть, пока вы танкуете."
L["TANK_DEATHS_ALERT_OTHERS"] = "Смерти других танков"
L["TANK_DEATHS_ALERT_OTHERS_DESC"] =
	"Смерть любого другого участника вашей группы, который танкует."

L["TANK_DEATHS_CLASS_HEADER"] = "Смерти по классам"
L["TANK_DEATHS_CLASS_DESC"] =
	"Все остальные смерти по классам, для тех, за кем вы хотите следить."
L["TANK_DEATHS_CLASS_ROW_DESC"] =
	"Сообщает, когда в вашей группе погибает персонаж класса %s."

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
	"Получайте уведомления, когда другие игроки вашего класса используют свои кулдауны, чтобы поддаться групповому давлению."
L["PEER_PRESSURE_ENABLE"] = "Включить групповое давление"

L["PEER_PRESSURE_ALERT_HEADER"] = "Кулдауны"
L["PEER_PRESSURE_ALERT_DESC"] =
	'Кулдаун, использованный игроком вашего класса в вашей группе: сигнал использовать свой. Сообщается только о вашем классе, а в разделе "Отслеживаемые способности" выбирается, какие кулдауны учитываются.'
L["PEER_PRESSURE_ALERT_ENABLE"] = "Сообщать о кулдаунах"
L["PEER_PRESSURE_ALERT_MINE"] = "Мои кулдауны"
L["PEER_PRESSURE_ALERT_MINE_DESC"] = "Ваши собственные отслеживаемые кулдауны."
L["PEER_PRESSURE_ALERT_OTHERS"] = "Чужие кулдауны"
L["PEER_PRESSURE_ALERT_OTHERS_DESC"] =
	"Отслеживаемый кулдаун, использованный любым другим игроком вашего класса в вашей группе."

L["PEER_PRESSURE_ABILITIES_DESC"] =
	"Снимите галочку с кулдауна, чтобы перестать его отслеживать. Сообщается только о кулдаунах вашего класса."

--------------------------------------------------------------------------------
-- Bad Mages
--------------------------------------------------------------------------------

L["BAD_MAGES_SUMMARY"] =
	"Маги, которые делают то, что оставляет пачку там, где танк до неё не достанет."
L["BAD_MAGES_ENABLE"] = "Включить отслеживание плохих магов"

L["BAD_MAGES_ALERT_HEADER"] = "Кольца льда"
L["BAD_MAGES_ALERT_DESC"] =
	"Сообщает о Кольце льда, которое замораживает пачку на месте, вне досягаемости танка."
L["BAD_MAGES_ALERT_ENABLE"] = "Сообщать о кольцах льда"
L["BAD_MAGES_ALERT_MINE"] = "Мои кольца льда"
L["BAD_MAGES_ALERT_OTHERS"] = "Чужие кольца льда"
L["BAD_MAGES_WHISPER_ENABLE"] = "Шептать магу"
L["BAD_MAGES_WHISPER_ENABLE_DESC"] =
	"Отправляет магу записку с просьбой приберечь Кольцо льда для экстренных случаев. Отправляется только одна, даже если Control Freak стоит у нескольких человек в вашей группе."
L["BAD_MAGES_COOLDOWN_DESC"] =
	"Сколько один маг молчит после того, как вызвал оповещение о кольце. Действует на вывод в чат, звук, объявление и шёпот, чтобы маг, который бьёт кольцом на каждом пулле, не забивал ваше окно."

--------------------------------------------------------------------------------
-- Bad Parry Monkeys
--------------------------------------------------------------------------------

L["BAD_PARRY_MONKEYS_SUMMARY"] =
	"Игроки, которые не танкуют, стоят перед боссом и попадают под парирование. Каждое парирование ускоряет следующий удар босса по танку."
L["BAD_PARRY_MONKEYS_ENABLE"] = "Включить отслеживание плохих мартышек"

L["BAD_PARRY_MONKEYS_ALERT_HEADER"] = "Парирования"
L["BAD_PARRY_MONKEYS_ALERT_DESC"] =
	"Если противник парирует удары того, кто его не танкует, значит этот игрок стоит перед ним. Каждое парирование ускоряет следующий удар противника по тому, кто его держит."
L["BAD_PARRY_MONKEYS_ALERT_ENABLE"] = "Сообщать о парированиях, цели:"
L["BAD_PARRY_MONKEYS_ALERT_MINE"] = "Мои парирования"
L["BAD_PARRY_MONKEYS_ALERT_MINE_DESC"] = "Противник парирует ваши атаки."
L["BAD_PARRY_MONKEYS_ALERT_OTHERS"] = "Чужие парирования"
L["BAD_PARRY_MONKEYS_ALERT_OTHERS_DESC"] =
	"Противник парирует атаки любого другого участника вашей группы."
L["BAD_PARRY_MONKEYS_IGNORE_TANKS"] = "Не учитывать танков"
L["BAD_PARRY_MONKEYS_IGNORE_TANKS_DESC"] =
	"Молчать, если парировали атаку танка: назначенного главным танком в рейде, а в группе игрока, выбравшего роль танка в поиске группы. Второй танк стоит перед боссом ради смены танков, и это не та ошибка, о которой стоит шептать. О ваших собственных парированиях сообщается по-прежнему."
L["BAD_PARRY_MONKEYS_IGNORE_PETS"] = "Не учитывать питомцев"
L["BAD_PARRY_MONKEYS_IGNORE_PETS_DESC"] =
	"Молчать, если парировали питомца, в том числе вашего. Питомец стоит там, куда его послал хозяин, а строка с именем питомца никому в группе ничего не даёт. Питомцам в любом случае никогда не шепчут."
L["BAD_PARRY_MONKEYS_WHISPER"] = "Шептать виновнику"
L["BAD_PARRY_MONKEYS_WHISPER_DESC"] =
	"Отправляет виновнику записку с просьбой встать позади противника. Отправляется только одна, даже если Control Freak стоит у нескольких человек в вашей группе."
L["BAD_PARRY_MONKEYS_COOLDOWN_DESC"] =
	"Сколько один виновник молчит после того, как вызвал предупреждение о парировании. Действует на вывод в чат, звук, объявление и шёпот, ведь тому, кто ещё не сдвинулся, незачем напоминать на каждом ударе."

--[[
    Parry Monkey, the section under Parries: the player owning up to their own
    parries, with a running count, every so often. TRANSLATORS: the message is
    the player's own words, so its default is a line a player would say about
    themselves.
]]
L["BAD_PARRY_MONKEYS_MONKEY_HEADER"] = "Парируемая мартышка"
L["BAD_PARRY_MONKEYS_MONKEY_DESC"] =
	"Признавайтесь, когда рейдовый босс, которого вы не танкуете, парирует ваш удар, и называйте число всех парирований с тех пор, как вы вступили в рейд. Учитывается каждое парирование, а задержка ниже решает, как часто вы об этом говорите."
L["BAD_PARRY_MONKEYS_MONKEY_ENABLE"] = "Сообщать о парируемой мартышке"
L["BAD_PARRY_MONKEYS_MONKEY_MINE"] = "Мои признания"
L["BAD_PARRY_MONKEYS_MONKEY_MINE_DESC"] =
	"Ваши собственные парирования, вашими собственными словами."
L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE"] = "Сообщение"
L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE_DESC"] =
	"Что говорится в вашем признании. Счёт идёт после него и начинается с нуля всякий раз, когда вы вступаете в рейд."
L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE_DEFAULT"] = "Я вредная парируемая мартышка!"
L["BAD_PARRY_MONKEYS_MONKEY_COOLDOWN"] = "Задержка"
L["BAD_PARRY_MONKEYS_MONKEY_COOLDOWN_DESC"] =
	"Сколько вы молчите после признания. Парирования в промежутке всё равно учитываются, так что следующее признание несёт весь счёт."

--------------------------------------------------------------------------------
-- Bad Pets
--------------------------------------------------------------------------------

L["BAD_PETS_SUMMARY"] =
	"Питомцы охотников и чернокнижников с оставленным автоприменением способностей, вызывающих угрозу."
L["BAD_PETS_ENABLE"] = "Включить отслеживание плохих питомцев"

L["BAD_PETS_ALERT_HEADER"] = "Провокации питомцев"
L["BAD_PETS_ALERT_DESC"] =
	"Питомец с оставленным автоприменением стягивает противника с танка, обычно так, что хозяин этого не замечает."
L["BAD_PETS_ALERT_ENABLE"] = "Сообщать о провокациях питомцев, цели:"
L["BAD_PETS_ALERT_MINE"] = "Провокации моего питомца"
L["BAD_PETS_ALERT_OTHERS"] = "Провокации чужих питомцев"
-- Check My Pet When I Enter a Dungeon, on the Bad Pets tab and the WoW Forever page.
L["PET_CHECK"] = "Проверять питомца при входе в подземелье"
L["PET_CHECK_DESCRIPTION"] =
	"При входе в подземелье или рейд с питомцем, у которого провокация на автокасте, выводит вам напоминание. Больше никто его не видит."
-- Printed to the player alone. TRANSLATORS: %s is the pet's name, then the taunt's spell link.
L["PET_CHECK_LINE"] =
	"У вашего питомца %s на автокасте %s. ПКМ по кнопке на панели питомца выключит автокаст."
L["BAD_PETS_WHISPER_ENABLE"] = "Шептать хозяину питомца"
L["BAD_PETS_WHISPER_ENABLE_DESC"] =
	"Отправляет хозяину питомца записку с объяснением, как отключить автоприменение. Отправляется только одна, даже если Control Freak стоит у нескольких человек в вашей группе."
L["BAD_PETS_COOLDOWN_DESC"] =
	"Сколько один питомец молчит после того, как вызвал оповещение. Действует на вывод в чат, звук, объявление и шёпот, чтобы питомец с оставленным автоприменением не забивал ваше окно, а его хозяин не получал шёпот каждые несколько секунд."

L["BAD_PETS_ABILITIES_DESC"] =
	"Снимите галочку со способности питомца, чтобы перестать её отслеживать."

--------------------------------------------------------------------------------
-- Bad Priests
--------------------------------------------------------------------------------

L["BAD_PRIESTS_SUMMARY"] =
	"Лекари, которые делают то, что вредит танку больше, чем помогает."
-- Shown only on a client whose data has no Power Word: Shield row, which among the shipped ones is Season of Discovery's.
L["BAD_PRIESTS_DISCOVERY_STATUS"] =
	'В Сезоне открытий о плохих щитах никогда не сообщается: руна "Сила души" возвращает танкам ярость, а ни один аддон не видит чужих рун.'
L["BAD_PRIESTS_ENABLE"] = "Включить отслеживание плохих жрецов"

L["BAD_PRIESTS_HEADER"] = "Плохие щиты"
L["BAD_PRIESTS_DESC"] =
	"Сообщает о Слове силы: Щит, наложенном на танкующего друида или воина. Ярость копится от получаемого урона, а поглощённый щитом урон её не даёт, так что щит из лучших побуждений лишает танка ярости, которой он держит угрозу. Щит до пулла, на танке, который ещё не в бою, не учитывается."
L["BAD_PRIESTS_ALERT_ENABLE"] = "Сообщать о плохих щитах"
L["BAD_PRIESTS_HEALTH_DESC"] =
	'Насколько должно упасть здоровье танка, чтобы щит перестал быть ошибкой. Щит на того, кто вот-вот погибнет, вполне оправдан, поэтому ниже выбранного здесь уровня предупреждение молчит. Выберите "Всегда", чтобы слышать о каждом щите.'
L["BAD_PRIESTS_HEALTH_ALWAYS"] = "Всегда"
L["BAD_PRIESTS_HEALTH_EXCEPT"] = "Кроме здоровья ниже %d%%"
-- The one row: the report is about somebody else's cast, so it is not "My" anything.
L["BAD_PRIESTS_REPORT"] = "Предупреждения о плохих щитах"
L["BAD_PRIESTS_REPORT_DESC"] =
	'Кто-то накладывает щит на танка, живущего за счёт ярости. Здесь нет пунктов "Мои" и "Чужие": применение за лекарем, а проблема у танка.'
L["BAD_PRIESTS_SELF_ONLY"] = "Когда вы танкуете друидом или воином"
L["BAD_PRIESTS_SELF_ONLY_DESC"] =
	"Предупреждать только о щитах на вас и только пока вы танкуете друидом или воином. Снимите отметку, чтобы слышать о щите на любом участнике группы, который танкует одним из этих классов."
L["BAD_PRIESTS_WHISPER"] = "Шептать наложившему щит"
L["BAD_PRIESTS_WHISPER_DESC"] =
	"Отправляет наложившему щит записку с объяснением, почему это вредит. Отправляется только одна, даже если Control Freak стоит у нескольких человек в вашей группе."
L["BAD_PRIESTS_COOLDOWN_DESC"] =
	"Сколько один лекарь молчит после того, как вызвал предупреждение о щите. Действует на вывод в чат, звук, объявление и шёпот, ведь лекарь, накладывающий щит всякий раз, как тот восстановится, не должен забивать ваше окно."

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
	'Пока в бета-версии, поэтому по умолчанию выключено. У каждого из инструментов ("Холодное начало" и "Снижение брони") есть своя страница в разделе "Инструменты танка".'
L["TANKING_TOOLS_ENABLE"] = "Включить инструменты танка"
L["TANKING_TOOLS_MINIMAP_SUMMARY"] = "Холодное начало и снижение брони."

L["TANKING_TOOLS_COLD_OPENER_HEADER"] = "Холодное начало"
L["TANKING_TOOLS_COLD_OPENER_DESC"] =
	"Сообщает о ваших собственных начальных атаках, которые не прошли: промах, уклонение, парирование, блок, сопротивление или иммунитет в первые секунды боя. Угроза, которой так и не появилось, ровно тогда, когда она важнее всего."
L["TANKING_TOOLS_COLD_OPENER_ENABLE"] = "Сообщать о холодном начале, цели:"
L["TANKING_TOOLS_COLD_OPENER_MINE"] = "Моё холодное начало"
L["TANKING_TOOLS_COLD_OPENER_MINE_DESC"] =
	"Ваши собственные начальные способности, которые не прошли."
-- The caption before the window dropdown: "Within [10 Seconds of the Pull]".
L["TANKING_TOOLS_COLD_OPENER_WITHIN"] = "В первые"
L["TANKING_TOOLS_COLD_OPENER_WINDOW"] = "%d сек. боя"
L["TANKING_TOOLS_COLD_OPENER_WINDOW_DESC"] =
	"Как долго с начала боя не прошедшая способность ещё учитывается. Отсчёт начинается, когда Control Freak впервые видит этого противника, и учитываются только способности: автоатака промахивается слишком часто, чтобы это было новостью."

L["TANKING_TOOLS_ARMOR_HEADER"] = "Снижение брони"
L["TANKING_TOOLS_ARMOR_DESC"] =
	'Сообщает, сколько времени группе понадобилось, чтобы снять броню с цели: пять Расколов брони или Ослабление доспеха от разбойника. Отметьте один из пунктов "Учитывать" ниже, и отчёт будет ждать и этот эффект, но только если кто-то в группе действительно может его применить.'
L["TANKING_TOOLS_ARMOR_ENABLE"] = "Сообщать о снижении брони, цели:"
-- The one row: the report is the group's, so it is not "My" anything.
L["TANKING_TOOLS_ARMOR_REPORT"] = "Отчёты о снижении брони"
L["TANKING_TOOLS_ARMOR_REPORT_DESC"] =
	'Группа снимает броню с цели. Здесь нет пунктов "Мои" и "Чужие": это работа группы, о которой сообщают вам.'
L["TANKING_TOOLS_ARMOR_FAERIE_FIRE"] = "Учитывать Волшебный огонь"
L["TANKING_TOOLS_ARMOR_FAERIE_FIRE_DESC"] =
	"Ждать Волшебного огня перед отчётом, в каком бы облике друид его ни применил. Не учитывается, если в группе нет друида."
L["TANKING_TOOLS_ARMOR_RECKLESSNESS"] = "Учитывать Проклятие безрассудства"
L["TANKING_TOOLS_ARMOR_RECKLESSNESS_DESC"] =
	"Ждать Проклятия безрассудства перед отчётом. Не учитывается, если в группе нет чернокнижника."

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
L["MESSAGE_LANGUAGE"] = "Язык сообщений"
L["MESSAGE_LANGUAGE_DESCRIPTION"] =
	"Язык, который читают другие игроки: весь шепот Control Freak и все строки, которые он объявляет в группу или рейд. Ваше окно чата остается на языке игры, а названия заклинаний в ссылках берутся из вашей игры, поэтому не меняются."
L["MESSAGE_CAPTION"] = "Шепот"
L["MESSAGE_CAPTION_DESCRIPTION"] =
	"Текст шепота. Оставьте пустым, чтобы ничего не отправлять."
L["MESSAGE_SIGN_DESCRIPTION"] =
	"Добавляется к каждому сообщению Control Freak, чтобы получатель знал, откуда оно. Это не часть поля, поэтому удалить его нельзя."
L["MESSAGE_RESET_DESCRIPTION"] = "Вернуть текст по умолчанию для этого языка."
L["MESSAGE_TOKENS"] = "Подстановки:"
L["MESSAGE_TOKEN_NOVA_NAME"] = "имя мага"
L["MESSAGE_TOKEN_NOVA_SPELL"] = "кольцо льда"
L["MESSAGE_TOKEN_PARRY_NAME"] = "имя виновника"
L["MESSAGE_TOKEN_PARRY_TARGET"] = "моб, перед которым он стоит"
L["MESSAGE_TOKEN_PET_NAME"] = "имя хозяина"
L["MESSAGE_TOKEN_PET_PET"] = "имя питомца"
L["MESSAGE_TOKEN_PET_SPELL"] = "способность"
L["MESSAGE_TOKEN_PET_TARGET"] = "моб, по которому попали, или все вокруг"
L["MESSAGE_TOKEN_SHIELD_NAME"] = "имя заклинателя"
L["MESSAGE_TOKEN_SHIELD_SPELL"] = "щит"
L["MESSAGE_TOKEN_SHIELD_TANK"] = "танк, на которого он лег"
L["MESSAGE_TOO_LONG"] =
	"Слишком длинно для отправки: вместо этого уйдет текст по умолчанию, а ваш текст сохранится."
L["MESSAGE_SEND_TEST"] = "Отправить тест себе"
L["MESSAGE_SEND_TEST_DESCRIPTION"] =
	"Шепнуть это сообщение себе, чтобы увидеть его так, как увидит другой игрок."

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
L["UNKNOWN_SOURCE"] = "Кто-то"
L["UNKNOWN_CASTER"] = "неизвестного заклинателя"
L["UNKNOWN_TARGET"] = "неизвестная цель"
L["UNKNOWN_SPELL"] = "неизвестное заклинание"

L["TAUNT_SUCCESS"] = "Провокация! %s: %s на %s."
L["TAUNT_AOE"] = "Провокация по площади! %s: %s."
L["TAUNT_MISSED"] = "Провал провокации! %s: %s на %s, промах."
L["TAUNT_RESISTED"] = "Провал провокации! %s: %s на %s, сопротивление."
--[[
    The one failure format that leads with the MOB rather than the taunter,
    because the immunity is the news and the other three formats have no news
    beyond "it did not land".

    TRANSLATORS: %s is, in order: mob, taunter, taunt. This is the ONLY taunt
    format whose first %s is not the player who cast it.
]]
L["TAUNT_IMMUNE"] = "Провал провокации! Иммунитет у цели %s: %s применяет %s."
L["TAUNT_FAILED"] = "Провал провокации! %s: %s на %s, не сработало."
L["INTERRUPT"] = "Прервано! %s: %s на %s сбивает %s."
--[[
    WoW Forever's lines. The game hides which spell an interrupt stopped, so
    "a cast" stands where INTERRUPT names it. The _NO_TARGET pair is for a mob
    whose name the game hid; those print to the player alone.

    TRANSLATORS: %s is, in order: player, spell, [mob].
]]
L["FOREVER_TAUNT_NO_TARGET"] = "Провокация! %s: %s."
L["FOREVER_INTERRUPT"] = "Прервано! %s: %s на %s сбивает заклинание."
L["FOREVER_INTERRUPT_NO_TARGET"] = "Прервано! %s: %s сбивает заклинание."

L["FEAR_SUCCESS"] = "Страх! %s: %s на %s."
L["FEAR_AOE"] = "Страх по площади! %s: %s."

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
L["INCAPACITATED"] = "%s выведен из строя на %s! %s: %s (%s) от %s."
L["INCAPACITATED_PLAIN"] = "%s выведен из строя на %s! %s: %s от %s."
L["INCAPACITATED_INDEFINITE"] = "%s выведен из строя! %s: %s (%s) от %s."
L["INCAPACITATED_PLAIN_INDEFINITE"] = "%s выведен из строя! %s: %s от %s."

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
L["INCAPACITATED_ROLE_TANK"] = "Танк"
L["INCAPACITATED_ROLE_HEALER"] = "Лекарь"

--[[
    The length, as its own phrase rather than a bare number with "seconds" in the
    format, so the singular does not need two more formats beside the four
    above. Always a whole number: the handler rounds UP, because a fear reported
    as 5.9 promises a taunt back sooner than it is coming.

    TRANSLATORS: the handler reads exactly these two, the first for 1 and the
    second for every other count, so a language with more number forms words
    the second to read for any count. An abbreviated unit does.
]]
L["INCAPACITATED_SECOND"] = "%d секунду"
L["INCAPACITATED_SECONDS"] = "%d сек."

--[[
    The four debuff types a player can take off. They name the class that can
    help -- Magic is a priest or paladin, Curse a mage or druid -- so they are
    the half of the line a tank cannot act on alone.

    TRANSLATORS: use the client's own words for these, the ones on the debuff
    tooltips, not a literal translation of the English.
]]
L["DISPEL_MAGIC"] = "Магия"
L["DISPEL_CURSE"] = "Проклятие"
L["DISPEL_DISEASE"] = "Болезнь"
L["DISPEL_POISON"] = "Яд"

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
L["TANK_DEATHS_TANK_LINE"] = "Танк погиб! Это %s."
L["TANK_DEATHS_CLASS_LINE"] = "%s погиб! Это %s."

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
L["SHIELD_WARNING"] = "Плохой щит! %s: %s на %s."

L["BAD_PET"] = "Плохой питомец! %s: питомец %s применяет %s на %s."
L["BAD_PET_AOE"] = "Плохой питомец! %s: питомец %s применяет %s."
L["BAD_PET_UNKNOWN_OWNER"] = "Плохой питомец! %s применяет %s на %s."
L["BAD_PET_UNKNOWN_OWNER_AOE"] = "Плохой питомец! %s применяет %s."

L["COLD_OPENER_MISS"] = "Осторожно! %s: %s, промах по цели %s."
L["COLD_OPENER_DODGE"] = "Осторожно! %s: %s, %s уклоняется."
L["COLD_OPENER_PARRY"] = "Осторожно! %s: %s, %s парирует."
L["COLD_OPENER_BLOCK"] = "Осторожно! %s: %s, %s блокирует."
L["COLD_OPENER_IMMUNE"] = "Осторожно! %s: %s, у цели %s иммунитет."
L["COLD_OPENER_RESIST"] = "Осторожно! %s: %s, %s сопротивляется."

L["ARMOR_REPORT"] = "Броня снята! Цель %s стала уязвимой за %s сек."

L["PARRY_WARNING"] = "Ускорение от парирования! %s стоит перед целью %s."
-- Parry Monkey's line. TRANSLATORS: %s is the player's own message, %d the count since joining the raid group.
L["PARRY_CONFESSION"] = "%s (x%d)"

L["NOVA"] = "Кольцо льда! %s: %s на %s."
L["NOVA_AOE"] = "Кольцо льда по площади! %s: %s."

--[[
    Opens on a bang naming the news, like every other alert line.

    TRANSLATORS: %s in PEER_PRESSURE_TARGET is, in order: caster, spell, and
    the friendly player it was cast on. The target is a player, never a mob.
]]
L["PEER_PRESSURE"] = "Групповое давление! %s применяет %s."
L["PEER_PRESSURE_TARGET"] = "Групповое давление! %s применяет %s на %s."

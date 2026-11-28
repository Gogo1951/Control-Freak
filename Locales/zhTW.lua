local L = LibStub("AceLocale-3.0"):NewLocale("ControlFreak", "zhTW")
if not L then
	return
end

--------------------------------------------------------------------------------
-- Identity
--------------------------------------------------------------------------------

L["ADDON_TITLE"] = "Control Freak"
L["ADDON_SHORT_NAME"] = "Control Freak"
L["OPTIONS_DESCRIPTION"] =
	"戰鬥播報插件，涵蓋嘲諷、打斷、恐懼、坦克死亡、搗蛋寵物、招架、護甲削弱以及其他關鍵戰鬥事件。透過可自訂的提示，掌握誰嘲諷了、什麼失敗了、誰打斷了施法，以及發生了什麼事。"

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"版本 %s。設定（包含關閉這則訊息的選項）位於 選項 > 插件 > Control Freak。喜歡這個插件嗎？告訴朋友，在 CurseForge 上收藏它，或在 GitHub 上為它加星吧！(="
L["CHAT_OPTIONS_IN_COMBAT"] = "為了安全起見，戰鬥中無法開啟選項介面。"

--------------------------------------------------------------------------------
-- General Panel
--------------------------------------------------------------------------------

L["ENABLE_WELCOME_MESSAGE"] = "啟用歡迎訊息"
L["ENABLE_WELCOME_MESSAGE_DESC"] = "登入時顯示 Control Freak 的問候語。"
L["ENABLE_MINIMAP_BUTTON"] = "啟用小地圖按鈕"
L["ENABLE_MINIMAP_BUTTON_DESC"] = "在你的小地圖上顯示 Control Freak 按鈕。"

L["OPTIONS_MASTER_SWITCH_HEADER"] = "總開關"
L["OPTIONS_FEATURES_HEADER"] = "功能"
-- Each group's name, its switch's caption (on the root panel's Features and its own page), and that switch's tooltip, whose %s is the group's own name, then each group's page summary. The group page's other switches read each tab's own name (TAB_*).
L["OPTIONS_MONITORING_LABEL"] = "監看"
L["OPTIONS_NAUGHTY_LIST_LABEL"] = "搗蛋名單"
L["OPTIONS_ENABLE_MONITORING"] = "啟用監看"
L["OPTIONS_ENABLE_NAUGHTY_LIST"] = "啟用搗蛋名單"
L["OPTIONS_GROUP_ENABLE_DESC"] =
	'一次關閉或重新開啟"%s"底下的所有功能。每項功能都保留各自的開關，重新開啟後會恢復成原本的狀態。'
L["OPTIONS_MONITORING_SUMMARY"] =
	'戰鬥中發生了什麼：嘲諷、打斷、恐懼、你的角色失去控制、坦克死亡，以及同職業隊友的冷卻技能。關閉"監看"會讓這六項同時靜音，而每一項都保留各自的開關。'
L["OPTIONS_NAUGHTY_LIST_SUMMARY"] =
	'隊伍裡有人在給坦克找麻煩：法師的新星、不是坦克卻被首領招架的人、開著嘲諷的寵物、套在怒氣坦克身上的牧師護盾。關閉"搗蛋名單"會讓這四項同時靜音，而每一項都保留各自的開關。'

L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/freak"
L["OPTIONS_COMMAND_DESCRIPTION"] = "開啟本插件的選項介面。"

--[[
    The add-on's own switch. KILL_SWITCH names it in the status line a silenced
    page opens on, naming its REACH rather than the act of throwing it.
    KILL_SWITCH_ENABLE captions it under the General panel's Master Switch
    header, and KILL_SWITCH_ENABLE_DESC is that switch's tooltip.
]]
L["KILL_SWITCH"] = "所有提示"
L["KILL_SWITCH_ENABLE"] = "啟用 Control Freak"
L["KILL_SWITCH_ENABLE_DESC"] = "開啟或關閉 Control Freak 的所有提示。"

--------------------------------------------------------------------------------
-- Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "幫助 Control Freak 升級"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"這個插件由熱愛這款遊戲、希望讓每個人都玩得盡可能開心的玩家打造。我們永遠不會請求捐款。真正的滿足感，來自知道我們的作品讓你的遊戲變得更好一點。如果真是如此，我們很想聽你說說！"
L["OPTIONS_LEVEL_UP_WAYS"] = "你可以透過以下幾種方式，幫助我們接觸到更多玩家。"
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• 分享回饋：發現錯誤或有新想法？在 Discord 上告訴我們。你的回饋能幫助我們改進插件，也隨時歡迎提交 Pull Request。"
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• 告訴朋友：認識可能會喜歡這個插件的人嗎？告訴他們吧。口碑能幫助更多玩家發現優秀的插件。"
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	'• 在 CurseForge 上收藏：開啟下方的 CurseForge 連結，登入後點擊"Download"按鈕下方的星號。收藏能幫助更多玩家發現這個插件。'
L["OPTIONS_LEVEL_UP_GITHUB"] =
	'• 在 GitHub 上加星：開啟下方的 GitHub 連結，登入後點擊右上角的"Star"。星號能幫助專案取得更多免費開發者工具的資格。'
L["OPTIONS_LEVEL_UP_THANKS"] = "感謝選擇 Control Freak！"

L["OPTIONS_FEEDBACK"] = "回饋與支援"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "回饋與支援連結"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "要複製連結，請點擊它的輸入框，然後按 Ctrl+A 和 Ctrl+C。"
L["OPTIONS_VERSION"] = "版本 %s"

--------------------------------------------------------------------------------
-- Mini-map Button
--------------------------------------------------------------------------------

-- The menu kit's words (Features/Menu-Kit.lua), under the same keys in every add-on that draws one.
L["MENU_ON"] = "開啟"
L["MENU_OFF"] = "關閉"
L["MENU_TOGGLE"] = "切換"
L["MENU_MORE"] = "還有 %d 件"
L["MENU_MORE_FEATURES"] = "更多功能"
L["MENU_FEATURE_COUNT_ON"] = "%d 項開啟"
L["MENU_FEATURE_COUNT_OFF"] = "%d 項關閉"
L["MENU_OPTIONS"] = "Control Freak 選項"
--[[
    Each block's summary names everything its switch reaches, to show a player
    what there is to turn on. TRANSLATORS: keep each to two lines in the
    menu. TANKING_TOOLS_MINIMAP_SUMMARY, the third, sits with its tab below.
]]
L["MONITORING_MINIMAP_SUMMARY"] = "嘲諷、打斷、恐懼、失控、坦克死亡和同儕壓力。"
L["NAUGHTY_LIST_MINIMAP_SUMMARY"] =
	"冰霜新星、招架猴、開著嘲諷的寵物，以及套在怒氣坦克身上的護盾。"
-- The gray note under All Alerts in the menu while it's off, in place of the blocks it silences.
L["MINIMAP_ALL_ALERTS_OFF"] = '"所有提示"已關閉，所以什麼都不會觸發。'

--------------------------------------------------------------------------------
-- Feature Tabs
--------------------------------------------------------------------------------

-- In tab order.
L["TAB_TAUNTS"] = "嘲諷"
L["TAB_INTERRUPTS"] = "打斷"
L["TAB_FEARS"] = "恐懼"
L["TAB_INCAPACITATED"] = "失控"
L["TAB_TANK_DEATHS"] = "坦克死亡"
L["TAB_PEER_PRESSURE"] = "同儕壓力"
L["TAB_BAD_MAGES"] = "搗蛋法師"
L["TAB_BAD_PARRY_MONKEYS"] = "搗蛋招架猴"
L["TAB_BAD_PETS"] = "搗蛋寵物"
L["TAB_BAD_PRIESTS"] = "搗蛋牧師"
L["TAB_TANKING_TOOLS"] = "坦克工具"

--------------------------------------------------------------------------------
-- Feature Scope
--------------------------------------------------------------------------------

L["SCOPE_ENABLE_DESC"] = "開啟或關閉這項功能。"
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
L["SCOPE_ROLE_TANK"] = "擔任坦克時"
L["SCOPE_ROLE_HEALER"] = "擔任治療者時"
L["SCOPE_ROLE_TANK_HEALER"] = "擔任坦克或治療者時"
L["SCOPE_ROLE_ALWAYS"] = "一律"
L["SCOPE_ROLE_DESC"] =
	'你必須擔任哪種職責，這項功能才會開口。在團隊中，只有被指派為主坦克時才算作坦克；在隊伍中，在隊伍搜尋器中選擇了坦克職責時算作坦克。在團隊中，坦克職責不起任何作用。只有在隊伍搜尋器中選擇了治療者職責時才算作治療者，因為治療沒有團隊指派。選擇"一律"就不問職責，無論你玩什麼都會提示。'
L["SCOPE_GROUP_HAS_TANK"] = "隊伍中有坦克時"
L["SCOPE_GROUP_HAS_TANK_DESC"] =
	"只在你隊伍中有人正在坦怪而且還活著時觸發。在團隊中，這指的是被指派的主坦克，所以在 Control Freak 看來，沒有指派主坦克的團隊就沒有坦克。倒下的坦克算作沒有坦克，因為那正是別人扛住仇恨能幫上忙的時候。"
L["SCOPE_INSTANCE_ONLY"] = "在副本中時"
L["SCOPE_INSTANCE_ONLY_DESC"] = "只在地城和團隊副本中觸發。"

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
L["STATUS_OFF"] = "已關閉"
L["STATUS_ALL_ALERTS_OFF"] = '%s：%s，因此本頁的內容都不會觸發。它的開關"%s"位於"%s"頁面。'
L["STATUS_FEATURE_OFF"] = '%s：%s，因此本頁的內容都不會觸發。它的開關位於"%s"頁面。'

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
L["ALERT_SECTION_ENABLE_DESC"] = "開啟或關閉這則提示。"
L["ALERT_SOUND"] = "播放音效"
L["ALERT_SOUND_DESC"] = "這則提示觸發時播放音效。"
L["ALERT_SOUND_FILE_DESC"] = "選擇這則提示播放的音效。選取後會立刻播放一次。"
-- The button under every alert's Example: prints that line to the player alone and plays its sound.
L["TRY_IT"] = "試試看"
L["TRY_IT_DESCRIPTION"] =
	"把這則提示的文字顯示在你自己的聊天視窗並播放它的音效，就像在戰鬥中一樣。其他人看不到。"
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "立刻播放這個音效，無論音效是否已開啟。"
-- The button on a Reset row, under a text box the player can edit.
L["OPTIONS_RESET"] = "重置"
L["SOUND_NONE"] = "無"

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
L["ALERT_MINE_DESC"] = "你自己的施放，包括你寵物的。"
L["ALERT_OTHERS_DESC"] = "你隊伍中其他所有人的施放。"
-- The two column headers over a section's rows, then the Announce dropdown's three choices.
L["ALERT_PRINT_HEADER"] = "顯示（僅限自己）"
L["ALERT_ANNOUNCE_HEADER"] = "通報"
L["ALERT_ANNOUNCE_NEVER"] = "從不"
L["ALERT_ANNOUNCE_PARTY"] = "在隊伍中"
L["ALERT_ANNOUNCE_GROUP"] = "在隊伍或團隊中"
L["ALERT_PRINT_DESC"] =
	'勾選後，只要這行訊息沒有被通報，就會顯示在你自己的視窗：你單人時、"通報"設為"從不"時、"在隊伍中"遇上團隊時，或在戰場和競技場內。已通報的訊息本來就會出現在你的聊天視窗，所以絕不會顯示兩次。'
L["ALERT_ANNOUNCE_DESC"] =
	'還有誰會看到這行訊息。"在隊伍中"會在五人以下的隊伍送到隊伍頻道，在團隊中則保持安靜。"在隊伍或團隊中"會依你所在的位置，送到隊伍或團隊頻道。向整個團隊實況轉播別人的一舉一動，正是插件開始惹人厭的原因，所以選這一項前值得三思。你不在隊伍中時，以及在戰場和競技場內，都不會通報任何訊息。'
L["ALERT_AGAINST_DESC"] =
	'決定哪些敵人算數，每個選項都包含排在它後面的選項。首領是等級顯示為骷髏（??）的敵人。地城首領本身沒有骷髏標示，所以算作精英："同級以上精英與首領"這個選項會保留它，同時略過它周圍等級較低的小怪。勾選"一律提示已標記的目標"時，團隊標記會凌駕以上所有設定。'
L["TARGET_RUNG_ALL"] = "全部"
L["TARGET_RUNG_ELITE"] = "精英與首領"
L["TARGET_RUNG_ELITE_0"] = "同級以上精英與首領"
L["TARGET_RUNG_BOSS"] = "首領"
L["ALERT_MARKED_ALWAYS"] = "一律提示已標記的目標"
L["ALERT_MARKED_ALWAYS_DESC"] =
	"帶有團隊標記（頭顱、十字，八種標記中的任何一種）的目標一律算數，不論開關旁的下拉選單怎麼設定。標記是隊伍指出哪一波怪最要緊的方式，所以有人標記過的目標，絕不會因為階級或等級不符而被略過。"

--[[
    The cooldown dropdown's own entries, built by ns.BuildCooldownValues from a
    list of seconds. Whole minutes read as minutes, and zero reads as "No
    Cooldown" rather than "0 Second Cooldown".

    TRANSLATORS: one format serves every count it is given, one minute and five
    alike, so word each to read for any number. An abbreviated unit does.
]]
L["COOLDOWN_NONE"] = "無冷卻"
L["COOLDOWN_SECONDS"] = "冷卻 %d 秒"
L["COOLDOWN_MINUTES"] = "冷卻 %d 分鐘"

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
L["SAMPLE_EXAMPLE"] = "範例"
L["SAMPLE_PLAYER"] = "Gogo"
L["SAMPLE_PET"] = "來福"

--[[
    The Molten Core and Blackwing Lair bosses the Example lines name, dealt one
    per line.

    TRANSLATORS: use each boss's name exactly as your client writes it, title
    included, not a translation of the English.
]]
L["SAMPLE_BOSS_LUCIFRON"] = "魯西弗隆"
L["SAMPLE_BOSS_MAGMADAR"] = "瑪格曼達"
L["SAMPLE_BOSS_GEHENNAS"] = "基赫納斯"
L["SAMPLE_BOSS_GARR"] = "加爾"
L["SAMPLE_BOSS_SHAZZRAH"] = "沙斯拉爾"
L["SAMPLE_BOSS_GEDDON"] = "迦頓男爵"
L["SAMPLE_BOSS_GOLEMAGG"] = "焚化者古雷曼格"
L["SAMPLE_BOSS_SULFURON"] = "薩弗隆先驅者"
L["SAMPLE_BOSS_MAJORDOMO"] = "管理者埃克索圖斯"
L["SAMPLE_BOSS_RAGNAROS"] = "拉格納羅斯"
L["SAMPLE_BOSS_RAZORGORE"] = "狂野的拉佐格爾"
L["SAMPLE_BOSS_VAELASTRASZ"] = "墮落的瓦拉斯塔茲"
L["SAMPLE_BOSS_BROODLORD"] = "勒西雷爾"
L["SAMPLE_BOSS_FIREMAW"] = "費爾默"
L["SAMPLE_BOSS_EBONROC"] = "埃博諾克"
L["SAMPLE_BOSS_FLAMEGOR"] = "弗萊格爾"
L["SAMPLE_BOSS_CHROMAGGUS"] = "克洛瑪古斯"
L["SAMPLE_BOSS_NEFARIAN"] = "奈法利安"

--------------------------------------------------------------------------------
-- Ability Lists
--------------------------------------------------------------------------------

L["TRACKED_HEADER"] = "追蹤的技能"
L["ABILITIES_ITEMS"] = "物品"
L["ABILITIES_CLASS_PET"] = "%s寵物"

--------------------------------------------------------------------------------
-- Taunts
--------------------------------------------------------------------------------

L["TAUNTS_SUMMARY"] = "嘲諷是把仇恨從目前持有者身上搶過來的技能。"
L["TAUNTS_ENABLE"] = "啟用嘲諷監看"

L["TAUNTS_SUCCESS_HEADER"] = "成功的嘲諷"
L["TAUNTS_SUCCESS_DESC"] =
	"生效並把怪物從別人身上搶過來的嘲諷。對一隻已經在打嘲諷者的怪物使用嘲諷，只是刷新仇恨而不是救場，所以不會提示。"
L["TAUNTS_SUCCESS_ENABLE"] = "啟用成功嘲諷提示，針對"
L["TAUNTS_SUCCESS_MINE"] = "我的成功嘲諷"
L["TAUNTS_SUCCESS_OTHERS"] = "他人的成功嘲諷"

L["TAUNTS_FAILED_HEADER"] = "失敗的嘲諷"
L["TAUNTS_FAILED_DESC"] =
	"未命中、被抵抗，或打在免疫目標上的嘲諷。怪物沒有易主，而畫面上也不會有任何提示。"
L["TAUNTS_FAILED_ENABLE"] = "啟用失敗嘲諷提示，針對"
L["TAUNTS_FAILED_MINE"] = "我的失敗嘲諷"
L["TAUNTS_FAILED_OTHERS"] = "他人的失敗嘲諷"

L["TAUNTS_AOE_HEADER"] = "群體嘲諷"
L["TAUNTS_AOE_DESC"] =
	"一次抓住周圍所有目標的嘲諷，而不是只針對一個目標。每次施放都會回報，不論打到什麼，即使隊伍裡沒有坦克也一樣。"
L["TAUNTS_AOE_ENABLE"] = "啟用群體嘲諷提示"
L["TAUNTS_AOE_MINE"] = "我的群體嘲諷"
L["TAUNTS_AOE_OTHERS"] = "他人的群體嘲諷"

L["TAUNTS_ABILITIES_DESC"] =
	'取消勾選某個嘲諷即可不再追蹤它。旁邊的下拉選單可選擇"單體"或"群體"。'
-- The same intro on a client where no taunt's kind can be picked, so no row carries a dropdown.
L["TAUNTS_ABILITIES_DESC_NO_CHOICE"] = "取消勾選某個嘲諷即可不再追蹤它。"
L["TAUNTS_KIND_SINGLE"] = "單體"
L["TAUNTS_KIND_AOE"] = "群體"
L["TAUNTS_KIND_DESC"] =
	'這個嘲諷一次抓住少數幾個敵人，因此兩種方式都可以。選擇"單體"時，會在"成功的嘲諷"中逐一回報被嘲諷的目標，並在"失敗的嘲諷"中回報失手。選擇"群體"時，只在"群體嘲諷"中回報施放，不回報失手。'

--------------------------------------------------------------------------------
-- Interrupts
--------------------------------------------------------------------------------

L["INTERRUPTS_SUMMARY"] = "打斷能讓敵人的法術在施放到一半時停下來。"
L["INTERRUPTS_ENABLE"] = "啟用打斷監看"

L["INTERRUPTS_ALERT_HEADER"] = "成功的打斷"
L["INTERRUPTS_ALERT_DESC"] = "施法到一半被中止。會說出是誰打斷的，以及打斷了什麼。"
L["INTERRUPTS_ALERT_ENABLE"] = "啟用成功打斷提示，針對"
L["INTERRUPTS_ALERT_MINE"] = "我的成功打斷"
L["INTERRUPTS_ALERT_OTHERS"] = "他人的成功打斷"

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
	"播報你自己的嘲諷和打斷。WoW Forever 對插件隱藏了戰鬥的其餘部分，所以這就是 Control Freak 在這裡能看到的全部。"
L["TAB_FOREVER"] = "WoW Forever"
L["FOREVER_SUMMARY"] =
	"WoW Forever 對插件隱藏了大部分戰鬥，所以 Control Freak 在這裡只回報你自己的嘲諷和打斷。它無法判斷嘲諷是否生效，也看不到其他任何人的施放。"
L["FOREVER_FEATURE_OFF"] = '%s已在"%s"頁面關閉。'
L["FOREVER_MINE_DESC"] = "你自己的施放，不包括你寵物的。"

L["FOREVER_TAUNTS_DESC"] =
	"你自己的嘲諷，以及你對其使用的怪物。WoW Forever 不會告訴插件嘲諷是否生效，所以你每次施放都會回報。"
L["FOREVER_TAUNTS_ENABLE"] = "啟用嘲諷提示"
L["FOREVER_TAUNTS_MINE"] = "我的嘲諷"
L["FOREVER_TAUNTS_PET"] = "我的寵物的嘲諷"
L["FOREVER_TAUNTS_PET_DESC"] = "你寵物的施放：獵人寵物的低吼、虛空行者的受難。"
L["FOREVER_AOE_DESC"] =
	"一次抓住周圍所有目標的嘲諷，而不是只針對一個目標。每次施放都會回報。"

L["FOREVER_INTERRUPTS_DESC"] =
	"你在施放到一半時中止的一次施法。WoW Forever 隱藏了被打斷的是哪個法術，所以這則提示只會說出你的打斷技能和怪物。"
L["FOREVER_INTERRUPTS_ENABLE"] = "啟用成功打斷提示"

L["FOREVER_TAUNTS_MINIMAP_SUMMARY"] = "你自己的嘲諷、你寵物的嘲諷和群體嘲諷。"
L["FOREVER_INTERRUPTS_MINIMAP_SUMMARY"] = "你自己的打斷。"

--------------------------------------------------------------------------------
-- Fears
--------------------------------------------------------------------------------

L["FEARS_SUMMARY"] = "恐懼會讓敵人四散奔逃，把一整波怪撒得滿屋子都是。"
L["FEARS_ENABLE"] = "啟用恐懼監看"

L["FEARS_ALERT_HEADER"] = "成功的恐懼"
L["FEARS_ALERT_DESC"] =
	"把怪物撒到坦克搆不著之處的恐懼。群體恐懼每次施放都會回報，不論打到什麼。單體恐懼只在生效時回報，因為被抵抗或免疫都沒讓任何怪物移動。"
L["FEARS_ALERT_ENABLE"] = "啟用成功恐懼提示"
L["FEARS_ALERT_MINE"] = "我的成功恐懼"
L["FEARS_ALERT_OTHERS"] = "他人的成功恐懼"

L["FEARS_ABILITIES_DESC"] = "取消勾選某個恐懼技能即可不再追蹤它。"

--------------------------------------------------------------------------------
-- Incapacitated
--------------------------------------------------------------------------------

L["INCAPACITATED_SUMMARY"] =
	"在你失去角色控制的那一刻告訴隊伍，好讓別人替你補位。被恐懼的坦克和被沉默的治療者，是最需要開口的兩個人，偏偏也是當下最無法開口的兩個人。"
L["INCAPACITATED_ENABLE"] = "啟用失控監看"

L["INCAPACITATED_HEADER"] = "自身失控"
L["INCAPACITATED_DESC"] =
	"當你中了昏迷、恐懼、沉默或其他讓你無法作戰的效果時告訴隊伍：中了什麼、誰施放的、持續多久，以及有沒有人能解除。"
--[[
    No trailing preposition and nothing beside it: this alert has no target
    ladder, and its "Long" threshold is a row of its own, above the two rows it
    names.
]]
L["INCAPACITATED_ALERT_ENABLE"] = "啟用失控提示"
--[[
    The only pair of rows in the add-on that is not My and Others'. The game
    reports the player's own losses of control and nobody else's, so "whose"
    has one answer; how LONG it lasts is the question with two.

    TRANSLATORS: keep the quotes around Long in the caption. They mark it as the
    word the two rows below are named after rather than as an adjective.
]]
L["INCAPACITATED_LONG_CAPTION"] = '"長時間"失控門檻'
L["INCAPACITATED_LONG_CAPTION_DESC"] =
	"失去控制要持續多久才算長時間，低於這個門檻的就算短時間。兩者都不會被丟掉：下面兩列分別決定它們送到哪裡，而且預設送往不同的地方。"
-- The caption's dropdown: the first reads for 1 only, the second for 2 to 10.
L["INCAPACITATED_THRESHOLD_ONE"] = "%d 秒"
L["INCAPACITATED_THRESHOLD"] = "%d 秒"
L["INCAPACITATED_SHORT"] = "我的短時間失控"
L["INCAPACITATED_SHORT_DESC"] =
	"你失去控制的時間短於上面設定的長度。預設只顯示在你自己的視窗：一個在別人來得及替你補位之前就結束的昏迷，只是解釋了你為什麼剛剛損失一個公共冷卻，不關別人的事。"
L["INCAPACITATED_LONG"] = "我的長時間失控"
L["INCAPACITATED_LONG_DESC"] =
	"你失去控制的時間達到上面設定的長度。預設在隊伍中通報，在團隊中只顯示給自己：這種情況別人才有時間應對，而你是唯一沒辦法開口的人。完全沒有持續時間的效果，例如精神控制，算作長時間。"

L["INCAPACITATED_EFFECTS_HEADER"] = "包含的效果"
L["INCAPACITATED_EFFECTS_DESC"] = "取消勾選某個效果即可不再回報它。"

L["INCAPACITATED_STUN"] = "包含昏迷"
L["INCAPACITATED_STUN_DESC"] = "完全失去控制，站在原地不動。沉睡也算作昏迷。"
L["INCAPACITATED_FEAR"] = "包含恐懼"
L["INCAPACITATED_FEAR_DESC"] = "完全失去控制，朝隨機方向亂跑。怪物也會跟著你跑。"
L["INCAPACITATED_CHARM"] = "包含精神控制"
L["INCAPACITATED_CHARM_DESC"] =
	"完全落入別人的控制。通常是這份清單上最糟的情況，而且通常沒有時限。"
L["INCAPACITATED_CONFUSE"] = "包含困惑"
L["INCAPACITATED_CONFUSE_DESC"] = "完全失去控制，朝隨機方向亂走。"
L["INCAPACITATED_SILENCE"] = "包含沉默"
L["INCAPACITATED_SILENCE_DESC"] =
	"無法施放法術。德魯伊或聖騎士的嘲諷是法術，所以這代表嘲諷不會來了。"
L["INCAPACITATED_PACIFY"] = "包含平靜"
L["INCAPACITATED_PACIFY_DESC"] = "無法攻擊，但仍然可以施放法術。"
L["INCAPACITATED_SCHOOL_INTERRUPT"] = "包含法術封鎖"
L["INCAPACITATED_SCHOOL_INTERRUPT_DESC"] =
	"無法施放某一系的法術。如果你用法術嘲諷，這一項就值得開啟，因為被封鎖自然系或神聖系法術的德魯伊或聖騎士，就沒有嘲諷可用。"
L["INCAPACITATED_ROOT"] = "包含定身"
L["INCAPACITATED_ROOT_DESC"] = "無法移動。被定身的坦克仍然按得到嘲諷，所以怪物跑不掉。"
L["INCAPACITATED_DISARM"] = "包含繳械"
L["INCAPACITATED_DISARM_DESC"] = "無法用武器攻擊。和定身一樣，嘲諷按鈕仍然有效。"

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
	"隊伍裡的坦克一旦死亡，第一時間得知。這是唯一會改變其他人下一步該做什麼的死亡，而四十個團隊頭像是最難注意到它的地方。"
L["TANK_DEATHS_ENABLE"] = "啟用坦克死亡監看"

L["TANK_DEATHS_ALERT_HEADER"] = "坦克死亡"
L["TANK_DEATHS_ALERT_DESC"] =
	"在團隊中，只計入被指派為主坦克的玩家，也包括你自己，隊伍搜尋器的職責在團隊中不起任何作用。在隊伍中，計入在隊伍搜尋器中選擇了坦克職責的人。兩者都沒有的坦克死亡時不會回報。"
L["TANK_DEATHS_ALERT_ENABLE"] = "啟用坦克死亡提示"
L["TANK_DEATHS_ALERT_MINE"] = "我的死亡"
L["TANK_DEATHS_ALERT_MINE_DESC"] = "你在當坦克時自己的死亡。"
L["TANK_DEATHS_ALERT_OTHERS"] = "他人的坦克死亡"
L["TANK_DEATHS_ALERT_OTHERS_DESC"] = "你隊伍中其他正在當坦克的人的死亡。"

L["TANK_DEATHS_CLASS_HEADER"] = "依職業的死亡"
L["TANK_DEATHS_CLASS_DESC"] = "其餘所有死亡，依職業列出，挑你想盯的。"
L["TANK_DEATHS_CLASS_ROW_DESC"] = "隊伍中的%s死亡時提示。"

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
	"當你的同職業玩家使用冷卻技能時收到通知，好讓你也屈服於同儕壓力。"
L["PEER_PRESSURE_ENABLE"] = "啟用同儕壓力"

L["PEER_PRESSURE_ALERT_HEADER"] = "冷卻技能"
L["PEER_PRESSURE_ALERT_DESC"] =
	'你隊伍中同職業玩家使用了冷卻技能，就是提示你也該用上自己的。只回報你自己的職業，哪些冷卻技能計入由"追蹤的技能"決定。'
L["PEER_PRESSURE_ALERT_ENABLE"] = "啟用冷卻技能提示"
L["PEER_PRESSURE_ALERT_MINE"] = "我的冷卻技能"
L["PEER_PRESSURE_ALERT_MINE_DESC"] = "你自己被追蹤的冷卻技能。"
L["PEER_PRESSURE_ALERT_OTHERS"] = "他人的冷卻技能"
L["PEER_PRESSURE_ALERT_OTHERS_DESC"] = "你隊伍中其他同職業玩家使用的被追蹤冷卻技能。"

L["PEER_PRESSURE_ABILITIES_DESC"] =
	"取消勾選某個冷卻技能即可不再追蹤它。只會回報你自己職業的冷卻技能。"

--------------------------------------------------------------------------------
-- Bad Mages
--------------------------------------------------------------------------------

L["BAD_MAGES_SUMMARY"] = "做了某件事、把怪困在坦克搆不著的地方的法師。"
L["BAD_MAGES_ENABLE"] = "啟用搗蛋法師監看"

L["BAD_MAGES_ALERT_HEADER"] = "新星"
L["BAD_MAGES_ALERT_DESC"] = "提示冰霜新星，它會把一波怪凍在原地，讓坦克搆不著。"
L["BAD_MAGES_ALERT_ENABLE"] = "啟用新星提示"
L["BAD_MAGES_ALERT_MINE"] = "我的新星"
L["BAD_MAGES_ALERT_OTHERS"] = "他人的新星"
L["BAD_MAGES_WHISPER_ENABLE"] = "密語法師"
L["BAD_MAGES_WHISPER_ENABLE_DESC"] =
	"給法師發一則密語，請他把冰霜新星留到緊急時刻再用。就算你隊伍裡有好幾個人在用 Control Freak，也只會發出一則。"
L["BAD_MAGES_COOLDOWN_DESC"] =
	"同一個法師觸發新星提示後，針對他保持安靜的時間。這段時間涵蓋顯示、音效、通報和密語，所以每次拉怪都放新星的法師不會洗版你的視窗。"

--------------------------------------------------------------------------------
-- Bad Parry Monkeys
--------------------------------------------------------------------------------

L["BAD_PARRY_MONKEYS_SUMMARY"] =
	"沒在坦怪、卻站在首領面前被招架的玩家。每一次招架都會加快首領對坦克的下一次揮擊。"
L["BAD_PARRY_MONKEYS_ENABLE"] = "啟用搗蛋招架猴監看"

L["BAD_PARRY_MONKEYS_ALERT_HEADER"] = "招架"
L["BAD_PARRY_MONKEYS_ALERT_DESC"] =
	"有人被自己沒在坦的怪物招架，就代表他正站在怪物面前。每一次招架都會加快那隻怪物對仇恨持有者的下一次揮擊。"
L["BAD_PARRY_MONKEYS_ALERT_ENABLE"] = "啟用招架提示，針對"
L["BAD_PARRY_MONKEYS_ALERT_MINE"] = "我被招架"
L["BAD_PARRY_MONKEYS_ALERT_MINE_DESC"] = "怪物招架了你的攻擊。"
L["BAD_PARRY_MONKEYS_ALERT_OTHERS"] = "他人被招架"
L["BAD_PARRY_MONKEYS_ALERT_OTHERS_DESC"] = "怪物招架了你隊伍中其他人的攻擊。"
L["BAD_PARRY_MONKEYS_IGNORE_TANKS"] = "忽略坦克"
L["BAD_PARRY_MONKEYS_IGNORE_TANKS_DESC"] =
	"攻擊被招架的玩家是坦克時保持安靜：在團隊中被指派為主坦克，或在隊伍中於隊伍搜尋器裡選了坦克職責。副坦站在首領面前是為了換坦嘲諷，這不是需要密語提醒的錯誤。你自己被招架仍會回報。"
L["BAD_PARRY_MONKEYS_IGNORE_PETS"] = "忽略寵物"
L["BAD_PARRY_MONKEYS_IGNORE_PETS_DESC"] =
	"被招架的是寵物時保持安靜，你自己的寵物也算。寵物站在主人派牠去的地方，一條寫著寵物名字的提示，隊伍裡沒人能據此做什麼。無論如何都不會密語寵物。"
L["BAD_PARRY_MONKEYS_WHISPER"] = "密語肇事者"
L["BAD_PARRY_MONKEYS_WHISPER_DESC"] =
	"給肇事者發一則密語，請他移到怪物背後。就算你隊伍裡有好幾個人在用 Control Freak，也只會發出一則。"
L["BAD_PARRY_MONKEYS_COOLDOWN_DESC"] =
	"同一個肇事者觸發招架警告後，針對他保持安靜的時間。這段時間涵蓋顯示、音效、通報和密語，因為還沒移動的人，不需要怪物每揮一次就被提醒一次。"

--[[
    Parry Monkey, the section under Parries: the player owning up to their own
    parries, with a running count, every so often. TRANSLATORS: the message is
    the player's own words, so its default is a line a player would say about
    themselves.
]]
L["BAD_PARRY_MONKEYS_MONKEY_HEADER"] = "招架猴"
L["BAD_PARRY_MONKEYS_MONKEY_DESC"] =
	"當你沒在坦的團隊首領招架了你，就主動認錯，並附上你加入團隊以來被招架的總次數。每次招架都會計數，下方的冷卻決定你多久說一次。"
L["BAD_PARRY_MONKEYS_MONKEY_ENABLE"] = "啟用招架猴提示"
L["BAD_PARRY_MONKEYS_MONKEY_MINE"] = "我的認錯"
L["BAD_PARRY_MONKEYS_MONKEY_MINE_DESC"] = "你自己被招架，用你自己的話說出來。"
L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE"] = "訊息"
L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE_DESC"] =
	"你的認錯要說什麼。次數接在後面，每次你加入團隊時都會從零重新計算。"
L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE_DEFAULT"] = "我是一隻搗蛋的招架猴！"
L["BAD_PARRY_MONKEYS_MONKEY_COOLDOWN"] = "冷卻"
L["BAD_PARRY_MONKEYS_MONKEY_COOLDOWN_DESC"] =
	"認錯之後保持安靜的時間。這段期間的招架照樣計數，所以下一次認錯會帶上全部次數。"

--------------------------------------------------------------------------------
-- Bad Pets
--------------------------------------------------------------------------------

L["BAD_PETS_SUMMARY"] = "把仇恨技能留在自動施放狀態的獵人和術士寵物。"
L["BAD_PETS_ENABLE"] = "啟用搗蛋寵物監看"

L["BAD_PETS_ALERT_HEADER"] = "寵物嘲諷"
L["BAD_PETS_ALERT_DESC"] =
	"開著自動施放、把怪物從坦克身上拉走的寵物，通常主人自己毫無察覺。"
L["BAD_PETS_ALERT_ENABLE"] = "啟用寵物嘲諷提示，針對"
L["BAD_PETS_ALERT_MINE"] = "我的寵物嘲諷"
L["BAD_PETS_ALERT_OTHERS"] = "他人的寵物嘲諷"
-- Check My Pet When I Enter a Dungeon, on the Bad Pets tab and the WoW Forever page.
L["PET_CHECK"] = "進入地城時檢查我的寵物"
L["PET_CHECK_DESCRIPTION"] =
	"當你帶著嘲諷處於自動施放的寵物進入地城或團隊副本時，向你顯示一則提醒。其他人看不到。"
-- Printed to the player alone. TRANSLATORS: %s is the pet's name, then the taunt's spell link.
L["PET_CHECK_LINE"] = "你的寵物 %s 的 %s 處於自動施放。在寵物快捷列上右鍵點擊它即可關閉。"
L["BAD_PETS_WHISPER_ENABLE"] = "密語寵物主人"
L["BAD_PETS_WHISPER_ENABLE_DESC"] =
	"給寵物主人發一則密語，說明怎麼關閉自動施放。就算你隊伍裡有好幾個人在用 Control Freak，也只會發出一則。"
L["BAD_PETS_COOLDOWN_DESC"] =
	"同一隻寵物觸發提示後，針對牠保持安靜的時間。這段時間涵蓋顯示、音效、通報和密語，所以開著自動施放的寵物不會洗版你的視窗，牠的主人也不會每隔幾秒就被密語一次。"

L["BAD_PETS_ABILITIES_DESC"] = "取消勾選某個寵物技能即可不再追蹤它。"

--------------------------------------------------------------------------------
-- Bad Priests
--------------------------------------------------------------------------------

L["BAD_PRIESTS_SUMMARY"] = "治療者做了對坦克弊大於利的事。"
-- Shown only on a client whose data has no Power Word: Shield row, which among the shipped ones is Season of Discovery's.
L["BAD_PRIESTS_DISCOVERY_STATUS"] =
	"探索賽季永遠不會提示幫倒忙的護盾：靈魂之力符文會把怒氣還給坦克，而且插件看不到其他玩家的符文。"
L["BAD_PRIESTS_ENABLE"] = "啟用搗蛋牧師監看"

L["BAD_PRIESTS_HEADER"] = "幫倒忙的護盾"
L["BAD_PRIESTS_DESC"] =
	"提示落在正在坦怪的德魯伊或戰士身上的真言術：盾。怒氣來自承受的傷害，而護盾吸收的傷害不會產生怒氣，所以一個好心的盾，反而讓坦克缺少用來穩住仇恨的怒氣。開怪前套在還沒進入戰鬥的坦克身上的盾不算。"
L["BAD_PRIESTS_ALERT_ENABLE"] = "啟用幫倒忙護盾提示"
L["BAD_PRIESTS_HEALTH_DESC"] =
	'坦克的生命值要掉到多低，上盾才不算失誤。對快死的人上盾是正確的判斷，所以生命值低於你在這裡選的數值時，警告會保持安靜。選擇"總是"就會聽到每一個盾的提示。'
L["BAD_PRIESTS_HEALTH_ALWAYS"] = "總是"
L["BAD_PRIESTS_HEALTH_EXCEPT"] = "生命值低於 %d%% 時除外"
-- The one row: the report is about somebody else's cast, so it is not "My" anything.
L["BAD_PRIESTS_REPORT"] = "幫倒忙護盾警告"
L["BAD_PRIESTS_REPORT_DESC"] =
	'有人對怒氣坦克上盾。這裡沒有"我的"和"他人的"兩列之分：施法的是治療者，吃虧的是坦克。'
L["BAD_PRIESTS_SELF_ONLY"] = "擔任德魯伊或戰士坦克時"
L["BAD_PRIESTS_SELF_ONLY_DESC"] =
	"只在盾落在你身上，而且你是正在坦怪的德魯伊或戰士時才警告。關閉這一項，隊伍中任何以這兩種職業坦怪的人被上盾時，你都會收到提示。"
L["BAD_PRIESTS_WHISPER"] = "密語施法者"
L["BAD_PRIESTS_WHISPER_DESC"] =
	"給上盾的人發一則密語，說明為什麼這樣反而有害。就算你隊伍裡有好幾個人在用 Control Freak，也只會發出一則。"
L["BAD_PRIESTS_COOLDOWN_DESC"] =
	"同一個施法者觸發護盾警告後，針對他保持安靜的時間。這段時間涵蓋顯示、音效、通報和密語，因為一個冷卻一好就上盾的治療者，不該洗版你的視窗。"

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
	"仍在測試階段，因此預設關閉。開場落空和護甲削弱在坦克工具下各有自己的頁面。"
L["TANKING_TOOLS_ENABLE"] = "啟用坦克工具"
L["TANKING_TOOLS_MINIMAP_SUMMARY"] = "開場落空和護甲削弱。"

L["TANKING_TOOLS_COLD_OPENER_HEADER"] = "開場落空"
L["TANKING_TOOLS_COLD_OPENER_DESC"] =
	"提示你自己沒能命中的開場攻擊：開怪最初幾秒內的未命中、閃躲、招架、格擋、抵抗或免疫。這些是從未產生的仇恨，偏偏發生在最要緊的時刻。"
L["TANKING_TOOLS_COLD_OPENER_ENABLE"] = "啟用開場落空提示，針對"
L["TANKING_TOOLS_COLD_OPENER_MINE"] = "我的開場落空"
L["TANKING_TOOLS_COLD_OPENER_MINE_DESC"] = "你自己沒能命中的開場技能。"
-- The caption before the window dropdown: "Within [10 Seconds of the Pull]".
L["TANKING_TOOLS_COLD_OPENER_WITHIN"] = "限定在"
L["TANKING_TOOLS_COLD_OPENER_WINDOW"] = "開怪後 %d 秒內"
L["TANKING_TOOLS_COLD_OPENER_WINDOW_DESC"] =
	"開怪後多久之內，被避開的技能仍然算數。計時從 Control Freak 第一次看到那隻怪物時開始，而且只有技能算數：自動攻擊落空得太頻繁，算不上什麼新聞。"

L["TANKING_TOOLS_ARMOR_HEADER"] = "護甲削弱"
L["TANKING_TOOLS_ARMOR_DESC"] =
	'回報隊伍花了多久削掉目標的護甲：五層破甲攻擊，或盜賊的破甲。在下方勾選某個"包含"項目，它也會等待那個削弱效果，但只在隊伍中真的有人能施放時才會等。'
L["TANKING_TOOLS_ARMOR_ENABLE"] = "啟用護甲削弱提示，針對"
-- The one row: the report is the group's, so it is not "My" anything.
L["TANKING_TOOLS_ARMOR_REPORT"] = "護甲削弱報告"
L["TANKING_TOOLS_ARMOR_REPORT_DESC"] =
	'隊伍削減目標的護甲。這裡沒有"我的"和"他人的"兩列之分：這是全隊的成果，報告給你知道。'
L["TANKING_TOOLS_ARMOR_FAERIE_FIRE"] = "包含精靈之火"
L["TANKING_TOOLS_ARMOR_FAERIE_FIRE_DESC"] =
	"回報前等待精靈之火，無論德魯伊施放的是哪一個版本。隊伍中沒有德魯伊時忽略這一項。"
L["TANKING_TOOLS_ARMOR_RECKLESSNESS"] = "包含魯莽詛咒"
L["TANKING_TOOLS_ARMOR_RECKLESSNESS_DESC"] = "回報前等待魯莽詛咒。隊伍中沒有術士時忽略這一項。"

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
L["MESSAGE_LANGUAGE"] = "訊息語言"
L["MESSAGE_LANGUAGE_DESCRIPTION"] =
	"其他玩家看到的語言：Control Freak 發送的每則密語，以及它向你的隊伍或團隊通報的每一行。你自己的聊天視窗仍是遊戲語言，連結裡的法術名稱來自你的遊戲，所以保持原樣。"
L["MESSAGE_CAPTION"] = "密語"
L["MESSAGE_CAPTION_DESCRIPTION"] = "密語的內容。留空則不發送。"
L["MESSAGE_SIGN_DESCRIPTION"] =
	"附加在 Control Freak 發送的每則訊息後，讓對方知道訊息來自哪裡。它不在輸入框裡，所以無法刪除。"
L["MESSAGE_RESET_DESCRIPTION"] = "恢復此語言的預設文字。"
L["MESSAGE_TOKENS"] = "預留位置："
L["MESSAGE_TOKEN_NOVA_NAME"] = "法師的名字"
L["MESSAGE_TOKEN_NOVA_SPELL"] = "冰霜新星"
L["MESSAGE_TOKEN_PARRY_NAME"] = "肇事者的名字"
L["MESSAGE_TOKEN_PARRY_TARGET"] = "他站在其面前的怪物"
L["MESSAGE_TOKEN_PET_NAME"] = "主人的名字"
L["MESSAGE_TOKEN_PET_PET"] = "寵物的名字"
L["MESSAGE_TOKEN_PET_SPELL"] = "技能"
L["MESSAGE_TOKEN_PET_TARGET"] = "被擊中的怪物，或周圍的所有敵人"
L["MESSAGE_TOKEN_SHIELD_NAME"] = "施法者的名字"
L["MESSAGE_TOKEN_SHIELD_SPELL"] = "護盾"
L["MESSAGE_TOKEN_SHIELD_TANK"] = "被施放護盾的坦克"
L["MESSAGE_TOO_LONG"] = "太長，無法發送：將改為發送預設文字，你輸入的內容會保留。"
L["MESSAGE_SEND_TEST"] = "發送測試給我"
L["MESSAGE_SEND_TEST_DESCRIPTION"] = "把這則訊息密語給你自己，讓你看到對方將看到的樣子。"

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
L["UNKNOWN_SOURCE"] = "某人"
L["UNKNOWN_CASTER"] = "未知施法者"
L["UNKNOWN_TARGET"] = "未知目標"
L["UNKNOWN_SPELL"] = "未知法術"

L["TAUNT_SUCCESS"] = "嘲諷！%s 使用 %s，目標 %s。"
L["TAUNT_AOE"] = "群體嘲諷！%s 使用 %s。"
L["TAUNT_MISSED"] = "嘲諷失敗！%s 的 %s 未命中 %s。"
L["TAUNT_RESISTED"] = "嘲諷失敗！%s 的 %s 被 %s 抵抗了。"
--[[
    The one failure format that leads with the MOB rather than the taunter,
    because the immunity is the news and the other three formats have no news
    beyond "it did not land".

    TRANSLATORS: %s is, in order: mob, taunter, taunt. This is the ONLY taunt
    format whose first %s is not the player who cast it.
]]
L["TAUNT_IMMUNE"] = "嘲諷失敗！%s 免疫：%s 使用了 %s。"
L["TAUNT_FAILED"] = "嘲諷失敗！%s 的 %s 對 %s 沒有生效。"
L["INTERRUPT"] = "打斷！%s 用 %s 打斷了 %s 的 %s。"
--[[
    WoW Forever's lines. The game hides which spell an interrupt stopped, so
    "a cast" stands where INTERRUPT names it. The _NO_TARGET pair is for a mob
    whose name the game hid; those print to the player alone.

    TRANSLATORS: %s is, in order: player, spell, [mob].
]]
L["FOREVER_TAUNT_NO_TARGET"] = "嘲諷！%s 使用 %s。"
L["FOREVER_INTERRUPT"] = "打斷！%s 用 %s 打斷了 %s 的施法。"
L["FOREVER_INTERRUPT_NO_TARGET"] = "打斷！%s 用 %s 打斷了一次施法。"

L["FEAR_SUCCESS"] = "恐懼！%s 使用 %s，目標 %s。"
L["FEAR_AOE"] = "群體恐懼！%s 使用 %s。"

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
L["INCAPACITATED"] = "%s失控 %s！%s 中了 %s（%s），來自 %s。"
L["INCAPACITATED_PLAIN"] = "%s失控 %s！%s 中了 %s，來自 %s。"
L["INCAPACITATED_INDEFINITE"] = "%s失控！%s 中了 %s（%s），來自 %s。"
L["INCAPACITATED_PLAIN_INDEFINITE"] = "%s失控！%s 中了 %s，來自 %s。"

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
L["INCAPACITATED_ROLE_TANK"] = "坦克"
L["INCAPACITATED_ROLE_HEALER"] = "治療者"

--[[
    The length, as its own phrase rather than a bare number with "seconds" in the
    format, so the singular does not need two more formats beside the four
    above. Always a whole number: the handler rounds UP, because a fear reported
    as 5.9 promises a taunt back sooner than it is coming.

    TRANSLATORS: the handler reads exactly these two, the first for 1 and the
    second for every other count, so a language with more number forms words
    the second to read for any count. An abbreviated unit does.
]]
L["INCAPACITATED_SECOND"] = "%d 秒"
L["INCAPACITATED_SECONDS"] = "%d 秒"

--[[
    The four debuff types a player can take off. They name the class that can
    help -- Magic is a priest or paladin, Curse a mage or druid -- so they are
    the half of the line a tank cannot act on alone.

    TRANSLATORS: use the client's own words for these, the ones on the debuff
    tooltips, not a literal translation of the English.
]]
L["DISPEL_MAGIC"] = "魔法"
L["DISPEL_CURSE"] = "詛咒"
L["DISPEL_DISEASE"] = "疾病"
L["DISPEL_POISON"] = "中毒"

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
L["TANK_DEATHS_TANK_LINE"] = "坦克倒了！%s 死亡。"
L["TANK_DEATHS_CLASS_LINE"] = "%s倒了！%s 死亡。"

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
L["SHIELD_WARNING"] = "幫倒忙的盾！%s 把 %s 施放在 %s 身上。"

L["BAD_PET"] = "搗蛋寵物！%s 的寵物 %s 使用 %s，目標 %s。"
L["BAD_PET_AOE"] = "搗蛋寵物！%s 的寵物 %s 使用 %s。"
L["BAD_PET_UNKNOWN_OWNER"] = "搗蛋寵物！%s 使用 %s，目標 %s。"
L["BAD_PET_UNKNOWN_OWNER_AOE"] = "搗蛋寵物！%s 使用 %s。"

L["COLD_OPENER_MISS"] = "小心！%s 的 %s 未命中 %s。"
L["COLD_OPENER_DODGE"] = "小心！%s 的 %s 被 %s 閃躲。"
L["COLD_OPENER_PARRY"] = "小心！%s 的 %s 被 %s 招架。"
L["COLD_OPENER_BLOCK"] = "小心！%s 的 %s 被 %s 格擋。"
L["COLD_OPENER_IMMUNE"] = "小心！%s 的 %s 被 %s 免疫。"
L["COLD_OPENER_RESIST"] = "小心！%s 的 %s 被 %s 抵抗。"

L["ARMOR_REPORT"] = "護甲已削弱！%s 花了 %s 秒變得脆弱。"

L["PARRY_WARNING"] = "招架加速！%s 正站在 %s 面前。"
-- Parry Monkey's line. TRANSLATORS: %s is the player's own message, %d the count since joining the raid group.
L["PARRY_CONFESSION"] = "%s (x%d)"

L["NOVA"] = "新星！%s 使用 %s，目標 %s。"
L["NOVA_AOE"] = "群體新星！%s 使用 %s。"

--[[
    Opens on a bang naming the news, like every other alert line.

    TRANSLATORS: %s in PEER_PRESSURE_TARGET is, in order: caster, spell, and
    the friendly player it was cast on. The target is a player, never a mob.
]]
L["PEER_PRESSURE"] = "同儕壓力！%s 使用 %s。"
L["PEER_PRESSURE_TARGET"] = "同儕壓力！%s 使用 %s，目標 %s。"

local L = LibStub("AceLocale-3.0"):NewLocale("ControlFreak", "koKR")
if not L then
	return
end

--------------------------------------------------------------------------------
-- Identity
--------------------------------------------------------------------------------

L["ADDON_TITLE"] = "Control Freak"
L["ADDON_SHORT_NAME"] = "Control Freak"
L["OPTIONS_DESCRIPTION"] =
	"도발, 차단, 공포, 탱커 사망, 말썽쟁이 소환수, 무기 막기, 방어도 감소 등 전투의 중요한 순간을 알려 주는 전투 알림 애드온입니다. 원하는 대로 설정할 수 있는 알림으로 누가 도발했는지, 무엇이 실패했는지, 누가 시전을 차단했는지, 무슨 일이 일어났는지 확인하세요."

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"버전 %s. 설정(이 메시지를 끄는 옵션 포함)은 설정 > 애드온 > Control Freak에 있습니다. 이 애드온이 마음에 드시나요? 친구에게 알려 주거나, CurseForge에서 즐겨찾기에 추가하거나, GitHub에서 별을 눌러 주세요. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "안전을 위해 전투 중에는 설정 창을 열 수 없습니다."

--------------------------------------------------------------------------------
-- General Panel
--------------------------------------------------------------------------------

L["ENABLE_WELCOME_MESSAGE"] = "환영 메시지 사용"
L["ENABLE_WELCOME_MESSAGE_DESC"] = "접속할 때 Control Freak 인사말을 표시합니다."
L["ENABLE_MINIMAP_BUTTON"] = "미니맵 버튼 사용"
L["ENABLE_MINIMAP_BUTTON_DESC"] = "미니맵에 Control Freak 버튼을 표시합니다."

L["OPTIONS_MASTER_SWITCH_HEADER"] = "전체 스위치"
L["OPTIONS_FEATURES_HEADER"] = "기능"
-- Each group's name, its switch's caption (on the root panel's Features and its own page), and that switch's tooltip, whose %s is the group's own name, then each group's page summary. The group page's other switches read each tab's own name (TAB_*).
L["OPTIONS_MONITORING_LABEL"] = "감시"
L["OPTIONS_NAUGHTY_LIST_LABEL"] = "말썽쟁이 명단"
L["OPTIONS_ENABLE_MONITORING"] = "감시 사용"
L["OPTIONS_ENABLE_NAUGHTY_LIST"] = "말썽쟁이 명단 사용"
L["OPTIONS_GROUP_ENABLE_DESC"] =
	"%s 아래의 모든 기능을 한 번에 끄거나 다시 켭니다. 각 기능은 자기 스위치를 그대로 유지하므로, 이 스위치를 다시 켜면 이전 상태 그대로 돌아옵니다."
L["OPTIONS_MONITORING_SUMMARY"] =
	"전투 중에 일어난 일입니다: 도발, 차단, 공포, 내 캐릭터의 행동 불가, 탱커 사망, 같은 직업 동료의 재사용 대기시간. '감시'를 끄면 여섯 가지가 한 번에 조용해지며, 각 기능은 자기 스위치를 그대로 유지합니다."
L["OPTIONS_NAUGHTY_LIST_SUMMARY"] =
	"탱커의 일을 어렵게 만드는 파티원입니다: 마법사의 회오리, 우두머리에게 무기 막기를 당하는 탱커 아닌 사람, 도발을 켜 둔 소환수, 분노 탱커에게 씌운 사제의 보호막. '말썽쟁이 명단'을 끄면 네 가지가 한 번에 조용해지며, 각 기능은 자기 스위치를 그대로 유지합니다."

L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/freak"
L["OPTIONS_COMMAND_DESCRIPTION"] = "이 애드온의 설정 창을 엽니다."

--[[
    The add-on's own switch. KILL_SWITCH names it in the status line a silenced
    page opens on, naming its REACH rather than the act of throwing it.
    KILL_SWITCH_ENABLE captions it under the General panel's Master Switch
    header, and KILL_SWITCH_ENABLE_DESC is that switch's tooltip.
]]
L["KILL_SWITCH"] = "모든 알림"
L["KILL_SWITCH_ENABLE"] = "Control Freak 사용"
L["KILL_SWITCH_ENABLE_DESC"] = "Control Freak의 모든 알림을 켜거나 끕니다."

--------------------------------------------------------------------------------
-- Feedback & Support Panel
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Control Freak의 레벨 업을 도와주세요"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"이 애드온은 이 게임을 사랑하고 모두가 최대한 즐겁게 플레이하기를 바라는 플레이어들이 만들었습니다. 후원을 요청하는 일은 절대 없을 것입니다. 우리의 작업이 여러분의 게임을 조금 더 즐겁게 만든다는 것이 진짜 보람입니다. 그렇다면 꼭 알려 주세요!"
L["OPTIONS_LEVEL_UP_WAYS"] =
	"더 많은 플레이어에게 닿을 수 있도록 도와주실 방법을 몇 가지 소개합니다."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• 의견 보내기: 버그를 찾으셨거나 아이디어가 있으신가요? Discord에서 알려 주세요. 여러분의 의견은 애드온을 개선하는 데 도움이 되며, 풀 리퀘스트도 언제나 환영합니다."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• 친구에게 알리기: 이 애드온을 좋아할 만한 분을 알고 계신가요? 알려 주세요. 입소문은 더 많은 플레이어가 좋은 애드온을 발견하는 데 도움이 됩니다."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• CurseForge 즐겨찾기: 아래 CurseForge 링크를 열고 로그인한 뒤 'Download' 버튼 아래의 별을 클릭하세요. 즐겨찾기는 더 많은 플레이어가 애드온을 발견하는 데 도움이 됩니다."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• GitHub 별표: 아래 GitHub 링크를 열고 로그인한 뒤 오른쪽 위의 'Star'를 클릭하세요. 별표는 프로젝트가 더 많은 무료 개발 도구를 받을 자격을 얻는 데 도움이 됩니다."
L["OPTIONS_LEVEL_UP_THANKS"] = "Control Freak을 선택해 주셔서 감사합니다!"

L["OPTIONS_FEEDBACK"] = "의견 및 지원"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "의견 및 지원 링크"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "링크를 복사하려면 해당 칸을 클릭한 다음 Ctrl+A, Ctrl+C를 누르세요."
L["OPTIONS_VERSION"] = "버전 %s"

--------------------------------------------------------------------------------
-- Mini-map Button
--------------------------------------------------------------------------------

-- The menu kit's words (Features/Menu-Kit.lua), under the same keys in every add-on that draws one.
L["MENU_ON"] = "켜짐"
L["MENU_OFF"] = "꺼짐"
L["MENU_TOGGLE"] = "전환"
L["MENU_MORE"] = "외 %d개"
L["MENU_MORE_FEATURES"] = "추가 기능"
L["MENU_FEATURE_COUNT_ON"] = "%d개 켜짐"
L["MENU_FEATURE_COUNT_OFF"] = "%d개 꺼짐"
L["MENU_OPTIONS"] = "Control Freak 설정"
--[[
    Each block's summary names everything its switch reaches, to show a player
    what there is to turn on. TRANSLATORS: keep each to two lines in the
    menu. TANKING_TOOLS_MINIMAP_SUMMARY, the third, sits with its tab below.
]]
L["MONITORING_MINIMAP_SUMMARY"] = "도발, 차단, 공포, 행동 불가, 탱커 사망, 또래 압력."
L["NAUGHTY_LIST_MINIMAP_SUMMARY"] =
	"얼음 회오리, 무기 막기 원숭이, 도발을 켜 둔 소환수, 분노 탱커에게 씌운 보호막."
-- The gray note under All Alerts in the menu while it's off, in place of the blocks it silences.
L["MINIMAP_ALL_ALERTS_OFF"] = "'모든 알림'이 꺼져 있어서 아무것도 알리지 않습니다."

--------------------------------------------------------------------------------
-- Feature Tabs
--------------------------------------------------------------------------------

-- In tab order.
L["TAB_TAUNTS"] = "도발"
L["TAB_INTERRUPTS"] = "차단"
L["TAB_FEARS"] = "공포"
L["TAB_INCAPACITATED"] = "행동 불가"
L["TAB_TANK_DEATHS"] = "탱커 사망"
L["TAB_PEER_PRESSURE"] = "또래 압력"
L["TAB_BAD_MAGES"] = "말썽쟁이 마법사"
L["TAB_BAD_PARRY_MONKEYS"] = "말썽쟁이 원숭이"
L["TAB_BAD_PETS"] = "말썽쟁이 소환수"
L["TAB_BAD_PRIESTS"] = "말썽쟁이 사제"
L["TAB_TANKING_TOOLS"] = "탱킹 도구"

--------------------------------------------------------------------------------
-- Feature Scope
--------------------------------------------------------------------------------

L["SCOPE_ENABLE_DESC"] = "이 기능을 켜거나 끕니다."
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
L["SCOPE_ROLE_TANK"] = "탱커일 때"
L["SCOPE_ROLE_HEALER"] = "힐러일 때"
L["SCOPE_ROLE_TANK_HEALER"] = "탱커 또는 힐러일 때"
L["SCOPE_ROLE_ALWAYS"] = "항상"
L["SCOPE_ROLE_DESC"] =
	"이 기능이 무언가를 알리려면 맡고 있어야 하는 역할입니다. 공격대에서는 메인 탱커로 지정되었을 때, 파티에서는 파티 찾기에서 방어 전담 역할을 선택했을 때 탱커로 인정됩니다. 공격대에서는 방어 전담 역할이 아무 의미도 없습니다. 파티 찾기에서 치유 전담 역할을 선택했을 때만 힐러로 인정됩니다. 치유에는 공격대 지정이 없기 때문입니다. '항상'을 고르면 이 조건을 따지지 않고 어떤 역할이든 작동합니다."
L["SCOPE_GROUP_HAS_TANK"] = "파티에 탱커가 있을 때"
L["SCOPE_GROUP_HAS_TANK_DESC"] =
	"파티에서 누군가 탱킹 중이고 아직 살아 있을 때만 작동합니다. 공격대에서는 지정된 메인 탱커만 해당하므로, 메인 탱커가 지정되지 않은 공격대는 Control Freak에게 탱커가 없는 것과 같습니다. 쓰러진 탱커는 탱커가 없는 것으로 칩니다. 바로 그때가 다른 누군가가 위협 수준을 붙잡아 주는 것이 도움이 되는 순간이기 때문입니다."
L["SCOPE_INSTANCE_ONLY"] = "인스턴스 안에 있을 때"
L["SCOPE_INSTANCE_ONLY_DESC"] = "던전과 공격대 안에서만 작동합니다."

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
L["STATUS_OFF"] = "꺼짐"
L["STATUS_ALL_ALERTS_OFF"] =
	"%s: %s. 그래서 이 페이지에서는 아무것도 알리지 않습니다. '%s' 스위치는 '%s' 페이지에 있습니다."
L["STATUS_FEATURE_OFF"] =
	"%s: %s. 그래서 이 페이지에서는 아무것도 알리지 않습니다. 스위치는 '%s' 페이지에 있습니다."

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
L["ALERT_SECTION_ENABLE_DESC"] = "이 알림을 켜거나 끕니다."
L["ALERT_SOUND"] = "소리 재생"
L["ALERT_SOUND_DESC"] = "이 알림이 발생할 때 소리를 재생합니다."
L["ALERT_SOUND_FILE_DESC"] = "이 알림이 재생할 소리를 고릅니다. 고르면 바로 재생됩니다."
-- The button under every alert's Example: prints that line to the player alone and plays its sound.
L["TRY_IT"] = "시험해 보기"
L["TRY_IT_DESCRIPTION"] =
	"이 알림의 문구를 내 채팅창에 출력하고 소리를 재생해, 전투 중에 보이는 그대로 보여 줍니다. 다른 사람에게는 보이지 않습니다."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] =
	"소리 재생을 켰는지와 상관없이 지금 이 소리를 재생합니다."
-- The button on a Reset row, under a text box the player can edit.
L["OPTIONS_RESET"] = "초기화"
L["SOUND_NONE"] = "없음"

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
L["ALERT_MINE_DESC"] = "내가 시전한 것입니다. 내 소환수의 시전도 포함됩니다."
L["ALERT_OTHERS_DESC"] = "파티에 있는 다른 모든 사람의 시전입니다."
-- The two column headers over a section's rows, then the Announce dropdown's three choices.
L["ALERT_PRINT_HEADER"] = "출력(나만)"
L["ALERT_ANNOUNCE_HEADER"] = "알리기"
L["ALERT_ANNOUNCE_NEVER"] = "안 함"
L["ALERT_ANNOUNCE_PARTY"] = "파티에서"
L["ALERT_ANNOUNCE_GROUP"] = "파티나 공격대에서"
L["ALERT_PRINT_DESC"] =
	"체크하면 이 줄이 알려지지 않을 때마다 내 대화창에 출력합니다. 혼자일 때, 알리기가 '안 함'일 때, '파티에서'가 공격대를 만났을 때, 그리고 전장이나 투기장 안에서입니다. 알린 줄은 이미 내 대화창에 보이므로 두 번 출력하지 않습니다."
L["ALERT_ANNOUNCE_DESC"] =
	"이 줄을 또 누가 보는지 정합니다. '파티에서'는 5인 이하 파티에서 파티 대화로 보내고, 공격대에서는 보내지 않습니다. '파티나 공격대에서'는 지금 속한 곳에 따라 파티나 공격대 대화로 보냅니다. 다른 사람의 행동을 공격대 전체에 중계하는 것은 애드온이 눈총을 받는 지름길이므로, 이 선택지는 한 번 생각해 볼 만합니다. 파티나 공격대에 있지 않을 때, 그리고 전장과 투기장 안에서는 아무것도 알리지 않습니다."
L["ALERT_AGAINST_DESC"] =
	"어떤 적을 셀지 정합니다. 각 선택지는 목록에서 그 아래에 있는 선택지를 모두 포함합니다. 우두머리는 해골 레벨(??)인 적입니다. 던전 우두머리에게는 해골 표시가 없어서 정예로 칩니다. '내 레벨+ 정예와 우두머리'를 고르면 던전 우두머리는 남기고 주변의 낮은 레벨 일반몹은 걸러 냅니다. '징표 대상은 항상 포함'이 선택되어 있으면 공격대 징표가 이 모든 설정보다 우선합니다."
L["TARGET_RUNG_ALL"] = "모든 적"
L["TARGET_RUNG_ELITE"] = "정예와 우두머리"
L["TARGET_RUNG_ELITE_0"] = "내 레벨+ 정예와 우두머리"
L["TARGET_RUNG_BOSS"] = "우두머리"
L["ALERT_MARKED_ALWAYS"] = "징표 대상은 항상 포함"
L["ALERT_MARKED_ALWAYS_DESC"] =
	"공격대 징표가 붙은 대상은 위의 대상 드롭다운에서 무엇을 골랐든 포함됩니다. 해골, 가위표 등 여덟 가지 모두 해당합니다. 징표는 파티가 중요한 무리를 가리키는 방법이므로, 누군가 징표를 붙인 적은 등급이나 레벨이 맞지 않는다는 이유로 빠지지 않습니다."

--[[
    The cooldown dropdown's own entries, built by ns.BuildCooldownValues from a
    list of seconds. Whole minutes read as minutes, and zero reads as "No
    Cooldown" rather than "0 Second Cooldown".

    TRANSLATORS: one format serves every count it is given, one minute and five
    alike, so word each to read for any number. An abbreviated unit does.
]]
L["COOLDOWN_NONE"] = "대기시간 없음"
L["COOLDOWN_SECONDS"] = "%d초 대기시간"
L["COOLDOWN_MINUTES"] = "%d분 대기시간"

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
L["SAMPLE_EXAMPLE"] = "예시"
L["SAMPLE_PLAYER"] = "Gogo"
L["SAMPLE_PET"] = "멍멍이"

--[[
    The Molten Core and Blackwing Lair bosses the Example lines name, dealt one
    per line.

    TRANSLATORS: use each boss's name exactly as your client writes it, title
    included, not a translation of the English.
]]
L["SAMPLE_BOSS_LUCIFRON"] = "루시프론"
L["SAMPLE_BOSS_MAGMADAR"] = "마그마다르"
L["SAMPLE_BOSS_GEHENNAS"] = "게헨나스"
L["SAMPLE_BOSS_GARR"] = "가르"
L["SAMPLE_BOSS_SHAZZRAH"] = "샤즈라"
L["SAMPLE_BOSS_GEDDON"] = "남작 게돈"
L["SAMPLE_BOSS_GOLEMAGG"] = "초열의 골레마그"
L["SAMPLE_BOSS_SULFURON"] = "설퍼론 사자"
L["SAMPLE_BOSS_MAJORDOMO"] = "청지기 이그젝큐투스"
L["SAMPLE_BOSS_RAGNAROS"] = "라그나로스"
L["SAMPLE_BOSS_RAZORGORE"] = "폭군 서슬송곳니"
L["SAMPLE_BOSS_VAELASTRASZ"] = "타락한 밸라스트라즈"
L["SAMPLE_BOSS_BROODLORD"] = "용기대장 래쉬레이어"
L["SAMPLE_BOSS_FIREMAW"] = "화염아귀"
L["SAMPLE_BOSS_EBONROC"] = "에본로크"
L["SAMPLE_BOSS_FLAMEGOR"] = "플레임고르"
L["SAMPLE_BOSS_CHROMAGGUS"] = "크로마구스"
L["SAMPLE_BOSS_NEFARIAN"] = "네파리안"

--------------------------------------------------------------------------------
-- Ability Lists
--------------------------------------------------------------------------------

L["TRACKED_HEADER"] = "추적 중인 기술"
L["ABILITIES_ITEMS"] = "아이템"
L["ABILITIES_CLASS_PET"] = "%s 소환수"

--------------------------------------------------------------------------------
-- Taunts
--------------------------------------------------------------------------------

L["TAUNTS_SUMMARY"] =
	"도발은 현재 위협 수준을 쥐고 있는 대상에게서 그것을 빼앗아 오는 기술입니다."
L["TAUNTS_ENABLE"] = "도발 감시 사용"

L["TAUNTS_SUCCESS_HEADER"] = "도발 성공"
L["TAUNTS_SUCCESS_DESC"] =
	"적중해서 다른 사람에게서 적을 빼앗아 온 도발입니다. 이미 도발한 사람을 때리고 있던 적에게 건 도발은 구원이 아니라 위협 수준 갱신이므로 조용히 넘어갑니다."
L["TAUNTS_SUCCESS_ENABLE"] = "도발 성공 알림 사용, 대상:"
L["TAUNTS_SUCCESS_MINE"] = "내 도발 성공"
L["TAUNTS_SUCCESS_OTHERS"] = "다른 사람의 도발 성공"

L["TAUNTS_FAILED_HEADER"] = "도발 실패"
L["TAUNTS_FAILED_DESC"] =
	"빗나갔거나, 저항당했거나, 면역인 대상에게 걸린 도발입니다. 적의 주인은 바뀌지 않았고, 화면에는 그 사실이 나타나지 않습니다."
L["TAUNTS_FAILED_ENABLE"] = "도발 실패 알림 사용, 대상:"
L["TAUNTS_FAILED_MINE"] = "내 도발 실패"
L["TAUNTS_FAILED_OTHERS"] = "다른 사람의 도발 실패"

L["TAUNTS_AOE_HEADER"] = "광역 도발"
L["TAUNTS_AOE_DESC"] =
	"대상 하나가 아니라 주위의 모든 적을 한 번에 끌어오는 도발입니다. 무엇에 맞든 시전할 때마다 알리며, 파티에 탱커가 없어도 알립니다."
L["TAUNTS_AOE_ENABLE"] = "광역 도발 알림 사용"
L["TAUNTS_AOE_MINE"] = "내 광역 도발"
L["TAUNTS_AOE_OTHERS"] = "다른 사람의 광역 도발"

L["TAUNTS_ABILITIES_DESC"] =
	"체크를 해제하면 그 도발을 더 이상 추적하지 않습니다. 옆의 드롭다운에서 '단일 대상' 또는 '광역'을 고릅니다."
-- The same intro on a client where no taunt's kind can be picked, so no row carries a dropdown.
L["TAUNTS_ABILITIES_DESC_NO_CHOICE"] = "체크를 해제하면 그 도발을 더 이상 추적하지 않습니다."
L["TAUNTS_KIND_SINGLE"] = "단일 대상"
L["TAUNTS_KIND_AOE"] = "광역"
L["TAUNTS_KIND_DESC"] =
	"이 도발은 적 몇 명을 한꺼번에 끌어오므로 어느 쪽으로든 알릴 수 있습니다. '단일 대상'은 끌어온 적마다 이름을 '도발 성공'에 알리고, 빗나간 도발은 '도발 실패'에 알립니다. '광역'은 시전만 '광역 도발'에 알리고 빗나간 도발은 알리지 않습니다."

--------------------------------------------------------------------------------
-- Interrupts
--------------------------------------------------------------------------------

L["INTERRUPTS_SUMMARY"] = "차단은 적의 주문 시전을 도중에 끊습니다."
L["INTERRUPTS_ENABLE"] = "차단 감시 사용"

L["INTERRUPTS_ALERT_HEADER"] = "차단 성공"
L["INTERRUPTS_ALERT_DESC"] =
	"도중에 끊긴 시전입니다. 누가 끊었고 무엇을 끊었는지 알려 줍니다."
L["INTERRUPTS_ALERT_ENABLE"] = "차단 성공 알림 사용, 대상:"
L["INTERRUPTS_ALERT_MINE"] = "내 차단 성공"
L["INTERRUPTS_ALERT_OTHERS"] = "다른 사람의 차단 성공"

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
	"내 도발과 차단을 알려 주는 전투 알림 애드온입니다. WoW Forever는 전투의 나머지를 애드온에 보여 주지 않으므로, 여기서 Control Freak이 볼 수 있는 것은 이것뿐입니다."
L["TAB_FOREVER"] = "WoW Forever"
L["FOREVER_SUMMARY"] =
	"WoW Forever는 전투 대부분을 애드온에 보여 주지 않으므로, 여기서 Control Freak은 내 도발과 차단만 알립니다. 도발이 성공했는지 알 수 없고, 다른 사람의 시전도 볼 수 없습니다."
L["FOREVER_FEATURE_OFF"] = "%s: '%s' 페이지에서 꺼져 있습니다."
L["FOREVER_MINE_DESC"] = "내가 시전한 것입니다. 내 소환수의 시전은 포함되지 않습니다."

L["FOREVER_TAUNTS_DESC"] =
	"내가 쓴 도발과 그 대상입니다. WoW Forever는 도발이 성공했는지 애드온에 알려 주지 않으므로, 시전할 때마다 알립니다."
L["FOREVER_TAUNTS_ENABLE"] = "도발 알림 사용"
L["FOREVER_TAUNTS_MINE"] = "내 도발"
L["FOREVER_TAUNTS_PET"] = "내 소환수의 도발"
L["FOREVER_TAUNTS_PET_DESC"] =
	"내 소환수의 시전입니다. 사냥꾼 소환수의 포효, 공허방랑자의 고통 등이 있습니다."
L["FOREVER_AOE_DESC"] =
	"대상 하나가 아니라 주위의 모든 적을 한 번에 끌어오는 도발입니다. 시전할 때마다 알립니다."

L["FOREVER_INTERRUPTS_DESC"] =
	"내가 도중에 끊은 시전입니다. WoW Forever는 어떤 주문이었는지 숨기므로, 알림에는 내 차단 기술과 대상만 나옵니다."
L["FOREVER_INTERRUPTS_ENABLE"] = "차단 성공 알림 사용"

L["FOREVER_TAUNTS_MINIMAP_SUMMARY"] = "내 도발, 내 소환수의 도발, 광역 도발."
L["FOREVER_INTERRUPTS_MINIMAP_SUMMARY"] = "내 차단."

--------------------------------------------------------------------------------
-- Fears
--------------------------------------------------------------------------------

L["FEARS_SUMMARY"] = "공포는 적을 달아나게 만들어 끌어온 무리를 사방으로 흩어 놓습니다."
L["FEARS_ENABLE"] = "공포 감시 사용"

L["FEARS_ALERT_HEADER"] = "공포 성공"
L["FEARS_ALERT_DESC"] =
	"무리를 탱커의 손이 닿지 않는 곳으로 흩어 놓는 공포입니다. 광역 공포는 무엇에 맞든 시전할 때마다 알립니다. 단일 대상 공포는 적중했을 때만 알립니다. 저항이나 면역은 아무것도 움직이지 못했기 때문입니다."
L["FEARS_ALERT_ENABLE"] = "공포 성공 알림 사용"
L["FEARS_ALERT_MINE"] = "내 공포 성공"
L["FEARS_ALERT_OTHERS"] = "다른 사람의 공포 성공"

L["FEARS_ABILITIES_DESC"] = "체크를 해제하면 그 공포 기술을 더 이상 추적하지 않습니다."

--------------------------------------------------------------------------------
-- Incapacitated
--------------------------------------------------------------------------------

L["INCAPACITATED_SUMMARY"] =
	"캐릭터를 제어할 수 없게 된 순간 파티에 알려서, 다른 누군가가 대신 메워 줄 수 있게 합니다. 공포에 걸린 탱커와 침묵에 걸린 힐러는 이를 가장 알려야 하는 두 사람이면서, 그 순간 가장 알리기 어려운 두 사람입니다."
L["INCAPACITATED_ENABLE"] = "행동 불가 감시 사용"

L["INCAPACITATED_HEADER"] = "행동 불가 상태"
L["INCAPACITATED_DESC"] =
	"기절, 공포, 침묵 등으로 싸울 수 없게 되었을 때 파티에 알립니다. 무엇에 걸렸는지, 누가 걸었는지, 얼마나 지속되는지, 누군가 해제할 수 있는지를 전합니다."
--[[
    No trailing preposition and nothing beside it: this alert has no target
    ladder, and its "Long" threshold is a row of its own, above the two rows it
    names.
]]
L["INCAPACITATED_ALERT_ENABLE"] = "행동 불가 알림 사용"
--[[
    The only pair of rows in the add-on that is not My and Others'. The game
    reports the player's own losses of control and nobody else's, so "whose"
    has one answer; how LONG it lasts is the question with two.

    TRANSLATORS: keep the quotes around Long in the caption. They mark it as the
    word the two rows below are named after rather than as an adjective.
]]
L["INCAPACITATED_LONG_CAPTION"] = '"긴" 행동 불가 최소 시간'
L["INCAPACITATED_LONG_CAPTION_DESC"] =
	"행동 불가 상태가 얼마나 지속되어야 긴 것으로 칠지 정합니다. 그보다 짧으면 짧은 것입니다. 어느 쪽도 버려지지 않습니다. 아래 두 항목이 각각 어디로 갈지 정하며, 처음에는 서로 다른 곳으로 설정되어 있습니다."
-- The caption's dropdown: the first reads for 1 only, the second for 2 to 10.
L["INCAPACITATED_THRESHOLD_ONE"] = "%d초"
L["INCAPACITATED_THRESHOLD"] = "%d초"
L["INCAPACITATED_SHORT"] = "내 짧은 행동 불가"
L["INCAPACITATED_SHORT_DESC"] =
	"위에서 정한 시간보다 짧게 행동 불가 상태가 된 경우입니다. 기본값은 내 대화창에만 출력하는 것입니다. 누가 대신 메워 주기도 전에 풀리는 기절은 방금 놓친 전역 재사용 대기시간의 이유를 알려 줄 뿐, 다른 사람의 문제가 아니기 때문입니다."
L["INCAPACITATED_LONG"] = "내 긴 행동 불가"
L["INCAPACITATED_LONG_DESC"] =
	"위에서 정한 시간 이상 행동 불가 상태가 된 경우입니다. 기본값은 파티에서는 알리고 공격대에서는 출력하는 것입니다. 이쪽은 다른 누군가가 대처할 시간이 있는 경우이고, 정작 나는 그 사실을 알릴 수 없기 때문입니다. 정신 지배처럼 지속시간이 아예 없는 효과는 긴 것으로 칩니다."

L["INCAPACITATED_EFFECTS_HEADER"] = "포함할 효과"
L["INCAPACITATED_EFFECTS_DESC"] = "체크를 해제하면 그 효과를 더 이상 알리지 않습니다."

L["INCAPACITATED_STUN"] = "기절 포함"
L["INCAPACITATED_STUN_DESC"] =
	"완전히 제어를 잃고 그 자리에 멈춰 섭니다. 수면도 기절로 칩니다."
L["INCAPACITATED_FEAR"] = "공포 포함"
L["INCAPACITATED_FEAR_DESC"] =
	"완전히 제어를 잃고 아무 방향으로나 달아납니다. 적도 함께 따라옵니다."
L["INCAPACITATED_CHARM"] = "정신 지배 포함"
L["INCAPACITATED_CHARM_DESC"] =
	"완전히 다른 누군가의 조종을 받는 상태입니다. 대개 이 목록에서 가장 나쁜 효과이며, 대개 끝이 정해져 있지 않습니다."
L["INCAPACITATED_CONFUSE"] = "혼란 포함"
L["INCAPACITATED_CONFUSE_DESC"] = "완전히 제어를 잃고 아무 방향으로나 걸어 다닙니다."
L["INCAPACITATED_SILENCE"] = "침묵 포함"
L["INCAPACITATED_SILENCE_DESC"] =
	"주문을 시전할 수 없습니다. 드루이드나 성기사의 도발은 주문이므로, 오지 않을 도발이라는 뜻입니다."
L["INCAPACITATED_PACIFY"] = "평정 포함"
L["INCAPACITATED_PACIFY_DESC"] = "공격할 수 없지만 주문은 여전히 쓸 수 있습니다."
L["INCAPACITATED_SCHOOL_INTERRUPT"] = "주문 계열 차단 포함"
L["INCAPACITATED_SCHOOL_INTERRUPT_DESC"] =
	"한 계열의 주문을 시전할 수 없습니다. 주문으로 도발한다면 켜 둘 만합니다. 자연이나 신성 계열이 차단된 드루이드나 성기사는 도발할 수 없기 때문입니다."
L["INCAPACITATED_ROOT"] = "이동 불가 포함"
L["INCAPACITATED_ROOT_DESC"] =
	"움직일 수 없습니다. 이동 불가 상태인 탱커도 도발 버튼은 누를 수 있으므로 적은 어디로도 가지 않습니다."
L["INCAPACITATED_DISARM"] = "무장 해제 포함"
L["INCAPACITATED_DISARM_DESC"] =
	"무기로 공격할 수 없습니다. 이동 불가와 마찬가지로 도발 버튼은 여전히 쓸 수 있습니다."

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
	"파티의 탱커가 죽는 순간 바로 알 수 있습니다. 다른 사람들이 당장 무엇을 해야 하는지를 바꾸는 유일한 죽음이며, 마흔 개의 공격대 초상화는 그것을 알아차리기에 가장 나쁜 곳입니다."
L["TANK_DEATHS_ENABLE"] = "탱커 사망 감시 사용"

L["TANK_DEATHS_ALERT_HEADER"] = "탱커 사망"
L["TANK_DEATHS_ALERT_DESC"] =
	"공격대에서는 메인 탱커로 지정된 플레이어만 탱커로 셉니다. 나도 포함되며, 파티 찾기의 역할은 공격대에서 아무 의미도 없습니다. 파티에서는 파티 찾기에서 방어 전담 역할을 선택한 사람을 셉니다. 둘 다 없는 탱커는 죽어도 알리지 않습니다."
L["TANK_DEATHS_ALERT_ENABLE"] = "탱커 사망 알림 사용"
L["TANK_DEATHS_ALERT_MINE"] = "내 사망"
L["TANK_DEATHS_ALERT_MINE_DESC"] = "내가 탱킹 중일 때의 나의 사망입니다."
L["TANK_DEATHS_ALERT_OTHERS"] = "다른 탱커의 사망"
L["TANK_DEATHS_ALERT_OTHERS_DESC"] = "파티에서 탱킹 중인 다른 사람의 사망입니다."

L["TANK_DEATHS_CLASS_HEADER"] = "직업별 사망"
L["TANK_DEATHS_CLASS_DESC"] = "그 외 모든 사망을 직업별로, 지켜보고 싶은 것만 고르세요."
L["TANK_DEATHS_CLASS_ROW_DESC"] = "파티의 %s 직업 플레이어가 사망하면 알립니다."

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
	"같은 직업의 다른 플레이어가 재사용 대기시간 기술을 사용하면 알려 주므로, 또래 압력에 넘어갈 수 있습니다."
L["PEER_PRESSURE_ENABLE"] = "또래 압력 사용"

L["PEER_PRESSURE_ALERT_HEADER"] = "재사용 대기시간 기술"
L["PEER_PRESSURE_ALERT_DESC"] =
	"파티에 있는 같은 직업 플레이어가 재사용 대기시간 기술을 사용했다면 내 기술도 쓰라는 신호입니다. 내 직업만 알리며, 어떤 기술을 셀지는 추적 중인 기술에서 고릅니다."
L["PEER_PRESSURE_ALERT_ENABLE"] = "재사용 대기시간 기술 알림 사용"
L["PEER_PRESSURE_ALERT_MINE"] = "내 재사용 대기시간 기술"
L["PEER_PRESSURE_ALERT_MINE_DESC"] = "추적 중인 내 재사용 대기시간 기술입니다."
L["PEER_PRESSURE_ALERT_OTHERS"] = "다른 사람의 재사용 대기시간 기술"
L["PEER_PRESSURE_ALERT_OTHERS_DESC"] =
	"파티에 있는 같은 직업의 다른 사람이 사용한, 추적 중인 재사용 대기시간 기술입니다."

L["PEER_PRESSURE_ABILITIES_DESC"] =
	"체크를 해제하면 그 재사용 대기시간 기술을 더 이상 추적하지 않습니다. 내 직업의 기술만 알립니다."

--------------------------------------------------------------------------------
-- Bad Mages
--------------------------------------------------------------------------------

L["BAD_MAGES_SUMMARY"] =
	"적 무리를 탱커의 손이 닿지 않는 곳에 묶어 두는 짓을 하는 마법사입니다."
L["BAD_MAGES_ENABLE"] = "말썽쟁이 마법사 감시 사용"

L["BAD_MAGES_ALERT_HEADER"] = "회오리"
L["BAD_MAGES_ALERT_DESC"] =
	"끌어온 무리를 그 자리에 얼려 탱커의 손이 닿지 않게 만드는 얼음 회오리를 알려 줍니다."
L["BAD_MAGES_ALERT_ENABLE"] = "회오리 알림 사용"
L["BAD_MAGES_ALERT_MINE"] = "내 회오리"
L["BAD_MAGES_ALERT_OTHERS"] = "다른 사람의 회오리"
L["BAD_MAGES_WHISPER_ENABLE"] = "마법사에게 귓속말"
L["BAD_MAGES_WHISPER_ENABLE_DESC"] =
	"마법사에게 얼음 회오리는 위급할 때를 위해 아껴 달라는 귓속말을 보냅니다. 파티에서 여러 명이 Control Freak을 쓰고 있어도 귓속말은 하나만 전송됩니다."
L["BAD_MAGES_COOLDOWN_DESC"] =
	"한 마법사가 회오리 알림을 일으킨 뒤, 그 마법사에 대해 다시 알리지 않는 시간입니다. 출력, 소리, 알리기, 귓속말 모두에 적용되므로, 끌어올 때마다 회오리를 쓰는 마법사가 대화창을 가득 채우는 일이 없습니다."

--------------------------------------------------------------------------------
-- Bad Parry Monkeys
--------------------------------------------------------------------------------

L["BAD_PARRY_MONKEYS_SUMMARY"] =
	"탱킹 중이 아니면서 우두머리 정면에 서서 무기 막기를 당하는 플레이어입니다. 무기 막기가 일어날 때마다 우두머리가 탱커에게 다음 공격을 더 빨리 휘두릅니다."
L["BAD_PARRY_MONKEYS_ENABLE"] = "말썽쟁이 원숭이 감시 사용"

L["BAD_PARRY_MONKEYS_ALERT_HEADER"] = "무기 막기"
L["BAD_PARRY_MONKEYS_ALERT_DESC"] =
	"자신이 맡지 않은 적에게 무기 막기를 당한 사람은 그 적의 정면에 서 있는 것입니다. 무기 막기가 일어날 때마다 그 적은 자신을 붙잡고 있는 사람에게 다음 공격을 더 빨리 휘두릅니다."
L["BAD_PARRY_MONKEYS_ALERT_ENABLE"] = "무기 막기 알림 사용, 대상:"
L["BAD_PARRY_MONKEYS_ALERT_MINE"] = "내가 당한 무기 막기"
L["BAD_PARRY_MONKEYS_ALERT_MINE_DESC"] = "적이 내 공격을 무기 막기한 경우입니다."
L["BAD_PARRY_MONKEYS_ALERT_OTHERS"] = "다른 사람이 당한 무기 막기"
L["BAD_PARRY_MONKEYS_ALERT_OTHERS_DESC"] =
	"적이 파티의 다른 사람의 공격을 무기 막기한 경우입니다."
L["BAD_PARRY_MONKEYS_IGNORE_TANKS"] = "탱커 무시"
L["BAD_PARRY_MONKEYS_IGNORE_TANKS_DESC"] =
	"공격이 무기 막기를 당한 플레이어가 탱커, 즉 공격대에서 메인 탱커로 지정되었거나 파티에서 파티 찾기의 방어 전담 역할을 선택해 둔 사람이라면 알리지 않습니다. 보조 탱커는 도발 교대를 위해 우두머리 앞에 서는 것이므로 귓속말을 보낼 실수가 아닙니다. 내가 당한 무기 막기는 그대로 알립니다."
L["BAD_PARRY_MONKEYS_IGNORE_PETS"] = "소환수 무시"
L["BAD_PARRY_MONKEYS_IGNORE_PETS_DESC"] =
	"무기 막기를 당한 것이 소환수라면 알리지 않습니다. 내 소환수도 포함됩니다. 소환수는 주인이 보낸 자리에 서 있을 뿐이고, 소환수 이름이 적힌 알림으로는 파티의 누구도 할 수 있는 일이 없습니다. 소환수에게는 어떤 경우에도 귓속말을 보내지 않습니다."
L["BAD_PARRY_MONKEYS_WHISPER"] = "당사자에게 귓속말"
L["BAD_PARRY_MONKEYS_WHISPER_DESC"] =
	"당사자에게 적의 뒤로 이동해 달라는 귓속말을 보냅니다. 파티에서 여러 명이 Control Freak을 쓰고 있어도 귓속말은 하나만 전송됩니다."
L["BAD_PARRY_MONKEYS_COOLDOWN_DESC"] =
	"한 사람이 무기 막기 경고를 일으킨 뒤, 그 사람에 대해 다시 알리지 않는 시간입니다. 출력, 소리, 알리기, 귓속말 모두에 적용됩니다. 아직 자리를 옮기지 않은 사람에게 공격이 들어갈 때마다 알려 줄 필요는 없기 때문입니다."

--[[
    Parry Monkey, the section under Parries: the player owning up to their own
    parries, with a running count, every so often. TRANSLATORS: the message is
    the player's own words, so its default is a line a player would say about
    themselves.
]]
L["BAD_PARRY_MONKEYS_MONKEY_HEADER"] = "무기 막기 원숭이"
L["BAD_PARRY_MONKEYS_MONKEY_DESC"] =
	"내가 탱킹하지 않는 공격대 우두머리가 내 공격을 무기 막기하면 스스로 털어놓습니다. 공격대에 들어온 뒤로 당한 무기 막기 횟수도 함께 말합니다. 무기 막기는 모두 세며, 아래의 대기시간이 얼마나 자주 말할지 정합니다."
L["BAD_PARRY_MONKEYS_MONKEY_ENABLE"] = "무기 막기 원숭이 알림 사용"
L["BAD_PARRY_MONKEYS_MONKEY_MINE"] = "내 고백"
L["BAD_PARRY_MONKEYS_MONKEY_MINE_DESC"] = "내가 당한 무기 막기를 내 말로 알립니다."
L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE"] = "메시지"
L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE_DESC"] =
	"고백에 쓸 말입니다. 횟수는 그 뒤에 붙으며, 공격대에 들어갈 때마다 0부터 다시 셉니다."
L["BAD_PARRY_MONKEYS_MONKEY_MESSAGE_DEFAULT"] = "저는 말썽쟁이 무기 막기 원숭이예요!"
L["BAD_PARRY_MONKEYS_MONKEY_COOLDOWN"] = "대기시간"
L["BAD_PARRY_MONKEYS_MONKEY_COOLDOWN_DESC"] =
	"고백한 뒤 조용히 있는 시간입니다. 그 사이의 무기 막기도 계속 세므로, 다음 고백에 전체 횟수가 담깁니다."

--------------------------------------------------------------------------------
-- Bad Pets
--------------------------------------------------------------------------------

L["BAD_PETS_SUMMARY"] = "위협 기술의 자동 시전을 켜 둔 사냥꾼과 흑마법사의 소환수입니다."
L["BAD_PETS_ENABLE"] = "말썽쟁이 소환수 감시 사용"

L["BAD_PETS_ALERT_HEADER"] = "소환수 도발"
L["BAD_PETS_ALERT_DESC"] =
	"자동 시전을 켜 둔 채로 탱커에게서 적을 빼앗아 가는 소환수입니다. 대개 주인은 눈치채지 못합니다."
L["BAD_PETS_ALERT_ENABLE"] = "소환수 도발 알림 사용, 대상:"
L["BAD_PETS_ALERT_MINE"] = "내 소환수 도발"
L["BAD_PETS_ALERT_OTHERS"] = "다른 사람의 소환수 도발"
-- Check My Pet When I Enter a Dungeon, on the Bad Pets tab and the WoW Forever page.
L["PET_CHECK"] = "던전 입장 시 내 소환수 확인"
L["PET_CHECK_DESCRIPTION"] =
	"도발이 자동 시전으로 설정된 소환수와 함께 던전이나 공격대에 들어가면 알림을 출력합니다. 다른 사람에게는 보이지 않습니다."
-- Printed to the player alone. TRANSLATORS: %s is the pet's name, then the taunt's spell link.
L["PET_CHECK_LINE"] =
	"소환수 %s의 %s 자동 시전이 켜져 있습니다. 소환수 바에서 우클릭하면 꺼집니다."
L["BAD_PETS_WHISPER_ENABLE"] = "소환수 주인에게 귓속말"
L["BAD_PETS_WHISPER_ENABLE_DESC"] =
	"소환수 주인에게 자동 시전을 끄는 방법을 알려 주는 귓속말을 보냅니다. 파티에서 여러 명이 Control Freak을 쓰고 있어도 귓속말은 하나만 전송됩니다."
L["BAD_PETS_COOLDOWN_DESC"] =
	"한 소환수가 알림을 일으킨 뒤, 그 소환수에 대해 다시 알리지 않는 시간입니다. 출력, 소리, 알리기, 귓속말 모두에 적용되므로, 자동 시전을 켜 둔 소환수가 대화창을 가득 채우거나 주인이 몇 초마다 귓속말을 받는 일이 없습니다."

L["BAD_PETS_ABILITIES_DESC"] = "체크를 해제하면 그 소환수 기술을 더 이상 추적하지 않습니다."

--------------------------------------------------------------------------------
-- Bad Priests
--------------------------------------------------------------------------------

L["BAD_PRIESTS_SUMMARY"] = "탱커에게 도움보다 해가 되는 일을 하는 힐러입니다."
-- Shown only on a client whose data has no Power Word: Shield row, which among the shipped ones is Season of Discovery's.
L["BAD_PRIESTS_DISCOVERY_STATUS"] =
	"디스커버리 시즌에서는 잘못된 보호막을 알리지 않습니다. 굳건한 정신 룬이 탱커에게 분노를 돌려주고, 어떤 애드온도 다른 플레이어의 룬을 볼 수 없기 때문입니다."
L["BAD_PRIESTS_ENABLE"] = "말썽쟁이 사제 감시 사용"

L["BAD_PRIESTS_HEADER"] = "잘못된 보호막"
L["BAD_PRIESTS_DESC"] =
	"탱킹 중인 드루이드나 전사에게 신의 권능: 보호막이 걸리면 알려 줍니다. 분노는 받은 피해에서 생기는데 보호막이 흡수한 피해로는 분노가 생기지 않으므로, 좋은 뜻으로 건 보호막이 탱커가 위협 수준을 붙잡는 데 필요한 분노를 빼앗습니다. 풀링 전에 아직 전투 중이 아닌 탱커에게 건 보호막은 넘어갑니다."
L["BAD_PRIESTS_ALERT_ENABLE"] = "잘못된 보호막 알림 사용"
L["BAD_PRIESTS_HEALTH_DESC"] =
	"탱커의 생명력이 얼마나 떨어져야 보호막이 더 이상 실수가 아니게 되는지 정합니다. 곧 죽을 사람에게 거는 보호막은 옳은 판단이므로, 여기서 고른 수치보다 낮을 때는 경고하지 않습니다. '항상'을 고르면 모든 보호막을 알려 줍니다."
L["BAD_PRIESTS_HEALTH_ALWAYS"] = "항상"
L["BAD_PRIESTS_HEALTH_EXCEPT"] = "생명력 %d%% 미만 제외"
-- The one row: the report is about somebody else's cast, so it is not "My" anything.
L["BAD_PRIESTS_REPORT"] = "잘못된 보호막 경고"
L["BAD_PRIESTS_REPORT_DESC"] =
	"누군가 분노를 쓰는 탱커에게 보호막을 건 경우입니다. 여기에는 나와 다른 사람을 나누는 항목이 없습니다. 시전은 힐러의 것이고, 문제는 탱커의 것이기 때문입니다."
L["BAD_PRIESTS_SELF_ONLY"] = "드루이드나 전사로 탱킹할 때"
L["BAD_PRIESTS_SELF_ONLY_DESC"] =
	"나에게 걸린 보호막만, 그리고 내가 드루이드나 전사로 탱킹 중일 때만 경고합니다. 이 항목을 끄면 파티에서 이 직업들로 탱킹 중인 누구에게 걸린 보호막이든 알려 줍니다."
L["BAD_PRIESTS_WHISPER"] = "시전자에게 귓속말"
L["BAD_PRIESTS_WHISPER_DESC"] =
	"보호막을 건 사람에게 그것이 왜 해가 되는지 설명하는 귓속말을 보냅니다. 파티에서 여러 명이 Control Freak을 쓰고 있어도 귓속말은 하나만 전송됩니다."
L["BAD_PRIESTS_COOLDOWN_DESC"] =
	"한 시전자가 보호막 경고를 일으킨 뒤, 그 사람에 대해 다시 알리지 않는 시간입니다. 출력, 소리, 알리기, 귓속말 모두에 적용됩니다. 재사용 대기시간이 돌아올 때마다 보호막을 거는 힐러가 대화창을 가득 채워서는 안 되기 때문입니다."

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
	"아직 베타 단계라 꺼진 상태로 제공됩니다. 초반 공격 실패와 방어도 감소는 탱킹 도구 아래에 각각 별도의 페이지가 있습니다."
L["TANKING_TOOLS_ENABLE"] = "탱킹 도구 사용"
L["TANKING_TOOLS_MINIMAP_SUMMARY"] = "초반 공격 실패와 방어도 감소."

L["TANKING_TOOLS_COLD_OPENER_HEADER"] = "초반 공격 실패"
L["TANKING_TOOLS_COLD_OPENER_DESC"] =
	"전투 시작 후 처음 몇 초 안에 들어가지 못한 내 공격을 알려 줍니다. 빗나감, 회피, 무기 막기, 방패 막기, 저항, 면역이 해당합니다. 가장 중요한 순간에 생기지 못한 위협 수준입니다."
L["TANKING_TOOLS_COLD_OPENER_ENABLE"] = "초반 공격 실패 알림 사용, 대상:"
L["TANKING_TOOLS_COLD_OPENER_MINE"] = "내 초반 공격 실패"
L["TANKING_TOOLS_COLD_OPENER_MINE_DESC"] = "전투 초반에 들어가지 못한 내 기술입니다."
-- The caption before the window dropdown: "Within [10 Seconds of the Pull]".
L["TANKING_TOOLS_COLD_OPENER_WITHIN"] = "전투 시작 후"
L["TANKING_TOOLS_COLD_OPENER_WINDOW"] = "%d초 이내"
L["TANKING_TOOLS_COLD_OPENER_WINDOW_DESC"] =
	"전투 시작 후 얼마 동안 적이 피한 기술을 셀지 정합니다. 시간은 Control Freak이 그 적을 처음 본 순간부터 흐르며, 기술만 셉니다. 자동 공격은 너무 자주 헛쳐서 알릴 거리가 못 됩니다."

L["TANKING_TOOLS_ARMOR_HEADER"] = "방어도 감소"
L["TANKING_TOOLS_ARMOR_DESC"] =
	"파티가 대상의 방어도를 벗기는 데 걸린 시간을 알립니다. 방어구 가르기 5중첩 또는 도적의 약점 노출이 기준입니다. 아래의 '포함' 항목을 선택하면 그 약화 효과도 기다리지만, 파티에 그것을 실제로 시전할 수 있는 사람이 있을 때만 그렇습니다."
L["TANKING_TOOLS_ARMOR_ENABLE"] = "방어도 감소 알림 사용, 대상:"
-- The one row: the report is the group's, so it is not "My" anything.
L["TANKING_TOOLS_ARMOR_REPORT"] = "방어도 감소 보고"
L["TANKING_TOOLS_ARMOR_REPORT_DESC"] =
	"파티가 대상의 방어도를 벗기는 일입니다. 여기에는 나와 다른 사람을 나누는 항목이 없습니다. 파티 전체가 한 일을 나에게 알려 주는 것이기 때문입니다."
L["TANKING_TOOLS_ARMOR_FAERIE_FIRE"] = "요정의 불꽃 포함"
L["TANKING_TOOLS_ARMOR_FAERIE_FIRE_DESC"] =
	"드루이드가 어느 형태로 걸든 요정의 불꽃이 걸릴 때까지 기다린 뒤 알립니다. 파티에 드루이드가 없으면 무시합니다."
L["TANKING_TOOLS_ARMOR_RECKLESSNESS"] = "무모함의 저주 포함"
L["TANKING_TOOLS_ARMOR_RECKLESSNESS_DESC"] =
	"무모함의 저주가 걸릴 때까지 기다린 뒤 알립니다. 파티에 흑마법사가 없으면 무시합니다."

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
L["MESSAGE_LANGUAGE"] = "메시지 언어"
L["MESSAGE_LANGUAGE_DESCRIPTION"] =
	"다른 플레이어가 읽는 언어입니다: Control Freak이 보내는 모든 귓속말과 파티나 공격대에 알리는 모든 문구에 적용됩니다. 내 채팅창은 게임 언어 그대로이며, 링크 속 주문 이름은 내 게임에서 가져오므로 바뀌지 않습니다."
L["MESSAGE_CAPTION"] = "귓속말"
L["MESSAGE_CAPTION_DESCRIPTION"] = "귓속말 내용입니다. 비워 두면 아무것도 보내지 않습니다."
L["MESSAGE_SIGN_DESCRIPTION"] =
	"Control Freak이 보내는 모든 메시지에 붙어, 받는 사람이 어디서 왔는지 알 수 있게 합니다. 입력란에 포함되지 않으므로 지울 수 없습니다."
L["MESSAGE_RESET_DESCRIPTION"] = "이 언어의 기본 문구로 되돌립니다."
L["MESSAGE_TOKENS"] = "토큰:"
L["MESSAGE_TOKEN_NOVA_NAME"] = "마법사 이름"
L["MESSAGE_TOKEN_NOVA_SPELL"] = "얼음 회오리"
L["MESSAGE_TOKEN_PARRY_NAME"] = "범인 이름"
L["MESSAGE_TOKEN_PARRY_TARGET"] = "그 앞에 서 있는 몹"
L["MESSAGE_TOKEN_PET_NAME"] = "주인 이름"
L["MESSAGE_TOKEN_PET_PET"] = "소환수 이름"
L["MESSAGE_TOKEN_PET_SPELL"] = "기술"
L["MESSAGE_TOKEN_PET_TARGET"] = "맞은 몹, 또는 주변 전체"
L["MESSAGE_TOKEN_SHIELD_NAME"] = "시전자 이름"
L["MESSAGE_TOKEN_SHIELD_SPELL"] = "보호막"
L["MESSAGE_TOKEN_SHIELD_TANK"] = "보호막을 받은 탱커"
L["MESSAGE_TOO_LONG"] =
	"너무 길어서 보낼 수 없습니다: 대신 기본 문구를 보내며, 입력한 내용은 그대로 남습니다."
L["MESSAGE_SEND_TEST"] = "나에게 테스트 보내기"
L["MESSAGE_SEND_TEST_DESCRIPTION"] =
	"이 메시지를 나에게 귓속말로 보내, 상대가 보게 될 모습 그대로 확인합니다."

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
L["UNKNOWN_SOURCE"] = "누군가"
L["UNKNOWN_CASTER"] = "알 수 없음"
L["UNKNOWN_TARGET"] = "알 수 없는 대상"
L["UNKNOWN_SPELL"] = "알 수 없는 주문"

L["TAUNT_SUCCESS"] = "도발! %s님이 %s 사용, 대상: %s."
L["TAUNT_AOE"] = "광역 도발! %s님이 %s 사용."
L["TAUNT_MISSED"] = "도발 실패! %s님의 %s, %s에게 빗나감."
L["TAUNT_RESISTED"] = "도발 실패! %s님의 %s, %s에게 저항당함."
--[[
    The one failure format that leads with the MOB rather than the taunter,
    because the immunity is the news and the other three formats have no news
    beyond "it did not land".

    TRANSLATORS: %s is, in order: mob, taunter, taunt. This is the ONLY taunt
    format whose first %s is not the player who cast it.
]]
L["TAUNT_IMMUNE"] = "도발 실패! %s 면역: %s님의 %s."
L["TAUNT_FAILED"] = "도발 실패! %s님의 %s, %s에게 통하지 않음."
L["INTERRUPT"] = "차단! %s님의 %s, %s의 %s 차단."
--[[
    WoW Forever's lines. The game hides which spell an interrupt stopped, so
    "a cast" stands where INTERRUPT names it. The _NO_TARGET pair is for a mob
    whose name the game hid; those print to the player alone.

    TRANSLATORS: %s is, in order: player, spell, [mob].
]]
L["FOREVER_TAUNT_NO_TARGET"] = "도발! %s님이 %s 사용."
L["FOREVER_INTERRUPT"] = "차단! %s님의 %s, %s의 시전 차단."
L["FOREVER_INTERRUPT_NO_TARGET"] = "차단! %s님의 %s, 시전 차단."

L["FEAR_SUCCESS"] = "공포! %s님이 %s 사용, 대상: %s."
L["FEAR_AOE"] = "광역 공포! %s님이 %s 사용."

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
L["INCAPACITATED"] = "%s %s 행동 불가! %s님이 %s(%s)에 걸림, 시전자: %s."
L["INCAPACITATED_PLAIN"] = "%s %s 행동 불가! %s님이 %s에 걸림, 시전자: %s."
L["INCAPACITATED_INDEFINITE"] = "%s 행동 불가! %s님이 %s(%s)에 걸림, 시전자: %s."
L["INCAPACITATED_PLAIN_INDEFINITE"] = "%s 행동 불가! %s님이 %s에 걸림, 시전자: %s."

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
L["INCAPACITATED_ROLE_TANK"] = "탱커"
L["INCAPACITATED_ROLE_HEALER"] = "힐러"

--[[
    The length, as its own phrase rather than a bare number with "seconds" in the
    format, so the singular does not need two more formats beside the four
    above. Always a whole number: the handler rounds UP, because a fear reported
    as 5.9 promises a taunt back sooner than it is coming.

    TRANSLATORS: the handler reads exactly these two, the first for 1 and the
    second for every other count, so a language with more number forms words
    the second to read for any count. An abbreviated unit does.
]]
L["INCAPACITATED_SECOND"] = "%d초간"
L["INCAPACITATED_SECONDS"] = "%d초간"

--[[
    The four debuff types a player can take off. They name the class that can
    help -- Magic is a priest or paladin, Curse a mage or druid -- so they are
    the half of the line a tank cannot act on alone.

    TRANSLATORS: use the client's own words for these, the ones on the debuff
    tooltips, not a literal translation of the English.
]]
L["DISPEL_MAGIC"] = "마법"
L["DISPEL_CURSE"] = "저주"
L["DISPEL_DISEASE"] = "질병"
L["DISPEL_POISON"] = "독"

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
L["TANK_DEATHS_TANK_LINE"] = "탱커 사망! %s님이 죽었습니다."
L["TANK_DEATHS_CLASS_LINE"] = "%s 사망! %s님이 죽었습니다."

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
L["SHIELD_WARNING"] = "잘못된 보호막! %s님이 %s 시전, 대상: %s님."

L["BAD_PET"] = "말썽쟁이 소환수! %s님의 소환수 %s, %s 사용, 대상: %s."
L["BAD_PET_AOE"] = "말썽쟁이 소환수! %s님의 소환수 %s, %s 사용."
L["BAD_PET_UNKNOWN_OWNER"] = "말썽쟁이 소환수! %s, %s 사용, 대상: %s."
L["BAD_PET_UNKNOWN_OWNER_AOE"] = "말썽쟁이 소환수! %s, %s 사용."

L["COLD_OPENER_MISS"] = "주의! %s님의 %s, %s에게 빗나감."
L["COLD_OPENER_DODGE"] = "주의! %s님의 %s, %s에게 회피당함."
L["COLD_OPENER_PARRY"] = "주의! %s님의 %s, %s에게 무기로 막힘."
L["COLD_OPENER_BLOCK"] = "주의! %s님의 %s, %s에게 방패로 막힘."
L["COLD_OPENER_IMMUNE"] = "주의! %s님의 %s, %s에게 통하지 않음."
L["COLD_OPENER_RESIST"] = "주의! %s님의 %s, %s에게 저항당함."

L["ARMOR_REPORT"] = "방어도 제거! %s, %s초 만에 취약해짐."

L["PARRY_WARNING"] = "무기 막기 가속! %s님이 %s 정면에 서 있습니다."
-- Parry Monkey's line. TRANSLATORS: %s is the player's own message, %d the count since joining the raid group.
L["PARRY_CONFESSION"] = "%s (x%d)"

L["NOVA"] = "회오리! %s님이 %s 사용, 대상: %s."
L["NOVA_AOE"] = "광역 회오리! %s님이 %s 사용."

--[[
    Opens on a bang naming the news, like every other alert line.

    TRANSLATORS: %s in PEER_PRESSURE_TARGET is, in order: caster, spell, and
    the friendly player it was cast on. The target is a player, never a mob.
]]
L["PEER_PRESSURE"] = "또래 압력! %s님이 %s 사용."
L["PEER_PRESSURE_TARGET"] = "또래 압력! %s님이 %s 사용, 대상: %s."

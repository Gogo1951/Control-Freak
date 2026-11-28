local _, ns = ...

--[[
    Cold Opener Warnings, after the reference aura (Parry/Dodge/Miss Announcer
    63+, wago.io/KVtFqses5). Abilities only, so SPELL_MISSED and never
    SWING_MISSED: auto-attacks are dodged constantly against a boss and would
    bury the specials.
    The player's OWN opener only: no swing has named a holder in a pull's first
    seconds, so nothing on the wire tells another player's miss as the tank's
    opener from a DPS going early. Our own cast is the one case where the
    missing swing doesn't matter.
    Tracked taunts are left out: a resisted opening taunt is already the Failed
    Taunts line.
]]

--[[
    enemy guid -> GetTime() the mob was first seen: the pull is the first time a
    mob appears in the log while the warning is on, per mob rather than per
    combat state (pulling a boss with trash still up would start the clock
    wrong). Switching on mid-fight clocks the mobs already up from then.
    Recorded from EITHER side: a boss that opens on the tank is a source before
    a destination. Players are skipped: nothing asks, and they'd evict the mobs
    the cache exists for.
]]
local firstSeen = {}
local firstSeenCount = 0
local FIRST_SEEN_LIMIT = 500

ns.stateResets[#ns.stateResets + 1] = function()
	wipe(firstSeen)
	firstSeenCount = 0
end

function ns.RememberEnemyFirstSeen(guid)
	if not guid or firstSeen[guid] then
		return
	end
	if ns.IsPlayerGUID(guid) then
		return
	end
	-- Emptied whole when full, like the enemy-target cache: the loss is expired opener windows.
	if firstSeenCount >= FIRST_SEEN_LIMIT then
		wipe(firstSeen)
		firstSeenCount = 0
	end
	firstSeen[guid] = GetTime()
	firstSeenCount = firstSeenCount + 1
end

function ns:HandleColdOpener(
	feature,
	sourceGUID,
	sourceName,
	sourceFlags,
	destGUID,
	destName,
	raidIconIndex,
	spellId,
	spellName,
	missType
)
	local settings = feature.coldOpener
	if not settings or not settings.enabled then
		return
	end

	local formatKey = ns.COLD_OPENER_MISS_FORMATS[missType]
	if not formatKey then
		return
	end

	-- A taunt's outcome is the Taunts tab's line, not this one's.
	local ability = ns.ABILITY_MAP[spellId]
	if ability and ability.category == "TAUNT" then
		return
	end

	-- Our own cast only.
	if sourceGUID ~= ns.playerGUID then
		return
	end

	-- A mob never seen isn't mid-pull: report nothing rather than treat "unknown" as "just started".
	local started = firstSeen[destGUID]
	if not started then
		return
	end
	local window = ns.ResolveChoice(settings.window, ns.COLD_OPENER_WINDOWS, ns.COLD_OPENER_WINDOW_DEFAULT)
	if GetTime() - started > window then
		return
	end

	-- Being dodged by a mob the log already showed on another player isn't a cold opener.
	if ns.EnemyIsOnSomeoneElse(destGUID, ns.playerGUID) then
		return
	end

	ns:Alert(settings, formatKey, {
		ns.PlayerPart(sourceName, sourceGUID),
		ns.SpellPart(spellId, spellName),
		ns.TargetPart(destName, raidIconIndex),
	}, sourceFlags, destGUID, raidIconIndex)
end

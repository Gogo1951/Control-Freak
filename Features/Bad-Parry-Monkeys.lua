local _, ns = ...

--[[
    Bad Parry Monkeys: every parry speeds the mob's next swing at its tank, so
    warn about a member parried by a mob somebody ELSE holds
    (ns.EnemyIsOnSomeoneElse, from swings the log already showed; no unit token).
    A mob with no swing on record is not reported: that's a pull's opening
    exchange, where the tank's own parried opener would read as someone standing
    wrong. SWING_MISSED and SPELL_MISSED both count, unlike the cold opener:
    melee auto-attacks are the parries worth catching.
]]

-- culprit GUID -> GetTime() of the last warning; one cooldown covers print, sound, announce and whisper.
local lastWarning = {}

ns.stateResets[#ns.stateResets + 1] = function()
	wipe(lastWarning)
end

--------------------------------------------------------------------------------
-- Parry Monkey
--------------------------------------------------------------------------------

--[[
    Its own switch, rows and filters, so the warning and the confession never
    stand in for each other. Every parry counts but the line goes out once per
    cooldown. The count zeroes on joining a raid; a roster update before the
    first loading screen only records the raid state, so a /reload inside a
    raid keeps it.
]]
local lastConfession
local wasInRaid

ns.stateResets[#ns.stateResets + 1] = function()
	lastConfession = nil
	wasInRaid = IsInRaid()
end

function ns:OnGroupRosterUpdate()
	local inRaid = IsInRaid()
	if inRaid and wasInRaid == false and ns.db then
		ns.db.profile.badParryMonkeys.monkey.count = 0
	end
	wasInRaid = inRaid
end

--[[
    Pipes stripped: a typed "|" would break the sent escape. Blank or default
    words become a LocalePart so print and sent line each read their language.
]]
function ns.GetParryConfession(settings)
	local message = type(settings.message) == "string" and settings.message:gsub("|", "") or ""
	if message:match("^%s*$") or message == ns.DATABASE_DEFAULTS.profile.badParryMonkeys.monkey.message then
		return ns.LocalePart("BAD_PARRY_MONKEYS_MONKEY_MESSAGE_DEFAULT")
	end
	return message
end

-- Raid bosses only, fixed, and a raid mark changes nothing; an unclassifiable mob doesn't count, so the tally can't grow on trash.
local function Confess(settings, sourceFlags, destGUID, raidIconIndex)
	if not settings.enabled then
		return
	end
	if ns.GetEnemyTier(destGUID) ~= ns.TARGET_TIER.BOSS then
		return
	end
	if not ns:PassesAlertGates(settings, sourceFlags, nil, nil) then
		return
	end
	settings.count = settings.count + 1

	local now = GetTime()
	local cooldown = ns.ResolveChoice(settings.cooldown, ns.PARRY_MONKEY_COOLDOWNS, ns.PARRY_MONKEY_COOLDOWN_DEFAULT)
	if lastConfession and now - lastConfession < cooldown then
		return
	end
	lastConfession = now
	ns:Alert(
		settings,
		"PARRY_CONFESSION",
		{ ns.GetParryConfession(settings), settings.count },
		sourceFlags,
		destGUID,
		raidIconIndex
	)
end

--------------------------------------------------------------------------------
-- Parries
--------------------------------------------------------------------------------

function ns:HandleBadParryMonkey(
	feature,
	sourceGUID,
	sourceName,
	sourceFlags,
	destGUID,
	destName,
	raidIconIndex,
	missType
)
	if missType ~= "PARRY" then
		return
	end

	-- Unknown means quiet, the opposite of the taunt cache: a parry with no history is the first second of a pull.
	if not ns.EnemyIsOnSomeoneElse(destGUID, sourceGUID) then
		return
	end

	-- The player's own parry, not their pet's.
	if sourceGUID == ns.playerGUID then
		Confess(feature.monkey, sourceFlags, destGUID, raidIconIndex)
	end

	local settings = feature.alert
	if not settings.enabled then
		return
	end

	--[[
	    An off-tank in front of the boss is there on purpose. The player's own
	    parries still report, tank or not. FindTankUnit reads the scope gates'
	    seat test. Before the cooldown, so a tank's parries don't use it up.
	]]
	if settings.ignoreTanks and not ns.IsMineSource(sourceFlags) and ns.FindTankUnit(sourceGUID) then
		return
	end

	-- A pet in front is where its owner sent it, and the warning would name the pet, which nobody can act on. Pets and guardians both, as Bad Pets counts them.
	if settings.ignorePets and ns.IsPetSource(sourceFlags) then
		return
	end

	-- Gates before the cooldown: a filtered parry must not whisper or use up the cooldown that would swallow the next real one.
	if not ns:PassesAlertGates(settings, sourceFlags, destGUID, raidIconIndex) then
		return
	end

	local now = GetTime()
	local last = lastWarning[sourceGUID]
	local cooldown = ns.ResolveChoice(settings.whisperCooldown, ns.PARRY_COOLDOWNS, ns.PARRY_COOLDOWN_DEFAULT)
	if last and now - last < cooldown then
		return
	end
	lastWarning[sourceGUID] = now

	local culpritPart = ns.PlayerPart(sourceName, sourceGUID)
	local targetPart = ns.TargetPart(destName, raidIconIndex)

	ns:Alert(settings, "PARRY_WARNING", { culpritPart, targetPart }, sourceFlags, destGUID, raidIconIndex)

	--[[
	    Never whisper yourself (it reads as a bug) or a pet (the name is the
	    pet's, so the tell would bounce or hit a stranger); the warning above
	    still names the pet for a player who unticked Ignore Pets.
	]]
	if settings.whisper and sourceName and not ns.IsMineSource(sourceFlags) and not ns.IsPetSource(sourceFlags) then
		ns:QueueGroupWhisper("parry", sourceGUID, sourceName, {
			name = ns.ShortName(sourceName),
			target = destName or ns.GetSentString("UNKNOWN_TARGET"),
		})
	end
end

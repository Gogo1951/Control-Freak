local _, ns = ...

--[[
    Whisper election: each client bids a random priority, broadcasts it, and
    holds its whisper for a beat; a client hearing a higher bid drops its own, so
    one whisper goes out however many clients watch.
    Trap: a client receives its own broadcast, ties with itself and stands down,
    so nobody whispers. The bid carries the sender's player guid and is dropped
    on a match; a guid, not a name, because CHAT_MSG_ADDON reports "Name-Realm"
    while the own-name APIs drop the realm.
    Wire format kind:id:priority:senderGUID, split on ":" (kind is a bare word
    and id a guid, neither can contain one); kind keeps a pet's and its owner's
    whispers apart. A bid heard before this client queues is kept for one delay
    and wins the same way.
    The bid carries no text: each client builds its own first, and one with empty
    text never bids, or it could win and leave the whisper unsent.
]]
local pending = {}

local heard = {}
local heardCount = 0
local HEARD_LIMIT = 200

ns.stateResets[#ns.stateResets + 1] = function()
	wipe(pending)
	wipe(heard)
	heardCount = 0
end

-- The stand-down rule: the higher bid wins, and equal bids break on the sender's guid.
local function Beats(priority, senderGUID, otherPriority, otherGUID)
	return priority > otherPriority or (priority == otherPriority and senderGUID > otherGUID)
end

-- Steps go to the diagnostics log so a "no whisper arrived" report answers itself. Callers pass raw values and a constant label, never a built string: off has to mean off.
function ns.LogWhisperStep(step, ...)
	if ns.diagnostics and ns.diagnostics.logging and ns.LogEventNow then
		ns:LogEventNow("WHISPER_ELECTION", step, ...)
	end
end

--[[
    kind: a bare word naming the feature and the whisper. id: the guid the
    election is keyed on. target: the name as the caller has it (the combat log's,
    or GetUnitName(unit, true) in Bad Pets), with a realm only for another
    realm's player. values: token fills (ns.FillWhisper in Announcements.lua).
]]
function ns:QueueGroupWhisper(kind, id, target, values)
	local message = ns:BuildSavedWhisper(kind, values)
	if not message then
		ns.LogWhisperStep("no text, nothing to send (kind)", kind)
		return
	end

	local key = kind .. ":" .. id
	local priority = math.random(1, 10000)

	local earlier = heard[key]
	if earlier then
		heard[key] = nil
		heardCount = heardCount - 1
		if
			GetTime() - earlier.at <= ns.WHISPER_ELECTION_DELAY
			and Beats(earlier.priority, earlier.senderGUID, priority, ns.playerGUID or "")
		then
			ns.LogWhisperStep("stand down, heard earlier (theirs, ours)", earlier.priority, priority)
			return
		end
	end

	pending[key] = { priority = priority, target = target, message = message }

	local channel = ns:GetGroupChatChannel()
	if channel then
		C_ChatInfo.SendAddonMessage(
			ns.ADDON_MESSAGE_PREFIX,
			kind .. ":" .. id .. ":" .. priority .. ":" .. (ns.playerGUID or ""),
			channel
		)
	end

	ns.LogWhisperStep("queued (kind, target, priority, channel)", kind, target, priority, channel)

	C_Timer.After(ns.WHISPER_ELECTION_DELAY, function()
		local bid = pending[key]
		pending[key] = nil
		if not bid then
			ns.LogWhisperStep("dropped, another client won the bid")
			return
		end
		ns.LogWhisperStep("sending (target)", bid.target)
		ns:SendWhisper(bid.target, bid.message)
	end)
end

function ns:OnChatMsgAddon(prefix, message, channel, sender)
	if prefix ~= ns.ADDON_MESSAGE_PREFIX then
		return
	end

	-- Written by hand: CHAT_MSG_ADDON is excluded from the log (every add-on's traffic), and only this prefix is Control Freak's.
	if ns.diagnostics and ns.diagnostics.logging and ns.LogEventNow then
		ns:LogEventNow("CHAT_MSG_ADDON", prefix, message, channel, sender)
	end

	local kind, id, priority, senderGUID = strsplit(":", message)
	priority = tonumber(priority)
	if not kind or not id or not priority or not senderGUID then
		return
	end
	if senderGUID == ns.playerGUID then
		ns.LogWhisperStep("own echo ignored")
		return
	end

	local key = kind .. ":" .. id
	local bid = pending[key]
	if not bid then
		local kept = heard[key]
		if not kept or Beats(priority, senderGUID, kept.priority, kept.senderGUID) then
			if not kept then
				if heardCount >= HEARD_LIMIT then
					wipe(heard)
					heardCount = 0
				end
				heardCount = heardCount + 1
			end
			heard[key] = { priority = priority, senderGUID = senderGUID, at = GetTime() }
		end
		return
	end

	if Beats(priority, senderGUID, bid.priority, ns.playerGUID or "") then
		pending[key] = nil
		ns.LogWhisperStep("stand down (theirs, ours)", priority, bid.priority)
	end
end

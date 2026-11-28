local _, ns = ...

local L = ns.L
local Kit = ns.OptionsKit

-- { captionKey, linkKey }, in display order; the URLs live in ns.LINKS (Data/Data.lua).
local LINKS = {
	{ "OPTIONS_DISCORD", "DISCORD" },
	{ "OPTIONS_CURSEFORGE", "CURSEFORGE" },
	{ "OPTIONS_WAGO", "WAGO" },
	{ "OPTIONS_GITHUB", "GITHUB" },
}

local LEVEL_UP_PARAGRAPHS = {
	"OPTIONS_LEVEL_UP_INTRO",
	"OPTIONS_LEVEL_UP_WAYS",
	"OPTIONS_LEVEL_UP_FEEDBACK",
	"OPTIONS_LEVEL_UP_FRIEND",
	"OPTIONS_LEVEL_UP_CURSEFORGE",
	"OPTIONS_LEVEL_UP_GITHUB",
	"OPTIONS_LEVEL_UP_THANKS",
}

--------------------------------------------------------------------------------
-- Feedback & Support Panel
--------------------------------------------------------------------------------

-- The tree lists the page under OPTIONS_FEEDBACK, the name it is registered with in Options/Options.lua.
function ns.BuildFeedbackSupportOptions()
	local args = {}
	local order = 1

	for index, key in ipairs(LEVEL_UP_PARAGRAPHS) do
		if index > 1 then
			args["spacerLevelUp" .. index] = Kit.Spacer(order)
			order = order + 1
		end
		args["descLevelUp" .. index] = Kit.Desc(L[key], order)
		order = order + 1
	end

	Kit.Section(args, "links", 50, L["OPTIONS_FEEDBACK_LINKS_HEADER"])

	order = 53
	for index, entry in ipairs(LINKS) do
		local captionKey, linkKey = entry[1], entry[2]

		if index > 1 then
			args["spacerLink" .. index] = Kit.Spacer(order)
			order = order + 1
		end
		args["link" .. index] = Kit.LinkRow(order, L[captionKey], ns.LINKS[linkKey])
		order = order + 2
	end

	args.spacerCopyLink = Kit.Spacer(order)
	args.descCopyLink = Kit.Desc(Kit.Color("HELP", L["OPTIONS_COPY_LINK"]), order + 1)

	args.spaceVersion0 = {
		type = "description",
		name = " ",
		width = "full",
		order = 998,
	}
	args.versionLine = {
		type = "description",
		name = Kit.Color("INFO", L["OPTIONS_VERSION"]:format(ns.Version)),
		fontSize = "medium",
		order = 999,
	}

	return {
		type = "group",
		name = L["OPTIONS_LEVEL_UP_TITLE"],
		args = args,
	}
end

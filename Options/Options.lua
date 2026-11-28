local _, ns = ...

local L = ns.L
local Kit = ns.OptionsKit

--------------------------------------------------------------------------------
-- Registration
--------------------------------------------------------------------------------

-- Panels register as builders so every repaint rebuilds them (Kit.RegisterPanel). Each build opens its own sample deal so Example bosses hold still across repaints (ns.SampleBoss).
local function Register(key, builder, displayName, parentKey)
	Kit.RegisterPanel(key, function()
		ns.BeginSampleDeal(key)
		return builder()
	end, displayName, parentKey)
end

local function RegisterFeaturePanels()
	-- Both group pages register first so they top the list; tabs nest under them in tab order, a Tracked Abilities page one level further down.
	for _, group in ipairs(ns.FEATURE_GROUPS) do
		Register(group.registry, function()
			return ns.BuildFeatureGroupOptions(group)
		end, L[group.labelKey])
	end

	Register("Taunts", ns.BuildTauntsOptions, L["TAB_TAUNTS"], "Monitoring")
	Register("TauntsTracked", ns.BuildTauntsTrackedOptions, L["TRACKED_HEADER"], "Taunts")

	Register("Interrupts", ns.BuildInterruptsOptions, L["TAB_INTERRUPTS"], "Monitoring")

	Register("Fears", ns.BuildFearsOptions, L["TAB_FEARS"], "Monitoring")
	Register("FearsTracked", ns.BuildFearsTrackedOptions, L["TRACKED_HEADER"], "Fears")

	-- Directly under Fears: the same news from opposite ends.
	Register("Incapacitated", ns.BuildIncapacitatedOptions, L["TAB_INCAPACITATED"], "Monitoring")

	-- Next after Incapacitated: losing control, then losing it for good.
	Register("TankDeaths", ns.BuildTankDeathsOptions, L["TAB_TANK_DEATHS"], "Monitoring")

	-- Last of the Monitoring tabs, as its group page lists it.
	Register("PeerPressure", ns.BuildPeerPressureOptions, L["TAB_PEER_PRESSURE"], "Monitoring")
	Register("PeerPressureTracked", ns.BuildPeerPressureTrackedOptions, L["TRACKED_HEADER"], "PeerPressure")

	-- The Bad tabs sit together, alphabetically, as the Naughty List page lists them.
	Register("BadMages", ns.BuildBadMagesOptions, L["TAB_BAD_MAGES"], "NaughtyList")

	Register("BadParryMonkeys", ns.BuildBadParryMonkeysOptions, L["TAB_BAD_PARRY_MONKEYS"], "NaughtyList")

	Register("BadPets", ns.BuildBadPetsOptions, L["TAB_BAD_PETS"], "NaughtyList")
	Register("BadPetsTracked", ns.BuildBadPetsTrackedOptions, L["TRACKED_HEADER"], "BadPets")

	-- Registered on every flavor, Season of Discovery included: a status line says a priest rune gives the rage back, rather than the tab hiding.
	Register("BadPriests", ns.BuildBadPriestsOptions, L["TAB_BAD_PRIESTS"], "NaughtyList")

	-- Last because its tools are in beta and it ships off. ns.FEATURE_KEYS carries the same order; keep the two in step.
	Register("TankingTools", ns.BuildTankingToolsOptions, L["TAB_TANKING_TOOLS"])

	-- One sub-panel per tool, in ns.TANKING_TOOLS order; each builder is named after its registry key.
	for _, tool in ipairs(ns.TANKING_TOOLS) do
		Register(tool.registry, ns["Build" .. tool.registry .. "Options"], L[tool.headerKey], "TankingTools")
	end
end

-- Deferred, never file-scope: the Profiles builder reaches ns.db, which does not exist until the SavedVariables init.
function ns.RegisterOptionsPanels()
	Register("General", ns.BuildGeneralOptions, L["ADDON_TITLE"])

	-- WoW Forever gets one page in place of the feature tree: the only alerts that can run there (Features/Forever-Casts.lua).
	if ns.FLAVOR == "Camelot" then
		Register("Forever", ns.BuildForeverOptions, L["TAB_FOREVER"])
	else
		RegisterFeaturePanels()
	end

	-- AceDBOptions-3.0 names the panel in every locale it ships, so the tab takes its name from the table.
	Register("Profiles", ns.BuildProfilesOptions, ns.BuildProfilesOptions().name)

	Register("FeedbackSupport", ns.BuildFeedbackSupportOptions, L["OPTIONS_FEEDBACK"])

	-- The tabs come and go with the enable toggle (see Diagnostics/Options-Diagnostics.lua).
	Register("Diagnostics", ns.BuildDiagnosticsOptions, ns.DiagnosticsStrings.TAB)
end

--------------------------------------------------------------------------------
-- Slash Commands
--------------------------------------------------------------------------------

-- The kit's opener (Options/Options-Kit.lua): refused in combat, then the root panel.
SLASH_CONTROLFREAK1 = "/freak"
SlashCmdList["CONTROLFREAK"] = function()
	ns:OpenOptionsPanel()
end

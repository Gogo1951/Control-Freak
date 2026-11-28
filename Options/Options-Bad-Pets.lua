local _, ns = ...

local L = ns.L
local Kit = ns.OptionsKit

local function Feature()
	return ns.db.profile.badPets
end

local function Section()
	return ns.db.profile.badPets.alert
end

function ns.BuildBadPetsOptions()
	local args = {}
	local hidden = ns.AddFeatureScope(args, Feature, "BAD_PETS_SUMMARY", "BAD_PETS_ENABLE", 1, "badPets")

	-- One pet, growl and mob for both examples: the group's line and the owner's whisper describe the same event.
	local GROWL = ns.SpellPart(ns.SAMPLE_SPELL_IDS.GROWL)
	local BOSS = ns.SampleBoss()

	-- A growl lands on one mob, so ladder and mark apply. The whisper never goes to yourself, whatever the My row says.
	ns.AddWhoseAlertSection(args, "alert", Section, 20, hidden, {
		headerKey = "BAD_PETS_ALERT_HEADER",
		enableKey = "BAD_PETS_ALERT_ENABLE",
		descKey = "BAD_PETS_ALERT_DESC",
		mineKey = "BAD_PETS_ALERT_MINE",
		othersKey = "BAD_PETS_ALERT_OTHERS",
		sample = {
			key = "BAD_PET",
			row = "others",
			args = { ns.SampleOther("HUNTER"), ns.SAMPLE_PET, GROWL, ns.SampleTarget(BOSS) },
		},
		extraRow = function(rowArgs, order, rowsHidden)
			rowArgs.petCheckRow = ns.PetCheckRow(order, rowsHidden, function()
				return Feature()
			end)
		end,
		-- The whisper goes to the pet's owner, not an alert output, so it sits below the example with one of its own.
		afterSample = function(rowArgs, order, rowsHidden)
			ns.AddWhisperRow(rowArgs, "badPets", order, rowsHidden, {
				labelKey = "BAD_PETS_WHISPER_ENABLE",
				descKey = "BAD_PETS_WHISPER_ENABLE_DESC",
				cooldownDescKey = "BAD_PETS_COOLDOWN_DESC",
				cooldowns = ns.BAD_PET_COOLDOWNS,
				composer = {
					kind = "pet",
					values = function()
						return { name = ns.SampleOther("HUNTER"), pet = ns.SAMPLE_PET, spell = GROWL, target = BOSS }
					end,
					tokens = {
						{ "name", "MESSAGE_TOKEN_PET_NAME" },
						{ "pet", "MESSAGE_TOKEN_PET_PET" },
						{ "spell", "MESSAGE_TOKEN_PET_SPELL" },
						{ "target", "MESSAGE_TOKEN_PET_TARGET" },
					},
				},
				getWhisper = function()
					return Feature().whisper
				end,
				setWhisper = function(_, value)
					Feature().whisper = value
				end,
				getCooldown = function()
					return ns.ResolveChoice(Feature().cooldown, ns.BAD_PET_COOLDOWNS, ns.BAD_PET_COOLDOWN_DEFAULT)
				end,
				setCooldown = function(_, value)
					Feature().cooldown = value
				end,
			})
		end,
	})

	return {
		type = "group",
		name = L["TAB_BAD_PETS"],
		args = args,
	}
end

-- The Tracked Abilities sub-panel under Bad Pets; not hidden, for the reason Taunts' is not.
function ns.BuildBadPetsTrackedOptions()
	local args = {
		abilitiesDesc = Kit.Desc(L["BAD_PETS_ABILITIES_DESC"], 1),
		abilitiesDescSpace = Kit.Spacer(2),
	}
	ns.AddQuietStatus(args, 0.4, "badPets", "TAB_BAD_PETS")

	for key, value in
		pairs(ns.BuildAbilityToggles({
			categories = { PET_TAUNT = true },
			order = 3,
		}))
	do
		args[key] = value
	end

	return {
		type = "group",
		name = Kit.SubPanelTitle(L["TAB_BAD_PETS"], L["TRACKED_HEADER"]),
		args = args,
	}
end

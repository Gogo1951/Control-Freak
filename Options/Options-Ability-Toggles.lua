local _, ns = ...

local L = ns.L
local Kit = ns.OptionsKit

--------------------------------------------------------------------------------
-- Spell Toggle Widget
--------------------------------------------------------------------------------

--[[
    Checkbox that shows the spell's own tooltip. The stock CheckBox sends OnEnter
    to AceConfigDialog, which draws name/desc and leaves no room for the real one.
    The option's arg carries the spell id (highest rank this client has).
]]
local AceGUI = LibStub("AceGUI-3.0")
local SPELL_TOGGLE_WIDGET_VERSION = 1

local function SpellToggleOnEnter(frame)
	local self = frame.obj
	local option = self:GetUserData("option")
	local spellId = option and option.arg
	if not spellId then
		return
	end
	GameTooltip:SetOwner(frame, "ANCHOR_RIGHT")
	GameTooltip:SetHyperlink("spell:" .. spellId)
	GameTooltip:Show()
end

local function SpellToggleOnLeave()
	GameTooltip:Hide()
end

local function SpellToggleOnClick(frame)
	local self = frame.obj
	if self.disabled then
		return
	end
	self.checked = not self.checked
	self:SetValue(self.checked)
	PlaySound(self.checked and 856 or 857) -- checkbox on / off
	self:Fire("OnValueChanged", self.checked)
end

local spellToggleMethods = {}

function spellToggleMethods:OnAcquire()
	self:SetValue(false)
	self:SetDisabled(nil)
	self:SetWidth(200)
	self:SetHeight(24)
end

function spellToggleMethods:OnRelease()
	self.frame:Enable()
end

function spellToggleMethods:SetValue(value)
	self.checked = value and true or false
	if self.checked then
		self.check:Show()
	else
		self.check:Hide()
	end
end

function spellToggleMethods:GetValue()
	return self.checked
end

function spellToggleMethods:SetLabel(text)
	self.text:SetText(text or "")
end

function spellToggleMethods:SetDisabled(disabled)
	self.disabled = disabled
	if disabled then
		self.frame:Disable()
		self.text:SetTextColor(0.5, 0.5, 0.5)
	else
		self.frame:Enable()
		self.text:SetTextColor(1, 1, 1)
	end
end

-- AceConfigDialog calls these on every toggle; this row has no use for them.
function spellToggleMethods:SetTriState() end

function spellToggleMethods:SetDescription() end

function spellToggleMethods:SetImage() end

local function SpellToggleConstructor()
	local frame = CreateFrame("Button", nil, UIParent)
	frame:EnableMouse(true)
	frame:SetHeight(24)
	frame:RegisterForClicks("AnyUp")
	frame:SetScript("OnEnter", SpellToggleOnEnter)
	frame:SetScript("OnLeave", SpellToggleOnLeave)
	frame:SetScript("OnClick", SpellToggleOnClick)

	local checkbg = frame:CreateTexture(nil, "ARTWORK")
	checkbg:SetWidth(24)
	checkbg:SetHeight(24)
	checkbg:SetPoint("TOPLEFT")
	checkbg:SetTexture(130755) -- Interface\Buttons\UI-CheckBox-Up

	local check = frame:CreateTexture(nil, "OVERLAY")
	check:SetAllPoints(checkbg)
	check:SetTexture(130751) -- Interface\Buttons\UI-CheckBox-Check

	local highlight = frame:CreateTexture(nil, "HIGHLIGHT")
	highlight:SetAllPoints(checkbg)
	highlight:SetTexture(130753) -- Interface\Buttons\UI-CheckBox-Highlight
	highlight:SetBlendMode("ADD")

	local text = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	text:SetJustifyH("LEFT")
	text:SetPoint("LEFT", checkbg, "RIGHT", 1, 0)
	text:SetPoint("RIGHT")

	local widget = {
		frame = frame,
		checkbg = checkbg,
		check = check,
		highlight = highlight,
		text = text,
		type = ns.SPELL_TOGGLE_WIDGET_TYPE,
	}

	for method, func in pairs(spellToggleMethods) do
		widget[method] = func
	end
	frame.obj = widget

	return AceGUI:RegisterAsWidget(widget)
end

AceGUI:RegisterWidgetType(ns.SPELL_TOGGLE_WIDGET_TYPE, SpellToggleConstructor, SPELL_TOGGLE_WIDGET_VERSION)

--------------------------------------------------------------------------------
-- Ability Toggles
--------------------------------------------------------------------------------

local CLASS_ORDER = {
	"WARRIOR",
	"PALADIN",
	"HUNTER",
	"ROGUE",
	"PRIEST",
	"DEATHKNIGHT",
	"SHAMAN",
	"MAGE",
	"WARLOCK",
	"DRUID",
	"ITEM",
}

-- Pet heading comes from a format string: a locale may not put the qualifier after the class name.
local BUCKET_SUFFIXES = { "", "Pet" }

local function ClassLabel(class, isPet)
	if class == "ITEM" then
		return Kit.Color("MUTED", L["ABILITIES_ITEMS"])
	end
	local name = ns.ClassName(class)
	if isPet then
		name = string.format(L["ABILITIES_CLASS_PET"], name)
	end
	local hex = ns.CLASS_COLORS[class]
	if hex then
		return "|cff" .. hex .. name .. "|r"
	end
	return name
end

--[[
    Reads the groups ns.BuildAbilityIndex built (Features/Ability-Index.lua), which
    already dropped unknown spells, so every group has a rank to draw. Unchecking
    ignores every rank, including ones this client cannot see, so the choice
    survives leveling or a flavor change.

    options:
      categories  -- set of ability categories to draw
      order       -- the first group's order
      hidden      -- optional predicate hung on every group
      kindPicker  -- Single Target / AOE dropdown beside each row (Taunts tab);
                     see ns.GetTauntKind in Features/Ability-Index.lua
]]
function ns.BuildAbilityToggles(options)
	local args = {}
	local byClass = {}
	local hidden = options.hidden

	for _, group in ipairs(ns.ABILITY_GROUPS) do
		if options.categories[group.category] then
			local bucketKey = group.class .. (group.category == "PET_TAUNT" and "Pet" or "")
			local entries = byClass[bucketKey]
			if not entries then
				entries = {}
				byClass[bucketKey] = entries
			end
			entries[#entries + 1] = group
		end
	end

	local groupOrder = options.order
	for _, class in ipairs(CLASS_ORDER) do
		for _, suffix in ipairs(BUCKET_SUFFIXES) do
			local entries = byClass[class .. suffix]
			if entries then
				table.sort(entries, function(a, b)
					return a.name < b.name
				end)

				local classArgs = {}
				for index, group in ipairs(entries) do
					local label = group.name
					if group.icon then
						label = "|T" .. group.icon .. ":16|t " .. group.name
					end
					local function IsTracked()
						return not ns.IsAbilityIgnored(group.entry)
					end

					classArgs["ability" .. index] = {
						type = "toggle",
						dialogControl = ns.SPELL_TOGGLE_WIDGET_TYPE,
						name = label,
						-- The widget reads arg to pick the spell whose tooltip it shows.
						arg = group.maxRankId,
						-- Full width: two columns wrapped long names ("Masterwork Target Dummy"). With a kind picker the label takes the half width so kinds line up with the dropdowns above.
						width = options.kindPicker and ns.OPTIONS_GROUP_LABEL_WIDTH or "full",
						order = index * 2 - 1,
						get = IsTracked,
						set = function(_, value)
							ns.SetAbilityTracked(group.entry, value)
							ns.RefreshSettings()
						end,
					}

					-- A fixed kind shows as text: a grayed dropdown on every row read as broken. Only kindChoice entries get the dropdown.
					if options.kindPicker and ns.IsTauntKindLocked(group.entry) then
						classArgs["kind" .. index] = {
							type = "description",
							name = Kit.SubLabel(L[group.entry.isAoe and "TAUNTS_KIND_AOE" or "TAUNTS_KIND_SINGLE"]),
							fontSize = "medium",
							width = ns.OPTIONS_CONTROL_WIDTH,
							order = index * 2,
						}
					elseif options.kindPicker then
						local entry = group.entry
						classArgs["kind" .. index] = {
							type = "select",
							name = "",
							desc = L["TAUNTS_KIND_DESC"],
							width = ns.OPTIONS_CONTROL_WIDTH,
							order = index * 2,
							values = {
								SINGLE = L["TAUNTS_KIND_SINGLE"],
								AOE = L["TAUNTS_KIND_AOE"],
							},
							sorting = ns.TAUNT_KINDS,
							-- Grayed while the row is unticked: an ignored taunt reports nothing either way.
							disabled = function()
								return not IsTracked()
							end,
							get = function()
								return ns.GetTauntKind(entry)
							end,
							-- Only a pick that differs from the data is stored, so the profile stays a diff.
							set = function(_, value)
								local default = entry.isAoe and "AOE" or "SINGLE"
								ns.db.profile.tauntKinds[entry.triggers[1]] = value ~= default and value or nil
								ns.RefreshSettings()
							end,
						}
					end
				end

				args["class" .. class .. suffix] = {
					type = "group",
					name = ClassLabel(class, suffix == "Pet"),
					inline = true,
					order = groupOrder,
					hidden = hidden,
					args = classArgs,
				}
				groupOrder = groupOrder + 1
			end
		end
	end

	return args
end

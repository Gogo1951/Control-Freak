local _, ns = ...

local L = ns.L

local LibDataBroker = LibStub("LibDataBroker-1.1")
local LibDBIcon = LibStub("LibDBIcon-1.0")

--------------------------------------------------------------------------------
-- LDB Data Object
--------------------------------------------------------------------------------

-- Handlers are the menu's (Minimap-Menu.lua); it closes itself when the cursor leaves. The kit counts Shift + Left-Click as Left-Click, so it's swallowed here: the button keeps no Shift click.
ns.LDBObject = LibDataBroker:NewDataObject(ns.LOCALE_NAME, {
	type = "launcher",
	label = L["ADDON_TITLE"],
	icon = ns.MINIMAP_ICON,
	iconCoords = ns.MINIMAP_ICON_COORDS,

	OnClick = function(self, button)
		if button == "LeftButton" and IsShiftKeyDown() then
			return
		end
		ns.HandleMenuClick(self, button)
	end,

	OnEnter = function(self)
		ns.ShowMenu(self, nil, "hover")
	end,

	OnLeave = function() end,
})

--------------------------------------------------------------------------------
-- Registration
--------------------------------------------------------------------------------

-- Called from Core once ns.db exists: LibDBIcon writes the angle and hide flag into the subtable it is handed.
function ns:RegisterMinimapButton()
	if not LibDBIcon:IsRegistered(ns.LOCALE_NAME) then
		LibDBIcon:Register(ns.LOCALE_NAME, ns.LDBObject, ns.db.profile.minimap)
		-- The Retail engine leaves the square icon off-center. Fitted by hand, not SetButtonIcon: its ResetButtonIcon calls icon:UpdateCoord(), which errors when another add-on replaces the button's icon.
		local button = LibDBIcon:GetMinimapButton(ns.LOCALE_NAME)
		if (ns.FLAVOR == "Camelot" or ns.FLAVOR == "Mainline") and button and button.icon then
			button.icon:SetSize(20, 20)
			button.icon:ClearAllPoints()
			button.icon:SetPoint("CENTER", 1, -0.35)
			local mask = button:CreateMaskTexture()
			mask:SetTexture(130924, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE") -- Interface\CharacterFrame\TempPortraitAlphaMask
			mask:SetAllPoints(button.icon)
			button.icon:AddMaskTexture(mask)
		end
	end
end

--[[
    Refresh, never Show/Hide: ResetProfile replaces the minimap subtable while
    LibDBIcon holds the old one, so Show/Hide would write the position to a
    detached table. Refresh with the current subtable re-points the button.
]]
function ns:ApplyMinimapButton()
	if not ns.db or not LibDBIcon:IsRegistered(ns.LOCALE_NAME) then
		return
	end
	LibDBIcon:Refresh(ns.LOCALE_NAME, ns.db.profile.minimap)
end

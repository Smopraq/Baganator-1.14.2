-- 1.14.2 port: the original SelectionPopout version needs Settings templates that
-- the 1.14.2 client does not have. This keeps the methods Corners.lua uses
-- (SetupOptions, SetText, OnEntryClicked) on top of a UIDropDownMenu.
BaganatorCustomiseCornersSelectionPopoutButtonMixin = {}

function BaganatorCustomiseCornersSelectionPopoutButtonMixin:OnLoad()
  self.DropDown = Baganator.CustomiseDialog.CreateDropDown(self, 130, function(_, value)
    CloseDropDownMenus()
    self:OnEntryClicked({value = value})
  end)
  self.DropDown:SetPoint("LEFT", self, "LEFT", -16, 0)
end

function BaganatorCustomiseCornersSelectionPopoutButtonMixin:SetupOptions(entries, values)
  self.DropDown.entries = entries
  self.DropDown.values = values
end

function BaganatorCustomiseCornersSelectionPopoutButtonMixin:SetText(text)
  UIDropDownMenu_SetText(self.DropDown, text)
end

-- Corners.lua hooks this to pick up the chosen corner item
function BaganatorCustomiseCornersSelectionPopoutButtonMixin:OnEntryClicked(entryData)
end

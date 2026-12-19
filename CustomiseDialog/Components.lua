-- 1.14.2 port: the Settings dropdown templates are not on this client, so
-- dropdowns are built on UIDropDownMenuTemplate (interface/framexml/uidropdownmenutemplates.xml)
local dropDownCount = 0
function Baganator.CustomiseDialog.CreateDropDown(parent, width, onSelect)
  dropDownCount = dropDownCount + 1
  local dropDown = CreateFrame("Frame", "BaganatorCustomiseDropDown" .. dropDownCount, parent, "UIDropDownMenuTemplate")
  UIDropDownMenu_SetWidth(dropDown, width)
  dropDown.entries, dropDown.values = {}, {}
  UIDropDownMenu_Initialize(dropDown, function()
    for index, label in ipairs(dropDown.entries) do
      local value = dropDown.values[index]
      local info = UIDropDownMenu_CreateInfo()
      info.text = label
      info.value = value
      info.checked = dropDown.selectedValue ~= nil and dropDown.selectedValue == value
      info.func = function()
        onSelect(dropDown, value, label)
      end
      UIDropDownMenu_AddButton(info)
    end
  end)
  return dropDown
end


-- 1.14.2 port, round 7: flat, modern look for the options panel (design L
-- approved 2026-12-16 16:12). Built only from what the 1.14.2 client has:
-- Texture:SetColorTexture (interface\SharedXML\AddonList.lua:213) for flat
-- fills, and the round TempPortraitAlphaMask file (used by
-- interface\FrameXML\AlertFrameSystems.lua:924) for switch knobs and slider
-- thumbs.
local Style = {
  background = {0.078, 0.082, 0.094},
  card = {0.118, 0.125, 0.145},
  line = {0.204, 0.216, 0.243},
  subtle = {0.55, 0.565, 0.6},
  accent = {0.4, 0.733, 1},
  off = {0.275, 0.29, 0.32},
  text = {0.9, 0.9, 0.91},
  circle = "Interface\\CharacterFrame\\TempPortraitAlphaMask",
}
Baganator.CustomiseDialog.Style = Style

function Baganator.CustomiseDialog.ColorTexture(parent, layer, color, alpha)
  local texture = parent:CreateTexture(nil, layer)
  texture:SetColorTexture(color[1], color[2], color[3], alpha or 1)
  return texture
end
local ColorTexture = Baganator.CustomiseDialog.ColorTexture

-- Flat text box
function Baganator.CustomiseDialog.CreateEditBox(parent)
  local editBox = CreateFrame("EditBox", nil, parent)
  editBox:SetAutoFocus(false)
  editBox:SetHeight(22)
  editBox:SetFontObject(GameFontHighlight)
  editBox:SetTextInsets(6, 6, 0, 0)
  ColorTexture(editBox, "BACKGROUND", Style.line):SetAllPoints()
  local fill = ColorTexture(editBox, "BORDER", Style.background)
  fill:SetPoint("TOPLEFT", 1, -1)
  fill:SetPoint("BOTTOMRIGHT", -1, 1)
  editBox:SetScript("OnEscapePressed", function() editBox:ClearFocus() end)
  editBox:SetScript("OnEnterPressed", function() editBox:ClearFocus() end)
  return editBox
end

-- Settings of an option go to Syndicator's settings when the option says so
-- (Tooltips tab), otherwise to Baganator's.
local function GetConfig(self)
  return self.config or Baganator.Config
end

BaganatorCheckBoxMixin = {}

function BaganatorCheckBoxMixin:OnLoad()
  self.Hover = ColorTexture(self, "BACKGROUND", Style.accent, 0.08)
  self.Hover:SetAllPoints()
  self.Hover:Hide()

  self.Label = self:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
  self.Label:SetPoint("LEFT", 12, 0)
  self.Label:SetPoint("RIGHT", self.CheckBox, "LEFT", -10, 0)
  self.Label:SetJustifyH("LEFT")

  self.Track = ColorTexture(self.CheckBox, "BACKGROUND", Style.off)
  self.Track:SetAllPoints()
  self.Knob = self.CheckBox:CreateTexture(nil, "ARTWORK")
  self.Knob:SetTexture(Style.circle)
  self.Knob:SetSize(10, 10)

  self.CheckBox:SetScript("OnEnter", function() self:OnEnter() end)
  self.CheckBox:SetScript("OnLeave", function() self:OnLeave() end)

  self:UpdateSwitch()
end

function BaganatorCheckBoxMixin:UpdateSwitch()
  local color = self.CheckBox:GetChecked() and Style.accent or Style.off
  self.Track:SetColorTexture(color[1], color[2], color[3], 1)
  self.Knob:ClearAllPoints()
  if self.CheckBox:GetChecked() then
    self.Knob:SetPoint("RIGHT", self.CheckBox, "RIGHT", -2, 0)
  else
    self.Knob:SetPoint("LEFT", self.CheckBox, "LEFT", 2, 0)
  end
end

function BaganatorCheckBoxMixin:Init(details)
  Mixin(self, details)
  self.Label:SetText(self.text)
  if self.root then
    self.CheckBox:SetScript("OnClick", function()
      Baganator.Config.Get(self.root)[self.option] = self.CheckBox:GetChecked()
      self:UpdateSwitch()
      if self.event then -- Changes inside a table don't trigger SettingChanged
        Baganator.CallbackRegistry:TriggerEvent(self.event)
      end
    end)
  else
    self.CheckBox:SetScript("OnClick", function()
      GetConfig(self).Set(self.option, self.CheckBox:GetChecked())
      self:UpdateSwitch()
    end)
  end
end

function BaganatorCheckBoxMixin:SetValue(value)
  self.CheckBox:SetChecked(value)
  self:UpdateSwitch()
end

function BaganatorCheckBoxMixin:OnEnter()
  self.Hover:Show()
end

function BaganatorCheckBoxMixin:OnLeave()
  self.Hover:Hide()
end

function BaganatorCheckBoxMixin:OnMouseUp()
  self.CheckBox:Click()
end

-- Splits a slider text such as "%s Bag Columns" into the label ("Bag Columns")
-- and the value part ("%s"), so the value can be shown on the right.
local function SplitValuePattern(pattern)
  local valuePart = pattern:match("%%s[^%s]*") or "%s"
  local label = (pattern:gsub("%%s[^%s]*", ""))
  label = (label:gsub("%%%%", "%%"))
  return strtrim(label), valuePart
end

BaganatorSliderMixin = {}

function BaganatorSliderMixin:OnLoad()
  self.Label = self:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
  self.Label:SetPoint("TOPLEFT", 12, -2)
  self.Label:SetJustifyH("LEFT")
  self.Value = self:CreateFontString(nil, "ARTWORK", "GameFontNormal")
  self.Value:SetPoint("TOPRIGHT", -12, -2)
  self.Value:SetTextColor(Style.accent[1], Style.accent[2], Style.accent[3])
  self.Label:SetPoint("RIGHT", self.Value, "LEFT", -10, 0)

  self.Track = ColorTexture(self.Slider, "BACKGROUND", Style.off)
  self.Track:SetHeight(3)
  self.Track:SetPoint("LEFT")
  self.Track:SetPoint("RIGHT")
  self.Fill = ColorTexture(self.Slider, "ARTWORK", Style.accent)
  self.Fill:SetHeight(3)
  self.Fill:SetPoint("LEFT", self.Track, "LEFT")
  self.Fill:SetPoint("RIGHT", self.Slider.Thumb, "CENTER")
  self.Slider.Thumb:SetTexture(Style.circle)
end

function BaganatorSliderMixin:Init(details)
  Mixin(self, details)
  local label, valuePart = SplitValuePattern(self.valuePattern)
  self.Label:SetText(label)
  self.Slider:SetMinMaxValues(self.min, self.max)
  self.Slider:SetValueStep(1)
  -- 1.14.2 port: SetObeyStepOnDrag is not used anywhere in the 1.14.2 UI files
  if self.Slider.SetObeyStepOnDrag then
    self.Slider:SetObeyStepOnDrag(true)
  end

  self.Slider:SetScript("OnValueChanged", function()
    local value = self.Slider:GetValue()
    if self.scale then
      value = value / self.scale
    end
    GetConfig(self).Set(self.option, value)
    self.Value:SetText(valuePart:format(math.floor(self.Slider:GetValue())))
  end)
end

function BaganatorSliderMixin:SetValue(value)
  self.Slider:SetValue(value * (self.scale or 1))
end

function BaganatorSliderMixin:OnMouseWheel(delta)
  self.Slider:SetValue(self.Slider:GetValue() + delta)
end

BaganatorDropDownMixin = {}

function BaganatorDropDownMixin:Init(details)
  Mixin(self, details)
  -- 1.14.2 port: UIDropDownMenu in place of SelectionPopoutButtonTemplate.
  -- Round 7: its art (Left/Middle/Right, uidropdownmenutemplates.xml) is
  -- hidden and replaced by a flat box; the arrow button is Blizzard's.
  if not self.DropDown then
    self.DropDown = Baganator.CustomiseDialog.CreateDropDown(self, 200, function(_, value)
      GetConfig(self).Set(self.option, value)
      self:SetValue(value)
    end)
    local dropDown = self.DropDown
    dropDown:SetPoint("LEFT", self, "LEFT", -4, 0)
    dropDown.Left:Hide()
    dropDown.Middle:Hide()
    dropDown.Right:Hide()
    local border = ColorTexture(dropDown, "BACKGROUND", Style.line)
    border:SetPoint("TOPLEFT", 16, -4)
    border:SetPoint("BOTTOMRIGHT", -16, 4)
    local fill = ColorTexture(dropDown, "BORDER", Style.background)
    fill:SetPoint("TOPLEFT", border, "TOPLEFT", 1, -1)
    fill:SetPoint("BOTTOMRIGHT", border, "BOTTOMRIGHT", -1, 1)
    dropDown.Text:SetFontObject(GameFontHighlight)
    dropDown.Text:SetJustifyH("LEFT")
    dropDown.Text:ClearAllPoints()
    dropDown.Text:SetPoint("LEFT", dropDown, "LEFT", 26, 0)
  end
  self.DropDown.entries = self.entries
  self.DropDown.values = self.values
end

function BaganatorDropDownMixin:SetValue(value)
  self.DropDown.selectedValue = value
  local index = tIndexOf(self.values, value)
  UIDropDownMenu_SetText(self.DropDown, index and self.entries[index] or "")
end

BaganatorHeaderMixin = {}

function BaganatorHeaderMixin:Init(details)
  self.Label:SetText(details.text);
end

function BaganatorHeaderMixin:SetValue(value)
end

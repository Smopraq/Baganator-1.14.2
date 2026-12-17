StaticPopupDialogs["Baganator.CategoriesMessage"] = {
  text = "%s",
  button1 = OKAY,
  timeout = 0,
  hideOnEscape = 1,
}

function Baganator.CustomiseDialog.ShowCategoriesMessage(text)
  StaticPopup_Show("Baganator.CategoriesMessage", text)
end

-- 1.14.2 port: one small window with a text box, used to copy an export text
-- and to paste an import text. Flat look of the options panel.
local dialog
local function GetDialog()
  if dialog then
    return dialog
  end

  local CD = Baganator.CustomiseDialog
  dialog = CreateFrame("Frame", "BaganatorCategoriesTextDialog", UIParent)
  dialog:Hide()
  table.insert(UISpecialFrames, "BaganatorCategoriesTextDialog")
  dialog:SetSize(420, 104)
  dialog:SetPoint("TOP", 0, -135)
  dialog:SetFrameStrata("DIALOG")
  dialog:SetToplevel(true)
  dialog:EnableMouse(true)
  CD.ColorTexture(dialog, "BACKGROUND", CD.Style.line):SetAllPoints()
  local fill = CD.ColorTexture(dialog, "BORDER", CD.Style.background)
  fill:SetPoint("TOPLEFT", 1, -1)
  fill:SetPoint("BOTTOMRIGHT", -1, 1)

  dialog.Label = dialog:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
  dialog.Label:SetPoint("TOP", 0, -12)

  dialog.EditBox = CD.CreateEditBox(dialog)
  dialog.EditBox:SetPoint("TOPLEFT", 12, -34)
  dialog.EditBox:SetPoint("TOPRIGHT", -12, -34)
  dialog.EditBox:SetScript("OnEscapePressed", function() dialog:Hide() end)

  dialog.Accept = CD.CreateFlatButton(dialog, OKAY)
  dialog.Accept:SetPoint("BOTTOMRIGHT", dialog, "BOTTOM", -5, 10)
  dialog.Cancel = CD.CreateFlatButton(dialog, CANCEL)
  dialog.Cancel:SetPoint("BOTTOMLEFT", dialog, "BOTTOM", 5, 10)
  dialog.Cancel:SetScript("OnClick", function() dialog:Hide() end)

  return dialog
end

function Baganator.CustomiseDialog.ShowCopyDialog(text)
  GetDialog()
  dialog.Label:SetText(BAGANATOR_L_CTRL_C_TO_COPY)
  dialog.Accept:SetScript("OnClick", function() dialog:Hide() end)
  dialog.Cancel:Hide()
  -- Typing doesn't change the text
  dialog.EditBox:SetScript("OnTextChanged", function(_, isUserInput)
    if isUserInput then
      dialog.EditBox:SetText(text)
      dialog.EditBox:HighlightText()
    end
  end)
  dialog.EditBox:SetScript("OnEnterPressed", function() dialog:Hide() end)
  dialog:Show()
  dialog.EditBox:SetText(text)
  dialog.EditBox:SetFocus()
  dialog.EditBox:HighlightText()
end

function Baganator.CustomiseDialog.ShowImportDialog(callback)
  GetDialog()
  local function Accept()
    dialog:Hide()
    callback(dialog.EditBox:GetText())
  end
  dialog.Label:SetText(BAGANATOR_L_PASTE_YOUR_IMPORT_STRING_HERE)
  dialog.Accept:SetScript("OnClick", Accept)
  dialog.Cancel:Show()
  dialog.EditBox:SetScript("OnTextChanged", nil)
  dialog.EditBox:SetScript("OnEnterPressed", Accept)
  dialog:Show()
  dialog.EditBox:SetText("")
  dialog.EditBox:SetFocus()
end

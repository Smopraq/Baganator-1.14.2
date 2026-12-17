if not Syndicator then
  return
end

local CONTAINER_TYPE_TO_MESSAGE = {
  equipped = BAGANATOR_L_THAT_ITEM_IS_EQUIPPED,
  auctions = BAGANATOR_L_THAT_ITEM_IS_LISTED_ON_THE_AUCTION_HOUSE,
  mail = BAGANATOR_L_THAT_ITEM_IS_IN_A_MAILBOX,
  void = BAGANATOR_L_THAT_ITEM_IS_IN_VOID_STORAGE,
}

local dialogName = "Baganator_InventoryItemInX"
StaticPopupDialogs[dialogName] = {
  text = "",
  button1 = OKAY,
  timeout = 0,
  hideOnEscape = 1,
}

Syndicator.API.RegisterShowItemLocation(function(mode, entity, container, itemLink, searchText)
  StaticPopup_Hide(dialogName)
  if mode == "character" then
    if container == "bag" then
      Baganator.CallbackRegistry:TriggerEvent("GuildHide")
      Baganator.CallbackRegistry:TriggerEvent("BankHide")
      Baganator.CallbackRegistry:TriggerEvent("BagShow", entity)
      Baganator.CallbackRegistry:TriggerEvent("SearchTextChanged", searchText)
      Baganator.CallbackRegistry:TriggerEvent("HighlightIdenticalItems", itemLink)
    elseif container == "bank" then
      Baganator.CallbackRegistry:TriggerEvent("GuildHide")
      Baganator.CallbackRegistry:TriggerEvent("BagHide")
      Baganator.CallbackRegistry:TriggerEvent("BankShow", entity)
      Baganator.CallbackRegistry:TriggerEvent("SearchTextChanged", searchText)
      Baganator.CallbackRegistry:TriggerEvent("HighlightIdenticalItems", itemLink)
    else
      StaticPopupDialogs[dialogName].text = CONTAINER_TYPE_TO_MESSAGE[container]
      StaticPopup_Show(dialogName)
      return
    end
  elseif mode == "guild" then
    Baganator.CallbackRegistry:TriggerEvent("BagHide")
    Baganator.CallbackRegistry:TriggerEvent("BankHide")
    Baganator.CallbackRegistry:TriggerEvent("GuildShow", entity)
    Baganator.CallbackRegistry:TriggerEvent("GuildSetTab", tonumber(container))
    Baganator.CallbackRegistry:TriggerEvent("SearchTextChanged", searchText)
    Baganator.CallbackRegistry:TriggerEvent("HighlightIdenticalItems", itemLink)
  end
end)

-- 1.14.2 port: upstream's saved searches menu uses DropdownButton and MenuUtil,
-- which aren't on this client, so it is built with UIDropDownMenu and the label
-- is asked for with a StaticPopup
local function SaveSearch(label, search)
  local list = Baganator.Config.Get(Baganator.Config.Options.SAVED_SEARCHES)
  for _, details in ipairs(list) do
    if details.label == label then
      details.search = search
      return
    end
  end
  table.insert(list, {label = label, search = search})
  table.sort(list, function(a, b) return a.label < b.label end)
end

local function DeleteSearch(label)
  local list = Baganator.Config.Get(Baganator.Config.Options.SAVED_SEARCHES)
  for index, details in ipairs(list) do
    if details.label == label then
      table.remove(list, index)
      return
    end
  end
end

-- Returns false when there is no label to save the search with
local function SaveFromPopup(editBox, search)
  local label = strtrim(editBox:GetText())
  if label == "" then
    return false
  end
  SaveSearch(label, search)
  return true
end

local saveDialogName = "Baganator_SaveSearch"
StaticPopupDialogs[saveDialogName] = {
  text = BAGANATOR_L_CHOOSE_A_LABEL_FOR_THIS_SEARCH,
  button1 = ACCEPT,
  button2 = CANCEL,
  hasEditBox = 1,
  OnShow = function(self)
    self.editBox:SetText("")
    self.editBox:SetFocus()
  end,
  OnHide = function(self)
    self.editBox:SetText("")
  end,
  -- Returning true keeps the popup open
  OnAccept = function(self, search)
    return not SaveFromPopup(self.editBox, search)
  end,
  EditBoxOnEnterPressed = function(self, search)
    if SaveFromPopup(self, search) then
      self:GetParent():Hide()
    end
  end,
  EditBoxOnEscapePressed = function(self)
    self:GetParent():Hide()
  end,
  timeout = 0,
  whileDead = 1,
  hideOnEscape = 1,
}

local menu, menuSearchBox
local DELETE_MENU = "delete"

local function InitializeMenu(_, level)
  local list = Baganator.Config.Get(Baganator.Config.Options.SAVED_SEARCHES)

  if level == 2 then
    if UIDROPDOWNMENU_MENU_VALUE == DELETE_MENU then
      for _, details in ipairs(list) do
        local info = UIDropDownMenu_CreateInfo()
        info.text = details.label
        info.notCheckable = true
        info.func = function()
          DeleteSearch(details.label)
          CloseDropDownMenus()
        end
        UIDropDownMenu_AddButton(info, level)
      end
    end
    return
  end

  for _, details in ipairs(list) do
    local info = UIDropDownMenu_CreateInfo()
    info.text = details.label
    info.notCheckable = true
    info.func = function()
      Baganator.CallbackRegistry:TriggerEvent("SearchTextChanged", details.search)
    end
    UIDropDownMenu_AddButton(info, level)
  end
  if #list > 0 then
    UIDropDownMenu_AddSeparator(level)
  end

  local search = menuSearchBox:GetText()
  local info = UIDropDownMenu_CreateInfo()
  info.text = BAGANATOR_L_SAVE_SEARCH
  info.notCheckable = true
  if search == "" then
    info.disabled = true
    info.tooltipTitle = BAGANATOR_L_NOTHING_TO_SAVE
    info.tooltipWhileDisabled = true
    info.tooltipOnButton = true
  else
    info.func = function()
      StaticPopup_Show(saveDialogName, nil, nil, search)
    end
  end
  UIDropDownMenu_AddButton(info, level)

  if #list > 0 then
    info = UIDropDownMenu_CreateInfo()
    info.text = DELETE
    info.value = DELETE_MENU
    info.notCheckable = true
    info.hasArrow = true
    info.keepShownOnClick = true
    UIDropDownMenu_AddButton(info, level)
  end
end

function Baganator.UnifiedViews.ToggleSavedSearchesMenu(button, searchBox)
  if menuSearchBox ~= searchBox then
    CloseDropDownMenus()
    menuSearchBox = searchBox
  end
  if not menu then
    menu = CreateFrame("Frame", "BaganatorSavedSearchesMenu", UIParent, "UIDropDownMenuTemplate")
    UIDropDownMenu_Initialize(menu, InitializeMenu, "MENU")
  end
  ToggleDropDownMenu(1, nil, menu, button, 0, 0)
end

function Baganator.UnifiedViews.HideSavedSearchesMenu()
  if menu and UIDROPDOWNMENU_OPEN_MENU == menu then
    CloseDropDownMenus()
  end
end

-- Don't leave a search active that can't be seen or cleared
Baganator.CallbackRegistry:RegisterCallback("SettingChanged", function(_, settingName)
  if settingName == Baganator.Config.Options.SHOW_SEARCH_BOX and not Baganator.Config.Get(settingName) then
    Baganator.CallbackRegistry:TriggerEvent("SearchTextChanged", "")
  end
end)

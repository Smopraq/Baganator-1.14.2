local addonName, addonTable = ...
local C_AddOns = BaganatorCompat.API.C_AddOns -- 1.14.2 port: see Compatibility\Era1142.lua

local IsRetailCheck = function()
  return Baganator.Constants.IsRetail
end

local NotIsEraCheck = function()
  return not Baganator.Constants.IsEra
end

local WINDOW_OPTIONS = {
  {
    type = "checkbox",
    text = BAGANATOR_L_LOCK_INVENTORY_FRAMES,
    option = "lock_frames",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_ENABLE_BACKPACK_VIEW,
    option = "enable_backpack_view",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_ENABLE_BANK_VIEW,
    option = "enable_bank_view",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_ENABLE_GUILD_VIEW,
    option = "enable_guild_view",
    check = NotIsEraCheck,
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_REMOVE_INVENTORY_BORDERS,
    option = "no_frame_borders",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_PLACE_BAG_ROW_WITH_MISSING_SLOTS_AT_THE_TOP,
    option = "bag_empty_space_at_top",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_SHOW_CHARACTER_RACE_ICONS,
    option = "show_character_race_icons",
  },
  {
    type = "slider",
    min = 1,
    max = 100,
    lowText = "0%",
    highText = "100%",
    scale = 100,
    valuePattern = BAGANATOR_L_X_TRANSPARENCY,
    option = "view_alpha",
  },
  {
    type = "slider",
    min = 1,
    max = 24,
    lowText = "1",
    highText = "24",
    valuePattern = BAGANATOR_L_X_BAG_COLUMNS,
    option = "bag_view_width",
  },
  {
    type = "slider",
    min = 1,
    max = 42,
    lowText = "1",
    highText = "42",
    valuePattern = BAGANATOR_L_X_BANK_COLUMNS,
    option = "bank_view_width",
  },
  {
    type = "slider",
    min = 1,
    max = 42,
    lowText = "1",
    highText = "42",
    valuePattern = BAGANATOR_L_X_GUILD_COLUMNS,
    option = "guild_view_width",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_REDUCE_SPACING_BETWEEN_UI_COMPONENTS,
    option = "reduce_spacing",
  },
}

local ICON_OPTIONS = {
  {
    type = "checkbox",
    text = BAGANATOR_L_CUSTOMISE_EMPTY_SLOTS,
    option = "empty_slot_background",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_HIDE_BOE_STATUS_ON_COMMON,
    option = "hide_boe_on_common",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_USE_ITEM_QUALITY_COLORS_FOR_ICON_TEXT,
    option = "icon_text_quality_colors",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_ICON_GREY_JUNK_ITEMS,
    option = "icon_grey_junk",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_ITEMS_FLASH_ON_ALT_CLICK,
    option = "icon_flash_similar_alt",
  },
  {
    type = "slider",
    min = 10,
    max = 70,
    lowText = "10",
    highText = "70",
    valuePattern = BAGANATOR_L_X_ICON_SIZE,
    option = "bag_icon_size",
  },
  {
    type = "slider",
    min = 5,
    max = 40,
    lowText = "5",
    highText = "40",
    valuePattern = BAGANATOR_L_X_ICON_TEXT_FONT_SIZE,
    option = "icon_text_font_size",
  },
}
local OPEN_CLOSE_OPTIONS = {
  {
    type = "checkbox",
    text = BAGANATOR_L_BANK,
    option = "bank",
    root = "auto_open",
  },
  {
    type = "checkbox",
    text = GUILD_BANK,
    option = "guild_bank",
    root = "auto_open",
    check = NotIsEraCheck,
  },
  {
    type = "checkbox",
    text = TRADE,
    option = "trade_partner",
    root = "auto_open",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_CRAFTING_WINDOW,
    option = "tradeskill",
    root = "auto_open",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_AUCTION_HOUSE,
    option = "auction_house",
    root = "auto_open",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_VOID_STORAGE,
    option = "void_storage",
    root = "auto_open",
    check = IsRetailCheck,
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_MAIL,
    option = "mail",
    root = "auto_open",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_VENDOR,
    option = "merchant",
    root = "auto_open",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_SOCKET_INTERFACE,
    option = "sockets",
    root = "auto_open",
    check = NotIsEraCheck,
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_SCRAPPING_MACHINE,
    option = "scrapping_machine",
    root = "auto_open",
    check = IsRetailCheck,
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_FORGE_OF_BONDS,
    option = "forge_of_bonds",
    root = "auto_open",
    check = IsRetailCheck,
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_CHARACTER_PANEL,
    option = "character_panel",
    root = "auto_open",
  },
}
local SORTING_OPTIONS = {
  {
    type = "checkbox",
    text = BAGANATOR_L_AUTO_SORT_ON_OPENING_BAGS,
    option = "auto_sort_on_open",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_SORT_START_AT_BOTTOM,
    option = "sort_start_at_bottom",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_SORT_IGNORE_SLOTS_AT_END_NOT_START,
    option = "sort_ignore_slots_at_end",
  },
  {
    type = "slider",
    min = 0,
    max = 128,
    lowText = "0",
    highText = "128",
    valuePattern = BAGANATOR_L_X_BAG_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC,
    option = "sort_ignore_slots_count_2",
  },
  {
    type = "slider",
    min = 0,
    max = 500,
    lowText = "0",
    highText = "500",
    valuePattern = BAGANATOR_L_X_BANK_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC,
    option = "sort_ignore_bank_slots_count",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_REVERSE_GROUPS_SORT_ORDER,
    option = "reverse_groups_sort_order",
  },
}
local BUTTONS_OPTIONS = {
  {
    type = "checkbox",
    text = BAGANATOR_L_CUSTOMISE_SHOW_TABS,
    option = "show_recents_tabs_main_view",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_SHOW_BUTTONS_ON_ALT,
    option = "show_buttons_on_alt",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_SHOW_SORT_BUTTON,
    option = "show_sort_button_2",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_SHOW_TRANSFER_BUTTON,
    option = "show_transfer_button",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_SHOW_GUILD_BANK_BUTTON_RELOAD_REQUIRED,
    option = "show_guild_bank_button",
    check = NotIsEraCheck,
  },
}

table.sort(OPEN_CLOSE_OPTIONS, function(a, b)
  return a.text < b.text
end)

-- 1.14.2 port, round 7: modern flat layout inside the Interface Options panel
-- (design L approved 2026-12-16 16:12). Options are grouped in cards; card
-- titles that have no locale string yet are the English ones from that design.
local CARD_TITLES = {
  GENERAL = "General",
  SIZE = "Size",
  DISPLAY = "Display",
  ICON_SIZE = "Icon size",
  ICON_TEXT = "Icon text",
  OPEN_BAGS_WITH = "Open bags with",
  BEHAVIOUR = "Behaviour",
  IGNORE_SLOTS = "Ignore slots when sorting (character specific)",
  LIMIT = "Limit",
}

local CD = Baganator.CustomiseDialog
local Style = CD.Style
local GAP = 10
local ROW_TEMPLATES = {
  checkbox = {"BaganatorCheckBoxTemplate", 24},
  slider = {"BaganatorSliderTemplate", 38},
  dropdown = {"BaganatorDropDownTemplate", 32},
}

local function IsShownOption(option)
  return not option.check or option.check()
end

local function OfType(options, optionType)
  local result = {}
  for _, option in ipairs(options) do
    if option.type == optionType and IsShownOption(option) then
      table.insert(result, option)
    end
  end
  return result
end

local function WithOption(options, name)
  for _, option in ipairs(options) do
    if option.option == name then
      return {option}
    end
  end
  return {}
end

-- A card: flat background, a thin edge on the left, a small title and the
-- option rows stacked under it.
local function GenerateCard(parent, title, options)
  local card = CreateFrame("Frame", nil, parent)
  local background = CD.ColorTexture(card, "BACKGROUND", Style.card)
  background:SetAllPoints()
  local edge = CD.ColorTexture(card, "BORDER", Style.line)
  edge:SetPoint("TOPLEFT")
  edge:SetPoint("BOTTOMLEFT")
  edge:SetWidth(2)
  local titleText = card:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
  titleText:SetPoint("TOPLEFT", 12, -7)
  titleText:SetTextColor(Style.subtle[1], Style.subtle[2], Style.subtle[3])
  titleText:SetText(title:upper())

  local offset = 24
  card.allFrames = {}
  for _, option in ipairs(options) do
    local details = ROW_TEMPLATES[option.type]
    if details and IsShownOption(option) then
      local frame = CreateFrame("Frame", nil, card, details[1])
      frame:SetPoint("TOPLEFT", 0, -offset)
      frame:SetPoint("TOPRIGHT", 0, -offset)
      frame:Init(option)
      table.insert(card.allFrames, frame)
      offset = offset + details[2]
    end
  end
  card:SetHeight(offset + 6)
  return card
end

local function PlaceFull(card, parent, top)
  card:SetPoint("TOPLEFT", parent, "TOPLEFT", 12, -top)
  card:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -12, -top)
end

local function PlaceLeft(card, parent, top)
  card:SetPoint("TOPLEFT", parent, "TOPLEFT", 12, -top)
  card:SetPoint("TOPRIGHT", parent, "TOP", -GAP / 2, -top)
end

local function PlaceRight(card, parent, top)
  card:SetPoint("TOPLEFT", parent, "TOP", GAP / 2, -top)
  card:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -12, -top)
end

-- Shows the saved value of every option row in the given cards
local function RefreshCards(...)
  for i = 1, select("#", ...) do
    local card = select(i, ...)
    for _, frame in ipairs(card.allFrames) do
      if frame.root then
        frame:SetValue(Baganator.Config.Get(frame.root)[frame.option])
      else
        frame:SetValue((frame.config or Baganator.Config).Get(frame.option))
      end
    end
  end
end

local function GetTab(parent, text)
  local tab = CreateFrame("Button", nil, parent)
  tab.Label = tab:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
  tab.Label:SetPoint("LEFT")
  tab.Label:SetText(text)
  tab:SetSize(tab.Label:GetStringWidth(), 24)
  tab.Underline = CD.ColorTexture(tab, "ARTWORK", Style.accent)
  tab.Underline:SetHeight(2)
  tab.Underline:SetPoint("BOTTOMLEFT")
  tab.Underline:SetPoint("BOTTOMRIGHT")
  tab.Underline:Hide()

  table.insert(parent.Tabs, tab)

  if #parent.Tabs > 1 then
    tab:SetPoint("LEFT", parent.Tabs[#parent.Tabs - 1], "RIGHT", 22, 0)
  else
    tab:SetPoint("TOPLEFT", 18, -38)
  end

  local tabIndex = #parent.Tabs
  tab:SetScript("OnClick", function()
    parent:SetIndex(tabIndex)
  end)

  return tab
end

local function GetWrapperFrame(parent)
  local frame = CreateFrame("Frame", nil, parent)
  frame:SetPoint("TOPLEFT", 0, -74)
  frame:SetPoint("BOTTOMRIGHT")
  frame:Hide()

  table.insert(parent.Views, frame)

  return frame
end

-- Flat outline button in the accent colour
local function CreateFlatButton(parent, text)
  local button = CreateFrame("Button", nil, parent)
  button.Text = button:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
  button.Text:SetPoint("CENTER")
  button.Text:SetText(text)
  button.Text:SetTextColor(Style.accent[1], Style.accent[2], Style.accent[3])
  button:SetSize(button.Text:GetStringWidth() + 24, 26)

  local edges = {
    {"TOPLEFT", "TOPRIGHT", nil, 1},
    {"BOTTOMLEFT", "BOTTOMRIGHT", nil, 1},
    {"TOPLEFT", "BOTTOMLEFT", 1, nil},
    {"TOPRIGHT", "BOTTOMRIGHT", 1, nil},
  }
  for _, edge in ipairs(edges) do
    local line = CD.ColorTexture(button, "BORDER", Style.accent)
    line:SetPoint(edge[1])
    line:SetPoint(edge[2])
    if edge[3] then line:SetWidth(edge[3]) end
    if edge[4] then line:SetHeight(edge[4]) end
  end

  local hover = CD.ColorTexture(button, "BACKGROUND", Style.accent, 0.12)
  hover:SetAllPoints()
  hover:Hide()
  button:SetScript("OnEnter", function() hover:Show() end)
  button:SetScript("OnLeave", function() hover:Hide() end)

  return button
end

BaganatorCustomiseDialogMixin = {}

function BaganatorCustomiseDialogMixin:OnLoad()
  local background = CD.ColorTexture(self, "BACKGROUND", Style.background)
  background:SetAllPoints()

  local title = self:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
  title:SetPoint("TOPLEFT", 18, -12)
  title:SetText(BAGANATOR_L_BAGANATOR)
  title:SetTextColor(Style.accent[1], Style.accent[2], Style.accent[3])

  local version = self:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
  version:SetPoint("TOPRIGHT", -18, -17)
  version:SetText("v" .. (C_AddOns.GetAddOnMetadata(addonName, "Version") or ""))

  local divider = CD.ColorTexture(self, "BORDER", Style.line)
  divider:SetPoint("TOPLEFT", 0, -63)
  divider:SetPoint("TOPRIGHT", 0, -63)
  divider:SetHeight(1)

  self.Tabs = {}
  self.Views = {}

  self:SetupWindow()
  self:SetupIcon()
  self:SetupOpenClose()
  self:SetupSorting()
  self:SetupButtonsOptions()
  self:SetupTooltips()
end

function BaganatorCustomiseDialogMixin:SetIndex(index)
  for _, v in ipairs(self.Views) do
    v:Hide()
  end
  self.Views[index]:Show()

  for i, tab in ipairs(self.Tabs) do
    tab.Underline:SetShown(i == index)
    local color = i == index and Style.text or Style.subtle
    tab.Label:SetTextColor(color[1], color[2], color[3])
  end
  self.lastIndex = index
end

function BaganatorCustomiseDialogMixin:SetupWindow()
  GetTab(self, BAGANATOR_L_WINDOWS)

  local frame = GetWrapperFrame(self)

  local junkDropDown
  do
    local junkPlugins = {
      {label = BAGANATOR_L_POOR_QUALITY, id = "poor_quality"},
    }
    for id, pluginDetails in pairs(addonTable.JunkPlugins) do
      table.insert(junkPlugins, {
        label = pluginDetails.label,
        id = id,
      })
    end
    table.sort(junkPlugins, function(a, b)
      return a.label < b.label
    end)
    junkDropDown = {
      type = "dropdown",
      option = "junk_plugin",
      entries = {},
      values = {},
    }
    for _, pluginInfo in ipairs(junkPlugins) do
      table.insert(junkDropDown.entries, pluginInfo.label)
      table.insert(junkDropDown.values, pluginInfo.id)
    end
    if addonTable.JunkPlugins[Baganator.Config.Get("junk_plugin")] == nil then
      Baganator.Config.ResetOne("junk_plugin")
    end
  end

  local general = GenerateCard(frame, CARD_TITLES.GENERAL, OfType(WINDOW_OPTIONS, "checkbox"))
  PlaceFull(general, frame, 0)
  local top = general:GetHeight() + GAP

  local size = GenerateCard(frame, CARD_TITLES.SIZE, OfType(WINDOW_OPTIONS, "slider"))
  PlaceLeft(size, frame, top)

  local junk = GenerateCard(frame, BAGANATOR_L_JUNK_DETECTION, {junkDropDown})
  PlaceRight(junk, frame, top)

  local resetPositions = CreateFlatButton(frame, BAGANATOR_L_RESET_POSITIONS)
  resetPositions:SetPoint("TOPLEFT", junk, "BOTTOMLEFT", 12, -GAP)
  resetPositions:SetScript("OnClick", function()
    Baganator.CallbackRegistry:TriggerEvent("ResetFramePositions")
  end)

  frame:SetScript("OnShow", function()
    RefreshCards(general, size, junk)
  end)
end

function BaganatorCustomiseDialogMixin:SetupIcon()
  GetTab(self, BAGANATOR_L_ICONS)

  local frame = GetWrapperFrame(self)

  local display = GenerateCard(frame, CARD_TITLES.DISPLAY, OfType(ICON_OPTIONS, "checkbox"))
  PlaceFull(display, frame, 0)
  local top = display:GetHeight() + GAP

  local iconSize = GenerateCard(frame, CARD_TITLES.ICON_SIZE, WithOption(ICON_OPTIONS, "bag_icon_size"))
  PlaceLeft(iconSize, frame, top)
  local iconText = GenerateCard(frame, CARD_TITLES.ICON_TEXT, WithOption(ICON_OPTIONS, "icon_text_font_size"))
  PlaceRight(iconText, frame, top)
  top = top + math.max(iconSize:GetHeight(), iconText:GetHeight()) + GAP

  local corners = GenerateCard(frame, BAGANATOR_L_ICON_CORNER_PRIORITIES, {})
  PlaceFull(corners, frame, top)
  local cornersEditor = Baganator.CustomiseDialog.GetCornersEditor(corners)
  cornersEditor:ClearAllPoints()
  cornersEditor:SetPoint("TOP", corners, "TOP", 0, -24)
  corners:SetHeight(24 + cornersEditor:GetHeight() + 10)

  local itemButton
  if Baganator.Constants.IsRetail then
    itemButton = CreateFrame("ItemButton", nil, corners)
  else
    itemButton = CreateFrame("Button", nil, corners, "ItemButtonTemplate")
  end
  itemButton:SetPoint("CENTER", cornersEditor, 0, -15)

  frame:SetScript("OnShow", function()
    RefreshCards(display, iconSize, iconText)
  end)
end

function BaganatorCustomiseDialogMixin:SetupOpenClose()
  GetTab(self, BAGANATOR_L_AUTO_OPEN_CLOSE)

  local frame = GetWrapperFrame(self)

  local shown = OfType(OPEN_CLOSE_OPTIONS, "checkbox")
  local leftCount = math.ceil(#shown / 2)
  local left, right = {}, {}
  for index, option in ipairs(shown) do
    table.insert(index <= leftCount and left or right, option)
  end

  local leftCard = GenerateCard(frame, CARD_TITLES.OPEN_BAGS_WITH, left)
  PlaceLeft(leftCard, frame, 0)
  local rightCard = GenerateCard(frame, "", right)
  PlaceRight(rightCard, frame, 0)

  frame:SetScript("OnShow", function()
    RefreshCards(leftCard, rightCard)
  end)
end

function BaganatorCustomiseDialogMixin:SetupSorting()
  GetTab(self, BAGANATOR_L_SORTING)

  local frame = GetWrapperFrame(self)

  local typeDropDown
  do
    local allModes = {
      {"type", BAGANATOR_L_ITEM_TYPE_ENHANCED},
      {"quality", BAGANATOR_L_ITEM_QUALITY_ENHANCED},
      {"type-legacy", BAGANATOR_L_ITEM_TYPE_BASIC},
      {"quality-legacy", BAGANATOR_L_ITEM_QUALITY_BASIC},
      {"combine_stacks_only", BAGANATOR_L_COMBINE_STACKS_ONLY},
      {"expansion", BAGANATOR_L_EXPANSION},
    }

    for id, details in pairs(addonTable.ExternalContainerSorts) do
      table.insert(allModes, {id, details.label})
    end

    table.sort(allModes, function(a, b) return a[2] < b[2] end)

    typeDropDown = {
      type = "dropdown",
      option = "sort_method",
      entries = {},
      values = {},
    }

    for _, details in ipairs(allModes) do
      if Baganator.Sorting.IsModeAvailable(details[1]) then
        table.insert(typeDropDown.values, details[1])
        table.insert(typeDropDown.entries, details[2])
      end
    end

    if not Baganator.Sorting.IsModeAvailable(Baganator.Config.Get("sort_method")) then
      Baganator.Config.ResetOne("sort_method")
    end
  end

  local guildDropDown
  if next(addonTable.ExternalGuildBankSorts) ~= nil then
    local allModes = {}

    Baganator.Utilities.AutoSetGuildSortMethod()

    for id, details in pairs(addonTable.ExternalGuildBankSorts) do
      table.insert(allModes, {id, details.label})
    end

    table.sort(allModes, function(a, b) return a[2] < b[2] end)

    guildDropDown = {
      type = "dropdown",
      option = "guild_bank_sort_method",
      entries = {NONE},
      values = {"none"},
    }

    for _, details in ipairs(allModes) do
      table.insert(guildDropDown.values, details[1])
      table.insert(guildDropDown.entries, details[2])
    end
  end

  local behaviour = GenerateCard(frame, CARD_TITLES.BEHAVIOUR, OfType(SORTING_OPTIONS, "checkbox"))
  PlaceFull(behaviour, frame, 0)
  local top = behaviour:GetHeight() + GAP

  local ignore = GenerateCard(frame, CARD_TITLES.IGNORE_SLOTS, OfType(SORTING_OPTIONS, "slider"))
  PlaceFull(ignore, frame, top)
  top = top + ignore:GetHeight() + GAP

  local method = GenerateCard(frame, BAGANATOR_L_SORT_METHOD, {typeDropDown})
  PlaceLeft(method, frame, top)

  local cards = {behaviour, ignore, method}
  if guildDropDown then
    local guildMethod = GenerateCard(frame, BAGANATOR_L_GUILD_BANK_SORT_METHOD, {guildDropDown})
    PlaceRight(guildMethod, frame, top)
    table.insert(cards, guildMethod)
  end

  frame:SetScript("OnShow", function()
    RefreshCards(unpack(cards))
  end)
end

function BaganatorCustomiseDialogMixin:SetupButtonsOptions()
  GetTab(self, BAGANATOR_L_BUTTONS)

  local frame = GetWrapperFrame(self)

  local buttons = GenerateCard(frame, BAGANATOR_L_BUTTONS, OfType(BUTTONS_OPTIONS, "checkbox"))
  PlaceFull(buttons, frame, 0)

  frame:SetScript("OnShow", function()
    RefreshCards(buttons)
  end)
end

-- 1.14.2 port, round 7: Syndicator's tooltip options (Syndicator\Options\
-- Initialize.lua) as a real tab; they read and write Syndicator's settings.
function BaganatorCustomiseDialogMixin:SetupTooltips()
  GetTab(self, BAGANATOR_L_TOOLTIPS)

  local frame = GetWrapperFrame(self)

  local options = Syndicator.Options.TooltipOptions
  for _, option in ipairs(options) do
    option.config = Syndicator.Config
  end

  local settings = GenerateCard(frame, SYNDICATOR_L_TOOLTIP_SETTINGS .. " (" .. SYNDICATOR_L_SYNDICATOR .. ")", OfType(options, "checkbox"))
  PlaceFull(settings, frame, 0)
  local top = settings:GetHeight() + GAP

  local limit = GenerateCard(frame, CARD_TITLES.LIMIT, OfType(options, "slider"))
  PlaceLeft(limit, frame, top)

  frame:SetScript("OnShow", function()
    RefreshCards(settings, limit)
  end)
end

function BaganatorCustomiseDialogMixin:OnShow()
  self:SetIndex(self.lastIndex or 1)
end

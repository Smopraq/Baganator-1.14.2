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
    text = BAGANATOR_L_HIDE_KEY_BAG,
    option = "keyring",
    root = "hide_special_container",
    event = "SpecialBagToggled",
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
    text = BAGANATOR_L_SEARCH_BOX,
    option = "show_search_box",
  },
}

local ICON_OPTIONS = {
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
    text = BAGANATOR_L_MARK_UNUSABLE_ITEMS_IN_RED,
    option = "icon_mark_unusable",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_FADE_ITEMS_NOT_MATCHING_SITUATION,
    option = "icon_context_fading",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_ITEMS_FLASH_ON_ALT_CLICK,
    option = "icon_flash_similar_alt",
  },
  {
    type = "checkbox",
    text = BAGANATOR_L_NEW_ITEMS_FLASHING_ANIMATION,
    option = "new_items_flashing",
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
  SIZE = "Size",
  DISPLAY = "Display",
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

-- The options with the given names, in the order of the names
local function WithOptions(options, ...)
  local result = {}
  for i = 1, select("#", ...) do
    for _, option in ipairs(options) do
      if option.option == select(i, ...) and IsShownOption(option) then
        table.insert(result, option)
      end
    end
  end
  return result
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

-- A card with a picture of every skin, a click on a picture selects the skin
local PREVIEW_WIDTH, PREVIEW_HEIGHT = 108, 84
local PREVIEW_COLUMNS, PREVIEW_GAP, PREVIEW_ROW_HEIGHT = 5, 8, 110
local function GenerateSkinPicker(parent, title)
  local card = GenerateCard(parent, title, {})
  card.Buttons = {}

  for index, skin in ipairs(Baganator.Skins.Available) do
    local column = (index - 1) % PREVIEW_COLUMNS
    local row = math.floor((index - 1) / PREVIEW_COLUMNS)

    local button = CreateFrame("Button", nil, card)
    button.skin = skin.key
    button:SetSize(PREVIEW_WIDTH, PREVIEW_ROW_HEIGHT - PREVIEW_GAP)
    button:SetPoint("TOPLEFT", 12 + column * (PREVIEW_WIDTH + PREVIEW_GAP), -26 - row * PREVIEW_ROW_HEIGHT)

    button.Border = CD.ColorTexture(button, "BACKGROUND", Style.accent)
    button.Border:SetPoint("TOPLEFT", -2, 2)
    button.Border:SetSize(PREVIEW_WIDTH + 4, PREVIEW_HEIGHT + 4)

    local function AddPicture(file, layer)
      local picture = button:CreateTexture(nil, layer)
      picture:SetTexture(file)
      picture:SetTexCoord(0, 226 / 256, 0, 176 / 256)
      picture:SetPoint("TOPLEFT")
      picture:SetSize(PREVIEW_WIDTH, PREVIEW_HEIGHT)
      return picture
    end
    button.Picture = AddPicture(skin.preview, "BORDER")
    if skin.previewClass then
      local classPicture = AddPicture(skin.previewClass, "ARTWORK")
      classPicture:SetBlendMode("ADD")
      classPicture:SetVertexColor(skin.classColor[1], skin.classColor[2], skin.classColor[3])
    end

    button.Label = button:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    button.Label:SetPoint("BOTTOM", 0, 1)
    button.Label:SetText(skin.label)

    function button:Update()
      local isSelected = Baganator.Config.Get(Baganator.Config.Options.CURRENT_SKIN) == self.skin
      self.Border:SetShown(isSelected or self.isHovered)
      self.Border:SetAlpha(isSelected and 1 or 0.45)
      local color = isSelected and Style.accent or self.isHovered and Style.text or Style.subtle
      self.Label:SetTextColor(color[1], color[2], color[3])
    end
    button:SetScript("OnEnter", function(self)
      self.isHovered = true
      self:Update()
    end)
    button:SetScript("OnLeave", function(self)
      self.isHovered = false
      self:Update()
    end)
    button:SetScript("OnClick", function(self)
      Baganator.Config.Set(Baganator.Config.Options.CURRENT_SKIN, self.skin)
    end)

    table.insert(card.Buttons, button)
  end

  card:SetHeight(26 + math.ceil(#card.Buttons / PREVIEW_COLUMNS) * PREVIEW_ROW_HEIGHT)

  function card:Update()
    for _, button in ipairs(self.Buttons) do
      button:Update()
    end
  end

  return card
end

-- Pages with a list of their names on the left. Returns a function that adds a page
-- and returns its frame.
local NAVIGATION_WIDTH = 112
local function CreateNavigation(parent)
  local pages, buttons = {}, {}

  local function Select(index)
    for i, page in ipairs(pages) do
      page:SetShown(i == index)
      buttons[i].Selected:SetShown(i == index)
      buttons[i].Bar:SetShown(i == index)
      local color = i == index and Style.text or Style.subtle
      buttons[i].Label:SetTextColor(color[1], color[2], color[3])
    end
    parent.lastPage = index
  end
  parent.SelectPage = Select
  parent.Pages, parent.PageButtons = pages, buttons

  return function(text)
    local index = #pages + 1

    local button = CreateFrame("Button", nil, parent)
    button:SetPoint("TOPLEFT", 12, -(index - 1) * 28)
    button:SetSize(NAVIGATION_WIDTH - 12, 26)
    button.Selected = CD.ColorTexture(button, "BACKGROUND", Style.card)
    button.Selected:SetAllPoints()
    button.Bar = CD.ColorTexture(button, "BORDER", Style.accent)
    button.Bar:SetPoint("TOPLEFT")
    button.Bar:SetPoint("BOTTOMLEFT")
    button.Bar:SetWidth(2)
    button.Label = button:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    button.Label:SetPoint("LEFT", 12, 0)
    button.Label:SetPoint("RIGHT", -4, 0)
    button.Label:SetJustifyH("LEFT")
    button.Label:SetText(text)
    local hover = CD.ColorTexture(button, "BACKGROUND", Style.accent, 0.08)
    hover:SetAllPoints()
    hover:Hide()
    button:SetScript("OnEnter", function() hover:Show() end)
    button:SetScript("OnLeave", function() hover:Hide() end)
    button:SetScript("OnClick", function() Select(index) end)

    local page = CreateFrame("Frame", nil, parent)
    page:SetPoint("TOPLEFT", NAVIGATION_WIDTH, 0)
    page:SetPoint("BOTTOMRIGHT")
    page:Hide()

    table.insert(buttons, button)
    table.insert(pages, page)
    return page
  end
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

CD.CreateFlatButton = CreateFlatButton
-- Used for the Categories tab (Categories\Page.lua)
CD.Layout = {
  GAP = GAP,
  GenerateCard = GenerateCard,
  PlaceFull = PlaceFull,
  PlaceLeft = PlaceLeft,
  PlaceRight = PlaceRight,
  RefreshCards = RefreshCards,
  GetTab = GetTab,
  GetWrapperFrame = GetWrapperFrame,
}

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

  self:SetupLook()
  self:SetupCategoriesOptions()
  self:SetupBags()
  self:SetupAdvanced()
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

-- Skin, layout, item borders and sizes, with the options of the selected skin
function BaganatorCustomiseDialogMixin:SetupLook()
  GetTab(self, BAGANATOR_L_LOOK)

  local frame = GetWrapperFrame(self)

  local theme = GenerateSkinPicker(frame, BAGANATOR_L_THEME)
  PlaceFull(theme, frame, 0)
  local top = theme:GetHeight() + GAP

  -- The right side is wider, for the texts of the skin options
  local LEFT_WIDTH = 244
  local function PlaceNarrow(card)
    card:SetPoint("TOPLEFT", 12, -top)
    card:SetWidth(LEFT_WIDTH)
  end
  local function PlaceWide(card)
    card:SetPoint("TOPLEFT", 12 + LEFT_WIDTH + GAP, -top)
    card:SetPoint("TOPRIGHT", -12, -top)
  end

  local layout = GenerateCard(frame, BAGANATOR_L_LAYOUT, {{
    type = "dropdown",
    option = Baganator.Config.Options.LAYOUT,
    entries = {BAGANATOR_L_NORMAL, BAGANATOR_L_COMPACT, BAGANATOR_L_GRID},
    values = {"normal", "compact", "grid"},
  }})
  PlaceNarrow(layout)

  local borders = GenerateCard(frame, BAGANATOR_L_ITEM_BORDERS, {{
    type = "dropdown",
    option = Baganator.Config.Options.ITEM_BORDERS,
    entries = {BAGANATOR_L_THIN, BAGANATOR_L_SOFT, BAGANATOR_L_STRONG},
    values = {"thin", "soft", "strong"},
  }})
  PlaceWide(borders)
  top = top + layout:GetHeight() + GAP

  local size = GenerateCard(frame, CARD_TITLES.SIZE, {
    WithOptions(WINDOW_OPTIONS, "bag_view_width")[1],
    WithOptions(WINDOW_OPTIONS, "bank_view_width")[1],
    WithOptions(ICON_OPTIONS, "bag_icon_size")[1],
  })
  PlaceNarrow(size)

  local skinCards = {}
  for _, skin in ipairs(Baganator.Skins.Available) do
    skinCards[skin.key] = GenerateCard(frame, skin.label, skin.options)
    PlaceWide(skinCards[skin.key])
    -- Ends where the card next to it ends
    skinCards[skin.key]:SetHeight(size:GetHeight())
  end

  local function Refresh()
    local current = Baganator.Config.Get(Baganator.Config.Options.CURRENT_SKIN)
    for key, card in pairs(skinCards) do
      card:SetShown(key == current)
    end
    theme:Update()
    RefreshCards(layout, borders, size, skinCards[current])
  end

  frame:SetScript("OnShow", Refresh)
  Baganator.CallbackRegistry:RegisterCallback("SettingChanged", function(_, settingName)
    if settingName == Baganator.Config.Options.CURRENT_SKIN and frame:IsVisible() then
      Refresh()
    end
  end)
end

-- What the bags do: when they open, how they are sorted, junk and moving windows
function BaganatorCustomiseDialogMixin:SetupBags()
  GetTab(self, BAGANATOR_L_BAGS)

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

  local openWith = GenerateCard(frame, CARD_TITLES.OPEN_BAGS_WITH, OfType(OPEN_CLOSE_OPTIONS, "checkbox"))
  PlaceLeft(openWith, frame, 0)

  local sorting = GenerateCard(frame, BAGANATOR_L_SORT_METHOD, {
    typeDropDown,
    WithOptions(SORTING_OPTIONS, "auto_sort_on_open")[1],
  })
  PlaceRight(sorting, frame, 0)
  local top = sorting:GetHeight() + GAP

  local junk = GenerateCard(frame, BAGANATOR_L_JUNK_DETECTION, {junkDropDown})
  PlaceRight(junk, frame, top)
  top = top + junk:GetHeight() + GAP

  local windows = GenerateCard(frame, BAGANATOR_L_WINDOWS, WithOptions(WINDOW_OPTIONS, "lock_frames", "keyring"))
  PlaceRight(windows, frame, top)

  local resetPositions = CreateFlatButton(windows, BAGANATOR_L_RESET_POSITIONS)
  resetPositions:SetPoint("TOPLEFT", 12, -windows:GetHeight())
  resetPositions:SetScript("OnClick", function()
    Baganator.CallbackRegistry:TriggerEvent("ResetFramePositions")
  end)
  windows:SetHeight(windows:GetHeight() + resetPositions:GetHeight() + 12)
  top = top + windows:GetHeight() + GAP

  local icons = GenerateCard(frame, BAGANATOR_L_ICONS, {{
    type = "checkbox",
    text = BAGANATOR_L_SHOW_ITEM_LEVEL,
    option = Baganator.Config.Options.SHOW_ITEM_LEVEL,
  }})
  PlaceRight(icons, frame, top)

  frame:SetScript("OnShow", function()
    RefreshCards(openWith, sorting, junk, windows, icons)
  end)
end

-- Everything that is rarely changed, on pages with their names on the left
function BaganatorCustomiseDialogMixin:SetupAdvanced()
  GetTab(self, BAGANATOR_L_ADVANCED)

  local frame = GetWrapperFrame(self)
  local AddPage = CreateNavigation(frame)

  self:SetupAdvancedIcons(AddPage(BAGANATOR_L_ICONS))
  self:SetupAdvancedWindows(AddPage(BAGANATOR_L_WINDOWS))
  self:SetupAdvancedButtons(AddPage(BAGANATOR_L_BUTTONS))
  self:SetupAdvancedSorting(AddPage(BAGANATOR_L_SORTING))
  self:SetupTooltips(AddPage(BAGANATOR_L_TOOLTIPS))

  frame:SetScript("OnShow", function()
    frame.SelectPage(frame.lastPage or 1)
  end)
end

function BaganatorCustomiseDialogMixin:SetupAdvancedIcons(frame)
  local options = OfType(ICON_OPTIONS, "checkbox")
  table.insert(options, WithOptions(ICON_OPTIONS, "icon_text_font_size")[1])
  local display = GenerateCard(frame, CARD_TITLES.DISPLAY, options)
  PlaceFull(display, frame, 0)

  local corners = GenerateCard(frame, BAGANATOR_L_ICON_CORNER_PRIORITIES, {})
  PlaceFull(corners, frame, display:GetHeight() + GAP)
  local cornersEditor = Baganator.CustomiseDialog.GetCornersEditor(corners)
  cornersEditor:SetSize(463, 204)
  cornersEditor:ClearAllPoints()
  cornersEditor:SetPoint("TOPLEFT", corners, "TOPLEFT", 12, -24)
  corners:SetHeight(24 + cornersEditor:GetHeight() + 10)

  local itemButton
  if Baganator.Constants.IsRetail then
    itemButton = CreateFrame("ItemButton", nil, corners)
  else
    itemButton = CreateFrame("Button", nil, corners, "ItemButtonTemplate")
  end
  itemButton:SetPoint("CENTER", cornersEditor, 0, -15)

  frame:SetScript("OnShow", function()
    RefreshCards(display)
  end)
end

function BaganatorCustomiseDialogMixin:SetupAdvancedWindows(frame)
  local windows = GenerateCard(frame, BAGANATOR_L_WINDOWS, WithOptions(WINDOW_OPTIONS,
    "enable_backpack_view", "enable_bank_view", "enable_guild_view", "show_search_box",
    "bag_empty_space_at_top", "show_character_race_icons"))
  PlaceFull(windows, frame, 0)

  local size = GenerateCard(frame, CARD_TITLES.SIZE, WithOptions(WINDOW_OPTIONS, "guild_view_width"))
  PlaceFull(size, frame, windows:GetHeight() + GAP)

  frame:SetScript("OnShow", function()
    RefreshCards(windows, size)
  end)
end

function BaganatorCustomiseDialogMixin:SetupAdvancedButtons(frame)
  local buttons = GenerateCard(frame, BAGANATOR_L_BUTTONS, OfType(BUTTONS_OPTIONS, "checkbox"))
  PlaceFull(buttons, frame, 0)

  frame:SetScript("OnShow", function()
    RefreshCards(buttons)
  end)
end

function BaganatorCustomiseDialogMixin:SetupAdvancedSorting(frame)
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

  local behaviour = GenerateCard(frame, CARD_TITLES.BEHAVIOUR, WithOptions(SORTING_OPTIONS,
    "sort_start_at_bottom", "reverse_groups_sort_order"))
  PlaceFull(behaviour, frame, 0)
  local top = behaviour:GetHeight() + GAP

  local ignore = GenerateCard(frame, CARD_TITLES.IGNORE_SLOTS, WithOptions(SORTING_OPTIONS,
    "sort_ignore_slots_count_2", "sort_ignore_bank_slots_count", "sort_ignore_slots_at_end"))
  PlaceFull(ignore, frame, top)
  top = top + ignore:GetHeight() + GAP

  local cards = {behaviour, ignore}
  if guildDropDown then
    local guildMethod = GenerateCard(frame, BAGANATOR_L_GUILD_BANK_SORT_METHOD, {guildDropDown})
    PlaceFull(guildMethod, frame, top)
    table.insert(cards, guildMethod)
  end

  frame:SetScript("OnShow", function()
    RefreshCards(unpack(cards))
  end)
end

-- 1.14.2 port, round 7: Syndicator's tooltip options (Syndicator\Options\
-- Initialize.lua); they read and write Syndicator's settings.
function BaganatorCustomiseDialogMixin:SetupTooltips(frame)
  local options = Syndicator.Options.TooltipOptions
  for _, option in ipairs(options) do
    option.config = Syndicator.Config
  end

  local settings = GenerateCard(frame, SYNDICATOR_L_TOOLTIP_SETTINGS .. " (" .. SYNDICATOR_L_SYNDICATOR .. ")", OfType(options, "checkbox"))
  PlaceFull(settings, frame, 0)
  local top = settings:GetHeight() + GAP

  local limit = GenerateCard(frame, CARD_TITLES.LIMIT, OfType(options, "slider"))
  PlaceFull(limit, frame, top)

  frame:SetScript("OnShow", function()
    RefreshCards(settings, limit)
  end)
end

function BaganatorCustomiseDialogMixin:OnShow()
  self:SpaceTabs()
  self:SetIndex(self.lastIndex or 1)
end

-- The tabs stand 22 apart, or closer when they would not fit next to each other
function BaganatorCustomiseDialogMixin:SpaceTabs()
  local room = self:GetWidth() - 36
  for _, tab in ipairs(self.Tabs) do
    room = room - tab:GetWidth()
  end
  local spacing = math.max(8, math.min(22, room / (#self.Tabs - 1)))
  for index = 2, #self.Tabs do
    self.Tabs[index]:SetPoint("LEFT", self.Tabs[index - 1], "RIGHT", spacing, 0)
  end
end

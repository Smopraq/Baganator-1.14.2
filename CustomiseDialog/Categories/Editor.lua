-- 1.14.2 port: edits the category, section or divider selected in the list.
-- Same settings as upstream's editors, built on this port's own controls.
-- Every change is saved right away.
local C_Item = BaganatorCompat.API.C_Item -- see Compatibility\Era1142.lua
local CD = Baganator.CustomiseDialog
local Style = CD.Style
local Layout = CD.Layout
local Options = Baganator.Config.Options
local Constants = Baganator.CategoryViews.Constants

local ITEMS_PER_ROW = 7
local ITEM_SIZE = 31

-- Change one entry of a setting that is a table. modify gets the entry, {} when
-- there is none yet, and can return a replacement.
local function ChangeEntry(option, key, modify)
  local settings = CopyTable(Baganator.Config.Get(option))
  local entry = settings[key] or {}
  settings[key] = modify(entry) or entry
  Baganator.Config.Set(option, settings)
end

local function GetMods(source)
  return Baganator.Config.Get(Options.CATEGORY_MODIFICATIONS)[source] or {}
end

local function SetHidden(source, state)
  local hidden = CopyTable(Baganator.Config.Get(Options.CATEGORY_HIDDEN))
  hidden[source] = state or nil
  Baganator.Config.Set(Options.CATEGORY_HIDDEN, hidden)
end

-- Rows of the option cards use these in place of the settings
local getters = {
  group = function(source) return GetMods(source).group or "" end,
  priority = function(source) return GetMods(source).priority or -1 end,
  hidden = function(source) return Baganator.Config.Get(Options.CATEGORY_HIDDEN)[source] == true end,
  prefix = function(source) return GetMods(source).showGroupPrefix ~= false end,
  backpack = function(source) return not (GetMods(source).hideIn or {}).backpack end,
  character_bank = function(source) return not (GetMods(source).hideIn or {}).character_bank end,
}
local function SetShownIn(location)
  return function(source, state)
    ChangeEntry(Options.CATEGORY_MODIFICATIONS, source, function(mods)
      mods.hideIn = mods.hideIn or {}
      mods.hideIn[location] = not state or nil
    end)
  end
end
local setters = {
  group = function(source, value)
    ChangeEntry(Options.CATEGORY_MODIFICATIONS, source, function(mods)
      mods.group = value ~= "" and value or nil
    end)
  end,
  priority = function(source, value)
    ChangeEntry(Options.CATEGORY_MODIFICATIONS, source, function(mods)
      mods.priority = value
    end)
  end,
  hidden = SetHidden,
  prefix = function(source, state)
    ChangeEntry(Options.CATEGORY_MODIFICATIONS, source, function(mods)
      mods.showGroupPrefix = state
    end)
  end,
  backpack = SetShownIn("backpack"),
  character_bank = SetShownIn("character_bank"),
}

-- Colour button. getColor returns "rrggbb" or nil, setColor gets the same.
local function CreateColorSwatch(parent, getColor, setColor)
  local swatch = CreateFrame("Button", nil, parent)
  swatch:SetSize(22, 22)
  swatch:RegisterForClicks("LeftButtonUp", "RightButtonUp")
  CD.ColorTexture(swatch, "BACKGROUND", Style.line):SetAllPoints()
  swatch.Color = CD.ColorTexture(swatch, "ARTWORK", Style.text)
  swatch.Color:SetPoint("TOPLEFT", 2, -2)
  swatch.Color:SetPoint("BOTTOMRIGHT", -2, 2)

  function swatch:Update()
    self.Color:SetColorTexture(CD.GetCategoryColor(getColor()))
  end

  local function Save(hex)
    setColor(hex ~= "ffffff" and hex or nil)
    swatch:Update()
  end

  -- Save once, when the colour window closes
  local monitor = CreateFrame("Frame")
  monitor:Hide()
  monitor:SetScript("OnUpdate", function()
    if not ColorPickerFrame:IsShown() then
      monitor:Hide()
      if monitor.pending then
        monitor.setColor(monitor.pending)
        monitor.pending = nil
      end
      swatch:Update()
    end
  end)

  swatch:SetScript("OnClick", function(_, button)
    if button == "RightButton" then
      Save(nil)
      return
    end
    local r, g, b = CD.GetCategoryColor(getColor())
    local save = swatch:GetSaver()
    monitor.pending = nil
    OpenColorPicker({
      r = r, g = g, b = b,
      swatchFunc = function()
        local newR, newG, newB = ColorPickerFrame:GetColorRGB()
        swatch.Color:SetColorTexture(newR, newG, newB)
        monitor.pending = ("%02x%02x%02x"):format(newR * 255 + 0.5, newG * 255 + 0.5, newB * 255 + 0.5)
      end,
      cancelFunc = function()
        monitor.pending = nil
        swatch:Update()
      end,
    })
    monitor.setColor = save
    monitor:Show()
  end)
  swatch:SetScript("OnEnter", function()
    GameTooltip:SetOwner(swatch, "ANCHOR_TOP")
    GameTooltip:SetText(BAGANATOR_L_CHANGE_COLOR)
    if getColor() then
      GameTooltip:AddLine(GREEN_FONT_COLOR:WrapTextInColorCode(BAGANATOR_L_RIGHT_CLICK_TO_RESET))
    end
    GameTooltip:Show()
  end)
  swatch:SetScript("OnLeave", function()
    GameTooltip:Hide()
  end)

  return swatch
end

local function IsAnyItem(text)
  return text:match("%d+") ~= nil
end

-- Put items in the category, taking them out of any other one
local function AddItems(source, refs)
  local mods = CopyTable(Baganator.Config.Get(Options.CATEGORY_MODIFICATIONS))
  for _, ref in ipairs(refs) do
    for _, details in pairs(mods) do
      if details.addedItems then
        details.addedItems[ref] = nil
        if next(details.addedItems) == nil then
          details.addedItems = nil
        end
      end
    end
  end
  mods[source] = mods[source] or {}
  mods[source].addedItems = mods[source].addedItems or {}
  for _, ref in ipairs(refs) do
    mods[source].addedItems[ref] = true
  end
  Baganator.Config.Set(Options.CATEGORY_MODIFICATIONS, mods)
end

local function CreateItemButton(row, index, editor)
  local button = CreateFrame("Button", nil, row)
  button:SetSize(ITEM_SIZE, ITEM_SIZE)
  button:SetPoint("LEFT", (index - 1) * (ITEM_SIZE + 3), 0)
  button:RegisterForClicks("RightButtonUp")
  button.Icon = button:CreateTexture(nil, "ARTWORK")
  button.Icon:SetAllPoints()
  button:SetScript("OnEnter", function()
    GameTooltip:SetOwner(button, "ANCHOR_RIGHT")
    if C_Item.IsItemDataCachedByID(button.itemID) then
      GameTooltip:SetHyperlink("item:" .. button.itemID)
    else
      C_Item.RequestLoadItemDataByID(button.itemID)
      GameTooltip:SetText(RED_FONT_COLOR:WrapTextInColorCode(BAGANATOR_L_ITEM_INFORMATION_MISSING .. " (" .. button.itemID .. ")"))
    end
    GameTooltip:AddLine(GREEN_FONT_COLOR:WrapTextInColorCode(BAGANATOR_L_RIGHT_CLICK_TO_REMOVE))
    GameTooltip:Show()
  end)
  button:SetScript("OnLeave", function()
    GameTooltip:Hide()
  end)
  button:SetScript("OnClick", function()
    GameTooltip:Hide()
    ChangeEntry(Options.CATEGORY_MODIFICATIONS, editor.source, function(mods)
      mods.addedItems[button.ref] = nil
      if next(mods.addedItems) == nil then
        mods.addedItems = nil
      end
    end)
  end)
  return button
end

local function CreateItemsCard(editor)
  local card = Layout.GenerateCard(editor, BAGANATOR_L_ITEMS, {})

  card.ScrollBox = CreateFrame("Frame", nil, card, "WowScrollBoxList")
  card.ScrollBox:SetPoint("TOPLEFT", 12, -24)
  card.ScrollBox:SetPoint("BOTTOMRIGHT", -20, 34)
  local view = CreateScrollBoxListLinearView()
  view:SetElementExtent(ITEM_SIZE + 3)
  view:SetElementInitializer("Button", "BaganatorEra1142ScrollListButtonTemplate", function(row, refs)
    row.items = row.items or {}
    for index = 1, ITEMS_PER_ROW do
      local button = row.items[index]
      if refs[index] and not button then
        button = CreateItemButton(row, index, editor)
        row.items[index] = button
      end
      if button then
        button:SetShown(refs[index] ~= nil)
      end
      if refs[index] then
        button.ref = refs[index]
        button.itemID = tonumber((refs[index]:match("%d+")))
        button.Icon:SetTexture(select(5, GetItemInfoInstant(button.itemID)) or "Interface\\Icons\\INV_Misc_QuestionMark")
      end
    end
  end)
  card.ScrollBar = CreateFrame("EventFrame", nil, card, "WowTrimScrollBar")
  card.ScrollBar:SetPoint("TOPRIGHT", -4, -22)
  card.ScrollBar:SetPoint("BOTTOMRIGHT", -4, 34)
  ScrollUtil.InitScrollBoxListWithScrollBar(card.ScrollBox, card.ScrollBar, view)
  ScrollUtil.AddManagedScrollBarVisibilityBehavior(card.ScrollBox, card.ScrollBar)

  function card:Update()
    local refs = {}
    for ref in pairs(GetMods(editor.source).addedItems or {}) do
      if ref:match("^i:%d+$") then
        table.insert(refs, ref)
      end
    end
    table.sort(refs)
    local rows = {}
    for index, ref in ipairs(refs) do
      local rowIndex = math.ceil(index / ITEMS_PER_ROW)
      rows[rowIndex] = rows[rowIndex] or {}
      table.insert(rows[rowIndex], ref)
    end
    self.ScrollBox:SetDataProvider(CreateDataProvider(rows), true)
  end

  -- Shown over the items while an item is on the cursor
  local dropArea = CreateFrame("Button", nil, card)
  dropArea:SetAllPoints(card.ScrollBox)
  dropArea:SetFrameLevel(card.ScrollBox:GetFrameLevel() + 20)
  CD.ColorTexture(dropArea, "BACKGROUND", Style.card):SetAllPoints()
  local plus = dropArea:CreateTexture(nil, "ARTWORK")
  plus:SetAtlas("Garr_Building-AddFollowerPlus")
  plus:SetSize(60, 60)
  plus:SetPoint("CENTER")
  local function DropItem()
    local cursorType, itemID, itemLink = GetCursorInfo()
    if cursorType ~= "item" then
      return
    end
    ClearCursor()
    AddItems(editor.source, {Baganator.CategoryViews.Utilities.GetAddedItemData(itemID, itemLink)})
  end
  dropArea:SetScript("OnReceiveDrag", DropItem)
  dropArea:SetScript("OnClick", DropItem)
  local function UpdateDropArea()
    dropArea:SetShown(GetCursorInfo() == "item")
  end
  card:SetScript("OnEvent", UpdateDropArea)
  card:SetScript("OnShow", function()
    card:RegisterEvent("CURSOR_UPDATE")
    UpdateDropArea()
  end)
  card:SetScript("OnHide", function()
    card:UnregisterEvent("CURSOR_UPDATE")
  end)
  UpdateDropArea()

  local addButton = CD.CreateFlatButton(card, BAGANATOR_L_ADD_IDS)
  addButton:SetHeight(22)
  addButton:SetPoint("BOTTOMRIGHT", -12, 6)
  local addBox = CD.CreateEditBox(card)
  addBox:SetPoint("BOTTOMLEFT", 12, 6)
  addBox:SetPoint("RIGHT", addButton, "LEFT", -6, 0)
  local function AddFromBox()
    local text = addBox:GetText()
    if not IsAnyItem(text) then
      return
    end
    local refs = {}
    for itemID in text:gmatch("%d+") do
      table.insert(refs, "i:" .. tonumber(itemID))
    end
    addBox:SetText("")
    AddItems(editor.source, refs)
  end
  addButton:SetScript("OnClick", AddFromBox)
  addBox:SetScript("OnEnterPressed", AddFromBox)
  addBox:SetScript("OnEnter", function()
    GameTooltip:SetOwner(addBox, "ANCHOR_TOP")
    GameTooltip:SetText(BAGANATOR_L_ADD_ITEM_IDS_MESSAGE)
    GameTooltip:Show()
  end)
  addBox:SetScript("OnLeave", function()
    GameTooltip:Hide()
  end)
  card.AddBox = addBox
  card.AddButton = addButton
  card.DropArea = dropArea

  return card
end

-- onClose: function(), the editor is done with the current entry
function CD.GetCategoryEditor(parent, onClose)
  local editor = CreateFrame("Frame", nil, parent)
  editor:Hide()

  local title = editor:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
  title:SetPoint("TOPLEFT", 0, -6)
  local back = CD.CreateFlatButton(editor, BACK)
  back:SetHeight(22)
  back:SetPoint("TOPRIGHT")
  back:SetScript("OnClick", onClose)
  title:SetPoint("RIGHT", back, "LEFT", -8, 0)
  title:SetJustifyH("LEFT")
  title:SetMaxLines(1)

  local function IsCustom()
    return Baganator.Config.Get(Options.CUSTOM_CATEGORIES)[editor.source] ~= nil
  end

  local function IsSection()
    return editor.source:match("^_") ~= nil
  end

  -- Name, colour and search
  local nameCard = Layout.GenerateCard(editor, NAME, {})
  nameCard:SetPoint("TOPLEFT", 0, -28)
  nameCard:SetPoint("TOPRIGHT", 0, -28)
  local nameBox = CD.CreateEditBox(nameCard)
  nameBox:SetMaxLetters(100)
  nameBox:SetPoint("TOPLEFT", 12, -22)

  local function GetColor()
    if IsSection() then
      return Baganator.Config.Get(Options.CATEGORY_SECTIONS)[editor.source:sub(2)].color
    end
    return GetMods(editor.source).color
  end
  local function GetSaver()
    local source = editor.source
    return function(hex)
      local isSection = source:match("^_") ~= nil
      local option = isSection and Options.CATEGORY_SECTIONS or Options.CATEGORY_MODIFICATIONS
      local key = isSection and source:sub(2) or source
      if isSection and not Baganator.Config.Get(option)[key] then -- Deleted while choosing
        return
      end
      ChangeEntry(option, key, function(entry)
        entry.color = hex ~= "ffffff" and hex or nil
      end)
    end
  end
  local swatch = CreateColorSwatch(nameCard, GetColor, function(hex) GetSaver()(hex) end)
  swatch.GetSaver = GetSaver
  swatch:SetPoint("TOPRIGHT", -12, -22)
  nameBox:SetPoint("RIGHT", swatch, "LEFT", -6, 0)

  local searchLabel = nameCard:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
  searchLabel:SetPoint("TOPLEFT", 12, -51)
  searchLabel:SetTextColor(Style.subtle[1], Style.subtle[2], Style.subtle[3])
  searchLabel:SetText(SEARCH:upper())
  local searchBox = CD.CreateEditBox(nameCard)
  searchBox:SetMaxLetters(800)
  searchBox:SetPoint("TOPLEFT", 12, -66)
  searchBox:SetPoint("TOPRIGHT", -12, -66)
  nameBox:SetScript("OnTabPressed", function()
    if searchBox:IsShown() and IsCustom() then
      searchBox:SetFocus()
    end
  end)

  -- Text boxes return every | as two, searches are saved that way as upstream does
  local function CleanupSearch(text)
    return (text:gsub("||", "|"):gsub("|", "||"))
  end

  local function SaveText()
    if not editor.source then
      return
    end
    local name = nameBox:GetText():gsub("_", " ")
    if name == "" then
      return
    end
    if IsSection() then
      local key = editor.source:sub(2)
      -- Built-in names are saved by key, so only save when the text was changed
      if Baganator.Config.Get(Options.CATEGORY_SECTIONS)[key] and name ~= CD.GetCategoryLabel(editor.source) then
        ChangeEntry(Options.CATEGORY_SECTIONS, key, function(section)
          section.name = name
        end)
      end
    elseif IsCustom() then
      local old = Baganator.Config.Get(Options.CUSTOM_CATEGORIES)[editor.source]
      local search = CleanupSearch(searchBox:GetText())
      if old.name ~= name or CleanupSearch(old.search) ~= search then
        ChangeEntry(Options.CUSTOM_CATEGORIES, editor.source, function()
          return {name = name, search = search}
        end)
      end
    end
  end
  nameBox:SetScript("OnEditFocusLost", SaveText)
  searchBox:SetScript("OnEditFocusLost", SaveText)

  -- Rows with the settings of a category
  local config = {
    Get = function(option) return getters[option](editor.source) end,
    Set = function(option, value) setters[option](editor.source, value) end,
  }
  local groupCard = Layout.GenerateCard(editor, BAGANATOR_L_GROUP_BY, {{
    type = "dropdown", option = "group", config = config,
    entries = {NONE, BAGANATOR_L_TYPE, BAGANATOR_L_SLOT, BAGANATOR_L_QUALITY},
    values = {"", "type", "slot", "quality"},
  }})
  local priorityCard = Layout.GenerateCard(editor, BAGANATOR_L_PRIORITY, {{
    type = "dropdown", option = "priority", config = config,
    entries = {BAGANATOR_L_LOW, BAGANATOR_L_NORMAL, BAGANATOR_L_HIGH, BAGANATOR_L_HIGHER, BAGANATOR_L_HIGHEST},
    values = {-1, 0, 1, 2, 3},
  }})
  UIDropDownMenu_SetWidth(groupCard.allFrames[1].DropDown, 96)
  UIDropDownMenu_SetWidth(priorityCard.allFrames[1].DropDown, 96)
  groupCard:SetPoint("TOPLEFT", nameCard, "BOTTOMLEFT", 0, -6)
  groupCard:SetPoint("RIGHT", nameCard, "CENTER", -3, 0)
  priorityCard:SetPoint("TOPRIGHT", nameCard, "BOTTOMRIGHT", 0, -6)
  priorityCard:SetPoint("LEFT", nameCard, "CENTER", 3, 0)

  local switches = Layout.GenerateCard(editor, DISPLAY, {
    {type = "checkbox", option = "hidden", text = BAGANATOR_L_HIDDEN, config = config},
    {type = "checkbox", option = "backpack", text = BAGANATOR_L_SHOW_IN .. ": " .. BAGANATOR_L_BACKPACK, config = config},
    {type = "checkbox", option = "character_bank", text = BAGANATOR_L_SHOW_IN .. ": " .. BAGANATOR_L_CHARACTER_BANK, config = config},
    {type = "checkbox", option = "prefix", text = BAGANATOR_L_SHOW_NAME_PREFIX, config = config},
  })
  switches:SetPoint("TOPLEFT", groupCard, "BOTTOMLEFT", 0, -6)
  switches:SetPoint("RIGHT", nameCard)
  local prefixRow = switches.allFrames[4]
  local switchesHeight = switches:GetHeight()

  local emptySwitches = Layout.GenerateCard(editor, DISPLAY, {
    {type = "checkbox", option = "hidden", text = BAGANATOR_L_HIDDEN, config = config},
    {type = "checkbox", option = Options.CATEGORY_GROUP_EMPTY_SLOTS, text = BAGANATOR_L_GROUP_EMPTY_SLOTS},
  })
  emptySwitches:SetPoint("TOPLEFT", 0, -28)
  emptySwitches:SetPoint("TOPRIGHT", 0, -28)

  local recentTimer = Layout.GenerateCard(editor, BAGANATOR_L_RECENT_TIMER, {
    {
      type = "dropdown", option = Options.RECENT_TIMEOUT,
      entries = {BAGANATOR_L_IMMEDIATE, "15s", "30s", "1m", "5m", "10m", "20m", "40m", "60m", BAGANATOR_L_FOREVER},
      values = {0, 15, 30, 60, 60 * 5, 60 * 10, 60 * 20, 60 * 40, 60 * 60, -1},
    },
    {type = "checkbox", option = Options.RECENT_INCLUDE_OWNED, text = BAGANATOR_L_RECENT_INCLUDE_OWNED},
  })
  recentTimer:SetPoint("TOPLEFT", 0, -28)
  recentTimer:SetPoint("TOPRIGHT", 0, -28)
  local recentMessage = recentTimer:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
  recentMessage:SetPoint("TOPLEFT", recentTimer, "BOTTOMLEFT", 0, -10)
  recentMessage:SetPoint("TOPRIGHT", recentTimer, "BOTTOMRIGHT", 0, -10)
  recentMessage:SetText(BAGANATOR_L_RECENT_HEADER_CLICK_MESSAGE)

  local items = CreateItemsCard(editor)
  items:SetPoint("TOPLEFT", switches, "BOTTOMLEFT", 0, -6)
  items:SetPoint("BOTTOMRIGHT", 0, 32)

  local exportButton = CD.CreateFlatButton(editor, BAGANATOR_L_EXPORT)
  exportButton:SetPoint("BOTTOMLEFT")
  exportButton:SetScript("OnClick", function()
    SaveText()
    CD.ShowCopyDialog(CD.SingleCategoryExport(editor.source))
  end)

  local deleteButton = CD.CreateFlatButton(editor, DELETE)
  deleteButton:SetPoint("BOTTOMRIGHT")
  deleteButton:SetScript("OnClick", function()
    local source = editor.source
    local order = CopyTable(Baganator.Config.Get(Options.CATEGORY_DISPLAY_ORDER))
    local changes = {[Options.CATEGORY_DISPLAY_ORDER] = order}
    local index = source == Constants.DividerName and editor.index or tIndexOf(order, source)

    if IsSection() then
      -- Keeps the categories that are in the section
      local level = 0
      for i = index + 1, #order do
        if order[i] == Constants.SectionEnd then
          if level == 0 then
            table.remove(order, i)
            break
          end
          level = level - 1
        elseif order[i]:match("^_") then
          level = level + 1
        end
      end
      local sections = CopyTable(Baganator.Config.Get(Options.CATEGORY_SECTIONS))
      sections[source:sub(2)] = nil
      changes[Options.CATEGORY_SECTIONS] = sections
    elseif IsCustom() then
      local customCategories = CopyTable(Baganator.Config.Get(Options.CUSTOM_CATEGORIES))
      local mods = CopyTable(Baganator.Config.Get(Options.CATEGORY_MODIFICATIONS))
      customCategories[source] = nil
      mods[source] = nil
      changes[Options.CUSTOM_CATEGORIES] = customCategories
      changes[Options.CATEGORY_MODIFICATIONS] = mods
    end
    table.remove(order, index)

    editor.source = nil
    Baganator.Config.MultiSet(changes)
    onClose()
  end)

  function editor:Update()
    local source = self.source
    title:SetText(CD.GetCategoryLabel(source))

    local isSection, isCustom = IsSection(), IsCustom()
    local isDivider = source == Constants.DividerName
    local isEmpty = source == Constants.EmptySlotsCategory
    local default = Constants.SourceToCategory[source]
    local isRecent = source == Constants.RecentItemsCategory
    local isCategory = isCustom or (default ~= nil and not isEmpty and not isRecent)

    nameCard:SetShown(isCategory or isSection)
    nameCard:SetHeight(isSection and 52 or 96)
    searchLabel:SetShown(isCategory)
    searchBox:SetShown(isCategory)
    groupCard:SetShown(isCategory)
    priorityCard:SetShown(isCategory and not (default and default.noPriority))
    switches:SetShown(isCategory)
    emptySwitches:SetShown(isEmpty)
    recentTimer:SetShown(isRecent)
    items:SetShown(isCategory and not (default and default.auto))
    exportButton:SetShown(isCustom)
    deleteButton:SetShown(isSection or isDivider or tIndexOf(Constants.ProtectedCategories, source) == nil)

    if isCategory or isSection then
      -- Built-in categories keep their name and search
      local canEdit = isSection or isCustom
      for _, box in ipairs({nameBox, searchBox}) do
        box:EnableMouse(canEdit)
        box:SetAlpha(canEdit and 1 or 0.5)
      end
      if not nameBox:HasFocus() then
        nameBox:SetText(isCustom and Baganator.Config.Get(Options.CUSTOM_CATEGORIES)[source].name or CD.GetCategoryLabel(source))
        nameBox:SetCursorPosition(0)
      end
      if not searchBox:HasFocus() then
        local category = default or Baganator.Config.Get(Options.CUSTOM_CATEGORIES)[source]
        searchBox:SetText(category and CleanupSearch(category.search or "") or "")
        searchBox:SetCursorPosition(0)
      end
      swatch:Update()
    end
    if isCategory then
      Layout.RefreshCards(groupCard, priorityCard, switches)
      local isGrouping = getters.group(source) ~= ""
      prefixRow:SetShown(isGrouping)
      switches:SetHeight(isGrouping and switchesHeight or switchesHeight - 24)
      items:Update()
    elseif isEmpty then
      Layout.RefreshCards(emptySwitches)
    elseif isRecent then
      Layout.RefreshCards(recentTimer)
    end
  end

  -- source: nil to close
  function editor:Edit(source, index)
    -- Saves the text of the previous entry
    nameBox:ClearFocus()
    searchBox:ClearFocus()
    SaveText()
    self.source, self.index = source, index
    if source then
      self:Update()
    end
    self:SetShown(source ~= nil)
  end

  editor.nameBox, editor.searchBox, editor.swatch, editor.items = nameBox, searchBox, swatch, items
  editor.groupCard, editor.priorityCard, editor.switches, editor.emptySwitches = groupCard, priorityCard, switches, emptySwitches
  editor.recentTimer = recentTimer
  editor.deleteButton, editor.exportButton = deleteButton, exportButton

  return editor
end

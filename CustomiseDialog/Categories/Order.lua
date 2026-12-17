-- 1.14.2 port: the list with all categories, sections and dividers. Works like
-- upstream's: click the handle of an entry to pick it up, click again to put it
-- down, click the entry itself to edit it. Built on this port's own controls.
local CD = Baganator.CustomiseDialog
local Style = CD.Style
local Options = Baganator.Config.Options
local Constants = Baganator.CategoryViews.Constants

local ROW_HEIGHT = 20

local function IsSection(source)
  return source ~= Constants.SectionEnd and source:match("^_") ~= nil
end

local function GetColor(hex)
  if not hex then
    return 1, 1, 1
  end
  return tonumber(hex:sub(1, 2), 16) / 255, tonumber(hex:sub(3, 4), 16) / 255, tonumber(hex:sub(5, 6), 16) / 255
end
CD.GetCategoryColor = GetColor

local function GetUnusedKey(list)
  local key = 1
  while list[tostring(key)] do
    key = key + 1
  end
  return tostring(key)
end

function CD.GetCategoryLabel(source)
  if source == Constants.DividerName then
    return Constants.DividerLabel
  elseif IsSection(source) then
    local name = Baganator.Config.Get(Options.CATEGORY_SECTIONS)[source:sub(2)].name
    return Baganator.Locales["SECTION_" .. name] or name
  elseif Constants.SourceToCategory[source] then
    return Constants.SourceToCategory[source].name
  else
    local category = Baganator.Config.Get(Options.CUSTOM_CATEGORIES)[source]
    return category and category.name .. " (*)"
  end
end

local function GetEntries()
  local hidden = Baganator.Config.Get(Options.CATEGORY_HIDDEN)
  local mods = Baganator.Config.Get(Options.CATEGORY_MODIFICATIONS)
  local sections = Baganator.Config.Get(Options.CATEGORY_SECTIONS)

  local entries = {}
  local level = 0
  for index, source in ipairs(Baganator.Config.Get(Options.CATEGORY_DISPLAY_ORDER)) do
    if source == Constants.SectionEnd then
      level = level - 1
      table.insert(entries, {source = source, index = index, level = level, label = "", r = 1, g = 1, b = 1})
    else
      local label = CD.GetCategoryLabel(source)
      local r, g, b
      if hidden[source] then
        r, g, b = Style.subtle[1], Style.subtle[2], Style.subtle[3]
      elseif IsSection(source) then
        r, g, b = Style.accent[1], Style.accent[2], Style.accent[3]
        if sections[source:sub(2)].color then
          r, g, b = GetColor(sections[source:sub(2)].color)
        end
      else
        r, g, b = GetColor(mods[source] and mods[source].color)
      end
      if label then
        table.insert(entries, {source = source, index = index, level = level, label = label, r = r, g = g, b = b})
      end
      if IsSection(source) then
        level = level + 1
      end
    end
  end
  return entries
end

local function CreateList(parent, onSelect, onPickup)
  local list = CreateFrame("Frame", nil, parent)
  CD.ColorTexture(list, "BACKGROUND", Style.card):SetAllPoints()
  list.ScrollBox = CreateFrame("Frame", nil, list, "WowScrollBoxList")
  list.ScrollBox:SetPoint("TOPLEFT", 2, -3)
  list.ScrollBox:SetPoint("BOTTOMRIGHT", -12, 3)

  local function UpdateSelected(row)
    row.Selected:SetShown(row.source == list.selected and (row.source ~= Constants.DividerName or row.index == list.selectedIndex))
  end

  local view = CreateScrollBoxListLinearView()
  view:SetElementExtent(ROW_HEIGHT)
  -- 1.14.2 port: the 1.14.2 list view takes (frameType, template, initializer),
  -- as in Corners.lua
  view:SetElementInitializer("Button", "BaganatorEra1142ScrollListButtonTemplate", function(row, entry)
    if not row.Label then
      row:SetHighlightAtlas("auctionhouse-ui-row-highlight")
      row.Selected = CD.ColorTexture(row, "BACKGROUND", Style.accent, 0.2)
      row.Selected:SetAllPoints()
      row.Label = row:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
      row.Label:SetJustifyH("LEFT")
      row.Label:SetMaxLines(1)
      row:SetScript("OnClick", function()
        onSelect(row.source, row.index)
      end)

      row.Handle = CreateFrame("Button", nil, row)
      row.Handle:SetSize(22, ROW_HEIGHT)
      row.Handle:SetPoint("LEFT", 2, 0)
      row.Handle:SetAlpha(0.6)
      for offset = -4, 4, 4 do
        local line = CD.ColorTexture(row.Handle, "ARTWORK", Style.text)
        line:SetSize(10, 1)
        line:SetPoint("CENTER", 0, offset)
      end
      row.Handle:SetScript("OnEnter", function()
        row.Handle:SetAlpha(1)
        GameTooltip:SetOwner(row.Handle, "ANCHOR_RIGHT")
        GameTooltip:SetText(BAGANATOR_L_MOVE)
        GameTooltip:Show()
      end)
      row.Handle:SetScript("OnLeave", function()
        row.Handle:SetAlpha(0.6)
        GameTooltip:Hide()
      end)
      row.Handle:SetScript("OnClick", function()
        onPickup(row.source, row.index)
      end)
    end
    row.source = entry.source
    row.index = entry.index
    row.Label:ClearAllPoints()
    row.Label:SetPoint("LEFT", 26 + math.max(entry.level, 0) * 16, 0)
    row.Label:SetPoint("RIGHT", -4, 0)
    row.Label:SetText(entry.label)
    row.Label:SetTextColor(entry.r, entry.g, entry.b)
    row:SetEnabled(entry.source ~= Constants.SectionEnd)
    row.Handle:SetShown(entry.source ~= Constants.SectionEnd)
    UpdateSelected(row)
  end)
  list.ScrollBar = CreateFrame("EventFrame", nil, list, "WowTrimScrollBar")
  list.ScrollBar:SetPoint("TOPRIGHT")
  list.ScrollBar:SetPoint("BOTTOMRIGHT")
  ScrollUtil.InitScrollBoxListWithScrollBar(list.ScrollBox, list.ScrollBar, view)
  ScrollUtil.AddManagedScrollBarVisibilityBehavior(list.ScrollBox, list.ScrollBar)

  function list:Update()
    self.ScrollBox:SetDataProvider(CreateDataProvider(GetEntries()), true)
  end

  function list:SetSelected(source, index)
    self.selected, self.selectedIndex = source, index
    for _, row in self.ScrollBox:EnumerateFrames() do
      UpdateSelected(row)
    end
  end

  return list
end

-- onSelect: function(source, index), an entry should be edited
function CD.GetCategoriesOrganiser(parent, onSelect)
  local container = CreateFrame("Frame", nil, parent)

  local list
  local highlight -- line where the carried entry will go

  local draggable
  local carried -- {source, sectionContents, isNew, previousOrder}

  local function GetInsertIndex(order)
    local row, isTop = CD.GetMouseover(list)
    if not row then
      return #order + 1, nil
    end
    return isTop and row.index or row.index + 1, row, isTop
  end

  local function AddMissingProtected(order)
    for _, source in ipairs(Constants.ProtectedCategories) do
      if tIndexOf(order, source) == nil then
        table.insert(order, source)
      end
    end
  end

  -- Dropped outside the list
  local function Discard(details)
    local source = details.source
    local order = CopyTable(Baganator.Config.Get(Options.CATEGORY_DISPLAY_ORDER))
    AddMissingProtected(order)
    local changes = {[Options.CATEGORY_DISPLAY_ORDER] = order}
    if IsSection(source) then
      local sections = CopyTable(Baganator.Config.Get(Options.CATEGORY_SECTIONS))
      sections[source:sub(2)] = nil
      for _, value in ipairs(details.sectionContents) do
        if IsSection(value) then
          sections[value:sub(2)] = nil
        end
      end
      changes[Options.CATEGORY_SECTIONS] = sections
    elseif details.isNew then
      local customCategories = CopyTable(Baganator.Config.Get(Options.CUSTOM_CATEGORIES))
      customCategories[source] = nil
      changes[Options.CUSTOM_CATEGORIES] = customCategories
    end
    Baganator.Config.MultiSet(changes)
  end

  local function PutDown()
    highlight:Hide()
    local details = carried
    carried = nil
    if not list:IsMouseOver() then
      Discard(details)
      return
    end

    local order = CopyTable(Baganator.Config.Get(Options.CATEGORY_DISPLAY_ORDER))
    local index = GetInsertIndex(order)
    table.insert(order, index, details.source)
    for offset, value in ipairs(details.sectionContents) do
      table.insert(order, index + offset, value)
    end
    AddMissingProtected(order)
    Baganator.Config.Set(Options.CATEGORY_DISPLAY_ORDER, order)
    onSelect(details.source, index)
  end

  draggable = CD.GetDraggable(PutDown, function()
    highlight:ClearAllPoints()
    highlight:Hide()
    if list:IsMouseOver() then
      local _, row, isTop = GetInsertIndex({})
      local anchor = row or list
      local point = row and isTop and "TOP" or "BOTTOM"
      highlight:SetHeight(2)
      highlight:SetPoint("LEFT", anchor, point .. "LEFT")
      highlight:SetPoint("RIGHT", anchor, point .. "RIGHT")
      highlight:Show()
    end
  end)
  draggable:SetFrameStrata("DIALOG")
  draggable:SetSize(160, ROW_HEIGHT)

  -- index: position in the list, nil when the entry isn't in the list yet
  local function Pickup(source, index, isNew)
    local previousOrder = Baganator.Config.Get(Options.CATEGORY_DISPLAY_ORDER)
    carried = {source = source, sectionContents = {}, isNew = isNew, previousOrder = previousOrder}
    draggable.text:SetText(CD.GetCategoryLabel(source))

    if index then
      local order = CopyTable(previousOrder)
      table.remove(order, index)
      if IsSection(source) then
        local level = 1
        while level > 0 and order[index] do
          local value = table.remove(order, index)
          table.insert(carried.sectionContents, value)
          if value == Constants.SectionEnd then
            level = level - 1
          elseif IsSection(value) then
            level = level + 1
          end
        end
      end
      Baganator.Config.Set(Options.CATEGORY_DISPLAY_ORDER, order)
    elseif IsSection(source) then
      carried.sectionContents = {Constants.SectionEnd}
    end
    onSelect(nil)
    draggable:Show()
  end

  -- Put everything back when the options close while something is picked up
  container:SetScript("OnHide", function()
    if carried then
      local details = carried
      carried = nil
      draggable:Hide()
      highlight:Hide()
      if details.isNew then
        Discard(details)
      else
        Baganator.Config.Set(Options.CATEGORY_DISPLAY_ORDER, CopyTable(details.previousOrder))
      end
    end
  end)

  local insert = CreateFrame("Frame", nil, container, "BaganatorDropDownTemplate")
  insert:SetPoint("TOPLEFT", -12, 0)
  insert:SetPoint("TOPRIGHT")
  insert:Init({
    entries = {},
    values = {},
    config = {
      Set = function(_, value)
        CloseDropDownMenus()
        if value == "" then
          local customCategories = CopyTable(Baganator.Config.Get(Options.CUSTOM_CATEGORIES))
          local mods = CopyTable(Baganator.Config.Get(Options.CATEGORY_MODIFICATIONS))
          local source = GetUnusedKey(customCategories)
          customCategories[source] = {name = BAGANATOR_L_NEW_CATEGORY, search = ""}
          mods[source] = {priority = 0}
          Baganator.Config.MultiSet({
            [Options.CUSTOM_CATEGORIES] = customCategories,
            [Options.CATEGORY_MODIFICATIONS] = mods,
          })
          Pickup(source, nil, true)
        elseif value == "_" then
          local sections = CopyTable(Baganator.Config.Get(Options.CATEGORY_SECTIONS))
          local key = GetUnusedKey(sections)
          sections[key] = {name = BAGANATOR_L_NEW_SECTION}
          Baganator.Config.Set(Options.CATEGORY_SECTIONS, sections)
          Pickup("_" .. key, nil, true)
        else
          Pickup(value)
        end
      end,
    },
  })
  function insert:SetValue()
    UIDropDownMenu_SetText(self.DropDown, BAGANATOR_L_INSERT_OR_CREATE)
  end
  insert:SetValue()

  local function UpdateInsertOptions()
    local inUse = {}
    for _, source in ipairs(Baganator.Config.Get(Options.CATEGORY_DISPLAY_ORDER)) do
      inUse[source] = true
    end
    local groups = {Baganator.Config.Get(Options.CUSTOM_CATEGORIES), Constants.SourceToCategory}
    local entries = {BAGANATOR_L_CREATE_NEW_CATEGORY, BAGANATOR_L_CREATE_NEW_SECTION, BAGANATOR_L_CREATE_NEW_DIVIDER}
    local values = {"", "_", Constants.DividerName}
    for _, group in ipairs(groups) do
      local available = {}
      for source in pairs(group) do
        if not inUse[source] then
          table.insert(available, {source = source, label = CD.GetCategoryLabel(source)})
        end
      end
      table.sort(available, function(a, b)
        if a.label == b.label then
          return a.source < b.source
        end
        return a.label:lower() < b.label:lower()
      end)
      for _, details in ipairs(available) do
        table.insert(entries, details.label)
        table.insert(values, details.source)
      end
    end
    insert.DropDown.entries = entries
    insert.DropDown.values = values
  end

  list = CreateList(container, onSelect, Pickup)
  list:SetPoint("TOPLEFT", 0, -38)
  list:SetPoint("BOTTOMRIGHT", 0, 36)
  local highlightContainer = CreateFrame("Frame", nil, list)
  highlightContainer:SetAllPoints()
  highlightContainer:SetFrameLevel(list.ScrollBox:GetFrameLevel() + 20)
  highlight = CD.ColorTexture(highlightContainer, "OVERLAY", Style.accent)
  highlight:Hide()

  local exportButton = CD.CreateFlatButton(container, BAGANATOR_L_EXPORT)
  exportButton:SetPoint("BOTTOMRIGHT")
  exportButton:SetScript("OnClick", function()
    CD.ShowCopyDialog(CD.CategoriesExport())
  end)

  local importButton = CD.CreateFlatButton(container, BAGANATOR_L_IMPORT)
  importButton:SetPoint("BOTTOMLEFT")
  importButton:SetScript("OnClick", function()
    CD.ShowImportDialog(function(text)
      CD.ImportCategoriesText(text)
    end)
  end)

  function container:Update()
    UpdateInsertOptions()
    list:Update()
  end

  function container:SetSelected(source, index)
    list:SetSelected(source, index)
  end

  container.list = list
  container.draggable = draggable
  container.insert = insert

  return container
end

function CD.ImportCategoriesText(text)
  text = strtrim(text)
  if text:match("^BGR!") then
    CD.ShowCategoriesMessage(BAGANATOR_L_IMPORT_FROM_NEWER_VERSION)
    return
  end
  -- Text boxes return every | as two
  local status, import = pcall(CD.DecodeJSON, (text:gsub("||", "|")))
  if not status or type(import) ~= "table" or type(import.version) ~= "number" or type(import.categories) ~= "table" then
    CD.ShowCategoriesMessage(BAGANATOR_L_INVALID_IMPORT)
    return
  end
  CD.CategoriesImport(import)
end

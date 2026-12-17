-- Somehow on older versions a few users have missing SectionEnds for their
-- sections, or the SectionEnd is in the wrong place, this fixes that.
function Baganator.CategoryViews.FixAnyBrokenSections()
  local displayOrder = Baganator.Config.Get(Baganator.Config.Options.CATEGORY_DISPLAY_ORDER)

  local level = 0
  local index = 0
  local currentSection = {}
  while index < # displayOrder do
    index = index + 1
    local source = displayOrder[index]
    if source == Baganator.CategoryViews.Constants.SectionEnd and level == 0 then
      table.remove(displayOrder, index)
      index = index - 1
    elseif source == Baganator.CategoryViews.Constants.SectionEnd then
      level = level - 1
      table.remove(currentSection)
    elseif source:match("^_") then
      level = level + 1
      table.insert(currentSection, index)
    end
  end

  if #currentSection > 0 then
    for i = #currentSection, 1, -1 do
      local insertIndex = #displayOrder + 1
      for j = currentSection[i] + 1, #displayOrder do
        if displayOrder[j]:match("^_") then
          insertIndex = j
          break
        end
      end
      table.insert(displayOrder, insertIndex, Baganator.CategoryViews.Constants.SectionEnd)
    end
  end
  Baganator.Config.Set(Baganator.Config.Options.CATEGORY_DISPLAY_ORDER, CopyTable(displayOrder))
end

local function SetupCategories()
  if #Baganator.Config.Get(Baganator.Config.Options.CATEGORY_DISPLAY_ORDER) == 0 then
    Baganator.Config.Set(Baganator.Config.Options.CATEGORY_SECTIONS, CopyTable(Baganator.CategoryViews.Constants.DefaultSections))
    Baganator.Config.Set(Baganator.Config.Options.CATEGORY_DISPLAY_ORDER, CopyTable(Baganator.CategoryViews.Constants.DefaultDisplayOrder))
  elseif Baganator.Config.Get(Baganator.Config.Options.CATEGORY_DEFAULT_IMPORT) < Baganator.CategoryViews.Constants.DefaultImportVersion then
    -- The default order had no "Recent" category before. Add it when the order
    -- was never changed.
    local oldDefault = CopyTable(Baganator.CategoryViews.Constants.DefaultDisplayOrder)
    table.remove(oldDefault, 1)
    table.remove(oldDefault, 1)
    if tCompare(Baganator.Config.Get(Baganator.Config.Options.CATEGORY_DISPLAY_ORDER), oldDefault) then
      Baganator.Config.Set(Baganator.Config.Options.CATEGORY_DISPLAY_ORDER, CopyTable(Baganator.CategoryViews.Constants.DefaultDisplayOrder))
    end
  end
  Baganator.Config.Set(Baganator.Config.Options.CATEGORY_DEFAULT_IMPORT, Baganator.CategoryViews.Constants.DefaultImportVersion)

  Baganator.CategoryViews.FixAnyBrokenSections()

  local displayOrder = Baganator.Config.Get(Baganator.Config.Options.CATEGORY_DISPLAY_ORDER)
  for _, source in ipairs(Baganator.CategoryViews.Constants.ProtectedCategories) do
    if tIndexOf(displayOrder, source) == nil then
      table.insert(displayOrder, source)
    end
  end
end

local function SetupAddRemoveItems()
  local activeItemID, activeItemLink

  local previousCategory

  Baganator.CallbackRegistry:RegisterCallback("CategoryAddItemStart", function(_, fromCategory, itemID, itemLink)
    activeItemID, activeItemLink = itemID, itemLink
    previousCategory = fromCategory
  end)

  -- Remove the item from its current category and add it to the new one
  Baganator.CallbackRegistry:RegisterCallback("CategoryAddItemEnd", function(_, toCategory)
    if not activeItemID then
      return
    end
    local categoryMods = Baganator.Config.Get(Baganator.Config.Options.CATEGORY_MODIFICATIONS)
    local details = Baganator.CategoryViews.Utilities.GetAddedItemData(activeItemID, activeItemLink)
    if categoryMods[previousCategory] and categoryMods[previousCategory].addedItems then
      categoryMods[previousCategory].addedItems[details] = nil
      if next(categoryMods[previousCategory].addedItems) == nil then
        categoryMods[previousCategory].addedItems = nil
      end
    end

    -- Either the target doesn't exist or this is a remove from category request
    if not toCategory then
      Baganator.Config.Set(Baganator.Config.Options.CATEGORY_MODIFICATIONS, CopyTable(categoryMods))
      return
    end

    if not categoryMods[toCategory] then
      categoryMods[toCategory] = {}
    end

    categoryMods[toCategory].addedItems = categoryMods[toCategory].addedItems or {}

    categoryMods[toCategory].addedItems[details] = true

    Baganator.Config.Set(Baganator.Config.Options.CATEGORY_MODIFICATIONS, CopyTable(categoryMods))
  end)
end

function Baganator.CategoryViews.SetupData()
  SetupCategories()
end

function Baganator.CategoryViews.Initialize()
  SetupAddRemoveItems()
end

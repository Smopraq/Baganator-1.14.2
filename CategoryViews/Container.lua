local _, addonTable = ...

local Refresh = Baganator.Constants.RefreshReason

-- 1.14.2 port: the category view is an area inside the existing backpack and
-- bank windows, shown instead of their normal item grids. One frame per window
-- holds all the categories.

-- What has to be redone when a setting changes. Settings not listed redo
-- everything.
local settingToRefresh = {
  [Baganator.Config.Options.CATEGORY_SORT_METHOD] = {Refresh.Sorts},
  [Baganator.Config.Options.SORT_START_AT_BOTTOM] = {Refresh.Sorts},
  [Baganator.Config.Options.CUSTOM_CATEGORIES] = {Refresh.Searches},
  [Baganator.Config.Options.CATEGORY_MODIFICATIONS] = {Refresh.Searches},
  [Baganator.Config.Options.CATEGORY_SECTIONS] = {Refresh.Searches},
  [Baganator.Config.Options.CATEGORY_DISPLAY_ORDER] = {Refresh.Searches},
  [Baganator.Config.Options.CATEGORY_GROUP_EMPTY_SLOTS] = {Refresh.Searches},
  [Baganator.Config.Options.CATEGORY_HORIZONTAL_SPACING] = {Refresh.Layout},
  [Baganator.Config.Options.CATEGORY_HIDDEN] = {Refresh.Layout},
  [Baganator.Config.Options.CATEGORY_SECTION_TOGGLED] = {Refresh.Layout},
  [Baganator.Config.Options.CATEGORY_ITEM_GROUPING] = {Refresh.ItemData},
  [Baganator.Config.Options.BAG_VIEW_WIDTH] = {Refresh.Layout},
  [Baganator.Config.Options.BANK_VIEW_WIDTH] = {Refresh.Layout},
  [Baganator.Config.Options.BAG_ICON_SIZE] = {Refresh.Layout, Refresh.Flow},
  [Baganator.Config.Options.LAYOUT] = {Refresh.Layout, Refresh.Flow},
  [Baganator.Config.Options.BAG_EMPTY_SPACE_AT_TOP] = {Refresh.Layout, Refresh.Flow},
}

BaganatorCategoryViewsContainerMixin = {}

-- section: "bags" or "bank", matches the saved data of a character
-- transferFunc: function(getMatches) moves the items to the open window
function BaganatorCategoryViewsContainerMixin:Setup(section, indexes, containerInfoOffset, widthOption, liveItemButtonPool, isTransferActiveFunc, transferFunc, updateFunc)
  self.section = section
  self.indexes = indexes
  self.containerInfoOffset = containerInfoOffset
  self.widthOption = widthOption
  self.liveItemButtonPool = liveItemButtonPool
  self.isTransferActiveFunc = isTransferActiveFunc
  self.transferFunc = transferFunc
  self.updateFunc = updateFunc

  self.Layouts = {}
  self.LiveLayouts = {}
  self.CachedLayouts = {}
  self.activeLayouts = {}
  self.layoutsBySourceKey = {}
  self.slotStates = {}
  self.pendingBags = {}
  self.isComplete = false
  self.location = section == "bags" and "backpack" or "character_bank" -- as in CATEGORY_MODIFICATIONS hideIn

  self:MarkAll()
  self:SetSize(1, 1)
  self:Hide()

  self.LayoutManager = CreateFrame("Frame", nil, self)
  Mixin(self.LayoutManager, Baganator.CategoryViews.BagLayoutMixin)
  self.LayoutManager:OnLoad()

  self:RegisterEvent("CURSOR_UPDATE")
  self:RegisterEvent("MODIFIER_STATE_CHANGED")
  self:SetScript("OnEvent", self.OnEvent)

  Baganator.CallbackRegistry:RegisterCallback("CategoryAddItemStart", function(_, fromCategory, itemID, itemLink, addedDirectly)
    self.addToCategoryMode = fromCategory
    self.addedToFromCategory = addedDirectly == true
    if Baganator.CategoryViews.Utilities.GetAddButtonsState() then
      self:RefreshButtonsToAdd()
    end
  end)

  if section == "bags" then
    Baganator.CallbackRegistry:RegisterCallback("ForceClearedNewItems", function()
      if self:IsVisible() and self.isLive then
        self:RequestRecentsRefresh()
        self.updateFunc()
      end
    end)
  end
end

function BaganatorCategoryViewsContainerMixin:RequestRecentsRefresh()
  self.refreshState[Refresh.Searches] = true
  self.refreshState[Refresh.Layout] = true
end

function BaganatorCategoryViewsContainerMixin:MarkAll()
  self.refreshState = {}
  for _, value in pairs(Refresh) do
    self.refreshState[value] = true
  end
end

function BaganatorCategoryViewsContainerMixin:RefreshButtonsToAdd()
  self.refreshState[Refresh.Layout] = true
  if self:IsVisible() then
    self.updateFunc()
  end
end

function BaganatorCategoryViewsContainerMixin:OnEvent(eventName)
  if not self.addToCategoryMode then
    return
  end
  local hasItem = GetCursorInfo() == "item"
  if eventName == "CURSOR_UPDATE" and not hasItem then
    self.addToCategoryMode = nil
    self:RefreshButtonsToAdd()
  elseif eventName == "MODIFIER_STATE_CHANGED" and hasItem and Baganator.CategoryViews.Utilities.GetAddButtonsState() ~= (self.LayoutManager.showAddButtons == true) then
    self:RefreshButtonsToAdd()
  end
end

function BaganatorCategoryViewsContainerMixin:RequestContentRefresh()
  self:MarkAll()
end

function BaganatorCategoryViewsContainerMixin:InformSettingChanged(setting)
  local reasons = settingToRefresh[setting]
  if reasons then
    for _, value in ipairs(reasons) do
      self.refreshState[value] = true
    end
  else
    self:MarkAll()
  end
end

function BaganatorCategoryViewsContainerMixin:MarkBagsPending(updatedBags)
  if next(updatedBags[self.section]) ~= nil then
    self.refreshState[Refresh.ItemData] = true
    for bagID in pairs(updatedBags[self.section]) do
      self.pendingBags[bagID] = true
    end
  end
end

-- Return all the item buttons so the normal view can use them
function BaganatorCategoryViewsContainerMixin:Deactivate()
  if not self:IsShown() then
    return
  end
  self:Hide()
  for _, layout in ipairs(self.LiveLayouts) do
    layout:DeallocateUnusedButtons({})
    layout:Hide()
  end
  self.character = nil
  self:MarkAll()
end

function BaganatorCategoryViewsContainerMixin:ApplySearch(text)
  for _, layout in ipairs(self.isLive and self.LiveLayouts or self.CachedLayouts) do
    if layout:IsShown() then
      layout:ApplySearch(text)
    end
  end
end

function BaganatorCategoryViewsContainerMixin:GetSearchMatches()
  local matches = {}
  for _, layout in ipairs(self.LiveLayouts) do
    if layout:IsShown() then
      tAppendAll(matches, layout.SearchMonitor:GetMatches())
    end
  end
  return matches
end

function BaganatorCategoryViewsContainerMixin:GetActiveLayouts()
  return self.activeLayouts
end

function BaganatorCategoryViewsContainerMixin:IsTransferActive()
  return self.isLive and self.isTransferActiveFunc()
end

function BaganatorCategoryViewsContainerMixin:TransferCategory(sourceKey)
  if not self:IsTransferActive() then
    return
  end

  self.transferFunc(function()
    local layout = self.layoutsBySourceKey[sourceKey]
    return layout and layout.SearchMonitor:GetMatches() or {}
  end)
end

function BaganatorCategoryViewsContainerMixin:TransferSection(tree)
  if not self:IsTransferActive() then
    return
  end

  self.transferFunc(function()
    local matches = {}
    for _, layout in ipairs(self.activeLayouts) do
      if layout.type == "category" then
        local rootMatch = true
        for index, label in ipairs(tree) do
          rootMatch = layout.section[index] == label
          if not rootMatch then
            break
          end
        end
        if rootMatch then
          tAppendAll(matches, layout.SearchMonitor:GetMatches())
        end
      end
    end
    return matches
  end)
end

-- 1.14.2 port: returns true if anything in the live bags isn't the same as the last
-- time they were looked at. Only looks at the bags that were reported as changed,
-- unless checkAll is set.
function BaganatorCategoryViewsContainerMixin:UpdateSlotStates(bags, bagTypes, checkAll)
  local changed = false
  for index, bagID in ipairs(self.indexes) do
    local bag = bags[index] or {}
    local state = self.slotStates[index]
    if not state then
      state = {}
      self.slotStates[index] = state
    end
    if state.size ~= #bag or state.bagType ~= bagTypes[index] then
      state.size, state.bagType = #bag, bagTypes[index]
      changed = true
    end
    if checkAll or self.pendingBags[bagID] then
      for slotID, slot in ipairs(bag) do
        if Baganator.UnifiedViews.UpdateSlotState(state, (slotID - 1) * Baganator.UnifiedViews.SlotFields, bagID, slotID, slot) then
          changed = true
        end
      end
    end
  end
  self.pendingBags = {}
  return changed
end

-- callback runs once everything is in place, which is right away unless item
-- data has to be loaded or there is too much to do in one go
function BaganatorCategoryViewsContainerMixin:ShowCharacter(character, isLive, callback)
  Baganator.CategoryViews.Utilities.ReportEntry()

  if self.character ~= character or self.isLive ~= isLive then
    self.refreshState[Refresh.ItemData] = true
    self.refreshState[Refresh.Layout] = true
    self.refreshState[Refresh.Character] = true
  end
  self.character = character
  self.isLive = isLive

  -- Every stack has to be separate to pick which ones get moved
  self.splitStacksDueToTransfer = isLive and self.isTransferActiveFunc()
  local oldIsGrouping = self.isGrouping
  self.isGrouping = Baganator.Config.Get(Baganator.Config.Options.CATEGORY_ITEM_GROUPING) and not self.splitStacksDueToTransfer
  if self.isGrouping ~= oldIsGrouping then
    self.refreshState[Refresh.ItemData] = true
    self.refreshState[Refresh.Layout] = true
  end

  if self.addToCategoryMode and GetCursorInfo() ~= "item" then
    self.addToCategoryMode = nil
  end

  self:Show()

  local characterData = Syndicator.API.GetCharacter(character)
  local bagTypes = Baganator.CategoryViews.Utilities.GetBagTypes(characterData, self.section, self.indexes, self.containerInfoOffset)
  local bagWidth = Baganator.Config.Get(self.widthOption)

  if isLive and self.refreshState[Refresh.ItemData] then
    local isOnlyBags = next(self.refreshState) == Refresh.ItemData and next(self.refreshState, Refresh.ItemData) == nil
    local canSkip = isOnlyBags and self.isComplete and not self.addToCategoryMode
    if not self:UpdateSlotStates(characterData[self.section], bagTypes, not canSkip) and canSkip then
      self.refreshState = {}
      callback()
      return
    end
  end
  -- The slots aren't looked at above when only the searches are done again
  local isChecked = self.refreshState[Refresh.ItemData] or (self.isComplete and not self.refreshState[Refresh.Searches])
  self.isComplete = false

  for _, layout in ipairs(self.Layouts) do
    layout:UpdateRefreshState(self.refreshState)
  end

  self.LayoutManager:Layout(characterData[self.section], bagWidth, bagTypes, self.indexes, function(maxWidth, maxHeight)
    self:SetSize(
      math.max(Baganator.CategoryViews.Utilities.GetMinWidth(bagWidth), maxWidth),
      math.max(maxHeight, 1)
    )
    self.refreshState = {}
    self.isComplete = isLive and isChecked
    callback()
  end)
end

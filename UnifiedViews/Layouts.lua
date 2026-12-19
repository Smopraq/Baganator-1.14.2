local C_Container, C_Item = BaganatorCompat.API.C_Container, BaganatorCompat.API.C_Item -- 1.14.2 port: see Compatibility\Era1142.lua
local MasqueRegistration = function() end

if LibStub then
  -- Establish a reference to Masque.
  local Masque, MSQ_Version = LibStub("Masque", true)
  if Masque ~= nil then
    -- Retrieve a reference to a new or existing group.
    local masqueGroup = Masque:Group("Baganator", "Bag")

    MasqueRegistration = function(button)
      if button.masqueApplied then
        masqueGroup:ReSkin(button)
      else
        button.masqueApplied = true
        masqueGroup:AddButton(button, nil, "Item")
      end
    end
  end
end

local function GetNameFromLink(itemLink)
  return (string.match(itemLink, "h%[(.*)%]|h"):gsub(" ?|A.-|a", ""))
end

local function RegisterHighlightSimilarItems(self)
  Baganator.CallbackRegistry:RegisterCallback("HighlightSimilarItems", function(_, itemLink)
    if not Baganator.Config.Get(Baganator.Config.Options.ICON_FLASH_SIMILAR_ALT) or itemLink == "" then
      return
    end
    local itemName = GetNameFromLink(itemLink)
    for _, button in ipairs(self.buttons) do
      if button.BGR.itemLink and GetNameFromLink(button.BGR.itemLink) == itemName then
        button:BGRStartFlashing()
      end
    end
  end, self)
end

local ReflowSettings = {
  Baganator.Config.Options.BAG_ICON_SIZE,
  Baganator.Config.Options.CURRENT_SKIN,
  Baganator.Config.Options.ITEM_BORDERS,
  Baganator.Config.Options.BAG_EMPTY_SPACE_AT_TOP,
  Baganator.Config.Options.ICON_TEXT_FONT_SIZE,
  Baganator.Config.Options.ICON_TOP_LEFT_CORNER_ARRAY,
  Baganator.Config.Options.ICON_TOP_RIGHT_CORNER_ARRAY,
  Baganator.Config.Options.ICON_BOTTOM_LEFT_CORNER_ARRAY,
  Baganator.Config.Options.ICON_BOTTOM_RIGHT_CORNER_ARRAY,
  Baganator.Config.Options.LAYOUT,
}

local RefreshContentSettings = {
  Baganator.Config.Options.CURRENT_SKIN,
  Baganator.Config.Options.ITEM_BORDERS,
  Baganator.Config.Options.HIDE_BOE_ON_COMMON,
  Baganator.Config.Options.ICON_TOP_LEFT_CORNER_ARRAY,
  Baganator.Config.Options.ICON_TOP_RIGHT_CORNER_ARRAY,
  Baganator.Config.Options.ICON_BOTTOM_LEFT_CORNER_ARRAY,
  Baganator.Config.Options.ICON_BOTTOM_RIGHT_CORNER_ARRAY,
  Baganator.Config.Options.ICON_TEXT_QUALITY_COLORS,
  Baganator.Config.Options.SHOW_ITEM_LEVEL,
  Baganator.Config.Options.ICON_GREY_JUNK,
  Baganator.Config.Options.ICON_MARK_UNUSABLE,
  Baganator.Config.Options.ICON_CONTEXT_FADING,
  Baganator.Config.Options.NEW_ITEMS_FLASHING,
  Baganator.Config.Options.JUNK_PLUGIN,
}

tAppendAll(ReflowSettings, Baganator.Config.SkinItemButtonSettings)
tAppendAll(RefreshContentSettings, Baganator.Config.SkinItemButtonSettings)

-- The Compact and Grid layouts, instead of upstream's "Reduce spacing" setting
function Baganator.UnifiedViews.IsCompact()
  return Baganator.Config.Get(Baganator.Config.Options.LAYOUT) ~= "normal"
end

local function GetPaddingAndSize()
  local iconPadding = 4

  if Baganator.UnifiedViews.IsCompact() then
    iconPadding = 2
  end

  local iconSize = Baganator.Config.Get(Baganator.Config.Options.BAG_ICON_SIZE)

  return iconPadding, iconSize
end
Baganator.UnifiedViews.GetPaddingAndSize = GetPaddingAndSize

local function ApplySizing(self, rowWidth, iconPadding, iconSize, flexDimension, staticDimension)
  self:SetSize(rowWidth * (iconSize + iconPadding) - iconPadding, (iconPadding + iconSize) * ((flexDimension > 0 and (staticDimension + 1) or staticDimension)))
end

-- startColumn: for the Grid layout, where a category continues on the last row of
-- the one before it
local function FlowButtonsRows(self, rowWidth, startColumn)
  local iconPadding, iconSize = GetPaddingAndSize()

  local rows, cols = 0, startColumn or 0
  if not startColumn and Baganator.Config.Get(Baganator.Config.Options.BAG_EMPTY_SPACE_AT_TOP) then
    cols = rowWidth - #self.buttons%rowWidth
    if cols == rowWidth then
      cols = 0
    end
  end
  local iconPaddingScaled = iconPadding * 37 / iconSize
  for _, button in ipairs(self.buttons) do
    button:SetPoint("TOPLEFT", self, cols * (37 + iconPaddingScaled), - rows * (37 + iconPaddingScaled))
    button:SetScale(iconSize / 37)
    button:UpdateTextures()
    MasqueRegistration(button)
    cols = cols + 1
    if cols >= rowWidth then
      cols = 0
      rows = rows + 1
    end
  end

  ApplySizing(self, rowWidth, iconPadding, iconSize, cols, rows)
  self.oldRowWidth = rowWidth
end

local function FlowButtonsColumns(self, rowWidth)
  local iconPadding, iconSize = GetPaddingAndSize()

  local columnHeight = math.ceil(#self.buttons / rowWidth)

  local rows, cols = 0, 0

  local iconPaddingScaled = iconPadding * 37 / iconSize
  for _, button in ipairs(self.buttons) do
    button:SetPoint("TOPLEFT", self, cols * (37 + iconPaddingScaled), - rows * (37 + iconPaddingScaled))
    button:SetScale(iconSize / 37)
    button:UpdateTextures()
    MasqueRegistration(button)
    rows = rows + 1
    if rows >= columnHeight then
      rows = 0
      cols = cols + 1
    end
  end

  ApplySizing(self, rowWidth, iconPadding, iconSize, cols, columnHeight - 1)
  self.oldRowWidth = rowWidth
end

BaganatorCachedBagLayoutMixin = {}

function BaganatorCachedBagLayoutMixin:OnLoad()
  self.buttonPool = Baganator.UnifiedViews.GetCachedItemButtonPool(self)
  self.buttons = {}
  self.prevState = {}
  self.buttonsByBag = {}
  self.waitingUpdate = {}
  self.SearchMonitor = CreateFrame("Frame", nil, self, "BaganatorBagSearchLayoutMonitorTemplate")
end

function BaganatorCachedBagLayoutMixin:InformSettingChanged(setting)
  if tIndexOf(ReflowSettings, setting) ~= nil then
    self.reflow = true
  end
  if tIndexOf(RefreshContentSettings, setting) ~= nil then
    self.refreshContent = true
  end
end

function BaganatorCachedBagLayoutMixin:RequestContentRefresh()
  self.refreshContent = true
end

function BaganatorCachedBagLayoutMixin:CompareButtonIndexes(indexes, indexesToUse, newBags)
  for index in pairs(indexesToUse) do
    local bagID = indexes[index]
    if not self.buttonsByBag[bagID] or not newBags[index] or #self.buttonsByBag[bagID] ~= #newBags[index] then
      return true
    end
  end

  return false
end

function BaganatorCachedBagLayoutMixin:MarkBagsPending(section, updatedWaiting)
  for bag in pairs(updatedWaiting[section]) do
    self.waitingUpdate[bag] = true
  end
end

function BaganatorCachedBagLayoutMixin:RebuildLayout(newBags, indexes, indexesToUse, rowWidth)
  self.buttons = {}
  self.buttonsByBag = {}
  self.buttonPool:ReleaseAll()

  local iconSize = Baganator.Config.Get(Baganator.Config.Options.BAG_ICON_SIZE)

  local rows, cols = 0, 0
  for bagIndex = 1, #newBags do
    local bagButtons = {}
    if indexesToUse[bagIndex] and indexes[bagIndex] then
      self.buttonsByBag[indexes[bagIndex]] = bagButtons
      for slotIndex = 1, #newBags[bagIndex] do
        local button = self.buttonPool:Acquire()
        button:Show()

        table.insert(self.buttons, button)
        bagButtons[slotIndex] = button
      end
    end
  end

  FlowButtonsRows(self, rowWidth)
end

function BaganatorCachedBagLayoutMixin:ShowCharacter(character, section, indexes, indexesToUse, rowWidth)
  if indexesToUse == nil then
    indexesToUse = {}
    for index in ipairs(indexes) do
      indexesToUse[index] = true
    end
  end

  local start = debugprofilestop()

  local characterData = Syndicator.API.GetCharacter(character)

  if not characterData then
    return
  end

  local sectionData = characterData[section]

  local iconSize = Baganator.Config.Get(Baganator.Config.Options.BAG_ICON_SIZE)

  if self.prevState.character ~= character or self.prevState.section ~= section or
      self:CompareButtonIndexes(indexes, indexesToUse, sectionData) then
    self:RebuildLayout(sectionData, indexes, indexesToUse, rowWidth)
    self.waitingUpdate = {}
    for _, bagID in ipairs(indexes) do
      self.waitingUpdate[bagID] = true
    end
  elseif self.reflow or rowWidth ~= self.oldRowWidth then
    self.reflow = false
    FlowButtonsRows(self, rowWidth)
  end

  if self.refreshContent then
    self.refreshContent = false
    self.waitingUpdate = {}
    for index in pairs(indexesToUse) do
      self.waitingUpdate[indexes[index]] = true
    end
  end

  for bagID in pairs(self.waitingUpdate) do
    local bagIndex = tIndexOf(indexes, bagID)
    if bagIndex ~= nil and sectionData[bagIndex] and indexesToUse[bagIndex] then
      local bag = self.buttonsByBag[bagID]
      -- bag may be nil due to past caching error (now fixed)
      if bag ~= nil then
        for index, slotInfo in ipairs(sectionData[bagIndex]) do
          local button = bag[index]
          button:SetItemDetails(slotInfo)
        end
      end
    end
  end

  if Baganator.Config.Get(Baganator.Config.Options.DEBUG_TIMERS) then
    local c = 0
    for _ in pairs(indexesToUse) do
      c = c+ 1
    end
    print("cached bag layout took", c, section, debugprofilestop() - start)
  end

  self.waitingUpdate = {}
  self.prevState = {
    character = character,
    section = section,
  }
end

function BaganatorCachedBagLayoutMixin:ApplySearch(text)
  self.SearchMonitor:StartSearch(text)
end

function BaganatorCachedBagLayoutMixin:OnShow()
  Baganator.CallbackRegistry:RegisterCallback("HighlightBagItems", function(_, highlightBagIDs)
    for bagID, bag in pairs(self.buttonsByBag) do
      for slotID, button in ipairs(bag) do
        button:BGRSetHighlight(highlightBagIDs[bagID])
      end
    end
  end, self)

  Baganator.CallbackRegistry:RegisterCallback("ClearHighlightBag", function(_, itemName)
    for _, button in ipairs(self.buttons) do
      button:BGRSetHighlight(false)
    end
  end, self)

  RegisterHighlightSimilarItems(self)

  Baganator.CallbackRegistry:RegisterCallback("HighlightIdenticalItems", function(_, itemLink)
    for _, button in ipairs(self.buttons) do
      if button.BGR.itemLink == itemLink then
        button:BGRStartFlashing()
      end
    end
  end, self)
end

function BaganatorCachedBagLayoutMixin:OnHide()
  Baganator.CallbackRegistry:UnregisterCallback("HighlightSimilarItems", self)
  Baganator.CallbackRegistry:UnregisterCallback("HighlightIdenticalItems", self)
  Baganator.CallbackRegistry:UnregisterCallback("HighlightBagItems", self)
  Baganator.CallbackRegistry:UnregisterCallback("ClearHighlightBag", self)
end

BaganatorLiveBagLayoutMixin = {}

local LIVE_LAYOUT_EVENTS = {
  "BAG_UPDATE_COOLDOWN",
  "UNIT_QUEST_LOG_CHANGED",
  "QUEST_ACCEPTED",
}

-- 1.14.2 port: remembers what is in a slot, as the game often reports that a bag
-- changed when nothing in it did. state is filled from offset + 1. Returns true if
-- the slot isn't the same as last time.
local SLOT_FIELDS = 13
Baganator.UnifiedViews.SlotFields = SLOT_FIELDS

local slotValues = {}
function Baganator.UnifiedViews.UpdateSlotState(state, offset, bagID, slotID, cacheData)
  local values = slotValues
  values[1], values[2], values[3] = cacheData.itemID, cacheData.itemLink, cacheData.itemCount
  values[4], values[5], values[6] = cacheData.quality, cacheData.isBound, cacheData.iconTexture
  for i = 7, SLOT_FIELDS do
    values[i] = nil
  end
  local info = C_Container.GetContainerItemInfo(bagID, slotID)
  if info then
    values[7], values[8], values[9], values[10] = info.isLocked, info.stackCount, info.isReadable, info.hasNoValue
    local location = ItemLocation:CreateFromBagAndSlot(bagID, slotID)
    values[11] = C_Item.DoesItemExist(location) and C_Item.GetItemGUID(location)
  end
  values[12] = Baganator.NewItems:IsNewItem(bagID, slotID)
  values[13] = Baganator.NewItems:IsNewItemTimeout(bagID, slotID)

  local changed = false
  for i = 1, SLOT_FIELDS do
    local value = values[i] or false
    if state[offset + i] ~= value then
      state[offset + i] = value
      changed = true
    end
  end
  return changed
end

function BaganatorLiveBagLayoutMixin:OnLoad()
  self.buttonPool = Baganator.UnifiedViews.GetLiveItemButtonPool(self)
  self.indexFramesPool = CreateFramePool("Frame", self)
  self.buttons = {}
  self.buttonsByBag = {}
  self.bagSizesUsed = {}
  self.waitingUpdate = {}
  self.prevState = {}
  self.SearchMonitor = CreateFrame("Frame", nil, self, "BaganatorBagSearchLayoutMonitorTemplate")

  self:RegisterEvent("ITEM_LOCK_CHANGED")
end

function BaganatorLiveBagLayoutMixin:SetPool(buttonPool)
  self.buttonPool = buttonPool
end

function BaganatorLiveBagLayoutMixin:UpdateCooldowns()
  for _, button in ipairs(self.buttons) do
    if button.BGR ~= nil then
      button:BGRUpdateCooldown()
    end
  end
end

function BaganatorLiveBagLayoutMixin:UpdateQuests()
  for _, button in ipairs(self.buttons) do
    if button.BGR and button.BGR.isQuestItem then
      local item = Item:CreateFromItemID(button.BGR.itemID)
      item:ContinueOnItemLoad(function()
        button:BGRUpdateQuests()
      end)
    end
  end
end

function BaganatorLiveBagLayoutMixin:OnEvent(eventName, ...)
  if eventName == "ITEM_LOCK_CHANGED" then
    local bagID, slotID = ...
    self:UpdateLockForItem(bagID, slotID)
  elseif eventName == "BAG_UPDATE_COOLDOWN" then
    self:UpdateCooldowns()
  elseif eventName == "UNIT_QUEST_LOG_CHANGED" then
    local unit = ...
    if unit == "player" then
      self:UpdateQuests()
    end
  elseif eventName == "QUEST_ACCEPTED" then
    self:UpdateQuests()
  end
end

function BaganatorLiveBagLayoutMixin:OnShow()
  FrameUtil.RegisterFrameForEvents(self, LIVE_LAYOUT_EVENTS)
  local start = debugprofilestop()
  self:UpdateCooldowns()
  if Baganator.Config.Get(Baganator.Config.Options.DEBUG_TIMERS) then
    print("update cooldowns show", debugprofilestop() - start)
  end
  self:UpdateQuests()

  Baganator.CallbackRegistry:RegisterCallback("HighlightBagItems", function(_, bagIDs)
    for _, button in ipairs(self.buttons) do
      button:BGRSetHighlight(bagIDs[button:GetParent():GetID()])
    end
  end, self)

  Baganator.CallbackRegistry:RegisterCallback("ClearHighlightBag", function(_, itemName)
    for _, button in ipairs(self.buttons) do
      button:BGRSetHighlight(false)
    end
  end, self)

  RegisterHighlightSimilarItems(self)

  Baganator.CallbackRegistry:RegisterCallback("HighlightIdenticalItems", function(_, itemLink)
    for _, button in ipairs(self.buttons) do
      if button.BGR.itemLink == itemLink then
        button:BGRStartFlashing()
      end
    end
  end, self)
end

function BaganatorLiveBagLayoutMixin:OnHide()
  FrameUtil.UnregisterFrameForEvents(self, LIVE_LAYOUT_EVENTS)
  local start = debugprofilestop()
  for _, button in ipairs(self.buttons) do
    button:ClearNewItem()
  end
  if Baganator.Config.Get(Baganator.Config.Options.DEBUG_TIMERS) then
    print("remove new item", debugprofilestop() - start)
  end

  Baganator.CallbackRegistry:UnregisterCallback("HighlightSimilarItems", self)
  Baganator.CallbackRegistry:UnregisterCallback("HighlightIdenticalItems", self)
  Baganator.CallbackRegistry:UnregisterCallback("HighlightBagItems", self)
  Baganator.CallbackRegistry:UnregisterCallback("ClearHighlightBag", self)
end

function BaganatorLiveBagLayoutMixin:InformSettingChanged(setting)
  if tIndexOf(ReflowSettings, setting) ~= nil then
    self.reflow = true
  end
  if tIndexOf(RefreshContentSettings, setting) ~= nil then
    self.refreshContent = true
  end
end

function BaganatorLiveBagLayoutMixin:RequestContentRefresh()
  self.refreshContent = true
end

function BaganatorLiveBagLayoutMixin:UpdateLockForItem(bagID, slotID)
  if not self.buttonsByBag[bagID] then
    return
  end

  local itemButton = self.buttonsByBag[bagID][slotID]
  if itemButton then
    local info = C_Container.GetContainerItemInfo(bagID, slotID);
    local locked = info and info.isLocked;
    SetItemButtonDesaturated(itemButton, locked or itemButton.BGR.persistIconGrey)
  end
end

function BaganatorLiveBagLayoutMixin:Deallocate()
  self.indexFramesPool:ReleaseAll()
  for _, button in ipairs(self.buttons) do
    self.buttonPool:Release(button)
  end
  self.buttons = {}
  self.bagSizesUsed = {}
  self.buttonsByBag = {}
end

function BaganatorLiveBagLayoutMixin:RebuildLayout(indexes, indexesToUse, rowWidth)
  self:Deallocate()

  for index, bagID in ipairs(indexes) do
    if indexesToUse[index] then
      self.buttonsByBag[bagID] = {}
      local indexFrame = self.indexFramesPool:Acquire()
      indexFrame:SetID(indexes[index])
      indexFrame:Show()

      local size = C_Container.GetContainerNumSlots(bagID)
      for slotIndex = 1, size do
        local b = self.buttonPool:Acquire()
        b:SetID(slotIndex)
        b:SetParent(indexFrame)
        b:Show()
        table.insert(self.buttons, b)

        self.buttonsByBag[bagID][slotIndex] = b
      end
      self.bagSizesUsed[index] = size
    end
  end

  FlowButtonsRows(self, rowWidth)
end

function BaganatorLiveBagLayoutMixin:CompareButtonIndexes(indexes, indexesToUse)
  for index, bagID in ipairs(indexes) do
    if indexesToUse[index] and self.bagSizesUsed[index] ~= C_Container.GetContainerNumSlots(bagID) or (self.buttonsByBag[bagID] and not indexesToUse[index]) then
      return true
    end
  end

  return false
end

function BaganatorLiveBagLayoutMixin:MarkBagsPending(section, updatedWaiting)
  for bag in pairs(updatedWaiting[section]) do
    self.waitingUpdate[bag] = true
  end
end

function BaganatorLiveBagLayoutMixin:ShowCharacter(character, section, indexes, indexesToUse, rowWidth)
  if indexesToUse == nil then
    indexesToUse = {}
    for index in ipairs(indexes) do
      indexesToUse[index] = true
    end
  end

  local start = debugprofilestop()

  local characterData = Syndicator.API.GetCharacter(character)

  local iconSize = Baganator.Config.Get(Baganator.Config.Options.BAG_ICON_SIZE)
  local redrawAll = false

  if self:CompareButtonIndexes(indexes, indexesToUse) or self.prevState.character ~= character or self.prevState.section ~= section then
    if Baganator.Config.Get(Baganator.Config.Options.DEBUG_TIMERS) then
      print("rebuild")
    end
    self:RebuildLayout(indexes, indexesToUse, rowWidth)
    redrawAll = true
    self.waitingUpdate = {}
    for _, bagID in ipairs(indexes) do
      self.waitingUpdate[bagID] = true
    end
  elseif self.reflow or rowWidth ~= self.oldRowWidth then
    self.reflow = false
    FlowButtonsRows(self, rowWidth)
  end

  if self.refreshContent then
    self.refreshContent = false
    redrawAll = true
    for _, bagID in ipairs(indexes) do
      self.waitingUpdate[bagID] = true
    end
  end

  local sectionData = characterData[section]

  for bagID in pairs(self.waitingUpdate) do
    local bagIndex = tIndexOf(indexes, bagID)
    if bagIndex ~= nil and sectionData[bagIndex] and indexesToUse[bagIndex] then
      local bag = self.buttonsByBag[bagID]
      if #bag == #sectionData[bagIndex] then
        for index, cacheData in ipairs(sectionData[bagIndex]) do
          local button = bag[index]
          button.BaganatorSlotState = button.BaganatorSlotState or {}
          local changed = Baganator.UnifiedViews.UpdateSlotState(button.BaganatorSlotState, 0, bagID, index, cacheData)
          -- What is left of the charges of an item is only in its tooltip
          if changed or redrawAll or cacheData.itemID and GetItemSpell(cacheData.itemID) then
            button:SetItemDetails(cacheData)
          end
        end
      end
    end
  end

  if Baganator.Config.Get(Baganator.Config.Options.DEBUG_TIMERS) then
    print("live bag layout took", section, debugprofilestop() - start)
  end

  self.prevState = {
    character = character,
    section = section,
  }
  self.waitingUpdate = {}
end

function BaganatorLiveBagLayoutMixin:ApplySearch(text)
  self.SearchMonitor:StartSearch(text)
end

function Baganator.UnifiedViews.GetCategoryDataKey(data)
  return data ~= nil and (tostring(data.keyLink) .. tostring(data.isBound) .. tostring(data.itemCount or 1) .. "_" .. tostring(data.quality) .. "_" .. tostring(data.bagType)) .. "_" .. tostring(data.specialSplitting) or ""
end

function Baganator.UnifiedViews.GetCategoryDataKeyNoCount(data)
  return data ~= nil and (tostring(data.keyLink) .. tostring(data.isBound) .. tostring(data.quality)) or ""
end

local function RegisterCategoryHighlights(self)
  RegisterHighlightSimilarItems(self)

  Baganator.CallbackRegistry:RegisterCallback("HighlightIdenticalItems", function(_, itemLink)
    for _, button in ipairs(self.buttons) do
      if button.BGR.itemLink == itemLink then
        button:BGRStartFlashing()
      end
    end
  end, self)
end

local function UnregisterCategoryHighlights(self)
  Baganator.CallbackRegistry:UnregisterCallback("HighlightSimilarItems", self)
  Baganator.CallbackRegistry:UnregisterCallback("HighlightIdenticalItems", self)
end

local function InitializeCategoryEmptySlot(button, details)
  local count, bagType = details.itemCount, details.bagType
  SetItemButtonCount(button, bagType ~= "keyring" and count or 1)
  if not button.bagTypeIcon then
    button.bagTypeIcon = button:CreateTexture(nil, "OVERLAY")
    button.bagTypeIcon:SetSize(20, 20)
    button.bagTypeIcon:SetPoint("CENTER")
    button.bagTypeIcon:SetDesaturated(true)
    button:HookScript("OnEnter", function()
      if button.tooltipHeader then
        GameTooltip:SetOwner(button, "ANCHOR_RIGHT")
        GameTooltip:SetText(button.tooltipHeader)
        GameTooltip:Show()
      end
    end)
    hooksecurefunc(button, "UpdateTooltip", function()
      if button.tooltipHeader then
        GameTooltip:SetOwner(button, "ANCHOR_RIGHT")
        GameTooltip:SetText(button.tooltipHeader)
        GameTooltip:Show()
      end
    end)
  end
  local details = Baganator.CategoryViews.Constants.ContainerKeyToInfo[bagType]
  if details then
    if details.type == "atlas" then
      button.bagTypeIcon:SetAtlas(details.value)
    else
      button.bagTypeIcon:SetTexture(details.value)
    end
    button.tooltipHeader = details.tooltipHeader
  else
    button.bagTypeIcon:SetTexture(nil)
    button.tooltipHeader = nil
  end
end

local function RestoreCategoryButtonFromEmptySlot(button)
  button.tooltipHeader = nil
  button.bagTypeIcon:SetTexture(nil)
end

BaganatorLiveCategoryLayoutMixin = {}

function BaganatorLiveCategoryLayoutMixin:OnLoad()
  self.buttonPool = Baganator.UnifiedViews.GetLiveItemButtonPool(self)
  self.dummyButtonPool = Baganator.UnifiedViews.GetCachedItemButtonPool(self)
  self.indexFramesPool = CreateFramePool("Frame", self)
  self.buttons = {}
  self.buttonsByKey = {}
  self.indexFrames = {}
  self.prevState = {}
  self.SearchMonitor = CreateFrame("Frame", nil, self, "BaganatorBagSearchLayoutMonitorTemplate")
  self.refreshState = {}

  self:RegisterEvent("ITEM_LOCK_CHANGED")
end

function BaganatorLiveCategoryLayoutMixin:UpdateRefreshState(refreshState)
  Mixin(self.refreshState, refreshState)
end

function BaganatorLiveCategoryLayoutMixin:SetPool(buttonPool)
  self.buttonPool = buttonPool
end

function BaganatorLiveCategoryLayoutMixin:ApplySearch(text)
  self.SearchMonitor:StartSearch(text)
end

function BaganatorLiveCategoryLayoutMixin:UpdateCooldowns()
  for _, button in ipairs(self.buttons) do
    if button.BGR ~= nil and button.BGRUpdateCooldown then
      button:BGRUpdateCooldown()
    end
  end
end

BaganatorLiveCategoryLayoutMixin.UpdateQuests = BaganatorLiveBagLayoutMixin.UpdateQuests

BaganatorLiveCategoryLayoutMixin.OnEvent = BaganatorLiveBagLayoutMixin.OnEvent

function BaganatorLiveCategoryLayoutMixin:UpdateLockForItem(bagID, slotID)
  if not self.buttons then
    return
  end

  for _, itemButton in ipairs(self.buttons) do
    if itemButton:GetParent():GetID() == bagID and itemButton:GetID() == slotID then
      local info = C_Container.GetContainerItemInfo(bagID, slotID);
      local locked = info and info.isLocked;
      SetItemButtonDesaturated(itemButton, locked or itemButton.BGR.persistIconGrey)
    end
  end
end

function BaganatorLiveCategoryLayoutMixin:OnShow()
  FrameUtil.RegisterFrameForEvents(self, LIVE_LAYOUT_EVENTS)
  self:UpdateCooldowns()
  self:UpdateQuests()

  RegisterCategoryHighlights(self)
end

function BaganatorLiveCategoryLayoutMixin:OnHide()
  FrameUtil.UnregisterFrameForEvents(self, LIVE_LAYOUT_EVENTS)
  UnregisterCategoryHighlights(self)

  for _, button in ipairs(self.buttons) do
    if not button.isDummy then
      button:ClearNewItem()
    end
  end
end

function BaganatorLiveCategoryLayoutMixin:SetupButton(button)
  if button.setup then
    return
  end

  button.setup = true
  button:HookScript("OnClick", function(_, mouseButton)
    if not button.BGR.itemLink then
      return
    end

    if mouseButton == "LeftButton" and GetCursorInfo() == "item" then
      Baganator.CallbackRegistry:TriggerEvent("CategoryAddItemStart", button.BGR.category, button.BGR.itemID, button.BGR.itemLink, button.addedDirectly)
    end
  end)
  button:HookScript("OnDragStart", function(_)
    if GetCursorInfo() == "item" then
      Baganator.CallbackRegistry:TriggerEvent("CategoryAddItemStart", button.BGR.category, button.BGR.itemID, button.BGR.itemLink, button.addedDirectly)
    end
  end)
end

function BaganatorLiveCategoryLayoutMixin:SetupDummyButton(button)
  if button.setup then
    return
  end
  button.setup = true
  button.isDummy = true

  local function ProcessCursor()
    if GetCursorInfo() == "item" and button.dummyType ~= "empty" then
      Baganator.CallbackRegistry:TriggerEvent("CategoryAddItemEnd", button.dummyType == "add" and button.BGR.category or nil)
      ClearCursor()
    end
  end
  button:SetScript("OnClick", ProcessCursor)

  button:SetScript("OnReceiveDrag", ProcessCursor)

  button:SetScript("OnEnter", function()
    if button.label then
      GameTooltip:SetOwner(button, "ANCHOR_RIGHT")
      GameTooltip:SetText(button.label)
    end
  end)

  button:SetScript("OnLeave", function()
    GameTooltip:Hide()
  end)

  button.ModifiedIcon = button:CreateTexture(nil, "OVERLAY")
  button.ModifiedIcon:SetPoint("CENTER")
end

function BaganatorLiveCategoryLayoutMixin:ApplyDummyButtonSettings(button, cacheData)
  if button.dummyType == cacheData.dummyType then
    return
  end

  button.dummyType = cacheData.dummyType
  button.ModifiedIcon:SetDesaturated(false)
  if cacheData.dummyType == "remove" then
    button.ModifiedIcon:SetAtlas("transmog-icon-remove")
    button.ModifiedIcon:SetSize(25, 25)
  elseif cacheData.dummyType == "add" then
    button.ModifiedIcon:SetAtlas("Garr_Building-AddFollowerPlus")
    button.ModifiedIcon:SetSize(37, 37)
  elseif cacheData.dummyType == "empty" then
    button.ModifiedIcon:SetAtlas("transmog-icon-remove")
    button.ModifiedIcon:SetSize(25, 25)
    button.ModifiedIcon:SetDesaturated(true)
  end
end

function BaganatorLiveCategoryLayoutMixin:DeallocateUnusedButtons(cacheList)
  local used = {}
  local matchingSlots = {}
  for _, cacheData in ipairs(cacheList) do
    local key = Baganator.UnifiedViews.GetCategoryDataKey(cacheData)
    used[key] = (used[key] or 0) + 1
    matchingSlots[key] = matchingSlots[key] or {}
    if cacheData.slotID then
      matchingSlots[key][cacheData.bagID .. "_" .. cacheData.slotID] = cacheData.itemCount
    end
  end
  for key, list in pairs(self.buttonsByKey) do
    if not used[key] or used[key] < #list then
      for index = #list, 1, -1 do
        local button = list[index]
        -- We match by bag and slot to avoid redrawing (and breaking clicks) on
        -- existing items
        if matchingSlots[key] == nil or button.BGR.itemCount ~= matchingSlots[key][button:GetParent():GetID() .. "_" .. button:GetID()] then
          if not button.isDummy then
            if button.bagTypeIcon then -- The button may be reused by the normal view
              RestoreCategoryButtonFromEmptySlot(button)
            end
            button.addedDirectly = nil
            self.buttonPool:Release(button)
          else
            self.dummyButtonPool:Release(button)
          end
          table.remove(list, index)
        end
      end
      if #list == 0 then
        self.buttonsByKey[key] = nil
      end
      self.anyRemoved = true
    end
  end
  self.buttons = {}
end

function BaganatorLiveCategoryLayoutMixin:ShowGroup(cacheList, rowWidth, category)
  local toSet = {}
  local toResetCache = {}
  self.buttons = {}
  local itemWidgetsRefresh = self.refreshState[Baganator.Constants.RefreshReason.ItemWidgets]
  for index, cacheData in ipairs(cacheList) do
    local key = Baganator.UnifiedViews.GetCategoryDataKey(cacheData)
    local newButton
    if self.buttonsByKey[key] then
      newButton = self.buttonsByKey[key][1]
      table.remove(self.buttonsByKey[key], 1)
      if #self.buttonsByKey[key] == 0 then
        self.buttonsByKey[key] = nil
      end
      if itemWidgetsRefresh then
        table.insert(toResetCache, {newButton, cacheData})
      end
      if newButton.index ~= index then
        self.reflowRequired = true
      end
    else
      if cacheData.isDummy then
        newButton = self.dummyButtonPool:Acquire()
        newButton:UpdateTextures()
        newButton.label = cacheData.label
        self:SetupDummyButton(newButton)
      else
        newButton = self.buttonPool:Acquire()
        newButton:UpdateTextures()
        self:SetupButton(newButton)
      end
      newButton:Show()
      table.insert(toSet, {newButton, cacheData})
    end
    if cacheData.isDummy  then
      self:ApplyDummyButtonSettings(newButton, cacheData)
    elseif not self.indexFrames[cacheData.bagID] then
      local indexFrame = self.indexFramesPool:Acquire()
      indexFrame:Show()
      indexFrame:SetID(cacheData.bagID)
      self.indexFrames[cacheData.bagID] = indexFrame
    end
    newButton:SetParent(self.indexFrames[cacheData.bagID] or self)
    newButton:SetID(cacheData.slotID or 0)
    if not cacheData.isDummy then
      local itemLocation = ItemLocation:CreateFromBagAndSlot(cacheData.bagID, cacheData.slotID)
      SetItemButtonDesaturated(newButton, (C_Item.DoesItemExist(itemLocation) and C_Item.IsLocked(itemLocation)) or (newButton.BGR and newButton.BGR.persistIconGrey))
    end
    table.insert(self.buttons, newButton)
  end

  self.buttonsByKey = {}
  for index, button in ipairs(self.buttons) do
    button.index = index
    local cacheData = cacheList[index]
    local key = Baganator.UnifiedViews.GetCategoryDataKey(cacheData)
    self.buttonsByKey[key] = self.buttonsByKey[key] or {}
    table.insert(self.buttonsByKey[key], button)
  end

  if #toSet > 0 then
    self.toSet = true
    for _, details in ipairs(toSet) do
      details[1]:SetItemDetails(details[2])
      details[1].addedDirectly = details[2].addedDirectly
      if details[2].itemLink == nil then
        InitializeCategoryEmptySlot(details[1], details[2])
      elseif details[1].bagTypeIcon then
        RestoreCategoryButtonFromEmptySlot(details[1])
      end
    end
  end

  if self.refreshState[Baganator.Constants.RefreshReason.ItemTextures] then
    for _, button in ipairs(self.buttons) do
      button:UpdateTextures()
    end
  end

  if self.refreshState[Baganator.Constants.RefreshReason.Flow] then
    self.reflowRequired = true
  end

  for _, details in ipairs(toResetCache) do
    if details[1].BGR then
      Baganator.ItemButtonUtil.ResetCache(details[1], details[2])
      if details[1].UpdateNewItemGlow then
        details[1]:UpdateNewItemGlow()
      end
    end
    if details[2].itemLink == nil then
      InitializeCategoryEmptySlot(details[1], details[2])
    end
  end

  for index, button in ipairs(self.buttons) do
    button.BGR.category = category
  end

  self.refreshState = {}
end

function BaganatorLiveCategoryLayoutMixin:Flow(rowWidth, startColumn)
  if self.reflowRequired or self.toSet or self.anyRemoved or rowWidth ~= self.prevRowWidth or startColumn ~= self.prevStartColumn then
    self.toSet = false
    self.reflowRequired = false
    self.anyRemoved = false
    FlowButtonsRows(self, rowWidth, startColumn)
    self.prevRowWidth = rowWidth
    self.prevStartColumn = startColumn
  end
end

BaganatorCachedCategoryLayoutMixin = {}

function BaganatorCachedCategoryLayoutMixin:OnLoad()
  self.buttonPool = Baganator.UnifiedViews.GetCachedItemButtonPool(self)
  self.indexFramesPool = CreateFramePool("Frame", self)
  self.buttons = {}
  self.buttonsByKey = {}
  self.indexFrames = {}
  self.prevState = {}
  self.refreshState = {}
  self.SearchMonitor = CreateFrame("Frame", nil, self, "BaganatorBagSearchLayoutMonitorTemplate")
end

function BaganatorCachedCategoryLayoutMixin:UpdateRefreshState(refreshState)
  Mixin(self.refreshState, refreshState)
end

function BaganatorCachedCategoryLayoutMixin:ApplySearch(text)
  self.SearchMonitor:StartSearch(text)
end

function BaganatorCachedCategoryLayoutMixin:OnShow()
  RegisterCategoryHighlights(self)
end

function BaganatorCachedCategoryLayoutMixin:OnHide()
  UnregisterCategoryHighlights(self)
end

function BaganatorCachedCategoryLayoutMixin:Flow(width, startColumn)
  FlowButtonsRows(self, width, startColumn)
end

function BaganatorCachedCategoryLayoutMixin:ShowGroup(cacheList, rowWidth)
  self.buttonPool:ReleaseAll()
  self.buttons = {}
  for _, cacheData in ipairs(cacheList) do
    local button = self.buttonPool:Acquire()
    button:UpdateTextures()
    table.insert(self.buttons, button)
  end

  for index, button in ipairs(self.buttons) do
    button:Show()
    button:SetItemDetails(cacheList[index])
    if cacheList[index].itemLink == nil then
      InitializeCategoryEmptySlot(button, cacheList[index])
    elseif button.bagTypeIcon then
      RestoreCategoryButtonFromEmptySlot(button)
    end
  end

  self.refreshState = {}
end

BaganatorGeneralGuildLayoutMixin = {}

function BaganatorGeneralGuildLayoutMixin:OnLoad()
  self.buttonPool = Baganator.UnifiedViews.GetCachedItemButtonPool(self)
  self.buttons = {}
  self.prevState = {}
  self.SearchMonitor = CreateFrame("Frame", nil, self, "BaganatorGuildSearchLayoutMonitorTemplate")
  self.layoutType = "cached"
end

function BaganatorGeneralGuildLayoutMixin:ApplySearch(text)
  self.SearchMonitor:StartSearch(text)
end

function BaganatorGeneralGuildLayoutMixin:OnShow()
  RegisterHighlightSimilarItems(self)

  Baganator.CallbackRegistry:RegisterCallback("HighlightIdenticalItems", function(_, itemLink)
    for _, button in ipairs(self.buttons) do
      if button.BGR.itemLink == itemLink then
        button:BGRStartFlashing()
      end
    end
  end, self)
end

function BaganatorGeneralGuildLayoutMixin:OnHide()
  Baganator.CallbackRegistry:UnregisterCallback("HighlightSimilarItems", self)
  Baganator.CallbackRegistry:UnregisterCallback("HighlightIdenticalItems", self)
end

function BaganatorGeneralGuildLayoutMixin:InformSettingChanged(setting)
  if tIndexOf(ReflowSettings, setting) ~= nil then
    self.reflow = true
  elseif tIndexOf(RefreshContentSettings, setting) ~= nil then
    self.refreshContent = true
  end
end

function BaganatorGeneralGuildLayoutMixin:RequestContentRefresh()
  self.refreshContent = true
end

function BaganatorGeneralGuildLayoutMixin:RebuildLayout(rowWidth)
  self.buttons = {}
  self.buttonPool:ReleaseAll()

  for index = 1, Syndicator.Constants.MaxGuildBankTabItemSlots do
    local button = self.buttonPool:Acquire()
    button:Show()
    button:SetID(index)
    table.insert(self.buttons, button)
  end

  FlowButtonsColumns(self, rowWidth)
end

function BaganatorGeneralGuildLayoutMixin:ShowGuild(guild, tabIndex, rowWidth)
  local start = debugprofilestop()

  local guildData = Syndicator.API.GetGuild(guild)

  if #self.buttons ~= Syndicator.Constants.MaxGuildBankTabItemSlots then
    self.refreshContent = true
    self:RebuildLayout(rowWidth)
  elseif self.reflow or rowWidth ~= self.oldRowWidth then
    self.reflow = false
    FlowButtonsColumns(self, rowWidth)
  end

  if not guildData then
    return
  end

  if self.prevState.guild ~= guild or self.prevState.tabIndex ~= tabIndex then
    self.refreshContent = true
  end

  if self.refreshContent then
    self.refreshContent = false

    local tab = guildData.bank[tabIndex] and guildData.bank[tabIndex].slots or {}
    for index, cacheData in ipairs(tab) do
      local button = self.buttons[index]
      button:SetItemDetails(cacheData, tabIndex)
    end
    if #tab == 0 then
      for _, button in ipairs(self.buttons) do
        button:SetItemDetails({}, tabIndex)
      end
    end
  end

  if Baganator.Config.Get(Baganator.Config.Options.DEBUG_TIMERS) then
    print(self.layoutType .. " guild layout took", tabIndex, debugprofilestop() - start)
  end

  self.prevState = {
    guild = guild,
    tabIndex = tabIndex,
  }
end

BaganatorLiveGuildLayoutMixin = CreateFromMixins(BaganatorGeneralGuildLayoutMixin)

function BaganatorLiveGuildLayoutMixin:OnLoad()
  self.buttonPool = Baganator.UnifiedViews.GetLiveGuildItemButtonPool(self)
  self.buttons = {}
  self.prevState = {}
  self.SearchMonitor = CreateFrame("Frame", nil, self, "BaganatorGuildSearchLayoutMonitorTemplate")
  self.layoutType = "live"

  self:RegisterEvent("GUILDBANK_ITEM_LOCK_CHANGED")
end

function BaganatorLiveGuildLayoutMixin:OnEvent(eventName, ...)
  if eventName == "GUILDBANK_ITEM_LOCK_CHANGED" and self.prevState and self.prevState.guild ~= nil and self.prevState.guild ~= "" then
    self.refreshContent = true
    self:ShowGuild(self.prevState.guild, self.prevState.tabIndex, self.oldRowWidth)
    self.SearchMonitor:StartSearch(self.SearchMonitor.text)
  end
end

BaganatorSearchLayoutMonitorMixin = {}

function BaganatorSearchLayoutMonitorMixin:OnLoad()
  self.pendingItems = {}
  self.text = ""
end

function BaganatorSearchLayoutMonitorMixin:OnUpdate()
  for itemButton in pairs(self.pendingItems)do
    if not itemButton:SetItemFiltered(self.text) then
      self.pendingItems[itemButton] = nil
    end
  end
  if next(self.pendingItems) == nil then
    self:SetScript("OnUpdate", nil)
    Baganator.CallbackRegistry:TriggerEvent("SearchMonitorComplete", self.text)
  end
end

function BaganatorSearchLayoutMonitorMixin:StartSearch(text)
  local start = debugprofilestop()
  self.text = text
  self.pendingItems = {}
  for _, itemButton in ipairs(self:GetParent().buttons) do
    if itemButton:SetItemFiltered(text) then
      self.pendingItems[itemButton] = true
    end
  end
  if next(self.pendingItems) then
    self:SetScript("OnUpdate", self.OnUpdate)
  else
    Baganator.CallbackRegistry:TriggerEvent("SearchMonitorComplete", self.text)
  end
  if Baganator.Config.Get(Baganator.Config.Options.DEBUG_TIMERS) then
    print("search monitor start", debugprofilestop() - start)
  end
end

BaganatorBagSearchLayoutMonitorMixin = CreateFromMixins(BaganatorSearchLayoutMonitorMixin)

function BaganatorBagSearchLayoutMonitorMixin:GetMatches()
  local matches = {}
  for _, itemButton in ipairs(self:GetParent().buttons) do
    if itemButton.BGR and itemButton.BGR.itemID and itemButton.BGR.matchesSearch and itemButton.BGR.contextMatch ~= false then
      table.insert(matches, {
        bagID = itemButton:GetParent():GetID(),
        slotID = itemButton:GetID(),
        itemCount = itemButton.BGR.itemCount,
        itemID = itemButton.BGR.itemID,
        hasNoValue = itemButton.BGR.hasNoValue,
        isBound = itemButton.BGR.isBound,
      })
    end
  end
  return matches
end

BaganatorGuildSearchLayoutMonitorMixin = CreateFromMixins(BaganatorSearchLayoutMonitorMixin)

function BaganatorGuildSearchLayoutMonitorMixin:GetMatches()
  local matches = {}
  for _, itemButton in ipairs(self:GetParent().buttons) do
    if itemButton.BGR and itemButton.BGR.itemID and itemButton.BGR.matchesSearch and itemButton.BGR.contextMatch ~= false then
      table.insert(matches, {
        tabIndex = self:GetParent().prevState.tabIndex,
        slotID = itemButton:GetID(),
        itemCount = itemButton.BGR.itemCount,
        itemID = itemButton.BGR.itemID,
      })
    end
  end
  return matches
end

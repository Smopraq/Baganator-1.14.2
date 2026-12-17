local C_Item = BaganatorCompat.API.C_Item -- 1.14.2 port: see Compatibility\Era1142.lua

-- Follows items by GUID to know which ones are new. Same as upstream's
-- ItemViewCommon\NewItemsTracking.lua, without its event for refunds.
local NewItemsTrackingMixin = {}

function NewItemsTrackingMixin:OnLoad()
  self:RegisterEvent("BANKFRAME_OPENED")
  self:RegisterEvent("BANKFRAME_CLOSED")
  self:RegisterUnitEvent("UNIT_INVENTORY_CHANGED", "player")
  self:RegisterEvent("PLAYER_ENTERING_WORLD")

  self.firstStart = true
  self.seenInventoryChanged = false
  self.startupCooldown = false
  self.timeout = Baganator.Config.Get(Baganator.Config.Options.RECENT_TIMEOUT)
  self.includeOwned = Baganator.Config.Get(Baganator.Config.Options.RECENT_INCLUDE_OWNED)

  Baganator.CallbackRegistry:RegisterCallback("SettingChanged", function(_, settingName)
    if settingName == Baganator.Config.Options.RECENT_TIMEOUT then
      self.timeout = Baganator.Config.Get(Baganator.Config.Options.RECENT_TIMEOUT)
    elseif settingName == Baganator.Config.Options.RECENT_INCLUDE_OWNED then
      self.includeOwned = Baganator.Config.Get(Baganator.Config.Options.RECENT_INCLUDE_OWNED)
    end
  end)

  -- New items, for the glow
  self.recentByContainer = {}

  -- New items, for the Recent category
  self.recentTimeout = {}
  self.recentByContainerTimeout = {}

  self.seenGUIDs = {}

  self.guidsByContainer = {}
  self.guidsEquipped = {}

  for _, bagID in ipairs(Syndicator.Constants.AllBagIndexes) do
    self.recentByContainer[bagID] = {}
    self.recentByContainerTimeout[bagID] = {}
  end

  local function ScanBagData(bagID, bagData)
    local containerGuids = {}
    for slotID = 1, #bagData do
      local location = ItemLocation:CreateFromBagAndSlot(bagID, slotID)
      self.recentByContainerTimeout[bagID][slotID] = nil
      local guid = bagData[slotID].itemID and C_Item.DoesItemExist(location) and C_Item.GetItemGUID(location)
      if guid then
        containerGuids[slotID] = guid
        if self.recentTimeout[guid] then
          -- Move bag item marker to reflect new item position
          local timeout = self.recentTimeout[guid]
          timeout.bagID, timeout.slotID = bagID, slotID
          self.recentByContainerTimeout[bagID][slotID] = guid
        end
        if self.recentByContainer[bagID][slotID] ~= guid then
          self.recentByContainer[bagID][slotID] = nil
        end
      else
        self.recentByContainer[bagID][slotID] = nil
        containerGuids[slotID] = -1
      end
    end
    self.guidsByContainer[bagID] = containerGuids
    if self.bankOpen and not self.includeOwned then -- Items from the bank never count as new
      for _, guid in ipairs(containerGuids) do
        self.seenGUIDs[guid] = true
      end
    end
  end

  Syndicator.CallbackRegistry:RegisterCallback("BagCacheUpdate", function(_, character, updatedBags)
    local characterData = Syndicator.API.GetCharacter(character)
    for bagID in pairs(updatedBags.bags) do
      local bagIndex = tIndexOf(Syndicator.Constants.AllBagIndexes, bagID)
      ScanBagData(bagID, characterData.bags[bagIndex])
    end
    if self.firstStart then
      if not self.startupCooldown and self.seenInventoryChanged then
        self.startupCooldown = true
        -- Cooldown for further "first start" events to fire on login
        C_Timer.After(5, function()
          self.firstStart = false
        end)
      end
      for _, containerGuids in pairs(self.guidsByContainer) do
        for _, guid in ipairs(containerGuids) do
          self.seenGUIDs[guid] = true
        end
      end
      for guid in pairs(self.guidsEquipped) do
        self.seenGUIDs[guid] = true
      end
    end
    -- The backpack updates after this, so it always has the current new items
    Baganator.CallbackRegistry:TriggerEvent("BagCacheAfterNewItemsUpdate", character, updatedBags)
  end)

  Syndicator.CallbackRegistry:RegisterCallback("EquippedCacheUpdate", function(_, character)
    if self.includeOwned then
      return
    end
    local characterData = Syndicator.API.GetCharacter(character)
    for slot = 1, #characterData.equipped do
      local location = ItemLocation:CreateFromEquipmentSlot(slot - Syndicator.Constants.EquippedInventorySlotOffset)
      if characterData.equipped[slot].itemID and C_Item.DoesItemExist(location) then
        local guid = C_Item.GetItemGUID(location)
        if guid then
          self.guidsEquipped[guid] = true
        end
      end
    end
  end)
end

function NewItemsTrackingMixin:OnEvent(eventName, ...)
  if eventName == "BANKFRAME_OPENED" or eventName == "BANKFRAME_CLOSED" then
    self.bankOpen = eventName == "BANKFRAME_OPENED"
  elseif eventName == "UNIT_INVENTORY_CHANGED" then
    self:UnregisterEvent("PLAYER_ENTERING_WORLD")
    self:UnregisterEvent("UNIT_INVENTORY_CHANGED")
    self.seenInventoryChanged = true
  elseif eventName == "PLAYER_ENTERING_WORLD" then
    self:UnregisterEvent("PLAYER_ENTERING_WORLD")
    local _, isReload = ...
    self.seenInventoryChanged = self.seenInventoryChanged or isReload
    if self.seenInventoryChanged then
      self:UnregisterEvent("UNIT_INVENTORY_CHANGED")
    end
  end
end

-- Compare previous set of seen items to the current items to determine which
-- are new
function NewItemsTrackingMixin:ImportNewItems(timeout)
  local newSeenGUIDs = {}
  for bagID, containerGuids in pairs(self.guidsByContainer) do
    for slotID, guid in ipairs(containerGuids) do
      if guid == -1 then
        self.recentByContainer[bagID][slotID] = nil
        self.recentByContainerTimeout[bagID][slotID] = nil
      elseif not self.seenGUIDs[guid] then
        self.recentByContainer[bagID][slotID] = guid
        if timeout then
          self.recentTimeout[guid] = {time = GetTime(), bagID = bagID, slotID = slotID}
          self.recentByContainerTimeout[bagID][slotID] = guid
        end
      end
      newSeenGUIDs[guid] = true
    end
  end

  for guid in pairs(self.guidsEquipped) do
    newSeenGUIDs[guid] = true
  end

  self.seenGUIDs = newSeenGUIDs
end

-- Update any recents on a timeout
function NewItemsTrackingMixin:ClearNewItemsForTimeout()
  local anyChanges = false
  local time = GetTime()
  for guid, details in pairs(self.recentTimeout) do
    if not self.seenGUIDs[guid] or (self.timeout >= 0 and time - details.time >= self.timeout) then
      anyChanges = true
      self.recentTimeout[guid] = nil
      if self.recentByContainerTimeout[details.bagID][details.slotID] == guid then
        self.recentByContainerTimeout[details.bagID][details.slotID] = nil
      end
    end
  end

  return anyChanges
end

function NewItemsTrackingMixin:ForceClearNewItemsForTimeout()
  local any = next(self.recentTimeout) ~= nil
  for guid, details in pairs(self.recentTimeout) do
    self.recentTimeout[guid] = nil
    self.recentByContainerTimeout[details.bagID][details.slotID] = nil
  end
  if any then
    Baganator.CallbackRegistry:TriggerEvent("ForceClearedNewItems")
  end
end

function NewItemsTrackingMixin:IsNewItem(bagID, slotID)
  return self.recentByContainer[bagID] ~= nil and self.recentByContainer[bagID][slotID] ~= nil
end

function NewItemsTrackingMixin:IsNewItemTimeout(bagID, slotID)
  return self.recentByContainerTimeout[bagID] ~= nil and self.recentByContainerTimeout[bagID][slotID] ~= nil
end

-- Mark a given item as no longer new
function NewItemsTrackingMixin:ClearNewItem(bagID, slotID)
  if self.recentByContainer[bagID] then
    self.recentByContainer[bagID][slotID] = nil
  end
end

-- Mark a given item as no longer new for timeout tracking
function NewItemsTrackingMixin:ClearNewItemTimeout(bagID, slotID)
  if self.recentByContainerTimeout[bagID] then
    local guid = self.recentByContainerTimeout[bagID][slotID]
    if guid then
      self.recentTimeout[guid] = nil
      self.recentByContainerTimeout[bagID][slotID] = nil
    end
  end
end

function NewItemsTrackingMixin:MarkNewItemTimeout(bagID, slotID, guid)
  if not self.recentByContainerTimeout[bagID] then -- Ignore bank/etc. items
    return
  end
  self.recentTimeout[guid] = {time = GetTime(), bagID = bagID, slotID = slotID}
  self.recentByContainerTimeout[bagID][slotID] = guid
end

function Baganator.UnifiedViews.InitializeNewItems()
  Baganator.NewItems = CreateFrame("Frame")
  Mixin(Baganator.NewItems, NewItemsTrackingMixin)
  Baganator.NewItems:OnLoad()
  Baganator.NewItems:SetScript("OnEvent", Baganator.NewItems.OnEvent)
end

local C_Container, C_Item, Enum, C_PlayerInteractionManager = BaganatorCompat.API.C_Container, BaganatorCompat.API.C_Item, BaganatorCompat.API.Enum, BaganatorCompat.API.C_PlayerInteractionManager -- 1.14.2 port: see Compatibility\Era1142.lua
Baganator.CategoryViews.Utilities = {}

-- Gets a table describing an item to be used in custom category's list of added
-- items
function Baganator.CategoryViews.Utilities.GetAddedItemData(itemID, itemLink)
  local petID = tonumber((itemLink:match("battlepet:(%d+)")))

  if petID then
    return "p:" .. petID
  else
    return "i:" .. itemID
  end
end

-- Identify the kind of bag a slot is in, so that empty slots and stacks in
-- special bags are shown separately
local function GetBagType(bagID, itemID)
  local _, classID, subClassID
  if itemID then
    _, _, _, _, _, classID, subClassID = GetItemInfoInstant(itemID)
  end
  if classID ~= nil and classID == Enum.ItemClass.Quiver then
    return "quiver"
  elseif subClassID and Baganator.CategoryViews.Constants.ContainerKeyToInfo[subClassID] then
    return subClassID
  elseif bagID == Enum.BagIndex.Keyring then
    return "keyring"
  else
    return 0 -- regular bag
  end
end

function Baganator.CategoryViews.Utilities.GetBagTypes(characterData, section, indexes, offset)
  offset = offset or 0

  local result = {}
  local containerInfo = characterData.containerInfo and characterData.containerInfo[section] or {}

  for index, bagID in ipairs(indexes) do
    local details = containerInfo[index + offset]
    local itemID = details and details.itemID

    table.insert(result, GetBagType(bagID, itemID))
  end
  return result
end

function Baganator.CategoryViews.Utilities.GetAddButtonsState()
  return Baganator.Config.Get(Baganator.Config.Options.ADD_TO_CATEGORY_BUTTONS) == "drag" or (
    Baganator.Config.Get(Baganator.Config.Options.ADD_TO_CATEGORY_BUTTONS) == "drag+alt" and IsAltKeyDown()
  )
end

function Baganator.CategoryViews.Utilities.GetMinWidth(rowWidth)
  local iconPadding, iconSize = Baganator.UnifiedViews.GetPaddingAndSize()
  return math.min(350, rowWidth * (iconSize + iconPadding) - iconPadding)
end

-- Run a method on the closest parent that has it
function Baganator.CategoryViews.Utilities.CallOnAncestor(frame, method, ...)
  local ancestor = frame:GetParent()
  while ancestor do
    if ancestor[method] then
      return ancestor[method](ancestor, ...)
    end
    ancestor = ancestor:GetParent()
  end
end

-- Limits the work done in one go, the rest is continued in the next frame
do
  local lastEntryTime = 0
  function Baganator.CategoryViews.Utilities.ReportEntry()
    lastEntryTime = debugprofilestop()
  end
  function Baganator.CategoryViews.Utilities.CheckTimeout()
    return debugprofilestop() - lastEntryTime > 100 -- milliseconds
  end
end

-- 1.14.2 port: item data may never arrive, for example for items the client
-- doesn't know. Waiting stops after a few seconds so that the view still shows,
-- and is updated if the data arrives later.
do
  local TIMEOUT = 3
  local stalled = {}
  local lateFrame = CreateFrame("Frame")
  lateFrame:SetScript("OnEvent", function(_, _, itemID, success)
    if success and stalled[itemID] == "missing" then
      stalled[itemID] = nil
      Baganator.CallbackRegistry:TriggerEvent("ContentRefreshRequired")
    end
  end)

  local function GetState(itemID)
    return C_Item.IsItemDataCachedByID(itemID) and "cached" or "missing"
  end

  function Baganator.CategoryViews.Utilities.ShouldStopWaiting(itemID, waitingSince)
    local state = GetState(itemID)
    if stalled[itemID] == state then
      return true
    elseif GetTime() - waitingSince > TIMEOUT then
      stalled[itemID] = state
      lateFrame:RegisterEvent("ITEM_DATA_LOAD_RESULT")
      return true
    end
    return false
  end

  local pendingItems = {}
  local itemFrame = CreateFrame("Frame")
  local elapsedSinceRequest = 0

  local function Finish(itemID)
    local callbacks = pendingItems[itemID]
    pendingItems[itemID] = nil
    Baganator.CategoryViews.Utilities.ReportEntry()
    for _, callback in ipairs(callbacks.list) do
      callback()
    end
  end

  itemFrame:SetScript("OnEvent", function(_, _, itemID)
    if pendingItems[itemID] ~= nil and C_Item.IsItemDataCachedByID(itemID) then
      Finish(itemID)
    end
  end)

  local function OnUpdate(_, elapsed)
    elapsedSinceRequest = elapsedSinceRequest + elapsed
    if elapsedSinceRequest > 0.4 then
      elapsedSinceRequest = 0
      for _, itemID in ipairs(BaganatorCompat.API.GetKeysArray(pendingItems)) do
        if Baganator.CategoryViews.Utilities.ShouldStopWaiting(itemID, pendingItems[itemID].since) then
          Finish(itemID)
        else
          C_Item.RequestLoadItemDataByID(itemID)
        end
      end
    end

    if next(pendingItems) == nil then
      itemFrame:SetScript("OnUpdate", nil)
      itemFrame:UnregisterEvent("ITEM_DATA_LOAD_RESULT")
    end
  end

  -- callback runs when the data is ready, or when waiting for it is given up
  function Baganator.CategoryViews.Utilities.LoadItemData(itemID, callback)
    if stalled[itemID] == "missing" and not C_Item.IsItemDataCachedByID(itemID) then
      C_Item.RequestLoadItemDataByID(itemID)
      callback()
      return
    end
    pendingItems[itemID] = pendingItems[itemID] or {list = {}, since = GetTime()}
    table.insert(pendingItems[itemID].list, callback)
    itemFrame:RegisterEvent("ITEM_DATA_LOAD_RESULT")
    itemFrame:SetScript("OnUpdate", OnUpdate)
    C_Item.RequestLoadItemDataByID(itemID)
  end
end

do
  local possibleChargePatterns = {
    "^" .. ITEM_SPELL_CHARGES_NONE .. "$",
  }

  local escapeSequence = ITEM_SPELL_CHARGES:match("|4([^;]*);")

  if escapeSequence then
    for _, part in ipairs({ strsplit(":", escapeSequence) }) do
      table.insert(possibleChargePatterns, "^" .. (ITEM_SPELL_CHARGES:gsub("%%d", "%%d%+"):gsub("|4[^;]*;", part)) .. "$")
    end
  else
    table.insert(possibleChargePatterns, "^" .. (ITEM_SPELL_CHARGES:gsub("%%d", "%%d%+")) .. "$")
  end

  function Baganator.CategoryViews.Utilities.GetChargesLine(tooltipInfo)
    for _, line in ipairs(tooltipInfo.lines) do
      for _, p in ipairs(possibleChargePatterns) do
        if line.leftText and line.leftText:match(p) then
          return line.leftText
        end
      end
    end
    return nil
  end
end

do
  local cachedCharges = {}

  -- Returns nil while item or spell data is loading
  function Baganator.CategoryViews.Utilities.IsAuctionable(details)
    if not C_Item.IsItemDataCachedByID(details.itemID) then
      C_Item.RequestLoadItemDataByID(details.itemID)
      return nil
    end

    local currentDurability, maxDurability = C_Container.GetContainerItemDurability(details.itemLocation:GetBagAndSlot())

    if C_Item.IsBound(details.itemLocation) or currentDurability ~= maxDurability then
      return false
    end

    -- Items with charges can only be sold with all charges left
    local _, spellID = GetItemSpell(details.itemID)
    if spellID and select(6, GetItemInfoInstant(details.itemID)) == Enum.ItemClass.Consumable then
      if not C_Spell.IsSpellDataCached(spellID) then
        C_Spell.RequestLoadSpellData(spellID)
        return nil
      end

      if not cachedCharges[details.itemID] then
        cachedCharges[details.itemID] = Baganator.CategoryViews.Utilities.GetChargesLine(Syndicator.Search.DumpClassicTooltip(function(tooltip)
          tooltip:SetHyperlink("item:" .. details.itemID)
        end)) or ""
      end

      local fullCharges = cachedCharges[details.itemID]
      if fullCharges ~= "" then
        details.tooltipInfoSpell = details.tooltipInfoSpell or details.tooltipGetter()
        for _, line in ipairs(details.tooltipInfoSpell.lines) do
          if line.leftText == fullCharges then
            return true
          end
        end
        return false
      end
    end

    return true
  end
end

function Baganator.CategoryViews.Utilities.IsAtMerchant()
  return C_PlayerInteractionManager.IsInteractingWithNpcOfType(Enum.PlayerInteractionType.Merchant)
end

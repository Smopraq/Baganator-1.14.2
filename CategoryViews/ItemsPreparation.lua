local C_Item, Enum = BaganatorCompat.API.C_Item, BaganatorCompat.API.Enum -- 1.14.2 port: see Compatibility\Era1142.lua
BaganatorCategoryViewsItemsPreparationMixin = {}

function BaganatorCategoryViewsItemsPreparationMixin:OnLoad()
  self:ResetCaches()
end

function BaganatorCategoryViewsItemsPreparationMixin:ResetCaches()
  self.seenData = {}
end

function BaganatorCategoryViewsItemsPreparationMixin:PrepareItems(everything, callback)
  -- Ensure junk plugins calculate correctly
  local waiting = 0
  local loopComplete = false
  local processedKey = {}

  local isReversed = Baganator.Config.Get(Baganator.Config.Options.SORT_START_AT_BOTTOM)
  local projectile = Enum.ItemClass.Projectile
  local potion = Enum.ItemClass.Consumable

  for index, item in ipairs(everything) do
    local key = item.key
    item.index = index
    local seen = self.seenData[key]
    if not processedKey[key] then
      if not seen then
        seen = CopyTable(item)
        Syndicator.Search.GetClassSubClass(seen)
        Baganator.Sorting.AddSortKeys({seen})
        if seen.classID ~= -1 and seen.isJunkGetter then
          if not C_Item.IsItemDataCachedByID(seen.itemID) then
            if GetItemInfoInstant(seen.itemID) ~= nil then
              waiting = waiting + 1
              Baganator.CategoryViews.Utilities.LoadItemData(seen.itemID, function()
                waiting = waiting - 1
                seen.isJunk = seen.isJunkGetter()
                if waiting == 0 and loopComplete then
                  callback()
                end
              end)
            end
          else
            seen.isJunk = seen.isJunkGetter()
          end
        end
        self.seenData[key] = seen
      end
      seen.setInfo = item.setInfo
      setmetatable(item, {__index = seen, __newindex = seen})
      processedKey[key] = true
    else
      setmetatable(item, {__index = seen, __newindex = seen})
    end

    -- Needs to be set here as the later code will ensure fields are shared,
    -- when invertedItemCount shouldn't be
    -- Special case for ammo and potions to ensure smallest stacks used first
    if (item.classID == projectile or item.classID == potion) and not isReversed then
      rawset(item, "invertedItemCount", item.itemCount)
    else
      rawset(item, "invertedItemCount", -item.itemCount)
    end
  end

  loopComplete = true
  if waiting == 0 then
    callback()
  end
end

function BaganatorCategoryViewsItemsPreparationMixin:CleanItems(everything)
  for _, item in ipairs(everything) do
    setmetatable(item, nil)
  end
end

local C_Item = BaganatorCompat.API.C_Item -- 1.14.2 port: see Compatibility\Era1142.lua
local _, addonTable = ...

-- Names of all the sets, in the order supplied by the set addons
function Baganator.UnifiedViews.GetEquipmentSetNames()
  local names, seen = {}, {}
  for _, source in ipairs(addonTable.ItemSetSources) do
    if source.getAllSetNames then
      for _, name in ipairs(source.getAllSetNames()) do
        if not seen[name] then
          seen[name] = true
          table.insert(names, name)
        end
      end
    end
  end
  return names
end

function Baganator.UnifiedViews.GetEquipmentSetInfo(location, itemLink)
  local guid = C_Item.DoesItemExist(location) and C_Item.GetItemGUID(location) or nil

  local results = {}
  for _, source in ipairs(addonTable.ItemSetSources) do
    local new = source.getter(location, guid, itemLink)
    if new and #new > 0 then
      tAppendAll(results, new)
    end
  end

  if #results > 0 then
    return results
  else
    return nil
  end
end

local C_Item = BaganatorCompat.API.C_Item -- 1.14.2 port: see Compatibility\Era1142.lua
BaganatorCategoryViewsCategorySortMixin = {}

function BaganatorCategoryViewsCategorySortMixin:Cancel()
  self:SetScript("OnUpdate", nil)
end

function BaganatorCategoryViewsCategorySortMixin:OnHide()
  self:Cancel()
end

function BaganatorCategoryViewsCategorySortMixin:ApplySorts(composed, callback)
  self.start = debugprofilestop()
  self.callback = callback
  self.composedDetails = composed.details
  self.sortPending = {}
  self.waitingSince = GetTime()
  for index, details in ipairs(composed.details) do
    if details.results and #details.results > 0 then
      self.sortPending[index] = true
    end
  end

  self.sortMethod = Baganator.Config.Get("category_sort_method")

  self:SortResults()
end

function BaganatorCategoryViewsCategorySortMixin:SortResults()
  if Baganator.CategoryViews.Utilities.CheckTimeout() then
    self:SetScript("OnUpdate", function()
      Baganator.CategoryViews.Utilities.ReportEntry()
      self:SortResults()
    end)
    return
  end

  local incomplete
  for index in pairs(self.sortPending) do
    self.composedDetails[index].results, incomplete = Baganator.Sorting.OrderOneListOffline(self.composedDetails[index].results, self.sortMethod)
    if incomplete then
      -- Missing names and item levels of items whose data never arrives
      for _, item in ipairs(self.composedDetails[index].results) do
        if not C_Item.IsItemDataCachedByID(item.itemID) and Baganator.CategoryViews.Utilities.ShouldStopWaiting(item.itemID, self.waitingSince) then
          item.itemName = ""
          item.itemLevel = -1
        end
      end
    else
      self.sortPending[index] = nil
    end
    if Baganator.CategoryViews.Utilities.CheckTimeout() then
      self:SetScript("OnUpdate", function()
        Baganator.CategoryViews.Utilities.ReportEntry()
        self:SortResults()
      end)
      return
    end
  end

  if next(self.sortPending) == nil then
    self:SetScript("OnUpdate", nil)
    if Baganator.Config.Get(Baganator.Config.Options.DEBUG_TIMERS) then
      print("sort took", debugprofilestop() - self.start)
    end
    self.callback()
  else
    self:SetScript("OnUpdate", function()
      Baganator.CategoryViews.Utilities.ReportEntry()
      self:SortResults()
    end)
  end
end

local CallOnAncestor = Baganator.CategoryViews.Utilities.CallOnAncestor

BaganatorCategoryViewsCategoryButtonMixin = {}

function BaganatorCategoryViewsCategoryButtonMixin:OnLoad()
  self:GetFontString():SetJustifyH("LEFT")
  self:GetFontString():SetMaxLines(1) -- 1.14.2 port: in place of SetWordWrap(false)
  self:GetFontString():SetPoint("LEFT")
  self:GetFontString():SetPoint("RIGHT")
  self:RegisterForClicks("AnyUp")
end

function BaganatorCategoryViewsCategoryButtonMixin:Resize()
  Baganator.Skins.ColorLabel(self)
  self:SetSize(self:GetFontString():GetUnboundedStringWidth(), self:GetFontString():GetLineHeight())
end

function BaganatorCategoryViewsCategoryButtonMixin:OnClick(button)
  if button == "RightButton" and self.sourceKey then
    CallOnAncestor(self, "TransferCategory", self.sourceKey)
  elseif button == "LeftButton" and self.source == Baganator.CategoryViews.Constants.RecentItemsCategory then
    Baganator.NewItems:ForceClearNewItemsForTimeout()
  end
end

function BaganatorCategoryViewsCategoryButtonMixin:OnEnter()
  local transferActive = CallOnAncestor(self, "IsTransferActive")
  local isRecent = self.source == Baganator.CategoryViews.Constants.RecentItemsCategory
  if self:GetFontString():IsTruncated() or transferActive or isRecent then
    GameTooltip:SetOwner(self, "ANCHOR_TOPLEFT")
    GameTooltip:SetText(self:GetText())
    if isRecent then
      GameTooltip:AddLine(GREEN_FONT_COLOR:WrapTextInColorCode(BAGANATOR_L_CLICK_TO_CLEAR_RECENT))
    end
    if transferActive then
      if Baganator.CategoryViews.Utilities.IsAtMerchant() then
        GameTooltip:AddLine(GREEN_FONT_COLOR:WrapTextInColorCode(BAGANATOR_L_RIGHT_CLICK_TO_VENDOR_12))
        SetCursor("BUY_CURSOR")
      else
        GameTooltip:AddLine(GREEN_FONT_COLOR:WrapTextInColorCode(BAGANATOR_L_RIGHT_CLICK_TO_TRANSFER))
      end
    end
    GameTooltip:Show()
  end
end

function BaganatorCategoryViewsCategoryButtonMixin:OnLeave()
  GameTooltip:Hide()
  ResetCursor()
end

BaganatorCategoryViewsSectionButtonMixin = {}

BaganatorCategoryViewsSectionButtonMixin.OnEnter = BaganatorCategoryViewsCategoryButtonMixin.OnEnter
BaganatorCategoryViewsSectionButtonMixin.OnLeave = BaganatorCategoryViewsCategoryButtonMixin.OnLeave

function BaganatorCategoryViewsSectionButtonMixin:OnLoad()
  self:GetFontString():ClearAllPoints()
  self:GetFontString():SetPoint("LEFT", 20, 0)
  self:GetFontString():SetPoint("RIGHT")
  self:GetFontString():SetJustifyH("LEFT")
  self:GetFontString():SetMaxLines(1)
  self:RegisterForClicks("RightButtonUp", "LeftButtonUp")
end

function BaganatorCategoryViewsSectionButtonMixin:SetExpanded()
  self.arrow:SetRotation(-math.pi/2) -- The arrow texture points to the right
  self.collapsed = false
  Baganator.Skins.ColorLabel(self)
end

function BaganatorCategoryViewsSectionButtonMixin:SetCollapsed()
  self.arrow:SetRotation(0)
  self.collapsed = true
  Baganator.Skins.ColorLabel(self)
end

function BaganatorCategoryViewsSectionButtonMixin:OnClick(mouseButton)
  if mouseButton == "LeftButton" then
    local sectionToggled = CopyTable(Baganator.Config.Get(Baganator.Config.Options.CATEGORY_SECTION_TOGGLED))
    sectionToggled[self.source] = not sectionToggled[self.source]
    if IsShiftKeyDown() then -- Expand/collapse all children if Shift+Clicked
      local displayOrder = Baganator.Config.Get(Baganator.Config.Options.CATEGORY_DISPLAY_ORDER)
      local level = 0
      for i = tIndexOf(displayOrder, "_" .. self.source) + 1, #displayOrder do
        local entry = displayOrder[i]
        if entry == Baganator.CategoryViews.Constants.SectionEnd then
          level = level - 1
          if level < 0 then
            break
          end
        else
          local sectionSource = entry:match("^_(.*)")
          if sectionSource then
            level = level + 1
            sectionToggled[sectionSource] = sectionToggled[self.source]
          end
        end
      end
    end
    Baganator.Config.Set(Baganator.Config.Options.CATEGORY_SECTION_TOGGLED, sectionToggled)
  elseif mouseButton == "RightButton" then
    local tree = CopyTable(self.section)
    table.insert(tree, self.source)
    CallOnAncestor(self, "TransferSection", tree)
  end
end

function BaganatorCategoryViewsSectionButtonMixin:OnShow()
  self:CheckResults(self.lastText or "")
  Baganator.CallbackRegistry:RegisterCallback("SearchMonitorComplete", self.CheckResults, self)
end

function BaganatorCategoryViewsSectionButtonMixin:OnHide()
  Baganator.CallbackRegistry:UnregisterCallback("SearchMonitorComplete", self)
  self.fadeAnimation:Stop()
end

-- Flash the header of a collapsed section that has items matching the search
function BaganatorCategoryViewsSectionButtonMixin:CheckResults(text)
  self.fadeAnimation:Stop()
  self.lastText = text
  if text == "" or not self.collapsed then
    return
  end
  for _, layout in ipairs(CallOnAncestor(self, "GetActiveLayouts") or {}) do
    if layout.type == "category" and layout.section[#self.section + 1] == self.source then
      local rootMatch = true
      for index = 1, #self.section do
        rootMatch = layout.section[index] == self.section[index]
        if not rootMatch then
          break
        end
      end
      if rootMatch then
        for _, button in ipairs(layout.buttons) do
          if button.BGR and button.BGR.matchesSearch and button.BGR.contextMatch ~= false then
            self.fadeAnimation:Play()
            return
          end
        end
      end
    end
  end
end

-- 1.14.2 port: the Categories tab of the options. Left the order of the
-- categories, right the general category settings, or the editor of the entry
-- selected on the left.
local CD = Baganator.CustomiseDialog
local Layout = CD.Layout
local Options = Baganator.Config.Options

StaticPopupDialogs["Baganator.EnableCategoryMode"] = {
  text = BAGANATOR_L_ENABLE_CATEGORY_MODE_WARNING,
  button1 = ENABLE,
  button2 = CANCEL,
  OnAccept = function()
    Baganator.Config.MultiSet({
      [Options.BAG_VIEW_TYPE] = "category",
      [Options.BANK_VIEW_TYPE] = "category",
    })
  end,
  timeout = 0,
  hideOnEscape = 1,
}

local function GetViewTypeOption(option)
  return {
    type = "dropdown",
    option = option,
    entries = {BAGANATOR_L_SINGLE_BAG, BAGANATOR_L_CATEGORY_GROUPS},
    values = {"single", "category"},
  }
end

function BaganatorCustomiseDialogMixin:SetupCategoriesOptions()
  Layout.GetTab(self, BAGANATOR_L_CATEGORIES)

  local frame = Layout.GetWrapperFrame(self)

  local general = CreateFrame("Frame", nil, frame)
  general:SetPoint("TOPLEFT", frame, "TOP", 5, 0)
  general:SetPoint("BOTTOMRIGHT", -12, 12)

  local cards = {
    Layout.GenerateCard(general, BAGANATOR_L_BAG_VIEW_TYPE, {GetViewTypeOption(Options.BAG_VIEW_TYPE)}),
    Layout.GenerateCard(general, BAGANATOR_L_BANK_VIEW_TYPE, {GetViewTypeOption(Options.BANK_VIEW_TYPE)}),
    Layout.GenerateCard(general, BAGANATOR_L_CATEGORY_SORT_METHOD, {{
      type = "dropdown",
      option = Options.CATEGORY_SORT_METHOD,
      entries = {BAGANATOR_L_ITEM_TYPE_ENHANCED, BAGANATOR_L_ITEM_QUALITY_ENHANCED, BAGANATOR_L_ITEM_TYPE_BASIC, BAGANATOR_L_ITEM_QUALITY_BASIC},
      values = {"type", "quality", "type-legacy", "quality-legacy"},
    }}),
    Layout.GenerateCard(general, BAGANATOR_L_SHOW_ADD_BUTTONS, {{
      type = "dropdown",
      option = Options.ADD_TO_CATEGORY_BUTTONS,
      entries = {BAGANATOR_L_DRAGGING, BAGANATOR_L_DRAGGING_THEN_ALT, BAGANATOR_L_NEVER},
      values = {"drag", "drag+alt", "never"},
    }}),
    Layout.GenerateCard(general, DISPLAY, {
      {
        type = "slider",
        min = 0,
        max = 200,
        scale = 100,
        valuePattern = BAGANATOR_L_CATEGORY_SPACING .. " %s%%",
        option = Options.CATEGORY_HORIZONTAL_SPACING,
      },
      {
        type = "checkbox",
        text = BAGANATOR_L_GROUP_IDENTICAL_ITEMS,
        option = Options.CATEGORY_ITEM_GROUPING,
      },
    }),
  }
  local top = 0
  for _, card in ipairs(cards) do
    card:SetPoint("TOPLEFT", 0, -top)
    card:SetPoint("TOPRIGHT", 0, -top)
    top = top + card:GetHeight() + Layout.GAP
  end

  local organiser, editor
  local function Select(source, index)
    organiser:SetSelected(source, index)
    editor:Edit(source, index)
    general:SetShown(source == nil)
  end

  organiser = CD.GetCategoriesOrganiser(frame, Select)
  organiser:SetPoint("TOPLEFT", 12, 0)
  organiser:SetPoint("BOTTOMRIGHT", frame, "BOTTOM", -5, 12)

  editor = CD.GetCategoryEditor(frame, function() Select(nil) end)
  editor:SetAllPoints(general)

  local function Update()
    local source = editor.source
    if source and CD.GetCategoryLabel(source) == nil then
      editor.source = nil
      Select(nil)
    elseif source then
      editor:Update()
    end
    organiser:Update()
  end

  local updateFor = {
    [Options.CATEGORY_DISPLAY_ORDER] = true,
    [Options.CUSTOM_CATEGORIES] = true,
    [Options.CATEGORY_MODIFICATIONS] = true,
    [Options.CATEGORY_SECTIONS] = true,
    [Options.CATEGORY_HIDDEN] = true,
    [Options.CATEGORY_GROUP_EMPTY_SLOTS] = true,
    [Options.BAG_VIEW_TYPE] = true,
    [Options.BANK_VIEW_TYPE] = true,
  }
  Baganator.CallbackRegistry:RegisterCallback("SettingChanged", function(_, settingName)
    if not frame:IsVisible() then
      return
    end
    if updateFor[settingName] then
      Update()
      Layout.RefreshCards(unpack(cards))
    end
    if tIndexOf(Baganator.CategoryViews.Constants.RedisplaySettings, settingName) ~= nil and
      Baganator.Config.Get(Options.BAG_VIEW_TYPE) ~= "category" and Baganator.Config.Get(Options.BANK_VIEW_TYPE) ~= "category" then
      StaticPopup_Show("Baganator.EnableCategoryMode")
    end
  end)

  frame:SetScript("OnShow", function()
    Select(nil)
    Update()
    Layout.RefreshCards(unpack(cards))
  end)
  frame:SetScript("OnHide", function()
    Select(nil)
  end)

  frame.organiser, frame.editor = organiser, editor
  self.CategoriesPage = frame
end

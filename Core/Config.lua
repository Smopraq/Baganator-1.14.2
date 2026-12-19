Baganator.Config = {}

Baganator.Config.Options = {
  BAG_VIEW_WIDTH = "bag_view_width",
  BANK_VIEW_WIDTH = "bank_view_width",
  GUILD_VIEW_WIDTH = "guild_view_width",
  BAG_ICON_SIZE = "bag_icon_size",
  LOCK_FRAMES = "lock_frames",
  CURRENT_SKIN = "current_skin",
  SHOW_REAGENTS = "show_reagents",
  HIDE_SPECIAL_CONTAINER = "hide_special_container",
  SHOW_SORT_BUTTON = "show_sort_button_2",
  SHOW_TRANSFER_BUTTON = "show_transfer_button",
  SHOW_GUILD_BANK_BUTTON = "show_guild_bank_button",
  SORT_METHOD = "sort_method",
  REVERSE_GROUPS_SORT_ORDER = "reverse_groups_sort_order",
  SORT_START_AT_BOTTOM = "sort_start_at_bottom",
  SORT_IGNORE_SLOTS_AT_END = "sort_ignore_slots_at_end",
  SORT_IGNORE_BAG_SLOTS_COUNT = "sort_ignore_slots_count_2",
  SORT_IGNORE_BANK_SLOTS_COUNT = "sort_ignore_bank_slots_count",
  SHOW_RECENTS_TABS = "show_recents_tabs_main_view",
  AUTO_SORT_ON_OPEN = "auto_sort_on_open",
  BAG_EMPTY_SPACE_AT_TOP = "bag_empty_space_at_top",
  LAYOUT = "layout",
  ITEM_BORDERS = "item_borders",
  LOOK_APPLIED = "look_applied",
  SHOW_SEARCH_BOX = "show_search_box",
  SAVED_SEARCHES = "saved_searches",
  SHOW_CHARACTER_RACE_ICONS = "show_character_race_icons",

  RECENT_CHARACTERS_MAIN_VIEW = "recent_characters_main_view",

  INVERTED_BAG_SHORTCUTS = "inverted_bag_shortcuts",
  SHOW_INVENTORY_TOOLTIPS = "show_inventory_tooltips",
  SHOW_GUILD_BANKS_IN_TOOLTIPS = "show_guild_banks_in_tooltips",
  SHOW_EQUIPPED_ITEMS_IN_TOOLTIPS = "show_equipped_items_in_tooltips",
  SHOW_CURRENCY_TOOLTIPS = "show_currency_tooltips",
  SHOW_TOOLTIPS_ON_SHIFT = "show_tooltips_on_shift",
  TOOLTIPS_CONNECTED_REALMS_ONLY = "tooltips_connected_realms_only",
  TOOLTIPS_FACTION_ONLY = "tooltips_faction_only",
  TOOLTIPS_CHARACTER_LIMIT = "tooltips_character_limit",
  TOOLTIPS_SORT_BY_NAME = "tooltips_sort_by_name",

  HIDE_BOE_ON_COMMON = "hide_boe_on_common",
  ICON_TEXT_QUALITY_COLORS = "icon_text_quality_colors",
  SHOW_ITEM_LEVEL = "show_item_level",
  ICON_TEXT_FONT_SIZE = "icon_text_font_size",
  ICON_TOP_LEFT_CORNER_ARRAY = "icon_top_left_corner_array",
  ICON_TOP_RIGHT_CORNER_ARRAY = "icon_top_right_corner_array",
  ICON_BOTTOM_LEFT_CORNER_ARRAY = "icon_bottom_left_corner_array",
  ICON_BOTTOM_RIGHT_CORNER_ARRAY = "icon_bottom_right_corner_array",
  ICON_CORNERS_AUTO_INSERT_APPLIED = "icon_corners_auto_insert_applied",
  ICON_GREY_JUNK = "icon_grey_junk",
  ICON_MARK_UNUSABLE = "icon_mark_unusable",
  ICON_CONTEXT_FADING = "icon_context_fading",
  NEW_ITEMS_FLASHING = "new_items_flashing",
  ICON_EQUIPMENT_SET_BORDER = "icon_equipment_set_border",
  ICON_FLASH_SIMILAR_ALT = "icon_flash_similar_alt",

  JUNK_PLUGIN = "junk_plugin",

  MAIN_VIEW_POSITION = "main_view_position",
  MAIN_VIEW_SHOW_BAG_SLOTS = "main_view_show_bag_slots",
  BANK_ONLY_VIEW_POSITION = "bank_only_view_position",
  BANK_ONLY_VIEW_SHOW_BAG_SLOTS = "bank_only_view_show_bag_slots",
  GUILD_VIEW_POSITION = "guild_view_position",
  GUILD_VIEW_DIALOG_POSITION = "guild_view_dialog_position",
  SHOW_BUTTONS_ON_ALT = "show_buttons_on_alt",

  DEBUG = "debug",
  DEBUG_TIMERS = "debug_timers",

  AUTO_OPEN = "auto_open",

  ENABLE_BACKPACK_VIEW = "enable_backpack_view",
  ENABLE_BANK_VIEW = "enable_bank_view",
  ENABLE_GUILD_VIEW = "enable_guild_view",

  GUILD_BANK_SORT_METHOD = "guild_bank_sort_method",

  BAG_VIEW_TYPE = "bag_view_type",
  BANK_VIEW_TYPE = "bank_view_type",
  CATEGORY_SORT_METHOD = "category_sort_method",
  CUSTOM_CATEGORIES = "custom_categories",
  CATEGORY_MODIFICATIONS = "category_modifications",
  CATEGORY_SECTIONS = "category_sections",
  CATEGORY_DISPLAY_ORDER = "category_display_order",
  CATEGORY_HIDDEN = "category_hidden",
  CATEGORY_DEFAULT_IMPORT = "category_default_import",
  RECENT_TIMEOUT = "recent_timeout",
  RECENT_INCLUDE_OWNED = "recent_include_owned",
  CATEGORY_SECTION_TOGGLED = "category_section_toggled",
  CATEGORY_HORIZONTAL_SPACING = "category_horizontal_spacing_2",
  CATEGORY_ITEM_GROUPING = "category_item_grouping",
  CATEGORY_GROUP_EMPTY_SLOTS = "category_group_empty_slots",
  ADD_TO_CATEGORY_BUTTONS = "add_to_category_buttons_2",
}

Baganator.Config.Defaults = {
  [Baganator.Config.Options.BAG_VIEW_WIDTH] = 12,
  [Baganator.Config.Options.BANK_VIEW_WIDTH] = Baganator.Constants.IsRetail and 24 or 18,
  [Baganator.Config.Options.GUILD_VIEW_WIDTH] = 14,
  [Baganator.Config.Options.BAG_ICON_SIZE] = 37,
  [Baganator.Config.Options.LOCK_FRAMES] = false,
  [Baganator.Config.Options.CURRENT_SKIN] = "clean",
  [Baganator.Config.Options.SHOW_REAGENTS] = true,
  [Baganator.Config.Options.HIDE_SPECIAL_CONTAINER] = {},
  [Baganator.Config.Options.SHOW_SORT_BUTTON] = true,
  [Baganator.Config.Options.SHOW_TRANSFER_BUTTON] = true,
  [Baganator.Config.Options.SHOW_GUILD_BANK_BUTTON] = true,
  [Baganator.Config.Options.INVERTED_BAG_SHORTCUTS] = false,
  [Baganator.Config.Options.RECENT_CHARACTERS_MAIN_VIEW] = {},
  [Baganator.Config.Options.HIDE_BOE_ON_COMMON] = false,
  [Baganator.Config.Options.SHOW_RECENTS_TABS] = true,
  [Baganator.Config.Options.SHOW_INVENTORY_TOOLTIPS] = true,
  [Baganator.Config.Options.SHOW_GUILD_BANKS_IN_TOOLTIPS] = true,
  [Baganator.Config.Options.SHOW_EQUIPPED_ITEMS_IN_TOOLTIPS] = true,
  [Baganator.Config.Options.SHOW_CURRENCY_TOOLTIPS] = true,
  [Baganator.Config.Options.ICON_TEXT_QUALITY_COLORS] = false,
  [Baganator.Config.Options.SHOW_ITEM_LEVEL] = true,
  [Baganator.Config.Options.MAIN_VIEW_POSITION] = {"RIGHT", -20, 0},
  [Baganator.Config.Options.BANK_ONLY_VIEW_POSITION] = {"LEFT", 20, 0},
  [Baganator.Config.Options.GUILD_VIEW_POSITION] = {"LEFT", 20, 0},
  [Baganator.Config.Options.GUILD_VIEW_DIALOG_POSITION] = {"BOTTOM", "Baganator_GuildViewFrame", "TOP", 0, 0},
  [Baganator.Config.Options.SHOW_TOOLTIPS_ON_SHIFT] = false,
  [Baganator.Config.Options.TOOLTIPS_CONNECTED_REALMS_ONLY] = true,
  [Baganator.Config.Options.TOOLTIPS_SORT_BY_NAME] = false,
  [Baganator.Config.Options.TOOLTIPS_FACTION_ONLY] = false,
  [Baganator.Config.Options.TOOLTIPS_CHARACTER_LIMIT] = 4,
  [Baganator.Config.Options.ICON_TEXT_FONT_SIZE] = 14,
  [Baganator.Config.Options.ICON_TOP_LEFT_CORNER_ARRAY] = {"junk", "item_level"},
  [Baganator.Config.Options.ICON_TOP_RIGHT_CORNER_ARRAY] = {},
  [Baganator.Config.Options.ICON_BOTTOM_LEFT_CORNER_ARRAY] = {"equipment_set"},
  [Baganator.Config.Options.ICON_BOTTOM_RIGHT_CORNER_ARRAY] = {"quantity"},
  [Baganator.Config.Options.ICON_CORNERS_AUTO_INSERT_APPLIED] = {},
  [Baganator.Config.Options.ICON_GREY_JUNK] = false,
  [Baganator.Config.Options.ICON_MARK_UNUSABLE] = false,
  [Baganator.Config.Options.ICON_CONTEXT_FADING] = true,
  [Baganator.Config.Options.NEW_ITEMS_FLASHING] = true,
  [Baganator.Config.Options.ICON_EQUIPMENT_SET_BORDER] = true,
  [Baganator.Config.Options.AUTO_OPEN] = {},
  [Baganator.Config.Options.MAIN_VIEW_SHOW_BAG_SLOTS] = true,
  [Baganator.Config.Options.BANK_ONLY_VIEW_SHOW_BAG_SLOTS] = true,
  [Baganator.Config.Options.SHOW_BUTTONS_ON_ALT] = false,
  [Baganator.Config.Options.BAG_EMPTY_SPACE_AT_TOP] = false,
  [Baganator.Config.Options.LAYOUT] = "compact", -- or "normal", "grid"
  [Baganator.Config.Options.ITEM_BORDERS] = "soft", -- or "thin", "strong"
  [Baganator.Config.Options.LOOK_APPLIED] = true,
  [Baganator.Config.Options.SHOW_SEARCH_BOX] = true,
  [Baganator.Config.Options.SAVED_SEARCHES] = {},
  [Baganator.Config.Options.SORT_METHOD] = "type",
  [Baganator.Config.Options.REVERSE_GROUPS_SORT_ORDER] = false,
  [Baganator.Config.Options.SORT_START_AT_BOTTOM] = false,
  [Baganator.Config.Options.ICON_FLASH_SIMILAR_ALT] = false,
  [Baganator.Config.Options.SORT_IGNORE_SLOTS_AT_END] = false,
  [Baganator.Config.Options.SORT_IGNORE_BAG_SLOTS_COUNT] = 0,
  [Baganator.Config.Options.SORT_IGNORE_BANK_SLOTS_COUNT] = 0,
  [Baganator.Config.Options.AUTO_SORT_ON_OPEN] = false,
  [Baganator.Config.Options.JUNK_PLUGIN] = "poor_quality",
  [Baganator.Config.Options.SHOW_CHARACTER_RACE_ICONS] = true,

  [Baganator.Config.Options.DEBUG] = false,
  [Baganator.Config.Options.DEBUG_TIMERS] = false,

  [Baganator.Config.Options.ENABLE_BACKPACK_VIEW] = true,
  [Baganator.Config.Options.ENABLE_BANK_VIEW] = true,
  [Baganator.Config.Options.ENABLE_GUILD_VIEW] = true,

  [Baganator.Config.Options.GUILD_BANK_SORT_METHOD] = "unset",

  [Baganator.Config.Options.BAG_VIEW_TYPE] = "single",
  [Baganator.Config.Options.BANK_VIEW_TYPE] = "single",
  [Baganator.Config.Options.CATEGORY_SORT_METHOD] = "type",
  [Baganator.Config.Options.CUSTOM_CATEGORIES] = {},
  [Baganator.Config.Options.CATEGORY_MODIFICATIONS] = {},
  [Baganator.Config.Options.CATEGORY_SECTIONS] = {},
  [Baganator.Config.Options.CATEGORY_DISPLAY_ORDER] = {},
  [Baganator.Config.Options.CATEGORY_HIDDEN] = {},
  [Baganator.Config.Options.CATEGORY_DEFAULT_IMPORT] = 0,
  [Baganator.Config.Options.RECENT_TIMEOUT] = 15,
  [Baganator.Config.Options.RECENT_INCLUDE_OWNED] = false,
  [Baganator.Config.Options.CATEGORY_SECTION_TOGGLED] = {},
  [Baganator.Config.Options.CATEGORY_HORIZONTAL_SPACING] = 0.30,
  [Baganator.Config.Options.CATEGORY_ITEM_GROUPING] = true,
  [Baganator.Config.Options.CATEGORY_GROUP_EMPTY_SLOTS] = true,
  [Baganator.Config.Options.ADD_TO_CATEGORY_BUTTONS] = "drag",
}

Baganator.Config.IsCharacterSpecific = {
  [Baganator.Config.Options.SORT_IGNORE_BAG_SLOTS_COUNT] = true,
  [Baganator.Config.Options.SORT_IGNORE_BANK_SLOTS_COUNT] = true,
}

Baganator.Config.VisualsFrameOnlySettings = {} -- Filled for each skin below

Baganator.Config.ItemButtonsRelayoutSettings = {
  Baganator.Config.Options.BAG_ICON_SIZE,
  Baganator.Config.Options.CURRENT_SKIN,
  Baganator.Config.Options.BAG_VIEW_WIDTH,
  Baganator.Config.Options.BANK_VIEW_WIDTH,
  Baganator.Config.Options.GUILD_VIEW_WIDTH,
  Baganator.Config.Options.SHOW_REAGENTS,
  Baganator.Config.Options.SHOW_SORT_BUTTON,
  Baganator.Config.Options.SHOW_TRANSFER_BUTTON,
  Baganator.Config.Options.SHOW_GUILD_BANK_BUTTON,
  Baganator.Config.Options.HIDE_BOE_ON_COMMON,
  Baganator.Config.Options.ICON_TEXT_QUALITY_COLORS,
  Baganator.Config.Options.SHOW_ITEM_LEVEL,
  Baganator.Config.Options.ICON_TEXT_FONT_SIZE,
  Baganator.Config.Options.BAG_EMPTY_SPACE_AT_TOP,
  Baganator.Config.Options.ICON_GREY_JUNK,
  Baganator.Config.Options.ICON_MARK_UNUSABLE,
  Baganator.Config.Options.ICON_CONTEXT_FADING,
  Baganator.Config.Options.NEW_ITEMS_FLASHING,
  Baganator.Config.Options.LAYOUT,
  Baganator.Config.Options.ITEM_BORDERS,
  Baganator.Config.Options.SHOW_SEARCH_BOX,
  Baganator.Config.Options.SORT_START_AT_BOTTOM,
  Baganator.Config.Options.JUNK_PLUGIN,
  Baganator.Config.Options.ICON_TOP_LEFT_CORNER_ARRAY,
  Baganator.Config.Options.ICON_TOP_RIGHT_CORNER_ARRAY,
  Baganator.Config.Options.ICON_BOTTOM_LEFT_CORNER_ARRAY,
  Baganator.Config.Options.ICON_BOTTOM_RIGHT_CORNER_ARRAY,
  Baganator.Config.Options.BAG_VIEW_TYPE,
  Baganator.Config.Options.BANK_VIEW_TYPE,
  Baganator.Config.Options.CATEGORY_SORT_METHOD,
  Baganator.Config.Options.CUSTOM_CATEGORIES,
  Baganator.Config.Options.CATEGORY_MODIFICATIONS,
  Baganator.Config.Options.CATEGORY_SECTIONS,
  Baganator.Config.Options.CATEGORY_DISPLAY_ORDER,
  Baganator.Config.Options.CATEGORY_HIDDEN,
  Baganator.Config.Options.CATEGORY_SECTION_TOGGLED,
  Baganator.Config.Options.CATEGORY_HORIZONTAL_SPACING,
  Baganator.Config.Options.CATEGORY_ITEM_GROUPING,
  Baganator.Config.Options.CATEGORY_GROUP_EMPTY_SLOTS,
}

-- SKINS
-- Every skin has the same four settings, for example skins.clean.square_icons and
-- Baganator.Config.Options.CLEAN_SQUARE_ICONS

-- In the order of the options screen
Baganator.Config.SkinKeys = {"clean", "blizzard", "dark", "black", "class", "dragon", "tavern", "parchment", "stone", "rounded"}

Baganator.Config.SkinItemButtonSettings = {}

do
  local transparency = {clean = 0.05, dark = 0.3, black = 0.08, class = 0.08, rounded = 0.25}
  local notSquare = {clean = true, blizzard = true, dark = true}

  for _, key in ipairs(Baganator.Config.SkinKeys) do
    local function Add(name, default)
      local option = "skins." .. key .. "." .. name
      Baganator.Config.Options[key:upper() .. "_" .. name:upper()] = option
      Baganator.Config.Defaults[option] = default
      return option
    end
    table.insert(Baganator.Config.VisualsFrameOnlySettings, Add("view_transparency", transparency[key] or 0))
    table.insert(Baganator.Config.VisualsFrameOnlySettings, Add("no_frame_borders", false))
    table.insert(Baganator.Config.SkinItemButtonSettings, Add("empty_slot_background", false))
    table.insert(Baganator.Config.SkinItemButtonSettings, Add("square_icons", not notSquare[key]))
  end

  tAppendAll(Baganator.Config.ItemButtonsRelayoutSettings, Baganator.Config.SkinItemButtonSettings)
end

function Baganator.Config.IsValidOption(name)
  for _, option in pairs(Baganator.Config.Options) do
    if option == name then
      return true
    end
  end
  return false
end

function Baganator.Config.Create(constant, name, defaultValue)
  Baganator.Config.Options[constant] = name

  Baganator.Config.Defaults[Baganator.Config.Options[constant]] = defaultValue

  if BAGANATOR_CONFIG ~= nil and BAGANATOR_CONFIG[name] == nil then
    BAGANATOR_CONFIG[name] = defaultValue
  end
end

function Baganator.Config.Set(name, value)
  if BAGANATOR_CONFIG == nil then
    error("JOURNALATOR_CONFIG not initialized")
  elseif not Baganator.Config.IsValidOption(name) then
    error("Invalid option '" .. name .. "'")
  else
    local oldValue
    if Baganator.Config.IsCharacterSpecific[name] then
      local characterName = Baganator.Utilities.GetCharacterFullName()
      oldValue = BAGANATOR_CONFIG[name][characterName]
      BAGANATOR_CONFIG[name][characterName] = value
    else
      oldValue = BAGANATOR_CONFIG[name]
      BAGANATOR_CONFIG[name] = value
    end
    if value ~= oldValue then
      Baganator.CallbackRegistry:TriggerEvent("SettingChangedEarly", name)
      Baganator.CallbackRegistry:TriggerEvent("SettingChanged", name)
    end
  end
end

-- Set multiple settings at once and after all are set fire the setting changed
-- events
function Baganator.Config.MultiSet(nameValueMap)
  local changed = {}
  for name, value in pairs(nameValueMap) do
    if not Baganator.Config.IsValidOption(name) or Baganator.Config.IsCharacterSpecific[name] then
      error("Invalid option '" .. name .. "'")
    end
    if BAGANATOR_CONFIG[name] ~= value then
      BAGANATOR_CONFIG[name] = value
      table.insert(changed, name)
    end
  end

  for _, name in ipairs(changed) do
    Baganator.CallbackRegistry:TriggerEvent("SettingChangedEarly", name)
    Baganator.CallbackRegistry:TriggerEvent("SettingChanged", name)
  end
end

function Baganator.Config.ResetOne(name)
  local newValue = Baganator.Config.Defaults[name]
  if type(newValue) == "table" then
    newValue = CopyTable(newValue)
  end
  Baganator.Config.Set(name, newValue)
end

function Baganator.Config.Reset()
  BAGANATOR_CONFIG = {}
  for option, value in pairs(Baganator.Config.Defaults) do
    if Baganator.Config.IsCharacterSpecific[option] then
      BAGANATOR_CONFIG[option] = {}
    else
      BAGANATOR_CONFIG[option] = type(value) == "table" and CopyTable(value) or value
    end
  end
end

-- The look settings of before the skins belong to the Blizzard skin now. The old
-- values stay in the saved settings, so an older version still finds them.
local function ImportOldLook()
  local function Import(option, value)
    if value ~= nil and BAGANATOR_CONFIG[option] == nil then
      BAGANATOR_CONFIG[option] = value
    end
  end
  local alpha = BAGANATOR_CONFIG["view_alpha"]
  Import(Baganator.Config.Options.BLIZZARD_VIEW_TRANSPARENCY, alpha and math.floor((1 - alpha) * 100 + 0.5) / 100)
  Import(Baganator.Config.Options.BLIZZARD_NO_FRAME_BORDERS, BAGANATOR_CONFIG["no_frame_borders"])
  Import(Baganator.Config.Options.BLIZZARD_EMPTY_SLOT_BACKGROUND, BAGANATOR_CONFIG["empty_slot_background"])
end

-- Once for every account that had an earlier version: the Clean skin, the Compact
-- layout and the Soft item borders (L, 2026-12-17). Can be changed afterwards.
local function ApplyNewLook()
  if BAGANATOR_CONFIG[Baganator.Config.Options.LOOK_APPLIED] == nil then
    for _, option in ipairs({
      Baganator.Config.Options.CURRENT_SKIN,
      Baganator.Config.Options.LAYOUT,
      Baganator.Config.Options.ITEM_BORDERS,
    }) do
      BAGANATOR_CONFIG[option] = Baganator.Config.Defaults[option]
    end
  end
end

function Baganator.Config.InitializeData()
  if BAGANATOR_CONFIG == nil then
    Baganator.Config.Reset()
  else
    ImportOldLook()
    ApplyNewLook()
    for option, value in pairs(Baganator.Config.Defaults) do
      if BAGANATOR_CONFIG[option] == nil then
        if Baganator.Config.IsCharacterSpecific[option] then
          BAGANATOR_CONFIG[option] = {}
        else
          BAGANATOR_CONFIG[option] = type(value) == "table" and CopyTable(value) or value
        end
      end
    end
  end
end

function Baganator.Config.Get(name)
  -- This is ONLY if a config is asked for before variables are loaded
  if BAGANATOR_CONFIG == nil then
    return Baganator.Config.Defaults[name]
  elseif Baganator.Config.IsCharacterSpecific[name] then
    local value = BAGANATOR_CONFIG[name][Baganator.Utilities.GetCharacterFullName()]
    if value == nil then
      return Baganator.Config.Defaults[name]
    else
      return value
    end
  else
    return BAGANATOR_CONFIG[name]
  end
end

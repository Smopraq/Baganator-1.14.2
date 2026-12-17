local Enum = BaganatorCompat.API.Enum -- 1.14.2 port: see Compatibility\Era1142.lua
Baganator.CategoryViews = {}

Baganator.CategoryViews.Constants = {
  ProtectedCategories = { "default_other", "default_special_empty" },
  EmptySlotsCategory = "default_special_empty",
  RecentItemsCategory = "default_auto_recents",
  DividerName = "----",
  DividerLabel = "——————",
  SectionEnd = "__end",

  -- Used to ask for category view when changing one of these without it
  RedisplaySettings = {
    Baganator.Config.Options.CATEGORY_HORIZONTAL_SPACING,
    Baganator.Config.Options.CATEGORY_DISPLAY_ORDER,
    Baganator.Config.Options.CUSTOM_CATEGORIES,
    Baganator.Config.Options.CATEGORY_HIDDEN,
    Baganator.Config.Options.CATEGORY_ITEM_GROUPING,
    Baganator.Config.Options.CATEGORY_MODIFICATIONS,
    Baganator.Config.Options.CATEGORY_GROUP_EMPTY_SLOTS,
  },

  -- For importing texts of old versions
  OldPriorities = {
    [220] = -1,
    [250] = 0,
    [300] = 1,
    [350] = 2,
    [400] = 3,
  },
}

local function ClassName(classID)
  return GetItemClassInfo(classID) or UNKNOWN
end

local function ClassKeyword(classID)
  return "#" .. Syndicator.Search.CleanKeyword(ClassName(classID):lower())
end

-- The "priorityOffset" field is used to ensure the categories assign the right
-- items to the right default category when at the same relative priority in the
-- settings (as configured by a user).
Baganator.CategoryViews.Constants.DefaultCategories = {
  {
    key = "projectile",
    name = ClassName(Enum.ItemClass.Projectile),
    search = ClassKeyword(Enum.ItemClass.Projectile),
  },
  {
    key = "quiver",
    name = ClassName(Enum.ItemClass.Quiver),
    search = ClassKeyword(Enum.ItemClass.Quiver),
  },
  {
    key = "key",
    name = ClassName(Enum.ItemClass.Key),
    search = "#" .. SYNDICATOR_L_KEYWORD_KEY,
    priorityOffset = -35,
  },
  {
    key = "keyring",
    name = KEYRING,
    search = "#" .. Syndicator.Search.CleanKeyword(KEYRING:lower()),
    priorityOffset = -30,
  },
  {
    key = "spell_reagent",
    name = BAGANATOR_L_CATEGORY_SPELL_REAGENT,
    search = "#" .. SYNDICATOR_L_KEYWORD_SPELL_REAGENT,
    priorityOffset = -25,
  },
  {
    key = "hearthstone",
    name = BAGANATOR_L_CATEGORY_HEARTHSTONE,
    search = BAGANATOR_L_CATEGORY_HEARTHSTONE:lower() .. "&#" .. Syndicator.Search.CleanKeyword(ITEM_UNIQUE:lower()) .. "&#" .. SYNDICATOR_L_KEYWORD_SOULBOUND,
    priorityOffset = -10,
  },
  {
    key = "consumable",
    name = ClassName(Enum.ItemClass.Consumable),
    search = ClassKeyword(Enum.ItemClass.Consumable),
  },
  {
    key = "reagent",
    name = ClassName(Enum.ItemClass.Reagent),
    search = "#" .. SYNDICATOR_L_KEYWORD_REAGENT,
    priorityOffset = -50,
  },
  {
    key = "auto_equipment_sets",
    name = BAGANATOR_L_CATEGORY_EQUIPMENT_SETS_AUTO,
    auto = "equipment_sets",
    priorityOffset = -10,
    noPriority = true,
  },
  {
    key = "weapon",
    name = ClassName(Enum.ItemClass.Weapon),
    search = ClassKeyword(Enum.ItemClass.Weapon),
  },
  {
    key = "armor",
    name = ClassName(Enum.ItemClass.Armor),
    search = ClassKeyword(Enum.ItemClass.Armor) .. "&#" .. SYNDICATOR_L_KEYWORD_GEAR,
  },
  {
    key = "container",
    name = BAGANATOR_L_CATEGORY_BAG,
    search = ClassKeyword(Enum.ItemClass.Container),
  },
  {
    key = "tradegoods",
    name = ClassName(Enum.ItemClass.Tradegoods),
    search = ClassKeyword(Enum.ItemClass.Tradegoods),
  },
  {
    key = "recipe",
    name = ClassName(Enum.ItemClass.Recipe),
    search = ClassKeyword(Enum.ItemClass.Recipe),
  },
  {
    key = "questitem",
    name = ClassName(Enum.ItemClass.Questitem),
    search = ClassKeyword(Enum.ItemClass.Questitem),
    priorityOffset = -65,
  },
  {
    key = "miscellaneous",
    name = ClassName(Enum.ItemClass.Miscellaneous),
    search = ClassKeyword(Enum.ItemClass.Miscellaneous) .. "&!#" .. SYNDICATOR_L_KEYWORD_GEAR,
    priorityOffset = -30,
  },
  {
    key = "other",
    name = BAGANATOR_L_CATEGORY_OTHER,
    search = "",
    priorityOffset = -90,
  },
  {
    key = "junk",
    name = BAGANATOR_L_CATEGORY_JUNK,
    search = "#" .. SYNDICATOR_L_KEYWORD_JUNK,
    priorityOffset = -15,
  },

  {
    key = "auto_inventory_slots",
    name = BAGANATOR_L_CATEGORY_INVENTORY_SLOTS_AUTO,
    auto = "inventory_slots",
    priorityOffset = -40,
  },
  {
    key = "auto_recents",
    name = BAGANATOR_L_CATEGORY_RECENT_AUTO,
    auto = "recents",
    priorityOffset = 10000,
  },
  {
    key = "special_empty",
    name = BAGANATOR_L_EMPTY,
    emptySlots = true,
  },
}

Baganator.CategoryViews.Constants.SourceToCategory = {}
for index, category in ipairs(Baganator.CategoryViews.Constants.DefaultCategories) do
  category.source = "default_" .. category.key
  category.priorityOffset = category.priorityOffset or -70
  Baganator.CategoryViews.Constants.SourceToCategory[category.source] = category
end

-- Same order and version as upstream's Classic Era default
Baganator.CategoryViews.Constants.DefaultImportVersion = 3
Baganator.CategoryViews.Constants.DefaultDisplayOrder = {
  "default_auto_recents",
  "----",
  "default_hearthstone",
  "default_consumable",
  "default_questitem",
  "_1",
  "default_auto_equipment_sets",
  "default_weapon",
  "default_armor",
  "__end",
  "_2",
  "default_reagent",
  "default_tradegoods",
  "default_recipe",
  "__end",
  "default_projectile",
  "default_container",
  "default_quiver",
  "default_key",
  "default_miscellaneous",
  "default_other",
  "----",
  "default_junk",
  "default_special_empty",
}
Baganator.CategoryViews.Constants.DefaultSections = {
  ["1"] = { name = "EQUIPMENT" },
  ["2"] = { name = "CRAFTING" },
}

-- Icons shown on empty slots in special bags
Baganator.CategoryViews.Constants.ContainerKeyToInfo = {
  ["?"] = {type = "atlas", value="QuestTurnin", tooltipHeader=AMMOSLOT},
  quiver = {type = "atlas", value="Ammunition", tooltipHeader=AMMOSLOT},
  keyring = {type = "file", value="interface\\addons\\baganator\\assets\\bag_keys", tooltipHeader = BAGANATOR_L_KEYS},
  [0] = nil, -- regular bag
  [1] = {type = "file", value="interface\\addons\\baganator\\assets\\bag_soul_shard", tooltipHeader=BAGANATOR_L_SOUL}, -- soulbag
  [2] = {type = "atlas", value="Mobile-Herbalism", tooltipHeader=BAGANATOR_L_HERBALISM}, --herb
  [3] = {type = "atlas", value="Mobile-Enchanting", tooltipHeader=BAGANATOR_L_ENCHANTING}, --enchant
  [4] = {type = "atlas", value="Mobile-Enginnering", tooltipHeader=BAGANATOR_L_ENGINEERING}, --engineering (not a typo for the atlas, its really misspelled)
  [6] = {type = "atlas", value="Mobile-Mining", tooltipHeader=BAGANATOR_L_MINING}, -- mining
  [7] = {type = "atlas", value="Mobile-Leatherworking", tooltipHeader=BAGANATOR_L_LEATHERWORKING}, -- leatherworking
}

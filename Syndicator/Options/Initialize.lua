local C_AddOns = BaganatorCompat.API.C_AddOns -- 1.14.2 port: see Compatibility\Era1142.lua
local addonName = ...

local TOOLTIP_OPTIONS = {
  {
    type = "header",
    text = SYNDICATOR_L_TOOLTIP_SETTINGS,
  },
  {
    type = "checkbox",
    text = SYNDICATOR_L_SHOW_INVENTORY_IN_TOOLTIPS,
    option = "show_inventory_tooltips",
  },
  {
    type = "checkbox",
    text = SYNDICATOR_L_SHOW_CHARACTER_RACE_ICONS,
    option = "show_character_race_icons",
  },
  {
    type = "checkbox",
    text = SYNDICATOR_L_SHOW_CURRENCY_TOOLTIPS,
    option = "show_currency_tooltips",
    -- 1.14.2 port: no currency list on this client
    check = function() return C_CurrencyInfo ~= nil and C_CurrencyInfo.GetCurrencyListSize ~= nil end,
  },
  {
    type = "checkbox",
    text = SYNDICATOR_L_PRESS_SHIFT_TO_SHOW_TOOLTIPS,
    option = "show_tooltips_on_shift",
  },
  {
    type = "checkbox",
    text = SYNDICATOR_L_SHOW_EQUIPPED_ITEMS_IN_INVENTORY_TOOLTIPS,
    option = "show_equipped_items_in_tooltips",
  },
  {
    type = "checkbox",
    text = SYNDICATOR_L_SHOW_GUILD_BANKS_IN_INVENTORY_TOOLTIPS,
    option = "show_guild_banks_in_tooltips",
    -- 1.14.2 port: NotIsEraCheck is never defined upstream; no guild banks on a 1.12.1 server
    check = function() return false end,
  },
  {
    type = "checkbox",
    text = SYNDICATOR_L_ONLY_USE_SAME_CONNECTED_REALMS,
    option = "tooltips_connected_realms_only",
  },
  {
    type = "checkbox",
    text = SYNDICATOR_L_ONLY_USE_SAME_FACTION_CHARACTERS,
    option = "tooltips_faction_only",
  },
  {
    type = "checkbox",
    text = SYNDICATOR_L_SORT_BY_CHARACTER_NAME,
    option = "tooltips_sort_by_name",
  },
  {
    type = "slider",
    min = 1,
    max = 40,
    lowText = "1",
    highText = "40",
    valuePattern = SYNDICATOR_L_X_CHARACTERS_SHOWN,
    option = "tooltips_character_limit",
  },
}

-- 1.14.2 port, round 7: Syndicator has no Interface Options panel of its own;
-- its tooltip options are on the Advanced tab of the Baganator panel
-- (CustomiseDialog\Main.lua, SetupTooltips).
function Syndicator.Options.Initialize()
  Syndicator.Options.TooltipOptions = TOOLTIP_OPTIONS
end

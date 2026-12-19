local Locales = {
  enUS = {},
  frFR = {},
  deDE = {},
  ruRU = {},
  ptBR = {},
  esES = {},
  esMX = {},
  zhTW = {},
  zhCN = {},
  koKR = {},
  itIT = {},
}

BAGANATOR_LOCALES = Locales

local L = Locales.enUS

-- 1.14.2 port: options screen with 4 tabs
L["LOOK"] = "Look"
L["BAGS"] = "Bags"
L["ADVANCED"] = "Advanced"
L["HIDE_KEY_BAG"] = "Hide key bag"

-- 1.14.2 port: skins and layouts
L["SKIN_CLEAN"] = "Clean"
L["SKIN_BLACK"] = "Black"
L["SKIN_CLASS"] = "Class color"
L["SKIN_DRAGON"] = "Dragon"
L["SKIN_TAVERN"] = "Tavern"
L["SKIN_PARCHMENT"] = "Parchment"
L["SKIN_STONE"] = "Stone"
L["SKIN_ROUNDED"] = "Rounded"
L["LAYOUT"] = "Layout"
L["COMPACT"] = "Compact"
L["GRID"] = "Grid"
L["ITEM_BORDERS"] = "Item borders"
L["THIN"] = "Thin"
L["SOFT"] = "Soft"
L["STRONG"] = "Strong"

-- 1.14.2 port: skins
L["THEME"] = "Theme"
L["DARK"] = "Dark"
L["SQUARE_ICONS"] = "Square icons"

-- 1.14.2 port: new items and the Recent category
L["NEW_ITEMS_FLASHING_ANIMATION"] = "Flashing animation for new items"
L["CATEGORY_RECENT"] = "Recent"
L["CATEGORY_RECENT_AUTO"] = "Recent (Auto)"
L["RECENT_TIMER"] = "Recent timer"
L["RECENT_INCLUDE_OWNED"] = "Include owned"
L["IMMEDIATE"] = "Immediate"
L["FOREVER"] = "Forever"
L["RECENT_HEADER_CLICK_MESSAGE"] = "Click heading to clear immediately."
L["CLICK_TO_CLEAR_RECENT"] = "<Click to clear recent>"

-- 1.14.2 port: fading at the vendor and auction house
L["FADE_ITEMS_NOT_MATCHING_SITUATION"] = "Fade items not matching situation"

-- 1.14.2 port: saved searches
L["SEARCH_BOX"] = "Search box"
L["SAVED_SEARCHES"] = "Saved Searches"
L["SAVE_SEARCH"] = "Save Search"
L["CHOOSE_A_LABEL_FOR_THIS_SEARCH"] = "Choose a label for this search"
L["NOTHING_TO_SAVE"] = "Nothing to save"

-- 1.14.2 port: Unusable items
L["MARK_UNUSABLE_ITEMS_IN_RED"] = "Mark unusable items in red"

-- 1.14.2 port: Categories options page
L["BAG_VIEW_TYPE"] = "Bag view type"
L["BANK_VIEW_TYPE"] = "Bank view type"
L["SINGLE_BAG"] = "Single bag"
L["CATEGORY_GROUPS"] = "Category groups"
L["CATEGORY_SPACING"] = "Category spacing"
L["GROUP_IDENTICAL_ITEMS"] = "Group identical items"
L["CATEGORY_SORT_METHOD"] = "Category sort method"
L["CATEGORIES"] = "Categories"
L["SHOW_ADD_BUTTONS"] = "Show add buttons"
L["DRAGGING"] = "Dragging"
L["DRAGGING_THEN_ALT"] = "Dragging then Alt"
L["NEVER"] = "Never"
L["SLOT"] = "Slot"
L["TYPE"] = "Type"
L["QUALITY"] = "Quality"
L["HIDDEN"] = "Hidden"
L["SHOW_NAME_PREFIX"] = "Show name prefix"
L["LOW"] = "Low"
L["NORMAL"] = "Normal"
L["HIGH"] = "High"
L["HIGHER"] = "Higher"
L["HIGHEST"] = "Highest"
L["PRIORITY"] = "Priority"
L["BACKPACK"] = "Backpack"
L["CHARACTER_BANK"] = "Character Bank"
L["GROUP_BY"] = "Group by"
L["SHOW_IN"] = "Show in"
L["NEW_CATEGORY"] = "New Category"
L["NEW_SECTION"] = "New Section"
L["ITEMS"] = "Items"
L["ADD_IDS"] = "Add IDs"
L["ADD_ITEM_IDS_MESSAGE"] = "Add a list of items by item ID"
L["RIGHT_CLICK_TO_REMOVE"] = "<Right click to remove>"
L["ITEM_INFORMATION_MISSING"] = "Item information missing"
L["INVALID_CATEGORY_IMPORT_FORMAT"] = "Invalid category import format"
L["INVALID_IMPORT"] = "Invalid import"
L["IMPORT"] = "Import"
L["EXPORT"] = "Export"
L["INSERT_OR_CREATE"] = "Insert or create"
L["CREATE_NEW_CATEGORY"] = "Create new category..."
L["CREATE_NEW_SECTION"] = "Create new section..."
L["CREATE_NEW_DIVIDER"] = "Create new divider..."
L["MOVE"] = "Move"
L["GROUP_EMPTY_SLOTS"] = "Group empty slots"
L["CHANGE_COLOR"] = "Change Color"
L["RIGHT_CLICK_TO_RESET"] = "<Right-click to reset>"
L["ENABLE_CATEGORY_MODE_WARNING"] = "You need to enable category view if you want to use categories"
L["PASTE_YOUR_IMPORT_STRING_HERE"] = "Paste your import string here"
L["CTRL_C_TO_COPY"] = "Ctrl+C to copy"
L["IMPORT_FROM_NEWER_VERSION"] = "This text was made by a newer version of Baganator and can't be read by this one. Ask for a text exported with this 1.14.2 version."

-- 1.14.2 port: category views
L["CATEGORY_SPELL_REAGENT"] = "Spell Reagent"
L["CATEGORY_HEARTHSTONE"] = "Hearthstone"
L["CATEGORY_EQUIPMENT_SETS_AUTO"] = "Equipment Sets (Auto)"
L["CATEGORY_EQUIPMENT_SET"] = "Equipment Set"
L["CATEGORY_BAG"] = "Bag"
L["CATEGORY_OTHER"] = "Other"
L["CATEGORY_JUNK"] = "Junk"
L["CATEGORY_INVENTORY_SLOTS_AUTO"] = "Inventory Slots (Auto)"
L["EMPTY"] = "Empty"
L["SECTION_EQUIPMENT"] = "Equipment"
L["SECTION_CRAFTING"] = "Crafting"
L["ADD_TO_CATEGORY"] = "Add to category"
L["REMOVE_FROM_CATEGORY"] = "Remove from category"
L["RIGHT_CLICK_TO_TRANSFER"] = "<Right-click to transfer>"
L["RIGHT_CLICK_TO_VENDOR_12"] = "<Right-click to vendor (limit of 12 items)>"
L["GROUPING_ERA_0_1"] = "Potion"
L["GROUPING_ERA_0_2"] = "Elixir"
L["GROUPING_ERA_0_3"] = "Flask"
L["GROUPING_ERA_0_4"] = "Scroll"
L["GROUPING_ERA_0_5"] = "Food & Drink"
L["GROUPING_ERA_0_6"] = "Item Enhancement"
L["GROUPING_ERA_0_7"] = "Bandages"
L["GROUPING_ERA_7_1"] = "Parts"
L["GROUPING_ERA_7_2"] = "Explosives"
L["GROUPING_ERA_7_3"] = "Devices"
L["GROUPING_ERA_7_5"] = "Cloth"
L["GROUPING_ERA_7_6"] = "Leather"
L["GROUPING_ERA_7_7"] = "Metal & Stone"
L["GROUPING_ERA_7_8"] = "Meat"
L["GROUPING_ERA_7_9"] = "Herb"
L["GROUPING_ERA_7_10"] = "Elemental"
L["GROUPING_ERA_7_12"] = "Enchanting"

L["BAGANATOR"] = "Baganator"
L["TO_OPEN_OPTIONS_X"] = "Access options with /bgr"
L["VERSION_COLON_X"] = "Version: %s"
L["OPEN_OPTIONS"] = "Open Options"

L["BANK"] = "Bank"
L["REAGENTS"] = "Reagents"
L["KEYS"] = "Keys"
L["XS_BANK_AND_BAGS"] = "%s's Bank and Bags"
L["XS_BAGS"] = "%s's Bags"
L["XS_BANK"] = "%s's Bank"
L["XS_GUILD_BANK"] = "%s's Guild Bank"
L["ALL_CHARACTERS"] = "All Characters"
L["BAG_SLOTS"] = "Bag Slots"
L["GUILD_BANK"] = "Guild Bank"
L["BANK_DATA_MISSING_HINT"] = "Bank data missing. Visit a banker with %s to populate this view."
L["GUILD_BANK_DATA_MISSING_HINT"] = "This guild bank hasn't been visited yet."
L["GUILD_BANK_NO_TABS"] = "There are no tabs in this guild bank."


L["CUSTOMISE_BAGANATOR"] = "Customise Baganator"
L["ENABLE_BACKPACK_VIEW"] = "Use Baganator backpack view (reload required)"
L["ENABLE_BANK_VIEW"] = "Use Baganator bank view (reload required)"
L["ENABLE_GUILD_VIEW"] = "Use Baganator guild bank view (reload required)"
L["RESET_POSITIONS"] = "Reset Positions"
L["LOCK_INVENTORY_FRAMES"] = "Lock inventory view frames"
L["REMOVE_INVENTORY_BORDERS"] = "Remove borders from inventory view frames"
L["SHOW_SORT_BUTTON"] = "Show sort button"
L["ITEM_QUALITY"] = "Item Quality"
L["ITEM_TYPE"] = "Item Type"
L["ITEM_QUALITY_BASIC"] = "Item Quality (basic)"
L["ITEM_TYPE_BASIC"] = "Item Type (basic)"
L["ITEM_QUALITY_ENHANCED"] = "Item Quality (enhanced)"
L["ITEM_TYPE_ENHANCED"] = "Item Type (enhanced)"
L["BLIZZARD"] = "Blizzard"
L["SORTBAGS"] = "SortBags"
L["COMBINE_STACKS_ONLY"] = "Combine Stacks Only"
L["SORT_METHOD"] = "Sort Method"
L["CUSTOMISE_EMPTY_SLOTS"] = "Hide empty slots background"
L["X_TRANSPARENCY"] = "%s%% Transparency"
L["X_BAG_COLUMNS"] = "%s Bag Columns"
L["X_BANK_COLUMNS"] = "%s Bank Columns"
L["X_GUILD_COLUMNS"] = "%s Guild Bank Columns"
L["X_ICON_SIZE"] = "%spx Icon Size"
L["SHOW_SORT_BUTTON"] = "Show Sort Button"
L["SHOW_ITEM_LEVEL"] = "Show equipment item levels"
L["SHOW_BOE_STATUS"] = "Show equipment BoE status"
L["HIDE_BOE_STATUS_ON_COMMON"] = "Hide any BoE status on junk/common items"
L["SHOW_BOA_STATUS"] = "Show equipment BoA status (slow)"
L["CUSTOMISE_SHOW_TABS"] = "Show tabs of recent characters"
L["USE_ITEM_QUALITY_COLORS_FOR_ICON_TEXT"] = "Color text on icons in item quality colors"
L["X_ICON_TEXT_FONT_SIZE"] = "%spt Icon Font Size"
L["ITEM_LEVEL"] = "Item Level"
L["BINDING_TYPE"] = "Binding Type"
L["QUANTITY"] = "Quantity"
L["EXPANSION"] = "Expansion"
L["ICON_CORNER_PRIORITIES"] = "Icon Corner Priorities"
L["PAWN"] = "Pawn"
L["CAN_I_MOG_IT"] = "Can I Mog It"
L["PEDDLER"] = "Peddler"
L["SELLJUNK"] = "SellJunk"
L["SCRAP"] = "Scrap"
L["POOR_QUALITY"] = "Poor quality"
L["EQUIPMENT_SET"] = "Equipment Set"
L["PLACE_BAG_ROW_WITH_MISSING_SLOTS_AT_THE_TOP"] = "Place bag row with missing slots at the top"
L["ITEMS_FLASH_ON_ALT_CLICK"] = "Flash all the same items on [Alt]+Click"
L["REDUCE_SPACING_BETWEEN_UI_COMPONENTS"] = "Reduce spacing between UI components"
L["SHOW_TRANSFER_BUTTON"] = "Show Transfer button"
L["TRANSFERS"] = "Transfers"
L["SHOW_BUTTONS_ON_ALT"] = "Only show toggle buttons when Alt is held down"
L["SHOW_CHARACTER_RACE_ICONS"] = "Show character race icons"
L["SHOW_GUILD_BANK_BUTTON_RELOAD_REQUIRED"] = "Show Guild Bank button (reload required)"
L["BUTTONS"] = "Buttons"

L["DEPOSIT_REAGENTS"] = "Deposit Reagents"
L["BUY_REAGENT_BANK"] = "Buy Reagent Bank"
L["HIDE_IN_TOOLTIPS"] = "Hide in tooltips"
L["DELETE_CHARACTER"] = "Delete Character"
L["SHOW_IN_TOOLTIPS"] = "Show in tooltips"

L["BOE"] = "BoE"
L["BOA"] = "BoA"
L["BOU"] = "BoU"
L["TL"] = "TL"
L["TRADEABLE_LOOT"] = "Tradeable Loot"
L["BATTLE_PET_BREEDID"] = "Battle Pet BreedID"
L["BATTLE_PET_LEVEL"] = "Battle Pet Level"
L["JUNK"] = "Junk"
L["ENGRAVED_RUNE"] = "Engraved Rune"
L["ADD_A_CORNER_ITEM"] = "Add a corner item"
L["ICON_CORNER_PRIORITIES_EXPLANATION"] = "Choose what information should be shown in each corner of the icon on an item's button and prioritise the most wanted information."

L["SORT"] = "Sort"
L["USING_X"] = "Using %s"
L["SORTING"] = "Sorting"
L["REVERSE_GROUPS_SORT_ORDER"] = "Reverse groups sort order"
L["SORT_START_AT_BOTTOM"] = "Start the sorted items at the bottom of bag"
L["SORT_IGNORE_SLOTS_AT_END_NOT_START"] = "Ignore slots at the end, not start, for sorting"
L["X_BAG_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "%s regular bag slots to ignore when sorting (character specific)"
L["X_BANK_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "%s regular bank slots to ignore when sorting (character specific)"
L["AUTO_SORT_ON_OPENING_BAGS"] = "Automatically sort on opening bags"
L["GUILD_BANK_SORT_METHOD"] = "Guild Bank Sort Method"

L["SEARCH_TRY_X"] = "Search, try %s"

L["WINDOWS"] = "Windows"
L["ICONS"] = "Icons"
L["TOOLTIPS"] = "Tooltips"
L["SHOW_CAN_I_MOG_IT_ICON"] = "Show Can I Mog It icon when addon enabled"
L["SHOW_PAWN_UPGRADE_ARROW"] = "Show Pawn upgrade arrow when addon enabled"
L["ICON_GREY_JUNK_ITEMS"] = "Mark junk items by greying out the icon"
L["JUNK_DETECTION"] = "Junk Detection"

L["REALM_WIDE_GOLD_X"] = "Realm-wide gold: %s"
L["ACCOUNT_GOLD_X"] = "Account gold: %s"
L["REALM_X_X_X"] = "%s (x%s)"
L["HOLD_SHIFT_TO_SHOW_ACCOUNT_TOTAL"] = "<Hold shift to show account total>"

L["CRAFTING_WINDOW"] = "Crafting Window"
L["AUCTION_HOUSE"] = "Auction House"
L["VOID_STORAGE"] = "Void Storage"
L["MAIL"] = "Mail"
L["VENDOR"] = "Vendor"
L["AUTO_OPEN_CLOSE"] = "Auto Open/Close"
L["TRADE"] = "Trade"
L["GUILD_BANK"] = "Guild Bank"
L["SOCKET_INTERFACE"] = "Socket Interface"
L["SCRAPPING_MACHINE"] = "Scrapping Machine"
L["FORGE_OF_BONDS"] = "Forge of Bonds"
L["CHARACTER_PANEL"] = "Character Panel"

L["TRANSFER"] = "Transfer"
L["TRANSFER_BANK_VIEW_TOOLTIP_TEXT"] = "Move searched for items out from the bank into the bags."
L["TRANSFER_MAIN_VIEW_BANK_TOOLTIP_TEXT"] = "Move searched for items out from the bags into the bank."
L["TRANSFER_MAIN_VIEW_MAIL_TOOLTIP_TEXT"] = "Attach the searched for items to a mail for sending."
L["TRANSFER_MAIN_VIEW_SCRAPPER_TOOLTIP_TEXT"] = "Place scrappable items into the scrapping machine."
L["TRANSFER_MAIN_VIEW_MERCHANT_TOOLTIP_TEXT"] = "Sell searched for items to the merchant (max 12)."
L["TRANSFER_MAIN_VIEW_TRADE_TOOLTIP_TEXT"] = "Add searched for items to the trade window (up to 6 items)."
L["TRANSFER_MAIN_VIEW_GUILD_TOOLTIP_TEXT"] = "Move searched for items out from the bags into the guild bank.\n\nTransfers are slow due to the underlying guild bank being slow."
L["TRANSFER_GUILD_VIEW_TOOLTIP_TEXT"] = "Move searched for items out from the guild bank into the bags.\n\nTransfers are slow due to the underlying guild bank being slow."

L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BAG"] = "Do you want to transfer ALL items in your bags?"
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BANK"] = "Do you want to transfer ALL items from the bank?"
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_GUILD_BANK"] = "Do you want to transfer ALL items from the guild bank?"
L["THE_MERCHANT_DOESNT_WANT_ANY_OF_THOSE_ITEMS"] = "The merchant doesn't want any of those items"
L["CANNOT_ADD_ANY_MORE_ITEMS_TO_THIS_TRADE"] = "Cannot add any more items to this trade"
L["CANNOT_WITHDRAW_ANY_MORE_ITEMS_FROM_THE_GUILD_BANK"] = "Cannot withdrawl any more items from the guild bank"

L["UNLIMITED"] = "Unlimited"
L["GUILD_WITHDRAW_DEPOSIT_X_X"] = "Items - Withdraw: %s | Deposit: %s"
L["GUILD_MONEY_X_X"] = "Gold - Withdraw: %s | Total: %s"
L["GUILD_MONEY_X"] = "Gold - Total: %s"
L["TAB_INFO"] = "Tab Information"
L["GUILD_TAB_INFO_TOOLTIP_TEXT"] = "See any stored information about this tab"
L["TAB_LOGS"] = "Tab Logs"
L["GUILD_TAB_LOGS_TOOLTIP_TEXT"] = "See withdrawals and deposits of items for this tab"
L["MONEY_LOGS"] = "Money Logs"
L["GUILD_MONEY_LOGS_TOOLTIP_TEXT"] = "See withdrawals and deposits of money for the guild bank"
L["X_LOGS"] = "%s Logs"
L["X_INFORMATION"] = "%s Information"
L["MONEY_LOGS"] = "Money Logs"
L["NO_TRANSACTIONS_AVAILABLE"] = "No Transactions Available"
L["CANNOT_EDIT_GUILD_BANK_TAB_ERROR"] = "You do not have permissions to edit this tab"
L["GUILD_NO_TABS_PURCHASED"] = "No guild bank tabs purchased"

L["SEARCH_EVERYWHERE"] = "Search Everywhere"
L["SEARCH_EVERYWHERE_TOOLTIP_TEXT_2"] = "Will print the search results to your chat."
L["CANNOT_SEARCH_BY_ITEM_LINK"] = "Cannot search by item link"
L["THAT_ITEM_IS_EQUIPPED"] = "That item is equipped"
L["THAT_ITEM_IS_LISTED_ON_THE_AUCTION_HOUSE"] = "That item is listed on the auction house"
L["THAT_ITEM_IS_IN_A_MAILBOX"] = "That item is in a mailbox"
L["THAT_ITEM_IS_IN_VOID_STORAGE"] = "That item is in void storage"

L["THAT_ITEM_IS_EQUIPPED"] = "That item is equipped"
L["THAT_ITEM_IS_LISTED_ON_THE_AUCTION_HOUSE"] = "That item is listed on the auction house"
L["THAT_ITEM_IS_IN_A_MAILBOX"] = "That item is in a mailbox"
L["THAT_ITEM_IS_IN_VOID_STORAGE"] = "That item is in void storage"

L["SOUL"] = "Soul"
L["HERBALISM"] = "Herbalism"
L["ENCHANTING"] = "Enchanting"
L["ENGINEERING"] = "Engineering"
L["GEMS"] = "Gems"
L["MINING"] = "Mining"
L["LEATHERWORKING"] = "Leatherworking"
L["INSCRIPTION"] = "Inscription"
L["FISHING"] = "Fishing"
L["COOKING"] = "Cooking"
L["JEWELCRAFTING"] = "Jewelcrafting"

L["SYNDICATOR_ENABLE_MESSAGE"] = "|cffd1b219Syndicator|r is required to use Baganator."
L["SYNDICATOR_INSTALL_MESSAGE"] = "Use your addon website/client to install |cffd1b219Syndicator|r in order to use Baganator."

local L = Locales.frFR

-- 1.14.2 port: skins
L["THEME"] = "Thème"
L["DARK"] = "Sombre"
L["SQUARE_ICONS"] = "Icônes carrées"

-- 1.14.2 port: new items and the Recent category
L["NEW_ITEMS_FLASHING_ANIMATION"] = "Animation clignotante pour les nouveaux objets"
L["CATEGORY_RECENT"] = "Récent"
L["CATEGORY_RECENT_AUTO"] = "Récent (Auto)"
L["RECENT_TIMER"] = "Durée Récent"
L["RECENT_INCLUDE_OWNED"] = "Inclure possédé"
L["IMMEDIATE"] = "Instantané"
L["FOREVER"] = "Pour Toujours"
L["RECENT_HEADER_CLICK_MESSAGE"] = "Cliquez sur l'en-tête pour effacer immédiatement."
L["CLICK_TO_CLEAR_RECENT"] = "<Cliquez pour effacer les récents>"

-- 1.14.2 port: fading at the vendor and auction house
L["FADE_ITEMS_NOT_MATCHING_SITUATION"] = "S'effacer les objets qui ne correspondent"

-- 1.14.2 port: saved searches
L["SEARCH_BOX"] = "Boîte de recherche"
L["SAVED_SEARCHES"] = "Recherches enregistrées"
L["SAVE_SEARCH"] = "Enregistrer la recherche"
L["CHOOSE_A_LABEL_FOR_THIS_SEARCH"] = "Choisissez une étiquette pour cette recherche"
L["NOTHING_TO_SAVE"] = "Rien à enregistrer"

-- 1.14.2 port: Unusable items
L["MARK_UNUSABLE_ITEMS_IN_RED"] = "Marquer les objets inutilisables en rouge"

-- 1.14.2 port: Categories options page
L["BAG_VIEW_TYPE"] = "Type de vue pour le sac"
L["BANK_VIEW_TYPE"] = "Type de vue pour la banque"
L["SINGLE_BAG"] = "Un seul sac"
L["CATEGORY_GROUPS"] = "Groupes des catégories"
L["CATEGORY_SPACING"] = "Espacement des catégories"
L["GROUP_IDENTICAL_ITEMS"] = "Grouper les objets identiques"
L["CATEGORY_SORT_METHOD"] = "Méthode de tri par catégorie"
L["CATEGORIES"] = "Catégories"
L["SHOW_ADD_BUTTONS"] = "Afficher les boutons pour ajouter"
L["DRAGGING"] = "Glisser"
L["DRAGGING_THEN_ALT"] = "Glisser puis ALT"
L["NEVER"] = "Jamais"
L["SLOT"] = "Emplacements"
L["TYPE"] = "Type"
L["QUALITY"] = "Qualité"
L["HIDDEN"] = "Caché"
L["SHOW_NAME_PREFIX"] = "Afficher le préfixe du nom"
L["LOW"] = "Basse"
L["NORMAL"] = "Normale"
L["HIGH"] = "haute"
L["HIGHER"] = "très haute"
L["HIGHEST"] = "la plus haute"
L["PRIORITY"] = "Priorité"
L["BACKPACK"] = "Sac"
L["CHARACTER_BANK"] = "Banque du personnage"
L["GROUP_BY"] = "Grouper par"
L["SHOW_IN"] = "Afficher dans"
L["NEW_CATEGORY"] = "Nouvelle catégorie"
L["NEW_SECTION"] = "Nouvelle section"
L["ITEMS"] = "Objets"
L["ADD_IDS"] = "Ajouter ID"
L["ADD_ITEM_IDS_MESSAGE"] = "Ajouter une liste d'objet avec leur itemID"
L["RIGHT_CLICK_TO_REMOVE"] = "<Cliquez droit pour retirer>"
L["ITEM_INFORMATION_MISSING"] = "Information sur l'objet manquante"
L["INVALID_CATEGORY_IMPORT_FORMAT"] = "Format d’importation de catégorie non valide"
L["INVALID_IMPORT"] = "Importation invalide"
L["IMPORT"] = "Importer"
L["EXPORT"] = "Exporter"
L["INSERT_OR_CREATE"] = "Insérer ou créer"
L["CREATE_NEW_CATEGORY"] = "Créer une nouvelle catégorie..."
L["CREATE_NEW_SECTION"] = "Créer une nouvelle section..."
L["CREATE_NEW_DIVIDER"] = "Créer un nouveau séparateur..."
L["MOVE"] = "Déplacer"
L["GROUP_EMPTY_SLOTS"] = "En déplacement"
L["CHANGE_COLOR"] = "Changer de couleur"
L["RIGHT_CLICK_TO_RESET"] = "<Cliquez droit pour réinitialiser>"
L["ENABLE_CATEGORY_MODE_WARNING"] = "Vous devez utilser la disposition Catégories si vous souhaitez utiliser des catégories"
L["PASTE_YOUR_IMPORT_STRING_HERE"] = "Collez votre chaîne d’importation ici"
L["CTRL_C_TO_COPY"] = "Ctrl+C pour copier"

-- 1.14.2 port: category views
L["CATEGORY_SPELL_REAGENT"] = "Composant de sort"
L["CATEGORY_HEARTHSTONE"] = "Pierre de foyer"
L["CATEGORY_EQUIPMENT_SETS_AUTO"] = "Ensembles d’équipement (Auto)"
L["CATEGORY_EQUIPMENT_SET"] = "Ensemble d'équipement"
L["CATEGORY_BAG"] = "Sac"
L["CATEGORY_OTHER"] = "Autres"
L["CATEGORY_JUNK"] = "Camelote"
L["CATEGORY_INVENTORY_SLOTS_AUTO"] = "Emplacements d’inventaire (Auto)"
L["EMPTY"] = "Vide"
L["SECTION_EQUIPMENT"] = "Équipement"
L["SECTION_CRAFTING"] = "Artisanat"
L["ADD_TO_CATEGORY"] = "Ajouter à la catégorie"
L["REMOVE_FROM_CATEGORY"] = "Retirer de la catégorie"
L["RIGHT_CLICK_TO_TRANSFER"] = "<Cliquez droit pour transférer>"
L["RIGHT_CLICK_TO_VENDOR_12"] = "<Cliquez droit pour vendre (limite de 12 objets)>"
L["GROUPING_ERA_0_1"] = "Potion"
L["GROUPING_ERA_0_2"] = "Elixir"
L["GROUPING_ERA_0_3"] = "Flacon"
L["GROUPING_ERA_0_4"] = "Parchemin"
L["GROUPING_ERA_0_5"] = "Nourriture et boisson"
L["GROUPING_ERA_0_6"] = "Amélioration d'objet"
L["GROUPING_ERA_0_7"] = "Bandages"
L["GROUPING_ERA_7_1"] = "Parties"
L["GROUPING_ERA_7_2"] = "Explosifs"
L["GROUPING_ERA_7_3"] = "Dispositifs"
L["GROUPING_ERA_7_5"] = "Tissu"
L["GROUPING_ERA_7_6"] = "Cuir"
L["GROUPING_ERA_7_7"] = "Métal et pierre"
L["GROUPING_ERA_7_8"] = "Viande"
L["GROUPING_ERA_7_9"] = "Herbe"
L["GROUPING_ERA_7_10"] = "Élémentaire"
L["GROUPING_ERA_7_12"] = "Enchantement"
L["ACCOUNT_GOLD_X"] = "Or du compte : %s"
L["ADD_A_CORNER_ITEM"] = "Ajouter"
L["ALL_CHARACTERS"] = "Tous les personnages"
L["AUCTION_HOUSE"] = "Hôtel des ventes"
L["AUTO_OPEN_CLOSE"] = "Ouvrir/Fermer auto"
L["AUTO_SORT_ON_OPENING_BAGS"] = "Tri automatique à l’ouverture des sacs"
L["BAG_SLOTS"] = "Emplacements de sacs"
L["BAGANATOR"] = "Baganator"
L["BANK"] = "Banque"
L["BANK_DATA_MISSING_HINT"] = "Données de la banque manquantes. Rendez-vous auprès d’un banquier avec %s pour remplir cette vue."
L["BATTLE_PET_BREEDID"] = "Battle Pet BreedID"
L["BATTLE_PET_LEVEL"] = "Niveau de mascotte"
L["BINDING_TYPE"] = "Type de lien"
L["BLIZZARD"] = "Blizzard"
L["BOA"] = "LqA"
L["BOE"] = "LqE"
L["BOU"] = "LqU"
L["BUTTONS"] = "Boutons"
L["BUY_REAGENT_BANK"] = "Acheter emplacement de banque de composants"
L["CAN_I_MOG_IT"] = "Can I Mog It"
L["CANNOT_ADD_ANY_MORE_ITEMS_TO_THIS_TRADE"] = "Impossible d’ajouter d’autres objets à cet échange"
L["CANNOT_EDIT_GUILD_BANK_TAB_ERROR"] = "Vous n’êtes pas autorisé à modifier cet onglet"
L["CANNOT_SEARCH_BY_ITEM_LINK"] = "Impossible d’effectuer une recherche par lien d’objet"
L["CANNOT_WITHDRAW_ANY_MORE_ITEMS_FROM_THE_GUILD_BANK"] = "Impossible de retirer d’autres objets de la banque de guilde"
L["CHARACTER_PANEL"] = "Fiche de personnage"
L["COMBINE_STACKS_ONLY"] = "Combiner uniquement les piles"
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BAG"] = "Voulez-vous transférer TOUS les objets dans vos sacs ?"
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BANK"] = "Voulez-vous transférer TOUS les objets de la banque ?"
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_GUILD_BANK"] = "Voulez-vous transférer TOUS les objets de la banque de guilde ?"
L["COOKING"] = "Cuisine"
L["CRAFTING_WINDOW"] = "Fenêtre d’artisanat"
L["CUSTOMISE_BAGANATOR"] = "Personnaliser Baganator"
L["CUSTOMISE_EMPTY_SLOTS"] = "Masquer l’arrière-plan des emplacements vides"
L["CUSTOMISE_SHOW_TABS"] = "Afficher les onglets des personnages récents "
L["DELETE_CHARACTER"] = "Supprimer personnage "
L["DEPOSIT_REAGENTS"] = "Dépôt des composants"
L["ENABLE_BACKPACK_VIEW"] = "Utiliser Baganator pour les sacs (rech. requis)"
L["ENABLE_BANK_VIEW"] = "Utiliser Baganator pour la banque (rech. requis)"
L["ENABLE_GUILD_VIEW"] = "Activer pour banque de guilde (rech. requis)"
L["ENCHANTING"] = "Enchantement"
L["ENGINEERING"] = "Ingénierie"
L["ENGRAVED_RUNE"] = "Rune gravée"
L["EQUIPMENT_SET"] = "Set d'équipement "
L["EXPANSION"] = "Extension "
L["FISHING"] = "Pêche "
L["FORGE_OF_BONDS"] = "Forge des liens"
L["GEMS"] = "Gemmes"
L["GUILD_BANK"] = "Banque de guilde"
--[[Translation missing --]]
L["GUILD_BANK_DATA_MISSING_HINT"] = "This guild bank hasn't been visited yet."
--[[Translation missing --]]
L["GUILD_BANK_NO_TABS"] = "There are no tabs in this guild bank."
--[[Translation missing --]]
L["GUILD_BANK_SORT_METHOD"] = "Guild Bank Sort Method"
L["GUILD_MONEY_LOGS_TOOLTIP_TEXT"] = [=[Voir les retraits et les dépôts d’argent pour la banque de guilde

]=]
L["GUILD_MONEY_X"] = "Or - Total: %s"
L["GUILD_MONEY_X_X"] = "Or - Retrait : %s | Total : %s"
L["GUILD_NO_TABS_PURCHASED"] = "Aucun onglet de banque de guilde acheté"
L["GUILD_TAB_INFO_TOOLTIP_TEXT"] = "Afficher toutes les infos stockées de cet onglet"
L["GUILD_TAB_LOGS_TOOLTIP_TEXT"] = "Voir les retraits et dépôts d’objets pour cet onglet"
L["GUILD_WITHDRAW_DEPOSIT_X_X"] = "Objets - Retrait : %s | Dépôt : %s"
L["HERBALISM"] = "Herboristerie "
L["HIDE_BOE_STATUS_ON_COMMON"] = "Masquer le statut LqE sur les objets gris/blancs"
L["HIDE_IN_TOOLTIPS"] = "Masquer dans les infobulles"
L["HOLD_SHIFT_TO_SHOW_ACCOUNT_TOTAL"] = "<Maintenez la touche Maj enfoncée pour afficher le total du compte>"
L["ICON_CORNER_PRIORITIES"] = "Priorités du coin des icônes"
L["ICON_CORNER_PRIORITIES_EXPLANATION"] = "Choisissez les infos à afficher dans chaque coin de l’icône d'objet et classez par priorité."
L["ICON_GREY_JUNK_ITEMS"] = "Marquez la camelote en grisant l’icône"
L["ICONS"] = "Icônes"
L["INSCRIPTION"] = "Calligraphie"
L["ITEM_LEVEL"] = "Niveau de l’objet"
L["ITEM_QUALITY"] = "Qualité de l’objet"
L["ITEM_QUALITY_BASIC"] = "Qualité de l’objet (de base)"
L["ITEM_QUALITY_ENHANCED"] = "Qualité de l’objet (améliorée)"
L["ITEM_TYPE"] = "Type d’objet"
L["ITEM_TYPE_BASIC"] = "Type d’objet (de base)"
L["ITEM_TYPE_ENHANCED"] = "Type d’objet (amélioré)"
L["ITEMS_FLASH_ON_ALT_CLICK"] = "Flasher tous les mêmes objets avec [Alt]+Clic"
L["JEWELCRAFTING"] = "Joaillerie"
L["JUNK"] = "Camelote"
L["JUNK_DETECTION"] = "Détection de camelote"
L["KEYS"] = "Clés"
L["LEATHERWORKING"] = "Travail du cuir"
L["LOCK_INVENTORY_FRAMES"] = "Verrouiller les cadres d’affichage de l’inventaire"
L["MAIL"] = "Courrier"
L["MINING"] = "Minage"
L["MONEY_LOGS"] = "Journaux des monnaies"
L["NO_TRANSACTIONS_AVAILABLE"] = "Aucune transaction disponible"
L["OPEN_OPTIONS"] = "Ouvrir les options"
L["PAWN"] = "Pawn"
L["PEDDLER"] = "Peddler"
L["PLACE_BAG_ROW_WITH_MISSING_SLOTS_AT_THE_TOP"] = "Placez les emplacements manquants en haut"
L["POOR_QUALITY"] = "Mauvaise qualité"
L["QUANTITY"] = "Quantité"
L["REAGENTS"] = "Composants"
L["REALM_WIDE_GOLD_X"] = "Or sur le serveur: %s"
L["REALM_X_X_X"] = "%s (x%s)"
L["REDUCE_SPACING_BETWEEN_UI_COMPONENTS"] = "Réduire l’espacement entre les éléments de l’UI"
L["REMOVE_INVENTORY_BORDERS"] = "Retirer les bordures des sacs."
L["RESET_POSITIONS"] = "Position par défaut"
L["REVERSE_GROUPS_SORT_ORDER"] = "Inverser l’ordre de tri des groupes"
L["SCRAP"] = "Scrap"
L["SCRAPPING_MACHINE"] = "Machine à recycler"
L["SEARCH_EVERYWHERE"] = "Recherche Globale"
L["SEARCH_EVERYWHERE_TOOLTIP_TEXT_2"] = "Affichera les résultats dans le chat."
L["SEARCH_TRY_X"] = "Recherche, essayez %s"
L["SELLJUNK"] = "SellJunk"
L["SHOW_BOA_STATUS"] = "Afficher le statut LqA (lent)"
L["SHOW_BOE_STATUS"] = "Afficher le statut LqE"
L["SHOW_BUTTONS_ON_ALT"] = "Afficher les boutons du sac avec la touche Alt"
L["SHOW_CAN_I_MOG_IT_ICON"] = "Afficher l'icone Can I Mog It quand l'addon est actif."
L["SHOW_CHARACTER_RACE_ICONS"] = "Afficher les icônes de races"
L["SHOW_GUILD_BANK_BUTTON_RELOAD_REQUIRED"] = "Bouton Afficher la banque de guilde (rech. requis)"
L["SHOW_IN_TOOLTIPS"] = "Afficher dans les infobulles"
L["SHOW_ITEM_LEVEL"] = "Afficher les niveaux d’équipement"
L["SHOW_PAWN_UPGRADE_ARROW"] = "Afficher la flèche de Pawn lorsque l’addon est activé"
L["SHOW_SORT_BUTTON"] = "Afficher le bouton de tri"
L["SHOW_TRANSFER_BUTTON"] = "Afficher le bouton de transfert"
L["SOCKET_INTERFACE"] = "Interface des châsses "
L["SORT"] = "Tri"
L["SORT_IGNORE_SLOTS_AT_END_NOT_START"] = "Ignorer les objets à la fin, et non au début"
L["SORT_METHOD"] = "Méthode de tri"
L["SORT_START_AT_BOTTOM"] = "Commencer le tri au fond du sac"
L["SORTBAGS"] = "Tri des sacs"
L["SORTING"] = "Tri"
L["SOUL"] = "Âme"
L["SYNDICATOR_ENABLE_MESSAGE"] = "|cffd1b219Syndicator|r est nécessaire pour utiliser Baganator."
L["SYNDICATOR_INSTALL_MESSAGE"] = "Utilisez votre gestionnaire d’addons pour installer |cffd1b219Syndicator|r afin d’utiliser Baganator."
L["TAB_INFO"] = "Onglet Infos"
L["TAB_LOGS"] = "Onglet Journaux"
L["THAT_ITEM_IS_EQUIPPED"] = "Cet objet est équipé"
L["THAT_ITEM_IS_IN_A_MAILBOX"] = "Cet objet est dans la boîte aux lettres"
L["THAT_ITEM_IS_IN_VOID_STORAGE"] = "Cet objet est stocké dans la chambre du vide"
L["THAT_ITEM_IS_LISTED_ON_THE_AUCTION_HOUSE"] = "Cet objet est mis en vente à l’hôtel des ventes"
L["THE_MERCHANT_DOESNT_WANT_ANY_OF_THOSE_ITEMS"] = "Le vendeur n'est pas intéressé par ces objets"
L["TL"] = "OE"
L["TO_OPEN_OPTIONS_X"] = "Accédez aux options avec /bgr"
L["TOOLTIPS"] = "Infobulles"
L["TRADE"] = "Echange"
L["TRADEABLE_LOOT"] = "Butin échangeable"
L["TRANSFER"] = "Transfert"
L["TRANSFER_BANK_VIEW_TOOLTIP_TEXT"] = "Déplacez les objets recherchés de la banque vers les sacs."
L["TRANSFER_GUILD_VIEW_TOOLTIP_TEXT"] = "Déplacez les objets recherchés de la banque de guilde vers les sacs. Les transferts sont lents en raison de la lenteur de la banque de guilde."
L["TRANSFER_MAIN_VIEW_BANK_TOOLTIP_TEXT"] = "Déplacez les objets recherchés des sacs vers la banque."
L["TRANSFER_MAIN_VIEW_GUILD_TOOLTIP_TEXT"] = "Déplacez les objets recherchés des sacs vers la banque de guilde. Les transferts sont lents en raison de la lenteur de la banque de guilde."
L["TRANSFER_MAIN_VIEW_MAIL_TOOLTIP_TEXT"] = "Joignez les objets recherchés à un e-mail pour les envoyer."
L["TRANSFER_MAIN_VIEW_MERCHANT_TOOLTIP_TEXT"] = "Vendre les objets recherchés au marchand (max 12)."
L["TRANSFER_MAIN_VIEW_SCRAPPER_TOOLTIP_TEXT"] = "Placez les objets recyclables dans la machine."
L["TRANSFER_MAIN_VIEW_TRADE_TOOLTIP_TEXT"] = "Ajouter les objets recherchés à la fenêtre d’échange (max 6)."
L["TRANSFERS"] = "Transferts"
L["UNLIMITED"] = "Illimité"
L["USE_ITEM_QUALITY_COLORS_FOR_ICON_TEXT"] = "Couleur du texte comme la qualité de l’objet"
--[[Translation missing --]]
L["USING_X"] = "Using %s"
L["VENDOR"] = "Vendeur"
L["VERSION_COLON_X"] = "Version: %s"
L["VOID_STORAGE"] = "Banque du vide"
L["WINDOWS"] = "Fenêtres "
L["X_BAG_COLUMNS"] = "%s Colonnes de sac"
L["X_BAG_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "%s emplacements de sac à ignorer lors du tri (spécifique aux persos)"
L["X_BANK_COLUMNS"] = "%s Colonnes de banque"
L["X_BANK_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "%s emplacements de banque à ignorer lors du tri (spécifique aux persos)"
L["X_GUILD_COLUMNS"] = "%s Colonnes de banque de guilde"
L["X_ICON_SIZE"] = "%spx Taille de l’icône"
L["X_ICON_TEXT_FONT_SIZE"] = "%spt Taille de la police de l’icône"
L["X_INFORMATION"] = "%s Infos"
L["X_LOGS"] = "%s Journaux"
L["X_TRANSPARENCY"] = "%s%% Transparence"
L["XS_BAGS"] = "Sacs de %s"
L["XS_BANK"] = "Banque de %s"
L["XS_BANK_AND_BAGS"] = "Banque et sacs de %s"
L["XS_GUILD_BANK"] = "Banque de Guilde de %s"


local L = Locales.deDE

-- 1.14.2 port: skins
L["THEME"] = "Aussehen"
L["DARK"] = "Dunkel"
L["SQUARE_ICONS"] = "Rechteckige Icons"

-- 1.14.2 port: new items and the Recent category
L["NEW_ITEMS_FLASHING_ANIMATION"] = "Blinkende Animation für neue Gegenstände"
L["CATEGORY_RECENT"] = "Zuletzt"
L["CATEGORY_RECENT_AUTO"] = "Zuletzt (automatisch)"
L["RECENT_TIMER"] = "Neuer Timer"
L["RECENT_INCLUDE_OWNED"] = "Eigene einbeziehen"
L["IMMEDIATE"] = "Sofort"
L["FOREVER"] = "Für immer"
L["RECENT_HEADER_CLICK_MESSAGE"] = "Zum sofortigen Entfernen auf die Überschrift klicken."
L["CLICK_TO_CLEAR_RECENT"] = "<Klick zum Löschen>"

-- 1.14.2 port: fading at the vendor and auction house
L["FADE_ITEMS_NOT_MATCHING_SITUATION"] = "Unpassende Gegenstände ausblenden"

-- 1.14.2 port: saved searches
L["SEARCH_BOX"] = "Suche"
L["SAVED_SEARCHES"] = "Gespeicherte Suchen"
L["SAVE_SEARCH"] = "Suche speichern"
L["CHOOSE_A_LABEL_FOR_THIS_SEARCH"] = "Wähle einen Namen für diese Suche"
L["NOTHING_TO_SAVE"] = "Nichts zu speichern."

-- 1.14.2 port: Unusable items
L["MARK_UNUSABLE_ITEMS_IN_RED"] = "Markiere unbenutzbare Gegenstände in Rot"

-- 1.14.2 port: Categories options page
L["BAG_VIEW_TYPE"] = "Taschenansicht Typ"
L["BANK_VIEW_TYPE"] = "Bankansicht Typ"
L["SINGLE_BAG"] = "Einzelne Tasche"
L["CATEGORY_GROUPS"] = "Kategorie Gruppen"
L["CATEGORY_SPACING"] = "Kategorie Abstände"
L["GROUP_IDENTICAL_ITEMS"] = "Identische Gegenstände gruppieren"
L["CATEGORY_SORT_METHOD"] = "Kategorien Sortierungsmethode"
L["CATEGORIES"] = "Kategorien"
L["SHOW_ADD_BUTTONS"] = "Hinzufügen Buttons anzeigen"
L["DRAGGING"] = "Ziehen"
L["DRAGGING_THEN_ALT"] = "Ziehen, dann Alt"
L["NEVER"] = "Nie"
L["SLOT"] = "Slot"
L["TYPE"] = "Typ"
L["QUALITY"] = "Qualität"
L["HIDDEN"] = "Versteckt"
L["SHOW_NAME_PREFIX"] = "Namenspräfix anzeigen"
L["LOW"] = "Tief"
L["NORMAL"] = "Normal"
L["HIGH"] = "Hoch"
L["HIGHER"] = "Höher"
L["HIGHEST"] = "Am höchsten"
L["PRIORITY"] = "Priorität"
L["BACKPACK"] = "Rucksack"
L["CHARACTER_BANK"] = "Charakter Bank"
L["GROUP_BY"] = "Gruppieren"
L["SHOW_IN"] = "Anzeigen in"
L["NEW_CATEGORY"] = "Neue Kategorie"
L["NEW_SECTION"] = "Neuer Abschnitt"
L["ITEMS"] = "Gegenstände"
L["ADD_IDS"] = "IDs hinzufügen"
L["ADD_ITEM_IDS_MESSAGE"] = "Hinzufügen einer Liste von Gegenständen mittels Artikel-ID"
L["RIGHT_CLICK_TO_REMOVE"] = "<Rechtsklick zum Entfernen>"
L["ITEM_INFORMATION_MISSING"] = "Gegenstand Informationen fehlen"
L["INVALID_CATEGORY_IMPORT_FORMAT"] = "Ungültiges Kategorie-Importformat"
L["INVALID_IMPORT"] = "Invalid import"
L["IMPORT"] = "Importieren"
L["EXPORT"] = "Exportieren"
L["INSERT_OR_CREATE"] = "Einfügen oder erstellen"
L["CREATE_NEW_CATEGORY"] = "Erstelle neue Kategorie"
L["CREATE_NEW_SECTION"] = "Neuen Bereich erstellen..."
L["CREATE_NEW_DIVIDER"] = "Neue Trennlinie erstellen..."
L["MOVE"] = "Bewegen"
L["GROUP_EMPTY_SLOTS"] = "Leere Taschenplätze gruppieren"
L["CHANGE_COLOR"] = "Farbe ändern"
L["RIGHT_CLICK_TO_RESET"] = "<Rechts-click für Reset>"
L["ENABLE_CATEGORY_MODE_WARNING"] = "Um Kategorien zu verwenden, muss die Kategorieansicht aktiviert werden"
L["PASTE_YOUR_IMPORT_STRING_HERE"] = "Füge hier die Importzeichenfolge ein"
L["CTRL_C_TO_COPY"] = "Strg+C zum Kopieren"

-- 1.14.2 port: category views
L["CATEGORY_SPELL_REAGENT"] = "Spell Reagent"
L["CATEGORY_HEARTHSTONE"] = "Ruhestein"
L["CATEGORY_EQUIPMENT_SETS_AUTO"] = "Ausrüstungs-Set (automatisch)"
L["CATEGORY_EQUIPMENT_SET"] = "Ausrüstungs-Set"
L["CATEGORY_BAG"] = "Tasche"
L["CATEGORY_OTHER"] = "Andere"
L["CATEGORY_JUNK"] = "Schrott"
L["CATEGORY_INVENTORY_SLOTS_AUTO"] = "Inventarplätze (automatisch)"
L["EMPTY"] = "Leer"
L["SECTION_EQUIPMENT"] = "Ausrüstung"
L["SECTION_CRAFTING"] = "Handwerk"
L["ADD_TO_CATEGORY"] = "Zu Kategorie hinzufügen"
L["REMOVE_FROM_CATEGORY"] = "Aus Kategorie entfernen"
L["RIGHT_CLICK_TO_TRANSFER"] = "<Rechtsklick zum Transferieren>"
L["RIGHT_CLICK_TO_VENDOR_12"] = "<Rechtsklicken zum Verkaufen (Limit von 12 Gegenständen)>"
L["GROUPING_ERA_0_1"] = "Tränke"
L["GROUPING_ERA_0_2"] = "Elixiere"
L["GROUPING_ERA_0_3"] = "Fläschchen"
L["GROUPING_ERA_0_4"] = "Schriftrollen"
L["GROUPING_ERA_0_5"] = "Essen & Trinken"
L["GROUPING_ERA_0_6"] = "Gegenstands Verzauberungen"
L["GROUPING_ERA_0_7"] = "Verbände"
L["GROUPING_ERA_7_1"] = "Teile"
L["GROUPING_ERA_7_2"] = "Sprengstoff"
L["GROUPING_ERA_7_3"] = "Geräte"
L["GROUPING_ERA_7_5"] = "Stoff"
L["GROUPING_ERA_7_6"] = "Leder"
L["GROUPING_ERA_7_7"] = "Metalle & Stein"
L["GROUPING_ERA_7_8"] = "Fleisch"
L["GROUPING_ERA_7_9"] = "Kräuter"
L["GROUPING_ERA_7_10"] = "Elementar"
L["GROUPING_ERA_7_12"] = "Verzauberungen"
--[[Translation missing --]]
L["ACCOUNT_GOLD_X"] = "Account gold: %s"
--[[Translation missing --]]
L["ADD_A_CORNER_ITEM"] = "Add a corner item"
--[[Translation missing --]]
L["ALL_CHARACTERS"] = "All Characters"
--[[Translation missing --]]
L["AUCTION_HOUSE"] = "Auction House"
--[[Translation missing --]]
L["AUTO_OPEN_CLOSE"] = "Auto Open/Close"
--[[Translation missing --]]
L["AUTO_SORT_ON_OPENING_BAGS"] = "Automatically sort on opening bags"
--[[Translation missing --]]
L["BAG_SLOTS"] = "Bag Slots"
--[[Translation missing --]]
L["BAGANATOR"] = "Baganator"
--[[Translation missing --]]
L["BANK"] = "Bank"
--[[Translation missing --]]
L["BANK_DATA_MISSING_HINT"] = "Bank data missing. Visit a banker with %s to populate this view."
--[[Translation missing --]]
L["BATTLE_PET_BREEDID"] = "Battle Pet BreedID"
--[[Translation missing --]]
L["BATTLE_PET_LEVEL"] = "Battle Pet Level"
--[[Translation missing --]]
L["BINDING_TYPE"] = "Binding Type"
--[[Translation missing --]]
L["BLIZZARD"] = "Blizzard"
--[[Translation missing --]]
L["BOA"] = "BoA"
--[[Translation missing --]]
L["BOE"] = "BoE"
--[[Translation missing --]]
L["BOU"] = "BoU"
--[[Translation missing --]]
L["BUTTONS"] = "Buttons"
--[[Translation missing --]]
L["BUY_REAGENT_BANK"] = "Buy Reagent Bank"
--[[Translation missing --]]
L["CAN_I_MOG_IT"] = "Can I Mog It"
--[[Translation missing --]]
L["CANNOT_ADD_ANY_MORE_ITEMS_TO_THIS_TRADE"] = "Cannot add any more items to this trade"
--[[Translation missing --]]
L["CANNOT_EDIT_GUILD_BANK_TAB_ERROR"] = "You do not have permissions to edit this tab"
--[[Translation missing --]]
L["CANNOT_SEARCH_BY_ITEM_LINK"] = "Cannot search by item link"
--[[Translation missing --]]
L["CANNOT_WITHDRAW_ANY_MORE_ITEMS_FROM_THE_GUILD_BANK"] = "Cannot withdrawl any more items from the guild bank"
--[[Translation missing --]]
L["CHARACTER_PANEL"] = "Character Panel"
--[[Translation missing --]]
L["COMBINE_STACKS_ONLY"] = "Combine Stacks Only"
--[[Translation missing --]]
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BAG"] = "Do you want to transfer ALL items in your bags?"
--[[Translation missing --]]
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BANK"] = "Do you want to transfer ALL items from the bank?"
--[[Translation missing --]]
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_GUILD_BANK"] = "Do you want to transfer ALL items from the guild bank?"
--[[Translation missing --]]
L["COOKING"] = "Cooking"
--[[Translation missing --]]
L["CRAFTING_WINDOW"] = "Crafting Window"
--[[Translation missing --]]
L["CUSTOMISE_BAGANATOR"] = "Customise Baganator"
--[[Translation missing --]]
L["CUSTOMISE_EMPTY_SLOTS"] = "Hide empty slots background"
--[[Translation missing --]]
L["CUSTOMISE_SHOW_TABS"] = "Show tabs of recent characters"
--[[Translation missing --]]
L["DELETE_CHARACTER"] = "Delete Character"
--[[Translation missing --]]
L["DEPOSIT_REAGENTS"] = "Deposit Reagents"
--[[Translation missing --]]
L["ENABLE_BACKPACK_VIEW"] = "Use Baganator backpack view (reload required)"
--[[Translation missing --]]
L["ENABLE_BANK_VIEW"] = "Use Baganator bank view (reload required)"
--[[Translation missing --]]
L["ENABLE_GUILD_VIEW"] = "Use Baganator guild bank view (reload required)"
--[[Translation missing --]]
L["ENCHANTING"] = "Enchanting"
--[[Translation missing --]]
L["ENGINEERING"] = "Engineering"
--[[Translation missing --]]
L["ENGRAVED_RUNE"] = "Engraved Rune"
--[[Translation missing --]]
L["EQUIPMENT_SET"] = "Equipment Set"
--[[Translation missing --]]
L["EXPANSION"] = "Expansion"
--[[Translation missing --]]
L["FISHING"] = "Fishing"
--[[Translation missing --]]
L["FORGE_OF_BONDS"] = "Forge of Bonds"
--[[Translation missing --]]
L["GEMS"] = "Gems"
--[[Translation missing --]]
L["GUILD_BANK"] = "Guild Bank"
--[[Translation missing --]]
L["GUILD_BANK_DATA_MISSING_HINT"] = "This guild bank hasn't been visited yet."
--[[Translation missing --]]
L["GUILD_BANK_NO_TABS"] = "There are no tabs in this guild bank."
--[[Translation missing --]]
L["GUILD_BANK_SORT_METHOD"] = "Guild Bank Sort Method"
--[[Translation missing --]]
L["GUILD_MONEY_LOGS_TOOLTIP_TEXT"] = "See withdrawals and deposits of money for the guild bank"
--[[Translation missing --]]
L["GUILD_MONEY_X"] = "Gold - Total: %s"
--[[Translation missing --]]
L["GUILD_MONEY_X_X"] = "Gold - Withdraw: %s | Total: %s"
--[[Translation missing --]]
L["GUILD_NO_TABS_PURCHASED"] = "No guild bank tabs purchased"
--[[Translation missing --]]
L["GUILD_TAB_INFO_TOOLTIP_TEXT"] = "See any stored information about this tab"
--[[Translation missing --]]
L["GUILD_TAB_LOGS_TOOLTIP_TEXT"] = "See withdrawals and deposits of items for this tab"
--[[Translation missing --]]
L["GUILD_WITHDRAW_DEPOSIT_X_X"] = "Items - Withdraw: %s | Deposit: %s"
--[[Translation missing --]]
L["HERBALISM"] = "Herbalism"
--[[Translation missing --]]
L["HIDE_BOE_STATUS_ON_COMMON"] = "Hide any BoE status on junk/common items"
--[[Translation missing --]]
L["HIDE_IN_TOOLTIPS"] = "Hide in tooltips"
--[[Translation missing --]]
L["HOLD_SHIFT_TO_SHOW_ACCOUNT_TOTAL"] = "<Hold shift to show account total>"
--[[Translation missing --]]
L["ICON_CORNER_PRIORITIES"] = "Icon Corner Priorities"
--[[Translation missing --]]
L["ICON_CORNER_PRIORITIES_EXPLANATION"] = "Choose what information should be shown in each corner of the icon on an item's button and prioritise the most wanted information."
--[[Translation missing --]]
L["ICON_GREY_JUNK_ITEMS"] = "Mark junk items by greying out the icon"
--[[Translation missing --]]
L["ICONS"] = "Icons"
--[[Translation missing --]]
L["INSCRIPTION"] = "Inscription"
--[[Translation missing --]]
L["ITEM_LEVEL"] = "Item Level"
--[[Translation missing --]]
L["ITEM_QUALITY"] = "Item Quality"
--[[Translation missing --]]
L["ITEM_QUALITY_BASIC"] = "Item Quality (basic)"
--[[Translation missing --]]
L["ITEM_QUALITY_ENHANCED"] = "Item Quality (enhanced)"
--[[Translation missing --]]
L["ITEM_TYPE"] = "Item Type"
--[[Translation missing --]]
L["ITEM_TYPE_BASIC"] = "Item Type (basic)"
--[[Translation missing --]]
L["ITEM_TYPE_ENHANCED"] = "Item Type (enhanced)"
--[[Translation missing --]]
L["ITEMS_FLASH_ON_ALT_CLICK"] = "Flash all the same items on [Alt]+Click"
--[[Translation missing --]]
L["JEWELCRAFTING"] = "Jewelcrafting"
--[[Translation missing --]]
L["JUNK"] = "Junk"
--[[Translation missing --]]
L["JUNK_DETECTION"] = "Junk Detection"
--[[Translation missing --]]
L["KEYS"] = "Keys"
--[[Translation missing --]]
L["LEATHERWORKING"] = "Leatherworking"
--[[Translation missing --]]
L["LOCK_INVENTORY_FRAMES"] = "Lock inventory view frames"
--[[Translation missing --]]
L["MAIL"] = "Mail"
--[[Translation missing --]]
L["MINING"] = "Mining"
--[[Translation missing --]]
L["MONEY_LOGS"] = "Money Logs"
--[[Translation missing --]]
L["NO_TRANSACTIONS_AVAILABLE"] = "No Transactions Available"
--[[Translation missing --]]
L["OPEN_OPTIONS"] = "Open Options"
--[[Translation missing --]]
L["PAWN"] = "Pawn"
--[[Translation missing --]]
L["PEDDLER"] = "Peddler"
--[[Translation missing --]]
L["PLACE_BAG_ROW_WITH_MISSING_SLOTS_AT_THE_TOP"] = "Place bag row with missing slots at the top"
--[[Translation missing --]]
L["POOR_QUALITY"] = "Poor quality"
--[[Translation missing --]]
L["QUANTITY"] = "Quantity"
--[[Translation missing --]]
L["REAGENTS"] = "Reagents"
--[[Translation missing --]]
L["REALM_WIDE_GOLD_X"] = "Realm-wide gold: %s"
--[[Translation missing --]]
L["REALM_X_X_X"] = "%s (x%s)"
--[[Translation missing --]]
L["REDUCE_SPACING_BETWEEN_UI_COMPONENTS"] = "Reduce spacing between UI components"
--[[Translation missing --]]
L["REMOVE_INVENTORY_BORDERS"] = "Remove borders from inventory view frames"
--[[Translation missing --]]
L["RESET_POSITIONS"] = "Reset Positions"
--[[Translation missing --]]
L["REVERSE_GROUPS_SORT_ORDER"] = "Reverse groups sort order"
--[[Translation missing --]]
L["SCRAP"] = "Scrap"
--[[Translation missing --]]
L["SCRAPPING_MACHINE"] = "Scrapping Machine"
--[[Translation missing --]]
L["SEARCH_EVERYWHERE"] = "Search Everywhere"
--[[Translation missing --]]
L["SEARCH_EVERYWHERE_TOOLTIP_TEXT_2"] = "Will print the search results to your chat."
--[[Translation missing --]]
L["SEARCH_TRY_X"] = "Search, try %s"
--[[Translation missing --]]
L["SELLJUNK"] = "SellJunk"
--[[Translation missing --]]
L["SHOW_BOA_STATUS"] = "Show equipment BoA status (slow)"
--[[Translation missing --]]
L["SHOW_BOE_STATUS"] = "Show equipment BoE status"
--[[Translation missing --]]
L["SHOW_BUTTONS_ON_ALT"] = "Only show toggle buttons when Alt is held down"
--[[Translation missing --]]
L["SHOW_CAN_I_MOG_IT_ICON"] = "Show Can I Mog It icon when addon enabled"
--[[Translation missing --]]
L["SHOW_CHARACTER_RACE_ICONS"] = "Show character race icons"
--[[Translation missing --]]
L["SHOW_GUILD_BANK_BUTTON_RELOAD_REQUIRED"] = "Show Guild Bank button (reload required)"
--[[Translation missing --]]
L["SHOW_IN_TOOLTIPS"] = "Show in tooltips"
--[[Translation missing --]]
L["SHOW_ITEM_LEVEL"] = "Show equipment item levels"
--[[Translation missing --]]
L["SHOW_PAWN_UPGRADE_ARROW"] = "Show Pawn upgrade arrow when addon enabled"
--[[Translation missing --]]
L["SHOW_SORT_BUTTON"] = "Show Sort Button"
--[[Translation missing --]]
L["SHOW_TRANSFER_BUTTON"] = "Show Transfer button"
--[[Translation missing --]]
L["SOCKET_INTERFACE"] = "Socket Interface"
--[[Translation missing --]]
L["SORT"] = "Sort"
--[[Translation missing --]]
L["SORT_IGNORE_SLOTS_AT_END_NOT_START"] = "Ignore slots at the end, not start, for sorting"
--[[Translation missing --]]
L["SORT_METHOD"] = "Sort Method"
--[[Translation missing --]]
L["SORT_START_AT_BOTTOM"] = "Start the sorted items at the bottom of bag"
--[[Translation missing --]]
L["SORTBAGS"] = "SortBags"
--[[Translation missing --]]
L["SORTING"] = "Sorting"
--[[Translation missing --]]
L["SOUL"] = "Soul"
--[[Translation missing --]]
L["SYNDICATOR_ENABLE_MESSAGE"] = "|cffd1b219Syndicator|r is required to use Baganator."
--[[Translation missing --]]
L["SYNDICATOR_INSTALL_MESSAGE"] = "Use your addon website/client to install |cffd1b219Syndicator|r in order to use Baganator."
--[[Translation missing --]]
L["TAB_INFO"] = "Tab Information"
--[[Translation missing --]]
L["TAB_LOGS"] = "Tab Logs"
--[[Translation missing --]]
L["THAT_ITEM_IS_EQUIPPED"] = "That item is equipped"
--[[Translation missing --]]
L["THAT_ITEM_IS_IN_A_MAILBOX"] = "That item is in a mailbox"
--[[Translation missing --]]
L["THAT_ITEM_IS_IN_VOID_STORAGE"] = "That item is in void storage"
--[[Translation missing --]]
L["THAT_ITEM_IS_LISTED_ON_THE_AUCTION_HOUSE"] = "That item is listed on the auction house"
--[[Translation missing --]]
L["THE_MERCHANT_DOESNT_WANT_ANY_OF_THOSE_ITEMS"] = "The merchant doesn't want any of those items"
--[[Translation missing --]]
L["TL"] = "TL"
--[[Translation missing --]]
L["TO_OPEN_OPTIONS_X"] = "Access options with /bgr"
--[[Translation missing --]]
L["TOOLTIPS"] = "Tooltips"
--[[Translation missing --]]
L["TRADE"] = "Trade"
--[[Translation missing --]]
L["TRADEABLE_LOOT"] = "Tradeable Loot"
--[[Translation missing --]]
L["TRANSFER"] = "Transfer"
--[[Translation missing --]]
L["TRANSFER_BANK_VIEW_TOOLTIP_TEXT"] = "Move searched for items out from the bank into the bags."
--[[Translation missing --]]
L["TRANSFER_GUILD_VIEW_TOOLTIP_TEXT"] = [=[Move searched for items out from the guild bank into the bags.

Transfers are slow due to the underlying guild bank being slow.]=]
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_BANK_TOOLTIP_TEXT"] = "Move searched for items out from the bags into the bank."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_GUILD_TOOLTIP_TEXT"] = [=[Move searched for items out from the bags into the guild bank.

Transfers are slow due to the underlying guild bank being slow.]=]
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_MAIL_TOOLTIP_TEXT"] = "Attach the searched for items to a mail for sending."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_MERCHANT_TOOLTIP_TEXT"] = "Sell searched for items to the merchant (max 12)."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_SCRAPPER_TOOLTIP_TEXT"] = "Place scrappable items into the scrapping machine."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_TRADE_TOOLTIP_TEXT"] = "Add searched for items to the trade window (up to 6 items)."
--[[Translation missing --]]
L["TRANSFERS"] = "Transfers"
--[[Translation missing --]]
L["UNLIMITED"] = "Unlimited"
--[[Translation missing --]]
L["USE_ITEM_QUALITY_COLORS_FOR_ICON_TEXT"] = "Color text on icons in item quality colors"
--[[Translation missing --]]
L["USING_X"] = "Using %s"
--[[Translation missing --]]
L["VENDOR"] = "Vendor"
--[[Translation missing --]]
L["VERSION_COLON_X"] = "Version: %s"
--[[Translation missing --]]
L["VOID_STORAGE"] = "Void Storage"
--[[Translation missing --]]
L["WINDOWS"] = "Windows"
--[[Translation missing --]]
L["X_BAG_COLUMNS"] = "%s Bag Columns"
--[[Translation missing --]]
L["X_BAG_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "%s regular bag slots to ignore when sorting (character specific)"
--[[Translation missing --]]
L["X_BANK_COLUMNS"] = "%s Bank Columns"
--[[Translation missing --]]
L["X_BANK_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "%s regular bank slots to ignore when sorting (character specific)"
--[[Translation missing --]]
L["X_GUILD_COLUMNS"] = "%s Guild Bank Columns"
--[[Translation missing --]]
L["X_ICON_SIZE"] = "%spx Icon Size"
--[[Translation missing --]]
L["X_ICON_TEXT_FONT_SIZE"] = "%spt Icon Font Size"
--[[Translation missing --]]
L["X_INFORMATION"] = "%s Information"
--[[Translation missing --]]
L["X_LOGS"] = "%s Logs"
--[[Translation missing --]]
L["X_TRANSPARENCY"] = "%s%% Transparency"
--[[Translation missing --]]
L["XS_BAGS"] = "%s's Bags"
--[[Translation missing --]]
L["XS_BANK"] = "%s's Bank"
--[[Translation missing --]]
L["XS_BANK_AND_BAGS"] = "%s's Bank and Bags"
--[[Translation missing --]]
L["XS_GUILD_BANK"] = "%s's Guild Bank"


local L = Locales.ruRU

-- 1.14.2 port: skins
L["THEME"] = "Тема"
L["DARK"] = "Темный"
L["SQUARE_ICONS"] = "Квадратные иконки"

-- 1.14.2 port: new items and the Recent category
L["NEW_ITEMS_FLASHING_ANIMATION"] = "Анимация для новых предметов"
L["CATEGORY_RECENT"] = "Недавнее"
L["CATEGORY_RECENT_AUTO"] = "Недавнее (авто)"
L["RECENT_TIMER"] = "Таймер недавнего"
L["RECENT_INCLUDE_OWNED"] = "Включать имеющееся"
L["IMMEDIATE"] = "Мгновенно"
L["FOREVER"] = "Навсегда"
L["RECENT_HEADER_CLICK_MESSAGE"] = "Клик по заголовку для немедленной очистки."
L["CLICK_TO_CLEAR_RECENT"] = "<Клик для очистки недавнего>"

-- 1.14.2 port: fading at the vendor and auction house
L["FADE_ITEMS_NOT_MATCHING_SITUATION"] = "Затенять неподходящее ситуации"

-- 1.14.2 port: saved searches
L["SEARCH_BOX"] = "Окно поиска"
L["SAVED_SEARCHES"] = "Сохраненные поиски"
L["SAVE_SEARCH"] = "Сохранить поиск"
L["CHOOSE_A_LABEL_FOR_THIS_SEARCH"] = "Выберите метку для этого поиска"
L["NOTHING_TO_SAVE"] = "Нечего сохранять"

-- 1.14.2 port: Unusable items
L["MARK_UNUSABLE_ITEMS_IN_RED"] = "Помечать непригодное красным"

-- 1.14.2 port: Categories options page
L["BAG_VIEW_TYPE"] = "Тип отображения сумок"
L["BANK_VIEW_TYPE"] = "Тип отображения банка"
L["SINGLE_BAG"] = "Единая сумка"
L["CATEGORY_GROUPS"] = "По категориям"
L["CATEGORY_SPACING"] = "Расстояние между категориями"
L["GROUP_IDENTICAL_ITEMS"] = "Группировать идентичные предметы"
L["CATEGORY_SORT_METHOD"] = "Метод сорт. категорий"
L["CATEGORIES"] = "Категории"
L["SHOW_ADD_BUTTONS"] = "Кнопки добавления"
L["DRAGGING"] = "При перетаскивании"
L["DRAGGING_THEN_ALT"] = "Перетаскивание и Alt"
L["NEVER"] = "Никогда"
L["SLOT"] = "Ячейка"
L["TYPE"] = "Тип"
L["QUALITY"] = "Качество"
L["HIDDEN"] = "Скрыто"
L["SHOW_NAME_PREFIX"] = "Префикс имени"
L["LOW"] = "Низкий"
L["NORMAL"] = "Обычный"
L["HIGH"] = "Средний"
L["HIGHER"] = "Выше сред."
L["HIGHEST"] = "Высокий"
L["PRIORITY"] = "Приоритет"
L["BACKPACK"] = "Рюкзак"
L["CHARACTER_BANK"] = "Банк персонажа"
L["GROUP_BY"] = "Группировка по"
L["SHOW_IN"] = "Показывать в"
L["NEW_CATEGORY"] = "Новая категория"
L["NEW_SECTION"] = "Новая секция"
L["ITEMS"] = "Предметы"
L["ADD_IDS"] = "Добавить ID"
L["ADD_ITEM_IDS_MESSAGE"] = "Добавьте список ID предметов"
L["RIGHT_CLICK_TO_REMOVE"] = "<ПКМ для удаления>"
L["ITEM_INFORMATION_MISSING"] = "Нет информации о предмете"
L["INVALID_CATEGORY_IMPORT_FORMAT"] = "Неверный формат импорта"
L["INVALID_IMPORT"] = "Неверный импорт"
L["IMPORT"] = "Импорт"
L["EXPORT"] = "Экспорт"
L["INSERT_OR_CREATE"] = "Вставить или создать"
L["CREATE_NEW_CATEGORY"] = "Новая категория..."
L["CREATE_NEW_SECTION"] = "Новая секция..."
L["CREATE_NEW_DIVIDER"] = "Новый разделитель..."
L["MOVE"] = "Передвинуть"
L["GROUP_EMPTY_SLOTS"] = "Груп. пустые слоты"
L["CHANGE_COLOR"] = "Изменить цвет"
L["RIGHT_CLICK_TO_RESET"] = "<ПКМ для сброса>"
L["ENABLE_CATEGORY_MODE_WARNING"] = "Вы должны включить отображение категорий, если хотите их использовать"
L["PASTE_YOUR_IMPORT_STRING_HERE"] = "Вставьте сюда строку импорта"
L["CTRL_C_TO_COPY"] = "Ctrl+C для копирования"

-- 1.14.2 port: category views
L["CATEGORY_SPELL_REAGENT"] = "Реагент заклинания"
L["CATEGORY_HEARTHSTONE"] = "Камень возвращения"
L["CATEGORY_EQUIPMENT_SETS_AUTO"] = "Комплекты экип. (авто)"
L["CATEGORY_EQUIPMENT_SET"] = "Комплект экипировки"
L["CATEGORY_BAG"] = "Сумка"
L["CATEGORY_OTHER"] = "Прочее"
L["CATEGORY_JUNK"] = "Хлам"
L["CATEGORY_INVENTORY_SLOTS_AUTO"] = "Слоты инвентаря (авто)"
L["EMPTY"] = "Пусто"
L["SECTION_EQUIPMENT"] = "Снаряжение"
L["SECTION_CRAFTING"] = "Изготовление"
L["ADD_TO_CATEGORY"] = "Добавить в категорию"
L["REMOVE_FROM_CATEGORY"] = "Убрать из категории"
L["RIGHT_CLICK_TO_TRANSFER"] = "<ПКМ для переноса>"
L["RIGHT_CLICK_TO_VENDOR_12"] = "<ПКМ для торговли (лимит - 12 предметов)>"
L["GROUPING_ERA_0_1"] = "Зелье"
L["GROUPING_ERA_0_2"] = "Эликсир"
L["GROUPING_ERA_0_3"] = "Настой"
L["GROUPING_ERA_0_4"] = "Свиток"
L["GROUPING_ERA_0_5"] = "Еда и напитки"
L["GROUPING_ERA_0_6"] = "Улучшение"
L["GROUPING_ERA_0_7"] = "Бинты"
L["GROUPING_ERA_7_1"] = "Детали"
L["GROUPING_ERA_7_2"] = "Взрывчатка"
L["GROUPING_ERA_7_3"] = "Устройства"
L["GROUPING_ERA_7_5"] = "Ткань"
L["GROUPING_ERA_7_6"] = "Кожа"
L["GROUPING_ERA_7_7"] = "Металл и камни"
L["GROUPING_ERA_7_8"] = "Мясо"
L["GROUPING_ERA_7_9"] = "Травы"
L["GROUPING_ERA_7_10"] = "Элементаль"
L["GROUPING_ERA_7_12"] = "Наложение чар"
--[[Translation missing --]]
L["ACCOUNT_GOLD_X"] = "Account gold: %s"
--[[Translation missing --]]
L["ADD_A_CORNER_ITEM"] = "Add a corner item"
--[[Translation missing --]]
L["ALL_CHARACTERS"] = "All Characters"
--[[Translation missing --]]
L["AUCTION_HOUSE"] = "Auction House"
--[[Translation missing --]]
L["AUTO_OPEN_CLOSE"] = "Auto Open/Close"
--[[Translation missing --]]
L["AUTO_SORT_ON_OPENING_BAGS"] = "Automatically sort on opening bags"
--[[Translation missing --]]
L["BAG_SLOTS"] = "Bag Slots"
--[[Translation missing --]]
L["BAGANATOR"] = "Baganator"
--[[Translation missing --]]
L["BANK"] = "Bank"
--[[Translation missing --]]
L["BANK_DATA_MISSING_HINT"] = "Bank data missing. Visit a banker with %s to populate this view."
--[[Translation missing --]]
L["BATTLE_PET_BREEDID"] = "Battle Pet BreedID"
--[[Translation missing --]]
L["BATTLE_PET_LEVEL"] = "Battle Pet Level"
--[[Translation missing --]]
L["BINDING_TYPE"] = "Binding Type"
--[[Translation missing --]]
L["BLIZZARD"] = "Blizzard"
--[[Translation missing --]]
L["BOA"] = "BoA"
--[[Translation missing --]]
L["BOE"] = "BoE"
--[[Translation missing --]]
L["BOU"] = "BoU"
--[[Translation missing --]]
L["BUTTONS"] = "Buttons"
--[[Translation missing --]]
L["BUY_REAGENT_BANK"] = "Buy Reagent Bank"
--[[Translation missing --]]
L["CAN_I_MOG_IT"] = "Can I Mog It"
--[[Translation missing --]]
L["CANNOT_ADD_ANY_MORE_ITEMS_TO_THIS_TRADE"] = "Cannot add any more items to this trade"
--[[Translation missing --]]
L["CANNOT_EDIT_GUILD_BANK_TAB_ERROR"] = "You do not have permissions to edit this tab"
--[[Translation missing --]]
L["CANNOT_SEARCH_BY_ITEM_LINK"] = "Cannot search by item link"
--[[Translation missing --]]
L["CANNOT_WITHDRAW_ANY_MORE_ITEMS_FROM_THE_GUILD_BANK"] = "Cannot withdrawl any more items from the guild bank"
--[[Translation missing --]]
L["CHARACTER_PANEL"] = "Character Panel"
--[[Translation missing --]]
L["COMBINE_STACKS_ONLY"] = "Combine Stacks Only"
--[[Translation missing --]]
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BAG"] = "Do you want to transfer ALL items in your bags?"
--[[Translation missing --]]
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BANK"] = "Do you want to transfer ALL items from the bank?"
--[[Translation missing --]]
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_GUILD_BANK"] = "Do you want to transfer ALL items from the guild bank?"
--[[Translation missing --]]
L["COOKING"] = "Cooking"
--[[Translation missing --]]
L["CRAFTING_WINDOW"] = "Crafting Window"
--[[Translation missing --]]
L["CUSTOMISE_BAGANATOR"] = "Customise Baganator"
--[[Translation missing --]]
L["CUSTOMISE_EMPTY_SLOTS"] = "Hide empty slots background"
--[[Translation missing --]]
L["CUSTOMISE_SHOW_TABS"] = "Show tabs of recent characters"
--[[Translation missing --]]
L["DELETE_CHARACTER"] = "Delete Character"
--[[Translation missing --]]
L["DEPOSIT_REAGENTS"] = "Deposit Reagents"
--[[Translation missing --]]
L["ENABLE_BACKPACK_VIEW"] = "Use Baganator backpack view (reload required)"
--[[Translation missing --]]
L["ENABLE_BANK_VIEW"] = "Use Baganator bank view (reload required)"
--[[Translation missing --]]
L["ENABLE_GUILD_VIEW"] = "Use Baganator guild bank view (reload required)"
--[[Translation missing --]]
L["ENCHANTING"] = "Enchanting"
--[[Translation missing --]]
L["ENGINEERING"] = "Engineering"
--[[Translation missing --]]
L["ENGRAVED_RUNE"] = "Engraved Rune"
--[[Translation missing --]]
L["EQUIPMENT_SET"] = "Equipment Set"
--[[Translation missing --]]
L["EXPANSION"] = "Expansion"
--[[Translation missing --]]
L["FISHING"] = "Fishing"
--[[Translation missing --]]
L["FORGE_OF_BONDS"] = "Forge of Bonds"
--[[Translation missing --]]
L["GEMS"] = "Gems"
--[[Translation missing --]]
L["GUILD_BANK"] = "Guild Bank"
--[[Translation missing --]]
L["GUILD_BANK_DATA_MISSING_HINT"] = "This guild bank hasn't been visited yet."
--[[Translation missing --]]
L["GUILD_BANK_NO_TABS"] = "There are no tabs in this guild bank."
--[[Translation missing --]]
L["GUILD_BANK_SORT_METHOD"] = "Guild Bank Sort Method"
--[[Translation missing --]]
L["GUILD_MONEY_LOGS_TOOLTIP_TEXT"] = "See withdrawals and deposits of money for the guild bank"
--[[Translation missing --]]
L["GUILD_MONEY_X"] = "Gold - Total: %s"
--[[Translation missing --]]
L["GUILD_MONEY_X_X"] = "Gold - Withdraw: %s | Total: %s"
--[[Translation missing --]]
L["GUILD_NO_TABS_PURCHASED"] = "No guild bank tabs purchased"
--[[Translation missing --]]
L["GUILD_TAB_INFO_TOOLTIP_TEXT"] = "See any stored information about this tab"
--[[Translation missing --]]
L["GUILD_TAB_LOGS_TOOLTIP_TEXT"] = "See withdrawals and deposits of items for this tab"
--[[Translation missing --]]
L["GUILD_WITHDRAW_DEPOSIT_X_X"] = "Items - Withdraw: %s | Deposit: %s"
--[[Translation missing --]]
L["HERBALISM"] = "Herbalism"
--[[Translation missing --]]
L["HIDE_BOE_STATUS_ON_COMMON"] = "Hide any BoE status on junk/common items"
--[[Translation missing --]]
L["HIDE_IN_TOOLTIPS"] = "Hide in tooltips"
--[[Translation missing --]]
L["HOLD_SHIFT_TO_SHOW_ACCOUNT_TOTAL"] = "<Hold shift to show account total>"
--[[Translation missing --]]
L["ICON_CORNER_PRIORITIES"] = "Icon Corner Priorities"
--[[Translation missing --]]
L["ICON_CORNER_PRIORITIES_EXPLANATION"] = "Choose what information should be shown in each corner of the icon on an item's button and prioritise the most wanted information."
--[[Translation missing --]]
L["ICON_GREY_JUNK_ITEMS"] = "Mark junk items by greying out the icon"
--[[Translation missing --]]
L["ICONS"] = "Icons"
--[[Translation missing --]]
L["INSCRIPTION"] = "Inscription"
--[[Translation missing --]]
L["ITEM_LEVEL"] = "Item Level"
--[[Translation missing --]]
L["ITEM_QUALITY"] = "Item Quality"
--[[Translation missing --]]
L["ITEM_QUALITY_BASIC"] = "Item Quality (basic)"
--[[Translation missing --]]
L["ITEM_QUALITY_ENHANCED"] = "Item Quality (enhanced)"
--[[Translation missing --]]
L["ITEM_TYPE"] = "Item Type"
--[[Translation missing --]]
L["ITEM_TYPE_BASIC"] = "Item Type (basic)"
--[[Translation missing --]]
L["ITEM_TYPE_ENHANCED"] = "Item Type (enhanced)"
--[[Translation missing --]]
L["ITEMS_FLASH_ON_ALT_CLICK"] = "Flash all the same items on [Alt]+Click"
--[[Translation missing --]]
L["JEWELCRAFTING"] = "Jewelcrafting"
--[[Translation missing --]]
L["JUNK"] = "Junk"
--[[Translation missing --]]
L["JUNK_DETECTION"] = "Junk Detection"
--[[Translation missing --]]
L["KEYS"] = "Keys"
--[[Translation missing --]]
L["LEATHERWORKING"] = "Leatherworking"
--[[Translation missing --]]
L["LOCK_INVENTORY_FRAMES"] = "Lock inventory view frames"
--[[Translation missing --]]
L["MAIL"] = "Mail"
--[[Translation missing --]]
L["MINING"] = "Mining"
--[[Translation missing --]]
L["MONEY_LOGS"] = "Money Logs"
--[[Translation missing --]]
L["NO_TRANSACTIONS_AVAILABLE"] = "No Transactions Available"
--[[Translation missing --]]
L["OPEN_OPTIONS"] = "Open Options"
--[[Translation missing --]]
L["PAWN"] = "Pawn"
--[[Translation missing --]]
L["PEDDLER"] = "Peddler"
--[[Translation missing --]]
L["PLACE_BAG_ROW_WITH_MISSING_SLOTS_AT_THE_TOP"] = "Place bag row with missing slots at the top"
--[[Translation missing --]]
L["POOR_QUALITY"] = "Poor quality"
--[[Translation missing --]]
L["QUANTITY"] = "Quantity"
--[[Translation missing --]]
L["REAGENTS"] = "Reagents"
--[[Translation missing --]]
L["REALM_WIDE_GOLD_X"] = "Realm-wide gold: %s"
--[[Translation missing --]]
L["REALM_X_X_X"] = "%s (x%s)"
--[[Translation missing --]]
L["REDUCE_SPACING_BETWEEN_UI_COMPONENTS"] = "Reduce spacing between UI components"
--[[Translation missing --]]
L["REMOVE_INVENTORY_BORDERS"] = "Remove borders from inventory view frames"
--[[Translation missing --]]
L["RESET_POSITIONS"] = "Reset Positions"
--[[Translation missing --]]
L["REVERSE_GROUPS_SORT_ORDER"] = "Reverse groups sort order"
--[[Translation missing --]]
L["SCRAP"] = "Scrap"
--[[Translation missing --]]
L["SCRAPPING_MACHINE"] = "Scrapping Machine"
--[[Translation missing --]]
L["SEARCH_EVERYWHERE"] = "Search Everywhere"
--[[Translation missing --]]
L["SEARCH_EVERYWHERE_TOOLTIP_TEXT_2"] = "Will print the search results to your chat."
--[[Translation missing --]]
L["SEARCH_TRY_X"] = "Search, try %s"
--[[Translation missing --]]
L["SELLJUNK"] = "SellJunk"
--[[Translation missing --]]
L["SHOW_BOA_STATUS"] = "Show equipment BoA status (slow)"
--[[Translation missing --]]
L["SHOW_BOE_STATUS"] = "Show equipment BoE status"
--[[Translation missing --]]
L["SHOW_BUTTONS_ON_ALT"] = "Only show toggle buttons when Alt is held down"
--[[Translation missing --]]
L["SHOW_CAN_I_MOG_IT_ICON"] = "Show Can I Mog It icon when addon enabled"
--[[Translation missing --]]
L["SHOW_CHARACTER_RACE_ICONS"] = "Show character race icons"
--[[Translation missing --]]
L["SHOW_GUILD_BANK_BUTTON_RELOAD_REQUIRED"] = "Show Guild Bank button (reload required)"
--[[Translation missing --]]
L["SHOW_IN_TOOLTIPS"] = "Show in tooltips"
--[[Translation missing --]]
L["SHOW_ITEM_LEVEL"] = "Show equipment item levels"
--[[Translation missing --]]
L["SHOW_PAWN_UPGRADE_ARROW"] = "Show Pawn upgrade arrow when addon enabled"
--[[Translation missing --]]
L["SHOW_SORT_BUTTON"] = "Show Sort Button"
--[[Translation missing --]]
L["SHOW_TRANSFER_BUTTON"] = "Show Transfer button"
--[[Translation missing --]]
L["SOCKET_INTERFACE"] = "Socket Interface"
--[[Translation missing --]]
L["SORT"] = "Sort"
--[[Translation missing --]]
L["SORT_IGNORE_SLOTS_AT_END_NOT_START"] = "Ignore slots at the end, not start, for sorting"
--[[Translation missing --]]
L["SORT_METHOD"] = "Sort Method"
--[[Translation missing --]]
L["SORT_START_AT_BOTTOM"] = "Start the sorted items at the bottom of bag"
--[[Translation missing --]]
L["SORTBAGS"] = "SortBags"
--[[Translation missing --]]
L["SORTING"] = "Sorting"
--[[Translation missing --]]
L["SOUL"] = "Soul"
--[[Translation missing --]]
L["SYNDICATOR_ENABLE_MESSAGE"] = "|cffd1b219Syndicator|r is required to use Baganator."
--[[Translation missing --]]
L["SYNDICATOR_INSTALL_MESSAGE"] = "Use your addon website/client to install |cffd1b219Syndicator|r in order to use Baganator."
--[[Translation missing --]]
L["TAB_INFO"] = "Tab Information"
--[[Translation missing --]]
L["TAB_LOGS"] = "Tab Logs"
--[[Translation missing --]]
L["THAT_ITEM_IS_EQUIPPED"] = "That item is equipped"
--[[Translation missing --]]
L["THAT_ITEM_IS_IN_A_MAILBOX"] = "That item is in a mailbox"
--[[Translation missing --]]
L["THAT_ITEM_IS_IN_VOID_STORAGE"] = "That item is in void storage"
--[[Translation missing --]]
L["THAT_ITEM_IS_LISTED_ON_THE_AUCTION_HOUSE"] = "That item is listed on the auction house"
--[[Translation missing --]]
L["THE_MERCHANT_DOESNT_WANT_ANY_OF_THOSE_ITEMS"] = "The merchant doesn't want any of those items"
--[[Translation missing --]]
L["TL"] = "TL"
--[[Translation missing --]]
L["TO_OPEN_OPTIONS_X"] = "Access options with /bgr"
--[[Translation missing --]]
L["TOOLTIPS"] = "Tooltips"
--[[Translation missing --]]
L["TRADE"] = "Trade"
--[[Translation missing --]]
L["TRADEABLE_LOOT"] = "Tradeable Loot"
--[[Translation missing --]]
L["TRANSFER"] = "Transfer"
--[[Translation missing --]]
L["TRANSFER_BANK_VIEW_TOOLTIP_TEXT"] = "Move searched for items out from the bank into the bags."
--[[Translation missing --]]
L["TRANSFER_GUILD_VIEW_TOOLTIP_TEXT"] = [=[Move searched for items out from the guild bank into the bags.

Transfers are slow due to the underlying guild bank being slow.]=]
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_BANK_TOOLTIP_TEXT"] = "Move searched for items out from the bags into the bank."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_GUILD_TOOLTIP_TEXT"] = [=[Move searched for items out from the bags into the guild bank.

Transfers are slow due to the underlying guild bank being slow.]=]
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_MAIL_TOOLTIP_TEXT"] = "Attach the searched for items to a mail for sending."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_MERCHANT_TOOLTIP_TEXT"] = "Sell searched for items to the merchant (max 12)."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_SCRAPPER_TOOLTIP_TEXT"] = "Place scrappable items into the scrapping machine."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_TRADE_TOOLTIP_TEXT"] = "Add searched for items to the trade window (up to 6 items)."
--[[Translation missing --]]
L["TRANSFERS"] = "Transfers"
--[[Translation missing --]]
L["UNLIMITED"] = "Unlimited"
--[[Translation missing --]]
L["USE_ITEM_QUALITY_COLORS_FOR_ICON_TEXT"] = "Color text on icons in item quality colors"
--[[Translation missing --]]
L["USING_X"] = "Using %s"
--[[Translation missing --]]
L["VENDOR"] = "Vendor"
--[[Translation missing --]]
L["VERSION_COLON_X"] = "Version: %s"
--[[Translation missing --]]
L["VOID_STORAGE"] = "Void Storage"
--[[Translation missing --]]
L["WINDOWS"] = "Windows"
--[[Translation missing --]]
L["X_BAG_COLUMNS"] = "%s Bag Columns"
--[[Translation missing --]]
L["X_BAG_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "%s regular bag slots to ignore when sorting (character specific)"
--[[Translation missing --]]
L["X_BANK_COLUMNS"] = "%s Bank Columns"
--[[Translation missing --]]
L["X_BANK_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "%s regular bank slots to ignore when sorting (character specific)"
--[[Translation missing --]]
L["X_GUILD_COLUMNS"] = "%s Guild Bank Columns"
--[[Translation missing --]]
L["X_ICON_SIZE"] = "%spx Icon Size"
--[[Translation missing --]]
L["X_ICON_TEXT_FONT_SIZE"] = "%spt Icon Font Size"
--[[Translation missing --]]
L["X_INFORMATION"] = "%s Information"
--[[Translation missing --]]
L["X_LOGS"] = "%s Logs"
--[[Translation missing --]]
L["X_TRANSPARENCY"] = "%s%% Transparency"
--[[Translation missing --]]
L["XS_BAGS"] = "%s's Bags"
--[[Translation missing --]]
L["XS_BANK"] = "%s's Bank"
--[[Translation missing --]]
L["XS_BANK_AND_BAGS"] = "%s's Bank and Bags"
--[[Translation missing --]]
L["XS_GUILD_BANK"] = "%s's Guild Bank"


local L = Locales.esES

-- 1.14.2 port: skins
L["THEME"] = "Tema"
L["DARK"] = "Oscuro"
L["SQUARE_ICONS"] = "Iconos cuadrados"

-- 1.14.2 port: new items and the Recent category
L["NEW_ITEMS_FLASHING_ANIMATION"] = "Animación intermitente para objetos nuevos"
L["CATEGORY_RECENT"] = "Recientes"
L["CATEGORY_RECENT_AUTO"] = "Recientes (Auto)"
L["RECENT_TIMER"] = "Temporizador reciente"
L["RECENT_INCLUDE_OWNED"] = "Incluir lo poseído"
L["IMMEDIATE"] = "Inmediatamente"
L["FOREVER"] = "Para siempre"
L["RECENT_HEADER_CLICK_MESSAGE"] = "Haz clic en el título para eliminarlo inmediatamente."
L["CLICK_TO_CLEAR_RECENT"] = "<Haz clic para borrar recientes>"

-- 1.14.2 port: fading at the vendor and auction house
L["FADE_ITEMS_NOT_MATCHING_SITUATION"] = "Desvanecer objetos que no coinciden"

-- 1.14.2 port: saved searches
L["SEARCH_BOX"] = "Cuadro de búsqueda"
L["SAVED_SEARCHES"] = "Búsquedas guardadas"
L["SAVE_SEARCH"] = "Guardar búsqueda"
L["CHOOSE_A_LABEL_FOR_THIS_SEARCH"] = "Elige una etiqueta para esta búsqueda"
L["NOTHING_TO_SAVE"] = "Nada que guardar"

-- 1.14.2 port: Unusable items
L["MARK_UNUSABLE_ITEMS_IN_RED"] = "Marcar objetos no utilizables en rojo"

-- 1.14.2 port: Categories options page
L["BAG_VIEW_TYPE"] = "Tipo de vista de bolsas"
L["BANK_VIEW_TYPE"] = "Tipo de vista de banco"
L["SINGLE_BAG"] = "Una sola bolsa"
L["CATEGORY_GROUPS"] = "Grupos de categoría"
L["CATEGORY_SPACING"] = "Espacio entre categorías"
L["GROUP_IDENTICAL_ITEMS"] = "Agrupar objetos idénticos"
L["CATEGORY_SORT_METHOD"] = "Método de ordenación por categoría"
L["CATEGORIES"] = "Categorías"
L["SHOW_ADD_BUTTONS"] = "Mostrar botones de añadir"
L["DRAGGING"] = "Al arrastrar"
L["DRAGGING_THEN_ALT"] = "Arrastrar y presiona Alt"
L["NEVER"] = "Nunca"
L["SLOT"] = "Casilla"
L["TYPE"] = "Tipo"
L["QUALITY"] = "Calidad"
L["HIDDEN"] = "Oculto"
L["SHOW_NAME_PREFIX"] = "Mostrar prefijo del nombre"
L["LOW"] = "Bajo"
L["NORMAL"] = "Normal"
L["HIGH"] = "Alto"
L["HIGHER"] = "Más alto"
L["HIGHEST"] = "Altísimo"
L["PRIORITY"] = "Prioridad"
L["BACKPACK"] = "Mochila"
L["CHARACTER_BANK"] = "Banco de personaje"
L["GROUP_BY"] = "Agrupar por"
L["SHOW_IN"] = "Mostrar en"
L["NEW_CATEGORY"] = "Nueva categoría"
L["NEW_SECTION"] = "Nueva sección"
L["ITEMS"] = "Objetos"
L["ADD_IDS"] = "Añadir IDs"
L["ADD_ITEM_IDS_MESSAGE"] = "Añadir una lista de objetos utilizando ID de objetos"
L["RIGHT_CLICK_TO_REMOVE"] = "<Haz clic derecho para eliminar>"
L["ITEM_INFORMATION_MISSING"] = "Falta información del objeto"
L["INVALID_CATEGORY_IMPORT_FORMAT"] = "Formato de importación de categoría no válido"
L["INVALID_IMPORT"] = "Importación no válida"
L["IMPORT"] = "Importar"
L["EXPORT"] = "Exportar"
L["INSERT_OR_CREATE"] = "Introducir o crear"
L["CREATE_NEW_CATEGORY"] = "Crear nueva categoría..."
L["CREATE_NEW_SECTION"] = "Crear nueva sección..."
L["CREATE_NEW_DIVIDER"] = "Crear un nuevo divisor..."
L["MOVE"] = "Mover"
L["GROUP_EMPTY_SLOTS"] = "Agrupar en ranuras vacías"
L["CHANGE_COLOR"] = "Cambiar color"
L["RIGHT_CLICK_TO_RESET"] = "<Haz clic derecho para restablecer>"
L["ENABLE_CATEGORY_MODE_WARNING"] = "Debes activar la vista por categorías si desea utilizarlas"
L["PASTE_YOUR_IMPORT_STRING_HERE"] = "Pega aquí tu código de importación"
L["CTRL_C_TO_COPY"] = "Ctrl+C para copiar"

-- 1.14.2 port: category views
L["CATEGORY_SPELL_REAGENT"] = "Componente de hechizo"
L["CATEGORY_HEARTHSTONE"] = "Piedras de hogar"
L["CATEGORY_EQUIPMENT_SETS_AUTO"] = "Conjuntos de equipo (Auto)"
L["CATEGORY_EQUIPMENT_SET"] = "Conjuntos de equipo"
L["CATEGORY_BAG"] = "Bolsas"
L["CATEGORY_OTHER"] = "Otros"
L["CATEGORY_JUNK"] = "Chatarra"
L["CATEGORY_INVENTORY_SLOTS_AUTO"] = "Ranuras de inventario (Auto)"
L["EMPTY"] = "Libre"
L["SECTION_EQUIPMENT"] = "Equipo"
L["SECTION_CRAFTING"] = "Fabricación"
L["ADD_TO_CATEGORY"] = "Añadir a categoría"
L["REMOVE_FROM_CATEGORY"] = "Eliminar de la categoría"
L["RIGHT_CLICK_TO_TRANSFER"] = "<Haz clic derecho para transferir>"
L["RIGHT_CLICK_TO_VENDOR_12"] = "<Haz clic derecho para vender (límite de 12 objetos)>"
L["GROUPING_ERA_0_1"] = "Poción"
L["GROUPING_ERA_0_2"] = "Elixir"
L["GROUPING_ERA_0_3"] = "Frasco"
L["GROUPING_ERA_0_4"] = "Pergamino"
L["GROUPING_ERA_0_5"] = "Comida y bebida"
L["GROUPING_ERA_0_6"] = "Mejora de objeto"
L["GROUPING_ERA_0_7"] = "Vendajes"
L["GROUPING_ERA_7_1"] = "Piezas"
L["GROUPING_ERA_7_2"] = "Explosivos"
L["GROUPING_ERA_7_3"] = "Dispositivos"
L["GROUPING_ERA_7_5"] = "Tela"
L["GROUPING_ERA_7_6"] = "Cuero"
L["GROUPING_ERA_7_7"] = "Metal y piedra"
L["GROUPING_ERA_7_8"] = "Carne"
L["GROUPING_ERA_7_9"] = "Hierba"
L["GROUPING_ERA_7_10"] = "Elemental"
L["GROUPING_ERA_7_12"] = "Encantamiento"
--[[Translation missing --]]
L["ACCOUNT_GOLD_X"] = "Account gold: %s"
--[[Translation missing --]]
L["ADD_A_CORNER_ITEM"] = "Add a corner item"
--[[Translation missing --]]
L["ALL_CHARACTERS"] = "All Characters"
--[[Translation missing --]]
L["AUCTION_HOUSE"] = "Auction House"
--[[Translation missing --]]
L["AUTO_OPEN_CLOSE"] = "Auto Open/Close"
--[[Translation missing --]]
L["AUTO_SORT_ON_OPENING_BAGS"] = "Automatically sort on opening bags"
--[[Translation missing --]]
L["BAG_SLOTS"] = "Bag Slots"
--[[Translation missing --]]
L["BAGANATOR"] = "Baganator"
--[[Translation missing --]]
L["BANK"] = "Bank"
--[[Translation missing --]]
L["BANK_DATA_MISSING_HINT"] = "Bank data missing. Visit a banker with %s to populate this view."
--[[Translation missing --]]
L["BATTLE_PET_BREEDID"] = "Battle Pet BreedID"
--[[Translation missing --]]
L["BATTLE_PET_LEVEL"] = "Battle Pet Level"
--[[Translation missing --]]
L["BINDING_TYPE"] = "Binding Type"
--[[Translation missing --]]
L["BLIZZARD"] = "Blizzard"
--[[Translation missing --]]
L["BOA"] = "BoA"
--[[Translation missing --]]
L["BOE"] = "BoE"
--[[Translation missing --]]
L["BOU"] = "BoU"
--[[Translation missing --]]
L["BUTTONS"] = "Buttons"
--[[Translation missing --]]
L["BUY_REAGENT_BANK"] = "Buy Reagent Bank"
--[[Translation missing --]]
L["CAN_I_MOG_IT"] = "Can I Mog It"
--[[Translation missing --]]
L["CANNOT_ADD_ANY_MORE_ITEMS_TO_THIS_TRADE"] = "Cannot add any more items to this trade"
--[[Translation missing --]]
L["CANNOT_EDIT_GUILD_BANK_TAB_ERROR"] = "You do not have permissions to edit this tab"
--[[Translation missing --]]
L["CANNOT_SEARCH_BY_ITEM_LINK"] = "Cannot search by item link"
--[[Translation missing --]]
L["CANNOT_WITHDRAW_ANY_MORE_ITEMS_FROM_THE_GUILD_BANK"] = "Cannot withdrawl any more items from the guild bank"
--[[Translation missing --]]
L["CHARACTER_PANEL"] = "Character Panel"
--[[Translation missing --]]
L["COMBINE_STACKS_ONLY"] = "Combine Stacks Only"
--[[Translation missing --]]
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BAG"] = "Do you want to transfer ALL items in your bags?"
--[[Translation missing --]]
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BANK"] = "Do you want to transfer ALL items from the bank?"
--[[Translation missing --]]
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_GUILD_BANK"] = "Do you want to transfer ALL items from the guild bank?"
--[[Translation missing --]]
L["COOKING"] = "Cooking"
--[[Translation missing --]]
L["CRAFTING_WINDOW"] = "Crafting Window"
--[[Translation missing --]]
L["CUSTOMISE_BAGANATOR"] = "Customise Baganator"
--[[Translation missing --]]
L["CUSTOMISE_EMPTY_SLOTS"] = "Hide empty slots background"
--[[Translation missing --]]
L["CUSTOMISE_SHOW_TABS"] = "Show tabs of recent characters"
--[[Translation missing --]]
L["DELETE_CHARACTER"] = "Delete Character"
--[[Translation missing --]]
L["DEPOSIT_REAGENTS"] = "Deposit Reagents"
--[[Translation missing --]]
L["ENABLE_BACKPACK_VIEW"] = "Use Baganator backpack view (reload required)"
--[[Translation missing --]]
L["ENABLE_BANK_VIEW"] = "Use Baganator bank view (reload required)"
--[[Translation missing --]]
L["ENABLE_GUILD_VIEW"] = "Use Baganator guild bank view (reload required)"
--[[Translation missing --]]
L["ENCHANTING"] = "Enchanting"
--[[Translation missing --]]
L["ENGINEERING"] = "Engineering"
--[[Translation missing --]]
L["ENGRAVED_RUNE"] = "Engraved Rune"
--[[Translation missing --]]
L["EQUIPMENT_SET"] = "Equipment Set"
--[[Translation missing --]]
L["EXPANSION"] = "Expansion"
--[[Translation missing --]]
L["FISHING"] = "Fishing"
--[[Translation missing --]]
L["FORGE_OF_BONDS"] = "Forge of Bonds"
--[[Translation missing --]]
L["GEMS"] = "Gems"
--[[Translation missing --]]
L["GUILD_BANK"] = "Guild Bank"
--[[Translation missing --]]
L["GUILD_BANK_DATA_MISSING_HINT"] = "This guild bank hasn't been visited yet."
--[[Translation missing --]]
L["GUILD_BANK_NO_TABS"] = "There are no tabs in this guild bank."
--[[Translation missing --]]
L["GUILD_BANK_SORT_METHOD"] = "Guild Bank Sort Method"
--[[Translation missing --]]
L["GUILD_MONEY_LOGS_TOOLTIP_TEXT"] = "See withdrawals and deposits of money for the guild bank"
--[[Translation missing --]]
L["GUILD_MONEY_X"] = "Gold - Total: %s"
--[[Translation missing --]]
L["GUILD_MONEY_X_X"] = "Gold - Withdraw: %s | Total: %s"
--[[Translation missing --]]
L["GUILD_NO_TABS_PURCHASED"] = "No guild bank tabs purchased"
--[[Translation missing --]]
L["GUILD_TAB_INFO_TOOLTIP_TEXT"] = "See any stored information about this tab"
--[[Translation missing --]]
L["GUILD_TAB_LOGS_TOOLTIP_TEXT"] = "See withdrawals and deposits of items for this tab"
--[[Translation missing --]]
L["GUILD_WITHDRAW_DEPOSIT_X_X"] = "Items - Withdraw: %s | Deposit: %s"
--[[Translation missing --]]
L["HERBALISM"] = "Herbalism"
--[[Translation missing --]]
L["HIDE_BOE_STATUS_ON_COMMON"] = "Hide any BoE status on junk/common items"
--[[Translation missing --]]
L["HIDE_IN_TOOLTIPS"] = "Hide in tooltips"
--[[Translation missing --]]
L["HOLD_SHIFT_TO_SHOW_ACCOUNT_TOTAL"] = "<Hold shift to show account total>"
--[[Translation missing --]]
L["ICON_CORNER_PRIORITIES"] = "Icon Corner Priorities"
--[[Translation missing --]]
L["ICON_CORNER_PRIORITIES_EXPLANATION"] = "Choose what information should be shown in each corner of the icon on an item's button and prioritise the most wanted information."
--[[Translation missing --]]
L["ICON_GREY_JUNK_ITEMS"] = "Mark junk items by greying out the icon"
--[[Translation missing --]]
L["ICONS"] = "Icons"
--[[Translation missing --]]
L["INSCRIPTION"] = "Inscription"
--[[Translation missing --]]
L["ITEM_LEVEL"] = "Item Level"
--[[Translation missing --]]
L["ITEM_QUALITY"] = "Item Quality"
--[[Translation missing --]]
L["ITEM_QUALITY_BASIC"] = "Item Quality (basic)"
--[[Translation missing --]]
L["ITEM_QUALITY_ENHANCED"] = "Item Quality (enhanced)"
--[[Translation missing --]]
L["ITEM_TYPE"] = "Item Type"
--[[Translation missing --]]
L["ITEM_TYPE_BASIC"] = "Item Type (basic)"
--[[Translation missing --]]
L["ITEM_TYPE_ENHANCED"] = "Item Type (enhanced)"
--[[Translation missing --]]
L["ITEMS_FLASH_ON_ALT_CLICK"] = "Flash all the same items on [Alt]+Click"
--[[Translation missing --]]
L["JEWELCRAFTING"] = "Jewelcrafting"
--[[Translation missing --]]
L["JUNK"] = "Junk"
--[[Translation missing --]]
L["JUNK_DETECTION"] = "Junk Detection"
--[[Translation missing --]]
L["KEYS"] = "Keys"
--[[Translation missing --]]
L["LEATHERWORKING"] = "Leatherworking"
--[[Translation missing --]]
L["LOCK_INVENTORY_FRAMES"] = "Lock inventory view frames"
--[[Translation missing --]]
L["MAIL"] = "Mail"
--[[Translation missing --]]
L["MINING"] = "Mining"
--[[Translation missing --]]
L["MONEY_LOGS"] = "Money Logs"
--[[Translation missing --]]
L["NO_TRANSACTIONS_AVAILABLE"] = "No Transactions Available"
--[[Translation missing --]]
L["OPEN_OPTIONS"] = "Open Options"
--[[Translation missing --]]
L["PAWN"] = "Pawn"
--[[Translation missing --]]
L["PEDDLER"] = "Peddler"
--[[Translation missing --]]
L["PLACE_BAG_ROW_WITH_MISSING_SLOTS_AT_THE_TOP"] = "Place bag row with missing slots at the top"
--[[Translation missing --]]
L["POOR_QUALITY"] = "Poor quality"
--[[Translation missing --]]
L["QUANTITY"] = "Quantity"
--[[Translation missing --]]
L["REAGENTS"] = "Reagents"
--[[Translation missing --]]
L["REALM_WIDE_GOLD_X"] = "Realm-wide gold: %s"
--[[Translation missing --]]
L["REALM_X_X_X"] = "%s (x%s)"
--[[Translation missing --]]
L["REDUCE_SPACING_BETWEEN_UI_COMPONENTS"] = "Reduce spacing between UI components"
--[[Translation missing --]]
L["REMOVE_INVENTORY_BORDERS"] = "Remove borders from inventory view frames"
--[[Translation missing --]]
L["RESET_POSITIONS"] = "Reset Positions"
--[[Translation missing --]]
L["REVERSE_GROUPS_SORT_ORDER"] = "Reverse groups sort order"
--[[Translation missing --]]
L["SCRAP"] = "Scrap"
--[[Translation missing --]]
L["SCRAPPING_MACHINE"] = "Scrapping Machine"
--[[Translation missing --]]
L["SEARCH_EVERYWHERE"] = "Search Everywhere"
--[[Translation missing --]]
L["SEARCH_EVERYWHERE_TOOLTIP_TEXT_2"] = "Will print the search results to your chat."
--[[Translation missing --]]
L["SEARCH_TRY_X"] = "Search, try %s"
--[[Translation missing --]]
L["SELLJUNK"] = "SellJunk"
--[[Translation missing --]]
L["SHOW_BOA_STATUS"] = "Show equipment BoA status (slow)"
--[[Translation missing --]]
L["SHOW_BOE_STATUS"] = "Show equipment BoE status"
--[[Translation missing --]]
L["SHOW_BUTTONS_ON_ALT"] = "Only show toggle buttons when Alt is held down"
--[[Translation missing --]]
L["SHOW_CAN_I_MOG_IT_ICON"] = "Show Can I Mog It icon when addon enabled"
--[[Translation missing --]]
L["SHOW_CHARACTER_RACE_ICONS"] = "Show character race icons"
--[[Translation missing --]]
L["SHOW_GUILD_BANK_BUTTON_RELOAD_REQUIRED"] = "Show Guild Bank button (reload required)"
--[[Translation missing --]]
L["SHOW_IN_TOOLTIPS"] = "Show in tooltips"
--[[Translation missing --]]
L["SHOW_ITEM_LEVEL"] = "Show equipment item levels"
--[[Translation missing --]]
L["SHOW_PAWN_UPGRADE_ARROW"] = "Show Pawn upgrade arrow when addon enabled"
--[[Translation missing --]]
L["SHOW_SORT_BUTTON"] = "Show Sort Button"
--[[Translation missing --]]
L["SHOW_TRANSFER_BUTTON"] = "Show Transfer button"
--[[Translation missing --]]
L["SOCKET_INTERFACE"] = "Socket Interface"
--[[Translation missing --]]
L["SORT"] = "Sort"
--[[Translation missing --]]
L["SORT_IGNORE_SLOTS_AT_END_NOT_START"] = "Ignore slots at the end, not start, for sorting"
--[[Translation missing --]]
L["SORT_METHOD"] = "Sort Method"
--[[Translation missing --]]
L["SORT_START_AT_BOTTOM"] = "Start the sorted items at the bottom of bag"
--[[Translation missing --]]
L["SORTBAGS"] = "SortBags"
--[[Translation missing --]]
L["SORTING"] = "Sorting"
--[[Translation missing --]]
L["SOUL"] = "Soul"
--[[Translation missing --]]
L["SYNDICATOR_ENABLE_MESSAGE"] = "|cffd1b219Syndicator|r is required to use Baganator."
--[[Translation missing --]]
L["SYNDICATOR_INSTALL_MESSAGE"] = "Use your addon website/client to install |cffd1b219Syndicator|r in order to use Baganator."
--[[Translation missing --]]
L["TAB_INFO"] = "Tab Information"
--[[Translation missing --]]
L["TAB_LOGS"] = "Tab Logs"
--[[Translation missing --]]
L["THAT_ITEM_IS_EQUIPPED"] = "That item is equipped"
--[[Translation missing --]]
L["THAT_ITEM_IS_IN_A_MAILBOX"] = "That item is in a mailbox"
--[[Translation missing --]]
L["THAT_ITEM_IS_IN_VOID_STORAGE"] = "That item is in void storage"
--[[Translation missing --]]
L["THAT_ITEM_IS_LISTED_ON_THE_AUCTION_HOUSE"] = "That item is listed on the auction house"
--[[Translation missing --]]
L["THE_MERCHANT_DOESNT_WANT_ANY_OF_THOSE_ITEMS"] = "The merchant doesn't want any of those items"
--[[Translation missing --]]
L["TL"] = "TL"
--[[Translation missing --]]
L["TO_OPEN_OPTIONS_X"] = "Access options with /bgr"
--[[Translation missing --]]
L["TOOLTIPS"] = "Tooltips"
--[[Translation missing --]]
L["TRADE"] = "Trade"
--[[Translation missing --]]
L["TRADEABLE_LOOT"] = "Tradeable Loot"
--[[Translation missing --]]
L["TRANSFER"] = "Transfer"
--[[Translation missing --]]
L["TRANSFER_BANK_VIEW_TOOLTIP_TEXT"] = "Move searched for items out from the bank into the bags."
--[[Translation missing --]]
L["TRANSFER_GUILD_VIEW_TOOLTIP_TEXT"] = [=[Move searched for items out from the guild bank into the bags.

Transfers are slow due to the underlying guild bank being slow.]=]
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_BANK_TOOLTIP_TEXT"] = "Move searched for items out from the bags into the bank."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_GUILD_TOOLTIP_TEXT"] = [=[Move searched for items out from the bags into the guild bank.

Transfers are slow due to the underlying guild bank being slow.]=]
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_MAIL_TOOLTIP_TEXT"] = "Attach the searched for items to a mail for sending."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_MERCHANT_TOOLTIP_TEXT"] = "Sell searched for items to the merchant (max 12)."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_SCRAPPER_TOOLTIP_TEXT"] = "Place scrappable items into the scrapping machine."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_TRADE_TOOLTIP_TEXT"] = "Add searched for items to the trade window (up to 6 items)."
--[[Translation missing --]]
L["TRANSFERS"] = "Transfers"
--[[Translation missing --]]
L["UNLIMITED"] = "Unlimited"
--[[Translation missing --]]
L["USE_ITEM_QUALITY_COLORS_FOR_ICON_TEXT"] = "Color text on icons in item quality colors"
--[[Translation missing --]]
L["USING_X"] = "Using %s"
--[[Translation missing --]]
L["VENDOR"] = "Vendor"
--[[Translation missing --]]
L["VERSION_COLON_X"] = "Version: %s"
--[[Translation missing --]]
L["VOID_STORAGE"] = "Void Storage"
--[[Translation missing --]]
L["WINDOWS"] = "Windows"
--[[Translation missing --]]
L["X_BAG_COLUMNS"] = "%s Bag Columns"
--[[Translation missing --]]
L["X_BAG_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "%s regular bag slots to ignore when sorting (character specific)"
--[[Translation missing --]]
L["X_BANK_COLUMNS"] = "%s Bank Columns"
--[[Translation missing --]]
L["X_BANK_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "%s regular bank slots to ignore when sorting (character specific)"
--[[Translation missing --]]
L["X_GUILD_COLUMNS"] = "%s Guild Bank Columns"
--[[Translation missing --]]
L["X_ICON_SIZE"] = "%spx Icon Size"
--[[Translation missing --]]
L["X_ICON_TEXT_FONT_SIZE"] = "%spt Icon Font Size"
--[[Translation missing --]]
L["X_INFORMATION"] = "%s Information"
--[[Translation missing --]]
L["X_LOGS"] = "%s Logs"
--[[Translation missing --]]
L["X_TRANSPARENCY"] = "%s%% Transparency"
--[[Translation missing --]]
L["XS_BAGS"] = "%s's Bags"
--[[Translation missing --]]
L["XS_BANK"] = "%s's Bank"
--[[Translation missing --]]
L["XS_BANK_AND_BAGS"] = "%s's Bank and Bags"
--[[Translation missing --]]
L["XS_GUILD_BANK"] = "%s's Guild Bank"


local L = Locales.esMX

-- 1.14.2 port: skins
L["THEME"] = "Tema"
L["DARK"] = "Oscuro"
L["SQUARE_ICONS"] = "Iconos cuadrados"

-- 1.14.2 port: new items and the Recent category
L["NEW_ITEMS_FLASHING_ANIMATION"] = "Animación intermitente para objetos nuevos"
L["CATEGORY_RECENT"] = "Recientes"
L["CATEGORY_RECENT_AUTO"] = "Recientes (Auto)"
L["RECENT_TIMER"] = "Temporizador reciente"
L["RECENT_INCLUDE_OWNED"] = "Incluir lo poseído"
L["IMMEDIATE"] = "Inmediatamente"
L["FOREVER"] = "Para siempre"
L["RECENT_HEADER_CLICK_MESSAGE"] = "Haz clic en el título para eliminarlo inmediatamente."
L["CLICK_TO_CLEAR_RECENT"] = "<Haz clic para borrar recientes>"

-- 1.14.2 port: fading at the vendor and auction house
L["FADE_ITEMS_NOT_MATCHING_SITUATION"] = "Desvanecer objetos que no coinciden"

-- 1.14.2 port: saved searches
L["SEARCH_BOX"] = "Cuadro de búsqueda"
L["SAVED_SEARCHES"] = "Búsquedas guardadas"
L["SAVE_SEARCH"] = "Guardar búsqueda"
L["CHOOSE_A_LABEL_FOR_THIS_SEARCH"] = "Elige una etiqueta para esta búsqueda"
L["NOTHING_TO_SAVE"] = "Nada que guardar"

-- 1.14.2 port: Unusable items
L["MARK_UNUSABLE_ITEMS_IN_RED"] = "Marcar objetos no utilizables en rojo"

-- 1.14.2 port: Categories options page
L["BAG_VIEW_TYPE"] = "Tipo de vista de bolsas"
L["BANK_VIEW_TYPE"] = "Tipo de vista de banco"
L["SINGLE_BAG"] = "Una sola bolsa"
L["CATEGORY_GROUPS"] = "Grupos de categoría"
L["CATEGORY_SPACING"] = "Espacio entre categorías"
L["GROUP_IDENTICAL_ITEMS"] = "Agrupar objetos idénticos"
L["CATEGORY_SORT_METHOD"] = "Método de ordenación por categoría"
L["CATEGORIES"] = "Categorías"
L["SHOW_ADD_BUTTONS"] = "Mostrar botones de añadir"
L["DRAGGING"] = "Al arrastrar"
L["DRAGGING_THEN_ALT"] = "Arrastrar y presiona Alt"
L["NEVER"] = "Nunca"
L["SLOT"] = "Casilla"
L["TYPE"] = "Tipo"
L["QUALITY"] = "Calidad"
L["HIDDEN"] = "Oculto"
L["SHOW_NAME_PREFIX"] = "Mostrar prefijo del nombre"
L["LOW"] = "Bajo"
L["NORMAL"] = "Normal"
L["HIGH"] = "Alto"
L["HIGHER"] = "Más alto"
L["HIGHEST"] = "Altísimo"
L["PRIORITY"] = "Prioridad"
L["BACKPACK"] = "Mochila"
L["CHARACTER_BANK"] = "Banco de personaje"
L["GROUP_BY"] = "Agrupar por"
L["SHOW_IN"] = "Mostrar en"
L["NEW_CATEGORY"] = "Nueva categoría"
L["NEW_SECTION"] = "Nueva sección"
L["ITEMS"] = "Objetos"
L["ADD_IDS"] = "Añadir IDs"
L["ADD_ITEM_IDS_MESSAGE"] = "Añadir una lista de objetos utilizando ID de objetos"
L["RIGHT_CLICK_TO_REMOVE"] = "<Haz clic derecho para eliminar>"
L["ITEM_INFORMATION_MISSING"] = "Falta información del objeto"
L["INVALID_CATEGORY_IMPORT_FORMAT"] = "Formato de importación de categoría no válido"
L["INVALID_IMPORT"] = "Importación no válida"
L["IMPORT"] = "Importar"
L["EXPORT"] = "Exportar"
L["INSERT_OR_CREATE"] = "Introducir o crear"
L["CREATE_NEW_CATEGORY"] = "Crear nueva categoría..."
L["CREATE_NEW_SECTION"] = "Crear nueva sección..."
L["CREATE_NEW_DIVIDER"] = "Crear un nuevo divisor..."
L["MOVE"] = "Mover"
L["GROUP_EMPTY_SLOTS"] = "Agrupar en ranuras vacías"
L["CHANGE_COLOR"] = "Cambiar color"
L["RIGHT_CLICK_TO_RESET"] = [=[<Haz clic derecho para restablecer>
L["ENABLE_CATEGORY_MODE_WARNING"] = "Debes activar la vista por categorías si desea utilizarlas"
L["PASTE_YOUR_IMPORT_STRING_HERE"] = "Pega aquí tu código de importación"
L["CTRL_C_TO_COPY"] = "Ctrl+C para copiar"

-- 1.14.2 port: category views
L["CATEGORY_SPELL_REAGENT"] = "Componente de hechizo"
L["CATEGORY_HEARTHSTONE"] = "Piedra de hogar"
L["CATEGORY_EQUIPMENT_SETS_AUTO"] = "Conjuntos de equipo (Auto)"
L["CATEGORY_EQUIPMENT_SET"] = "Conjuntos de equipo"
L["CATEGORY_BAG"] = "Bolsas"
L["CATEGORY_OTHER"] = "Otros"
L["CATEGORY_JUNK"] = "Chatarra"
L["CATEGORY_INVENTORY_SLOTS_AUTO"] = "Ranuras de inventario (Auto)"
L["EMPTY"] = "Vacío"
L["SECTION_EQUIPMENT"] = "Equipo"
L["SECTION_CRAFTING"] = "Fabricación"
L["ADD_TO_CATEGORY"] = "Añadir a categoría"
L["REMOVE_FROM_CATEGORY"] = "Eliminar de la categoría"
L["RIGHT_CLICK_TO_TRANSFER"] = [=[<Haz clic derecho para transferir>
L["RIGHT_CLICK_TO_VENDOR_12"] = "<Haz clic derecho para vender (límite de 12 objetos)>"
L["GROUPING_ERA_0_1"] = "Poción"
L["GROUPING_ERA_0_2"] = "Elixir"
L["GROUPING_ERA_0_3"] = "Frasco"
L["GROUPING_ERA_0_4"] = "Pergamino"
L["GROUPING_ERA_0_5"] = "Comida y bebida"
L["GROUPING_ERA_0_6"] = "Mejora de objeto"
L["GROUPING_ERA_0_7"] = "Vendas"
L["GROUPING_ERA_7_1"] = "Piezas"
L["GROUPING_ERA_7_2"] = "Explosivos"
L["GROUPING_ERA_7_3"] = "Dispositivos"
L["GROUPING_ERA_7_5"] = "Tela"
L["GROUPING_ERA_7_6"] = "Cuero"
L["GROUPING_ERA_7_7"] = "Metal y piedra"
L["GROUPING_ERA_7_8"] = "Carne"
L["GROUPING_ERA_7_9"] = "Hierba"
L["GROUPING_ERA_7_10"] = "Elemental"
L["GROUPING_ERA_7_12"] = "Encantamiento"
--[[Translation missing --]]
L["ACCOUNT_GOLD_X"] = "Account gold: %s"
--[[Translation missing --]]
L["ADD_A_CORNER_ITEM"] = "Add a corner item"
--[[Translation missing --]]
L["ALL_CHARACTERS"] = "All Characters"
--[[Translation missing --]]
L["AUCTION_HOUSE"] = "Auction House"
--[[Translation missing --]]
L["AUTO_OPEN_CLOSE"] = "Auto Open/Close"
--[[Translation missing --]]
L["AUTO_SORT_ON_OPENING_BAGS"] = "Automatically sort on opening bags"
--[[Translation missing --]]
L["BAG_SLOTS"] = "Bag Slots"
--[[Translation missing --]]
L["BAGANATOR"] = "Baganator"
--[[Translation missing --]]
L["BANK"] = "Bank"
--[[Translation missing --]]
L["BANK_DATA_MISSING_HINT"] = "Bank data missing. Visit a banker with %s to populate this view."
--[[Translation missing --]]
L["BATTLE_PET_BREEDID"] = "Battle Pet BreedID"
--[[Translation missing --]]
L["BATTLE_PET_LEVEL"] = "Battle Pet Level"
--[[Translation missing --]]
L["BINDING_TYPE"] = "Binding Type"
--[[Translation missing --]]
L["BLIZZARD"] = "Blizzard"
--[[Translation missing --]]
L["BOA"] = "BoA"
--[[Translation missing --]]
L["BOE"] = "BoE"
--[[Translation missing --]]
L["BOU"] = "BoU"
--[[Translation missing --]]
L["BUTTONS"] = "Buttons"
--[[Translation missing --]]
L["BUY_REAGENT_BANK"] = "Buy Reagent Bank"
--[[Translation missing --]]
L["CAN_I_MOG_IT"] = "Can I Mog It"
--[[Translation missing --]]
L["CANNOT_ADD_ANY_MORE_ITEMS_TO_THIS_TRADE"] = "Cannot add any more items to this trade"
--[[Translation missing --]]
L["CANNOT_EDIT_GUILD_BANK_TAB_ERROR"] = "You do not have permissions to edit this tab"
--[[Translation missing --]]
L["CANNOT_SEARCH_BY_ITEM_LINK"] = "Cannot search by item link"
--[[Translation missing --]]
L["CANNOT_WITHDRAW_ANY_MORE_ITEMS_FROM_THE_GUILD_BANK"] = "Cannot withdrawl any more items from the guild bank"
--[[Translation missing --]]
L["CHARACTER_PANEL"] = "Character Panel"
--[[Translation missing --]]
L["COMBINE_STACKS_ONLY"] = "Combine Stacks Only"
--[[Translation missing --]]
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BAG"] = "Do you want to transfer ALL items in your bags?"
--[[Translation missing --]]
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BANK"] = "Do you want to transfer ALL items from the bank?"
--[[Translation missing --]]
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_GUILD_BANK"] = "Do you want to transfer ALL items from the guild bank?"
--[[Translation missing --]]
L["COOKING"] = "Cooking"
--[[Translation missing --]]
L["CRAFTING_WINDOW"] = "Crafting Window"
--[[Translation missing --]]
L["CUSTOMISE_BAGANATOR"] = "Customise Baganator"
--[[Translation missing --]]
L["CUSTOMISE_EMPTY_SLOTS"] = "Hide empty slots background"
--[[Translation missing --]]
L["CUSTOMISE_SHOW_TABS"] = "Show tabs of recent characters"
--[[Translation missing --]]
L["DELETE_CHARACTER"] = "Delete Character"
--[[Translation missing --]]
L["DEPOSIT_REAGENTS"] = "Deposit Reagents"
--[[Translation missing --]]
L["ENABLE_BACKPACK_VIEW"] = "Use Baganator backpack view (reload required)"
--[[Translation missing --]]
L["ENABLE_BANK_VIEW"] = "Use Baganator bank view (reload required)"
--[[Translation missing --]]
L["ENABLE_GUILD_VIEW"] = "Use Baganator guild bank view (reload required)"
--[[Translation missing --]]
L["ENCHANTING"] = "Enchanting"
--[[Translation missing --]]
L["ENGINEERING"] = "Engineering"
--[[Translation missing --]]
L["ENGRAVED_RUNE"] = "Engraved Rune"
--[[Translation missing --]]
L["EQUIPMENT_SET"] = "Equipment Set"
--[[Translation missing --]]
L["EXPANSION"] = "Expansion"
--[[Translation missing --]]
L["FISHING"] = "Fishing"
--[[Translation missing --]]
L["FORGE_OF_BONDS"] = "Forge of Bonds"
--[[Translation missing --]]
L["GEMS"] = "Gems"
--[[Translation missing --]]
L["GUILD_BANK"] = "Guild Bank"
--[[Translation missing --]]
L["GUILD_BANK_DATA_MISSING_HINT"] = "This guild bank hasn't been visited yet."
--[[Translation missing --]]
L["GUILD_BANK_NO_TABS"] = "There are no tabs in this guild bank."
--[[Translation missing --]]
L["GUILD_BANK_SORT_METHOD"] = "Guild Bank Sort Method"
--[[Translation missing --]]
L["GUILD_MONEY_LOGS_TOOLTIP_TEXT"] = "See withdrawals and deposits of money for the guild bank"
--[[Translation missing --]]
L["GUILD_MONEY_X"] = "Gold - Total: %s"
--[[Translation missing --]]
L["GUILD_MONEY_X_X"] = "Gold - Withdraw: %s | Total: %s"
--[[Translation missing --]]
L["GUILD_NO_TABS_PURCHASED"] = "No guild bank tabs purchased"
--[[Translation missing --]]
L["GUILD_TAB_INFO_TOOLTIP_TEXT"] = "See any stored information about this tab"
--[[Translation missing --]]
L["GUILD_TAB_LOGS_TOOLTIP_TEXT"] = "See withdrawals and deposits of items for this tab"
--[[Translation missing --]]
L["GUILD_WITHDRAW_DEPOSIT_X_X"] = "Items - Withdraw: %s | Deposit: %s"
--[[Translation missing --]]
L["HERBALISM"] = "Herbalism"
--[[Translation missing --]]
L["HIDE_BOE_STATUS_ON_COMMON"] = "Hide any BoE status on junk/common items"
--[[Translation missing --]]
L["HIDE_IN_TOOLTIPS"] = "Hide in tooltips"
--[[Translation missing --]]
L["HOLD_SHIFT_TO_SHOW_ACCOUNT_TOTAL"] = "<Hold shift to show account total>"
--[[Translation missing --]]
L["ICON_CORNER_PRIORITIES"] = "Icon Corner Priorities"
--[[Translation missing --]]
L["ICON_CORNER_PRIORITIES_EXPLANATION"] = "Choose what information should be shown in each corner of the icon on an item's button and prioritise the most wanted information."
--[[Translation missing --]]
L["ICON_GREY_JUNK_ITEMS"] = "Mark junk items by greying out the icon"
--[[Translation missing --]]
L["ICONS"] = "Icons"
--[[Translation missing --]]
L["INSCRIPTION"] = "Inscription"
--[[Translation missing --]]
L["ITEM_LEVEL"] = "Item Level"
--[[Translation missing --]]
L["ITEM_QUALITY"] = "Item Quality"
--[[Translation missing --]]
L["ITEM_QUALITY_BASIC"] = "Item Quality (basic)"
--[[Translation missing --]]
L["ITEM_QUALITY_ENHANCED"] = "Item Quality (enhanced)"
--[[Translation missing --]]
L["ITEM_TYPE"] = "Item Type"
--[[Translation missing --]]
L["ITEM_TYPE_BASIC"] = "Item Type (basic)"
--[[Translation missing --]]
L["ITEM_TYPE_ENHANCED"] = "Item Type (enhanced)"
--[[Translation missing --]]
L["ITEMS_FLASH_ON_ALT_CLICK"] = "Flash all the same items on [Alt]+Click"
--[[Translation missing --]]
L["JEWELCRAFTING"] = "Jewelcrafting"
--[[Translation missing --]]
L["JUNK"] = "Junk"
--[[Translation missing --]]
L["JUNK_DETECTION"] = "Junk Detection"
--[[Translation missing --]]
L["KEYS"] = "Keys"
--[[Translation missing --]]
L["LEATHERWORKING"] = "Leatherworking"
--[[Translation missing --]]
L["LOCK_INVENTORY_FRAMES"] = "Lock inventory view frames"
--[[Translation missing --]]
L["MAIL"] = "Mail"
--[[Translation missing --]]
L["MINING"] = "Mining"
--[[Translation missing --]]
L["MONEY_LOGS"] = "Money Logs"
--[[Translation missing --]]
L["NO_TRANSACTIONS_AVAILABLE"] = "No Transactions Available"
--[[Translation missing --]]
L["OPEN_OPTIONS"] = "Open Options"
--[[Translation missing --]]
L["PAWN"] = "Pawn"
--[[Translation missing --]]
L["PEDDLER"] = "Peddler"
--[[Translation missing --]]
L["PLACE_BAG_ROW_WITH_MISSING_SLOTS_AT_THE_TOP"] = "Place bag row with missing slots at the top"
--[[Translation missing --]]
L["POOR_QUALITY"] = "Poor quality"
--[[Translation missing --]]
L["QUANTITY"] = "Quantity"
--[[Translation missing --]]
L["REAGENTS"] = "Reagents"
--[[Translation missing --]]
L["REALM_WIDE_GOLD_X"] = "Realm-wide gold: %s"
--[[Translation missing --]]
L["REALM_X_X_X"] = "%s (x%s)"
--[[Translation missing --]]
L["REDUCE_SPACING_BETWEEN_UI_COMPONENTS"] = "Reduce spacing between UI components"
--[[Translation missing --]]
L["REMOVE_INVENTORY_BORDERS"] = "Remove borders from inventory view frames"
--[[Translation missing --]]
L["RESET_POSITIONS"] = "Reset Positions"
--[[Translation missing --]]
L["REVERSE_GROUPS_SORT_ORDER"] = "Reverse groups sort order"
--[[Translation missing --]]
L["SCRAP"] = "Scrap"
--[[Translation missing --]]
L["SCRAPPING_MACHINE"] = "Scrapping Machine"
--[[Translation missing --]]
L["SEARCH_EVERYWHERE"] = "Search Everywhere"
--[[Translation missing --]]
L["SEARCH_EVERYWHERE_TOOLTIP_TEXT_2"] = "Will print the search results to your chat."
--[[Translation missing --]]
L["SEARCH_TRY_X"] = "Search, try %s"
--[[Translation missing --]]
L["SELLJUNK"] = "SellJunk"
--[[Translation missing --]]
L["SHOW_BOA_STATUS"] = "Show equipment BoA status (slow)"
--[[Translation missing --]]
L["SHOW_BOE_STATUS"] = "Show equipment BoE status"
--[[Translation missing --]]
L["SHOW_BUTTONS_ON_ALT"] = "Only show toggle buttons when Alt is held down"
--[[Translation missing --]]
L["SHOW_CAN_I_MOG_IT_ICON"] = "Show Can I Mog It icon when addon enabled"
--[[Translation missing --]]
L["SHOW_CHARACTER_RACE_ICONS"] = "Show character race icons"
--[[Translation missing --]]
L["SHOW_GUILD_BANK_BUTTON_RELOAD_REQUIRED"] = "Show Guild Bank button (reload required)"
--[[Translation missing --]]
L["SHOW_IN_TOOLTIPS"] = "Show in tooltips"
--[[Translation missing --]]
L["SHOW_ITEM_LEVEL"] = "Show equipment item levels"
--[[Translation missing --]]
L["SHOW_PAWN_UPGRADE_ARROW"] = "Show Pawn upgrade arrow when addon enabled"
--[[Translation missing --]]
L["SHOW_SORT_BUTTON"] = "Show Sort Button"
--[[Translation missing --]]
L["SHOW_TRANSFER_BUTTON"] = "Show Transfer button"
--[[Translation missing --]]
L["SOCKET_INTERFACE"] = "Socket Interface"
--[[Translation missing --]]
L["SORT"] = "Sort"
--[[Translation missing --]]
L["SORT_IGNORE_SLOTS_AT_END_NOT_START"] = "Ignore slots at the end, not start, for sorting"
--[[Translation missing --]]
L["SORT_METHOD"] = "Sort Method"
--[[Translation missing --]]
L["SORT_START_AT_BOTTOM"] = "Start the sorted items at the bottom of bag"
--[[Translation missing --]]
L["SORTBAGS"] = "SortBags"
--[[Translation missing --]]
L["SORTING"] = "Sorting"
--[[Translation missing --]]
L["SOUL"] = "Soul"
--[[Translation missing --]]
L["SYNDICATOR_ENABLE_MESSAGE"] = "|cffd1b219Syndicator|r is required to use Baganator."
--[[Translation missing --]]
L["SYNDICATOR_INSTALL_MESSAGE"] = "Use your addon website/client to install |cffd1b219Syndicator|r in order to use Baganator."
--[[Translation missing --]]
L["TAB_INFO"] = "Tab Information"
--[[Translation missing --]]
L["TAB_LOGS"] = "Tab Logs"
--[[Translation missing --]]
L["THAT_ITEM_IS_EQUIPPED"] = "That item is equipped"
--[[Translation missing --]]
L["THAT_ITEM_IS_IN_A_MAILBOX"] = "That item is in a mailbox"
--[[Translation missing --]]
L["THAT_ITEM_IS_IN_VOID_STORAGE"] = "That item is in void storage"
--[[Translation missing --]]
L["THAT_ITEM_IS_LISTED_ON_THE_AUCTION_HOUSE"] = "That item is listed on the auction house"
--[[Translation missing --]]
L["THE_MERCHANT_DOESNT_WANT_ANY_OF_THOSE_ITEMS"] = "The merchant doesn't want any of those items"
--[[Translation missing --]]
L["TL"] = "TL"
--[[Translation missing --]]
L["TO_OPEN_OPTIONS_X"] = "Access options with /bgr"
--[[Translation missing --]]
L["TOOLTIPS"] = "Tooltips"
--[[Translation missing --]]
L["TRADE"] = "Trade"
--[[Translation missing --]]
L["TRADEABLE_LOOT"] = "Tradeable Loot"
--[[Translation missing --]]
L["TRANSFER"] = "Transfer"
--[[Translation missing --]]
L["TRANSFER_BANK_VIEW_TOOLTIP_TEXT"] = "Move searched for items out from the bank into the bags."
--[[Translation missing --]]
L["TRANSFER_GUILD_VIEW_TOOLTIP_TEXT"] = [=[Move searched for items out from the guild bank into the bags.

Transfers are slow due to the underlying guild bank being slow.]=]
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_BANK_TOOLTIP_TEXT"] = "Move searched for items out from the bags into the bank."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_GUILD_TOOLTIP_TEXT"] = [=[Move searched for items out from the bags into the guild bank.

Transfers are slow due to the underlying guild bank being slow.]=]
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_MAIL_TOOLTIP_TEXT"] = "Attach the searched for items to a mail for sending."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_MERCHANT_TOOLTIP_TEXT"] = "Sell searched for items to the merchant (max 12)."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_SCRAPPER_TOOLTIP_TEXT"] = "Place scrappable items into the scrapping machine."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_TRADE_TOOLTIP_TEXT"] = "Add searched for items to the trade window (up to 6 items)."
--[[Translation missing --]]
L["TRANSFERS"] = "Transfers"
--[[Translation missing --]]
L["UNLIMITED"] = "Unlimited"
--[[Translation missing --]]
L["USE_ITEM_QUALITY_COLORS_FOR_ICON_TEXT"] = "Color text on icons in item quality colors"
--[[Translation missing --]]
L["USING_X"] = "Using %s"
--[[Translation missing --]]
L["VENDOR"] = "Vendor"
--[[Translation missing --]]
L["VERSION_COLON_X"] = "Version: %s"
--[[Translation missing --]]
L["VOID_STORAGE"] = "Void Storage"
--[[Translation missing --]]
L["WINDOWS"] = "Windows"
--[[Translation missing --]]
L["X_BAG_COLUMNS"] = "%s Bag Columns"
--[[Translation missing --]]
L["X_BAG_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "%s regular bag slots to ignore when sorting (character specific)"
--[[Translation missing --]]
L["X_BANK_COLUMNS"] = "%s Bank Columns"
--[[Translation missing --]]
L["X_BANK_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "%s regular bank slots to ignore when sorting (character specific)"
--[[Translation missing --]]
L["X_GUILD_COLUMNS"] = "%s Guild Bank Columns"
--[[Translation missing --]]
L["X_ICON_SIZE"] = "%spx Icon Size"
--[[Translation missing --]]
L["X_ICON_TEXT_FONT_SIZE"] = "%spt Icon Font Size"
--[[Translation missing --]]
L["X_INFORMATION"] = "%s Information"
--[[Translation missing --]]
L["X_LOGS"] = "%s Logs"
--[[Translation missing --]]
L["X_TRANSPARENCY"] = "%s%% Transparency"
--[[Translation missing --]]
L["XS_BAGS"] = "%s's Bags"
--[[Translation missing --]]
L["XS_BANK"] = "%s's Bank"
--[[Translation missing --]]
L["XS_BANK_AND_BAGS"] = "%s's Bank and Bags"
--[[Translation missing --]]
L["XS_GUILD_BANK"] = "%s's Guild Bank"


local L = Locales.zhTW

-- 1.14.2 port: skins
L["THEME"] = "主題"
L["DARK"] = "暗色"
L["SQUARE_ICONS"] = "方形圖示"

-- 1.14.2 port: new items and the Recent category
L["NEW_ITEMS_FLASHING_ANIMATION"] = "新物品的閃爍動畫"
L["CATEGORY_RECENT"] = "最近"
L["CATEGORY_RECENT_AUTO"] = "最近 (自動)"
L["RECENT_TIMER"] = "最近計時器"
L["RECENT_INCLUDE_OWNED"] = "包括擁有"
L["IMMEDIATE"] = "即時"
L["FOREVER"] = "永遠"
L["RECENT_HEADER_CLICK_MESSAGE"] = "點擊標題即可立即清除。"
L["CLICK_TO_CLEAR_RECENT"] = "<點擊刪除最近的>"

-- 1.14.2 port: fading at the vendor and auction house
L["FADE_ITEMS_NOT_MATCHING_SITUATION"] = "淡出不符形式的物品"

-- 1.14.2 port: saved searches
L["SEARCH_BOX"] = "搜尋框"
L["SAVED_SEARCHES"] = "保存的搜尋"
L["SAVE_SEARCH"] = "保存搜尋"
L["CHOOSE_A_LABEL_FOR_THIS_SEARCH"] = "為該搜尋選擇一個標簽"
L["NOTHING_TO_SAVE"] = "沒什麼可保存的"

-- 1.14.2 port: Unusable items
L["MARK_UNUSABLE_ITEMS_IN_RED"] = "將不可用的物品標記為紅色"

-- 1.14.2 port: Categories options page
L["BAG_VIEW_TYPE"] = "背包視覽類型"
L["BANK_VIEW_TYPE"] = "銀行視覽類型"
L["SINGLE_BAG"] = "單一大背包"
L["CATEGORY_GROUPS"] = "分類群組"
L["CATEGORY_SPACING"] = "分類間距"
L["GROUP_IDENTICAL_ITEMS"] = "歸類相同的物品"
L["CATEGORY_SORT_METHOD"] = "分類排序方法"
L["CATEGORIES"] = "分類"
L["SHOW_ADD_BUTTONS"] = "顯示新增按鈕"
L["DRAGGING"] = "拖動"
L["DRAGGING_THEN_ALT"] = "拖動然後按下Alt鍵"
L["NEVER"] = "從不"
L["SLOT"] = "部位"
L["TYPE"] = "類型"
L["QUALITY"] = "品質"
L["HIDDEN"] = "隱藏"
L["SHOW_NAME_PREFIX"] = "顯示名稱前綴"
L["LOW"] = "低"
L["NORMAL"] = "一般"
L["HIGH"] = "高"
L["HIGHER"] = "更高"
L["HIGHEST"] = "最高"
L["PRIORITY"] = "優先級"
L["BACKPACK"] = "背包"
L["CHARACTER_BANK"] = "角色銀行"
L["GROUP_BY"] = "分組根據"
L["SHOW_IN"] = "顯示於"
L["NEW_CATEGORY"] = "新分類"
L["NEW_SECTION"] = "新群組"
L["ITEMS"] = "物品"
L["ADD_IDS"] = "新增ID"
L["ADD_ITEM_IDS_MESSAGE"] = "按物品ID新增物品列表"
L["RIGHT_CLICK_TO_REMOVE"] = "<右鍵點擊來移除>"
L["ITEM_INFORMATION_MISSING"] = "缺少物品訊息"
L["INVALID_CATEGORY_IMPORT_FORMAT"] = "無效的分類匯入格式"
L["INVALID_IMPORT"] = "無效的匯入"
L["IMPORT"] = "匯入"
L["EXPORT"] = "匯出"
L["INSERT_OR_CREATE"] = "插入或建立"
L["CREATE_NEW_CATEGORY"] = "建立新分類..."
L["CREATE_NEW_SECTION"] = "建立新群組..."
L["CREATE_NEW_DIVIDER"] = "建立新分隔線..."
L["MOVE"] = "移動"
L["GROUP_EMPTY_SLOTS"] = "群組空格位"
L["CHANGE_COLOR"] = "更改顏色"
L["RIGHT_CLICK_TO_RESET"] = "<右鍵點擊來重置>"
L["ENABLE_CATEGORY_MODE_WARNING"] = "如果要使用分類，則需要啟用分類視覽"
L["PASTE_YOUR_IMPORT_STRING_HERE"] = "在此貼上你的字串"
L["CTRL_C_TO_COPY"] = "Ctrl+C來複製"

-- 1.14.2 port: category views
L["CATEGORY_SPELL_REAGENT"] = "施法材料"
L["CATEGORY_HEARTHSTONE"] = "爐石"
L["CATEGORY_EQUIPMENT_SETS_AUTO"] = "裝備套裝（自動）"
L["CATEGORY_EQUIPMENT_SET"] = "裝備設定"
L["CATEGORY_BAG"] = "背包"
L["CATEGORY_OTHER"] = "其他"
L["CATEGORY_JUNK"] = "垃圾"
L["CATEGORY_INVENTORY_SLOTS_AUTO"] = "物品欄（自動）"
L["EMPTY"] = "空"
L["SECTION_EQUIPMENT"] = "裝備"
L["SECTION_CRAFTING"] = "製作"
L["ADD_TO_CATEGORY"] = "添加到類別"
L["REMOVE_FROM_CATEGORY"] = "從分類中移除"
L["RIGHT_CLICK_TO_TRANSFER"] = "<右鍵點擊來轉移>"
L["RIGHT_CLICK_TO_VENDOR_12"] = "<右鍵點擊到商店 (限制12個物品)>"
L["GROUPING_ERA_0_1"] = "藥水"
L["GROUPING_ERA_0_2"] = "藥劑"
L["GROUPING_ERA_0_3"] = "精鍊"
L["GROUPING_ERA_0_4"] = "卷軸"
L["GROUPING_ERA_0_5"] = "食物和飲料"
L["GROUPING_ERA_0_6"] = "物品附魔"
L["GROUPING_ERA_0_7"] = "繃帶"
L["GROUPING_ERA_7_1"] = "零件"
L["GROUPING_ERA_7_2"] = "爆炸物"
L["GROUPING_ERA_7_3"] = "裝置"
L["GROUPING_ERA_7_5"] = "布料"
L["GROUPING_ERA_7_6"] = "皮革"
L["GROUPING_ERA_7_7"] = "金屬與石頭"
L["GROUPING_ERA_7_8"] = "肉類"
L["GROUPING_ERA_7_9"] = "草藥"
L["GROUPING_ERA_7_10"] = "元素材料"
L["GROUPING_ERA_7_12"] = "附魔"
L["ACCOUNT_GOLD_X"] = "帳號金幣：%s"
L["ADD_A_CORNER_ITEM"] = "加入角落項目"
L["ALL_CHARACTERS"] = "全部角色"
L["AUCTION_HOUSE"] = "拍賣場"
L["AUTO_OPEN_CLOSE"] = "自動 開啟/關閉"
L["AUTO_SORT_ON_OPENING_BAGS"] = "當開啟背包時自動排序"
L["BAG_SLOTS"] = "背包格位"
L["BAGANATOR"] = "Baganator"
L["BANK"] = "銀行"
L["BANK_DATA_MISSING_HINT"] = "缺少銀行數據。拜訪 %s 的銀行行員來填入此視窗。"
L["BATTLE_PET_BREEDID"] = "戰寵品種ID"
L["BATTLE_PET_LEVEL"] = "戰寵等級"
L["BINDING_TYPE"] = "綁定類型"
L["BLIZZARD"] = "暴雪"
L["BOA"] = "帳綁"
L["BOE"] = "裝綁"
L["BOU"] = "用綁"
L["BUTTONS"] = "按鍵"
L["BUY_REAGENT_BANK"] = "購買材料銀行"
L["CAN_I_MOG_IT"] = "Can I Mog It"
L["CANNOT_ADD_ANY_MORE_ITEMS_TO_THIS_TRADE"] = "無法在此交易加入更多物品"
L["CANNOT_EDIT_GUILD_BANK_TAB_ERROR"] = "您沒有權限編輯此標籤頁"
L["CANNOT_SEARCH_BY_ITEM_LINK"] = "無法透過物品連結搜尋"
L["CANNOT_WITHDRAW_ANY_MORE_ITEMS_FROM_THE_GUILD_BANK"] = "無法從公會銀行提取更多物品"
L["CHARACTER_PANEL"] = "角色面板"
L["COMBINE_STACKS_ONLY"] = "只合併整組"
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BAG"] = "您想轉移背包中的全部物品嗎？"
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BANK"] = "您想轉移銀行中的全部物品嗎？"
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_GUILD_BANK"] = "你想從公會銀行轉移所有物品嗎？"
L["COOKING"] = "烹飪"
L["CRAFTING_WINDOW"] = "製作視窗"
L["CUSTOMISE_BAGANATOR"] = "自定義Baganator"
L["CUSTOMISE_EMPTY_SLOTS"] = "隱藏空格的背景"
L["CUSTOMISE_SHOW_TABS"] = "顯示最近角色的標籤"
L["DELETE_CHARACTER"] = "刪除角色"
L["DEPOSIT_REAGENTS"] = "存放材料"
L["ENABLE_BACKPACK_VIEW"] = "使用Baganator背包視窗 (需要重載)"
L["ENABLE_BANK_VIEW"] = "使用Baganator銀行視窗 (需要重載)"
L["ENABLE_GUILD_VIEW"] = "使用Baganator公會銀行視窗 (需要重載)"
L["ENCHANTING"] = "附魔"
L["ENGINEERING"] = "工程"
L["ENGRAVED_RUNE"] = "銘刻符文"
L["EQUIPMENT_SET"] = "裝備套裝"
L["EXPANSION"] = "資料片"
L["FISHING"] = "釣魚"
L["FORGE_OF_BONDS"] = "靈魂之絆熔爐"
L["GEMS"] = "珠寶"
L["GUILD_BANK"] = "公會銀行"
L["GUILD_BANK_DATA_MISSING_HINT"] = "此公會銀行尚未造訪過。"
L["GUILD_BANK_NO_TABS"] = "此公會銀行沒有標籤頁。"
--[[Translation missing --]]
L["GUILD_BANK_SORT_METHOD"] = "Guild Bank Sort Method"
L["GUILD_MONEY_LOGS_TOOLTIP_TEXT"] = "查閱公會銀行的存提款情況"
L["GUILD_MONEY_X"] = "金幣 - 總計：%s"
L["GUILD_MONEY_X_X"] = "金幣 - 提款：%s | 總計：%s"
L["GUILD_NO_TABS_PURCHASED"] = "沒有購買公會銀行標籤頁"
L["GUILD_TAB_INFO_TOOLTIP_TEXT"] = "查看此標籤頁保存的任何訊息"
L["GUILD_TAB_LOGS_TOOLTIP_TEXT"] = "查看此標籤頁的物品提取與存入情況"
L["GUILD_WITHDRAW_DEPOSIT_X_X"] = "物品 - 提取：%s | 存入：%s"
L["HERBALISM"] = "草藥"
L["HIDE_BOE_STATUS_ON_COMMON"] = "在垃圾/普通品質物品上隱藏任何裝綁狀態"
L["HIDE_IN_TOOLTIPS"] = "在工具提示中隱藏"
L["HOLD_SHIFT_TO_SHOW_ACCOUNT_TOTAL"] = "<按住shift來顯示帳號總計>"
L["ICON_CORNER_PRIORITIES"] = "圖示角落優先級"
L["ICON_CORNER_PRIORITIES_EXPLANATION"] = "選擇在物品按鈕圖示的每個角落都顯示哪些訊息，並優先考慮最需要的訊息。"
L["ICON_GREY_JUNK_ITEMS"] = "透過使圖示變灰來標記垃圾物品"
L["ICONS"] = "圖示"
L["INSCRIPTION"] = "銘文"
L["ITEM_LEVEL"] = "物品等級"
L["ITEM_QUALITY"] = "物品品質"
L["ITEM_QUALITY_BASIC"] = "物品品質 (基本)"
L["ITEM_QUALITY_ENHANCED"] = "物品品質 (增強)"
L["ITEM_TYPE"] = "物品類型"
L["ITEM_TYPE_BASIC"] = "物品類型 (基本)"
L["ITEM_TYPE_ENHANCED"] = "物品類型 (增強)"
L["ITEMS_FLASH_ON_ALT_CLICK"] = "[Alt]+點擊可高亮所有相同物品"
L["JEWELCRAFTING"] = "珠寶"
L["JUNK"] = "垃圾"
L["JUNK_DETECTION"] = "垃圾偵測"
L["KEYS"] = "鑰匙"
L["LEATHERWORKING"] = "製皮"
L["LOCK_INVENTORY_FRAMES"] = "鎖定庫存視窗框架"
L["MAIL"] = "信箱"
L["MINING"] = "採礦"
L["MONEY_LOGS"] = "金幣紀錄"
L["NO_TRANSACTIONS_AVAILABLE"] = "無可用交易"
L["OPEN_OPTIONS"] = "開啟選項"
L["PAWN"] = "Pawn"
L["PEDDLER"] = "商販"
L["PLACE_BAG_ROW_WITH_MISSING_SLOTS_AT_THE_TOP"] = "將缺少格位的背包列放在頂部"
L["POOR_QUALITY"] = "粗糙品質"
L["QUANTITY"] = "數量"
L["REAGENTS"] = "材料"
L["REALM_WIDE_GOLD_X"] = "金幣總計：%s"
L["REALM_X_X_X"] = "%s (x%s)"
L["REDUCE_SPACING_BETWEEN_UI_COMPONENTS"] = "減少介面元件之間的間距"
L["REMOVE_INVENTORY_BORDERS"] = "移除庫存視窗的邊框"
L["RESET_POSITIONS"] = "重設位置"
L["REVERSE_GROUPS_SORT_ORDER"] = "反轉群組排列順序"
L["SCRAP"] = "廢料"
L["SCRAPPING_MACHINE"] = "破爛回收機"
L["SEARCH_EVERYWHERE"] = "廣泛搜尋"
L["SEARCH_EVERYWHERE_TOOLTIP_TEXT_2"] = "將把搜尋結果發送到您的聊天中。"
L["SEARCH_TRY_X"] = "搜尋，嘗試 %s"
L["SELLJUNK"] = "賣出垃圾"
L["SHOW_BOA_STATUS"] = "顯示帳號綁定狀態 (慢)"
L["SHOW_BOE_STATUS"] = "顯示裝備綁定狀態"
L["SHOW_BUTTONS_ON_ALT"] = "只在按住 Alt 時顯示切換按鈕"
L["SHOW_CAN_I_MOG_IT_ICON"] = "顯示 Can I Mog It 圖示如插件已啟用"
L["SHOW_CHARACTER_RACE_ICONS"] = "顯示角色種族圖示"
L["SHOW_GUILD_BANK_BUTTON_RELOAD_REQUIRED"] = "顯示公會銀行按鍵 (需要重載)"
L["SHOW_IN_TOOLTIPS"] = "在工具提示中顯示"
L["SHOW_ITEM_LEVEL"] = "顯示裝備物品等級"
L["SHOW_PAWN_UPGRADE_ARROW"] = "顯示 Pawn 升級箭頭如插件已啟用"
L["SHOW_SORT_BUTTON"] = "顯示整理按鈕"
L["SHOW_TRANSFER_BUTTON"] = "顯示轉移按鈕"
L["SOCKET_INTERFACE"] = "插槽介面"
L["SORT"] = "整理"
L["SORT_IGNORE_SLOTS_AT_END_NOT_START"] = "忽略最後的格位，未啟動，進行排序"
L["SORT_METHOD"] = "排序方式"
L["SORT_START_AT_BOTTOM"] = "從背包底部開始排序物品"
L["SORTBAGS"] = "排序背包"
L["SORTING"] = "排序"
L["SOUL"] = "靈魂"
L["SYNDICATOR_ENABLE_MESSAGE"] = "使用Baganator時需要|cffd1b219Syndicator|r。"
L["SYNDICATOR_INSTALL_MESSAGE"] = "使用您的插件網站/客戶端安裝 |cffd1b219Syndicator|r 以使用 Baganator。"
L["TAB_INFO"] = "標籤頁訊息"
L["TAB_LOGS"] = "標籤頁紀錄"
L["THAT_ITEM_IS_EQUIPPED"] = "該物品已裝備"
L["THAT_ITEM_IS_IN_A_MAILBOX"] = "該物品在郵箱中"
L["THAT_ITEM_IS_IN_VOID_STORAGE"] = "該物品在虛空倉庫中"
L["THAT_ITEM_IS_LISTED_ON_THE_AUCTION_HOUSE"] = "該物品已在拍賣場列出"
L["THE_MERCHANT_DOESNT_WANT_ANY_OF_THOSE_ITEMS"] = "商店不想要任何這些物品"
L["TL"] = "交"
L["TO_OPEN_OPTIONS_X"] = "輸入 /bgr 開啟選項"
L["TOOLTIPS"] = "工具提示"
L["TRADE"] = "交易"
L["TRADEABLE_LOOT"] = "可交易拾取"
L["TRANSFER"] = "轉移"
L["TRANSFER_BANK_VIEW_TOOLTIP_TEXT"] = "將銀行搜尋的物品轉移放入背包中。"
L["TRANSFER_GUILD_VIEW_TOOLTIP_TEXT"] = "將搜尋到的物品從公會銀行轉移到背包裡。由於公會銀行欄多讀取速度較慢，因此轉移速度也較慢。"
L["TRANSFER_MAIN_VIEW_BANK_TOOLTIP_TEXT"] = "將背包搜尋的物品轉移放入銀行中。"
L["TRANSFER_MAIN_VIEW_GUILD_TOOLTIP_TEXT"] = "將搜尋到的物品從背包內轉移到公會銀行。由於公會銀行欄較多讀取速度較慢，因此傳輸速度也較慢。"
L["TRANSFER_MAIN_VIEW_MAIL_TOOLTIP_TEXT"] = "將搜尋到的物品附加到郵件中發送。"
L["TRANSFER_MAIN_VIEW_MERCHANT_TOOLTIP_TEXT"] = "將搜尋到的商品出售給商店（最多 12 件）。"
L["TRANSFER_MAIN_VIEW_SCRAPPER_TOOLTIP_TEXT"] = "將可報廢的物品放入破爛回收機。"
L["TRANSFER_MAIN_VIEW_TRADE_TOOLTIP_TEXT"] = "將搜尋到的商品加入交易視窗（最多 6 個商品）。"
L["TRANSFERS"] = "轉移"
L["UNLIMITED"] = "無限制"
L["USE_ITEM_QUALITY_COLORS_FOR_ICON_TEXT"] = "圖示上文字根據物品品質著色"
--[[Translation missing --]]
L["USING_X"] = "Using %s"
L["VENDOR"] = "商店"
L["VERSION_COLON_X"] = "版本：%s"
L["VOID_STORAGE"] = "虛空倉庫"
L["WINDOWS"] = "視窗"
L["X_BAG_COLUMNS"] = "背包 %s列"
L["X_BAG_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "排序時要忽略的 %s 常規背包格位（角色特定）"
L["X_BANK_COLUMNS"] = "銀行 %s列"
L["X_BANK_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "排序時要忽略的 %s 常規銀行格位（角色特定）"
L["X_GUILD_COLUMNS"] = "公會銀行 %s列"
L["X_ICON_SIZE"] = "圖示大小 %spx"
L["X_ICON_TEXT_FONT_SIZE"] = "圖示文字大小 %spt"
L["X_INFORMATION"] = "%s 訊息"
L["X_LOGS"] = "%s 紀錄"
L["X_TRANSPARENCY"] = "透明度 %s%%"
L["XS_BAGS"] = "%s 的背包"
L["XS_BANK"] = "%s 的銀行"
L["XS_BANK_AND_BAGS"] = "%s 的銀行和背包"
L["XS_GUILD_BANK"] = "%s 的公會銀行"


local L = Locales.zhCN

-- 1.14.2 port: skins
L["THEME"] = "主题"
L["DARK"] = "暗色"
L["SQUARE_ICONS"] = "方形图标"

-- 1.14.2 port: new items and the Recent category
L["NEW_ITEMS_FLASHING_ANIMATION"] = "新物品的闪烁动画"
L["CATEGORY_RECENT"] = "最近"
L["CATEGORY_RECENT_AUTO"] = "最近（自动）"
L["RECENT_TIMER"] = "最近计时"
L["RECENT_INCLUDE_OWNED"] = "包括已拥有"
L["IMMEDIATE"] = "立即"
L["FOREVER"] = "永久"
L["RECENT_HEADER_CLICK_MESSAGE"] = "点击标题立即清除。"
L["CLICK_TO_CLEAR_RECENT"] = "<点击清除最近>"

-- 1.14.2 port: fading at the vendor and auction house
L["FADE_ITEMS_NOT_MATCHING_SITUATION"] = "淡化不匹配的物品"

-- 1.14.2 port: saved searches
L["SEARCH_BOX"] = "搜索框"
L["SAVED_SEARCHES"] = "保存的搜索"
L["SAVE_SEARCH"] = "保存搜索"
L["CHOOSE_A_LABEL_FOR_THIS_SEARCH"] = "为此搜索选择一个标签"
L["NOTHING_TO_SAVE"] = "没有可保存的内容"

-- 1.14.2 port: Unusable items
L["MARK_UNUSABLE_ITEMS_IN_RED"] = "将不可用的物品标记为红色"

-- 1.14.2 port: Categories options page
L["BAG_VIEW_TYPE"] = "背包视图类型"
L["BANK_VIEW_TYPE"] = "银行视图类型"
L["SINGLE_BAG"] = "单背包"
L["CATEGORY_GROUPS"] = "分类分组"
L["CATEGORY_SPACING"] = "分类间距"
L["GROUP_IDENTICAL_ITEMS"] = "分组相同物品"
L["CATEGORY_SORT_METHOD"] = "分类排序方式"
L["CATEGORIES"] = "分类"
L["SHOW_ADD_BUTTONS"] = "显示添加按钮"
L["DRAGGING"] = "拖动时"
L["DRAGGING_THEN_ALT"] = "拖动后按 Alt"
L["NEVER"] = "从不"
L["SLOT"] = "栏位"
L["TYPE"] = "类型"
L["QUALITY"] = "品质"
L["HIDDEN"] = "隐藏"
L["SHOW_NAME_PREFIX"] = "显示名称前缀"
L["LOW"] = "低"
L["NORMAL"] = "普通"
L["HIGH"] = "高"
L["HIGHER"] = "更高"
L["HIGHEST"] = "最高"
L["PRIORITY"] = "优先级"
L["BACKPACK"] = "背包"
L["CHARACTER_BANK"] = "角色银行"
L["GROUP_BY"] = "分组方式"
L["SHOW_IN"] = "显示于"
L["NEW_CATEGORY"] = "新分类"
L["NEW_SECTION"] = "新分组"
L["ITEMS"] = "物品"
L["ADD_IDS"] = "添加ID"
L["ADD_ITEM_IDS_MESSAGE"] = "根据物品ID添加到物品列表"
L["RIGHT_CLICK_TO_REMOVE"] = "<右键-点击 移除>"
L["ITEM_INFORMATION_MISSING"] = "缺少物品信息"
L["INVALID_CATEGORY_IMPORT_FORMAT"] = "无效的分类导入格式"
L["INVALID_IMPORT"] = "导入无效"
L["IMPORT"] = "导入"
L["EXPORT"] = "导出"
L["INSERT_OR_CREATE"] = "插入或创建"
L["CREATE_NEW_CATEGORY"] = "创建新分类..."
L["CREATE_NEW_SECTION"] = "创建新分组..."
L["CREATE_NEW_DIVIDER"] = "创建新分隔线..."
L["MOVE"] = "移动"
L["GROUP_EMPTY_SLOTS"] = "分组空栏位"
L["CHANGE_COLOR"] = "更改颜色"
L["RIGHT_CLICK_TO_RESET"] = "<右键-点击 重置>"
L["ENABLE_CATEGORY_MODE_WARNING"] = "如果要使用分类，您需要启用分类视图"
L["PASTE_YOUR_IMPORT_STRING_HERE"] = "在此粘贴导入字符串"
L["CTRL_C_TO_COPY"] = "Ctrl+C 复制"

-- 1.14.2 port: category views
L["CATEGORY_SPELL_REAGENT"] = "施法材料"
L["CATEGORY_HEARTHSTONE"] = "炉石"
L["CATEGORY_EQUIPMENT_SETS_AUTO"] = "装备方案（自动）"
L["CATEGORY_EQUIPMENT_SET"] = "装备方案"
L["CATEGORY_BAG"] = "背包"
L["CATEGORY_OTHER"] = "其他"
L["CATEGORY_JUNK"] = "垃圾"
L["CATEGORY_INVENTORY_SLOTS_AUTO"] = "物品栏位（自动）"
L["EMPTY"] = "空"
L["SECTION_EQUIPMENT"] = "装备"
L["SECTION_CRAFTING"] = "制造"
L["ADD_TO_CATEGORY"] = "添加到分类"
L["REMOVE_FROM_CATEGORY"] = "从分类中移除"
L["RIGHT_CLICK_TO_TRANSFER"] = "<右键-点击 转移>"
L["RIGHT_CLICK_TO_VENDOR_12"] = "<右键点击出售给商人（最多12件物品）>"
L["GROUPING_ERA_0_1"] = "药水"
L["GROUPING_ERA_0_2"] = "药剂"
L["GROUPING_ERA_0_3"] = "合剂"
L["GROUPING_ERA_0_4"] = "卷轴"
L["GROUPING_ERA_0_5"] = "食物与饮料"
L["GROUPING_ERA_0_6"] = "物品强化"
L["GROUPING_ERA_0_7"] = "绷带"
L["GROUPING_ERA_7_1"] = "零件"
L["GROUPING_ERA_7_2"] = "爆炸物"
L["GROUPING_ERA_7_3"] = "装置"
L["GROUPING_ERA_7_5"] = "布料"
L["GROUPING_ERA_7_6"] = "皮革"
L["GROUPING_ERA_7_7"] = "金属与矿石"
L["GROUPING_ERA_7_8"] = "肉类"
L["GROUPING_ERA_7_9"] = "草药"
L["GROUPING_ERA_7_10"] = "元素"
L["GROUPING_ERA_7_12"] = "附魔"
L["ACCOUNT_GOLD_X"] = "帐号金币：%s"
L["ADD_A_CORNER_ITEM"] = "添加物品边角方案"
L["ALL_CHARACTERS"] = "全部角色"
L["AUCTION_HOUSE"] = "拍卖行"
L["AUTO_OPEN_CLOSE"] = "自动 打开/关闭"
L["AUTO_SORT_ON_OPENING_BAGS"] = "当打开背包时自动排序"
L["BAG_SLOTS"] = "背包栏位"
L["BAGANATOR"] = "Baganator"
L["BANK"] = "银行"
L["BANK_DATA_MISSING_HINT"] = "缺少银行数据。请访问银行 %s 来填充此窗口。"
L["BATTLE_PET_BREEDID"] = "战斗宠物品质ID"
L["BATTLE_PET_LEVEL"] = "战斗宠物等级"
L["BINDING_TYPE"] = "绑定状态"
L["BLIZZARD"] = "暴雪"
L["BOA"] = "帐绑"
L["BOE"] = "装绑"
L["BOU"] = "用绑"
L["BUTTONS"] = "按键"
L["BUY_REAGENT_BANK"] = "购买材料银行"
L["CAN_I_MOG_IT"] = "Can I Mog It"
L["CANNOT_ADD_ANY_MORE_ITEMS_TO_THIS_TRADE"] = "无法添加更多物品到此交易"
L["CANNOT_EDIT_GUILD_BANK_TAB_ERROR"] = "您无权编辑此选项"
L["CANNOT_SEARCH_BY_ITEM_LINK"] = "无法通过物品链接搜索"
L["CANNOT_WITHDRAW_ANY_MORE_ITEMS_FROM_THE_GUILD_BANK"] = "无法从公会银行提取更多物品"
L["CHARACTER_PANEL"] = "角色面板"
L["COMBINE_STACKS_ONLY"] = "仅合并堆叠"
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BAG"] = "你想转移背包内的所有物品？"
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BANK"] = "你想转移银行内的所有物品？"
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_GUILD_BANK"] = "您想从公会银行转移所有物品吗？"
L["COOKING"] = "烹饪"
L["CRAFTING_WINDOW"] = "专业窗口"
L["CUSTOMISE_BAGANATOR"] = "自定义Baganator设置"
L["CUSTOMISE_EMPTY_SLOTS"] = "隐藏空位的背景"
L["CUSTOMISE_SHOW_TABS"] = "显示最近角色使用的记录"
L["DELETE_CHARACTER"] = "删除角色"
L["DEPOSIT_REAGENTS"] = "存放材料"
L["ENABLE_BACKPACK_VIEW"] = "使用Baganator背包窗口（需/reload重载）"
L["ENABLE_BANK_VIEW"] = "使用Baganator银行窗口（需/reload重载）"
L["ENABLE_GUILD_VIEW"] = "使用Baganator公会银行窗口（需/reload重载）"
L["ENCHANTING"] = "附魔"
L["ENGINEERING"] = "工程"
L["ENGRAVED_RUNE"] = "铭刻符文"
L["EQUIPMENT_SET"] = "装备方案"
L["EXPANSION"] = "展开"
L["FISHING"] = "钓鱼"
L["FORGE_OF_BONDS"] = "羁绊熔炉"
L["GEMS"] = "珠宝"
L["GUILD_BANK"] = "公会银行"
--[[Translation missing --]]
L["GUILD_BANK_DATA_MISSING_HINT"] = "This guild bank hasn't been visited yet."
--[[Translation missing --]]
L["GUILD_BANK_NO_TABS"] = "There are no tabs in this guild bank."
--[[Translation missing --]]
L["GUILD_BANK_SORT_METHOD"] = "Guild Bank Sort Method"
L["GUILD_MONEY_LOGS_TOOLTIP_TEXT"] = "查看公会银行的提款和存款情况"
L["GUILD_MONEY_X"] = "金币 - 总计： %s"
L["GUILD_MONEY_X_X"] = "金币 - 提款： %s | 总计： %s"
L["GUILD_NO_TABS_PURCHASED"] = "未购买公会银行标签"
L["GUILD_TAB_INFO_TOOLTIP_TEXT"] = "查看保存的有关此选项的任何信息"
L["GUILD_TAB_LOGS_TOOLTIP_TEXT"] = "查看该选项的物品提取和存入情况"
L["GUILD_WITHDRAW_DEPOSIT_X_X"] = "物品 - 提取： %s | 存入： %s"
L["HERBALISM"] = "草药"
L["HIDE_BOE_STATUS_ON_COMMON"] = "隐藏垃圾/普通品质物品上的装绑状态"
L["HIDE_IN_TOOLTIPS"] = "在鼠标提示中隐藏"
L["HOLD_SHIFT_TO_SHOW_ACCOUNT_TOTAL"] = "<按住 shift 键显示账号总计>"
L["ICON_CORNER_PRIORITIES"] = "边角图标优先显示"
L["ICON_CORNER_PRIORITIES_EXPLANATION"] = "选择在物品图标的角落位置显示哪些信息，并优先显示最需要的信息。"
L["ICON_GREY_JUNK_ITEMS"] = "图标变灰来标记垃圾物品"
L["ICONS"] = "图标"
L["INSCRIPTION"] = "铭文"
L["ITEM_LEVEL"] = "物品等级"
L["ITEM_QUALITY"] = "物品品质"
L["ITEM_QUALITY_BASIC"] = "物品品质（基础）"
L["ITEM_QUALITY_ENHANCED"] = "物品品质（增强）"
L["ITEM_TYPE"] = "物品类型"
L["ITEM_TYPE_BASIC"] = "物品类型（基础）"
L["ITEM_TYPE_ENHANCED"] = "物品类型（增强）"
L["ITEMS_FLASH_ON_ALT_CLICK"] = " [Alt]+ 点击时高亮所有相同物品"
L["JEWELCRAFTING"] = "珠宝"
L["JUNK"] = "垃圾"
L["JUNK_DETECTION"] = "扫描垃圾"
L["KEYS"] = "钥匙"
L["LEATHERWORKING"] = "制皮"
L["LOCK_INVENTORY_FRAMES"] = "锁定库存窗口"
L["MAIL"] = "信箱"
L["MINING"] = "采矿"
L["MONEY_LOGS"] = "货币记录"
L["NO_TRANSACTIONS_AVAILABLE"] = "无可用交易"
L["OPEN_OPTIONS"] = "打开选项"
L["PAWN"] = "Pawn"
L["PEDDLER"] = "商人"
L["PLACE_BAG_ROW_WITH_MISSING_SLOTS_AT_THE_TOP"] = "将缺少格位的背包放在顶部"
L["POOR_QUALITY"] = "粗糙品质"
L["QUANTITY"] = "数量"
L["REAGENTS"] = "材料"
L["REALM_WIDE_GOLD_X"] = "金币总计：%s"
L["REALM_X_X_X"] = "%s (x%s)"
L["REDUCE_SPACING_BETWEEN_UI_COMPONENTS"] = "减少界面之间的间距"
L["REMOVE_INVENTORY_BORDERS"] = "移除清单窗口的边框"
L["RESET_POSITIONS"] = "重置位置"
L["REVERSE_GROUPS_SORT_ORDER"] = "反转分类的排序"
L["SCRAP"] = "废料"
L["SCRAPPING_MACHINE"] = "拆解机"
L["SEARCH_EVERYWHERE"] = "扩大搜索"
L["SEARCH_EVERYWHERE_TOOLTIP_TEXT_2"] = "将搜索结果发送到聊天信息中。"
L["SEARCH_TRY_X"] = "搜索，尝试 %s"
L["SELLJUNK"] = "出售垃圾"
L["SHOW_BOA_STATUS"] = "显示帐绑状态（慢）"
L["SHOW_BOE_STATUS"] = "显示装绑状态"
L["SHOW_BUTTONS_ON_ALT"] = "仅在按住 Alt 时显示切换"
L["SHOW_CAN_I_MOG_IT_ICON"] = "显示 Can I Mog It 提示图标需启用插件"
L["SHOW_CHARACTER_RACE_ICONS"] = "显示角色种族图标"
L["SHOW_GUILD_BANK_BUTTON_RELOAD_REQUIRED"] = "显示公会银行按钮（需要/reload重新加载）"
L["SHOW_IN_TOOLTIPS"] = "在鼠标提示中显示"
L["SHOW_ITEM_LEVEL"] = "显示物品等级"
L["SHOW_PAWN_UPGRADE_ARROW"] = "显示 Pawn 升级图标需启用插件"
L["SHOW_SORT_BUTTON"] = "显示整理按键"
L["SHOW_TRANSFER_BUTTON"] = "显示转移按键"
L["SOCKET_INTERFACE"] = "插槽界面"
L["SORT"] = "整理"
L["SORT_IGNORE_SLOTS_AT_END_NOT_START"] = "总是忽视装备栏，未启动，进行排序"
L["SORT_METHOD"] = "排序方式"
L["SORT_START_AT_BOTTOM"] = "将分类好的物品放在背包底部"
L["SORTBAGS"] = "SortBags"
L["SORTING"] = "排序"
L["SOUL"] = "魂"
L["SYNDICATOR_ENABLE_MESSAGE"] = "使用Baganator时需要|cffd1b219Syndicator|r "
L["SYNDICATOR_INSTALL_MESSAGE"] = "使用您的插件网站/客户端安装|cffd1b219Syndicator|r以使用 Baganator。"
L["TAB_INFO"] = "标签信息"
L["TAB_LOGS"] = "标签记录"
L["THAT_ITEM_IS_EQUIPPED"] = "该物品已装备"
L["THAT_ITEM_IS_IN_A_MAILBOX"] = "该物品在信箱"
L["THAT_ITEM_IS_IN_VOID_STORAGE"] = "该物品在虚空仓库"
L["THAT_ITEM_IS_LISTED_ON_THE_AUCTION_HOUSE"] = "该物品已在拍卖行上架"
L["THE_MERCHANT_DOESNT_WANT_ANY_OF_THOSE_ITEMS"] = "商人不想要这些物品"
L["TL"] = "交"
L["TO_OPEN_OPTIONS_X"] = "输入/bgr 打开选项"
L["TOOLTIPS"] = "鼠标提示"
L["TRADE"] = "交易"
L["TRADEABLE_LOOT"] = "拾取可交易"
L["TRANSFER"] = "转移"
L["TRANSFER_BANK_VIEW_TOOLTIP_TEXT"] = "将在银行搜索出来的物品转移到背包中。"
L["TRANSFER_GUILD_VIEW_TOOLTIP_TEXT"] = "将搜索到的物品从公会银行转移到背包里。由于公会银行栏多读取速度较慢，因此转移速度也较慢。"
L["TRANSFER_MAIN_VIEW_BANK_TOOLTIP_TEXT"] = "将背包内搜索出来的物品转移到银行。"
L["TRANSFER_MAIN_VIEW_GUILD_TOOLTIP_TEXT"] = "将搜索到的物品从背包内转移到公会银行。由于公会银行栏较多读取速度较慢，因此传输速度也较慢。"
L["TRANSFER_MAIN_VIEW_MAIL_TOOLTIP_TEXT"] = "将搜索到的物品添加到邮件内并发送。"
L["TRANSFER_MAIN_VIEW_MERCHANT_TOOLTIP_TEXT"] = "将搜索到的物品出售给商人（最多 12 件）。"
L["TRANSFER_MAIN_VIEW_SCRAPPER_TOOLTIP_TEXT"] = "将可拆解物品放入拆解机内。"
L["TRANSFER_MAIN_VIEW_TRADE_TOOLTIP_TEXT"] = "将搜索到的物品添加到交易窗口（最多 6 个物品）。"
L["TRANSFERS"] = "转移"
L["UNLIMITED"] = "无限"
L["USE_ITEM_QUALITY_COLORS_FOR_ICON_TEXT"] = "图标上的文字根据物品的品质着色"
--[[Translation missing --]]
L["USING_X"] = "Using %s"
L["VENDOR"] = "商店"
L["VERSION_COLON_X"] = "版本：%s"
L["VOID_STORAGE"] = "虚空仓库"
L["WINDOWS"] = "窗口"
L["X_BAG_COLUMNS"] = "背包列数：%s "
L["X_BAG_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "整理时忽略的 %s 背包位（特定角色）"
L["X_BANK_COLUMNS"] = "银行背包列数：%s "
L["X_BANK_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "整理时忽略的 %s 银行背包位（特定角色）"
L["X_GUILD_COLUMNS"] = "%s 公会银行栏"
L["X_ICON_SIZE"] = "图标缩放：%s "
L["X_ICON_TEXT_FONT_SIZE"] = "字体大小：%s"
L["X_INFORMATION"] = "%s 信息"
L["X_LOGS"] = "%s 记录"
L["X_TRANSPARENCY"] = "透明度：%s%% "
L["XS_BAGS"] = "%s 的背包"
L["XS_BANK"] = "%s 的银行"
L["XS_BANK_AND_BAGS"] = "%s 的银行和背包"
L["XS_GUILD_BANK"] = "%s's 公会银行"


local L = Locales.koKR

-- 1.14.2 port: skins
L["THEME"] = "테마"
L["DARK"] = "어둡게"
L["SQUARE_ICONS"] = "사각형 아이콘"

-- 1.14.2 port: new items and the Recent category
L["NEW_ITEMS_FLASHING_ANIMATION"] = "새 아이템 깜빡임 애니메이션"
L["CATEGORY_RECENT"] = "최근"
L["CATEGORY_RECENT_AUTO"] = "최근 (자동)"
L["RECENT_TIMER"] = "최근 타이머"
L["RECENT_INCLUDE_OWNED"] = "소유 포함"
L["IMMEDIATE"] = "즉각적인"
L["FOREVER"] = "영원"
L["RECENT_HEADER_CLICK_MESSAGE"] = "제목을 클릭하면 즉시 삭제됩니다."
L["CLICK_TO_CLEAR_RECENT"] = "<최근 항목을 지우려면 클릭>"

-- 1.14.2 port: fading at the vendor and auction house
L["FADE_ITEMS_NOT_MATCHING_SITUATION"] = "상황에 맞지 않는 아이템 음영 처리"

-- 1.14.2 port: saved searches
L["SEARCH_BOX"] = "검색창"
L["SAVED_SEARCHES"] = "저장된 검색어"
L["SAVE_SEARCH"] = "검색 저장"
L["CHOOSE_A_LABEL_FOR_THIS_SEARCH"] = "이 검색에 대한 라벨를 선택하세요"
L["NOTHING_TO_SAVE"] = "저장할 내용이 없습니다."

-- 1.14.2 port: Unusable items
L["MARK_UNUSABLE_ITEMS_IN_RED"] = "사용할 수 없는 아이템은 빨간색으로 표시"

-- 1.14.2 port: Categories options page
L["BAG_VIEW_TYPE"] = "가방 보기 유형"
L["BANK_VIEW_TYPE"] = "은행 보기 유형"
L["SINGLE_BAG"] = "싱글 가방"
L["CATEGORY_GROUPS"] = "카테고리 그룹"
L["CATEGORY_SPACING"] = "카테고리 간격"
L["GROUP_IDENTICAL_ITEMS"] = "동일한 아이템 그룹화"
L["CATEGORY_SORT_METHOD"] = "카테고리 정렬 방법"
L["CATEGORIES"] = "카테고리"
L["SHOW_ADD_BUTTONS"] = "추가 버튼 표시"
L["DRAGGING"] = "드래그"
L["DRAGGING_THEN_ALT"] = "드래그 후 Alt"
L["NEVER"] = "안함"
L["SLOT"] = "슬롯"
L["TYPE"] = "타입"
L["QUALITY"] = "품질"
L["HIDDEN"] = "숨김"
L["SHOW_NAME_PREFIX"] = "이름 접두사 표시"
L["LOW"] = "낮음"
L["NORMAL"] = "보통"
L["HIGH"] = "높음"
L["HIGHER"] = "더 높음"
L["HIGHEST"] = "가장 높음"
L["PRIORITY"] = "우선 사항"
L["BACKPACK"] = "기본 가방"
L["CHARACTER_BANK"] = "캐릭터 은행"
L["GROUP_BY"] = "그룹화 기준"
L["SHOW_IN"] = "표시 위치"
L["NEW_CATEGORY"] = "새 카테고리"
L["NEW_SECTION"] = "새 섹션"
L["ITEMS"] = "아이템"
L["ADD_IDS"] = "ID 추가"
L["ADD_ITEM_IDS_MESSAGE"] = "아이템 ID별로 목록 추가"
L["RIGHT_CLICK_TO_REMOVE"] = "<우클릭 삭제>"
L["ITEM_INFORMATION_MISSING"] = "아이템 정보 없음"
L["INVALID_CATEGORY_IMPORT_FORMAT"] = "잘못된 카테고리 가져오기 형식"
L["INVALID_IMPORT"] = "Invalid import"
L["IMPORT"] = "가져오기"
L["EXPORT"] = "내보내기"
L["INSERT_OR_CREATE"] = "삽입 또는 생성"
L["CREATE_NEW_CATEGORY"] = "새 카테고리 만들기..."
L["CREATE_NEW_SECTION"] = "새 그룹 만들기..."
L["CREATE_NEW_DIVIDER"] = "새 구분선 만들기..."
L["MOVE"] = "이동"
L["GROUP_EMPTY_SLOTS"] = "그룹 빈 칸"
L["CHANGE_COLOR"] = "색상 변경"
L["RIGHT_CLICK_TO_RESET"] = "<우클릭 초기화>"
L["ENABLE_CATEGORY_MODE_WARNING"] = "카테고리를 사용하려면 카테고리 보기를 활성화해야 합니다."
L["PASTE_YOUR_IMPORT_STRING_HERE"] = "여기에 가져온 문자열을 붙여 넣으세요"
L["CTRL_C_TO_COPY"] = "Ctrl+C로 복사"

-- 1.14.2 port: category views
L["CATEGORY_SPELL_REAGENT"] = "Spell Reagent"
L["CATEGORY_HEARTHSTONE"] = "귀환석"
L["CATEGORY_EQUIPMENT_SETS_AUTO"] = "장비 세트 (자동)"
L["CATEGORY_EQUIPMENT_SET"] = "장비 세트"
L["CATEGORY_BAG"] = "가방"
L["CATEGORY_OTHER"] = "기타"
L["CATEGORY_JUNK"] = "잡동사니"
L["CATEGORY_INVENTORY_SLOTS_AUTO"] = "재고 (자동)"
L["EMPTY"] = "빈칸"
L["SECTION_EQUIPMENT"] = "장비"
L["SECTION_CRAFTING"] = "제작"
L["ADD_TO_CATEGORY"] = "카테고리 추가"
L["REMOVE_FROM_CATEGORY"] = "카테고리에서 삭제"
L["RIGHT_CLICK_TO_TRANSFER"] = "<우클릭 이전>"
L["RIGHT_CLICK_TO_VENDOR_12"] = "<상인 우클릭 (최대 12개 제한)>"
L["GROUPING_ERA_0_1"] = "물약"
L["GROUPING_ERA_0_2"] = "비약"
L["GROUPING_ERA_0_3"] = "영약"
L["GROUPING_ERA_0_4"] = "두루마리"
L["GROUPING_ERA_0_5"] = "음식 및 음료"
L["GROUPING_ERA_0_6"] = "아이템 강화"
L["GROUPING_ERA_0_7"] = "붕대"
L["GROUPING_ERA_7_1"] = "부품"
L["GROUPING_ERA_7_2"] = "폭발물"
L["GROUPING_ERA_7_3"] = "장치"
L["GROUPING_ERA_7_5"] = "천"
L["GROUPING_ERA_7_6"] = "가죽"
L["GROUPING_ERA_7_7"] = "광석 & 주괴"
L["GROUPING_ERA_7_8"] = "고기"
L["GROUPING_ERA_7_9"] = "약초"
L["GROUPING_ERA_7_10"] = "원소"
L["GROUPING_ERA_7_12"] = "마법부여"
L["ACCOUNT_GOLD_X"] = "계정 총 소지금: %s"
L["ADD_A_CORNER_ITEM"] = "추가 정보 선택"
L["ALL_CHARACTERS"] = "모든 캐릭터"
L["AUCTION_HOUSE"] = "경매장"
L["AUTO_OPEN_CLOSE"] = "자동 열기/닫기"
L["AUTO_SORT_ON_OPENING_BAGS"] = "가방을 열 때 자동으로 정렬하기"
L["BAG_SLOTS"] = "가방 표시"
L["BAGANATOR"] = "Baganator"
L["BANK"] = "은행"
L["BANK_DATA_MISSING_HINT"] = "은행 정보가 누락되었습니다. %s의 은행을 표시하려면 은행원을 방문하세요."
--[[Translation missing --]]
L["BATTLE_PET_BREEDID"] = "Battle Pet BreedID"
L["BATTLE_PET_LEVEL"] = "전투 애완 동물 레벨"
L["BINDING_TYPE"] = "귀속 유형"
L["BLIZZARD"] = "기본"
L["BOA"] = "BoA"
L["BOE"] = "BoE"
--[[Translation missing --]]
L["BOU"] = "BoU"
L["BUTTONS"] = "버튼"
L["BUY_REAGENT_BANK"] = "재료 은행 구매"
L["CAN_I_MOG_IT"] = "Can I Mog It"
L["CANNOT_ADD_ANY_MORE_ITEMS_TO_THIS_TRADE"] = "거래에 아이템을 더이상 추가할 수 없습니다."
--[[Translation missing --]]
L["CANNOT_EDIT_GUILD_BANK_TAB_ERROR"] = "You do not have permissions to edit this tab"
--[[Translation missing --]]
L["CANNOT_SEARCH_BY_ITEM_LINK"] = "Cannot search by item link"
--[[Translation missing --]]
L["CANNOT_WITHDRAW_ANY_MORE_ITEMS_FROM_THE_GUILD_BANK"] = "Cannot withdrawl any more items from the guild bank"
--[[Translation missing --]]
L["CHARACTER_PANEL"] = "Character Panel"
--[[Translation missing --]]
L["COMBINE_STACKS_ONLY"] = "Combine Stacks Only"
--[[Translation missing --]]
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BAG"] = "Do you want to transfer ALL items in your bags?"
--[[Translation missing --]]
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BANK"] = "Do you want to transfer ALL items from the bank?"
--[[Translation missing --]]
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_GUILD_BANK"] = "Do you want to transfer ALL items from the guild bank?"
L["COOKING"] = "요리"
L["CRAFTING_WINDOW"] = "제작창"
L["CUSTOMISE_BAGANATOR"] = "Baganator 설정"
L["CUSTOMISE_EMPTY_SLOTS"] = "빈 공간의 배경 숨기기"
L["CUSTOMISE_SHOW_TABS"] = "최근 접속한 캐릭터의 탭 표시"
L["DELETE_CHARACTER"] = "캐릭터 삭제"
L["DEPOSIT_REAGENTS"] = "재료 은행에 보관"
--[[Translation missing --]]
L["ENABLE_BACKPACK_VIEW"] = "Use Baganator backpack view (reload required)"
--[[Translation missing --]]
L["ENABLE_BANK_VIEW"] = "Use Baganator bank view (reload required)"
L["ENABLE_GUILD_VIEW"] = "길드 은행 보기 사용 (UI  재시작 필요)"
L["ENCHANTING"] = "마법부여"
L["ENGINEERING"] = "기계공학"
L["ENGRAVED_RUNE"] = "Engraved Rune"
L["EQUIPMENT_SET"] = "착용 세트"
L["EXPANSION"] = "확장팩"
L["FISHING"] = "낚시"
L["FORGE_OF_BONDS"] = "결속의 제련소"
L["GEMS"] = "보석"
L["GUILD_BANK"] = "길드 은행"
--[[Translation missing --]]
L["GUILD_BANK_DATA_MISSING_HINT"] = "This guild bank hasn't been visited yet."
--[[Translation missing --]]
L["GUILD_BANK_NO_TABS"] = "There are no tabs in this guild bank."
--[[Translation missing --]]
L["GUILD_BANK_SORT_METHOD"] = "Guild Bank Sort Method"
--[[Translation missing --]]
L["GUILD_MONEY_LOGS_TOOLTIP_TEXT"] = "See withdrawals and deposits of money for the guild bank"
--[[Translation missing --]]
L["GUILD_MONEY_X"] = "Gold - Total: %s"
--[[Translation missing --]]
L["GUILD_MONEY_X_X"] = "Gold - Withdraw: %s | Total: %s"
--[[Translation missing --]]
L["GUILD_NO_TABS_PURCHASED"] = "No guild bank tabs purchased"
--[[Translation missing --]]
L["GUILD_TAB_INFO_TOOLTIP_TEXT"] = "See any stored information about this tab"
--[[Translation missing --]]
L["GUILD_TAB_LOGS_TOOLTIP_TEXT"] = "See withdrawals and deposits of items for this tab"
--[[Translation missing --]]
L["GUILD_WITHDRAW_DEPOSIT_X_X"] = "Items - Withdraw: %s | Deposit: %s"
L["HERBALISM"] = "약초채집"
L["HIDE_BOE_STATUS_ON_COMMON"] = "하급/일반 아이템의 착용 시 귀속 상태 숨김"
L["HIDE_IN_TOOLTIPS"] = "툴팁 숨기기"
L["HOLD_SHIFT_TO_SHOW_ACCOUNT_TOTAL"] = "SHIFT 키를 누르면 계정의 총 소지금을 표시"
L["ICON_CORNER_PRIORITIES"] = "슬롯 모서리 우선순위"
L["ICON_CORNER_PRIORITIES_EXPLANATION"] = "가방 슬롯의 모서리의 아이콘에  표시할 정보를 선택하고 가장 원하는 정보의 우선순위를 지정할 수 있습니다."
L["ICON_GREY_JUNK_ITEMS"] = "불필요한 아이템을 회색 아이콘으로 표시"
L["ICONS"] = "아이콘"
L["INSCRIPTION"] = "주문각인"
L["ITEM_LEVEL"] = "아이템 레벨"
L["ITEM_QUALITY"] = "아이템 품질"
--[[Translation missing --]]
L["ITEM_QUALITY_BASIC"] = "Item Quality (basic)"
--[[Translation missing --]]
L["ITEM_QUALITY_ENHANCED"] = "Item Quality (enhanced)"
L["ITEM_TYPE"] = "아이템 유형"
--[[Translation missing --]]
L["ITEM_TYPE_BASIC"] = "Item Type (basic)"
--[[Translation missing --]]
L["ITEM_TYPE_ENHANCED"] = "Item Type (enhanced)"
L["ITEMS_FLASH_ON_ALT_CLICK"] = "아이템을 Alt+클릭할 때, 동일한 아이템은 반짝거리게 표시"
L["JEWELCRAFTING"] = "보석세공"
--[[Translation missing --]]
L["JUNK"] = "Junk"
L["JUNK_DETECTION"] = "필요없는 아이템 감지"
--[[Translation missing --]]
L["KEYS"] = "Keys"
L["LEATHERWORKING"] = "가죽세공"
L["LOCK_INVENTORY_FRAMES"] = "가방 창 고정"
L["MAIL"] = "우편함"
L["MINING"] = "채광"
--[[Translation missing --]]
L["MONEY_LOGS"] = "Money Logs"
--[[Translation missing --]]
L["NO_TRANSACTIONS_AVAILABLE"] = "No Transactions Available"
--[[Translation missing --]]
L["OPEN_OPTIONS"] = "Open Options"
L["PAWN"] = "Pawn"
--[[Translation missing --]]
L["PEDDLER"] = "Peddler"
L["PLACE_BAG_ROW_WITH_MISSING_SLOTS_AT_THE_TOP"] = "가방 슬롯으로 표시되지 않은 공간을 가방 맨 위에 표시"
L["POOR_QUALITY"] = "낮은 등급"
L["QUANTITY"] = "수량"
L["REAGENTS"] = "재료"
L["REALM_WIDE_GOLD_X"] = "서버 합계 소지금: %s"
--[[Translation missing --]]
L["REALM_X_X_X"] = "%s (x%s)"
L["REDUCE_SPACING_BETWEEN_UI_COMPONENTS"] = "UI 구성 요소(아이템 칸)의 간격 줄이기"
L["REMOVE_INVENTORY_BORDERS"] = "가방창에서 테두리 제거"
L["RESET_POSITIONS"] = "위치 초기화"
L["REVERSE_GROUPS_SORT_ORDER"] = "역순으로 정렬"
--[[Translation missing --]]
L["SCRAP"] = "Scrap"
--[[Translation missing --]]
L["SCRAPPING_MACHINE"] = "Scrapping Machine"
--[[Translation missing --]]
L["SEARCH_EVERYWHERE"] = "Search Everywhere"
--[[Translation missing --]]
L["SEARCH_EVERYWHERE_TOOLTIP_TEXT_2"] = "Will print the search results to your chat."
--[[Translation missing --]]
L["SEARCH_TRY_X"] = "Search, try %s"
--[[Translation missing --]]
L["SELLJUNK"] = "SellJunk"
L["SHOW_BOA_STATUS"] = "계정귀속 아이템 상태 표시 (느림)"
--[[Translation missing --]]
L["SHOW_BOE_STATUS"] = "Show equipment BoE status"
L["SHOW_BUTTONS_ON_ALT"] = "가방에서 ALT키를 누른 상태에서면 버튼 표시(재료 가방)"
L["SHOW_CAN_I_MOG_IT_ICON"] = "Can I Mog It 애드온의 아이콘 표시"
L["SHOW_CHARACTER_RACE_ICONS"] = "캐릭터의 종족 아이콘 표시"
L["SHOW_GUILD_BANK_BUTTON_RELOAD_REQUIRED"] = "길드 은행 버튼 표시 (UI 재시작 필요)"
L["SHOW_IN_TOOLTIPS"] = "툴팁 표시"
L["SHOW_ITEM_LEVEL"] = "장비 아이템 레벨 표시"
L["SHOW_PAWN_UPGRADE_ARROW"] = "Pawn의 업그레이드 화살표 표시 (애드온 설치시)"
L["SHOW_SORT_BUTTON"] = "정렬 버튼 표시"
L["SHOW_TRANSFER_BUTTON"] = "옮기기 버튼 표시"
L["SOCKET_INTERFACE"] = "보석 장착"
L["SORT"] = "정렬"
L["SORT_IGNORE_SLOTS_AT_END_NOT_START"] = "정렬을 위해 시작이 아닌 마지막 슬롯을 무시"
L["SORT_METHOD"] = "정렬 방법"
L["SORT_START_AT_BOTTOM"] = "가방의 아래부터 아이템 정렬 시작"
--[[Translation missing --]]
L["SORTBAGS"] = "SortBags"
L["SORTING"] = "정렬"
--[[Translation missing --]]
L["SOUL"] = "Soul"
--[[Translation missing --]]
L["SYNDICATOR_ENABLE_MESSAGE"] = "|cffd1b219Syndicator|r is required to use Baganator."
--[[Translation missing --]]
L["SYNDICATOR_INSTALL_MESSAGE"] = "Use your addon website/client to install |cffd1b219Syndicator|r in order to use Baganator."
--[[Translation missing --]]
L["TAB_INFO"] = "Tab Information"
--[[Translation missing --]]
L["TAB_LOGS"] = "Tab Logs"
--[[Translation missing --]]
L["THAT_ITEM_IS_EQUIPPED"] = "That item is equipped"
--[[Translation missing --]]
L["THAT_ITEM_IS_IN_A_MAILBOX"] = "That item is in a mailbox"
--[[Translation missing --]]
L["THAT_ITEM_IS_IN_VOID_STORAGE"] = "That item is in void storage"
--[[Translation missing --]]
L["THAT_ITEM_IS_LISTED_ON_THE_AUCTION_HOUSE"] = "That item is listed on the auction house"
--[[Translation missing --]]
L["THE_MERCHANT_DOESNT_WANT_ANY_OF_THOSE_ITEMS"] = "The merchant doesn't want any of those items"
L["TL"] = "TL"
--[[Translation missing --]]
L["TO_OPEN_OPTIONS_X"] = "Access options with /bgr"
L["TOOLTIPS"] = "툴팁"
L["TRADE"] = "거래"
--[[Translation missing --]]
L["TRADEABLE_LOOT"] = "Tradeable Loot"
L["TRANSFER"] = "옮기기"
--[[Translation missing --]]
L["TRANSFER_BANK_VIEW_TOOLTIP_TEXT"] = "Move searched for items out from the bank into the bags."
--[[Translation missing --]]
L["TRANSFER_GUILD_VIEW_TOOLTIP_TEXT"] = [=[Move searched for items out from the guild bank into the bags.

Transfers are slow due to the underlying guild bank being slow.]=]
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_BANK_TOOLTIP_TEXT"] = "Move searched for items out from the bags into the bank."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_GUILD_TOOLTIP_TEXT"] = [=[Move searched for items out from the bags into the guild bank.

Transfers are slow due to the underlying guild bank being slow.]=]
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_MAIL_TOOLTIP_TEXT"] = "Attach the searched for items to a mail for sending."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_MERCHANT_TOOLTIP_TEXT"] = "Sell searched for items to the merchant (max 12)."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_SCRAPPER_TOOLTIP_TEXT"] = "Place scrappable items into the scrapping machine."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_TRADE_TOOLTIP_TEXT"] = "Add searched for items to the trade window (up to 6 items)."
L["TRANSFERS"] = "옮기기"
--[[Translation missing --]]
L["UNLIMITED"] = "Unlimited"
L["USE_ITEM_QUALITY_COLORS_FOR_ICON_TEXT"] = "아이템 레벨 글자를 아이템 등급 색상으로 표시"
--[[Translation missing --]]
L["USING_X"] = "Using %s"
L["VENDOR"] = "상인"
--[[Translation missing --]]
L["VERSION_COLON_X"] = "Version: %s"
L["VOID_STORAGE"] = "공허보관소"
L["WINDOWS"] = "창"
L["X_BAG_COLUMNS"] = "%s 가방 칸 수"
--[[Translation missing --]]
L["X_BAG_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "%s regular bag slots to ignore when sorting (character specific)"
L["X_BANK_COLUMNS"] = "%s 은행 칸 수"
--[[Translation missing --]]
L["X_BANK_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "%s regular bank slots to ignore when sorting (character specific)"
L["X_GUILD_COLUMNS"] = "%s 길드 은행 칸 수"
L["X_ICON_SIZE"] = "%spx 아이콘 크기"
L["X_ICON_TEXT_FONT_SIZE"] = "%spt 아이콘 글자 크기"
--[[Translation missing --]]
L["X_INFORMATION"] = "%s Information"
--[[Translation missing --]]
L["X_LOGS"] = "%s Logs"
L["X_TRANSPARENCY"] = "%s%% 투명도"
L["XS_BAGS"] = "%s의 가방"
L["XS_BANK"] = "%s의 은행"
L["XS_BANK_AND_BAGS"] = "%s의 은행과 가방"
L["XS_GUILD_BANK"] = "%s의 길드 은행"


local L = Locales.itIT

-- 1.14.2 port: skins
L["THEME"] = "Theme"
L["DARK"] = "Dark"
L["SQUARE_ICONS"] = "Square icons"

-- 1.14.2 port: new items and the Recent category
L["NEW_ITEMS_FLASHING_ANIMATION"] = "Flashing animation for new items"
L["CATEGORY_RECENT"] = "Recent"
L["CATEGORY_RECENT_AUTO"] = "Recent (Auto)"
L["RECENT_TIMER"] = "Recent timer"
L["RECENT_INCLUDE_OWNED"] = "Include owned"
L["IMMEDIATE"] = "Immediate"
L["FOREVER"] = "Forever"
L["RECENT_HEADER_CLICK_MESSAGE"] = "Click heading to clear immediately."
L["CLICK_TO_CLEAR_RECENT"] = "<Click to clear recent>"

-- 1.14.2 port: fading at the vendor and auction house
L["FADE_ITEMS_NOT_MATCHING_SITUATION"] = "Fade items not matching situation"

-- 1.14.2 port: saved searches
L["SEARCH_BOX"] = "Search box"
L["SAVED_SEARCHES"] = "Saved Searches"
L["SAVE_SEARCH"] = "Save Search"
L["CHOOSE_A_LABEL_FOR_THIS_SEARCH"] = "Choose a label for this search"
L["NOTHING_TO_SAVE"] = "Nothing to save"

-- 1.14.2 port: Unusable items
L["MARK_UNUSABLE_ITEMS_IN_RED"] = "Mark unusable items in red"

-- 1.14.2 port: Categories options page
L["BAG_VIEW_TYPE"] = "Bag view type"
L["BANK_VIEW_TYPE"] = "Bank view type"
L["SINGLE_BAG"] = "Single bag"
L["CATEGORY_GROUPS"] = "Category groups"
L["CATEGORY_SPACING"] = "Category spacing"
L["GROUP_IDENTICAL_ITEMS"] = "Group identical items"
L["CATEGORY_SORT_METHOD"] = "Category sort method"
L["CATEGORIES"] = "Categories"
L["SHOW_ADD_BUTTONS"] = "Show add buttons"
L["DRAGGING"] = "Dragging"
L["DRAGGING_THEN_ALT"] = "Dragging then Alt"
L["NEVER"] = "Never"
L["SLOT"] = "Slot"
L["TYPE"] = "Type"
L["QUALITY"] = "Quality"
L["HIDDEN"] = "Hidden"
L["SHOW_NAME_PREFIX"] = "Show name prefix"
L["LOW"] = "Low"
L["NORMAL"] = "Normal"
L["HIGH"] = "High"
L["HIGHER"] = "Higher"
L["HIGHEST"] = "Highest"
L["PRIORITY"] = "Priority"
L["BACKPACK"] = "Backpack"
L["CHARACTER_BANK"] = "Character Bank"
L["GROUP_BY"] = "Group by"
L["SHOW_IN"] = "Show in"
L["NEW_CATEGORY"] = "New Category"
L["NEW_SECTION"] = "New Section"
L["ITEMS"] = "Items"
L["ADD_IDS"] = "Add IDs"
L["ADD_ITEM_IDS_MESSAGE"] = "Add a list of items by item ID"
L["RIGHT_CLICK_TO_REMOVE"] = "<Right click to remove>"
L["ITEM_INFORMATION_MISSING"] = "Item information missing"
L["INVALID_CATEGORY_IMPORT_FORMAT"] = "Invalid category import format"
L["INVALID_IMPORT"] = "Invalid import"
L["IMPORT"] = "Import"
L["EXPORT"] = "Export"
L["INSERT_OR_CREATE"] = "Insert or create"
L["CREATE_NEW_CATEGORY"] = "Create new category..."
L["CREATE_NEW_SECTION"] = "Create new section..."
L["CREATE_NEW_DIVIDER"] = "Create new divider..."
L["MOVE"] = "Move"
L["GROUP_EMPTY_SLOTS"] = "Group empty slots"
L["CHANGE_COLOR"] = "Change Color"
L["RIGHT_CLICK_TO_RESET"] = "<Right-click to reset>"
L["ENABLE_CATEGORY_MODE_WARNING"] = "You need to enable category view if you want to use categories"
L["PASTE_YOUR_IMPORT_STRING_HERE"] = "Paste your import string here"
L["CTRL_C_TO_COPY"] = "Ctrl+C to copy"

-- 1.14.2 port: category views
L["CATEGORY_SPELL_REAGENT"] = "Spell Reagent"
L["CATEGORY_HEARTHSTONE"] = "Hearthstone"
L["CATEGORY_EQUIPMENT_SETS_AUTO"] = "Equipment Sets (Auto)"
L["CATEGORY_EQUIPMENT_SET"] = "Equipment Set"
L["CATEGORY_BAG"] = "Bag"
L["CATEGORY_OTHER"] = "Other"
L["CATEGORY_JUNK"] = "Junk"
L["CATEGORY_INVENTORY_SLOTS_AUTO"] = "Inventory Slots (Auto)"
L["EMPTY"] = "Empty"
L["SECTION_EQUIPMENT"] = "Equipment"
L["SECTION_CRAFTING"] = "Crafting"
L["ADD_TO_CATEGORY"] = "Add to category"
L["REMOVE_FROM_CATEGORY"] = "Remove from category"
L["RIGHT_CLICK_TO_TRANSFER"] = "<Right-click to transfer>"
L["RIGHT_CLICK_TO_VENDOR_12"] = "<Right-click to vendor (limit of 12 items)>"
L["GROUPING_ERA_0_1"] = "Potion"
L["GROUPING_ERA_0_2"] = "Elixir"
L["GROUPING_ERA_0_3"] = "Flask"
L["GROUPING_ERA_0_4"] = "Scroll"
L["GROUPING_ERA_0_5"] = "Food & Drink"
L["GROUPING_ERA_0_6"] = "Item Enhancement"
L["GROUPING_ERA_0_7"] = "Bandages"
L["GROUPING_ERA_7_1"] = "Parts"
L["GROUPING_ERA_7_2"] = "Explosives"
L["GROUPING_ERA_7_3"] = "Devices"
L["GROUPING_ERA_7_5"] = "Cloth"
L["GROUPING_ERA_7_6"] = "Leather"
L["GROUPING_ERA_7_7"] = "Metal & Stone"
L["GROUPING_ERA_7_8"] = "Meat"
L["GROUPING_ERA_7_9"] = "Herb"
L["GROUPING_ERA_7_10"] = "Elemental"
L["GROUPING_ERA_7_12"] = "Enchanting"
--[[Translation missing --]]
L["ACCOUNT_GOLD_X"] = "Account gold: %s"
--[[Translation missing --]]
L["ADD_A_CORNER_ITEM"] = "Add a corner item"
--[[Translation missing --]]
L["ALL_CHARACTERS"] = "All Characters"
--[[Translation missing --]]
L["AUCTION_HOUSE"] = "Auction House"
--[[Translation missing --]]
L["AUTO_OPEN_CLOSE"] = "Auto Open/Close"
--[[Translation missing --]]
L["AUTO_SORT_ON_OPENING_BAGS"] = "Automatically sort on opening bags"
--[[Translation missing --]]
L["BAG_SLOTS"] = "Bag Slots"
--[[Translation missing --]]
L["BAGANATOR"] = "Baganator"
--[[Translation missing --]]
L["BANK"] = "Bank"
--[[Translation missing --]]
L["BANK_DATA_MISSING_HINT"] = "Bank data missing. Visit a banker with %s to populate this view."
--[[Translation missing --]]
L["BATTLE_PET_BREEDID"] = "Battle Pet BreedID"
--[[Translation missing --]]
L["BATTLE_PET_LEVEL"] = "Battle Pet Level"
--[[Translation missing --]]
L["BINDING_TYPE"] = "Binding Type"
--[[Translation missing --]]
L["BLIZZARD"] = "Blizzard"
--[[Translation missing --]]
L["BOA"] = "BoA"
--[[Translation missing --]]
L["BOE"] = "BoE"
--[[Translation missing --]]
L["BOU"] = "BoU"
--[[Translation missing --]]
L["BUTTONS"] = "Buttons"
--[[Translation missing --]]
L["BUY_REAGENT_BANK"] = "Buy Reagent Bank"
--[[Translation missing --]]
L["CAN_I_MOG_IT"] = "Can I Mog It"
--[[Translation missing --]]
L["CANNOT_ADD_ANY_MORE_ITEMS_TO_THIS_TRADE"] = "Cannot add any more items to this trade"
--[[Translation missing --]]
L["CANNOT_EDIT_GUILD_BANK_TAB_ERROR"] = "You do not have permissions to edit this tab"
--[[Translation missing --]]
L["CANNOT_SEARCH_BY_ITEM_LINK"] = "Cannot search by item link"
--[[Translation missing --]]
L["CANNOT_WITHDRAW_ANY_MORE_ITEMS_FROM_THE_GUILD_BANK"] = "Cannot withdrawl any more items from the guild bank"
--[[Translation missing --]]
L["CHARACTER_PANEL"] = "Character Panel"
--[[Translation missing --]]
L["COMBINE_STACKS_ONLY"] = "Combine Stacks Only"
--[[Translation missing --]]
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BAG"] = "Do you want to transfer ALL items in your bags?"
--[[Translation missing --]]
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_BANK"] = "Do you want to transfer ALL items from the bank?"
--[[Translation missing --]]
L["CONFIRM_TRANSFER_ALL_ITEMS_FROM_GUILD_BANK"] = "Do you want to transfer ALL items from the guild bank?"
--[[Translation missing --]]
L["COOKING"] = "Cooking"
--[[Translation missing --]]
L["CRAFTING_WINDOW"] = "Crafting Window"
--[[Translation missing --]]
L["CUSTOMISE_BAGANATOR"] = "Customise Baganator"
--[[Translation missing --]]
L["CUSTOMISE_EMPTY_SLOTS"] = "Hide empty slots background"
--[[Translation missing --]]
L["CUSTOMISE_SHOW_TABS"] = "Show tabs of recent characters"
--[[Translation missing --]]
L["DELETE_CHARACTER"] = "Delete Character"
--[[Translation missing --]]
L["DEPOSIT_REAGENTS"] = "Deposit Reagents"
--[[Translation missing --]]
L["ENABLE_BACKPACK_VIEW"] = "Use Baganator backpack view (reload required)"
--[[Translation missing --]]
L["ENABLE_BANK_VIEW"] = "Use Baganator bank view (reload required)"
--[[Translation missing --]]
L["ENABLE_GUILD_VIEW"] = "Use Baganator guild bank view (reload required)"
--[[Translation missing --]]
L["ENCHANTING"] = "Enchanting"
--[[Translation missing --]]
L["ENGINEERING"] = "Engineering"
--[[Translation missing --]]
L["ENGRAVED_RUNE"] = "Engraved Rune"
--[[Translation missing --]]
L["EQUIPMENT_SET"] = "Equipment Set"
--[[Translation missing --]]
L["EXPANSION"] = "Expansion"
--[[Translation missing --]]
L["FISHING"] = "Fishing"
--[[Translation missing --]]
L["FORGE_OF_BONDS"] = "Forge of Bonds"
--[[Translation missing --]]
L["GEMS"] = "Gems"
--[[Translation missing --]]
L["GUILD_BANK"] = "Guild Bank"
--[[Translation missing --]]
L["GUILD_BANK_DATA_MISSING_HINT"] = "This guild bank hasn't been visited yet."
--[[Translation missing --]]
L["GUILD_BANK_NO_TABS"] = "There are no tabs in this guild bank."
--[[Translation missing --]]
L["GUILD_BANK_SORT_METHOD"] = "Guild Bank Sort Method"
--[[Translation missing --]]
L["GUILD_MONEY_LOGS_TOOLTIP_TEXT"] = "See withdrawals and deposits of money for the guild bank"
--[[Translation missing --]]
L["GUILD_MONEY_X"] = "Gold - Total: %s"
--[[Translation missing --]]
L["GUILD_MONEY_X_X"] = "Gold - Withdraw: %s | Total: %s"
--[[Translation missing --]]
L["GUILD_NO_TABS_PURCHASED"] = "No guild bank tabs purchased"
--[[Translation missing --]]
L["GUILD_TAB_INFO_TOOLTIP_TEXT"] = "See any stored information about this tab"
--[[Translation missing --]]
L["GUILD_TAB_LOGS_TOOLTIP_TEXT"] = "See withdrawals and deposits of items for this tab"
--[[Translation missing --]]
L["GUILD_WITHDRAW_DEPOSIT_X_X"] = "Items - Withdraw: %s | Deposit: %s"
--[[Translation missing --]]
L["HERBALISM"] = "Herbalism"
--[[Translation missing --]]
L["HIDE_BOE_STATUS_ON_COMMON"] = "Hide any BoE status on junk/common items"
--[[Translation missing --]]
L["HIDE_IN_TOOLTIPS"] = "Hide in tooltips"
--[[Translation missing --]]
L["HOLD_SHIFT_TO_SHOW_ACCOUNT_TOTAL"] = "<Hold shift to show account total>"
--[[Translation missing --]]
L["ICON_CORNER_PRIORITIES"] = "Icon Corner Priorities"
--[[Translation missing --]]
L["ICON_CORNER_PRIORITIES_EXPLANATION"] = "Choose what information should be shown in each corner of the icon on an item's button and prioritise the most wanted information."
--[[Translation missing --]]
L["ICON_GREY_JUNK_ITEMS"] = "Mark junk items by greying out the icon"
--[[Translation missing --]]
L["ICONS"] = "Icons"
--[[Translation missing --]]
L["INSCRIPTION"] = "Inscription"
--[[Translation missing --]]
L["ITEM_LEVEL"] = "Item Level"
--[[Translation missing --]]
L["ITEM_QUALITY"] = "Item Quality"
--[[Translation missing --]]
L["ITEM_QUALITY_BASIC"] = "Item Quality (basic)"
--[[Translation missing --]]
L["ITEM_QUALITY_ENHANCED"] = "Item Quality (enhanced)"
--[[Translation missing --]]
L["ITEM_TYPE"] = "Item Type"
--[[Translation missing --]]
L["ITEM_TYPE_BASIC"] = "Item Type (basic)"
--[[Translation missing --]]
L["ITEM_TYPE_ENHANCED"] = "Item Type (enhanced)"
--[[Translation missing --]]
L["ITEMS_FLASH_ON_ALT_CLICK"] = "Flash all the same items on [Alt]+Click"
--[[Translation missing --]]
L["JEWELCRAFTING"] = "Jewelcrafting"
--[[Translation missing --]]
L["JUNK"] = "Junk"
--[[Translation missing --]]
L["JUNK_DETECTION"] = "Junk Detection"
--[[Translation missing --]]
L["KEYS"] = "Keys"
--[[Translation missing --]]
L["LEATHERWORKING"] = "Leatherworking"
--[[Translation missing --]]
L["LOCK_INVENTORY_FRAMES"] = "Lock inventory view frames"
--[[Translation missing --]]
L["MAIL"] = "Mail"
--[[Translation missing --]]
L["MINING"] = "Mining"
--[[Translation missing --]]
L["MONEY_LOGS"] = "Money Logs"
--[[Translation missing --]]
L["NO_TRANSACTIONS_AVAILABLE"] = "No Transactions Available"
--[[Translation missing --]]
L["OPEN_OPTIONS"] = "Open Options"
--[[Translation missing --]]
L["PAWN"] = "Pawn"
--[[Translation missing --]]
L["PEDDLER"] = "Peddler"
--[[Translation missing --]]
L["PLACE_BAG_ROW_WITH_MISSING_SLOTS_AT_THE_TOP"] = "Place bag row with missing slots at the top"
--[[Translation missing --]]
L["POOR_QUALITY"] = "Poor quality"
--[[Translation missing --]]
L["QUANTITY"] = "Quantity"
--[[Translation missing --]]
L["REAGENTS"] = "Reagents"
--[[Translation missing --]]
L["REALM_WIDE_GOLD_X"] = "Realm-wide gold: %s"
--[[Translation missing --]]
L["REALM_X_X_X"] = "%s (x%s)"
--[[Translation missing --]]
L["REDUCE_SPACING_BETWEEN_UI_COMPONENTS"] = "Reduce spacing between UI components"
--[[Translation missing --]]
L["REMOVE_INVENTORY_BORDERS"] = "Remove borders from inventory view frames"
--[[Translation missing --]]
L["RESET_POSITIONS"] = "Reset Positions"
--[[Translation missing --]]
L["REVERSE_GROUPS_SORT_ORDER"] = "Reverse groups sort order"
--[[Translation missing --]]
L["SCRAP"] = "Scrap"
--[[Translation missing --]]
L["SCRAPPING_MACHINE"] = "Scrapping Machine"
--[[Translation missing --]]
L["SEARCH_EVERYWHERE"] = "Search Everywhere"
--[[Translation missing --]]
L["SEARCH_EVERYWHERE_TOOLTIP_TEXT_2"] = "Will print the search results to your chat."
--[[Translation missing --]]
L["SEARCH_TRY_X"] = "Search, try %s"
--[[Translation missing --]]
L["SELLJUNK"] = "SellJunk"
--[[Translation missing --]]
L["SHOW_BOA_STATUS"] = "Show equipment BoA status (slow)"
--[[Translation missing --]]
L["SHOW_BOE_STATUS"] = "Show equipment BoE status"
--[[Translation missing --]]
L["SHOW_BUTTONS_ON_ALT"] = "Only show toggle buttons when Alt is held down"
--[[Translation missing --]]
L["SHOW_CAN_I_MOG_IT_ICON"] = "Show Can I Mog It icon when addon enabled"
--[[Translation missing --]]
L["SHOW_CHARACTER_RACE_ICONS"] = "Show character race icons"
--[[Translation missing --]]
L["SHOW_GUILD_BANK_BUTTON_RELOAD_REQUIRED"] = "Show Guild Bank button (reload required)"
--[[Translation missing --]]
L["SHOW_IN_TOOLTIPS"] = "Show in tooltips"
--[[Translation missing --]]
L["SHOW_ITEM_LEVEL"] = "Show equipment item levels"
--[[Translation missing --]]
L["SHOW_PAWN_UPGRADE_ARROW"] = "Show Pawn upgrade arrow when addon enabled"
--[[Translation missing --]]
L["SHOW_SORT_BUTTON"] = "Show Sort Button"
--[[Translation missing --]]
L["SHOW_TRANSFER_BUTTON"] = "Show Transfer button"
--[[Translation missing --]]
L["SOCKET_INTERFACE"] = "Socket Interface"
--[[Translation missing --]]
L["SORT"] = "Sort"
--[[Translation missing --]]
L["SORT_IGNORE_SLOTS_AT_END_NOT_START"] = "Ignore slots at the end, not start, for sorting"
--[[Translation missing --]]
L["SORT_METHOD"] = "Sort Method"
--[[Translation missing --]]
L["SORT_START_AT_BOTTOM"] = "Start the sorted items at the bottom of bag"
--[[Translation missing --]]
L["SORTBAGS"] = "SortBags"
--[[Translation missing --]]
L["SORTING"] = "Sorting"
--[[Translation missing --]]
L["SOUL"] = "Soul"
--[[Translation missing --]]
L["SYNDICATOR_ENABLE_MESSAGE"] = "|cffd1b219Syndicator|r is required to use Baganator."
--[[Translation missing --]]
L["SYNDICATOR_INSTALL_MESSAGE"] = "Use your addon website/client to install |cffd1b219Syndicator|r in order to use Baganator."
--[[Translation missing --]]
L["TAB_INFO"] = "Tab Information"
--[[Translation missing --]]
L["TAB_LOGS"] = "Tab Logs"
--[[Translation missing --]]
L["THAT_ITEM_IS_EQUIPPED"] = "That item is equipped"
--[[Translation missing --]]
L["THAT_ITEM_IS_IN_A_MAILBOX"] = "That item is in a mailbox"
--[[Translation missing --]]
L["THAT_ITEM_IS_IN_VOID_STORAGE"] = "That item is in void storage"
--[[Translation missing --]]
L["THAT_ITEM_IS_LISTED_ON_THE_AUCTION_HOUSE"] = "That item is listed on the auction house"
--[[Translation missing --]]
L["THE_MERCHANT_DOESNT_WANT_ANY_OF_THOSE_ITEMS"] = "The merchant doesn't want any of those items"
--[[Translation missing --]]
L["TL"] = "TL"
--[[Translation missing --]]
L["TO_OPEN_OPTIONS_X"] = "Access options with /bgr"
--[[Translation missing --]]
L["TOOLTIPS"] = "Tooltips"
--[[Translation missing --]]
L["TRADE"] = "Trade"
--[[Translation missing --]]
L["TRADEABLE_LOOT"] = "Tradeable Loot"
--[[Translation missing --]]
L["TRANSFER"] = "Transfer"
--[[Translation missing --]]
L["TRANSFER_BANK_VIEW_TOOLTIP_TEXT"] = "Move searched for items out from the bank into the bags."
--[[Translation missing --]]
L["TRANSFER_GUILD_VIEW_TOOLTIP_TEXT"] = [=[Move searched for items out from the guild bank into the bags.

Transfers are slow due to the underlying guild bank being slow.]=]
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_BANK_TOOLTIP_TEXT"] = "Move searched for items out from the bags into the bank."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_GUILD_TOOLTIP_TEXT"] = [=[Move searched for items out from the bags into the guild bank.

Transfers are slow due to the underlying guild bank being slow.]=]
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_MAIL_TOOLTIP_TEXT"] = "Attach the searched for items to a mail for sending."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_MERCHANT_TOOLTIP_TEXT"] = "Sell searched for items to the merchant (max 12)."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_SCRAPPER_TOOLTIP_TEXT"] = "Place scrappable items into the scrapping machine."
--[[Translation missing --]]
L["TRANSFER_MAIN_VIEW_TRADE_TOOLTIP_TEXT"] = "Add searched for items to the trade window (up to 6 items)."
--[[Translation missing --]]
L["TRANSFERS"] = "Transfers"
--[[Translation missing --]]
L["UNLIMITED"] = "Unlimited"
--[[Translation missing --]]
L["USE_ITEM_QUALITY_COLORS_FOR_ICON_TEXT"] = "Color text on icons in item quality colors"
--[[Translation missing --]]
L["USING_X"] = "Using %s"
--[[Translation missing --]]
L["VENDOR"] = "Vendor"
--[[Translation missing --]]
L["VERSION_COLON_X"] = "Version: %s"
--[[Translation missing --]]
L["VOID_STORAGE"] = "Void Storage"
--[[Translation missing --]]
L["WINDOWS"] = "Windows"
--[[Translation missing --]]
L["X_BAG_COLUMNS"] = "%s Bag Columns"
--[[Translation missing --]]
L["X_BAG_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "%s regular bag slots to ignore when sorting (character specific)"
--[[Translation missing --]]
L["X_BANK_COLUMNS"] = "%s Bank Columns"
--[[Translation missing --]]
L["X_BANK_SLOTS_TO_IGNORE_WHEN_SORTING_CHARACTER_SPECIFIC"] = "%s regular bank slots to ignore when sorting (character specific)"
--[[Translation missing --]]
L["X_GUILD_COLUMNS"] = "%s Guild Bank Columns"
--[[Translation missing --]]
L["X_ICON_SIZE"] = "%spx Icon Size"
--[[Translation missing --]]
L["X_ICON_TEXT_FONT_SIZE"] = "%spt Icon Font Size"
--[[Translation missing --]]
L["X_INFORMATION"] = "%s Information"
--[[Translation missing --]]
L["X_LOGS"] = "%s Logs"
--[[Translation missing --]]
L["X_TRANSPARENCY"] = "%s%% Transparency"
--[[Translation missing --]]
L["XS_BAGS"] = "%s's Bags"
--[[Translation missing --]]
L["XS_BANK"] = "%s's Bank"
--[[Translation missing --]]
L["XS_BANK_AND_BAGS"] = "%s's Bank and Bags"
--[[Translation missing --]]
L["XS_GUILD_BANK"] = "%s's Guild Bank"


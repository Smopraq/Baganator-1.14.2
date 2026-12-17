-- Baganator 1.14.2 port: compatibility layer for the 1.14.2 Classic Era client
-- (build 42597, TOC 11402, connecting through JimsProxy to a 1.12.1 server).
-- Loaded first.
--
-- Nothing here is written into the client's global tables. Other addons decide
-- which API to use by checking globals such as C_Container (ItemRack does
-- "if C_Container then GetItemCooldown = C_Container.GetItemCooldown"), so a
-- global C_Container without every function breaks them. Instead every filled-in
-- API lives in BaganatorCompat.API, and each Baganator Lua file starts with a
-- line that makes the names it uses local copies of these entries.

BaganatorCompat = {}
local API = {}
BaganatorCompat.API = API

local function Fill(namespace, name, func)
  if namespace[name] == nil then
    namespace[name] = func
  end
end

-- A private table that reads through to the client's table of the same name
-- (when the client has one) and adds the missing entries on top.
local function Extend(clientTable)
  return setmetatable({}, {__index = clientTable})
end

-- Enum.BagIndex (added to Classic Era in 1.14.4). Values follow the 1.14.2
-- client constants (interface_vanilla/framexml/constants.lua): BACKPACK_CONTAINER 0,
-- BANK_CONTAINER -1, KEYRING_CONTAINER -2, NUM_BAG_SLOTS 4, NUM_BANKBAGSLOTS 6.
-- Bankbag (-4) is the pseudo container for the bank bag slots, handled in the
-- C_Container.GetContainerItemInfo fill below.
local Enum = Extend(_G.Enum)
API.Enum = Enum
if Enum.BagIndex == nil then
  Enum.BagIndex = {
    Backpack = BACKPACK_CONTAINER or 0,
    Bag_1 = 1,
    Bag_2 = 2,
    Bag_3 = 3,
    Bag_4 = 4,
    Bank = BANK_CONTAINER or -1,
    Keyring = KEYRING_CONTAINER or -2,
    Bankbag = -4,
    BankBag_1 = 5,
    BankBag_2 = 6,
    BankBag_3 = 7,
    BankBag_4 = 8,
    BankBag_5 = 9,
    BankBag_6 = 10,
    BankBag_7 = 11,
  }
end

-- C_Container: the 1.14.2 client only documents its events, so map each function
-- onto the global API it has and return the table shape newer clients return.
local C_Container = Extend(_G.C_Container)
API.C_Container = C_Container

local function BankBagSlotInfo(slot)
  local invSlot = BankButtonIDToInvSlotID(slot, 1)
  local texture = GetInventoryItemTexture("player", invSlot)
  if texture == nil then
    return nil
  end
  return {
    iconFileID = texture,
    stackCount = 1,
    isLocked = IsInventoryItemLocked(invSlot),
    quality = GetInventoryItemQuality("player", invSlot),
    isReadable = false,
    hasLoot = false,
    hyperlink = GetInventoryItemLink("player", invSlot),
    isFiltered = false,
    hasNoValue = false,
    itemID = GetInventoryItemID("player", invSlot),
    isBound = true,
  }
end

Fill(C_Container, "GetContainerItemInfo", function(bagID, slotID)
  if bagID == Enum.BagIndex.Bankbag then
    return BankBagSlotInfo(slotID)
  end
  local texture, count, locked, quality, readable, lootable, link, filtered, noValue, itemID = GetContainerItemInfo(bagID, slotID)
  if texture == nil then
    return nil
  end
  if (quality == nil or quality < 0) and link ~= nil then
    quality = select(3, GetItemInfo(link))
  end
  local isBound = false
  local location = ItemLocation:CreateFromBagAndSlot(bagID, slotID)
  if C_Item.DoesItemExist(location) then
    isBound = C_Item.IsBound(location)
  end
  return {
    iconFileID = texture,
    stackCount = count,
    isLocked = locked,
    quality = quality,
    isReadable = readable,
    hasLoot = lootable,
    hyperlink = link,
    isFiltered = filtered,
    hasNoValue = noValue,
    itemID = itemID,
    isBound = isBound,
  }
end)

-- The 1.14.2 client has no GetContainerItemQuestInfo: its own bag and bank code
-- has the call commented out and always hides the quest texture
-- (interface\FrameXML\ContainerFrame.lua:550-552, interface_vanilla\FrameXML\BankFrame.lua:88-99).
-- Report "not a quest item" so the callers take that same path.
Fill(C_Container, "GetContainerItemQuestInfo", function(bagID, slotID)
  if GetContainerItemQuestInfo == nil then
    return {
      isQuestItem = false,
      questID = nil,
      isActive = false,
    }
  end
  local isQuestItem, questID, isActive = GetContainerItemQuestInfo(bagID, slotID)
  return {
    isQuestItem = isQuestItem,
    questID = questID,
    isActive = isActive,
  }
end)

Fill(C_Container, "GetContainerNumSlots", GetContainerNumSlots)
Fill(C_Container, "GetContainerNumFreeSlots", GetContainerNumFreeSlots)
Fill(C_Container, "GetContainerItemLink", GetContainerItemLink)
Fill(C_Container, "GetContainerItemID", GetContainerItemID)
Fill(C_Container, "GetContainerItemCooldown", GetContainerItemCooldown)
-- Not found in the 1.14.2 client's UI files. Without it durability is unknown
Fill(C_Container, "GetContainerItemDurability", _G.GetContainerItemDurability or function() end)
Fill(C_Container, "ContainerIDToInventoryID", ContainerIDToInventoryID)
Fill(C_Container, "PickupContainerItem", PickupContainerItem)
Fill(C_Container, "UseContainerItem", UseContainerItem)
Fill(C_Container, "SplitContainerItem", SplitContainerItem)

-- C_AddOns: the 1.14.2 client only documents its events; use the globals.
local C_AddOns = Extend(_G.C_AddOns)
API.C_AddOns = C_AddOns
Fill(C_AddOns, "GetAddOnMetadata", GetAddOnMetadata)
Fill(C_AddOns, "IsAddOnLoaded", IsAddOnLoaded)
Fill(C_AddOns, "EnableAddOn", EnableAddOn)
Fill(C_AddOns, "GetNumAddOns", GetNumAddOns)
Fill(C_AddOns, "GetAddOnInfo", GetAddOnInfo)

-- C_Item calls the 1.14.2 client lacks (itemdocumentation.lua lists the rest).
local C_Item = Extend(_G.C_Item)
API.C_Item = C_Item
Fill(C_Item, "GetItemMaxStackSizeByID", function(itemID)
  return (select(8, GetItemInfo(itemID)))
end)
Fill(C_Item, "CanScrapItem", function()
  return false
end)

-- Player interaction manager (added to Classic Era in 1.14.4). The 1.14.2
-- client has the older per-window events instead, so track those and pass them
-- on to Baganator frames as PLAYER_INTERACTION_MANAGER_FRAME_SHOW / _HIDE.
if Enum.PlayerInteractionType == nil then
  Enum.PlayerInteractionType = {
    TradePartner = 1,
    Merchant = 5,
    Banker = 8,
    MailInfo = 17,
    Auctioneer = 21,
    GuildBanker = 10,
    VoidStorageBanker = 26,
    ScrappingMachine = 40,
    Soulbind = 52,
  }
end

if _G.C_PlayerInteractionManager == nil then
  local IT = Enum.PlayerInteractionType
  local eventToInteraction = {
    BANKFRAME_OPENED = {IT.Banker, true},
    BANKFRAME_CLOSED = {IT.Banker, false},
    MAIL_SHOW = {IT.MailInfo, true},
    MAIL_CLOSED = {IT.MailInfo, false},
    MERCHANT_SHOW = {IT.Merchant, true},
    MERCHANT_CLOSED = {IT.Merchant, false},
    AUCTION_HOUSE_SHOW = {IT.Auctioneer, true},
    AUCTION_HOUSE_CLOSED = {IT.Auctioneer, false},
    TRADE_SHOW = {IT.TradePartner, true},
    TRADE_CLOSED = {IT.TradePartner, false},
  }
  local isOpen = {}
  local listeners = {}

  local driver = CreateFrame("Frame")
  for eventName in pairs(eventToInteraction) do
    driver:RegisterEvent(eventName)
  end
  driver:SetScript("OnEvent", function(_, eventName)
    local interactionType, opened = eventToInteraction[eventName][1], eventToInteraction[eventName][2]
    -- Some close events fire more than once; only pass on real changes
    if (isOpen[interactionType] == true) == opened then
      return
    end
    isOpen[interactionType] = opened
    local translated = opened and "PLAYER_INTERACTION_MANAGER_FRAME_SHOW" or "PLAYER_INTERACTION_MANAGER_FRAME_HIDE"
    for _, frame in ipairs(listeners) do
      local handler = frame:GetScript("OnEvent")
      if handler then
        xpcall(handler, CallErrorHandler, frame, translated, interactionType)
      end
    end
  end)

  API.C_PlayerInteractionManager = {
    IsInteractingWithNpcOfType = function(interactionType)
      return isOpen[interactionType] == true
    end,
  }

  -- Use in place of RegisterEvent("PLAYER_INTERACTION_MANAGER_FRAME_SHOW"/"_HIDE")
  function BaganatorCompat.RegisterInteractionEvents(frame)
    table.insert(listeners, frame)
  end
else
  API.C_PlayerInteractionManager = _G.C_PlayerInteractionManager
  function BaganatorCompat.RegisterInteractionEvents(frame)
    frame:RegisterEvent("PLAYER_INTERACTION_MANAGER_FRAME_SHOW")
    frame:RegisterEvent("PLAYER_INTERACTION_MANAGER_FRAME_HIDE")
  end
end

-- Opens an Interface Options panel. The old panel often lands on the wrong page
-- the first time it opens, so it is asked twice.
function BaganatorCompat.OpenOptionsPanel(panel)
  if panel then
    InterfaceOptionsFrame_OpenToCategory(panel)
    InterfaceOptionsFrame_OpenToCategory(panel)
  end
end

-- Font colors. The 1.14.2 client defines the others the addon uses in
-- interface\SharedXML\Constants.lua; LINK_FONT_COLOR is not defined there.
API.LINK_FONT_COLOR = _G.LINK_FONT_COLOR or CreateColor(0.4, 0.733, 1)

-- Global functions the addon calls that are not defined anywhere in the 1.14.2
-- client's UI files. The client's own function is used when it has one.

-- Newer clients' table helper (Syndicator.API.GetAllCharacters)
API.GetKeysArray = _G.GetKeysArray or function(tbl)
  local keys = {}
  for key in pairs(tbl) do
    table.insert(keys, key)
  end
  return keys
end

-- Character name and normalized realm (Utilities.GetCharacterFullName)
API.UnitFullName = _G.UnitFullName or function(unit)
  local name, realm = UnitName(unit)
  if realm == nil or realm == "" then
    realm = GetNormalizedRealmName()
  end
  return name, realm
end

API.GetInventoryItemQuality = _G.GetInventoryItemQuality or function(unit, slot)
  local link = GetInventoryItemLink(unit, slot)
  return link and (select(3, GetItemInfo(link))) or nil
end

-- Shift-click preview; the 1.14.2 client uses DressUpItemLink (blizzard_auctionui.lua)
API.DressUpLink = _G.DressUpLink or DressUpItemLink

-- Outgoing mail tracking; GetSendMailItem returns the itemID on this client (mailframe.lua:880)
API.GetSendMailItemLink = _G.GetSendMailItemLink or function(index)
  local _, itemID = GetSendMailItem(index)
  if type(itemID) == "number" then
    return (select(2, GetItemInfo(itemID)))
  end
end

API.CreateSimpleTextureMarkup = _G.CreateSimpleTextureMarkup or function(file, width, height)
  return ("|T%s:%d:%d|t"):format(file, height or 0, width or 0)
end

-- Stat search; without it stat keywords match nothing instead of erroring
API.GetItemStats = _G.GetItemStats or function()
  return {}
end

-- Bag family of an item (special bag sorting and search). Vanilla families:
-- arrows 1, bullets 2, soul shards 4, herbs 32, enchanting 64.
if _G.GetItemFamily then
  API.GetItemFamily = _G.GetItemFamily
else
  local SOUL_SHARD = 6265
  API.GetItemFamily = function(item)
    local itemID, _, _, _, _, classID, subClassID = GetItemInfoInstant(item)
    if itemID == nil then
      return 0
    elseif itemID == SOUL_SHARD then
      return 4
    elseif classID == Enum.ItemClass.Projectile then
      if subClassID == 2 then
        return 1
      elseif subClassID == 3 then
        return 2
      end
    end
    return 0
  end
end

-- Item enums the addon reads that the 1.14.2 UI files never use. Values are
-- the ones newer clients use; only filled in when missing.
if Enum.ItemQuality == nil then
  Enum.ItemQuality = {Poor = 0, Common = 1, Standard = 1, Uncommon = 2, Good = 2, Rare = 3, Superior = 3, Epic = 4, Legendary = 5, Artifact = 6, Heirloom = 7}
end
-- Syndicator.Utilities.GetItemKeyByItemID compares reagents against Keystone
if Enum.ItemReagentSubclass == nil then
  Enum.ItemReagentSubclass = {Reagent = 0, Keystone = 1}
end
-- Search keyword setup loops over every item class up to NumValues
if Enum.ItemClassMeta == nil then
  Enum.ItemClassMeta = {NumValues = 20}
end

-- PortraitFrameTemplateMixin in the 1.14.2 client has no SetTitle
-- (interface\SharedXML\SharedUIPanelTemplates.lua, PortraitFrameTemplateMixin).
-- Baganator's windows inherit ButtonFrameTemplate, whose title FontString is
-- TitleText (SharedUIPanelTemplates.xml), so each window's OnLoad adds this.
function BaganatorCompat.AddSetTitle(frame)
  if frame.SetTitle == nil then
    frame.SetTitle = function(self, title)
      self.TitleText:SetText(title)
    end
  end
end

-- FontStrings take no mouse input or scripts in 1.14.2 (no enableMouse in
-- FontStringType, interface\FrameXML\UI.xsd). The money and currency labels in
-- the backpack window need tooltips, so they are Frames with a Text FontString
-- (UnifiedViews\BackpackView.xml); this keeps the frame as wide as its text.
BaganatorEra1142TextFrameMixin = {}

function BaganatorEra1142TextFrameMixin:SetText(text)
  self.Text:SetText(text)
  self:SetWidth(math.max(1, self.Text:GetStringWidth()))
end

function BaganatorEra1142TextFrameMixin:GetText()
  return self.Text:GetText()
end

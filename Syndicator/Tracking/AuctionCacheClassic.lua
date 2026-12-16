local C_Item = BaganatorCompat.API.C_Item -- 1.14.2 port: see Compatibility\Era1142.lua
if not Syndicator.Constants.IsClassic then
  return
end

SyndicatorAuctionCacheMixin = {}

local AUCTIONS_UPDATED_EVENTS = {
  "AUCTION_OWNED_LIST_UPDATE",
  -- 1.14.2 port: AUCTION_HOUSE_SHOW in place of PLAYER_INTERACTION_MANAGER_FRAME_SHOW
  "AUCTION_HOUSE_SHOW",
}

function SyndicatorAuctionCacheMixin:OnLoad()
  FrameUtil.RegisterFrameForEvents(self, AUCTIONS_UPDATED_EVENTS)
  self.currentCharacter = Syndicator.Utilities.GetCharacterFullName()
end

function SyndicatorAuctionCacheMixin:AddAuction(auctionInfo, itemLink)
  table.insert(
    SYNDICATOR_DATA.Characters[self.currentCharacter].auctions,
    {
        itemID = auctionInfo[17],
        itemCount = auctionInfo[3],
        iconTexture = auctionInfo[2],
        itemLink = itemLink,
        quality = auctionInfo[4],
        isBound = false,
    }
  )
  Syndicator.CallbackRegistry:TriggerEvent("AuctionsCacheUpdate", self.currentCharacter)
end

function SyndicatorAuctionCacheMixin:OnEvent(eventName, ...)
  if eventName == "AUCTION_HOUSE_SHOW" then
    GetOwnerAuctionItems()
  elseif eventName == "AUCTION_OWNED_LIST_UPDATE" then
    SYNDICATOR_DATA.Characters[self.currentCharacter].auctions = {}

    for index = 1, GetNumAuctionItems("owner") do
      local auctionInfo = { GetAuctionItemInfo("owner", index) }
      local itemID = auctionInfo[17]
      if C_Item.IsItemDataCachedByID(itemID) then
        self:AddAuction(auctionInfo, GetAuctionItemLink("owner", index))
      else
        local item = Item:CreateFromItemID(itemID)
        item:ContinueOnItemLoad(function()
          auctionInfo = { GetAuctionItemInfo("owner", index) }
          self:AddAuction(auctionInfo, GetAuctionItemLink("owner", index))
        end)
      end
    end
  end
end

local Enum = BaganatorCompat.API.Enum -- 1.14.2 port: see Compatibility\Era1142.lua
local _, addonTable = ...

-- Windows that are open, for fading items that can't be used in them
addonTable.ItemContext = {}

local contexts = {
  [Enum.PlayerInteractionType.Auctioneer] = "Auctioneer",
  [Enum.PlayerInteractionType.Merchant] = "Merchant",
}

local frame = CreateFrame("Frame")
frame:SetScript("OnEvent", function(_, eventName, interactionType)
  local key = contexts[interactionType]
  if not key then
    return
  end

  addonTable.ItemContext[key] = eventName == "PLAYER_INTERACTION_MANAGER_FRAME_SHOW"
  Baganator.CallbackRegistry:TriggerEvent("ItemContextChanged")
end)
BaganatorCompat.RegisterInteractionEvents(frame)

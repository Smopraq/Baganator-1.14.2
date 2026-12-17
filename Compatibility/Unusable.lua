-- Update which items are marked red after gaining a level
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LEVEL_UP")

frame:SetScript("OnEvent", function()
  if Baganator.Config.Get(Baganator.Config.Options.ICON_MARK_UNUSABLE) then
    Baganator.API.RequestItemButtonsRefresh()
  end
end)

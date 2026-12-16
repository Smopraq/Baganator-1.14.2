function Baganator.CustomiseDialog.Initialize()
  -- 1.14.2 port, round 7: all Baganator and Syndicator options live in the
  -- Interface Options panel AddOns -> Baganator (L, 2026-12-16). The options
  -- are built inside it the first time it is shown, as upstream built its
  -- window on first open (so junk and sort plugins of other addons are listed).
  local optionsFrame = CreateFrame("Frame")
  optionsFrame:Hide()

  local customiseDialog
  optionsFrame:SetScript("OnShow", function()
    if not customiseDialog then
      customiseDialog = CreateFrame("Frame", nil, optionsFrame, "BaganatorCustomiseDialogTemplate")
      customiseDialog:SetAllPoints(optionsFrame)
      customiseDialog:Show()
    end
  end)

  optionsFrame.name = BAGANATOR_L_BAGANATOR
  InterfaceOptions_AddCategory(optionsFrame)
  Baganator.OptionsPanel = optionsFrame

  -- /bgr and the bag window's options button open this panel
  Baganator.CallbackRegistry:RegisterCallback("ShowCustomise", function()
    BaganatorCompat.OpenOptionsPanel(optionsFrame)
  end)
end

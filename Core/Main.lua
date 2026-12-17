Baganator.CallbackRegistry = CreateFromMixins(CallbackRegistryMixin)
Baganator.CallbackRegistry:OnLoad()
Baganator.CallbackRegistry:GenerateCallbackEvents(Baganator.Constants.Events)

-- 1.14.2 port: the 1.14.2 CallbackRegistryMixin:RegisterCallback errors when no
-- owner is passed (interface\SharedXML\CallbackRegistry.lua:77-78). Newer clients
-- generate an owner and return it, so do the same here for this registry only
-- (Blizzard's own CallbackRegistryMixin is left untouched).
do
  local registry = Baganator.CallbackRegistry
  local originalRegisterCallback = registry.RegisterCallback
  local nextOwnerID = 0
  function registry:RegisterCallback(event, func, owner, ...)
    if owner == nil then
      nextOwnerID = nextOwnerID + 1
      owner = nextOwnerID
    end
    originalRegisterCallback(self, event, func, owner, ...)
    return owner
  end
end

-- 1.14.2 port: Syndicator is built into this addon (Syndicator\ folder), so the
-- "Syndicator missing/disabled" check and its dialogs are gone.

Baganator.Utilities.OnAddonLoaded("Baganator", function()
  if SYNDICATOR_DATA then
    BAGANATOR_DATA = nil
  end

  Baganator.Config.InitializeData()
  Baganator.CategoryViews.SetupData()
  Baganator.SlashCmd.Initialize()

  Baganator.CategoryViews.Initialize()
  Baganator.UnifiedViews.Initialize()

  Baganator.CustomiseDialog.Initialize()
end)

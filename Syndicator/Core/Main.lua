Syndicator.CallbackRegistry = CreateFromMixins(CallbackRegistryMixin)
Syndicator.CallbackRegistry:OnLoad()
Syndicator.CallbackRegistry:GenerateCallbackEvents(Syndicator.Constants.Events)

-- 1.14.2 port: the 1.14.2 CallbackRegistryMixin:RegisterCallback errors when no
-- owner is passed (interface\SharedXML\CallbackRegistry.lua:77-78). Newer clients
-- generate an owner and return it, so do the same here for this registry only
-- (Blizzard's own CallbackRegistryMixin is left untouched).
do
  local registry = Syndicator.CallbackRegistry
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

-- 1.14.2 port: Syndicator is built into Baganator, so it starts with Baganator
Syndicator.Utilities.OnAddonLoaded("Baganator", function()
  Syndicator.Config.InitializeData()
  Syndicator.SlashCmd.Initialize()
  Syndicator.Options.Initialize()

  Syndicator.Tracking.Initialize()

  Syndicator.Search.Initialize()
end)

-- 1.14.2 port: the skins. Blizzard and Dark are upstream's Skins\Blizzard.lua and
-- Skins\Dark.lua (upstream Baganator 874), the others were made for this port (L,
-- 2026-12-17). Upstream builds a new set of windows for each skin. Here there is
-- one set, so a skin can be put on and taken off again without a reload. The
-- Blizzard windows themselves are Baganator.Utilities.ApplyVisuals
-- (UnifiedViews\Utilities.lua). The frames and backgrounds of the skins are in the
-- 1.14.2 client files, except the pictures in Assets\Skins.
Baganator.Skins = {}

local Options = Baganator.Config.Options

local ASSETS = "Interface\\AddOns\\Baganator\\Assets\\Skins\\"
local WHITE = "Interface\\Buttons\\WHITE8X8"
local GOLD = {1, 0.82, 0}

local classColor = {1, 1, 1}
do
  local color = RAID_CLASS_COLORS[select(2, UnitClass("player"))]
  if color then
    classColor = {color.r, color.g, color.b}
  end
end

-- DETAILS OF EACH SKIN
-- background: color, or file (repeated every tileSize unless it has coords),
--   brighten adds the picture to itself to make it lighter
-- edge: file and size of the window border, color, and the gap to the background
-- outset: how far the window border is outside of the window
-- title, label, text: text colors, the default ones if there are none
-- button, search: colors of the flat buttons, tabs and search box
-- divider: color of the line between sections
local THIN_EDGE = {file = WHITE, size = 1, color = {0.35, 0.35, 0.35}, gap = 1}
local flatButton = {color = {0, 0, 0, 0.5}, hover = {0.3, 0.3, 0.3, 0.8}, pressed = {0.2, 0.2, 0.2, 0.8}, line = {0.28, 0.28, 0.28}}
local flatSearch = {color = {0, 0, 0, 0.55}, line = {0.28, 0.28, 0.28}}

local function Recolor(base, line)
  local result = CopyTable(base)
  result.line = line
  return result
end

local skins = {
  clean = {
    background = {file = ASSETS .. "clean-background", coords = {0, 1, 0, 1}},
    edge = {file = ASSETS .. "clean-edge", size = 8, color = {0.47, 0.45, 0.42}, gap = 1},
    titleBar = true,
    button = {file = ASSETS .. "clean-button", line = {0.43, 0.42, 0.4}, color = {0.2, 0.18, 0.165, 0.95}, hover = {0.3, 0.27, 0.25, 0.95}, pressed = {0.15, 0.13, 0.12, 0.95}},
    search = {color = {0.1, 0.09, 0.08, 1}, line = {0.34, 0.33, 0.3}},
    divider = {0.42, 0.4, 0.37, 1},
    icons = "round",
    cornerColor = {0.185, 0.167, 0.153},
  },
  dark = {
    background = {color = {0.05, 0.05, 0.05}},
    edge = {file = ASSETS .. "dark-edgefile", size = 9, color = {0.35, 0.35, 0.35}, gap = 1},
    button = flatButton,
    search = flatSearch,
    divider = {0.35, 0.35, 0.35, 1},
  },
  black = {
    background = {color = {0.02, 0.02, 0.02}},
    edge = THIN_EDGE,
    button = flatButton,
    search = flatSearch,
    divider = {0.28, 0.28, 0.28, 1},
  },
  class = {
    background = {color = {0.02, 0.02, 0.02}},
    edge = {file = WHITE, size = 1, color = classColor, gap = 1},
    title = classColor,
    button = flatButton,
    search = flatSearch,
    divider = {classColor[1], classColor[2], classColor[3], 0.5},
  },
  dragon = {
    background = {file = "Interface\\FrameGeneral\\UI-Background-Marble", tileSize = 256, brighten = 0.2},
    edge = {file = "Interface\\DialogFrame\\UI-DialogBox-Gold-Border", size = 32, gap = 9},
    outset = 11,
    dragon = true,
    title = {1, 0.84, 0.42},
    label = {1, 0.84, 0.42},
    button = Recolor(flatButton, {0.66, 0.52, 0.17}),
    search = Recolor(flatSearch, {0.66, 0.52, 0.17}),
    divider = {0.66, 0.52, 0.17, 0.8},
  },
  tavern = {
    background = {file = "Interface\\Garrison\\GarrisonMissionUIInfoBoxBackgroundTile", tileSize = 256, brighten = 0.5},
    edge = {file = "Interface\\AchievementFrame\\UI-Achievement-WoodBorder", size = 48, gap = 8},
    outset = 17,
    metalCorners = true,
    title = {1, 0.81, 0.48},
    label = {1, 0.81, 0.48},
    button = Recolor(flatButton, {0.42, 0.29, 0.16}),
    search = Recolor(flatSearch, {0.42, 0.29, 0.16}),
    divider = {0.42, 0.29, 0.16, 1},
  },
  parchment = {
    background = {file = "Interface\\AchievementFrame\\UI-Achievement-Parchment", coords = {0.5, 1, 0, 1}, brighten = 0.12},
    edge = {file = "Interface\\AchievementFrame\\UI-Achievement-WoodBorder", size = 48, gap = 8},
    outset = 17,
    title = {0.12, 0.055, 0.01},
    label = {0.12, 0.055, 0.01},
    text = {0.165, 0.086, 0.016},
    button = Recolor(flatButton, {0.42, 0.29, 0.16}),
    search = {color = {0.24, 0.14, 0.04, 0.22}, line = {0.42, 0.29, 0.16}, text = {0.12, 0.055, 0.01}, hint = {0.29, 0.19, 0.08}},
    divider = {0.42, 0.29, 0.16, 1},
    noShadow = true,
  },
  stone = {
    -- Without the edge that is part of the picture
    background = {file = "Interface\\ItemTextFrame\\ItemText-Stone-TopLeft", tileCoords = {0, 236 / 256, 20 / 256, 1}, tileSize = 236, tileHeight = 236, shade = 0.75},
    edge = {file = "Interface\\DialogFrame\\UI-DialogBox-Border", size = 32, gap = 9},
    outset = 11,
    header = true,
    label = {1, 1, 1},
    button = Recolor(flatButton, {0.47, 0.47, 0.47}),
    search = Recolor(flatSearch, {0.47, 0.47, 0.47}),
    divider = {0.47, 0.47, 0.47, 1},
  },
  rounded = {
    background = {color = {0.04, 0.047, 0.063}},
    edge = {file = "Interface\\Tooltips\\UI-Tooltip-Border", size = 16, color = {0.7, 0.7, 0.7}, gap = 4},
    outset = 4,
    title = {1, 1, 1},
    label = {1, 1, 1},
    button = {color = {0, 0, 0, 0.5}, hover = {0.3, 0.3, 0.3, 0.8}, pressed = {0.2, 0.2, 0.2, 0.8}, line = {0.5, 0.5, 0.5}, round = true},
    search = {color = {0, 0, 0, 0.55}, line = {0.5, 0.5, 0.5}, round = true},
    divider = {0.4, 0.4, 0.4, 1},
  },
}

-- The details of the skin that is on, nil for Blizzard
local function GetSkin()
  return skins[Baganator.Config.Get(Options.CURRENT_SKIN)]
end

local function GetSetting(name)
  local key = Baganator.Config.Get(Options.CURRENT_SKIN)
  return Baganator.Config.Get("skins." .. key .. "." .. name)
end

local function IsMasqueApplying()
  local Masque = LibStub and LibStub("Masque", true)
  return Masque ~= nil and not Masque:Group("Baganator", "Bag").db.Disabled
end

-- If the windows are drawn here instead of by Blizzard
function Baganator.Skins.IsActive()
  return GetSkin() ~= nil
end

-- How far the border is outside of the window
function Baganator.Skins.GetOutset()
  local skin = GetSkin()
  return skin and skin.outset or 0
end

function Baganator.Skins.ShouldHideSlots()
  return GetSetting("empty_slot_background")
end

-- PIECES

local function SetTextColor(fontString, color, default)
  color = color or default
  fontString:SetTextColor(color[1], color[2], color[3])
  local skin = GetSkin()
  if skin and skin.noShadow then -- Dark text
    fontString:SetShadowColor(0, 0, 0, 0)
    fontString.BaganatorNoShadow = true
  elseif fontString.BaganatorNoShadow then
    fontString:SetShadowColor(0, 0, 0, 1)
    fontString.BaganatorNoShadow = nil
  end
end

-- Flat background with a line around it, for buttons, tabs and the search box. In
-- its own frame, as the names of the backdrop pieces are the same as those of the
-- Blizzard window borders (TopLeftCorner, TopRightCorner)
local function SetPanel(frame, look)
  local panel = frame.BaganatorPanel
  if not panel then
    panel = CreateFrame("Frame", nil, frame, "BackdropTemplate")
    panel:SetAllPoints(frame)
    panel:SetFrameLevel(frame:GetFrameLevel())
    frame.BaganatorPanel = panel
  end
  if panel.look ~= look then
    panel.look = look
    if look.round then
      panel:SetBackdrop({bgFile = WHITE, edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 10, insets = {left = 2, right = 2, top = 2, bottom = 2}})
    else
      panel:SetBackdrop({bgFile = WHITE, edgeFile = WHITE, edgeSize = 1})
    end
    panel.Center:SetDrawLayer("BACKGROUND", -8)
  end
  panel:SetBackdropColor(unpack(look.color))
  panel:SetBackdropBorderColor(unpack(look.line))
  panel:Show()
  return panel
end

local function HidePanel(frame)
  if frame.BaganatorPanel then
    frame.BaganatorPanel:Hide()
  end
end

-- WINDOWS

-- The border pieces are also hidden, ApplyVisuals shows them again if needed
local windowTextures = {
  "BotLeftCorner", "BotRightCorner", "BottomBorder", "LeftBorder", "RightBorder",
  "TopRightCorner", "TopLeftCorner", "TopBorder", "TitleBg", "Bg",
  "TopTileStreaks",
}

-- Pictures that can't repeat by themselves, as only a part of them is used
local function ArrangeTiles(window)
  local background = window.background
  local area = window.Background
  local width, height = area:GetSize()
  local index = 0
  if background and background.tileCoords then
    local left, right, top, bottom = unpack(background.tileCoords)
    for y = 0, height - 0.01, background.tileHeight do
      for x = 0, width - 0.01, background.tileSize do
        index = index + 1
        local tile = window.tiles[index]
        if not tile then
          tile = area:CreateTexture(nil, "BACKGROUND", nil, -8)
          window.tiles[index] = tile
        end
        local tileWidth = math.min(background.tileSize, width - x)
        local tileHeight = math.min(background.tileHeight, height - y)
        -- Every other one is mirrored, so that the edges fit together
        local startX, endX, startY, endY = left, right, top, bottom
        if x / background.tileSize % 2 == 1 then
          startX, endX = right, left
        end
        if y / background.tileHeight % 2 == 1 then
          startY, endY = bottom, top
        end
        tile:SetTexture(background.file)
        tile:SetTexCoord(
          startX, startX + (endX - startX) * tileWidth / background.tileSize,
          startY, startY + (endY - startY) * tileHeight / background.tileHeight
        )
        tile:SetVertexColor(background.shade, background.shade, background.shade)
        tile:ClearAllPoints()
        tile:SetPoint("TOPLEFT", x, -y)
        tile:SetSize(tileWidth, tileHeight)
        tile:Show()
      end
    end
  end
  for i = index + 1, #window.tiles do
    window.tiles[i]:Hide()
  end
end

local function CreateWindow(frame)
  local window = CreateFrame("Frame", nil, frame, "BackdropTemplate")
  window:SetFrameLevel(frame:GetFrameLevel())

  -- Separate, as only this part gets see-through
  window.Background = CreateFrame("Frame", nil, window)
  window.Background:SetFrameLevel(frame:GetFrameLevel())
  window.Base = window.Background:CreateTexture(nil, "BACKGROUND", nil, -8)
  window.Base:SetAllPoints()
  window.Brighten = window.Background:CreateTexture(nil, "BACKGROUND", nil, -7)
  window.Brighten:SetAllPoints()
  window.Brighten:SetBlendMode("ADD")
  window.TitleBar = window.Background:CreateTexture(nil, "BACKGROUND", nil, -6)
  window.TitleBar:SetColorTexture(0.24, 0.225, 0.205, 1)
  window.TitleBar:SetPoint("TOPLEFT")
  window.TitleBar:SetPoint("TOPRIGHT")
  window.TitleBar:SetHeight(22)
  window.TitleLine = window.Background:CreateTexture(nil, "BACKGROUND", nil, -5)
  window.TitleLine:SetColorTexture(0.08, 0.075, 0.06, 1)
  window.TitleLine:SetPoint("TOPLEFT", 0, -22)
  window.TitleLine:SetPoint("TOPRIGHT", 0, -22)
  window.TitleLine:SetHeight(1)
  window.tiles = {}
  window.Background:SetScript("OnSizeChanged", function()
    ArrangeTiles(window)
  end)

  frame.BaganatorSkinWindow = window
  return window
end

local function SetBackgroundTexture(texture, background)
  if background.coords then
    texture:SetTexture(background.file)
    texture:SetHorizTile(false)
    texture:SetVertTile(false)
    texture:SetTexCoord(unpack(background.coords))
  else
    texture:SetTexCoord(0, 1, 0, 1)
    texture:SetTexture(background.file, "REPEAT", "REPEAT")
    texture:SetHorizTile(true)
    texture:SetVertTile(true)
  end
end

local function SetBackground(window, background)
  window.background = background
  window.Base:SetShown(not background.tileCoords)
  window.Brighten:SetShown(background.brighten ~= nil)
  if background.color then
    window.Base:SetHorizTile(false)
    window.Base:SetVertTile(false)
    window.Base:SetTexCoord(0, 1, 0, 1)
    window.Base:SetColorTexture(background.color[1], background.color[2], background.color[3], 1)
  elseif not background.tileCoords then
    SetBackgroundTexture(window.Base, background)
    if background.brighten then
      SetBackgroundTexture(window.Brighten, background)
      window.Brighten:SetAlpha(background.brighten)
    end
  end
  ArrangeTiles(window)
end

-- Metal corners, golden dragon and title plate
local function SetOrnaments(frame, window, skin, isShown)
  local function Get(key, file)
    if not window[key] then
      window[key] = window:CreateTexture(nil, "OVERLAY")
      window[key]:SetTexture(file)
    end
    return window[key]
  end

  for _, key in ipairs({"CornerLeft", "CornerRight", "Header", "DragonFrame"}) do
    if window[key] then
      window[key]:Hide()
    end
  end

  if skin.metalCorners and isShown then
    local file = "Interface\\AchievementFrame\\UI-Achievement-WoodBorder-Corner"
    local left = Get("CornerLeft", file)
    left:SetSize(48, 48)
    left:SetPoint("TOPLEFT", -4, 4)
    left:Show()
    local right = Get("CornerRight", file)
    right:SetSize(48, 48)
    right:SetTexCoord(1, 0, 0, 1)
    right:SetPoint("TOPRIGHT", 4, 4)
    right:Show()
  end

  if skin.dragon and isShown then
    if not window.DragonFrame then
      window.DragonFrame = CreateFrame("Frame", nil, window)
      local dragon = window.DragonFrame:CreateTexture(nil, "ARTWORK")
      dragon:SetTexture("Interface\\DialogFrame\\UI-DialogBox-Gold-Dragon")
      dragon:SetAllPoints()
      window.DragonFrame:SetSize(150, 150)
      window.DragonFrame:SetPoint("TOPLEFT", -47, 42)
    end
    -- Behind the window, so that only the part outside of it shows
    window.DragonFrame:SetFrameLevel(math.max(frame:GetFrameLevel() - 1, 0))
    window.DragonFrame:Show()
  end

  if skin.header and isShown then
    local header = Get("Header", "Interface\\DialogFrame\\UI-DialogBox-Header")
    header:SetSize(300, 64)
    header:SetPoint("TOP", 0, 13)
    header:Show()
  end
end

local function SetTitle(frame, skin)
  local title = frame.TitleText
  if not title then
    return
  end
  SetTextColor(title, skin and skin.title, GOLD)
  local isOnHeader = skin and skin.header and not GetSetting("no_frame_borders")
  title:SetDrawLayer("OVERLAY", isOnHeader and 7 or 0)
  title:ClearAllPoints()
  title:SetPoint("TOP", 0, isOnHeader and 10 or -5) -- -5 as in ButtonFrameTemplate
  title:SetPoint("LEFT", 60, 0)
  title:SetPoint("RIGHT", -60, 0)
end

-- The button with the cross, in place of Blizzard's
local function SetCloseButton(frame, skin)
  local button = frame.CloseButton
  if not button then
    return
  end
  for _, method in ipairs({"GetNormalTexture", "GetPushedTexture", "GetHighlightTexture", "GetDisabledTexture"}) do
    local texture = button[method](button)
    if texture then
      texture:SetAlpha(skin and 0 or 1)
    end
  end
  if not button.BaganatorClose then
    if not skin then
      return
    end
    local close = CreateFrame("Frame", nil, button)
    close:SetFrameLevel(button:GetFrameLevel())
    close:SetPoint("TOPRIGHT", frame, -2, -1)
    close:SetSize(26, 22)
    close.Cross = close:CreateTexture(nil, "OVERLAY")
    close.Cross:SetTexture(ASSETS .. "close")
    close.Cross:SetVertexColor(GOLD[1], GOLD[2], GOLD[3])
    close.Cross:SetSize(13, 13)
    close.Cross:SetPoint("CENTER")
    button.BaganatorClose = close
    button:HookScript("OnEnter", function()
      Baganator.Skins.ColorButton(close, "hover")
    end)
    button:HookScript("OnLeave", function()
      Baganator.Skins.ColorButton(close, "color")
    end)
  end
  button.BaganatorClose:SetShown(skin ~= nil)
  Baganator.Skins.SkinButtonBackground(button.BaganatorClose)
end

local function SetSearchBox(frame, skin)
  local box = frame.SearchBox
  if not box then
    return
  end
  for _, key in ipairs({"Left", "Middle", "Right"}) do
    if box[key] then
      box[key]:SetAlpha(skin and 0 or 1)
    end
  end
  local look = skin and skin.search
  if look then
    local panel = SetPanel(box, look)
    panel:ClearAllPoints()
    panel:SetPoint("TOPLEFT", -5, -1)
    panel:SetPoint("BOTTOMRIGHT", 0, 1)
  else
    HidePanel(box)
  end
  SetTextColor(box, look and look.text, {1, 1, 1})
  SetTextColor(box.Instructions, look and look.hint, skin and {0.5, 0.5, 0.5} or {0.35, 0.35, 0.35})
end

local function SetMoneyColor(frame, skin)
  for _, key in ipairs({"Money", "Currency1", "Currency2", "Currency3"}) do
    local label = frame[key]
    local fontString = label and (label.Text or label)
    if fontString and fontString.SetTextColor then
      SetTextColor(fontString, skin and skin.text, {1, 1, 1})
    end
  end
end

-- What is fixed to the outside of the window moves with the border
local function SetOutside(frame, outset)
  frame:SetHitRectInsets(-outset, -outset, -outset, -outset)
  frame:SetClampRectInsets(-outset, outset, outset, -outset)
  if frame.CharacterSelect then
    frame.CharacterSelect:ClearAllPoints()
    frame.CharacterSelect:SetPoint("RIGHT", frame, "LEFT", -outset * 2, 0)
  end
  for _, key in ipairs({"liveBagSlots", "cachedBagSlots", "liveBankBagSlots", "cachedBankBagSlots"}) do
    if frame[key] and frame[key][1] then
      frame[key][1]:SetPoint("BOTTOM", frame, "TOP", 0, outset)
    end
  end
end

function Baganator.Skins.ApplyWindow(frame)
  local skin = GetSkin()
  local isBorderShown = not GetSetting("no_frame_borders")
  local window = frame.BaganatorSkinWindow or CreateWindow(frame)
  for _, key in ipairs(windowTextures) do
    frame[key]:Hide()
  end

  if window.skin ~= skin then
    window.skin = skin
    local outset = skin.outset or 0
    window:ClearAllPoints()
    window:SetPoint("TOPLEFT", -outset, outset)
    window:SetPoint("BOTTOMRIGHT", outset, -outset)
    window:SetBackdrop({edgeFile = skin.edge.file, edgeSize = skin.edge.size, tileEdge = true})
    window.Background:ClearAllPoints()
    window.Background:SetPoint("TOPLEFT", skin.edge.gap, -skin.edge.gap)
    window.Background:SetPoint("BOTTOMRIGHT", -skin.edge.gap, skin.edge.gap)
    window.TitleBar:SetShown(skin.titleBar == true)
    window.TitleLine:SetShown(skin.titleBar == true)
    SetBackground(window, skin.background)
    SetOutside(frame, outset)
  end
  window:Show()

  window.Background:SetAlpha(1 - GetSetting("view_transparency"))
  local color = skin.edge.color or {1, 1, 1}
  window:SetBackdropBorderColor(color[1], color[2], color[3], isBorderShown and 1 or 0)
  SetOrnaments(frame, window, skin, isBorderShown)
  SetTitle(frame, skin)
  SetCloseButton(frame, skin)
  SetSearchBox(frame, skin)
  SetMoneyColor(frame, skin)

  if frame.CustomiseButton then
    frame.CustomiseButton:ClearAllPoints()
    frame.CustomiseButton:SetPoint("TOPRIGHT", -29.5, -1)
  end
end

function Baganator.Skins.RemoveWindow(frame)
  local window = frame.BaganatorSkinWindow
  if not window or not window:IsShown() then
    return
  end
  window:Hide()
  window.skin = nil
  frame.TitleBg:Show()
  frame.Bg:Show()
  frame.TopTileStreaks:Show()
  SetOutside(frame, 0)
  SetTitle(frame)
  SetCloseButton(frame)
  SetSearchBox(frame)
  SetMoneyColor(frame)

  if frame.CustomiseButton then -- As in BackpackView.xml and BankView.xml
    frame.CustomiseButton:ClearAllPoints()
    frame.CustomiseButton:SetPoint("RIGHT", frame.CloseButton, "LEFT")
  end
end

-- BUTTONS

local allButtons = {}

-- state: color, hover or pressed
function Baganator.Skins.ColorButton(button, state)
  local skin = GetSkin()
  if not skin then
    return
  end
  local isEnabled = not button.IsEnabled or button:IsEnabled()
  if skin.button.file then
    local picture = button.BaganatorPicture
    if picture then
      local shade = state == "hover" and 1 or state == "pressed" and 0.6 or 0.85
      picture:SetVertexColor(shade, shade, shade)
      picture:SetDesaturated(not isEnabled)
    end
  elseif button.BaganatorPanel then
    local color = skin.button[state]
    button.BaganatorPanel:SetBackdropColor(color[1], color[2], color[3], isEnabled and color[4] or 0.1)
  end
end

function Baganator.Skins.SkinButtonBackground(button)
  local skin = GetSkin()
  local hasPicture = skin ~= nil and skin.button.file ~= nil
  if hasPicture and not button.BaganatorPicture then
    button.BaganatorPicture = button:CreateTexture(nil, "BACKGROUND")
    button.BaganatorPicture:SetTexture(skin.button.file)
    button.BaganatorPicture:SetTexCoord(0, 1, 0, 88 / 128)
    button.BaganatorPicture:SetPoint("TOPLEFT", 1, 0)
    button.BaganatorPicture:SetPoint("BOTTOMRIGHT", -1, 0)
  end
  if button.BaganatorPicture then
    button.BaganatorPicture:SetShown(hasPicture)
  end
  if skin and not hasPicture then
    SetPanel(button, skin.button)
  else
    HidePanel(button)
  end
  Baganator.Skins.ColorButton(button, "color")
end

-- The gold pictures of upstream, for the skins with a button picture
local function SkinButtonIcon(button, skin)
  if not button.skinIcon then
    return
  end
  local hasPicture = skin ~= nil and skin.button.file ~= nil
  if hasPicture and not button.BaganatorIcon then
    button.BaganatorIcon = button:CreateTexture(nil, "ARTWORK", nil, 1)
    button.BaganatorIcon:SetTexture(ASSETS .. "icon-" .. button.skinIcon)
    button.BaganatorIcon:SetSize(16, 16)
    button.BaganatorIcon:SetPoint("CENTER")
  end
  if button.BaganatorIcon then
    button.BaganatorIcon:SetShown(hasPicture)
  end
  for _, texture in ipairs(button.DefaultIcons) do
    texture:SetAlpha(hasPicture and 0 or 1)
  end
end

local function SkinButton(button)
  local skin = GetSkin()
  local isDefault = skin == nil
  button.Left:SetShown(isDefault)
  button.Middle:SetShown(isDefault)
  button.Right:SetShown(isDefault)
  button:GetHighlightTexture():SetAlpha(isDefault and 1 or 0)
  Baganator.Skins.SkinButtonBackground(button)
  SkinButtonIcon(button, skin)
end

-- Separate, for a button that gets new OnEnter and OnLeave scripts later
function Baganator.Skins.AddButtonHover(button)
  button:HookScript("OnEnter", function()
    if button:IsEnabled() then
      Baganator.Skins.ColorButton(button, "hover")
    end
  end)
  button:HookScript("OnLeave", function()
    Baganator.Skins.ColorButton(button, "color")
  end)
end

function Baganator.Skins.AddButton(button)
  table.insert(allButtons, button)

  Baganator.Skins.AddButtonHover(button)
  button:HookScript("OnMouseDown", function()
    if button:IsEnabled() then
      Baganator.Skins.ColorButton(button, "pressed")
    end
  end)
  button:HookScript("OnMouseUp", function()
    if button:IsEnabled() and button:IsMouseOver() then
      Baganator.Skins.ColorButton(button, "hover")
    end
  end)
  local function ColorIdle()
    Baganator.Skins.ColorButton(button, "color")
  end
  button:HookScript("OnDisable", ColorIdle)
  button:HookScript("OnEnable", ColorIdle)

  SkinButton(button)
end

-- TABS

local allTabs = {}
local tabTextures = {"Left", "Middle", "Right", "LeftDisabled", "MiddleDisabled", "RightDisabled"}

-- The tabs are drawn lower if the window border is in their place
local function SkinTab(tab)
  local skin = GetSkin()
  for _, key in ipairs(tabTextures) do
    _G[tab:GetName() .. key]:SetAlpha(skin and 0 or 1)
  end
  local highlight = tab:GetHighlightTexture()
  if highlight then
    highlight:SetAlpha(skin and 0 or 1)
  end
  local isSelected = not tab:IsEnabled() -- As done by PanelTemplates_SelectTab
  local text = _G[tab:GetName() .. "Text"]
  if not skin then
    if tab.BaganatorPanel and tab.BaganatorPanel:IsShown() then
      HidePanel(tab)
      tab:SetHitRectInsets(0, 0, 0, 0)
      text:SetPoint("CENTER", tab, "CENTER", 0, isSelected and -3 or 2) -- As in PanelTemplates_SelectTab and DeselectTab
    end
    return
  end
  local outset = Baganator.Skins.GetOutset()
  local panel = SetPanel(tab, skin.button)
  panel:ClearAllPoints()
  panel:SetPoint("TOPLEFT", 3, -1 - outset)
  panel:SetPoint("BOTTOMRIGHT", -3, 8 - outset)
  tab:SetHitRectInsets(3, 3, 1 + outset, 8 - outset)
  local color = skin.button.file and skin.button.color or skin.background.color or {0.12, 0.1, 0.09}
  local shade = isSelected and 1 or 0.6
  panel:SetBackdropColor(color[1] * shade, color[2] * shade, color[3] * shade, 0.95)
  text:SetPoint("CENTER", tab, "CENTER", 0, 3 - outset)
end

function Baganator.Skins.AddTab(tab)
  allTabs[tab] = true
  SkinTab(tab)
end

local function RefreshTab(tab)
  if allTabs[tab] then
    SkinTab(tab)
  end
end
hooksecurefunc("PanelTemplates_SelectTab", RefreshTab)
hooksecurefunc("PanelTemplates_DeselectTab", RefreshTab)

-- LINES BETWEEN SECTIONS

local allDividers = {}

local function SkinDivider(divider)
  local skin = GetSkin()
  divider.Divider:SetShown(skin == nil)
  if skin and not divider.BaganatorLine then
    divider.BaganatorLine = divider:CreateTexture(nil, "BACKGROUND")
    divider.BaganatorLine:SetPoint("TOPLEFT")
    divider.BaganatorLine:SetPoint("TOPRIGHT")
    divider.BaganatorLine:SetHeight(1)
  end
  if divider.BaganatorLine then
    divider.BaganatorLine:SetShown(skin ~= nil)
    if skin then
      divider.BaganatorLine:SetColorTexture(unpack(skin.divider))
    end
  end
end

function Baganator.Skins.AddDivider(divider)
  table.insert(allDividers, divider)
  SkinDivider(divider)
end

-- CATEGORY AND SECTION NAMES

function Baganator.Skins.ColorLabel(button)
  local skin = GetSkin()
  local fontString = button:GetFontString()
  SetTextColor(fontString, skin and skin.label, GOLD)
  if button.arrow then
    local color = skin and skin.label or {1, 1, 1}
    button.arrow:SetVertexColor(color[1], color[2], color[3])
  end
end

Baganator.CallbackRegistry:RegisterCallback("SettingChanged", function(_, settingName)
  if settingName == Options.CURRENT_SKIN then
    for _, button in ipairs(allButtons) do
      SkinButton(button)
    end
    for tab in pairs(allTabs) do
      SkinTab(tab)
    end
    for _, divider in ipairs(allDividers) do
      SkinDivider(divider)
    end
  end
end)

-- ITEM BUTTONS

-- How the icons are drawn:
-- slot: Blizzard's slot picture with the icon in it
-- square: square icon with a line around it
-- round: icon with the corners cut off with a line around it
-- Remembered until a setting changes, as every item button asks for it
local iconStyle, borderStrength, shouldHideSlots
local function GetIconStyle()
  if not iconStyle or BAGANATOR_CONFIG == nil then -- nil: saved settings not loaded yet
    local skin = GetSkin()
    if GetSetting("square_icons") then
      iconStyle = "square"
    else
      iconStyle = skin and skin.icons or "slot"
    end
    borderStrength = Baganator.Config.Get(Options.ITEM_BORDERS)
    shouldHideSlots = Baganator.Skins.ShouldHideSlots()
  end
  return IsMasqueApplying() and "slot" or iconStyle
end

Baganator.CallbackRegistry:RegisterCallback("SettingChangedEarly", function()
  iconStyle = nil
end)

-- WhiteIconFrame: interface\FrameXML\ItemButtonTemplate.lua, SetItemButtonQuality
local borderTextures = {
  thin = {
    slot = "Interface\\Common\\WhiteIconFrame",
    square = ASSETS .. "line-square",
    round = ASSETS .. "line-round",
  },
  soft = {
    slot = ASSETS .. "soft-round",
    square = ASSETS .. "soft-square",
    round = ASSETS .. "soft-round",
  },
}
borderTextures.strong = borderTextures.soft -- With the glow of SetGlow

-- The line around items without a color of their own, and around empty slots
local PLAIN_LINE = {round = {0.44, 0.43, 0.41}, square = {0.23, 0.23, 0.23}}
local EMPTY_LINE = {round = {0.27, 0.26, 0.25}, square = {0.2, 0.2, 0.2}}
local QUEST_COLOR = {1, 0.82, 0.2}

local function GetItemColor(quality, itemID)
  if itemID and select(6, GetItemInfoInstant(itemID)) == Enum.ItemClass.Questitem then
    return QUEST_COLOR
  end
  local color = quality and quality >= LE_ITEM_QUALITY_UNCOMMON and BAG_ITEM_QUALITY_COLORS[quality]
  return color and {color.r, color.g, color.b} or nil
end

-- For the strong borders: the glow of the buttons on the action bars
local function SetGlow(button, color)
  if color and not button.BaganatorGlow then
    button.BaganatorGlow = button:CreateTexture(nil, "OVERLAY", nil, -1)
    button.BaganatorGlow:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
    button.BaganatorGlow:SetBlendMode("ADD")
    button.BaganatorGlow:SetSize(66, 66)
    button.BaganatorGlow:SetPoint("CENTER")
    button.BaganatorGlow:SetAlpha(0.12)
  end
  if button.BaganatorGlow then
    button.BaganatorGlow:SetShown(color ~= nil)
    if color then
      button.BaganatorGlow:SetVertexColor(color[1], color[2], color[3])
    end
  end
end

-- Called after SetItemButtonQuality, which puts the Blizzard border back
function Baganator.Skins.SkinItemBorder(button, quality, itemID)
  button.BaganatorQuality, button.BaganatorItemID = quality, itemID
  local style = GetIconStyle()
  local color = GetItemColor(quality, itemID)
  local border = button.IconBorder

  if color then
    if style == "round" and color == QUEST_COLOR then
      border:SetTexture("Interface\\ContainerFrame\\UI-Icon-QuestBorder") -- Is yellow itself
      border:SetVertexColor(1, 1, 1)
    else
      border:SetTexture(borderTextures[borderStrength][style])
      border:SetVertexColor(color[1], color[2], color[3])
    end
    border:Show()
  elseif style ~= "slot" and (itemID ~= nil or not shouldHideSlots) then
    local line = (itemID ~= nil and PLAIN_LINE or EMPTY_LINE)[style]
    border:SetTexture(borderTextures.thin[style])
    border:SetVertexColor(line[1], line[2], line[3])
    border:Show()
  else
    border:SetTexture(borderTextures.thin.slot)
    border:Hide()
  end
  SetGlow(button, borderStrength == "strong" and color or nil)
end

local function SkinIcon(button)
  local style = GetIconStyle()
  if style ~= (button.BaganatorIconStyle or "slot") then
    local isDrawn = style ~= "slot"
    if isDrawn then
      button.icon:SetTexCoord(0.06, 0.94, 0.06, 0.94)
    else
      button.icon:SetTexCoord(0, 1, 0, 1)
    end
    button:GetNormalTexture():SetAlpha(isDrawn and 0 or 1)
    if style == "round" and not button.BaganatorCorners then
      -- Covers the corners with the color of the window
      button.BaganatorCorners = button:CreateTexture(nil, "ARTWORK", nil, 7)
      button.BaganatorCorners:SetTexture(ASSETS .. "corners")
      button.BaganatorCorners:SetAllPoints(button.icon)
      button.BaganatorCorners:SetVertexColor(unpack(skins.clean.cornerColor))
    end
    if button.BaganatorCorners then
      button.BaganatorCorners:SetShown(style == "round")
    end
    button.BaganatorIconStyle = style
  end
  return style ~= "slot"
end

-- Returns true if the skin draws the slot itself, so without the slot picture
function Baganator.Skins.SkinItemButton(button)
  local isDrawn = SkinIcon(button)
  if isDrawn and not button.BaganatorSlot then
    button.BaganatorSlot = button:CreateTexture(nil, "BACKGROUND", nil, -1)
    button.BaganatorSlot:SetColorTexture(0, 0, 0, 0.4)
    button.BaganatorSlot:SetPoint("CENTER")
    button.BaganatorSlot:SetSize(35, 35)
  end
  if button.BaganatorSlot then
    button.BaganatorSlot:SetShown(isDrawn and not shouldHideSlots)
  end
  Baganator.Skins.SkinItemBorder(button, button.BaganatorQuality, button.BaganatorItemID)
  return isDrawn
end

-- The bags in the bag slots. These have no quality border in the Blizzard look.
function Baganator.Skins.SkinBagSlot(button, quality)
  if SkinIcon(button) then
    local style = GetIconStyle()
    local color = quality and quality > 1 and ITEM_QUALITY_COLORS[quality]
    local line = (quality and PLAIN_LINE or EMPTY_LINE)[style]
    button.IconBorder:SetTexture(borderTextures.thin[style])
    if color then
      button.IconBorder:SetVertexColor(color.r, color.g, color.b)
    else
      button.IconBorder:SetVertexColor(line[1], line[2], line[3])
    end
    button.IconBorder:Show()
  end
end

-- OPTIONS

-- For the options screen (CustomiseDialog\Main.lua)
Baganator.Skins.Available = {}

for _, key in ipairs(Baganator.Config.SkinKeys) do
  local root = "skins." .. key .. "."
  table.insert(Baganator.Skins.Available, {
    key = key,
    label = _G["BAGANATOR_L_SKIN_" .. key:upper()] or _G["BAGANATOR_L_" .. key:upper()],
    -- Picture of a bag window with the skin, 226 x 176 in the top left corner of the
    -- file. The parts in the color of the player's class are a picture of their own.
    preview = ASSETS .. "preview-" .. key,
    previewClass = key == "class" and ASSETS .. "preview-class-color" or nil,
    classColor = classColor,
    options = {
      {
        type = "slider",
        min = 0,
        max = 100,
        scale = 100,
        valuePattern = BAGANATOR_L_X_TRANSPARENCY,
        option = root .. "view_transparency",
      },
      {
        type = "checkbox",
        text = BAGANATOR_L_REMOVE_INVENTORY_BORDERS,
        option = root .. "no_frame_borders",
      },
      {
        type = "checkbox",
        text = BAGANATOR_L_CUSTOMISE_EMPTY_SLOTS,
        option = root .. "empty_slot_background",
      },
      {
        type = "checkbox",
        text = BAGANATOR_L_SQUARE_ICONS,
        option = root .. "square_icons",
      },
    },
  })
end

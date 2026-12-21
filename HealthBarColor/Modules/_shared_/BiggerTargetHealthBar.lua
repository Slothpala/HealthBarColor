--[[
  BiggerTargetHealthBar / BiggerFocusHealthBar for retail and WoW Forever (game type "camelot"): the health bar of the
  target and the focus frame covers the health and mana area of the frame.

  Same approach as the player's BiggerHealthBar: an own bar (Prototypes\ReplacementHealthBar.lua) is shown instead of
  Blizzard's protected health bar, and the art changes are followed with combat safe operations only.
  TargetFrameMixin:CheckClassification sets the frame art for every target (normal, rare or minus mob) and
  UpdateHealthBarVisuals moves Blizzard's bars to fit it. After it, the frame art is replaced by a copy without the
  divider between the health and the mana field, or, for art without such a copy (minus mobs), Blizzard's bars are
  shown again.

  Textures (2x art, built by _forever_\BlizzardInterfaceArt\_exports\BiggerHealthBar_TargetFrame\build_target.ps1):
    BiggerHealthBar_TargetFrame.tga (512x512): retail normal frame at 1,1, rare frame at 1,137 (both 384x134), retail
      InCombat glow at 1,273 (376x134).
    BiggerHealthBar_Camelot_TargetFrame.tga (512x256): Forever's normal frame (uiunitframe2xc60) at 1,1 (388x136), also
      shown for rare targets.
    The masks (512x128) hold the merged field at the art's crop coordinates, so their TOPLEFT is the frame's TOPLEFT.
  The crops have the size of the atlases, so the frame textures keep Blizzard's size and anchor.
]]
local _, addonTable = ...
local addon = addonTable.addon

local paths = addonTable.texturePaths

local NORMAL_ATLAS = "UI-HUD-UnitFrame-Target-PortraitOn"
local RARE_ATLAS = "UI-HUD-UnitFrame-Target-Rare-PortraitOn"
local FLASH_ATLAS = "UI-HUD-UnitFrame-Target-PortraitOn-InCombat"

-- Shared by both clients: Forever has no c60 version of these atlases.
local PREDICTION_FILL_ATLAS = "UI-HUD-UnitFrame-Target-PortraitOn-Bar-Health-Status"
local TEMP_MAX_HEALTH_LOSS_ATLAS = "UI-HUD-UnitFrame-Target-PortraitOn-Bar-TempHPLoss"

-- Frame art. field: merged health/mana field of the mask (2x art pixels relative to the frame's TOPLEFT, x0, y0, x1, y1,
-- end exclusive, printed by build_target.ps1). Each client only uses its own arts, the texture paths of the other
-- client's are nil (Init.lua, Init_Camelot.lua).
local frameArts =
{
  retailNormal =
  {
    texture = paths.biggerTargetHealthBarFrameTexture,
    texCoords = { 1/512, 385/512, 1/512, 135/512 },
    mask = paths.biggerTargetHealthBarMask,
    size = { 192, 67 },
    field = { 6, 47, 275, 109 },
  },
  retailRare =
  {
    texture = paths.biggerTargetHealthBarFrameTexture,
    texCoords = { 1/512, 385/512, 137/512, 271/512 },
    -- Same alpha as the normal frame, only the ring has another color.
    mask = paths.biggerTargetHealthBarMask,
    size = { 192, 67 },
    field = { 6, 47, 275, 109 },
  },
  camelotNormal =
  {
    texture = paths.biggerTargetHealthBarCamelotFrameTexture,
    texCoords = { 1/512, 389/512, 1/256, 137/256 },
    mask = paths.biggerTargetHealthBarCamelotMask,
    size = { 194, 68 },
    field = { 11, 57, 249, 105 },
  },
}

-- Retail only: the retail InCombat glow has the divider as well. Forever's (c60) has none and is kept.
local retailFlash =
{
  texture = paths.biggerTargetHealthBarFrameTexture,
  texCoords = { 1/512, 377/512, 273/512, 407/512 },
}

--[[
  Blizzard's HealthBarsContainer for the art above (TargetFrameMixin:UpdateHealthBarVisuals, not minus):
    retail:  126x20, BOTTOMRIGHT at TargetFrameContainer LEFT 149,-10
    Forever: 126x15, BOTTOMRIGHT at TargetFrameContainer LEFT 147,-9 (Blizzard_UnitFrame\Camelot\TargetFrame.lua)
  TargetFrameContainer is as big as the frame (232x100), FrameTexture is centered on it. The bar stays anchored to the
  container, inside Blizzard's own anchor chain (see the player's BiggerHealthBar).
]]
local CONTAINER_WIDTH = 126
local FRAME_HALF_WIDTH = 232 / 2

-- TOPLEFT of the container relative to the CENTER of TargetFrameContainer.
local function getContainerTopLeft(right, bottom, height)
  return right - FRAME_HALF_WIDTH - CONTAINER_WIDTH, bottom + height
end

local clients =
{
  retail =
  {
    containerTopLeft = { getContainerTopLeft(149, -10, 20) },
    arts = { [NORMAL_ATLAS] = frameArts.retailNormal, [RARE_ATLAS] = frameArts.retailRare },
    flash = retailFlash,
    -- Default layout, the default fill atlas has no margins.
    fillAtlas = "UI-HUD-UnitFrame-Target-PortraitOn-Bar-Health",
    -- TargetFrame.xml, relative to the HealthBarsContainer.
    textAnchors =
    {
      healthTextLeft = { "LEFT", 2, 0 },
      healthTextMiddle = { "CENTER", 0, 0 },
      healthTextRight = { "RIGHT", -5, 0 },
      DeadText = { "CENTER", 0, 0 },
      UnconsciousText = { "CENTER", 0, 0 },
    },
  },
  camelot =
  {
    containerTopLeft = { getContainerTopLeft(147, -9, 15) },
    -- Forever has no rare frame of its own, Blizzard shows the retail one. Rare targets get the Forever frame as well:
    -- Blizzard's silver dragon (Forever art) marks them and the c60 InCombat glow fits it.
    arts = { [NORMAL_ATLAS] = frameArts.camelotNormal, [RARE_ATLAS] = frameArts.camelotNormal },
    flash = nil,
    -- The c60 fill atlas has transparent margins and round corners that leave gaps on the bigger bar, so a
    -- borderless crop of it is used while the Textures module is off.
    fillTexture = paths.biggerTargetHealthBarCamelotFill,
    -- Forever moves the right text in UpdateHealthBarVisuals, relative to its parent.
    textAnchors =
    {
      healthTextLeft = { "LEFT", 2, 0 },
      healthTextMiddle = { "CENTER", 0, 0 },
      healthTextRight = { "RIGHT", -3, 0 },
      DeadText = { "CENTER", 0, 0 },
      UnconsciousText = { "CENTER", 0, 0 },
    },
  },
}
local client = addonTable.isCamelot and clients.camelot or clients.retail
local clientFlash = client.flash

-- Bar layout of a frame art, anchored to the frame's HealthBarsContainer.
local function createLayout(art, container)
  local width, height = unpack(art.size)
  local x0, y0, x1, y1 = unpack(art.field)
  local containerX, containerY = unpack(client.containerTopLeft)
  -- The frame's TOPLEFT relative to the container's TOPLEFT.
  local frameX, frameY = -width / 2 - containerX, height / 2 - containerY
  -- 0.5 overlap on every side that the mask cuts away.
  local left, top = frameX + x0 / 2 - 0.5, frameY - y0 / 2 + 0.5
  local areaWidth = (x1 - x0) / 2 + 1
  return
  {
    anchor = { "TOPLEFT", container, "TOPLEFT", left, top },
    size = { areaWidth, (y1 - y0) / 2 + 1 },
    mask =
    {
      texture = art.mask,
      topLeft = { frameX - left, frameY - top },
      size = { 256, 64 },
    },
    fillAtlas = client.fillAtlas,
    fillTexture = client.fillTexture,
    predictionFillAtlas = PREDICTION_FILL_ATLAS,
    -- Without the divider: the target frame has none (TargetFrame.xml).
    tempMaxHealthLoss = { fillAtlas = TEMP_MAX_HEALTH_LOSS_ATLAS },
    textAnchors = client.textAnchors,
    -- The texts keep Blizzard's horizontal positions: the field reaches further right, below the portrait ring.
    textInsets = { left = -left, right = left + areaWidth - CONTAINER_WIDTH },
  }
end

-- Atlas names as GetAtlas may return them: in lower case, on Forever possibly as the c60 member that replaces the
-- atlas. Mapped to the atlas name that is set again on restore.
local atlasNames = {}
for atlas in pairs(client.arts) do
  atlasNames[atlas:lower()] = atlas
  atlasNames[(atlas .. "-c60"):lower()] = atlas
end

local function createModule(moduleName, unit, frame)
  local module = addon:NewModule(moduleName)
  Mixin(module, addonTable.hooks)

  local frameTexture = frame.TargetFrameContainer.FrameTexture
  local flash = frame.TargetFrameContainer.Flash
  local container = frame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer
  local powerBar = frame.TargetFrameContent.TargetFrameContentMain.ManaBar

  local replacement
  -- The art that is replaced (nil while Blizzard's bars are shown) and the atlas it replaced.
  local currentArt, replacedAtlas

  -- Created once per art: SetLayout is only called when the art changes.
  local layouts = {}
  local function getLayout(art)
    if not layouts[art] then
      layouts[art] = createLayout(art, container)
    end
    return layouts[art]
  end

  -- Combat safe: called after Blizzard set the art for the current unit.
  local function update()
    local atlas = frameTexture:GetAtlas()
    if atlas and atlas ~= "" then
      atlas = atlasNames[atlas:lower()]
    else
      -- Our texture is still shown (setup while still active, e.g. re-enabled before a delayed teardown).
      atlas = replacedAtlas
    end
    local art = atlas and client.arts[atlas]
    if not art then
      -- Minus mob or unknown art: Blizzard's bars fit it. Tex coords survive SetAtlas.
      currentArt, replacedAtlas = nil, nil
      frameTexture:SetTexCoord(0, 1, 0, 1)
      flash:SetTexCoord(0, 1, 0, 1)
      powerBar:SetAlpha(1)
      replacement:ShowBlizzard()
      return
    end
    replacedAtlas = atlas
    frameTexture:SetTexture(art.texture)
    frameTexture:SetTexCoord(unpack(art.texCoords))
    if clientFlash then
      flash:SetTexture(clientFlash.texture)
      flash:SetTexCoord(unpack(clientFlash.texCoords))
    end
    powerBar:SetAlpha(0) -- hiding it can cause taint
    if art ~= currentArt then
      currentArt = art
      replacement:SetLayout(getLayout(art))
    end
    replacement:ShowReplacement()
  end

  local function restoreDefaultArt()
    if replacedAtlas then
      frameTexture:SetAtlas(replacedAtlas, TextureKitConstants.UseAtlasSize)
      if clientFlash then
        flash:SetAtlas(FLASH_ATLAS, TextureKitConstants.UseAtlasSize)
      end
    end
    frameTexture:SetTexCoord(0, 1, 0, 1)
    flash:SetTexCoord(0, 1, 0, 1)
    currentArt, replacedAtlas = nil, nil
  end

  local function setup()
    -- Can run delayed after combat, the module may have been disabled in the meantime.
    if not module:IsEnabled() then
      return
    end
    replacement = addon:GetReplacementHealthBar(addon:GetUnit(unit))
    -- Follows the geometry of Blizzard's bar, the replacement shows its own.
    replacement:AddBlizzardRegions(container.TempMaxHealthLoss)
    -- Activate needs a layout. The art is checked right after it.
    local art = client.arts[NORMAL_ATLAS]
    currentArt = art
    replacement:SetLayout(getLayout(art))
    replacement:Activate()

    module:HookFunc(frame, "CheckClassification", update)
    module:HookScript(powerBar, "OnShow", function()
      if currentArt then
        powerBar:SetAlpha(0)
      end
    end)
    update()
  end

  local function teardown()
    if module:IsEnabled() or not replacement then
      return
    end
    module:DisableHooks()
    replacement:Deactivate()
    restoreDefaultArt()
    powerBar:SetAlpha(1)
  end

  function module:OnEnable()
    -- The replacement bar is created on and the health texts are moved from protected Blizzard frames.
    if InCombatLockdown() then
      addon:DelayUntilAfterCombat(setup)
      return
    end
    setup()
  end

  -- The hooks stay until the teardown: the replacement is shown until then and has to follow target changes.
  function module:OnDisable()
    if InCombatLockdown() then
      addon:DelayUntilAfterCombat(teardown)
      return
    end
    teardown()
  end
end

createModule("BiggerTargetHealthBar", "target", _G.TargetFrame)
createModule("BiggerFocusHealthBar", "focus", _G.FocusFrame)

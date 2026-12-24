local _, addonTable = ...
addonTable.playerClass = select(2, UnitClass("player"))

addonTable.isCamelot = true

addonTable.texturePaths =
{
  --BiggerHealthBar (Forever uses its own frame art, see Modules\_camelot_\BiggerHealthBar.lua)
  biggerHealthBarFrameTexture = "Interface\\AddOns\\HealthBarColor\\Media\\Textures\\BiggerHealthBar_Camelot_FrameTexture.tga",
  biggerHealthBarFill = "Interface\\AddOns\\HealthBarColor\\Media\\Textures\\BiggerHealthBar_Camelot_HealthBar.tga",
  biggerHealthBarMask ="Interface\\AddOns\\HealthBarColor\\Media\\Textures\\BiggerHealthBar_Camelot_HealthMask.tga",
  biggerHealthBarPredictionFill = "Interface\\AddOns\\HealthBarColor\\Media\\Textures\\BiggerHealthBar_Camelot_PredictionFill.tga",
  --BiggerPetHealthBar
  biggerPetHealthBarFrameTexture = "Interface\\AddOns\\HealthBarColor\\Media\\Textures\\BiggerPetHealthBar_Camelot_FrameTexture.tga",
  biggerPetHealthBarFill = "Interface\\AddOns\\HealthBarColor\\Media\\Textures\\BiggerPetHealthBar_Camelot_HealthBar.tga",
  biggerPetHealthBarMask = "Interface\\AddOns\\HealthBarColor\\Media\\Textures\\BiggerPetHealthBar_Camelot_HealthMask.tga",
  --BiggerTargetHealthBar / BiggerFocusHealthBar (rare targets get the Forever frame as well)
  biggerTargetHealthBarCamelotFrameTexture = "Interface\\AddOns\\HealthBarColor\\Media\\Textures\\BiggerHealthBar_Camelot_TargetFrame.tga",
  biggerTargetHealthBarCamelotMask = "Interface\\AddOns\\HealthBarColor\\Media\\Textures\\BiggerHealthBar_Camelot_TargetFrameMask.tga",
  biggerTargetHealthBarCamelotFill = "Interface\\AddOns\\HealthBarColor\\Media\\Textures\\BiggerHealthBar_Camelot_TargetHealthBar.tga",
  portraitIcon = "Interface\\AddOns\\HealthBarColor\\Media\\Textures\\Icon.tga",
}

addonTable.fontModules =
{
  "Font_player",
  "Font_pet",
  "Font_target",
  "Font_targettarget",
  "Font_focus",
  "Font_focustarget",
  "Font_boss",
  "Font_party",
}

addonTable.globalUnitVariables =
{
  player =
  {
    frame = _G.PlayerFrame,
    healthBar = _G.PlayerFrame.PlayerFrameContent.PlayerFrameContentMain.HealthBarsContainer.HealthBar,
    healthBarMask = _G.PlayerFrame.PlayerFrameContent.PlayerFrameContentMain.HealthBarsContainer.HealthBarMask,
    powerBar = _G.PlayerFrame.PlayerFrameContent.PlayerFrameContentMain.ManaBarArea.ManaBar,
    powerBarMask = _G.PlayerFrame.PlayerFrameContent.PlayerFrameContentMain.ManaBarArea.ManaBar.ManaBarMask,
    nameText = _G.PlayerName,
    healthTextLeft = _G.PlayerFrame.PlayerFrameContent.PlayerFrameContentMain.HealthBarsContainer.LeftText,
    healthTextMiddle = _G.PlayerFrame.PlayerFrameContent.PlayerFrameContentMain.HealthBarsContainer.HealthBarText,
    healthTextRight = _G.PlayerFrame.PlayerFrameContent.PlayerFrameContentMain.HealthBarsContainer.RightText,
    powerBarTextLeft = _G.PlayerFrame.PlayerFrameContent.PlayerFrameContentMain.ManaBarArea.ManaBar.LeftText,
    powerBarTextMiddle = _G.PlayerFrame.PlayerFrameContent.PlayerFrameContentMain.ManaBarArea.ManaBar.ManaBarText,
    powerBarTextRight = _G.PlayerFrame.PlayerFrameContent.PlayerFrameContentMain.ManaBarArea.ManaBar.RightText,
    -- Forever has no Monks (and no MonkStaggerBar), only AlternatePowerBar.
    alternatePowerBar = _G.AlternatePowerBar,
    alternatePowerBarTextLeft = _G.AlternatePowerBar.LeftText,
    alternatePowerBarTextMiddle = _G.AlternatePowerBarText,
    alternatePowerBarTextRight = _G.AlternatePowerBar.RightText,
    frameTexture = _G.PlayerFrame.PlayerFrameContainer.FrameTexture,
    tiledFillOverlay = _G.PlayerFrame.PlayerFrameContent.PlayerFrameContentMain.HealthBarsContainer.HealthBar.TotalAbsorbBar.TiledFillOverlay,
    overAbsorbGlow = _G.PlayerFrame.PlayerFrameContent.PlayerFrameContentMain.HealthBarsContainer.HealthBar.OverAbsorbGlow,
  },
  target =
  {
    frame = _G.TargetFrame,
    healthBar = _G.TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBar,
    healthBarMask = _G.TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBarMask,
    powerBar = _G.TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar,
    powerBarMask = _G.TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.ManaBarMask,
    nameText = _G.TargetFrame.TargetFrameContent.TargetFrameContentMain.Name,
    healthTextLeft = _G.TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.LeftText,
    healthTextMiddle = _G.TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBarText,
    healthTextRight = _G.TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.RightText,
    powerBarTextLeft = _G.TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.LeftText,
    powerBarTextMiddle = _G.TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.ManaBarText,
    powerBarTextRight = _G.TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.RightText,
    glowTexture = _G.TargetFrame.TargetFrameContent.TargetFrameContentMain.ReputationColor,
    frameTexture = _G.TargetFrame.TargetFrameContainer.FrameTexture,
    tiledFillOverlay = _G.TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBar.TotalAbsorbBar.TiledFillOverlay,
    overAbsorbGlow = _G.TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBar.OverAbsorbGlow,
  },
  focus =
  {
    frame = _G.FocusFrame,
    healthBar = _G.FocusFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBar,
    healthBarMask = _G.FocusFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBarMask,
    powerBar = _G.FocusFrame.TargetFrameContent.TargetFrameContentMain.ManaBar,
    powerBarMask = _G.FocusFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.ManaBarMask,
    nameText = _G.FocusFrame.TargetFrameContent.TargetFrameContentMain.Name,
    healthTextLeft = _G.FocusFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.LeftText,
    healthTextMiddle = _G.FocusFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBarText,
    healthTextRight = _G.FocusFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.RightText,
    powerBarTextLeft = _G.FocusFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.LeftText,
    powerBarTextMiddle = _G.FocusFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.ManaBarText,
    powerBarTextRight = _G.FocusFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.RightText,
    glowTexture = _G.FocusFrame.TargetFrameContent.TargetFrameContentMain.ReputationColor,
    frameTexture = _G.FocusFrame.TargetFrameContainer.FrameTexture,
    tiledFillOverlay = _G.FocusFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBar.TotalAbsorbBar.TiledFillOverlay,
    overAbsorbGlow = _G.FocusFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBar.OverAbsorbGlow,
  },
  targettarget =
  {
    frame = _G.TargetFrameToT,
    healthBar = _G.TargetFrameToT.HealthBar,
    powerBar = _G.TargetFrameToT.ManaBar,
    powerBarMask = _G.TargetFrameToT.ManaBar.ManaBarMask,
    nameText = _G.TargetFrameToT.name,
    frameTexture = _G.TargetFrameToT.FrameTexture,
  },
  focustarget =
  {
    frame = _G.FocusFrameToT,
    healthBar = _G.FocusFrameToT.HealthBar,
    powerBar = _G.FocusFrameToT.ManaBar,
    powerBarMask = _G.FocusFrameToT.ManaBar.ManaBarMask,
    nameText = _G.FocusFrameToT.name,
    frameTexture = _G.FocusFrameToT.FrameTexture,
  },
  pet =
  {
    frame = _G.PetFrame,
    healthBar = _G.PetFrameHealthBar,
    powerBar = _G.PetFrameManaBar,
    powerBarMask = _G.PetFrameManaBarMask,
    nameText = _G.PetName,
    healthTextLeft = _G.PetFrameHealthBarTextLeft,
    healthTextMiddle = _G.PetFrameHealthBarText,
    healthTextRight = _G.PetFrameHealthBarTextRight,
    powerBarTextLeft = _G.PetFrameManaBarTextLeft,
    powerBarTextMiddle = _G.PetFrameManaBarText,
    powerBarTextRight = _G.PetFrameManaBarTextRight,
    frameTexture = _G.PetFrameTexture
  },
  boss1 =
  {
    frame = _G.Boss1TargetFrame,
    healthBar = _G.Boss1TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBar,
    healthBarMask = _G.Boss1TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBarMask,
    powerBar = _G.Boss1TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar,
    powerBarMask = _G.Boss1TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.ManaBarMask,
    nameText = _G.Boss1TargetFrame.TargetFrameContent.TargetFrameContentMain.Name,
    healthTextLeft = _G.Boss1TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.LeftText,
    healthTextMiddle = _G.Boss1TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBarText,
    healthTextRight = _G.Boss1TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.RightText,
    powerBarTextLeft = _G.Boss1TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.LeftText,
    powerBarTextMiddle = _G.Boss1TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.ManaBarText,
    powerBarTextRight = _G.Boss1TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.RightText,
    frameTexture = _G.Boss1TargetFrame.TargetFrameContainer.FrameTexture,
  },
  boss2 =
  {
    frame = _G.Boss2TargetFrame,
    healthBar = _G.Boss2TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBar,
    healthBarMask = _G.Boss2TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBarMask,
    powerBar = _G.Boss2TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar,
    powerBarMask = _G.Boss2TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.ManaBarMask,
    nameText = _G.Boss2TargetFrame.TargetFrameContent.TargetFrameContentMain.Name,
    healthTextLeft = _G.Boss2TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.LeftText,
    healthTextMiddle = _G.Boss2TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBarText,
    healthTextRight = _G.Boss2TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.RightText,
    powerBarTextLeft = _G.Boss2TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.LeftText,
    powerBarTextMiddle = _G.Boss2TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.ManaBarText,
    powerBarTextRight = _G.Boss2TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.RightText,
    frameTexture = _G.Boss2TargetFrame.TargetFrameContainer.FrameTexture,
  },
  boss3 =
  {
    frame = _G.Boss3TargetFrame,
    healthBar = _G.Boss3TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBar,
    healthBarMask = _G.Boss3TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBarMask,
    powerBar = _G.Boss3TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar,
    powerBarMask = _G.Boss3TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.ManaBarMask,
    nameText = _G.Boss3TargetFrame.TargetFrameContent.TargetFrameContentMain.Name,
    healthTextLeft = _G.Boss3TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.LeftText,
    healthTextMiddle = _G.Boss3TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBarText,
    healthTextRight = _G.Boss3TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.RightText,
    powerBarTextLeft = _G.Boss3TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.LeftText,
    powerBarTextMiddle = _G.Boss3TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.ManaBarText,
    powerBarTextRight = _G.Boss3TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.RightText,
    frameTexture = _G.Boss3TargetFrame.TargetFrameContainer.FrameTexture,
  },
  boss4 =
  {
    frame = _G.Boss4TargetFrame,
    healthBar = _G.Boss4TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBar,
    healthBarMask = _G.Boss4TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBarMask,
    powerBar = _G.Boss4TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar,
    powerBarMask = _G.Boss4TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.ManaBarMask,
    nameText = _G.Boss4TargetFrame.TargetFrameContent.TargetFrameContentMain.Name,
    healthTextLeft = _G.Boss4TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.LeftText,
    healthTextMiddle = _G.Boss4TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBarText,
    healthTextRight = _G.Boss4TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.RightText,
    powerBarTextLeft = _G.Boss4TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.LeftText,
    powerBarTextMiddle = _G.Boss4TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.ManaBarText,
    powerBarTextRight = _G.Boss4TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.RightText,
    frameTexture = _G.Boss4TargetFrame.TargetFrameContainer.FrameTexture,
  },
  boss5 =
  {
    frame = _G.Boss5TargetFrame,
    healthBar = _G.Boss5TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBar,
    healthBarMask = _G.Boss5TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBarMask,
    powerBar = _G.Boss5TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar,
    powerBarMask = _G.Boss5TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.ManaBarMask,
    nameText = _G.Boss5TargetFrame.TargetFrameContent.TargetFrameContentMain.Name,
    healthTextLeft = _G.Boss5TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.LeftText,
    healthTextMiddle = _G.Boss5TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.HealthBarText,
    healthTextRight = _G.Boss5TargetFrame.TargetFrameContent.TargetFrameContentMain.HealthBarsContainer.RightText,
    powerBarTextLeft = _G.Boss5TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.LeftText,
    powerBarTextMiddle = _G.Boss5TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.ManaBarText,
    powerBarTextRight = _G.Boss5TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar.RightText,
    frameTexture = _G.Boss5TargetFrame.TargetFrameContainer.FrameTexture,
  },
  -- The party units are defined in Prototypes\PartyUnit.lua.
}

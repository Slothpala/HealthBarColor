local _, addonTable = ...
local addon = addonTable.addon

--[[
  colorStart / colorEnd are used for Statusbar gradients while color is used when a gradient is not possible.
  Commented variables are expected to be added to a unit immediately after NewUnit() is called.
]]
local hbc_unit =
{
  UnitId = "player",
  isPlayer = true,
  class = "PRIEST",
  -- ColorMixin with secret RGB values, only set while class is false because the token is secret.
  ---@type ColorMixin|false
  secretClassColor = false,
  powerToken = "MANA",
  --healthBar
  --healthBarTexture
  --powerBar
  --powerBarMask
  --powerBarTexture
  --nameText
  --healthTextLeft
  --healthTextMiddle
  --healthTextRight
  --powerBarTextLeft
  --powerBarTextMiddle
  --powerBarTextRight
  --frame
  healthBarPreparedForColoring = false,
}
hbc_unit.metatable = { __index = hbc_unit }
addonTable.unitPrototype = hbc_unit

-- UnitSelectionType to reactionColors key. Blizzard uses the same types for the name background of the target frame.
local selectionTypes =
{
  [0] = "Hostile",
  [1] = "Unfriendly",
  [2] = "Neutral",
  [3] = "Friendly",
}

-- UnitReaction can differ from the color of the name background, so it is only used for players.
local function getReaction(unitId, isPlayer)
  if not isPlayer then
    local reaction = selectionTypes[UnitSelectionType(unitId)]
    if reaction then
      return reaction
    elseif UnitPlayerControlled(unitId) then
      return "PlayerPet"
    end
  end
  local reaction = UnitReaction("player", unitId)
  if reaction == 2 then
    return "Hostile"
  elseif reaction == 4 then
    return "Neutral"
  end
  return "Friendly"
end

-- prototype is optional, e.g. addonTable.partyUnitPrototype.
function addon:NewUnit(prototype)
  local unit = setmetatable({}, (prototype or hbc_unit).metatable)
  unit.updateFullCallbacks = {}
  unit.updateHealthCallbacks = {}
  unit.updatePowerCallbacks = {}
  return unit
end

--Fetch all the data the addon needs to know about a unit always called before hbc_unit:Update()
function hbc_unit:GetUnitDataFull()
  self.isPlayer = UnitIsPlayer(self.UnitId) or UnitInPartyIsAI(self.UnitId)
  local class
  if self.isPlayer then
    class = select(2, UnitClass(self.UnitId))
  end
  -- 12.1: UnitClass returns a secret string when the unit's identity is secret.
  -- Check for a secret first: a secret token must not be compared, tested or used as a table key, so the class
  -- is only kept when it is safe to index the color tables with it. For a secret token the unit
  -- keeps Blizzard's class color instead (secretClassColor, see addon:GetSecretClassColor).
  -- false instead of nil, otherwise the metatable's default class would be read back.
  if issecretvalue(class) then
    self.class = false
    self.secretClassColor = addon:GetSecretClassColor(class)
  else
    self.class = class or false
    self.secretClassColor = false
  end
  self.reaction = getReaction(self.UnitId, self.isPlayer)
  self:GetUnitPowerData(true)
  self:GetUnitHealthData()
end

function hbc_unit:GetUnitPowerData(isFullUpdate)
  --powerColor
  local powerToken = select(2, UnitPowerType(self.UnitId)) or "MANA"
  if self.powerToken == powerToken and not isFullUpdate then
    return true
  end
  self.powerToken = powerToken
end

--The Update function is called when a unit needs a full update, e.g. target changed / focus changed.
--Callbacks are added directly to the hbc_unit by accessing its callback table with ["key"] = callback.
function hbc_unit:FullUpdate()
  self:GetUnitDataFull()
  for _, callback in next, self.updateFullCallbacks do
    callback()
  end
  -- @TODO Change it so that all updatePowerCallbacks are also in updateFullCallbacks and remove.
  for _, callback in next, self.updatePowerCallbacks do
    callback()
  end
end

function hbc_unit:GetUnitHealthData()
  self.maxHealth = UnitHealthMax(self.UnitId) -- secretvalue
  self.missingHealth = UnitHealthMissing(self.UnitId) -- secretvalue
end

function hbc_unit:HealthUpdate()
  self:GetUnitHealthData()
  for _, callback in next, self.updateHealthCallbacks do
    callback()
  end
end

-- Called on every health change, nil removes the callback. UNIT_HEALTH is only registered while it is needed.
function hbc_unit:SetHealthCallback(key, callback)
  self.updateHealthCallbacks[key] = callback
  if next(self.updateHealthCallbacks) then
    self.eventFrame:RegisterUnitEvent("UNIT_HEALTH", self.eventUnitId)
  else
    self.eventFrame:UnregisterEvent("UNIT_HEALTH")
  end
end

function hbc_unit:PowerUpdate()
  local skip = self:GetUnitPowerData()
  if skip then
    return
  end
  for _, callback in next, self.updatePowerCallbacks do
    callback()
  end
end

--[[
  The below functions are convenience functions to reduce code in the modules and being able to quickly
  adapt to changes made by Blizzard.
]]
function hbc_unit:PrepareHealthBarTexture()
  if not self.overAbsorbGlow and not self.tiledFillOverlay then
    return
  end
  local layer, sublayer = self.healthBarTexture:GetDrawLayer()
  local overlaySublayer = sublayer + 1
  if self.overAbsorbGlow then
    self.overAbsorbGlow:SetDrawLayer(layer, overlaySublayer)
  end
  if self.tiledFillOverlay then
    self.tiledFillOverlay:SetDrawLayer(layer, overlaySublayer)
  end
end

function hbc_unit:PrepareHealthBarForColoring()
  self.healthBar:SetStatusBarDesaturated(true)
  self:PrepareHealthBarTexture()
  self.healthBarPreparedForColoring = true
end

function hbc_unit:RestoreHealthBarToDefault()
  self.healthBarTexture:SetDesaturation(0)
  self.healthBar:SetStatusBarColor(1, 1, 1)
  self.healthBarPreparedForColoring = false
end

-- Blizzard's health bar, also while a ReplacementHealthBar is the unit's healthBar.
function hbc_unit:GetBlizzardHealthBar()
  local replacement = self.replacementHealthBar
  return replacement and replacement.blizzardBar or self.healthBar
end

function hbc_unit:SetHealthBarToCustomColor(startColor, endColor)
  if not self.healthBarPreparedForColoring then
    self:PrepareHealthBarForColoring()
  end
  self.healthBarTexture:SetGradient("HORIZONTAL", startColor, endColor)
end

function hbc_unit:SetHealthBarToClassColor()
  if not self.class and not self.secretClassColor then
    self:SetHealthBarToReactionColor()
    return
  end
  if not self.healthBarPreparedForColoring then
    self:PrepareHealthBarForColoring()
  end
  if self.class then
    self.healthBarTexture:SetGradient("HORIZONTAL", addonTable.colorMixins.classColors[self.class].classColorStart, addonTable.colorMixins.classColors[self.class].classColorEnd)
  else
    -- SetGradient refuses secret colors, so a secret class gets a flat bar.
    self.healthBarTexture:SetVertexColor(self.secretClassColor:GetRGB())
  end
end

function hbc_unit:SetHealthBarToReactionColor()
  if not self.healthBarPreparedForColoring then
    self:PrepareHealthBarForColoring()
  end
  self.healthBarTexture:SetGradient("HORIZONTAL", addonTable.colorMixins.reactionColors[self.reaction].reactionColorStart, addonTable.colorMixins.reactionColors[self.reaction].reactionColorEnd)
end

function hbc_unit:SetHealthBarToHealthValueColor()
  if not self.healthBarPreparedForColoring then
    self:PrepareHealthBarForColoring()
  end
  local color = UnitHealthPercent(self.UnitId, true, addonTable.healthColorCurve)
  self.healthBarTexture:SetVertexColor(color:GetRGB())
end

--[[
  Returns the function that colors the health bar and whether it has to be called on every health change.
  colorModes extended:
  1 = class/reaction
  2 = reaction
  3 = class/custom
  4 = custom
  5 = class/blizzard green (has no effect when also playing with custom textures and will then just default to 0,1,0)
  6 = blizzard green (has no effect when also playing with custom textures and will then just default to 0,1,0)
  7 = Health Value
]]
function hbc_unit:GetExtendedHealthBarColorUpdate(settings)
  local colorMode = settings.colorMode
  if colorMode == 1 then
    return function()
      if self.isPlayer then
        self:SetHealthBarToClassColor()
      else
        self:SetHealthBarToReactionColor()
      end
    end, false
  elseif colorMode == 2 then
    return function()
      self:SetHealthBarToReactionColor()
    end, false
  elseif colorMode == 3 or colorMode == 4 then
    local startColor = CreateColor(settings.customColorStart.r, settings.customColorStart.g, settings.customColorStart.b, settings.customColorStart.a)
    local endColor = CreateColor(settings.customColorEnd.r, settings.customColorEnd.g, settings.customColorEnd.b, settings.customColorEnd.a)
    return function()
      if colorMode == 3 and self.isPlayer then
        self:SetHealthBarToClassColor()
      else
        self:SetHealthBarToCustomColor(startColor, endColor)
      end
    end, false
  elseif colorMode == 5 or colorMode == 6 then
    return function()
      if colorMode == 5 and self.isPlayer then
        self:SetHealthBarToClassColor()
      else
        self:RestoreHealthBarToDefault()
      end
    end, false
  end
  -- 7
  return function()
    self:SetHealthBarToHealthValueColor()
  end, true
end

function hbc_unit:SetPowerBarColor()
  if addonTable.colorMixins.powerColors[self.powerToken] then
    self.powerBarTexture:SetGradient("HORIZONTAL", addonTable.colorMixins.powerColors[self.powerToken].powerColorStart, addonTable.colorMixins.powerColors[self.powerToken].powerColorEnd)
  else
    self.powerBarTexture:SetGradient("HORIZONTAL", addonTable.colorMixins.powerColors["MANA"].powerColorStart, addonTable.colorMixins.powerColors["MANA"].powerColorEnd)
  end
end

--Path to a texture.
function hbc_unit:SetHealthBarTexture(path)
  self.healthBar:SetStatusBarTexture(path)
  self:PrepareHealthBarTexture()
end

-- Called when the Textures module gives the health bar back to Blizzard's texture.
function hbc_unit:OnHealthBarTextureRemoved()
end

--Path to a texture.
function hbc_unit:SetPowerBarTexture(path)
  self.powerBar:SetStatusBarTexture(path)
end

-- Class color for texts and the glow. The values are secret when the class token is secret.
-- Only call when unit.class or unit.secretClassColor is set.
local function get_class_color_rgba(unit)
  if unit.class then
    local color = addonTable.classColors[unit.class].classColor
    return color.r, color.g, color.b, color.a
  end
  local r, g, b = unit.secretClassColor:GetRGB()
  return r, g, b, 1
end

--[[
  Name Text
  ]]

-- Returns whether the font was applied.
function hbc_unit:SetNameFont(font, fontSize, outlinemode)
  return self.nameText:SetFont(font, fontSize, addon:NormalizeFontFlags(outlinemode))
end

function hbc_unit:SetNameToClassColor()
  if not self.class and not self.secretClassColor then
    self:SetNameToReactionColor()
    return
  end
  self.nameText:SetTextColor(get_class_color_rgba(self))
end

function hbc_unit:SetNameToReactionColor()
  local color = addonTable.reactionColors[self.reaction].reactionColor
  self.nameText:SetTextColor(color.r, color.g, color.b, color.a)
end

function hbc_unit:SetNameToCustomColor(color)
  self.nameText:SetTextColor(color.r, color.g, color.b, color.a)
end

local function set_texts_font(left, middle, right, font, fontSize, flags)
  if left then
    left:SetFont(font, fontSize, flags)
  end
  if middle then
    middle:SetFont(font, fontSize, flags)
  end
  if right then
    right:SetFont(font, fontSize, flags)
  end
end

local function set_texts_color(left, middle, right, r, g, b, a)
  if left then
    left:SetTextColor(r, g, b, a)
  end
  if middle then
    middle:SetTextColor(r, g, b, a)
  end
  if right then
    right:SetTextColor(r, g, b, a)
  end
end

--[[
  Health Text
  ]]

function hbc_unit:SetHealthTextFont(font, fontSize, outlinemode)
  set_texts_font(self.healthTextLeft, self.healthTextMiddle, self.healthTextRight, font, fontSize, addon:NormalizeFontFlags(outlinemode))
end

function hbc_unit:SetHealthTextToClassColor()
  if not self.class and not self.secretClassColor then
    self:SetHealthTextToReactionColor()
    return
  end
  local r, g, b, a = get_class_color_rgba(self)
  set_texts_color(self.healthTextLeft, self.healthTextMiddle, self.healthTextRight, r, g, b, a)
end

function hbc_unit:SetHealthTextToReactionColor()
  local color = addonTable.reactionColors[self.reaction].reactionColor
  set_texts_color(self.healthTextLeft, self.healthTextMiddle, self.healthTextRight, color.r, color.g, color.b, color.a)
end

function hbc_unit:SetHealthTextToCustomColor(color)
  set_texts_color(self.healthTextLeft, self.healthTextMiddle, self.healthTextRight, color.r, color.g, color.b, color.a)
end

--[[
  Power Text
  ]]

function hbc_unit:SetPowerTextFont(font, fontSize, outlinemode)
  set_texts_font(self.powerBarTextLeft, self.powerBarTextMiddle, self.powerBarTextRight, font, fontSize, addon:NormalizeFontFlags(outlinemode))
end

-- Same fallback as SetPowerBarColor: not every power type has an addon color (e.g. vehicles with FUEL or AMMOSLOT).
local function get_power_color(powerToken)
  return (addonTable.powerColors[powerToken] or addonTable.powerColors["MANA"]).powerColor
end

function hbc_unit:SetPowerTextToPowerColor()
  local color = get_power_color(self.powerToken)
  set_texts_color(self.powerBarTextLeft, self.powerBarTextMiddle, self.powerBarTextRight, color.r, color.g, color.b, color.a)
end

function hbc_unit:SetPowerTextToCustomColor(color)
  set_texts_color(self.powerBarTextLeft, self.powerBarTextMiddle, self.powerBarTextRight, color.r, color.g, color.b, color.a)
end

--[[
  Alternate Power Text
  This currently only affects the PlayerFrame
  ]]

function hbc_unit:SetAlternatePowerTextFont(font, fontSize, outlinemode)
  set_texts_font(self.alternatePowerBarTextLeft, self.alternatePowerBarTextMiddle, self.alternatePowerBarTextRight, font, fontSize, addon:NormalizeFontFlags(outlinemode))
end

-- Color of the power that the alternate power bar shows.
function hbc_unit:GetAlternatePowerColor()
  -- Only set by MonkStaggerBar: Blizzard's color for the current stagger level (green, yellow, red).
  local staggerColor = self.alternatePowerBar.overrideArtInfo
  if staggerColor then
    return staggerColor
  end
  return get_power_color(self.alternatePowerBar.powerName)
end

function hbc_unit:SetAlternatePowerTextToCustomColor(color)
  set_texts_color(self.alternatePowerBarTextLeft, self.alternatePowerBarTextMiddle, self.alternatePowerBarTextRight, color.r, color.g, color.b, color.a)
end

--Glow
function hbc_unit:SetGlowToClassColor()
  if not self.class and not self.secretClassColor then
    self:SetGlowToReactionColor()
    return
  end
  self.glowTexture:SetVertexColor(get_class_color_rgba(self))
end

function hbc_unit:SetGlowToReactionColor()
  local color = addonTable.reactionColors[self.reaction].reactionColor
  self.glowTexture:SetVertexColor(color.r, color.g, color.b, color.a)
end

function hbc_unit:SetGlowToCustomColor(color)
  self.glowTexture:SetVertexColor(color.r, color.g, color.b, color.a)
end

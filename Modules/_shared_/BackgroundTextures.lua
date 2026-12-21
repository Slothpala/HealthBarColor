local _, addonTable = ...
local addon = addonTable.addon

local module = addon:NewModule("BackgroundTextures")
local Media = LibStub("LibSharedMedia-3.0")

-- The third bar of the player frame, at most one of them is shown. Forever only has AlternatePowerBar, the others are nil.
local alternatePowerBars = {}
for _, name in ipairs({ "AlternatePowerBar", "MonkStaggerBar", "EvokerEbonMightBar", "DemonHunterSoulFragmentsBar" }) do
  if _G[name] then
    table.insert(alternatePowerBars, _G[name])
  end
end
local alternatePowerBarBackgrounds = {}

-- Creates the background on first use, returns it to be kept for the next call.
local function showBackground(background, bar, mask, pathToTexture, color)
  if not background then
    background = CreateFrame("Frame", nil, bar)
    background.texture = background:CreateTexture()
    background.texture:SetAllPoints(background)
  end
  -- healthBar is swapped while a ReplacementHealthBar is active, the background moves to the current one.
  background:SetParent(bar)
  --Setting the frame strata like this is important so that the background texture is not placed behind the semi-transparent background of the unit frame.
  background:SetFrameStrata(bar:GetFrameStrata())
  background:SetFrameLevel(bar:GetFrameLevel()-1)
  background:ClearAllPoints()
  background:SetAllPoints(bar)
  if background.mask ~= mask then
    if background.mask then
      background.texture:RemoveMaskTexture(background.mask)
    end
    if mask then
      background.texture:AddMaskTexture(mask)
    end
    background.mask = mask
  end
  background.texture:SetTexture(pathToTexture)
  background.texture:SetVertexColor(color.r, color.g, color.b, color.a)
  background:Show()
  return background
end

function module:OnEnable()
  local dbObj = CopyTable(addon.db.profile.BackgroundTextures)
  local pathToTexture = Media:Fetch("statusbar", dbObj.texture)
  local color = dbObj.color
  local hbc_units = addon:GetAllUnits()
  for _, hbc_unit in pairs(hbc_units) do
    hbc_unit.healthBarBackground = showBackground(hbc_unit.healthBarBackground, hbc_unit.healthBar, hbc_unit.healthBarMask, pathToTexture, color)
    -- Hidden together with the power bar, e.g. by the BiggerHealthBar modules (alpha 0).
    hbc_unit.powerBarBackground = showBackground(hbc_unit.powerBarBackground, hbc_unit.powerBar, hbc_unit.powerBarMask, pathToTexture, color)
  end
  for _, bar in ipairs(alternatePowerBars) do
    alternatePowerBarBackgrounds[bar] = showBackground(alternatePowerBarBackgrounds[bar], bar, bar.PowerBarMask, pathToTexture, color)
  end
  --TODO hook into player frame to art/vehicle to update the size of the background texture
end

function module:OnDisable()
  local hbc_units = addon:GetAllUnits()
  for _, hbc_unit in pairs(hbc_units) do
    if hbc_unit.healthBarBackground then
      hbc_unit.healthBarBackground:Hide()
      hbc_unit.powerBarBackground:Hide()
    end
  end
  for _, background in pairs(alternatePowerBarBackgrounds) do
    background:Hide()
  end
end

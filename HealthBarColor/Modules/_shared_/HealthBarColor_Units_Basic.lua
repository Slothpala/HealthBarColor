--[[
  colorModes basic:
  1 = class
  2 = blizzard green (has no effect when also playing with custom textures and will then just default to 0,1,0)
  3 = custom
  4 = Health Value
  5 = reaction (boss only)
  The global settings use the extended color modes, see hbc_unit:GetExtendedHealthBarColorUpdate.
]]
local _, addonTable = ...

local function getColorUpdate(hbc_unit, settings)
  local colorMode = settings.colorMode
  if colorMode == 1 then
    local classColors = addonTable.colorMixins.classColors[addonTable.playerClass]
    return function()
      hbc_unit:SetHealthBarToCustomColor(classColors.classColorStart, classColors.classColorEnd)
    end, false
  elseif colorMode == 2 then
    return function()
      hbc_unit:RestoreHealthBarToDefault()
    end, false
  elseif colorMode == 3 then
    local startColor = CreateColor(settings.customColorStart.r, settings.customColorStart.g, settings.customColorStart.b, settings.customColorStart.a)
    local endColor = CreateColor(settings.customColorEnd.r, settings.customColorEnd.g, settings.customColorEnd.b, settings.customColorEnd.a)
    return function()
      hbc_unit:SetHealthBarToCustomColor(startColor, endColor)
    end, false
  elseif colorMode == 5 then
    return function()
      hbc_unit:SetHealthBarToReactionColor()
    end, false
  end
  -- 4
  return function()
    hbc_unit:SetHealthBarToHealthValueColor()
  end, true
end

for _, settingsName in ipairs({"player", "pet", "boss"}) do
  addonTable.newHealthBarModule(settingsName, getColorUpdate)
end

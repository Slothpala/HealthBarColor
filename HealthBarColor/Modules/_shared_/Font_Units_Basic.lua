--[[
  Fonts:
    name/health colorModes basic:
    1 = class
    2 = custom
    The global settings use the extended color modes, see fontModule:ApplyExtendedTextColor.
    alternate power
    1 = custom
    2 = power
]]
local _, addonTable = ...
local addon = addonTable.addon
local Media = LibStub("LibSharedMedia-3.0")

for _, settingsName in ipairs({"player", "pet", "boss"}) do
  local module = addon:NewModule("Font_" .. settingsName)
  Mixin(module, addonTable.hooks, addonTable.fontModule)

  function module:OnEnable()
    local settings, isGlobal = addon:GetFontSettings(settingsName)
    local dbObj = CopyTable(settings)
    for _, hbc_unit in ipairs(addon:GetUnitsBySettingsName(settingsName)) do
      self:ApplySettings(hbc_unit, dbObj, isGlobal)
    end
  end

  function module:ApplySettings(hbc_unit, dbObj, isGlobal)
    local classColor = addonTable.classColors[addonTable.playerClass].classColor
    --Name
    local success = self:ApplyFont(hbc_unit, dbObj, "name")
    if settingsName == "player" then
      --[[
        --TODO check from time to time if still needed.
        Hacky method to fix a problem where the _G.PlayerName would simply ignore SetFont on first game start (before reloading or logging in on another character), even on repeat calls.
      ]]
      local i = 0
      while ( not success ) and ( i < 10 ) do
        i = i + 1
        success = hbc_unit:SetNameFont(Media:Fetch("font", ""), dbObj.nameFontSize, addon:ConvertDbNumberToOutlinemode(dbObj.nameFontOutlineMode))
      end
    end
    if isGlobal then
      self:ApplyExtendedTextColor(hbc_unit, "name", dbObj.colorModeName, dbObj.customColorName)
    else
      hbc_unit:SetNameToCustomColor(dbObj.colorModeName == 1 and classColor or dbObj.customColorName)
    end
    --Health
    self:ApplyFont(hbc_unit, dbObj, "health")
    if isGlobal then
      self:ApplyExtendedTextColor(hbc_unit, "health", dbObj.colorModeHealth, dbObj.customColorHealth)
    else
      hbc_unit:SetHealthTextToCustomColor(dbObj.colorModeHealth == 1 and classColor or dbObj.customColorHealth)
    end
    --Power
    self:ApplyFont(hbc_unit, dbObj, "power")
    self:ApplyPowerTextColor(hbc_unit, dbObj)
    --Alternate Power
    if settingsName == "player" then
      -- Only the player has this text, so its size and color are never global.
      local playerSettings = CopyTable(addon.db.profile["Font_player"])
      dbObj.alternatePowerFontSize = playerSettings.alternatePowerFontSize
      dbObj.colorModeAlternatePower = playerSettings.colorModeAlternatePower
      dbObj.customColorAlternatePower = playerSettings.customColorAlternatePower
      self:ApplyFont(hbc_unit, dbObj, "alternatePower")
      self:ApplyAlternatePowerTextColor(hbc_unit, dbObj)
    end
  end

  function module:ApplyAlternatePowerTextColor(hbc_unit, dbObj)
    if dbObj.colorModeAlternatePower == 1 then
      hbc_unit:SetAlternatePowerTextToCustomColor(dbObj.customColorAlternatePower)
      return
    end
    local currentColor
    local function update_alternate_power_font_color()
      local color = hbc_unit:GetAlternatePowerColor()
      -- MonkStaggerBar calls UpdateArt on every frame.
      if color ~= currentColor then
        currentColor = color
        hbc_unit:SetAlternatePowerTextToCustomColor(color)
      end
    end
    self:HookFunc(hbc_unit.alternatePowerBar, "UpdateArt", update_alternate_power_font_color)
    update_alternate_power_font_color()
  end

  function module:OnDisable()
    self:DisableHooks()
    for _, hbc_unit in ipairs(addon:GetUnitsBySettingsName(settingsName)) do
      self:RestoreDefaults(hbc_unit)
    end
  end
end

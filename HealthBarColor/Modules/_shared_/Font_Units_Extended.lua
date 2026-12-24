-- The color modes are listed at fontModule:ApplyExtendedTextColor.
local _, addonTable = ...
local addon = addonTable.addon

-- These units only have a name text.
local nameOnly =
{
  targettarget = true,
  focustarget = true,
}

for _, settingsName in ipairs({"target", "targettarget", "focus", "focustarget", "party"}) do
  local module = addon:NewModule("Font_" .. settingsName)
  Mixin(module, addonTable.fontModule)

  function module:OnEnable()
    local dbObj = CopyTable((addon:GetFontSettings(settingsName)))
    for _, hbc_unit in ipairs(addon:GetUnitsBySettingsName(settingsName)) do
      --Name
      self:ApplyFont(hbc_unit, dbObj, "name")
      self:ApplyExtendedTextColor(hbc_unit, "name", dbObj.colorModeName, dbObj.customColorName)
      if not nameOnly[settingsName] then
        --Health
        self:ApplyFont(hbc_unit, dbObj, "health")
        self:ApplyExtendedTextColor(hbc_unit, "health", dbObj.colorModeHealth, dbObj.customColorHealth)
        --Power
        self:ApplyFont(hbc_unit, dbObj, "power")
        self:ApplyPowerTextColor(hbc_unit, dbObj)
      end
    end
  end

  function module:OnDisable()
    for _, hbc_unit in ipairs(addon:GetUnitsBySettingsName(settingsName)) do
      self:RestoreDefaults(hbc_unit)
    end
  end
end

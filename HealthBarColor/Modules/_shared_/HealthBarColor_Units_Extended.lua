-- The color modes are listed at hbc_unit:GetExtendedHealthBarColorUpdate.
local _, addonTable = ...
local addon = addonTable.addon

local units = {"target", "targettarget", "focus", "focustarget"}

for _, unit in pairs(units) do
  local module = addon:NewModule("HealthBarColor_" .. unit)
  function module:OnEnable()
    local dbObj = CopyTable((addon:GetHealthBarSettings(unit)))
    local hbc_unit = addon:GetUnit(unit)
    local update, needsHealthUpdates = hbc_unit:GetExtendedHealthBarColorUpdate(dbObj)
    hbc_unit.updateFullCallbacks["update_health_bar_color"] = update
    if needsHealthUpdates then
      hbc_unit.updateHealthCallbacks["update_health_bar_color"] = update
      hbc_unit.eventFrame:RegisterUnitEvent("UNIT_HEALTH", hbc_unit.UnitId)
    end
    if addon:IsModuleEnabled("Textures") and not addonTable.skipTexturesReload then
      addon:ReloadModule("Textures") --Textures will call update_health_bar_color
    else
      hbc_unit.updateFullCallbacks["update_health_bar_color"]()
    end
  end

  function module:OnDisable()
    local hbc_unit = addon:GetUnit(unit)
    hbc_unit.updateFullCallbacks["update_health_bar_color"] = function () end
    hbc_unit.updateHealthCallbacks["update_health_bar_color"] = nil
    hbc_unit:RestoreHealthBarToDefault()
  end
end

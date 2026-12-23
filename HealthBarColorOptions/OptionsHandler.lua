--[[
  The get / set methods of the AceConfig options tables.
  Options are nested like the db: info[#info-1] is the name of the module, info[#info] the key of the setting.
]]
local _, addonTable = ...
local addon = addonTable.addon

local handler = {}
addonTable.optionsHandler = handler

function handler:SetModuleStatus(info, value)
  addon:SetModuleEnabled(info[#info], value)
end

function handler:GetModuleStatus(info)
  return addon:IsModuleEnabled(info[#info])
end

function handler:SetStatus(info, value)
  addon.db.profile[info[#info-1]][info[#info]] = value
  addon:ReloadModule(info[#info-1])
end

function handler:GetStatus(info)
  return addon.db.profile[info[#info-1]][info[#info]]
end

-- moduleName and key are only needed if the option is not nested like the db.
function handler:GetColor(info, moduleName, key)
  moduleName = moduleName or info[#info-1]
  key = key or info[#info]
  local color = addon.db.profile[moduleName][key]
  return color.r, color.g, color.b, color.a
end

function handler:SetColor(info, r, g, b, a, moduleName, key)
  moduleName = moduleName or info[#info-1]
  key = key or info[#info]
  addon.db.profile[moduleName][key] = { r = r, g = g, b = b, a = a }
  addon:ReloadModule(moduleName)
end

-- The global health bar settings have no module of their own, they are used by all units that do not override them.
function handler:SetGlobalHealthBarStatus(info, value)
  addon.db.profile.HealthBarColor_global[info[#info]] = value
  addon:ReloadGlobalHealthBars()
end

function handler:SetGlobalHealthBarColor(info, r, g, b, a)
  addon.db.profile.HealthBarColor_global[info[#info]] = { r = r, g = g, b = b, a = a }
  addon:ReloadGlobalHealthBars()
end

-- Addon colors are nested one level deeper: category (e.g. classColors), entry (e.g. MAGE), key (e.g. classColorStart).
function handler:GetAddonColor(info)
  local color = addon.db.profile.addonColors[info[#info-2]][info[#info-1]][info[#info]] or {r = 1, g = 1, b = 1, a = 1}
  return color.r, color.g, color.b, color.a
end

function handler:SetAddonColor(info, r, g, b, a)
  addon.db.profile.addonColors[info[#info-2]][info[#info-1]][info[#info]] = { r = r, g = g, b = b, a = a }
  addon:ReloadConfig()
end

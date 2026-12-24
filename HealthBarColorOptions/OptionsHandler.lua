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
  self:ApplySettings(info[#info-1])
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
  self:ApplySettings(moduleName)
end

-- The global settings have no module of their own, they are used by all units that do not override them.
local reloadGlobalSettings =
{
  HealthBarColor_global = "ReloadGlobalHealthBars",
  Font_global = "ReloadGlobalFonts",
}

-- Applies changed settings, name is the name of a module or one of the global settings.
function handler:ApplySettings(name)
  local reloadGlobal = reloadGlobalSettings[name]
  if reloadGlobal then
    addon[reloadGlobal](addon)
  else
    addon:ReloadModule(name)
  end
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

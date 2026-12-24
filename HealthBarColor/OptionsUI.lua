--[[
  The addon works without an options UI. The UI is a separate addon that is loaded when the options are opened for the
  first time. Nothing in here knows how it looks, so it can be replaced at any time.

  What an options addon has to do:
    Call HealthBarColor:RegisterOptionsFrame(frame) while it loads. The frame needs Show, Hide and IsShown.

  What it can use (HealthBarColor is the global of this addon):
    HealthBarColor.db                               AceDB object, the settings are in db.profile (see DB.lua).
    HealthBarColor:GetDefaultDbValues()             the defaults table of the db.
    HealthBarColor:IsModuleEnabled(name)
    HealthBarColor:SetModuleEnabled(name, enabled)  saves the state and enables / disables the module.
    HealthBarColor:ReloadModule(name)               applies changed settings of an enabled module.
    HealthBarColor:ReloadGlobalHealthBars()         applies changed global health bar settings (HealthBarColor_global).
    HealthBarColor:ReloadGlobalFonts()              applies changed global font settings (Font_global).
    HealthBarColor:ReloadConfig()                   applies changed colors (db.profile.addonColors) or a whole profile.
    HealthBarColor:GetFontModules()                 names of the font modules, one for each unit, party and boss.
    HealthBarColor:GetIcon()                        path of the addon icon.
    HealthBarColor:ShareProfile()                   returns the current profile as a string.
    HealthBarColor:ImportProfile(input)             returns true if the profile was imported.
    AceEvent message "HealthBarColor_ConfigReloaded"  the settings were reloaded, e.g. after a profile change.
]]
local addonName, addonTable = ...
local addon = addonTable.addon
local L = LibStub("AceLocale-3.0"):GetLocale(addonName)

local OPTIONS_ADDON_NAME = "HealthBarColorOptions"

local optionsFrame = nil

function addon:RegisterOptionsFrame(frame)
  optionsFrame = frame
end

-- Used by the slash command, the minimap button and the addon compartment.
function addon:ToggleOptions()
  if InCombatLockdown() then
    return
  end
  if not optionsFrame then
    local _, reason = C_AddOns.LoadAddOn(OPTIONS_ADDON_NAME)
    -- Still missing if the options addon is disabled, not installed or failed to load.
    if not optionsFrame then
      -- Blizzard's localized text of the reason, as shown in the addon list.
      local reasonText = reason and (_G["ADDON_" .. reason] or reason) or UNKNOWN
      self:Print(string.format(L["options_not_loaded_error"], OPTIONS_ADDON_NAME, reasonText))
      return
    end
  end
  if optionsFrame:IsShown() then
    optionsFrame:Hide()
  else
    optionsFrame:Show()
  end
end

function addon:GetFontModules()
  return addonTable.fontModules
end

function addon:GetIcon()
  return addonTable.texturePaths.portraitIcon
end

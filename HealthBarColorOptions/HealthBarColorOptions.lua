local _, addonTable = ...
local addon = addonTable.addon
local AC = LibStub("AceConfig-3.0")

AC:RegisterOptionsTable("HealthBarColor_Colors_Tab", addonTable:GetColorsTabOptions())
AC:RegisterOptionsTable("HealthBarColor_HealthBars_Tab", addonTable:GetHealthBarsTabOptions())
AC:RegisterOptionsTable("HealthBarColor_Modules_Tab", addonTable:GetModulesTabOptions())
AC:RegisterOptionsTable("HealthBarColor_Fonts_Tab", addonTable:GetFontsTabOptions())
AC:RegisterOptionsTable("HealthBarColor_Profiles_Tab", addonTable:GetProfilesTabOptions())

-- The Fonts module can be enabled in one profile and disabled in another one.
LibStub("AceEvent-3.0"):Embed(addonTable)
addonTable:RegisterMessage("HealthBarColor_ConfigReloaded", "UpdateOptionsFrameTabs")

addon:RegisterOptionsFrame(addonTable:GetOptionsFrame())

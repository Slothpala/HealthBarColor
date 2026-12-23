local addonName, addonTable = ...
local addon = addonTable.addon
local L = LibStub("AceLocale-3.0"):GetLocale(addonName)

local options =
{
  name = " ",
  handler = addonTable.optionsHandler,
  type = "group",
  childGroups = "tab",
  args =
  {

  },
}

local basic_options =
{
  L["optionClass"],
  L["optionBlizzard"],
  L["optionCustom"],
  L["optionHealthValue"],
}

local boss_options =
{
  L["optionClass"],
  L["optionBlizzard"],
  L["optionCustom"],
  L["optionHealthValue"],
  L["optionReaction"],
}

local extended_options =
{
  L["optionClassReaction"],
  L["optionReaction"] ,
  L["optionClassCustom"],
  L["optionCustom"],
  L["optionClassBlizzard"],
  L["optionBlizzard"] ,
  L["optionHealthValue"],
}

local units = {"player", "target", "targettarget", "focus", "focustarget", "pet", "boss1", "boss2", "boss3", "boss4", "boss5"}
local extended_units =
{
  target = true,
  targettarget = true,
  focus = true,
  focustarget = true,
}

-- Color mode selection and the color pickers for the custom color.
-- isActive: optional, the options are hidden while it returns false.
local function addColorOptions(args, moduleName, colorModes, setStatus, setColor, isActive)
  local function hideColorMode()
    return isActive ~= nil and not isActive()
  end
  local function hideCustomColor()
    if hideColorMode() then
      return true
    end
    local colorMode = addon.db.profile[moduleName].colorMode
    if colorModes == extended_options then
      return colorMode ~= 3 and colorMode ~= 4 -- class/custom, custom
    end
    return colorMode ~= 3 -- custom
  end
  args.colorMode =
  {
    order = 2,
    name = L["colorMode"],
    desc = "",
    type = "select",
    values = colorModes,
    get = "GetStatus",
    set = setStatus,
    hidden = hideColorMode,
  }
  args.customColorStart =
  {
    order = 3,
    name = L["gradientStart_name"],
    desc = L["gradientStart_desc"],
    type = "color",
    get = "GetColor",
    set = setColor,
    hidden = hideCustomColor,
  }
  args.customColorEnd =
  {
    order = 4,
    name = L["gradientEnd_name"],
    desc = L["gradientEnd_desc"],
    type = "color",
    get = "GetColor",
    set = setColor,
    hidden = hideCustomColor,
  }
end

--global settings
options.args.HealthBarColor_global =
{
  order = 0,
  name = L["globalHealthBars_name"],
  type = "group",
  inline = true,
  args =
  {
    description =
    {
      order = 1,
      name = L["globalHealthBars_desc"],
      type = "description",
    },
  },
}
addColorOptions(options.args.HealthBarColor_global.args, "HealthBarColor_global", extended_options, "SetGlobalHealthBarStatus", "SetGlobalHealthBarColor")

--unit settings, they only have an effect if the unit overrides the global ones
for order, unit in ipairs(units) do
  local moduleName = "HealthBarColor_" .. unit
  local args =
  {
    overrideGlobal =
    {
      order = 1,
      name = L["overrideGlobal_name"],
      desc = L["overrideGlobal_desc"],
      type = "toggle",
      get = "GetStatus",
      set = "SetStatus",
    },
  }
  local colorModes = extended_units[unit] and extended_options or unit:match("^boss") and boss_options or basic_options
  addColorOptions(args, moduleName, colorModes, "SetStatus", "SetColor", function()
    return addon.db.profile[moduleName].overrideGlobal
  end)
  options.args[moduleName] =
  {
    order = order,
    name = L[unit],
    type = "group",
    inline = true,
    args = args,
  }
end

--unit specific settings
--Pet
options.args.HealthBarColor_pet.args["BiggerPetHealthBar"] =
{
  order = 5,
  name = L["BiggerPetHealthBar_name"],
  desc = L["BiggerPetHealthBar_desc"],
  type = "toggle",
  get = "GetModuleStatus",
  set = "SetModuleStatus",
}
--Player
options.args.HealthBarColor_player.args["BiggerHealthBar"] =
{
  order = 5,
  name = L["BiggerHealthBar_name"],
  desc = L["BiggerHealthBar_desc"],
  type = "toggle",
  get = "GetModuleStatus",
  set = "SetModuleStatus",
}
options.args.HealthBarColor_player.args["HideClassPowerBar"] =
{
  order = 6,
  name = L["HideClassPowerBar_name"],
  desc = L["HideClassPowerBar_desc"],
  type = "toggle",
  get = "GetModuleStatus",
  set = "SetModuleStatus",
}
options.args.HealthBarColor_player.args["HideTotemFrame"] =
{
  order = 7,
  name = L["HideTotemFrame_name"],
  desc = L["HideTotemFrame_desc"],
  type = "toggle",
  get = "GetModuleStatus",
  set = "SetModuleStatus",
}
--Target
options.args.HealthBarColor_target.args["BiggerTargetHealthBar"] =
{
  order = 5,
  name = L["BiggerTargetHealthBar_name"],
  desc = L["BiggerTargetHealthBar_desc"],
  type = "toggle",
  get = "GetModuleStatus",
  set = "SetModuleStatus",
}
--Focus
options.args.HealthBarColor_focus.args["BiggerFocusHealthBar"] =
{
  order = 5,
  name = L["BiggerFocusHealthBar_name"],
  desc = L["BiggerFocusHealthBar_desc"],
  type = "toggle",
  get = "GetModuleStatus",
  set = "SetModuleStatus",
}

function addonTable:GetHealthBarsTabOptions()
  return options
end

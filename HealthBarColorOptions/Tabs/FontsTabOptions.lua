local addonName, addonTable = ...
local addon = addonTable.addon
local L = LibStub("AceLocale-3.0"):GetLocale(addonName)
local Media = LibStub("LibSharedMedia-3.0")
local fonts = Media:List("font")

local columnWidth = 1.6 -- three columns
local options =
{
  name = " ",
  handler = addonTable.optionsHandler,
  type = "group",
  childGroups = "select",
  args =
  {
    -- Global settings and font modules
  },
}

-- isHidden: optional function, the option is hidden while it returns true.
local function createNewline(order, isHidden)
  return
  {
    order = order,
    type = "description",
    name = "",
    hidden = isHidden,
  }
end

local function createFontOption(module, fontType, order, isHidden)
  return
  {
    order = order,
    type = "select",
    name = L[fontType],
    values = fonts,
    get = function()
      for i, v in next, fonts do
        if v == addon.db.profile[module][fontType] then
          return i
        end
      end
    end,
    set = function(_, value)
      addon.db.profile[module][fontType] = fonts[value]
      addonTable.optionsHandler:ApplySettings(module)
    end,
    itemControl = "DDI-Font",
    width = columnWidth,
    hidden = isHidden,
  }
end

local function createOutlineModeOption(order, isHidden)
  return
  {
    order = order,
    name = L["outlineMode"],
    type = "select",
    values = {"None", "Outline", "Thick Outline", "Monochrome", "Monochrome Outline", "Monochrome Thick Outline"},
    sorting = {1,2,3,4,5,6},
    get = "GetStatus",
    set = "SetStatus",
    width = columnWidth,
    hidden = isHidden,
  }
end

local function createFontSizeOption(name, order, isHidden)
  return
  {
    name = name,
    order = order,
    type = "range",
    get = "GetStatus",
    set = "SetStatus",
    min = 1,
    max = 40,
    step = 1,
    width = columnWidth,
    hidden = isHidden,
  }
end

-- Adds the color mode selection of a text (db key colorMode<textName>) and its color picker (customColor<textName>).
-- customModes: color modes that use the custom color, the color picker is hidden for all others.
local function addColorOptions(args, module, textName, name, order, colorModes, customModes, isHidden)
  local colorModeKey = "colorMode" .. textName
  args[colorModeKey] =
  {
    name = name,
    order = order,
    type = "select",
    values = colorModes,
    get = "GetStatus",
    set = "SetStatus",
    hidden = isHidden,
  }
  args["customColor" .. textName] =
  {
    hidden = function()
      return isHidden ~= nil and isHidden() or not customModes[addon.db.profile[module][colorModeKey]]
    end,
    name = L["colorPicker_name"],
    order = order + 0.1,
    type = "color",
    get = "GetColor",
    set = "SetColor",
  }
end

local basicColorModes = {L["optionClass"], L["optionCustom"]}
local basicCustomModes = {[2] = true}
local extendedColorModes = {L["optionClassReaction"], L["optionReaction"], L["optionClassCustom"], L["optionCustom"]}
local extendedCustomModes = {[3] = true, [4] = true}
local powerColorModes = {L["optionCustom"], L["optionPower"]}
local powerCustomModes = {[1] = true}

-- Font, outline mode, size and color of all texts. module: name of a font module or Font_global.
local function addFontOptions(args, module, isExtended, isHidden)
  local colorModes = isExtended and extendedColorModes or basicColorModes
  local customModes = isExtended and extendedCustomModes or basicCustomModes
  for column, fontType in ipairs({"nameFont", "healthFont", "powerFont"}) do
    args[fontType] = createFontOption(module, fontType, 10 + column, isHidden)
    args[fontType .. "OutlineMode"] = createOutlineModeOption(20 + column, isHidden)
    args[fontType .. "Size"] = createFontSizeOption(L[fontType .. "Size"], 30 + column, isHidden)
  end
  addColorOptions(args, module, "Name", "color name", 40, colorModes, customModes, isHidden)
  addColorOptions(args, module, "Health", "color health", 50, colorModes, customModes, isHidden)
  addColorOptions(args, module, "Power", "color power", 60, powerColorModes, powerCustomModes, isHidden)
  for row = 1, 6 do
    args["newline" .. row] = createNewline(row * 10 + 9, isHidden)
  end
end

--global settings
options.args.Font_global =
{
  order = 0,
  name = L["global_name"],
  type = "group",
  args =
  {
    description =
    {
      order = 1,
      name = L["globalFonts_desc"],
      type = "description",
    },
  },
}
addFontOptions(options.args.Font_global.args, "Font_global", true)

--unit settings, they only have an effect if the unit overrides the global ones
for k, module in ipairs(addon:GetFontModules()) do
  local isExtended = module:match("target") or module:match("focus") or module == "Font_party"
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
    newline0 = createNewline(2),
  }
  addFontOptions(args, module, isExtended, function()
    return not addon.db.profile[module].overrideGlobal
  end)
  if module == "Font_player" then
    -- Only the player has this text, so these options do not depend on the global settings.
    args.alternatePowerFontSize = createFontSizeOption(L["alternatePowerFontSize"], 70)
    args.newline7 = createNewline(79)
    addColorOptions(args, module, "AlternatePower", L["alterNatePowerFontColor"], 80, powerColorModes, powerCustomModes)
  end
  options.args[module] =
  {
    order = k,
    name = L[string.gsub(module, "Font_", "")],
    type = "group",
    args = args,
  }
end

function addonTable:GetFontsTabOptions()
  return options
end

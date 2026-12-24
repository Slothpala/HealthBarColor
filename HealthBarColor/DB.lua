local _, addonTable = ...
local addon = addonTable.addon

--[[
  HealthBars:
    HealthBarColor_global is used by all units, a unit only uses its own settings if overrideGlobal is set.
    The global color mode is one of the extended color modes.
    The party units and the boss units share their settings (HealthBarColor_party, HealthBarColor_boss).
    colorModes basic:
    1 = class
    2 = blizzard green (has no effect when also playing with custom textures and will then just default to 0,1,0)
    3 = custom
    4 = Health Value
    5 = reaction (boss only)
    colorModes extended:
    1 = class/reaction
    2 = reaction
    3 = class/custom
    4 = custom
    5 = class/blizzard green (has no effect when also playing with custom textures and will then just default to 0,1,0)
    6 = blizzard green (has no effect when also playing with custom textures and will then just default to 0,1,0)
  Fonts:
    Font_global is used by all units, a unit only uses its own settings if overrideGlobal is set.
    The global color modes for name and health are the extended color modes.
    The party units and the boss units share their settings (Font_party, Font_boss).
    The size and color of the alternate power text are always the player's own settings.
    name/health colorModes basic:
    1 = class
    2 = custom
    name/health colorModes extended:
    1 = class/reaction
    2 = reaction
    3 = class/custom
    4 = custom
    power
    1 = custom
    2 = power
  DebuffHighlight:
    overlayModes:
    1 = fill
    2 = gradient
]]

local defaults = {
  profile =
  {
    ["**"] =
    {
      --HealthBars
      enabled = false,
      overrideGlobal = false,
      colorMode = 1,
      customColorStart =
      {
        r = 0,
        g = 0,
        b = 0,
        a = 1,
      },
      customColorEnd =
      {
        r = 1,
        g = 1,
        b = 1,
        a = 1,
      },
      --Fonts
      nameFont = "Friz Quadrata TT",
      nameFontSize = 12,
      nameFontOutlineMode = 2,
      colorModeName = 2,
      customColorName =
      {
        r = 1,
        g = 1,
        b = 1,
        a = 1,
      },
      healthFont = "Friz Quadrata TT",
      healthFontSize = 12,
      healthFontOutlineMode = 2,
      colorModeHealth = 2,
      customColorHealth =
      {
        r = 1,
        g = 1,
        b = 1,
        a = 1,
      },
      powerFont = "Friz Quadrata TT",
      powerFontSize = 10,
      powerFontOutlineMode = 2,
      colorModePower = 1,
      customColorPower =
      {
        r = 1,
        g = 1,
        b = 1,
        a = 1,
      },
      alternatePowerFont = "Friz Quadrata TT", -- currently not used will use power font setting
      alternatePowerFontSize = 10,
      alternatePowerFontOutlineMode = 2, -- currently not used will use power font setting
      colorModeAlternatePower = 1,
      customColorAlternatePower =
      {
        r = 1,
        g = 1,
        b = 1,
        a = 1,
      },
      --Glow
      colorModeGlow = 1,
      customColorGlow =
      {
        r = 1,
        g = 1,
        b = 1,
        a = 1,
      },
    },
    HealthBarColor_global =
    {
      colorMode = 1,
      customColorStart = { r = 0, g = 0, b = 0, a = 1 },
      customColorEnd = { r = 1, g = 1, b = 1, a = 1 },
    },
    HealthBarColor_player =
    {
      enabled = true,
    },
    HealthBarColor_party =
    {
      enabled = true,
    },
    HealthBarColor_boss =
    {
      enabled = true,
      colorMode = 3,
      customColorStart = { r = 1, g = 0, b = 0, a = 1 },
      customColorEnd = { r = 1, g = 0, b = 0, a = 1 },
    },
    HealthBarColor_pet =
    {
      enabled = true,
      overrideGlobal = true,
      colorMode = 2,
    },
    HealthBarColor_target =
    {
      enabled = true,
    },
    HealthBarColor_targettarget =
    {
      enabled = true,
    },
    HealthBarColor_focus =
    {
      enabled = true,
    },
    HealthBarColor_focustarget =
    {
      enabled = true,
    },
    Font_global =
    {
      nameFont = "Friz Quadrata TT",
      nameFontSize = 12,
      nameFontOutlineMode = 2,
      colorModeName = 4,
      customColorName = { r = 1, g = 1, b = 1, a = 1 },
      healthFont = "Friz Quadrata TT",
      healthFontSize = 12,
      healthFontOutlineMode = 2,
      colorModeHealth = 4,
      customColorHealth = { r = 1, g = 1, b = 1, a = 1 },
      powerFont = "Friz Quadrata TT",
      powerFontSize = 10,
      powerFontOutlineMode = 2,
      colorModePower = 1,
      customColorPower = { r = 1, g = 1, b = 1, a = 1 },
    },
    Font_target =
    {
      colorModeName = 4,
      colorModeHealth = 4,
    },
    Font_targettarget =
    {
      colorModeName = 4,
      colorModeHealth = 4,
    },
    Font_focus =
    {
      colorModeName = 4,
      colorModeHealth = 4,
    },
    Font_focustarget =
    {
      colorModeName = 4,
      colorModeHealth = 4,
    },
    Font_party =
    {
      colorModeName = 4,
      colorModeHealth = 4,
    },
    MinimapButton =
    {
      enabled = true,
    },
    Overabsorb =
    {
      enabled = false,
    },
    DebuffHighlight =
    {
      enabled = false,
      overlayMode = 1,
      pulsingGlow = true,
    },
    Textures =
    {
      healthBarTexture = "Solid",
      excludePowerBar = false,
      powerBarTexture = "Solid",
    },
    BackgroundTextures =
    {
      texture = "Solid",
      color =
      {
        r = 0,
        g = 0,
        b = 0,
        a = 1,
      }
    },
    PersonalResourceDisplay =
    {
      enabled = true,
      healthBarTexture = "Solid",
      colorMode = 1,
      powerBarTexture = "Solid",
    },
    addonColors =
    {
      classColors =
      {
        ["DEATHKNIGHT"] =
        {
          classColor =
          {
            r = 0.77,
            g = 0.12,
            b = 0.23,
            a = 1,
          },
          classColorStart =
          {
            r = 0.77,
            g = 0.12,
            b = 0.23,
            a = 1,
          },
          classColorEnd =
          {
            r = 0.77,
            g = 0.12,
            b = 0.23,
            a = 1,
          },
        },
        ["DEMONHUNTER"] =
        {
          classColor =
          {
            r = 0.64,
            g = 0.19,
            b = 0.79,
            a = 1,
          },
          classColorStart =
          {
            r = 0.64,
            g = 0.19,
            b = 0.79,
            a = 1,
          },
          classColorEnd =
          {
            r = 0.64,
            g = 0.19,
            b = 0.79,
            a = 1,
          },
        },
        ["DRUID"] =
        {
          classColor =
          {
            r = 1,
            g = 0.49,
            b = 0.04,
            a = 1,
          },
          classColorStart =
          {
            r = 1,
            g = 0.49,
            b = 0.04,
            a = 1,
          },
          classColorEnd =
          {
            r = 1,
            g = 0.49,
            b = 0.04,
            a = 1,
          },
        },
        ["EVOKER"] =
        {
          classColor =
          {
            r = 0.20,
            g = 0.58,
            b = 0.50,
            a = 1,
          },
          classColorStart =
          {
            r = 0.20,
            g = 0.58,
            b = 0.50,
            a = 1,
          },
          classColorEnd =
          {
            r = 0.20,
            g = 0.58,
            b = 0.50,
            a = 1,
          },
        },
        ["HUNTER"] =
        {
          classColor =
          {
            r = 0.67,
            g = 0.83,
            b = 0.45,
            a = 1,
          },
          classColorStart =
          {
            r = 0.67,
            g = 0.83,
            b = 0.45,
            a = 1,
          },
          classColorEnd =
          {
            r = 0.67,
            g = 0.83,
            b = 0.45,
            a = 1,
          },
        },
        ["MAGE"] =
        {
          classColor =
          {
            r = 0.25,
            g = 0.78,
            b = 0.92,
            a = 1,
          },
          classColorStart =
          {
            r = 0.25,
            g = 0.78,
            b = 0.92,
            a = 1,
          },
          classColorEnd =
          {
            r = 0.25,
            g = 0.78,
            b = 0.92,
            a = 1,
          },
        },
        ["MONK"] =
        {
          classColor =
          {
            r = 0,
            g = 1,
            b = 0.60 ,
            a = 1,
          },
          classColorStart =
          {
            r = 0,
            g = 1,
            b = 0.60 ,
            a = 1,
          },
          classColorEnd =
          {
            r = 0,
            g = 1,
            b = 0.60 ,
            a = 1,
          },
        },
        ["PALADIN"] =
        {
          classColor =
          {
            r = 0.96,
            g = 0.55,
            b = 0.73,
            a = 1,
          },
          classColorStart =
          {
            r = 0.96,
            g = 0.55,
            b = 0.73,
            a = 1,
          },
          classColorEnd =
          {
            r = 0.96,
            g = 0.55,
            b = 0.73,
            a = 1,
          },
        },
        ["PRIEST"] =
        {
          classColor =
          {
            r = 1,
            g = 1,
            b = 1,
            a = 1,
          },
          classColorStart =
          {
            r = 1,
            g = 1,
            b = 1,
            a = 1,
          },
          classColorEnd =
          {
            r = 1,
            g = 1,
            b = 1,
            a = 1,
          },
        },
        ["ROGUE"] =
        {
          classColor =
          {
            r = 1,
            g = 0.96,
            b = 0.41,
            a = 1,
          },
          classColorStart =
          {
            r = 1,
            g = 0.96,
            b = 0.41,
            a = 1,
          },
          classColorEnd =
          {
            r = 1,
            g = 0.96,
            b = 0.41,
            a = 1,
          },
        },
        ["SHAMAN"] =
        {
          classColor =
          {
            r = 0,
            g = 0.44,
            b = 0.87,
            a = 1,
          },
          classColorStart =
          {
            r = 0,
            g = 0.44,
            b = 0.87,
            a = 1,
          },
          classColorEnd =
          {
            r = 0,
            g = 0.44,
            b = 0.87,
            a = 1,
          },
        },
        ["WARLOCK"] =
        {
          classColor =
          {
            r = 0.53,
            g = 0.53,
            b = 0.93,
            a = 1,
          },
          classColorStart =
          {
            r = 0.53,
            g = 0.53,
            b = 0.93,
            a = 1,
          },
          classColorEnd =
          {
            r = 0.53,
            g = 0.53,
            b = 0.93,
            a = 1,
          },
        },
        ["WARRIOR"] =
        {
          classColor =
          {
            r = 0.78,
            g = 0.61,
            b = 0.43,
            a = 1,
          },
          classColorStart =
          {
            r = 0.78,
            g = 0.61,
            b = 0.43,
            a = 1,
          },
          classColorEnd =
          {
            r = 0.78,
            g = 0.61,
            b = 0.43,
            a = 1,
          },
        },
      },
      reactionColors =
      {
        ["Hostile"] =
        {
          reactionColor =
          {
            r = 1,
            g = 0,
            b = 0,
            a = 1,
          },
          reactionColorStart =
          {
            r = 1,
            g = 0,
            b = 0,
            a = 1,
          },
          reactionColorEnd =
          {
            r = 1,
            g = 0,
            b = 0,
            a = 1,
          },
        },
        ["Unfriendly"] =
        {
          reactionColor =
          {
            r = 1,
            g = 0.5,
            b = 0,
            a = 1,
          },
          reactionColorStart =
          {
            r = 1,
            g = 0.5,
            b = 0,
            a = 1,
          },
          reactionColorEnd =
          {
            r = 1,
            g = 0.5,
            b = 0,
            a = 1,
          },
        },
        ["Neutral"] =
        {
          reactionColor =
          {
            r = 1,
            g = 1,
            b = 0,
            a = 1,
          },
          reactionColorStart =
          {
            r = 1,
            g = 1,
            b = 0,
            a = 1,
          },
          reactionColorEnd =
          {
            r = 1,
            g = 1,
            b = 0,
            a = 1,
          },
        },
        ["Friendly"] =
        {
          reactionColor =
          {
            r = 0,
            g = 1,
            b = 0,
            a = 1,
          },
          reactionColorStart =
          {
            r = 0,
            g = 1,
            b = 0,
            a = 1,
          },
          reactionColorEnd =
          {
            r = 0,
            g = 1,
            b = 0,
            a = 1,
          },
        },
        ["PlayerPet"] =
        {
          reactionColor =
          {
            r = 0.376,
            g = 0.376,
            b = 1,
            a = 1,
          },
          reactionColorStart =
          {
            r = 0.376,
            g = 0.376,
            b = 1,
            a = 1,
          },
          reactionColorEnd =
          {
            r = 0.376,
            g = 0.376,
            b = 1,
            a = 1,
          },
        },
      },
      powerColors =
      {
        ["MANA"] =
        {
          powerColor =
          {
            r = 0,
            g = 0,
            b = 1,
            a = 1,
          },
          powerColorStart =
          {
            r = 0,
            g = 0,
            b = 1,
            a = 1,
          },
          powerColorEnd =
          {
            r = 0,
            g = 0,
            b = 1,
            a = 1,
          },
        },
        ["RAGE"] =
        {
          powerColor =
          {
            r = 1,
            g = 0,
            b = 0,
            a = 1,
          },
          powerColorStart =
          {
            r = 1,
            g = 0,
            b = 0,
            a = 1,
          },
          powerColorEnd =
          {
            r = 1,
            g = 0,
            b = 0,
            a = 1,
          },
        },
        ["FOCUS"] =
        {
          powerColor =
          {
            r = 1,
            g = 0.5,
            b = 0.25,
            a = 1,
          },
          powerColorStart =
          {
            r = 1,
            g = 0.5,
            b = 0.25,
            a = 1,
          },
          powerColorEnd =
          {
            r = 1,
            g = 0.5,
            b = 0.25,
            a = 1,
          },
        },
        ["ENERGY"] =
        {
          powerColor =
          {
            r = 1,
            g = 1,
            b = 0,
            a = 1,
          },
          powerColorStart =
          {
            r = 1,
            g = 1,
            b = 0,
            a = 1,
          },
          powerColorEnd =
          {
            r = 1,
            g = 1,
            b = 0,
            a = 1,
          },
        },
        ["RUNIC_POWER"] =
        {
          powerColor =
          {
            r = 0,
            g = 0.82,
            b = 1,
            a = 1,
          },
          powerColorStart =
          {
            r = 0,
            g = 0.82,
            b = 1,
            a = 1,
          },
          powerColorEnd =
          {
            r = 0,
            g = 0.82,
            b = 1,
            a = 1,
          },
        },
        ["LUNAR_POWER"] =
        {
          powerColor =
          {
            r = 0.3,
            g = 0.52,
            b = 0.9,
            a = 1,
          },
          powerColorStart =
          {
            r = 0.3,
            g = 0.52,
            b = 0.9,
            a = 1,
          },
          powerColorEnd =
          {
            r = 0.3,
            g = 0.52,
            b = 0.9,
            a = 1,
          },
        },
        ["MAELSTROM"] =
        {
          powerColor =
          {
            r = 0,
            g = 0.5,
            b = 1,
            a = 1,
          },
          powerColorStart =
          {
            r = 0,
            g = 0.5,
            b = 1,
            a = 1,
          },
          powerColorEnd =
          {
            r = 0,
            g = 0.5,
            b = 1,
            a = 1,
          },
        },
        ["FURY"] =
        {
          powerColor =
          {
            r = 0.788,
            g = 0.259,
            b = 0.992 ,
            a = 1,
          },
          powerColorStart =
          {
            r = 0.788,
            g = 0.259,
            b = 0.992 ,
            a = 1,
          },
          powerColorEnd =
          {
            r = 0.788,
            g = 0.259,
            b = 0.992 ,
            a = 1,
          },
        },
        ["INSANITY"] =
        {
          powerColor =
          {
            r = 0.4,
            g = 0,
            b = 0.8,
            a = 1,
          },
          powerColorStart =
          {
            r = 0.4,
            g = 0,
            b = 0.8,
            a = 1,
          },
          powerColorEnd =
          {
            r = 0.4,
            g = 0,
            b = 0.8,
            a = 1,
          },
        },
      },
      debuffColors =
      {
        ["Bleed"] =
        {
          debuffColor =
          {
            r=0.8,
            g=0.0,
            b=0.0,
            a=1.0,
          },
          debuffColorStart =
          {
            r=0.8,
            g=0.0,
            b=0.0,
            a=1.0,
          },
          debuffColorEnd =
          {
            r=0.8,
            g=0.0,
            b=0.0,
            a=1.0,
          },
        },
        ["Curse"] =
        {
          debuffColor =
          {
            r=0.6,
            g=0.0,
            b=1.0,
            a=1.0,
          },
          debuffColorStart =
          {
            r=0.6,
            g=0.0,
            b=1.0,
            a=1.0,
          },
          debuffColorEnd =
          {
            r=0.6,
            g=0.0,
            b=1.0,
            a=1.0,
          },
        },
        ["Disease"] =
        {
          debuffColor =
          {
            r=0.6,
            g=0.4,
            b=0,
            a=1.0,
          },
          debuffColorStart =
          {
            r=0.6,
            g=0.4,
            b=0,
            a=1.0,
          },
          debuffColorEnd =
          {
            r=0.6,
            g=0.4,
            b=0,
            a=1.0,
          },
        },
        ["Magic"] =
        {
          debuffColor =
          {
            r=0.2,
            g=0.6,
            b=1.0,
            a=1.0,
          },
          debuffColorStart =
          {
            r=0.2,
            g=0.6,
            b=1.0,
            a=1.0,
          },
          debuffColorEnd =
          {
            r=0.2,
            g=0.6,
            b=1.0,
            a=1.0,
          },
        },
        ["Poison"] =
        {
          debuffColor =
          {
            r=0.0,
            g=0.6,
            b=0.0,
            a=1.0,
          },
          debuffColorStart =
          {
            r=0.0,
            g=0.6,
            b=0.0,
            a=1.0,
          },
          debuffColorEnd =
          {
            r=0.0,
            g=0.6,
            b=0.0,
            a=1.0,
          },
        },
      },
      healthColors =
      {
        ["HIT_POINT"] =
        {
          maxHealth =
          {
            r = 0,
            g = 1,
            b = 0,
            a = 1,
          },
          midHealth =
          {
            r = 1,
            g = 1,
            b = 0,
            a = 1,
          },
          lowHealth =
          {
            r = 1,
            g = 0,
            b = 0,
            a = 1,
          },
        }
      }
    },
  },
  global =
  {

  },
}

function addon:GetDefaultDbValues()
  return defaults
end


-- Each party and boss unit used to have settings of its own, the first one's are used for all of them now. The party's
-- health bars were colored by the PartyColor module. All Migrate functions work on raw profiles, without the defaults of
-- AceDB. This one has to run first.
function addon:MigrateUnitGroups(profile)
  if profile.HealthBarColor_party then
    return
  end
  for _, prefix in ipairs({"HealthBarColor_boss", "Font_boss", "Font_party"}) do
    profile[prefix] = profile[prefix .. 1]
    for i = 1, 5 do
      profile[prefix .. i] = nil
    end
  end
  local partyFont = profile.Font_party
  if partyFont then
    -- The party used the basic color modes, 2 = custom is 4 now. 1 was the player's class, now it is the member's.
    partyFont.colorModeName = partyFont.colorModeName == 2 and 4 or partyFont.colorModeName
    partyFont.colorModeHealth = partyFont.colorModeHealth == 2 and 4 or partyFont.colorModeHealth
  end
  local partyColor = profile.PartyColor
  if partyColor and partyColor.enabled then
    profile.HealthBarColor_party = { enabled = true }
  else
    profile.HealthBarColor_party = { enabled = true, overrideGlobal = true, colorMode = 6 }
  end
  profile.PartyColor = nil
end

-- Profiles from before the global health bar settings only have settings for each unit. Units that would look different
-- with the global defaults get their own settings as an override.
function addon:MigrateHealthBarSettings(profile)
  if profile.HealthBarColor_global then
    return
  end
  local globalColorMode = defaults.profile.HealthBarColor_global.colorMode
  for name, unitDefaults in pairs(defaults.profile) do
    if name ~= "HealthBarColor_global" and name:match("^HealthBarColor_") then
      local settings = profile[name]
      local colorMode = settings and settings.colorMode or globalColorMode
      -- Units with a default color mode of their own (pet, boss) never looked like the global default.
      if unitDefaults.colorMode or colorMode ~= globalColorMode then
        profile[name] = settings or {}
        profile[name].overrideGlobal = true
      end
    end
  end
end

-- Settings that a font module can have on its own, except for the font and outline mode (see below).
local fontUnitSettings =
{
  "nameFontSize", "colorModeName", "customColorName",
  "healthFontSize", "colorModeHealth", "customColorHealth",
  "powerFontSize", "colorModePower", "customColorPower",
}

-- Before the global font settings existed, the options set these for all units at once.
local fontSharedSettings =
{
  "nameFont", "nameFontOutlineMode",
  "healthFont", "healthFontOutlineMode",
  "powerFont", "powerFontOutlineMode",
}

-- value can be incomplete: AceDB does not save the parts of a color that are equal to the default.
local function differs(value, default)
  if type(value) ~= "table" then
    return value ~= nil and value ~= default
  end
  for k, v in pairs(value) do
    if v ~= default[k] then
      return true
    end
  end
  return false
end

-- Same as MigrateHealthBarSettings for the fonts. The font and outline mode become the global ones, units with a size or
-- color of their own keep their settings as an override.
function addon:MigrateFontSettings(profile)
  if profile.Font_global then
    return
  end
  local sharedDefaults = defaults.profile["**"]
  local globalSettings = CopyTable(defaults.profile.Font_global)
  local playerSettings = profile.Font_player or {}
  for _, key in ipairs(fontSharedSettings) do
    globalSettings[key] = playerSettings[key] or globalSettings[key]
  end
  for _, name in ipairs(addonTable.fontModules) do
    local settings = profile[name] or {}
    local unitDefaults = defaults.profile[name] or {}
    local overrideGlobal = false
    for _, key in ipairs(fontUnitSettings) do
      overrideGlobal = overrideGlobal or differs(settings[key], unitDefaults[key] or sharedDefaults[key])
    end
    for _, key in ipairs(fontSharedSettings) do
      overrideGlobal = overrideGlobal or (settings[key] or sharedDefaults[key]) ~= globalSettings[key]
    end
    if overrideGlobal then
      settings.overrideGlobal = true
      profile[name] = settings
    end
  end
  profile.Font_global = globalSettings
end

-- Has to run before AceDB is created. Each migration runs only once, profiles that are created later start with the new
-- defaults.
local function migrateSavedProfiles(migratedKey, migrate)
  local db = HealthBarColorDB
  if not db or (db.global and db.global[migratedKey]) then
    return
  end
  db.profiles = db.profiles or {}
  -- A profile without changed settings can be missing in profiles.
  for _, profileName in pairs(db.profileKeys or {}) do
    db.profiles[profileName] = db.profiles[profileName] or {}
  end
  for _, profile in pairs(db.profiles) do
    migrate(addon, profile)
  end
end

-- Returns the settings that are in effect for the unit and whether they are the global ones.
-- settingsName: "boss", "party" or the name of a single unit.
local function getUnitSettings(prefix, settingsName)
  local profile = addon.db.profile
  local settings = profile[prefix .. settingsName]
  if settings.overrideGlobal then
    return settings, false
  end
  return profile[prefix .. "global"], true
end

function addon:GetHealthBarSettings(settingsName)
  return getUnitSettings("HealthBarColor_", settingsName)
end

function addon:GetFontSettings(settingsName)
  return getUnitSettings("Font_", settingsName)
end

function addon:LoadDataBase()
    migrateSavedProfiles("unitGroupsMigrated", self.MigrateUnitGroups)
    migrateSavedProfiles("healthBarSettingsMigrated", self.MigrateHealthBarSettings)
    migrateSavedProfiles("fontSettingsMigrated", self.MigrateFontSettings)
    self.db = LibStub("AceDB-3.0"):New("HealthBarColorDB", defaults, true)
    --db callbacks
    self.db.RegisterCallback(self, "OnProfileChanged", "ReloadConfig")
    self.db.RegisterCallback(self, "OnProfileCopied", "ReloadConfig")
    self.db.RegisterCallback(self, "OnProfileReset", "ReloadConfig")
    self.db.global.unitGroupsMigrated = true
    self.db.global.healthBarSettingsMigrated = true
    self.db.global.fontSettingsMigrated = true
end

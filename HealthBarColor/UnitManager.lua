local _, addonTable = ...
local addon = addonTable.addon
local globalUnitVariables = addonTable.globalUnitVariables

local hbc_units =
{
  ["player"] = false,
  ["target"] = false,
  ["targettarget"] = false,
  ["focus"] = false,
  ["focustarget"] = false,
  ["pet"] = false,
  ["boss1"] = false,
  ["boss2"] = false,
  ["boss3"] = false,
  ["boss4"] = false,
  ["boss5"] = false,
  ["party1"] = false,
  ["party2"] = false,
  ["party3"] = false,
  ["party4"] = false,
}

-- Units that share their settings, all other units have settings of their own.
local unitGroups =
{
  boss = {"boss1", "boss2", "boss3", "boss4", "boss5"},
  party = {"party1", "party2", "party3", "party4"},
}

local function EventHandler(self, event, unit, ...)
  if event == "UNIT_HEALTH" then
    self.hbc_unit:HealthUpdate()
  elseif event == "UNIT_ABSORB_AMOUNT_CHANGED" then
    self.hbc_unit:HealthUpdate()
  elseif event == "PLAYER_TARGET_CHANGED" then
    hbc_units["target"]:FullUpdate()
    hbc_units["targettarget"]:FullUpdate()
  elseif event == "PLAYER_FOCUS_CHANGED" then
    hbc_units["focus"]:FullUpdate()
    hbc_units["focustarget"]:FullUpdate()
  elseif event == "PLAYER_ENTERING_WORLD" then
    hbc_units["player"]:FullUpdate()
    hbc_units["pet"]:FullUpdate()
    for _, unitNames in pairs(unitGroups) do
      for _, unitName in ipairs(unitNames) do
        hbc_units[unitName]:FullUpdate()
      end
    end
  elseif event == "UNIT_TARGET" then
    hbc_units[self.hbc_unit.UnitId .. "target"]:FullUpdate()
  elseif event == "UNIT_FACTION" then
    self.hbc_unit:FullUpdate()
    -- Only target and focus have a target frame.
    local targetUnit = hbc_units[self.hbc_unit.UnitId .. "target"]
    if targetUnit then
      targetUnit:FullUpdate()
    end
  elseif event == "UNIT_PET" or event == "INSTANCE_ENCOUNTER_ENGAGE_UNIT" or event == "UNIT_TARGETABLE_CHANGED"
    or event == "GROUP_ROSTER_UPDATE" or event == "UNIT_NAME_UPDATE" or event == "UNIT_CONNECTION" then
    self.hbc_unit:FullUpdate()
  elseif event == "UNIT_DISPLAYPOWER" or event == "UNIT_MAXPOWER" then
    self.hbc_unit:PowerUpdate()
  elseif event == "UPDATE_SHAPESHIFT_FORM" then
    hbc_units["player"]:PowerUpdate()
  end
end

--[[
  globalUnitVariables are defined in the game version's init file
  function get called from OnInitialize()
]]
function addon:CreateAllUnits()
  for unitName, _ in pairs(hbc_units) do
    if globalUnitVariables[unitName] then
      local hbc_unit = addon:NewUnit(unitName:match("^party") and addonTable.partyUnitPrototype)
      Mixin(hbc_unit, globalUnitVariables[unitName])
      hbc_unit.healthBarTexture = hbc_unit.healthBar:GetStatusBarTexture()
      hbc_unit.powerBarTexture = hbc_unit.powerBar:GetStatusBarTexture()
      hbc_unit.UnitId = unitName
      hbc_unit.eventUnitId = unitName
      local eventFrame = CreateFrame("Frame")
      hbc_unit.eventFrame = eventFrame
      -- Not the cleanest solution but it works.
      eventFrame.hbc_unit = hbc_unit
      hbc_unit.eventFrame:SetScript("OnEvent", EventHandler)
      if unitName == "player" then
        eventFrame:RegisterEvent("PLAYER_TARGET_CHANGED")
        eventFrame:RegisterEvent("PLAYER_FOCUS_CHANGED")
        eventFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
        if addonTable.playerClass == "DRUID" then
          eventFrame:RegisterEvent("UPDATE_SHAPESHIFT_FORM")
        end
      elseif unitName == "target" or unitName == "focus" then
        eventFrame:RegisterUnitEvent("UNIT_TARGET", unitName)
        eventFrame:RegisterUnitEvent("UNIT_FACTION", unitName, "player")
      elseif unitName == "pet" then
        eventFrame:RegisterUnitEvent("UNIT_PET", "player")
        eventFrame:RegisterUnitEvent("UNIT_FACTION", unitName)
      elseif unitName:match("^boss") then
        eventFrame:RegisterEvent("INSTANCE_ENCOUNTER_ENGAGE_UNIT")
        eventFrame:RegisterUnitEvent("UNIT_TARGETABLE_CHANGED", unitName)
        eventFrame:RegisterUnitEvent("UNIT_FACTION", unitName)
      elseif unitName:match("^party") then
        eventFrame:RegisterEvent("GROUP_ROSTER_UPDATE")
        -- The class of a new party member can still be unknown when the roster changes.
        eventFrame:RegisterUnitEvent("UNIT_NAME_UPDATE", unitName)
        eventFrame:RegisterUnitEvent("UNIT_CONNECTION", unitName)
      end
      -- Blizzard's power bars update their type on the same events. UNIT_MAXPOWER is needed for the pet: on login its
      -- power type can still be unknown (nil), which falls back to MANA.
      eventFrame:RegisterUnitEvent("UNIT_DISPLAYPOWER", unitName)
      eventFrame:RegisterUnitEvent("UNIT_MAXPOWER", unitName)
      --eventFrame:RegisterUnitEvent("UNIT_HEALTH", unitName) -- Will be registered on demand, see hbc_unit:SetHealthCallback.
      --eventFrame:RegisterUnitEvent("UNIT_ABSORB_AMOUNT_CHANGED", unitName) -- Will be registered on demand.
      hbc_unit:FullUpdate()
      hbc_units[unitName] = hbc_unit
      hbc_unit:PrepareHealthBarTexture()
    end
  end
  addon:TrackPartyFrames()
end

function addon:GetUnit(unitName)
  return hbc_units[unitName]
end

-- Returns the units that use the settings of settingsName: "boss", "party" or the name of a single unit.
function addon:GetUnitsBySettingsName(settingsName)
  local units = {}
  for _, unitName in ipairs(unitGroups[settingsName] or {settingsName}) do
    table.insert(units, hbc_units[unitName])
  end
  return units
end

--Get all the implemented units of the games version
function addon:GetAllUnits()
  local units = {}
  for unitName, hbc_unit in pairs(hbc_units) do
    if hbc_unit then
      units[unitName] = hbc_unit
    end
  end
  return units
end

--[[
  The party units. They differ from the other units in three ways:
  - PartyFrame takes its member frames from a pool in every OnShow, so the frame of a unit can change.
  - Blizzard sets the texture of the health bar again whenever the art is updated, e.g. when the group changes.
  - In a vehicle the frame shows the vehicle, its health bar is not colored.
]]
local _, addonTable = ...
local addon = addonTable.addon
local globalUnitVariables = addonTable.globalUnitVariables

local MAX_PARTY_MEMBERS = MAX_PARTY_MEMBERS
local TextureKitConstants = TextureKitConstants

-- White "-Status" fills are tinted with the color, the plain atlases are Blizzard's defaults.
-- Desaturating the default atlas like on the other units does not work after reloading.
local ATLAS_PLAYER_STATUS = "UI-HUD-UnitFrame-Party-PortraitOn-Bar-Health-Status"
local ATLAS_PLAYER_DEFAULT = "UI-HUD-UnitFrame-Party-PortraitOn-Bar-Health"
local ATLAS_CHARACTER_STATUS = "UI-HUD-UnitFrame-CharacterFrameOnParty-PortraitOn-Bar-Health-Status"
local ATLAS_CHARACTER_DEFAULT = "UI-HUD-UnitFrame-CharacterFrameOnParty-PortraitOn-Bar-Health"

local unitPrototype = addonTable.unitPrototype
local partyUnit = setmetatable({}, unitPrototype.metatable)
partyUnit.metatable = { __index = partyUnit }
addonTable.partyUnitPrototype = partyUnit

local function get_frame_variables(memberFrame)
  local healthBarContainer = memberFrame.HealthBarContainer
  local powerBar = memberFrame.ManaBar
  return
  {
    frame = memberFrame,
    healthBar = healthBarContainer.HealthBar,
    healthBarMask = healthBarContainer.HealthBarMask,
    powerBar = powerBar,
    powerBarMask = powerBar.ManaBarMask,
    nameText = memberFrame.Name,
    healthTextLeft = healthBarContainer.LeftText,
    healthTextMiddle = healthBarContainer.CenterText,
    healthTextRight = healthBarContainer.RightText,
    powerBarTextLeft = powerBar.LeftText,
    powerBarTextMiddle = powerBar.CenterText,
    powerBarTextRight = powerBar.RightText,
    frameTexture = memberFrame.Texture,
  }
end

for i = 1, MAX_PARTY_MEMBERS do
  globalUnitVariables["party" .. i] = get_frame_variables(PartyFrame["MemberFrame" .. i])
end

function partyUnit:IsInVehicle()
  return self.frame.state == "vehicle"
end

function partyUnit:GetUnitDataFull()
  -- Edit Mode shows the player in the frames of missing party members.
  self.UnitId = self.frame.unit == "player" and "player" or self.eventUnitId
  unitPrototype.GetUnitDataFull(self)
end

function partyUnit:PrepareHealthBarForColoring()
  if not self.customHealthBarTexture then
    local isCharacterStyle = self.frame.frameType == "CharacterFrameOn"
    self.healthBarTexture:SetAtlas(isCharacterStyle and ATLAS_CHARACTER_STATUS or ATLAS_PLAYER_STATUS, TextureKitConstants.UseAtlasSize)
  end
  self:PrepareHealthBarTexture()
  self.healthBarPreparedForColoring = true
end

-- Replaced by the Textures module while it is enabled.
function partyUnit:RestoreHealthBarToDefault()
  if not self:IsInVehicle() then
    local isCharacterStyle = self.frame.frameType == "CharacterFrameOn"
    self.healthBarTexture:SetAtlas(isCharacterStyle and ATLAS_CHARACTER_DEFAULT or ATLAS_PLAYER_DEFAULT, TextureKitConstants.UseAtlasSize)
  end
  self.healthBarTexture:SetVertexColor(1, 1, 1)
  self.healthBarPreparedForColoring = false
end

function partyUnit:SetHealthBarTexture(path)
  self.customHealthBarTexture = path
  if not self:IsInVehicle() then
    unitPrototype.SetHealthBarTexture(self, path)
  end
end

function partyUnit:OnHealthBarTextureRemoved()
  self.customHealthBarTexture = nil
  -- The atlas has to be set again before the bar is colored.
  self.healthBarPreparedForColoring = false
end

function partyUnit:GetExtendedHealthBarColorUpdate(settings)
  local update, needsHealthUpdates = unitPrototype.GetExtendedHealthBarColorUpdate(self, settings)
  return function()
    if not self:IsInVehicle() then
      update()
    end
  end, needsHealthUpdates
end

-- Blizzard has set its own texture. SetAtlas keeps the vertex colors, so a vehicle would otherwise stay tinted.
function partyUnit:OnArtChanged()
  self.healthBarPreparedForColoring = false
  if self:IsInVehicle() then
    self.healthBarTexture:SetVertexColor(1, 1, 1)
  elseif self.customHealthBarTexture then
    self:SetHealthBarTexture(self.customHealthBarTexture)
  end
  self:FullUpdate()
end

local frameUnits = {} -- member frame -> hbc_unit
local hookedFrames = {}

local function on_art_changed(memberFrame)
  local hbc_unit = frameUnits[memberFrame]
  if hbc_unit then
    hbc_unit:OnArtChanged()
  end
end

-- PartyFrame:InitializePartyMemberFrames assigns the parent keys MemberFrame1..MAX_PARTY_MEMBERS.
local function assign_frames()
  for i = 1, MAX_PARTY_MEMBERS do
    local memberFrame = PartyFrame["MemberFrame" .. i]
    local hbc_unit = addon:GetUnit("party" .. i)
    Mixin(hbc_unit, get_frame_variables(memberFrame))
    hbc_unit.healthBarTexture = hbc_unit.healthBar:GetStatusBarTexture()
    hbc_unit.powerBarTexture = hbc_unit.powerBar:GetStatusBarTexture()
    frameUnits[memberFrame] = hbc_unit
    if not hookedFrames[memberFrame] then
      hookedFrames[memberFrame] = true
      hooksecurefunc(memberFrame, "ToPlayerArt", on_art_changed)
      -- Only used when frameType is "CharacterFrameOn"; currently no Blizzard code sets it, hooked for safety.
      hooksecurefunc(memberFrame, "ToCharacterStyleArt", on_art_changed)
      hooksecurefunc(memberFrame, "ToVehicleArt", on_art_changed)
    end
  end
end

-- Called once after the units were created.
function addon:TrackPartyFrames()
  assign_frames()
  hooksecurefunc(PartyFrame, "InitializePartyMemberFrames", function()
    assign_frames()
    -- The art was already updated, but for the previous unit of the frame.
    for i = 1, MAX_PARTY_MEMBERS do
      addon:GetUnit("party" .. i):OnArtChanged()
    end
  end)
end

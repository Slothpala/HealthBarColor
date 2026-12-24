-- The color modes are listed at hbc_unit:GetExtendedHealthBarColorUpdate.
local _, addonTable = ...

for _, settingsName in ipairs({"target", "targettarget", "focus", "focustarget", "party"}) do
  addonTable.newHealthBarModule(settingsName)
end

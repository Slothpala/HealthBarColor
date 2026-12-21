local addonName, addonTable = ...
local addon = addonTable.addon
local L = LibStub("AceLocale-3.0"):GetLocale(addonName)

local options =
{
  name = "",
  type = "group",
  childGroups = "tab",
  args =
  {
    ImportExportPofile =
    {
      order = 2,
      name = L["share_profile_title"],
      type = "group",
      args =
      {
        Header =
        {
          order = 1,
          name = L["share_profile_header"],
          type = "header",
        },
        Desc =
        {
          order = 2,
          name = L["share_profile_desc_row1"] .. "\n" .. L["share_profile_desc_row2"],
          fontSize = "medium",
          type = "description",
        },
        Textfield =
        {
          order = 3,
          name = L["share_profile_input_name"],
          desc = L["share_profile_input_desc"],
          type = "input",
          multiline = 20,
          width = "full",
          confirm = function()
              return L["share_profile_input_desc"]
          end,
          get = function()
              return addon:ShareProfile()
          end,
          set = function(self, input)
              -- No reload on an invalid input, it would clear the error message in the chat.
              if addon:ImportProfile(input) then
                ReloadUI()
              end
          end,
        },
      },
    },
  },
}

function addonTable:GetProfilesTabOptions()
  local profile_options = LibStub("AceDBOptions-3.0"):GetOptionsTable(addon.db)
  -- The switching itself is done by the base addon, these are only the options for it.
  LibStub("LibDualSpec-1.0"):EnhanceOptions(profile_options, addon.db)
  profile_options.order = 1
  options.args.profiles = profile_options
  return options
end

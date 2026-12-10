local _, ns = ...
local L = ns.L
local GetColor = ns.GetColor

local OptionsHeader = ns.OptionsHeader
local OptionsDesc = ns.OptionsDesc
local OptionsSpacer = ns.OptionsSpacer

--------------------------------------------------------------------------------
-- General Panel
--------------------------------------------------------------------------------

function ns.BuildGeneralOptions()
	return {
		type = "group",
		name = L["ADDON_TITLE"],
		args = {
			descDescription = OptionsDesc(L["OPTIONS_DESCRIPTION"], 1),

			spacerWelcome0 = OptionsSpacer(5),
			welcomeToggle = {
				type = "toggle",
				name = L["OPTIONS_WELCOME_NAME"],
				desc = L["OPTIONS_WELCOME_DESCRIPTION"],
				width = "full",
				order = 6,
				get = function()
					return ns.db and ns.db.profile.showWelcome
				end,
				set = function(_, v)
					ns.db.profile.showWelcome = v
				end,
			},

			-- /Commands
			spacerCommands0 = OptionsSpacer(7),
			headerCommands = OptionsHeader(L["OPTIONS_COMMANDS_HEADER"], 8),
			spacerCommands1 = OptionsSpacer(9),
			descCommands = OptionsDesc(
				GetColor("INFO") .. L["OPTIONS_COMMAND"] .. "|r" .. "  " .. L["OPTIONS_COMMAND_DESCRIPTION"],
				10
			),
		},
	}
end

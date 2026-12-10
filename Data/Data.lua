local ADDON_NAME, ns = ...
ns.L = LibStub("AceLocale-3.0"):GetLocale(ADDON_NAME)

--------------------------------------------------------------------------------
-- Constants
--------------------------------------------------------------------------------

--[[
    UI_ERROR_MESSAGE indexes shift between patches and clients, so the locked
    error is matched by its GlobalStrings name via GetGameMessageInfo. Herb and
    mine share one error and are matched by localized skill name instead.
]]
ns.ERROR_STRING_LOCKED_CHEST = "ERR_ITEM_LOCKED"

ns.ANNOUNCE_COOLDOWN = 5

-- The client measures a sent chat body in bytes, not characters.
ns.CHAT_MESSAGE_MAX_LENGTH = 255

--------------------------------------------------------------------------------
-- Output Channels
--------------------------------------------------------------------------------

--[[
    Single source of truth for output channels: Core derives its key -> command
    lookup and Options derives the dropdown and its Example line from this one
    table, so the list, its order, and the command mapping can't drift. Array
    order is dropdown order; keys are saved to the DB and never localized. Each
    row also carries the client's chat type (its ChatTypeInfo color), the
    GlobalStrings name of its line prefix (none for a numbered channel, whose
    prefix names the channel), and a fallback color. Adding a channel is one row
    here plus its OPTIONS_OUTPUT_* locale string.
]]
ns.OUTPUT_CHANNELS = {
	{
		key = "channel1",
		command = "/1",
		labelKey = "OPTIONS_OUTPUT_CHANNEL1",
		chatType = "CHANNEL1",
		color = "FFC0C0",
	},
	{
		key = "say",
		command = "/say",
		labelKey = "OPTIONS_OUTPUT_SAY",
		chatType = "SAY",
		prefix = "CHAT_SAY_GET",
		color = "FFFFFF",
	},
	{
		key = "yell",
		command = "/yell",
		labelKey = "OPTIONS_OUTPUT_YELL",
		chatType = "YELL",
		prefix = "CHAT_YELL_GET",
		color = "FF4040",
	},
	{
		key = "party",
		command = "/party",
		labelKey = "OPTIONS_OUTPUT_PARTY",
		chatType = "PARTY",
		prefix = "CHAT_PARTY_GET",
		color = "AAAAFF",
	},
	{
		key = "guild",
		command = "/guild",
		labelKey = "OPTIONS_OUTPUT_GUILD",
		chatType = "GUILD",
		prefix = "CHAT_GUILD_GET",
		color = "40FF40",
	},
}

-- Fallback when ns.db.profile.defaultOutput is unset or holds a stale key.
ns.DEFAULT_OUTPUT_CHANNEL = "channel1"

--------------------------------------------------------------------------------
-- URLs
--------------------------------------------------------------------------------

ns.LINKS = {
	CURSEFORGE = "https://www.curseforge.com/wow/addons/come-get-it",
	GITHUB = "https://github.com/Gogo1951/Come-and-Get-It",
	DISCORD = "https://discord.gg/eh8hKq992Q",
	WAGO = "https://addons.wago.io/addons/come-and-get-it",
}

-- The add-on Come & Get It's final release points players to (Handover-Kit's PointTo).
ns.HANDOVER_TARGET = {
	folder = "TrackingEye",
	title = "Tracking Eye",
	url = "https://www.curseforge.com/wow/addons/tracking-eye-revisited",
}

--------------------------------------------------------------------------------
-- Options Registry
--------------------------------------------------------------------------------

-- Stable AceConfig registry names; referenced by NotifyChange, never built inline or localized.
ns.OPTIONS_REGISTRY = {
	General = ADDON_NAME,
	Callouts = ADDON_NAME .. "_Callouts",
	Profiles = ADDON_NAME .. "_Profiles",
	FeedbackSupport = ADDON_NAME .. "_FeedbackSupport",
	Diagnostics = ADDON_NAME .. "_Diagnostics",
}

--------------------------------------------------------------------------------
-- Options Grid
--------------------------------------------------------------------------------

-- Label-beside-control rows: label plus control always total ns.OPTIONS_ROW_WIDTH.

ns.OPTIONS_ROW_WIDTH = 3.4
ns.OPTIONS_LABEL_WIDTH = 2.1
ns.OPTIONS_CONTROL_WIDTH = ns.OPTIONS_ROW_WIDTH - ns.OPTIONS_LABEL_WIDTH
ns.OPTIONS_REMOVE_ICON_WIDTH = 0.25 -- the item lists' remove column, sized to its icon
ns.OPTIONS_SUB_INDENT_WIDTH = 0.115 -- the blank cell a sub-option row leads with

--------------------------------------------------------------------------------
-- Colors
--------------------------------------------------------------------------------

-- Raw hex only; the derived COLORS table and ns.GetColor live in Features/Utilities.lua.
ns.PALETTE = {
	TITLE = "FFD100", -- Gold: Titles, Headers, Section Names, Field Titles
	INFO = "00BBFF", -- Blue: Interactions, Toggles, Links, Keybinds, Slash Commands
	BODY = "FFFFFF", -- White: Descriptions, Options Body Text
	HELP = "CCCCCC", -- Silver: Pro Tips, Helper Text
	TEXT = "FFFFFF", -- White: Messages, Values, Spell Names
	ON = "33CC33", -- Green: On
	OFF = "CC3333", -- Red: Off
	SEPARATOR = "AAAAAA", -- Gray: Separators, Dividers
	MUTED = "808080", -- Dark Gray: Meta-data, Version Numbers
}

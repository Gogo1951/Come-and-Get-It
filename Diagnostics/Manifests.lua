local _, ns = ...

-- luacheck: read globals C_Item C_Timer ChatTypeInfo GetChannelName GetCVar IsAddOnLoaded SetCVar

local GetClientHeader = ns.GetDiagnosticClientHeader
local L = ns.L

--------------------------------------------------------------------------------
-- API Endpoints
--------------------------------------------------------------------------------

--[[
    Existence and shape checks only: read-only, no side effects, no protected
    calls. One row per API Come & Get It actually calls or guards, wherever it
    lives -- nothing incidental, and nothing the add-on does not use.

    Handover-Kit's add-on check is a modern/legacy pair (C_AddOns.IsAddOnLoaded,
    else the global IsAddOnLoaded), so both halves are listed. A FAIL on one
    half is the report working rather than a defect: the pair is what tells a
    bug report which branch that client actually took. Never drop the half that
    fails on the client in front of you -- that is the half carrying the answer.
]]
ns.DIAGNOSTIC_API_CHECKS = {
	-- { label, testFunction }
	{
		"C_AddOns.GetAddOnMetadata",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.GetAddOnMetadata) == "function"
		end,
	},
	{
		"C_AddOns.GetAddOnInfo",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.GetAddOnInfo) == "function"
		end,
	},
	{
		"C_AddOns.GetNumAddOns",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.GetNumAddOns) == "function"
		end,
	},
	-- Handover-Kit asks whether Tracking Eye is loaded before pointing players to it.
	{
		"C_AddOns.IsAddOnLoaded",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.IsAddOnLoaded) == "function"
		end,
	},
	{
		"IsAddOnLoaded",
		function()
			return type(IsAddOnLoaded) == "function"
		end,
	},
	{
		"C_Seasons.GetActiveSeason",
		function()
			return type(C_Seasons) == "table" and type(C_Seasons.GetActiveSeason) == "function"
		end,
	},
	{
		"Enum.SeasonID.SeasonOfDiscovery",
		function()
			return type(Enum) == "table" and type(Enum.SeasonID) == "table" and Enum.SeasonID.SeasonOfDiscovery ~= nil
		end,
	},
	{
		"Settings.OpenToCategory",
		function()
			return type(Settings) == "table" and type(Settings.OpenToCategory) == "function"
		end,
	},
	-- The callout's gates (CanAnnounce in Features/Core.lua).
	{
		"IsInInstance",
		function()
			return type(IsInInstance) == "function"
		end,
	},
	{
		"InCombatLockdown",
		function()
			return type(InCombatLockdown) == "function"
		end,
	},
	-- The locked-chest match reads the error's GlobalStrings name (ns.MatchError).
	{
		"GetGameMessageInfo",
		function()
			return type(GetGameMessageInfo) == "function"
		end,
	},
	-- The position chain AnnounceNode walks, also read by the Callouts example line.
	{
		"C_Map.GetBestMapForUnit",
		function()
			return type(C_Map) == "table" and type(C_Map.GetBestMapForUnit) == "function"
		end,
	},
	{
		"C_Map.GetPlayerMapPosition",
		function()
			return type(C_Map) == "table" and type(C_Map.GetPlayerMapPosition) == "function"
		end,
	},
	{
		"C_Map.GetMapInfo",
		function()
			return type(C_Map) == "table" and type(C_Map.GetMapInfo) == "function"
		end,
	},
	-- The node's name and the bag-lockbox check, read off the tooltip.
	{
		"GameTooltip.IsShown",
		function()
			return type(GameTooltip) == "table" and type(GameTooltip.IsShown) == "function"
		end,
	},
	{
		"GameTooltip.GetItem",
		function()
			return type(GameTooltip) == "table" and type(GameTooltip.GetItem) == "function"
		end,
	},
	{
		"GameTooltipTextLeft1",
		function()
			return type(GameTooltipTextLeft1) == "table" and type(GameTooltipTextLeft1.GetText) == "function"
		end,
	},
	-- Writing the callout into the chat box.
	{
		"ChatFrameUtil.GetActiveWindow",
		function()
			return type(ChatFrameUtil) == "table" and type(ChatFrameUtil.GetActiveWindow) == "function"
		end,
	},
	{
		"ChatFrameUtil.OpenChat",
		function()
			return type(ChatFrameUtil) == "table" and type(ChatFrameUtil.OpenChat) == "function"
		end,
	},
	{
		"ChatFrame1",
		function()
			return type(ChatFrame1) == "table"
		end,
	},
	-- The Callouts panel's example line: the sample herb, channel 1's name and the channel colors.
	{
		"C_Item.GetItemNameByID",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemNameByID) == "function"
		end,
	},
	{
		"C_Item.RequestLoadItemDataByID",
		function()
			return type(C_Item) == "table" and type(C_Item.RequestLoadItemDataByID) == "function"
		end,
	},
	{
		"GetChannelName",
		function()
			return type(GetChannelName) == "function"
		end,
	},
	{
		"ChatTypeInfo",
		function()
			return type(ChatTypeInfo) == "table"
		end,
	},
	{
		"C_Timer.After",
		function()
			return type(C_Timer) == "table" and type(C_Timer.After) == "function"
		end,
	},
	{
		"C_EventUtils.IsEventValid",
		function()
			return type(C_EventUtils) == "table" and type(C_EventUtils.IsEventValid) == "function"
		end,
	},
	{
		"GetCVar",
		function()
			return type(GetCVar) == "function"
		end,
	},
	{
		"SetCVar",
		function()
			return type(SetCVar) == "function"
		end,
	},
}

--------------------------------------------------------------------------------
-- Callout Context
--------------------------------------------------------------------------------

--[[
    Every reason a right-click on a node can end in silence, in the order
    Features/Core.lua checks them: CanAnnounce's gates, then ns.MatchError's
    tables, then AnnounceNode's position, tooltip and chat-box checks, then the
    output channel the line is written to. The match tables and the last
    callout's time come from ns.GetCalloutState, the read-only accessor in
    Core, so the report shows the values the handler acts on. Read-only.
]]

-- The add-on's own example reports, appended to the shared Event Log intro.
ns.DiagnosticsStrings.EVENT_LOG_EXAMPLES = "Best for 'I right-clicked a node and nothing happened' reports."

local function YesNo(value)
	return value and "yes" or "no"
end

-- Handover-Kit's own check: C_AddOns.IsAddOnLoaded, else the global.
local function AddOnLoaded(folder)
	if type(C_AddOns) == "table" and type(C_AddOns.IsAddOnLoaded) == "function" then
		return C_AddOns.IsAddOnLoaded(folder) and true or false
	end
	return type(IsAddOnLoaded) == "function" and IsAddOnLoaded(folder) and true or false
end

-- The manifest row for a saved output key, or nil when the key is stale.
local function OutputChannel(key)
	for _, channel in ipairs(ns.OUTPUT_CHANNELS) do
		if channel.key == key then
			return channel
		end
	end
	return nil
end

local function SortedKeys(tbl)
	local keys = {}
	for key in pairs(tbl) do
		keys[#keys + 1] = key
	end
	table.sort(keys)
	return keys
end

local function AppendSettings(lines)
	local db = ns.db
	lines[#lines + 1] =
		string.format("Database open: %s, profile: %s", YesNo(db), tostring(db and db:GetCurrentProfile() or nil))
	local saved = db and db.profile.defaultOutput
	local channel = OutputChannel(saved)
	if channel then
		lines[#lines + 1] = string.format("Default Output: %s (writes %s)", saved, channel.command)
	else
		local fallback = OutputChannel(ns.DEFAULT_OUTPUT_CHANNEL)
		lines[#lines + 1] = string.format(
			"Default Output: %s (not a known channel, falls back to %s)",
			tostring(saved),
			fallback and fallback.command or "NONE"
		)
	end
	lines[#lines + 1] = string.format("Welcome message: %s", db and (db.profile.showWelcome and "on" or "off") or "?")
end

local function AppendGates(lines, lastAnnounce)
	local inInstance, instanceType = IsInInstance()
	lines[#lines + 1] = string.format(
		"In an instance: %s (%s), callouts are off in instances",
		YesNo(inInstance),
		tostring(instanceType)
	)
	lines[#lines + 1] = string.format("In combat: %s, callouts are off in combat", YesNo(InCombatLockdown()))
	if lastAnnounce == 0 then
		lines[#lines + 1] = string.format("Last callout: none this session (cooldown %ds)", ns.ANNOUNCE_COOLDOWN)
	else
		local elapsed = GetTime() - lastAnnounce
		local left = ns.ANNOUNCE_COOLDOWN - elapsed
		lines[#lines + 1] = string.format(
			"Last callout: %.1fs ago (cooldown %ds): %s",
			elapsed,
			ns.ANNOUNCE_COOLDOWN,
			left > 0 and string.format("%.1fs left", left) or "ready"
		)
	end
end

local function AppendMatching(lines, errorMapping, skillMatches)
	lines[#lines + 1] =
		string.format("GetGameMessageInfo: %s", type(GetGameMessageInfo) == "function" and "present" or "MISSING")
	for _, stringId in ipairs(SortedKeys(errorMapping)) do
		lines[#lines + 1] = string.format(
			"Error %s -> %s, text: %s",
			stringId,
			errorMapping[stringId].formatKey,
			tostring(_G[stringId])
		)
	end
	lines[#lines + 1] = string.format("MATCH_HERB: %s", tostring(L["MATCH_HERB"]))
	lines[#lines + 1] = string.format("MATCH_MINE: %s", tostring(L["MATCH_MINE"]))
	for _, name in ipairs(SortedKeys(skillMatches)) do
		lines[#lines + 1] = string.format("Matches %q -> %s", name, skillMatches[name].formatKey)
	end
end

local function AppendPosition(lines)
	local mapID = C_Map.GetBestMapForUnit("player")
	lines[#lines + 1] = string.format("C_Map.GetBestMapForUnit: %s", tostring(mapID))
	if not mapID then
		lines[#lines + 1] = "    no map, so callouts stay silent here"
		return
	end
	local position = C_Map.GetPlayerMapPosition(mapID, "player")
	if not position then
		lines[#lines + 1] = "    position: nil, so callouts stay silent here"
	elseif position.x == 0 and position.y == 0 then
		lines[#lines + 1] = "    position: 0, 0, so callouts stay silent here"
	else
		lines[#lines + 1] = string.format("    position: %.1f, %.1f", position.x * 100, position.y * 100)
	end
	local info = C_Map.GetMapInfo(mapID)
	lines[#lines + 1] = string.format("    map name: %s", tostring(info and info.name or nil))
end

local function AppendTooltip(lines)
	local shown = GameTooltip:IsShown() and true or false
	local itemName, itemLink = GameTooltip:GetItem()
	lines[#lines + 1] = string.format(
		"Tooltip shown now: %s, first line: %s, shows an item: %s",
		YesNo(shown),
		tostring(shown and GameTooltipTextLeft1:GetText() or nil),
		YesNo(itemName ~= nil or itemLink ~= nil)
	)
	lines[#lines + 1] =
		"    the node's name is read when its error fires; the Event Log's GetNodeName line shows that read"
end

local function AppendChat(lines)
	lines[#lines + 1] =
		string.format("Chat draft open: %s, a callout never writes over one", YesNo(ChatFrameUtil.GetActiveWindow()))
	local channelID, channelName = GetChannelName(1)
	lines[#lines + 1] = string.format(
		"Channel 1: %s",
		channelName and string.format("%s. %s", tostring(channelID), channelName) or "not joined"
	)
	lines[#lines + 1] = string.format("Chat limit: %d bytes", ns.CHAT_MESSAGE_MAX_LENGTH)
end

function ns:BuildCalloutContextReport()
	local lines = { GetClientHeader(), "" }
	local lastAnnounce, errorMapping, skillMatches = ns.GetCalloutState()

	AppendSettings(lines)
	lines[#lines + 1] = ""
	AppendGates(lines, lastAnnounce)
	lines[#lines + 1] = ""
	AppendMatching(lines, errorMapping, skillMatches)
	lines[#lines + 1] = ""
	AppendPosition(lines)
	lines[#lines + 1] = ""
	AppendTooltip(lines)
	lines[#lines + 1] = ""
	AppendChat(lines)

	lines[#lines + 1] = ""
	local target = ns.HANDOVER_TARGET
	lines[#lines + 1] = string.format(
		"%s loaded: %s, the login popup pointing to it shows only while it isn't",
		target.title,
		YesNo(AddOnLoaded(target.folder))
	)

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Game Names
--------------------------------------------------------------------------------

--[[
    One row per game string or record Come & Get It shows or matches:
    ERR_ITEM_LOCKED, the locked-chest error the match keys on; each output
    channel's line prefix from ns.OUTPUT_CHANNELS, which the Callouts example
    line formats; the sample herb that line names by item ID; and channel 1's
    name, which the example line shows for the default output. A row whose name
    loads late adds request, which the report calls and polls.
]]
local function UiLabel(constant)
	return {
		constant = constant,
		kind = "uiLabel",
		id = constant,
		lookup = function()
			return _G[constant]
		end,
	}
end

-- Mirrors SAMPLE_HERB_ITEM_ID in Options/Options-Callouts.lua (Peacebloom).
local SAMPLE_HERB_ITEM_ID = 2447

ns.DIAGNOSTIC_NAME_LOOKUPS = {
	-- { constant, kind, id, lookup, request }
	UiLabel(ns.ERROR_STRING_LOCKED_CHEST),
}

for _, channel in ipairs(ns.OUTPUT_CHANNELS) do
	if channel.prefix then
		table.insert(ns.DIAGNOSTIC_NAME_LOOKUPS, UiLabel(channel.prefix))
	end
end

table.insert(ns.DIAGNOSTIC_NAME_LOOKUPS, {
	constant = "SAMPLE_HERB_ITEM_ID",
	kind = "item",
	id = SAMPLE_HERB_ITEM_ID,
	lookup = function()
		return C_Item.GetItemNameByID(SAMPLE_HERB_ITEM_ID)
	end,
	request = function()
		C_Item.RequestLoadItemDataByID(SAMPLE_HERB_ITEM_ID)
	end,
})

table.insert(ns.DIAGNOSTIC_NAME_LOOKUPS, {
	constant = "CHANNEL1",
	kind = "channel",
	id = 1,
	lookup = function()
		return (select(2, GetChannelName(1)))
	end,
})

--------------------------------------------------------------------------------
-- Validate Data Sources
--------------------------------------------------------------------------------

-- Come & Get It ships no data files, so there is nothing to validate and no Data tab.
ns.DIAGNOSTIC_DATA_SOURCES = {}

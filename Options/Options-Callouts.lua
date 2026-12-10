-- luacheck: read globals C_Item ChatTypeInfo GetChannelName GetRealZoneText GetUnitName RAID_CLASS_COLORS UnitClass
local _, ns = ...
local L = ns.L
local GetColor = ns.GetColor

local OptionsDesc = ns.OptionsDesc
local OptionsSpacer = ns.OptionsSpacer
local OptionsRowLabel = ns.OptionsRowLabel

--------------------------------------------------------------------------------
-- Output Channel Dropdown
--------------------------------------------------------------------------------

-- Derived from the OUTPUT_CHANNELS manifest (Data.lua); labels resolved once at load.
local OUTPUT_VALUES = {}
local OUTPUT_SORTING = {}
for index, channel in ipairs(ns.OUTPUT_CHANNELS) do
	OUTPUT_VALUES[channel.key] = L[channel.labelKey]
	OUTPUT_SORTING[index] = channel.key
end

--------------------------------------------------------------------------------
-- Example Line
--------------------------------------------------------------------------------

-- Peacebloom: its item shares the herb node's name, so the client can name it by ID.
local SAMPLE_HERB_ITEM_ID = 2447
local SAMPLE_X, SAMPLE_Y = "45", "62"

local CHANNEL_BY_KEY = {}
for _, channel in ipairs(ns.OUTPUT_CHANNELS) do
	CHANNEL_BY_KEY[channel.key] = channel
end

-- Nil until the client has the item loaded; the next repaint fills it in.
local function HerbName()
	return C_Item.GetItemNameByID(SAMPLE_HERB_ITEM_ID)
end

local function ZoneName()
	local mapID = C_Map.GetBestMapForUnit("player")
	local info = mapID and C_Map.GetMapInfo(mapID)
	return (info and info.name) or GetRealZoneText()
end

-- The channel's color as the player has set it, else the manifest's fallback.
local function ChannelHex(channel)
	local info = ChatTypeInfo and ChatTypeInfo[channel.chatType]
	if not info then
		return channel.color
	end
	return string.format("%02x%02x%02x", info.r * 255 + 0.5, info.g * 255 + 0.5, info.b * 255 + 0.5)
end

-- "[You]" in your class color; open re-colors the rest of the line after the name closes.
local function Sender(open)
	local _, classFile = UnitClass("player")
	local classColor = classFile and RAID_CLASS_COLORS and RAID_CLASS_COLORS[classFile]
	local hex = classColor and classColor.colorStr and string.sub(classColor.colorStr, 3) or "FFFFFF"
	return "[|cff" .. hex .. (GetUnitName("player") or "") .. "|r" .. open .. "]"
end

-- The herb callout as other players see it once sent to the picked channel.
local function SampleLine(channelKey)
	local channel = CHANNEL_BY_KEY[channelKey] or CHANNEL_BY_KEY[ns.DEFAULT_OUTPUT_CHANNEL]
	local herbName = HerbName()
	if not herbName then
		return ""
	end
	local message = ns:BuildAnnounceMessage("MSG_FORMAT_HERB", herbName, SAMPLE_X, SAMPLE_Y, ZoneName())
	if not message then
		return ""
	end

	local open = "|cff" .. ChannelHex(channel)
	local sender = Sender(open)
	local lead
	if channel.prefix then
		lead = string.format(_G[channel.prefix] or "%s: ", sender)
	else
		local id, name = GetChannelName(1)
		if name and name ~= "" then
			lead = "[" .. id .. ". " .. name .. "] " .. sender .. ": "
		else
			lead = "[1] " .. sender .. ": "
		end
	end
	return open .. lead .. message .. "|r"
end

--------------------------------------------------------------------------------
-- Callouts Panel
--------------------------------------------------------------------------------

function ns.BuildCalloutsOptions()
	C_Item.RequestLoadItemDataByID(SAMPLE_HERB_ITEM_ID)

	return {
		type = "group",
		name = L["TAB_CALLOUTS"],
		args = {
			descDescription = OptionsDesc(L["OPTIONS_CALLOUTS_DESCRIPTION"], 1),
			spacerOutput = OptionsSpacer(2),

			-- Default Output: caption and dropdown share one line, the helper sits under the dropdown.
			labelOutput = {
				type = "description",
				name = L["OPTIONS_OUTPUT_NAME"],
				desc = L["OPTIONS_OUTPUT_DESCRIPTION"],
				dialogControl = "InteractiveLabel",
				fontSize = "medium",
				width = ns.OPTIONS_LABEL_WIDTH,
				order = 3,
			},
			outputChannel = {
				type = "select",
				name = "",
				desc = L["OPTIONS_OUTPUT_DESCRIPTION"],
				style = "dropdown",
				width = ns.OPTIONS_CONTROL_WIDTH,
				order = 4,
				values = OUTPUT_VALUES,
				sorting = OUTPUT_SORTING,
				get = function()
					return (ns.db and ns.db.profile.defaultOutput) or ns.DEFAULT_OUTPUT_CHANNEL
				end,
				set = function(_, value)
					ns.db.profile.defaultOutput = value
				end,
			},
			helperOutputIndent = OptionsRowLabel(" ", 5, ns.OPTIONS_LABEL_WIDTH),
			helperOutput = OptionsRowLabel(
				GetColor("HELP") .. L["OPTIONS_OUTPUT_HELPER"] .. "|r",
				6,
				ns.OPTIONS_CONTROL_WIDTH
			),

			-- Example: closes the Default Output field set and follows the dropdown.
			exampleOutput = {
				type = "group",
				name = "",
				inline = true,
				order = 7,
				args = {
					space = OptionsSpacer(1),
					label = OptionsDesc(GetColor("HELP") .. L["SAMPLE_EXAMPLE"] .. "|r", 2),
					lines = {
						type = "group",
						name = "",
						inline = true,
						order = 3,
						args = {
							indent = {
								type = "description",
								name = " ",
								width = ns.OPTIONS_SUB_INDENT_WIDTH,
								order = 0,
							},
							line = {
								type = "description",
								name = function()
									return SampleLine(
										(ns.db and ns.db.profile.defaultOutput) or ns.DEFAULT_OUTPUT_CHANNEL
									)
								end,
								fontSize = "medium",
								width = ns.OPTIONS_ROW_WIDTH - ns.OPTIONS_SUB_INDENT_WIDTH,
								order = 1,
							},
						},
					},
				},
			},
		},
	}
end

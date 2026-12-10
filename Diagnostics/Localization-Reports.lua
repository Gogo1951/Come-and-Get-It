local _, ns = ...

-- luacheck: read globals C_Timer GetCVar

local GetClientHeader = ns.GetDiagnosticClientHeader
local CountKeys = ns.CountDiagnosticKeys
local D = ns.DiagnosticsStrings

--------------------------------------------------------------------------------
-- Locale Context
--------------------------------------------------------------------------------

function ns:BuildLocaleContextReport()
	local lines = { GetClientHeader(), "" }
	lines[#lines + 1] = string.format("GetLocale: %s", tostring(GetLocale()))
	lines[#lines + 1] = string.format("textLocale CVar: %s", tostring(GetCVar("textLocale")))
	lines[#lines + 1] = string.format("audioLocale CVar: %s", tostring(GetCVar("audioLocale")))
	lines[#lines + 1] = string.format("Locale keys (ns.L): %d", CountKeys(ns.L))
	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Game Names
--------------------------------------------------------------------------------

--[[
    One line per ns.DIAGNOSTIC_NAME_LOOKUPS row: the name this client returns
    through the row's own lookup, or NIL. A row with a request function names
    something that loads late, so the report asks for it and polls with
    Validate Data's cadence before settling it as NIL. Every timer carries the
    run's generation, so Stop retires the chain.
]]
local NAME_POLL_SECONDS = 0.5
local NAME_REASK_POLLS = 3
local NAME_MAX_IDLE_POLLS = 12

local nameRun = { generation = 0 }

-- The row's name, or nil and the message when its lookup throws.
local function ReadName(row)
	local ok, name = pcall(row.lookup)
	if not ok then
		return nil, tostring(name)
	end
	if name == nil or tostring(name) == "" then
		return nil, nil
	end
	return tostring(name), nil
end

-- Line breaks shown as a literal \n, and pipes escaped so links paste as text.
local function ShownText(text)
	local shown = text:gsub("\r?\n", "\\n")
	shown = shown:gsub("|", "||")
	return shown
end

local function PendingRows()
	local pending = {}
	for _, row in ipairs(ns.DIAGNOSTIC_NAME_LOOKUPS) do
		if row.request and not ReadName(row) then
			pending[#pending + 1] = row
		end
	end
	return pending
end

local function RequestRows(rows)
	for _, row in ipairs(rows) do
		pcall(row.request)
	end
end

local function FinishNames(run)
	local lines = { GetClientHeader(), "" }
	local missing = 0
	for _, row in ipairs(ns.DIAGNOSTIC_NAME_LOOKUPS) do
		local name, problem = ReadName(row)
		if not name then
			missing = missing + 1
		end
		lines[#lines + 1] = string.format(
			"[%s] %s (%s %s): %s",
			name and "OK" or "NIL",
			row.constant,
			row.kind,
			tostring(row.id),
			ShownText(name or problem or "")
		)
	end
	local onFinish = run.onFinish
	run.onFinish = nil
	if onFinish then
		onFinish(
			table.concat(lines, "\n"),
			missing == 0 and D.NAMES_ALL_FOUND or string.format(D.NAMES_SOME_NIL, missing)
		)
	end
end

local function ScheduleNames(run, delay, step)
	local generation = run.generation
	C_Timer.After(delay, function()
		if run.generation ~= generation then
			return
		end
		local ok, problem = pcall(step, run)
		if not ok then
			local onFinish = run.onFinish
			run.onFinish = nil
			run.generation = run.generation + 1
			if onFinish then
				onFinish(nil, nil, tostring(problem))
			end
		end
	end)
end

local function PollNames(run)
	local pending = PendingRows()
	if #pending == 0 then
		FinishNames(run)
		return
	end
	if #pending < run.pendingCount then
		run.pendingCount = #pending
		run.idlePolls = 0
	else
		run.idlePolls = run.idlePolls + 1
	end
	if run.idlePolls >= NAME_MAX_IDLE_POLLS then
		FinishNames(run)
		return
	end
	if run.idlePolls > 0 and run.idlePolls % NAME_REASK_POLLS == 0 then
		RequestRows(pending)
	end
	ScheduleNames(run, NAME_POLL_SECONDS, PollNames)
end

--[[
    onFinish(text, note) receives the finished report and its status note, or
    onFinish(nil, nil, problem) when a step threw. A stopped run never calls it.
]]
function ns:StartNameLookupReport(onFinish)
	nameRun.generation = nameRun.generation + 1
	nameRun.onFinish = onFinish
	nameRun.idlePolls = 0
	local pending = PendingRows()
	nameRun.pendingCount = #pending
	if #pending == 0 then
		ScheduleNames(nameRun, 0, FinishNames)
		return
	end
	RequestRows(pending)
	ScheduleNames(nameRun, NAME_POLL_SECONDS, PollNames)
end

function ns:StopNameLookupReport()
	nameRun.generation = nameRun.generation + 1
	nameRun.onFinish = nil
end

--------------------------------------------------------------------------------
-- Message Length
--------------------------------------------------------------------------------

-- The widest coordinates AnnounceNode writes: x and y rounded to whole percent.
local WIDEST_COORDINATE = "100"

-- Stands in for the node's name, which a callout reads off the tooltip the moment it fires.
local NODE_PLACEHOLDER = "<node>"

-- How far up the map tree the walk climbs before it gives up; real trees are a few levels deep.
local MAX_MAP_DEPTH = 10

--[[
    The longest map name this client knows, over every map under the top of
    the player's current map tree. A callout names the map
    C_Map.GetBestMapForUnit returns, so this is the most a callout can carry.
    Returns nil when the player's position has no map.
]]
local function LongestMapName()
	local mapID = C_Map.GetBestMapForUnit("player")
	local info = mapID and C_Map.GetMapInfo(mapID)
	if not info then
		return nil, 0
	end
	for _ = 1, MAX_MAP_DEPTH do
		local parent = info.parentMapID and info.parentMapID ~= 0 and C_Map.GetMapInfo(info.parentMapID)
		if not parent then
			break
		end
		info = parent
	end
	local longest, count = info.name or "", 1
	if type(C_Map.GetMapChildrenInfo) == "function" then
		for _, child in ipairs(C_Map.GetMapChildrenInfo(info.mapID, nil, true) or {}) do
			count = count + 1
			if child.name and #child.name > #longest then
				longest = child.name
			end
		end
	end
	return longest, count
end

-- Every MSG_FORMAT_* key a callout can use, read from Core's own match tables.
local function CalloutFormatKeys()
	local _, errorMapping, skillMatches = ns.GetCalloutState()
	local seen, keys = {}, {}
	for _, mappings in ipairs({ errorMapping, skillMatches }) do
		for _, mapping in pairs(mappings) do
			if not seen[mapping.formatKey] then
				seen[mapping.formatKey] = true
				keys[#keys + 1] = mapping.formatKey
			end
		end
	end
	table.sort(keys)
	return keys
end

--[[
    Each callout built through ns:BuildAnnounceMessage, the builder AnnounceNode
    uses, with the longest map name and the widest coordinates, and the bytes
    left for the node's name under the chat limit; OVER when nothing is left.
    The slash command in front of the line is not part of the sent message.
    Builds strings only: nothing is sent and the chat box is never opened.
]]
function ns:BuildMessageLengthReport()
	local lines = { GetClientHeader(), "" }
	local zone, mapCount = LongestMapName()
	if not zone then
		lines[#lines + 1] =
			"No map for your position, so no callout can be built here. Step outside and run this again."
		return table.concat(lines, "\n")
	end
	local limit = ns.CHAT_MESSAGE_MAX_LENGTH
	lines[#lines + 1] = string.format("Longest map name: %s (%d bytes, of %d maps)", zone, #zone, mapCount)
	lines[#lines + 1] = string.format("Chat limit: %d bytes", limit)
	lines[#lines + 1] = ""
	for _, key in ipairs(CalloutFormatKeys()) do
		local bare = ns:BuildAnnounceMessage(key, "", WIDEST_COORDINATE, WIDEST_COORDINATE, zone)
		if not bare then
			lines[#lines + 1] = string.format("[NIL] %s: no such locale string", key)
		else
			local room = limit - #bare
			lines[#lines + 1] = string.format(
				"[%s] %s: %d bytes before the node's name, %d left for it",
				room > 0 and "OK" or "OVER",
				key,
				#bare,
				room
			)
			local shown = ns:BuildAnnounceMessage(key, NODE_PLACEHOLDER, WIDEST_COORDINATE, WIDEST_COORDINATE, zone)
			lines[#lines + 1] = "    " .. ShownText(shown)
		end
	end
	return table.concat(lines, "\n")
end

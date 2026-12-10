local _, ns = ...
local L = ns.L
local GetColor = ns.GetColor

local OptionsHeader = ns.OptionsHeader
local OptionsDesc = ns.OptionsDesc
local OptionsSpacer = ns.OptionsSpacer
local OptionsRowLabel = ns.OptionsRowLabel

-- Link rows lead with a narrow label so the URL box gets most of the row.
local LINK_LABEL_WIDTH = 0.6

-- The mandated Level Up note, one description per paragraph, in display order.
local PARAGRAPHS = {
	"OPTIONS_LEVEL_UP_INTRO",
	"OPTIONS_LEVEL_UP_WAYS",
	"OPTIONS_LEVEL_UP_FEEDBACK",
	"OPTIONS_LEVEL_UP_FRIEND",
	"OPTIONS_LEVEL_UP_CURSEFORGE",
	"OPTIONS_LEVEL_UP_GITHUB",
	"OPTIONS_LEVEL_UP_THANKS",
}

-- { captionKey, linkKey }, in display order; URLs live in ns.LINKS (Data.lua).
local LINKS = {
	{ "OPTIONS_DISCORD", "DISCORD" },
	{ "OPTIONS_CURSEFORGE", "CURSEFORGE" },
	{ "OPTIONS_WAGO", "WAGO" },
	{ "OPTIONS_GITHUB", "GITHUB" },
}

--------------------------------------------------------------------------------
-- Feedback & Support Panel
--------------------------------------------------------------------------------

function ns.BuildFeedbackSupportOptions()
	local args = {}
	local order = 0
	local function nextOrder()
		order = order + 1
		return order
	end

	for index, key in ipairs(PARAGRAPHS) do
		if index > 1 then
			args["spacerParagraph" .. index] = OptionsSpacer(nextOrder())
		end
		args["descParagraph" .. index] = OptionsDesc(L[key], nextOrder())
	end

	args.spacerLinks = OptionsSpacer(nextOrder())
	args.headerLinks = OptionsHeader(L["OPTIONS_FEEDBACK_LINKS_HEADER"], nextOrder())

	for index, link in ipairs(LINKS) do
		local captionKey, linkKey = link[1], link[2]
		args["spacerLink" .. index] = OptionsSpacer(nextOrder())
		args["labelLink" .. index] =
			OptionsRowLabel(GetColor("TITLE") .. L[captionKey] .. "|r", nextOrder(), LINK_LABEL_WIDTH)
		args["inputLink" .. index] = {
			type = "input",
			name = "",
			order = nextOrder(),
			width = ns.OPTIONS_ROW_WIDTH - LINK_LABEL_WIDTH,
			get = function()
				return ns.LINKS[linkKey]
			end,
			set = function() end,
		}
	end

	args.spacerCopy = OptionsSpacer(nextOrder())
	args.descCopy = OptionsDesc(GetColor("HELP") .. L["OPTIONS_COPY_LINK"] .. "|r", nextOrder())

	args.spacerVersion = {
		type = "description",
		name = " ",
		width = "full",
		order = 998,
	}
	args.versionLine = {
		type = "description",
		name = GetColor("INFO") .. L["OPTIONS_VERSION"]:format(ns.Version) .. "|r",
		fontSize = "medium",
		order = 999,
	}

	return {
		type = "group",
		name = L["OPTIONS_LEVEL_UP_TITLE"],
		args = args,
	}
end

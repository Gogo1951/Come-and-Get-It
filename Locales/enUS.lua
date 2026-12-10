local L = LibStub("AceLocale-3.0"):NewLocale("ComeAndGetIt", "enUS", true)
if not L then
	return
end

--------------------------------------------------------------------------------
-- Add-on
--------------------------------------------------------------------------------

L["ADDON_TITLE"] = "Come & Get It"
L["ADDON_SHORT_NAME"] = "Come & Get It"

--------------------------------------------------------------------------------
-- Skill Names
--------------------------------------------------------------------------------

--[[
    Not display copy. MATCH_* must equal the profession skill names exactly as
    the game client displays them in this language: they are substring-matched
    against the client's error text, so a loose or stylized translation silently
    stops the add-on from detecting herbs and ore at all. Where this language's
    clients disagree on a name, list every one, separated by semicolons with no
    space on either side: a space there becomes part of the name.
]]

L["MATCH_HERB"] = "Herbalism"
L["MATCH_MINE"] = "Mining"

--------------------------------------------------------------------------------
-- Announcement Strings
--------------------------------------------------------------------------------

--[[
    Translator guidance. Each MSG_FORMAT_* string is the complete line sent to
    chat, picked by what the player could not interact with. The code fills four
    %s placeholders in this fixed order: node name, x coordinate, y coordinate,
    zone name. Reorder the sentence freely for your language, but never reorder,
    add, or drop placeholders.

    The greeting closes on "!" so the node name starts a fresh clause with nothing
    in front of it. That is load-bearing, not stylistic: no article or adjective
    has to agree with a name whose gender and number are unknown until runtime, and
    English dodges a/an ("an Iron Deposit" vs "a Gold Vein") for free. If your
    language reads better with an article, attach it to a fixed word rather than to
    the placeholder.

    Don't add a raid marker or the add-on name: WoW Forever blocks raid markers
    in chat, and the line reads as the player talking.
]]

L["MSG_FORMAT_LOCKED"] = "Hey Rogues! %s at %s, %s in %s."
L["MSG_FORMAT_HERB"] = "Hey Herbalists! %s at %s, %s in %s."
L["MSG_FORMAT_MINE"] = "Hey Miners! %s at %s, %s in %s."

--------------------------------------------------------------------------------
-- Chat
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"Version %s. Settings (including the option to disable this message) are under Options > AddOns > Come & Get It. Enjoying this add-on? Tell a friend, Favorite it on CurseForge, or Star it on GitHub. (="

L["CHAT_END_OF_SUPPORT"] =
	"End of Support. This add-on is now part of Tracking Eye, and this is its final release. Install Tracking Eye to keep getting updates, and then you can remove Come & Get It."

L["CHAT_TOO_LONG"] = "This draft is %d bytes, over the %d-byte chat limit. Shorten it before sending."

L["CHAT_OPTIONS_IN_COMBAT"] = "As a safety precaution, the Options Interface cannot be opened during combat."

--------------------------------------------------------------------------------
-- Handover
--------------------------------------------------------------------------------

L["HANDOVER_TAKEN_OVER"] = "{old} is now a part of {new}. All your settings migrated over, and {old} has been disabled."
L["HANDOVER_DISABLED_AGAIN"] = "{old} is now a part of {new}, so it has been disabled again."
L["HANDOVER_RELOAD"] = "Reload now to finish?"
L["HANDOVER_RELOAD_NOW"] = "Reload Now"
L["HANDOVER_LATER"] = "Later"
L["HANDOVER_INSTALL"] = "{old} is now a part of {new}. Install {new} to keep getting updates."
L["HANDOVER_COPY_HINT"] = "Press {keys} to copy the link."
L["HANDOVER_OKAY"] = "Okay"

--------------------------------------------------------------------------------
-- Options Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"Found an herb you can't pick, a mineral vein you can't mine, or a locked treasure chest with no Rogue in sight? Right-click it, and Come & Get It creates a message you can use to share or broadcast the coordinates. Being a hero has never been so easy."

L["OPTIONS_WELCOME_NAME"] = "Enable Welcome Message"
L["OPTIONS_WELCOME_DESCRIPTION"] = "Prints the welcome message in chat when you log in."

L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/cgi"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Opens the Options Interface for this add-on."

L["TAB_CALLOUTS"] = "Callouts"
L["OPTIONS_CALLOUTS_DESCRIPTION"] =
	"When you Right-Click something you can't gather or open, Come & Get It puts a callout in your chat box, ready to send."

L["OPTIONS_OUTPUT_NAME"] = "Default Output"
L["OPTIONS_OUTPUT_DESCRIPTION"] = "Picks the chat channel your draft opens in."
L["OPTIONS_OUTPUT_HELPER"] = "Local (/1) reaches the whole zone, but only players on your current layer."

L["SAMPLE_EXAMPLE"] = "Example"

L["OPTIONS_OUTPUT_CHANNEL1"] = "Local (/1)"
L["OPTIONS_OUTPUT_SAY"] = "Say"
L["OPTIONS_OUTPUT_YELL"] = "Yell"
L["OPTIONS_OUTPUT_PARTY"] = "Party"
L["OPTIONS_OUTPUT_GUILD"] = "Guild"

L["OPTIONS_LEVEL_UP_TITLE"] = "Help Come & Get It Level Up"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"This add-on was built by players who love this game and want to make it as fun as possible for everyone. We'll never ask for donations. The real satisfaction comes from knowing our work makes the game a little better for you. If it does, we'd love to hear about it!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Here are a few ways you can help us reach more players."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Share Feedback: Found a bug or have an idea? Let us know on Discord. Your feedback helps us improve the add-on, and pull requests are always welcome."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Tell a Friend: Know someone who might enjoy this add-on? Tell them about it. Word of mouth helps more players discover great add-ons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Favorite on CurseForge: Open the CurseForge link below, sign in, and click the star beneath the Download button. Favorites help more players discover the add-on."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Star on GitHub: Open the GitHub link below, sign in, and click Star in the top right. Stars help the project qualify for more free developer tools."
L["OPTIONS_LEVEL_UP_THANKS"] = "Thanks for choosing Come & Get It!"

L["OPTIONS_FEEDBACK"] = "Feedback & Support"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Feedback & Support Links"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "To copy a link, click its box, then press Ctrl+A and Ctrl+C."

L["OPTIONS_VERSION"] = "Version %s"

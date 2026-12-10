local L = LibStub("AceLocale-3.0"):NewLocale("ComeAndGetIt", "zhTW")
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

L["MATCH_HERB"] = "草藥學"
L["MATCH_MINE"] = "採礦"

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

L["MSG_FORMAT_LOCKED"] = "盜賊們！%s，座標 %s, %s（%s）。"
L["MSG_FORMAT_HERB"] = "草藥學家們！%s，座標 %s, %s（%s）。"
L["MSG_FORMAT_MINE"] = "礦工們！%s，座標 %s, %s（%s）。"

--------------------------------------------------------------------------------
-- Chat
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"版本 %s。設定（包含停用此訊息的選項）位於 選項 > 插件 > Come & Get It。喜歡這個插件嗎？告訴你的朋友，在 CurseForge 上收藏它，或在 GitHub 上為它加星。(="

L["CHAT_END_OF_SUPPORT"] =
	"停止支援。本插件現已成為 Tracking Eye 的一部分，這是它的最後一個版本。安裝 Tracking Eye 即可繼續獲得更新，之後你就可以移除 Come & Get It 了。"

L["CHAT_TOO_LONG"] = "此草稿為 %d 位元組，超過了 %d 位元組的聊天上限。請在傳送前縮短。"

L["CHAT_OPTIONS_IN_COMBAT"] = "出於安全考量，戰鬥中無法開啟選項介面。"

--------------------------------------------------------------------------------
-- Handover
--------------------------------------------------------------------------------

L["HANDOVER_TAKEN_OVER"] =
	"{old} 現已成為 {new} 的一部分。你的所有設定都已轉移過去，{old} 已被停用。"
L["HANDOVER_DISABLED_AGAIN"] = "{old} 現已成為 {new} 的一部分，因此已再次停用。"
L["HANDOVER_RELOAD"] = "現在重新載入以完成嗎？"
L["HANDOVER_RELOAD_NOW"] = "立即重新載入"
L["HANDOVER_LATER"] = "稍後"
L["HANDOVER_INSTALL"] = "{old} 現已成為 {new} 的一部分。安裝 {new} 即可繼續獲得更新。"
L["HANDOVER_COPY_HINT"] = "按下 {keys} 複製連結。"
L["HANDOVER_OKAY"] = "確定"

--------------------------------------------------------------------------------
-- Options Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"發現了採不了的草藥、挖不了的礦脈，或是一個上了鎖的寶箱，附近卻沒有盜賊？右鍵點擊它，Come & Get It 就會產生一則訊息，供你分享或廣播座標。當英雄從未如此輕鬆。"

L["OPTIONS_WELCOME_NAME"] = "啟用歡迎訊息"
L["OPTIONS_WELCOME_DESCRIPTION"] = "登入時在聊天視窗印出歡迎訊息。"

L["OPTIONS_COMMANDS_HEADER"] = "/指令"
L["OPTIONS_COMMAND"] = "/cgi"
L["OPTIONS_COMMAND_DESCRIPTION"] = "開啟此插件的選項介面。"

L["TAB_CALLOUTS"] = "喊話"
L["OPTIONS_CALLOUTS_DESCRIPTION"] =
	"當你右鍵點擊無法採集或開啟的目標時，Come & Get It 會在你的聊天輸入框中放入一則喊話，隨時可以傳送。"

L["OPTIONS_OUTPUT_NAME"] = "預設輸出"
L["OPTIONS_OUTPUT_DESCRIPTION"] = "選擇草稿要開啟的聊天頻道。"
L["OPTIONS_OUTPUT_HELPER"] = "本地 (/1) 涵蓋整個區域，但只有與你同層的玩家能看到。"

L["SAMPLE_EXAMPLE"] = "範例"

L["OPTIONS_OUTPUT_CHANNEL1"] = "本地 (/1)"
L["OPTIONS_OUTPUT_SAY"] = "說"
L["OPTIONS_OUTPUT_YELL"] = "大喊"
L["OPTIONS_OUTPUT_PARTY"] = "隊伍"
L["OPTIONS_OUTPUT_GUILD"] = "公會"

L["OPTIONS_LEVEL_UP_TITLE"] = "幫助 Come & Get It 升級"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"這個插件由熱愛這款遊戲、希望讓每個人都玩得盡可能開心的玩家打造。我們永遠不會請求捐款。真正的滿足感來自於知道我們的工作讓你的遊戲體驗變得更好一點。如果確實如此，我們很想聽聽你的想法！"
L["OPTIONS_LEVEL_UP_WAYS"] = "以下是幾種幫助我們接觸到更多玩家的方式。"
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• 分享回饋：發現了問題或有新想法？請在 Discord 上告訴我們。你的回饋能幫助我們改進插件，也隨時歡迎提交拉取請求。"
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• 告訴朋友：認識可能會喜歡這個插件的人嗎？跟他們說說吧。口碑能幫助更多玩家發現優秀的插件。"
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• 在 CurseForge 上收藏：開啟下方的 CurseForge 連結，登入後點擊 Download 按鈕下方的星號。收藏能幫助更多玩家發現這個插件。"
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• 在 GitHub 上加星：開啟下方的 GitHub 連結，登入後點擊右上角的 Star。星號能幫助專案獲得更多免費開發者工具的資格。"
L["OPTIONS_LEVEL_UP_THANKS"] = "感謝你選擇 Come & Get It！"

L["OPTIONS_FEEDBACK"] = "回饋與支援"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "回饋與支援連結"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "要複製連結，請點擊其輸入框，然後按 Ctrl+A 和 Ctrl+C。"

L["OPTIONS_VERSION"] = "版本 %s"

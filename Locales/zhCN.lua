local L = LibStub("AceLocale-3.0"):NewLocale("ComeAndGetIt", "zhCN")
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

L["MATCH_HERB"] = "草药学"
L["MATCH_MINE"] = "采矿"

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

L["MSG_FORMAT_LOCKED"] = "潜行者们！%s，坐标 %s, %s（%s）。"
L["MSG_FORMAT_HERB"] = "草药师们！%s，坐标 %s, %s（%s）。"
L["MSG_FORMAT_MINE"] = "矿工们！%s，坐标 %s, %s（%s）。"

--------------------------------------------------------------------------------
-- Chat
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"版本 %s。设置（包括禁用此消息的选项）位于 选项 > 插件 > Come & Get It。喜欢这个插件吗？告诉你的朋友，在 CurseForge 上收藏它，或在 GitHub 上为它加星。(="

L["CHAT_END_OF_SUPPORT"] =
	"停止支持。本插件现已成为 Tracking Eye 的一部分，这是它的最后一个版本。安装 Tracking Eye 即可继续获得更新，之后你就可以移除 Come & Get It 了。"

L["CHAT_TOO_LONG"] = "此草稿为 %d 字节，超过了 %d 字节的聊天上限。请在发送前缩短。"

L["CHAT_OPTIONS_IN_COMBAT"] = "出于安全考虑，战斗中无法打开选项界面。"

--------------------------------------------------------------------------------
-- Handover
--------------------------------------------------------------------------------

L["HANDOVER_TAKEN_OVER"] =
	"{old} 现已成为 {new} 的一部分。你的所有设置都已迁移过去，{old} 已被禁用。"
L["HANDOVER_DISABLED_AGAIN"] = "{old} 现已成为 {new} 的一部分，因此已被再次禁用。"
L["HANDOVER_RELOAD"] = "现在重新加载以完成吗？"
L["HANDOVER_RELOAD_NOW"] = "立即重新加载"
L["HANDOVER_LATER"] = "稍后"
L["HANDOVER_INSTALL"] = "{old} 现已成为 {new} 的一部分。安装 {new} 即可继续获得更新。"
L["HANDOVER_COPY_HINT"] = "按 {keys} 复制链接。"
L["HANDOVER_OKAY"] = "确定"

--------------------------------------------------------------------------------
-- Options Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"发现了采不了的草药、挖不了的矿脉，或是一个上了锁的宝箱，附近却没有潜行者？右键点击它，Come & Get It 就会生成一条消息，供你分享或广播坐标。当英雄从未如此轻松。"

L["OPTIONS_WELCOME_NAME"] = "启用欢迎消息"
L["OPTIONS_WELCOME_DESCRIPTION"] = "登录时在聊天窗口打印欢迎消息。"

L["OPTIONS_COMMANDS_HEADER"] = "/命令"
L["OPTIONS_COMMAND"] = "/cgi"
L["OPTIONS_COMMAND_DESCRIPTION"] = "打开此插件的选项界面。"

L["TAB_CALLOUTS"] = "喊话"
L["OPTIONS_CALLOUTS_DESCRIPTION"] =
	"当你右键点击无法采集或打开的目标时，Come & Get It 会在你的聊天输入框中放入一条喊话，随时可以发送。"

L["OPTIONS_OUTPUT_NAME"] = "默认输出"
L["OPTIONS_OUTPUT_DESCRIPTION"] = "选择草稿要打开的聊天频道。"
L["OPTIONS_OUTPUT_HELPER"] = "本地 (/1) 覆盖整个区域，但只有与你同层的玩家能看到。"

L["SAMPLE_EXAMPLE"] = "示例"

L["OPTIONS_OUTPUT_CHANNEL1"] = "本地 (/1)"
L["OPTIONS_OUTPUT_SAY"] = "说"
L["OPTIONS_OUTPUT_YELL"] = "大喊"
L["OPTIONS_OUTPUT_PARTY"] = "小队"
L["OPTIONS_OUTPUT_GUILD"] = "公会"

L["OPTIONS_LEVEL_UP_TITLE"] = "帮助 Come & Get It 升级"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"这个插件由热爱这款游戏、希望让每个人都玩得尽可能开心的玩家打造。我们永远不会请求捐款。真正的满足感来自于知道我们的工作让你的游戏体验变得更好一点。如果确实如此，我们很想听听你的想法！"
L["OPTIONS_LEVEL_UP_WAYS"] = "以下是几种帮助我们接触到更多玩家的方式。"
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• 分享反馈：发现了问题或有新想法？请在 Discord 上告诉我们。你的反馈能帮助我们改进插件，也随时欢迎提交拉取请求。"
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• 告诉朋友：认识可能会喜欢这个插件的人吗？跟他们说说吧。口碑能帮助更多玩家发现优秀的插件。"
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• 在 CurseForge 上收藏：打开下方的 CurseForge 链接，登录后点击 Download 按钮下方的星标。收藏能帮助更多玩家发现这个插件。"
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• 在 GitHub 上加星：打开下方的 GitHub 链接，登录后点击右上角的 Star。星标能帮助项目获得更多免费开发者工具的资格。"
L["OPTIONS_LEVEL_UP_THANKS"] = "感谢你选择 Come & Get It！"

L["OPTIONS_FEEDBACK"] = "反馈与支持"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "反馈与支持链接"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "要复制链接，请点击其输入框，然后按 Ctrl+A 和 Ctrl+C。"

L["OPTIONS_VERSION"] = "版本 %s"

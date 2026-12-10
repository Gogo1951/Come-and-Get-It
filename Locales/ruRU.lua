local L = LibStub("AceLocale-3.0"):NewLocale("ComeAndGetIt", "ruRU")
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

L["MATCH_HERB"] = "Травничество"
L["MATCH_MINE"] = "Горное дело"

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

L["MSG_FORMAT_LOCKED"] = "Эй, Разбойники! %s (%s, %s) в %s."
L["MSG_FORMAT_HERB"] = "Эй, Травники! %s (%s, %s) в %s."
L["MSG_FORMAT_MINE"] = "Эй, Рудокопы! %s (%s, %s) в %s."

--------------------------------------------------------------------------------
-- Chat
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"Версия %s. Настройки (включая возможность отключить это сообщение) находятся в меню Настройки > Модификации > Come & Get It. Нравится этот аддон? Расскажите другу, добавьте его в избранное на CurseForge или поставьте ему звезду на GitHub. (="

L["CHAT_END_OF_SUPPORT"] =
	"Поддержка прекращена. Этот аддон теперь входит в состав Tracking Eye, и это его последняя версия. Установите Tracking Eye, чтобы и дальше получать обновления, после чего Come & Get It можно удалить."

L["CHAT_TOO_LONG"] =
	"Этот черновик занимает %d байт и превышает лимит чата в %d байт. Сократите его перед отправкой."

L["CHAT_OPTIONS_IN_COMBAT"] =
	"В целях безопасности окно настроек нельзя открыть во время боя."

--------------------------------------------------------------------------------
-- Handover
--------------------------------------------------------------------------------

L["HANDOVER_TAKEN_OVER"] =
	"{old} теперь входит в состав {new}. Все ваши настройки перенесены, а {old} отключён."
L["HANDOVER_DISABLED_AGAIN"] =
	"{old} теперь входит в состав {new}, поэтому он снова отключён."
L["HANDOVER_RELOAD"] = "Перезагрузить интерфейс сейчас, чтобы завершить?"
L["HANDOVER_RELOAD_NOW"] = "Перезагрузить сейчас"
L["HANDOVER_LATER"] = "Позже"
L["HANDOVER_INSTALL"] =
	"{old} теперь входит в состав {new}. Установите {new}, чтобы и дальше получать обновления."
L["HANDOVER_COPY_HINT"] = "Нажмите {keys}, чтобы скопировать ссылку."
L["HANDOVER_OKAY"] = "ОК"

--------------------------------------------------------------------------------
-- Options Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"Нашли траву, которую не можете собрать, рудную жилу, которую не можете разработать, или запертый сундук с сокровищами, а Разбойника рядом нет? Щелкните по находке правой кнопкой мыши, и Come & Get It создаст сообщение, с помощью которого можно поделиться координатами или объявить их всем. Быть героем еще никогда не было так просто."

L["OPTIONS_WELCOME_NAME"] = "Включить приветственное сообщение"
L["OPTIONS_WELCOME_DESCRIPTION"] =
	"Выводит приветственное сообщение в чат при входе в игру."

L["OPTIONS_COMMANDS_HEADER"] = "/Команды"
L["OPTIONS_COMMAND"] = "/cgi"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Открывает окно настроек этого аддона."

L["TAB_CALLOUTS"] = "Оповещения"
L["OPTIONS_CALLOUTS_DESCRIPTION"] =
	"Когда вы щелкаете правой кнопкой мыши по тому, что не можете собрать или открыть, Come & Get It вставляет оповещение в строку чата, готовое к отправке."

L["OPTIONS_OUTPUT_NAME"] = "Вывод по умолчанию"
L["OPTIONS_OUTPUT_DESCRIPTION"] =
	"Выбирает канал чата, в котором откроется ваш черновик."
L["OPTIONS_OUTPUT_HELPER"] =
	"Локальный (/1) охватывает всю зону, но только игроков на вашем текущем слое."

L["SAMPLE_EXAMPLE"] = "Пример"

L["OPTIONS_OUTPUT_CHANNEL1"] = "Локальный (/1)"
L["OPTIONS_OUTPUT_SAY"] = "Сказать"
L["OPTIONS_OUTPUT_YELL"] = "Кричать"
L["OPTIONS_OUTPUT_PARTY"] = "Группа"
L["OPTIONS_OUTPUT_GUILD"] = "Гильдия"

L["OPTIONS_LEVEL_UP_TITLE"] = "Помогите Come & Get It повысить уровень"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Этот аддон создан игроками, которые любят эту игру и хотят сделать ее как можно интереснее для всех. Мы никогда не будем просить пожертвований. Настоящее удовлетворение приносит знание того, что наша работа делает игру для вас немного лучше. Если это так, нам будет очень приятно об этом узнать!"
L["OPTIONS_LEVEL_UP_WAYS"] =
	"Вот несколько способов помочь нам охватить больше игроков."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Поделитесь отзывом: нашли ошибку или есть идея? Сообщите нам в Discord. Ваши отзывы помогают нам улучшать аддон, а пул-реквесты всегда приветствуются."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Расскажите другу: знаете кого-то, кому может понравиться этот аддон? Расскажите об этом. Сарафанное радио помогает большему числу игроков находить отличные аддоны."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Добавьте в избранное на CurseForge: откройте ссылку на CurseForge ниже, войдите в аккаунт и нажмите на звездочку под кнопкой Download. Избранное помогает большему числу игроков находить аддон."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Поставьте звезду на GitHub: откройте ссылку на GitHub ниже, войдите в аккаунт и нажмите Star в правом верхнем углу. Звезды помогают проекту получить доступ к большему числу бесплатных инструментов для разработчиков."
L["OPTIONS_LEVEL_UP_THANKS"] = "Спасибо, что выбрали Come & Get It!"

L["OPTIONS_FEEDBACK"] = "Обратная связь и поддержка"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Ссылки для обратной связи и поддержки"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] =
	"Чтобы скопировать ссылку, щелкните по ее полю, затем нажмите Ctrl+A и Ctrl+C."

L["OPTIONS_VERSION"] = "Версия %s"

local L = LibStub("AceLocale-3.0"):NewLocale("ComeAndGetIt", "deDE")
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

L["MATCH_HERB"] = "Kräuterkunde"
L["MATCH_MINE"] = "Bergbau"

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

L["MSG_FORMAT_LOCKED"] = "Hey Schurken! %s bei %s, %s in %s."
L["MSG_FORMAT_HERB"] = "Hey Kräuterkundige! %s bei %s, %s in %s."
L["MSG_FORMAT_MINE"] = "Hey Bergleute! %s bei %s, %s in %s."

--------------------------------------------------------------------------------
-- Chat
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"Version %s. Einstellungen (einschließlich der Option, diese Nachricht zu deaktivieren) findest du unter Optionen > AddOns > Come & Get It. Gefällt dir dieses Add-on? Erzähl einem Freund davon, favorisiere es auf CurseForge oder gib ihm einen Stern auf GitHub. (="

L["CHAT_END_OF_SUPPORT"] =
	"Ende des Supports. Dieses Add-on ist jetzt Teil von Tracking Eye, und dies ist seine letzte Version. Installiere Tracking Eye, um weiterhin Updates zu erhalten, und danach kannst du Come & Get It entfernen."

L["CHAT_TOO_LONG"] =
	"Dieser Entwurf hat %d Bytes und überschreitet das Chat-Limit von %d Bytes. Kürze ihn vor dem Senden."

L["CHAT_OPTIONS_IN_COMBAT"] =
	"Aus Sicherheitsgründen kann die Optionsoberfläche während des Kampfes nicht geöffnet werden."

--------------------------------------------------------------------------------
-- Handover
--------------------------------------------------------------------------------

L["HANDOVER_TAKEN_OVER"] =
	"{old} ist jetzt ein Teil von {new}. Alle deine Einstellungen wurden übernommen, und {old} wurde deaktiviert."
L["HANDOVER_DISABLED_AGAIN"] = "{old} ist jetzt ein Teil von {new} und wurde deshalb erneut deaktiviert."
L["HANDOVER_RELOAD"] = "Jetzt neu laden, um abzuschließen?"
L["HANDOVER_RELOAD_NOW"] = "Jetzt neu laden"
L["HANDOVER_LATER"] = "Später"
L["HANDOVER_INSTALL"] = "{old} ist jetzt ein Teil von {new}. Installiere {new}, um weiterhin Updates zu erhalten."
L["HANDOVER_COPY_HINT"] = "Drücke {keys}, um den Link zu kopieren."
L["HANDOVER_OKAY"] = "Okay"

--------------------------------------------------------------------------------
-- Options Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"Ein Kraut gefunden, das du nicht pflücken kannst, eine Erzader, die du nicht abbauen kannst, oder eine verschlossene Schatztruhe, und kein Schurke in Sicht? Rechtsklicke darauf, und Come & Get It erstellt eine Nachricht, mit der du die Koordinaten teilen oder verbreiten kannst. Ein Held zu sein war noch nie so einfach."

L["OPTIONS_WELCOME_NAME"] = "Willkommensnachricht aktivieren"
L["OPTIONS_WELCOME_DESCRIPTION"] = "Gibt die Willkommensnachricht im Chat aus, wenn du dich einloggst."

L["OPTIONS_COMMANDS_HEADER"] = "/Befehle"
L["OPTIONS_COMMAND"] = "/cgi"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Öffnet die Optionsoberfläche für dieses Add-on."

L["TAB_CALLOUTS"] = "Meldungen"
L["OPTIONS_CALLOUTS_DESCRIPTION"] =
	"Wenn du etwas rechtsklickst, das du nicht sammeln oder öffnen kannst, setzt Come & Get It eine Meldung in dein Chatfenster, bereit zum Senden."

L["OPTIONS_OUTPUT_NAME"] = "Standardausgabe"
L["OPTIONS_OUTPUT_DESCRIPTION"] = "Legt fest, in welchem Chatkanal dein Entwurf geöffnet wird."
L["OPTIONS_OUTPUT_HELPER"] = "Lokal (/1) erreicht die ganze Zone, aber nur Spieler auf deinem aktuellen Layer."

L["SAMPLE_EXAMPLE"] = "Beispiel"

L["OPTIONS_OUTPUT_CHANNEL1"] = "Lokal (/1)"
L["OPTIONS_OUTPUT_SAY"] = "Sagen"
L["OPTIONS_OUTPUT_YELL"] = "Schreien"
L["OPTIONS_OUTPUT_PARTY"] = "Gruppe"
L["OPTIONS_OUTPUT_GUILD"] = "Gilde"

L["OPTIONS_LEVEL_UP_TITLE"] = "Hilf Come & Get It beim Leveln"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Dieses Add-on wurde von Spielern entwickelt, die dieses Spiel lieben und es für alle so unterhaltsam wie möglich machen wollen. Wir werden nie um Spenden bitten. Die wahre Befriedigung liegt darin zu wissen, dass unsere Arbeit das Spiel für dich ein bisschen besser macht. Wenn das so ist, würden wir uns freuen, davon zu hören!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Hier sind ein paar Möglichkeiten, wie du uns helfen kannst, mehr Spieler zu erreichen."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Feedback geben: Einen Fehler gefunden oder eine Idee? Sag es uns auf Discord. Dein Feedback hilft uns, das Add-on zu verbessern, und Pull Requests sind jederzeit willkommen."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Erzähl es einem Freund: Kennst du jemanden, dem dieses Add-on gefallen könnte? Erzähl davon. Mundpropaganda hilft mehr Spielern, großartige Add-ons zu entdecken."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Auf CurseForge favorisieren: Öffne den CurseForge-Link unten, melde dich an und klicke auf den Stern unter dem Download-Button. Favoriten helfen mehr Spielern, das Add-on zu entdecken."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Auf GitHub einen Stern geben: Öffne den GitHub-Link unten, melde dich an und klicke oben rechts auf Star. Sterne helfen dem Projekt, sich für weitere kostenlose Entwicklertools zu qualifizieren."
L["OPTIONS_LEVEL_UP_THANKS"] = "Danke, dass du dich für Come & Get It entschieden hast!"

L["OPTIONS_FEEDBACK"] = "Feedback & Unterstützung"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Links für Feedback & Unterstützung"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Um einen Link zu kopieren, klicke in sein Feld und drücke dann Strg+A und Strg+C."

L["OPTIONS_VERSION"] = "Version %s"

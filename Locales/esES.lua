local L = LibStub("AceLocale-3.0"):NewLocale("ComeAndGetIt", "esES")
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

L["MATCH_HERB"] = "Botánica"
L["MATCH_MINE"] = "Minería"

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

L["MSG_FORMAT_LOCKED"] = "¡Ey, Pícaros! %s (%s, %s) en %s."
L["MSG_FORMAT_HERB"] = "¡Ey, Herboristas! %s (%s, %s) en %s."
L["MSG_FORMAT_MINE"] = "¡Ey, Mineros! %s (%s, %s) en %s."

--------------------------------------------------------------------------------
-- Chat
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"Versión %s. Los ajustes (incluida la opción para desactivar este mensaje) están en Opciones > AddOns > Come & Get It. ¿Te gusta este add-on? Cuéntaselo a un amigo, añádelo a favoritos en CurseForge o dale una estrella en GitHub. (="

L["CHAT_END_OF_SUPPORT"] =
	"Fin del soporte. Este add-on ahora forma parte de Tracking Eye y esta es su última versión. Instala Tracking Eye para seguir recibiendo actualizaciones y luego podrás desinstalar Come & Get It."

L["CHAT_TOO_LONG"] =
	"Este borrador tiene %d bytes y supera el límite de %d bytes del chat. Acórtalo antes de enviarlo."

L["CHAT_OPTIONS_IN_COMBAT"] = "Como medida de seguridad, la interfaz de opciones no se puede abrir durante el combate."

--------------------------------------------------------------------------------
-- Handover
--------------------------------------------------------------------------------

L["HANDOVER_TAKEN_OVER"] =
	"{old} ahora forma parte de {new}. Todos tus ajustes se han transferido y {old} se ha desactivado."
L["HANDOVER_DISABLED_AGAIN"] = "{old} ahora forma parte de {new}, así que se ha vuelto a desactivar."
L["HANDOVER_RELOAD"] = "¿Recargar ahora para terminar?"
L["HANDOVER_RELOAD_NOW"] = "Recargar ahora"
L["HANDOVER_LATER"] = "Más tarde"
L["HANDOVER_INSTALL"] = "{old} ahora forma parte de {new}. Instala {new} para seguir recibiendo actualizaciones."
L["HANDOVER_COPY_HINT"] = "Pulsa {keys} para copiar el enlace."
L["HANDOVER_OKAY"] = "Aceptar"

--------------------------------------------------------------------------------
-- Options Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"¿Has encontrado una hierba que no puedes recoger, una veta de mineral que no puedes extraer o un cofre del tesoro cerrado con llave sin ningún Pícaro a la vista? Haz clic derecho encima y Come & Get It crea un mensaje que puedes usar para compartir o difundir las coordenadas. Ser un héroe nunca ha sido tan fácil."

L["OPTIONS_WELCOME_NAME"] = "Activar mensaje de bienvenida"
L["OPTIONS_WELCOME_DESCRIPTION"] = "Muestra el mensaje de bienvenida en el chat al iniciar sesión."

L["OPTIONS_COMMANDS_HEADER"] = "/Comandos"
L["OPTIONS_COMMAND"] = "/cgi"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Abre la interfaz de opciones de este add-on."

L["TAB_CALLOUTS"] = "Avisos"
L["OPTIONS_CALLOUTS_DESCRIPTION"] =
	"Cuando haces clic derecho en algo que no puedes recolectar ni abrir, Come & Get It pone un aviso en tu cuadro de chat, listo para enviar."

L["OPTIONS_OUTPUT_NAME"] = "Salida predeterminada"
L["OPTIONS_OUTPUT_DESCRIPTION"] = "Elige el canal de chat en el que se abre tu borrador."
L["OPTIONS_OUTPUT_HELPER"] = "Local (/1) llega a toda la zona, pero solo a los jugadores de tu capa actual."

L["SAMPLE_EXAMPLE"] = "Ejemplo"

L["OPTIONS_OUTPUT_CHANNEL1"] = "Local (/1)"
L["OPTIONS_OUTPUT_SAY"] = "Decir"
L["OPTIONS_OUTPUT_YELL"] = "Gritar"
L["OPTIONS_OUTPUT_PARTY"] = "Grupo"
L["OPTIONS_OUTPUT_GUILD"] = "Hermandad"

L["OPTIONS_LEVEL_UP_TITLE"] = "Ayuda a Come & Get It a subir de nivel"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Este add-on lo han creado jugadores que aman este juego y quieren hacerlo lo más divertido posible para todos. Nunca pediremos donaciones. La verdadera satisfacción viene de saber que nuestro trabajo hace que el juego sea un poco mejor para ti. Si es así, ¡nos encantaría saberlo!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Estas son algunas formas en que puedes ayudarnos a llegar a más jugadores."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Comparte tus comentarios: ¿Has encontrado un error o tienes una idea? Cuéntanoslo en Discord. Tus comentarios nos ayudan a mejorar el add-on, y las pull requests siempre son bienvenidas."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Cuéntaselo a un amigo: ¿Conoces a alguien a quien le podría gustar este add-on? Háblale de él. El boca a boca ayuda a que más jugadores descubran grandes add-ons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Añádelo a favoritos en CurseForge: Abre el enlace de CurseForge de abajo, inicia sesión y haz clic en la estrella bajo el botón Download. Los favoritos ayudan a que más jugadores descubran el add-on."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Dale una estrella en GitHub: Abre el enlace de GitHub de abajo, inicia sesión y haz clic en Star, arriba a la derecha. Las estrellas ayudan al proyecto a optar a más herramientas de desarrollo gratuitas."
L["OPTIONS_LEVEL_UP_THANKS"] = "¡Gracias por elegir Come & Get It!"

L["OPTIONS_FEEDBACK"] = "Comentarios y soporte"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Enlaces de comentarios y soporte"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Para copiar un enlace, haz clic en su casilla y luego pulsa Ctrl+A y Ctrl+C."

L["OPTIONS_VERSION"] = "Versión %s"

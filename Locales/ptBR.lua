local L = LibStub("AceLocale-3.0"):NewLocale("ComeAndGetIt", "ptBR")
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

L["MATCH_HERB"] = "Herborismo"
L["MATCH_MINE"] = "Mineração"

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

L["MSG_FORMAT_LOCKED"] = "Ei Ladinos! %s (%s, %s) em %s."
L["MSG_FORMAT_HERB"] = "Ei Herboristas! %s (%s, %s) em %s."
L["MSG_FORMAT_MINE"] = "Ei Mineiros! %s (%s, %s) em %s."

--------------------------------------------------------------------------------
-- Chat
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"Versão %s. As configurações (incluindo a opção de desativar esta mensagem) ficam em Opções > AddOns > Come & Get It. Gostando deste add-on? Conte para um amigo, favorite-o no CurseForge ou dê uma estrela no GitHub. (="

L["CHAT_END_OF_SUPPORT"] =
	"Fim do suporte. Este add-on agora faz parte do Tracking Eye e esta é a sua última versão. Instale o Tracking Eye para continuar recebendo atualizações e depois você pode desinstalar o Come & Get It."

L["CHAT_TOO_LONG"] = "Este rascunho tem %d bytes e ultrapassa o limite de %d bytes do chat. Encurte-o antes de enviar."

L["CHAT_OPTIONS_IN_COMBAT"] =
	"Como medida de segurança, a interface de opções não pode ser aberta durante o combate."

--------------------------------------------------------------------------------
-- Handover
--------------------------------------------------------------------------------

L["HANDOVER_TAKEN_OVER"] =
	"{old} agora faz parte do {new}. Todas as suas configurações foram transferidas e o {old} foi desativado."
L["HANDOVER_DISABLED_AGAIN"] = "{old} agora faz parte do {new}, então foi desativado novamente."
L["HANDOVER_RELOAD"] = "Recarregar agora para concluir?"
L["HANDOVER_RELOAD_NOW"] = "Recarregar agora"
L["HANDOVER_LATER"] = "Mais tarde"
L["HANDOVER_INSTALL"] = "{old} agora faz parte do {new}. Instale o {new} para continuar recebendo atualizações."
L["HANDOVER_COPY_HINT"] = "Pressione {keys} para copiar o link."
L["HANDOVER_OKAY"] = "OK"

--------------------------------------------------------------------------------
-- Options Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"Achou uma erva que não consegue colher, um veio de minério que não consegue minerar ou um baú do tesouro trancado sem nenhum Ladino por perto? Clique nele com o botão direito e o Come & Get It cria uma mensagem que você pode usar para compartilhar ou divulgar as coordenadas. Ser herói nunca foi tão fácil."

L["OPTIONS_WELCOME_NAME"] = "Ativar mensagem de boas-vindas"
L["OPTIONS_WELCOME_DESCRIPTION"] = "Mostra a mensagem de boas-vindas no chat ao entrar no jogo."

L["OPTIONS_COMMANDS_HEADER"] = "/Comandos"
L["OPTIONS_COMMAND"] = "/cgi"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Abre a interface de opções deste add-on."

L["TAB_CALLOUTS"] = "Avisos"
L["OPTIONS_CALLOUTS_DESCRIPTION"] =
	"Quando você clica com o botão direito em algo que não pode coletar nem abrir, o Come & Get It coloca um aviso na sua caixa de chat, pronto para enviar."

L["OPTIONS_OUTPUT_NAME"] = "Saída padrão"
L["OPTIONS_OUTPUT_DESCRIPTION"] = "Escolhe o canal de chat em que o seu rascunho abre."
L["OPTIONS_OUTPUT_HELPER"] = "Local (/1) alcança toda a zona, mas só os jogadores na sua camada atual."

L["SAMPLE_EXAMPLE"] = "Exemplo"

L["OPTIONS_OUTPUT_CHANNEL1"] = "Local (/1)"
L["OPTIONS_OUTPUT_SAY"] = "Falar"
L["OPTIONS_OUTPUT_YELL"] = "Gritar"
L["OPTIONS_OUTPUT_PARTY"] = "Grupo"
L["OPTIONS_OUTPUT_GUILD"] = "Guilda"

L["OPTIONS_LEVEL_UP_TITLE"] = "Ajude o Come & Get It a subir de nível"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Este add-on foi feito por jogadores que amam este jogo e querem deixá-lo o mais divertido possível para todos. Nunca vamos pedir doações. A verdadeira satisfação vem de saber que o nosso trabalho deixa o jogo um pouco melhor para você. Se for o caso, adoraríamos saber!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Aqui estão algumas maneiras de nos ajudar a alcançar mais jogadores."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Compartilhe feedback: Encontrou um bug ou tem uma ideia? Conte para a gente no Discord. Seu feedback nos ajuda a melhorar o add-on, e pull requests são sempre bem-vindos."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Conte para um amigo: Conhece alguém que pode gostar deste add-on? Conte para essa pessoa. O boca a boca ajuda mais jogadores a descobrir ótimos add-ons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Favorite no CurseForge: Abra o link do CurseForge abaixo, entre na sua conta e clique na estrela abaixo do botão Download. Os favoritos ajudam mais jogadores a descobrir o add-on."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Dê uma estrela no GitHub: Abra o link do GitHub abaixo, entre na sua conta e clique em Star no canto superior direito. As estrelas ajudam o projeto a se qualificar para mais ferramentas de desenvolvimento gratuitas."
L["OPTIONS_LEVEL_UP_THANKS"] = "Obrigado por escolher o Come & Get It!"

L["OPTIONS_FEEDBACK"] = "Feedback e suporte"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Links de feedback e suporte"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Para copiar um link, clique na caixa dele e depois pressione Ctrl+A e Ctrl+C."

L["OPTIONS_VERSION"] = "Versão %s"

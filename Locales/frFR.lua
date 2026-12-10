local L = LibStub("AceLocale-3.0"):NewLocale("ComeAndGetIt", "frFR")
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

L["MATCH_HERB"] = "Herboristerie"
L["MATCH_MINE"] = "Minage"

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

L["MSG_FORMAT_LOCKED"] = "Hé, Voleurs ! %s (%s, %s) dans %s."
L["MSG_FORMAT_HERB"] = "Hé, Herboristes ! %s (%s, %s) dans %s."
L["MSG_FORMAT_MINE"] = "Hé, Mineurs ! %s (%s, %s) dans %s."

--------------------------------------------------------------------------------
-- Chat
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"Version %s. Les paramètres (y compris l'option pour désactiver ce message) se trouvent sous Options > AddOns > Come & Get It. Vous aimez cet add-on ? Parlez-en à un ami, ajoutez-le à vos favoris sur CurseForge ou mettez-lui une étoile sur GitHub. (="

L["CHAT_END_OF_SUPPORT"] =
	"Fin du support. Cet add-on fait désormais partie de Tracking Eye et il s'agit de sa dernière version. Installez Tracking Eye pour continuer à recevoir les mises à jour, puis vous pourrez désinstaller Come & Get It."

L["CHAT_TOO_LONG"] =
	"Ce brouillon fait %d octets et dépasse la limite de %d octets du chat. Raccourcissez-le avant de l'envoyer."

L["CHAT_OPTIONS_IN_COMBAT"] =
	"Par mesure de sécurité, l'interface des options ne peut pas être ouverte pendant le combat."

--------------------------------------------------------------------------------
-- Handover
--------------------------------------------------------------------------------

L["HANDOVER_TAKEN_OVER"] =
	"{old} fait désormais partie de {new}. Tous vos paramètres ont été transférés et {old} a été désactivé."
L["HANDOVER_DISABLED_AGAIN"] = "{old} fait désormais partie de {new}, il a donc été désactivé de nouveau."
L["HANDOVER_RELOAD"] = "Recharger maintenant pour terminer ?"
L["HANDOVER_RELOAD_NOW"] = "Recharger maintenant"
L["HANDOVER_LATER"] = "Plus tard"
L["HANDOVER_INSTALL"] =
	"{old} fait désormais partie de {new}. Installez {new} pour continuer à recevoir les mises à jour."
L["HANDOVER_COPY_HINT"] = "Appuyez sur {keys} pour copier le lien."
L["HANDOVER_OKAY"] = "OK"

--------------------------------------------------------------------------------
-- Options Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"Vous avez trouvé une herbe que vous ne pouvez pas cueillir, un filon de minerai que vous ne pouvez pas miner ou un coffre au trésor verrouillé, sans aucun Voleur en vue ? Faites un clic droit dessus, et Come & Get It crée un message que vous pouvez utiliser pour partager ou diffuser les coordonnées. Être un héros n'a jamais été aussi facile."

L["OPTIONS_WELCOME_NAME"] = "Activer le message de bienvenue"
L["OPTIONS_WELCOME_DESCRIPTION"] = "Affiche le message de bienvenue dans le chat lors de la connexion."

L["OPTIONS_COMMANDS_HEADER"] = "/Commandes"
L["OPTIONS_COMMAND"] = "/cgi"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Ouvre l'interface des options de cet add-on."

L["TAB_CALLOUTS"] = "Annonces"
L["OPTIONS_CALLOUTS_DESCRIPTION"] =
	"Quand vous faites un clic droit sur quelque chose que vous ne pouvez pas récolter ou ouvrir, Come & Get It place une annonce dans votre zone de saisie du chat, prête à être envoyée."

L["OPTIONS_OUTPUT_NAME"] = "Sortie par défaut"
L["OPTIONS_OUTPUT_DESCRIPTION"] = "Choisit le canal de chat dans lequel votre brouillon s'ouvre."
L["OPTIONS_OUTPUT_HELPER"] = "Local (/1) atteint toute la zone, mais seulement les joueurs de votre strate actuelle."

L["SAMPLE_EXAMPLE"] = "Exemple"

L["OPTIONS_OUTPUT_CHANNEL1"] = "Local (/1)"
L["OPTIONS_OUTPUT_SAY"] = "Dire"
L["OPTIONS_OUTPUT_YELL"] = "Crier"
L["OPTIONS_OUTPUT_PARTY"] = "Groupe"
L["OPTIONS_OUTPUT_GUILD"] = "Guilde"

L["OPTIONS_LEVEL_UP_TITLE"] = "Aidez Come & Get It à monter de niveau"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Cet add-on a été créé par des joueurs qui adorent ce jeu et veulent le rendre aussi amusant que possible pour tout le monde. Nous ne demanderons jamais de dons. La vraie satisfaction, c'est de savoir que notre travail rend le jeu un peu meilleur pour vous. Si c'est le cas, nous serions ravis de le savoir !"
L["OPTIONS_LEVEL_UP_WAYS"] = "Voici quelques façons de nous aider à toucher plus de joueurs."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Partager vos commentaires : Vous avez trouvé un bug ou vous avez une idée ? Dites-le-nous sur Discord. Vos commentaires nous aident à améliorer l'add-on, et les pull requests sont toujours les bienvenues."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Parlez-en à un ami : Vous connaissez quelqu'un qui pourrait aimer cet add-on ? Parlez-lui-en. Le bouche-à-oreille aide davantage de joueurs à découvrir de super add-ons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Ajouter aux favoris sur CurseForge : Ouvrez le lien CurseForge ci-dessous, connectez-vous et cliquez sur l'étoile sous le bouton Download. Les favoris aident davantage de joueurs à découvrir l'add-on."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Mettre une étoile sur GitHub : Ouvrez le lien GitHub ci-dessous, connectez-vous et cliquez sur Star en haut à droite. Les étoiles aident le projet à accéder à davantage d'outils de développement gratuits."
L["OPTIONS_LEVEL_UP_THANKS"] = "Merci d'avoir choisi Come & Get It !"

L["OPTIONS_FEEDBACK"] = "Commentaires et assistance"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Liens de commentaires et d'assistance"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Pour copier un lien, cliquez dans sa case, puis appuyez sur Ctrl+A et Ctrl+C."

L["OPTIONS_VERSION"] = "Version %s"

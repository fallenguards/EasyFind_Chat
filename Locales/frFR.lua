if GetLocale() ~= "frFR" then return end
local ns = EasyFind and EasyFind._ns
local L = ns and ns.L
if not L then return end

L["APP_DESC_CHAT"]                      = "Une messagerie pour les chuchotements et les canaux, avec conversations et historique."
L["CHAT_EXP_TT"]                         = "Chat est encore en construction : certaines parties peuvent ne pas bien marcher. Dites-nous où ça cloche."
L["CHAT_OPT_CHATS"]                      = "Conversations"
L["CHAT_OPT_CHATS_TT"]                   = "Une ligne par conversation, pour l'ouvrir."
L["CHAT_OPT_MESSAGES"]                   = "Messages"
L["CHAT_OPT_MESSAGES_TT"]                = "Une ligne par message de vos conversations. Désactivé par défaut : il y en a beaucoup."
L["CHAT_OPT_SEARCH_HEADER"]              = "Dans les résultats de recherche"
L["CHAT_SEC_GAME"]                      = "Le chat du jeu"
L["CHAT_SEC_WINDOW"]                    = "La fenêtre"
L["CHAT_SEC_LIST"]                      = "La liste des discussions"
L["CHAT_SEC_MESSAGES"]                  = "Messages"
L["CHAT_SEC_KEEP"]                      = "Ce qu'il conserve"
L["CHAT_COPY_NAME_TT"]                   = "Ou survolez le nom dans un message et appuyez sur Ctrl+C."
L["CHAT_HOVER_COPY_NAME"]                = "Survolez le nom et Ctrl+C."
L["CHAT_REPORT_GONE_TT"]                 = "Le jeu ne conserve plus ce message : il ne peut pas être signalé."
L["CHAT_UNIGNORE"]                       = "Ne plus ignorer"
L["CHAT_IGNORE_TT"]                      = "Sur tous vos personnages."
L["CHAT_IGNORE_NONE"]                    = "Personne n'est ignoré."
L["CHAT_RESET_WINDOWS"] = "Réinitialiser le chat"
L["CHAT_RESET_CONFIRM"] = "Cliquez à nouveau pour réinitialiser"
L["CHAT_RESET_WINDOWS_TT"] = "Remet les fenêtres de discussion du jeu à leurs valeurs par défaut : onglets, positions et canaux."
L["EXT_NEEDS_EASYFIND_FMT"]             = "Nécessite EasyFind %s ou plus récent : mettez EasyFind à jour."

if GetLocale() ~= "itIT" then return end
local ns = EasyFind and EasyFind._ns
local L = ns and ns.L
if not L then return end

L["APP_DESC_CHAT"]                      = "Un messenger per sussurri e canali, con conversazioni e cronologia."
L["CHAT_EXP_TT"]                         = "Chat è ancora in costruzione: alcune parti potrebbero non funzionare bene. Dicci dove va storto."
L["CHAT_OPT_CHATS"]                      = "Conversazioni"
L["CHAT_OPT_CHATS_TT"]                   = "Una riga per ogni conversazione, per aprirla."
L["CHAT_OPT_MESSAGES"]                   = "Messaggi"
L["CHAT_OPT_MESSAGES_TT"]                = "Una riga per ogni messaggio delle tue conversazioni. Disattivato per impostazione predefinita: sono tanti."
L["CHAT_OPT_SEARCH_HEADER"]              = "Nei risultati di ricerca"
L["CHAT_SEC_GAME"]                      = "La chat del gioco"
L["CHAT_SEC_WINDOW"]                    = "La finestra"
L["CHAT_SEC_LIST"]                      = "L'elenco delle chat"
L["CHAT_SEC_MESSAGES"]                  = "Messaggi"
L["CHAT_SEC_KEEP"]                      = "Cosa conserva"
L["CHAT_COPY_NAME_TT"]                   = "Oppure passa sul nome in un messaggio e premi Ctrl+C."
L["CHAT_HOVER_COPY_NAME"]                = "Passa sul nome e premi Ctrl+C."
L["CHAT_REPORT_GONE_TT"]                 = "Il gioco non conserva più questo messaggio, quindi non può essere segnalato."
L["CHAT_UNIGNORE"]                       = "Non ignorare più"
L["CHAT_IGNORE_TT"]                      = "Su tutti i tuoi personaggi."
L["CHAT_IGNORE_NONE"]                    = "Nessuno è ignorato."
L["CHAT_RESET_WINDOWS"] = "Reimposta chat"
L["CHAT_RESET_CONFIRM"] = "Clicca di nuovo per reimpostare"
L["CHAT_RESET_WINDOWS_TT"] = "Riporta le finestre di chat del gioco ai valori predefiniti: schede, posizioni e canali."
L["EXT_NEEDS_EASYFIND_FMT"]             = "Richiede EasyFind %s o successivo: aggiorna EasyFind."

if GetLocale() ~= "ptBR" then return end
local ns = EasyFind and EasyFind._ns
local L = ns and ns.L
if not L then return end

L["APP_DESC_CHAT"]                      = "Um mensageiro para sussurros e canais, com conversas e histórico."
L["CHAT_EXP_TT"]                         = "Chat ainda está em construção: algumas partes podem não funcionar direito. Conte para nós onde dá errado."
L["CHAT_OPT_CHATS"]                      = "Conversas"
L["CHAT_OPT_CHATS_TT"]                   = "Uma linha para cada conversa, para abri-la."
L["CHAT_OPT_MESSAGES"]                   = "Mensagens"
L["CHAT_OPT_MESSAGES_TT"]                = "Uma linha para cada mensagem das suas conversas. Desligado por padrão: são muitas."
L["CHAT_OPT_SEARCH_HEADER"]              = "Nos resultados da pesquisa"
L["CHAT_SEC_GAME"]                      = "O chat do jogo"
L["CHAT_SEC_WINDOW"]                    = "A janela"
L["CHAT_SEC_LIST"]                      = "A lista de conversas"
L["CHAT_SEC_MESSAGES"]                  = "Mensagens"
L["CHAT_SEC_KEEP"]                      = "O que mantém"
L["CHAT_COPY_NAME_TT"]                   = "Ou passe o mouse sobre o nome em uma mensagem e pressione Ctrl+C."
L["CHAT_HOVER_COPY_NAME"]                = "Passe o mouse no nome e Ctrl+C."
L["CHAT_REPORT_GONE_TT"]                 = "O jogo não guarda mais esta mensagem, então ela não pode ser denunciada."
L["CHAT_UNIGNORE"]                       = "Parar de ignorar"
L["CHAT_IGNORE_TT"]                      = "Em todos os seus personagens."
L["CHAT_IGNORE_NONE"]                    = "Ninguém está sendo ignorado."
L["CHAT_RESET_WINDOWS"] = "Redefinir bate-papo"
L["CHAT_RESET_CONFIRM"] = "Clique de novo para redefinir"
L["CHAT_RESET_WINDOWS_TT"] = "Devolve as janelas de bate-papo do jogo aos padrões: abas, posições e canais."
L["EXT_NEEDS_EASYFIND_FMT"]             = "Requer o EasyFind %s ou mais recente: atualize o EasyFind."

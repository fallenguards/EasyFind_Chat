if GetLocale() ~= "esMX" then return end
local ns = EasyFind and EasyFind._ns
local L = ns and ns.L
if not L then return end

L["APP_DESC_CHAT"]                      = "Un mensajero para susurros y canales, con conversaciones e historial."
L["CHAT_EXP_TT"]                         = "Chat aún está en construcción: puede que algunas partes no funcionen bien todavía. Cuéntanos dónde falla."
L["CHAT_OPT_CHATS"]                      = "Conversaciones"
L["CHAT_OPT_CHATS_TT"]                   = "Una fila por conversación, para abrirla."
L["CHAT_OPT_MESSAGES"]                   = "Mensajes"
L["CHAT_OPT_MESSAGES_TT"]                = "Una fila por cada mensaje de tus conversaciones. Desactivado por defecto: son muchos."
L["CHAT_OPT_SEARCH_HEADER"]              = "En los resultados de búsqueda"
L["CHAT_SEC_GAME"]                      = "El chat del juego"
L["CHAT_SEC_WINDOW"]                    = "La ventana"
L["CHAT_SEC_LIST"]                      = "La lista de chats"
L["CHAT_SEC_MESSAGES"]                  = "Mensajes"
L["CHAT_SEC_KEEP"]                      = "Qué conserva"
L["CHAT_COPY_NAME_TT"]                   = "O pasa el mouse por el nombre en un mensaje y presiona Ctrl+C."
L["CHAT_HOVER_COPY_NAME"]                = "Pasa el cursor por el nombre y pulsa Ctrl+C."
L["CHAT_REPORT_GONE_TT"]                 = "El juego ya no conserva este mensaje, así que no se puede reportar."
L["CHAT_UNIGNORE"]                       = "Dejar de ignorar"
L["CHAT_IGNORE_TT"]                      = "En todos tus personajes."
L["CHAT_IGNORE_NONE"]                    = "No ignoras a nadie."
L["CHAT_RESET_WINDOWS"] = "Restablecer chat"
L["CHAT_RESET_CONFIRM"] = "Haz clic otra vez para restablecer"
L["CHAT_RESET_WINDOWS_TT"] = "Devuelve las ventanas de chat del juego a sus valores predeterminados: pestañas, posiciones y canales."
L["EXT_NEEDS_EASYFIND_FMT"]             = "Necesita EasyFind %s o posterior: actualiza EasyFind."

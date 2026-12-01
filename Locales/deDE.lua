if GetLocale() ~= "deDE" then return end
local ns = EasyFind and EasyFind._ns
local L = ns and ns.L
if not L then return end

L["APP_DESC_CHAT"]                      = "Ein Messenger für Flüstern und Kanäle, mit Verläufen und Unterhaltungen."
L["CHAT_EXP_TT"]                         = "Chat ist noch im Bau: Manches funktioniert vielleicht noch nicht richtig. Sagt uns, wo es hakt."
L["CHAT_OPT_CHATS"]                      = "Unterhaltungen"
L["CHAT_OPT_CHATS_TT"]                   = "Eine Zeile je Unterhaltung, um sie zu öffnen."
L["CHAT_OPT_MESSAGES"]                   = "Nachrichten"
L["CHAT_OPT_MESSAGES_TT"]                = "Eine Zeile je Nachricht in euren Unterhaltungen. Standardmäßig aus: Es sind viele."
L["CHAT_OPT_SEARCH_HEADER"]              = "In den Suchergebnissen"
L["CHAT_SEC_GAME"]                      = "Der Chat des Spiels"
L["CHAT_SEC_WINDOW"]                    = "Das Fenster"
L["CHAT_SEC_LIST"]                      = "Die Chatliste"
L["CHAT_SEC_MESSAGES"]                  = "Nachrichten"
L["CHAT_SEC_KEEP"]                      = "Was behalten wird"
L["CHAT_COPY_NAME_TT"]                   = "Oder fahrt in einer Nachricht über den Namen und drückt Strg+C."
L["CHAT_HOVER_COPY_NAME"]                = "Namen überfahren und Strg+C."
L["CHAT_REPORT_GONE_TT"]                 = "Das Spiel hat diese Nachricht nicht mehr gespeichert, sie kann nicht gemeldet werden."
L["CHAT_UNIGNORE"]                       = "Nicht mehr ignorieren"
L["CHAT_IGNORE_TT"]                      = "Auf all euren Charakteren."
L["CHAT_IGNORE_NONE"]                    = "Niemand wird ignoriert."
L["CHAT_RESET_WINDOWS"] = "Chat zurücksetzen"
L["CHAT_RESET_CONFIRM"] = "Zum Zurücksetzen erneut klicken"
L["CHAT_RESET_WINDOWS_TT"] = "Setzt die Chatfenster des Spiels auf die Standardwerte zurück: Reiter, Positionen und Kanäle."
L["EXT_NEEDS_EASYFIND_FMT"]             = "Benötigt EasyFind %s oder neuer: Bitte EasyFind aktualisieren."

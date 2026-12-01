if GetLocale() ~= "ruRU" then return end
local ns = EasyFind and EasyFind._ns
local L = ns and ns.L
if not L then return end

L["APP_DESC_CHAT"]                      = "Мессенджер для шепота и каналов, с беседами и историей."
L["CHAT_EXP_TT"]                         = "Чат еще в разработке: что-то может работать неправильно. Расскажите нам, где что-то не так."
L["CHAT_OPT_CHATS"]                      = "Беседы"
L["CHAT_OPT_CHATS_TT"]                   = "Строка на каждую беседу, чтобы открыть ее."
L["CHAT_OPT_MESSAGES"]                   = "Сообщения"
L["CHAT_OPT_MESSAGES_TT"]                = "Строка на каждое сообщение в ваших беседах. По умолчанию выключено: их много."
L["CHAT_OPT_SEARCH_HEADER"]              = "В результатах поиска"
L["CHAT_SEC_GAME"]                      = "Чат игры"
L["CHAT_SEC_WINDOW"]                    = "Окно"
L["CHAT_SEC_LIST"]                      = "Список чатов"
L["CHAT_SEC_MESSAGES"]                  = "Сообщения"
L["CHAT_SEC_KEEP"]                      = "Что хранится"
L["CHAT_COPY_NAME_TT"]                   = "Или наведите на имя в сообщении и нажмите Ctrl+C."
L["CHAT_HOVER_COPY_NAME"]                = "Наведите на имя и нажмите Ctrl+C."
L["CHAT_REPORT_GONE_TT"]                 = "Игра больше не хранит это сообщение, поэтому пожаловаться на него нельзя."
L["CHAT_UNIGNORE"]                       = "Не игнорировать"
L["CHAT_IGNORE_TT"]                      = "На всех ваших персонажах."
L["CHAT_IGNORE_NONE"]                    = "Никто не игнорируется."
L["CHAT_RESET_WINDOWS"] = "Сбросить чат"
L["CHAT_RESET_CONFIRM"] = "Нажмите ещё раз для сброса"
L["CHAT_RESET_WINDOWS_TT"] = "Возвращает окна чата игры к настройкам по умолчанию: вкладки, расположение и каналы."
L["EXT_NEEDS_EASYFIND_FMT"]             = "Нужен EasyFind %s или новее: обновите EasyFind."

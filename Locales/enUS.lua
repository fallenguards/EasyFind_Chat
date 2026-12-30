-- Chat's own text, set into EasyFind's L: English, the source the other
-- locales override. Words EasyFind's UI shares stay in its own files.
local ns = EasyFind and EasyFind._ns
local L = ns and ns.L
if not L then return end

L["CHAT_EXP_TT"]                        = "Chat is still being built: some parts may not work right yet. Please give feedback as you encounter issues."
L["CHAT_COPY_NAME_TT"]                 = "Or hover the name in a message and press Ctrl+C."
L["CHAT_HOVER_COPY_NAME"]              = "Hover name and Ctrl+C."
L["CHAT_REPORT_GONE_TT"]               = "The game no longer holds this message, so it cannot be reported."
L["CHAT_UNIGNORE"]                     = "Unignore"
L["CHAT_IGNORE_TT"]                    = "On all your characters."
L["CHAT_IGNORE_NONE"]                  = "Nobody is ignored."
L["CHAT_MUTE"] = "Mute"
L["CHAT_UNMUTE"] = "Unmute"
L["CHAT_MARK_READ"] = "Mark as read"
L["CHAT_UNREAD_WORD"] = "unread"
L["CHAT_ROW_UNREAD_FMT"] = "%d unread"
L["CHAT_ROW_UNREAD_LAST_FMT"] = "%d unread: %s"
L["CHAT_RESET_WINDOWS"] = "Reset chat"
L["CHAT_RESET_CONFIRM"] = "Click again to reset"
L["CHAT_RESET_WINDOWS_TT"] = "Puts the game's chat windows back to the game's defaults: tabs, positions and channels."
L["CHAT_OPT_CHATS"]                    = "Conversations"
L["CHAT_OPT_CHATS_TT"]                 = "A row for each conversation, to open it."
L["CHAT_OPT_MESSAGES"]                 = "Messages"
L["CHAT_OPT_MESSAGES_TT"]              = "A row for each message in your conversations. Off by default: there are many."
L["CHAT_OPT_SEARCH_HEADER"]            = "In search results"
L["CHAT_SEC_GAME"]                      = "The game's chat"
L["CHAT_SEC_WINDOW"]                    = "The window"
L["CHAT_SEC_LIST"]                      = "The chat list"
L["CHAT_SEC_MESSAGES"]                  = "Messages"
L["CHAT_SEC_KEEP"]                      = "What it keeps"
L["APP_DESC_CHAT"]                      = "A messenger for whispers and channels, with threads and history."
L["EXT_NEEDS_EASYFIND_FMT"]             = "Needs EasyFind %s or later: update EasyFind."

if GetLocale() ~= "zhTW" then return end
local ns = EasyFind and EasyFind._ns
local L = ns and ns.L
if not L then return end

L["APP_DESC_CHAT"]                      = "用於密語和頻道的聊天工具，附有對話和紀錄。"
L["CHAT_EXP_TT"]                         = "聊天仍在開發中：有些部分可能還不正常。請告訴我們哪裡出了問題。"
L["CHAT_OPT_CHATS"]                      = "對話"
L["CHAT_OPT_CHATS_TT"]                   = "每個對話一行，點擊開啟。"
L["CHAT_OPT_MESSAGES"]                   = "訊息"
L["CHAT_OPT_MESSAGES_TT"]                = "對話中的每則訊息一行。預設關閉：數量很多。"
L["CHAT_OPT_SEARCH_HEADER"]              = "在搜尋結果中"
L["CHAT_SEC_GAME"]                      = "遊戲的聊天"
L["CHAT_SEC_WINDOW"]                    = "視窗"
L["CHAT_SEC_LIST"]                      = "聊天列表"
L["CHAT_SEC_MESSAGES"]                  = "訊息"
L["CHAT_SEC_KEEP"]                      = "保留的內容"
L["CHAT_COPY_NAME_TT"]                   = "或將滑鼠懸停在訊息中的名字上並按 Ctrl+C。"
L["CHAT_HOVER_COPY_NAME"]                = "懸停在名字上並按Ctrl+C。"
L["CHAT_REPORT_GONE_TT"]                 = "遊戲已不再保存這則訊息，無法檢舉。"
L["CHAT_UNIGNORE"]                       = "取消忽略"
L["CHAT_IGNORE_TT"]                      = "對你的所有角色生效。"
L["CHAT_IGNORE_NONE"]                    = "沒有忽略任何人。"
L["CHAT_RESET_WINDOWS"] = "重置聊天"
L["CHAT_RESET_CONFIRM"] = "再次點擊以重置"
L["CHAT_RESET_WINDOWS_TT"] = "將遊戲的聊天視窗恢復為預設設定：分頁、位置和頻道。"
L["EXT_NEEDS_EASYFIND_FMT"]             = "需要 EasyFind %s 或更新版本：請更新 EasyFind。"

-- The settings page (Chat.lua BuildChatSettingsPage): every settings row
-- the search bar lists is on the page once ("Mute group and guild chat"
-- was in the bar and never on the page), and in each section the
-- dropdowns and number rows come before the switches (2026-11-30: "why
-- are they not like all dropdowns by each other and radios by each
-- other, for a given section").
--   lua tools/tests/settings_page.lua <addon dir>
local dir = arg[1] or "."

local f = assert(io.open(dir .. "/Chat.lua", "rb"))
local src = f:read("*a"):gsub("\r\n", "\n")
f:close()

local function Slice(from, to)
    local s = assert(src:find(from, 1, true), from .. " not found")
    local e = assert(src:find(to, s + #from, true), to .. " not found")
    return src:sub(s, e - 1)
end

-- Every row the search bar lists, by the names its rows are made with.
local rowsSrc = Slice("local function ChatSettingsRows()", "\nend\n")
local names, kinds = {}, {}
for call, name in rowsSrc:gmatch('(%a+)%("([^"]+)"') do
    if call == "Check" or call == "Choice" then
        names[#names + 1] = name
        kinds[name] = call == "Check" and "check" or "choice"
    end
end
for name in rowsSrc:gmatch('name = "([^"]+)", control = { kind = "slider"') do
    names[#names + 1] = name
    kinds[name] = "slider"
end
assert(#names >= 30, "the rows were read: " .. #names)

-- The page built with a kit that writes down what it is asked for.
local made = {}
local function Frame(kind, label)
    local r = { kind = kind, label = label }
    made[#made + 1] = r
    return setmetatable(r, { __index = function() return function() end end })
end
local rows = {}
for _, name in ipairs(names) do
    rows[#rows + 1] = { name = name, control = { kind = kinds[name], get = function() return true end,
        set = function() end, choices = {}, min = 50, max = 200, step = 10 } }
end
local L = setmetatable({}, { __index = function(_, k) return k end })
local chatNS = { SEARCH_OPTIONS = { { label = "CHAT_OPT_CHATS" }, { label = "CHAT_OPT_MESSAGES" } }, Ignore = {} }
local env = setmetatable({
    ns = { L = L }, chatNS = chatNS, UI = { _chatComposer = {} },
    ChatSettingsRows = function() return rows end,
    EasyFind = { API = { MINOR = 15 } },
    CreateFrame = function() return Frame("frame") end,
    _G = { ChatConfigFrameDefaultButton = {} },
}, { __index = _G })
local page = Slice("chatNS.SETTINGS_SECTIONS = {", 'EasyFind.API.RegisterExtension({ id = "chat"')
assert(load(page .. "\nreturn BuildChatSettingsPage", "=Chat.lua settings page", "t", env))()({
    GetParent = function() return { GetWidth = function() return 520 end } end,
}, {
    ROW_WIDTH = 500, BUTTON_WIDTH = 160, Font = function(n) return n end,
    Title = function() return Frame("title") end,
    Section = function(_, title) return Frame("section", title) end,
    Checkbox = function(_, label) return Frame("check", label) end,
    Choice = function(_, label) return Frame("choice", label) end,
    Stepper = function(_, label) return Frame("slider", label) end,
    Button = function(_, label) return Frame("button", label) end,
})

local failed = 0
local function Check(ok, message)
    if not ok then
        failed = failed + 1
        print("FAIL " .. message)
    end
end

local placed = {}
local switched
for _, r in ipairs(made) do
    if r.kind == "section" then
        switched = nil
    elseif r.kind == "check" then
        switched = r.label
    elseif r.kind == "choice" or r.kind == "slider" then
        Check(switched == nil, r.label .. " stands under the switch " .. tostring(switched))
    end
    if r.label and kinds[r.label] then placed[r.label] = (placed[r.label] or 0) + 1 end
end
for _, name in ipairs(names) do
    Check(placed[name] == 1, name .. " is on the page " .. tostring(placed[name] or 0) .. " times")
end
print(("settings page: %d rows, %d failed"):format(#names, failed))
os.exit(failed == 0 and 0 or 1)

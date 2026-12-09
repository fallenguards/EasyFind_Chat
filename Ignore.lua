local _, chatNS = ...

local EasyFind = EasyFind
local ns = EasyFind and EasyFind._ns
if not (ns and ns.Utils) or chatNS.tooOld then return end

-- One ignore list for every character. An ignored player's lines are not
-- kept in the chat window on any of them, and each character's own in-game
-- list is kept in step: names here are offered to it, names it holds come
-- here, and a name taken off in one place leaves the others.
local Ignore = {}
chatNS.Ignore = Ignore

local UI = chatNS.UI
local Utils = ns.Utils
local CreateFrame = CreateFrame
local FL = C_FriendList
local GetTime = GetTime
local GetNormalizedRealmName, GetAutoCompleteRealms = GetNormalizedRealmName, GetAutoCompleteRealms
local ipairs, next, pairs, type = ipairs, next, pairs, type
local slower, supper = string.lower, string.upper
local tremove, tsort = table.remove, table.sort

-- Names carry a realm after the hyphen; Forever's carry a surname there.
local function Realms() return not (ns.Caps and ns.Caps.forever) end

-- Seconds between two changes sent to the game's list.
local SEND_GAP = 1
-- An empty list this long after login is empty, not late.
local LOGIN_WAIT = 15
-- The game's line for a change made to keep a character in step arrives
-- within this; a line naming no one ("Player not found.") within the second.
local HUSH_NAMED, HUSH_NAMELESS = 10, 3

local function ChatDB()
    EasyFindChatDB = type(EasyFindChatDB) == "table" and EasyFindChatDB or {}
    return EasyFindChatDB
end

local function Sub(parent, field)
    local t = parent[field]
    if type(t) ~= "table" then
        t = {}
        parent[field] = t
    end
    return t
end

-- ignored[key] = the name as the game gave it. unignored[key]: taken off, so
-- a character still listing it drops it. ignoreSent[char][key]: on that
-- character's list or offered to it once (a full list refuses for good).
local function Lists()
    local db = ChatDB()
    return Sub(db, "ignored"), Sub(db, "unignored"), Sub(db, "ignoreSent")
end

-- "First Surname" and "First-Surname" are one player.
function Ignore:Key(name)
    local plain = UI:GetPlainChatLabel(name)
    if plain == "" then return nil end
    return UI:GetChatConversationKey("player", (plain:gsub(" ", "-")))
end

-- A name with no realm. The game's list and its lines write a player of
-- another realm that way too: "Neoux" for Neoux-Ragnaros.
local function IsBare(name)
    return Realms() and not name:find("[%- ]")
end

-- The name before its realm, lowercase: "neoux" for Neoux-Ragnaros and Neoux.
local function FirstOf(name)
    if not Realms() then return nil end
    if IsBare(name) then return slower(name) end
    local first = name:match("^([^%- ]+)%-[^ ]+$")
    return first and slower(first) or nil
end

-- realmNames[lowercase realm] = its spelling: this character's realm, those
-- joined to it, and the realms of names held.
local function LearnRealms()
    local known = Sub(ChatDB(), "realmNames")
    local function Learn(realm)
        if type(realm) == "string" and realm ~= "" then known[slower(realm)] = realm end
    end
    Learn(ns.NormalizedRealmName and ns.NormalizedRealmName() or (GetNormalizedRealmName and GetNormalizedRealmName()))
    local joined = GetAutoCompleteRealms and GetAutoCompleteRealms()
    for _, realm in ipairs(type(joined) == "table" and joined or {}) do Learn(realm) end
    local ignored = Lists()
    for _, name in pairs(ignored) do
        Learn(Realms() and name:match("^[^%- ]+%-([^ ]+)$"))
    end
end

-- A bare name read on another realm is sent with that realm: bare, the
-- game here takes it for someone of this realm.
local function SendName(key, name)
    if not IsBare(name) or Ignore:Key(name) == key then return name end
    local realm = key:match("^player:[^%-]+%-(.+)$")
    if not realm then return name end
    local spelled = Sub(ChatDB(), "realmNames")[realm]
    return name .. "-" .. (spelled or (supper(realm:sub(1, 1)) .. realm:sub(2)))
end

-- The game's list wrote a player held with a realm bare on another realm,
-- and that bare copy was kept as one more player of that realm.
local function DropBareCopies()
    if not Realms() then return end
    local ignored, _, sent = Lists()
    local qualified = {}
    for _, name in pairs(ignored) do
        if not IsBare(name) then
            local first = FirstOf(name)
            if first then qualified[first] = true end
        end
    end
    for key, name in pairs(ignored) do
        if IsBare(name) and qualified[slower(name)] then
            ignored[key] = nil
            for _, marks in pairs(sent) do
                if type(marks) == "table" then marks[key] = nil end
            end
        end
    end
end

function Ignore:Has(name)
    local ignored = ChatDB().ignored
    if type(ignored) ~= "table" or not next(ignored) then return false end
    local key = self:Key(name)
    return key ~= nil and ignored[key] ~= nil
end

-- The names, sorted, for the list in settings.
function Ignore:Names()
    local out = {}
    local ignored = Lists()
    for _, name in pairs(ignored) do out[#out + 1] = name end
    tsort(out)
    return out
end

-- The game's lines still to come for quiet changes, one each: { key, first,
-- by }; hushNameless: the time a line naming no one may still arrive by.
local hushes, hushNameless = {}, 0

local function Hush(name)
    local now = GetTime()
    for i = #hushes, 1, -1 do
        if hushes[i].by < now then tremove(hushes, i) end
    end
    hushes[#hushes + 1] = { key = Ignore:Key(name), first = FirstOf(name), by = now + HUSH_NAMED }
    hushNameless = now + HUSH_NAMELESS
end

local queue, sending = {}, false
local function SendNext()
    local job = tremove(queue, 1)
    if not job then
        sending = false
        return
    end
    local listed = FL.IsIgnored and FL.IsIgnored(job.name)
    local sent
    if job.add and not listed then
        FL.AddIgnore(job.name)
        sent = true
    elseif not job.add and listed and FL.DelIgnore then
        FL.DelIgnore(job.name)
        sent = true
    end
    if sent and job.quiet then Hush(job.name) end
    Utils.SafeAfter(SEND_GAP, SendNext)
end

-- One change at a time: a login may hold many. quiet: made to keep this
-- character in step, not by the player here, so the game's line is hidden.
local function Send(add, name, quiet)
    if not (FL and FL.AddIgnore) then return end
    queue[#queue + 1] = { add = add, name = name, quiet = quiet }
    if sending then return end
    sending = true
    Utils.SafeAfter(0, SendNext)
end

-- The game's ignore lines as patterns, built at the first line: a name the
-- client lacks is left out.
local named, nameless
local function NamePattern(text)
    if type(text) ~= "string" or text == "" then return nil end
    local escaped = text:gsub("%%s", "\1")
    escaped = escaped:gsub("[%%%^%$%(%)%.%[%]%*%+%-%?]", "%%%0")
    escaped = escaped:gsub("\1", "(.+)")
    return "^" .. escaped .. "$"
end

local function BuildPatterns()
    named, nameless = {}, {}
    for _, key in ipairs({ "ERR_IGNORE_ADDED_S", "ERR_IGNORE_REMOVED_S", "ERR_IGNORE_ALREADY_S" }) do
        named[#named + 1] = NamePattern(_G[key])
    end
    for _, key in ipairs({ "ERR_IGNORE_NOT_FOUND", "ERR_IGNORE_FULL", "ERR_IGNORE_SELF" }) do
        local text = _G[key]
        if type(text) == "string" and text ~= "" then nameless[text] = true end
    end
end

local function HideSyncLines(_, _, message)
    if type(message) ~= "string" or (issecretvalue and issecretvalue(message)) then return false end
    if not named then BuildPatterns() end
    local now = GetTime()
    for i = 1, #named do
        local name = message:match(named[i])
        if name then
            local key, bare = Ignore:Key(name), IsBare(name) and slower(name)
            for h = 1, #hushes do
                local hush = hushes[h]
                if now <= hush.by and (hush.key == key or (bare and hush.first == bare)) then
                    tremove(hushes, h)
                    return true
                end
            end
            return false
        end
    end
    return nameless[message] == true and now <= hushNameless
end

local function Forget(key)
    local ignored, unignored, sent = Lists()
    ignored[key] = nil
    unignored[key] = true
    -- Ignored again later, every character is offered the name anew.
    for _, marks in pairs(sent) do
        if type(marks) == "table" then marks[key] = nil end
    end
end

function Ignore:Add(name)
    local key = self:Key(name)
    if not key then return end
    local ignored, unignored, sent = Lists()
    name = UI:GetPlainChatLabel(name)
    ignored[key] = name
    unignored[key] = nil
    local index = UI:GetChatCharacterIndex()
    if index then Sub(sent, index)[key] = true end
    Send(true, name)
end

function Ignore:Remove(name)
    local key = self:Key(name)
    if not key then return end
    local ignored = Lists()
    local listed = ignored[key]
    Forget(key)
    Send(false, listed or UI:GetPlainChatLabel(name))
end

-- The keys the game's list held at this session's last read; nil before
-- the first. settled: login is far enough behind that an empty list is an
-- empty list, not a late one.
local seen, settled

-- The game's list as it stands.
function Ignore:Sync()
    if not (FL and FL.GetNumIgnores and FL.GetIgnoreName) then return end
    local index = UI:GetChatCharacterIndex()
    if not index then return end
    local ignored, unignored, sent = Lists()
    sent = Sub(sent, index)
    -- A bare name on the game's list may be a player held here with a realm.
    local byFirst = {}
    for key, name in pairs(ignored) do
        local first = FirstOf(name)
        if first then byFirst[first] = key end
    end
    local held, count = {}, FL.GetNumIgnores() or 0
    for i = 1, count do
        local name = FL.GetIgnoreName(i)
        local key = type(name) == "string" and not (issecretvalue and issecretvalue(name)) and self:Key(name)
        if key and not ignored[key] and IsBare(name) and byFirst[slower(name)] then key = byFirst[slower(name)] end
        if key then held[key] = name end
    end
    if count == 0 and not settled then return end
    if not seen then
        for key, name in pairs(held) do
            if unignored[key] then
                Send(false, name, true)
            else
                ignored[key] = ignored[key] or name
                sent[key] = true
            end
        end
    else
        -- New since the last read: ignored in the game's own window.
        for key, name in pairs(held) do
            if not seen[key] then
                ignored[key] = ignored[key] or name
                unignored[key] = nil
                sent[key] = true
            end
        end
        -- One name gone: taken off in the game's own window. More at once
        -- is no player's doing, and nothing is taken from it.
        local gone, several
        for key in pairs(seen) do
            if not held[key] then
                several = gone ~= nil
                gone = key
            end
        end
        if gone and not several and ignored[gone] then Forget(gone) end
    end
    seen = held
    for key, name in pairs(ignored) do
        if not sent[key] then
            sent[key] = true
            if not held[key] then Send(true, SendName(key, name), true) end
        end
    end
end

local watcher = CreateFrame("Frame")
watcher:SetScript("OnEvent", function(self, event)
    if event == "PLAYER_LOGOUT" then
        -- The list empties on the way out: not a read.
        self:UnregisterAllEvents()
        return
    end
    Ignore:Sync()
end)

-- Once, at login or a load after it.
function Ignore:Start()
    if self.started or not (FL and FL.GetNumIgnores) then return end
    self.started = true
    DropBareCopies()
    LearnRealms()
    local addFilter = ChatFrame_AddMessageEventFilter or (ChatFrameUtil and ChatFrameUtil.AddMessageEventFilter)
    if addFilter then addFilter("CHAT_MSG_SYSTEM", HideSyncLines) end
    Utils.RegisterEventIfValid(watcher, "IGNORELIST_UPDATE")
    watcher:RegisterEvent("PLAYER_LOGOUT")
    Utils.SafeAfter(LOGIN_WAIT, function()
        settled = true
        Ignore:Sync()
    end)
end

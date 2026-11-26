local AG = AdventureGuide
local L = AG.Locale
local Links = {}
AG.ChatLinks = Links

-- Carry plain text over the server, then turn valid references into links locally.
local tokenPattern = "AG1:([%w_]+):(%d+):(%d+):(%d%d?[NH]):(%d+)([%d:]*)"
local messagePattern = "(%[[^%[%]|\r\n]+%])%{(" .. tokenPattern .. ")%}"

local function Checksum(text)
    local value = 0
    for i = 1, #text do value = (value * 31 + text:byte(i)) % 1000003 end
    return value
end

function Links.Token(raid, boss, mode, group, path)
    for index, entry in ipairs(raid.bosses) do
        if entry == boss then
            return ("AG1:%s:%d:%d:%s:%d%s"):format(
                raid.key, index, Checksum(boss.name), mode, group or 0, path or "")
        end
    end
end

function Links.ForSpell(raid, boss, mode, spellID, enemy)
    local function Find(abilities, parentPath)
        for index, ability in ipairs(abilities or {}) do
            if not ability.f or ability.f == enemy then
                local path = parentPath .. ":" .. index
                local id = boss.imported and ability[3] or L.SpellID(ability[3], mode)
                local secondary = boss.imported and ability.x or L.SpellID(ability.x, mode)
                if id == spellID or secondary == spellID then
                    return path, L.AbilityName(ability, id)
                end
                local childPath, label = Find(ability.c, path)
                if childPath then return childPath, label end
            end
        end
    end
    for index, group in ipairs(AG.AbilityFlags.Groups(raid, boss, mode) or {}) do
        if not group.faction or group.faction == enemy then
            local path, label = Find(group.a, "")
            if path then return Links.Token(raid, boss, mode, index, path), label end
        end
    end
end

local function Resolve(token, enemy)
    local key, index, signature, mode, groupIndex, path = token:match("^" .. tokenPattern .. "$")
    if not key then return end
    for _, catalog in ipairs({ AG.raids, AG.dungeons }) do
        for _, raid in ipairs(catalog) do
            if raid.key == key then
                local boss = raid.bosses[tonumber(index)]
                if not boss or Checksum(boss.name) ~= tonumber(signature) or boss.isLootOnly
                    or (boss.onlyDifficulty and boss.onlyDifficulty ~= mode)
                    or (boss.enemyFaction and boss.enemyFaction ~= enemy) then return end
                local supported
                for _, diff in ipairs(raid.diffs) do if diff == mode then supported = true; break end end
                if not supported then return end
                local entry = { raid = raid, boss = boss, mode = mode, panel = "OVERVIEW", label = L.Name(boss) }
                groupIndex = tonumber(groupIndex)
                if groupIndex == 0 then return path == "" and entry or nil end
                local groups = AG.AbilityFlags.Groups(raid, boss, mode)
                local group = groups and groups[groupIndex]
                if not group or (group.faction and group.faction ~= enemy) then return end
                local abilities, ability, consumed = group.a, nil, ""
                for step in path:gmatch(":(%d+)") do
                    ability = abilities and abilities[tonumber(step)]
                    if not ability or (ability.f and ability.f ~= enemy) then return end
                    abilities = ability.c
                    consumed = consumed .. ":" .. step
                end
                if not ability or consumed ~= path then return end
                local id = boss.imported and ability[3] or L.SpellID(ability[3], mode)
                entry.label = boss.imported and id and GetSpellInfo(id) or L.AbilityName(ability, id)
                entry.ability, entry.group, entry.path, entry.panel = ability, groupIndex, path, "ABILITIES"
                return entry
            end
        end
    end
end

function Links.Insert(token, label)
    if not token then return end
    label = label:gsub("[%[%]|\r\n]", " ")
    local message = "[" .. label .. "]{" .. token .. "}"
    if ChatEdit_InsertLink and ChatEdit_InsertLink(message) then return end
    if ChatFrame_OpenChat then ChatFrame_OpenChat(message) end
end

function Links.Install(open, enemyFaction)
    if not ChatFrame_AddMessageEventFilter or not ChatFrame_OnHyperlinkShow then return end
    local function Filter(_, _, message, ...)
        if not message:find("{AG1:", 1, true) then return end
        local display = message:gsub(messagePattern, function(_, token)
            local entry = Resolve(token, enemyFaction())
            if entry then
                return ("|cff64d8ff|Hadventureguide:%s|h[%s]|h|r"):format(token, entry.label)
            end
        end)
        if display ~= message then return false, display, ... end
    end
    for _, channel in ipairs({ "SAY", "YELL", "WHISPER", "WHISPER_INFORM", "GUILD", "OFFICER",
        "PARTY", "PARTY_LEADER", "RAID", "RAID_LEADER", "RAID_WARNING", "BATTLEGROUND",
        "BATTLEGROUND_LEADER", "CHANNEL" }) do
        ChatFrame_AddMessageEventFilter("CHAT_MSG_" .. channel, Filter)
    end
    local original = ChatFrame_OnHyperlinkShow
    ChatFrame_OnHyperlinkShow = function(frame, link, text, button, ...)
        local token = link and link:match("^adventureguide:(.+)$")
        if not token then return original(frame, link, text, button, ...) end
        local entry = Resolve(token, enemyFaction())
        if not entry then return end
        if IsShiftKeyDown() then
            Links.Insert(token, entry.label)
        else
            open(entry)
        end
    end
end

local AG = AdventureGuide
local L = { code = GetLocale() == "ruRU" and "ruRU" or "enUS" }
AG.Locale = L

-- English source strings are the lookup keys and the default language.
local strings = {}
local modeIndex = { ["10N"] = 1, ["25N"] = 2, ["10H"] = 3, ["25H"] = 4 }

function L.Register(code, translations)
    if code ~= L.code then return end
    for source, translation in pairs(translations) do
        strings[source] = translation
    end
end

function L.Text(source)
    if source == nil then return nil end
    return strings[source] or source
end

function L.Name(entry)
    if L.code == "ruRU" and entry.nameRU then return entry.nameRU end
    return L.Text(entry.name)
end

function L.SpellID(id, difficulty)
    local variants = AG.ICCSpellDifficulty and AG.ICCSpellDifficulty[id]
    local index = modeIndex[difficulty]
    local variant = variants and index and variants[index]
    if variant and variant > 0 then return variant end
    return id
end

function L.AbilityName(ability, spellID)
    local source, baseID = ability[1], ability[3]
    if L.code ~= "ruRU" then return source end
    if ability.nameRU then return (spellID and GetSpellInfo(spellID)) or ability.nameRU end
    local spells = L.WowheadSpells or {}
    local entry, base = spells[spellID], spells[baseID]
    local clientName = spellID and GetSpellInfo(spellID)
    local unlinked = L.ICCUnlinked and L.ICCUnlinked[source]
    return (entry and entry[1]) or (clientName and clientName ~= "" and clientName)
        or (base and base[1]) or (unlinked and unlinked[1]) or L.Text(source)
end

function L.SpellNames(boss, difficulty)
    if not boss.spellIds then return nil end
    local names, spells = {}, L.WowheadSpells or {}
    local function add(source, spellID, force)
        if force or not names[source] then names[source] = spellID end
        if L.code == "ruRU" then
            local entry = spells[spellID]
            local name = entry and entry[1] or GetSpellInfo(spellID)
            if name and (force or not names[name] or spellID < names[name]) then names[name] = spellID end
        end
    end
    for source, id in pairs(boss.spellIds) do
        add(source, boss.imported and id or L.SpellID(id, difficulty), false)
    end
    if boss.imported then
        for _, group in ipairs(boss.abilities and boss.abilities[difficulty] or {}) do
            for _, ability in ipairs(group.a) do
                if ability[3] then add(ability[1], ability[3], true) end
            end
        end
    end
    return names
end

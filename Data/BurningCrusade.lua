local AG = AdventureGuide
local L = AG.Locale
local normalAndHeroic = { "5N", "5H" }

local function BuildEncounterMode(mechanics, mode)
    local named, additional, tips, byRole = {}, {}, {}, {}
    local heroic = mode == "5H"
    for _, mechanic in ipairs(mechanics) do
        local id, label, labelRU, heroicRank, scope, role, tip, tipRU = unpack(mechanic)
        if not scope or (scope == "H" and heroic) or (scope == "N" and not heroic) then
            local spell = heroic and heroicRank ~= 0 and heroicRank or id
            spell = spell ~= 0 and spell or nil
            local row = { label, tip or "", spell, nameRU = labelRU, descRU = tipRU or "",
                role = role, heroicOnly = scope == "H" }
            if role then
                named[#named + 1] = row
                local section = byRole[role]
                if not section then
                    section = { role = role, items = {} }
                    byRole[role] = section
                    tips[#tips + 1] = section
                end
                local name = L.code == "ruRU" and labelRU or label
                if spell then name = ("{%d|%s}"):format(spell, name) end
                section.items[#section.items + 1] = name .. " — " .. (L.code == "ruRU" and tipRU or tip)
            else
                additional[#additional + 1] = row
            end
        end
    end
    local groups = {}
    if #named > 0 then groups[#groups + 1] = { n = "Key mechanics", a = named } end
    if #additional > 0 then groups[#groups + 1] = { n = "Related abilities", a = additional } end
    return groups, tips
end

-- The data modules register instances in progression order.
function AG.AddBurningCrusadeInstance(key, name, nameRU, raidMode, bosses, lore, loreRU)
    local diffs = raidMode and { raidMode } or normalAndHeroic
    local kind = raidMode and "RAIDS" or "DUNGEONS"
    local instance = { key = key, name = name, nameRU = nameRU, expansion = "TBC",
        kind = kind, diffs = diffs, bosses = bosses, lore = lore, loreRU = loreRU }
    local catalog = raidMode and AG.raids or AG.dungeons
    catalog[#catalog + 1] = instance
    for _, boss in ipairs(bosses) do
        boss.imported, boss.useClientTooltips, boss.atlasLoot = true, true, true
        boss.abilities, boss.tipsByDifficulty = {}, {}
        for _, mode in ipairs(diffs) do
            if not boss.onlyDifficulty or boss.onlyDifficulty == mode then
                boss.abilities[mode], boss.tipsByDifficulty[mode] = BuildEncounterMode(boss.mechanics, mode)
            end
        end
        boss.mechanics = nil
    end
end

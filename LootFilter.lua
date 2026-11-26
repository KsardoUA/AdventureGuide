local AG = AdventureGuide
local filter = {}
AG.LootFilter = filter

-- Loot roles per talent tree. Feral covers both damage and tank gear.
local classes = {
    WARRIOR = { mask = 1, armor = 4, weapons = "|0|1|2|3|4|5|6|7|8|10|13|15|16|18|",
        { "Arms", "Оружие", "P" },
        { "Fury", "Неистовство", "P" },
        { "Protection", "Защита", "T" },
    },
    PALADIN = { mask = 2, armor = 4, weapons = "|0|1|4|5|6|7|8|", relic = 7,
        { "Holy", "Свет", "H", extraArmor = { [1] = true, [2] = true } }, -- cloth and leather
        { "Protection", "Защита", "T" },
        { "Retribution", "Воздаяние", "P" },
    },
    HUNTER = { mask = 4, armor = 3, weapons = "|0|1|2|3|6|7|8|10|13|15|18|",
        { "Beast Mastery", "Повелитель зверей", "P" },
        { "Marksmanship", "Стрельба", "P" },
        { "Survival", "Выживание", "P" },
    },
    ROGUE = { mask = 8, armor = 2, weapons = "|0|2|3|4|7|13|15|16|18|",
        { "Assassination", "Ликвидация", "P" },
        { "Combat", "Бой", "P" },
        { "Subtlety", "Скрытность", "P" },
    },
    PRIEST = { mask = 16, armor = 1, weapons = "|4|10|15|19|",
        { "Discipline", "Послушание", "H" },
        { "Holy", "Свет", "H" },
        { "Shadow", "Тьма", "C" },
    },
    DEATHKNIGHT = { mask = 32, armor = 4, weapons = "|0|1|4|5|6|7|8|", relic = 10,
        { "Blood", "Кровь", "T" },
        { "Frost", "Лёд", "P" },
        { "Unholy", "Нечестивость", "P" },
    },
    SHAMAN = { mask = 64, armor = 3, weapons = "|0|1|4|5|10|13|15|", relic = 9,
        { "Elemental", "Стихии", "C" },
        { "Enhancement", "Совершенствование", "P" },
        { "Restoration", "Исцеление", "H" },
    },
    MAGE = { mask = 128, armor = 1, weapons = "|7|10|15|19|",
        { "Arcane", "Тайная магия", "C" },
        { "Fire", "Огонь", "C" },
        { "Frost", "Лёд", "C" },
    },
    WARLOCK = { mask = 256, armor = 1, weapons = "|7|10|15|19|",
        { "Affliction", "Колдовство", "C" },
        { "Demonology", "Демонология", "C" },
        { "Destruction", "Разрушение", "C" },
    },
    DRUID = { mask = 1024, armor = 2, weapons = "|4|5|6|10|13|15|", relic = 8,
        { "Balance", "Баланс", "C" },
        { "Feral Combat", "Сила зверя", "PB" },
        { "Restoration", "Исцеление", "H", extraArmor = { [1] = true } }, -- cloth
    },
}
filter.classes = classes

function filter.SpecName(class, spec)
    local names = classes[class][spec]
    return names[AG.Locale.code == "ruRU" and 2 or 1]
end

local function HasRole(roles, role)
    return string.find(roles, role, 1, true) ~= nil
end

local function WeaponMatches(class, spec, subclass, inv)
    if inv == 15 or inv == 25 or inv == 26 then return true end -- ranged stat sticks and wands
    local twoHanded = inv == 17
    if class == "WARRIOR" then
        if spec == 1 then return twoHanded end
        if spec == 2 then
            -- Titan's Grip works for axes, maces and swords.
            return not twoHanded or subclass == 1 or subclass == 5 or subclass == 8
        end
        return not twoHanded and (subclass == 0 or subclass == 4 or subclass == 7 or subclass == 13)
    end
    if class == "PALADIN" then
        return twoHanded == (spec == 3)
    end
    if class == "DEATHKNIGHT" then return twoHanded or spec ~= 1 end
    if class == "ROGUE" then return spec ~= 1 or subclass == 15 end
    if class == "SHAMAN" and spec == 2 then return not twoHanded and subclass ~= 15 end
    return true
end

local function SpecMatches(data, class, choices, spec)
    local kind, subclass, inv, roles = data[1], data[2], data[3], data[4]
    local specialization = choices[spec]
    local specRoles = specialization[3]
    if kind == 2 then
        if not string.find(choices.weapons, "|" .. subclass .. "|", 1, true) then return false end
        if not WeaponMatches(class, spec, subclass, inv) then return false end
        if HasRole(roles, "P") and (class == "WARRIOR" and spec == 3 or class == "PALADIN" and spec == 2
            or class == "DEATHKNIGHT" and spec == 1) then
            return true -- tanks also use physical weapons without tank stats
        end
    elseif kind == 4 then
        if inv == 28 then
            if subclass ~= choices.relic then return false end
        elseif inv == 14 then
            if class ~= "WARRIOR" and class ~= "PALADIN" and class ~= "SHAMAN" then return false end
        elseif inv == 1 or inv == 3 or inv == 5 or inv == 6 or inv == 7 or inv == 8
            or inv == 9 or inv == 10 or inv == 20 then
            local extraArmor = specialization.extraArmor
            if subclass ~= choices.armor and not (extraArmor and extraArmor[subclass]) then return false end
        end
    end
    if HasRole(roles, "S") and choices.armor ~= 4 then return false end
    for i = 1, #specRoles do
        if HasRole(roles, specRoles:sub(i, i)) then return true end
    end
    return false
end

-- WoW 3.3.5 InventoryType values, normalized to the journal's slot menu.
local slots = {
    [1] = "HEAD", [2] = "NECK", [3] = "SHOULDER", [5] = "CHEST",
    [6] = "WAIST", [7] = "LEGS", [8] = "FEET", [9] = "WRIST", [10] = "HAND",
    [11] = "FINGER", [12] = "TRINKET", [13] = "WEAPON", [14] = "SHIELD",
    [15] = "RANGED", [16] = "CLOAK", [17] = "2HWEAPON", [20] = "CHEST",
    [21] = "WEAPONMAINHAND", [22] = "WEAPONOFFHAND", [23] = "HOLDABLE",
    [25] = "RANGED", [26] = "RANGED", [28] = "RELIC",
}
function filter.EquipmentSlot(itemID)
    local profile = AG.lootItemProfiles[itemID]
    local slot = profile and slots[profile[3]]
    return slot and ("INVTYPE_" .. slot)
end

function filter.Matches(entry, class, spec)
    if not class then return true end
    if entry[4] and not string.find("," .. entry[4] .. ",", "," .. class .. ",", 1, true) then
        return false
    end
    local data = AG.lootItemProfiles[entry[1]]
    if not data then return true end -- unknown items and ordinary non-equipment remain visible
    local choices = classes[class]
    local classMask = data[5]
    if classMask and math.floor(classMask / choices.mask) % 2 == 0 then return false end
    if data[3] == 0 then return true end -- class-restricted tier tokens
    if spec then return SpecMatches(data, class, choices, spec) end
    for i = 1, #choices do
        if SpecMatches(data, class, choices, i) then return true end
    end
    return false
end

local AG = AdventureGuide

local function Stub(name, npc, ru) return { name = name, nameRU = ru, npc = npc, summary = "", phases = {}, loot = {} } end

local raid = {
    key = "ICC",
    expansion = "WOTLK",
    name = "Icecrown Citadel",
    nameRU = "Цитадель Ледяной Короны",
    diffs = { "10N", "10H", "25N", "25H" },
    bg = "Interface\\AddOns\\AdventureGuide\\Media\\ICC.tga",
    portrait = "Interface\\AddOns\\AdventureGuide\\Media\\ICC-portrait.tga",
    bosses = {},
}
AG.raids[#AG.raids + 1] = raid
local B = raid.bosses

-- 1. Lord Marrowgar (fully filled in as the reference entry; verify against Wowhead)
B[1] = {
    name = "Lord Marrowgar",
    nameRU = "Лорд Ребрад",
    npc = 36612,
    summary = "First boss of the Lower Spire. The fight alternates between a stationary "
        .. "tank-and-spank phase and Bone Storm, during which he charges around the room.",
    summaryHeroic = "Same mechanics as Normal, but Bone Spike Graveyard keeps being cast during Bone Storm.",
    phases = {
        { name = "Normal phase", abilities = {
            { spell = 69055, role = "TANK",
              desc = "Heavy cleave on everything in front of the boss. Tanks stack so the damage is split." },
            { spell = 69146, role = "DPS",
              desc = "Marrowgar summons lines of frost fire that move in a straight line. Sidestep them." },
            { spell = 69057,
              desc = "Impales a random player on a bone spike, stunning them. Kill the spike quickly to free the player." },
        } },
        { name = "Bone Storm", abilities = {
            { spell = 69076,
              desc = "Marrowgar becomes a whirlwind and moves around the room. Stay away from him and avoid Coldflame." },
            { spell = 69057, diffs = "10H,25H",
              desc = "Bone spikes keep appearing during Bone Storm." },
        } },
    },
    loot = {
        -- real lists are assigned in Data\ICC_Loot.lua
    },
}

-- 2-12: stubs, same format as above. Fill in from Wowhead.
B[2]  = Stub("Lady Deathwhisper", 36855, "Леди Смертный Шепот")
B[3]  = Stub("Icecrown Gunship Battle", 0, "Бой на кораблях")
B[4]  = Stub("Deathbringer Saurfang", 37813, "Саурфанг Смертоносный")
B[5]  = Stub("Festergut", 36626, "Тухлопуз")
B[6]  = Stub("Rotface", 36627, "Гниломорд")
B[7]  = Stub("Professor Putricide", 36678, "Профессор Мерзоцид")
B[8]  = Stub("Blood Prince Council", 37970, "Совет Принцев Крови")
B[9]  = Stub("Blood-Queen Lana'thel", 37955, "Кровавая королева Лана'тель")
B[10] = Stub("Valithria Dreamwalker", 36789, "Валитрия Сноходица")
B[11] = Stub("Sindragosa", 36853, "Синдрагоса")
B[12] = Stub("The Lich King", 36597, "Король-лич")
B[13] = Stub("Other Enemies", 0, "Другие противники")   -- loot only

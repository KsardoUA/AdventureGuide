local AG = AdventureGuide
local MEDIA = "Interface\\AddOns\\AdventureGuide\\Media\\"
local art = {
    TBC_BWB = {
        [1] = "TBC_BWB-1",
        [2] = "TBC_BWB-2",
    },
    TBC_ZAM = {
        [1] = "TBC_ZAM-1",
        [2] = "TBC_ZAM-2",
        [3] = "TBC_ZAM-3",
        [4] = "TBC_ZAM-4",
        [5] = "TBC_ZAM-5",
        [6] = "TBC_ZAM-6",
    },
    TBC_BT = {
        [1] = "TBC_BT-1",
        [2] = "TBC_BT-2",
        [3] = "TBC_BT-3",
        [4] = "TBC_BT-4",
        [5] = "TBC_BT-5",
        [6] = "TBC_BT-6",
        [7] = "TBC_BT-7",
        [8] = "TBC_BT-8",
        [9] = "TBC_BT-9",
    },
    TBC_KAR = {
        [1] = "TBC_KAR-1",
        [2] = "TBC_KAR-2",
        [3] = "TBC_KAR-3",
        [4] = "TBC_KAR-4",
        [5] = "TBC_KAR-5",
        [6] = "TBC_KAR-6",
        [7] = "TBC_KAR-7",
        [8] = "TBC_KAR-8",
        [9] = "TBC_KAR-9",
        [10] = "TBC_KAR-10",
        [11] = "TBC_KAR-11",
        [12] = "TBC_KAR-12",
        [13] = "TBC_KAR-13",
        [14] = "TBC_KAR-14",
    },
    TBC_SSC = {
        [1] = "TBC_SSC-1",
        [2] = "TBC_SSC-2",
        [3] = "TBC_SSC-3",
        [4] = "TBC_SSC-4",
        [5] = "TBC_SSC-5",
        [6] = "TBC_SSC-6",
    },
    TBC_GRU = {
        [1] = "TBC_GRU-1",
        [2] = "TBC_GRU-2",
    },
    TBC_HYJ = {
        [1] = "TBC_HYJ-1",
        [2] = "TBC_HYJ-2",
        [3] = "TBC_HYJ-3",
        [4] = "TBC_HYJ-4",
        [5] = "TBC_HYJ-5",
    },
    TBC_MAG = {
        [1] = "TBC_MAG-1",
    },
    TBC_SWP = {
        [1] = "TBC_SWP-1",
        [2] = "TBC_SWP-2",
        [3] = "TBC_SWP-3",
        [4] = "TBC_SWP-4",
        [5] = "TBC_SWP-5",
        [6] = "TBC_SWP-6",
    },
    TBC_EYE = {
        [1] = "TBC_EYE-1",
        [2] = "TBC_EYE-2",
        [3] = "TBC_EYE-3",
        [4] = "TBC_EYE-4",
    },
}

for _, raid in ipairs(AG.raids) do
    if raid.expansion == "TBC" then
        raid.modelBackground = MEDIA .. "models\\" .. raid.key .. ".tga"
    end
    local portraits = art[raid.key]
    if portraits then
        local key = raid.key
        raid.bg = MEDIA .. "raids\\" .. key .. ".tga"
        raid.portrait = MEDIA .. "raids\\" .. key .. "-portrait.tga"
        raid.hasBossArt = true
        for index, name in pairs(portraits) do
            local boss = raid.bosses[index]
            boss.listPic = { tex = MEDIA .. "boss\\" .. name .. ".tga", w = 128, h = 64 }
            boss.mapPortrait = MEDIA .. "boss\\" .. name .. "-portrait.tga"
        end
    end
end

for _, dungeon in ipairs(AG.dungeons) do
    if dungeon.expansion == "TBC" then
        local file = MEDIA .. "dungeons\\" .. dungeon.key
        dungeon.bg = file .. ".tga"
        dungeon.portrait = file .. "-portrait.tga"
        dungeon.modelBackground = dungeon.bg
        dungeon.hasBossArt = true
        for index, boss in ipairs(dungeon.bosses) do
            if not boss.isLootOnly and not boss.isTrash then
                boss.listPic = {
                    tex = MEDIA .. "boss\\" .. dungeon.key .. "-" .. index .. ".tga",
                    w = 128, h = 64,
                }
            end
        end
    end
end

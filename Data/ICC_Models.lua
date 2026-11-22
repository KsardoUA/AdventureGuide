-- Boss-list cutouts and portrait-slot metadata.
local AG = AdventureGuide
local B = AG.raids[1].bosses
local DIR = "Interface\\AddOns\\AdventureGuide\\Media\\boss\\"
local ICON = "Interface\\Icons\\"

B[1].pic = { tex = DIR .. "icon-marrowgar", w = 128, h = 64 }
B[2].pic = { tex = DIR .. "icon-deathwhisper", w = 128, h = 64 }
B[4].pic = { tex = DIR .. "icon-saurfang", w = 128, h = 64 }
B[5].pic = { tex = DIR .. "icon-festergut", w = 128, h = 64 }
B[6].pic = { tex = DIR .. "icon-rotface", w = 128, h = 64 }
B[7].pic = { tex = DIR .. "icon-putricide", w = 128, h = 64 }
B[8].pic = { tex = DIR .. "icon-council", w = 128, h = 64 }
B[9].pic = { tex = DIR .. "icon-lanathel", w = 128, h = 64 }
B[10].pic = { tex = DIR .. "icon-valithria", w = 128, h = 64 }
B[11].pic = { tex = DIR .. "icon-sindragosa", w = 128, h = 64 }
B[12].pic = { tex = DIR .. "icon-lichking", w = 128, h = 64 }
B[3].picByEnemy = {   -- the commander of the faction the player fights
    Horde    = { tex = DIR .. "ag-saurfang.tga", w = 128, h = 64 },
    Alliance = { tex = DIR .. "ag-muradin.tga", w = 128, h = 64 },
}

B[3].factionSplit = true
-- {text as in the source, text vs a Horde enemy, text vs an Alliance enemy}
B[3].factionText = {
    { "Saurfang or Muradin strike", "Saurfang strikes", "Muradin strikes" },
    { "Saurfang or Muradin", "Saurfang", "Muradin" },
}
B[3].modelPortraits = {
    { name = "Muradin Bronzebeard", nameRU = "Мурадин Бронзобород", faction = "Alliance" },
    { name = "Varok Saurfang", nameRU = "Варок Саурфанг", faction = "Horde" },
}
B[8].modelPortraits = {
    { name = "Prince Valanar", nameRU = "Принц Валанар" },
    { name = "Prince Keleseth", nameRU = "Принц Келесет" },
    { name = "Prince Taldaram", nameRU = "Принц Талдарам" },
}

B[13].isTrash = true
B[13].noAbilities = true
B[13].icon = ICON .. "Spell_Shadow_RaiseDead"

local AG = AdventureGuide
local icc = AG.raids[1]
local MEDIA = "Interface\\AddOns\\AdventureGuide\\Media\\raids\\"

AG.raids = {
    { key = "VOA", expansion = "WOTLK", name = "Vault of Archavon", nameRU = "Склеп Аркавона",
      bg = MEDIA .. "VOA.tga", portrait = MEDIA .. "VOA-portrait.tga", diffs = {"10N", "25N"}, bosses = {},
      lore = "An ancient Titan prison located beneath Wintergrasp Fortress, guarded by massive elemental watchers.",
      loreRU = "Древняя тюрьма титанов под крепостью Озера Ледяных Оков. Её охраняют огромные хранители стихий." },
    { key = "NAXX", expansion = "WOTLK", name = "Naxxramas", nameRU = "Наксрамас",
      bg = MEDIA .. "NAXX.tga", portrait = MEDIA .. "NAXX-portrait.tga", diffs = {"10N", "25N"}, bosses = {},
      lore = "Naxxramas is a floating necropolis commanded by Kel'Thuzad, serving as the vanguard of the Lich King's Scourge forces.",
      loreRU = "Летающий некрополь под командованием Кел’Тузада служит передовым оплотом Плети Короля-лича." },
    { key = "OS", expansion = "WOTLK", name = "The Obsidian Sanctum", nameRU = "Обсидиановое святилище",
      bg = MEDIA .. "OS.tga", portrait = MEDIA .. "OS-portrait.tga", diffs = {"10N", "25N"}, bosses = {},
      lore = "Located beneath Wyrmrest Temple, this chamber of the Black Dragonflight was corrupted by Deathwing's brood to create the Twilight Dragonflight.",
      loreRU = "Святилище чёрных драконов под Храмом Драконьего Покоя, где выводок Смертокрыла создал сумеречных драконов." },
    { key = "EOE", expansion = "WOTLK", name = "The Eye of Eternity", nameRU = "Око Вечности",
      bg = MEDIA .. "EOE.tga", portrait = MEDIA .. "EOE-portrait.tga", diffs = {"10N", "25N"}, bosses = {},
      lore = "The heart of the Nexus in Coldarra, where the Aspect of Magic redirects Azeroth's ley lines.",
      loreRU = "Сердце Нексуса в Хладарре. Отсюда Аспект магии перенаправляет силовые линии Азерота." },
    { key = "ULD", expansion = "WOTLK", name = "Ulduar", nameRU = "Ульдуар",
      bg = MEDIA .. "ULD.tga", portrait = MEDIA .. "ULD-portrait.tga", diffs = {"10N", "25N"}, bosses = {},
      lore = "A massive Titan complex in the Storm Peaks, built to house and imprison the Old God Yogg-Saron, whose corruption eventually subverted its Keepers.",
      loreRU = "Огромный комплекс титанов в Грозовой Гряде. Здесь заточён Йогг-Сарон, чьё влияние со временем подчинило хранителей." },
    { key = "TOC", expansion = "WOTLK", name = "Trial of the Crusader", nameRU = "Испытание крестоносца",
      bg = MEDIA .. "TOC.tga", portrait = MEDIA .. "TOC-portrait.tga", diffs = {"10N", "25N", "10H", "25H"}, bosses = {},
      lore = "Located at the Argent Coliseum in Icecrown, Tirion Fordring organized this tournament to test Azeroth's greatest champions before assaulting Icecrown Citadel.",
      loreRU = "Тирион Фордринг устроил турнир в Колизее Серебряного Авангарда в Ледяной Короне, чтобы испытать героев Азерота перед штурмом Цитадели." },
    { key = "ONY", expansion = "WOTLK", name = "Onyxia's Lair", nameRU = "Логово Ониксии",
      bg = MEDIA .. "ONY.tga", portrait = MEDIA .. "ONY-portrait.tga", diffs = {"10N", "25N"}, bosses = {},
      lore = "A level 80 revamp of the classic raid in Dustwallow Marsh.",
      loreRU = "Обновлённая версия классического рейда в Пылевых топях для игроков 80-го уровня." },
    icc,
    { key = "RS", expansion = "WOTLK", name = "The Ruby Sanctum", nameRU = "Рубиновое святилище",
      bg = MEDIA .. "RS.tga", portrait = MEDIA .. "RS-portrait.tga", diffs = {"10N", "25N", "10H", "25H"}, bosses = {},
      lore = "Located beneath Wyrmrest Temple, this chamber of the Red Dragonflight was assaulted by the Black Dragonflight as a prelude to the Cataclysm.",
      loreRU = "Святилище красных драконов под Храмом Драконьего Покоя. Накануне Катаклизма на него напали чёрные драконы." },
}

icc.hasBossArt = true
icc.bg = MEDIA .. "ICC.tga"
icc.portrait = MEDIA .. "ICC-portrait.tga"
icc.lore = "The monolithic fortress of the Lich King, constructed around the Frozen Throne at the heart of Icecrown."
icc.loreRU = "Могучая крепость Короля-лича, возведённая вокруг Ледяного Трона в самом сердце Ледяной Короны."

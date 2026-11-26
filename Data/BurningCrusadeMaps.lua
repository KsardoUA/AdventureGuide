-- Burning Crusade map areas and encounter markers, based on the supplied Atlas plates.
local maps = AdventureGuide.maps

maps.TBC_KAR = {
    {name = "Lower tower", nameRU = "Нижние этажи", file = "KarazhanStart.blp", ratio = 1, pins = {{1, 0.1528, 0.4400}, {2, 0.1278, 0.6343}, {3, 0.9306, 0.6257}, {4, 0.4389, 0.6114}, {11, 0.7083, 0.9114}, {12, 0.2583, 0.1257}, {13, 0.2917, 0.1543}, {14, 0.3250, 0.1257}}},
    {name = "Upper tower", nameRU = "Верхние этажи", file = "KarazhanEnd.blp", ratio = 1, pins = {{5, 0.2000, 0.1743}, {6, 0.2444, 0.7714}, {7, 0.5806, 0.5943}, {8, 0.4667, 0.3114}, {9, 0.8389, 0.1229}, {10, 0.9167, 0.7971}}},
}
maps.TBC_GRU = {
    {file = "GruulsLair.blp", ratio = 1, pins = {{1, 0.5250, 0.4314}, {2, 0.1889, 0.2000}}},
}
maps.TBC_MAG = {
    {file = "HCMagtheridonsLair.blp", ratio = 1, pins = {{1, 0.5028, 0.7143}}},
}
maps.TBC_SSC = {
    {file = "CFRSerpentshrineCavern.blp", ratio = 1, pins = {{1, 0.3833, 0.7457}, {2, 0.4250, 0.5371}, {3, 0.4444, 0.2714}, {4, 0.5083, 0.1914}, {5, 0.6583, 0.2743}, {6, 0.8111, 0.5457}}},
}
maps.TBC_EYE = {
    {file = "TempestKeepTheEye.blp", ratio = 1, pins = {{1, 0.5000, 0.5743}, {2, 0.1417, 0.4743}, {3, 0.8556, 0.4743}, {4, 0.4972, 0.1314}}},
}
maps.TBC_HYJ = {
    {file = "CoTHyjal.blp", ratio = 1, pins = {{1, 0.1917, 0.4629}, {2, 0.2639, 0.5229}, {3, 0.6167, 0.3371}, {4, 0.5944, 0.4029}, {5, 0.8083, 0.3314}}},
}
maps.TBC_BT = {
    {name = "Temple entrance", nameRU = "Вход в храм", file = "BlackTempleStart.blp", ratio = 1, pins = {{1, 0.5056, 0.5343}, {2, 0.4389, 0.3371}, {3, 0.6389, 0.6343}}},
    {name = "Lower halls", nameRU = "Нижние залы", file = "BlackTempleBasement.blp", ratio = 1, pins = {{4, 0.1667, 0.6143}, {5, 0.4861, 0.1286}, {6, 0.7500, 0.8543}}},
    {name = "Upper halls", nameRU = "Верхние залы", file = "BlackTempleTop.blp", ratio = 1, pins = {{7, 0.8028, 0.1943}, {8, 0.5639, 0.5629}, {9, 0.2083, 0.7571}}},
}
maps.TBC_ZAM = {
    {file = "ZulAman.blp", ratio = 1, pins = {{1, 0.3028, 0.7171}, {2, 0.2389, 0.2857}, {3, 0.4833, 0.6714}, {4, 0.5083, 0.2914}, {5, 0.6556, 0.5314}, {6, 0.9000, 0.5314}}},
}
maps.TBC_SWP = {
    {file = "SunwellPlateau.blp", ratio = 1, pins = {{1, 0.3194, 0.3086}, {2, 0.6806, 0.5457}, {3, 0.7167, 0.6229}, {4, 0.6472, 0.1857}, {5, 0.7639, 0.1086}, {6, 0.6500, 0.3114}}},
}
maps.TBC_RAM = {
    {file = "HCHellfireRamparts.blp", ratio = 1, pins = {{1, 0.7583, 0.3486}, {2, 0.2889, 0.2257}, {3, 0.2472, 0.7400}}},
}
maps.TBC_BLF = {
    {file = "HCBloodFurnace.blp", ratio = 1, pins = {{1, 0.3000, 0.3514}, {2, 0.4139, 0.1314}, {3, 0.6528, 0.3600}}},
}
maps.TBC_SHH = {
    {file = "HCTheShatteredHalls.blp", ratio = 1, pins = {{1, 0.2389, 0.6514}, {2, 0.1583, 0.1114}, {3, 0.5694, 0.3400}, {4, 0.8028, 0.5714}}},
}
maps.TBC_SLP = {
    {file = "CFRTheSlavePens.blp", ratio = 1, pins = {{1, 0.4889, 0.3457}, {2, 0.5750, 0.4400}, {3, 0.8000, 0.7257}, {4, 0.3194, 0.5114}}},
}
maps.TBC_UBG = {
    {file = "CFRTheUnderbog.blp", ratio = 1, pins = {{1, 0.7139, 0.8200}, {2, 0.8139, 0.3400}, {3, 0.4000, 0.3057}, {4, 0.2194, 0.4543}}},
}
maps.TBC_STV = {
    {file = "CFRTheSteamvault.blp", ratio = 1, pins = {{1, 0.5444, 0.1743}, {2, 0.2444, 0.7914}, {3, 0.9083, 0.4343}}},
}
maps.TBC_MAT = {
    {file = "AuchManaTombs.blp", ratio = 1, pins = {{1, 0.4639, 0.3171}, {2, 0.6944, 0.7457}, {3, 0.3583, 0.5543}, {4, 0.2861, 0.5400}}},
}
maps.TBC_AUC = {
    {file = "AuchAuchenaiCrypts.blp", ratio = 1, pins = {{1, 0.4417, 0.6857}, {2, 0.8333, 0.4771}}},
}
maps.TBC_SEH = {
    {file = "AuchSethekkHalls.blp", ratio = 1, pins = {{1, 0.4778, 0.6086}, {2, 0.2611, 0.4829}, {3, 0.2500, 0.2343}}},
}
maps.TBC_SLA = {
    {file = "AuchShadowLabyrinth.blp", ratio = 1, pins = {{1, 0.1833, 0.4486}, {2, 0.2361, 0.6857}, {3, 0.5389, 0.5714}, {4, 0.8472, 0.4486}}},
}
maps.TBC_OHB = {
    {file = "CoTOldHillsbrad.blp", ratio = 1, pins = {{1, 0.8028, 0.5743}, {2, 0.7083, 0.5971}, {3, 0.4528, 0.2543}}},
}
maps.TBC_BMR = {
    {name = "Dark Portal event", nameRU = "Событие у Тёмного портала", file = "CoTBlackMorass.blp", ratio = 1, pins = {{1, 0.4361, 0.6914}, {2, 0.5056, 0.6914}, {3, 0.5750, 0.6914}}},
}
maps.TBC_MEC = {
    {file = "TempestKeepMechanar.blp", ratio = 1, pins = {{1, 0.4500, 0.5657}, {2, 0.6417, 0.5200}, {3, 0.5806, 0.3714}, {4, 0.4722, 0.0971}, {5, 0.1833, 0.4714}}},
}
maps.TBC_BOT = {
    {file = "TempestKeepBotanica.blp", ratio = 1, pins = {{1, 0.4444, 0.2943}, {2, 0.2472, 0.2943}, {3, 0.0806, 0.4600}, {4, 0.3500, 0.6771}, {5, 0.3444, 0.3914}}},
}
maps.TBC_ARC = {
    {file = "TempestKeepArcatraz.blp", ratio = 1, pins = {{1, 0.6028, 0.4257}, {2, 0.2889, 0.6600}, {3, 0.1222, 0.6629}, {4, 0.7222, 0.1457}}},
}
maps.TBC_MGT = {
    {file = "MagistersTerrace.blp", ratio = 1, pins = {{1, 0.4111, 0.2514}, {2, 0.8333, 0.3086}, {3, 0.3694, 0.5200}, {4, 0.0694, 0.4743}}},
}

maps.TBC_BWB = {
    {name = "Hellfire Peninsula", nameRU = "Полуостров Адского Пламени", worldMap = "Hellfire", ratio = 1.5, pins = {{18728, 0.63, 0.16}}},
    {name = "Shadowmoon Valley", nameRU = "Долина Призрачной Луны", worldMap = "ShadowmoonValley", ratio = 1.5, pins = {{17711, 0.71, 0.44}}},
}

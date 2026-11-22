-- Encounter sources are listed above their respective entries.
-- Difficulty variants ordered 10 normal, 25 normal, 10 heroic, 25 heroic.
local AG = AdventureGuide
local L = AG.Locale
local spells = {
    [355] = { "Taunt", "Провокация" },
    [17731] = { "Eruption", "Извержение", { 17731, 69294 } },
    [18392] = { "Fireball", "Огненный шар", { 18392, 68926 } },
    [18431] = { "Bellowing Roar", "Раскатистый рев" },
    [18435] = { "Flame Breath", "Огненное дыхание", { 18435, 68970 } },
    [18500] = { "Wing Buffet", "Рассечение крылом", { 18500, 69293 } },
    [18619] = { "Breath", "Дыхание" },
    [55852] = { "Power Spark", "Яркая искра" },
    [56091] = { "Flame Spike", "Пламенный шип" },
    [56092] = { "Engulf in Flames", "Окутать пламенем" },
    [56105] = { "Vortex", "Воронка" },
    [56152] = { "Power Spark", "Искра мощи" },
    [56272] = { "Arcane Breath", "Дыхание Чар", { 56272, 60072, 56272, 60072 } },
    [56397] = { "Arcane Barrage", "Чародейский обстрел" },
    [56438] = { "Arcane Overload", "Волшебная перегрузка" },
    [56505] = { "Surge of Power", "Прилив мощи" },
    [56908] = { "Flame Breath", "Огненное дыхание", { 56908, 58956, 56908, 58956 } },
    [56909] = { "Cleave", "Рассекающий удар" },
    [56910] = { "Tail Lash", "Удар хвостом", { 56910, 58957, 56910, 58957 } },
    [57058] = { "Arcane Shock", "Чародейское потрясение", { 57058, 60073, 57058, 60073 } },
    [57060] = { "Haste", "Ускорение" },
    [57090] = { "Revivify", "Реанимация" },
    [57092] = { "Blazing Speed", "Молниеносность" },
    [57108] = { "Flame Shield", "Пламенный щит" },
    [57143] = { "Life Burst", "Дыхание жизни" },
    [57407] = { "Surge of Power", "Прилив мощи", { 57407, 60936, 57407, 60936 } },
    [57430] = { "Static Field", "Электростатическое поле" },
    [57432] = { "Arcane Pulse", "Чародейский импульс" },
    [57492] = { "Flame Tsunami Damage Aura", "Аура урона огненного цунами" },
    [57570] = { "Shadow Breath", "Темное дыхание", { 57570, 59126, 57570, 59126 } },
    [57571] = { "Lava Strike", "Лавовый удар" },
    [57579] = { "Shadow Fissure", "Расщелина тьмы", { 57579, 59127, 57579, 59127 } },
    [57835] = { "Gift of Twilight", "Дар Сумерек" },
    [57935] = { "Twilight Torment", "Сумеречное мучение" },
    [58105] = { "Power of Shadron", "Сила Шадрона" },
    [58766] = { "Gift of Twilight", "Дар Сумерек" },
    [58793] = { "Hatch Eggs", "Высидеть яйца" },
    [58835] = { "Twilight Torment", "Сумеречная пытка" },
    [60639] = { "Twilight Revenge", "Сумеречная месть" },
    [60708] = { "Fade Armor", "Таяние брони" },
    [61248] = { "Power of Tenebron", "Сила Тенеброн" },
    [61251] = { "Power of Vesperon", "Сила Весперона" },
    [61254] = { "Will of Sartharion", "Воля Сартариона" },
    [61632] = { "Berserk", "Берсерк" },
    [61693] = { "Arcane Storm", "Чародейская буря", { 61693, 61694, 61693, 61694 } },
    [65488] = { "Mind Flay", "Пытка разума", { 65488, 68042, 68043, 68044 } },
    [65490] = { "Vampiric Touch", "Прикосновение вампира", { 65490, 68091, 68092, 68093 } },
    [65492] = { "Mind Blast", "Взрыв разума", { 65492, 68038, 68039, 68040 } },
    [65541] = { "Shadow Word: Pain", "Слово Тьмы: Боль", { 65541, 68088, 68089, 68090 } },
    [65542] = { "Silence", "Немота" },
    [65543] = { "Psychic Scream", "Ментальный крик" },
    [65544] = { "Dispersion", "Слияние с Тьмой" },
    [65545] = { "Psychic Horror", "Глубинный ужас" },
    [65546] = { "Dispel Magic", "Рассеивание заклинаний", { 65546, 68624, 68625, 68626 } },
    [65547] = { "PvP Trinket", "PvP-аксессуар" },
    [65684] = { "Dark Essence", "Темная сущность", { 65684, 67176, 67177, 67178 } },
    [65686] = { "Light Essence", "Светлая сущность", { 65686, 67222, 67223, 67224 } },
    [65724] = { "Empowered Darkness", "Могущественная Тьма", { 65724, 67213, 67214, 67215 } },
    [65748] = { "Empowered Light", "Могущественный Свет", { 65748, 67216, 67217, 67218 } },
    [65767] = { "Light Surge", "Светлая волна", { 65767, 67274, 67275, 67276 } },
    [65769] = { "Dark Surge", "Темная волна", { 65769, 67265, 67266, 67267 } },
    [65774] = { "Swarm Scarab", "Скарабей из роя" },
    [65790] = { "Counterspell", "Антимагия" },
    [65791] = { "Arcane Blast", "Чародейская вспышка", { 65791, 67997, 67998, 67999 } },
    [65792] = { "Frost Nova", "Кольцо льда" },
    [65793] = { "Blink", "Скачок" },
    [65795] = { "Unleashed Light", "Освобожденный Свет", { 65795, 67238, 67239, 67240 } },
    [65799] = { "Arcane Barrage", "Чародейский обстрел", { 65799, 67994, 67995, 67996 } },
    [65800] = { "Arcane Explosion", "Чародейский взрыв", { 65800, 68000, 68001, 68002 } },
    [65801] = { "Polymorph", "Превращение" },
    [65802] = { "Ice Block", "Ледяная глыба" },
    [65807] = { "Frostbolt", "Ледяная стрела", { 65807, 68003, 68004, 68005 } },
    [65808] = { "Unleashed Dark", "Освобожденная тьма", { 65808, 67172, 67173, 67174 } },
    [65809] = { "Fear", "Страх" },
    [65810] = { "Corruption", "Порча", { 65810, 68133, 68134, 68135 } },
    [65812] = { "Unstable Affliction", "Нестабильное колдовство", { 65812, 68154, 68155, 68156 } },
    [65814] = { "Curse of Agony", "Проклятие агонии", { 65814, 68136, 68137, 68138 } },
    [65815] = { "Curse of Exhaustion", "Проклятие изнеможения" },
    [65816] = { "Hellfire", "Адское Пламя", { 65816, 68145, 68146, 68147 } },
    [65819] = { "Searing Pain", "Жгучая боль", { 65819, 68148, 68149, 68150 } },
    [65821] = { "Shadow Bolt", "Стрела Тьмы", { 65821, 68151, 68152, 68153 } },
    [65854] = { "Starfire", "Звездный огонь", { 65854, 67947, 67948, 67949 } },
    [65855] = { "Insect Swarm", "Рой насекомых", { 65855, 67941, 67942, 67943 } },
    [65856] = { "Moonfire", "Лунный огонь", { 65856, 67944, 67945, 67946 } },
    [65857] = { "Entangling Roots", "Гнев деревьев" },
    [65858] = { "Shield of Lights", "Щит Света", { 65858, 67259, 67260, 67261 } },
    [65859] = { "Cyclone", "Смерч" },
    [65860] = { "Barkskin", "Дубовая кожа" },
    [65861] = { "Force of Nature", "Сила Природы" },
    [65862] = { "Wrath", "Гнев", { 65862, 67951, 67952, 67953 } },
    [65863] = { "Faerie Fire", "Волшебный огонь" },
    [65866] = { "Explosive Shot", "Разрывной выстрел", { 65866, 67983, 67984, 67985 } },
    [65867] = { "Steady Shot", "Верный выстрел" },
    [65868] = { "Shoot", "Выстрел", { 65868, 67988, 67989, 67990 } },
    [65870] = { "Disengage", "Отрыв" },
    [65871] = { "Deterrence", "Сдерживание" },
    [65874] = { "Shield of Darkness", "Щит Тьмы", { 65874, 67256, 67257, 67258 } },
    [65875] = { "Twin's Pact", "Договор близнецов", { 65875, 67303, 67304, 67305 } },
    [65876] = { "Twin's Pact", "Договор близнецов", { 65876, 67306, 67307, 67308 } },
    [65877] = { "Wyvern Sting", "Укус виверны" },
    [65880] = { "Frost Trap", "Ледяная ловушка" },
    [65883] = { "Aimed Shot", "Прицельный выстрел", { 65883, 67977, 67978, 67979 } },
    [65916] = { "Power of the Twins", "Сила близнецов", { 65916, 67248, 67249, 67250 } },
    [65919] = { "Impale", "Прокалывание", { 65919, 67858, 67859, 67860 } },
    [65922] = { "Pursuing Spikes", "Настигающие шипы" },
    [65924] = { "Overpower", "Превосходство" },
    [65926] = { "Mortal Strike", "Смертельный удар", { 65926, 68782, 68783, 68784 } },
    [65930] = { "Intimidating Shout", "Устрашающий крик" },
    [65932] = { "Retaliation", "Возмездие" },
    [65935] = { "Disarm", "Разоружение" },
    [65936] = { "Sunder Armor", "Раскол брони" },
    [65940] = { "Shattering Throw", "Сокрушительный бросок" },
    [65947] = { "Bladestorm", "Вихрь клинков" },
    [65950] = { "Touch of Light", "Прикосновение Света", { 65950, 67296, 67297, 67298 } },
    [65954] = { "Hemorrhage", "Кровоизлияние" },
    [65955] = { "Fan of Knives", "Веер клинков", { 65955, 68097, 68098, 68099 } },
    [65956] = { "Blade Flurry", "Шквал клинков" },
    [65957] = { "Eviscerate", "Потрошение", { 65957, 68094, 68095, 68096 } },
    [65960] = { "Blind", "Ослепление" },
    [65961] = { "Cloak of Shadows", "Плащ Теней" },
    [65970] = { "Stormstrike", "Удар бури" },
    [65973] = { "Earth Shock", "Земной шок", { 65973, 68100, 68101, 68102 } },
    [65974] = { "Lava Lash", "Вскипание лавы" },
    [65980] = { "Bloodlust", "Жажда крови" },
    [65983] = { "Heroism", "Героизм" },
    [65989] = { "Grounding Totem", "Тотем заземления" },
    [65990] = { "Windfury Totem", "Тотем неистовства ветра" },
    [65992] = { "Tremor Totem", "Тотем трепета" },
    [66001] = { "Touch of Darkness", "Прикосновение Тьмы", { 66001, 67281, 67282, 67283 } },
    [66003] = { "Crusader Strike", "Удар воина Света" },
    [66004] = { "Seal of Command", "Печать повиновения", { 66004, 68020, 68021, 68022 } },
    [66005] = { "Judgement of Command", "Правосудие повиновения", { 66005, 68017, 68018, 68019 } },
    [66006] = { "Divine Storm", "Божественная буря" },
    [66007] = { "Hammer of Justice", "Молот правосудия" },
    [66008] = { "Repentance", "Покаяние" },
    [66009] = { "Hand of Protection", "Длань защиты" },
    [66010] = { "Divine Shield", "Божественный щит" },
    [66011] = { "Avenging Wrath", "Гнев карателя" },
    [66012] = { "Freezing Slash", "Замораживающий выпад" },
    [66013] = { "Penetrating Cold", "Пронизывающий холод", { 66013, 67700, 68509, 68510 } },
    [66017] = { "Death Grip", "Хватка смерти", { 66017, 68753, 68754, 68755 } },
    [66018] = { "Strangulate", "Удушение" },
    [66019] = { "Death Coil", "Лик смерти", { 66019, 67929, 67930, 67931 } },
    [66020] = { "Chains of Ice", "Ледяные оковы" },
    [66021] = { "Icy Touch", "Ледяное прикосновение", { 66021, 67938, 67939, 67940 } },
    [66023] = { "Icebound Fortitude", "Незыблемость льда" },
    [66046] = { "Light Vortex", "Светлая воронка", { 66046, 67206, 67207, 67208 } },
    [66047] = { "Frost Strike", "Ледяной удар", { 66047, 67935, 67936, 67937 } },
    [66053] = { "Riptide", "Быстрина", { 66053, 68118, 68119, 68120 } },
    [66054] = { "Hex", "Сглаз" },
    [66055] = { "Lesser Healing Wave", "Малая волна исцеления", { 66055, 68115, 68116, 68117 } },
    [66056] = { "Cleanse Spirit", "Очищение духа", { 66056, 68627, 68628, 68629 } },
    [66058] = { "Dark Vortex", "Темная воронка", { 66058, 67182, 67183, 67184 } },
    [66063] = { "Earth Shield", "Щит земли" },
    [66065] = { "Rejuvenation", "Омоложение", { 66065, 67971, 67972, 67973 } },
    [66066] = { "Nourish", "Покровительство природы", { 66066, 67965, 67966, 67967 } },
    [66067] = { "Regrowth", "Восстановление", { 66067, 67968, 67969, 67970 } },
    [66068] = { "Thorns", "Шипы" },
    [66069] = { "Twin Spike", "Шип близнецов", { 66069, 67309, 67310, 67311 } },
    [66071] = { "Nature's Grasp", "Хватка природы" },
    [66075] = { "Twin Spike", "Шип близнецов", { 66075, 67312, 67313, 67314 } },
    [66086] = { "Tranquility", "Спокойствие", { 66086, 67974, 67975, 67976 } },
    [66092] = { "Determination", "Решимость" },
    [66093] = { "Lifebloom", "Жизнецвет", { 66093, 67957, 67958, 67959 } },
    [66099] = { "Power Word: Shield", "Слово силы: Щит", { 66099, 68032, 68033, 68034 } },
    [66100] = { "Mana Burn", "Сожжение маны", { 66100, 68026, 68027, 68028 } },
    [66104] = { "Flash Heal", "Быстрое исцеление", { 66104, 68023, 68024, 68025 } },
    [66112] = { "Holy Light", "Свет небес", { 66112, 68011, 68012, 68013 } },
    [66113] = { "Flash of Light", "Вспышка Света", { 66113, 68008, 68009, 68010 } },
    [66114] = { "Holy Shock", "Шок небес", { 66114, 68014, 68015, 68016 } },
    [66116] = { "Cleanse", "Очищение", { 66116, 68621, 68622, 68623 } },
    [66118] = { "Leeching Swarm", "Жуки-трупоеды", { 66118, 67630, 68646, 68647 } },
    [66128] = { "Spider Frenzy", "Бешенство пауков" },
    [66134] = { "Shadow Strike", "Теневой удар" },
    [66177] = { "Renew", "Обновление", { 66177, 68035, 68036, 68037 } },
    [66178] = { "Shadowstep", "Шаг сквозь тень", { 66178, 68759, 68760, 68761 } },
    [66193] = { "Permafrost", "Вечная мерзлота", { 66193, 67855, 67856, 67857 } },
    [66197] = { "Legion Flame", "Пламя Легиона", { 66197, 68123, 68124, 68125 } },
    [66207] = { "Wing Clip", "Подрезать крылья" },
    [66228] = { "Nether Power", "Сила Пустоты", { 66228, 67106, 67107, 67108 } },
    [66237] = { "Incinerate Flesh", "Испепеление плоти", { 66237, 67049, 67050, 67051 } },
    [66242] = { "Burning Inferno", "Пылающая геенна", { 66242, 67059, 67060, 67061 } },
    [66258] = { "Infernal Eruption", "Инфернальное извержение", { 66258, 67901, 67902, 67903 } },
    [66264] = { "Nether Portal", "Врата Пустоты", { 66264, 68404, 68405, 68406 } },
    [66283] = { "Spinning Pain Spike", "Крутящийся шип боли" },
    [66313] = { "Fire Bomb", "Огненная бомба" },
    [66330] = { "Staggering Stomp", "Сотрясающий топот", { 66330, 67647, 67648, 67649 } },
    [66331] = { "Impale", "Прокалывание", { 66331, 67477, 67478, 67479 } },
    [66336] = { "Mistress' Kiss", "Поцелуй Госпожи", { 66336, 67076, 67077, 67078 } },
    [66378] = { "Shivan Slash", "Демонический разрез", { 66378, 67097, 67098, 67099 } },
    [66406] = { "Snobolled!", "Получи снобольда!" },
    [66407] = { "Head Crack", "Трещина в черепе" },
    [66408] = { "Batter", "Побои" },
    [66494] = { "Fel Streak", "Дорожка скверны" },
    [66528] = { "Fel Lightning", "Молния скверны", { 66528, 67029, 67030, 67031 } },
    [66532] = { "Fel Fireball", "Огненный шар Скверны", { 66532, 66963, 66964, 66965 } },
    [66613] = { "Hammer of Justice", "Молот правосудия" },
    [66636] = { "Rising Anger", "Вскипающий гнев" },
    [66683] = { "Massive Crash", "Могучее сокрушение", { 66683, 67660, 67661, 67662 } },
    [66689] = { "Arctic Breath", "Арктическое дыхание", { 66689, 67650, 67651, 67652 } },
    [66734] = { "Trample", "Тяжелый шаг" },
    [66758] = { "Staggered Daze", "Глубокое потрясение" },
    [66759] = { "Frothing Rage", "Кипящая ярость", { 66759, 67657, 67658, 67659 } },
    [66770] = { "Ferocious Butt", "Свирепое бодание", { 66770, 67654, 67655, 67656 } },
    [66794] = { "Sweep", "Сбивание", { 66794, 67644, 67645, 67646 } },
    [66796] = { "Fire Spit", "Плевок огнем", { 66796, 67632, 67633, 67634 } },
    [66819] = { "Acidic Spew", "Кислотная рвота", { 66819, 67609, 67610, 67611 } },
    [66820] = { "Molten Spew", "Жгучая рвота", { 66820, 67635, 67636, 67637 } },
    [66823] = { "Paralytic Toxin", "Паралитический токсин", { 66823, 67618, 67619, 67620 } },
    [66824] = { "Paralytic Bite", "Парализующий укус", { 66824, 67612, 67613, 67614 } },
    [66830] = { "Paralysis", "Паралич" },
    [66870] = { "Burning Bile", "Горящая желчь", { 66870, 67621, 67622, 67623 } },
    [66879] = { "Burning Bite", "Обжигающий укус", { 66879, 67624, 67625, 67626 } },
    [66880] = { "Acid Spit", "Кислотный плевок", { 66880, 67606, 67607, 67608 } },
    [66883] = { "Slime Pool", "Лужа жижи", { 66883, 67641, 67642, 67643 } },
    [66901] = { "Paralytic Spray", "Парализующие брызги", { 66901, 67615, 67616, 67617 } },
    [66902] = { "Burning Spray", "Горящие брызги", { 66902, 67627, 67628, 67629 } },
    [67322] = { "Submerge", "Погружение" },
    [67345] = { "Whirl", "Вращение", { 67345, 67663, 67664, 67665 } },
    [67514] = { "Summon Felhunter", "Призыв охотника Скверны" },
    [67518] = { "Devour Magic", "Пожирание магии" },
    [67519] = { "Spell Lock", "Запрет чар" },
    [67574] = { "Pursued by Anub'arak", "Вас преследует Ануб'арак" },
    [67590] = { "Powering Up", "Накопление энергии", { 67590, 67602, 67603, 67604 } },
    [67720] = { "Expose Weakness", "Выявление слабости" },
    [67777] = { "Call Pet", "Призыв питомца" },
    [67793] = { "Claw", "Цапнуть", { 67793, 67980, 67981, 67982 } },
    [68335] = { "Enrage", "Исступление" },
    [68595] = { "Champion's Aegis", "Эгида чемпиона" },
    [68667] = { "Surge of Adrenaline", "Всплеск адреналина" },
    [68757] = { "Hand of Freedom", "Длань свободы" },
    [68764] = { "Charge", "Рывок" },
    [68867] = { "Tail Sweep", "Взмах хвостом", { 68867, 69286 } },
    [68868] = { "Cleave", "Рассекающий удар" },
}

local encounters = {
    -- https://www.wowhead.com/wotlk/ru/guide/raids/onyxias-lair-80/onyxia-strategy
    [10184] = {
        groups = {
            { "all", "Phase 1 · On the ground", "Фаза 1 · На земле", {
                { 68868, "Up to ten targets can be hit. Attack from the flank, outside the boss's model.", "Под удар могут попасть до десяти целей. Атакуйте с фланга, не заходя внутрь модели босса." },
                { 18500, "The frontal hit ignores armor and knocks players back. Tank with your back to the rear wall.", "Удар перед боссом игнорирует броню и отбрасывает. Танкуйте спиной к дальней стене." },
                { 18435, "Onyxia breathes fire in a cone in front of her. Point her away from the raid.", "Ониксия выдыхает пламя конусом перед собой. Разворачивайте её от рейда." },
                { 68867, "The tail knocks back players behind Onyxia and can send them into the eggs.", "Хвост отбрасывает игроков позади Ониксии и может забросить их в кладку яиц." },
            } },
            { "all", "Phase 2 · In the air", "Фаза 2 · В воздухе", {
                { 18392, "Spread out so the impact does not hit players around the target.", "Рассредоточьтесь, чтобы взрыв не задел игроков рядом с целью." },
                { 18619, "When she takes a deep breath, check which way she is facing and move out of her flight path.", "Когда Ониксия глубоко вдыхает, посмотрите, куда она развёрнута, и уйдите с линии пролёта." },
            } },
            { "all", "Phase 3 · Back on the ground", "Фаза 3 · Возвращение на землю", {
                { 18431, "Prepare for a three-second fear after landing. Keep the boss facing away from the raid as you regain control.", "После приземления будьте готовы к трёхсекундному страху. Восстановив контроль, держите босса лицом от рейда." },
                { 17731, "Lava bursts from cracks in the floor. Move onto solid ground before the fear.", "Из трещин в полу вырывается лава. До страха отойдите на целый участок пола." },
            } },
        },
        notes = {
            { "all", "RAID", "Onyxia takes off at 65% and lands at 40%. On the ground the raid uses one flank, clear of {18435} and {68867}.", "Ониксия взлетает при 65% и садится при 40%. На земле держитесь на одном фланге, вне зоны действия {18435} и {68867}." },
            { "all", "RAID", "Move out of the flight path during {18619}. After landing, avoid cracks before {18431} to reduce the risk from {17731}.", "Во время {18619} уходите с линии пролёта. После посадки отойдите от трещин до {18431}, чтобы снизить риск попасть под {17731}." },
            { "all", "TANK", "Stay within healing range while moving Onyxia into position.", "Пока ведёте Ониксию на позицию, оставайтесь в радиусе исцеления." },
            { "all", "TANK", "Keep the back wall behind you to limit the knockback from {18500}.", "Встаньте спиной к дальней стене пещеры, чтобы сократить отбрасывание от {18500}." },
            { "all", "TANK", "Use {355} as Onyxia lands in phase 3, before she reaches the casters.", "Примените {355} при посадке Ониксии в третьей фазе, пока она не добралась до заклинателей." },
            { "all", "MELEE", "Use the same flank as the ranged group.", "Держитесь на том же фланге, что и бойцы дальнего боя." },
            { "all", "MELEE", "Avoid stepping into the boss's model. Both {68868} and {18435} originate near its center.", "Не заходите внутрь модели босса. {68868} и {18435} действуют от её центра." },
            { "all", "MELEE", "Let the tank pick up each Onyxian Lair Guard before attacking.", "Начинайте атаковать стража логова Ониксии после того, как его подхватит танк." },
            { "all", "RANGED", "Reach the flank before stopping to cast, or the opening {68867} can knock you away.", "Доберитесь до фланга, прежде чем останавливаться для применения заклинаний, иначе первый {68867} может отбросить вас." },
            { "all", "RANGED", "At the start of phase 2, regroup with the tank and use area attacks on the whelps.", "В начале второй фазы соберитесь у танка и уничтожьте дракончиков массовыми атаками." },
            { "all", "RANGED", "After the whelps fall, focus Onyxia and push her to 40%. Leave the Lair Guards to melee.", "После гибели дракончиков атакуйте Ониксию до 40%. Стражей логова оставьте бойцам ближнего боя." },
            { "all", "HEALER", "Follow the tank as Onyxia is being positioned so you stay in healing range.", "Следуйте за танком, пока он ведёт Ониксию на позицию, чтобы он оставался в радиусе исцеления." },
            { "all", "HEALER", "Get to the flank before stopping to cast so you avoid the first {68867}.", "Займите место на фланге до начала применения заклинаний, чтобы не попасть под первый {68867}." },
            { "all", "HEALER", "If stray whelps target you, lead them into the melee group so they are caught in area attacks.", "Если на вас переключились дракончики, приведите их к бойцам ближнего боя под массовые атаки." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/beasts-of-northrend-master-strategy-guide-toc-25/
    ["beasts"] = {
        groups = {
            { "all", "Gormok the Impaler", "Гормок Пронзающий Клык", {
                { 66331, "Swap tanks before the stacking bleed becomes unmanageable.", "Меняйтесь танками до опасного числа стаков кровотечения." },
                { 66330, "Stay out of the stomp if casting from range. Prepare to heal through its damage.", "Заклинатели держатся вне радиуса топота. Лекари готовятся к урону." },
                { 66636, "Gormok hits harder as he throws more Snobolds. Save defensives for later stacks.", "С каждым брошенным снобольдом Гормок бьёт сильнее. Оставьте защиту на поздние стаки." },
            } },
            { "all", "Snobolds", "Снобольды", {
                { 66406, "Switch to the Snobold mounted on a player, especially a healer or caster.", "Переключайтесь на снобольда на игроке, особенно если он мешает лекарю или заклинателю." },
                { 66313, "Step out of the fire on the ground.", "Выходите из огня на земле." },
                { 66408, "", "" },
                { 66407, "", "" },
            } },
            { "all", "Acidmaw", "Кислотная Утроба", {
                { 66880, "", "" },
                { 66819, "", "" },
                { 66824, "The poison slows its target until paralysis. Bring Burning Bile into contact to remove it.", "Яд замедляет цель вплоть до паралича. Для снятия подойдите к игроку с горящей желчью." },
                { 66901, "", "" },
                { 66823, "", "" },
                { 66830, "", "" },
                { 66883, "", "" },
                { 66794, "", "" },
            } },
            { "all", "Dreadscale", "Жуткая Чешуя", {
                { 66796, "", "" },
                { 66820, "", "" },
                { 66879, "", "" },
                { 66902, "", "" },
                { 66870, "Move away from the group unless you are clearing Paralytic Toxin from a player.", "Отходите от группы, если вам не нужно снимать паралитический яд с игрока." },
                { 68335, "The surviving worm enrages. Be ready to cover the higher tank damage.", "Оставшийся червь впадает в ярость. Готовьтесь к повышенному урону по танку." },
            } },
            { "all", "Icehowl", "Ледяной Рёв", {
                { 66770, "", "" },
                { 67345, "", "" },
                { 66689, "Spread so the breath does not freeze several players together.", "Рассредоточьтесь, чтобы дыхание не заморозило сразу нескольких игроков." },
                { 66683, "", "" },
                { 66734, "After the knockback, get out of the marked charge lane. A clean miss stuns Icehowl.", "После отбрасывания уйдите с линии разбега. Промах оглушает Ледяного Рёва." },
                { 66758, "", "" },
                { 66759, "If the charge hits anyone, remove the resulting rage quickly.", "Если разбег задел игрока, быстро снимите ярость." },
            } },
            { "normal", "Normal charge escape", "Разбег в обычном режиме", {
                { 68667, "Use the movement boost to escape the charge lane.", "Используйте ускорение, чтобы уйти с линии разбега." },
            } },
        },
        notes = {
            { "all", "RAID", "Leave fire, clear {66823} with {66870}, and move sideways out of {66734}.", "Выходите из огня, снимайте {66823} с помощью {66870} и уходите вбок от {66734}." },
            { "all", "TANK", "Swap on {66331} and point both worms away from the raid. Cover the surviving worm’s enrage.", "Меняйтесь по {66331} и направляйте обоих червей от рейда. Используйте защиту на ярости выжившего червя." },
            { "all", "HEALER", "Cover the bleed on both tanks after a swap. Heal targeted worm and Icehowl damage without clumping.", "После смены лечите кровотечение на обоих танках. Поддерживайте цели червей и Ледяного Рёва, сохраняя дистанцию." },
            { "all", "MELEE", "Kill nearby Snobolds, leave pools during worm movement and burst during {66758}.", "Убивайте ближайших снобольдов, выходите из луж и используйте усиления во время {66758}." },
            { "all", "RANGED", "Pick off Snobolds on casters. Spread for {66689} and clear poison on the assigned side.", "Снимайте снобольдов с заклинателей. Рассредоточьтесь для {66689} и снимайте яд на назначенной стороне." },
            { "heroic", "LEADER", "Plan for timed phase arrivals and possible overlap. Players must dodge {66734} without the normal speed boost.", "Учитывайте, что фазы могут наложиться по таймеру. От {66734} нужно уходить без ускорения обычного режима." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/lord-jaraxxus-master-strategy-guide-toc-25/
    [34780] = {
        groups = {
            { "all", "Lord Jaraxxus", "Лорд Джараксус", {
                { 66532, "Interrupt the cast on the tank and dispel the periodic effect if it lands.", "Прерывайте заклинание по танку. Если оно прошло, снимите периодический эффект." },
                { 66528, "", "" },
                { 66228, "Steal or purge these stacks promptly to cut incoming magic damage.", "Быстро похищайте или снимайте стаки, чтобы снизить входящий магический урон." },
                { 66197, "Carry the flame away from other players and leave a clear path for the raid.", "Уводите пламя от игроков и оставляйте рейду свободный проход." },
                { 66237, "Heal through the absorption before it expires, or the raid takes Burning Inferno.", "Снимите поглощение исцелением до окончания эффекта, иначе рейд получит «Пылающий ад»." },
                { 66242, "", "" },
            } },
            { "all", "Portals, volcanoes and demons", "Порталы, вулканы и демоны", {
                { 66264, "", "" },
                { 66258, "", "" },
                { 66378, "", "" },
                { 66283, "", "" },
                { 66494, "", "" },
            } },
            { "heroic", "Heroic summons", "Призывы в героическом режиме", {
                { 66336, "The next non-instant cast can lock that school. Trigger it on a safe school before resuming your main casts.", "Следующее немгновенное заклинание может заблокировать школу. Вызовите блокировку безопасной школы, прежде чем вернуться к основным заклинаниям." },
                { name = "Priority targets", nameRU = "Приоритетные цели", desc = "Portals and volcanoes can be attacked on heroic. Destroy them before they produce more demons.", descRU = "В героике порталы и вулканы можно атаковать. Уничтожайте их до появления новых демонов." },
            } },
        },
        notes = {
            { "all", "RAID", "Spread for {66528}, move out with {66197} and help interrupt {66532}.", "Рассредоточьтесь из-за {66528}, отходите с {66197} и помогайте прерывать {66532}." },
            { "all", "TANK", "Keep Jaraxxus steady and assign the off-tank to pick up Mistresses and Infernals as they spawn.", "Держите Джараксуса на месте и назначьте второго танка на госпож и инферналов по мере появления." },
            { "all", "HEALER", "Heal {66237} targets until the absorption is gone. Cover splash damage without stacking.", "Лечите цели {66237}, пока поглощение не исчезнет. Отлечивайте массовый урон, не собираясь вместе." },
            { "all", "MELEE", "Rotate interrupts on {66532} and switch to the assigned demons or summoning objects.", "Чередуйте прерывания {66532} и переключайтесь на назначенных демонов или объекты призыва." },
            { "all", "RANGED", "Purge or steal {66228} and switch promptly to priority adds.", "Снимайте или похищайте {66228} и быстро переключайтесь на приоритетных противников." },
            { "heroic", "LEADER", "Call portal and volcano spawns for an immediate switch. Assign backup control while casters deal with {66336}.", "Объявляйте появление порталов и вулканов для немедленного переключения. Назначьте запасной контроль, пока заклинатели справляются с {66336}." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/faction-champions-master-strategy-guide-toc-25/
    ["champions"] = {
        groups = {
            { "all", "Encounter rules", "Правила боя", {
                { 68595, "Champions take reduced area damage. Focus one target and stagger crowd control to manage diminishing returns.", "Чемпионы получают сниженный массовый урон. Бейте одну цель и чередуйте контроль с учётом уменьшения его длительности." },
            } },
            { "heroic", "Heroic champions", "Чемпионы в героическом режиме", {
                { 65547, "Expect champions to break control. Reapply a different control effect or use defensives to survive their focus.", "Чемпионы могут освобождаться от контроля. Примените другой вид контроля или используйте защиту против их фокуса." },
            } },
            { "all", "Restoration Druid", "Друид-лекарь", {
                { 66093, "", "" },
                { 66066, "", "" },
                { 66067, "", "" },
                { 66065, "", "" },
                { 66068, "", "" },
                { 66086, "", "" },
                { 65860, "", "" },
                { 66071, "", "" },
            } },
            { "all", "Restoration Shaman", "Шаман-лекарь", {
                { 66055, "", "" },
                { 66053, "", "" },
                { 66056, "", "" },
                { 65983, "", "" },
                { 65980, "", "" },
                { 66054, "", "" },
                { 66063, "", "" },
                { 65973, "", "" },
            } },
            { "all", "Holy Paladin", "Паладин Света", {
                { 68757, "", "" },
                { 66010, "", "" },
                { 66116, "", "" },
                { 66113, "", "" },
                { 66112, "", "" },
                { 66114, "", "" },
                { 66009, "", "" },
                { 66613, "", "" },
            } },
            { "all", "Discipline Priest", "Жрец Послушания", {
                { 66177, "", "" },
                { 66099, "", "" },
                { 66104, "", "" },
                { 65546, "", "" },
                { 66100, "", "" },
                { 65543, "", "" },
            } },
            { "all", "Shadow Priest", "Жрец Тьмы", {
                { 65542, "", "" },
                { 65490, "", "" },
                { 65541, "", "" },
                { 65488, "", "" },
                { 65492, "", "" },
                { 65545, "", "" },
                { 65544, "", "" },
            } },
            { "all", "Warlock", "Чернокнижник", {
                { 65816, "", "" },
                { 65810, "", "" },
                { 65814, "", "" },
                { 65815, "", "" },
                { 65809, "", "" },
                { 65819, "", "" },
                { 65821, "", "" },
                { 65812, "", "" },
                { 67514, "", "" },
            } },
            { "all", "Mage", "Маг", {
                { 65799, "", "" },
                { 65791, "", "" },
                { 65800, "", "" },
                { 65793, "", "" },
                { 65790, "", "" },
                { 65792, "", "" },
                { 65807, "", "" },
                { 65802, "", "" },
                { 65801, "", "" },
            } },
            { "all", "Hunter", "Охотник", {
                { 65883, "", "" },
                { 65871, "", "" },
                { 65870, "", "" },
                { 65866, "", "" },
                { 65880, "", "" },
                { 65868, "", "" },
                { 65867, "", "" },
                { 66207, "", "" },
                { 65877, "", "" },
                { 67777, "", "" },
            } },
            { "all", "Balance Druid", "Друид Баланса", {
                { 65862, "", "" },
                { 65856, "", "" },
                { 65854, "", "" },
                { 65855, "", "" },
                { 65857, "", "" },
                { 65863, "", "" },
                { 65859, "", "" },
                { 65861, "", "" },
            } },
            { "all", "Warrior", "Воин", {
                { 65947, "", "" },
                { 65930, "", "" },
                { 65926, "", "" },
                { 68764, "", "" },
                { 65935, "", "" },
                { 65924, "", "" },
                { 65936, "", "" },
                { 65940, "", "" },
                { 65932, "", "" },
            } },
            { "all", "Death Knight", "Рыцарь смерти", {
                { 66020, "", "" },
                { 66019, "", "" },
                { 66017, "", "" },
                { 66047, "", "" },
                { 66023, "", "" },
                { 66021, "", "" },
                { 66018, "", "" },
            } },
            { "all", "Rogue", "Разбойник", {
                { 65955, "", "" },
                { 65960, "", "" },
                { 65961, "", "" },
                { 65956, "", "" },
                { 66178, "", "" },
                { 65954, "", "" },
                { 65957, "", "" },
            } },
            { "all", "Enhancement Shaman", "Шаман Совершенствования", {
                { 65973, "", "" },
                { 65974, "", "" },
                { 65970, "", "" },
                { 65989, "", "" },
                { 65990, "", "" },
                { 65992, "", "" },
            } },
            { "all", "Retribution Paladin", "Паладин Воздаяния", {
                { 66011, "", "" },
                { 66003, "", "" },
                { 66010, "", "" },
                { 66006, "", "" },
                { 66007, "", "" },
                { 66009, "", "" },
                { 66005, "", "" },
                { 66008, "", "" },
                { 66004, "", "" },
            } },
            { "all", "Felhunter", "Охотник Скверны", {
                { 67518, "", "" },
                { 67519, "", "" },
            } },
            { "all", "Hunter pet", "Питомец охотника", {
                { 67793, "", "" },
            } },
        },
        notes = {
            { "all", "RAID", "Mark a kill target, interrupt enemy healers and use different types of control on other champions. Use defensives if focused.", "Отмечайте цель для убийства, прерывайте вражеских лекарей и применяйте разные виды контроля на остальных. Используйте защиту, если вас атакуют." },
            { "all", "TANK", "Peel melee champions off allies with slows, grips and stuns. On normal, taunts can buy a brief window.", "Снимайте бойцов ближнего боя с союзников замедлениями, притягиванием и оглушениями. В обычном режиме провокация даёт короткую передышку." },
            { "all", "HEALER", "Move away from enemy interrupts and prioritize instant heals when a player is focused. Dispel dangerous control when possible.", "Держитесь вдали от вражеских прерываний и используйте мгновенное исцеление, если игрок попал под фокус. По возможности снимайте опасный контроль." },
            { "all", "MELEE", "Interrupt enemy healing and peel off if {65947} or another large melee burst threatens you.", "Прерывайте вражеское исцеление и отходите, если вам угрожает {65947} или другая сильная атака ближнего боя." },
            { "all", "RANGED", "Kite pursuing champions and purge defensive buffs when your class can.", "Кайтите преследующих чемпионов и снимайте защитные усиления, если позволяет класс." },
            { "all", "LEADER", "Set a kill order after identifying the lineup. Call trinkets, breaks and target changes.", "Назначайте порядок убийства после определения состава. Объявляйте снятие контроля, выход из контроля и смену целей." },
            { "heroic", "TANK", "Champions are immune to taunt in heroic. Rely on control and defensive support.", "В героике чемпионы невосприимчивы к провокации. Используйте контроль и защиту союзников." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/twin-valkyrs-strategy-guide-toc-25/
    ["twins"] = {
        lore = "Fjola Lightbane and Eydis Darkbane are twin val'kyr who once served Odyn and are now enslaved by the Lich King. One embodies Light, the other Darkness, and both must be fought at once. Their battle is the last trial in the Coliseum before meeting Anub'arak.",
        loreRU = "Фьола Погибель Света и Эйдис Погибель Тьмы — сёстры-валькиры, когда-то служившие Одину, а ныне порабощённые Королём-личем. Одна воплощает Свет, другая — Тьму, и сражаться с ними нужно одновременно. Их бой — последнее испытание в Колизее перед встречей с Ануб'араком.",
        groups = {
            { "all", "Essences and orbs", "Сущности и сферы", {
                { 65684, "", "" },
                { 65686, "", "" },
                { 65808, "", "" },
                { 65795, "", "" },
                { 67590, "", "" },
                { 65724, "", "" },
                { 65748, "", "" },
            } },
            { "all", "Fjola Lightbane", "Фьола Погибель Света", {
                { 66075, "", "" },
                { 65767, "", "" },
                { 65858, "Break the shield so Twin’s Pact can be interrupted.", "Разбейте щит, чтобы можно было прервать «Договор близнецов»." },
                { 65876, "", "" },
                { 66046, "Match the light essence before the vortex resolves.", "Смените сущность на светлую до срабатывания вихря." },
            } },
            { "all", "Eydis Darkbane", "Эйдис Погибель Тьмы", {
                { 66069, "", "" },
                { 65769, "", "" },
                { 65874, "Break the shield so Twin’s Pact can be interrupted.", "Разбейте щит, чтобы можно было прервать «Договор близнецов»." },
                { 65875, "", "" },
                { 66058, "Match the dark essence before the vortex resolves.", "Смените сущность на тёмную до срабатывания вихря." },
            } },
            { "all", "Shared tank pressure", "Общие атаки по танкам", {
                { 65916, "Use a defensive on the active twin while the other channels her pact.", "Используйте защиту на активной валь’кире, пока вторая произносит договор." },
            } },
            { "heroic", "Heroic Touch", "Прикосновение в героике", {
                { 65950, "Change to the light essence to clear the harmful Light Touch.", "Смените сущность на светлую, чтобы снять вредное прикосновение света." },
                { 66001, "Change to the dark essence to clear the harmful Dark Touch.", "Смените сущность на тёмную, чтобы снять вредное прикосновение тьмы." },
            } },
        },
        notes = {
            { "all", "RAID", "Take the assigned essence. Collect same-color orbs, avoid opposite-color orbs, and match the color of {66046} or {66058}.", "Возьмите назначенную сущность. Собирайте сферы своего цвета, избегайте противоположных и меняйте цвет под {66046} или {66058}." },
            { "all", "TANK", "Position both twins for a quick shield swap and use defensives when {65916} is active.", "Ставьте валь’кир так, чтобы рейд быстро переключался на щит. Используйте защиту во время {65916}." },
            { "all", "HEALER", "Cover the active tank during {65916}. Prepare group healing for vortex damage or orb mistakes.", "Усиливайте исцеление активного танка во время {65916}. Готовьте массовое исцеление на вихрь и ошибки со сферами." },
            { "all", "MELEE", "Switch immediately to {65858} or {65874}, then interrupt the pact when the shield breaks.", "Сразу переключайтесь на {65858} или {65874}, затем прервите договор после разрушения щита." },
            { "all", "RANGED", "Watch approaching orbs and maintain a clear route to an essence. Help break the shield when called.", "Следите за приближающимися сферами и держите проход к сущности свободным. Помогайте разбивать щит по команде." },
            { "heroic", "RAID", "Use the matching essence to clear {65950} or {66001}.", "Смените сущность на соответствующий цвет, чтобы снять {65950} или {66001}." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/anubarak-master-strategy-guide-toc-25/
    [34564] = {
        groups = {
            { "all", "Phase 1 · Surface", "Фаза 1 · На поверхности", {
                { 66012, "Have defensives ready for the tank stun and follow-up damage.", "Подготовьте защиту на оглушение танка и последующий урон." },
                { 66013, "Keep the marked players alive, especially in phase 3.", "Поддерживайте отмеченных игроков, особенно в третьей фазе." },
                { 66193, "Shoot down assigned frost spheres to make safe ice patches for add tanking and stopping spikes.", "Сбивайте назначенные сферы, чтобы создать ледяные участки для танкования противников и остановки шипов." },
            } },
            { "all", "Phase 2 · Underground", "Фаза 2 · Под землёй", {
                { 67574, "The marked player kites the spikes away from the raid and into assigned ice at the right moment.", "Отмеченный игрок ведёт шипы в стороне от рейда и в нужный момент заводит их на назначенный лёд." },
                { 65922, "", "" },
                { 65919, "Do not stand in the path of the pursuing spikes.", "Не стойте на пути преследующих шипов." },
                { 65774, "", "" },
                { 66092, "", "" },
            } },
            { "all", "Burrowers", "Нерубские землекопы", {
                { 67720, "", "" },
                { 66128, "Separate add packs if their frenzy makes them too dangerous.", "Разводите группы противников, если их бешенство становится опасным." },
                { 67322, "Tank Burrowers on ice so they cannot submerge and recover.", "Держите землекопов на льду, чтобы они не ушли под землю и не восстановились." },
            } },
            { "all", "Phase 3 · Leeching Swarm", "Фаза 3 · Рой", {
                { 66118, "At 30%, keep tanks and cold targets safe while avoiding unnecessary healing on the rest of the raid.", "На 30% поддерживайте танков и цели пронизывающего холода, избегая лишнего исцеления остальных." },
            } },
            { "heroic", "Heroic Burrowers", "Землекопы в героике", {
                { 66134, "Interrupt or stun the Burrowers before the cast finishes. They continue to spawn in phase 3.", "Прерывайте или оглушайте землекопов до окончания каста. Они продолжают появляться в третьей фазе." },
            } },
        },
        notes = {
            { "all", "RAID", "Use only assigned frost spheres. If pursued, stay off the raid’s path and use {66193} to stop the spikes.", "Сбивайте только назначенные сферы. Если шипы преследуют вас, уводите их от рейда и останавливайте с помощью {66193}." },
            { "all", "TANK", "Use defensives on {66012}. Hold Burrowers on ice and keep their stacks under control.", "Используйте защиту на {66012}. Держите землекопов на льду и контролируйте их стаки." },
            { "all", "HEALER", "Keep tanks and {66013} targets alive. During {66118}, keep other players at a safe low health to limit boss healing.", "Поддерживайте танков и цели {66013}. Во время {66118} держите остальных на безопасно низком здоровье, чтобы ограничить исцеление босса." },
            { "all", "MELEE", "Cleave the assigned Burrowers without dragging them off ice. Kill scarabs during submerge.", "Атакуйте назначенных землекопов, не уводя их со льда. Убивайте скарабеев, пока босс под землёй." },
            { "all", "RANGED", "Shoot down assigned frost spheres and kite scarabs if they fixate on you.", "Сбивайте назначенные ледяные сферы и кайтите скарабеев, если они выбрали вас." },
            { "heroic", "LEADER", "Assign a spike route and ration ice. Call {66134} interrupts and assign healers to {66013} in phase 3.", "Назначьте маршрут шипов и экономьте лёд. Объявляйте прерывания {66134} и назначьте лекарей на цели {66013} в третьей фазе." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/sartharion-10/
    -- https://www.warcrafttavern.com/wotlk/guides/sartharion-25/
    [28860] = {
        groups = {
            { "all", "Sartharion", "Сартарион", {
                { 56909, "Keep the tank alone in front of the boss.", "Перед боссом должен стоять только танк." },
                { 56908, "Face the breath away and coordinate defensives if drakes are active.", "Направляйте дыхание от рейда и согласуйте защиту, пока активны драконы." },
                { 56910, "Stand on the flank to avoid the tail.", "Стойте сбоку, чтобы не попасть под хвост." },
                { 57492, "Look for the gap in the approaching lava wave and move through it.", "Найдите проход в приближающейся лавовой волне и пройдите через него." },
                { 57571, "", "" },
                { 61632, "", "" },
            } },
            { "all", "Drakes left alive", "Драконы, оставленные в живых", {
                { 61254, "Each surviving drake makes the encounter harder. Decide how many to leave alive before pulling.", "Каждый оставленный дракон усложняет бой. Определите их число до начала боя." },
                { 60639, "Sartharion grows more dangerous when a drake dies during the fight.", "Сартарион становится опаснее, когда дракон погибает во время боя." },
                { 57570, "", "" },
                { 57579, "Leave the purple fissure before it erupts.", "Выйдите из фиолетового разлома до взрыва." },
            } },
            { "all", "Tenebron joins", "Тенеброн вступает в бой", {
                { 61248, "", "" },
                { 58793, "If fighting alongside Sartharion, pick up the whelps on the main platform and kill them promptly.", "В бою с Сартарионом подберите дракончиков на основной площадке и быстро убейте." },
                { 60708, "", "" },
            } },
            { "all", "Shadron joins", "Шадрон вступает в бой", {
                { 58105, "", "" },
                { 58766, "The acolyte protects Sartharion and increases his Fire damage while the gift is active.", "Пока действует дар, послушник защищает Сартариона и усиливает его огненный урон." },
            } },
            { "all", "Vesperon joins", "Весперон вступает в бой", {
                { 61251, "", "" },
                { 58835, "The acolyte increases incoming damage and punishes attacks. Assign players to kill it inside the portal.", "Послушник усиливает входящий урон и наказывает за атаки. Назначьте группу, которая убьёт его в портале." },
            } },
        },
        notes = {
            { "all", "RAID", "Agree on 0–3 drakes before the pull. Use the gap in {57492}, stand at Sartharion’s side and leave {57579}.", "Договоритесь до боя, сколько драконов оставить в живых. Проходите через разрыв в {57492}, стойте сбоку от Сартариона и выходите из {57579}." },
            { "all", "TANK", "Face each breath away from the raid. Keep lava adds away from the waves, and pick up Tenebron’s whelps before they reach the group.", "Направляйте дыхание каждого дракона от рейда. Держите лавовых элементалей вдали от волн и подхватывайте дракончиков Тенеброна до того, как они доберутся до группы." },
            { "all", "HEALER", "Use tank cooldowns for {56908} when the drake debuffs overlap. Keep a healer with the portal team if assigned.", "Используйте защиту танка на {56908}, когда эффекты драконов накладываются. Отправьте лекаря с группой портала, если она назначена." },
            { "all", "MELEE", "Leave {57579}, finish the drake or adds on call, and kill Vesperon’s acolyte if assigned to the portal.", "Выходите из {57579}, добивайте дракона или прислужников по команде. Если назначены в портал, убейте послушника Весперона." },
            { "all", "RANGED", "Kill lava adds and whelps as called. Keep a clear path to the next wave gap.", "Убивайте лавовых элементалей и дракончиков по команде. Оставляйте себе путь к следующему проходу между волнами." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/sartharion-10/
    -- https://www.warcrafttavern.com/wotlk/guides/sartharion-25/
    [30452] = {
        groups = {
            { "all", "Tenebron", "Тенеброн", {
                { 57570, "", "" },
                { 57579, "Avoid the fissure while moving between the dragon’s flank and the portal.", "Уклоняйтесь от разлома, перемещаясь между боком дракона и порталом." },
                { 58793, "Use the portal to destroy eggs before they hatch, or collect and kill the whelps if they hatch.", "Используйте портал, чтобы уничтожить яйца до вылупления. Если дракончики появились, соберите и убейте их." },
                { 60708, "", "" },
            } },
        },
        notes = {
            { "all", "RAID", "Face the dragon away, avoid {57579}, and assign who handles the eggs or whelps.", "Разверните дракона от рейда, избегайте {57579} и назначьте игроков на яйца или дракончиков." },
            { "all", "TANK", "Hold Tenebron away from the group and gather the whelps.", "Держите Тенеброна лицом от группы и собирайте дракончиков." },
            { "all", "HEALER", "Watch the main tank during {57570} and cover the whelp tank when the eggs hatch.", "Следите за основным танком на {57570} и поддерживайте танка дракончиков после вылупления." },
            { "all", "MELEE", "Attack from the side and finish nearby whelps when called.", "Атакуйте сбоку и добивайте ближайших дракончиков по команде." },
            { "all", "RANGED", "Switch to whelps quickly, or handle eggs if assigned to the portal.", "Быстро переключайтесь на дракончиков или уничтожайте яйца, если назначены в портал." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/sartharion-10/
    -- https://www.warcrafttavern.com/wotlk/guides/sartharion-25/
    [30451] = {
        groups = {
            { "all", "Shadron", "Шадрон", {
                { 57570, "", "" },
                { 57579, "", "" },
                { 57835, "Enter the portal and kill the acolyte to end the gift protecting the drake.", "Войдите в портал и убейте послушника, чтобы снять защищающий дракона дар." },
            } },
        },
        notes = {
            { "all", "RAID", "Move out of {57579} and have a portal team ready for {57835}.", "Выходите из {57579} и подготовьте группу портала на {57835}." },
            { "all", "TANK", "Turn Shadron away from both the raid and portal route.", "Разверните Шадрона от рейда и от пути к порталу." },
            { "all", "HEALER", "Cover {57570} and keep a healer with the portal team if needed.", "Готовьтесь к {57570} и при необходимости отправляйте лекаря с группой портала." },
            { "all", "MELEE", "Leave the frontal cone and kill the acolyte if assigned to the portal.", "Не заходите в передний конус и убейте послушника, если назначены в портал." },
            { "all", "RANGED", "Spread around the flank and switch to the acolyte when assigned.", "Рассредоточьтесь сбоку и переключайтесь на послушника по назначению." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/sartharion-10/
    -- https://www.warcrafttavern.com/wotlk/guides/sartharion-25/
    [30449] = {
        groups = {
            { "all", "Vesperon", "Весперон", {
                { 57570, "", "" },
                { 57579, "", "" },
                { 57935, "Kill the acolyte inside the portal to remove the torment.", "Убейте послушника в портале, чтобы снять мучение." },
            } },
        },
        notes = {
            { "all", "RAID", "Avoid {57579} and send an assigned group to remove {57935}.", "Избегайте {57579} и отправьте назначенную группу в портал для снятия {57935}." },
            { "all", "TANK", "Face {57570} away from the raid and stay within reach of the surface healer.", "Направляйте {57570} от группы и оставайтесь в радиусе лекаря на поверхности." },
            { "all", "HEALER", "Cover the increased damage until the portal team kills the acolyte.", "Отлечивайте повышенный урон, пока группа портала не убьёт послушника." },
            { "all", "MELEE", "Avoid the frontal cone and enter the portal if assigned to the acolyte.", "Избегайте переднего конуса и входите в портал, если назначены на послушника." },
            { "all", "RANGED", "Spread to avoid fissures and help kill the acolyte when assigned.", "Рассредоточьтесь из-за разломов и помогите убить послушника, если назначены." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/malygos-10/
    -- https://www.warcrafttavern.com/wotlk/guides/malygos-25/
    [28859] = {
        groups = {
            { "all", "Phase 1 · On the platform", "Фаза 1 · На платформе", {
                { 56272, "Face this breath away from the raid and keep away from anyone hit by it.", "Направляйте дыхание от рейда и держитесь подальше от поражённых игроков." },
                { 61693, "", "" },
                { 56105, "Use instant abilities for recovery while the raid is airborne.", "Используйте мгновенные способности для исцеления, пока рейд в воздухе." },
                { 56152, "A spark reaching Malygos empowers him. Stop it before it reaches the boss.", "Искра, добравшаяся до Малигоса, усиливает его. Остановите её до контакта." },
                { 55852, "Kill sparks near one another to overlap the raid’s damage buffs.", "Убивайте искры рядом, чтобы зоны усиления урона накладывались." },
            } },
            { "all", "Phase 2 · Lords and Scions", "Фаза 2 · Владыки и отпрыски", {
                { 57058, "", "" },
                { 57060, "Dispel or steal the Nexus Lord’s haste.", "Снимите или похитьте ускорение владыки Нексуса." },
                { 56397, "", "" },
                { 56438, "Stand in a fresh protective bubble and move when the old one shrinks.", "Стойте в свежем защитном куполе и переходите в новый, когда прежний сжимается." },
                { 56505, "When Malygos flies across the platform, use a bubble to reduce the incoming damage.", "Когда Малигос пролетает над платформой, используйте купол для защиты." },
                { name = "Hover disks", nameRU = "Летающие диски", desc = "Take available disks after Nexus Lords die to reach the airborne Scions.", descRU = "Забирайте диски после гибели владык Нексуса, чтобы добраться до летающих отпрысков." },
            } },
            { "all", "Phase 3 · Dragon flight", "Фаза 3 · Полёт на драконах", {
                { 57430, "Move together out of the static field and stay in healing range.", "Выходите из статического поля всей группой и оставайтесь в радиусе исцеления." },
                { 57432, "", "" },
                { 57407, "Save energy to shield if targeted by Surge of Power.", "Сохраняйте энергию для щита на случай, если станете целью «Прилива мощи»." },
            } },
            { "all", "Red drake abilities", "Способности красного дракона", {
                { 56091, "", "" },
                { 56092, "Maintain and stack the damage-over-time effect. Do not let it fall off between finishers.", "Поддерживайте и накапливайте периодический урон. Не давайте эффекту спадать между завершающими атаками." },
                { 57090, "", "" },
                { 57143, "Stack with the group so the healer’s burst can reach it.", "Держитесь с группой, чтобы массовое исцеление лекаря доставало до неё." },
                { 57108, "Keep enough energy and combo points to shield the targeted drake.", "Оставляйте энергию и приёмы серии для щита на драконе-цели." },
                { 57092, "", "" },
            } },
        },
        notes = {
            { "all", "RAID", "Kill sparks before {56152}, move between {56438} bubbles, and fly together out of {57430}.", "Убивайте искры до {56152}, переходите между куполами {56438}, а в полёте вместе выходите из {57430}." },
            { "all", "TANK", "Face {56272} away from the raid. In phase 2, pick up Lords and have {57060} removed.", "Направляйте {56272} от рейда. Во второй фазе подхватывайте владык и снимайте с них {57060}." },
            { "all", "HEALER", "Use instants during {56105}. On drakes, stack {57090} and spend points on {57143} while staying in range.", "Используйте мгновенные заклинания во время {56105}. На драконах накапливайте {57090} и тратьте очки на {57143}, оставаясь в радиусе группы." },
            { "all", "MELEE", "Fight behind Malygos, use {55852}, and take freed disks to reach Scions in phase 2.", "Атакуйте сзади, используйте {55852}, а во второй фазе забирайте освободившиеся диски, чтобы добраться до отпрысков." },
            { "all", "RANGED", "Control sparks and place their zones together. On drakes, maintain {56092} and save {57108} for {57407}.", "Контролируйте искры и складывайте их зоны вместе. На драконах поддерживайте {56092} и сохраняйте {57108} на {57407}." },
            { "25", "RAID", "In phase 3, several drakes can be threatened by Surge of Power at once. Watch your own warning and stay close to the flying group.", "В третьей фазе «Прилив мощи» может выбрать нескольких драконов сразу. Следите за своим предупреждением и держитесь рядом с летящей группой." },
        },
    },
}
 
local function Applies(scope, mode)
    return scope == "all" or scope == mode or scope == mode:sub(1, 2)
        or (scope == "heroic" and mode:sub(3) == "H")
        or (scope == "normal" and mode:sub(3) == "N")
end

local function SpellID(key, index)
    local variants = spells[key][3]
    return variants and variants[index] or key
end

local function SpellName(key, index)
    local id = SpellID(key, index)
    local spell = spells[key]
    local fallback = L.code == "ruRU" and spell[2] or spell[1]
    return GetSpellInfo(id) or fallback or (L.Text("Spell") .. " " .. id)
end

local function BuildAbilities(groups, mode, index)
    local abilities = {}
    for _, group in ipairs(groups) do
        if Applies(group[1], mode) then
            local entries = {}
            for _, row in ipairs(group[4]) do
                if row[1] then
                    local key = row[1]
                    local name = SpellName(key, index)
                    entries[#entries + 1] = { name, row[2], SpellID(key, index), nameRU = name, descRU = row[3] }
                else
                    entries[#entries + 1] = { row.name, row.desc, nameRU = row.nameRU, descRU = row.descRU }
                end
            end
            abilities[#abilities + 1] = { n = group[2], nameRU = group[3], a = entries }
        end
    end
    return abilities
end

local function BuildTips(notes, mode, index)
    local tips, byRole = {}, {}
    local russian = L.code == "ruRU"
    for _, row in ipairs(notes) do
        if Applies(row[1], mode) then
            local role = row[2]
            local section = byRole[role]
            if not section then
                section = { role = role, items = {} }
                byRole[role] = section
                tips[#tips + 1] = section
            end
            local note = row[russian and 4 or 3]:gsub("{(%d+)}", function(value)
                local key = tonumber(value)
                local id = SpellID(key, index)
                local name = SpellName(key, index)
                return "{" .. id .. "|" .. name .. "}"
            end)
            section.items[#section.items + 1] = note
        end
    end
    return tips
end

local modeIndex = { ["10N"] = 1, ["25N"] = 2, ["10H"] = 3, ["25H"] = 4 }
local encounterKeys = {
    ["Northrend Beasts"] = "beasts", ["Faction Champions"] = "champions",
    ["Twin Val’kyr"] = "twins",
}
for _, raid in ipairs(AG.raids) do
    if raid.key == "TOC" or raid.key == "OS" or raid.key == "EOE" or raid.key == "ONY" then
        for _, boss in ipairs(raid.bosses) do
            local key = encounterKeys[boss.name] or boss.npc
            local data = encounters[key]
            if data then
                boss.lore = data.lore or boss.lore
                boss.loreRU = data.loreRU or boss.loreRU
                boss.abilities, boss.tipsByDifficulty = {}, {}
                for _, mode in ipairs(raid.diffs) do
                    local index = modeIndex[mode]
                    boss.abilities[mode] = BuildAbilities(data.groups, mode, index)
                    boss.tipsByDifficulty[mode] = BuildTips(data.notes, mode, index)
                end
                boss.sharedAbilities = nil
                boss.partialModes = nil
                boss.summary = nil
                boss.useClientTooltips = true
            end
        end
    end
end

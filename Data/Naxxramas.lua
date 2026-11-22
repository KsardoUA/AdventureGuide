-- Encounter notes adapted from the individual Warcraft Tavern Naxxramas guides.
-- 10/25 mode pairs cross-checked against 3.3.5a spell data.
local AG = AdventureGuide
local L = AG.Locale
local spells = {
    [605] = { "Mind Control", "Контроль над разумом" },
    [15496] = { "Cleave", "Рассекающий удар" },
    [19983] = { "Cleave", "Рассекающий удар" },
    [25646] = { "Mortal Wound", "Смертельная рана" },
    [26662] = { "Berserk", "Берсерк" },
    [27680] = { "Berserk", "Берсерк" },
    [27808] = { "Frost Blast", "Ледяной взрыв" },
    [27810] = { "Shadow Fissure", "Расщелина тьмы" },
    [27819] = { "Detonate Mana", "Взрыв маны" },
    [27825] = { "Shadow Mark", "Знак Тьмы" },
    [27831] = { "Shadow Bolt Volley", "Залп стрел Тьмы", { 27831, 55638 } },
    [27989] = { "Arcane Explosion", "Чародейский взрыв", { 27989, 56407 } },
    [27993] = { "Stomp", "Топот" },
    [27994] = { "Drain Life", "Похищение жизни", { 27994, 55646 } },
    [28062] = { "Positive Charge", "Положительный заряд" },
    [28085] = { "Negative Charge", "Отрицательный заряд" },
    [28089] = { "Polarity Shift", "Сдвиг полярности" },
    [28131] = { "Frenzy", "Бешенство" },
    [28135] = { "Static Field", "Электростатическое поле", { 28135, 54528 } },
    [28157] = { "Slime Spray", "Брызги слизи", { 28157, 54364 } },
    [28167] = { "Chain Lightning", "Цепная молния", { 28167, 54531 } },
    [28169] = { "Mutating Injection", "Мутагенный укол" },
    [28206] = { "Mutagen Explosion", "Мутагенный взрыв" },
    [28240] = { "Poison Cloud", "Ядовитое облако" },
    [28299] = { "Ball Lightning", "Шаровая молния" },
    [28337] = { "Magnetic Pull", "Примагничивание" },
    [28371] = { "Enrage", "Исступление", { 28371, 54427 } },
    [28375] = { "Decimate", "Истребление" },
    [28410] = { "Chains of Kel'Thuzad", "Цепи Кел'Тузада" },
    [28457] = { "Dark Blast", "Темный взрыв" },
    [28459] = { "Wail of Souls", "Плач душ" },
    [28467] = { "Mortal Wound", "Смертельная рана" },
    [28470] = { "Blood Tap", "Кровоотвод" },
    [28478] = { "Frostbolt", "Ледяная стрела", { 28478, 55802 } },
    [28479] = { "Frostbolt", "Ледяная стрела", { 28479, 55807 } },
    [28526] = { "Icebolt", "Морозная стрела" },
    [28531] = { "Frost Aura", "Ледяная аура", { 28531, 55799 } },
    [28542] = { "Life Drain", "Похищение жизни", { 28542, 55665 } },
    [28547] = { "Chill", "Стужа", { 28547, 55699 } },
    [28622] = { "Web Wrap", "Кокон" },
    [28679] = { "Harvest Soul", "Жатва душ" },
    [28732] = { "Widow's Embrace", "Объятие Вдовы", { 28732, 54097 } },
    [28741] = { "Poison Shock", "Ядовитый шок", { 28741, 54122 } },
    [28783] = { "Impale", "Прокалывание", { 28783, 56090 } },
    [28785] = { "Locust Swarm", "Рой саранчи", { 28785, 54021 } },
    [28794] = { "Rain of Fire", "Огненный ливень", { 28794, 54099 } },
    [28796] = { "Poison Bolt Volley", "Ядовитый град", { 28796, 54098 } },
    [28798] = { "Frenzy", "Бешенство", { 28798, 54100 } },
    [28832] = { "Mark of Korth'azz", "Знак Корт'азза" },
    [28833] = { "Mark of Blaumeux", "Знак Бломе" },
    [28834] = { "Mark of Rivendare", "Знак Ривендера" },
    [28835] = { "Mark of Zeliek", "Знак Зелиека" },
    [28863] = { "Void Zone", "Портал Бездны", { 28863, 57463 } },
    [28864] = { "Summon Corpse Scarabs (10)", "Вызов трупных скарабеев (10)" },
    [28882] = { "Unholy Shadow", "Нечестивая тень", { 28882, 57369 } },
    [28883] = { "Holy Wrath", "Гнев небес", { 28883, 57466 } },
    [28884] = { "Meteor", "Метеор", { 28884, 57467 } },
    [29060] = { "Taunt", "Провокация" },
    [29061] = { "Bone Barrier", "Преграда из костей" },
    [29105] = { "Summon Corpse Scarabs (5)", "Вызов трупных скарабеев (5)" },
    [29204] = { "Inevitable Doom", "Неотвратимый рок", { 29204, 55052 } },
    [29208] = { "Blink", "Скачок" },
    [29212] = { "Cripple", "Увечье", { 29212, 54814 } },
    [29213] = { "Curse of the Plaguebringer", "Проклятие Чумного", { 29213, 54835 } },
    [29214] = { "Wrath of the Plaguebringer", "Гнев Чумного", { 29214, 54836 } },
    [29232] = { "Fungal Creep", "Взрыв грибницы" },
    [29234] = { "Summon Spore", "Вызов споры" },
    [29306] = { "Infected Wound", "Зараженная рана" },
    [29310] = { "Spell Disruption", "Разрушение магии" },
    [29317] = { "Shadow Bolt", "Стрела Тьмы", { 29317, 56405 } },
    [29318] = { "Frost Breath", "Ледяное дыхание" },
    [29371] = { "Eruption", "Извержение" },
    [29484] = { "Web Spray", "Летящая паутина", { 29484, 54125 } },
    [29865] = { "Deathbloom", "Бутон смерти", { 29865, 55053 } },
    [29998] = { "Decrepit Fever", "Разлагающая лихорадка", { 29998, 55011 } },
    [30122] = { "Plague Cloud", "Чумное облако" },
    [32309] = { "Slime Bolt", "Комок слизи" },
    [32736] = { "Mortal Strike", "Смертельный удар" },
    [34970] = { "Frenzy", "Бешенство" },
    [40504] = { "Cleave", "Рассекающий удар" },
    [41926] = { "Hateful Strike", "Удар ненависти", { 41926, 59192 } },
    [54093] = { "Silence", "Безмолвие" },
    [54095] = { "Fireball", "Огненный шар", { 54095, 54096 } },
    [54121] = { "Necrotic Poison", "Некротический яд", { 54121, 28776 } },
    [54123] = { "Frenzy", "Бешенство", { 54123, 54124 } },
    [54529] = { "Power Surge", "Волна силы", { 54529, 28134 } },
    [54889] = { "Shadow Shock", "Удар Тени" },
    [55470] = { "Unbalancing Strike", "Дисбалансирующий удар" },
    [55543] = { "Disrupting Shout", "Разрушительный крик", { 55543, 29107 } },
    [55550] = { "Jagged Knife", "Зазубренный нож" },
    [55593] = { "Necrotic Aura", "Мертвенная аура" },
    [55604] = { "Death Plague", "Смертельная чума", { 55604, 55645 } },
    [55609] = { "Unholy Aura", "Нечистая аура" },
    [55697] = { "Tail Sweep", "Взмах хвостом", { 55697, 55696 } },
    [56098] = { "Acid Spit", "Кислотный плевок" },
    [56107] = { "Berserker Charge", "Атака берсерка" },
    [56408] = { "Whirlwind", "Вихрь" },
    [57374] = { "Shadow Bolt", "Стрела Тьмы", { 57374, 57464 } },
    [57376] = { "Holy Bolt", "Священная молния", { 57376, 57465 } },
    [57377] = { "Condemnation", "Осуждение" },
    [57381] = { "Unyielding Pain", "Неутолимая боль" },
    [61696] = { "Blood Strike", "Кровавый удар" },
}

local encounters = {
    -- https://www.warcrafttavern.com/wotlk/guides/anubrekhan-10/
    -- https://www.warcrafttavern.com/wotlk/guides/anubrekhan-25/
    [15956] = {
        groups = {
            { "all", "Anub’Rekhan", "Ануб’Рекан", {
                { 28783, "The line from the boss to the target damages and knocks players into the air. Spread out.", "Удар по линии от босса к цели подбрасывает игроков. Не стойте на одной линии." },
                { 28785, "The swarm silences players within range. The tank leads the boss around the edge while others keep their distance.", "Рой не даёт применять способности в своём радиусе. Танк ведёт босса по краю, остальные держатся на расстоянии." },
                { 29105, "Scarabs emerge from a fallen player. Pick them up and kill them with area damage.", "Из тела погибшего игрока появляются скарабеи. Подберите их и убейте массовыми атаками." },
                { 28864, "A dead guard leaves a second source of scarabs. Keep the corpse away from vulnerable players.", "После смерти стражника появляются скарабеи. Держите место его гибели вдали от уязвимых игроков." },
                { 26662, "Finish the fight before the enrage overwhelms the tanks.", "Закончите бой до того, как берсерк перегрузит танков." },
            } },
            { "all", "Crypt Guards", "Некрорахниды-стражники", {
                { 40504, "Turn the guard away from players before attacking it.", "Разверните стражника от игроков перед атакой." },
                { 56098, "The guards inflict stacking damage on their tank.", "Стражники накладывают на танка накапливающийся урон." },
                { 34970, "Finish the guard quickly when it frenzies.", "Добивайте стражника быстро, когда он впадает в бешенство." },
            } },
        },
        notes = {
            { "all", "RAID", "Spread for {28783} and stay away from the kiting route during {28785}.", "Рассредоточьтесь из-за {28783} и не выходите на маршрут танка во время {28785}." },
            { "all", "TANK", "Kite {28785} along the outside. The off-tank faces the guards away and gathers {29105}.", "Кайтите босса по краю во время {28785}. Второй танк разворачивает стражников от рейда и собирает скарабеев после {29105}." },
            { "all", "HEALER", "Follow the kiting tank at healing range without entering {28785}. Recover targets after {28783}.", "Держите танка на расстоянии исцеления, не входя в {28785}. Поднимайте здоровье целей после {28783}." },
            { "all", "MELEE", "Leave melee range when {28785} starts and switch to guards safely.", "Уходите из ближнего боя при начале {28785} и переключайтесь на стражников с безопасной стороны." },
            { "all", "RANGED", "Focus scarabs and guards during {28785}. Keep gaps between players.", "Во время {28785} убивайте скарабеев и стражников. Соблюдайте дистанцию между игроками." },
            { "25", "TANK", "Pick up the two Crypt Guards present on the pull before positioning the boss.", "В начале боя заберите двух стражников, уже стоящих рядом с боссом." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/grand-widow-faerlina-10/
    -- https://www.warcrafttavern.com/wotlk/guides/grand-widow-faerlina-25/
    [15953] = {
        groups = {
            { "all", "Grand Widow Faerlina", "Великая вдова Фарлина", {
                { 28794, "Move out of the fire immediately.", "Сразу выходите из огня." },
                { 28796, "Remove the poison promptly and heal its targets.", "Быстро снимайте яд и лечите его цели." },
                { 28798, "Have a Worshipper ready to remove Frenzy.", "Заранее подготовьте служителя для снятия бешенства." },
            } },
            { "all", "Naxxramas Worshippers", "Служители Наксрамаса", {
                { 54095, "Control the Worshippers and keep them alive until their assigned sacrifice.", "Контролируйте служителей и держите их живыми до назначенной жертвы." },
                { 28732, "On 10-player, kill a Worshipper close to Faerlina. On 25-player, a priest controls a Worshipper and casts this ability near her.", "На 10 игроках убейте служителя рядом с Фарлиной. На 25 игроках жрец подчиняет служителя и применяет эту способность рядом с ней." },
            } },
            { "25", "Naxxramas Followers", "Последователи Наксрамаса", {
                { 54093, "Keep Followers away from casters so their silence does not disrupt the raid.", "Держите последователей подальше от заклинателей, чтобы немота не мешала рейду." },
                { 56107, "Pick Followers up again after a charge.", "Забирайте последователей после рывка." },
            } },
        },
        notes = {
            { "all", "RAID", "Leave {28794} and keep the planned Worshipper alive until {28798}.", "Выходите из {28794} и оставляйте назначенного служителя живым до {28798}." },
            { "all", "TANK", "Hold Faerlina near the point where {28732} will be used. Keep spare Worshippers out of cleave.", "Держите Фарлину рядом с местом применения {28732}. Берегите запасных служителей от рассекающих атак." },
            { "all", "HEALER", "Cleanse {28796} and cover the increased tank damage during {28798}.", "Снимайте {28796} и готовьтесь к повышенному урону по танку во время {28798}." },
            { "all", "MELEE", "Stay on the boss unless the raid leader calls for a Worshipper. Move immediately for {28794}.", "Бейте босса, пока руководитель не скомандует перейти на служителя. Сразу выходите из {28794}." },
            { "all", "RANGED", "Keep incidental area damage away from the Worshippers and help remove {28796} if able.", "Не задевайте служителей массовым уроном. Если умеете, помогайте снимать {28796}." },
            { "10", "RAID", "Kill the assigned Worshipper beside Faerlina to apply {28732} when needed.", "Убейте назначенного служителя рядом с Фарлиной, чтобы вовремя сработало {28732}." },
            { "25", "RAID", "Have a priest control a Worshipper and use {28732}. Kill Followers separately.", "Жрец подчиняет служителя и применяет {28732}. Последователей убивайте отдельно." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/maexxna-10/
    -- https://www.warcrafttavern.com/wotlk/guides/maexxna-25/
    [15952] = {
        groups = {
            { "all", "Maexxna", "Мексна", {
                { 28622, "Kill the cocoons on the wall to release trapped players.", "Уничтожайте коконы на стене, чтобы освободить игроков." },
                { 29484, "The spray incapacitates the raid. Prepare healing and cooldowns before the cast.", "Брызги обездвиживают рейд. Заранее подготовьте исцеление и защитные способности." },
                { 28741, "Face the poison cone away from the raid.", "Разверните конус яда от рейда." },
                { 54121, "Remove this poison from the tank immediately to restore healing received.", "Сразу снимайте яд с танка, чтобы восстановить получаемое им исцеление." },
                { 54123, "The boss becomes more dangerous near the end. Keep a cooldown ready for a spray in this part of the fight.", "К концу боя босс усиливается. Оставьте защитную способность на брызги в этой части боя." },
                { name = "Spiderlings", nameRU = "Паучки", desc = "Kill the spiderlings before the next spray.", descRU = "Убейте паучков до следующего распыления паутины." },
            } },
        },
        notes = {
            { "all", "RAID", "Stay behind or beside the boss. Fight from a position where the wall cocoons are reachable.", "Стойте сзади или сбоку от босса так, чтобы можно было быстро добраться до коконов на стене." },
            { "all", "TANK", "Face {28741} away and use a defensive before {29484}, especially under {54123}.", "Направляйте {28741} от рейда и используйте защиту до {29484}, особенно во время {54123}." },
            { "all", "HEALER", "Cleanse {54121}, then apply absorbs and heal-over-time effects ahead of {29484}.", "Снимайте {54121} и заранее накладывайте поглощение и периодическое исцеление перед {29484}." },
            { "all", "MELEE", "Prioritize spiderlings before {29484} and stay out of the frontal cone.", "Убивайте паучков до {29484} и не заходите перед боссом." },
            { "all", "RANGED", "Switch immediately to {28622} cocoons, then clear the spiderlings.", "Сразу переключайтесь на коконы от {28622}, затем добивайте паучков." },
            { "10", "RANGED", "Expect one player to be wrapped per cast.", "За одно применение в кокон попадает один игрок." },
            { "25", "RANGED", "Split fire across the two cocoons so neither player is left trapped.", "Распределите урон по двум коконам, чтобы быстро освободить обоих игроков." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/noth-the-plaguebringer-10/
    -- https://www.warcrafttavern.com/wotlk/guides/noth-the-plaguebringer-25/
    [15954] = {
        groups = {
            { "all", "Ground phase", "Фаза на площадке", {
                { 29213, "Remove the curse before it expires.", "Снимите проклятие до окончания его действия." },
                { 29214, "An expired curse spreads dangerous damage to nearby players.", "Неснятое проклятие наносит опасный урон игрокам рядом с целью." },
            } },
            { "25", "Ground phase · 25-player", "Фаза на площадке · 25 игроков", {
                { 29208, "Wait for the tank to regain threat after the teleport.", "После телепорта дождитесь, пока танк восстановит угрозу." },
                { 29212, "Dispel the slowing effect as the boss blinks away.", "Рассеивайте замедление после скачка босса." },
            } },
            { "all", "Balcony and skeletons", "Балкон и скелеты", {
                { 54889, "Stay clear of the adds’ area damage and clear the waves before Noth returns.", "Держитесь вне массовых атак противников и убивайте волны до возвращения Нота." },
                { 32736, "Heal the add tank through the healing reduction.", "Поддерживайте танка скелетов, когда его исцеление снижено." },
                { 15496, "Face the skeletons away while grouping them for area attacks.", "Разверните скелетов от рейда во время сбора для массовых атак." },
            } },
        },
        notes = {
            { "all", "RAID", "Decurse {29213} before it becomes {29214}. Switch to skeletons when Noth goes to the balcony.", "Снимайте {29213}, пока не сработало {29214}. Когда Нот уйдёт на балкон, переключайтесь на скелетов." },
            { "all", "TANK", "Stack warriors near the boss when safe. Gather the balcony waves without turning their cleave into the raid.", "Собирайте воинов рядом с боссом, когда это безопасно. На балконе собирайте волны так, чтобы рассекающие атаки не задевали рейд." },
            { "all", "HEALER", "Prioritize curse removal if available. Watch the skeleton tank during {32736}.", "Снимайте проклятия, если умеете. Следите за танком скелетов во время {32736}." },
            { "all", "MELEE", "Group damage on the tank’s target and avoid the skeletons’ front.", "Бейте цель танка и обходите скелетов сбоку или сзади." },
            { "all", "RANGED", "Help decurse and stay well away from champion area damage.", "Помогайте снимать проклятия и держитесь вдали от массовых атак чемпионов." },
            { "25", "RAID", "Stop damage after {29208} until threat is restored, then dispel {29212}.", "После {29208} приостановите атаки до восстановления угрозы и снимите {29212}." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/heigan-the-unclean-10/
    -- https://www.warcrafttavern.com/wotlk/guides/heigan-the-unclean-25/
    [15936] = {
        groups = {
            { "all", "Ground phase", "Фаза на площадке", {
                { 29310, "Keep the ranged group on the platform during the slow dance, away from the boss’s casting disruption.", "Во время медленного танца оставляйте дальнюю группу на платформе вне действия помехи заклинаниям." },
                { 29998, "Remove the disease from affected players promptly.", "Быстро снимайте болезнь с поражённых игроков." },
                { 29371, "Follow the safe floor section as eruptions move back and forth.", "Следуйте за безопасным сектором, пока извержения идут туда и обратно." },
            } },
            { "all", "Fast dance", "Быстрый танец", {
                { 30122, "Leave the platform when Heigan teleports onto it. The floor pattern continues faster.", "Покидайте платформу, когда Хейган телепортируется на неё. Сектора пола сменяются быстрее." },
            } },
        },
        notes = {
            { "all", "RAID", "Learn the four floor sections and follow their safe back-and-forth order during {29371}.", "Запомните четыре сектора и двигайтесь по безопасной последовательности во время {29371}." },
            { "all", "TANK", "Lead Heigan through the slow dance and leave space for melee on each safe section.", "Ведите Хейгана по медленному танцу, оставляя бойцам место в каждом безопасном секторе." },
            { "all", "HEALER", "Stay on the platform in the ground phase, cleanse {29998}, and leave before {30122}.", "В наземной фазе стойте на платформе, снимайте {29998} и спускайтесь до {30122}." },
            { "all", "MELEE", "Follow the tank across the safe zones. Give up attacks if needed to avoid {29371}.", "Идите за танком по безопасным зонам. Прерывайте атаки, если нужно уйти от {29371}." },
            { "all", "RANGED", "Cast from the platform in the ground phase. Join the dance when Heigan takes the platform.", "В наземной фазе атакуйте с платформы. Когда Хейган займёт её, присоединяйтесь к танцу." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/loatheb-10/
    -- https://www.warcrafttavern.com/wotlk/guides/loatheb-25/
    [16011] = {
        groups = {
            { "all", "Loatheb", "Лотхиб", {
                { 55593, "Healing is suppressed for most of the cycle. Time your spells to land in the brief opening.", "Большую часть цикла исцеление подавлено. Рассчитывайте время, чтобы заклинания сработали в короткое окно." },
                { 29865, "The periodic Nature damage ends with a burst. Plan recovery during the healing window.", "Периодический урон от природы завершается всплеском. Планируйте восстановление в окно исцеления." },
                { 29204, "Raid-wide Shadow bursts become more frequent as the fight progresses.", "По мере боя всплески тёмного урона по рейду учащаются." },
                { 29234, "Bring each spore to its assigned players before killing it.", "Перед убийством подведите спору к назначенным игрокам." },
                { 29232, "A dying spore increases critical-strike chance and prevents threat generation for nearby players.", "Погибшая спора повышает шанс критического удара и лишает ближайших игроков возможности набирать угрозу." },
            } },
        },
        notes = {
            { "all", "RAID", "Rotate groups for {29232} and plan healing around {55593}.", "Распределяйте {29232} по группам и планируйте исцеление с учётом {55593}." },
            { "all", "TANK", "Stay out of the spore group so {29232} does not interfere with threat generation.", "Не входите в группу спор, чтобы {29232} не помешало набирать угрозу." },
            { "all", "HEALER", "Use absorbs during {55593} and time direct heals for the short opening. Coordinate cooldowns for late {29204}.", "Используйте поглощение во время {55593} и рассчитывайте прямое исцеление на короткое окно. Согласуйте защиту рейда на поздние {29204}." },
            { "all", "MELEE", "Rotate into your assigned spore and save burst damage for {29232}.", "Подходите к своей споре по очереди и используйте усиления урона во время {29232}." },
            { "all", "RANGED", "Kill the spore when its assigned group is in range. Leave later spores for unbuffed teammates.", "Убейте спору, когда назначенная группа подошла. Оставляйте следующие споры союзникам без усиления." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/instructor-razuvious-10/
    -- https://www.warcrafttavern.com/wotlk/guides/instructor-razuvious-25/
    [16061] = {
        groups = {
            { "all", "Instructor Razuvious", "Инструктор Разувий", {
                { 55470, "This blow is intended for an Understudy protected by Bone Barrier.", "Этот удар должен принимать послушник под «Костяным барьером»." },
                { 55550, "The thrown blade injures a player and leaves a bleed.", "Брошенный клинок ранит игрока и оставляет кровотечение." },
                { 55543, "Prepare raid healing for the physical damage from the shout.", "Готовьте массовое исцеление к физическому урону от крика." },
            } },
            { "all", "Death Knight Understudies", "Послушники рыцарей смерти", {
                { 61696, "Use the Understudy’s attack between tank swaps.", "Атакуйте способностью послушника между сменами танков." },
                { 29060, "Taunt with the next Understudy before the active shield expires.", "Перехватите босса следующим послушником до окончания действующего щита." },
                { 29061, "Activate before taunting, then rotate to the other Understudy before the barrier expires.", "Включите барьер перед провокацией и передайте босса другому послушнику до окончания эффекта." },
            } },
            { "25", "Mind control · 25 players", "Подчинение · 25 игроков", {
                { 605, "Priests take control of the Understudies. Refresh control out of turn while the other Understudy tanks.", "Жрецы подчиняют послушников. Обновляйте контроль в паузе, пока другой послушник держит босса." },
            } },
        },
        notes = {
            { "all", "RAID", "Let a controlled Understudy tank {55470}. Avoid hitting the Understudies needed for rotation.", "Дайте управляемому послушнику принять {55470}. Не бейте послушников, участвующих в сменах." },
            { "all", "TANK", "Alternate {29061} and {29060} through the Understudies. Catch loose ones if control ends early.", "Чередуйте {29061} и {29060} у послушников. Подхватывайте их, если контроль сорвался раньше времени." },
            { "all", "HEALER", "Show controlled units in your frames so you can heal the active Understudy. Cover {55550} and {55543}.", "Отображайте управляемых существ в интерфейсе, чтобы лечить активного послушника. Поддерживайте цели {55550} и рейд после {55543}." },
            { "all", "MELEE", "Wait until an Understudy has taunted, then focus Razuvious.", "Дождитесь провокации послушника и атакуйте Разувия." },
            { "all", "RANGED", "Keep line of sight to the boss without getting in the controllers’ way. Do not cleave spare Understudies.", "Держите босса в поле зрения, оставляя место управляющим игрокам. Не задевайте запасных послушников." },
            { "10", "RAID", "Use the two Obedience Crystals to control the Understudies.", "Используйте два кристалла подчинения для управления послушниками." },
            { "25", "RAID", "Assign priests to {605} and coordinate replacements before control expires.", "Назначьте жрецов для {605} и согласуйте смену до окончания контроля." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/gothik-the-harvester-10/
    -- https://www.warcrafttavern.com/wotlk/guides/gothik-the-harvester-25/
    [16060] = {
        groups = {
            { "all", "Phase 1 · Living side", "Фаза 1 · Сторона живых", {
                { 55604, "The living trainees leave a damaging disease on their targets.", "Живые ученики заражают цели болезнью." },
                { 27825, "The rider’s mark makes targets vulnerable to its accompanying death knights’ shadow attack.", "Метка всадника делает цели уязвимыми для тёмной атаки его рыцарей смерти." },
                { 27831, "Watch players marked by the rider when the volley goes off.", "Следите за игроками с меткой всадника, когда срабатывает залп." },
                { 55609, "Keep clear of the mounted adds’ area damage unless tanking them.", "Держитесь вне массового урона конных противников, если вы их не танкуете." },
                { 27989, "Keep melee outside the death knight’s area attack as needed.", "При необходимости выводите бойцов ближнего боя из области атаки рыцаря смерти." },
            } },
            { "all", "Phase 1 · Undead side", "Фаза 1 · Сторона мёртвых", {
                { 56408, "Leave the spectral knight’s whirlwind area.", "Выходите из зоны вихря призрачного рыцаря." },
                { 27994, "Watch the drain from spectral trainees and keep the group together for pickup.", "Следите за вытягиванием жизни призрачных учеников и держитесь вместе для сбора противников." },
                { 27993, "Prepare for heavy damage and control from the spectral horse.", "Готовьтесь к сильному урону и контролю от призрачного коня." },
            } },
            { "all", "Phase 2 · Gothik", "Фаза 2 · Готик", {
                { 29317, "Pick Gothik up each time he teleports to your side.", "Забирайте Готика каждый раз, когда он телепортируется на вашу сторону." },
                { 28679, "Repeated casts reduce the raid’s stats, so finish the fight swiftly.", "Повторные применения снижают характеристики рейда. Добивайте босса быстро." },
            } },
        },
        notes = {
            { "all", "RAID", "Split at the gate. Kills on the living side send spectral adds to the undead side, so coordinate the pace.", "Разделитесь у ворот. Убитые на стороне живых противники появляются в виде призраков на стороне мёртвых, поэтому согласуйте темп." },
            { "all", "TANK", "Collect dangerous riders and death knights as they arrive. Pick up Gothik after each teleport.", "Забирайте опасных всадников и рыцарей смерти по мере появления. Подхватывайте Готика после каждого телепорта." },
            { "all", "HEALER", "Stay with your group and close to the tank so new enemies can be collected quickly.", "Держитесь своей группы и танка, чтобы он мог быстро подхватить новых противников." },
            { "all", "MELEE", "Get away from {56408} and use area damage only once the tank has the wave.", "Уходите от {56408} и начинайте массовые атаки после того, как танк собрал волну." },
            { "all", "RANGED", "Use slows and focus priority adds. Do not send new spectral waves faster than the other side can clear them.", "Замедляйте и убивайте приоритетных противников. Не отправляйте призраков быстрее, чем другая группа успевает их разбирать." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/the-four-horsemen-10/
    -- https://www.warcrafttavern.com/wotlk/guides/the-four-horsemen-25/
    ["horsemen"] = {
        groups = {
            { "all", "Thane Korth’azz", "Тан Кортазз", {
                { 28832, "Swap corners before the mark stacks become dangerous.", "Меняйте угол до того, как стаки метки станут опасными." },
                { 28884, "Stack together to split the meteor damage.", "Собирайтесь вместе, чтобы разделить урон метеора." },
            } },
            { "all", "Baron Rivendare", "Барон Ривендер", {
                { 28834, "Swap corners to let the mark expire.", "Меняйте угол, чтобы метка успела спасть." },
                { 28882, "Heal through the Shadow effect on Rivendare’s tank.", "Отлечивайте урон от тёмного эффекта на танке Ривендера." },
            } },
            { "all", "Lady Blaumeux", "Леди Бломе", {
                { 28833, "Trade places with the other rear-corner player before the stacks grow too high.", "Меняйтесь со вторым игроком в дальнем углу до опасного числа стаков." },
                { 57374, "The closest player receives the bolt. Always have someone assigned in range.", "Стрела бьёт ближайшего игрока. Всегда держите назначенного игрока в радиусе." },
                { 28863, "Step out of each zone without leaving the corner unoccupied.", "Выходите из каждой зоны, не оставляя угол пустым." },
                { 57381, "Leaving Blaumeux without a target in range causes damage to the raid.", "Если у Бломе нет цели в радиусе, урон получает рейд." },
            } },
            { "all", "Sir Zeliek", "Сэр Зелиек", {
                { 28835, "Rotate to the other rear corner to reset the mark.", "Переходите в другой дальний угол, чтобы сбросить метку." },
                { 57376, "The closest player receives the bolt regardless of threat.", "Стрела бьёт ближайшего игрока независимо от угрозы." },
                { 28883, "Spread to avoid chaining the attack between players.", "Рассредоточьтесь, чтобы атака не перескакивала между игроками." },
                { 57377, "Leaving Zeliek unattended can punish the whole raid.", "Если оставить Зелиека без цели, пострадает весь рейд." },
            } },
        },
        notes = {
            { "all", "RAID", "Cover all four corners. Rotate at the agreed mark count, stack for {28884} and spread near Zeliek for {28883}.", "Прикройте все четыре угла. Меняйтесь по оговорённому числу меток, собирайтесь на {28884} и рассредоточьтесь у Зелиека из-за {28883}." },
            { "all", "TANK", "Swap Rivendare and Korth’azz cleanly. The rear casters target by proximity, so assign people to remain in range.", "Меняйте Ривендера и Кортазза провокацией. Дальние всадники бьют ближайших игроков, поэтому назначьте тех, кто останется в радиусе." },
            { "all", "HEALER", "Cover the forward tank swaps and keep the rear players in range. Do not cross into {28863}.", "Поддерживайте смену танков впереди и держите дальних игроков в радиусе исцеления. Не заходите в {28863}." },
            { "all", "MELEE", "Stack at Korth’azz for {28884}. Do not approach the rear casters ahead of their assigned players.", "Собирайтесь у Кортазза на {28884}. Не подходите к дальним всадникам ближе назначенных игроков." },
            { "all", "RANGED", "If assigned to a rear corner, stay in range, avoid {28863}, and rotate together before the next dangerous mark.", "Если вам назначен дальний угол, держитесь в радиусе, избегайте {28863} и меняйтесь вместе до следующей опасной метки." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/patchwerk-10/
    -- https://www.warcrafttavern.com/wotlk/guides/patchwerk-25/
    [16028] = {
        groups = {
            { "all", "Patchwerk", "Лоскутик", {
                { 41926, "Keep the Hateful Strike tanks at high health and ahead of melee damage dealers on threat.", "Держите принимающих удар танков на высоком здоровье и выше бойцов ближнего боя по угрозе." },
                { 28131, "Reserve tank and healing cooldowns for the final stretch.", "Оставьте защитные способности танков и лекарей на конец боя." },
                { 26662, "Kill Patchwerk before the hard enrage.", "Убейте Лоскутика до берсерка." },
                { 32309, "Do not try to avoid melee pressure by pulling the boss out of range.", "Не пытайтесь уйти от атак ближнего боя, вытягивая босса на расстояние." },
            } },
        },
        notes = {
            { "all", "RAID", "Give the tanks time to establish threat and keep the boss stationary.", "Дайте танкам набрать угрозу и держите босса на месте." },
            { "all", "TANK", "Stay in melee and above melee damage dealers on threat. Use defensives during {28131}.", "Оставайтесь в ближнем бою и держите угрозу выше бойцов. Используйте защиту во время {28131}." },
            { "all", "HEALER", "Assign healers to the main and {41926} tanks. Restore health immediately after each strike and rotate cooldowns.", "Распределите лекарей между основным танком и танками {41926}. Сразу восстанавливайте здоровье после ударов и чередуйте защитные способности." },
            { "all", "MELEE", "Stay below the Hateful Strike tanks on threat and give them time to reach melee first.", "Следите, чтобы танки, принимающие удар, были выше вас по угрозе и первыми подошли к боссу." },
            { "all", "RANGED", "Keep steady damage and save burst for the end if that helps finish during {28131}.", "Поддерживайте постоянный урон. Если это ускорит добивание, оставьте усиления на {28131}." },
            { "10", "TANK", "Keep one off-tank established as the Hateful Strike target.", "Закрепите одного второго танка как цель для ударов ненависти." },
            { "25", "TANK", "Keep two eligible Hateful Strike tanks near the top of melee threat and coordinate their healing.", "Держите двух танков ударов ненависти вверху списка угрозы среди целей в ближнем бою и согласуйте их исцеление." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/grobbulus-10/
    -- https://www.warcrafttavern.com/wotlk/guides/grobbulus-25/
    [15931] = {
        groups = {
            { "all", "Grobbulus", "Гроббулус", {
                { 28240, "The boss leaves expanding poison clouds. Move it gradually around the edge of the room.", "Босс оставляет растущие облака яда. Постепенно ведите его по краю комнаты." },
                { 28157, "Keep only the tank in the frontal cone. Each hit can spawn a Fallout Slime.", "Оставляйте в конусе только танка. Попадание может породить слизнюка." },
                { 28169, "Carry the debuff behind the group to a designated drop spot before removal.", "Уносите эффект за группу к назначенному месту до снятия." },
                { 28206, "The debuff’s removal or expiry causes an explosion and a new poison cloud.", "Снятие или окончание эффекта вызывает взрыв и оставляет новое облако яда." },
                { 26662, "Maintain damage while keeping a clear route before the enrage.", "Поддерживайте урон и сохраняйте свободный маршрут до берсерка." },
            } },
        },
        notes = {
            { "all", "RAID", "Follow the boss around the outer route and keep {28169} away from the group’s next position.", "Двигайтесь за боссом по краю и выносите {28169} подальше от следующей позиции рейда." },
            { "all", "TANK", "Keep the frontal {28157} away from the group. The off-tank picks up each Fallout Slime.", "Направляйте {28157} от группы. Второй танк подхватывает каждого слизнюка." },
            { "all", "HEALER", "Wait until a {28169} target reaches its drop spot before dispelling it.", "Не снимайте {28169}, пока цель не доберётся до назначенного места." },
            { "all", "MELEE", "Attack from the side or rear. Step out of {28240} and switch to slimes when called.", "Атакуйте сбоку или сзади. Выходите из {28240} и переключайтесь на слизнюков по команде." },
            { "all", "RANGED", "Kill Fallout Slimes as they appear. Leave enough room for injection targets to get out.", "Убивайте слизнюков по мере появления. Оставляйте проход игрокам с уколом." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/gluth-10/
    -- https://www.warcrafttavern.com/wotlk/guides/gluth-25/
    [15932] = {
        groups = {
            { "all", "Gluth", "Глут", {
                { 25646, "Swap tanks to let the stacking healing penalty expire.", "Меняйтесь танками, чтобы накапливающееся снижение исцеления спало." },
                { 28371, "Remove the enrage quickly with an appropriate ability.", "Быстро снимайте исступление подходящей способностью." },
                { 28375, "Players and zombies fall to low health. Heal tanks first and kill the zombies before they reach the boss.", "Здоровье игроков и зомби резко падает. Сначала лечите танков и убивайте зомби, пока они не добрались до босса." },
                { 26662, "Finish the fight before Gluth’s final enrage.", "Закончите бой до финального берсерка." },
            } },
            { "all", "Zombie Chow", "Зомби-корм", {
                { 29306, "Avoid zombie melee hits while kiting. The wound stacks and makes further hits worse.", "Избегайте ударов зомби при кайте. Раны накапливаются и усиливают последующие удары." },
                { name = "Feeding", nameRU = "Пожирание", desc = "A zombie that reaches Gluth restores his health. Slow and destroy them during Decimate.", descRU = "Зомби, добравшийся до Глута, восстанавливает ему здоровье. Замедляйте и уничтожайте их во время «Истребления»." },
            } },
        },
        notes = {
            { "all", "RAID", "Switch to zombies when {28375} hits and kill them before they heal Gluth.", "Переключайтесь на зомби при {28375} и уничтожайте их, пока они не вылечили Глута." },
            { "all", "TANK", "Swap on stacks of {25646} and keep Gluth near the exit, away from the kite route.", "Меняйтесь по стакам {25646} и держите Глута у выхода, подальше от маршрута кайта." },
            { "all", "HEALER", "Watch the kiter and restore the tanks’ health first after {28375}.", "Следите за кайтящим игроком и в первую очередь восстанавливайте здоровье танков после {28375}." },
            { "all", "MELEE", "Stay on Gluth until the switch, then help finish zombies before they get into feeding range.", "Бейте Глута до команды, затем помогите добить зомби, пока они не дошли до босса." },
            { "all", "RANGED", "Slow or root the zombies for the assigned kiter. Remove {28371} if your class can.", "Замедляйте или обездвиживайте зомби для назначенного кайтера. Снимайте {28371}, если позволяет класс." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/thaddius-10/
    -- https://www.warcrafttavern.com/wotlk/guides/thaddius-25/
    [15928] = {
        groups = {
            { "all", "Phase 1 · Feugen", "Фаза 1 · Фойген", {
                { 28135, "Periodic damage and spell pushback make instant casts useful here.", "Из-за периодического урона и сбивания времени произнесения здесь удобны мгновенные заклинания." },
                { 28337, "The two tanks are exchanged between platforms. Pick up the incoming target immediately.", "Танки меняются платформами. Сразу подхватите нового противника." },
            } },
            { "all", "Phase 1 · Stalagg", "Фаза 1 · Сталагг", {
                { 54529, "Use extra tank healing during this burst of melee damage.", "Усиливайте исцеление танка во время всплеска урона ближнего боя." },
            } },
            { "all", "Phase 2 · Thaddius", "Фаза 2 · Таддиус", {
                { 28089, "Read your new charge after each shift and move to the assigned side if it changed.", "После каждой смены проверьте заряд и перейдите на назначенную сторону, если он изменился." },
                { 28062, "Stack with other positive players and stay away from negative players.", "Собирайтесь с игроками положительного заряда и держитесь вдали от отрицательных." },
                { 28085, "Stack with other negative players and stay away from positive players.", "Собирайтесь с игроками отрицательного заряда и держитесь вдали от положительных." },
                { 28167, "Top up players after the lightning jumps.", "Поднимайте здоровье игроков после скачков молнии." },
                { 28299, "Keep the active tank in melee range to prevent this cast.", "Держите активного танка в ближнем бою, чтобы избежать этого заклинания." },
                { 27680, "The damage bonus from matching charges helps beat the enrage timer.", "Бонус урона от совпадающих зарядов помогает уложиться до берсерка." },
            } },
        },
        notes = {
            { "all", "RAID", "Kill Feugen and Stalagg nearly together, jump to Thaddius and move according to {28089}.", "Убейте Фойгена и Сталагга почти одновременно, прыгайте к Таддиусу и перемещайтесь по {28089}." },
            { "all", "TANK", "Pick up the incoming add after {28337}. Tank Thaddius at maximum melee reach and avoid crossing the raid stacks.", "Подхватывайте нового противника после {28337}. Танкуйте Таддиуса на предельной дистанции ближнего боя и не пересекайте группы зарядов." },
            { "all", "HEALER", "Switch healing targets after {28337}, use instant spells on Feugen’s side, and cover {54529} on Stalagg’s side.", "Переключайтесь после {28337}, используйте мгновенные заклинания на стороне Фойгена и усиливайте исцеление на {54529} у Сталагга." },
            { "all", "MELEE", "Match the add kill speeds. Save burst for when you have the matching charge bonus.", "Сравняйте темп убийства противников. Оставляйте усиления на момент, когда получите бонус совпадающего заряда." },
            { "all", "RANGED", "Stack close enough to same-charge players for the damage bonus. Move only along the agreed route.", "Стойте достаточно близко к игрокам того же заряда для бонуса урона. Переходите только по согласованному маршруту." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/sapphiron-10/
    -- https://www.warcrafttavern.com/wotlk/guides/sapphiron-25/
    [15989] = {
        groups = {
            { "all", "Ground phase", "Наземная фаза", {
                { 19983, "Only the tank stands in front of the dragon.", "Перед драконом стоит только танк." },
                { 55697, "Use the flank and stay out of reach of the tail.", "Стойте сбоку и не подходите под хвост." },
                { 28531, "Sustained Frost damage affects the raid. Plan healing throughout the fight.", "Рейд постоянно получает урон от льда. Планируйте исцеление на весь бой." },
                { 28547, "Leave the moving Blizzard area before it traps or slows you.", "Выходите из движущейся метели до того, как она замедлит вас." },
                { 28542, "Remove the curse quickly so it does not heal Sapphiron.", "Быстро снимайте проклятие, чтобы оно не лечило Сапфирона." },
            } },
            { "all", "Air phase", "Воздушная фаза", {
                { 28526, "Targets become ice blocks. Leave room around them so nearby players are not hit.", "Цели превращаются в ледяные глыбы. Держите дистанцию, чтобы попадание не задело соседей." },
                { 29318, "Hide behind an ice block so it breaks line of sight to Sapphiron before the breath hits.", "Спрячьтесь за глыбой так, чтобы она закрыла Сапфирона из поля зрения до попадания дыхания." },
            } },
        },
        notes = {
            { "all", "RAID", "Stay on the flank, leave {28547}, and hide behind a {28526} block for {29318}.", "Держитесь сбоку, уходите от {28547} и прячьтесь за глыбой {28526} на {29318}." },
            { "all", "TANK", "Keep the dragon stationary and facing away from the raid, then re-establish position after landing.", "Держите дракона на месте лицом от рейда и восстанавливайте позицию после приземления." },
            { "all", "HEALER", "Keep the raid stable under {28531}, remove {28542}, and remember that ice blocks block healing line of sight.", "Поддерживайте рейд под {28531}, снимайте {28542} и учитывайте, что глыбы перекрывают линию исцеления." },
            { "all", "MELEE", "Use the flank and leave for cover before {29318} rather than risking a last hit.", "Атакуйте сбоку и уходите в укрытие заранее до {29318}." },
            { "all", "RANGED", "Spread for {28526} but remain close enough to reach a block in time.", "Рассредоточьтесь для {28526}, но оставьте себе возможность вовремя добежать до глыбы." },
            { "10", "RAID", "Expect two ice blocks in each air phase.", "В каждой воздушной фазе ожидайте две ледяные глыбы." },
            { "25", "RAID", "Expect three ice blocks in each air phase.", "В каждой воздушной фазе ожидайте три ледяные глыбы." },
        },
    },
    -- https://www.warcrafttavern.com/wotlk/guides/kelthuzad-10/
    -- https://www.warcrafttavern.com/wotlk/guides/kelthuzad-25/
    [15990] = {
        groups = {
            { "all", "Phase 1 · Undead waves", "Фаза 1 · Волны нежити", {
                { 28457, "Destroy Soldiers of the Frozen Wastes at range before they reach the group.", "Убивайте солдат ледяных пустошей с расстояния, пока они не дошли до группы." },
                { 28459, "Keep Soul Weavers away from the group and kill them at range.", "Не подпускайте ткачей душ и убивайте их с расстояния." },
                { 28467, "Tank the abominations and cover the healing reduction when it accumulates.", "Танкуйте поганищ и компенсируйте снижение исцеления при накоплении эффекта." },
            } },
            { "all", "Phase 2 · Kel’Thuzad", "Фаза 2 · Кел’Тузад", {
                { 28478, "Assign an interrupt rotation for the cast on the active tank.", "Назначьте очередь прерываний заклинания по активному танку." },
                { 28479, "Prepare raid healing for the mass frostbolt.", "Готовьте массовое исцеление к залпу ледяных стрел." },
                { 27819, "The affected mana user needs space so their detonation does not hit allies.", "Цели с маной нужно отойти, чтобы взрыв не задел союзников." },
                { 27810, "Get out of the fissure immediately. Do not finish a cast while standing in it.", "Сразу выходите из разлома. Не заканчивайте заклинание, стоя в нём." },
                { 27808, "Heal affected players immediately. Maintain spacing so the effect does not jump to nearby allies.", "Сразу лечите поражённых игроков. Соблюдайте дистанцию, чтобы эффект не перешёл на соседей." },
            } },
            { "25", "Phase 2 · 25-player", "Фаза 2 · 25 игроков", {
                { 28410, "Use crowd control on dominated players and be ready to pick up enemies during the disruption.", "Контролируйте подчинённых игроков и будьте готовы снова подхватить противников." },
            } },
            { "all", "Phase 3 · Guardians of Icecrown", "Фаза 3 · Стражи Ледяной Короны", {
                { 28470, "The guardians grow stronger over time. Hold them while the raid finishes Kel’Thuzad.", "Стражи усиливаются со временем. Держите их, пока рейд добивает Кел’Тузада." },
            } },
        },
        notes = {
            { "all", "RAID", "Start in the center. Spread once the boss activates, leave {27810} and avoid chaining {27808}.", "Начинайте в центре. После активации босса рассредоточьтесь, выходите из {27810} и не передавайте {27808} соседям." },
            { "all", "TANK", "Tank abominations in phase 1, keep Kel’Thuzad stationary, and collect Icecrown Guardians during the final phase.", "Держите поганищ в первой фазе, Кел’Тузада на месте, а в финале забирайте стражей Ледяной Короны." },
            { "all", "HEALER", "Keep the group spread and land immediate healing on {27808} targets.", "Соблюдайте дистанцию и сразу лечите цели {27808}." },
            { "all", "MELEE", "Focus abominations first. Then interrupt {28478} and keep melee groups spaced as far apart as possible.", "Сначала убивайте поганищ. Затем прерывайте {28478} и держите группы ближнего боя как можно дальше друг от друга." },
            { "all", "RANGED", "Kill Soldiers and Soul Weavers at range. Give {27819} targets space and finish the boss once guardians appear.", "Убивайте солдат и ткачей душ с расстояния. Давайте место целям {27819} и добивайте босса после появления стражей." },
            { "10", "TANK", "Plan to pick up two Guardians of Icecrown.", "Подготовьтесь забрать двух стражей Ледяной Короны." },
            { "25", "TANK", "Plan to pick up four Guardians of Icecrown and reserve crowd control for {28410}.", "Подготовьтесь забрать четырёх стражей Ледяной Короны и оставьте контроль на {28410}." },
        },
    },
}
 
local function Applies(scope, mode)
    return scope == "all" or scope == mode:sub(1, 2)
end

local function SpellID(key, index)
    local variants = spells[key][3]
    return variants and variants[index] or key
end

local function BuildAbilities(groups, mode, index)
    local abilities = {}
    for _, group in ipairs(groups) do
        if Applies(group[1], mode) then
            local entries = {}
            for _, row in ipairs(group[4]) do
                if row[1] then
                    local key = row[1]
                    local names = spells[key]
                    entries[#entries + 1] = { names[1], row[2], SpellID(key, index), nameRU = names[2], descRU = row[3] }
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
                local name = GetSpellInfo(id) or spells[key][russian and 2 or 1]
                return "{" .. id .. "|" .. name .. "}"
            end)
            section.items[#section.items + 1] = note
        end
    end
    return tips
end

local modeIndex = { ["10N"] = 1, ["25N"] = 2 }
for _, raid in ipairs(AG.raids) do
    if raid.key == "NAXX" then
        for _, boss in ipairs(raid.bosses) do
            local key = boss.npc or (boss.name == "The Four Horsemen" and "horsemen")
            local data = encounters[key]
            if data then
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
        break
    end
end

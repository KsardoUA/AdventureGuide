-- Tactics adapted from the Warcraft Tavern Ruby Sanctum raid guides.
-- https://www.warcrafttavern.com/wotlk/guides/ruby-sanctum-10-raid-guide/
-- https://www.warcrafttavern.com/wotlk/guides/ruby-sanctum-25-raid-guide/
-- Variant order: 10 normal, 25 normal, 10 heroic, 25 heroic (build 12340 SpellDifficulty.dbc).
local AG = AdventureGuide
local L = AG.Locale
local spells = {
    [40504] = { "Cleave", "Рассекающий удар" },
    [74367] = { "Cleave Armor", "Прорубание брони" },
    [74384] = { "Intimidating Roar", "Устрашающий рев" },
    [74392] = { "Blast Nova", "Вспышка огненной звезды", { 74392, 74393, 74392, 74393 } },
    [74394] = { "Lava Gout", "Поток лавы", { 74394, 74395, 74394, 74395 } },
    [74398] = { "Summon Flamecaller", "Призыв заклинательницы пламени" },
    [74403] = { "Flame Breath", "Огненное дыхание", { 74403, 74404, 74403, 74404 } },
    [74452] = { "Conflagration", "Воспламенение" },
    [74453] = { "Flame Beacon", "Огненная метка" },
    [74502] = { "Enervating Brand", "Ослабляющее прижигание" },
    [74507] = { "Siphoned Might", "Обессиливание" },
    [74509] = { "Repelling Wave", "Отражающая волна" },
    [74511] = { "Summon Clone", "Вызов клона" },
    [74524] = { "Cleave", "Рассекающий удар" },
    [74525] = { "Flame Breath", "Огненное дыхание", { 74525, 74526, 74527, 74528 } },
    [74531] = { "Tail Lash", "Удар хвостом" },
    [74562] = { "Fiery Combustion", "Пылающий огонь" },
    [74567] = { "Mark of Combustion", "Метка пылающего огня" },
    [74607] = { "Fiery Combustion", "Пылающий огонь" },
    [74630] = { "Combustion", "Возгорание", { 74630, 75882, 75883, 75884 } },
    [74648] = { "Meteor Strike", "Падение метеора", { 74648, 75877, 75878, 75879 } },
    [74769] = { "Twilight Cutter", "Лезвие сумерок", { 74769, 77844, 77845, 77846 } },
    [74792] = { "Soul Consumption", "Пожирание души" },
    [74795] = { "Mark of Consumption", "Метка пожирания" },
    [74799] = { "Soul Consumption", "Пожирание души" },
    [74802] = { "Consumption", "Пожирание", { 74802, 75874, 75875, 75876 } },
    [74806] = { "Dark Breath", "Темное дыхание", { 74806, 75954, 75955, 75956 } },
    [74809] = { "Summon Twilight Portal", "Призыв сумеречного портала" },
    [74826] = { "Corporeality", "Материальность" },
    [75063] = { "Twilight Division", "Раздвоение сумерек" },
    [75125] = { "Blade Tempest", "Шторм клинков" },
    [75483] = { "Dusk Shroud", "Пелена полумрака", { 75483, 75484, 75485, 75486 } },
    [75509] = { "Twilight Mending", "Сумеречное исцеление" },
    [75886] = { "Blazing Aura", "Пылающая аура", { 75886, 75887, 75886, 75887 } },
    [75888] = { "Awaken Flames", "Пробуждение пламени", { 75888, 75889, 75888, 75889 } },
    [78243] = { "Twilight Precision", "Сумеречная точность" },
    [78722] = { "Enrage", "Исступление" },
    [78723] = { "Fire Nova", "Кольцо огня", { 78723, 78724, 78723, 78724 } },
}

local encounters = {
    [39751] = {
        groups = {
            { "all", "Baltharus and his clones", "Балтар и его клоны", {
                { 40504, "Keep Baltharus and his copies facing away from the raid.", "Держите Балтара и его копии лицом от рейда." },
                { 75125, "Only the assigned tank should remain in front of a spinning attacker.", "Перед противником во время вихря должен оставаться только назначенный танк." },
                { 74502, "Move away from other players so the brand does not siphon their strength.", "Отойдите от группы, чтобы метка не отнимала силу у соседних игроков." },
                { 74507, "Power stolen by the brand increases the attacker’s damage.", "Сила, отнятая меткой, увеличивает урон противника." },
                { 74509, "Prepare for the knockback and brief stun just before a clone appears.", "Готовьтесь к отбрасыванию и короткому оглушению перед появлением клона." },
                { 74511, "The off-tank picks up the copies while damage dealers stay on the original.", "Второй танк забирает копии, а бойцы продолжают атаковать оригинал." },
            } },
        },
        notes = {
            { "all", "RAID", "If marked by {74502}, move at least 12 yards from teammates. Stay clear of the front of Baltharus and his copies.", "Если на вас {74502}, отойдите от союзников минимум на 12 м. Держитесь сбоку от Балтара и его копий." },
            { "all", "TANK", "Face each enemy away from the raid. Have the off-tank ready to collect clones after {74509}.", "Разворачивайте каждого противника от рейда. Второй танк забирает клонов после {74509}." },
            { "all", "HEALER", "Top up the raid before {74509}, then stabilize the off-tank after {74511}.", "Поднимите здоровье рейда перед {74509}, а после {74511} переключите внимание на второго танка." },
            { "all", "MELEE", "Stay at the side or rear to avoid {40504} and {75125}. Keep attacking the original after a split.", "Стойте сбоку или сзади, чтобы избежать {40504} и {75125}. После появления клона продолжайте бить оригинал." },
            { "all", "RANGED", "Spread to limit {74502} and keep Baltharus marked as the primary target.", "Рассредоточьтесь из-за {74502} и держите оригинального Балтара в качестве основной цели." },
            { "10", "LEADER", "Call the clone at 50% health and keep the original marked.", "Объявите появление клона на 50% здоровья и держите оригинал под меткой." },
            { "25", "LEADER", "Call the clone waves at roughly two-thirds and one-third health and keep the original marked.", "Объявите появление клонов примерно на двух третях и одной трети здоровья. Держите оригинал под меткой." },
        },
    },
    [39747] = {
        groups = {
            { "all", "Ground phase", "Наземная фаза", {
                { 74403, "Keep the frontal cone on the tank alone.", "Держите конус дыхания направленным только на танка." },
                { 78722, "Remove the enrage promptly with a suitable ability such as Tranquilizing Shot.", "Быстро снимайте исступление подходящей способностью, например «Усмиряющим выстрелом»." },
                { 78723, "Expect raid damage while the enrage remains active.", "Пока исступление активно, готовьтесь к урону по рейду." },
            } },
            { "all", "Air phase", "Воздушная фаза", {
                { 74453, "Marked players must move away from one another and from unmarked allies.", "Игроки с меткой расходятся друг от друга и от союзников без метки." },
                { 74452, "The airborne attack follows the marks and can hit allies near its targets.", "Воздушная атака поражает отмеченных игроков и может задеть ближайших союзников." },
            } },
        },
        notes = {
            { "all", "RAID", "Spread when Saviana takes off. If you receive {74453}, move into clear space before {74452}.", "Рассредоточьтесь, когда Савиана взлетит. Если получили {74453}, найдите свободное место до {74452}." },
            { "all", "TANK", "Face {74403} away from the raid and pick Saviana up promptly when she lands.", "Направляйте {74403} от рейда и сразу забирайте Савиану после приземления." },
            { "all", "HEALER", "Cover the targets of {74452} and be ready for repeated {78723} if the enrage stays up.", "Лечите цели {74452} и готовьтесь к повторным {78723}, если исступление не сняли." },
            { "all", "MELEE", "Attack from the side. Spread promptly on takeoff instead of staying under the boss.", "Атакуйте сбоку. При взлёте сразу рассредоточьтесь, освобождая место под боссом." },
            { "all", "RANGED", "Hunters and rogues should coordinate who removes {78722}. Maintain space for marked players.", "Охотники и разбойники заранее договариваются, кто снимает {78722}. Оставляйте место для игроков с метками." },
            { "10", "LEADER", "Plan for up to three players to be marked in the air phase.", "Готовьтесь к трём целям с метками в воздушной фазе." },
            { "25", "LEADER", "Plan for up to six players to be marked in the air phase.", "Готовьтесь к шести целям с метками в воздушной фазе." },
        },
    },
    [39746] = {
        groups = {
            { "all", "General Zarithrian", "Генерал Заритриан", {
                { 74367, "The armor reduction stacks. Swap tanks before damage becomes unmanageable.", "Снижение брони накапливается. Меняйтесь танками до того, как урон станет слишком высоким." },
                { 74384, "A brief raid-wide loss of control can delay interrupts and healing.", "Короткая потеря контроля по рейду может помешать прерываниям и исцелению." },
                { 74398, "Pick up the incoming Flamecallers and interrupt them while the raid kills them.", "Забирайте входящих поджигателей и прерывайте их заклинания, пока рейд их убивает." },
            } },
            { "all", "Onyx Flamecallers", "Ониксовые поджигатели", {
                { 74392, "Stop the cast to prevent fire damage around the Flamecaller.", "Прервите заклинание, чтобы избежать урона от огня вокруг поджигателя." },
                { 74394, "Interrupt the targeted fire cast, especially when other healers or interrupters are under the roar.", "Прерывайте направленную огненную атаку, особенно когда другие лекари или прерывающие находятся под рёвом." },
            } },
        },
        notes = {
            { "all", "RAID", "Switch to incoming Flamecallers and prepare for {74384} so their casts do not go unchecked.", "Переключайтесь на входящих поджигателей и готовьтесь к {74384}, чтобы они не успели применить заклинания." },
            { "all", "TANK", "Swap on accumulating {74367}. The free tank picks up Flamecallers before they reach healers.", "Меняйтесь по накоплению {74367}. Свободный танк забирает поджигателей, пока те не дошли до лекарей." },
            { "all", "HEALER", "Pay special attention to the tank with {74367} and prepare healing before {74384}.", "Следите за танком с {74367} и поднимайте здоровье группы до {74384}." },
            { "all", "MELEE", "Use your interrupts on {74392} and {74394}. Finish the Flamecallers before returning to the boss.", "Прерывайте {74392} и {74394}. Добивайте поджигателей перед возвращением к боссу." },
            { "all", "RANGED", "Switch when adds enter and back up the melee interrupts if the roar catches them.", "Переключайтесь при появлении поджигателей и подстраховывайте бойцов ближнего боя с прерываниями, если они попали под рёв." },
            { "all", "LEADER", "Assign tank swaps and an interrupt rotation. On 25-player, make sure both entrances are covered.", "Назначьте смены танков и очередь прерываний. В режиме на 25 игроков прикройте оба входа." },
        },
    },
    [39863] = {
        groups = {
            { "all", "All phases", "Все фазы", {
                { 78243, "Account for reduced dodge and higher hit chance when planning tank healing.", "Учитывайте снижение уклонения и повышенный шанс попадания, когда планируете исцеление танков." },
                { 74524, "Stay out of the frontal arc unless you are tanking.", "Держитесь вне переднего сектора, если вы не танкуете." },
                { 74531, "Use the flank rather than standing directly behind the dragon.", "Держитесь сбоку, не стойте прямо за хвостом дракона." },
            } },
            { "all", "Phase 1 · Physical realm", "Фаза 1 · Физический мир", {
                { 74525, "Face the breath away from the raid.", "Направляйте дыхание от рейда." },
                { 74562, "Take the debuff to the edge and have it dispelled as soon as the group is clear.", "Унесите эффект к краю арены и попросите снять его, когда союзники окажутся на безопасном расстоянии." },
                { 74567, "More marks create a larger hazard when the debuff ends or is removed.", "Чем больше меток, тем больше опасная зона после окончания или снятия эффекта." },
                { 74607, "The debuff’s release damages and knocks back players near its target.", "При снятии эффект наносит урон и отбрасывает игроков рядом с целью." },
                { 74630, "Keep clear of the fire zone left by the dispel.", "Не заходите в огненную зону, оставшуюся после снятия эффекта." },
                { 74648, "Leave the impact marker and the four lines of fire spreading from it.", "Уходите с метки метеора и с четырёх направлений, по которым распространяется огонь." },
            } },
            { "all", "Phase 2 · Twilight realm", "Фаза 2 · Мир сумерек", {
                { 74809, "At 75% health Halion opens a portal. The twilight tank enters first.", "На 75% здоровья Халион открывает портал. Танк сумеречного мира входит первым." },
                { 74806, "Keep the twilight breath pointed away from the group as the boss rotates.", "При повороте босса направляйте сумеречное дыхание от группы." },
                { 75483, "The aura pulses throughout the twilight realm. Keep up steady group healing.", "Аура периодически поражает игроков в мире сумерек. Поддерживайте постоянное исцеление группы." },
                { 74769, "Move with the rotating orbs and stay between the beams, not on their path.", "Двигайтесь вслед за сферами и оставайтесь в свободном секторе между лучами." },
                { 74792, "Move outward promptly and arrange a dispel away from the group. Leave the resulting zone.", "Сразу уходите к краю и договоритесь о снятии эффекта вдали от группы. Покиньте образовавшуюся зону." },
                { 74795, "Removing the debuff at lower stacks leaves a smaller zone.", "Если снять эффект с меньшим числом меток, зона будет меньше." },
                { 74799, "The debuff’s release pulls nearby players toward the affected player.", "При снятии эффекта игроков рядом притягивает к его цели." },
                { 74802, "Keep out of the shadow zone left by the dispel.", "Держитесь вне сумеречной зоны, оставшейся после снятия эффекта." },
            } },
            { "all", "Phase 3 · Both realms", "Фаза 3 · Оба мира", {
                { 75063, "At 50% health both versions of Halion become active. Keep a tank, healers and damage dealers in each realm.", "На 50% здоровья Халион активен в обоих мирах. Оставьте в каждом танка, лекарей и бойцов." },
                { 74826, "Aim for about 50% corporeality in each realm by balancing damage. Stop or resume attacks on the raid leader’s call.", "Удерживайте материальность около 50% в каждом мире, выравнивая урон. Останавливайте и возобновляйте атаки по команде." },
                { 75509, "Maintain damage in both realms so an unattended version cannot recover health.", "Продолжайте наносить урон в обоих мирах, чтобы Халион не успел восстановить здоровье." },
            } },
            { "heroic", "Heroic changes", "Героический режим", {
                { name = "Crossed beams", nameRU = "Перекрёстные лучи", desc = "Four orbs produce two crossing beams. Follow the safe quadrant as it rotates.", descRU = "Четыре сферы создают два пересекающихся луча. Двигайтесь вместе с безопасным сектором." },
                { name = "Zones in both realms", nameRU = "Зоны в обоих мирах", desc = "Combustion and Consumption leave danger zones in both realms. Agree on drop locations with the other team.", descRU = "Горение и поглощение оставляют опасные зоны в обоих мирах. Согласуйте места сброса эффектов с другой группой." },
            } },
            { "25H", "25 heroic · Meteor adds", "25 гер. · Огненные элементали", {
                { 75886, "Tank the Living Inferno away from the smaller embers and from the rest of the raid.", "Держите Живое пламя вдали от мелких элементалей и остального рейда." },
                { 75888, "The Inferno empowers nearby embers. Separate the two types of adds before using area attacks.", "Крупный элементаль усиливает мелких рядом с ним. Разведите их перед массовыми атаками." },
                { name = "Living Embers", nameRU = "Живые угольки", desc = "Collect them as they arrive after the meteor. Kill them away from the Living Inferno.", descRU = "Собирайте их после падения метеора. Убивайте вдали от крупного элементаля." },
            } },
        },
        notes = {
            { "all", "RAID", "Stand on the flank. Move out of {74648}, carry {74562} and {74792} to the edge for a dispel, and rotate with {74769} in the twilight realm.", "Стойте сбоку. Уходите от {74648}, выносите {74562} и {74792} к краю для снятия, а в мире сумерек двигайтесь вместе с {74769}." },
            { "all", "TANK", "Keep the front away from the group. The twilight tank enters first at 75% and rotates smoothly with {74769}. In phase 3 each realm needs a tank.", "Разворачивайте босса от группы. На 75% танк мира сумерек входит первым и плавно поворачивает босса вместе с {74769}. В третьей фазе каждому миру нужен танк." },
            { "all", "HEALER", "Dispel {74562} and {74792} when the target is clear of teammates. Keep up healing through {75483} and on the active tank in each realm.", "Снимайте {74562} и {74792}, когда цель отошла от союзников. Компенсируйте урон от {75483} и держите активного танка в каждом мире." },
            { "all", "MELEE", "Use the flank and follow the group during {74769}. Be ready to slow damage in your realm to balance {74826}.", "Стойте сбоку и следуйте за группой во время {74769}. Будьте готовы снизить урон в своём мире, чтобы выровнять {74826}." },
            { "all", "RANGED", "Leave room for debuff targets to pass. Move off the meteor marker, and in phase 3 adjust damage on the call for {74826}.", "Оставляйте проход игрокам с эффектами. Уходите от метки метеора, а в третьей фазе регулируйте урон по команде на {74826}." },
            { "all", "LEADER", "Set the realm assignments and debuff drop points before pulling. Call the portals at 75%, split at 50%, and use the {74826} display to balance damage.", "До боя распределите игроков по мирам и назначьте места снятия эффектов. Объявите вход на 75% и разделение на 50%, затем выравнивайте урон по показателю {74826}." },
            { "heroic", "RAID", "Use the rotating safe quadrant between the crossed {74769} beams. Place debuff zones where neither realm needs to move through them.", "Двигайтесь в безопасном секторе между пересекающимися лучами {74769}. Оставляйте зоны там, где они не перекроют путь ни одной группе." },
            { "heroic", "HEALER", "Plan movement support for {74792} targets struggling to reach the edge. Coordinate dispels with the other realm.", "Помогайте целям {74792} добраться до края, если замедление мешает. Согласовывайте снятие эффектов с другой группой." },
            { "25H", "TANK", "After {74648}, separate the Living Inferno from the embers so {75888} does not empower them.", "После {74648} отведите крупного элементаля от мелких, чтобы {75888} не усилило их." },
            { "25H", "RANGED", "Pick up the small adds with controlled area damage once tanks have separated them from {75886}.", "Уничтожайте мелких элементалей массовыми атаками после того, как танки выведут их из области {75886}." },
        },
    },
}
 
local function Applies(scope, mode)
    return scope == "all" or scope == mode or scope == mode:sub(1, 2)
        or (scope == "heroic" and mode:sub(3) == "H")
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

local modeIndex = { ["10N"] = 1, ["25N"] = 2, ["10H"] = 3, ["25H"] = 4 }
for _, raid in ipairs(AG.raids) do
    if raid.key == "RS" then
        for _, boss in ipairs(raid.bosses) do
            local data = encounters[boss.npc]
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

-- Individual model choices for compound Burning Crusade encounters.
local groups = {
    ["The Opera Event"] = {
        { npc = 17521, name = "The Big Bad Wolf", nameRU = "Большой злой волк" },
        { npc = 17533, name = "Romulo", nameRU = "Ромуло" },
        { npc = 17534, name = "Julianne", nameRU = "Джулианна" },
        { npc = 17535, name = "Dorothee", nameRU = "Дороти" },
        { npc = 17543, name = "Strawman", nameRU = "Балбес" },
        { npc = 17546, name = "Roar", nameRU = "Хохотун" },
        { npc = 17547, name = "Tinhead", nameRU = "Жестянщик" },
        { npc = 18168, name = "The Crone", nameRU = "Ведьма" },
        { npc = 17548, name = "Tito", nameRU = "Тито" },
    },
    ["Chess Event"] = {
        { npc = 21684, name = "King Llane", nameRU = "Король Ллейн" },
        { npc = 21752, name = "Warchief Blackhand", nameRU = "Вождь Чернорук" },
    },
    ["The Illidari Council"] = {
        { npc = 22949, name = "Gathios the Shatterer", nameRU = "Гатиос Изувер" },
        { npc = 22950, name = "High Nethermancer Zerevor", nameRU = "Верховный пустомант Зеревор" },
        { npc = 22951, name = "Lady Malande", nameRU = "Леди Маланда" },
        { npc = 22952, name = "Veras Darkshadow", nameRU = "Верас Глубокий Мрак" },
    },
    ["Eredar Twins"] = {
        { npc = 25165, name = "Lady Sacrolash", nameRU = "Леди Сакролаш" },
        { npc = 25166, name = "Grand Warlock Alythess", nameRU = "Верховная чернокнижница Алитесс" },
    },
    ["Vazruden and Nazan"] = {
        { npc = 17537, name = "Vazruden", nameRU = "Вазруден" },
        { npc = 17536, name = "Nazan", nameRU = "Назан" },
    },
    ["Attumen the Huntsman"] = {
        { npc = 16152, name = "Attumen the Huntsman", nameRU = "Аттумен Охотник" },
        { npc = 16151, name = "Midnight", nameRU = "Полночь" },
    },
    ["High King Maulgar"] = {
        { npc = 18831, name = "High King Maulgar", nameRU = "Король Молгар" },
        { npc = 18832, name = "Krosh Firehand", nameRU = "Крош Огненная Рука" },
        { npc = 18834, name = "Olm the Summoner", nameRU = "Олм Призыватель" },
        { npc = 18835, name = "Kiggler the Crazed", nameRU = "Кигглер Безумный" },
        { npc = 18836, name = "Blindeye the Seer", nameRU = "Слепоглаз Провидец" },
    },
    ["Fathom-Lord Karathress"] = {
        { npc = 21214, name = "Fathom-Lord Karathress", nameRU = "Повелитель глубин Каратресс" },
        { npc = 21964, name = "Fathom-Guard Caribdis", nameRU = "Страж глубин Карибдис" },
        { npc = 21965, name = "Fathom-Guard Tidalvess", nameRU = "Страж глубин Приливесс" },
        { npc = 21966, name = "Fathom-Guard Sharkkis", nameRU = "Страж глубин Шарккисс" },
    },
    ["Reliquary of Souls"] = {
        { npc = 23418, name = "Essence of Suffering", nameRU = "Сущность Страдания" },
        { npc = 23419, name = "Essence of Desire", nameRU = "Сущность Желания" },
        { npc = 23420, name = "Essence of Anger", nameRU = "Сущность Гнева" },
    },
    ["Kalecgos"] = {
        { npc = 24850, name = "Kalecgos", nameRU = "Калесгос" },
        { npc = 24892, name = "Sathrovarr the Corruptor", nameRU = "Сатроварр Осквернитель" },
    },
    ["M'uru"] = {
        { npc = 25741, name = "M'uru", nameRU = "М'ару" },
        { npc = 25840, name = "Entropius", nameRU = "Энтропий" },
    },
    ["Swamplord Musel'ek"] = {
        { npc = 17826, name = "Swamplord Musel'ek", nameRU = "Владыка болота Мусел'ек" },
        { npc = 17827, name = "Claw", nameRU = "Коготь" },
    },
    ["Priestess Delrissa"] = {
        { npc = 24560, name = "Priestess Delrissa", nameRU = "Жрица Делрисса" },
        { npc = 24553, name = "Apoko", nameRU = "Апоко" },
        { npc = 24554, name = "Eramas Brightblaze", nameRU = "Эрамас Сияющий Клинок" },
        { npc = 24555, name = "Garaxxas", nameRU = "Гараксас" },
        { npc = 24556, name = "Zelfan", nameRU = "Зельфан" },
        { npc = 24557, name = "Kagani Nightstrike", nameRU = "Кагани Ночной Удар" },
        { npc = 24558, name = "Ellrys Duskhallow", nameRU = "Эллирис Сумеречная" },
        { npc = 24559, name = "Warlord Salaris", nameRU = "Полководец Саларис" },
        { npc = 24561, name = "Yazzai", nameRU = "Яззай" },
    },
}

for _, catalog in ipairs({AdventureGuide.raids, AdventureGuide.dungeons}) do
    for _, instance in ipairs(catalog) do
        if instance.expansion == "TBC" then
            for _, boss in ipairs(instance.bosses) do
                if groups[boss.name] then boss.modelPortraits = groups[boss.name] end
            end
        end
    end
end

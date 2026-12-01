-- AdventureGuide: reference data for the original 3.3.5a client.
-- Localized pairs are {English, Russian}. Quest availability and exact rewards
-- are read from the server-provided quest dialog; these tables are not a quest server.
local AG = AdventureGuide
local D = {}
AG.SuggestedData = D

-- Icon for the Wrath achievement Wintergrasp Victory (1717).
D.wintergraspIcon = "Spell_Frost_ChillingBlast"

D.categories = {
    {"daily", "Daily quests", "Ежедневные"},
    {"weekly", "Weekly quests", "Еженедельные"},
    {"pve", "Raids and dungeons", "Рейды и подземелья"},
    {"pvp", "PvP", "PvP"},
    {"gear", "Wishlist", "Желаемая добыча"},
    {"achievements", "Achievements", "Достижения"},
    {"collection", "Pets", "Питомцы"},
    {"legendary", "Legendary items", "Легендарные предметы"},
    {"reputation", "Reputation", "Репутация"},
    {"professions", "Professions", "Профессии"},
    {"holidays", "World events", "Праздники и события"},
    {"fishing", "Fishing contests", "Рыболовные состязания"},
    {"leveling", "Leveling", "Развитие персонажа"},
    {"explore", "Exploration & secrets", "Исследования и секреты"},
}
D.skills = {
    fishing = {"Fishing", "Рыбная ловля"},
    cooking = {"Cooking", "Кулинария"},
    jewelcrafting = {"Jewelcrafting", "Ювелирное дело"},
    blacksmithing = {"Blacksmithing", "Кузнечное дело"},
    leatherworking = {"Leatherworking", "Кожевничество"},
    tailoring = {"Tailoring", "Портняжное дело"},
    enchanting = {"Enchanting", "Наложение чар"},
    engineering = {"Engineering", "Инженерное дело"},
    alchemy = {"Alchemy", "Алхимия"},
    inscription = {"Inscription", "Начертание"},
}
D.zones = {
    DAL = {"Dalaran", "Даларан"},
    STV = {"Stranglethorn Vale", "Тернистая долина"},
    ICE = {"Icecrown", "Ледяная Корона"},
    STORM = {"The Storm Peaks", "Грозовая Гряда"},
    WG = {"Wintergrasp", "Озеро Ледяных Оков"},
    SHOL = {"Sholazar Basin", "Низина Шолазар"},
    SHADOW = {"Shadowmoon Valley", "Долина Призрачной Луны"},
    TEROK = {"Terokkar Forest", "Лес Тероккар"},
    BLADE = {"Blade's Edge Mountains", "Острогорье"},
    NAGRAND = {"Nagrand", "Награнд"},
    DRAGON = {"Dragonblight", "Драконий Погост"},
    BOR = {"Borean Tundra", "Борейская тундра"},
    ELWYNN = {"Elwynn Forest", "Элвиннский лес"},
    MULGORE = {"Mulgore", "Мулгор"},
    SILVERMOON = {"Eversong Woods", "Леса Вечной Песни"},
    DUN = {"Dun Morogh", "Дун Морог"},
    WEST = {"Western Plaguelands", "Западные Чумные земли"},
    HELL = {"Hellfire Peninsula", "Полуостров Адского Пламени"},
    HOWL = {"Howling Fjord", "Ревущий фьорд"},
    GRIZZLY = {"Grizzly Hills", "Седые холмы"},
    ZUL = {"Zul'Drak", "Зул'Драк"},
}
-- Quest ID -> suggested instance, optional encounter ID, and difficulty.
-- The twelve standard weekly raid targets, plus restored legacy dungeon quests.
D.questTargets = {
    [24579]={"OS",28860,"10N","Sartharion Must Die!"},
    [24580]={"NAXX",15956,"10N","Anub'Rekhan Must Die!"},
    [24581]={"NAXX",15954,"10N","Noth the Plaguebringer Must Die!"},
    [24582]={"NAXX",16061,"10N","Instructor Razuvious Must Die!"},
    [24583]={"NAXX",16028,"10N","Patchwerk Must Die!"},
    [24584]={"EOE",28859,"10N","Malygos Must Die!"},
    [24585]={"ULD",33113,"10N","Flame Leviathan Must Die!"},
    [24586]={"ULD",33186,"10N","Razorscale Must Die!"},
    [24587]={"ULD",33118,"10N","Ignis the Furnace Master Must Die!"},
    [24588]={"ULD",33293,"10N","XT-002 Deconstructor Must Die!"},
    [24589]={"TOC",34780,"10N","Lord Jaraxxus Must Die!"},
    [24590]={"ICC",36612,"10N","Lord Marrowgar Must Die!"},
    [13240]={"OC",nil,"5N","Timear Foresees Centrifuge Constructs in your Future!"},
    [13241]={"UP",nil,"5N","Timear Foresees Ymirjar Berserkers in your Future!"},
    [13243]={"COS",nil,"5N","Timear Foresees Infinite Agents in your Future!"},
    [13244]={"HOL",nil,"5N","Timear Foresees Titanium Vanguards in your Future!"},
    -- Quest titles from live NPCs are matched as well (including private realm variants).
}
D.fishingQuestLocations = {
    [13830]="SHOL", [13832]="DAL", [13833]="BOR", [13834]="WG", [13836]="DAL",
}
-- Coordinates are percentages on the Wrath zone map. Dalaran quest givers are on the street level.
-- Entries with no id are resolved only by exact localized name or the matching subzone.
local function NPC(id,en,ru,zone,x,y,faction,loc)
    return {id=id,name={en,ru},zone=zone,x=x,y=y,faction=faction,loc=loc}
end
local land = NPC(20735,"Archmage Lan'dalock","Верховный маг Ландалок","DAL",57.6,66.6,nil,{"57.6, 66.6, near the Violet Hold","57,6; 66,6, у Аметистовой крепости"})
local timear = NPC(31439,"Archmage Timear","Верховный маг Времиар","DAL",64.2,54.4,nil,{"near the Violet Hold","у Аметистовой крепости"})
local marcia = NPC(28742,"Marcia Chase","Марсия Чейз","DAL",52.6,65.6,nil,{"52.6, 65.6, by the fountain","52,6; 65,6, у фонтана"})
-- During a change of control the commanders move between the keep and their faction camps.
local zanneth=NPC(31036,"Commander Zanneth","Командир Заннет","WG",49.86,18.0,"Alliance")
zanneth.camp={x=72.12,y=32.19}
local dardosh=NPC(31091,"Commander Dardosh","Командир Дардош","WG",49.91,18.0,"Horde")
dardosh.camp={x=22.46,y=34.88}
local murp=NPC(31107,"Lieutenant Murp","Лейтенант Мурп","WG",48.41,24.3,"Horde")
murp.camp={x=22.46,y=35.91}
D.questGroups = {
    {id="weekly_raid",freq="weekly",tags={"weekly","pve"},level=80,priority=118,
        title={"Weekly raid quest","Еженедельное рейдовое задание"},icon="INV_Misc_Head_Dragon_Blue",
        desc={"The Council of Six sends adventurers to defeat a different raid boss each week.","Совет Шести каждую неделю отправляет героев одолеть одного из рейдовых боссов."},
        npcs={land},ids={24579,24580,24581,24582,24583,24584,24585,24586,24587,24588,24589,24590},
        hints={{item=49426,count=5},{item=47241,count=5}}},
    {id="timear",freq="daily",tags={"daily","pve"},level=78,priority=91,legacy=true,
        title={"Daily dungeon quest","Ежедневное задание подземелья"},icon="Spell_Arcane_TeleportDalaran",
        desc={"Ask Timear whether your realm offers his former normal-dungeon daily quests.","Уточните у Времиара, доступны ли на вашем сервере его задания для обычных подземелий."},
        npcs={timear},ids={13240,13241,13243,13244}},
    {id="landalock_daily",freq="daily",tags={"daily","pve"},level=80,priority=92,legacy=true,
        title={"Heroic dungeon quest","Ежедневное героическое задание"},icon="INV_Misc_Token_ArgentDawn",
        desc={"Check Lan'dalock for realm-specific heroic dungeon dailies. Standard 3.3.5a uses Dungeon Finder rewards.","Уточните, выдаёт ли Ландалок задания героических подземелий на вашем сервере. В стандартной 3.3.5a награды выдаёт поиск подземелий."},
        npcs={land},ids={}},
    {id="marcia",freq="daily",tags={"daily","professions"},level=70,skill="fishing",priority=105,
        title={"Dalaran fishing daily","Рыбная ловля в Даларане"},icon="INV_Fishingpole_02",
        desc={"Meet Marcia Chase for today's fishing assignment in Northrend.","Загляните к Марсии Чейз за сегодняшним заданием по рыбной ловле в Нордсколе."},
        npcs={marcia},ids={13830,13832,13833,13834,13836},hints={{item=46007,count=1}}},
    {id="cooking",freq="daily",tags={"daily","professions"},level=65,skill="cooking",skillMin=350,priority=98,
        title={"Dalaran cooking daily","Кулинария в Даларане"},icon="INV_Misc_Food_15",
        desc={"Help your faction's cook with a daily order and collect cooking awards for recipes.","Выполните заказ повара вашей фракции и получите награды для покупки рецептов."},
        npcs={NPC(28705,"Katherine Lee","Кэтрин Ли","DAL",40.8,65.4,"Alliance",{"40.8, 65.4","40,8; 65,4"}),
              NPC(29631,"Awilo Lon'gomba","Авило Лон'гомба","DAL",70.0,38.6,"Horde",{"70.0, 38.6","70,0; 38,6"})},
        ids={13100,13101,13102,13103,13107,13112,13113,13114,13115,13116},
        hints={{item=43016},{item=44113}}},
    {id="jewelcrafting",freq="daily",tags={"daily","professions"},level=65,skill="jewelcrafting",skillMin=375,priority=98,
        title={"Jewelcrafting shipment","Ювелирный заказ Даларана"},icon="INV_Jewelry_Necklace_15",
        desc={"Bring the required jewelry shipment to Timothy Jones and earn a token for designs.","Выполните заказ Тимоти Джонса и получите знак для покупки новых эскизов."},
        npcs={NPC(28701,"Timothy Jones","Тимоти Джонс","DAL",40.8,34.5,nil,{"Cartier & Co.","ювелирная лавка Картье и Ко"})},
        ids={12958,12959,12960,12961,12962,12963},hints={{item=41596,count=1}}},
    {id="tournament",freq="daily",tags={"daily","reputation"},level=77,priority=74,multi=true,
        title={"Argent Tournament","Серебряный турнир"},icon="Ability_Paladin_ArtofWar",
        desc={"Train as a valiant or champion at the tournament grounds; unlock new dailies as your rank increases.","Отправляйтесь на ристалище, станьте претендентом или чемпионом и открывайте задания по мере продвижения."},
        npcs={NPC(33817,"Justicar Mariel Trueheart","Судья Мариэль Чистосердечная","ICE",69.65,22.86),
              NPC(33762,"Crok Scourgebane","Крок Погибель Плети","ICE",73.8,20.06),
              NPC(33759,"Eadric the Pure","Эдрик Чистый","ICE",69.96,23.44),
              NPC(33771,"Luuri","Луури","ICE",69.93,23.33),NPC(33770,"Illyrie Nightfall","Иллири Ночной Покой","ICE",73.59,20.09),
              NPC(33763,"Cellian Daybreak","Селлиан Рассвет","ICE",69.92,23.53),NPC(33769,"Zor'be the Bloodletter","Зор'бе Кровопускатель","ICE",73.8,19.45)},
        subzones={"Argent Tournament Grounds","Ристалище Серебряного турнира","Серебряный турнир"},
        ids={},hints={{item=44990,note={"Champion rank","После получения ранга чемпиона"}}}},
    {id="hodir",freq="daily",tags={"daily","reputation"},level=77,priority=70,multi=true,
        title={"Sons of Hodir dailies","Ежедневные задания Сынов Ходира"},icon="Spell_Frost_FrostBrand",
        desc={"Unlock Dun Niffelem through the Storm Peaks questline and help the frost giants earn their shoulder enchantments.","Откройте Дун Ниффелем цепочкой Грозовой Гряды и помогите ледяным великанам получить доступ к чарам для наплечников."},
        npcs={NPC(nil,"Hodir's Helm","Шлем Ходира","STORM",64.21,59.21),NPC(nil,"Hodir's Horn","Рог Ходира","STORM",64.18,64.44),
              NPC(nil,"Hodir's Spear","Копьё Ходира","STORM",65.01,60.92),NPC(nil,"Fjorn's Anvil","Наковальня Фьорна","STORM",63.1,62.8)},
        subzones={"Dun Niffelem","Дун Ниффелем"},ids={},rep=1119,hints={{text={"Sons of Hodir reputation","Репутация у Сынов Ходира"}}}},
    {id="netherwing",freq="daily",tags={"daily","reputation"},level=70,priority=53,multi=true,
        title={"Netherwing dailies","Ежедневные задания Пустокрылых"},icon="Ability_Mount_NetherdrakePurple",
        desc={"Complete the Netherwing introduction in Shadowmoon Valley, then gather eggs and complete daily tasks on the Netherwing Ledge.","Пройдите вступительную цепочку в Долине Призрачной Луны, собирайте яйца и выполняйте задания на кряже Пустокрылых."},
        npcs={NPC(23140,"Taskmaster Varkule Dragonbreath","Надсмотрщик Варкуле Дыхание Дракона","SHADOW",66.1,86.4),NPC(23141,"Yarzill the Merc","Ярзилл Наёмник","SHADOW",66.0,86.5)},
        subzones={"Netherwing Ledge","Кряж Пустокрылых"},ids={},rep=1015,hints={{item=32857,note={"Exalted reputation reward","Награда за превознесение"}}}},
    {id="skyguard",freq="daily",tags={"daily","reputation"},level=70,priority=52,multi=true,
        title={"Sha'tari Skyguard dailies","Задания Стражей небес Ша'тар"},icon="Ability_Mount_NetherRayPurple",
        desc={"Help the Skyguard in Skettis and strengthen their defenses.","Помогайте Стражам небес в Скеттисе и укрепляйте их оборону."},
        npcs={NPC(23048,"Sky Sergeant Doryn","Небесный сержант Дорин","TEROK",64.5,66.7),NPC(23415,"Skyguard Handler Deesak","Укротитель небес Дисак","TEROK",63.5,65.8)},
        subzones={"Skettis","Скеттис","Blackwind Landing","Лагерь Чёрного Ветра"},ids={},rep=1031,hints={{item=32319,note={"Exalted reputation reward","Награда за превознесение"}}}},
    {id="wintergrasp_weekly",freq="weekly",tags={"weekly","pvp"},level=80,priority=83,multi=true,
        title={"Wintergrasp weekly quests","Еженедельные задания Озера Ледяных Оков"},icon=D.wintergraspIcon,
        desc={"Visit your faction's quest givers in Wintergrasp between battles for weekly PvP objectives.","Посетите NPC своей фракции на Озере Ледяных Оков между битвами и выполните еженедельные PvP-задания."},
        npcs={zanneth,dardosh,murp,NPC(32294,"Knight Dameron","Рыцарь Дамерон","WG",51.6,17.6,"Alliance")},
        zones={"WG"},ids={},hints={{item=43589,note={"Depending on the quest","В зависимости от задания"}}}},
    {id="icc_weekly",freq="weekly",tags={"weekly","pve"},level=80,priority=93,multi=true,
        title={"Icecrown Citadel weekly quests","Задания недели в Цитадели"},icon="Achievement_Dungeon_Icecrown_IcecrownCitadel",
        desc={"Look for the extra raid objective offered inside Icecrown Citadel; its availability depends on the raid and the realm.","Проверьте дополнительное рейдовое задание внутри Цитадели Ледяной Короны; оно зависит от рейда и сервера."},
        npcs={},instance="ICC",ids={},hints={{item=49426,note={"Depending on the quest","В зависимости от задания"}}}},
    {id="oracles",freq="daily",tags={"daily","reputation"},level=77,priority=49,multi=true,
        title={"The Oracles dailies","Ежедневные задания Оракулов"},icon="INV_Misc_Egg_04",
        desc={"Help the Oracles at Rainspeaker Canopy after choosing their faction in Sholazar Basin.","Помогайте Оракулам в Низине Шолазар после выбора их фракции."},
        npcs={NPC(29006,"Oracle Soo-nee","Оракул Су-ни","SHOL",53.34,56.43),NPC(28027,"High-Oracle Soo-say","Верховный оракул Су-сэй","SHOL",54.59,56.36)},subzones={"Rainspeaker Canopy","Приют Говорящих с Дождём","Приют Говорящих с Дождем"},zone="SHOL",ids={},rep=1105,hints={{item=39878,note={"Revered vendor reward","Товар за почтение"}}}},
    {id="frenzyheart",freq="daily",tags={"daily","reputation"},level=77,priority=48,multi=true,
        title={"Frenzyheart dailies","Ежедневные задания племени Бешеного Сердца"},icon="Ability_Racial_BloodRage",
        desc={"Help the Frenzyheart Tribe after choosing their faction in Sholazar Basin.","Помогайте племени Бешеного Сердца после выбора их фракции в Низине Шолазар."},
        npcs={NPC(29043,"Rejek","Реджек","SHOL",55.72,69.47),NPC(28138,"Elder Harkek","Старейшина Харкек","SHOL",55.50,69.68)},subzones={"Frenzyheart Hill","Холм Бешеного Сердца"},zone="SHOL",ids={},rep=1104},
}
-- Each suggested source uses the existing guide keys, not a duplicate encounter database.
-- Level bands are recommendations (not requirements/attunements).
D.dungeonLevels = {
    CL_RFC={13,20,"Horde"},CL_WC={17,25},CL_DM={17,26,"Alliance"},CL_SFK={22,30},
    CL_BFD={23,32},CL_STOCK={23,32,"Alliance"},CL_GNO={28,38},CL_RFK={29,38},
    CL_SMG={30,36},CL_SML={32,40},CL_SMA={35,42},CL_SMC={38,45},CL_RFD={37,45},
    CL_ULDA={41,50},CL_MARA={44,54},CL_ZF={44,54},CL_ST={50,58},
    CL_BRD={52,60},CL_LBRS={55,60},CL_UBRS={58,60},CL_DME={55,60},CL_DMW={56,60},
    CL_DMN={57,60},CL_SCHOLO={58,60},CL_STRAT={58,60},CL_STRAT2={58,60},
    TBC_RAM={58,64},TBC_BLF={60,65},TBC_SLP={62,66},TBC_UBG={63,67},TBC_MAT={64,68},
    TBC_AUC={65,69},TBC_OHB={66,70},TBC_SEH={67,70},TBC_SHH={68,70},TBC_STV={68,70},
    TBC_SLA={68,70},TBC_BMR={68,70},TBC_MEC={68,70},TBC_BOT={69,70},TBC_ARC={69,70},TBC_MGT={70,70},
    UK={68,73},NX={70,73},AN={71,74},AK={72,75},DTK={74,77},VH={75,78},GD={76,79},
    HOS={77,80},HOL={78,80},OC={78,80},UP={78,80},COS={78,80},
    TC={80,80},FOS={80,80},POS={80,80},HOR={80,80},
}
-- Achievement titles, criteria and reward text are read from the actual DBC/client.
D.achievements = {
    {4602,80,"ICC",51954,90},{4603,80,"ICC",51955,93},
    {2957,80,"ULD",45802,82},{2958,80,"ULD",45801,83},
    {2136,80,nil,44160,80},{2137,80,"NAXX",nil,59},{2138,80,"NAXX",nil,60},
    {2144,80,nil,44177,61},{1681,70,nil,43300,46,"Alliance"},{1682,70,nil,43300,46,"Horde"},
    {978,60,nil,nil,45},{2336,60,nil,nil,42},{46,60,nil,nil,44},
}
D.reputations = {
    {1156,80,"ICC",nil,{"Earn reputation in Icecrown Citadel and upgrade your chosen ring.","Зарабатывайте репутацию в Цитадели и улучшайте выбранное кольцо."},{50404,50398,52572,50402,50400},90},
    {1119,77,nil,"STORM",{"Complete Dun Niffelem quests to obtain powerful shoulder enchantments.","Выполняйте задания Дун Ниффелема, чтобы получить сильные чары для наплечников."},{44133,44134,44135,44136},86},
    {1098,77,nil,"ICE",{"Earn reputation with the Knights of the Ebon Blade for gear and physical damage head enchantments.","Зарабатывайте репутацию у рыцарей Чёрного Клинка ради экипировки и чар на шлем для бойцов."},{44149},77},
    {1106,77,nil,"ICE",{"Help the Argent Crusade for tank head enchantments and equipment.","Помогайте Серебряному Авангарду ради экипировки и чар на шлем для танков."},{44150},79},
    {1091,71,nil,"DRAGON",{"Defend Wyrmrest and earn access to the healing head enchantment.","Защищайте Храм Драконьего Покоя и откройте доступ к чарам на шлем для лекарей."},{44152,43955},74},
    {1090,71,nil,"DAL",{"Earn Kirin Tor reputation through quests and championing for caster head enchantments.","Зарабатывайте репутацию Кирин-Тора заданиями и подземельями ради чар на шлем для заклинателей."},{44159},73},
    {1105,77,nil,"SHOL",{"Reach Revered with the Oracles to buy mysterious eggs that may hatch into rare companions.","Достигните почтения у Оракулов, чтобы покупать загадочные яйца с шансом на редкого питомца или транспорт."},{39878},55},
    {1104,77,nil,"SHOL",{"Help the Frenzyheart Tribe and browse its reputation rewards.","Помогайте племени Бешеного Сердца и откройте его награды за репутацию."},{},50},
    {1015,70,nil,"SHADOW",{"Complete the Netherwing questline and earn their trust.","Пройдите цепочку Пустокрылых и завоюйте их доверие."},{32857},54},
    {1031,70,nil,"TEROK",{"Support the Sha'tari Skyguard in their campaign against the arakkoa.","Помогайте Стражам небес Ша'тар в их борьбе с араккоа."},{32319},53},
    {978,65,nil,"NAGRAND",{"Win the trust of the Kurenai in Nagrand.","Завоюйте доверие Куренай в Награнде."},{29227},51,"Alliance"},
    {941,65,nil,"NAGRAND",{"Win the trust of the Mag'har in Nagrand.","Завоюйте доверие Маг'харов в Награнде."},{29227},51,"Horde"},
}
D.factionNames = {
    [1156]={"The Ashen Verdict","Пепельный союз"},[1119]={"The Sons of Hodir","Сыны Ходира"},
    [1098]={"Knights of the Ebon Blade","Рыцари Чёрного Клинка"},[1106]={"Argent Crusade","Серебряный Авангард"},
    [1091]={"The Wyrmrest Accord","Драконий союз"},[1090]={"Kirin Tor","Кирин-Тор"},
    [1105]={"The Oracles","Оракулы"},[1104]={"Frenzyheart Tribe","Племя Бешеного Сердца"},
    [1015]={"Netherwing","Пустокрылые"},[1031]={"Sha'tari Skyguard","Стражи небес Ша'тар"},
    [978]={"Kurenai","Куренай"},[941]={"The Mag'har","Маг'хары"},
}
D.legendaries = {
    {id="shadowmourne",level=80,classes={WARRIOR=true,PALADIN=true,DEATHKNIGHT=true},item=49623,instance="ICC",mode="25N",priority=91,
        title={"Shadowmourne","Темная Скорбь"},quests={24545,24743,24547,24749,24756,24757,24548,24549},finished=24549,
        fragment=50274,needed=50,fragmentQuest=24548,
        desc={"Begin the legendary axe questline with Highlord Darion Mograine at the entrance to Icecrown Citadel. Later, gather 50 Shadowfrost Shards in 25-player raids.","Начните цепочку легендарного топора у верховного лорда Дариона Могрейна в Цитадели. На соответствующем этапе соберите 50 осколков Льда Тьмы в рейдах на 25 игроков."}},
    {id="valanyr",level=80,classes={PALADIN=true,PRIEST=true,SHAMAN=true,DRUID=true},item=46017,instance="ULD",mode="25N",priority=79,heal=true,
        title={"Val'anyr, Hammer of Ancient Kings","Вал'анир, молот древних королей"},quests={13622,13629},finished=13629,
        fragment=45038,needed=30,
        desc={"Gather 30 Fragments of Val'anyr from 25-player Ulduar and complete the legendary hammer's ritual against Yogg-Saron.","Соберите 30 фрагментов Вал'анира в Ульдуаре на 25 игроков и завершите ритуал у Йогг-Сарона."}},
    {id="glaives",level=70,classes={WARRIOR=true,ROGUE=true},item=32837,items={32837,32838},instance="TBC_BT",npc=22917,mode="25N",priority=56,
        title={"Warglaives of Azzinoth","Боевые клинки Аззинота"},desc={"Challenge Illidan Stormrage for his two legendary blades.","Сразитесь с Иллиданом Яростью Бури ради двух легендарных клинков."}},
    {id="thoridal",level=70,classes={HUNTER=true},item=34334,instance="TBC_SWP",npc=25315,mode="25N",priority=55,
        title={"Thori'dal, the Stars' Fury","Тори'дал, Звёздная Ярость"},desc={"Defeat Kil'jaeden for a chance at the legendary bow.","Одолейте Кил'джедена ради легендарного лука."}},
    {id="thunderfury",level=60,classes={WARRIOR=true,PALADIN=true,ROGUE=true,HUNTER=true,DEATHKNIGHT=true},item=19019,instance="CL_MC",mode="40N",priority=48,
        title={"Thunderfury, Blessed Blade of the Windseeker","Громовая Ярость, благословенный клинок Искателя Ветра"},itemsNeeded={18563,18564},
        desc={"Collect the two Bindings of the Windseeker from Garr and Baron Geddon and complete the Windseeker questline.","Соберите обе части оков Искателя Ветра у Гарра и барона Геддона, затем завершите цепочку заданий."}},
    {id="sulfuras",level=60,classes={WARRIOR=true,PALADIN=true,SHAMAN=true,DRUID=true,DEATHKNIGHT=true},item=17182,instance="CL_MC",npc=11502,mode="40N",priority=47,
        title={"Sulfuras, Hand of Ragnaros","Сульфурас, Рука Рагнароса"},itemsNeeded={17204,17193},
        desc={"Collect the Eye of Sulfuras from Ragnaros and combine it with a crafted Sulfuron Hammer.","Добудьте Око Сульфураса у Рагнароса и соедините его с изготовленным Сульфуронским молотом."}},
}
-- Calendar title matches are exact or prefix matches after normalization.
-- Do not use fixed calendar dates: trust the realm's calendar for annual events.
D.holidays = {
    {id="hallow",names={"Hallow's End","Тыквовин"},icon="INV_Misc_Bag_28_Halloween",reward={37012,33154,33292},achievement=1656,
        desc={"Trick or treat across Azeroth and challenge the Headless Horseman when eligible.","Собирайте сладости по Азероту и сразитесь со Всадником без головы, если доступно."}},
    {id="brew",names={"Brewfest","Хмельной фестиваль"},icon="INV_Cask_04",reward={37829,37828,33977,32233},achievement=1683,
        desc={"Visit the festival camps and challenge Coren Direbrew for festival prizes.","Посетите праздничные лагеря и сразитесь с Кореном Худоваром ради праздничных призов."}},
    {id="winter",names={"Feast of Winter Veil","Зимний Покров","Winter Veil"},icon="INV_Holiday_Christmas_Present_01",reward={17712,21305,34425},
        desc={"Celebrate Winter Veil with gifts, festive quests and seasonal achievements.","Празднуйте Зимний Покров: подарки, праздничные задания и достижения."}},
    {id="love",names={"Love is in the Air","Любовная лихорадка"},icon="INV_ValentinesBoxOfChocolates02",reward={21815,50250},
        desc={"Complete holiday tasks and challenge the apothecaries for rare rewards when eligible.","Выполняйте праздничные задания и сразитесь с аптекарями ради редких наград, если доступно."}},
    {id="midsummer",names={"Midsummer Fire Festival","Огненный солнцеворот"},icon="INV_SummerFest_FireFlower",reward={23247,35557},
        desc={"Honor the fires of Azeroth and challenge Ahune in the Slave Pens when eligible.","Посетите костры Азерота и сразитесь с Ахуном в Узилище, если доступно."}},
    {id="lunar",names={"Lunar Festival","Лунный фестиваль"},icon="INV_Misc_ElvenCoins",reward={21100,21745},
        desc={"Visit elders around the world and collect Coins of Ancestry.","Посетите предков по всему миру и соберите монеты Наследия."}},
    {id="children",names={"Children's Week","Детская неделя"},icon="Ability_Hunter_BeastCall",reward={32616,32617,32618},
        desc={"Help an orphan explore Azeroth or Outland and choose a companion reward.","Помогите сироте увидеть Азерот или Запределье и выберите награду-питомца."}},
    {id="noblegarden",names={"Noblegarden","Сад чудес"},icon="INV_Egg_03",reward={44791,44794},
        desc={"Search for colorful eggs and work toward festive achievements.","Ищите разноцветные яйца и выполняйте праздничные достижения."}},
    {id="pilgrim",names={"Pilgrim's Bounty","Пиршество странников"},icon="INV_Misc_Food_53",reward={44810},
        desc={"Join the feast, travel between capital cities and complete cooking activities.","Присоединитесь к пиршеству, путешествуйте между столицами и выполняйте кулинарные задания."}},
    {id="harvest",names={"Harvest Festival","Неделя урожая","Праздник урожая"},icon="INV_Misc_Food_33",reward={},
        desc={"Honor the fallen heroes of your faction and visit the feast outside the capital.","Почтите память павших героев вашей фракции и посетите праздничный стол у столицы."}},
    {id="dead",names={"Day of the Dead","День мёртвых","День мертвых"},icon="INV_Misc_Bone_HumanSkull_02",reward={46831},
        desc={"Honor the spirits in the graveyards during the brief holiday.","Почтите духов на кладбищах во время короткого праздника."}},
    {id="darkmoon",names={"Darkmoon Faire","Ярмарка Новолуния"},icon="INV_Misc_Ticket_Tarot_Madness",reward={19182,11026,11027},
        desc={"Visit the traveling fair at its current location, trade prize tickets and turn in Darkmoon decks.","Посетите бродячую ярмарку в её текущем месте, обменяйте купоны и сдайте колоды Новолуния."}},
}
D.fishingEvents = {
    {id="stranglethorn",title={"Stranglethorn Fishing Extravaganza","Рыбомания Тернистой долины"},
        weekday=1,start=14*60,finish=16*60,zone="STV",icon="INV_Fishingpole_02",
        desc={"Catch 40 Speckled Tastyfish and race to Riggle Bassbait in Booty Bay.","Поймайте 40 крапчатых вкуснорыб и первым принесите их Ригглу Мормышу в Пиратскую Бухту."},
        reward={19970,19979}},
    {id="kaluak",title={"Kalu'ak Fishing Derby","Рыболовное состязание калу'аков"},
        weekday=7,start=14*60,finish=15*60,zone="DAL",icon="INV_Fishingpole_03",
        desc={"Catch a Blacktip Shark in Northrend and bring it to Elder Clearwater in Dalaran.","Поймайте чернопёрую акулу в Нордсколе и принесите её старейшине Чистая Вода в Даларан."},
        reward={50255,50287}},
}
D.pets = {
    {44983,62609,70,"DAL",{"Strand Crawler","Береговой ползун"}, {"A possible reward inside Marcia Chase's Bag of Fishing Treasures.","Может попасться в мешке рыбацких сокровищ Марсии Чейз."}},
    {8498,10698,20,nil,{"Tiny Emerald Whelpling","Крошечный изумрудный дракончик"},{"A rare world drop from green whelps; look in the appropriate zones in the old world.","Редкая добыча с зелёных дракончиков в соответствующих зонах Старого Света."}},
    {20769,25162,45,"WEST",{"Disgusting Oozeling","Омерзительный слизнюченыш"},{"Look for Oozing Bags from high-level oozes in the old world.","Ищите сочащиеся сумки у слизнюков высоких уровней Старого Света."}},
    {27445,33050,70,"TEROK",{"Mr. Pinchy","Мистер Пинчи"},{"Fish Highland Mixed Schools in Terokkar for Mr. Pinchy and a chance at a Magical Crawdad Box.","Ловите рыбу в смешанных высокогорных косяках Тероккара, чтобы найти Мистера Пинчи и получить шанс на волшебного рака."}},
}
D.exploration = {
    {id="coins",level=70,zone="DAL",icon="INV_Misc_Coin_01",title={"Dalaran fountain","Фонтан Даларана"},
        desc={"Fish up the coins tossed into the fountain. Complete the collection of copper, silver and gold coins.","Выловите монетки, брошенные в фонтан. Соберите коллекции медных, серебряных и золотых монет."},achievement=2096,reward=44430,skill="fishing"},
}

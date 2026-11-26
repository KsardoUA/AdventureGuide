-- Original bilingual background stories for Burning Crusade raid encounters.
local lore = {
    TBC_KAR = {
        overview = { "Karazhan was the home of Medivh, the last Guardian of Tirisfal. In the years after his death, the tower became a crossroads for lingering spirits and forces drawn to its magic.", "Каражан был домом Медива, последнего Хранителя Тирисфаля. После его смерти в башне остались призраки, а её магия стала привлекать незваных гостей." },
        bosses = {
            ["Attumen the Huntsman"] = { "Attumen is the tower’s spectral huntsman. Even in death he will come to the defense of his mount, Midnight.", "Аттумен — призрачный охотник Каражана. Даже после смерти он приходит на помощь своему скакуну Полночи." },
            ["Moroes"] = { "Moroes served as Medivh’s steward. The dead guests at his banquet still find him attending to the household.", "Мороуз служил управляющим Медива. Даже теперь, когда его гости мертвы, он продолжает следить за порядком в башне." },
            ["Maiden of Virtue"] = { "The Maiden presides over a chamber near the tower’s guest quarters. She turns the Light against those she considers intruders.", "Благочестивая дева стоит на страже покоев возле гостевых комнат башни. Тех, кого она считает незваными гостями, она встречает силой Света." },
            ["The Opera Event"] = { "Barnes still directs the performances in Karazhan’s theater. His stage brings old tales to life, and even the audience can find itself cast in the story.", "Барнс по-прежнему ведёт представления в театре Каражана. На его сцене оживают старые сказки, и даже зрителям может достаться роль." },
            ["The Curator"] = { "The Curator is an arcane construct stationed in the Menagerie. It keeps watch over a collection of magical creatures and curiosities.", "Смотритель — магическое создание, приставленное к зверинцу Каражана. Под его охраной находятся волшебные существа и диковины." },
            ["Terestian Illhoof"] = { "Terestian is a satyr who practices demonic magic in a room hidden off the library. His imp Kil’rek helps him defend it.", "Терестиан — сатир, практикующий демоническую магию в потайной комнате при библиотеке. Защищать её ему помогает бес Кил’рек." },
            ["Shade of Aran"] = { "Nielas Aran was Medivh’s father and a court mage of Stormwind. His troubled spirit remains in the tower’s library long after his death.", "Нилас Аран был отцом Медива и придворным магом Штормграда. Его неспокойный дух остаётся в библиотеке башни даже после смерти." },
            ["Netherspite"] = { "Netherspite is a nether dragon that has made its lair in Karazhan’s observatory. Planar portals open around it, bathing the room in beams of energy.", "Пустогнев — дракон Пустоты, поселившийся в обсерватории Каражана. Вокруг него открываются порталы, заливающие зал лучами энергии." },
            ["Chess Event"] = { "Medivh’s echo presides over an enchanted chessboard. The pieces play out a miniature war between the Alliance and Horde.", "Эхо Медива распоряжается зачарованной шахматной доской. Её фигуры разыгрывают маленькую войну между Альянсом и Ордой." },
            ["Prince Malchezaar"] = { "Malchezaar is an eredar who lurks at the summit of Karazhan. From the Netherspace he brings the Burning Legion’s fel magic into Medivh’s tower.", "Малчезар — эредар, обосновавшийся на вершине Каражана. Из пространства Пустоты он привносит магию Скверны Пылающего Легиона в башню Медива." },
            ["Nightbane"] = { "Nightbane was the blue dragon Arcanagos before he challenged Medivh. His bones can be called back to the Master’s Terrace, where his shadow still hangs over Karazhan.", "Синий дракон Арканагос бросил вызов Медиву и погиб. Теперь его кости можно пробудить на Террасе Мастера, где он является под именем Ночной Погибели." },
            ["Hyakiss the Lurker"] = { "Hyakiss is a giant spider lurking in the Servants’ Quarters. The neglected rooms beneath the tower provide ample cover for its web.", "Хиакисс — огромный паук из покоев слуг. В заброшенных комнатах под башней его паутину легко не заметить." },
            ["Rokad the Ravager"] = { "Rokad is a massive darkhound that roams the Servants’ Quarters. It is one of the beasts that moved into the tower’s abandoned lower rooms.", "Рокад — огромная тёмная гончая из покоев слуг. Этот зверь занял одну из опустевших комнат в нижней части башни." },
            ["Shadikith the Glider"] = { "Shadikith is a great bat that roosts in the Servants’ Quarters. It keeps to the shadowed passages under Karazhan.", "Шадикит — крупная летучая мышь из покоев слуг. Она держится тёмных проходов под Каражаном." },
        },
    },
    TBC_GRU = {
        overview = { "The gronn Gruul commands the fear of the ogres of Blade’s Edge Mountains. Beyond Maulgar’s court lies the cavern of the Dragonkiller himself.", "Гронн Груул держит в страхе огров Острогорья. За залом, где правит Молгар, находится пещера самого Драконобоя." },
        bosses = {
            ["High King Maulgar"] = { "Maulgar commands a council of ogres who guard the road into Gruul’s cavern. Their authority rests on keeping unwanted visitors away from the gronn.", "Молгар возглавляет совет огров, охраняющих дорогу в пещеру Груула. Их власть держится на том, что они не подпускают к гронну незваных гостей." },
            ["Gruul the Dragonkiller"] = { "Gruul earned his name by killing dragons in Blade’s Edge Mountains. The bodies impaled on the region’s spires attest to the scale of his hunt.", "Груул получил прозвище за охоту на драконов Острогорья. Тела на острых пиках этих гор напоминают о размахе его охоты." },
        },
    },
    TBC_MAG = {
        overview = { "Beneath Hellfire Citadel, Illidan’s forces keep a former master of Outland in chains. His blood sustains the fel orc army above.", "Под Цитаделью Адского Пламени силы Иллидана заковали бывшего владыку Запределья. Его кровь питает армию орков Скверны на поверхности." },
        bosses = {
            ["Magtheridon"] = { "Magtheridon ruled Outland before Illidan defeated him. The pit lord’s captors drain his blood while their channelers keep him bound.", "Магтеридон правил Запредельем, пока его не одолел Иллидан. Пленители забирают кровь повелителя преисподней, а их заклинатели удерживают его в оковах." },
        },
    },
    TBC_SSC = {
        overview = { "Coilfang Reservoir is the center of Lady Vashj’s operation in Zangarmarsh. At its heart, the naga use the cavern to control the marsh’s precious waters.", "Резервуар Кривого Клыка — центр власти леди Вайш в Зангартопи. Находясь в его глубинах, наги распоряжаются запасами воды всего болота." },
        bosses = {
            ["Hydross the Unstable"] = { "Hydross is an elemental standing where the reservoir’s waters meet. His form changes according to the waters that wash over him.", "Гидросс — элементаль, стоящий на границе вод Резервуара. Его облик меняется в зависимости от того, какие воды его омывают." },
            ["The Lurker Below"] = { "This immense creature lurks beneath the platforms of Serpentshrine Cavern. The naga’s reservoir has become a hunting ground for the beast in its depths.", "Это огромное существо скрывается под платформами Змеиного святилища. Глубины водоёма наг стали для него охотничьими угодьями." },
            ["Leotheras the Blind"] = { "Leotheras sought the power of a demon hunter. A demon now struggles with him for control, making the blood elf as dangerous to his allies as to intruders.", "Леотерас стремился овладеть силой охотника на демонов. Теперь демон борется с ним за власть над телом, и эльф крови опасен даже своим союзникам." },
            ["Fathom-Lord Karathress"] = { "Karathress leads a band of naga champions loyal to Lady Vashj. They keep order in the flooded stronghold and come to his aid when challenged.", "Каратресс возглавляет отряд защитников леди Вайш из числа наг. Они поддерживают порядок в затопленной крепости и вступают в бой на стороне своего полководца." },
            ["Morogrim Tidewalker"] = { "Morogrim is a sea giant allied with the Coilfang naga. He draws on the power of the surrounding waters, and murlocs swarm to his side.", "Морогрим — морской великан, союзный нагам Кривого Клыка. Он черпает силу из окружающих вод, откуда к нему на помощь спешат мурлоки." },
            ["Lady Vashj"] = { "Vashj followed Illidan into Outland and put her naga to work seizing Zangarmarsh’s water. The Coilfang Matron directs their efforts from the center of the reservoir.", "Вайш последовала за Иллиданом в Запределье и приказала нагам захватить воды Зангартопи. Из глубин Резервуара она руководит их действиями." },
        },
    },
    TBC_EYE = {
        overview = { "Tempest Keep was a naaru stronghold before Kael’thas seized it. From the Eye, he and his followers bend the fortress’s resources to their own ends.", "Крепость Бурь принадлежала наару, пока её не захватил Кель’тас. Из Ока он и его последователи распоряжаются ресурсами крепости." },
        bosses = {
            ["Al'ar"] = { "Al’ar is a phoenix favored by Kael’thas. Like the myths told of his kind, the prince’s companion rises again from his own ashes.", "Ал’ар — феникс, которого особенно ценит Кель’тас. Как и в легендах о его сородичах, спутник принца возрождается из собственного пепла." },
            ["Void Reaver"] = { "The Void Reaver is an immense construct guarding a wing of the Eye. Its arcane power now serves the blood elves who hold the fortress.", "Страж Бездны — огромный механизм, охраняющий одно из крыльев Ока. Его магическая сила теперь служит эльфам крови, захватившим крепость." },
            ["High Astromancer Solarian"] = { "Solarian is an astromancer loyal to Kael’thas. She uses the arcane energies of the Eye and eventually reveals her affinity with the Void.", "Солариан — звездочёт, верная Кель’тасу. Она использует тайную энергию Ока, а затем раскрывает свою связь с Бездной." },
            ["Kael'thas Sunstrider"] = { "Kael’thas led his people to Outland in search of a cure for their hunger for magic. His pursuit of power brought him to the Eye and drew him ever closer to the Legion.", "Кель’тас привёл свой народ в Запределье, надеясь найти средство от жажды магии. В поисках силы он захватил Око и всё теснее сближался с Легионом." },
        },
    },
    TBC_HYJ = {
        overview = { "The Caverns of Time return adventurers to the final battle of the Third War. They help Jaina, Thrall and Tyrande’s defenders buy time before Archimonde reaches Nordrassil.", "Пещеры Времени возвращают героев к последней битве Третьей войны. Вместе с защитниками Джайны, Тралла и Тиранды они выигрывают время, прежде чем Архимонд достигнет Нордрассила." },
        bosses = {
            ["Rage Winterchill"] = { "Rage Winterchill is a lich marching with the Scourge at Hyjal. He leads one of the first assaults on Jaina’s position.", "Лютый Хлад — лич, пришедший на Хиджал вместе с Плетью. Он ведёт одну из первых атак на позиции Джайны." },
            ["Anetheron"] = { "Anetheron is a dreadlord who fights with the Burning Legion’s forces at Hyjal. He commands infernals as the attackers press the Alliance camp.", "Анетерон — повелитель ужаса в войске Пылающего Легиона на Хиджале. Он ведёт инферналов в наступление на лагерь Альянса." },
            ["Kaz'rogal"] = { "Kaz’rogal is a doomguard commander in Archimonde’s host. By the time his forces arrive, the battle has reached Thrall’s defenses.", "Каз’рогал — командир стражей ужаса в войске Архимонда. Когда его отряды вступают в бой, сражение уже докатывается до обороны Тралла." },
            ["Azgalor"] = { "Azgalor is a pit lord serving Archimonde. He commands one of the Legion’s last assaults on the Horde camp before the battle moves to Nordrassil.", "Азгалор — повелитель преисподней на службе у Архимонда. Он ведёт одну из последних атак на лагерь Орды перед битвой у Нордрассила." },
            ["Archimonde"] = { "Archimonde marched on Nordrassil to take the World Tree’s power. The defenders’ delays allow the wisps of Hyjal to gather for his destruction.", "Архимонд шёл к Нордрассилу, чтобы завладеть силой Мирового Древа. Пока защитники его задерживали, огоньки Хиджала успели собраться для решающего удара." },
        },
    },
    TBC_BT = {
        overview = { "The Black Temple was once Karabor, a sacred draenei site. After wars, occupations and the rule of Magtheridon, Illidan made it his seat of power in Outland.", "Чёрный храм прежде назывался Карабором и был святыней дренеев. После войн, захватов и власти Магтеридона Иллидан превратил его в свою резиденцию в Запределье." },
        bosses = {
            ["High Warlord Naj'entus"] = { "Naj’entus commands the naga defenders of the temple’s lower passages. Those who enter from the sewers face his guard before they can reach the courtyard.", "Надж’ентус командует нагами, охраняющими нижние проходы храма. Те, кто пробирается через стоки, встречают его дозор по пути во внутренний двор." },
            ["Supremus"] = { "Supremus is an immense infernal stationed in the temple grounds. He blocks the approach from the outer court to Illidan’s inner stronghold.", "Супремус — огромный инфернал, поставленный во дворе храма. Он преграждает путь из двора во внутренние владения Иллидана." },
            ["Shade of Akama"] = { "Illidan separated Akama’s darker self from him as a means of control. Akama returns to confront his shade with allies at his side.", "Иллидан отделил от Акамы его тёмную сущность, чтобы удержать его в повиновении. Акама возвращается с союзниками, чтобы встретиться со своей тенью." },
            ["Teron Gorefiend"] = { "Teron was one of the first death knights created for the original Horde. His spirit regained a body in Outland and took up residence in the Black Temple.", "Терон был одним из первых рыцарей смерти старой Орды. В Запределье его дух вернул себе тело и обосновался в Чёрном храме." },
            ["Gurtogg Bloodboil"] = { "Gurtogg is a fel orc whose corruption made him a formidable guardian. He waits in the lower halls, where his rage has few restraints.", "Гуртогг — орк Скверны, чьё осквернение сделало его грозным стражем. Он ждёт в нижних залах, где его ярость почти ничто не сдерживает." },
            ["Reliquary of Souls"] = { "This reliquary holds tormented souls bound within the temple. Suffering, desire and anger manifest in turn as the prison is disturbed.", "В реликварии заключены измученные души, привязанные к храму. Когда их заточение нарушают, по очереди воплощаются страдание, желание и гнев." },
            ["Mother Shahraz"] = { "Shahraz is a shivarra who guards the upper temple. Her position puts her between Illidan’s court and those coming from the lower halls.", "Шахраз — шиварра, охраняющая верхние залы. Она стоит между двором Иллидана и теми, кто поднимается из нижних проходов." },
            ["The Illidari Council"] = { "The council consists of four blood elf retainers allied to Illidan. Together they protect the way to the Betrayer’s terrace.", "В Совете состоят четверо эльфов крови, союзных Иллидану. Они вместе охраняют выход на террасу Предателя." },
            ["Illidan Stormrage"] = { "Illidan seized the temple after defeating Magtheridon and tried to make Outland his fortress. Akama’s rebellion and Maiev’s pursuit finally reach him on the temple summit.", "Иллидан занял храм после победы над Магтеридоном и попытался превратить Запределье в свою крепость. Восстание Акамы и погоня Майев настигают его на вершине храма." },
        },
    },
    TBC_ZAM = {
        overview = { "Zul’Aman is a stronghold of the Amani forest trolls in the Ghostlands. Under Zul’jin, its defenders call on the power of the loa to renew their war against the elves.", "Зул’Аман — твердыня лесных троллей Амани в Призрачных землях. Под началом Зул’джина её защитники обращаются к силе лоа, чтобы возобновить войну с эльфами." },
        bosses = {
            ["Nalorakk"] = { "Nalorakk is the Amani champion of the bear. He turns the great beast’s power against those approaching his shrine.", "Налоракк — аманийский защитник, наделённый силой медведя. Он обращает её против тех, кто приближается к его святилищу." },
            ["Akil'zon"] = { "Akil’zon is the Amani champion of the eagle. His shrine stands above the approach, where storms and eagles answer his call.", "Акил’зон — аманийский защитник, наделённый силой орла. Его святилище стоит над тропой, где на его зов откликаются орлы и бури." },
            ["Jan'alai"] = { "Jan’alai carries the power of the dragonhawk. His followers tend the eggs near his shrine, ready to hatch them against an invading force.", "Джан’алай несёт в себе силу дракондора. Его последователи стерегут яйца возле святилища и готовы выпустить выводок на захватчиков." },
            ["Halazzi"] = { "Halazzi is the Amani champion of the lynx. In battle his connection to the loa can take the form of a separate lynx spirit.", "Халаззи — аманийский защитник, наделённый силой рыси. В бою его связь с лоа проявляется в облике отдельного духа рыси." },
            ["Hex Lord Malacrass"] = { "Malacrass is a hex lord who serves Zul’jin. The rites he practices give the Amani champions access to the powers of their loa.", "Малакрасс — повелитель проклятий на службе у Зул’джина. Его обряды дают защитникам Амани доступ к силе их лоа." },
            ["Zul'jin"] = { "Zul’jin fought the high elves long before they became known as blood elves. He draws on the Amani loa as he makes his final stand in Zul’Aman.", "Зул’джин воевал с высшими эльфами ещё до того, как они стали именовать себя эльфами крови. В последнем бою в Зул’Амане он призывает силу лоа Амани." },
        },
    },
    TBC_SWP = {
        overview = { "The Sunwell was the source of the high elves’ magic until Arthas defiled it. On Quel’Danas, the Legion tries to use the restored well to bring Kil’jaeden into Azeroth.", "Солнечный Колодец питал магию высших эльфов, пока Артас его не осквернил. На острове Кель’Данас Легион пытается использовать восстановленный источник, чтобы провести Кил’джедена в Азерот." },
        bosses = {
            ["Kalecgos"] = { "Kalecgos is a blue dragon who came to investigate the Sunwell. The dreadlord Sathrovarr attacks him from within the spectral realm, drawing the adventurers into both sides of the struggle.", "Калесгос — синий дракон, прибывший исследовать Солнечный Колодец. Повелитель ужаса Сатроварр нападает на него из призрачного мира, вовлекая героев в бой по обе стороны границы." },
            ["Brutallus"] = { "Brutallus is a pit lord guarding the Legion’s advance on Quel’Danas. His clash with the blue dragon Madrigosa leaves her body where the Legion can raise it again.", "Бруталл — повелитель преисподней, защищающий наступление Легиона на Кель’Данасе. После боя с синей драконицей Мадригосой её тело остаётся там, где Легион может вновь его поднять." },
            ["Felmyst"] = { "Felmyst rises from the body of Madrigosa after her death at the hands of Brutallus. Fel corruption turns the fallen dragon into another weapon of the Legion.", "Пророк Скверны поднимается из тела Мадригосы после её гибели в бою с Бруталлом. Осквернение превращает павшую драконицу в новое оружие Легиона." },
            ["Eredar Twins"] = { "Alythess and Sacrolash are eredar sisters serving Kil’jaeden. Fire and shadow guard the passage under their command.", "Алитесс и Сакролаш — сёстры-эредары на службе у Кил’джедена. Подвластные им огонь и тени защищают проход к Колодцу." },
            ["M'uru"] = { "M’uru is a naaru once held in Silvermoon as a source of power for the Blood Knights. Taken to the Sunwell, he falls into darkness and becomes Entropius.", "М’ару — наару, которого держали в Луносвете как источник силы для рыцарей крови. У Солнечного Колодца он погружается во тьму и превращается в Энтропия." },
            ["Kil'jaeden"] = { "Kil’jaeden seeks to enter Azeroth through the Sunwell. The summoning draws him only partly into the world, giving the defenders a chance to drive him back.", "Кил’джеден стремится войти в Азерот через Солнечный Колодец. Заклинание успевает провести его лишь частично, и у защитников остаётся шанс отбросить его обратно." },
        },
    },
    TBC_BWB = {
        overview = { "The Legion’s influence in Outland extends beyond the instanced strongholds. Kazzak holds a Legion position in Hellfire Peninsula, while Doomwalker patrols near the Black Temple.", "Власть Легиона в Запределье простирается за стены крепостей. Каззак стоит на позиции Легиона на Полуострове Адского Пламени, а Судьболом патрулирует подступы к Чёрному храму." },
        bosses = {
            ["Doom Lord Kazzak"] = { "Kazzak is a doomguard commander of the Burning Legion. He holds the Throne of Kil’jaeden in Hellfire Peninsula, a staging ground for forces gathering in Outland.", "Каззак — командир стражей ужаса Пылающего Легиона. Он удерживает Трон Кил’джедена на Полуострове Адского Пламени, где Легион собирает силы в Запределье." },
            ["Doomwalker"] = { "Doomwalker is a Legion fel reaver that roams Shadowmoon Valley. Its patrol takes it near the gates of the Black Temple, where travellers can hear its footsteps before seeing it.", "Судьболом — сквернобот Легиона, бродящий по Долине Призрачной Луны. Его маршрут проходит возле ворот Чёрного храма, и путники могут услышать тяжёлые шаги задолго до встречи с ним." },
        },
    },
}

for _, raid in ipairs(AdventureGuide.raids) do
    local entry = lore[raid.key]
    if entry then
        raid.lore, raid.loreRU = unpack(entry.overview)
        for _, boss in ipairs(raid.bosses) do
            local summary = entry.bosses[boss.name]
            if summary then boss.lore, boss.loreRU = unpack(summary) end
        end
    end
end

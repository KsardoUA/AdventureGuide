-- Original bilingual summaries, keyed by instance and encounter name.
local lore = {
    UK = {
        instance = { "Utgarde Keep is a vrykul fortress overlooking the Howling Fjord. Its warriors have pledged themselves to the Lich King and threaten the settlements below.", "Крепость Утгард нависает над Ревущим фьордом. Её врайкулы присягнули Королю-личу и угрожают поселениям у подножия." },
        bosses = {
            ["Prince Keleseth"] = { "Prince Keleseth is a san’layn envoy of the Lich King. He oversees the Scourge’s dealings with the vrykul of Utgarde.", "Принц Келесет — посланник Короля-лича из числа сан’лейн. Он следит за отношениями Плети с врайкулами Утгарда." },
            ["Skarvald and Dalronn"] = { "Skarvald is a vrykul warrior, and Dalronn fights with dark magic. Even death cannot keep either of them from supporting the other.", "Скарвальд сражается оружием, а Далронн владеет тёмной магией. Даже после гибели каждый продолжает помогать напарнику." },
            ["Ingvar the Plunderer"] = { "Ingvar leads Utgarde’s warriors into battle. After his fall, an agent of the Lich King raises him to resume the fight.", "Ингвар ведёт воинов Утгарда в бой. После его гибели служительница Короля-лича поднимает его, чтобы он продолжил сражение." },
        },
    },
    NX = {
        instance = { "The Nexus is the blue dragonflight’s stronghold beneath Coldarra. During the Nexus War, Malygos drew Azeroth’s magic toward his domain and turned against mortal spellcasters.", "Нексус — оплот синей стаи под Хладаррой. Во время Войны Нексуса Малигос направил магию Азерота в свои владения и выступил против смертных заклинателей." },
        bosses = {
            ["Faction Commander"] = { "Soldiers of the rival faction have been trapped in the Nexus. Their commander remains an obstacle even amid the war against the blue dragonflight.", "Воины враждебной фракции оказались заперты в Нексусе. Их командир остаётся противником даже посреди войны с синей стаей." },
            ["Grand Magus Telestra"] = { "Telestra is a mage who sided with the blue dragonflight. She guards the Nexus and divides into magical copies when challenged.", "Телестра — волшебница, вставшая на сторону синей стаи. Она защищает Нексус и разделяется на магические копии, когда ей бросают вызов." },
            ["Anomalus"] = { "Anomalus formed from the unstable magic within the Nexus. The rifts surrounding it show how far the blue dragonflight’s experiments have spread.", "Аномалус возник из нестабильной магии Нексуса. Окружающие его разломы показывают масштаб последствий экспериментов синей стаи." },
            ["Ormorok the Tree-Shaper"] = { "Ormorok is a crystal elemental within the Nexus. He guards a cavern where raw magic has reshaped the landscape.", "Орморок — кристальный элементаль Нексуса. Он охраняет пещеру, чей облик изменила необузданная магия." },
            ["Keristrasza"] = { "Keristrasza served the red dragonflight during the Nexus War. Malygos took her prisoner after her part in the death of his consort Saragosa.", "Керистраза служила красной стае во время Войны Нексуса. Малигос пленил её за участие в гибели своей супруги Сарагосы." },
        },
    },
    AN = {
        instance = { "Azjol-Nerub was the heart of the nerubian kingdom beneath Dragonblight. The Scourge conquered it during the War of the Spider, leaving scattered survivors to resist.", "Азжол-Неруб был сердцем королевства нерубов под Драконьим Погостом. Плеть захватила его во время Войны Паука, и уцелевшие нерубы продолжили сопротивление." },
        bosses = {
            ["Krik'thir the Gatewatcher"] = { "Krik’thir commands the watchers at the gates of Azjol-Nerub. The Scourge uses his brood to hold the way into the fallen kingdom.", "Крик’тир командует дозорными у ворот Азжол-Неруба. Плеть использует его выводок для охраны входа в павшее королевство." },
            ["Hadronox"] = { "Hadronox is a giant spider fighting through the Scourge’s tunnels. Its webs close off the passages used by the undead reinforcements.", "Хадронокс — огромный паук, пробивающийся через захваченные Плетью тоннели. Его паутина перекрывает пути, по которым прибывает нежить." },
            ["Anub'arak"] = { "Anub’arak once ruled the nerubians as their king. The Lich King raised him as a crypt lord and turned him against the kingdom he had defended.", "Ануб’арак некогда правил нерубами. Король-лич поднял его в облике владыки склепа и обратил против королевства, которое тот защищал." },
        },
    },
    AK = {
        instance = { "Ahn’kahet preserves the older halls of the nerubian kingdom. After its fall, the Scourge and servants of the Old Gods gained a foothold in the depths.", "Ан’кахет хранит древние залы королевства нерубов. После его падения в глубинах закрепились Плеть и прислужники Древних богов." },
        bosses = {
            ["Elder Nadox"] = { "Nadox was a respected elder of the nerubian people. Raised into undeath, he now presides over a brood in the service of the Scourge.", "Надокс был почитаемым старейшиной нерубов. Воскрешённый Плетью, он теперь управляет выводком на её службе." },
            ["Prince Taldaram"] = { "Taldaram is one of the vampiric blood princes of the Scourge. He brings the san’layn’s hunger for blood into the old nerubian halls.", "Талдарам — один из кровавых принцев Плети. Вместе с ним в древние залы нерубов пришла кровожадность сан’лейн." },
            ["Jedoga Shadowseeker"] = { "Jedoga abandoned her old loyalties for the Twilight’s Hammer. In Ahn’kahet she leads followers willing to sacrifice themselves to their masters.", "Джедога оставила прежнюю службу ради Сумеречного Молота. В Ан’кахете она ведёт последователей, готовых принести себя в жертву своим владыкам." },
            ["Amanitar"] = { "Amanitar is a giant fungal creature in the depths of Ahn’kahet. Its chamber is overgrown with fungi adapted to the darkness of the Old Kingdom.", "Аманитар — огромный грибной обитатель глубин Ан’кахета. Его зал зарос грибами, приспособившимися к темноте Старого Королевства." },
            ["Herald Volazj"] = { "Volazj is a faceless herald of the powers beneath Northrend. His presence shows that the Scourge is only one of the threats in the Old Kingdom.", "Волаж — безликий вестник сил, таящихся под Нордсколом. Его присутствие показывает, что Плеть — лишь одна из угроз Старого Королевства." },
        },
    },
    DTK = {
        instance = { "Drak’Tharon Keep stands between Grizzly Hills and Zul’Drak. The Drakkari lost this fortress to the Scourge, which turned it into a foothold against them.", "Крепость Драк’Тарон стоит между Седыми холмами и Зул’Драком. Плеть отняла её у драккари и превратила в опорный пункт для дальнейшего наступления." },
        bosses = {
            ["Trollgore"] = { "Trollgore is a massive undead creature stationed inside the keep. The Scourge keeps him among the trolls raised after the fortress fell.", "Тролльгнил — огромный мертвец, которого Плеть оставила в крепости. Рядом с ним служат тролли, поднятые после её захвата." },
            ["Novos the Summoner"] = { "Novos is a lich commanding the Scourge inside Drak’Tharon. He uses necromancy to keep fallen defenders fighting for their conquerors.", "Новос — лич, командующий Плетью в Драк’Тароне. Его некромантия заставляет павших защитников сражаться за захватчиков." },
            ["King Dred"] = { "Dred is a devilsaur kept with the raptors of Drak’Tharon. The creatures in his enclosure are remnants of the Drakkari’s menagerie.", "Дред — дьявозавр, которого держат вместе с ящерами Драк’Тарона. Обитатели его загона остались от зверинца драккари." },
            ["The Prophet Tharon'ja"] = { "Tharon’ja was revered as a wind serpent loa by the Drakkari. By the time the adventurers reach him, he has become a skeletal servant of the Scourge.", "Драккари почитали Тарон’джу как лоа, принявшего облик крылатого змея. К моменту встречи с героями он уже стал костяным слугой Плети." },
        },
    },
    VH = {
        instance = { "The Violet Hold is Dalaran’s magical prison. During the Nexus War, the blue dragonflight opens portals inside the jail and attempts to overwhelm its defenders.", "Аметистовая крепость — магическая тюрьма Даларана. Во время Войны Нексуса синяя стая открывает в ней порталы и пытается одолеть защитников." },
        bosses = {
            ["Erekem"] = { "Erekem is an arakkoa held beneath Dalaran. The assault gives him and his guards a chance to leave their cell.", "Эрекем — араккоа, заключённый в тюрьме Даларана. Во время нападения он и его охрана получают шанс выбраться из камеры." },
            ["Moragg"] = { "Moragg is a monstrous floating eye locked in the Violet Hold. The blue dragonflight’s raid gives the prisoner a chance to turn on his jailers.", "Морагг — чудовищный летающий глаз, запертый в Аметистовой крепости. Нападение синей стаи даёт заключённому возможность обрушиться на тюремщиков." },
            ["Lavanthor"] = { "Lavanthor is a core hound imprisoned far from the volcanic depths where such beasts usually dwell. His cell opens during the attack on Dalaran’s prison.", "Лавантор — гончая Недр, запертая вдали от привычных таким зверям вулканических глубин. Его камера открывается во время нападения на тюрьму Даларана." },
            ["Ichoron"] = { "Ichoron is a water elemental imprisoned in the Violet Hold. When released, it can break apart into globules and gather its form again.", "Ихорон — элементаль воды, заточённый в Аметистовой крепости. На свободе он распадается на капли и вновь собирает из них своё тело." },
            ["Xevozz"] = { "Xevozz is an ethereal among Dalaran’s prisoners. Outside his cell he summons arcane spheres to strike back at the defenders.", "Ксевозз — эфириал, заключённый в Даларане. Вырвавшись из камеры, он обращает против защитников магические сферы." },
            ["Zuramat the Obliterator"] = { "Zuramat is a powerful creature of the Void held beneath Dalaran. The assault allows him to call other beings out of the darkness.", "Зурамат — могущественное существо Бездны, заточённое под Далараном. Во время нападения он призывает других тварей из тьмы." },
            ["Cyanigosa"] = { "Cyanigosa leads the final strike on the Violet Hold. She arrives in service of Malygos to finish the attack begun by the portal invaders.", "Синигоса возглавляет последний удар по Аметистовой крепости. Она служит Малигосу и приходит завершить нападение, начатое захватчиками из порталов." },
        },
    },
    GD = {
        instance = { "Gundrak is the temple-city of the Drakkari. Driven to desperation by the Scourge, the trolls drew power from their own loa to fight for survival.", "Гундрак — храмовый город драккари. Отчаявшись под натиском Плети, тролли обратили силу собственных лоа на борьбу за выживание." },
        bosses = {
            ["Slad'ran"] = { "Slad’ran serves as Gundrak’s serpent high priest. Snakes gather around his shrine, where he wields the power of the serpent loa.", "Слад’ран — верховный жрец змей в Гундраке. Возле его святилища собираются змеи, а сам он владеет силой змеиного лоа." },
            ["Drakkari Colossus"] = { "A living elemental dwells inside this Drakkari stone colossus. The guardian can shed its masonry shell and fight as a mass of living mojo.", "Внутри каменного колосса драккари обитает живой элементаль. Страж способен покинуть оболочку и сражаться в облике сгустка живого моджо." },
            ["Moorabi"] = { "Moorabi is a priest of the mammoth loa Mam’toth. He channels that power to assume the form of a mammoth within Gundrak.", "Мураби — жрец лоа мамонтов Мам’тота. В залах Гундрака он обращает эту силу на себя, принимая облик мамонта." },
            ["Eck the Ferocious"] = { "Eck is a savage gorloc hidden away inside Gundrak. His lair lies beyond the temple’s better-known guardians.", "Эк — свирепый горлок, скрывающийся в недрах Гундрака. Его логово находится за залами, где стоят главные стражи храма." },
            ["Gal'darah"] = { "Gal’darah is Gundrak’s high prophet and a priest of Akali. He takes the form of a rhinoceros as he calls upon the loa’s power.", "Гал’дара — верховный пророк Гундрака и жрец Акали. Взывая к силе лоа, он принимает облик носорога." },
        },
    },
    HOS = {
        instance = { "The Halls of Stone are part of the titan complex of Ulduar. Brann Bronzebeard enters the halls to seek records of the titans’ creations and the origins of the dwarves.", "Чертоги Камня входят в комплекс титанов Ульдуар. Бранн Бронзобород ищет здесь записи о творениях титанов и происхождении дворфов." },
        bosses = {
            ["Krystallus"] = { "Krystallus guards the Halls of Stone as a crystalline giant. His presence reflects the titan complex’s ancient work with living stone.", "Кристаллус охраняет Чертоги Камня в облике кристального великана. Он напоминает о древних опытах титанов с живым камнем." },
            ["Maiden of Grief"] = { "The Maiden of Grief is a titan-forged guardian stationed in the Halls of Stone. She confronts intruders who seek the secrets of the complex.", "Дева Скорби — выкованная титанами стражница Чертогов Камня. Она преграждает путь тем, кто ищет тайны комплекса." },
            ["Tribunal of Ages"] = { "The Tribunal is an archive that preserves ancient records. Its defenses awaken while Brann attempts to gain access to the titans’ account of the past.", "Трибунал — архив, хранящий древние записи. Его защитные системы пробуждаются, когда Бранн пытается прочитать записи титанов." },
            ["Sjonnir The Ironshaper"] = { "Sjonnir oversees the work of the Ironshapers. His foundry produces servants of the force that has seized control of Ulduar.", "Сьоннир руководит формовщиками железа. Его литейная создаёт слуг силы, захватившей Ульдуар." },
        },
    },
    HOL = {
        instance = { "These halls house the forges and armies of Loken. The fallen keeper turned the titans’ machinery toward building an army of iron soldiers.", "В Чертогах Молний находятся кузни и войско Локена. Падший хранитель использовал машины титанов для создания армии железных солдат." },
        bosses = {
            ["General Bjarngrim"] = { "Bjarngrim commands Loken’s iron troops. He patrols the approaches to the forges and stands between intruders and his master.", "Бьярнгрим командует железными воинами Локена. Он патрулирует подступы к кузням и защищает своего хозяина от незваных гостей." },
            ["Volkhan"] = { "Volkhan forges constructs for Loken’s army. His workshop is filled with the golems that keep the Iron Watch supplied.", "Волхан куёт создания для армии Локена. В его мастерской стоят големы, которыми пополняется Железный дозор." },
            ["Ionar"] = { "Ionar is an elemental of living lightning within Loken’s halls. The power of the titan complex gives the guardian a place to gather and discharge its energy.", "Ионар — элементаль живой молнии в чертогах Локена. Энергия титанического комплекса питает его и позволяет обрушивать разряды на противников." },
            ["Loken"] = { "Loken was entrusted with guarding Ulduar. Under Yogg-Saron’s influence he betrayed his fellow keepers and set the iron armies against those entering the complex.", "Локену доверили охрану Ульдуара. Под влиянием Йогг-Сарона он предал других хранителей и отправил железные армии против пришедших в комплекс." },
        },
    },
    OC = {
        instance = { "The Oculus rises above the Nexus as a network of suspended platforms. The blue dragonflight uses it to concentrate arcane power during the Nexus War.", "Окулус возвышается над Нексусом, соединяя подвешенные в воздухе платформы. Во время Войны Нексуса синяя стая сосредоточивает здесь магическую энергию." },
        bosses = {
            ["Drakos the Interrogator"] = { "Drakos holds captive drakes at the entrance to the Oculus. Liberating those prisoners lets the adventurers take the fight into the air.", "Дракос держит пленённых драконов у входа в Окулус. Освобождение пленников позволяет героям продолжить бой в воздухе." },
            ["Varos Cloudstrider"] = { "Varos defends the Oculus from its upper platforms. He commands blue drakes and draws on the nearby magical cores.", "Варос защищает Окулус с верхних платформ. Ему подчиняются синие драконы, а силу он черпает из окружающих магических ядер." },
            ["Mage-Lord Urom"] = { "Urom is a mortal mage in the service of the blue dragonflight. He delays his pursuers with summoned creatures before meeting them on his own platform.", "Уром — смертный маг на службе у синей стаи. Он задерживает преследователей призванными существами, прежде чем встретить их на своей платформе." },
            ["Ley-Guardian Eregos"] = { "Eregos is the dragon guarding the highest reaches of the Oculus. He commands its airspace and stands as the final defender of the tower.", "Эрегос — дракон, охраняющий вершину Окулуса. Он властвует над воздухом вокруг башни и остаётся её последним защитником." },
        },
    },
    UP = {
        instance = { "Utgarde Pinnacle crowns the vrykul fortress in Howling Fjord. King Ymiron and his followers hold court there under the protection of the Scourge.", "Вершина Утгард венчает крепость врайкулов в Ревущем фьорде. Здесь правят король Имирон и его приближённые под покровительством Плети." },
        bosses = {
            ["Svala Sorrowgrave"] = { "Svala won the favor of the Lich King. He transforms her into a val’kyr before she confronts the intruders in Utgarde.", "Свала заслужила благосклонность Короля-лича. Перед встречей с незваными гостями Утгарда он превращает её в валькиру." },
            ["Gortok Palehoof"] = { "Gortok is a magnataur held among frozen beasts at Utgarde. He awakens after the other creatures in the trophy hall are roused.", "Горток — магнатавр, заключённый среди замёрзших зверей Утгарда. Он пробуждается после того, как оживают другие обитатели зала трофеев." },
            ["Skadi the Ruthless"] = { "Skadi leads a vrykul defense mounted on the proto-drake Grauf. He patrols the outer passage between Utgarde’s halls and the king’s chambers.", "Скади возглавляет защитников врайкулов верхом на протодраконе Грауфе. Он патрулирует внешний переход между залами Утгарда и покоями короля." },
            ["King Ymiron"] = { "Ymiron is a vrykul king who gave his allegiance to the Lich King. In his hall he invokes the spirits of ancient vrykul rulers.", "Имирон — король врайкулов, присягнувший Королю-личу. В своём зале он взывает к духам древних правителей." },
        },
    },
    COS = {
        instance = { "In the Caverns of Time, adventurers revisit Stratholme during the plague. They help preserve the events that sent Prince Arthas down the road to becoming the Lich King.", "В Пещерах Времени герои возвращаются в Стратхольм в дни чумы. Им предстоит сохранить события, после которых принц Артас встал на путь к превращению в Короля-лича." },
        bosses = {
            ["Meathook"] = { "Meathook is an abomination unleashed in the streets of Stratholme. He joins the waves of undead advancing through the plagued city.", "Мясной Крюк — поганище, выпущенное на улицы Стратхольма. Он идёт вместе с волнами нежити, захватывающей заражённый город." },
            ["Salramm the Fleshcrafter"] = { "Salramm practices the necromancy behind the Scourge’s abominations. He raises more dead within the city as Arthas pursues the source of the outbreak.", "Салрамм владеет некромантией, с помощью которой Плеть создаёт поганищ. Пока Артас ищет источник заразы, он поднимает новых мертвецов прямо в городе." },
            ["Chrono-Lord Epoch"] = { "Epoch is an agent of the Infinite Dragonflight. He interferes with the pursuit through Stratholme to divert history from its course.", "Эпох — посланник стаи Бесконечности. Он вмешивается в погоню по Стратхольму, чтобы изменить ход истории." },
            ["Infinite Corruptor"] = { "The Infinite Corruptor attacks a bronze dragon trapped in Stratholme. Stopping the attack is a separate challenge during the struggle to preserve the timeline.", "Осквернитель из стаи Бесконечности нападает на бронзового дракона, пойманного в Стратхольме. Его можно спасти в ходе отдельного испытания во время защиты временной линии." },
            ["Mal'Ganis"] = { "Mal’Ganis spreads the plague in Stratholme and confronts Arthas there. His taunts draw the prince toward Northrend and the next stage of his downfall.", "Мал’Ганис распространяет чуму в Стратхольме и встречает там Артаса. Его провокации ведут принца в Нордскол и приближают его падение." },
        },
    },
    TC = {
        instance = { "The Argent Crusade stages this trial at the tournament grounds. The contest tests champions before they join the offensive against Icecrown.", "Серебряный Авангард устраивает это испытание на турнирной арене. Состязание проверяет чемпионов перед походом на Цитадель Ледяной Короны." },
        bosses = {
            ["Grand Champions"] = { "These riders represent the rival faction’s capital cities at the Argent Tournament. Their bout begins as a joust and continues after the riders dismount.", "Эти всадники представляют столицы соперничающей фракции на Серебряном турнире. Состязание начинается верхом и продолжается пешим боем." },
            ["Eadric the Pure"] = { "Eadric is a champion of the Argent Crusade. He puts contenders through a trial of skill armed with the power of the Light.", "Эдрик — чемпион Серебряного Авангарда. Он испытывает мастерство претендентов, призывая силу Света." },
            ["Argent Confessor Paletress"] = { "Paletress is a confessor of the Argent Crusade. She tests the champions by making them face a memory of an old enemy.", "Палетресс — исповедница Серебряного Авангарда. Она испытывает чемпионов, заставляя их вновь встретиться с воспоминанием о старом враге." },
            ["The Black Knight"] = { "The Black Knight infiltrates the tournament on behalf of the Scourge. His return turns the Crusade’s exhibition into a fight against an undead champion.", "Чёрный рыцарь проникает на турнир по приказу Плети. С его возвращением показательный бой Авангарда превращается в схватку с чемпионом-мертвецом." },
        },
    },
    FOS = {
        instance = { "The Forge of Souls lies within Icecrown Citadel. The Scourge uses its machinery to harvest and process the souls of the dead.", "Кузня Душ находится внутри Цитадели Ледяной Короны. С помощью её машин Плеть собирает и перерабатывает души погибших." },
        bosses = {
            ["Bronjahm"] = { "Bronjahm tends the Scourge’s machinery in the Forge of Souls. He uses the souls captured in the forge as a source of power.", "Броньям управляет машинами Плети в Кузне Душ. Источником его силы служат захваченные в кузне души." },
            ["Devourer of Souls"] = { "The Devourer is an amalgam of tormented faces and souls. It bars the way deeper into the Frozen Halls.", "Пожиратель состоит из множества измученных лиц и душ. Он преграждает путь в глубины Ледяных залов." },
        },
    },
    POS = {
        instance = { "The Pit of Saron is the Scourge’s mining and labor camp. Prisoners are forced to work there to supply the Lich King with saronite.", "Яма Сарона — шахта и лагерь принудительного труда Плети. Пленников заставляют добывать здесь саронит для Короля-лича." },
        bosses = {
            ["Forgemaster Garfrost"] = { "Garfrost is the Scourge’s giant forgemaster in the Pit of Saron. He uses the ore mined by prisoners to fashion weapons for the Lich King’s troops.", "Гархлад — великан-кузнец Плети в Яме Сарона. Из руды, добытой пленниками, он куёт оружие для войск Короля-лича." },
            ["Ick"] = { "Ick is a large undead beast ridden by the leper gnome Krick. Together they help keep watch over the Scourge’s prisoners.", "Ик — огромный зверь-мертвец, на котором ездит прокажённый гном Крик. Вместе они надзирают за пленниками Плети." },
            ["Scourgelord Tyrannus"] = { "Tyrannus commands the Scourge forces in the pit. He rides the frost wyrm Rimefang and tries to stop the prisoners from escaping.", "Тираннус командует силами Плети в Яме Сарона. Верхом на ледяном змее Инеисте он пытается не дать пленникам бежать." },
        },
    },
    HOR = {
        instance = { "The Frozen Halls lead to the chamber where Frostmourne rests. An attempt to learn the blade’s secrets becomes an escape from the Lich King himself.", "Ледяные залы ведут к покоям, где покоится Ледяная Скорбь. Попытка узнать тайны клинка оборачивается бегством от самого Короля-лича." },
        bosses = {
            ["Falric"] = { "Falric once served Arthas as a human captain. After death he follows the prince as a commander of the Scourge’s spirits.", "Фалрик служил Артасу капитаном ещё при жизни. После смерти он продолжил службу принцу, возглавив духов Плети." },
            ["Marwyn"] = { "Marwyn was another of the officers who followed Arthas north. His fate binds him to the blade and to the master he once served in life.", "Марвин был одним из офицеров, последовавших за Артасом на север. Его судьба связала его с клинком и с тем, кому он служил при жизни." },
            ["Escape from the Lich King"] = { "After the encounter with Frostmourne, the Lich King gives chase through the halls. Allies must clear barriers in time to get the party out of his reach.", "После встречи с Ледяной Скорбью Король-лич начинает погоню по залам. Союзникам нужно пробить преграды, чтобы отряд успел уйти." },
        },
    },
    TBC_RAM = {
        instance = { "Hellfire Ramparts run along the walls of Hellfire Citadel. Fel orcs patrol the fortifications that dominate the road across the peninsula.", "Бастионы Адского Пламени тянутся вдоль стен одноимённой цитадели. Орки Скверны патрулируют укрепления, господствующие над дорогами полуострова." },
        bosses = {
            ["Watchkeeper Gargolmar"] = { "Gargolmar leads guards on the ramparts. His watchers help him hold the citadel’s outer defenses.", "Гарголмар возглавляет стражу на бастионах. Его дозорные помогают удерживать внешние укрепления цитадели." },
            ["Omor the Unscarred"] = { "Omor is a pit lord’s servant stationed among the fel orcs. His demonic hounds hunt alongside him on the ramparts.", "Омор — прислужник повелителя преисподней, поставленный среди орков Скверны. На бастионах ему помогают демонические гончие." },
            ["Vazruden and Nazan"] = { "Vazruden watches the ramparts from the back of his nether drake, Nazan. The rider and his mount defend the fortress from the air and ground.", "Вазруден наблюдает за бастионами верхом на драконе Пустоты Назане. Всадник и его скакун защищают крепость с воздуха и с земли." },
        },
    },
    TBC_BLF = {
        instance = { "The Blood Furnace conceals the experiments behind Hellfire Citadel’s fel orcs. Magtheridon’s blood is kept here as a source of the corruption.", "Кузня Крови скрывает эксперименты, превратившие обитателей Цитадели Адского Пламени в орков Скверны. Для этих опытов здесь используют кровь Магтеридона." },
        bosses = {
            ["The Maker"] = { "The Maker is a fel orc who conducts experiments beneath the citadel. His laboratory exposes how the citadel’s masters turn captives into servants.", "Создатель — орк Скверны, проводящий опыты под цитаделью. Его лаборатория раскрывает, как хозяева крепости обращают пленников в своих слуг." },
            ["Broggok"] = { "Broggok is a floating demon confined behind the furnace’s cells. He emerges into the same chamber where contaminated orcs are kept.", "Броггок — парящий демон, заточённый за камерами Кузни Крови. Он появляется в зале, где держат заражённых орков." },
            ["Keli'dan the Breaker"] = { "Keli’dan is the jailer watching over Magtheridon’s confinement. His channelers help maintain the magic binding the pit lord below.", "Кели’дан — тюремщик, приставленный к Магтеридону. Его заклинатели поддерживают магию, удерживающую повелителя преисподней внизу." },
        },
    },
    TBC_SHH = {
        instance = { "The Shattered Halls are the military heart of Hellfire Citadel. Kargath Bladefist trains his fel orcs there for war across Outland.", "Разрушенные залы — военное сердце Цитадели Адского Пламени. Каргат Острорук готовит здесь орков Скверны к войне в Запределье." },
        bosses = {
            ["Grand Warlock Nethekurse"] = { "Nethekurse is a fel orc warlock who torments captives within the halls. He guards the way from the prison wing into Kargath’s stronghold.", "Некросс — чернокнижник орков Скверны, терзающий пленников в залах. Он сторожит путь из тюремного крыла во владения Каргата." },
            ["Blood Guard Porung"] = { "Porung commands a detachment of fel orc guards. His soldiers block the passage through the archers’ gallery on Heroic difficulty.", "Порунг командует отрядом стражей Скверны. На героической сложности его бойцы преграждают путь через галерею лучников." },
            ["Warbringer O'mrogg"] = { "O’mrogg is a two-headed ogre in Kargath’s service. His two heads quarrel even as he fights to hold the halls.", "О’мрогг — двуглавый огр на службе у Каргата. Его головы спорят даже во время боя за Разрушенные залы." },
            ["Warchief Kargath Bladefist"] = { "Kargath founded the Shattered Hand clan after escaping ogre captivity. In Outland he leads the fel orcs who hold Hellfire Citadel.", "Каргат основал клан Изувеченной Длани после побега из плена огров. В Запределье он возглавляет орков Скверны, занявших Цитадель Адского Пламени." },
        },
    },
    TBC_SLP = {
        instance = { "The naga imprisoned their captives in the Slave Pens beneath Coilfang Reservoir. The prison is part of Lady Vashj’s attempt to control Zangarmarsh’s waters.", "Наги держат пленников в Узилище под Резервуаром Кривого Клыка. Тюрьма служит замыслам леди Вайш, стремящейся подчинить себе воды Зангартопи." },
        bosses = {
            ["Mennu the Betrayer"] = { "Mennu is a Broken draenei serving Lady Vashj’s naga as a taskmaster. His position puts him in charge of captives who might once have been his own people.", "Менну — сломленный дреней, служащий надсмотрщиком у наг леди Вайш. Под его надзором оказались пленники, которых прежде он мог считать своим народом." },
            ["Rokmar the Crackler"] = { "Rokmar is a giant makrura lurking in the flooded pens. He stands between the prisoners’ quarters and the deeper reservoir tunnels.", "Рокмар — огромный макрура, обитающий в затопленной части Узилища. Он преграждает путь из камер пленников в глубинные тоннели Резервуара." },
            ["Quagmirran"] = { "Quagmirran is one of the fungal giants of Zangarmarsh. The great creature has made its lair in the depths of the naga prison.", "Зыбун — один из грибных великанов Зангартопи. Своё логово он устроил в глубине тюрьмы наг." },
            ["Ahune"] = { "Ahune is a frost lord drawn to the Slave Pens during the Midsummer Fire Festival. The event pits his followers against the festival’s flames.", "Ахун — повелитель мороза, появляющийся в Узилище во время Огненного солнцеворота. Его прислужники выступают против пламени праздника." },
        },
    },
    TBC_UBG = {
        instance = { "The Underbog is a fungal cavern beneath Coilfang Reservoir. Its pools and overgrowth shelter the creatures that inhabited Zangarmarsh before the naga expanded below it.", "Нижетопь — грибная пещера под Резервуаром Кривого Клыка. В её водоёмах и зарослях скрываются обитатели Зангартопи, населявшие болота ещё до прихода наг." },
        bosses = {
            ["Hungarfen"] = { "Hungarfen is a towering fungal creature on the first rise of the Underbog. Spores and mushrooms flourish in the chamber it has claimed.", "Топеглад — огромный грибной обитатель Нижетопи, занявший входную площадку. Его владения полны спор и грибов." },
            ["Ghaz'an"] = { "Ghaz’an is a hydra that lurks in the Underbog’s water. Its large pool lies between the fungal terraces and the deeper caverns.", "Газ’ан — гидра, таящаяся в водах Нижетопи. Её водоём разделяет грибные уступы и более глубокие пещеры." },
            ["Swamplord Musel'ek"] = { "Musel’ek is a Broken hunter serving the Coilfang naga. He fights beside Claw, a captured druid forced to remain in bear form.", "Мусел’ек — сломленный охотник на службе у наг Кривого Клыка. Рядом с ним сражается Коготь, пленённый друид, вынужденный оставаться в облике медведя." },
            ["The Black Stalker"] = { "The Black Stalker is a large spore walker deep beneath Zangarmarsh. It watches over a brood in the lowest reaches of the Underbog.", "Чёрная Охотница — крупный спороход из глубин Зангартопи. В нижних пещерах Нижетопи она оберегает выводок." },
        },
    },
    TBC_STV = {
        instance = { "The Steamvault contains pumps that let Lady Vashj’s naga siphon Zangarmarsh’s water. Its machinery links the marsh’s receding waters to the naga stronghold below.", "В Паровом подземелье стоят насосы, которыми наги леди Вайш откачивают воду Зангартопи. Их механизмы объясняют, почему вода из болот уходит во владения наг." },
        bosses = {
            ["Hydromancer Thespia"] = { "Thespia commands the waters near the entrance to the Steamvault. The naga hydromancer guards one of the stations controlling access to Kalithresh.", "Теспия повелевает водой возле входа в Паровое подземелье. Она охраняет одну из станций, управляющих доступом к Калитрешу." },
            ["Mekgineer Steamrigger"] = { "Steamrigger is a mechanist responsible for the reservoir’s pumping equipment. His technicians keep his machinery running deep beneath the marsh.", "Паропуск — механик, отвечающий за насосное оборудование Резервуара. Его техники поддерживают работу машин глубоко под болотами." },
            ["Warlord Kalithresh"] = { "Kalithresh commands the Steamvault in Lady Vashj’s name. Tanks filled with naga distillate sustain the forces under his command.", "Калитреш управляет Паровым подземельем от имени леди Вайш. Его отряды используют силу, которую наги хранят в ёмкостях с дистиллятом." },
        },
    },
    TBC_MAT = {
        instance = { "The Mana-Tombs occupy an ancient wing of Auchindoun. Ethereal scavengers established a foothold there and strip the burial halls of any valuables they can find.", "Гробницы Маны занимают древнее крыло Аукиндона. Здесь закрепились эфириалы, собирающие любые ценности в погребальных залах." },
        bosses = {
            ["Pandemonius"] = { "Pandemonius is a powerful void creature roaming the Mana-Tombs. He stands at the threshold of the territory held by Shaffar’s ethereals.", "Пандемоний — могущественное существо Бездны, бродящее по Гробницам Маны. Он встречает пришедших у границы владений эфириалов Шаффара." },
            ["Tavarok"] = { "Tavarok is a crystalline giant holding one of the tombs’ deeper chambers. The passage beyond his lair leads farther into Shaffar’s domain.", "Таварок — кристальный великан, занявший один из внутренних залов гробниц. Проход за его логовом ведёт дальше во владения Шаффара." },
            ["Yor"] = { "Yor is a void hound associated with Nexus-Prince Shaffar. On Heroic difficulty the Eye of Haramad gives access to the hound’s chamber.", "Йор — гончая Бездны, связанная с принцем Шаффаром. На героической сложности попасть в её зал позволяет Око Харамада." },
            ["Nexus-Prince Shaffar"] = { "Shaffar leads the ethereals exploiting this part of Auchindoun. His beacons and apprentices protect the chamber at the heart of the Mana-Tombs.", "Шаффар возглавляет эфириалов, присвоивших это крыло Аукиндона. Его маяки и ученики защищают центральный зал Гробниц Маны." },
        },
    },
    TBC_AUC = {
        instance = { "The Auchenai tended the draenei dead in these crypts. After disaster struck Auchindoun, restless spirits and their wardens remained among the tombs.", "Аукенайские жрецы заботились здесь об усопших дренеях. После катастрофы в Аукиндоне среди гробниц остались беспокойные духи и их стражи." },
        bosses = {
            ["Shirrak the Dead Watcher"] = { "Shirrak is a large floating eye that watches the approach to Maladaar. Its presence keeps the crypt’s restless spirits company.", "Ширак — огромный парящий глаз, сторожащий подступы к Маладаару. Вместе с ним вход охраняют неспокойные духи склепа." },
            ["Exarch Maladaar"] = { "Maladaar was an exarch of the Auchenai entrusted with the draenei dead. After the destruction of Auchindoun he began calling on the dead he once protected.", "Маладаар был экзархом аукенайских жрецов, которым доверили покой умерших дренеев. После разрушения Аукиндона он стал взывать к тем, кого прежде оберегал." },
        },
    },
    TBC_SEH = {
        instance = { "An arakkoa sect occupies the Sethekk Halls within Auchindoun. Its secluded chambers contain shrines and relics tied to the raven god Anzu and the old arakkoa traditions.", "Секта араккоа заняла Сетеккские залы Аукиндона. В укромных покоях остались святилища и реликвии, связанные с богом-вороном Анзу и древними обычаями араккоа." },
        bosses = {
            ["Darkweaver Syth"] = { "Syth is an arakkoa darkweaver who stands guard over the Sethekk. He calls on elementals while defending their halls.", "Сит — тёмный маг араккоа, охраняющий сетекков. Защищая их залы, он призывает элементалей." },
            ["Anzu"] = { "Anzu is an ancient raven deity of the arakkoa. He can be summoned in the Sethekk Halls on Heroic difficulty.", "Анзу — древнее воронье божество араккоа. На героической сложности его можно призвать в Сетеккских залах." },
            ["Talon King Ikiss"] = { "Ikiss rules the Sethekk as their Talon King. He uses arcane magic to guard the chambers claimed by his followers.", "Икисс правит сетекками как их Король воронов. Покои, захваченные его последователями, он защищает тайной магией." },
        },
    },
    TBC_SLA = {
        instance = { "The Shadow Labyrinth lies in the southern wing of Auchindoun. The Shadow Council’s Cabal summoned the elemental Murmur there, with disastrous consequences for the necropolis.", "Тёмный лабиринт занимает южное крыло Аукиндона. Здесь сектанты Совета Теней призвали элементаля Бормотуна, что обернулось катастрофой для некрополя." },
        bosses = {
            ["Ambassador Hellmaw"] = { "Hellmaw is a felguard held by the Cabal’s banishers. When their magic ends, the demon turns on those entering the labyrinth.", "Посол Гиблочрев — страж Скверны, которого удерживают заклинатели секты. Когда их чары спадают, демон бросается на вошедших в лабиринт." },
            ["Blackheart the Inciter"] = { "Blackheart is an ogre serving the Cabal. His control over the minds of his enemies turns companions against one another.", "Воронограй — огр на службе у секты. Он захватывает разум врагов и заставляет товарищей нападать друг на друга." },
            ["Grandmaster Vorpil"] = { "Vorpil leads the Cabal’s summoners in the labyrinth. His portal magic opens paths for creatures of the Void.", "Ворпил возглавляет призывателей секты в лабиринте. Через открытые им порталы сюда приходят существа Бездны." },
            ["Murmur"] = { "Murmur is an elemental force bound to sound. Its summoning devastated Auchindoun and left it within the broken halls.", "Бормотун — элементаль, чья сила связана со звуком. Его призыв опустошил Аукиндон, а сам он остался в разрушенных залах." },
        },
    },
    TBC_OHB = {
        instance = { "The Caverns of Time lead to the Hillsbrad of Thrall’s youth. Adventurers free him from Durnholde to preserve the events that allowed him to lead the orcs.", "Пещеры Времени ведут в Хилсбрад времён юности Тралла. Герои освобождают его из Дарнхольда, чтобы сохранить события, позволившие ему возглавить орков." },
        bosses = {
            ["Lieutenant Drake"] = { "Drake is an officer in the forces guarding Durnholde. He confronts the party as disturbances in the internment camp draw the guards away.", "Дрейк — офицер гарнизона Дарнхольда. Он встречает отряд, когда беспорядки в лагере для военнопленных отвлекают стражу." },
            ["Captain Skarloc"] = { "Skarloc is a captain at Durnholde. He and his soldiers intercept Thrall after the escape from the keep.", "Скарлок — капитан гарнизона Дарнхольда. Он со своими солдатами перехватывает Тралла после побега из крепости." },
            ["Epoch Hunter"] = { "The Epoch Hunter belongs to the Infinite Dragonflight. He attempts to stop Thrall’s escape and thus change the history of the Horde.", "Охотник Вечности принадлежит к стае Бесконечности. Он пытается сорвать побег Тралла и тем самым изменить историю Орды." },
        },
    },
    TBC_BMR = {
        instance = { "The Black Morass takes adventurers back to the opening of the Dark Portal. The Infinite Dragonflight attacks Medivh to prevent the event from taking place.", "Чёрные топи возвращают героев к открытию Тёмного портала. Стая Бесконечности нападает на Медива, чтобы сорвать это событие." },
        bosses = {
            ["Chrono Lord Deja"] = { "Deja leads an early assault through the temporal rifts. His orders are to breach Medivh’s defenses before the portal opens.", "Дежа ведёт одну из первых атак из временных разломов. Его задача — прорвать оборону Медива до открытия портала." },
            ["Temporus"] = { "Temporus joins the Infinite Dragonflight’s attack after the first assault fails. He tries to finish the work begun by Deja’s forces.", "Темпорус присоединяется к нападению стаи Бесконечности после провала первой атаки. Он пытается завершить то, что начали силы Дежи." },
            ["Aeonus"] = { "Aeonus is the final commander sent against Medivh in the Black Morass. Defeating him gives the guardian time to complete the spell that opens the portal.", "Эонус — последний командир, посланный против Медива в Чёрные топи. После его поражения у Хранителя остаётся время завершить заклинание открытия портала." },
        },
    },
    TBC_MEC = {
        instance = { "The Mechanar is the production wing of Tempest Keep. Kael’thas’s followers use its machinery to exploit the energy flowing through the fortress.", "Механар — производственное крыло Крепости Бурь. Сторонники Кель’таса используют его машины, чтобы распоряжаться энергией крепости." },
        bosses = {
            ["Gatewatcher Gyro-Kill"] = { "Gyro-Kill is a mechanical gatewatcher in the Mechanar. He holds one part of the key to the Cache of the Legion.", "Механическая Клешня — механический привратник Механара. У него хранится одна часть ключа от тайника Легиона." },
            ["Gatewatcher Iron-Hand"] = { "Iron-Hand is the other gatewatcher on the production floor. Like Gyro-Kill, he carries part of the key to the cache.", "Стальная Рука — второй привратник производственного крыла. Как и Механическая Клешня, он хранит часть ключа от тайника." },
            ["Mechano-Lord Capacitus"] = { "Capacitus is a mechanical guardian within the Mechanar. The energy of the production wing powers the charges he uses against intruders.", "Конденсарон — механический страж Механара. Энергия производственного крыла питает заряды, которые он использует против незваных гостей." },
            ["Nethermancer Sepethrea"] = { "Sepethrea is a blood elf nethermancer serving Kael’thas. She calls on fire elementals to defend the upper level of the Mechanar.", "Сепетрея — эльфийка крови на службе у Кель’таса, владеющая магией Пустоты. Для защиты верхнего этажа Механара она призывает огненных элементалей." },
            ["Pathaleon the Calculator"] = { "Pathaleon oversees work in the Mechanar for Kael’thas. Adventurers confront him after passing the defenders of the production wing.", "Паталеон следит за работами в Механаре по поручению Кель’таса. Герои встречают его, миновав защитников производственного крыла." },
        },
    },
    TBC_BOT = {
        instance = { "The Botanica was built aboard Tempest Keep as a place to study plant life. Kael’thas’s researchers seized it and pushed its specimens beyond their natural limits.", "Ботаника создавалась на борту Крепости Бурь для изучения растений. Исследователи Кель’таса захватили её и изменили обитателей оранжереи за пределами их естественных возможностей." },
        bosses = {
            ["Commander Sarannis"] = { "Sarannis commands the blood elf troops guarding the Botanica. Her forces protect the entrance to the experiments inside.", "Сараннис командует эльфами крови, охраняющими Ботанику. Её отряд защищает вход в крыло, где идут эксперименты." },
            ["High Botanist Freywinn"] = { "Freywinn leads the Botanica’s research into altered plant life. His experiments put the growth in his laboratory under his command.", "Фрейвин возглавляет исследования изменённых растений в Ботанике. Опыты позволили ему подчинить себе поросль в лаборатории." },
            ["Thorngrin the Tender"] = { "Thorngrin is a satyr dwelling among the Botanica’s specimens. He practices dark magic within the enclosure he has claimed.", "Скалезуб — сатир, поселившийся среди образцов Ботаники. В захваченном им отсеке он практикует тёмную магию." },
            ["Laj"] = { "Laj is a plant creature transformed through experimentation. Its changing forms reflect the forces unleashed on it in the Botanica.", "Ладж — растительное существо, изменённое экспериментами. Его меняющиеся облики отражают действие сил, применённых к нему в Ботанике." },
            ["Warp Splinter"] = { "Warp Splinter is a treant found at the far end of the Botanica. Its saplings gather in the enclosure overtaken by its growth.", "Узлодревень — древень в дальнем крыле Ботаники. В отсеке, захваченном его корнями, собираются порождённые им саженцы." },
        },
    },
    TBC_ARC = {
        instance = { "The Arcatraz was Tempest Keep’s prison for dangerous creatures. Its cells hold demons and other beings whose release threatens everyone still inside.", "Аркатрац служил тюрьмой Крепости Бурь для опаснейших существ. Освобождение демонов и других обитателей камер угрожает всем, кто остался внутри." },
        bosses = {
            ["Zereketh the Unbound"] = { "Zereketh is a creature of the Void held within the Arcatraz. He confronts intruders in the first part of the prison.", "Зерекет — существо Бездны, заключённое в Аркатраце. Он бросается на незваных гостей в начальной части тюрьмы." },
            ["Dalliah the Doomsayer"] = { "Dalliah is a shivarra imprisoned in Tempest Keep. She shares the prison wing with Soccothrates, whose company she openly despises.", "Даллия — шиварра, заточённая в Крепости Бурь. Она делит тюремное крыло с Соккоратом и открыто презирает своего соседа." },
            ["Wrath-Scryer Soccothrates"] = { "Soccothrates is a wrathguard kept near Dalliah in the Arcatraz. The exchange between the pair shows how little affection exists between the prisoners.", "Соккорат — демон-гневостраж, которого держат по соседству с Даллией. Их перепалка ясно показывает, насколько мало симпатии между пленниками." },
            ["Harbinger Skyriss"] = { "Skyriss is a qiraji prisoner with the power to subvert minds. He dominates Warden Mellichar and orchestrates the release of the other prisoners.", "Скайрисс — заключённый кираж, способный подчинять чужой разум. Он берёт под контроль надзирателя Мелличара и устраивает освобождение других пленников." },
        },
    },
    TBC_MGT = {
        instance = { "Magisters’ Terrace stands on the Isle of Quel’Danas across from the Sunwell. Kael’thas returned there after his defeat in Tempest Keep to continue serving the Legion.", "Терраса Магистров находится на острове Кель’Данас рядом с Солнечным Колодцем. После поражения в Крепости Бурь сюда вернулся Кель’тас, продолжив служить Легиону." },
        bosses = {
            ["Selin Fireheart"] = { "Selin is a blood elf magister loyal to Kael’thas. The fel crystals in his hall feed the power he wields against intruders.", "Селин — магистр эльфов крови, верный Кель’тасу. Кристаллы Скверны в его зале питают силу, которую он обрушивает на незваных гостей." },
            ["Vexallus"] = { "Vexallus is a manifestation of arcane energy in the Terrace. The creature embodies the volatile magic concentrated in the magisters’ chambers.", "Вексалиус — воплощение тайной энергии на Террасе. В нём обрела форму нестабильная магия, скопившаяся в залах магистров." },
            ["Priestess Delrissa"] = { "Delrissa is a shivarra priestess serving the Legion. She leads an entourage of fighters chosen to protect Kael’thas’s refuge.", "Делрисса — жрица-шиварра на службе у Легиона. Она возглавляет отряд бойцов, приставленных охранять убежище Кель’таса." },
            ["Kael'thas Sunstrider"] = { "Kael’thas survived his defeat in Tempest Keep and returned to Quel’Danas. He stands against the adventurers again as the Legion’s plans for the Sunwell unfold.", "Кель’тас пережил поражение в Крепости Бурь и вернулся на Кель’Данас. Он вновь сражается с героями, пока Легион осуществляет свой замысел у Солнечного Колодца." },
        },
    },
}

for _, instance in ipairs(AdventureGuide.dungeons) do
    local entry = lore[instance.key]
    if entry then
        instance.lore, instance.loreRU = unpack(entry.instance)
        for _, boss in ipairs(instance.bosses) do
            local summary = entry.bosses[boss.name]
            if summary then boss.lore, boss.loreRU = unpack(summary) end
        end
    end
end

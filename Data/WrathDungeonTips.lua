-- Original role notes checked against the Icy Veins Wrath Classic dungeon guides.
local notes = {
    UK = {
        ["Prince Keleseth"] = {
            { "DPS", "Break the Frost Tomb as soon as it traps a party member. Kill the skeletons when they gather.", "Сразу разбивайте ледяную гробницу, в которую попал союзник. Убивайте скелетов, когда они соберутся вместе." },
        },
        ["Skarvald and Dalronn"] = {
            { "TANK", "Keep both enemies in range. The first to die leaves behind an untargetable spirit that keeps attacking, so finish the survivor quickly.", "Держите обоих противников рядом. После смерти первого остаётся неуязвимый дух, который продолжает атаковать. Быстро добейте второго." },
        },
        ["Ingvar the Plunderer"] = {
            { "TANK", "Face Ingvar away from the party. Step out of the frontal smash in both phases and avoid the spinning axe in the second phase.", "Разворачивайте Ингвара от группы. В обеих фазах уходите из-под удара перед боссом, во второй обходите вращающийся топор." },
            { "HEALER", "After Ingvar is raised, watch the tank for the curse that punishes healing. Be ready to remove it if your class can dispel curses.", "После воскрешения Ингвара следите за проклятием, которое наказывает за лечение танка. Снимайте его, если ваш класс умеет рассеивать проклятия." },
        },
    },
    NX = {
        ["Faction Commander"] = {
            { "PARTY", "Fight away from the nearby packs. Move out of Whirlwind and keep space to recover when the commander fears nearby players.", "Сражайтесь вдали от соседних групп противников. Уходите от вихря и оставляйте место для отхода, если командир наложит страх." },
        },
        ["Grand Magus Telestra"] = {
            { "DPS", "When Telestra splits, interrupt or control her copies. Focus them down one at a time.", "Когда Телестра разделится, прерывайте и контролируйте её копии. Убивайте их по очереди." },
        },
        ["Anomalus"] = {
            { "DPS", "Switch to the active rift when Anomalus shields himself, then return to the boss as soon as he is vulnerable.", "Когда Аномалус закрывается щитом, переключайтесь на активный разлом. Возвращайтесь к боссу, как только он станет уязвим." },
        },
        ["Ormorok the Tree-Shaper"] = {
            { "PARTY", "Step away from the crystal spike lines. Casters should stop direct spells while Spell Reflection is active.", "Выходите с линий кристальных шипов. Заклинателям следует прекратить прямые атаки, пока действует отражение заклинаний." },
        },
        ["Keristrasza"] = {
            { "PARTY", "Keep moving or jumping to reset Intense Cold. Stay off her front and tail.", "Двигайтесь или прыгайте, чтобы сбрасывать стаки сильного холода. Держитесь сбоку от головы и хвоста." },
            { "HEALER", "Remove movement effects when possible so trapped players can keep moving.", "Снимайте эффекты обездвиживания, чтобы союзники могли продолжать двигаться." },
        },
    },
    AN = {
        ["Krik'thir the Gatewatcher"] = {
            { "TANK", "Pick up the watchers and their allies together when safe. Bring newly spawned creatures into the group’s cleave.", "Когда позволяет обстановка, собирайте дозорных и их союзников вместе. Подводите новых противников под массовый урон группы." },
        },
        ["Hadronox"] = {
            { "PARTY", "Step out of poison and recover quickly after a web pull. Once fighting Hadronox, keep extra adds from dying near it while affected by Leech Poison.", "Выходите из яда и быстро рассредоточивайтесь после притягивания паутиной. Если на противниках действует вытягивающий яд, следите, чтобы они не погибали рядом с Хадроноксом." },
        },
        ["Anub'arak"] = {
            { "TANK", "Turn Anub’arak away and step out of Pound. Pick up the adds during each burrow.", "Отворачивайте Ануб’арака от группы и выходите из-под мощного удара. Когда босс зарывается, собирайте появляющихся противников." },
            { "PARTY", "Watch for disturbances on the floor during the burrow phase and evade the impale.", "Во время подземной фазы следите за отметками на полу и уходите от пронзания." },
        },
    },
    AK = {
        ["Elder Nadox"] = {
            { "DPS", "Kill Ahn’kahar Guardians when they make nearby nerubians immune. Return to Nadox after the protection drops.", "Убивайте ан’кахарских стражей, которые делают ближайших нерубов неуязвимыми. Возвращайтесь к Надоксу, когда защита спадёт." },
        },
        ["Prince Taldaram"] = {
            { "DPS", "Switch to Taldaram immediately when he grabs a party member. Damage him to end the embrace.", "Сразу переключайтесь на Талдарама, когда он хватает союзника. Урон по боссу прервёт объятия." },
            { "HEALER", "Focus healing on the grabbed player. Move away from the flame spheres.", "Лечите схваченного союзника и отходите от огненных сфер." },
        },
        ["Jedoga Shadowseeker"] = {
            { "DPS", "When Jedoga rises, kill the volunteer before it reaches her. Move out of her close-range attacks.", "Когда Джедога взлетает, убейте добровольца, прежде чем он доберётся до неё. Отходите от её атак в ближнем бою." },
        },
        ["Amanitar"] = {
            { "PARTY", "Use healthy mushrooms to remove the shrinking effect. Stay away from poisonous mushrooms.", "Уничтожайте здоровые грибы, чтобы снять уменьшение. Держитесь подальше от ядовитых грибов." },
        },
        ["Herald Volazj"] = {
            { "PARTY", "During Insanity, defeat the hostile copies of your allies so you can help players who are still in their visions.", "Во время безумия уничтожьте враждебные копии союзников. После этого помогите игрокам, которые ещё остались в своих видениях." },
        },
    },
    DTK = {
        ["Trollgore"] = {
            { "PARTY", "Move away from corpses before they explode. The pressure on the tank grows as Trollgore gains stacks of Consume.", "Отходите от трупов, пока они не взорвались. По мере накопления стаков поглощения нагрузка на танка растёт." },
        },
        ["Novos the Summoner"] = {
            { "DPS", "Use the stairs to intercept the undead waves and kill the Crystal Handlers to drop Novos’s barrier.", "Перехватывайте волны нежити на лестнице и убивайте повелителей кристаллов, чтобы снять барьер Новоса." },
        },
        ["King Dred"] = {
            { "HEALER", "Bring the target of Grievous Bite to full health to clear the bleed. Keep the tank topped off after armor-reducing attacks.", "Восстановите здоровье цели жуткого укуса до максимума, чтобы убрать кровотечение. После снижения брони поддерживайте здоровье танка." },
        },
        ["The Prophet Tharon'ja"] = {
            { "PARTY", "When transformed, use the skeleton abilities on your temporary bar. Taunt or use defensive abilities if the boss turns toward a vulnerable party member.", "После превращения используйте способности скелетов на временной панели. Если босс повернулся к уязвимому союзнику, применяйте провокацию или защиту." },
        },
    },
    VH = {
        ["Erekem"] = {
            { "DPS", "Interrupt healing and focus Erekem ahead of his guards. Killing his guards first makes him more dangerous.", "Прерывайте лечение и первым убивайте Эрекема. Если сперва убить охрану, сам босс станет опаснее." },
        },
        ["Moragg"] = {
            { "HEALER", "Watch the player linked by Optic Link. Keep healing the link target as its damage ramps up.", "Следите за союзником под оптической связью. По мере нарастания урона уделяйте ему больше лечения." },
        },
        ["Lavanthor"] = {
            { "TANK", "Face Lavanthor away from the party and move out of the pools of fire.", "Отворачивайте Лавантора от группы и выводите его из огненных луж." },
        },
        ["Ichoron"] = {
            { "DPS", "When Ichoron scatters, kill globules before they reach it. The prison’s defense crystals can help clear them.", "Когда Ихорон распадается, убивайте капли, прежде чем они вернутся к нему. Защитные кристаллы тюрьмы помогают уничтожить капли." },
        },
        ["Xevozz"] = {
            { "TANK", "Keep Xevozz moving around the upper walkway so the pursuing spheres cannot reach him or surround the party.", "Ведите Ксевозза по верхнему проходу, чтобы преследующие сферы не догнали его и не окружили группу." },
        },
        ["Zuramat the Obliterator"] = {
            { "PARTY", "Players affected by Void Shift can see and kill the sentries. Handle them promptly to reduce group damage.", "Игроки под сдвигом в Бездну видят дозорных и могут их убивать. Уничтожайте дозорных, чтобы снизить урон по группе." },
        },
        ["Cyanigosa"] = {
            { "TANK", "Keep Cyanigosa facing away from the party. Re-establish threat after Arcane Vacuum pulls everyone in.", "Держите Синигосу мордой от группы. После притягивания всех игроков восстановите угрозу." },
        },
    },
    GD = {
        ["Slad'ran"] = {
            { "PARTY", "Move away before Poison Nova. Free players trapped by snakes as quickly as possible.", "Отходите от ядовитой волны. Как можно быстрее освобождайте союзников, опутанных змеями." },
        },
        ["Drakkari Colossus"] = {
            { "TANK", "Pick up the elemental when it emerges. Move it and the colossus out of the purple pools on the floor.", "Подхватывайте элементаля, когда он выходит из колосса. Выводите обоих из фиолетовых луж." },
        },
        ["Moorabi"] = {
            { "DPS", "Assign an interrupt for Transformation. The cast gets faster as Moorabi loses health, so save a quick interrupt for the final attempts.", "Назначьте игрока, который прерывает превращение. С потерей здоровья Мураби читает заклинание быстрее, поэтому оставьте быстрое прерывание на последние попытки." },
        },
        ["Eck the Ferocious"] = {
            { "TANK", "Keep Eck facing away and pick him back up after he leaps. Use a defensive cooldown if he enrages.", "Разворачивайте Эка от группы и перехватывайте после прыжка. Если он впадает в ярость, используйте защитную способность." },
        },
        ["Gal'darah"] = {
            { "PARTY", "Move out of the troll form’s Whirling Slash. In rhino form, watch for the charge and heal its target.", "Уходите от вихревых ударов в облике тролля. В облике носорога следите за рывком и лечите его цель." },
        },
    },
    HOS = {
        ["Krystallus"] = {
            { "PARTY", "After Ground Slam, spread before Shatter. Move away from players who have already turned to stone.", "После удара по земле рассредоточьтесь до раскалывания. Отходите от союзников, которые уже окаменели." },
        },
        ["Maiden of Grief"] = {
            { "PARTY", "Get out of Storm of Grief. If a player deliberately uses its damage to break Shock of Sorrow, move out again as soon as the stun ends.", "Выходите из бури скорби. Если используете её урон, чтобы снять оглушение, сразу после снятия покидайте зону." },
        },
        ["Tribunal of Ages"] = {
            { "TANK", "Keep the waves off Brann while he works at the archive. Pick up new enemies as they enter the hall.", "Отводите волны противников от Бранна, пока он работает с архивом. Собирайте новых врагов у входа в зал." },
            { "DPS", "Kill the waves quickly and move away from the tribunal’s ground effects.", "Быстро разбирайте волны и уходите из наземных эффектов Трибунала." },
        },
        ["Sjonnir The Ironshaper"] = {
            { "TANK", "Collect incoming adds and keep the boss stable. Move out when Lightning Ring is cast.", "Собирайте подкрепления и держите босса на месте. При кольце молний выходите из зоны поражения." },
        },
    },
    HOL = {
        ["General Bjarngrim"] = {
            { "TANK", "Pull Bjarngrim away from neighboring packs. Face him away from allies and react to his stance changes.", "Отводите Бьярнгрима от соседних групп противников. Разворачивайте его от союзников и следите за сменой стоек." },
        },
        ["Volkhan"] = {
            { "PARTY", "Avoid standing beside brittle constructs when Volkhan shatters them. Move healthy constructs away from the explosive ones if possible.", "Не стойте возле хрупких големов, когда Волхан их разбивает. По возможности отводите целых големов от тех, что вот-вот взорвутся." },
        },
        ["Ionar"] = {
            { "PARTY", "Move away from Ionar’s sparks during Disperse. Return when the sparks converge and the boss reforms.", "Во время рассеивания отбегайте от искр Ионара. Возвращайтесь после того, как искры сойдутся и босс восстановит облик." },
        },
        ["Loken"] = {
            { "PARTY", "Stay close enough to limit damage from Pulsing Shockwave. Step out of Lightning Nova together, then return promptly.", "Держитесь достаточно близко, чтобы снизить урон пульсирующей ударной волны. Вместе выходите от вспышки молний и быстро возвращайтесь." },
        },
    },
    OC = {
        ["Drakos the Interrogator"] = {
            { "PARTY", "Keep moving away from unstable spheres. After Magic Pull, move back out before the spheres catch the group.", "Отходите от нестабильных сфер. После магического притягивания сразу выходите из скопления сфер." },
        },
        ["Varos Cloudstrider"] = {
            { "PARTY", "Move out of the arc between the energizing cores. Give allies space to leave the line of the summoned drake’s attack.", "Выходите из сектора между активируемыми ядрами. Оставляйте союзникам место, чтобы уклониться от атаки призванного дракона." },
        },
        ["Mage-Lord Urom"] = {
            { "PARTY", "At the central platform, use the pillars to break line of sight of Empowered Arcane Explosion.", "На центральной платформе прячьтесь за колоннами от усиленного чародейского взрыва." },
        },
        ["Ley-Guardian Eregos"] = {
            { "PARTY", "During Planar Shift fly away from the anomalies. Keep the drakes in healing range of each other when the boss is attackable.", "Во время фазового сдвига улетайте от аномалий. Когда босс уязвим, держите драконов в пределах радиуса исцеления друг друга." },
        },
    },
    UP = {
        ["Svala Sorrowgrave"] = {
            { "DPS", "When Svala sacrifices a player, kill the channelers before the sword falls. Be ready to switch off the boss immediately.", "Когда Свала приносит игрока в жертву, убейте заклинателей, пока не упал меч. Сразу переключайтесь с босса." },
        },
        ["Gortok Palehoof"] = {
            { "TANK", "Pick up the awakened beasts one by one. Keep their frontal attacks away from the group before Gortok joins the fight.", "Подхватывайте оживающих зверей по одному. Разворачивайте их фронтальные атаки от группы, пока Горток не вступил в бой." },
        },
        ["Skadi the Ruthless"] = {
            { "DPS", "Pick up harpoons from fallen harpooners and fire at Grauf when he is in range. On the ground, get away from Skadi’s Whirlwind.", "Подбирайте гарпуны с убитых гарпунщиков и стреляйте по Грауфу, когда он в радиусе. На земле отбегайте от вихря Скади." },
        },
        ["King Ymiron"] = {
            { "PARTY", "Stop attacks when Bane is active to avoid triggering its group damage. Move away from the floating spirit orb when it approaches.", "Прекращайте атаковать, пока действует «Погибель», чтобы не вызвать урон по группе. Отходите от призрачной сферы." },
        },
    },
    COS = {
        ["Meathook"] = {
            { "HEALER", "Keep the target of Constricting Chains alive while they are stunned. Prepare for the disease pulse that interrupts nearby casts.", "Лечите союзника, оглушённого сковывающими цепями. Учитывайте болезненный импульс, который сбивает чтение заклинаний поблизости." },
        },
        ["Salramm the Fleshcrafter"] = {
            { "PARTY", "Move away from summoned ghouls before they explode. Remove curses if your class can do so.", "Отходите от призванных вурдалаков до взрыва. По возможности снимайте проклятия." },
        },
        ["Chrono-Lord Epoch"] = {
            { "HEALER", "Remove Curse of Exertion from active ability users if possible. Be ready to heal the target of the boss’s rapid attacks.", "По возможности снимайте проклятие изнурения с тех, кто активно применяет способности. Следите за здоровьем цели быстрых атак босса." },
        },
        ["Infinite Corruptor"] = {
            { "PARTY", "Reach the Infinite Corruptor before the Heroic timer expires. Heal through the shadow damage and prioritize bringing the boss down once engaged.", "Успейте добраться до Осквернителя, пока не истёк таймер героического режима. После начала боя лечите урон от тёмной магии и сосредоточьтесь на боссе." },
        },
        ["Mal'Ganis"] = {
            { "TANK", "Face Mal’Ganis away from the party so Carrion Swarm hits as few players as possible.", "Держите Мал’Ганиса лицом от группы, чтобы рой трупных мух поражал как можно меньше игроков." },
        },
    },
    TC = {
        ["Grand Champions"] = {
            { "PARTY", "Keep defensive stacks up during the joust. After dismounting, pick up all three champions and focus their healer if one is present.", "В конной фазе поддерживайте стаки защиты. После спешивания подхватите всех троих чемпионов и первым убейте лекаря, если он есть." },
        },
        ["Eadric the Pure"] = {
            { "PARTY", "Turn away before Radiance finishes. The hammer can be picked up and returned if the group handles the stun and catches it.", "Отворачивайтесь до окончания чтения сияния. Если справиться с оглушением и поймать молот, его можно бросить обратно." },
        },
        ["Argent Confessor Paletress"] = {
            { "DPS", "Interrupt Paletress’s healing. Switch to the summoned memory when her shield activates.", "Прерывайте лечение Палетресс. Когда она закрывается щитом, переключайтесь на призванное воспоминание." },
        },
        ["The Black Knight"] = {
            { "PARTY", "Move away from exploding ghouls in the second phase. Save group healing for the stacking party damage in the final phase.", "Во второй фазе отходите от взрывающихся вурдалаков. Приберегите групповое лечение на нарастающий урон в последней фазе." },
        },
    },
    FOS = {
        ["Bronjahm"] = {
            { "DPS", "Kill corrupted soul fragments before they reach Bronjahm. During Soulstorm, move inside the safe center.", "Убивайте осквернённые осколки душ, не давая им добраться до Броньяма. Во время бури душ переместитесь в безопасный центр." },
        },
        ["Devourer of Souls"] = {
            { "PARTY", "Stop damage during Mirrored Soul and move out of the rotating Wailing Souls beam.", "Прекращайте наносить урон во время отражения души. Уходите из-под вращающегося луча вопящих душ." },
            { "TANK", "Interrupt Phantom Blast whenever possible.", "По возможности прерывайте призрачный удар." },
        },
    },
    POS = {
        ["Forgemaster Garfrost"] = {
            { "PARTY", "Use thrown saronite boulders to break line of sight and let Permafrost stacks expire.", "Прячьтесь за брошенными глыбами саронита, чтобы сбросить стаки вечной мерзлоты." },
        },
        ["Ick"] = {
            { "PARTY", "Kite Ick when he pursues you. Move away during Poison Nova and keep moving through the explosive barrage.", "Если Ик преследует вас, водите его за собой. Отбегайте от ядовитой волны и двигайтесь во время взрывного обстрела." },
        },
        ["Scourgelord Tyrannus"] = {
            { "PARTY", "Stop damage or direct healing when your actions would feed Overlord’s Brand. Move away from Rimefang’s icy patches.", "Если ваши действия усиливают эффект клейма властителя, остановите атаки или прямое лечение. Уходите с ледяных участков Инеиста." },
            { "TANK", "Use a defensive cooldown or kite Tyrannus while Unholy Power is active.", "Пока действует нечестивая сила, используйте защитную способность или водите Тираннуса за собой." },
        },
    },
    HOR = {
        ["Falric"] = {
            { "TANK", "Pick up the incoming spirits immediately and collect ranged enemies using line of sight when needed.", "Сразу собирайте наступающих духов. Заклинателей при необходимости выводите из укрытий, прячась из их поля зрения." },
            { "HEALER", "Prepare for party damage from Defiling Horror and weaker healing as Hopelessness stacks.", "Подготовьтесь к групповому урону оскверняющего ужаса и снижению исцеления по мере накопления безнадёжности." },
        },
        ["Marwyn"] = {
            { "PARTY", "Move out of the wells on the floor and use defensives if Corrupted Flesh leaves you vulnerable.", "Выходите из колодцев на полу и применяйте защитные способности, если осквернённая плоть снизила запас здоровья." },
        },
        ["Escape from the Lich King"] = {
            { "PARTY", "Stay ahead of the Lich King. Clear the undead at each ice wall quickly, then move as soon as your ally opens the path.", "Держитесь впереди Короля-лича. Быстро убивайте нежить у каждой ледяной стены и двигайтесь дальше, как только союзник откроет проход." },
        },
    },
}

local AG = AdventureGuide
local russian = AG.Locale.code == "ruRU"
for _, dungeon in ipairs(AG.dungeons) do
    local encounters = notes[dungeon.key]
    if encounters then
        for _, boss in ipairs(dungeon.bosses) do
            local tips = encounters[boss.name]
            if tips then
                local sections, byRole = {}, {}
                for _, tip in ipairs(tips) do
                    local role = tip[1]
                    local section = byRole[role]
                    if not section then
                        section = { role = role, items = {} }
                        sections[#sections + 1] = section
                        byRole[role] = section
                    end
                    section.items[#section.items + 1] = tip[russian and 3 or 2]
                end
                boss.tips = sections
            end
        end
    end
end

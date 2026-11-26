-- Encounter-specific mechanics. Spell families listed together are difficulty ranks.
-- A heroic spell ID by itself is not proof of a heroic-only mechanic.
local AG = AdventureGuide
local F = {}
AG.AbilityFlags = F

local rules, current = {}, nil
local function Encounter(instance, name)
    local bosses = rules[instance] or {}
    rules[instance] = bosses
    current = {}
    bosses[name] = current
end

-- T = tank responsibility, H = healer responsibility, X = heroic-exclusive.
local function Mark(flags, ...)
    if flags:find("X", 1, true) then current.hasExclusive = true end
    for i = 1, select("#", ...) do current[select(i, ...)] = flags end
end

Encounter("VOA", "Archavon the Stone Watcher")
Mark("T", 58666, 60882) -- Impale
Mark("T", 58663, 60880) -- Stomp

Encounter("VOA", "Emalon the Storm Watcher")
Mark("T", 64218) -- Overcharge

Encounter("VOA", "Koralon the Flame Watcher")
Mark("T", 66725, 68161) -- Meteor Fists
Mark("H", 66665, 67328) -- Burning Breath

Encounter("VOA", "Toravon the Ice Watcher")
Mark("T", 71993) -- Frozen Mallet
Mark("T", 72004, 72098) -- Frostbite
Mark("H", 72034, 72096) -- Whiteout

Encounter("NAXX", "Anub'Rekhan")
Mark("T", 28785, 54021) -- Locust Swarm
Mark("T", 40504) -- Cleave
Mark("T", 56098) -- Acid Spit

Encounter("NAXX", "Grand Widow Faerlina")
Mark("TH", 28798, 54100) -- Frenzy
Mark("H", 28796, 54098) -- Poison Bolt Volley

Encounter("NAXX", "Maexxna")
Mark("T", 28741, 54122) -- Poison Shock
Mark("T", 54123, 54124) -- Frenzy
Mark("H", 28776, 54121) -- Necrotic Poison
Mark("H", 29484, 54125) -- Web Spray

Encounter("NAXX", "Noth the Plaguebringer")
Mark("T", 29208) -- Blink
Mark("T", 15496) -- Cleave
Mark("H", 29213, 54835) -- Curse of the Plaguebringer
Mark("H", 54814) -- Cripple

Encounter("NAXX", "Heigan the Unclean")
Mark("H", 29998, 55011) -- Decrepit Fever

Encounter("NAXX", "Loatheb")
Mark("H", 55593) -- Necrotic Aura
Mark("H", 29865, 55053) -- Deathbloom
Mark("H", 29204, 55052) -- Inevitable Doom

Encounter("NAXX", "Instructor Razuvious")
Mark("T", 55470) -- Unbalancing Strike
Mark("T", 29060) -- Taunt
Mark("T", 29061) -- Bone Barrier
Mark("H", 55550) -- Jagged Knife
Mark("H", 29107, 55543) -- Disrupting Shout

Encounter("NAXX", "Gothik the Harvester")
Mark("T", 27993) -- Stomp
Mark("H", 55604, 55645) -- Death Plague

Encounter("NAXX", "The Four Horsemen")
Mark("T", 28832) -- Mark of Korth'azz
Mark("T", 28834) -- Mark of Rivendare
Mark("T", 28833) -- Mark of Blaumeux
Mark("T", 28835) -- Mark of Zeliek
Mark("T", 28884, 57467) -- Meteor
Mark("H", 28882, 57369) -- Unholy Shadow

Encounter("NAXX", "Patchwerk")
Mark("TH", 41926, 59192) -- Hateful Strike
Mark("TH", 28131) -- Frenzy

Encounter("NAXX", "Grobbulus")
Mark("T", 28240) -- Poison Cloud
Mark("T", 28157, 54364) -- Slime Spray
Mark("H", 28169) -- Mutating Injection

Encounter("NAXX", "Gluth")
Mark("T", 25646) -- Mortal Wound
Mark("T", 29306) -- Infected Wound
Mark("H", 28375) -- Decimate

Encounter("NAXX", "Thaddius")
Mark("T", 28337) -- Magnetic Pull
Mark("TH", 28134, 54529) -- Power Surge

Encounter("NAXX", "Sapphiron")
Mark("T", 19983) -- Cleave
Mark("H", 28531, 55799) -- Frost Aura
Mark("H", 28542, 55665) -- Life Drain

Encounter("NAXX", "Kel'Thuzad")
Mark("T", 28467) -- Mortal Wound
Mark("T", 28470) -- Blood Tap
Mark("H", 27808) -- Frost Blast
Mark("H", 27819) -- Detonate Mana

Encounter("OS", "Sartharion")
Mark("T", 56909) -- Cleave
Mark("TH", 56908, 58956) -- Flame Breath
Mark("T", 57570, 59126) -- Shadow Breath
Mark("T", 60708) -- Fade Armor
Mark("H", 58835) -- Twilight Torment

Encounter("OS", "Tenebron")
Mark("T", 57570, 59126) -- Shadow Breath
Mark("T", 60708) -- Fade Armor

Encounter("OS", "Shadron")
Mark("T", 57570, 59126) -- Shadow Breath

Encounter("OS", "Vesperon")
Mark("T", 57570, 59126) -- Shadow Breath
Mark("H", 57935) -- Twilight Torment

Encounter("EOE", "Malygos")
Mark("T", 56272, 60072) -- Arcane Breath
Mark("H", 56105) -- Vortex
Mark("H", 57090) -- Revivify
Mark("H", 57143) -- Life Burst

Encounter("ULD", "Flame Leviathan")
Mark("T", 62374) -- Pursued
Mark("T", 62376) -- Battering Ram

Encounter("ULD", "Ignis the Furnace Master")
Mark("T", 62546, 63474) -- Scorch
Mark("T", 62343) -- Heat
Mark("T", 62373) -- Molten
Mark("H", 62717, 63477) -- Slag Pot
Mark("H", 62680, 63472) -- Flame Jets

Encounter("ULD", "Razorscale")
Mark("T", 63317, 64021) -- Flame Breath
Mark("T", 64771) -- Fuse Armor
Mark("H", 64016, 64023) -- Flame Buffet

Encounter("ULD", "XT-002 Deconstructor")
Mark("T", 8374) -- Arcing Smash
Mark("H", 62776) -- Tympanic Tantrum

Encounter("ULD", "Assembly of Iron")
Mark("T", 64320) -- Rune of Power
Mark("TH", 61903, 63493) -- Fusion Punch
Mark("TH", 61888, 64637) -- Overwhelming Power
Mark("H", 61890, 63498) -- High Voltage

Encounter("ULD", "Kologarn")
Mark("T", 63356, 64003) -- Overhead Smash
Mark("T", 63355) -- Crunch Armor
Mark("T", 63573, 64006) -- One-Armed Overhead Smash
Mark("T", 63978) -- Stone Nova
Mark("H", 64290, 64292) -- Stone Grip
Mark("H", 63783) -- Shockwave

Encounter("ULD", "Auriaya")
Mark("TH", 64374, 64666) -- Savage Pounce
Mark("TH", 64422, 64688) -- Sonic Screech

Encounter("ULD", "Hodir")
Mark("TH", 62478, 63512) -- Frozen Blows
Mark("H", 62469) -- Freeze

Encounter("ULD", "Thorim")
Mark("TH", 62130) -- Unbalancing Strike
Mark("T", 62317) -- Devastate
Mark("T", 42724) -- Cleave

Encounter("ULD", "Freya")
Mark("T", 62344) -- Fists of Stone
Mark("T", 62354) -- Broken Bones
Mark("H", 62589, 63571) -- Nature's Fury
Mark("H", 62325, 62437, 62859, 62932) -- Ground Tremor

Encounter("ULD", "Mimiron")
Mark("TH", 62997, 64529) -- Plasma Blast
Mark("T", 63689, 64535, 65647) -- Plasma Ball
Mark("T", 64668) -- Magnetic Field
Mark("H", 63666, 65026) -- Napalm Shell
Mark("H", 63677, 64533) -- Heat Wave

Encounter("ULD", "General Vezax")
Mark("T", 62662) -- Surge of Darkness
Mark("H", 62692) -- Aura of Despair
Mark("H", 63322, 63323) -- Saronite Vapors
Mark("H", 63420) -- Profound Darkness

Encounter("ULD", "Yogg-Saron")
Mark("T", 64146) -- Crush
Mark("T", 65294) -- Empowered
Mark("H", 64153) -- Black Plague
Mark("H", 64157) -- Curse of Doom
Mark("H", 64152) -- Draining Poison
Mark("H", 64156) -- Apathy

Encounter("ULD", "Algalon the Observer")
Mark("T", 64412, 64417) -- Phase Punch
Mark("TH", 64395, 64592) -- Quantum Strike
Mark("H", 64122, 65108) -- Black Hole Explosion

Encounter("TOC", "Northrend Beasts")
Mark("TH", 66331, 67477, 67478, 67479) -- Impale
Mark("T", 66824, 67612, 67613, 67614) -- Paralytic Bite
Mark("T", 66879, 67624, 67625, 67626) -- Burning Bite
Mark("T", 66770, 67654, 67655, 67656) -- Ferocious Butt
Mark("H", 66823, 67618, 67619, 67620) -- Paralytic Toxin
Mark("H", 66689, 67650, 67651, 67652) -- Arctic Breath

Encounter("TOC", "Lord Jaraxxus")
Mark("T", 66532, 66963, 66964, 66965) -- Fel Fireball
Mark("T", 66378, 67097, 67098, 67099) -- Shivan Slash
Mark("H", 66237, 67049, 67050, 67051) -- Incinerate Flesh
Mark("H", 66242, 67059, 67060, 67061) -- Burning Inferno
Mark("HX", 67077, 67078) -- Mistress' Kiss

Encounter("TOC", "Faction Champions")
Mark("H", 65812, 68154, 68155, 68156) -- Unstable Affliction
Mark("H", 65926, 68782, 68783, 68784) -- Mortal Strike
Mark("H", 66100, 68026, 68027, 68028) -- Mana Burn
Mark("X", 65547) -- PvP Trinket

Encounter("TOC", "Twin Val’kyr")
Mark("T", 66069, 66075, 67309, 67310, 67311, 67312, 67313, 67314) -- Twin Spike
Mark("T", 65916, 67248, 67249, 67250) -- Power of the Twins
Mark("H", 65767, 67274, 67275, 67276) -- Light Surge
Mark("H", 65769, 67265, 67266, 67267) -- Dark Surge
Mark("H", 66046, 67206, 67207, 67208) -- Light Vortex
Mark("H", 66058, 67182, 67183, 67184) -- Dark Vortex
Mark("HX", 67297, 67298) -- Touch of Light
Mark("HX", 67282, 67283) -- Touch of Darkness

Encounter("TOC", "Anub'arak")
Mark("T", 66012) -- Freezing Slash
Mark("T", 67720) -- Expose Weakness
Mark("T", 66128) -- Spider Frenzy
Mark("TX", 66134) -- Shadow Strike
Mark("H", 66013, 67700, 68509, 68510) -- Penetrating Cold
Mark("H", 66118, 67630, 68646, 68647) -- Leeching Swarm

Encounter("ONY", "Onyxia")
Mark("T", 68868) -- Cleave
Mark("T", 18500, 69293) -- Wing Buffet
Mark("T", 18435, 68970) -- Flame Breath
Mark("H", 18431) -- Bellowing Roar

Encounter("ICC", "Lord Marrowgar")
Mark("T", 69055) -- Bone Slice
Mark("H", 69076) -- Bone Storm

Encounter("ICC", "Lady Deathwhisper")
Mark("T", 71204) -- Touch of Insignificance
Mark("T", 70670) -- Shadow Cleave
Mark("H", 71237) -- Curse of Torpor
Mark("H", 70659) -- Necrotic Strike

Encounter("ICC", "Icecrown Gunship Battle")
Mark("TH", 69638) -- Battle Fury
Mark("T", 15284) -- Cleave
Mark("T", 70309) -- Rending Throw
Mark("TH", 69651) -- Wounding Strike

Encounter("ICC", "Deathbringer Saurfang")
Mark("T", 72408) -- Rune of Blood
Mark("T", 72737) -- Frenzy
Mark("H", 72293) -- Mark of the Fallen Champion
Mark("H", 72385) -- Boiling Blood
Mark("X", 72769) -- Scent of Blood

Encounter("ICC", "Festergut")
Mark("T", 72219) -- Gastric Bloat
Mark("TH", 69165) -- Inhale Blight
Mark("H", 69161) -- Gaseous Blight (2 Inhales)
Mark("H", 69195) -- Pungent Blight
Mark("X", 72297) -- Malleable Goo (from the balcony)

Encounter("ICC", "Rotface")
Mark("T", 69774) -- Sticky Ooze
Mark("T", 69558) -- Unstable Ooze
Mark("T", 69760) -- Radiating Ooze
Mark("H", 69674) -- Mutated Infection
Mark("X", 72272) -- Vile Gas (from the balcony)

Encounter("ICC", "Professor Putricide")
Mark("TH", 72451) -- Mutated Plague
Mark("T", 70311, 70405) -- Mutated Transformation
Mark("T", 70360) -- Eat Ooze
Mark("T", 70539) -- Regurgitated Ooze
Mark("HX", 70911) -- Unbound Plague
Mark("X", 70953) -- Plague Sickness
Mark("X", 70352) -- Ooze Variable
Mark("X", 70353) -- Gas Variable

Encounter("ICC", "Blood Prince Council")
Mark("T", 71822, 71943) -- Shadow Resonance
Mark("T", 71405) -- Shadow Lance
Mark("TH", 71815) -- Empowered Shadow Lance
Mark("H", 71807) -- Glittering Sparks
Mark("X", 72999) -- Shadow Prison

Encounter("ICC", "Blood-Queen Lana'thel")
Mark("TH", 71623) -- Delirious Slash
Mark("T", 70821) -- Blood Mirror
Mark("H", 70986) -- Shroud of Sorrow
Mark("H", 71772) -- Bloodbolt Whirl
Mark("HX", 70995) -- Presence of the Darkfallen

Encounter("ICC", "Valithria Dreamwalker")
Mark("T", 70751) -- Corrosion
Mark("T", 70633) -- Gut Spray
Mark("H", 72482) -- Summon Nightmare Portal
Mark("H", 70873) -- Emerald Vigor
Mark("H", 70588) -- Suppression
Mark("H", 69325) -- Lay Waste
Mark("H", 72963) -- Flesh Rot
Mark("HX", 71941) -- Twisted Nightmares
Mark("H", "Nightmare Clouds") -- Clouds in the dream

Encounter("ICC", "Sindragosa")
Mark("T", 69649) -- Frost Breath
Mark("TH", 70128) -- Mystic Buffet
Mark("T", 19983) -- Cleave
Mark("H", 69762) -- Unchained Magic
Mark("H", 70084) -- Frost Aura

Encounter("ICC", "The Lich King")
Mark("TH", 69409) -- Soul Reaper
Mark("T", 72149) -- Shockwave
Mark("T", 72143) -- Enrage
Mark("T", 69242) -- Soul Shriek
Mark("H", 70541) -- Infest
Mark("H", 70337) -- Necrotic Plague
Mark("H", 68980) -- Harvest Soul
Mark("X", 73539) -- Summon Shadow Trap
Mark("X", 73488) -- Life Siphon
Mark("X", "Wicked Spirits") -- Frostmourne adds

Encounter("RS", "Baltharus the Warborn")
Mark("T", 40504) -- Cleave
Mark("TH", 75125) -- Blade Tempest
Mark("T", 74511) -- Summon Clone

Encounter("RS", "Saviana Ragefire")
Mark("T", 74403, 74404) -- Flame Breath
Mark("T", 78722) -- Enrage
Mark("H", 78723, 78724) -- Fire Nova
Mark("H", 74452) -- Conflagration

Encounter("RS", "General Zarithrian")
Mark("T", 74367) -- Cleave Armor
Mark("T", 74398) -- Summon Flamecaller
Mark("H", 74392, 74393) -- Blast Nova

Encounter("RS", "Halion")
Mark("T", 74524) -- Cleave
Mark("T", 74525, 74526, 74527, 74528) -- Flame Breath
Mark("T", 74806, 75954, 75955, 75956) -- Dark Breath
Mark("T", 74769, 77844, 77845, 77846) -- Twilight Cutter
Mark("TX", 75887) -- Blazing Aura
Mark("TX", 75889) -- Awaken Flames
Mark("H", 74562, 74607) -- Fiery Combustion
Mark("H", 74792, 74799) -- Soul Consumption
Mark("H", 75483, 75484, 75485, 75486) -- Dusk Shroud
Mark("TX", "Living Embers") -- Meteor adds on 25 Heroic

Encounter("UK", "Skarvald and Dalronn")
Mark("T", 48583) -- Stone Strike
Mark("TX", 52611) -- Summon Skeletons

Encounter("UK", "Ingvar the Plunderer")
Mark("T", 42724) -- Cleave
Mark("T", 42669, 59706) -- Smash
Mark("T", 42723) -- Dark Smash
Mark("TH", 42730, 59735) -- Woe Strike
Mark("H", 42708, 59708) -- Staggering Roar
Mark("H", 42729, 59734) -- Dreadful Roar

Encounter("NX", "Faction Commander")
Mark("T", 38619) -- Whirlwind
Mark("H", 19134) -- Frightening Shout

Encounter("NX", "Grand Magus Telestra")
Mark("H", 47765) -- Gravity Well

Encounter("NX", "Anomalus")
Mark("T", 47743) -- Create Rift
Mark("H", 57063) -- Arcane Attraction

Encounter("NX", "Ormorok the Tree-Shaper")
Mark("TH", 48017, 57086) -- Frenzy
Mark("TX", 61564) -- Summon Crystalline Tangler
Mark("X", "Root") -- Crystalline Tangler

Encounter("NX", "Keristrasza")
Mark("T", 48096, 57091) -- Crystalfire Breath
Mark("H", 50997) -- Crystal Chains
Mark("HX", 48179) -- Crystallize

Encounter("AN", "Krik'thir the Gatewatcher")
Mark("TH", 52469, 59364) -- Infected Bite
Mark("H", 52592, 59368) -- Curse of Fatigue

Encounter("AN", "Hadronox")
Mark("T", 53418) -- Pierce Armor
Mark("H", 53030, 59417) -- Leech Poison

Encounter("AN", "Anub'arak")
Mark("T", 53472, 59433) -- Pound
Mark("H", 53467) -- Leeching Swarm

Encounter("AK", "Elder Nadox")
Mark("T", 56153) -- Guardian Aura
Mark("TX", 59465) -- Brood Rage
Mark("H", 56130, 59467) -- Brood Plague

Encounter("AK", "Prince Taldaram")
Mark("H", 55959, 59513) -- Embrace of the Vampyr

Encounter("AK", "Jedoga Shadowseeker")
Mark("TH", 56219) -- Gift of the Herald
Mark("T", 56855) -- Cyclone Strike

Encounter("AK", "Amanitar")
Mark("H", 57088) -- Venom Bolt Volley
Mark("H", 57095) -- Entangling Roots

Encounter("AK", "Herald Volazj")
Mark("H", 57949, 59978) -- Shiver

Encounter("DTK", "Trollgore")
Mark("T", 49639) -- Crush
Mark("TH", 49637) -- Infected Wound

Encounter("DTK", "Novos the Summoner")
Mark("TX", 59910) -- Summon Minions
Mark("H", 50089, 59856) -- Wrath of Misery

Encounter("DTK", "King Dred")
Mark("TH", 48920) -- Grievous Bite
Mark("T", 48873) -- Mangling Slash
Mark("TH", 48878) -- Piercing Slash
Mark("T", 59416) -- Raptor Call

Encounter("DTK", "The Prophet Tharon'ja")
Mark("T", 49613) -- Taunt
Mark("T", 49609) -- Bone Armor
Mark("H", 49617) -- Touch of Life

Encounter("VH", "Erekem")
Mark("TH", 32910) -- Windfury
Mark("T", 51876) -- Stormstrike

Encounter("VH", "Moragg")
Mark("T", 54527) -- Corrosive Saliva
Mark("H", 54396) -- Optic Link
Mark("H", 54417) -- Ray of Suffering

Encounter("VH", "Lavanthor")
Mark("T", 54282, 59469) -- Flame Breath
Mark("HX", 59466) -- Cauterizing Flames

Encounter("VH", "Ichoron")
Mark("T", 54312, 59522) -- Frenzy
Mark("H", 54241, 59521) -- Water Bolt Volley

Encounter("VH", "Xevozz")
Mark("T", 54102, 54137, 54138, 61337, 61338, 61339) -- Summon Ethereal Sphere
Mark("T", 54226, 59485) -- Arcane Buffet

Encounter("VH", "Zuramat the Obliterator")
Mark("H", 54524, 54525, 59745, 59746) -- Shroud of Darkness

Encounter("VH", "Cyanigosa")
Mark("T", 58688, 59281) -- Uncontrollable Energy
Mark("T", 58694) -- Arcane Vacuum
Mark("HX", 59374) -- Mana Destruction

Encounter("GD", "Slad'ran")
Mark("T", 48287, 59840) -- Powerful Bite
Mark("H", 55081, 59842) -- Poison Nova

Encounter("GD", "Drakkari Colossus")
Mark("T", 54719) -- Mighty Blow

Encounter("GD", "Moorabi")
Mark("T", 55102, 59444) -- Determined Gore
Mark("T", 55104) -- Determined Stab
Mark("H", 55106) -- Numbing Shout

Encounter("GD", "Eck the Ferocious")
Mark("T", 55813) -- Eck Bite
Mark("T", 55815) -- Eck Spring
Mark("TH", 55816) -- Eck Berserk

Encounter("GD", "Gal'darah")
Mark("TH", 55276, 59826) -- Puncture
Mark("H", 54956, 59827) -- Impaling Charge

Encounter("HOS", "Krystallus")
Mark("X", 59750) -- Ground Spike

Encounter("HOS", "Maiden of Grief")
Mark("HX", 59723) -- Parting Sorrow

Encounter("HOS", "Sjonnir The Ironshaper")
Mark("T", 50831, 59845) -- Lightning Shield
Mark("TH", 28747) -- Frenzy

Encounter("HOL", "General Bjarngrim")
Mark("T", 15284) -- Cleave
Mark("TH", 16856) -- Mortal Strike
Mark("T", 52029) -- Knock Away

Encounter("HOL", "Volkhan")
Mark("T", 52238) -- Temper

Encounter("HOL", "Ionar")
Mark("H", 52658, 59795) -- Static Overload

Encounter("HOL", "Loken")
Mark("H", 52942, 59837) -- Pulsing Shockwave

Encounter("OC", "Varos Cloudstrider")
Mark("H", 51054, 59371) -- Amplify Magic

Encounter("OC", "Mage-Lord Urom")
Mark("H", 51121, 59376) -- Time Bomb

Encounter("OC", "Ley-Guardian Eregos")
Mark("T", 51170) -- Enraged Assault
Mark("H", 51153, 59382) -- Arcane Volley
Mark("X", 51162) -- Planar Shift
Mark("X", 57959) -- Planar Anomalies

Encounter("UP", "Svala Sorrowgrave")
Mark("H", 48276) -- Ritual of the Sword

Encounter("UP", "Gortok Palehoof")
Mark("T", 48260) -- Arcing Smash
Mark("H", 48261, 59268) -- Impale
Mark("H", 48256, 59267) -- Withering Roar

Encounter("UP", "Skadi the Ruthless")
Mark("T", 50234, 59330) -- Crush
Mark("H", 50255, 59331) -- Poisoned Spear

Encounter("UP", "King Ymiron")
Mark("TH", 48292) -- Dark Slash
Mark("T", 48423, 59304) -- Spirit Strike
Mark("H", 48291, 59300) -- Fetid Rot

Encounter("COS", "Meathook")
Mark("T", 58841) -- Frenzy
Mark("H", 52696, 58823) -- Constricting Chains
Mark("H", 52666, 58824) -- Disease Expulsion

Encounter("COS", "Salramm the Fleshcrafter")
Mark("T", 52708, 52711, 52712) -- Steal Flesh
Mark("HX", 58845) -- Curse of Twisted Flesh

Encounter("COS", "Chrono-Lord Epoch")
Mark("TH", 52771, 58830) -- Wounding Strike
Mark("H", 52772) -- Curse of Exertion
Mark("X", 58848) -- Time Stop

Encounter("COS", "Infinite Corruptor")
Mark("T", 60590) -- Void Strike
Mark("H", 60588) -- Corrupting Blight

Encounter("COS", "Mal'Ganis")
Mark("T", 52720, 58852) -- Carrion Swarm
Mark("H", 52721, 58849) -- Sleep
Mark("H", 52723) -- Vampiric Touch

Encounter("TC", "Grand Champions")
Mark("TH", 65926, 68782) -- Mortal Strike

Encounter("TC", "Eadric the Pure")
Mark("H", 66940) -- Hammer of Justice
Mark("H", 66867) -- Hammer of the Righteous

Encounter("TC", "Argent Confessor Paletress")
Mark("H", 66538, 67676) -- Holy Fire

Encounter("TC", "The Black Knight")
Mark("T", 67725, 67883) -- Obliterate
Mark("T", 67761, 67874) -- Army of the Dead
Mark("H", 67808, 67875) -- Death's Bite
Mark("H", 67823, 67882) -- Marked For Death

Encounter("FOS", "Devourer of Souls")
Mark("T", 68982) -- Phantom Blast
Mark("H", 69051) -- Mirrored Soul

Encounter("POS", "Forgemaster Garfrost")
Mark("T", 68785) -- Forge Frostborn Mace
Mark("T", 68778) -- Chilling Wave
Mark("H", 68786) -- Permafrost
Mark("H", 70381) -- Deep Freeze

Encounter("POS", "Ick")
Mark("H", 69581) -- Pustulant Flesh

Encounter("POS", "Scourgelord Tyrannus")
Mark("T", 69155) -- Forceful Smash
Mark("T", 69167) -- Unholy Power
Mark("H", 69172) -- Overlord's Brand

Encounter("HOR", "Falric")
Mark("T", 72422) -- Quivering Strike
Mark("H", 72395) -- Hopelessness
Mark("H", 72426) -- Impending Despair
Mark("H", 72435) -- Defiling Horror

Encounter("HOR", "Marwyn")
Mark("T", 72360) -- Obliterate
Mark("H", 72368) -- Shared Suffering
Mark("H", 72363) -- Corrupted Flesh

local function EncounterRules(raid, boss)
    local group = rules[raid.key]
    return group and group[boss.name]
end

function F.HeroicOnly(raid, boss, ability)
    if ability.heroicOnly then return true end
    if boss.onlyDifficulty and boss.onlyDifficulty:sub(-1) == "H" and ability[3] then return true end
    local group = EncounterRules(raid, boss)
    local flags = group and group[ability[3] or ability[1]]
    return flags and flags:find("X", 1, true) ~= nil or false
end

-- A few dungeon imports use "Spell 12345" for a ranked effect.
-- Match the client's exact localized spell name for role hints in those rows.
local resolvedRoles = {}
local function RankedRoles(group, id)
    local names = resolvedRoles[group]
    if not names then
        names = {}
        for spell, flags in pairs(group) do
            if type(spell) == "number" then
                local name = GetSpellInfo(spell)
                if name then
                    local old = names[name] or ""
                    if flags:find("T", 1, true) and not old:find("T", 1, true) then old = old .. "T" end
                    if flags:find("H", 1, true) and not old:find("H", 1, true) then old = old .. "H" end
                    names[name] = old
                end
            end
        end
        resolvedRoles[group] = names
    end
    local name = GetSpellInfo(id)
    return name and names[name]
end

function F.Get(raid, boss, mode, ability)
    local group = EncounterRules(raid, boss)
    local id = ability[3]
    local flags = group and group[id or ability[1]]
    if not flags and group and id and ability[1]:match("^Spell %d+") then
        flags = RankedRoles(group, id)
    end
    flags = flags or ""
    return mode:sub(-1) == "H" and F.HeroicOnly(raid, boss, ability),
        ability.role == "TANK" or flags:find("T", 1, true) ~= nil,
        ability.role == "HEALER" or flags:find("H", 1, true) ~= nil
end

-- Some imported dungeon lists are shared by both modes. Filter them once for
-- Normal, keeping the original rows and the Heroic list intact. The journal
-- and the search index use the same result, including nested ability paths.
local normalGroups = {}
local function CopyWith(source, key, value)
    local copy = {}
    for k, v in pairs(source) do copy[k] = v end
    copy[key] = value
    return copy
end

local function NormalAbilities(raid, boss, abilities)
    local result
    for i, ability in ipairs(abilities) do
        local kept = ability
        if F.HeroicOnly(raid, boss, ability) then
            kept = nil
        elseif ability.c then
            local children = NormalAbilities(raid, boss, ability.c)
            if children ~= ability.c then kept = CopyWith(ability, "c", #children > 0 and children or nil) end
        end
        if not result and kept ~= ability then
            result = {}
            for j = 1, i - 1 do result[j] = abilities[j] end
        end
        if result and kept then result[#result + 1] = kept end
    end
    return result or abilities
end

function F.Groups(raid, boss, mode)
    if boss.onlyDifficulty and boss.onlyDifficulty ~= mode then return nil end
    local groups = boss.abilities and boss.abilities[mode] or boss.sharedAbilities
    if not groups or mode:sub(-1) == "H" then return groups end
    local tagged = EncounterRules(raid, boss)
    if not tagged or not tagged.hasExclusive then return groups end
    local cached = normalGroups[boss]
    if not cached then cached = {}; normalGroups[boss] = cached end
    if not cached[mode] then
        local result = {}
        for _, group in ipairs(groups) do
            local abilities = NormalAbilities(raid, boss, group.a)
            if #abilities > 0 then
                result[#result + 1] = abilities == group.a and group or CopyWith(group, "a", abilities)
            end
        end
        cached[mode] = result
    end
    return cached[mode]
end

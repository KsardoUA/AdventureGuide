-- Generated from the 'boss info' text files (health and abilities per difficulty).
-- Ability: {name, description, spellID or nil, x = second spellID (optional), c = nested abilities}.
-- Nested abilities are the ones the parent's description links to (spell links in the source).
local AG = AdventureGuide
local B = AG.raids[1].bosses

B[1].health = { ["10N"]="7M", ["10H"]="10.5M", ["25N"]="23.7M", ["25H"]="31.4M" }
B[1].spellIds = { ["Bone Slice"]=69055, ["Coldflame"]=69146, ["Bone Spike Graveyard"]=69057, ["Bone Storm"]=69076 }
B[1].abilities = {
    ["10N"] = {
        {a={
            {"Bone Slice","Inflicts 200% weapon damage split evenly between the target and its 2 nearest allies.",69055},
            {"Coldflame","Inflicts 6,000 Frost damage every 1 second for 3 seconds to anyone caught by the moving line of frost.",69146},
            {"Bone Spike Graveyard","Hurls a spike at a random player, impaling the target on Bone Spikes, inflicting 9,000 direct Physical damage, and additional 10% health every second until the spike is destroyed.",69057},
            {"Bone Storm","Inflicts up to 6,000 Physical damage every 2 seconds to players in the room. Players closer to Marrowgar take more damage. The entire storm lasts 20 seconds.",69076}}},
    },
    ["10H"] = {
        {a={
            {"Bone Slice","Inflicts 200% weapon damage split evenly between the target and its 2 nearest allies.",69055},
            {"Coldflame","Inflicts 9,000 Frost damage every 1 second for 8 seconds to anyone caught by the moving line of frost.",69146},
            {"Bone Spike Graveyard","Hurls a spike at a random player, impaling the target on Bone Spikes, inflicting 9,000 direct Physical damage, and additional 10% health every second until the spike is destroyed.",69057},
            {"Bone Storm","Inflicts up to 12,000 Physical damage every 2 seconds to players in the room. Players closer to Marrowgar take more damage. The entire storm lasts 30 seconds.",69076}}},
    },
    ["25N"] = {
        {a={
            {"Bone Slice","Inflicts 300% weapon damage split evenly between the target and its 2 nearest allies.",69055},
            {"Coldflame","Inflicts 8,000 Frost damage every 1 second for 3 seconds to anyone caught by the moving line of frost.",69146},
            {"Bone Spike Graveyard","Hurls 3 spikes at 3 random players, impaling the targets on Bone Spikes, inflicting 9,000 direct Physical damage, and additional 10% health every second until the spikes are destroyed.",69057},
            {"Bone Storm","Inflicts up to 12,000 Physical damage every 2 seconds to players in the room. Players closer to Marrowgar take more damage. The entire storm lasts 20 seconds.",69076}}},
    },
    ["25H"] = {
        {a={
            {"Bone Slice","Inflicts 300% weapon damage split evenly between the target and its 2 nearest allies.",69055},
            {"Coldflame","Inflicts 11,000 Frost damage every 1 second for 8 seconds to anyone caught by the moving line of frost.",69146},
            {"Bone Spike Graveyard","Hurls 3 spikes at a random players, impaling the targets on Bone Spikes, inflicting 9,000 direct Physical damage, and additional 10% health as damage every 1 second until the spikes are destroyed.",69057},
            {"Bone Storm","Inflicts up to 14,000 Physical damage every 2 seconds to players in the room. Players closer to Marrowgar take more damage. The entire storm lasts 30 seconds.",69076}}},
    },
}

B[2].health = { ["10N"]="3.3M", ["10H"]="6.7M", ["25N"]="13.4M", ["25H"]="26.8M" }
B[2].spellIds = { ["Mana Barrier"]=70842, ["Shadow Bolt"]=71254, ["Death and Decay"]=71001, ["Dark Empowerment"]=70901, ["Frostbolt"]=71420, ["Touch of Insignificance"]=71204, ["Frost Fever"]=67719, ["Shroud of the Occult"]=70768, ["Deathchill Blast"]=70906, ["Deathchill Bolt"]=70594, ["Curse of Torpor"]=71237, ["Dark Martyrdom"]=70903, ["Adherent's Determination"]=71234, ["Necrotic Strike"]=70659, ["Vampiric Might"]=70674, ["Dark Transformation"]=70900, ["Shadow Cleave"]=70670, ["Fanatic's Determination"]=71235, ["Dominate Mind"]=71289 }
B[2].abilities = {
    ["10N"] = {
        {n="Phase 1", a={
            {"Mana Barrier","Absorbs all damage done to Lady Deathwhisper, draining her mana instead.",70842},
            {"Shadow Bolt","Inflicts 7,438 to 9,562 Shadow damage to the current target.",71254},
            {"Death and Decay","Inflicts 4,500 Shadow damage every 1 second to enemies within the area of the spell. The entire spell lasts 10 seconds.",71001},
            {"Dark Empowerment","Empowers a random Adherent or Fanatic, causing them to deal area damage with spells. Also makes the target immune to interrupts.",70901}}},
        {n="Phase 2", a={
            {"Frostbolt","Inflicts 40,950 to 43,050 Frost damage to the current target. Can be interrupted.",71420},
            {"Death and Decay","Inflicts 4,500 Shadow damage every 1 second to enemies within the area of the spell. The entire spell lasts 10 seconds.",71001},
            {"Touch of Insignificance","Reduces the target's threat generation by 20% per application. Stacks up to 5 times.",71204},
            {"Summon Vengeful Shade","Summons a Vengeful Shade from the body of a dead Adherent or Fanatic.",nil},
            {"Vengeful Shade","Pursues a random target.",nil}}},
        {n="Cult Adherents & Reanimated Adherents", a={
            {"Frost Fever","Inflicts 2,375 to 2,625 Frost damage every 3 seconds for 15 seconds, and reduces attack speed by 14%. Disease.",67719},
            {"Shroud of the Occult","Deflects all harmful spells back to their caster. Also prevents cast interrupting. Absorbs 50,000 damage before breaking.",70768},
            {"Deathchill Bolt","Inflicts 6,938 to 8,062 Shadowfrost damage.",70594},
            {"Deathchill Blast","Inflicts 9,250 to 10,750 Shadowfrost damage to all enemies within 10 yards. Cast when Shrouded.",70906},
            {"Curse of Torpor","Increases a player's spell cooldowns by 15 seconds. Applies to instant spells too. Curse.",71237},
            {"Dark Martyrdom","Inflicts 12,000 Shadowstorm damage to players within 15 yards. The Adherent dies in the process and will be Reanimated soon after.",70903},
            {"Adherent's Determination","Grants the Adherent 99% spell damage reduction. Used when Reanimated.",71234}}},
        {n="Cult Fanatics & Reanimated Fanatics", a={
            {"Necrotic Strike","Inflicts 70% weapon damage and applies a debuff Necrotic Strike that absorbs the next 9,000 healing done to the target.",70659},
            {"Vampiric Might","Increases all damage by 25% and heals the Fanatic for 300% of the damage he inflicts.",70674},
            {"Dark Transformation","Increases damage done by the Fanatic by 100%.",70900},
            {"Shadow Cleave","Inflicts 14,250 to 15,750 Shadow damage to enemies in front of the Fanatic.",70670},
            {"Dark Martyrdom","Inflicts 12,000 Shadowstorm damage to players within 15 yards. The Fanatic dies in the process and will be Reanimated soon after.",70903},
            {"Fanatic's Determination","Grants the Fanatic 99% physical damage reduction. Used when Reanimated.",71235}}},
    },
    ["10H"] = {
        {n="Phase 1", a={
            {"Mana Barrier","Absorbs all damage done to Lady Deathwhisper, draining her mana instead.",70842},
            {"Shadow Bolt","Inflicts 9,188 to 11,812 Shadow damage to the current target.",71254},
            {"Death and Decay","Inflicts 4,500 Shadow damage every 1 second to enemies within the area of the spell. The entire spell lasts 10 seconds.",71001},
            {"Dominate Mind","Mind Controls 1 player, increasing their damage by 200% and healing by 500%. Lasts 12 seconds.",71289},
            {"Dark Empowerment","Empowers a random Adherent or Fanatic, causing them to deal area damage with spells. Also makes the target immune to interrupts.",70901}}},
        {n="Phase 2", a={
            {"Frostbolt","Inflicts 44,850 to 47,150 Frost damage to the current target. Can be interrupted.",71420},
            {"Death and Decay","Inflicts 6,000 Shadow damage every 1 second to enemies within the area of the spell. The entire spell lasts 10 seconds.",71001},
            {"Dominate Mind","Mind Controls 1 player, increasing their damage by 200% and healing by 500%. Lasts 12 seconds.",71289},
            {"Touch of Insignificance","Reduces the target's threat generation by 20% per application. Stacks up to 5 times.",71204},
            {"Summon Vengeful Shade","Summons a Vengeful Shade from the body of a dead Adherent or Fanatic.",nil},
            {"Vengeful Shade","Pursues a random target.",nil}}},
        {n="Cult Adherents & Reanimated Adherents", a={
            {"Frost Fever","Inflicts ~2,500 Frost damage every 3 seconds for 15 seconds, and reduces attack speed by 25%. Disease.",67719},
            {"Shroud of the Occult","Deflects all harmful spells back to their caster. Also prevents cast interrupting. Absorbs 50,000 damage before breaking.",70768},
            {"Deathchill Bolt","Inflicts 8,788 to 10,212 Shadowfrost damage.",70594},
            {"Deathchill Blast","Inflicts 11,563 to 13,437 Shadowfrost damage to all enemies within 10 yards. Cast when Shrouded.",70906},
            {"Curse of Torpor","Increases a player's spell cooldowns by 15 seconds. Curse.",71237},
            {"Dark Martyrdom","Inflicts 25,000 Shadowstorm damage to players within 15 yards. The Adherent dies in the process and will be Reanimated soon after.",70903},
            {"Adherent's Determination","Grants the Adherent 99% spell damage reduction. Used when Reanimated.",71234}}},
        {n="Cult Fanatics & Reanimated Fanatics", a={
            {"Necrotic Strike","Inflicts 70% weapon damage and applies a debuff Necrotic Strike that absorbs the next 14,000 healing done to the target.",70659},
            {"Vampiric Might","Increases all damage by 25% and heals the Fanatic for 300% of the damage he inflicts. Cast when Empowered.",70674},
            {"Dark Transformation","Increases damage done by the Fanatic by 100%.",70900},
            {"Shadow Cleave","Inflicts 15,913 to 17,587 Shadow damage to enemies in front of the Fanatic.",70670},
            {"Dark Martyrdom","Inflicts 25,000 Shadowstorm damage to players within 15 yards. The Fanatic dies in the process and will be Reanimated soon after.",70903},
            {"Fanatic's Determination","Grants the Fanatic 99% physical damage reduction. Used when Reanimated.",71235}}},
    },
    ["25N"] = {
        {n="Phase 1", a={
            {"Mana Barrier","Absorbs all damage done to Lady Deathwhisper, draining her mana instead.",70842},
            {"Shadow Bolt","Inflicts 9,188 to 11,812 Shadow damage to the current target.",71254},
            {"Death and Decay","Inflicts 6,000 Shadow damage every 1 second to enemies within the area of the spell. The entire spell lasts 10 seconds.",71001},
            {"Dominate Mind","Mind Controls 1 player, increasing their damage by 200% and healing by 500%. Lasts 12 seconds.",71289},
            {"Dark Empowerment","Empowers a random Adherent or Fanatic, causing them to deal area damage with spells. Also makes the target immune to interrupts.",70901}}},
        {n="Phase 2", a={
            {"Frostbolt","Inflicts 50,700 to 53,330 Frost damage to the current target. Can be interrupted.",71420},
            {"Death and Decay","Inflicts 6,000 Shadow damage every 1 second to enemies within the area of the spell. The entire spell lasts 10 seconds.",71001},
            {"Dominate Mind","Mind Controls 1 player, increasing their damage by 200% and healing by 500%. Lasts 12 seconds.",71289},
            {"Touch of Insignificance","Reduces the target's threat generation by 20% per application. Stacks up to 5 times.",71204},
            {"Summon Vengeful Shade","Summons a Vengeful Shade from the body of a dead Adherent or Fanatic.",nil},
            {"Vengeful Shade","Pursues a random target.",nil}}},
        {n="Cult Adherents & Reanimated Adherents", a={
            {"Frost Fever","Inflicts 2,775 to 3,225 Frost damage every 3 seconds for 15 seconds, and reduces attack speed by 14%. Disease.",67719},
            {"Shroud of the Occult","Deflects all harmful spells back to their caster. Also prevents cast interrupting. Absorbs 50,000 damage before breaking.",70768},
            {"Deathchill Bolt","Inflicts 8,788 to 10,212 Shadowfrost damage.",70594},
            {"Deathchill Blast","Inflicts 11,563 to 13,437 Shadowfrost damage to all enemies within 10 yards. Cast when Shrouded.",70906},
            {"Curse of Torpor","Increases a player's spell cooldowns by 15 seconds. Curse.",71237},
            {"Dark Martyrdom","Inflicts 25,000 Shadowstorm damage to players within 15 yards. The Adherent dies in the process and will be Reanimated soon after.",70903},
            {"Adherent's Determination","Grants the Adherent 99% spell damage reduction. Used when Reanimated.",71234}}},
        {n="Cult Fanatics & Reanimated Fanatics", a={
            {"Necrotic Strike","Inflicts 70% weapon damage and applies a debuff Necrotic Strike that absorbs the next 14,000 healing done to the target.",70659},
            {"Vampiric Might","Increases all damage by 25% and heals the Fanatic for 300% of the damage he inflicts. Cast when Empowered.",70674},
            {"Dark Transformation","Increases damage done by the Fanatic by 100%.",70900},
            {"Shadow Cleave","Inflicts 15,913 to 17,587 Shadow damage to enemies in front of the Fanatic.",70670},
            {"Dark Martyrdom","Inflicts 25,000 Shadowstorm damage to players within 15 yards. The Fanatic dies in the process and will be Reanimated soon after.",70903},
            {"Fanatic's Determination","Grants the Fanatic 99% physical damage reduction. Used when Reanimated.",71235}}},
    },
    ["25H"] = {
        {n="Phase 1", a={
            {"Mana Barrier","Absorbs all damage done to Lady Deathwhisper, draining her mana instead.",70842},
            {"Shadow Bolt","Inflicts 11,375 to 14,625 Shadow damage to the current target.",71254},
            {"Death and Decay","Inflicts 6,000 Shadow damage every 1 second to enemies within the area of the spell. The entire spell lasts 10 seconds.",71001},
            {"Dominate Mind","Mind Controls 3 players, increasing their damage by 200% and healing by 500%. Lasts 12 seconds.",71289},
            {"Dark Empowerment","Empowers a random Adherent or Fanatic, causing them to deal area damage with spells. Also makes the target immune to interrupts.",70901}}},
        {n="Phase 2", a={
            {"Frostbolt","Inflicts 58,500 to 61,500 Frost damage to the current target. Can be interrupted.",71420},
            {"Death and Decay","Inflicts 6,000 Shadow damage every 1 second to enemies within the area of the spell. The entire spell lasts 10 seconds.",71001},
            {"Dominate Mind","Mind Controls 3 players, increasing their damage by 200% and healing by 500%. Lasts 12 seconds.",71289},
            {"Touch of Insignificance","Reduces the target's threat generation by 20% per application. Stacks up to 5 times.",71204},
            {"Summon Vengeful Shade","Summons a Vengeful Shade from the body of a dead Adherent or Fanatic.",nil},
            {"Vengeful Shade","Pursues a random target.",nil}}},
        {n="Cult Adherents & Reanimated Adherents", a={
            {"Frost Fever","Inflicts 3,413 to 3,587 Frost damage every 3 seconds for 15 seconds, and reduces attack speed by 25%. Disease.",67719},
            {"Shadow Bolt","Deflects all harmful spells back to their caster. Also prevents cast interrupting. Absorbs 50,000 damage before breaking.",71254},
            {"Deathchill Bolt","Inflicts 11,563 to 13,437 Shadowfrost damage.",70594},
            {"Deathchill Blast","Inflicts 14,800 to 17,200 Shadowfrost damage to all enemies within 10 yards. Cast when Shrouded.",70906},
            {"Curse of Torpor","Increases a player's spell cooldowns by 15 seconds. Curse.",71237},
            {"Dark Martyrdom","Inflicts 50,000 (?) Shadowstorm damage to players within 15 yards. The Adherent dies in the process and will be Reanimated soon after.",70903},
            {"Adherent's Determination","Grants the Adherent 99% spell damage reduction. Used when Reanimated.",71234}}},
        {n="Cult Fanatics & Reanimated Fanatics", a={
            {"Necrotic Strike","Inflicts 70% weapon damage and applies a debuff Necrotic Strike that absorbs the next 14,000 healing done to the target.",70659},
            {"Vampiric Might","Increases all damage by 25% and heals the Fanatic for 300% of the damage he inflicts. Cast when Empowered.",70674},
            {"Dark Transformation","Increases damage done by the Fanatic by 100%.",70900},
            {"Shadow Cleave","Inflicts 19,000 to 21,000 Shadow damage to enemies in front of the Fanatic.",70670},
            {"Dark Martyrdom","Inflicts 50,000 (?) Shadowstorm damage to players within 15 yards. The Fanatic dies in the process and will be Reanimated soon after.",70903},
            {"Fanatic's Determination","Grants the Fanatic 99% physical damage reduction. Used when Reanimated.",71235}}},
    },
}

B[3].spellIds = { ["Overheat"]=69487, ["Cannon Blast"]=69399, ["Incinerating Blast"]=70175, ["Battle Fury"]=69638, ["Cleave"]=15284, ["Rending Throw"]=70309, ["Experienced"]=71188, ["Veteran"]=71193, ["Elite"]=71195, ["Desperate Resolve"]=69647, ["Bladestorm"]=69652, ["Wounding Strike"]=69651, ["Hurl Axe"]=70161, ["Shoot"]=70162, ["Rocket Artillery"]=69679, ["Explosion"]=69680, ["Below Zero"]=69705 }
B[3].abilities = {
    ["10N"] = {
        {n="Gunship Cannon", a={
            {"Heat","Gunship Cannons use Heat as a resource. Cannon Blast generates heat, Incinerating Blast consumes it. When a cannon's heat level reaches 100, the cannon becomes Overheat and inactive for 3 seconds.",nil},
            {"Cannon Blast","Inflicts 1,000 Siege damage and generates 6-10 Heat.",69399},
            {"Incinerating Blast","Inflicts 1,000 Fire damage and additional Fire damage per point of Heat. Consumes all of the cannon's heat.",70175}}},
        {n="High Overlord Saurfang & Muradin Bronzebeard", a={
            {"Battle Fury","Increases all damage by 10%, stacking. Lasts 20 seconds, refreshed with each stack. Applied every time Saurfang or Muradin strike a target.",69638},
            {"Cleave","Inflicts 110% weapon damage to up to 3 targets in front of Saurfang or Muradin.",15284},
            {"Rending Throw","Inflicts 3,010 to 3,990 physical damage, and applies a stacking DoT for another 2,000 every 3 seconds per application. Used only when the tank is out of melee range, but close enough still.",70309}}},
        {n="All Troops", a={
            {"Experienced","Increases damage by 30%, and attack and casting speed by 20%. Applied if a soldier has been alive for more than ~20 seconds.",71188},
            {"Veteran","Increases damage by 60%, and attack and casting speed by 40%. Applied if a soldier has been alive for more than ~40 seconds.",71193},
            {"Elite","Increases damage by 120%, and attack and casting speed by 80%. Applied if a soldier has been alive for more than 60 seconds.",71195},
            {"Desperate Resolve","Increases armor and attack speed by 60%. Applied when a soldier's health gets below 20%.",69647}}},
        {n="Kor'kron Sergeant & Skybreaker Sergeant", a={
            {"Bladestorm","Inflicts weapon damage to up to 4 nearby targets every 1 second for 6 seconds.",69652},
            {"Wounding Strike","Inflicts 200% weapon damage and reduces all healing done to the target by 25% for 10 seconds.",69651}}},
        {n="Kor'kron Reaver & Skybreaker Marine", note="No unique abilities.", a={}},
        {n="Kor'kron Axethrower & Skybreaker Rifleman", a={
            {"Hurl Axe","Inflicts 3,800 to 4,200 Physical damage.",70161,f="Horde"},
            {"Shoot","Inflicts 3,800 to 4,200 Physical damage.",70162,f="Alliance"}}},
        {n="Kor'kron Rocketeer & Skybreaker Mortar Soldier", a={
            {"Rocket Artillery","Targets an area on the players' ship and launches a rocket there. The rocket travels for a few seconds, causing an Explosion when it lands, inflicting 6,300 to 7,700 Fire damage to players and Siege damage to the gunship.",69679}}},
        {n="Kor'kron Battle-Mage & Skybreaker Sorcerer", a={
            {"Below Zero","Freezes the enemy gunship's cannons, rendering them inactive. Channeled spell. Cannot be interrupted.",69705}}},
    },
    ["10H"] = {
        {n="Gunship Cannon", a={
            {"Heat","Gunship Cannons use Heat as a resource. Cannon Blast generates heat, Incinerating Blast consumes it. When a cannon's heat level reaches 100, the cannon becomes Overheat and inactive for 3 seconds.",nil},
            {"Cannon Blast","Inflicts 1,000 Siege damage and generates 6-10 Heat.",69399},
            {"Incinerating Blast","Inflicts 1,000 Fire damage and additional Fire damage per point of Heat. Consumes all of the cannon's heat.",70175}}},
        {n="High Overlord Saurfang & Muradin Bronzebeard", a={
            {"Battle Fury","Increases all damage by 12%, stacking. Lasts 20 seconds, refreshed with each stack. Applied every time Saurfang or Muradin strike a target.",69638},
            {"Cleave","Inflicts 110% weapon damage to up to 3 targets in front of Saurfang or Muradin.",15284},
            {"Rending Throw","Inflicts 3,010 to 3,990 physical damage, and applies a stacking DoT for another 2,000 every 3 seconds per application. Used only when the tank is out of melee range, but close enough still.",70309}}},
        {n="All Troops", a={
            {"Experienced","Increases damage by 30%, and attack and casting speed by 20%. Applied if a soldier has been alive for more than ~20 seconds.",71188},
            {"Veteran","Increases damage by 60%, and attack and casting speed by 40%. Applied if a soldier has been alive for more than ~40 seconds.",71193},
            {"Elite","Increases damage by 120%, and attack and casting speed by 80%. Applied if a soldier has been alive for more than 60 seconds.",71195},
            {"Desperate Resolve","Increases armor and attack speed by 60%. Applied when a soldier's health gets below 20%.",69647}}},
        {n="Kor'kron Sergeant & Skybreaker Sergeant", a={
            {"Bladestorm","Inflicts weapon damage to up to 4 nearby targets every 1 second for 6 seconds.",69652},
            {"Wounding Strike","Inflicts 200% weapon damage and reduces all healing done to the target by 40% for 10 seconds.",69651}}},
        {n="Kor'kron Reaver & Skybreaker Marine", note="No unique abilities.", a={}},
        {n="Kor'kron Axethrower & Skybreaker Rifleman", a={
            {"Hurl Axe","Inflicts 3,800 to 4,200 Physical damage.",70161,f="Horde"},
            {"Shoot","Inflicts 3,800 to 4,200 Physical damage.",70162,f="Alliance"}}},
        {n="Kor'kron Rocketeer & Skybreaker Mortar Soldier", a={
            {"Rocket Artillery","Targets an area on the players' ship and launches a rocket there. The rocket travels for a few seconds, causing an Explosion when it lands, inflicting 7,200 to 8,800 Fire damage to players and Siege damage to the gunship. Also knocks players back.",69679}}},
        {n="Kor'kron Battle-Mage & Skybreaker Sorcerer", a={
            {"Below Zero","Freezes the enemy gunship's cannons, rendering them inactive. Channeled spell. Cannot be interrupted.",69705}}},
    },
    ["25N"] = {
        {n="Gunship Cannon", a={
            {"Heat","Gunship Cannons use Heat as a resource. Cannon Blast generates heat, Incinerating Blast consumes it. When a cannon's heat level reaches 100, the cannon becomes Overheat and inactive for 3 seconds.",nil},
            {"Cannon Blast","Inflicts 1,000 Siege damage and generates 6-10 Heat.",69399},
            {"Incinerating Blast","Inflicts 1,000 Fire damage and additional Fire damage per point of Heat. Consumes all of the cannon's heat.",70175}}},
        {n="High Overlord Saurfang & Muradin Bronzebeard", a={
            {"Battle Fury","Increases all damage by 10%, stacking. Lasts 20 seconds, refreshed with each stack. Applied every time Saurfang or Muradin strike a target.",69638},
            {"Cleave","Inflicts 110% weapon damage to up to 3 targets in front of Saurfang or Muradin.",15284},
            {"Rending Throw","Inflicts 3,010 to 3,990 physical damage, and applies a stacking DoT for another 2,000 every 3 seconds per application. Used only when the tank is out of melee range, but close enough still.",70309}}},
        {n="All Troops", a={
            {"Experienced","Increases damage by 30%, and attack and casting speed by 20%. Applied if a soldier has been alive for more than ~20 seconds.",71188},
            {"Veteran","Increases damage by 60%, and attack and casting speed by 40%. Applied if a soldier has been alive for more than ~40 seconds.",71193},
            {"Elite","Increases damage by 120%, and attack and casting speed by 80%. Applied if a soldier has been alive for more than 60 seconds.",71195},
            {"Desperate Resolve","Increases armor and attack speed by 60%. Applied when a soldier's health gets below 20%.",69647}}},
        {n="Kor'kron Sergeant & Skybreaker Sergeant", a={
            {"Bladestorm","Inflicts weapon damage to up to 4 nearby targets every 1 second for 6 seconds.",69652},
            {"Wounding Strike","Inflicts 200% weapon damage and reduces all healing done to the target by 25% for 10 seconds.",69651}}},
        {n="Kor'kron Reaver & Skybreaker Marine", note="No unique abilities.", a={}},
        {n="Kor'kron Axethrower & Skybreaker Rifleman", a={
            {"Hurl Axe","Inflicts 5,700 to 6,300 Physical damage.",70161,f="Horde"},
            {"Shoot","Inflicts 5,700 to 6,300 Physical damage.",70162,f="Alliance"}}},
        {n="Kor'kron Rocketeer & Skybreaker Mortar Soldier", a={
            {"Rocket Artillery","Targets an area on the players' ship and launches a rocket there. The rocket travels for a few seconds, causing an Explosion when it lands, inflicting 7,200 to 8,800 Fire damage to players and Siege damage to the gunship.",69679}}},
        {n="Kor'kron Battle-Mage & Skybreaker Sorcerer", a={
            {"Below Zero","Freezes the enemy gunship's cannons, rendering them inactive. Channeled spell. Cannot be interrupted.",69705}}},
    },
    ["25H"] = {
        {n="Gunship Cannon", a={
            {"Heat","Gunship Cannons use Heat as a resource. Cannon Blast generates heat, Incinerating Blast consumes it. When a cannon's heat level reaches 100, the cannon becomes Overheat and inactive for 3 seconds.",nil},
            {"Cannon Blast","Inflicts 1,000 Siege damage and generates 6-10 Heat.",69399},
            {"Incinerating Blast","Inflicts 1,000 Fire damage and additional Fire damage per point of Heat. Consumes all of the cannon's heat.",70175}}},
        {n="High Overlord Saurfang & Muradin Bronzebeard", a={
            {"Battle Fury","Increases all damage by 12%, stacking. Lasts 20 seconds, refreshed with each stack. Applied every time Saurfang or Muradin strike a target.",69638},
            {"Cleave","Inflicts 110% weapon damage to up to 3 targets in front of Saurfang or Muradin.",15284},
            {"Rending Throw","Inflicts 3,010 to 3,990 physical damage, and applies a stacking DoT for another 2,000 every 3 seconds per application. Used only when the tank is out of melee range, but close enough still.",70309}}},
        {n="All Troops", a={
            {"Experienced","Increases damage by 30%, and attack and casting speed by 20%. Applied if a soldier has been alive for more than ~20 seconds.",71188},
            {"Veteran","Increases damage by 60%, and attack and casting speed by 40%. Applied if a soldier has been alive for more than ~40 seconds.",71193},
            {"Elite","Increases damage by 120%, and attack and casting speed by 80%. Applied if a soldier has been alive for more than 60 seconds.",71195},
            {"Desperate Resolve","Increases armor and attack speed by 60%. Applied when a soldier's health gets below 20%.",69647}}},
        {n="Kor'kron Sergeant & Skybreaker Sergeant", a={
            {"Bladestorm","Inflicts weapon damage to up to 4 nearby targets every 1 second for 6 seconds.",69652},
            {"Wounding Strike","Inflicts 200% weapon damage and reduces all healing done to the target by 40% for 10 seconds.",69651}}},
        {n="Kor'kron Reaver & Skybreaker Marine", note="No unique abilities.", a={}},
        {n="Kor'kron Axethrower & Skybreaker Rifleman", a={
            {"Hurl Axe","Inflicts 5,700 to 6,300 Physical damage.",70161,f="Horde"},
            {"Shoot","Inflicts 5,700 to 6,300 Physical damage.",70162,f="Alliance"}}},
        {n="Kor'kron Rocketeer & Skybreaker Mortar Soldier", a={
            {"Rocket Artillery","Targets an area on the players' ship and launches a rocket there. The rocket travels for a few seconds, causing an Explosion when it lands, inflicting 9,000 to 11,000 Fire damage to players and Siege damage to the gunship.",69679}}},
        {n="Kor'kron Battle-Mage & Skybreaker Sorcerer", a={
            {"Below Zero","Freezes the enemy gunship's cannons, rendering them inactive. Channeled spell. Cannot be interrupted.",69705}}},
    },
}

B[4].health = { ["10N"]="8.8M", ["10H"]="12.3M", ["25N"]="31.4M", ["25H"]="43.9M" }
B[4].spellIds = { ["Scent of Blood"]=72769, ["Blood Link"]=72178, ["Blood Power"]=72371, ["Mark of the Fallen Champion"]=72293, ["Frenzy"]=72737, ["Boiling Blood"]=72385, ["Blood Nova"]=72380, ["Rune of Blood"]=72408, ["Call Blood Beast"]=72173, ["Resistant Skin"]=72723 }
B[4].abilities = {
    ["10N"] = {
        {a={
            {"Mark of the Fallen Champion","Causes Saurfang's melee attacks to hit the marked target as well as the tank. The marked player takes 4,275 to 4,725 additional Physical damage from each attack. If a marked player dies while the Mark is up, Saurfang heals for 5% of his maximum health. Cast when Saurfang reaches 100 energy through his Blood Link energizing.",72293},
            {"Frenzy","Increases Saurfang's attack speed by 30% and size by 20%. Used when Saurfang's health reaches 30%.",72737},
            {"Boiling Blood","Inflicts 5,000 Physical damage every 3 seconds for 24 seconds. Used on a random target.",72385},
            {"Blood Nova","Inflicts 7,600 to 8,400 Physical damage to a random target and all players within 12 yards.",72380},
            {"Rune of Blood","Marks a target with Rune of Blood, causing Saurfang's melee attacks against that target to leech 5,100 to 6,900 health from them, and heal the Deathbringer for 10 times that amount. Lasts 20 seconds.",72408},
            {"Call Blood Beast","Summons 2 Blood Beasts.",72173},
            {"Resistant Skin","Damage from area of effect attacks is reduced by 95% and damage from Diseases is reduced by 70%.",72723},
            {"Blood Link","Triggers Blood Power every time Saurfang or his Blood Beasts inflict damage with an ability. Also increases Saurfang's energy by 1.",72178,c={
                {"Blood Power","Increases damage and size by 1%. Applied through Blood Link.",72371}}}}},
    },
    ["10H"] = {
        {a={
            {"Mark of the Fallen Champion","Causes Saurfang's melee attacks to hit the marked target as well as the tank. The marked player takes 4,275 to 4,725 additional Physical damage from each attack. If a marked player dies while the Mark is up, Saurfang heals for 20% of his maximum health. Cast when Saurfang reaches 100 energy through his Blood Link energizing.",72293},
            {"Frenzy","Increases Saurfang's attack speed by 30% and size by 20%. Used when Saurfang's health reaches 30%.",72737},
            {"Boiling Blood","Inflicts 5,000 Physical damage every 3 seconds for 24 seconds. Used on a random target.",72385},
            {"Blood Nova","Inflicts 7,600 to 8,400 Physical damage to a random target and all players within 12 yards.",72380},
            {"Rune of Blood","Marks a target with Rune of Blood, causing Saurfang's melee attacks against that target to leech 5,100 to 6,900 health from them, and heal the Deathbringer for 10 times that amount. Lasts 20 seconds.",72408},
            {"Call Blood Beast","Summons 2 Blood Beasts.",72173},
            {"Scent of Blood","Saurfang buffs the Blood Beasts, causing them to reduce the movement speed of all nearby players by 80%, while increasing the Beasts' damage by 300%. Lasts 10 seconds.",72769},
            {"Resistant Skin","Damage from area of effect attacks is reduced by 95% and damage from Diseases is reduced by 70%..",72723},
            {"Blood Link","Triggers Blood Power every time Saurfang or his Blood Beasts inflict damage with an ability. Also increases Saurfang's energy by 1.",72178,c={
                {"Blood Power","Increases damage and size by 1%. Applied through Blood Link.",72371}}}}},
    },
    ["25N"] = {
        {a={
            {"Mark of the Fallen Champion","Causes Saurfang's melee attacks to hit the marked target as well as the tank. The marked player takes 6,175 to 6,825 additional Physical damage from each attack. If a marked player dies while the Mark is up, Saurfang heals for 5% of his maximum health. Cast when Saurfang reaches 100 energy through his Blood Link energizing.",72293},
            {"Frenzy","Increases Saurfang's attack speed by 30% and size by 20%. Used when Saurfang's health reaches 30%.",72737},
            {"Boiling Blood","Inflicts 5,000 Physical damage every 3 seconds for 24 seconds. Used on a random 3 targets.",72385},
            {"Blood Nova","Inflicts 9,500 to 10,500 Physical damage to a random target and all players within 12 yards.",72380},
            {"Rune of Blood","Marks a target with Rune of Blood, causing Saurfang's melee attacks against that target to leech 5,950 to 8,050 health from them, and heal the Deathbringer for 10 times that amount. Lasts 20 seconds.",72408},
            {"Call Blood Beast","Summons 5 Blood Beasts.",72173},
            {"Resistant Skin","Damage from area of effect attacks is reduced by 95% and damage from Diseases is reduced by 70%.",72723},
            {"Blood Link","Triggers Blood Power every time Saurfang or his Blood Beasts inflict damage with an ability. Also increases Saurfang's energy by 1.",72178,c={
                {"Blood Power","Increases damage and size by 1%. Applied through Blood Link.",72371}}}}},
    },
    ["25H"] = {
        {a={
            {"Blood Power","Triggers Blood Power every time Saurfang or his Blood Beasts inflict damage with an ability. Also increases Saurfang's energy by 1.",72371},
            {"Blood Power","Increases damage and size by 1%. Applied through Blood Link.",72371},
            {"Mark of the Fallen Champion","Causes Saurfang's melee attacks to hit the marked target as well as the tank. The marked player takes 6,175 to 6,825 additional Physical damage from each attack. If a marked player dies while the Mark is up, Saurfang heals for 20% of his maximum health. Cast when Saurfang reaches 100 energy through his Blood Link energizing.",72293},
            {"Frenzy","Increases Saurfang's attack speed by 30% and size by 20%. Used when Saurfang's health reaches 30%.",72737},
            {"Boiling Blood","Inflicts 5,000 Physical damage every 3 seconds for 24 seconds. Used on a random 3 targets.",72385},
            {"Blood Nova","Inflicts 9,500 to 10,500 Physical damage to a random target and all players within 12 yards.",72380},
            {"Rune of Blood","Marks a target with Rune of Blood, causing Saurfang's melee attacks against that target to leech 5,950 to 8,050 health from them, and heal the Deathbringer for 10 times that amount. Lasts 20 seconds.",72408},
            {"Call Blood Beast","Summons 5 Blood Beasts.",72173},
            {"Scent of Blood","Saurfang buffs the Blood Beasts, causing them to reduce the movement speed of all nearby players by 80%, while increasing the Beasts' damage by 300%. Lasts 10 seconds.",72769},
            {"Resistant Skin","Damage from area of effect attacks is reduced by 95% and damage from Diseases is reduced by 70%.",72723}}},
    },
}

B[5].health = { ["10N"]="9.4M", ["10H"]="13.7M", ["25N"]="40.4M", ["25H"]="52.3M" }
B[5].spellIds = { ["Gaseous Blight"]=69161, ["Inhale Blight"]=69165, ["Pungent Blight"]=69195, ["Gas Spore"]=69279, ["Gastric Bloat"]=72219, ["Gastric Explosion"]=72227, ["Vile Gas"]=72272, ["Inhaled Blight"]=71912 }
B[5].abilities = {
    ["10N"] = {
        {a={
            {"Gaseous Blight (0 Inhales)","Inflicts 2,925 to 3,075 Shadow damage to all players.",69161},
            {"Gaseous Blight (1 Inhale)","Inflicts 1,950 to 2,050 Shadow damage to all players.",69161},
            {"Gaseous Blight (2 Inhales)","Inflicts 1,463 to 1,537 Shadow damage to all players.",69161},
            {"Inhale Blight","Increases damage and attack speed by 30% per application. Reduces the damage done by the Gaseous Blight by roughly 30%. Stacks up to 3 times. Pungent Blight resets the stack of Inhaled Blight.",69165},
            {"Pungent Blight","Inflicts 42,900 to 45,100 Shadow damage to all players. Cast instead of every fourth Inhale Blight. Returns the Gaseous Blight to its maximal potency and resets the stacks of Inhaled Blight and Inoculated.",69195},
            {"Gas Spore","Affects 2 random people with Gas Spore. After 12 seconds the spores will explode, inflicting 1,950 to 2,050 Shadow damage every 1 second for 6 seconds to any players within 8 yards range. Players who survive the DoT will become Inoculated, which decreases Shadow damage taken by 25%, stacking up to 3 times. Pungent Blight resets the stack of Inoculated.",69279},
            {"Gastric Bloat","Inflicts 9,750 to 10,250 Nature damage to the target and increases the target's damage by 10% per application. Causes Gastric Explosion of it reaches 10 stacks. Lasts 100 seconds.",72219},
            {"Gastric Explosion","Inflicts 29,250 to 30,750 damage to all nearby players and instantly kills the target.",72227},
            {"Vile Gas","Inflicts 3,900 to 4,100 Shadow damage every 2 seconds for 6 seconds to players in the targeted area, and additional 3,900 to 4,100 Shadow damage to all friendly targets within 8 yards. Disorients the main targets.",72272}}},
    },
    ["10H"] = {
        {a={
            {"Gaseous Blight (0 Inhales)","Inflicts 4,388 to 4,612 Shadow damage to all players.",69161},
            {"Gaseous Blight (1 Inhale)","Inflicts 2,925 to 3,075 Shadow damage to all players.",69161},
            {"Gaseous Blight (2 Inhales)","Inflicts 1,950 to 2,050 Shadow damage to all players.",69161},
            {"Inhale Blight","Increases damage and attack speed by 30% per application. Reduces the damage done by the Gaseous Blight in the room. Stacks up to 3 times. Pungent Blight resets the stack of Inhaled Blight.",69165},
            {"Pungent Blight","Inflicts 48,750 to 51,250 Shadow damage to all players. Cast instead of every fourth Inhale Blight. Returns the Gaseous Blight to its maximal potency and resets the stacks of Inhaled Blight and Inoculated.",69195},
            {"Gas Spore","Affects 2 random people with Gas Spore. After 12 seconds the spores will explode, inflicting 1,950 to 2,050 Shadow damage every 1 second for 6 seconds to any players within 8 yards range. Players who survive the DoT will become Inoculated, which decreases Shadow damage taken by 25%, stacking up to 3 times. Pungent Blight resets the stack of Inoculated.",69279},
            {"Gastric Bloat","Inflicts 12,188 to 12,812 Nature damage to the target and increases the target's damage by 10% per application. Causes Gastric Explosion of it reaches 10 stacks. Lasts 100 seconds.",72219},
            {"Gastric Explosion","Inflicts 48,750 to 51,250 damage to all nearby players and instantly kills the target.",72227},
            {"Vile Gas","Inflicts 4,875 to 5,125 Shadow damage every 2 seconds for 6 seconds to players in the targeted area, and additional 3,900 to 4,100 Shadow damage to all friendly targets within 8 yards. Disorients the main targets.",72272}}},
        {n="Heroic abilities", nameRU="Героические способности", a={
            {"Malleable Goo", "Putricide throws goo into the room from the balcony. Move away from its landing point.", 72297, nameRU = "Вязкая гадость", descRU = "Профессор бросает слизь с балкона. Отойдите от места падения.", nativeTooltip = true}}},
    },
    ["25N"] = {
        {a={
            {"Gaseous Blight (0 Inhales)","Inflicts 4,388 to 4,612 Shadow damage to all players.",69161},
            {"Gaseous Blight (1 Inhale)","Inflicts 2,925 to 3,075 Shadow damage to all players.",69161},
            {"Gaseous Blight (2 Inhales)","Inflicts 1,950 to 2,050 Shadow damage to all players.",69161},
            {"Inhale Blight","Increases damage and attack speed by 30% per application through Inhaled Blight. Reduces the damage done by the Gaseous Blight in the room. Stacks up to 3 times. Pungent Blight resets the stack of Inhaled Blight.",69165},
            {"Pungent Blight","Inflicts 63,375 to 66,625 Shadow damage to all players. Cast instead of every fourth Inhale Blight. Returns the Gaseous Blight to its maximal potency and resets the stacks of Inhaled Blight and Inoculated.",69195},
            {"Gas Spore","Affects 3 random people with Gas Spore. After 12 seconds the spores will explode, inflicting 1,950 to 2,050 Shadow damage every 1 second for 6 seconds to any players within 8 yards range. Players who survive the DoT will become Inoculated, which decreases Shadow damage taken by 25%, stacking up to 3 times. Pungent Blight resets the stack of Inoculated.",69279},
            {"Gastric Bloat","Inflicts 12,188 to 12,812 Nature damage to the target and increases the target's damage by 10% per application. Causes Gastric Explosion of it reaches 10 stacks. Lasts 100 seconds.",72219},
            {"Gastric Explosion","Inflicts 29,250 to 30,750 damage to all nearby players and instantly kills the target.",72227},
            {"Vile Gas","Inflicts 4,875 to 5,125 Shadow damage every 2 seconds for 6 seconds to players in the targeted area, and additional 3,900 to 4,100 Shadow damage to all friendly targets within 8 yards. Disorients the main targets.",72272}}},
    },
    ["25H"] = {
        {a={
            {"Gaseous Blight (0 Inhales)","Inflicts 6,338 to 6,662 Shadow damage to all players.",69161},
            {"Gaseous Blight (1 Inhale)","Inflicts 4,388 to 4,612 Shadow damage to all players.",69161},
            {"Gaseous Blight (2 Inhales)","Inflicts 2,925 to 3,075 Shadow damage to all players.",69161},
            {"Inhale Blight","Increases damage and attack speed by 30% per application through Inhaled Blight. Reduces the damage done by the Gaseous Blight in the room. Stacks up to 3 times. Pungent Blight resets the stack of Inhaled Blight.",69165},
            {"Pungent Blight","Inflicts 73,125 to 76,875 Shadow damage to all players. Cast instead of every fourth Inhale Blight. Returns the Gaseous Blight to its maximal potency and resets the stacks of Inhaled Blight and Inoculated.",69195},
            {"Gas Spore","Affects 3 random people with Gas Spore. After 12 seconds the spores will explode, inflicting 1,950 to 2,050 Shadow damage every 1 second for 6 seconds to any players within 8 yards range. Players who survive the DoT will become Inoculated, which decreases Shadow damage taken by 25%, stacking up to 3 times. Pungent Blight resets the stack of Inoculated.",69279},
            {"Gastric Bloat","Inflicts 14,625 to 15,375 Nature damage to the target and increases the target's damage by 10% per application. Causes Gastric Explosion of it reaches 10 stacks. Lasts 100 seconds.",72219},
            {"Gastric Explosion","Inflicts 48,750 to 51,250 damage to all nearby players and instantly kills the target.",72227},
            {"Vile Gas","Inflicts 6,338 to 6,662 Shadow damage every 2 seconds for 6 seconds to players in the targeted area, and additional 3,900 to 4,100 Shadow damage to all friendly targets within 8 yards. Disorients the main targets.",72272}}},
        {n="Heroic abilities", nameRU="Героические способности", a={
            {"Malleable Goo", "Putricide throws goo into the room from the balcony. Move away from its landing point.", 72297, nameRU = "Вязкая гадость", descRU = "Профессор бросает слизь с балкона. Отойдите от места падения.", nativeTooltip = true}}},
    },
}

B[6].health = { ["10N"]="7.3M", ["10H"]="10.5M", ["25N"]="36.3M", ["25H"]="47.4M" }
B[6].spellIds = { ["Ooze Flood"]=69789, ["Slime Spray"]=69508, ["Mutated Infection"]=69674, ["Sticky Ooze"]=69774, ["Weak Radiating Ooze"]=69750, ["Radiating Ooze"]=69760, ["Unstable Ooze"]=69558, ["Unstable Ooze Explosion"]=69839 }
B[6].abilities = {
    ["10N"] = {
        {a={
            {"Ooze Flood","Inflicts 4,388 to 4,612 damage every 1 second and reduces movement speed by 25%. Affects all targets in the flood. Lasts for 20 seconds.",69789},
            {"Slime Spray","Targets a random player and shoots a spray at their direction. The spray inflicts 5,363 to 5,637 Nature damage every 1 second for 5 seconds.",69508},
            {"Mutated Infection","3,413 to 3,587 damage every 1 second for 12 seconds, and reduces healing received by 50%. After the Infection is removed a Small Ooze spawns at the target's location.",69674}}},
        {n="Small Ooze", a={
            {"Sticky Ooze","Sprays a puddle of green goo near its target, inflicting 2,925 to 3,075 Nature damage every 1 second and decreasing movement speed by 50% for all targets within the 6 yards radius of the puddle.",69774},
            {"Weak Radiating Ooze","Inflicts 3,413 to 3,587 Nature damage every 2 seconds to players within 10 yards. Causes the Small Ooze to merge with other nearby Small Oozes. When two Small Oozes merge, they form a Big Ooze.",69750}}},
        {n="Big Ooze", a={
            {"Sticky Ooze","Sprays a puddle of green goo near its target, inflicting 2,925 to 3,075 Nature damage every 1 second and decreasing movement speed by 50% for all targets within the 6 yards radius of the puddle.",69774},
            {"Radiating Ooze","Inflicts 4,388 to 4,612 damage every 2 seconds to players within 10 yards. Causes the Big Ooze to merge with other nearby Big Ooze. When a Big Ooze merges with another one, it gains a stack of Unstable Ooze.",69760},
            {"Unstable Ooze","Increases all damage done by 20% per application. Stacks up to 5 times. Applied when a Big Ooze merges with a Small Ooze.",69558},
            {"Unstable Ooze Explosion","The Big Ooze explodes, sending 3 ooze missiles flying at random players' locations. Each missile inflicts 9,750 to 10,250 Nature damage to players within 6 yards. Cast when a Big Ooze reaches 5 stacks of Unstable Ooze.",69839}}},
    },
    ["10H"] = {
        {a={
            {"Ooze Flood","Inflicts 5,363 to 5,637 damage every 1 second and reduces movement speed by 25%. Affects all targets in the flood. Lasts for 20 seconds.",69789},
            {"Slime Spray","Targets a random player and shoots a spray at their direction. The spray inflicts 5,363 to 5,637 Nature damage every 1 second for 5 seconds.",69508},
            {"Mutated Infection","3,900 to 4,100 damage every 1 second for 12 seconds, and reduces healing received by 75%. After the Infection is removed a Small Ooze spawns at the target's location.",69674}}},
        {n="Small Ooze", a={
            {"Sticky Ooze","Sprays a puddle of green goo near its target, inflicting 2,925 to 3,075 Nature damage every 1 second and decreasing movement speed by 50% for all targets within the 6 yards radius of the puddle.",69774},
            {"Weak Radiating Ooze","Inflicts 3,413 to 3,587 Nature damage every 2 seconds to players within 10 yards. Causes the Small Ooze to merge with other nearby Small Oozes. When two Small Oozes merge, they form a Big Ooze.",69750}}},
        {n="Big Ooze", a={
            {"Sticky Ooze","Sprays a puddle of green goo near its target, inflicting 2,925 to 3,075 Nature damage every 1 second and decreasing movement speed by 50% for all targets within the 6 yards radius of the puddle.",69774},
            {"Radiating Ooze","Inflicts 4,875 to 5,125 damage every 2 seconds to players within 10 yards. Causes the Big Ooze to merge with other nearby Big Ooze. When a Big Ooze merges with another one, it gains a stack of Unstable Ooze.",69760},
            {"Unstable Ooze","Increases all damage done by 20% per application. Stacks up to 5 times. Applied when a Big Ooze merges with a Small Ooze.",69558},
            {"Unstable Ooze Explosion","The Big Ooze explodes, sending 3 ooze missiles flying at random players' locations. Each missile inflicts 11,700 to 12,300 Nature damage to players within 6 yards. Cast when a Big Ooze reaches 5 stacks of Unstable Ooze.",69839}}},
        {n="Heroic abilities", nameRU="Героические способности", a={
            {"Vile Gas", "Spread around Rotface so the gas from Putricide's balcony does not catch nearby allies.", 72272, nameRU = "Губительный газ", descRU = "Держите дистанцию, чтобы газ с балкона профессора не задел союзников рядом.", nativeTooltip = true}}},
    },
    ["25N"] = {
        {a={
            {"Ooze Flood","Inflicts 5,363 to 5,637 damage every 1 second and reduces movement speed by 25%. Affects all targets in the flood. Lasts for 20 seconds.",69789},
            {"Slime Spray","Targets a random player and shoots a spray at their direction. The spray inflicts 5,363 to 5,637 Nature damage every 1 second for 5 seconds.",69508},
            {"Mutated Infection","3,900 to 4,100 damage every 1 second for 12 seconds, and reduces healing received by 50%. After the Infection is removed a Small Ooze spawns at the target's location.",69674}}},
        {n="Small Ooze", a={
            {"Sticky Ooze","Sprays a puddle of green goo near its target, inflicting 2,925 to 3,075 Nature damage every 1 second and decreasing movement speed by 50% for all targets within the 6 yards radius of the puddle.",69774},
            {"Weak Radiating Ooze","Inflicts 3,413 to 3,587 Nature damage every 2 seconds to players within 10 yards. Causes the Small Ooze to merge with other nearby Small Oozes. When two Small Oozes merge, they form a Big Ooze.",69750}}},
        {n="Big Ooze", a={
            {"Sticky Ooze","Sprays a puddle of green goo near its target, inflicting 2,925 to 3,075 Nature damage every 1 second and decreasing movement speed by 50% for all targets within the 6 yards radius of the puddle.",69774},
            {"Radiating Ooze","Inflicts 5,363 to 5,637 damage every 2 seconds to players within 10 yards. Causes the Big Ooze to merge with other nearby Big Ooze. When a Big Ooze merges with another one, it gains a stack of Unstable Ooze.",69760},
            {"Unstable Ooze","Increases all damage done by 20% per application. Stacks up to 5 times. Applied when a Big Ooze merges with a Small Ooze.",69558},
            {"Unstable Ooze Explosion","The Big Ooze explodes, sending 8 ooze missiles flying at random players' locations. Each missile inflicts 11,700 to 12,300 Nature damage to players within 6 yards. Cast when a Big Ooze reaches 5 stacks of Unstable Ooze.",69839}}},
    },
    ["25H"] = {
        {a={
            {"Ooze Flood","Inflicts 5,363 to 5,637 damage every 1 second and reduces movement speed by 25%. Affects all targets in the flood. Lasts for 20 seconds.",69789},
            {"Slime Spray","Targets a random player and shoots a spray at their direction. The spray inflicts 5,363 to 5,637 Nature damage every 1 second for 5 seconds.",69508},
            {"Mutated Infection","4,875 to 5,125 damage every 1 second for 12 seconds, and reduces healing received by 75%. After the Infection is removed a Small Ooze spawns at the target's location.",69674}}},
        {n="Small Ooze", a={
            {"Sticky Ooze","Sprays a puddle of green goo near its target, inflicting 2,925 to 3,075 Nature damage every 1 second and decreasing movement speed by 50% for all targets within the 6 yards radius of the puddle.",69774},
            {"Weak Radiating Ooze","Inflicts 3,413 to 3,587 Nature damage every 2 seconds to players within 10 yards. Causes the Small Ooze to merge with other nearby Small Oozes. When two Small Oozes merge, they form a Big Ooze.",69750}}},
        {n="Big Ooze", a={
            {"Sticky Ooze","Sprays a puddle of green goo near its target, inflicting 2,925 to 3,075 Nature damage every 1 second and decreasing movement speed by 50% for all targets within the 6 yards radius of the puddle.",69774},
            {"Radiating Ooze","Inflicts 6,338 to 6,662 damage every 2 seconds to players within 10 yards. Causes the Big Ooze to merge with other nearby Big Ooze. When a Big Ooze merges with another one, it gains a stack of Unstable Ooze.",69760},
            {"Unstable Ooze","Increases all damage done by 20% per application. Stacks up to 5 times. Applied when a Big Ooze merges with a Small Ooze.",69558},
            {"Unstable Ooze Explosion","The Big Ooze explodes, sending 8 ooze missiles flying at random players' locations. Each missile inflicts 14,625 to 15,375 Nature damage to players within 6 yards. Cast when a Big Ooze reaches 5 stacks of Unstable Ooze.",69839}}},
        {n="Heroic abilities", nameRU="Героические способности", a={
            {"Vile Gas", "Spread around Rotface so the gas from Putricide's balcony does not catch nearby allies.", 72272, nameRU = "Губительный газ", descRU = "Держите дистанцию, чтобы газ с балкона профессора не задел союзников рядом.", nativeTooltip = true}}},
    },
}

B[7].health = { ["10N"]="9.8M", ["10H"]="13.7M", ["25N"]="41.8M", ["25H"]="50.2M" }
B[7].spellIds = { ["Slime Puddle"]=70346, ["Gaseous Bloat"]=70672, ["Expunged Gas"]=70701, ["Volatile Ooze Adhesive"]=70447, ["Tear Gas"]=71617, ["Create Concoction"]=71621, ["Choking Gas"]=71278, ["Choking Gas Explosion"]=71279, ["Malleable Goo"]=72297, ["Mutated Strength"]=71603, ["Mutated Plague"]=72451, ["Mutated Transformation"]=70311, ["Eat Ooze"]=70360, ["Regurgitated Ooze"]=70539, ["Mutated Slash"]=70542 }
B[7].abilities = {
    ["10N"] = {
        {n="Phase 1 (100% - 80%)", a={
            {"Slime Puddle","Spawns a growing puddle of green slime, which inflicts 4,388 to 4,612 Nature damage every 1 second to all players within it.",70346},
            {"Gas Cloud","An orange add. Debuffs its target with 10 stacks of Gaseous Bloat and chases them. The target will lose 1 stack every tick. If the Gas Cloud catches them, it will use Expunged Gas, inflicting damage based on the number of Gaseous Bloat stacks left, to all nearby players.",nil},
            {"Volatile Ooze","A green add. Debuffs its target with Volatile Ooze Adhesive, rooting them in place and inflicting 4,388 to 4,612 damage every 1 second to them. It will chase the target, and if it gets to them will inflict 68,250 to 71,750 split between all nearby players.",nil},
            {"Tear Gas","Covers the entire room with Tear Gas for 20 seconds, preventing players from doing anything. It also makes everybody in the room immune to damage. Used just before Create Concoction and phase 2.",71617}}},
        {n="Phase 2 (80% - 35%)", a={
            {"Slime Puddle","Spawns a growing puddle of green slime, which inflicts 4,388 to 4,612 Nature damage every 1 second to all players within it.",70346},
            {"Gas Cloud","An orange add. Debuffs its target with 10 stacks of Gaseous Bloat and chases them. The target will lose 1 stack every tick. If the Gas Cloud catches them, it will use Expunged Gas, inflicting damage based on the number of Gaseous Bloat stacks left, to all nearby players.",nil},
            {"Volatile Ooze","A green add. Debuffs its target with Volatile Ooze Adhesive, rooting them in place and inflicting 4,388 to 4,612 damage every 1 second to them. It will chase the target, and if it gets to them will inflict 68,250 to 71,750 split between all nearby players.",nil},
            {"Choking Gas","Inflicts 5,363 to 5,637 Shadow damage to players around the bombs, and reduces their chance to hit by 75% for 15 seconds.",71278},
            {"Choking Gas Explosion","Inflicts 15,600 to 16,400 Shadow damage to players within 10 yards of the bombs, and reduces their chance to hit by 75% for 20 seconds. Used by the Gas Bombs 20 seconds after they are thrown.",71279},
            {"Malleable Goo","Shoots a few Malleable Goos in a straight line at a random target. The goos will inflict 9,750 to 10,250 damage and slow attack and casting speed by 200% for 20 seconds to anyone in their path.",72297},
            {"Tear Gas","Covers the entire room with Tear Gas for 20 seconds, preventing players from doing anything. It also makes everybody in the room immune to damage.",71618}}},
        {n="Phase 3 (35% - 0%)", a={
            {"Mutated Strength","Increases Putricide's damage and attack speed by 50%.",71603},
            {"Mutated Plague","Inflicts Shadow damage every 3 seconds to the entire raid. Damage increases exponentially as the stack increases. Heals Putricide for 300,000 per application if it falls off. Applied to the current tank.",72451}}},
        {n="Mutated Abomination", a={
            {"Mutated Transformation","Drinking a concoction from Putricide's table (\"DRINK ME\") causes players to be transformed into Mutated Abomination. Mutated Abominations have the following abilities:",70311},
            {"Eat Ooze","Reduces the size of a nearby Slime Puddle. Increases the Abomination's energy by 4.",70360},
            {"Regurgitated Ooze","Inflicts 6,338 to 6,662 damage and reduces the target's movement speed by 50%. Costs 50 ooze energy.",70539},
            {"Mutated Slash","Inflicts 100% weapon damage and reduces the target's armor by 4%. Stacks up to 5 times and lasts 20 seconds.",70542},
            {"Mutated Transformation","Inflicts ~1,000 damage to all players every 2 seconds. Passive aura.",70405}}},
    },
    ["10H"] = {
        {n="Phase 1 (100% - 80%)", a={
            {"Slime Puddle","Spawns a growing puddle of green slime, which inflicts 5,363 to 5,637 Nature damage every 1 second to all players within it.",70346},
            {"Gas Cloud","An orange add. Debuffs its target with 10 stacks of Gaseous Bloat and chases them. The target will lose 1 stack every tick. If the Gas Cloud catches them, it will use Expunged Gas, inflicting damage based on the number of Gaseous Bloat stacks left, to all nearby players.",nil},
            {"Volatile Ooze","A green add. Debuffs its target with Volatile Ooze Adhesive, rooting them in place and inflicting 6,338 to 6,662 damage every 1 second to them. It will chase the target, and if it gets to them will inflict 68,250 to 71,750 split between all nearby players.",nil}}},
        {n="Phase 2 (80% - 35%)", a={
            {"Slime Puddle","Spawns a growing puddle of green slime, which inflicts 5,363 to 5,637 Nature damage every 1 second to all players within it.",70346},
            {"Gas Cloud","An orange add. Debuffs its target with 10 stacks of Gaseous Bloat and chases them. The target will lose 1 stack every tick. If the Gas Cloud catches them, it will use Expunged Gas, inflicting damage based on the number of Gaseous Bloat stacks left, to all nearby players.",nil},
            {"Volatile Ooze","A green add. Debuffs its target with Volatile Ooze Adhesive, rooting them in place and inflicting 6,338 to 6,662 damage every 1 second to them. It will chase the target, and if it gets to them will inflict 68,250 to 71,750 split between all nearby players.",nil},
            {"Choking Gas","Inflicts 6,338 to 6,662 Shadow damage to players around the bombs, and reduces their chance to hit by 100% for 20 seconds.",71278},
            {"Choking Gas Explosion","Inflicts 19,500 to 20,500 Shadow damage to players within 10 yards of the bombs, and reduces their chance to hit by 100% for 20 seconds. Used by the Gas Bombs 20 seconds after they are thrown.",71279},
            {"Malleable Goo","Shoots a few Malleable Goos in a straight line at a random target. The goos will inflict 19,500 to 20,500 damage and slow attack and casting speed by 250% for 20 seconds to anyone in their path.",72297}}},
        {n="Phase 3 (35% - 0%)", a={
            {"Mutated Strength","Increases Putricide's damage and attack speed by 50%.",71603},
            {"Mutated Plague","Inflicts Shadow damage every 3 seconds to the entire raid. Damage increases exponentially as the stack increases. Heals Putricide for 300,000 per application if it falls off. Applied to the current tank.",72451}}},
        {n="Mutated Abomination", a={
            {"Mutated Transformation","Drinking a concoction from Putricide's table (\"DRINK ME\") causes players to be transformed into Mutated Abomination. Mutated Abominations have the following abilities:",70311},
            {"Eat Ooze","Reduces the size of a nearby Slime Puddle. Increases the Abomination's energy by 4.",70360},
            {"Regurgitated Ooze","Inflicts 8,288 to 8,712 damage and reduces the target's movement speed by 50%. Costs 50 ooze energy.",70539},
            {"Mutated Slash","Inflicts 100% weapon damage and reduces the target's armor by 4%. Stacks up to 5 times and lasts 20 seconds.",70542},
            {"Mutated Transformation","Inflicts ~2,000 damage to all players every 2 seconds. Passive aura.",70405}}},
        {n="Heroic abilities", nameRU="Героические способности", a={
            {"Unbound Plague", "The plague grows more dangerous while it stays on one player. Pass it to a fresh carrier before its damage becomes lethal.", 70911, nameRU = "Безудержная чума", descRU = "Урон растёт, пока чума остаётся на одном игроке. Передайте её союзнику до того, как урон станет смертельным.", nativeTooltip = true},
            {"Plague Sickness", "After passing the plague, avoid taking it back until Plague Sickness expires.", 70953, nameRU = "Чумная болезнь", descRU = "После передачи чумы дождитесь окончания этого эффекта, прежде чем забирать её снова.", nativeTooltip = true}}},
    },
    ["25N"] = {
        {n="Phase 1 (100% - 80%)", a={
            {"Slime Puddle","Spawns a growing puddle of green slime, which inflicts 4,388 to 4,612 Nature damage every 1 second to all players within it.",70346},
            {"Gas Cloud","An orange add. Debuffs its target with 10 stacks of Gaseous Bloat and chases them. The target will lose 1 stack every tick. If the Gas Cloud catches them, it will use Expunged Gas, inflicting damage based on the number of Gaseous Bloat stacks left, to all nearby players.",nil},
            {"Volatile Ooze","A green add. Debuffs its target with Volatile Ooze Adhesive, rooting them in place and inflicting 4,388 to 4,612 damage every 1 second to them. It will chase the target, and if it gets to them will inflict 68,250 to 71,750 split between all nearby players.",nil},
            {"Tear Gas","Covers the entire room with Tear Gas for 20 seconds, preventing players from doing anything. It also makes everybody in the room immune to damage. Used just before Create Concoction and phase 2.",71617}}},
        {n="Phase 2 (80% - 35%)", a={
            {"Slime Puddle","Spawns a growing puddle of green slime, which inflicts 4,388 to 4,612 Nature damage every 1 second to all players within it.",70346},
            {"Gas Cloud","An orange add. Debuffs its target with 10 stacks of Gaseous Bloat and chases them. The target will lose 1 stack every tick. If the Gas Cloud catches them, it will use Expunged Gas, inflicting damage based on the number of Gaseous Bloat stacks left, to all nearby players.",nil},
            {"Volatile Ooze","A green add. Debuffs its target with Volatile Ooze Adhesive, rooting them in place and inflicting 4,388 to 4,612 damage every 1 second to them. It will chase the target, and if it gets to them will inflict 68,250 to 71,750 split between all nearby players.",nil},
            {"Choking Gas","Inflicts 6,338 to 6,662 Shadow damage to players around the bombs, and reduces their chance to hit by 75% for 20 seconds.",71278},
            {"Choking Gas Explosion","Inflicts 19,500 to 20,500 Shadow damage to players within 10 yards of the bombs, and reduces their chance to hit by 75%. Used by the Gas Bombs 20 seconds after they are thrown.",71279},
            {"Malleable Goo","Shoots a few Malleable Goos in a straight line at a random target. The goos will inflict 14,625 to 15,375 damage and slow attack and casting speed by 200% for 20 seconds to anyone in their path.",72297},
            {"Tear Gas","Covers the entire room with Tear Gas for 20 seconds, preventing players from doing anything. It also makes everybody in the room immune to damage.",71618}}},
        {n="Phase 3 (35% - 0%)", a={
            {"Mutated Strength","Increases Putricide's damage and attack speed by 50%.",71603},
            {"Mutated Plague","Inflicts Shadow damage every 3 seconds to the entire raid. Damage increases exponentially as the stack increases. Heals Putricide for 500,000 per application if it falls off. Applied to the current tank.",72451}}},
        {n="Mutated Abomination", a={
            {"Mutated Transformation","Drinking a concoction from Putricide's table (\"DRINK ME\") causes players to be transformed into Mutated Abomination. Mutated Abominations have the following abilities:",70311},
            {"Eat Ooze","Reduces the size of a nearby Slime Puddle. Increases the Abomination's energy by 4.",70360},
            {"Regurgitated Ooze","Inflicts 8,288 to 8,712 damage and reduces the target's movement speed by 50%. Costs 50 ooze energy.",70539},
            {"Mutated Slash","Inflicts 100% weapon damage and reduces the target's armor by 4%. Stacks up to 5 times and lasts 20 seconds.",70542},
            {"Mutated Transformation","Inflicts ~2,000 damage to all players every 2 seconds. Passive aura.",70405}}},
    },
    ["25H"] = {
        {n="Phase 1 (100% - 80%)", a={
            {"Slime Puddle","Spawns a growing puddle of green slime, which inflicts 4,388 to 4,612 Nature damage every 1 second to all players within it.",70346},
            {"Gas Cloud","An orange add. Debuffs its target with 10 stacks of Gaseous Bloat and chases them. The target will lose 1 stack every tick. If the Gas Cloud catches them, it will use Expunged Gas, inflicting damage based on the number of Gaseous Bloat stacks left, to all nearby players.",nil},
            {"Volatile Ooze","A green add. Debuffs its target with Volatile Ooze Adhesive, rooting them in place and inflicting 4,388 to 4,612 damage every 1 second to them. It will chase the target, and if it gets to them will inflict 68,250 to 71,750 split between all nearby players.",nil}}},
        {n="Phase 2 (80% - 35%)", a={
            {"Slime Puddle","Spawns a growing puddle of green slime, which inflicts 4,388 to 4,612 Nature damage every 1 second to all players within it.",70346},
            {"Gas Cloud","An orange add. Debuffs its target with 10 stacks of Gaseous Bloat and chases them. The target will lose 1 stack every tick. If the Gas Cloud catches them, it will use Expunged Gas, inflicting damage based on the number of Gaseous Bloat stacks left, to all nearby players.",nil},
            {"Volatile Ooze","A green add. Debuffs its target with Volatile Ooze Adhesive, rooting them in place and inflicting 4,388 to 4,612 damage every 1 second to them. It will chase the target, and if it gets to them will inflict 68,250 to 71,750 split between all nearby players.",nil},
            {"Choking Gas","Inflicts 6,825 to 7,175 Shadow damage to players around the bombs, and reduces their chance to hit by 100% for 20 seconds.",71278},
            {"Choking Gas Explosion","Inflicts 29,250 to 30,750 Shadow damage to players within 10 yards of the bombs, and reduces their chance to hit by 100%. Used by the Gas Bombs 20 seconds after they are thrown.",71279},
            {"Malleable Goo","Shoots a few Malleable Goos in a straight line at a random target. The goos will inflict 24,375 to 25,625 damage and slow attack and casting speed by 250% for 15 seconds to anyone in their path.",72297}}},
        {n="Phase 3 (35% - 0%)", a={
            {"Mutated Strength","Increases Putricide's damage and attack speed by 50%.",71603},
            {"Mutated Plague","Inflicts Shadow damage every 3 seconds to the entire raid. Damage increases exponentially as the stack increases. Heals Putricide for 500,000 per application if it falls off. Applied to the current tank.",72451}}},
        {n="Mutated Abomination", a={
            {"Mutated Transformation","Drinking a concoction from Putricide's table (\"DRINK ME\") causes players to be transformed into Mutated Abomination. Mutated Abominations have the following abilities:",70311},
            {"Eat Ooze","Reduces the size of a nearby Slime Puddle. Increases the Abomination's energy by 4.",70360},
            {"Regurgitated Ooze","Inflicts 9,263 to 9,737 damage and reduces the target's movement speed by 50%. Costs 50 ooze energy.",70539},
            {"Mutated Slash","Inflicts 100% weapon damage and reduces the target's armor by 4%. Stacks up to 5 times and lasts 20 seconds.",70542},
            {"Mutated Transformation","Inflicts ~3,000 damage to all players every 2 seconds. Passive aura.",70405}}},
        {n="Heroic abilities", nameRU="Героические способности", a={
            {"Unbound Plague", "The plague grows more dangerous while it stays on one player. Pass it to a fresh carrier before its damage becomes lethal.", 70911, nameRU = "Безудержная чума", descRU = "Урон растёт, пока чума остаётся на одном игроке. Передайте её союзнику до того, как урон станет смертельным.", nativeTooltip = true},
            {"Plague Sickness", "After passing the plague, avoid taking it back until Plague Sickness expires.", 70953, nameRU = "Чумная болезнь", descRU = "После передачи чумы дождитесь окончания этого эффекта, прежде чем забирать её снова.", nativeTooltip = true},
            {"Ooze Variable", "During the transition, attack the Volatile Ooze while you have this mark.", 70352, nameRU = "Переменная слизь", descRU = "С этой меткой во время перехода между фазами атакуйте неустойчивого слизнюка.", nativeTooltip = true},
            {"Gas Variable", "During the transition, attack the Gas Cloud while you have this mark.", 70353, nameRU = "Переменный газ", descRU = "С этой меткой во время перехода между фазами атакуйте газовое облако.", nativeTooltip = true}}},
    },
}

B[8].health = { ["10N"]="5.6M", ["10H"]="7.6M", ["25N"]="22.6M", ["25H"]="30.5M" }
B[8].spellIds = { ["Shadow Resonance"]=71943, ["Shadow Lance"]=71405, ["Invocation of Blood"]=70981, ["Empowered Shadow Lance"]=71815, ["Glittering Sparks"]=71807, ["Conjure Flame"]=71718, ["Flames"]=71393, ["Conjure Empowered Flame"]=72040, ["Empowered Flare"]=71708, ["Kinetic Bomb"]=72053, ["Shock Vortex"]=72037, ["Empowered Shock Vortex"]=72039 }
B[8].abilities = {
    ["10N"] = {
        {n="Keleseth", a={
            {"Shadow Resonance","Summons a Dark Nucleus. The Nucleus channels Shadow Resonance into the nearest target within 15 yards.",71943},
            {"Shadow Resonance","Causes the target to suffer 1,000 Shadow damage every 3 seconds, and to take 35% less Shadow damage from all sources. Stacks (?).",71822},
            {"Shadow Lance","Inflicts 15,600 to 16,400 Shadow damage to his target. Empowered through Invocation of Blood.",71405,c={
                {"Invocation of Blood","Allows Keleseth to cast Empowered Shadow Lance.",70981,c={
                    {"Empowered Shadow Lance","Inflicts 78,000 to 82,000 Shadow damage to his target. Used instead of Shadow Lance when under the effect of Invocation of Blood.",71815}}}}}}},
        {n="Taldaram", a={
            {"Glittering Sparks","DoTs players in a frontal cone with Glittering Sparks, inflicting 3,230 to 3,570 Fire damage every 2 seconds for 8 seconds. Also reduces the movement speed of the affected targets by 20%.",71807},
            {"Conjure Flame","Conjures a ball of flames that flies through the air toward the target and explodes on impact. Empowered through Invocation of Blood.",71718,c={
                {"Invocation of Blood","Allows Taldaram to cast Conjure Empowered Flame.",70981,c={
                    {"Conjure Empowered Flame","Conjures an empowered ball of flames that flies through the air toward the target and explodes on impact. As it moves, the ball of flames does Fire damage to nearby players and shrinks in size. Used when under the effect of Invocation of Blood.",72040}}}}},
            {"Flames","Inflicts 7,500 Fire damage to all nearby players within 15 yards. Used when the ball of flames reaches its target.",71393},
            {"Flames","Inflicts 7,500 Fire damage to all nearby players within 15 yards. The more flames the balls discharges while traveling, the less damage on impact it will do. Used when the ball of flames reaches its target.",71393},
            {"Empowered Flare","Inflicts 1,000 Fire damage every 1 second to players within 10 yards.",71708}}},
        {n="Valanar", a={
            {"Kinetic Bomb","Summons a Kinetic Bomb. The bomb drifts toward the ground and explodes on contact. Every explosion sends the bomb back in the air and causes Kinetic Bomb explosion.",72053},
            {"Kinetic Bomb","Inflicts 9,000 to 11,000 physical damage and knocks players back in 50 yards wide area.",72052},
            {"Shock Vortex","Summons a Shock Vortex that does damage and knocks player within 13 yards back. Empowered through Invocation of Blood.",72037,c={
                {"Invocation of Blood","Allows Valanar to use Empowered Shock Vortex.",70981,c={
                    {"Empowered Shock Vortex","Summons Shock Vortex near all players within 30 yards. The vorticis inflict damage and knock the players back. Used instead of Shock Vortex when under the effect of Invocation of Blood.",72039}}}}},
            {"Shock Vortex","Inflicts 5,000 Physical damage and knocks players back.",72037},
            {"Shock Vortex","Inflicts 5,000 Physical damage and knocks players back.",72037}}},
    },
    ["10H"] = {
        {n="Keleseth", a={
            {"Shadow Resonance","Summons a Dark Nucleus. The Nucleus channels Shadow Resonance into the nearest target within 15 yards.",71943},
            {"Shadow Resonance","Causes the target to suffer 1,000 Shadow damage every 3 seconds, and to take 35% less Shadow damage from all sources. Stacks (?).",71822},
            {"Shadow Lance","Inflicts 18038 to 18962 Shadow damage to his target. Empowered through Invocation of Blood.",71405,c={
                {"Invocation of Blood","Allows Keleseth to cast Empowered Shadow Lance.",70981,c={
                    {"Empowered Shadow Lance","Inflicts 90188 to 94812 Shadow damage to his target. Used instead of Shadow Lance when under the effect of Invocation of Blood.",71815}}}}}}},
        {n="Taldaram", a={
            {"Glittering Sparks","DoTs players in a frontal cone with Glittering Sparks, inflicting 4180 to 4620 Fire damage every 2 seconds for 8 seconds. Also reduces the movement speed of the affected targets by 40%.",71807},
            {"Conjure Flame","Conjures a ball of flames that flies through the air toward the target and explodes on impact. Empowered through Invocation of Blood.",71718,c={
                {"Invocation of Blood","Allows Taldaram to cast Conjure Empowered Flame.",70981,c={
                    {"Conjure Empowered Flame","Conjures an empowered ball of flames that flies through the air toward the target and explodes on impact. As it moves, the ball of flames does Fire damage to nearby players and shrinks in size. Used when under the effect of Invocation of Blood.",72040}}}}},
            {"Flames","Inflicts 10000 Fire damage to all nearby players within 15 yards. Used when the ball of flames reaches its target.",71393},
            {"Flames","Inflicts 10000 Fire damage to all nearby players within 15 yards. The more flames the balls discharges while traveling, the less damage on impact it will do. Used when the ball of flames reaches its target.",71393},
            {"Empowered Flare","Inflicts 1500 Fire damage every 1 second to players within 10 yards.",71708}}},
        {n="Valanar", a={
            {"Kinetic Bomb","Summons a Kinetic Bomb. The bomb drifts toward the ground and explodes on contact. Every explosion sends the bomb back in the air and causes Kinetic Bomb explosion.",72053},
            {"Kinetic Bomb","Inflicts 16200 to 19800 physical damage and knocks players back in 50 yards wide area.",72052},
            {"Shock Vortex","Summons a Shock Vortex that does damage and knocks player within 13 yards back. Empowered through Invocation of Blood.",72037,c={
                {"Invocation of Blood","Allows Valanar to use Empowered Shock Vortex.",70981,c={
                    {"Empowered Shock Vortex","Summons Shock Vortex near all players within 30 yards. The vorticis inflict damage and knock the players back. Used instead of Shock Vortex when under the effect of Invocation of Blood.",72039}}}}},
            {"Shock Vortex","Inflicts 5,000 Physical damage and knocks players back.",72037},
            {"Shock Vortex","Inflicts 10000 Physical damage and knocks players back.",72037}}},
        {n="Heroic abilities", nameRU="Героические способности", a={
            {"Shadow Prison", "Moving builds up Shadow damage. Stop moving when it is safe to let the effect wear off.", 72999, nameRU = "Темница Тьмы", descRU = "При движении урон от тёмной магии нарастает. Остановитесь в безопасном месте, чтобы эффект спал.", nativeTooltip = true}}},
    },
    ["25N"] = {
        {n="Keleseth", a={
            {"Shadow Resonance","Summons a Dark Nucleus. The Nucleus channels Shadow Resonance into the nearest target within 15 yards.",71943},
            {"Shadow Resonance","Causes the target to suffer 1,000 Shadow damage every 3 seconds, and to take 35% less Shadow damage from all sources. Stacks (?).",71822},
            {"Shadow Lance","Inflicts 17063 to 17937 Shadow damage to his target. Empowered through Invocation of Blood.",71405,c={
                {"Invocation of Blood","Allows Keleseth to cast Empowered Shadow Lance.",70981,c={
                    {"Empowered Shadow Lance","Inflicts 85313 to 89687 Shadow damage to his target. Used instead of Shadow Lance when under the effect of Invocation of Blood.",71815}}}}}}},
        {n="Taldaram", a={
            {"Glittering Sparks","DoTs players in a frontal cone with Glittering Sparks, inflicting 3705 to 4095 Fire damage every 2 seconds for 8 seconds. Also reduces the movement speed of the affected targets by 20%.",71807},
            {"Conjure Flame","Conjures a ball of flames that flies through the air toward the target and explodes on impact. Empowered through Invocation of Blood.",71718,c={
                {"Invocation of Blood","Allows Taldaram to cast Conjure Empowered Flame.",70981,c={
                    {"Conjure Empowered Flame","Conjures an empowered ball of flames that flies through the air toward the target and explodes on impact. As it moves, the ball of flames does Fire damage to nearby players and shrinks in size. Used when under the effect of Invocation of Blood.",72040}}}}},
            {"Flames","Inflicts 10000 Fire damage to all nearby players within 15 yards. Used when the ball of flames reaches its target.",71393},
            {"Flames","Inflicts 10000 Fire damage to all nearby players within 15 yards. The more flames the balls discharges while traveling, the less damage on impact it will do. Used when the ball of flames reaches its target.",71393},
            {"Empowered Flare","Inflicts 1000 Fire damage every 1 second to players within 10 yards.",71708}}},
        {n="Valanar", a={
            {"Kinetic Bomb","Summons a Kinetic Bomb. The bomb drifts toward the ground and explodes on contact. Every explosion sends the bomb back in the air and causes Kinetic Bomb explosion.",72053},
            {"Kinetic Bomb","Inflicts 12600 to 15400 physical damage and knocks players back in 50 yards wide area.",72052},
            {"Shock Vortex","Summons a Shock Vortex that does damage and knocks player within 13 yards back. Empowered through Invocation of Blood.",72037,c={
                {"Invocation of Blood","Allows Valanar to use Empowered Shock Vortex.",70981,c={
                    {"Empowered Shock Vortex","Summons Shock Vortex near all players within 30 yards. The vorticis inflict damage and knock the players back. Used instead of Shock Vortex when under the effect of Invocation of Blood.",72039}}}}},
            {"Shock Vortex","Inflicts 10000 Physical damage and knocks players back.",72037},
            {"Shock Vortex","Inflicts 10000 Physical damage and knocks players back.",72037}}},
    },
    ["25H"] = {
        {n="Keleseth", a={
            {"Shadow Resonance","Summons a Dark Nucleus. The Nucleus channels Shadow Resonance into the nearest target within 15 yards.",71943},
            {"Shadow Resonance","Causes the target to suffer 1,000 Shadow damage every 3 seconds, and to take 35% less Shadow damage from all sources. Stacks (?).",71822},
            {"Shadow Lance","Inflicts 19013 to 19987 Shadow damage to his target. Empowered through Invocation of Blood.",71405,c={
                {"Invocation of Blood","Allows Keleseth to cast Empowered Shadow Lance.",70981,c={
                    {"Empowered Shadow Lance","Inflicts 95063 to 99937 Shadow damage to his target. Used instead of Shadow Lance when under the effect of Invocation of Blood.",71815}}}}}}},
        {n="Taldaram", a={
            {"Glittering Sparks","DoTs players in a frontal cone with Glittering Sparks, inflicting 4180 to 4620 Fire damage every 2 seconds for 8 seconds. Also reduces the movement speed of the affected targets by 40%.",71807},
            {"Conjure Flame","Conjures a ball of flames that flies through the air toward the target and explodes on impact. Empowered through Invocation of Blood.",71718,c={
                {"Invocation of Blood","Allows Taldaram to cast Conjure Empowered Flame.",70981,c={
                    {"Conjure Empowered Flame","Conjures an empowered ball of flames that flies through the air toward the target and explodes on impact. As it moves, the ball of flames does Fire damage to nearby players and shrinks in size. Used when under the effect of Invocation of Blood.",72040}}}}},
            {"Flames","Inflicts 12000 Fire damage to all nearby players within 15 yards. Used when the ball of flames reaches its target.",71393},
            {"Flames","Inflicts 12000 Fire damage to all nearby players within 15 yards. The more flames the balls discharges while traveling, the less damage on impact it will do. Used when the ball of flames reaches its target.",71393},
            {"Empowered Flare","Inflicts 1500 Fire damage every 1 second to players within 10 yards.",71708}}},
        {n="Valanar", a={
            {"Kinetic Bomb","Summons a Kinetic Bomb. The bomb drifts toward the ground and explodes on contact. Every explosion sends the bomb back in the air and causes Kinetic Bomb explosion.",72053},
            {"Kinetic Bomb","Inflicts 18000 to 22000 physical damage and knocks players back in 50 yards wide area.",72052},
            {"Shock Vortex","Summons a Shock Vortex that does damage and knocks player within 13 yards back. Empowered through Invocation of Blood.",72037,c={
                {"Invocation of Blood","Allows Valanar to use Empowered Shock Vortex.",70981,c={
                    {"Empowered Shock Vortex","Summons Shock Vortex near all players within 30 yards. The vorticis inflict damage and knock the players back. Used instead of Shock Vortex when under the effect of Invocation of Blood.",72039}}}}},
            {"Shock Vortex","Inflicts 12000 Physical damage and knocks players back.",72037},
            {"Shock Vortex","Inflicts 12000 Physical damage and knocks players back.",72037}}},
        {n="Heroic abilities", nameRU="Героические способности", a={
            {"Shadow Prison", "Moving builds up Shadow damage. Stop moving when it is safe to let the effect wear off.", 72999, nameRU = "Темница Тьмы", descRU = "При движении урон от тёмной магии нарастает. Остановитесь в безопасном месте, чтобы эффект спал.", nativeTooltip = true}}},
    },
}

B[9].health = { ["10N"]="14.2M", ["10H"]="18.9M", ["25N"]="59.4M", ["25H"]="71.3M" }
B[9].spellIds = { ["Shroud of Sorrow"]=70986, ["Delirious Slash"]=71623, ["Blood Mirror"]=70821, ["Vampiric Bite"]=71726, ["Essence of the Blood Queen"]=70867, ["Frenzied Bloodthirst"]=70877, ["Uncontrollable Frenzy"]=70923, ["Pact of the Darkfallen"]=71340, ["Swarming Shadows"]=71265, ["Twilight Bloodbolt"]=71446, ["Bloodbolt Whirl"]=71772 }
B[9].abilities = {
    ["10N"] = {
        {n="Phase 1: Ground", a={
            {"Shroud of Sorrow","An aura of sorrow and despair emanates from the caster, inflicting 4500 Shadow damage every 2 sec. to nearby enemies.",70986},
            {"Delirious Slash","Inflicts 50% of weapon damage to an enemy and causes it to bleed for 4500 to 5500 damage per application every 3 sec. for 15 sec.",71623},
            {"Blood Mirror","Causes the player closest to the tank to take 100% of the damage done to tank as Shadow damage.",70821,x=71510},
            {"Vampiric Bite","Inflicts 12,025 to 13,975 physical damage to a target, granting them Essence of the Blood Queen",71726,c={
                {"Essence of the Blood Queen","Increases damage by 100%, and causes attacks to heal the player for 15% of the damage done, as well as cause no threat. Causes Frenzied Bloodthirst after 75 seconds.",70867,c={
                    {"Frenzied Bloodthirst","Causes Uncontrollable Frenzy after 15 seconds, giving Lana'thel control over the target, unless the player bites a friendly target. Biting another player refreshes the duration of Essence of the Blood Queen to 60 seconds, and also grants the debuff to the bitten player.",70877}}}}},
            {"Pact of the Darkfallen","Links a number of players together, causing them to inflict 3,500 Shadow damage every 1 second to non-linked players within 10 yards. This effect expires when all linked targets are within 5 yards of each other.",71340},
            {"Swarming Shadows","The affected player spawns a mass of shadows every 1 second for 6 seconds. Each mass inflicts 2,313 to 2,687 shadow damage every 1 second to all targets within it.",71265},
            {"Twilight Bloodbolt","Inflicts 9,250 to 10,750 shadow damage to a target and other players within 6 yards.",71446}}},
        {n="Phase 2: Air", a={
            {"Bloodbolt Whirl","Shoots a lot of Twilight Bloodbolts to random players for 6 seconds.",71772}}},
    },
    ["10H"] = {
        {n="Phase 1: Ground", a={
            {"Shroud of Sorrow","An aura of sorrow and despair emanates from the caster, inflicting 4500 Shadow damage every 2 sec. to nearby enemies.",70986},
            {"Delirious Slash","Inflicts 50% of weapon damage to an enemy and causes it to bleed for 6125 to 7875 damage per application every 3 sec. for 15 sec.",71623},
            {"Blood Mirror","Causes the player closest to the tank to take 100% of the damage done to tank as Shadow damage.",70821,x=71510},
            {"Vampiric Bite","Inflicts 10175 to 11825 physical damage to a target, granting them Essence of the Blood Queen",71726,c={
                {"Essence of the Blood Queen","Increases damage by 100%, and causes attacks to heal the player for 15% of the damage done, as well as cause no threat. Causes Frenzied Bloodthirst after 60 seconds.",70867,c={
                    {"Frenzied Bloodthirst","Causes Uncontrollable Frenzy after 15 seconds, giving Lana'thel control over the target, unless the player bites a friendly target. Biting another player refreshes the duration of Essence of the Blood Queen to 60 seconds, and also grants the debuff to the bitten player.",70877}}}}},
            {"Pact of the Darkfallen","Links a number of players together, causing them to inflict 3,500 Shadow damage every 1 second to non-linked players within 10 yards. This effect expires when all linked targets are within 5 yards of each other.",71340},
            {"Swarming Shadows","The affected player spawns a mass of shadows every 1 second for 6 seconds. Each mass inflicts 2,313 to 2,687 shadow damage every 1 second to all targets within it.",71265},
            {"Twilight Bloodbolt","Inflicts 14250 to 15750 shadow damage to a target and other players within 6 yards.",71446}}},
        {n="Phase 2: Air", a={
            {"Bloodbolt Whirl","Shoots a lot of Twilight Bloodbolts to random players for 6 seconds.",71772}}},
        {n="Heroic abilities", nameRU="Героические способности", a={
            {"Presence of the Darkfallen", "The queen's raid-wide aura grows stronger as more players become vampires.", 70995, nameRU = "Присутствие омрачённых", descRU = "Чем больше вампиров в рейде, тем выше урон ауры королевы.", nativeTooltip = true}}},
    },
    ["25N"] = {
        {n="Phase 1: Ground", a={
            {"Shroud of Sorrow","An aura of sorrow and despair emanates from the caster, inflicting 4500 Shadow damage every 2 sec. to nearby enemies.",70986},
            {"Delirious Slash","Inflicts 50% of weapon damage to an enemy and causes it to bleed for 4500 to 5500 damage per application every 3 sec. for 15 sec.",71623},
            {"Blood Mirror","Causes the player closest to the tank to take 100% of the damage done to tank as Shadow damage.",70821,x=71510},
            {"Vampiric Bite","Inflicts 12,025 to 13,975 physical damage to a target, granting them Essence of the Blood Queen",71726,c={
                {"Essence of the Blood Queen","Increases damage by 100%, and causes attacks to heal the player for 15% of the damage done, as well as cause no threat. Causes Frenzied Bloodthirst after 60 seconds.",70867,c={
                    {"Frenzied Bloodthirst","Causes Uncontrollable Frenzy after 15 seconds, giving Lana'thel control over the target, unless the player bites a friendly target. Biting another player refreshes the duration of Essence of the Blood Queen to 60 seconds, and also grants the debuff to the bitten player.",70877}}}}},
            {"Pact of the Darkfallen","Links a number of players together, causing them to inflict 3,500 Shadow damage every 1 second to non-linked players within 10 yards. This effect expires when all linked targets are within 5 yards of each other.",71340},
            {"Swarming Shadows","The affected player spawns a mass of shadows every 1 second for 6 seconds. Each mass inflicts 2,313 to 2,687 shadow damage every 1 second to all targets within it.",71265},
            {"Twilight Bloodbolt","Inflicts 9,250 to 10,750 shadow damage to a target and other players within 6 yards.",71446}}},
        {n="Phase 2: Air", a={
            {"Bloodbolt Whirl","Shoots a lot of Twilight Bloodbolts to random players for 6 seconds.",71772}}},
    },
    ["25H"] = {
        {n="Phase 1: Ground", a={
            {"Shroud of Sorrow","An aura of sorrow and despair emanates from the caster, inflicting 4500 Shadow damage every 2 sec. to nearby enemies.",70986},
            {"Delirious Slash","Inflicts 50% of weapon damage to an enemy and causes it to bleed for 7000 to 9000 damage per application every 3 sec. for 15 sec.",71623},
            {"Blood Mirror","Causes the player closest to the tank to take 100% of the damage done to tank as Shadow damage.",70821,x=71510},
            {"Vampiric Bite","Inflicts 10175 to 11825 physical damage to a target, granting them Essence of the Blood Queen",71726,c={
                {"Essence of the Blood Queen","Increases damage by 100%, and causes attacks to heal the player for 15% of the damage done, as well as cause no threat. Causes Frenzied Bloodthirst after 60 seconds.",70867,c={
                    {"Frenzied Bloodthirst","Causes Uncontrollable Frenzy after 15 seconds, giving Lana'thel control over the target, unless the player bites a friendly target. Biting another player refreshes the duration of Essence of the Blood Queen to 60 seconds, and also grants the debuff to the bitten player.",70877}}}}},
            {"Pact of the Darkfallen","Links a number of players together, causing them to inflict 3,500 Shadow damage every 1 second to non-linked players within 10 yards. This effect expires when all linked targets are within 5 yards of each other.",71340},
            {"Swarming Shadows","The affected player spawns a mass of shadows every 1 second for 6 seconds. Each mass inflicts 2,313 to 2,687 shadow damage every 1 second to all targets within it.",71265},
            {"Twilight Bloodbolt","Inflicts 16150 to 17850 shadow damage to a target and other players within 6 yards.",71446}}},
        {n="Phase 2: Air", a={
            {"Bloodbolt Whirl","Shoots a lot of Twilight Bloodbolts to random players for 6 seconds.",71772}}},
        {n="Heroic abilities", nameRU="Героические способности", a={
            {"Presence of the Darkfallen", "The queen's raid-wide aura grows stronger as more players become vampires.", 70995, nameRU = "Присутствие омрачённых", descRU = "Чем больше вампиров в рейде, тем выше урон ауры королевы.", nativeTooltip = true}}},
    },
}

B[10].spellIds = { ["Summon Nightmare Portal"]=72482, ["Emerald Vigor"]=70873, ["Dreamwalker's Rage"]=71189, ["Frostbolt Volley"]=70759, ["Mana Void"]=71179, ["Column of Frost"]=70702, ["Lay Waste"]=69325, ["Fireball"]=70754, ["Suppression"]=70588, ["Corrosion"]=70751, ["Acid Burst"]=70744, ["Gut Spray"]=70633, ["Flesh Rot"]=72963 }
B[10].abilities = {
    ["10N"] = {
        {a={
            {"Summon Nightmare Portal","Summons 3 portals to the Emerald Dream. Players that take the portals will be phased out of the room, and enter the Emerald Dream. Players will be phased out of the Dream 15 seconds after entering it.",72482},
            {"Nightmare Clouds","Flying through a Nightmare Cloud inside the Emerald Dream grants Emerald Vigor to nearby players.",nil,c={
                {"Emerald Vigor","Regenerates 200 mana per 3 seconds, and increases damage and healing by 10% per application. Lasts 35 seconds.",70873}}},
            {"Dreamwalker's Rage","Inflicts 10,000,000 damage to all enemies. Used by Valithria when she is fully healed, and marks the encounter as over.",71189}}},
        {n="Adds: Risen Archmages", a={
            {"Frostbolt Volley","Inflicts 2,828 to 3,172 Frost damage to all enemies within 40 yards, reducing their movement speed by 50% for 8 seconds.",70759},
            {"Mana Void","Summons a Mana Void, which drains 800 mana every 1 second to players within 6 yards.",71179},
            {"Column of Frost","Inflicts 11,310 to 12,690 Frost damage to all enemies within 3 yards of the marked location. Also knocks players high into the air.",70702}}},
        {n="Blazing Skeletons", a={
            {"Lay Waste","Inflicts 3,770 to 4,230 Fire damage to all enemies every 2 sec for 12 seconds.",69325},
            {"Fireball","Inflicts 3,299 to 3,701 Fire damage to a target.",70754}}},
        {n="Suppressors", a={
            {"Suppression","Reduces the healing done to the target by 10% per application. Channeled.",70588}}},
        {n="Blistering Zombies", a={
            {"Corrosion","Applies Corrosion every time a hit lands on a target. Corrosion inflicts 2,000 Nature damage every 3 seconds for 6 seconds and reduces armor by 10%, per application. Stacks up to 5 times.",70751},
            {"Acid Burst","Inflicts 9,425 to 10,575 Nature damage instantly and 750 Nature damage every 1 second for 20 seconds to all enemies within 15 yards.",70744}}},
        {n="Gluttonous Abominations", a={
            {"Gut Spray","Inflicts 14,138 to 15,862 Nature damage instantly and 3,000 every 1 second for 12 seconds. Also increases Physical damage taken by 25%.",70633},
            {"Rot Worm","Spawned by Gluttonous Abominations when they die.",nil},
            {"Flesh Rot","Inflicts 125 Nature damage every second for 8 seconds. Applied every time the worms hit a target.",72963}}},
    },
    ["10H"] = {
        {a={
            {"Summon Nightmare Portal","Summons 3 portals to the Emerald Dream. Players that take the portals will be phased out of the room, and enter the Emerald Dream. Players will be phased out of the Dream 15 seconds after entering it.",72482},
            {"Nightmare Clouds","Flying through a Nightmare Cloud inside the Emerald Dream grants Twisted Nightmares to nearby players.",nil,descRU="Союзники рядом с облаком получают эффект изощрённых кошмаров.",c={
                {"Twisted Nightmares", "Nightmare clouds strengthen healing and mana regeneration, but their stacking effect also hurts the healer.", 71941, nameRU = "Изощренные кошмары", descRU = "Облака усиливают исцеление и восполняют ману. С каждым новым зарядом растёт и урон по лекарю.", nativeTooltip = true}}},
            {"Dreamwalker's Rage","Inflicts 10,000,000 damage to all enemies. Used by Valithria when she is fully healed, and marks the encounter as over.",71189}}},
        {n="Adds: Risen Archmages", a={
            {"Frostbolt Volley","Inflicts 3535 to 3965 Frost damage to all enemies within 40 yards, reducing their movement speed by 50% for 8 seconds.",70759},
            {"Mana Void","Summons a Mana Void, which drains 800 mana every 1 second to players within 6 yards.",71179},
            {"Column of Frost","Inflicts 14138 to 15862 Frost damage to all enemies within 3 yards of the marked location. Also knocks players high into the air.",70702}}},
        {n="Blazing Skeletons", a={
            {"Lay Waste","Inflicts 4713 to 5287 Fire damage to all enemies every 2 sec for 12 seconds.",69325},
            {"Fireball","Inflicts 4242 to 4758 Fire damage to a target.",70754}}},
        {n="Suppressors", a={
            {"Suppression","Reduces the healing done to the target by 10% per application. Channeled.",70588}}},
        {n="Blistering Zombies", a={
            {"Corrosion","Applies Corrosion every time a hit lands on a target. Corrosion inflicts 2500 Nature damage every 3 seconds for 6 seconds and reduces armor by 10%, per application. Stacks up to 5 times.",70751},
            {"Acid Burst","Inflicts 11782 to 13218 Nature damage instantly and 900 Nature damage every 1 second for 20 seconds to all enemies within 15 yards.",70744}}},
        {n="Gluttonous Abominations", a={
            {"Gut Spray","Inflicts 11782 to 13218 Nature damage instantly and 2500 every 1 second for 12 seconds. Also increases Physical damage taken by 25%.",70633},
            {"Rot Worm","Spawned by Gluttonous Abominations when they die.",nil},
            {"Flesh Rot","Inflicts 200 Nature damage every second for 8 seconds. Applied every time the worms hit a target.",72963}}},
    },
    ["25N"] = {
        {a={
            {"Summon Nightmare Portal","Summons 3 portals to the Emerald Dream. Players that take the portals will be phased out of the room, and enter the Emerald Dream. Players will be phased out of the Dream 15 seconds after entering it.",72482},
            {"Nightmare Clouds","Flying through a Nightmare Cloud inside the Emerald Dream grants Emerald Vigor to nearby players.",nil,c={
                {"Emerald Vigor","Regenerates 200 mana per 3 seconds, and increases damage and healing by 10% per application. Lasts 35 seconds.",70873}}},
            {"Dreamwalker's Rage","Inflicts 10,000,000 damage to all enemies. Used by Valithria when she is fully healed, and marks the encounter as over.",71189}}},
        {n="Adds: Risen Archmages", a={
            {"Frostbolt Volley","Inflicts 3770 to 4230 Frost damage to all enemies within 40 yards, reducing their movement speed by 50% for 8 seconds.",70759},
            {"Mana Void","Summons a Mana Void, which drains 800 mana every 1 second to players within 6 yards.",71179},
            {"Column of Frost","Inflicts 14138 to 15862 Frost damage to all enemies within 3 yards of the marked location. Also knocks players high into the air.",70702}}},
        {n="Blazing Skeletons", a={
            {"Lay Waste","Inflicts 5655 to 6345 Fire damage to all enemies every 2 sec for 12 seconds.",69325},
            {"Fireball","Inflicts 4713 to 5287 Fire damage to a target.",70754}}},
        {n="Suppressors", a={
            {"Suppression","Reduces the healing done to the target by 10% per application. Channeled.",70588}}},
        {n="Blistering Zombies", a={
            {"Corrosion","Applies Corrosion every time a hit lands on a target. Corrosion inflicts 2500 Nature damage every 3 seconds for 6 seconds and reduces armor by 10%, per application. Stacks up to 5 times.",70751},
            {"Acid Burst","Inflicts 14138 to 15862 Nature damage instantly and 750 Nature damage every 1 second for 20 seconds to all enemies within 15 yards.",70744}}},
        {n="Gluttonous Abominations", a={
            {"Gut Spray","Inflicts 14138 to 15862 Nature damage instantly and 3,000 every 1 second for 12 seconds. Also increases Physical damage taken by 25%.",70633},
            {"Rot Worm","Spawned by Gluttonous Abominations when they die.",nil},
            {"Flesh Rot","Inflicts 200 Nature damage every second for 8 seconds. Applied every time the worms hit a target.",72963}}},
    },
    ["25H"] = {
        {a={
            {"Summon Nightmare Portal","Summons 3 portals to the Emerald Dream. Players that take the portals will be phased out of the room, and enter the Emerald Dream. Players will be phased out of the Dream 15 seconds after entering it.",72482},
            {"Nightmare Clouds","Flying through a Nightmare Cloud inside the Emerald Dream grants Twisted Nightmares to nearby players.",nil,descRU="Союзники рядом с облаком получают эффект изощрённых кошмаров.",c={
                {"Twisted Nightmares", "Nightmare clouds strengthen healing and mana regeneration, but their stacking effect also hurts the healer.", 71941, nameRU = "Изощренные кошмары", descRU = "Облака усиливают исцеление и восполняют ману. С каждым новым зарядом растёт и урон по лекарю.", nativeTooltip = true}}},
            {"Dreamwalker's Rage","Inflicts 10,000,000 damage to all enemies. Used by Valithria when she is fully healed, and marks the encounter as over.",71189}}},
        {n="Adds: Risen Archmages", a={
            {"Frostbolt Volley","Inflicts 4713 to 5287 Frost damage to all enemies within 40 yards, reducing their movement speed by 50% for 8 seconds.",70759},
            {"Mana Void","Summons a Mana Void, which drains 800 mana every 1 second to players within 6 yards.",71179},
            {"Column of Frost","Inflicts 17672 to 19828 Frost damage to all enemies within 3 yards of the marked location. Also knocks players high into the air.",70702}}},
        {n="Blazing Skeletons", a={
            {"Lay Waste","Inflicts 5891 to 6609 Fire damage to all enemies every 2 sec for 12 seconds.",69325},
            {"Fireball","Inflicts 5891 to 6609 Fire damage to a target.",70754}}},
        {n="Suppressors", a={
            {"Suppression","Reduces the healing done to the target by 10% per application. Channeled.",70588}}},
        {n="Blistering Zombies", a={
            {"Corrosion","Applies Corrosion every time a hit lands on a target. Corrosion inflicts 3125 Nature damage every 3 seconds for 6 seconds and reduces armor by 10%, per application. Stacks up to 5 times.",70751},
            {"Acid Burst","Inflicts 17672 to 19828 Nature damage instantly and 1250 Nature damage every 1 second for 20 seconds to all enemies within 15 yards.",70744}}},
        {n="Gluttonous Abominations", a={
            {"Gut Spray","Inflicts 17672 to 19828 Nature damage instantly and 3750 every 1 second for 12 seconds. Also increases Physical damage taken by 25%.",70633},
            {"Rot Worm","Spawned by Gluttonous Abominations when they die.",nil},
            {"Flesh Rot","Inflicts 250 Nature damage every second for 8 seconds. Applied every time the worms hit a target.",72963}}},
    },
}

B[11].health = { ["10N"]="11.2M", ["10H"]="13.9M", ["25N"]="38.3M", ["25H"]="46M" }
B[11].spellIds = { ["Frost Aura"]=70084, ["Cleave"]=19983, ["Tail Smash"]=71077, ["Frost Breath"]=69649, ["Permeating Chill"]=70107, ["Chilled to the Bone"]=70106, ["Unchained Magic"]=69762, ["Instability"]=69766, ["Icy Grip"]=70117, ["Blistering Cold"]=70123, ["Frost Beacon"]=70126, ["Ice Tomb"]=70157, ["Asphyxiation"]=71665, ["Frost Bomb"]=70521, ["Mystic Buffet"]=70128 }
B[11].abilities = {
    ["10N"] = {
        {n="Phase 1: Land", a={
            {"Frost Aura","Inflicts 3,000 Frost damage to the entire raid every 3 seconds.",70084},
            {"Cleave","Inflicts normal damage +50 to up to 10 enemies in front of Sindragosa.",19983},
            {"Tail Smash","Inflicts 11,250 to 18,750 damage on enemies within 16 yards of the tail's impact point, knocking them back.",71077},
            {"Frost Breath","Inflicts 27,750 to 32,250 Frost damage to enemies in a 60 yard cone in front of Sindragosa. Also reduces movement speed by 15% and attack speed by 50%, stacking. Lasts 4 seconds.",69649},
            {"Permeating Chill","Physical attacks against Sindragosa have 20% chance to debuff the attacker with Chilled to the Bone, inflicting 1,000 Frost damage every 2 seconds for 8 seconds, per application.",70107},
            {"Unchained Magic","Causes every spell cast to backlash with Instability after 5 seconds, inflicting 2,000 Arcane damage. Multiple spells cast while the debuff is up will cause multiple backlashes.",69762},
            {"Icy Grip","Pulls all players in melee range. Cast immediately before Blistering Cold.",70117,c={
                {"Blistering Cold","Inflicts 30,000 Frost damage to all enemies within 25 yards. The 5-seconds cast starts immediately after an Icy Grip.",70123}}}}},
        {n="Phase 2: Air", a={
            {"Frost Beacon","Marks 2 players for imprisonment by Ice Tomb after 7 seconds.",70126},
            {"Ice Tomb","Inflicts 15,600 to 16,400 Frost damage to the target and imprisons all players within 10 yards in an Ice Tomb. While imprisoned, players take 8% of their maximum health as damage through Asphyxiation.",70157},
            {"Frost Bomb","Inflicts 23,563 to 26,437 Frost damage to all players within line of sight. 4 Frost Bombs will be cast before the phase ends.",70521}}},
        {n="Phase 3: Land", a={
            {"Frost Aura","Inflicts 3,000 Frost damage to the entire raid every 3 seconds.",70084},
            {"Cleave","Inflicts normal damage +50 to up to 10 enemies in front of Sindragosa.",19983},
            {"Tail Smash","Inflicts 11,250 to 18,750 damage on enemies within 16 yards of the tail's impact point, knocking them back.",71077},
            {"Frost Breath","Inflicts 27,750 to 32,250 Frost damage to enemies in a 60 yard cone in front of Sindragosa. Also reduces movement speed by 15% and attack speed by 50%, stacking. Lasts 4 seconds.",69649},
            {"Permeating Chill","Physical attacks against Sindragosa have 20% chance to debuff the attacker with Chilled to the Bone, inflicting 1,000 Frost damage every 2 seconds for 8 seconds, per application.",70107},
            {"Unchained Magic","Causes every spell cast to backlash with Instability after 5 seconds, inflicting 2,000 Arcane damage. Multiple spells cast while the debuff is up will cause multiple backlashes.",69762},
            {"Icy Grip","Pulls all players in melee range. Cast immediately before Blistering Cold.",70117,c={
                {"Blistering Cold","Inflicts 30,000 Frost damage to all enemies within 25 yards. The 5-seconds cast starts immediately after an Icy Grip.",70123}}},
            {"Mystic Buffet","Increases magic damage taken by 15% per application. Applied to all players within line of sight every 5 seconds.",70128}}},
    },
    ["10H"] = {
        {n="Phase 1: Land", a={
            {"Frost Aura","Inflicts 3750 Frost damage to the entire raid every 3 seconds.",70084},
            {"Cleave","Inflicts normal damage +50 to up to 10 enemies in front of Sindragosa.",19983},
            {"Tail Smash","Inflicts 11,250 to 18,750 damage on enemies within 16 yards of the tail's impact point, knocking them back.",71077},
            {"Frost Breath","Inflicts 37000 to 43000 Frost damage to enemies in a 60 yard cone in front of Sindragosa. Also reduces movement speed by 15% and attack speed by 50%, stacking. Lasts 4 seconds.",69649},
            {"Permeating Chill","Physical attacks against Sindragosa have 20% chance to debuff the attacker with Chilled to the Bone, inflicting 1,000 Frost damage every 2 seconds for 8 seconds, per application.",70107},
            {"Unchained Magic","Causes every spell cast to backlash with Instability after 5 seconds, inflicting 2,000 Arcane damage. Multiple spells cast while the debuff is up will cause multiple backlashes.",69762},
            {"Icy Grip","Pulls all players in melee range. Cast immediately before Blistering Cold.",70117,c={
                {"Blistering Cold","Inflicts 45000 Frost damage to all enemies within 25 yards. The 5-seconds cast starts immediately after an Icy Grip.",70123}}}}},
        {n="Phase 2: Air", a={
            {"Frost Beacon","Marks 2 players for imprisonment by Ice Tomb after 7 seconds.",70126},
            {"Ice Tomb","Inflicts 15,600 to 16,400 Frost damage to the target and imprisons all players within 10 yards in an Ice Tomb. While imprisoned, players take 8% of their maximum health as damage through Asphyxiation.",70157},
            {"Frost Bomb","Inflicts 23,563 to 26,437 Frost damage to all players within line of sight. 4 Frost Bombs will be cast before the phase ends.",70521}}},
        {n="Phase 3: Land", a={
            {"Frost Aura","Inflicts 3750 Frost damage to the entire raid every 3 seconds.",70084},
            {"Cleave","Inflicts normal damage +50 to up to 10 enemies in front of Sindragosa.",19983},
            {"Tail Smash","Inflicts 11,250 to 18,750 damage on enemies within 16 yards of the tail's impact point, knocking them back.",71077},
            {"Frost Breath","Inflicts 37000 to 43000 Frost damage to enemies in a 60 yard cone in front of Sindragosa. Also reduces movement speed by 15% and attack speed by 50%, stacking. Lasts 4 seconds.",69649},
            {"Permeating Chill","Physical attacks against Sindragosa have 20% chance to debuff the attacker with Chilled to the Bone, inflicting 1,000 Frost damage every 2 seconds for 8 seconds, per application.",70107},
            {"Unchained Magic","Causes every spell cast to backlash with Instability after 5 seconds, inflicting 2,000 Arcane damage. Multiple spells cast while the debuff is up will cause multiple backlashes.",69762},
            {"Icy Grip","Pulls all players in melee range. Cast immediately before Blistering Cold.",70117,c={
                {"Blistering Cold","Inflicts 45000 Frost damage to all enemies within 25 yards. The 5-seconds cast starts immediately after an Icy Grip.",70123}}},
            {"Mystic Buffet","Increases magic damage taken by 15% per application. Applied to all players within line of sight every 5 seconds.",70128}}},
    },
    ["25N"] = {
        {n="Phase 1: Land", a={
            {"Frost Aura","Inflicts 3750 Frost damage to the entire raid every 3 seconds.",70084},
            {"Cleave","Inflicts normal damage +50 to up to 10 enemies in front of Sindragosa.",19983},
            {"Tail Smash","Inflicts 11,250 to 18,750 damage on enemies within 16 yards of the tail's impact point, knocking them back.",71077},
            {"Frost Breath","Inflicts 37000 to 43000 Frost damage to enemies in a 60 yard cone in front of Sindragosa. Also reduces movement speed by 15% and attack speed by 50%, stacking. Lasts 4 seconds.",69649},
            {"Permeating Chill","Physical attacks against Sindragosa have 20% chance to debuff the attacker with Chilled to the Bone, inflicting 1,000 Frost damage every 2 seconds for 8 seconds, per application.",70107},
            {"Unchained Magic","Causes every spell cast to backlash with Instability after 5 seconds, inflicting 2,000 Arcane damage. Multiple spells cast while the debuff is up will cause multiple backlashes.",69762},
            {"Icy Grip","Pulls all players in melee range. Cast immediately before Blistering Cold.",70117,c={
                {"Blistering Cold","Inflicts 35000 Frost damage to all enemies within 25 yards. The 5-seconds cast starts immediately after an Icy Grip.",70123}}}}},
        {n="Phase 2: Air", a={
            {"Frost Beacon","Marks 2 players for imprisonment by Ice Tomb after 7 seconds.",70126},
            {"Ice Tomb","Inflicts 15,600 to 16,400 Frost damage to the target and imprisons all players within 10 yards in an Ice Tomb. While imprisoned, players take 8% of their maximum health as damage through Asphyxiation.",70157},
            {"Frost Bomb","Inflicts 23,563 to 26,437 Frost damage to all players within line of sight. 4 Frost Bombs will be cast before the phase ends.",70521}}},
        {n="Phase 3: Land", a={
            {"Frost Aura","Inflicts 3750 Frost damage to the entire raid every 3 seconds.",70084},
            {"Cleave","Inflicts normal damage +50 to up to 10 enemies in front of Sindragosa.",19983},
            {"Tail Smash","Inflicts 11,250 to 18,750 damage on enemies within 16 yards of the tail's impact point, knocking them back.",71077},
            {"Frost Breath","Inflicts 37000 to 43000 Frost damage to enemies in a 60 yard cone in front of Sindragosa. Also reduces movement speed by 15% and attack speed by 50%, stacking. Lasts 4 seconds.",69649},
            {"Permeating Chill","Physical attacks against Sindragosa have 20% chance to debuff the attacker with Chilled to the Bone, inflicting 1,000 Frost damage every 2 seconds for 8 seconds, per application.",70107},
            {"Unchained Magic","Causes every spell cast to backlash with Instability after 5 seconds, inflicting 2,000 Arcane damage. Multiple spells cast while the debuff is up will cause multiple backlashes.",69762},
            {"Icy Grip","Pulls all players in melee range. Cast immediately before Blistering Cold.",70117,c={
                {"Blistering Cold","Inflicts 35000 Frost damage to all enemies within 25 yards. The 5-seconds cast starts immediately after an Icy Grip.",70123}}},
            {"Mystic Buffet","Increases magic damage taken by 15% per application. Applied to all players within line of sight every 5 seconds.",70128}}},
    },
    ["25H"] = {
        {n="Phase 1: Land", a={
            {"Frost Aura","Inflicts 4500 Frost damage to the entire raid every 3 seconds.",70084},
            {"Cleave","Inflicts normal damage +50 to up to 10 enemies in front of Sindragosa.",19983},
            {"Tail Smash","Inflicts 11,250 to 18,750 damage on enemies within 16 yards of the tail's impact point, knocking them back.",71077},
            {"Frost Breath","Inflicts 55500 to 64500 Frost damage to enemies in a 60 yard cone in front of Sindragosa. Also reduces movement speed by 15% and attack speed by 50%, stacking. Lasts 4 seconds.",69649},
            {"Permeating Chill","Physical attacks against Sindragosa have 20% chance to debuff the attacker with Chilled to the Bone, inflicting 1,000 Frost damage every 2 seconds for 8 seconds, per application.",70107},
            {"Unchained Magic","Causes every spell cast to backlash with Instability after 5 seconds, inflicting 2,000 Arcane damage. Multiple spells cast while the debuff is up will cause multiple backlashes.",69762},
            {"Icy Grip","Pulls all players in melee range. Cast immediately before Blistering Cold.",70117,c={
                {"Blistering Cold","Inflicts 60000 Frost damage to all enemies within 25 yards. The 5-seconds cast starts immediately after an Icy Grip.",70123}}}}},
        {n="Phase 2: Air", a={
            {"Frost Beacon","Marks 2 players for imprisonment by Ice Tomb after 7 seconds.",70126},
            {"Ice Tomb","Inflicts 15,600 to 16,400 Frost damage to the target and imprisons all players within 10 yards in an Ice Tomb. While imprisoned, players take 8% of their maximum health as damage through Asphyxiation.",70157},
            {"Frost Bomb","Inflicts 23,563 to 26,437 Frost damage to all players within line of sight. 4 Frost Bombs will be cast before the phase ends.",70521}}},
        {n="Phase 3: Land", a={
            {"Frost Aura","Inflicts 4500 Frost damage to the entire raid every 3 seconds.",70084},
            {"Cleave","Inflicts normal damage +50 to up to 10 enemies in front of Sindragosa.",19983},
            {"Tail Smash","Inflicts 11,250 to 18,750 damage on enemies within 16 yards of the tail's impact point, knocking them back.",71077},
            {"Frost Breath","Inflicts 55500 to 64500 Frost damage to enemies in a 60 yard cone in front of Sindragosa. Also reduces movement speed by 15% and attack speed by 50%, stacking. Lasts 4 seconds.",69649},
            {"Permeating Chill","Physical attacks against Sindragosa have 20% chance to debuff the attacker with Chilled to the Bone, inflicting 1,000 Frost damage every 2 seconds for 8 seconds, per application.",70107},
            {"Unchained Magic","Causes every spell cast to backlash with Instability after 5 seconds, inflicting 2,000 Arcane damage. Multiple spells cast while the debuff is up will cause multiple backlashes.",69762},
            {"Icy Grip","Pulls all players in melee range. Cast immediately before Blistering Cold.",70117,c={
                {"Blistering Cold","Inflicts 60000 Frost damage to all enemies within 25 yards. The 5-seconds cast starts immediately after an Icy Grip.",70123}}},
            {"Mystic Buffet","Increases magic damage taken by 15% per application. Applied to all players within line of sight every 5 seconds.",70128}}},
    },
}

B[12].health = { ["10N"]="17.5M", ["10H"]="29.5M", ["25N"]="61M", ["25H"]="103.2M" }
B[12].spellIds = { ["Summon Shambling Horror"]=70372, ["Shockwave"]=72149, ["Enrage"]=72143, ["Summon Drudge Ghouls"]=70358, ["Infest"]=70541, ["Necrotic Plague"]=70337, ["Plague Siphon"]=74074, ["Summon Val'kyr"]=69037, ["Wings of the Damned"]=74352, ["Soul Reaper"]=69409, ["Defile"]=72754, ["Harvest Soul"]=68980, ["Vile Spirits"]=70498, ["Spirit Burst"]=70503, ["Light's Favor"]=69382, ["Restore Soul"]=72595, ["Soul Rip"]=69397, ["Dark Hunger"]=69383, ["Harvested Soul"]=73028, ["Remorseless Winter"]=68981, ["Pain and Suffering"]=72133, ["Summon Ice Sphere"]=69103, ["Ice Pulse"]=69099, ["Ice Burst"]=69108, ["Raging Spirit"]=69200, ["Soul Shriek"]=69242, ["Quake"]=72262, ["Summon Shadow Trap"]=73539, ["Life Siphon"]=73488, ["Shadow Trap"]=73529 }
B[12].abilities = {
    ["10N"] = {
        {n="Phase 1: 100% - 70%", a={
            {"Summon Shambling Horror","Summons 1 Shambling Horror.",70372,c={
                {"Shockwave","Used by the Shambling Horrors. Inflicts 150% weapon damage to all targets in a frontal cone.",72149},
                {"Enrage","Increases the Shambling Horror's damage by 200% for 6 seconds. Enrage effect.",72143}}},
            {"Summon Drudge Ghouls","Summons 3 Drudge Ghouls.",70358},
            {"Infest","Inflicts 6,598 to 7,402 Shadow damage to the entire raid. In addition, affected targets will take increasingly higher Shadow damage every 1 second, starting at 1,000. Secondary effect is removed when the target is at more than 90% health.",70541},
            {"Necrotic Plague","A disease that inflicts 50,000 Shadow damage every 5 seconds for 15 seconds. If the effect ends (it expires, host dies, or is removed with a spell), the plague will jump to another target. If the effect is removed with a spell, the plague will lose a stack; if the target dies while affected, it will gain a stack. Whenever the plague jumps, the Lich King gains a stack of Plague Siphon.",70337,c={
                {"Plague Siphon","Increases all damage done by 2% application. Applied to the Lich King whenever Necrotic Plague jumps.",74074}}}}},
        {n="Phase 2: 70% - 40%", a={
            {"Summon Val'kyr","Summons a Val'kyr Shadowguard.",69037,c={
                {"Grab","Grabs a random player and slowly carries them away from the platform. If not killed before she leaves the Frozen Throne, the Val'kyr will drop her target to their death.",nil},
                {"Wings of the Damned","Unable to be slowed by more than 50%.",74352}}},
            {"Infest","Inflicts 6,598 to 7,402 Shadow damage to the entire raid. In addition, affected targets will take increasingly higher Shadow damage every 1 second, starting at 1,000. Secondary effect is removed when the target is at more than 90% health.",70541},
            {"Soul Reaper","Inflicts 50,000 Shadow damage and increases the Lich King's physical damage by 100% after 5 seconds. Used on the current tank.",69409},
            {"Defile","Inflicts 3,000 Shadow damage every second to all players in the targeted area. Every time a player takes damage from this, Defile's damage and area increase.",72754}}},
        {n="Phase 3: 40% - 10%", a={
            {"Defile","Inflicts 3,000 Shadow damage to all players in the targeted area. Every time a player takes damage from this, Defile's damage and area increase.",72754},
            {"Soul Reaper","Inflicts 50,000 Shadow damage and increases the Lich King's physical damage by 100% after 5 seconds. Used on the current tank. The damage buff lasts 5 seconds as well.",69409},
            {"Harvest Soul","Inflicts 7,500 Shadow damage every second for 6 seconds. If the target is still alive after the channel is over, their soul will be transferred to Frostmourne.",68980},
            {"Vile Spirits","Summons 8 (?) Vile Spirits.",70498,c={
                {"Spirit Burst","Sacrifices the Vile Spirit, inflicting 14,138 to 15,862 Shadow damage to players within 5 yards. Cast 30 seconds after the Vile Spirits spawn.",70503}}}}},
        {n="Frostmourne", a={
            {"Terenas Menethil","The spirit of Arthas' father is trapped inside Frostmourne, fighting his jailer. Players must aid him in his battle either by healing him or damaging his opponent.",nil,c={
                {"Light's Favor","Passively heals Terenas for 5,000 every second. Also increases his damage as his health goes up.",69382},
                {"Restore Soul","Releases the player inside Frostmourne from the runeblade's grasp. Used by Terenas when the Spirit Warden is defeated.",72595}}},
            {"Spirit Warden","The keeper of all souls inside Frostmourne, the Warden is fighting to keep Terenas restrained. Players must aid the former king of Lordaeron by defeating the Spirit Warden or healing Terenas.",nil,c={
                {"Soul Rip","Inflicts increasingly higher Shadow damage to Terenas. The 8-second channel can and should be interrupted.",69397},
                {"Dark Hunger","Kills the player inside Frostmourne. Used when Terenas Menethil dies.",69383}}},
            {"Harvested Soul","Increases all damage done by the player inside Frostmourne by 100%.",73028}}},
        {n="Phase Transitions", note="The transition phase occurs at 70% and 40% of the Lich King's health. It starts with the Lich King casting Remorseless Winter, lasts 60 seconds, and ends with him casting Quake.", a={
            {"Remorseless Winter","Inflicts 7,069 to 7,931 Frost damage every second to players within 45 yards.",68981},
            {"Pain and Suffering","Inflicts 2,828 to 3,172 Shadow damage to enemies in a frontal cone, as well as an additional 500 Shadow damage every 3 seconds, stacking up to 5 times.",72133},
            {"Summon Ice Sphere","Summons 1 Ice Sphere.",69103,c={
                {"Ice Pulse","Inflicts 2,828 to 3,172 Frost damage every second to the targeted player.",69099},
                {"Ice Burst","Inflicts 9,425 to 10,575 Frost damage to all enemies within 10 yards, knocking them back. Used when the Sphere reaches its target.",69108}}},
            {"Raging Spirit","Summons 1 Raging Spirit. Used 3 times during each transition phase.",69200,c={
                {"Soul Shriek","Inflicts 18,850 to 21,150 Shadow damage and silences the affected targets for 5 seconds. Targets a frontal cone.",69242}}},
            {"Quake","Causes the outermost ring of the Frozen Throne platform to collapse.",72262}}},
    },
    ["10H"] = {
        {n="Phase 1: 100% - 70%", a={
            {"Summon Shambling Horror","Summons 1 Shambling Horror.",70372,c={
                {"Shockwave","Inflicts 150% weapon damage to all targets in a frontal cone.",72149},
                {"Enrage","Increases the Shambling Horror's damage by 200% for 6 seconds. Enrage effect.",72143}}},
            {"Summon Drudge Ghouls","Summons 3 Drudge Ghouls.",70358},
            {"Summon Shadow Trap","Summons a Shadow Trap under the feet of the targeted player. After about 3 seconds the trap inflicts 23,563 to 26,437 Shadow damage to players inside. Knocks damaged targets off the platform. The trap drops on the place where the player when the Lich King targeted them, so movement allows for all players to leave the trap's area of effect before it is spawned.",73539},
            {"Infest","Inflicts 9,425 to 10,575 Shadow damage to the entire raid. In addition, affected targets will take increasingly higher Shadow damage every 1 second, starting at 1,000. Secondary effect is removed when the target is at more than 90% health.",70541},
            {"Necrotic Plague","A disease that inflicts 75,000 Shadow damage every 5 seconds for 15 seconds. If the effect ends (it expires, host dies, or is removed with a spell), the plague will jump to another target or disappear if there are no targets within its 10 yards range. If the effect is removed with a spell, the plague will lose a stack; if the target dies while affected, it will gain a stack. Whenever the plague jumps, the Lich King gains a stack of Plague Siphon.",70337,c={
                {"Plague Siphon","Increases all damage done by 2% application. Applied to the Lich King whenever Necrotic Plague jumps.",74074}}}}},
        {n="Phase 2: 70% - 40%", a={
            {"Summon Val'kyr","Summons a Val'kyr Shadowguard.",69037,c={
                {"Grab","Grabs a random player and slowly carries them away from the platform. If not reduced to 1 health before she leaves the Frozen Throne, the Val'kyr will drop her target to their death. When a Shadowguard reaches 50% health, she will abandon her target and fly above the raid, using Life Siphon. After some time she will descend again and grab another player.",nil},
                {"Wings of the Damned","Unable to be slowed by more than 50%.",74352},
                {"Life Siphon","Drains 1,850 to 2,150 health from a target and heals the Val'kyr for 10 times that amount.",73488}}},
            {"Infest","Inflicts 9,425 to 10,575 Shadow damage to the entire raid. In addition, affected targets will take increasingly higher Shadow damage every 1 second, starting at 1,000. Secondary effect is removed when the target is at more than 90% health.",70541},
            {"Soul Reaper","Inflicts 60,000 Shadow damage and increases the Lich King's attack speed by 100% after 5 seconds. Used on the current tank. The haste buff lasts 5 seconds.",69409},
            {"Defile","Inflicts 5,000 Shadow damage every second to all players in the targeted area. Every time a player takes damage from this, Defile's damage and area increase.",72754}}},
        {n="Phase 3: 40% - 10%", a={
            {"Defile","Inflicts 5,000 Shadow damage to all players in the targeted area. Every time a player takes damage from this, Defile's damage and area increase.",72754},
            {"Soul Reaper","Inflicts 60,000 Shadow damage and increases the Lich King's attack speed by 100% after 5 seconds. Used on the current tank. The haste buff lasts 5 seconds.",69409},
            {"Harvest Soul","Inflicts 7,500 Shadow damage to every player every second for 6 seconds. If the targets are still alive after the channel is over, their souls will be transferred to Frostmourne.",68980},
            {"Vile Spirits","Summons 8 (?) Vile Spirits.",70498,c={
                {"Spirit Burst","Sacrifices the Vile Spirit, inflicting 14,138 to 15,862 Shadow damage to players within 5 yards. Cast 30 seconds after the Vile Spirits spawn.",70503}}}}},
        {n="Frostmourne", a={
            {"Terenas Menethil","The spirit of Arthas' father is trapped inside Frostmourne.",nil,c={
                {"Restore Soul","Releases the players inside Frostmourne from the runeblade's grasp. This is a 40-seconds channel that starts in the beginning of this \"phase\". Players must survive for the entire duration to be teleported back to the Lich King.",72595}}},
            {"Wicked Spirits","Wicked Spirits fly in the air, exploding on impact with players.",nil},
            {"Harvested Soul","Increases all damage done by the players inside Frostmourne by 100%.",73028}}},
        {n="Phase Transitions", note="The transition phase occurs at 70% and 40% of the Lich King's health. It starts with the Lich King casting Remorseless Winter, lasts 60 seconds, and ends with him casting Quake.", a={
            {"Remorseless Winter","Inflicts 9,425 to 10,575 Frost damage every second to players within 45 yards.",68981},
            {"Pain and Suffering","Inflicts 4,713 to 5,287 Shadow damage to enemies in a frontal cone, as well as an additional 800 Shadow damage every 3 seconds, stacking up to 5 times.",72133},
            {"Summon Ice Sphere","Summons 1 Ice Sphere.",69103,c={
                {"Ice Pulse","Inflicts 5,000 Frost damage over time. Has 5 yards range.",69099},
                {"Ice Burst","Inflicts 9,425 to 10,575 Frost damage to all enemies within 10 yards, knocking them back. Used when the Sphere reaches its target.",69108}}},
            {"Raging Spirit","Summons 1 Raging Spirit. Used 2 times during each transition phase.",69200,c={
                {"Soul Shriek","Inflicts 18,850 to 21,150 Shadow damage and silences the affected targets for 5 seconds. Targets a frontal cone.",69242}}},
            {"Quake","Causes the outermost ring of the Frozen Throne platform to collapse.",72262}}},
    },
    ["25N"] = {
        {n="Phase 1: 100% - 70%", a={
            {"Summon Shambling Horror","Summons 1 Shambling Horror.",70372,c={
                {"Shockwave","Used by the Shambling Horrors. Inflicts 150% weapon damage to all targets in a frontal cone.",72149},
                {"Enrage","Increases the Shambling Horror's damage by 200%.",72143}}},
            {"Summon Drudge Ghouls","Summons 3 Drudge Ghouls.",70358},
            {"Infest","Inflicts 9,425 to 10,575 Shadow damage to the entire raid. In addition, affected targets will take increasingly higher Shadow damage every 1 second, starting at 1,000. Secondary effect is removed when the target is at more than 90% health.",70541},
            {"Necrotic Plague","A disease that inflicts 100,000 Shadow damage every 5 seconds for 15 seconds. If the effect ends (it expires, host dies, or is removed with a spell), the plague will jump to another target. If the effect is removed with a spell, the plague will lose a stack; if the target dies while affected, it will gain a stack. Whenever the plague jumps, the Lich King gains a stack of Plague Siphon.",70337,c={
                {"Plague Siphon","Increases all damage done by 2% application. Applied to the Lich King whenever Necrotic Plague jumps.",74074}}}}},
        {n="Phase 2: 70% - 40%", a={
            {"Summon Val'kyr","Summons 3 Val'kyr Shadowguard.",69037,c={
                {"Grab","Grabs a random player and slowly carries them away from the platform. If not killed before she leaves the Frozen Throne, the Val'kyr will drop her target to their death.",nil},
                {"Wings of the Damned","Unable to be slowed by more than 50%.",74352}}},
            {"Infest","Inflicts 9,425 to 10,575 Shadow damage to the entire raid. In addition, affected targets will take increasingly higher Shadow damage every 1 second, starting at 1,000. Secondary effect is removed when the target is at more than 90% health.",70541},
            {"Soul Reaper","Inflicts 60,000 Shadow damage and increases the Lich King's physical damage by 100% after 5 seconds. Used on the current tank. The damage buff lasts 5 seconds as well.",69409},
            {"Defile","Inflicts 5,000 Shadow damage every second to all players in the targeted area. Every time a player takes damage from this, Defile's damage and area increase.",72754}}},
        {n="Phase 3: 40% - 10%", a={
            {"Defile","Inflicts 5,000 Shadow damage to all players in the targeted area. Every time a player takes damage from this, Defile's damage and area increase.",72754},
            {"Soul Reaper","Inflicts 60,000 Shadow damage and increases the Lich King's physical damage by 100% after 5 seconds. Used on the current tank. The damage buff lasts 5 seconds as well.",69409},
            {"Harvest Soul","Inflicts 15,000 Shadow damage every second for 6 seconds. If the target is still alive after the channel is over, their soul will be transferred to Frostmourne.",68980},
            {"Vile Spirits","Summons 10 Vile Spirits.",70498,c={
                {"Spirit Burst","Sacrifices the Vile Spirit, inflicting 18,850 to 21,150 Shadow damage to players within 5 yards. Used 30 seconds after the Vile Spirits spawn.",70503}}}}},
        {n="Frostmourne", a={
            {"Terenas Menethil","The spirit of Arthas' father is trapped inside Frostmourne, fighting his jailer. Players must aid him in his battle either by healing him or damaging his opponent.",nil,c={
                {"Light's Favor","Passively heals Terenas for 5,000 every second. Also increases his damage as his health goes up.",69382},
                {"Restore Soul","Releases the player inside Frostmourne from the runeblade's grasp. Used by Terenas when the Spirit Warden is defeated.",72595}}},
            {"Spirit Warden","The keeper of all souls inside Frostmourne, the Warden is fighting to keep Terenas restrained. Players must aid the former king of Lordaeron by defeating the Spirit Warden or healing Terenas.",nil,c={
                {"Soul Rip","Inflicts increasingly higher Shadow damage to Terenas. The 8-second channel can and should be interrupted.",69397},
                {"Dark Hunger","Kills the player inside Frostmourne. Used when Terenas Menethil dies.",69383}}},
            {"Harvested Soul","Increases all damage done by the player inside Frostmourne by 100%.",73028}}},
        {n="Phase Transitions", note="The transition phase occurs at 70% and 40% of the Lich King's health. It starts with the Lich King casting Remorseless Winter, lasts 60 seconds, and ends with him casting Quake.", a={
            {"Remorseless Winter","Inflicts 9,425 to 10,575 Frost damage every second to players within 45 yards.",68981},
            {"Pain and Suffering","Inflicts 4,713 to 5,287 Shadow damage to enemies in a frontal cone, as well as an additional 800 Shadow damage every 3 seconds, stacking up to 5 times.",72133},
            {"Summon Ice Sphere","Summons 1 Ice Sphere.",69103,c={
                {"Ice Pulse","Inflicts 4,713 to 5,287 Frost damage over time. Has 5 yards range.",69099},
                {"Ice Burst","Inflicts 9,425 to 10,575 Frost damage to all enemies within 10 yards, knocking them back. Used when the Sphere reaches its target.",69108}}},
            {"Raging Spirit","Summons 1 Raging Spirit. Used 3 times during each transition phase.",69200,c={
                {"Soul Shriek","Inflicts 18,850 to 21,150 Shadow damage to players in front of the Spirit. Also silences for 5 seconds.",69242}}},
            {"Quake","Causes the outermost ring of the Frozen Throne platform to collapse.",72262}}},
    },
    ["25H"] = {
        {n="Phase 1: 100% - 70%", a={
            {"Summon Shambling Horror","Summons 1 Shambling Horror.",70372,c={
                {"Shockwave","Inflicts 150% weapon damage to all targets in a frontal cone.",72149},
                {"Enrage","Increases the Shambling Horror's damage by 200% for 6 seconds. Enrage effect.",72143}}},
            {"Summon Drudge Ghouls","Summons 3 Drudge Ghouls.",70358},
            {"Summon Shadow Trap","Summons a Shadow Trap under the feet of the targeted player. After about 3 seconds the trap inflicts 23,563 to 26,437 Shadow damage to players inside. Knocks damaged targets off the platform. The trap drops on the place where the player when the Lich King targeted them, so movement allows for all players to leave the trap's area of effect before it is spawned.",73539},
            {"Infest","Inflicts 17,672 to 19,828 Shadow damage to the entire raid. In addition, affected targets will take increasingly higher Shadow damage every 1 second, starting at 1,000. Secondary effect is removed when the target is at more than 90% health.",70541},
            {"Necrotic Plague","A disease that inflicts 75,000 Shadow damage every 5 seconds for 15 seconds. If the effect ends (it expires, host dies, or is removed with a spell), the plague will jump to another target or disappear if there are no targets within its 10 yards range. If the effect is removed with a spell, the plague will lose a stack; if the target dies while affected, it will gain a stack. Whenever the plague jumps, the Lich King gains a stack of Plague Siphon.",70337,c={
                {"Plague Siphon","Increases all damage done by 2% application. Applied to the Lich King whenever Necrotic Plague jumps.",74074}}}}},
        {n="Phase 2: 70% - 40%", a={
            {"Summon Val'kyr","Summons a Val'kyr Shadowguard.",69037,c={
                {"Grab","Grabs a random player and slowly carries them away from the platform. If not reduced to 1 health before she leaves the Frozen Throne, the Val'kyr will drop her target to their death. When a Shadowguard reaches 50% health, she will abandon her target and fly above the raid, using Life Siphon. After some time she will descend again and grab another player.",nil},
                {"Wings of the Damned","Unable to be slowed by more than 50%.",74352},
                {"Life Siphon","Drains 1,850 to 2,150 health from a target and heals the Val'kyr for 10 times that amount.",73488}}},
            {"Infest","Inflicts 17,672 to 19,828 Shadow damage to the entire raid. In addition, affected targets will take increasingly higher Shadow damage every 1 second, starting at 1,000. Secondary effect is removed when the target is at more than 90% health.",70541},
            {"Soul Reaper","Inflicts 70,000 Shadow damage and increases the Lich King's attack speed by 100% after 5 seconds. Used on the current tank. The haste buff lasts 5 seconds.",69409},
            {"Defile","Inflicts 10,000 Shadow damage every second to all players in the targeted area. Every time a player takes damage from this, Defile's damage and area increase.",72754}}},
        {n="Phase 3: 40% - 10%", a={
            {"Defile","Inflicts 10,000 Shadow damage to all players in the targeted area. Every time a player takes damage from this, Defile's damage and area increase.",72754},
            {"Soul Reaper","Inflicts 70,000 Shadow damage and increases the Lich King's attack speed by 100% after 5 seconds. Used on the current tank. The haste buff lasts 5 seconds.",69409},
            {"Harvest Soul","Inflicts 20,000 Shadow damage to every player every second for 6 seconds. If the targets are still alive after the channel is over, their souls will be transferred to Frostmourne.",68980},
            {"Vile Spirits","Summons 8 (?) Vile Spirits.",70498,c={
                {"Spirit Burst","Sacrifices the Vile Spirit, inflicting 35,100 to 36,900 Shadow damage to players within 5 yards. Cast 30 seconds after the Vile Spirits spawn.",70503}}}}},
        {n="Frostmourne", a={
            {"Terenas Menethil","The spirit of Arthas' father is trapped inside Frostmourne.",nil,c={
                {"Restore Soul","Releases the players inside Frostmourne from the runeblade's grasp. This is a 40-seconds channel that starts in the beginning of this \"phase\". Players must survive for the entire duration to be teleported back to the Lich King.",72595}}},
            {"Wicked Spirits","Wicked Spirits fly in the air, exploding on impact with players.",nil},
            {"Harvested Soul","Increases all damage done by the players inside Frostmourne by 100%.",73028}}},
        {n="Phase Transitions", note="The transition phase occurs at 70% and 40% of the Lich King's health. It starts with the Lich King casting Remorseless Winter, lasts 60 seconds, and ends with him casting Quake.", a={
            {"Remorseless Winter","Inflicts 14,138 to 15,862 Frost damage every second to players within 45 yards.",68981},
            {"Pain and Suffering","Inflicts 7,540 to 8,460 Shadow damage to enemies in a frontal cone, as well as an additional 1,200 Shadow damage every 3 seconds, stacking up to 5 times.",72133},
            {"Summon Ice Sphere","Summons 1 Ice Sphere.",69103,c={
                {"Ice Pulse","Inflicts 5,000 Frost damage over time. Has 5 yards range.",69099},
                {"Ice Burst","Inflicts 17,672 to 19,828 Frost damage to all enemies within 10 yards, knocking them back. Used when the Sphere reaches its target.",69108}}},
            {"Raging Spirit","Summons 1 Raging Spirit. Used 2 times during each transition phase.",69200,c={
                {"Soul Shriek","Inflicts 42,413 to 47,587 Shadow damage and silences the affected targets for 5 seconds. Targets a frontal cone.",69242}}},
            {"Quake","Causes the outermost ring of the Frozen Throne platform to collapse.",72262}}},
    },
}


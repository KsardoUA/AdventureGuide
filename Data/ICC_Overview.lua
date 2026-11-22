-- Inline encounter links use {spellID|label}.
-- Overview tab: short lore (from the supplied lore compendium) and notes by role (from ICC_Boss_Tips_by_Role.docx).
local AG = AdventureGuide
local B = AG.raids[1].bosses

B[1].lore = "The Lich King's monstrous skeletal gatekeeper, forged from the bones of a thousand fallen warriors and armed with a massive, soul-rending axe."
B[1].tips = {
    { role = "TANK", items = {
        "At the pull and after each {69076|Bone Storm}, regroup with the other tank(s) within the 8-second window before {69055|Bone Slice} resumes.",
        "Keep the tanks within 8 yards of one another so {69055|Bone Slice} damage is split." } },
    { role = "MELEE", items = {
        "During the normal phase, stay inside Marrowgar’s hitbox to avoid {69146|Coldflame}.",
        "Free players impaled by {69057|Bone Spike Graveyard} as quickly as possible; cleave the spikes down.",
        "{20230|Retaliation} can deal extra damage during {69076|Bone Storm} because its ticks count as periodic melee attacks." } },
    { role = "RANGED", items = {
        "Unless assigned to bait {69146|Coldflame} outside the hitbox, stand in melee range so {69057|Bone Spike} targets can be freed quickly." } },
    { role = "HEALER", items = {
        "Unless assigned to bait {69146|Coldflame} outside the hitbox, stand in melee range so {69057|Bone Spike} targets can be freed quickly.",
        "Coordinate raid defensive cooldowns to cover {69076|Bone Storm}." } },
    { role = "RAID", items = {
        "{69057|Bone Spike} targets are an immediate rescue priority. Plan defensive cooldown coverage for {69076|Bone Storm}; keep the two {69055|Bone Slice} tanks close together." } },
}

B[2].lore = "The supreme overseer of the Cult of the Damned, fanatically devoted to the Lich King and wielding potent shadow and frost magic."
B[2].tips = {
    { role = "TANK", items = {
        "Face Cult Fanatics away from melee to prevent {70670|Shadow Cleave} hitting the group.",
        "If a Fanatic becomes a Deformed Fanatic, exploit its 50% slow and kite it; do not try to facetank it without a major defensive cooldown.",
        "In Phase 2, build as much threat as possible early, before {71204|Touch of Insignificance} stacks weaken threat generation." } },
    { role = "MELEE", items = {
        "Stay behind Cult Fanatics to avoid {70670|Shadow Cleave}.",
        "Stop AoE when {71289|Dominate Mind} is coming off cooldown to avoid cleaving mind-controlled raid members.",
        "Keep {5246|Intimidating Shout} on cooldown so it is unavailable if you are mind-controlled." } },
    { role = "RANGED", items = {
        "Spread out to reduce damage from {71001|Death and Decay} and {71544|Vengeful Blast}.",
        "Stop AoE as {71289|Dominate Mind} approaches.",
        "If a {71544|Vengeful Shade} appears beside you, move immediately rather than finishing a cast." } },
    { role = "HEALER", items = {
        "Dispel {71237|Curse of Torpor} promptly during Phase 1.",
        "Stay spread to reduce {71001|Death and Decay} and {71544|Vengeful Blast} damage.",
        "Use shields and raid mitigation (for example {48066|Power Word: Shield}, {53530|Divine Guardian} and {31821|Aura Mastery}) against predictable {72905|Frostbolt Volley} damage, especially when another AoE may follow." } },
    { role = "RAID", items = {
        "Control and kill cultists cleanly; interrupt {71420|Frostbolt} casts to keep the boss movable in Phase 2. Respect {71289|mind-control} timing: stop AoE before it comes off cooldown. Move immediately from {71544|Vengeful Shades}." } },
}

B[3].lore = "An aerial clash high above the citadel between the Alliance's Skybreaker and the Horde's Orgrim's Hammer as both factions race to claim the upper spire."
B[3].tips = {
    { role = "TANK", items = {
        "On your ship, move out of {69679|Rocket Artillery} ground explosions.",
        "Drag the enemy Commander toward the side of the ship so healers on your own ship can reach you." } },
    { role = "MELEE", items = {
        "On your ship, avoid {69679|Rocket Artillery} explosions.",
        "Watch your health against enemy Sergeants and move out of {69652|Bladestorm} when needed." } },
    { role = "RANGED", items = {
        "On your ship, avoid {69679|Rocket Artillery} explosions.",
        "When you have no higher-priority job, kill the Riflemen/Axethrowers firing from the opposite ship." } },
    { role = "HEALER", items = {
        "On your ship, watch for {69679|Rocket Artillery} and move out of its explosion." } },
    { role = "RAID", items = {
        "The guide’s role tips repeatedly emphasize watching the deck for {69679|Rocket Artillery}. Boarding tanks should position the Commander within healing range; melee should respect {69652|Bladestorm}; ranged can remove enemy deck shooters when free." } },
}

B[4].lore = "Dranosh Saurfang, the heroic orc warrior slain at the Wrathgate, raised by the Lich King as his most powerful Death Knight to break the morale of the invaders."
B[4].tips = {
    { role = "TANK", items = {
        "Use the class-specific Glyph of Taunt to reduce the risk of a miss that lets Saurfang heal.",
        "Face Saurfang toward the ship so most {72173|Blood Beasts} spawn toward the back, farther from ranged players.",
        "Use defensive cooldowns/trinkets as {72371|Blood Power} approaches 70+, but save major cooldowns for {72737|Frenzy} at 30%.",
        "Avoid unnecessary AoE threat on {72173|Blood Beasts}; being hit by them generates avoidable {72371|Blood Power}.",
        "Use crowd control on {72173|Blood Beasts}, but avoid roots." } },
    { role = "MELEE", items = {
        "Avoid unnecessary AoE threat when {72173|Blood Beasts} spawn.",
        "Use crowd control except roots to keep {72173|Blood Beasts} controlled.",
        "If marked by {72293|Mark of the Fallen Champion}, use personal defensives as {72371|Blood Power} gets high and during {72737|Frenzy}." } },
    { role = "RANGED", items = {
        "Stay at least 12 yards apart to prevent {72380|Blood Nova} hitting multiple players.",
        "{72173|Blood Beasts} are the top priority: focus the beast farthest from you with single-target damage.",
        "Use crowd control except roots.",
        "If marked, use personal defensives as {72371|Blood Power} rises and during {72737|Frenzy}." } },
    { role = "HEALER", items = {
        "Stay at least 12 yards apart to reduce {72380|Blood Nova} splash.",
        "Assigned {72293|Mark of the Fallen Champion} targets must not die.",
        "Coordinate raid cooldowns for {72737|Frenzy} to mitigate both tank damage and {72293|Mark damage}." } },
    { role = "RAID", items = {
        "{72173|Blood Beasts} are a priority and should be focused individually; they are highly resistant to AoE. Slow, stun and knock them back, but do not root them. Protect every {72293|Mark target} and prepare for the healing spike at {72737|Frenzy}." } },
}

B[5].lore = "A bloated, disease-ridden flesh giant created by Professor Putricide, bursting with lethal spores and toxic gases."
B[5].tips = {
    { role = "TANK", items = {
        "Announce tank swaps; tank damage can catch healers off guard.",
        "The first swap is around 1:38–1:42, during {69165|Inhale Blight}, when the boss stops melee swings.",
        "After being relieved, stop attacking temporarily: Gastric Bloat’s damage bonus can cause you to regain threat and explode at 10 stacks. Dropping threat modifiers (stance/presence or {25780|Righteous Fury}) is another option noted by the guide.",
        "Tank 1 can use smaller cooldowns at 2 stacks of {71912|Inhaled Blight}; keep major cooldowns available for around the 4-minute mark.",
        "Make sure the tank is in range of {69279|Gas Spore}; turn the boss toward the melee stack if needed." } },
    { role = "MELEE", items = {
        "Stack together on one leg and move to the opposite leg whenever {72296|Malleable Goo} is cast.",
        "Ensure tanks are in range of {69279|Gas Spore}; move toward the front if needed." } },
    { role = "RANGED", items = {
        "Stay at least 8 yards apart to prevent {72272|Vile Gas} from hitting multiple players." } },
    { role = "HEALER", items = {
        "Stay at least 8 yards apart to prevent {72272|Vile Gas} from hitting multiple players.",
        "Rotate defensive cooldowns on tanks during the 3-stack {71912|Inhaled Blight} window." } },
    { role = "RAID", items = {
        "Communicate the predictable tank swap during {69165|Inhale Blight}. Respect {69279|Gas Spore} positioning and spread ranged/healers. The encounter is a DPS race, so keep movement disciplined." } },
}

B[6].lore = "Festergut's hideous twin brother, leaking volatile, radioactive oozes that merge into monstrous threats."
B[6].tips = {
    { role = "TANK", items = {
        "The Wowhead Tips subsection for tanks is present but contains no specific bullet-point advice." } },
    { role = "MELEE", items = {
        "Stack together on the same leg and move to the opposite leg whenever {69839|Unstable Ooze Explosion} is cast." } },
    { role = "RANGED", items = {
        "Stay at least 8 yards apart to reduce the number of players hit by {69248|Vile Gas} on Heroic." } },
    { role = "HEALER", items = {
        "Stay at least 8 yards apart to reduce the number of players hit by {69248|Vile Gas} on Heroic." } },
    { role = "RAID", items = {
        "The guide does not provide a specific tank tip in its Tips section. The explicit role guidance is to keep melee grouped for the explosion movement and keep ranged/healers spread. The encounter becomes harder over time as {69674|Mutated Infections} and oozes accumulate." } },
}

B[7].lore = "The mad genius behind all of the Scourge's deadliest plagues, concocting grotesque mutations and chemical weapons in his lab."
B[7].tips = {
    { role = "TANK", items = {
        "Watch behind the boss and move away quickly from {70346|Slime Puddles} and {71278|Choking Gas Bombs}.",
        "Move Putricide under the green ooze tank shortly before a {70351|Volatile Experiment} so the raid can cleave the {70447|Volatile Ooze}, but avoid placing {70346|Slime Puddles} underneath.",
        "Use cooldowns as needed while ensuring they are ready again for Phase 3 and {71603|Mutated Strength}.",
        "In Phase 3, drag the boss along the walls to clip {70346|Growing Ooze Puddles} into the wall.",
        "Call every Phase 3 tank swap so healers know the target has changed." } },
    { role = "MELEE", items = {
        "{70447|Volatile Ooze} and {70672|Gas Cloud} are the top priority while alive; boss damage is secondary.",
        "When attacking a {70672|Gas Cloud}, move away when the locked target has only 2 {70672|Gaseous Bloat} stacks remaining, in case it retargets you.",
        "Step in front of the boss just before {71278|Choking Gas Bomb} to avoid the {71278|Choking Gas} debuff.",
        "Save DPS cooldowns for the Phase 3 burn." } },
    { role = "RANGED", items = {
        "Spread out to avoid {70346|Slime Puddles} and {72297|Malleable Goo}.",
        "Kill {70447|Volatile Ooze} and {70672|Gas Cloud} before focusing Putricide.",
        "Warlocks should coordinate an order for {47883|Demonic Soulstone} on players with {70911|Unbound Plague}.",
        "Save DPS cooldowns for the Phase 3 burn." } },
    { role = "HEALER", items = {
        "Stay spread to avoid {70346|Slime Puddles} and {72297|Malleable Goo}.",
        "Phase 3 tank damage is severe and swaps are frequent; track the active tank carefully.",
        "Coordinate raid defensive cooldowns to mitigate high {72451|Mutated Plague} stacks in Phase 3." } },
    { role = "RAID", items = {
        "Add control takes priority over boss damage whenever an ooze/cloud is active. Plan Phase 3 tank swaps, defensive cooldowns and a short, high-output burn. Do not let a {72451|Mutated Plague} carrier die in Phase 3." } },
}

B[8].lore = "Three fallen San'layn (vampiric blood elves) resurrected by the Lich King and bound together by a shared pool of dark blood magic."
B[8].tips = {
    { role = "TANK", items = {
        "Save defensive cooldowns for {71815|Empowered Shadow Lance} when Prince Keleseth is empowered." } },
    { role = "MELEE", items = {
        "Scatter toward the back of the room when {72039|Empowered Shock Vortex} is being cast so players do not damage one another, especially tanks.",
        "Stand between Prince Taldaram and the target of {72040|Ball of Inferno Flame} to absorb some of its energy without losing melee uptime." } },
    { role = "RANGED", items = {
        "Stay at least 12 yards apart to reduce {72039|Empowered Shock Vortex}, {71807|Glittering Sparks} and {71393|Flames} damage.",
        "Avoid accidentally hitting {71943|Dark Nuclei}.",
        "If targeted by {72040|Ball of Inferno Flame}, kite it through other ranged players to reduce its damage." } },
    { role = "HEALER", items = {
        "Stay at least 12 yards apart.",
        "Dispel {71807|Glittering Sparks} quickly.",
        "Kite {72040|Ball of Inferno Flame} through other ranged players if targeted.",
        "Use raid defensives such as {53530|Divine Guardian} or {33206|Pain Suppression} against {72040|Conjure Empowered Flame} damage." } },
    { role = "RAID", items = {
        "Switch damage to the prince empowered by {70981|Invocation of Blood}. Respect the 12-yard spread, avoid AoE on {71943|Dark Nuclei}, and react deliberately to {72037|Shock Vortex} and the {72040|empowered flame}." } },
}

B[9].lore = "Once a noble high elf wielding the blade Quel'Delar, she was slain and raised as the leader of the San'layn, driven by an insatiable thirst for blood."
B[9].tips = {
    { role = "TANK", items = {
        "Move together with the {70821|Blood Mirror} partner: the mirror is applied on pull and after every air phase to the player closest to the tank.",
        "Do not chase the boss during the air phase; she cannot be hit while airborne.",
        "Save defensive cooldowns for the end, when {70986|Shroud of Sorrow} damage has ramped up." } },
    { role = "MELEE", items = {
        "Stay close to the vampire who should bite you next, or to your next bite target.",
        "During the air phase, focus on positioning to reduce {71772|Bloodbolt Whirl} splash rather than trying to hit the boss.",
        "Use {54861|Nitro Boosts} promptly when affected by {71340|Pact of the Darkfallen} to reach linked players.",
        "Save personal defensives to help healers during {71772|Bloodbolt Whirl}." } },
    { role = "RANGED", items = {
        "Stay at least 6 yards apart to reduce {71772|Bloodbolt Splash/Whirl} damage.",
        "Stay close to your next bite target.",
        "Use {54861|Nitro Boosts} promptly for {71340|Pact of the Darkfallen} links.",
        "Save personal defensives for {71772|Bloodbolt Whirl}." } },
    { role = "HEALER", items = {
        "Stay at least 6 yards apart.",
        "Use {54861|Nitro Boosts} promptly to join {71340|Pact of the Darkfallen} partners.",
        "Use raid-wide defensive cooldowns during {71772|Bloodbolt Whirl}." } },
    { role = "RAID", items = {
        "Plan the {71726|bite order} and keep the next bite partners close. Spread for {71446|bloodbolt splash}, regroup quickly for {71340|Pact of the Darkfallen}, and reserve raid mitigation for {71772|Bloodbolt Whirl}." } },
}

B[10].lore = "A captured green dragon subjected to horrific Scourge experiments, whom heroes must heal back to full strength rather than defeat."
B[10].tips = {
    { role = "TANK", items = {
        "Only Gluttonous Abominations need conventional tanking; interrupt and stun other enemies when possible.",
        "Face Gluttonous Abominations away from the raid to reduce {70633|Gut Spray} damage.",
        "Taunt Blistering Zombies from range to help ranged players kite them; avoid melee contact." } },
    { role = "MELEE", items = {
        "Switch quickly to priority spawns, especially Blazing Skeletons and {70588|Suppressors}.",
        "Use available crowd control: interrupts, stuns, slows and kiting.",
        "If approaching a Blistering Zombie, watch threat and move away before it dies and {70744|explodes}." } },
    { role = "RANGED", items = {
        "Switch quickly to Blazing Skeletons and {70588|Suppressors}.",
        "Use interrupts, stuns, slows and kiting.",
        "Do not let Blistering Zombies reach you.",
        "Watch your feet when Risen Archmages spawn; move from {70702|Column of Frost} and {71179|Mana Void}." } },
    { role = "HEALER", items = {
        "Watch for {70702|Column of Frost} and {71179|Mana Void} when Risen Archmages spawn.",
        "Leave 1–2 healers outside the Emerald Dream to keep the raid alive.",
        "Save healing cooldowns for the major healing push after building {70873|Emerald Vigor} and when {32182|Heroism}/{2825|Bloodlust} is ready." } },
    { role = "RAID", items = {
        "This is an add-control encounter while healers restore Valithria. Kill Blazing Skeletons and {70588|Suppressors} quickly, control dangerous undead, and assign 1–2 healers to remain outside the {72482|portals}." } },
}

B[11].lore = "Once the beloved prime consort of Malygos, Sindragosa died in the frozen wastes of Icecrown and was raised by Arthas as the Queen of the Frostbrood."
B[11].tips = {
    { role = "TANK", items = {
        "Engage mounted or with {54861|Nitro Boosts} and keep Sindragosa centered; floor markings help with consistent positioning.",
        "Use cooldowns in Phase 1 only if they will be ready for Phase 2.",
        "Plan a defensive cooldown rotation for every {69649|Frost Breath} in Phase 2.",
        "Call tank swaps in Phase 2 so healers can switch targets." } },
    { role = "MELEE", items = {
        "Stand on the wings or between the paws, avoiding the frontal {19983|Cleave}/{69649|Frost Breath} and rear {71077|Tail Smash}.",
        "Watch {70106|Chilled to the Bone} stacks and respect the raid’s agreed 5–8 stack cap unless using a personal defensive.",
        "Retribution Paladins and Enhancement Shamans can help keep the tank alive with instant procs.",
        "In Phase 2, reset {70128|Mystic Buffet} at 3 stacks behind an {70157|Ice Tomb}; this also lets {70106|Chilled to the Bone} fall off.",
        "Save DPS cooldowns for Phase 2." } },
    { role = "RANGED", items = {
        "Stack in the center and run out when affected by {69762|Unchained Magic}; caster DPS should use the tail side and healers the head side.",
        "Wand attacks while affected by {69762|Unchained Magic} still add {70106|Chilled to the Bone} stacks.",
        "In Phase 2, reset {70128|Mystic Buffet} at 3 stacks behind an {70157|Ice Tomb}, but do not trigger {69766|Instability} on the raid.",
        "Save DPS cooldowns for Phase 2." } },
    { role = "HEALER", items = {
        "Stack centrally and move out with {69762|Unchained Magic}; healers use the head side while caster DPS use the tail side.",
        "Use {1044|Hand of Freedom} on the tank at the start of each air phase to remove the slow so the tank can reach cover.",
        "Use HoTs on {70126|Frost Beacon} targets once they are inside {70157|Ice Tombs}.",
        "Reset {70128|Mystic Buffet} at 3 stacks behind {70157|Ice Tombs} without causing an {69766|Instability} explosion.",
        "Coordinate defensive cooldowns for every Phase 2 {69649|Frost Breath}." } },
    { role = "RAID", items = {
        "Agree a {70106|Chilled to the Bone} stack limit and a {70128|Mystic Buffet} reset plan. {70157|Ice Tombs} provide cover and a reset window, but players must avoid triggering {69766|Instability} on the raid. Phase 2 needs a pre-planned tank cooldown rotation." } },
}

B[12].lore = "Arthas Menethil, the fallen prince of Lordaeron merged with the spirit of Ner'zhul. Master of the Scourge and wielder of Frostmourne, he awaits Azeroth's greatest heroes at the pinnacle of Icecrown to turn them into his ultimate champions."
B[12].tips = {
    { role = "TANK", items = {
        "Watch behind the boss for {73529|Shadow Trap} or {72754|Defile} and move the boss away.",
        "In Phase 1, save defensive cooldowns for 15+ {74074|Plague Siphon} stacks.",
        "Face {70372|Shambling Horrors} and {69200|Raging Spirits} away from the raid because of their frontal attacks.",
        "Call tank swaps so healers can change targets.",
        "Coordinate a defensive cooldown rotation for every {69409|Soul Reaper} in Phases 2 and 3." } },
    { role = "MELEE", items = {
        "Do not attack {70358|Drudge Ghouls} for padding: they must remain alive on the second tank to allow {70337|Necrotic Plague} to bounce correctly.",
        "Position carefully around {69200|Raging Spirits} to avoid {69242|Soul Shriek}.",
        "If targeted by {72754|Defile}, use {54861|Nitro Boosts} immediately to place it far from the raid." } },
    { role = "RANGED", items = {
        "Leave {70358|Drudge Ghouls} alive so {70337|Necrotic Plague} can be transferred correctly.",
        "If targeted by {72754|Defile}, use {54861|Nitro Boosts} immediately to place it away from the raid." } },
    { role = "HEALER", items = {
        "Dispel {70337|Necrotic Plague} only when its target is standing near a {70358|Drudge Ghoul} or {70372|Shambling Horror} so it can transfer.",
        "If targeted by {72754|Defile}, use {54861|Nitro Boosts} immediately to move it away from the raid.",
        "Coordinate defensive cooldowns for every {69409|Soul Reaper} in Phases 2 and 3." } },
    { role = "RAID", items = {
        "{70337|Necrotic Plague} handling is deliberate: do not kill the {70358|Drudge Ghouls} needed for jumps, and healers should dispel only when a valid transfer target is nearby. Move {72754|Defile} away from the group immediately. Plan {69409|Soul Reaper} mitigation and face dangerous adds away." } },
}

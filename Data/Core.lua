-- Global table shared by all files (3.3.5 has no addon namespace vararg).
AdventureGuide = AdventureGuide or {}
local AG = AdventureGuide

AG.expansions = {
    { key = "CLASSIC", name = "Classic", nameRU = "Классика" },
    { key = "TBC", name = "The Burning Crusade", nameRU = "Пылающий легион" },
    { key = "WOTLK", name = "Wrath of the Lich King", nameRU = "Гнев Короля Лича" },
}
AG.raids = AG.raids or {}
AG.dungeons = AG.dungeons or {}

-- Data format reference
--
-- raid = {
--   key, expansion, name, nameRU,
--   diffs = { "10N", "10H", "25N", "25H" },
--   bosses = { boss, ... },
-- }
-- boss = {
--   name, nameRU, npc = <npcID for 3D model>,
--   summary = "short text", summaryHeroic = "optional, shown on *H",
--   phases = { { name = "Phase 1", diffs = "10H,25H" (optional), abilities = {
--       { spell = <spellID>, name = "optional override", desc = "text",
--         role = "TANK"|"HEALER"|"DPS" (optional), diffs = "10H,25H" (optional) },
--   } } },
--   loot = {
--     ["10N"] = { itemID, { itemID, classes = "WARRIOR,PALADIN" }, ... },
--     ["10H"] = {...}, ["25N"] = {...}, ["25H"] = {...},
--     all = {...}   -- used when a difficulty has no own list
--   },
-- }
-- Item name/icon/slot/ilvl and spell name/icon come from the client at runtime.

local newEnvironment = dofile("tests/env.lua")
local cases = {}

local function scenario(name, run)
    cases[#cases + 1] = { name, run }
end

local function catalog(addon, loot)
    local boss = { name = "Keeper", npc = 900, loot = loot }
    local raid = { key = "test", name = "Test Hall", bosses = { boss }, diffs = { "10N", "25N" } }
    addon.raids = { raid }
    return raid, boss
end

local function searchFixture(items, clientNames)
    local env = newEnvironment("enUS", { "Search.lua" })
    local addon = env.AdventureGuide
    local raid, boss = catalog(addon, { all = items })
    local known = {}
    for _, item in ipairs(items) do known[item[1]] = true end
    env.GetItemInfo = function(id)
        assert(known[id], "Unexpected item ID: " .. tostring(id))
        return clientNames and clientNames[id]
    end
    addon.AbilityFlags = {
        Groups = function(actualRaid, actualBoss, mode)
            assert(actualRaid == raid and actualBoss == boss, "Unexpected encounter")
            assert(mode == "10N" or mode == "25N", "Unexpected mode")
            return {}
        end,
    }
    return addon.Search, boss
end

-- Use distinct tables so a fallback cannot accidentally satisfy the exact-mode check.
for _, row in ipairs({
    { mode = "10N", expectedKey = "10N" },
    { mode = "10H", expectedKey = "10" },
    { mode = "25N", expectedKey = "all" },
}) do
    scenario("Search.Loot selects " .. row.expectedKey .. " for mode " .. row.mode, function()
        local loot = newEnvironment("enUS", { "Search.lua" }).AdventureGuide.Search.Loot
        local lists = { ["10N"] = { { 101 } }, ["10"] = { { 102 } }, all = { { 103 } } }
        assert(loot({ loot = lists }, row.mode, "Alliance") == lists[row.expectedKey],
            "Expected loot from " .. row.expectedKey)
    end)
end

-- Keep both fallback levels populated to expose accidental fallback in AtlasLoot.
scenario("Search.Loot requires an exact AtlasLoot mode", function()
    local loot = newEnvironment("enUS", { "Search.lua" }).AdventureGuide.Search.Loot
    local exact = { { 101 } }
    local boss = { atlasLoot = true, loot = { ["10N"] = exact, ["10"] = { { 102 } }, all = { { 103 } } } }
    assert(loot(boss, "10N", "Alliance") == exact)
    assert(loot(boss, "10H", "Alliance") == nil, "AtlasLoot must not fall back")
end)

-- Remove the requested faction after checking both branches to exercise a partially populated loot table.
scenario("Search.Loot selects the requested or available faction", function()
    local loot = newEnvironment("enUS", { "Search.lua" }).AdventureGuide.Search.Loot
    local alliance, horde = { { 101 } }, { { 102 } }
    local factions = { Alliance = alliance, Horde = horde }
    local boss = { loot = { ["10N"] = factions } }
    assert(loot(boss, "10N", "Alliance") == alliance)
    assert(loot(boss, "10N", "Horde") == horde)
    factions.Horde = nil
    assert(loot(boss, "10N", "Horde") == alliance, "Expected available faction loot")
end)

-- List the weakest match first so catalog order cannot account for the expected ranking.
-- The prefix sorts before the exact label when both have the same score.
scenario("Search.Find ranks exact, prefix, and substring matches", function()
    local search = searchFixture({ { 101, nil, "Ancient Relic" }, { 102, nil, "Relic Shard" }, { 103, nil, "relic" } })
    local results = search.Find("  RELIC  ", "Alliance", "Horde", "10N")
    assert(#results == 3, "Expected three distinct matches")
    assert(results[1].label == "relic" and results[2].label == "Relic Shard"
        and results[3].label == "Ancient Relic", "Unexpected match order")
end)

-- Use a name without digits to isolate the numeric lookup path.
scenario("Search.Find matches a numeric item ID", function()
    local search, boss = searchFixture({ { 101, nil, "Relic" } })
    local results = search.Find("101", "Alliance", "Horde", "10N")
    assert(#results == 1, "Expected a result for the numeric ID")
    local entry = results[1].entry
    assert(entry.id == 101 and entry.panel == "LOOT" and entry.boss == boss, "Unexpected item or encounter")
end)

-- Repeat the query with the other mode to verify that the preference applies to each call.
scenario("Search.Find deduplicates by preferred mode", function()
    local search, boss = searchFixture({ { 101, nil, "Relic" } })
    for _, mode in ipairs({ "25N", "10N" }) do
        local results = search.Find("relic", "Alliance", "Horde", mode)
        assert(#results == 1, "Expected one result across two modes")
        local entry = results[1].entry
        assert(entry.id == 101 and entry.panel == "LOOT" and entry.boss == boss and entry.mode == mode,
            "Expected the item and encounter in the preferred mode")
    end
end)

-- An item lookup may return nil before the client has a name available.
scenario("Search.Find falls back to the catalog name when the client has no name", function()
    local search = searchFixture({ { 101, nil, "Catalog Relic" } })
    local catalogResults = search.Find("catalog relic", "Alliance", "Horde", "10N")
    assert(#catalogResults == 1 and catalogResults[1].label == "Catalog Relic")
end)

-- Search for a name absent from the catalog to exercise the client-provided label.
scenario("Search.Find uses an available client item name", function()
    local search = searchFixture({ { 102, nil, "Other Item" } }, { [102] = "Client Gem" })
    local clientResults = search.Find("client gem", "Alliance", "Horde", "10N")
    assert(#clientResults == 1 and clientResults[1].label == "Client Gem")
end)

-- Register Russian text explicitly to check that it cannot leak into an English session.
scenario("Locale uses English source text in enUS", function()
    local locale = newEnvironment("enUS", {}).AdventureGuide.Locale
    locale.Register("ruRU", { Relic = "Translated relic" })
    assert(locale.Text("Relic") == "Relic" and locale.Name({ name = "Keeper", nameRU = "Translated keeper" }) == "Keeper")
end)

-- Exercise both localized entry names and the source-text fallback for untranslated strings.
scenario("Locale uses Russian translations and falls back to source text", function()
    local locale = newEnvironment("ruRU", {}).AdventureGuide.Locale
    locale.Register("ruRU", { Relic = "Translated relic" })
    assert(locale.Text("Relic") == "Translated relic" and locale.Text("Missing") == "Missing")
    assert(locale.Name({ name = "Keeper", nameRU = "Translated keeper" }) == "Translated keeper")
    assert(locale.Name({ name = "Relic" }) == "Translated relic")
end)

-- Use a zero placeholder and a missing index because the variant table can represent either.
for _, row in ipairs({
    { mode = "25N", expectedId = 202 },
    { mode = "10H", expectedId = 101 },
    { mode = "25H", expectedId = 101 },
}) do
    scenario("Locale resolves spell ID for mode " .. row.mode, function()
        local addon = newEnvironment("enUS", {}).AdventureGuide
        addon.ICCSpellDifficulty = { [101] = { 201, 202, 0 } }
        local id = addon.Locale.SpellID(101, row.mode)
        assert(id == row.expectedId, ("Expected spell ID %d, got %s"):format(row.expectedId, tostring(id)))
    end)
end

-- Start before any SavedVariables exist to exercise creation and removal of the mode bucket.
scenario("Wishlist starts empty and adds and removes an item", function()
    local env = newEnvironment("enUS", { "Wishlist.lua" })
    local raid, boss = catalog(env.AdventureGuide)
    local wishlist = env.AdventureGuide.Wishlist
    assert(#wishlist.Entries() == 0 and not wishlist.Contains("10N", 101))
    assert(wishlist.Toggle("10N", 101, raid, boss, "Relic") and wishlist.Contains("10N", 101))
    local entries = wishlist.Entries()
    assert(#entries == 1 and entries[1].id == 101 and entries[1].raid == raid and entries[1].boss == boss)
    assert(not wishlist.Toggle("10N", 101, raid, boss, "Relic"))
    assert(not wishlist.Contains("10N", 101) and #wishlist.Entries() == 0)
    assert(env.AdventureGuideWishlist["10N"] == nil, "Expected empty mode to be removed")
end)

-- Use the same item ID in both modes to catch removal keyed only by item ID.
scenario("Wishlist stores the same item independently in different modes", function()
    local addon = newEnvironment("enUS", { "Wishlist.lua" }).AdventureGuide
    local raid, boss = catalog(addon)
    local wishlist = addon.Wishlist
    assert(wishlist.Toggle("10N", 101, raid, boss, "Relic"))
    assert(wishlist.Toggle("25N", 101, raid, boss, "Relic"))
    local entries = wishlist.Entries()
    assert(#entries == 2, "Expected two wishlist entries")
    local byMode = {}
    for _, entry in ipairs(entries) do byMode[entry.mode] = entry end
    assert(byMode["10N"] and byMode["25N"], "Expected distinct wishlist rows for 10N and 25N")
    local removed = byMode["10N"]
    assert(not wishlist.Toggle(removed.mode, removed.id))
    assert(not wishlist.Contains("10N", 101) and wishlist.Contains("25N", 101))
    local remaining = wishlist.Entries()
    assert(#remaining == 1 and remaining[1].mode == "25N" and remaining[1].id == 101,
        "Expected only the 25N wishlist row to remain")
end)

-- Seed a valid saved record whose encounter is absent from the current catalog.
scenario("Wishlist retains an item whose source is missing from the catalog", function()
    local env = newEnvironment("enUS", { "Wishlist.lua" })
    env.AdventureGuideWishlist = { ["10N"] = { [101] = { instance = "Old Hall", boss = "Old Keeper", name = "Relic" } } }
    local entries = env.AdventureGuide.Wishlist.Entries()
    assert(#entries == 1 and entries[1].id == 101 and entries[1].name == "Relic")
    local entry = entries[1]
    assert(entry.raid == nil and entry.boss == nil and entry.source == "Old Hall  ·  Old Keeper")
end)

-- Use an empty profile lookup to verify that callers receive no invented slot.
scenario("LootFilter maps a known equipment slot and leaves unknown slots unset", function()
    local addon = newEnvironment(nil, { "LootFilter.lua" }).AdventureGuide
    addon.lootItemProfiles = { [101] = { [3] = 1 } }
    assert(addon.LootFilter.EquipmentSlot(101) == "INVTYPE_HEAD")
    assert(addon.LootFilter.EquipmentSlot(102) == nil)
end)

-- Omit the profile so the explicit class restriction is the only filter under test.
scenario("LootFilter respects explicit class membership for unprofiled items", function()
    local addon = newEnvironment(nil, { "LootFilter.lua" }).AdventureGuide
    addon.lootItemProfiles = {}
    local item = { 101, nil, "Relic", "MAGE,PRIEST" }
    assert(addon.LootFilter.Matches(item, "MAGE"))
    assert(not addon.LootFilter.Matches(item, "WARRIOR"))
end)

-- Mutate both module state and a standard-library table before creating the second environment.
scenario("Environment isolates mutable globals and module state", function()
    local modules = { "Search.lua", "Wishlist.lua" }
    local first = newEnvironment("ruRU", modules)
    first._G.ScenarioMarker = true
    first.AdventureGuide.raids[1] = { key = "first" }
    first.AdventureGuide.Search.entries = { true }
    first.AdventureGuideWishlist = { ["10N"] = {} }
    first.AdventureGuide.Locale.Register("ruRU", { Relic = "Translated relic" })
    first.table.scenarioMarker = true
    local second = newEnvironment("ruRU", modules)
    assert(rawget(second, "ScenarioMarker") == nil and rawget(_G, "ScenarioMarker") == nil)
    assert(#second.AdventureGuide.raids == 0 and second.AdventureGuide.Search.entries == nil)
    assert(second.AdventureGuideWishlist == nil and second.AdventureGuide.Locale.Text("Relic") == "Relic")
    assert(second.table.scenarioMarker == nil and table.scenarioMarker == nil)
end)

-- Execute the call inside the addon environment so it uses the same lookup path as loaded modules.
scenario("Environment rejects undeclared WoW API calls", function()
    local env = newEnvironment(nil, {})
    local chunk = setfenv(assert(loadstring('CreateFrame("Frame")')), env)
    local ok, detail = pcall(chunk)
    assert(not ok and detail:find("Unexpected addon global: CreateFrame", 1, true), tostring(detail))
end)

return cases

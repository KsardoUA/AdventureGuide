local AG = AdventureGuide
local L = AG.Locale
local Search = {}
AG.Search = Search

local lower = {}
local upper = "АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ"
local small = "абвгдеёжзийклмнопрстуфхцчшщъыьэюя"
for i = 1, #upper, 2 do lower[upper:sub(i, i+1)] = small:sub(i, i+1) end

local function Normalize(text)
    return (text:lower():gsub("[\208\209][\128-\191]", lower):gsub("ё", "е")
        :gsub("^%s+", ""):gsub("%s+$", ""))
end

function Search.Loot(boss, mode, faction)
    local loot = boss.loot or {}
    local list = loot[mode]
    if not boss.atlasLoot then list = list or loot[mode:sub(1, 2)] or loot.all end
    if list and (list.Alliance or list.Horde) then
        return list[faction] or list.Alliance or list.Horde
    end
    return list
end

local function BuildIndex(faction, enemy)
    local entries = {}
    local function Add(entry, raid, boss, mode, panel)
        entry.raid, entry.boss, entry.mode, entry.panel = raid, boss, mode, panel
        entry.base = Normalize(entry.source)
        entry.localBase = Normalize(entry.label)
        entry.context = L.Name(boss) .. " · " .. L.Name(raid)
        entries[#entries + 1] = entry
    end
    local function IndexAbilities(raid, boss, mode, group, abilities, prefix)
        for index, ability in ipairs(abilities or {}) do
            if not ability.f or ability.f == enemy then
                local path = prefix .. ":" .. index
                local id = boss.imported and ability[3] or L.SpellID(ability[3], mode)
                local name = boss.imported and id and GetSpellInfo(id) or L.AbilityName(ability, id)
                Add({ label = name or ability[1], source = ability[1], id = id,
                    ability = ability, group = group, path = path }, raid, boss, mode, "ABILITIES")
                IndexAbilities(raid, boss, mode, group, ability.c, path)
            end
        end
    end
    for _, catalog in ipairs({ AG.raids, AG.dungeons }) do
        for _, raid in ipairs(catalog) do
            for _, boss in ipairs(raid.bosses) do
                if not boss.enemyFaction or boss.enemyFaction == enemy then
                    if not boss.isLootOnly then
                        Add({ label=L.Name(boss), source=boss.name, id=boss.npc }, raid, boss, boss.onlyDifficulty, "OVERVIEW")
                    end
                    for _, mode in ipairs(raid.diffs) do
                        if not boss.onlyDifficulty or boss.onlyDifficulty == mode then
                            for _, item in ipairs(Search.Loot(boss, mode, faction) or {}) do
                                local name = item[3] or tostring(item[1])
                                Add({ label = (AG.searchItemNames and AG.searchItemNames[item[1]]) or L.Text(name), source = name, id = item[1] }, raid, boss, mode, "LOOT")
                            end
                            local groups = AG.AbilityFlags.Groups(raid, boss, mode)
                            for group, info in ipairs(groups or {}) do
                                if not info.faction or info.faction == enemy then
                                    IndexAbilities(raid, boss, mode, group, info.a, "")
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    return entries
end

local function Score(name, query)
    if name == query then return 0 end
    local pos = name:find(query, 1, true)
    return pos and (pos == 1 and 1 or 2)
end

function Search.Find(text, faction, enemy, preferredMode)
    local query = Normalize(text)
    if #query < 2 then return {} end
    if not Search.entries or Search.faction ~= faction or Search.enemy ~= enemy then
        Search.entries = BuildIndex(faction, enemy)
        Search.faction, Search.enemy = faction, enemy
    end
    local hit, results, itemNames = {}, {}, {}
    for _, entry in ipairs(Search.entries) do
        local label, localized = entry.label, entry.localBase
        if entry.panel == "LOOT" then
            if itemNames[entry.id] == nil then itemNames[entry.id] = GetItemInfo(entry.id) or false end
            if itemNames[entry.id] then label = itemNames[entry.id]; localized = Normalize(label) end
        end
        local score = Score(localized, query) or Score(entry.base, query)
        if entry.id and tostring(entry.id) == query then score = 0 end
        if score then
            local key = entry.raid.key .. ":" .. entry.boss.name .. ":" .. entry.panel .. ":" .. (entry.id or entry.source)
            local existing = hit[key]
            if not existing then
                existing = {}
                hit[key] = existing
                results[#results + 1] = existing
            end
            if not existing.entry or score < existing.score or (score == existing.score and
                entry.mode == preferredMode and existing.entry.mode ~= preferredMode) then
                existing.entry, existing.label, existing.score = entry, label, score
            end
        end
    end
    table.sort(results, function(a,b)
        if a.score ~= b.score then return a.score < b.score end
        if a.label ~= b.label then return a.label < b.label end
        return a.entry.context < b.entry.context
    end)
    return results
end

function Search.Create(parent, getResults, onPick)
    local border = { bgFile="Interface\\Buttons\\WHITE8X8", edgeFile="Interface\\Tooltips\\UI-Tooltip-Border",
        edgeSize=9, insets={left=2,right=2,top=2,bottom=2} }
    local field = CreateFrame("EditBox", "AdventureGuideSearch", parent)
    field:SetWidth(185)
    field:SetHeight(22)
    field:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -46, -43)
    field:SetAutoFocus(false)
    field:SetMaxLetters(80)
    field:SetFontObject(GameFontHighlightSmall)
    field:SetTextInsets(22, 6, 0, 0)
    field:SetBackdrop(border)
    field:SetBackdropColor(0.035, 0.048, 0.062, 0.95)
    field:SetBackdropBorderColor(0.50, 0.53, 0.56, 1)
    local icon = field:CreateTexture(nil, "ARTWORK")
    icon:SetTexture("Interface\\Common\\UI-Searchbox-Icon")
    icon:SetWidth(13); icon:SetHeight(13)
    icon:SetPoint("LEFT", field, "LEFT", 6, 0)
    local placeholder = field:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
    placeholder:SetPoint("LEFT", field, "LEFT", 22, 0)
    placeholder:SetText(L.Text("Search"))

    local popup = CreateFrame("Frame", nil, parent)
    popup:SetPoint("TOPRIGHT", field, "BOTTOMRIGHT", 0, -3)
    popup:SetFrameStrata("DIALOG")
    popup:SetWidth(290)
    popup:SetBackdrop(border)
    popup:SetBackdropColor(0.035, 0.046, 0.064, 0.98)
    popup:EnableMouse(true)
    popup:EnableMouseWheel(true)
    popup:Hide()

    local results, page, perPage = {}, 1, 7
    local buttons = {}
    local footer = popup:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    footer:SetPoint("BOTTOM", popup, "BOTTOM", 0, 7)
    local kinds = { OVERVIEW="Boss", ABILITIES="Ability", LOOT="Item" }
    local function Pick(hit)
        field:SetText("")
        field:ClearFocus()
        popup:Hide()
        GameTooltip:Hide()
        onPick(hit.entry)
    end
    for i=1,perPage do
        local button = CreateFrame("Button", nil, popup)
        button:SetPoint("TOPLEFT", popup, "TOPLEFT", 7, -5-(i-1)*36)
        button:SetWidth(276); button:SetHeight(36)
        button:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")
        button.label = button:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
        button.label:SetPoint("TOPLEFT", button, "TOPLEFT", 6, -4)
        button.label:SetPoint("TOPRIGHT", button, "TOPRIGHT", -5, -4)
        button.label:SetJustifyH("LEFT")
        button.label:SetHeight(14)
        button.detail = button:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
        button.detail:SetPoint("TOPLEFT", button, "TOPLEFT", 6, -20)
        button.detail:SetPoint("TOPRIGHT", button, "TOPRIGHT", -5, -20)
        button.detail:SetJustifyH("LEFT")
        button.detail:SetHeight(13)
        button.detail:SetTextColor(0.68, 0.75, 0.82)
        button:SetScript("OnClick", function(self) Pick(self.hit) end)
        button:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self,"ANCHOR_LEFT")
            GameTooltip:SetText(self.hit.label)
            GameTooltip:AddLine(self.hit.entry.context)
            GameTooltip:Show()
        end)
        button:SetScript("OnLeave", function() GameTooltip:Hide() end)
        buttons[i] = button
    end
    local function Render()
        local visible = math.min(perPage, #results - (page-1)*perPage)
        popup:SetHeight(math.max(0,visible)*36+28)
        for i, button in ipairs(buttons) do
            local hit = results[(page-1)*perPage+i]
            if hit then
                local entry = hit.entry
                button.hit = hit
                button.label:SetText(hit.label)
                button.detail:SetText(L.Text(kinds[entry.panel]) .. " · " .. (entry.mode and entry.mode .. " · " or "") .. entry.context)
                button:Show()
            else
                button:Hide()
            end
        end
        footer:SetText(#results == 0 and L.Text("No results") or
            ("%d–%d / %d"):format((page-1)*perPage+1, (page-1)*perPage+visible, #results))
    end
    popup:SetScript("OnMouseWheel", function(_, delta)
        page = math.max(1, math.min(math.ceil(#results/perPage), page-delta))
        Render()
    end)
    field:SetScript("OnTextChanged", function(self)
        local text = self:GetText() or ""
        if text == "" then placeholder:Show() else placeholder:Hide() end
        if #Normalize(text) < 2 then popup:Hide(); results = {}; return end
        results, page = getResults(text), 1
        Render()
        popup:Show()
    end)
    field:SetScript("OnEscapePressed", function(self) self:SetText(""); self:ClearFocus() end)
    field:SetScript("OnEnterPressed", function(self)
        local hit = results[(page-1)*perPage+1]
        if popup:IsShown() and hit then Pick(hit) else self:ClearFocus() end
    end)
    return field
end

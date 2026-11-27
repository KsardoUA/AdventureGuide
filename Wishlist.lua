local AG = AdventureGuide
local L, T = AG.Locale, AG.Locale.Text
local W = {}
AG.Wishlist = W

-- The client loads this SavedVariable from the current character's folder.
function W.Contains(mode, id)
    local items = AdventureGuideWishlist and AdventureGuideWishlist[mode]
    return items and items[id] ~= nil or false
end

function W.Toggle(mode, id, raid, boss, name)
    if W.Contains(mode, id) then
        local items = AdventureGuideWishlist[mode]
        items[id] = nil
        if not next(items) then AdventureGuideWishlist[mode] = nil end
        return false
    end
    if not (raid and boss and id and mode) then return false end
    AdventureGuideWishlist = AdventureGuideWishlist or {}
    local items = AdventureGuideWishlist[mode] or {}
    AdventureGuideWishlist[mode] = items
    items[id] = { instance = raid.key, boss = boss.name, name = name }
    return true
end

local catalogs
local function Sources()
    if catalogs then return catalogs end
    catalogs = {}
    local order = 0
    for _, instances in ipairs({ AG.raids, AG.dungeons }) do
        for _, instance in ipairs(instances) do
            local sources = {}
            catalogs[instance.key] = sources
            for _, boss in ipairs(instance.bosses) do
                order = order + 1
                sources[boss.name] = { raid = instance, boss = boss, order = order }
            end
        end
    end
    return catalogs
end

local modes = { "5N", "5H", "10N", "10H", "20N", "25N", "25H", "40N" }
function W.Entries()
    local entries, sources = {}, Sources()
    for rank, mode in ipairs(modes) do
        for id, saved in pairs(AdventureGuideWishlist and AdventureGuideWishlist[mode] or {}) do
            local source = sources[saved.instance] and sources[saved.instance][saved.boss]
            entries[#entries + 1] = {
                id = id, mode = mode, rank = rank, name = saved.name,
                raid = source and source.raid, boss = source and source.boss,
                order = source and source.order or math.huge,
                source = source and (L.Name(source.raid) .. "  ·  " .. L.Name(source.boss))
                    or (saved.instance .. "  ·  " .. saved.boss),
                panel = "LOOT",
            }
        end
    end
    table.sort(entries, function(a, b)
        if a.order ~= b.order then return a.order < b.order end
        if a.rank ~= b.rank then return a.rank < b.rank end
        return a.id < b.id
    end)
    return entries
end

local function StarTip(button)
    GameTooltip:SetOwner(button, "ANCHOR_RIGHT")
    GameTooltip:SetText(T(button.selected and "Remove from wishlist" or "Add to wishlist"))
    GameTooltip:Show()
end

function W.CreateStar(parent, toggle)
    local button = CreateFrame("Button", nil, parent)
    button:SetWidth(25); button:SetHeight(25)
    button.icon = button:CreateTexture(nil, "ARTWORK")
    button.icon:SetWidth(18); button.icon:SetHeight(18)
    button.icon:SetPoint("CENTER")
    button.icon:SetTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcon_1")
    button:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    button:SetScript("OnEnter", StarTip)
    button:SetScript("OnLeave", function() GameTooltip:Hide() end)
    button:SetScript("OnClick", function(self)
        GameTooltip:Hide()
        toggle(self)
    end)
    return button
end

function W.SetStar(button, selected)
    button.selected = selected
    button.icon:SetDesaturated(not selected)
    local value = selected and 1 or 0.56
    button.icon:SetVertexColor(value, value, value, selected and 1 or 0.8)
    button:Show()
end

local rows, empty = {}, nil
function W.Hide()
    for _, row in ipairs(rows) do row:Hide() end
    if empty then empty:Hide() end
end

local function NewRow(parent, open, refresh)
    local row = CreateFrame("Button", nil, parent)
    row:SetHeight(47)
    local back = row:CreateTexture(nil, "BACKGROUND")
    back:SetAllPoints(row)
    back:SetTexture(0.05, 0.10, 0.15, 0.89)
    local line = row:CreateTexture(nil, "BORDER")
    line:SetPoint("BOTTOMLEFT"); line:SetPoint("BOTTOMRIGHT"); line:SetHeight(1)
    line:SetTexture(0.29, 0.40, 0.45, 0.75)
    row.icon = row:CreateTexture(nil, "ARTWORK")
    row.icon:SetPoint("LEFT", row, "LEFT", 6, 0)
    row.icon:SetWidth(34); row.icon:SetHeight(34)
    row.icon:SetTexCoord(0.06, 0.94, 0.06, 0.94)
    row.mode = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    row.mode:SetPoint("RIGHT", row, "RIGHT", -38, 0)
    row.mode:SetWidth(100); row.mode:SetJustifyH("RIGHT")
    row.title = row:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    row.title:SetPoint("TOPLEFT", row, "TOPLEFT", 49, -6)
    row.title:SetPoint("TOPRIGHT", row, "TOPRIGHT", -149, -6); row.title:SetJustifyH("LEFT")
    row.source = row:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    row.source:SetPoint("TOPLEFT", row.title, "BOTTOMLEFT", 0, -3)
    row.source:SetPoint("TOPRIGHT", row.title, "BOTTOMRIGHT", 0, -3); row.source:SetJustifyH("LEFT")
    row.source:SetTextColor(0.80, 0.84, 0.86)
    row.star = W.CreateStar(row, function()
        local e = row.entry
        W.Toggle(e.mode, e.id)
        refresh()
    end)
    row.star:SetPoint("RIGHT", row, "RIGHT", -5, 0)
    row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
    row:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetHyperlink("item:" .. self.entry.id)
        if self.entry.boss then GameTooltip:AddLine(T("Click to open the loot source."), 1, 0.82, 0.22) end
        GameTooltip:Show()
    end)
    row:SetScript("OnLeave", function() GameTooltip:Hide() end)
    row:SetScript("OnClick", function(self)
        if self.entry.boss then GameTooltip:Hide(); open(self.entry, true) end
    end)
    return row
end

function W.Render(parent, open, refresh, requestItem, diffText)
    W.Hide()
    local entries = W.Entries()
    if #entries == 0 then
        if not empty then
            empty = parent:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
            empty:SetPoint("TOPLEFT", parent, "TOPLEFT", 16, -22)
            empty:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -16, -22)
            empty:SetText(T("Click the star beside an item in Loot to add it here."))
        end
        empty:Show()
        parent:SetHeight(52)
        return
    end
    local y = 0
    for index, entry in ipairs(entries) do
        local row = rows[index] or NewRow(parent, open, refresh)
        rows[index], row.entry = row, entry
        local name, _, quality, _, _, _, _, _, _, icon = GetItemInfo(entry.id)
        if not name then requestItem(entry.id) end
        row.title:SetText(name or (AG.searchItemNames and AG.searchItemNames[entry.id])
            or T(entry.name) or T("Item %d"):format(entry.id))
        local color = ITEM_QUALITY_COLORS[quality or 1]
        row.title:SetTextColor(color.r, color.g, color.b)
        row.icon:SetTexture(icon or (GetItemIcon and GetItemIcon(entry.id)) or "Interface\\Icons\\INV_Misc_QuestionMark")
        row.source:SetText(entry.source)
        row.mode:SetText(diffText(entry.mode))
        W.SetStar(row.star, true)
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, -y)
        row:SetPoint("TOPRIGHT", parent, "TOPRIGHT", 0, -y)
        local height = math.max(47, row.title:GetStringHeight() + row.source:GetStringHeight() + 17)
        row:SetHeight(height)
        y = y + height + 2
        row:Show()
    end
    parent:SetHeight(y)
end

local AG = AdventureGuide
local L, T = AG.Locale, AG.Locale.Text
local S = {}
AG.Sets = S

local roles = {
    DRUID = { "Balance", "Feral", "Restoration" },
    PALADIN = { "Holy", "Protection", "Retribution" },
    PRIEST = { "Holy", "Holy", "Shadow" },
    SHAMAN = { "Elemental", "Enhancement", "Restoration" },
    WARRIOR = { "Fury", "Fury", "Protection" },
    DEATHKNIGHT = { "Tank", "DPS", "DPS" },
}
local classOrder = { "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "DEATHKNIGHT",
    "SHAMAN", "MAGE", "WARLOCK", "DRUID" }
local sources = {
    T0 = { "Classic dungeons", "Подземелья Классики" },
    ["T0.5"] = { "Classic dungeon set upgrade quests", "Задания на улучшение комплекта подземелий" },
    T1 = { "Molten Core", "Огненные Недра" },
    T2 = { "Blackwing Lair / Molten Core", "Логово Крыла Тьмы / Огненные Недра" },
    ZG = { "Zul'Gurub — class set", "Зул'Гуруб — классовый комплект" },
    AQ20 = { "Ruins of Ahn'Qiraj — class set", "Руины Ан'Киража — классовый комплект" },
    ["T2.5"] = { "Temple of Ahn'Qiraj", "Храм Ан'Киража" },
    T3 = { "Original Naxxramas — historical set, unavailable in standard 3.3.5a", "Старый Наксрамас — исторический комплект, недоступен в стандартном 3.3.5a" },
    D3 = { "Outland dungeons", "Подземелья Запределья" },
    T4 = { "Karazhan / Gruul's Lair / Magtheridon's Lair", "Каражан / Логово Груула / Логово Магтеридона" },
    T5 = { "Serpentshrine Cavern / The Eye", "Змеиное святилище / Крепость Бурь" },
    T6 = { "Hyjal Summit / Black Temple / Sunwell Plateau", "Вершина Хиджала / Чёрный храм / Плато Солнечного Колодца" },
    T7 = { "Naxxramas / Obsidian Sanctum / Vault of Archavon", "Наксрамас / Обсидиановое святилище / Склеп Аркавона" },
    T8 = { "Ulduar / Vault of Archavon", "Ульдуар / Склеп Аркавона" },
    T9 = { "Trial of the Crusader / Vault of Archavon", "Испытание крестоносца / Склеп Аркавона" },
    T10 = { "Icecrown Citadel / Vault of Archavon", "Цитадель Ледяной Короны / Склеп Аркавона" },
}
local function Local(en, ru) return L.code == "ruRU" and ru or en end

-- The localized name printed by the actual item-set tooltip is authoritative.
-- The AtlasLoot name is retained only as a fallback when the client has no data.
local setNameTip, setNameCache = nil, {}
local function NativeSetName(id)
    if setNameCache[id] then return setNameCache[id] end
    if not (GetItemInfo and GetItemInfo(id) and CreateFrame and UIParent) then return nil end
    if not setNameTip then
        setNameTip = CreateFrame("GameTooltip", "AdventureGuideSetNameTip", UIParent, "GameTooltipTemplate")
    end
    setNameTip:SetOwner(UIParent, "ANCHOR_NONE")
    setNameTip:ClearLines()
    local ok = pcall(setNameTip.SetHyperlink, setNameTip, "item:" .. id)
    local result
    if ok then
        for index = 2, setNameTip:NumLines() do
            local line = _G["AdventureGuideSetNameTipTextLeft" .. index]
            local text = line and line:GetText()
            if text then
                text = text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
                local name, total = text:match("^%s*(.-)%s*%(%s*%d+%s*/%s*(%d+)%s*%)%s*$")
                if name and name ~= "" and tonumber(total) >= 2 then
                    result = name
                    break
                end
            end
        end
    end
    setNameTip:Hide()
    if result then setNameCache[id] = result end
    return result
end

function S.GetTitle(entry)
    local id = entry[3][1]
    local names = AG.equipmentSetNames[id]
    local setName = NativeSetName(id)
    -- Try another piece if the representative item is not yet cached.
    if not setName then
        for i = 2, #entry[3] do
            setName = NativeSetName(entry[3][i])
            if setName then break end
        end
    end
    if not setName and names then setName = Local(names[1], names[2]) end
    local title = entry[1]
    if setName then title = title .. " — " .. setName end
    if entry[2] > 0 then
        title = title .. " (" .. Local("ilvl ", "ур. предм. ") .. entry[2] .. ")"
    end
    return title
end

function S.GetRows(expansion, class, spec, faction)
    local byClass = AG.equipmentSets[expansion] and AG.equipmentSets[expansion][class]
    if not byClass then return {} end
    local role = roles[class] and roles[class][spec or 1] or "ALL"
    local result = {}
    for _, row in ipairs(byClass[role] or byClass.ALL or {}) do
        if not row[4] or row[4] == faction then result[#result + 1] = row end
    end
    return result
end

local rows, empty, classDrop, specDrop = {}, nil, nil, nil
local selectedClass, selectedSpec, refresh, font
local focusTier, focusY
local unknown = "Interface\\Icons\\INV_Misc_QuestionMark"
local flat = "Interface\\Buttons\\WHITE8X8"

local function ClassName(class)
    return LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[class] or class
end

local function DefaultSpec()
    local best, points = 1, 0
    if GetTalentTabInfo then
        for index = 1, 3 do
            local _, _, spent = GetTalentTabInfo(index)
            if type(spent) == "number" and spent > points then best, points = index, spent end
        end
    end
    return best
end

function S.CreateControls(parent, expDrop, makeDrop, onChanged, journalFont)
    refresh, font = onChanged, journalFont
    local _, playerClass = UnitClass("player")
    selectedClass = AG.LootFilter.classes[playerClass] and playerClass or "WARRIOR"
    selectedSpec = DefaultSpec()
    classDrop = makeDrop("AdventureGuideSetsClassDrop", parent, 130)
    specDrop = makeDrop("AdventureGuideSetsSpecDrop", parent, 144)
    specDrop:SetPoint("RIGHT", expDrop, "LEFT", 20, 0)
    classDrop:SetPoint("RIGHT", specDrop, "LEFT", 20, 0)
    UIDropDownMenu_Initialize(classDrop, function()
        for _, class in ipairs(classOrder) do
            local info = {}
            info.text, info.arg1, info.checked = ClassName(class), class, selectedClass == class
            info.func = function(_, value)
                if selectedClass ~= value then
                    selectedClass, selectedSpec = value, (value == playerClass and DefaultSpec() or 1)
                    refresh()
                end
            end
            UIDropDownMenu_AddButton(info)
        end
    end)
    UIDropDownMenu_Initialize(specDrop, function()
        for index = 1, 3 do
            local info = {}
            info.text, info.arg1, info.checked = AG.LootFilter.SpecName(selectedClass, index), index, selectedSpec == index
            info.func = function(_, value) selectedSpec = value; refresh() end
            UIDropDownMenu_AddButton(info)
        end
    end)
    classDrop:Hide(); specDrop:Hide()
end

function S.Hide()
    for _, row in ipairs(rows) do row:Hide() end
    if empty then empty:Hide() end
    if classDrop then classDrop:Hide(); specDrop:Hide() end
end

local function MakeRow(parent)
    local row = CreateFrame("Frame", nil, parent)
    row:SetHeight(94)
    row:SetBackdrop({ bgFile = flat, edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        edgeSize = 12, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
    row:SetBackdropColor(0.035, 0.055, 0.085, 0.87)
    row:SetBackdropBorderColor(0.47, 0.46, 0.36, 0.9)
    row.title = row:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    row.title:SetPoint("TOPLEFT", row, "TOPLEFT", 13, -8)
    font(row.title, 14, true, true)
    row.title:SetTextColor(1, 0.83, 0.18)
    row.source = row:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    row.source:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 13, 9)
    row.source:SetPoint("BOTTOMRIGHT", row, "BOTTOMRIGHT", -13, 9)
    row.source:SetJustifyH("LEFT")
    font(row.source, 11, true)
    row.source:SetTextColor(0.91, 0.86, 0.77)
    row.buttons = {}
    return row
end

local function MakeItem(row, number)
    local button = CreateFrame("Button", nil, row)
    button:SetWidth(44); button:SetHeight(44)
    button:SetPoint("TOPLEFT", row, "TOPLEFT", 13 + (number - 1) * 52, -28)
    button.icon = button:CreateTexture(nil, "ARTWORK")
    button.icon:SetPoint("TOPLEFT", button, "TOPLEFT", 2, -2)
    button.icon:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", -2, 2)
    button.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    button.border = CreateFrame("Frame", nil, button)
    button.border:SetAllPoints(button)
    button.border:SetBackdrop({ edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 8 })
    button.border:EnableMouse(false)
    button:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    button:SetScript("OnEnter", function(self)
        if not self.itemID then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetHyperlink("item:" .. self.itemID)
        GameTooltip:Show()
        if row.entry then row.title:SetText(S.GetTitle(row.entry)) end
    end)
    button:SetScript("OnLeave", function() GameTooltip:Hide() end)
    button:SetScript("OnClick", function(self)
        if IsShiftKeyDown() then
            local _, link = GetItemInfo(self.itemID)
            if link and ChatEdit_InsertLink then ChatEdit_InsertLink(link) end
        end
    end)
    return button
end

local function RefreshItem(button, request)
    local name, _, quality, _, _, _, _, _, _, icon = GetItemInfo(button.itemID)
    button.icon:SetTexture(icon or (GetItemIcon and GetItemIcon(button.itemID)) or unknown)
    local color = ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[quality or 4]
    if color then button.border:SetBackdropBorderColor(color.r, color.g, color.b, 0.95) end
    if not name and request then request(button.itemID) end
end

function S.RefreshIcons()
    for _, row in ipairs(rows) do
        if row:IsShown() then
            for _, b in ipairs(row.buttons) do if b:IsShown() and b.itemID then RefreshItem(b) end end
            if row.entry then row.title:SetText(S.GetTitle(row.entry)) end
        end
    end
end

-- Used only when a player clicks a recommendation; regular dropdowns keep
-- their original behavior and selection.
function S.SelectForRecommendation(class, spec, tier)
    if AG.LootFilter.classes[class] then
        selectedClass = class
        selectedSpec = AG.LootFilter.classes[class][spec or 1] and (spec or 1) or 1
    end
    focusTier, focusY = tier, nil
end

function S.ConsumeFocus()
    local y = focusY
    focusTier, focusY = nil, nil
    return y
end

function S.Render(parent, expansion, request)
    S.Hide()
    classDrop:Show(); specDrop:Show()
    UIDropDownMenu_SetText(classDrop, ClassName(selectedClass))
    UIDropDownMenu_SetText(specDrop, AG.LootFilter.SpecName(selectedClass, selectedSpec))
    local faction = UnitFactionGroup("player")
    local entries = S.GetRows(expansion, selectedClass, selectedSpec, faction)
    if #entries == 0 then
        if not empty then
            empty = parent:CreateFontString(nil, "ARTWORK", "GameFontHighlightLarge")
            empty:SetPoint("TOP", parent, "TOP", 0, -55)
            font(empty, 16, true)
            empty:SetWidth(690); empty:SetJustifyH("CENTER")
        end
        empty:SetText(Local("No class sets are available for this expansion.", "Для этого класса в выбранном дополнении нет комплектов."))
        empty:Show(); parent:SetHeight(115)
        return
    end
    for i, entry in ipairs(entries) do
        if focusTier == entry[1] and focusY == nil then focusY = (i - 1) * 101 end
        local row = rows[i]
        if not row then row = MakeRow(parent); rows[i] = row end
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, -(i - 1) * 101)
        row:SetPoint("TOPRIGHT", parent, "TOPRIGHT", 0, -(i - 1) * 101)
        row.entry = entry
        row.title:SetText(S.GetTitle(entry))
        row.source:SetText(entry[1] .. "  —  " .. Local("Source: ", "Источник: ") .. sources[entry[1]][L.code == "ruRU" and 2 or 1])
        for _, b in ipairs(row.buttons) do b:Hide(); b.itemID = nil end
        for j, id in ipairs(entry[3]) do
            local b = row.buttons[j]
            if not b then b = MakeItem(row, j); row.buttons[j] = b end
            b.itemID = id; RefreshItem(b, request); b:Show()
        end
        row:Show()
    end
    parent:SetHeight(math.max(1, #entries * 101))
end

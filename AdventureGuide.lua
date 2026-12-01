local AG = AdventureGuide
local L, T, Name = AG.Locale, AG.Locale.Text, AG.Locale.Name

------------------------------------------------------------------------
-- Constants
------------------------------------------------------------------------
local DIFFS = {
    { key = "5N", text = T("5 Normal") },
    { key = "5H", text = T("5 Heroic") },
    { key = "10N", text = T("10 Normal") },
    { key = "10H", text = T("10 Heroic") },
    { key = "20N", text = T("20 Normal") },
    { key = "25N", text = T("25 Normal") },
    { key = "25H", text = T("25 Heroic") },
    { key = "40N", text = T("40 Normal") },
}
local function DiffText(key)
    for _, d in ipairs(DIFFS) do if d.key == key then return d.text end end
    return key
end

local CLASSES = { "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "DEATHKNIGHT",
                  "SHAMAN", "MAGE", "WARLOCK", "DRUID" }
local SLOTS = { "INVTYPE_HEAD", "INVTYPE_NECK", "INVTYPE_SHOULDER", "INVTYPE_CLOAK",
    "INVTYPE_CHEST", "INVTYPE_WRIST", "INVTYPE_HAND", "INVTYPE_WAIST", "INVTYPE_LEGS",
    "INVTYPE_FEET", "INVTYPE_FINGER", "INVTYPE_TRINKET", "INVTYPE_WEAPON",
    "INVTYPE_2HWEAPON", "INVTYPE_WEAPONMAINHAND", "INVTYPE_WEAPONOFFHAND",
    "INVTYPE_SHIELD", "INVTYPE_HOLDABLE", "INVTYPE_RANGED", "INVTYPE_RELIC" }
local SLOT_ALIAS = { INVTYPE_ROBE = "INVTYPE_CHEST", INVTYPE_RANGEDRIGHT = "INVTYPE_RANGED" }

local function ClassName(c) return (LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[c]) or c end
local function SlotName(s) return _G[s] or s end
local ICON = "Interface\\Icons\\"
local ICON_UNKNOWN = ICON .. "INV_Misc_QuestionMark"

-- layout
local LEFT_X, LEFT_W, RIGHT_X, MARGIN, SCROLLBAR = 18, 270, 300, 18, 26
local UI = "Interface\\AddOns\\AdventureGuide\\Media\\ui\\"
local FONT = "Interface\\AddOns\\AdventureGuide\\Media\\Fonts\\OpenSans-Regular.ttf"
local DISPLAY_FONT = "Interface\\AddOns\\AdventureGuide\\Media\\Fonts\\AdventureRound-Medium.ttf"
local CREAM = { 0.98, 0.87, 0.71 }
local GOLD = { 1, 0.83, 0.18 }
local INK = { 0.21, 0.115, 0.048 }
local SPELL_COLOR = "|cff2159ae"
local WINDOW_W, BOOK_BOTTOM = 928, 437
local BOOK_RIGHT = WINDOW_W - 34

local function JournalFont(text, size, shadow, display)
    if text.SetFont then text:SetFont(display and DISPLAY_FONT or FONT, size, "") end
    if shadow then
        text:SetShadowColor(0.08, 0.04, 0.01, 0.95)
        text:SetShadowOffset(1, -1)
    elseif text.SetShadowOffset then
        text:SetShadowOffset(0, 0)
    end
end

-- Explicit line breaks keep long UTF-8 titles visible on the legacy client.
local function SetWrappedTitle(label, title, width)
    label:SetWidth(0)
    local lines, line = {}, ""
    for word in title:gmatch("%S+") do
        local candidate = line == "" and word or (line .. " " .. word)
        label:SetText(candidate)
        if line ~= "" and label:GetStringWidth() > width then
            lines[#lines + 1] = line
            line = word
        else
            line = candidate
        end
    end
    lines[#lines + 1] = line
    label:SetWidth(width)
    label:SetText(table.concat(lines, "\n"))
    return #lines
end

-- Journal coordinates leave room for the frame edge and outside tabs.
local JR = { leftX = 20, topY = 74, leftW = 431, rightX = 451, rightW = 431, h = 356 }

------------------------------------------------------------------------
-- Window styles (only textures that exist in the stock 3.3.5 client)
------------------------------------------------------------------------
local FLAT = "Interface\\Buttons\\WHITE8X8"
local STYLES = {
    { key = "journal", name = "Journal", layout = "journal", fixedW = WINDOW_W, fixedH = 512,
      tile = false, color = { 1, 1, 1, 1 }, border = { 1, 1, 1, 1 }, row = { 0.12, 0.06, 0.02, 0.42 }, head = { 0.45, 0.28, 0.1, 0.9 },
      txt = INK, accent = { 0.42, 0.2, 0.02 }, valueHex = "|cff3a1000", mutedHex = "|cff5a4630" },
}

local DEFAULTS = { style = "journal", scale = 1, alpha = 1, width = 880, height = 620, diff = "10N", minimapAngle = 200, locked = false }
local function DB()
    AdventureGuideDB = AdventureGuideDB or {}
    for k, v in pairs(DEFAULTS) do if AdventureGuideDB[k] == nil then AdventureGuideDB[k] = v end end
    if (AdventureGuideDB.ver or 1) < 2 then      -- version 2: the journal look becomes the default
        AdventureGuideDB.ver = 2
        AdventureGuideDB.style = "journal"
    end
    return AdventureGuideDB
end
local function CurStyle() return STYLES[1] end

------------------------------------------------------------------------
-- State
------------------------------------------------------------------------
local state = {
    expansion = "WOTLK", tab = "SUGGESTED", raid = nil, boss = nil,
    diff = "10N", panel = "OVERVIEW", slot = nil, class = nil, spec = nil,
    modelIndex = 1, groupClosed = {}, abilOpen = {},
}
local f, left, right, home, homeCards = nil, {}, {}, {}, {}
local bossButtons, rows, sideTabs = {}, {}, {}
local rowCount, rowY = 0, 0
local pendingItems, retryTicks = {}, 0
local needRender, lastRender = false, 0

local function LootClassName()
    if not state.class then return T("All classes") end
    return state.spec and AG.LootFilter.SpecName(state.class, state.spec) or ClassName(state.class)
end

local function IsJournal() return CurStyle().layout == "journal" end

local function ContentWidth()
    if IsJournal() then return JR.rightW - SCROLLBAR - 12 end
    local w = f and f:GetWidth() or DEFAULTS.width
    return math.max(200, w - RIGHT_X - MARGIN - SCROLLBAR)
end

local BuildBossList

local function EnemyFaction()
    local fac = UnitFactionGroup and UnitFactionGroup("player")
    if fac == "Alliance" then return "Horde" end
    if fac == "Horde" then return "Alliance" end
    return "Horde"
end

------------------------------------------------------------------------
-- Item cache helper (3.3.5 has no GET_ITEM_INFO_RECEIVED, so we poll)
------------------------------------------------------------------------
local scanTip = CreateFrame("GameTooltip", "AdventureGuideScanTip", UIParent, "GameTooltipTemplate")
scanTip:SetOwner(UIParent, "ANCHOR_NONE")

local function RequestItem(id)
    if not pendingItems[id] then
        scanTip:SetOwner(UIParent, "ANCHOR_NONE")
        scanTip:SetHyperlink("item:" .. id)
        pendingItems[id] = true
        retryTicks = 0
    end
end

-- Recover localized effect lines for variants absent from the Wowhead dataset.
local nativeDescriptions = {}
local spellScanTip
local function ClientSpellDescription(spellID)
    if nativeDescriptions[spellID] ~= nil then return nativeDescriptions[spellID] or nil end
    if GetSpellDescription then
        local text = GetSpellDescription(spellID)
        if text and text ~= "" then
            nativeDescriptions[spellID] = text
            return text
        end
    end
    if not spellScanTip then
        spellScanTip = CreateFrame("GameTooltip", "AdventureGuideSpellScanTip", UIParent, "GameTooltipTemplate")
    end
    spellScanTip:SetOwner(UIParent, "ANCHOR_NONE")
    spellScanTip:ClearLines()
    local ok = pcall(spellScanTip.SetHyperlink, spellScanTip, "spell:" .. spellID)
    if not ok then
        nativeDescriptions[spellID] = false
        return nil
    end
    local lines = {}
    for index = 2, spellScanTip:NumLines() do
        local line = _G["AdventureGuideSpellScanTipTextLeft" .. index]
        local text = line and line:GetText()
        if text and text ~= "" then
            local red, green, blue = line:GetTextColor()
            if red > 0.8 and green > 0.5 and blue < 0.55 then lines[#lines + 1] = text end
        end
    end
    spellScanTip:Hide()
    nativeDescriptions[spellID] = #lines > 0 and table.concat(lines, "\n") or false
    return nativeDescriptions[spellID] or nil
end

local function SpellDescription(spellID)
    if not spellID then return nil end
    local checked = L.ICCCheckedTooltips and L.ICCCheckedTooltips[spellID]
    if checked then return checked end
    local native = ClientSpellDescription(spellID)
    if native then return native end
    local spell = L.WowheadSpells and L.WowheadSpells[spellID]
    local fallback = spell and spell[2]
    -- Numeric Classic text can resolve to a different spell variant.
    if fallback and not fallback:find("%d") then return fallback end
end

local function BossVisible(boss)
    return (not boss.onlyDifficulty or boss.onlyDifficulty == state.diff)
       and (not boss.enemyFaction or boss.enemyFaction == EnemyFaction())
       and (not boss.isLootOnly or boss.showAllDifficulties or boss.loot[state.diff] ~= nil)
end

local function AbilityGroups(boss)
    return AG.AbilityFlags.Groups(state.raid, boss, state.diff)
end

local function AbilityGroupKey(boss, index)
    local instance = state.raid and state.raid.key or ""
    return instance .. ":" .. boss.name .. ":" .. state.diff .. ":" .. index
end

------------------------------------------------------------------------
-- Ability icons: real spell icon when a spellID is known, otherwise a
-- generic icon chosen from the damage school mentioned in the description.
------------------------------------------------------------------------
local function AbilityIcon(a, spellID)
    if spellID then
        local _, _, tex = GetSpellInfo(spellID)
        if tex then return tex end
    end
    local d = string.lower((a[1] or "") .. " " .. (a[2] or ""))
    local function has(s) return string.find(d, s, 1, true) ~= nil end
    if has("summon") then return ICON .. "Spell_Shadow_SummonVoidWalker" end
    if has("dominate") or has("mind control") or has("charm") then return ICON .. "Spell_Shadow_ShadowWordDominate" end
    if has("enrage") then return ICON .. "Ability_Warrior_Rampage" end
    if has("absorb") or has("barrier") or has("shroud") then return ICON .. "Spell_Holy_PowerWordShield" end
    if has("heal") and not has("healing done") then return ICON .. "Spell_Holy_Heal" end
    if has("frost") then return ICON .. "Spell_Frost_FrostBolt02" end
    if has("fire") or has("flame") then return ICON .. "Spell_Fire_FlameBolt" end
    if has("shadow") then return ICON .. "Spell_Shadow_ShadowBolt" end
    if has("nature") or has("slime") or has("ooze") then return ICON .. "Spell_Nature_NaturesBlessing" end
    if has("holy") then return ICON .. "Spell_Holy_HolyBolt" end
    if has("arcane") then return ICON .. "Spell_Arcane_Blast" end
    if has("physical") or has("weapon damage") or has("melee") then return ICON .. "Ability_MeleeDamage" end
    return ICON_UNKNOWN
end

------------------------------------------------------------------------
-- Rows (shared by loot and abilities lists)
------------------------------------------------------------------------
local function InsertSpellLink(spellID)
    local link = GetSpellLink and GetSpellLink(spellID)
    if not link then
        local name = GetSpellInfo(spellID)
        if not name then return end
        link = ("|cff71d5ff|Hspell:%d|h[%s]|h|r"):format(spellID, name)
    end
    if ChatEdit_InsertLink and ChatEdit_InsertLink(link) then return end
    if ChatFrame_OpenChat then ChatFrame_OpenChat(link) end
end

local ABILITY_BADGES = {
    { file = "flag-heroic", label = T("Heroic only") },
    { file = "flag-tank", label = T("Important for tanks") },
    { file = "flag-heal", label = T("Important for healers") },
}

local function SetAbilityBadges(r, boss, ability)
    local enabled = { AG.AbilityFlags.Get(state.raid, boss, state.diff, ability) }
    local count, tips = 0, {}
    for index, info in ipairs(ABILITY_BADGES) do
        if enabled[index] then
            count = count + 1
            r.badges = r.badges or {}
            local badge = r.badges[count]
            if not badge then
                badge = r:CreateTexture(nil, "OVERLAY")
                badge:SetWidth(17); badge:SetHeight(17)
                r.badges[count] = badge
            end
            badge:SetTexture(UI .. info.file)
            badge:ClearAllPoints()
            badge:SetPoint("RIGHT", r.bR, "RIGHT", -8 - (count - 1) * 19, 0)
            badge:Show()
            tips[count] = info.label
        end
    end
    r.badgeTip = count > 0 and table.concat(tips, "\n") or nil
    return count * 19
end

local function NewRow()
    local r = CreateFrame("Button", nil, right.child)
    r.bg = r:CreateTexture(nil, "BACKGROUND")
    r.bg:SetPoint("TOPLEFT", r, "TOPLEFT", 45, 0)
    r.bg:SetPoint("TOPRIGHT", r, "TOPRIGHT", -5, 0)
    r.bg:SetTexture(UI .. "loot-bg")
    r.bg:SetTexCoord(45 / 512, 337 / 512, 0, 42 / 64)
    -- expanded description background (journal "effect" parchment)
    r.eff = r:CreateTexture(nil, "BACKGROUND")
    r.eff:SetTexture(UI .. "abilities-effect-bg"); r.eff:SetTexCoord(0, 0.50390625, 0, 0.640625)
    r.effB = r:CreateTexture(nil, "BORDER")
    r.effB:SetTexture(UI .. "abilities-effect-bg-bottom"); r.effB:SetTexCoord(0.0546875, 0.953125, 0.28125, 0.59375); r.effB:SetHeight(11)
    -- three-piece bar
    r.bL = r:CreateTexture(nil, "BORDER"); r.bL:SetWidth(33); r.bL:SetHeight(29)
    r.bL:SetPoint("TOPLEFT", r, "TOPLEFT", 0, 0); r.bL:SetTexCoord(0.25, 0.75, 0.265625, 0.71875)
    r.bR = r:CreateTexture(nil, "BORDER"); r.bR:SetWidth(33); r.bR:SetHeight(29)
    r.bR:SetPoint("TOPRIGHT", r, "TOPRIGHT", 0, 0); r.bR:SetTexCoord(0.29125, 0.78125, 0.265625, 0.71875)
    r.bC = r:CreateTexture(nil, "BORDER"); r.bC:SetHeight(29)
    r.bC:SetPoint("LEFT", r.bL, "RIGHT", 0, 0); r.bC:SetPoint("RIGHT", r.bR, "LEFT", 0, 0)
    r.bC:SetTexCoord(0, 1, 0.265625, 0.71875)
    r.iconBorder = r:CreateTexture(nil, "BORDER")
    r.iconBorder:SetTexture(FLAT)
    r.iconBorder:SetWidth(38); r.iconBorder:SetHeight(38)
    r.iconBorder:SetPoint("TOPLEFT", r, "TOPLEFT", 5, -3)
    r.iconBorder:Hide()
    r.icon = r:CreateTexture(nil, "ARTWORK")
    r.sign = r:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    r.title = r:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    r.title:SetJustifyH("LEFT")
    r.sub = r:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    r.sub:SetJustifyH("LEFT")
    r.sub:SetJustifyV("TOP")
    r.right = r:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    r.right:SetJustifyH("RIGHT")
    r.right:SetJustifyV("TOP")
    r.desc = r:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    r.desc:SetJustifyH("LEFT"); r.desc:SetJustifyV("TOP")
    r.measure = r:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    JournalFont(r.desc, 12, false); JournalFont(r.measure, 12, false)
    r.measure:SetJustifyH("LEFT"); r.measure:Hide()
    r.line = r:CreateTexture(nil, "BORDER"); r.line:Hide()
    r.flag = r:CreateTexture(nil, "OVERLAY"); r.flag:Hide()
    r:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")
    r.hlTex = r:GetHighlightTexture()

    r:SetScript("OnEnter", function(self)
        if self.itemLink then
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetHyperlink(self.itemLink)
            if self.itemDetails then GameTooltip:AddLine(self.itemDetails, 0.85, 0.78, 0.64) end
            GameTooltip:Show()
        elseif self.itemID then
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetHyperlink("item:" .. self.itemID)
            if self.itemDetails then GameTooltip:AddLine(self.itemDetails, 0.85, 0.78, 0.64) end
            GameTooltip:Show()
        elseif self.spellID then
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetHyperlink("spell:" .. self.spellID)
            if self.badgeTip then GameTooltip:AddLine(self.badgeTip, 1, 0.83, 0.38, true) end
            GameTooltip:Show()
            if self.spell2 then   -- an ability made of two spells: show the second one next to the first
                pcall(function()
                    ShoppingTooltip1:SetOwner(GameTooltip, "ANCHOR_NONE")
                    ShoppingTooltip1:ClearAllPoints()
                    ShoppingTooltip1:SetPoint("TOPLEFT", GameTooltip, "TOPRIGHT", 4, 0)
                    ShoppingTooltip1:SetHyperlink("spell:" .. self.spell2)
                    ShoppingTooltip1:Show()
                end)
            end
        elseif self.badgeTip then
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(self.title:GetText())
            GameTooltip:AddLine(self.badgeTip, 1, 0.83, 0.38, true)
            GameTooltip:Show()
        end
    end)
    r:SetScript("OnLeave", function() GameTooltip:Hide(); if ShoppingTooltip1 then ShoppingTooltip1:Hide() end end)
    r:SetScript("OnClick", function(self)
        if IsShiftKeyDown() and self.journalLink and not IsControlKeyDown() then
            AG.ChatLinks.Insert(self.journalLink, self.journalLabel)
        elseif self.spellID and IsShiftKeyDown() then InsertSpellLink(self.spellID)
        elseif self.onClick then self.onClick(self)
        elseif self.itemLink and HandleModifiedItemClick then HandleModifiedItemClick(self.itemLink) end
    end)
    return r
end

local function SetBarState(r, open)
    r.bL:SetHeight(29); r.bC:SetHeight(29); r.bR:SetHeight(29)
    local st = open and "unfold" or "fold"
    r.bL:SetTexture(UI .. "abilities-left-" .. st)
    r.bR:SetTexture(UI .. "abilities-right-" .. st)
    r.bC:SetTexture(UI .. "abilities-center-" .. st)
end

local function ResetRows()
    for i = 1, #rows do rows[i]:Hide() end
    rowCount, rowY = 0, 0
end

-- Text that names both factions ("Saurfang or Muradin") is reduced to the enemy of the player's faction.
local function FactionText(boss, text)
    local t = boss and boss.factionText
    if not t or not text then return text end
    local horde = (EnemyFaction() == "Horde")
    for _, e in ipairs(t) do
        local rep = horde and e[2] or e[3]
        local st, en = string.find(text, e[1], 1, true)
        while st do
            text = string.sub(text, 1, st - 1) .. rep .. string.sub(text, en + 1)
            st, en = string.find(text, e[1], st + #rep, true)
        end
    end
    return text
end

-- Replace spell names inside a description by clickable/hoverable spell links (only names with a known spellID).
local function IsWordAt(text, pos)
    if pos < 1 then return false end
    local byte = text:byte(pos)
    if not byte then return false end
    while byte >= 128 and byte < 192 and pos > 1 do
        pos = pos - 1
        byte = text:byte(pos)
    end
    return byte == 208 or byte == 209 or text:sub(pos, pos):match("[%w_]") ~= nil
end

local function LinkSpells(boss, text)
    local ids = boss and L.SpellNames(boss, state.diff)
    if not ids then return text, false end
    local names = {}
    for n in pairs(ids) do names[#names + 1] = n end
    table.sort(names, function(x, y) return #x > #y end)
    local holders, has = {}, false
    for _, n in ipairs(names) do
        local pos = 1
        local st, en = string.find(text, n, pos, true)
        while st do
            local after = text:sub(en + 1, en + 1)
            -- Whole words only. The English plural suffix can remain after a link.
            if not IsWordAt(text, st - 1) and
                (not IsWordAt(text, en + 1) or (after == "s" and not IsWordAt(text, en + 2))) then
                holders[#holders + 1] = SPELL_COLOR .. "|Hspell:" .. ids[n] .. "|h" .. n .. "|h|r"
                local tag = "\1" .. #holders .. "\2"
                text = string.sub(text, 1, st - 1) .. tag .. string.sub(text, en + 1)
                has = true
                pos = st + #tag
            else
                pos = st + 1
            end
            st, en = string.find(text, n, pos, true)
        end
    end
    if has then text = string.gsub(text, "\1(%d+)\2", function(i) return holders[tonumber(i)] end) end
    return text, has
end

-- Keep the authored wording, including case inflections, inside each hyperlink.
local function RoleNote(note, boss, ids)
    local function resolve(id, label)
        local spellID = (ids and (ids[label] or ids[label:lower()])) or (boss.imported and tonumber(id))
            or L.SpellID(tonumber(id), state.diff)
        if boss.imported and L.code == "ruRU" and not label:find("[\128-\255]") then
            label = GetSpellInfo(spellID) or T(label)
        end
        return spellID, label
    end
    local plain = note:gsub("{(%d+)|([^{}]+)}", function(id, label)
        local _, text = resolve(id, label)
        return text
    end)
    local linked, count = note:gsub("{(%d+)|([^{}]+)}", function(id, label)
        local spellID, text = resolve(id, label)
        return SPELL_COLOR .. "|Hspell:" .. spellID .. "|h" .. text .. "|h|r"
    end)
    return linked, count > 0, plain
end

local function GetSMF(r)
    if r.smf then return r.smf end
    local sm = CreateFrame("ScrollingMessageFrame", nil, r)
    JournalFont(sm, 12, false)
    sm:SetJustifyH("LEFT")
    sm:SetFading(false)
    sm:SetMaxLines(80)
    if sm.SetInsertMode then sm:SetInsertMode("TOP") end
    if sm.SetHyperlinksEnabled then sm:SetHyperlinksEnabled(true) end
    sm:EnableMouse(true)
    sm:EnableMouseWheel(true)
    local function ShowSpellTooltip(self, link)
        GameTooltip:SetOwner(self, "ANCHOR_CURSOR"); GameTooltip:SetHyperlink(link); GameTooltip:Show()
    end
    sm:SetScript("OnHyperlinkEnter", ShowSpellTooltip)
    sm:SetScript("OnHyperlinkClick", function(self, link)
        local spellID = link and tonumber(link:match("^spell:(%d+)"))
        if spellID and IsShiftKeyDown() then
            local token, label
            if state.boss and not IsControlKeyDown() then
                token, label = AG.ChatLinks.ForSpell(state.raid, state.boss, state.diff, spellID, EnemyFaction())
            end
            if token then AG.ChatLinks.Insert(token, label) else InsertSpellLink(spellID) end
        else
            ShowSpellTooltip(self, link)
        end
    end)
    sm:SetScript("OnHyperlinkLeave", function() GameTooltip:Hide() end)
    sm:SetScript("OnMouseWheel", function(self, delta)    -- let the list scroll while hovering a description
        local sc = right.scroll
        local cur = sc:GetVerticalScroll()
        sc:SetVerticalScroll(math.max(0, math.min(sc:GetVerticalScrollRange(), cur - delta * 40)))
    end)
    r.smf = sm
    return sm
end

local function LootLabelHeight(label, text, width, size)
    local lines = SetWrappedTitle(label, text, width)
    return math.max(label:GetStringHeight(), lines * (size + 2))
end

-- kind: text | health | item | loothead | ghead | abil
local function AddRow(kind, o)
    rowCount = rowCount + 1
    local r = rows[rowCount]
    if not r then r = NewRow(); rows[rowCount] = r end
    local cw = ContentWidth()
    local st = CurStyle()
    r.itemID, r.spellID, r.spell2, r.itemLink, r.onClick = nil, nil, nil, nil, nil
    r.itemDetails = nil
    r.journalLink, r.journalLabel = nil, nil
    if r.star then r.star:Hide() end
    if r.badges then
        for _, badge in ipairs(r.badges) do badge:Hide() end
    end
    r.badgeTip = nil
    local bar = (kind == "ghead" or kind == "abil" or kind == "role")
    local ind0 = bar and (4 + (o.depth or 0) * 15) or 0
    r:ClearAllPoints()
    r:SetPoint("TOPLEFT", right.child, "TOPLEFT", ind0, -rowY)
    r:SetWidth(cw - ind0 - (bar and 4 or 0))
    cw = cw - ind0 - (bar and 4 or 0)
    if r.smf then r.smf:Hide() end
    r.icon:Hide(); r.iconBorder:Hide(); r.sign:SetText(""); r.sub:SetText(""); r.right:SetText("")
    r.right:ClearAllPoints()
    r.desc:SetText(""); r.desc:Hide(); r.desc:SetTextColor(1, 1, 1)
    r.title:SetText(""); r.title:SetTextColor(1, 0.82, 0); JournalFont(r.title, 12, true)
    r.title:ClearAllPoints(); r.title:SetWidth(cw - 24)
    r.sub:ClearAllPoints(); r.desc:ClearAllPoints()
    r.sign:ClearAllPoints(); r.icon:ClearAllPoints()
    r.bg:Hide(); r.bL:Hide(); r.bR:Hide(); r.bC:Hide(); r.eff:Hide(); r.effB:Hide(); r.line:Hide(); r.flag:Hide()
    r.hlTex:SetAlpha(bar and 0 or 1)
    r:EnableMouse(true)
    local h, step = 0, 2
    local DARK = st.txt or { 0.12, 0.07, 0.01 }

    if kind == "text" then
        r:EnableMouse(false)
        local ind = o.indent and 14 or 4
        r.desc:SetPoint("TOPLEFT", r, "TOPLEFT", ind, -2)
        r.desc:SetWidth(cw - ind - 6)
        r.desc:SetTextColor(DARK[1], DARK[2], DARK[3])
        r.desc:SetText(o.text); r.desc:Show()
        h = r.desc:GetStringHeight() + 14

    elseif kind == "subhead" then
        r:EnableMouse(false)
        r.title:SetPoint("TOPLEFT", r, "TOPLEFT", 8, -6)
        r.title:SetTextColor(unpack(CREAM)); r.title:SetText(o.text)
        r.line:ClearAllPoints()
        r.line:SetPoint("TOPLEFT", r, "TOPLEFT", 6, -25); r.line:SetPoint("TOPRIGHT", r, "TOPRIGHT", -6, -25)
        r.line:SetHeight(1); r.line:SetTexture(0.42, 0.2, 0.02, 0.7); r.line:Show()
        h = 32

    elseif kind == "role" then
        r.bL:Show(); r.bR:Show(); r.bC:Show()
        SetBarState(r, not o.closed)
        r.sign:SetPoint("LEFT", r, "TOPLEFT", 9, -14)
        r.sign:SetText(o.closed and "+" or "-"); r.sign:SetTextColor(unpack(CREAM))
        JournalFont(r.title, 13, true)
        r.title:SetPoint("LEFT", r, "TOPLEFT", 28, -14)
        r.title:SetText(o.text); r.title:SetTextColor(unpack(CREAM))
        if o.flag then
            r.flag:SetTexture(UI .. o.flag); r.flag:SetWidth(20); r.flag:SetHeight(20)
            r.flag:ClearAllPoints(); r.flag:SetPoint("TOPRIGHT", r, "TOPRIGHT", -10, -4); r.flag:Show()
        end
        r.onClick = function()
            state.groupClosed[o.key] = (not state.groupClosed[o.key]) or nil
            AG:RenderRight()
        end
        h, step = 29, 4
        if not o.closed and o.items then
            local plain, linkedLines, any = {}, {}, false
            local ids = o.boss.imported and not o.boss.tipsByDifficulty and L.SpellNames(o.boss, state.diff)
            for i, t in ipairs(o.items) do
                local l, has, translated = RoleNote(T(FactionText(o.boss, t)), o.boss, ids)
                plain[i] = "• " .. translated
                linkedLines[i] = "• " .. l; any = any or has
            end
            local joined = table.concat(plain, "\n")
            local w = cw - 52
            r.measure:SetWidth(w); r.measure:SetText(joined)
            local th = r.measure:GetStringHeight()
            r.eff:ClearAllPoints(); r.eff:SetPoint("TOPLEFT", r, "TOPLEFT", 8, -23)
            r.eff:SetWidth(cw - 16); r.eff:SetHeight(th + 16); r.eff:Show()
            r.effB:ClearAllPoints()
            r.effB:SetPoint("TOPLEFT", r.eff, "BOTTOMLEFT", 0, 6); r.effB:SetPoint("TOPRIGHT", r.eff, "BOTTOMRIGHT", 0, 6)
            r.effB:Show()
            if any then
                local smf = GetSMF(r)
                smf:ClearAllPoints()
                smf:SetPoint("TOPLEFT", r.eff, "TOPLEFT", 18, -8)
                smf:SetWidth(w); smf:SetHeight(th + 8)
                smf:Clear()
                for _, l in ipairs(linkedLines) do smf:AddMessage(l, DARK[1], DARK[2], DARK[3]) end
                smf:Show()
            else
                r.desc:SetPoint("TOPLEFT", r.eff, "TOPLEFT", 18, -8)
                r.desc:SetWidth(w)
                r.desc:SetTextColor(DARK[1], DARK[2], DARK[3])
                r.desc:SetText(joined); r.desc:Show()
            end
            h = 29 + (th + 16) + 3 - 6
            step = 8
        end

    elseif kind == "health" then
        r:EnableMouse(false)
        r.title:SetPoint("TOPLEFT", r, "TOPLEFT", 4, -4)
        local ac = st.accent or { 1, 0.82, 0 }
        r.title:SetTextColor(ac[1], ac[2], ac[3])
        r.title:SetText(o.text)
        r.desc:SetPoint("TOPLEFT", r, "TOPLEFT", 4, -22)
        r.desc:SetWidth(cw - 10)
        r.desc:SetText(o.sub or ""); r.desc:Show()
        h = (o.sub and o.sub ~= "") and 42 or 24

    elseif kind == "loothead" then
        r:EnableMouse(false)
        r.title:SetPoint("TOPLEFT", r, "TOPLEFT", 5, -8)
        JournalFont(r.title, 13, true, true)
        r.title:SetTextColor(unpack(GOLD))
        local titleHeight = LootLabelHeight(r.title, o.text, cw - 12, 13)
        r.line:ClearAllPoints()
        r.line:SetPoint("BOTTOMLEFT", r, "BOTTOMLEFT", 5, 2)
        r.line:SetPoint("BOTTOMRIGHT", r, "BOTTOMRIGHT", -7, 2)
        r.line:SetHeight(1)
        r.line:SetTexture(0.82, 0.59, 0.28, 0.55)
        r.line:Show()
        h, step = titleHeight + 15, 4

    elseif kind == "item" then
        local entry = o.entry
        local chance = entry[5]
        local quantity = entry[7] and (" ×" .. entry[7]) or ""
        local name, link, quality, ilvl, _, itemType, subtype, _, equipLoc, icon = GetItemInfo(entry[1])
        local slot = equipLoc and equipLoc ~= "" and SlotName(equipLoc) or itemType
        if not name then
            RequestItem(entry[1])
            name = (AG.searchItemNames and AG.searchItemNames[entry[1]]) or T(entry[3]) or T("Item %d"):format(entry[1])
            slot = entry[2] and entry[2] ~= "" and SlotName(entry[2])
        end
        if subtype == slot or subtype == T("Miscellaneous") then subtype = nil end
        if subtype == "" then subtype = nil end
        if not slot or slot == "" then slot, subtype = subtype, nil end

        local color = ITEM_QUALITY_COLORS[quality or 4] or ITEM_QUALITY_COLORS[4]
        r.iconBorder:SetVertexColor(color.r, color.g, color.b)
        r.iconBorder:Show()
        r.icon:SetPoint("TOPLEFT", r.iconBorder, "TOPLEFT", 2, -2)
        r.icon:SetWidth(34); r.icon:SetHeight(34)
        r.icon:SetTexCoord(0.06, 0.94, 0.06, 0.94)
        r.icon:SetTexture(icon or ICON_UNKNOWN)
        r.icon:Show()

        if not r.star then
            r.star = AG.Wishlist.CreateStar(r, function(button)
                local marked = AG.Wishlist.Toggle(state.diff, r.wishID, state.raid, state.boss, r.wishName)
                AG.Wishlist.SetStar(button, marked)
            end)
            r.star:SetPoint("TOPRIGHT", r, "TOPRIGHT", -3, -1)
        end
        r.wishID, r.wishName = entry[1], entry[3]
        AG.Wishlist.SetStar(r.star, AG.Wishlist.Contains(state.diff, entry[1]))
        local textInset, rightInset = 51, 32
        local textWidth = cw - textInset - rightInset
        r.title:SetPoint("TOPLEFT", r, "TOPLEFT", textInset, -4)
        r.title:SetJustifyV("TOP")
        JournalFont(r.title, 13, true, true)
        r.title:SetTextColor(color.r, color.g, color.b)
        local titleHeight = LootLabelHeight(r.title, name .. quantity, textWidth, 13)
        r.bg:SetHeight(titleHeight + 8)
        r.bg:Show()
        r.line:ClearAllPoints()
        r.line:SetPoint("BOTTOMLEFT", r, "BOTTOMLEFT", 45, 1)
        r.line:SetPoint("BOTTOMRIGHT", r, "BOTTOMRIGHT", -7, 1)
        r.line:SetHeight(1)
        r.line:SetTexture(0.87, 0.64, 0.34, 0.28)
        r.line:Show()
        local height = titleHeight + 9
        if slot then
            local gap = 9
            local slotWidth = subtype and math.floor((textWidth - gap) * 0.46) or textWidth
            r.sub:SetPoint("TOPLEFT", r, "TOPLEFT", textInset, -height)
            JournalFont(r.sub, 11, false)
            r.sub:SetTextColor(unpack(INK))
            local metadataHeight = LootLabelHeight(r.sub, slot, slotWidth, 11)
            if subtype then
                r.right:SetPoint("TOPRIGHT", r, "TOPRIGHT", -rightInset, -height)
                JournalFont(r.right, 11, false)
                r.right:SetTextColor(unpack(INK))
                local subtypeHeight = LootLabelHeight(r.right, subtype, textWidth - slotWidth - gap, 11)
                metadataHeight = math.max(metadataHeight, subtypeHeight)
            end
            height = height + metadataHeight + 4
        end
        r.itemLink = link
        if not link then r.itemID = entry[1] end
        local level = ilvl and ilvl > 0 and T("ilvl %d"):format(ilvl)
        local drop = chance and T("Drop chance: %s"):format(chance)
        r.itemDetails = level and drop and (level .. "  ·  " .. drop) or level or drop
        h, step = math.max(44, height), 3

    elseif kind == "ghead" then
        r.bL:Show(); r.bR:Show(); r.bC:Show()
        SetBarState(r, not o.closed)
        r.sign:SetPoint("LEFT", r, "TOPLEFT", 9, -14)
        r.sign:SetText(o.closed and "+" or "-"); r.sign:SetTextColor(unpack(CREAM))
        JournalFont(r.title, 13, true)
        r.title:SetPoint("LEFT", r, "TOPLEFT", 28, -14)
        r.title:SetText(o.text); r.title:SetTextColor(unpack(CREAM))
        r.onClick = function()
            state.groupClosed[o.key] = (not state.groupClosed[o.key]) or nil
            AG:RenderRight()
        end
        h, step = 29, 4

    elseif kind == "abil" then
        local a = o.a
        local source = FactionText(o.boss, a[2] or "")
        local spellID = o.boss.imported and a[3] or L.SpellID(a[3], state.diff)
        local secondID = o.boss.imported and a.x or L.SpellID(a.x, state.diff)
        local desc = source
        if a.nativeTooltip then
            desc = L.code == "ruRU" and a.descRU or source
            if o.open and spellID then desc = ClientSpellDescription(spellID) or desc end
        elseif o.boss.useClientTooltips then
            desc = L.code == "ruRU" and a.descRU or source
            if o.open and spellID then
                local tooltip = ClientSpellDescription(spellID)
                if tooltip then
                    desc = desc ~= "" and tooltip .. "\n\n" .. desc or tooltip
                elseif desc == "" then
                    desc = T("No spell description is available.")
                end
            end
        elseif L.code == "ruRU" or (o.boss.imported and source == "") then
            if spellID then
                desc = source ~= "" and T(source) or T("No spell description is available.")
                if o.open then
                    local first = SpellDescription(spellID)
                    local second = SpellDescription(secondID)
                    desc = first or second or desc
                    if first and second and first ~= second then desc = first .. "\n" .. second end
                end
            else
                local unlinked = L.ICCUnlinked and L.ICCUnlinked[a[1]]
                desc = a.descRU or (unlinked and unlinked[2]) or T(source)
            end
        end
        local canExpand = (desc ~= "") or (a.c ~= nil) or (o.boss.useClientTooltips and spellID ~= nil)
        r.bL:Show(); r.bR:Show(); r.bC:Show()
        SetBarState(r, canExpand and o.open)
        local badgeWidth = SetAbilityBadges(r, o.boss, a)
        local title = o.boss.imported and spellID and GetSpellInfo(spellID) or L.AbilityName(a, spellID)
        local titleHeight = LootLabelHeight(r.title, title, cw - 61 - badgeWidth, 12)
        local headerHeight = math.max(29, titleHeight + 8)
        r.bL:SetHeight(headerHeight); r.bC:SetHeight(headerHeight); r.bR:SetHeight(headerHeight)
        r.sign:SetPoint("LEFT", r, "TOPLEFT", 9, -headerHeight / 2)
        r.sign:SetText(canExpand and (o.open and "-" or "+") or ""); r.sign:SetTextColor(unpack(CREAM))
        r.icon:SetPoint("LEFT", r, "TOPLEFT", 26, -headerHeight / 2)
        r.icon:SetWidth(19); r.icon:SetHeight(19)
        r.icon:SetTexCoord(0.06, 0.94, 0.06, 0.94)
        r.icon:SetTexture(AbilityIcon(a, spellID)); r.icon:Show()
        r.title:SetPoint("LEFT", r, "TOPLEFT", 51, -headerHeight / 2)
        r.title:SetTextColor(unpack(CREAM))
        r.spellID, r.spell2 = spellID, secondID
        r.journalLink = AG.ChatLinks.Token(state.raid, o.boss, state.diff, o.group, o.path)
        r.journalLabel = title
        if canExpand then
            r.onClick = function()
                state.abilOpen[o.key] = (not state.abilOpen[o.key]) or nil
                AG:RenderRight()
            end
        end
        h, step = headerHeight, 4
        if o.open and desc ~= "" then
            local w = cw - 52
            local linked, hasLinks = LinkSpells(o.boss, desc)
            r.measure:SetWidth(w); r.measure:SetText(desc)
            local th = r.measure:GetStringHeight()
            r.eff:ClearAllPoints(); r.eff:SetPoint("TOPLEFT", r, "TOPLEFT", 8, 6 - headerHeight)
            r.eff:SetWidth(cw - 16); r.eff:SetHeight(th + 16); r.eff:Show()
            r.effB:ClearAllPoints()
            r.effB:SetPoint("TOPLEFT", r.eff, "BOTTOMLEFT", 0, 6); r.effB:SetPoint("TOPRIGHT", r.eff, "BOTTOMRIGHT", 0, 6)
            r.effB:Show()
            if hasLinks then
                local smf = GetSMF(r)
                smf:ClearAllPoints()
                smf:SetPoint("TOPLEFT", r.eff, "TOPLEFT", 18, -8)
                smf:SetWidth(w); smf:SetHeight(th + 8)
                smf:Clear(); smf:AddMessage(linked, DARK[1], DARK[2], DARK[3])
                smf:Show()
            else
                r.desc:SetPoint("TOPLEFT", r.eff, "TOPLEFT", 18, -8)
                r.desc:SetWidth(w)
                r.desc:SetTextColor(DARK[1], DARK[2], DARK[3])
                r.desc:SetText(desc); r.desc:Show()
            end
            h = headerHeight + th + 13
            step = 8
        end
    end

    if right.searchTarget and ((kind == "abil" and right.searchTarget.ability == o.a)
        or (kind == "item" and right.searchTarget.panel == "LOOT" and right.searchTarget.id == o.entry[1])) then
        right.searchY = right.searchY or rowY
    end
    r:SetHeight(h); r:Show()
    rowY = rowY + h + step
    return r
end

------------------------------------------------------------------------
-- Loot
------------------------------------------------------------------------
local function RenderLoot()
    local boss = state.boss
    local list = AG.Search.Loot(boss, state.diff, UnitFactionGroup("player"))
    if not list and boss.showAllDifficulties then
        AddRow("text", { text = T("Loot from these enemies is listed under the 25-player difficulties.") })
        return
    end
    local shown, group = 0, nil
    for _, entry in ipairs(list or {}) do
        local ok = AG.LootFilter.Matches(entry, state.class, state.spec)
        if ok and state.slot then
            local equipLoc = select(9, GetItemInfo(entry[1]))
            if not equipLoc or equipLoc == "" then
                equipLoc = AG.LootFilter.EquipmentSlot(entry[1]) or entry[2]
            end
            ok = (SLOT_ALIAS[equipLoc] or equipLoc) == state.slot
        end
        if ok or entry[1] == right.wishItem then
            if entry[6] and entry[6] ~= group then
                AddRow("loothead", { text = T(entry[6]) })
            end
            group = entry[6]
            AddRow("item", { entry = entry })
            shown = shown + 1
        end
    end
    if shown == 0 then
        AddRow("text", { text = T("No loot data for this difficulty / filter yet.") })
    end
end

------------------------------------------------------------------------
-- Abilities (collapsible tree like the retail Encounter Journal)
------------------------------------------------------------------------
local function GroupLabel(boss, g)
    local n = L.code == "ruRU" and (g.nameRU or g.n) or g.n
    if n and boss.factionSplit and string.find(n, " & ", 1, true) then
        local l, r = string.match(n, "^(.-) & (.+)$")
        if l and r then return T((EnemyFaction() == "Horde") and l or r) end
    end
    return T(n)
end

local function AddAbilityTree(boss, list, prefix, depth, group, parentPath)
    for i, a in ipairs(list) do
        if (not a.f) or a.f == EnemyFaction() then      -- a.f: shown only against this enemy faction
            local key = prefix .. ":" .. i
            local open = state.abilOpen[key]
            local path = parentPath .. ":" .. i
            AddRow("abil", { a = a, open = open, key = key, depth = depth, boss = boss, group = group, path = path })
            if open and a.c then AddAbilityTree(boss, a.c, key, depth + 1, group, path) end
        end
    end
end

local function RenderAbilities()
    local boss = state.boss
    if L.code ~= "ruRU" and boss.summary and boss.summary ~= "" then
        AddRow("text", { text = boss.summary })
    end

    local groups = AbilityGroups(boss)
    if not groups or #groups == 0 then
        AddRow("text", { text = T("No ability data for this difficulty.") })
        return
    end
    local partial = boss.partialModes and boss.partialModes[state.diff]
    if boss.imported and (partial or not (boss.abilities and boss.abilities[state.diff])) then
        local message = partial and "Some spell variants for this difficulty are confirmed. The other entries are general reference."
            or "General reference. The source did not confirm the spell variants for this difficulty."
        AddRow("text", { text = T(message) })
    end
    for gi, g in ipairs(groups) do
        if not g.faction or g.faction == EnemyFaction() then
            local gkey = AbilityGroupKey(boss, gi)
            local closed = state.groupClosed[gkey]
            AddRow("ghead", { text = GroupLabel(boss, g) or Name(boss), closed = closed, key = gkey })
            if not closed then
                if g.note then
                    local note = FactionText(boss, g.note)
                    AddRow("text", { text = (L.ICCNotes and L.ICCNotes[note]) or T(note), indent = true })
                end
                AddAbilityTree(boss, g.a or {}, gkey, 0, gi, "")
            end
        end
    end
end

local function SetOpenTree(list, prefix, open)
    for i, a in ipairs(list) do
        local key = prefix .. ":" .. i
        state.abilOpen[key] = open or nil
        if a.c then SetOpenTree(a.c, key, open) end
    end
end

local function SetAllAbilities(open)
    local boss = state.boss
    local groups = boss and AbilityGroups(boss)
    if not groups then return end
    for gi, g in ipairs(groups) do
        local gkey = AbilityGroupKey(boss, gi)
        state.groupClosed[gkey] = (not open) or nil
        SetOpenTree(g.a or {}, gkey, open)
    end
    AG:RenderRight()
end

------------------------------------------------------------------------
-- Portrait frames for the future model panel
------------------------------------------------------------------------
local function MakePortraitFrame(parent, layer, width, height)
    local texture = parent:CreateTexture(nil, layer)
    texture:SetTexture(UI .. "portrait-frame")
    texture:SetTexCoord(0, 1, 0, 208 / 256)
    texture:SetWidth(width)
    texture:SetHeight(height)
    return texture
end

function AG:RenderModel()
    local boss = state.boss
    local holder = right.modelHolder
    local entries = {}
    if not boss.isTrash then
        for _, portrait in ipairs(boss.modelPortraits or {}) do
            if not portrait.faction or portrait.faction == EnemyFaction() then
                entries[#entries + 1] = portrait
            end
        end
        if #entries == 0 then entries[1] = boss end
    end
    if state.modelIndex > #entries then state.modelIndex = 1 end
    for _, button in ipairs(right.modelButtons) do button:Hide() end
    for index = 1, #entries do
        local entry = entries[index]
        local button = right.modelButtons[index]
        if not button then
            button = CreateFrame("Button", nil, holder)
            button:SetWidth(51.7)
            button:SetHeight(42)
            button.image = button:CreateTexture(nil, "BACKGROUND")
            button.image:SetWidth(38); button.image:SetHeight(38)
            button.image:SetPoint("CENTER", button, "CENTER", 3.2, 0.2)
            button.ring = MakePortraitFrame(button, "ARTWORK", 51.7, 42)
            button.ring:SetPoint("CENTER", button, "CENTER")
            button:SetScript("OnClick", function(self)
                state.modelIndex = self.index
                AG:RenderModel()
            end)
            button:SetScript("OnEnter", function(self)
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                GameTooltip:SetText(Name(self.entry))
                GameTooltip:Show()
            end)
            button:SetScript("OnLeave", function() GameTooltip:Hide() end)
            right.modelButtons[index] = button
        end
        button.index, button.entry = index, entry
        button:ClearAllPoints()
        button:SetPoint("TOPLEFT", holder, "TOPLEFT", 8 + math.floor((index - 1) / 7) * 51,
            -8 - ((index - 1) % 7) * 43)
        local art = AG.ModelArt.Get(entry)
        local portrait = entry.mapPortrait or (art and art.portrait)
        button.image:SetTexture(portrait)
        if portrait then button.image:Show() else button.image:Hide() end
        local tint = index == state.modelIndex and 1 or 0.72
        button.ring:SetVertexColor(tint, tint, tint)
        button:Show()
    end
    local selected = entries[state.modelIndex]
    local media = "Interface\\AddOns\\AdventureGuide\\Media\\models\\"
    local raid = state.raid
    local scene = raid.modelBackground
    if not scene and raid.expansion ~= "TBC" then
        scene = raid.kind == "DUNGEONS" and raid.bg or (media .. raid.key .. ".tga")
    end
    if scene then holder.scene:SetTexture(scene) else holder.scene:SetTexture(0.16, 0.14, 0.10, 1) end
    local art = AG.ModelArt.Get(selected)
    holder.image:ClearAllPoints()
    local inset = #entries > 7 and 108 or 62
    local side = math.min(JR.rightW - inset - 8, JR.h - 78)
    holder.image:SetWidth(side); holder.image:SetHeight(side)
    holder.image:SetPoint("CENTER", holder, "CENTER", (inset - 8) / 2, 15)
    holder.image:SetTexture(art and art.model)
    if art then
        holder.image:Show()
    else
        holder.image:Hide()
    end
    holder.name:SetText(selected and Name(selected) or "")
    if selected then holder.caption:Show() else holder.caption:Hide() end
end

------------------------------------------------------------------------
-- Right panel orchestration
------------------------------------------------------------------------
function AG:UpdateTabs()
    local boss = state.boss
    if not boss then return end
    local hasAbil = not boss.noAbilities
    if boss.isLootOnly or (state.panel == "ABILITIES" and not hasAbil) then state.panel = "LOOT" end
    local y = -84
    for _, t in ipairs(sideTabs) do
        local visible = t.key == "LOOT" or (not boss.isLootOnly and (t.key ~= "ABILITIES" or hasAbil))
        if visible then
            t:ClearAllPoints()
            t:SetPoint("TOPLEFT", f, "TOPRIGHT", -38, y)
            y = y - 44
            t:Show()
            local sel = (state.panel == t.key)
            t:SetChecked(sel)
            if sel then t.ico:SetVertexColor(1, 1, 1) else t.ico:SetVertexColor(0.62, 0.62, 0.62) end
        else
            t:Hide()
        end
    end
end

local ROLE_LABEL = { TANK = T("Tank"), MELEE = T("Melee"), RANGED = T("Ranged"),
    HEALER = T("Healer"), RAID = T("Raid-wide takeaways"), PARTY = T("For the group"), DPS = T("Damage dealers"),
    LEADER = T("Raid leader"), DEMOLISHER = T("Demolishers"), SIEGE = T("Siege engines"),
    CHOPPER = T("Choppers"), ARENA = T("Arena team"), GAUNTLET = T("Gauntlet team") }
local ROLE_FLAG = { TANK = "flag-tank", HEALER = "flag-heal", MELEE = "flag-dps", RANGED = "flag-dps",
    DPS = "flag-dps" }

local function RenderOverviewTab()
    local boss, any = state.boss, false
    local localized = state.raid.key == "ICC" and L.ICCOverview and L.ICCOverview[boss.npc]
    if boss.lore then
        local loreRU = boss.loreRU or (L.ICCLore and L.ICCLore[boss.npc])
        AddRow("text", { text = (L.code == "ruRU" and loreRU) or T(boss.lore) })
        any = true
    end
    local tips = boss.tipsByDifficulty and boss.tipsByDifficulty[state.diff] or boss.tips
    if tips and #tips > 0 then
        AddRow("subhead", { text = T("Notes by role") })
        for i, sec in ipairs(tips) do
            local key = boss.name .. ":tip:" .. i
            AddRow("role", { text = ROLE_LABEL[sec.role] or sec.role, flag = ROLE_FLAG[sec.role], items = localized and localized[sec.role] and { localized[sec.role] } or sec.items,
                             closed = state.groupClosed[key], key = key, boss = boss })
        end
        any = true
    end
    if not any then
        AddRow("text", { text = T("No overview data yet.") })
    end
end

local function RenderLootFilter()
    local strip = right.lootFilter
    local active = state.panel == "LOOT" and (state.class or state.slot)
    local y = IsJournal() and 44 or 34
    if active then
        local selection = state.class and ClassName(state.class)
        if state.spec then selection = selection .. " — " .. LootClassName() end
        local class = selection and T("Class filter: %s"):format(selection)
        local slot = state.slot and T("Slot filter: %s"):format(SlotName(state.slot))
        local text = class and slot and (class .. "  ·  " .. slot) or class or slot
        local height = LootLabelHeight(strip.label, text, ContentWidth() - 32, 10) + 6
        strip:SetHeight(height)
        strip:Show()
        y = y + height
    else
        strip:Hide()
    end
    right.scroll:SetPoint("TOPLEFT", right.frame, "TOPLEFT", IsJournal() and 8 or 0, -y)
end

function AG:RenderRight()
    if not (state.boss and f and f:IsShown()) then return end
    AG:UpdateTabs()
    right.overview:Hide()
    local p = state.panel
    RenderLootFilter()
    right.classDrop:Hide(); right.slotDrop:Hide(); right.btnExpand:Hide(); right.btnCollapse:Hide()
    right.diffDrop:Show()
    right.bossTitle:Hide()
    if p == "MODEL" then
        right.diffDrop:Hide()
        right.scroll:Hide(); right.modelHolder:Show()
        AG:RenderModel()
        return
    end
    right.modelHolder:Hide(); right.scroll:Show()
    right.child:SetWidth(ContentWidth())
    ResetRows()
    if p == "OVERVIEW" then
        right.bossTitle:SetText(Name(state.boss)); right.bossTitle:Show()
        RenderOverviewTab()
    elseif p == "LOOT" then
        right.classDrop:Show(); right.slotDrop:Show()
        RenderLoot()
    else
        right.btnExpand:Show(); right.btnCollapse:Show()
        RenderAbilities()
    end
    right.child:SetHeight(math.max(rowY, 1))
end

------------------------------------------------------------------------
-- Dropdowns (3.3.5 signatures: frame first)
------------------------------------------------------------------------
local function MakeDrop(name, parent, width)
    local d = CreateFrame("Frame", name, parent, "UIDropDownMenuTemplate")
    UIDropDownMenu_SetWidth(d, width)
    return d
end

local function InitDiffDrop(self)
    local raid = state.raid
    for _, key in ipairs(raid and raid.diffs or { "10N" }) do
        local info = {}
        info.text = DiffText(key)
        info.arg1 = key
        info.checked = (state.diff == key)
        info.func = function(_, k)
            right.wishItem = nil
            state.diff = k
            if raid and raid.kind == "DUNGEONS" then DB().dungeonDiff = k else DB().diff = k end
            if state.boss and not BossVisible(state.boss) then state.boss = nil end
            BuildBossList()
            AG:Update()
        end
        UIDropDownMenu_AddButton(info)
    end
end

local function SelectLootClass(_, class, spec)
    right.wishItem = nil
    state.class, state.spec = class, spec
    CloseDropDownMenus()
    UIDropDownMenu_SetText(right.classDrop, LootClassName())
    right.scroll:SetVerticalScroll(0)
    AG:RenderRight()
end

local function InitClassDrop(self, level)
    if level == 2 then
        local class = UIDROPDOWNMENU_MENU_VALUE
        local specs = AG.LootFilter.classes[class]
        if not specs then return end
        UIDropDownMenu_AddButton({
            text = T("All specializations"), arg1 = class, func = SelectLootClass,
            checked = state.class == class and state.spec == nil,
        }, level)
        for spec in ipairs(specs) do
            UIDropDownMenu_AddButton({
                text = AG.LootFilter.SpecName(class, spec),
                arg1 = class, arg2 = spec, func = SelectLootClass,
                checked = state.class == class and state.spec == spec,
            }, level)
        end
        return
    end
    UIDropDownMenu_AddButton({
        text = T("All classes"), checked = (state.class == nil), func = SelectLootClass,
    }, 1)
    for _, class in ipairs(CLASSES) do
        UIDropDownMenu_AddButton({
            text = ClassName(class), checked = (state.class == class), hasArrow = true, value = class,
            arg1 = class, func = SelectLootClass,
        }, 1)
    end
end

local function InitSlotDrop(self)
    local info = {}
    info.text = T("All slots")
    info.checked = (state.slot == nil)
    info.func = function()
        right.wishItem = nil
        state.slot = nil
        UIDropDownMenu_SetText(right.slotDrop, T("All slots"))
        AG:RenderRight()
    end
    UIDropDownMenu_AddButton(info)
    for _, s in ipairs(SLOTS) do
        local i2 = {}
        i2.text = SlotName(s)
        i2.arg1 = s
        i2.checked = (state.slot == s)
        i2.func = function(_, k)
            right.wishItem = nil
            state.slot = k
            UIDropDownMenu_SetText(right.slotDrop, SlotName(k))
            AG:RenderRight()
        end
        UIDropDownMenu_AddButton(i2)
    end
end

local function InitExpDrop(self)
    for _, e in ipairs(AG.expansions) do
        local info = {}
        info.text = Name(e)
        info.arg1 = e.key
        info.checked = (state.expansion == e.key)
        info.func = function(_, k)
            state.expansion = k
            home.scroll:SetVerticalScroll(0)
            AG:Update()
        end
        UIDropDownMenu_AddButton(info)
    end
end

------------------------------------------------------------------------
-- Boss list (left side)
------------------------------------------------------------------------
local function ColorBossButtons()
    local st = CurStyle()
    for _, b in ipairs(bossButtons) do
        if st.layout == "journal" then
            b.bg:SetTexture(UI .. "boss-bar"); b.bg:SetTexCoord(0, 0.6484, 0, 1)
            b.sel:SetTexture(UI .. "boss-bar-hl"); b.sel:SetTexCoord(0, 0.6484, 0, 1); b.sel:SetBlendMode("ADD")
            b.sel:SetVertexColor(1, 0.90, 0.72, 0.82)
            b.text:SetTextColor(unpack(CREAM))
        else
            b.bg:SetTexCoord(0, 1, 0, 1); b.bg:SetTexture(st.row[1], st.row[2], st.row[3], st.row[4] + 0.1)
            b.sel:SetTexCoord(0, 1, 0, 1); b.sel:SetBlendMode("BLEND"); b.sel:SetTexture(st.head[1], st.head[2], st.head[3], 0.85)
            b.text:SetTextColor(1, 0.82, 0)
        end
    end
end

local function SelectBoss(boss, wishItem)
    right.wishItem = wishItem
    state.boss = boss
    state.modelIndex = 1
    for _, b in ipairs(bossButtons) do
        if b.boss == boss then b.sel:Show() else b.sel:Hide() end
    end
    if right.scroll then right.scroll:SetVerticalScroll(0) end
    AG:Update()
end

local function OpenMap()
    local instance = state.raid
    local opened = AG.InstanceMap:Open(instance, BossVisible, EnemyFaction(), function(boss)
        f:Show()
        if boss then
            state.panel = "OVERVIEW"
            SelectBoss(boss)
            for index, button in ipairs(bossButtons) do
                if button.boss == boss and button:IsShown() then
                    left.scroll:SetVerticalScroll(math.min((index - 1) * 54, left.scroll:GetVerticalScrollRange()))
                    break
                end
            end
        else
            AG:Update()
        end
    end)
    if opened then f:Hide() end
end

BuildBossList = function()
    for _, b in ipairs(bossButtons) do b:Hide() end
    local raid = state.raid
    if not raid then return end
    local bw = JR.leftW - 26 - 4
    local visible = 0
    for _, boss in ipairs(raid.bosses) do
        if BossVisible(boss) then
        visible = visible + 1
        local i = visible
        local b = bossButtons[i]
        if not b then
            b = CreateFrame("Button", nil, left.child)
            b:SetHeight(52)
            b.bg = b:CreateTexture(nil, "BACKGROUND"); b.bg:SetAllPoints(b)
            b.sel = b:CreateTexture(nil, "BORDER"); b.sel:SetAllPoints(b); b.sel:Hide()
            b.icon = b:CreateTexture(nil, "ARTWORK")                     -- fallback icon (bosses without a picture)

            b.ring = b:CreateTexture(nil, "ARTWORK")                     -- round frame
            b.ring:SetTexture(UI .. "border-portrait")
            b.ring:SetWidth(48); b.ring:SetHeight(48)
            b.ring:SetPoint("CENTER", b.icon, "CENTER", 0, 0)
            b.pic = b:CreateTexture(nil, "OVERLAY")                      -- boss picture on top of the circle
            b.text = b:CreateFontString(nil, "ARTWORK", "GameFontNormal")
            JournalFont(b.text, 14, true)
            b.text:SetJustifyH("LEFT")
            b:SetScript("OnClick", function(self)
                local boss = self.boss
                if IsShiftKeyDown() and not boss.isLootOnly then
                    AG.ChatLinks.Insert(AG.ChatLinks.Token(state.raid, boss, state.diff), Name(boss))
                else
                    SelectBoss(boss)
                end
            end)
            b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")
            bossButtons[i] = b
        end
        b.boss = boss
        b:SetWidth(bw)
        b:ClearAllPoints()
        b:SetPoint("TOPLEFT", left.child, "TOPLEFT", 0, -(i - 1) * 54)
        local factionArt = boss.listPicByEnemy or boss.picByEnemy
        local pic = (factionArt and factionArt[EnemyFaction()]) or boss.listPic or boss.pic
        b.text:ClearAllPoints(); b.pic:ClearAllPoints()
        if pic then
            local h = (pic.w == pic.h) and 54 or 58
            local w = h * pic.w / pic.h
            b.pic:SetTexture(pic.tex); b.pic:SetTexCoord(0, 1, 0, 1)
            b.pic:SetWidth(w); b.pic:SetHeight(h)
            b.pic:SetPoint("BOTTOMLEFT", b, "BOTTOMLEFT", 2, -1)
            b.pic:Show(); b.icon:Hide(); b.ring:Hide()
        elseif boss.isTrash or boss.recipeIconItem then
            local texture = boss.isTrash and (UI .. "trash-ghoul.tga")
                or (GetItemIcon and GetItemIcon(boss.recipeIconItem))
                or select(10, GetItemInfo(boss.recipeIconItem))
                or (ICON .. "INV_Scroll_04")
            b.pic:Hide(); b.ring:Hide()
            -- The portrait socket is already painted into boss-bar at x = 40 of its 332 visible texels.
            local socketX = bw * 40 / 332
            b.icon:ClearAllPoints()
            if boss.isTrash then
                b.icon:SetWidth(52); b.icon:SetHeight(52)
                b.icon:SetPoint("BOTTOM", b, "BOTTOMLEFT", socketX, 5)
                b.icon:SetTexCoord(0, 1, 0, 1)
            else
                b.icon:SetWidth(35); b.icon:SetHeight(35)
                b.icon:SetPoint("CENTER", b, "LEFT", socketX, -2)
                b.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
            end
            b.icon:SetTexture(texture)
            b.icon:Show()
        else
            b.pic:Hide(); b.icon:Hide(); b.ring:Hide()
        end
        local textX = (raid.hasBossArt and (raid.expansion == "WOTLK" or pic)) and 118 or ((boss.isTrash or boss.recipeIconItem) and 78 or 14)
        b.text:SetPoint("LEFT", b, "LEFT", textX, 0)
        SetWrappedTitle(b.text, Name(boss), bw - textX - 10)
        if boss == state.boss then b.sel:Show() else b.sel:Hide() end
        b:Show()
        end
    end
    left.scroll:SetVerticalScroll(0)
    left.child:SetWidth(bw)
    left.child:SetHeight(math.max(1, visible * 54))
    ColorBossButtons()
end

function AG:SelectRaid(raid)
    right.wishItem = nil
    state.raid = raid
    state.expansion = raid.expansion or state.expansion
    state.tab = raid.kind or "RAIDS"
    state.boss = nil
    local savedDifficulty = raid.kind == "DUNGEONS" and DB().dungeonDiff or DB().diff
    state.diff = raid.diffs[1]
    for _, difficulty in ipairs(raid.diffs) do
        if difficulty == savedDifficulty then state.diff = difficulty; break end
    end
    BuildBossList()
    for _, b in ipairs(bossButtons) do b.sel:Hide() end
    AG:Update()
end

local function OpenSearchResult(entry, fromWishlist)
    AG:SelectRaid(entry.raid)
    if entry.mode then
        state.diff = entry.mode
        BuildBossList()
    end
    state.panel = entry.panel
    if entry.panel == "LOOT" and not fromWishlist then state.class, state.spec, state.slot = nil, nil, nil end
    if entry.ability then
        local groupKey = AbilityGroupKey(entry.boss, entry.group)
        state.groupClosed[groupKey] = nil
        local key = groupKey
        for part in entry.path:gmatch(":%d+") do
            key = key .. part
            state.abilOpen[key] = true
        end
    end
    right.searchTarget, right.searchY = entry, nil
    SelectBoss(entry.boss, fromWishlist and entry.id or nil)
    if right.searchY then
        if right.scroll.UpdateScrollChildRect then right.scroll:UpdateScrollChildRect() end
        right.scroll:SetVerticalScroll(math.min(right.searchY, right.scroll:GetVerticalScrollRange()))
    end
    right.searchTarget, right.searchY = nil, nil
end

------------------------------------------------------------------------
-- Home (raid cards)
------------------------------------------------------------------------
local CARD_W, CARD_H, CARD_GAP, CARD_COLUMNS = 190, 101, 14, 4

local function InstanceList()
    if state.tab == "DUNGEONS" then return AG.dungeons end
    return AG.raids
end

local function BuildHome()
    for _, c in ipairs(homeCards) do c:Hide() end
    home.about:Hide()
    AG.Sets.Hide()
    home.scroll:Show()
    if state.tab == "SUGGESTED" then
        AG.Wishlist.Hide()
        home.expDrop:Hide()
        home.scroll:Hide()
        AG.Suggested.Show()
        return
    end
    AG.Suggested.Hide()
    if state.tab == "ABOUT" then
        AG.Wishlist.Hide()
        home.expDrop:Hide()
        home.scroll:Hide()
        home.about:Show()
        return
    end
    if state.tab == "WISHLIST" then
        home.expDrop:Hide()
        AG.Wishlist.Render(home.frame, OpenSearchResult, BuildHome, RequestItem, DiffText)
        if home.scroll.UpdateScrollChildRect then home.scroll:UpdateScrollChildRect() end
        home.scroll:SetVerticalScroll(math.min(home.scroll:GetVerticalScroll(), home.scroll:GetVerticalScrollRange()))
        return
    end
    AG.Wishlist.Hide()
    home.expDrop:Show()
    if state.tab == "SETS" then
        AG.Sets.Render(home.frame, state.expansion, RequestItem)
        if home.scroll.UpdateScrollChildRect then home.scroll:UpdateScrollChildRect() end
        local focusY = AG.Sets.ConsumeFocus()
        home.scroll:SetVerticalScroll(math.min(focusY or home.scroll:GetVerticalScroll(), home.scroll:GetVerticalScrollRange()))
        return
    end
    local cols = CARD_COLUMNS
    local n = 0
    for _, raid in ipairs(InstanceList()) do
        if raid.expansion == state.expansion then
            n = n + 1
            local c = homeCards[n]
            if not c then
                c = CreateFrame("Button", nil, home.frame)
                c:SetWidth(CARD_W); c:SetHeight(CARD_H)
                c.tex = c:CreateTexture(nil, "BACKGROUND")
                c.tex:SetPoint("TOPLEFT", c, "TOPLEFT", 3, -3); c.tex:SetPoint("BOTTOMRIGHT", c, "BOTTOMRIGHT", -3, 3)
                c.shade = c:CreateTexture(nil, "BORDER")                   -- title band on top of the picture
                c.shade:SetPoint("TOPLEFT", c, "TOPLEFT", 3, -3); c.shade:SetPoint("TOPRIGHT", c, "TOPRIGHT", -3, -3)
                c.shade:SetHeight(38); c.shade:SetTexture(FLAT)
                c.shade:SetGradientAlpha("VERTICAL", 0, 0, 0, 0, 0, 0, 0, 0.60)
                c.frame = CreateFrame("Frame", nil, c)
                c.frame:SetAllPoints(c)
                c.frame:SetBackdrop({ edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 12,
                    insets = { left = 3, right = 3, top = 3, bottom = 3 } })
                c.frame:SetBackdropBorderColor(0.48, 0.58, 0.68, 1)
                c.text = c.frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
                JournalFont(c.text, 16, true, true); c.text:SetTextColor(unpack(GOLD))
                c.text:SetPoint("TOP", c, "TOP", 0, -11)
                c.text:SetWidth(CARD_W - 16)
                c:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
                c:SetScript("OnClick", function(self) AG:SelectRaid(self.raid) end)
                homeCards[n] = c
            end
            c.raid = raid
            if raid.bg then c.tex:SetTexture(raid.bg) else c.tex:SetTexture(0.05, 0.1, 0.12, 0.9) end
            SetWrappedTitle(c.text, Name(raid), CARD_W - 16)
            c:ClearAllPoints()
            c:SetPoint("TOPLEFT", home.frame, "TOPLEFT",
                ((n - 1) % cols) * (CARD_W + CARD_GAP), -math.floor((n - 1) / cols) * (CARD_H + CARD_GAP))
            c:Show()
        end
    end
    home.frame:SetHeight(math.max(1, math.ceil(n / cols) * (CARD_H + CARD_GAP)))
end

------------------------------------------------------------------------
-- Style
------------------------------------------------------------------------
function AG:ApplyLayout()
    if not f then return end
    local jr, st = IsJournal(), CurStyle()
    for _, c in ipairs({ f.crumbHome, f.crumbRaid, f.crumbBoss }) do c:ApplyArt() end
    f.title:ClearAllPoints(); f.close:ClearAllPoints(); f.gear:ClearAllPoints(); f.crumbHome:ClearAllPoints()
    home.root:ClearAllPoints(); left.frame:ClearAllPoints(); right.frame:ClearAllPoints()
    left.scroll:ClearAllPoints(); right.scroll:ClearAllPoints(); left.title:ClearAllPoints()
    if jr then
        f.title:SetPoint("TOPLEFT", f, "TOPLEFT", 72, -17); f.title:SetWidth(BOOK_RIGHT - 145); f.title:SetJustifyH("CENTER")
        f.close:SetPoint("TOPRIGHT", f, "TOPRIGHT", -35, -13); f.close:SetWidth(23); f.close:SetHeight(21)
        f.gear:SetPoint("RIGHT", f.close, "LEFT", -4, 0)
        f.crumbHome:SetPoint("TOPLEFT", f, "TOPLEFT", 80, -39)
        local tabX = 22
        for _, t in ipairs(f.bottomTabs) do
            t:ClearAllPoints(); t:SetPoint("TOPLEFT", f, "TOPLEFT", tabX, -BOOK_BOTTOM + 2)
            tabX = tabX + t:GetWidth() + 6
        end
        home.root:SetPoint("TOPLEFT", f, "TOPLEFT", 22, -72); home.root:SetWidth(BOOK_RIGHT - 34); home.root:SetHeight(361)
        left.frame:SetPoint("TOPLEFT", f, "TOPLEFT", JR.leftX, -JR.topY); left.frame:SetWidth(JR.leftW); left.frame:SetHeight(JR.h)
        right.frame:SetPoint("TOPLEFT", f, "TOPLEFT", JR.rightX, -JR.topY); right.frame:SetWidth(JR.rightW); right.frame:SetHeight(JR.h)
        left.title:SetPoint("LEFT", left.head.ring, "RIGHT", 7, 0); left.title:SetWidth(246); left.title:SetJustifyH("LEFT")
        left.scroll:SetPoint("TOPLEFT", left.frame, "TOPLEFT", 8, -58)
        left.scroll:SetPoint("BOTTOMRIGHT", left.frame, "BOTTOMRIGHT", -26, 10)
        right.scroll:SetPoint("TOPLEFT", right.frame, "TOPLEFT", 8, -44)
        right.scroll:SetPoint("BOTTOMRIGHT", right.frame, "BOTTOMRIGHT", -26, 10)
        f.grip:Hide()
        left.page:Show(); right.page:Show()
        left.title:SetTextColor(unpack(CREAM))
    else
        f.title:SetPoint("TOP", f, "TOP", 0, -14); f.title:SetWidth(0); f.title:SetJustifyH("CENTER")
        f.close:SetPoint("TOPRIGHT", f, "TOPRIGHT", -4, -4); f.close:SetWidth(32); f.close:SetHeight(32)
        f.gear:SetPoint("RIGHT", f.close, "LEFT", -2, 0)
        f.crumbHome:SetPoint("TOPLEFT", f, "TOPLEFT", 18, -36)
        local tabX = 22
        for _, t in ipairs(f.bottomTabs) do
            t:ClearAllPoints(); t:SetPoint("TOPLEFT", f, "BOTTOMLEFT", tabX, 7)
            tabX = tabX + t:GetWidth() + 6
        end
        home.root:SetPoint("TOPLEFT", f, "TOPLEFT", 20, -70); home.root:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -20, 28)
        left.frame:SetPoint("TOPLEFT", f, "TOPLEFT", LEFT_X, -66); left.frame:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", LEFT_X, 28)
        left.frame:SetWidth(LEFT_W)
        right.frame:SetPoint("TOPLEFT", f, "TOPLEFT", RIGHT_X, -62); right.frame:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -MARGIN, 28)
        left.title:SetPoint("TOPLEFT", left.frame, "TOPLEFT", 4, 0)
        left.scroll:SetPoint("TOPLEFT", left.frame, "TOPLEFT", 0, -28)
        left.scroll:SetPoint("BOTTOMRIGHT", left.frame, "BOTTOMRIGHT", -24, 0)
        right.scroll:SetPoint("TOPLEFT", right.frame, "TOPLEFT", 0, -34)
        right.scroll:SetPoint("BOTTOMRIGHT", right.frame, "BOTTOMRIGHT", -SCROLLBAR + 2, 0)
        if not DB().locked then f.grip:Show() end
        left.page:Hide(); right.page:Hide()
        left.title:SetTextColor(1, 0.82, 0)
    end
end

function AG:ApplyLock()
    if not f then return end
    if DB().locked or IsJournal() then f.grip:Hide() else f.grip:Show() end
end

function AG:ApplyStyle()
    if not f then return end
    local db, s = DB(), CurStyle()
    if s.layout == "journal" then
        f:SetBackdrop(nil)
        f:SetWidth(s.fixedW); f:SetHeight(s.fixedH)
        f:SetHitRectInsets(0, 34, 0, 75)
        for _, t in ipairs(f.tiles) do t:Show() end
    else
        f:SetBackdrop({
            bgFile = s.bg, edgeFile = s.edge, tile = s.tile, tileSize = s.tileSize, edgeSize = s.edgeSize,
            insets = { left = s.inset, right = s.inset, top = s.inset, bottom = s.inset },
        })
        f:SetBackdropColor(s.color[1], s.color[2], s.color[3], s.color[4])
        f:SetBackdropBorderColor(s.border[1], s.border[2], s.border[3], s.border[4])
        f:SetWidth(db.width); f:SetHeight(db.height)
        f:SetHitRectInsets(0, 0, 0, 0)
        for _, t in ipairs(f.tiles) do t:Hide() end
    end
    f:SetAlpha(db.alpha)
    f:SetScale(db.scale)
    AG:ApplyLayout()
    AG:ApplyLock()
    if state.raid then BuildBossList() end
    ColorBossButtons()
    AG:Update()
end

------------------------------------------------------------------------
-- Main update
------------------------------------------------------------------------
function AG:RenderOverview()
    local ov, raid = right.overview, state.raid
    if raid.bg then ov.img:SetTexture(raid.bg) else ov.img:SetTexture(0.05, 0.10, 0.12, 0.9) end
    SetWrappedTitle(ov.title, Name(raid), JR.rightW - 44)
    ov.hint:SetText((L.code == "ruRU" and raid.loreRU) or T(raid.lore) or "")
    if AG.maps[raid.key] then ov.mapButton:Show() else ov.mapButton:Hide() end
    ov:Show()
end

local function SetButtonArt(button, selected)
    if button.bevel then
        local r, g, b = 0.57, 0.53, 0.47
        if selected then r, g, b = 1, 0.77, 0.19 end
        button.bevel:SetGradientAlpha("VERTICAL", r, g, b, selected and 0.85 or 0.5, r, g, b, 0)
    end
    if selected then
        button.edge:SetVertexColor(0.86, 0.62, 0.12)
        button.fill:SetGradientAlpha("VERTICAL", 0.43, 0.28, 0.06, 1, 0.09, 0.08, 0.07, 1)
        button.label:SetTextColor(unpack(CREAM))
    else
        button.edge:SetVertexColor(0.36, 0.31, 0.24)
        button.fill:SetGradientAlpha("VERTICAL", 0.105, 0.085, 0.062, 1, 0.18, 0.155, 0.12, 1)
        button.label:SetTextColor(unpack(GOLD))
    end
end

function AG:Update()
    if not f then return end
    local suggested=state.tab=="SUGGESTED" and not state.raid
    f.crumbHome:SetText(T("Home"))
    f.crumbRaid:Hide(); f.crumbBoss:Hide()
    if state.raid then
        f.crumbRaid:SetText(Name(state.raid)); f.crumbRaid:Show()
        if state.boss then f.crumbBoss:SetText(Name(state.boss)); f.crumbBoss:Show() end
    end
    for _, t in ipairs(f.bottomTabs) do
        local selected = t.key == state.tab
        SetButtonArt(t, selected)
        t:SetHeight(selected and 30 or 25)
    end
    home.root:Hide(); AG.Sets.Hide(); left.frame:Hide(); right.frame:Hide(); right.overview:Hide()
    if state.raid or state.tab ~= "SUGGESTED" then AG.Suggested.Hide() end
    for _, t in ipairs(sideTabs) do t:Hide() end
    right.modelHolder:Hide(); right.bossTitle:Hide()

    if not state.raid then
        local titles = { ABOUT = "About the addon", WISHLIST = "Wishlist", SETS = "Equipment sets", RAIDS = "Raids", DUNGEONS = "Dungeons", SUGGESTED = "Suggested Content" }
        home.title:SetText(T(titles[state.tab]))
        home.root:Show()
        local burningCrusade = state.expansion == "TBC" and (state.tab == "RAIDS" or state.tab == "DUNGEONS" or state.tab == "SETS")
        local classic = state.expansion == "CLASSIC" and (state.tab == "RAIDS" or state.tab == "DUNGEONS" or state.tab == "SETS")
        if suggested then
            home.bg:Hide();home.frost:Hide();home.divider:Hide();home.title:Hide()
        else
            home.bg:Show();home.frost:Show();home.divider:Show();home.title:Show()
            home.bg:SetTexture(UI .. (classic and "bg-raids-classic.tga" or burningCrusade and "bg-raids-burning-crusade.tga" or "bg-raids-ice"))
        end
        if classic then
            home.bg:SetVertexColor(1, 1, 1)
            home.frost:SetGradientAlpha("VERTICAL", 0.22, 0.09, 0.025, 0, 0.58, 0.24, 0.06, 0.55)
            home.divider:SetGradientAlpha("VERTICAL", 0.25, 0.12, 0.02, 0.12, 0.76, 0.42, 0.15, 0.65)
        elseif burningCrusade then
            home.bg:SetVertexColor(1, 1, 1)
            home.frost:SetGradientAlpha("VERTICAL", 0.24, 0.34, 0.07, 0, 0.61, 0.76, 0.29, 0.62)
            home.divider:SetGradientAlpha("VERTICAL", 0.28, 0.35, 0.07, 0.10, 0.78, 0.79, 0.33, 0.72)
        elseif not suggested then
            home.bg:SetVertexColor(0.81, 0.89, 1)
            home.frost:SetGradientAlpha("VERTICAL", 0.17, 0.39, 0.58, 0, 0.53, 0.83, 0.98, 0.63)
            home.divider:SetGradientAlpha("VERTICAL", 0.085, 0.30, 0.40, 0.08, 0.34, 0.62, 0.69, 0.64)
        end
        for _, e in ipairs(AG.expansions) do
            if e.key == state.expansion then UIDropDownMenu_SetText(home.expDrop, Name(e)) end
        end
        BuildHome()
    else
        left.frame:Show(); right.frame:Show()
        SetWrappedTitle(left.title, Name(state.raid), 246)
        left.head.img:SetTexture(state.raid.portrait)
        if state.raid.portrait then left.head.img:Show() else left.head.img:Hide() end
        UIDropDownMenu_SetText(right.diffDrop, DiffText(state.diff))
        UIDropDownMenu_SetText(right.classDrop, LootClassName())
        UIDropDownMenu_SetText(right.slotDrop, state.slot and SlotName(state.slot) or T("All slots"))
        if state.boss then
            AG:RenderRight()
        else
            right.scroll:Hide(); right.classDrop:Hide(); right.slotDrop:Hide()
            right.lootFilter:Hide()
            right.btnExpand:Hide(); right.btnCollapse:Hide()
            right.diffDrop:Show()
            AG:RenderOverview()
        end
    end
end

------------------------------------------------------------------------
-- Frame construction
------------------------------------------------------------------------
local function FitLine(label, value, width, size, minSize, display)
    value = value:gsub("%s+", " ")
    label:SetWidth(0)
    label:SetText(value)
    for px = size, minSize, -1 do
        JournalFont(label, px, display, display)
        if label:GetStringWidth() <= width then return math.ceil(label:GetStringWidth()) end
    end
    local prefix = ""
    for letter in value:gmatch("[%z\1-\127\194-\244][\128-\191]*") do
        label:SetText(prefix .. letter .. "…")
        if label:GetStringWidth() > width then break end
        prefix = prefix .. letter
    end
    label:SetText(prefix .. "…")
    return math.min(width, math.ceil(label:GetStringWidth()))
end

local function MakeCrumb(parent, home, arrow)
    local b = CreateFrame("Button", nil, parent)
    b:SetHeight(28)
    b.isHome, b.hasArrow = home, arrow
    b.art = b:CreateTexture(nil, "BACKGROUND")
    b.art:SetAllPoints(b)
    b.tip = b:CreateTexture(nil, "BACKGROUND")
    b.tip:SetTexture(UI .. "navbar-tab-tip"); b.tip:SetTexCoord(0, 0.72, 0, 1)
    b.tip:SetWidth(17); b.tip:SetHeight(28); b.tip:SetPoint("LEFT", b, "RIGHT", -2, 0)
    b.text = b:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    JournalFont(b.text, 12, true, true)
    b.text:SetTextColor(unpack(GOLD))
    b.text:SetJustifyH("LEFT")
    if arrow then
        local a = CreateFrame("Button", nil, b)
        a:SetWidth(16); a:SetHeight(16); a:SetPoint("RIGHT", b, "RIGHT", -12, 0)
        a:SetNormalTexture(UI .. "ui-arrow-down"); a:SetPushedTexture(UI .. "ui-arrow-down-pushed")
        a:SetHighlightTexture(UI .. "ui-arrow-down-highlight", "ADD")
        b.arrow = a
    end
    function b:SetText(t)
        local width = FitLine(self.text, t, self.hasArrow and 218 or 105, 13, 9, true)
        self:SetWidth(width + (self.hasArrow and 40 or 43))
    end
    function b:ApplyArt()
        self:SetHeight(28)
        if self.isHome then
            self.art:SetTexture(UI .. "navbar-home"); self.art:SetTexCoord(0, 0.664, 0, 1); self.tip:Hide()
        else
            self.art:SetTexture(UI .. "navbar-tab"); self.art:SetTexCoord(0, 1, 0, 1); self.tip:Show()
        end
        self.text:ClearAllPoints(); self.text:SetPoint("LEFT", self, "LEFT", 16, 0)
        self:SetHighlightTexture(UI .. "navbar-tab-highlight", "ADD")
    end
    b:ApplyArt()
    return b
end

-- Drop-down list used by the navigation bar (raid list, boss list)
local navMenu
local function OpenNavMenu(anchor, items, current, onPick)
    if not navMenu then navMenu = CreateFrame("Frame", "AdventureGuideNavMenu", f, "UIDropDownMenuTemplate") end
    UIDropDownMenu_Initialize(navMenu, function()
        for _, it in ipairs(items) do
            local info = {}
            info.text = it.text; info.arg1 = it.value; info.checked = (it.value == current)
            info.func = function(_, v) CloseDropDownMenus(); onPick(v) end
            UIDropDownMenu_AddButton(info)
        end
    end, "MENU")
    ToggleDropDownMenu(1, nil, navMenu, anchor, 0, 0)
end

local function StyleScrollBar(name)
    local bar = _G[name .. "ScrollBar"]
    local up, dn = _G[name .. "ScrollBarScrollUpButton"], _G[name .. "ScrollBarScrollDownButton"]
    if not bar or not up or not dn then return end
    local function Btn(b, kind)
        b:SetWidth(16); b:SetHeight(16)
        local base = UI .. "minimalist-scrollbar-scroll" .. kind .. "button-"
        b:SetNormalTexture(base .. "up"); b:SetPushedTexture(base .. "down")
        b:SetDisabledTexture(base .. "up"); b:SetHighlightTexture(base .. "highlight", "ADD")
        for _, t in ipairs({ b:GetNormalTexture(), b:GetPushedTexture(), b:GetDisabledTexture(), b:GetHighlightTexture() }) do
            t:SetTexCoord(0.25, 0.75, 0.25, 0.75)
        end
        b:GetDisabledTexture():SetVertexColor(0.5, 0.5, 0.5)
    end
    Btn(up, "up"); Btn(dn, "down")
    bar:SetWidth(16)
    bar:SetThumbTexture(UI .. "minimalist-scrollbar-knob-up")
    local th = bar:GetThumbTexture()
    th:SetTexCoord(0.34375, 0.65625, 0.0625, 0.9375); th:SetWidth(16); th:SetHeight(32)
    local tf = CreateFrame("Frame", nil, bar)
    tf:SetWidth(10)
    tf:SetPoint("TOP", bar, "TOP", 0, 0); tf:SetPoint("BOTTOM", bar, "BOTTOM", 0, 0)
    tf:SetFrameLevel(math.max(0, bar:GetFrameLevel() - 1))
    local tt = tf:CreateTexture(nil, "BACKGROUND")
    tt:SetTexture(UI .. "minimalist-scrollbar-track-up"); tt:SetWidth(10); tt:SetHeight(10)
    tt:SetPoint("TOP", tf, "TOP", 0, 0); tt:SetTexCoord(0.34375, 0.65625, 0.34375, 0.64)
    local tb = tf:CreateTexture(nil, "BACKGROUND")
    tb:SetTexture(UI .. "minimalist-scrollbar-track-down"); tb:SetWidth(10); tb:SetHeight(10)
    tb:SetPoint("BOTTOM", tf, "BOTTOM", 0, 0); tb:SetTexCoord(0.34375, 0.65625, 0.35, 0.65625)
    local tm = tf:CreateTexture(nil, "BACKGROUND")
    tm:SetTexture(UI .. "minimalist-scrollbar-track-middle"); tm:SetWidth(10)
    tm:SetPoint("TOP", tt, "BOTTOM", 0, 0); tm:SetPoint("BOTTOM", tb, "TOP", 0, 0); tm:SetTexCoord(0.34375, 0.65625, 0, 1)
end

local function MakeScroll(name, parent, w)
    local sf = CreateFrame("ScrollFrame", name, parent, "UIPanelScrollFrameTemplate")
    local child = CreateFrame("Frame", nil, sf)
    child:SetWidth(w); child:SetHeight(1)
    sf:SetScrollChild(child)
    StyleScrollBar(name)
    return sf, child
end

local function MakeSideTab(key, icon, tip)
    local b = CreateFrame("CheckButton", nil, f)
    b.key = key
    b:SetWidth(40); b:SetHeight(40)
    b.ico = b:CreateTexture(nil, "ARTWORK")                -- the picture already contains the tab frame
    b.ico:SetTexture(icon)
    b.ico:SetAllPoints(b)
    b.ico:SetTexCoord(0, 55 / 64, 0, 55 / 64)
    b:SetHighlightTexture(UI .. "sideway-tab-highlight", "ADD")
    b:SetScript("OnClick", function(self)
        right.wishItem = nil
        state.panel = self.key
        right.scroll:SetVerticalScroll(0)
        AG:RenderRight()
    end)
    b:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:SetText(tip); GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    sideTabs[#sideTabs + 1] = b
    return b
end

local function MakeJournalButton(parent, text, width, height, fontSize, display)
    local button = CreateFrame("Button", nil, parent)
    button:SetWidth(width); button:SetHeight(height)
    button.edge = button:CreateTexture(nil, "BACKGROUND")
    button.edge:SetAllPoints(button); button.edge:SetTexture(FLAT)
    button.fill = button:CreateTexture(nil, "BORDER")
    button.fill:SetTexture(FLAT)
    button.fill:SetPoint("TOPLEFT", button, "TOPLEFT", 1, -1)
    button.fill:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", -1, 1)
    button.label = button:CreateFontString(nil, "OVERLAY")
    JournalFont(button.label, fontSize, true, display)
    button.label:SetPoint("LEFT", button, "LEFT", 5, 0)
    button.label:SetPoint("RIGHT", button, "RIGHT", -5, 0)
    button.label:SetJustifyH("CENTER")
    button.label:SetText(text)
    local textWidth = button.label:GetStringWidth()
    if textWidth > width - 10 then
        JournalFont(button.label, math.floor(fontSize * (width - 10) / textWidth), true, display)
    end
    button:SetHighlightTexture(FLAT, "ADD")
    button:GetHighlightTexture():SetVertexColor(0.15, 0.11, 0.04, 0.26)
    SetButtonArt(button, false)
    return button
end

local function SmallButton(parent, text, width)
    return MakeJournalButton(parent, text, width, 22, 11)
end

local function SavePosition()
    local point, _, relPoint, x, y = f:GetPoint()
    if point then DB().pos = { point, relPoint, x, y } end
end

function AG.PopulateAbout(about)
    local version = about:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    version:SetPoint("TOP", about, "TOP", 0, -96)
    JournalFont(version, 18, true, true)
    version:SetText(T("Version %s"):format(GetAddOnMetadata("AdventureGuide", "Version") or ""))
    local author = about:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    author:SetPoint("TOP", version, "BOTTOM", 0, -12)
    JournalFont(author, 15, true)
    author:SetText("Ksardo - Tarren Mill")
    local repository = CreateFrame("EditBox", nil, about, "InputBoxTemplate")
    repository:SetWidth(325); repository:SetHeight(25)
    repository:SetPoint("TOP", author, "BOTTOM", 0, -22)
    repository:SetAutoFocus(false)
    local url = "https://github.com/KsardoUA/AdventureGuide"
    repository:SetText(url)
    repository:SetScript("OnMouseUp", function(self)
        self:SetFocus()
        self:HighlightText()
    end)
    repository:SetScript("OnTextChanged", function(self)
        if self:GetText() ~= url then self:SetText(url); self:HighlightText() end
    end)
    repository:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    repository:SetScript("OnHide", function(self) self:ClearFocus() end)
end

local function CreateMain()
    local db = DB()
    f = CreateFrame("Frame", "AdventureGuideFrame", UIParent)
    f:SetWidth(db.width); f:SetHeight(db.height)
    f:SetPoint("CENTER")
    f:SetFrameStrata("HIGH")
    f:SetMovable(true); f:EnableMouse(true); f:SetClampedToScreen(true)
    f:SetResizable(true); f:SetMinResize(740, 480); f:SetMaxResize(1500, 1000)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", function(self) if not DB().locked then self:StartMoving() end end)
    f:SetScript("OnDragStop", function(self) self:StopMovingOrSizing(); SavePosition() end)
    tinsert(UISpecialFrames, "AdventureGuideFrame")
    f:Hide()

    -- journal frame art: six tiles with their center sections extended horizontally (hidden for the other styles)
    f.tiles = {}
    local function Tile(name, point)
        local t = f:CreateTexture(nil, "BORDER")
        t:SetTexture(UI .. name); t:SetVertexColor(0.89, 0.87, 0.84); t:SetWidth((point == "TOP" or point == "BOTTOM") and WINDOW_W - 512 or 256); t:SetHeight(256); t:SetPoint(point, f, point, 0, 0); t:Hide()
        f.tiles[#f.tiles + 1] = t
    end
    Tile("bg-tl", "TOPLEFT"); Tile("bg-tm", "TOP"); Tile("bg-tr-clean", "TOPRIGHT")
    Tile("bg-bl", "BOTTOMLEFT"); Tile("bg-bm", "BOTTOM"); Tile("bg-br-clean", "BOTTOMRIGHT")

    local metal = f:CreateTexture(nil, "ARTWORK", nil, -2)
    metal:SetTexture(FLAT)
    metal:SetPoint("TOPLEFT", f, "TOPLEFT", 67, -13)
    metal:SetPoint("TOPRIGHT", f, "TOPRIGHT", -55, -13)
    metal:SetHeight(20)
    metal:SetGradientAlpha("VERTICAL", 0.08, 0.11, 0.15, 0.95, 0.26, 0.30, 0.35, 0.85)

    local rail = f:CreateTexture(nil, "BORDER", nil, 2)
    rail:SetTexture(FLAT)
    rail:SetPoint("TOPLEFT", f, "TOPLEFT", 73, -39)
    rail:SetPoint("TOPRIGHT", f, "TOPRIGHT", -45, -39)
    rail:SetHeight(29)
    rail:SetGradientAlpha("VERTICAL", 0.024, 0.036, 0.055, 0.85, 0.065, 0.085, 0.11, 0.90)

    local inset = f:CreateTexture(nil, "ARTWORK")
    inset:SetTexture(FLAT)
    inset:SetVertexColor(0.36, 0.34, 0.31, 0.55)
    inset:SetPoint("TOPLEFT", f, "TOPLEFT", 74, -70)
    inset:SetPoint("TOPRIGHT", f, "TOPRIGHT", -45, -70); inset:SetHeight(1)

    local badge = f:CreateTexture(nil, "OVERLAY")
    badge:SetTexture(UI .. "skull-reference.tga")
    badge:SetWidth(65); badge:SetHeight(65)
    badge:SetPoint("TOPLEFT", f, "TOPLEFT", 5, -3)

    local title = f:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    f.title = title
    title:SetPoint("TOP", f, "TOP", 0, -14)
    JournalFont(title, 13, true, true)
    title:SetTextColor(unpack(GOLD))
    title:SetText(T("Adventure Guide"))

    local close = CreateFrame("Button", nil, f)
    close:SetNormalTexture(UI .. "window-close.tga")
    close:SetPushedTexture(UI .. "window-close.tga")
    close:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    close:SetScript("OnClick", function() f:Hide() end)
    close:SetPoint("TOPRIGHT", f, "TOPRIGHT", -4, -4)
    f.close = close

    local gear = CreateFrame("Button", nil, f)
    f.gear = gear
    gear:SetWidth(20); gear:SetHeight(20)
    gear:SetPoint("RIGHT", close, "LEFT", -2, 0)
    gear:SetNormalTexture(UI .. "window-settings.tga")
    gear:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square")
    gear:SetScript("OnClick", function() AG:ToggleOptions() end)
    gear:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOM"); GameTooltip:SetText(T("Window options")); GameTooltip:Show()
    end)
    gear:SetScript("OnLeave", function() GameTooltip:Hide() end)

    -- resize grip
    local grip = CreateFrame("Button", nil, f)
    grip:SetWidth(18); grip:SetHeight(18)
    grip:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -6, 6)
    grip:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
    grip:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
    grip:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
    f.grip = grip
    grip:SetScript("OnMouseDown", function() if not DB().locked then f:StartSizing("BOTTOMRIGHT") end end)
    grip:SetScript("OnMouseUp", function()
        f:StopMovingOrSizing()
        local d = DB(); d.width = math.floor(f:GetWidth()); d.height = math.floor(f:GetHeight())
        SavePosition()
        AG:SyncOptions()
    end)

    -- breadcrumbs: Home > Raid (drop-down) > Boss (drop-down)
    f.crumbHome = MakeCrumb(f, true); f.crumbHome:SetPoint("TOPLEFT", f, "TOPLEFT", 18, -36)
    f.crumbRaid = MakeCrumb(f, false, true); f.crumbRaid:SetPoint("LEFT", f.crumbHome, "RIGHT", -14, 0)
    f.crumbBoss = MakeCrumb(f, false, true); f.crumbBoss:SetPoint("LEFT", f.crumbRaid, "RIGHT", -2, 0)
    f.crumbHome:SetScript("OnClick", function()
        if state.tab == "WISHLIST" or state.tab == "ABOUT" or state.tab == "SETS" or state.tab == "SUGGESTED" then
            state.tab = "RAIDS"
            home.scroll:SetVerticalScroll(0)
        end
        state.raid, state.boss = nil, nil
        AG:Update()
    end)
    f.crumbRaid:SetScript("OnClick", function() if state.raid then AG:SelectRaid(state.raid) end end)
    f.crumbRaid.arrow:SetScript("OnClick", function(self)
        local items = {}
        for _, raid in ipairs(InstanceList()) do
            if raid.expansion == state.expansion then items[#items + 1] = { text = Name(raid), value = raid } end
        end
        OpenNavMenu(self, items, state.raid, function(raid) AG:SelectRaid(raid) end)
    end)
    f.crumbBoss.arrow:SetScript("OnClick", function(self)
        local items = {}
        for _, boss in ipairs(state.raid and state.raid.bosses or {}) do if BossVisible(boss) then items[#items + 1] = { text = Name(boss), value = boss } end end
        OpenNavMenu(self, items, state.boss, function(boss) SelectBoss(boss) end)
    end)


    AG.Search.Create(f, function(query)
        return AG.Search.Find(query, UnitFactionGroup("player"), EnemyFaction(), state.diff)
    end, OpenSearchResult)

    -- Both tab states start on the same edge of the journal frame.
    f.bottomTabs = {}
    local function MakeBottomTab(key, text, width)
        local b = MakeJournalButton(f, text, width or 98, 25, 11, true)
        b.key = key
        b.bevel = b:CreateTexture(nil, "ARTWORK")
        b.bevel:SetTexture(FLAT)
        b.bevel:SetPoint("BOTTOMLEFT", b, "BOTTOMLEFT", 2, 1)
        b.bevel:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", -2, 1)
        b.bevel:SetHeight(6)
        b:SetScript("OnClick", function(self)
            if state.tab ~= self.key then
                state.tab, state.raid, state.boss = self.key, nil, nil
                home.scroll:SetVerticalScroll(0)
                AG:Update()
            end
        end)
        f.bottomTabs[#f.bottomTabs + 1] = b
    end
    MakeBottomTab("SUGGESTED", T("Suggested Content"), 172)
    MakeBottomTab("DUNGEONS", T("Dungeons"))
    MakeBottomTab("RAIDS", T("Raids"))
    MakeBottomTab("SETS", T("Equipment sets"))
    MakeBottomTab("WISHLIST", T("Wishlist"))
    MakeBottomTab("ABOUT", T("About the addon"))

    -- HOME view
    home.root = CreateFrame("Frame", nil, f)
    home.root:SetPoint("TOPLEFT", f, "TOPLEFT", 20, -70)
    home.root:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -20, 28)
    home.bg = home.root:CreateTexture(nil, "BACKGROUND")
    home.bg:SetAllPoints(home.root)
    home.bg:SetTexture(UI .. "bg-raids-ice")
    home.bg:SetVertexColor(0.81, 0.89, 1)
    local frost = home.root:CreateTexture(nil, "BORDER")
    frost:SetTexture(FLAT)
    frost:SetPoint("TOPLEFT", home.root, "TOPLEFT", 3, -35)
    frost:SetPoint("TOPRIGHT", home.root, "TOPRIGHT", -3, -35)
    frost:SetHeight(11)
    home.frost = frost
    local hTitle = home.root:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    hTitle:SetPoint("TOPLEFT", home.root, "TOPLEFT", 10, -7)
    JournalFont(hTitle, 17, true, true); hTitle:SetTextColor(unpack(GOLD))
    home.title = hTitle
    local divider = home.root:CreateTexture(nil, "BORDER")
    divider:SetTexture(FLAT)
    divider:SetPoint("TOPLEFT", home.root, "TOPLEFT", 3, -37)
    divider:SetPoint("TOPRIGHT", home.root, "TOPRIGHT", -3, -37)
    divider:SetHeight(5)
    home.divider = divider

    local about = CreateFrame("Frame", nil, home.root)
    home.about = about
    about:SetAllPoints(home.root)
    about:Hide()
    AG.PopulateAbout(about)

    home.expDrop = MakeDrop("AdventureGuideExpDrop", home.root, 200)
    home.expDrop:SetPoint("TOPRIGHT", home.root, "TOPRIGHT", 10, 6)
    UIDropDownMenu_Initialize(home.expDrop, InitExpDrop)
    home.scroll, home.frame = MakeScroll("AdventureGuideHomeScroll", home.root, CARD_COLUMNS * CARD_W + (CARD_COLUMNS - 1) * CARD_GAP)
    home.scroll:SetPoint("TOPLEFT", home.root, "TOPLEFT", 12, -48)
    home.scroll:SetPoint("BOTTOMRIGHT", home.root, "BOTTOMRIGHT", -18, 8)
    home.scroll:EnableMouseWheel(true)
    home.scroll:SetScript("OnMouseWheel", function(self, delta)
        self:SetVerticalScroll(math.max(0, math.min(self:GetVerticalScrollRange(), self:GetVerticalScroll() - delta * 48)))
    end)

    AG.Sets.CreateControls(home.root, home.expDrop, MakeDrop, function()
        home.scroll:SetVerticalScroll(0)
        BuildHome()
    end, JournalFont)

    -- Suggested-content navigation is deliberately separate from the existing
    -- filters and panels. It reuses the same search/wiki destinations.
    AG.Suggested.CreateUI(home.root, {
        openInstance = function(instance, mode, boss, panel, item, showMap)
            if not f:IsShown() then f:Show() end
            mode = AG.Suggested.InstanceMode(instance, mode)
            if boss and not showMap then
                OpenSearchResult({ raid = instance, boss = boss, mode = mode, panel = panel or "OVERVIEW", id = item }, item ~= nil)
            else
                AG:SelectRaid(instance)
                if mode and state.diff ~= mode then
                    state.diff = mode
                    BuildBossList()
                    AG:Update()
                end
                if showMap and AG.maps[instance.key] then OpenMap() end
            end
        end,
        openTab = function(tab, expansion, class, spec, tier)
            state.tab, state.raid, state.boss = tab, nil, nil
            if expansion then state.expansion = expansion end
            if tab == "SETS" and class then AG.Sets.SelectForRecommendation(class, spec, tier) end
            home.scroll:SetVerticalScroll(0)
            AG:Update()
        end,
        requestItem = RequestItem,
        hideGuide = function() f:Hide() end,
    }, JournalFont, MakeJournalButton)

    -- RAID view: left
    left.frame = CreateFrame("Frame", nil, f)
    left.frame:SetPoint("TOPLEFT", f, "TOPLEFT", LEFT_X, -66)
    left.frame:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", LEFT_X, 28)
    left.frame:SetWidth(LEFT_W)
    left.page = left.frame:CreateTexture(nil, "BACKGROUND")          -- parchment page (journal layout)
    left.page:SetAllPoints(left.frame); left.page:SetTexture(UI .. "bg-book-left")
    left.page:SetTexCoord(0, 395 / 512, 0, 426 / 512)
    left.page:SetVertexColor(1, 0.94, 0.86); left.page:Hide()
    left.head = CreateFrame("Button", nil, left.frame)
    left.head:SetWidth(270); left.head:SetHeight(49)
    left.head:SetPoint("TOPLEFT", left.frame, "TOPLEFT", 6, -4)
    left.head.img = left.head:CreateTexture(nil, "ARTWORK")
    local portraitHeight = 44
    local portraitWidth = portraitHeight * 256 / 208
    left.head.img:SetWidth(portraitWidth); left.head.img:SetHeight(portraitHeight)
    left.head.img:SetPoint("LEFT", left.head, "LEFT", 0, 0)
    left.head.img:SetTexCoord(0, 1, 0, 208 / 256)
    left.head.ring = MakePortraitFrame(left.head, "OVERLAY", portraitWidth, portraitHeight)
    left.head.ring:SetPoint("LEFT", left.head, "LEFT", 0, 0)
    left.head:SetScript("OnClick", function() if state.raid then AG:SelectRaid(state.raid) end end)
    left.title = left.frame:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    JournalFont(left.title, 16, true)
    left.title:SetPoint("TOPLEFT", left.frame, "TOPLEFT", 4, 0)
    left.scroll, left.child = MakeScroll("AdventureGuideLeftScroll", left.frame, LEFT_W - 26)
    left.scroll:SetPoint("TOPLEFT", left.frame, "TOPLEFT", 0, -28)
    left.scroll:SetPoint("BOTTOMRIGHT", left.frame, "BOTTOMRIGHT", -24, 0)

    -- RAID view: right
    right.frame = CreateFrame("Frame", nil, f)
    right.frame:SetPoint("TOPLEFT", f, "TOPLEFT", RIGHT_X, -62)
    right.frame:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -MARGIN, 28)
    right.page = right.frame:CreateTexture(nil, "BACKGROUND")
    right.page:SetAllPoints(right.frame); right.page:SetTexture(UI .. "bg-book-right")
    right.page:SetTexCoord(0, 391 / 512, 0, 426 / 512)
    right.page:SetVertexColor(1, 0.96, 0.9); right.page:Hide()
    right.diffDrop = MakeDrop("AdventureGuideDiffDrop", right.frame, 68)
    right.diffDrop:SetPoint("TOPRIGHT", right.frame, "TOPRIGHT", 14, 0)
    UIDropDownMenu_Initialize(right.diffDrop, InitDiffDrop)
    right.slotDrop = MakeDrop("AdventureGuideSlotDrop", right.frame, 68)
    right.slotDrop:SetPoint("RIGHT", right.diffDrop, "LEFT", 14, 0)
    UIDropDownMenu_Initialize(right.slotDrop, InitSlotDrop)
    right.classDrop = MakeDrop("AdventureGuideClassDrop", right.frame, 68)
    right.classDrop:SetPoint("RIGHT", right.slotDrop, "LEFT", 14, 0)
    UIDropDownMenu_Initialize(right.classDrop, InitClassDrop)

    right.btnCollapse = SmallButton(right.frame, T("Collapse all"), 101)
    right.btnCollapse:SetPoint("TOPLEFT", right.frame, "TOPLEFT", 119, -8)
    right.btnCollapse:SetScript("OnClick", function() SetAllAbilities(false) end)
    right.btnExpand = SmallButton(right.frame, T("Expand all"), 101)
    right.btnExpand:SetPoint("TOPLEFT", right.frame, "TOPLEFT", 12, -8)
    right.btnExpand:SetScript("OnClick", function() SetAllAbilities(true) end)

    right.scroll, right.child = MakeScroll("AdventureGuideRightScroll", right.frame, 500)
    right.scroll:SetPoint("TOPLEFT", right.frame, "TOPLEFT", 0, -34)
    right.scroll:SetPoint("BOTTOMRIGHT", right.frame, "BOTTOMRIGHT", -SCROLLBAR + 2, 0)

    local strip = CreateFrame("Frame", nil, right.frame)
    right.lootFilter = strip
    strip:SetPoint("TOPLEFT", right.frame, "TOPLEFT", 8, -39)
    strip:SetPoint("TOPRIGHT", right.frame, "TOPRIGHT", -27, -39)
    local stripBG = strip:CreateTexture(nil, "BACKGROUND")
    stripBG:SetAllPoints(strip)
    stripBG:SetTexture(0.23, 0.12, 0.04, 0.78)
    strip.label = strip:CreateFontString(nil, "ARTWORK")
    strip.label:SetPoint("TOPLEFT", strip, "TOPLEFT", 7, -3)
    strip.label:SetJustifyH("LEFT"); strip.label:SetJustifyV("TOP")
    strip.label:SetTextColor(unpack(CREAM))
    JournalFont(strip.label, 10, true)
    local clear = CreateFrame("Button", nil, strip)
    clear:SetPoint("TOPRIGHT", strip, "TOPRIGHT", -3, 0)
    clear:SetWidth(19); clear:SetHeight(19)
    local clearLabel = clear:CreateFontString(nil, "ARTWORK")
    clearLabel:SetPoint("CENTER", clear, "CENTER", 0, 1)
    clearLabel:SetTextColor(unpack(CREAM))
    JournalFont(clearLabel, 14, true)
    clearLabel:SetText("×")
    clear:SetHighlightTexture("Interface\\Buttons\\UI-Common-MouseHilight", "ADD")
    clear:SetScript("OnClick", function()
        right.wishItem = nil
        state.class, state.spec, state.slot = nil, nil, nil
        UIDropDownMenu_SetText(right.classDrop, LootClassName())
        UIDropDownMenu_SetText(right.slotDrop, T("All slots"))
        right.scroll:SetVerticalScroll(0)
        AG:RenderRight()
    end)
    strip:Hide()

    -- model panel
    right.modelHolder = CreateFrame("Frame", nil, right.frame)
    right.modelHolder:SetPoint("TOPLEFT", right.frame, "TOPLEFT", 0, -36)
    right.modelHolder:SetPoint("BOTTOMRIGHT", right.frame, "BOTTOMRIGHT", 0, 0)
    local holder = right.modelHolder
    holder.scene = holder:CreateTexture(nil, "BACKGROUND")
    holder.scene:SetAllPoints(holder)
    holder.scene:SetVertexColor(0.76, 0.76, 0.76)
    holder.image = holder:CreateTexture(nil, "ARTWORK")
    holder.image:Hide()
    local caption = right.modelHolder:CreateTexture(nil, "BORDER")
    caption:SetTexture(FLAT)
    caption:SetPoint("BOTTOMLEFT", right.modelHolder, "BOTTOMLEFT", 3, 4)
    caption:SetPoint("BOTTOMRIGHT", right.modelHolder, "BOTTOMRIGHT", -3, 4)
    caption:SetHeight(32)
    caption:SetGradientAlpha("VERTICAL", 0.08, 0.04, 0.02, 0.96, 0.08, 0.04, 0.02, 0)
    right.modelHolder.caption = caption
    right.modelHolder.name = right.modelHolder:CreateFontString(nil, "OVERLAY")
    JournalFont(right.modelHolder.name, 17, true)
    right.modelHolder.name:SetPoint("BOTTOM", right.modelHolder, "BOTTOM", 0, 9)
    right.modelHolder.name:SetWidth(JR.rightW - 20)
    right.modelHolder.name:SetJustifyH("CENTER")
    right.modelHolder.name:SetTextColor(unpack(GOLD))
    right.modelButtons = {}

    right.bossTitle = right.frame:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")    -- boss name on the Overview tab
    right.bossTitle:SetPoint("TOPLEFT", right.frame, "TOPLEFT", 16, -14)
    right.bossTitle:SetWidth(JR.rightW - 155); right.bossTitle:SetJustifyH("LEFT")
    JournalFont(right.bossTitle, 15, true)
    right.bossTitle:SetTextColor(unpack(CREAM)); right.bossTitle:Hide()

    -- raid overview (shown when a raid is open and no boss is selected)
    local ov = CreateFrame("Frame", nil, right.frame)
    right.overview = ov
    ov:SetPoint("TOPLEFT", right.frame, "TOPLEFT", 0, -40)
    ov:SetPoint("BOTTOMRIGHT", right.frame, "BOTTOMRIGHT", 0, 0)
    ov.pic = CreateFrame("Frame", nil, ov)
    ov.pic:SetPoint("TOPLEFT", ov, "TOPLEFT", 14, -6); ov.pic:SetWidth(JR.rightW - 28); ov.pic:SetHeight(JR.rightW * 0.5 - 14)
    ov.pic:SetBackdrop({ edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 14,
        insets = { left = 3, right = 3, top = 3, bottom = 3 } })
    ov.pic:SetBackdropBorderColor(0.85, 0.68, 0.25, 1)
    ov.img = ov:CreateTexture(nil, "BACKGROUND")
    ov.img:SetPoint("TOPLEFT", ov.pic, "TOPLEFT", 4, -4); ov.img:SetPoint("BOTTOMRIGHT", ov.pic, "BOTTOMRIGHT", -4, 4)
    ov.shade = ov:CreateTexture(nil, "BORDER")
    ov.shade:SetPoint("TOPLEFT", ov.pic, "TOPLEFT", 4, -4); ov.shade:SetPoint("TOPRIGHT", ov.pic, "TOPRIGHT", -4, -4)
    ov.shade:SetHeight(46); ov.shade:SetTexture(0, 0, 0, 0.4)
    ov.title = ov:CreateFontString(nil, "OVERLAY", "GameFontNormalHuge")
    JournalFont(ov.title, 19, true, true); ov.title:SetTextColor(unpack(GOLD))
    ov.title:SetWidth(JR.rightW - 44)
    ov.title:SetPoint("TOP", ov.pic, "TOP", 0, -14)
    local mapButton = CreateFrame("Button", nil, ov.pic)
    ov.mapButton = mapButton
    mapButton:SetWidth(114); mapButton:SetHeight(30)
    mapButton:SetPoint("BOTTOMLEFT", ov.pic, "BOTTOMLEFT", 9, 8)
    local mapIcon = mapButton:CreateTexture(nil, "ARTWORK")
    mapIcon:SetWidth(38); mapIcon:SetHeight(26)
    mapIcon:SetPoint("LEFT", mapButton, "LEFT", 0, 0)
    mapIcon:SetTexture(UI .. "map-reference.tga")
    local mapLabel = mapButton:CreateFontString(nil, "ARTWORK")
    JournalFont(mapLabel, 11, true, true)
    mapLabel:SetJustifyH("LEFT")
    mapLabel:SetTextColor(unpack(GOLD))
    mapLabel:SetPoint("LEFT", mapIcon, "RIGHT", 7, 0)
    SetWrappedTitle(mapLabel, T("Show map"), 66)
    mapButton.label = mapLabel
    mapButton:SetScript("OnEnter", function() mapIcon:SetVertexColor(1, 0.92, 0.65) end)
    mapButton:SetScript("OnLeave", function() mapIcon:SetVertexColor(1, 1, 1) end)
    mapButton:SetScript("OnClick", OpenMap)
    ov.hint = ov:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    ov.hint:SetPoint("TOPLEFT", ov.pic, "BOTTOMLEFT", 4, -12); ov.hint:SetWidth(JR.rightW - 36)
    JournalFont(ov.hint, 12, false)
    ov.hint:SetJustifyH("LEFT"); ov.hint:SetTextColor(0.17, 0.09, 0.03)
    ov:Hide()

    -- side tabs (outside the window, right edge)
    MakeSideTab("OVERVIEW", UI .. "tab-overview", T("Overview"))
    MakeSideTab("LOOT", UI .. "tab-loot", T("Loot"))
    MakeSideTab("ABILITIES", UI .. "tab-abilities", T("Abilities"))
    MakeSideTab("MODEL", UI .. "tab-model", T("Model"))

    -- re-layout on resize (throttled) + item cache poller
    f:SetScript("OnSizeChanged", function() needRender = true end)
    local acc = 0
    f:SetScript("OnUpdate", function(self, elapsed)
        if needRender then
            lastRender = lastRender + elapsed
            if lastRender > 0.08 then
                needRender = false; lastRender = 0
                if state.raid then AG:RenderRight() else BuildHome() end
            end
        end
        if not next(pendingItems) then return end
        acc = acc + elapsed
        if acc < 0.4 then return end
        acc = 0
        retryTicks = retryTicks + 1
        local changed = false
        for id in pairs(pendingItems) do
            if GetItemInfo(id) then pendingItems[id] = nil; changed = true end
        end
        if retryTicks > 25 then wipe(pendingItems) end
        if changed then
            if state.tab == "WISHLIST" then BuildHome()
            elseif state.tab == "SETS" then AG.Sets.RefreshIcons()
            elseif state.tab == "SUGGESTED" then AG.Suggested.MarkDirty()
            else AG:RenderRight() end
        end
    end)

    AG:ApplyStyle()
    local pos = DB().pos
    if pos and pos[1] then   -- restore the saved position (after the scale is applied)
        f:ClearAllPoints()
        f:SetPoint(pos[1], UIParent, pos[2] or pos[1], pos[3] or 0, pos[4] or 0)
    end
end

------------------------------------------------------------------------
-- Options window (style, scale, opacity, size)
------------------------------------------------------------------------
local opt
function AG.GetWindowScale()
    return DB().scale
end

function AG.SetWindowScale(value, preview)
    local scale = math.max(0.6, math.min(1.5, math.floor(value * 100 + 0.5) / 100))
    if not preview then DB().scale = scale end
    if f then f:SetScale(scale) end
end

local function MakeSlider(name, y, min, max, step, label, fmt, setv)
    local sl = CreateFrame("Slider", name, opt, "OptionsSliderTemplate")
    sl:SetPoint("TOPLEFT", opt, "TOPLEFT", 22, y)
    sl:SetWidth(236)
    sl:SetMinMaxValues(min, max)
    sl:SetValueStep(step)
    _G[name .. "Low"]:SetText(fmt(min)); _G[name .. "High"]:SetText(fmt(max))
    sl:SetScript("OnValueChanged", function(self, v)
        _G[name .. "Text"]:SetText(label .. ": " .. fmt(v))
        if not opt.syncing then setv(v) end
    end)
    return sl
end

function AG:SyncOptions()
    if not opt then return end
    local d = DB()
    opt.syncing = true
    opt.sScale:SetValue(d.scale); opt.sAlpha:SetValue(d.alpha)
    opt.syncing = false
    opt.lock:SetChecked(d.locked)
    if AG.Suggested.IsOpen() then
        opt:SetHeight(259);opt.suggestionSettings:Show();opt.suggestionRefresh:Show()
    else
        opt:SetHeight(238);opt.suggestionSettings:Hide();opt.suggestionRefresh:Hide()
    end
end

local function CreateOptions()
    opt = CreateFrame("Frame", "AdventureGuideOptions", UIParent)
    opt:SetWidth(284); opt:SetHeight(238)
    opt:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
    opt:SetFrameStrata("DIALOG")
    opt:SetMovable(true); opt:EnableMouse(true); opt:SetClampedToScreen(true)
    opt:RegisterForDrag("LeftButton")
    opt:SetScript("OnDragStart", opt.StartMoving)
    opt:SetScript("OnDragStop", opt.StopMovingOrSizing)
    opt:SetBackdrop({
        bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background", edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
        tile = true, tileSize = 32, edgeSize = 32, insets = { left = 11, right = 11, top = 11, bottom = 11 },
    })
    tinsert(UISpecialFrames, "AdventureGuideOptions")
    opt:Hide()

    local t = opt:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    t:SetPoint("TOP", opt, "TOP", 0, -16)
    t:SetText(T("Window options"))
    local close = CreateFrame("Button", nil, opt, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", opt, "TOPRIGHT", -4, -4)

    local pct = function(v) return math.floor(v * 100 + 0.5) .. "%" end
    opt.sScale = MakeSlider("AdventureGuideScaleSlider", -62, 0.6, 1.5, 0.05, T("Scale"), pct,
        function(v) AG.SetWindowScale(v) end)
    opt.sAlpha = MakeSlider("AdventureGuideAlphaSlider", -102, 0.4, 1, 0.05, T("Opacity"), pct,
        function(v) DB().alpha = math.floor(v * 100 + 0.5) / 100; if f then f:SetAlpha(DB().alpha) end end)

    local lock = CreateFrame("CheckButton", "AdventureGuideLockCheck", opt, "UICheckButtonTemplate")
    lock:SetPoint("TOPLEFT", opt, "TOPLEFT", 18, -128)
    _G["AdventureGuideLockCheckText"]:SetText(T("Lock window"))
    lock:SetScript("OnClick", function(self)
        DB().locked = self:GetChecked() and true or false
        AG:ApplyLock()
    end)
    opt.lock = lock

    opt.suggestionSettings=SmallButton(opt,AG.Suggested.L("Recommendations","Рекомендации"),144)
    opt.suggestionSettings:SetPoint("TOPLEFT",opt,"TOPLEFT",18,-169)
    opt.suggestionSettings:SetScript("OnClick",function()opt:Hide();AG.Suggested.ToggleSettings()end)
    opt.suggestionRefresh=SmallButton(opt,AG.Suggested.L("Refresh","Обновить"),98)
    opt.suggestionRefresh:SetPoint("LEFT",opt.suggestionSettings,"RIGHT",6,0)
    opt.suggestionRefresh:SetScript("OnClick",function()opt:Hide();AG.Suggested.ManualRefresh()end)
    local reset = SmallButton(opt, T("Reset"), 100)
    reset:SetPoint("BOTTOM", opt, "BOTTOM", 0, 22)
    reset:SetScript("OnClick", function()
        local d = DB()
        d.scale, d.alpha, d.locked, d.pos = 1, 1, false, nil
        if f then f:ClearAllPoints(); f:SetPoint("CENTER"); AG:ApplyStyle() end
        AG:SyncOptions()
    end)
    AG:SyncOptions()
end

function AG:ToggleOptions()
    if not opt then CreateOptions() end
    if opt:IsShown() then opt:Hide() else AG:SyncOptions(); opt:Show() end
end

------------------------------------------------------------------------
-- Slash command / init
------------------------------------------------------------------------
local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_LOGIN")
ev:SetScript("OnEvent", function()
    state.diff = DB().diff or state.diff
    local _, class = UnitClass("player")
    state.class, state.spec = AG.LootFilter.classes[class] and class, nil
    AG:CreateMinimapButton()
    AG.ChatLinks.Install(function(entry)
        if AG.InstanceMap:IsOpen() then AG.InstanceMap:Close() end
        if not f then CreateMain() end
        f:Show()
        OpenSearchResult(entry)
    end, EnemyFaction)
end)

function AG:Toggle()
    if AG.InstanceMap:IsOpen() then AG.InstanceMap:Close(); return end
    if not f then CreateMain() end
    if f:IsShown() then
        f:Hide()
    else
        state.tab, state.raid, state.boss = "SUGGESTED", nil, nil
        f:Show()
        AG:Update()
    end
end

SLASH_ADVENTUREGUIDE1 = "/ag"
SLASH_ADVENTUREGUIDE2 = "/advguide"
SlashCmdList["ADVENTUREGUIDE"] = function(msg)
    if msg and string.lower(msg) == "options" then
        if not f then CreateMain() end
        AG:ToggleOptions()
    else
        AG:Toggle()
    end
end

------------------------------------------------------------------------
-- Minimap button (drag around the minimap, left click toggles the guide)
------------------------------------------------------------------------
function AG:CreateMinimapButton()
    if AG.minimapButton then return end
    local b = CreateFrame("Button", "AdventureGuideMinimapButton", Minimap)
    AG.minimapButton = b
    b:SetWidth(31); b:SetHeight(31)
    b:SetFrameStrata("MEDIUM")
    b:SetFrameLevel(8)
    b:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
    b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    b:RegisterForDrag("LeftButton")

    local icon = b:CreateTexture(nil, "ARTWORK")
    icon:SetAllPoints(b)
    icon:SetTexture(UI .. "skull-reference.tga")

    local function Place()
        local angle = math.rad(DB().minimapAngle or 200)
        b:ClearAllPoints()
        b:SetPoint("TOPLEFT", Minimap, "TOPLEFT",
            52 - (80 * math.cos(angle)), (80 * math.sin(angle)) - 52)
    end

    b:SetScript("OnDragStart", function(self)
        self:SetScript("OnUpdate", function()
            local mx, my = Minimap:GetCenter()
            local px, py = GetCursorPosition()
            local scale = Minimap:GetEffectiveScale()
            px, py = px / scale, py / scale
            DB().minimapAngle = math.deg(math.atan2(py - my, mx - px)) % 360
            Place()
        end)
        GameTooltip:Hide()
    end)
    b:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
    b:SetScript("OnClick", function() AG:Toggle() end)
    b:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:SetText(T("Adventure Guide"))
        GameTooltip:AddLine(T("Click: open / close"), 1, 1, 1)
        GameTooltip:AddLine(T("Drag: move the button"), 0.7, 0.7, 0.7)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    Place()
end

local AG = AdventureGuide
local L = AG.Locale
local T, Name = L.Text, L.Name
local Map = { areas = {} }
AG.InstanceMap = Map

local MEDIA = "Interface\\AddOns\\AdventureGuide\\Media\\"
local PIN_RING = MEDIA .. "ui\\border-portrait"
local FLAT = "Interface\\Buttons\\WHITE8X8"
local BORDER = "Interface\\Tooltips\\UI-Tooltip-Border"
local FONT = MEDIA .. "Fonts\\AdventureRound-Medium.ttf"
local GOLD = { 1, 0.83, 0.18 }

local function BossForPin(instance, key)
    -- Group encounters without a single NPC use the journal's encounter index.
    if key < 100 then return instance.bosses[key] end
    for _, boss in ipairs(instance.bosses) do
        if boss.npc == key then return boss end
    end
end

local function PortraitForBoss(boss, enemyFaction)
    if boss.mapPortrait then return boss.mapPortrait end
    for _, member in ipairs(boss.modelPortraits or {}) do
        if not member.faction or member.faction == enemyFaction then
            local art = AG.ModelArt.Get(member)
            if art then return art.portrait end
        end
    end
    local art = AG.ModelArt.Get(boss)
    return art and art.portrait
end

local function MakePin(frame)
    local pin = CreateFrame("Button", nil, frame.canvas)
    pin.image = pin:CreateTexture(nil, "ARTWORK")
    pin.image:SetPoint("CENTER", pin, "CENTER")
    local ring = pin:CreateTexture(nil, "OVERLAY")
    ring:SetAllPoints(pin)
    ring:SetTexture(PIN_RING)
    pin:SetHighlightTexture(PIN_RING, "ADD")
    pin:GetHighlightTexture():SetVertexColor(1, 0.84, 0.60, 0.33)
    pin:SetScript("OnEnter", function(self)
        self:SetAlpha(1)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(Name(self.boss))
        GameTooltip:Show()
    end)
    pin:SetScript("OnLeave", function(self)
        self:SetAlpha(0.9)
        GameTooltip:Hide()
    end)
    pin:SetScript("OnClick", function(self) Map:Close(self.boss) end)
    return pin
end

local function RenderMapTexture(frame, area, file, width, height)
    local worldMap = area.worldMap
    if not worldMap then
        for _, tile in ipairs(frame.worldTiles) do tile:Hide() end
        frame.texture:SetTexture(MEDIA .. "maps\\" .. file)
        frame.texture:Show()
        return
    end
    frame.texture:Hide()
    -- The 3.3.5 world map uses twelve 256 px textures on a 1002 × 668 canvas.
    for index = 1, 12 do
        local column, row = (index - 1) % 4, math.floor((index - 1) / 4)
        local x, y = column * 256, row * 256
        local w, h = math.min(256, 1002 - x), math.min(256, 668 - y)
        local tile = frame.worldTiles[index]
        if not tile then
            tile = frame.canvas:CreateTexture(nil, "ARTWORK")
            frame.worldTiles[index] = tile
        end
        tile:ClearAllPoints()
        tile:SetPoint("TOPLEFT", frame.canvas, "TOPLEFT", x * width / 1002, -y * height / 668)
        tile:SetWidth(w * width / 1002)
        tile:SetHeight(h * height / 668)
        tile:SetTexCoord(0, w / 256, 0, h / 256)
        tile:SetTexture("Interface\\WorldMap\\" .. worldMap .. "\\" .. worldMap .. index)
        tile:Show()
    end
end

function Map:Render()
    local frame, instance = self.frame, self.instance
    local area = AG.maps[instance.key][self.areas[instance.key]]
    local areaName = (L.code == "ruRU" and area.nameRU) or area.name or Name(instance)
    frame.floorName:SetText(areaName)
    local expansionName = T("Wrath of the Lich King")
    for _, expansion in ipairs(AG.expansions) do
        if expansion.key == instance.expansion then expansionName = Name(expansion); break end
    end
    frame.trail:SetText(expansionName .. "   /   " .. Name(instance))
    local file = (L.code == "ruRU" and area.fileRU) or area.file
    local width = math.min(frame:GetWidth() - 18, (frame:GetHeight() - 78) * area.ratio)
    local height = width / area.ratio
    frame.canvas:SetWidth(width)
    frame.canvas:SetHeight(height)
    RenderMapTexture(frame, area, file, width, height)
    local pinSize = math.max(18, math.min(35, width * 0.064, height * 0.064))

    for _, pin in ipairs(frame.pins) do pin:Hide() end
    local visible = 0
    for _, point in ipairs(area.pins) do
        local boss = BossForPin(instance, point[1])
        if boss and self.bossVisible(boss) then
            local art = PortraitForBoss(boss, self.enemyFaction)
            if not art and (instance.expansion == "TBC" or instance.expansion == "CLASSIC") then art = MEDIA .. "ui\\map-boss-pin.tga" end
            if art then
                visible = visible + 1
                local pin = frame.pins[visible]
                if not pin then
                    pin = MakePin(frame)
                    frame.pins[visible] = pin
                end
                pin.boss = boss
                pin:SetWidth(pinSize)
                pin:SetHeight(pinSize)
                pin.image:SetWidth(pinSize * 0.84)
                pin.image:SetHeight(pinSize * 0.84)
                pin:ClearAllPoints()
                pin:SetPoint("CENTER", frame.canvas, "TOPLEFT", point[2] * width, -point[3] * height)
                pin.image:SetTexture(art)
                pin:SetAlpha(0.9)
                pin:Show()
            end
        end
    end
end

local function SelectArea(_, index)
    CloseDropDownMenus()
    Map.areas[Map.instance.key] = index
    Map:Render()
end

local function InitAreaMenu()
    local instance = Map.instance
    if not instance then return end
    for index, area in ipairs(AG.maps[instance.key]) do
        UIDropDownMenu_AddButton({
            text = (L.code == "ruRU" and area.nameRU) or area.name or Name(instance),
            checked = Map.areas[instance.key] == index,
            arg1 = index,
            func = SelectArea,
        })
    end
end

local function MakeFrame()
    local frame = CreateFrame("Frame", "AdventureGuideMapFrame", UIParent)
    frame:SetPoint("CENTER")
    frame:SetFrameStrata("DIALOG")
    frame:EnableMouse(true)
    frame:SetClampedToScreen(true)
    frame:SetBackdrop({
        bgFile = FLAT, edgeFile = BORDER, edgeSize = 15,
        insets = { left = 4, right = 4, top = 4, bottom = 4 },
    })
    frame:SetBackdropColor(0.055, 0.049, 0.042, 1)
    frame:SetBackdropBorderColor(0.60, 0.53, 0.44, 1)

    local title = frame:CreateFontString(nil, "OVERLAY")
    title:SetFont(FONT, 15, "")
    title:SetPoint("TOP", frame, "TOP", 0, -9)
    title:SetTextColor(unpack(GOLD))
    title:SetText(T("Map"))
    frame.trail = frame:CreateFontString(nil, "OVERLAY")
    frame.trail:SetFont(FONT, 13, "")
    frame.trail:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -34)
    frame.trail:SetPoint("RIGHT", frame, "RIGHT", -14, 0)
    frame.trail:SetJustifyH("LEFT")
    frame.trail:SetTextColor(unpack(GOLD))

    local close = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, 0)
    close:SetScript("OnClick", function() Map:Close() end)

    local content = CreateFrame("Frame", nil, frame)
    content:SetPoint("TOPLEFT", frame, "TOPLEFT", 9, -69)
    content:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -9, 9)
    local backdrop = content:CreateTexture(nil, "BACKGROUND")
    backdrop:SetAllPoints(content)
    backdrop:SetTexture(0.02, 0.024, 0.025, 1)

    frame.canvas = CreateFrame("Frame", nil, content)
    frame.canvas:SetPoint("CENTER", content, "CENTER")
    frame.texture = frame.canvas:CreateTexture(nil, "ARTWORK")
    frame.texture:SetAllPoints(frame.canvas)
    frame.worldTiles = {}
    frame.pins = {}

    local areaButton = CreateFrame("Button", nil, frame)
    areaButton:SetFrameLevel(content:GetFrameLevel() + 5)
    areaButton:SetPoint("TOPLEFT", frame, "TOPLEFT", 12, -49)
    areaButton:SetWidth(230)
    areaButton:SetHeight(24)
    areaButton:SetBackdrop({
        bgFile = FLAT, edgeFile = BORDER, edgeSize = 10,
        insets = { left = 2, right = 2, top = 2, bottom = 2 },
    })
    areaButton:SetBackdropColor(0.075, 0.065, 0.052, 0.98)
    areaButton:SetBackdropBorderColor(0.64, 0.54, 0.36, 1)
    frame.floorName = areaButton:CreateFontString(nil, "OVERLAY")
    frame.floorName:SetFont(FONT, 12, "")
    frame.floorName:SetPoint("LEFT", areaButton, "LEFT", 8, 0)
    frame.floorName:SetPoint("RIGHT", areaButton, "RIGHT", -23, 0)
    frame.floorName:SetJustifyH("LEFT")
    local arrow = areaButton:CreateTexture(nil, "ARTWORK")
    arrow:SetPoint("RIGHT", areaButton, "RIGHT", -5, 0)
    arrow:SetWidth(15); arrow:SetHeight(15)
    arrow:SetTexture(MEDIA .. "ui\\ui-arrow-down")
    local menu = CreateFrame("Frame", "AdventureGuideMapAreaMenu", frame, "UIDropDownMenuTemplate")
    UIDropDownMenu_Initialize(menu, InitAreaMenu, "MENU")
    areaButton:SetScript("OnClick", function(self)
        ToggleDropDownMenu(1, nil, menu, self, 0, 0)
    end)

    frame:Hide()
    frame:SetScript("OnHide", function()
        CloseDropDownMenus()
        GameTooltip:Hide()
        local callback, boss = Map.onClose, Map.destination
        Map.onClose, Map.destination = nil, nil
        if callback then callback(boss) end
    end)
    table.insert(UISpecialFrames, frame:GetName())
    return frame
end

function Map:IsOpen()
    return self.frame and self.frame:IsShown()
end

function Map:Open(instance, bossVisible, enemyFaction, onClose)
    if not AG.maps[instance.key] then return false end
    if not self.frame then self.frame = MakeFrame() end
    self.instance, self.bossVisible, self.enemyFaction = instance, bossVisible, enemyFaction
    self.onClose = onClose
    self.areas[instance.key] = self.areas[instance.key] or 1
    local frame = self.frame
    local width = math.min(1120, UIParent:GetWidth() - 36)
    local height = math.min(width * 0.69 + 78, UIParent:GetHeight() - 36)
    frame:SetWidth(width)
    frame:SetHeight(height)
    frame:Show()
    self:Render()
    return true
end

function Map:Close(boss)
    if not self:IsOpen() then return end
    self.destination = boss
    self.frame:Hide()
end

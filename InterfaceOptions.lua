-- Blizzard's Interface > AddOns panels for the original 3.3.5a client.
local AG = AdventureGuide
local S = AG.Suggested
local L = S.L
if type(InterfaceOptions_AddCategory) ~= "function" then return end

local function panel(key, name, parentName)
    local f = CreateFrame("Frame", "AdventureGuideInterface"..key, InterfaceOptionsFramePanelContainer)
    f.name, f.parent = name, parentName
    f:Hide()
    return f
end

local function heading(parent, title, hint)
    local name = parent:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    name:SetPoint("TOPLEFT", parent, "TOPLEFT", 16, -16)
    name:SetText(title)
    if hint then
        local help = parent:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
        help:SetPoint("TOPLEFT", parent, "TOPLEFT", 16, -46)
        help:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -16, -46)
        help:SetJustifyH("LEFT")
        help:SetText(hint)
    end
end

local root = panel("Root", "AdventureGuide")
local general = panel("General", L("General", "Общие"), root.name)
local recommendations = panel("Categories", L("Recommendations", "Рекомендации"), root.name)
local about = panel("About", AG.Locale.Text("About the addon"), root.name)
local generalBody = CreateFrame("Frame", nil, general)
heading(generalBody, general.name)
local scale = CreateFrame("Slider", "AdventureGuideInterfaceScale", generalBody, "OptionsSliderTemplate")
scale:SetPoint("TOPLEFT", generalBody, "TOPLEFT", 24, -85)
scale:SetWidth(245)
scale:SetMinMaxValues(60, 150)
scale:SetValueStep(5)
AdventureGuideInterfaceScaleLow:SetText("60%")
AdventureGuideInterfaceScaleHigh:SetText("150%")

local pendingScale, syncing
local function displayScale(value)
    AdventureGuideInterfaceScaleText:SetText(L("Window size", "Размер окна").."  "..value.."%")
end
local function refreshScale()
    local value = pendingScale or math.floor(AG.GetWindowScale()*100 + 0.5)
    syncing = true
    scale:SetValue(value)
    displayScale(value)
    syncing = false
end
scale:SetScript("OnValueChanged", function(_, value)
    if syncing then return end
    pendingScale = math.floor(value + 0.5)
    displayScale(pendingScale)
    AG.SetWindowScale(pendingScale/100, true)
end)
general.refresh = refreshScale
general.okay = function()
    if pendingScale then AG.SetWindowScale(pendingScale/100); pendingScale = nil; AG:SyncOptions() end
end
general.cancel = function()
    if pendingScale then
        pendingScale = nil
        AG.SetWindowScale(AG.GetWindowScale(), true)
        refreshScale()
    end
end
general.default = function()
    pendingScale = 100
    AG.SetWindowScale(1, true)
    refreshScale()
end
root.default = general.default
local function showGeneral(self)
    generalBody:SetParent(self)
    generalBody:ClearAllPoints()
    generalBody:SetAllPoints(self)
    refreshScale()
end
root:SetScript("OnShow", showGeneral)
general:SetScript("OnShow", showGeneral)

heading(recommendations, recommendations.name, L(
    "Choose which activities appear in Suggested Content for this character.",
    "Выбери, какие занятия будут появляться на вкладке «Рекомендуемый контент» у этого персонажа."))
local boxes, edits = {}, {}
for i, category in ipairs(AG.SuggestedData.categories) do
    local key = category[1]
    local box = CreateFrame("CheckButton", nil, recommendations, "UICheckButtonTemplate")
    local row = math.floor((i-1)/2)
    local anchor = i%2 == 1 and "TOPLEFT" or "TOP"
    box:SetPoint("TOPLEFT", recommendations, anchor, 16, -89-row*31)
    box:SetWidth(24); box:SetHeight(24)
    box:SetHitRectInsets(0, -170, 0, 0)
    local label = box:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    label:SetPoint("LEFT", box, "RIGHT", 2, 0)
    label:SetText(L(category[2], category[3]))
    box:SetScript("OnClick", function(self) edits[key] = S.Yes(self:GetChecked()) end)
    boxes[key] = box
end
recommendations.refresh = function()
    local saved = S.DB().categories
    for key, box in pairs(boxes) do
        local enabled = edits[key]
        if enabled == nil then enabled = saved[key] end
        box:SetChecked(enabled)
    end
end
recommendations.okay = function()
    if next(edits) then S.ApplyCategories(edits); wipe(edits) end
end
recommendations.cancel = function()
    wipe(edits); recommendations.refresh()
end
recommendations.default = function()
    for key in pairs(boxes) do edits[key] = true end
    recommendations.refresh()
end
recommendations:SetScript("OnShow", recommendations.refresh)

about:SetScript("OnShow", function(self)
    heading(self, self.name)
    AG.PopulateAbout(self)
    self:SetScript("OnShow", nil)
end)
for _, category in ipairs({root, general, recommendations, about}) do
    InterfaceOptions_AddCategory(category)
end

-- Quest-giver pins on the 3.3.5 world map. Coordinates in the quest data are percentages.
local AG = AdventureGuide
local S, D = AG.Suggested, AG.SuggestedData
local A, L, N = S.Call, S.L, S.Normalize
local marker, mapFrame, pins, tom, uid
local zones = {}

function S.ZoneIndices(zone)
    local names = D.zones[zone]
    if not names then return end
    if zones[zone] then return unpack(zones[zone]) end
    local continents = {A(GetMapContinents)}
    for c = 1, #continents do
        local list = {A(GetMapZones, c)}
        for z, name in ipairs(list) do
            if N(name) == N(names[1]) or N(name) == N(names[2]) then
                zones[zone] = {c,z}
                return c,z
            end
        end
    end
end

function S.ValidPoint(x, y)
    return type(x)=="number" and type(y)=="number" and x>0 and y>0 and x<=100 and y<=100
end

-- A private realm may move a quest giver. Record the spot where the character
-- actually spoke to them, in the correct zone and floor, and restore the old map.
function S.ReadNPCPosition(zone)
    local names = D.zones[zone]
    if not names or S.Yes(A(IsInInstance)) or (WorldMapFrame and WorldMapFrame:IsShown()) then return end
    local location = N(A(GetRealZoneText))
    if location~=N(names[1]) and location~=N(names[2]) then return end
    local c,z = S.ZoneIndices(zone)
    local oldC,oldZ = A(GetCurrentMapContinent),A(GetCurrentMapZone)
    if not c or type(oldC)~="number" or oldC<0 or type(oldZ)~="number" then return end
    if not SetMapToCurrentZone or not SetMapZoom then return end
    local oldFloor = A(GetCurrentMapDungeonLevel) or 0
    A(SetMapToCurrentZone)
    local currentC,currentZ = A(GetCurrentMapContinent),A(GetCurrentMapZone)
    local floor = A(GetCurrentMapDungeonLevel) or 0
    local x,y
    if currentC==c and currentZ==z then x,y=A(GetPlayerMapPosition,"player") end
    if currentC~=oldC or currentZ~=oldZ then
        if oldZ>0 then A(SetMapZoom,oldC,oldZ) else A(SetMapZoom,oldC) end
    end
    if oldFloor>0 and oldFloor~=A(GetCurrentMapDungeonLevel) then A(SetDungeonMapLevel,oldFloor) end
    if type(x)=="number" and type(y)=="number" and S.ValidPoint(x*100,y*100) then
        return {zone=zone,x=x*100,y=y*100,floor=floor}
    end
end

local function forgetTomTom()
    if uid and tom then A(tom.RemoveWaypoint,tom,uid) end
    tom,uid=nil,nil
end

local function aim(point)
    local t = TomTom
    if not t then return end
    local title = "AdventureGuide: "..marker.name
    local nextUID
    if type(t.AddZWaypoint)=="function" then
        -- Wrath TomTom takes continent/zone and percentages, unlike the map/floor API.
        nextUID=A(t.AddZWaypoint,t,marker.c,marker.z,point.x,point.y,title,false,nil,false,nil,true,not t.SetCrazyArrow)
    elseif type(t.AddMFWaypoint)=="function" and marker.mapID and marker.mapID>0 then
        nextUID=A(t.AddMFWaypoint,t,marker.mapID,point.floor or 0,point.x/100,point.y/100,
            {title=title,persistent=false,world=false,silent=true,crazy=not t.SetCrazyArrow})
    end
    if nextUID then
        if tom~=t or uid~=nextUID then forgetTomTom() end
        tom,uid=t,nextUID
        local options=t.profile or (t.db and t.db.profile)
        local arrival=options and options.arrow and options.arrow.arrival or 15
        A(t.SetCrazyArrow,t,uid,arrival,marker.name)
    else
        forgetTomTom()
    end
end

local function updatePins()
    if not pins then return end
    local correct=marker and WorldMapFrame:IsShown() and
        A(GetCurrentMapContinent)==marker.c and A(GetCurrentMapZone)==marker.z
    local floor=A(GetCurrentMapDungeonLevel) or 0
    for i,button in ipairs(pins) do
        local point=correct and (i==1 and marker or marker.camp)
        if point and ((point.floor or 0)==floor or (point.floor==1 and floor==0)) then
            button.point=point
            button:ClearAllPoints()
            button:SetPoint("CENTER",mapFrame,"TOPLEFT",mapFrame:GetWidth()*point.x/100,-mapFrame:GetHeight()*point.y/100)
            button:Show()
        else
            button.point=nil
            button:Hide()
        end
    end
end

function S.ClearNPCWaypoint()
    marker=nil
    forgetTomTom()
    updatePins()
end

local function makePin(parent)
    local b=CreateFrame("Button",nil,parent)
    b:SetWidth(26);b:SetHeight(26)
    b:SetFrameLevel(math.max(parent:GetFrameLevel()+5,(WORLDMAP_POI_FRAMELEVEL or 0)+2))
    b:RegisterForClicks("LeftButtonUp","RightButtonUp")
    local shadow=b:CreateTexture(nil,"BORDER")
    shadow:SetPoint("TOPLEFT",b,"TOPLEFT",1,-2);shadow:SetWidth(26);shadow:SetHeight(26)
    shadow:SetTexture("Interface\\GossipFrame\\AvailableQuestIcon");shadow:SetVertexColor(.12,.07,.02,.95)
    local icon=b:CreateTexture(nil,"ARTWORK")
    icon:SetAllPoints(b);icon:SetTexture("Interface\\GossipFrame\\AvailableQuestIcon")
    b:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square","ADD")
    local tip=WorldMapTooltip or GameTooltip
    b:SetScript("OnEnter",function(self)
        local p=self.point
        if not marker or not p then return end
        tip:SetOwner(self,"ANCHOR_RIGHT");tip:SetText(marker.name,1,.82,0)
        tip:AddLine(S.P(D.zones[marker.zone])..("  %.1f, %.1f"):format(p.x,p.y),1,1,1)
        if marker.camp then
            tip:AddLine(p==marker.camp and L("Faction camp","Лагерь фракции") or L("Wintergrasp Fortress","Крепость Ледяных Оков"),1,.85,.5)
            if TomTom then tip:AddLine(L("Click to point the arrow here.","Щелчок направит стрелку сюда."),1,1,1) end
        end
        tip:AddLine(L("Right-click to remove the marker.","ПКМ снимает метку."),.8,.8,.8)
        tip:Show()
    end)
    local function hideTip(self) if tip:IsOwned(self) then tip:Hide() end end
    b:SetScript("OnLeave",hideTip);b:SetScript("OnHide",hideTip)
    b:SetScript("OnClick",function(self,mouse)
        if mouse=="RightButton" then S.ClearNPCWaypoint() elseif self.point then aim(self.point) end
    end)
    b:Hide()
    return b
end

function S.PlaceNPCWaypoint(c,z,zone,point)
    if not point or not S.ValidPoint(point.x,point.y) then return end
    local floor=point.floor or 0
    if zone=="DAL" and floor==0 then floor=1 end
    if floor>0 and floor~=A(GetCurrentMapDungeonLevel) then A(SetDungeonMapLevel,floor) end
    -- Use the map's exact drawing region at every size and when the quest pane is open.
    if not pins and WorldMapButton then
        mapFrame=WorldMapButton
        pins={makePin(mapFrame),makePin(mapFrame)}
        local listener=CreateFrame("Frame",nil,mapFrame)
        listener:RegisterEvent("WORLD_MAP_UPDATE")
        listener:SetScript("OnEvent",updatePins)
        mapFrame:HookScript("OnSizeChanged",updatePins)
        WorldMapFrame:HookScript("OnShow",updatePins)
    end
    marker={c=c,z=z,zone=zone,mapID=A(GetCurrentMapAreaID),x=point.x,y=point.y,floor=floor,
        name=point.name,camp=point.camp}
    updatePins()
    aim(marker)
end

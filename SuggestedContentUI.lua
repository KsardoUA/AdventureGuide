-- Suggested Content uses the source screenshot coordinate system.
local AG=AdventureGuide
local S,D=AG.Suggested,AG.SuggestedData
local L,P,A=S.L,S.P,S.Call
local UI="Interface\\AddOns\\AdventureGuide\\Media\\ui\\"
local ICON="Interface\\Icons\\"
local FLAT="Interface\\Buttons\\WHITE8X8"
local INK={.035,.018,.003}
local BODY={.22,.060,.015}
local GOLD={1,0.83,0.30}
local CREAM={0.91,0.84,0.70}
local root,cards,views,index,selectedKey,settings,measure,rewardTip
local Font,Button,uiParent
local function text(frame,point,x,y,width,fontSize,center,color,display)
    local t=frame:CreateFontString(nil,"OVERLAY","GameFontNormal")
    t:SetPoint(point,frame,point,x,y);t:SetWidth(width);t:SetJustifyH(center and "CENTER" or "LEFT")
    t:SetJustifyV("TOP")
    Font(t,fontSize,false,display)
    t:SetTextColor(unpack(color or INK))
    return t
end
-- FontString:GetStringHeight behaved differently in older builds when wrapping.
-- Measure individual lines without a width limit, explicitly wrap UTF-8 words,
-- and bound each label to its own vertical region. Full text remains on hover.
local function fit(t,value,w,h,large,small,display)
    value=tostring(value or "")
    local function layout(size)
        measure:SetWidth(0);measure:SetHeight(0)
        Font(measure,size,false,display)
        measure:SetText("AgЙ")
        local lineHeight=math.max(size+2,math.ceil(measure:GetStringHeight() or size))
        local maxLines=math.max(1,math.floor(h/lineHeight))
        local lines={}
        local function width(str) measure:SetText(str);return measure:GetStringWidth() end
        local function push(str) lines[#lines+1]=str end
        local over=false
        for paragraph in (value.."\n"):gmatch("(.-)\n") do
            local line=""
            for word in paragraph:gmatch("%S+") do
                local joined=line=="" and word or line.." "..word
                if width(joined)<=w-3 then line=joined
                else
                    if line~="" then push(line);line="" end
                    if #lines>=maxLines then over=true;break end
                    if width(word)<=w-3 then line=word
                    else
                        for ch in word:gmatch("[%z\1-\127\194-\244][\128-\191]*") do
                            if line~="" and width(line..ch)>w-3 then
                                push(line);line=""
                                if #lines>=maxLines then over=true;break end
                            end
                            line=line..ch
                        end
                        if over then break end
                    end
                end
            end
            if over then break end
            push(line)
            if #lines>maxLines then over=true;break end
        end
        if over then
            while #lines>maxLines do table.remove(lines) end
            if #lines==0 then lines[1]="" end
            local last=lines[#lines]
            -- Remove whole UTF-8 characters while making room for an ellipsis.
            while #last>0 and width(last.."...")>w-3 do
                local shorter=last:gsub("[%z\1-\127\194-\244][\128-\191]*$","")
                last=shorter==last and last:sub(1,-2) or shorter
            end
            lines[#lines]=last:gsub("%s+$","").."..."
        end
        return table.concat(lines,"\n"),over
    end
    local size=large
    local wrapped,over=layout(size)
    while over and size>small do
        size=size-1;wrapped,over=layout(size)
    end
    t:SetWidth(w);t:SetHeight(h)
    Font(t,size,false,display);t:SetText(wrapped)
    measure:SetText("AgЙ")
    local used=math.min(h,math.max(size+2,math.ceil(measure:GetStringHeight() or size))*(1+select(2,wrapped:gsub("\n",""))))
    t:SetHeight(used)
    return used
end
local function fitButton(b,value,sz)
    value=value or ""
    local size=sz or 11
    local width=b:GetWidth()-10
    measure:SetWidth(0);measure:SetHeight(0)
    repeat
        Font(measure,size,false,true);measure:SetText(value)
        if measure:GetStringWidth()<=width or size<=8 then break end
        size=size-1
    until false
    Font(b.label,size,true,true)
    b.label:SetText(value)
end
local kindLabels={
    guaranteed={"Guaranteed reward","Гарантированная награда"},
    choice={"Choice of reward","Награда на выбор"},
    possible={"Possible loot / reward","Возможная добыча / награда"},
    reference={"Reference reward","Справочная награда"},
    purchase={"Purchase / reputation reward","Покупка / награда за репутацию"},
    source={"Items / source","Предметы / источник"},
    achievement={"Achievement","Достижение"},
    progress={"Progress","Прогресс"},
    info={"Information","Информация"},
}
local kindOrder={"guaranteed","choice","possible","reference","purchase","source","achievement","progress","info"}
local currencyFallback={
    [49426]={"Emblem of Frost","Эмблема льда"},[47241]={"Emblem of Triumph","Эмблема триумфа"},
    [46007]={"Bag of Fishing Treasures","Мешок рыбацких сокровищ"},
    [43016]={"Dalaran Cooking Award","Даларанская кулинарная награда"},
    [44113]={"Small Spice Bag","Маленький мешочек специй"},
    [41596]={"Dalaran Jewelcrafter's Token","Даларанский знак ювелира"},
    [19970]={"Arcanite Fishing Pole","Арканитовая удочка"},
    [19979]={"Hook of the Master Angler","Крючок лучшего рыболова"},
    [50255]={"Dread Pirate Ring","Кольцо жуткого пирата"},[50287]={"Boots of the Bay","Сапоги залива"},
    [49623]={"Shadowmourne","Темная Скорбь"},[50274]={"Shadowfrost Shard","Осколок Льда Тьмы"},
    [46017]={"Val'anyr, Hammer of Ancient Kings","Вал'анир, молот древних королей"},[45038]={"Fragment of Val'anyr","Фрагмент Вал'анира"},
}
local function showReward(owner)
    local c=owner.card and owner.card.data
    if not c or not c.reward or #c.reward==0 then return end
    rewardTip:SetOwner(owner,"ANCHOR_RIGHT")
    -- A single item is shown using the native item tooltip, including stats,
    -- requirements and quality. A multi-reward card shows a grouped list.
    if #c.reward==1 and c.reward[1].item and rewardTip.SetHyperlink then
        local r=c.reward[1]
        local name=A(GetItemInfo,r.item)
        if name then
            local ok=pcall(rewardTip.SetHyperlink,rewardTip,"item:"..r.item)
            if ok then
                rewardTip:AddLine(" ")
                rewardTip:AddLine(P(kindLabels[r.kind] or kindLabels.info),1,.82,.25,true)
                if r.count and r.count>1 then rewardTip:AddLine(L("Quantity: ","Количество: ")..r.count,1,1,1) end
                if r.note then rewardTip:AddLine(r.note,1,.93,.82,true) end
                rewardTip:Show();return
            end
        end
    end
    rewardTip:ClearLines();rewardTip:SetText(L("Reward","Награда"),1,.82,.25)
    rewardTip:AddLine(c.title,1,1,1,true)
    local buckets={}
    for _,r in ipairs(c.reward) do
        local kind=kindLabels[r.kind] and r.kind or "info"
        buckets[kind]=buckets[kind] or {};buckets[kind][#buckets[kind]+1]=r
    end
    local lines=0
    for _,kind in ipairs(kindOrder) do
        if buckets[kind] and lines<20 then
            rewardTip:AddLine(" ");rewardTip:AddLine(P(kindLabels[kind]),1,.82,.38)
            for _,r in ipairs(buckets[kind]) do
                if lines>=20 then break end
                local name=r.text
                local icon=r.icon
                if r.item then
                    name=S.ItemName(r.item,currencyFallback[r.item] or (AG.Locale.code~="ruRU" and r.name or nil))
                    icon=S.IconForItem(r.item)
                    if not A(GetItemInfo,r.item) and S.hooks.requestItem then A(S.hooks.requestItem,r.item) end
                end
                if name then
                    local current=(icon and "|T"..icon..":15:15:0:0|t " or "")..name
                    if r.count and r.count>1 then current=current.." ×"..r.count end
                    if r.note then current=current.." — "..r.note end
                    rewardTip:AddLine(current,1,.96,.88,true);lines=lines+1
                end
            end
        end
    end
    if #c.reward>lines then rewardTip:AddLine(L("And %d more — open the relevant section.","И ещё %d — откройте соответствующий раздел."):format(#c.reward-lines),1,.96,.88,true) end
    rewardTip:Show()
end
local function details(self)
    local d=self.data
    if not d then return end
    GameTooltip:SetOwner(self,"ANCHOR_RIGHT")
    GameTooltip:SetText(d.title,1,.82,.25)
    GameTooltip:AddLine(d.desc,1,.95,.87,true)
    if d.status then GameTooltip:AddLine(d.status,1,.95,.87,true) end
    local timer=S.TimerText(d.timer)
    if timer then GameTooltip:AddLine(timer,1,.95,.87,true) end
    if d.progress and d.progress.total>0 then GameTooltip:AddLine(L("Progress: ","Прогресс: ")..d.progress.value.."/"..d.progress.total,1,.95,.87,true) end
    if d.secondary and d.action then GameTooltip:AddLine(L("Right-click: ","ПКМ: ")..d.secondary.label,.9,.76,.38,true) end
    if d.wishlistAction then GameTooltip:AddLine(L("Shift-right-click: ","Shift + ПКМ: ")..d.wishlistAction.label,.9,.76,.38,true) end
    GameTooltip:Show()
end
-- Source rectangles use the physical pixels of image.png. Power-of-two
-- padding stays outside the visible UVs on the 3.3.5 client.
local function art(parent,file,pw,ph,x,y,w,h,layer)
    local t=parent:CreateTexture(nil,layer or "BACKGROUND")
    t:SetTexture(UI.."suggested-"..file..".tga");t:SetTexCoord(0,w/pw,0,h/ph)
    t:SetPoint("TOPLEFT",parent,"TOPLEFT",x,-y);t:SetWidth(w);t:SetHeight(h)
    return t
end
local function place(object,parent,point,x,y)
    object:ClearAllPoints();object:SetPoint(point,parent,point,x,-y)
end
-- Stretch the parchment between fixed parts of the capture. The medallion,
-- corners and arrow sockets keep the same proportions as their overlays.
local function cardPaper(c,file)
    local height=c:GetHeight()
    local texHeight=c.featured and 512 or 256
    local function strip(x1,x2)
        local t=c:CreateTexture(nil,"BACKGROUND")
        t:SetTexture(UI.."suggested-"..file..".tga")
        t:SetTexCoord(x1/512,x2/512,0,height/texHeight)
        t:SetHeight(height)
        return t
    end
    local function fixed(x1,x2,point)
        local t=strip(x1,x2)
        t:SetPoint(point,c,point,0,0);t:SetWidth(x2-x1)
        return t
    end
    local function between(x1,x2,left,right)
        local t=strip(x1,x2)
        t:SetPoint("LEFT",left,"RIGHT",0,0);t:SetPoint("RIGHT",right,"LEFT",0,0)
    end
    if c.featured then
        local left=fixed(0,73,"LEFT")
        local middle=fixed(155,265,"CENTER")
        local right=fixed(347,420,"RIGHT")
        between(73,155,left,middle);between(265,347,middle,right)
    else
        local left=fixed(0,108,"LEFT")
        local right=fixed(404,454,"RIGHT")
        between(108,404,left,right)
    end
end
local function makeIcon(c,mask)
    local h=CreateFrame("Frame",nil,c)
    h:SetWidth(88);h:SetHeight(89)
    if c.featured then h:SetPoint("TOP",c,"TOP",-1,-8)
    else h:SetPoint("TOPLEFT",c,"TOPLEFT",9,-7) end
    local disk=h:CreateTexture(nil,"ARTWORK");disk:SetPoint("TOPLEFT",h,"TOPLEFT",9,-9);disk:SetWidth(70);disk:SetHeight(70)
    art(h,mask,128,128,0,0,88,89,"OVERLAY")
    return disk
end
local function cardAction(c,small)
    local b=CreateFrame("Button",nil,c)
    local w,h=small and 159 or 181,small and 29 or 38
    local name=small and "action-compact" or "action"
    b:SetHeight(h)
    local parts={}
    for i=1,3 do
        local t=b:CreateTexture(nil,"ARTWORK")
        t:SetHeight(h)
        if i==1 then t:SetPoint("LEFT");t:SetWidth(9)
        elseif i==3 then t:SetPoint("RIGHT");t:SetWidth(9)
        else t:SetPoint("LEFT",b,"LEFT",9,0);t:SetPoint("RIGHT",b,"RIGHT",-9,0) end
        parts[i]=t
    end
    local function face(down)
        for i,t in ipairs(parts) do
            t:SetTexture(UI.."suggested-"..name..(down and "-down.tga" or ".tga"))
            local u0=i==1 and 0 or i==2 and 9 or w-9
            local u1=i==1 and 9 or i==2 and w-9 or w
            t:SetTexCoord(u0/256,u1/256,0,h/(small and 32 or 64))
        end
    end
    face(false)
    b.label=b:CreateFontString(nil,"OVERLAY","GameFontNormal");b.label:SetPoint("CENTER",b,"CENTER",0,1);b.label:SetTextColor(1,.84,0)
    b:SetScript("OnMouseDown",function()face(true);b.label:SetPoint("CENTER",b,"CENTER",1,-1)end)
    b:SetScript("OnMouseUp",function()face(false);b.label:SetPoint("CENTER",b,"CENTER",0,1)end)
    b:SetScript("OnHide",function()face(false);b.label:SetPoint("CENTER",b,"CENTER",0,1)end)
    b:SetScript("OnEnter",function()b.label:SetTextColor(1,.96,.45)end);b:SetScript("OnLeave",function()b.label:SetTextColor(1,.84,0)end)
    b:SetScript("OnClick",function()if c.data then GameTooltip:Hide();S.Perform(c.data.action or c.data.secondary)end end)
    return b
end
local function setupAction(b,label,small)
    local size=small and 16 or 20
    measure:SetWidth(0);measure:SetHeight(0);Font(measure,size,false,true);measure:SetText(label)
    b:SetWidth(math.min(small and 292 or 282,math.ceil(measure:GetStringWidth())+(small and 48 or 66)))
    fitButton(b,label,size)
end
local function arrow(c,dir)
    local b=CreateFrame("Button",nil,c)
    b:SetWidth(35);b:SetHeight(36)
    if dir<0 then b:SetPoint("TOPLEFT",c,"TOPLEFT",26,-371)
    else b:SetPoint("TOPRIGHT",c,"TOPRIGHT",-29,-371) end
    local fname=dir<0 and "prev" or "next"
    for _,state in ipairs({"Normal","Disabled"}) do
        b["Set"..state.."Texture"](b,UI.."suggested-"..fname..(state=="Normal" and ".tga" or "-disabled.tga"))
        b["Get"..state.."Texture"](b):SetTexCoord(0,35/64,0,36/64)
    end
    b:SetHighlightTexture(UI.."suggested-"..fname..".tga","ADD")
    b:GetHighlightTexture():SetTexCoord(0,35/64,0,36/64);b:GetHighlightTexture():SetAlpha(.18)
    b:SetScript("OnClick",function()S.Step(dir)end)
    return b
end
local function CreateCard(parent,kind)
    local c=CreateFrame("Frame",nil,parent);c.featured=kind==1
    c:SetWidth(c.featured and 420 or 454);c:SetHeight(({426,210,212})[kind])
    cardPaper(c,({"feature","compact","compact-bottom"})[kind])
    c:EnableMouse(true);c:SetScript("OnEnter",details);c:SetScript("OnLeave",function()GameTooltip:Hide()end)
    c:SetScript("OnMouseUp",function(self,key)
        local d=self.data
        if key=="RightButton" and d then
            local action=IsShiftKeyDown() and d.wishlistAction or d.secondary
            if action then GameTooltip:Hide();S.Perform(action) end
        end
    end)
    c.icon=makeIcon(c,({"medallion","medallion-side","medallion-bottom"})[kind])
    c.title=text(c,"TOPLEFT",0,0,1,18,c.featured,INK,true)
    c.desc=text(c,"TOPLEFT",0,0,1,16,c.featured,BODY,true)
    c.reward=CreateFrame("Button",nil,c);c.reward:SetHeight(c.featured and 58 or 34)
    local px=c.featured and 60 or 34
    c.rewardIcon=art(c.reward,"reward",64,64,0,0,60,61,"ARTWORK")
    c.rewardIcon:ClearAllPoints();c.rewardIcon:SetPoint("RIGHT",c.reward,"RIGHT",0,0);c.rewardIcon:SetWidth(px);c.rewardIcon:SetHeight(px*61/60)
    c.rewardLabel=c.reward:CreateFontString(nil,"OVERLAY","GameFontNormal");c.rewardLabel:SetPoint("RIGHT",c.rewardIcon,"LEFT",2,0)
    Font(c.rewardLabel,c.featured and 17 or 15,false,true);c.rewardLabel:SetTextColor(.20,.063,0);c.rewardLabel:SetText(L("Reward:","Награда:"))
    c.reward:SetWidth(math.ceil(c.rewardLabel:GetStringWidth())+px-2);c.reward.card=c
    c.reward:SetScript("OnEnter",showReward);c.reward:SetScript("OnLeave",function()rewardTip:Hide()end)
    c.reward:SetScript("OnHide",function(self)if rewardTip:IsOwned(self) then rewardTip:Hide()end end)
    c.reward:SetScript("OnClick",function(self)
        local d=c.data
        if d and d.rewardAction then rewardTip:Hide();S.Perform(d.rewardAction) else showReward(self) end
    end)
    c.button=cardAction(c,not c.featured)
    if c.featured then
        c.prev=arrow(c,-1);c.next=arrow(c,1)
        c:EnableMouseWheel(true);c:SetScript("OnMouseWheel",function(_,delta)S.Step(delta>0 and -1 or 1)end)
    end
    return c
end
local eventArt={["quest:weekly_raid"]=0,lfg=1,["pvp:bg"]=2,["pvp:arena"]=3,["holiday:pilgrim"]=4,["explore:coins"]=5}
local function setCardIcon(disk,d)
    local kind=d and (eventArt[d.id] or eventArt[d.id:match("^([^:]+:[^:]+)")] or eventArt[d.id:match("^([^:]+)")])
    if kind then
        local x,y=(kind%4)*128,math.floor(kind/4)*128
        disk:SetTexture(UI.."suggested-activities.tga");disk:SetTexCoord(x/512,(x+70)/512,y/256,(y+70)/256)
    else
        local path=d and d.icon or ICON.."INV_Misc_Book_09";disk:SetTexture(path)
        if type(path)=="string" and path:lower():match("%-portrait%.tga$") then
            disk:SetTexCoord(58/256,232/256,17/256,191/256)
        else disk:SetTexCoord(.06,.94,.06,.94) end
    end
end
local function renderCard(c,d,placeholder)
    c.data=d;setCardIcon(c.icon,d)
    local heading=d and d.title or placeholder or L("Nothing to recommend","Пока нет рекомендаций")
    local body=d and d.desc or L("Enable more categories or return later.","Включите дополнительные категории или загляните позже.")
    local reward=d and d.reward and #d.reward>0
    local action=d and (d.action or d.secondary)
    if reward then c.reward:Show() else c.reward:Hide() end
    if action then setupAction(c.button,action.label,not c.featured);c.button:Show() else c.button:Hide() end
    if c.featured then
        local th=fit(c.title,heading,c:GetWidth()-65,84,39,24,true)
        local dh=fit(c.desc,body,c:GetWidth()-97,81,18,14,true)
        local y=math.max(99,math.floor(193-(th+13+dh)/2))
        place(c.title,c,"TOP",-1,y);place(c.desc,c,"TOP",-1,y+th+13)
        place(c.reward,c,"TOP",-1,286);place(c.button,c,"TOP",-1,347)
    else
        local width=c:GetWidth()-148
        local th=fit(c.title,heading,width,55,23,16,true)
        local dh=fit(c.desc,body,width,(reward and action) and 60 or 68,16,13,true)
        local both=action and reward
        if both and c.button:GetWidth()+8+c.reward:GetWidth()>width then
            c.button:SetWidth(width-8-c.reward:GetWidth());fitButton(c.button,action.label,16)
        end
        local footer=(action or reward) and (reward and 34 or 29) or 0
        local total=th+3+dh+(footer>0 and 7 or 0)+footer
        local y=math.max(16,math.floor(106-total/2))
        place(c.title,c,"TOPLEFT",112,y);place(c.desc,c,"TOPLEFT",112,y+th+3)
        local rowY=y+th+3+dh+7
        place(c.button,c,"TOPLEFT",112,rowY+(both and 3 or 0))
        place(c.reward,c,"TOPLEFT",112+(both and c.button:GetWidth()+8 or 0),rowY)
    end
end
function S.Draw()
    if not root or not root:IsShown() or settings:IsShown() then return end
    cards=cards or {}
    local main=cards[index or 1]
    selectedKey=main and main.id
    local used={[selectedKey or "none"]=true}
    local function pick(field)
        for _,card in ipairs(cards) do if card[field] and not used[card.id] then used[card.id]=true;return card end end
    end
    local today=pick("today");local personal=pick("adventure") or pick("personal")
    -- When all suggestions are of one kind, show other unique useful entries.
    local function other()
        for _,card in ipairs(cards) do if not used[card.id] then used[card.id]=true;return card end end
    end
    today=today or other();personal=personal or other()
    renderCard(views[1],main)
    renderCard(views[2],today,L("No other activities today","Других активностей пока нет"))
    renderCard(views[3],personal,L("No more personal goals","Других персональных целей пока нет"))
    if rewardTip:IsShown() and rewardTip.IsOwned then
        for _,v in ipairs(views) do
            if v.reward:IsShown() and rewardTip:IsOwned(v.reward) then showReward(v.reward);break end
        end
    end
    if (index or 1)>1 then views[1].prev:Enable() else views[1].prev:Disable() end
    if (index or 1)<#cards then views[1].next:Enable() else views[1].next:Disable() end
end
function S.Step(delta)
    if not cards or #cards<2 then return end
    local nextIndex=math.max(1,math.min(#cards,(index or 1)+delta))
    if nextIndex==index then return end
    index=nextIndex;GameTooltip:Hide();rewardTip:Hide();S.Draw()
end
function S.Refresh(force)
    if not root or not root:IsVisible() or settings:IsShown() then return end
    local new=S.Build();local previous=index or 1
    cards=new;index=math.max(1,math.min(previous,#cards))
    if selectedKey then
        for n,card in ipairs(cards) do if card.id==selectedKey then index=n;break end end
    end
    S.dirty=false
    S.Draw()
end

------------------------------------------------------------------------
-- Per-character settings. Scheduling is deliberately editable because
-- private realms do not all use the original Blizzard schedule.
------------------------------------------------------------------------
local weekdays={
    {"Sunday","Воскресенье"},{"Monday","Понедельник"},{"Tuesday","Вторник"},{"Wednesday","Среда"},
    {"Thursday","Четверг"},{"Friday","Пятница"},{"Saturday","Суббота"}
}
local function edit(parent,x,y,w)
    local b=CreateFrame("EditBox",nil,parent)
    b:SetWidth(w);b:SetHeight(23);b:SetPoint("TOPLEFT",parent,"TOPLEFT",x,y)
    b:SetBackdrop({bgFile=FLAT,edgeFile="Interface\\Tooltips\\UI-Tooltip-Border",edgeSize=8,insets={left=2,right=2,top=2,bottom=2}})
    b:SetBackdropColor(.035,.046,.055,1);b:SetBackdropBorderColor(.47,.38,.23,1)
    b:SetFontObject(GameFontHighlight);b:SetTextInsets(7,4,0,0)
    b:SetAutoFocus(false);b:SetMaxLetters(5);b:SetJustifyH("CENTER")
    b:SetScript("OnEnterPressed",function(self)self:ClearFocus()end)
    b:SetScript("OnEscapePressed",function(self)self:ClearFocus()end)
    b:SetScript("OnHide",function(self)self:ClearFocus()end)
    return b
end
local function scheduleRow(parent,def,y,weekly)
    local row={id=def.id}
    row.label=text(parent,"TOPLEFT",22,y-4,263,12,false,CREAM)
    row.label:SetText(weekly and L("Weekly quest reset*","Сброс еженедельных заданий*") or P(def.title))
    row.weekday=Button(parent,"",126,23,11,true);row.weekday:SetPoint("TOPLEFT",parent,"TOPLEFT",298,y)
    row.weekday:SetScript("OnClick",function()
        row.day=(row.day or 1)%7+1;fitButton(row.weekday,P(weekdays[row.day]),11)
    end)
    row.start=edit(parent,452,y,66)
    if not weekly then
        local dash=text(parent,"TOPLEFT",530,y-4,20,12,true,CREAM);dash:SetText("–")
        row.finish=edit(parent,555,y,66)
    end
    return row
end
local function setScheduleRow(row,value)
    row.day=value.weekday;fitButton(row.weekday,P(weekdays[row.day]),11);row.start:SetText(S.HHMM(value.start))
    if row.finish then row.finish:SetText(S.HHMM(value.finish)) end
end
local function parseTime(s,allow24)
    local hour,minute=tostring(s or ""):match("^(%d%d?):(%d%d)$")
    hour,minute=tonumber(hour),tonumber(minute)
    if not hour or not minute or hour<0 or minute<0 or minute>59 or hour>24 or (hour==24 and (not allow24 or minute~=0)) then return nil end
    return hour*60+minute
end
local function loadSettings()
    local db=S.DB()
    for _,b in ipairs(settings.checks) do b:SetChecked(db.categories[b.key] and true or false) end
    for _,r in ipairs(settings.schedules) do setScheduleRow(r,db.schedule[r.id]) end
    setScheduleRow(settings.weekly,db.weeklyReset)
    settings.message:SetText(L("*Change to your realm's actual reset time.","*Укажите фактическое время сброса на вашем сервере."))
end
function S.ApplyCategories(changes)
    local current=S.DB().categories
    local changed=false
    for _,category in ipairs(D.categories) do
        local key=category[1]
        if changes[key]~=nil and current[key]~=changes[key] then
            current[key]=changes[key]
            changed=true
        end
    end
    if not changed then return end
    if settings and settings:IsShown() then
        for _,box in ipairs(settings.checks) do
            if changes[box.key]~=nil then box:SetChecked(current[box.key]) end
        end
    end
    selectedKey=nil;index=1;S.MarkDirty();S.Refresh(true)
end
local function saveSettings()
    local db=S.DB();local schedules={}
    for _,r in ipairs(settings.schedules) do
        local start,finish=parseTime(r.start:GetText()),parseTime(r.finish:GetText(),true)
        if not start or not finish or finish<=start then
            settings.message:SetText(L("Use HH:MM and an end time after the start.","Формат ЧЧ:ММ; окончание должно быть позже начала."));return
        end
        schedules[r.id]={weekday=r.day,start=start,finish=finish}
    end
    local weekStart=parseTime(settings.weekly.start:GetText())
    if not weekStart then settings.message:SetText(L("Invalid weekly reset time (HH:MM).","Некорректное время сброса недели (ЧЧ:ММ)."));return end
    local weekly={weekday=settings.weekly.day,start=weekStart}
    local categories={}
    for _,b in ipairs(settings.checks) do categories[b.key]=S.Yes(b:GetChecked()) end
    S.ApplyCategories(categories)
    db.schedule=schedules
    if db.weeklyReset.weekday~=weekly.weekday or db.weeklyReset.start~=weekly.start then
        -- Stale observations must not claim completion against a changed reset.
        for _,g in ipairs(D.questGroups) do if g.freq=="weekly" then db.observed[g.id]=nil;db.turnedIn[g.id]=nil end end
    end
    db.weeklyReset=weekly
    settings:Hide()
    for _,v in ipairs(views) do v:Show() end
    S.dirty=true;selectedKey=nil;index=1;S.Refresh(true)
end
local function CreateSettings(parent)
    local panel=CreateFrame("Frame",nil,parent)
    panel:SetAllPoints(parent)
    panel:SetBackdrop({bgFile=FLAT,edgeFile="Interface\\Tooltips\\UI-Tooltip-Border",edgeSize=12,insets={left=3,right=3,top=3,bottom=3}})
    panel:SetBackdropColor(.055,.064,.074,.97);panel:SetBackdropBorderColor(.52,.39,.20,1)
    panel:EnableMouse(true);panel:SetFrameLevel(parent:GetFrameLevel()+5)
    local title=text(panel,"TOPLEFT",18,-12,420,16,false,GOLD,true);title:SetText(L("Recommendation categories","Категории рекомендаций"))
    panel.checks={}
    for i,c in ipairs(D.categories) do
        local check=CreateFrame("CheckButton",nil,panel)
        local col=(i-1)%4;local row=math.floor((i-1)/4)
        check:SetPoint("TOPLEFT",panel,"TOPLEFT",19+col*205,-38-row*24)
        check:SetWidth(20);check:SetHeight(20)
        check:SetNormalTexture("Interface\\Buttons\\UI-CheckBox-Up")
        check:SetPushedTexture("Interface\\Buttons\\UI-CheckBox-Down")
        check:SetCheckedTexture("Interface\\Buttons\\UI-CheckBox-Check")
        check:SetHighlightTexture("Interface\\Buttons\\UI-CheckBox-Highlight","ADD")
        check.key=c[1];panel.checks[#panel.checks+1]=check
        local label=panel:CreateFontString(nil,"OVERLAY","GameFontNormal")
        label:SetPoint("LEFT",check,"RIGHT",4,0);label:SetWidth(181);label:SetJustifyH("LEFT")
        Font(label,11,true);label:SetTextColor(unpack(CREAM));label:SetText(L(c[2],c[3]))
    end
    local line=panel:CreateTexture(nil,"ARTWORK");line:SetPoint("TOPLEFT",panel,"TOPLEFT",18,-137);line:SetPoint("TOPRIGHT",panel,"TOPRIGHT",-18,-137);line:SetHeight(1);line:SetTexture(.53,.39,.20,.8)
    local sub=text(panel,"TOPLEFT",18,-146,267,13,false,GOLD,true);sub:SetText(L("Server-time schedule","Расписание по времени сервера"))
    local weekdayLabel=text(panel,"TOPLEFT",298,-151,126,10,true,CREAM);weekdayLabel:SetText(L("Day","День"))
    local timeLabel=text(panel,"TOPLEFT",452,-151,66,10,true,CREAM);timeLabel:SetText(L("Start","Начало"))
    local endLabel=text(panel,"TOPLEFT",555,-151,66,10,true,CREAM);endLabel:SetText(L("End","Конец"))
    panel.schedules={}
    for i,event in ipairs(D.fishingEvents) do panel.schedules[i]=scheduleRow(panel,event,-170-(i-1)*29,false) end
    panel.weekly=scheduleRow(panel,{id="weeklyReset"},-228,true)
    panel.message=text(panel,"BOTTOMLEFT",18,34,800,10,false,CREAM)
    -- FontString TOP/LEFT justification requires an explicit bottom anchor here.
    panel.message:ClearAllPoints();panel.message:SetPoint("BOTTOMLEFT",panel,"BOTTOMLEFT",18,34);panel.message:SetHeight(16)
    local save=Button(panel,L("Save","Сохранить"),106,25,12,true);save:SetPoint("BOTTOMRIGHT",panel,"BOTTOMRIGHT",-18,7);save:SetScript("OnClick",saveSettings)
    local cancel=Button(panel,L("Cancel","Отмена"),88,25,11,true);cancel:SetPoint("RIGHT",save,"LEFT",-8,0)
    cancel:SetScript("OnClick",function()panel:Hide();for _,v in ipairs(views) do v:Show() end;S.Refresh(true)end)
    local reset=Button(panel,L("Default schedule","Сброс расписания"),150,25,11,true);reset:SetPoint("BOTTOMLEFT",panel,"BOTTOMLEFT",18,7)
    reset:SetScript("OnClick",function()
        for i,r in ipairs(panel.schedules) do setScheduleRow(r,D.fishingEvents[i]) end
        setScheduleRow(panel.weekly,{weekday=4,start=540})
        panel.message:SetText(L("Default times restored; save to apply.","Время по умолчанию восстановлено; нажмите «Сохранить»."))
    end)
    panel:Hide()
    return panel
end
function S.ToggleSettings()
    if settings:IsShown() then
        settings:Hide();for _,v in ipairs(views) do v:Show() end;S.Refresh(true)
    else
        GameTooltip:Hide();rewardTip:Hide();for _,v in ipairs(views) do v:Hide() end;loadSettings();settings:Show()
    end
end

function S.CreateUI(parent,hooks,font,makeButton)
    uiParent=parent;S.hooks=hooks or {};Font=font;Button=makeButton
end
local function buildUI(parent)
    root=CreateFrame("Frame",nil,parent)
    root:Hide();root:SetPoint("CENTER",parent,"CENTER",0,0);root:SetHeight(521)
    root:SetFrameLevel(parent:GetFrameLevel()+2)
    local header=art(root,"header",1024,128,0,0,960,67)
    local board=art(root,"board",1024,512,0,67,960,454)
    local heading=text(root,"TOPLEFT",21,-16,610,23,false,{1,.82,0},true)
    heading:SetText(AG.Locale.Text("Suggested Content"))
    measure=root:CreateFontString(nil,"OVERLAY","GameFontNormal");measure:SetPoint("TOPLEFT");measure:SetAlpha(0);measure:SetJustifyH("LEFT")
    rewardTip=CreateFrame("GameTooltip","AdventureGuideSuggestedRewardTooltip",UIParent,"GameTooltipTemplate")
    rewardTip:SetBackdrop(nil)
    for row=0,2 do for col=0,2 do
        local t=rewardTip:CreateTexture(nil,"BACKGROUND");t:SetTexture(UI.."suggested-tooltip.tga")
        t:SetTexCoord(col/4,(col+1)/4,row/4,(row+1)/4)
        local x1=col==0 and 0 or col==1 and 8 or -8
        local x2=col==0 and 8 or col==1 and -8 or 0
        local y1=row==0 and 0 or row==1 and -8 or 8
        local y2=row==0 and -8 or row==1 and 8 or 0
        t:SetPoint("TOPLEFT",rewardTip,(row==2 and "BOTTOM" or "TOP")..(col==2 and "RIGHT" or "LEFT"),x1,y1)
        t:SetPoint("BOTTOMRIGHT",rewardTip,(row==0 and "TOP" or "BOTTOM")..(col==0 and "LEFT" or "RIGHT"),x2,y2)
    end end
    rewardTip:Hide()
    views={CreateCard(root,1),CreateCard(root,2),CreateCard(root,3)}
    settings=CreateSettings(parent)

    local lastWidth,lastHeight
    local function sizePage(_,w,h)
        if not w or not h or w<=1 or h<=1 or (w==lastWidth and h==lastHeight) then return end
        lastWidth,lastHeight=w,h
        local scale=math.min(w/960,h/521)
        local canvasWidth=w/scale
        local stretch=canvasWidth/960
        root:SetScale(scale);root:SetWidth(canvasWidth)
        header:SetWidth(canvasWidth);board:SetWidth(canvasWidth)
        views[1]:SetWidth(420*stretch);place(views[1],root,"TOPLEFT",32*stretch,71)
        views[2]:SetWidth(454*stretch);place(views[2],root,"TOPLEFT",456*stretch,77)
        views[3]:SetWidth(454*stretch);place(views[3],root,"TOPLEFT",456*stretch,287)
        if cards and root:IsVisible() then S.Draw() end
    end
    local w,h=parent:GetWidth(),parent:GetHeight()
    sizePage(parent,w and w>1 and w or 860,h and h>1 and h or 361)
    parent:HookScript("OnSizeChanged",sizePage)
    local elapsed,period=0,0
    root:SetScript("OnUpdate",function(_,dt)
        elapsed=elapsed+dt;period=period+dt
        if elapsed<.5 then return end
        elapsed=0
        if GameTooltip.IsOwned then
            for _,v in ipairs(views) do if v.data and v.data.timer and GameTooltip:IsOwned(v) then details(v) end end
        end
        if settings:IsShown() then return end
        if S.dirty or period>=15 then
            period=0;S.RequestLockouts();S.Refresh()
        end
    end)
end
function S.ManualRefresh()
    S.rewardRotation=(S.rewardRotation or 0)+1
    S.RequestLockouts(true);A(RequestLFDPlayerLockInfo);S.MarkDirty()
    if settings and settings:IsShown() then settings:Hide();for _,v in ipairs(views) do v:Show() end end
    S.Refresh(true)
end
function S.Show()
    if not root and uiParent then buildUI(uiParent) end
    if not root then return end
    local wasVisible=root:IsShown()
    root:Show()
    if not wasVisible then
        settings:Hide();for _,v in ipairs(views) do v:Show() end
        S.RequestLockouts();A(RequestLFDPlayerLockInfo)
        if not S.calendarRequested then S.calendarRequested=true;A(CalendarOpenCalendar) end
        S.dirty=true
    end
    if not settings:IsShown() then S.Refresh(true) end
end
function S.Hide()
    if not root then return end
    if root:IsShown() then
        GameTooltip:Hide();rewardTip:Hide();settings:Hide();root:Hide()
    end
end
function S.IsOpen() return root and root:IsVisible() and true or false end

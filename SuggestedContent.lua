-- Suggested Content: character state, scheduling and recommendation engine.
-- Uses only the original client UI APIs (optional APIs are feature-detected).
local AG = AdventureGuide
local D = AG.SuggestedData
local S = { dirty = true, hooks = {}, questLog = {}, locks = {}, completedQuests = {} }
AG.Suggested = S
local ru = AG.Locale.code == "ruRU"
local ICON = "Interface\\Icons\\"
local floor, max, min = math.floor, math.max, math.min
function S.L(en, rus) if ru then return rus or en end return en end
local L = S.L
function S.P(pair) if type(pair) == "table" then return pair[ru and 2 or 1] or pair[1] end return pair end
local P = S.P
local function pack(...) return {n=select("#",...),...} end
-- Safely handle absent optional APIs, including the 3.3.x private-server variants.
function S.Call(fn, ...)
    if type(fn) ~= "function" then return nil end
    local result=pack(pcall(fn,...))
    if result[1] then return unpack(result,2,result.n) end
end
local A = S.Call
function S.Yes(v) return v == true or v == 1 end
local Yes = S.Yes
local cyrlower={}
local cyrupper="АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ"
local cyrsmall="абвгдеёжзийклмнопрстуфхцчшщъыьэюя"
-- Every letter is a two-byte UTF-8 sequence.
for i=1,#cyrupper,2 do cyrlower[cyrupper:sub(i,i+1)]=cyrsmall:sub(i,i+1) end
function S.Normalize(s)
    if type(s) ~= "string" then return "" end
    s=s:gsub("|c%x%x%x%x%x%x%x%x",""):gsub("|r",""):gsub("’","'"):gsub("‘","'")
    return (s:lower():gsub("[\208\209][\128-\191]",cyrlower):gsub("ё","е"):gsub("[%s%p]+",""))
end
local N=S.Normalize
function S.ItemID(link)
    if type(link)=="number" then return link>0 and link or nil end
    return type(link)=="string" and tonumber(link:match("item:(%d+)")) or nil
end
function S.QuestID(link)
    return type(link)=="string" and tonumber(link:match("quest:(%d+)")) or nil
end
function S.Now()
    return A(time) or (os and os.time and os.time()) or floor(A(GetTime) or 0)
end
function S.Clock()
    if not S.enteredWorld then return nil end
    local weekday,month,day,year=A(CalendarGetDate)
    local hour,minute=A(GetGameTime)
    if type(weekday)~="number" or weekday<1 or weekday>7 or type(day)~="number" or
       type(month)~="number" or type(year)~="number" or type(hour)~="number" or type(minute)~="number" then return nil end
    return {weekday=weekday,month=month,day=day,year=year,hour=hour,minute=minute,minutes=hour*60+minute}
end
function S.Duration(sec)
    sec=max(0,floor(sec or 0))
    local days=floor(sec/86400)
    local hours=floor(sec%86400/3600)
    local minutes=floor(sec%3600/60)
    if days>0 then return L("%dd %02dh %02dm","%d д. %02d ч. %02d мин."):format(days,hours,minutes) end
    if hours>0 then return L("%dh %02dm","%d ч. %02d мин."):format(hours,minutes) end
    if minutes>0 then return L("%d min","%d мин."):format(minutes) end
    return L("< 1 min","< 1 мин.")
end
function S.HHMM(minutes) return ("%02d:%02d"):format(floor(minutes/60),minutes%60) end
local defaults = {weekday=4,start=9*60} -- editable weekly reset reference, not a realm assertion
function S.DB()
    if type(AdventureGuideSuggested)~="table" then AdventureGuideSuggested={} end
    local db=AdventureGuideSuggested
    for _,key in ipairs({"categories","schedule","observed","turnedIn","questRewards","questIDs","questOwners"}) do
        if type(db[key])~="table" then db[key]={} end
    end
    for _,c in ipairs(D.categories) do if db.categories[c[1]]==nil then db.categories[c[1]]=true end end
    for _,event in ipairs(D.fishingEvents) do
        local d=db.schedule[event.id]
        if type(d)~="table" then d={};db.schedule[event.id]=d end
        for _,key in ipairs({"weekday","start","finish"}) do
            if type(d[key])~="number" then d[key]=event[key] end
        end
        if d.weekday~=floor(d.weekday) or d.weekday<1 or d.weekday>7 or d.start<0 or d.start>=1440 or d.finish<=d.start or d.finish>1440 then
            d.weekday,d.start,d.finish=event.weekday,event.start,event.finish
        end
    end
    if type(db.weeklyReset)~="table" then db.weeklyReset={} end
    for k,v in pairs(defaults) do if type(db.weeklyReset[k])~="number" then db.weeklyReset[k]=v end end
    if db.weeklyReset.weekday~=floor(db.weeklyReset.weekday) or db.weeklyReset.weekday<1 or db.weeklyReset.weekday>7 or db.weeklyReset.start<0 or db.weeklyReset.start>=1440 then
        db.weeklyReset.weekday,db.weeklyReset.start=defaults.weekday,defaults.start
    end
    return db
end
function S.ResetSchedules()
    local db=S.DB(); db.schedule={}; db.weeklyReset={}; S.DB()
    S.dirty=true
end
function S.Expiry(freq)
    local now=S.Now()
    local clock=S.Clock()
    if freq=="weekly" and clock then
        local s=S.DB().weeklyReset
        local mins=((s.weekday-clock.weekday)%7)*1440+s.start-clock.minutes
        if mins<=0 then mins=mins+7*1440 end
        return now+mins*60
    end
    local sec=A(GetQuestResetTime)
    if type(sec)=="number" and sec>0 and sec<=86400*2 then return now+sec end
    if clock then return now+(1440-clock.minutes)*60 end
    -- Without confirmed reset information retain observations only briefly.
    return now+3600
end
function S.ItemName(id, fallback)
    local name=A(GetItemInfo,id)
    if name and name~="" then return name end
    if fallback then return P(fallback) end
    if ru and AG.searchItemNames and AG.searchItemNames[id] then return AG.searchItemNames[id] end
    return L("Item #","Предмет №")..id
end
function S.IconForItem(id, fallback)
    local _,_,_,_,_,_,_,_,_,tex=A(GetItemInfo,id)
    return tex or A(GetItemIcon,id) or (fallback and ICON..fallback) or ICON.."INV_Misc_QuestionMark"
end
function S.MarkDirty() S.dirty=true end
function S.Message(en,rus)
    if DEFAULT_CHAT_FRAME and DEFAULT_CHAT_FRAME.AddMessage then
        DEFAULT_CHAT_FRAME:AddMessage("|cffffd45bAdventureGuide:|r "..L(en,rus))
    end
end

-- Existing catalogs are loaded before this module. Resolve by key/encounter NPC.
local instances,instanceNames
function S.Instances()
    if not instances then
        instances={};instanceNames={}
        for _,group in ipairs({AG.raids,AG.dungeons}) do
            for _,instance in ipairs(group) do
                instances[instance.key]=instance
                for _,v in ipairs({instance.name,instance.nameRU or instance.name}) do
                    local k=N(v); instanceNames[k]=instanceNames[k] or {}; table.insert(instanceNames[k],instance)
                end
            end
        end
    end
    return instances
end
function S.Instance(key) return S.Instances()[key] end
function S.Boss(key,npc)
    local r=S.Instance(key)
    if r then for _,b in ipairs(r.bosses or {}) do if b.npc==npc then return b end end end
end
function S.FindLootSource(key, itemID, mode)
    local r=S.Instance(key)
    if not r then return nil end
    local faction=UnitFactionGroup and UnitFactionGroup("player")
    for _,b in ipairs(r.bosses or {}) do
        for _,row in ipairs(AG.Search.Loot(b,mode,faction) or {}) do
            if row[1]==itemID then return b end
        end
    end
end
function S.InstanceMode(r,wanted)
    if not r then return wanted end
    for _,mode in ipairs(r.diffs or {}) do if mode==wanted then return mode end end
    return r.diffs and r.diffs[1]
end
local modeMap={["5 Normal"]="5N",["5 Heroic"]="5H",["10 Normal"]="10N",["10 Heroic"]="10H",["25 Normal"]="25N",["25 Heroic"]="25H",["20 Normal"]="20N",["40 Normal"]="40N"}
function S.ModeText(mode)
    for label,key in pairs(modeMap) do if key==mode then return AG.Locale.Text(label) end end
    return mode or ""
end

-- Client data. Equipped, backpack and carried bags only; no inaccessible bank.
function S.Profile()
    local p={class=select(2,A(UnitClass,"player")),faction=A(UnitFactionGroup,"player"),level=tonumber(A(UnitLevel,"player")) or 1,
        skills={},equipped={},owned={},pets={},rep={}}
    p.identity=A(UnitGUID,"player") or ((A(UnitName,"player") or "").."/"..(A(GetRealmName) or ""))
    local points,best=0,1
    for i=1,3 do
        local _,_,spent=A(GetTalentTabInfo,i)
        if type(spent)=="number" and spent>points then points,best=spent,i end
    end
    p.spec=best;p.specKnown=points>0
    local choices=AG.LootFilter.classes[p.class]
    p.role=choices and choices[best] and choices[best][3] or nil
    p.expansion=p.level>70 and "WOTLK" or p.level>60 and "TBC" or "CLASSIC"
    local ilvlSum,ilvlCount,equipCount=0,0,0
    p.inventoryKnown=type(GetInventoryItemLink)=="function" or type(GetInventoryItemID)=="function"
    for slot=1,19 do
        local item=S.ItemID(A(GetInventoryItemID,"player",slot)) or S.ItemID(A(GetInventoryItemLink,"player",slot))
        if item then
            p.equipped[item]=true;p.owned[item]=(p.owned[item] or 0)+1
            if slot~=4 and slot~=19 then
                equipCount=equipCount+1
                local _,_,_,ilvl=A(GetItemInfo,item)
                if type(ilvl)=="number" and ilvl>0 then
                    ilvlSum=ilvlSum+ilvl;ilvlCount=ilvlCount+1
                elseif S.hooks.requestItem then A(S.hooks.requestItem,item) end
            end
        elseif A(GetInventoryItemTexture,"player",slot) then p.inventoryKnown=false end
    end
    if p.inventoryKnown and ilvlCount>=12 and ilvlCount==equipCount then p.ilvl=floor(ilvlSum/ilvlCount+0.5) end
    p.bagsKnown=type(GetContainerNumSlots)=="function" and (type(GetContainerItemLink)=="function" or type(GetContainerItemID)=="function")
    if p.bagsKnown then
        for bag=0,4 do
            local slots=A(GetContainerNumSlots,bag)
            if type(slots)~="number" or (bag==0 and slots<=0) or (bag>0 and slots==0 and A(GetInventoryItemTexture,"player",19+bag)) then p.bagsKnown=false end
            for slot=1,min(tonumber(slots) or 0,100) do
                local item=S.ItemID(A(GetContainerItemID,bag,slot)) or S.ItemID(A(GetContainerItemLink,bag,slot))
                local texture,count,_,_,_,_,link=A(GetContainerItemInfo,bag,slot)
                item=item or S.ItemID(link)
                if item then
                    p.owned[item]=(p.owned[item] or 0)+(tonumber(count) or 1)
                elseif texture or (tonumber(count) or 0)>0 then p.bagsKnown=false end
            end
        end
    end
    for idx=1,min(tonumber(A(GetNumSkillLines)) or 0,300) do
        local name,header,_,rank=A(GetSkillLineInfo,idx)
        if type(name)=="string" and not Yes(header) and type(rank)=="number" then
            for key,names in pairs(D.skills) do if N(name)==N(names[1]) or N(name)==N(names[2]) then p.skills[key]=rank end end
        end
    end
    for _,entry in ipairs({{"CRITTER",p.pets}}) do
        local count=A(GetNumCompanions,entry[1])
        p.petsKnown=type(count)=="number"
        if type(count)=="number" then
            for i=1,min(count,1000) do
                local _,name,spell=A(GetCompanionInfo,entry[1],i)
                if spell then entry[2][spell]=true end
                if name then entry[2][N(name)]=true end
            end
        end
    end
    for _,r in ipairs(D.reputations) do
        local id=r[1];local name,_,standing,low,high,value=A(GetFactionInfoByID,id)
        if name and type(standing)=="number" then p.rep[id]={name=name,standing=standing,low=low,high=high,value=value} end
    end
    if #D.reputations>0 and type(GetNumFactions)=="function" then
        local lookup={}
        for id,names in pairs(D.factionNames) do lookup[N(names[1])]=id;lookup[N(names[2])]=id end
        for i=1,min(tonumber(A(GetNumFactions)) or 0,300) do
            local name,_,standing,low,high,value,_,_,header,_,hasRep=A(GetFactionInfo,i)
            local id=lookup[N(name)]
            if id and (not Yes(header) or Yes(hasRep)) and type(standing)=="number" then
                p.rep[id]=p.rep[id] or {name=name,standing=standing,low=low,high=high,value=value}
            end
        end
    end
    return p
end

-- Saved instances: the absence of an ID is only reported after a fresh server
-- response. A saved instance is NOT evidence that all encounters are dead.
local function MatchSaved(name,isRaid,players)
    S.Instances()
    local candidates=instanceNames[N(name)] or {}
    -- The Burning Crusade's Tempest Keep names vary between locales/realms.
    if #candidates==0 and (N(name)==N("Tempest Keep") or N(name)==N("Крепость Бурь")) then return S.Instance("TBC_EYE") end
    if #candidates==0 and (N(name)==N("Hyjal Summit") or N(name)==N("Вершина Хиджала")) then return S.Instance("TBC_HYJ") end
    if #candidates==0 and (N(name)==N("Stratholme") or N(name)==N("Стратхольм")) then return S.Instance("CL_STRAT2") end
    if #candidates==1 then return candidates[1] end
    for _,r in ipairs(candidates) do
        if (isRaid==nil or Yes(isRaid)==(r.kind~="DUNGEONS")) then
            for _,mode in ipairs(r.diffs or {}) do
                if tonumber(mode:match("%d+"))==players then return r end
            end
        end
    end
    return candidates[1]
end
local function SavedMode(r,diff,players,isRaid)
    if not r then return nil end
    if #r.diffs==1 then return r.diffs[1] end
    if r.kind=="DUNGEONS" or isRaid==false then return diff==2 and "5H" or "5N" end
    local m=({[1]="10N",[2]="25N",[3]="10H",[4]="25H"})[diff]
    if m then return S.InstanceMode(r,m) end
    if players==25 then return S.InstanceMode(r,"25N") end
    if players==10 then return S.InstanceMode(r,"10N") end
end
function S.ReadLockouts()
    if not (GetNumSavedInstances and GetSavedInstanceInfo) then return end
    local count=A(GetNumSavedInstances)
    if type(count)~="number" then return end
    local now=S.Now();local locks={};local unknown=false
    for i=1,min(count,200) do
        local name,id,reset,diff,locked,extended,_,isRaid,players,diffName,total,killed=A(GetSavedInstanceInfo,i)
        if name and tonumber(reset) and reset>0 and (Yes(locked) or locked==nil or Yes(extended)) then
            local r=MatchSaved(name,isRaid,players)
            if r then
                local mode=SavedMode(r,diff,players,isRaid)
                if mode then
                    local l={mode=mode,expires=now+reset,total=tonumber(total),killed=tonumber(killed),id=id,encounters={}}
                    if type(GetSavedInstanceEncounterInfo)=="function" and l.total and l.total>0 and l.total<100 then
                        for j=1,l.total do
                            local b,_,done=A(GetSavedInstanceEncounterInfo,i,j)
                            if b and Yes(done) then l.encounters[N(b)]=true end
                        end
                    end
                    locks[r.key]=locks[r.key] or {};locks[r.key][mode]=l
                    -- ICC and Ruby Sanctum share a saved ID between normal and heroic
                    -- for the same raid size in standard Wrath.
                    if r.key=="ICC" or r.key=="RS" then
                        local other=mode:sub(-1)=="H" and mode:gsub("H$","N") or mode:gsub("N$","H")
                        if S.InstanceMode(r,other)==other then locks[r.key][other]=l end
                    end
                else unknown=true end
            else unknown=true end
        end
    end
    S.locks=locks;S.locksAt=now;S.unknownSaves=unknown;S.MarkDirty()
end
function S.RequestLockouts(force)
    local now=S.Now()
    if type(RequestRaidInfo)=="function" and (force or not S.lockRequested or now-S.lockRequested>=45) then
        S.lockRequested=now
        A(RequestRaidInfo)
    end
end
function S.Lock(key,mode)
    local l=S.locks[key] and S.locks[key][mode]
    if l and l.expires>S.Now() then return l end
end
function S.LockText(key,mode)
    if key=="CL_WB" or key=="TBC_BWB" or mode=="5N" then return nil end
    local l=S.Lock(key,mode)
    if l then
        local extra=""
        if l.total and l.total>0 and l.killed and l.killed>=0 and l.killed<=l.total then extra=(" • %d/%d"):format(l.killed,l.total) end
        return L("Saved • resets in ","Есть сохранение • сброс через ")..S.Duration(l.expires-S.Now())..extra
    end
    if S.locksAt and S.Now()-S.locksAt<120 and not S.unknownSaves then
        return L("No active save reported","Активного сохранения нет")
    end
    return L("Raid save not yet confirmed","Сохранение пока не проверено")
end
function S.Killed(key,mode,boss)
    local l=S.Lock(key,mode)
    return l and boss and (l.encounters[N(boss.name)] or l.encounters[N(boss.nameRU)]) or false
end
function S.AvailableMode(r,wanted)
    local mode=S.InstanceMode(r,wanted)
    if not r or not mode or not S.Lock(r.key,mode) then return mode end
    for _,m in ipairs(r.diffs or {}) do
        if not S.Lock(r.key,m) and (m:sub(-1)==mode:sub(-1)) then return m end
    end
    return mode
end

-- Recommendations use standardized actions; UI and navigation are separate.
function S.Action(kind,label,data)
    return {kind=kind,label=label,data=data or {}}
end
local Action=S.Action
function S.OpenInstanceAction(r,mode,boss,panel,item,label)
    if not r then return nil end
    return Action("instance",label or (panel=="LOOT" and L("Loot","Добыча") or L("Open guide","Открыть путеводитель")),
        {instance=r.key,mode=S.InstanceMode(r,mode),boss=boss,panel=panel,item=item})
end
function S.Add(cards,card)
    if not card or not card.id or not card.title or not card.desc then return end
    local cats=S.DB().categories
    for _,tag in ipairs(card.tags or {}) do if cats[tag]==false then return end end
    card.priority=card.priority or 0
    cards[#cards+1]=card
    return card
end
local Add=S.Add
local function itemReward(id,count,kind,note)
    return {item=id,count=count,kind=kind or "possible",note=note}
end
local function textReward(text,kind)
    return {text=text,kind=kind or "info"}
end
local function instanceIcon(r,b)
    if b and b.mapPortrait then return b.mapPortrait end
    return r and r.portrait or ICON.."INV_Misc_Book_09"
end

-- Server calendar (not the local computer's calendar). Date-only holiday cards
-- appear on the actual event day, and multi-day events end at the server's end time.
local function MatchHoliday(title,def)
    local n=N(title)
    for _,name in ipairs(def.names) do
        local k=N(name)
        if n==k or (#k>4 and n:sub(1,#k)==k) then return true end
    end
end
function S.AddTimed(cards,p)
    local clock=S.Clock()
    if clock then
        local day=clock.weekday
        for _,event in ipairs(D.fishingEvents) do
            local timing=S.DB().schedule[event.id]
            if day==timing.weekday and clock.minutes<timing.finish then
                local active=clock.minutes>=timing.start
                local remaining=(active and timing.finish or timing.start)-clock.minutes
                local reward={}
                for _,id in ipairs(event.reward) do reward[#reward+1]=itemReward(id,nil,"choice",L("Winner's prize (choose one)","Приз победителя (на выбор)")) end
                local _,name=A(GetAchievementInfo,306)
                reward[#reward+1]=textReward(name or L("Master Angler of Azeroth","Лучший рыболов Азерота"),"achievement")
                local _desc=P(event.desc)
                if (p.skills.fishing or 0)==0 then _desc=_desc.." "..L("Learn Fishing to participate.","Для участия изучите рыбную ловлю.") end
                Add(cards,{id="fishing:"..event.id,tags={"fishing"},today=true,priority=active and 155 or 130,title=P(event.title),
                    icon=ICON..event.icon,desc=_desc,status=L("Server time: ","Время сервера: ")..S.HHMM(timing.start).."–"..S.HHMM(timing.finish),
                    timer={expires=S.Now()+remaining*60,style=active and "end" or "start"},
                    reward=reward,action=Action("map",L("Show map","Показать карту"),{zone=event.zone}),
                    secondary=Action("achievement",L("Achievement","Достижение"),{id=306})})
            end
        end
        -- The 3.3.5 API offsets from today's calendar month.
        local count=tonumber(A(CalendarGetNumDayEvents,0,clock.day)) or 0
        local holidays={}
        for i=1,min(count,200) do
            local title,hour,minute,kind,sequence=A(CalendarGetDayEvent,0,clock.day,i)
            if title and kind=="HOLIDAY" then
                for _,def in ipairs(D.holidays) do
                    if MatchHoliday(title,def) then
                        local at=type(hour)=="number" and type(minute)=="number" and hour*60+minute or nil
                        if sequence~="END" or not at or clock.minutes<at then
                            local starts=sequence=="START" and at and clock.minutes<at
                            local current={def=def,title=title,at=at,starts=starts,ends=(sequence=="END" and at) or nil}
                            local old=holidays[def.id]
                            if not old or (old.starts and not current.starts) or (current.ends and not old.ends) then holidays[def.id]=current end
                        end
                    end
                end
            end
        end
        for _,h in pairs(holidays) do
            local def=h.def;local reward={}
            for _,id in ipairs(def.reward or {}) do reward[#reward+1]=itemReward(id,nil,"possible",L("Seasonal reward","Праздничная награда")) end
            local timer=h.starts and h.at and {expires=S.Now()+(h.at-clock.minutes)*60,style="start"}
                or h.ends and {expires=S.Now()+(h.ends-clock.minutes)*60,style="end"} or nil
            Add(cards,{id="holiday:"..def.id,tags={"holidays"},today=true,priority=h.starts and 124 or 140,
                title=P(def.names),desc=P(def.desc),icon=ICON..def.icon,status=h.starts and L("Scheduled today","Начинается сегодня") or L("According to the realm calendar","По календарю сервера"),
                timer=timer,reward=reward,action=Action("calendar",L("Open calendar","Открыть календарь"))})
        end
    end
    -- GetWintergraspWaitTime exists in 3.1–3.3.5. A nil can mean that the
    -- battle is active OR that the client has no data; never assert active on nil.
    if p.level>=75 and type(GetWintergraspWaitTime)=="function" then
        local secs=A(GetWintergraspWaitTime)
        local queue=Yes(A(CanQueueForWintergrasp))
        if type(secs)=="number" and secs>0 and secs<=3600 then
            Add(cards,{id="pvp:wintergrasp_time",tags={"pvp"},today=true,priority=secs<=900 and 136 or 108,
                title=L("Battle for Wintergrasp","Битва за Озеро Ледяных Оков"),icon=ICON..D.wintergraspIcon,
                desc=L("Join the battle for control of Wintergrasp Fortress and the Vault of Archavon.","Примите участие в битве за крепость и доступ к Склепу Аркавона."),
                status=L("Timer provided by the realm","Таймер сервера"),timer={expires=S.Now()+secs,style="start"},
                reward={textReward(L("Honor and Wintergrasp rewards depend on the outcome.","Честь и награды Озера Ледяных Оков зависят от исхода боя."),"possible")},
                action=Action("map",L("Show map","Показать карту"),{zone="WG"})})
        elseif queue or secs==0 or A(GetRealZoneText)==P(D.zones.WG) then
            Add(cards,{id="pvp:wintergrasp_time",tags={"pvp"},today=true,priority=queue and 140 or 108,title=L("Battle for Wintergrasp","Битва за Озеро Ледяных Оков"),
                icon=ICON..D.wintergraspIcon,desc=L("Check the current battle status and join when eligible.","Проверьте состояние текущей битвы и присоединитесь, если доступно."),
                status=queue and L("Queue available","Очередь доступна") or L("Check battle status in the PvP window","Уточните статус битвы в окне PvP"),
                reward={textReward(L("Honor and Wintergrasp rewards depend on the outcome.","Честь и награды Озера Ледяных Оков зависят от исхода боя."),"possible")},
                action=Action("pvp",L("Open PvP","Открыть PvP"),{tab="bg"}),
                secondary=Action("map",L("Map","Карта"),{zone="WG"})})
        end
    end
end
function S.TimerText(timer)
    if not timer then return nil end
    local remain=timer.expires-S.Now()
    if remain<=0 then S.MarkDirty();return nil end
    return (timer.style=="end" and L("Ends in: ","До окончания: ") or L("Starts in: ","До начала: "))..S.Duration(remain)
end

-- Random Dungeon Finder rewards: use the actual legacy LFG rewards returned
-- by the client, including whether today's first reward has already been earned.
function S.AddLFG(cards,p)
    if p.level<15 then return end
    local found=false
    for idx=1,min(tonumber(A(GetNumRandomDungeons)) or 0,40) do
        local id,name=A(GetLFGRandomDungeonInfo,idx)
        if type(id)=="number" then
            local n,_,lo,hi,_,_,_,exp,_,_,diff,_,_,holiday=A(GetLFGDungeonInfo,id)
            name=n or name
            local eligible=type(lo)=="number" and type(hi)=="number" and p.level>=lo and (hi==0 or p.level<=hi)
            local levelOK=(not EXPANSION_LEVEL or type(exp)~="number" or exp<=EXPANSION_LEVEL)
            local joinable=A(IsLFGDungeonJoinable,id)
            if name and eligible and levelOK and (joinable==nil or Yes(joinable)) then
                local hero=type(diff)=="number" and diff>0
                local today,moneyBase,moneyVar,xpBase,xpVar,num=A(GetLFGDungeonRewards,id)
                local reward={}
                if type(num)=="number" then
                    for i=1,min(num,20) do
                        local rn,tex,qty=A(GetLFGDungeonRewardInfo,id,i)
                        if rn then reward[#reward+1]={text=rn,icon=tex,count=tonumber(qty),kind="guaranteed",lfg=id,lfgIndex=i} end
                    end
                    if type(moneyBase)=="number" and moneyBase>0 and (not moneyVar or moneyVar==0) then
                        reward[#reward+1]=textReward(L("Gold: ","Золото: ")..S.Money(moneyBase),"guaranteed")
                    end
                    if type(xpBase)=="number" and xpBase>0 and (not xpVar or xpVar==0) then reward[#reward+1]=textReward(L("Experience: ","Опыт: ")..xpBase,"guaranteed") end
                end
                if #reward==0 then reward[1]=textReward(L("See the current rewards in Dungeon Finder.","Актуальная награда указана в окне поиска подземелий.")) end
                local label
                if Yes(holiday) then label=name
                elseif hero then label=L("Random heroic dungeon","Случайное героическое подземелье")
                else label=L("Random dungeon","Случайное подземелье") end
                local desc=L("Use Dungeon Finder for a random group and its current completion reward.","Воспользуйтесь поиском подземелий для случайной группы и получите актуальную награду за прохождение.")
                local status=name
                if today~=nil then
                    if Yes(today) then status=L("First reward already earned today","Первая награда сегодня уже получена")
                    else status=L("First completion reward available","Доступна награда за первое прохождение") end
                end
                Add(cards,{id="lfg:"..id,tags=Yes(holiday) and {"pve","holidays"} or {"pve","daily"},today=true,
                    priority=Yes(today) and 62 or hero and 125 or 108,title=label,desc=desc,status=status,
                    icon=ICON..(hero and "INV_Misc_Token_ArgentDawn" or "INV_Misc_Map_01"),reward=reward,
                    action=Action("lfg",L("Find group","Найти группу"),{id=id})})
                found=true
            end
        end
    end
    if not found then
        Add(cards,{id="lfg:reference",tags={"pve","daily"},today=true,priority=96,
            title=p.level==80 and L("Random heroic dungeon","Случайное героическое подземелье") or L("Random dungeon","Случайное подземелье"),
            icon=ICON.."INV_Misc_Map_01",desc=L("Open Dungeon Finder to confirm available activities and your current reward.","Откройте поиск подземелий, чтобы проверить доступные активности и текущую награду."),
            action=Action("lfg",L("Find group","Найти группу")),reward={textReward(L("The realm has not confirmed the reward yet.","Сервер ещё не подтвердил награду."))}})
    end
end
function S.Money(copper)
    copper=max(0,floor(copper or 0))
    return L("%d g %02d s %02d c","%d з. %02d с. %02d м."):format(floor(copper/10000),floor(copper%10000/100),copper%100)
end

function S.AddPvP(cards,p)
    if p.level>=10 then
        local honor=A(GetHonorCurrency)
        local desc=p.level>=80 and L("Visit the PvP window to join a random or selected battleground and earn honor.","Откройте PvP для участия в случайном или выбранном поле боя и получения чести.")
            or L("Test your skills in the battlegrounds available to your level.","Испытайте свои силы на полях боя, доступных для вашего уровня.")
        local reward={textReward(L("Honor rewards depend on the battleground and result.","Награды честью зависят от поля боя и результата."),"possible")}
        if type(honor)=="number" then reward[#reward+1]=textReward(L("Current honor: ","Текущая честь: ")..honor,"progress") end
        Add(cards,{id="pvp:bg",tags={"pvp"},today=true,priority=p.level==80 and 76 or 53,
            title=p.level==80 and L("Random battleground","Случайное поле боя") or L("Battlegrounds","Поля боя"),
            desc=desc,icon=ICON.."Ability_DualWield",reward=reward,action=Action("pvp",L("Open PvP","Открыть PvP"),{tab="bg"})})
    end
    if p.level==80 then
        local pts=A(GetArenaCurrency)
        Add(cards,{id="pvp:arena",tags={"pvp"},priority=45,title=L("Arena competition","Сражения на арене"),
            desc=L("Form an arena team and test your skills in ranked or practice matches.","Соберите команду и испытайте свои силы в рейтинговых или тренировочных боях на арене."),
            icon=ICON.."Achievement_Arena_2v2_1",reward={textReward(type(pts)=="number" and (L("Arena points: ","Очки арены: ")..pts) or L("Arena rewards depend on your rating.","Награды арены зависят от рейтинга."),"progress")},
            action=Action("pvp",L("Open PvP","Открыть PvP"),{tab="arena"})})
    end
end

-- The gear bands below are editorial recommendations, not raid requirements.
-- Only a sufficiently complete equipped-item sample may influence endgame picks.
local classCall={
    WARRIOR={"Raise your banner and meet the enemy head-on.","Подними знамя и сокруши врага в открытом бою."},
    PALADIN={"Carry the Light into the darkest strongholds.","Неси Свет туда, где сгущается непроглядная тьма."},
    HUNTER={"Follow the trail of your next quarry.","Выйди на след новой добычи и стань легендой охоты."},
    ROGUE={"Strike from the shadows where the enemy least expects it.","Нанеси удар из тени там, где враг меньше всего его ждёт."},
    PRIEST={"Let your faith turn the tide of battle.","Пусть твоя вера переломит ход сражения."},
    DEATHKNIGHT={"Turn the power of death against the foes of Azeroth.","Обрати силу смерти против врагов Азерота."},
    SHAMAN={"Call upon the elements to shatter the enemy's defenses.","Призови стихии и сокруши защиту врага."},
    MAGE={"Unleash the secrets of the arcane against your foes.","Обрушь мощь тайной магии на своих врагов."},
    WARLOCK={"Command forbidden powers and conquer the darkness.","Подчини запретные силы и покори саму тьму."},
    DRUID={"Awaken the fury of nature and defend Azeroth.","Пробуди ярость природы и встань на защиту Азерота."},
}
local destinations={
    ICC={"March on the Frozen Throne and challenge the Lich King.","Отправляйся к Ледяному Трону и брось вызов Королю-личу."},
    RS={"Defend the Ruby Sanctum from Halion and the twilight dragonflight.","Защити Рубиновое святилище от Халиона и сумеречных драконов."},
    TOC={"Prove your valor in the Argent Coliseum.","Докажи свою доблесть на арене Серебряного Колизея."},
    ULD={"Descend into the ancient titan halls and confront Yogg-Saron.","Спустись в древние чертоги титанов и брось вызов Йогг-Сарону."},
    NAXX={"Storm the floating necropolis of Kel'Thuzad.","Штурмуй парящий некрополь Кел'Тузада."},
    VOA={"Challenge the elemental guardians beneath Wintergrasp.","Брось вызов хранителям стихий под Озером Ледяных Оков."},
    OS={"Defy Sartharion in the depths of Wyrmrest Temple.","Брось вызов Сартариону в глубинах Храма Драконьего Покоя."},
    FOS={"Enter the Forge of Souls and break the Scourge's hold.","Войди в Кузню Душ и сокруши власть Плети."},
    POS={"Free the prisoners of the Pit of Saron.","Освободи пленников Ямы Сарона."},
    TC={"Earn glory in the Trial of the Champion.","Завоюй славу в Испытании чемпиона."},
    TBC_KAR={"Unravel the mysteries of Medivh's tower.","Раскрой тайны башни Медива."},
    CL_MC={"Descend into the depths and confront the Firelord.","Спустись в Огненные Недра и брось вызов Повелителю Огня."},
}
-- Each pair is one item family, regular then heroic. Talent tabs use the
-- client's 1–3 indices. The journal's class, weapon and role filter still runs.
local prizes,stronger={},{}
local function prize(normal,heroic,specs)
    prizes[normal]=specs or true
    if heroic then prizes[heroic]=prizes[normal];stronger[normal]=heroic end
end
local tank={WARRIOR="3",PALADIN="2",DEATHKNIGHT="1",DRUID="2"}
local healer={PALADIN="1",PRIEST="12",SHAMAN="3",DRUID="3"}
local caster={MAGE="123",WARLOCK="123",PRIEST="3",SHAMAN="1",DRUID="1"}
local physical={WARRIOR="12",DEATHKNIGHT="23",HUNTER="123",ROGUE="23",DRUID="2"}
local strength={WARRIOR="12",PALADIN="3",DEATHKNIGHT="13"}
local agility={DRUID="2",HUNTER="123"}
local tank1H={WARRIOR="3",PALADIN="2"}
-- Icecrown Citadel and Ruby Sanctum trinkets.
prize(50361,50364,tank);prize(50341,50344,tank);prize(50362,50363,physical)
prize(50351,50706,{PALADIN="3",ROGUE="1",SHAMAN="2"});prize(50342,50343)
prize(50360,50365,caster);prize(50353,50348,caster);prize(50340,50345,caster)
prize(50359,50366,healer);prize(50339,50346,healer)
prize(54571,54591,tank);prize(54573,54589,healer);prize(54572,54588,caster);prize(54569,54590)
-- Weapons from the Lich King, both raid sizes.
prize(50070,50730,strength);prize(50012,50737,{ROGUE="2",DEATHKNIGHT="23",SHAMAN="2"})
prize(50425,50735,agility);prize(49981,50733,{HUNTER="123"});prize(49997,50738,tank1H)
prize(50426,50736,{ROGUE="13"});prize(50427,50732,{PALADIN="1",MAGE="123",WARLOCK="123"})
prize(50428,50734,{PALADIN="1",PRIEST="123",SHAMAN="13",DRUID="13"});prize(50429,50731,{PRIEST="12",DRUID="3"})
prize(51796,51946,strength);prize(51797,51945,agility);prize(51795,51947,tank1H)
prize(51798,51944,healer);prize(51801,51941,{ROGUE="2",SHAMAN="2"});prize(51800,51942,{ROGUE="13"})
prize(51803,51939,caster);prize(51799,51943,{PRIEST="123",DRUID="13",MAGE="123",WARLOCK="123"});prize(51802,51940,{HUNTER="123"})
-- Earlier progression raids and faction-specific Coliseum variants.
prize(47080,47088,tank);prize(47290,47451,tank);prize(47041,47059,healer);prize(47271,47432,healer)
prize(47115,47131);prize(47303,47464);prize(47182,47188,caster);prize(47316,47477,caster)
for _,id in ipairs({45158,46021,39292,40257,47216}) do prize(id,nil,tank) end
for _,id in ipairs({46051,45929,40258,47215}) do prize(id,nil,healer) end
for _,id in ipairs({45518,45308,40255,39229}) do prize(id,nil,caster) end
for _,id in ipairs({45609,45931,46038,40431,40432,50198}) do prize(id) end

local function completed(lock)
    return lock and lock.total and lock.total>0 and lock.killed and lock.killed>=lock.total
end
local lootIndex={}
local function indexedLoot(r,faction)
    local key=r.key..":"..(faction or "")
    if lootIndex[key] then return lootIndex[key] end
    local modes={}
    for _,mode in ipairs(r.diffs) do
        local list={}
        for _,boss in ipairs(r.bosses) do
            if not boss.isLootOnly and (not boss.onlyDifficulty or boss.onlyDifficulty==mode)
                and (not boss.enemyFaction or (faction and faction~=boss.enemyFaction)) then
                for _,row in ipairs(AG.Search.Loot(boss,mode,faction) or {}) do
                    local info=AG.lootItemProfiles[row[1]]
                    if info and info[3]>0 and (info[1]==2 or info[1]==4) then
                        list[#list+1]={row=row,boss=boss,rule=prizes[row[1]],weaponOrTrinket=info[1]==2 or info[3]==12}
                    end
                end
            end
        end
        modes[mode]=list
    end
    lootIndex[key]=modes
    return modes
end
local function rewardRoll(p,key,count)
    local seed=table.concat({p.identity or "",p.class or "",p.spec or 0,key,floor(S.Now()/86400)},":")
    local hash=5381
    for i=1,#seed do hash=(hash*33+seed:byte(i))%2147483647 end
    return 1+(hash+(S.rewardRotation or 0))%count
end
local function adventurePrize(r,modes,p)
    if not (p.inventoryKnown and p.bagsKnown and p.specKnown and AG.LootFilter.classes[p.class]) then return end
    local byMode=indexedLoot(r,p.faction)
    local best,pool,seen=nil,{},{}
    for n,mode in ipairs(modes) do
        local lock=S.Lock(r.key,mode)
        for _,entry in ipairs(byMode[mode] or {}) do
            local row,boss,rule=entry.row,entry.boss,entry.rule
            local id=row[1]
            local eligible=rule or (r.key~="ICC" and (r.key~="RS" or mode:sub(1,2)=="10"))
            if type(rule)=="table" then eligible=(rule[p.class] or ""):find(tostring(p.spec),1,true) end
            if eligible and not p.owned[id] and not (stronger[id] and p.owned[stronger[id]])
                and not (lock and S.Killed(r.key,mode,boss)) and AG.LootFilter.Matches(row,p.class,p.spec) then
                local score=(rule and 100 or entry.weaponOrTrinket and 30 or 0)+(lock and 0 or 10)-n
                if not best or score>best then best=score;pool={};seen={} end
                if score==best and not seen[id] then
                    seen[id]=true;pool[#pool+1]={id=id,name=row[3],boss=boss,mode=mode}
                end
            end
        end
    end
    if #pool>0 then return pool[rewardRoll(p,r.key,#pool)] end
end
local brackets={
    {185,{"TC","5N"},{"FOS","5N"},{"POS","5N"}},
    {210,{"FOS","5H"},{"TC","5H"},{"NAXX","10N"},{"OS","10N"}},
    {225,{"ULD","10N"},{"TOC","10N"},{"NAXX","25N"}},
    {240,{"TOC","25N"},{"ICC","10N"},{"ULD","25N"}},
    {255,{"ICC","25N","10H"},{"RS","10N"},{"TOC","25H"}},
    {265,{"ICC","25H","10H"},{"RS","25N"},{"TOC","25H"}},
    {math.huge,{"ICC","25H","10H"},{"RS","25H","10H"}},
}
local function sourceReward(drop)
    local reward=itemReward(drop.id,nil,"possible",AG.Locale.Name(drop.boss).." · "..S.ModeText(drop.mode))
    reward.name=drop.name
    return reward
end
local function visitAction(r,mode)
    return S.OpenInstanceAction(r,mode,nil,nil,nil,r.kind=="DUNGEONS" and L("Open dungeon","Открыть подземелье") or L("Open raid","Открыть рейд"))
end
function S.AddInstances(cards,p)
    local recommended={}
    local function add(option,priority,range)
        local key=option[1];local r=S.Instance(key)
        if not r or recommended[key] then return end
        local modes={};local unlocked=false
        for i=2,#option do
            local mode=option[i]
            if S.InstanceMode(r,mode)==mode then
                local lock=S.Lock(key,mode)
                if not completed(lock) then
                    modes[#modes+1]=mode
                    if not lock then unlocked=true end
                end
            end
        end
        if #modes==0 then return end
        local call=P(classCall[p.class]) or L("Adventure awaits.","Приключение ждёт.")
        local goal=P(destinations[key]) or L("Venture into ","Отправляйся в ")..AG.Locale.Name(r).."."
        local drop=adventurePrize(r,modes,p)
        local mode=drop and drop.mode or modes[1]
        local status=range and L("Levels ","Уровни ")..range[1].."–"..range[2] or p.ilvl and L("Equipped ilvl: ","Ур. предм.: ")..p.ilvl
        local card={id="adventure:"..key,tags={range and "leveling" or "pve"},personal=true,adventure=true,
            priority=priority-(unlocked and 0 or 35),title=AG.Locale.Name(r),desc=call.." "..goal,icon=instanceIcon(r),status=status,
            reward=drop and {sourceReward(drop)} or {},rewardAction=drop and S.OpenInstanceAction(r,mode,drop.boss,"LOOT",drop.id),
            action=visitAction(r,mode),secondary=AG.maps[key] and Action("mapInstance",L("Map","Карта"),{instance=key,mode=mode})}
        if Add(cards,card) then recommended[key]=card end
    end
    if p.level<80 and S.DB().categories.leveling then
        local list={}
        for _,r in ipairs(AG.dungeons) do
            local range=D.dungeonLevels[r.key]
            if range and p.level>=range[1] and p.level<=range[2] and (not range[3] or range[3]==p.faction) then
                list[#list+1]={r=r,range=range,score=100-math.abs(p.level-(range[1]+range[2])/2)*3}
            end
        end
        table.sort(list,function(a,b) if a.score~=b.score then return a.score>b.score end return a.r.key<b.r.key end)
        for i=1,min(3,#list) do local v=list[i];add({v.r.key,v.r.diffs[1]},v.score,v.range) end
    elseif p.level>=80 and p.ilvl and S.DB().categories.pve then
        for _,band in ipairs(brackets) do
            if p.ilvl<band[1] then for i=2,#band do add(band[i],130-(i-1)*3) end;break end
        end
    end
    return recommended
end
local function wishlistSource(entry,p)
    for _,row in ipairs(AG.Search.Loot(entry.boss,entry.mode,p.faction) or {}) do if row[1]==entry.id then return true end end
end
function S.AddWishlist(cards,p,already)
    if not S.DB().categories.gear or not p.inventoryKnown or not p.bagsKnown then return end
    local groups={}
    for _,entry in ipairs(AG.Wishlist.Entries()) do
        local r,boss=entry.raid,entry.boss
        if r and boss and not p.owned[entry.id] and not completed(S.Lock(r.key,entry.mode))
            and not S.Killed(r.key,entry.mode,boss) and wishlistSource(entry,p) then
            local g=groups[r.key]
            if not g then g={raid=r,entries={},seen={}};groups[r.key]=g end
            if not g.seen[entry.id] then g.seen[entry.id]=true;g.entries[#g.entries+1]=entry end
        end
    end
    for key,g in pairs(groups) do
        local existing=already and already[key]
        local pick=g.entries[rewardRoll(p,key,#g.entries)]
        local wishAction=Action("tab",L("Wishlist","Хочу добыть"),{tab="WISHLIST"})
        local status=L("On your wishlist: %d","В списке «Хочу добыть»: %d"):format(#g.entries)
        if existing then
            existing.status=existing.status and (existing.status.." • "..status) or status
            existing.priority=max(existing.priority,139);existing.wishlistAction=wishAction
        else
            Add(cards,{id="adventure:"..key,tags={"gear"},personal=true,adventure=true,priority=139,title=AG.Locale.Name(g.raid),
                desc=L("Items on your wishlist drop here.","Здесь можно добыть предметы из твоего списка желаний."),
                icon=instanceIcon(g.raid),status=status,reward={sourceReward(pick)},action=visitAction(g.raid,pick.mode),secondary=wishAction,
                rewardAction=S.OpenInstanceAction(g.raid,pick.mode,pick.boss,"LOOT",pick.id)})
        end
    end
end

function S.Achievement(id)
    local _,name,points,complete,_,_,_,description,_,icon,reward=A(GetAchievementInfo,id)
    if type(name)~="string" or name=="" then return nil end
    local ach={id=id,name=name,complete=Yes(complete),desc=description,icon=icon,reward=reward,points=points}
    local count=A(GetAchievementNumCriteria,id)
    if type(count)=="number" and count>0 then
        local done,known,remaining=0,0,{}
        for i=1,min(count,200) do
            local label,_,completed,quantity,required=A(GetAchievementCriteriaInfo,id,i)
            if label then
                known=known+1
                if Yes(completed) then done=done+1
                else
                    if #remaining<15 then remaining[#remaining+1]=label end
                    if count==1 and type(quantity)=="number" and type(required)=="number" and required>0 then
                        ach.value=max(0,min(quantity,required));ach.total=required
                    end
                end
            end
        end
        if known==count then
            ach.value=ach.value or done;ach.total=ach.total or count
            ach.remaining=remaining;ach.remainingCount=count-done
        end
    end
    return ach
end
function S.AddAchievements(cards,p)
    for _,def in ipairs(D.achievements) do
        local id,level,key,item,priority,faction=unpack(def,1,6)
        if p.level>=level and (not faction or faction==p.faction) then
            local a=S.Achievement(id)
            if a and not a.complete then
                local reward={}
                if item then reward[#reward+1]=itemReward(item,nil,"guaranteed",L("On completing the achievement","За выполнение достижения"))
                elseif id~=2137 and id~=2138 and type(a.reward)=="string" and a.reward~="" then reward[#reward+1]=textReward(a.reward,"guaranteed") end
                if id==2137 or id==2138 then reward[#reward+1]=textReward(L("The original mount reward was removed in standard 3.3.5a.","Первоначальная награда-транспорт удалена в стандартной 3.3.5a.")) end
                if a.points and a.points>0 then reward[#reward+1]=textReward(L("Achievement points: ","Очки достижений: ")..a.points,"info") end
                if a.remaining and #a.remaining>0 then
                    reward[#reward+1]=textReward(L("Remaining criteria:","Осталось выполнить:"),"progress")
                    for _,v in ipairs(a.remaining) do reward[#reward+1]=textReward("• "..v,"progress") end
                    if a.remainingCount>#a.remaining then reward[#reward+1]=textReward(L("And %d more","И ещё %d"):format(a.remainingCount-#a.remaining),"progress") end
                end
                local progress=a.total and {value=a.value or 0,total=a.total} or nil
                Add(cards,{id="ach:"..id,tags={"achievements"},personal=true,priority=priority+(progress and 20*progress.value/progress.total or 0),
                    title=a.name,desc=a.desc and a.desc~="" and a.desc or L("Complete the remaining criteria of this achievement.","Выполните оставшиеся условия этого достижения."),
                    icon=a.icon or ICON.."Achievement_General",status=progress and L("Progress: ","Прогресс: ")..progress.value.."/"..progress.total or nil,
                    progress=progress,reward=reward,action=Action("achievement",L("Achievements","Достижения"),{id=id}),
                    secondary=key and S.OpenInstanceAction(S.Instance(key))})
            end
        end
    end
end

function S.AddCollection(cards,p)
    if p.petsKnown then
        for _,def in ipairs(D.pets) do
            local item,spell,level,zone,names,desc=unpack(def,1,6)
            local name=P(names)
            if p.level>=level and not p.pets[spell] and not p.pets[N(name)] and not p.owned[item] then
                Add(cards,{id="pet:"..item,tags={"collection"},personal=true,priority=48,title=name,desc=P(desc),
                    icon=S.IconForItem(item,"INV_Box_PetCarrier_01"),status=zone and P(D.zones[zone]),reward={itemReward(item,nil,"possible")},
                    action=zone and Action("map",L("Show map","Показать карту"),{zone=zone}) or Action("companions",L("Pets","Питомцы"))})
            end
        end
    end
end
local function RoleReward(p,ids,id)
    if id==1156 then
        if not p.role then return ids end
        local item=p.role=="T" and 50404 or p.role=="H" and 50400 or p.role=="C" and 50398
        if not item then
            local strength=p.class=="DEATHKNIGHT" or p.class=="WARRIOR" or p.class=="PALADIN"
            item=strength and 52572 or 50402
        end
        return {item}
    end
    if id==1119 and p.role then
        return {p.role=="T" and 44136 or p.role=="H" and 44134 or p.role=="C" and 44135 or 44133}
    end
    return ids
end
function S.AddReputation(cards,p)
    for _,def in ipairs(D.reputations) do
        local id,level,key,zone,desc,items,priority,faction=unpack(def,1,8)
        local rep=p.rep[id]
        local rival=(id==1105 and p.rep[1104] and p.rep[1104].standing>=5)
            or (id==1104 and p.rep[1105] and p.rep[1105].standing>=5)
        if rep and not rival and rep.standing<8 and p.level>=level and (not faction or p.faction==faction) then
            local value,total=0,0
            if type(rep.high)=="number" and type(rep.low)=="number" and type(rep.value)=="number" then
                value=max(0,rep.value-rep.low);total=max(0,rep.high-rep.low);value=min(total,value)
            end
            local rank=_G["FACTION_STANDING_LABEL"..rep.standing] or (ru and ({"Ненависть","Враждебность","Неприязнь","Равнодушие","Дружелюбие","Уважение","Почтение","Превознесение"})[rep.standing])
                or ({"Hated","Hostile","Unfriendly","Neutral","Friendly","Honored","Revered","Exalted"})[rep.standing] or ""
            local rewards={}
            local relevant=RoleReward(p,items,id)
            for _,item in ipairs(relevant) do rewards[#rewards+1]=itemReward(item,nil,"purchase",L("Reputation reward; rank required","Награда за репутацию; требуется соответствующий ранг")) end
            if #rewards==0 then rewards[1]=textReward(L("Reputation vendor rewards","Награды у интенданта"),"purchase") end
            local roleBoost=((id==1106 and p.role=="T") or (id==1098 and (p.role=="P" or p.role=="PB")) or (id==1091 and p.role=="H") or (id==1090 and p.role=="C")) and 7 or 0
            Add(cards,{id="rep:"..id,tags={"reputation"},personal=true,priority=priority+roleBoost,
                title=rep.name,desc=P(desc),icon=relevant[1] and S.IconForItem(relevant[1],"INV_Misc_TabardPVP_01") or ICON.."INV_Misc_TabardPVP_01",
                status=rank..(total>0 and (" • %d/%d"):format(value,total) or ""),progress=total>0 and {value=value,total=total} or nil,
                reward=rewards,action=key and S.OpenInstanceAction(S.Instance(key)) or zone and Action("map",L("Show map","Показать карту"),{zone=zone}) or Action("reputation",L("Reputation","Репутация")),
                secondary=Action("reputation",L("Reputation","Репутация"))})
        end
    end
end

function S.AddLegendaries(cards,p)
    for _,def in ipairs(D.legendaries) do
        if p.level>=def.level and def.classes[p.class] then
            local complete=p.owned[def.item] or (def.finished and S.completedQuests[def.finished])
            if def.items then
                complete=true
                for _,id in ipairs(def.items) do if not p.owned[id] then complete=false end end
            end
            local active
            for _,id in ipairs(def.quests or {}) do if S.questLog[id] then active=S.questLog[id];break end end
            -- Val'anyr is a healing legendary; active quest/progress retains it across spec changes.
            if not complete and (not def.heal or p.role=="H" or not p.specKnown or active or (p.owned[def.fragment] or 0)>0) then
                local r=S.Instance(def.instance);local b=def.npc and S.Boss(def.instance,def.npc)
                local rewards={}
                if def.items then
                    for _,id in ipairs(def.items) do if not p.owned[id] then rewards[#rewards+1]=itemReward(id,nil,"possible") end end
                else
                    local chain=def.quests or def.itemsNeeded
                    rewards[#rewards+1]=itemReward(def.item,nil,chain and "source" or "possible",
                        chain and L("Reward after the required chain or craft","После выполнения цепочки или создания") or nil)
                end
                local mode=def.mode;local saved=S.Lock(def.instance,mode);local desc=P(def.desc);local progress,status
                if def.fragment then
                    local n=p.owned[def.fragment] or 0
                    if n>0 or active and (not def.fragmentQuest or active.id==def.fragmentQuest) then
                        progress={value=min(n,def.needed),total=def.needed}
                        status=L("Fragments carried: ","Фрагментов при себе: ")..n.."/"..def.needed
                        rewards[#rewards+1]=itemReward(def.fragment,nil,"possible",status)
                    end
                end
                for _,id in ipairs(def.itemsNeeded or {}) do
                    rewards[#rewards+1]=itemReward(id,nil,"source",p.owned[id] and L("In inventory","Есть при себе") or L("Required material","Необходимый материал"))
                end
                if active then
                    desc=active.title
                    if active.objectives and #active.objectives>0 then desc=desc.." — "..table.concat(active.objectives,"; ") else desc=desc..". "..P(def.desc) end
                end
                local item=not def.quests and not def.itemsNeeded and (def.items and rewards[1] and rewards[1].item or def.item) or nil
                Add(cards,{id="legend:"..def.id,tags={"legendary"},personal=true,priority=def.priority+(active and 25 or 0)+(progress and 8 or 0)-(saved and 8 or 0),
                    title=P(def.title),desc=desc,icon=S.IconForItem(def.item,"INV_Sword_2H_01"),status=status or S.LockText(def.instance,mode),
                    progress=progress,reward=rewards,action=active and Action("questlog",L("Track quest","Отслеживать"),{id=active.id,title=active.title,watch=true})
                        or S.OpenInstanceAction(r,mode,b,item and "LOOT" or nil,item,L("Open guide","Открыть путеводитель")),
                    secondary=active and S.OpenInstanceAction(r,mode,b) or nil})
            end
        end
    end
end

local recipePrefixes={blacksmithing={"Plans:","Чертеж:"},engineering={"Schematic:","Схема:"},
    enchanting={"Formula:","Формула:"},jewelcrafting={"Design:","Эскиз:"},alchemy={"Recipe:","Рецепт:"},
    cooking={"Recipe:","Рецепт:"},tailoring={"Pattern:","Выкройка:"},leatherworking={"Pattern:","Выкройка:"},inscription={"Technique:","Техника:"}}
function S.AddRecipes(cards,p)
    if p.level<60 then return end
    for _,r in ipairs(AG.raids) do
        if r.expansion==p.expansion then
            local patterns
            for _,b in ipairs(r.bosses or {}) do
                if b.name=="Raid patterns" or b.name=="Recipes" then patterns=b;break end
            end
            if patterns then
                local mode=S.InstanceMode(r,p.level>=80 and "25N" or r.diffs[1])
                local list=AG.Search.Loot(patterns,mode,p.faction) or {}
                local recipes,seen={},{ }
                for _,row in ipairs(list) do
                    local id=row[1]
                    local name,_,_,_,_,itemType,sub=A(GetItemInfo,id)
                    for prof,prefix in pairs(recipePrefixes) do
                        local aliases=D.skills[prof]
                        if p.skills[prof] and p.skills[prof]>= (r.expansion=="WOTLK" and 400 or r.expansion=="TBC" and 300 or 225) then
                            local matches=sub and (N(sub)==N(aliases[1]) or N(sub)==N(aliases[2]))
                            -- For unambiguous prefix names there is no need to wait for the item cache.
                            local raw=tostring(row[3] or name or "")
                            if not sub and prof~="tailoring" and prof~="leatherworking" and prof~="cooking" and prof~="alchemy" then
                                matches=raw:sub(1,#prefix[1])==prefix[1] or raw:sub(1,#prefix[2])==prefix[2]
                            end
                            if matches and not seen[id] and not p.owned[id] then
                                recipes[#recipes+1]=itemReward(id,nil,"possible",P(aliases));seen[id]=true
                            end
                        end
                    end
                end
                -- Tailoring/leatherworking patterns may not be cached yet. The
                -- source card is useful even before the individual recipes load.
                local textile=(p.skills.tailoring or 0)>=400 or (p.skills.leatherworking or 0)>=400
                if #recipes>0 or (#list>0 and textile and r.expansion=="WOTLK") then
                    if #recipes==0 then recipes[1]=textReward(L("See the recipe list and native tooltips for profession requirements.","Посмотрите список рецептов и требования профессии в игровых подсказках."),"possible") end
                    Add(cards,{id="recipes:"..r.key,tags={"professions"},personal=true,priority=54,title=AG.Locale.Name(r).." — "..L("recipes","рецепты"),
                        desc=L("Browse rare recipes for your professions. Check the item tooltip to see the skill requirement and whether the recipe is known.","Посмотрите редкие рецепты ваших профессий. Требуемый навык и наличие изученного рецепта указаны в игровом тултипе."),
                        icon=ICON.."INV_Scroll_05",reward=recipes,action=S.OpenInstanceAction(r,mode,patterns,"LOOT",nil,L("Open recipes","Открыть рецепты"))})
                end
            end
        end
    end
end
function S.AddExploration(cards,p)
    for _,def in ipairs(D.exploration) do
        local ach=def.achievement and S.Achievement(def.achievement)
        if p.level>=def.level and (not def.skill or (p.skills[def.skill] or 0)>0) and not (ach and ach.complete)
            and not (def.reward and p.owned[def.reward]) then
            local reward={}
            if def.reward then reward[1]=itemReward(def.reward,nil,def.achievement and "guaranteed" or "possible") end
            Add(cards,{id="explore:"..def.id,tags={"explore"},priority=def.id=="atiesh" and 16 or 44,
                title=P(def.title),desc=P(def.desc),icon=ICON..def.icon,reward=reward,
                status=ach and ach.total and L("Progress: ","Прогресс: ")..ach.value.."/"..ach.total or nil,
                action=def.zone and Action("map",L("Show map","Показать карту"),{zone=def.zone}) or nil,
                secondary=ach and Action("achievement",L("Achievement","Достижение"),{id=def.achievement}) or nil})
        end
    end
end

function S.Build()
    local p=S.Profile();S.profile=p
    if S.ReadQuestLog then S.ReadQuestLog() end
    local cards={}
    S.AddTimed(cards,p)
    S.AddLFG(cards,p)
    if S.AddQuests then S.AddQuests(cards,p) end
    local recommended=S.AddInstances(cards,p)
    S.AddWishlist(cards,p,recommended)
    S.AddAchievements(cards,p)
    S.AddCollection(cards,p)
    S.AddReputation(cards,p)
    S.AddLegendaries(cards,p)
    S.AddPvP(cards,p)
    S.AddRecipes(cards,p)
    S.AddExploration(cards,p)
    table.sort(cards,function(a,b) if a.priority~=b.priority then return a.priority>b.priority end return a.id<b.id end)
    return cards
end

------------------------------------------------------------------------
-- Native actions: never sign up/join automatically or simulate NPC clicks.
-- Quest acceptance is implemented in SuggestedQuests.lua and requires a
-- verified live quest dialog. Native panels remain responsible for eligibility.
------------------------------------------------------------------------
local function visible(frame) return frame and frame.IsShown and frame:IsShown() end
local function showFrame(frame)
    if not frame then return false end
    if not visible(frame) then
        if type(ShowUIPanel)=="function" then A(ShowUIPanel,frame) end
        if not visible(frame) then
            if type(ToggleFrame)=="function" then A(ToggleFrame,frame) else A(frame.Show,frame) end
        end
    end
    return visible(frame)
end
function S.OpenWorldMap(zone,point,clearNPC)
    local names=D.zones[zone]
    if not showFrame(WorldMapFrame) then
        if type(ToggleWorldMap)=="function" then A(ToggleWorldMap) end
    end
    if not visible(WorldMapFrame) then return false end
    if names and type(SetMapZoom)=="function" then
        if clearNPC then S.ClearNPCWaypoint() end
        local c,z=S.ZoneIndices(zone)
        if c then
            A(SetMapZoom,c,z)
            if point then S.PlaceNPCWaypoint(c,z,zone,point) end
            return true
        end
        S.Message("Find "..P(names).." on the world map.","Найдите "..P(names).." на карте мира.")
    end
    return true
end
function S.OpenQuestLog(data)
    local row
    if S.ReadQuestLog then S.ReadQuestLog() end
    if data.id and S.questLog[data.id] then row=S.questLog[data.id] end
    if not row and data.title and S.questByTitle then row=S.questByTitle[N(data.title)] end
    if not visible(QuestLogFrame) then
        if type(ToggleQuestLog)=="function" then A(ToggleQuestLog) else showFrame(QuestLogFrame) end
    end
    if row and row.index then
        -- The selected log row is read afresh on every click, never cached across log changes.
        if type(QuestLog_SetSelection)=="function" then A(QuestLog_SetSelection,row.index)
        else A(SelectQuestLogEntry,row.index);A(QuestLog_Update);A(QuestLog_UpdateQuestDetails) end
        if data.watch and type(AddQuestWatch)=="function" and not Yes(A(IsQuestWatched,row.index)) then A(AddQuestWatch,row.index);A(QuestWatch_Update) end
    end
    return visible(QuestLogFrame)
end
function S.Perform(action)
    if not action then return end
    local k,d=action.kind,action.data or {}
    local h=S.hooks
    if k=="instance" or k=="mapInstance" then
        local r=S.Instance(d.instance)
        if r and h.openInstance then h.openInstance(r,d.mode,d.boss,d.panel,d.item,k=="mapInstance") end
        return
    elseif k=="tab" then
        if h.openTab then h.openTab(d.tab,d.expansion,d.class,d.spec,d.tier) end
        return
    elseif k=="quest" then
        if S.QuestAction then S.QuestAction(d) end
        return
    end
    if Yes(A(InCombatLockdown)) then
        S.Message("Try again out of combat.","Повторите действие вне боя.");return
    end
    local opened=false
    if k=="map" then opened=S.OpenWorldMap(d.zone,d.point,d.clearNPC)
    elseif k=="questlog" then opened=S.OpenQuestLog(d)
    elseif k=="achievement" then
        if not AchievementFrame then A(AchievementFrame_LoadUI); if not AchievementFrame then A(LoadAddOn,"Blizzard_AchievementUI") end end
        if not visible(AchievementFrame) then
            if type(ToggleAchievementFrame)=="function" then A(ToggleAchievementFrame)
            else showFrame(AchievementFrame) end
        end
        if d.id and visible(AchievementFrame) then A(AchievementFrame_SelectAchievement,d.id) end
        opened=visible(AchievementFrame)
    elseif k=="calendar" then
        if not CalendarFrame then A(LoadAddOn,"Blizzard_Calendar") end
        if not visible(CalendarFrame) then if type(ToggleCalendar)=="function" then A(ToggleCalendar) else showFrame(CalendarFrame) end end
        opened=visible(CalendarFrame)
    elseif k=="lfg" then
        if not visible(LFDParentFrame) then
            if type(ToggleLFDParentFrame)=="function" then A(ToggleLFDParentFrame) else showFrame(LFDParentFrame) end
        end
        opened=visible(LFDParentFrame)
        if opened and d.id and LFDQueueFrame and (not IsLFGDungeonJoinable or Yes(A(IsLFGDungeonJoinable,d.id))) then
            -- Select an available queue type, but never actually queue the player.
            if type(LFDQueueFrame_SetType)=="function" then A(LFDQueueFrame_SetType,d.id)
            elseif type(LFDQueueFrameTypeDropDownButton_OnClick)=="function" and LFDQueueFrameTypeDropDown then
                A(LFDQueueFrameTypeDropDownButton_OnClick,{value=d.id})
            end
        end
    elseif k=="pvp" then
        local parent=PVPParentFrame or PVPFrame
        if not visible(parent) then
            if type(TogglePVPFrame)=="function" then A(TogglePVPFrame) else showFrame(parent) end
        end
        opened=visible(PVPParentFrame or PVPFrame)
        if opened and d.tab then
            local tab=d.tab=="bg" and PVPParentFrameTab2 or PVPParentFrameTab1
            if tab and tab.Click and visible(tab) then A(tab.Click,tab) end
        end
    elseif k=="reputation" or k=="companions" then
        if type(ToggleCharacter)=="function" then
            local target=k=="reputation" and ReputationFrame or PetPaperDollFrame
            if not visible(target) then A(ToggleCharacter,k=="reputation" and "ReputationFrame" or "PetPaperDollFrame") end
            opened=visible(CharacterFrame) or visible(target)
        end
    end
    if opened then
        if h.hideGuide then h.hideGuide() end
    else
        S.Message("This window is not available in the current client.","Это окно недоступно в текущем клиенте.")
    end
end

-- Keep the recommendation data fresh without doing an expensive full scan
-- while the window is hidden. Quest dialog and completion events are always
-- tracked so visiting an NPC with the guide closed is sufficient.
local e=CreateFrame("Frame")
S.eventFrame=e
local events={
    "PLAYER_LOGIN","PLAYER_ENTERING_WORLD","PLAYER_LEVEL_UP","PLAYER_EQUIPMENT_CHANGED","BAG_UPDATE","BAG_UPDATE_DELAYED",
    "PLAYER_TALENT_UPDATE","ACTIVE_TALENT_GROUP_CHANGED","CHARACTER_POINTS_CHANGED","SKILL_LINES_CHANGED","UPDATE_FACTION",
    "CURRENCY_DISPLAY_UPDATE","CHAT_MSG_CURRENCY","ACHIEVEMENT_EARNED","CRITERIA_UPDATE","COMPANION_UPDATE","COMPANION_LEARNED",
    "COMPANION_UNLEARNED","UPDATE_INSTANCE_INFO","LFG_UPDATE_RANDOM_INFO","LFG_UPDATE","LFG_QUEUE_STATUS_UPDATE","LFG_LOCK_INFO_RECEIVED",
    "CALENDAR_UPDATE_EVENT_LIST","CALENDAR_UPDATE_PENDING_INVITES","QUEST_LOG_UPDATE","QUEST_QUERY_COMPLETE","QUEST_ACCEPTED","QUEST_TURNED_IN",
    "GOSSIP_SHOW","GOSSIP_CLOSED","QUEST_GREETING","QUEST_DETAIL","QUEST_PROGRESS","QUEST_COMPLETE","QUEST_FINISHED","CHAT_MSG_SYSTEM"
}
for _,event in ipairs(events) do pcall(e.RegisterEvent,e,event) end
e:SetScript("OnEvent",function(self,event,...)
    if event=="PLAYER_LOGIN" then
        S.DB()
        if S.InstallQuestHooks then S.InstallQuestHooks() end
    elseif event=="PLAYER_ENTERING_WORLD" then
        S.enteredWorld=true
        S.RequestLockouts()
        if not S.requestedCompleted then
            S.requestedCompleted=true
            A(QueryQuestsCompleted)
        end
    elseif event=="UPDATE_INSTANCE_INFO" then
        S.ReadLockouts()
    elseif event=="QUEST_QUERY_COMPLETE" then
        local out={}
        local ret=A(GetQuestsCompleted,out)
        S.completedQuests=type(ret)=="table" and ret or out
    end
    if S.QuestEvent then S.QuestEvent(event,...) end
    -- Ordinary chat messages do not require rebuilding cards.
    if event~="CHAT_MSG_SYSTEM" then S.MarkDirty() end
end)

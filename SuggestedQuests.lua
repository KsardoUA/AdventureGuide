-- Live quest integration for the original 3.3.5a gossip and quest frames.
-- Only an explicit click on a currently displayed NPC quest can accept it.
-- Cached observations never provide permission to select/accept a quest.
local AG=AdventureGuide
local S,D=AG.Suggested,AG.SuggestedData
local L,P,A,N,Yes=S.L,S.P,S.Call,S.Normalize,S.Yes
local floor,min=math.floor,math.min
local function pack(...) return {n=select("#",...),...} end
local function shown(f) return f and f.IsShown and f:IsShown() end
local groupsByID,groupByQuestID={},{}
for _,g in ipairs(D.questGroups) do
    groupsByID[g.id]=g
    for _,id in ipairs(g.ids or {}) do groupByQuestID[id]=g end
end
local function normalizeTitle(title) return N(title) end
local knownTargets={}
local weeklyAliases={
    [24579]={"Сартарион","Sartharion"},[24580]={"Ануб'Рекан","Ануб'Рехан","Anub'Rekhan"},
    [24581]={"Нот Чумной","Нот","Noth"},[24582]={"Разувий","Razuvious"},[24583]={"Лоскутик","Patchwerk"},
    [24584]={"Малигос","Malygos"},[24585]={"Левиафан","Flame Leviathan"},[24586]={"Острокрылая","Razorscale"},
    [24587]={"Игнис","Ignis"},[24588]={"XT-002","ХТ-002"},[24589]={"Джараксус","Jaraxxus"},[24590]={"Ребрад","Marrowgar"}
}
for id,target in pairs(D.questTargets) do if target[4] then knownTargets[N(target[4])]=id end end
local function npcID(guid)
    if type(guid)~="string" then return nil end
    if guid:match("^0x%x+") then
        local typecode=guid:sub(3,6):upper()
        -- 3.3.5 legacy GUID: F130 creature / F150 vehicle.
        if typecode=="F130" or typecode=="F150" then return tonumber(guid:sub(7,12),16) end
    else
        local kind,id=guid:match("^(%a+)%-[^%-]+%-[^%-]+%-[^%-]+%-[^%-]+%-(%d+)%-")
        if kind=="Creature" or kind=="Vehicle" then return tonumber(id) end
    end
end
local function CurrentNPC()
    local guid=A(UnitGUID,"npc")
    local name=A(UnitName,"npc")
    if not guid or not name then
        guid=A(UnitGUID,"target");name=A(UnitName,"target")
    end
    if not guid and not name then return nil end
    if guid and not npcID(guid) then return nil end
    return {guid=guid,id=npcID(guid),name=name,key=tostring(npcID(guid) or N(name)),
        zone=A(GetRealZoneText),subzone=A(GetSubZoneText)}
end
local function SameNPC(a,b)
    if not a or not b then return false end
    if a.guid and b.guid then return a.guid==b.guid end
    if a.id and b.id then return a.id==b.id end
    return a.name and b.name and N(a.name)==N(b.name)
end
local function zoneMatch(text,zone)
    local names=D.zones[zone] or {}
    return N(text)~="" and (N(text)==N(names[1]) or N(text)==N(names[2]))
end
local function groupsAt(npc)
    local out={}
    if not npc then return out end
    for _,g in ipairs(D.questGroups) do
        local found,exact
        for _,n in ipairs(g.npcs or {}) do
            if (n.id and npc.id==n.id) or (not npc.id or not n.id or zoneMatch(npc.zone,n.zone)) and npc.name and
                (N(npc.name)==N(n.name[1]) or N(npc.name)==N(n.name[2])) then found=n;exact=true;break end
        end
        if not found and g.multi then
            for _,sub in ipairs(g.subzones or {}) do
                if N(npc.subzone)~="" and N(npc.subzone)==N(sub) then found={zone=g.zone or (g.npcs[1] and g.npcs[1].zone)};break end
            end
            for _,zone in ipairs(g.zones or {}) do if zoneMatch(npc.zone,zone) then found={zone=zone};break end end
            if not found and g.instance then
                local name=A(GetInstanceInfo);local r=S.Instance(g.instance)
                if r and name and (N(name)==N(r.name) or N(name)==N(r.nameRU)) then found={} end
            end
        end
        if found then out[#out+1]={group=g,location=found,exact=exact} end
    end
    return out
end

local function KnownQuestID(title)
    local key=N(title)
    local learned=S.DB().questIDs[key]
    if type(learned)=="number" then return learned end
    if knownTargets[key] then return knownTargets[key] end
    -- Match weekly quests by their localized encounter name. Do not assume
    -- rotation based on date, and do not match unrelated quest titles.
    if key:find("mustdie",1,true) or key:find("долженумереть",1,true) or key:find("должнаумереть",1,true) then
        for id,aliases in pairs(weeklyAliases) do
            for _,alias in ipairs(aliases) do if key:find(N(alias),1,true) then return id end end
        end
        for id,target in pairs(D.questTargets) do
            if id>=24579 and id<=24590 then
                local boss=S.Boss(target[1],target[2])
                if boss then
                    local n1,n2=N(boss.name),N(boss.nameRU)
                    if (n1~="" and key:find(n1,1,true)) or (n2~="" and key:find(n2,1,true)) then return id end
                end
            end
        end
    end
end
local function groupFromTitle(title)
    local id=KnownQuestID(title)
    return id and groupByQuestID[id],id
end
local function selectGroup(candidates,entry,allowUnknown)
    local id=entry.id or KnownQuestID(entry.title)
    local known=id and groupByQuestID[id]
    if known then for _,c in ipairs(candidates) do if c.group==known then return c end end end
    local daily=entry.daily
    if #candidates>1 then
        local normalized=N(entry.title)
        local dungeonDaily=daily or normalized:find("proofofdemise",1,true) or normalized:find("доказательствосмерти",1,true)
        for _,c in ipairs(candidates) do
            if c.group.id=="landalock_daily" and dungeonDaily then return c end
        end
        for _,c in ipairs(candidates) do
            if c.group.id=="weekly_raid" then return c end
        end
    end
    for _,c in ipairs(candidates) do
        if (not c.group.multi and c.exact) or (daily and c.group.freq=="daily") or
           (entry.repeatable and c.group.freq=="weekly") or (allowUnknown and c.exact) then return c end
    end
end

function S.ReadQuestLog()
    if not GetQuestLogTitle or not GetNumQuestLogEntries then return end
    local log,byTitle={},{}
    local entries=A(GetNumQuestLogEntries)
    local collapsed=false
    for i=1,min(tonumber(entries) or 0,250) do
        -- 3.3.5: title, level, questTag, suggestedGroup, isHeader,
        -- isCollapsed, isComplete, isDaily, questID. GetQuestLink as backup.
        local title,level,tag,_,header,isCollapsed,complete,isDaily,id=A(GetQuestLogTitle,i)
        if title and Yes(header) then
            if Yes(isCollapsed) then collapsed=true end
        elseif title and title~="" then
            id=S.QuestID(A(GetQuestLink,i)) or (type(id)=="number" and id>1 and id) or KnownQuestID(title)
            local row={id=id,title=title,index=i,level=level,tag=tag,complete=Yes(complete),failed=complete==-1,daily=Yes(isDaily),objectives={}}
            for j=1,min(tonumber(A(GetNumQuestLeaderBoards,i)) or 0,20) do
                local text,_,done=A(GetQuestLogLeaderBoard,j,i)
                if text and text~="" then row.objectives[#row.objectives+1]=text end
            end
            if id then log[id]=row end
            byTitle[N(title)]=row
        end
    end
    S.questLog=log;S.questByTitle=byTitle;S.logCollapsed=collapsed;S.logRead=true
end
local function LogRow(entry)
    return (entry.id and S.questLog[entry.id]) or (S.questByTitle and S.questByTitle[N(entry.title)])
end
local function keyFor(entry)
    return entry.id and tostring(entry.id) or N(entry.title)
end
local function RewardKey(group,entry) return group.id..":"..keyFor(entry) end
local function CleanEntry(entry,npc,location)
    local n={title=entry.title,id=entry.id,complete=entry.complete,daily=entry.daily,repeatable=entry.repeatable,
        objective=entry.objective,available=entry.available,npcName=npc and npc.name,npcKey=npc and npc.key,
        zone=location and location.zone,loc=location and P(location.loc),point=npc and npc.point}
    local db=S.DB()
    if n.id then
        db.questIDs[N(n.title)]=n.id
        if entry.group then db.questOwners[tostring(n.id)]=entry.group.id end
    end
    if entry.group then db.questOwners[N(n.title)]=entry.group.id end
    return n
end
local function MarkTurnIn(group,entry)
    if not group or not entry or not entry.title then return end
    local db=S.DB();local done=db.turnedIn[group.id] or {};db.turnedIn[group.id]=done
    local expires=S.Expiry(group.freq)
    done[keyFor(entry)]=expires
    done[N(entry.title)]=expires
    if not group.multi then done.__all=expires end
    -- Remove the actual completed quest from recent observations.
    for _,observation in pairs(db.observed[group.id] or {}) do
        for i=#(observation.entries or {}),1,-1 do
            local q=observation.entries[i]
            if (entry.id and q.id==entry.id) or N(q.title)==N(entry.title) then table.remove(observation.entries,i) end
        end
    end
    S.MarkDirty()
end
local function HasTurnedIn(group,entry)
    local done=S.DB().turnedIn[group.id] or {};local now=S.Now()
    if not group.multi and (done.__all or 0)>now then return true end
    return entry and ((done[keyFor(entry)] or 0)>now or (done[N(entry.title)] or 0)>now) or false
end
local function storeAvailable(group,entry)
    -- A fresh server-authorized offer overrides any locally remembered reset.
    local tab=S.DB().turnedIn[group.id]
    if tab and entry.available then
        tab.__all=nil;tab[keyFor(entry)]=nil;tab[N(entry.title)]=nil
    end
end
local function saveObservation(live)
    local db=S.DB()
    for _,candidate in ipairs(live.candidates) do
        local group=candidate.group;local items={}
        for _,entry in ipairs(live.entries) do
            if entry.group==group then
                storeAvailable(group,entry)
                items[#items+1]=CleanEntry(entry,live.npc,candidate.location)
            end
        end
        -- A visit to a known NPC with no quests is meaningful, but a
        -- random NPC in a large zone is not evidence of no available quests.
        if candidate.exact or #items>0 then
            db.observed[group.id]=db.observed[group.id] or {}
            db.observed[group.id][live.npc.key]={expires=S.Expiry(group.freq),entries=items}
        end
    end
end
local function ListEntries(stage,candidates)
    local entries={}
    local function add(title,index,available,daily,repeatable,completed)
        if type(title)~="string" or title=="" then return end
        local id=KnownQuestID(title)
        local row=LogRow({title=title,id=id})
        id=(row and row.id) or id
        local entry={title=title,index=index,available=available,id=id,daily=daily or (row and row.daily),
            repeatable=repeatable or (row and row.daily),complete=completed or (row and row.complete)}
        local match=selectGroup(candidates,entry,stage=="greeting" or not available)
        if match then
            entry.group=match.group;entry.location=match.location;entries[#entries+1]=entry
        end
    end
    if stage=="gossip" then
        local n=tonumber(A(GetNumGossipAvailableQuests)) or 0
        local all=pack(A(GetGossipAvailableQuests))
        local stride=n>0 and floor(all.n/n) or 0
        if stride>=4 then
            for i=1,min(n,100) do
                local k=(i-1)*stride
                add(all[k+1],i,true,Yes(all[k+4]),Yes(all[k+5]))
            end
        end
        local active=tonumber(A(GetNumGossipActiveQuests)) or 0
        local rows=pack(A(GetGossipActiveQuests));local s=active>0 and floor(rows.n/active) or 0
        if s>=4 then
            for i=1,min(active,100) do
                local k=(i-1)*s;add(rows[k+1],i,false,nil,nil,Yes(rows[k+4]))
            end
        end
    elseif stage=="greeting" then
        for i=1,min(tonumber(A(GetNumAvailableQuests)) or 0,100) do
            local title=A(GetAvailableTitle,i)
            -- 3.3.5 greeting title provides the actual available list.
            local _,daily,repeatable=A(GetAvailableQuestInfo,i)
            add(title,i,true,Yes(daily),Yes(repeatable))
        end
        for i=1,min(tonumber(A(GetNumActiveQuests)) or 0,100) do add(A(GetActiveTitle,i),i,false) end
    end
    return entries
end
local function CaptureRewards(group,entry)
    local rewards={}
    local count=tonumber(A(GetNumQuestRewards))
    local choices=tonumber(A(GetNumQuestChoices))
    local function items(n,getter,kind,linkType)
        if not n then return end
        for i=1,min(n,30) do
            local name,texture,qty=A(getter,i)
            local id=S.ItemID(A(GetQuestItemLink,linkType,i))
            if name or id then
                rewards[#rewards+1]={item=id,text=not id and name or nil,icon=texture,count=tonumber(qty),kind=kind}
            end
        end
    end
    items(count,GetQuestRewardInfo,"guaranteed","reward")
    items(choices,GetQuestChoiceInfo,"choice","choice")
    local money=A(GetRewardMoney)
    if type(money)=="number" and money>0 then rewards[#rewards+1]={text=L("Gold: ","Золото: ")..S.Money(money),kind="guaranteed"} end
    local xp=A(GetRewardXP)
    if type(xp)=="number" and xp>0 then rewards[#rewards+1]={text=L("Experience: ","Опыт: ")..xp,kind="guaranteed"} end
    -- Save only a real inspected quest frame. Unknown/cold data uses reference hints.
    if #rewards>0 then S.DB().questRewards[RewardKey(group,entry)]={rewards=rewards,expires=S.Expiry(group.freq)} end
    return rewards
end
local live,pendingAccept,turninAttempt,rewardContext
local function IsDialogLive()
    if not live then return false end
    if live.stage=="gossip" and not shown(GossipFrame) then return false end
    if live.stage~="gossip" and not shown(QuestFrame) then return false end
    return SameNPC(live.npc,CurrentNPC())
end
local function sameEntry(a,b)
    if not a or not b then return false end
    if a.title and b.title and a.title~="" and b.title~="" then return N(a.title)==N(b.title) end
    return a.id and b.id and a.id==b.id
end
local function findLive(group,entry,wanted)
    if not IsDialogLive() then return nil end
    for _,q in ipairs(live.entries or {}) do
        if q.group==group and (not entry or sameEntry(q,entry)) and (wanted==nil or q.available==wanted) then return q end
    end
end
local function openLiveList(stage)
    S.ReadQuestLog()
    local npc=CurrentNPC()
    local candidates=groupsAt(npc)
    if #candidates==0 then live=nil;return end
    npc.point=S.ReadNPCPosition(candidates[1].location.zone)
    live={stage=stage,npc=npc,candidates=candidates,entries=ListEntries(stage,candidates)}
    saveObservation(live)
end
local function DialogEntry(stage)
    local npc=CurrentNPC()
    local candidates=groupsAt(npc)
    -- Some clients send the detail event before the gossip frame has closed.
    if #candidates==0 and live and SameNPC(npc,live.npc) then candidates=live.candidates end
    local title=A(GetTitleText)
    if not title or title=="" then return end
    local id=tonumber(A(GetQuestID))
    if not id or id<=0 then id=KnownQuestID(title) end
    local entry={title=title,id=id,available=stage=="detail",complete=stage=="reward" or Yes(A(IsQuestCompletable)),daily=Yes(A(QuestIsDaily)),
        objective=A(GetObjectiveText)}
    local row=LogRow(entry);if row then entry.id=entry.id or row.id;entry.daily=entry.daily or row.daily end
    local match
    if pendingAccept and SameNPC(npc,pendingAccept.npc) and sameEntry(pendingAccept.entry,entry) then
        match={group=pendingAccept.entry.group,location=pendingAccept.entry.location,exact=true}
    end
    if not match and live and SameNPC(npc,live.npc) then
        for _,q in ipairs(live.entries or {}) do
            if sameEntry(q,entry) then match={group=q.group,location=q.location,exact=true};entry.daily=entry.daily or q.daily;break end
        end
    end
    match=match or selectGroup(candidates,entry,true)
    if not match then return nil end
    entry.group,entry.location=match.group,match.location
    if entry.id then S.DB().questIDs[N(entry.title)]=entry.id end
    local db=S.DB();db.observed[entry.group.id]=db.observed[entry.group.id] or {}
    local old=db.observed[entry.group.id][npc.key]
    if npc then npc.point=S.ReadNPCPosition(match.location.zone) end
    local record=CleanEntry(entry,npc,match.location)
    if not old or old.expires<=S.Now() then old={expires=S.Expiry(entry.group.freq),entries={}} end
    local added=false
    for i,q in ipairs(old.entries) do if sameEntry(q,entry) then old.entries[i]=record;added=true;break end end
    if not added then old.entries[#old.entries+1]=record end
    db.observed[entry.group.id][npc.key]=old
    storeAvailable(entry.group,entry)
    live={stage=stage,npc=npc,candidates=candidates,entries={entry}}
    if stage=="detail" or stage=="reward" then CaptureRewards(entry.group,entry) end
    if stage=="reward" then rewardContext={entry=entry,group=entry.group,npc=npc,at=S.Now(),hadLog=LogRow(entry)~=nil} end
    return entry
end
local function ConfirmTurnIn()
    if not turninAttempt then return end
    if S.Now()-turninAttempt.at>15 then turninAttempt=nil;return end
    if turninAttempt.hadLog and S.logRead and not S.logCollapsed and not LogRow(turninAttempt.entry) then
        MarkTurnIn(turninAttempt.group,turninAttempt.entry);turninAttempt=nil
    end
end
function S.InstallQuestHooks()
    if S.questHookInstalled or type(hooksecurefunc)~="function" or type(GetQuestReward)~="function" then return end
    local ok=pcall(hooksecurefunc,"GetQuestReward",function()
        -- This hook observes the player's/native frame's reward button; it
        -- never chooses a reward. Only mark a turn-in after log removal.
        local context=rewardContext
        if context and (live and live.stage=="reward" and sameEntry(live.entries[1],context.entry) or context.finishedAt and S.Now()-context.finishedAt<=3) then
            turninAttempt={group=context.group,entry=context.entry,at=S.Now(),hadLog=context.hadLog}
            S.ReadQuestLog();ConfirmTurnIn()
        end
    end)
    if ok then S.questHookInstalled=true end
end
function S.QuestEvent(event,...)
    if event=="PLAYER_ENTERING_WORLD" or event=="QUEST_LOG_UPDATE" then
        S.ReadQuestLog();ConfirmTurnIn()
    elseif event=="GOSSIP_SHOW" then
        pendingAccept=nil;openLiveList("gossip")
    elseif event=="QUEST_GREETING" then
        pendingAccept=nil;openLiveList("greeting")
    elseif event=="QUEST_DETAIL" or event=="QUEST_PROGRESS" or event=="QUEST_COMPLETE" then
        local stage=event=="QUEST_DETAIL" and "detail" or event=="QUEST_PROGRESS" and "progress" or "reward"
        rewardContext=nil
        local q=DialogEntry(stage)
        if not q then live=nil end
        if stage=="detail" and pendingAccept then
            local pending=pendingAccept;pendingAccept=nil
            if q and pending.expires>=S.Now() and q.group==pending.entry.group and sameEntry(q,pending.entry)
                and live and SameNPC(pending.npc,live.npc) and not Yes(A(InCombatLockdown)) and type(AcceptQuest)=="function" then
                -- Triggered only by the immediately preceding explicit card
                -- click. If the server refuses, the detail remains available.
                A(AcceptQuest)
            end
        elseif stage~="detail" then pendingAccept=nil end
    elseif event=="GOSSIP_CLOSED" then
        if live and live.stage=="gossip" then live=nil end
        -- The client's GOSSIP_CLOSED can precede a pending QUEST_DETAIL.
    elseif event=="QUEST_FINISHED" then
        if rewardContext then rewardContext.finishedAt=S.Now() end
        live=nil;pendingAccept=nil;S.ReadQuestLog();ConfirmTurnIn()
    elseif event=="QUEST_ACCEPTED" then
        S.ReadQuestLog();pendingAccept=nil
    elseif event=="QUEST_TURNED_IN" then
        local id=tonumber(...)
        local q=id and S.questLog[id]
        local context=rewardContext
        local g=id and groupByQuestID[id]
        if context and id and context.entry.id==id then MarkTurnIn(context.group,context.entry)
        elseif q and g then MarkTurnIn(g,q)
        elseif turninAttempt and id and turninAttempt.entry.id==id then MarkTurnIn(turninAttempt.group,turninAttempt.entry) end
        turninAttempt=nil;rewardContext=nil;S.ReadQuestLog()
    elseif event=="CHAT_MSG_SYSTEM" then
        local message=...
        local context=rewardContext
        if context and type(ERR_QUEST_COMPLETE_S)=="string" and S.Now()-context.at<60 then
            local ok,text=pcall(string.format,ERR_QUEST_COMPLETE_S,context.entry.title)
            if ok and text==message then MarkTurnIn(context.group,context.entry);turninAttempt=nil;rewardContext=nil end
        end
    end
end

local function PrimaryNPC(group,faction)
    for _,npc in ipairs(group.npcs or {}) do if not npc.faction or npc.faction==faction then return npc end end
end
local function QuestSource(group,entry,faction)
    if not entry or not (entry.npcName or entry.npcKey) then return PrimaryNPC(group,faction) end
    for _,npc in ipairs(group.npcs) do
        if not npc.faction or npc.faction==faction then
            if (npc.id and npc.id==tonumber(entry.npcKey)) or
               (entry.npcName and (N(entry.npcName)==N(npc.name[1]) or N(entry.npcName)==N(npc.name[2]))) then
                return npc
            end
        end
    end
end
local function findAction(group,entry,npc,zone)
    if not zone then return end
    local point=entry and entry.point
    local name=npc and P(npc.name) or (entry and entry.npcName)
    if type(point)=="table" and point.zone==zone and S.ValidPoint(point.x,point.y) then
        point={x=point.x,y=point.y,floor=point.floor,name=name or P(group.title)}
    elseif npc and npc.zone==zone and S.ValidPoint(npc.x,npc.y) then
        point={x=npc.x,y=npc.y,name=name,camp=npc.camp}
    else
        point=nil
    end
    local label=point and L("Find NPC","Найти НПС") or L("Show area","Показать область")
    return S.Action("map",label,{zone=zone,point=point,clearNPC=not point})
end
local function TargetFor(group,entry)
    local id=entry and (entry.id or KnownQuestID(entry.title))
    local target=id and D.questTargets[id]
    if target then return S.Instance(target[1]),target[2] and S.Boss(target[1],target[2]),target[3] end
    if group.instance then return S.Instance(group.instance),nil,"10N" end
    if entry and (group.id=="timear" or group.id=="landalock_daily" or group.id=="weekly_raid") then
        local title=N(entry.title)
        if group.id=="timear" then
            for key,terms in pairs({OC={"centrifuge","центрифуг"},COS={"infiniteagents","агент","бесконечност"},
                HOL={"titaniumvanguards","титанов"},UP={"ymirjarberserkers","имирьяр"}}) do
                for _,word in ipairs(terms) do if title:find(N(word),1,true) then return S.Instance(key),nil,"5N" end end
            end
        else
            local instances=group.id=="weekly_raid" and AG.raids or AG.dungeons
            for _,r in ipairs(instances) do if r.expansion=="WOTLK" then
                for _,b in ipairs(r.bosses or {}) do
                    local a,c=N(b.name),N(b.nameRU)
                    if b.npc and b.npc>0 and ((#a>=5 and title:find(a,1,true)) or (#c>=8 and title:find(c,1,true))) then
                        return r,b,group.id=="weekly_raid" and "10N" or "5H"
                    end
                end
            end end
        end
    end
end
local readingLogRewards=false
local function LogRewards(group,entry,active)
    if readingLogRewards or not active or not active.index or type(GetQuestLogSelection)~="function"
       or type(SelectQuestLogEntry)~="function" or type(GetNumQuestLogRewards)~="function" then return nil end
    local old=A(GetQuestLogSelection)
    if type(old)~="number" or old<=0 then return nil end
    readingLogRewards=true
    if old~=active.index then A(SelectQuestLogEntry,active.index) end
    local rewards={};local verified=true
    local function items(count,getter,kind,linkType)
        if type(count)~="number" then verified=false;return end
        for i=1,min(count,30) do
            local name,texture,qty,_,_,item=A(getter,i)
            local id=S.ItemID(A(GetQuestLogItemLink,linkType,i)) or (type(item)=="number" and item>0 and item or nil)
            if name or id then rewards[#rewards+1]={item=id,text=not id and name or nil,icon=texture,count=tonumber(qty),kind=kind}
            else verified=false end
        end
    end
    local selected=A(GetQuestLogSelection)
    if selected==active.index then
        items(A(GetNumQuestLogRewards),GetQuestLogRewardInfo,"guaranteed","reward")
        items(A(GetNumQuestLogChoices),GetQuestLogChoiceInfo,"choice","choice")
        local money=A(GetQuestLogRewardMoney)
        if type(money)=="number" and money>0 then rewards[#rewards+1]={text=L("Gold: ","Золото: ")..S.Money(money),kind="guaranteed"} end
        local xp=A(GetQuestLogRewardXP)
        if type(xp)=="number" and xp>0 then rewards[#rewards+1]={text=L("Experience: ","Опыт: ")..xp,kind="guaranteed"} end
    else verified=false end
    if old~=active.index then A(SelectQuestLogEntry,old) end
    readingLogRewards=false
    if verified and #rewards>0 then
        S.DB().questRewards[RewardKey(group,entry)]={rewards=rewards,expires=S.Expiry(group.freq)}
        return rewards
    end
end
local function QuestRewards(group,entry,active)
    if entry then
        local cache=S.DB().questRewards[RewardKey(group,entry)]
        if cache and cache.expires>S.Now() and #cache.rewards>0 then return cache.rewards end
        local alias=S.DB().questRewards[group.id..":"..N(entry.title)]
        if alias and alias.expires>S.Now() and #alias.rewards>0 then return alias.rewards end
        if active then
            local actual=LogRewards(group,entry,active)
            if actual then return actual end
        end
    end
    local rewards={}
    for _,hint in ipairs(group.hints or {}) do
        rewards[#rewards+1]={item=hint.item,count=hint.count,text=hint.text and P(hint.text),kind="reference",note=hint.note and P(hint.note)}
    end
    if #rewards>0 then rewards[#rewards+1]={text=L("Reference reward until the current NPC dialog is inspected.","Справочная награда до просмотра текущего задания у NPC."),kind="info"} end
    if entry and active and #active.objectives>0 then
        local copy={}
        for _,r in ipairs(rewards) do copy[#copy+1]=r end
        for _,obj in ipairs(active.objectives) do copy[#copy+1]={text=obj,kind="progress"} end
        return copy
    end
    return rewards
end
local function Eligible(group,p)
    if p.level<group.level then return false end
    if group.skill and (p.skills[group.skill] or 0)<(group.skillMin or 1) then return false end
    if group.rep then
        local rep=p.rep[group.rep]
        if rep and rep.standing>=8 and group.id~="oracles" then return false end
        if (group.id=="oracles" or group.id=="frenzyheart") and not (rep and rep.standing>=4) then return false end
    end
    return true
end
local function QuestCard(cards,group,entry,p,observed)
    local default=QuestSource(group,entry,p.faction)
    local source=default and P(default.name)
    local zone=(entry and entry.zone) or (default and default.zone) or group.zone or (group.zones and group.zones[1])
    if entry and entry.npcName then source=entry.npcName end
    source=source or P(group.title)
    local loc=(entry and entry.loc) or (default and P(default.loc))
    local active=entry and LogRow(entry)
    if not active and HasTurnedIn(group,entry) then return end
    local current=entry and findLive(group,entry)
    local desc,status,action
    local r,b,mode=TargetFor(group,entry)
    local mapZone=entry and entry.id and D.fishingQuestLocations[entry.id]
    if active then
        local complete=active.complete or (current and current.complete)
        desc=#active.objectives>0 and table.concat(active.objectives,"; ") or (entry.objective and entry.objective~="" and entry.objective) or P(group.desc)
        status=active.failed and L("Quest failed","Задание провалено") or complete and L("Ready to turn in","Готово к сдаче") or L("Quest accepted","Задание принято")
        action=S.Action("quest",complete and current and L("Turn in","Сдать задание") or L("Track quest","Отслеживать"),{group=group.id,entry=entry,zone=zone})
    elseif entry then
        desc=entry.objective and entry.objective~="" and entry.objective
            or (r and (b and L("Defeat ","Победите ")..AG.Locale.Name(b)..L(" in "," в ")..AG.Locale.Name(r) or L("Complete the assignment in ","Выполните задание в ")..AG.Locale.Name(r))
                or (mapZone and L("Fishing location: ","Место рыбной ловли: ")..P(D.zones[mapZone])) or P(group.desc))
        status=current and current.available and L("Available from the NPC","Доступно у NPC") or L("Observed at the last NPC visit","Квест при последнем посещении")
        action=current and current.available and S.Action("quest",L("Accept quest","Принять задание"),{group=group.id,entry=entry,zone=zone})
            or findAction(group,entry,default,zone) or (group.instance and S.OpenInstanceAction(S.Instance(group.instance)))
    else
        desc=P(group.desc);status=L("Visit the NPC to check availability","Проверьте доступность у NPC")
        action=group.instance and S.OpenInstanceAction(S.Instance(group.instance))
            or findAction(group,nil,default,zone)
    end
    local title=entry and entry.title or P(group.title)
    local rewards=QuestRewards(group,entry,active)
    if loc then status=status.." • "..source.." ("..loc..")" else status=status.." • "..source end
    local secondary=r and S.OpenInstanceAction(r,mode,b,"OVERVIEW",nil,L("Open guide","Путеводитель"))
        or (mapZone and S.Action("map",L("Fishing map","Место ловли"),{zone=mapZone}))
    S.Add(cards,{id="quest:"..group.id..(entry and ":"..keyFor(entry) or ""),tags=group.tags,priority=group.priority+(active and 14 or current and 20 or 0),
        today=true,title=title,desc=desc,icon="Interface\\Icons\\"..group.icon,status=status,reward=rewards,
        action=action,secondary=secondary})
end
function S.AddQuests(cards,p)
    if not S.logRead then S.ReadQuestLog() end
    local db=S.DB();local now=S.Now()
    for _,group in ipairs(D.questGroups) do
        if Eligible(group,p) then
            local entries,byTitle={},{}
            local function add(e)
                if not e or not e.title then return end
                local k=N(e.title)
                if not byTitle[k] then byTitle[k]=e;entries[#entries+1]=e
                else
                    local old=byTitle[k]
                    if e.id and not old.id then old.id=e.id end
                    if e.objective and not old.objective then old.objective=e.objective end
                    if e.npcName and not old.npcName then
                        old.npcName=e.npcName;old.npcKey=e.npcKey;old.zone=e.zone;old.loc=e.loc;old.point=e.point
                    end
                end
            end
            -- Active quests always outrank observations or local reset records.
            for _,row in pairs(S.questByTitle or {}) do
                if db.questOwners[tostring(row.id or "")]==group.id or db.questOwners[N(row.title)]==group.id then
                    add({title=row.title,id=row.id})
                end
            end
            for _,id in ipairs(group.ids or {}) do
                local row=S.questLog[id]
                if row then add({title=row.title,id=id}) end
            end
            if live and IsDialogLive() then
                for _,entry in ipairs(live.entries) do if entry.group==group then add(CleanEntry(entry,live.npc,entry.location)) end end
            end
            local seen=false
            for key,obs in pairs(db.observed[group.id] or {}) do
                if obs.expires and obs.expires>now then
                    seen=true
                    for _,entry in ipairs(obs.entries or {}) do
                        if entry.available or LogRow(entry) then add(entry) end
                    end
                else db.observed[group.id][key]=nil end
            end
            local n=0
            for _,entry in ipairs(entries) do
                if LogRow(entry) or not HasTurnedIn(group,entry) then
                    QuestCard(cards,group,entry,p,seen);n=n+1
                    if n>=20 then break end
                end
            end
            if n==0 and not HasTurnedIn(group) and not seen then QuestCard(cards,group,nil,p,false) end
        end
    end
end
function S.QuestAction(data)
    local group=groupsByID[data.group]
    if not group then return end
    local e=data.entry
    if Yes(A(InCombatLockdown)) then S.Message("Try again out of combat.","Повторите действие вне боя.");return end
    S.ReadQuestLog()
    local row=e and LogRow(e)
    local q=e and findLive(group,e)
    if row and not row.complete and not (q and q.complete) then
        S.Perform(S.Action("questlog",L("Track quest","Отслеживать"),{id=row.id,title=row.title,watch=true}))
        return
    end
    if q and IsDialogLive() then
        if live.stage=="detail" and q.available then
            local title=A(GetTitleText);local id=tonumber(A(GetQuestID))
            if sameEntry(q,{title=title,id=id}) and type(AcceptQuest)=="function" then
                A(AcceptQuest);S.MarkDirty();return
            end
        elseif (live.stage=="gossip" or live.stage=="greeting") then
            -- Read the list again, verify identity and current index, then select.
            local current=ListEntries(live.stage,live.candidates)
            for _,candidate in ipairs(current) do
                if candidate.group==group and sameEntry(candidate,q) and candidate.available==q.available then
                    local fn
                    if live.stage=="gossip" then fn=candidate.available and SelectGossipAvailableQuest or SelectGossipActiveQuest
                    else fn=candidate.available and SelectAvailableQuest or SelectActiveQuest end
                    if candidate.available then pendingAccept={entry=candidate,npc=live.npc,expires=S.Now()+5} end
                    if type(fn)=="function" then
                        A(fn,candidate.index)
                        if not candidate.available and S.hooks.hideGuide then S.hooks.hideGuide() end
                        S.MarkDirty();return
                    end
                    pendingAccept=nil;break
                end
            end
        elseif live.stage=="progress" and q.complete then
            A(CompleteQuest)
            if S.hooks.hideGuide then S.hooks.hideGuide() end
            return
        elseif live.stage=="reward" then
            -- Leave the final reward choice/turn-in to the game's dialog.
            if S.hooks.hideGuide then S.hooks.hideGuide() end
            return
        end
    end
    if row then
        S.Perform(S.Action("questlog",L("Track quest","Отслеживать"),{id=row.id,title=row.title,watch=true}))
        return
    end
    local default=QuestSource(group,e,A(UnitFactionGroup,"player"))
    local route=findAction(group,e,default,data.zone or (default and default.zone) or group.zone)
    if route then
        S.Perform(route)
    elseif group.instance then S.Perform(S.OpenInstanceAction(S.Instance(group.instance)))
    else S.Message("Visit the relevant quest giver first.","Сначала посетите соответствующего NPC.") end
end

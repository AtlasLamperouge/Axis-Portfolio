-- AXIS / KAEL'ITH — ROBLOX STUDIO LUAU PORTFOLIO
-- Place this LocalScript in StarterPlayer > StarterPlayerScripts.
-- Recreates the reference portfolio as a native Roblox ScreenGui.
-- Lua/Luau cannot run a normal web page inside a browser: use index.html for the actual website.
-- IMPORTANT: Replace the image IDs below with assets you uploaded to Roblox.

local Players = game:GetService('Players')
local TweenService = game:GetService('TweenService')
local RunService = game:GetService('RunService')
local Camera = workspace.CurrentCamera
local PlayerGui = Players.LocalPlayer:WaitForChild('PlayerGui')

local ASSETS = {
    PFP = 0, -- Upload assets/pfp-reference.png
    NATIONS = 0, -- Upload assets/nations-cover.jpg
    MEDIEVAL = 0, -- Upload assets/medieval-cover.jpg
    SCP = 0, -- Upload assets/scp-cover.jpg
    DYNMIC = 0, -- Upload assets/dynmic-cover.jpg
}

local Colors = {
    Background = Color3.fromRGB(8,13,19), Panel = Color3.fromRGB(11,18,26),
    Border = Color3.fromRGB(35,48,63), Text = Color3.fromRGB(243,246,251),
    Muted = Color3.fromRGB(156,176,200), Dim = Color3.fromRGB(114,139,166),
    Accent = Color3.fromRGB(121,180,242), Green = Color3.fromRGB(69,206,154),
    Gold = Color3.fromRGB(234,191,78), White = Color3.fromRGB(241,246,251),
}
local FONT = Enum.Font.Gotham
local MEDIUM = Enum.Font.GothamMedium
local BOLD = Enum.Font.GothamBold
local former = {
    {'Site Aether','General Manager'}, {'Site-99','Senior Game Moderator'},
    {'Site-92','Head of Moderators'}, {'Site-Noctum','Game Moderator'},
    {'Site-749','Head Moderator'}, {'Site-416','Game Moderator'},
    {'The Backrooms','Head Staff'}, {'Site-71','Discord Moderator'},
    {'SCO Research Facility','Senior Game Moderator'}, {'Site-Overlord','General Manager'},
    {'Site-29','O5-2 and General Rule Regulatory Board Manager'},
    {'Site-35','Head Moderator and former Head Chairman of Ethics'},
    {'Site-Polimer','Former Activity and Community General Manager'},
    {'Site-457','Community Manager'}, {'Site-Phantom','Co-Owner'},
    {'Site-Arcadia','Moderation Executive Member'}, {'Site-Nexus','Admin Manager'},
}
local factions = {
    {'Agents of Chaos','Faction Owner','700+','2025–2026'},
    {'Union of Order Legion','Faction Founder','200+','2024–2026'},
    {'World Peace Control Organization','High Command','500+','2025–2026'},
    {'Epsilon-11 "Nine-Tailed Fox"','High Command','300+','2024–2025'},
}
local links = {
    nations = 'https://www.roblox.com/communities/8895838/Nations-Roleplay-Community#!/about',
    medieval = 'https://www.roblox.com/games/10853515606/MEDIEVAL-STRATEGY',
    scp = 'https://www.roblox.com/games/5041144419/SCP-Roleplay',
    dynmic = 'https://www.roblox.com/communities/7857550/DYN-MIC-STUDIOS',
    discord = 'https://discord.gg/awQw9FfMS',
}

local existing = PlayerGui:FindFirstChild('AxisPortfolioGui')
if existing then existing:Destroy() end
local gui = Instance.new('ScreenGui')
gui.Name = 'AxisPortfolioGui'; gui.IgnoreGuiInset = true; gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; gui.Parent = PlayerGui

local function new(kind, parent, properties)
    local o = Instance.new(kind)
    for k,v in pairs(properties or {}) do o[k] = v end
    o.Parent = parent; return o
end
local function rounded(o, radius)
    new('UICorner',o,{CornerRadius=UDim.new(0,radius or 8)})
end
local function border(o,col)
    new('UIStroke',o,{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=col or Colors.Border,Thickness=1})
end
local function panel(parent,x,y,w,h,color,corner,outline)
    local o = new('Frame',parent,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundColor3=color or Colors.Panel,BorderSizePixel=0})
    if corner and corner>0 then rounded(o,corner) end
    if outline then border(o) end
    return o
end
local function label(parent,str,x,y,w,h,size,col,font,align,wrapped)
    return new('TextLabel',parent,{
        Text=str,Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),
        TextColor3=col or Colors.Text,TextSize=size or 13,Font=font or FONT,
        TextXAlignment=align or Enum.TextXAlignment.Left,
        TextYAlignment=Enum.TextYAlignment.Center,TextWrapped=wrapped or false,
        BackgroundTransparency=1,BorderSizePixel=0,
    })
end
local function button(parent,str,x,y,w,h,callback,filled)
    local o = new('TextButton',parent,{
        Text=str,Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),
        TextColor3=filled and Colors.Background or Colors.Text,TextSize=13,Font=MEDIUM,
        BackgroundColor3=filled and Colors.White or Colors.Panel,BorderSizePixel=0,AutoButtonColor=true,
    })
    rounded(o,7); if not filled then border(o,Color3.fromRGB(65,118,164)) end
    if callback then o.Activated:Connect(callback) end
    return o
end
local function circle(parent,x,y,size,color)
    local o = panel(parent,x,y,size,size,color,size/2,false);rounded(o,size/2);return o
end
local function imageOrFallback(parent,assetID,x,y,w,h,fallback)
    local frame = panel(parent,x,y,w,h,Color3.fromRGB(18,29,42),8,false)
    frame.ClipsDescendants = true
    if assetID and assetID>0 then
        new('ImageLabel',frame,{Position=UDim2.fromScale(0,0),Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Image='rbxassetid://'..tostring(assetID),ScaleType=Enum.ScaleType.Crop})
    else
        label(frame,fallback or 'UPLOAD IMAGE',0,0,w,h,18,Colors.Muted,BOLD,Enum.TextXAlignment.Center,true)
    end
    return frame
end
local backdrop = panel(gui,0,0,1536,1024,Colors.Background,0,false)
backdrop.Size=UDim2.fromScale(1,1)
local navBar = panel(gui,0,0,1536,59,Color3.fromRGB(8,13,19),0,false)
navBar.Size=UDim2.new(1,0,0,59);navBar.ZIndex=20
local line = panel(navBar,0,58,1536,1,Colors.Border,0,false);line.Size=UDim2.new(1,0,0,1)
local navScale = new('UIScale',navBar,{Scale=1})
label(navBar,'A X I S',72,8,200,42,22,Colors.Text,BOLD)
local scroll = new('ScrollingFrame',gui,{
    Position=UDim2.fromOffset(0,59),Size=UDim2.new(1,0,1,-59),
    BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=5,
    ScrollBarImageColor3=Colors.Dim,CanvasSize=UDim2.fromOffset(0,2670),
    ScrollingDirection=Enum.ScrollingDirection.Y,
})
local main = panel(scroll,0,0,1536,2550,Colors.Background,0,false)
local uiScale = new('UIScale',main,{Scale=1})

local overlay = panel(gui,0,0,1536,1024,Color3.fromRGB(0,0,0),0,false)
overlay.Size=UDim2.fromScale(1,1);overlay.BackgroundTransparency=.2;overlay.ZIndex=80;overlay.Visible=false
local modal = panel(overlay,0,0,790,650,Colors.Panel,12,true);modal.ZIndex=81
modal.AnchorPoint=Vector2.new(.5,.5);modal.Position=UDim2.fromScale(.5,.5)
local modalScale = new('UIScale',modal,{Scale=1})
local modalTitle=label(modal,'Experience',25,17,660,48,24,Colors.Text,BOLD);modalTitle.ZIndex=82
local modalClose=button(modal,'X',744,20,32,32,function()overlay.Visible=false end,false);modalClose.ZIndex=83
local modalContent= new('ScrollingFrame',modal,{Position=UDim2.fromOffset(20,72),Size=UDim2.fromOffset(750,554),BackgroundTransparency=1,ScrollBarThickness=5,ScrollBarImageColor3=Colors.Dim,BorderSizePixel=0,CanvasSize=UDim2.fromOffset(0,700)});modalContent.ZIndex=82
local function clearModal()
    for _,child in ipairs(modalContent:GetChildren()) do if child:IsA('GuiObject') then child:Destroy() end end
end
local function showText(title,description,link)
    modalTitle.Text=title; clearModal();modalContent.CanvasSize=UDim2.fromOffset(0,400)
    label(modalContent,description,15,5,700,140,17,Colors.Text,FONT,Enum.TextXAlignment.Left,true)
    if link then
       label(modalContent,'Link (copy manually outside Roblox Studio):',15,150,710,25,13,Colors.Muted,MEDIUM)
       label(modalContent,link,15,185,715,90,14,Colors.Accent,FONT,Enum.TextXAlignment.Left,true)
    end
    overlay.Visible=true
end
local function showFormer()
    modalTitle.Text='Former Administration Positions (17)';clearModal()
    modalContent.CanvasSize=UDim2.fromOffset(0,#former*42+10)
    for i,row in ipairs(former) do
       local y=(i-1)*42
       panel(modalContent,0,y+40,735,1,Colors.Border,0,false)
       label(modalContent,row[1],10,y,280,40,13,Colors.Text,MEDIUM)
       label(modalContent,row[2],310,y,410,40,13,Colors.Muted)
    end
    overlay.Visible=true
end
local function scrollTo(y)
    local value=math.max(0,math.floor(y*uiScale.Scale))
    TweenService:Create(scroll,TweenInfo.new(.35,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{CanvasPosition=Vector2.new(0,value)}):Play()
end
local nav = {{'Home',0},{'About',1040},{'Skills',1330},{'Experience',1645},{'Projects',2130},{'Community',702},{'Contact',2450}}
local startX=512
for _,item in ipairs(nav) do
    local name,y=item[1],item[2]
    local width=(name=='Experience' or name=='Community') and 100 or 80
    local b=button(navBar,name,startX,11,width,36,function()scrollTo(y)end,false)
    b.TextSize=12;b.BackgroundTransparency=1
    if name=='Home' then b.BackgroundTransparency=0;b.BackgroundColor3=Color3.fromRGB(27,37,50) end
    for _,ch in ipairs(b:GetChildren()) do if ch:IsA('UIStroke') then ch.Enabled=false end end
    startX+=width+5
end
button(navBar,'☼',1438,12,36,35,function()
    -- Native UI stays dark to match the screenshot; a small change indicates input registered.
    showText('Appearance','The dark theme is the reference design for this portfolio. Use the browser version for the full light/dark theme switch.')
end,false)

-- HERO / PROFILE
-- The profile decoration is animated independently of the picture.
-- It remains visible even before the PFP image asset ID has been supplied.
local pfp = imageOrFallback(main,ASSETS.PFP,63,27,266,266,'PFP\nUpload image')
rounded(pfp,133);border(pfp,Color3.fromRGB(31,46,63))
local decoFrame = new('Frame',main,{
    Name='AnimatedProfileDecoration', Position=UDim2.fromOffset(56,20),
    Size=UDim2.fromOffset(280,280),BackgroundTransparency=1,BorderSizePixel=0,
})
rounded(decoFrame,140)
local decoStroke = new('UIStroke',decoFrame,{
    ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
    Color=Color3.fromRGB(135,189,244),Transparency=.35,Thickness=2,
})
local decoGradient = new('UIGradient',decoStroke,{
    Rotation=0,
    Transparency=NumberSequence.new({
        NumberSequenceKeypoint.new(0,1),
        NumberSequenceKeypoint.new(.22,.92),
        NumberSequenceKeypoint.new(.45,.05),
        NumberSequenceKeypoint.new(.57,.82),
        NumberSequenceKeypoint.new(.85,1),
        NumberSequenceKeypoint.new(1,1),
    }),
})
TweenService:Create(decoGradient,TweenInfo.new(10,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,-1),{Rotation=360}):Play()
-- Two orbiting light particles give a visibly moving profile decoration.
local function glowDot(name, size, transparency)
    local dot=new('Frame',main,{
        Name=name,Size=UDim2.fromOffset(size,size),BackgroundColor3=Color3.fromRGB(197,226,255),
        BackgroundTransparency=transparency,BorderSizePixel=0,
    })
    rounded(dot,size/2)
    return dot
end
local profileDotA=glowDot('ProfileOrbitLightA',7,0)
local profileDotB=glowDot('ProfileOrbitLightB',5,.25)
local orbitTime=0
local profileOrbitConnection=RunService.RenderStepped:Connect(function(dt)
    if not gui.Parent then return end
    orbitTime += dt
    local centerX,centerY,radius=196,160,144
    local angle=orbitTime*(math.pi/4)
    profileDotA.Position=UDim2.fromOffset(centerX+math.cos(angle)*radius-3.5,centerY+math.sin(angle)*radius-3.5)
    profileDotB.Position=UDim2.fromOffset(centerX+math.cos(-angle*.65+2.6)*radius-2.5,centerY+math.sin(-angle*.65+2.6)*radius-2.5)
end)
gui.Destroying:Connect(function()profileOrbitConnection:Disconnect()end)
label(main,'ROBLOX CREATOR & COMMUNITY LEADER',368,52,600,18,12,Colors.Muted,MEDIUM)
label(main,'Axis',367,78,400,82,74,Colors.Text,BOLD)
label(main,'Also known as Kael’ith',368,149,490,30,16,Colors.Text,MEDIUM)
label(main,'Developer, VFX artist, UI designer, 3D modeler, game tester and',368,179,700,23,15,Colors.Text)
label(main,'community manager. I create Roblox experiences, visuals and systems,',368,202,710,23,15,Colors.Text)
label(main,'and also manage communities, moderation teams and large scale projects.',368,225,710,23,15,Colors.Text)
button(main,'View My Work  →',368,262,150,40,function()scrollTo(2110)end,true)
button(main,'✉  Get In Touch',535,262,155,40,function()scrollTo(2450)end,false)
panel(main,1092,54,1,241,Colors.Border,0,false)
local facts={{'♟','Timezone','GMT+3 (UTC+3)'},{'▣','Focus','Development, VFX, Community'},{'≋','Platform','Roblox'},{'★','Work Type','Projects, Commissions, Management'}}
for i,f in ipairs(facts) do
    local yy=77+(i-1)*60
    label(main,f[1],1187,yy+1,30,30,27,Colors.Dim,BOLD)
    label(main,f[2],1248,yy,220,20,12,Colors.Muted)
    label(main,f[3],1248,yy+20,245,22,14,Colors.Text)
end
local stats={{'♟','17+','Former Admin Roles'},{'♛','4+','Major Faction Leaderships'},{'▣','3','Nations RP Games Managed'},{'▥','700+','Largest Faction Managed'}}
for i,s in ipairs(stats) do
    local xx=47+(i-1)*366
    panel(main,xx,334,348,83,Colors.Panel,10,true)
    label(main,s[1],xx+28,352,52,45,37,Color3.fromRGB(168,189,215),BOLD)
    label(main,s[2],xx+105,350,195,32,23,Colors.Text,BOLD)
    label(main,s[3],xx+105,378,230,23,13,Colors.Muted)
end
-- FEATURED PROJECT CARDS
label(main,'Featured Projects',48,442,600,46,24,Colors.Text,MEDIUM)
local allProjectsBtn = new('TextButton',main,{Text='View All   →',Position=UDim2.fromOffset(1384,452),Size=UDim2.fromOffset(110,30),TextSize=12,TextColor3=Colors.Muted,Font=FONT,BackgroundTransparency=1})
allProjectsBtn.Activated:Connect(function()scrollTo(2110)end)
local projects={
    {'Nations Roleplay Community','General Manager (3 Games)',ASSETS.NATIONS,links.nations,'NATIONS\nROLEPLAY'},
    {'Medieval Strategy','Former Testing Manager',ASSETS.MEDIEVAL,links.medieval,'MEDIEVAL\nSTRATEGY'},
    {'SCP: Roleplay','Custom Servers Moderator',ASSETS.SCP,links.scp,'SCP\nROLEPLAY'},
    {'DYN-MIC STUDIOS','Game Tester',ASSETS.DYNMIC,links.dynmic,'DYN-MIC\nSTUDIOS'},
}
for i,p in ipairs(projects) do
    local xx=47+(i-1)*371
    local card=panel(main,xx,489,355,195,Colors.Panel,10,true)
    local cover=imageOrFallback(card,p[3],0,0,355,132,p[5]);rounded(cover,9)
    label(card,p[1],15,136,285,20,13,Colors.Text,MEDIUM)
    label(card,p[2],15,157,300,18,12,Colors.Muted)
    label(card,'↗',327,149,30,25,21,Colors.Accent,BOLD)
    local action=new('TextButton',card,{Size=UDim2.fromScale(1,1),Text='',BackgroundTransparency=1,ZIndex=5})
    action.Activated:Connect(function()showText(p[1],p[2],p[4])end)
end
-- DASHBOARD PANELS
local d1=panel(main,47,702,465,237,Colors.Panel,10,true)
local d2=panel(main,528,702,481,237,Colors.Panel,10,true)
local d3=panel(main,1024,702,466,237,Colors.Panel,10,true)
circle(d1,15,16,14,Colors.Green)
label(d1,'Current Positions',40,10,190,30,15,Colors.Text,MEDIUM)
label(d1,'· Active Roles',199,10,160,30,12,Colors.Muted)
circle(d2,15,16,14,Color3.fromRGB(165,182,210))
label(d2,'Former Administration Positions',40,10,265,30,15,Colors.Text,MEDIUM)
label(d2,'· Retired Roles',305,10,125,30,12,Colors.Muted)
button(d2,'View All (17)',378,10,92,28,showFormer,false).TextSize=11
label(d3,'♛',14,8,36,34,27,Colors.Gold,BOLD)
label(d3,'Faction Leadership (SCP: Roleplay)',43,10,415,30,15,Colors.Text,MEDIUM)
local positions={{'Nations Roleplay Community','General Manager (3 Games)','Nations RP Remastered, Nations RP 3, Make Your Nation',links.nations,'A'},{'DYN-MIC STUDIOS','Game Tester','',links.dynmic,'D'},{'Medieval Strategy','Former Testing Manager','',links.medieval,'M'}}
for i,r in ipairs(positions) do
    local yy=49+(i-1)*57
    local f=panel(d1,12,yy,441,52,Colors.Background,8,true)
    local badge=panel(f,11,8,32,33,i==1 and Colors.White or Color3.fromRGB(21,48,74),5,false)
    label(badge,r[5],0,0,32,33,20,i==1 and Color3.fromRGB(36,86,136) or Colors.Accent,BOLD,Enum.TextXAlignment.Center)
    label(f,r[1],55,6,230,20,12,Colors.Text,MEDIUM)
    if r[3]~='' then label(f,r[3],55,25,340,17,10,Colors.Muted) end
    label(f,'›',412,12,23,25,22,Colors.Accent)
    local clicker=new('TextButton',f,{Size=UDim2.fromScale(1,1),Text='',BackgroundTransparency=1,ZIndex=4})
    clicker.Activated:Connect(function()showText(r[1],r[2],r[4])end)
end
for i=1,5 do
    local r=former[i];local yy=43+(i-1)*36
    label(d2,'✥',20,yy,28,30,18,Colors.Text,BOLD)
    label(d2,r[1],55,yy,190,30,12,Colors.Text)
    label(d2,r[2],250,yy,200,30,11,Colors.Muted)
end
for i,f in ipairs(factions) do
    local yy=41+(i-1)*47
    local sym=circle(d3,12,yy+6,32,Colors.Background)
    label(sym,string.sub(f[1],1,1),0,0,32,32,19,Colors.Text,BOLD,Enum.TextXAlignment.Center)
    label(d3,f[1],54,yy,234,20,11,Colors.Text,MEDIUM)
    label(d3,f[2],54,yy+18,230,18,10,Colors.Muted)
    label(d3,f[3]..' Members',285,yy+7,92,18,10,Colors.Text)
    label(d3,f[4],379,yy+7,85,18,10,Colors.Dim)
end

-- FURTHER SECTIONS (same portfolio information beyond first viewport)
local function sectionHeader(y,num,title,description)
    label(main,num,48,y+2,240,25,12,Colors.Accent,MEDIUM)
    label(main,title,348,y,800,50,35,Colors.Text,BOLD)
    label(main,description,348,y+50,1000,52,15,Colors.Muted,FONT,Enum.TextXAlignment.Left,true)
    panel(main,48,y+115,1440,1,Colors.Border,0,false)
end
sectionHeader(1030,'01 / ABOUT','A little about me.','I make Roblox VFX, UI and stylized models. I also manage communities, supervise staff teams and test games.')
label(main,'I like working on projects where I can contribute something useful, whether it is a',349,1175,1080,34,16,Colors.Text)
label(main,'visual effect, a model, a new feature or helping a community run better.',349,1204,1090,32,16,Colors.Text)
sectionHeader(1320,'02 / SKILLS','What I do.','My creative work and experience in management, moderation and testing.')
local skills={{'VFX Creation','Advanced — combat effects, auras, particles and lighting.'},{'UI Design','Intermediate — readable interfaces and functional layouts.'},{'3D Modelling','Low-poly and intermediate — assets, props and environments.'},{'Community Management','Staff supervision, moderation systems and managing teams.'},{'Game Testing','Reporting bugs, reviewing changes and gameplay feedback.'}}
for i,s in ipairs(skills) do
   local col=(i-1)%3;local row=math.floor((i-1)/3);local xx=48+col*486;local yy=1450+row*104
   panel(main,xx,yy,469,89,Colors.Panel,8,true)
   label(main,s[1],xx+18,yy+12,420,30,18,Colors.Text,MEDIUM)
   label(main,s[2],xx+18,yy+44,430,35,12,Colors.Muted,FONT,Enum.TextXAlignment.Left,true)
end
sectionHeader(1670,'03 / EXPERIENCE','Roles and communities.','My current work, former moderation roles and SCP: Roleplay faction leadership.')
local selectCurrent=button(main,'Current',350,1800,105,34,nil,false)
local selectPrevious=button(main,'Previous',465,1800,115,34,nil,false)
local selectFormer=button(main,'Former Roles (17)',590,1800,170,34,nil,false)
local selectFaction=button(main,'Factions',770,1800,120,34,nil,false)
local experienceArea=panel(main,350,1850,1080,196,Colors.Panel,9,true)
local function fillExperience(kind)
    for _,c in ipairs(experienceArea:GetChildren()) do if c:IsA('TextLabel') then c:Destroy() end end
    if kind=='current' then
       label(experienceArea,'Nations Roleplay Community — General Manager (NRR / NR3 / MYN)',20,18,1010,30,17,Colors.Text,MEDIUM)
       label(experienceArea,'DYN-MIC STUDIOS — Game Tester',20,65,1010,30,17,Colors.Text,MEDIUM)
       label(experienceArea,'Staff oversight, game testing, moderation and community management.',20,115,990,35,14,Colors.Muted)
    elseif kind=='previous' then
       label(experienceArea,'Medieval RTS / Medieval Strategy — Testing Manager',20,18,1010,30,16,Colors.Text)
       label(experienceArea,'SCP: Roleplay — Custom Servers Moderator',20,65,1010,30,16,Colors.Text)
       label(experienceArea,'United Customs Server Organization — Senior Staff',20,112,1010,30,16,Colors.Text)
    elseif kind=='former' then
       label(experienceArea,'17 former administration roles',20,19,500,38,18,Colors.Text,BOLD)
       label(experienceArea,'From Game Moderator to General Manager, Head Moderator and Co-Owner.',20,61,980,42,15,Colors.Muted)
       label(experienceArea,'Use the View All (17) button above for the full list.',20,116,1000,33,14,Colors.Accent)
    else
       for i,f in ipairs(factions) do
           label(experienceArea,f[1]..'  —  '..f[2]..'  —  '..f[3]..' members',20,8+(i-1)*44,1000,34,14,Colors.Text)
       end
    end
end
fillExperience('current')
selectCurrent.Activated:Connect(function()fillExperience('current')end)
selectPrevious.Activated:Connect(function()fillExperience('previous')end)
selectFormer.Activated:Connect(function()fillExperience('former')end)
selectFaction.Activated:Connect(function()fillExperience('factions')end)
sectionHeader(2100,'04 / PROJECTS','Selected work.','For videos, screenshots and all portfolio details, open the browser version included in the ZIP.')
local showcases={{'SCP-457 — VFX Revamp','VFX'},{'Anime Character Aura','VFX'},{'Ethereal White','VFX'},{'Aurora Designs','VFX'},{'Sci-Fi Shield','VFX'},{'Site Aether','SCP project'}}
for i,s in ipairs(showcases) do
   local col=(i-1)%3;local row=math.floor((i-1)/3);local xx=48+col*486;local yy=2245+row*75
   panel(main,xx,yy,469,61,Colors.Panel,8,true)
   label(main,s[1],xx+15,yy+4,390,32,17,Colors.Text,MEDIUM)
   label(main,s[2],xx+15,yy+34,390,20,12,Colors.Accent)
end
sectionHeader(2450,'05 / CONTACT','Let’s work together.','VFX, UI, modelling, game testing and community management. Timezone: GMT+3.')
label(main,'© 2026 Axis / Kael’ith',48,2630,700,33,12,Colors.Dim)

local function resize()
   if not Camera then Camera=workspace.CurrentCamera end
   if not Camera then return end
   local view=Camera.ViewportSize
   local scale=math.min(view.X/1536,1.0)
   uiScale.Scale=scale
   navScale.Scale=math.max(.6,scale)
   main.Position=UDim2.fromOffset(math.max(0,(view.X-1536*scale)/2),0)
   scroll.CanvasSize=UDim2.fromOffset(0,2700*scale)
   modalScale.Scale=math.min(.97, math.min(view.X/840,view.Y/690))
   modal.Position=UDim2.fromScale(.5,.5)
end
resize()
Camera:GetPropertyChangedSignal('ViewportSize'):Connect(resize)

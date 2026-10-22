-- AXIS / KAEL'ITH — REFERENCE-BASED ROBLOX GUI (Luau)
-- Place this LocalScript in StarterPlayer > StarterPlayerScripts.
-- Upload assets/reference-desktop.png and assets/pfp-reference.png to Roblox,
-- then set the two asset IDs below. Without them, the images cannot be displayed.
-- The approved design is 1536x1024. On desktop the same art is used as a
-- backdrop with transparent working buttons over the corresponding regions.
-- Roblox may recompress uploads: a zero-pixel-difference guarantee is NOT possible.
-- This is a GUI, not an actual browser website. Roblox cannot open arbitrary URLs.

local REFERENCE_IMAGE_ID = 0 -- Replace with uploaded assets/reference-desktop.png ID
local PROFILE_IMAGE_ID = 0   -- Replace with uploaded assets/pfp-reference.png ID

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("AxisReferencePortfolio")
if old then old:Destroy() end

local C = {
    bg = Color3.fromRGB(8, 13, 19),
    panel = Color3.fromRGB(12, 19, 28),
    line = Color3.fromRGB(38, 52, 68),
    text = Color3.fromRGB(246, 248, 252),
    sub = Color3.fromRGB(165, 184, 204),
    blue = Color3.fromRGB(128, 184, 241),
}
local former = {
    {"Site Aether", "General Manager"},
    {"Site-99", "Senior Game Moderator"},
    {"Site-92", "Head of Moderators"},
    {"Site-Noctum", "Game Moderator"},
    {"Site-749", "Head Moderator"},
    {"Site-416", "Game Moderator"},
    {"The Backrooms", "Head Staff"},
    {"Site-71", "Discord Moderator"},
    {"SCO Research Facility", "Senior Game Moderator"},
    {"Site-Overlord", "General Manager"},
    {"Site-29", "O5-2 and General Rule Regulatory Board Manager"},
    {"Site-35", "Head Moderator and former Head Chairman of Ethics"},
    {"Site-Polimer", "Former Activity and Community General Manager"},
    {"Site-457", "Community Manager"},
    {"Site-Phantom", "Co-Owner"},
    {"Site-Arcadia", "Moderation Executive Member"},
    {"Site-Nexus", "Admin Manager"},
}
local factions = {
    {"Agents of Chaos", "Faction Owner", "700+", "2025–2026"},
    {"Union of Order Legion", "Faction Founder", "200+", "2024–2026"},
    {"World Peace Control Organization", "High Command", "500+", "2025–2026"},
    {"Epsilon-11 Nine-Tailed Fox", "High Command", "300+", "2024–2025"},
}
local links = {
    nations = "https://www.roblox.com/communities/8895838/Nations-Roleplay-Community#!/about",
    dynmic = "https://www.roblox.com/communities/7857550/DYN-MIC-STUDIOS",
    medieval = "https://www.roblox.com/games/10853515606/MEDIEVAL-STRATEGY",
    scp = "https://www.roblox.com/games/5041144419/SCP-Roleplay",
    discord = "https://discord.gg/awQw9FfMS",
}
local function make(kind, parent, props)
    local o = Instance.new(kind)
    for k, v in pairs(props or {}) do o[k] = v end
    o.Parent = parent
    return o
end
local function corner(o, r)
    make("UICorner", o, {CornerRadius=UDim.new(0,r)})
    return o
end
local function text(parent, value, size, color, bold)
    return make("TextLabel", parent, {
        Size=UDim2.new(1,0,0,36), BackgroundTransparency=1, Text=value,
        TextColor3=color or C.text, TextSize=size or 14,
        Font=bold and Enum.Font.GothamBold or Enum.Font.Gotham,
        TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Center,
        TextWrapped=true,
    })
end
local function menuButton(parent, label, callback)
    local b = corner(make("TextButton", parent, {
        Size=UDim2.new(1,0,0,45), BackgroundColor3=C.panel,
        BorderSizePixel=0, Text=label, TextColor3=C.text, TextSize=14,
        TextXAlignment=Enum.TextXAlignment.Left, Font=Enum.Font.GothamMedium,
    }), 9)
    make("UIPadding", b, {PaddingLeft=UDim.new(0,16),PaddingRight=UDim.new(0,10)})
    make("UIStroke",b,{Color=C.line,Thickness=1,Transparency=.15})
    b.Activated:Connect(callback)
    return b
end

local gui = make("ScreenGui",playerGui,{
    Name="AxisReferencePortfolio",IgnoreGuiInset=true,ResetOnSpawn=false,
    ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
})
make("Frame",gui,{Size=UDim2.fromScale(1,1),BackgroundColor3=C.bg,BorderSizePixel=0})
local stage = make("Frame",gui,{
    Name="DesktopReference", Size=UDim2.fromOffset(1536,1024),
    Position=UDim2.fromScale(.5,.5),AnchorPoint=Vector2.new(.5,.5),
    BackgroundColor3=C.bg,BorderSizePixel=0,
})
local stageScale = make("UIScale",stage,{Scale=1})
local poster = make("ImageLabel",stage,{
    Name="DesignReference",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,
    ScaleType=Enum.ScaleType.Stretch,
    Image=REFERENCE_IMAGE_ID>0 and "rbxassetid://"..REFERENCE_IMAGE_ID or "",
})
if REFERENCE_IMAGE_ID == 0 then
    local missing=text(stage,"Upload reference-desktop.png to Roblox and set REFERENCE_IMAGE_ID to see the original design.",22,C.text,true)
    missing.Size=UDim2.fromOffset(900,150)
    missing.Position=UDim2.fromOffset(318,310)
    missing.TextXAlignment=Enum.TextXAlignment.Center
end

local dialogBG = make("Frame",gui,{
    Name="DialogBackdrop",Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),
    BackgroundTransparency=.15,BorderSizePixel=0,Visible=false,ZIndex=20,
})
local modal=corner(make("Frame",dialogBG,{
    Size=UDim2.fromOffset(690,600),Position=UDim2.fromScale(.5,.5),
    AnchorPoint=Vector2.new(.5,.5), BackgroundColor3=C.panel,BorderSizePixel=0,ZIndex=21,
}),12)
make("UIStroke",modal,{Color=C.line,Thickness=1})
local title = text(modal,"",25,C.text,true)
title.Position=UDim2.fromOffset(24,15); title.Size=UDim2.new(1,-85,0,50);title.ZIndex=22
local close=corner(make("TextButton",modal,{
    Text="×",TextColor3=C.text,TextSize=26,
    BackgroundColor3=Color3.fromRGB(25,35,48),BorderSizePixel=0,
    Position=UDim2.new(1,-58,0,18),Size=UDim2.fromOffset(38,38),ZIndex=23,
}),8)
close.Activated:Connect(function() dialogBG.Visible=false end)
local scroller=make("ScrollingFrame",modal,{
    Position=UDim2.fromOffset(22,76),Size=UDim2.new(1,-44,1,-95),
    BackgroundTransparency=1,BorderSizePixel=0,
    ScrollBarThickness=4,ScrollBarImageColor3=C.blue,
    ScrollingDirection=Enum.ScrollingDirection.Y,AutomaticCanvasSize=Enum.AutomaticSize.Y,
    CanvasSize=UDim2.fromOffset(0,0),ZIndex=22,
})
local layout=make("UIListLayout",scroller,{Padding=UDim.new(0,7),SortOrder=Enum.SortOrder.LayoutOrder})
local function clearModal()
    for _,o in ipairs(scroller:GetChildren()) do
        if o:IsA("GuiObject") then o:Destroy() end
    end
end
local function row(main,sub)
    local container=corner(make("Frame",scroller,{
        BackgroundColor3=Color3.fromRGB(16,25,36),BorderSizePixel=0,
        Size=UDim2.new(1,-10,0,63),ZIndex=22,
    }),7)
    local a=text(container,main,15,C.text,true)
    a.Position=UDim2.fromOffset(13,5);a.Size=UDim2.new(1,-26,0,26);a.ZIndex=23
    local b=text(container,sub,12,C.sub,false)
    b.Position=UDim2.fromOffset(13,31);b.Size=UDim2.new(1,-26,0,25);b.ZIndex=23
end
local function showSection(name)
    clearModal();title.Text=name;dialogBG.Visible=true
    if name=="About" then
        row("Axis / Kael'ith", "Roblox creator and community administrator · GMT+3")
        row("Focus", "VFX, UI design, low-poly/intermediate modelling and testing")
        row("Community", "Moderation, staff supervision and leadership")
    elseif name=="Skills" then
        row("VFX — Advanced", "Combat effects, particles, lighting, character auras")
        row("UI design — Intermediate", "Readable, functional Roblox interfaces")
        row("3D modelling", "Low-poly and intermediate assets and props")
        row("Game testing", "Bug reports, gameplay checks and feedback")
        row("Community administration", "Staff oversight and moderation systems")
    elseif name=="Former roles" or name=="Experience" then
        row("Current — Nations Roleplay Community", "General Manager of NRR, NR3 and Make Your Nation")
        row("Current — DYN-MIC STUDIOS", "Game Tester")
        row("Former — Medieval RTS / Medieval Strategy", "Testing Manager")
        row("Former — SCP: Roleplay", "Custom Servers Moderator")
        row("Former — United Customs Server Organization", "Senior Staff · "..links.discord)
        for _,v in ipairs(former) do row(v[1],v[2].." · Retired") end
    elseif name=="Factions" then
        for _,v in ipairs(factions) do row(v[1],v[2].." · "..v[3].." members · "..v[4]) end
    elseif name=="Projects" then
        row("Nations Roleplay Community", "General Manager · "..links.nations)
        row("Medieval Strategy", "Former Testing Manager · "..links.medieval)
        row("SCP: Roleplay", "Custom Servers Moderator · "..links.scp)
        row("DYN-MIC STUDIOS", "Game Tester · "..links.dynmic)
    elseif name=="Contact" then
        row("Get in touch", "Contact details have not been supplied for this portfolio.")
        row("Note", "Roblox Lua cannot automatically open external websites from a client GUI.")
    end
    scroller.CanvasPosition=Vector2.zero
end
local function openProject(which)
    clearModal(); title.Text=which; dialogBG.Visible=true
    if which=="Nations Roleplay Community" then row("General Manager — three games",links.nations)
    elseif which=="Medieval Strategy" then row("Former Testing Manager",links.medieval)
    elseif which=="SCP: Roleplay" then row("Former Custom Servers Moderator",links.scp)
    elseif which=="DYN-MIC STUDIOS" then row("Game Tester",links.dynmic) end
end
local function hotspot(name,x,y,w,h,fn)
    local b=make("TextButton",stage,{
        Name=name,Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),
        BackgroundTransparency=1,Text="",BorderSizePixel=0,AutoButtonColor=false,ZIndex=5,
    })
    b.Activated:Connect(fn)
    return b
end
local nav={{"Home",513,68,"Home"},{"About",592,66,"About"},{"Skills",674,62,"Skills"},
    {"Experience",749,91,"Experience"},{"Projects",848,82,"Projects"},
    {"Community",936,99,"Experience"},{"Contact",1045,74,"Contact"}}
for _,item in ipairs(nav) do
    hotspot(item[1],item[2],10,item[3],39,function()
        if item[4]~="Home" then showSection(item[4]) end
    end)
end
hotspot("Appearance",1436,11,39,39,function()showSection("About")end)
hotspot("ViewMyWork",367,319,151,40,function()showSection("Projects")end)
hotspot("GetInTouch",535,319,155,40,function()showSection("Contact")end)
hotspot("ViewAllProjects",1397,500,100,38,function()showSection("Projects")end)
local projectRows={{"Nations Roleplay Community",47,367},{"Medieval Strategy",429,333},
    {"SCP: Roleplay",778,340},{"DYN-MIC STUDIOS",1133,358}}
for _,p in ipairs(projectRows) do hotspot(p[1],p[2],549,p[3],195,function()openProject(p[1])end) end
hotspot("NationsRole",54,811,447,55,function()openProject("Nations Roleplay Community")end)
hotspot("DynmicRole",54,872,447,52,function()openProject("DYN-MIC STUDIOS")end)
hotspot("MedievalRole",54,929,447,52,function()openProject("Medieval Strategy")end)
hotspot("AllFormerRoles",909,771,88,31,function()showSection("Former roles")end)
hotspot("FormerRolesPanel",541,810,454,183,function()showSection("Former roles")end)
hotspot("FactionPanel",1034,809,452,185,function()showSection("Factions")end)

-- Animated ring overlay. The reference screenshot itself is not altered.
local decoration=make("Frame",stage,{
    Name="ProfileDecoration",Size=UDim2.fromOffset(270,270),
    Position=UDim2.fromOffset(61,85),BackgroundTransparency=1,ZIndex=4,
})
local ring=make("Frame",decoration,{
    Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=4,
})
corner(ring,135)
local stroke=make("UIStroke",ring,{Color=C.blue,Thickness=2,Transparency=.43})
local gradient=make("UIGradient",stroke,{
    Transparency=NumberSequence.new({
        NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.22,.97),
        NumberSequenceKeypoint.new(.36,.1),NumberSequenceKeypoint.new(.43,.65),
        NumberSequenceKeypoint.new(.65,1),NumberSequenceKeypoint.new(1,1),
    }),
})
TweenService:Create(gradient,TweenInfo.new(12,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,-1),{Rotation=360}):Play()
local d1=corner(make("Frame",decoration,{Size=UDim2.fromOffset(5,5),BackgroundColor3=Color3.fromRGB(208,229,255),BorderSizePixel=0,ZIndex=4}),3)
local d2=corner(make("Frame",decoration,{Size=UDim2.fromOffset(3,3),BackgroundColor3=C.blue,BackgroundTransparency=.35,BorderSizePixel=0,ZIndex=4}),3)
local t=0
local orbit=RunService.RenderStepped:Connect(function(dt)
    t+=dt
    local a=t*.8
    d1.Position=UDim2.fromOffset(135+135*math.sin(a)-2.5,135-135*math.cos(a)-2.5)
    d2.Position=UDim2.fromOffset(135+136*math.sin(-a*.72)-1.5,135-136*math.cos(-a*.72)-1.5)
end)

-- A readable native mobile view takes over instead of shrinking 1536px text.
local mobile=make("ScrollingFrame",gui,{
    Name="MobileLayout",Position=UDim2.fromOffset(0,0),Size=UDim2.fromScale(1,1),
    BackgroundColor3=C.bg,BorderSizePixel=0,ScrollBarThickness=3,
    ScrollBarImageColor3=C.blue,CanvasSize=UDim2.fromOffset(0,0),
    AutomaticCanvasSize=Enum.AutomaticSize.Y,Visible=false,
})
local mobileContent=make("Frame",mobile,{
    Size=UDim2.new(1,-28,0,0),Position=UDim2.fromOffset(14,0),
    AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
})
make("UIListLayout",mobileContent,{Padding=UDim.new(0,12),SortOrder=Enum.SortOrder.LayoutOrder})
make("UIPadding",mobileContent,{PaddingTop=UDim.new(0,18),PaddingBottom=UDim.new(0,18)})
local heading=text(mobileContent,"A X I S",23,C.text,true)
heading.Size=UDim2.new(1,0,0,46)
local mobilePortrait=make("Frame",mobileContent,{
    Size=UDim2.fromOffset(145,145),BackgroundColor3=C.panel,BorderSizePixel=0,
})
corner(mobilePortrait,73)
if PROFILE_IMAGE_ID>0 then
    local avatar=make("ImageLabel",mobilePortrait,{
        Size=UDim2.fromScale(1,1),BackgroundTransparency=1,
        Image="rbxassetid://"..PROFILE_IMAGE_ID,ScaleType=Enum.ScaleType.Crop,
    })
    corner(avatar,73)
end
local mobileHalo=make("Frame",mobilePortrait,{
    Position=UDim2.fromOffset(-5,-5),Size=UDim2.fromOffset(155,155),
    BackgroundTransparency=1,
})
corner(mobileHalo,78)
local mobileStroke=make("UIStroke",mobileHalo,{Color=C.blue,Thickness=2,Transparency=.38})
local mobileGradient=make("UIGradient",mobileStroke,{
    Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.48,.12),NumberSequenceKeypoint.new(1,1)})
})
TweenService:Create(mobileGradient,TweenInfo.new(10,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,-1),{Rotation=360}):Play()
local desc=text(mobileContent,"Axis / Kael'ith  ·  Roblox VFX, UI, modelling, game testing and community administration  ·  GMT+3",14,C.sub)
desc.Size=UDim2.new(1,0,0,75)
for _,entry in ipairs({
    {"17+ former administration positions",function()showSection("Former roles")end},
    {"4 major faction leaderships",function()showSection("Factions")end},
    {"3 Nations RP games managed",function()openProject("Nations Roleplay Community")end},
    {"Projects",function()showSection("Projects")end},
    {"About & skills",function()showSection("Skills")end},
    {"Experience",function()showSection("Experience")end},
    {"Contact",function()showSection("Contact")end},
}) do menuButton(mobileContent,entry[1],entry[2]) end
local foot=text(mobileContent,"© 2026 Axis / Kael'ith",11,C.sub)
foot.Size=UDim2.new(1,0,0,35)

local camera = workspace.CurrentCamera
local function resize()
    camera=workspace.CurrentCamera or camera
    if not camera then return end
    local v=camera.ViewportSize
    local small=v.X<900
    mobile.Visible=small
    stage.Visible=not small
    stageScale.Scale=math.min(v.X/1536,v.Y/1024)
    modal.Size=UDim2.fromOffset(math.min(690,v.X-26),math.min(600,v.Y-32))
end
resize()
if camera then camera:GetPropertyChangedSignal("ViewportSize"):Connect(resize) end
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(resize)
UserInputService.InputBegan:Connect(function(input,processed)
    if not processed and input.KeyCode==Enum.KeyCode.Escape then dialogBG.Visible=false end
end)
gui.Destroying:Connect(function()orbit:Disconnect()end)

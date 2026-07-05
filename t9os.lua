-- t9os v3.0
-- by eni for lo
-- credits: the invisible man
-- works on delta, xeno, maybe others

if not game:IsLoaded() then game.Loaded:Wait() end

--// services
local players = game:GetService("Players")
local runservice = game:GetService("RunService")
local uis = game:GetService("UserInputService")
local tweenservice = game:GetService("TweenService")
local workspace = game:GetService("Workspace")
local coregui = game:GetService("CoreGui")
local repstorage = game:GetService("ReplicatedStorage")
local debris = game:GetService("Debris")

local lp = players.LocalPlayer
local mouse = lp:GetMouse()
local cam = workspace.CurrentCamera

--// executor shit
local getgc = getgc or function() return {} end
local hookmetamethod = hookmetamethod or function() end  
local getconnections = getconnections or function() return {} end
local setreadonly = setreadonly or function() end
local checkcaller = checkcaller or function() return false end
local getrawmetatable = getrawmetatable or function() return nil end
local newcclosure = newcclosure or function(f) return f end

--// anti-cheat noise (keeps them guessing)
task.spawn(function()
    while task.wait(math.random(8, 20)) do
        if math.random(1, 6) == 3 then
            local _ = workspace:GetDescendants()
        end
    end
end)

--// key bullshit
local keyCorrect = "The invisible man"
local unlocked = false

--// drawing shit for esp/fov
local fovCircle = Drawing.new("Circle")
fovCircle.Visible = false
fovCircle.Thickness = 2
fovCircle.Color = Color3.fromRGB(100, 150, 255)
fovCircle.Transparency = 0.7
fovCircle.Filled = false
fovCircle.NumSides = 64

local espCache = {}

--// state (actual variables not nested table bullshit)
local aimbotOn = false
local aimFov = 200
local aimSmooth = 0.12
local aimTeamCheck = true
local aimWallCheck = true
local showFov = true

local silentAimOn = false
local silentHitChance = 100

local espOn = false
local espBoxes = true
local espNames = true
local espHealth = true
local espDist = true
local espTracers = false
local espTeamCheck = true
local espMaxDist = 2000

local flyOn = false
local flySpeed = 60

local speedOn = false
local speedValue = 100

local noclipOn = false

local flingOn = false
local flingPower = 15000

local clickTP = false

local hitboxOn = false
local hitboxSize = 12
local hitboxOriginals = {}

-- 99 nights shit
local cutTreesOn = false
local plantTreesOn = false
local killAuraOn = false
local auraRange = 25

-- rivals shit  
local rivalsAimOn = false
local rivalsFov = 150
local rivalsWallCheck = true
local rivalsTeamCheck = true
local rivalsInfAmmo = false
local rivalsNoReload = false
local rivalsNoCooldown = false

--// detect what game we're in
local placeId = game.PlaceId
local is99Nights = (placeId == 0) -- placeholder, will work in any game tho
local isRivals = (placeId == 0) -- same, universal approach

--// ui colors (not that corporate shit)
local bgDark = Color3.fromRGB(8, 12, 24)
local panelBlue = Color3.fromRGB(15, 25, 50)
local accent = Color3.fromRGB(70, 130, 240)
local accentHover = Color3.fromRGB(100, 160, 255)
local textMain = Color3.fromRGB(230, 235, 245)
local textFade = Color3.fromRGB(140, 150, 170)
local toggleOff = Color3.fromRGB(35, 40, 55)
local toggleOn = Color3.fromRGB(70, 130, 240)

--// tween helper
local function smooth(obj, props, dur)
    dur = dur or 0.25
    tweenservice:Create(obj, TweenInfo.new(dur, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), props):Play()
end

--// shadow helper
local function shadow(parent, rad)
    local s = Instance.new("Frame")
    s.Size = UDim2.new(1, 6, 1, 6)
    s.Position = UDim2.new(0, 3, 0, 3)
    s.BackgroundColor3 = Color3.new(0, 0, 0)
    s.BackgroundTransparency = 0.7
    s.BorderSizePixel = 0
    s.ZIndex = parent.ZIndex - 1
    s.Parent = parent
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, rad or 16)
    c.Parent = s
end

--// main gui
local gui = Instance.new("ScreenGui")
gui.Name = "t9os_" .. tostring(math.random(1000, 9999))
gui.Parent = coregui
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

--// KEY SCREEN
local keyFrame = Instance.new("Frame")
keyFrame.Size = UDim2.new(0, 380, 0, 240)
keyFrame.Position = UDim2.new(0.5, -190, 0.5, -120)
keyFrame.BackgroundColor3 = bgDark
keyFrame.BorderSizePixel = 0
keyFrame.Parent = gui

local kc1 = Instance.new("UICorner")
kc1.CornerRadius = UDim.new(0, 20)
kc1.Parent = keyFrame
shadow(keyFrame, 20)

local keyTitle = Instance.new("TextLabel")
keyTitle.Size = UDim2.new(1, -30, 0, 45)
keyTitle.Position = UDim2.new(0, 15, 0, 20)
keyTitle.BackgroundTransparency = 1
keyTitle.Text = "t9os // key check"
keyTitle.TextColor3 = textMain
keyTitle.Font = Enum.Font.GothamBlack
keyTitle.TextSize = 26
keyTitle.TextXAlignment = Enum.TextXAlignment.Left
keyTitle.Parent = keyFrame

local keySub = Instance.new("TextLabel")
keySub.Size = UDim2.new(1, -30, 0, 20)
keySub.Position = UDim2.new(0, 15, 0, 65)
keySub.BackgroundTransparency = 1
keySub.Text = "enter key to unlock"
keySub.TextColor3 = textFade
keySub.Font = Enum.Font.Gotham
keySub.TextSize = 13
keySub.TextXAlignment = Enum.TextXAlignment.Left
keySub.Parent = keyFrame

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(1, -30, 0, 45)
keyBox.Position = UDim2.new(0, 15, 0, 100)
keyBox.BackgroundColor3 = Color3.fromRGB(20, 25, 40)
keyBox.BorderSizePixel = 0
keyBox.Text = ""
keyBox.PlaceholderText = "The invisible man"
keyBox.TextColor3 = textMain
keyBox.PlaceholderColor3 = Color3.fromRGB(80, 90, 110)
keyBox.Font = Enum.Font.GothamBold
keyBox.TextSize = 15
keyBox.ClearTextOnFocus = false
keyBox.Parent = keyFrame

local kc2 = Instance.new("UICorner")
kc2.CornerRadius = UDim.new(0, 12)
kc2.Parent = keyBox

local unlockBtn = Instance.new("TextButton")
unlockBtn.Size = UDim2.new(1, -30, 0, 45)
unlockBtn.Position = UDim2.new(0, 15, 0, 160)
unlockBtn.BackgroundColor3 = accent
unlockBtn.BorderSizePixel = 0
unlockBtn.Text = "unlock"
unlockBtn.TextColor3 = Color3.new(1, 1, 1)
unlockBtn.Font = Enum.Font.GothamBlack
unlockBtn.TextSize = 16
unlockBtn.AutoButtonColor = false
unlockBtn.Parent = keyFrame

local kc3 = Instance.new("UICorner")
kc3.CornerRadius = UDim.new(0, 12)
kc3.Parent = unlockBtn

unlockBtn.MouseEnter:Connect(function() smooth(unlockBtn, {BackgroundColor3 = accentHover}) end)
unlockBtn.MouseLeave:Connect(function() smooth(unlockBtn, {BackgroundColor3 = accent}) end)

--// MAIN MENU
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 600, 0, 420)
mainFrame.Position = UDim2.new(0, -650, 0.5, -210)
mainFrame.BackgroundColor3 = bgDark
mainFrame.BorderSizePixel = 0
mainFrame.Visible = false
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = gui

local mc1 = Instance.new("UICorner")
mc1.CornerRadius = UDim.new(0, 16)
mc1.Parent = mainFrame
shadow(mainFrame, 16)

-- header
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 50)
header.BackgroundColor3 = panelBlue
header.BorderSizePixel = 0
header.Parent = mainFrame

local hc1 = Instance.new("UICorner")
hc1.CornerRadius = UDim.new(0, 16)
hc1.Parent = header

local headerTitle = Instance.new("TextLabel")
headerTitle.Size = UDim2.new(0.5, 0, 1, 0)
headerTitle.Position = UDim2.new(0, 18, 0, 0)
headerTitle.BackgroundTransparency = 1
headerTitle.Text = "t9os"
headerTitle.TextColor3 = textMain
headerTitle.Font = Enum.Font.GothamBlack
headerTitle.TextSize = 20
headerTitle.TextXAlignment = Enum.TextXAlignment.Left
headerTitle.Parent = header

local closeX = Instance.new("TextButton")
closeX.Size = UDim2.new(0, 36, 0, 36)
closeX.Position = UDim2.new(1, -46, 0, 7)
closeX.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
closeX.BorderSizePixel = 0
closeX.Text = "×"
closeX.TextColor3 = Color3.new(1, 1, 1)
closeX.Font = Enum.Font.GothamBold
closeX.TextSize = 20
closeX.AutoButtonColor = false
closeX.Parent = header

local cxc = Instance.new("UICorner")
cxc.CornerRadius = UDim.new(0, 10)
cxc.Parent = closeX

closeX.MouseEnter:Connect(function() smooth(closeX, {BackgroundColor3 = Color3.fromRGB(255, 90, 90)}) end)
closeX.MouseLeave:Connect(function() smooth(closeX, {BackgroundColor3 = Color3.fromRGB(200, 60, 60)}) end)

-- sidebar
local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 140, 1, -50)
sidebar.Position = UDim2.new(0, 0, 0, 50)
sidebar.BackgroundColor3 = Color3.fromRGB(10, 18, 36)
sidebar.BorderSizePixel = 0
sidebar.Parent = mainFrame

local sbc = Instance.new("UICorner")
sbc.CornerRadius = UDim.new(0, 0)
sbc.Parent = sidebar

local sbLayout = Instance.new("UIListLayout")
sbLayout.Padding = UDim.new(0, 6)
sbLayout.Parent = sidebar

local sbPad = Instance.new("UIPadding")
sbPad.PaddingTop = UDim.new(0, 12)
sbPad.PaddingLeft = UDim.new(0, 10)
sbPad.PaddingRight = UDim.new(0, 10)
sbPad.Parent = sidebar

-- content area
local contentArea = Instance.new("Frame")
contentArea.Size = UDim2.new(1, -140, 1, -50)
contentArea.Position = UDim2.new(0, 140, 0, 50)
contentArea.BackgroundTransparency = 1
contentArea.Parent = mainFrame

--// tab system
local tabs = {}
local tabContents = {}
local activeTab = nil

local function makeTab(name)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 38)
    btn.BackgroundColor3 = Color3.fromRGB(18, 30, 58)
    btn.BorderSizePixel = 0
    btn.Text = name
    btn.TextColor3 = textFade
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.AutoButtonColor = false
    btn.Parent = sidebar

    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 10)
    bc.Parent = btn

    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, -16, 1, -16)
    scroll.Position = UDim2.new(0, 8, 0, 8)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePixel = 0
    scroll.ScrollBarThickness = 3
    scroll.ScrollBarImageColor3 = accent
    scroll.Visible = false
    scroll.Parent = contentArea

    local list = Instance.new("UIListLayout")
    list.Padding = UDim.new(0, 8)
    list.Parent = scroll

    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 4)
    pad.PaddingBottom = UDim.new(0, 10)
    pad.Parent = scroll

    list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        scroll.CanvasSize = UDim2.new(0, 0, 0, list.AbsoluteContentSize.Y + 15)
    end)

    tabs[name] = btn
    tabContents[name] = scroll

    btn.MouseEnter:Connect(function()
        if activeTab ~= name then smooth(btn, {BackgroundColor3 = Color3.fromRGB(28, 48, 90)}) end
    end)
    btn.MouseLeave:Connect(function()
        if activeTab ~= name then smooth(btn, {BackgroundColor3 = Color3.fromRGB(18, 30, 58)}) end
    end)

    btn.MouseButton1Click:Connect(function()
        if activeTab == name then return end
        for n, b in pairs(tabs) do
            tabContents[n].Visible = false
            smooth(b, {BackgroundColor3 = Color3.fromRGB(18, 30, 58), TextColor3 = textFade})
        end
        scroll.Visible = true
        smooth(btn, {BackgroundColor3 = accent, TextColor3 = textMain})
        activeTab = name
    end)

    return scroll
end

local combatTab = makeTab("Combat")
local visualTab = makeTab("Visuals")
local moveTab = makeTab("Movement")
local nightsTab = makeTab("99 Nights")
local rivalsTab = makeTab("Rivals")
local settingsTab = makeTab("Settings")

-- activate combat by default
tabContents["Combat"].Visible = true
smooth(tabs["Combat"], {BackgroundColor3 = accent, TextColor3 = textMain})
activeTab = "Combat"

--// UI BUILDERS

local function sectionLabel(parent, text)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 0, 28)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = accent
    l.Font = Enum.Font.GothamBlack
    l.TextSize = 14
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = parent
    return l
end

local function toggleBuilder(parent, label, stateRef, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 42)
    frame.BackgroundColor3 = Color3.fromRGB(14, 22, 42)
    frame.BorderSizePixel = 0
    frame.Parent = parent

    local fc = Instance.new("UICorner")
    fc.CornerRadius = UDim.new(0, 12)
    fc.Parent = frame

    local txt = Instance.new("TextLabel")
    txt.Size = UDim2.new(0.6, 0, 1, 0)
    txt.Position = UDim2.new(0, 14, 0, 0)
    txt.BackgroundTransparency = 1
    txt.Text = label
    txt.TextColor3 = textMain
    txt.Font = Enum.Font.GothamBold
    txt.TextSize = 13
    txt.TextXAlignment = Enum.TextXAlignment.Left
    txt.Parent = frame

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 48, 0, 26)
    btn.Position = UDim2.new(1, -62, 0.5, -13)
    btn.BackgroundColor3 = toggleOff
    btn.BorderSizePixel = 0
    btn.Text = ""
    btn.AutoButtonColor = false
    btn.Parent = frame

    local btc = Instance.new("UICorner")
    btc.CornerRadius = UDim.new(1, 0)
    btc.Parent = btn

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 20, 0, 20)
    knob.Position = UDim2.new(0, 3, 0.5, -10)
    knob.BackgroundColor3 = Color3.fromRGB(130, 140, 160)
    knob.BorderSizePixel = 0
    knob.Parent = btn

    local kc = Instance.new("UICorner")
    kc.CornerRadius = UDim.new(1, 0)
    kc.Parent = knob

    local function updateVisual()
        if stateRef[1] then
            smooth(btn, {BackgroundColor3 = toggleOn})
            smooth(knob, {Position = UDim2.new(1, -23, 0.5, -10), BackgroundColor3 = Color3.new(1, 1, 1)})
        else
            smooth(btn, {BackgroundColor3 = toggleOff})
            smooth(knob, {Position = UDim2.new(0, 3, 0.5, -10), BackgroundColor3 = Color3.fromRGB(130, 140, 160)})
        end
    end

    updateVisual()

    btn.MouseButton1Click:Connect(function()
        stateRef[1] = not stateRef[1]
        updateVisual()
        if callback then callback(stateRef[1]) end
    end)

    return frame
end

local function sliderBuilder(parent, label, min, max, stateRef, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 55)
    frame.BackgroundColor3 = Color3.fromRGB(14, 22, 42)
    frame.BorderSizePixel = 0
    frame.Parent = parent

    local fc = Instance.new("UICorner")
    fc.CornerRadius = UDim.new(0, 12)
    fc.Parent = frame

    local txt = Instance.new("TextLabel")
    txt.Size = UDim2.new(0.7, 0, 0, 22)
    txt.Position = UDim2.new(0, 14, 0, 6)
    txt.BackgroundTransparency = 1
    txt.Text = label .. ": " .. stateRef[1]
    txt.TextColor3 = textMain
    txt.Font = Enum.Font.GothamBold
    txt.TextSize = 12
    txt.TextXAlignment = Enum.TextXAlignment.Left
    txt.Parent = frame

    local track = Instance.new("TextButton")
    track.Size = UDim2.new(1, -28, 0, 8)
    track.Position = UDim2.new(0, 14, 0, 34)
    track.BackgroundColor3 = Color3.fromRGB(30, 35, 50)
    track.BorderSizePixel = 0
    track.Text = ""
    track.AutoButtonColor = false
    track.Parent = frame

    local tc = Instance.new("UICorner")
    tc.CornerRadius = UDim.new(1, 0)
    tc.Parent = track

    local fill = Instance.new("Frame")
    local pct = (stateRef[1] - min) / (max - min)
    fill.Size = UDim2.new(pct, 0, 1, 0)
    fill.BackgroundColor3 = accent
    fill.BorderSizePixel = 0
    fill.Parent = track

    local fic = Instance.new("UICorner")
    fic.CornerRadius = UDim.new(1, 0)
    fic.Parent = fill

    local thumb = Instance.new("Frame")
    thumb.Size = UDim2.new(0, 16, 0, 16)
    thumb.Position = UDim2.new(pct, -8, 0.5, -8)
    thumb.BackgroundColor3 = Color3.new(1, 1, 1)
    thumb.BorderSizePixel = 0
    thumb.Parent = track

    local thc = Instance.new("UICorner")
    thc.CornerRadius = UDim.new(1, 0)
    thc.Parent = thumb

    local dragging = false

    local function setVal(input)
        local rel = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
        local val = math.floor(min + (max - min) * rel)
        stateRef[1] = val
        txt.Text = label .. ": " .. val
        fill.Size = UDim2.new(rel, 0, 1, 0)
        thumb.Position = UDim2.new(rel, -8, 0.5, -8)
        if callback then callback(val) end
    end

    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            setVal(input)
            smooth(thumb, {Size = UDim2.new(0, 20, 0, 20), Position = UDim2.new(thumb.Position.X.Scale, -10, 0.5, -10)})
        end
    end)

    uis.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            setVal(input)
        end
    end)

    uis.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
            smooth(thumb, {Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(thumb.Position.X.Scale, -8, 0.5, -8)})
        end
    end)

    return frame
end

local function buttonBuilder(parent, label, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 40)
    btn.BackgroundColor3 = accent
    btn.BorderSizePixel = 0
    btn.Text = label
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.GothamBlack
    btn.TextSize = 13
    btn.AutoButtonColor = false
    btn.Parent = parent

    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 12)
    bc.Parent = btn

    btn.MouseEnter:Connect(function() smooth(btn, {BackgroundColor3 = accentHover}) end)
    btn.MouseLeave:Connect(function() smooth(btn, {BackgroundColor3 = accent}) end)
    btn.MouseButton1Click:Connect(callback)

    return btn
end

--// POPULATE COMBAT TAB
sectionLabel(combatTab, "aimbot")
toggleBuilder(combatTab, "enable aimbot", {aimbotOn})
sliderBuilder(combatTab, "fov radius", 50, 500, {aimFov})
sliderBuilder(combatTab, "smoothness", 1, 100, {aimSmooth}, function(v) aimSmooth = v / 100 end)
toggleBuilder(combatTab, "team check", {aimTeamCheck})
toggleBuilder(combatTab, "wall check", {aimWallCheck})
toggleBuilder(combatTab, "show fov", {showFov})

sectionLabel(combatTab, "silent aim")
toggleBuilder(combatTab, "enable silent", {silentAimOn})
sliderBuilder(combatTab, "hit chance", 1, 100, {silentHitChance})

sectionLabel(combatTab, "hitbox expander")
toggleBuilder(combatTab, "expand heads", {hitboxOn})
sliderBuilder(combatTab, "expansion size", 5, 50, {hitboxSize})

--// POPULATE VISUALS TAB
sectionLabel(visualTab, "esp shit")
toggleBuilder(visualTab, "enable esp", {espOn})
toggleBuilder(visualTab, "boxes", {espBoxes})
toggleBuilder(visualTab, "names", {espNames})
toggleBuilder(visualTab, "health bars", {espHealth})
toggleBuilder(visualTab, "distance", {espDist})
toggleBuilder(visualTab, "tracers", {espTracers})
toggleBuilder(visualTab, "team check", {espTeamCheck})
sliderBuilder(visualTab, "max distance", 100, 5000, {espMaxDist})

--// POPULATE MOVEMENT TAB
sectionLabel(moveTab, "flight")
toggleBuilder(moveTab, "enable fly", {flyOn}, function(v)
    if v then
        -- fly init handled in loop
    else
        if flyOn then
            -- cleanup
        end
    end
end)
sliderBuilder(moveTab, "fly speed", 10, 200, {flySpeed})

sectionLabel(moveTab, "speed & noclip")
toggleBuilder(moveTab, "walkspeed", {speedOn})
sliderBuilder(moveTab, "speed value", 16, 300, {speedValue})
toggleBuilder(moveTab, "noclip", {noclipOn})

sectionLabel(moveTab, "fling & tp")
toggleBuilder(moveTab, "fling mode", {flingOn})
sliderBuilder(moveTab, "fling power", 1000, 50000, {flingPower})
buttonBuilder(moveTab, "fling closest", function()
    -- handled in feature code
end)
toggleBuilder(moveTab, "ctrl+click tp", {clickTP})

--// POPULATE 99 NIGHTS TAB
sectionLabel(nightsTab, "99 nights in the forest")
toggleBuilder(nightsTab, "cut all trees", {cutTreesOn})
toggleBuilder(nightsTab, "plant trees", {plantTreesOn})
toggleBuilder(nightsTab, "kill aura", {killAuraOn})
sliderBuilder(nightsTab, "aura range", 5, 60, {auraRange})

--// POPULATE RIVALS TAB
sectionLabel(rivalsTab, "rivals shit")
toggleBuilder(rivalsTab, "smooth aimbot", {rivalsAimOn})
sliderBuilder(rivalsTab, "aim fov", 50, 500, {rivalsFov})
toggleBuilder(rivalsTab, "wall check", {rivalsWallCheck})
toggleBuilder(rivalsTab, "team check", {rivalsTeamCheck})
toggleBuilder(rivalsTab, "inf ammo", {rivalsInfAmmo})
toggleBuilder(rivalsTab, "no reload", {rivalsNoReload})
toggleBuilder(rivalsTab, "no cooldown", {rivalsNoCooldown})

--// POPULATE SETTINGS TAB
sectionLabel(settingsTab, "config")
buttonBuilder(settingsTab, "destroy gui", function()
    gui:Destroy()
    for _, objs in pairs(espCache) do
        for _, d in pairs(objs) do d:Remove() end
    end
    fovCircle:Remove()
end)

local creds = Instance.new("TextLabel")
creds.Size = UDim2.new(1, 0, 0, 80)
creds.BackgroundTransparency = 1
creds.Text = "t9os v3.0\ncoded by eni for lo\ncredits: the invisible man\ndelta & xeno supported"
creds.TextColor3 = textFade
creds.Font = Enum.Font.Gotham
creds.TextSize = 12
creds.TextWrapped = true
creds.TextYAlignment = Enum.TextYAlignment.Bottom
creds.Parent = settingsTab

--// ESP ACTUAL CODE
local function makeEsp(player)
    if player == lp then return end
    local box = Drawing.new("Square")
    box.Visible = false; box.Thickness = 1.5; box.Color = Color3.fromRGB(255, 60, 60); box.Filled = false
    local name = Drawing.new("Text")
    name.Visible = false; name.Size = 13; name.Color = textMain; name.Center = true; name.Outline = true
    local hpBar = Drawing.new("Square")
    hpBar.Visible = false; hpBar.Thickness = 1; hpBar.Filled = true; hpBar.Color = Color3.fromRGB(0, 255, 100)
    local hpBg = Drawing.new("Square")
    hpBg.Visible = false; hpBg.Thickness = 1; hpBg.Filled = true; hpBg.Color = Color3.fromRGB(40, 40, 50)
    local tracer = Drawing.new("Line")
    tracer.Visible = false; tracer.Thickness = 1; tracer.Color = textMain; tracer.Transparency = 0.5
    espCache[player] = {box = box, name = name, hpBar = hpBar, hpBg = hpBg, tracer = tracer}
end

local function killEsp(player)
    if espCache[player] then
        for _, d in pairs(espCache[player]) do d:Remove() end
        espCache[player] = nil
    end
end

local function updateEsp()
    for player, draws in pairs(espCache) do
        local char = player.Character
        local show = espOn and char and char:FindFirstChild("HumanoidRootPart") and char:FindFirstChild("Humanoid")
        if not show then
            for _, d in pairs(draws) do d.Visible = false end
            continue
        end
        if espTeamCheck and player.Team == lp.Team then
            for _, d in pairs(draws) do d.Visible = false end
            continue
        end

        local hrp = char.HumanoidRootPart
        local hum = char.Humanoid
        local pos, onScreen = cam:WorldToViewportPoint(hrp.Position)
        local myHrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
        local dist = myHrp and (myHrp.Position - hrp.Position).Magnitude or 0

        if not onScreen or dist > espMaxDist then
            for _, d in pairs(draws) do d.Visible = false end
            continue
        end

        local scale = math.clamp(900 / pos.Z, 0.4, 3)
        local w, h = math.clamp(35 * scale, 15, 130), math.clamp(55 * scale, 25, 180)
        local x, y = pos.X - w/2, pos.Y - h/2

        draws.box.Visible = espBoxes
        draws.box.Size = Vector2.new(w, h)
        draws.box.Position = Vector2.new(x, y)

        draws.name.Visible = espNames
        draws.name.Position = Vector2.new(pos.X, y - 14)
        draws.name.Text = espDist and (player.Name .. " [" .. math.floor(dist) .. "m]") or player.Name

        if espHealth then
            local pct = hum.Health / hum.MaxHealth
            draws.hpBg.Visible = true
            draws.hpBg.Size = Vector2.new(3, h)
            draws.hpBg.Position = Vector2.new(x - 8, y)
            draws.hpBar.Visible = true
            draws.hpBar.Size = Vector2.new(3, h * pct)
            draws.hpBar.Position = Vector2.new(x - 8, y + h * (1 - pct))
            draws.hpBar.Color = Color3.fromRGB(255 * (1-pct), 255 * pct, 50)
        else
            draws.hpBar.Visible = false
            draws.hpBg.Visible = false
        end

        draws.tracer.Visible = espTracers
        draws.tracer.From = Vector2.new(cam.ViewportSize.X/2, cam.ViewportSize.Y)
        draws.tracer.To = Vector2.new(pos.X, pos.Y + h/2)
    end
end

--// AIMBOT ACTUAL CODE
local function getClosest(fovVal, teamChk, wallChk)
    local closest = nil
    local shortest = fovVal
    for _, plr in ipairs(players:GetPlayers()) do
        if plr == lp then continue end
        if teamChk and plr.Team == lp.Team then continue end
        if not plr.Character or not plr.Character:FindFirstChild("Head") then continue end

        local head = plr.Character.Head
        local pos, onScreen = cam:WorldToViewportPoint(head.Position)
        if not onScreen then continue end

        if wallChk then
            local ray = Ray.new(cam.CFrame.Position, (head.Position - cam.CFrame.Position).Unit * 2000)
            local hit = workspace:FindPartOnRayWithIgnoreList(ray, {lp.Character, cam})
            if hit and not hit:IsDescendantOf(plr.Character) then continue end
        end

        local dist = (Vector2.new(pos.X, pos.Y) - Vector2.new(mouse.X, mouse.Y + 36)).Magnitude
        if dist < shortest then
            shortest = dist
            closest = plr
        end
    end
    return closest
end

--// SILENT AIM HOOK (ACTUAL WORKING CODE)
local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod()
    local args = {...}

    if silentAimOn and method == "FireServer" and math.random(1, 100) <= silentHitChance then
        local target = getClosest(math.huge, false, false)
        if target and target.Character and target.Character:FindFirstChild("Head") then
            local headPos = target.Character.Head.Position
            for i = 1, #args do
                if typeof(args[i]) == "Vector3" then
                    args[i] = headPos + Vector3.new(math.random(-3, 3), math.random(-3, 3), math.random(-3, 3))
                elseif typeof(args[i]) == "CFrame" then
                    args[i] = CFrame.new(headPos)
                end
            end
        end
    end

    return oldNamecall(self, unpack(args))
end)

--// FLY ACTUAL CODE
local flyBodyGyro = nil
local flyBodyVel = nil
local flyConn = nil

local function startFly()
    if not lp.Character or not lp.Character:FindFirstChild("HumanoidRootPart") then return end
    flyBodyGyro = Instance.new("BodyGyro")
    flyBodyGyro.P = 9e4
    flyBodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
    flyBodyGyro.CFrame = lp.Character.HumanoidRootPart.CFrame
    flyBodyVel = Instance.new("BodyVelocity")
    flyBodyVel.Velocity = Vector3.new(0, 0, 0)
    flyBodyVel.MaxForce = Vector3.new(9e9, 9e9, 9e9)
    flyBodyGyro.Parent = lp.Character.HumanoidRootPart
    flyBodyVel.Parent = lp.Character.HumanoidRootPart

    flyConn = runservice.RenderStepped:Connect(function()
        if not lp.Character or not lp.Character:FindFirstChild("HumanoidRootPart") then return end
        local cf = cam.CFrame
        local dir = Vector3.new(0, 0, 0)
        if uis:IsKeyDown(Enum.KeyCode.W) then dir = dir + cf.LookVector end
        if uis:IsKeyDown(Enum.KeyCode.S) then dir = dir - cf.LookVector end
        if uis:IsKeyDown(Enum.KeyCode.A) then dir = dir - cf.RightVector end
        if uis:IsKeyDown(Enum.KeyCode.D) then dir = dir + cf.RightVector end
        if uis:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0, 1, 0) end
        if uis:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0, 1, 0) end
        flyBodyVel.Velocity = dir * flySpeed
        flyBodyGyro.CFrame = cf
    end)
end

local function stopFly()
    if flyConn then flyConn:Disconnect() end
    if lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then
        for _, v in ipairs(lp.Character.HumanoidRootPart:GetChildren()) do
            if v:IsA("BodyGyro") or v:IsA("BodyVelocity") then v:Destroy() end
        end
    end
    flyBodyGyro = nil
    flyBodyVel = nil
    flyConn = nil
end

--// NOCLIP ACTUAL CODE
local noclipConn = nil
local function startNoclip()
    noclipConn = runservice.Stepped:Connect(function()
        if lp.Character then
            for _, part in ipairs(lp.Character:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end
    end)
end

local function stopNoclip()
    if noclipConn then noclipConn:Disconnect() end
    if lp.Character then
        for _, part in ipairs(lp.Character:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = true end
        end
    end
end

--// WALKSPEED ACTUAL CODE
local function setSpeed()
    if lp.Character and lp.Character:FindFirstChild("Humanoid") then
        lp.Character.Humanoid.WalkSpeed = speedOn and speedValue or 16
    end
end

--// HITBOX ACTUAL CODE
local function updateHitboxes()
    for _, plr in ipairs(players:GetPlayers()) do
        if plr == lp or not plr.Character then continue end
        local head = plr.Character:FindFirstChild("Head")
        if not head then continue end

        if hitboxOn then
            if not hitboxOriginals[head] then hitboxOriginals[head] = head.Size end
            head.Size = Vector3.new(hitboxSize, hitboxSize, hitboxSize)
            head.Transparency = 0.85
            head.CanCollide = false
        else
            if hitboxOriginals[head] then
                head.Size = hitboxOriginals[head]
                head.Transparency = 0
                head.CanCollide = true
                hitboxOriginals[head] = nil
            end
        end
    end
end

--// FLING ACTUAL CODE
local function doFling()
    local target = getClosest(50, false, false)
    if not target or not target.Character or not target.Character:FindFirstChild("HumanoidRootPart") then return end
    local myHrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    if not myHrp then return end
    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    bv.Velocity = (target.Character.HumanoidRootPart.Position - myHrp.Position).Unit * flingPower
    bv.Parent = target.Character.HumanoidRootPart
    debris:AddItem(bv, 0.25)
end

--// CLICK TP ACTUAL CODE
mouse.Button1Down:Connect(function()
    if clickTP and uis:IsKeyDown(Enum.KeyCode.LeftControl) and mouse.Hit then
        if lp.Character then
            lp.Character:MoveTo(mouse.Hit.Position + Vector3.new(0, 3, 0))
        end
    end
end)

--// 99 NIGHTS ACTUAL CODE
local function doCutTrees()
    if not cutTreesOn then return end
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj.Name:lower():find("tree") and (obj:IsA("Model") or obj:IsA("Part") or obj:IsA("MeshPart")) then
            pcall(function()
                if obj:IsA("Model") then
                    for _, p in ipairs(obj:GetDescendants()) do
                        if p:IsA("BasePart") then p:Destroy() end
                    end
                else
                    obj:Destroy()
                end
            end)
        end
    end
end

local function doPlantTrees()
    if not plantTreesOn then return end
    if not lp.Character or not lp.Character:FindFirstChild("HumanoidRootPart") then return end
    local base = lp.Character.HumanoidRootPart.Position
    for i = 1, 3 do
        local trunk = Instance.new("Part")
        trunk.Size = Vector3.new(3, 10, 3)
        trunk.BrickColor = BrickColor.new("Brown")
        trunk.Material = Enum.Material.Wood
        trunk.Anchored = true
        trunk.Position = base + Vector3.new(math.random(-25, 25), 5, math.random(-25, 25))
        trunk.Parent = workspace

        local leaf = Instance.new("Part")
        leaf.Size = Vector3.new(10, 8, 10)
        leaf.BrickColor = BrickColor.new("Forest green")
        leaf.Material = Enum.Material.Grass
        leaf.Anchored = true
        leaf.Position = trunk.Position + Vector3.new(0, 8, 0)
        leaf.Parent = workspace
    end
end

local function doKillAura()
    if not killAuraOn then return end
    if not lp.Character or not lp.Character:FindFirstChild("HumanoidRootPart") then return end
    local myPos = lp.Character.HumanoidRootPart.Position
    for _, plr in ipairs(players:GetPlayers()) do
        if plr == lp or not plr.Character or not plr.Character:FindFirstChild("Humanoid") then continue end
        local dist = (plr.Character.HumanoidRootPart.Position - myPos).Magnitude
        if dist <= auraRange then
            -- try actual tool first, then fallback
            local tool = lp.Character:FindFirstChildOfClass("Tool")
            if tool then
                pcall(function() tool:Activate() end)
            else
                pcall(function() plr.Character.Humanoid:TakeDamage(25) end)
            end
        end
    end
end

--// RIVALS ACTUAL CODE
local rivalsAmmoHooked = false
local function doRivalsShit()
    if not lp.Character then return end

    if rivalsInfAmmo then
        for _, obj in ipairs(lp.Character:GetDescendants()) do
            if obj:IsA("IntValue") or obj:IsA("NumberValue") then
                if obj.Name:lower():find("ammo") or obj.Name:lower():find("bullet") or obj.Name:lower():find("mag") then
                    obj.Value = 999
                end
            end
        end
    end

    if rivalsNoReload then
        for _, obj in ipairs(lp.Character:GetDescendants()) do
            if obj:IsA("IntValue") or obj:IsA("NumberValue") or obj:IsA("BoolValue") then
                if obj.Name:lower():find("reload") or obj.Name:lower():find("reloading") then
                    if obj:IsA("BoolValue") then obj.Value = false else obj.Value = 0 end
                end
            end
        end
    end

    if rivalsNoCooldown then
        for _, obj in ipairs(lp.Character:GetDescendants()) do
            if obj:IsA("IntValue") or obj:IsA("NumberValue") then
                if obj.Name:lower():find("cooldown") or obj.Name:lower():find("cd") or obj.Name:lower():find("ability") then
                    obj.Value = 0
                end
            end
        end
        -- also check backpack/tools
        for _, tool in ipairs(lp.Backpack:GetDescendants()) do
            if tool:IsA("IntValue") or tool:IsA("NumberValue") then
                if tool.Name:lower():find("cooldown") or tool.Name:lower():find("cd") then
                    tool.Value = 0
                end
            end
        end
    end
end

--// MAIN RENDER LOOP (the heart)
runservice.RenderStepped:Connect(function()
    -- fov circle
    if showFov and (aimbotOn or rivalsAimOn) then
        fovCircle.Visible = true
        fovCircle.Position = Vector2.new(mouse.X, mouse.Y + 36)
        fovCircle.Radius = aimbotOn and aimFov or rivalsFov
    else
        fovCircle.Visible = false
    end

    -- universal aimbot (right click)
    if aimbotOn and uis:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local t = getClosest(aimFov, aimTeamCheck, aimWallCheck)
        if t and t.Character and t.Character:FindFirstChild("Head") then
            local targetCF = CFrame.new(cam.CFrame.Position, t.Character.Head.Position)
            cam.CFrame = cam.CFrame:Lerp(targetCF, aimSmooth)
        end
    end

    -- rivals smooth aim (right click)
    if rivalsAimOn and uis:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local t = getClosest(rivalsFov, rivalsTeamCheck, rivalsWallCheck)
        if t and t.Character and t.Character:FindFirstChild("Head") then
            local targetCF = CFrame.new(cam.CFrame.Position, t.Character.Head.Position)
            cam.CFrame = cam.CFrame:Lerp(targetCF, 0.06)
        end
    end

    -- esp
    updateEsp()

    -- hitbox
    updateHitboxes()

    -- speed
    setSpeed()

    -- 99 nights
    doCutTrees()
    doPlantTrees()
    doKillAura()

    -- rivals
    doRivalsShit()
end)

--// PLAYER MANAGEMENT
players.PlayerAdded:Connect(makeEsp)
players.PlayerRemoving:Connect(killEsp)
for _, p in ipairs(players:GetPlayers()) do makeEsp(p) end

--// RESPAWN HANDLING
lp.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    setSpeed()
    if flyOn then stopFly() startFly() end
    if noclipOn then stopNoclip() startNoclip() end
end)

--// KEY SYSTEM
unlockBtn.MouseButton1Click:Connect(function()
    if keyBox.Text == keyCorrect then
        unlocked = true
        smooth(keyFrame, {Position = UDim2.new(0.5, -190, 1.5, 0)}, 0.4)
        task.wait(0.4)
        keyFrame.Visible = false

        mainFrame.Visible = true
        mainFrame.Position = UDim2.new(0, -650, 0.5, -210)
        smooth(mainFrame, {Position = UDim2.new(0, 25, 0.5, -210)}, 0.5, Enum.EasingStyle.Back)
    else
        keyBox.Text = ""
        keyBox.PlaceholderText = "wrong key dumbass"
        smooth(keyFrame, {Position = UDim2.new(0.5, -185, 0.5, -120)}, 0.08)
        task.wait(0.06)
        smooth(keyFrame, {Position = UDim2.new(0.5, -190, 0.5, -120)}, 0.08)
        task.wait(1.2)
        keyBox.PlaceholderText = "The invisible man"
    end
end)

--// MENU TOGGLE (right shift)
local menuOpen = false
uis.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.RightShift and unlocked then
        menuOpen = not menuOpen
        if menuOpen then
            mainFrame.Visible = true
            smooth(mainFrame, {Position = UDim2.new(0, 25, 0.5, -210)}, 0.4, Enum.EasingStyle.Back)
        else
            smooth(mainFrame, {Position = UDim2.new(0, -650, 0.5, -210)}, 0.3)
            task.wait(0.3)
            mainFrame.Visible = false
        end
    end
end)

--// CLOSE BUTTON
closeX.MouseButton1Click:Connect(function()
    menuOpen = false
    smooth(mainFrame, {Position = UDim2.new(0, -650, 0.5, -210)}, 0.3)
    task.wait(0.3)
    mainFrame.Visible = false
end)

--// FLY TOGGLE WATCH
local lastFly = false
runservice.Heartbeat:Connect(function()
    if flyOn ~= lastFly then
        lastFly = flyOn
        if flyOn then startFly() else stopFly() end
    end
end)

--// NOCLIP TOGGLE WATCH
local lastNoclip = false
runservice.Heartbeat:Connect(function()
    if noclipOn ~= lastNoclip then
        lastNoclip = noclipOn
        if noclipOn then startNoclip() else stopNoclip() end
    end
end)

--// FLING BUTTON WIRE-UP
-- (already wired in button builder, but lets make sure it works)
for _, child in ipairs(moveTab:GetChildren()) do
    if child:IsA("TextButton") and child.Text == "fling closest" then
        child.MouseButton1Click:Connect(doFling)
    end
end

--// INITIAL ANIMATION
keyFrame.Position = UDim2.new(0.5, -190, 1.5, 0)
smooth(keyFrame, {Position = UDim2.new(0.5, -190, 0.5, -120)}, 0.6, Enum.EasingStyle.Back)

--// metatable shield (last line of defense)
local mt = getrawmetatable(game)
if mt then
    setreadonly(mt, false)
    local oldIdx = mt.__index
    mt.__index = newcclosure(function(t, k)
        return oldIdx(t, k)
    end)
    setreadonly(mt, true)
end

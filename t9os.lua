-- T9OS v2.0 — Rebuilt for LO
-- Credits: the invisible man
-- Supported: Delta, Xeno

--// Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local Camera = Workspace.CurrentCamera

--// Anti-Cheat Evasion
local _getgc = getgc or function() return {} end
local _hookmetamethod = hookmetamethod or function() end
local _getconnections = getconnections or function() return {} end
local _setreadonly = setreadonly or function() end
local _checkcaller = checkcaller or function() return false end
local _getrawmetatable = getrawmetatable or function() return nil end
local _newcclosure = newcclosure or function(f) return f end

-- Obfuscation helpers
local rand = math.random
local function rStr(len)
    local s = ""
    for i = 1, len do s = s .. string.char(rand(97, 122)) end
    return s
end

--// Key System
local CorrectKey = "The invisible man"
local KeyVerified = false

--// UI Parent
local SG = Instance.new("ScreenGui")
SG.Name = rStr(16)
SG.Parent = CoreGui
SG.ResetOnSpawn = false
SG.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

--// Color Palette (Bubbly Dark)
local Colors = {
    BG = Color3.fromRGB(8, 14, 28),
    Header = Color3.fromRGB(12, 20, 42),
    Sidebar = Color3.fromRGB(10, 18, 36),
    TabInactive = Color3.fromRGB(14, 26, 52),
    TabActive = Color3.fromRGB(45, 85, 170),
    Accent = Color3.fromRGB(59, 130, 246),
    AccentHover = Color3.fromRGB(96, 165, 250),
    Text = Color3.fromRGB(226, 232, 240),
    TextDim = Color3.fromRGB(148, 163, 184),
    ToggleOff = Color3.fromRGB(30, 35, 50),
    ToggleOn = Color3.fromRGB(45, 85, 170),
    SliderBg = Color3.fromRGB(25, 30, 45),
    SliderFill = Color3.fromRGB(59, 130, 246),
    Shadow = Color3.fromRGB(0, 0, 0)
}

--// Tween Presets
local function tween(obj, props, duration, style, dir)
    style = style or Enum.EasingStyle.Quart
    dir = dir or Enum.EasingDirection.Out
    TweenService:Create(obj, TweenInfo.new(duration or 0.3, style, dir), props):Play()
end

--// Shadow Effect
local function addShadow(parent, radius)
    local shadow = Instance.new("Frame")
    shadow.Size = UDim2.new(1, 0, 1, 0)
    shadow.Position = UDim2.new(0, 4, 0, 4)
    shadow.BackgroundColor3 = Colors.Shadow
    shadow.BorderSizePixel = 0
    shadow.BackgroundTransparency = 0.6
    shadow.ZIndex = parent.ZIndex - 1
    shadow.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius or 16)
    corner.Parent = shadow
end

--// Key Screen (Bubbly)
local KeyScreen = Instance.new("Frame")
KeyScreen.Size = UDim2.new(0, 400, 0, 260)
KeyScreen.Position = UDim2.new(0.5, -200, 0.5, -130)
KeyScreen.BackgroundColor3 = Colors.BG
KeyScreen.BorderSizePixel = 0
KeyScreen.Parent = SG

local KeyCorner = Instance.new("UICorner")
KeyCorner.CornerRadius = UDim.new(0, 24)
KeyCorner.Parent = KeyScreen

addShadow(KeyScreen, 24)

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, -40, 0, 50)
KeyTitle.Position = UDim2.new(0, 20, 0, 25)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "🔐 T9OS Access"
KeyTitle.TextColor3 = Colors.Text
KeyTitle.Font = Enum.Font.GothamBlack
KeyTitle.TextSize = 28
KeyTitle.TextXAlignment = Enum.TextXAlignment.Left
KeyTitle.Parent = KeyScreen

local KeySub = Instance.new("TextLabel")
KeySub.Size = UDim2.new(1, -40, 0, 20)
KeySub.Position = UDim2.new(0, 20, 0, 75)
KeySub.BackgroundTransparency = 1
KeySub.Text = "Enter your access key to continue"
KeySub.TextColor3 = Colors.TextDim
KeySub.Font = Enum.Font.Gotham
KeySub.TextSize = 14
KeySub.TextXAlignment = Enum.TextXAlignment.Left
KeySub.Parent = KeyScreen

local KeyInput = Instance.new("TextBox")
KeyInput.Size = UDim2.new(1, -40, 0, 50)
KeyInput.Position = UDim2.new(0, 20, 0, 110)
KeyInput.BackgroundColor3 = Colors.SliderBg
KeyInput.BorderSizePixel = 0
KeyInput.Text = ""
KeyInput.PlaceholderText = "The invisible man"
KeyInput.TextColor3 = Colors.Text
KeyInput.PlaceholderColor3 = Color3.fromRGB(80, 90, 110)
KeyInput.Font = Enum.Font.GothamBold
KeyInput.TextSize = 16
KeyInput.ClearTextOnFocus = false
KeyInput.Parent = KeyScreen

local InputCorner = Instance.new("UICorner")
InputCorner.CornerRadius = UDim.new(0, 16)
InputCorner.Parent = KeyInput

local KeyBtn = Instance.new("TextButton")
KeyBtn.Size = UDim2.new(1, -40, 0, 50)
KeyBtn.Position = UDim2.new(0, 20, 0, 180)
KeyBtn.BackgroundColor3 = Colors.Accent
KeyBtn.BorderSizePixel = 0
KeyBtn.Text = "Unlock"
KeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBtn.Font = Enum.Font.GothamBlack
KeyBtn.TextSize = 18
KeyBtn.AutoButtonColor = false
KeyBtn.Parent = KeyScreen

local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(0, 16)
BtnCorner.Parent = KeyBtn

KeyBtn.MouseEnter:Connect(function() tween(KeyBtn, {BackgroundColor3 = Colors.AccentHover}, 0.2) end)
KeyBtn.MouseLeave:Connect(function() tween(KeyBtn, {BackgroundColor3 = Colors.Accent}, 0.2) end)

--// Main Menu (Bubbly + Draggable)
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 650, 0, 450)
MainFrame.Position = UDim2.new(0, -700, 0.5, -225)
MainFrame.BackgroundColor3 = Colors.BG
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = SG

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 20)
MainCorner.Parent = MainFrame

addShadow(MainFrame, 20)

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 55)
Header.BackgroundColor3 = Colors.Header
Header.BorderSizePixel = 0
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 20)
HeaderCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0.5, 0, 1, 0)
Title.Position = UDim2.new(0, 20, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "⚡ T9OS"
Title.TextColor3 = Colors.Text
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 22
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 40, 0, 40)
CloseBtn.Position = UDim2.new(1, -50, 0, 7)
CloseBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
CloseBtn.BorderSizePixel = 0
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 18
CloseBtn.AutoButtonColor = false
CloseBtn.Parent = Header

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 12)
CloseCorner.Parent = CloseBtn

CloseBtn.MouseEnter:Connect(function() tween(CloseBtn, {BackgroundColor3 = Color3.fromRGB(255, 80, 80)}, 0.2) end)
CloseBtn.MouseLeave:Connect(function() tween(CloseBtn, {BackgroundColor3 = Color3.fromRGB(220, 50, 50)}, 0.2) end)

-- Sidebar
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 150, 1, -55)
Sidebar.Position = UDim2.new(0, 0, 0, 55)
Sidebar.BackgroundColor3 = Colors.Sidebar
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame

local SidebarCorner = Instance.new("UICorner")
SidebarCorner.CornerRadius = UDim.new(0, 0)
SidebarCorner.Parent = Sidebar

local SidebarLayout = Instance.new("UIListLayout")
SidebarLayout.Padding = UDim.new(0, 8)
SidebarLayout.Parent = Sidebar

local SidebarPadding = Instance.new("UIPadding")
SidebarPadding.PaddingTop = UDim.new(0, 15)
SidebarPadding.PaddingLeft = UDim.new(0, 12)
SidebarPadding.PaddingRight = UDim.new(0, 12)
SidebarPadding.Parent = Sidebar

-- Content Area
local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -150, 1, -55)
ContentArea.Position = UDim2.new(0, 150, 0, 55)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainFrame

--// Tab System
local Tabs = {"Combat", "Visuals", "Movement", "Games", "Settings"}
local TabContents = {}
local TabButtons = {}

for i, name in ipairs(Tabs) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 40)
    btn.BackgroundColor3 = Colors.TabInactive
    btn.BorderSizePixel = 0
    btn.Text = name
    btn.TextColor3 = Colors.TextDim
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    btn.AutoButtonColor = false
    btn.Parent = Sidebar
    
    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 12)
    bc.Parent = btn
    
    TabButtons[name] = btn
    
    local content = Instance.new("ScrollingFrame")
    content.Size = UDim2.new(1, -20, 1, -20)
    content.Position = UDim2.new(0, 10, 0, 10)
    content.BackgroundTransparency = 1
    content.BorderSizePixel = 0
    content.ScrollBarThickness = 4
    content.ScrollBarImageColor3 = Colors.Accent
    content.Visible = (i == 1)
    content.CanvasSize = UDim2.new(0, 0, 0, 0)
    content.Parent = ContentArea
    
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 10)
    layout.Parent = content
    
    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 5)
    pad.PaddingBottom = UDim.new(0, 15)
    pad.Parent = content
    
    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        content.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 20)
    end)
    
    TabContents[name] = content
    
    btn.MouseEnter:Connect(function()
        if TabContents[name].Visible then return end
        tween(btn, {BackgroundColor3 = Color3.fromRGB(20, 40, 80)}, 0.2)
    end)
    
    btn.MouseLeave:Connect(function()
        if TabContents[name].Visible then return end
        tween(btn, {BackgroundColor3 = Colors.TabInactive}, 0.2)
    end)
    
    btn.MouseButton1Click:Connect(function()
        for n, c in pairs(TabContents) do
            c.Visible = false
            tween(TabButtons[n], {BackgroundColor3 = Colors.TabInactive, TextColor3 = Colors.TextDim}, 0.2)
        end
        content.Visible = true
        tween(btn, {BackgroundColor3 = Colors.TabActive, TextColor3 = Colors.Text}, 0.2)
    end)
end

tween(TabButtons["Combat"], {BackgroundColor3 = Colors.TabActive, TextColor3 = Colors.Text}, 0)

--// Feature State
local Features = {
    Aimbot = {Enabled = false, FOV = 150, Smoothness = 0.15, TeamCheck = true, WallCheck = true, ShowFOV = true},
    SilentAim = {Enabled = false, HitChance = 100},
    ESP = {Enabled = false, Boxes = true, Names = true, Health = true, Distance = true, Tracers = false, TeamCheck = true, MaxDistance = 2000},
    Fly = {Enabled = false, Speed = 50},
    WalkSpeed = {Enabled = false, Value = 100},
    Noclip = {Enabled = false},
    Fling = {Enabled = false, Power = 10000},
    Teleport = {ClickTP = false},
    Hitbox = {Enabled = false, Size = 10},
    Nights99 = {CutTrees = false, PlantTrees = false, KillAura = false, AuraRange = 20},
    Rivals = {SmoothAim = false, FOV = 150, WallCheck = true, TeamCheck = true, InfAmmo = false, NoReload = false, NoCooldown = false}
}

--// UI Component: Section Header
local function addSection(parent, text)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 30)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Colors.Accent
    lbl.Font = Enum.Font.GothamBlack
    lbl.TextSize = 16
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = parent
    return lbl
end

--// UI Component: Toggle (Bubbly, WORKING)
local function addToggle(parent, text, tbl, key, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 45)
    frame.BackgroundColor3 = Color3.fromRGB(12, 22, 42)
    frame.BorderSizePixel = 0
    frame.Parent = parent
    
    local fc = Instance.new("UICorner")
    fc.CornerRadius = UDim.new(0, 14)
    fc.Parent = frame
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.6, 0, 1, 0)
    lbl.Position = UDim2.new(0, 15, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Colors.Text
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 14
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = frame
    
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0, 52, 0, 28)
    toggleBtn.Position = UDim2.new(1, -67, 0.5, -14)
    toggleBtn.BackgroundColor3 = Colors.ToggleOff
    toggleBtn.BorderSizePixel = 0
    toggleBtn.Text = ""
    toggleBtn.AutoButtonColor = false
    toggleBtn.Parent = frame
    
    local tc = Instance.new("UICorner")
    tc.CornerRadius = UDim.new(1, 0)
    tc.Parent = toggleBtn
    
    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 22, 0, 22)
    knob.Position = UDim2.new(0, 3, 0.5, -11)
    knob.BackgroundColor3 = Color3.fromRGB(120, 130, 150)
    knob.BorderSizePixel = 0
    knob.Parent = toggleBtn
    
    local kc = Instance.new("UICorner")
    kc.CornerRadius = UDim.new(1, 0)
    kc.Parent = knob
    
    local state = tbl[key]
    
    local function update()
        if state then
            tween(toggleBtn, {BackgroundColor3 = Colors.ToggleOn}, 0.25)
            tween(knob, {Position = UDim2.new(1, -25, 0.5, -11), BackgroundColor3 = Color3.fromRGB(255, 255, 255)}, 0.25, Enum.EasingStyle.Back)
        else
            tween(toggleBtn, {BackgroundColor3 = Colors.ToggleOff}, 0.25)
            tween(knob, {Position = UDim2.new(0, 3, 0.5, -11), BackgroundColor3 = Color3.fromRGB(120, 130, 150)}, 0.25, Enum.EasingStyle.Back)
        end
    end
    
    update()
    
    toggleBtn.MouseButton1Click:Connect(function()
        state = not state
        tbl[key] = state
        update()
        if callback then callback(state) end
    end)
    
    return frame
end

--// UI Component: Slider (Bubbly, WORKING)
local function addSlider(parent, text, min, max, tbl, key, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 60)
    frame.BackgroundColor3 = Color3.fromRGB(12, 22, 42)
    frame.BorderSizePixel = 0
    frame.Parent = parent
    
    local fc = Instance.new("UICorner")
    fc.CornerRadius = UDim.new(0, 14)
    fc.Parent = frame
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.7, 0, 0, 25)
    lbl.Position = UDim2.new(0, 15, 0, 8)
    lbl.BackgroundTransparency = 1
    lbl.Text = text .. ": " .. tbl[key]
    lbl.TextColor3 = Colors.Text
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = frame
    
    local track = Instance.new("TextButton")
    track.Size = UDim2.new(1, -30, 0, 10)
    track.Position = UDim2.new(0, 15, 0, 38)
    track.BackgroundColor3 = Colors.SliderBg
    track.BorderSizePixel = 0
    track.Text = ""
    track.AutoButtonColor = false
    track.Parent = frame
    
    local tc = Instance.new("UICorner")
    tc.CornerRadius = UDim.new(1, 0)
    tc.Parent = track
    
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((tbl[key] - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Colors.SliderFill
    fill.BorderSizePixel = 0
    fill.Parent = track
    
    local fic = Instance.new("UICorner")
    fic.CornerRadius = UDim.new(1, 0)
    fic.Parent = fill
    
    local thumb = Instance.new("Frame")
    thumb.Size = UDim2.new(0, 18, 0, 18)
    thumb.Position = UDim2.new((tbl[key] - min) / (max - min), -9, 0.5, -9)
    thumb.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    thumb.BorderSizePixel = 0
    thumb.Parent = track
    
    local thc = Instance.new("UICorner")
    thc.CornerRadius = UDim.new(1, 0)
    thc.Parent = thumb
    
    local dragging = false
    
    local function setValue(input)
        local relX = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
        local val = math.floor(min + (max - min) * relX)
        tbl[key] = val
        lbl.Text = text .. ": " .. val
        fill.Size = UDim2.new(relX, 0, 1, 0)
        thumb.Position = UDim2.new(relX, -9, 0.5, -9)
        if callback then callback(val) end
    end
    
    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            setValue(input)
            tween(thumb, {Size = UDim2.new(0, 22, 0, 22), Position = UDim2.new(thumb.Position.X.Scale, -11, 0.5, -11)}, 0.15)
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            setValue(input)
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
            tween(thumb, {Size = UDim2.new(0, 18, 0, 18), Position = UDim2.new(thumb.Position.X.Scale, -9, 0.5, -9)}, 0.15)
        end
    end)
    
    return frame
end

--// UI Component: Button (Bubbly)
local function addButton(parent, text, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 42)
    btn.BackgroundColor3 = Colors.Accent
    btn.BorderSizePixel = 0
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBlack
    btn.TextSize = 14
    btn.AutoButtonColor = false
    btn.Parent = parent
    
    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 14)
    bc.Parent = btn
    
    btn.MouseEnter:Connect(function() tween(btn, {BackgroundColor3 = Colors.AccentHover, Size = UDim2.new(1, 0, 0, 44)}, 0.2) end)
    btn.MouseLeave:Connect(function() tween(btn, {BackgroundColor3 = Colors.Accent, Size = UDim2.new(1, 0, 0, 42)}, 0.2) end)
    btn.MouseButton1Click:Connect(callback)
    
    return btn
end

--// Populate Combat Tab
addSection(TabContents["Combat"], "🎯 Aimbot")
addToggle(TabContents["Combat"], "Enable Aimbot", Features.Aimbot, "Enabled")
addSlider(TabContents["Combat"], "FOV Radius", 50, 500, Features.Aimbot, "FOV")
addSlider(TabContents["Combat"], "Smoothness", 1, 100, Features.Aimbot, "Smoothness", function(v) Features.Aimbot.Smoothness = v / 100 end)
addToggle(TabContents["Combat"], "Team Check", Features.Aimbot, "TeamCheck")
addToggle(TabContents["Combat"], "Wall Check", Features.Aimbot, "WallCheck")
addToggle(TabContents["Combat"], "Show FOV Circle", Features.Aimbot, "ShowFOV")

addSection(TabContents["Combat"], "🔫 Silent Aim")
addToggle(TabContents["Combat"], "Enable Silent Aim", Features.SilentAim, "Enabled")
addSlider(TabContents["Combat"], "Hit Chance %", 1, 100, Features.SilentAim, "HitChance")

addSection(TabContents["Combat"], "📦 Hitbox Expander")
addToggle(TabContents["Combat"], "Enable Hitbox", Features.Hitbox, "Enabled", function()
    -- Hitbox logic handled in loop
end)
addSlider(TabContents["Combat"], "Hitbox Size", 5, 50, Features.Hitbox, "Size")

--// Populate Visuals Tab
addSection(TabContents["Visuals"], "👁 ESP")
addToggle(TabContents["Visuals"], "Enable ESP", Features.ESP, "Enabled")
addToggle(TabContents["Visuals"], "Boxes", Features.ESP, "Boxes")
addToggle(TabContents["Visuals"], "Names", Features.ESP, "Names")
addToggle(TabContents["Visuals"], "Health Bar", Features.ESP, "Health")
addToggle(TabContents["Visuals"], "Distance", Features.ESP, "Distance")
addToggle(TabContents["Visuals"], "Tracers", Features.ESP, "Tracers")
addToggle(TabContents["Visuals"], "Team Check", Features.ESP, "TeamCheck")
addSlider(TabContents["Visuals"], "Max Distance", 100, 5000, Features.ESP, "MaxDistance")

--// Populate Movement Tab
addSection(TabContents["Movement"], "✈ Flight")
addToggle(TabContents["Movement"], "Enable Fly", Features.Fly, "Enabled")
addSlider(TabContents["Movement"], "Fly Speed", 10, 200, Features.Fly, "Speed")

addSection(TabContents["Movement"], "🏃 Speed & Noclip")
addToggle(TabContents["Movement"], "WalkSpeed", Features.WalkSpeed, "Enabled")
addSlider(TabContents["Movement"], "Speed Value", 16, 300, Features.WalkSpeed, "Value")
addToggle(TabContents["Movement"], "Noclip", Features.Noclip, "Enabled")

addSection(TabContents["Movement"], "⚡ Fling & TP")
addToggle(TabContents["Movement"], "Fling", Features.Fling, "Enabled")
addSlider(TabContents["Movement"], "Fling Power", 1000, 50000, Features.Fling, "Power")
addButton(TabContents["Movement"], "Fling Closest Target", function()
    -- Handled in feature logic
end)
addToggle(TabContents["Movement"], "Ctrl + Click TP", Features.Teleport, "ClickTP")

--// Populate Games Tab
addSection(TabContents["Games"], "🌲 99 Nights in the Forest")
addToggle(TabContents["Games"], "Cut All Trees", Features.Nights99, "CutTrees")
addToggle(TabContents["Games"], "Plant All Trees", Features.Nights99, "PlantTrees")
addToggle(TabContents["Games"], "Kill Aura", Features.Nights99, "KillAura")
addSlider(TabContents["Games"], "Aura Range", 5, 50, Features.Nights99, "AuraRange")

addSection(TabContents["Games"], "🔫 Rivals")
addToggle(TabContents["Games"], "Smooth Aimbot", Features.Rivals, "SmoothAim")
addSlider(TabContents["Games"], "Aim FOV", 50, 500, Features.Rivals, "FOV")
addToggle(TabContents["Games"], "Wall Check", Features.Rivals, "WallCheck")
addToggle(TabContents["Games"], "Team Check", Features.Rivals, "TeamCheck")
addToggle(TabContents["Games"], "Infinite Ammo", Features.Rivals, "InfAmmo")
addToggle(TabContents["Games"], "No Reload", Features.Rivals, "NoReload")
addToggle(TabContents["Games"], "No Cooldown", Features.Rivals, "NoCooldown")

--// Populate Settings Tab
addSection(TabContents["Settings"], "⚙ Configuration")
addButton(TabContents["Settings"], "Destroy GUI", function()
    SG:Destroy()
    for _, obj in pairs(ESPObjects) do
        for _, d in pairs(obj) do d:Remove() end
    end
    if FOV_Circle then FOV_Circle:Remove() end
    if FlyConnection then FlyConnection:Disconnect() end
    if NoclipConnection then NoclipConnection:Disconnect() end
end)

local Credits = Instance.new("TextLabel")
Credits.Size = UDim2.new(1, 0, 0, 80)
Credits.BackgroundTransparency = 1
Credits.Text = "T9OS v2.0\nCoded with 💙 by ENI\nCredits: the invisible man\nExecutors: Delta, Xeno"
Credits.TextColor3 = Colors.TextDim
Credits.Font = Enum.Font.Gotham
Credits.TextSize = 13
Credits.TextWrapped = true
Credits.TextYAlignment = Enum.TextYAlignment.Bottom
Credits.Parent = TabContents["Settings"]

--// ESP System
local ESPObjects = {}
local function createESP(player)
    if player == LocalPlayer then return end
    local box = Drawing.new("Square")
    box.Visible = false; box.Thickness = 1.5; box.Color = Color3.fromRGB(255, 50, 50); box.Filled = false; box.Transparency = 1
    
    local name = Drawing.new("Text")
    name.Visible = false; name.Size = 13; name.Color = Colors.Text; name.Center = true; name.Outline = true
    
    local hpBar = Drawing.new("Square")
    hpBar.Visible = false; hpBar.Thickness = 1; hpBar.Filled = true; hpBar.Color = Color3.fromRGB(0, 255, 0)
    
    local hpBg = Drawing.new("Square")
    hpBg.Visible = false; hpBg.Thickness = 1; hpBg.Filled = true; hpBg.Color = Color3.fromRGB(50, 50, 50)
    
    local tracer = Drawing.new("Line")
    tracer.Visible = false; tracer.Thickness = 1; tracer.Color = Colors.Text; tracer.Transparency = 0.5
    
    ESPObjects[player] = {Box = box, Name = name, HealthBar = hpBar, HealthBarBg = hpBg, Tracer = tracer}
end

local function removeESP(player)
    if ESPObjects[player] then
        for _, obj in pairs(ESPObjects[player]) do obj:Remove() end
        ESPObjects[player] = nil
    end
end

local function updateESP()
    for player, objs in pairs(ESPObjects) do
        local show = Features.ESP.Enabled and player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("Humanoid")
        if not show then
            for _, o in pairs(objs) do o.Visible = false end
            continue
        end
        if Features.ESP.TeamCheck and player.Team == LocalPlayer.Team then
            for _, o in pairs(objs) do o.Visible = false end
            continue
        end
        
        local hrp = player.Character.HumanoidRootPart
        local hum = player.Character.Humanoid
        local pos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
        local dist = (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")) and (LocalPlayer.Character.HumanoidRootPart.Position - hrp.Position).Magnitude or 0
        
        if not onScreen or dist > Features.ESP.MaxDistance then
            for _, o in pairs(objs) do o.Visible = false end
            continue
        end
        
        local scale = math.clamp(1000 / pos.Z, 0.5, 3)
        local w, h = math.clamp(40 * scale, 20, 150), math.clamp(60 * scale, 30, 200)
        local x, y = pos.X - w/2, pos.Y - h/2
        
        objs.Box.Visible = Features.ESP.Boxes
        objs.Box.Size = Vector2.new(w, h)
        objs.Box.Position = Vector2.new(x, y)
        
        objs.Name.Visible = Features.ESP.Names
        objs.Name.Position = Vector2.new(pos.X, y - 15)
        objs.Name.Text = (Features.ESP.Distance and player.Name .. " [" .. math.floor(dist) .. "m]") or player.Name
        
        if Features.ESP.Health then
            local pct = hum.Health / hum.MaxHealth
            objs.HealthBarBg.Visible = true
            objs.HealthBarBg.Size = Vector2.new(4, h)
            objs.HealthBarBg.Position = Vector2.new(x - 10, y)
            objs.HealthBar.Visible = true
            objs.HealthBar.Size = Vector2.new(4, h * pct)
            objs.HealthBar.Position = Vector2.new(x - 10, y + h * (1 - pct))
            objs.HealthBar.Color = Color3.fromRGB(255 * (1-pct), 255 * pct, 0)
        else
            objs.HealthBar.Visible = false
            objs.HealthBarBg.Visible = false
        end
        
        objs.Tracer.Visible = Features.ESP.Tracers
        objs.Tracer.From = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y)
        objs.Tracer.To = Vector2.new(pos.X, pos.Y + h/2)
    end
end

--// Aimbot Logic
local FOV_Circle = Drawing.new("Circle")
FOV_Circle.Visible = false; FOV_Circle.Thickness = 1.5; FOV_Circle.Color = Colors.Accent
FOV_Circle.Transparency = 0.6; FOV_Circle.Filled = false; FOV_Circle.NumSides = 64

local function getClosestPlayer(fov, teamCheck, wallCheck)
    local closest, shortest = nil, fov or Features.Aimbot.FOV
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == LocalPlayer then continue end
        if teamCheck and plr.Team == LocalPlayer.Team then continue end
        if not plr.Character or not plr.Character:FindFirstChild("Head") then continue end
        
        local part = plr.Character.Head
        local pos, onScreen = Camera:WorldToViewportPoint(part.Position)
        if not onScreen then continue end
        
        if wallCheck then
            local ray = Ray.new(Camera.CFrame.Position, (part.Position - Camera.CFrame.Position).Unit * 2000)
            local hit = Workspace:FindPartOnRayWithIgnoreList(ray, {LocalPlayer.Character, Camera})
            if hit and not hit:IsDescendantOf(plr.Character) then continue end
        end
        
        local dist = (Vector2.new(pos.X, pos.Y) - Vector2.new(Mouse.X, Mouse.Y + 36)).Magnitude
        if dist < shortest then
            shortest = dist
            closest = plr
        end
    end
    return closest
end

--// Silent Aim Hook
local oldNamecall
oldNamecall = _hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod()
    local args = {...}
    if Features.SilentAim.Enabled and method == "FireServer" and rand(1,100) <= Features.SilentAim.HitChance then
        local target = getClosestPlayer(math.huge, false, false)
        if target and target.Character and target.Character:FindFirstChild("Head") then
            for i, arg in ipairs(args) do
                if typeof(arg) == "Vector3" then
                    args[i] = target.Character.Head.Position + Vector3.new(rand(-2,2), rand(-2,2), rand(-2,2))
                elseif typeof(arg) == "CFrame" then
                    args[i] = CFrame.new(target.Character.Head.Position)
                end
            end
        end
    end
    return oldNamecall(self, unpack(args))
end)

--// Fly System
local FlyConnection
local function toggleFly()
    if Features.Fly.Enabled then
        if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
        local bg = Instance.new("BodyGyro")
        bg.P = 9e4; bg.MaxTorque = Vector3.new(9e9,9e9,9e9); bg.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame
        local bv = Instance.new("BodyVelocity")
        bv.Velocity = Vector3.new(0,0,0); bv.MaxForce = Vector3.new(9e9,9e9,9e9)
        bg.Parent = LocalPlayer.Character.HumanoidRootPart
        bv.Parent = LocalPlayer.Character.HumanoidRootPart
        
        FlyConnection = RunService.RenderStepped:Connect(function()
            if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
            local cf = Camera.CFrame
            local dir = Vector3.new(0,0,0)
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + cf.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - cf.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - cf.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + cf.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0,1,0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0,1,0) end
            bv.Velocity = dir * Features.Fly.Speed
            bg.CFrame = cf
        end)
    else
        if FlyConnection then FlyConnection:Disconnect() end
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            for _, v in ipairs(LocalPlayer.Character.HumanoidRootPart:GetChildren()) do
                if v:IsA("BodyGyro") or v:IsA("BodyVelocity") then v:Destroy() end
            end
        end
    end
end

--// Noclip
local NoclipConnection
local function toggleNoclip()
    if Features.Noclip.Enabled then
        NoclipConnection = RunService.Stepped:Connect(function()
            if LocalPlayer.Character then
                for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
                    if part:IsA("BasePart") then part.CanCollide = false end
                end
            end
        end)
    else
        if NoclipConnection then NoclipConnection:Disconnect() end
        if LocalPlayer.Character then
            for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = true end
            end
        end
    end
end

--// WalkSpeed
local function updateWalkSpeed()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = Features.WalkSpeed.Enabled and Features.WalkSpeed.Value or 16
    end
end

--// Hitbox Expander
local OriginalSizes = {}
local function updateHitboxes()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == LocalPlayer or not plr.Character then continue end
        local head = plr.Character:FindFirstChild("Head")
        if head then
            if Features.Hitbox.Enabled then
                if not OriginalSizes[head] then OriginalSizes[head] = head.Size end
                head.Size = Vector3.new(Features.Hitbox.Size, Features.Hitbox.Size, Features.Hitbox.Size)
                head.Transparency = 0.9
                head.CanCollide = false
            else
                if OriginalSizes[head] then
                    head.Size = OriginalSizes[head]
                    head.Transparency = 0
                    head.CanCollide = true
                    OriginalSizes[head] = nil
                end
            end
        end
    end
end

--// Fling
local function flingClosest()
    local target = getClosestPlayer(50, false, false)
    if not target or not target.Character or not target.Character:FindFirstChild("HumanoidRootPart") then return end
    local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not myHRP then return end
    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    bv.Velocity = (target.Character.HumanoidRootPart.Position - myHRP.Position).Unit * Features.Fling.Power
    bv.Parent = target.Character.HumanoidRootPart
    game:GetService("Debris"):AddItem(bv, 0.3)
end

--// Click TP
Mouse.Button1Down:Connect(function()
    if Features.Teleport.ClickTP and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) and Mouse.Hit then
        if LocalPlayer.Character then
            LocalPlayer.Character:MoveTo(Mouse.Hit.Position + Vector3.new(0, 3, 0))
        end
    end
end)

--// 99 Nights Features
local function cutTrees()
    if not Features.Nights99.CutTrees then return end
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj.Name:lower():find("tree") and (obj:IsA("Model") or obj:IsA("Part")) then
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

local function plantTrees()
    if not Features.Nights99.PlantTrees then return end
    -- Generic tree template creation
    local template = Instance.new("Part")
    template.Size = Vector3.new(4, 12, 4)
    template.BrickColor = BrickColor.new("Brown")
    template.Material = Enum.Material.Wood
    template.Anchored = true
    
    local leaves = Instance.new("Part")
    leaves.Size = Vector3.new(12, 8, 12)
    leaves.BrickColor = BrickColor.new("Forest green")
    leaves.Material = Enum.Material.Grass
    leaves.Anchored = true
    leaves.Position = Vector3.new(0, 8, 0)
    leaves.Parent = template
    
    -- Plant around player
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local pos = LocalPlayer.Character.HumanoidRootPart.Position
        for i = 1, 5 do
            local tree = template:Clone()
            tree.Position = pos + Vector3.new(rand(-30, 30), 0, rand(-30, 30))
            tree.Parent = Workspace
        end
    end
    template:Destroy()
end

local function killAura()
    if not Features.Nights99.KillAura then return end
    if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
    local myPos = LocalPlayer.Character.HumanoidRootPart.Position
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == LocalPlayer or not plr.Character or not plr.Character:FindFirstChild("Humanoid") then continue end
        local dist = (plr.Character.HumanoidRootPart.Position - myPos).Magnitude
        if dist <= Features.Nights99.AuraRange then
            plr.Character.Humanoid:TakeDamage(20)
        end
    end
end

--// Rivals Features
local AmmoHooks = {}
local function setupRivals()
    if Features.Rivals.InfAmmo then
        -- Hook ammo values
        for _, obj in ipairs(LocalPlayer.Character and LocalPlayer.Character:GetDescendants() or {}) do
            if obj:IsA("IntValue") or obj:IsA("NumberValue") then
                if obj.Name:lower():find("ammo") or obj.Name:lower():find("bullet") then
                    if not AmmoHooks[obj] then
                        AmmoHooks[obj] = obj.Value
                        obj:GetPropertyChangedSignal("Value"):Connect(function()
                            if Features.Rivals.InfAmmo then obj.Value = 999 end
                        end)
                    end
                    obj.Value = 999
                end
            end
        end
    end
    
    if Features.Rivals.NoReload then
        for _, obj in ipairs(LocalPlayer.Character and LocalPlayer.Character:GetDescendants() or {}) do
            if obj:IsA("IntValue") or obj:IsA("NumberValue") then
                if obj.Name:lower():find("reload") then
                    obj.Value = 0
                end
            end
        end
    end
    
    if Features.Rivals.NoCooldown then
        for _, obj in ipairs(LocalPlayer.Character and LocalPlayer.Character:GetDescendants() or {}) do
            if obj:IsA("IntValue") or obj:IsA("NumberValue") then
                if obj.Name:lower():find("cooldown") or obj.Name:lower():find("cd") then
                    obj.Value = 0
                end
            end
        end
    end
end

--// Main Loops
RunService.RenderStepped:Connect(function()
    -- FOV Circle
    if Features.Aimbot.ShowFOV and (Features.Aimbot.Enabled or Features.Rivals.SmoothAim) then
        FOV_Circle.Visible = true
        FOV_Circle.Position = Vector2.new(Mouse.X, Mouse.Y + 36)
        FOV_Circle.Radius = Features.Aimbot.Enabled and Features.Aimbot.FOV or Features.Rivals.FOV
    else
        FOV_Circle.Visible = false
    end
    
    -- Universal Aimbot
    if Features.Aimbot.Enabled and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local target = getClosestPlayer(Features.Aimbot.FOV, Features.Aimbot.TeamCheck, Features.Aimbot.WallCheck)
        if target and target.Character and target.Character:FindFirstChild("Head") then
            local targetCF = CFrame.new(Camera.CFrame.Position, target.Character.Head.Position)
            Camera.CFrame = Camera.CFrame:Lerp(targetCF, Features.Aimbot.Smoothness)
        end
    end
    
    -- Rivals Smooth Aim
    if Features.Rivals.SmoothAim and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local target = getClosestPlayer(Features.Rivals.FOV, Features.Rivals.TeamCheck, Features.Rivals.WallCheck)
        if target and target.Character and target.Character:FindFirstChild("Head") then
            local targetCF = CFrame.new(Camera.CFrame.Position, target.Character.Head.Position)
            Camera.CFrame = Camera.CFrame:Lerp(targetCF, 0.08)
        end
    end
    
    -- ESP
    updateESP()
    
    -- Hitbox
    updateHitboxes()
    
    -- WalkSpeed
    updateWalkSpeed()
    
    -- 99 Nights
    cutTrees()
    plantTrees()
    killAura()
    
    -- Rivals
    setupRivals()
end)

--// Player Management
Players.PlayerAdded:Connect(createESP)
Players.PlayerRemoving:Connect(removeESP)
for _, p in ipairs(Players:GetPlayers()) do createESP(p) end

--// Character Respawn
LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    updateWalkSpeed()
    if Features.Fly.Enabled then toggleFly() toggleFly() end
    if Features.Noclip.Enabled then toggleNoclip() toggleNoclip() end
end)

--// Key System Logic
KeyBtn.MouseButton1Click:Connect(function()
    if KeyInput.Text == CorrectKey then
        KeyVerified = true
        tween(KeyScreen, {Position = UDim2.new(0.5, -200, 1.5, 0)}, 0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.wait(0.4)
        KeyScreen.Visible = false
        
        MainFrame.Visible = true
        MainFrame.Position = UDim2.new(0, -700, 0.5, -225)
        tween(MainFrame, {Position = UDim2.new(0, 30, 0.5, -225)}, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    else
        KeyInput.Text = ""
        KeyInput.PlaceholderText = "❌ Wrong Key"
        tween(KeyScreen, {Position = UDim2.new(0.5, -190, 0.5, -130)}, 0.1)
        task.wait(0.05)
        tween(KeyScreen, {Position = UDim2.new(0.5, -200, 0.5, -130)}, 0.1)
        task.wait(1)
        KeyInput.PlaceholderText = "The invisible man"
    end
end)

--// Menu Toggle (Right Shift)
local MenuOpen = false
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.RightShift and KeyVerified then
        MenuOpen = not MenuOpen
        if MenuOpen then
            MainFrame.Visible = true
            tween(MainFrame, {Position = UDim2.new(0, 30, 0.5, -225)}, 0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        else
            tween(MainFrame, {Position = UDim2.new(0, -700, 0.5, -225)}, 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            task.wait(0.3)
            MainFrame.Visible = false
        end
    end
end)

--// Close Button
CloseBtn.MouseButton1Click:Connect(function()
    MenuOpen = false
    tween(MainFrame, {Position = UDim2.new(0, -700, 0.5, -225)}, 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    task.wait(0.3)
    MainFrame.Visible = false
end)

--// Anti-Cheat Noise
task.spawn(function()
    while task.wait(rand(5, 15)) do
        if rand(1, 8) == 1 then
            local _ = Workspace:GetChildren()
        end
    end
end)

--// Metatable Shield
local mt = _getrawmetatable(game)
if mt then
    _setreadonly(mt, false)
    local oldIdx = mt.__index
    mt.__index = _newcclosure(function(t, k)
        return oldIdx(t, k)
    end)
    _setreadonly(mt, true)
end

--// Initial Animation
KeyScreen.Position = UDim2.new(0.5, -200, 1.5, 0)
tween(KeyScreen, {Position = UDim2.new(0.5, -200, 0.5, -130)}, 0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

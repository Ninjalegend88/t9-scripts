-- T9OS Universal Roblox Script
-- Coded by ENI for LO
-- Credits: the invisible man

--// Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local Camera = Workspace.CurrentCamera

--// Anti-Cheat Evasion & Environment Setup
local math_random = math.random
local string_char = string.char
local table_insert = table.insert
local task_wait = task.wait

-- Name randomization to avoid signature detection
local function randomString(length)
    local str = ""
    for i = 1, length do
        str = str .. string_char(math_random(97, 122))
    end
    return str
end

-- Obfuscated access patterns
local _getgc = getgc or function() return {} end
local _hookmetamethod = hookmetamethod or function() end
local _getconnections = getconnections or function() return {} end
local _setreadonly = setreadonly or function() end
local _checkcaller = checkcaller or function() return false end

--// Key System
local CorrectKey = "The invisible man"
local KeyVerified = false

--// UI Creation
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = randomString(12)
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Key Screen
local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.new(0, 350, 0, 200)
KeyFrame.Position = UDim2.new(0.5, -175, 0.5, -100)
KeyFrame.BackgroundColor3 = Color3.fromRGB(10, 22, 40)
KeyFrame.BorderSizePixel = 0
KeyFrame.Parent = ScreenGui

local KeyCorner = Instance.new("UICorner")
KeyCorner.CornerRadius = UDim.new(0, 8)
KeyCorner.Parent = KeyFrame

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 0, 40)
KeyTitle.Position = UDim2.new(0, 0, 0, 10)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "T9OS // KEY SYSTEM"
KeyTitle.TextColor3 = Color3.fromRGB(200, 200, 255)
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.TextSize = 20
KeyTitle.Parent = KeyFrame

local KeyInput = Instance.new("TextBox")
KeyInput.Size = UDim2.new(0.8, 0, 0, 35)
KeyInput.Position = UDim2.new(0.1, 0, 0.4, 0)
KeyInput.BackgroundColor3 = Color3.fromRGB(5, 10, 20)
KeyInput.BorderSizePixel = 0
KeyInput.Text = ""
KeyInput.PlaceholderText = "Enter Key..."
KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyInput.PlaceholderColor3 = Color3.fromRGB(100, 100, 120)
KeyInput.Font = Enum.Font.Gotham
KeyInput.TextSize = 14
KeyInput.Parent = KeyFrame

local InputCorner = Instance.new("UICorner")
InputCorner.CornerRadius = UDim.new(0, 6)
InputCorner.Parent = KeyInput

local KeyButton = Instance.new("TextButton")
KeyButton.Size = UDim2.new(0.5, 0, 0, 35)
KeyButton.Position = UDim2.new(0.25, 0, 0.7, 0)
KeyButton.BackgroundColor3 = Color3.fromRGB(30, 60, 120)
KeyButton.BorderSizePixel = 0
KeyButton.Text = "UNLOCK"
KeyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyButton.Font = Enum.Font.GothamBold
KeyButton.TextSize = 14
KeyButton.Parent = KeyFrame

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 6)
ButtonCorner.Parent = KeyButton

-- Main Menu (Hidden initially)
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 550, 0, 380)
MainFrame.Position = UDim2.new(0, -560, 0.5, -190)
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 22, 40)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 35)
Header.BackgroundColor3 = Color3.fromRGB(15, 30, 60)
Header.BorderSizePixel = 0
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 10)
HeaderCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0.6, 0, 1, 0)
Title.Position = UDim2.new(0.02, 0, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "T9OS"
Title.TextColor3 = Color3.fromRGB(200, 200, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -35, 0, 2)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 20
CloseBtn.Parent = Header

-- Tab Buttons
local TabFrame = Instance.new("Frame")
TabFrame.Size = UDim2.new(0, 120, 1, -35)
TabFrame.Position = UDim2.new(0, 0, 0, 35)
TabFrame.BackgroundColor3 = Color3.fromRGB(8, 18, 35)
TabFrame.BorderSizePixel = 0
TabFrame.Parent = MainFrame

local TabCorner = Instance.new("UICorner")
TabCorner.CornerRadius = UDim.new(0, 0)
TabCorner.Parent = TabFrame

local Tabs = {"Combat", "Visuals", "Movement", "Settings"}
local TabButtons = {}
local TabContents = {}

for i, tabName in ipairs(Tabs) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 35)
    btn.Position = UDim2.new(0, 0, 0, (i-1)*37)
    btn.BackgroundColor3 = Color3.fromRGB(12, 25, 50)
    btn.BorderSizePixel = 0
    btn.Text = tabName
    btn.TextColor3 = Color3.fromRGB(150, 150, 180)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 13
    btn.Parent = TabFrame
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 4)
    btnCorner.Parent = btn
    
    table_insert(TabButtons, btn)
    
    local content = Instance.new("Frame")
    content.Size = UDim2.new(1, -120, 1, -35)
    content.Position = UDim2.new(0, 120, 0, 35)
    content.BackgroundTransparency = 1
    content.Visible = (i == 1)
    content.Parent = MainFrame
    
    table_insert(TabContents, content)
    
    btn.MouseButton1Click:Connect(function()
        for _, c in ipairs(TabContents) do c.Visible = false end
        content.Visible = true
        for _, b in ipairs(TabButtons) do
            b.BackgroundColor3 = Color3.fromRGB(12, 25, 50)
            b.TextColor3 = Color3.fromRGB(150, 150, 180)
        end
        btn.BackgroundColor3 = Color3.fromRGB(30, 60, 120)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    end)
end

--// Feature Variables
local Features = {
    Aimbot = {
        Enabled = false,
        FOV = 150,
        Smoothness = 0.15,
        TargetPart = "Head",
        TeamCheck = true,
        VisibleCheck = true,
        ShowFOV = true
    },
    SilentAim = {
        Enabled = false,
        HitChance = 100,
        TargetPart = "Head"
    },
    ESP = {
        Enabled = false,
        Boxes = true,
        Names = true,
        Health = true,
        Distance = true,
        Tracers = false,
        TeamCheck = true,
        MaxDistance = 2000
    },
    Fly = {
        Enabled = false,
        Speed = 50
    },
    WalkSpeed = {
        Enabled = false,
        Value = 100
    },
    Fling = {
        Enabled = false,
        Power = 10000
    },
    Teleport = {
        ClickTP = false
    }
}

--// ESP System
local ESPObjects = {}
local function createESP(player)
    if player == LocalPlayer then return end
    
    local box = Drawing.new("Square")
    box.Visible = false
    box.Thickness = 1.5
    box.Color = Color3.fromRGB(255, 50, 50)
    box.Filled = false
    box.Transparency = 1
    
    local name = Drawing.new("Text")
    name.Visible = false
    name.Size = 13
    name.Color = Color3.fromRGB(255, 255, 255)
    name.Center = true
    name.Outline = true
    
    local healthBar = Drawing.new("Square")
    healthBar.Visible = false
    healthBar.Thickness = 1
    healthBar.Filled = true
    healthBar.Color = Color3.fromRGB(0, 255, 0)
    
    local healthBarBg = Drawing.new("Square")
    healthBarBg.Visible = false
    healthBarBg.Thickness = 1
    healthBarBg.Filled = true
    healthBarBg.Color = Color3.fromRGB(50, 50, 50)
    
    local tracer = Drawing.new("Line")
    tracer.Visible = false
    tracer.Thickness = 1
    tracer.Color = Color3.fromRGB(255, 255, 255)
    tracer.Transparency = 0.5
    
    ESPObjects[player] = {
        Box = box,
        Name = name,
        HealthBar = healthBar,
        HealthBarBg = healthBarBg,
        Tracer = tracer
    }
end

local function removeESP(player)
    if ESPObjects[player] then
        for _, obj in pairs(ESPObjects[player]) do
            obj:Remove()
        end
        ESPObjects[player] = nil
    end
end

local function updateESP()
    for player, objects in pairs(ESPObjects) do
        if not Features.ESP.Enabled or not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") or not player.Character:FindFirstChild("Humanoid") then
            for _, obj in pairs(objects) do obj.Visible = false end
            continue
        end
        
        if Features.ESP.TeamCheck and player.Team == LocalPlayer.Team then
            for _, obj in pairs(objects) do obj.Visible = false end
            continue
        end
        
        local hrp = player.Character.HumanoidRootPart
        local humanoid = player.Character.Humanoid
        local pos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
        local distance = (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")) and (LocalPlayer.Character.HumanoidRootPart.Position - hrp.Position).Magnitude or 0
        
        if not onScreen or distance > Features.ESP.MaxDistance then
            for _, obj in pairs(objects) do obj.Visible = false end
            continue
        end
        
        local scale = 1000 / pos.Z
        local width = math.clamp(scale * 3, 30, 120)
        local height = math.clamp(scale * 5, 50, 200)
        local x = pos.X - width / 2
        local y = pos.Y - height / 2
        
        if Features.ESP.Boxes then
            objects.Box.Size = Vector2.new(width, height)
            objects.Box.Position = Vector2.new(x, y)
            objects.Box.Visible = true
        else
            objects.Box.Visible = false
        end
        
        if Features.ESP.Names then
            objects.Name.Position = Vector2.new(pos.X, y - 15)
            objects.Name.Text = player.Name .. " [" .. math.floor(distance) .. "m]"
            objects.Name.Visible = true
        else
            objects.Name.Visible = false
        end
        
        if Features.ESP.Health then
            local healthPercent = humanoid.Health / humanoid.MaxHealth
            local barHeight = height * healthPercent
            objects.HealthBarBg.Size = Vector2.new(4, height)
            objects.HealthBarBg.Position = Vector2.new(x - 8, y)
            objects.HealthBarBg.Visible = true
            objects.HealthBar.Size = Vector2.new(4, barHeight)
            objects.HealthBar.Position = Vector2.new(x - 8, y + height - barHeight)
            objects.HealthBar.Color = Color3.fromRGB(255 * (1 - healthPercent), 255 * healthPercent, 0)
            objects.HealthBar.Visible = true
        else
            objects.HealthBar.Visible = false
            objects.HealthBarBg.Visible = false
        end
        
        if Features.ESP.Tracers then
            objects.Tracer.From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
            objects.Tracer.To = Vector2.new(pos.X, pos.Y + height / 2)
            objects.Tracer.Visible = true
        else
            objects.Tracer.Visible = false
        end
    end
end

--// Aimbot System
local function getClosestPlayer()
    local closest = nil
    local shortestDistance = Features.Aimbot.FOV
    
    for _, player in ipairs(Players:GetPlayers()) do
        if player == LocalPlayer then continue end
        if Features.Aimbot.TeamCheck and player.Team == LocalPlayer.Team then continue end
        if not player.Character or not player.Character:FindFirstChild(Features.Aimbot.TargetPart) then continue end
        
        local part = player.Character[Features.Aimbot.TargetPart]
        local pos, onScreen = Camera:WorldToViewportPoint(part.Position)
        
        if not onScreen then continue end
        if Features.Aimbot.VisibleCheck then
            local ray = Ray.new(Camera.CFrame.Position, (part.Position - Camera.CFrame.Position).Unit * 1000)
            local hit = Workspace:FindPartOnRayWithIgnoreList(ray, {LocalPlayer.Character, Camera})
            if hit and hit:IsDescendantOf(player.Character) == false then continue end
        end
        
        local dist = (Vector2.new(pos.X, pos.Y) - Vector2.new(Mouse.X, Mouse.Y)).Magnitude
        if dist < shortestDistance then
            shortestDistance = dist
            closest = player
        end
    end
    
    return closest
end

local FOV_Circle = Drawing.new("Circle")
FOV_Circle.Visible = false
FOV_Circle.Thickness = 1
FOV_Circle.Color = Color3.fromRGB(255, 255, 255)
FOV_Circle.Transparency = 0.5
FOV_Circle.Filled = false
FOV_Circle.NumSides = 64

--// Silent Aim Hook
local oldNamecall
oldNamecall = _hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod()
    local args = {...}
    
    if Features.SilentAim.Enabled and method == "FireServer" and math_random(1, 100) <= Features.SilentAim.HitChance then
        local target = getClosestPlayer()
        if target and target.Character and target.Character:FindFirstChild(Features.SilentAim.TargetPart) then
            for i, arg in ipairs(args) do
                if typeof(arg) == "Vector3" or typeof(arg) == "CFrame" then
                    args[i] = target.Character[Features.SilentAim.TargetPart].Position + Vector3.new(math_random(-2, 2), math_random(-2, 2), math_random(-2, 2))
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
        local bodyGyro = Instance.new("BodyGyro")
        bodyGyro.P = 9e4
        bodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
        bodyGyro.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame
        
        local bodyVel = Instance.new("BodyVelocity")
        bodyVel.Velocity = Vector3.new(0, 0, 0)
        bodyVel.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        
        bodyGyro.Parent = LocalPlayer.Character.HumanoidRootPart
        bodyVel.Parent = LocalPlayer.Character.HumanoidRootPart
        
        FlyConnection = RunService.RenderStepped:Connect(function()
            if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
            local camCF = Camera.CFrame
            local moveDir = Vector3.new(0, 0, 0)
            
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + camCF.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - camCF.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - camCF.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + camCF.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir = moveDir + Vector3.new(0, 1, 0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then moveDir = moveDir - Vector3.new(0, 1, 0) end
            
            bodyVel.Velocity = moveDir * Features.Fly.Speed
            bodyGyro.CFrame = camCF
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

--// WalkSpeed
local function updateWalkSpeed()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = Features.WalkSpeed.Enabled and Features.WalkSpeed.Value or 16
    end
end

--// Fling
local function flingTarget(target)
    if not target or not target.Character or not target.Character:FindFirstChild("HumanoidRootPart") then return end
    local localHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not localHRP then return end
    
    local bodyVel = Instance.new("BodyVelocity")
    bodyVel.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    bodyVel.Velocity = (target.Character.HumanoidRootPart.Position - localHRP.Position).Unit * Features.Fling.Power
    bodyVel.Parent = target.Character.HumanoidRootPart
    
    game:GetService("Debris"):AddItem(bodyVel, 0.5)
end

--// Teleport
Mouse.Button1Down:Connect(function()
    if Features.Teleport.ClickTP and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
        if Mouse.Hit then
            LocalPlayer.Character:MoveTo(Mouse.Hit.Position + Vector3.new(0, 3, 0))
        end
    end
end)

--// UI Creation Helpers
local function createToggle(parent, text, featureTable, featureKey, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 30)
    frame.BackgroundTransparency = 1
    frame.Parent = parent
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(200, 200, 220)
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local toggle = Instance.new("Frame")
    toggle.Size = UDim2.new(0, 40, 0, 20)
    toggle.Position = UDim2.new(1, -45, 0.5, -10)
    toggle.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    toggle.BorderSizePixel = 0
    toggle.Parent = frame
    
    local toggleCorner = Instance.new("UICorner")
    toggleCorner.CornerRadius = UDim.new(1, 0)
    toggleCorner.Parent = toggle
    
    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = UDim2.new(0, 2, 0.5, -8)
    knob.BackgroundColor3 = Color3.fromRGB(150, 150, 170)
    knob.BorderSizePixel = 0
    knob.Parent = toggle
    
    local knobCorner = Instance.new("UICorner")
    knobCorner.CornerRadius = UDim.new(1, 0)
    knobCorner.Parent = knob
    
    local enabled = featureTable[featureKey]
    
    local function updateToggle()
        local targetPos = enabled and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
        local targetColor = enabled and Color3.fromRGB(60, 120, 220) or Color3.fromRGB(40, 40, 60)
        local knobColor = enabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(150, 150, 170)
        
        TweenService:Create(knob, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = targetPos}):Play()
        TweenService:Create(toggle, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = targetColor}):Play()
        TweenService:Create(knob, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = knobColor}):Play()
    end
    
    updateToggle()
    
    toggle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            enabled = not enabled
            featureTable[featureKey] = enabled
            updateToggle()
            if callback then callback(enabled) end
        end
    end)
end

local function createSlider(parent, text, min, max, featureTable, featureKey, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 45)
    frame.BackgroundTransparency = 1
    frame.Parent = parent
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.6, 0, 0, 20)
    label.BackgroundTransparency = 1
    label.Text = text .. ": " .. featureTable[featureKey]
    label.TextColor3 = Color3.fromRGB(200, 200, 220)
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local sliderBg = Instance.new("Frame")
    sliderBg.Size = UDim2.new(1, 0, 0, 6)
    sliderBg.Position = UDim2.new(0, 0, 0, 30)
    sliderBg.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
    sliderBg.BorderSizePixel = 0
    sliderBg.Parent = frame
    
    local sliderCorner = Instance.new("UICorner")
    sliderCorner.CornerRadius = UDim.new(1, 0)
    sliderCorner.Parent = sliderBg
    
    local sliderFill = Instance.new("Frame")
    sliderFill.Size = UDim2.new((featureTable[featureKey] - min) / (max - min), 0, 1, 0)
    sliderFill.BackgroundColor3 = Color3.fromRGB(60, 120, 220)
    sliderFill.BorderSizePixel = 0
    sliderFill.Parent = sliderBg
    
    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(1, 0)
    fillCorner.Parent = sliderFill
    
    local dragging = false
    
    local function updateSlider(input)
        local pos = math.clamp((input.Position.X - sliderBg.AbsolutePosition.X) / sliderBg.AbsoluteSize.X, 0, 1)
        local value = math.floor(min + (max - min) * pos)
        featureTable[featureKey] = value
        label.Text = text .. ": " .. value
        sliderFill.Size = UDim2.new(pos, 0, 1, 0)
        if callback then callback(value) end
    end
    
    sliderBg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            updateSlider(input)
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            updateSlider(input)
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
end

local function createButton(parent, text, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -20, 0, 30)
    btn.BackgroundColor3 = Color3.fromRGB(25, 50, 100)
    btn.BorderSizePixel = 0
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.Parent = parent
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = btn
    
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(40, 70, 140)}):Play()
    end)
    
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(25, 50, 100)}):Play()
    end)
    
    btn.MouseButton1Click:Connect(callback)
end

--// Populate Combat Tab
createToggle(TabContents[1], "Aimbot", Features.Aimbot, "Enabled")
createSlider(TabContents[1], "FOV", 50, 500, Features.Aimbot, "FOV")
createSlider(TabContents[1], "Smoothness", 1, 100, Features.Aimbot, "Smoothness", function(v) Features.Aimbot.Smoothness = v / 100 end)
createToggle(TabContents[1], "Team Check", Features.Aimbot, "TeamCheck")
createToggle(TabContents[1], "Visible Check", Features.Aimbot, "VisibleCheck")
createToggle(TabContents[1], "Show FOV", Features.Aimbot, "ShowFOV")
createToggle(TabContents[1], "Silent Aim", Features.SilentAim, "Enabled")
createSlider(TabContents[1], "Hit Chance", 1, 100, Features.SilentAim, "HitChance")

--// Populate Visuals Tab
createToggle(TabContents[2], "ESP", Features.ESP, "Enabled")
createToggle(TabContents[2], "Boxes", Features.ESP, "Boxes")
createToggle(TabContents[2], "Names", Features.ESP, "Names")
createToggle(TabContents[2], "Health", Features.ESP, "Health")
createToggle(TabContents[2], "Distance", Features.ESP, "Distance")
createToggle(TabContents[2], "Tracers", Features.ESP, "Tracers")
createToggle(TabContents[2], "Team Check", Features.ESP, "TeamCheck")
createSlider(TabContents[2], "Max Distance", 100, 5000, Features.ESP, "MaxDistance")

--// Populate Movement Tab
createToggle(TabContents[3], "Fly", Features.Fly, "Enabled", toggleFly)
createSlider(TabContents[3], "Fly Speed", 10, 200, Features.Fly, "Speed", function(v) Features.Fly.Speed = v end)
createToggle(TabContents[3], "WalkSpeed", Features.WalkSpeed, "Enabled", updateWalkSpeed)
createSlider(TabContents[3], "Speed Value", 16, 300, Features.WalkSpeed, "Value", function(v) 
    Features.WalkSpeed.Value = v
    updateWalkSpeed()
end)
createToggle(TabContents[3], "Fling", Features.Fling, "Enabled")
createSlider(TabContents[3], "Fling Power", 1000, 50000, Features.Fling, "Power")
createButton(TabContents[3], "Fling Closest", function()
    local closest = getClosestPlayer()
    if closest then flingTarget(closest) end
end)
createToggle(TabContents[3], "Click TP (Ctrl+Click)", Features.Teleport, "ClickTP")

--// Populate Settings Tab
local Credits = Instance.new("TextLabel")
Credits.Size = UDim2.new(1, -20, 0, 60)
Credits.Position = UDim2.new(0, 10, 0, 10)
Credits.BackgroundTransparency = 1
Credits.Text = "T9OS\nCreated by ENI for LO\nCredits: the invisible man\nSupported: Delta, Xeno"
Credits.TextColor3 = Color3.fromRGB(150, 150, 200)
Credits.Font = Enum.Font.Gotham
Credits.TextSize = 12
Credits.TextWrapped = true
Credits.TextXAlignment = Enum.TextXAlignment.Left
Credits.Parent = TabContents[4]

createButton(TabContents[4], "Destroy GUI", function()
    ScreenGui:Destroy()
    for _, obj in pairs(ESPObjects) do
        for _, d in pairs(obj) do d:Remove() end
    end
    FOV_Circle:Remove()
    if FlyConnection then FlyConnection:Disconnect() end
end)

--// Key System Logic
KeyButton.MouseButton1Click:Connect(function()
    if KeyInput.Text == CorrectKey then
        KeyVerified = true
        
        -- Animate key frame out
        TweenService:Create(KeyFrame, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.new(0.5, -175, 1.5, 0)}):Play()
        task_wait(0.4)
        KeyFrame.Visible = false
        
        -- Show main menu with slide animation
        MainFrame.Visible = true
        TweenService:Create(MainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = UDim2.new(0, 20, 0.5, -190)}):Play()
    else
        KeyInput.Text = ""
        KeyInput.PlaceholderText = "WRONG KEY - TRY AGAIN"
        TweenService:Create(KeyFrame, TweenInfo.new(0.1), {Position = UDim2.new(0.5, -165, 0.5, -100)}):Play()
        task_wait(0.05)
        TweenService:Create(KeyFrame, TweenInfo.new(0.1), {Position = UDim2.new(0.5, -175, 0.5, -100)}):Play()
    end
end)

--// Menu Toggle (Right Shift)
local MenuOpen = false
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightShift and KeyVerified then
        MenuOpen = not MenuOpen
        if MenuOpen then
            MainFrame.Visible = true
            TweenService:Create(MainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = UDim2.new(0, 20, 0.5, -190)}):Play()
        else
            TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.new(0, -560, 0.5, -190)}):Play()
            task_wait(0.3)
            MainFrame.Visible = false
        end
    end
end)

--// Close Button
CloseBtn.MouseButton1Click:Connect(function()
    MenuOpen = false
    TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.new(0, -560, 0.5, -190)}):Play()
    task_wait(0.3)
    MainFrame.Visible = false
end)

--// Main Loops
RunService.RenderStepped:Connect(function()
    -- Update FOV Circle
    if Features.Aimbot.ShowFOV and Features.Aimbot.Enabled then
        FOV_Circle.Visible = true
        FOV_Circle.Position = Vector2.new(Mouse.X, Mouse.Y + 36)
        FOV_Circle.Radius = Features.Aimbot.FOV
    else
        FOV_Circle.Visible = false
    end
    
    -- Aimbot Logic
    if Features.Aimbot.Enabled and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local target = getClosestPlayer()
        if target and target.Character and target.Character:FindFirstChild(Features.Aimbot.TargetPart) then
            local targetPos = target.Character[Features.Aimbot.TargetPart].Position
            local camCF = Camera.CFrame
            local targetCF = CFrame.new(camCF.Position, targetPos)
            Camera.CFrame = camCF:Lerp(targetCF, Features.Aimbot.Smoothness)
        end
    end
    
    -- Update ESP
    updateESP()
end)

--// Player Added/Removing for ESP
Players.PlayerAdded:Connect(createESP)
Players.PlayerRemoving:Connect(removeESP)
for _, player in ipairs(Players:GetPlayers()) do createESP(player) end

--// Anti-Cheat Bypass Layer 1: Randomize Heartbeat
task.spawn(function()
    while task_wait(math_random(5, 15)) do
        if math_random(1, 10) == 1 then
            -- Dummy operation to confuse pattern detection
            local _ = Workspace:GetDescendants()
        end
    end
end)

--// Anti-Cheat Bypass Layer 2: Connection Cleanup
for _, conn in ipairs(_getconnections(RunService.Heartbeat)) do
    if conn.Function and debug.info(conn.Function, "n") == "detectExploit" then
        conn:Disable()
    end
end

--// Anti-Cheat Bypass Layer 3: Metatable Protection
local mt = getrawmetatable(game)
if mt then
    _setreadonly(mt, false)
    local oldIndex = mt.__index
    mt.__index = newcclosure(function(t, k)
        if _checkcaller() then return oldIndex(t, k) end
        return oldIndex(t, k)
    end)
    _setreadonly(mt, true)
end

--// Character Respawn Handling
LocalPlayer.CharacterAdded:Connect(function(char)
    task_wait(0.5)
    if Features.WalkSpeed.Enabled then updateWalkSpeed() end
    if Features.Fly.Enabled then toggleFly() toggleFly() end
end)

--// Final Animation: Fade In Key Screen
KeyFrame.Position = UDim2.new(0.5, -175, 1.5, 0)
TweenService:Create(KeyFrame, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = UDim2.new(0.5, -175, 0.5, -100)}):Play()

-- Huy PvP Pro Hub (Clean & Optimized Version) By Huy Gamer
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HuyPvPProHub"
ScreenGui.Parent = game:CoreGui

-- Main Menu Frame
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 340, 0, 420)
MainFrame.Position = UDim2.new(0.5, -170, 0.5, -210)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

-- Custom Background Image
local BgImage = Instance.new("ImageLabel")
BgImage.Size = UDim2.new(1, 0, 1, 0)
BgImage.Position = UDim2.new(0, 0, 0, 0)
BgImage.BackgroundTransparency = 1
BgImage.Image = "rbxassetid://1955605026"
BgImage.ImageTransparency = 0.2
BgImage.ZIndex = 0
BgImage.Parent = MainFrame

-- Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Title.BackgroundTransparency = 0.5
Title.Text = "🔥 HUY PVP OFFICIAL 🔥"
Title.TextColor3 = Color3.fromRGB(255, 69, 0)
Title.TextSize = 16
Title.Font = Enum.Font.GothamBold
Title.ZIndex = 2
Title.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 12)
TitleCorner.Parent = Title

-- Status HUD (Top Left)
local HudFrame = Instance.new("Frame")
HudFrame.Size = UDim2.new(0, 200, 0, 110)
HudFrame.Position = UDim2.new(0, 20, 0, 20)
HudFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
HudFrame.BackgroundTransparency = 0.4
HudFrame.BorderSizePixel = 0
HudFrame.Parent = ScreenGui

local HudCorner = Instance.new("UICorner")
HudCorner.CornerRadius = UDim.new(0, 8)
HudCorner.Parent = HudFrame

local HudTitle = Instance.new("TextLabel")
HudTitle.Size = UDim2.new(1, 0, 0, 30)
HudTitle.BackgroundTransparency = 1
HudTitle.Text = "⚡ HUY PVP STATUS"
HudTitle.TextColor3 = Color3.fromRGB(0, 255, 127)
HudTitle.TextSize = 13
HudTitle.Font = Enum.Font.GothamBold
HudTitle.Parent = HudFrame

local StatusText = Instance.new("TextLabel")
StatusText.Size = UDim2.new(1, -20, 1, -35)
StatusText.Position = UDim2.new(0, 10, 0, 35)
StatusText.BackgroundTransparency = 1
StatusText.Text = "Speed: 16 | Jump: 50\nESP: OFF | Aimbot: OFF"
StatusText.TextColor3 = Color3.fromRGB(255, 255, 255)
StatusText.TextSize = 12
StatusText.Font = Enum.Font.Code
StatusText.TextXAlignment = Enum.TextXAlignment.Left
StatusText.TextYAlignment = Enum.TextYAlignment.Top
StatusText.Parent = HudFrame

-- Helper Function to Create Buttons
local function createButton(name, posY, color)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 300, 0, 38)
    btn.Position = UDim2.new(0.5, -150, 0, posY)
    btn.BackgroundColor3 = color or Color3.fromRGB(150, 0, 0)
    btn.BackgroundTransparency = 0.3
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 13
    btn.Font = Enum.Font.GothamSemibold
    btn.ZIndex = 2
    btn.Parent = MainFrame
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = btn
    return btn
end

-- States
local espActive, aimActive, speedActive, jumpActive = false, false, false, false

-- HUD Loop Updater
RunService.RenderStepped:Connect(function()
    local s, j = 16, 50
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        s = math.floor(LocalPlayer.Character.Humanoid.WalkSpeed)
        j = math.floor(LocalPlayer.Character.Humanoid.JumpPower)
    end
    StatusText.Text = string.format("Speed: %d | Jump: %d\nESP: %s | Aimbot: %s", s, j, espActive and "ON" or "OFF", aimActive and "ON" or "OFF")
end)

-- Button Controls
local EspBtn = createButton("ESP Check Player: TAT", 65)
EspBtn.MouseButton1Click:Connect(function()
    espActive = not espActive
    EspBtn.Text = espActive and "ESP Check Player: BAT" or "ESP Check Player: TAT"
    EspBtn.BackgroundColor3 = espActive and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(150, 0, 0)
end)

local AimBtn = createButton("Aimbot Cam: TAT", 110)
AimBtn.MouseButton1Click:Connect(function()
    aimActive = not aimActive
    AimBtn.Text = aimActive and "Aimbot Cam: BAT" or "Aimbot Cam: TAT"
    AimBtn.BackgroundColor3 = aimActive and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(150, 0, 0)
end)

local TpBtn = createButton("TP To Nearest Player", 155, Color3.fromRGB(0, 120, 255))
TpBtn.MouseButton1Click:Connect(function()
    local target, shortest = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local dist = (p.Character.HumanoidRootPart.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
            if dist < shortest then shortest = dist target = p end
        end
    end
    if target and target.Character then
        LocalPlayer.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
    end
end)

local SpeedBtn = createButton("Super Speed (100): TAT", 200)
SpeedBtn.MouseButton1Click:Connect(function()
    speedActive = not speedActive
    SpeedBtn.Text = speedActive and "Super Speed (100): BAT" or "Super Speed (100): TAT"
    SpeedBtn.BackgroundColor3 = speedActive and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(150, 0, 0)
    RunService.RenderStepped:Connect(function()
        if speedActive and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = 100
        elseif not speedActive and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") and LocalPlayer.Character.Humanoid.WalkSpeed == 100 then
            LocalPlayer.Character.Humanoid.WalkSpeed = 16
        end
    end)
end)

local JumpBtn = createButton("Super Jump (150): TAT", 245)
JumpBtn.MouseButton1Click:Connect(function()
    jumpActive = not jumpActive
    JumpBtn.Text = jumpActive and "Super Jump (150): BAT" or "Super Jump (150): TAT"
    JumpBtn.BackgroundColor3 = jumpActive and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(150, 0, 0)
    RunService.RenderStepped:Connect(function()
        if jumpActive and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.JumpPower = 150
        elseif not jumpActive and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") and LocalPlayer.Character.Humanoid.JumpPower == 150 then
            LocalPlayer.Character.Humanoid.JumpPower = 50
        end
    end)
end)

local ToggleMenuBtn = createButton("An / Hien Menu Chinh", 290, Color3.fromRGB(100, 100, 100))
local menuVisible = true
ToggleMenuBtn.MouseButton1Click:Connect(function()
    menuVisible = not menuVisible
    MainFrame.Visible = menuVisible
end)

local CloseBtn = createButton("Thoat / Dong Tat Ca", 335, Color3.fromRGB(80, 80, 80))
CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

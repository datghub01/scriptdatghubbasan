--// GUI 3 Tab: PvP - AimBot - Fix Lag
-- Made by Đạt G Hub

-- Xóa GUI cũ (nếu có)
if game.CoreGui:FindFirstChild("DatGHub") then
    game.CoreGui.DatGHub:Destroy()
end

-- Dịch vụ
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local TweenService = game:GetService("TweenService")
local Camera = workspace.CurrentCamera

-- ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DatGHub"
ScreenGui.Parent = game.CoreGui

-- Khung chính
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 400, 0, 250)
MainFrame.Position = UDim2.new(0.3, 0, 0.3, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

-- Nút ẩn/hiện GUI ☠
local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0, 40, 0, 40)
ToggleButton.Position = UDim2.new(0, 10, 0, 10) -- Góc trái màn hình
ToggleButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
ToggleButton.Text = "☠"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextScaled = true
ToggleButton.Parent = ScreenGui

local guiVisible = true
ToggleButton.MouseButton1Click:Connect(function()
    guiVisible = not guiVisible
    MainFrame.Visible = guiVisible
end)

-- Thanh Tab
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, 0, 0, 30)
TabBar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
TabBar.BorderSizePixel = 0
TabBar.Parent = MainFrame

-- Nội dung Tab
local ContentFrame = Instance.new("Frame")
ContentFrame.Size = UDim2.new(1, 0, 1, -30)
ContentFrame.Position = UDim2.new(0, 0, 0, 30)
ContentFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
ContentFrame.BorderSizePixel = 0
ContentFrame.Parent = MainFrame

-- Hàm tạo Tab
local function createTab(name, order)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(0, 100, 1, 0)
    Button.Position = UDim2.new(0, (order-1)*100, 0, 0)
    Button.Text = name
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    Button.Parent = TabBar

    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    Frame.Visible = false
    Frame.Parent = ContentFrame

    Button.MouseButton1Click:Connect(function()
        for _, f in pairs(ContentFrame:GetChildren()) do
            f.Visible = false
        end
        Frame.Visible = true
    end)

    return Frame
end

-- Tạo 3 Tab
local PvPFrame = createTab("PvP", 1)
local AimBotFrame = createTab("AimBot", 2)
local FixLagFrame = createTab("Fix Lag", 3)

----------------------------------------------------------------
-- Tab PvP
local autoAttack = false
local spinActive = false
local spinSpeed = 2000
local attackDelay = 0.1

-- Nút Đánh Liên Tục
local AutoAttackButton = Instance.new("TextButton")
AutoAttackButton.Text = "⚔ Đánh Liên Tục: OFF"
AutoAttackButton.Size = UDim2.new(0, 200, 0, 40)
AutoAttackButton.Position = UDim2.new(0, 100, 0, 40)
AutoAttackButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
AutoAttackButton.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoAttackButton.Parent = PvPFrame

AutoAttackButton.MouseButton1Click:Connect(function()
    autoAttack = not autoAttack
    AutoAttackButton.Text = "⚔ Đánh Liên Tục: " .. (autoAttack and "ON" or "OFF")
end)

task.spawn(function()
    while true do
        if autoAttack then
            VirtualUser:ClickButton1(Vector2.new())
        end
        task.wait(attackDelay)
    end
end)

-- Nút Xoay Tròn
local SpinButton = Instance.new("TextButton")
SpinButton.Text = "🔄 Xoay Tròn: OFF"
SpinButton.Size = UDim2.new(0, 200, 0, 40)
SpinButton.Position = UDim2.new(0, 100, 0, 100)
SpinButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
SpinButton.TextColor3 = Color3.fromRGB(255, 255, 255)
SpinButton.Parent = PvPFrame

SpinButton.MouseButton1Click:Connect(function()
    spinActive = not spinActive
    SpinButton.Text = "🔄 Xoay Tròn: " .. (spinActive and "ON" or "OFF")
end)

RunService.RenderStepped:Connect(function(deltaTime)
    if spinActive and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character.HumanoidRootPart.CFrame *= CFrame.Angles(0, math.rad(spinSpeed * deltaTime), 0)
    end
end)

----------------------------------------------------------------
-- Tab AimBot (nhập tên người muốn aim)
local aimBot = false
local SelectedTarget = nil

-- Nút bật/tắt AimBot
local AimBotButton = Instance.new("TextButton")
AimBotButton.Text = "🎯 AimBot: OFF"
AimBotButton.Size = UDim2.new(0, 200, 0, 40)
AimBotButton.Position = UDim2.new(0, 100, 0, 40)
AimBotButton.BackgroundColor3 = Color3.fromRGB(170, 0, 255)
AimBotButton.TextColor3 = Color3.fromRGB(255, 255, 255)
AimBotButton.Parent = AimBotFrame

AimBotButton.MouseButton1Click:Connect(function()
    aimBot = not aimBot
    AimBotButton.Text = "🎯 AimBot: " .. (aimBot and "ON" or "OFF")
end)

-- Ô nhập tên player muốn aim
local TargetBox = Instance.new("TextBox")
TargetBox.Size = UDim2.new(0, 200, 0, 40)
TargetBox.Position = UDim2.new(0, 100, 0, 100)
TargetBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
TargetBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TargetBox.PlaceholderText = "Nhập tên người muốn Aim..."
TargetBox.Font = Enum.Font.Gotham
TargetBox.TextSize = 14
TargetBox.Text = ""
TargetBox.Parent = AimBotFrame

-- Khi người chơi nhập tên → tìm player
TargetBox.FocusLost:Connect(function(enterPressed)
    if enterPressed and TargetBox.Text ~= "" then
        local plr = Players:FindFirstChild(TargetBox.Text)
        if plr and plr ~= LocalPlayer then
            SelectedTarget = plr
            TargetBox.Text = "🎯 Đang Aim: " .. plr.Name
        else
            TargetBox.Text = "❌ Không tìm thấy!"
            SelectedTarget = nil
        end
    end
end)

-- AimBot theo target
RunService.RenderStepped:Connect(function()
    if aimBot and SelectedTarget and SelectedTarget.Character and SelectedTarget.Character:FindFirstChild("HumanoidRootPart") then
        Camera.CFrame = CFrame.new(Camera.CFrame.Position, SelectedTarget.Character.HumanoidRootPart.Position)
    end
end)

----------------------------------------------------------------
-- Tab Fix Lag
local FixLagButton = Instance.new("TextButton")
FixLagButton.Text = "🚀 Fix Lag"
FixLagButton.Size = UDim2.new(0, 200, 0, 40)
FixLagButton.Position = UDim2.new(0, 100, 0, 50)
FixLagButton.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
FixLagButton.TextColor3 = Color3.fromRGB(255, 255, 255)
FixLagButton.Parent = FixLagFrame

FixLagButton.MouseButton1Click:Connect(function()
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    game.Lighting.GlobalShadows = false
    game.Lighting.FogEnd = 500
    game.Lighting.Brightness = 1
    if workspace:FindFirstChildOfClass("Terrain") then
        workspace.Terrain.WaterWaveSize = 0
        workspace.Terrain.WaterWaveSpeed = 0
        workspace.Terrain.WaterReflectance = 0
        workspace.Terrain.WaterTransparency = 1
    end
    LocalPlayer.CameraMaxZoomDistance = 50
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") then
            v.Enabled = false
        elseif v:IsA("SpotLight") or v:IsA("SurfaceLight") or v:IsA("PointLight") then
            v.Enabled = false
        elseif v:IsA("Decal") or v:IsA("Texture") then
            v.Transparency = 1
        elseif v:IsA("Animator") or v:IsA("AnimationController") then
            v:Destroy()
        elseif v:IsA("Animation") or v:IsA("AnimationTrack") then
            pcall(function() v:Stop() end)
        end
    end
    FixLagButton.Text = "✅ Đã Fix Lag"
end)

-- Hiện tab đầu tiên mặc định
PvPFrame.Visible = true

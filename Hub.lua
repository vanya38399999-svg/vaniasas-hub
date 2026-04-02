-- VaniaSas Hub | Xeno Fixed Version для ПК 2026
-- Steal a Brainrot

print("🚀 Запуск VaniaSas Hub...")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer

-- Ждём персонаж и PlayerGui
player.CharacterAdded:Connect(function(char)
    wait(1)
    print("Персонаж загружен")
end)

local playerGui = player:WaitForChild("PlayerGui", 10)
if not playerGui then
    playerGui = Instance.new("Folder")
    playerGui.Name = "PlayerGui"
    playerGui.Parent = player
    print("PlayerGui создан вручную")
end

-- Удаляем старый GUI, если есть
if playerGui:FindFirstChild("VaniaSasHub") then
    playerGui.VaniaSasHub:Destroy()
end

local Settings = {
    AutoSteal = false,
    InstantGrab = true,
    SpeedSteal = 35,
    AutoFarm = true,
    AntiGrab = true
}

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "VaniaSasHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 350, 0, 500)
Frame.Position = UDim2.new(0.5, -175, 0.3, 0)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 60)
Title.BackgroundColor3 = Color3.fromRGB(40, 40, 80)
Title.Text = "VaniaSas Hub • Xeno (ПК)"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = Frame

local y = 75

local function CreateToggle(text, key, default)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 50)
    btn.Position = UDim2.new(0.05, 0, 0, y)
    btn.BackgroundColor3 = default and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(200, 0, 0)
    btn.Text = text .. ": " .. (default and "ВКЛ" or "ВЫКЛ")
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamSemibold
    btn.Parent = Frame

    btn.MouseButton1Click:Connect(function()
        Settings[key] = not Settings[key]
        local state = Settings[key]
        btn.BackgroundColor3 = state and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(200, 0, 0)
        btn.Text = text .. ": " .. (state and "ВКЛ" or "ВЫКЛ")
    end)
    y = y + 60
end

CreateToggle("Auto Steal", "AutoSteal", false)
CreateToggle("Instant Grab", "InstantGrab", true)
CreateToggle("Auto Farm", "AutoFarm", true)
CreateToggle("Anti Grab", "AntiGrab", true)

-- Speed Steal
local speedBtn = Instance.new("TextButton")
speedBtn.Size = UDim2.new(0.9, 0, 0, 50)
speedBtn.Position = UDim2.new(0.05, 0, 0, y)
speedBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 140)
speedBtn.Text = "Speed Steal: " .. Settings.SpeedSteal
speedBtn.TextColor3 = Color3.new(1,1,1)
speedBtn.TextScaled = true
speedBtn.Parent = Frame

speedBtn.MouseButton1Click:Connect(function()
    Settings.SpeedSteal = Settings.SpeedSteal + 5
    if Settings.SpeedSteal > 55 then Settings.SpeedSteal = 20 end
    speedBtn.Text = "Speed Steal: " .. Settings.SpeedSteal
end)

-- TP to Base
local tpBtn = Instance.new("TextButton")
tpBtn.Size = UDim2.new(0.9, 0, 0, 50)
tpBtn.Position = UDim2.new(0.05, 0, 0, y + 65)
tpBtn.BackgroundColor3 = Color3.fromRGB(90, 90, 160)
tpBtn.Text = "TP → Моя База"
tpBtn.TextColor3 = Color3.new(1,1,1)
tpBtn.TextScaled = true
tpBtn.Parent = Frame

tpBtn.MouseButton1Click:Connect(function()
    for _, base in ipairs(Workspace:FindFirstChild("Bases") and Workspace.Bases:GetChildren() or {}) do
        if base:FindFirstChild("Owner") and base.Owner.Value == player and base.PrimaryPart then
            root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
            if root then
                root.CFrame = base.PrimaryPart.CFrame + Vector3.new(0, 15, 0)
            end
            break
        end
    end
end)

print("✅ GUI создан! Если окно не видно — нажми Insert или проверь PlayerGui")

-- Основной цикл
RunService.Heartbeat:Connect(function()
    local char = player.Character
    if not char then return end
    local rootPart = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChild("Humanoid")
    if not rootPart or not hum then return end

    hum.WalkSpeed = Settings.AutoSteal and Settings.SpeedSteal or 16

    if Settings.AutoSteal then
        for _, obj in ipairs(Workspace:GetDescendants()) do
            local n = obj.Name:lower()
            if (n:find("brainrot") or n:find("brain") or n:find("rot")) and (obj:IsA("Model") or obj:IsA("Part")) then
                local part = obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChildWhichIsA("BasePart")
                if part and (rootPart.Position - part.Position).Magnitude < 30 then
                    if Settings.InstantGrab then
                        for _, base in ipairs(Workspace.Bases:GetChildren()) do
                            if base:FindFirstChild("Owner") and base.Owner.Value == player then
                                pcall(function() obj.Parent = base end)
                                break
                            end
                        end
                    end
                end
            end
        end
    end

    if Settings.AutoFarm then
        for _, p in ipairs(Workspace:GetDescendants()) do
            if p:IsA("ProximityPrompt") then
                local txt = p.ActionText:lower()
                if txt:find("collect") or txt:find("cash") or txt:find("claim") then
                    pcall(function() fireproximityprompt(p) end)
                end
            end
        end
    end
end)

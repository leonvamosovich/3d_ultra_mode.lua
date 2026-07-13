-- ============================================================
-- 3D ULTRA MODE v8.0 (Универсальный)
-- 🔑 Ключ: Godmodleon6727
-- 📌 Поддержка: MM2 | Steal a Brainrot | Grow a Garden
-- ============================================================

local KEY = "Godmodleon6727"
local PlaceId = game.PlaceId

-- ======== ОПРЕДЕЛЕНИЕ ИГРЫ ========
local GAMES = {
    MM2 = 142823291,
    BRAINROT = 13581717999,
    GARDEN = 7869401338
}

local currentGame = "UNKNOWN"
for name, id in pairs(GAMES) do
    if PlaceId == id then
        currentGame = name
        break
    end
end

print("🎮 Игра: " .. currentGame)
print("📌 PlaceId: " .. PlaceId)

-- ======== ПРОВЕРКА КЛЮЧА ========
local function CheckKey()
    local dialog = Instance.new("ScreenGui")
    dialog.Parent = game.Players.LocalPlayer.PlayerGui

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 350, 0, 200)
    frame.Position = UDim2.new(0.5, -175, 0.5, -100)
    frame.BackgroundColor3 = Color3.fromRGB(8, 8, 16)
    frame.BorderSizePixel = 2
    frame.BorderColor3 = Color3.fromRGB(0, 255, 255)
    frame.Parent = dialog

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 50)
    title.Position = UDim2.new(0, 0, 0, 5)
    title.BackgroundTransparency = 1
    title.Text = "⚡ 3D ULTRA MODE v8.0"
    title.TextColor3 = Color3.fromRGB(0, 255, 255)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 20
    title.Parent = frame

    local input = Instance.new("TextBox")
    input.Size = UDim2.new(0.8, 0, 0, 40)
    input.Position = UDim2.new(0.1, 0, 0, 65)
    input.BackgroundColor3 = Color3.fromRGB(15, 15, 30)
    input.TextColor3 = Color3.fromRGB(255, 255, 255)
    input.Font = Enum.Font.Gotham
    input.TextSize = 16
    input.PlaceholderText = "Введите ключ..."
    input.PlaceholderColor3 = Color3.fromRGB(80, 80, 120)
    input.BorderSizePixel = 1
    input.BorderColor3 = Color3.fromRGB(0, 200, 255)
    input.Parent = frame

    local submit = Instance.new("TextButton")
    submit.Size = UDim2.new(0.4, 0, 0, 40)
    submit.Position = UDim2.new(0.3, 0, 0, 125)
    submit.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
    submit.Text = "✅ АКТИВИРОВАТЬ"
    submit.TextColor3 = Color3.fromRGB(255, 255, 255)
    submit.Font = Enum.Font.GothamBold
    submit.TextSize = 14
    submit.Parent = frame

    local result = false
    submit.MouseButton1Click:Connect(function()
        if input.Text == KEY then
            result = true
            dialog:Destroy()
        else
            input.BackgroundColor3 = Color3.fromRGB(80, 20, 20)
            input.PlaceholderText = "❌ НЕВЕРНЫЙ КЛЮЧ!"
            input.PlaceholderColor3 = Color3.fromRGB(255, 50, 50)
            wait(1.5)
            input.BackgroundColor3 = Color3.fromRGB(15, 15, 30)
            input.PlaceholderText = "Введите ключ..."
            input.PlaceholderColor3 = Color3.fromRGB(80, 80, 120)
            input.Text = ""
        end
    end)

    repeat wait() until result or not dialog.Parent
    return result
end

if not CheckKey() then
    return
end

-- ======== НАСТРОЙКИ ========
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Settings = {
    InfiniteJump = true,
    FlyMode = false,
    Noclip = true,
    Speed = 50,
    
    -- MM2
    SilentAim = false,
    ESP = true,
    AutoKill = false,
    AutoDodge = true,
    RoleVision = true,
    HighlightMurderer = true,
    
    -- Brainrot
    AutoCollect = true,
    AutoParkour = true,
    Invisibility = false,
    BrainESP = true,
    AutoRoute = true,
    AutoSteal = false,
    
    -- Garden
    AutoWater = true,
    AutoHarvest = true,
    AutoPlant = true,
    FastGrow = true,
    AutoSell = true,
    FarmESP = true,
}

-- ======== МЕНЮ ========
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = LocalPlayer.PlayerGui
ScreenGui.Name = "3D_Ultra_Mode"

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 280, 0, 420)
MainFrame.Position = UDim2.new(0.02, 0, 0.05, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(8, 8, 16)
MainFrame.BackgroundTransparency = 0.1
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(0, 255, 255)
MainFrame.Parent = ScreenGui
MainFrame.Active = true
MainFrame.Draggable = true

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 35)
Title.BackgroundColor3 = Color3.fromRGB(0, 20, 40)
Title.Text = "🌀 3D ULTRA MODE v8.0"
Title.TextColor3 = Color3.fromRGB(0, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.Parent = MainFrame

local gameLabel = Instance.new("TextLabel")
gameLabel.Size = UDim2.new(1, 0, 0, 20)
gameLabel.Position = UDim2.new(0, 0, 0, 35)
gameLabel.BackgroundTransparency = 1
gameLabel.Text = "🎮 " .. currentGame
gameLabel.TextColor3 = currentGame == "MM2" and Color3.fromRGB(255, 100, 100) or currentGame == "BRAINROT" and Color3.fromRGB(100, 200, 255) or currentGame == "GARDEN" and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(255, 200, 50)
gameLabel.Font = Enum.Font.Gotham
gameLabel.TextSize = 12
gameLabel.Parent = MainFrame

-- Функция создания кнопок
local function CreateButton(text, default, yPos, color)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.92, 0, 0, 28)
    btn.Position = UDim2.new(0.04, 0, 0, yPos)
    btn.BackgroundColor3 = default and color or Color3.fromRGB(80, 30, 30)
    btn.Text = text .. (default and " ✅" or " ❌")
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.BorderSizePixel = 1
    btn.BorderColor3 = Color3.fromRGB(255, 255, 255)
    btn.Parent = MainFrame
    return btn
end

local yPos = 60

-- ======== КНОПКИ ДЛЯ MM2 ========
if currentGame == "MM2" or currentGame == "UNKNOWN" then
    local aimBtn = CreateButton("🎯 Silent Aim", Settings.SilentAim, yPos, Color3.fromRGB(200, 50, 50))
    yPos = yPos + 32
    local espBtn = CreateButton("👁️ ESP", Settings.ESP, yPos, Color3.fromRGB(50, 150, 200))
    yPos = yPos + 32
    local killBtn = CreateButton("🔪 Auto-Kill", Settings.AutoKill, yPos, Color3.fromRGB(200, 0, 0))
    yPos = yPos + 32
    local dodgeBtn = CreateButton("🛡️ Auto-Dodge", Settings.AutoDodge, yPos, Color3.fromRGB(0, 200, 100))
    yPos = yPos + 32
    local roleBtn = CreateButton("👁️ Видение роли", Settings.RoleVision, yPos, Color3.fromRGB(100, 50, 200))
    yPos = yPos + 32
    local highlightBtn = CreateButton("🔴 Подсветка убийцы", Settings.HighlightMurderer, yPos, Color3.fromRGB(200, 0, 100))
    yPos = yPos + 32
end

-- ======== КНОПКИ ДЛЯ BRAINROT ========
if currentGame == "BRAINROT" or currentGame == "UNKNOWN" then
    local collectBtn = CreateButton("🧠 Auto-Collect", Settings.AutoCollect, yPos, Color3.fromRGB(100, 50, 200))
    yPos = yPos + 32
    local parkourBtn = CreateButton("🏃 Auto-Parkour", Settings.AutoParkour, yPos, Color3.fromRGB(50, 200, 100))
    yPos = yPos + 32
    local invisBtn = CreateButton("👻 Invisibility", Settings.Invisibility, yPos, Color3.fromRGB(150, 150, 200))
    yPos = yPos + 32
    local brainEspBtn = CreateButton("📍 Brain ESP", Settings.BrainESP, yPos, Color3.fromRGB(50, 100, 200))
    yPos = yPos + 32
    local routeBtn = CreateButton("⏩ Auto-Route", Settings.AutoRoute, yPos, Color3.fromRGB(200, 150, 50))
    yPos = yPos + 32
    local stealBtn = CreateButton("🎯 Auto-Steal", Settings.AutoSteal, yPos, Color3.fromRGB(200, 50, 50))
    yPos = yPos + 32
end

-- ======== КНОПКИ ДЛЯ GARDEN ========
if currentGame == "GARDEN" or currentGame == "UNKNOWN" then
    local waterBtn = CreateButton("💧 Auto-Water", Settings.AutoWater, yPos, Color3.fromRGB(50, 100, 200))
    yPos = yPos + 32
    local harvestBtn = CreateButton("🍅 Auto-Harvest", Settings.AutoHarvest, yPos, Color3.fromRGB(200, 100, 50))
    yPos = yPos + 32
    local plantBtn = CreateButton("🌱 Auto-Plant", Settings.AutoPlant, yPos, Color3.fromRGB(50, 200, 50))
    yPos = yPos + 32
    local growBtn = CreateButton("⚡ Fast-Grow", Settings.FastGrow, yPos, Color3.fromRGB(200, 200, 50))
    yPos = yPos + 32
    local sellBtn = CreateButton("💰 Auto-Sell", Settings.AutoSell, yPos, Color3.fromRGB(50, 200, 100))
    yPos = yPos + 32
    local farmEspBtn = CreateButton("🗺️ Farm ESP", Settings.FarmESP, yPos, Color3.fromRGB(100, 200, 50))
    yPos = yPos + 32
end

-- ======== ОБЩИЕ КНОПКИ ========
local jumpBtn = CreateButton("🦘 Infinite Jump", Settings.InfiniteJump, yPos, Color3.fromRGB(0, 150, 200))
yPos = yPos + 32
local flyBtn = CreateButton("✈️ Fly Mode", Settings.FlyMode, yPos, Color3.fromRGB(200, 150, 0))
yPos = yPos + 32
local noclipBtn = CreateButton("🌀 Noclip", Settings.Noclip, yPos, Color3.fromRGB(0, 200, 100))
yPos = yPos + 32

-- Регулятор скорости
local speedFrame = Instance.new("Frame")
speedFrame.Size = UDim2.new(0.92, 0, 0, 28)
speedFrame.Position = UDim2.new(0.04, 0, 0, yPos)
speedFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 30)
speedFrame.BorderSizePixel = 1
speedFrame.BorderColor3 = Color3.fromRGB(0, 200, 255)
speedFrame.Parent = MainFrame

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0.4, 0, 1, 0)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "🚀 " .. Settings.Speed
speedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
speedLabel.Font = Enum.Font.GothamBold
speedLabel.TextSize = 12
speedLabel.Parent = speedFrame

local speedMinus = Instance.new("TextButton")
speedMinus.Size = UDim2.new(0.15, 0, 1, 0)
speedMinus.Position = UDim2.new(0.4, 0, 0, 0)
speedMinus.BackgroundColor3 = Color3.fromRGB(60, 30, 30)
speedMinus.Text = "-"
speedMinus.TextColor3 = Color3.fromRGB(255, 255, 255)
speedMinus.Font = Enum.Font.GothamBold
speedMinus.TextSize = 16
speedMinus.Parent = speedFrame

local speedPlus = Instance.new("TextButton")
speedPlus.Size = UDim2.new(0.15, 0, 1, 0)
speedPlus.Position = UDim2.new(0.55, 0, 0, 0)
speedPlus.BackgroundColor3 = Color3.fromRGB(30, 60, 30)
speedPlus.Text = "+"
speedPlus.TextColor3 = Color3.fromRGB(255, 255, 255)
speedPlus.Font = Enum.Font.GothamBold
speedPlus.TextSize = 16
speedPlus.Parent = speedFrame

local speedReset = Instance.new("TextButton")
speedReset.Size = UDim2.new(0.25, 0, 1, 0)
speedReset.Position = UDim2.new(0.7, 0, 0, 0)
speedReset.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
speedReset.Text = "↺"
speedReset.TextColor3 = Color3.fromRGB(255, 255, 255)
speedReset.Font = Enum.Font.GothamBold
speedReset.TextSize = 14
speedReset.Parent = speedFrame

-- ======== ОБРАБОТЧИКИ ========
-- Speed
speedMinus.MouseButton1Click:Connect(function()
    Settings.Speed = math.max(16, Settings.Speed - 5)
    speedLabel.Text = "🚀 " .. Settings.Speed
end)

speedPlus.MouseButton1Click:Connect(function()
    Settings.Speed = math.min(250, Settings.Speed + 5)
    speedLabel.Text = "🚀 " .. Settings.Speed
end)

speedReset.MouseButton1Click:Connect(function()
    Settings.Speed = 50
    speedLabel.Text = "🚀 50"
end)

-- Общие
jumpBtn.MouseButton1Click:Connect(function()
    Settings.InfiniteJump = not Settings.InfiniteJump
    jumpBtn.Text = "🦘 Infinite Jump" .. (Settings.InfiniteJump and " ✅" or " ❌")
    jumpBtn.BackgroundColor3 = Settings.InfiniteJump and Color3.fromRGB(0, 150, 200) or Color3.fromRGB(80, 30, 30)
end)

flyBtn.MouseButton1Click:Connect(function()
    Settings.FlyMode = not Settings.FlyMode
    flyBtn.Text = "✈️ Fly Mode" .. (Settings.FlyMode and " ✅" or " ❌")
    flyBtn.BackgroundColor3 = Settings.FlyMode and Color3.fromRGB(200, 150, 0) or Color3.fromRGB(80, 30, 30)
end)

noclipBtn.MouseButton1Click:Connect(function()
    Settings.Noclip = not Settings.Noclip
    noclipBtn.Text = "🌀 Noclip" .. (Settings.Noclip and " ✅" or " ❌")
    noclipBtn.BackgroundColor3 = Settings.Noclip and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(80, 30, 30)
end)

-- ======== ФУНКЦИИ ДЛЯ MM2 ========
if currentGame == "MM2" then
    -- Видение роли
    local function GetPlayerRole(player)
        if player == LocalPlayer then return "You" end
        local character = player.Character
        if not character then return "Innocent" end
        
        for _, child in pairs(character:GetChildren()) do
            if child:IsA("BoolValue") then
                if child.Name == "IsMurderer" or child.Name == "Murderer" then
                    return "Murderer"
                elseif child.Name == "IsSheriff" or child.Name == "Sheriff" then
                    return "Sheriff"
                end
            end
            if child.Name == "MurdererTag" then return "Murderer" end
            if child.Name == "SheriffTag" then return "Sheriff" end
        end
        
        local tags = character:GetAttribute("Role")
        if tags == "Murderer" then return "Murderer" end
        if tags == "Sheriff" then return "Sheriff" end
        
        return "Innocent"
    end
    
    local banners = {}
    RunService.Heartbeat:Connect(function()
        if not Settings.RoleVision then
            for _, b in pairs(banners) do pcall(function() b:Destroy() end) end
            banners = {}
            return
        end
        
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") then
                local role = GetPlayerRole(player)
                if banners[player] then
                    pcall(function() banners[player]:Destroy() end)
                    banners[player] = nil
                end
                
                local bill = Instance.new("BillboardGui")
                bill.Size = UDim2.new(0, 150, 0, 30)
                bill.Adornee = player.Character.Head
                bill.AlwaysOnTop = true
                bill.StudsOffset = Vector3.new(0, 2, 0)
                bill.Parent = player.Character.Head
                
                local label = Instance.new("TextLabel")
                label.Size = UDim2.new(1, 0, 1, 0)
                label.BackgroundTransparency = 0.5
                label.BackgroundColor3 = role == "Murderer" and Color3.fromRGB(255, 0, 0) or role == "Sheriff" and Color3.fromRGB(0, 100, 255) or Color3.fromRGB(0, 200, 0)
                label.Text = role == "Murderer" and "🔪 УБИЙЦА" or role == "Sheriff" and "👮 ШЕРИФ" or "🟢 МИРНЫЙ"
                label.TextColor3 = Color3.fromRGB(255, 255, 255)
                label.Font = Enum.Font.GothamBold
                label.TextSize = 14
                label.TextScaled = true
                label.Parent = bill
                
                banners[player] = bill
            end
        end
    end)
    
    -- Подсветка убийцы
    RunService.Heartbeat:Connect(function()
        if not Settings.HighlightMurderer then
            for _, player in pairs(Players:GetPlayers()) do
                if player.Character then
                    local h = player.Character:FindFirstChildOfClass("Highlight")
                    if h then h:Destroy() end
                end
            end
            return
        end
        
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local role = GetPlayerRole(player)
                if role == "Murderer" then
                    if not player.Character:FindFirstChildOfClass("Highlight") then
                        local h = Instance.new("Highlight")
                        h.Parent = player.Character
                        h.FillColor = Color3.fromRGB(255, 0, 0)
                        h.FillTransparency = 0.5
                        h.OutlineColor = Color3.fromRGB(255, 255, 255)
                        h.OutlineTransparency = 0.2
                    end
                else
                    local h = player.Character:FindFirstChildOfClass("Highlight")
                    if h then h:Destroy() end
                end
            end
        end
    end)
end

-- ======== ФУНКЦИИ ДЛЯ BRAINROT ========
if currentGame == "BRAINROT" then
    -- Auto-Collect Brains
    RunService.Heartbeat:Connect(function()
        if not Settings.AutoCollect then return end
        
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        
        local closestBrain = nil
        local closestDist = 50
        
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") and (obj.Name:lower():match("brain") or obj.Name:lower():match("collect")) then
                local dist = (obj.Position - hrp.Position).Magnitude
                if dist < closestDist then
                    closestDist = dist
                    closestBrain = obj
                end
            end
        end
        
        if closestBrain then
            hrp.CFrame = CFrame.new(closestBrain.Position + Vector3.new(0, 3, 0))
        end
    end)
end

-- ======== ФУНКЦИИ ДЛЯ GARDEN ========
if currentGame == "GARDEN" then
    -- Auto-Harvest
    RunService.Heartbeat:Connect(function()
        if not Settings.AutoHarvest then return end
        
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        
        for _, plant in pairs(workspace:GetDescendants()) do
            if plant:IsA("BasePart") and (plant.Name:lower():match("crop") or plant.Name:lower():match("plant")) then
                local clickDetector = plant:FindFirstChildOfClass("ClickDetector")
                if clickDetector then
                    local dist = (plant.Position - hrp.Position).Magnitude
                    if dist < 10 then
                        fireclickdetector(clickDetector)
                    end
                end
            end
        end
    end)
    
    -- Auto-Water
    RunService.Heartbeat:Connect(function()
        if not Settings.AutoWater then return end
        
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") and (obj.Name:lower():match("water") or obj.Name:lower():match("soil")) then
                local clickDetector = obj:FindFirstChildOfClass("ClickDetector")
                if clickDetector then
                    local dist = (obj.Position - hrp.Position).Magnitude
                    if dist < 10 then
                        fireclickdetector(clickDetector)
                    end
                end
            end
        end
    end)
end

-- ======== ОСНОВНЫЕ ФУНКЦИИ ========
-- Infinite Jump
UserInputService.JumpRequest:Connect(function()
    if Settings.InfiniteJump and LocalPlayer.Character then
        local humanoid = LocalPlayer.Character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

-- Fly Mode
local flying = false
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.Space and Settings.FlyMode then
        flying = true
    end
end)

UserInputService.InputEnded:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.Space then
        flying = false
    end
end)

-- Обновление скорости, noclip, полёта
RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    if not char then return end
    
    local humanoid = char:FindFirstChild("Humanoid")
    if humanoid then
        humanoid.WalkSpeed = Settings.Speed
    end
    
    if Settings.Noclip then
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
    
    if Settings.FlyMode and flying then
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.CFrame = hrp.CFrame + Vector3.new(0, 0.5, 0)
        end
    end
end)

print("✅ 3D ULTRA MODE v8.0 загружен!")
print("🎮 Игра: " .. currentGame)
print("🔑 Ключ: Godmodleon6727")

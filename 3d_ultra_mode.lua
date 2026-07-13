-- ============================================================
-- ██████╗ ███████╗██╗   ██╗██╗██╗     ███████╗██████╗ ██████╗ 
-- ██╔══██╗██╔════╝██║   ██║██║██║     ██╔════╝██╔══██╗██╔══██╗
-- ██║  ██║█████╗  ██║   ██║██║██║     █████╗  ██████╔╝██████╔╝
-- ██║  ██║██╔══╝  ╚██╗ ██╔╝██║██║     ██╔══╝  ██╔══██╗██╔══██╗
-- ██████╔╝███████╗ ╚████╔╝ ██║███████╗███████╗██║  ██║██║  ██║
-- ╚═════╝ ╚══════╝  ╚═══╝  ╚═╝╚══════╝╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝
-- ============================================================
-- 🚀 3D ULTRA MODE v6.1 by LeonTop & YarikMogychi
-- 🔑 Ключ: Godmodleon6727
-- 📌 Поддержка: MM2 | Steal a Brainrot | Grow a Garden
-- 💡 Исправлено: определение ролей, дизайн, меню
-- ============================================================

local KEY = "Godmodleon6727"
local PlaceId = game.PlaceId

-- ======== ПРОВЕРКА КЛЮЧА ========
local function CheckKey()
    local dialog = Instance.new("ScreenGui")
    dialog.Name = "KeyDialog"
    dialog.Parent = game.Players.LocalPlayer.PlayerGui
    dialog.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 450, 0, 260)
    frame.Position = UDim2.new(0.5, -225, 0.5, -130)
    frame.BackgroundColor3 = Color3.fromRGB(8, 8, 16)
    frame.BackgroundTransparency = 0.05
    frame.BorderSizePixel = 3
    frame.BorderColor3 = Color3.fromRGB(0, 255, 255)
    frame.ClipsDescendants = true
    frame.Parent = dialog

    -- Анимированный градиентный фон
    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 50, 100)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(100, 0, 150)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 50, 100))
    })
    gradient.Rotation = 45
    gradient.Parent = frame

    -- Неоновая тень
    local glow = Instance.new("Frame")
    glow.Size = UDim2.new(1.05, 0, 1.05, 0)
    glow.Position = UDim2.new(-0.025, 0, -0.025, 0)
    glow.BackgroundColor3 = Color3.fromRGB(0, 255, 255)
    glow.BackgroundTransparency = 0.85
    glow.BorderSizePixel = 0
    glow.Parent = frame

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 60)
    title.Position = UDim2.new(0, 0, 0, 5)
    title.BackgroundTransparency = 1
    title.Text = "⚡ 3D ULTRA MODE v6.1 ⚡"
    title.TextColor3 = Color3.fromRGB(0, 255, 255)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 28
    title.TextScaled = true
    title.Parent = frame

    local subtitle = Instance.new("TextLabel")
    subtitle.Size = UDim2.new(1, 0, 0, 20)
    subtitle.Position = UDim2.new(0, 0, 0, 60)
    subtitle.BackgroundTransparency = 1
    subtitle.Text = "🔑 Введите ключ доступа"
    subtitle.TextColor3 = Color3.fromRGB(150, 150, 200)
    subtitle.Font = Enum.Font.Gotham
    subtitle.TextSize = 14
    subtitle.Parent = frame

    local input = Instance.new("TextBox")
    input.Size = UDim2.new(0.8, 0, 0, 45)
    input.Position = UDim2.new(0.1, 0, 0, 95)
    input.BackgroundColor3 = Color3.fromRGB(15, 15, 30)
    input.Text = ""
    input.TextColor3 = Color3.fromRGB(255, 255, 255)
    input.Font = Enum.Font.Gotham
    input.TextSize = 18
    input.PlaceholderText = "Введите ключ..."
    input.PlaceholderColor3 = Color3.fromRGB(80, 80, 120)
    input.BorderSizePixel = 2
    input.BorderColor3 = Color3.fromRGB(0, 200, 255)
    input.Parent = frame

    local submit = Instance.new("TextButton")
    submit.Size = UDim2.new(0.4, 0, 0, 45)
    submit.Position = UDim2.new(0.3, 0, 0, 160)
    submit.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
    submit.Text = "✅ АКТИВИРОВАТЬ"
    submit.TextColor3 = Color3.fromRGB(255, 255, 255)
    submit.Font = Enum.Font.GothamBold
    submit.TextSize = 16
    submit.BorderSizePixel = 0
    submit.Parent = frame

    -- Эффект нажатия на кнопку
    local btnGradient = Instance.new("UIGradient")
    btnGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 200, 100)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 100, 200))
    })
    btnGradient.Rotation = 90
    btnGradient.Parent = submit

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

-- ======== ОПРЕДЕЛЕНИЕ ИГРЫ ========
local GAME = {
    MM2 = 142823291,
    BRAINROT = 123456789,  -- Уточни PlaceId
    GARDEN = 987654321     -- Уточни PlaceId
}

local currentGame = "UNKNOWN"
if PlaceId == GAME.MM2 then
    currentGame = "MM2"
elseif PlaceId == GAME.BRAINROT then
    currentGame = "BRAINROT"
elseif PlaceId == GAME.GARDEN then
    currentGame = "GARDEN"
end

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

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

-- ======== СОЗДАНИЕ КРАСИВОГО МЕНЮ ========
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = LocalPlayer.PlayerGui
ScreenGui.Name = "3D_Ultra_Mode"
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 320, 0, 480)
MainFrame.Position = UDim2.new(0.02, 0, 0.05, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(8, 8, 16)
MainFrame.BackgroundTransparency = 0.05
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(0, 255, 255)
MainFrame.Parent = ScreenGui
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true

-- Анимированный фон меню
local menuGradient = Instance.new("UIGradient")
menuGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 5, 20)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(5, 10, 30)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 5, 20))
})
menuGradient.Rotation = 30
menuGradient.Parent = MainFrame

-- Неоновые рамки
local function createNeonBorder(parent, color, offset)
    local border = Instance.new("Frame")
    border.Size = UDim2.new(1 - offset*2, 0, 1 - offset*2, 0)
    border.Position = UDim2.new(offset, 0, offset, 0)
    border.BackgroundTransparency = 1
    border.BorderSizePixel = 1
    border.BorderColor3 = color
    border.Parent = parent
    return border
end

createNeonBorder(MainFrame, Color3.fromRGB(0, 255, 255), 0.02)
createNeonBorder(MainFrame, Color3.fromRGB(255, 0, 255), 0.04)

-- Заголовок
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 45)
Title.BackgroundColor3 = Color3.fromRGB(0, 20, 40)
Title.BackgroundTransparency = 0.3
Title.Text = "🌀 3D ULTRA MODE v6.1"
Title.TextColor3 = Color3.fromRGB(0, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.Parent = MainFrame

-- Игра
local gameLabel = Instance.new("TextLabel")
gameLabel.Size = UDim2.new(1, 0, 0, 20)
gameLabel.Position = UDim2.new(0, 0, 0, 45)
gameLabel.BackgroundTransparency = 1
gameLabel.Text = "🎮 " .. currentGame
gameLabel.TextColor3 = currentGame == "MM2" and Color3.fromRGB(255, 100, 100) or currentGame == "BRAINROT" and Color3.fromRGB(100, 200, 255) or currentGame == "GARDEN" and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(255, 200, 50)
gameLabel.Font = Enum.Font.Gotham
gameLabel.TextSize = 12
gameLabel.Parent = MainFrame

-- Функция создания кнопок
local function CreateButton(text, default, yPos, color, gameFilter)
    if gameFilter and gameFilter ~= currentGame and gameFilter ~= "ALL" then
        return nil
    end
    
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 28)
    btn.Position = UDim2.new(0.05, 0, 0, yPos)
    btn.BackgroundColor3 = default and (color or Color3.fromRGB(0, 150, 70)) or Color3.fromRGB(80, 30, 30)
    btn.Text = text .. (default and " ✅" or " ❌")
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.BorderSizePixel = 1
    btn.BorderColor3 = Color3.fromRGB(255, 255, 255)
    btn.Parent = MainFrame
    
    -- Ховер-эффект
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundTransparency = 0.3}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundTransparency = 0}):Play()
    end)
    
    return btn
end

-- ======== КНОПКИ ДЛЯ MM2 ========
local yPos = 70
if currentGame == "MM2" then
    local aimBtn = CreateButton("🎯 Silent Aim", Settings.SilentAim, yPos, Color3.fromRGB(200, 50, 50), "MM2")
    yPos = yPos + 32
    local espBtn = CreateButton("👁️ ESP", Settings.ESP, yPos, Color3.fromRGB(50, 150, 200), "MM2")
    yPos = yPos + 32
    local killBtn = CreateButton("🔪 Auto-Kill", Settings.AutoKill, yPos, Color3.fromRGB(200, 0, 0), "MM2")
    yPos = yPos + 32
    local dodgeBtn = CreateButton("🛡️ Auto-Dodge", Settings.AutoDodge, yPos, Color3.fromRGB(0, 200, 100), "MM2")
    yPos = yPos + 32
    local roleBtn = CreateButton("👁️ Видение роли", Settings.RoleVision, yPos, Color3.fromRGB(100, 50, 200), "MM2")
    yPos = yPos + 32
    local highlightBtn = CreateButton("🔴 Подсветка убийцы", Settings.HighlightMurderer, yPos, Color3.fromRGB(200, 0, 100), "MM2")
    yPos = yPos + 32
end

-- ======== КНОПКИ ДЛЯ BRAINROT ========
if currentGame == "BRAINROT" then
    local collectBtn = CreateButton("🧠 Auto-Collect", Settings.AutoCollect, yPos, Color3.fromRGB(100, 50, 200), "BRAINROT")
    yPos = yPos + 32
    local parkourBtn = CreateButton("🏃 Auto-Parkour", Settings.AutoParkour, yPos, Color3.fromRGB(50, 200, 100), "BRAINROT")
    yPos = yPos + 32
    local invisBtn = CreateButton("👻 Invisibility", Settings.Invisibility, yPos, Color3.fromRGB(150, 150, 200), "BRAINROT")
    yPos = yPos + 32
    local brainEspBtn = CreateButton("📍 Brain ESP", Settings.BrainESP, yPos, Color3.fromRGB(50, 100, 200), "BRAINROT")
    yPos = yPos + 32
    local routeBtn = CreateButton("⏩ Auto-Route", Settings.AutoRoute, yPos, Color3.fromRGB(200, 150, 50), "BRAINROT")
    yPos = yPos + 32
    local stealBtn = CreateButton("🎯 Auto-Steal", Settings.AutoSteal, yPos, Color3.fromRGB(200, 50, 50), "BRAINROT")
    yPos = yPos + 32
end

-- ======== КНОПКИ ДЛЯ GARDEN ========
if currentGame == "GARDEN" then
    local waterBtn = CreateButton("💧 Auto-Water", Settings.AutoWater, yPos, Color3.fromRGB(50, 100, 200), "GARDEN")
    yPos = yPos + 32
    local harvestBtn = CreateButton("🍅 Auto-Harvest", Settings.AutoHarvest, yPos, Color3.fromRGB(200, 100, 50), "GARDEN")
    yPos = yPos + 32
    local plantBtn = CreateButton("🌱 Auto-Plant", Settings.AutoPlant, yPos, Color3.fromRGB(50, 200, 50), "GARDEN")
    yPos = yPos + 32
    local growBtn = CreateButton("⚡ Fast-Grow", Settings.FastGrow, yPos, Color3.fromRGB(200, 200, 50), "GARDEN")
    yPos = yPos + 32
    local sellBtn = CreateButton("💰 Auto-Sell", Settings.AutoSell, yPos, Color3.fromRGB(50, 200, 100), "GARDEN")
    yPos = yPos + 32
    local farmEspBtn = CreateButton("🗺️ Farm ESP", Settings.FarmESP, yPos, Color3.fromRGB(100, 200, 50), "GARDEN")
    yPos = yPos + 32
end

-- ======== ОБЩИЕ КНОПКИ ========
local jumpBtn = CreateButton("🦘 Infinite Jump", Settings.InfiniteJump, yPos, Color3.fromRGB(0, 150, 200), "ALL")
yPos = yPos + 32
local flyBtn = CreateButton("✈️ Fly Mode", Settings.FlyMode, yPos, Color3.fromRGB(200, 150, 0), "ALL")
yPos = yPos + 32
local noclipBtn = CreateButton("🌀 Noclip", Settings.Noclip, yPos, Color3.fromRGB(0, 200, 100), "ALL")
yPos = yPos + 32

-- ======== РЕГУЛЯТОР СКОРОСТИ ========
local speedFrame = Instance.new("Frame")
speedFrame.Size = UDim2.new(0.9, 0, 0, 28)
speedFrame.Position = UDim2.new(0.05, 0, 0, yPos)
speedFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 30)
speedFrame.BackgroundTransparency = 0.3
speedFrame.BorderSizePixel = 1
speedFrame.BorderColor3 = Color3.fromRGB(0, 200, 255)
speedFrame.Parent = MainFrame

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0.4, 0, 1, 0)
speedLabel.Position = UDim2.new(0, 0, 0, 0)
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
speedMinus.TextSize = 18
speedMinus.Parent = speedFrame

local speedPlus = Instance.new("TextButton")
speedPlus.Size = UDim2.new(0.15, 0, 1, 0)
speedPlus.Position = UDim2.new(0.55, 0, 0, 0)
speedPlus.BackgroundColor3 = Color3.fromRGB(30, 60, 30)
speedPlus.Text = "+"
speedPlus.TextColor3 = Color3.fromRGB(255, 255, 255)
speedPlus.Font = Enum.Font.GothamBold
speedPlus.TextSize = 18
speedPlus.Parent = speedFrame

local speedReset = Instance.new("TextButton")
speedReset.Size = UDim2.new(0.25, 0, 1, 0)
speedReset.Position = UDim2.new(0.7, 0, 0, 0)
speedReset.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
speedReset.Text = "↺"
speedReset.TextColor3 = Color3.fromRGB(255, 255, 255)
speedReset.Font = Enum.Font.GothamBold
speedReset.TextSize = 16
speedReset.Parent = speedFrame

-- ======== ОБРАБОТЧИКИ ========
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

-- ======== ФУНКЦИЯ ДЛЯ РОЛЕЙ (ИСПРАВЛЕННАЯ) ========
if currentGame == "MM2" then
    local function RoleESP()
        local banners = {}
        local playersWithRoles = {}
        
        -- Получение ролей через ReplicatedStorage
        local function GetRoleFromServer(player)
            -- Попытка найти роль через глобальные переменные игры
            local character = player.Character
            if not character then return "Innocent" end
            
            -- Проверка через атрибуты или теги
            local tags = character:GetAttribute("Role")
            if tags == "Murderer" then return "Murderer" end
            if tags == "Sheriff" then return "Sheriff" end
            
            -- Проверка через детей персонажа
            for _, child in pairs(character:GetChildren()) do
                if child.Name == "MurdererTag" then
                    return "Murderer"
                elseif child.Name == "SheriffTag" then
                    return "Sheriff"
                end
            end
            
            -- Проверка через ReplicatedStorage (если есть)
            local roleFolder = game:GetService("ReplicatedStorage"):FindFirstChild("Roles")
            if roleFolder then
                local roleValue = roleFolder:FindFirstChild(player.Name)
                if roleValue then
                    return roleValue.Value
                end
            end
            
            return "Innocent"
        end
        
        local function CreateBanner(player, role)
            if banners[player] then
                banners[player]:Destroy()
                banners[player] = nil
            end
            
            if not player.Character or not player.Character:FindFirstChild("Head") then
                return
            end
            
            local billboard = Instance.new("BillboardGui")
            billboard.Size = UDim2.new(0, 200, 0, 35)
            billboard.Adornee = player.Character.Head
            billboard.AlwaysOnTop = true
            billboard.StudsOffset = Vector3.new(0, 2, 0)
            billboard.Parent = player.Character.Head
            
            local label = Instance.new("TextLabel")
            label.Size = UDim2.new(1, 0, 1, 0)
            label.BackgroundTransparency = 0.4
            label.BackgroundColor3 = role == "Murderer" and Color3.fromRGB(255, 0, 0) or role == "Sheriff" and Color3.fromRGB(0, 100, 255) or Color3.fromRGB(0, 200, 0)
            label.Text = role == "Murderer" and "🔪 УБИЙЦА" or role == "Sheriff" and "👮 ШЕРИФ" or "🟢 МИРНЫЙ"
            label.TextColor3 = Color3.fromRGB(255, 255, 255)
            label.Font = Enum.Font.GothamBold
            label.TextSize = 16
            label.TextScaled = true
            label.Parent = billboard
            
            banners[player] = billboard
        end
        
        RunService.Heartbeat:Connect(function()
            if not Settings.RoleVision then
                for _, banner in pairs(banners) do
                    pcall(function() banner:Destroy() end)
                end
                banners = {}
                return
            end
            
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") then
                    local role = GetRoleFromServer(player)
                    CreateBanner(player, role)
                end
            end
        end)
    end
    
    -- Подсветка убийцы
    local function HighlightMurderer()
        RunService.Heartbeat:Connect(function()
            if not Settings.HighlightMurderer then
                for _, player in pairs(Players:GetPlayers()) do
                    if player.Character then
                        local highlight = player.Character:FindFirstChildOfClass("Highlight")
                        if highlight then highlight:Destroy() end
                    end
                end
                return
            end
            
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character then
                    local isMurderer = false
                    for _, child in pairs(player.Character:GetChildren()) do
                        if child.Name == "MurdererTag" or child:IsA("BoolValue") and child.Name == "IsMurderer" then
                            isMurderer = true
                            break
                        end
                    end
                    
                    if isMurderer then
                        if not player.Character:FindFirstChildOfClass("Highlight") then
                            local highlight = Instance.new("Highlight")
                            highlight.Parent = player.Character
                            highlight.FillColor = Color3.fromRGB(255, 0, 0)
                            highlight.FillTransparency = 0.4
                            highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                            highlight.OutlineTransparency = 0.1
                        end
                    else
                        local highlight = player.Character:FindFirstChildOfClass("Highlight")
                        if highlight then highlight:Destroy() end
                    end
                end
            end
        end)
    end
    
    RoleESP()
    HighlightMurderer()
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

print("✅ 3D ULTRA MODE v6.1 загружен!")
print("🔑 Ключ: Godmodleon6727")
print("🎮 Текущая игра: " .. currentGame)

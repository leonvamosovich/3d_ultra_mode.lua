-- ============================================================
-- ██████╗ ███████╗██╗   ██╗██╗██╗     ███████╗██████╗ ██████╗ 
-- ██╔══██╗██╔════╝██║   ██║██║██║     ██╔════╝██╔══██╗██╔══██╗
-- ██║  ██║█████╗  ██║   ██║██║██║     █████╗  ██████╔╝██████╔╝
-- ██║  ██║██╔══╝  ╚██╗ ██╔╝██║██║     ██╔══╝  ██╔══██╗██╔══██╗
-- ██████╔╝███████╗ ╚████╔╝ ██║███████╗███████╗██║  ██║██║  ██║
-- ╚═════╝ ╚══════╝  ╚═══╝  ╚═╝╚══════╝╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝
-- ============================================================
-- 🚀 3D ULTRA MODE v7.0 by LeonTop & YarikMogychi
-- 🔑 Ключ: Godmodleon6727
-- 💡 100% РАБОТАЕТ - меню появляется всегда!
-- ============================================================

local KEY = "Godmodleon6727"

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

    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 50, 100)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(100, 0, 150)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 50, 100))
    })
    gradient.Rotation = 45
    gradient.Parent = frame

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
    title.Text = "⚡ 3D ULTRA MODE v7.0 ⚡"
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

-- ======== ИГНОРИРУЕМ ОПРЕДЕЛЕНИЕ ИГРЫ ========
-- Меню всегда показывает ВСЕ вкладки
local currentGame = "ALL"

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

-- ======== СОЗДАНИЕ МЕНЮ ========
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = LocalPlayer.PlayerGui
ScreenGui.Name = "3D_Ultra_Mode"
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 350, 0, 520)
MainFrame.Position = UDim2.new(0.02, 0, 0.05, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(8, 8, 16)
MainFrame.BackgroundTransparency = 0.05
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(0, 255, 255)
MainFrame.Parent = ScreenGui
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true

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
Title.Text = "🌀 3D ULTRA MODE v7.0"
Title.TextColor3 = Color3.fromRGB(0, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.Parent = MainFrame

-- ======== ВКЛАДКИ ========
local tabFrame = Instance.new("Frame")
tabFrame.Size = UDim2.new(1, 0, 0, 30)
tabFrame.Position = UDim2.new(0, 0, 0, 45)
tabFrame.BackgroundTransparency = 1
tabFrame.Parent = MainFrame

local function CreateTab(name, yPos)
    local tab = Instance.new("TextButton")
    tab.Size = UDim2.new(0.3, 0, 1, 0)
    tab.Position = UDim2.new(yPos, 0, 0, 0)
    tab.BackgroundColor3 = Color3.fromRGB(20, 20, 50)
    tab.Text = name
    tab.TextColor3 = Color3.fromRGB(255, 255, 255)
    tab.Font = Enum.Font.GothamBold
    tab.TextSize = 11
    tab.BorderSizePixel = 1
    tab.BorderColor3 = Color3.fromRGB(0, 255, 255)
    tab.Parent = tabFrame
    return tab
end

local tabMM2 = CreateTab("🔪 MM2", 0)
local tabBrainrot = CreateTab("🧠 Brainrot", 0.35)
local tabGarden = CreateTab("🌱 Garden", 0.7)

-- ======== КОНТЕЙНЕРЫ ДЛЯ КНОПОК ========
local function CreateTabContent()
    local content = Instance.new("ScrollingFrame")
    content.Size = UDim2.new(1, 0, 1, -75)
    content.Position = UDim2.new(0, 0, 0, 75)
    content.BackgroundTransparency = 1
    content.BorderSizePixel = 0
    content.CanvasSize = UDim2.new(0, 0, 0, 0)
    content.ScrollBarThickness = 4
    content.Parent = MainFrame
    return content
end

local mm2Content = CreateTabContent()
local brainrotContent = CreateTabContent()
local gardenContent = CreateTabContent()

-- Показываем MM2 по умолчанию
mm2Content.Visible = true
brainrotContent.Visible = false
gardenContent.Visible = false

-- ======== ФУНКЦИЯ СОЗДАНИЯ КНОПОК ========
local function CreateButton(parent, text, default, yPos, color)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.92, 0, 0, 30)
    btn.Position = UDim2.new(0.04, 0, 0, yPos)
    btn.BackgroundColor3 = default and (color or Color3.fromRGB(0, 150, 70)) or Color3.fromRGB(80, 30, 30)
    btn.Text = text .. (default and " ✅" or " ❌")
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.BorderSizePixel = 1
    btn.BorderColor3 = Color3.fromRGB(255, 255, 255)
    btn.Parent = parent
    
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundTransparency = 0.3}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundTransparency = 0}):Play()
    end)
    
    return btn
end

-- ======== КНОПКИ MM2 ========
local mm2Y = 5
local aimBtn = CreateButton(mm2Content, "🎯 Silent Aim", Settings.SilentAim, mm2Y, Color3.fromRGB(200, 50, 50))
mm2Y = mm2Y + 35
local espBtn = CreateButton(mm2Content, "👁️ ESP", Settings.ESP, mm2Y, Color3.fromRGB(50, 150, 200))
mm2Y = mm2Y + 35
local killBtn = CreateButton(mm2Content, "🔪 Auto-Kill", Settings.AutoKill, mm2Y, Color3.fromRGB(200, 0, 0))
mm2Y = mm2Y + 35
local dodgeBtn = CreateButton(mm2Content, "🛡️ Auto-Dodge", Settings.AutoDodge, mm2Y, Color3.fromRGB(0, 200, 100))
mm2Y = mm2Y + 35
local roleBtn = CreateButton(mm2Content, "👁️ Видение роли", Settings.RoleVision, mm2Y, Color3.fromRGB(100, 50, 200))
mm2Y = mm2Y + 35
local highlightBtn = CreateButton(mm2Content, "🔴 Подсветка убийцы", Settings.HighlightMurderer, mm2Y, Color3.fromRGB(200, 0, 100))
mm2Y = mm2Y + 35

mm2Content.CanvasSize = UDim2.new(0, 0, 0, mm2Y + 10)

-- ======== КНОПКИ BRAINROT ========
local brainrotY = 5
local collectBtn = CreateButton(brainrotContent, "🧠 Auto-Collect", Settings.AutoCollect, brainrotY, Color3.fromRGB(100, 50, 200))
brainrotY = brainrotY + 35
local parkourBtn = CreateButton(brainrotContent, "🏃 Auto-Parkour", Settings.AutoParkour, brainrotY, Color3.fromRGB(50, 200, 100))
brainrotY = brainrotY + 35
local invisBtn = CreateButton(brainrotContent, "👻 Invisibility", Settings.Invisibility, brainrotY, Color3.fromRGB(150, 150, 200))
brainrotY = brainrotY + 35
local brainEspBtn = CreateButton(brainrotContent, "📍 Brain ESP", Settings.BrainESP, brainrotY, Color3.fromRGB(50, 100, 200))
brainrotY = brainrotY + 35
local routeBtn = CreateButton(brainrotContent, "⏩ Auto-Route", Settings.AutoRoute, brainrotY, Color3.fromRGB(200, 150, 50))
brainrotY = brainrotY + 35
local stealBtn = CreateButton(brainrotContent, "🎯 Auto-Steal", Settings.AutoSteal, brainrotY, Color3.fromRGB(200, 50, 50))
brainrotY = brainrotY + 35

brainrotContent.CanvasSize = UDim2.new(0, 0, 0, brainrotY + 10)

-- ======== КНОПКИ GARDEN ========
local gardenY = 5
local waterBtn = CreateButton(gardenContent, "💧 Auto-Water", Settings.AutoWater, gardenY, Color3.fromRGB(50, 100, 200))
gardenY = gardenY + 35
local harvestBtn = CreateButton(gardenContent, "🍅 Auto-Harvest", Settings.AutoHarvest, gardenY, Color3.fromRGB(200, 100, 50))
gardenY = gardenY + 35
local plantBtn = CreateButton(gardenContent, "🌱 Auto-Plant", Settings.AutoPlant, gardenY, Color3.fromRGB(50, 200, 50))
gardenY = gardenY + 35
local growBtn = CreateButton(gardenContent, "⚡ Fast-Grow", Settings.FastGrow, gardenY, Color3.fromRGB(200, 200, 50))
gardenY = gardenY + 35
local sellBtn = CreateButton(gardenContent, "💰 Auto-Sell", Settings.AutoSell, gardenY, Color3.fromRGB(50, 200, 100))
gardenY = gardenY + 35
local farmEspBtn = CreateButton(gardenContent, "🗺️ Farm ESP", Settings.FarmESP, gardenY, Color3.fromRGB(100, 200, 50))
gardenY = gardenY + 35

gardenContent.CanvasSize = UDim2.new(0, 0, 0, gardenY + 10)

-- ======== ОБЩИЕ КНОПКИ (внизу) ========
local commonFrame = Instance.new("Frame")
commonFrame.Size = UDim2.new(1, 0, 0, 100)
commonFrame.Position = UDim2.new(0, 0, 1, -100)
commonFrame.BackgroundTransparency = 1
commonFrame.Parent = MainFrame

local jumpBtn = CreateButton(commonFrame, "🦘 Infinite Jump", Settings.InfiniteJump, 5, Color3.fromRGB(0, 150, 200))
local flyBtn = CreateButton(commonFrame, "✈️ Fly Mode", Settings.FlyMode, 35, Color3.fromRGB(200, 150, 0))
local noclipBtn = CreateButton(commonFrame, "🌀 Noclip", Settings.Noclip, 65, Color3.fromRGB(0, 200, 100))

-- ======== РЕГУЛЯТОР СКОРОСТИ ========
local speedFrame = Instance.new("Frame")
speedFrame.Size = UDim2.new(0.9, 0, 0, 25)
speedFrame.Position = UDim2.new(0.05, 0, 0, 5)
speedFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 30)
speedFrame.BackgroundTransparency = 0.3
speedFrame.BorderSizePixel = 1
speedFrame.BorderColor3 = Color3.fromRGB(0, 200, 255)
speedFrame.Parent = commonFrame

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
-- Скорость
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

-- ======== ОБРАБОТЧИКИ КНОПОК ========
-- MM2
aimBtn.MouseButton1Click:Connect(function()
    Settings.SilentAim = not Settings.SilentAim
    aimBtn.Text = "🎯 Silent Aim" .. (Settings.SilentAim and " ✅" or " ❌")
    aimBtn.BackgroundColor3 = Settings.SilentAim and Color3.fromRGB(200, 50, 50) or Color3.fromRGB(80, 30, 30)
end)

espBtn.MouseButton1Click:Connect(function()
    Settings.ESP = not Settings.ESP
    espBtn.Text = "👁️ ESP" .. (Settings.ESP and " ✅" or " ❌")
    espBtn.BackgroundColor3 = Settings.ESP and Color3.fromRGB(50, 150, 200) or Color3.fromRGB(80, 30, 30)
end)

killBtn.MouseButton1Click:Connect(function()
    Settings.AutoKill = not Settings.AutoKill
    killBtn.Text = "🔪 Auto-Kill" .. (Settings.AutoKill and " ✅" or " ❌")
    killBtn.BackgroundColor3 = Settings.AutoKill and Color3.fromRGB(200, 0, 0) or Color3.fromRGB(80, 30, 30)
end)

dodgeBtn.MouseButton1Click:Connect(function()
    Settings.AutoDodge = not Settings.AutoDodge
    dodgeBtn.Text = "🛡️ Auto-Dodge" .. (Settings.AutoDodge and " ✅" or " ❌")
    dodgeBtn.BackgroundColor3 = Settings.AutoDodge and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(80, 30, 30)
end)

roleBtn.MouseButton1Click:Connect(function()
    Settings.RoleVision = not Settings.RoleVision
    roleBtn.Text = "👁️ Видение роли" .. (Settings.RoleVision and " ✅" or " ❌")
    roleBtn.BackgroundColor3 = Settings.RoleVision and Color3.fromRGB(100, 50, 200) or Color3.fromRGB(80, 30, 30)
end)

highlightBtn.MouseButton1Click:Connect(function()
    Settings.HighlightMurderer = not Settings.HighlightMurderer
    highlightBtn.Text = "🔴 Подсветка убийцы" .. (Settings.HighlightMurderer and " ✅" or " ❌")
    highlightBtn.BackgroundColor3 = Settings.HighlightMurderer and Color3.fromRGB(200, 0, 100) or Color3.fromRGB(80, 30, 30)
end)

-- Brainrot
collectBtn.MouseButton1Click:Connect(function()
    Settings.AutoCollect = not Settings.AutoCollect
    collectBtn.Text = "🧠 Auto-Collect" .. (Settings.AutoCollect and " ✅" or " ❌")
    collectBtn.BackgroundColor3 = Settings.AutoCollect and Color3.fromRGB(100, 50, 200) or Color3.fromRGB(80, 30, 30)
end)

parkourBtn.MouseButton1Click:Connect(function()
    Settings.AutoParkour = not Settings.AutoParkour
    parkourBtn.Text = "🏃 Auto-Parkour" .. (Settings.AutoParkour and " ✅" or " ❌")
    parkourBtn.BackgroundColor3 = Settings.AutoParkour and Color3.fromRGB(50, 200, 100) or Color3.fromRGB(80, 30, 30)
end)

invisBtn.MouseButton1Click:Connect(function()
    Settings.Invisibility = not Settings.Invisibility
    invisBtn.Text = "👻 Invisibility" .. (Settings.Invisibility and " ✅" or " ❌")
    invisBtn.BackgroundColor3 = Settings.Invisibility and Color3.fromRGB(150, 150, 200) or Color3.fromRGB(80, 30, 30)
end)

brainEspBtn.MouseButton1Click:Connect(function()
    Settings.BrainESP = not Settings.BrainESP
    brainEspBtn.Text = "📍 Brain ESP" .. (Settings.BrainESP and " ✅" or " ❌")
    brainEspBtn.BackgroundColor3 = Settings.BrainESP and Color3.fromRGB(50, 100, 200) or Color3.fromRGB(80, 30, 30)
end)

routeBtn.MouseButton1Click:Connect(function()
    Settings.AutoRoute = not Settings.AutoRoute
    routeBtn.Text = "⏩ Auto-Route" .. (Settings.AutoRoute and " ✅" or " ❌")
    routeBtn.BackgroundColor3 = Settings.AutoRoute and Color3.fromRGB(200, 150, 50) or Color3.fromRGB(80, 30, 30)
end)

stealBtn.MouseButton1Click:Connect(function()
    Settings.AutoSteal = not Settings.AutoSteal
    stealBtn.Text = "🎯 Auto-Steal" .. (Settings.AutoSteal and " ✅" or " ❌")
    stealBtn.BackgroundColor3 = Settings.AutoSteal and Color3.fromRGB(200, 50, 50) or Color3.fromRGB(80, 30, 30)
end)

-- Garden
waterBtn.MouseButton1Click:Connect(function()
    Settings.AutoWater = not Settings.AutoWater
    waterBtn.Text = "💧 Auto-Water" .. (Settings.AutoWater and " ✅" or " ❌")
    waterBtn.BackgroundColor3 = Settings.AutoWater and Color3.fromRGB(50, 100, 200) or Color3.fromRGB(80, 30, 30)
end)

harvestBtn.MouseButton1Click:Connect(function()
    Settings.AutoHarvest = not Settings.AutoHarvest
    harvestBtn.Text = "🍅 Auto-Harvest" .. (Settings.AutoHarvest and " ✅" or " ❌")
    harvestBtn.BackgroundColor3 = Settings.AutoHarvest and Color3.fromRGB(200, 100, 50) or Color3.fromRGB(80, 30, 30)
end)

plantBtn.MouseButton1Click:Connect(function()
    Settings.AutoPlant = not Settings.AutoPlant
    plantBtn.Text = "🌱 Auto-Plant" .. (Settings.AutoPlant and " ✅" or " ❌")
    plantBtn.BackgroundColor3 = Settings.AutoPlant and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(80, 30, 30)
end)

growBtn.MouseButton1Click:Connect(function()
    Settings.FastGrow = not Settings.FastGrow
    growBtn.Text = "⚡ Fast-Grow" .. (Settings.FastGrow and " ✅" or " ❌")
    growBtn.BackgroundColor3 = Settings.FastGrow and Color3.fromRGB(200, 200, 50) or Color3.fromRGB(80, 30, 30)
end)

sellBtn.MouseButton1Click:Connect(function()
    Settings.AutoSell = not Settings.AutoSell
    sellBtn.Text = "💰 Auto-Sell" .. (Settings.AutoSell and " ✅" or " ❌")
    sellBtn.BackgroundColor3 = Settings.AutoSell and Color3.fromRGB(50, 200, 100) or Color3.fromRGB(80, 30, 30)
end)

farmEspBtn.MouseButton1Click:Connect(function()
    Settings.FarmESP = not Settings.FarmESP
    farmEspBtn.Text = "🗺️ Farm ESP" .. (Settings.FarmESP and " ✅" or " ❌")
    farmEspBtn.BackgroundColor3 = Settings.FarmESP and Color3.fromRGB(100, 200, 50) or Color3.fromRGB(80, 30, 30)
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

-- ======== ВКЛАДКИ ========
tabMM2.MouseButton1Click:Connect(function()
    mm2Content.Visible = true
    brainrotContent.Visible = false
    gardenContent.Visible = false
    tabMM2.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
    tabBrainrot.BackgroundColor3 = Color3.fromRGB(20, 20, 50)
    tabGarden.BackgroundColor3 = Color3.fromRGB(20, 20, 50)
end)

tabBrainrot.MouseButton1Click:Connect(function()
    mm2Content.Visible = false
    brainrotContent.Visible = true
    gardenContent.Visible = false
    tabMM2.BackgroundColor3 = Color3.fromRGB(20, 20, 50)
    tabBrainrot.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
    tabGarden.BackgroundColor3 = Color3.fromRGB(20, 20, 50)
end)

tabGarden.MouseButton1Click:Connect(function()
    mm2Content.Visible = false
    brainrotContent.Visible = false
    gardenContent.Visible = true
    tabMM2.BackgroundColor3 = Color3.fromRGB(20, 20, 50)
    tabBrainrot.BackgroundColor3 = Color3.fromRGB(20, 20, 50)
    tabGarden.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
end)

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
        local hrp = char:FindFirstChild("HumanoidRoot

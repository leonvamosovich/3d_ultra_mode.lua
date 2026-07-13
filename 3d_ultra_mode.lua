-- ============================================================
-- ██████╗ ███████╗██╗   ██╗██╗██╗     ███████╗██████╗ ██████╗ 
-- ██╔══██╗██╔════╝██║   ██║██║██║     ██╔════╝██╔══██╗██╔══██╗
-- ██║  ██║█████╗  ██║   ██║██║██║     █████╗  ██████╔╝██████╔╝
-- ██║  ██║██╔══╝  ╚██╗ ██╔╝██║██║     ██╔══╝  ██╔══██╗██╔══██╗
-- ██████╔╝███████╗ ╚████╔╝ ██║███████╗███████╗██║  ██║██║  ██║
-- ╚═════╝ ╚══════╝  ╚═══╝  ╚═╝╚══════╝╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝
-- ============================================================
-- 🚀 3D ULTRA MODE v3.0 by LeonTop & YarikMogychi
-- Ключ: Godmodleon6727
-- Для Delta / Murder Mystery 2
-- ============================================================

local KEY = "Godmodleon6727"

-- ======== ПРОВЕРКА КЛЮЧА ========
local function CheckKey()
    local dialog = Instance.new("ScreenGui")
    dialog.Name = "KeyDialog"
    dialog.Parent = game.Players.LocalPlayer.PlayerGui

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 420, 0, 240)
    frame.Position = UDim2.new(0.5, -210, 0.5, -120)
    frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    frame.BackgroundTransparency = 0.15
    frame.BorderSizePixel = 0
    frame.Parent = dialog

    -- 3D-тень
    local shadow = Instance.new("Frame")
    shadow.Size = UDim2.new(1, 0, 1, 0)
    shadow.Position = UDim2.new(0, 5, 0, 5)
    shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    shadow.BackgroundTransparency = 0.5
    shadow.BorderSizePixel = 0
    shadow.Parent = frame

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 55)
    title.Text = "⚡ 3D ULTRA MODE ⚡"
    title.TextColor3 = Color3.fromRGB(0, 255, 255)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 24
    title.BackgroundTransparency = 1
    title.Parent = frame

    local input = Instance.new("TextBox")
    input.Size = UDim2.new(0.8, 0, 0, 45)
    input.Position = UDim2.new(0.1, 0, 0, 70)
    input.BackgroundColor3 = Color3.fromRGB(20, 20, 50)
    input.Text = ""
    input.TextColor3 = Color3.fromRGB(255, 255, 255)
    input.Font = Enum.Font.Gotham
    input.TextSize = 18
    input.PlaceholderText = "🔑 Введите ключ доступа..."
    input.Parent = frame

    local submit = Instance.new("TextButton")
    submit.Size = UDim2.new(0.4, 0, 0, 45)
    submit.Position = UDim2.new(0.3, 0, 0, 135)
    submit.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
    submit.Text = "✅ АКТИВИРОВАТЬ"
    submit.TextColor3 = Color3.fromRGB(255, 255, 255)
    submit.Font = Enum.Font.GothamBold
    submit.TextSize = 16
    submit.Parent = frame

    local result = false
    submit.MouseButton1Click:Connect(function()
        if input.Text == KEY then
            result = true
            dialog:Destroy()
        else
            game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = "❌ ДОСТУП ЗАПРЕЩЁН",
                Text = "Неверный ключ!",
                Duration = 2,
            })
        end
    end)

    repeat wait() until result or not dialog.Parent
    return result
end

if not CheckKey() then
    return
end

game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "✅ 3D ULTRA MODE",
    Text = "Добро пожаловать! Режим активирован.",
    Duration = 2,
})

-- ======== ОСНОВНОЙ КОД ========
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
}

-- ======== 3D МЕНЮ ========
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = LocalPlayer.PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 260, 0, 350)
MainFrame.Position = UDim2.new(0, 15, 0, 50)
MainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MainFrame.BackgroundTransparency = 0.1
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui
MainFrame.Active = true
MainFrame.Draggable = true

-- 3D-эффект (двойная рамка)
local border1 = Instance.new("Frame")
border1.Size = UDim2.new(1, 0, 1, 0)
border1.BackgroundTransparency = 1
border1.BorderSizePixel = 2
border1.BorderColor3 = Color3.fromRGB(0, 255, 255)
border1.Parent = MainFrame

local border2 = Instance.new("Frame")
border2.Size = UDim2.new(1, -8, 1, -8)
border2.Position = UDim2.new(0, 4, 0, 4)
border2.BackgroundTransparency = 1
border2.BorderSizePixel = 1
border2.BorderColor3 = Color3.fromRGB(255, 0, 255)
border2.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(0, 20, 40)
Title.Text = "🌀 3D ULTRA MODE"
Title.TextColor3 = Color3.fromRGB(0, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.Parent = MainFrame

-- Функция создания 3D-кнопки
local function Create3DButton(text, default, yPos, color)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 35)
    btn.Position = UDim2.new(0.05, 0, 0, yPos)
    btn.BackgroundColor3 = default and (color or Color3.fromRGB(0, 150, 70)) or Color3.fromRGB(80, 30, 30)
    btn.Text = text .. (default and " ✅" or " ❌")
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.Parent = MainFrame
    return btn
end

-- Кнопки
local jumpBtn = Create3DButton("🦘 Бесконечный прыжок", Settings.InfiniteJump, 50, Color3.fromRGB(0, 150, 200))
local flyBtn = Create3DButton("✈️ Режим полёта", Settings.FlyMode, 95, Color3.fromRGB(200, 150, 0))
local noclipBtn = Create3DButton("🌀 Noclip", Settings.Noclip, 140, Color3.fromRGB(0, 200, 100))

-- Регулятор скорости
local speedFrame = Instance.new("Frame")
speedFrame.Size = UDim2.new(0.9, 0, 0, 35)
speedFrame.Position = UDim2.new(0.05, 0, 0, 185)
speedFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 50)
speedFrame.BackgroundTransparency = 0.2
speedFrame.BorderSizePixel = 0
speedFrame.Parent = MainFrame

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0.4, 0, 1, 0)
speedLabel.Position = UDim2.new(0, 0, 0, 0)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "🚀 Скорость: 50"
speedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
speedLabel.Font = Enum.Font.Gotham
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
speedReset.Text = "⬅"
speedReset.TextColor3 = Color3.fromRGB(255, 255, 255)
speedReset.Font = Enum.Font.GothamBold
speedReset.TextSize = 18
speedReset.Parent = speedFrame

-- Статус
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(0.9, 0, 0, 30)
statusLabel.Position = UDim2.new(0.05, 0, 0, 235)
statusLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
statusLabel.BackgroundTransparency = 0.3
statusLabel.Text = "🔮 ГОТОВ К РАБОТЕ"
statusLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
statusLabel.Font = Enum.Font.GothamBold
statusLabel.TextSize = 12
statusLabel.Parent = MainFrame

-- Инструкция
local infoLabel = Instance.new("TextLabel")
infoLabel.Size = UDim2.new(0.9, 0, 0, 40)
infoLabel.Position = UDim2.new(0.05, 0, 0, 275)
infoLabel.BackgroundTransparency = 1
infoLabel.Text = "Перетащи меню за заголовок\nПробел - прыжок"
infoLabel.TextColor3 = Color3.fromRGB(150, 150, 180)
infoLabel.Font = Enum.Font.Gotham
infoLabel.TextSize = 10
infoLabel.Parent = MainFrame

-- ======== ЛОГИКА ========

-- Обработчики кнопок
jumpBtn.MouseButton1Click:Connect(function()
    Settings.InfiniteJump = not Settings.InfiniteJump
    jumpBtn.Text = "🦘 Бесконечный прыжок" .. (Settings.InfiniteJump and " ✅" or " ❌")
    jumpBtn.BackgroundColor3 = Settings.InfiniteJump and Color3.fromRGB(0, 150, 200) or Color3.fromRGB(80, 30, 30)
    statusLabel.Text = Settings.InfiniteJump and "🟢 Прыжок: ВКЛ" or "🔴 Прыжок: ВЫКЛ"
end)

flyBtn.MouseButton1Click:Connect(function()
    Settings.FlyMode = not Settings.FlyMode
    flyBtn.Text = "✈️ Режим полёта" .. (Settings.FlyMode and " ✅" or " ❌")
    flyBtn.BackgroundColor3 = Settings.FlyMode and Color3.fromRGB(200, 150, 0) or Color3.fromRGB(80, 30, 30)
    statusLabel.Text = Settings.FlyMode and "🟢 Полёт: АКТИВЕН" or "🔴 Полёт: ВЫКЛ"
end)

noclipBtn.MouseButton1Click:Connect(function()
    Settings.Noclip = not Settings.Noclip
    noclipBtn.Text = "🌀 Noclip" .. (Settings.Noclip and " ✅" or " ❌")
    noclipBtn.BackgroundColor3 = Settings.Noclip and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(80, 30, 30)
    statusLabel.Text = Settings.Noclip and "🟢 Noclip: ВКЛ" or "🔴 Noclip: ВЫКЛ"
end)

-- Скорость
speedMinus.MouseButton1Click:Connect(function()
    Settings.Speed = math.max(16, Settings.Speed - 5)
    speedLabel.Text = "🚀 Скорость: " .. Settings.Speed
end)

speedPlus.MouseButton1Click:Connect(function()
    Settings.Speed = math.min(250, Settings.Speed + 5)
    speedLabel.Text = "🚀 Скорость: " .. Settings.Speed
end)

speedReset.MouseButton1Click:Connect(function()
    Settings.Speed = 50
    speedLabel.Text = "🚀 Скорость: 50"
end)

-- ======== ФУНКЦИИ ========

-- Бесконечный прыжок
UserInputService.JumpRequest:Connect(function()
    if Settings.InfiniteJump and LocalPlayer.Character then
        local humanoid = LocalPlayer.Character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

-- Режим полёта (удержание пробела)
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
    
    -- Noclip
    if Settings.Noclip then
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
    
    -- Полёт
    if Settings.FlyMode and flying then
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.CFrame = hrp.CFrame + Vector3.new(0, 0.5, 0)
        end
    end
end)

print("✅ 3D ULTRA MODE v3.0 загружен!")
print("🔑 Ключ: Godmodleon6727")

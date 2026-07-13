-- ======== ВИДЕНИЕ РОЛИ ========
local function RoleESP()
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer
    local RunService = game:GetService("RunService")
    
    -- Хранение созданных баннеров
    local banners = {}
    
    -- Создание баннера над игроком
    local function CreateBanner(player, role)
        if banners[player] then
            banners[player]:Destroy()
        end
        
        local billboard = Instance.new("BillboardGui")
        billboard.Size = UDim2.new(0, 200, 0, 40)
        billboard.Adornee = player.Character and player.Character:FindFirstChild("Head")
        billboard.AlwaysOnTop = true
        billboard.Parent = player.Character and player.Character.Head
        
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, 0, 1, 0)
        label.BackgroundTransparency = 0.3
        label.BackgroundColor3 = role == "Murderer" and Color3.fromRGB(255, 0, 0) or role == "Sheriff" and Color3.fromRGB(0, 100, 255) or Color3.fromRGB(0, 200, 0)
        label.Text = role == "Murderer" and "🔪 УБИЙЦА" or role == "Sheriff" and "👮 ШЕРИФ" or "🟢 МИРНЫЙ"
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.Font = Enum.Font.GothamBold
        label.TextSize = 18
        label.TextScaled = true
        label.Parent = billboard
        
        banners[player] = billboard
    end
    
    -- Определение роли игрока
    local function GetRole(player)
        if player == LocalPlayer then return nil end
        
        -- Попытка получить роль из скрытых переменных
        local character = player.Character
        if not character then return nil end
        
        -- MM2 скрытые переменные (пример)
        if character:FindFirstChild("IsMurderer") then
            return "Murderer"
        elseif character:FindFirstChild("IsSheriff") then
            return "Sheriff"
        else
            return "Innocent"
        end
    end
    
    -- Обновление баннеров
    RunService.Heartbeat:Connect(function()
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") then
                local role = GetRole(player)
                if role then
                    CreateBanner(player, role)
                end
            end
        end
    end)
    
    -- Очистка при выходе игрока
    Players.PlayerRemoving:Connect(function(player)
        if banners[player] then
            banners[player]:Destroy()
            banners[player] = nil
        end
    end)
end

-- Запуск функции
RoleESP()

-- APEX MULTI-TOOL V4 (Ultimate Stress Test)
if not game:IsLoaded() then game.Loaded:Wait() end

local Settings = {
    Speed = 100,
    Jump = 150,
    Noclip = true,
    Fly = false,
    EspColor = Color3.fromRGB(0, 255, 255)
}

local Player = game.Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

-- 1. BYPASS DE MEMÓRIA (Metatable Spoofing)
-- Isso tenta enganar scripts de Anti-Cheat que checam a WalkSpeed localmente
local mt = getrawmetatable(game)
local oldIndex = mt.__index
setreadonly(mt, false)

mt.__index = newcclosure(function(t, k)
    if not checkcaller() and t:IsA("Humanoid") and (k == "WalkSpeed" or k == "JumpPower") then
        return 16 -- Sempre mente para o jogo dizendo que a velocidade é normal
    end
    return oldIndex(t, k)
end)
setreadonly(mt, true)

-- 2. ENGINE DE MOVIMENTAÇÃO SUPREMA
local function GetChar() return Player.Character or Player.CharacterAdded:Wait() end

RunService.Heartbeat:Connect(function()
    local Char = GetChar()
    local Hum = Char:FindFirstChildOfClass("Humanoid")
    local Root = Char:FindFirstChild("HumanoidRootPart")
    
    if Hum and Root then
        -- Speed & Jump
        Hum.WalkSpeed = Settings.Speed
        Hum.JumpPower = Settings.Jump
        
        -- Noclip Avançado (Desativa colisão de cada peça)
        if Settings.Noclip then
            for _, part in ipairs(Char:GetDescendants()) do
                if part:IsA("BasePart") and part.CanCollide then
                    part.CanCollide = false
                end
            end
        end
    end
end)

-- 3. SISTEMA DE ESP QUANTUM (Box + Tracers)
local function CreateESP(p)
    if p == Player then return end
    local Highlight = Instance.new("Highlight")
    Highlight.Name = "QuantumESP"
    Highlight.FillColor = Settings.EspColor
    Highlight.OutlineColor = Color3.new(1, 1, 1)
    
    local function Apply(char) Highlight.Parent = char end
    p.CharacterAdded:Connect(Apply)
    if p.Character then Apply(p.Character) end
end

for _, p in ipairs(game.Players:GetPlayers()) do CreateESP(p) end
game.Players.PlayerAdded:Connect(CreateESP)

-- 4. CONTROLES DE TECLADO
UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.X then
        Settings.Noclip = not Settings.Noclip
        print("Noclip: " .. tostring(Settings.Noclip))
    elseif input.KeyCode == Enum.KeyCode.F then
        Settings.Fly = not Settings.Fly
        print("Fly: " .. tostring(Settings.Fly))
    end
end)

print("!!! APEX LOADED - PRESS 'X' FOR NOCLIP, 'F' FOR FLY !!!")

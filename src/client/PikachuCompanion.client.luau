--[[
    PikachuCompanion.client.luau
    Towarzysz Pikachu: Unosi się obok postaci, emituje iskry elektryczne 
    oraz obsługuje umiejętność Piorunowego Dasha [Klawisz E].
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local rootPart = character:WaitForChild("HumanoidRootPart")

local lastDashTime = 0
local pikachuModel: Model? = nil

-- Tworzenie wizualnego towarzysza Pikachu (Żółty model z uszkami i poświatą piorunów)
local function spawnPikachuCompanion(char: Model)
    local root = char:WaitForChild("HumanoidRootPart", 5)
    if not root then return end

    if pikachuModel then pikachuModel:Destroy() end

    local model = Instance.new("Model")
    model.Name = "PikachuCompanion"

    -- Główna głowa Pikachu (Żółta kulka/blok)
    local body = Instance.new("Part")
    body.Name = "Body"
    body.Size = Vector3.new(1.8, 1.8, 1.8)
    body.Shape = Enum.PartType.Ball
    body.Material = Enum.Material.SmoothPlastic
    body.Color = GameConfig.Colors.PikachuYellow
    body.CanCollide = false
    body.Anchored = true
    body.Parent = model

    -- Policzki Pikachu (Czerwone kropki)
    local cheekLeft = Instance.new("Part")
    cheekLeft.Size = Vector3.new(0.4, 0.4, 0.2)
    cheekLeft.Shape = Enum.PartType.Ball
    cheekLeft.Color = Color3.fromRGB(255, 0, 0)
    cheekLeft.CanCollide = false
    cheekLeft.Anchored = true
    cheekLeft.Parent = model

    -- Poświata i Iskry Piorunów wokół Pikachu
    local sparkles = Instance.new("Sparkles")
    sparkles.SparkleColor = GameConfig.Colors.PikachuYellow
    sparkles.Parent = body

    local light = Instance.new("PointLight")
    light.Color = GameConfig.Colors.PikachuYellow
    light.Range = 10
    light.Brightness = 2
    light.Parent = body

    model.Parent = char
    pikachuModel = model

    -- Pętla unoszenia się i podążania za ramieniem postaci (RenderStepped)
    RunService.RenderStepped:Connect(function()
        if not char or not char:Parent() or not root:Parent() then return end
        
        local time = os.clock()
        local hoverOffsetY = math.sin(time * GameConfig.Pikachu.FloatFrequency) * GameConfig.Pikachu.FloatAmplitude
        
        local targetCFrame = root.CFrame 
            * CFrame.new(GameConfig.Pikachu.FollowDistance + Vector3.new(0, hoverOffsetY, 0))

        body.CFrame = body.CFrame:Lerp(targetCFrame, 0.15)
        cheekLeft.CFrame = body.CFrame * CFrame.new(0.6, -0.2, -0.8)
    end)
end

-- Umiejętność: Piorunowy Dash (Thunder Dash)
local function performThunderDash()
    local now = os.clock()
    if now - lastDashTime < GameConfig.Pikachu.DashCooldown then
        print("Pikachu Dash się odnawia! Zostało: " .. math.ceil(GameConfig.Pikachu.DashCooldown - (now - lastDashTime)) .. "s")
        return
    end

    local char = player.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not root or not humanoid or humanoid.Health <= 0 then return end

    lastDashTime = now

    -- Odrzut postaci w stronę patrzenia
    local moveDir = humanoid.MoveDirection
    if moveDir.Magnitude == 0 then
        moveDir = root.CFrame.LookVector
    end

    root.AssemblyLinearVelocity = moveDir * GameConfig.Pikachu.DashPower + Vector3.new(0, 25, 0)

    -- Efekt rozbłysku pioruna
    local flash = Instance.new("PointLight")
    flash.Color = GameConfig.Colors.PikachuYellow
    flash.Range = 30
    flash.Brightness = 10
    flash.Parent = root
    task.delay(0.3, function() flash:Destroy() end)
    
    print("⚡ THUNDER DASH AKTYWOWANY! ⚡")
end

-- Rejestracja wciśnięcia klawisza E
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.E then
        performThunderDash()
    end
end)

-- Inicjalizacja przy wejściu postaci
player.CharacterAdded:Connect(function(newChar)
    character = newChar
    rootPart = newChar:WaitForChild("HumanoidRootPart")
    spawnPikachuCompanion(newChar)
end)

if character then
    spawnPikachuCompanion(character)
end

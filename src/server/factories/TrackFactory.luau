--[[
    TrackFactory.luau (Factory Method Pattern)
    Poprawiono pozycjonowanie geometryczne: Tor Obby rozpoczyna się wyżej (Y = 18, Z = -65)
    i wyrasta PONAD głównymi ekranami Lobby, dzięki czemu jest w 100% WIDOCZNY z każdego miejsca w Lobby!
]]

local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local DifficultyStrategy = require(Shared:WaitForChild("strategies"):WaitForChild("DifficultyStrategy"))

local TrackFactory = {}

local function buildChest(parent: Instance, position: Vector3)
    local model = Instance.new("Model")
    model.Name = "LootChestModel"

    local body = Instance.new("Part")
    body.Name = "ChestBody"
    body.Size = Vector3.new(4.5, 3, 3)
    body.Position = position + Vector3.new(0, 1.5, 0)
    body.Anchored = true
    body.CanCollide = true
    body.Material = Enum.Material.Wood
    body.Color = Color3.fromRGB(135, 75, 30)
    body.Parent = model

    local lid = Instance.new("Part")
    lid.Name = "ChestLid"
    lid.Size = Vector3.new(4.7, 1.2, 3.2)
    lid.Position = body.Position + Vector3.new(0, 2, 0)
    lid.Anchored = true
    lid.CanCollide = true
    lid.Material = Enum.Material.SmoothPlastic
    lid.Color = Color3.fromRGB(255, 215, 0)
    lid.Parent = model

    local sparkles = Instance.new("Sparkles")
    sparkles.SparkleColor = Color3.fromRGB(255, 215, 0)
    sparkles.Parent = body

    local sg = Instance.new("SurfaceGui")
    sg.Face = Enum.NormalId.Front
    sg.Parent = body

    local txt = Instance.new("TextLabel")
    txt.Size = UDim2.new(1, 0, 1, 0)
    txt.BackgroundTransparency = 1
    txt.Text = "📦 SKRZYNIA ZE ZDOBYCZĄ 📦\nDOTKNIJ, ABY OTWORZYĆ!"
    txt.TextColor3 = Color3.fromRGB(255, 255, 255)
    txt.Font = Enum.Font.FredokaOne
    txt.TextScaled = true
    txt.Parent = sg

    local opened = {}
    body.Touched:Connect(function(other)
        local char = other.Parent
        local player = Players:GetPlayerFromCharacter(char)
        if player and not opened[player.UserId] then
            opened[player.UserId] = true
            lid.CFrame = lid.CFrame * CFrame.Angles(math.rad(-45), 0, 0) + Vector3.new(0, 1, -1)

            local leaderstats = player:FindFirstChild("leaderstats")
            if leaderstats then
                local cash = leaderstats:FindFirstChild("Cash")
                local bonus = (GameConfig.ChestReward and GameConfig.ChestReward.CashBonus) or 1000
                if cash then cash.Value += bonus end
            end
        end
    end)

    model.Parent = parent
end

local function buildEvilMonster(position: Vector3, parent: Instance)
    local monster = Instance.new("Part")
    monster.Name = "EvilRedMonster"
    monster.Size = Vector3.new(4, 4, 4)
    monster.Shape = Enum.PartType.Ball
    monster.Position = position + Vector3.new(0, 3, 0)
    monster.Anchored = true
    monster.CanCollide = false
    monster.Material = Enum.Material.Neon
    monster.Color = Color3.fromRGB(220, 30, 30)
    monster.Parent = parent

    local fire = Instance.new("Fire")
    fire.Color = Color3.fromRGB(255, 0, 0)
    fire.Parent = monster

    task.spawn(function()
        local t = 0
        local startPos = monster.Position
        while monster and monster:Parent() do
            t += 0.05
            monster.Position = startPos + Vector3.new(math.sin(t * 2) * 5, math.abs(math.sin(t * 4)) * 2, 0)
            task.wait(0.03)
        end
    end)

    monster.Touched:Connect(function(other)
        local char = other.Parent
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum and hum.Health > 0 then hum.Health = 0 end
    end)
end

local function buildGoodMonster(position: Vector3, parent: Instance)
    local monster = Instance.new("Part")
    monster.Name = "GoodGreenMonster"
    monster.Size = Vector3.new(4, 4, 4)
    monster.Shape = Enum.PartType.Ball
    monster.Position = position + Vector3.new(0, 3, 0)
    monster.Anchored = true
    monster.CanCollide = false
    monster.Material = Enum.Material.Neon
    monster.Color = Color3.fromRGB(60, 179, 113)
    monster.Parent = parent

    local sparkles = Instance.new("Sparkles")
    sparkles.SparkleColor = Color3.fromRGB(100, 255, 150)
    sparkles.Parent = monster

    local cooldown = {}
    monster.Touched:Connect(function(other)
        local char = other.Parent
        local player = Players:GetPlayerFromCharacter(char)
        local root = char:FindFirstChild("HumanoidRootPart")
        if player and root and not cooldown[player.UserId] then
            cooldown[player.UserId] = true
            root.CFrame = root.CFrame + Vector3.new(0, 5, -25)
            task.delay(1.5, function() cooldown[player.UserId] = nil end)
        end
    end)
end

-- Rampa startowa prowadząca z podłogi Lobby na pierwszy podest Obby
local function buildLaunchRamp(parent: Instance, startPos: Vector3, endPos: Vector3)
    local steps = 6
    for i = 1, steps do
        local alpha = i / steps
        local pos = startPos:Lerp(endPos, alpha)

        local rampStep = Instance.new("Part")
        rampStep.Name = "RampStep_" .. i
        rampStep.Size = Vector3.new(10, 1.2, 5)
        rampStep.Position = pos
        rampStep.Anchored = true
        rampStep.CanCollide = true
        rampStep.Material = Enum.Material.Neon
        rampStep.Color = Color3.fromRGB(255, 215, 0)
        rampStep.Parent = parent

        local sg = Instance.new("SurfaceGui")
        sg.Face = Enum.NormalId.Top
        sg.Parent = rampStep

        local txt = Instance.new("TextLabel")
        txt.Size = UDim2.new(1, 0, 1, 0)
        txt.BackgroundTransparency = 1
        txt.Text = "🚀 WEJŚCIE NA TOR OBBY 🚀"
        txt.TextColor3 = Color3.fromRGB(20, 20, 30)
        txt.Font = Enum.Font.FredokaOne
        txt.TextScaled = true
        txt.Parent = sg
    end
end

function TrackFactory.createTrack(diffKey: string, container: Instance)
    print("--------------------------------------------------")
    print(string.format("🔍 [LOG 1/5] TrackFactory building started for difficulty: '%s'", diffKey))

    container:ClearAllChildren()

    local strat = DifficultyStrategy.getStrategy(diffKey)
    local trackFolder = Instance.new("Folder")
    trackFolder.Name = "ActiveTrack_" .. diffKey
    trackFolder.Parent = container

    local pSize = strat.platformSize
    local gapDist = strat.gapDistance
    local numTiers = strat.tiers
    local itemsPerTier = strat.itemsPerTier

    local shapes = {"Block", "Sphere", "Wedge"}
    local startX = 0
    -- PRZESUNIĘCIE TORU: Z = -65, Y = 18 (PONAD EKRANAMI LOBBY!)
    local currentZ = -65
    local currentY = 18
    local stageCounter = 1

    -- Budowa rampy wejściowej z Lobby (Z = -42, Y = 1) do pierwszego podestu (Z = -65, Y = 18)
    buildLaunchRamp(trackFolder, Vector3.new(0, 1, -42), Vector3.new(0, 17, -62))

    local evilCount = 0
    local goodCount = 0

    for tier = 1, numTiers do
        for i = 1, itemsPerTier do
            local shapeType = shapes[((stageCounter - 1) % 3) + 1]

            local part: BasePart
            if shapeType == "Wedge" then
                part = Instance.new("WedgePart")
                part.Size = pSize
            elseif shapeType == "Sphere" then
                part = Instance.new("Part")
                part.Shape = Enum.PartType.Ball
                local diameter = math.max(pSize.X * 1.35, 9.5)
                part.Size = Vector3.new(diameter, diameter, diameter)
            else
                part = Instance.new("Part")
                part.Size = pSize
            end

            local color32 = GameConfig.ColorPalette32[((stageCounter - 1) % #GameConfig.ColorPalette32) + 1]

            part.Name = "ObbyStage_" .. stageCounter
            part.Position = Vector3.new(startX, currentY, currentZ)
            part.Anchored = true
            part.CanCollide = true
            part.Transparency = 0
            part.Material = Enum.Material.SmoothPlastic
            part.Color = color32
            part.Parent = trackFolder

            local sg = Instance.new("SurfaceGui")
            sg.Face = Enum.NormalId.Top
            sg.Parent = part

            local txt = Instance.new("TextLabel")
            txt.Size = UDim2.new(1, 0, 1, 0)
            txt.BackgroundTransparency = 1
            txt.Text = string.format("%s\nL%d - STAGE %d", strat.name, tier, stageCounter)
            txt.TextColor3 = Color3.fromRGB(245, 245, 250)
            txt.Font = Enum.Font.FredokaOne
            txt.TextScaled = true
            txt.Parent = sg

            if strat.evilMonstersCount > 0 and (stageCounter % 3 == 0) and evilCount < strat.evilMonstersCount then
                evilCount += 1
                buildEvilMonster(part.Position, trackFolder)
            elseif strat.goodMonstersCount > 0 and (stageCounter % 7 == 0) and goodCount < strat.goodMonstersCount then
                goodCount += 1
                buildGoodMonster(part.Position, trackFolder)
            end

            stageCounter += 1
            currentZ -= gapDist
            currentY += 0.8 -- Łagodne pnięcie się w górę w stronę nieba!
        end

        if tier < numTiers do
            for step = 1, 3 do
                currentZ -= gapDist * 0.9
                currentY += 4.5

                local stepWedge = Instance.new("WedgePart")
                stepWedge.Name = "TierTransitionWedge_" .. tier .. "_" .. step
                stepWedge.Size = Vector3.new(pSize.X * 1.4, 2, pSize.Z * 1.4)
                stepWedge.Position = Vector3.new(startX, currentY, currentZ)
                stepWedge.Anchored = true
                stepWedge.CanCollide = true
                stepWedge.Transparency = 0
                stepWedge.Material = Enum.Material.SmoothPlastic
                stepWedge.Color = Color3.fromRGB(240, 200, 40)
                stepWedge.Parent = trackFolder
            end
            currentZ -= gapDist
            currentY += 2
        end
    end

    local finishPad = Instance.new("Part")
    finishPad.Name = "FinishPlatform_" .. diffKey
    finishPad.Size = Vector3.new(24, 2, 22)
    finishPad.Position = Vector3.new(startX, currentY, currentZ - 18)
    finishPad.Anchored = true
    finishPad.CanCollide = true
    finishPad.Transparency = 0
    finishPad.Material = Enum.Material.SmoothPlastic
    finishPad.Color = Color3.fromRGB(245, 245, 250)
    finishPad.Parent = trackFolder

    local trophy = Instance.new("Part")
    trophy.Name = "GoldTrophy"
    trophy.Size = Vector3.new(5, 7, 5)
    trophy.Position = finishPad.Position + Vector3.new(-6, 4.5, 0)
    trophy.Anchored = true
    trophy.CanCollide = false
    trophy.Material = Enum.Material.Neon
    trophy.Color = Color3.fromRGB(255, 215, 0)
    trophy.Parent = trackFolder

    buildChest(trackFolder, finishPad.Position + Vector3.new(0, 0, 0))

    local returnPortal = Instance.new("Part")
    returnPortal.Name = "ReturnToShopPortal"
    returnPortal.Size = Vector3.new(6, 1, 6)
    returnPortal.Position = finishPad.Position + Vector3.new(7, 0.6, 0)
    returnPortal.Anchored = true
    returnPortal.CanCollide = true
    returnPortal.Material = Enum.Material.Neon
    returnPortal.Color = Color3.fromRGB(70, 180, 240)
    returnPortal.Parent = trackFolder

    local portalCooldown = {}
    returnPortal.Touched:Connect(function(other)
        local char = other.Parent
        local player = Players:GetPlayerFromCharacter(char)
        local root = char:FindFirstChild("HumanoidRootPart")
        if player and root and not portalCooldown[player.UserId] then
            portalCooldown[player.UserId] = true
            root.CFrame = CFrame.new(0, 4, -16)
            task.delay(2, function() portalCooldown[player.UserId] = nil end)
        end
    end)

    print(string.format("✅ [LOG 5/5] TrackFactory SUCCESS! Track '%s' elevated (Y=18..%d) OVER Lobby screens!", diffKey, math.floor(currentY)))
    print("--------------------------------------------------")
    return trackFolder
end

return TrackFactory

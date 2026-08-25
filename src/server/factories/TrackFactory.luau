--[[
    TrackFactory.luau (Factory Method)
    Jedyne miejsce budowy toru obby. ObbyGenerator tylko woła createTrack.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local DifficultyStrategy = require(Shared:WaitForChild("strategies"):WaitForChild("DifficultyStrategy"))
local PlayerStats = require(script.Parent.Parent:WaitForChild("PlayerStats"))

local TrackFactory = {}

local function findStagePart(trackFolder: Instance, stageIndex: number): BasePart?
    local exact = trackFolder:FindFirstChild("ObbyStage_" .. stageIndex)
    if exact and exact:IsA("BasePart") then
        return exact
    end
    for _, desc in ipairs(trackFolder:GetDescendants()) do
        if desc:IsA("BasePart") then
            local number = tonumber(string.match(desc.Name, "^ObbyStage_(%d+)"))
            if number == stageIndex then
                return desc
            end
        end
    end
    return nil
end

local function animateHorizontalPatrol(monster: BasePart, basePos: Vector3, patrolRadius: number, duration: number)
    monster.CFrame = CFrame.new(basePos + Vector3.new(-patrolRadius, 0, 0))
    local tweenInfo = TweenInfo.new(duration, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
    TweenService:Create(monster, tweenInfo, {
        CFrame = CFrame.new(basePos + Vector3.new(patrolRadius, 0, 0)),
    }):Play()
end

local function spawnEvilMonster(platformCenter: Vector3, parent: Instance)
    local monster = Instance.new("Part")
    monster.Name = "EvilRedMonster"
    monster.Size = Vector3.new(4.2, 4.2, 4.2)
    monster.Shape = Enum.PartType.Ball
    monster.CFrame = CFrame.new(platformCenter + Vector3.new(0, 3.5, 0))
    monster.Anchored = true
    monster.CanCollide = false
    monster.Material = Enum.Material.Neon
    monster.Color = Color3.fromRGB(220, 30, 30)
    monster.Parent = parent

    local fire = Instance.new("Fire")
    fire.Color = Color3.fromRGB(255, 0, 0)
    fire.Size = 6
    fire.Parent = monster

    animateHorizontalPatrol(monster, platformCenter + Vector3.new(0, 3.5, 0), 14, 1.8)

    local hitCooldown = {}
    monster.Touched:Connect(function(other)
        local character = other.Parent
        local player = Players:GetPlayerFromCharacter(character)
        local root = character and character:FindFirstChild("HumanoidRootPart")
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if player and root and humanoid and humanoid.Health > 0 and not hitCooldown[player.UserId] then
            hitCooldown[player.UserId] = true
            root.AssemblyLinearVelocity = Vector3.zero
            root.CFrame = GameConfig.LobbySpawnCFrame
            task.delay(1.5, function()
                hitCooldown[player.UserId] = nil
            end)
        end
    end)
end

local function spawnGoodMonster(stageIndex: number, trackFolder: Instance, platformCenter: Vector3)
    local monster = Instance.new("Part")
    monster.Name = "GoodGreenMonster"
    monster.Size = Vector3.new(4.2, 4.2, 4.2)
    monster.Shape = Enum.PartType.Ball
    monster.CFrame = CFrame.new(platformCenter + Vector3.new(0, 3.5, 0))
    monster.Anchored = true
    monster.CanCollide = false
    monster.Material = Enum.Material.Neon
    monster.Color = Color3.fromRGB(60, 179, 113)
    monster.Parent = trackFolder

    local sparkles = Instance.new("Sparkles")
    sparkles.SparkleColor = Color3.fromRGB(100, 255, 150)
    sparkles.Parent = monster

    animateHorizontalPatrol(monster, platformCenter + Vector3.new(0, 3.5, 0), 14, 2.2)

    local cooldown = {}
    monster.Touched:Connect(function(other)
        local character = other.Parent
        local player = Players:GetPlayerFromCharacter(character)
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if player and root and not cooldown[player.UserId] then
            cooldown[player.UserId] = true
            local nextStage = findStagePart(trackFolder, stageIndex + 1) or findStagePart(trackFolder, stageIndex + 2)
            if nextStage then
                root.CFrame = CFrame.new(nextStage.Position + Vector3.new(0, 4, 0))
            else
                root.CFrame = root.CFrame + Vector3.new(0, 4, -14)
            end
            task.delay(1.5, function()
                cooldown[player.UserId] = nil
            end)
        end
    end)
end

local function grantStageCash(player: Player, rewarded: { [number]: boolean }, cashPerStage: number)
    if rewarded[player.UserId] then
        return
    end
    rewarded[player.UserId] = true
    PlayerStats.addCash(player, cashPerStage)
end

local function showRewardBanner(player: Player, ticketReward: number, trophyCash: number)
    local playerGui = player:FindFirstChildOfClass("PlayerGui")
    if not playerGui then
        return
    end
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "RewardNotification"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0.5, 0, 0.15, 0)
    frame.Position = UDim2.new(0.25, 0, 0.15, 0)
    frame.BackgroundColor3 = Color3.fromRGB(255, 205, 20)
    frame.BorderSizePixel = 0
    frame.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 16)
    corner.Parent = frame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -10, 1, -10)
    label.Position = UDim2.new(0, 5, 0, 5)
    label.BackgroundTransparency = 1
    label.Text = string.format("🎟️ ZDOBYŁEŚ KUPONY NA ZJEŻDŻALNIĘ!\n+ %d KUPONÓW I +$%d DOLARÓW!", ticketReward, trophyCash)
    label.TextColor3 = Color3.fromRGB(20, 20, 35)
    label.Font = Enum.Font.FredokaOne
    label.TextScaled = true
    label.Parent = frame

    task.delay(4, function()
        screenGui:Destroy()
    end)
end

function TrackFactory.createTrack(diffKey: string, container: Instance): Folder
    local strat = DifficultyStrategy.getStrategy(diffKey)
    local totalItems = strat.tiers * strat.itemsPerTier
    local palette = GameConfig.ColorPalette32

    local trackFolder = Instance.new("Folder")
    trackFolder.Name = "ActiveTrack_" .. strat.key
    trackFolder.Parent = container

    local availableStages = {}
    for stage = 2, math.max(2, totalItems - 1) do
        table.insert(availableStages, stage)
    end

    local goodIndices = {}
    local evilIndices = {}
    for _ = 1, strat.goodMonstersCount do
        if #availableStages > 0 then
            local index = math.random(1, #availableStages)
            goodIndices[availableStages[index]] = true
            table.remove(availableStages, index)
        end
    end
    for _ = 1, strat.evilMonstersCount do
        if #availableStages > 0 then
            local index = math.random(1, #availableStages)
            evilIndices[availableStages[index]] = true
            table.remove(availableStages, index)
        end
    end

    local tierDirections = {
        Vector3.new(0, 0, -1),
        Vector3.new(1, 0, 0),
        Vector3.new(0, 0, 1),
        Vector3.new(-1, 0, 0),
    }

    local currentPos = Vector3.new(0, 3, -65)
    local pSize = strat.platformSize
    local gapDist = strat.gapDistance

    for stage = 1, totalItems do
        local currentTier = math.floor((stage - 1) / strat.itemsPerTier) + 1
        local dirVector = tierDirections[((currentTier - 1) % 4) + 1]
        local rightVector = Vector3.new(-dirVector.Z, 0, dirVector.X)
        local color = palette[((stage - 1) % #palette) + 1]
        local stageRewarded = {}

        if currentTier == 3 and (stage % 2 == 0) then
            local wallModel = Instance.new("Model")
            wallModel.Name = "ObbyStage_" .. stage .. "_UpwardBeamWall"

            local beamWidth = pSize.X * 2.0
            local beamThickness = 2.2
            local singleBeamHeight = 1.15

            local basePad = Instance.new("Part")
            basePad.Name = "ObbyStage_" .. stage
            basePad.Size = Vector3.new(beamWidth, 1.2, beamThickness + 2.0)
            basePad.Position = currentPos
            basePad.Anchored = true
            basePad.CanCollide = true
            basePad.Material = Enum.Material.SmoothPlastic
            basePad.Color = color
            basePad.Parent = wallModel
            basePad.Touched:Connect(function(other)
                local player = Players:GetPlayerFromCharacter(other.Parent)
                if player then
                    grantStageCash(player, stageRewarded, strat.cashPerStage)
                end
            end)

            for beamIndex = 1, 4 do
                local beamY = currentPos.Y + (beamIndex * singleBeamHeight) - 0.1
                local beamPart = Instance.new("Part")
                beamPart.Name = string.format("BeamLog_Upward_%d", beamIndex)
                beamPart.Size = Vector3.new(beamWidth, singleBeamHeight, beamThickness)
                beamPart.CFrame = CFrame.new(
                    Vector3.new(currentPos.X, beamY, currentPos.Z),
                    Vector3.new(currentPos.X, beamY, currentPos.Z) + dirVector
                )
                beamPart.Anchored = true
                beamPart.CanCollide = true
                beamPart.Material = Enum.Material.Wood
                beamPart.Color = Color3.fromRGB(155, 90, 40)
                beamPart.Parent = wallModel
            end

            wallModel.Parent = trackFolder
        elseif stage % 3 == 0 then
            local triSize = Vector3.new(pSize.X * 0.85, pSize.Y, pSize.Z * 1.1)

            local leftTri = Instance.new("WedgePart")
            leftTri.Name = "ObbyStage_" .. stage .. "_LeftTri"
            leftTri.Size = triSize
            leftTri.CFrame = CFrame.new(currentPos - (rightVector * 4.8), currentPos - (rightVector * 4.8) + dirVector)
            leftTri.Anchored = true
            leftTri.CanCollide = true
            leftTri.Material = Enum.Material.SmoothPlastic
            leftTri.Color = color
            leftTri.Parent = trackFolder

            local rightTri = Instance.new("WedgePart")
            rightTri.Name = "ObbyStage_" .. stage .. "_RightTri"
            rightTri.Size = triSize
            rightTri.CFrame = CFrame.new(currentPos + (rightVector * 4.8), currentPos + (rightVector * 4.8) + dirVector)
            rightTri.Anchored = true
            rightTri.CanCollide = true
            rightTri.Material = Enum.Material.SmoothPlastic
            rightTri.Color = color
            rightTri.Parent = trackFolder

            local function onTriTouch(other)
                local player = Players:GetPlayerFromCharacter(other.Parent)
                if player then
                    grantStageCash(player, stageRewarded, strat.cashPerStage)
                end
            end
            leftTri.Touched:Connect(onTriTouch)
            rightTri.Touched:Connect(onTriTouch)
        else
            local part = Instance.new("Part")
            part.Name = "ObbyStage_" .. stage
            part.Size = pSize
            part.Position = currentPos
            part.Anchored = true
            part.CanCollide = true
            part.Material = Enum.Material.SmoothPlastic
            part.Color = color
            part.Parent = trackFolder
            part.Touched:Connect(function(other)
                local player = Players:GetPlayerFromCharacter(other.Parent)
                if player then
                    grantStageCash(player, stageRewarded, strat.cashPerStage)
                end
            end)
        end

        if goodIndices[stage] then
            spawnGoodMonster(stage, trackFolder, currentPos)
        elseif evilIndices[stage] then
            spawnEvilMonster(currentPos, trackFolder)
        end

        if stage % strat.itemsPerTier ~= 0 then
            currentPos = currentPos + (dirVector * gapDist) + Vector3.new(0, 0.5, 0)
        end

        if (stage % strat.itemsPerTier == 0) and (stage < totalItems) then
            local nextTier = currentTier + 1
            local nextDirVector = tierDirections[((nextTier - 1) % 4) + 1]

            for step = 1, 6 do
                local ratio = step / 6
                local stepDir = (dirVector * (1 - ratio * 0.75)) + (nextDirVector * (ratio * 0.95))
                currentPos = currentPos + (stepDir.Unit * 5.8) + Vector3.new(0, 1.8, 0)

                local wedgeStep = Instance.new("WedgePart")
                wedgeStep.Name = string.format("TransitionStair_Step%d", step)
                wedgeStep.Size = Vector3.new(16, 2.2, 8.5)
                wedgeStep.CFrame = CFrame.new(currentPos, currentPos + stepDir)
                wedgeStep.Anchored = true
                wedgeStep.CanCollide = true
                wedgeStep.Material = Enum.Material.SmoothPlastic
                wedgeStep.Color = Color3.fromRGB(240, 200, 40)
                wedgeStep.Parent = trackFolder
            end

            currentPos = currentPos + (nextDirVector * 6.0) + Vector3.new(0, 2.5, 0)

            local challengeSphere = Instance.new("Part")
            challengeSphere.Name = "ChallengeSphere_Tier" .. nextTier
            challengeSphere.Shape = Enum.PartType.Ball
            challengeSphere.Size = Vector3.new(15, 15, 15)
            challengeSphere.Position = currentPos
            challengeSphere.Anchored = true
            challengeSphere.CanCollide = true
            challengeSphere.Material = Enum.Material.Neon
            challengeSphere.Color = Color3.fromRGB(255, 215, 0)
            challengeSphere.Parent = trackFolder

            local sphereSparkles = Instance.new("Sparkles")
            sphereSparkles.SparkleColor = Color3.fromRGB(255, 255, 255)
            sphereSparkles.Parent = challengeSphere

            currentPos = currentPos + (nextDirVector * gapDist) + Vector3.new(0, 1.2, 0)
        end
    end

    local lastDirVector = tierDirections[((strat.tiers - 1) % 4) + 1]
    local finishPos = currentPos + (lastDirVector * 10.0)

    local finishPad = Instance.new("Part")
    finishPad.Name = "FinishPlatform_" .. strat.key
    finishPad.Size = Vector3.new(24, 2, 24)
    finishPad.Position = finishPos
    finishPad.Anchored = true
    finishPad.CanCollide = true
    finishPad.Material = Enum.Material.SmoothPlastic
    finishPad.Color = Color3.fromRGB(245, 245, 250)
    finishPad.Parent = trackFolder

    local chestModel = Instance.new("Model")
    chestModel.Name = "LootChestModel"

    local body = Instance.new("Part")
    body.Name = "ChestBody"
    body.Size = Vector3.new(5.2, 3.0, 3.8)
    body.Position = finishPad.Position + Vector3.new(6, 1.5, 0)
    body.Anchored = true
    body.CanCollide = true
    body.Material = Enum.Material.Wood
    body.Color = Color3.fromRGB(135, 75, 30)
    body.Parent = chestModel

    local lid = Instance.new("Part")
    lid.Name = "ChestLid"
    lid.Size = Vector3.new(5.4, 1.2, 4.0)
    lid.CFrame = CFrame.new(body.Position + Vector3.new(0, 1.6, 0))
    lid.Anchored = true
    lid.CanCollide = true
    lid.Material = Enum.Material.SmoothPlastic
    lid.Color = Color3.fromRGB(255, 215, 0)
    lid.Parent = chestModel
    chestModel.Parent = trackFolder

    local yellowPillar = Instance.new("Part")
    yellowPillar.Name = "YellowTeleportPillar"
    yellowPillar.Size = Vector3.new(4.5, 11, 4.5)
    yellowPillar.Position = finishPad.Position + Vector3.new(-7, 5.5, 0)
    yellowPillar.Anchored = true
    yellowPillar.CanCollide = false
    yellowPillar.Material = Enum.Material.Neon
    yellowPillar.Color = GameConfig.Colors.SparkYellow
    yellowPillar.Parent = trackFolder

    local pillarSparkles = Instance.new("Sparkles")
    pillarSparkles.SparkleColor = GameConfig.Colors.SparkYellow
    pillarSparkles.Parent = yellowPillar

    local pillarGui = Instance.new("SurfaceGui")
    pillarGui.Face = Enum.NormalId.Front
    pillarGui.LightInfluence = 0
    pillarGui.Parent = yellowPillar

    local pillarText = Instance.new("TextLabel")
    pillarText.Size = UDim2.new(1, -6, 1, -6)
    pillarText.Position = UDim2.new(0, 3, 0, 3)
    pillarText.BackgroundTransparency = 1
    pillarText.Text = "⚡ POWRÓT DO LOBBY\n[ WEJDŹ W SŁUP ]"
    pillarText.TextColor3 = Color3.fromRGB(20, 20, 35)
    pillarText.Font = Enum.Font.FredokaOne
    pillarText.TextScaled = true
    pillarText.Parent = pillarGui

    local slideGate = Instance.new("Part")
    slideGate.Name = "FinishWaterSlideGate"
    slideGate.Size = Vector3.new(6, 6, 6)
    slideGate.Position = finishPad.Position + Vector3.new(0, 3.5, -8)
    slideGate.Anchored = true
    slideGate.Material = Enum.Material.Glass
    slideGate.Transparency = 0.2
    slideGate.Color = Color3.fromRGB(0, 190, 255)
    slideGate.Parent = trackFolder

    local slideGui = Instance.new("SurfaceGui")
    slideGui.Face = Enum.NormalId.Front
    slideGui.LightInfluence = 0
    slideGui.Parent = slideGate

    local slideText = Instance.new("TextLabel")
    slideText.Size = UDim2.new(1, -6, 1, -6)
    slideText.Position = UDim2.new(0, 3, 0, 3)
    slideText.BackgroundTransparency = 1
    slideText.Text = "🏄 ZJEŻDŻALNIA WODNA W LOBBY!\n[ 🎟️ WEJDŹ Z KUPONEM ]"
    slideText.TextColor3 = Color3.fromRGB(255, 255, 255)
    slideText.Font = Enum.Font.FredokaOne
    slideText.TextScaled = true
    slideText.Parent = slideGui

    local rewardedPlayers = {}
    local function grantFinishReward(player: Player)
        if rewardedPlayers[player.UserId] then
            return
        end
        rewardedPlayers[player.UserId] = true
        lid.CFrame = CFrame.new(body.Position + Vector3.new(0, 2.5, -1.2)) * CFrame.Angles(math.rad(-60), 0, 0)
        local chestSparkles = Instance.new("Sparkles")
        chestSparkles.SparkleColor = GameConfig.Colors.SparkYellow
        chestSparkles.Parent = body
        PlayerStats.addCash(player, strat.trophyCash)
        PlayerStats.addTickets(player, strat.ticketReward)
        player:SetAttribute("WonTrophy", true)
        showRewardBanner(player, strat.ticketReward, strat.trophyCash)
    end

    local function onFinishTouch(other: BasePart)
        local player = Players:GetPlayerFromCharacter(other.Parent)
        if player then
            grantFinishReward(player)
        end
    end

    finishPad.Touched:Connect(onFinishTouch)
    body.Touched:Connect(onFinishTouch)
    lid.Touched:Connect(onFinishTouch)

    local slideCooldown = {}
    slideGate.Touched:Connect(function(other)
        local character = other.Parent
        local player = Players:GetPlayerFromCharacter(character)
        local root = character and character:FindFirstChild("HumanoidRootPart")
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if player and root and humanoid and not slideCooldown[player.UserId] then
            slideCooldown[player.UserId] = true
            grantFinishReward(player)
            if PlayerStats.trySpendTickets(player, 1) then
                humanoid.Sit = true
                root.AssemblyLinearVelocity = Vector3.zero
                root.CFrame = GameConfig.SlideDropCFrame
            end
            task.delay(1.5, function()
                slideCooldown[player.UserId] = nil
            end)
        end
    end)

    local pillarCooldown = {}
    yellowPillar.Touched:Connect(function(other)
        local character = other.Parent
        local player = Players:GetPlayerFromCharacter(character)
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if player and root and not pillarCooldown[player.UserId] then
            pillarCooldown[player.UserId] = true
            grantFinishReward(player)
            root.AssemblyLinearVelocity = Vector3.zero
            root.CFrame = GameConfig.LobbySpawnCFrame
            task.delay(1.5, function()
                pillarCooldown[player.UserId] = nil
            end)
        end
    end)

    return trackFolder
end

return TrackFactory

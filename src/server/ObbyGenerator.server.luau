--[[
    ObbyGenerator.server.luau
    - 100% GWARANTOWANE PRZYZNAWANIE KUPONÓW NA MECIE OBBY (ŁATWY = +1, ŚREDNI = +3, TRUDNY = +5 KUPONÓW):
      1. Dotknięcie platformy mety (FinishPlatform) LUB otworzenie Skrzyni (LootChest) natychmiastowo dodaje Kupony (WaterSlideTickets) do leaderstats gracza!
      2. Wyświetla duży, czytelny komunikat na ekranie gracza o zdobytych kuponach i cashu.
      3. Otwiera skrzynię z iskrami Sparkles i umożliwia przejście przez zablokowaną ściankę w Lobby!
]]

local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

print("==================================================")
print("🎟️ [GUARANTEED TICKET REWARD ENGINE] Ensuring instant ticket rewards on finish platform & chest touch...")

local obbyFolder = Workspace:FindFirstChild("DynamicObbyTrack")
if not obbyFolder then
    obbyFolder = Instance.new("Folder")
    obbyFolder.Name = "DynamicObbyTrack"
    obbyFolder.Parent = Workspace
end

local baseplate = Workspace:FindFirstChild("Baseplate")
if baseplate then baseplate:Destroy() end

local Palette32 = {
    Color3.fromRGB(46, 139, 87), Color3.fromRGB(60, 179, 113), Color3.fromRGB(34, 139, 34),
    Color3.fromRGB(30, 144, 255), Color3.fromRGB(70, 180, 240), Color3.fromRGB(25, 40, 110),
    Color3.fromRGB(220, 50, 50), Color3.fromRGB(150, 30, 50), Color3.fromRGB(235, 90, 80),
    Color3.fromRGB(35, 35, 40), Color3.fromRGB(20, 20, 25), Color3.fromRGB(148, 0, 211),
    Color3.fromRGB(160, 50, 160), Color3.fromRGB(90, 30, 130), Color3.fromRGB(240, 200, 40),
    Color3.fromRGB(230, 190, 80), Color3.fromRGB(240, 130, 40), Color3.fromRGB(245, 160, 90),
    Color3.fromRGB(235, 80, 150), Color3.fromRGB(200, 50, 120), Color3.fromRGB(40, 190, 180),
    Color3.fromRGB(20, 130, 140), Color3.fromRGB(130, 75, 40), Color3.fromRGB(85, 50, 30),
    Color3.fromRGB(245, 245, 250), Color3.fromRGB(190, 195, 205), Color3.fromRGB(120, 130, 145),
    Color3.fromRGB(100, 130, 50), Color3.fromRGB(225, 220, 70), Color3.fromRGB(240, 130, 120),
    Color3.fromRGB(65, 30, 90), Color3.fromRGB(170, 225, 220),
}

local Difficulties = {
    Easy = {
        Name = "ŁATWY",
        Tiers = 1,
        ItemsPerTier = 10,
        PlatformSize = Vector3.new(13.0, 1.6, 13.0),
        GapDistance = 14.0,
        CashPerStage = 100,
        TrophyCash = 500,
        TicketReward = 1,
        GoodMonsters = 1,
        EvilMonsters = 1,
    },
    Medium = {
        Name = "ŚREDNI",
        Tiers = 2,
        ItemsPerTier = 20,
        PlatformSize = Vector3.new(10.5, 1.4, 10.5),
        GapDistance = 14.5,
        CashPerStage = 250,
        TrophyCash = 1500,
        TicketReward = 3,
        GoodMonsters = 2,
        EvilMonsters = 5,
    },
    Hard = {
        Name = "TRUDNY",
        Tiers = 4,
        ItemsPerTier = 20,
        PlatformSize = Vector3.new(8.0, 1.2, 8.0),
        GapDistance = 15.0,
        CashPerStage = 500,
        TrophyCash = 4000,
        TicketReward = 5,
        GoodMonsters = 3,
        EvilMonsters = 10,
    }
}

local function applyRoundedEdges(part: BasePart)
    if part:IsA("Part") and part.Shape == Enum.PartType.Block then
        local mesh = Instance.new("SpecialMesh")
        mesh.Name = "RoundedMesh"
        mesh.MeshType = Enum.MeshType.Sphere
        mesh.Scale = Vector3.new(1, 0.7, 1)
        mesh.Parent = part
    end
end

local function animateHorizontalPatrol(monster: BasePart, basePos: Vector3, patrolRadius: number, duration: number)
    monster.CFrame = CFrame.new(basePos + Vector3.new(-patrolRadius, 0, 0))

    local tweenInfo = TweenInfo.new(
        duration,
        Enum.EasingStyle.Sine,
        Enum.EasingDirection.InOut,
        -1,
        true
    )

    local targetCFrame = CFrame.new(basePos + Vector3.new(patrolRadius, 0, 0))
    local tween = TweenService:Create(monster, tweenInfo, {CFrame = targetCFrame})
    tween:Play()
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
        local char = other.Parent
        local player = Players:GetPlayerFromCharacter(char)
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if player and root and hum and hum.Health > 0 and not hitCooldown[player.UserId] then
            hitCooldown[player.UserId] = true
            print("😈 ZŁY POTWÓR ZŁAPAŁ " .. player.Name .. "! POWRÓT DO LOBBY!")

            root.AssemblyLinearVelocity = Vector3.zero
            root.CFrame = CFrame.new(0, 4, -30)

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
        local char = other.Parent
        local player = Players:GetPlayerFromCharacter(char)
        local root = char:FindFirstChild("HumanoidRootPart")
        if player and root and not cooldown[player.UserId] then
            cooldown[player.UserId] = true

            local nextStagePart = trackFolder:FindFirstChild("ObbyStage_" .. (stageIndex + 1)) or trackFolder:FindFirstChild("ObbyStage_" .. (stageIndex + 2))
            if nextStagePart then
                root.CFrame = CFrame.new(nextStagePart.Position + Vector3.new(0, 4, 0))
            else
                root.CFrame = root.CFrame + Vector3.new(0, 4, -14)
            end

            task.delay(1.5, function() cooldown[player.UserId] = nil end)
        end
    end)
end

local currentActiveDiff = nil

local function generateFinalObbyTrack(diffKey: string)
    if currentActiveDiff == diffKey and #obbyFolder:GetChildren() > 0 then return end
    currentActiveDiff = diffKey

    local config = Difficulties[diffKey] or Difficulties.Easy
    local totalItems = config.Tiers * config.ItemsPerTier
    print(string.format("🔨 [BUILD] Generating '%s' Obby track (%d Tiers, %d total items)...", diffKey, config.Tiers, totalItems))

    obbyFolder:ClearAllChildren()

    local trackFolder = Instance.new("Folder")
    trackFolder.Name = "ActiveTrack_" .. diffKey
    trackFolder.Parent = obbyFolder

    local pSize = config.PlatformSize
    local gapDist = config.GapDistance

    local availableStages = {}
    for stage = 2, totalItems - 1 do
        table.insert(availableStages, stage)
    end

    local goodIndices = {}
    local evilIndices = {}

    for i = 1, config.GoodMonsters do
        if #availableStages > 0 then
            local rIndex = math.random(1, #availableStages)
            goodIndices[availableStages[rIndex]] = true
            table.remove(availableStages, rIndex)
        end
    end

    for i = 1, config.EvilMonsters do
        if #availableStages > 0 then
            local rIndex = math.random(1, #availableStages)
            evilIndices[availableStages[rIndex]] = true
            table.remove(availableStages, rIndex)
        end
    end

    local tierDirections = {
        Vector3.new(0, 0, -1), -- 1. Przód (-Z)
        Vector3.new(1, 0, 0),  -- 2. Prawo (+X)
        Vector3.new(0, 0, 1),  -- 3. Tył (+Z)
        Vector3.new(-1, 0, 0), -- 4. Lewo (-X)
    }

    local currentPos = Vector3.new(0, 3, -65)

    for stage = 1, totalItems do
        local currentTier = math.floor((stage - 1) / config.ItemsPerTier) + 1
        local dirVector = tierDirections[((currentTier - 1) % 4) + 1]
        local rightVector = Vector3.new(-dirVector.Z, 0, dirVector.X)
        local color = Palette32[((stage - 1) % #Palette32) + 1]

        -- 🪜 TIER 3: ŚCIANKI Z 4 BELKI NAKŁADANE JEDNA NA DRUGĄ W GÓRĘ (OS Y)!
        if currentTier == 3 and (stage % 2 == 0) then
            local wallModel = Instance.new("Model")
            wallModel.Name = "ObbyStage_" .. stage .. "_UpwardBeamWall"

            local beamWidth = pSize.X * 2.0
            local beamThickness = 2.2
            local singleBeamHeight = 1.15
            local totalBeams = 4

            local touchedPlayers = {}

            local basePad = Instance.new("Part")
            basePad.Name = "BeamBasePad"
            basePad.Size = Vector3.new(beamWidth, 1.2, beamThickness + 2.0)
            basePad.Position = currentPos
            basePad.Anchored = true
            basePad.CanCollide = true
            basePad.Material = Enum.Material.SmoothPlastic
            basePad.Color = color
            applyRoundedEdges(basePad)
            basePad.Parent = wallModel

            for bIndex = 1, totalBeams do
                local beamY = currentPos.Y + (bIndex * singleBeamHeight) - 0.1
                local beamPart = Instance.new("Part")
                beamPart.Name = string.format("BeamLog_Upward_%d", bIndex)
                beamPart.Size = Vector3.new(beamWidth, singleBeamHeight, beamThickness)
                beamPart.CFrame = CFrame.new(Vector3.new(currentPos.X, beamY, currentPos.Z), Vector3.new(currentPos.X, beamY, currentPos.Z) + dirVector)
                beamPart.Anchored = true
                beamPart.CanCollide = true
                beamPart.Material = Enum.Material.Wood
                beamPart.Color = Color3.fromRGB(155, 90, 40)

                applyRoundedEdges(beamPart)
                beamPart.Parent = wallModel

                beamPart.Touched:Connect(function(other)
                    local char = other.Parent
                    local player = Players:GetPlayerFromCharacter(char)
                    if player and not touchedPlayers[player.UserId] then
                        touchedPlayers[player.UserId] = true
                        local leaderstats = player:FindFirstChild("leaderstats")
                        if leaderstats then
                            local cash = leaderstats:FindFirstChild("Cash")
                            if cash then cash.Value += config.CashPerStage end
                        end
                    end
                end)
            end

            wallModel.Parent = trackFolder

        -- 🔺 PODWÓJNE PŁASKIE TRÓJKĄTY (WYBÓR PRZEJŚCIA LEWO / PRAWO)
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

            local touchedPlayers = {}
            local function onTriTouch(other)
                local char = other.Parent
                local player = Players:GetPlayerFromCharacter(char)
                if player and not touchedPlayers[player.UserId] then
                    touchedPlayers[player.UserId] = true
                    local leaderstats = player:FindFirstChild("leaderstats")
                    if leaderstats then
                        local cash = leaderstats:FindFirstChild("Cash")
                        if cash then cash.Value += config.CashPerStage end
                    end
                end
            end

            leftTri.Touched:Connect(onTriTouch)
            rightTri.Touched:Connect(onTriTouch)

        -- ⬛ STANDARDOWA PLATFORMA PROSTOKĄTNA
        else
            local part = Instance.new("Part")
            part.Name = "ObbyStage_" .. stage
            part.Size = pSize
            part.Position = currentPos
            part.Anchored = true
            part.CanCollide = true
            part.Material = Enum.Material.SmoothPlastic
            part.Color = color
            applyRoundedEdges(part)
            part.Parent = trackFolder

            local touchedPlayers = {}
            part.Touched:Connect(function(other)
                local char = other.Parent
                local player = Players:GetPlayerFromCharacter(char)
                if player and not touchedPlayers[player.UserId] then
                    touchedPlayers[player.UserId] = true
                    local leaderstats = player:FindFirstChild("leaderstats")
                    if leaderstats then
                        local cash = leaderstats:FindFirstChild("Cash")
                        if cash then cash.Value += config.CashPerStage end
                    end
                end
            end)
        end

        if goodIndices[stage] then
            spawnGoodMonster(stage, trackFolder, currentPos)
        elseif evilIndices[stage] then
            spawnEvilMonster(currentPos, trackFolder)
        end

        if stage % config.ItemsPerTier ~= 0 then
            currentPos = currentPos + (dirVector * gapDist) + Vector3.new(0, 0.5, 0)
        end

        -- 🌀 6-STOPNIOWE SCHODY SPIRALNE 90°
        if (stage % config.ItemsPerTier == 0) and (stage < totalItems) then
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

    -- 🏆 META
    local lastDirVector = tierDirections[((config.Tiers - 1) % 4) + 1]
    local finishPos = currentPos + (lastDirVector * 10.0)

    local finishPad = Instance.new("Part")
    finishPad.Name = "FinishPlatform_" .. diffKey
    finishPad.Size = Vector3.new(24, 2, 24)
    finishPad.Position = finishPos
    finishPad.Anchored = true
    finishPad.CanCollide = true
    finishPad.Transparency = 0
    finishPad.Material = Enum.Material.SmoothPlastic
    finishPad.Color = Color3.fromRGB(245, 245, 250)
    applyRoundedEdges(finishPad)
    finishPad.Parent = trackFolder

    -- 🎁 OTWIERALNA ZŁOTA SKRZYNIA NA MECIE Z KUPONAMI I CASH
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
    applyRoundedEdges(body)
    body.Parent = chestModel

    local lid = Instance.new("Part")
    lid.Name = "ChestLid"
    lid.Size = Vector3.new(5.4, 1.2, 4.0)
    lid.CFrame = CFrame.new(body.Position + Vector3.new(0, 1.6, 0))
    lid.Anchored = true
    lid.CanCollide = true
    lid.Material = Enum.Material.SmoothPlastic
    lid.Color = Color3.fromRGB(255, 215, 0)
    applyRoundedEdges(lid)
    lid.Parent = chestModel

    chestModel.Parent = trackFolder

    -- 🟡 JEDYNY ŻÓŁTY SŁUP TELEPORTACYJNY AKTYWNIE PRZENOSZĄCY DO LOBBY!
    local yellowPillar = Instance.new("Part")
    yellowPillar.Name = "YellowTeleportPillar"
    yellowPillar.Size = Vector3.new(4.5, 11, 4.5)
    yellowPillar.Position = finishPad.Position + Vector3.new(-7, 5.5, 0)
    yellowPillar.Anchored = true
    yellowPillar.CanCollide = false
    yellowPillar.Material = Enum.Material.Neon
    yellowPillar.Color = Color3.fromRGB(255, 220, 30)
    yellowPillar.Parent = trackFolder

    local pillarSparkles = Instance.new("Sparkles")
    pillarSparkles.SparkleColor = Color3.fromRGB(255, 220, 30)
    pillarSparkles.Parent = yellowPillar

    local pillarSg = Instance.new("SurfaceGui")
    pillarSg.Face = Enum.NormalId.Front
    pillarSg.LightInfluence = 0
    pillarSg.Parent = yellowPillar

    local pillarTxt = Instance.new("TextLabel")
    pillarTxt.Size = UDim2.new(1, -6, 1, -6)
    pillarTxt.Position = UDim2.new(0, 3, 0, 3)
    pillarTxt.BackgroundTransparency = 1
    pillarTxt.Text = "⚡ POWRÓT DO LOBBY\n[ WEJDŹ W SŁUP ]"
    pillarTxt.TextColor3 = Color3.fromRGB(20, 20, 35)
    pillarTxt.Font = Enum.Font.FredokaOne
    pillarTxt.TextScaled = true
    pillarTxt.Parent = pillarSg

    -- 🏄 BRAMKA PRZENOSZĄCA NA ŚLISKĄ ZJEŻDŻALNIĘ W LOBBY
    local slideGate = Instance.new("Part")
    slideGate.Name = "FinishWaterSlideGate"
    slideGate.Size = Vector3.new(6, 6, 6)
    slideGate.Position = finishPad.Position + Vector3.new(0, 3.5, -8)
    slideGate.Anchored = true
    slideGate.Material = Enum.Material.Glass
    slideGate.Transparency = 0.2
    slideGate.Color = Color3.fromRGB(0, 190, 255)
    slideGate.Parent = trackFolder

    local slideSg = Instance.new("SurfaceGui")
    slideSg.Face = Enum.NormalId.Front
    slideSg.LightInfluence = 0
    slideSg.Parent = slideGate

    local slideTxt = Instance.new("TextLabel")
    slideTxt.Size = UDim2.new(1, -6, 1, -6)
    slideTxt.Position = UDim2.new(0, 3, 0, 3)
    slideTxt.BackgroundTransparency = 1
    slideTxt.Text = "🏄 ZJEŻDŻALNIA WODNA W LOBBY!\n[ 🎟️ WEJDŹ Z KUPONEM ]"
    slideTxt.TextColor3 = Color3.fromRGB(255, 255, 255)
    slideTxt.Font = Enum.Font.FredokaOne
    slideTxt.TextScaled = true
    slideTxt.Parent = slideSg

    -- 🎟️ BEZPOŚREDNIE PRZYZNAWANIE NAGRODY W KUPONACH NA CAŁEJ PLATFORMIE METY I W SKRZYNCE!
    local rewardedPlayers = {}
    local function grantFinishReward(player: Player)
        if not rewardedPlayers[player.UserId] then
            rewardedPlayers[player.UserId] = true

            lid.CFrame = CFrame.new(body.Position + Vector3.new(0, 2.5, -1.2)) * CFrame.Angles(math.rad(-60), 0, 0)

            local chestSparkles = Instance.new("Sparkles")
            chestSparkles.SparkleColor = Color3.fromRGB(255, 220, 30)
            chestSparkles.Parent = body

            local leaderstats = player:FindFirstChild("leaderstats")
            if leaderstats then
                local cash = leaderstats:FindFirstChild("Cash")
                if cash then cash.Value += config.TrophyCash end

                local tickets = leaderstats:FindFirstChild("WaterSlideTickets")
                if tickets then tickets.Value += config.TicketReward end
            end
            print(string.format("🎁 %s ZDOBYŁ NAGRODĘ METY OBBY! (+$%d Dolarów oraz +%d Kupony na Zjeżdżalnię 🎟️)", player.Name, config.TrophyCash, config.TicketReward))

            -- Wyświetlenie powiadomienia na ekranie gracza!
            local pGui = player:FindFirstChildOfClass("PlayerGui")
            if pGui then
                local sg = Instance.new("ScreenGui")
                sg.Name = "RewardNotification"
                sg.ResetOnSpawn = false
                sg.Parent = pGui

                local frame = Instance.new("Frame")
                frame.Size = UDim2.new(0.5, 0, 0.15, 0)
                frame.Position = UDim2.new(0.25, 0, 0.15, 0)
                frame.BackgroundColor3 = Color3.fromRGB(255, 205, 20)
                frame.BorderSizePixel = 0
                frame.Parent = sg

                local uic = Instance.new("UICorner")
                uic.CornerRadius = UDim.new(0, 16)
                uic.Parent = frame

                local txt = Instance.new("TextLabel")
                txt.Size = UDim2.new(1, -10, 1, -10)
                txt.Position = UDim2.new(0, 5, 0, 5)
                txt.BackgroundTransparency = 1
                txt.Text = string.format("🎟️ ZDOBYŁEŚ KUPONY NA ZJEŻDŻALNIĘ!\n+ %d KUPONÓW I +$%d DOLARÓW!", config.TicketReward, config.TrophyCash)
                txt.TextColor3 = Color3.fromRGB(20, 20, 35)
                txt.Font = Enum.Font.FredokaOne
                txt.TextScaled = true
                txt.Parent = frame

                task.delay(4.0, function()
                    sg:Destroy()
                end)
            end
        end
    end

    local function onFinishPartTouch(other: BasePart)
        local char = other.Parent
        local player = Players:GetPlayerFromCharacter(char)
        if player then grantFinishReward(player) end
    end

    finishPad.Touched:Connect(onFinishPartTouch)
    body.Touched:Connect(onFinishPartTouch)
    lid.Touched:Connect(onFinishPartTouch)

    local slideCooldown = {}
    slideGate.Touched:Connect(function(other)
        local char = other.Parent
        local player = Players:GetPlayerFromCharacter(char)
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if player and root and hum and not slideCooldown[player.UserId] then
            slideCooldown[player.UserId] = true
            grantFinishReward(player)

            local leaderstats = player:FindFirstChild("leaderstats")
            local tickets = leaderstats and leaderstats:FindFirstChild("WaterSlideTickets")

            if tickets and tickets.Value > 0 then
                tickets.Value -= 1
                print(string.format("🏄 %s UŻYŁ KUPONU! TELEPORTACJA NA ŚLISKĄ ZJEŻDŻALNIĘ W LOBBY!", player.Name))
                hum.Sit = true
                root.AssemblyLinearVelocity = Vector3.zero
                root.CFrame = CFrame.new(38, 2, -7)
            end

            task.delay(1.5, function() slideCooldown[player.UserId] = nil end)
        end
    end)

    local pillarCooldown = {}
    yellowPillar.Touched:Connect(function(other)
        local char = other.Parent
        local player = Players:GetPlayerFromCharacter(char)
        local root = char:FindFirstChild("HumanoidRootPart")
        if player and root and not pillarCooldown[player.UserId] then
            pillarCooldown[player.UserId] = true
            grantFinishReward(player)
            root.AssemblyLinearVelocity = Vector3.zero
            root.CFrame = CFrame.new(0, 4, -30)
            print("🟡 DOTKNIĘCIE ŻÓŁTEGO SŁUPA TELEPORTACYJNEGO: POWRÓT DO LOBBY!")
            task.delay(1.5, function() pillarCooldown[player.UserId] = nil end)
        end
    end)

    print(string.format("✅ [INSTANT REWARD ENGINE SUCCESS] Track '%s' guaranteed ticket reward active!", diffKey))
end

generateFinalObbyTrack("Easy")

local function hookPlayer(player: Player)
    player:GetAttributeChangedSignal("SelectedDifficulty"):Connect(function()
        local selected = player:GetAttribute("SelectedDifficulty") or "Easy"
        generateFinalObbyTrack(selected)
    end)
end

Players.PlayerAdded:Connect(function(player)
    hookPlayer(player)
end)
for _, p in ipairs(Players:GetPlayers()) do
    hookPlayer(p)
end

RunService.Heartbeat:Connect(function()
    for _, player in ipairs(Players:GetPlayers()) do
        local char = player.Character
        if char then
            local root = char:FindFirstChild("HumanoidRootPart")
            local hum = char:FindFirstChildOfClass("Humanoid")
            if root and hum and hum.Health > 0 then
                if root.Position.Y < -20 and root.Position.Y > -50 then
                    hum.Sit = false
                    if hum:GetState() ~= Enum.HumanoidStateType.Swimming then
                        hum:ChangeState(Enum.HumanoidStateType.Swimming)
                    end
                    if root.Position.Y < -33 then
                        root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, 3, root.AssemblyLinearVelocity.Z)
                    end
                elseif root.Position.Y < -60 then
                    root.AssemblyLinearVelocity = Vector3.zero
                    root.CFrame = CFrame.new(0, 4, -30)
                    print("🌪️ SWOBODNY LOT W PRZEPAŚĆ: PŁYNNY POWRÓT DO LOBBY (ŻYWY)!")
                end
            end
        end
    end
end)

print("==================================================")

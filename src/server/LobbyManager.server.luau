--[[
    LobbyManager.server.luau
    - PEŁNA PRZEDNIA ŚCIANA BASENU + PŁYNNY BEZWSTRZĄSOWY ZJAZD BEZ ODICANIA:
      1. Basen posiada pełną, ciągłą przednią ścianę (SunkenPoolFrontWall) z wyprofilowanym portalem ściennym pod zjeżdżalnią - 4 ściany basenu są w 100% zamknięte i kompletne!
      2. Wyeliminowano jakiekolwiek uszkodzenia geometrii rampy - zjeżdżalnia tworzy 1 ciągłą, gładką płaszczyznę ozerowej sprężystości (Elasticity = 0, Friction = 0).
      3. Gracz mknie płynnie bez jakichkolwiek odbić czy podskoków na krawędzi, łagodnie wsuwając się w taflę wody!
]]

local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")

print("==================================================")
print("🌊 [FLUSH POOL FRONT WALL & SMOOTH SLIDE] Building solid front pool wall and seamless zero-bounce slide ramp...")

local ASSET_MANAGER_IMAGES = {
    Pikachu = "rbxgameasset://Images/pikachu_screen_icon",
    KPop = "rbxgameasset://Images/kpop_screen_icon",
}

local lobbyFolder = Workspace:FindFirstChild("Lobby")
if not lobbyFolder then
    lobbyFolder = Instance.new("Folder")
    lobbyFolder.Name = "Lobby"
    lobbyFolder.Parent = Workspace
else
    lobbyFolder:ClearAllChildren()
end

local function applyPadText(part: BasePart, text: string, textColor: Color3)
    for _, face in ipairs({Enum.NormalId.Top, Enum.NormalId.Front}) do
        local sg = Instance.new("SurfaceGui")
        sg.Face = face
        sg.LightInfluence = 0
        sg.Parent = part

        local txt = Instance.new("TextLabel")
        txt.Size = UDim2.new(1, -6, 1, -6)
        txt.Position = UDim2.new(0, 3, 0, 3)
        txt.BackgroundTransparency = 1
        txt.Text = text
        txt.TextColor3 = textColor
        txt.Font = Enum.Font.FredokaOne
        txt.TextScaled = true
        txt.Parent = sg
    end
end

-- 🏄 PŁYNNY ZJAZD BEZ ODICANIA + PEŁNE 4 ŚCIANY BASENU (W TYM PRZEDNIA ŚCIANA Z PORTALEM!)
local function buildSunkenWaterSlidePark()
    local slideFolder = Instance.new("Folder")
    slideFolder.Name = "SunkenYellowWaterSlidePark"

    local lobbyY = 0.5
    local poolY = -35.0
    local slideX = 38
    local lobbyEdgeZ = 0.0
    local slideZEnd = 108.0

    -- 1. ŚCIANA BRAMKI KUPONOWEJ NA KRAWĘDZI LOBBY (Z = 0.0)
    local gatePart = Instance.new("Part")
    gatePart.Name = "SlideTicketGate"
    gatePart.Size = Vector3.new(14, 5.5, 1)
    gatePart.Position = Vector3.new(slideX, lobbyY + 2.75, lobbyEdgeZ)
    gatePart.Anchored = true
    gatePart.CanCollide = true
    gatePart.Material = Enum.Material.Neon
    gatePart.Color = Color3.fromRGB(255, 180, 20)
    gatePart.Parent = slideFolder

    local gateSg = Instance.new("SurfaceGui")
    gateSg.Face = Enum.NormalId.Front
    gateSg.LightInfluence = 0
    gateSg.Parent = gatePart

    local gateTxt = Instance.new("TextLabel")
    gateTxt.Size = UDim2.new(1, -6, 1, -6)
    gateTxt.Position = UDim2.new(0, 3, 0, 3)
    gateTxt.BackgroundTransparency = 1
    gateTxt.Text = "🔒 ZJEŻDŻALNIA I BASEN ZABLOKOWANE!\n[ OTWÓRZ SKRZYNKĘ NA MECIE OBBY BY ZDOBYĆ KUPON 🎟️ ]"
    gateTxt.TextColor3 = Color3.fromRGB(20, 20, 35)
    gateTxt.Font = Enum.Font.FredokaOne
    gateTxt.TextScaled = true
    gateTxt.Parent = gateSg

    -- 2. PEŁNE 4 ŚCIANY BASENU (W TYM PRZEDNIA ŚCIANA POD ZJEŻDŻALNIĄ I ELEGANCKI PORTAL!)
    local poolCenterZ = slideZEnd + 16.0
    local terrain = Workspace.Terrain

    -- Prawdziwa woda do pływania w Robloxie:
    local waterCFrame = CFrame.new(slideX, poolY - 2, poolCenterZ)
    local waterSize = Vector3.new(28, 14, 30)
    terrain:FillBlock(waterCFrame, waterSize, Enum.Material.Water)

    -- Dno basenu
    local poolBottom = Instance.new("Part")
    poolBottom.Name = "SunkenPoolBottom"
    poolBottom.Size = Vector3.new(30, 2.0, 34)
    poolBottom.Position = Vector3.new(slideX, poolY - 8, poolCenterZ)
    poolBottom.Anchored = true
    poolBottom.Material = Enum.Material.SmoothPlastic
    poolBottom.Color = Color3.fromRGB(220, 220, 230)
    poolBottom.Parent = slideFolder

    -- Tylna ściana basenu
    local poolBackWall = Instance.new("Part")
    poolBackWall.Name = "SunkenPoolBackWall"
    poolBackWall.Size = Vector3.new(30, 14, 2)
    poolBackWall.Position = Vector3.new(slideX, poolY - 1, poolCenterZ + 16)
    poolBackWall.Anchored = true
    poolBackWall.Material = Enum.Material.SmoothPlastic
    poolBackWall.Color = Color3.fromRGB(240, 240, 250)
    poolBackWall.Parent = slideFolder

    -- Lewa ściana basenu
    local poolLeftWall = Instance.new("Part")
    poolLeftWall.Name = "SunkenPoolLeftWall"
    poolLeftWall.Size = Vector3.new(2, 14, 34)
    poolLeftWall.Position = Vector3.new(slideX - 15, poolY - 1, poolCenterZ)
    poolLeftWall.Anchored = true
    poolLeftWall.Material = Enum.Material.SmoothPlastic
    poolLeftWall.Color = Color3.fromRGB(240, 240, 250)
    poolLeftWall.Parent = slideFolder

    -- Prawa ściana basenu
    local poolRightWall = Instance.new("Part")
    poolRightWall.Name = "SunkenPoolRightWall"
    poolRightWall.Size = Vector3.new(2, 14, 34)
    poolRightWall.Position = Vector3.new(slideX + 15, poolY - 1, poolCenterZ)
    poolRightWall.Anchored = true
    poolRightWall.Material = Enum.Material.SmoothPlastic
    poolRightWall.Color = Color3.fromRGB(240, 240, 250)
    poolRightWall.Parent = slideFolder

    -- PRZEDNIA ŚCIANA BASENU (SunkenPoolFrontWall) - PEŁNA ŚCIANA Z PORTALEM ŚCIENNYM DLA ZJEŻDŻALNI!
    local frontLeftWall = Instance.new("Part")
    frontLeftWall.Name = "SunkenPoolFrontWall_Left"
    frontLeftWall.Size = Vector3.new(8, 14, 2)
    frontLeftWall.Position = Vector3.new(slideX - 11, poolY - 1, slideZEnd)
    frontLeftWall.Anchored = true
    frontLeftWall.Material = Enum.Material.SmoothPlastic
    frontLeftWall.Color = Color3.fromRGB(240, 240, 250)
    frontLeftWall.Parent = slideFolder

    local frontRightWall = Instance.new("Part")
    frontRightWall.Name = "SunkenPoolFrontWall_Right"
    frontRightWall.Size = Vector3.new(8, 14, 2)
    frontRightWall.Position = Vector3.new(slideX + 11, poolY - 1, slideZEnd)
    frontRightWall.Anchored = true
    frontRightWall.Material = Enum.Material.SmoothPlastic
    frontRightWall.Color = Color3.fromRGB(240, 240, 250)
    frontRightWall.Parent = slideFolder

    local frontBottomWall = Instance.new("Part")
    frontBottomWall.Name = "SunkenPoolFrontWall_Bottom"
    frontBottomWall.Size = Vector3.new(14, 7, 2)
    frontBottomWall.Position = Vector3.new(slideX, poolY - 4.5, slideZEnd)
    frontBottomWall.Anchored = true
    frontBottomWall.Material = Enum.Material.SmoothPlastic
    frontBottomWall.Color = Color3.fromRGB(240, 240, 250)
    frontBottomWall.Parent = slideFolder

    -- LEŻAKI BASENOWE
    local loungePositions = {
        Vector3.new(slideX - 11, poolY + 0.5, poolCenterZ - 4),
        Vector3.new(slideX - 11, poolY + 0.5, poolCenterZ + 4),
        Vector3.new(slideX + 11, poolY + 0.5, poolCenterZ - 4),
        Vector3.new(slideX + 11, poolY + 0.5, poolCenterZ + 4),
    }

    for i, lPos in ipairs(loungePositions) do
        local chair = Instance.new("Part")
        chair.Name = "PoolLoungeChair_" .. i
        chair.Size = Vector3.new(4.5, 1.2, 7)
        chair.Position = lPos
        chair.Anchored = true
        chair.Material = Enum.Material.SmoothPlastic
        chair.Color = Color3.fromRGB(255, 255, 255)
        chair.Parent = slideFolder

        local cushion = Instance.new("Part")
        cushion.Name = "ChairCushion"
        cushion.Size = Vector3.new(4.2, 0.6, 6.6)
        cushion.Position = lPos + Vector3.new(0, 0.6, 0)
        cushion.Anchored = true
        cushion.Material = Enum.Material.SmoothPlastic
        cushion.Color = Color3.fromRGB(0, 180, 240)
        cushion.Parent = slideFolder
    end

    -- 3. JEDNOLITA, GŁADKA RAMPA ZJEŻDŻALNI O ZEROWEJ SPRĘŻYSTOŚCI (BEZ JAKICHKOLWIEK ODICANIA I BUMPY)
    local slideHeight = math.abs(lobbyY - (poolY + 2.0))
    local slideLength = math.abs(slideZEnd + 3.0 - lobbyEdgeZ)

    local yellowSlideRamp = Instance.new("WedgePart")
    yellowSlideRamp.Name = "SlipperyYellowSlideRamp"
    yellowSlideRamp.Size = Vector3.new(14, slideHeight, slideLength)
    yellowSlideRamp.CFrame = CFrame.new(slideX, (lobbyY + poolY + 2.0)/2, (lobbyEdgeZ + slideZEnd + 3.0)/2) * CFrame.Angles(0, math.rad(180), 0)
    yellowSlideRamp.Anchored = true
    yellowSlideRamp.CanCollide = true
    yellowSlideRamp.Material = Enum.Material.SmoothPlastic
    yellowSlideRamp.Color = Color3.fromRGB(255, 205, 20)
    -- Tarcic Zero + Elasticity Zero (Brak sprężystości/odbijania!):
    yellowSlideRamp.CustomPhysicalProperties = PhysicalProperties.new(0.7, 0, 0, 0, 0)
    yellowSlideRamp.Parent = slideFolder

    local leftRail = Instance.new("WedgePart")
    leftRail.Name = "LeftSlideRail"
    leftRail.Size = Vector3.new(1.2, slideHeight + 1.2, slideLength)
    leftRail.CFrame = yellowSlideRamp.CFrame * CFrame.new(-7.2, 0.6, 0)
    leftRail.Anchored = true
    leftRail.CanCollide = true
    leftRail.Material = Enum.Material.SmoothPlastic
    leftRail.Color = Color3.fromRGB(230, 40, 40)
    leftRail.Parent = slideFolder

    local rightRail = Instance.new("WedgePart")
    rightRail.Name = "RightSlideRail"
    rightRail.Size = Vector3.new(1.2, slideHeight + 1.2, slideLength)
    rightRail.CFrame = yellowSlideRamp.CFrame * CFrame.new(7.2, 0.6, 0)
    rightRail.Anchored = true
    rightRail.CanCollide = true
    rightRail.Material = Enum.Material.SmoothPlastic
    rightRail.Color = Color3.fromRGB(30, 120, 240)
    rightRail.Parent = slideFolder

    -- FIZYCZNE ŚLIZGANIE Z PŁYNNYM ZJAZDEM WPROST DO TAFLI WODY
    yellowSlideRamp.Touched:Connect(function(other)
        local char = other.Parent
        local player = Players:GetPlayerFromCharacter(char)
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if player and root and hum then
            hum.Sit = true
            -- Płynny zjazd w dół bez jakichkolwiek podbić w górę!
            root.AssemblyLinearVelocity = Vector3.new(0, -12, 45)
        end
    end)

    -- 🎟️ WERYFIKACJA KUPONU NA ŚCIANCE
    local slidingCooldown = {}
    gatePart.Touched:Connect(function(other)
        local char = other.Parent
        local player = Players:GetPlayerFromCharacter(char)
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if player and root and hum and not slidingCooldown[player.UserId] then
            slidingCooldown[player.UserId] = true

            local leaderstats = player:FindFirstChild("leaderstats")
            local tickets = leaderstats and leaderstats:FindFirstChild("WaterSlideTickets")

            if tickets and tickets.Value > 0 then
                tickets.Value -= 1
                gateTxt.Text = string.format("✅ KUPON UŻYTY! ZJAZD ODBLOKOWANY!\n[ POZOSTAŁO KUPONÓW: %d 🎟️ ]", tickets.Value)
                gatePart.Color = Color3.fromRGB(60, 220, 100)
                print(string.format("🎟️ %s POSIADA KUPON ZE SKRZYNII! PRZECHODZI PRZEZ ŚCIANKĘ I ZJEŻDŻA DO BASENU!", player.Name))

                hum.Sit = true
                root.CFrame = CFrame.new(slideX, lobbyY + 1, lobbyEdgeZ + 3)
                root.AssemblyLinearVelocity = Vector3.new(0, -12, 45)

                task.delay(2.0, function()
                    gatePart.Color = Color3.fromRGB(255, 180, 20)
                    gateTxt.Text = "🔒 ZJEŻDŻALNIA I BASEN ZABLOKOWANE!\n[ OTWÓRZ SKRZYNKĘ NA MECIE OBBY BY ZDOBYĆ KUPON 🎟️ ]"
                end)
            else
                print(string.format("🔒 %s BRAK KUPONU! WYMAGANY KUPON ZE SKRZYNKI NA MECIE OBBY!", player.Name))
            end

            task.delay(1.5, function() slidingCooldown[player.UserId] = nil end)
        end
    end)

    -- 4. DŁUGIE SCHODY POWROTNE BIEGNĄCE OBOK ZJEŻDŻALNI AŻ DO KRAWĘDZI LOBBY
    local totalStairs = 28
    for step = 1, totalStairs do
        local ratio = step / totalStairs
        local stepY = poolY + (ratio * math.abs(lobbyY - poolY))
        local stepZ = (poolCenterZ + 12) - (step * (poolCenterZ + 12 - lobbyEdgeZ) / totalStairs)

        local wedgeStep = Instance.new("WedgePart")
        wedgeStep.Name = string.format("ContinuousReturnStair_Step%d", step)
        wedgeStep.Size = Vector3.new(6.0, 1.8, 3.8)
        wedgeStep.Position = Vector3.new(27.0, stepY, stepZ)
        wedgeStep.Anchored = true
        wedgeStep.CanCollide = true
        wedgeStep.Material = Enum.Material.SmoothPlastic
        wedgeStep.Color = Color3.fromRGB(240, 200, 40)
        wedgeStep.Parent = slideFolder
    end

    slideFolder.Parent = lobbyFolder
end

-- 🏪 KIOSK RUCH (1980s) SKLEP ZE STROJAMI PIKACHU I K-POP
local function buildSideKioskRuch(centerPos: Vector3)
    local kioskModel = Instance.new("Model")
    kioskModel.Name = "KioskRuch80s_Side"

    local kioskCFrame = CFrame.new(centerPos) * CFrame.Angles(0, math.rad(90), 0)

    local base = Instance.new("Part")
    base.Name = "KioskBase"
    base.Size = Vector3.new(18, 7.5, 8)
    base.CFrame = kioskCFrame * CFrame.new(0, 3.75, 0)
    base.Anchored = true
    base.Material = Enum.Material.SmoothPlastic
    base.Color = Color3.fromRGB(170, 175, 185)
    base.Parent = kioskModel

    local signHeader = Instance.new("Part")
    signHeader.Name = "RuchSignHeader"
    signHeader.Size = Vector3.new(18.4, 2.2, 8.4)
    signHeader.CFrame = base.CFrame * CFrame.new(0, 4.3, 0)
    signHeader.Anchored = true
    signHeader.Material = Enum.Material.SmoothPlastic
    signHeader.Color = Color3.fromRGB(220, 40, 40)
    signHeader.Parent = kioskModel

    for _, face in ipairs({Enum.NormalId.Front, Enum.NormalId.Back, Enum.NormalId.Left, Enum.NormalId.Right}) do
        local sg = Instance.new("SurfaceGui")
        sg.Face = face
        sg.LightInfluence = 0
        sg.Parent = signHeader

        local txt = Instance.new("TextLabel")
        txt.Size = UDim2.new(1, -10, 1, -4)
        txt.Position = UDim2.new(0, 5, 0, 2)
        txt.BackgroundTransparency = 1
        txt.Text = "R U C H - STROJE PIKACHU & K-POP"
        txt.TextColor3 = Color3.fromRGB(255, 255, 255)
        txt.Font = Enum.Font.FredokaOne
        txt.TextScaled = true
        txt.Parent = sg
    end

    local counter = Instance.new("Part")
    counter.Name = "KioskCounter"
    counter.Size = Vector3.new(17, 0.6, 2.5)
    counter.CFrame = base.CFrame * CFrame.new(0, -1.0, 5.0)
    counter.Anchored = true
    counter.Material = Enum.Material.SmoothPlastic
    counter.Color = Color3.fromRGB(80, 85, 95)
    counter.Parent = kioskModel

    local shopPads = {
        {id = "PikachuEars", price = 500, name = "⚡ USZY PIKACHU\n💵 $500", offset = Vector3.new(-7.0, 0.6, 7.0), color = Color3.fromRGB(255, 220, 30)},
        {id = "PikachuTail", price = 1000, name = "⚡ OGONEK PIKACHU\n💵 $1000", offset = Vector3.new(-4.2, 0.6, 7.0), color = Color3.fromRGB(240, 200, 40)},
        {id = "LightningAura", price = 1500, name = "⚡ POŚWIATA\n💵 $1500", offset = Vector3.new(-1.4, 0.6, 7.0), color = Color3.fromRGB(255, 240, 80)},

        {id = "DemonWings", price = 1000, name = "🌸 SKRZYDŁA DEMONA\n💵 $1000", offset = Vector3.new(1.4, 0.6, 7.0), color = Color3.fromRGB(235, 80, 150)},
        {id = "KPopCrown", price = 1500, name = "🌸 KORONA K-POP\n💵 $1500", offset = Vector3.new(4.2, 0.6, 7.0), color = Color3.fromRGB(230, 190, 80)},
        {id = "NeonKatana", price = 2000, name = "🗡️ KATANA DEMONA\n💵 $2000", offset = Vector3.new(7.0, 0.6, 7.0), color = Color3.fromRGB(70, 180, 240)},
    }

    for _, s in ipairs(shopPads) do
        local btn = Instance.new("Part")
        btn.Name = "Pad_Shop_" .. s.id
        btn.Size = Vector3.new(2.6, 0.8, 3.2)
        btn.CFrame = base.CFrame * CFrame.new(s.offset)
        btn.Anchored = true
        btn.Material = Enum.Material.Neon
        btn.Color = s.color
        btn.Parent = kioskModel

        applyPadText(btn, s.name, Color3.fromRGB(255, 255, 255))
    end

    kioskModel.Parent = lobbyFolder
end

local function buildLobbyStructure()
    local floorBase = Instance.new("Part")
    floorBase.Name = "LobbyFloorBase"
    floorBase.Size = Vector3.new(110, 1.8, 60)
    floorBase.Position = Vector3.new(0, -0.9, -30)
    floorBase.Anchored = true
    floorBase.Material = Enum.Material.SmoothPlastic
    floorBase.Color = Color3.fromRGB(180, 180, 190)
    floorBase.Parent = lobbyFolder

    for x = -50, 50, 5 do
        for z = -58, -2, 5 do
            local tile = Instance.new("Part")
            tile.Name = "BrightTile"
            tile.Size = Vector3.new(4.8, 0.2, 4.8)
            tile.Position = Vector3.new(x, 0.1, z)
            tile.Anchored = true
            tile.Material = Enum.Material.SmoothPlastic
            tile.Color = Color3.fromRGB(245, 245, 252)
            tile.Parent = lobbyFolder
        end
    end

    local spawnLocation = Instance.new("SpawnLocation")
    spawnLocation.Name = "LobbySpawn"
    spawnLocation.Size = Vector3.new(12, 0.5, 12)
    spawnLocation.CFrame = CFrame.new(0, 0.5, -30) * CFrame.Angles(0, math.rad(180), 0)
    spawnLocation.Anchored = true
    spawnLocation.Material = Enum.Material.Neon
    spawnLocation.Color = Color3.fromRGB(255, 255, 255)
    spawnLocation.Parent = lobbyFolder

    local pikaFloorPad = Instance.new("Part")
    pikaFloorPad.Name = "FloorGraphic_Pikachu"
    pikaFloorPad.Size = Vector3.new(8, 0.3, 8)
    pikaFloorPad.Position = Vector3.new(-11, 0.25, -30)
    pikaFloorPad.Anchored = true
    pikaFloorPad.Material = Enum.Material.SmoothPlastic
    pikaFloorPad.Color = Color3.fromRGB(255, 255, 255)
    pikaFloorPad.Parent = lobbyFolder

    local pikaDecal = Instance.new("Decal")
    pikaDecal.Face = Enum.NormalId.Top
    pikaDecal.Texture = ASSET_MANAGER_IMAGES.Pikachu
    pikaDecal.Parent = pikaFloorPad

    local kpopFloorPad = Instance.new("Part")
    kpopFloorPad.Name = "FloorGraphic_KPop"
    kpopFloorPad.Size = Vector3.new(8, 0.3, 8)
    kpopFloorPad.Position = Vector3.new(11, 0.25, -30)
    kpopFloorPad.Anchored = true
    kpopFloorPad.Material = Enum.Material.SmoothPlastic
    kpopFloorPad.Color = Color3.fromRGB(255, 255, 255)
    kpopFloorPad.Parent = lobbyFolder

    local kpopDecal = Instance.new("Decal")
    kpopDecal.Face = Enum.NormalId.Top
    kpopDecal.Texture = ASSET_MANAGER_IMAGES.KPop
    kpopDecal.Parent = kpopFloorPad

    -- 🔴🟡🟢 DEDYOWANY 3D EKRAN WYBORU TRUDNOŚCI (X = -26, Y = 7.5, Z = -55.2)
    local diffScreenFrame = Instance.new("Part")
    diffScreenFrame.Name = "DifficultyScreenFrame"
    diffScreenFrame.Size = Vector3.new(22, 9, 1.2)
    diffScreenFrame.Position = Vector3.new(-26, 7.5, -56)
    diffScreenFrame.Anchored = true
    diffScreenFrame.Material = Enum.Material.SmoothPlastic
    diffScreenFrame.Color = Color3.fromRGB(25, 28, 38)
    diffScreenFrame.Parent = lobbyFolder

    local diffScreenDisplay = Instance.new("Part")
    diffScreenDisplay.Name = "DifficultyScreenDisplay"
    diffScreenDisplay.Size = Vector3.new(20, 8, 0.4)
    diffScreenDisplay.Position = Vector3.new(-26, 7.5, -55.2)
    diffScreenDisplay.Anchored = true
    diffScreenDisplay.Material = Enum.Material.Neon
    diffScreenDisplay.Color = Color3.fromRGB(60, 179, 113)
    diffScreenDisplay.Parent = lobbyFolder

    local diffSg = Instance.new("SurfaceGui")
    diffSg.Face = Enum.NormalId.Front
    diffSg.LightInfluence = 0
    diffSg.Parent = diffScreenDisplay

    local diffTitle = Instance.new("TextLabel")
    diffTitle.Name = "DiffTitle"
    diffTitle.Size = UDim2.new(1, -10, 0.55, 0)
    diffTitle.Position = UDim2.new(0, 5, 0.05, 0)
    diffTitle.BackgroundTransparency = 1
    diffTitle.Text = "🟢 POZIOM ŁATWY"
    diffTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    diffTitle.Font = Enum.Font.FredokaOne
    diffTitle.TextScaled = true
    diffTitle.Parent = diffSg

    local diffSub = Instance.new("TextLabel")
    diffSub.Name = "DiffSub"
    diffSub.Size = UDim2.new(1, -10, 0.35, 0)
    diffSub.Position = UDim2.new(0, 5, 0.58, 0)
    diffSub.BackgroundTransparency = 1
    diffSub.Text = "1 PIĘTRO (10 KLOCKÓW) | NAGRODA: $500 + 🎟️ 1 KUPON\n😇 1 DOBRY | 😈 1 ZŁY POTWÓR"
    diffSub.TextColor3 = Color3.fromRGB(240, 255, 240)
    diffSub.Font = Enum.Font.FredokaOne
    diffSub.TextScaled = true
    diffSub.Parent = diffSg

    local function updateDifficultyScreen(diffKey: string)
        if diffKey == "Easy" then
            diffScreenDisplay.Color = Color3.fromRGB(60, 179, 113)
            diffTitle.Text = "🟢 POZIOM ŁATWY"
            diffSub.Text = "1 PIĘTRO (10 KLOCKÓW) | NAGRODA: $500 + 🎟️ 1 KUPON\n😇 1 DOBRY | 😈 1 ZŁY POTWÓR"
        elseif diffKey == "Medium" then
            diffScreenDisplay.Color = Color3.fromRGB(240, 200, 40)
            diffTitle.Text = "🟡 POZIOM ŚREDNI"
            diffSub.Text = "2 PIĘTRA (40 KLOCKÓW) | NAGRODA: $1500 + 🎟️ 3 KUPONY\n😇 2 DOBRE | 😈 5 ZŁYCH POTWORÓW"
        elseif diffKey == "Hard" then
            diffScreenDisplay.Color = Color3.fromRGB(220, 50, 50)
            diffTitle.Text = "🔴 POZIOM TRUDNY"
            diffSub.Text = "4 PIĘTRA (80 KLOCKÓW) | NAGRODA: $4000 + 🎟️ 5 KUPONÓW\n😇 3 DOBRE | 😈 10 ZŁYCH POTWORÓW"
        end
    end

    local diffs = {
        {key = "Easy", name = "🟢 ŁATWY\n(10 KLOCKÓW)\n💵 $500 + 🎟️ 1 KUPON", pos = Vector3.new(-34, 0.6, -45), color = Color3.fromRGB(60, 179, 113)},
        {key = "Medium", name = "🟡 ŚREDNI\n(40 KLOCKÓW)\n💵 $1500 + 🎟️ 3 KUPONY", pos = Vector3.new(-26, 0.6, -45), color = Color3.fromRGB(240, 200, 40)},
        {key = "Hard", name = "🔴 TRUDNY\n(80 KLOCKÓW)\n💵 $4000 + 🎟️ 5 KUPONÓW", pos = Vector3.new(-18, 0.6, -45), color = Color3.fromRGB(220, 50, 50)},
    }

    for _, d in ipairs(diffs) do
        local btn = Instance.new("Part")
        btn.Name = "Pad_Diff_" .. d.key
        btn.Size = Vector3.new(7.2, 1, 6)
        btn.Position = d.pos
        btn.Anchored = true
        btn.Material = Enum.Material.Neon
        btn.Color = d.color
        btn.Parent = lobbyFolder

        applyPadText(btn, d.name, Color3.fromRGB(255, 255, 255))

        btn.Touched:Connect(function(other)
            local char = other.Parent
            local player = Players:GetPlayerFromCharacter(char)
            if player then
                player:SetAttribute("SelectedDifficulty", d.key)
                updateDifficultyScreen(d.key)
            end
        end)
    end

    -- 📺 DEDYOWANY EKRAN POSTACI (X = +28, Y = 7.5, Z = -54.5)
    local charScreenFrame = Instance.new("Part")
    charScreenFrame.Name = "CharacterScreenFrame"
    charScreenFrame.Size = Vector3.new(22, 9, 1.2)
    charScreenFrame.Position = Vector3.new(28, 7.5, -55.5)
    charScreenFrame.Anchored = true
    charScreenFrame.Material = Enum.Material.SmoothPlastic
    charScreenFrame.Color = Color3.fromRGB(25, 28, 38)
    charScreenFrame.Parent = lobbyFolder

    local charScreenDisplay = Instance.new("Part")
    charScreenDisplay.Name = "CharacterScreenDisplay"
    charScreenDisplay.Size = Vector3.new(20, 8, 0.4)
    charScreenDisplay.Position = Vector3.new(28, 7.5, -54.5)
    charScreenDisplay.Anchored = true
    charScreenDisplay.Material = Enum.Material.SmoothPlastic
    charScreenDisplay.Color = Color3.fromRGB(255, 255, 255)
    charScreenDisplay.Parent = lobbyFolder

    local frontDecal = Instance.new("Decal")
    frontDecal.Name = "ScreenFrontDecal"
    frontDecal.Face = Enum.NormalId.Front
    frontDecal.Texture = ASSET_MANAGER_IMAGES.Pikachu
    frontDecal.Parent = charScreenDisplay

    local backDecal = Instance.new("Decal")
    backDecal.Name = "ScreenBackDecal"
    backDecal.Face = Enum.NormalId.Back
    backDecal.Texture = ASSET_MANAGER_IMAGES.Pikachu
    backDecal.Parent = charScreenDisplay

    local function updateCharacterScreen(themeKey: string)
        local targetTexture = (themeKey == "Pikachu") and ASSET_MANAGER_IMAGES.Pikachu or ASSET_MANAGER_IMAGES.KPop
        frontDecal.Texture = targetTexture
        backDecal.Texture = targetTexture
    end

    local themes = {
        {key = "Pikachu", name = "⚡ PIKACHU\n[ HERO MOTYW ]", pos = Vector3.new(21.5, 0.6, -45), color = Color3.fromRGB(255, 220, 30), textColor = Color3.fromRGB(15, 15, 25)},
        {key = "KPopDemonHunters", name = "🌸 K-POP\n[ DEMON HUNTERS ]", pos = Vector3.new(34.5, 0.6, -45), color = Color3.fromRGB(235, 80, 150), textColor = Color3.fromRGB(255, 255, 255)},
    }

    for _, t in ipairs(themes) do
        local btn = Instance.new("Part")
        btn.Name = "Pad_Theme_" .. t.key
        btn.Size = Vector3.new(10, 1, 6)
        btn.Position = t.pos
        btn.Anchored = true
        btn.Material = Enum.Material.Neon
        btn.Color = t.color
        btn.Parent = lobbyFolder

        applyPadText(btn, t.name, t.textColor)

        btn.Touched:Connect(function(other)
            local char = other.Parent
            local player = Players:GetPlayerFromCharacter(char)
            if player then
                player:SetAttribute("SelectedTheme", t.key)
                updateCharacterScreen(t.key)
            end
        end)
    end

    buildSideKioskRuch(Vector3.new(-42, 0.1, -30))
    buildSunkenWaterSlidePark()
end

buildLobbyStructure()

local function setupLeaderstats(player: Player)
    local leaderstats = Instance.new("Folder")
    leaderstats.Name = "leaderstats"

    local cash = Instance.new("IntValue")
    cash.Name = "Cash"
    cash.Value = 0
    cash.Parent = leaderstats

    local tickets = Instance.new("IntValue")
    tickets.Name = "WaterSlideTickets"
    tickets.Value = 0
    tickets.Parent = leaderstats

    leaderstats.Parent = player
end

Players.PlayerAdded:Connect(function(player)
    setupLeaderstats(player)
    player:SetAttribute("SelectedDifficulty", "Easy")
    player:SetAttribute("SelectedTheme", "Pikachu")
end)

for _, p in ipairs(Players:GetPlayers()) do
    if not p:FindFirstChild("leaderstats") then
        setupLeaderstats(p)
    end
end

print("🏰 [FRONT POOL WALL & ZERO BOUNCE SUCCESS] Built solid front pool wall with portal & seamless zero-bounce slide ramp!")

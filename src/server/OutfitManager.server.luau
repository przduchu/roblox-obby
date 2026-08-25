--[[
    OutfitManager.server.luau
    Automatyczne nakładanie stroju postaci po wyborze:
    - Wybór Pikachu: Strój z żółtymi uszami, tułowiem i piorunowym ogonem
    - Wybór K-pop: Strój z neonową różową czapką, kataną i poświatą
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

local function applyPikachuOutfit(character: Model)
    local head = character:FindFirstChild("Head")
    local torso = character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
    if not head or not torso then return end

    -- Usuwamy poprzednie akcesoria stroju
    local oldOutfit = character:FindFirstChild("CustomOutfit")
    if oldOutfit then oldOutfit:Destroy() end

    local outfitModel = Instance.new("Model")
    outfitModel.Name = "CustomOutfit"

    -- ⚡ USZY PIKACHU NA GŁOWIE
    local earL = Instance.new("Part")
    earL.Name = "PikachuEarLeft"
    earL.Size = Vector3.new(0.4, 1.4, 0.4)
    earL.Color = GameConfig.Themes.Pikachu.OutfitColor
    earL.Material = Enum.Material.SmoothPlastic
    earL.CanCollide = false
    earL.Anchored = false
    earL.Parent = outfitModel

    local weldL = Instance.new("Weld")
    weldL.Part0 = head
    weldL.Part1 = earL
    weldL.C0 = CFrame.new(-0.6, 1.2, 0) * CFrame.Angles(0, 0, math.rad(-20))
    weldL.Parent = earL

    local earR = Instance.new("Part")
    earR.Name = "PikachuEarRight"
    earR.Size = Vector3.new(0.4, 1.4, 0.4)
    earR.Color = GameConfig.Themes.Pikachu.OutfitColor
    earR.Material = Enum.Material.SmoothPlastic
    earR.CanCollide = false
    earR.Anchored = false
    earR.Parent = outfitModel

    local weldR = Instance.new("Weld")
    weldR.Part0 = head
    weldR.Part1 = earR
    weldR.C0 = CFrame.new(0.6, 1.2, 0) * CFrame.Angles(0, 0, math.rad(20))
    weldR.Parent = earR

    -- ⚡ OGON PIORUN NA PLECACH
    local tail = Instance.new("Part")
    tail.Name = "PikachuTail"
    tail.Size = Vector3.new(0.3, 1.8, 0.3)
    tail.Color = GameConfig.Themes.Pikachu.SecondaryColor
    tail.Material = Enum.Material.Neon
    tail.CanCollide = false
    tail.Anchored = false
    tail.Parent = outfitModel

    local weldTail = Instance.new("Weld")
    weldTail.Part0 = torso
    weldTail.Part1 = tail
    weldTail.C0 = CFrame.new(0, -0.5, 0.8) * CFrame.Angles(math.rad(30), 0, 0)
    weldTail.Parent = tail

    -- Kolorowanie ciała postaci
    local bodyColors = character:FindFirstChildOfClass("BodyColors")
    if not bodyColors then
        bodyColors = Instance.new("BodyColors")
        bodyColors.Parent = character
    end
    bodyColors.HeadColor3 = GameConfig.Themes.Pikachu.OutfitColor
    bodyColors.TorsoColor3 = GameConfig.Themes.Pikachu.OutfitColor
    bodyColors.LeftArmColor3 = GameConfig.Themes.Pikachu.OutfitColor
    bodyColors.RightArmColor3 = GameConfig.Themes.Pikachu.OutfitColor

    outfitModel.Parent = character
end

local function applyKPopOutfit(character: Model)
    local head = character:FindFirstChild("Head")
    local torso = character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
    if not head or not torso then return end

    local oldOutfit = character:FindFirstChild("CustomOutfit")
    if oldOutfit then oldOutfit:Destroy() end

    local outfitModel = Instance.new("Model")
    outfitModel.Name = "CustomOutfit"

    -- 🌸 K-POP DEMON HUNTER KATANA NA PLECACH
    local katana = Instance.new("Part")
    katana.Name = "KPopKatana"
    katana.Size = Vector3.new(0.3, 3.5, 0.3)
    katana.Color = GameConfig.Themes.KPopDemonHunters.OutfitColor
    katana.Material = Enum.Material.Neon
    katana.CanCollide = false
    katana.Anchored = false
    katana.Parent = outfitModel

    local weldKatana = Instance.new("Weld")
    weldKatana.Part0 = torso
    weldKatana.Part1 = katana
    weldKatana.C0 = CFrame.new(0, 0.2, 0.8) * CFrame.Angles(0, 0, math.rad(45))
    weldKatana.Parent = katana

    -- Różowa Poświata K-Pop
    local sparkles = Instance.new("Sparkles")
    sparkles.SparkleColor = GameConfig.Themes.KPopDemonHunters.OutfitColor
    sparkles.Parent = torso

    local bodyColors = character:FindFirstChildOfClass("BodyColors")
    if not bodyColors then
        bodyColors = Instance.new("BodyColors")
        bodyColors.Parent = character
    end
    bodyColors.HeadColor3 = Color3.fromRGB(255, 230, 240)
    bodyColors.TorsoColor3 = GameConfig.Themes.KPopDemonHunters.OutfitColor
    bodyColors.LeftArmColor3 = GameConfig.Themes.KPopDemonHunters.SecondaryColor
    bodyColors.RightArmColor3 = GameConfig.Themes.KPopDemonHunters.SecondaryColor

    outfitModel.Parent = character
end

local function updatePlayerOutfit(player: Player)
    local theme = player:GetAttribute("SelectedTheme") or "Pikachu"
    local char = player.Character
    if not char then return end

    if theme == "Pikachu" then
        applyPikachuOutfit(char)
    else
        applyKPopOutfit(char)
    end
end

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(char)
        task.wait(0.2)
        updatePlayerOutfit(player)
    end)

    player:GetAttributeChangedSignal("SelectedTheme"):Connect(function()
        updatePlayerOutfit(player)
    end)
end)

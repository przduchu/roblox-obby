--[[
    OutfitManager.server.luau
    Motyw Spark / NeonIdol na postaci + ponowne założenie kupionych gadżetów.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local GameEvents = require(Shared:WaitForChild("GameEvents"))
local ShopManager = require(script.Parent:WaitForChild("ShopManager"))

local function clearOutfit(character: Model)
    local old = character:FindFirstChild("CustomOutfit")
    if old then
        old:Destroy()
    end
    local torso = character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
    if torso then
        local themeSparkles = torso:FindFirstChild("ThemeSparkles")
        if themeSparkles then
            themeSparkles:Destroy()
        end
    end
end

local function applySparkOutfit(character: Model)
    local head = character:FindFirstChild("Head")
    local torso = character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
    if not (head and torso and head:IsA("BasePart") and torso:IsA("BasePart")) then
        return
    end
    clearOutfit(character)

    local outfit = Instance.new("Model")
    outfit.Name = "CustomOutfit"

    local bolt = Instance.new("Part")
    bolt.Name = "SparkBackBolt"
    bolt.Size = Vector3.new(0.35, 2.0, 0.35)
    bolt.Color = GameConfig.Themes.Spark.SecondaryColor
    bolt.Material = Enum.Material.Neon
    bolt.CanCollide = false
    bolt.Parent = outfit

    local weld = Instance.new("Weld")
    weld.Part0 = torso
    weld.Part1 = bolt
    weld.C0 = CFrame.new(0, -0.2, 0.85) * CFrame.Angles(math.rad(20), 0, 0)
    weld.Parent = bolt

    local colors = character:FindFirstChildOfClass("BodyColors")
    if not colors then
        colors = Instance.new("BodyColors")
        colors.Parent = character
    end
    colors.HeadColor3 = GameConfig.Themes.Spark.OutfitColor
    colors.TorsoColor3 = GameConfig.Themes.Spark.OutfitColor
    colors.LeftArmColor3 = GameConfig.Themes.Spark.OutfitColor
    colors.RightArmColor3 = GameConfig.Themes.Spark.OutfitColor

    outfit.Parent = character
end

local function applyIdolOutfit(character: Model)
    local head = character:FindFirstChild("Head")
    local torso = character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
    if not (head and torso and head:IsA("BasePart") and torso:IsA("BasePart")) then
        return
    end
    clearOutfit(character)

    local outfit = Instance.new("Model")
    outfit.Name = "CustomOutfit"

    local visor = Instance.new("Part")
    visor.Name = "IdolVisor"
    visor.Size = Vector3.new(1.6, 0.25, 0.8)
    visor.Color = GameConfig.Themes.NeonIdol.OutfitColor
    visor.Material = Enum.Material.Neon
    visor.CanCollide = false
    visor.Parent = outfit

    local weld = Instance.new("Weld")
    weld.Part0 = head
    weld.Part1 = visor
    weld.C0 = CFrame.new(0, 0.15, -0.55)
    weld.Parent = visor

    local sparkles = Instance.new("Sparkles")
    sparkles.Name = "ThemeSparkles"
    sparkles.SparkleColor = GameConfig.Themes.NeonIdol.AuraColor
    sparkles.Parent = torso

    local colors = character:FindFirstChildOfClass("BodyColors")
    if not colors then
        colors = Instance.new("BodyColors")
        colors.Parent = character
    end
    colors.HeadColor3 = Color3.fromRGB(255, 230, 240)
    colors.TorsoColor3 = GameConfig.Themes.NeonIdol.OutfitColor
    colors.LeftArmColor3 = GameConfig.Themes.NeonIdol.SecondaryColor
    colors.RightArmColor3 = GameConfig.Themes.NeonIdol.SecondaryColor

    outfit.Parent = character
end

local function updatePlayerOutfit(player: Player)
    local theme = player:GetAttribute("SelectedTheme") or GameConfig.DefaultTheme
    local character = player.Character
    if not character then
        return
    end
    if theme == "NeonIdol" then
        applyIdolOutfit(character)
    else
        applySparkOutfit(character)
    end
    ShopManager.equipOwned(player)
end

local function hookPlayer(player: Player)
    player.CharacterAdded:Connect(function()
        task.wait(0.2)
        updatePlayerOutfit(player)
    end)
    player:GetAttributeChangedSignal("SelectedTheme"):Connect(function()
        updatePlayerOutfit(player)
    end)
    if player.Character then
        task.defer(updatePlayerOutfit, player)
    end
end

Players.PlayerAdded:Connect(hookPlayer)
for _, player in ipairs(Players:GetPlayers()) do
    hookPlayer(player)
end

GameEvents.on("ThemeChanged", function(player: Player)
    updatePlayerOutfit(player)
end)

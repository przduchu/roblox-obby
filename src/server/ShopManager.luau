--[[
    ShopManager.luau (ModuleScript)
    Zarządzanie Sklepem z Gadżetami (Kupowanie nowych części stroju Pikachu i K-pop za Pieniądze)
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

local ShopManager = {}

-- Funkcja nakładająca zakupiony gadżet na postać gracza
function ShopManager.equipGadget(player: Player, itemId: string)
    local char = player.Character
    if not char then return end

    local head = char:FindFirstChild("Head")
    local torso = char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
    if not head or not torso then return end

    local gadgetFolder = char:FindFirstChild("EquippedGadgets")
    if not gadgetFolder then
        gadgetFolder = Instance.new("Model")
        gadgetFolder.Name = "EquippedGadgets"
        gadgetFolder.Parent = char
    end

    local itemData = GameConfig.ShopItems[itemId]
    if not itemData then return end

    if itemId == "LightningTrail" then
        local sparkles = Instance.new("Sparkles")
        sparkles.Name = "LightningTrailSparkles"
        sparkles.SparkleColor = itemData.Color
        sparkles.Parent = torso

    elseif itemId == "DemonWings" then
        local wingL = Instance.new("Part")
        wingL.Name = "DemonWingLeft"
        wingL.Size = Vector3.new(0.3, 2.5, 1.2)
        wingL.Color = itemData.Color
        wingL.Material = Enum.Material.Neon
        wingL.CanCollide = false
        wingL.Parent = gadgetFolder

        local weldL = Instance.new("Weld")
        weldL.Part0 = torso
        weldL.Part1 = wingL
        weldL.C0 = CFrame.new(-1.2, 0.5, 0.6) * CFrame.Angles(0, math.rad(-25), math.rad(20))
        weldL.Parent = wingL

        local wingR = Instance.new("Part")
        wingR.Name = "DemonWingRight"
        wingR.Size = Vector3.new(0.3, 2.5, 1.2)
        wingR.Color = itemData.Color
        wingR.Material = Enum.Material.Neon
        wingR.CanCollide = false
        wingR.Parent = gadgetFolder

        local weldR = Instance.new("Weld")
        weldR.Part0 = torso
        weldR.Part1 = wingR
        weldR.C0 = CFrame.new(1.2, 0.5, 0.6) * CFrame.Angles(0, math.rad(25), math.rad(-20))
        weldR.Parent = wingR

    elseif itemId == "GoldCrown" then
        local crown = Instance.new("Part")
        crown.Name = "GoldCrown"
        crown.Size = Vector3.new(1.4, 0.8, 1.4)
        crown.Color = itemData.Color
        crown.Material = Enum.Material.Neon
        crown.CanCollide = false
        crown.Parent = gadgetFolder

        local weld = Instance.new("Weld")
        weld.Part0 = head
        weld.Part1 = crown
        weld.C0 = CFrame.new(0, 0.9, 0)
        weld.Parent = crown

    elseif itemId == "NeonKatana" then
        local katana = Instance.new("Part")
        katana.Name = "NeonKatana"
        katana.Size = Vector3.new(0.3, 4, 0.4)
        katana.Color = itemData.Color
        katana.Material = Enum.Material.Neon
        katana.CanCollide = false
        katana.Parent = gadgetFolder

        local weld = Instance.new("Weld")
        weld.Part0 = torso
        weld.Part1 = katana
        weld.C0 = CFrame.new(0.4, 0.2, 0.7) * CFrame.Angles(0, 0, math.rad(-45))
        weld.Parent = katana
    end
end

-- Zakup gadżetu przez gracza
function ShopManager.processPurchase(player: Player, itemId: string)
    local itemData = GameConfig.ShopItems[itemId]
    if not itemData then return end

    local leaderstats = player:FindFirstChild("leaderstats")
    if not leaderstats then return end

    local cash = leaderstats:FindFirstChild("Cash")
    if not cash then return end

    if cash.Value >= itemData.Price then
        cash.Value -= itemData.Price
        player:SetAttribute("Unlocked_" .. itemId, true)
        ShopManager.equipGadget(player, itemId)
        print("🛒 " .. player.Name .. " zakupił gadżet: " .. itemData.Name)
    else
        print("❌ Za mało pieniędzy na " .. itemData.Name .. "! Wymagane: $" .. itemData.Price)
    end
end

return ShopManager

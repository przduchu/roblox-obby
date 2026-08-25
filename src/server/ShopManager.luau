--[[
    ShopManager.luau
    Jedyna logika zakupu i zakładania gadżetów. PurchaseCommand tylko wywołuje tryPurchase.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local GameEvents = require(Shared:WaitForChild("GameEvents"))
local PlayerStats = require(script.Parent:WaitForChild("PlayerStats"))

local ShopManager = {}
local purchaseCooldown: { [number]: boolean } = {}

local function gadgetFolder(character: Model): Model
    local folder = character:FindFirstChild("EquippedGadgets")
    if folder and folder:IsA("Model") then
        return folder
    end
    if folder then
        folder:Destroy()
    end
    local model = Instance.new("Model")
    model.Name = "EquippedGadgets"
    model.Parent = character
    return model
end

local function clearNamed(folder: Instance, name: string)
    local existing = folder:FindFirstChild(name)
    if existing then
        existing:Destroy()
    end
    if folder:IsA("BasePart") then
        local spark = folder:FindFirstChild(name)
        if spark then
            spark:Destroy()
        end
    end
end

function ShopManager.equipGadget(player: Player, itemId: string)
    local character = player.Character
    if not character then
        return
    end
    local itemData = GameConfig.ShopItems[itemId]
    if not itemData then
        return
    end

    local head = character:FindFirstChild("Head")
    local torso = character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
    if not (head and torso and head:IsA("BasePart") and torso:IsA("BasePart")) then
        return
    end

    local folder = gadgetFolder(character)

    if itemId == "SparkBolt" then
        clearNamed(folder, "SparkBolt")
        local bolt = Instance.new("Part")
        bolt.Name = "SparkBolt"
        bolt.Size = Vector3.new(0.4, 2.2, 0.4)
        bolt.Color = itemData.Color
        bolt.Material = Enum.Material.Neon
        bolt.CanCollide = false
        bolt.Parent = folder
        local weld = Instance.new("Weld")
        weld.Part0 = torso
        weld.Part1 = bolt
        weld.C0 = CFrame.new(0, 0.2, 0.85) * CFrame.Angles(math.rad(25), 0, 0)
        weld.Parent = bolt
    elseif itemId == "SparkTrail" or itemId == "LightningAura" then
        local old = torso:FindFirstChild(itemId .. "Sparkles")
        if old then
            old:Destroy()
        end
        local sparkles = Instance.new("Sparkles")
        sparkles.Name = itemId .. "Sparkles"
        sparkles.SparkleColor = itemData.Color
        sparkles.Parent = torso
    elseif itemId == "NeonWings" then
        clearNamed(folder, "NeonWingLeft")
        clearNamed(folder, "NeonWingRight")
        local function wing(name: string, offset: CFrame): Part
            local part = Instance.new("Part")
            part.Name = name
            part.Size = Vector3.new(0.3, 2.5, 1.2)
            part.Color = itemData.Color
            part.Material = Enum.Material.Neon
            part.CanCollide = false
            part.Parent = folder
            local weld = Instance.new("Weld")
            weld.Part0 = torso
            weld.Part1 = part
            weld.C0 = offset
            weld.Parent = part
            return part
        end
        wing("NeonWingLeft", CFrame.new(-1.2, 0.5, 0.6) * CFrame.Angles(0, math.rad(-25), math.rad(20)))
        wing("NeonWingRight", CFrame.new(1.2, 0.5, 0.6) * CFrame.Angles(0, math.rad(25), math.rad(-20)))
    elseif itemId == "IdolCrown" then
        clearNamed(folder, "IdolCrown")
        local crown = Instance.new("Part")
        crown.Name = "IdolCrown"
        crown.Size = Vector3.new(1.4, 0.8, 1.4)
        crown.Color = itemData.Color
        crown.Material = Enum.Material.Neon
        crown.CanCollide = false
        crown.Parent = folder
        local weld = Instance.new("Weld")
        weld.Part0 = head
        weld.Part1 = crown
        weld.C0 = CFrame.new(0, 0.9, 0)
        weld.Parent = crown
    elseif itemId == "NeonKatana" then
        clearNamed(folder, "NeonKatana")
        local katana = Instance.new("Part")
        katana.Name = "NeonKatana"
        katana.Size = Vector3.new(0.3, 4, 0.4)
        katana.Color = itemData.Color
        katana.Material = Enum.Material.Neon
        katana.CanCollide = false
        katana.Parent = folder
        local weld = Instance.new("Weld")
        weld.Part0 = torso
        weld.Part1 = katana
        weld.C0 = CFrame.new(0.4, 0.2, 0.7) * CFrame.Angles(0, 0, math.rad(-45))
        weld.Parent = katana
    end
end

function ShopManager.equipOwned(player: Player)
    for itemId, _ in pairs(GameConfig.ShopItems) do
        if player:GetAttribute("Unlocked_" .. itemId) then
            ShopManager.equipGadget(player, itemId)
        end
    end
end

function ShopManager.tryPurchase(player: Player, itemId: string): boolean
    local itemData = GameConfig.ShopItems[itemId]
    if not itemData then
        GameEvents.emit("PurchaseFailed", player, itemId, "unknown")
        return false
    end
    if purchaseCooldown[player.UserId] then
        return false
    end
    if player:GetAttribute("Unlocked_" .. itemId) then
        ShopManager.equipGadget(player, itemId)
        return true
    end

    local cash = PlayerStats.getInt(player, "Cash")
    if not cash or cash.Value < itemData.Price then
        GameEvents.emit("PurchaseFailed", player, itemId, "cash")
        return false
    end

    purchaseCooldown[player.UserId] = true
    cash.Value -= itemData.Price
    player:SetAttribute("Unlocked_" .. itemId, true)
    ShopManager.equipGadget(player, itemId)
    GameEvents.emit("PurchaseSuccess", player, itemId)
    task.delay(1.2, function()
        purchaseCooldown[player.UserId] = nil
    end)
    return true
end

function ShopManager.processPurchase(player: Player, itemId: string): boolean
    return ShopManager.tryPurchase(player, itemId)
end

return ShopManager

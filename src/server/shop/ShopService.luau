--[[
    ShopService.luau (Facade + Command receiver)
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameEvents = require(Shared:WaitForChild("GameEvents"))
local PlayerStats = require(script.Parent.Parent:WaitForChild("PlayerStats"))
local ShopCatalog = require(script.Parent:WaitForChild("ShopCatalog"))

local ShopService = {}
local purchaseCooldown: { [number]: boolean } = {}

function ShopService.equip(player: Player, itemId: string)
    local character = player.Character
    local item = ShopCatalog:tryGet(itemId)
    if not (character and item) then
        return
    end
    item.equip(character)
end

function ShopService.equipOwned(player: Player)
    for _, item in ipairs(ShopCatalog:ordered()) do
        if player:GetAttribute("Unlocked_" .. item.id) then
            ShopService.equip(player, item.id)
        end
    end
end

function ShopService.tryPurchase(player: Player, itemId: string): boolean
    local item = ShopCatalog:tryGet(itemId)
    if item == nil then
        GameEvents.emit("PurchaseFailed", player, itemId, "unknown")
        return false
    end
    if purchaseCooldown[player.UserId] then
        return false
    end
    if player:GetAttribute("Unlocked_" .. item.id) then
        ShopService.equip(player, item.id)
        return true
    end
    local cash = PlayerStats.getInt(player, "Cash")
    if not cash or cash.Value < item.price then
        GameEvents.emit("PurchaseFailed", player, itemId, "cash")
        return false
    end
    purchaseCooldown[player.UserId] = true
    cash.Value -= item.price
    player:SetAttribute("Unlocked_" .. item.id, true)
    ShopService.equip(player, item.id)
    GameEvents.emit("PurchaseSuccess", player, item.id)
    task.delay(1.2, function()
        purchaseCooldown[player.UserId] = nil
    end)
    return true
end

function ShopService.catalog()
    return ShopCatalog
end

return ShopService

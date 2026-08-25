--[[
    PurchaseCommand.luau (Command Pattern)
    Enkapsulacja operacji zakupowych w Kiosku RUCH.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local ShopManager = require(script.Parent.Parent:WaitForChild("ShopManager"))

local PurchaseCommand = {}

function PurchaseCommand.execute(player: Player, itemId: string)
    local itemData = GameConfig.ShopItems[itemId]
    if not itemData then return false end

    local leaderstats = player:FindFirstChild("leaderstats")
    if not leaderstats then return false end

    local cash = leaderstats:FindFirstChild("Cash")
    if not cash then return false end

    if cash.Value >= itemData.Price then
        cash.Value -= itemData.Price
        player:SetAttribute("Unlocked_" .. itemId, true)
        ShopManager.equipGadget(player, itemId)
        print("🛒 [COMMAND PATTERN] Zakupiono " .. itemData.Name .. " dla " .. player.Name)
        return true
    end

    return false
end

return PurchaseCommand

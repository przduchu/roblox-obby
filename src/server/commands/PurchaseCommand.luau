--[[
    PurchaseCommand.luau (Command)
    Cienka komenda zakupu — cała logika w ShopManager.tryPurchase.
]]

local ShopManager = require(script.Parent.Parent:WaitForChild("ShopManager"))

local PurchaseCommand = {}

function PurchaseCommand.execute(player: Player, itemId: string): boolean
    return ShopManager.tryPurchase(player, itemId)
end

return PurchaseCommand

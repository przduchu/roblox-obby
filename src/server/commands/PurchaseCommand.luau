--[[
    PurchaseCommand.luau (Command)
]]

local ShopService = require(script.Parent.Parent:WaitForChild("shop"):WaitForChild("ShopService"))

local PurchaseCommand = {}

function PurchaseCommand.execute(player: Player, itemId: string): boolean
    return ShopService.tryPurchase(player, itemId)
end

return PurchaseCommand

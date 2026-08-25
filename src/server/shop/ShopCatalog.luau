--[[
    ShopCatalog.luau (Factory Method — produkty sklepu)
]]

local Catalog = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Catalog"))
local items = script.Parent:WaitForChild("items")

local catalog = Catalog.new()
catalog:register("SparkBolt", require(items:WaitForChild("SparkBolt")))
catalog:register("SparkTrail", require(items:WaitForChild("SparkTrail")))
catalog:register("LightningAura", require(items:WaitForChild("LightningAura")))
catalog:register("NeonWings", require(items:WaitForChild("NeonWings")))
catalog:register("IdolCrown", require(items:WaitForChild("IdolCrown")))
catalog:register("NeonKatana", require(items:WaitForChild("NeonKatana")))

return catalog

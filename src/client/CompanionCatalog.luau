--[[
    CompanionCatalog.luau (Factory Method)
]]

local Catalog = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Catalog"))
local folder = script.Parent:WaitForChild("companions")

local catalog = Catalog.new()
catalog:register("SparkOrb", require(folder:WaitForChild("SparkOrb")))
catalog:register("Null", require(folder:WaitForChild("Null")))

return catalog

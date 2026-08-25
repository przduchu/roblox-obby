--[[
    ThemeCatalog.luau (Abstract Factory rodziny motywów)
    Nowy motyw = nowy plik w themes/ + register.
]]

local Catalog = require(script.Parent:WaitForChild("Catalog"))
local folder = script.Parent:WaitForChild("themes")

local catalog = Catalog.new()
catalog:register("Spark", require(folder:WaitForChild("Spark")))
catalog:register("NeonIdol", require(folder:WaitForChild("NeonIdol")))

return catalog

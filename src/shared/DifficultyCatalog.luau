--[[
    DifficultyCatalog.luau (Abstract Factory rodziny trudności)
    Nowa trudność = nowy plik w difficulties/ + jedna linia register.
]]

local Catalog = require(script.Parent:WaitForChild("Catalog"))
local folder = script.Parent:WaitForChild("difficulties")

local catalog = Catalog.new()
catalog:register("Easy", require(folder:WaitForChild("Easy")))
catalog:register("Medium", require(folder:WaitForChild("Medium")))
catalog:register("Hard", require(folder:WaitForChild("Hard")))

return catalog

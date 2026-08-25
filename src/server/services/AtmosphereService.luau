--[[
    AtmosphereService.luau
    Domyślne niebo lobby = strategia motywu z GameConfig.DefaultTheme (składanie, nie switch).
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local ThemeCatalog = require(Shared:WaitForChild("ThemeCatalog"))

local AtmosphereService = {}

function AtmosphereService.start()
    ThemeCatalog:get(GameConfig.DefaultTheme).applySky()
end

return AtmosphereService

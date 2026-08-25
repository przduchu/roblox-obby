--[[
    ClientBootstrap.client.luau (Composition Root klienta)
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ContentProvider = game:GetService("ContentProvider")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

require(script.Parent:WaitForChild("HUD")).start()
require(script.Parent:WaitForChild("ThemeSky")).start()
require(script.Parent:WaitForChild("CompanionBinder")).start()
require(script.Parent:WaitForChild("MonsterBinder")).start()

task.spawn(function()
    pcall(function()
        ContentProvider:PreloadAsync({ GameConfig.Audio.SynthwaveMusicId })
    end)
end)

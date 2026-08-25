--[[
    RelaxwaveMusicClient.client.luau
    Tylko preload. Odtwarzanie tła jest na serwerze (SoundtrackManager).
]]

local ContentProvider = game:GetService("ContentProvider")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

task.spawn(function()
    pcall(function()
        ContentProvider:PreloadAsync({ GameConfig.Audio.SynthwaveMusicId })
    end)
end)

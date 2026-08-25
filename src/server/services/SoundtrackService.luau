--[[
    SoundtrackService.luau
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local Workspace = game:GetService("Workspace")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

local SoundtrackService = {}

function SoundtrackService.start()
    for _, child in ipairs(SoundService:GetChildren()) do
        if child:IsA("Sound") and (child.Name == "BackgroundSynthwaveMusic" or child.Name == "80sSynthMusic") then
            child:Stop()
            child:Destroy()
        end
    end

    local music = Workspace:FindFirstChild("ServerBackgroundMusic")
    if not (music and music:IsA("Sound")) then
        if music then
            music:Destroy()
        end
        music = Instance.new("Sound")
        music.Name = "ServerBackgroundMusic"
        music.Parent = Workspace
    end

    music.SoundId = GameConfig.Audio.SynthwaveMusicId
    music.Volume = GameConfig.Audio.Volume
    music.Looped = true
    music.RollOffMaxDistance = 1000000
    if not music.IsPlaying then
        music:Play()
    end

    Players.PlayerAdded:Connect(function()
        if music and not music.IsPlaying then
            music:Play()
        end
    end)
end

return SoundtrackService

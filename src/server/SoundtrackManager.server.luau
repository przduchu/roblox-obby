--[[
    SoundtrackManager.server.luau
    - AUTORYTATYWNY ZARZĄDCA BARDZO SPOKOJNEJ I RELAKSUJĄCEJ MUZYKI SYNTHWAVE:
      1. Serwerowy zarządca głębokiej ścieżki dźwiękowej Synthwave Ambient Space Synth (rbxassetid://1848354536).
      2. Zero szybkiego rytmu czy radosnych brzmień - głęboki, uspokajający relaks przy basenie i w kosmosie.
      3. Głośność Volume = 1.0 (100%), bez tłumienia przestrzennego.
]]

local Workspace = game:GetService("Workspace")
local SoundService = game:GetService("SoundService")
local Players = game:GetService("Players")

print("==================================================")
print("🎹 [DEEP RELAXING SERVER AUDIO] Setting server audio to deep calm Synthwave Ambient...")

local DEEP_RELAXWAVE_ID = "rbxassetid://1848354536"

for _, child in ipairs(SoundService:GetChildren()) do
    if child.Name == "BackgroundSynthwaveMusic" or child.Name == "80sSynthMusic" then
        child:Stop()
        child:Destroy()
    end
end

local existingSound = Workspace:FindFirstChild("ServerBackgroundMusic")
if not existingSound then
    existingSound = Instance.new("Sound")
    existingSound.Name = "ServerBackgroundMusic"
    existingSound.SoundId = DEEP_RELAXWAVE_ID
    existingSound.Volume = 1.0
    existingSound.Looped = true
    existingSound.RollOffMaxDistance = 1000000
    existingSound.Parent = Workspace
else
    existingSound.SoundId = DEEP_RELAXWAVE_ID
    existingSound.Volume = 1.0
end

if not existingSound.IsPlaying then
    existingSound:Play()
end

Players.PlayerAdded:Connect(function(player)
    if existingSound and not existingSound.IsPlaying then
        existingSound:Play()
    end
end)

print("🎹 [DEEP RELAXING SERVER SUCCESS] Deep calm Synthwave Ambient active live in Workspace!")

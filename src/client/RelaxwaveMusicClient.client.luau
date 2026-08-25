--[[
    RelaxwaveMusicClient.client.luau
    - BARDZO GŁĘBOKA, SPOKOJNA I RELAKSUJĄCA MUZYKA SYNTHWAVE AMBIENT (ZERO RADOSNYCH BEATÓW):
      1. Niezwykle powolne, kojące, głębokie i relaksujące plamy syntezatorowe (Synthwave Ambient Chill / Space Synth).
      2. Wykorzystuje w 100% oficjalny powolny utwór relaksacyjny Robloxa: rbxassetid://1848354536.
      3. Głośność Volume = 1.0 (100%), odtwarzanie bezpośrednio w Workspace i SoundService!
]]

local Workspace = game:GetService("Workspace")
local SoundService = game:GetService("SoundService")
local ContentProvider = game:GetService("ContentProvider")

print("==================================================")
print("🎹 [ULTRA-RELAXING SYNTH AMBIENT] Loading deep slow relaxing Synthwave Ambient track...")

local DEEP_RELAXWAVE_ID = "rbxassetid://1848354536" -- Deep, ultra-calm Synthwave Ambient Space Synth!

task.spawn(function()
    pcall(function()
        ContentProvider:PreloadAsync({DEEP_RELAXWAVE_ID})
    end)
end)

local function applyDeepRelaxingSound(parent: Instance, name: string)
    local s = parent:FindFirstChild(name)
    if not s then
        s = Instance.new("Sound")
        s.Name = name
        s.SoundId = DEEP_RELAXWAVE_ID
        s.Volume = 1.0
        s.Looped = true
        s.RollOffMaxDistance = 1000000
        s.Parent = parent
    else
        s.SoundId = DEEP_RELAXWAVE_ID
        s.Volume = 1.0
    end
    if not s.IsPlaying then
        s:Play()
    end
    return s
end

applyDeepRelaxingSound(Workspace, "GlobalWorkspaceMusic")
applyDeepRelaxingSound(SoundService, "ClientRelaxwaveMusic")

print("🎹 [DEEP RELAXWAVE SUCCESS] Deep, ultra-calm 80s Synthwave Ambient is now active!")

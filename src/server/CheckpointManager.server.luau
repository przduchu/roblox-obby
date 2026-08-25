--[[
    CheckpointManager.server.luau
    - Gracz ZAWSZE rozpoczyna grę w LOBBY przy SpawnLocation.
    - System Checkpointów zintegrowany bezpośrednio z podestami Obby (Stage 1..N).
    - Brak niepoprawnych teleportów po odrodzeniu – gracz odradza się w Lobby, dopóki nie zdobędzie checkpointu na torze Obby.
]]

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

-- Słownik zapamiętujący ostatni zaliczony etap gracza
local playerStageCheckpoints = {}

-- Rejestracja zaliczenia etapu Obby
local function registerStageTouch(stagePart: BasePart, stageNumber: number)
    stagePart.Touched:Connect(function(other)
        local char = other.Parent
        local player = Players:GetPlayerFromCharacter(char)
        if player then
            local currentStage = playerStageCheckpoints[player.UserId] or 1
            if stageNumber > currentStage then
                playerStageCheckpoints[player.UserId] = stageNumber
                local leaderstats = player:FindFirstChild("leaderstats")
                if leaderstats then
                    local stageVal = leaderstats:FindFirstChild("Stage")
                    if stageVal then stageVal.Value = stageNumber end
                end

                local spark = Instance.new("Sparkles")
                spark.SparkleColor = Color3.fromRGB(255, 215, 0)
                spark.Parent = stagePart
                task.delay(1.5, function() spark:Destroy() end)
            end
        end
    end)
end

-- Monitorowanie pojawiania się nowych podestów Obby w Workspace
Workspace.DescendantAdded:Connect(function(desc)
    if desc:IsA("BasePart") and desc.Name:sub(1, 10) == "ObbyStage_" then
        local stageNum = tonumber(desc.Name:sub(11))
        if stageNum then
            registerStageTouch(desc, stageNum)
        end
    end
end)

-- Po odrodzeniu postać pojawia się bezpiecznie w Lobby (lub na ostatnim etapie jeśli istnieje)
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(char)
        task.wait(0.2)
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end

        local stageNum = playerStageCheckpoints[player.UserId]
        if stageNum and stageNum > 1 then
            local obbyFolder = Workspace:FindFirstChild("DynamicObbyTrack")
            if obbyFolder then
                local stagePart = obbyFolder:FindFirstChild("ObbyStage_" .. stageNum, true)
                if stagePart and stagePart:IsA("BasePart") then
                    root.CFrame = stagePart.CFrame + Vector3.new(0, 4, 0)
                    return
                end
            end
        end

        -- Domyślnie gracz ZAWSZE startuje z Lobby (LobbySpawn)!
        local lobbyFolder = Workspace:FindFirstChild("Lobby")
        if lobbyFolder then
            local spawnLoc = lobbyFolder:FindFirstChild("LobbySpawn")
            if spawnLoc and spawnLoc:IsA("BasePart") then
                root.CFrame = spawnLoc.CFrame + Vector3.new(0, 4, 0)
            end
        end
    end)
end)

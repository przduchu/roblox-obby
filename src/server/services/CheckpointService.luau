--[[
    CheckpointService.luau (Observer)
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local GameEvents = require(Shared:WaitForChild("GameEvents"))
local PlayerStats = require(script.Parent.Parent:WaitForChild("PlayerStats"))

local CheckpointService = {}

function CheckpointService.start()
    local playerStageCheckpoints: { [number]: number } = {}
    local hookedParts: { [BasePart]: boolean } = {}

    local function stageNumberFromName(name: string): number?
        return tonumber(string.match(name, "^ObbyStage_(%d+)"))
    end

    local function registerStageTouch(stagePart: BasePart, stageNumber: number)
        if hookedParts[stagePart] then
            return
        end
        hookedParts[stagePart] = true
        stagePart.Touched:Connect(function(other)
            local player = Players:GetPlayerFromCharacter(other.Parent)
            if not player then
                return
            end
            local currentStage = playerStageCheckpoints[player.UserId] or 1
            if stageNumber > currentStage then
                playerStageCheckpoints[player.UserId] = stageNumber
                local stageVal = PlayerStats.getInt(player, "Stage")
                if stageVal then
                    stageVal.Value = stageNumber
                end
            end
        end)
    end

    local function tryRegister(instance: Instance)
        if not instance:IsA("BasePart") then
            return
        end
        local stageNumber = stageNumberFromName(instance.Name)
        if stageNumber then
            registerStageTouch(instance, stageNumber)
        end
    end

    Workspace.DescendantAdded:Connect(tryRegister)
    for _, desc in ipairs(Workspace:GetDescendants()) do
        tryRegister(desc)
    end

    local function sendToCheckpointOrLobby(player: Player, character: Model)
        local root = character:FindFirstChild("HumanoidRootPart")
        if not root or not root:IsA("BasePart") then
            return
        end
        local stageNum = playerStageCheckpoints[player.UserId]
        if stageNum and stageNum > 1 then
            local obbyFolder = Workspace:FindFirstChild("DynamicObbyTrack")
            if obbyFolder then
                for _, desc in ipairs(obbyFolder:GetDescendants()) do
                    if desc:IsA("BasePart") and stageNumberFromName(desc.Name) == stageNum then
                        root.CFrame = desc.CFrame + Vector3.new(0, 4, 0)
                        return
                    end
                end
            end
        end
        root.CFrame = GameConfig.LobbySpawnCFrame
    end

    local function hookPlayer(player: Player)
        player.CharacterAdded:Connect(function(character)
            task.wait(0.2)
            sendToCheckpointOrLobby(player, character)
        end)
        if player.Character then
            task.defer(sendToCheckpointOrLobby, player, player.Character)
        end
    end

    Players.PlayerAdded:Connect(hookPlayer)
    for _, player in ipairs(Players:GetPlayers()) do
        hookPlayer(player)
    end

    GameEvents.on("DifficultyChanged", function()
        table.clear(playerStageCheckpoints)
        hookedParts = {}
        for _, player in ipairs(Players:GetPlayers()) do
            local stageVal = PlayerStats.getInt(player, "Stage")
            if stageVal then
                stageVal.Value = 1
            end
        end
    end)
end

return CheckpointService

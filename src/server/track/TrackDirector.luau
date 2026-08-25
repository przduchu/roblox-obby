--[[
    TrackDirector.luau (Template Method + Observer)
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local GameEvents = require(Shared:WaitForChild("GameEvents"))
local DifficultyCatalog = require(Shared:WaitForChild("DifficultyCatalog"))
local TrackFactory = require(script.Parent.Parent:WaitForChild("factories"):WaitForChild("TrackFactory"))

local TrackDirector = {}

function TrackDirector.start()
    local obbyFolder = Workspace:FindFirstChild("DynamicObbyTrack")
    if not obbyFolder then
        obbyFolder = Instance.new("Folder")
        obbyFolder.Name = "DynamicObbyTrack"
        obbyFolder.Parent = Workspace
    end

    local baseplate = Workspace:FindFirstChild("Baseplate")
    if baseplate then
        baseplate:Destroy()
    end

    local currentActiveDiff: string? = nil

    local function teleportOffTrackPlayers()
        for _, player in ipairs(Players:GetPlayers()) do
            local character = player.Character
            local root = character and character:FindFirstChild("HumanoidRootPart")
            if root then
                local position = root.Position
                if position.Z < -48 or position.Y > 8 then
                    root.AssemblyLinearVelocity = Vector3.zero
                    root.CFrame = GameConfig.LobbySpawnCFrame
                end
            end
        end
    end

    local function generateFinalObbyTrack(diffKey: string): boolean
        local difficulty = DifficultyCatalog:tryGet(diffKey)
        if difficulty == nil then
            return false
        end
        if currentActiveDiff == difficulty.key and #obbyFolder:GetChildren() > 0 then
            return false
        end
        currentActiveDiff = difficulty.key
        obbyFolder:ClearAllChildren()
        TrackFactory.createTrack(difficulty.key, obbyFolder)
        ReplicatedStorage:SetAttribute("CurrentDifficulty", difficulty.key)
        return true
    end

    generateFinalObbyTrack(GameConfig.DefaultDifficulty)

    GameEvents.on("DifficultyChanged", function(diffKey: string)
        if generateFinalObbyTrack(diffKey) then
            teleportOffTrackPlayers()
        end
    end)

    RunService.Heartbeat:Connect(function()
        for _, player in ipairs(Players:GetPlayers()) do
            local character = player.Character
            if character then
                local root = character:FindFirstChild("HumanoidRootPart")
                local humanoid = character:FindFirstChildOfClass("Humanoid")
                if root and humanoid and humanoid.Health > 0 then
                    if root.Position.Y < -20 and root.Position.Y > -50 then
                        humanoid.Sit = false
                        if humanoid:GetState() ~= Enum.HumanoidStateType.Swimming then
                            humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
                        end
                        if root.Position.Y < -33 then
                            root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, 3, root.AssemblyLinearVelocity.Z)
                        end
                    elseif root.Position.Y < -60 then
                        root.AssemblyLinearVelocity = Vector3.zero
                        root.CFrame = GameConfig.LobbySpawnCFrame
                    end
                end
            end
        end
    end)
end

return TrackDirector

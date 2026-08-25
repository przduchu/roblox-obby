--[[
    ObstacleMechanics.server.luau
    Killbricks / bounce pady jeśli pojawią się na mapie. Siła z GameConfig.Obstacles.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

local hooked: { [BasePart]: boolean } = {}

local function setupHazard(part: BasePart)
    part.Touched:Connect(function(otherPart)
        local character = otherPart.Parent
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local player = character and Players:GetPlayerFromCharacter(character)
        if player and humanoid and humanoid.Health > 0 then
            humanoid.Health = 0
        end
    end)
end

local function setupBouncePad(part: BasePart)
    part.Touched:Connect(function(otherPart)
        local character = otherPart.Parent
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if root and root:IsA("BasePart") then
            root.AssemblyLinearVelocity = Vector3.new(
                root.AssemblyLinearVelocity.X,
                GameConfig.Obstacles.BouncePadPower,
                root.AssemblyLinearVelocity.Z
            )
        end
    end)
end

local function registerObstacle(descendant: Instance)
    if not descendant:IsA("BasePart") or hooked[descendant] then
        return
    end
    if descendant.Name:find("Fireball") or descendant.Name:find("DemonLaser") or descendant.Name:find("KillBrick") then
        hooked[descendant] = true
        setupHazard(descendant)
    elseif descendant.Name:find("BouncePad") then
        hooked[descendant] = true
        setupBouncePad(descendant)
    end
end

Workspace.DescendantAdded:Connect(registerObstacle)
for _, desc in ipairs(Workspace:GetDescendants()) do
    registerObstacle(desc)
end

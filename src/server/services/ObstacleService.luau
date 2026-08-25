--[[
    ObstacleService.luau (Chain of Responsibility)
    Nowy typ przeszkody = nowy handler w łańcuchu, bez edycji if/elseif w rdzeniu.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

local KillHandler = {
    matches = function(part: BasePart)
        return part.Name:find("Fireball") ~= nil
            or part.Name:find("DemonLaser") ~= nil
            or part.Name:find("KillBrick") ~= nil
    end,
    bind = function(part: BasePart)
        part.Touched:Connect(function(otherPart)
            local character = otherPart.Parent
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            local player = character and Players:GetPlayerFromCharacter(character)
            if player and humanoid and humanoid.Health > 0 then
                humanoid.Health = 0
            end
        end)
    end,
}

local BounceHandler = {
    matches = function(part: BasePart)
        return part.Name:find("BouncePad") ~= nil
    end,
    bind = function(part: BasePart)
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
    end,
}

local chain = { KillHandler, BounceHandler }

local ObstacleService = {}

function ObstacleService.start()
    local hooked: { [BasePart]: boolean } = {}

    local function registerObstacle(descendant: Instance)
        if not descendant:IsA("BasePart") or hooked[descendant] then
            return
        end
        for _, handler in ipairs(chain) do
            if handler.matches(descendant) then
                hooked[descendant] = true
                handler.bind(descendant)
                return
            end
        end
    end

    Workspace.DescendantAdded:Connect(registerObstacle)
    for _, desc in ipairs(Workspace:GetDescendants()) do
        registerObstacle(desc)
    end
end

return ObstacleService

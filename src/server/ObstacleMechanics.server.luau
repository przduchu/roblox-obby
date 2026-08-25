--[[
    ObstacleMechanics.server.luau
    Obsługa przeszkód obby:
    - Kule Ognia (Fireballs)
    - Lasery Demonów (KillBricks)
    - Wyrzutnie Piorunowe (BouncePads)
    - Drabinki (Ladders)
]]

local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

-- Logika Kul Ognia & Laserów (Uśmiercenie / Reset do checkpointu)
local function setupHazard(part: BasePart)
    part.Touched:Connect(function(otherPart)
        local character = otherPart.Parent
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid and humanoid.Health > 0 then
            humanoid.Health = 0 -- Powrót do checkpointu
        end
    end)
end

-- Logika Wyrzutni (BouncePads)
local function setupBouncePad(part: BasePart)
    part.Touched:Connect(function(otherPart)
        local character = otherPart.Parent
        local rootPart = character:FindFirstChild("HumanoidRootPart")
        if rootPart then
            rootPart.AssemblyLinearVelocity = Vector3.new(
                rootPart.AssemblyLinearVelocity.X,
                GameConfig.Obstacles.BouncePadPower,
                rootPart.AssemblyLinearVelocity.Z
            )
        end
    end)
end

-- Rejestracja przeszkód w przestrzeni gry
local function registerObstacle(descendant: Instance)
    if descendant:IsA("BasePart") then
        if descendant.Name:find("Fireball") or descendant.Name:find("DemonLaser") or descendant.Name:find("KillBrick") then
            setupHazard(descendant)
        elseif descendant.Name:find("BouncePad") then
            setupBouncePad(descendant)
        end
    end
end

Workspace.DescendantAdded:Connect(registerObstacle)
for _, desc in ipairs(Workspace:GetDescendants()) do
    registerObstacle(desc)
end

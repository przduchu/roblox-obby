--[[
    SparkOrb.luau (Strategy companion)
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

local SparkOrb = {}
local followConnection: RBXScriptConnection? = nil
local inputConnection: RBXScriptConnection? = nil
local characterConnection: RBXScriptConnection? = nil
local sparkModel: Model? = nil
local lastDashTime = 0

local function spawnCompanion(character: Model)
    local root = character:WaitForChild("HumanoidRootPart", 5)
    if not root or not root:IsA("BasePart") then
        return
    end
    if followConnection then
        followConnection:Disconnect()
        followConnection = nil
    end
    if sparkModel then
        sparkModel:Destroy()
        sparkModel = nil
    end

    local model = Instance.new("Model")
    model.Name = "SparkCompanion"
    local body = Instance.new("Part")
    body.Name = "Body"
    body.Size = Vector3.new(1.4, 1.4, 1.4)
    body.Shape = Enum.PartType.Ball
    body.Material = Enum.Material.Neon
    body.Color = GameConfig.Colors.SparkYellow
    body.CanCollide = false
    body.Anchored = true
    body.Parent = model
    local sparkles = Instance.new("Sparkles")
    sparkles.SparkleColor = GameConfig.Colors.SparkYellow
    sparkles.Parent = body
    local light = Instance.new("PointLight")
    light.Color = GameConfig.Colors.SparkYellow
    light.Range = 10
    light.Brightness = 2
    light.Parent = body
    model.Parent = character
    sparkModel = model

    followConnection = RunService.RenderStepped:Connect(function()
        if not character.Parent or not root.Parent then
            return
        end
        local hover = math.sin(os.clock() * GameConfig.Companion.FloatFrequency) * GameConfig.Companion.FloatAmplitude
        local target = root.CFrame * CFrame.new(GameConfig.Companion.FollowOffset + Vector3.new(0, hover, 0))
        body.CFrame = body.CFrame:Lerp(target, 0.15)
    end)
end

local function performDash()
    local player = Players.LocalPlayer
    local now = os.clock()
    if now - lastDashTime < GameConfig.Companion.DashCooldown then
        return
    end
    local character = player.Character
    if not character then
        return
    end
    local root = character:FindFirstChild("HumanoidRootPart")
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not (root and humanoid and humanoid.Health > 0 and root:IsA("BasePart")) then
        return
    end
    lastDashTime = now
    local moveDir = humanoid.MoveDirection
    if moveDir.Magnitude == 0 then
        moveDir = root.CFrame.LookVector
    end
    root.AssemblyLinearVelocity = moveDir * GameConfig.Companion.DashPower + Vector3.new(0, GameConfig.Companion.DashLift, 0)
    local flash = Instance.new("PointLight")
    flash.Color = GameConfig.Colors.SparkYellow
    flash.Range = 30
    flash.Brightness = 10
    flash.Parent = root
    task.delay(0.3, function()
        flash:Destroy()
    end)
end

function SparkOrb.start()
    local player = Players.LocalPlayer
    inputConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then
            return
        end
        if input.KeyCode == Enum.KeyCode.E then
            performDash()
        end
    end)
    characterConnection = player.CharacterAdded:Connect(spawnCompanion)
    if player.Character then
        spawnCompanion(player.Character)
    end
end

function SparkOrb.stop()
    if followConnection then
        followConnection:Disconnect()
        followConnection = nil
    end
    if inputConnection then
        inputConnection:Disconnect()
        inputConnection = nil
    end
    if characterConnection then
        characterConnection:Disconnect()
        characterConnection = nil
    end
    if sparkModel then
        sparkModel:Destroy()
        sparkModel = nil
    end
end

return SparkOrb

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
    body.Size = Vector3.new(1.8, 1.8, 1.8)
    body.Shape = Enum.PartType.Ball
    body.Material = Enum.Material.SmoothPlastic
    body.Color = GameConfig.Colors.SparkYellow
    body.CanCollide = false
    body.Anchored = true
    body.Parent = model

    local cheekLeft = Instance.new("Part")
    cheekLeft.Name = "CheekLeft"
    cheekLeft.Size = Vector3.new(0.4, 0.4, 0.2)
    cheekLeft.Shape = Enum.PartType.Ball
    cheekLeft.Color = Color3.fromRGB(255, 30, 30)
    cheekLeft.Material = Enum.Material.Neon
    cheekLeft.CanCollide = false
    cheekLeft.Anchored = true
    cheekLeft.Parent = model

    local cheekRight = Instance.new("Part")
    cheekRight.Name = "CheekRight"
    cheekRight.Size = Vector3.new(0.4, 0.4, 0.2)
    cheekRight.Shape = Enum.PartType.Ball
    cheekRight.Color = Color3.fromRGB(255, 30, 30)
    cheekRight.Material = Enum.Material.Neon
    cheekRight.CanCollide = false
    cheekRight.Anchored = true
    cheekRight.Parent = model

    local earL = Instance.new("Part")
    earL.Name = "EarLeft"
    earL.Size = Vector3.new(0.28, 0.9, 0.28)
    earL.Color = GameConfig.Colors.SparkYellow
    earL.CanCollide = false
    earL.Anchored = true
    earL.Parent = model

    local earR = Instance.new("Part")
    earR.Name = "EarRight"
    earR.Size = Vector3.new(0.28, 0.9, 0.28)
    earR.Color = GameConfig.Colors.SparkYellow
    earR.CanCollide = false
    earR.Anchored = true
    earR.Parent = model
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
        cheekLeft.CFrame = body.CFrame * CFrame.new(-0.6, -0.2, -0.8)
        cheekRight.CFrame = body.CFrame * CFrame.new(0.6, -0.2, -0.8)
        earL.CFrame = body.CFrame * CFrame.new(-0.45, 1.05, 0) * CFrame.Angles(0, 0, math.rad(-20))
        earR.CFrame = body.CFrame * CFrame.new(0.45, 1.05, 0) * CFrame.Angles(0, 0, math.rad(20))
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

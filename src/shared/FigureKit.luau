--[[
    FigureKit.luau
    Spawny części przyspawanych do hitboxa — nie wybór postaci.
]]

local BodyAttach = require(script.Parent:WaitForChild("BodyAttach"))

local VISUAL_NAME = "ThemeMonsterVisual"

local FigureKit = {}

function FigureKit.clear(host: BasePart)
    local old = host:FindFirstChild(VISUAL_NAME)
    if old then
        old:Destroy()
    end
end

local function finish(part: BasePart, model: Model, host: BasePart, c0: CFrame)
    part.Anchored = false
    part.CanCollide = false
    part.Massless = true
    part.CastShadow = false
    part.Parent = model
    BodyAttach.weld(host, part, c0)
    return part
end

function FigureKit.open(host: BasePart)
    FigureKit.clear(host)
    local model = Instance.new("Model")
    model.Name = VISUAL_NAME

    local kit = {}

    function kit.ball(name: string, size: Vector3, c0: CFrame, color: Color3, material: Enum.Material?): Part
        local part = Instance.new("Part")
        part.Name = name
        part.Shape = Enum.PartType.Ball
        part.Size = size
        part.Color = color
        part.Material = material or Enum.Material.SmoothPlastic
        return finish(part, model, host, c0)
    end

    function kit.block(name: string, size: Vector3, c0: CFrame, color: Color3, material: Enum.Material?): Part
        local part = Instance.new("Part")
        part.Name = name
        part.Size = size
        part.Color = color
        part.Material = material or Enum.Material.SmoothPlastic
        return finish(part, model, host, c0)
    end

    function kit.cylinder(name: string, size: Vector3, c0: CFrame, color: Color3, material: Enum.Material?): Part
        local part = Instance.new("Part")
        part.Name = name
        part.Shape = Enum.PartType.Cylinder
        part.Size = size
        part.Color = color
        part.Material = material or Enum.Material.SmoothPlastic
        return finish(part, model, host, c0)
    end

    function kit.wedge(name: string, size: Vector3, c0: CFrame, color: Color3, material: Enum.Material?): WedgePart
        local part = Instance.new("WedgePart")
        part.Name = name
        part.Size = size
        part.Color = color
        part.Material = material or Enum.Material.SmoothPlastic
        return finish(part, model, host, c0) :: WedgePart
    end

    function kit.light(parentPart: BasePart, color: Color3, range: number, brightness: number)
        local light = Instance.new("PointLight")
        light.Color = color
        light.Range = range
        light.Brightness = brightness
        light.Parent = parentPart
        return light
    end

    function kit.sparkles(parentPart: BasePart, color: Color3)
        local sparkles = Instance.new("Sparkles")
        sparkles.SparkleColor = color
        sparkles.Parent = parentPart
        return sparkles
    end

    function kit.fire(parentPart: BasePart, color: Color3, size: number)
        local fire = Instance.new("Fire")
        fire.Color = color
        fire.Size = size
        fire.Parent = parentPart
        return fire
    end

    function kit.commit()
        model.Parent = host
        return model
    end

    return kit
end

return FigureKit

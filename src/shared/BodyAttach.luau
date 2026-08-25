--[[
    BodyAttach.luau
    Wspólne spawny weldów — nie wybór algorytmu.
]]

local BodyAttach = {}

function BodyAttach.torsoAndHead(character: Model): (BasePart?, BasePart?)
    local head = character:FindFirstChild("Head")
    local torso = character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
    local headPart = (head and head:IsA("BasePart")) and head or nil
    local torsoPart = (torso and torso:IsA("BasePart")) and torso or nil
    return torsoPart, headPart
end

function BodyAttach.weld(part0: BasePart, part1: BasePart, c0: CFrame)
    local weld = Instance.new("Weld")
    weld.Part0 = part0
    weld.Part1 = part1
    weld.C0 = c0
    weld.Parent = part1
end

function BodyAttach.ensureBodyColors(character: Model): BodyColors
    local colors = character:FindFirstChildOfClass("BodyColors")
    if colors then
        return colors
    end
    local created = Instance.new("BodyColors")
    created.Parent = character
    return created
end

function BodyAttach.replaceOutfitModel(character: Model): Model
    local old = character:FindFirstChild("CustomOutfit")
    if old then
        old:Destroy()
    end
    local torso = character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
    if torso then
        local themeSparkles = torso:FindFirstChild("ThemeSparkles")
        if themeSparkles then
            themeSparkles:Destroy()
        end
    end
    local outfit = Instance.new("Model")
    outfit.Name = "CustomOutfit"
    outfit.Parent = character
    return outfit
end

function BodyAttach.accessory(
    outfit: Model,
    weldTo: BasePart,
    name: string,
    size: Vector3,
    color: Color3,
    c0: CFrame,
    material: Enum.Material?,
    shape: Enum.PartType?
): Part
    local part = Instance.new("Part")
    part.Name = name
    part.Size = size
    part.Color = color
    part.Material = material or Enum.Material.SmoothPlastic
    if shape then
        part.Shape = shape
    end
    part.CanCollide = false
    part.CastShadow = false
    part.Parent = outfit
    BodyAttach.weld(weldTo, part, c0)
    return part
end

return BodyAttach

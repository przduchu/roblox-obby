--[[
    ThemeDecal.luau
    Naklejki z Asset Managera miejsca — nie wybór motywu.
]]

local ThemeDecal = {}

function ThemeDecal.clear(part: BasePart)
    for _, child in ipairs(part:GetChildren()) do
        if child:IsA("Decal") then
            child:Destroy()
        end
    end
end

function ThemeDecal.stamp(part: BasePart, texture: string, faces: { Enum.NormalId })
    ThemeDecal.clear(part)
    for _, face in ipairs(faces) do
        local decal = Instance.new("Decal")
        decal.Face = face
        decal.Texture = texture
        decal.Parent = part
    end
end

return ThemeDecal

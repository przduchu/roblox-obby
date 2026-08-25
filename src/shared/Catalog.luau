--[[
    Catalog.luau (Factory Method — rejestr produktów)
]]

local function new()
    local byKey = {}
    local order = {}
    local catalog = {}

    function catalog:register(key: string, item: any)
        if byKey[key] ~= nil then
            error("Catalog duplicate key: " .. key, 2)
        end
        byKey[key] = item
        table.insert(order, item)
    end

    function catalog:get(key: string): any
        local item = byKey[key]
        if item == nil then
            error("Catalog missing key: " .. tostring(key), 2)
        end
        return item
    end

    function catalog:tryGet(key: string): any?
        if typeof(key) ~= "string" then
            return nil
        end
        return byKey[key]
    end

    function catalog:ordered(): { any }
        return order
    end

    return catalog
end

return { new = new }

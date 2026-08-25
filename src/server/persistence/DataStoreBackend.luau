--[[
    DataStoreBackend.luau (Bridge — implementacja DataStore)
]]

local DataStoreBackend = {}
DataStoreBackend.__index = DataStoreBackend

function DataStoreBackend.new(store: GlobalDataStore)
    return setmetatable({ store = store }, DataStoreBackend)
end

function DataStoreBackend:load(key: string): any?
    local ok, saved = pcall(function()
        return self.store:GetAsync(key)
    end)
    if ok then
        return saved
    end
    warn("[DataStoreBackend] load failed: " .. tostring(saved))
    return nil
end

function DataStoreBackend:save(key: string, payload: any)
    pcall(function()
        self.store:SetAsync(key, payload)
    end)
end

return DataStoreBackend

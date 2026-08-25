--[[
    SessionBackend.luau (Bridge — implementacja pamięci sesji)
]]

local SessionBackend = {}

function SessionBackend.load(_self, _key: string): any?
    return nil
end

function SessionBackend.save(_self, _key: string, _payload: any)
end

return SessionBackend

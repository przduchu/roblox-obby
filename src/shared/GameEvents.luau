--[[
    GameEvents.luau (Observer Pattern)
    Zdecentralizowana szyna zdarzeń powiadamiająca moduły serwera i klienta.
]]

local GameEvents = {}
local listeners = {}

function GameEvents.on(eventName: string, callback: (...any) -> ())
    if not listeners[eventName] then
        listeners[eventName] = {}
    end
    table.insert(listeners[eventName], callback)
end

function GameEvents.emit(eventName: string, ...: any)
    if listeners[eventName] then
        for _, cb in ipairs(listeners[eventName]) do
            task.spawn(cb, ...)
        end
    end
end

return GameEvents

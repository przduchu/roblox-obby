--[[
    GameEvents.luau (Observer)
    Szyna zdarzeń w obrębie jednego VM (serwer albo klient — osobne instancje).
]]

export type EventName = "DifficultyChanged" | "ThemeChanged" | "PurchaseSuccess" | "PurchaseFailed"

local GameEvents = {}
local listeners: { [string]: { (...any) -> () } } = {}

function GameEvents.on(eventName: string, callback: (...any) -> ())
    if not listeners[eventName] then
        listeners[eventName] = {}
    end
    table.insert(listeners[eventName], callback)
end

function GameEvents.emit(eventName: string, ...: any)
    local bucket = listeners[eventName]
    if not bucket then
        return
    end
    for _, callback in ipairs(bucket) do
        task.spawn(callback, ...)
    end
end

return GameEvents

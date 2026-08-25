--[[
    StudioDiagnostic.luau
    Osobny produkt diagnostyczny — Bootstrap woła go tylko w Studio (składanie środowiska).
]]

local Workspace = game:GetService("Workspace")

local StudioDiagnostic = {}

function StudioDiagnostic.run()
    task.defer(function()
        task.wait(1)
        local reportValue = Workspace:FindFirstChild("LobbyDiagnosticReport")
        if not reportValue then
            reportValue = Instance.new("StringValue")
            reportValue.Name = "LobbyDiagnosticReport"
            reportValue.Parent = Workspace
        end

        local obbyFolder = Workspace:FindFirstChild("DynamicObbyTrack")
        if not obbyFolder then
            reportValue.Value = "FAIL: brak DynamicObbyTrack"
            return
        end

        local firstStage = nil
        local lastStage = nil
        for _, desc in ipairs(obbyFolder:GetDescendants()) do
            if desc:IsA("BasePart") then
                local stageNum = tonumber(string.match(desc.Name, "^ObbyStage_(%d+)"))
                if stageNum then
                    if not firstStage or stageNum < firstStage.n then
                        firstStage = { n = stageNum, part = desc }
                    end
                    if not lastStage or stageNum > lastStage.n then
                        lastStage = { n = stageNum, part = desc }
                    end
                end
            end
        end

        if firstStage and lastStage then
            local isForward = lastStage.part.Position.Z <= firstStage.part.Position.Z + 20
            reportValue.Value = isForward and "OK: tor z lobby w stronę -Z / spiral" or "WARN: kierunek toru nietypowy"
        else
            reportValue.Value = "FAIL: brak platform ObbyStage_*"
        end
    end)
end

return StudioDiagnostic

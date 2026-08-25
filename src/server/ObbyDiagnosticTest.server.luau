--[[
    ObbyDiagnosticTest.server.luau
    Automatyczny test weryfikacyjny kierunku generowania toru Obby W PRZÓD (ujemny Z).
]]

local Workspace = game:GetService("Workspace")

local function runDiagnostic()
    print("==================================================")
    print("🧪 RUNNING FORWARD DIRECTION DIAGNOSTIC TEST...")

    local reportValue = Workspace:FindFirstChild("LobbyDiagnosticReport")
    if not reportValue then
        reportValue = Instance.new("StringValue")
        reportValue.Name = "LobbyDiagnosticReport"
        reportValue.Parent = Workspace
    end

    local obbyFolder = Workspace:FindFirstChild("DynamicObbyTrack")
    if not obbyFolder then
        local msg = "❌ TEST FAILED: Workspace.DynamicObbyTrack folder missing!"
        warn(msg)
        reportValue.Value = msg
        return
    end

    local children = obbyFolder:GetChildren()
    print(string.format("📁 DynamicObbyTrack contains %d active track models.", #children))

    if #children == 0 then
        local msg = "❌ TEST FAILED: DynamicObbyTrack is EMPTY!"
        warn(msg)
        reportValue.Value = msg
        return
    end

    local activeTrack = children[1]
    print(string.format("🟢 Active Track Model Name: %s", activeTrack.Name))

    local stages = activeTrack:GetChildren()
    print(string.format("🧱 Track Part Count: %d parts generated.", #stages))

    local firstStage = activeTrack:FindFirstChild("ObbyStage_1")
    local lastStage = activeTrack:FindFirstChild("ObbyStage_" .. (#stages - 3)) -- Ostatni podest przed metą

    if firstStage and lastStage then
        local isForward = (lastStage.Position.Z < firstStage.Position.Z)
        local details = string.format("📍 Stage 1 Pos: %s | Last Stage Pos: %s | Forward Check: %s",
            tostring(firstStage.Position),
            tostring(lastStage.Position),
            tostring(isForward)
        )
        print(details)
        if isForward then
            local successMsg = "✅ FORWARD TEST PASSED: OBBY TRACK EXTENDS FORWARD INTO NEGATIVE Z! " .. details
            print(successMsg)
            reportValue.Value = successMsg
        else
            local failMsg = "❌ TEST FAILED: Track extends backwards into positive Z!"
            warn(failMsg)
            reportValue.Value = failMsg
        end
    else
        local msg = "❌ TEST FAILED: Stages not found!"
        warn(msg)
        reportValue.Value = msg
    end

    print("==================================================")
end

task.spawn(function()
    task.wait(1.0)
    runDiagnostic()
end)

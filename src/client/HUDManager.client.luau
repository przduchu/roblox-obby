--[[
    HUDManager.client.luau
    Ikony trudności (wspólny CurrentDifficulty) i motywu. Cash + kupony.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "CleanIconHUD"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local iconBar = Instance.new("Frame")
iconBar.Name = "IconBar"
iconBar.Size = UDim2.new(0, 220, 0, 80)
iconBar.Position = UDim2.new(1, -235, 0, 15)
iconBar.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
iconBar.BackgroundTransparency = 0.25
iconBar.BorderSizePixel = 0
iconBar.Parent = screenGui

local cornerBar = Instance.new("UICorner")
cornerBar.CornerRadius = UDim.new(0, 16)
cornerBar.Parent = iconBar

local strokeBar = Instance.new("UIStroke")
strokeBar.Color = Color3.fromRGB(255, 255, 255)
strokeBar.Thickness = 2.5
strokeBar.Parent = iconBar

local diffIconFrame = Instance.new("Frame")
diffIconFrame.Name = "DiffIcon"
diffIconFrame.Size = UDim2.new(0, 56, 0, 56)
diffIconFrame.Position = UDim2.new(0, 16, 0.5, -28)
diffIconFrame.BackgroundColor3 = GameConfig.Difficulties.Easy.IconColor
diffIconFrame.BorderSizePixel = 0
diffIconFrame.Parent = iconBar

local diffCorner = Instance.new("UICorner")
diffCorner.CornerRadius = UDim.new(1, 0)
diffCorner.Parent = diffIconFrame

local diffStroke = Instance.new("UIStroke")
diffStroke.Color = Color3.fromRGB(255, 255, 255)
diffStroke.Thickness = 2
diffStroke.Parent = diffIconFrame

local themeIconFrame = Instance.new("Frame")
themeIconFrame.Name = "ThemeIcon"
themeIconFrame.Size = UDim2.new(0, 56, 0, 56)
themeIconFrame.Position = UDim2.new(0, 88, 0.5, -28)
themeIconFrame.BackgroundColor3 = GameConfig.Themes.Spark.IconColor
themeIconFrame.BorderSizePixel = 0
themeIconFrame.Parent = iconBar

local themeCorner = Instance.new("UICorner")
themeCorner.CornerRadius = UDim.new(1, 0)
themeCorner.Parent = themeIconFrame

local themeIconText = Instance.new("TextLabel")
themeIconText.Size = UDim2.new(1, 0, 1, 0)
themeIconText.BackgroundTransparency = 1
themeIconText.Text = GameConfig.Themes.Spark.Icon
themeIconText.TextScaled = true
themeIconText.Parent = themeIconFrame

local statsFrame = Instance.new("Frame")
statsFrame.Name = "StatsFrame"
statsFrame.Size = UDim2.new(0, 260, 0, 45)
statsFrame.Position = UDim2.new(0, 15, 0, 15)
statsFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
statsFrame.BackgroundTransparency = 0.25
statsFrame.BorderSizePixel = 0
statsFrame.Parent = screenGui

local statsCorner = Instance.new("UICorner")
statsCorner.CornerRadius = UDim.new(0, 12)
statsCorner.Parent = statsFrame

local statsLabel = Instance.new("TextLabel")
statsLabel.Size = UDim2.new(1, -10, 1, 0)
statsLabel.Position = UDim2.new(0, 5, 0, 0)
statsLabel.BackgroundTransparency = 1
statsLabel.Text = "💵 $0  |  🎟️ 0"
statsLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
statsLabel.Font = Enum.Font.FredokaOne
statsLabel.TextSize = 18
statsLabel.Parent = statsFrame

local dashBtn = Instance.new("TextButton")
dashBtn.Name = "DashButton"
dashBtn.Size = UDim2.new(0, 170, 0, 55)
dashBtn.Position = UDim2.new(1, -185, 1, -75)
dashBtn.BackgroundColor3 = GameConfig.Colors.SparkYellow
dashBtn.BorderSizePixel = 0
dashBtn.Text = "⚡ DASH [E]"
dashBtn.TextColor3 = Color3.fromRGB(15, 15, 25)
dashBtn.Font = Enum.Font.FredokaOne
dashBtn.TextSize = 20
dashBtn.Parent = screenGui

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 14)
btnCorner.Parent = dashBtn

local victoryFrame = Instance.new("Frame")
victoryFrame.Name = "VictoryBanner"
victoryFrame.Size = UDim2.new(0, 550, 0, 130)
victoryFrame.Position = UDim2.new(0.5, -275, -0.4, 0)
victoryFrame.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
victoryFrame.BorderSizePixel = 0
victoryFrame.Parent = screenGui

local victoryCorner = Instance.new("UICorner")
victoryCorner.CornerRadius = UDim.new(0, 18)
victoryCorner.Parent = victoryFrame

local victoryText = Instance.new("TextLabel")
victoryText.Size = UDim2.new(1, -20, 1, -10)
victoryText.Position = UDim2.new(0, 10, 0, 5)
victoryText.BackgroundTransparency = 1
victoryText.Text = "🏆 META!\n🎟️ KUPONY NA ZJEŻDŻALNIĘ"
victoryText.TextColor3 = Color3.fromRGB(20, 20, 30)
victoryText.Font = Enum.Font.FredokaOne
victoryText.TextScaled = true
victoryText.Parent = victoryFrame

player:GetAttributeChangedSignal("WonTrophy"):Connect(function()
    if player:GetAttribute("WonTrophy") then
        victoryFrame:TweenPosition(UDim2.new(0.5, -275, 0.35, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Bounce, 0.8, true)
        task.delay(7, function()
            victoryFrame:TweenPosition(UDim2.new(0.5, -275, -0.4, 0), Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.5, true)
        end)
    end
end)

local function updateIcons()
    local themeKey = player:GetAttribute("SelectedTheme") or GameConfig.DefaultTheme
    local diffKey = ReplicatedStorage:GetAttribute("CurrentDifficulty") or GameConfig.DefaultDifficulty
    local diffData = GameConfig.Difficulties[diffKey] or GameConfig.Difficulties.Easy
    local themeData = GameConfig.Themes[themeKey] or GameConfig.Themes.Spark
    diffIconFrame.BackgroundColor3 = diffData.IconColor
    themeIconFrame.BackgroundColor3 = themeData.IconColor
    themeIconText.Text = themeData.Icon
end

player:GetAttributeChangedSignal("SelectedTheme"):Connect(updateIcons)
ReplicatedStorage:GetAttributeChangedSignal("CurrentDifficulty"):Connect(updateIcons)
updateIcons()

local function updateStats()
    local leaderstats = player:FindFirstChild("leaderstats")
    if not leaderstats then
        return
    end
    local cash = leaderstats:FindFirstChild("Cash")
    local tickets = leaderstats:FindFirstChild("WaterSlideTickets")
    statsLabel.Text = string.format("💵 $%d  |  🎟️ %d", cash and cash.Value or 0, tickets and tickets.Value or 0)
end

task.spawn(function()
    local leaderstats = player:WaitForChild("leaderstats", 10)
    if leaderstats then
        for _, value in ipairs(leaderstats:GetChildren()) do
            if value:IsA("IntValue") then
                value.Changed:Connect(updateStats)
            end
        end
        leaderstats.ChildAdded:Connect(function(child)
            if child:IsA("IntValue") then
                child.Changed:Connect(updateStats)
                updateStats()
            end
        end)
        updateStats()
    end
end)

dashBtn.MouseButton1Click:Connect(function()
    local vim = game:GetService("VirtualInputManager")
    vim:SendKeyEvent(true, Enum.KeyCode.E, false, game)
    vim:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end)

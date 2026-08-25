--[[
    HUD.luau
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local GameConfig = require(Shared:WaitForChild("GameConfig"))
local DifficultyCatalog = require(Shared:WaitForChild("DifficultyCatalog"))
local ThemeCatalog = require(Shared:WaitForChild("ThemeCatalog"))

local HUD = {}

function HUD.start()
    local player = Players.LocalPlayer
    local playerGui = player:WaitForChild("PlayerGui")
    local defaultTheme = ThemeCatalog:get(GameConfig.DefaultTheme)
    local defaultDiff = DifficultyCatalog:get(GameConfig.DefaultDifficulty)

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "CleanIconHUD"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui

    local iconBar = Instance.new("Frame")
    iconBar.Size = UDim2.new(0, 220, 0, 80)
    iconBar.Position = UDim2.new(1, -235, 0, 15)
    iconBar.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    iconBar.BackgroundTransparency = 0.25
    iconBar.BorderSizePixel = 0
    iconBar.Parent = screenGui
    Instance.new("UICorner", iconBar).CornerRadius = UDim.new(0, 16)

    local diffIconFrame = Instance.new("Frame")
    diffIconFrame.Size = UDim2.new(0, 56, 0, 56)
    diffIconFrame.Position = UDim2.new(0, 16, 0.5, -28)
    diffIconFrame.BackgroundColor3 = defaultDiff.iconColor
    diffIconFrame.BorderSizePixel = 0
    diffIconFrame.Parent = iconBar
    Instance.new("UICorner", diffIconFrame).CornerRadius = UDim.new(1, 0)

    local themeIconFrame = Instance.new("Frame")
    themeIconFrame.Size = UDim2.new(0, 56, 0, 56)
    themeIconFrame.Position = UDim2.new(0, 88, 0.5, -28)
    themeIconFrame.BackgroundColor3 = defaultTheme.iconColor
    themeIconFrame.BorderSizePixel = 0
    themeIconFrame.Parent = iconBar
    Instance.new("UICorner", themeIconFrame).CornerRadius = UDim.new(1, 0)

    local themeIconText = Instance.new("TextLabel")
    themeIconText.Size = UDim2.new(1, 0, 1, 0)
    themeIconText.BackgroundTransparency = 1
    themeIconText.Text = defaultTheme.icon
    themeIconText.TextScaled = true
    themeIconText.ZIndex = 1
    themeIconText.Parent = themeIconFrame

    local themeIconImage = Instance.new("ImageLabel")
    themeIconImage.Size = UDim2.new(1, -4, 1, -4)
    themeIconImage.Position = UDim2.new(0, 2, 0, 2)
    themeIconImage.BackgroundTransparency = 1
    themeIconImage.Image = defaultTheme.screenImage
    themeIconImage.ScaleType = Enum.ScaleType.Fit
    themeIconImage.ZIndex = 2
    themeIconImage.Parent = themeIconFrame
    Instance.new("UICorner", themeIconImage).CornerRadius = UDim.new(1, 0)

    local statsFrame = Instance.new("Frame")
    statsFrame.Size = UDim2.new(0, 260, 0, 45)
    statsFrame.Position = UDim2.new(0, 15, 0, 15)
    statsFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    statsFrame.BackgroundTransparency = 0.25
    statsFrame.BorderSizePixel = 0
    statsFrame.Parent = screenGui
    Instance.new("UICorner", statsFrame).CornerRadius = UDim.new(0, 12)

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
    dashBtn.Size = UDim2.new(0, 170, 0, 55)
    dashBtn.Position = UDim2.new(1, -185, 1, -75)
    dashBtn.BackgroundColor3 = GameConfig.Colors.SparkYellow
    dashBtn.BorderSizePixel = 0
    dashBtn.Text = "⚡ DASH [E]"
    dashBtn.TextColor3 = Color3.fromRGB(15, 15, 25)
    dashBtn.Font = Enum.Font.FredokaOne
    dashBtn.TextSize = 20
    dashBtn.Parent = screenGui
    Instance.new("UICorner", dashBtn).CornerRadius = UDim.new(0, 14)

    local function updateIcons()
        local theme = ThemeCatalog:tryGet(player:GetAttribute("SelectedTheme") :: any)
            or ThemeCatalog:get(GameConfig.DefaultTheme)
        local diff = DifficultyCatalog:tryGet(ReplicatedStorage:GetAttribute("CurrentDifficulty") :: any)
            or DifficultyCatalog:get(GameConfig.DefaultDifficulty)
        diffIconFrame.BackgroundColor3 = diff.iconColor
        themeIconFrame.BackgroundColor3 = theme.iconColor
        themeIconText.Text = theme.icon
        themeIconImage.Image = theme.screenImage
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
end

return HUD

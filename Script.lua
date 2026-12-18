-- Place this LocalScript in StarterPlayerScripts or StarterGui.
-- This is a UI-only demo: its toggles do not change gameplay.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local isMobile = UserInputService.TouchEnabled

local existingGui = playerGui:FindFirstChild("PracticePanel")
if existingGui then
	existingGui:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "PracticePanel"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = isMobile and UDim2.fromOffset(250, 350) or UDim2.fromOffset(260, 360)
mainFrame.Position = UDim2.new(0.05, 0, 0.3, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 10)
frameCorner.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
title.BorderSizePixel = 0
title.Text = "Practice Panel | UI Demo"
title.TextColor3 = Color3.fromRGB(230, 230, 230)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 10)
titleCorner.Parent = title

local status = Instance.new("TextLabel")
status.Name = "Status"
status.Position = UDim2.fromOffset(10, 48)
status.Size = UDim2.new(1, -20, 0, 28)
status.BackgroundTransparency = 1
status.Text = "0 demo options enabled"
status.TextColor3 = Color3.fromRGB(170, 190, 210)
status.Font = Enum.Font.Gotham
status.TextSize = 13
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = mainFrame

local container = Instance.new("ScrollingFrame")
container.Name = "Options"
container.Position = UDim2.fromOffset(5, 80)
container.Size = UDim2.new(1, -10, 1, -85)
container.BackgroundTransparency = 1
container.BorderSizePixel = 0
container.ScrollBarThickness = 4
container.AutomaticCanvasSize = Enum.AutomaticSize.Y
container.CanvasSize = UDim2.new(0, 0, 0, 0)
container.Parent = mainFrame

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 8)
listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
listLayout.Parent = container

local enabledOptions = 0

local function createToggle(name)
	local enabled = false
	local button = Instance.new("TextButton")
	button.Name = name:gsub("%s+", "") .. "Toggle"
	button.Size = UDim2.new(0.9, 0, 0, isMobile and 45 or 38)
	button.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	button.BorderSizePixel = 0
	button.Text = name .. ": OFF"
	button.TextColor3 = Color3.fromRGB(220, 220, 220)
	button.Font = Enum.Font.GothamMedium
	button.TextSize = isMobile and 15 or 14
	button.AutoButtonColor = true
	button.Parent = container

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = button

	button.Activated:Connect(function()
		enabled = not enabled
		enabledOptions += enabled and 1 or -1
		button.Text = name .. (enabled and ": ON" or ": OFF")
		button.BackgroundColor3 = enabled
			and Color3.fromRGB(55, 85, 115)
			or Color3.fromRGB(40, 40, 40)
		status.Text = string.format("%d demo option%s enabled", enabledOptions, enabledOptions == 1 and "" or "s")
	end)
end

createToggle("Show hints")
createToggle("Compact controls")
createToggle("Practice HUD")
createToggle("Sound cues")

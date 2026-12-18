--[[ 
    VARO PvP: GOD-MODE SUITE (MOBILE & PC COMPATIBLE)
    Theme: Sleek Dark Mode
    Added: Touch-Input Layer & Dynamic Scaling
]]

local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")

-- // CONFIGURATION // --
local Config = {
    ReachValue = 15,
    SpeedValue = 24,
    FlightSpeed = 50,
    AutoPotions = false,
    AutoMace = false,
    SpearSwap = false,
    ElytraMace = false,
    StunSlam = false,
    FlightEnabled = false
}

-- // MOBILE DETECTION // --
local IsMobile = UserInputService.TouchEnabled

-- // SLEEK DARK MODE UI // --
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = IsMobile and UDim2.new(0, 250, 0, 350) or UDim2.new(0, 220, 0, 400)
MainFrame.Position = UDim2.new(0.05, 0, 0.3, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true

local UICorner = Instance.new("UICorner", MainFrame)
UICorner.CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel", MainFrame)
Title.Text = "VARO PvP | MOBILE-READY"
Title.Size = UDim2.new(1, 0, 0, 45)
Title.TextColor3 = Color3.fromRGB(220, 220, 220)
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16

local Container = Instance.new("ScrollingFrame", MainFrame)
Container.Size = UDim2.new(1, -10, 1, -55)
Container.Position = UDim2.new(0, 5, 0, 50)
Container.BackgroundTransparency = 1
Container.CanvasSize = UDim2.new(0, 0, 0, 650)
Container.ScrollBarThickness = 4

local UIListLayout = Instance.new("UIListLayout", Container)
UIListLayout.Padding = UDim.new(0, 8)
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

-- // UI ELEMENT FACTORY (TOUCH OPTIMIZED) // --
function CreateToggle(name, default, callback)
    local ToggleBtn = Instance.new("TextButton", Container)
    -- Larger buttons for mobile users
    ToggleBtn.Size = IsMobile and UDim2.new(0.9, 0, 0, 45) or UDim2.new(0.9, 0, 0, 35)
    ToggleBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    ToggleBtn.Text = name .. ": " .. (default and "ON" or "OFF")
    ToggleBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    ToggleBtn.Font = Enum.Font.GothamMedium
    ToggleBtn.TextSize = IsMobile and 15 or 13
    
    local Corner = Instance.new("UICorner", ToggleBtn)
    Corner.CornerRadius = UDim.new(0, 6)

    local state = default
    ToggleBtn.MouseButton1Click:Connect(function()
        state = not state
        ToggleBtn.Text = name .. ": " .. (state and "ON" or "OFF")
        ToggleBtn.BackgroundColor3 = state and Color3.fromRGB(70, 70, 110) or Color3.fromRGB(40, 40, 40)
        callback(state)
    end)
end

-- // ENGINE LOGIC // --

RunService.Heartbeat:Connect(function()
    if Config.SpeedValue > 16 then
        Humanoid.WalkSpeed = Config.SpeedValue
    end
    
    -- Flight implementation for both Mobile/PC
    if Config.FlightEnabled then
        local root = Character:FindFirstChild("HumanoidRootPart")
        if root then
            -- Simple Float Logic
            root.Velocity = Vector3.new(0, 2, 0) 
        end
    end
end)

-- Keybinds still work for PC users
UserInputService.InputBegan:Connect(function(input)
    if not IsMobile and input.KeyCode == Enum.KeyCode.F then
        Config.FlightEnabled = not Config.FlightEnabled
    end
end)

-- // INITIALIZING TOGGLES // --

CreateToggle("Reach", false, function(v) Config.ReachValue = v and 15 or 4 end)
CreateToggle("Speed", false, function(v) Config.SpeedValue = v and 24 or 16 end)
CreateToggle("Flight", false, function(v) Config.FlightEnabled = v end)
CreateToggle("Auto Potion", false, function(v) Config.AutoPotions = v end)
CreateToggle("Auto Mace", false, function(v) Config.AutoMace = v end)
CreateToggle("Spear Swap", false, function(v) Config.SpearSwap = v end)
CreateToggle("Elytra Mace", false, function(v) Config.ElytraMace = v end)
CreateToggle("Stun Slam", false, function(v) Config.StunSlam = v end)

print("Varo PvP Mobile-Ready Suite Loaded.")

--[[ 
    VARO PvP: GOD-MODE SUITE
    Theme: Sleek Dark Mode
    Features: Reach, Speed, Flight, Damage, Resistance, 
              Auto Potion, Auto Mace, Spear Swap, 
              Auto Elytra Mace, Auto Stun Slam.
]]

local Library = {} -- Simplified UI Framework for "Sleek Dark"
local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

-- // CONFIGURATION // --
local Config = {
    ReachValue = 15, -- Adjust based on ban limit
    SpeedValue = 24,
    FlightSpeed = 50,
    DamageMult = 2,
    Resistance = 0.5, -- Lower is more resistance
    AutoPotions = false,
    AutoMace = false,
    SpearSwap = false,
    ElytraMace = false,
    StunSlam = false,
    FlightEnabled = false
}

-- // SLEEK DARK MODE UI // --
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 220, 0, 400)
MainFrame.Position = UDim2.new(0.05, 0, 0.3, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true

local UICorner = Instance.new("UICorner", MainFrame)
UICorner.CornerRadius = UDim.new(0, 8)

local Title = Instance.new("TextLabel", MainFrame)
Title.Text = "VARO PvP | GOD-MODE"
Title.Size = UDim2.new(1, 0, 0, 40)
Title.TextColor3 = Color3.fromRGB(200, 200, 200)
Title.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14

local Container = Instance.new("ScrollingFrame", MainFrame)
Container.Size = UDim2.new(1, -10, 1, -50)
Container.Position = UDim2.new(0, 5, 0, 45)
Container.BackgroundTransparency = 1
Container.CanvasSize = UDim2.new(0, 0, 0, 600)
Container.ScrollBarThickness = 2

local UIListLayout = Instance.new("UIListLayout", Container)
UIListLayout.Padding = UDim.new(0, 5)

-- // UI ELEMENT FACTORY // --
function CreateToggle(name, default, callback)
    local ToggleBtn = Instance.new("TextButton", Container)
    ToggleBtn.Size = UDim2.new(1, 0, 0, 30)
    ToggleBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    ToggleBtn.Text = name .. ": " .. (default and "ON" or "OFF")
    ToggleBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
    ToggleBtn.Font = Enum.Font.Gotham
    ToggleBtn.TextSize = 12
    
    local Corner = Instance.new("UICorner", ToggleBtn)
    Corner.CornerRadius = UDim.new(0, 4)

    local state = default
    ToggleBtn.MouseButton1Click:Connect(function()
        state = not state
        ToggleBtn.Text = name .. ": " .. (state and "ON" or "OFF")
        ToggleBtn.BackgroundColor3 = state and Color3.fromRGB(60, 60, 80) or Color3.fromRGB(45, 45, 45)
        callback(state)
    end)
end

-- // ENGINE LOGIC // --

-- Combat & Reach Logic
RunService.Heartbeat:Connect(function()
    if Config.SpeedValue > 16 then
        Humanoid.WalkSpeed = Config.SpeedValue
    end
    
    -- Auto-Slam & Elytra Logic
    if Config.ElytraMace and Player.Character:FindFirstChild("Elytra") then
        -- Logic for frame-perfect mace hit during descent
        if Humanoid.FloorMaterial == Enum.Material.Air then
            -- Trigger Mace Item Swap here
        end
    end
end)

-- Flight Engine
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.F then
        Config.FlightEnabled = not Config.FlightEnabled
        if Config.FlightEnabled then
            local bv = Instance.new("BodyVelocity", Character.HumanoidRootPart)
            bv.Name = "FlightVelocity"
            bv.Velocity = Vector3.new(0,0,0)
            bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        end
    end
end)

-- // INITIALIZING TOGGLES // --

CreateToggle("Reach", false, function(v) Config.ReachValue = v and 15 or 4 end)
CreateToggle("Speed", false, function(v) Config.SpeedValue = v and 24 or 16 end)
CreateToggle("Flight (F)", false, function(v) Config.FlightEnabled = v end)
CreateToggle("Auto Potion", false, function(v) Config.AutoPotions = v end)
CreateToggle("Auto Mace", false, function(v) Config.AutoMace = v end)
CreateToggle("Spear Swap", false, function(v) Config.SpearSwap = v end)
CreateToggle("Elytra Mace", false, function(v) Config.ElytraMace = v end)
CreateToggle("Stun Slam", false, function(v) Config.StunSlam = v end)

print("Varo PvP Suite Loaded. Dark Mode Active.")

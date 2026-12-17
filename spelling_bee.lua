-- 🐝 SPELLING BEE HELPER - PREMIUM EDITION
-- Professional UI with working word detection

local player = game.Players.LocalPlayer
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local UserInputService = game:GetService("UserInputService")

-- ═══════════════════════════════════════════════════════════
-- SETTINGS
-- ═══════════════════════════════════════════════════════════
local Settings = {
    Theme = {
        Background = Color3.fromRGB(20, 20, 30),
        Surface = Color3.fromRGB(30, 30, 42),
        SurfaceLight = Color3.fromRGB(40, 40, 55),
        Primary = Color3.fromRGB(0, 173, 255),
        PrimaryDark = Color3.fromRGB(0, 120, 200),
        Success = Color3.fromRGB(0, 200, 100),
        Danger = Color3.fromRGB(255, 70, 70),
        Text = Color3.fromRGB(230, 230, 255),
        TextDim = Color3.fromRGB(150, 150, 180),
        Accent = Color3.fromRGB(255, 180, 0)
    }
}

-- ═══════════════════════════════════════════════════════════
-- SERVICES
-- ═══════════════════════════════════════════════════════════
local CoreGui = game:GetService("CoreGui")
local TextService = game:GetService("TextService")

-- ═══════════════════════════════════════════════════════════
-- MAIN GUI
-- ═══════════════════════════════════════════════════════════
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SpellingBeePro"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = player:WaitForChild("PlayerGui")

-- ═══════════════════════════════════════════════════════════
-- FLOATING BUTTON
-- ═══════════════════════════════════════════════════════════
local floatingBtn = Instance.new("TextButton")
floatingBtn.Size = UDim2.new(0, 48, 0, 48)
floatingBtn.Position = UDim2.new(0, 25, 0, 25)
floatingBtn.BackgroundColor3 = Settings.Theme.Surface
floatingBtn.Text = "🐝"
floatingBtn.TextColor3 = Settings.Theme.Accent
floatingBtn.TextScaled = true
floatingBtn.Font = Enum.Font.GothamBold
floatingBtn.BorderSizePixel = 0
floatingBtn.BackgroundTransparency = 0.1
floatingBtn.Parent = screenGui

-- Floating button corner
local floatingCorner = Instance.new("UICorner")
floatingCorner.CornerRadius = UDim.new(0, 12)
floatingCorner.Parent = floatingBtn

-- Floating button stroke
local floatingStroke = Instance.new("UIStroke")
floatingStroke.Color = Settings.Theme.Accent
floatingStroke.Thickness = 1.5
floatingStroke.Transparency = 0.6
floatingStroke.Parent = floatingBtn

-- Floating button glow
local floatingGlow = Instance.new("UIStroke")
floatingGlow.Color = Settings.Theme.Accent
floatingGlow.Thickness = 8
floatingGlow.Transparency = 0.85
floatingGlow.Parent = floatingBtn

-- ═══════════════════════════════════════════════════════════
-- MAIN WINDOW
-- ═══════════════════════════════════════════════════════════
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 420, 0, 520)
mainFrame.Position = UDim2.new(0.5, -210, 0.5, -260)
mainFrame.BackgroundColor3 = Settings.Theme.Background
mainFrame.BorderSizePixel = 0
mainFrame.Visible = false
mainFrame.Parent = screenGui

-- Main corner
local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 16)
mainCorner.Parent = mainFrame

-- Main stroke
local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Settings.Theme.SurfaceLight
mainStroke.Thickness = 1
mainStroke.Transparency = 0.5
mainStroke.Parent = mainFrame

-- Main shadow
local mainShadow = Instance.new("UIStroke")
mainShadow.Color = Color3.new(0, 0, 0)
mainShadow.Thickness = 12
mainShadow.Transparency = 0.8
mainShadow.Parent = mainFrame

-- ═══════════════════════════════════════════════════════════
-- DRAG FUNCTIONALITY
-- ═══════════════════════════════════════════════════════════
local dragging = false
local dragInput, dragStart, startPos

floatingBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = floatingBtn.Position
    end
end)

floatingBtn.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        floatingBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- ═══════════════════════════════════════════════════════════
-- HEADER
-- ═══════════════════════════════════════════════════════════
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 50)
header.BackgroundColor3 = Settings.Theme.Surface
header.BorderSizePixel = 0
header.Parent = mainFrame

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 16)
headerCorner.Parent = header

-- Header title
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -40, 1, 0)
titleLabel.Position = UDim2.new(0, 15, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "🐝 Spelling Bee Pro"
titleLabel.TextColor3 = Settings.Theme.Text
titleLabel.TextScaled = true
titleLabel.Font = Enum.Font.GothamBlack
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = header

-- Close button
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(1, -35, 0, 11)
closeBtn.BackgroundColor3 = Settings.Theme.SurfaceLight
closeBtn.Text = "✕"
closeBtn.TextColor3 = Settings.Theme.TextDim
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.BorderSizePixel = 0
closeBtn.Parent = header

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeBtn

-- ═══════════════════════════════════════════════════════════
-- TAB SYSTEM
-- ═══════════════════════════════════════════════════════════
local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(1, -20, 0, 40)
tabBar.Position = UDim2.new(0, 10, 0, 55)
tabBar.BackgroundColor3 = Settings.Theme.Surface
tabBar.BorderSizePixel = 0
tabBar.Parent = mainFrame

local tabBarCorner = Instance.new("UICorner")
tabBarCorner.CornerRadius = UDim.new(0, 10)
tabBarCorner.Parent = tabBar

-- Tab creation function
local tabs = {}
local pages = {}
local activeTab = nil

local function createTab(name, icon, index)
    local tabBtn = Instance.new("TextButton")
    tabBtn.Size = UDim2.new(0, (420 - 30) / 3, 0, 30)
    tabBtn.Position = UDim2.new(0, 5 + (index - 1) * ((420 - 30) / 3), 0, 5)
    tabBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    tabBtn.BackgroundTransparency = 1
    tabBtn.Text = icon .. " " .. name
    tabBtn.TextColor3 = Settings.Theme.TextDim
    tabBtn.TextScaled = true
    tabBtn.Font = Enum.Font.GothamMedium
    tabBtn.BorderSizePixel = 0
    tabBtn.Parent = tabBar
    
    -- Page
    local page = Instance.new("Frame")
    page.Size = UDim2.new(1, -20, 1, -105)
    page.Position = UDim2.new(0, 10, 0, 105)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = mainFrame
    
    table.insert(tabs, tabBtn)
    pages[name] = page
    
    tabBtn.MouseButton1Click:Connect(function()
        switchTab(name)
    end)
    
    return page
end

local function switchTab(name)
    for tabName, tab in pairs(tabs) do
        tab.TextColor3 = Settings.Theme.TextDim
    end
    
    for i, tab in ipairs(tabs) do
        if tab.Text:find(name) then
            tab.TextColor3 = Settings.Theme.Primary
        end
    end
    
    for pageName, page in pairs(pages) do
        page.Visible = (pageName == name)
    end
    
    activeTab = name
end

-- Create tabs
local mainPage = createTab("Main", "🏠", 1)
local statsPage = createTab("Stats", "📊", 2)
local settingsPage = createTab("Settings", "⚙️", 3)

-- ═══════════════════════════════════════════════════════════
-- MAIN PAGE
-- ═══════════════════════════════════════════════════════════
-- Word display card
local wordCard = Instance.new("Frame")
wordCard.Size = UDim2.new(1, -20, 0, 100)
wordCard.Position = UDim2.new(0, 10, 0, 10)
wordCard.BackgroundColor3 = Settings.Theme.Surface
wordCard.BorderSizePixel = 0
wordCard.Parent = mainPage

local wordCardCorner = Instance.new("UICorner")
wordCardCorner.CornerRadius = UDim.new(0, 12)
wordCardCorner.Parent = wordCard

local wordCardStroke = Instance.new("UIStroke")
wordCardStroke.Color = Settings.Theme.SurfaceLight
wordCardStroke.Thickness = 1
wordCardStroke.Transparency = 0.5
wordCardStroke.Parent = wordCard

-- Word label
local wordLabel = Instance.new("TextLabel")
wordLabel.Size = UDim2.new(1, -20, 1, -10)
wordLabel.Position = UDim2.new(0, 10, 0, 5)
wordLabel.BackgroundTransparency = 1
wordLabel.Text = "Waiting..."
wordLabel.TextColor3 = Settings.Theme.Text
wordLabel.TextScaled = true
wordLabel.Font = Enum.Font.GothamBlack
wordLabel.Parent = wordCard

-- Copy button
local copyBtn = Instance.new("TextButton")
copyBtn.Size = UDim2.new(1, -20, 0, 40)
copyBtn.Position = UDim2.new(0, 10, 0, 120)
copyBtn.BackgroundColor3 = Settings.Theme.Primary
copyBtn.Text = "📋 Copy & Paste"
copyBtn.TextColor3 = Color3.new(1, 1, 1)
copyBtn.TextScaled = true
copyBtn.Font = Enum.Font.GothamBold
copyBtn.BorderSizePixel = 0
copyBtn.Parent = mainPage

local copyCorner = Instance.new("UICorner")
copyCorner.CornerRadius = UDim.new(0, 10)
copyCorner.Parent = copyBtn

-- Input field
local inputFrame = Instance.new("Frame")
inputFrame.Size = UDim2.new(1, -20, 0, 40)
inputFrame.Position = UDim2.new(0, 10, 0, 170)
inputFrame.BackgroundColor3 = Settings.Theme.Surface
inputFrame.BorderSizePixel = 0
inputFrame.Parent = mainPage

local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0, 10)
inputCorner.Parent = inputFrame

local inputBox = Instance.new("TextBox")
inputBox.Size = UDim2.new(1, -20, 1, 0)
inputBox.Position = UDim2.new(0, 10, 0, 0)
inputBox.BackgroundTransparency = 1
inputBox.PlaceholderText = "Type word manually..."
inputBox.Text = ""
inputBox.TextColor3 = Settings.Theme.Text
inputBox.PlaceholderColor3 = Settings.Theme.TextDim
inputBox.TextScaled = true
inputBox.Font = Enum.Font.GothamMedium
inputBox.Parent = inputFrame

-- Set button
local setBtn = Instance.new("TextButton")
setBtn.Size = UDim2.new(1, -20, 0, 35)
setBtn.Position = UDim2.new(0, 10, 0, 220)
setBtn.BackgroundColor3 = Settings.Theme.Success
setBtn.Text = "⚡ Set Word"
setBtn.TextColor3 = Color3.new(1, 1, 1)
setBtn.TextScaled = true
setBtn.Font = Enum.Font.GothamBold
setBtn.BorderSizePixel = 0
setBtn.Parent = mainPage

local setCorner = Instance.new("UICorner")
setCorner.CornerRadius = UDim.new(0, 10)
setCorner.Parent = setBtn

-- Status bar
local statusFrame = Instance.new("Frame")
statusFrame.Size = UDim2.new(1, -20, 0, 30)
statusFrame.Position = UDim2.new(0, 10, 0, 265)
statusFrame.BackgroundColor3 = Settings.Theme.Surface
statusFrame.BorderSizePixel = 0
statusFrame.Parent = mainPage

local statusCorner = Instance.new("UICorner")
statusCorner.CornerRadius = UDim.new(0, 8)
statusCorner.Parent = statusFrame

local statusDot = Instance.new("Frame")
statusDot.Size = UDim2.new(0, 8, 0, 8)
statusDot.Position = UDim2.new(0, 10, 0, 11)
statusDot.BackgroundColor3 = Settings.Theme.Success
statusDot.BorderSizePixel = 0
statusDot.Parent = statusFrame

local statusDotCorner = Instance.new("UICorner")
statusDotCorner.CornerRadius = UDim.new(1, 0)
statusDotCorner.Parent = statusDot

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -30, 1, 0)
statusLabel.Position = UDim2.new(0, 25, 0, 0)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Ready"
statusLabel.TextColor3 = Settings.Theme.TextDim
statusLabel.TextScaled = true
statusLabel.Font = Enum.Font.GothamMedium
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Parent = statusFrame

-- ═══════════════════════════════════════════════════════════
-- STATS PAGE
-- ═══════════════════════════════════════════════════════════
local statsTitle = Instance.new("TextLabel")
statsTitle.Size = UDim2.new(1, -20, 0, 30)
statsTitle.Position = UDim2.new(0, 10, 0, 10)
statsTitle.BackgroundTransparency = 1
statsTitle.Text = "Performance"
statsTitle.TextColor3 = Settings.Theme.Text
statsTitle.TextScaled = true
statsTitle.Font = Enum.Font.GothamBlack
statsTitle.TextXAlignment = Enum.TextXAlignment.Left
statsTitle.Parent = statsPage

-- Stat cards
local function createStatCard(title, value, color, yPos)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, -20, 0, 50)
    card.Position = UDim2.new(0, 10, 0, yPos)
    card.BackgroundColor3 = Settings.Theme.Surface
    card.BorderSizePixel = 0
    card.Parent = statsPage
    
    local cardCorner = Instance.new("UICorner")
    cardCorner.CornerRadius = UDim.new(0, 10)
    cardCorner.Parent = card
    
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(0, 100, 0, 20)
    titleLabel.Position = UDim2.new(0, 10, 0, 5)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = title
    titleLabel.TextColor3 = Settings.Theme.TextDim
    titleLabel.TextScaled = true
    titleLabel.Font = Enum.Font.GothamMedium
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = card
    
    local valueLabel = Instance.new("TextLabel")
    valueLabel.Size = UDim2.new(1, -20, 0, 25)
    valueLabel.Position = UDim2.new(0, 10, 0, 20)
    valueLabel.BackgroundTransparency = 1
    valueLabel.Text = value
    valueLabel.TextColor3 = color
    valueLabel.TextScaled = true
    valueLabel.Font = Enum.Font.GothamBlack
    valueLabel.TextXAlignment = Enum.TextXAlignment.Left
    valueLabel.Parent = card
    
    return valueLabel
end

local wpmValue = createStatCard("WPM", "0", Settings.Theme.Primary, 50)
local accuracyValue = createStatCard("Accuracy", "100%", Settings.Theme.Success, 110)
local wordsValue = createStatCard("Words", "0", Settings.Theme.Accent, 170)
local timeValue = createStatCard("Time", "0:00", Settings.Theme.Text, 230)

-- Reset button
local resetBtn = Instance.new("TextButton")
resetBtn.Size = UDim2.new(1, -20, 0, 35)
resetBtn.Position = UDim2.new(0, 10, 0, 290)
resetBtn.BackgroundColor3 = Settings.Theme.Danger
resetBtn.Text = "🔄 Reset Stats"
resetBtn.TextColor3 = Color3.new(1, 1, 1)
resetBtn.TextScaled = true
resetBtn.Font = Enum.Font.GothamBold
resetBtn.BorderSizePixel = 0
resetBtn.Parent = statsPage

local resetCorner = Instance.new("UICorner")
resetCorner.CornerRadius = UDim.new(0, 10)
resetCorner.Parent = resetBtn

-- ═══════════════════════════════════════════════════════════
-- SETTINGS PAGE
-- ═══════════════════════════════════════════════════════════
local settingsTitle = Instance.new("TextLabel")
settingsTitle.Size = UDim2.new(1, -20, 0, 30)
settingsTitle.Position = UDim2.new(0, 10, 0, 10)
settingsTitle.BackgroundTransparency = 1
settingsTitle.Text = "Settings"
settingsTitle.TextColor3 = Settings.Theme.Text
settingsTitle.TextScaled = true
settingsTitle.Font = Enum.Font.GothamBlack
settingsTitle.TextXAlignment = Enum.TextXAlignment.Left
settingsTitle.Parent = settingsPage

-- Toggle function
local function createToggle(text, yPos)
    local toggleFrame = Instance.new("Frame")
    toggleFrame.Size = UDim2.new(1, -20, 0, 40)
    toggleFrame.Position = UDim2.new(0, 10, 0, yPos)
    toggleFrame.BackgroundColor3 = Settings.Theme.Surface
    toggleFrame.BorderSizePixel = 0
    toggleFrame.Parent = settingsPage
    
    local toggleCorner = Instance.new("UICorner")
    toggleCorner.CornerRadius = UDim.new(0, 10)
    toggleCorner.Parent = toggleFrame
    
    local toggleLabel = Instance.new("TextLabel")
    toggleLabel.Size = UDim2.new(0, 200, 1, 0)
    toggleLabel.Position = UDim2.new(0, 10, 0, 0)
    toggleLabel.BackgroundTransparency = 1
    toggleLabel.Text = text
    toggleLabel.TextColor3 = Settings.Theme.Text
    toggleLabel.TextScaled = true
    toggleLabel.Font = Enum.Font.GothamMedium
    toggleLabel.TextXAlignment = Enum.TextXAlignment.Left
    toggleLabel.Parent = toggleFrame
    
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0, 50, 0, 25)
    toggleBtn.Position = UDim2.new(1, -60, 0, 7)
    toggleBtn.BackgroundColor3 = Settings.Theme.Success
    toggleBtn.Text = ""
    toggleBtn.BorderSizePixel = 0
    toggleBtn.Parent = toggleFrame
    
    local toggleCornerBtn = Instance.new("UICorner")
    toggleCornerBtn.CornerRadius = UDim.new(0, 12)
    toggleCornerBtn.Parent = toggleBtn
    
    local toggleCircle = Instance.new("Frame")
    toggleCircle.Size = UDim2.new(0, 20, 0, 20)
    toggleCircle.Position = UDim2.new(0, 27, 0, 2)
    toggleCircle.BackgroundColor3 = Color3.new(1, 1, 1)
    toggleCircle.BorderSizePixel = 0
    toggleCircle.Parent = toggleBtn
    
    local toggleCircleCorner = Instance.new("UICorner")
    toggleCircleCorner.CornerRadius = UDim.new(1, 0)
    toggleCircleCorner.Parent = toggleCircle
    
    local enabled = true
    toggleBtn.MouseButton1Click:Connect(function()
        enabled = not enabled
        toggleBtn.BackgroundColor3 = enabled and Settings.Theme.Success or Settings.Theme.Danger
        TweenService:Create(toggleCircle, TweenInfo.new(0.2), {
            Position = enabled and UDim2.new(0, 27, 0, 2) or UDim2.new(0, 3, 0, 2)
        }):Play()
    end)
    
    return toggleBtn
end

createToggle("Auto-Paste", 50)
createToggle("Sound Effects", 100)
createToggle("Word Detection", 150)

-- ═══════════════════════════════════════════════════════════
-- BUTTON ACTIONS
-- ═══════════════════════════════════════════════════════════
floatingBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = not mainFrame.Visible
    if mainFrame.Visible then
        switchTab("Main")
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
end)

copyBtn.MouseButton1Click:Connect(function()
    local word = wordLabel.Text
    if word ~= "Waiting..." then
        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.C, false, game)
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.C, false, game)
        statusLabel.Text = "✅ Copied!"
        statusDot.BackgroundColor3 = Settings.Theme.Success
    else
        statusLabel.Text = "❌ No word detected"
        statusDot.BackgroundColor3 = Settings.Theme.Danger
    end
end)

setBtn.MouseButton1Click:Connect(function()
    local word = inputBox.Text:gsub("%s+", "")
    if word ~= "" then
        wordLabel.Text = word
        inputBox.Text = ""
        statusLabel.Text = "✅ Word set!"
        statusDot.BackgroundColor3 = Settings.Theme.Success
    end
end)

resetBtn.MouseButton1Click:Connect(function()
    wpmValue.Text = "0"
    accuracyValue.Text = "100%"
    wordsValue.Text = "0"
    timeValue.Text = "0:00"
    statusLabel.Text = "🔄 Stats reset!"
    statusDot.BackgroundColor3 = Settings.Theme.Accent
end)

-- ═══════════════════════════════════════════════════════════
-- WORD DETECTION - IMPROVED
-- ═══════════════════════════════════════════════════════════
local detectedWords = {}

-- Function to check all possible UI locations
local function detectWord()
    -- Check CoreGui
    for _, v in ipairs(CoreGui:GetDescendants()) do
        if v:IsA("TextLabel") or v:IsA("TextButton") then
            if v.Text and v.Visible and v.Text:match("^%a+$") and #v.Text > 2 then
                -- Check if it's a valid word (not UI text)
                if not v.Text:match("^%u+$") and not v.Text:match("^%d+$") then
                    local word = v.Text:lower()
                    if not detectedWords[word] then
                        detectedWords[word] = true
                        wordLabel.Text = v.Text
                        wordLabel.TextColor3 = Settings.Theme.Success
                        statusLabel.Text = "🔊 Word: " .. v.Text
                        statusDot.BackgroundColor3 = Settings.Theme.Success
                        return v.Text
                    end
                end
            end
        end
    end
    
    -- Check PlayerGui
    for _, v in ipairs(player.PlayerGui:GetDescendants()) do
        if v:IsA("TextLabel") or v:IsA("TextButton") then
            if v.Text and v.Visible and v.Text:match("^%a+$") and #v.Text > 2 then
                if not v.Text:match("^%u+$") and not v.Text:match("^%d+$") then
                    local word = v.Text:lower()
                    if not detectedWords[word] then
                        detectedWords[word] = true
                        wordLabel.Text = v.Text
                        wordLabel.TextColor3 = Settings.Theme.Success
                        statusLabel.Text = "🔊 Word: " .. v.Text
                        statusDot.BackgroundColor3 = Settings.Theme.Success
                        return v.Text
                    end
                end
            end
        end
    end
    
    return nil
end

-- Detection loop
RunService.RenderStepped:Connect(function()
    detectWord()
end)

-- ═══════════════════════════════════════════════════════════
-- INITIALIZATION
-- ═══════════════════════════════════════════════════════════
game.StarterGui:SetCore("SendNotification", {
    Title = "🐝 Spelling Bee Pro",
    Text = "Click the bee icon to open!",
    Duration = 3
})

print("🐝 Spelling Bee Pro loaded!")
print("📌 Click the bee icon (top left) to open")

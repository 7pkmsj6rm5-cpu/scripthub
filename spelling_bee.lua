-- 🐝 SPELLING BEE HELPER - DeathNote UI Style
-- No keyboard shortcuts - GUI button only

local player = game.Players.LocalPlayer
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local VirtualInputManager = game:GetService("VirtualInputManager")

-- ═══════════════════════════════════════════════════════════
-- MAIN GUI
-- ═══════════════════════════════════════════════════════════
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SpellingBeeHelper"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = player:WaitForChild("PlayerGui")

-- ═══════════════════════════════════════════════════════════
-- MAIN MENU BUTTON (Like DeathNote's button)
-- ═══════════════════════════════════════════════════════════
local menuButton = Instance.new("TextButton")
menuButton.Size = UDim2.new(0, 50, 0, 50)
menuButton.Position = UDim2.new(0, 20, 0, 20)
menuButton.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
menuButton.Text = "🐝"
menuButton.TextColor3 = Color3.fromRGB(255, 200, 50)
menuButton.TextScaled = true
menuButton.Font = Enum.Font.GothamBold
menuButton.BackgroundTransparency = 0.2
menuButton.Parent = screenGui

-- Menu button corner
local menuBtnCorner = Instance.new("UICorner")
menuBtnCorner.CornerRadius = UDim.new(0, 10)
menuBtnCorner.Parent = menuButton

-- Menu button stroke
local menuBtnStroke = Instance.new("UIStroke")
menuBtnStroke.Color = Color3.fromRGB(255, 200, 50)
menuBtnStroke.Thickness = 2
menuBtnStroke.Transparency = 0.5
menuBtnStroke.Parent = menuButton

-- ═══════════════════════════════════════════════════════════
-- MAIN WINDOW
-- ═══════════════════════════════════════════════════════════
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 450, 0, 500)
mainFrame.Position = UDim2.new(0.5, -225, 0.5, -250)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
mainFrame.BorderSizePixel = 0
mainFrame.Visible = false
mainFrame.Active = true
mainFrame.Parent = screenGui

-- Main frame corner
local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = mainFrame

-- Main frame shadow
local mainShadow = Instance.new("UIStroke")
mainShadow.Color = Color3.fromRGB(0, 0, 0)
mainShadow.Thickness = 3
mainShadow.Transparency = 0.6
mainShadow.Parent = mainFrame

-- ═══════════════════════════════════════════════════════════
-- HEADER (Like DeathNote)
-- ═══════════════════════════════════════════════════════════
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 45)
header.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
header.BorderSizePixel = 0
header.Parent = mainFrame

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 12)
headerCorner.Parent = header

-- Header title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 1, 0)
title.Position = UDim2.new(0, 15, 0, 0)
title.BackgroundTransparency = 1
title.Text = "🐝 Spelling Bee Helper"
title.TextColor3 = Color3.fromRGB(255, 200, 50)
title.TextScaled = true
title.Font = Enum.Font.GothamBlack
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

-- Close button
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 7)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = header

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeBtn

-- ═══════════════════════════════════════════════════════════
-- TAB SYSTEM (Like DeathNote)
-- ═══════════════════════════════════════════════════════════
local tabFrame = Instance.new("Frame")
tabFrame.Size = UDim2.new(1, 0, 0, 35)
tabFrame.Position = UDim2.new(0, 0, 0, 45)
tabFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
tabFrame.BorderSizePixel = 0
tabFrame.Parent = mainFrame

-- Tab buttons
local tabs = {}
local pages = {}

local function createTab(name, icon)
    local tabBtn = Instance.new("TextButton")
    tabBtn.Size = UDim2.new(0, 100, 0, 30)
    tabBtn.Position = UDim2.new(0, #tabs * 100 + 5, 0, 2)
    tabBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    tabBtn.Text = icon .. " " .. name
    tabBtn.TextColor3 = Color3.fromRGB(200, 200, 255)
    tabBtn.TextScaled = true
    tabBtn.Font = Enum.Font.GothamMedium
    tabBtn.Parent = tabFrame
    
    local tabCorner = Instance.new("UICorner")
    tabCorner.CornerRadius = UDim.new(0, 6)
    tabCorner.Parent = tabBtn
    
    -- Create page
    local page = Instance.new("Frame")
    page.Size = UDim2.new(1, -20, 1, -100)
    page.Position = UDim2.new(0, 10, 0, 90)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = mainFrame
    
    table.insert(tabs, tabBtn)
    pages[name] = page
    
    tabBtn.MouseButton1Click:Connect(function()
        for _, tab in ipairs(tabs) do
            tab.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
        end
        tabBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
        
        for _, pg in pairs(pages) do
            pg.Visible = false
        end
        page.Visible = true
    end)
    
    return page
end

-- Create tabs
local mainPage = createTab("Main", "🏠")
local statsPage = createTab("Stats", "📊")
local settingsPage = createTab("Settings", "⚙️")

-- ═══════════════════════════════════════════════════════════
-- MAIN PAGE CONTENT
-- ═══════════════════════════════════════════════════════════
-- Word display
local wordFrame = Instance.new("Frame")
wordFrame.Size = UDim2.new(1, -20, 0, 80)
wordFrame.Position = UDim2.new(0, 10, 0, 10)
wordFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
wordFrame.BorderSizePixel = 0
wordFrame.Parent = mainPage

local wordCorner = Instance.new("UICorner")
wordCorner.CornerRadius = UDim.new(0, 8)
wordCorner.Parent = wordFrame

local wordLabel = Instance.new("TextLabel")
wordLabel.Size = UDim2.new(1, -20, 1, 0)
wordLabel.Position = UDim2.new(0, 10, 0, 0)
wordLabel.BackgroundTransparency = 1
wordLabel.Text = "Waiting for word..."
wordLabel.TextColor3 = Color3.fromRGB(0, 255, 150)
wordLabel.TextScaled = true
wordLabel.Font = Enum.Font.GothamBlack
wordLabel.Parent = wordFrame

-- Copy button
local copyBtn = Instance.new("TextButton")
copyBtn.Size = UDim2.new(1, -20, 0, 40)
copyBtn.Position = UDim2.new(0, 10, 0, 100)
copyBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
copyBtn.Text = "📋 Copy & Paste"
copyBtn.TextColor3 = Color3.new(1, 1, 1)
copyBtn.TextScaled = true
copyBtn.Font = Enum.Font.GothamBold
copyBtn.Parent = mainPage

local copyCorner = Instance.new("UICorner")
copyCorner.CornerRadius = UDim.new(0, 8)
copyCorner.Parent = copyBtn

-- Manual input
local inputBox = Instance.new("TextBox")
inputBox.Size = UDim2.new(1, -20, 0, 35)
inputBox.Position = UDim2.new(0, 10, 0, 150)
inputBox.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
inputBox.PlaceholderText = "Type word manually..."
inputBox.Text = ""
inputBox.TextColor3 = Color3.new(1, 1, 1)
inputBox.TextScaled = true
inputBox.Parent = mainPage

local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0, 8)
inputCorner.Parent = inputBox

-- Set word button
local setBtn = Instance.new("TextButton")
setBtn.Size = UDim2.new(1, -20, 0, 35)
setBtn.Position = UDim2.new(0, 10, 0, 195)
setBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
setBtn.Text = "⚡ Set Word"
setBtn.TextColor3 = Color3.new(1, 1, 1)
setBtn.TextScaled = true
setBtn.Font = Enum.Font.GothamBold
setBtn.Parent = mainPage

local setCorner = Instance.new("UICorner")
setCorner.CornerRadius = UDim.new(0, 8)
setCorner.Parent = setBtn

-- Status
local statusFrame = Instance.new("Frame")
statusFrame.Size = UDim2.new(1, -20, 0, 30)
statusFrame.Position = UDim2.new(0, 10, 0, 240)
statusFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
statusFrame.BorderSizePixel = 0
statusFrame.Parent = mainPage

local statusCorner = Instance.new("UICorner")
statusCorner.CornerRadius = UDim.new(0, 8)
statusCorner.Parent = statusFrame

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -10, 1, 0)
statusLabel.Position = UDim2.new(0, 5, 0, 0)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "● Ready"
statusLabel.TextColor3 = Color3.fromRGB(0, 255, 150)
statusLabel.TextScaled = true
statusLabel.Font = Enum.Font.GothamMedium
statusLabel.Parent = statusFrame

-- ═══════════════════════════════════════════════════════════
-- STATS PAGE CONTENT
-- ═══════════════════════════════════════════════════════════
local statsTitle = Instance.new("TextLabel")
statsTitle.Size = UDim2.new(1, -20, 0, 30)
statsTitle.Position = UDim2.new(0, 10, 0, 10)
statsTitle.BackgroundTransparency = 1
statsTitle.Text = "📊 Performance Stats"
statsTitle.TextColor3 = Color3.fromRGB(255, 200, 50)
statsTitle.TextScaled = true
statsTitle.Font = Enum.Font.GothamBlack
statsTitle.Parent = statsPage

local wpmLabel = Instance.new("TextLabel")
wpmLabel.Size = UDim2.new(1, -20, 0, 25)
wpmLabel.Position = UDim2.new(0, 10, 0, 50)
wpmLabel.BackgroundTransparency = 1
wpmLabel.Text = "⚡ WPM: 0"
wpmLabel.TextColor3 = Color3.fromRGB(255, 200, 50)
wpmLabel.TextScaled = true
wpmLabel.Font = Enum.Font.GothamBold
wpmLabel.Parent = statsPage

local accuracyLabel = Instance.new("TextLabel")
accuracyLabel.Size = UDim2.new(1, -20, 0, 25)
accuracyLabel.Position = UDim2.new(0, 10, 0, 85)
accuracyLabel.BackgroundTransparency = 1
accuracyLabel.Text = "🎯 Accuracy: 100%"
accuracyLabel.TextColor3 = Color3.fromRGB(0, 255, 150)
accuracyLabel.TextScaled = true
accuracyLabel.Font = Enum.Font.GothamBold
accuracyLabel.Parent = statsPage

local wordsTypedLabel = Instance.new("TextLabel")
wordsTypedLabel.Size = UDim2.new(1, -20, 0, 25)
wordsTypedLabel.Position = UDim2.new(0, 10, 0, 120)
wordsTypedLabel.BackgroundTransparency = 1
wordsTypedLabel.Text = "📝 Words: 0"
wordsTypedLabel.TextColor3 = Color3.fromRGB(0, 150, 255)
wordsTypedLabel.TextScaled = true
wordsTypedLabel.Font = Enum.Font.GothamBold
wordsTypedLabel.Parent = statsPage

local timeLabel = Instance.new("TextLabel")
timeLabel.Size = UDim2.new(1, -20, 0, 25)
timeLabel.Position = UDim2.new(0, 10, 0, 155)
timeLabel.BackgroundTransparency = 1
timeLabel.Text = "⏱️ Time: 0:00"
timeLabel.TextColor3 = Color3.fromRGB(200, 200, 255)
timeLabel.TextScaled = true
timeLabel.Font = Enum.Font.GothamBold
timeLabel.Parent = statsPage

-- Reset button
local resetBtn = Instance.new("TextButton")
resetBtn.Size = UDim2.new(1, -20, 0, 35)
resetBtn.Position = UDim2.new(0, 10, 0, 190)
resetBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
resetBtn.Text = "🔄 Reset Stats"
resetBtn.TextColor3 = Color3.new(1, 1, 1)
resetBtn.TextScaled = true
resetBtn.Font = Enum.Font.GothamBold
resetBtn.Parent = statsPage

local resetCorner = Instance.new("UICorner")
resetCorner.CornerRadius = UDim.new(0, 8)
resetCorner.Parent = resetBtn

-- ═══════════════════════════════════════════════════════════
-- SETTINGS PAGE CONTENT
-- ═══════════════════════════════════════════════════════════
local settingsTitle = Instance.new("TextLabel")
settingsTitle.Size = UDim2.new(1, -20, 0, 30)
settingsTitle.Position = UDim2.new(0, 10, 0, 10)
settingsTitle.BackgroundTransparency = 1
settingsTitle.Text = "⚙️ Settings"
settingsTitle.TextColor3 = Color3.fromRGB(150, 100, 255)
settingsTitle.TextScaled = true
settingsTitle.Font = Enum.Font.GothamBlack
settingsTitle.Parent = settingsPage

-- Toggle function
local function createToggle(text, yPos)
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(1, -20, 0, 35)
    toggleBtn.Position = UDim2.new(0, 10, 0, yPos)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
    toggleBtn.Text = text .. ": ON"
    toggleBtn.TextColor3 = Color3.new(1, 1, 1)
    toggleBtn.TextScaled = true
    toggleBtn.Font = Enum.Font.GothamBold
    toggleBtn.Parent = settingsPage
    
    local toggleCorner = Instance.new("UICorner")
    toggleCorner.CornerRadius = UDim.new(0, 8)
    toggleCorner.Parent = toggleBtn
    
    local enabled = true
    toggleBtn.MouseButton1Click:Connect(function()
        enabled = not enabled
        toggleBtn.BackgroundColor3 = enabled and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(255, 50, 50)
        toggleBtn.Text = text .. ": " .. (enabled and "ON" or "OFF")
    end)
    
    return toggleBtn
end

createToggle("Auto-Paste", 50)
createToggle("Sound Effects", 90)
createToggle("Word Detection", 130)

-- ═══════════════════════════════════════════════════════════
-- FUNCTIONS
-- ═══════════════════════════════════════════════════════════
local function updateStatus(text, color)
    statusLabel.Text = text
    statusLabel.TextColor3 = color or Color3.fromRGB(0, 255, 150)
end

local function copyToClipboard(word)
    local clipboardGui = Instance.new("ScreenGui")
    clipboardGui.Parent = player.PlayerGui
    
    local tempBox = Instance.new("TextBox")
    tempBox.Text = word
    tempBox.TextEditable = true
    tempBox.Visible = false
    tempBox.Parent = clipboardGui
    
    tempBox:CaptureFocus()
    tempBox:SelectAll()
    
    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.C, false, game)
    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.C, false, game)
    
    wait(0.1)
    clipboardGui:Destroy()
end

-- ═══════════════════════════════════════════════════════════
-- BUTTON ACTIONS
-- ═══════════════════════════════════════════════════════════
menuButton.MouseButton1Click:Connect(function()
    mainFrame.Visible = not mainFrame.Visible
    if mainFrame.Visible then
        -- Set Main tab active by default
        for _, tab in ipairs(tabs) do
            tab.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
        end
        tabs[1].BackgroundColor3 = Color3.fromRGB(50, 50, 65)
        for _, pg in pairs(pages) do
            pg.Visible = false
        end
        mainPage.Visible = true
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
end)

copyBtn.MouseButton1Click:Connect(function()
    local word = wordLabel.Text
    if word ~= "Waiting for word..." then
        copyToClipboard(word)
        updateStatus("✅ Copied: " .. word, Color3.fromRGB(0, 255, 150))
    else
        updateStatus("❌ No word available", Color3.fromRGB(255, 50, 50))
    end
end)

setBtn.MouseButton1Click:Connect(function()
    local word = inputBox.Text:gsub("%s+", "")
    if word ~= "" then
        wordLabel.Text = word
        wordLabel.TextColor3 = Color3.fromRGB(0, 255, 150)
        inputBox.Text = ""
        updateStatus("✅ Word set: " .. word, Color3.fromRGB(0, 255, 150))
    end
end)

resetBtn.MouseButton1Click:Connect(function()
    wpmLabel.Text = "⚡ WPM: 0"
    accuracyLabel.Text = "🎯 Accuracy: 100%"
    wordsTypedLabel.Text = "📝 Words: 0"
    timeLabel.Text = "⏱️ Time: 0:00"
    updateStatus("🔄 Stats reset!", Color3.fromRGB(255, 200, 50))
end)

-- ═══════════════════════════════════════════════════════════
-- WORD DETECTION (No keyboard needed)
-- ═══════════════════════════════════════════════════════════
local lastWord = ""

RunService.RenderStepped:Connect(function()
    for _, v in ipairs(game:GetService("CoreGui"):GetDescendants()) do
        if v:IsA("TextLabel") or v:IsA("TextButton") then
            if v.Text and v.Text:match("^%a+$") and #v.Text > 2 and v.Visible then
                if v.Text ~= lastWord then
                    wordLabel.Text = v.Text
                    wordLabel.TextColor3 = Color3.fromRGB(0, 255, 150)
                    lastWord = v.Text
                    updateStatus("🔊 Word detected: " .. v.Text, Color3.fromRGB(0, 150, 255))
                end
                break
            end
        end
    end
end)

-- ═══════════════════════════════════════════════════════════
-- INITIALIZATION
-- ═══════════════════════════════════════════════════════════
game.StarterGui:SetCore("SendNotification", {
    Title = "🐝 Spelling Bee Helper",
    Text = "Click the bee icon to open!",
    Duration = 3
})

print("🐝 Spelling Bee Helper loaded!")
print("📌 Click the bee icon (top left) to open the menu")

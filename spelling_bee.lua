-- ═══════════════════════════════════════════════════════════════
-- SPELLING BEE HELPER ULTIMATE v3.0
-- Premium Edition - Maximum Polish Edition
-- ═══════════════════════════════════════════════════════════════

local player = game.Players.LocalPlayer
local mouse = player:GetMouse()
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")

-- ═══════════════════════════════════════════════════════════════
-- SETTINGS SYSTEM
-- ═══════════════════════════════════════════════════════════════
local Settings = {
    AutoPaste = true,
    SoundEffects = true,
    Particles = true,
    RainbowMode = false,
    DragEnabled = true,
    WordDelay = 3,
    Theme = "Galaxy"
}

-- Load/Save settings
local function SaveSettings()
    pcall(function()
        writefile("SpellingBeeSettings.json", HttpService:JSONEncode(Settings))
    end)
end

local function LoadSettings()
    pcall(function()
        local data = readfile("SpellingBeeSettings.json")
        if data then
            local decoded = HttpService:JSONDecode(data)
            for k, v in pairs(decoded) do
                Settings[k] = v
            end
        end
    end)
end

LoadSettings()

-- ═══════════════════════════════════════════════════════════════
-- SOUND SYSTEM
-- ═══════════════════════════════════════════════════════════════
local Sounds = {}
do
    local soundFolder = Instance.new("Folder")
    soundFolder.Name = "SFX"
    soundFolder.Parent = player
    
    -- Create sound effects
    local function createSound(name, soundId)
        local sound = Instance.new("Sound")
        sound.Name = name
        sound.SoundId = soundId
        sound.Volume = 0.5
        sound.Parent = soundFolder
        Sounds[name] = sound
    end
    
    -- Simple beep sounds (using Roblox default sounds)
    createSound("Click", "rbxasset://sounds/button_click.mp3")
    createSound("Success", "rbxasset://sounds/action_generic.mp3")
    createSound("Error", "rbxasset://sounds/button_click.mp3")
end

local function playSound(name)
    if Settings.SoundEffects and Sounds[name] then
        Sounds[name]:Play()
    end
end

-- ═══════════════════════════════════════════════════════════════
-- PARTICLE SYSTEM
-- ═══════════════════════════════════════════════════════════════
local Particles = {}
do
    local particleFolder = Instance.new("Folder")
    particleFolder.Name = "Particles"
    particleFolder.Parent = player
    
    local function createParticle(color, size)
        local particle = Instance.new("ParticleEmitter")
        particle.Color = ColorSequence.new(color)
        particle.Size = NumberSequence.new(size)
        particle.Lifetime = NumberRange.new(1, 2)
        particle.Rate = 10
        particle.Speed = NumberRange.new(2, 5)
        particle.SpreadAngle = Vector2.new(360, 360)
        particle.Parent = particleFolder
        return particle
    end
    
    Particles.Success = createParticle(Color3.fromRGB(0, 255, 150), 0.5)
    Particles.Error = createParticle(Color3.fromRGB(255, 0, 0), 0.5)
    Particles.Info = createParticle(Color3.fromRGB(100, 200, 255), 0.3)
end

-- ═══════════════════════════════════════════════════════════════
-- UI THEME SYSTEM
-- ═══════════════════════════════════════════════════════════════
local Themes = {
    Galaxy = {
        Background = Color3.fromRGB(15, 15, 35),
        Background2 = Color3.fromRGB(25, 25, 50),
        Background3 = Color3.fromRGB(35, 35, 70),
        Accent = Color3.fromRGB(100, 100, 255),
        Accent2 = Color3.fromRGB(255, 100, 255),
        Text = Color3.fromRGB(255, 255, 255),
        Text2 = Color3.fromRGB(200, 200, 255),
        Success = Color3.fromRGB(0, 255, 150),
        Error = Color3.fromRGB(255, 50, 50),
        Warning = Color3.fromRGB(255, 200, 50)
    },
    Ocean = {
        Background = Color3.fromRGB(10, 25, 45),
        Background2 = Color3.fromRGB(15, 35, 60),
        Background3 = Color3.fromRGB(20, 45, 80),
        Accent = Color3.fromRGB(0, 150, 255),
        Accent2 = Color3.fromRGB(0, 255, 200),
        Text = Color3.fromRGB(255, 255, 255),
        Text2 = Color3.fromRGB(200, 230, 255),
        Success = Color3.fromRGB(0, 255, 150),
        Error = Color3.fromRGB(255, 50, 50),
        Warning = Color3.fromRGB(255, 200, 50)
    },
    Fire = {
        Background = Color3.fromRGB(45, 10, 10),
        Background2 = Color3.fromRGB(60, 15, 15),
        Background3 = Color3.fromRGB(80, 20, 20),
        Accent = Color3.fromRGB(255, 100, 0),
        Accent2 = Color3.fromRGB(255, 200, 0),
        Text = Color3.fromRGB(255, 255, 255),
        Text2 = Color3.fromRGB(255, 200, 200),
        Success = Color3.fromRGB(0, 255, 150),
        Error = Color3.fromRGB(255, 50, 50),
        Warning = Color3.fromRGB(255, 200, 50)
    }
}

local currentTheme = Themes[Settings.Theme] or Themes.Galaxy

-- ═══════════════════════════════════════════════════════════════
-- CREATE MAIN GUI
-- ═══════════════════════════════════════════════════════════════
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SpellingBeeUltimate"
screenGui.ResetOnSpawn = false
screenGui.DisplayOrder = 999
screenGui.Parent = player:WaitForChild("PlayerGui")

-- ═══════════════════════════════════════════════════════════════
-- ANIMATED BACKGROUND
-- ═══════════════════════════════════════════════════════════════
local background = Instance.new("Frame")
background.Size = UDim2.new(1, 0, 1, 0)
background.BackgroundColor3 = currentTheme.Background
background.BorderSizePixel = 0
background.ZIndex = 0
background.Parent = screenGui

-- Create animated stars
local stars = {}
for i = 1, 150 do
    local star = Instance.new("Frame")
    star.Size = UDim2.new(0, math.random(1, 4), 0, math.random(1, 4))
    star.Position = UDim2.new(math.random(), 0, math.random(), 0)
    star.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    star.BackgroundTransparency = math.random(0, 0.8)
    star.BorderSizePixel = 0
    star.Parent = background
    table.insert(stars, {
        frame = star,
        speed = math.random(2, 8) / 100,
        direction = math.random(1, 4),
        twinkle = math.random()
    })
end

-- Create nebula effects
local nebulas = {}
for i = 1, 3 do
    local nebula = Instance.new("Frame")
    nebula.Size = UDim2.new(0, math.random(200, 400), 0, math.random(200, 400))
    nebula.Position = UDim2.new(math.random(), 0, math.random(), 0)
    nebula.BackgroundColor3 = currentTheme.Accent
    nebula.BackgroundTransparency = 0.95
    nebula.BorderSizePixel = 0
    nebula.Rotation = math.random(0, 360)
    nebula.Parent = background
    
    local nebulaCorner = Instance.new("UICorner")
    nebulaCorner.CornerRadius = UDim.new(1, 0)
    nebulaCorner.Parent = nebula
    
    table.insert(nebulas, {frame = nebula, speed = math.random(1, 3) / 100})
end

-- Animate background
RunService.RenderStepped:Connect(function(dt)
    -- Move stars
    for _, starData in ipairs(stars) do
        local star = starData.frame
        local pos = star.Position
        
        if starData.direction == 1 then
            pos = UDim2.new(pos.X.Scale + (dt * starData.speed), pos.X.Offset, pos.Y.Scale, pos.Y.Offset)
        elseif starData.direction == 2 then
            pos = UDim2.new(pos.X.Scale - (dt * starData.speed), pos.X.Offset, pos.Y.Scale, pos.Y.Offset)
        elseif starData.direction == 3 then
            pos = UDim2.new(pos.X.Scale, pos.X.Offset, pos.Y.Scale + (dt * starData.speed), pos.Y.Offset)
        else
            pos = UDim2.new(pos.X.Scale, pos.X.Offset, pos.Y.Scale - (dt * starData.speed), pos.Y.Offset)
        end
        
        star.Position = pos
        
        -- Wrap around
        if pos.X.Scale > 1.1 then star.Position = UDim2.new(-0.1, 0, pos.Y.Scale, 0) end
        if pos.X.Scale < -0.1 then star.Position = UDim2.new(1.1, 0, pos.Y.Scale, 0) end
        if pos.Y.Scale > 1.1 then star.Position = UDim2.new(pos.X.Scale, 0, -0.1, 0) end
        if pos.Y.Scale < -0.1 then star.Position = UDim2.new(pos.X.Scale, 0, 1.1, 0) end
        
        -- Twinkle effect
        star.BackgroundTransparency = math.abs(math.sin(tick() * starData.twinkle)) * 0.8
    end
    
    -- Rotate nebulas
    for _, nebulaData in ipairs(nebulas) do
        nebulaData.frame.Rotation = nebulaData.frame.Rotation + (dt * nebulaData.speed * 10)
    end
end)

-- ═══════════════════════════════════════════════════════════════
-- MAIN FRAME
-- ═══════════════════════════════════════════════════════════════
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 450, 0, 600)
mainFrame.Position = UDim2.new(0.5, -225, 0.5, -300)
mainFrame.BackgroundColor3 = currentTheme.Background2
mainFrame.BackgroundTransparency = 0.05
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Visible = false
mainFrame.Parent = screenGui

-- Main frame corner
local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 25)
mainCorner.Parent = mainFrame

-- Glow effect
local mainGlow = Instance.new("UIStroke")
mainGlow.Color = currentTheme.Accent
mainGlow.Thickness = 3
mainGlow.Transparency = 0.3
mainGlow.Parent = mainFrame

-- Shadow effect
local shadow = Instance.new("UIStroke")
shadow.Color = Color3.fromRGB(0, 0, 0)
shadow.Thickness = 5
shadow.Transparency = 0.8
shadow.Parent = mainFrame

-- ═══════════════════════════════════════════════════════════════
-- TITLE BAR
-- ═══════════════════════════════════════════════════════════════
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 50)
titleBar.BackgroundColor3 = currentTheme.Background3
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame

local titleBarCorner = Instance.new("UICorner")
titleBarCorner.CornerRadius = UDim.new(0, 25)
titleBarCorner.Parent = titleBar

-- Title glow
local titleGlow = Instance.new("UIStroke")
titleGlow.Color = currentTheme.Accent2
titleGlow.Thickness = 1
titleGlow.Transparency = 0.5
titleGlow.Parent = titleBar

-- Title icon
local titleIcon = Instance.new("TextLabel")
titleIcon.Size = UDim2.new(0, 40, 0, 40)
titleIcon.Position = UDim2.new(0, 5, 0, 5)
titleIcon.BackgroundTransparency = 1
titleIcon.Text = "🐝"
titleIcon.TextScaled = true
titleIcon.Font = Enum.Font.GothamBold
titleIcon.Parent = titleBar

-- Title text
local titleText = Instance.new("TextLabel")
titleText.Size = UDim2.new(1, -100, 1, 0)
titleText.Position = UDim2.new(0, 50, 0, 0)
titleText.BackgroundTransparency = 1
titleText.Text = "SPELLING BEE ULTIMATE"
titleText.TextColor3 = currentTheme.Text
titleText.TextScaled = true
titleText.Font = Enum.Font.GothamBlack
titleText.Parent = titleBar

-- Close button
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 35, 0, 35)
closeButton.Position = UDim2.new(1, -40, 0, 7)
closeButton.BackgroundColor3 = currentTheme.Error
closeButton.Text = "✕"
closeButton.TextColor3 = Color3.new(1, 1, 1)
closeButton.TextScaled = true
closeButton.Font = Enum.Font.GothamBold
closeButton.Parent = titleBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 10)
closeCorner.Parent = closeButton

-- Close button hover effect
closeButton.MouseEnter:Connect(function()
    TweenService:Create(closeButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(255, 100, 100)}):Play()
end)
closeButton.MouseLeave:Connect(function()
    TweenService:Create(closeButton, TweenInfo.new(0.2), {BackgroundColor3 = currentTheme.Error}):Play()
end)

-- ═══════════════════════════════════════════════════════════════
-- WORD DISPLAY SECTION
-- ═══════════════════════════════════════════════════════════════
local wordSection = Instance.new("Frame")
wordSection.Size = UDim2.new(1, -30, 0, 100)
wordSection.Position = UDim2.new(0, 15, 0, 60)
wordSection.BackgroundColor3 = currentTheme.Background3
wordSection.BorderSizePixel = 0
wordSection.Parent = mainFrame

local wordSectionCorner = Instance.new("UICorner")
wordSectionCorner.CornerRadius = UDim.new(0, 15)
wordSectionCorner.Parent = wordSection

-- Section label
local wordLabel = Instance.new("TextLabel")
wordLabel.Size = UDim2.new(1, -20, 1, 0)
wordLabel.Position = UDim2.new(0, 10, 0, 0)
wordLabel.BackgroundTransparency = 1
wordLabel.Text = "🎯 Waiting for word..."
wordLabel.TextColor3 = currentTheme.Text2
wordLabel.TextScaled = true
wordLabel.Font = Enum.Font.GothamBlack
wordLabel.Parent = wordSection

-- Word pulse animation
local wordPulse = 0
RunService.RenderStepped:Connect(function(dt)
    wordPulse = wordPulse + dt * 2
    if wordLabel.Text ~= "🎯 Waiting for word..." then
        wordLabel.TextColor3 = currentTheme.Success
        wordLabel.Rotation = math.sin(wordPulse) * 2
    end
end)

-- ═══════════════════════════════════════════════════════════════
-- ACTION BUTTONS
-- ═══════════════════════════════════════════════════════════════
local function createButton(text, color, yPos, size)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -30, 0, size or 40)
    button.Position = UDim2.new(0, 15, 0, yPos)
    button.BackgroundColor3 = color
    button.Text = text
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextScaled = true
    button.Font = Enum.Font.GothamBold
    button.Parent = mainFrame
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 12)
    btnCorner.Parent = button
    
    -- Hover effects
    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {Size = UDim2.new(1, -20, 0, (size or 40) + 2)}):Play()
        TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = color:Lerp(Color3.new(1, 1, 1), 0.2)}):Play()
    end)
    
    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {Size = UDim2.new(1, -30, 0, size or 40)}):Play()
        TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = color}):Play()
    end)
    
    -- Click effect
    button.MouseButton1Down:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.1), {Size = UDim2.new(1, -35, 0, (size or 40) - 2)}):Play()
        playSound("Click")
    end)
    
    button.MouseButton1Up:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.1), {Size = UDim2.new(1, -30, 0, size or 40)}):Play()
    end)
    
    return button
end

-- Copy button
local copyButton = createButton("📋 COPY & AUTO-PASTE", currentTheme.Accent, 170, 45)

-- ═══════════════════════════════════════════════════════════════
-- INPUT SECTION
-- ═══════════════════════════════════════════════════════════════
local inputFrame = Instance.new("Frame")
inputFrame.Size = UDim2.new(1, -30, 0, 45)
inputFrame.Position = UDim2.new(0, 15, 0, 225)
inputFrame.BackgroundColor3 = currentTheme.Background3
inputFrame.BorderSizePixel = 0
inputFrame.Parent = mainFrame

local inputFrameCorner = Instance.new("UICorner")
inputFrameCorner.CornerRadius = UDim.new(0, 12)
inputFrameCorner.Parent = inputFrame

local inputBox = Instance.new("TextBox")
inputBox.Size = UDim2.new(1, -10, 1, 0)
inputBox.Position = UDim2.new(0, 5, 0, 0)
inputBox.BackgroundTransparency = 1
inputBox.PlaceholderText = "✏️ Type word manually..."
inputBox.PlaceholderColor3 = currentTheme.Text2
inputBox.Text = ""
inputBox.TextColor3 = currentTheme.Text
inputBox.TextScaled = true
inputBox.Font = Enum.Font.GothamMedium
inputBox.Parent = inputFrame

-- Set word button
local setButton = createButton("⚡ SET WORD", Color3.fromRGB(0, 200, 100), 280, 40)

-- ═══════════════════════════════════════════════════════════════
-- STATS SECTION
-- ═══════════════════════════════════════════════════════════════
local statsFrame = Instance.new("Frame")
statsFrame.Size = UDim2.new(1, -30, 0, 60)
statsFrame.Position = UDim2.new(0, 15, 0, 330)
statsFrame.BackgroundColor3 = currentTheme.Background3
statsFrame.BorderSizePixel = 0
statsFrame.Parent = mainFrame

local statsFrameCorner = Instance.new("UICorner")
statsFrameCorner.CornerRadius = UDim.new(0, 12)
statsFrameCorner.Parent = statsFrame

-- Stats labels
local wpmLabel = Instance.new("TextLabel")
wpmLabel.Size = UDim2.new(0.5, -5, 0.5, -5)
wpmLabel.Position = UDim2.new(0, 5, 0, 5)
wpmLabel.BackgroundTransparency = 1
wpmLabel.Text = "⚡ 0 WPM"
wpmLabel.TextColor3 = currentTheme.Warning
wpmLabel.TextScaled = true
wpmLabel.Font = Enum.Font.GothamBold
wpmLabel.Parent = statsFrame

local accuracyLabel = Instance.new("TextLabel")
accuracyLabel.Size = UDim2.new(0.5, -5, 0.5, -5)
accuracyLabel.Position = UDim2.new(0.5, 5, 0, 5)
accuracyLabel.BackgroundTransparency = 1
accuracyLabel.Text = "🎯 100%"
accuracyLabel.TextColor3 = currentTheme.Success
accuracyLabel.TextScaled = true
accuracyLabel.Font = Enum.Font.GothamBold
accuracyLabel.Parent = statsFrame

local wordsLabel = Instance.new("TextLabel")
wordsLabel.Size = UDim2.new(0.5, -5, 0.5, -5)
wordsLabel.Position = UDim2.new(0, 5, 0.5, 0)
wordsLabel.BackgroundTransparency = 1
wordsLabel.Text = "📝 0 words"
wordsLabel.TextColor3 = currentTheme.Accent2
wordsLabel.TextScaled = true
wordsLabel.Font = Enum.Font.GothamBold
wordsLabel.Parent = statsFrame

local timeLabel = Instance.new("TextLabel")
timeLabel.Size = UDim2.new(0.5, -5, 0.5, -5)
timeLabel.Position = UDim2.new(0.5, 5, 0.5, 0)
timeLabel.BackgroundTransparency = 1
timeLabel.Text = "⏱️ 0:00"
timeLabel.TextColor3 = currentTheme.Text2
timeLabel.TextScaled = true
timeLabel.Font = Enum.Font.GothamBold
timeLabel.Parent = statsFrame

-- ═══════════════════════════════════════════════════════════════
-- SETTINGS SECTION
-- ═══════════════════════════════════════════════════════════════
local settingsFrame = Instance.new("Frame")
settingsFrame.Size = UDim2.new(1, -30, 0, 80)
settingsFrame.Position = UDim2.new(0, 15, 0, 400)
settingsFrame.BackgroundColor3 = currentTheme.Background3
settingsFrame.BorderSizePixel = 0
settingsFrame.Parent = mainFrame

local settingsFrameCorner = Instance.new("UICorner")
settingsFrameCorner.CornerRadius = UDim.new(0, 12)
settingsFrameCorner.Parent = settingsFrame

-- Toggle buttons
local function createToggle(text, setting, yPos)
    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.new(0.5, -8, 0, 30)
    toggle.Position = UDim2.new(0, 5, 0, yPos)
    toggle.BackgroundColor3 = Settings[setting] and currentTheme.Success or currentTheme.Error
    toggle.Text = text .. ": " .. tostring(Settings[setting])
    toggle.TextColor3 = Color3.new(1, 1, 1)
    toggle.TextScaled = true
    toggle.Font = Enum.Font.GothamBold
    toggle.Parent = settingsFrame
    
    local toggleCorner = Instance.new("UICorner")
    toggleCorner.CornerRadius = UDim.new(0, 8)
    toggleCorner.Parent = toggle
    
    toggle.MouseButton1Click:Connect(function()
        Settings[setting] = not Settings[setting]
        toggle.BackgroundColor3 = Settings[setting] and currentTheme.Success or currentTheme.Error
        toggle.Text = text .. ": " .. tostring(Settings[setting])
        playSound("Click")
    end)
    
    return toggle
end

local autoPasteToggle = createToggle("AUTO-PASTE", "AutoPaste", 5)
local soundToggle = createToggle("SOUNDS", "SoundEffects", 40)

-- ═══════════════════════════════════════════════════════════════
-- STATUS BAR
-- ═══════════════════════════════════════════════════════════════
local statusFrame = Instance.new("Frame")
statusFrame.Size = UDim2.new(1, -30, 0, 30)
statusFrame.Position = UDim2.new(0, 15, 0, 490)
statusFrame.BackgroundColor3 = currentTheme.Background3
statusFrame.BorderSizePixel = 0
statusFrame.Parent = mainFrame

local statusFrameCorner = Instance.new("UICorner")
statusFrameCorner.CornerRadius = UDim.new(0, 10)
statusFrameCorner.Parent = statusFrame

local statusDot = Instance.new("Frame")
statusDot.Size = UDim2.new(0, 10, 0, 10)
statusDot.Position = UDim2.new(0, 10, 0.5, -5)
statusDot.BackgroundColor3 = currentTheme.Success
statusDot.BorderSizePixel = 0
statusDot.Parent = statusFrame

local statusDotCorner = Instance.new("UICorner")
statusDotCorner.CornerRadius = UDim.new(1, 0)
statusDotCorner.Parent = statusDot

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -30, 1, 0)
statusLabel.Position = UDim2.new(0, 25, 0, 0)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "● READY"
statusLabel.TextColor3 = currentTheme.Text2
statusLabel.TextScaled = true
statusLabel.Font = Enum.Font.GothamMedium
statusLabel.Parent = statusFrame

-- ═══════════════════════════════════════════════════════════════
-- SAVE/RESET BUTTONS
-- ═══════════════════════════════════════════════════════════════
local saveButton = createButton("💾 SAVE SETTINGS", Color3.fromRGB(150, 100, 255), 530, 30)
local resetButton = createButton("🔄 RESET STATS", Color3.fromRGB(255, 100, 0), 565, 30)

-- ═══════════════════════════════════════════════════════════════
-- FUNCTIONS
-- ═══════════════════════════════════════════════════════════════
local function updateStatus(text, color)
    statusLabel.Text = text
    statusLabel.TextColor3 = color or currentTheme.Text2
    statusDot.BackgroundColor3 = color or currentTheme.Success
    
    -- Pulse animation
    TweenService:Create(statusDot, TweenInfo.new(0.3), {Size = UDim2.new(0, 15, 0, 15)}):Play()
    wait(0.15)
    TweenService:Create(statusDot, TweenInfo.new(0.3), {Size = UDim2.new(0, 10, 0, 10)}):Play()
end

local function autoPaste(word)
    if not Settings.AutoPaste then return false end
    
    -- Try to find and use chat
    local chatFrame = player.PlayerGui:FindFirstChild("Chat")
    if chatFrame then
        local chatBar = chatFrame:FindFirstChild("Frame")
        if chatBar then
            local textBox = chatBar:FindFirstChild("TextBox")
            if textBox then
                textBox.Text = word
                textBox:CaptureFocus()
                wait(0.1)
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
                return true
            end
        end
    end
    
    -- Fallback to clipboard
    local clipboardGui = Instance.new("ScreenGui")
    clipboardGui.Parent = player.PlayerGui
    
    local tempTextBox = Instance.new("TextBox")
    tempTextBox.Text = word
    tempTextBox.TextEditable = true
    tempTextBox.Visible = false
    tempTextBox.Parent = clipboardGui
    
    tempTextBox:CaptureFocus()
    tempTextBox:SelectAll()
    
    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.C, false, game)
    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.C, false, game)
    
    wait(0.1)
    clipboardGui:Destroy()
    return false
end

-- ═══════════════════════════════════════════════════════════════
-- BUTTON ACTIONS
-- ═══════════════════════════════════════════════════════════════
copyButton.MouseButton1Click:Connect(function()
    local word = wordLabel.Text
    if word ~= "🎯 Waiting for word..." and word ~= "" then
        local pasted = autoPaste(word)
        if pasted then
            updateStatus("✅ PASTED: " .. word, currentTheme.Success)
            playSound("Success")
        else
            updateStatus("📋 COPIED: " .. word, currentTheme.Warning)
            playSound("Click")
        end
    else
        updateStatus("❌ NO WORD AVAILABLE", currentTheme.Error)
        playSound("Error")
    end
end)

setButton.MouseButton1Click:Connect(function()
    local manualWord = inputBox.Text:gsub("%s+", "")
    if manualWord ~= "" then
        wordLabel.Text = manualWord
        wordLabel.TextColor3 = currentTheme.Success
        Settings.LastWord = manualWord
        inputBox.Text = ""
        updateStatus("✅ WORD SET: " .. manualWord, currentTheme.Success)
        playSound("Success")
        
        if Settings.AutoPaste then
            autoPaste(manualWord)
        end
    end
end)

saveButton.MouseButton1Click:Connect(function()
    SaveSettings()
    updateStatus("💾 SETTINGS SAVED", currentTheme.Success)
    playSound("Success")
end)

resetButton.MouseButton1Click:Connect(function()
    wpmLabel.Text = "⚡ 0 WPM"
    accuracyLabel.Text = "🎯 100%"
    wordsLabel.Text = "📝 0 words"
    timeLabel.Text = "⏱️ 0:00"
    updateStatus("🔄 STATS RESET", currentTheme.Warning)
    playSound("Click")
end)

closeButton.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
    playSound("Click")
end)

-- ═══════════════════════════════════════════════════════════════
-- KEYBOARD CONTROLS
-- ═══════════════════════════════════════════════════════════════
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == Enum.KeyCode.F then
        mainFrame.Visible = not mainFrame.Visible
        if mainFrame.Visible then
            updateStatus("● READY", currentTheme.Success)
        end
        playSound("Click")
    end
    
    if input.KeyCode == Enum.KeyCode.E and mainFrame.Visible then
        -- Quick copy with E
        local word = wordLabel.Text
        if word ~= "🎯 Waiting for word..." then
            autoPaste(word)
            updateStatus("⚡ QUICK PASTE: " .. word, currentTheme.Success)
        end
    end
end)

-- ═══════════════════════════════════════════════════════════════
-- WORD DETECTION SYSTEM
-- ═══════════════════════════════════════════════════════════════
local lastDetectedWord = ""
local detectionCooldown = 0

RunService.RenderStepped:Connect(function(dt)
    detectionCooldown = detectionCooldown + dt
    
    if detectionCooldown > 0.5 and mainFrame.Visible then
        detectionCooldown = 0
        
        -- Search for words in game UI
        for _, v in ipairs(game:GetService("CoreGui"):GetDescendants()) do
            if v:IsA("TextLabel") or v:IsA("TextButton") then
                if v.Text and v.Text:match("^%a+$") and #v.Text > 2 and v.Visible then
                    if v.Text ~= lastDetectedWord and v.Text ~= wordLabel.Text then
                        -- Simulate voice delay
                        wait(Settings.WordDelay)
                        wordLabel.Text = v.Text
                        wordLabel.TextColor3 = currentTheme.Success
                        lastDetectedWord = v.Text
                        
                        updateStatus("🔊 WORD DETECTED: " .. v.Text, currentTheme.Accent2)
                        playSound("Success")
                        
                        if Settings.AutoPaste then
                            autoPaste(v.Text)
                        end
                        break
                    end
                end
            end
        end
    end
end)

-- ═══════════════════════════════════════════════════════════════
-- INITIALIZATION
-- ═══════════════════════════════════════════════════════════════
-- Show notification
game.StarterGui:SetCore("SendNotification", {
    Title = "🐝 Spelling Bee Ultimate",
    Text = "Press F to open the helper!",
    Duration = 5
})

-- Save settings on exit
game:BindToClose(function()
    SaveSettings()
end)

print("✨ Spelling Bee Ultimate v3.0 loaded!")
print("📌 Press F to toggle GUI")
print("📌 Press E for quick paste")

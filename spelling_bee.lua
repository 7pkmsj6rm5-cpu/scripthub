--[[
    Spelling Bee Helper - executor-injected client script
    Target PlaceId: 74779072921656

    Install:
      1. Upload this file to a GitHub repository as spelling_bee.lua.
      2. Copy its raw.githubusercontent.com URL into the loader template.
      3. Run the loader in your executor while inside the target game.

    Compatibility depends on executor APIs and the live game's current structure.
    The game-specific remote protocol below is based on the reference script
    supplied in the conversation and is not guaranteed to remain unchanged.
]]
print("SPELLING BEE SCRIPT STARTED")

local Players = game:GetService("Players")
local player = Players.LocalPlayer

print("Player:", player and player.Name or "NOT FOUND")
print("Place ID:", game.PlaceId)

if not player then
    warn("LocalPlayer unavailable")
    return
end

print("GUI INITIALIZATION STARTING")
if not game or game.PlaceId ~= 74779072921656 then
    warn("[Spelling Bee Helper] Join the supported Spelling Bee game first.")
    return
end

local ENV = (getgenv and getgenv()) or _G
if ENV.SpellingBeeHelperRunning then
    warn("[Spelling Bee Helper] Already running.")
    return
end
ENV.SpellingBeeHelperRunning = true

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

local player = Players.LocalPlayer
local oldGui = nil

local function cleanup()
    ENV.SpellingBeeHelperRunning = false
    if oldGui then pcall(function() oldGui:Destroy() end) end
end

-- Executor UI parent: CoreGui first, then PlayerGui.
local gui = Instance.new("ScreenGui")
gui.Name = "SpellingBeeHelper"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
oldGui = gui

local parented = pcall(function()
    gui.Parent = game:GetService("CoreGui")
end)
if not parented then
    local pg = player:FindFirstChildOfClass("PlayerGui")
        or player:WaitForChild("PlayerGui")
    gui.Parent = pg
end

local C = {
    bg = Color3.fromRGB(18, 19, 27),
    panel = Color3.fromRGB(29, 31, 43),
    panel2 = Color3.fromRGB(40, 42, 58),
    accent = Color3.fromRGB(137, 112, 255),
    text = Color3.fromRGB(245, 245, 255),
    muted = Color3.fromRGB(165, 168, 188),
    good = Color3.fromRGB(103, 225, 157),
    bad = Color3.fromRGB(255, 125, 125)
}

local function make(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local main = make("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(310, 365),
    Position = UDim2.new(0.5, -155, 0.5, -182),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0
}, gui)
make("UICorner", {CornerRadius = UDim.new(0, 13)}, main)
make("UIStroke", {Color = C.accent, Thickness = 1.4, Transparency = 0.15}, main)

local top = make("Frame", {
    Size = UDim2.new(1, 0, 0, 43),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, main)
make("UICorner", {CornerRadius = UDim.new(0, 13)}, top)
make("Frame", {
    Position = UDim2.new(0, 0, 1, -12),
    Size = UDim2.new(1, 0, 0, 12),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, top)

make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(14, 0),
    Size = UDim2.new(1, -90, 1, 0),
    Font = Enum.Font.GothamBold,
    Text = "SPELLING BEE  /  HELPER",
    TextColor3 = C.text,
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Left
}, top)

local close = make("TextButton", {
    Position = UDim2.new(1, -38, 0, 8),
    Size = UDim2.fromOffset(27, 27),
    BackgroundColor3 = C.panel2,
    Text = "×",
    TextColor3 = C.text,
    Font = Enum.Font.GothamBold,
    TextSize = 19,
    AutoButtonColor = true
}, top)
make("UICorner", {CornerRadius = UDim.new(0, 7)}, close)

local function textLabel(parent, text, x, y, w, h, size, color, bold)
    return make("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(x, y),
        Size = UDim2.fromOffset(w, h),
        Font = bold and Enum.Font.GothamBold or Enum.Font.GothamMedium,
        Text = text,
        TextColor3 = color or C.text,
        TextSize = size or 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true
    }, parent)
end

local status = textLabel(main, "● Waiting for a word", 15, 54, 280, 20, 11, C.good, true)
textLabel(main, "DETECTED WORD", 15, 85, 280, 16, 10, C.muted, true)

local wordBox = make("TextBox", {
    Position = UDim2.fromOffset(15, 105),
    Size = UDim2.fromOffset(280, 48),
    BackgroundColor3 = C.panel,
    Text = "Waiting...",
    TextColor3 = C.accent,
    PlaceholderText = "The detected word appears here",
    PlaceholderColor3 = C.muted,
    Font = Enum.Font.GothamBold,
    TextSize = 21,
    ClearTextOnFocus = false,
    TextEditable = false
}, main)
make("UICorner", {CornerRadius = UDim.new(0, 9)}, wordBox)

local function newButton(text, x, y, w, h)
    local b = make("TextButton", {
        Position = UDim2.fromOffset(x, y),
        Size = UDim2.fromOffset(w, h),
        BackgroundColor3 = C.panel2,
        Text = text,
        TextColor3 = C.text,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        AutoButtonColor = true
    }, main)
    make("UICorner", {CornerRadius = UDim.new(0, 8)}, b)
    return b
end

local copyBtn = newButton("COPY WORD", 15, 164, 135, 31)
local autoBtn = newButton("AUTO ANSWER: ON", 160, 164, 135, 31)

textLabel(main, "TYPING SPEED", 15, 210, 150, 16, 10, C.muted, true)
local speedText = textLabel(main, "5 / 10", 240, 210, 55, 16, 10, C.text, true)
local minus = newButton("−", 15, 231, 35, 29)
local plus = newButton("+", 260, 231, 35, 29)
local speedTrack = make("Frame", {
    Position = UDim2.fromOffset(60, 242),
    Size = UDim2.fromOffset(190, 7),
    BackgroundColor3 = C.panel2,
    BorderSizePixel = 0
}, main)
make("UICorner", {CornerRadius = UDim.new(1, 0)}, speedTrack)
local speedFill = make("Frame", {
    Size = UDim2.new(0.5, 0, 1, 0),
    BackgroundColor3 = C.accent,
    BorderSizePixel = 0
}, speedTrack)
make("UICorner", {CornerRadius = UDim.new(1, 0)}, speedFill)

textLabel(main, "DIFFICULTY PRESET", 15, 273, 150, 16, 10, C.muted, true)
local diffBtn = newButton("NORMAL  ›", 160, 267, 135, 30)
local footer = textLabel(main, "Game integration: checking...", 15, 311, 280, 38, 10, C.muted, false)

local state = {
    enabled = true,
    auto = true,
    speed = 5,
    difficulty = "Normal",
    word = "",
    busy = false,
    lastSound = nil
}

local function setStatus(message, color)
    status.Text = "● " .. message
    status.TextColor3 = color or C.good
end

local function updateSpeed()
    speedText.Text = tostring(state.speed) .. " / 10"
    speedFill.Size = UDim2.new(state.speed / 10, 0, 1, 0)
end

minus.MouseButton1Click:Connect(function()
    state.speed = math.max(1, state.speed - 1)
    updateSpeed()
end)
plus.MouseButton1Click:Connect(function()
    state.speed = math.min(10, state.speed + 1)
    updateSpeed()
end)

local modes = {"Normal", "Hard", "Expert"}
diffBtn.MouseButton1Click:Connect(function()
    local index = table.find(modes, state.difficulty) or 1
    state.difficulty = modes[index % #modes + 1]
    diffBtn.Text = string.upper(state.difficulty) .. "  ›"
end)

local function copyWord()
    if state.word == "" then
        setStatus("No word to copy yet", C.bad)
        return
    end
    if type(setclipboard) == "function" then
        local ok = pcall(setclipboard, state.word)
        setStatus(ok and "Word copied to clipboard" or "Clipboard call failed",
            ok and C.good or C.bad)
    else
        setStatus("Executor does not expose setclipboard", C.bad)
    end
end
copyBtn.MouseButton1Click:Connect(copyWord)

autoBtn.MouseButton1Click:Connect(function()
    state.auto = not state.auto
    autoBtn.Text = "AUTO ANSWER: " .. (state.auto and "ON" or "OFF")
    setStatus(state.auto and "Auto answer enabled" or "Auto answer paused",
        state.auto and C.good or C.muted)
end)

-- Dragging the window.
do
    local dragging, dragInput, dragStart, startPos
    top.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    top.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input == dragInput then
            local delta = input.Position - dragStart
            main.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
end

local function closeGui()
    cleanup()
end
close.MouseButton1Click:Connect(closeGui)

-- Read exposed word tables from the game modules.
local wordByAsset = {}
local wordById = {}

local function normalizeAsset(value)
    local digits = tostring(value or ""):match("%d+")
    return digits or tostring(value or "")
end

local function walkData(value)
    if type(value) ~= "table" then return end
    local word = value.word
    local id = value.id
    if type(word) == "string" then
        word = word:lower()
        if id ~= nil then
            wordById[tostring(id)] = word
            wordByAsset[normalizeAsset(id)] = word
        end
        local soundId = value.soundId or value.SoundId
            or value.sound or value.audio
        if soundId ~= nil then
            wordByAsset[normalizeAsset(soundId)] = word
        end
    end
    for _, child in pairs(value) do
        if type(child) == "table" then walkData(child) end
    end
end

local function loadWordTables()
    local modules = ReplicatedStorage:FindFirstChild("Modules")
    local data = modules and modules:FindFirstChild("Data")
    if not data then
        footer.Text = "WordData folder not found in ReplicatedStorage.Modules.Data"
        return
    end

    local loaded = 0
    for _, module in ipairs(data:GetChildren()) do
        if module:IsA("ModuleScript") and module.Name:find("WordData") then
            local ok, result = pcall(require, module)
            if ok and type(result) == "table" then
                walkData(result)
                loaded += 1
            end
        end
    end
    footer.Text = ("Loaded %d word module(s); %d word IDs mapped."):format(
        loaded, (function()
            local n = 0
            for _ in pairs(wordById) do n += 1 end
            return n
        end)()
    )
end

loadWordTables()

-- Locate the named remote described by the user's reference script.
local submitRemote
for _, obj in ipairs(ReplicatedStorage:GetDescendants()) do
    if obj.Name == "SubmitAnswer"
        and (obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction")) then
        submitRemote = obj
        break
    end
end

local function submitWord(word)
    if not state.auto or state.busy or not submitRemote then return end
    state.busy = true
    task.spawn(function()
        local ok, err = pcall(function()
            -- Protocol inferred from the reference script: "Type" per letter,
            -- followed by "Submit" with the completed word.
            for i = 1, #word do
                if not state.auto or not ENV.SpellingBeeHelperRunning then
                    return
                end
                local letter = word:sub(i, i)
                local delaySeconds = 0.30 - (state.speed * 0.025)
                if state.difficulty == "Hard" then
                    delaySeconds = delaySeconds * 0.85
                elseif state.difficulty == "Expert" then
                    delaySeconds = delaySeconds * 0.70
                end
                delaySeconds = math.max(0.025, delaySeconds)

                if submitRemote:IsA("RemoteEvent") then
                    submitRemote:FireServer("Type", letter)
                else
                    submitRemote:InvokeServer("Type", letter)
                end
                task.wait(delaySeconds)
            end

            task.wait(0.12)
            if submitRemote:IsA("RemoteEvent") then
                submitRemote:FireServer("Submit", word)
            else
                submitRemote:InvokeServer("Submit", word)
            end
        end)
        state.busy = false
        if ok then
            setStatus("Answer request sent (game acceptance unconfirmed)", C.good)
        else
            setStatus("Submission call failed: " .. tostring(err), C.bad)
        end
    end)
end

local function onWordDetected(word, source)
    if type(word) ~= "string" or word == "" then return end
    word = word:lower()
    if state.word == word then return end

    state.word = word
    wordBox.Text = word
    setStatus("Word detected via " .. source, C.good)

    if state.auto then
        if submitRemote then
            submitWord(word)
        else
            setStatus("Word found; SubmitAnswer remote not found", C.bad)
        end
    end
end

-- Detect the reference sound name and resolve SoundId through loaded word data.
local function inspectSound(sound)
    if not sound:IsA("Sound") or sound.Name ~= "WordSound_Normal" then return end
    if not sound.IsPlaying then return end

    local asset = normalizeAsset(sound.SoundId)
    if asset == state.lastSound then return end
    state.lastSound = asset

    local word = wordByAsset[asset] or wordById[asset]
    if word then
        onWordDetected(word, "game audio")
    else
        setStatus("Word sound heard; asset ID not mapped", C.bad)
    end
end

task.spawn(function()
    while ENV.SpellingBeeHelperRunning do
        for _, obj in ipairs(SoundService:GetDescendants()) do
            pcall(inspectSound, obj)
        end
        task.wait(0.15)
    end
end)

-- Also monitor newly-added sounds in case the game creates them dynamically.
SoundService.DescendantAdded:Connect(function(obj)
    task.wait(0.05)
    pcall(inspectSound, obj)
end)

if submitRemote then
    footer.Text = footer.Text .. "\nSubmitAnswer remote found."
else
    footer.Text = footer.Text .. "\nSubmitAnswer remote not found."
end

print("[Spelling Bee Helper] Loaded. Game protocol requires live testing.")

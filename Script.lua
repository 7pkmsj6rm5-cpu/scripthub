
--[[
    VARO GALAXY HUB
    Version: 1.0.0
    Executor-compatible visual dashboard
    All gameplay-related controls are visual indicators only.
]]

-- SERVICES
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local old = CoreGui:FindFirstChild("VAROGalaxyHub")
if old then old:Destroy() end

-- COLORS
local C = {
    bg = Color3.fromRGB(8, 7, 17),
    panel = Color3.fromRGB(17, 13, 31),
    card = Color3.fromRGB(28, 21, 46),
    purple = Color3.fromRGB(135, 75, 255),
    pink = Color3.fromRGB(205, 65, 180),
    crimson = Color3.fromRGB(220, 45, 85),
    white = Color3.fromRGB(245, 240, 255),
    muted = Color3.fromRGB(155, 145, 175),
    green = Color3.fromRGB(80, 220, 145)
}

local function tween(obj, props, duration)
    TweenService:Create(
        obj,
        TweenInfo.new(duration or 0.2, Enum.EasingStyle.Quart,
            Enum.EasingDirection.Out),
        props
    ):Play()
end

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 10)
    c.Parent = obj
end

local function outline(obj, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color or C.purple
    s.Thickness = thickness or 1
    s.Transparency = 0.2
    s.Parent = obj
end

local function new(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

-- GUI ROOT
local gui = new("ScreenGui", {
    Name = "VAROGalaxyHub",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, CoreGui)

-- GALAXY LAUNCHER
local launcher = new("TextButton", {
    Name = "GalaxyLauncher",
    Size = UDim2.fromOffset(62, 62),
    Position = UDim2.new(0, 25, 0.5, -31),
    BackgroundColor3 = C.bg,
    Text = "✦",
    TextSize = 35,
    TextColor3 = C.white,
    Font = Enum.Font.GothamBold,
    AutoButtonColor = false
}, gui)

corner(launcher, 100)
outline(launcher, C.purple, 2)

local launcherGradient = new("UIGradient", {
    Color = ColorSequence.new(C.purple, C.crimson),
    Rotation = 45
}, launcher)

-- MAIN WINDOW
local main = new("Frame", {
    Name = "MainWindow",
    Size = UDim2.fromOffset(760, 490),
    Position = UDim2.new(0.5, -380, 0.5, -245),
    BackgroundColor3 = C.bg,
    Visible = false,
    ClipsDescendants = true
}, gui)

corner(main, 17)
outline(main, C.purple, 1.5)

local backgroundGradient = new("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 12, 58)),
        ColorSequenceKeypoint.new(0.5, C.bg),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(45, 12, 42))
    }),
    Rotation = 35
}, main)

-- GALAXY STARS
for i = 1, 40 do
    local star = new("Frame", {
        Size = UDim2.fromOffset(math.random(2, 4), math.random(2, 4)),
        Position = UDim2.new(math.random(), 0, math.random(), 0),
        BackgroundColor3 = C.white,
        BackgroundTransparency = math.random(20, 70) / 100,
        BorderSizePixel = 0,
        ZIndex = 0
    }, main)
    corner(star, 10)
end

task.spawn(function()
    while gui.Parent do
        tween(backgroundGradient, {Rotation = 395}, 22)
        task.wait(22)
    end
end)

-- HEADER
local header = new("Frame", {
    Size = UDim2.new(1, 0, 0, 68),
    BackgroundColor3 = C.panel,
    BackgroundTransparency = 0.12,
    ZIndex = 2
}, main)

local title = new("TextLabel", {
    Position = UDim2.fromOffset(20, 7),
    Size = UDim2.new(0, 390, 0, 30),
    BackgroundTransparency = 1,
    Text = "✦ VARO GALAXY HUB",
    TextColor3 = C.white,
    Font = Enum.Font.GothamBold,
    TextSize = 23,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 3
}, header)

local subtitle = new("TextLabel", {
    Position = UDim2.fromOffset(22, 39),
    Size = UDim2.new(0, 400, 0, 17),
    BackgroundTransparency = 1,
    Text = "GALACTIC CONTROL CENTER  •  v1.0.0",
    TextColor3 = C.muted,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 3
}, header)

local close = new("TextButton", {
    Size = UDim2.fromOffset(38, 38),
    Position = UDim2.new(1, -51, 0, 14),
    BackgroundColor3 = C.crimson,
    Text = "×",
    TextColor3 = C.white,
    TextSize = 25,
    Font = Enum.Font.GothamBold,
    ZIndex = 4
}, header)
corner(close, 10)

-- SIDEBAR
local sidebar = new("ScrollingFrame", {
    Position = UDim2.fromOffset(12, 80),
    Size = UDim2.new(0, 190, 1, -94),
    BackgroundColor3 = C.panel,
    BackgroundTransparency = 0.08,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = C.purple,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new()
}, main)
corner(sidebar, 12)

local sideLayout = new("UIListLayout", {
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder
}, sidebar)

new("UIPadding", {
    PaddingTop = UDim.new(0, 10),
    PaddingLeft = UDim.new(0, 8),
    PaddingRight = UDim.new(0, 8),
    PaddingBottom = UDim.new(0, 10)
}, sidebar)

-- CONTENT
local content = new("Frame", {
    Position = UDim2.fromOffset(214, 80),
    Size = UDim2.new(1, -226, 1, -94),
    BackgroundColor3 = C.panel,
    BackgroundTransparency = 0.08
}, main)
corner(content, 12)

local pageTitle = new("TextLabel", {
    Position = UDim2.fromOffset(18, 12),
    Size = UDim2.new(1, -36, 0, 30),
    BackgroundTransparency = 1,
    Text = "DASHBOARD",
    TextColor3 = C.white,
    Font = Enum.Font.GothamBold,
    TextSize = 21,
    TextXAlignment = Enum.TextXAlignment.Left
}, content)

local pageDescription = new("TextLabel", {
    Position = UDim2.fromOffset(18, 42),
    Size = UDim2.new(1, -36, 0, 22),
    BackgroundTransparency = 1,
    Text = "Welcome to your galaxy.",
    TextColor3 = C.muted,
    Font = Enum.Font.Gotham,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left
}, content)

local page = new("ScrollingFrame", {
    Position = UDim2.fromOffset(12, 75),
    Size = UDim2.new(1, -24, 1, -87),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = C.purple,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new()
}, content)

local pageLayout = new("UIListLayout", {
    Padding = UDim.new(0, 9),
    SortOrder = Enum.SortOrder.LayoutOrder
}, page)

new("UIPadding", {
    PaddingBottom = UDim.new(0, 12),
    PaddingRight = UDim.new(0, 5)
}, page)

-- PAGE HELPERS
local function clearPage()
    for _, child in ipairs(page:GetChildren()) do
        if child ~= pageLayout and child.Name ~= "UIPadding" then
            child:Destroy()
        end
    end
end

local function section(text)
    new("TextLabel", {
        Size = UDim2.new(1, -5, 0, 27),
        BackgroundTransparency = 1,
        Text = string.upper(text),
        TextColor3 = C.purple,
        TextSize = 12,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    }, page)
end

local function infoCard(text, detail)
    local row = new("Frame", {
        Size = UDim2.new(1, -5, 0, 57),
        BackgroundColor3 = C.card
    }, page)
    corner(row, 9)

    new("TextLabel", {
        Position = UDim2.fromOffset(12, 6),
        Size = UDim2.new(1, -24, 0, 23),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = C.white,
        TextSize = 13,
        Font = Enum.Font.GothamSemibold,
        TextXAlignment = Enum.TextXAlignment.Left
    }, row)

    new("TextLabel", {
        Position = UDim2.fromOffset(12, 29),
        Size = UDim2.new(1, -24, 0, 18),
        BackgroundTransparency = 1,
        Text = detail or "Visual setting only",
        TextColor3 = C.muted,
        TextSize = 10,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left
    }, row)
end

-- VISUAL TOGGLES
local function makeToggle(name, initial)
    local row = new("Frame", {
        Size = UDim2.new(1, -5, 0, 48),
        BackgroundColor3 = C.card
    }, page)
    corner(row, 9)

    new("TextLabel", {
        Position = UDim2.fromOffset(12, 0),
        Size = UDim2.new(1, -90, 1, 0),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = C.white,
        TextSize = 12,
        Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left
    }, row)

    local enabled = initial or false

    local button = new("TextButton", {
        Size = UDim2.fromOffset(53, 26),
        Position = UDim2.new(1, -65, 0.5, -13),
        BackgroundColor3 = enabled and C.purple or Color3.fromRGB(65, 55, 80),
        Text = enabled and "ON" or "OFF",
        TextColor3 = C.white,
        TextSize = 10,
        Font = Enum.Font.GothamBold
    }, row)
    corner(button, 20)

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        button.Text = enabled and "ON" or "OFF"
        tween(button, {
            BackgroundColor3 = enabled and C.purple
                or Color3.fromRGB(65, 55, 80)
        }, 0.18)
    end)
end

-- VISUAL SLIDERS
local function makeSlider(name, minimum, maximum, default)
    local row = new("Frame", {
        Size = UDim2.new(1, -5, 0, 70),
        BackgroundColor3 = C.card
    }, page)
    corner(row, 9)

    local label = new("TextLabel", {
        Position = UDim2.fromOffset(12, 5),
        Size = UDim2.new(1, -70, 0, 22),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = C.white,
        TextSize = 12,
        Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left
    }, row)

    local valueLabel = new("TextLabel", {
        Position = UDim2.new(1, -58, 0, 5),
        Size = UDim2.fromOffset(46, 22),
        BackgroundTransparency = 1,
        TextColor3 = C.purple,
        TextSize = 12,
        Font = Enum.Font.GothamBold
    }, row)

    local bar = new("Frame", {
        Position = UDim2.fromOffset(12, 40),
        Size = UDim2.new(1, -24, 0, 8),
        BackgroundColor3 = Color3.fromRGB(65, 55, 80)
    }, row)
    corner(bar, 10)

    local fill = new("Frame", {
        Size = UDim2.new(0, 0, 1, 0),
        BackgroundColor3 = C.purple
    }, bar)
    corner(fill, 10)

    local current = default
    local dragging = false

    local function update(value)
        current = math.clamp(
            math.floor(value + 0.5), minimum, maximum
        )
        valueLabel.Text = tostring(current)
        tween(fill, {
            Size = UDim2.new(
                (current - minimum) / (maximum - minimum), 0, 1, 0
            )
        }, 0.08)
    end

    local function updateFromInput(input)
        local ratio = math.clamp(
            (input.Position.X - bar.AbsolutePosition.X)
            / bar.AbsoluteSize.X, 0, 1
        )
        update(minimum + ratio * (maximum - minimum))
    end

    update(default)

    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            updateFromInput(input)
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            updateFromInput(input)
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

-- CATEGORY DATA
local categories = {
    Combat = {
        "Reach",
        "Health Bar Above Players",
        "Damage Multiplier"
    },
    Movement = {
        "Speed"
    },
    Spear = {
        "Spear Swap",
        "D-Tap"
    },
    Cart = {
        "Auto Xbox Cart",
        "Auto Instant Cart"
    },
    Mace = {
        "Auto Mace",
        "Auto Elytra",
        "Auto Trident Mace"
    },
    Extra = {
        "Auto Totem",
        "Auto Potion",
        "Auto Eat",
        "Auto Stun Slam"
    }
}

local expanded = {}
local selected = "Dashboard"
local sidebarButtons = {}

local function dashboard()
    clearPage()
    pageTitle.Text = "DASHBOARD"
    pageDescription.Text = "Your VARO galaxy control center."

    section("SYSTEM OVERVIEW")
    infoCard("VARO GALAXY HUB", "Version 1.0.0 • Visual-only interface")
    infoCard("INTERFACE STATUS", "All dashboard modules are loaded")
    infoCard("LOCAL PLAYER", player.DisplayName)

    section("QUICK SETTINGS")
    makeToggle("Galaxy background animation", true)
    makeToggle("Launcher glow", true)
    makeToggle("Compact visual layout", false)
    makeSlider("Interface animation speed", 1, 10, 5)
end

local function categoryPage(category, option)
    clearPage()
    pageTitle.Text = string.upper(category)
    pageDescription.Text = option or "Select a visual setting."

    section("CATEGORY CONTROLS")

    if option then
        infoCard(option, "Display indicator • No gameplay action")
        makeToggle(option .. " indicator", false)
        makeSlider("Display intensity", 0, 100, 75)

        if option == "Health Bar Above Players" then
            section("HEALTH BAR PREVIEW")

            local preview = new("Frame", {
                Size = UDim2.new(1, -5, 0, 65),
                BackgroundColor3 = C.card
            }, page)
            corner(preview, 9)

            new("TextLabel", {
                Position = UDim2.fromOffset(12, 5),
                Size = UDim2.new(1, -24, 0, 20),
                BackgroundTransparency = 1,
                Text = "PLAYER PREVIEW • 100 HP",
                TextColor3 = C.white,
                TextSize = 11,
                Font = Enum.Font.GothamBold,
                TextXAlignment = Enum.TextXAlignment.Left
            }, preview)

            local bar = new("Frame", {
                Position = UDim2.fromOffset(12, 34),
                Size = UDim2.new(1, -24, 0, 10),
                BackgroundColor3 = Color3.fromRGB(65, 55, 80)
            }, preview)
            corner(bar, 8)

            local health = new("Frame", {
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundColor3 = C.green
            }, bar)
            corner(health, 8)
        end
    else
        for _, optionName in ipairs(categories[category] or {}) do
            makeToggle(optionName .. " indicator", false)
        end
    end

    section("VISUAL CONFIGURATION")
    makeSlider("Animation intensity", 1, 10, 5)
end

-- SIDEBAR BUTTONS
local function makeNavButton(text, order, callback, indent)
    local button = new("TextButton", {
        Size = UDim2.new(1, 0, 0, indent and 34 or 42),
        BackgroundColor3 = C.panel,
        Text = (indent and "      " or "   ") .. text,
        TextColor3 = indent and C.muted or C.white,
        TextSize = indent and 11 or 12,
        Font = Enum.Font.GothamSemibold,
        TextXAlignment = Enum.TextXAlignment.Left,
        LayoutOrder = order,
        AutoButtonColor = false
    }, sidebar)
    corner(button, 8)

    button.MouseButton1Click:Connect(callback)
    sidebarButtons[#sidebarButtons + 1] = button

    return button
end

local function refreshSidebar()
    for _, button in ipairs(sidebar:GetChildren()) do
        if button:IsA("TextButton") then
            button:Destroy()
        end
    end

    sidebarButtons = {}
    local order = 1

    makeNavButton("✦  Dashboard", order, function()
        selected = "Dashboard"
        dashboard()
        refreshSidebar()
    end)
    order = order + 1

    for category, options in pairs(categories) do
        local currentCategory = category
        local arrow = expanded[currentCategory] and "▾" or "▸"

        makeNavButton(arrow .. "  " .. currentCategory, order, function()
            expanded[currentCategory] = not expanded[currentCategory]
            selected = currentCategory
            categoryPage(currentCategory)
            refreshSidebar()
        end)
        order = order + 1

        if expanded[currentCategory] then
            for _, option in ipairs(options) do
                local currentOption = option
                makeNavButton("•  " .. currentOption, order, function()
                    selected = currentCategory
                    categoryPage(currentCategory, currentOption)
                end, true)
                order = order + 1
            end
        end
    end
end

-- INITIALIZE
dashboard()
refreshSidebar()

-- OPEN/CLOSE
local opened = false

local function toggleMenu()
    opened = not opened

    if opened then
        main.Visible = true
        main.Size = UDim2.fromOffset(700, 450)
        tween(main, {
            Size = UDim2.fromOffset(760, 490)
        }, 0.25)
    else
        tween(main, {
            Size = UDim2.fromOffset(700, 450)
        }, 0.2)

        task.delay(0.2, function()
            if not opened then
                main.Visible = false
            end
        end)
    end
end

launcher.MouseButton1Click:Connect(toggleMenu)
close.MouseButton1Click:Connect(toggleMenu)

-- DRAGGING SUPPORT
local function makeDraggable(object, handle)
    local dragging = false
    local startPosition
    local startInput
    local activeInput

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            startInput = input.Position
            startPosition = object.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then
            activeInput = input
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            local delta = input.Position - startInput

            object.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)
end

makeDraggable(main, header)
makeDraggable(launcher, launcher)

print("VARO GALAXY HUB v1.0.0 loaded.")

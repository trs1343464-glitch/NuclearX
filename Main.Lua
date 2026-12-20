-- ☢️ NuclearX V2
-- Interface Edition - Fixed

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Remove old GUI
local old = playerGui:FindFirstChild("NuclearX")
if old then
    old:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "NuclearX"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local red = Color3.fromRGB(190, 25, 35)
local dark = Color3.fromRGB(20, 20, 24)
local gray = Color3.fromRGB(42, 42, 48)
local green = Color3.fromRGB(25, 145, 75)
local white = Color3.fromRGB(255,255,255)

-- Main Window
local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(310, 420)
main.Position = UDim2.new(0.5,-155,0.5,-210)
main.BackgroundColor3 = dark
main.BorderSizePixel = 0
main.Active = true
main.Parent = gui

Instance.new("UICorner",main).CornerRadius =
    UDim.new(0,14)

local stroke = Instance.new("UIStroke")
stroke.Color = red
stroke.Thickness = 2
stroke.Parent = main

-- Header
local header = Instance.new("Frame")
header.Size = UDim2.new(1,0,0,55)
header.BackgroundColor3 = red
header.BorderSizePixel = 0
header.Parent = main

Instance.new("UICorner",header).CornerRadius =
    UDim.new(0,12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-100,1,0)
title.Position = UDim2.fromOffset(12,0)
title.BackgroundTransparency = 1
title.Text = "☢️ NUCLEAR X V2"
title.TextColor3 = white
title.TextSize = 19
title.Font = Enum.Font.GothamBold
title.Parent = header

-- Minimize
local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(35,35)
minimize.Position = UDim2.new(1,-82,0,10)
minimize.Text = "—"
minimize.TextSize = 20
minimize.BackgroundColor3 = dark
minimize.TextColor3 = white
minimize.Parent = header

-- Close
local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35,35)
close.Position = UDim2.new(1,-42,0,10)
close.Text = "X"
close.TextSize = 18
close.BackgroundColor3 = dark
close.TextColor3 = white
close.Parent = header

Instance.new("UICorner",minimize)
Instance.new("UICorner",close)

-- Status
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1,-20,0,25)
status.Position = UDim2.fromOffset(10,57)
status.BackgroundTransparency = 1
status.Text = "STATUS: READY"
status.TextColor3 = green
status.TextSize = 13
status.Font = Enum.Font.GothamBold
status.Parent = main

-- Scroll
local scroll = Instance.new("ScrollingFrame")
scroll.Position = UDim2.fromOffset(10,88)
scroll.Size = UDim2.new(1,-20,1,-98)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 7
scroll.ScrollingDirection = Enum.ScrollingDirection.Y
scroll.Active = true
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.CanvasSize = UDim2.new(0,0,0,0)
scroll.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0,8)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = scroll

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0,5)
padding.PaddingBottom = UDim.new(0,10)
padding.Parent = scroll

-- Features
local features = {
    "🚀 Rocket Simulation",
    "☢️ Nuclear Simulation",
    "⚡ Rocket Speed",
    "⚡ Nuclear Speed",
    "🔄 Ammo Simulation",
    "💰 Money Simulation",
    "🎯 Target Preview",
    "🌪️ Tornado Simulation",
    "📡 Radar Preview",
    "💥 Explosion Effects"
}

local states = {}

local function addFeature(name, index)

    states[name] = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,-5,0,42)
    button.BackgroundColor3 = gray
    button.TextColor3 = white
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Text = name.." [ OFF ]"
    button.LayoutOrder = index
    button.Parent = scroll

    Instance.new("UICorner",button).CornerRadius =
        UDim.new(0,9)

    button.Activated:Connect(function()

        states[name] = not states[name]

        if states[name] then
            button.Text = name.." [ ON ]"
            button.BackgroundColor3 = green
            status.Text = "STATUS: "..name.." ON"
        else
            button.Text = name.." [ OFF ]"
            button.BackgroundColor3 = gray
            status.Text = "STATUS: "..name.." OFF"
        end

    end)
end

for i,name in ipairs(features) do
    addFeature(name,i)
end

-- Reopen Button
local reopen = Instance.new("TextButton")
reopen.Size = UDim2.fromOffset(65,65)
reopen.Position = UDim2.new(0,15,0.5,-32)
reopen.BackgroundColor3 = red
reopen.Text = "☢️"
reopen.TextSize = 30
reopen.Visible = false
reopen.Parent = gui

Instance.new("UICorner",reopen).CornerRadius =
    UDim.new(1,0)

-- Minimize
minimize.Activated:Connect(function()
    main.Visible = false
    reopen.Visible = true
end)

-- Reopen
reopen.Activated:Connect(function()
    main.Visible = true
    reopen.Visible = false
end)

-- Close
close.Activated:Connect(function()
    gui:Destroy()
end)

-- Drag Window
local dragging = false
local dragStart
local startPos

header.InputBegan:Connect(function(input)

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

UIS.InputChanged:Connect(function(input)

    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then

        local delta = input.Position - dragStart

        main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

print("☢️ NuclearX V2 Loaded Successfully")
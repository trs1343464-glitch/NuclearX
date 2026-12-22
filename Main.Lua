-- NuclearX Ultimate
-- Local UI Demo

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "NuclearX"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 390, 0, 440)
main.Position = UDim2.new(0.5, -195, 0.5, -220)
main.BackgroundColor3 = Color3.fromRGB(15, 17, 25)
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(0, 170, 255)
stroke.Thickness = 1.5
stroke.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 50)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "NUCLEARX ULTIMATE"
title.TextColor3 = Color3.fromRGB(0, 190, 255)
title.TextSize = 20
title.Font = Enum.Font.GothamBold
title.Parent = main

local function makeButton(text, y, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -30, 0, 38)
    button.Position = UDim2.new(0, 15, 0, y)
    button.BackgroundColor3 = Color3.fromRGB(28, 34, 48)
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Text = text
    button.Parent = main

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 7)
    c.Parent = button

    button.MouseButton1Click:Connect(callback)
    return button
end

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -30, 0, 35)
status.Position = UDim2.new(0, 15, 0, 65)
status.BackgroundTransparency = 1
status.TextColor3 = Color3.fromRGB(0, 200, 130)
status.Text = "NuclearX Ready"
status.TextSize = 14
status.Font = Enum.Font.Gotham
status.Parent = main

local english = false

makeButton("🌐 العربية / English", 110, function()
    english = not english
    title.Text = english and "NUCLEARX ULTIMATE" or "NuclearX النهائي"
    status.Text = english and "System Ready" or "النظام جاهز"
end)

makeButton("🚀 Missile Calculator", 155, function()
    status.Text = "Missile Calculator: Local Demo"
end)

makeButton("🛡️ Defense Monitor", 200, function()
    status.Text = "Defense Monitor: No game data connected"
end)

makeButton("⚡ Boost Calculator", 245, function()
    status.Text = "Boost Calculator: Ready"
end)

makeButton("👻 Ghost Missile Preview", 290, function()
    status.Text = "Ghost Missile: Visual Preview Only"
end)

makeButton("📊 Island Statistics", 335, function()
    status.Text = "Island Statistics: Local Demo"
end)

makeButton("❌ Close Menu", 380, function()
    gui:Destroy()
end)

-- Drag support
local UserInputService = game:GetService("UserInputService")
local dragging = false
local dragStart
local startPos

main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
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

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)
-- NuclearX V3
-- Standalone GUI + Nuclear Timer

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("NuclearX")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "NuclearX"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(270, 300)
main.Position = UDim2.new(0.5, -135, 0.5, -150)
main.BackgroundColor3 = Color3.fromRGB(18,18,18)
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0,12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,45)
title.BackgroundColor3 = Color3.fromRGB(150,0,0)
title.Text = "☢️ NUCLEARX V3"
title.TextColor3 = Color3.new(1,1,1)
title.TextSize = 20
title.Font = Enum.Font.GothamBold
title.Parent = main

local status = Instance.new("TextLabel")
status.Position = UDim2.fromOffset(10,55)
status.Size = UDim2.new(1,-20,0,35)
status.BackgroundTransparency = 1
status.Text = "SYSTEM READY"
status.TextColor3 = Color3.fromRGB(0,255,120)
status.TextSize = 14
status.Parent = main

local function makeButton(text, y, callback)
    local b = Instance.new("TextButton")
    b.Position = UDim2.fromOffset(10,y)
    b.Size = UDim2.new(1,-20,0,38)
    b.BackgroundColor3 = Color3.fromRGB(65,20,20)
    b.TextColor3 = Color3.new(1,1,1)
    b.TextSize = 14
    b.Font = Enum.Font.GothamBold
    b.Text = text
    b.Parent = main
    Instance.new("UICorner",b)
    b.Activated:Connect(callback)
end

local ready = true
local reloading = false

makeButton("⏱️ Nuclear Timer / Reload",105,function()
    if reloading or ready then return end
    reloading = true

    for i = 15,1,-1 do
        status.Text = "RELOADING: "..i.."s"
        task.wait(1)
    end

    ready = true
    reloading = false
    status.Text = "☢️ NUCLEAR READY!"
end)

makeButton("🔄 Start Reload",150,function()
    if reloading or ready then
        status.Text = "NUCLEAR ALREADY READY"
        return
    end

    reloading = true
    for i = 15,1,-1 do
        status.Text = "RELOADING: "..i.."s"
        task.wait(1)
    end

    ready = true
    reloading = false
    status.Text = "☢️ NUCLEAR READY!"
end)

makeButton("📊 Status",195,function()
    status.Text = ready and "NUCLEAR READY" or "NUCLEAR NOT READY"
end)

makeButton("✖ CLOSE",240,function()
    gui:Destroy()
end)

-- Drag window
local UIS = game:GetService("UserInputService")
local dragging, dragStart, startPos

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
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

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)
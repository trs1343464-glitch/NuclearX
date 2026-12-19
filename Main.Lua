local Players = game:GetService("Players")
local player = Players.LocalPlayer

local ROCKET_SPEED = 1000000000
local gui = Instance.new("ScreenGui")
gui.Name = "TurboRocket"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 210)
frame.Position = UDim2.new(0.5, -110, 0.5, -105)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
frame.Parent = gui

local function button(text, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 190, 0, 38)
    b.Position = UDim2.new(0, 15, 0, y)
    b.Text = text
    b.TextSize = 16
    b.Parent = frame
    b.Activated:Connect(callback)
end

local target = "الهدف الافتراضي"

button("⚡ MAX SPEED", 15, function()
    print("Rocket speed:", ROCKET_SPEED)
end)

button("🚀 LAUNCH", 60, function()
    print("Rocket launched at maximum simulation speed!")
end)

button("🎯 TARGET", 105, function()
    print("Target:", target)
end)

button("🔄 RESET", 150, function()
    print("Simulation reset")
end)
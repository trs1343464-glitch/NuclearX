local Players = game:GetService("Players")
local player = Players.LocalPlayer

local SPEED = 1000000000
local active = {
    Turbo = false,
    InstantLaunch = false,
    TargetPreview = false
}

local gui = Instance.new("ScreenGui")
gui.Name = "NuclearXPanel"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(250, 300)
panel.Position = UDim2.new(0.5, -125, 0.5, -150)
panel.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
panel.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.Text = "NUCLEAR X 🚀"
title.TextColor3 = Color3.new(1, 1, 1)
title.BackgroundTransparency = 1
title.Parent = panel

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 30)
status.Position = UDim2.fromOffset(10, 45)
status.Text = "STATUS: READY"
status.TextColor3 = Color3.fromRGB(100, 255, 150)
status.BackgroundTransparency = 1
status.Parent = panel

local function addToggle(name, key, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 42)
    button.Position = UDim2.fromOffset(10, y)
    button.Text = name .. " : OFF"
    button.Parent = panel

    button.Activated:Connect(function()
        active[key] = not active[key]
        button.Text = name .. (active[key] and " : ON 🟢" or " : OFF 🔴")
        status.Text = name .. (active[key] and " ENABLED" or " DISABLED")
    end)
end

addToggle("MAX SPEED", "Turbo", 85)
addToggle("INSTANT LAUNCH", "InstantLaunch", 135)
addToggle("TARGET PREVIEW", "TargetPreview", 185)

local hide = Instance.new("TextButton")
hide.Size = UDim2.fromOffset(70, 30)
hide.Position = UDim2.new(1, -75, 0, 5)
hide.Text = "HIDE"
hide.Parent = panel

local show = Instance.new("TextButton")
show.Size = UDim2.fromOffset(100, 40)
show.Position = UDim2.new(0, 15, 0.5, 0)
show.Text = "SHOW PANEL"
show.Visible = false
show.Parent = gui

hide.Activated:Connect(function()
    panel.Visible = false
    show.Visible = true
end)

show.Activated:Connect(function()
    panel.Visible = true
    show.Visible = false
end)

print("Rocket simulation speed:", SPEED)
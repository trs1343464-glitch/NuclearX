– CART3R.JAILBREAK
– AUTO RELOAD V2
– Roblox Studio

local Players = game:GetService(“Players”)
local player = Players.LocalPlayer

local AUTO_RELOAD = false
local CHECK_INTERVAL = 0.2

local gui = Instance.new(“ScreenGui”)
gui.Name = “CART3R”
gui.ResetOnSpawn = false

local frame = Instance.new(“Frame”)
frame.Size = UDim2.fromOffset(220, 130)
frame.Position = UDim2.new(0.5, -110, 0.5, -65)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
frame.Parent = gui

local function makeButton(name, text, y)
local button = Instance.new(“TextButton”)
button.Name = name
button.Size = UDim2.new(0.85, 0, 0, 35)
button.Position = UDim2.new(0.075, 0, 0, y)
button.Text = text
button.TextColor3 = Color3.new(1, 1, 1)
button.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
button.Parent = frame
return button
end

local toggle = makeButton(“Toggle”, “AUTO RELOAD: OFF”, 15)
local hide = makeButton(“Hide”, “HIDE MENU”, 65)

toggle.MouseButton1Click:Connect(function()
AUTO_RELOAD = not AUTO_RELOAD
toggle.Text = AUTO_RELOAD and
“AUTO RELOAD: ON” or
“AUTO RELOAD: OFF”
end)

hide.MouseButton1Click:Connect(function()
frame.Visible = false
end)

local reopen = Instance.new(“TextButton”)
reopen.Size = UDim2.fromOffset(100, 35)
reopen.Position = UDim2.new(0, 10, 0.5, 0)
reopen.Text = “CART3R”
reopen.Visible = false
reopen.Parent = gui

hide.MouseButton1Click:Connect(function()
reopen.Visible = true
end)

reopen.MouseButton1Click:Connect(function()
frame.Visible = true
reopen.Visible = false
end)

gui.Parent = player:WaitForChild(“PlayerGui”)

– Reload logic must be connected to
– your own game’s authorized server system.
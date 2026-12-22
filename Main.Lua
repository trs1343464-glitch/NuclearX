– CART3R.JAILBREAK V3
– UI SYSTEM - Roblox Studio
– LocalScript

local Players = game:GetService(“Players”)
local player = Players.LocalPlayer

local playerGui = player:WaitForChild(“PlayerGui”)

– Prevent duplicate menus
local old = playerGui:FindFirstChild(“CART3R”)
if old then
old:Destroy()
end

local enabled = false

local gui = Instance.new(“ScreenGui”)
gui.Name = “CART3R”
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false
gui.Parent = playerGui

– Main frame
local frame = Instance.new(“Frame”)
frame.Name = “Main”
frame.Size = UDim2.fromOffset(260, 175)
frame.Position = UDim2.new(0.5, -130, 0.5, -87)
frame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
frame.BorderSizePixel = 0
frame.Parent = gui

local corner = Instance.new(“UICorner”)
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local stroke = Instance.new(“UIStroke”)
stroke.Color = Color3.fromRGB(255, 0, 35)
stroke.Thickness = 2
stroke.Parent = frame

– Title
local title = Instance.new(“TextLabel”)
title.Size = UDim2.new(1, 0, 0, 42)
title.BackgroundTransparency = 1
title.Text = “CART3R.JAILBREAK”
title.TextColor3 = Color3.fromRGB(255, 30, 50)
title.TextSize = 19
title.Font = Enum.Font.GothamBold
title.Parent = frame

– Button creator
local function createButton(name, text, y)
local button = Instance.new(“TextButton”)
button.Name = name
button.Size = UDim2.new(0.88, 0, 0, 38)
button.Position = UDim2.new(0.06, 0, 0, y)
button.BackgroundColor3 = Color3.fromRGB(120, 0, 20)
button.TextColor3 = Color3.new(1, 1, 1)
button.TextSize = 14
button.Font = Enum.Font.GothamBold
button.Text = text
button.AutoButtonColor = true
button.Parent = frame

local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0, 8)
c.Parent = button
return button

end

– Toggle button
local toggle = createButton(
“Toggle”,
“AUTO RELOAD: OFF”,
55
)

toggle.Activated:Connect(function()
enabled = not enabled

toggle.Text = enabled
    and "AUTO RELOAD: ON"
    or "AUTO RELOAD: OFF"

end)

– Hide button
local hide = createButton(
“Hide”,
“HIDE MENU”,
103
)

– Reopen button
local reopen = Instance.new(“TextButton”)
reopen.Name = “Reopen”
reopen.Size = UDim2.fromOffset(105, 40)
reopen.Position = UDim2.new(0, 12, 0.5, 0)
reopen.BackgroundColor3 = Color3.fromRGB(100, 0, 20)
reopen.Text = “CART3R”
reopen.TextColor3 = Color3.new(1, 1, 1)
reopen.TextSize = 15
reopen.Font = Enum.Font.GothamBold
reopen.Visible = false
reopen.Parent = gui

local rc = Instance.new(“UICorner”)
rc.CornerRadius = UDim.new(0, 10)
rc.Parent = reopen

hide.Activated:Connect(function()
frame.Visible = false
reopen.Visible = true
end)

reopen.Activated:Connect(function()
frame.Visible = true
reopen.Visible = false
end)

– Status
local status = Instance.new(“TextLabel”)
status.Size = UDim2.new(1, 0, 0, 20)
status.Position = UDim2.new(0, 0, 1, -23)
status.BackgroundTransparency = 1
status.Text = “CART3R SYSTEM V3”
status.TextColor3 = Color3.fromRGB(160, 160, 160)
status.TextSize = 10
status.Font = Enum.Font.Gotham
status.Parent = frame

print(“CART3R V3 Loaded Successfully”)
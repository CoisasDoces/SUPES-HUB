-- Lua | Roblox Studio
-- SUPES HUB

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "SupesHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(260, 340)
frame.Position = UDim2.new(0.5, -130, 0.5, -170)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(110, 30, 180)
title.Text = "SUPES HUB"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 22
title.Font = Enum.Font.GothamBold
title.Parent = frame

local function button(name, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(220, 38)
    b.Position = UDim2.fromOffset(20, y)
    b.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Text = name
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.Parent = frame

    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    b.MouseButton1Click:Connect(callback)
end

button("Player Tracker", 60, function()
    print("Player Tracker ativado")
end)

button("Speed Control", 110, function()
    print("Speed Control selecionado")
end)

button("Jump Control", 160, function()
    print("Jump Control selecionado")
end)

button("ESP", 210, function()
    print("ESP selecionado")
end)

button("Fechar painel", 270, function()
    gui:Destroy()
end)

print("SUPES HUB carregado!")

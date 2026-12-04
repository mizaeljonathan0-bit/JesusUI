
local Window = {}

function Window.Create(config)
    config = config or {}

    local Players = game:GetService("Players")
    local player = Players.LocalPlayer
    local playerGui = player:WaitForChild("PlayerGui")

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "JesusUI"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui

    local flame = Instance.new("Frame")
    flame.Name = "JesusTela"
    flame.Size = config.Size or UDim2.new(0, 400, 0, 300)
    flame.Position = config.Position or UDim2.new(0.5, -200, 0.5, -150)
    flame.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    flame.BorderSizePixel = 0
    flame.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = flame

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(212, 175, 55)
    stroke.Thickness = 1.5
    stroke.Parent = flame

    return {
        ScreenGui = screenGui,
        Frame = flame
    }
end

return Window

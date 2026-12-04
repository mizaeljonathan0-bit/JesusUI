local Window = {}

-- Removemos a linha do require(script.Parent.Button)

-- Adicionamos o Button como segundo parâmetro
function Window.Create(config, Button)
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

    local titleBar = Instance.new("Frame")
    titleBar.Name = "TitleBar"
    titleBar.Size = UDim2.new(1, 0, 0, 45)
    titleBar.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
    titleBar.BorderSizePixel = 0
    titleBar.Parent = flame

    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.Size = UDim2.new(1, -20, 1, 0)
    title.Position = UDim2.new(0, 15, 0, 0)
    title.BackgroundTransparency = 1
    title.Text = config.Title or "JesusUI"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.TextSize = 18
    title.Font = Enum.Font.GothamBold
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = titleBar

    local content = Instance.new("Frame")
    content.Name = "Content"
    content.Size = UDim2.new(1, -20, 1, -60)
    content.Position = UDim2.new(0, 10, 0, 50)
    content.BackgroundTransparency = 1
    content.Parent = flame

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 8)
    layout.Parent = content

    local self = {}

    function self:CreateButton(buttonConfig)
        -- Usa o Button que foi passado lá do init.lua
        local newButton = Button.Create(buttonConfig)
        newButton.Parent = content
        return newButton
    end

    self.ScreenGui = screenGui
    self.Frame = flame
    self.Title = title

    return self
end

return Window

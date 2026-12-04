
local Button = {}

function Button.Create(config)
    config = config or {}

    local button = Instance.new("TextButton")

    button.Name = "JesusButton"
    button.Size = config.Size or UDim2.new(0, 150, 0, 40)
    button.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    button.Text = config.Title or "Button"
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.TextSize = 14
    button.Font = Enum.Font.GothamSemibold
    button.BorderSizePixel = 0

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = button

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(212, 175, 55)
    stroke.Thickness = 1
    stroke.Parent = button

    button.Activated:Connect(function()
        if config.Callback then
            config.Callback()
        end
    end)

    return button
end

return Button


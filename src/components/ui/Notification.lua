
local Notification = {}

local TweenService = game:GetService("TweenService")

local COLORS = {
    Background = Color3.fromRGB(20, 20, 26),
    Text = Color3.fromRGB(245, 245, 245),
    Success = Color3.fromRGB(65, 190, 115),
    Error = Color3.fromRGB(220, 75, 75),
    Warning = Color3.fromRGB(235, 175, 65),
    Info = Color3.fromRGB(110, 145, 230),
}

local ActiveNotifications = {}

function Notification.Init(Library)
    Notification.Library = Library
end

function Notification.New(Config)
    Config = Config or {}

    local Library = Notification.Library

    if not Library or not Library.ScreenGui then
        warn("JesusUI: Notification not initialized.")
        return nil
    end

    local Title = Config.Title or "JesusUI"
    local Content = Config.Content or "Notification"
    local Duration = Config.Duration or 3
    local Type = Config.Type or "Info"

    local AccentColor = COLORS[Type] or COLORS.Info

    local Container = Instance.new("Frame")
    Container.Name = "Notification"
    Container.Size = UDim2.fromOffset(280, 85)
    Container.BackgroundColor3 = COLORS.Background
    Container.BorderSizePixel = 0
    Container.Parent = Library.ScreenGui

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 9)
    Corner.Parent = Container

    local Accent = Instance.new("Frame")
    Accent.Size = UDim2.new(0, 4, 1, 0)
    Accent.BackgroundColor3 = AccentColor
    Accent.BorderSizePixel = 0
    Accent.Parent = Container

    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Position = UDim2.fromOffset(15, 10)
    TitleLabel.Size = UDim2.new(1, -25, 0, 25)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = Title
    TitleLabel.TextColor3 = COLORS.Text
    TitleLabel.TextSize = 15
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.Parent = Container

    local ContentLabel = Instance.new("TextLabel")
    ContentLabel.Position = UDim2.fromOffset(15, 38)
    ContentLabel.Size = UDim2.new(1, -25, 0, 35)
    ContentLabel.BackgroundTransparency = 1
    ContentLabel.Text = Content
    ContentLabel.TextColor3 = Color3.fromRGB(190, 190, 200)
    ContentLabel.TextSize = 12
    ContentLabel.Font = Enum.Font.Gotham
    ContentLabel.TextWrapped = true
    ContentLabel.TextXAlignment = Enum.TextXAlignment.Left
    ContentLabel.Parent = Container

    table.insert(ActiveNotifications, Container)

    local Index = #ActiveNotifications
    local TargetY = 20 + (Index - 1) * 95

    Container.Position = UDim2.new(1, 20, 0, TargetY)

    local ShowTween = TweenService:Create(
        Container,
        TweenInfo.new(0.35, Enum.EasingStyle.Quint),
        {
            Position = UDim2.new(1, -300, 0, TargetY)
        }
    )

    ShowTween:Play()

    task.delay(Duration, function()
        if not Container.Parent then
            return
        end

        local HideTween = TweenService:Create(
            Container,
            TweenInfo.new(0.3),
            {
                Position = UDim2.new(1, 20, 0, TargetY),
                BackgroundTransparency = 1
            }
        )

        HideTween:Play()
        HideTween.Completed:Wait()

        for i, Item in ipairs(ActiveNotifications) do
            if Item == Container then
                table.remove(ActiveNotifications, i)
                break
            end
        end

        Container:Destroy()

        for i, Item in ipairs(ActiveNotifications) do
            local NewY = 20 + (i - 1) * 95

            TweenService:Create(
                Item,
                TweenInfo.new(0.25),
                {
                    Position = UDim2.new(1, -300, 0, NewY)
                }
            ):Play()
        end
    end)

    return Container
end

return Notification


local Window = {}

local function CreateObject(ClassName, Properties, Parent)
    local Object = Instance.new(ClassName)

    for Property, Value in pairs(Properties or {}) do
        Object[Property] = Value
    end

    Object.Parent = Parent

    return Object
end

function Window.Create(ScreenGui, Config)
    Config = Config or {}

    assert(ScreenGui, "JesusUI: ScreenGui is required.")

    -- Janela principal
    local Main = CreateObject("Frame", {
        Name = "JesusWindow",
        Size = Config.Size or UDim2.fromScale(0.45, 0.53),
        Position = Config.Position or UDim2.fromScale(0.275, 0.235),
        BackgroundColor3 = Config.BackgroundColor3
            or Color3.fromRGB(23, 25, 35),
        BorderSizePixel = 0,
        ClipsDescendants = true,
    }, ScreenGui)

    -- Cantos arredondados
    CreateObject("UICorner", {
        CornerRadius = UDim.new(0, 12),
    }, Main)

    -- Borda dourada
    CreateObject("UIStroke", {
        Name = "GoldBorder",
        Color = Config.BorderColor3
            or Color3.fromRGB(255, 211, 0),
        Thickness = 2,
        Transparency = 0,
    }, Main)

    -- Brilho externo
    CreateObject("UIStroke", {
        Name = "GoldGlow",
        Color = Color3.fromRGB(255, 211, 80),
        Thickness = 6,
        Transparency = 0.75,
    }, Main)

    -- Barra superior
    local TopBar = CreateObject("Frame", {
        Name = "TopBar",
        Size = UDim2.new(1, 0, 0, 42),
        BackgroundColor3 = Color3.fromRGB(30, 32, 44),
        BorderSizePixel = 0,
    }, Main)

    CreateObject("UICorner", {
        CornerRadius = UDim.new(0, 12),
    }, TopBar)

    -- Título
    local Title = CreateObject("TextLabel", {
        Name = "Title",
        Position = UDim2.fromOffset(14, 0),
        Size = UDim2.new(1, -28, 1, 0),
        BackgroundTransparency = 1,
        Text = Config.Title or "JesusUI",
        TextColor3 = Color3.fromRGB(255, 211, 80),
        TextSize = 17,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, TopBar)

    -- Área de conteúdo
    local Content = CreateObject("Frame", {
        Name = "Content",
        Position = UDim2.fromOffset(0, 42),
        Size = UDim2.new(1, 0, 1, -42),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }, Main)

    -- Referências da janela
    local WindowObject = {
        Frame = Main,
        TopBar = TopBar,
        Title = Title,
        Content = Content,
    }

    function WindowObject:SetTitle(NewTitle)
        Title.Text = tostring(NewTitle)
    end

    function WindowObject:SetVisible(Visible)
        Main.Visible = Visible == true
    end

    function WindowObject:Destroy()
        Main:Destroy()
    end

    return WindowObject
end

return Window

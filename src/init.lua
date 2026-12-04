local JesusUI = {}

JesusUI.Name = "JesusUI"
JesusUI.Version = "1.0.0"

-- URL base para facilitar se você adicionar mais componentes depois
local BaseURL = "https://raw.githubusercontent.com/mizaeljonathan0-bit/JesusUI/main/src/components/"

-- Baixa o Window e o Button do GitHub
local Window = loadstring(game:HttpGet(BaseURL .. "Window.lua"))()
local Button = loadstring(game:HttpGet(BaseURL .. "Button.lua"))()

function JesusUI:CreateWindow(PlayerGUI)
    -- Passa o Button como segundo argumento para o Window
    return Window.Create(PlayerGUI, Button)
end

return JesusUI

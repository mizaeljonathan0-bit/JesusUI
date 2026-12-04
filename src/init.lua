
local JesusUI = {}

JesusUI.Name = "JesusUI"
JesusUI.Version = "1.0.0"

-- Endereços do GitHub
local BaseURL = "https://raw.githubusercontent.com/mizaeljonathan0-bit/JesusUI/main/src/components/"

local UIURL = BaseURL .. "ui/"

-- Carregar módulos
local Window = loadstring(game:HttpGet(UIURL .. "Window.lua"))()
local Button = loadstring(game:HttpGet(BaseURL .. "Button.lua"))()

function JesusUI:CreateWindow(PlayerGUI)
    return Window.Create(PlayerGUI, Button)
end

return JesusUI

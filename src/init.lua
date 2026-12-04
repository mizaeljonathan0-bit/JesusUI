local JesusUI = {}

JesusUI.Name = "JesusUI"
JesusUI.Version = "1.0.0"

-- 1. Definimos o link base do seu GitHub
local BaseURL = "https://raw.githubusercontent.com/mizaeljonathan0-bit/JesusUI/main/src/"

-- 2. Baixamos o arquivo Window.lua e transformamos em código
local Window = loadstring(game:HttpGet(BaseURL .. "components/Window.lua"))()

function JesusUI:CreateWindow(config)
    return Window.Create(config)
end

return JesusUI

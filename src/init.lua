
local JesusUI = {}

JesusUI.Name = "JesusUI"
JesusUI.Version = "1.0.0"

local Window = require(script.Parent.components.Window)

function JesusUI:CreateWindow(config)
    return Window.Create(config)
end

return JesusUI

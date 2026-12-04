
local Window = {}

function Window.Create(config)
    config = config or {}

    local self = {}

    self.Title = config.Title or "JesusUI Window"

    return self
end

return Window


local Services = {}

-- Serviços principais
local ServiceNames = {
    "Players",
    "RunService",
    "UserInputService",
    "TweenService",
    "HttpService",
    "Lighting",
    "MarketplaceService",
    "ReplicatedStorage",
    "Workspace",
    "GuiService",
    "TextService",
    "SoundService",
}

-- Carregar serviços
for _, Name in ipairs(ServiceNames) do
    local Success, Service = pcall(function()
        return game:GetService(Name)
    end)

    if Success then
        Services[Name] = Service
    else
        warn("Services: Failed to load " .. Name)
    end
end

-- Obter serviço
function Services.Get(Name)
    return Services[Name]
end

return Services

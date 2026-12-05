
local Creator = {}

Creator.Library = nil
Creator.Theme = nil
Creator.Font = nil

-- Inicialização
function Creator.Init(Library)
    Creator.Library = Library
end

-- Criador de elementos
function Creator.New(ClassName, Properties, Children)
    local Object = Instance.new(ClassName)

    -- Aplicar propriedades
    if Properties then
        for Property, Value in pairs(Properties) do
            local Success, ErrorMessage = pcall(function()
                Object[Property] = Value
            end)

            if not Success then
                warn("Creator: " .. tostring(ErrorMessage))
            end
        end
    end

    -- Adicionar elementos filhos
    if Children then
        for _, Child in ipairs(Children) do
            Child.Parent = Object
        end
    end

    return Object
end

-- Alterar tema
function Creator.SetTheme(Theme)
    Creator.Theme = Theme
end

-- Alterar fonte
function Creator.UpdateFont(Font)
    Creator.Font = Font
end

-- Obter tema atual
function Creator.GetTheme()
    return Creator.Theme
end

-- Obter biblioteca
function Creator.GetLibrary()
    return Creator.Library
end

return Creator

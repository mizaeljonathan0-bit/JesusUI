
local Creator = {}

-- Criar objetos
function Creator.New(ClassName, Properties)
    local Object = Instance.new(ClassName)

    for Property, Value in pairs(Properties or {}) do
        Object[Property] = Value
    end

    return Object
end

-- Criar animações
function Creator.Tween(Object, Duration, Properties)
    local TweenService = game:GetService("TweenService")

    local Info = TweenInfo.new(Duration)

    local Animation = TweenService:Create(
        Object,
        Info,
        Properties
    )

    Animation:Play()

    return Animation
end

-- Sistema de ícones (vamos implementar depois)
function Creator.Icon(Name)
    return nil
end

return Creator

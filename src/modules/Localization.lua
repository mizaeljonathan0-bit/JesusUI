
local Localization = {}

Localization.DefaultLanguage = "pt-br"

Localization.Languages = {
    ["pt-br"] = {
        Window = "Janela",
        Settings = "Configurações",
        Notifications = "Notificações",
        Search = "Pesquisar",
        Close = "Fechar",
        Minimize = "Minimizar",
        Maximize = "Maximizar",
        Save = "Salvar",
        Cancel = "Cancelar",
        Confirm = "Confirmar",
        Loading = "Carregando...",
        Success = "Sucesso",
        Error = "Erro",
        Warning = "Aviso",
    },

    ["en-us"] = {
        Window = "Window",
        Settings = "Settings",
        Notifications = "Notifications",
        Search = "Search",
        Close = "Close",
        Minimize = "Minimize",
        Maximize = "Maximize",
        Save = "Save",
        Cancel = "Cancel",
        Confirm = "Confirm",
        Loading = "Loading...",
        Success = "Success",
        Error = "Error",
        Warning = "Warning",
    }
}

function Localization.new(Config)
    Config = Config or {}

    local self = {}

    self.Language = Config.Language
        or Localization.DefaultLanguage

    function self:SetLanguage(Language)
        if not Localization.Languages[Language] then
            warn("Localization: Language not found: " .. tostring(Language))
            return false
        end

        self.Language = Language
        return true
    end

    function self:GetLanguage()
        return self.Language
    end

    function self:Get(Key)
        local LanguageData = Localization.Languages[self.Language]

        if not LanguageData then
            return Key
        end

        return LanguageData[Key] or Key
    end

    function self:AddLanguage(Name, Translations)
        Localization.Languages[Name] = Translations
    end

    function self:GetAvailableLanguages()
        local Languages = {}

        for Name in pairs(Localization.Languages) do
            table.insert(Languages, Name)
        end

        return Languages
    end

    return self
end

return Localization

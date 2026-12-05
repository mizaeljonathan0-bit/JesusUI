
--[[
    JesusUI
    Main Library Module
    Version: 1.0.0
]]

-- Pastas
local ModulesFolder = script:WaitForChild("modules")
local UtilsFolder = script:WaitForChild("utils")
local ComponentsFolder = script:WaitForChild("components")
local UIFolder = ComponentsFolder:WaitForChild("ui")

-- Módulos
local Creator = require(ModulesFolder:WaitForChild("Creator"))
local LocalizationModule = require(ModulesFolder:WaitForChild("Localization"))
local Services = require(UtilsFolder:WaitForChild("Services"))

local NotificationModule = require(UIFolder:WaitForChild("Notification"))
local WindowModule = require(UIFolder:WaitForChild("Window"))

-- Serviços Roblox
local Players = Services.Get("Players")
local HttpService = Services.Get("HttpService")

assert(Players, "JesusUI: Players service unavailable.")
assert(HttpService, "JesusUI: HttpService unavailable.")

local LocalPlayer = Players.LocalPlayer

assert(LocalPlayer, "JesusUI must be loaded on the client.")

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Biblioteca principal
local Library = {
    Name = "JesusUI",
    Version = "1.0.0",

    Window = nil,

    Theme = nil,
    Themes = {},

    Creator = Creator,
    Services = Services,

    LocalizationModule = LocalizationModule,
    LocalizationInstance = nil,

    NotificationModule = NotificationModule,

    ScreenGui = nil,

    Transparent = false,
    TransparencyValue = 0.15,
    UIScale = 1,

    ConfigManager = nil,
    UIScaleObj = nil,

    OnThemeChangeFunction = nil,
}

-- Inicializar Creator
Creator.Init(Library)

-- Gerar identificadores
function Library.GenerateGUID()
    return HttpService:GenerateGUID(false)
end

-- Criar interface principal
local function CreateInterface()
    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = Library.Name
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.DisplayOrder = 10
    ScreenGui.Parent = PlayerGui

    Library.ScreenGui = ScreenGui

    return ScreenGui
end

CreateInterface()

-- Inicializar notificações
NotificationModule.Init(Library)

-- Fontes
function Library:SetFont(Font)
    Creator.UpdateFont(Font)
end

-- Temas
function Library:AddTheme(Theme)
    if type(Theme) ~= "table" or not Theme.Name then
        warn("JesusUI: Invalid theme.")
        return false
    end

    self.Themes[Theme.Name] = Theme

    return Theme
end

function Library:SetTheme(Name)
    local Theme = self.Themes[Name]

    if not Theme then
        warn("JesusUI: Theme not found: " .. tostring(Name))
        return false
    end

    self.Theme = Theme
    Creator.SetTheme(Theme)

    if self.OnThemeChangeFunction then
        self.OnThemeChangeFunction(Name)
    end

    return true
end

function Library:GetThemes()
    return self.Themes
end

function Library:GetCurrentTheme()
    return self.Theme and self.Theme.Name
end

function Library:OnThemeChange(Callback)
    if type(Callback) ~= "function" then
        return false
    end

    self.OnThemeChangeFunction = Callback
    return true
end

-- Notificações
function Library:Notify(Config)
    return NotificationModule.New(Config)
end

-- Idiomas
function Library:Localization(Config)
    self.LocalizationInstance = LocalizationModule.new(Config)
    return self.LocalizationInstance
end

function Library:SetLanguage(Language)
    if not self.LocalizationInstance then
        self:Localization()
    end

    return self.LocalizationInstance:SetLanguage(Language)
end

function Library:GetText(Key)
    if not self.LocalizationInstance then
        self:Localization()
    end

    return self.LocalizationInstance:Get(Key)
end

-- Transparência
function Library:GetTransparency()
    return self.Transparent
end

function Library:SetTransparency(Enabled, Value)
    self.Transparent = Enabled == true

    if Value ~= nil then
        self.TransparencyValue = math.clamp(Value, 0, 1)
    end

    return self.Transparent
end

-- Criar janela
function Library:CreateWindow(Config)
    if self.Window then
        warn("JesusUI: Only one window can be created.")
        return nil
    end

    Config = Config or {}

    local WindowObject = WindowModule.Create(
        self.ScreenGui,
        Config
    )

    if not WindowObject then
        warn("JesusUI: Failed to create window.")
        return nil
    end

    self.Window = WindowObject

    return WindowObject
end

-- Destruir biblioteca
function Library:Destroy()
    if self.ScreenGui then
        self.ScreenGui:Destroy()
        self.ScreenGui = nil
        self.Window = nil
    end
end

return Library

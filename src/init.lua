
local Library = {
    Window = nil,
    Theme = nil,

    Creator = require(script.Modules.Creator),
    LocalizationModule = require(script.Modules.Localization),
    NotificationModule = require(script.Components.Notification),

    Themes = nil,
    Transparent = false,

    TransparencyValue = 0.15,
    UIScale = 1,

    ConfigManager = nil,
    Version = "1.0.0",

    Services = require(script.Utils.Services),

    OnThemeChangeFunction = nil,

    UIScaleObj = nil,
    ScreenGui = nil,

    CreateWindow = nil,
}

-- Serviços Roblox
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

Library.Players = Players
Library.RunService = RunService
Library.UserInputService = UserInputService
Library.HttpService = HttpService

-- Jogador local
local LocalPlayer = Players.LocalPlayer

-- Gerador de identificadores
function Library.GenerateGUID()
    return HttpService:GenerateGUID(false)
end

-- Identificação da biblioteca
Library.Name = "MyLibrary"

-- Inicialização do Creator
local Creator = Library.Creator

Creator.Init(Library)

-- Interface principal
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local function CreateInterface()
    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = Library.Name
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.Parent = PlayerGui

    Library.ScreenGui = ScreenGui

    return ScreenGui
end

CreateInterface()

-- Alterar fonte
function Library:SetFont(Font)
    Creator.UpdateFont(Font)
end

-- Sistema de temas
function Library:AddTheme(Theme)
    Library.Themes[Theme.Name] = Theme

    return Theme
end

function Library:SetTheme(Name)
    local Theme = Library.Themes[Name]

    if not Theme then
        return nil
    end

    Library.Theme = Theme

    Creator.SetTheme(Theme)

    if Library.OnThemeChangeFunction then
        Library.OnThemeChangeFunction(Name)
    end

    return Theme
end

function Library:GetThemes()
    return Library.Themes
end

function Library:GetCurrentTheme()
    return Library.Theme and Library.Theme.Name
end

function Library:OnThemeChange(Callback)
    Library.OnThemeChangeFunction = Callback
end

-- Sistema de notificações
function Library:Notify(Config)
    return Library.NotificationModule.New(Config)
end

-- Sistema de idioma
function Library:Localization(Config)
    return Library.LocalizationModule:New(Config, Creator)
end

function Library:SetLanguage(Language)
    return Creator.SetLanguage(Language)
end

-- Sistema de transparência
function Library:GetTransparency()
    return Library.Transparent
end

-- Sistema de janelas
function Library:CreateWindow(Config)
    if Library.Window then
        warn("Only one window can be created.")
        return nil
    end

    local WindowModule = require(script.Components.Window)

    Config = Config or {}
    Config.Library = Library
    Config.Parent = Library.ScreenGui

    local Window = WindowModule.new(Config)

    Library.Window = Window

    return Window
end

-- Inicialização dos temas
Library.Themes = require(script.Themes)(Library, Creator)

-- Tema padrão
Library:SetTheme("Dark")

-- Retornar biblioteca
return Library

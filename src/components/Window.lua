local Window = {}

function Window.Create(PlayerGUI)
  local screenGui = Instance.new("ScreenGui")
  screenGui.Name = "JesusUI"
  screenGui.ResetOnSpawn = false
  screenGui.Parent = PlayerGUI

local flame = Instance.new("Frame")
 flame.Name = "JesusWindow"
 flame.Size = UDim2.new(0.449, 0, 0.527, 0)
 flame.Position = UDim2.new(0.264, 0, 0.189, 0)
 flame.BackgroundColor3 = Color3.fromRGB(23, 25, 35)
 flame.BorderSizePixel = 0
 flame.Parent = screenGui

local Border1 = Instance.new("UIStroke")
Border1.Name = "Border01"
Border1.Color = Color3.fromRGB(255, 211, 0)
Border1.Thickness = 2
Border1.Transparency = 0
Border1.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Border1.LineJoinMode = Enum.LineJoinMode.Round
Border1.Parent = flame

local Border2 = Instance.new("UIStroke")
Border2.Name = "BrilhoDourado"
Border2.Color = Color3.fromRGB(255, 211, 80)
Border2.Thickness = 6
Border2.Transparency = 0.65
Border2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Border2.LineJoinMode = Enum.LineJoinMode.Round
Border2.Parent = flame

local Corntorno = Instance.new("UICorner")
Corntorno.Name = "Corntorno1"
Corntorno.CornerRadius = UDim.new(0, 12)
Corntorno.Parent = flame

return screenGui, flame 
end

return Window

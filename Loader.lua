local URL = "https://raw.githubusercontent.com/mizaeljonathan0-bit/JesusUI/main/src/init.lua"

local success, result = pcall(function()
    return loadstring(game:HttpGet(URL))()
end)

if not success then
    warn("[JesusUI] Erro ao carregar:", result)
else
    print("[JesusUI] Biblioteca carregada!")
end

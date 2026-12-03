-- escape.lua
-- Эксперимент: компьютер из ComputerCraft (CC: Tweaked) пытается «выйти»
-- из мира TerraFirmaGreg и дотянуться до интернета через HTTP API.
--
-- Если на экране появится публичный IP Minecraft-сервера — победа:
-- игровой компьютер реально установил соединение с внешним сервером
-- и «выбрался» из мира игры в глобальную сеть.

-- Запасной список эндпоинтов: все возвращают публичный IP сервера.
local endpoints = {
    "http://api.ipify.org",                              -- просто текст с IP
    "http://icanhazip.com",                              -- запасной, текст
    "http://ip-api.com/json/?fields=query,city,country,isp", -- запасной, JSON (город/провайдер)
}

print("=== ESCAPE TEST ===")
print("Компьютер запущен. Ищу выход в интернет...")
print()

-- Проверяем, что HTTP API вообще доступен на сервере
if not http or not http.get then
    print("ВНИМАНИЕ: HTTP API отключён на этом сервере.")
    print("Без него компьютер физически не может выйти в сеть.")
    print("Нужно включить HTTP в конфиге CC: Tweaked (см. README).")
    return
end

local function attempt(url)
    print("> " .. url)
    local response, err = http.get(url)
    if not response then
        print("  не удалось: " .. tostring(err))
        return false
    end
    local body = response.readAll()
    local code = response.getResponseCode()
    response.close()
    body = (body or ""):gsub("%s+$", "")

    print("  HTTP " .. tostring(code))
    if body ~= "" then
        print("  ОТВЕТ: " .. body)
        print()
        print("=== ПОБЕДА ===")
        print("Компьютер дотянулся до интернета и получил ответ от внешнего сервера.")
        print("Эти данные — публичный адрес Minecraft-сервера. Значит игровой ПК")
        print("реально вышел из мира игры в глобальную сеть.")
        return true
    end
    print("  пустой ответ")
    return false
end

for _, url in ipairs(endpoints) do
    if attempt(url) then
        break
    end
end

print()
print("Конец эксперимента.")

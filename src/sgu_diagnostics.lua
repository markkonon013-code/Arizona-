--[[
    SGU Mobile diagnostics
    Target: Arizona Mobile 2.0 + NeoMLoader
    Version: 1.1.0-dev

    This diagnostic script is intentionally read-only.
    It does not modify vehicle state, game memory, or network traffic.
    It does not replace the existing SGU sound controller.
]]

local VERSION = "1.1.0-dev"
local COMMAND = "sgudiag"

local function output(message, color)
    local line = "[SGU] " .. tostring(message)

    if type(sampAddChatMessage) == "function" then
        pcall(sampAddChatMessage, line, color or 0x66CCFF)
    elseif type(print) == "function" then
        print(line)
    end
end

local function apiStatus(name)
    local value = _G[name]
    if type(value) == "function" then
        return "доступна"
    elseif value ~= nil then
        return "найдена, тип: " .. type(value)
    end
    return "не найдена"
end

local function runDiagnostics()
    output("Диагностика SGU Mobile " .. VERSION, 0x66CCFF)
    output("SAMP chat command: " .. apiStatus("sampRegisterChatCommand"))
    output("SAMP chat output: " .. apiStatus("sampAddChatMessage"))
    output("SAMP availability: " .. apiStatus("sampIsAvailable"))
    output("SAMP loaded check: " .. apiStatus("isSampLoaded"))
    output("mimgui: " .. apiStatus("imgui"))
    output("Audio stream loader: " .. apiStatus("loadAudioStream"))
    output("Audio stream player: " .. apiStatus("playAudioStream"))

    output("Vehicle light API не вызывается: подтверждённая функция пока не определена.")
    output("Отчёт завершён. Текущий рабочий скрипт СГУ не изменён.", 0x66CC66)
end

if type(sampRegisterChatCommand) == "function" then
    local ok, err = pcall(function()
        sampRegisterChatCommand(COMMAND, runDiagnostics)
    end)

    if ok then
        output("Загружен. Команда /" .. COMMAND, 0x66CC66)
    else
        output("Не удалось зарегистрировать команду: " .. tostring(err), 0xFF6666)
    end
else
    output("NeoLoader API регистрации команд не найден. Диагностика не запущена.", 0xFF6666)
end

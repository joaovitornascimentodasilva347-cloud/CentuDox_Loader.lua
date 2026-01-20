-- CentuDox Hub Loader (Otimizado)
-- Blox Fruits

local SCRIPT_URL = "https://raw.githubusercontent.com/ParadozCode/CentuDox-Hub-Paradoz-Hub/refs/heads/main/CentuDox.lua"

local function LoadRemoteScript(url)
    local success, source = pcall(function()
        return game:HttpGet(url, true)
    end)

    if not success or not source then
        warn("Falha ao baixar o script remoto.")
        return
    end

    local executed, execError = pcall(function()
        loadstring(source)()
    end)

    if not executed then
        warn("Falha ao executar o script.")
        if execError then
            warn(execError)
        end
    end
end

LoadRemoteScript(SCRIPT_URL)

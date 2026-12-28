
-- VORNEX HUB
-- Main Controller
-- Version 1.0

local Config = require(script.Parent.Config)
local UI = require(script.Parent.UI)

local Main = {}

function Main.Init()
    print("[Vornex Hub] Starting...")

    local success, result = pcall(function()
        return UI.Create(Config)
    end)

    if not success then
        warn("[Vornex Hub] UI Error: " .. tostring(result))
        return nil
    end

    print("[Vornex Hub] Successfully started!")

    return result
end

return Main

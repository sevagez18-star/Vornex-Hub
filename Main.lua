
-- VORNEX HUB MAIN
-- Version 1.0

local Config = require(script.Parent.Config)

local Main = {}

function Main.Init()
    print("Welcome to " .. Config.Name)
    print("Version: " .. Config.Version)
end

return Main

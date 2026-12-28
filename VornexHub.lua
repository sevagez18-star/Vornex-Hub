-- VORNEX HUB
-- Version 1.0

print("Vornex Hub loaded!")

local VERSION = "1.0"

print("Version: " .. VERSION)

-- VORNEX HUB
-- Entry Point

local Main = require(script.Parent.Main)

local Hub = Main.Init()

if Hub then
    print("[Vornex Hub] Ready!")
end


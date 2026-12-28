-- VORNEX HUB LOADER
-- Version 1.1

local VERSION = "1.1"

print("================================")
print("       VORNEX HUB")
print("================================")

print("Loader version: " .. VERSION)
print("Status: Ready")

local function Start()
    print("[Vornex] Hub initialized!")
end

local success, errorMessage = pcall(Start)

if not success then
    warn("[Vornex] Error: " .. tostring(errorMessage))
end

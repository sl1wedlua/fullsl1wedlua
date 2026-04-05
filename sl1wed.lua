local key = (getgenv and getgenv().script_key) or nil

if not key then
    return warn("No key provided!")
end

-- 📥 pobierz keys (REPO 1)
local rawKeys = game:HttpGet("https://raw.githubusercontent.com/sl1wedlua/keyslua/main/keys.lua")

-- debug (usuń później)
print("RAW KEYS:", rawKeys)

-- 🧠 load keys
local func = loadstring(rawKeys)
if not func then
    return warn("Keys loadstring error!")
end

local keys = func()
if type(keys) ~= "table" then
    return warn("Invalid key data!")
end

-- ✅ sprawdzenie key
if not keys[key] then
    return warn("Invalid key!")
end

print("KEY OK ✅")

-- 🚀 pobierz script (REPO 2)
local rawScript = game:HttpGet("https://raw.githubusercontent.com/sl1wedlua/luaonly/main/sl1wed.lua")

-- debug
print("SCRIPT LOADED")

local scriptFunc = loadstring(rawScript)
if not scriptFunc then
    return warn("Script load error!")
end

scriptFunc()

local Players = game:GetService("Players")

local scripts = {
    [73621314943835] = "GTCC.lua",
    [93423903185374] = "GuessMyVideogame.lua",
    [99066225512279] = "NameThemAll.lua",
    [133787291114459] = "DrawAnFlag.lua",
    [132984977120899] = "GTFOS.lua",
    [73510616462829] = "FoldthePaper.lua",
    [140125813642517] = "PAPG.lua",
    [134649509355224] = "SnipeforAnimals.lua",
    [139988436996662] = "StoptheTimer.lua",
}

local file = scripts[game.PlaceId]

if not file then
    Players.LocalPlayer:Kick("Unsupported Game")
    return
end

local url = "https://raw.githubusercontent.com/ItsJamessYT/Floppys/main/" .. file

local success, source = pcall(function()
    return game:HttpGet(url)
end)

if not success or not source or source == "" then
    warn("Failed to download script: " .. file)
    return
end

local func, err = loadstring(source)

if not func then
    warn("Compilation error: " .. tostring(err))
    return
end

local ok, runtimeError = pcall(func)

if not ok then
    warn("Execution error: " .. tostring(runtimeError))
end

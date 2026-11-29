local Players = game:GetService("Players")

local scripts = {
    [73621314943835] = "GTCC.lua"
    [93423903185374] = "GuessMyVideogame.lua"
    [99066225512279] = "NameThemAll.lua"
    [133787291114459] = "DrawAnFlag.lua"
    [132984977120899] = "GTFOS.lua"
   
}

local file = scripts[game.PlaceId]

if not file then
    Players.LocalPlayer:Kick("Unsupported Game")
    return
end

local url = "https://raw.githubusercontent.com/ItsJamessYT/Floppys/main/" .. file

local source = game:HttpGet(url)

if not source or source == "" then
    return
end

local func = loadstring(source)

if not func then
    return
end

func()

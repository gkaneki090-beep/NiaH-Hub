-- NiaH Hub: descobre o jogo e baixa so o script dele
local BASE = "https://raw.githubusercontent.com/gkaneki090-beep/niah-hub/main/"

if not game:IsLoaded() then
	game.Loaded:Wait()
end
local env = (getgenv and getgenv()) or _G
local rs = game:GetService("ReplicatedStorage")
local player = game:GetService("Players").LocalPlayer

local function avisar(texto)
	print("[NiaH Hub] " .. texto)
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", { Title = "NiaH Hub", Text = texto, Duration = 6 })
	end)
end

-- Baixa do GitHub e guarda uma copia. Sem internet ou com o GitHub fora do ar, usa a copia
local function baixar(nome)
	local copia = "NiaHHub-" .. nome
	for tentativa = 1, 3 do
		local ok, codigo = pcall(game.HttpGet, game, BASE .. nome .. "?v=" .. os.time())
		if ok and type(codigo) == "string" and #codigo > 200 and loadstring(codigo) then
			pcall(function()
				writefile(copia, codigo)
			end)
			return codigo
		end
		task.wait(tentativa)
	end
	local ok, codigo = pcall(function()
		return readfile(copia)
	end)
	return ok and codigo or nil
end

local function abrir(nome)
	avisar("Abrindo " .. string.gsub(string.gsub(nome, "%.lua$", ""), "%-", " "))
	local codigo = baixar(nome)
	local funcao, erro = loadstring(codigo or "")
	if not codigo or not funcao then
		avisar("Não consegui baixar " .. nome .. (erro and ": " .. erro or ". Confira a internet"))
		return
	end
	local ok, falha = pcall(funcao)
	if not ok then
		avisar("Erro ao abrir: " .. tostring(falha))
	end
end
env.NiaHAbrir = abrir

local PELO_ID = {
	[2753915549] = "blox-fruits.lua",
	[4442272183] = "blox-fruits.lua",
	[7449423635] = "blox-fruits.lua",
	[85211729168715] = "blox-fruits.lua",
	[79091703265657] = "blox-fruits.lua",
	[100117331123089] = "blox-fruits.lua",
	[109198498098714] = "color-mix.lua",
	[6918802270] = "haze-seas.lua",
	[5991163185] = "spray-paint.lua",
	[1537690962] = "bee-swarm.lua",
	[8534845015] = "sakura-stand.lua",
	[133062995422672] = "truck-driver.lua",
	[137228775845999] = "ghost-driver.lua",
	[3351674303] = "driving-empire.lua",
	[99421106727783] = "driving-empire.lua",
	[2809202155] = "yba.lua",
	[8737899170] = "pet-simulator-99.lua",
	[16498369169] = "pet-simulator-99.lua",
	[17503543197] = "pet-simulator-99.lua",
	[140403681187145] = "pet-simulator-99.lua",
	[15502339080] = "pet-simulator-99.lua",
	[15588442388] = "pet-simulator-99.lua",
	[1730877806] = "grand-piece-online.lua",
	[3978370137] = "grand-piece-online.lua",
	[7465136166] = "grand-piece-online.lua",
	[4855457388] = "demonfall.lua",
	[5094651510] = "demonfall.lua",
	[71315343] = "dragon-ball-rage.lua",
	[1362482151] = "dragon-ball-rage.lua",
	[3371469539] = "dragon-ball-rage.lua",
	[15669378828] = "dragon-ball-rage.lua",
	[3336119605] = "dragon-ball-rage.lua",
	[1357512648] = "dragon-ball-rage.lua",
	[16732694052] = "fisch.lua",
	[4520749081] = "king-legacy.lua",
	[6381829480] = "king-legacy.lua",
	[15759515082] = "king-legacy.lua",
	[7056922815] = "reaper-2.lua",
	[12634378292] = "reaper-2.lua",
	[8934886191] = "reaper-2.lua",
	[12634382039] = "reaper-2.lua",
}

local function achar(raiz, ...)
	for _, nome in ipairs({ ... }) do
		raiz = raiz and raiz:FindFirstChild(nome)
	end
	return raiz
end

-- Cada mapa do Peroxide tem um id, mas o universo e um so. Anoto na primeira vez que reconheco
local function ehPeroxide()
	local arquivo = "NiaHHub-universo-peroxide.txt"
	local certo = game.PlaceId == 9096881148
	if not certo then
		local ok, u = pcall(function()
			return readfile(arquivo)
		end)
		if ok and u == tostring(game.GameId) then
			return true
		end
		local foi, info = pcall(function()
			return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId)
		end)
		certo = foi and type(info) == "table" and string.find(string.lower(tostring(info.Name)), "peroxide", 1, true) ~= nil
	end
	if certo then
		pcall(function()
			writefile(arquivo, tostring(game.GameId))
		end)
	end
	return certo
end

-- STAND OUT: a raid pode ser outro lugar do mesmo jogo. Anoto o universo quando entro no mapa principal
local function ehStandOut()
	local arquivo = "NiaHHub-universo-standout.txt"
	if game.PlaceId == 128828638194450 then
		pcall(function()
			writefile(arquivo, tostring(game.GameId))
		end)
		return true
	end
	local ok, u = pcall(function()
		return readfile(arquivo)
	end)
	return ok and game.GameId ~= 0 and u == tostring(game.GameId) or achar(workspace, "Game", "Map", "ScrapPlatform") ~= nil
end

-- A UNIVERSAL TIME: a ilha e o laboratorio podem ser outro lugar do mesmo jogo
local function ehAUT()
	local arquivo = "NiaHHub-universo-aut.txt"
	if game.PlaceId == 5130598377 then
		pcall(function()
			writefile(arquivo, tostring(game.GameId))
		end)
		return true
	end
	local ok, u = pcall(function()
		return readfile(arquivo)
	end)
	return ok and game.GameId ~= 0 and u == tostring(game.GameId)
		or achar(workspace, "Living") ~= nil and achar(workspace, "NPCS") ~= nil and achar(workspace, "ItemSpawns") ~= nil
		or achar(rs, "ReplicatedModules", "KnitPackage") ~= nil and achar(workspace, "Living") ~= nil
end

local function descobrir()
	if ehAUT() then
		return "a-universal-time.lua"
	end
	if ehStandOut() then
		return "stand-out.lua"
	end
	-- Lobby e fases sao lugares diferentes, mas a ficha "StatDisplay" existe em todos
	if game.GameId == 2655311011 or game.PlaceId == 6938803436 or game.PlaceId == 7274690025 or game.PlaceId == 6990129309 or achar(rs, "RemoteFunctions", "MainRemoteFunction") and (achar(workspace, "Folders", "Monsters") or achar(workspace, "GameMap")) then
		return "anime-dimensions.lua"
	end
	if game.PlaceId == 9096881148 and ehPeroxide() then
		return "peroxide.lua"
	end
	if game.GameId == 10790264741 then
		return "color-mix.lua"
	elseif game.GameId == 2160907981 then
		return "spray-paint.lua"
	end
	if game.GameId == 3761186887 or (achar(workspace, "Buildings") and achar(workspace, "Entities") and achar(workspace, "Ignored", "Interacts")) then
		return "apeirophobia.lua"
	elseif game.GameId == 3317771874 then
		return "pet-simulator-99.lua"
	elseif game.GameId == 648454481 then
		return "grand-piece-online.lua"
	elseif game.GameId == 2644656496 or achar(workspace, "NPC Zones") and achar(workspace, "Npc_Workspace", "QuestGivers") then
		return "haze-seas.lua"
	elseif PELO_ID[game.PlaceId] then
		return PELO_ID[game.PlaceId]
	elseif achar(rs, "GameData", "LatestRoom") and achar(workspace, "CurrentRooms") then
		return "doors.lua"
	elseif achar(rs, "Remotes", "Async") and achar(rs, "Remotes", "Sync") and achar(workspace, "Npcs") then
		return "demonfall.lua"
	elseif achar(workspace, "Item_Spawns", "Items") and achar(workspace, "Living") and achar(workspace, "Dialogues") then
		return "yba.lua"
	elseif achar(rs, "packages", "Net", "RF/FishingRod/Cast") then
		return "fisch.lua"
	elseif achar(rs, "Remotes", "CommF_") then
		return "blox-fruits.lua"
	elseif achar(workspace, "Monster", "Mon") and achar(workspace, "AllNPC") then
		return "king-legacy.lua"
	elseif achar(rs, "Remotes", "TakeQuest") and achar(workspace, "Living") and achar(workspace, "NPCs") then
		return "reaper-2.lua"
	elseif achar(rs, "StorageRemote", "Slot1") and achar(workspace, "Living") then
		return "sakura-stand.lua"
	elseif achar(workspace, "FlowerZones") and achar(workspace, "Honeycombs") then
		return "bee-swarm.lua"
	elseif achar(workspace, "Plots") and (achar(rs, "Packages", "Networking") or achar(rs, "Network"))
		and (achar(rs, "Data", "Guards") or achar(rs, "Directory", "Guards"))
	then
		return "steal-an-egg.lua"
	elseif achar(workspace, "Map", "Stages") and achar(player, "PlayerScripts", "ClientActor") then
		return "funky-friday.lua"
	elseif achar(workspace, "RouteGuide") and achar(workspace, "Trucks") then
		return "truck-driver.lua"
	elseif achar(rs, "Modules", "Client", "Jobs", "Tasks") and achar(workspace, "Game", "Jobs") then
		return "driving-empire.lua"
	elseif achar(workspace, "TrafficFolder") then
		return "ghost-driver.lua"
	elseif ehPeroxide() then
		return "peroxide.lua"
	end
	return nil
end

-- Trocou de mar ou entrou na partida do DOORS: abre de novo sozinho
local teleporte = queue_on_teleport or (syn and syn.queue_on_teleport) or queueonteleport
if teleporte and not env.NiaHTeleporte then
	env.NiaHTeleporte = true
	pcall(teleporte, 'loadstring(game:HttpGet("' .. BASE .. 'niah.lua"))()')
end

local arquivo
for _ = 1, 16 do
	arquivo = descobrir()
	if arquivo then
		break
	end
	task.wait(0.5)
end
abrir(arquivo or "menu.lua")

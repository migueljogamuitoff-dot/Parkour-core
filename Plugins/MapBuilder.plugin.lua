--!strict
-- Parkour Legends Map Builder
-- Gera um arquipelago flutuante e uma rota de parkour de 30 etapas.
-- Seguro para reexecutar: substitui somente Workspace.ParkourLegends_Map.

local ChangeHistoryService = game:GetService("ChangeHistoryService")
local Workspace = game:GetService("Workspace")

local TOOLBAR = plugin:CreateToolbar("Parkour Legends")
local BUILD_BUTTON = TOOLBAR:CreateButton(
	"BuildParkourLegends",
	"Gerar ou reconstruir o mapa Parkour Legends",
	"",
	"Build Map"
)
BUILD_BUTTON.ClickableWhenViewportHidden = true

local ROOT_NAME = "ParkourLegends_Map"

local C = {
	Deep = Color3.fromRGB(17, 34, 55),
	Night = Color3.fromRGB(24, 48, 73),
	Stone = Color3.fromRGB(220, 231, 230),
	StoneDark = Color3.fromRGB(104, 130, 137),
	Turquoise = Color3.fromRGB(39, 220, 205),
	Blue = Color3.fromRGB(58, 151, 255),
	Gold = Color3.fromRGB(255, 205, 92),
	Coral = Color3.fromRGB(255, 126, 111),
	Green = Color3.fromRGB(75, 181, 130),
	White = Color3.fromRGB(250, 255, 255),
}

local function makePart(parent: Instance, name: string, size: Vector3, cf: CFrame, color: Color3, material: Enum.Material?, shape: Enum.PartType?)
	local p = Instance.new("Part")
	p.Name = name
	p.Size = size
	p.CFrame = cf
	p.Anchored = true
	p.CanCollide = true
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.Material = material or Enum.Material.SmoothPlastic
	p.Color = color
	if shape then p.Shape = shape end
	p.Parent = parent
	return p
end

local function addGlow(parent: Instance, name: string, size: Vector3, cf: CFrame, color: Color3)
	local p = makePart(parent, name, size, cf, color, Enum.Material.Neon)
	p.CanCollide = false
	return p
end

local function addSign(parent: Instance, text: string, cf: CFrame, width: number, height: number, color: Color3)
	local board = makePart(parent, "Sign_" .. text:gsub("%W", ""), Vector3.new(width, height, 0.5), cf, C.Deep, Enum.Material.SmoothPlastic)
	board.CanCollide = false
	local gui = Instance.new("SurfaceGui")
	gui.Name = "SignSurface"
	gui.Face = Enum.NormalId.Front
	gui.CanvasSize = Vector2.new(900, 260)
	gui.Parent = board
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Text = text
	label.TextColor3 = color
	label.TextScaled = true
	label.Font = Enum.Font.GothamBlack
	label.Parent = gui
	return board
end

local function addTree(parent: Instance, origin: Vector3, scale: number)
	local trunk = makePart(parent, "PalmTrunk", Vector3.new(1.1, 7, 1.1) * scale, CFrame.new(origin + Vector3.new(0, 3.5 * scale, 0)) * CFrame.Angles(0, 0, math.rad(81)), C.StoneDark, Enum.Material.Wood)
	trunk.Shape = Enum.PartType.Cylinder
	for i = 1, 5 do
		local angle = (math.pi * 2 / 5) * i
		local leaf = makePart(parent, "PalmLeaf", Vector3.new(1.1, 0.45, 7) * scale, CFrame.new(origin + Vector3.new(math.cos(angle) * 1.3 * scale, 7 * scale, math.sin(angle) * 1.3 * scale)) * CFrame.Angles(math.rad(-18), -angle, math.rad(18)), C.Green, Enum.Material.Grass)
		leaf.CanCollide = false
	end
end

local function buildMap()
	local old = Workspace:FindFirstChild(ROOT_NAME)
	if old then old:Destroy() end

	local root = Instance.new("Folder")
	root.Name = ROOT_NAME
	root.Parent = Workspace

	local islands = Instance.new("Folder")
	islands.Name = "FloatingIslands"
	islands.Parent = root

	local lobby = Instance.new("Folder")
	lobby.Name = "Lobby"
	lobby.Parent = root

	local course = Instance.new("Folder")
	course.Name = "ParkourCourse_30Stages"
	course.Parent = root

	local deco = Instance.new("Folder")
	deco.Name = "Decoration"
	deco.Parent = root

	-- Lobby island: layered floating rock base and a bright circular plaza.
	makePart(islands, "LobbyIslandTop", Vector3.new(94, 8, 94), CFrame.new(0, 0, 0), C.Stone, Enum.Material.Slate)
	makePart(islands, "LobbyIslandUnderside", Vector3.new(66, 18, 66), CFrame.new(0, -11, 0), C.StoneDark, Enum.Material.Rock)
	makePart(lobby, "MainPlaza", Vector3.new(66, 1.5, 66), CFrame.new(0, 4.6, 0), C.Stone, Enum.Material.Marble)
	makePart(lobby, "PlazaInset", Vector3.new(42, 0.25, 42), CFrame.new(0, 5.48, 0), C.Night, Enum.Material.SmoothPlastic)
	makePart(lobby, "PlazaCenter", Vector3.new(34, 0.35, 34), CFrame.new(0, 5.7, 0), C.Stone, Enum.Material.Marble)

	for i = 1, 4 do
		local angle = math.rad(i * 90)
		local x, z = math.cos(angle) * 25, math.sin(angle) * 25
		makePart(lobby, "Pillar_" .. i, Vector3.new(3, 13, 3), CFrame.new(x, 11, z), C.StoneDark, Enum.Material.Marble)
		addGlow(lobby, "PillarLight_" .. i, Vector3.new(3.2, 0.45, 3.2), CFrame.new(x, 15.5, z), C.Turquoise)
	end

	-- Spawn dais and welcome sign.
	makePart(lobby, "SpawnDais", Vector3.new(18, 1, 18), CFrame.new(0, 6.2, 0), C.Gold, Enum.Material.Marble)
	makePart(lobby, "SpawnPad", Vector3.new(12, 0.5, 12), CFrame.new(0, 7, 0), C.Turquoise, Enum.Material.Neon)
	local spawn = Instance.new("SpawnLocation")
	spawn.Name = "ParkourLegends_Spawn"
	spawn.Size = Vector3.new(8, 1, 8)
	spawn.CFrame = CFrame.new(0, 8, 0)
	spawn.Anchored = true
	spawn.Neutral = true
	spawn.Duration = 0
	spawn.Color = C.White
	spawn.Material = Enum.Material.Neon
	spawn.Parent = lobby
	addSign(lobby, "PARKOUR LEGENDS", CFrame.new(0, 15, -27), 25, 6, C.Gold)
	addSign(lobby, "30 STAGES  •  REACH THE SKY", CFrame.new(0, 10, -27), 23, 2.5, C.Turquoise)

	-- Decorative pools, waterfall ribbons and palms around the plaza.
	for i = 1, 4 do
		local angle = math.rad(45 + (i - 1) * 90)
		local x, z = math.cos(angle) * 34, math.sin(angle) * 34
		makePart(deco, "PoolStone_" .. i, Vector3.new(12, 1, 8), CFrame.new(x, 5, z), C.StoneDark, Enum.Material.Slate)
		local water = makePart(deco, "GlowingPool_" .. i, Vector3.new(9, 0.25, 5), CFrame.new(x, 5.65, z), C.Blue, Enum.Material.Neon)
		water.Transparency = 0.2
		water.CanCollide = false
		addTree(deco, Vector3.new(x + 5, 5, z + 4), 0.65)
	end

	-- Floating stepping stones around the outside of the island.
	for i = 1, 12 do
		local a = math.rad(i * 30)
		local pos = Vector3.new(math.cos(a) * 53, -3 - (i % 3) * 2, math.sin(a) * 53)
		makePart(islands, "FloatingRock_" .. i, Vector3.new(10, 3, 9), CFrame.new(pos) * CFrame.Angles(0, a, math.rad((i % 2 == 0) and 8 or -8)), C.StoneDark, Enum.Material.Rock)
		addGlow(deco, "RockGlow_" .. i, Vector3.new(5, 0.25, 5), CFrame.new(pos + Vector3.new(0, 1.7, 0)), C.Turquoise)
	end

	-- Course begins at the north edge and climbs through a scenic sky route.
	local start = Vector3.new(0, 8, -53)
	local previous = start
	local checkpointStages = {[5] = true, [10] = true, [15] = true, [20] = true, [25] = true}

	for stage = 1, 30 do
		local x = math.sin(stage * 0.72) * 15
		local z = -42 - stage * 12.5
		local y = 8 + stage * 2.2
		local pos = Vector3.new(x, y, z)
		local size = (stage % 4 == 0) and Vector3.new(11, 1.4, 11) or Vector3.new(8, 1.2, 8)
		local color = (stage <= 10 and C.Turquoise) or (stage <= 20 and C.Blue) or C.Gold

		-- Safe approach platform and alternating obstacle shapes.
		local platform = makePart(course, string.format("Stage_%02d_Platform", stage), size, CFrame.new(pos), color, Enum.Material.SmoothPlastic)
		platform:SetAttribute("StageNumber", stage)
		platform:SetAttribute("IsCheckpoint", checkpointStages[stage] == true)

		if stage % 3 == 0 then
			local hazard = makePart(course, string.format("Stage_%02d_Hazard", stage), Vector3.new(2, 0.7, 5), CFrame.new(pos + Vector3.new(0, 1.05, 0)), C.Coral, Enum.Material.Neon)
			hazard.CanCollide = false
			hazard:SetAttribute("Hazard", true)
		elseif stage % 3 == 1 then
			local orb = makePart(course, string.format("Stage_%02d_Orb", stage), Vector3.new(2.5, 2.5, 2.5), CFrame.new(pos + Vector3.new(0, 2.3, 0)), C.Gold, Enum.Material.Neon, Enum.PartType.Ball)
			orb.CanCollide = false
		else
			makePart(course, string.format("Stage_%02d_Beam", stage), Vector3.new(2, 0.8, 10), CFrame.new(pos + Vector3.new(0, 1.1, 0)) * CFrame.Angles(0, math.rad(stage * 19), 0), C.Stone, Enum.Material.Marble)
		end

		if checkpointStages[stage] then
			local cp = makePart(course, string.format("Checkpoint_%02d", stage), Vector3.new(5, 0.35, 5), CFrame.new(pos + Vector3.new(0, 1.0, 0)), C.Green, Enum.Material.Neon)
			cp.CanCollide = false
			cp:SetAttribute("CheckpointStage", stage)
			cp:SetAttribute("IsCheckpoint", true)
			local light = Instance.new("PointLight")
			light.Color = C.Green
			light.Brightness = 1.5
			light.Range = 12
			light.Parent = cp
		end

		-- Small side markers make the route readable from a distance.
		local marker = addGlow(course, string.format("Stage_%02d_Marker", stage), Vector3.new(0.45, 4, 0.45), CFrame.new(pos + Vector3.new(0, 3.2, 0)), color)
		marker.CanCollide = false
		previous = pos
	end

	-- Finish island and trophy.
	local finish = Vector3.new(0, 78, -445)
	makePart(islands, "FinishIsland", Vector3.new(54, 7, 54), CFrame.new(finish), C.Stone, Enum.Material.Marble)
	makePart(islands, "FinishLowerRock", Vector3.new(38, 13, 38), CFrame.new(finish + Vector3.new(0, -9, 0)), C.StoneDark, Enum.Material.Rock)
	makePart(course, "FinishPlatform", Vector3.new(30, 1.5, 30), CFrame.new(finish + Vector3.new(0, 4.3, 0)), C.Gold, Enum.Material.Neon)
	addSign(course, "LEGENDARY!", CFrame.new(finish + Vector3.new(0, 13, -19)), 20, 5, C.Gold)
	local trophy = makePart(course, "SkyTrophy", Vector3.new(5, 9, 5), CFrame.new(finish + Vector3.new(0, 11, 0)) * CFrame.Angles(0, 0, math.rad(90)), C.Gold, Enum.Material.Metal)
	trophy.Shape = Enum.PartType.Cylinder
	local trophyLight = Instance.new("PointLight")
	trophyLight.Color = C.Gold
	trophyLight.Brightness = 3
	trophyLight.Range = 28
	trophyLight.Parent = trophy

	-- Ambient floating cloud platforms (non-colliding visual accents).
	for i = 1, 16 do
		local a = math.rad(i * 22.5)
		local p = Vector3.new(math.cos(a) * (72 + (i % 3) * 8), 20 + (i % 5) * 8, -180 + math.sin(a) * 55)
		local cloud = makePart(deco, "CloudAccent_" .. i, Vector3.new(18, 2, 12), CFrame.new(p), C.White, Enum.Material.SmoothPlastic)
		cloud.Transparency = 0.42
		cloud.CanCollide = false
	end

	-- Lighting mood: bright sky adventure, no external assets required.
	local lighting = game:GetService("Lighting")
	lighting.ClockTime = 14.5
	lighting.Brightness = 2
	lighting.Ambient = Color3.fromRGB(135, 164, 185)
	lighting.OutdoorAmbient = Color3.fromRGB(170, 195, 210)
	lighting.FogColor = Color3.fromRGB(185, 225, 240)
	lighting.FogEnd = 1200

	local atmosphere = lighting:FindFirstChildOfClass("Atmosphere")
	if not atmosphere then
		atmosphere = Instance.new("Atmosphere")
		atmosphere.Parent = lighting
	end
	atmosphere.Density = 0.22
	atmosphere.Offset = 0.15
	atmosphere.Color = Color3.fromRGB(205, 235, 245)
	atmosphere.Decay = Color3.fromRGB(100, 155, 190)
	atmosphere.Glare = 0.18
	atmosphere.Haze = 1.2

	print("[Parkour Legends] Mapa criado: lobby + 30 etapas + ilha final.")
	return root
end

BUILD_BUTTON.Click:Connect(function()
	local recording = false
	pcall(function()
		ChangeHistoryService:SetWaypoint("Antes de gerar Parkour Legends")
		recording = true
	end)

	local ok, result = pcall(buildMap)
	if ok then
		pcall(function()
			ChangeHistoryService:SetWaypoint("Gerar Parkour Legends")
		end)
		print("[Parkour Legends] Construção concluída. Confira Workspace > " .. ROOT_NAME)
	else
		warn("[Parkour Legends] Erro ao construir: " .. tostring(result))
	end
end)

print("[Parkour Legends] Builder carregado. Use Plugins > Parkour Legends > Build Map.")

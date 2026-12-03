--!strict
-- THE CHAOS - Cute World Builder
-- Cria um mundo colorido de jardim, vila e colecionaveis.
-- Reexecutar substitui somente Workspace.TheChaos_Map.

local ChangeHistoryService = game:GetService("ChangeHistoryService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")

local TOOLBAR = plugin:CreateToolbar("THE CHAOS")
local BUILD_BUTTON = TOOLBAR:CreateButton(
	"BuildTheChaos",
	"Construir o mundo fofo de THE CHAOS",
	"",
	"Build World"
)
BUILD_BUTTON.ClickableWhenViewportHidden = true

local ROOT_NAME = "TheChaos_Map"

local C = {
	Grass = Color3.fromRGB(112, 196, 105),
	GrassLight = Color3.fromRGB(157, 218, 119),
	DarkGrass = Color3.fromRGB(75, 151, 83),
	Dirt = Color3.fromRGB(155, 108, 70),
	Path = Color3.fromRGB(226, 194, 145),
	Wood = Color3.fromRGB(139, 91, 58),
	WoodLight = Color3.fromRGB(190, 135, 86),
	Cream = Color3.fromRGB(255, 241, 205),
	White = Color3.fromRGB(255, 255, 245),
	Pink = Color3.fromRGB(255, 145, 183),
	Peach = Color3.fromRGB(255, 177, 135),
	Yellow = Color3.fromRGB(255, 220, 105),
	Blue = Color3.fromRGB(126, 196, 245),
	Lilac = Color3.fromRGB(185, 158, 235),
	Water = Color3.fromRGB(111, 205, 225),
	Red = Color3.fromRGB(238, 105, 105),
	Green = Color3.fromRGB(105, 190, 112),
}

local function part(parent: Instance, name: string, size: Vector3, cf: CFrame, color: Color3, material: Enum.Material?, shape: Enum.PartType?)
	local p = Instance.new("Part")
	p.Name = name
	p.Size = size
	p.CFrame = cf
	p.Anchored = true
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.Material = material or Enum.Material.SmoothPlastic
	p.Color = color
	if shape then p.Shape = shape end
	p.Parent = parent
	return p
end

local function ball(parent: Instance, name: string, position: Vector3, size: Vector3, color: Color3)
	local p = part(parent, name, size, CFrame.new(position), color, Enum.Material.SmoothPlastic, Enum.PartType.Ball)
	p.CanCollide = false
	return p
end

local function sign(parent: Instance, title: string, subtitle: string, position: Vector3, width: number, color: Color3)
	local board = part(parent, "Sign_" .. title:gsub("%W", ""), Vector3.new(width, 5, 0.7), CFrame.new(position), C.Wood, Enum.Material.Wood)
	local gui = Instance.new("SurfaceGui")
	gui.Face = Enum.NormalId.Front
	gui.CanvasSize = Vector2.new(900, 420)
	gui.Parent = board
	local frame = Instance.new("Frame")
	frame.Size = UDim2.fromScale(1, 1)
	frame.BackgroundColor3 = color
	frame.BorderSizePixel = 0
	frame.Parent = gui
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, -20, 0.58, 0)
	label.Position = UDim2.fromOffset(10, 4)
	label.BackgroundTransparency = 1
	label.Text = title
	label.TextColor3 = Color3.fromRGB(91, 65, 51)
	label.TextScaled = true
	label.Font = Enum.Font.FredokaOne
	label.Parent = frame
	local sub = Instance.new("TextLabel")
	sub.Size = UDim2.new(1, -20, 0.32, 0)
	sub.Position = UDim2.new(0, 10, 0.62, 0)
	sub.BackgroundTransparency = 1
	sub.Text = subtitle
	sub.TextColor3 = Color3.fromRGB(112, 83, 63)
	sub.TextScaled = true
	sub.Font = Enum.Font.GothamBold
	sub.Parent = frame
	return board
end

local function tree(parent: Instance, origin: Vector3, scale: number, fruitColor: Color3?)
	part(parent, "TreeTrunk", Vector3.new(2.2, 6, 2.2) * scale, CFrame.new(origin + Vector3.new(0, 3 * scale, 0)), C.Wood, Enum.Material.Wood)
	ball(parent, "TreeCrown", origin + Vector3.new(0, 7 * scale, 0), Vector3.new(9, 8, 9) * scale, C.GrassLight)
	ball(parent, "TreeCrownSide", origin + Vector3.new(3 * scale, 6 * scale, 1 * scale), Vector3.new(6, 6, 6) * scale, C.Grass)
	ball(parent, "TreeCrownSide", origin + Vector3.new(-3 * scale, 6 * scale, -1 * scale), Vector3.new(6, 6, 6) * scale, C.Grass)
	if fruitColor then
		for i = 1, 4 do
			local a = math.rad(i * 90)
			ball(parent, "Fruit", origin + Vector3.new(math.cos(a) * 3.3 * scale, 7.2 * scale, math.sin(a) * 3.3 * scale), Vector3.new(1.4, 1.4, 1.4) * scale, fruitColor)
		end
	end
end

local function flower(parent: Instance, origin: Vector3, petalColor: Color3, scale: number)
	part(parent, "FlowerStem", Vector3.new(0.35, 2.2, 0.35) * scale, CFrame.new(origin + Vector3.new(0, 1.1 * scale, 0)), C.Green, Enum.Material.Grass)
	ball(parent, "FlowerCenter", origin + Vector3.new(0, 2.25 * scale, 0), Vector3.new(0.9, 0.9, 0.9) * scale, C.Yellow)
	for i = 1, 5 do
		local a = math.rad(i * 72)
		ball(parent, "FlowerPetal", origin + Vector3.new(math.cos(a) * 0.85 * scale, 2.25 * scale, math.sin(a) * 0.85 * scale), Vector3.new(1.15, 0.75, 1.15) * scale, petalColor)
	end
end

local function fence(parent: Instance, center: Vector3, width: number, depth: number)
	local y = center.Y + 1.2
	for _, zSide in ipairs({-depth / 2, depth / 2}) do
		part(parent, "FenceRail", Vector3.new(width, 0.45, 0.45), CFrame.new(center.X, y, center.Z + zSide), C.WoodLight, Enum.Material.Wood)
		for x = -width / 2, width / 2, 5 do
			part(parent, "FencePost", Vector3.new(0.65, 2.5, 0.65), CFrame.new(center.X + x, y, center.Z + zSide), C.Wood, Enum.Material.Wood)
		end
	end
	for _, xSide in ipairs({-width / 2, width / 2}) do
		part(parent, "FenceRail", Vector3.new(0.45, 0.45, depth), CFrame.new(center.X + xSide, y, center.Z), C.WoodLight, Enum.Material.Wood)
		for z = -depth / 2, depth / 2, 5 do
			part(parent, "FencePost", Vector3.new(0.65, 2.5, 0.65), CFrame.new(center.X + xSide, y, center.Z + z), C.Wood, Enum.Material.Wood)
		end
	end
end

local function cottage(parent: Instance, center: Vector3, wallColor: Color3, roofColor: Color3, label: string)
	part(parent, "CottageWalls", Vector3.new(18, 12, 14), CFrame.new(center + Vector3.new(0, 6, 0)), wallColor, Enum.Material.SmoothPlastic)
	part(parent, "CottageRoof", Vector3.new(21, 2, 17), CFrame.new(center + Vector3.new(0, 13, 0)), roofColor, Enum.Material.SmoothPlastic)
	part(parent, "Door", Vector3.new(3.5, 7, 0.5), CFrame.new(center + Vector3.new(0, 3.5, -7.3)), C.Wood, Enum.Material.Wood)
	for _, x in ipairs({-5, 5}) do
		part(parent, "Window", Vector3.new(3, 3, 0.4), CFrame.new(center + Vector3.new(x, 7, -7.35)), C.Blue, Enum.Material.Glass)
	end
	sign(parent, label, "Venha brincar!", center + Vector3.new(0, 17, -8), 17, C.Cream)
end

local function buildMap()
	local old = Workspace:FindFirstChild(ROOT_NAME)
	if old then old:Destroy() end

	local root = Instance.new("Folder")
	root.Name = ROOT_NAME
	root.Parent = Workspace

	local ground = Instance.new("Folder")
	ground.Name = "MeadowsAndPaths"
	ground.Parent = root
	local hub = Instance.new("Folder")
	hub.Name = "HappyVillage"
	hub.Parent = root
	local plots = Instance.new("Folder")
	plots.Name = "PlayerGardens"
	plots.Parent = root
	local shops = Instance.new("Folder")
	shops.Name = "CuteShops"
	shops.Parent = root
	local decorations = Instance.new("Folder")
	decorations.Name = "FlowersTreesAndSecrets"
	decorations.Parent = root

	-- A bright, walkable meadow instead of a futuristic floating arena.
	part(ground, "MainMeadow", Vector3.new(440, 8, 440), CFrame.new(0, -4, 0), C.Grass, Enum.Material.Grass)
	part(ground, "VillagePath_NS", Vector3.new(22, 0.35, 390), CFrame.new(0, 0.2, 0), C.Path, Enum.Material.Ground)
	part(ground, "VillagePath_EW", Vector3.new(390, 0.35, 22), CFrame.new(0, 0.22, 0), C.Path, Enum.Material.Ground)
	part(ground, "CentralRoundabout", Vector3.new(74, 0.5, 74), CFrame.new(0, 0.35, 0), C.Path, Enum.Material.Ground)
	part(ground, "CentralGrassIsland", Vector3.new(48, 0.6, 48), CFrame.new(0, 0.62, 0), C.GrassLight, Enum.Material.Grass)

	-- Spawn garden, fountain and THE CHAOS welcome sign.
	part(hub, "SpawnGarden", Vector3.new(42, 1, 42), CFrame.new(0, 1, 0), C.GrassLight, Enum.Material.Grass)
	local spawn = Instance.new("SpawnLocation")
	spawn.Name = "TheChaosSpawn"
	spawn.Size = Vector3.new(9, 1, 9)
	spawn.CFrame = CFrame.new(0, 2, 0)
	spawn.Anchored = true
	spawn.Neutral = true
	spawn.Duration = 0
	spawn.Color = C.Pink
	spawn.Material = Enum.Material.SmoothPlastic
	spawn.Parent = hub
	part(hub, "FountainBase", Vector3.new(13, 1.2, 13), CFrame.new(0, 1.5, -17) * CFrame.Angles(0, 0, math.rad(90)), C.Cream, Enum.Material.Marble, Enum.PartType.Cylinder)
	part(hub, "FountainWater", Vector3.new(10, 0.35, 10), CFrame.new(0, 2.2, -17) * CFrame.Angles(0, 0, math.rad(90)), C.Water, Enum.Material.Glass, Enum.PartType.Cylinder)
	part(hub, "FountainStem", Vector3.new(2, 4, 2), CFrame.new(0, 4, -17), C.Cream, Enum.Material.Marble)
	ball(hub, "FountainTop", Vector3.new(0, 6.4, -17), Vector3.new(4, 4, 4), C.Water)
	sign(hub, "THE CHAOS", "Um mundinho cheio de surpresas!", Vector3.new(0, 10, -35), 28, C.Pink)

	-- Eight personal garden plots with a starter cottage and planting beds.
	local plotColors = {C.Pink, C.Blue, C.Yellow, C.Lilac, C.Green, C.Peach, C.Red, C.Water}
	for i = 1, 8 do
		local angle = math.rad((i - 1) * 45)
		local center = Vector3.new(math.cos(angle) * 145, 0.4, math.sin(angle) * 145)
		local plot = Instance.new("Folder")
		plot.Name = string.format("GardenPlot_%02d", i)
		plot:SetAttribute("PlotNumber", i)
		plot.Parent = plots
		part(plot, "GardenLand", Vector3.new(66, 1, 66), CFrame.new(center), C.GrassLight, Enum.Material.Grass)
		fence(plot, center + Vector3.new(0, 0, 0), 62, 62)
		part(plot, "HouseBase", Vector3.new(23, 1, 20), CFrame.new(center + Vector3.new(0, 1, -15)), C.Path, Enum.Material.Ground)
		cottage(plot, center + Vector3.new(0, 1.5, -15), C.Cream, plotColors[i], "CASINHA " .. i)
		for row = 0, 1 do
			for col = 0, 2 do
				local bedPos = center + Vector3.new(-18 + col * 18, 1.1, 9 + row * 17)
				part(plot, "PlantingBed", Vector3.new(14, 1, 12), CFrame.new(bedPos), C.Dirt, Enum.Material.Ground)
				for f = 1, 3 do
					local fx = bedPos.X - 4 + f * 3
					flower(plot, Vector3.new(fx, 1.7, bedPos.Z), ({C.Pink, C.Yellow, C.Lilac})[((f + i) % 3) + 1], 0.65)
				end
			end
		end
		sign(plot, "JARDIM " .. i, "Seu cantinho especial", center + Vector3.new(0, 10, 31), 18, plotColors[i])
		local mailbox = part(plot, "Mailbox", Vector3.new(2.5, 3, 2), CFrame.new(center + Vector3.new(-27, 2, -25)), plotColors[i], Enum.Material.SmoothPlastic)
		ball(plot, "MailboxFlag", mailbox.Position + Vector3.new(1.4, 1, 0), Vector3.new(1.2, 1.2, 1.2), C.Red)
	end

	-- Egg and pet shop, with giant decorative eggs.
	cottage(shops, Vector3.new(-75, 1, -78), C.Cream, C.Pink, "LOJA DE OVOS")
	sign(shops, "OVOS MISTERIOSOS", "Qual surpresa vai nascer?", Vector3.new(-75, 10, -90), 24, C.Yellow)
	local eggColors = {C.Pink, C.Blue, C.Yellow, C.Lilac, C.Green}
	for i = 1, 5 do
		local x = -91 + (i - 1) * 8
		local egg = ball(shops, "MysteryEgg_" .. i, Vector3.new(x, 4.5, -62), Vector3.new(5, 7, 5), eggColors[i])
		egg:SetAttribute("EggDisplay", true)
		ball(shops, "EggSpot", Vector3.new(x, 1.2, -62), Vector3.new(6, 0.7, 6), C.Cream)
	end

	-- Seed shop and a small market.
	cottage(shops, Vector3.new(78, 1, -78), C.Cream, C.Green, "LOJA DE SEMENTES")
	sign(shops, "SEMENTINHAS", "Plante, cuide e colha!", Vector3.new(78, 10, -90), 22, C.Green)
	for i = 1, 4 do
		local x = 58 + i * 9
		part(shops, "SeedSack", Vector3.new(5, 4, 4), CFrame.new(x, 2.8, -60), C.Dirt, Enum.Material.Fabric)
		flower(shops, Vector3.new(x, 5, -60), eggColors[((i - 1) % #eggColors) + 1], 0.8)
	end

	-- A friendly pond and a tiny bridge.
	part(decorations, "PondBank", Vector3.new(48, 1, 34), CFrame.new(0, 0.5, 83) * CFrame.Angles(0, 0, math.rad(90)), C.Dirt, Enum.Material.Ground, Enum.PartType.Cylinder)
	part(decorations, "PondWater", Vector3.new(42, 0.45, 28), CFrame.new(0, 1.1, 83) * CFrame.Angles(0, 0, math.rad(90)), C.Water, Enum.Material.Glass, Enum.PartType.Cylinder)
	part(decorations, "PondBridge", Vector3.new(12, 1, 34), CFrame.new(0, 2, 83), C.WoodLight, Enum.Material.Wood)
	for i = 1, 8 do
		local a = math.rad(i * 45)
		local x, z = math.cos(a) * 31, 83 + math.sin(a) * 24
		flower(decorations, Vector3.new(x, 1, z), ({C.Pink, C.Yellow, C.Lilac, C.White})[((i - 1) % 4) + 1], 0.8)
	end

	-- Cute forest edge, mushrooms and collectible-looking decorations.
	for i = 1, 22 do
		local a = math.rad(i * (360 / 22))
		local x, z = math.cos(a) * 190, math.sin(a) * 190
		tree(decorations, Vector3.new(x, 0, z), 0.85 + (i % 3) * 0.12, (i % 2 == 0) and C.Pink or C.Yellow)
	end
	for i = 1, 18 do
		local x = ((i * 37) % 150) - 75
		local z = ((i * 53) % 150) - 75
		if math.abs(x) > 28 or math.abs(z) > 28 then
			part(decorations, "MushroomStem", Vector3.new(1.6, 3, 1.6), CFrame.new(x, 1.5, z), C.Cream, Enum.Material.SmoothPlastic)
			ball(decorations, "MushroomCap", Vector3.new(x, 3.2, z), Vector3.new(5, 2.2, 5), (i % 2 == 0) and C.Red or C.Pink)
		end
	end
	for i = 1, 45 do
		local x = ((i * 29) % 340) - 170
		local z = ((i * 47) % 340) - 170
		if math.abs(x) > 32 or math.abs(z) > 32 then
			flower(decorations, Vector3.new(x, 0.7, z), ({C.Pink, C.Yellow, C.Lilac, C.White, C.Blue})[((i - 1) % 5) + 1], 0.45)
		end
	end

	-- A small mysterious grove gives room for future night/monster events,
	-- but keeps the first impression friendly and colorful.
	local grove = part(decorations, "MysteryGrove", Vector3.new(58, 1, 58), CFrame.new(0, 0.7, 160), C.DarkGrass, Enum.Material.Grass)
	grove:SetAttribute("FutureEventArea", true)
	for i = 1, 7 do
		local a = math.rad(i * (360 / 7))
		tree(decorations, Vector3.new(math.cos(a) * 22, 1, 160 + math.sin(a) * 22), 0.9, C.Lilac)
	end
	sign(decorations, "BOSQUE MISTERIOSO", "O que será que aparece à noite?", Vector3.new(0, 9, 132), 25, C.Lilac)

	-- Bright daytime lighting and soft, warm colors.
	Lighting.ClockTime = 13.5
	Lighting.Brightness = 2.4
	Lighting.Ambient = Color3.fromRGB(190, 190, 180)
	Lighting.OutdoorAmbient = Color3.fromRGB(205, 215, 190)
	Lighting.FogColor = Color3.fromRGB(210, 235, 205)
	Lighting.FogEnd = 900
	local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
	if not atmosphere then
		atmosphere = Instance.new("Atmosphere")
		atmosphere.Parent = Lighting
	end
	atmosphere.Density = 0.18
	atmosphere.Offset = 0.1
	atmosphere.Color = Color3.fromRGB(255, 239, 215)
	atmosphere.Decay = Color3.fromRGB(170, 205, 170)
	atmosphere.Glare = 0.08
	atmosphere.Haze = 0.7

	print("[THE CHAOS] Mundo criado: vila, 8 jardins, loja de ovos, sementes, lago e bosque.")
	return root
end

BUILD_BUTTON.Click:Connect(function()
	pcall(function()
		ChangeHistoryService:SetWaypoint("Antes de construir THE CHAOS")
	end)
	local ok, result = pcall(buildMap)
	if ok then
		pcall(function()
			ChangeHistoryService:SetWaypoint("Construir THE CHAOS")
		end)
		print("[THE CHAOS] Construcao concluida. Confira Workspace > " .. ROOT_NAME)
	else
		warn("[THE CHAOS] Erro ao construir: " .. tostring(result))
	end
end)

print("[THE CHAOS] Builder carregado. Use Plugins > THE CHAOS > Build World.")

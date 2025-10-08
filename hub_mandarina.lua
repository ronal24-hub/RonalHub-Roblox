-- // HUB Moderno con botón flotante y borde rainbow //
-- Hecho por ChatGPT & Ronal 🍊

-- Crear ScreenGui
local player = game.Players.LocalPlayer
local gui = script.Parent

-- Crear botón flotante (mandarina)
local button = Instance.new("ImageButton")
button.Name = "MandarinaButton"
button.Parent = gui
button.Size = UDim2.new(0, 70, 0, 70)
button.Position = UDim2.new(0.05, 0, 0.3, 0)
button.BackgroundTransparency = 1
button.Image = "rbxassetid://1234567890" -- 🔸 PON AQUÍ el ID de tu ícono
button.Draggable = true
button.Active = true

-- Crear frame del HUB
local hub = Instance.new("Frame")
hub.Name = "MainHub"
hub.Parent = gui
hub.Size = UDim2.new(0, 250, 0, 200)
hub.Position = UDim2.new(0.35, 0, 0.35, 0)
hub.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
hub.Visible = false

-- Borde rainbow animado
local uiStroke = Instance.new("UIStroke")
uiStroke.Parent = hub
uiStroke.Thickness = 3
uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

-- Esquinas redondeadas
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 15)
corner.Parent = hub

-- Animación de color rainbow
task.spawn(function()
	while task.wait(0.05) do
		local t = tick() * 0.8
		local color = Color3.fromHSV((t % 1), 1, 1)
		uiStroke.Color = color
	end
end)

-- Texto de título
local title = Instance.new("TextLabel")
title.Parent = hub
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundTransparency = 1
title.Text = "🍊 Hub de Ronal"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.TextSize = 20

-- Botón AutoFarm Oro (visual)
local autofarm = Instance.new("TextButton")
autofarm.Parent = hub
autofarm.Size = UDim2.new(0.8, 0, 0, 40)
autofarm.Position = UDim2.new(0.1, 0, 0.4, 0)
autofarm.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
autofarm.TextColor3 = Color3.new(1, 1, 0)
autofarm.Text = "AutoFarm Oro"
autofarm.Font = Enum.Font.GothamSemibold
autofarm.TextSize = 18

local afCorner = Instance.new("UICorner")
afCorner.CornerRadius = UDim.new(0, 10)
afCorner.Parent = autofarm

-- Efecto hover
autofarm.MouseEnter:Connect(function()
	game:GetService("TweenService"):Create(
		autofarm,
		TweenInfo.new(0.3),
		{BackgroundColor3 = Color3.fromRGB(70, 70, 0)}
	):Play()
end)
autofarm.MouseLeave:Connect(function()
	game:GetService("TweenService"):Create(
		autofarm,
		TweenInfo.new(0.3),
		{BackgroundColor3 = Color3.fromRGB(40, 40, 40)}
	):Play()
end)

-- Evento al presionar el botón
autofarm.MouseButton1Click:Connect(function()
	print("🔥 AutoFarm Oro presionado (aquí agregas tu código de minería)")
end)

-- Abrir/cerrar hub al tocar el botón de mandarina
local abierto = false
button.MouseButton1Click:Connect(function()
	abierto = not abierto
	hub.Visible = abierto
end)

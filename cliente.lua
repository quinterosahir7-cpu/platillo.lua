local Players = game:GetService("Players")
local player = Players.LocalPlayer

local PLATILLO_TAMANO = Vector3.new(600, 6, 600)
local PLATILLO_POSICION = Vector3.new(0, 80, 0)

for _, obj in pairs(workspace:GetDescendants()) do
	if obj:IsA("ParticleEmitter")
	or obj:IsA("Smoke")
	or obj:IsA("Fire")
	or obj:IsA("Trail")
	or obj:IsA("Beam") then
		obj.Enabled = false
	end
end

local platillo = Instance.new("Part")
platillo.Name = "PlatilloSoloCliente"
platillo.Size = PLATILLO_TAMANO
platillo.Position = PLATILLO_POSICION
platillo.Anchored = true
platillo.CanCollide = true
platillo.Material = Enum.Material.SmoothPlastic
platillo.Color = Color3.fromRGB(170, 170, 170)
platillo.Parent = workspace

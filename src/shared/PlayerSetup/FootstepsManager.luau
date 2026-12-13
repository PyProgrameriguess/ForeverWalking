--!strict
local self = {}

self.FootstepsSound = {
	[Enum.Material.Grass] = "Grass",
	[Enum.Material.Wood] = "Wood",
	[Enum.Material.Metal] = "Metal",
	[Enum.Material.Concrete] = "Concrete",
	[Enum.Material.Sand] = "Sand",
	[Enum.Material.Asphalt] = "Asphalt",
	[Enum.Material.LeafyGrass] = "LeafyGrass",
	[Enum.Material.Snow] = "Snow",
	[Enum.Material.Mud] = "Mud",
	[Enum.Material.Fabric] = "Fabric",
	[Enum.Material.Cobblestone] = "Cobblestone",
	[Enum.Material.Brick] = "Brick",
	[Enum.Material.Granite] = "Granite",
	[Enum.Material.Pebble] = "Pebble",
	[Enum.Material.Slate] = "Slate",
	[Enum.Material.Marble] = "Marble",
	[Enum.Material.Limestone] = "Limestone",
	[Enum.Material.Sandstone] = "Sandstone",
	[Enum.Material.WoodPlanks] = "WoodPlanks",
	[Enum.Material.Air] = "Air",
	[Enum.Material.Glass] = "Glass",
	[Enum.Material.Basalt] = "Basalt",
	[Enum.Material.CorrodedMetal] = "CorrodedMetal",
	[Enum.Material.DiamondPlate] = "DiamondPlate",
	[Enum.Material.Foil] = "Foil",
	[Enum.Material.Glacier] = "Glacier",
	[Enum.Material.Ice] = "Ice",
	[Enum.Material.Neon] = "Neon",
	[Enum.Material.Pavement] = "Pavement",
	[Enum.Material.Rock] = "Rock",
	[Enum.Material.Salt] = "Salt",
	[Enum.Material.SmoothPlastic] = "SmoothPlastic",
	[Enum.Material.Plastic] = "Plastic",
	[Enum.Material.Leather] = "Leather",
} :: { [any]: string }

function self.CheckMaterial(RootPart: BasePart): string
	local parent = RootPart.Parent
	if not parent then
		return "nil Sound"
	end

	local direction = Vector3.new(0, -10, 0)

	local rayCastParams = RaycastParams.new()
	rayCastParams.FilterType = Enum.RaycastFilterType.Exclude
	rayCastParams.FilterDescendantsInstances = { parent }

	local raycastResult = workspace:Raycast(RootPart.Position, direction, rayCastParams)
	if not raycastResult then
		return "nil Sound"
	end

	return self.FootstepsSound[raycastResult.Material] or "nil Sound"
end

return self

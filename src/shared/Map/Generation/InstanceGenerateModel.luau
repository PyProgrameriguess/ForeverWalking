--!strict
local main = {}
main.__index = main

local DefaultInstance = game:GetService("ReplicatedStorage"):WaitForChild("Tree")

main.GenerateMap = {
	Size = Vector3.new(2048, 20, 2048),
	Item = DefaultInstance,
	Offset = 10,
	Count = 100,
}

-- Zkontroluje, zda se jakýkoliv BasePart uvnitř instance překrývá s jinými objekty ve Workspace
local function hasCollision(instance: Instance): boolean
	local overlapParams = OverlapParams.new()
	overlapParams.FilterType = Enum.RaycastFilterType.Exclude
	overlapParams.FilterDescendantsInstances = { instance }

	if instance:IsA("BasePart") then
		return #workspace:GetPartsInPart(instance, overlapParams) > 0
	end

	for _, descendant in ipairs(instance:GetDescendants()) do
		if descendant:IsA("BasePart") then
			if #workspace:GetPartsInPart(descendant, overlapParams) > 0 then
				return true
			end
		end
	end

	return false
end

local function IsInRange(instance: Instance): boolean
	local overlapParams = OverlapParams.new()
	overlapParams.FilterType = Enum.RaycastFilterType.Exclude
	overlapParams.FilterDescendantsInstances = { instance }

	local radius = main.GenerateMap.Offset -- Poloměr kruhu ve studech (number)

	if instance:IsA("BasePart") then
		return #workspace:GetPartBoundsInRadius(instance.Position, radius, overlapParams) > 0
	elseif instance:IsA("Model") then
		return #workspace:GetPartBoundsInRadius(instance:GetPivot().Position, radius, overlapParams) > 0
	end

	-- Záložní návratová hodnota pro jakýkoli jiný typ Instance (vyřeší TypeError)
	return false
end

function main.ChangeConfig(config: { Size: Vector3?, Item: Instance?, Offset: number?, Count: number? })
	for key, value in pairs(config) do
		if value ~= nil then
			(main.GenerateMap :: any)[key] = value
		end
	end
	print(main.GenerateMap)
end

function main.Generate()
	local TreesFolder = Instance.new("Folder")
	TreesFolder.Parent = workspace
	local template = main.GenerateMap.Item
	if not template then
		warn("GenerateMap: Chybí šablona Item!")
		return
	end

	local halfX = main.GenerateMap.Size.X / 2
	local halfZ = main.GenerateMap.Size.Z / 2
	local y = main.GenerateMap.Size.Y

	for _ = 1, main.GenerateMap.Count do
		local newInstance = template:Clone()
		local attempts = 0
		local maxAttempts = 20 -- Pojistka proti nekonečné smyčce, když už na mapě není místo

		repeat
			attempts += 1
			local x = math.random(-halfX, halfX)
			local z = math.random(-halfZ, halfZ)

			if newInstance:IsA("PVInstance") then
				newInstance:PivotTo(CFrame.new(x, y, z))
			end
		until not hasCollision(newInstance) or not IsInRange(newInstance) or attempts >= maxAttempts

		if attempts < maxAttempts then
			newInstance.Parent = TreesFolder
		else
			newInstance:Destroy()
		end
	end
end

return main

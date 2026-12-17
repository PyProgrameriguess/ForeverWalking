--!strict
local ContentProvider = game:GetService("ContentProvider")
local main = {}
main.__index = main

export type GunObject = {
	MaxRange: number,
	Ammo: number,
	SoundId: string,
	EmptySound: Sound,
	Damage: number,
	Shoot: (self: GunObject, Gun: BasePart, mouse: Mouse, ignoreList: { Instance }?) -> (),
}

function main.new(maxRange: number?, ammo: number?, damage: number?, soundId: string?, emptySound: Sound?): GunObject
	local id = soundId or ""
	local self = {
		MaxRange = maxRange or 500,
		Ammo = ammo or 10,
		SoundId = id,
		EmptySound = emptySound,
		Damage = damage or 20,
	}
	setmetatable(self, main)

	-- Přednačteme zvuk na pozadí už při vytvoření zbraně (žádný lag při prvním výstřelu)
	if id ~= "" then
		task.spawn(function()
			ContentProvider:PreloadAsync({ id })
		end)
	end

	return (self :: any) :: GunObject
end

function main:Shoot(Gun: BasePart, mouse: Mouse, ignoreList: { Instance }?)
	if self.Ammo <= 0 then
		self.EmptySound:Play()
		return
	end
	self.Ammo -= 1

	-- Okamžité přehrání zvuku bez zpoždění (task.wait odstraněn)
	if self.SoundId ~= "" then
		local Parent = Gun.Parent :: Tool
		if not Parent then
			warn("No parent of " .. Gun.Name)
			return
		end
		local shotSound = Parent:WaitForChild("GunShot") :: Sound
		shotSound.SoundId = self.SoundId
		shotSound:Play()
	end

	local rayparams = RaycastParams.new()
	rayparams.FilterType = Enum.RaycastFilterType.Exclude

	local filter: { Instance } = { Gun }
	if ignoreList then
		for _, item in ipairs(ignoreList) do
			table.insert(filter, item)
		end
	end
	rayparams.FilterDescendantsInstances = filter

	local direction = (mouse.Hit.Position - Gun.Position).Unit * self.MaxRange
	local Rayresult = workspace:Raycast(Gun.Position, direction, rayparams)

	if Rayresult and Rayresult.Instance then
		local target = Rayresult.Instance
		if target.Parent and target.Parent:IsA("Model") then
			local hum = target.Parent:FindFirstChildWhichIsA("Humanoid")
			if hum then
				hum:TakeDamage(self.Damage)
			end
		end
	end
end

return main

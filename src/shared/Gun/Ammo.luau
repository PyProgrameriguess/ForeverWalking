--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local ShootModule = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Gun"):WaitForChild("Shoot")
local Shoot = require(ShootModule)

local main = {}
main.__index = main

export type AmmoObject = {
	Gun: Shoot.GunObject,
	MaxAmmo: number,
	ReloadTime: number,
	SavedAmmo: number,
	ReloadSound: Sound,
	IsReloading: boolean,
	Reload: (self: AmmoObject) -> (),
}

function main.new(
	gun: Shoot.GunObject,
	maxAmmo: number?,
	reloadTime: number?,
	savedAmmo: number?,
	sound: Sound
): AmmoObject
	local self = {
		Gun = gun,
		MaxAmmo = maxAmmo or 20,
		ReloadTime = reloadTime or 1.5,
		SavedAmmo = savedAmmo or 60,
		ReloadSound = sound,
		IsReloading = false,
	}
	setmetatable(self, main)

	return (self :: any) :: AmmoObject
end

function main.Reload(self: AmmoObject)
	if self.IsReloading or self.Gun.Ammo >= self.MaxAmmo or self.SavedAmmo <= 0 then
		return
	end

	print("Reloading...")
	self.IsReloading = true
	self.ReloadSound:Play()

	task.wait(self.ReloadTime)

	local neededAmmo = self.MaxAmmo - self.Gun.Ammo
	local ammoToLoad = math.min(neededAmmo, self.SavedAmmo)

	self.Gun.Ammo += ammoToLoad
	self.SavedAmmo -= ammoToLoad

	self.IsReloading = false
	print("Reloading completed")
end

return main

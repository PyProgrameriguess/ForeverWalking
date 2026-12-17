--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local Camera = workspace.CurrentCamera
local tool = script.Parent :: Tool
local plr = Players.LocalPlayer :: Player
local char = plr.Character or plr.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid") :: Humanoid
local animator = hum:WaitForChild("Animator") :: Animator
local mouse = plr:GetMouse()

local ReloadAnim = tool:WaitForChild("ReloadingAnim") :: Animation
local ShotAnim = tool:WaitForChild("ShotAnim") :: Animation
local ReloadSound = tool:WaitForChild("Reload") :: Sound
local amingAnim = tool:WaitForChild("GunAming") :: Animation
local holdingAnim = tool:WaitForChild("GunWalking") :: Animation
local emptySound =  tool:WaitForChild("GunEmpty") :: Sound

local CamAnimModule = game:GetService("ReplicatedStorage")
	:WaitForChild("Modules")
	:WaitForChild("CameraAndMovement")
	:WaitForChild("camanim")
local camAnim = require(CamAnimModule)

local GunModules = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Gun")
local Shot = require(GunModules:WaitForChild("Shoot"))
local Ammo = require(GunModules:WaitForChild("Ammo"))

-- Přednačteme animaci výstřelu jen jednou
local shotTrack = animator:LoadAnimation(ShotAnim)
local reloadTrack = animator:LoadAnimation(ReloadAnim)
local amingTrack = animator:LoadAnimation(amingAnim)
local holdingTrack = animator:LoadAnimation(holdingAnim)


local ShotObject = Shot.new(500, 20, 20, "rbxassetid://121274722577678", emptySound)
-- Doplněný parametr ReloadAnim na správné 5. místo
local AmmoObject = Ammo.new(ShotObject, 20, 2, 100, ReloadSound)

local isEquipped = false

tool.Equipped:Connect(function()
	isEquipped = true
end)

tool.Unequipped:Connect(function()
	isEquipped = false
end)

UserInputService.InputBegan:Connect(function(input: InputObject, processed: boolean)
	if processed or not isEquipped then
		return
	end

	if input.KeyCode == Enum.KeyCode.R and ShotObject.Ammo < AmmoObject.MaxAmmo then
		-- Animaci i zvuk si už řeší samotný modul Ammo uvnitř :Reload()
		task.spawn(function()
			reloadTrack:Play()
		end)
		AmmoObject:Reload()
	end
	if input.UserInputType == Enum.UserInputType.MouseButton2 then
		camAnim.Zoom(Camera, Camera.FieldOfView - 40, 0.2)
		isEquipped = false
		holdingTrack:Stop()
		amingTrack:Play()
	end
end)

UserInputService.InputEnded:Connect(function(input: InputObject, procced: boolean)
	if procced then return end

	if input.UserInputType == Enum.UserInputType.MouseButton2 then
		camAnim.Zoom(Camera, Camera.FieldOfView + 40, 0.2)
		isEquipped = true
		amingTrack:Stop()
		holdingTrack:Play()
	end
end)
tool.Activated:Connect(function()
	-- Nebudeme střílet během přebíjení ani s prázdným zásobníkem
	if AmmoObject.IsReloading or ShotObject.Ammo <= 0 then
		return
	end

	local gunHead = tool:FindFirstChild("GunHead")
	if not gunHead or not gunHead:IsA("BasePart") then
		warn("No GunHead BasePart found in Tool!")
		return
	end

	local ignoreList: { Instance } = { tool }
	if plr.Character then
		table.insert(ignoreList, plr.Character)
	end

	ShotObject:Shoot(gunHead, mouse, ignoreList)
	shotTrack:Play()
end)

RunService.Heartbeat:Connect(function(_dt: number)
	if isEquipped then
		holdingTrack:Play()
	end
end)
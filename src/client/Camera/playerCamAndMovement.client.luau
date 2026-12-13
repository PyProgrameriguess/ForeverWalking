local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid") :: Humanoid

local mouse = player:GetMouse()
mouse.Icon = "rbxassetid://11232270732"
while not humanoid do
	char = player.Character or player.CharacterAdded:Wait()
	humanoid = char:WaitForChild("Humanoid") :: Humanoid
end

local camera = workspace.CurrentCamera
camera.FieldOfView = 100
local CamAnimModule = game:GetService("ReplicatedStorage")
	:WaitForChild("Modules")
	:WaitForChild("CameraAndMovement")
	:WaitForChild("camanim")

local MovementModule = game:GetService("ReplicatedStorage")
	:WaitForChild("Modules")
	:WaitForChild("CameraAndMovement")
	:WaitForChild("sprintHandlerer")

local defultFov = camera.FieldOfView
local CamAnim = require(CamAnimModule)
local Movement = require(MovementModule)

CamAnim.Init(camera, player)
Movement.Init(humanoid)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end

	if input.UserInputType == Enum.UserInputType.Keyboard then
		if input.KeyCode == Enum.KeyCode.LeftShift then
			Movement.ChangeState("Running")
		end
		if input.KeyCode == Enum.KeyCode.V then
			CamAnim.Zoom(camera, defultFov * 0.3, 0.5) -- Přiblížení kamery na 90 FOV během 0.5 sekund
		end
	end
end)
UserInputService.InputEnded:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end

	if input.UserInputType == Enum.UserInputType.Keyboard then
		if input.KeyCode == Enum.KeyCode.LeftShift then
			Movement.ChangeState("Walking")
		end
		if input.KeyCode == Enum.KeyCode.V then
			CamAnim.Zoom(camera, defultFov, 0.5) -- Oddálení kamery zpět na výchozí FOV během 0.5 sekund
		end
	end
end)

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid") :: Humanoid

while not humanoid do
	char = player.Character or player.CharacterAdded:Wait()
	humanoid = char:WaitForChild("Humanoid") :: Humanoid
end

local camera = workspace.CurrentCamera
local CamAnimModule = game:GetService("ReplicatedStorage")
	:WaitForChild("Modules")
	:WaitForChild("CameraAndMovement")
	:WaitForChild("camanim")

local MovementModule = game:GetService("ReplicatedStorage")
	:WaitForChild("Modules")
	:WaitForChild("CameraAndMovement")
	:WaitForChild("movement")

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
	end
end)

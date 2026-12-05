local RunService = game:GetService("RunService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

--Bobbing config
local BOB_FREQ = 10
local BOB_AMP = 0.05

local BOB_Time = 0

RunService.RenderStepped:Connect(function(deltaTime)
	if not player.Character or not player.Character:FindFirstChild("Humanoid") then
		return
	end

	local humanoid = player.Character.Humanoid
	if humanoid.MoveDirection.Magnitude > 0 then
		BOB_Time += deltaTime * BOB_FREQ
		local bobOffset = math.sin(BOB_Time) * BOB_AMP
		camera.CFrame = camera.CFrame * CFrame.new(0, bobOffset, 0)
	else
		BOB_Time = 0 -- Reset bobbing when not moving
	end
end)

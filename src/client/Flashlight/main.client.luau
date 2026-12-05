local RS = game:GetService("ReplicatedStorage")
local FlashlightModuleScript =
	RS:WaitForChild("Modules"):WaitForChild("Flashlight"):WaitForChild("Main") :: ModuleScript
local FlashlightModule = require(FlashlightModuleScript)
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

FlashlightModule.SetUp(game.Players.LocalPlayer)

UIS.InputBegan:Connect(function(input: InputObject, processed: boolean)
	if processed then
		return
	end
	if input.KeyCode == Enum.KeyCode.F then
		FlashlightModule.Enabled = not FlashlightModule.Enabled
	end
end)
RunService.RenderStepped:Connect(function()
	FlashlightModule.Update(game.Players.LocalPlayer, game.Players.LocalPlayer:GetMouse())
end)

local Main = {}

Main.Brightness = 5
Main.Color = Color3.fromRGB(255, 255, 255)
Main.Range = 120
Main.Shadow = true
Main.Angle = 45
Main.Enabled = false

function Main.SetUp(plr: Player)
	local char = plr.Character or plr.CharacterAdded:Wait()
	local flashPrt = Instance.new("Part")
	flashPrt.Name = "FlashPart"
	flashPrt.Anchored = true
	flashPrt.CanCollide = false
	flashPrt.Transparency = 1
	flashPrt.Parent = char
	local flashlight = Instance.new("SpotLight")
	flashlight.Name = "FlashLight"
	flashlight.Brightness = Main.Brightness
	flashlight.Color = Main.Color
	flashlight.Range = Main.Range
	flashlight.Shadows = Main.Shadow
	flashlight.Angle = Main.Angle
	flashlight.Enabled = Main.Enabled
	flashlight.Parent = flashPrt
end

function Main.Update(plr: Player, mouse: Mouse)
	local char = plr.Character or plr.CharacterAdded:Wait()
	local head = char:WaitForChild("Head")
	local flashPrt = char:FindFirstChild("FlashPart")
	local flashlight = flashPrt and flashPrt:FindFirstChild("FlashLight")
	if flashPrt then
		local targetCf = CFrame.lookAt(head.Position, mouse.Hit.Position)
		flashlight.Enabled = Main.Enabled
		flashPrt.CFrame = flashPrt.CFrame:Lerp(targetCf, 1.70)
	end
end

return Main

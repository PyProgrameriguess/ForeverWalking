local anim = {}
local RunService = game:GetService("RunService")

anim.BOB_FREQ = 12.0 -- Rychlost kmitání (frekvence kroků)
anim.BOB_AMP = 0.25 -- Intenzita pohupu (v metrech)
anim.ShowBodyInFirstPerson = true -- Zviditelní tělo v 1. osobě (kromě hlavy)
anim.CameraForwardOffset = -1.5 -- Mírný posun kamery dopředu před hrudník

local bobTime = 0.0
local currentOffset = Vector3.zero

function anim.Zoom(camera: Camera, targetFOV: number, duration: number)
	local initialFOV = camera.FieldOfView
	local elapsedTime = 0.0

	RunService.RenderStepped:Connect(function(deltaTime: number)
		if elapsedTime < duration then
			elapsedTime += deltaTime
			local t = math.clamp(elapsedTime / duration, 0, 1)
			camera.FieldOfView = initialFOV + (targetFOV - initialFOV) * t
		end
	end)
end
function anim.Init(camera: Camera, player: Player)
	RunService.RenderStepped:Connect(function(deltaTime: number)
		local character = player.Character
		if not character then
			return
		end

		local humanoid = character:FindFirstChildOfClass("Humanoid")
		local rootPart = character:FindFirstChild("HumanoidRootPart") :: BasePart?

		if not humanoid or not rootPart then
			return
		end

		-- Zviditelnění těla v první osobě a nastavení bezpečného odsazení kamery
		if anim.ShowBodyInFirstPerson then
			humanoid.CameraOffset = Vector3.new(0, 0, anim.CameraForwardOffset)

			for _, part in ipairs(character:GetDescendants()) do
				if part:IsA("BasePart") then
					if part.Name == "Head" or part:FindFirstAncestorWhichIsA("Accessory") then
						part.LocalTransparencyModifier = 1
					else
						part.LocalTransparencyModifier = 0
					end
				end
			end
		else
			humanoid.CameraOffset = Vector3.zero
		end

		-- Zjišťujeme horizontální rychlost hráče
		local velocity = rootPart.AssemblyLinearVelocity
		local horizontalVelocity = Vector3.new(velocity.X, 0, velocity.Z).Magnitude

		local targetOffset = Vector3.zero

		-- Pohupujeme pouze, pokud se hráč pohybuje po zemi
		if horizontalVelocity > 1 and humanoid.FloorMaterial ~= Enum.Material.Air then
			bobTime += deltaTime * (horizontalVelocity / 16)

			local offsetY = math.sin(bobTime * anim.BOB_FREQ) * anim.BOB_AMP
			local offsetX = math.cos(bobTime * anim.BOB_FREQ * 0.5) * (anim.BOB_AMP * 0.5)
			targetOffset = Vector3.new(offsetX, offsetY, 0)
		else
			bobTime = 0.0
		end

		-- Plynulý přechod pohupu (eliminuje trhnutí při zastavení)
		currentOffset = currentOffset:Lerp(targetOffset, math.clamp(deltaTime * 10, 0, 1))
		camera.CFrame = camera.CFrame * CFrame.new(currentOffset)
	end)
end

return anim

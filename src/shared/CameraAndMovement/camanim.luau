local anim = {}
local RunService = game:GetService("RunService")

anim.BOB_FREQ = 12.0 -- Rychlost kmitání (frekvence kroků)
anim.BOB_AMP = 0.25 -- Intenzita pohupu (v metrech)

local bobTime = 0.0

-- Odebrána nadbytečná slova 'do' a opraveny typové anotace (Camera, Player)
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

		-- Zjišťujeme horizontální rychlost hráče (ignorujeme vertikální pohyb Y)
		local velocity = rootPart.AssemblyLinearVelocity
		local horizontalVelocity = Vector3.new(velocity.X, 0, velocity.Z).Magnitude

		-- Pohupujeme pouze, pokud se hráč pohybuje po zemi a nepadá/neskáče
		if horizontalVelocity > 1 and humanoid.FloorMaterial ~= Enum.Material.Air then
			bobTime += deltaTime * (horizontalVelocity / 16) -- Přizpůsobení podle rychlosti chůze

			-- Výpočet posunu pro Y (nahoru/dolů) a X (do stran s poloviční frekvencí)
			local offsetY = math.sin(bobTime * anim.BOB_FREQ) * anim.BOB_AMP
			local offsetX = math.cos(bobTime * anim.BOB_FREQ * 0.5) * (anim.BOB_AMP * 0.5)

			-- Aplikace offsetu na CFrame kamery
			camera.CFrame = camera.CFrame * CFrame.new(offsetX, offsetY, 0)
		else
			-- Reset času, když hráč stojí
			bobTime = 0.0
		end
	end)
end

return anim

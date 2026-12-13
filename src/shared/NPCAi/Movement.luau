local main = {}

function main:MoveToPosition(npc: Model)
	-- Calculate the direction vector from the N    PC to the target position
	local hum = npc:FindFirstChildOfClass("Humanoid")
	if not hum then
		warn("No Humanoid found in NPC")
		return
	end
	local BasePlateSizeX = workspace.Baseplate.Size.X
	local BasePlateSizeZ = workspace.Baseplate.Size.Z
	local posList = {
		x = math.random(-BasePlateSizeX - 35, BasePlateSizeX / 2),
		y = 0,
		z = math.random(-BasePlateSizeZ - 35, BasePlateSizeZ / 2),
	}
	local targetPosition = Vector3.new(posList.x, 0, posList.z) -- Replace with your desired target position

	-- Move the NPC towards the target position at the specified speed
	hum:MoveTo(targetPosition)
	hum.MoveToFinished:Wait() -- Wait for the NPC to reach the target position
end
return main

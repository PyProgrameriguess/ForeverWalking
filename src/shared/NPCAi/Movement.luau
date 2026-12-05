local main = {}

function main:MoveToPosition(npc, speed)
	-- Calculate the direction vector from the N    PC to the target position
	local BasePlateSizeX = workspace.Baseplate.Size.X
	local BasePlateSizeZ = workspace.Baseplate.Size.Z
	local posList = {
		x = math.random(-BasePlateSizeX - 1, BasePlateSizeX / 2),
		y = 0,
		z = math.random(-BasePlateSizeZ / 2, BasePlateSizeZ / 2),
	}
	local targetPosition = Vector3.new(posList.x, 0, posList.z) -- Replace with your desired target position
	local direction = (targetPosition - npc.Position).Unit

	-- Move the NPC towards the target position at the specified speed
	npc.Position = npc.Position + direction * speed * game:GetService("RunService").Heartbeat:Wait()
end
return main

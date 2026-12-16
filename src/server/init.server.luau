local Lightning = game:GetService("Lighting")

local GenerateModule = game:GetService("ReplicatedStorage")
	:WaitForChild("Modules")
	:WaitForChild("Map")
	:WaitForChild("TreeGeneration")
	:WaitForChild("TreeGenerateModel")
local Generate = require(GenerateModule)
Generate.ChangeConfig({ Count = 1500, Offset = 5 })
Generate.Generate()
Lightning.ClockTime = 0
Lightning.Brightness = 0

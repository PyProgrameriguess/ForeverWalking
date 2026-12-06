local _RunService = game:GetService("RunService")
local Movement = {}

local CamAnimModule = game:GetService("ReplicatedStorage")
	:WaitForChild("Modules")
	:WaitForChild("CameraAndMovement")
	:WaitForChild("camanim")
local CamAnim = require(CamAnimModule)

Movement.Humanoid = nil :: Humanoid?
Movement.State = "Walking"

Movement.SpeedPerState = {
	Walking = 16, -- Standardní rychlost chůze v Robloxu je 16
	Running = 25,
}

Movement.BOB_FQPerState = {
	Walking = 12.0,
	Running = 18.0,
}

Movement.BOB_AMPerState = {
	Walking = 0.25,
	Running = 0.4,
}

-- Pomocná funkce pro aplikaci hodnot podle aktuálního stavu
local function applyStateSettings()
	local state = Movement.State

	if Movement.Humanoid then
		Movement.Humanoid.WalkSpeed = Movement.SpeedPerState[state]
	end

	CamAnim.BOB_FREQ = Movement.BOB_FQPerState[state]
	CamAnim.BOB_AMP = Movement.BOB_AMPerState[state]
end

-- Změna stavu (přepínání mezi Walking a Running)
function Movement.ChangeState(newState: string?)
	if newState then
		Movement.State = newState
	else
		Movement.State = (Movement.State == "Walking") and "Running" or "Walking"
	end

	applyStateSettings()
end

-- Inicializace modulu s předaným Humanoidem
function Movement.Init(hum: Humanoid)
	Movement.Humanoid = hum
	applyStateSettings() -- Nastavíme výchozí hodnoty při startu
end

return Movement

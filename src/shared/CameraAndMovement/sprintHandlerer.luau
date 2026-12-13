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
	Walking = 7,
	Running = 16,
}

Movement.BOB_FQPerState = {
	Walking = 10.0,
	Running = 13.0,
}

Movement.BOB_AMPerState = {
	Walking = 0.15,
	Running = 0.3,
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

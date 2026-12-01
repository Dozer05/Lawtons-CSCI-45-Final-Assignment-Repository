local tool = script.Parent
local shootEvent = tool:WaitForChild("ShootEvent")

local PELLETS = 12
local DAMAGE = 8
local RANGE = 175
local SPREAD = 0.055

local random = Random.new()

local function findHumanoid(hitPart)
	local current = hitPart
	
	while current and current ~= workspace do
	while current:IsA("Model") do
local humanoid = current:FindFirstChildOfClass("Humanoid", true)
	if humanoid then
		return humanoid
	end
	current = current.Parent
	end
	return nil
	end
end
shootEvent.OnServerEvent:Connect(function(player, targetPosition)
	local character = player.Character
	if not character then 
		return 
	end

	if tool.Parent ~= character then
		return
	end

	local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
	if not humanoidRootPart then return end

	local origin = humanoidRootPart.Position + Vector3.new(0, 1.5, 0)

	local baseDirection = (targetPosition - origin).Unit

	local rayParams = RaycastParams.new()
	rayParams.FilterType = Enum.RaycastFilterType.Exclude
	rayParams.FilterDescendantsInstances = {character}

	for i = 1, PELLETS do
		local spreadDirection = (
			baseDirection
				+ Vector3.new(
					random:NextNumber(-SPREAD, SPREAD),
					random:NextNumber(-SPREAD, SPREAD),
					random:NextNumber(-SPREAD, SPREAD)
				)
		).Unit

		local result = workspace:Raycast(
			origin,
			spreadDirection * RANGE,
			rayParams
		)

		if result then
			local hitPart = result.Instance
			local model = hitPart:FindFirstAncestorOfClass("Model")
			if model then
				local humanoid = model:FindFirstChildOfClass("Humanoid")

				if humanoid and humanoid.Health > 0 then
					humanoid:TakeDamage(DAMAGE)
				end
			end
		end
	end
end)
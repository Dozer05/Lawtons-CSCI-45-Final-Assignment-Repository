local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local player = Players.PlayerAdded:Wait()
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local EnemyFolder = game.ReplicatedStorage:WaitForChild("EnemyFolder")
local Enemies = EnemyFolder:GetChildren()

local wave = 1
local wavePoints = 9
local savePoints = wavePoints
local pointValues = {1, 2, 3} --[[Enemy indexes descending in enemy folder]]

local spawners = CollectionService:GetTagged("Spawner")
local spawnersCooldown = 0.5
local spawnQueue = {}

local function ClearEnemies()
	local enemiesToClear = CollectionService:GetTagged("Enemy")
	for _, enemy in ipairs(enemiesToClear) do
		enemy:Destroy()
	end
end

player.CharacterAdded:Connect(function(newCharacter)
	character = newCharacter
	humanoid = character:WaitForChild("Humanoid")
end)

while task.wait() do
	if not humanoid or humanoid.Health <= 0 then
		wavePoints = 9
		wave = 1
		table.clear(spawnQueue)
		ClearEnemies()
		continue
	end
	-- Wave generation
	while wavePoints > 0 do
		local enemyIndex = math.random(1, #pointValues)
		if wavePoints >= pointValues[enemyIndex] then
			wavePoints -= pointValues[enemyIndex]
			table.insert(spawnQueue, enemyIndex)
		end
	end
	-- Spawning
	while #spawnQueue > 0 do
		if not humanoid or humanoid.Health <= 0 then break end
		
		local i = 1
		while i <= #spawners do
			if spawnQueue[1] == nil then break end
			local enemyIndex = table.remove(spawnQueue, 1)
			local enemy = Enemies[enemyIndex]:Clone()
			local spawner = spawners[i]
			enemy:PivotTo(spawner.CFrame * CFrame.new(0, 3, 0))
			enemy.Parent = workspace
			
			CollectionService:AddTag(enemy, "Enemy")
			
			i += 1
		end
		task.wait(math.min(spawnersCooldown + (wave * 0.1), 2.0)) --[[cooldown increment, capped at 2 seconds, can be changed later]]
	end
	if humanoid and humanoid.Health > 0 then
		local enemies = CollectionService:GetTagged("Enemy")
		if #enemies == 0 then
			wait(5)
			wave += 1
			wavePoints = savePoints + 3
		end
	else
		wavePoints = 9
		wave = 1
		table.clear(spawnQueue)
		ClearEnemies()
	end
	
end
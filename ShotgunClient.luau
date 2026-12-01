local tool = script.Parent
local shootEvent = tool:WaitForChild("ShootEvent")

local player = game.Players.LocalPlayer
local mouse = player:GetMouse()

local debounce = false
local cooldown = 0.5

print("SHOTGUN CLIENT LOADED")

tool.Equipped:Connect(function()
	print("SHOTGUN EQUIPPED")
end)

tool.Activated:Connect(function()
	print("SHOTGUN CLICKED")
	
	if not debounce then
		shootEvent:FireServer(mouse.Hit.Position)
		debounce = true
		task.wait(cooldown)
		debounce = false
	end
end)

function find(tab, part)
	for i = 0, #tab do
		if tab[i] == part then
			return true
		end
	end
	
	return false
end

local i = 0
local targetSize = 1000
local boom = Instance.new("Part", workspace)
local boom2 = Instance.new("Part", workspace)
local tab = {boom, boom2}

boom2.Color = Color3.new(1, 0, 0)
boom2.Size = Vector3.new(1, 1, 1)
boom2.Shape = Enum.PartType.Ball
boom2.Anchored = true
boom2.Transparency = .5
boom2.Position = Vector3.new(0, 0, 0)

boom.Color = Color3.new(1, 1, 0)
boom.Size = Vector3.new(1, 1, 1)
boom.Shape = Enum.PartType.Ball
boom.Anchored = true
boom.Transparency = .8
boom.Position = Vector3.new(0, 0, 0)
boom.Touched:Connect(function(hit)
	if not find(tab, hit) then
		hit:BreakJoints()
		hit.Material = Enum.Material.CorrodedMetal
		hit.Parent = workspace
		
		local exp = Instance.new("Explosion")
		exp.Position = hit.Position
		exp.Parent = workspace
	end
end)

while true do
	boom.Size = Vector3.new(1, 1, 1) * i
	boom.CFrame = CFrame.new(0, 0, 0)
	
	boom2.Size = Vector3.new(.5, .5, .5) * i
	boom2.CFrame = CFrame.new(0, 0, 0)
	
	i = i + (targetSize - i) * .01
	
	if i + 1 > targetSize then
		break
	end
	
	wait(.001)
end

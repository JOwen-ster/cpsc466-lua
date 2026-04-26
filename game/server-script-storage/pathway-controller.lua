local Pathway_Controller = {}
local Players = game:GetService("Players")
local PathwayFolder = workspace:WaitForChild("Pathway")
local Dean = workspace:WaitForChild("Dean")

-- FR-07: Toggle pathway parts collision
function Pathway_Controller.toggle_barriers(state)
	for _, part in pairs(PathwayFolder:GetChildren()) do
		if part:IsA("BasePart") then
			part.CanCollide = state
		end
	end
end

-- NFR-03: Check if player is in range of Dean (matched to prompt distance)
function Pathway_Controller.check_player_bounds(player)
	local character = player.Character
	if not character or not character:FindFirstChild("HumanoidRootPart") then 
		return "NAVIGATING" 
	end
	local hrp = character.HumanoidRootPart
	if not Dean.PrimaryPart then
		warn("Dean has no PrimaryPart set!")
		return "NAVIGATING"
	end
	local distanceToDean = (hrp.Position - Dean.PrimaryPart.Position).Magnitude
	if distanceToDean <= 10 then
		return "IN_RANGE"
	end
	return "NAVIGATING"
end

return Pathway_Controller
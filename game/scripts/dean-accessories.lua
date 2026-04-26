local InsertService = game:GetService("InsertService")

local accessoryIds = {
	15696350748,
}

local dummy = workspace:WaitForChild("Dean")
local humanoid = dummy:FindFirstChildOfClass("Humanoid")

for _, id in ipairs(accessoryIds) do
	local asset = InsertService:LoadAsset(id)

	for _, item in ipairs(asset:GetChildren()) do
		if item:IsA("Accessory") then
			humanoid:AddAccessory(item)
		end
	end
end
local Players = game:GetService("Players")
local ServerStorage = game:GetService("ServerStorage")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local NPC_Controller = require(game.ServerScriptService.Folder.NPC_Controller)
local Pathway_Controller = require(game.ServerScriptService.Folder.Pathway_Controller)
local BadgeScript = require(game.ServerScriptService.Folder.BadgeScript)

local hudEvent = ReplicatedStorage:FindFirstChild("HUDUpdateEvent")
	or Instance.new("RemoteEvent", ReplicatedStorage)
hudEvent.Name = "HUDUpdateEvent"

local characterSelectedEvent = ReplicatedStorage:FindFirstChild("CharacterSelectedEvent")
	or Instance.new("RemoteEvent", ReplicatedStorage)
characterSelectedEvent.Name = "CharacterSelectedEvent"

local playerData = {}

local function addNameTag(player, displayName)
	local character = player.Character or player.CharacterAdded:Wait()
	local head = character:WaitForChild("Head")

	local existing = head:FindFirstChild("NameTag")
	if existing then existing:Destroy() end

	local billboard = Instance.new("BillboardGui")
	billboard.Name = "NameTag"
	billboard.Size = UDim2.new(0, 200, 0, 40)
	billboard.StudsOffset = Vector3.new(0, 2.5, 0)
	billboard.AlwaysOnTop = false
	billboard.Parent = head

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 1, 0)
	label.BackgroundTransparency = 1
	label.Text = displayName
	label.TextColor3 = Color3.fromRGB(255, 215, 0)
	label.TextScaled = true
	label.Font = Enum.Font.GothamBold
	label.Parent = billboard
end

characterSelectedEvent.OnServerEvent:Connect(function(player, name, major)
	playerData[player] = {name = name, major = major}
	addNameTag(player, name)
end)

Players.PlayerRemoving:Connect(function(player)
	playerData[player] = nil
end)

Pathway_Controller.toggle_barriers(true)

local dean = workspace:WaitForChild("Dean")
local prompt = dean:WaitForChild("DeanBadgeProxPrompt")
local handoffActive = false

local function give_diploma(player)
	local diploma = ServerStorage:FindFirstChild("Diploma")
	if diploma then
		local clone = diploma:Clone()
		clone.Parent = player.Backpack
	end
end

prompt.Triggered:Connect(function(player)
	if handoffActive then return end

	local hasD = player.Backpack:FindFirstChild("Diploma") or
		(player.Character and player.Character:FindFirstChild("Diploma"))
	if hasD then
		prompt.Enabled = false
		return
	end

	local boundStatus = Pathway_Controller.check_player_bounds(player)
	if boundStatus ~= "IN_RANGE" then return end

	handoffActive = true
	prompt.Enabled = false

	local character = player.Character
	local humanoid = character and character:FindFirstChild("Humanoid")
	if humanoid then humanoid.WalkSpeed = 0 end

	local animLength = NPC_Controller.play_handshake_animation()
	task.wait(animLength)

	give_diploma(player)
	BadgeScript.GiveBadge(player)
	NPC_Controller.start_applause()

	local data = playerData[player]
	local displayName = data and data.name or player.Name
	local displayMajor = data and data.major or "Unknown Major"
	hudEvent:FireClient(player, displayName, displayMajor)

	task.wait(4)

	NPC_Controller.stop_applause()
	if humanoid then humanoid.WalkSpeed = 16 end
	handoffActive = false
	prompt.Enabled = true
end)
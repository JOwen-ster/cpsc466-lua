local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local hudEvent = ReplicatedStorage:WaitForChild("HUDUpdateEvent")
local characterSelectedEvent = ReplicatedStorage:WaitForChild("CharacterSelectedEvent")

local permanentHUD = nil

local function buildPermanentHUD(displayName, displayMajor)
	if permanentHUD then permanentHUD:Destroy() end

	local gui = Instance.new("ScreenGui")
	gui.Name = "PermanentHUD"
	gui.ResetOnSpawn = false

	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0.22, 0, 0.08, 0)
	frame.Position = UDim2.new(0.01, 0, 0.01, 0)
	frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
	frame.BackgroundTransparency = 0.3
	frame.BorderSizePixel = 0
	frame.Parent = gui

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = frame

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(255, 215, 0)
	stroke.Thickness = 2
	stroke.Parent = frame

	local nameLabel = Instance.new("TextLabel")
	nameLabel.Size = UDim2.new(1, 0, 0.5, 0)
	nameLabel.Position = UDim2.new(0, 0, 0.05, 0)
	nameLabel.BackgroundTransparency = 1
	nameLabel.Text = displayName
	nameLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
	nameLabel.TextScaled = true
	nameLabel.Font = Enum.Font.GothamBold
	nameLabel.Parent = frame

	local majorLabel = Instance.new("TextLabel")
	majorLabel.Size = UDim2.new(1, 0, 0.4, 0)
	majorLabel.Position = UDim2.new(0, 0, 0.55, 0)
	majorLabel.BackgroundTransparency = 1
	majorLabel.Text = displayMajor
	majorLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
	majorLabel.TextScaled = true
	majorLabel.Font = Enum.Font.Gotham
	majorLabel.Parent = frame

	gui.Parent = player:WaitForChild("PlayerGui")
	permanentHUD = gui
end

local function show_notification(name, major)
	local gui = Instance.new("ScreenGui")
	gui.Name = "GraduationNotice"

	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0.5, 0, 0.22, 0)
	frame.Position = UDim2.new(0.25, 0, 0.35, 0)
	frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
	frame.BackgroundTransparency = 0.1
	frame.BorderSizePixel = 0
	frame.Parent = gui

	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 20)

	local stroke = Instance.new("UIStroke", frame)
	stroke.Color = Color3.fromRGB(255, 215, 0)
	stroke.Thickness = 4

	local topBar = Instance.new("Frame", frame)
	topBar.Size = UDim2.new(1, 0, 0.12, 0)
	topBar.Position = UDim2.new(0, 0, 0, 0)
	topBar.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
	topBar.BorderSizePixel = 0
	topBar.ZIndex = 2
	local topBarCorner = Instance.new("UICorner", topBar)
	topBarCorner.CornerRadius = UDim.new(0, 20)

	local title = Instance.new("TextLabel", frame)
	title.Size = UDim2.new(1, 0, 0.35, 0)
	title.Position = UDim2.new(0, 0, 0.15, 0)
	title.Text = "CONGRATULATIONS!"
	title.TextColor3 = Color3.fromRGB(255, 215, 0)
	title.TextScaled = true
	title.BackgroundTransparency = 1
	title.Font = Enum.Font.GothamBold

	local nameLabel = Instance.new("TextLabel", frame)
	nameLabel.Size = UDim2.new(1, 0, 0.28, 0)
	nameLabel.Position = UDim2.new(0, 0, 0.48, 0)
	nameLabel.Text = name .. " has graduated!"
	nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	nameLabel.TextScaled = true
	nameLabel.BackgroundTransparency = 1
	nameLabel.Font = Enum.Font.GothamBold

	local majorLabel = Instance.new("TextLabel", frame)
	majorLabel.Size = UDim2.new(1, 0, 0.2, 0)
	majorLabel.Position = UDim2.new(0, 0, 0.78, 0)
	majorLabel.Text = "Major: " .. major
	majorLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
	majorLabel.TextScaled = true
	majorLabel.BackgroundTransparency = 1
	majorLabel.Font = Enum.Font.Gotham

	gui.Parent = player:WaitForChild("PlayerGui")
	task.wait(5)
	gui:Destroy()
end

local function showSeatingGuide()
	local gui = Instance.new("ScreenGui")
	gui.Name = "SeatingGuide"
	gui.ResetOnSpawn = false

	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0.4, 0, 0.1, 0)
	frame.Position = UDim2.new(0.3, 0, 0.82, 0)
	frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
	frame.BackgroundTransparency = 0.2
	frame.BorderSizePixel = 0
	frame.Parent = gui

	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

	local stroke = Instance.new("UIStroke", frame)
	stroke.Color = Color3.fromRGB(255, 215, 0)
	stroke.Thickness = 2

	local label = Instance.new("TextLabel", frame)
	label.Size = UDim2.new(1, 0, 1, 0)
	label.BackgroundTransparency = 1
	label.Text = "Walk to the Dean NPC to receive your diploma!"
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.TextScaled = true
	label.Font = Enum.Font.Gotham

	gui.Parent = player:WaitForChild("PlayerGui")
	task.wait(6)
	gui:Destroy()
end

local function buildSelectionScreen()
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "CharacterSelection"
	screenGui.ResetOnSpawn = false
	screenGui.Parent = player:WaitForChild("PlayerGui")

	local overlay = Instance.new("Frame")
	overlay.Size = UDim2.new(1, 0, 1, 0)
	overlay.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
	overlay.BackgroundTransparency = 0.3
	overlay.BorderSizePixel = 0
	overlay.Parent = screenGui

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0.1, 0)
	title.Position = UDim2.new(0, 0, 0.15, 0)
	title.BackgroundTransparency = 1
	title.Text = "Welcome to Fullerton Commencement!"
	title.TextColor3 = Color3.fromRGB(255, 215, 0)
	title.TextScaled = true
	title.Font = Enum.Font.GothamBold
	title.Parent = overlay

	local nameInput = Instance.new("TextBox")
	nameInput.Size = UDim2.new(0.4, 0, 0.07, 0)
	nameInput.Position = UDim2.new(0.3, 0, 0.32, 0)
	nameInput.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	nameInput.TextColor3 = Color3.fromRGB(255, 255, 255)
	nameInput.PlaceholderText = "Enter your name..."
	nameInput.PlaceholderColor3 = Color3.fromRGB(130, 130, 130)
	nameInput.Text = ""
	nameInput.TextScaled = true
	nameInput.Font = Enum.Font.Gotham
	nameInput.BorderSizePixel = 0
	Instance.new("UICorner", nameInput).CornerRadius = UDim.new(0, 8)
	local nameStroke = Instance.new("UIStroke", nameInput)
	nameStroke.Color = Color3.fromRGB(255, 215, 0)
	nameStroke.Thickness = 2
	nameInput.Parent = overlay

	local majorInput = Instance.new("TextBox")
	majorInput.Size = UDim2.new(0.4, 0, 0.07, 0)
	majorInput.Position = UDim2.new(0.3, 0, 0.45, 0)
	majorInput.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	majorInput.TextColor3 = Color3.fromRGB(255, 255, 255)
	majorInput.PlaceholderText = "Enter your major..."
	majorInput.PlaceholderColor3 = Color3.fromRGB(130, 130, 130)
	majorInput.Text = ""
	majorInput.TextScaled = true
	majorInput.Font = Enum.Font.Gotham
	majorInput.BorderSizePixel = 0
	Instance.new("UICorner", majorInput).CornerRadius = UDim.new(0, 8)
	local majorStroke = Instance.new("UIStroke", majorInput)
	majorStroke.Color = Color3.fromRGB(255, 215, 0)
	majorStroke.Thickness = 2
	majorInput.Parent = overlay

	local confirmBtn = Instance.new("TextButton")
	confirmBtn.Size = UDim2.new(0.2, 0, 0.07, 0)
	confirmBtn.Position = UDim2.new(0.4, 0, 0.58, 0)
	confirmBtn.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
	confirmBtn.Text = "CLICK HERE TO BEGIN"
	confirmBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
	confirmBtn.TextScaled = true
	confirmBtn.Font = Enum.Font.GothamBold
	confirmBtn.BorderSizePixel = 0
	Instance.new("UICorner", confirmBtn).CornerRadius = UDim.new(0, 10)
	confirmBtn.Parent = overlay

	confirmBtn.MouseButton1Click:Connect(function()
		local finalName = nameInput.Text ~= "" and nameInput.Text or player.Name
		local finalMajor = majorInput.Text ~= "" and majorInput.Text or "Undeclared"
		buildPermanentHUD(finalName, finalMajor)
		characterSelectedEvent:FireServer(finalName, finalMajor)
		screenGui:Destroy()
		showSeatingGuide()
	end)
end

buildSelectionScreen()

hudEvent.OnClientEvent:Connect(function(name, major)
	show_notification(name, major)
end)
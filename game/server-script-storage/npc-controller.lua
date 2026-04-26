local NPC_Controller = {}
local dean = workspace:WaitForChild("Dean")
local audienceFolder = workspace:WaitForChild("allchairs")

function NPC_Controller.play_handshake_animation()
	local humanoid = dean:WaitForChild("Humanoid")
	local animator = humanoid:FindFirstChildOfClass("Animator")
	if not animator then
		warn("Animator not found in Dean!")
		task.wait(2)
		return 2
	end
	local animation = Instance.new("Animation")
	animation.AnimationId = "rbxassetid://507770239"
	local animTrack = animator:LoadAnimation(animation)
	animTrack:Play()
	task.wait(2)
	animTrack:Stop()
	return 2
end

function NPC_Controller.start_applause()
	for _, npc in pairs(audienceFolder:GetChildren()) do
		local humanoid = npc:FindFirstChildOfClass("Humanoid")
		if humanoid then
			local animator = humanoid:FindFirstChildOfClass("Animator")
			local applauseAnim = npc:FindFirstChild("ApplauseAnim")
			if animator and applauseAnim then
				local track = animator:LoadAnimation(applauseAnim)
				track:Play()
			else
				print("NPC Clapping: " .. npc.Name)
			end
		end
	end
end

function NPC_Controller.stop_applause()
	for _, npc in pairs(audienceFolder:GetChildren()) do
		local humanoid = npc:FindFirstChildOfClass("Humanoid")
		if humanoid then
			local animator = humanoid:FindFirstChildOfClass("Animator")
			if animator then
				for _, track in pairs(animator:GetPlayingAnimationTracks()) do
					track:Stop()
				end
			end
		end
	end
end

return NPC_Controller
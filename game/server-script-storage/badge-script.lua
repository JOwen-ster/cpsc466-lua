local BadgeScript = {}

local BadgeService = game:GetService("BadgeService")

local BADGE_ID = 3493165965421043

function BadgeScript.GiveBadge(player)
	if not player then return end

	local success, hasBadge = pcall(function()
		return BadgeService:UserHasBadgeAsync(player.UserId, BADGE_ID)
	end)

	if success and not hasBadge then
		local awardSuccess, err = pcall(function()
			BadgeService:AwardBadgeAsync(player.UserId, BADGE_ID)
		end)

		if not awardSuccess then
			warn("Failed to award badge:", err)
		end
	end
end

return BadgeScript
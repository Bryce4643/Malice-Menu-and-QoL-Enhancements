-- A part of its own: main.lua gets what this file returns.
local speed = {}

-- in km/h, nil when you are on foot
function speed.of_my_car()
	local me = malice.me()
	if not game.IS_PED_IN_ANY_VEHICLE(me, false, false, false) then return nil end
	return math.floor(game.GET_ENTITY_SPEED(me) * 3.6 + 0.5) -- the game counts in metres a second
end

return speed

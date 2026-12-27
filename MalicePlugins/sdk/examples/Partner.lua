-- A partner and a car, both marked on the map, and a line of text about what you aim at.
local menu = malice.menu
local line = malice.text("", 0.5, 0.08, {size = 44, align = "center"})
local partner, car, marks = nil, nil, {}

local function clear()
	for _, mark in ipairs(marks) do mark:remove() end
	marks = {}
	malice.delete(partner)
	malice.delete(car)
	partner, car = nil, nil
end

menu.button("Bring my partner", function()
	malice.run(function()
		clear()
		partner = malice.spawn_person("g_f_m_cashcity_00", malice.ahead(3))
		if not partner then return malice.notify("Your partner could not come.") end
		marks[1] = malice.mark(partner, {style = "companion", icon = "npc"})
		car = malice.spawn_car("banshee", malice.ahead(8), game.GET_ENTITY_HEADING(malice.me()))
		if car then marks[2] = malice.mark(car, {style = "personal_vehicle", icon = "car"}) end
		malice.notify("Your partner is here.")
	end)
end)
menu.button("Send them away", clear)
local aim = menu.toggle("Show what I aim at", true)

malice.every(0.2, function()
	local thing = aim:get() and malice.aimed_at()
	if not thing then return line:set("") end
	local metres = malice.where():distance(malice.where(thing))
	local what = game.IS_ENTITY_A_PED(thing) and "Person" or game.IS_ENTITY_A_VEHICLE(thing) and "Car" or "Thing"
	line:set("%s, %.0f m", what, metres)
end)

-- The smallest useful plugin: says hello, has two rows in the menu and remembers how often it ran.
local saved = malice.load()
saved.runs = (saved.runs or 0) + 1
malice.save(saved)

malice.notify("Hello! This plugin has run %d times.", saved.runs)

local menu = malice.menu
local count = menu.info("People around me", "-")
menu.button("Say hello", function() malice.notify("Hello from Lua!") end)
local health = menu.toggle("Show my health when I press D-pad right", false)

malice.every(1, function() count:set(#malice.people(50)) end)

malice.on("button", function(name)
	if name == "right" and health:get() then
		malice.notify("Health: %d", game.GET_ENTITY_HEALTH(malice.me()))
	end
end)

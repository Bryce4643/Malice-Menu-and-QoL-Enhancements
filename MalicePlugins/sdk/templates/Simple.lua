-- A plugin in one file.  Copy it, give it a name of your own, and change it.
-- It adds a page under Plugins, brings you a car, and remembers which one you like.
local menu = malice.menu
local cars = {"banshee", "buffalo", "stanierg2"}

local saved = malice.load() -- what malice.save kept last time, or an empty table
saved.car = saved.car or 1

menu.heading("My plugin")
menu.choice("Car", cars, saved.car, function(index)
	saved.car = index
	malice.save(saved)
end)
menu.button("Bring it here", function()
	malice.run(function() -- making people and cars takes a moment, so it has to be inside malice.run
		local car = malice.spawn_car(cars[saved.car], malice.ahead(8), malice.heading())
		if car then
			malice.keep(car) -- leave this line out and the car goes when the plugin is switched off
			malice.notify("Your %s is here.", cars[saved.car])
		else
			malice.notify("That did not work, try again.")
		end
	end)
end)

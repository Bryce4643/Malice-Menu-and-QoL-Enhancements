-- A plugin made of several files.  Copy the whole folder, give it a name of your own, and change it.
-- It shows how fast you drive, and the name of the street.
local speed = require("lib.speed")         -- lib/speed.lua
local look = malice.data("data/look.lua") or {} -- data/look.lua: a file with one table in it

local text = malice.text("", look.x or 0.5, look.y or 0.9, {size = look.size or 40, align = "center", color = look.color, outline = true})
local on = malice.menu.toggle("Show my speed", true, function(now_on)
	if not now_on then text:set("") end
end)

-- ten times a second is enough for this; do as little as possible in every frame
malice.every(0.1, function()
	if not on:get() then return end
	local kmh = speed.of_my_car()
	if kmh then text:set("%d km/h  %s", kmh, malice.street() or "") else text:set("") end
end)

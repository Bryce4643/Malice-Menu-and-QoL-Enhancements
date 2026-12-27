-- Police: go on duty, stop people and cars, check their papers, arrest them, answer calls.
-- D-pad right does it all: it stops whoever you aim at, stand in front of or drive behind, and opens the list of choices.
local menu, pad, me = malice.menu, malice.pad, malice.me
local saved = malice.load()
local career = {arrests = 0, tickets = 0, stops = 0, calls = 0, mistakes = 0}
for k in pairs(career) do career[k] = math.tointeger(saved[k]) or 0 end

local on_duty = false
local files = {}          -- everybody you have dealt with: person -> what is known
local call, offer         -- the call you are on, the call dispatch offers
local officers = {}       -- backup
local panel               -- the open list of choices
local old_wanted

local function pick(list) return list[math.random(#list)] end
local function chance(percent) return math.random(100) <= percent end
local function alive(p) return malice.exists(p) and not game.IS_ENTITY_DEAD(p) end
local function far(p) return malice.where(p):distance(malice.where()) end
local function seated(p) return game.IS_PED_IN_ANY_VEHICLE(p, false, false, false) end
local function car_of(p) if seated(p) then return game.GET_VEHICLE_PED_IS_USING(p, false) end end
local function keep() malice.save(career) end

-- ---- papers ----
local women = {"Maria", "Ashley", "Carmen", "Denise", "Tanya", "Rosa", "Kayla", "Brenda", "Yvonne", "Lisa", "Nicole", "Gloria"}
local men = {"Carlos", "Derek", "Tyrone", "Luis", "Kevin", "Marcus", "Hector", "Bobby", "Andre", "Travis", "Miguel", "Walter"}
local families = {"Delgado", "Harper", "Boone", "Fuentes", "Whitaker", "Mercado", "Sloan", "Baptiste", "Pruitt", "Ortega", "Lang", "Doyle", "Castillo", "Reeves"}
local warrants = {"burglary", "missed court date", "car theft", "assault", "fraud", "robbery"}
local harmless = {"keys", "a phone", "a wallet", "chewing gum", "sunscreen", "a lottery ticket", "headphones"}
local illegal = {"a bag of white powder", "a stolen phone", "an unlicensed pistol", "forged bills", "someone else's credit cards"}

local function file(p)
	local f = files[p]
	if f then return f end
	f = {
		name = pick(game.IS_PED_MALE(p) and men or women) .. " " .. pick(families),
		born = 2026 - math.random(19, 70),
		license = chance(78) and "valid" or pick {"suspended", "expired", "none"},
		warrant = chance(12) and pick(warrants) or nil,
		find = chance(18) and pick(illegal) or nil,
		state = "free",
	}
	files[p] = f
	return f
end
-- a reason to arrest them that you have already found out
local function reason(f)
	return f.fled and "ran from the police" or f.fought and "attacked an officer" or f.asked and f.warrant
		or f.searched and f.find or f.wanted
end

-- ---- what people do ----
local function hold(p, on)
	game.SET_BLOCKING_OF_NON_TEMPORARY_EVENTS(p, on)
	game.SET_PED_KEEP_TASK(p, on)
end
local function halt(p)
	hold(p, true)
	local car = car_of(p)
	if car then
		game.BRING_VEHICLE_TO_HALT(car, 8.0, 20000, false, false)
		game.TASK_VEHICLE_TEMP_ACTION(p, car, 6, 20000)
	else
		game.CLEAR_PED_TASKS(p, false, false)
		game.TASK_TURN_PED_TO_FACE_ENTITY(p, me(), 2000, 0.0, 0.0, 0.0)
		game.TASK_STAND_STILL(p, 20000)
	end
end
local function follow(p, back)
	game.TASK_FOLLOW_TO_OFFSET_OF_ENTITY(p, me(), vec(back and 1.0 or 0.4, back or -1.3, 0), 2.0, -1, 0.75, true, false, false, false, false)
end
local function run_away(p)
	local f = file(p)
	f.state, f.fled = "running", true
	hold(p, true)
	game.CLEAR_PED_TASKS(p, false, false)
	game.TASK_FLEE_PED(p, me(), 200, -1)
	malice.notify("%s is running! Aim at them to make them give up.", f.name)
end
local function attack(p)
	local f = file(p)
	f.state, f.fought = "fighting", true
	hold(p, true)
	game.CLEAR_PED_TASKS(p, false, false)
	game.TASK_COMBAT_PED(p, me(), 0, 0, 0, 0)
	malice.notify("%s attacks you!", f.name)
end
local function give_up(p)
	local f = file(p)
	f.state, f.hands = "stopped", true
	hold(p, true)
	game.CLEAR_PED_TASKS(p, false, false)
	game.TASK_HANDS_UP(p, 20000, me(), -1, 0)
	malice.notify("%s gives up.", f.name)
end

local function end_call(text)
	if not call then return end
	if call.mark then call.mark:remove() end
	call = nil
	career.calls = career.calls + 1
	keep()
	if text then malice.notify("Dispatch: %s", text) end
end
local function let_go(p)
	local f = files[p]
	if not f then return end
	if alive(p) then
		if f.cuffed then
			game.UNCUFF_PED(p)
			game.SET_ENABLE_HANDCUFFS(p, false, false)
			if seated(p) then game.TASK_LEAVE_ANY_VEHICLE(p, 0, 0) end
		end
		if not seated(p) then game.CLEAR_PED_TASKS(p, false, false) end
		hold(p, false)
	end
	f.state, f.cuffed, f.hands = "free", nil, nil
	if call and call.who == p then end_call("Understood, the call is closed.") end
end

-- ---- what you can do ----
local function ask(p)
	local f = file(p)
	f.asked = true
	malice.notify("%s, born %d. Driving license: %s. %s", f.name, f.born, f.license,
		f.warrant and "WANTED for " .. f.warrant .. "." or "No warrants.")
end
local function search(p)
	local f = file(p)
	f.searched = true
	malice.notify("%s has %s%s.", f.name, pick(harmless), f.find and " and " .. f.find or "")
end
local function ticket(p)
	career.tickets = career.tickets + 1
	keep()
	malice.notify("%s gets a ticket.", file(p).name)
	let_go(p)
end
local function step_out(p)
	hold(p, true)
	game.TASK_LEAVE_ANY_VEHICLE(p, 0, 0)
	malice.run(function()
		if malice.wait_until(function() return not alive(p) or not seated(p) end, 6) and alive(p) and file(p).state == "stopped" then halt(p) end
	end)
end
local function arrest(p)
	local f = file(p)
	local why = reason(f)
	f.state, f.cuffed = "custody", true
	career.arrests = career.arrests + 1
	if not why then career.mistakes = career.mistakes + 1 end
	keep()
	malice.run(function()
		game.CLEAR_PED_TASKS(p, false, false)
		game.TASK_HANDS_UP(p, 3000, me(), -1, 0)
		malice.wait(1.5)
		if not alive(p) or f.state ~= "custody" then return end
		game.CUFF_PED(p)
		game.SET_ENABLE_HANDCUFFS(p, true, false)
		follow(p)
		malice.notify(why and "%s is arrested: %s." or "%s is arrested, but you had no reason to.", f.name, why)
	end)
end
local function book(p)
	local f = file(p)
	malice.notify("%s is on the way to the station.", f.name)
	f.state = "gone"
	malice.delete(p)
	files[p] = nil
	if call and call.who == p then end_call("Good work, the suspect is in custody.") end
end

local function choices(p)
	local f = file(p)
	if f.state == "custody" then return {{"Send to the station", book}, {"Let go", let_go}} end
	local list = {{"Ask for ID", ask}}
	if seated(p) then
		list[#list + 1] = {"Out of the car", step_out}
	else
		list[#list + 1] = {"Search", search}
		list[#list + 1] = {"Arrest", arrest}
	end
	list[#list + 1] = {"Write a ticket", ticket}
	list[#list + 1] = {"Let go", let_go}
	return list
end

-- ---- on the screen ----
local top = malice.text("", 0.5, 0.05, {size = 34, align = "center", color = 0x9fc8ff})
local hint = malice.text("", 0.5, 0.90, {size = 36, align = "center"})
local lines = {}
for i = 1, 6 do lines[i] = malice.text("", 0.70, 0.40 + i * 0.045, {size = 36}) end
local function show(t, text, color) -- only what changed
	if color and t.paint ~= color then t:color(color) end
	if t.text ~= text then t:set("%s", text) end
end
local function close()
	panel = nil
	for _, t in ipairs(lines) do show(t, "") end
end
local function draw()
	local list = choices(panel.who)
	if panel.at > #list then panel.at = #list end
	show(lines[1], file(panel.who).name, 0x9fc8ff)
	for i = 1, 5 do
		local c = list[i]
		show(lines[i + 1], c and (i == panel.at and "* " or "") .. c[1] or "", i == panel.at and 0xffd24a or 0xffffff)
	end
end

-- ---- whom do you mean? ----
local police = {[malice.hash("COP")] = true}
local function usable(p)
	return p and p ~= me() and alive(p) and game.IS_ENTITY_A_PED(p) and game.IS_PED_HUMAN(p) and not game.IS_PED_A_PLAYER(p)
		and not officers[p] and not police[game.GET_PED_RELATIONSHIP_GROUP_HASH(p)]
end
local function in_front(from, thing, long, wide)
	local o = game.GET_OFFSET_FROM_ENTITY_GIVEN_WORLD_COORDS(from, malice.where(thing))
	return o.y > 0 and o.y < long and math.abs(o.x) < wide and math.abs(o.z) < 4
end
local function find()
	local mine = car_of(me())
	if mine then
		for _, car in ipairs(malice.cars(28)) do
			if car ~= mine and in_front(mine, car, 26, 4) then
				local p = game.GET_PED_IN_VEHICLE_SEAT(car, -1)
				if usable(p) then return p end
			end
		end
		return nil
	end
	local aimed = malice.aimed_at()
	if aimed and game.IS_ENTITY_A_VEHICLE(aimed) then aimed = game.GET_PED_IN_VEHICLE_SEAT(aimed, -1) end
	if usable(aimed) and far(aimed) < 25 then return aimed end
	for _, p in ipairs(malice.people(5)) do
		if usable(p) and in_front(me(), p, 5, 2) then return p end
	end
end
local function stop(p)
	local f = file(p)
	career.stops = career.stops + 1
	f.state = "stopped"
	local run = f.wanted and 45 or f.warrant and 35 or f.find and 20 or 4
	if f.armed and chance(55) then return attack(p) end
	if not f.hands and chance(run) then return run_away(p) end
	halt(p)
	panel = {who = p, at = 1}
end

-- ---- calls from dispatch ----
local kinds = {
	{text = "a suspicious person near you", set = function(p) if chance(50) then file(p).find = pick(illegal) end end},
	{text = "a wanted person was seen near you", set = function(p) local f = file(p) f.warrant = f.warrant or pick(warrants) f.wanted = "wanted for " .. f.warrant end},
	{text = "someone is threatening people", set = function(p) local f = file(p) f.armed, f.wanted = true, "threatening people" end},
	{text = "a fight in the street", two = true, set = function(p, q)
		file(p).wanted, file(q).wanted = "fighting in public", "fighting in public"
		game.TASK_COMBAT_PED(p, q, 0, 0, 0, 0)
		game.TASK_COMBAT_PED(q, p, 0, 0, 0, 0)
	end},
}
local function new_call()
	if call or offer then return true end
	local around = {}
	for _, p in ipairs(malice.people(180)) do
		if usable(p) and not seated(p) and not files[p] and far(p) > 30 then around[#around + 1] = p end
	end
	if #around == 0 then return false end
	local kind = pick(kinds)
	local p, q = pick(around), nil
	if kind.two then
		for _, other in ipairs(around) do
			if other ~= p and malice.where(other):distance(malice.where(p)) < 15 then q = other break end
		end
		if not q then kind = kinds[1] end
	end
	offer = {kind = kind, who = p, other = q, till = malice.now() + 20}
	malice.notify("Dispatch: %s. D-pad right: accept, left: refuse.", kind.text)
	return true
end
local function accept()
	local o = offer
	offer = nil
	if not alive(o.who) then return malice.notify("Dispatch: never mind, it is over.") end
	call = {who = o.who, text = o.kind.text, lost = 0}
	o.kind.set(o.who, o.other)
	call.mark = malice.mark(o.who, {style = "objective", icon = "npc_target"})
end

-- ---- backup ----
local uniforms = {"s_m_x_vc_policebike_00", "s_m_x_bv_policeambient_00", "s_f_x_vb_policeambient_00"}
local function send_away()
	for p in pairs(officers) do malice.delete(p) end
	officers = {}
end
local function backup()
	if not on_duty then return malice.notify("Go on duty first.") end
	local n = 0
	for _ in pairs(officers) do n = n + 1 end
	if n >= 2 then return malice.notify("Two officers are with you already.") end
	malice.run(function()
		local p = malice.spawn_person(pick(uniforms), malice.ahead(-12), game.GET_ENTITY_HEADING(me()))
		if not p then return malice.notify("Nobody is free right now.") end
		if not on_duty then malice.delete(p) return end
		-- on your side, or a police officer attacks you at once
		game.SET_PED_RELATIONSHIP_GROUP_HASH(p, game.GET_PED_RELATIONSHIP_GROUP_HASH(me()))
		hold(p, true)
		game.CLEAR_PED_TASKS_IMMEDIATELY(p, false, false)
		officers[p] = {doing = ""}
		malice.notify("An officer is with you.")
	end)
end
local function lead(p, o)
	local suspect, close = nil, 60
	for s, f in pairs(files) do
		if (f.state == "running" or f.state == "fighting") and alive(s) then
			local d = malice.where(s):distance(malice.where(p))
			if d < close then suspect, close = s, d end
		end
	end
	local doing = "with me"
	if suspect then
		if close < 3 and files[suspect].state == "running" then give_up(suspect) return end
		doing = files[suspect].state
	end
	if doing == o.doing and suspect == o.suspect then return end
	o.doing, o.suspect = doing, suspect
	if doing == "fighting" then
		game.TASK_COMBAT_PED(p, suspect, 0, 0, 0, 0)
	elseif doing == "running" then
		game.TASK_FOLLOW_TO_OFFSET_OF_ENTITY(p, suspect, vec(0, 0, 0), 3.0, -1, 0.75, true, false, false, false, false)
	else
		follow(p, -2.5)
	end
end

-- ---- duty ----
local duty_row, stats_row, pause_row
local function no_stars()
	game.SET_MAX_WANTED_LEVEL(0)
	game.CLEAR_PLAYER_WANTED_LEVEL(me())
end
local next_call = 0
local function duty(on)
	if on == on_duty then return end
	on_duty = on
	if on then
		old_wanted = game.GET_MAX_WANTED_LEVEL()
		no_stars()
		next_call = malice.now() + 60
		malice.notify("You are on duty. D-pad right stops people and cars.")
		return
	end
	close()
	pad.take()
	offer = nil
	if call then
		if call.mark then call.mark:remove() end
		call = nil
	end
	for p in pairs(files) do let_go(p) end
	files = {}
	send_away()
	show(top, "")
	show(hint, "")
	game.SET_MAX_WANTED_LEVEL(old_wanted and old_wanted > 0 and old_wanted or 5)
end

menu.heading("Police")
duty_row = menu.toggle("On duty", false, duty)
menu.button("Ask dispatch for a call", function()
	if not on_duty then return malice.notify("Go on duty first.") end
	if call then return malice.notify("You are on a call already.") end
	if not new_call() then malice.notify("Dispatch: nothing near you. Go where there are people.") end
end)
menu.button("Call for backup", backup)
menu.button("Send backup away", send_away)
menu.button("End this call", function() end_call("Understood, the call is closed.") end)
pause_row = menu.number("Minutes between calls (0 = none)", math.tointeger(saved.pause) or 4, 0, 30, 1, function(v) career.pause = v keep() next_call = malice.now() + v * 60 end)
career.pause = pause_row:get()
stats_row = menu.info("Arrests, tickets, calls", "")

-- ---- buttons ----
local target
malice.on("button", function(name)
	if not on_duty then return end
	if offer then
		if name == "right" then accept() elseif name == "left" then offer = nil malice.notify("Dispatch: understood.") end
		return
	end
	if panel and not alive(panel.who) then close() end
	if panel then
		local list = choices(panel.who)
		if name == "up" then panel.at = (panel.at - 2) % #list + 1
		elseif name == "down" then panel.at = panel.at % #list + 1
		elseif name == "left" then return close()
		elseif name == "right" then
			local p, act = panel.who, list[panel.at][2]
			if act == book or act == let_go or act == ticket then close() end
			act(p)
		else return end
		if panel then draw() end
	elseif name == "right" and target and usable(target) then
		local state = file(target).state
		if state == "stopped" or state == "custody" then panel = {who = target, at = 1} elseif state == "free" then stop(target) end
		if panel then draw() end
	end
end)

-- ---- five times a second ----
malice.every(0.2, function()
	if not on_duty then return end
	local now = malice.now()
	if offer and now > offer.till then offer = nil malice.notify("Dispatch: another unit takes it.") end
	if panel and (not alive(panel.who) or far(panel.who) > (seated(me()) and 35 or 12) or file(panel.who).state == "running" or file(panel.who).state == "fighting") then close() end
	target = not panel and find() or nil
	local state = target and files[target] and files[target].state or "free"
	if offer then
		pad.take("left", "right")
		show(hint, "D-pad right: accept the call   left: refuse")
	elseif panel then
		pad.take("up", "down", "left", "right")
		show(hint, "D-pad up/down: choose   right: do it   left: close")
	elseif target and state ~= "running" and state ~= "fighting" then
		pad.take("right")
		show(hint, state == "free" and "D-pad right: stop" or "D-pad right: talk to " .. files[target].name)
	else
		pad.take()
		show(hint, "")
	end
	if panel then draw() end
	-- somebody who runs or fights gives up when you aim at them
	local aimed = malice.aimed_at()
	local f = aimed and files[aimed]
	if f and alive(aimed) and far(aimed) < 25 and (f.state == "running" and chance(12) or f.state == "fighting" and chance(4)) then give_up(aimed) end
	local text = "On duty"
	if call then
		if not alive(call.who) then
			end_call("The suspect is down. The call is closed.")
		else
			local d = far(call.who)
			text = ("On a call: %s, %.0f m"):format(call.text, d)
			if d > 350 then
				call.lost = call.lost + 1
				if call.lost > 50 then let_go(call.who) end_call("The suspect got away.") end
			else
				call.lost = 0
			end
		end
	end
	show(top, text)
end)

-- ---- once a second ----
local beat = 0
malice.every(1, function()
	stats_row:set(("%d, %d, %d"):format(career.arrests, career.tickets, career.calls))
	if not on_duty then return end
	beat = beat + 1
	if game.IS_ENTITY_DEAD(me()) then duty_row:set(false) duty(false) return end
	if beat % 2 == 0 then no_stars() end
	local mine, seat = car_of(me()), 0
	for p, f in pairs(files) do
		if not alive(p) then
			files[p] = nil
		elseif f.state == "custody" then
			local theirs = car_of(p)
			if mine and not theirs and far(p) < 15 then
				-- into the back, or beside you when there is no back
				for _, s in ipairs {1, 2, 0} do
					if game.IS_VEHICLE_SEAT_FREE(mine, s) then game.SET_PED_INTO_VEHICLE(p, mine, s) break end
				end
			elseif not mine and beat % 6 == 0 then
				if theirs then game.TASK_LEAVE_ANY_VEHICLE(p, 0, 0) else follow(p) end
			end
		elseif f.state == "stopped" then
			if far(p) > 80 then let_go(p)
			elseif beat % 12 == 0 then
				if f.hands and not seated(p) then game.TASK_HANDS_UP(p, 20000, me(), -1, 0) else halt(p) end
			end
		elseif f.state == "running" and far(p) > 250 and not (call and call.who == p) then
			let_go(p)
			malice.notify("%s got away.", f.name)
		elseif f.state == "free" and far(p) > 250 and not (call and call.who == p) then
			files[p] = nil
		end
	end
	for p, o in pairs(officers) do
		if not alive(p) or far(p) > 150 then
			malice.delete(p)
			officers[p] = nil
		else
			local theirs = car_of(p)
			if mine and not theirs and far(p) < 20 then
				for _, s in ipairs {0, 1, 2} do
					if game.IS_VEHICLE_SEAT_FREE(mine, s) then game.SET_PED_INTO_VEHICLE(p, mine, s) o.doing = "" break end
				end
			elseif not mine and theirs then
				game.TASK_LEAVE_ANY_VEHICLE(p, 0, 0)
				o.doing = ""
			elseif not theirs then
				lead(p, o)
			end
		end
	end
	local pause = pause_row:get()
	if pause > 0 and not call and not offer and not panel and malice.now() > next_call then
		next_call = malice.now() + (new_call() and pause * 60 or 20)
	end
end)

malice.on("unload", function() duty(false) end)

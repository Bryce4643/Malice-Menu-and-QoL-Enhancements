-- The part of the SDK that is written in Lua itself.  Every plugin gets its own copy.
local host = ...
local clock, call, report = host.clock, host.call, host.report
local pack, unpack = table.pack, table.unpack
local create, resume, status, yield, running = coroutine.create, coroutine.resume, coroutine.status, coroutine.yield, coroutine.running

-- positions and directions
local V = {}
V.__index = V
local function vec(x, y, z)
	if type(x) == "table" then x, y, z = x.x or x[1], x.y or x[2], x.z or x[3] end
	return setmetatable({x = (x or 0) + 0.0, y = (y or 0) + 0.0, z = (z or 0) + 0.0}, V)
end
function V.__add(a, b) return vec(a.x + b.x, a.y + b.y, a.z + b.z) end
function V.__sub(a, b) return vec(a.x - b.x, a.y - b.y, a.z - b.z) end
function V.__unm(a) return vec(-a.x, -a.y, -a.z) end
function V.__eq(a, b) return a.x == b.x and a.y == b.y and a.z == b.z end
function V.__mul(a, b)
	if type(a) == "number" then a, b = b, a end
	return vec(a.x * b, a.y * b, a.z * b)
end
function V.__div(a, b) return vec(a.x / b, a.y / b, a.z / b) end
function V.__tostring(a) return ("(%.2f, %.2f, %.2f)"):format(a.x, a.y, a.z) end
function V:length() return math.sqrt(self.x * self.x + self.y * self.y + self.z * self.z) end
function V:distance(o) return (self - o):length() end
function V:flat(o) local x, y = self.x - o.x, self.y - o.y return math.sqrt(x * x + y * y) end
function V:unit() local n = self:length() return n > 0 and self / n or vec() end

local malice = {vec = vec, now = clock, hash = host.hash, model = host.model, log = print, version = "0.3"}

-- events: malice.on("tick", function(dt) end); returns a function that ends it
local events = {tick = {}, button = {}, unload = {}}
function malice.on(name, fn)
	local list = events[name]
	if not list then error("there is no event called " .. tostring(name), 2) end
	if type(fn) ~= "function" then error("malice.on needs a function", 2) end
	local entry = {fn = fn}
	list[#list + 1] = entry
	return function() entry.fn = nil end
end
local function fire(name, ...)
	local list, dead = events[name], false
	for i = 1, #list do
		local fn = list[i].fn
		if fn then call(name, fn, ...) else dead = true end
	end
	if dead then
		local keep = {}
		for i = 1, #list do if list[i].fn then keep[#keep + 1] = list[i] end end
		events[name] = keep
	end
end

-- timers and tasks
local jobs = {}
local function add(job) jobs[#jobs + 1] = job return function() job.over = true end end
function malice.after(seconds, fn) return add {at = clock() + seconds, fn = fn} end
function malice.every(seconds, fn) return add {at = clock() + seconds, fn = fn, again = seconds} end
-- malice.run(function() ... malice.wait(2) ... end): may wait without holding the game up
function malice.run(fn, ...)
	local args = pack(...)
	return add {at = 0, task = create(function() fn(unpack(args, 1, args.n)) end)}
end
function malice.wait(seconds)
	local _, main = running()
	if main then error("malice.wait only works inside malice.run", 2) end
	yield(clock() + (seconds or 0))
end
function malice.wait_until(test, seconds)
	local last = seconds and clock() + seconds
	while not test() do
		if last and clock() >= last then return false end
		malice.wait(0)
	end
	return true
end
local function step(job)
	local ok, at = resume(job.task)
	if not ok then job.over = true report(job.task, at) return end
	if status(job.task) == "dead" then job.over = true else job.at = type(at) == "number" and at or 0 end
end
local function run_jobs(now)
	local list = jobs
	jobs = {}
	for i = 1, #list do
		local job = list[i]
		if not job.over and now >= job.at then
			if job.task then
				call("task", step, job)
			else
				if job.again then job.at = now + job.again else job.over = true end
				call("timer", job.fn)
			end
		end
	end
	for i = 1, #jobs do list[#list + 1] = jobs[i] end
	jobs = {}
	for i = 1, #list do if not list[i].over then jobs[#jobs + 1] = list[i] end end
end

-- the game around you
malice.notify = function(text, ...) host.notify(select("#", ...) > 0 and tostring(text):format(...) or tostring(text)) end
function malice.me() return game.PLAYER_PED_ID() end
function malice.people(range) return host.near(false, range or 50) end
function malice.cars(range) return host.near(true, range or 50) end

function malice.exists(thing) return thing ~= nil and game.DOES_ENTITY_EXIST(thing) end
function malice.where(thing) return game.GET_ENTITY_COORDS(thing or malice.me(), true) end
function malice.ahead(metres, thing)
	thing = thing or malice.me()
	local a = math.rad(game.GET_ENTITY_HEADING(thing))
	return malice.where(thing) + vec(-math.sin(a), math.cos(a), 0) * (metres or 3)
end
function malice.aimed_at() return (host.target()) end

-- people and cars: made one after another, so this waits.  They go when the plugin is switched off.
local function spawn(car, name, at, heading)
	local _, main = running()
	if main then error("people and cars can only be made inside malice.run", 3) end
	at = vec(at)
	local ticket = host.spawn(car, name, at.x, at.y, car and at.z - 0.9 or at.z, heading or 0)
	while not ticket do
		malice.wait(0)
		ticket = host.spawn(car, name, at.x, at.y, car and at.z - 0.9 or at.z, heading or 0)
	end
	local thing
	repeat
		malice.wait(0)
		thing = host.spawned(ticket)
	until thing ~= nil
	if not thing then return nil end
	if not car and heading then game.SET_ENTITY_HEADING(thing, heading) end
	return thing
end
function malice.spawn_person(name, at, heading) return spawn(false, name, at or malice.ahead(3), heading) end
function malice.spawn_car(name, at, heading) return spawn(true, name, at or malice.ahead(6), heading) end
function malice.delete(thing) return thing ~= nil and host.let_go(thing, true) end
function malice.keep(thing) host.let_go(thing, false) return thing end -- stays when the plugin goes

-- marks on the map
local Mark = {}
Mark.__index = Mark
function Mark:move(at) at = vec(at) game.SET_BLIP_COORDS(self.id, at) return self end
function Mark:icon(name) game.SET_BLIP_SPRITE(self.id, "blip_" .. name, false) return self end
function Mark:size(n) game.SET_BLIP_SCALE(self.id, n) return self end
function Mark:remove() if self.at then host.mark_drop(self.at) self.at, self.id = nil, 0 end end
function malice.mark(where, how)
	how = how or {}
	local thing = type(where) == "userdata" and where
	local p = thing and malice.where(thing) or vec(where)
	local at, id = host.mark("blip_style_" .. (how.style or "friendly"), p.x, p.y, p.z)
	if not at then return nil end
	local m = setmetatable({at = at, id = id}, Mark)
	if how.icon then m:icon(how.icon) end
	if how.size then m:size(how.size) end
	if thing then m.id = host.mark_on(at, thing) end
	return m
end

-- texts on the screen: x and y from 0 (left, top) to 1 (right, bottom)
local sides = {left = 0, center = 1, right = 2}
local Text = {}
Text.__index = Text
local function put(t) host.text_put(t.at, t.text, t.x, t.y, t.high, t.side, t.paint) return t end
function Text:set(text, ...) self.text = select("#", ...) > 0 and tostring(text):format(...) or tostring(text) return put(self) end
function Text:move(x, y) self.x, self.y = x, y return put(self) end
function Text:color(c) self.paint = c return put(self) end
function Text:size(n) self.high = math.floor(n) return put(self) end
function Text:remove() if self.at then host.text_drop(self.at) self.at = nil end end
function malice.text(text, x, y, how)
	how = how or {}
	local side = sides[how.align or "left"] or error("align is left, center or right", 2)
	return put(setmetatable({at = host.text(), text = tostring(text), x = x or 0.5, y = y or 0.5,
		high = math.floor(how.size or 40), side = side, paint = how.color or 0xffffff}, Text))
end

-- the controller; nothing is pressed while the menu is open
local bits = {cross = 0x4000, circle = 0x2000, square = 0x8000, triangle = 0x1000, up = 0x10, right = 0x20, down = 0x40, left = 0x80,
	l1 = 0x400, r1 = 0x800, l2 = 0x100, r2 = 0x200, l3 = 2, r3 = 4, options = 8, touchpad = 0x100000}
local held = 0
local function bit(name) return bits[name] or error("there is no button called " .. tostring(name), 3) end
malice.pad = {
	down = function(name) return held & bit(name) ~= 0 end,
	all = function(...)
		for _, name in ipairs {...} do if held & bit(name) == 0 then return false end end
		return true
	end,
	-- these buttons are for the plugin only, until it calls this again: take() gives all of them back
	take = function(...)
		local all = 0
		for _, name in ipairs {...} do all = all | bit(name) end
		host.hide(all)
	end,
}

-- rows on the plugin's page in the menu
local on_row = {}
local Row = {}
Row.__index = Row
local function value(r)
	local v = host.row_get(r.id)
	if r.kind == 2 then return v ~= 0 elseif r.kind == 4 then return v + 1 end
	return v
end
function Row:get() return value(self) end
function Row:set(v) host.row_set(self.id, self.kind == 4 and v - 1 or v) end
function Row:label(text) host.row_label(self.id, text) end
function Row:remove() host.row_drop(self.id) on_row[self.id] = nil end
local function row(kind, fn, ...)
	if fn ~= nil and type(fn) ~= "function" then error("the last value of a menu row must be a function", 3) end
	local r = setmetatable({kind = kind, id = host.row(kind, ...)}, Row)
	on_row[r.id] = {row = r, fn = fn}
	return r
end
malice.menu = {
	button = function(label, fn) return row(0, fn, label) end,
	toggle = function(label, on, fn) return row(2, fn, label, on and true or false) end,
	number = function(label, v, min, max, step, fn) return row(3, fn, label, v, min, max, step or 1) end,
	choice = function(label, names, v, fn) return row(4, fn, label, (v or 1) - 1, 0, 0, 0, "", names) end,
	info = function(label, text) return row(5, nil, label, 0, 0, 0, 0, text) end,
	heading = function(label) return row(6, nil, label) end,
}

-- a table that is still there after the game was closed: numbers, texts, true/false and tables of those
local function write(v, out, deep)
	local t = type(v)
	if t == "table" then
		if deep > 20 then error("this table goes too deep to save (is it inside itself?)", 0) end
		out[#out + 1] = "{"
		for k, x in pairs(v) do
			out[#out + 1] = "["
			write(k, out, deep + 1)
			out[#out + 1] = "]="
			write(x, out, deep + 1)
			out[#out + 1] = ","
		end
		out[#out + 1] = "}"
	elseif t == "string" or t == "number" then out[#out + 1] = ("%q"):format(v)
	elseif t == "boolean" then out[#out + 1] = tostring(v)
	else error("cannot save a " .. t, 0) end
end
function malice.save(data)
	if type(data) ~= "table" then error("malice.save needs a table", 2) end
	local out = {"return "}
	local ok, why = pcall(write, data, out, 0)
	if not ok then error(why, 2) end
	host.keep(table.concat(out))
end
function malice.load()
	local f = host.saved and load(host.saved, "=saved", "t", {})
	local ok, data = pcall(f or error)
	return ok and type(data) == "table" and data or {}
end

_G.malice, _G.vec = malice, vec
_G.dofile, _G.loadfile = nil, nil
local last
return function(name, id)
	if name == "tick" then
		local now, pad = clock(), host.buttons()
		local new = pad & ~held
		held = pad
		if new ~= 0 then for button, b in pairs(bits) do if new & b ~= 0 then fire("button", button) end end end
		run_jobs(now)
		fire("tick", last and now - last or 0.0)
		last = now
	elseif name == "row" then
		local r = on_row[id]
		if r and r.fn then if r.row.kind == 0 then call("row", r.fn) else call("row", r.fn, value(r.row)) end end
	else
		fire(name)
	end
end, vec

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

local malice = {vec = vec, now = clock, hash = host.hash, log = print, version = "0.1"}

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

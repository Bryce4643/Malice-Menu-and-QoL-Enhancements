---@meta
-- What Malice Menu gives a plugin (plugin system 0.11), for the editor: names, help and checks while you type.
-- This file does nothing in the game.  The guide is README.md.

---Somebody or something in the game: a person, a car, a boat, an object.
---@class malice.Thing: userdata

---A position or a direction.
---@class malice.Vec
---@field x number
---@field y number
---@field z number
---@operator add(malice.Vec): malice.Vec
---@operator sub(malice.Vec): malice.Vec
---@operator unm: malice.Vec
---@operator mul(number): malice.Vec
---@operator div(number): malice.Vec
local Vec = {}
---@return number
function Vec:length() end
---@param other malice.Vec
---@return number metres
function Vec:distance(other) end
---The distance without height.
---@param other malice.Vec
---@return number metres
function Vec:flat(other) end
---The same direction, one metre long.
---@return malice.Vec
function Vec:unit() end

---@param x? number|table
---@param y? number
---@param z? number
---@return malice.Vec
function vec(x, y, z) end

---The functions of the game: game.NAME(...).
---@class malice.Game
game = {}

---@alias malice.Button "cross"|"circle"|"square"|"triangle"|"up"|"down"|"left"|"right"|"l1"|"r1"|"l2"|"r2"|"l3"|"r3"|"options"|"touchpad"
---@alias malice.Sign "up"|"down"|"left"|"right"|"updown"|"cross"|"circle"|"disc"|"key_cross"|"key_circle"|"key_square"|"key_triangle"|"key_l2"|"held"|"fade"

---@class malice.Out places for values the game gives back through its arguments
---@field int any
---@field hash any
---@field float any
---@field bool any
---@field vec any
---@field thing any

---@class malice
---@field version string the version of the plugin system, "0.11"
---@field out malice.Out
malice = {}

-- ---- things that happen ----

---Calls fn when something happens.  Gives back a function that ends it.  A name with a colon is an event of plugins, see malice.send.
---@param name "tick"|"button"|"unload"|string
---@param fn function
---@return fun() stop
---@overload fun(name: "tick", fn: fun(dt: number)): fun()
---@overload fun(name: "button", fn: fun(button: malice.Button)): fun()
---@overload fun(name: "unload", fn: fun()): fun()
function malice.on(name, fn) end
---Once, later.
---@param seconds number
---@param fn function
---@return fun() stop
function malice.after(seconds, fn) end
---Again and again; 0 is every frame.
---@param seconds number
---@param fn function
---@return fun() stop
function malice.every(seconds, fn) end
---A task that may wait with malice.wait.
---@param fn function
---@param ... any
---@return fun() stop
function malice.run(fn, ...) end
---Only inside malice.run.
---@param seconds? number
function malice.wait(seconds) end
---Only inside malice.run.  false when the time was over first.
---@param test fun(): any
---@param seconds? number
---@return boolean
function malice.wait_until(test, seconds) end
---Tells other plugins (and this one) something; they listen with malice.on(name, ...).
---@param name string needs a colon: "mymod:arrest"
---@param ... any
function malice.send(name, ...) end

-- ---- files and saved data ----

---Runs another file of this plugin's folder once and gives back what it returns.  again: runs it every time, and does not keep it in memory.
---@param name string "lib.cars" is lib/cars.lua
---@param again? boolean
---@return any
function require(name, again) end
---A file with one table in it; nil when there is no such file.
---@param path string
---@return table?
function malice.data(path) end
---The text of a file; nil when there is no such file.
---@param path string
---@return string?
function malice.read(path) end
---Keeps a table until next time: numbers, texts, true/false and tables, up to 16 KB.
---@param data table
function malice.save(data) end
---What malice.save kept, or an empty table.
---@return table
function malice.load() end
---Writes to log.txt, like print.
---@param ... any
function malice.log(...) end

-- ---- the game around you ----

---Seconds, for measuring time.
---@return number
function malice.now() end
---The game's number for a name.
---@param name string
---@return integer
function malice.hash(name) end
---The game's number for a model.
---@param name string
---@return integer
function malice.model(name) end
---A message in the game's own box; ~n~ is a new line.
---@param text any
---@param ... any for %d and %s
function malice.notify(text, ...) end
---The person you play.
---@return malice.Thing
function malice.me() end
---@param range? number metres, 50
---@return malice.Thing[]
function malice.people(range) end
---@param range? number metres, 50
---@return malice.Thing[]
function malice.cars(range) end
---@param thing? malice.Thing
---@return boolean
function malice.exists(thing) end
---@param thing? malice.Thing without one: you
---@return malice.Vec
function malice.where(thing) end
---A place in front of you, or of something else.
---@param metres? number 3
---@param thing? malice.Thing
---@return malice.Vec
function malice.ahead(metres, thing) end
---Which way it faces, in degrees.
---@param thing? malice.Thing without one: you
---@return number
function malice.heading(thing) end
---What you aim at.
---@return malice.Thing?
function malice.aimed_at() end
---The street there and the crossing one; nil while the game looks it up.
---@param at? malice.Vec
---@return string? street
---@return string? crossing
function malice.street(at) end
---The nearest place on a road within 25 m, and the way it runs there in degrees.
---@param at? malice.Vec
---@return malice.Vec? place
---@return number? heading
function malice.road(at) end
---A text of the game by its name.
---@param name string|integer
---@return string?
function malice.label(name) end
---A short sound of the menus.
---@param name "good"|"bad"|integer
function malice.sound(name) end
---A wav file of this plugin, one channel, up to 4.7 seconds.  Only inside malice.run.  false while another one plays.
---@param path string
---@param loud? number 0 to 1
---@param from? malice.Thing|malice.Vec who or what it is heard from
---@return boolean
function malice.play(path, loud, from) end
---The text on a car's number plate.
---@param car malice.Thing
---@return string?
function malice.plate(car) end
---Gives a weapon.  false: it is on its way, call again in a second.
---@param who malice.Thing
---@param weapon "pistol"|"shotgun"|integer
---@return boolean
function malice.arm(who, weapon) end
---Look like this person and stay who you are; without a model your own look comes back.
---@param model? string|integer
---@return any
function malice.wear(model) end
---One person takes hold of another with one of the game's own moves.
---@param who malice.Thing
---@param whom malice.Thing
---@param move integer
---@param how? table
---@return boolean
function malice.grapple(who, whom, move, how) end

-- ---- people and cars ----

---Only inside malice.run.  nil when it did not work: try again.
---@param model string|integer
---@param at? malice.Vec
---@param heading? number degrees
---@return malice.Thing?
function malice.spawn_person(model, at, heading) end
---Only inside malice.run.  nil when it did not work: try again.
---@param model string|integer
---@param at? malice.Vec
---@param heading? number degrees
---@return malice.Thing?
function malice.spawn_car(model, at, heading) end
---@param thing? malice.Thing
---@return any
function malice.delete(thing) end
---It stays when the plugin is switched off.
---@param thing malice.Thing
---@return malice.Thing
function malice.keep(thing) end

-- ---- marks on the map ----

---@class malice.Mark
local Mark = {}
---@param at malice.Vec
---@return malice.Mark
function Mark:move(at) end
---@param name string
---@return malice.Mark
function Mark:icon(name) end
---@param n number
---@return malice.Mark
function Mark:size(n) end
function Mark:remove() end
---@class malice.MarkLook
---@field style? "friendly"|"companion"|"cop_persistent"|"heat_vehicle"|"objective"|"mission"|"activity"|"safehouse"|"store"|"personal_vehicle"|"waypoint"|"dead"
---@field icon? "npc"|"car"|"van"|"boat"|"plane"|"taxi"|"cash"|"lock"|"wanted_star"|"objective"|"npc_target"
---@field size? number
---@param where malice.Vec|malice.Thing it follows a person or car
---@param how? malice.MarkLook
---@return malice.Mark?
function malice.mark(where, how) end

-- ---- on the screen: places from 0, 0 (top left) to 1, 1 (bottom right) ----

---@class malice.Text
local Text = {}
---@param text any
---@param ... any for %d and %s
---@return malice.Text
function Text:set(text, ...) end
---@param x number
---@param y number
---@return malice.Text
function Text:move(x, y) end
---@param color integer 0xffffff
---@return malice.Text
function Text:color(color) end
---@param size number
---@return malice.Text
function Text:size(size) end
function Text:remove() end
---@class malice.TextLook
---@field size? number 40
---@field align? "left"|"center"|"right"
---@field color? integer 0xffffff
---@field outline? boolean|number
---@field font? "normal"|"heavy"|"bold"|"regular"
---@param text any
---@param x? number
---@param y? number
---@param how? malice.TextLook
---@return malice.Text
function malice.text(text, x, y, how) end

---@class malice.Panel
local Panel = {}
---@param x number
---@param y number
---@return malice.Panel
function Panel:move(x, y) end
---@param wide number
---@param high number
---@return malice.Panel
function Panel:size(wide, high) end
---@param color integer
---@param alpha? number 0 to 1
---@return malice.Panel
function Panel:color(color, alpha) end
---@param on boolean
---@return malice.Panel
function Panel:show(on) end
function Panel:remove() end
---@class malice.PanelLook
---@field color? integer
---@field alpha? number 0 to 1
---@field round? number
---@field hidden? boolean
---A box behind texts: its top left corner, width and height.
---@param x number
---@param y number
---@param wide number
---@param high number
---@param how? malice.PanelLook
---@return malice.Panel
function malice.panel(x, y, wide, high, how) end

---@class malice.Icon: malice.Panel
local Icon = {}
---@param name malice.Sign
---@return malice.Icon
function Icon:sign(name) end
---Of "held": how full the ring is.
---@param part number 0 to 1
---@return malice.Icon
function Icon:fill(part) end
---A sign like the ones on the buttons: its middle and height.
---@param name malice.Sign
---@param x number
---@param y number
---@param size? number 0.03
---@param how? malice.PanelLook
---@return malice.Icon
function malice.icon(name, x, y, size, how) end
---Where a place in the world is on the screen; nil when you do not see it.
---@param at malice.Vec
---@return number? x
---@return number? y
function malice.screen(at) end

-- ---- the controller ----

---@class malice.Pad
malice.pad = {}
---@param button malice.Button
---@return boolean
function malice.pad.down(button) end
---@param ... malice.Button
---@return boolean
function malice.pad.all(...) end
---Keeps these buttons for this plugin, until the next call; without any it gives all of them back.
---@param ... malice.Button
function malice.pad.take(...) end
---The game gets L3 a moment later, and not at all when it was L3 + another button.
---@param on boolean
function malice.pad.late(on) end
---When the menu last used L3 for itself, as malice.now(); nil when never.
---@return number?
function malice.pad.stolen() end

-- ---- rows on the plugin's own page in the menu ----

---@class malice.Row
local Row = {}
---@return any
function Row:get() end
---@param value any
function Row:set(value) end
---@param text string
function Row:label(text) end
function Row:remove() end
---@class malice.Menu
malice.menu = {}
---@param label string
---@param fn? function
---@return malice.Row
function malice.menu.button(label, fn) end
---@param label string
---@param on boolean
---@param fn? fun(on: boolean)
---@return malice.Row
function malice.menu.toggle(label, on, fn) end
---@param label string
---@param value number
---@param min number
---@param max number
---@param step? number
---@param fn? fun(value: number)
---@return malice.Row
function malice.menu.number(label, value, min, max, step, fn) end
---@param label string
---@param names string[]
---@param value? integer
---@param fn? fun(index: integer)
---@return malice.Row
function malice.menu.choice(label, names, value, fn) end
---@param label string
---@param text any
---@return malice.Row
function malice.menu.info(label, text) end
---@param label string
---@return malice.Row
function malice.menu.heading(label) end

# Writing plugins for Malice Menu

A plugin is a text file in Lua 5.4. Copy it to the PS5 with FTP and switch it on in the menu. You don't need a compiler, a payload or a restart.

> The plugin system is new. The examples Hello and Partner have been tried on the PS5. Police and `malice.pad.take` have only been tested on a PC so far.

## Your first plugin

1. Save this as `Hello.lua`:

   ```lua
   malice.notify("Hello from my plugin!")
   ```

2. Copy it to `/data/malice/plugins/` on the PS5.
3. In the menu open **Plugins**, switch **Plugins** on, then switch **Hello** on. If the file isn't listed yet, press **Look for new plugins**.

After you change the file, switch the plugin off and on again. A bigger plugin can be a folder with a `main.lua` in it: `/data/malice/plugins/MyMod/main.lua`.

There are longer examples in [examples/Hello.lua](examples/Hello.lua), [examples/Partner.lua](examples/Partner.lua) and [examples/Police.lua](examples/Police.lua).

## When something goes wrong

An error never stops the game. The menu shows a message, and the reason, with the line number, is in `/data/malice/plugins/log.txt`. `print(...)` writes to the same file. After five errors the plugin is stopped.

## Things that happen

| | |
|---|---|
| `malice.on("tick", function(dt) end)` | every frame; `dt` is the seconds since the last one |
| `malice.on("button", function(name) end)` | a button was pressed (not while the menu is open) |
| `malice.on("unload", function() end)` | the plugin is being switched off: tidy up here |
| `malice.after(seconds, fn)` | once, later |
| `malice.every(seconds, fn)` | again and again |
| `malice.run(function() ... end)` | a task that may wait: `malice.wait(seconds)`, `malice.wait_until(test, seconds)` |

`on`, `after`, `every` and `run` return a function that ends it.

```lua
malice.run(function()
    malice.notify("Three...")
    malice.wait(1)
    malice.notify("Go!")
end)
```

## The game

Every function of the game that has a known name can be called as `game.NAME(...)`:

```lua
local me = malice.me()
local where = game.GET_ENTITY_COORDS(me, true)
malice.notify("Health %d at %s", game.GET_ENTITY_HEALTH(me), where)
```

The names and their arguments are listed at [ScriptHook VI](https://github.com/modpapi/scripthook-vi). The number and kind of the arguments are checked before the game is called. The game itself doesn't check much: a wrong value can still crash it.

| | |
|---|---|
| `malice.me()` | the person you play |
| `malice.people(range)`, `malice.cars(range)` | lists of who and what is near, in metres |
| `malice.notify(text, ...)` | a message on screen, with `%d` and `%s` as in `string.format` |
| `malice.hash(name)` | the game's number for a name |
| `malice.now()` | seconds, for measuring time |

Positions are made with `vec(x, y, z)`. They can be added, subtracted and multiplied by a number, and have `:length()`, `:distance(other)`, `:flat(other)` (without height) and `:unit()`.

## People and cars

| | |
|---|---|
| `malice.spawn_person(model, position, heading)` | brings someone into the game |
| `malice.spawn_car(model, position, heading)` | the same for a car, boat or aircraft |
| `malice.delete(thing)` | takes it away; never you or the car you are in |
| `malice.keep(thing)` | it stays when the plugin is switched off |
| `malice.exists(thing)` | true while it is still there |
| `malice.where(thing)`, `malice.ahead(metres)` | where something is, a place in front of you |
| `malice.aimed_at()` | what you aim at, or `nil` |

The two `spawn` functions wait until it is there, so they only work inside `malice.run`. They give back `nil` when it did not work.

```lua
malice.run(function()
    local car = malice.spawn_car("banshee", malice.ahead(8))
    if car then malice.notify("Your car is here") end
end)
```

Everything a plugin made disappears when the plugin is switched off. All plugins together can have 64 people and cars.

Police officers may attack you as soon as they are there.

`malice.model(name)` gives the game's number for a model. `malice.hash(name)` is for all other names.

## Marks on the map

```lua
local mark = malice.mark(car, {style = "personal_vehicle", icon = "car", size = 1})
mark:remove()
```

The first value is a position or a person or car, which the mark then follows. Marks have `:move(position)`, `:icon(name)`, `:size(number)` and `:remove()`.

- Styles: `friendly companion cop_persistent heat_vehicle objective mission activity safehouse store personal_vehicle waypoint dead`.
- Icons: `npc car van boat plane taxi cash lock wanted_star objective npc_target`.

## Text on the screen

```lua
local text = malice.text("On duty", 0.5, 0.1, {size = 40, align = "center", color = 0xffffff})
text:set("Speed: %d", 50)
```

Places go from `0, 0` (top left) to `1, 1` (bottom right). Texts have `:set(text, ...)`, `:move(x, y)`, `:color(number)`, `:size(number)` and `:remove()`. There can be 16 of them, one line each. They are hidden while the game is paused.

## The controller

`malice.pad.down("l1")` is true while a button is held, `malice.pad.all("l1", "r1")` while all of them are.

`malice.pad.take("left", "right")` keeps those buttons for your plugin: you still get them, the game doesn't. Every call replaces the one before, and `malice.pad.take()` gives all of them back. During a pause the game has them anyway.

Names: `cross circle square triangle up down left right l1 r1 l2 r2 l3 r3 options touchpad`.

## Rows in the menu

A plugin that adds rows gets a page of its own under **Plugins**.

```lua
local menu = malice.menu
menu.heading("Speed")
local on    = menu.toggle("Run faster", false, function(now_on) end)
local speed = menu.number("How fast", 5, 1, 10, 1, function(value) end)
local color = menu.choice("Color", {"Red", "Blue"}, 1, function(index) end)
local info  = menu.info("Status", "Ready")
menu.button("Do it", function() info:set("Done") end)
```

The function at the end is optional. Rows have `:get()`, `:set(value)`, `:label(text)` and `:remove()`.

## Keeping things

`malice.save(table)` keeps a table of numbers, texts, true/false and other tables. `malice.load()` gives it back the next time, or an empty table.

## Limits

- 16 plugins, 128 KB for each file, 16 KB of saved data for each plugin.
- A plugin may use 512 KB of memory, and all of them together about 800 KB. A small one uses about 75 KB, so about 10 small ones fit at the same time.
- A callback that runs for too long is stopped, so an endless loop does not freeze the game. Use `malice.run` for long jobs.
- Files, the network and other programs can't be reached from a plugin.

## Police

`examples/Police.lua` is a plugin to play with. It needs a menu with plugin system 0.3. Save your game first and don't use it during missions.

1. Switch **Police** on under **Plugins**, open its page and switch **On duty** on. Your wanted level stays at zero while you are on duty.
2. Aim at someone, stand in front of them, or drive behind a car, and press **D-pad right** to stop them.
3. Choose with **D-pad up/down**, do it with **right**, close the list with **left**. You can ask for ID, search, write a ticket, arrest, or let them go.
4. Arrested people follow you and get into your car. **Send to the station** finishes the arrest.
5. Dispatch offers you a call every few minutes: **right** accepts it, **left** refuses. Aim at people who run or fight to make them give up.
6. On the plugin's page you can call for backup, up to two officers.

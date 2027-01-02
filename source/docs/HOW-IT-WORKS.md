# How Leonida works, and where to find what

## The four programs

```
LeonidaLoader_v0.8.elf            src/loader       runs beside the game, as a payload
 |-- menu for 01.002.001          src/menu         runs inside of the game
 |-- menu for 01.003.001          src/menu         the same source, other addresses
 '-- GoodLoader                   src/goodloader   puts the mod host into the game (GPL-3.0)
      |-- mod host 01.002.001     src/modhost      runs mods made for the PC
      '-- mod host 01.003.001     src/modhost
```

Both menus are one source, and so are both mod hosts. What differs are addresses in the game; they stand in `exact/menu/names.inc` and `src/menu/game.h`.

## What happens after sending the file

1. `src/loader/startup.c` starts, finds the firmware (`kernel_access.c`) and waits for GTA VI (`game_process.c`).
2. `versions.c` finds the version of the game; the loader takes the menu that belongs to it.
3. `menu_delivery.c` puts the menu into the game, `hooks.c` makes the game call it with every picture.
4. `src/menu/main_loop.c` runs once per picture: input, pages, options, drawing.
5. What only the loader may do (files, internet, sound, video) the menu asks it for: `src/loader/helper_requests.c`.
6. GoodLoader starts when there are PC mods, and rests while you are online.

## Where to find what

| You look for | Look in |
|---|---|
| Pages and options of the menu | `src/menu/menu_pages.c`, `menu_options.c` |
| How the menu looks | `src/menu/menu_draw.c`, `menu_widgets.c`, `themes.c`, `layout.c` |
| Vehicles, weapons, player, sky ... | the file of that name in `src/menu` |
| The online mode | `src/menu/online_*.c`, `src/loader/online_*.c`, `login.c` |
| Script functions of the game | `docs/NATIVES.md`, `src/menu/game.h` |
| Every file with a sentence on it | `docs/FILES.md` |
| Variables with a description | `src/*/data.h` |
| Which C functions are not complete | `docs/OPEN-POINTS.md` |

## C and exact code

Every function is here twice:

* `src/` has it as C, to read and to change;
* `exact/` has it as assembly with the same names. Assembled, it is byte for byte the original.

`tools/build.py` takes a function from C where the compiler makes exactly the bytes of the original of it, and from `exact/` otherwise. That is why the finished
file has the checksum of the original.

## Changing something

1. Change the function in `src/`, save, double-click `Compile.bat`.
2. The build finds every changed function by itself, says "changed by you: ..." and puts it in the place of the original one.
3. If it became longer than the original, it goes into free room and the old place jumps to it. The loader and GoodLoader have about 7 KB of that each, the menus and mod
   hosts almost none: there a changed function has to fit into the room of the functions you change. If it does not, the build says how many bytes it needs.
4. New constants and texts are fine. New global variables have no room: use `const`, or one of `data.h`.

Texts, numbers and tables stand in `exact/*/data*.s`; change them there, without making them longer.

**The self-check is gone.** The original menu checked its own code and could lock itself ("This copy ... was modified").
In this build that check, the seal and the loader's hash of the menu were taken out (see `CHANGES.md`), so changed code runs.

## How sure is the C?

* The exact code is proven: same checksum.
* The C is made from it by a decompiler, with names, types and comments added. It compiles, and a part of it is proven to give the same bytes
  (`src/*/matched.txt`). The rest was not run against the original. Before you replace a function with its C version, read it next to the one in `exact/`.
* Functions with "Careful:" above them are known to miss something.

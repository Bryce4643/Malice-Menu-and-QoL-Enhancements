# Helping with Malice Menu

## Your mod needs a change to the auto loader

Most mods don't: a [plugin](MalicePlugins/sdk/README.md) needs nothing but Lua. Ask on the [Discord](https://discord.gg/GEMCGYfYpS) first if you are not sure, there may already be a way.

If your mod really can't work without changing the auto loader, the menu or the plugin system, **please don't share a modified auto loader of your own. Open a pull request here instead.** When it fits, it goes into the next release for everybody.

Why: only one auto loader can run at a time. With a different one for each mod, nobody could use two mods together, and people would not know which file is safe to send to their PS5.

## How

1. Fork this repository and make a branch for your change.
2. Build it as the [readme](README.md#building) says, and try it on your PS5.
3. Open a pull request to `main`, and write:
   - which mod needs it, and what for
   - what you changed
   - what you tested: firmware, backup or store copy, and what you did in the game
4. Keep it small: only what your mod needs. One pull request for each thing.

## What to look out for

- **Add a function plugins can call,** not something that only works for your mod. Then others can use it too. Put it in `MalicePlugins/src/prelude.lua` (then run `python MalicePlugins/src/make_prelude.py`), the guide and `sdk/library/malice.lua`.
- **Plugins that work now have to keep working.**
- **Store copies:** the menu has to load there as well. Their code can't be changed, so use the functions and data of the game where you can. Say so if something only works on backup copies.
- **Game addresses** are for PPSA01547 01.003.001 only. Write down how you found them.
- **Only your own code,** or code whose licence allows it. Name the source, and add its licence to `THIRD-PARTY.txt`.
- **No built files** (`.elf`) in the pull request. Releases are built from the source.
- Nothing private: no IP addresses, account names or keys.

Opening a pull request means your change may be part of Malice Menu and its releases. You are named for it in the release notes. Not every pull request can be taken; the reason will be in the answer.

## Bugs

Post them on the Discord or open an issue, with `/data/leonida/logs/loader.log`, `/data/malice/radio.log`, and `/data/malice/plugins/log.txt` when it is about a plugin.

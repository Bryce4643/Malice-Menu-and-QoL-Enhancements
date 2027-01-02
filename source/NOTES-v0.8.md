# State of this source (read this first)

The base is the "offline" source release (README.md, CHANGES.md and docs/ describe that release). What it had removed or changed has
been put back in `exact/` and `assets/` from the original `LeonidaLoader_v0.8.elf`.

**Unchanged, this folder builds that file byte for byte** (both menus, both mod hosts, GoodLoader and the loader).

## Build on Linux

    python3 -B tools/build.py

Needs Python 3, clang and lld (tested with 18). The result is `LeonidaLoader_v0.8.elf` here. The build prints "byte for byte the original" for
each part, or lists what you changed.

## What to know before changing code

- `exact/` (assembly) is the truth. `src/` (C) is mostly decompiler output and was not run against the original. Only functions you
  change in `src/` are compiled from C, except with LLVM 23.1.6, which also takes the proven ones listed in `matched.txt`.
- Before editing a function, read its C next to its assembly. Functions marked "Careful" miss something (docs/OPEN-POINTS.md).
- **The C of the removed features is not real.** Functions marked `// LEOSTRIP` in `src/` are empty or shortened. The build uses the real
  code from `exact/`. Editing one replaces the real code with the shortened version.
- **Little room for new code.** A changed function must fit in the place of the old one, or in free room: the loader and GoodLoader have
  some, the two menus almost none (about 100 bytes). New global variables have no room either.
- CHANGES.md lists removals that no longer apply to `exact/`.

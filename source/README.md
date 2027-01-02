# The Gamers Menu

This is the full source of The Gamers Menu 0.8, offline build.

It started as a closed menu for the game. The original author agreed in writing to let it be published as open source. It was taken apart, turned back into C and assembly, and then cut down so it never goes on the internet.

Website and downloads: https://kaziko.tech/thegamersmenu/

## What changed

Short version: no internet, no hidden code.

- The online mode is gone, with its sign-in, its crypto and its TLS library.
- No web downloads, no DNS lookups, no phone web browser.
- No TV player, no custom radio stations, no AirPlay. The game's own radio still works.
- The anti-tamper checks are gone. You can change the code and it will still run.
- The text that was stored encrypted is now plain.
- Server addresses were blanked out.
- The credit in the menu now reads "Gamers".

What is left of networking only talks to the console itself (127.0.0.1): the debugger payload on port 744, the payload loader on 9021, and a lock check on 7441 that tells the menu if GoodLoader is already running. Nothing listens for connections.

The full list is in [CHANGES.md](CHANGES.md).

## Building it

You need Windows, Python 3 and LLVM 23.1.6.

1. Get LLVM 23.1.6 for Windows from the official LLVM releases on GitHub
   (https://github.com/llvm/llvm-project/releases/tag/llvmorg-23.1.6). The file is
   `clang+llvm-23.1.6-x86_64-pc-windows-msvc.tar.xz`. Unpack its `bin` and `lib` folders into `toolchain/llvm/`, so these exist:
   - `toolchain/llvm/bin/clang.exe`
   - `toolchain/llvm/bin/ld.lld.exe`
   - `toolchain/llvm/lib/clang/23/include/` (the compiler's own headers)
2. Install Python 3 from python.org (we used 3.14), or put a portable one in `toolchain/python/`. It only uses the standard library.
3. Double-click `Compile.bat`, or run `python -E -s -B tools/build.py`.

A build takes under a minute. The result is `LeonidaLoader_v0.8.elf` in the top folder, and a copy in `Compiled Outputs/`. If nothing was changed, its SHA-256 is:

    f809937148d72ae00fe787f9ff0de68300614e3aa33eb32543d746c8e42ffeb8

`Compile.bat` checks this for you. A different version of clang or lld gives a different file.

The SDK (ps5-payload-sdk 0.50) is included in `toolchain/ps5-payload-sdk`, since the build needs that exact version.

Keep the line endings as they are (LF). The build compares function text, and the assembly files are read byte for byte. This repo has `* -text` in `.gitattributes` so git leaves them alone.

## How the code is laid out

- `src/` is the C, made with a decompiler and then cleaned up by hand. This is the part to read and change.
- `exact/` is the same code as assembly. Built as is, it gives back the exact bytes.
- `tools/build.py` takes each function from C when the C gives the same bytes, and from `exact/` when it does not. A function you change in `src/` is picked up by itself and put in place of the old one.
- `assets/` holds the data files that go inside the ELF.
- `docs/` explains the rest. Start with [docs/HOW-IT-WORKS.md](docs/HOW-IT-WORKS.md).

Functions emptied for the offline build are marked `// LEOSTRIP` in `src/`. That was the name of the job that stripped it.

The internal names (Leonida, `/data/leonida/`, `LeonidaLoader`) were left alone on purpose. Renaming them would change file paths that saved settings depend on.

## Testing

It was built and checked on a PC, and run once on one console (a Pro model) with game version 1.002, next to a frame-generation payload. It loaded, the menu opened and online stayed off. That is all. The console test was done before the credit text was changed to "Gamers"; this build differs from the tested one only in that text and the checksum the menu keeps of it. PC mods, game version 1.003, other console models and firmware, and most of the menu's options were not tried. See the website for the details.

## Licence

GPL-3.0. The full text is in [LICENSE](LICENSE). It is published with the original author's written permission. Parts that came from other projects keep their own licences, listed in [LICENCE.md](LICENCE.md).

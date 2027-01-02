# Licence

## The menu

The Gamers Menu is free software under the GNU General Public License, version 3 (GPL-3.0). The full text is in [LICENSE](LICENSE).

It is published with the original author's written permission to release the menu as open source.

## Parts from other projects

These keep their own licences. The list comes from the files in this repo and the libraries named inside the original program. If you find one missing, please say so.

In the source:

- GoodLoader (`src/goodloader`): based on VIModLoader by flashierpeak, GPL-3.0.
- ps5-payload-sdk 0.50 (`toolchain/ps5-payload-sdk`, linked into the loader and GoodLoader): GPL-3.0. Its FreeBSD headers are BSD licensed. https://github.com/ps5-payload-dev/sdk
- FFmpeg (video and sound decoding in the loader): LGPL. https://ffmpeg.org
- Lua: MIT. https://www.lua.org
- Luau: MIT. https://luau.org
- libpng: libpng licence. http://www.libpng.org
- dr_libs (dr_flac and others): public domain or MIT-0. https://github.com/mackron/dr_libs
- stb (stb_image, stb_truetype, stb_vorbis): public domain or MIT. https://github.com/nothings/stb
- The C++ runtime inside GoodLoader (libc++ / libc++abi): Apache-2.0 with LLVM exceptions.
- A font inside GoodLoader: SIL Open Font Licence 1.1.
- Names of game functions in `docs/NATIVES.md`: from the ScriptHook VI native database, CC BY 4.0. https://github.com/modpapi/scripthook-vi

Not in the repo, but needed to build:

- LLVM / clang / lld 23.1.6: Apache-2.0 with LLVM exceptions. https://github.com/llvm/llvm-project
- Python: PSF licence. https://www.python.org

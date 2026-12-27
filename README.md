# Malice Menu

A mod menu for GTA VI on PS5: **PPSA01547 01.003.001**, tested on firmware 14.23.

Created by Bryce4643. See [Credits](#credits) for the projects it uses.

![The main menu](screenshots/main-menu.jpg)

<table>
<tr><td><img src="screenshots/self.jpg" alt="Self"><br>Self</td><td><img src="screenshots/hotkey.jpg" alt="Setting a hotkey"><br>Setting a hotkey</td></tr>
<tr><td><img src="screenshots/vehicles.jpg" alt="Vehicle spawner"><br>Vehicle spawner</td><td><img src="screenshots/models.jpg" alt="Model changer"><br>Model changer</td></tr>
<tr><td><img src="screenshots/appearance.jpg" alt="Appearance"><br>Appearance</td><td><img src="screenshots/teleport.jpg" alt="Teleport"><br>Teleport</td></tr>
</table>

## Requirements

- PS5 with a homebrew ELF loader, and **ps5debug(-NG) running on port 744**: the loader uses it to write into the game.
- GTA VI **PPSA01547 01.003.001**. Every game address is for this version only; other versions will crash.

## Using it

- Load into the game world, then send `MaliceLoader/MaliceLoader.elf` to the ELF loader. Sending a newer build replaces the running menu without restarting the game.
- Or send `MaliceLoader/MaliceAutoLoader.elf` **before** starting the game: it waits for GTA VI and loads the menu as soon as you are in the world. It stays active, so the menu comes back every time you start the game, until the console is switched off. With **Settings > Skip intro logos** on, it also skips the Rockstar logo movie.
- Open and close the menu with **L3 + Square**. In the menu: **R3** searches, **Triangle** adds a row to Favorites, **Square** gives an on/off row a hotkey.
- **Malice Radio**: put your own music (MP3, FLAC, OGG, WAV) in `/data/malice/radio` and switch it on: it is a station of its own on the game's radio wheel. On the open wheel L2 / R2 skip songs and L3 changes the playlist: every folder in there is one, next to "All Music". All songs are brought to the same loudness (can be switched off). Every few songs the game's own adverts and Weazel News come on; both can be switched off.
- **First person** is one more step of the game's camera cycle when the touchpad is set to camera in the game's settings (Quality of Life, or Self > First person with touchpad).
- Settings, favorites, hotkeys and saved vehicles are kept in `/data/malice`. The log is `/data/malice_loader.log`; its last line is "menu installed: L3 + Square".

## Plans

- **Plugins.** The goal is for anyone to be able to write plugins in **Lua** and use them in the game, with Malice Menu as the central place to post and find mods. That means a Lua runtime in the menu, a documented API for the menu, the screen, the controller and the game, and a plugins folder on the console. Existing GTA VI Lua plugins should run too where that is possible. None of this works yet.

## Layout

```
MaliceMenu/src/        the menu: finder.c (search, favorites, hotkeys), offsets.h (every game address), tables/ (lists)
MaliceLoader/source/   the loader; built with AUTO_START it becomes MaliceAutoLoader
menu-layout/           which rows are on which page, one file per category
tools/build_pages.py   turns menu-layout/ into MaliceMenu/src/tables/menu_pages.c
tools/build_icons.py   draws the main-menu icons into MaliceMenu/src/tables/icons.c
```

## Building

Needs [ps5-payload-sdk](https://github.com/ps5-payload-dev/sdk), built from source, in a folder without spaces.

```sh
export PS5_PAYLOAD_SDK=/path/to/ps5-payload-sdk
make -C MaliceMenu CLANG=$PS5_PAYLOAD_SDK/bin/clang LD=$PS5_PAYLOAD_SDK/bin/ld.lld
make -C MaliceLoader          # embeds MaliceMenu/MaliceMenu.elf
```

## Credits

- **[OpenLeonidaLoader](https://github.com/bizkut/OpenLeonidaLoader)** (bizkut): the open-source loader and menu code this started from.
- **[Kerosene](https://github.com/ACDevkit/Kerosene)** (MIT, ACDevkit): many features and tables, see `THIRD-PARTY.txt`.
- **[Leonida Enhanced Edition](https://github.com/lowbit/leonida-enhanced-edition)** (lowbit): showed which places in the game matter for the picture, gore and movement options and for skipping the intro logos.
- **[VI-Patch](https://github.com/ZiZc3/VI-Patch)**: the No clothing and lens/screen patches.
- **VICE**: the look of the header, including the palm trees.
- Music decoders: [dr_libs](https://github.com/mackron/dr_libs) (David Reid) and [stb_vorbis](https://github.com/nothings/stb) (Sean Barrett), public domain.
- Tools: [ps5-payload-sdk](https://github.com/ps5-payload-dev/sdk), ps5debug-NG (OSR, Pharaoh2k), ps5debug (Ctn, SiSTRo).

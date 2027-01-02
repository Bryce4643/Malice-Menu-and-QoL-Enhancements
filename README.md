# Malice Menu and QoL Enhancements

A mod menu for GTA VI on PS5, with your own music on the radio wheel, Lua plugins and quality of life additions the game does not have.

Since v1.0 it is built on **Leonida Menu 0.8**, whose original author agreed to its source being published and passed it on to be continued. Created by Bryce4643. See [Credits](#credits).

> **Send `MaliceMenu.elf` only while GTA VI is closed.** Send it, then start the game. Never send it while the game is running.

For **PPSA01547 01.003.001**. Tested with a backup copy on firmware 14.23.

**Store copies:** Malice Radio and plugins do not work on a store copy for now. The rest of v1.0 has not been tried on one.

**[Watch the video on YouTube](https://youtu.be/9EPsmotNT7U)** (shows an earlier version) | **[Join the Discord](https://discord.gg/GEMCGYfYpS)**

![The opening animation](screenshots/opening.gif)

![The main menu](screenshots/main-menu.jpg)
<sub>Main menu picture from just before v1.0: Quality of Life and Malice Radio now sit below Animations Menu, and plugins moved into Plugin Loader Menu.</sub>

<table>
<tr><td valign="top"><img src="screenshots/self.jpg" alt="Self Menu"></td><td valign="top"><img src="screenshots/weapons.jpg" alt="Weapon Menu"></td><td valign="top"><img src="screenshots/world.jpg" alt="World Menu"></td></tr>
<tr><td valign="top"><img src="screenshots/wanted.jpg" alt="Wanted Level Menu"></td><td valign="top"><img src="screenshots/misc.jpg" alt="Misc Menu"></td><td valign="top"><img src="screenshots/missions.jpg" alt="Missions"></td></tr>
</table>

## Using it

1. Have a homebrew ELF loader running on port 9021 and **ps5debug-NG** on port 744 ([1.3.5](https://github.com/Pharaoh2k/ps5debug-NG/releases/tag/1.3.5) is what I use).
2. With **GTA VI closed**, send `MaliceMenu.elf`. It is one file: it starts the menu, the radio and the plugin system.
3. Start the game and load into the world. Wait for the menu's message, then "Malice Radio ready".
4. Open the menu with **R3 + D-pad right**. In the menu: **R3** searches, **Triangle** adds a row to Favorites, **Square** gives a row a hotkey.

Send it again, with the game closed, the next time you start the game.

**Coming from v0.9:** restart the PS5 first, or stop the old auto loader, so the two do not run together. The menu now keeps its settings in `/data/leonida`, so settings, favorites and hotkeys start fresh. Your songs and plugins in `/data/malice` stay.

## What it adds to Leonida Menu 0.8

- **Malice Radio:** your own music on the radio wheel. See [below](#malice-radio).
- **Lua plugins,** under **Plugin Loader Menu > Lua/Luau Plugins Menu**. See the [plugin guide](MalicePlugins/sdk/README.md) and [Malice PD](https://github.com/Bryce4643/Malice-PD).
- **Favorites** at the top of the menu, and hotkeys from any row.
- **Quality of Life** page: hold the touchpad for the map, first person on the touchpad, keep the engine on, auto-drive, hide the HUD or show it only in vehicles, auto holster, auto lock, auto indicators, auto clear waypoint, radio off by default, remember my station, skip intro logos, and more.
- A new look with a moving header and an opening animation.

**Not in v1.0:** keyboard and mouse, which v0.9 had. Use [v0.9](https://github.com/Bryce4643/Malice-Menu-and-QoL-Enhancements/releases/tag/v0.9) if you need it.

**Online parts of 0.8:** the menu still contains the original menu's online features and web browser, which can reach servers outside your console. They are not tested here.

## Malice Radio

Your own music as a station on the game's radio wheel.

![Malice Radio on the radio wheel](screenshots/radio-wheel.jpg)

**Add your music**

1. Connect to the PS5 with an FTP program and create the folder `/data/malice/radio`.
2. Copy your songs into it. MP3, FLAC, OGG and WAV work, up to 2000 songs.
3. For playlists, make folders inside it, for example `/data/malice/radio/Rock`. Every folder with songs in it is one playlist, named after the folder, up to 32. "All Music" plays everything.
4. In the menu, open **Malice Radio** and switch on **Malice Radio station**.

No music comes with the menu.

**Listen to it**

Get into a vehicle, open the radio wheel and pick **Malice Radio**. While the wheel is open:

| Button | Does |
|---|---|
| L2 / R2 | Previous / next song |
| L3 | Next playlist |

**In the menu**

- **Next song, Previous song, Next playlist:** the same as on the wheel.
- **Adverts** and **Weazel News between songs:** the game's own, each with its own switch. **Songs between breaks** sets how often they come, and there is a button to play one right away.
- **Shuffle:** plays the songs in a random order.
- **Same volume for all songs:** brings quiet and loud songs to the same loudness.
- **Radio volume:** only for this station.

## Plugins

1. Copy a `.lua` file, or a plugin's whole folder, to `/data/malice/plugins/`.
2. Open **Plugin Loader Menu > Lua/Luau Plugins Menu**, switch plugins on, then switch the one you want on.

All plugins together have about 6.9 MB, and one may use up to about 5 MB.

## Make your own mod

- **Start here:** the [plugin SDK](MalicePlugins/sdk/README.md). Download it as `MaliceSDK.zip` from the [releases](https://github.com/Bryce4643/Malice-Menu-and-QoL-Enhancements/releases/latest).
- **A big example:** [Malice PD](https://github.com/Bryce4643/Malice-PD), a police job.
- **Your mod needs a change to the menu or loader?** Please don't share a modified one. Open a pull request: see [CONTRIBUTING.md](CONTRIBUTING.md).

## Layout

```
source/               Leonida Menu 0.8's source (its own readme and licences inside)
port/                 what turns it into Malice Menu: patches, our rows, the radio, the plugin bridge, build.sh
MalicePlugins/        the plugin system: Lua, the plugin guide and examples (sdk/)
MaliceMenu/, MaliceLoader/   the earlier menu (up to v0.9); the radio and plugin module is built from parts of it
MaliceCheck/          check tool made for v0.9
```

## Building

On Windows with Git Bash, Python 3 and WSL.

1. Put LLVM 23.1.6 for Windows into `source/toolchain/llvm/` (see [source/README.md](source/README.md)).
2. In WSL, build [ps5-payload-sdk](https://github.com/ps5-payload-dev/sdk) from source. It is looked for in `$HOME/ps5-sdk/ps5-payload-sdk`; set `PS5_PAYLOAD_SDK_WSL` for another place.
3. Run `bash port/build.sh`. The result is `port/out/MaliceMenu.elf`.

## License

Malice Menu is free software under the [GNU General Public License v3](LICENSE): use it, change it and share it, as long as you share the source of your version under the same license. Parts by others keep their own licenses, and two have none; [THIRD-PARTY.txt](THIRD-PARTY.txt) and [source/LICENCE.md](source/LICENCE.md) list them.

## Credits

- **Leonida Menu 0.8** (GPL-3): the menu v1.0 is built on, with its original author's permission.
- **Mr Dafoe** font (SIL Open Font License): the logo in the header.
- **[OpenLeonidaLoader](https://github.com/bizkut/OpenLeonidaLoader)** (bizkut): the open-source loader and menu code this started from.
- **[Kerosene](https://github.com/ACDevkit/Kerosene)** (MIT, ACDevkit): many features and tables, see `THIRD-PARTY.txt`.
- **[Leonida Enhanced Edition](https://github.com/lowbit/leonida-enhanced-edition)** (lowbit): showed which places in the game matter for the picture, gore and movement options and for skipping the intro logos.
- **[VI-Patch](https://github.com/ZiZc3/VI-Patch)**: the No clothing and lens/screen patches.
- **VICE**: the look of the header, including the palm trees.
- Music decoders: [dr_libs](https://github.com/mackron/dr_libs) (David Reid) and [stb_vorbis](https://github.com/nothings/stb) (Sean Barrett), public domain.
- Tools: [ps5-payload-sdk](https://github.com/ps5-payload-dev/sdk), ps5debug-NG (OSR, Pharaoh2k), ps5debug (Ctn, SiSTRo).

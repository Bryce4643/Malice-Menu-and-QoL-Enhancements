# Malice Menu and QoL Enhancements

A mod menu for GTA VI on PS5, with quality of life additions the game does not have: replay story missions, open the map by holding the touchpad, first person in the camera cycle, and your own music on the radio wheel.

For **PPSA01547 01.003.001**. Tested with a backup copy on firmware 14.23 and with a store copy on firmware 14.42.

Created by Bryce4643. See [Credits](#credits) for the projects it uses.

**[Watch the video on YouTube](https://youtu.be/9EPsmotNT7U)** | **[Join the Discord](https://discord.gg/GEMCGYfYpS)**

[![Watch the video on YouTube](screenshots/video.jpg)](https://youtu.be/9EPsmotNT7U)

![The main menu](screenshots/main-menu.jpg)

<table>
<tr><td><img src="screenshots/self.jpg" alt="Self"><br>Self</td><td><img src="screenshots/hotkey.jpg" alt="Setting a hotkey"><br>Setting a hotkey</td></tr>
<tr><td><img src="screenshots/vehicles.jpg" alt="Vehicle spawner"><br>Vehicle spawner</td><td><img src="screenshots/models.jpg" alt="Model changer"><br>Model changer</td></tr>
<tr><td><img src="screenshots/appearance.jpg" alt="Appearance"><br>Appearance</td><td><img src="screenshots/teleport.jpg" alt="Teleport"><br>Teleport</td></tr>
<tr><td><img src="screenshots/quality-of-life.jpg" alt="Quality of Life"><br>Quality of Life</td><td><img src="screenshots/opening.jpg" alt="The opening animation"><br>The opening animation</td></tr>
</table>

## Quality of life

The first three can be switched on and off in the menu under **Quality of Life**.

- **Mission replay.** The game's own Story Recap (pause menu > Progress > Story Recap) only shows the missions. With this on, press **X** on a mission to play it again.
  - You are taken to the mission's marker. When the mission is over, or you quit it, the menu puts your story progress back and returns you to where you were within a few seconds. After you fail it takes longer, so you can use the game's own retry.
  - Locked doors near the marker are opened when you arrive, for places the story has closed since. Big ones like hangar doors stay open during the mission. All of them are locked again afterwards.
  - You may be asked to switch to Jason or Lucia first. The few missions the game starts by itself can't be replayed, and only missions you have finished are offered.
  - Save before a replay. Money and items a mission gives you are not taken back.

  <img src="screenshots/story-recap.jpg" alt="Story Recap on the Progress page of the pause menu" width="560">
- **Hold the touchpad for the map.** A ring fills while you hold it, then the map opens directly. A short press does what it always did.

  <img src="screenshots/touchpad-map.jpg" alt="The ring filling while the touchpad is held" width="560">
- **First person with the touchpad.** First person is one more step of the game's camera cycle, on foot and in vehicles, when the touchpad is set to camera in the game's settings.

  <img src="screenshots/first-person.jpg" alt="First person" width="560">
- **Malice Radio.** Your own music as a station on the game's radio wheel, with playlists and, if you like, the game's adverts and Weazel News between songs. See [Malice Radio](#malice-radio).
- **Skip the intro logos** when the game starts (Settings, auto loader only).
- **Open locked doors near you** (Teleport), and close them again.
- **Search, favorites and hotkeys** for the whole menu.

## Requirements

- PS5 with a homebrew ELF loader, and **ps5debug(-NG) running on port 744**: the loader uses it to write into the game.
- GTA VI **PPSA01547 01.003.001**. Every game address is for this version only; other versions will crash.
- This PS5 Debug is what I use: [ps5debug-NG 1.3.5](https://github.com/Pharaoh2k/ps5debug-NG/releases/tag/1.3.5). May work with others, may not. With a store copy on firmware 14.xx use 1.3.5 or newer: its notes say older ones can reboot the console.

## Store copies and backup copies

The same file works for both; it finds out by itself which one is running.

On firmware 14.xx the PS5 locks the code of games from the store: it runs, but nothing can read or change it. The menu loads without touching it, and only these options, which have to change the code, are greyed out:

- **Camera:** FOV (third and first person), no camera shake
- **Picture:** no vignette, dark edges, lens flare, bloom, depth of field, motion blur, heat haze or yellow tint
- **Gore:** dead bodies lose limbs, dismemberment chance, explosions tear limbs off
- **Movement:** prone, smooth steering
- **Malice Radio**
- **Quality of life:** friendly fire, replaying a mission with X in the Story Recap
- **Skip intro logos**

In first person the crosshair can be missing when you fire from the hip. Backup copies have everything.

**The menu does not load?** Get into the game world, send `MaliceCheck.elf` and wait for its message. It only reads, and writes what it finds to `/data/malice_check.log`. Post that file and `/data/malice_loader.log` on the Discord.

## Using it

- Load into the game world, then send `MaliceLoader/MaliceLoader.elf` to the ELF loader. Sending a newer build replaces the running menu without restarting the game.
- Or send `MaliceLoader/MaliceAutoLoader.elf` **before** starting the game, **only while GTA VI is closed**: it waits for GTA VI and loads the menu as soon as you are in the world. It stays active, so the menu comes back every time you start the game, until the console is switched off. With **Settings > Skip intro logos** on, it also skips the Rockstar logo movie.
- Open and close the menu with **L3 + Square**. In the menu: **R3** searches, **Triangle** adds a row to Favorites, **Square** gives an on/off row a hotkey.
- Settings, favorites, hotkeys and saved vehicles are kept in `/data/malice`. The log is `/data/malice_loader.log`; its last line is "menu installed: L3 + Square".

## Malice Radio

Your own music as a station on the game's radio wheel.

![Malice Radio on the radio wheel](screenshots/radio-wheel.jpg)

**Add your music**

1. Connect to the PS5 with an FTP program and create the folder `/data/malice/radio`.
2. Copy your songs into it. MP3, FLAC, OGG and WAV work, up to 2000 songs.
3. For playlists, make folders inside it, for example `/data/malice/radio/Rock`. Every folder with songs in it is one playlist, named after the folder, up to 32. "All Music" plays everything.
4. In the menu, open **Malice Radio** and switch on **Radio station**.

No music comes with the menu.

**Listen to it**

Get into a vehicle, open the radio wheel and pick **Malice Radio**. While the wheel is open:

| Button | Does |
|---|---|
| L2 / R2 | Previous / next song |
| L3 | Next playlist |

**In the menu**

<img src="screenshots/radio-menu.jpg" alt="The Malice Radio page of the menu" width="320">

- **Next song, Previous song, Next playlist:** the same as on the wheel.
- **Adverts** and **Weazel News between songs:** the game's own, each with its own switch. **Songs between breaks** sets how often they come, and there is a button to play one right away.
- **Shuffle:** plays the songs in a random order.
- **Same volume for all songs:** brings quiet and loud songs to the same loudness.
- **Radio volume:** only for this station.

## Plans

- **Plugins.** The goal is for anyone to be able to write plugins in **Lua** and use them in the game, with Malice Menu as the central place to post and find mods. It is part of the menu since v0.8 and much bigger in v0.9 (plugin system 0.11): see the [plugin guide](MalicePlugins/sdk/README.md) and its examples, a partner who follows you and a police job. Existing GTA VI Lua plugins should run later too, where that is possible.

## Make your own mod

- **Start here:** the [plugin SDK](MalicePlugins/sdk/README.md) has a guide, templates, examples and help for your editor. Download it as `MaliceSDK.zip` from the [releases](https://github.com/Bryce4643/Malice-Menu-and-QoL-Enhancements/releases/latest).
- **A big example:** [Malice PD](https://github.com/Bryce4643/Malice-PD), a police job.
- **Your mod needs a change to the auto loader?** Please don't share a modified one. Open a pull request here, so it can be in the next release for everybody: see [CONTRIBUTING.md](CONTRIBUTING.md).

## Layout

```
MaliceMenu/src/        the menu: finder.c (search, favorites, hotkeys), offsets.h (every game address), tables/ (lists)
MalicePlugins/         the plugin system: Lua, the plugin guide and examples (sdk/)
MaliceLoader/source/   the loader; built with AUTO_START it becomes MaliceAutoLoader
MaliceCheck/source/    the check tool for consoles where the menu does not load
menu-layout/           which rows are on which page, one file per category
tools/build_pages.py   turns menu-layout/ into MaliceMenu/src/tables/menu_pages.c
tools/build_icons.py   draws the main-menu icons into MaliceMenu/src/tables/icons.c
```

## Building

Needs [ps5-payload-sdk](https://github.com/ps5-payload-dev/sdk), built from source, in a folder without spaces.

```sh
export PS5_PAYLOAD_SDK=/path/to/ps5-payload-sdk
make -C MalicePlugins CLANG=$PS5_PAYLOAD_SDK/bin/clang LD=$PS5_PAYLOAD_SDK/bin/ld.lld
make -C MaliceMenu CLANG=$PS5_PAYLOAD_SDK/bin/clang LD=$PS5_PAYLOAD_SDK/bin/ld.lld
make -C MaliceLoader          # embeds MaliceMenu/MaliceMenu.elf
```

## License

Malice Menu is free software under the [GNU General Public License v3](LICENSE): use it, change it and share it, as long as you share the source of your version under the same license. Parts by others keep their own licenses, and two have none; [THIRD-PARTY.txt](THIRD-PARTY.txt) lists them.

## Credits

- **[OpenLeonidaLoader](https://github.com/bizkut/OpenLeonidaLoader)** (bizkut): the open-source loader and menu code this started from.
- **[Kerosene](https://github.com/ACDevkit/Kerosene)** (MIT, ACDevkit): many features and tables, see `THIRD-PARTY.txt`.
- **[Leonida Enhanced Edition](https://github.com/lowbit/leonida-enhanced-edition)** (lowbit): showed which places in the game matter for the picture, gore and movement options and for skipping the intro logos.
- **[VI-Patch](https://github.com/ZiZc3/VI-Patch)**: the No clothing and lens/screen patches.
- **VICE**: the look of the header, including the palm trees.
- Music decoders: [dr_libs](https://github.com/mackron/dr_libs) (David Reid) and [stb_vorbis](https://github.com/nothings/stb) (Sean Barrett), public domain.
- Tools: [ps5-payload-sdk](https://github.com/ps5-payload-dev/sdk), ps5debug-NG (OSR, Pharaoh2k), ps5debug (Ctn, SiSTRo).

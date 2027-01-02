# All source files

## The menu (runs inside the game)

| File | What it is for | Functions |
|---|---|---|
| [animations.c](../src/menu/animations.c) | Poses, emote frames, walk styles and game animation clips: hooking the skeleton and cloth, posing bones and starting animations on peds. | 111 |
| [bank_and_items.c](../src/menu/bank_and_items.c) | Bank box limits, moving money between boxes and submitting the transactions. | 9 |
| [bodyguards.c](../src/menu/bodyguards.c) | Spawning, arming and commanding the bodyguards and the convoy of cars that follows the player. | 32 |
| [camera.c](../src/menu/camera.c) | The custom and free camera: reading the game camera, smoothing and publishing camera overrides. | 31 |
| [drone.c](../src/menu/drone.c) | Flying the drone: controls, motor and stick physics, and the trick score. | 16 |
| [emotes.c](../src/menu/emotes.c) | Loading the emote clips, playing them on peds and drawing the emote wheel. | 29 |
| [esp.c](../src/menu/esp.c) | The ESP overlay: collecting targets, drawing skeletons and labels, and outlining entities in color. | 13 |
| [faces.c](../src/menu/faces.c) | Blending face poses onto the face controls and correcting skin tone and head values. | 13 |
| [files.c](../src/menu/files.c) | Reading and writing files, the game's data tables, and favorites and garage file requests. | 19 |
| [first_person.c](../src/menu/first_person.c) | The first person and follow cameras: setting them up, updating them and their motion effects. | 21 |
| [fitness.c](../src/menu/fitness.c) | Character fitness levels and stat values. | 9 |
| [flash_ui.c](../src/menu/flash_ui.c) | Drawing through the game's Flash interface: movie calls, objects, text fields, shapes and the draw cache. | 107 |
| [game_objects.c](../src/menu/game_objects.c) | Reaching game entities: handles, pools, positions, bones, models, components and raycasts. | 174 |
| [helper_requests.c](../src/menu/helper_requests.c) | Requests to the loader and the status blocks it shares with the menu. | 11 |
| [hud.c](../src/menu/hud.c) | The custom HUD: speedometers, gauges, drone display, status bars and their shapes. | 51 |
| [input.c](../src/menu/input.c) | Controller, stick, motion, mouse and hotkey input, and keeping it from the game while the menu is used. | 46 |
| [integrity.c](../src/menu/integrity.c) | Checking the menu's own integrity: seals, SHA-256, protected strings and game state checks. | 19 |
| [inventory.c](../src/menu/inventory.c) | The player's and peds' inventories and the item data behind them. | 15 |
| [language.c](../src/menu/language.c) | Loading the language, translating texts and looking up names. | 6 |
| [layout.c](../src/menu/layout.c) | The menu's size and placement: rows, panels, page kinds and screen scaling. | 43 |
| [log.c](../src/menu/log.c) | Writing the menu's log file. | 8 |
| [main_loop.c](../src/menu/main_loop.c) | The menu's start and the hooks that run it every frame. | 8 |
| [math.c](../src/menu/math.c) | Numbers, vectors, quaternions, matrices, angles, distances, easing and noise. | 170 |
| [memory.c](../src/menu/memory.c) | Copying memory, checking pointers before reading, bit operations and shared blocks. | 31 |
| [menu_draw.c](../src/menu/menu_draw.c) | Drawing the menu: the frame, the option rows, highlight, values, button hints and basic shapes. | 150 |
| [menu_effects.c](../src/menu/menu_effects.c) | Visual effects: menu backdrop animation, particles, beams, glows, trails and game effects. | 100 |
| [menu_header.c](../src/menu/menu_header.c) | The menu's header: title, theme artwork, header pictures and theme videos. | 39 |
| [menu_navigation.c](../src/menu/menu_navigation.c) | Moving through the menu: selection, scrolling, tabs, page history, favorites and hotkeys. | 31 |
| [menu_options.c](../src/menu/menu_options.c) | What options do and show when used: activating, changing values and their states. | 30 |
| [menu_pages.c](../src/menu/menu_pages.c) | Building the menu's pages: rows, counts, lists of entries and item names. | 46 |
| [menu_search.c](../src/menu/menu_search.c) | Searching all of the menu's options and jumping to a result. | 11 |
| [menu_widgets.c](../src/menu/menu_widgets.c) | Extra menu parts: colour picker, wrapped text views, lists and side panels. | 38 |
| [missions.c](../src/menu/missions.c) | Extra jobs and their messages, vault doors and the mission menu pages. | 35 |
| [movement.c](../src/menu/movement.c) | Movement features: the slow motion dive, super jump, speed, dodging and launching. | 37 |
| [natives.c](../src/menu/natives.c) | Calling the game's native functions with their arguments and results. | 82 |
| [notifications.c](../src/menu/notifications.c) | Messages shown to the player and interface sounds. | 11 |
| [online_combat.c](../src/menu/online_combat.c) | Online fights: sending and replaying shots, hits, projectiles and vehicle impacts. | 87 |
| [online_look.c](../src/menu/online_look.c) | Applying another player's outfit, overlays and fighting style in an online session. | 21 |
| [online_players.c](../src/menu/online_players.c) | The other players online: their pose data, motion, bodies, outfits and tasks. | 159 |
| [online_session.c](../src/menu/online_session.c) | The online session itself: messages, synced objects and entity copies, and the session screen. | 200 |
| [online_vehicles.c](../src/menu/online_vehicles.c) | Keeping vehicles in step online: copies, state packets, driving, damage and mods. | 141 |
| [outfit_files.c](../src/menu/outfit_files.c) | Outfit packs and saved presets, and loading the assets they need. | 26 |
| [outfits.c](../src/menu/outfits.c) | Changing the player model and dressing peds: previews, applying, copying and removing clothing. | 122 |
| [peds.c](../src/menu/peds.c) | Options for peds: zombies, spawning, nearby peds, possessing and ped states. | 104 |
| [phone_browser.c](../src/menu/phone_browser.c) | The menu's pages inside the in-game phone browser. | 16 |
| [pictures.c](../src/menu/pictures.c) | Pictures and textures: loading, decoding, preview images, software drawing of bitmaps and text. | 91 |
| [player.c](../src/menu/player.c) | Options for the player: character swapping, size, wanted level, protection and wounds. | 68 |
| [plugins.c](../src/menu/plugins.c) | Third-party mod pages and the Lua HUD layer. | 10 |
| [portals.c](../src/menu/portals.c) | The portal gun: placing portals, rendering the view through them and teleporting through. | 71 |
| [radio.c](../src/menu/radio.c) | Radio stations, their tracks and names, custom stations and menu audio. | 48 |
| [relationships.c](../src/menu/relationships.c) | Relationship levels and intimacy routes. | 2 |
| [rewind.c](../src/menu/rewind.c) | Time rewind: recording entities, peds and vehicle damage and playing the history backwards. | 120 |
| [runtime.c](../src/menu/runtime.c) | General helpers: time and frames, hashing, small lists and records. | 60 |
| [settings.c](../src/menu/settings.c) | Loading, saving and reading the menu's settings. | 6 |
| [sky.c](../src/menu/sky.c) | The sky switch flight: its stages, orbit, sprites and sound. | 22 |
| [spooner.c](../src/menu/spooner.c) | The object spooner: spawning, selecting, moving, attaching, undoing and saving maps. | 146 |
| [teleport.c](../src/menu/teleport.c) | Teleporting the player and vehicles: destinations, scene loading and moving. | 27 |
| [television.c](../src/menu/television.c) | The in-game television: taking it over, the media screen and its audio. | 24 |
| [text.c](../src/menu/text.c) | Formatting, appending, comparing and converting text. | 55 |
| [themes.c](../src/menu/themes.c) | Menu themes: loading, saving, choosing and applying them and their colors. | 67 |
| [time_effects.c](../src/menu/time_effects.c) | The game clock, day length and slow motion. | 7 |
| [vehicle_paint.c](../src/menu/vehicle_paint.c) | Vehicle looks: parts and liveries, paint recipes, number plates and glow lights. | 54 |
| [vehicle_spawn.c](../src/menu/vehicle_spawn.c) | Spawning vehicles: previews, streaming, spawn history and saved garage cars. | 57 |
| [vehicles.c](../src/menu/vehicles.c) | Options for the current and nearby vehicles: seats, handling, resizing, mods and damage. | 216 |
| [weapons.c](../src/menu/weapons.c) | Weapons: giving them, aiming, explosions, weapon mods, thrown weapons and gun effects. | 87 |
| [weather.c](../src/menu/weather.c) | Weather, clouds, rain, the tornado and world options. | 25 |
| [world_map.c](../src/menu/world_map.c) | Blips and the waypoint, maps and interiors, the GPS route and the minimap. | 65 |

## The loader (runs beside the game)

| File | What it is for | Functions |
|---|---|---|
| [airplay_or_streams.c](../src/loader/airplay_or_streams.c) | Makes the console an AirPlay speaker: announces it on the network, serves the sender, and receives and decrypts its audio. | 44 |
| [audio_decode.c](../src/loader/audio_decode.c) | Plays music folders: opens songs of each format, decodes Apple Lossless, and reads titles and covers. | 19 |
| [audio_output.c](../src/loader/audio_output.c) | Resamples sound and writes it into the audio rings of the menu and the game, including the AirPlay output. | 10 |
| [css.c](../src/loader/css.c) | Reads CSS colors of web pages and drops ones too dark to read. | 2 |
| [files.c](../src/loader/files.c) | Creates the data folders, reads and writes files safely, keeps attempt counters and lists music folders. | 23 |
| [flac.c](../src/loader/flac.c) | The dr_flac library (FLAC decoding), plus reading the cover picture of a FLAC file. | 30 |
| [game_process.c](../src/loader/game_process.c) | Finds the running game, talks to ps5debug and reads, writes and protects the memory of the game. | 47 |
| [goodloader.c](../src/loader/goodloader.c) | Stops GoodLoader and lists PC mods and switches them on or off. | 10 |
| [helper_requests.c](../src/loader/helper_requests.c) | Serves the mailboxes through which the menu asks the loader for files, saves, logs and music data. | 18 |
| [hooks.c](../src/loader/hooks.c) | Places the hooks and code patches in the game, calls game functions once and applies the VI-Patches. | 32 |
| [html.c](../src/loader/html.c) | Turns a downloaded HTML page into plain styled text with links and pictures. | 16 |
| [http.c](../src/loader/http.c) | Downloads over HTTP and HTTPS with redirects and certificate checks. | 17 |
| [integrity.c](../src/loader/integrity.c) | Hashes and Ed25519 signature checks, the seal of the carried menu and the AirPlay crypto self test. | 27 |
| [json.c](../src/loader/json.c) | Small JSON reader for settings, song information and plugin data. | 13 |
| [kernel_access.c](../src/loader/kernel_access.c) | Kernel read and write: processes, modules, rights, page protection and direct memory access. | 32 |
| [language.c](../src/loader/language.c) | Loads language.json and hands the translations to the menu. | 2 |
| [library_loader.c](../src/loader/library_loader.c) | The own runtime linker of the payload: loads ELF files and system modules and looks up their symbols. | 36 |
| [log.c](../src/loader/log.c) | Writes the kernel log and the log files of the loader, menu, television and AirPlay. | 19 |
| [login.c](../src/loader/login.c) | Discord login with QR code and the download of profile pictures. | 14 |
| [lua_plugins.c](../src/loader/lua_plugins.c) | Notices when a third party PC mod closed the game and then holds back saved settings. | 2 |
| [luau_plugins.c](../src/loader/luau_plugins.c) | Runs Luau script plugins on their own thread, with time and memory limits and saved values. | 27 |
| [maps.c](../src/loader/maps.c) | Loads, checks and saves spooner maps and vehicles as XML files. | 30 |
| [menu_delivery.c](../src/loader/menu_delivery.c) | Prepares the carried menu image and the memory of the game for it, and undoes the changes on failure. | 22 |
| [mp3.c](../src/loader/mp3.c) | The dr_mp3 library and the libmad library (both MP3 decoding). | 46 |
| [notifications.c](../src/loader/notifications.c) | Shows a console notification and writes it to the log. | 2 |
| [online_client.c](../src/loader/online_client.c) | The online session: connection, state, menu pages and the data shared with the menu in the game. | 102 |
| [online_crypto.c](../src/loader/online_crypto.c) | Encryption of the online traffic (X25519, ChaCha20-Poly1305), SHA-1 and the BearSSL library for TLS. | 272 |
| [online_protocol.c](../src/loader/online_protocol.c) | Builds, sends and reads the packets of the online and realtime sessions. | 45 |
| [outfits.c](../src/loader/outfits.c) | Reads, writes and checks the saved outfits. | 4 |
| [page_draw.c](../src/loader/page_draw.c) | Lays out web pages as styled text and packs them for the menu. | 10 |
| [pictures.c](../src/loader/pictures.c) | Header pictures, GIF animations, resizing, song covers and icons, and a small JPEG decoder. | 42 |
| [plugin_api.c](../src/loader/plugin_api.c) | The functions that Luau plugin scripts can call. | 34 |
| [png.c](../src/loader/png.c) | The libpng library (PNG pictures). | 178 |
| [qr_code.c](../src/loader/qr_code.c) | The qrcodegen library (QR codes). | 16 |
| [runtime.c](../src/loader/runtime.c) | Basic helpers of the payload: symbol names, strings, time, memory thunks and small object routines. | 46 |
| [settings.c](../src/loader/settings.c) | Reads and saves config.json, the theme, online privacy and VI-Patch settings, with a crash guard. | 18 |
| [startup.c](../src/loader/startup.c) | Entry point of the loader: sets up the runtime and runs the main routine that brings the menu into the game. | 8 |
| [syscalls.c](../src/loader/syscalls.c) | Direct system calls and the system call stubs of the C library. | 130 |
| [teleports.c](../src/loader/teleports.c) | Saves, loads and lists teleport locations in XML files. | 10 |
| [television.c](../src/loader/television.c) | Plays TV channels and movie files: playlists, HLS downloads, stream threads and resume positions. | 50 |
| [vehicles.c](../src/loader/vehicles.c) | Saves vehicle handling files. | 2 |
| [versions.c](../src/loader/versions.c) | Reads firmware, menu and game versions and checks that the game build is the supported one. | 11 |
| [video_decode.c](../src/loader/video_decode.c) | Decodes video and sound with FFmpeg and hands the frames on to the menu. | 27 |
| [vorbis.c](../src/loader/vorbis.c) | The stb_vorbis library (Ogg Vorbis decoding). | 51 |
| [wav.c](../src/loader/wav.c) | The dr_wav library (WAV decoding). | 29 |
| [web_browser.c](../src/loader/web_browser.c) | The web browser of the menu: fetches pages and receives pictures from a web render server. | 23 |
| [xml.c](../src/loader/xml.c) | Reads and writes the XML of saved files and cleans the names in them. | 22 |
| [zlib.c](../src/loader/zlib.c) | The zlib library (decompression and checksums) and the gzip unpacking of downloads. | 15 |

## GoodLoader (puts the mod host into the game)

| File | What it is for | Functions |
|---|---|---|
| `cxx_runtime` | The C++ runtime of the SDK. | 1232 |
| [files_and_settings.c](../src/goodloader/files_and_settings.c) | Reads and writes files, folders and the settings. | 13 |
| [game_files.c](../src/goodloader/game_files.c) | Hands the files of mods to the game when it asks for its own. | 14 |
| [messages.c](../src/goodloader/messages.c) | The log, the notices on the screen and the state file. | 12 |
| [model_converter.c](../src/goodloader/model_converter.c) | Turns models and textures made for the PC into what the PS5 wants. | 28 |
| [mods.c](../src/goodloader/mods.c) | Finds the mods, knows their names, switches them on and off. | 34 |
| [preparing_mods.c](../src/goodloader/preparing_mods.c) | Prepares mods before the game starts and keeps what was prepared. | 22 |
| `sdk_startup` | Start code of the PS5 payload SDK. | 160 |
| [start_in_game.c](../src/goodloader/start_in_game.c) | Finds the game, puts the mod host into it and watches over it. | 61 |
| `stb_image` | stb_image by Sean Barrett: reads pictures. | 28 |
| `system_calls` | Calls into the system, one small function each (PS5 payload SDK). | 472 |

## The mod host of GoodLoader (inside of the game, runs mods made for the PC)

| File | What it is for | Functions |
|---|---|---|
| [archives.c](../src/modhost/archives.c) | Archives with files of mods. | 24 |
| [c_runtime.c](../src/modhost/c_runtime.c) | The C runtime of Windows: printf, files, text and numbers. | 918 |
| [camera.c](../src/modhost/camera.c) | The camera, for the mods. | 12 |
| [cpp_exceptions.c](../src/modhost/cpp_exceptions.c) | C++ exceptions of Windows programs. | 131 |
| [fonts.c](../src/modhost/fonts.c) | The fonts of the overlay and of the game. | 197 |
| [game_names.c](../src/modhost/game_names.c) | Names of models, weapons and items. | 19 |
| [game_objects.c](../src/modhost/game_objects.c) | Peds, vehicles and objects of the game, for the mods. | 178 |
| [hooks.c](../src/modhost/hooks.c) | Changes in the code of the game that let the host take part. | 137 |
| [host_start.c](../src/modhost/host_start.c) | Starts the mod host inside of the game and calls it with every picture. | 29 |
| [input.c](../src/modhost/input.c) | Controller and keyboard for the mods. | 159 |
| [json.c](../src/modhost/json.c) | Reading of JSON. | 2 |
| [log.c](../src/modhost/log.c) | Writes the log of the mod host. | 36 |
| [loose_files.c](../src/modhost/loose_files.c) | Files of mods in place of files of the game. | 59 |
| [math.c](../src/modhost/math.c) | Mathematics: sine, roots, powers, vectors. | 301 |
| [memory.c](../src/modhost/memory.c) | Memory for the host and the mods. | 48 |
| [mod_menu.c](../src/modhost/mod_menu.c) | The menu with the settings of the mods. | 123 |
| [mp3.c](../src/modhost/mp3.c) | Decoding of MP3 (minimp3, CC0). | 9 |
| [natives.c](../src/modhost/natives.c) | Calling the script functions of the game. | 142 |
| [overlay.c](../src/modhost/overlay.c) | What is drawn over the game: text, boxes, pictures, windows. | 296 |
| [pe_loader.c](../src/modhost/pe_loader.c) | Loads Windows files (.asi, .dll): sections, relocations, imports. | 111 |
| [peds.c](../src/modhost/peds.c) | People for the mods: making, moving, clothes, bones. | 109 |
| [phone.c](../src/modhost/phone.c) | Phone calls and messages that mods add. | 8 |
| [radio_and_sound.c](../src/modhost/radio_and_sound.c) | Radio, sounds and XAudio2 for the mods. | 173 |
| [runtime.c](../src/modhost/runtime.c) | Small helpers that everything uses. | 224 |
| [saves.c](../src/modhost/saves.c) | Saves of the game, kept safe while mods are on. | 13 |
| [script_threads.c](../src/modhost/script_threads.c) | Scripts of the mods as threads of the game's scripts. | 151 |
| [scripthook.c](../src/modhost/scripthook.c) | The interface of ScriptHook VI. | 24 |
| [sdl.c](../src/modhost/sdl.c) | SDL, as far as mods use it: controllers above all. | 41 |
| [settings.c](../src/modhost/settings.c) | The settings of the mods and of the host. | 34 |
| [stb_image.c](../src/modhost/stb_image.c) | stb_image by Sean Barrett: reads and writes pictures. | 39 |
| [stb_truetype.c](../src/modhost/stb_truetype.c) | stb_truetype by Sean Barrett: reads fonts. | 35 |
| [text.c](../src/modhost/text.c) | Text of the host itself. | 50 |
| [textures.c](../src/modhost/textures.c) | Pictures of the game: reading, packing (BC7) and replacing them. | 198 |
| [threads.c](../src/modhost/threads.c) | The host's own threads. | 7 |
| [vehicles.c](../src/modhost/vehicles.c) | Vehicles for the mods: making, painting, driving, damage. | 84 |
| [vicehook.c](../src/modhost/vicehook.c) | The interface of ViceHook for its plugins. | 44 |
| [vise.c](../src/modhost/vise.c) | The interface of VISE for its scripts and plugins. | 234 |
| [weapons.c](../src/modhost/weapons.c) | Weapons and their numbers. | 50 |
| [web_pages.c](../src/modhost/web_pages.c) | Pages in HTML that mods show. | 30 |
| [windows_crypto.c](../src/modhost/windows_crypto.c) | Hashes and random numbers of Windows. | 22 |
| [windows_files.c](../src/modhost/windows_files.c) | Windows files and folders, on the storage of the PS5. | 170 |
| [windows_graphics.c](../src/modhost/windows_graphics.c) | GDI and GDI+: drawing into pictures. | 129 |
| [windows_kernel.c](../src/modhost/windows_kernel.c) | What mods expect of kernel32: the system, modules, time, errors. | 260 |
| [windows_memory.c](../src/modhost/windows_memory.c) | VirtualAlloc, heaps and protection of memory. | 76 |
| [windows_network.c](../src/modhost/windows_network.c) | Sockets and web requests of the mods. | 29 |
| [windows_registry.c](../src/modhost/windows_registry.c) | The registry, as far as mods ask for it. | 12 |
| [windows_text.c](../src/modhost/windows_text.c) | Windows text: wide characters, code pages, comparing. | 138 |
| [windows_threads.c](../src/modhost/windows_threads.c) | Windows threads, events, locks and waiting. | 185 |
| [windows_user.c](../src/modhost/windows_user.c) | Windows, messages, keyboard, mouse and clipboard. | 126 |
| [world.c](../src/modhost/world.c) | Weather, time and the surroundings. | 64 |
| [zip.c](../src/modhost/zip.c) | Unpacking of zip files. | 5 |


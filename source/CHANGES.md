# What was changed for the offline build

This build starts from the full rebuilt source of menu 0.8. Everything below was taken out or changed. Nothing new was added.

## Taken out

**Online mode.** The whole multiplayer part: its UDP and WebSocket client, all its packets, the Discord sign-in and QR code, the avatar downloads, its crypto (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL). The online self test now fails on purpose, so online stays off.

**Internet downloads.** The HTTP and HTTPS client, DNS lookups, and the run-time loading of the console's web and SSL libraries.

**Phone web browser.** The page loader, the web pages, the remote render client (it talked to a PC on port 9050) and the browser app on the in-game phone.

**TV.** The movie player, internet TV (M3U and HLS lists), taking over the game's TV screens, and TV sound.

**Custom radio.** The folder station, the music player, the AirPlay receiver (RTSP on 5000, RTP, mDNS), the Mac bridge on port 9045, and custom station switching. The game's own radio is not touched.

**Anti-tamper.** The signature and seal check (error E-31), the loader's hash of the menu in game memory, the menu's self hash and its "this copy was modified" lock, the segment checks, and the watch on the credit text.

**Hidden data.** The menu kept a block of text encrypted. It is now stored plain. One key the menu needs for calling game functions used to be made by hashing its own running code. It is now made from the stored original hash, so it has the same value and those calls still work.

**Server addresses.** Blanked in the data: the online servers and their fixed IP, the Discord picture server, the search engines and the browser bookmarks. Names of network functions were blanked too.

In numbers: 597 functions were emptied (each is marked `// LEOSTRIP` in `src/`), 6 were rewritten by hand, and 4 single instructions were patched in the assembly (also marked `LEOSTRIP`).

## Menu rows that are gone

- The online tab on the main tab bar. The bar now has 18 tabs.
- In Game Mods: Radio, TV and the phone web browser.
- The online pages (sessions, chat, account, client info) are now empty and can't be reached, not even through search.

If you saved hotkeys or favourites that pointed at rows after the online tab, or at Game Mods rows, they may now point one to three rows higher. Set them again.

## What still uses the network stack

Only links to the console itself, all to 127.0.0.1 and hard-coded:

- Port 744: the ps5debug-NG debugger payload, for game memory access on older firmware.
- Port 9021: the console's ELF loader. This is how the built-in GoodLoader (for PC mods) is started.
- Port 7441: a bind test to see if GoodLoader is already running. GoodLoader binds this port as a lock, but it no longer listens, so it takes no connections.

The kernel memory trick (setsockopt on sockets the HEN made) is also still there. It is not networking, it just uses socket calls.

## How it was checked

- Loader imports went from 25 network functions to 8. listen, accept, sendto, recvfrom, getifaddrs, the inet_* functions and all sceNet* functions are gone.
- Only three loader functions still make socket calls: the three above.
- Both menus have no imports and no network system calls.
- The PC mod hosts are byte for byte the same as before. Their Windows network layer already refused every call.
- A byte diff against the original shows changes only where they were planned.
- The menu's relocation table had to be rebuilt after rows were removed. The method was first tested on the unchanged original and gave the same table (5366 of 5366 entries).
- The old author name was searched for in every built file, in any case, with spaces or dots in between, in UTF-16 and inside compressed blobs: no hits.

## Known leftovers

These are dead text only, nothing runs them:

- Crypto test vectors in one setup function.
- Log lines that still mention AirPlay or online.
- An old web link in the credit text block.
- Certificate URLs inside a font that GoodLoader carries.

The online code inside the menus (`online_*.c`) is still there. It has nothing left to talk to.

## Translations

Language files in `/data/leonida/lang/language.json` must use "Gamers" in the credit line, or those lines stay in English. Same rule as before, with the new name.

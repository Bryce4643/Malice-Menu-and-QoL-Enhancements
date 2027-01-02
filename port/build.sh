# Everything, on Windows (Git Bash) with WSL: the menu, the plugin host, the radio payload, then the one file
# -> out/MaliceMenu.elf.  PS5_PAYLOAD_SDK_WSL is where ps5-payload-sdk (built from source) stands inside WSL.
set -e
export MSYS_NO_PATHCONV=1
here="$(cd "$(dirname "$0")" && { pwd -W 2>/dev/null || pwd; })"   # a Windows path: WSL cannot see Git Bash's /tmp
sdk="${PS5_PAYLOAD_SDK_WSL:-\$HOME/ps5-sdk/ps5-payload-sdk}"
cd "$here"
wsldir() { echo "$1" | sed -E 's|^([A-Za-z]):|/mnt/\L\1|; s|^/([A-Za-z])/|/mnt/\1/|'; }
bash scripts/v09_build.sh
root="$here/.."
[ -d "$here/../Malice-Menu" ] && root="$here/../Malice-Menu"
mkdir -p plugins/build
wsl bash -c "cd \"$(wsldir "$root")/MalicePlugins\" && make CLANG=\"$sdk/bin/clang\" LD=\"$sdk/bin/ld.lld\" && cp plugins.elf \"$(wsldir "$here")/plugins/build/plugins.elf\""
"${PYTHON:-python}" radio/build.py
wsl bash -c "cd \"$(wsldir "$here")/both\" && \"$sdk/bin/prospero-clang\" -std=gnu17 -O2 -Wall -o ../out/MaliceMenu.elf both.c blobs.S"
ls -l out/MaliceMenu.elf

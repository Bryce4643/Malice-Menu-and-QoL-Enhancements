"""Writes build/radio_payload.c: the loader's ps5debug, memory and radio code (MaliceLoader/source) around payload.c."""
import os, re, sys
here = os.path.dirname(os.path.abspath(__file__))
root = here + ('/../../Malice-Menu' if os.path.isdir(here + '/../../Malice-Menu') else '/../..')
m = open(root + '/MaliceLoader/source/main.c', encoding='utf-8').read()


def between(a, b):
    i = m.index(a)
    return m[i:m.index(b, i)]


def function(head):
    i = m.index(head)
    return m[i:m.index('\n}\n', i) + 3]


out = ''.join(l + '\n' for l in m.split('\n') if l.startswith('#include <'))
out += '#include <elf.h>\n#include <dirent.h>\n#include <ps5/kernel.h>\n#include "radio.h"\n#include "module.h"\n#include "menu.h"\n'
out += '#define CFG_DIR "/data/malice/config"\nint sceKernelSendNotificationRequest(int, void *, unsigned long, int);\nint sceKernelGetAppInfo(int, void *);\n'
out += between('#define PS5DEBUG_PORT', 'static int64_t now_ms')
out += 'static void LOG(const char *msg);\n'
out += between('static bool dbg_connect(void)', 'static uint64_t dbg_image_base') + function('static uint64_t dbg_image_base')
out += '#define TITLE_ID "PPSA01547"\n' + function('static bool is_gta') + function('static int find_eboot_pid')
out += function('static intptr_t resolve') + function('static void put64') + function('static bool peek')
out += open(here + '/payload_log.c').read()
out += '#include "memory.inc"\n'
radio = between('#define RADIO_DIR', '/* An ELF as it has to look')
radio = radio.replace('#define RADIO_FRAMES 0x20000u /* 512 KiB; the plugins have the rest of the slot */\n', '')
radio = radio.replace('#define RADIO_STOP (CTRL_ADDR + 0x120)', '#define RADIO_STOP g_radio_stop')
radio = 'static uint64_t g_radio_stop;\n' + radio
# the plugins' file work, as the Malice loader does it (MaliceLoader/source/plugins.inc), with memory of its own
plugins = open(root + '/MaliceLoader/source/plugins.inc', encoding='utf-8').read()
plugins = plugins.replace('#define PLUGIN_PLACE (RADIO_FRAMES * 4ull) /* in the slot no menu is in, after the radio\'s ring */', '#define PLUGIN_PLACE 0ull')
plugins = plugins.replace('g_ring_rest', 'g_area_rest').replace('g_ring', 'g_area').replace('g_slot', 'g_area_size')
assert '#define PLUGIN_PLACE 0ull' in plugins
plug = 'static uint64_t g_area, g_area_size;\nstatic int g_area_rest;\nstatic bool game_alive(void);\n'
plug += function('static bool file_write') + '#define CARS_SIZE 0x4000\n' + function('static bool game_put')
plug += function('static uint32_t elf_size') + function('static void elf_place') + plugins
out += radio + plug + open(here + '/payload.c').read()
open(here + '/build/radio_payload.c', 'w', encoding='utf-8', newline='\n').write(out)

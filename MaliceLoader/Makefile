ifndef PS5_PAYLOAD_SDK
$(error PS5_PAYLOAD_SDK is undefined)
endif
include $(PS5_PAYLOAD_SDK)/toolchain/prospero.mk
# The SDK wrappers need an llvm-config whose --bindir holds clang AND ld.lld
# (on macOS: llvm@22 + lld@22 symlinked into one dir; pass LLVM_CONFIG=<that dir>/llvm-config).

# Menu image to embed: the rebuilt menu (build MaliceMenu first) by default, or
# MENU_ELF=../raw/LeonidaMenu.elf for the original image.
MENU_ELF ?= ../MaliceMenu/MaliceMenu.elf

# The plugin host, a second file the loader carries (build MalicePlugins first).
PLUGINS ?= ../MalicePlugins
PLUGINS_ELF := $(PLUGINS)/plugins.elf

# The visual-patch site table is shared with the menu (MaliceMenu/src/visual_sites.h); the loader
# unlocks the pages it names.  Out-of-tree builds pass MALICE_SRC=<checkout>/MaliceMenu/src.
MALICE_SRC ?= ../MaliceMenu/src

CFLAGS := -std=gnu17 -O2 -Wall -Ibuild -I"$(MALICE_SRC)" -I"$(PLUGINS)/src" -DPLUGINS_ELF='"$(abspath $(PLUGINS_ELF))"'

all: MaliceLoader.elf MaliceAutoLoader.elf

# MENU_SYM_<name> offsets of the menu symbols the loader patches/hooks.  The original loader has
# them as constants (0xcc130, 0x10170, ...); they are the menu ELF's symbol values.  Generated here
# rather than by a helper script so an out-of-tree build (Makefile + source/ + menu.elf only) works.
KBM := third_party/kbm/kbm_usbfs.c third_party/kbm/hid_boot.c third_party/kbm/kbm_hidfix.c
MENU_SYMS := g_orig g_args g_game_base g_fnGettimeofday g_fnUtcToLocal g_acq_orig pad_hook acq_hook map_hook g_mapOrig script_hook g_cfg g_cars g_introOn g_skipLogos g_fnSound g_marks g_wear g_own g_radio g_replay g_plugins g_kmOn g_kmMail

build/menu_syms.h: $(MENU_ELF)
	@mkdir -p build
	@{ echo "/* generated from $(MENU_ELF) */"; echo "#pragma once"; \
	   for s in $(MENU_SYMS); do \
	       v=`$(NM) $(MENU_ELF) | awk -v s=$$s '$$3 == s { print $$1 }'`; \
	       [ -n "$$v" ] || { echo "missing symbol $$s in $(MENU_ELF)" >&2; exit 1; }; \
	       echo "#define MENU_SYM_$$s 0x$${v}ul"; \
	   done; } > $@

MaliceLoader.elf: source/main.c source/radio.c source/radio.h source/keyboard.c source/keyboard.h source/menu_blob.S source/plugins.inc source/memory.inc source/memory_stub.S build/menu_syms.h $(MENU_ELF) $(PLUGINS_ELF)
	$(CC) $(CFLAGS) -DMENU_ELF='"$(abspath $(MENU_ELF))"' -Ithird_party/kbm -o $@ source/main.c source/radio.c source/keyboard.c $(KBM) source/menu_blob.S source/memory_stub.S -lkernel_sys -lpthread

# Sent before the game is started: waits for it, then does the same.
MaliceAutoLoader.elf: source/main.c source/radio.c source/radio.h source/keyboard.c source/keyboard.h source/menu_blob.S source/plugins.inc source/memory.inc source/memory_stub.S build/menu_syms.h $(MENU_ELF) $(PLUGINS_ELF)
	$(CC) $(CFLAGS) -DAUTO_START -DMENU_ELF='"$(abspath $(MENU_ELF))"' -Ithird_party/kbm -o $@ source/main.c source/radio.c source/keyboard.c $(KBM) source/menu_blob.S source/memory_stub.S -lkernel_sys -lpthread

clean:
	rm -rf build MaliceLoader.elf MaliceAutoLoader.elf

.PHONY: all clean

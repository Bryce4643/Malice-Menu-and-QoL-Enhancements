# The plugin host: Lua 5.4 + the bits of a C library it needs, for the game's process.
CLANG ?= clang
LD ?= ld.lld
OBJCOPY ?= llvm-objcopy
RES := $(shell $(CLANG) -print-resource-dir)
CFLAGS := -target x86_64-pc-freebsd12-elf -ffreestanding -nostdinc -Isrc -Ithird_party/lua -Ilibc/include -Ilibc \
	-Ithird_party/musl/internal -Ithird_party/musl/math -fPIC -fvisibility=hidden -Oz -std=gnu17 -mavx2 -mfma -mbmi -mbmi2 \
	-ffunction-sections -fdata-sections -isystem $(RES)/include
# POOL=1: the plugins get their memory from the game (host.c)
ifneq ($(POOL),)
CFLAGS += -DPLUGIN_POOL
endif
LUA := $(wildcard third_party/lua/*.c)
MUSL := $(wildcard third_party/musl/*/*.c) libc/port.c
SRC := $(wildcard src/*.c)
OBJ := $(LUA:%.c=o/%.o) $(MUSL:%.c=o/%.o) $(SRC:%.c=o/%.o)

all: plugins.elf
$(LUA:%.c=o/%.o): o/%.o: %.c
	@mkdir -p $(@D)
	$(CLANG) $(CFLAGS) -w -include libc/lua_port.h -c $< -o $@
$(MUSL:%.c=o/%.o): o/%.o: %.c
	@mkdir -p $(@D)
	$(CLANG) $(CFLAGS) -w -include libc/musl_compat.h -c $< -o $@
$(SRC:%.c=o/%.o): o/%.o: %.c src/host.h src/heap.h Makefile
	@mkdir -p $(@D)
	$(CLANG) $(CFLAGS) -Wall -Wextra -include libc/lua_port.h -c $< -o $@
# one object with nothing missing
plugins.o: $(OBJ)
	$(LD) -r -o $@ $(OBJ)
plugins.elf: plugins.o plugins.ld
	$(LD) -shared -Bsymbolic --pack-dyn-relocs=relr --no-undefined --gc-sections -z max-page-size=0x4000 --build-id=none -T plugins.ld -o $@ plugins.o
.PHONY: all clean
clean:
	rm -rf o plugins.o plugins.elf

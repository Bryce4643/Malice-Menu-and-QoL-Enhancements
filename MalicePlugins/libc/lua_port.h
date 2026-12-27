/* Included before every Lua file (Makefile): what differs from Lua on a computer.  Lua's own files are unchanged. */
#pragma once
#include <stddef.h>
void malice_print(const char* text, size_t n); /* host.c: to the plugin's log */
unsigned malice_seed(void);
#define lua_writestring(s, l) malice_print((s), (l))
#define lua_writeline() malice_print("\n", 1)
#define lua_writestringerror(s, p) ((void)(s), (void)(p))
#define luai_makeseed(L) ((void)(L), malice_seed())
/* the game's thread has a stack of its own size, and the menu is not alone on it */
#define LUAI_MAXCCALLS 90
#define MAXCCALLS 60 /* string patterns */
#define l_randomizePivot() 0u

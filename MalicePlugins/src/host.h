/* Malice plugins: Lua 5.4 inside the game.  One Lua state per plugin, all on the script thread. */
#pragma once
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

#define PLUGINS 16
#define PLUGIN_ROWS 64                 /* menu rows of all plugins together */
#define PLUGIN_CHOICES 8
#define PLUGIN_MEMORY (512u << 10)     /* most one plugin may hold */
#define PLUGIN_STEPS 300000            /* Lua instructions in one callback */
#define PLUGIN_LOAD_STEPS 5000000      /* ... while its file runs for the first time */
#define PLUGIN_ERRORS 5                /* this many failed callbacks and it is stopped */
#define HOST_VERSION 1

typedef struct HostGame {
	uint64_t base;                                              /* where the game is in memory */
	void (*call)(uintptr_t handler, const uint64_t* args, int slots, uint64_t result[4]);
	void (*log)(int plugin, const char* text, size_t n);        /* plugin -1: the host itself */
	void (*notify)(const char* text);
	int (*near)(int cars, float range, uint64_t (*out)[2], int most); /* people or cars around the player, nearest first */
	uint32_t seed;
} HostGame;

typedef enum { PLUGIN_EMPTY, PLUGIN_RUNNING, PLUGIN_STOPPED } PluginState;

/* A row a plugin put into the menu.  The menu's drawing reads it on another thread: texts are always closed by a 0 at
 * the end, and rows are never moved. */
typedef struct PluginRow {
	int8_t slot;    /* -1: free */
	uint8_t type;   /* as the menu's rows: 0 button, 2 on/off, 3 number, 4 choice, 5 info, 6 heading */
	uint16_t order;
	int32_t value, min, max, step;
	int32_t pressed; /* the menu counts this up for a button */
	int32_t seen;
	char label[48], text[48];
	char choice[PLUGIN_CHOICES][20];
	const char* names[PLUGIN_CHOICES];
} PluginRow;

typedef struct HostTable {
	uint32_t version;
	void (*start)(void* heap, size_t bytes, const HostGame* game);
	bool (*load)(int slot, const char* name, const char* text, size_t n, const char* saved, size_t saved_n);
	void (*unload)(int slot);
	void (*tick)(double now, uint32_t buttons); /* seconds; once per script frame */
	PluginState (*state)(int slot);
	const char* (*error)(int slot);         /* why it stopped, "" when it did not */
	size_t (*memory)(int slot);
	size_t (*left)(void);
	void* (*get)(size_t n);                 /* memory for the menu's own use, while a file is on its way */
	void (*drop)(void* p);
	PluginRow* rows;
	char* (*take)(int slot, size_t* n);     /* what a plugin wants kept, 0 when nothing; the menu drops it once written */
} HostTable;
const HostTable* host_entry(void);

/* natives_table.c, made by gen_plugin_tables.py */
extern const unsigned kNativeCount;
extern const uint32_t kNativeName[];     /* fnv1a of the name, sorted */
extern const uint32_t kNativeAt[];       /* address in the game >> 4 */
extern const uint16_t kNativeSig[];
extern const uint16_t kSigAt[];          /* signature -> its place in kSigText */
extern const char kSigText[];            /* result letter, one letter per argument, 0 */

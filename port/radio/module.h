/* Malice Radio as a module of its own in the game's memory: what the radio payload and the menu know of it. */
#pragma once
#include <stdint.h>

#define MODULE_ADDR 0x9201000000ul /* linked to stand here: close enough to the game and the menu to call both */
#define MODULE_MAGIC 0x3152444Du   /* "MDR1" */
#define RADIO_FRAMES 0x20000u
#define HOOKS 5
#define HOP 16
#define DIAG 10 /* pad reads, buttons, triggers, time flags, wheel listeners, shown station is ours, open, R2, L2, songs asked */
#define PLUG_PAGE 163 /* the menu's own Lua/Luau Plugins Menu, under Plugin Loader Menu */
#define PLUG_SLOT_PAGE 235 /* and one for each plugin's own rows: 235 to 250 */
#define PLUG_ACTION 201    /* a row group of ours for a press */

struct RadioModule {
	uint32_t magic;               /* written last by the payload: nothing is called before */
	uint32_t size;                /* of the whole module with its variables */
	uint64_t game_base;           /* written by the payload */
	void (*tick)(void);           /* each script frame */
	uint64_t mail, ring;          /* RadioMail and the ring of sound */
	int32_t *on, *shuffle, *even, *volume, *ads, *news, *every, *req;
	char *title, *list, *songs;
	uint32_t *stop;               /* the payload goes away: everything goes back */
	uint64_t tramp;               /* memory next to the game, from the payload: one jump per hook, HOP bytes each */
	void (*stub[5])(void);        /* where those jumps go.  A hook in the game's code only reaches 2 GiB */
	/* the plugins (plugins/plug.c) */
	void (*draw)(void* movie, uintptr_t hud);
	uint32_t (*keys)(uint32_t buttons, uint32_t triggers, int menu_open); /* the answer: buttons to keep from the game */
	int32_t (*count)(int page);
	void (*row)(int page, int index, uint8_t* row48);
	const char* (*slot_name)(int slot);
	int32_t *plugins_on, *plugins_request;
	uint64_t plugins_mail, wear, own, sound_fns, time_fn;
	uint32_t host_room;           /* written by the payload: where the plugin host may go, after the module */
	uint32_t *diag;               /* DIAG words about the wheel and its buttons, for the payload's log */
};

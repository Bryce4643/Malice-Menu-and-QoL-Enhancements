/* Doors near the player: takes the lock off, opens the big ones, and puts all of it back.
 * For a replay: a place the story has closed since (the marina's hangar doors) is still closed when its mission is
 * played again.  Same steps as the game's own code takes, 0x546b18e and 0x23c0530. */
#include "mission.h"
#include "globals.h"
#include "natives.h"
#include "offsets.h"
#include "runtime.h"

#define AT(p, off, type) (*(volatile type*)((uintptr_t)(p) + (off)))
#define GAME(rva) ((uintptr_t)g_args->game_base + (rva))
#define DOORS GAME(0xafaed98)     /* {groups, -, pointer}, groups of 16: id, door */
#define OBJECTS GAME(0xdc08000)   /* the pool of objects */
#define SCRIPT_LOCK GAME(0xe5d3610) /* what every native of the doors takes */
#define FN_LOCK GAME(0x1040)
#define FN_UNLOCK GAME(0xff0)
#define FN_FIND GAME(0x254ba0)    /* (id) -> door */
#define FN_WAKE GAME(0x33bd5a0)   /* (id): for one that is not ready */
#define FN_LAYER_OFF GAME(0x23c1f80) /* (door, layer) */
#define FN_LAYERS GAME(0x23c20a0) /* (door): works out +0x34 from the layers */
#define FN_CAUSES GAME(0x23c0920) /* (door) */
#define FN_OPEN GAME(0x23c0530)   /* (how far: xmm0, door, even when locked, 2) */
/* a door: +0x18 its partner's id, +0x22 bit 1 ready, +0x2c object, +0x34 bit 0 locked, +0x40 layers of 8 bytes, +0xb0 causes, +0xea how far open */
#define LAYER_FIRST 2
#define LAYER_LAST 6 /* 7 and up are not locks of the map */
#define LAYERS (LAYER_LAST - LAYER_FIRST + 1)
#define REACH 40.0f
#define BIG 3.0f
#define KEPT 32

typedef struct KeptDoor {
	uint64_t id, layer[LAYERS], causes;
	uint8_t opened;
} KeptDoor;
static KeptDoor s_kept[KEPT];
static int s_count;
volatile int32_t g_drReq;
int32_t g_drLog[4]; /* near, unlocked, opened, put back */

static bool good(uintptr_t p)
{
	return p >= UINT64_C(0x10000) && p < UINT64_C(0x8000000000) && !(p & 7);
}
static uintptr_t object_of(uintptr_t door)
{
	uint32_t handle = AT(door, 0x2c, uint32_t), at = handle & 0x1ffff;
	uintptr_t pool = AT(OBJECTS, 0, uintptr_t);
	if (at == 0x1ffff || !good(pool) || at >= AT(pool, 12, uint32_t)) return 0;
	uintptr_t flags = AT(pool, 0x20, uintptr_t), first = AT(pool, 0, uintptr_t);
	if (!good(flags) || !good(first)) return 0;
	uint32_t now = AT(flags, 4 * at, uint32_t);
	if ((~now & AT(pool, 0x28, uint32_t)) || (now & 0x7fe0000) != (handle & 0xfffe0000)) return 0;
	return first + (uintptr_t)AT(pool, 8, uint32_t) * at;
}
static float axis(uintptr_t object, int i)
{
	return AT(object, 0x70 + 4 * i, float) + (i < 2 ? (float)AT(object, 0x7c + 2 * i, int16_t) * 32.0f : 0.0f);
}
static bool is_big(uintptr_t object)
{
	uintptr_t model = AT(object, 0x20, uintptr_t);
	if (!good(model)) return false;
	for (int i = 0; i < 2; ++i)
		if (AT(model, 0x40 + 4 * i, float) - AT(model, 0x30 + 4 * i, float) > BIG) return true;
	return false;
}
static void lock(bool on)
{
	((void (*)(uintptr_t))(on ? FN_LOCK : FN_UNLOCK))(SCRIPT_LOCK);
}
static uintptr_t find(uint64_t id)
{
	uintptr_t door = id ? ((uintptr_t (*)(uint64_t))FN_FIND)(id) : 0;
	return good(door) && AT(door, 0x10, uint64_t) == id ? door : 0;
}
static void set_open(uintptr_t door, float far, bool force)
{
	((void (*)(float, uintptr_t, uint32_t, uint32_t))FN_OPEN)(far, door, force, 2);
}
static bool open_one(uint64_t id)
{
	uintptr_t door = find(id), object = door ? object_of(door) : 0;
	if (!object || !(AT(door, 0x34, uint32_t) & 1)) return false;
	if (!(AT(door, 0x22, uint8_t) & 2)) ((void (*)(uint64_t))FN_WAKE)(id);
	int at = 0;
	while (at < s_count && s_kept[at].id != id) ++at;
	if (at == KEPT) return false;
	KeptDoor* kept = &s_kept[at];
	if (at == s_count) {
		kept->id = id;
		kept->causes = AT(door, 0xb0, uint64_t);
		kept->opened = 0;
		for (int i = 0; i < LAYERS; ++i) kept->layer[i] = AT(door, 0x40 + 8 * (LAYER_FIRST + i), uint64_t);
		++s_count;
	}
	for (int i = LAYER_FIRST; i <= LAYER_LAST; ++i)
		if (AT(door, 0x40 + 8 * i, uint32_t) & 1) ((void (*)(uintptr_t, uint32_t))FN_LAYER_OFF)(door, (uint32_t)i);
	AT(door, 0xb0, uint64_t) = 0;
	((void (*)(uintptr_t))FN_CAUSES)(door);
	if (AT(door, 0x34, uint32_t) & 1) return false; /* something else holds it */
	++g_drLog[1];
	if (is_big(object)) {
		set_open(door, 1.0f, false);
		kept->opened = 1;
		++g_drLog[2];
	}
	return true;
}
void doors_open(bool quiet)
{
	uint64_t near[KEPT];
	int count = 0;
	uintptr_t me = AT(GAME(0xdbf8000), 0, uintptr_t);
	uint32_t groups = AT(DOORS, 0, uint32_t);
	uintptr_t table = AT(DOORS, 8, uintptr_t);
	g_drLog[0] = g_drLog[1] = g_drLog[2] = 0;
	if (good(me) && good(table) && groups && groups <= 0x1000) {
		lock(true);
		for (uint32_t i = 0; i < groups * 16 && count < KEPT; ++i) {
			uintptr_t group = table + (uintptr_t)(i >> 4) * 0x110;
			if (AT(group, i & 15, uint8_t) >= 0x80) continue;
			uintptr_t door = AT(group, 0x18 + 16 * (i & 15), uintptr_t), object = good(door) ? object_of(door) : 0;
			if (!object) continue;
			float x = axis(object, 0) - axis(me, 0), y = axis(object, 1) - axis(me, 1), z = axis(object, 2) - axis(me, 2);
			if (x * x + y * y + z * z < REACH * REACH) near[count++] = AT(group, 0x10 + 16 * (i & 15), uint64_t);
		}
		g_drLog[0] = count;
		for (int i = 0; i < count; ++i) {
			uintptr_t door = find(near[i]);
			uint64_t partner = door ? AT(door, 0x18, uint64_t) : 0;
			open_one(near[i]);
			if (partner) open_one(partner); /* the other half of a pair, should it be out of reach */
		}
		lock(false);
	}
	if (quiet) return;
	help_text(g_drLog[2]   ? "The locked doors near you are open."
	          : g_drLog[1] ? "The locked doors near you are unlocked."
	                       : "No locked door near you that can be opened.");
}
void doors_hold(void)
{
	if (!s_count) return;
	lock(true);
	for (int i = 0; i < s_count; ++i)
		if (s_kept[i].opened) open_one(s_kept[i].id); /* does nothing to one that is not locked */
	lock(false);
}
bool doors_back(void)
{
	int back = 0;
	if (!s_count) return false;
	lock(true);
	for (int i = 0; i < s_count; ++i) {
		const KeptDoor* kept = &s_kept[i];
		uintptr_t door = find(kept->id);
		if (!door) continue; /* not in the world any more: the game makes it anew, as the map has it */
		if (kept->opened) set_open(door, 0.0f, true);
		for (int n = 0; n < LAYERS; ++n)
			if (kept->layer[n] & 1) AT(door, 0x40 + 8 * (LAYER_FIRST + n), uint64_t) = kept->layer[n];
		AT(door, 0xb0, uint64_t) = kept->causes;
		((void (*)(uintptr_t))FN_LAYERS)(door);
		((void (*)(uintptr_t))FN_CAUSES)(door);
		++back;
	}
	lock(false);
	s_count = 0;
	g_drLog[3] = back;
	return true;
}
void doors_tick(void)
{
	int32_t request = g_drReq;
	if (!request) return;
	g_drReq = 0;
	if (request == 1)
		doors_open(false);
	else
		help_text(doors_back() ? "The doors are closed again." : "No doors were opened by the menu.");
}

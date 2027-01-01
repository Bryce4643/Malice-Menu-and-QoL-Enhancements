/* A mouse pointer for the pause menu and the settings.
 *
 * The places of the items are only read; nothing in the game's menus is written and no function of them is called.  The
 * selection is moved with the same presses of the controller that the keyboard sends, until the game itself says that
 * the item under the arrow is selected.
 *
 * What the objects look like (navigation, focusable and selectable behaviours, the tree of widgets) was learned from
 * the notes of native-kbm (docs/cursor-menus.md, GPL-3.0) and measured in 01.003.001; written anew for this
 * menu, 2027-01-01. */
#include "pointer.h"

#include <immintrin.h>

#include "globals.h"
#include "kbm.h"
#include "mission.h"
#include "offsets.h"
#include "prompts.h"

#define AT(p, off, type) (*(volatile type*)((uintptr_t)(p) + (off)))
#define SCREENS 0xe68bc00 /* the game's list of screens, the one in front first */
#define FOCUSABLE 0xa319de8 /* vtables */
#define TAB 0xa32f110
#define ARROW_LEFT 0xafc38984 /* names: beside a value */
#define ARROW_RIGHT 0x0a81dbc8
#define ICON_L1 0x5a57f344
#define ICON_R1 0x5cec01fd
#define SCREEN_MAP 0xcc0ae2b2
#define SCREEN_SETTINGS 0x434df834
enum { UP = 4, RIGHT, DOWN, LEFT, L1 = 10, R1, CROSS = 14 }; /* bits of the controller, as in kbm.c */

volatile int32_t g_ptState, g_ptLive, g_ptAsk;
volatile float g_ptX = 1920, g_ptY = 1080;
volatile uint32_t g_ptClicks;
volatile int32_t g_mapLive;
uint32_t g_mapSeen[4]; /* updates, moves, why not */
uintptr_t g_mapOrig;

/* What the mouse did since the last call, straight from the loader's newest message: by way of the controller it would
 * be a picture older.  In points of the game's grid. */
static bool moved(int32_t last[2], float* x, float* y)
{
	int32_t nx = *(volatile int32_t*)&g_kmMail.x, ny = *(volatile int32_t*)&g_kmMail.y;
	float speed = (float)(g_kmPoint ? g_kmPoint : g_kmSpeed) * 0.3f;
	*x = (float)(nx - last[0]) * speed;
	*y = (float)(ny - last[1]) * speed;
	bool any = nx != last[0] || ny != last[1];
	last[0] = nx, last[1] = ny;
	return any;
}

/* All objects of the UI are in the first piece of the game's heap, which is there from the start to the end: an address
 * in it can always be read, even if the object has just gone. */
static bool heap(uintptr_t p)
{
	return p >= 0x1000000000 && p < 0x104a000000 && !(p & 7);
}
static bool known(uintptr_t p) /* or in the game's own data */
{
	return heap(p) || (p >= MALICE_GAME_BASE && p < MALICE_GAME_BASE + 0xe6e0000 && !(p & 7));
}

typedef struct Box {
	float x, y, w, h;
} Box;
static Box box_of(uintptr_t w)
{
	return (Box){AT(w, 0x120, float), AT(w, 0x124, float), AT(w, 0x118, float), AT(w, 0x11c, float)};
}
static bool in(const Box* b, float x, float y)
{
	return b->w > 1 && b->h > 1 && x >= b->x && x < b->x + b->w && y >= b->y && y < b->y + b->h;
}

enum { ITEM, TABS, LESS, MORE, TO_L1, TO_R1 };
typedef struct Thing {
	uintptr_t id;
	Box box;
	uint8_t what, on; /* on: selected */
} Thing;
#define THINGS 72
#define DEEP 28
static Thing s_thing[THINGS];
static int s_things;

static void note(uintptr_t id, int what, bool on, Box box)
{
	if (s_things < THINGS && box.w > 1 && box.h > 1) s_thing[s_things++] = (Thing){id, box, (uint8_t)what, on};
}

static void look(uintptr_t host)
{
	struct {
		uintptr_t list;
		uint32_t next, count;
	} level[DEEP];
	int depth = 0;
	s_things = 0;
	level[0].list = AT(host, 0x188, uintptr_t);
	level[0].next = 0;
	level[0].count = AT(host, 0x184, uint32_t);
	for (int budget = 6000; budget && depth >= 0; --budget) {
		uintptr_t list = level[depth].list;
		if (level[depth].next >= level[depth].count || level[depth].count > 600 || !heap(list)) {
			--depth;
			continue;
		}
		uintptr_t w = AT(list, 8 * (uintptr_t)level[depth].next++, uintptr_t);
		if (!heap(w) || AT(w, 0x155, uint8_t) != 1 || AT(w, 0x148, uint32_t) & 0x400) continue;
		Box box = box_of(w);
		if (AT(w, 0, uintptr_t) == MALICE_GAME_BASE + TAB) note(w, TABS, AT(w, 0x1d0, uint8_t) == 1, box);
		uint32_t name = AT(w, 0x134, uint32_t);
		if (name == ARROW_LEFT) note(w, LESS, false, box);
		if (name == ARROW_RIGHT) note(w, MORE, false, box);
		if (name == ICON_L1) note(w, TO_L1, false, box);
		if (name == ICON_R1) note(w, TO_R1, false, box);
		uintptr_t behaviours = AT(w, 0x78, uintptr_t), first = heap(behaviours) ? AT(behaviours, 0, uintptr_t) : 0;
		unsigned n = heap(first) ? AT(behaviours, 8, uint16_t) : 0;
		for (unsigned i = 0; i < n && i < 64; ++i) {
			uintptr_t b = AT(first, 8 * i, uintptr_t);
			if (!heap(b)) continue;
			/* The size of a list cannot tell what is scrolled out of it: in the settings it is two rows too short. */
			if (AT(b, 0, uintptr_t) == MALICE_GAME_BASE + FOCUSABLE) note(w, ITEM, AT(b, 0x3e, uint8_t) == 1, box);
		}
		if (depth + 1 < DEEP) {
			++depth;
			level[depth].list = AT(w, 0x170, uintptr_t);
			level[depth].next = 0;
			level[depth].count = AT(w, 0x16c, uint32_t);
		}
	}
}

static const Thing* under(float x, float y, int from, int to)
{
	const Thing* hit = 0;
	for (int i = 0; i < s_things; ++i)
		if (s_thing[i].what >= from && s_thing[i].what <= to && in(&s_thing[i].box, x, y)) hit = &s_thing[i];
	return hit;
}
static const Thing* find(uintptr_t id, int what) /* id 0: the selected one */
{
	for (int i = 0; i < s_things; ++i)
		if (s_thing[i].what == what && (id ? s_thing[i].id == id : s_thing[i].on)) return &s_thing[i];
	return 0;
}

/* The button that brings the selection nearer.  Left and right change a value in the settings, so they are only for the
 * first page and for things that stand side by side without values. */
static int way(const Thing* from, const Thing* to, uint32_t screen)
{
	const Box *a = &from->box, *b = &to->box;
	float dx = b->x + b->w / 2 - a->x - a->w / 2, dy = b->y + b->h / 2 - a->y - a->h / 2;
	if (b->x < a->x + a->w && a->x < b->x + b->w) return dy > 0 ? DOWN : UP;
	bool values = false;
	for (int i = 0; i < s_things; ++i) values |= s_thing[i].what == LESS || s_thing[i].what == MORE;
	if (values || screen == SCREEN_SETTINGS) return 0;
	return dx > 0 ? RIGHT : LEFT;
}

/* What the mouse wants: bring the selection to `goal`, then press `then`. */
static uintptr_t s_goal, s_before;
static int s_what, s_then, s_wait, s_fails, s_steps;
static void want(const Thing* t, int then)
{
	s_goal = t ? t->id : 0;
	s_what = t ? t->what : 0;
	s_then = then;
	s_wait = s_fails = s_steps = 0;
	s_before = 0;
}

static void go(uint32_t screen)
{
	if (!s_goal || g_ptAsk) return;
	const Thing *to = find(s_goal, s_what), *now = find(0, s_what);
	if (!to || !now) {
		s_goal = 0;
		return;
	}
	if (now == to) {
		if (s_then) g_ptAsk = s_then;
		s_goal = 0;
		return;
	}
	/* wait until the last press has shown */
	if (s_before == now->id && ++s_wait < 14) return;
	if (s_before == now->id && ++s_fails > 1) {
		s_goal = 0;
		return;
	}
	if (s_before != now->id) s_fails = 0;
	int button = s_what == TABS ? (to->box.x > now->box.x ? R1 : L1) : way(now, to, screen);
	if (!button || ++s_steps > 40) {
		s_goal = 0;
		return;
	}
	s_before = now->id;
	s_wait = 0;
	g_ptAsk = button;
}

void pointer_tick(uintptr_t view)
{
	static uintptr_t drawn; /* the screen that has the arrow */
	static uint32_t clicks, turn;
	static int32_t mouse[2];
	bool on = g_kmOn && g_kmUsed && !g_gone && !g_open && pause_menu();
	if (!on && !drawn) return;
	uintptr_t list = AT(MALICE_GAME_BASE, SCREENS, uintptr_t), entries = known(list) ? AT(list, 0x20, uintptr_t) : 0;
	uintptr_t host = known(entries) && AT(list, 0x1c, uint32_t) ? AT(entries, 0, uintptr_t) : 0;
	if (!known(host) || AT(host, 0x1348, uintptr_t) != view || !on) {
		if (drawn == view) {
			prompts_arrow(view, false, 0, 0);
			drawn = 0;
		}
		return;
	}
	uintptr_t tops = AT(host, 0x188, uintptr_t), top = AT(host, 0x184, uint32_t) && heap(tops) ? AT(tops, 0, uintptr_t) : 0;
	if (!heap(top)) return;
	uint32_t screen = AT(top, 0x134, uint32_t);
	if (screen == SCREEN_MAP) { /* its cross stays in the middle, the mouse moves the map under it */
		g_ptState = POINTER_MAP;
		g_ptLive = 40;
		if (drawn == view) prompts_arrow(view, false, 0, 0);
		drawn = 0;
		return;
	}
	if (drawn != view) {
		want(0, 0);
		clicks = g_ptClicks;
		turn = 0;
	}
	float x, y;
	bool any = moved(mouse, &x, &y) && drawn == view; /* the first time it only learns where the mouse is */
	if (any) {
		x += g_ptX, y += g_ptY;
		g_ptX = x < 0 ? 0 : x > 3830 ? 3830 : x;
		g_ptY = y < 0 ? 0 : y > 2150 ? 2150 : y;
	}
	static bool pending; /* moved, but the last click was still on its way */
	pending |= any;
	x = g_ptX, y = g_ptY;
	if (!prompts_arrow(view, true, x, y)) return;
	drawn = view;
	if (turn++ % 2 == 0) look(host);
	if (!find(0, ITEM)) { /* nothing to choose from here: the mouse buttons are cross and circle, as before */
		g_ptState = POINTER_NO;
		g_ptLive = 40;
		want(0, 0);
		clicks = g_ptClicks;
		return;
	}
	g_ptState = POINTER_ARROW;
	g_ptLive = 40;
	if (clicks != g_ptClicks) {
		clicks = g_ptClicks;
		pending = false;
		const Thing *item = under(x, y, ITEM, ITEM), *side = under(x, y, LESS, MORE), *tab = under(x, y, TABS, TABS);
		const Thing* icon = under(x, y, TO_L1, TO_R1);
		if (tab) want(tab, 0); /* first: rows are scrolled through under them */
		else if (icon && !g_ptAsk) g_ptAsk = icon->what == TO_L1 ? L1 : R1;
		else if (item) want(item, !side ? CROSS : side->what == LESS ? LEFT : RIGHT);
	} else if (pending && (!s_goal || !s_then)) {
		pending = false;
		const Thing* item = under(x, y, TABS, TABS) ? 0 : under(x, y, ITEM, ITEM);
		if (item && item->id != s_goal) want(item, 0);
	}
	go(screen);
}

/* ---- the map ---- */
/* The map's middle is moved by what the mouse moved on the screen, with the game's own steps: to a place in the world,
 * kept inside the map, set, shown.  It is what the game does for the stick (0x50e43ea to 0x50e47dd), without its speed
 * limit.  That the map can be moved this way was learned from Darner (TrustNo1, GPL-3.0) by way of native-kbm. */
#define WORLD 0x8c0e550  /* a point of the screen, at a height, to the world */
#define INSIDE 0x51102d0
#define SHOW 0x510fa70
#define SETTLE 0x510fe00
#define GAME_FN(type, rva) ((type)(uintptr_t)(MALICE_GAME_BASE + UINT64_C(rva)))

static void slide(uintptr_t behaviour)
{
	static int32_t mouse[2];
	float x, y;
	bool any = moved(mouse, &x, &y), fresh = g_mapLive > 0; /* what came before the map was opened does not count */
	++g_mapSeen[0];
	if (!g_kmOn || !g_kmUsed || g_gone || g_open || !pause_menu()) return;
	uintptr_t holder = AT(behaviour, 0x30, uintptr_t), map = heap(holder) ? AT(holder, 0x10, uintptr_t) : 0;
	uintptr_t eye = heap(map) ? AT(map, 0x1c0, uintptr_t) : 0;
	if (!eye || AT(map, 0x460, uint32_t) || AT(map, 0x155, uint8_t) != 1) { /* still opening, or something else has it */
		++g_mapSeen[2];
		return;
	}
	g_mapLive = 30;
	if (!any || !fresh) return;
	float w = AT(eye, 0x19a44, float), h = AT(eye, 0x19a48, float), z = AT(map, 0x318, float);
	if (!(w > 100 && w < 9000 && h > 100 && h < 9000)) {
		++g_mapSeen[3];
		return;
	}
	x *= w / 3840, y *= h / 2160;
	float far = w * 0.4f, high = h * 0.3f; /* up there the view can be over the horizon */
	x = x > far ? far : x < -far ? -far : x;
	y = y > high ? high : y < -high ? -high : y;
	float a[4] __attribute__((aligned(16))) = {1e9f}, b[4] __attribute__((aligned(16))) = {-1e9f}, to[4] __attribute__((aligned(16)));
	typedef void (*World)(uintptr_t, float*, float, float, float);
	GAME_FN(World, WORLD)(eye, a, w / 2, h / 2, z);
	GAME_FN(World, WORLD)(eye, b, w / 2 + x, h / 2 + y, z);
	float dx = b[0] - a[0], dy = b[1] - a[1];
	if (!(dx > -8000 && dx < 8000 && dy > -8000 && dy < 8000)) { /* or there is nothing of the world there: untouched */
		++g_mapSeen[3];
		return;
	}
	__m128 place = _mm_add_ps(_mm_loadu_ps((const float*)(map + 0x310)), _mm_setr_ps(dx, dy, 0, 0));
	GAME_FN(void (*)(float*, uintptr_t, __m128), INSIDE)(to, map, place);
	AT(map, 0x310, float) = to[0];
	AT(map, 0x314, float) = to[1];
	GAME_FN(void (*)(uintptr_t), SHOW)(map);
	GAME_FN(void (*)(uintptr_t, int, int, int, float), SETTLE)(map, 1, 1, 0, AT(map, 0x328, float));
	AT(map, 0x49b, uint8_t) = 2; /* moved by hand: the cross does not hold on to the last thing */
	++g_mapSeen[1];
}

uint64_t map_hook(uintptr_t behaviour, uint64_t b, uint64_t c, uint64_t d, __m128 x, __m128 y)
{
	uint64_t result = ((uint64_t (*)(uintptr_t, uint64_t, uint64_t, uint64_t, __m128, __m128))g_mapOrig)(behaviour, b, c, d, x, y);
	slide(behaviour);
	return result;
}

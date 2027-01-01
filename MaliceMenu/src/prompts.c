/* The button pictures in the game's texts and hints, as keys.
 *
 * The game keeps two lists: the pictures that are on a screen, and what each of them stands for.  Every picture is an
 * object of the screen's movie with a "Main_Button_<number>" in it.  That one is hidden and a key drawn next to it; the
 * controller's comes back as soon as the controller is touched.  Nothing in the game's code is changed. */
#include "prompts.h"

#include <stddef.h>

#include "globals.h"
#include "kbm.h"
#include "keyart.h"
#include "offsets.h"

#define SET ((UiMemberFn)(uintptr_t)GAME_UI_SET_MEMBER)
#define GET ((UiMemberFn)(uintptr_t)GAME_UI_GET_MEMBER)
#define CREATE ((UiCreateFn)(uintptr_t)GAME_UI_CREATE_OBJECT)
#define INVOKE ((UiInvokeFn)(uintptr_t)GAME_UI_INVOKE_METHOD)
#define AT(p, off, type) (*(volatile type*)((uintptr_t)(p) + (off)))
#define RELEASE 0x239cd40 /* (value, its object): one owner less; the game does it before it fills a value again */
#define PICTURES 0xe685040
#define MEANINGS 0xe685070
#define BY_NAME 255 /* instead of a key: the one for the number in the button's name */
#define MOST 128 /* as many as the game has room for */

typedef struct Pool { /* the game's: a slot is in use when the lower 24 bits of its word are all set */
	uintptr_t data;
	uint32_t size, room, used, pad;
	uint64_t next;
	uintptr_t words;
} Pool;
_Static_assert(offsetof(Pool, words) == 0x20, "pool");

static bool good(uintptr_t p)
{
	return p >= 0x400000 && !(p >> 47) && !(p & 7);
}

static void* slot(const Pool* pool, uint32_t i)
{
	if (i >= pool->room || i >= 0x10000 || (((const volatile uint32_t*)pool->words)[i] & 0xffffff) != 0xffffff) return 0;
	return (void*)(pool->data + (uint64_t)i * pool->size);
}
static const Pool* pool_at(uint64_t rva, uint32_t size)
{
	const Pool* pool = (const Pool*)AT(MALICE_GAME_BASE, rva, uintptr_t);
	return good((uintptr_t)pool) && pool->size == size && good(pool->data) && good(pool->words) ? pool : 0;
}

/* ---- values ---- */
#define EMPTY ((UiValue){UINT64_MAX, UINT64_MAX, 0, 0, 0, 0, 0})
static void drop(UiValue* v)
{
	if (v->type & 0x40) ((void (*)(UiValue*, uint64_t))(uintptr_t)(MALICE_GAME_BASE + RELEASE))(v, v->value);
	*v = EMPTY;
}
static UiValue num(double d)
{
	union {
		double d;
		uint64_t u;
	} bits = {.d = d};
	return (UiValue){UINT64_MAX, UINT64_MAX, 0, 5, 0, bits.u, 0};
}
static double number_of(void* movie, uint64_t object, const char* name)
{
	union {
		uint64_t u;
		double d;
	} bits = {0};
	UiValue v = EMPTY;
	if (GET(movie, object, name, &v, 0, 0)) {
		/* whole numbers come as 3 (int) or 4 (uint), only the lower half is written */
		if (v.type == 3) bits.d = (int32_t)v.value;
		if (v.type == 4) bits.d = (uint32_t)v.value;
		if (v.type == 5) bits.u = v.value;
	}
	drop(&v);
	return bits.d;
}
static void set(void* movie, uint64_t object, const char* name, UiValue v)
{
	SET(movie, object, name, &v, 0, 0);
}
static bool child(void* movie, uint64_t parent, int i, UiValue* out)
{
	UiValue at = num(i);
	*out = EMPTY;
	INVOKE(movie, parent, out, "getChildAt", &at, 1);
	return (out->type & 0x4f) == 0x48 || (out->type & 0x4f) == 0x4a;
}
static const char* text_of(const UiValue* v)
{
	if ((v->type & 0xf) != 6 || !v->value) return "";
	const char* text = v->type & 0x40 ? *(const char* const*)(uintptr_t)v->value : (const char*)(uintptr_t)v->value;
	return text ? text : "";
}
/* What comes behind the part, 0 when it is not in the text. */
static const char* find(const char* text, const char* part)
{
	for (; *text; ++text) {
		int i = 0;
		while (part[i] && text[i] == part[i]) ++i;
		if (!part[i]) return text + i;
	}
	return 0;
}

/* ---- one picture ---- */
static const char kHex[] = "0123456789abcdef";
uint32_t g_prSeen[4]; /* swapped, put back, no button found in it, no size */
/* What the child is: 1 the game's button (*key is its number), 2 ours (*key is what it shows), 0 something else. */
static int kind(void* movie, uint64_t object, unsigned* key)
{
	int is = 0;
	UiValue v = EMPTY;
	if (GET(movie, object, "name", &v, 0, 0)) {
		const char* t = text_of(&v);
		if (t[0] == 'm' && t[1] == 'k' && t[2] == '_' && t[3] && t[4]) {
			*key = 0;
			for (int i = 3; i < 5; ++i)
				for (unsigned h = 0; h < 16; ++h)
					if (kHex[h] == t[i]) *key |= h << (i == 3 ? 4 : 0);
			is = 2;
		}
	}
	drop(&v);
	if (is) return is;
	INVOKE(movie, object, &v, "toString", 0, 0);
	const char* button = find(text_of(&v), "Main_Button_");
	if (button) {
		is = 1;
		for (*key = 0; *button >= '0' && *button <= '9' && *key < 1000; ++button) *key = *key * 10 + (unsigned)(*button - '0');
	}
	drop(&v);
	return is;
}

static bool put(void* movie, uint64_t parent, double x, double y, double size, unsigned key)
{
	UiValue shape = EMPTY, pen = EMPTY;
	bool made = CREATE(movie, &shape, "flash.display.Shape", 0, 0, 0) && shape.type &&
	            GET(movie, shape.value, "graphics", &pen, 0, 0) && pen.type;
	if (made) {
		char name[6] = {'m', 'k', '_', kHex[key >> 4 & 15], kHex[key & 15], 0};
		key_draw(movie, &pen, key, size);
		set(movie, shape.value, "x", num(x));
		set(movie, shape.value, "y", num(y));
		set(movie, shape.value, "name", (UiValue){UINT64_MAX, UINT64_MAX, 0, 6, 0, (uintptr_t)name, 0});
		INVOKE(movie, parent, 0, "addChild", &shape, 1);
	}
	drop(&pen);
	drop(&shape);
	return made;
}

static bool add(void* movie, uint64_t parent, UiValue* theirs, unsigned key)
{
	/* The game's pictures are 64 x 64 from their corner, put with their middle on the place of the hint.  Do not ask for
	 * getBounds: it answers with a flash.geom.Rectangle, which most screens never load, and follows a null pointer. */
	double w = 64 * number_of(movie, theirs->value, "scaleX"), h = 64 * number_of(movie, theirs->value, "scaleY");
	double x = number_of(movie, theirs->value, "x"), y = number_of(movie, theirs->value, "y");
	if (!(w > 2 && h > 2 && w < 2000 && h < 2000)) {
		++g_prSeen[3];
		return false;
	}
	return put(movie, parent, x + w / 2, y + h / 2, h, key);
}

/* In a text ("Hold L2 to ...", top left) the picture is the button itself, with nothing around it (0x3785b5f makes it):
 * what is in it is hidden and the key goes in there, so that it stays in its place in the line. */
static bool inside(void* movie, uint64_t button, unsigned key)
{
	int count = (int)number_of(movie, button, "numChildren"), ours = -1;
	unsigned shows = 0;
	if (count < 1 || count > 32) return false;
	for (int i = 0; i < count; ++i) {
		UiValue v;
		unsigned other = 0;
		if (child(movie, button, i, &v)) {
			if (kind(movie, v.value, &other) == 2) ours = i, shows = other;
			else set(movie, v.value, "visible", (UiValue){UINT64_MAX, UINT64_MAX, 0, 2, 0, !key, 0});
		}
		drop(&v);
	}
	if (ours >= 0 && shows == key) return true;
	if (ours >= 0) {
		UiValue at = num(ours), gone = EMPTY;
		INVOKE(movie, button, &gone, "removeChildAt", &at, 1);
		drop(&gone);
	}
	/* wide keys a little smaller, words are close on both sides */
	return !key || put(movie, button, 32, 32, key_wide(key) ? 48 : 64, key);
}

/* key 0: the controller's picture again.  false: there was no button in it (yet). */
static bool swap(void* movie, uint64_t parent, unsigned key, int depth)
{
	int count = (int)number_of(movie, parent, "numChildren"), ours = -1, button = -1;
	unsigned shows = 0, number = 0;
	bool done = false;
	if (count < 1 || count > 32) return false;
	for (int i = 0; i < count; ++i) {
		UiValue v;
		if (child(movie, parent, i, &v)) {
			unsigned other = 0;
			int is = kind(movie, v.value, &other);
			if (is == 2) ours = i, shows = other;
			else if (is) button = i, number = other;
			else if (depth < 5) done |= swap(movie, v.value, key, depth + 1);
		}
		drop(&v);
	}
	if (key == BY_NAME && button >= 0) key = kbm_picture(number, false);
	if (ours >= 0 && (button < 0 || shows != key)) {
		UiValue at = num(ours), gone = EMPTY;
		INVOKE(movie, parent, &gone, "removeChildAt", &at, 1);
		drop(&gone);
		if (button > ours) --button;
		ours = -1;
	}
	if (button < 0) return done;
	UiValue theirs;
	if (child(movie, parent, button, &theirs)) {
		done = !key || ours >= 0 || add(movie, parent, &theirs, key);
		if (done) set(movie, theirs.value, "visible", (UiValue){UINT64_MAX, UINT64_MAX, 0, 2, 0, !key, 0});
	}
	drop(&theirs);
	return done;
}

/* Hints of the game's menus, where the keys do something else than outside. */
static bool menu_action(uint32_t action)
{
	static const uint32_t known[] = {
	    0xc7b5340a, /* INPUT_FRONTEND_ACCEPT */
	    0x156f7119, /* INPUT_FRONTEND_CANCEL */
	    0x6db8c62f, /* INPUT_FRONTEND_X */
	    0x7c0162c0, /* INPUT_FRONTEND_Y */
	    0xe885ef16, /* INPUT_FRONTEND_LB */
	    0x17bec168, /* INPUT_FRONTEND_RB */
	    0x6319db71, /* INPUT_FRONTEND_UP */
	    0x05ca7c52, /* INPUT_FRONTEND_DOWN */
	    0xa65ebab4, /* INPUT_FRONTEND_LEFT */
	    0xdeb34313, /* INPUT_FRONTEND_RIGHT */
	    0x171910dc, /* INPUT_FRONTEND_SELECT */
	};
	for (unsigned i = 0; i < sizeof known / sizeof known[0]; ++i)
		if (known[i] == action) return true;
	return false;
}

void prompts_tick(uintptr_t view)
{
	static uint64_t objects[MOST];
	static struct {
		uint8_t key, wait, tries;
	} at[MOST];
	static bool was;
	bool want = g_kmOn && g_kmUsed && !g_gone;
	if (!want && !was) return;
	const Pool *pictures = pool_at(PICTURES, 0x20), *meanings = pool_at(MEANINGS, 0x58);
	if (!pictures || !meanings) return;
	uintptr_t holder = AT(view, 0xc0, uintptr_t);
	void* movie = good(holder) ? (void*)AT(holder, 0x18, uintptr_t) : 0;
	if (!movie) return;
	was = true; /* from now on also to put things back */
	for (uint32_t i = 0; i < pictures->room && i < MOST; ++i) {
		const uint8_t* picture = slot(pictures, i);
		if (!picture) {
			objects[i] = 0;
			continue;
		}
		uintptr_t link = AT(picture, 8, uintptr_t), screen = good(link) ? AT(link, 0x38, uintptr_t) : 0;
		if (!good(screen) || AT(screen, 0x20, uintptr_t) != view) continue;
		uintptr_t node = AT(link, 0x30, uintptr_t);
		if (!good(node) || (AT(node, 0x28, uint32_t) & 0x4f) != 0x4a) continue;
		uint64_t object = AT(node, 0x30, uint64_t);
		if (!good(object)) continue;
		/* The pictures in texts ("Hold L2 to ...", top left) have no meaning in the list, their index is -1. */
		const uint8_t* meaning = slot(meanings, AT(picture, 0x18, uint32_t));
		unsigned key = !want ? 0 : meaning ? kbm_picture(AT(meaning, 0, uint32_t), menu_action(AT(meaning, 8, uint32_t))) : BY_NAME;
		if (objects[i] != object) {
			objects[i] = object;
			at[i].key = 0;
			at[i].wait = at[i].tries = 0;
			if (!key) continue;
		} else if (at[i].key == key) {
			/* the game may have made the picture anew */
			if (!key || at[i].wait--) continue;
		}
		if (at[i].key != key) at[i].tries = 0;
		at[i].key = (uint8_t)key;
		unsigned number = 0;
		bool itself = !meaning && kind(movie, object, &number) == 1;
		if (itself ? inside(movie, object, want ? kbm_picture(number, false) : 0) : swap(movie, object, key, 0)) {
			at[i].wait = 20;
			++g_prSeen[!key];
		} else {
			if (at[i].tries < 20) ++at[i].tries;
			at[i].wait = at[i].tries < 20 ? 1 : 60;
			++g_prSeen[2];
		}
	}
}

/* Nothing is kept from one picture to the next: the screen may be gone by then. */
bool prompts_arrow(uintptr_t view, bool on, float x, float y)
{
	static const char kName[] = "mk_pointer";
	uintptr_t holder = AT(view, 0xc0, uintptr_t);
	void* movie = good(holder) ? (void*)AT(holder, 0x18, uintptr_t) : 0;
	UiValue root = EMPTY, arrow = EMPTY, pen = EMPTY, name = {UINT64_MAX, UINT64_MAX, 0, 6, 0, (uintptr_t)kName, 0};
	if (!movie) return false;
	bool done = false;
	if (((UiCreateFn)(uintptr_t)GAME_UI_FIND_OBJECT)(movie, &root, "root", 0, 0, 0) && root.type & 0x40 && root.value) {
		INVOKE(movie, root.value, &arrow, "getChildByName", &name, 1);
		done = arrow.value && (arrow.type & 0x4f) >= 0x48; /* not found: an object that is null */
		if (!done && on) {
			drop(&arrow);
			done = CREATE(movie, &arrow, "flash.display.Shape", 0, 0, 0) && arrow.type &&
			       GET(movie, arrow.value, "graphics", &pen, 0, 0) && pen.type;
			if (done) {
				key_arrow(movie, &pen);
				set(movie, arrow.value, "name", name);
			}
			drop(&pen);
		}
		if (done) {
			if (on) {
				set(movie, arrow.value, "x", num(x));
				set(movie, arrow.value, "y", num(y));
				/* each time: the game puts its own parts on top again and again, and the arrow would end up under all of them */
				INVOKE(movie, root.value, 0, "addChild", &arrow, 1);
			}
			set(movie, arrow.value, "visible", (UiValue){UINT64_MAX, UINT64_MAX, 0, 2, 0, on, 0});
		}
	}
	drop(&arrow);
	drop(&root);
	return done;
}

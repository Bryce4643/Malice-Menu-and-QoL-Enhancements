/* Search (R3), favorites (Triangle) and hotkeys (Square).
 * The pad thread changes things here, the picture thread only reads: lists are built aside and
 * then switched over, and no other page's state is touched while a row is looked up. */
#include "finder.h"
#include "kbm.h"
#include "globals.h"
#include "items.h"
#include "pad.h"
#include "runtime.h"
#include "tables.h"

#define L3 0x2u
#define R3 0x4u
#define TRIANGLE 0x1000u
#define CIRCLE 0x2000u
#define CROSS 0x4000u
#define SQUARE 0x8000u
#define TOUCHPAD 0x100000u
#define ANY_BUTTON (0xfffeu | TOUCHPAD)
#define MARKS_MAGIC 0x4b52414du /* "MARK" */

MarkMail g_marks = {.magic = MARKS_MAGIC, .version = 1};
volatile int32_t g_kbOpen, g_kbKey;
char g_kbText[25];
volatile int32_t g_hkState, g_hkShown;
uint32_t g_hkHeld, g_hkOld;
char g_hkName[96], g_hkNote[96];
volatile int32_t g_toastN, g_toastOn;
char g_toastText[96];
const char kKeys[41] = "1234567890QWERTYUIOPASDFGHJKL'ZXCVBNM-&.";

static RowRef s_hit[2][HITS];
static int s_hits[2];
static volatile int s_side;
static int32_t* s_value[HOTKEYS];
static bool s_held[HOTKEYS];

int64_t finder_ms(void)
{
	int64_t tv[2] = {0};
	if (!g_fnGettimeofday || ((int (*)(int64_t*, void*))g_fnGettimeofday)(tv, 0)) return 0;
	return tv[0] * 1000 + tv[1] / 1000;
}

static char* add(char* out, const char* text)
{
	while (*text) *out++ = *text++;
	*out = 0;
	return out;
}
static void copy(char* out, unsigned size, const char* text) /* also onto itself */
{
	unsigned i = 0;
	while (text[i] && i + 1 < size) ++i;
	while (i && (text[i] & 0xc0) == 0x80) --i; /* never half a character */
	for (unsigned j = 0; j < i; ++j) out[j] = text[j];
	out[i] = 0;
}

/* ---- rows by reference ---- */
static const struct {
	uint8_t page, lists;
	const char* what;
} kLists[] = {{39, 24, "Vehicle"}, {49, 14, "Weapon"}, {13, 48, "Teleport"}, {15, 26, "Teleport"},
              {18, MODEL_CATS, "Model"},   {51, 17, "Animation"}, {55, 19, "Object"}, {35, 3, "Screen effect"}};
#define LISTS (sizeof kLists / sizeof kLists[0])

static int list_of(int page)
{
	for (unsigned i = 0; i < LISTS; ++i)
		if (kLists[i].page == page) return (int)i;
	return -1;
}

static int weapon_first(int group)
{
	int first = 0;
	while (first < 111 && (int)kWeapons[first].group != group) ++first;
	return first;
}

static int rows_of(int page, int ctx)
{
	switch (page) {
	case 13: return kPlaceCats[ctx].count;
	case 15: return kSecretCats[ctx].count;
	case 18: return kModelCats[ctx].count;
	case 35: return (int)kFxLists[ctx].count;
	case 39: return kVehClass[ctx].count;
	case 51: return kAnimGroup[ctx].count;
	case 55: return kObjGroup[ctx].count;
	case 49: {
		int n = 0;
		for (int i = 0; i < 111; ++i) n += (int)kWeapons[i].group == ctx;
		return n;
	}
	default: return page >= 0 && page < PAGES && kPages[page].items ? (int)kPages[page].count : 0;
	}
}

/* The row's own text, which does not depend on the game's language or on what the game has loaded. */
static const char* plain_text(int page, int ctx, int index)
{
	switch (page) {
	case 13: return kPlaceText + kPlaces[kPlaceCats[ctx].first + index].text_offset;
	case 15: return kSecretText + kSecrets[kSecretCats[ctx].first + index].text_offset;
	case 18: return kModelText + kModels[kModelCats[ctx].first + index].text_offset;
	case 35: return kPostFxText + kFxLists[ctx].rows[index].text_offset;
	case 39: {
		int n = kVehClass[ctx].first + index;
		return kVehName[n] ? kVehName[n] : kVeh[n].text_offset ? kVehText + kVeh[n].text_offset : "";
	}
	case 49: return kWeapons[weapon_first(ctx) + index].label;
	case 51: return kAnimList[kAnimGroup[ctx].first + index].label;
	case 55: return kObjectText + kObjects[kObjGroup[ctx].first + index].text_offset;
	default: return kPages[page].items[index].label;
	}
}

static uint32_t hash_of(const char* text)
{
	uint32_t h = 2166136261u;
	while (*text) h = (h ^ (uint8_t)*text++) * 16777619u;
	return h ? h : 1;
}

/* As get_item, for any list whether or not it is the one that is open. */
static bool row_at(const RowRef* row, MenuItem* item, char* label)
{
	int page = row->page, ctx = row->ctx, index = row->index, list = list_of(page);
	if (list < 0) {
		if (page >= PAGES || !kPages[page].items || (unsigned)index >= kPages[page].count) return false;
		*item = kPages[page].items[index];
		return true;
	}
	if ((unsigned)ctx >= kLists[list].lists || (unsigned)index >= (unsigned)rows_of(page, ctx)) return false;
	*item = (MenuItem){.label = label};
	switch (page) {
	case 13:
	case 15:
		item->action = page == 13 ? 13 : 14;
		item->arg = (page == 13 ? kPlaceCats : kSecretCats)[ctx].first + index;
		place_text(label, &(page == 13 ? kPlaces : kSecrets)[item->arg]);
		break;
	case 18:
		item->action = 16;
		item->arg = kModelCats[ctx].first + index;
		add(label, game_name(kModels[item->arg].label_hash, plain_text(page, ctx, index)));
		break;
	case 35: item->action = 23; item->arg = index; item->label = plain_text(page, ctx, index); break;
	case 39: {
		item->action = 25;
		item->arg = kVehClass[ctx].first + index;
		const char* text = plain_text(page, ctx, index);
		if (*text)
			item->label = text;
		else if ((text = lbl_text(kVeh[item->arg].hash)))
			add(label, text);
		else
			hexapp(add(label, "Vehicle "), kVeh[item->arg].hash);
		break;
	}
	case 49: item->action = 33; item->arg = 100 + weapon_first(ctx) + index; item->label = plain_text(page, ctx, index); break;
	case 51: item->action = 35; item->arg = kAnimGroup[ctx].first + index + 2; item->label = plain_text(page, ctx, index); break;
	default: item->action = 36; item->arg = kObjGroup[ctx].first + index + 1; item->label = plain_text(page, ctx, index); break;
	}
	return true;
}

static int list_open(int page)
{
	switch (page) {
	case 13: return g_placeCat;
	case 15: return g_secretCat;
	case 18: return g_modelCat;
	case 35: return g_fxList;
	case 39: return g_vehClass;
	case 49: return g_wpGroup;
	case 51: return g_anGroup;
	case 55: return g_obGroup;
	default: return 0;
	}
}

/* Not the headings, the lines that only show something, the main menu or lists the game makes. */
static bool todo_row(int page, int index)
{
	const MenuItem* item = &kPages[page].items[index];
	return item->type == 0 && item->action == MENU_TODO;
}

static bool ref_of(int page, int index, RowRef* out)
{
	if (index < 0) return false;
	if (page == PAGE_SEARCH) {
		int side = s_side;
		if (index < 1 || index > s_hits[side]) return false;
		*out = s_hit[side][index - 1];
		return out->page != 0;
	}
	if (page == PAGE_FAVORITES) {
		if (index >= g_marks.favorites) return false;
		*out = g_marks.favorite[index];
		return true;
	}
	int ctx = list_open(page);
	if (!page || page == 68 || page == 75 || page >= PAGES || index >= rows_of(page, ctx)) return false;
	if (list_of(page) < 0 && (kPages[page].items[index].type == 5 || kPages[page].items[index].type == 6)) return false;
	if (list_of(page) < 0 && todo_row(page, index)) return false;
	*out = (RowRef){hash_of(plain_text(page, ctx, index)), (uint8_t)page,
	                list_of(page) < 0 ? kPages[page].items[index].type : 0, (int16_t)ctx, index};
	return true;
}

static bool same_row(const RowRef* a, const RowRef* b)
{
	return a->key == b->key && a->page == b->page && a->ctx == b->ctx && a->index == b->index;
}

/* The file may be from another version of the menu: look where the row was, then everywhere. */
static bool still_there(RowRef* row)
{
	int list = list_of(row->page);
	if ((list < 0 || ((unsigned)row->ctx < kLists[list].lists)) && row->ctx >= 0 && row->index >= 0 &&
	    row->index < rows_of(row->page, row->ctx) && hash_of(plain_text(row->page, row->ctx, row->index)) == row->key &&
	    (list >= 0 || kPages[row->page].items[row->index].type == row->type))
		return true;
	RowRef found = {0};
	int matches = 0;
	if (list >= 0) {
		for (int ctx = 0; ctx < kLists[list].lists && !matches; ++ctx)
			for (int i = 0, n = rows_of(row->page, ctx); i < n && !matches; ++i)
				if (hash_of(plain_text(row->page, ctx, i)) == row->key) {
					found = (RowRef){row->key, row->page, row->type, (int16_t)ctx, i};
					matches = 1;
				}
	} else {
		for (unsigned p = 0; p < sizeof kFindPages; ++p)
			for (int i = 0, n = rows_of(kFindPages[p], 0); i < n; ++i)
				if (kPages[kFindPages[p]].items[i].type == row->type && hash_of(plain_text(kFindPages[p], 0, i)) == row->key) {
					found = (RowRef){row->key, kFindPages[p], row->type, 0, i};
					++matches;
				}
	}
	if (matches == 1) *row = found; /* a name that now exists twice is not guessed */
	return matches == 1;
}

/* ---- the menu's own buttons ---- */
#define OPEN_SLOT (HOTKEYS - 1) /* so there are 23 hotkeys */
#define OPEN_MARK 0x4e45504fu
#define OPEN_USUAL (L3 | SQUARE)
volatile int32_t g_hkOpen;

static bool can_open(uint32_t b)
{
	return (b & (b - 1)) && !(b & ~(ANY_BUTTON & ~TOUCHPAD)); /* two or more, no touchpad */
}

uint32_t open_combo(void)
{
	const Hotkey* own = &g_marks.hotkey[OPEN_SLOT];
	return own->row.key == OPEN_MARK && own->row.page == 255 && can_open(own->buttons) ? own->buttons : OPEN_USUAL;
}

static void open_text(void)
{
	char text[96];
	buttons_text(text, open_combo());
	copy(g_openText, sizeof g_openText, text);
}

const char* open_hello(void)
{
	static const struct {
		uint32_t bit;
		const char* icon;
	} icons[] = {{0x400, "LB"},      {0x100, "LT"},       {L3, "LS"},           {0x800, "RB"},        {0x200, "RT"},
	             {R3, "RS"},         {0x10, "PAD_UP"},    {0x40, "PAD_DOWN"},   {0x80, "PAD_LEFT"},   {0x20, "PAD_RIGHT"},
	             {CROSS, "RDOWN"},   {CIRCLE, "RRIGHT"},  {SQUARE, "RLEFT"},    {TRIANGLE, "RUP"}};
	static char text[320];
	uint32_t buttons = open_combo();
	char* out = add(text, "Malice Menu loaded!~n~Press ");
	const char* plus = "";
	for (unsigned i = 0; i < sizeof icons / sizeof icons[0]; ++i)
		if (buttons & icons[i].bit) {
			out = add(add(add(add(out, plus), "~INPUT_SCRIPT_"), icons[i].icon), "~");
			plus = " + ";
		}
	if (buttons & 8) out = add(add(out, plus), "Options");
	add(out, "~n~Created by Bryce4643");
	return text;
}

/* ---- favorites and hotkeys ---- */
static void values_find(void)
{
	for (int i = 0; i < HOTKEYS; ++i) {
		MenuItem item;
		char label[256];
		int32_t* value = 0;
		if (i < g_marks.hotkeys && row_at(&g_marks.hotkey[i].row, &item, label) && item.type == 2) value = item.value;
		s_value[i] = value;
	}
}

static void marks_changed(void)
{
	values_find();
	__atomic_fetch_add(&g_marks.changed, 1, __ATOMIC_SEQ_CST);
	++g_rev;
}

/* Once, when the helper has put the file in place (or after a while without a helper). */
static bool marks_ready(void)
{
	static bool ready;
	if (ready) return true;
	if (!g_marks.loaded && (uint32_t)g_frame < 1200) return false;
	ready = true;
	if (g_marks.magic != MARKS_MAGIC || g_marks.version != 1 || (unsigned)g_marks.favorites > FAVORITES ||
	    (unsigned)g_marks.hotkeys > HOTKEYS)
		g_marks.favorites = g_marks.hotkeys = 0;
	int n = 0;
	for (int i = 0; i < g_marks.favorites; ++i)
		if (still_there(&g_marks.favorite[i])) g_marks.favorite[n++] = g_marks.favorite[i];
	g_marks.favorites = n;
	n = 0;
	for (int i = 0; i < g_marks.hotkeys; ++i)
		if (n < OPEN_SLOT && g_marks.hotkey[i].buttons && (g_marks.hotkey[i].row.type == 2 || !g_marks.hotkey[i].row.type) && still_there(&g_marks.hotkey[i].row))
			g_marks.hotkey[n++] = g_marks.hotkey[i];
	g_marks.hotkeys = n;
	values_find();
	open_text();
	++g_rev;
	return true;
}

static int favorite_at(const RowRef* row)
{
	for (int i = 0; i < g_marks.favorites; ++i)
		if (same_row(&g_marks.favorite[i], row)) return i;
	return -1;
}

bool row_favorite(int page, int index)
{
	RowRef row;
	return g_marks.favorites && ref_of(page, index, &row) && favorite_at(&row) >= 0;
}

bool finder_can(int page, int index)
{
	RowRef row;
	return ref_of(page, index, &row);
}

uint32_t row_hotkey_at(int page, int index)
{
	RowRef row;
	if (!g_marks.hotkeys || !ref_of(page, index, &row)) return 0;
	for (int i = 0; i < g_marks.hotkeys && i < HOTKEYS; ++i)
		if (same_row(&g_marks.hotkey[i].row, &row)) return g_marks.hotkey[i].buttons;
	return 0;
}

/* Switches and buttons.  Not a button that acts on whatever was last opened, or that waits for the menu. */
static bool hotkey_fits(const RowRef* row)
{
	MenuItem item;
	char label[256];
	if (!row_at(row, &item, label)) return false;
	if (item.type == 2) return true;
	return item.type == 0 && row->page != PAGE_LOOK && item.action != 53 && item.action != 54;
}

bool finder_can_hotkey(int page, int index)
{
	RowRef row;
	return ref_of(page, index, &row) && hotkey_fits(&row);
}

uint32_t row_hotkey(const int32_t* value)
{
	for (int i = 0; value && i < g_marks.hotkeys && i < HOTKEYS; ++i)
		if (s_value[i] == value) return g_marks.hotkey[i].buttons;
	return 0;
}

char* buttons_text(char* out, uint32_t buttons)
{
	static const struct {
		uint32_t bit;
		const char* name;
	} names[] = {{0x400, "L1"},   {0x100, "L2"},       {L3, "L3"},           {0x800, "R1"},     {0x200, "R2"},
	             {R3, "R3"},      {0x10, "Up"},        {0x40, "Down"},       {0x80, "Left"},    {0x20, "Right"},
	             {CROSS, "X"},    {CIRCLE, "Circle"},  {SQUARE, "Square"},   {TRIANGLE, "Triangle"},
	             {8, "Options"},  {TOUCHPAD, "Touchpad"}};
	bool some = false;
	*out = 0;
	for (unsigned i = 0; i < sizeof names / sizeof names[0]; ++i) {
		if (!(buttons & names[i].bit)) continue;
		if (some) out = add(out, " + ");
		out = add(out, names[i].name);
		some = true;
	}
	return out;
}

static void favorite_toggle(void)
{
	RowRef row;
	if (!marks_ready() || !ref_of(g_page, g_sel, &row)) {
		sound_hash(0xc9206cac);
		return;
	}
	int at = favorite_at(&row);
	if (at >= 0) {
		for (int i = at; i + 1 < g_marks.favorites; ++i) g_marks.favorite[i] = g_marks.favorite[i + 1];
		--g_marks.favorites;
	} else if (g_marks.favorites < FAVORITES)
		g_marks.favorite[g_marks.favorites++] = row;
	else {
		sound_hash(0xc9206cac);
		return;
	}
	marks_changed();
	if (g_page == PAGE_FAVORITES) {
		int count = page_items(PAGE_FAVORITES);
		go(PAGE_FAVORITES, g_sel < count ? g_sel : count - 1);
		++g_rev;
	}
	sound_hash(at >= 0 ? 0x37418674 : 0x45021b6f);
}

/* ---- setting a hotkey ---- */
static RowRef s_hkRow;
static uint32_t s_hkAll;
static int64_t s_hkEnd;

static void hotkey_ask(void)
{
	MenuItem item;
	char label[256];
	if (!marks_ready() || !ref_of(g_page, g_sel, &s_hkRow) || !hotkey_fits(&s_hkRow) || !row_at(&s_hkRow, &item, label)) {
		sound_hash(0xc9206cac);
		return;
	}
	g_hkOpen = 0;
	copy(g_hkName, sizeof g_hkName, item.label);
	g_hkOld = row_hotkey_at(g_page, g_sel);
	g_hkNote[0] = 0;
	g_hkHeld = s_hkAll = 0;
	s_hkEnd = 0;
	g_hkState = HK_RELEASE; /* Square is still down */
	++g_hkShown;
	sound_hash(0x45021b6f);
}

static void hotkey_drop(int at)
{
	for (int i = at; i + 1 < g_marks.hotkeys; ++i) g_marks.hotkey[i] = g_marks.hotkey[i + 1];
	--g_marks.hotkeys;
}

static void hotkey_end(const char* note, bool good)
{
	copy(g_hkNote, sizeof g_hkNote, note);
	g_hkState = HK_DONE;
	s_hkEnd = finder_ms() + 1300;
	++g_hkShown;
	sound_hash(good ? 0x45021b6f : 0x37418674);
}

static void hotkey_set(uint32_t buttons)
{
	char note[96];
	char* out = add(note, "Set");
	for (int i = g_marks.hotkeys - 1; i >= 0; --i) {
		bool mine = same_row(&g_marks.hotkey[i].row, &s_hkRow);
		if (!mine && g_marks.hotkey[i].buttons != buttons) continue;
		if (!mine) { /* one press, one thing */
			char name[48];
			copy(name, sizeof name, plain_text(g_marks.hotkey[i].row.page, g_marks.hotkey[i].row.ctx, g_marks.hotkey[i].row.index));
			add(add(out, ". No longer on: "), name);
		}
		hotkey_drop(i);
	}
	if (g_marks.hotkeys >= OPEN_SLOT) {
		marks_changed();
		hotkey_end("All 23 hotkeys are in use", false);
		return;
	}
	g_marks.hotkey[g_marks.hotkeys++] = (Hotkey){s_hkRow, buttons};
	marks_changed();
	g_hkHeld = buttons;
	hotkey_end(note, true);
}

void open_ask(void)
{
	if (!marks_ready()) {
		sound_hash(0xc9206cac);
		return;
	}
	g_hkOpen = 1;
	copy(g_hkName, sizeof g_hkName, "Open and close the menu");
	g_hkOld = open_combo();
	g_hkNote[0] = 0;
	g_hkHeld = s_hkAll = 0;
	s_hkEnd = 0;
	g_hkState = HK_RELEASE;
	++g_hkShown;
	sound_hash(0x45021b6f);
}

static void hotkey_again(const char* why, int64_t now)
{
	copy(g_hkNote, sizeof g_hkNote, why);
	g_hkHeld = s_hkAll = 0;
	s_hkEnd = now + 8000;
	++g_hkShown;
	sound_hash(0xc9206cac);
}

static void open_set(uint32_t buttons)
{
	for (int i = g_marks.hotkeys - 1; i >= 0; --i) /* one press, one thing */
		if ((g_marks.hotkey[i].buttons & buttons) == buttons) hotkey_drop(i);
	g_marks.hotkey[OPEN_SLOT] = (Hotkey){{OPEN_MARK, 255, 0, 0, 0}, buttons};
	marks_changed();
	open_text();
	g_hkHeld = buttons;
	hotkey_end("Set", true);
}

static void hotkey_listen(const FinderPad* pad)
{
	int64_t now = finder_ms();
	uint32_t held = pad->now & ANY_BUTTON;
	if (g_hkState == HK_DONE) {
		if (now >= s_hkEnd && !held) {
			g_hkState = HK_OFF;
			++g_hkShown;
		}
		return;
	}
	if (g_hkState == HK_RELEASE) {
		if (held) return;
		g_hkState = HK_LISTEN;
		s_hkAll = 0;
		s_hkEnd = now + 8000;
		return;
	}
	if (held) {
		if (g_hkHeld != (s_hkAll | held)) ++g_hkShown;
		s_hkAll |= held;
		g_hkHeld = s_hkAll;
		return;
	}
	if (!s_hkAll) {
		if (now >= s_hkEnd) hotkey_end("Nothing changed", false);
		return;
	}
	if (g_hkOpen) {
		if (s_hkAll == TOUCHPAD)
			open_set(OPEN_USUAL);
		else if (can_open(s_hkAll))
			open_set(s_hkAll);
		else
			hotkey_again("Use two or more buttons, not the touchpad", now);
		return;
	}
	if (s_hkAll == TOUCHPAD) {
		bool had = false;
		for (int i = g_marks.hotkeys - 1; i >= 0; --i)
			if (same_row(&g_marks.hotkey[i].row, &s_hkRow)) {
				hotkey_drop(i);
				had = true;
			}
		if (had) marks_changed();
		g_hkHeld = 0;
		hotkey_end(had ? "Hotkey removed" : "Nothing changed", false);
	} else if ((s_hkAll & open_combo()) == open_combo()) {
		hotkey_again("Those open the menu. Pick other ones.", now);
	} else
		hotkey_set(s_hkAll);
}

/* The game does not see a combination; a single button still does what it always did. */
void finder_say(const char* text)
{
	copy(g_toastText, sizeof g_toastText, text);
	g_toastOn = 2;
	__atomic_fetch_add(&g_toastN, 1, __ATOMIC_SEQ_CST);
}

/* A button's hotkey: as Cross on its row. */
static void press(const RowRef* row)
{
	static char label[256]; /* the item may point into it */
	MenuItem item;
	label[0] = 0;
	if (!row_at(row, &item, label) || item.type) return;
	if (row->page == 35) g_fxList = row->ctx;
	finder_say(plain_text(row->page, row->ctx, row->index));
	run_action(&item);
}

static void hotkeys_run(const FinderPad* pad, uint32_t* game)
{
	bool down[HOTKEYS] = {false}, able = pad->usable && !g_open && !g_introPlay;
	int count = g_marks.hotkeys;
	for (int i = 0; i < count; ++i) {
		uint32_t want = g_marks.hotkey[i].buttons;
		down[i] = want && (pad->now & want) == want;
	}
	for (int i = 0; i < count; ++i) {
		uint32_t want = g_marks.hotkey[i].buttons;
		bool covered = false; /* L1 + X is not also X */
		for (int j = 0; j < count; ++j)
			covered |= down[j] && g_marks.hotkey[j].buttons != want && (g_marks.hotkey[j].buttons & want) == want;
		if (able && down[i] && !covered) {
			if (want & (want - 1)) *game &= ~want;
			if (!s_held[i] && !g_marks.hotkey[i].row.type) {
				press(&g_marks.hotkey[i].row);
			} else if (!s_held[i] && value_off(s_value[i])) {
				finder_say("Not available on store copies");
				sound_hash(0xc9206cac);
			} else if (!s_held[i] && s_value[i]) {
				int32_t on = !*s_value[i];
				*s_value[i] = on;
				++g_valRev;
				copy(g_toastText, sizeof g_toastText, plain_text(g_marks.hotkey[i].row.page, 0, g_marks.hotkey[i].row.index));
				g_toastOn = on;
				__atomic_fetch_add(&g_toastN, 1, __ATOMIC_SEQ_CST);
				sound_hash(on ? 0x45021b6f : 0x37418674);
			}
		}
		s_held[i] = down[i];
	}
	for (int i = count; i < HOTKEYS; ++i) s_held[i] = false;
}

/* ---- search ---- */
static char low(char c)
{
	return c >= 'A' && c <= 'Z' ? (char)(c + 32) : c;
}
/* 0 no, 1 somewhere, 2 at the start of a word, 3 at the start of the name.  Every word must be there. */
static int match(const char* text, const char* query)
{
	int best = 3;
	bool any = false;
	while (*query) {
		if (*query == ' ') {
			++query;
			continue;
		}
		int length = 0, found = 0;
		while (query[length] && query[length] != ' ') ++length;
		for (const char* at = text; *at && found < 3; ++at) {
			int i = 0;
			while (i < length && low(at[i]) == low(query[i])) ++i;
			if (i < length) continue;
			char before = at == text ? 0 : low(at[-1]);
			bool word = !((before >= 'a' && before <= 'z') || (before >= '0' && before <= '9') || (before & 0x80));
			int grade = at == text ? 3 : word ? 2 : 1;
			if (grade > found) found = grade;
		}
		if (!found) return 0;
		if (found < best) best = found;
		any = true;
		query += length;
	}
	return any ? best : 0;
}

/* A switch that is on two pages (First person with touchpad) is found once. */
static bool found_before(const RowRef* hit, int count, int page, int index)
{
	const MenuItem* item = &kPages[page].items[index];
	if (item->type != 2 || !item->value) return false;
	for (int i = 0; i < count; ++i)
		if (hit[i].type == 2 && kPages[hit[i].page].items[hit[i].index].value == item->value) return true;
	return false;
}

/* The menu's own rows first, then the long lists; better matches first within each. */
static void search_run(void)
{
	int side = !s_side, n = 0;
	for (int lists = 0; lists < 2; ++lists)
		for (int grade = 3; grade && n < HITS; --grade)
			for (unsigned p = 0; p < (lists ? LISTS : sizeof kFindPages); ++p) {
				int page = lists ? kLists[p].page : kFindPages[p], groups = lists ? kLists[p].lists : 1;
				for (int ctx = 0; ctx < groups; ++ctx)
					for (int i = 0, rows = rows_of(page, ctx); i < rows && n < HITS; ++i) {
						uint8_t type = lists ? 0 : kPages[page].items[i].type;
						if (type == 5 || type == 6 || (!lists && todo_row(page, i))) continue;
						const char* text = plain_text(page, ctx, i);
						if (match(text, g_kbText) == grade && (lists || !found_before(s_hit[side], n, page, i)))
							s_hit[side][n++] = (RowRef){hash_of(text), (uint8_t)page, type, (int16_t)ctx, i};
					}
			}
	s_hits[side] = n;
	__atomic_store_n(&s_side, side, __ATOMIC_SEQ_CST);
	g_sel = g_first = 0;
	++g_rev;
}

static void search_open(void)
{
	if (g_page != PAGE_SEARCH) {
		if (g_depth < 8) {
			g_stackPage[g_depth] = g_page;
			g_stackSel[g_depth] = g_sel;
			++g_depth;
		}
		g_kbText[0] = 0;
		g_kbKey = 0;
		go(PAGE_SEARCH, 0);
		search_run();
	} else
		go(PAGE_SEARCH, 0);
	g_kbOpen = 1;
	++g_rev;
	sound_hash(0x45021b6f);
}

static void keyboard(const FinderPad* pad)
{
	static uint32_t dir;
	static int frames;
	int length = 0;
	while (g_kbText[length]) ++length;
	if (pad->pressed & (CIRCLE | R3 | 8)) {
		g_kbOpen = 0;
		if (s_hits[s_side]) go(PAGE_SEARCH, 1);
		++g_rev;
		sound_hash(0x37418674);
		return;
	}
	char type = pad->pressed & CROSS ? kKeys[g_kbKey] : pad->pressed & TRIANGLE ? ' ' : 0;
	int key = __atomic_exchange_n(&g_kmType, 0, __ATOMIC_ACQ_REL); /* typed on a real keyboard */
	for (const char* c = kKeys; key && *c; ++c)
		if (low(*c) == low((char)key)) type = *c;
	if (key == ' ') type = ' ';
	if (type == ' ' && (!length || g_kbText[length - 1] == ' ')) type = 0;
	if (type && length < (int)sizeof g_kbText - 1) {
		g_kbText[length + 1] = 0;
		g_kbText[length] = type;
		search_run();
		sound_hash(0x5e1d47a4);
	} else if ((pad->pressed & SQUARE || key == 8) && length) {
		g_kbText[length - 1] = 0;
		search_run();
		sound_hash(0x5e1d47a4);
	}
	uint32_t held = pad->now & 0xf0;
	frames = held == dir ? frames + 1 : 0;
	dir = held;
	if (!held || (frames && (frames < 14 || frames % 4))) return;
	int x = g_kbKey % 10, y = g_kbKey / 10;
	if (held & 0x20) x = (x + 1) % 10;
	if (held & 0x80) x = (x + 9) % 10;
	if (held & 0x40) y = (y + 1) % 4;
	if (held & 0x10) y = (y + 3) % 4;
	g_kbKey = y * 10 + x;
	sound_hash(0xa36048b4);
}

/* ---- the two pages ---- */
int finder_items(int page)
{
	int n = page == PAGE_SEARCH ? 1 + s_hits[s_side] : g_marks.favorites;
	return n ? n : 1;
}

static const char* where(const RowRef* row)
{
	int list = list_of(row->page);
	return list >= 0 ? kLists[list].what : kPageTitle[row->page] ? kPageTitle[row->page] : "";
}

int finder_item(int page, int index, MenuItem* item, char* label)
{
	RowRef row;
	if (page == PAGE_SEARCH && !index) {
		*item = (MenuItem){.action = 47, .label = label, .text = s_hits[s_side] ? "" : g_kbText[0] ? "Nothing found" : ""};
		add(add(label, g_kbText[0] ? "Search: " : "Press X to type"), g_kbText);
		return 1;
	}
	if (page == PAGE_FAVORITES && !g_marks.favorites) {
		*item = (MenuItem){.action = 5, .label = "Press Triangle on a row to add it here"};
		return 1;
	}
	if (page == PAGE_SEARCH) {
		int side = s_side;
		if (index > s_hits[side]) return 0;
		row = s_hit[side][index - 1];
	} else
		row = g_marks.favorite[index];
	if (!row_at(&row, item, label)) {
		*item = (MenuItem){.action = 5, .label = "?"};
		return 1;
	}
	if (item->type == 0) {
		item->text = where(&row);
		const char* full = item->label; /* the two must fit side by side */
		int n = 0;
		while (full[n]) ++n;
		if (n > 27 && item->text[0]) {
			copy(label, 26, full);
			item->label = label;
			while (*label) ++label;
			add(label, "...");
		}
	}
	return 1;
}

void finder_before(int page, int index)
{
	RowRef row;
	if ((page == PAGE_SEARCH || page == PAGE_FAVORITES) && ref_of(page, index, &row) && row.page == 35) g_fxList = row.ctx;
}

const char* page_name(int page)
{
	return page >= 0 && page < PAGES && kPageTitle[page] ? kPageTitle[page] : "Main Menu";
}

bool finder_pad(const FinderPad* pad, uint32_t* game)
{
	marks_ready();
	if (!g_open || g_page != PAGE_SEARCH) g_kbOpen = 0;
	if (g_hkState && (!g_open || !pad->usable)) {
		g_hkState = HK_OFF;
		++g_hkShown;
	}
	hotkeys_run(pad, game);
	if (!g_open || !pad->usable) return false;
	/* What the menu uses must not reach the game as well. */
	*game &= ~(R3 | TRIANGLE | SQUARE);
	if (g_hkState) {
		*game &= ~ANY_BUTTON;
		game[2] &= ~0xffffu;
		hotkey_listen(pad);
		return true;
	}
	if ((pad->now & open_combo()) == open_combo()) return false; /* closes the menu */
	if (g_kbOpen) {
		*game &= ~ANY_BUTTON;
		keyboard(pad);
		return true;
	}
	if (pad->pressed & R3)
		search_open();
	else if (pad->pressed & TRIANGLE)
		favorite_toggle();
	else if (pad->pressed & SQUARE && !(pad->now & L3))
		hotkey_ask();
	else
		return false;
	return true;
}

/*
 *             ,---.___
 *        ,---/ \_/ \_/`-.        __
 *      ,/ \_/ \_/ \_/ \_/\,     /o  \
 *     /_/ \_/ \_/ \_/ \_/ \\___/  __/     - Bryce
 *    (___________________________/
 *  <_/  |__|         |__|
 */
const char kTurtle[] __attribute__((used)) = "slow and steady - Bryce";

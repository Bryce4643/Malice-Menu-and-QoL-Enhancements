/* Malice on the 0.8 base: our own rows at the end of the menu's pages.  Two of the menu's functions are entered
 * through here: how many rows a page has, and what one row is.  GPL-3. */
#include <stdint.h>

#include "../radio/module.h"
#include "extra.h"

extern int32_t g_bikes, g_rain, g_beams, s_camOn, s_mapOn;
extern Extra malice_extra;
extern struct RadioModule* g_module;
int32_t malice_favorites(void);
void malice_favorite_row(uint32_t i, uint8_t* item, uint8_t* text);
int64_t orig_count_page_options(uint32_t page);
int64_t orig_get_page_row(uint32_t page, uint32_t row, uint8_t* item, uint8_t* text);
int64_t malice_count(uint32_t page);
int64_t malice_page_row(uint32_t page, uint32_t row, uint8_t* item, uint8_t* text);

typedef struct {
	const char* label;
	int32_t* value; /* a switch of ours; or */
	uint32_t from;  /* the page the row of this name is taken from */
} Row;

/* the i-th row we add to a page; 0 when there is none */
static int row_of(uint32_t page, int i, Row* out)
{
	int found = 0;
#define ADD(p, text, var, source)                                   \
	if (page == (p)) {                                          \
		if (found == i && out) *out = (Row){text, var, source}; \
		++found;                                            \
	}
	ADD(205, "Never knocked off bikes", &g_bikes, 0)
	ADD(209, "Raining cars", &g_rain, 0)
	ADD(37, "High beams always", &g_beams, 0)
	ADD(52, "Disable opening animation", &malice_extra.qol[Q_NO_OPENING], 0)
	ADD(QOL_PAGE, "Touchpad: first person", &s_camOn, 0)
	ADD(QOL_PAGE, "Touchpad: hold for map", &s_mapOn, 0)
	ADD(QOL_PAGE, "Disable opening animation", &malice_extra.qol[Q_NO_OPENING], 0)
	ADD(QOL_PAGE, "Keep engine on", 0, 116)
	ADD(QOL_PAGE, "Auto-drive to waypoint (driver)", 0, 81)
	ADD(QOL_PAGE, "Hide HUD", 0, 211)
	ADD(QOL_PAGE, "HUD only in vehicles", &malice_extra.qol[Q_HUD_CAR], 0)
	ADD(QOL_PAGE, "No explosion camera shake", 0, 222)
	ADD(QOL_PAGE, "Skip intro logos (restart)", 0, 192)
	ADD(QOL_PAGE, "Auto holster", &malice_extra.qol[Q_HOLSTER], 0)
	ADD(QOL_PAGE, "Auto lock your car", &malice_extra.qol[Q_LOCK], 0)
	ADD(QOL_PAGE, "Auto indicators", &malice_extra.qol[Q_INDICATORS], 0)
	ADD(QOL_PAGE, "Auto clear waypoint", &malice_extra.qol[Q_WAYPOINT], 0)
	ADD(QOL_PAGE, "Run indoors", &malice_extra.qol[Q_INDOORS], 0)
	ADD(QOL_PAGE, "Radio off by default", &malice_extra.qol[Q_RADIO_OFF], 0)
	ADD(QOL_PAGE, "Remember my station", &malice_extra.qol[Q_RADIO_KEEP], 0)
#undef ADD
	return found;
}

/* Malice Radio's own page, as it was in Malice Menu.  The switches, numbers and texts are the module's. */
#define PAGE_ACTION 200 /* a row group of ours: hooks.c takes the press */
typedef struct {
	uint8_t type; /* 0 press, 2 switch, 3 number, 5 text, 6 heading */
	const char* label;
	int32_t* value;
	const char* text;
	int32_t action, min, max, step;
} RadioRow;
static int radio_rows(int i, RadioRow* out)
{
	struct RadioModule* m = g_module;
	if (!m || m->magic != MODULE_MAGIC) {
		if (i == 0 && out) *out = (RadioRow){6, "The radio is not loaded"};
		return 1;
	}
	const RadioRow rows[] = {
	    {2, "Malice Radio station", m->on},
	    {5, "Playing", 0, m->title},
	    {0, "Next song", 0, 0, 1},
	    {0, "Previous song", 0, 0, 2},
	    {5, "Playlist", 0, m->list},
	    {0, "Next playlist", 0, 0, 3},
	    {2, "Adverts between songs", m->ads},
	    {2, "Weazel News between songs", m->news},
	    {3, "Songs between breaks", m->every, 0, 0, 1, 10, 1},
	    {0, "Play an advert now", 0, 0, 4},
	    {0, "Play the news now", 0, 0, 5},
	    {2, "Shuffle songs", m->shuffle},
	    {2, "Same volume for all songs", m->even},
	    {3, "Malice Radio volume", m->volume, 0, 0, 0, 100, 5},
	    {5, "Songs", 0, m->songs},
	};
	int n = (int)(sizeof rows / sizeof rows[0]);
	if (out && i >= 0 && i < n) *out = rows[i];
	return n;
}

/* the plugins' pages are the module's altogether */
static int plugin_page(uint32_t page)
{
	return page == PLUG_PAGE || (page >= PLUG_SLOT_PAGE && page < PLUG_SLOT_PAGE + 16);
}

/* the main page: Favorites on top, the menu's own rows, and Quality of Life and the radio after its Animations Menu */
#define MAIN 3        /* rows of ours there */
#define MAIN_MIDDLE 11 /* the menu's rows that come before Quality of Life: Self Menu to Animations Menu */
static int extras(uint32_t page)
{
	return row_of(page, -1, 0) + (page == 79 ? malice_favorites() : 0) + (page == 0 ? MAIN : 0) + (page == RADIO_PAGE ? radio_rows(-1, 0) : 0) +
	       (plugin_page(page) ? g_module && g_module->magic == MODULE_MAGIC ? g_module->count((int)page) : 1 : 0);
}
/* Quality of Life and Favorites are ours alone.  The menu has rows of its own for these two numbers, without names:
 * reading one crashed the game (opening the page, and saving the settings). */
static int own(uint32_t page)
{
	return page == QOL_PAGE || page == 79 || page == RADIO_PAGE || plugin_page(page);
}
int64_t malice_count(uint32_t page)
{
	return (own(page) ? 0 : orig_count_page_options(page)) + extras(page);
}
static int same(const char* a, const char* b)
{
	while (*a && *a == *b) ++a, ++b;
	return *a == *b;
}
/* the row of this name on another page, as it is there */
static int borrowed(uint32_t page, const char* label, uint8_t* item, uint8_t* text)
{
	int64_t count = malice_count(page);
	for (int64_t r = 0; r < count; ++r)
		if (malice_page_row(page, (uint32_t)r, item, text) && *(const char**)(item + 8) && same(*(const char**)(item + 8), label))
			return 1;
	return 0;
}
int64_t malice_page_row(uint32_t page, uint32_t row, uint8_t* item, uint8_t* text)
{
	int extra = extras(page);
	if (!extra && !own(page)) return orig_get_page_row(page, row, item, text);
	int64_t at = row;
	if (page == 0) {
		int64_t theirs = orig_count_page_options(0);
		if (row >= 1 && row <= MAIN_MIDDLE) return orig_get_page_row(0, row - 1, item, text);
		if (row >= MAIN_MIDDLE + MAIN && row - MAIN < theirs) return orig_get_page_row(0, row - MAIN, item, text);
		at = row == 0 ? 0 : (int64_t)row - MAIN_MIDDLE; /* 0 Favorites, 1 Quality of Life, 2 Malice Radio */
	}
	if (own(page) || (page == 0 && (at >= MAIN || at < 0))) {
		if (page == 0 || row >= (uint32_t)extra) {
			for (int i = 0; i < 48; ++i) item[i] = 0;
			text[0] = 0;
			*(const char**)(item + 8) = "";
			return 0;
		}
	} else if (page) {
		at = (int64_t)row - orig_count_page_options(page);
		if (at < 0 || at >= extra) return orig_get_page_row(page, row, item, text);
	}
	int switches = row_of(page, -1, 0);
	if (page == 79 && at >= switches) {
		malice_favorite_row((uint32_t)(at - switches), item, text);
		return 1;
	}
	Row one = {"(not in the menu now)", 0, 0};
	if (page) {
		row_of(page, (int)at, &one);
		if (one.from && borrowed(one.from, one.label, item, text)) return 1;
	}
	for (int i = 0; i < 48; ++i) item[i] = 0;
	text[0] = 0;
	*(uint32_t*)(item + 36) = 0x4D414C00u + page * 32 + (uint32_t)at;
	if (page == 0) {
		item[0] = 1; /* opens a page */
		item[1] = at == 0 ? 79 : at == 1 ? QOL_PAGE : RADIO_PAGE;
		*(const char**)(item + 8) = at == 0 ? "Favorites" : at == 1 ? "Quality of Life" : "Malice Radio";
		return 1;
	}
	if (plugin_page(page)) {
		if (g_module && g_module->magic == MODULE_MAGIC)
			g_module->row((int)page, (int)at, item);
		else
			item[0] = 6, *(const char**)(item + 8) = "Plugins are not loaded";
		return 1;
	}
	if (page == RADIO_PAGE) {
		RadioRow r = {6, ""};
		radio_rows((int)at, &r);
		item[0] = r.type;
		*(const char**)(item + 8) = r.label;
		*(int32_t**)(item + 16) = r.value;
		if (r.type == 0) item[2] = PAGE_ACTION, *(int32_t*)(item + 4) = r.action;
		if (r.type == 3) *(int32_t*)(item + 24) = r.min, *(int32_t*)(item + 28) = r.max, *(int32_t*)(item + 32) = r.step;
		if (r.type == 5) *(const char**)(item + 40) = r.text;
		return 1;
	}
	item[0] = one.value ? 2 : 6; /* a switch: pressing it only flips the value */
	*(const char**)(item + 8) = one.label;
	*(int32_t**)(item + 16) = one.value;
	return 1;
}

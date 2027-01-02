/* Malice on the 0.8 base: hotkeys with any buttons (hold them, let go), and a favorite for any option.  The menu itself
 * knows ten hotkey combos, all with R3; a combo of our own stands in for one of them, and when it is held the menu is
 * shown a press of that one.  Game 01.003.001 only.  GPL-3. */
#include "../radio/module.h"
#include "extra.h"

extern int32_t is_menu_open, menu_page_number, selected_menu_row, int_2cb86c;
extern uint8_t is_menu_input_captured;
extern uint16_t data_2c4030[];
extern const char* pointer_23a100[];
extern uint32_t favourite_slot_targets[], favourite_slot_values[];
extern uint64_t pointer_2381d0[]; /* 3 per page: rows, how many, title */
int32_t malice_stick; /* the left stick, left to right */
struct RadioModule* g_module; /* Malice Radio; written by its payload when the module is there */
int64_t handle_menu_frame(uint64_t bits, uint64_t other, double amount);
int64_t count_used_hotkeys(void);
int64_t is_row_bindable(uint8_t* row);
int64_t get_row_binding_id(int32_t page, uint8_t* row);
int64_t show_leonida_message(const char* text, const char* more, int32_t time);
int64_t orig_pad_main(int32_t a, uint32_t* buttons);
int64_t malice_count(uint32_t page);
int64_t malice_page_row(uint32_t page, uint32_t row, uint8_t* item, uint8_t* text);
int32_t malice_row_kind(void); /* 1: takes a hotkey; 2: a catalogue entry, the menu's own favorite; 0: neither */

Extra malice_extra;
int32_t malice_dirty; /* to be saved (qol.c) */
static char s_names[10][40], s_popup[96];
static const char* s_oldName[10];
static uint16_t s_oldMask[10];
static int32_t s_phase; /* 0 none, 1 waiting for all buttons up, 2 taking the combo */
static uint32_t s_combo, s_id;
static int32_t s_idle;

const char* malice_popup(void)
{
	return s_phase ? s_popup : 0;
}

static char* add(char* o, const char* s)
{
	while (*s) *o++ = *s++;
	*o = 0;
	return o;
}
static void combo_name(char* out, uint32_t mask)
{
	static const struct {
		uint32_t bit;
		char name[9];
	} kButtons[] = {{0x400, "L1"},        {0x100, "L2"},     {2, "L3"},          {0x800, "R1"},       {0x200, "R2"},
	                {4, "R3"},            {0x10, "Up"},      {0x40, "Down"},     {0x80, "Left"},      {0x20, "Right"},
	                {0x4000, "Cross"},    {0x2000, "Circle"}, {0x8000, "Square"}, {0x1000, "Triangle"}, {8, "Options"},
	                {0x100000, "Touchpad"}};
	char *o = out, *end = out + 30;
	*o = 0;
	for (unsigned i = 0; i < sizeof kButtons / sizeof kButtons[0]; ++i)
		if (mask & kButtons[i].bit && o < end) {
			if (o != out) o = add(o, " + ");
			o = add(o, kButtons[i].name);
		}
}

/* Make the menu's list agree with ours: the combo's place carries our name, and fires for no button of its own. */
static void apply(void)
{
	/* our own page: a title, and a row table that is there but empty (the menu's hotkeys look for one) */
	static uint64_t none[6];
	pointer_2381d0[3 * QOL_PAGE] = (uint64_t)(uintptr_t)none;
	pointer_2381d0[3 * QOL_PAGE + 2] = (uint64_t)(uintptr_t) "Quality of Life";
	pointer_2381d0[3 * RADIO_PAGE] = (uint64_t)(uintptr_t)none;
	pointer_2381d0[3 * RADIO_PAGE + 2] = (uint64_t)(uintptr_t) "Malice Radio";
	for (int i = 0; i < 16; ++i) {
		pointer_2381d0[3 * (PLUG_SLOT_PAGE + i)] = (uint64_t)(uintptr_t)none;
		pointer_2381d0[3 * (PLUG_SLOT_PAGE + i) + 2] = (uint64_t)(uintptr_t)(g_module && g_module->magic == MODULE_MAGIC ? g_module->slot_name(i) : "Plugin");
	}
	if (!s_oldName[0])
		for (int i = 0; i < 10; ++i) s_oldName[i] = pointer_23a100[i], s_oldMask[i] = data_2c4030[i];
	uint32_t ours = 0;
	int used = (int)count_used_hotkeys();
	for (int k = 0; k < KEYS; ++k) {
		if (!malice_extra.key[k].used) continue;
		uint32_t c = malice_extra.key[k].choice;
		int still = 0;
		for (int n = 0; n < used; ++n) still |= favourite_slot_values[n] == c;
		if (c > 9 || !still) { /* removed, or moved to another combo on the Hotkeys page */
			malice_extra.key[k].used = 0;
			malice_dirty = 1;
			continue;
		}
		ours |= 1u << c;
		combo_name(s_names[c], malice_extra.key[k].mask);
		pointer_23a100[c] = s_names[c];
		data_2c4030[c] = 0;
	}
	for (int c = 0; c < 10; ++c)
		if (!(ours >> c & 1) && pointer_23a100[c] == s_names[c]) pointer_23a100[c] = s_oldName[c], data_2c4030[c] = s_oldMask[c];
}

/* In place of the menu's reading of the pad: a held combo of ours is shown to it as R3 and a button nothing else has. */
/* the module's turn with the pad, as the game is about to get it: a plugin may keep buttons from the game */
static void pad_module(uint32_t* buttons)
{
	if (!g_module || g_module->magic != MODULE_MAGIC) return;
	uint32_t hide = g_module->keys(buttons[0], buttons[2], is_menu_open);
	buttons[0] &= ~hide;
	if (hide & 0x100) buttons[2] &= ~0xffu;
	if (hide & 0x200) buttons[2] &= ~0xff00u;
}

int64_t malice_pad_main(int32_t a, uint32_t* buttons)
{
	uint32_t now = *buttons, mask = 0, choice = 0, most = 0;
	malice_stick = ((const uint8_t*)buttons)[4];
	if (!is_menu_open && !s_phase)
		for (int k = 0; k < KEYS; ++k) {
			uint32_t m = malice_extra.key[k].mask, n = 0;
			if (!malice_extra.key[k].used || !m || (now & m) != m) continue;
			for (uint32_t bits = m; bits; bits &= bits - 1) ++n;
			if (n > most) most = n, mask = m, choice = malice_extra.key[k].choice;
		}
	if (!mask || choice > 9) {
		int64_t answer = orig_pad_main(a, buttons);
		pad_module(buttons);
		return answer;
	}
	data_2c4030[choice] = 1;
	*buttons = (now & ~mask) | 4 | 1;
	int64_t out = orig_pad_main(a, buttons);
	*buttons &= ~(mask | 4u | 1u);
	data_2c4030[choice] = 0;
	pad_module(buttons);
	return out;
}

/* ---- a row of ours that is pressed ---- */
char activate_menu_option(uint8_t* item);
char malice_activate(uint8_t* item)
{
	if (item[0] || (item[2] != 200 && item[2] != PLUG_ACTION)) return activate_menu_option(item);
	if (g_module && g_module->magic == MODULE_MAGIC) *(item[2] == PLUG_ACTION ? g_module->plugins_request : g_module->req) = *(const int32_t*)(item + 4);
	return 0;
}

/* ---- favorites ---- */
static int find_favorite(uint32_t page, uint32_t id)
{
	for (uint32_t i = 0; i < malice_extra.favs; ++i)
		if (malice_extra.fav[i].page == page && malice_extra.fav[i].id == id) return (int)i;
	return -1;
}
int32_t malice_favorites(void)
{
	return (int32_t)malice_extra.favs;
}
/* the i-th favorite as a row: the row it was made from, looked up where it lives */
void malice_favorite_row(uint32_t i, uint8_t* item, uint8_t* text)
{
	uint32_t page = malice_extra.fav[i].page, id = malice_extra.fav[i].id;
	int64_t count = malice_count(page);
	for (int64_t r = 0; r < count; ++r)
		if (malice_page_row(page, (uint32_t)r, item, text) && is_row_bindable(item) &&
		    (uint32_t)get_row_binding_id((int32_t)page, item) == id)
			return;
	for (int k = 0; k < 48; ++k) item[k] = 0;
	item[0] = 6;
	*(const char**)(item + 8) = "(not in the menu now)";
}
static void toggle_favorite(uint8_t* item)
{
	int at;
	if (menu_page_number == 79) { /* on the list itself: the rows of ours are its last ones */
		at = selected_menu_row - (int)(malice_count(79) - malice_extra.favs);
		if (at < 0) return;
	} else {
		uint32_t id = (uint32_t)get_row_binding_id(menu_page_number, item);
		at = find_favorite((uint32_t)menu_page_number, id);
		if (at < 0) {
			if (malice_extra.favs >= FAVS) {
				show_leonida_message("Favorites", ": the list is full", -1);
				return;
			}
			malice_extra.fav[malice_extra.favs].page = (uint16_t)menu_page_number;
			malice_extra.fav[malice_extra.favs++].id = id;
			malice_dirty = 1;
			show_leonida_message(*(const char**)(item + 8), ": added to Favorites", -1);
			return;
		}
	}
	for (uint32_t i = (uint32_t)at; i + 1 < malice_extra.favs; ++i) malice_extra.fav[i] = malice_extra.fav[i + 1];
	--malice_extra.favs;
	malice_dirty = 1;
	show_leonida_message("Favorites", ": removed", -1);
}

/* ---- the menu's buttons ---- */
int64_t malice_menu_keys(uint64_t bits, uint64_t other, double amount)
{
	static uint64_t before;
	static uint8_t row[64], text[256];
	uint32_t now = (uint32_t)(bits | other) & 0x10FFFF, press = now & ~(uint32_t)before;
	before = now;
	apply();
	if (s_phase) {
		if (s_phase == 3) { /* the menu was shown Square: its new place gets the combo */
			s_phase = 0;
			int64_t out = handle_menu_frame(0, 0, amount);
			int used = (int)count_used_hotkeys();
			for (int n = 0; n < used; ++n)
				if (favourite_slot_targets[n] == s_id && favourite_slot_values[n] <= 9)
					for (int k = 0; k < KEYS; ++k)
						if (!malice_extra.key[k].used) {
							malice_extra.key[k].choice = (uint16_t)favourite_slot_values[n];
							malice_extra.key[k].mask = s_combo;
							malice_extra.key[k].used = 1;
							malice_dirty = 1;
							apply();
							show_leonida_message("Hotkey", s_names[favourite_slot_values[n]], -1);
							break;
						}
			return out;
		}
		if (s_phase == 1 && !now) s_phase = 2, s_combo = 0, s_idle = 0;
		else if (s_phase == 2) {
			if (now) {
				s_combo |= now;
				char* o = add(s_popup, "Let go to set:  ");
				combo_name(o, s_combo);
			} else if (s_combo) {
				if (s_combo == 0x2000) s_phase = 0;
				else if ((s_combo & 0x24) == 0x24) {
					s_phase = 0;
					show_leonida_message("Hotkey", ": R3 + Right opens the menu, pick another", -1);
				} else {
					s_phase = 3;
					return handle_menu_frame(0x8000, 0x8000, amount);
				}
			} else if (++s_idle > 300)
				s_phase = 0;
		}
		return handle_menu_frame(0, 0, amount);
	}
	int32_t kind = is_menu_open && !is_menu_input_captured && now & 0x9000 ? malice_row_kind() : 0;
	if (kind == 2) { /* a catalogue entry: Triangle is the menu's Square, and Square is nothing */
		bits = (bits & ~(uint64_t)0x9000) | (bits & 0x1000) << 3;
		other = (other & ~(uint64_t)0x9000) | (other & 0x1000) << 3;
	} else if (kind == 1) {
		if (press & 0x1000 && malice_page_row((uint32_t)menu_page_number, (uint32_t)selected_menu_row, row, text))
			toggle_favorite(row);
		if (press & 0x8000 && menu_page_number != 61 &&
		    malice_page_row((uint32_t)menu_page_number, (uint32_t)selected_menu_row, row, text)) {
			s_id = (uint32_t)get_row_binding_id(menu_page_number, row);
			int used = (int)count_used_hotkeys(), has = 0;
			for (int n = 0; n < used; ++n) has |= favourite_slot_targets[n] == s_id;
			if (!has && used < KEYS) { /* (with one already, or none free, Square is the menu's as before) */
				s_phase = 1;
				add(s_popup, "Hold the buttons you want, then let go");
				return handle_menu_frame(0, 0, amount);
			}
		}
		bits &= ~(uint64_t)0x1000, other &= ~(uint64_t)0x1000;
	}
	return handle_menu_frame(bits, other, amount);
}

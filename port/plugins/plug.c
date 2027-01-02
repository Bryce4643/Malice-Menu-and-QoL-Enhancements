/* The plugins of Malice Menu on the 0.8 base: what the old menu did around its plugin code (MaliceMenu/src/plugins.c),
 * and its rows in the shape this menu reads. */
#include "globals.h"
#include "items.h"
#include "layout.h"
#include "mission.h"
#include "natives.h"
#include "offsets.h"
#include "runtime.h"
#include "../../MalicePlugins/src/host.h"
#include "../../MalicePlugins/src/mail.h"
#include "module.h"

void plug_world_tick(void);
void speedo_init(void* movie);
void texts_draw(void* movie);
void plugins_tick(void);
int32_t plugin_items(int32_t page);
void plugin_item(int page, int index, MenuItem* item, char* label);
extern PluginMail g_plugins;
extern int32_t g_plOn, g_plReq, g_plOpen;
extern volatile uint32_t g_plPad, g_plHide;
extern volatile int64_t g_plHideAt;
unsigned char g_uimem[0x1000] __attribute__((aligned(16)));

#define PLUG_L3_OURS 0x40000000u /* as pad.c: L3 is down, but for the menu */
#define PLUG_LATE_L3 0x80000000u

static void sounds(void)
{
	for (unsigned i = 0; i < 4; ++i)
		if (g_sndQueue[i] && (int32_t)((uint32_t)g_frame - g_sndDue[i]) >= 0) {
			((void (*)(float, uintptr_t, uint32_t, uint32_t, int, int))(uintptr_t)GAME_PLAY_SOUND)(
			    -100.0f, GAME_SOUND_MANAGER, g_sndQueue[i], GAME_SOUND_BANK, 0, 0);
			g_sndQueue[i] = 0;
		}
}

/* each script frame */
void plug_tick(uint64_t game_base)
{
	g_game_base = game_base;
	g_ui_active = (uint32_t)nat0(NATIVE_0x720E1FEEB8C2F549) != 0;
	g_wear.loaded = 1; /* no saved looks here: a plugin's uniform needs no more */
	sounds();
	plugins_tick();
	if (g_plOn) plug_world_tick();
}

/* after the menu has drawn */
void plug_draw(void* movie, uintptr_t hud)
{
	static void* known;
	static uintptr_t knownHud;
	static UiValue root;
	if (!g_game_base || (!g_plOn && !known)) return;
	if (movie != known || hud != knownHud) {
		stage_forget(); /* a new movie: what was on the old one went with it */
		root = (UiValue){UINT64_MAX, UINT64_MAX, 0, 0, 0, 0, 0};
		if (!((UiCreateFn)(uintptr_t)GAME_UI_FIND_OBJECT)(movie, &root, "root", 0, 0, 0)) return;
		*(uint64_t*)UI_ROOT_ADDRESS = root.value;
		speedo_init(movie);
		known = movie, knownHud = hud;
	}
	texts_draw(movie);
}

/* With the pad as the game is about to get it; the answer: the buttons the game must not see. */
uint32_t plug_keys(uint32_t buttons, uint32_t triggers, int menu_open)
{
	static uint32_t held;
	extern uint32_t g_diag[];
	++g_diag[0], g_diag[1] = buttons, g_diag[2] = triggers;
	g_dvL2 = (triggers & 255) > 64;
	g_rdR2 = (triggers >> 8 & 255) > 64;
	g_rdL3 = buttons >> 1 & 1;
	if (!g_game_base) return 0;
	bool paused = g_plOn && pause_menu();
	uint32_t theirs = menu_open || g_ui_active || paused ? 0 : buttons;
	if (buttons & 2 && !(theirs & 2)) theirs |= PLUG_L3_OURS;
	g_plPad = theirs;
	uint32_t hide = g_plOn && !paused && g_frame - g_plHideAt < 8 ? g_plHide : 0;
	if (paused) held = 0;
	held = (held | hide) & buttons & ~PLUG_LATE_L3;
	return (hide & ~PLUG_LATE_L3) | held;
}

/* ---- the menu's rows ---- */
int32_t plug_count(int page)
{
	if (page == PLUG_PAGE) return plugin_items(PAGE_PLUGINS);
	g_plOpen = page - PLUG_SLOT_PAGE;
	return plugin_items(PAGE_PLUGIN);
}
const char* plug_title(int slot)
{
	static char title[PLUGIN_FOUND][40];
	MenuItem item;
	char label[64];
	if (!title[slot][0]) { /* the name is known once the slot has an "options" row on the list */
		for (int i = 0, n = plugin_items(PAGE_PLUGINS); i < n; ++i) {
			plugin_item(PAGE_PLUGINS, i, &item, label);
			if (item.type == 1 && item.arg == slot) {
				int k = 0;
				for (; item.label[k] && k < 38; ++k) title[slot][k] = item.label[k];
				title[slot][k] = 0;
			}
		}
	}
	return title[slot][0] ? title[slot] : "Plugin";
}
void plug_row(int page, int index, uint8_t* row)
{
	static char labels[PLUGIN_FOUND + 8][64];
	MenuItem item;
	char label[64] = "";
	g_plOpen = page - PLUG_SLOT_PAGE;
	plugin_item(page == PLUG_PAGE ? PAGE_PLUGINS : PAGE_PLUGIN, index, &item, label);
	const char* name = item.label;
	if (name == label) { /* made for this call: keep it */
		char* kept = labels[item.arg & (PLUGIN_FOUND + 7)];
		for (int i = 0; i < 64; ++i) kept[i] = label[i];
		name = kept;
	}
	for (int i = 0; i < 48; ++i) row[i] = 0;
	row[0] = item.type;
	*(const char**)(row + 8) = name ? name : "";
	*(int32_t**)(row + 16) = item.value;
	*(uint32_t*)(row + 36) = 0x4D500000u + (uint32_t)page * 64 + (uint32_t)index;
	switch (item.type) {
	case 0: row[2] = PLUG_ACTION, *(int32_t*)(row + 4) = item.arg; break;
	case 1: row[1] = (uint8_t)(PLUG_SLOT_PAGE + item.arg); break;
	case 3: case 4:
		*(int32_t*)(row + 24) = item.min, *(int32_t*)(row + 28) = item.max, *(int32_t*)(row + 32) = item.step ? item.step : 1;
		if (item.type == 4) *(const char* const**)(row + 40) = item.names;
		break;
	case 5: *(const char**)(row + 40) = item.text; break;
	}
}

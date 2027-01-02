/* What Malice's station (MaliceMenu/src/radio.c) expects from the menu around it, and the switching of its places
 * in the game's code (from MaliceMenu/src/visual.c). */
#include "globals.h"
#include "natives.h"
#include "visual.h"
#include "visual_sites.h"
#include "module.h"
extern int32_t g_rdSeen[8], g_rdBreak[8];
extern uintptr_t g_stStation;
#include "../../MalicePlugins/src/mail.h"

static ControlBlock s_block;
static uint32_t s_stop;
uint32_t g_diag[DIAG];
static int16_t s_ring[RADIO_FRAMES * 2];

extern void stub_text(void), stub_track(void), stub_draw(void), stub_sort(void), stub_wrap(void);
static const struct {
	uint32_t offset;
	uint8_t size, option, from[9];
	uint8_t jump; /* 0xe9 or 0xe8 */
} kSites[] = {
    {0x1e19c40, 6, 0, {0x55, 0x48, 0x89, 0xe5, 0x41, 0x57}, 0xe9},
    {0xf9c0b7, 8, 1, {0x48, 0x83, 0x3d, 0x71, 0x9c, 0x3a, 0x09, 0x00}, 0xe9},
    {0x1b0bbe4, 5, 2, {0xe8, 0x27, 0x49, 0xff, 0xff}, 0xe8},
    {0x1fe7499, 5, 2, {0xe8, 0x62, 0x11, 0x9f, 0x04}, 0xe8},
    {0x37154d6, 5, 2, {0xe8, 0x15, 0x63, 0x54, 0x05}, 0xe8},
};
#define SITES (sizeof kSites / sizeof kSites[0])
static bool s_applied[3], s_bad[3]; /* text, track, picture */
extern struct RadioModule g_module;

bool visual_on(int option)
{
	return s_applied[option == OPT_LOGO ? 2 : option == OPT_RADIO ? 1 : 0];
}

/* from the hook's place to its jump next to the game */
static int64_t reach(int i)
{
	return (int64_t)(g_module.tramp + HOP * (unsigned)i) - (int64_t)(g_args->game_base + kSites[i].offset + 5);
}
static bool reaches(int i)
{
	return g_module.tramp && reach(i) == (int32_t)reach(i);
}

static void wanted_bytes(int i, bool on, uint8_t* out)
{
	for (int k = 0; k < 9; ++k) out[k] = kSites[i].from[k];
	if (!on) return;
	int32_t far = (int32_t)reach(i);
	out[0] = kSites[i].jump;
	for (int k = 0; k < 4; ++k) out[1 + k] = (uint8_t)((uint32_t)far >> (8 * k));
	for (int k = 5; k < 9; ++k) out[k] = 0x90;
}

static bool site_is(int i, bool on)
{
	uint8_t want[9];
	wanted_bytes(i, on, want);
	const volatile uint8_t* at = (const volatile uint8_t*)(uintptr_t)(g_args->game_base + kSites[i].offset);
	for (int k = 0; k < kSites[i].size; ++k)
		if (at[k] != want[k]) return false;
	return true;
}

__attribute__((noinline, used)) void site_write(int i, bool on)
{
	uint8_t to[9];
	uint8_t* at = (uint8_t*)(uintptr_t)(g_args->game_base + kSites[i].offset);
	wanted_bytes(i, on, to);
	/* a thread arriving waits on the first two bytes while the rest changes */
	uint16_t wait = 0xfeeb, first = (uint16_t)(to[0] | to[1] << 8);
	__asm__ volatile("xchgw %0, %1" : "+r"(wait), "+m"(*(uint16_t*)at)::"memory");
	for (int k = 2; k < kSites[i].size; ++k) *(volatile uint8_t*)&at[k] = to[k];
	__asm__ volatile("xchgw %0, %1" : "+r"(first), "+m"(*(uint16_t*)at)::"memory");
}

static void sites_tick(void)
{
	bool stop = s_stop != 0;
	for (int group = 0; group < 3; ++group) {
		bool want = !stop && !s_bad[group] && radio_wanted();
		if (want == s_applied[group]) continue;
		bool ok = true;
		for (int i = 0; i < (int)SITES; ++i)
			if (kSites[i].option == group && (!site_is(i, !want) || (want && !reaches(i)))) ok = false;
		if (!ok) { /* not what we know: leave it alone */
			s_bad[group] = true;
			if (group < 2) g_rdOn = 0;
			continue;
		}
		for (int i = 0; i < (int)SITES; ++i)
			if (kSites[i].option == group) site_write(i, want);
		s_applied[group] = want;
	}
}

static void module_tick(void);
void plug_tick(uint64_t game_base);
void plug_draw(void* movie, uintptr_t hud);
uint32_t plug_keys(uint32_t buttons, uint32_t triggers, int menu_open);
int32_t plug_count(int page);
void plug_row(int page, int index, uint8_t* row);
const char* plug_title(int slot);
extern PluginMail g_plugins;
extern int32_t g_plOn, g_plReq;
__attribute__((section(".head"), used)) struct RadioModule g_module = {
    .tick = module_tick,
    .draw = plug_draw,
    .keys = plug_keys,
    .count = plug_count,
    .row = plug_row,
    .slot_name = plug_title,
    .plugins_on = &g_plOn,
    .plugins_request = &g_plReq,
    .plugins_mail = (uint64_t)&g_plugins,
    .wear = (uint64_t)&g_wear,
    .own = (uint64_t)&g_own,
    .sound_fns = (uint64_t)g_fnSound,
    .time_fn = (uint64_t)&g_fnGettimeofday,
    .mail = (uint64_t)&g_radio,
    .ring = (uint64_t)s_ring,
    .on = &g_rdOn,
    .shuffle = &g_rdShuffle,
    .even = &g_rdEven,
    .volume = &g_rdVolume,
    .ads = &g_rdAds,
    .news = &g_rdNews,
    .every = &g_rdEvery,
    .req = &g_rdReq,
    .title = g_rdTitle,
    .list = g_rdList,
    .songs = g_rdSongs,
    .stop = &s_stop,
    .diag = g_diag,
    .stub = {stub_text, stub_track, stub_draw, stub_sort, stub_wrap},
};

static void module_tick(void)
{
	g_args = &s_block;
	s_block.game_base = g_module.game_base;
	s_block.visual_magic = MALICE_VISUAL_MAGIC; /* the payload has opened the pages */
	s_block.stop = s_stop;
	++g_frame;
	radio_tick();
	sites_tick();
	{ /* what the station sees of the wheel (radio.c, station_tick) */
		const uint64_t base = g_module.game_base, radio = *(volatile uint64_t*)(uintptr_t)(base + 0xDC08A10);
		g_diag[3] = *(volatile uint8_t*)(uintptr_t)(base + 0xAD0E3DC);
		if (radio > 0x1000000) {
			g_diag[4] = *(volatile uint32_t*)(uintptr_t)(radio + 0xd8c);
			g_diag[5] = g_stStation && *(volatile uint64_t*)(uintptr_t)(radio + 0xf68) == g_stStation;
		}
		g_diag[6] = (uint32_t)g_rdSeen[5];
		g_diag[7] = g_rdR2;
		g_diag[8] = (uint32_t)g_dvL2;
		g_diag[9] = (uint32_t)g_rdBreak[6];
	}
	plug_tick(g_module.game_base);
}


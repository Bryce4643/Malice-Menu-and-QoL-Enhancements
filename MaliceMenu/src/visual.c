#include "visual.h"

#include "globals.h"
#include "kbm.h"
#include "natives.h"
#include "offsets.h"
#include "runtime.h"
#include "visual_sites.h"

/* Switching the sites of visual_sites.h.  A thread that reaches a site while it is being changed
 * waits on its first two bytes ("jump to yourself") until the rest is in place. */

extern void stub_temp(void), stub_tint(void), stub_chance(void), stub_camera(void), stub_lens(void), stub_stance(void),
    stub_stick(void), stub_text(void), stub_track(void), stub_draw(void), stub_sort(void), stub_wrap(void), stub_friend(void), stub_aim(void), stub_follow(void);
void* const kStub[] = {(void*)stub_temp,   (void*)stub_tint, (void*)stub_chance, (void*)look_preset, (void*)stub_camera,
                       (void*)look_slot,   (void*)stub_lens, (void*)stub_stance, (void*)stub_stick, (void*)look_cross,
                       (void*)stub_text,   (void*)stub_track, (void*)stub_draw,   (void*)stub_sort,
                       (void*)stub_wrap,   (void*)stub_friend, (void*)stub_aim,   (void*)stub_follow};

static bool s_applied[OPT_COUNT], s_crossBad, s_logoBad, s_textBad, s_aimBad;

bool visual_on(int option)
{
	return s_applied[option];
}

static bool wanted(int option)
{
	/* This menu is being taken out: every place goes back, also for the options that are on by default.  One that stays
	 * leads into memory the next menu uses for the radio, and the game dies there (2026-12-27). */
	if (*(volatile uint32_t*)&g_args->stop) return false;
	switch (option) {
	case OPT_VIGNETTE: return g_visVignette;
	case OPT_DARK: return g_visDarkEdges;
	case OPT_DOF: return g_visDof;
	case OPT_BLUR: return g_lkBlur;
	case OPT_SHAKE: return g_lkShake;
	case OPT_HAZE: return g_lkHaze;
	case OPT_BODIES: return g_gdBodies;
	case OPT_BLAST: return g_gdBlast;
	case OPT_TINT: return g_lkTint;
	case OPT_CHANCE: return g_gdChance > 0;
	case OPT_PRESET: return g_visLensFlare || g_lkBloom;
	case OPT_FOV: return g_fovThird != 100 || g_fovFirst != 100;
	case OPT_PRONE: return g_prOn;
	case OPT_STEER: return g_stSmooth;
	case OPT_RADIO: return radio_wanted();
	case OPT_LOGO: return radio_wanted() && !s_logoBad;
	case OPT_TEXT: return !s_textBad && (radio_wanted() || g_rpOn);
	case OPT_FRIEND: return g_ffOn;
	case OPT_AIM: return g_kmOn && !s_aimBad && __atomic_load_n(&g_kmMail.have, __ATOMIC_RELAXED) & 2;
	case OPT_CROSS: return !s_crossBad && (g_crOn || g_fpOn || g_fpCycle);
	}
	return false;
}

/* The code is not what we know (another mod, another version): the rows go back to "off". */
static void refuse(int option)
{
	switch (option) {
	case OPT_VIGNETTE: g_visVignette = 0; break;
	case OPT_DARK: g_visDarkEdges = 0; break;
	case OPT_DOF: g_visDof = 0; break;
	case OPT_BLUR: g_lkBlur = 0; break;
	case OPT_SHAKE: g_lkShake = 0; break;
	case OPT_HAZE: g_lkHaze = 0; break;
	case OPT_BODIES: g_gdBodies = 0; break;
	case OPT_BLAST: g_gdBlast = 0; break;
	case OPT_TINT: g_lkTint = 0; break;
	case OPT_CHANCE: g_gdChance = 0; break;
	case OPT_PRESET: g_visLensFlare = g_lkBloom = 0; break;
	case OPT_FOV: g_fovThird = g_fovFirst = 100; break;
	case OPT_PRONE: g_prOn = 0; break;
	case OPT_STEER: g_stSmooth = 0; break;
	case OPT_RADIO: g_rdOn = 0; break;
	case OPT_TEXT: g_rdOn = g_rpOn = 0, s_textBad = true; break;
	case OPT_LOGO: s_logoBad = true; return; /* the station does without */
	case OPT_FRIEND: g_ffOn = 0; break;
	case OPT_AIM: s_aimBad = true; return; /* the mouse moves the right stick then */
	case OPT_CROSS: g_crOn = 0, s_crossBad = true; break;
	}
	++g_lkLog[1];
	g_lkLog[2] = option;
	++g_valRev;
	if (g_args->visual_magic != MALICE_VISUAL_LOCKED) sound_hash(UINT32_C(0xc9206cac)); /* there the rows are grey */
}

static bool site_bytes(const VisualSite* site, bool on, uint8_t* out)
{
	const uint8_t* from = on ? site->to : site->from;
	for (int i = 0; i < 9; ++i) out[i] = from[i];
	if (!on || out[1] != HOOK || (out[0] != 0xe8 && out[0] != 0xe9)) return true;
	int64_t far = (int64_t)(uintptr_t)kStub[out[2]] - (int64_t)(g_args->game_base + site->offset + 5);
	if (far != (int32_t)far) return false;
	for (int i = 0; i < 4; ++i) out[1 + i] = (uint8_t)(far >> (8 * i));
	for (int i = 5; i < 9; ++i) out[i] = 0x90;
	return true;
}

static bool site_is(const VisualSite* site, bool on)
{
	uint8_t want[9];
	if (!site_bytes(site, on, want)) return false;
	const volatile uint8_t* at = (const volatile uint8_t*)(uintptr_t)(g_args->game_base + site->offset);
	for (int i = 0; i < site->size; ++i)
		if (at[i] != want[i]) return false;
	return true;
}

static void site_write(const VisualSite* site, bool on)
{
	uint8_t to[9];
	uint8_t* at = (uint8_t*)(uintptr_t)(g_args->game_base + site->offset);
	if (!site_bytes(site, on, to)) return;
	if (site->size == 1) {
		__atomic_store_n(at, to[0], __ATOMIC_SEQ_CST);
		return;
	}
	uint16_t wait = 0xfeeb, first = (uint16_t)(to[0] | to[1] << 8);
	__asm__ volatile("xchgw %0, %1" : "+r"(wait), "+m"(*(uint16_t*)at)::"memory");
	for (int i = 2; i < site->size; ++i) *(volatile uint8_t*)&at[i] = to[i];
	__asm__ volatile("xchgw %0, %1" : "+r"(first), "+m"(*(uint16_t*)at)::"memory");
}

void visual_tick(void)
{
	static bool ready;
	if (!g_args) return;
	if (!ready) {
		ready = true;
		look_init();
		kbm_init();
	}
	for (int option = 0; option < OPT_COUNT; ++option) {
		bool want = wanted(option);
		if (want == s_applied[option]) continue;
		bool good = g_args->visual_magic == MALICE_VISUAL_MAGIC;
		uint8_t bytes[9];
		for (unsigned i = 0; i < VISUAL_SITE_COUNT && good; ++i)
			if (visual_sites[i].option == option)
				good = site_is(&visual_sites[i], !want) && site_bytes(&visual_sites[i], true, bytes);
		if (!good) {
			if (want) refuse(option);
			else s_applied[option] = false;
			continue;
		}
		for (unsigned i = 0; i < VISUAL_SITE_COUNT; ++i)
			if (visual_sites[i].option == option) site_write(&visual_sites[i], want);
		s_applied[option] = want;
		++g_lkLog[0];
	}
}

bool visual_busy(void)
{
	bool any = false;
	for (int i = 0; i < OPT_COUNT; ++i) any |= s_applied[i];
	return any;
}

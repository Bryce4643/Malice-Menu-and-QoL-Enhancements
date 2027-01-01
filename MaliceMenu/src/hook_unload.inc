/* Taking the menu out of a running game so the loader can put a newer one in.
 * The loader sets ControlBlock.stop; everything the menu changed is put back, then
 * the bits in ControlBlock.loaded say so.  This image is never freed or overwritten,
 * so a hook still on its way through it is harmless. */
#define VALUES 400
static int32_t s_first[VALUES];

/* Every switch, slider and list of the menu: remembered once, put back on unload. */
static void values_each(bool save)
{
	int n = 0;
	for (unsigned p = 0; p < sizeof kPages / sizeof kPages[0]; ++p) {
		const MenuItem* items = kPages[p].items;
		for (uint64_t i = 0; items && i < kPages[p].count; ++i) {
			if (!items[i].value || items[i].type < 2 || items[i].type > 4) continue;
			/* These two follow the game's clock: putting them back would set it. */
			if (items[i].value == &g_introOn || items[i].value == &g_skipLogos || items[i].value == &g_kmOn) continue; /* kept in files of their own */
			if (items[i].value == &g_tmH || items[i].value == &g_tmM) continue;
			if (n == VALUES) return;
			if (save)
				s_first[n] = *items[i].value;
			else
				*items[i].value = s_first[n];
			++n;
		}
	}
}

/* True once this menu must not do anything any more. */
static bool unload_tick(void)
{
	static int ticks; /* counted here, so nothing is skipped when the game was paused */
	static bool gone;
	if (gone) return true;
	if (!*(volatile uint32_t*)&g_args->stop) {
		ticks = 0;
		return false;
	}
	if (!ticks++) {
		g_open = 0;
		g_introPlay = g_introOpen = g_unroll = 0;
		intro_sound_stop();
		++g_rev;
		values_each(false);
		if (s_wxPicked) g_wxReq = 1;
		if (s_fxPicked) g_fxReq = 1;
		g_picTest = 0;
		g_adReq = 3;
		mission_unload();
		doors_back();
		fun_unload();
		return false;
	}
	/* Again and again: one that was still being made shows up later. */
	bool guards = false;
	for (int i = 0; i < GUARDS; ++i) guards |= veh_valid(s_guard[i].ped);
	if (ticks % 20 == 2) {
		if (s_ptN) g_ptReq = 2;
		if (s_objN) g_obAct = 4;
		if (guards) g_gdReq = 2;
	}
	bool busy = fun_busy() || mission_busy() || intro_sound_busy() || radio_busy() || plugins_busy() || wear_busy() || visual_busy() || look_busy() || s_cr.phase || g_cars.request || s_ptN || s_objN || guards || s_making >= 0 || g_tp.active || g_warp.active || g_vsPhase == 1 || g_vsPhase == 2;
	if (ticks < 90 || visual_busy() || (busy && ticks < 450)) return false; /* never with our hooks still in the game */
	gone = g_gone = true;
	__atomic_fetch_or(&g_args->loaded, 2, __ATOMIC_SEQ_CST);
	return true;
}

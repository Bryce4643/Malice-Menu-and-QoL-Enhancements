/* The look of another character on the real Jason or Lucia: for the game, its story and its scenes nothing changes, only
 * what is seen.  It is the outfit changer's way (teleport.c) with the other character's model: the last argument 0 of
 * NATIVE_0x33E80177B03DA5B6 puts on a whole look, with head, hair and body.  The idea and what the game does with it
 * afterwards are from Kerosene (MIT, wearlook.cpp).  The game dresses its leads again by itself (scenes, safe houses,
 * loading), so the files stay loaded and the look goes back on as soon as most of it is gone.
 * Included by teleport_wear.inc. */
enum { LIKE_OFF, LIKE_LEAD, LIKE_MODEL, LIKE_FILES, LIKE_ON };
#define ANIMALS_FIRST 3 /* kModelCats: the lists of animals */
#define ANIMALS_LAST 10
static struct {
	int phase;
	bool quiet, back, asked, loading, held, learned;
	int32_t since, looked, put, window, puts;
	uint64_t model;
	ModelToken token;
	uint32_t watch[LOOK_PIECES], watched; /* the pieces that came with the look */
	uint32_t last;
} s_li;
static SavedLook s_was, s_now;
static int s_ownBack; /* the lead (1, 2) whose own clothes are going back on */

static int lead_index(uint64_t model)
{
	return model == KEY_JASON ? 1 : model == KEY_LUCIA ? 2 : 0;
}
/* A person from the lists, who is not Jason or Lucia. */
static bool like_possible(uint64_t model)
{
	if (is_lead(model)) return false;
	bool found = false;
	for (int c = 0; c < MODEL_CATS; ++c)
		for (int i = 0; i < kModelCats[c].count; ++i) {
			if (kModels[kModelCats[c].first + i].key != model) continue;
			if (c >= ANIMALS_FIRST && c <= ANIMALS_LAST) return false;
			found = true;
		}
	return found;
}
static void own_keep(void)
{
	__atomic_fetch_add(&g_own.changed, 1, __ATOMIC_SEQ_CST);
}
/* Lets go of what is loaded; what is worn stays on. */
static void like_drop(void)
{
	if (s_li.held) ((void (*)(ModelToken*))GAME_APPEARANCE_RELEASE)(&s_li.token);
	if (s_li.loading) nat2(NATIVE_0xD742B065B5269106, s_li.model, 0);
	s_li.held = s_li.loading = false;
	s_li.phase = LIKE_OFF;
}
static void like_fail(const char* text)
{
	like_drop();
	wear_text(text, "");
	if (!s_li.quiet) {
		sound(6);
		help_text(text);
	}
}
static void like_start(uint64_t model, bool quiet)
{
	like_drop();
	memset(&s_li, 0, sizeof s_li);
	s_li.model = model;
	s_li.quiet = quiet;
	s_li.back = is_lead(model);
	s_li.since = g_frame;
	s_li.phase = LIKE_LEAD;
	wear_text("Changing...", "");
}
/* Their own look back on the lead the player is now: the model's own first, then the clothes from before. */
static void like_back(bool quiet)
{
	Entity ped;
	uint64_t model = wear_model(&ped);
	int who = lead_index(model);
	if (!who || !(g_own.dressed & who)) {
		like_drop();
		if (!quiet) wear_say(who ? "This is your own look" : "Pick Jason or Lucia in the Model Changer", who != 0);
		return;
	}
	like_start(model, quiet);
}
static bool like_away(void)
{
	return (nat0(NATIVE_IS_PLAYER_SWITCH_IN_PROGRESS) | nat0(NATIVE_IS_SCREEN_FADED_OUT)) & 1;
}
/* What the lead had on before any look, once. */
static bool like_own(int who, const SavedLook* now)
{
	if (g_own.dressed & who) return true;
	if (!now->count) return false;
	g_own.look[who - 1] = *now;
	g_own.dressed |= who;
	own_keep();
	return true;
}
static bool like_has(const SavedLook* list, uint32_t item)
{
	for (uint32_t i = 0; i < list->count; ++i)
		if (list->piece[i][0] == item) return true;
	return false;
}
static bool like_put(const Entity* ped, int who)
{
	if (wear_read(&s_now) <= 0 || !s_now.count) return false;
	if (!s_li.back && !like_own(who, &s_now)) return false;
	if (!(nat5(NATIVE_0x33E80177B03DA5B6, ped->slot[0], ped->slot[1], s_li.token.lo, s_li.token.hi, 0) & 1)) return false;
	s_was = s_now;
	s_li.put = s_li.looked = g_frame;
	s_li.last = 0;
	if (g_frame - s_li.window > 3000 || !s_li.puts) s_li.window = g_frame, s_li.puts = 0;
	++s_li.puts;
	return true;
}
static void like_done(int who)
{
	uint32_t lead = ((ModelToken (*)(uint64_t, int))GAME_APPEARANCE_CREATE)(who == 1 ? KEY_JASON : KEY_LUCIA, 0).hi;
	wear_text("Done", "");
	if (!s_li.quiet) sound(3);
	if ((lead ^ s_li.token.hi) & 0x10) /* the body the look was made for */
		help_text(who == 1 ? "This look was made for a woman's body and can look stretched on Jason. It fits Lucia better."
		                   : "This look was made for a man's body and can look stretched on Lucia. It fits Jason better.");
	s_li.quiet = true;
}
static void like_tick(void)
{
	if (!s_li.phase || g_mdlReq || g_mdl.state) return;
	Entity ped;
	uint64_t model = wear_model(&ped);
	int who = lead_index(model);
	if (s_li.phase == LIKE_FILES && (!who || like_away())) s_li.since = g_frame; /* a loading screen does not count */
	int32_t age = g_frame - s_li.since;
	switch (s_li.phase) {
	case LIKE_LEAD:
		if (!g_own.loaded || !model) {
			if (age > 600) like_fail("Not possible right now");
			return;
		}
		if (!who) { /* somebody else altogether: the real one first */
			if (s_li.asked) {
				if (age > 60) like_fail("Not possible right now. Get out of the vehicle, or pick Jason or Lucia first.");
				return;
			}
			uintptr_t was = model_entity_pointer((Entity*)(void*)g_mdl.saved_ped_id);
			uint64_t before = was ? *(uint64_t*)(*(uintptr_t*)(was + 0x20) + 0x60) : 0;
			g_mdlKey = is_lead(before) ? before : KEY_JASON;
			g_mdlReq = 5;
			s_li.asked = true;
			s_li.since = g_frame;
			return;
		}
		if (!(nat2(NATIVE_0xF848F103C6D37271, s_li.model, 0) & 1) || !(nat2(NATIVE_IS_MODEL_A_PED, s_li.model, 0) & 1)) {
			like_fail("The game does not have this character");
			return;
		}
		nat2(NATIVE_REQUEST_MODEL, s_li.model, 0);
		s_li.loading = true;
		s_li.since = g_frame;
		s_li.phase = LIKE_MODEL;
		return;
	case LIKE_MODEL:
		if (!(nat2(NATIVE_0x622A2E49ED7C4747, s_li.model, 0) & 1)) {
			if (age >= 600) like_fail("This character did not load");
			else if (age % 30 == 29) nat2(NATIVE_REQUEST_MODEL, s_li.model, 0);
			return;
		}
		s_li.token = ((ModelToken (*)(uint64_t, int))GAME_APPEARANCE_CREATE)(s_li.model, 0);
		if (!(uint32_t)s_li.token.lo) {
			like_fail("This character has no look to wear");
			return;
		}
		((void (*)(ModelToken*, int, void*, ModelRequestArgs))GAME_APPEARANCE_START)(&s_li.token, 0, model_tick_z,
		                                                                           (ModelRequestArgs){{0}});
		s_li.held = true;
		s_li.since = g_frame;
		s_li.phase = LIKE_FILES;
		return;
	case LIKE_FILES:
		if (age >= 900) {
			like_fail("The game did not take this look");
			return;
		}
		if (!who || like_away() || !(nat2(NATIVE_0xFCB8DFE9665755DB, s_li.token.lo, s_li.token.hi) & 1)) return;
		if (age % 10 || !like_put(&ped, who)) return;
		nat2(NATIVE_0xD742B065B5269106, s_li.model, 0);
		s_li.loading = false;
		s_li.phase = LIKE_ON;
		return;
	}
	/* on: every quarter of a second, and faster in a scene */
	if (g_frame - s_li.looked < (nat0(NATIVE_IS_CUTSCENE_PLAYING) & 1 ? 5 : 15) || !who || like_away()) return;
	s_li.looked = g_frame;
	int32_t since = g_frame - s_li.put;
	if (wear_read(&s_now) <= 0 || !s_now.count) return;
	if (s_li.back) {
		if (since < 120) return;
		like_drop();
		s_ownBack = who;
		wear_start(&g_own.look[who - 1], s_li.quiet);
		return;
	}
	if (!s_li.learned) { /* which pieces are the look's: the new ones, once they stay the same */
		uint32_t fresh = 0, sum = s_now.count;
		for (uint32_t i = 0; i < s_now.count; ++i) {
			sum = sum * 31 + s_now.piece[i][0];
			if (!like_has(&s_was, s_now.piece[i][0])) s_li.watch[fresh++] = s_now.piece[i][0];
		}
		bool calm = sum == s_li.last;
		s_li.last = sum;
		if (since < 30 || !calm || (!fresh && since < 300)) return;
		if (!fresh) /* it was on already */
			for (; fresh < s_now.count; ++fresh) s_li.watch[fresh] = s_now.piece[fresh][0];
		s_li.watched = fresh;
		s_li.learned = true;
		like_done(who);
		return;
	}
	uint32_t there = 0;
	for (uint32_t i = 0; i < s_li.watched; ++i) there += like_has(&s_now, s_li.watch[i]);
	if (there * 2 >= s_li.watched) return;
	/* a mission that insists on its own clothes gets a rest in between */
	if (since < (s_li.puts > 10 && g_frame - s_li.window <= 3000 ? 600 : 45)) return;
	like_put(&ped, who);
}

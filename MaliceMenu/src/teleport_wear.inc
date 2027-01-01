#include "mission.h"
#include "runtime.h"
#include "offsets.h"

/* Saved appearances: the model and every piece worn, as the game's own appearance request lists them (item, variant).
 * To wear one, the model is changed first if it has to be, then what is on is changed piece by piece into what was
 * saved, in one request.  g_wear is kept as a file by the loader's helper (main.c, keep_serve). */
#define KEY_LUCIA UINT64_C(0x6b13b6b43f959856)
#define KEY_JASON UINT64_C(0xfbf1dae41545b75d)
enum { WEAR_NONE, WEAR_MODEL, WEAR_SETTLE, WEAR_LOAD };
static struct {
	int phase;
	bool asked, quiet, failed;
	int32_t since;
	SavedLook want;
	uint32_t handle, token_type;
	uint8_t* slot;
	uint64_t token;
	int on;
} s_we;
static SavedLook s_mine;   /* what the player had on when a mission replay needed Jason or Lucia */
static bool s_mineDue;
static bool s_byHand;      /* the player took another model during this mission: leave it */

static bool is_lead(uint64_t model)
{
	return model == KEY_LUCIA || model == KEY_JASON;
}
static void wear_text(const char* a, const char* b)
{
	unsigned n = 0;
	for (; *a && n < sizeof g_wearText - 1; ++a) g_wearText[n++] = *a;
	for (; *b && n < sizeof g_wearText - 1; ++b) g_wearText[n++] = *b;
	g_wearText[n] = 0;
	++g_rev;
}
static void wear_say(const char* text, bool good)
{
	wear_text(text, "");
	if (!s_we.quiet) sound(good ? 3 : 6);
}
static void wear_keep(void)
{
	__atomic_fetch_add(&g_wear.changed, 1, __ATOMIC_SEQ_CST);
	++g_rev;
}
static uint64_t wear_model(Entity* ped)
{
	NativeResult r = nat_result(NATIVE_PLAYER_PED_ID, NULL, 0);
	*ped = (Entity){{r.slot[0], r.slot[1]}};
	uintptr_t body = model_entity_pointer(ped);
	return body ? *(uint64_t*)(*(uintptr_t*)(body + 0x20) + 0x60) : 0;
}
static bool wear_seated(const Entity* ped)
{
	uint64_t args[] = {ped->slot[0], ped->slot[1], 0};
	NativeResult r = nat_result(NATIVE_GET_VEHICLE_PED_IS_IN, args, 3);
	return r.slot[0] | r.slot[1];
}
/* A request filled with what the ped wears; UINT32_MAX: none. */
static uint32_t wear_request(const Entity* ped, uint8_t** slot)
{
	uint32_t handle = (uint32_t)nat0(NATIVE_0xF3C87E2F9F2FF6B1);
	if ((uint16_t)handle == UINT16_MAX) return UINT32_MAX;
	*slot = (uint8_t*)(uintptr_t)(GAME_APPEARANCE_SLOTS + ((handle & 0xffffu) << 7));
	if (nat3(NATIVE_0xB50C7619AE6B8700, ped->slot[0], ped->slot[1], handle) & 1) return handle;
	nat1(NATIVE_0x8D7FC24751107432, handle);
	return UINT32_MAX;
}
/* 1 read, 0 nobody there, -1 more pieces than fit. */
static int wear_read(SavedLook* to)
{
	Entity ped;
	uint64_t model = wear_model(&ped);
	if (!model) return 0;
	memset(to, 0, sizeof *to);
	to->model = model;
	uint8_t* slot;
	uint32_t handle = wear_request(&ped, &slot);
	if (handle == UINT32_MAX) return 1; /* an animal: nothing to wear */
	uint32_t count = *(uint32_t*)(void*)(slot + 0x4c);
	const uint32_t* items = *(const uint32_t**)(void*)(slot + 0x50);
	int result = !items || count <= LOOK_PIECES ? 1 : -1;
	if (items && result > 0) {
		memcpy(to->piece, items, count * sizeof to->piece[0]);
		to->count = count;
	}
	nat1(NATIVE_0x8D7FC24751107432, handle);
	return result;
}

static void wear_start(const SavedLook* look, bool quiet)
{
	s_we.want = *look;
	s_we.quiet = quiet;
	s_we.asked = s_we.failed = false;
	s_we.since = g_frame;
	s_we.phase = WEAR_MODEL;
	wear_text("Changing...", "");
}
static void wear_end(const char* text, bool good)
{
	s_we.phase = WEAR_NONE;
	s_we.failed = !good;
	wear_say(text, good);
}
static bool has_piece(const uint32_t (*list)[2], uint32_t count, const uint32_t piece[2])
{
	for (uint32_t i = 0; i < count; ++i)
		if (list[i][0] == piece[0] && list[i][1] == piece[1]) return true;
	return false;
}
static void wear_dress(const Entity* ped)
{
	static uint32_t now_on[LOOK_PIECES][2]; /* the game's own list moves while it is changed */
	uint8_t* slot;
	uint32_t handle = s_we.want.count ? wear_request(ped, &slot) : UINT32_MAX;
	if (handle == UINT32_MAX) {
		wear_end(s_we.want.count ? "The game did not take the clothes" : "Done", !s_we.want.count);
		return;
	}
	uint32_t count = *(uint32_t*)(void*)(slot + 0x4c);
	const uint32_t* items = *(const uint32_t**)(void*)(slot + 0x50);
	if (!items) count = 0;
	if (count > LOOK_PIECES) {
		nat1(NATIVE_0x8D7FC24751107432, handle);
		wear_end("Too many pieces of clothing", false);
		return;
	}
	if (count) memcpy(now_on, items, count * sizeof now_on[0]);
	const uint32_t (*want)[2] = (const uint32_t (*)[2])s_we.want.piece;
	int changed = 0, refused = 0;
	for (uint32_t i = 0; i < count; ++i)
		if (!has_piece(want, s_we.want.count, now_on[i])) nat2(NATIVE_0x015459341C6A1F83, handle, now_on[i][0]), ++changed;
	for (uint32_t i = 0; i < s_we.want.count; ++i) {
		if (has_piece((const uint32_t (*)[2])now_on, count, want[i])) continue;
		uint64_t pair = (uint64_t)want[i][1] << 32 | want[i][0];
		if (nat2(NATIVE_0x702229C7017811F7, handle, pair) & 1) ++changed;
		else ++refused;
	}
	if (!changed || !((int (*)(void*))GAME_REQUEST_VALID)(slot)) {
		nat1(NATIVE_0x8D7FC24751107432, handle);
		wear_end(changed || refused ? "The game did not take the clothes" : "Done", !changed && !refused);
		return;
	}
	((void (*)(void*, int, void*, WdStreamArgs))GAME_APPEARANCE_START)(slot, 6, wd_tick_z, (WdStreamArgs){{0}});
	s_we.handle = handle;
	s_we.slot = slot;
	s_we.token = *(uint64_t*)(void*)slot;
	s_we.token_type = *(uint32_t*)(void*)(slot + 8);
	s_we.since = g_frame;
	s_we.on = refused;
	s_we.phase = WEAR_LOAD;
}
static void wear_step(void)
{
	Entity ped;
	uint64_t model = wear_model(&ped);
	int32_t age = g_frame - s_we.since;
	switch (s_we.phase) {
	case WEAR_MODEL:
		if (model == s_we.want.model) {
			s_we.phase = WEAR_SETTLE;
			s_we.since = g_frame;
			return;
		}
		if (g_mdlReq || g_mdl.state) return; /* gives up by itself */
		if (s_we.asked) {
			if (age > 60) wear_end(is_lead(s_we.want.model) ? "Switch to that character first" : "The game did not take this model", false);
			return;
		}
		if (!model || age > 600) {
			if (age > 600) wear_end("Not possible right now", false);
			return;
		}
		if (wear_seated(&ped)) {
			wear_end("Get out of the vehicle first", false);
			return;
		}
		g_mdlKey = s_we.want.model;
		g_mdlReq = is_lead(g_mdlKey) ? 5 : 4;
		s_we.asked = true;
		s_we.since = g_frame;
		return;
	case WEAR_SETTLE:
		if (model != s_we.want.model) {
			wear_end("The game changed the model back", false);
			return;
		}
		if (age < 25 || wd_tick_w.active || g_mdl.outfit_active || g_mdl.state) return;
		wear_dress(&ped);
		return;
	case WEAR_LOAD: {
		bool there = nat2(NATIVE_0xFCB8DFE9665755DB, s_we.token, s_we.token_type) & 1, good = false;
		if (!there && age < 301) return;
		if (there && model == s_we.want.model)
			good = nat5(NATIVE_0x33E80177B03DA5B6, ped.slot[0], ped.slot[1], s_we.token, s_we.token_type, 0) & 1;
		((void (*)(void*))GAME_APPEARANCE_RELEASE)(s_we.slot);
		nat1(NATIVE_0x8D7FC24751107432, s_we.handle);
		wear_end(!good ? "The clothes did not load" : s_we.on ? "Done, without a few pieces" : "Done", good);
		return;
	}
	}
}

#include "teleport_like.inc"

/* A saved appearance, the way the player chose: as a look on the real one, or as that person. */
static void wear_any(const SavedLook* look, bool quiet)
{
	if (g_lookStay && like_possible(look->model)) {
		like_start(look->model, quiet);
		return;
	}
	like_drop();
	s_ownBack = lead_index(look->model);
	wear_start(look, quiet);
}

/* ---- Jason or Lucia for a mission ---- */
/* Asked every frame by the replay: 1 the player is one of them, 0 on the way, -1 not possible. */
int wear_lead(int who)
{
	static int32_t asked;
	Entity ped;
	uint64_t model = wear_model(&ped);
	if (!model || s_we.phase || g_mdlReq || g_mdl.state) return 0;
	if (is_lead(model)) {
		asked = 0;
		if (s_mineDue && g_lookStay && like_possible(s_mine.model)) { /* keeps the look, scenes included */
			s_mineDue = false;
			like_start(s_mine.model, true);
		}
		return 1;
	}
	if (asked) { /* the model changer has answered */
		if (g_frame - asked < 30) return 0;
		asked = 0;
		s_mineDue = false;
		return -1;
	}
	if (wear_seated(&ped)) return -1;
	if (wear_read(&s_mine) > 0) s_mineDue = true;
	/* the one the player was, if the mission does not mind */
	uintptr_t was = model_entity_pointer((Entity*)(void*)g_mdl.saved_ped_id);
	uint64_t before = was ? *(uint64_t*)(*(uintptr_t*)(was + 0x20) + 0x60) : 0;
	g_mdlKey = who == 1 ? KEY_JASON : who == 2 ? KEY_LUCIA : is_lead(before) ? before : KEY_JASON;
	g_mdlReq = 5;
	if (s_mineDue && !(g_lookStay && like_possible(s_mine.model)))
		help_text("The game only starts this mission for Jason or Lucia. Your own look comes back as soon as you can move.");
	asked = g_frame | 1;
	return 0;
}

/* The look for missions, or the one the player had on when the replay was asked for, goes on once the player can move, and again when the game took it off: at most five times in a
 * mission.  Never during a scene (scene_playing in teleport_model.inc).  While it is another person, the real one has
 * to stay near, or the mission is lost for leaving them behind. */
static void wear_missions(bool calm, uint64_t model)
{
	static bool in_mission, dressed;
	static int tries;
	static int32_t looked, free_since, followed;
	if (g_frame - looked >= 60 || g_frame < looked) {
		looked = g_frame;
		bool now = mission_played();
		if (now != in_mission) tries = 0, s_byHand = false;
		in_mission = now;
	}
	int chosen = g_wear.missions - 1;
	uint64_t look = g_lookStay && chosen >= 0 && chosen < LOOKS ? g_wear.look[chosen].model : 0;
	if (dressed && !in_mission && !mission_replaying()) {
		dressed = false;
		like_back(true);
	}
	if (look && like_possible(look)) {
		if (in_mission && !tries && lead_index(model)) {
			tries = 1;
			if (!s_li.phase || s_li.model != look) {
				dressed = !s_li.phase; /* one the player already wears is not taken off afterwards */
				like_start(look, true);
			}
		}
		if (!s_mineDue) return;
	}
	if (!calm) {
		free_since = g_frame;
		return;
	}
	if (g_frame - free_since < 120 || s_we.phase) return;
	if (!in_mission) {
		if (s_mineDue && !mission_replaying()) { /* over: what the player had on before it */
			s_mineDue = false;
			if (is_lead(model)) wear_start(&s_mine, true);
		}
		return;
	}
	int slot = g_wear.missions - 1;
	const SavedLook* want = s_mineDue ? &s_mine : slot >= 0 && slot < LOOKS ? &g_wear.look[slot] : 0;
	if (!want || !want->model) return;
	if (!is_lead(model) && g_frame - followed >= 60) {
		followed = g_frame;
		Entity lead = {{g_mdl.saved_ped_id[0], g_mdl.saved_ped_id[1]}}, me;
		if (model_entity_pointer(&lead) && wear_model(&me)) {
			uint64_t a[] = {lead.slot[0], lead.slot[1], 1}, b[] = {me.slot[0], me.slot[1], 1};
			NativeVector3 there = nat_vec3(NATIVE_GET_ENTITY_COORDS, a, 3), here = nat_vec3(NATIVE_GET_ENTITY_COORDS, b, 3);
			float x = there.x - here.x, y = there.y - here.y, z = there.z - here.z;
			if (x * x + y * y + z * z > 25.0f * 25.0f) create_ped_at(lead.slot, here.x + 1.5f, here.y, here.z);
		}
	}
	static bool worn;
	if (model != want->model || !tries) worn = false;
	if (worn || tries >= 5 || s_byHand) return;
	if (is_lead(want->model) && want->model != model) return; /* clothes for the other one */
	if (s_we.failed && tries >= 2) return;
	++tries;
	worn = true;
	wear_start(want, true);
	free_since = g_frame;
}

/* ---- at the start ---- */
/* .applying is written to the file first and taken out half a minute later: a game that closed in between is not dressed
 * the same way again. */
static void wear_at_start(bool calm, uint64_t model)
{
	static int step;
	static int32_t since;
	if (step == 4 || !g_wear.loaded) return;
	int slot = g_wear.start - 1;
	if (!step) {
		step = 1;
		since = g_frame;
		if (g_wear.applying) {
			g_wear.applying = g_wear.start = 0;
			wear_keep();
			help_text("Your appearance was not loaded: the game closed right after loading it last time.");
			step = 4;
			return;
		}
	}
	if (slot < 0 || slot >= LOOKS || !g_wear.look[slot].model) {
		if (step == 3) g_wear.applying = 0, wear_keep();
		step = 4;
		return;
	}
	const SavedLook* want = &g_wear.look[slot];
	if (step == 1) { /* the player has to be free for a few seconds */
		if (!calm || g_wearReq || s_we.phase || mission_replaying() || mission_played()) since = g_frame;
		if (g_frame - since < 300) return;
		if (is_lead(want->model) && want->model != model) {
			step = 4; /* clothes for the other one: the story decides who you are */
			return;
		}
		g_wear.applying = 1;
		wear_keep();
		step = 2;
		since = g_frame;
	} else if (step == 2 && g_frame - since >= 60) {
		if (!calm) return;
		wear_any(want, true);
		step = 3;
		since = g_frame;
	} else if (step == 3 && g_frame - since >= 1200) {
		g_wear.applying = 0;
		wear_keep();
		step = 4;
	}
}

static bool wear_calm(uint64_t* model)
{
	Entity ped;
	*model = wear_model(&ped);
	if (!*model || g_ui_active || g_tp.active || g_mdlReq || g_mdl.state || wear_seated(&ped)) return false;
	return !((nat0(NATIVE_IS_CUTSCENE_PLAYING) | nat0(NATIVE_IS_PLAYER_SWITCH_IN_PROGRESS) | nat0(NATIVE_IS_SCREEN_FADED_OUT)) & 1);
}

bool wear_busy(void)
{
	return s_we.phase != WEAR_NONE || s_li.phase != LIKE_OFF;
}
/* A uniform for a plugin.  A look that was on before comes back after it. */
int plugin_wear(uint64_t model)
{
	static uint64_t before, given;
	if (model && !like_possible(model)) return -1;
	if (!g_wear.loaded || s_we.phase || g_wearReq || g_mdlReq || g_mdl.state || (s_li.phase && s_li.phase != LIKE_ON)) return 0;
	uint64_t now = s_li.phase == LIKE_ON && !s_li.back ? s_li.model : 0;
	if (model) {
		if (!given) before = now;
		if (now != model) like_start(model, true);
		given = model;
		return 1;
	}
	if (now && now == given) { /* the player may have picked another one in the meantime: that stays */
		if (before) like_start(before, true);
		else like_back(true);
	}
	given = 0;
	return 1;
}
static void wear_tick(void)
{
	static bool checked;
	if (!checked && g_wear.loaded) {
		checked = true;
		if ((unsigned)g_wear.start > LOOKS) g_wear.start = 0;
		if ((unsigned)g_wear.missions > LOOKS) g_wear.missions = 0;
		for (int i = 0; i < LOOKS; ++i)
			if (g_wear.look[i].count > LOOK_PIECES) memset(&g_wear.look[i], 0, sizeof g_wear.look[i]);
		wear_text("Ready", "");
	}
	if (s_we.phase) {
		wear_step();
		if (!s_we.phase && s_ownBack) { /* their own again: the next look asks for it anew */
			if (!s_we.failed) g_own.dressed &= ~s_ownBack, own_keep();
			s_ownBack = 0;
		}
		return;
	}
	if (*(volatile uint32_t*)&g_args->stop || !checked) {
		like_drop();
		if (g_wearReq) g_wearReq = 0, sound(6);
		return;
	}
	int request = g_wearReq, what = request / 100, slot = request % 100;
	g_wearReq = 0;
	s_we.quiet = false;
	if (request == 1) { /* the first empty one */
		for (slot = 0; slot < LOOKS && g_wear.look[slot].model; ++slot) {}
		what = 2;
		if (slot == LOOKS) {
			wear_say("All slots are full: open one to save over it", false);
			return;
		}
	}
	if (request == 600) { /* picked in the Model Changer */
		uint64_t key = kModels[g_mdlIdx].key, now;
		Entity ped;
		if (like_possible(key))
			like_start(key, false);
		else if (is_lead(key) && (now = wear_model(&ped)) == key && g_own.dressed & lead_index(key))
			like_back(false);
		else {
			like_drop();
			g_mdlReq = 2;
		}
		return;
	}
	if (request == 700) {
		like_back(false);
		return;
	}
	if (request && (unsigned)slot < LOOKS) {
		SavedLook* look = &g_wear.look[slot];
		if (what == 2) {
			SavedLook now;
			int got = wear_read(&now);
			if (got > 0) {
				*look = now;
				wear_keep();
			}
			wear_say(got > 0 ? "Saved" : got < 0 ? "Too many pieces of clothing" : "Not possible right now", got > 0);
		} else if (!look->model)
			wear_say("This slot is empty", false);
		else if (what == 1) {
			if (scene_playing()) wear_say("Not during a cutscene", false);
			else wear_any(look, false);
		} else if (what == 3 || what == 4) {
			volatile int32_t* use = what == 3 ? &g_wear.start : &g_wear.missions;
			*use = *use == slot + 1 ? 0 : slot + 1;
			wear_keep();
			wear_say(*use ? what == 3 ? "Put on when the game starts" : "Put on in missions" : "Not used by itself any more", true);
		} else if (what == 5) {
			memset(look, 0, sizeof *look);
			if (g_wear.start == slot + 1) g_wear.start = 0;
			if (g_wear.missions == slot + 1) g_wear.missions = 0;
			wear_keep();
			wear_say("Deleted", true);
		}
		return;
	}
	if (g_mdl.state && !g_mdl.spawn) s_byHand = true; /* not asked for in here: that has a phase of its own */
	like_tick();
	uint64_t model;
	bool calm = wear_calm(&model);
	wear_at_start(calm, model);
	wear_missions(calm, model);
}

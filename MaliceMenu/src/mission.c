/* Mission replay: X on a tile of the pause menu's Story Recap offers that mission again.
 * The game has no replay of its own, but it offers every mission that is open and not done.  So the mission's marks are
 * taken off, the game puts its marker on the map, the player is brought there, and once the mission is over the marks
 * go back and so does the player.  Every change is a step that can be checked and undone (g_replay). */
#include "mission.h"
#include "globals.h"
#include "items.h"
#include "natives.h"
#include "offsets.h"
#include "runtime.h"
#include "tables.h"
#include "teleport.h"
#include "visual.h"

#define AT(p, off, type) (*(volatile type*)((uintptr_t)(p) + (off)))
#define GAME(rva) ((uintptr_t)g_args->game_base + (rva))
/* the game's tables, all of one kind: {groups, -, pointer}, groups of 16 */
#define STATES GAME(0xC2BCCB8)   /* 0xd0 each: id, +0x18 flags, +0x58 marker */
#define DEFINED GAME(0xC2B8220)  /* 0x10 each: key, definition */
#define RUNNING GAME(0xC2B8668)  /* 0x10 each: key, -> above 0 while it is played */
#define ALLOWED GAME(0xAF7F230)  /* 8 each: key */
#define CONTACTS GAME(0xB09E280) /* 0x10 each: id, person */
#define WHEN_CONTACT GAME(0xA069790)
#define WHEN_HOUR GAME(0xA0698D0)
#define WHEN_LEAD GAME(0xA06A820)
#define CONTACT_CLASS GAME(0xA0B8530)
#define PAUSE_FLAGS 0xAD0E3DC /* 0x0c: the pause menu; next byte: time stands still */

#define FN_OPEN GAME(0x6a55d70)  /* 0x480014E54CD33903: (id, on) */
#define FN_MARK GAME(0x6a56150)  /* 0xF7049FB4CE6EA969: (id, bit) */
#define FN_UNMARK GAME(0x6a56ba0) /* 0xC663AE0D5D968A80: (id, bit) */
#define FN_BUSY GAME(0x53e7ec0)  /* (id, on): what the story script's own call ends in, 0x6a59e30 */
#define FN_ALLOW GAME(0x6ce9260) /* 0x7467DC6EF5A16C74: (key, key, on) */
#define FN_PLAYER GAME(0x6b99230)
#define FN_LEAD GAME(0x6b995b0)  /* 0x6BB683FC651CCE47: (player) -> name */

#define JASON UINT32_C(0x257e5bac)
#define LUCIA UINT32_C(0x2fe5af54)
#define JASON_NAME UINT32_C(0x072b3ff4)
/* texts of the pause menu */
#define TEXT_RECAP UINT32_C(0x33532569)  /* "Story Recap" */
#define TEXT_OPENED UINT32_C(0xab436933) /* looked up right after it when its page opens */
#define TEXT_LEFT UINT32_C(0x817b2949)   /* back to Progress */
#define IS_OPEN 1u
#define IS_DONE 0x80u
#define IS_OTHER 0x400u
#define IS_HELD 0x80000000u
#define IS_BUSY 4u        /* the story script holds it from its start to its end */
#define IS_STARTED 0x2000u
#define NO_STATE UINT32_MAX

enum { STEP_ALLOW = 1, STEP_OPEN, STEP_CONTACT, STEP_DONE, STEP_OTHER };
enum { OFF, LEAVE, ASK, WHO, APPLY, MARKER, TRAVEL, PLAY, OVER, UNDO, BACK, WATCH };

ReplayMail g_replay = {.magic = REPLAY_MAGIC, .version = 1};
int32_t g_rpOn = 1, g_rpLog[8];
int32_t g_txOn;
uint32_t g_txN, g_txSeen[1024];
volatile int32_t g_rpReq;
char g_rpText[64] = "None";
static int s_lead;
static volatile int32_t s_picked = -1, s_answer; /* from the controller: a tile; 1 yes, 2 no */
static volatile int32_t s_phase;
static int32_t s_at, s_tries, s_place, s_wrong;
static volatile int32_t s_menu; /* when the pause menu was last seen open during the mission */
static bool s_return, s_again;
static int s_taken; /* to the mission's place, as it had no marker from afar: 1 looked for it, 2 brought there */

/* ---- the game's tables ---- */
static bool good(uintptr_t p)
{
	return p >= g_args->game_base && p < UINT64_C(0x8000000000) && !(p & 7);
}
static uintptr_t table_at(uintptr_t table, uint32_t size, uint32_t slot)
{
	uintptr_t first = AT(table, 8, uintptr_t) + (uintptr_t)(slot >> 4) * (16 + 16 * size);
	return AT(first, slot & 15, uint8_t) < 0x80 ? first + 16 + (uintptr_t)(slot & 15) * size : 0;
}
static uint32_t table_slots(uintptr_t table)
{
	uint32_t groups = AT(table, 0, uint32_t);
	return good(AT(table, 8, uintptr_t)) && groups && groups <= 0x4000 && !(groups & (groups - 1)) ? groups * 16 : 0;
}
static uintptr_t table_find(uintptr_t table, uint32_t size, uint64_t key, bool wide)
{
	uint32_t groups = table_slots(table) / 16;
	uint32_t group = (uint32_t)key >> 7;
	for (uint32_t n = 0; n < groups; ++n, ++group) {
		group &= groups - 1;
		uintptr_t first = AT(table, 8, uintptr_t) + (uintptr_t)group * (16 + 16 * size);
		bool end = false;
		for (uint32_t i = 0; i < 16; ++i) {
			uint8_t tag = AT(first, i, uint8_t);
			end |= tag == 0x80;
			uintptr_t entry = first + 16 + (uintptr_t)i * size;
			if (tag == ((uint32_t)key & 0x7f) && (wide ? AT(entry, 0, uint64_t) == key : AT(entry, 0, uint32_t) == (uint32_t)key)) return entry;
		}
		if (end) return 0;
	}
	return 0;
}
static uint64_t mix(uint64_t x)
{
	x = (x ^ x >> 33) * UINT64_C(0xff51afd7ed558ccd);
	x = (x ^ x >> 33) * UINT64_C(0xc4ceb9fe1a85ec53);
	return x ^ x >> 33;
}
/* The game's hash of a 16 byte key (MurmurHash3, x64, 128 bit; both halves added). */
static uint64_t key_hash(const uint64_t key[2])
{
	const uint64_t c1 = UINT64_C(0x87c37b91114253d5), c2 = UINT64_C(0x4cf5ad432745937f);
#define ROL(x, n) ((x) << (n) | (x) >> (64 - (n)))
	if (!(key[0] | key[1])) return 0;
	uint64_t a = key[0] * c1, b = key[1] * c2;
	a = ROL(a, 31) * c2;
	b = ROL(b, 33) * c1;
	a = ROL(a, 27) * 5 + 0x52dce729;
	b = (ROL(b, 31) + a) * 5 + 0x38495ab5;
	a ^= 16;
	b ^= 16;
	a += b;
	b += a;
	return mix(a) + mix(b);
#undef ROL
}
static uint32_t state_flags(uint32_t id)
{
	uintptr_t entry = table_find(STATES, 0xd0, id, false);
	return entry ? AT(entry, 0x18, uint32_t) : NO_STATE;
}
static bool is_done(uint32_t id)
{
	uint32_t flags = state_flags(id);
	return flags != NO_STATE && (flags & (IS_DONE | 0x80000000u)) == IS_DONE;
}
static int32_t is_played(const uint64_t key[2])
{
	if (!(key[0] | key[1])) return 0;
	uintptr_t entry = table_find(RUNNING, 0x10, key_hash(key), true), value = entry ? AT(entry, 8, uintptr_t) : 0;
	return good(value) ? AT(value, 0, int32_t) : -1;
}
static uintptr_t contact(uint32_t id)
{
	uintptr_t entry = table_find(CONTACTS, 0x10, id, false), person = entry ? AT(entry, 8, uintptr_t) : 0;
	uintptr_t state = good(person) ? AT(person, 0x158, uintptr_t) : 0;
	return good(state) && AT(state, 0, uintptr_t) == CONTACT_CLASS && AT(state, 0x20, uintptr_t) == person ? state : 0;
}
/* The mission's definition; played: is any story mission going on. */
static uintptr_t definition(uint32_t id, bool* played)
{
	uintptr_t found = 0;
	*played = false;
	uint32_t slots = table_slots(DEFINED);
	for (uint32_t i = 0; i < slots; ++i) {
		uintptr_t entry = table_at(DEFINED, 0x10, i), def = entry ? AT(entry, 8, uintptr_t) : 0;
		if (!good(def)) continue;
		uint32_t own = AT(def, 0x10, uint32_t);
		if (own == id) found = def;
		for (int p = 0; p < MISSION_PARTS; ++p)
			if (kMissionParts[p].id == own) {
				uint64_t key[2] = {AT(def, 0, uint64_t), AT(def, 8, uint64_t)};
				*played |= is_played(key) > 0;
			}
	}
	return found;
}

/* ---- the steps ---- */
static bool step_made(const ReplayStep* step)
{
	if (step->kind == STEP_ALLOW) return table_find(ALLOWED, 8, key_hash(g_replay.key), true) != 0;
	if (step->kind == STEP_CONTACT) {
		uintptr_t person = contact(step->id);
		return person && !AT(person, 0x12, uint8_t);
	}
	uint32_t flags = state_flags(step->id);
	if (flags == NO_STATE) return false;
	return step->kind == STEP_OPEN ? flags & IS_OPEN : !(flags & (step->kind == STEP_DONE ? IS_DONE : IS_OTHER));
}
static void step_make(const ReplayStep* step, bool on)
{
	switch (step->kind) {
	case STEP_ALLOW: nat3(FN_ALLOW, g_replay.key[0], g_replay.key[1], on); break;
	case STEP_OPEN: nat2(FN_OPEN, step->id, on); break;
	case STEP_CONTACT: {
		uintptr_t person = contact(step->id);
		if (person) AT(person, 0x12, uint8_t) = !on;
		break;
	}
	case STEP_DONE:
	case STEP_OTHER: nat2(on ? FN_UNMARK : FN_MARK, step->id, step->kind == STEP_DONE ? 7 : 10); break;
	}
}
static void step_add(uint32_t kind, uint32_t id)
{
	ReplayStep step = {kind, id};
	if (g_replay.steps < REPLAY_STEPS && !step_made(&step)) g_replay.step[g_replay.steps++] = step;
}
static void keep(int active)
{
	g_replay.active = active;
	__atomic_fetch_add(&g_replay.changed, 1, __ATOMIC_SEQ_CST);
}
/* A replay that was cut short (a fall, the game closed) left its mission with these two set, also after a restart
 * (2026-12-27: 0x181 before, 0x2185 after).  IS_STARTED alone is normal on some, so it only goes along with IS_BUSY. */
static void let_go(uint32_t id)
{
	uint32_t flags = state_flags(id);
	if (flags == NO_STATE || !(flags & IS_BUSY) || is_played(g_replay.key) > 0) return;
	((void (*)(uintptr_t))GAME(0x1040))(GAME(0xe5d3610));
	((void (*)(uint32_t, uint32_t))FN_BUSY)(id, 0);
	((void (*)(uintptr_t))GAME(0xff0))(GAME(0xe5d3610));
	if (flags & IS_STARTED) nat2(FN_UNMARK, id, 13);
}
/* The game marks a mission as started when it offers it, and done and started together makes the story script hold it a
 * few frames later.  So the mark goes before the done one is back, and once more in case the game was quicker. */
static void not_started(void)
{
	uint32_t flags = state_flags(g_replay.id);
	if (flags != NO_STATE && flags & IS_STARTED && !(g_replay.before & IS_STARTED)) nat2(FN_UNMARK, g_replay.id, 13);
}
/* Is this the story the marks were taken from?  Only the replayed mission itself may differ. */
static bool same_story(void)
{
	for (int p = 0; p < MISSION_PARTS; ++p)
		if (kMissionParts[p].id != g_replay.id && (g_replay.done[p] != 0) != is_done(kMissionParts[p].id)) return false;
	return true;
}

/* A replay presses "Open locked doors near you" by itself on arrival; more than once, as doors come in with the world.
 * The big ones are kept open for the whole mission: its first cutscene closes and locks the marina's again.  The small
 * ones are left alone after that, a mission may lock those on purpose.  undo() closes them all again. */
static int s_doors = 5, s_here; /* 0..3 tries, 4 holding, 5 not a replay of this menu */
static void doors_on_arrival(void)
{
	static const int16_t kWait[] = {50, 150, 300, 500};
	if (s_phase != TRAVEL && s_phase != PLAY) return;
	if (s_doors >= 4) {
		if (s_doors == 4 && g_frame - s_here >= 100) {
			s_here = g_frame;
			doors_hold();
		}
		return;
	}
	if (g_tp.active)
		s_here = g_frame;
	else if (g_frame - s_here >= kWait[s_doors]) {
		++s_doors;
		doors_open(true);
	}
}

/* ---- messages ---- */
static char s_say[320];
static char* put(char* out, const char* text)
{
	while (text && *text && out < s_say + sizeof s_say - 1) *out++ = *text++;
	*out = 0;
	return out;
}
static void say(const char* a, const char* b, const char* c)
{
	put(put(put(s_say, a), b), c);
	help_text(s_say);
}
static const char kNoName[] = "This mission"; /* the game has not looked it up yet */
static const char* name_of(int mission)
{
	/* .title is what the tile looks up last, the description; the name has the id of the first part */
	const char* name = mission >= 0 && mission < MISSIONS ? lbl_text(kMissionParts[kMissions[mission].first].id) : 0;
	return name ? name : kNoName;
}
static void phase(int next)
{
	s_phase = next;
	if (next == WHO) s_lead = 0;
	s_at = g_frame;
	s_tries = 0;
	if (next == PLAY) s_menu = g_frame - 100000;
	g_rpLog[0] = next;
	static const char* const kText[] = {"None", "Closing the map", "Waiting for your answer", "Waiting for the other one", "Getting it ready", "Looking for the marker",
	                                    "Go to the marker", "Being played", "Over", "Putting the story back", "Bringing you back", "Over"};
	const char* from = kText[next];
	unsigned n = 0;
	for (; from[n] && n < sizeof g_rpText - 1; ++n) g_rpText[n] = from[n];
	g_rpText[n] = 0;
	++g_rev;
}
static void stop(const char* why)
{
	g_rpLog[2] = 2;
	if (why) say(name_of(g_replay.mission), ": ", why);
	phase(OFF);
}
static void undo(bool come_back)
{
	s_return = come_back;
	doors_back();
	phase(UNDO);
	s_place = g_replay.steps - 1;
}

/* ---- the controller ---- */
/* The map that the held touchpad opens has only the second byte, and the recap can be reached from there too. */
bool pause_menu(void) /* the map is part of it */
{
	return *(volatile uint16_t*)GAME(PAUSE_FLAGS) & 0x010c;
}
/* Some texts are looked up in every single picture, whatever the player does (0xe0c59962 seen, 2026-12-27), and would
 * hide the title of the tile.  One that comes six times in a row with nothing new in between is such a text. */
static bool chatter(uint32_t text, uint32_t* last)
{
	static uint32_t known[8], next, same, before, now;
	for (int i = 0; i < 8; ++i)
		if (text && known[i] == text) return true;
	if (text != now) {
		before = now;
		now = text;
		same = 0;
	}
	if (++same < 6) return false;
	for (int m = 0; m < MISSIONS; ++m)
		if (kMissions[m].title == text) return false;
	if (text == TEXT_RECAP || text == TEXT_LEFT) return false;
	known[next++ & 7] = text;
	if (*last == text) *last = before;
	now = before;
	same = 0;
	return true;
}
/* The mission whose tile is picked in the Story Recap, or -1.  The game looks up the texts of the tile that was moved to,
 * its title last; what follows are only the page's own texts, over and over.  Called every frame, so none is missed. */
static int tile(bool paused)
{
	static const uint32_t kPage[] = {0x3e223e66, 0x5540ab22, 0xa6004d76, TEXT_OPENED, 0xd7ed7f0c, 0xe5fc11cd, 0xd808d082};
	static uint32_t read, until, last;
	static bool recap;
	if (!paused) {
		read = until = g_txN;
		last = 0;
		recap = false;
		return -1;
	}
	if (until - read > 1024) read = until - 1024;
	for (; read != until; ++read) {
		uint32_t text = g_txSeen[read & 1023];
		if (text == TEXT_OPENED && last == TEXT_RECAP) recap = true;
		if (text == TEXT_RECAP || text == TEXT_LEFT) recap = false;
		bool own = false;
		for (unsigned i = 0; i < sizeof kPage / sizeof *kPage; ++i) own |= text == kPage[i];
		if (!own && !chatter(text, &last)) last = text;
	}
	until = *(volatile uint32_t*)&g_txN; /* read next time: the newest may be counted but not written yet */
	for (int m = 0; recap && m < MISSIONS; ++m)
		if (kMissions[m].title == last) return m;
	return -1;
}

#define SAY_AGAIN 600 /* the game shows every message for its time, one after the other: sooner and they pile up */
#define CROSS 0x4000u
#define CIRCLE 0x2000u
void mission_pad(uint32_t* pad)
{
	static uint32_t before;
	static bool ours;
	uint32_t now = *pad, pressed = now & ~before;
	before = now;
	if (ours) {
		if (now & (CROSS | CIRCLE))
			*pad &= ~(CROSS | CIRCLE); /* the answer is not for the game, for as long as it is held */
		else
			ours = false;
	}
	if (!g_args || !g_args->game_base) return;
	bool paused = pause_menu();
	if (paused && s_phase == PLAY) s_menu = g_frame;
	g_txOn = g_rpOn && paused;
	int mission = tile(g_txOn);
	if (s_phase == LEAVE) {
		/* circle, until the pause menu is gone */
		int32_t age = g_frame - s_at;
		*pad &= ~(CROSS | CIRCLE | 0xf0u);
		if (age > 20 && age < 400 && age % 28 < 4 && pause_menu()) *pad |= CIRCLE;
		return;
	}
	if (s_phase == ASK && !g_open && !g_ui_active && !s_answer && pressed & (CROSS | CIRCLE)) {
		s_answer = pressed & CROSS ? 1 : 2;
		*pad &= ~(CROSS | CIRCLE);
		ours = true;
		return;
	}
	if (!g_rpOn || s_phase != OFF || g_replay.active || !g_replay.loaded || !(pressed & CROSS) || s_picked >= 0 || mission < 0) return;
	++g_rpLog[6];
	s_picked = mission;
	g_rpLog[1] = mission;
	g_rpLog[2] = g_rpLog[3] = g_rpLog[4] = g_rpLog[5] = 0;
	phase(LEAVE); /* from here: the scripts may stand still while the pause menu is open */
}

/* ---- the script side ---- */
static uint32_t part_of(int mission)
{
	const Mission* m = &kMissions[mission];
	for (int p = m->first; p < m->first + m->parts; ++p)
		if (!kMissionParts[p].skip && is_done(kMissionParts[p].id)) return kMissionParts[p].id;
	return 0;
}
static bool where_now(float out[4])
{
	NativeResult ped = nat_result(NATIVE_PLAYER_PED_ID, 0, 0);
	if (!(ped.slot[0] | ped.slot[1])) return false;
	uint64_t args[3] = {ped.slot[0], ped.slot[1], 1};
	NativeVector3 v = nat_vec3(NATIVE_GET_ENTITY_COORDS, args, 3);
	out[0] = v.x;
	out[1] = v.y;
	out[2] = v.z;
	out[3] = 1.0e9f; /* as it comes */
	return true;
}
bool mission_played(void)
{
	bool played = false;
	if (g_args && g_args->game_base) (void)definition(0, &played);
	return played;
}
bool mission_replaying(void)
{
	return s_phase != OFF;
}
/* Fills in everything but the steps. */
static const char* prepare(int mission)
{
	g_replay.mission = mission;
	if (kMissions[mission].setup) return "the game starts this one by itself, it can't be replayed.";
	uint32_t id = part_of(mission);
	if (!id) return "not done in this story yet.";
	if (state_flags(id) & IS_HELD) return "the story is holding this one back right now.";
	bool played;
	uintptr_t def = definition(id, &played);
	if (played) return "finish the mission you are in first.";
	if (!where_now(g_replay.back)) return "not possible right now.";
	g_replay.id = id;
	g_replay.steps = g_replay.clock = 0;
	g_replay.key[0] = def ? AT(def, 0, uint64_t) : 0;
	g_replay.key[1] = def ? AT(def, 8, uint64_t) : 0;
	for (int p = 0; p < MISSION_PARTS; ++p) g_replay.done[p] = is_done(kMissionParts[p].id);
	return 0;
}
typedef struct Condition {
	uintptr_t class;
	uint8_t on, pad[3];
	uint32_t from, to, count;
	uintptr_t list;
} Condition;
static const Condition* condition(uintptr_t def, uint32_t i)
{
	uint32_t count = def ? AT(def, 0x88, uint16_t) : 0;
	uintptr_t list = def ? AT(def, 0x80, uintptr_t) : 0;
	uintptr_t one = i < count && i < 64 && good(list) ? AT(list, 8 * i, uintptr_t) : 0;
	return good(one) ? (const Condition*)one : 0;
}
/* 1 Jason, 2 Lucia, 3 or 0 either. */
static int leads(uintptr_t def)
{
	int who = 0;
	for (uint32_t i = 0; i < 64; ++i) {
		const Condition* c = condition(def, i);
		if (!c || c->class != WHEN_LEAD || !good(c->list & ~UINT64_C(7))) continue;
		for (uint32_t n = 0; n < c->count && n < 8; ++n) {
			uint32_t name = AT(c->list, 8 * n, uint32_t);
			who |= name == JASON ? 1 : name == LUCIA ? 2 : 0;
		}
	}
	return who;
}
static int lead_now(void)
{
	return (uint32_t)nat1(FN_LEAD, nat0(FN_PLAYER)) == JASON_NAME ? 1 : 2;
}
static void steps_find(uintptr_t def)
{
	g_replay.steps = 0;
	if (g_replay.key[0] | g_replay.key[1]) step_add(STEP_ALLOW, 0);
	step_add(STEP_OPEN, g_replay.id);
	for (int i = 0; i < MISSION_HUBS; ++i)
		if (kMissionHub[i][0] == g_replay.id && state_flags(kMissionHub[i][1]) != NO_STATE) step_add(STEP_OPEN, kMissionHub[i][1]);
	for (uint32_t i = 0; i < 64; ++i) {
		const Condition* c = condition(def, i);
		if (!c || !(c->on & 1)) continue;
		if (c->class == WHEN_CONTACT && good(c->list & ~UINT64_C(7)))
			for (uint32_t n = 0; n < c->count && n < 8; ++n) {
				uint32_t id = AT(c->list, 4 * n, uint32_t);
				if (contact(id)) step_add(STEP_CONTACT, id);
			}
		if (c->class == WHEN_HOUR && c->from < 24 && c->to <= 24) {
			uint32_t hour = AT(GAME_CLOCK_HOUR, 0, uint32_t);
			bool fits = c->from < c->to ? hour >= c->from && hour < c->to : hour >= c->from || hour < c->to;
			if (!fits && hour < 24) {
				g_replay.clock = (int32_t)hour + 1;
				g_tmReq = (int32_t)(c->from + 1) % 24 + 1;
			}
		}
	}
	/* last, so everything else is in place when the game looks at it */
	step_add(STEP_OTHER, g_replay.id);
	step_add(STEP_DONE, g_replay.id);
}
static bool marker(float out[3])
{
	uint32_t slots = table_slots(STATES), handle = 0;
	uintptr_t entry = table_find(STATES, 0xd0, g_replay.id, false), mark = entry ? AT(entry, 0x58, uintptr_t) : 0;
	if (good(mark) && AT(mark, 0x38, uint32_t) == g_replay.id) handle = AT(mark, 0x2c, uint32_t);
	for (uint32_t i = 0; i < slots && !handle; ++i) { /* it can hang on another entry */
		entry = table_at(STATES, 0xd0, i);
		mark = entry ? AT(entry, 0x58, uintptr_t) : 0;
		if (good(mark) && AT(mark, 0x38, uint32_t) == g_replay.id) handle = AT(mark, 0x2c, uint32_t);
	}
	uintptr_t pool = AT(GAME_BLIP_POOL, 0, uintptr_t);
	if (!handle || !good(pool) || handle >> 8 >= AT(pool, 12, uint32_t)) return false;
	uintptr_t blip = AT(pool, 0, uintptr_t) + (uintptr_t)AT(pool, 8, uint32_t) * (handle >> 8);
	if (!good(blip) || AT(blip, 0x140, uint32_t) != handle || AT(blip, 0x14a, uint8_t)) return false;
	g_rpLog[5] = (int32_t)handle;
	out[0] = AT(blip, 0xd0, float);
	out[1] = AT(blip, 0xd4, float);
	out[2] = AT(blip, 0xd8, float);
	return out[0] != 0.0f || out[1] != 0.0f;
}

/* One step at a time, each looked at after half a second, four tries.  1 done, 0 busy, -1 refused. */
static int step_run(int at, bool on)
{
	const ReplayStep* step = &g_replay.step[at];
	if (step_made(step) == on) {
		s_tries = 0;
		++g_rpLog[3];
		return 1;
	}
	if (s_tries && g_frame - s_wrong < 31) return 0;
	if (s_tries == 4) {
		s_tries = 0;
		++g_rpLog[4];
		return -1;
	}
	step_make(step, on);
	++s_tries;
	s_wrong = g_frame;
	return 0;
}

/* The menu is new, but an earlier one left a replay behind. */
static void left_behind(void)
{
	static bool looked;
	static int32_t since;
	float here[4];
	if (looked || !g_replay.loaded) return;
	if (!g_replay.active || g_replay.magic != REPLAY_MAGIC || g_replay.version != 1 || (unsigned)g_replay.steps > REPLAY_STEPS ||
	    (unsigned)g_replay.mission >= MISSIONS) {
		looked = true;
		g_replay.active = 0;
		return;
	}
	if (!table_slots(STATES) || g_ui_active || !where_now(here)) {
		since = 0;
		return;
	}
	if (!since) since = g_frame | 1;
	if (g_frame - since < 300) return; /* the story has to be loaded */
	looked = true;
	if (!same_story()) { /* another save: nothing of ours in it */
		g_rpLog[2] = 5;
		keep(0);
		return;
	}
	if (is_played(g_replay.key) > 0)
		phase(PLAY);
	else
		undo(false);
}

bool mission_busy(void)
{
	return s_phase >= APPLY && s_phase != PLAY;
}
void mission_unload(void)
{ /* a mission that is being played stays as it is: the next menu goes on from the file */
	if (s_phase >= APPLY && s_phase < UNDO && s_phase != PLAY) undo(false);
	if (s_phase == BACK || s_phase == WATCH) keep(0);
	if (s_phase < APPLY || s_phase == BACK || s_phase == WATCH) phase(OFF);
}

void mission_tick(void)
{
	int32_t age = g_frame - s_at;
	g_rpLog[7] = age;
	if (g_rpReq) {
		g_rpReq = 0;
		if (s_phase == PLAY)
			say("Finish or quit the mission first.", 0, 0);
		else if (s_phase >= APPLY && s_phase < OVER)
			undo(true);
		else if (s_phase && s_phase < APPLY)
			stop("not replayed.");
	}
	doors_on_arrival();
	bool played;
	switch (s_phase) {
	case OFF:
		if (*(volatile uint32_t*)&g_args->stop) return;
		left_behind();
		return;
	case LEAVE:
		(void)name_of(s_picked); /* the game takes a moment to look it up */
		if (*(volatile uint16_t*)GAME(PAUSE_FLAGS) || g_ui_active) {
			if (age > 600) s_picked = -1, stop(0);
			return;
		}
		if (age < 30) return;
		{
			const char* why = prepare(s_picked);
			s_picked = -1;
			s_answer = 0;
			if (why) {
				stop(why);
				return;
			}
		}
		phase(ASK);
		return;
	case ASK:
		if (s_answer == 1) {
			phase(WHO);
			return;
		}
		if (s_answer == 2 || age > 1500) {
			stop("not replayed.");
			return;
		}
		if (!s_tries && age < 60 && name_of(g_replay.mission) == kNoName) return;
		if (age % SAY_AGAIN == SAY_AGAIN - 1 || !s_tries) {
			s_tries = 1;
			say("Replay ~b~", name_of(g_replay.mission), "~s~?~n~~INPUT_FRONTEND_ACCEPT~ Yes   ~INPUT_FRONTEND_CANCEL~ No");
		}
		return;
	case WHO: {
		if (s_lead <= 0) { /* wearing somebody else: the mission needs the real one */
			if (s_lead < 0) return stop("it needs Jason or Lucia. Get out of the vehicle, or switch back in the Model Changer.");
			s_lead = wear_lead(leads(definition(g_replay.id, &played)));
			if (age > 900) s_lead = -1;
			return;
		}
		if (age % 30 && s_tries) return;
		uintptr_t def = definition(g_replay.id, &played);
		int who = leads(def);
		if (played) {
			stop("finish the mission you are in first.");
			return;
		}
		if (who && !(who & lead_now())) {
			if (age > 9000)
				stop("not replayed.");
			else if (age % SAY_AGAIN == 0 || !s_tries)
				say(name_of(g_replay.mission), " is played as ", who == 1 ? "~b~Jason~s~. Switch to Jason to start it." : "~b~Lucia~s~. Switch to Lucia to start it.");
			s_tries = 1;
			return;
		}
		steps_find(def);
		if (!g_replay.steps) {
			stop("it is open already, look at the map.");
			return;
		}
		let_go(g_replay.id);
		g_replay.before = state_flags(g_replay.id);
		keep(1);
		phase(APPLY);
		s_place = 0;
		return;
	}
	case APPLY: {
		if (age < 45) return; /* the helper writes the file first */
		int went = step_run(s_place, true);
		if (went < 0) {
			say(name_of(g_replay.mission), ": the game did not take it, all is put back.", 0);
			g_rpLog[2] = 3;
			undo(false);
		} else if (went && ++s_place >= g_replay.steps)
			phase(MARKER), s_doors = 0, s_here = g_frame, s_taken = 0, s_again = false;
		return;
	}
	case MARKER: {
		if (age % 15) return;
		float at[3];
		if (is_played(g_replay.key) > 0) {
			phase(PLAY);
			return;
		}
		if (age >= 60 && !g_tp.active && marker(at)) {
			if (at[2] != 0.0f)
				tp_start_exact(at[0], at[1], at[2]); /* from the sky it would be the roof */
			else
				tp_start_street(at[0], at[1]);
			phase(TRAVEL);
			return;
		}
		/* Missions that belong to a place (kMissionHub) are only offered to someone who is there: the game looks whether
		 * the player is inside its area (condition 0xA069650).  So go there, and wait again. */
		if (age >= 240 && !s_taken && !g_tp.active) {
			uintptr_t def = definition(g_replay.id, &played);
			float x = def ? AT(def, 0x30, float) : 0.0f, y = def ? AT(def, 0x34, float) : 0.0f;
			s_taken = 1;
			if (x != 0.0f || y != 0.0f) {
				say(name_of(g_replay.mission), ": taking you to where it starts.", 0);
				tp_start_exact(x, y, AT(def, 0x38, float));
				s_at = g_frame;
				s_taken = 2;
			}
			return;
		}
		if (s_taken == 2 && g_tp.active) s_at = g_frame; /* the wait starts when the player is there */
		if (age > 1500) {
			say(name_of(g_replay.mission), ": the game does not offer it right now, all is put back.", 0);
			g_rpLog[2] = 4;
			undo(s_taken == 2);
		}
		return;
	}
	case TRAVEL:
		if (age % 15) return;
		if (is_played(g_replay.key) > 0)
			phase(PLAY);
		else if (is_done(g_replay.id))
			phase(OVER);
		else if (!s_tries && age > 200 && !g_tp.active) {
			s_tries = 1;
			say("~b~", name_of(g_replay.mission), "~s~: go to its marker to start.~n~A door is still closed? Malice Menu, Teleport, Open locked doors near you.");
		}
		return;
	case PLAY:
		if (age % 5) return;
		if (is_played(g_replay.key) > 0)
			s_wrong = g_frame;
		else if (!s_tries)
			s_wrong = g_frame;
		else if (is_done(g_replay.id) || s_wrong - s_menu < 200 || g_frame - s_wrong > 800)
			phase(OVER); /* done, or left through the pause menu; a failed one the game offers again itself for a while */
		s_tries = 1;
		return;
	case OVER:
		if (is_played(g_replay.key) > 0) { /* tried again */
			phase(PLAY);
			return;
		}
		if (age < 45 || *(volatile uint16_t*)GAME(PAUSE_FLAGS) || g_ui_active) return;
		g_rpLog[2] = is_done(g_replay.id) ? 1 : 6;
		undo(true);
		return;
	case UNDO:
		if (s_place >= 0) {
			if (g_replay.step[s_place].kind == STEP_DONE) not_started();
			if (step_run(s_place, false)) --s_place; /* one that is stuck must not keep the others */
			return;
		}
		let_go(g_replay.id);
		not_started();
		if (g_replay.clock) g_tmReq = g_replay.clock;
		if (!s_return && *(volatile uint32_t*)&g_args->stop) {
			keep(0);
			phase(OFF);
		} else
			phase(s_return ? BACK : WATCH);
		return;
	case BACK:
		if (age < 5 || g_tp.active || *(volatile uint16_t*)GAME(PAUSE_FLAGS) || g_ui_active) return;
		tp_start_exact(g_replay.back[0], g_replay.back[1], g_replay.back[2]);
		if (g_rpLog[2] != 4) say(name_of(g_replay.mission), ": the replay is over, back to where you were.", 0);
		phase(WATCH);
		return;
	case WATCH: /* the game may still load what it kept from before the mission, with our marks in it */
		if (age % 15) return;
		if (!(g_replay.before & IS_BUSY)) let_go(g_replay.id);
		for (int i = 0; i < g_replay.steps && !s_again; ++i)
			if (step_made(&g_replay.step[i])) {
				s_again = true; /* once: a step that can't be put back must not go round for ever */
				undo(false);
				return;
			}
		if (age < (s_return ? 300 : 60)) return;
		keep(0);
		phase(OFF);
		return;
	}
}

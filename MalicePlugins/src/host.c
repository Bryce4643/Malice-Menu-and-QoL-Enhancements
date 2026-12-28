/* Runs the plugins: a memory limit and a step limit each, and an error only ever ends the callback it was in. */
#include "host.h"
#include "heap.h"
#include <string.h>
#include "lauxlib.h"
#include "lualib.h"
#include "ldo.h"
#include "lundump.h"

typedef struct Plugin {
	lua_State* L;
	size_t used;
	int errors, fire, vec, seen; /* registry places */
	char* keep; /* from the heap: what to write to its file */
	size_t keep_n;
	uint32_t steps, limit;
	uint32_t hide; /* buttons the game must not see */
	PluginState state;
	char name[32], why[200];
} Plugin;
static Plugin s_plugin[PLUGINS];
static HostGame s_game;
static double s_now;
static uint32_t s_buttons;
static PluginRow s_row[PLUGIN_ROWS];
static uint16_t s_order;
static int s_running = -1;
static HostText s_text[PLUGIN_TEXTS];
/* What a plugin put into the game goes when the plugin goes. */
static struct {
	int8_t slot; /* -1: free */
	bool car;
	uint64_t id[2];
} s_made[PLUGIN_THINGS];
static struct {
	int8_t slot;
	int32_t id;
} s_mark[PLUGIN_MARKS];
static struct {
	int slot; /* who waits for one, -1 nobody */
	bool car;
	uint32_t ticket, done;
	bool good;
	uint64_t id[2];
} s_maker = {.slot = -1};
extern const char kPrelude[];
extern const unsigned kPreludeSize;
static const char kEntity[] = "game object";

void malice_print(const char* text, size_t n)
{
	s_game.log(s_running, text, n);
}
unsigned malice_seed(void)
{
	return s_game.seed = s_game.seed * 1664525u + 1013904223u;
}
/* Only text: a made-up binary chunk could do anything to the game. */
LClosure* luaU_undump(lua_State* L, ZIO* z, const char* name)
{
	(void)z, (void)name;
	lua_pushliteral(L, "compiled Lua files are not accepted, use the text");
	luaD_throw(L, LUA_ERRSYNTAX);
}
int luaU_dump(lua_State* L, const Proto* f, lua_Writer w, void* data, int strip)
{
	(void)L, (void)f, (void)w, (void)data, (void)strip;
	return 1;
}

static void* allocate(void* who, void* p, size_t old, size_t n)
{
	Plugin* g = who;
	if (!p) old = 0; /* then it is a type, not a size */
	if (!n) {
		heap_drop(p);
		g->used -= old;
		return 0;
	}
	if (n > old && g->used - old + n > PLUGIN_MEMORY) return 0;
	void* q = p ? heap_resize(p, old, n) : heap_get(n);
	if (q) g->used += n - old;
	return q;
}
static Plugin* plugin_of(lua_State* L)
{
	void* p;
	lua_getallocf(L, &p);
	return p;
}
/* Past the limit it fires at every instruction, so a pcall in a loop cannot swallow it for ever. */
static void step_hook(lua_State* L, lua_Debug* ar)
{
	(void)ar;
	Plugin* g = plugin_of(L);
	g->steps += (uint32_t)lua_gethookcount(L);
	if (g->steps <= g->limit) return;
	lua_sethook(L, step_hook, LUA_MASKCOUNT, 1);
	luaL_error(L, "took too long (is there a loop without an end?)");
}

/* ---- things of the game ---- */
static void push_entity(lua_State* L, const uint64_t id[2])
{
	if (!(id[0] | id[1])) {
		lua_pushnil(L);
		return;
	}
	/* the same thing is the same value, so it can be compared and be a key in a table */
	lua_rawgeti(L, LUA_REGISTRYINDEX, plugin_of(L)->seen);
	lua_pushlstring(L, (const char*)id, 16);
	lua_pushvalue(L, -1);
	if (lua_rawget(L, -3) == LUA_TUSERDATA) {
		lua_replace(L, -3);
		lua_pop(L, 1);
		return;
	}
	lua_pop(L, 1);
	memcpy(lua_newuserdatauv(L, 16, 0), id, 16);
	luaL_setmetatable(L, kEntity);
	lua_pushvalue(L, -2);
	lua_pushvalue(L, -2);
	lua_rawset(L, -5);
	lua_replace(L, -3);
	lua_pop(L, 1);
}
static int entity_text(lua_State* L)
{
	const uint64_t* id = luaL_checkudata(L, 1, kEntity);
	lua_pushfstring(L, "game object %p", (void*)(uintptr_t)(id[0] ^ id[1]));
	return 1;
}

static uint32_t joaat(const char* s, size_t n)
{
	uint32_t h = 0;
	for (size_t i = 0; i < n; ++i) {
		unsigned char c = (unsigned char)s[i];
		h += c - 'A' < 26u ? c | 32u : c;
		h += h << 10;
		h ^= h >> 6;
	}
	h += h << 3;
	h ^= h >> 11;
	return h + (h << 15);
}
/* The game's 64 bit key of a person, car or thing: MurmurHash3 (x64, 128 bit, the first half), Austin Appleby, public domain. */
static uint64_t rotated(uint64_t x, int n)
{
	return x << n | x >> (64 - n);
}
static uint64_t mixed(uint64_t x)
{
	x = (x ^ x >> 33) * 0xff51afd7ed558ccdu;
	x = (x ^ x >> 33) * 0xc4ceb9fe1a85ec53u;
	return x ^ x >> 33;
}
static uint64_t model_key(const char* s, size_t n)
{
	const uint64_t c1 = 0x87c37b91114253d5u, c2 = 0x4cf5ad432745937fu;
	uint64_t a = 0, b = 0;
	for (size_t at = 0; at < n; at += 16) {
		uint64_t k[2] = {0, 0};
		for (size_t i = 0; i < 16 && at + i < n; ++i) {
			unsigned char c = (unsigned char)s[at + i];
			k[i >> 3] |= (uint64_t)(c - 'A' < 26u ? c | 32u : c) << (i & 7) * 8;
		}
		bool whole = at + 16 <= n;
		a ^= rotated(k[0] * c1, 31) * c2;
		if (whole) a = (rotated(a, 27) + b) * 5 + 0x52dce729;
		b ^= rotated(k[1] * c2, 33) * c1;
		if (whole) b = (rotated(b, 31) + a) * 5 + 0x38495ab5;
	}
	a ^= n;
	b ^= n;
	a += b;
	b += a;
	return mixed(a) + mixed(b);
}
static int model(lua_State* L)
{
	size_t n;
	const char* s = luaL_checklstring(L, 1, &n);
	lua_pushinteger(L, (lua_Integer)model_key(s, n));
	return 1;
}
static int hash(lua_State* L)
{
	size_t n;
	const char* s = luaL_checklstring(L, 1, &n);
	lua_pushinteger(L, joaat(s, n));
	return 1;
}

static uint32_t float_bits(double v)
{
	union {
		float f;
		uint32_t u;
	} b = {(float)v};
	return b.u;
}
static int bad(lua_State* L, int arg, const char* want)
{
	return luaL_error(L, "%s: argument %d must be %s, got %s", lua_tostring(L, lua_upvalueindex(2)), arg, want, luaL_typename(L, arg));
}
static double component(lua_State* L, int arg, const char* key, int place)
{
	int kind = lua_getfield(L, arg, key);
	if (kind != LUA_TNUMBER) {
		lua_pop(L, 1);
		kind = lua_rawgeti(L, arg, place);
	}
	if (kind != LUA_TNUMBER) bad(L, arg, "a position (vec)");
	double v = lua_tonumber(L, -1);
	lua_pop(L, 1);
	return v;
}
/* game.NAME(...): upvalues are the place in the table and the name. */
static int call_native(lua_State* L)
{
	unsigned at = (unsigned)lua_tointeger(L, lua_upvalueindex(1));
	const char* sig = kSigText + kSigAt[kNativeSig[at]];
	uint64_t slot[56] = {0}, result[4] = {0};
	int slots = 0, given = lua_gettop(L), a = 1;
	for (const char* t = sig + 1; *t; ++t, ++a) {
		int type = lua_type(L, a);
		const uint64_t* id = type == LUA_TUSERDATA ? luaL_testudata(L, a, kEntity) : 0;
		if (a > given) return luaL_error(L, "%s: argument %d is missing", lua_tostring(L, lua_upvalueindex(2)), a);
		switch (*t) {
		case 'e':
			if (!id) return bad(L, a, "a game object (a person, car or thing)");
			slot[slots++] = id[0];
			slot[slots++] = id[1];
			break;
		case 'v':
			if (type != LUA_TTABLE) return bad(L, a, "a position (vec)");
			slot[slots] = float_bits(component(L, a, "x", 1)) | (uint64_t)float_bits(component(L, a, "y", 2)) << 32;
			slot[slots + 1] = float_bits(component(L, a, "z", 3));
			slots += 2;
			break;
		case 'f':
			if (type != LUA_TNUMBER) return bad(L, a, "a number");
			slot[slots++] = float_bits(lua_tonumber(L, a));
			break;
		case 'b':
			if (type != LUA_TBOOLEAN && type != LUA_TNUMBER) return bad(L, a, "true or false");
			slot[slots++] = type == LUA_TBOOLEAN ? (uint64_t)lua_toboolean(L, a) : lua_tonumber(L, a) != 0;
			break;
		case 'h':
		case 'm':
			if (type == LUA_TSTRING) {
				size_t n;
				const char* s = lua_tolstring(L, a, &n);
				slot[slots++] = *t == 'm' ? model_key(s, n) : joaat(s, n);
				break;
			} /* fallthrough */
		case 'i':
			if (!lua_isinteger(L, a) && !(type == LUA_TNUMBER && lua_tointegerx(L, a, 0) == lua_tonumber(L, a)))
				return bad(L, a, *t != 'i' ? "a name or a whole number" : "a whole number");
			slot[slots++] = (uint64_t)lua_tointeger(L, a);
			break;
		default: /* unknown: goes by what it is */
			if (id) {
				slot[slots++] = id[0];
				if (t[1] != 'a') return luaL_error(L, "%s: no room for a game object at argument %d", lua_tostring(L, lua_upvalueindex(2)), a);
				slot[slots++] = id[1];
				++t;
			} else if (type == LUA_TBOOLEAN)
				slot[slots++] = (uint64_t)lua_toboolean(L, a);
			else if (lua_isinteger(L, a))
				slot[slots++] = (uint64_t)lua_tointeger(L, a);
			else if (type == LUA_TNUMBER)
				slot[slots++] = float_bits(lua_tonumber(L, a));
			else
				return bad(L, a, "a number, true, false or a game object");
		}
	}
	if (given >= a) return luaL_error(L, "%s takes %d arguments, got %d", lua_tostring(L, lua_upvalueindex(2)), a - 1, given);
	s_game.call(s_game.base + ((uint64_t)kNativeAt[at] << 4), slot, slots, result);
	union {
		uint64_t q[2];
		float f[4];
	} r = {{result[0], result[1]}};
	switch (*sig) {
	case 'V': return 0;
	case 'b': lua_pushboolean(L, (result[0] & 0xff) != 0); return 1;
	case 'i': lua_pushinteger(L, (int32_t)result[0]); return 1;
	case 'h': lua_pushinteger(L, (uint32_t)result[0]); return 1;
	case 'm': lua_pushinteger(L, (lua_Integer)result[0]); return 1;
	case 'f': lua_pushnumber(L, r.f[0]); return 1;
	case 'e': push_entity(L, result); return 1;
	case 'v':
		lua_rawgeti(L, LUA_REGISTRYINDEX, plugin_of(L)->vec);
		for (int i = 0; i < 3; ++i) lua_pushnumber(L, r.f[i]);
		lua_call(L, 3, 1);
		return 1;
	default: lua_pushinteger(L, (lua_Integer)result[0]); return 1;
	}
}
static int native_index(const char* name, size_t n)
{
	uint32_t h = 0x811c9dc5u;
	for (size_t i = 0; i < n; ++i) h = (h ^ (unsigned char)name[i]) * 0x01000193u;
	unsigned lo = 0, hi = kNativeCount;
	while (lo < hi) {
		unsigned mid = (lo + hi) / 2;
		if (kNativeName[mid] < h) lo = mid + 1;
		else hi = mid;
	}
	return lo < kNativeCount && kNativeName[lo] == h ? (int)lo : -1;
}
/* For the host itself: 0 when this game has no such function. */
static uint64_t ask(const char* name, const uint64_t* args, int slots)
{
	uint64_t result[4] = {0};
	int at = native_index(name, strlen(name));
	if (at >= 0) s_game.call(s_game.base + ((uint64_t)kNativeAt[at] << 4), args, slots, result);
	return result[0];
}
static int find_native(lua_State* L) /* game.__index */
{
	size_t n;
	const char* name = luaL_checklstring(L, 2, &n);
	int at = native_index(name, n);
	if (at < 0) return luaL_error(L, "the game has no function called %s", name);
	lua_pushinteger(L, at);
	lua_pushvalue(L, 2);
	lua_pushcclosure(L, call_native, 2);
	lua_pushvalue(L, 2);
	lua_pushvalue(L, -2);
	lua_rawset(L, 1); /* next time it is found at once */
	return 1;
}

/* ---- running ---- */
static int with_trace(lua_State* L)
{
	const char* text = luaL_tolstring(L, 1, 0);
	luaL_traceback(L, L, text, 1);
	return 1;
}
static void failed(Plugin* g, const char* text)
{
	size_t n = text ? strlen(text) : 0;
	if (!n) text = "unknown error", n = 13;
	s_game.log((int)(g - s_plugin), text, n);
	s_game.log((int)(g - s_plugin), "\n", 1);
	const char* line = memchr(text, '\n', n);
	n = line ? (size_t)(line - text) : n;
	if (n > sizeof g->why - 1) n = sizeof g->why - 1;
	memcpy(g->why, text, n);
	g->why[n] = 0;
	++g->errors;
}
static void fresh_steps(Plugin* g, lua_State* L, uint32_t limit)
{
	g->steps = 0;
	g->limit = limit;
	lua_sethook(L, step_hook, LUA_MASKCOUNT, 1000);
}
static int guarded(lua_State* L) /* host.call(what, fn, ...) */
{
	Plugin* g = plugin_of(L);
	fresh_steps(g, L, PLUGIN_STEPS);
	lua_pushcfunction(L, with_trace);
	lua_replace(L, 1);
	if (lua_pcall(L, lua_gettop(L) - 2, 0, 1) != LUA_OK) {
		lua_sethook(L, step_hook, LUA_MASKCOUNT, 1000);
		failed(g, lua_tostring(L, -1));
	}
	fresh_steps(g, L, PLUGIN_STEPS);
	return 0;
}
static int report(lua_State* L) /* host.report(task, error) */
{
	lua_State* task = lua_tothread(L, 1);
	luaL_traceback(L, task ? task : L, luaL_tolstring(L, 2, 0), 0);
	failed(plugin_of(L), lua_tostring(L, -1));
	return 0;
}
static int now(lua_State* L)
{
	lua_pushnumber(L, s_now);
	return 1;
}
static int notify(lua_State* L)
{
	s_game.notify(luaL_checkstring(L, 1));
	return 0;
}
static int buttons(lua_State* L)
{
	lua_pushinteger(L, s_buttons);
	return 1;
}
static int hide(lua_State* L)
{
	plugin_of(L)->hide = (uint32_t)luaL_checkinteger(L, 1);
	return 0;
}
static int near(lua_State* L) /* host.near(cars, range) */
{
	uint64_t found[64][2];
	int n = s_game.near(lua_toboolean(L, 1), (float)luaL_checknumber(L, 2), found, 64);
	lua_createtable(L, n, 0);
	for (int i = 0; i < n; ++i) {
		push_entity(L, found[i]);
		lua_rawseti(L, -2, i + 1);
	}
	return 1;
}
static int keep(lua_State* L) /* host.keep(text): written by the menu when it gets to it */
{
	Plugin* g = plugin_of(L);
	size_t n;
	const char* text = luaL_checklstring(L, 1, &n);
	if (n > 0x4000) return luaL_error(L, "too much to save (%d KB, 16 KB fit)", (int)(n >> 10));
	char* copy = heap_get(n + 1);
	if (!copy) return luaL_error(L, "not enough memory to save");
	memcpy(copy, text, n);
	heap_drop(g->keep);
	g->keep = copy;
	g->keep_n = n;
	return 0;
}

/* ---- rows in the menu ---- */
static void put_text(char* to, size_t room, const char* from, size_t n)
{
	if (n > room - 1)
		for (n = room - 1; n && ((unsigned char)from[n] & 0xc0) == 0x80;) --n;
	for (size_t i = 0; i < n; ++i) to[i] = from[i] == '<' ? '(' : from[i] == '>' ? ')' : from[i] == '&' ? '+' : from[i]; /* the text is HTML */
	memset(to + n, 0, room - n);
}
static void put_arg(lua_State* L, int arg, char* to, size_t room)
{
	size_t n = 0;
	const char* s = lua_isnoneornil(L, arg) ? "" : luaL_tolstring(L, arg, &n);
	put_text(to, room, s, n);
}
static PluginRow* row_of(lua_State* L)
{
	lua_Integer i = luaL_checkinteger(L, 1);
	if (i < 1 || i > PLUGIN_ROWS || s_row[i - 1].slot != plugin_of(L) - s_plugin) luaL_error(L, "this menu row is gone");
	return &s_row[i - 1];
}
static int32_t whole(lua_State* L, int arg)
{
	return lua_type(L, arg) == LUA_TBOOLEAN ? lua_toboolean(L, arg) : (int32_t)luaL_optinteger(L, arg, 0);
}
static int row(lua_State* L) /* host.row(type, label, value, min, max, step, text, choices) */
{
	int i = 0;
	lua_settop(L, 8); /* put_arg leaves its texts on top */
	while (i < PLUGIN_ROWS && s_row[i].slot >= 0) ++i;
	if (i == PLUGIN_ROWS) return luaL_error(L, "the menu has no room for more rows (%d for all plugins)", PLUGIN_ROWS);
	PluginRow* w = &s_row[i];
	uint8_t type = (uint8_t)luaL_checkinteger(L, 1);
	put_arg(L, 2, w->label, sizeof w->label);
	w->value = w->seen = whole(L, 3); /* 0 for a button, like pressed */
	w->min = whole(L, 4);
	w->max = whole(L, 5);
	w->step = whole(L, 6);
	w->pressed = 0;
	put_arg(L, 7, w->text, sizeof w->text);
	if (type == 4) {
		int n = (int)luaL_len(L, 8);
		if (n < 1 || n > PLUGIN_CHOICES) return luaL_error(L, "a choice needs 1 to %d names", PLUGIN_CHOICES);
		for (int k = 0; k < PLUGIN_CHOICES; ++k) {
			lua_rawgeti(L, 8, k + 1);
			put_arg(L, lua_gettop(L), w->choice[k], sizeof w->choice[k]);
			w->names[k] = w->choice[k];
		}
		w->max = n - 1;
	}
	if (type == 3 && w->step < 1) w->step = 1;
	if (type == 3 || type == 4) w->value = w->seen = w->value < w->min ? w->min : w->value > w->max ? w->max : w->value;
	w->order = s_order++;
	w->type = type;
	__atomic_store_n(&w->slot, (int8_t)(plugin_of(L) - s_plugin), __ATOMIC_RELEASE);
	lua_pushinteger(L, i + 1);
	return 1;
}
static int row_get(lua_State* L)
{
	lua_pushinteger(L, row_of(L)->value);
	return 1;
}
static int row_set(lua_State* L)
{
	PluginRow* w = row_of(L);
	if (w->type == 5)
		put_arg(L, 2, w->text, sizeof w->text);
	else {
		int32_t v = whole(L, 2);
		if (w->type != 2) v = v < w->min ? w->min : v > w->max ? w->max : v;
		w->value = w->seen = v;
	}
	return 0;
}
static int row_label(lua_State* L)
{
	PluginRow* w = row_of(L);
	put_arg(L, 2, w->label, sizeof w->label);
	return 0;
}
static int row_drop(lua_State* L)
{
	row_of(L)->slot = -1;
	return 0;
}

/* ---- people, cars, marks on the map, texts on the screen ---- */
static bool gone(const uint64_t id[2])
{
	return !(ask("DOES_ENTITY_EXIST", id, 2) & 0xff);
}
static void maker_tick(void)
{
	uint64_t id[2] = {0};
	int made = s_maker.slot >= 0 ? s_game.made(id) : 0;
	if (!made) return;
	s_maker.good = made > 0;
	s_maker.id[0] = id[0];
	s_maker.id[1] = id[1];
	s_maker.done = s_maker.ticket;
	for (int i = 0; made > 0 && i < PLUGIN_THINGS; ++i) {
		if (s_made[i].slot >= 0) continue;
		s_made[i].slot = (int8_t)s_maker.slot;
		s_made[i].car = s_maker.car;
		s_made[i].id[0] = id[0];
		s_made[i].id[1] = id[1];
		break;
	}
	s_maker.slot = -1;
}
static int spawn(lua_State* L) /* host.spawn(car, model, x, y, z, heading): a ticket, or nil while another one is being made */
{
	uint64_t key;
	size_t n;
	const char* name = luaL_tolstring(L, 2, &n);
	if (lua_type(L, 2) == LUA_TSTRING) key = model_key(name, n);
	else key = (uint64_t)luaL_checkinteger(L, 2);
	const float at[3] = {(float)luaL_checknumber(L, 3), (float)luaL_checknumber(L, 4), (float)luaL_checknumber(L, 5)};
	bool car = lua_toboolean(L, 1);
	if (s_maker.slot >= 0) return 0;
	int room = 0;
	for (int i = 0; i < PLUGIN_THINGS; ++i) room += s_made[i].slot < 0;
	for (int i = 0; !room && i < PLUGIN_THINGS; ++i)
		if (gone(s_made[i].id)) s_made[i].slot = -1, ++room;
	if (!room) return luaL_error(L, "too many people and cars (%d for all plugins), delete some first", PLUGIN_THINGS);
	int answer = s_game.make(car, key, at, (float)luaL_optnumber(L, 6, 0));
	if (!answer) return 0;
	if (answer < 0) return luaL_error(L, "the game has no %s called %s", car ? "car" : "person", name);
	s_maker.slot = (int)(plugin_of(L) - s_plugin);
	s_maker.car = car;
	lua_pushinteger(L, ++s_maker.ticket);
	return 1;
}
static int spawned(lua_State* L) /* host.spawned(ticket): nil not yet, false it could not be made */
{
	uint32_t ticket = (uint32_t)luaL_checkinteger(L, 1);
	if (ticket == s_maker.ticket && s_maker.done != ticket) return 0;
	if (s_maker.done == ticket && s_maker.good) push_entity(L, s_maker.id);
	else lua_pushboolean(L, 0);
	return 1;
}
static int let_go(lua_State* L) /* host.let_go(thing, delete) */
{
	const uint64_t* id = luaL_checkudata(L, 1, kEntity);
	bool ok = !lua_toboolean(L, 2) || s_game.remove(id);
	for (int i = 0; ok && i < PLUGIN_THINGS; ++i)
		if (s_made[i].slot >= 0 && s_made[i].id[0] == id[0] && s_made[i].id[1] == id[1]) s_made[i].slot = -1;
	lua_pushboolean(L, ok);
	return 1;
}
static int target(lua_State* L)
{
	static uint64_t id[2] __attribute__((aligned(16)));
	uint64_t args[2] = {ask("GET_PLAYER_INDEX", 0, 0), (uint64_t)(uintptr_t)id};
	id[0] = id[1] = 0;
	if (!(ask("GET_ENTITY_PLAYER_IS_FREE_AIMING_AT", args, 2) & 0xff)) {
		id[0] = id[1] = 0;
		if (!(ask("GET_PLAYER_TARGET_ENTITY", args, 2) & 0xff)) return 0;
	}
	push_entity(L, id);
	return 1;
}

static void mark_remove(int i)
{
	/* it takes the place where the number is, and writes there */
	static uint64_t cell[2] __attribute__((aligned(16)));
	cell[0] = (uint32_t)s_mark[i].id;
	cell[1] = 0;
	const uint64_t args[1] = {(uint64_t)(uintptr_t)cell};
	s_mark[i].slot = -1;
	ask("REMOVE_BLIP", args, 1);
}
static int mark_of(lua_State* L)
{
	lua_Integer i = luaL_checkinteger(L, 1);
	if (i < 1 || i > PLUGIN_MARKS || s_mark[i - 1].slot != plugin_of(L) - s_plugin) luaL_error(L, "this mark is gone");
	return (int)i - 1;
}
static int mark(lua_State* L) /* host.mark(style, x, y, z): its place here and its number in the game */
{
	int i = 0;
	size_t n;
	const char* style = luaL_checklstring(L, 1, &n);
	while (i < PLUGIN_MARKS && s_mark[i].slot >= 0) ++i;
	if (i == PLUGIN_MARKS) return luaL_error(L, "too many marks on the map (%d for all plugins)", PLUGIN_MARKS);
	const uint64_t args[3] = {joaat(style, n), float_bits(luaL_checknumber(L, 2)) | (uint64_t)float_bits(luaL_checknumber(L, 3)) << 32,
	                          float_bits(luaL_checknumber(L, 4))};
	int32_t id = (int32_t)ask("BLIP_ADD_FOR_COORDS", args, 3);
	if (!id || id == -1) return 0;
	s_mark[i].id = id;
	s_mark[i].slot = (int8_t)(plugin_of(L) - s_plugin);
	lua_pushinteger(L, i + 1);
	lua_pushinteger(L, id);
	return 2;
}
static int mark_on(lua_State* L) /* host.mark_on(place, thing): it follows; the number may be a new one */
{
	int i = mark_of(L);
	const uint64_t* id = luaL_checkudata(L, 2, kEntity);
	/* the last three as the game's own scripts give them */
	const uint64_t args[6] = {(uint32_t)s_mark[i].id, id[0], id[1], 0x48C76438, 0, 1};
	int32_t now_id = (int32_t)ask("_0x62918CED7CBC0752", args, 6);
	if (now_id && now_id != -1) s_mark[i].id = now_id;
	lua_pushinteger(L, s_mark[i].id);
	return 1;
}
static int mark_drop(lua_State* L)
{
	mark_remove(mark_of(L));
	return 0;
}

static HostText* text_of(lua_State* L)
{
	lua_Integer i = luaL_checkinteger(L, 1);
	if (i < 1 || i > PLUGIN_TEXTS || s_text[i - 1].slot != plugin_of(L) - s_plugin) luaL_error(L, "this text is gone");
	return &s_text[i - 1];
}
static void text_changed(HostText* t)
{
	__atomic_fetch_add(&t->change, 1, __ATOMIC_RELEASE);
}
static int text(lua_State* L)
{
	int i = 0;
	while (i < PLUGIN_TEXTS && s_text[i].slot >= 0) ++i;
	if (i == PLUGIN_TEXTS) return luaL_error(L, "too many texts on the screen (%d for all plugins)", PLUGIN_TEXTS);
	s_text[i].text[0] = 0;
	__atomic_store_n(&s_text[i].slot, (int8_t)(plugin_of(L) - s_plugin), __ATOMIC_RELEASE);
	lua_pushinteger(L, i + 1);
	return 1;
}
static int text_put(lua_State* L) /* host.text_put(place, text, x, y, size, align, color): only what is different is drawn again */
{
	HostText *t = text_of(L), next = {.slot = t->slot, .change = t->change};
	next.x = (float)luaL_checknumber(L, 3);
	next.y = (float)luaL_checknumber(L, 4);
	lua_Integer size = luaL_checkinteger(L, 5), align = luaL_checkinteger(L, 6);
	next.size = (uint8_t)(size < 16 ? 16 : size > 250 ? 250 : size);
	next.align = (uint8_t)(align < 0 || align > 2 ? 0 : align);
	next.color = (uint32_t)luaL_checkinteger(L, 7) & 0xffffff;
	put_arg(L, 2, next.text, sizeof next.text);
	if (next.x == t->x && next.y == t->y && next.size == t->size && next.align == t->align && next.color == t->color &&
	    !strcmp(next.text, t->text))
		return 0;
	t->x = next.x, t->y = next.y, t->size = next.size, t->align = next.align, t->color = next.color;
	memcpy(t->text, next.text, sizeof t->text);
	text_changed(t);
	return 0;
}
static int text_drop(lua_State* L)
{
	HostText* t = text_of(L);
	t->slot = -1;
	text_changed(t);
	return 0;
}
/* The plugin is going: so does everything it put into the game, people before the cars they may sit in. */
static void take_back(int slot)
{
	if (s_maker.slot == slot) {
		s_game.cancel();
		s_maker.slot = -1;
		s_maker.done = s_maker.ticket;
		s_maker.good = false;
	}
	for (int i = 0; i < PLUGIN_TEXTS; ++i)
		if (s_text[i].slot == slot) s_text[i].slot = -1, text_changed(&s_text[i]);
	for (int i = 0; i < PLUGIN_MARKS; ++i)
		if (s_mark[i].slot == slot) mark_remove(i);
	for (int cars = 0; cars < 2; ++cars)
		for (int i = 0; i < PLUGIN_THINGS; ++i) {
			if (s_made[i].slot != slot || s_made[i].car != cars) continue;
			s_made[i].slot = -1;
			s_game.remove(s_made[i].id);
		}
}
static const luaL_Reg kHost[] = {{"clock", now},       {"call", guarded},   {"report", report},     {"hash", hash},
                                 {"notify", notify},   {"buttons", buttons}, {"hide", hide}, {"near", near},        {"keep", keep},
                                 {"row", row},         {"row_get", row_get}, {"row_set", row_set},  {"row_label", row_label},
                                 {"row_drop", row_drop}, {"model", model},    {"spawn", spawn},      {"spawned", spawned},
                                 {"let_go", let_go},   {"target", target},   {"mark", mark},        {"mark_on", mark_on},
                                 {"mark_drop", mark_drop}, {"text", text},   {"text_put", text_put}, {"text_drop", text_drop},
                                 {0, 0}};

typedef struct Source {
	const char *name, *text, *saved;
	size_t n, saved_n;
} Source;
static int open_plugin(lua_State* L)
{
	static const luaL_Reg libs[] = {{"_G", luaopen_base},         {"string", luaopen_string}, {"table", luaopen_table},
	                                {"math", luaopen_math},       {"utf8", luaopen_utf8},     {"coroutine", luaopen_coroutine},
	                                {0, 0}};
	const Source* s = lua_touserdata(L, 1);
	Plugin* g = plugin_of(L);
	for (const luaL_Reg* l = libs; l->func; ++l) {
		luaL_requiref(L, l->name, l->func, 1);
		lua_pop(L, 1);
	}
	/* there is no clock here: without this every plugin would throw the same dice */
	lua_getglobal(L, "math");
	lua_getfield(L, -1, "randomseed");
	lua_pushinteger(L, malice_seed());
	lua_call(L, 1, 0);
	lua_pop(L, 1);
	luaL_newmetatable(L, kEntity);
	lua_pushcfunction(L, entity_text);
	lua_setfield(L, -2, "__tostring");
	lua_pushliteral(L, "locked");
	lua_setfield(L, -2, "__metatable");
	lua_newtable(L); /* seen, weak */
	lua_newtable(L);
	lua_pushliteral(L, "v");
	lua_setfield(L, -2, "__mode");
	lua_setmetatable(L, -2);
	g->seen = luaL_ref(L, LUA_REGISTRYINDEX);
	lua_newtable(L); /* game */
	lua_newtable(L);
	lua_pushcfunction(L, find_native);
	lua_setfield(L, -2, "__index");
	lua_setmetatable(L, -2);
	lua_setglobal(L, "game");
	if (luaL_loadbufferx(L, kPrelude, kPreludeSize, "=sdk", "t") != LUA_OK) return lua_error(L);
	luaL_newlib(L, kHost);
	if (s->saved) {
		lua_pushlstring(L, s->saved, s->saved_n);
		lua_setfield(L, -2, "saved");
	}
	lua_call(L, 1, 2);
	g->vec = luaL_ref(L, LUA_REGISTRYINDEX);
	g->fire = luaL_ref(L, LUA_REGISTRYINDEX);
	if (luaL_loadbufferx(L, s->text, s->n, s->name, "t") != LUA_OK) return lua_error(L);
	lua_call(L, 0, 0);
	return 0;
}
static void close_plugin(Plugin* g)
{
	if (g->L) lua_close(g->L);
	g->L = 0;
	for (int i = 0; i < PLUGIN_ROWS; ++i)
		if (s_row[i].slot == g - s_plugin) s_row[i].slot = -1;
	take_back((int)(g - s_plugin));
}
/* Everything that may need memory happens in here: an error outside a protected call would end the game. */
static int fire_inside(lua_State* L)
{
	const char* event = lua_touserdata(L, 1);
	lua_rawgeti(L, LUA_REGISTRYINDEX, plugin_of(L)->fire);
	lua_pushstring(L, event);
	lua_pushinteger(L, (lua_Integer)(intptr_t)lua_touserdata(L, 2));
	lua_call(L, 2, 0);
	return 0;
}
static void fire(int slot, const char* event, int arg)
{
	Plugin* g = &s_plugin[slot];
	lua_State* L = g->L;
	int was = s_running;
	s_running = slot;
	fresh_steps(g, L, PLUGIN_STEPS);
	lua_settop(L, 0);
	lua_pushcfunction(L, with_trace);
	lua_pushcfunction(L, fire_inside);
	lua_pushlightuserdata(L, (void*)event);
	lua_pushlightuserdata(L, (void*)(intptr_t)arg);
	if (lua_pcall(L, 2, 0, 1) != LUA_OK) failed(g, lua_tostring(L, -1));
	lua_settop(L, 0);
	s_running = was;
}
/* Its own clean-up gets one go, also when it is stopped for its errors. */
static void stop(int slot, PluginState to)
{
	fire(slot, "unload", 0);
	close_plugin(&s_plugin[slot]);
	s_plugin[slot].state = to;
}

static void host_unload(int slot);
static void host_start(void* memory, size_t bytes, const HostGame* game)
{
	heap_start(memory, bytes);
	memset(s_plugin, 0, sizeof s_plugin);
	for (int i = 0; i < PLUGIN_ROWS; ++i) s_row[i].slot = -1;
	for (int i = 0; i < PLUGIN_TEXTS; ++i) s_text[i].slot = -1;
	for (int i = 0; i < PLUGIN_MARKS; ++i) s_mark[i].slot = -1;
	for (int i = 0; i < PLUGIN_THINGS; ++i) s_made[i].slot = -1;
	s_maker.slot = -1;
	s_game = *game;
	s_running = -1;
	s_buttons = 0;
}
static bool host_load(int slot, const char* name, const char* text, size_t n, const char* saved, size_t saved_n)
{
	if (slot < 0 || slot >= PLUGINS) return false;
	host_unload(slot);
	Plugin* g = &s_plugin[slot];
	size_t len = strnlen(name, sizeof g->name - 2);
	g->name[0] = '=';
	memcpy(g->name + 1, name, len);
	g->name[1 + len] = 0;
	g->state = PLUGIN_STOPPED;
	lua_State* L = g->L = lua_newstate(allocate, g);
	if (!L) {
		failed(g, "there is not enough memory left for this plugin");
		return false;
	}
	Source s = {g->name, text, saved, n, saved_n};
	s_running = slot;
	fresh_steps(g, L, PLUGIN_LOAD_STEPS);
	lua_pushcfunction(L, with_trace);
	lua_pushcfunction(L, open_plugin);
	lua_pushlightuserdata(L, &s);
	bool ok = lua_pcall(L, 1, 0, 1) == LUA_OK;
	if (!ok) {
		failed(g, lua_tostring(L, -1));
		close_plugin(g);
	} else {
		g->state = PLUGIN_RUNNING;
		lua_settop(L, 0);
	}
	s_running = -1;
	return ok;
}
static void host_unload(int slot)
{
	if (slot < 0 || slot >= PLUGINS) return;
	if (s_plugin[slot].state == PLUGIN_RUNNING) stop(slot, PLUGIN_EMPTY);
	char* text = s_plugin[slot].keep; /* the menu still has to fetch it */
	size_t n = s_plugin[slot].keep_n;
	memset(&s_plugin[slot], 0, sizeof(Plugin));
	s_plugin[slot].keep = text;
	s_plugin[slot].keep_n = n;
}
static void host_tick(double at, uint32_t pad)
{
	s_now = at;
	s_buttons = pad;
	maker_tick();
	for (int i = 0; i < PLUGINS; ++i) {
		if (s_plugin[i].state != PLUGIN_RUNNING) continue;
		for (int k = 0; k < PLUGIN_ROWS; ++k) {
			PluginRow* w = &s_row[k];
			int32_t* now_at = w->type ? &w->value : &w->pressed;
			if (w->slot != i || *now_at == w->seen) continue;
			w->seen = *now_at;
			fire(i, "row", k + 1);
		}
		fire(i, "tick", 0);
		if (s_plugin[i].errors >= PLUGIN_ERRORS) stop(i, PLUGIN_STOPPED);
	}
}
static PluginState host_state(int slot)
{
	return s_plugin[slot].state;
}
static const char* host_error(int slot)
{
	return s_plugin[slot].why;
}
static uint32_t host_hidden(void)
{
	uint32_t all = 0;
	for (int i = 0; i < PLUGINS; ++i)
		if (s_plugin[i].state == PLUGIN_RUNNING) all |= s_plugin[i].hide;
	return all;
}
static size_t host_memory(int slot)
{
	return s_plugin[slot].used;
}
static char* host_take(int slot, size_t* n)
{
	char* text = s_plugin[slot].keep;
	*n = s_plugin[slot].keep_n;
	s_plugin[slot].keep = 0;
	return text;
}
__attribute__((visibility("default"), used)) const HostTable* host_entry(void)
{
	static HostTable t; /* filled in here: nothing for the loader to relocate that could be forgotten */
	t = (HostTable){HOST_VERSION, host_start, host_load,   host_unload, host_tick, host_state,   host_error,
	                host_memory,  heap_left,  heap_get,    heap_drop,   s_row,     host_take, s_text, host_hidden};
	return &t;
}

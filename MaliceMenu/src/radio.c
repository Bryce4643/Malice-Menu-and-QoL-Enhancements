/* Malice Radio: a station of its own on the game's radio.  The game has a station nobody can pick; while Malice Radio is
 * on, that one is on the radio wheel under our name, and where the game plays its music ours comes out.  So the game
 * itself decides where and how loud it is heard.  The songs come from /data/malice/radio: the loader's helper decodes
 * them into a ring of about five seconds, in the memory slot no menu is in (g_radio). */
#include "globals.h"
#include "natives.h"
#include "offsets.h"
#include "runtime.h"
#include "visual.h"
#include "visual_sites.h"

#define AT(p, off, type) (*(volatile type*)((uintptr_t)(p) + (off)))
#define GAME_AT(rva, type) AT(g_args->game_base, rva, type)
#define RADIO_OBJECT 0xDC08A10   /* +0x40 stations, +0x840 how many, +0x964 how many on the wheel, +0x978 look again */
#define TEXT_CLASS 0xA313E10     /* {class, char*} */
#define HELD_CLASS 0xA313F40
#define HELD_TEXTS 0xE5D31F0
#define MIXER_CLOCK 0xE6D7F80    /* -> +0x1548 counts blocks of 256 frames */
#define MIXER_OUT 0xDC5F198      /* -> +0x28 the channels' blocks, 0x400 bytes each */
#define TIME_FLAGS 0xAD0E3DC     /* 4: a wheel slows the time; next byte: paused */
#define SCRIPT_EVENTS 0xE684FF0
#define STATION_HASH UINT32_C(0xfd094486)
#define STATION_FX UINT32_C(0x0020283c) /* plays the left side on both */
#define STATION_ORDER 13500
#define WHEEL_LISTENER UINT32_C(0x2c790e9c)
#define WHEEL_SELECT UINT32_C(0x984750e7)
#define WHEEL_LIST UINT32_C(0x25f3c684)
#define NAME "Malice Radio"
#define BLOCK 256

RadioMail g_radio;
int32_t g_rdOn, g_rdShuffle = 1, g_rdEven = 1, g_rdVolume = 70, g_rdReq;
int32_t g_rdAds = 1, g_rdNews = 1, g_rdEvery = 2;
int32_t g_rdBreak[8]; /* breaks begun, finished, given up, phase, kind, forced picks, skips, news stories to choose from */
int32_t g_rdSeen[8]; /* station set up, blocks played, blocks without music, times the name was asked for, spare, wheel open, redraws, stayed */
char g_rdTitle[64] = "-", g_rdSongs[48] = "-", g_rdList[48] = "-";

/* for code_stubs.c */
uintptr_t g_stStation, g_goText, g_goTrack, g_trackLock;
static uint32_t s_sound = 0xffff; /* the station's sound number */

static struct {
	uintptr_t station, asset;
	uint32_t flags, order, fx;
	bool on;
} s_st;

/* The loader needs the ring's memory for a new menu, or this menu goes away. */
static bool must_end(void)
{
	return g_gone || *(volatile uint32_t*)&g_args->stop || *(volatile uint32_t*)&g_args->radio_stop;
}
static bool pointer(uintptr_t p)
{ /* the game's first objects lie right behind its image, far below 4 GB */
	return p >= g_args->game_base && p < UINT64_C(0x8000000000) && !(p & 3);
}

/* ---- the sound: runs on the game's mixer threads, once per block and per track that plays ---- */
static struct {
	uintptr_t track; /* the one that carries the music */
	uint32_t seen, clock;
	float block[3][BLOCK]; /* left, right, both */
} s_mix;

/* A break: our music waits where a song ends and the game's own sound of the station is let through, but only the
 * tracks that came after it was asked for.  The mixer sees s_brk, the script side below does the rest. */
static struct {
	uint32_t armed, stop; /* our music ends its song at this position */
	uint32_t hold;        /* it waits there */
	uint32_t pass;        /* a track not seen before is let through */
} s_brk;
static struct {
	uintptr_t track;
	uint32_t seen, pass;
} s_heard[8];

/* Whether this track of the station is let through in a break. */
static bool track_pass(uintptr_t track, uint32_t clock)
{
	for (int i = 0; i < 8; ++i)
		if (__atomic_load_n(&s_heard[i].track, __ATOMIC_ACQUIRE) == track) {
			if (clock - s_heard[i].seen > 200) s_heard[i].pass = __atomic_load_n(&s_brk.pass, __ATOMIC_ACQUIRE); /* a second away: another sound */
			s_heard[i].seen = clock;
			return s_heard[i].pass;
		}
	for (int i = 0; i < 8; ++i) {
		uintptr_t old = __atomic_load_n(&s_heard[i].track, __ATOMIC_ACQUIRE);
		if (old && clock - s_heard[i].seen <= 200) continue;
		uint32_t pass = __atomic_load_n(&s_brk.pass, __ATOMIC_ACQUIRE);
		if (!__atomic_compare_exchange_n(&s_heard[i].track, &old, track, false, __ATOMIC_ACQ_REL, __ATOMIC_RELAXED)) continue;
		s_heard[i].seen = clock;
		s_heard[i].pass = pass;
		return pass;
	}
	return false;
}

typedef uint8_t (*RenderFn)(uintptr_t);

/* Every track has a level of its own in decibels, which the game takes off again later. */
static float level(float db)
{
	if (!(db >= -8.0f && db <= 8.0f)) return 1.0f;
	float x = db * 0.115129255f, term = 1.0f, sum = 1.0f;
	for (int i = 1; i < 9; ++i) sum += term *= x / (float)i;
	return sum;
}

static void next_block(void)
{
	uint32_t write = __atomic_load_n(&g_radio.write, __ATOMIC_ACQUIRE), read = g_radio.read, size = g_radio.size;
	const int16_t* ring = (const int16_t*)(uintptr_t)g_radio.ring;
	bool some = ring && size && (int32_t)(write - read) >= BLOCK && !must_end();
	if (some && __atomic_load_n(&s_brk.armed, __ATOMIC_ACQUIRE) && (int32_t)(s_brk.stop - read) < BLOCK) {
		__atomic_store_n(&s_brk.hold, 1, __ATOMIC_RELEASE);
		some = false;
	}
	float gain = (float)g_rdVolume * 0.01f;
	gain = some ? gain * gain * 1.25f / 32768.0f : 0;
	for (uint32_t i = 0; i < BLOCK; ++i) {
		const int16_t* p = some ? ring + (size_t)((read + i) & (size - 1)) * 2 : 0;
		float left = p ? (float)p[0] * gain : 0, right = p ? (float)p[1] * gain : 0;
		left = left > 1 ? 1 : left < -1 ? -1 : left;
		right = right > 1 ? 1 : right < -1 ? -1 : right;
		s_mix.block[0][i] = left;
		s_mix.block[1][i] = right;
		s_mix.block[2][i] = (left + right) * 0.5f;
	}
	if (some) __atomic_store_n(&g_radio.read, read + BLOCK, __ATOMIC_RELEASE);
	++g_rdSeen[some ? 1 : 2];
}

static uint8_t station_render(uintptr_t track)
{
	uint8_t result = ((RenderFn)(uintptr_t)(g_args->game_base + SLOT_RENDER_FN))(track);
	uint32_t sound = AT(track, 0x34, uint16_t);
	if (!result || sound == 0xffff || sound != *(volatile uint32_t*)&s_sound) return result;
	uintptr_t timer = GAME_AT(MIXER_CLOCK, uintptr_t), mixer = GAME_AT(MIXER_OUT, uintptr_t);
	uintptr_t out = mixer ? AT(mixer, 0x28, uintptr_t) : 0;
	if (!timer || !out) return result;
	uint32_t clock = AT(timer, 0x1548, uint32_t);
	/* When the station goes from one of its songs to the next, two tracks play for a second: ours stays on the first
	 * for as long as it lasts, the other is silent. */
	bool pass = track_pass(track, clock), hold = __atomic_load_n(&s_brk.hold, __ATOMIC_ACQUIRE);
	uintptr_t owner = __atomic_load_n(&s_mix.track, __ATOMIC_ACQUIRE);
	if (owner != track && (!owner || clock - s_mix.seen > 1) &&
	    __atomic_compare_exchange_n(&s_mix.track, &owner, track, false, __ATOMIC_ACQ_REL, __ATOMIC_ACQUIRE))
		owner = track;
	bool ours = owner == track;
	if (ours) {
		s_mix.seen = clock;
		if (clock != s_mix.clock && !hold) {
			s_mix.clock = clock;
			next_block();
		}
	}
	float gain = level(AT(track, 0xec, float));
	uint32_t channels = AT(track, 0x78, uint16_t);
	float ad = (float)g_rdVolume / 70.0f; /* as loud as the game has it at the usual volume */
	ad = ad > 1.2f ? 1.44f : ad * ad;
	for (uint32_t c = 0; c < channels && c < 8; ++c) {
		uint32_t slot = AT(track, 8 + 2 * c, uint16_t);
		if (slot == 0xffff) continue;
		float* to = (float*)(out + (uintptr_t)slot * 0x400);
		const float* from = s_mix.block[channels == 1 ? 2 : c & 1];
		if (hold)
			for (int i = 0; i < BLOCK; ++i) to[i] = pass ? to[i] * ad : 0;
		else
			for (int i = 0; i < BLOCK; ++i) to[i] = ours ? from[i] * gain : 0;
	}
	return result;
}

/* "Must the car leave this station?"  Its own songs end now and then, which would throw the car off it. */
static bool station_leave(uintptr_t emitter, uintptr_t station, uintptr_t c, uintptr_t d)
{
	typedef bool (*LeaveFn)(uintptr_t, uintptr_t, uintptr_t, uintptr_t);
	bool leave = ((LeaveFn)(uintptr_t)(g_args->game_base + SLOT_LEAVE_FN))(emitter, station, c, d);
	if (!leave || !station || station != *(volatile uintptr_t*)&g_stStation) return leave;
	return false;
}

/* The two places are entries of tables in the game's data. */
static bool slots(bool on)
{
	static const uint32_t place[2] = {SLOT_RENDER, SLOT_LEAVE}, original[2] = {SLOT_RENDER_FN, SLOT_LEAVE_FN};
	const uintptr_t mine[2] = {(uintptr_t)station_render, (uintptr_t)station_leave};
	if (g_args->visual_magic != MALICE_VISUAL_MAGIC) return false;
	bool good = true;
	for (int i = 0; i < 2; ++i) {
		uintptr_t* at = (uintptr_t*)(uintptr_t)(g_args->game_base + place[i]);
		uintptr_t game = (uintptr_t)g_args->game_base + original[i], want = on ? mine[i] : game, now = on ? game : mine[i];
		if (*(volatile uintptr_t*)at == want) continue;
		good &= __atomic_compare_exchange_n(at, &now, want, false, __ATOMIC_SEQ_CST, __ATOMIC_SEQ_CST);
	}
	return good;
}

/* ---- the text on the wheel ---- */
#define LABEL 320
#define KEY_L2 "malice_l2"
#define KEY_R2 "malice_r2"
#define KEY_L3 "malice_l3"
static char s_label[2][LABEL] = {NAME, NAME};
static int s_side;
static struct { /* like the game's own text objects, but never in its lists: nobody frees it */
	uintptr_t class;
	const char* text;
} s_words;
typedef struct HeldText { /* a text on the screen */
	uintptr_t class;
	uint16_t owners, a[3];
	uintptr_t text, b[2];
	uint32_t key;
	uint8_t kind, c[2], flags; /* 4: the text belongs to somebody else */
} HeldText;
_Static_assert(sizeof(HeldText) == 0x30, "a held text");
static uintptr_t s_textWas; /* the game's own name of the station */

/* Somebody asks for the station's name; object: the game's answer. */
uintptr_t station_text(uintptr_t object)
{
	if (!*(volatile uintptr_t*)&g_stStation || !s_words.class) return object;
	if (pointer(object) && AT(object, 0, uintptr_t) == g_args->game_base + TEXT_CLASS) s_textWas = AT(object, 8, uintptr_t);
	++g_rdSeen[3];
	return (uintptr_t)&s_words;
}

/* The texts on the screen keep the pointer they got: from one of ours to another. */
static void held_move(uintptr_t from, uintptr_t to)
{
	uintptr_t pool = GAME_AT(HELD_TEXTS, uintptr_t);
	if (!to || !pointer(pool)) return;
	uintptr_t first = AT(pool, 0, uintptr_t);
	uint32_t size = AT(pool, 8, uint32_t), count = AT(pool, 12, uint32_t);
	if (!pointer(first) || size != sizeof(HeldText) || count > 0x4000) return;
	for (uint32_t i = 0; i < count; ++i) {
		volatile HeldText* t = (volatile HeldText*)first + i;
		if (t->key == STATION_HASH && t->owners && t->text == from && (t->flags & 4) && t->class == g_args->game_base + HELD_CLASS)
			t->text = to;
	}
}
static void text_back(void)
{
	if (!s_words.class) return;
	s_words.class = 0;
	for (int i = 0; i < 2; ++i) held_move((uintptr_t)s_label[i], s_textWas);
}

static char* put(char* out, const char* end, const char* text)
{
	while (*text && out < end) *out++ = *text++;
	*out = 0;
	return out;
}
static bool same(const char* a, const char* b)
{
	while (*a && *a == *b) ++a, ++b;
	return *a == *b;
}

static char* number_text(char* out, const char* end, int n, const char* after)
{
	char digit[12], text[12];
	int k = 0, i = 0;
	do digit[k++] = (char)('0' + n % 10);
	while (n /= 10);
	while (k) text[i++] = digit[--k];
	text[i] = 0;
	return put(put(out, end, text), end, after);
}

static const char* break_text(void);
/* "Malice Radio", the song, who it is by, and the buttons.  True when it is another text than before. */
static bool label_update(void)
{
	char text[LABEL], song[64];
	const char* end = text + LABEL - 1;
	char* p = put(text, end, NAME);
	for (int i = 0; i < 64; ++i) song[i] = i < 63 ? g_radio.title[i] : 0;
	const char* on = break_text();
	if (g_radio.state == 1 && on)
		put(put(put(p, end, "~n~"), end, on), end, "~n~~n~~INPUT_SCRIPT_RT|PromptId=" KEY_R2 "~ Back to the music");
	else if (g_radio.state == 1 && song[0]) {
		int cut = 0; /* "title - artist" on two lines */
		for (int i = 1; song[i] && !cut; ++i)
			if (song[i] == ' ' && song[i + 1] == '-' && song[i + 2] == ' ') cut = i;
		if (cut) song[cut] = 0;
		p = put(put(p, end, "~n~"), end, song);
		if (cut) p = put(put(p, end, "~n~"), end, song + cut + 3);
		p = put(p, end, "~n~~n~~INPUT_SCRIPT_LT|PromptId=" KEY_L2 "~ ~INPUT_SCRIPT_RT|PromptId=" KEY_R2 "~ Skip song");
		if (g_radio.lists > 1) {
			char list[32];
			for (int i = 0; i < 32; ++i) list[i] = i < 31 ? g_radio.list[i] : 0;
			p = put(put(p, end, "   ~INPUT_SCRIPT_LS|PromptId=" KEY_L3 "~ "), end, list);
			p = number_text(put(p, end, " "), end, g_radio.at, "/");
			number_text(p, end, g_radio.lists, "");
		}
	} else if (g_radio.state == 1 && !g_radio.songs)
		put(p, end, "~n~No songs in /data/malice/radio");
	if (same(text, s_label[s_side])) return false;
	int other = !s_side;
	put(s_label[other], s_label[other] + LABEL - 1, text);
	s_words.text = s_label[other];
	held_move((uintptr_t)s_label[s_side], (uintptr_t)s_label[other]);
	s_side = other;
	return true;
}

/* The buttons in the text go down with the real ones.  The game keeps a record for each button on the screen; the
 * names in our text find ours.  As the game does it: only a change is told, under the list's lock, and the flag makes
 * the game take the marks away again.  Told anew in every frame, a picture starts its movement over and over. */
#define BUTTONS 0xE685070
#define BUTTONS_OWNER 0xE68BC28 /* +0xe = a record is marked, +0x10 = the lock */
#define LOCK 0x1040
#define UNLOCK 0xFF0
#define NAME_KEY 0xC17090
#define BUTTON_PRESSED 0x10
typedef struct ButtonList {
	uintptr_t first;
	uint32_t size, room, used;
	uint64_t next;
	uintptr_t state;
	uint32_t free;
} ButtonList;
_Static_assert(offsetof(ButtonList, state) == 0x20 && offsetof(ButtonList, free) == 0x28, "the buttons' list");

static void buttons_show(bool l2, bool r2, bool l3)
{
	typedef uint64_t (*KeyFn)(uint32_t, const char*);
	typedef void (*LockFn)(uintptr_t);
	static const char* const name[3] = {KEY_L2, KEY_R2, KEY_L3};
	static uint64_t key[3]; /* all 64 bits count */
	static uint8_t down[3]; /* a quick tap is seen as well */
	const bool now[3] = {l2, r2, l3};
	for (int i = 0; i < 3; ++i) {
		if (!key[i]) key[i] = ((KeyFn)(uintptr_t)(g_args->game_base + NAME_KEY))(1, name[i]);
		if (now[i]) down[i] = 8;
		else if (down[i]) --down[i];
	}
	uintptr_t at = GAME_AT(BUTTONS, uintptr_t), owner = GAME_AT(BUTTONS_OWNER, uintptr_t);
	if (!pointer(at) || !pointer(owner)) return;
	((LockFn)(uintptr_t)(g_args->game_base + LOCK))(owner + 0x10);
	volatile ButtonList* list = (volatile ButtonList*)at;
	uintptr_t first = list->first, state = list->state;
	uint32_t room = list->room, free = list->free;
	if (!pointer(first) || !pointer(state) || list->size != 0x58 || room > 256) room = 0;
	for (uint32_t n = 0; n < room; ++n) {
		if (free & ~AT(state, n * 4, uint32_t)) continue;
		uintptr_t button = first + n * 0x58;
		for (int i = 0; i < 3; ++i) {
			if (!key[i] || AT(button, 8, uint64_t) != key[i]) continue;
			uint8_t pressed = down[i] ? 1 : 0;
			if (AT(button, 0x24, uint8_t) == pressed) continue;
			++g_rdSeen[7];
			AT(button, 0x24, uint8_t) = pressed;
			AT(button, 0x40, uint32_t) |= BUTTON_PRESSED;
			AT(owner, 0xe, uint8_t) = 1;
		}
	}
	((LockFn)(uintptr_t)(g_args->game_base + UNLOCK))(owner + 0x10);
}

/* The open wheel writes its text only when something is picked: pick the same station once more.  The wheel listens to a
 * queue of events; its own last pick must have been our station. */
typedef struct WheelQueue {
	uint64_t key;
	uint32_t room, count, head, tail;
	uintptr_t ring;
} WheelQueue;
typedef struct WheelEvent {
	uint32_t kind, index;
	uint64_t list;
	uint32_t zero, seven;
} WheelEvent;

static bool wheel_redraw(uint32_t index)
{
	uintptr_t events = GAME_AT(SCRIPT_EVENTS, uintptr_t);
	if (!pointer(events)) return false;
	uintptr_t table = AT(events, 0x38, uintptr_t);
	uint32_t buckets = AT(events, 0x30, uint32_t) & 0xfffffff;
	if (!pointer(table)) return false;
	for (uint32_t b = 0; b < buckets && b < 64; ++b)
		for (int i = 0; i < 16; ++i) {
			uintptr_t bucket = table + b * 0x210;
			volatile WheelQueue* q = (volatile WheelQueue*)(bucket + 0x10 + (uintptr_t)i * 0x20);
			if (AT(bucket, i, uint8_t) >= 0x80 || (uint32_t)q->key != WHEEL_LISTENER) continue;
			uint32_t room = q->room, tail = q->tail;
			if (!room || room > 64 || !pointer(q->ring) || q->count || tail >= room || q->head != tail) return false;
			volatile WheelEvent* ring = (volatile WheelEvent*)q->ring;
			for (uint32_t k = 1; k <= room; ++k) {
				volatile WheelEvent* e = &ring[(tail + room - k) % room];
				if (e->kind != WHEEL_SELECT || (uint32_t)e->list != WHEEL_LIST) continue;
				if (e->index != index) return true; /* another station is picked: nothing to draw */
				uint64_t list = e->list;
				ring[tail].kind = WHEEL_SELECT;
				ring[tail].index = index;
				ring[tail].list = list;
				ring[tail].zero = 0;
				ring[tail].seven = 7;
				q->tail = (tail + 1) % room;
				__atomic_store_n(&q->count, 1, __ATOMIC_SEQ_CST);
				++g_rdSeen[6];
				return true;
			}
			return false;
		}
	return false;
}

/* ---- the station's picture ---- */
/* The wheel gets a station's picture as the key of a file.  Ours is another station's key with one bit changed: that
 * station's file is loaded, and at the very end our texture is handed over instead. */
#define KEY_BIT UINT64_C(0x8000) /* the game's list of files does not look at it */
#define IMAGE_CREATE 0x8E418B0
#define IMAGE_TEXTURE 0x8E51250
#define UI_SCREENS 0xAEE73D0 /* two, +0x9e80 = the texture manager */
#define MANAGER_CLASS 0xA341A98
#define TEXTURE_CLASS 0xA341D40
#define LOGO 128
uint32_t g_lgAsk;                                 /* 1: logo_make is wanted */
uint64_t g_lgKey, g_lgReal;                       /* our key, the file that stands in for it */
uintptr_t g_lgTexture, g_goDraw, g_goSort, g_goWrap;
int32_t g_lgState; /* 1 made, below 0 what went wrong */
static uint64_t s_keyWas;

static uintptr_t manager_find(void)
{
	for (int i = 0; i < 2; ++i) {
		uintptr_t screen = GAME_AT(UI_SCREENS + 8 * i, uintptr_t);
		uintptr_t manager = pointer(screen) ? AT(screen, 0x9e80, uintptr_t) : 0;
		if (pointer(manager) && AT(manager, 0, uintptr_t) == g_args->game_base + MANAGER_CLASS) return manager;
	}
	return 0;
}

/* Packed by tools/build_station_logo.py: a byte of marks, then eight parts, each a pixel or "so many from so far back". */
static void picture_unpack(uint8_t* pixels, uint64_t pitch, const uint8_t* from)
{
	unsigned marks = 1;
	for (uint32_t n = 0; n < LOGO * LOGO;) {
		if (marks == 1) marks = 0x100u | *from++;
		uint32_t back = 0, count = 1;
		if (marks & 1) {
			back = from[0] | (from[1] & 15u) << 8;
			count = (from[1] >> 4) + 3u;
			from += 2;
		}
		marks >>= 1;
		for (; count && n < LOGO * LOGO; --count, ++n) {
			uint8_t* to = pixels + n / LOGO * pitch + n % LOGO * 4;
			if (back) {
				*(volatile uint32_t*)to = *(volatile uint32_t*)(pixels + (n - back) / LOGO * pitch + (n - back) % LOGO * 4);
				continue;
			}
			const uint8_t* color = kLogoColor[*from++];
			to[0] = color[0], to[1] = color[1], to[2] = color[2], to[3] = 255;
		}
	}
}

/* Called from the game's drawing of a UI picture. */
void logo_make(void)
{
	typedef uintptr_t (*CreateFn)(uint64_t, uint64_t, const uint64_t*, uint64_t, uint64_t, uint64_t);
	typedef uintptr_t (*TextureFn)(uintptr_t, uintptr_t);
	uint32_t one = 1;
	uintptr_t manager = manager_find();
	/* +0x48: only this thread may make textures; 0 = that is us */
	if (!manager || AT(manager, 0x48, uint64_t)) return;
	if (!__atomic_compare_exchange_n(&g_lgAsk, &one, 0, false, __ATOMIC_ACQ_REL, __ATOMIC_RELAXED)) return;
	const uint64_t size = (uint64_t)LOGO << 32 | LOGO;
	uintptr_t image = ((CreateFn)(uintptr_t)(g_args->game_base + IMAGE_CREATE))(1, 1, &size, 0, 0, 0);
	g_lgState = -1;
	if (!image) return;
	__atomic_add_fetch((uint32_t*)(image + 8), 1, __ATOMIC_ACQ_REL); /* never freed */
	uintptr_t plane = AT(image, 0x38, uintptr_t);
	g_lgState = -2;
	if (!plane || AT(plane, 0, uint32_t) != LOGO || AT(plane, 4, uint32_t) != LOGO || AT(image, 0x10, uintptr_t)) return;
	uint64_t pitch = AT(plane, 8, uint64_t);
	uint8_t* pixels = (uint8_t*)AT(plane, 0x18, uintptr_t);
	if (!pixels || pitch < LOGO * 4 || pitch > 0x2000 || AT(plane, 0x10, uint64_t) < pitch * LOGO) return;
	picture_unpack(pixels, pitch, kLogoPixel);
	uintptr_t made = ((TextureFn)(uintptr_t)(g_args->game_base + IMAGE_TEXTURE))(image, manager);
	g_lgState = -3;
	if (!made || AT(image, 0x10, uintptr_t) != made || AT(made, 0, uintptr_t) != g_args->game_base + TEXTURE_CLASS) return;
	uintptr_t link = AT(made, 0x60, uintptr_t), texture = link ? AT(link, 0, uintptr_t) : 0;
	g_lgState = -4;
	if (!pointer(texture) || AT(texture, 0x38, uint16_t) != LOGO || AT(texture, 0x3a, uint16_t) != LOGO) return;
	__atomic_add_fetch((uint16_t*)(texture + 0x46), 1, __ATOMIC_ACQ_REL);
	__atomic_store_n(&g_lgTexture, texture, __ATOMIC_RELEASE);
	g_lgState = 1;
}

typedef struct StationLine { /* the game's table of the stations' names and pictures */
	uint32_t station, name;
	uint64_t key, rest;
} StationLine;

static void logo_tick(uintptr_t radio, bool on)
{
	uintptr_t table = AT(radio, 8, uintptr_t);
	uint32_t lines = AT(radio, 0x10, uint16_t);
	if (!pointer(table) || !lines || lines > 64) return;
	volatile StationLine *ours = 0, *other = 0;
	for (uint32_t i = 0; i < lines; ++i) {
		volatile StationLine* line = (volatile StationLine*)table + i;
		if (line->station == STATION_HASH) ours = line;
		else if (!other && line->key) other = line;
	}
	if (!ours || !other) return;
	if (!on || !visual_on(OPT_LOGO)) {
		if (g_lgKey && ours->key == g_lgKey) ours->key = s_keyWas;
		return;
	}
	if (!g_lgTexture) {
		if (!g_lgState) g_lgState = 2, __atomic_store_n(&g_lgAsk, 1, __ATOMIC_RELEASE);
		return;
	}
	if (!g_lgKey) {
		g_lgReal = other->key;
		__atomic_store_n(&g_lgKey, g_lgReal ^ KEY_BIT, __ATOMIC_SEQ_CST);
	}
	if (ours->key != g_lgKey) {
		s_keyWas = ours->key;
		ours->key = g_lgKey;
	}
}

/* ---- adverts and news ---- */
/* The game picks the next track of a station as soon as the last one it picked begins, and takes the one named in the
 * station's +0x638 if there is one.  So behind the native music, which nobody hears, always waits the first part of the
 * next break; for the break the station's time is moved on to where that part begins. */
#define SOUND_DATA 0xDC107D0
#define SOUND_FIND 0x885CE0 /* (data, name's hash, kind) */
#define SOUND_TRACK 15
#define MIXER_TIME 0x45A8   /* in the mixer, for each station number: its time in seconds; +0x4a08: it has one */
#define KIND_AD 1
#define KIND_NEWS 2
static struct {
	int phase, parts;      /* 0 no break, 1 the first part is not ready, 2 it is asked for, 3 on */
	int kind[2];
	uint32_t hash[2];
	uintptr_t item[2];
	uint32_t forced;       /* what we wrote to the station */
	int32_t since, asked;  /* frames */
	bool now;              /* wished from the menu */
	int shown;
} s_plan;
static int s_wish;
static uint32_t s_start, s_songs; /* where the last song seen begins; songs ended since the last break */
static uint32_t s_past[24], s_pasts;

static const char* break_text(void)
{
	return s_plan.shown == KIND_AD ? "Advertisement" : s_plan.shown == KIND_NEWS ? "Weazel News" : 0;
}

static uint32_t some_number(uint32_t below)
{
	static uint32_t x;
	uintptr_t timer = GAME_AT(MIXER_CLOCK, uintptr_t);
	x = (x + (uint32_t)g_frame + (timer ? AT(timer, 0x1548, uint32_t) : 0)) * UINT32_C(1664525) + UINT32_C(1013904223);
	return below ? (uint32_t)(((uint64_t)x * below) >> 32) : 0;
}
static bool heard_lately(uint32_t hash, uint32_t back)
{
	for (uint32_t i = 0; i < back && i < s_pasts; ++i)
		if (s_past[(s_pasts - 1 - i) % 24] == hash) return true;
	return false;
}
static uint32_t advert_pick(void)
{
	uint32_t hash = 0;
	for (int i = 0; i < 40; ++i)
		if (!heard_lately(hash = kAdverts[some_number(kAdvertCount)], 24)) break;
	return hash;
}
/* What happened in the game first (the game's own list of stories nobody has heard yet), then any that is unlocked. */
static uint32_t news_pick(uintptr_t radio)
{
	uint32_t count = AT(radio, 0x87c, uint32_t), room = AT(radio, 0x888, uint32_t), waiting = AT(radio, 0x88c, uint32_t);
	uint32_t first = AT(radio, 0x890, uint32_t);
	uintptr_t story = AT(radio, 0x880, uintptr_t), ring = AT(radio, 0x898, uintptr_t);
	if (!count || count > 1024 || !pointer(story)) return 0;
	if (pointer(ring) && waiting && room <= 1024 && waiting <= room && first < room)
		for (uint32_t i = waiting; i--;) { /* the oldest is at the end */
			uintptr_t at = AT(ring, 8 * ((first + i) % room), uintptr_t);
			if (at < story || at >= story + 8 * count || (at - story) % 8) continue;
			if ((AT(at, 4, uint8_t) & 1) && !heard_lately(AT(at, 0, uint32_t), 24)) return AT(at, 0, uint32_t);
		}
	uint32_t good = 0;
	for (uint32_t i = 0; i < count; ++i) good += AT(story, 8 * i + 4, uint8_t) & 1;
	g_rdBreak[7] = (int32_t)good;
	if (!good) return 0;
	uint32_t hash = 0;
	for (int again = 0; again < 12; ++again) {
		uint32_t n = some_number(good);
		for (uint32_t i = 0; i < count; ++i)
			if ((AT(story, 8 * i + 4, uint8_t) & 1) && !n--) {
				hash = AT(story, 8 * i, uint32_t);
				break;
			}
		if (!heard_lately(hash, good > 24 ? 12 : good / 2)) break;
	}
	return hash;
}

static void plan_make(int only)
{
	typedef uintptr_t (*FindFn)(uintptr_t, uint32_t, uint32_t);
	uintptr_t data = GAME_AT(SOUND_DATA, uintptr_t), radio = GAME_AT(RADIO_OBJECT, uintptr_t);
	int want[2] = {0, 0}, n = 0;
	s_plan.parts = 0;
	if (!data) return;
	if (only)
		want[n++] = only;
	else {
		if (g_rdNews) want[n++] = KIND_NEWS;
		if (g_rdAds) want[n++] = KIND_AD;
		if (g_rdAds && n < 2) want[n++] = KIND_AD;
	}
	for (int i = 0; i < n; ++i) {
		uint32_t hash = want[i] == KIND_NEWS ? news_pick(radio) : advert_pick();
		uintptr_t item = hash ? ((FindFn)(uintptr_t)(g_args->game_base + SOUND_FIND))(data, hash, SOUND_TRACK) : 0;
		if (!item) continue;
		s_past[s_pasts++ % 24] = hash;
		s_plan.kind[s_plan.parts] = want[i];
		s_plan.hash[s_plan.parts] = hash;
		s_plan.item[s_plan.parts++] = item;
	}
}

/* The station's tracks: the one that plays and the one after it. */
typedef struct Tracks {
	uintptr_t now, next; /* what they play */
	double time, begin;  /* the station's time, and when the next one begins; 0 = unknown */
} Tracks;
static bool tracks_read(uintptr_t station, Tracks* out)
{
	typedef void (*LockFn)(uintptr_t);
	uintptr_t mixer = GAME_AT(MIXER_CLOCK, uintptr_t);
	uint32_t number = AT(station, 8, uint16_t);
	*out = (Tracks){0};
	if (!mixer || number > 0xcc || AT(mixer, number * 0x468 + 0x4a08, uint8_t) != 1) return false;
	out->time = AT(mixer, number * 0x468 + MIXER_TIME, double);
	double now = -1;
	((LockFn)(uintptr_t)(g_args->game_base + LOCK))(station + 0x160);
	uint32_t count = AT(station, 0x14, uint32_t);
	uintptr_t list = AT(station, 0x18, uintptr_t);
	for (uint32_t i = 0; i < count && count <= 32 && pointer(list); ++i) {
		uintptr_t track = AT(list, 8 * i, uintptr_t);
		if (!pointer(track) || (AT(track, 0x90, uint32_t) & 0x1f) != 1 || AT(track, 0x54, uint32_t) == 6) continue;
		double begin = AT(track, 0x80, double);
		if (begin <= out->time) {
			if (begin > now) now = begin, out->now = AT(track, 0x2f8, uintptr_t);
		} else if (!out->next || begin < out->begin)
			out->begin = begin, out->next = AT(track, 0x2f8, uintptr_t);
	}
	((LockFn)(uintptr_t)(g_args->game_base + UNLOCK))(station + 0x160);
	return true;
}

static void break_force(uintptr_t station, uint32_t hash)
{
	uint32_t is = AT(station, 0x638, uint32_t);
	if (is == hash || (is && is != s_plan.forced)) return; /* somebody else's wish */
	if (hash) ++g_rdBreak[5];
	s_plan.forced = hash;
	AT(station, 0x638, uint32_t) = hash;
}
static void break_end(bool good)
{
	if (s_plan.phase) ++g_rdBreak[good ? 1 : 2];
	s_plan.phase = 0;
	s_plan.parts = 0;
	s_plan.shown = 0;
	s_plan.now = false;
	s_songs = 0;
	s_wish = 0;
	__atomic_store_n(&s_brk.armed, 0, __ATOMIC_RELEASE);
	__atomic_store_n(&s_brk.pass, 0, __ATOMIC_RELEASE);
	__atomic_store_n(&s_brk.hold, 0, __ATOMIC_RELEASE);
}
static void break_off(uintptr_t station)
{
	if (station) break_force(station, 0);
	s_plan.forced = 0;
	break_end(false);
}
/* A button for another song.  In a break: back to the music, which goes on with the next song. */
static void song_move(bool next)
{
	bool was = s_plan.phase && !s_plan.now;
	break_end(true);
	if (!next) ++g_radio.previous;
	else if (!was) ++g_radio.next;
}
static void list_move(void)
{
	break_end(true);
	++g_radio.playlist;
}

/* Move the station's time to where its next track begins. */
static void break_skip(uintptr_t station, const Tracks* t)
{
	if (AT(station, 0x3b0, double) != 0 || AT(station, 0x658, uint8_t) || g_frame - s_plan.asked < 25) return;
	double by = t->begin - t->time - 0.05;
	s_plan.asked = g_frame;
	if (!(by > 0.02 && by < 20000)) return;
	++g_rdBreak[6];
	AT(station, 0x3b0, double) = by;
}

static void break_tick(uintptr_t station, bool tuned)
{
	Tracks t;
	bool wanted = g_rdAds || g_rdNews || s_wish;
	g_rdBreak[3] = s_plan.phase;
	if (g_radio.state != 1 || g_radio.songs <= 0) wanted = false;
	if (!wanted && !s_plan.phase) {
		break_force(station, 0);
		s_plan.parts = 0;
		s_start = (uint32_t)g_radio.start;
		__atomic_store_n(&s_brk.armed, 0, __ATOMIC_RELEASE);
		return;
	}
	if (!tuned) { /* another station: ours goes on where it was */
		if (s_plan.phase) break_end(false);
		s_wish = 0;
		return;
	}
	if (!tracks_read(station, &t)) return;

	/* where does our song end? */
	uint32_t start = (uint32_t)g_radio.start;
	if (start != s_start) {
		s_start = start;
		__atomic_store_n(&s_brk.armed, 0, __ATOMIC_RELEASE);
		if ((int32_t)(start - g_radio.read) > 24000 && (int32_t)(start - g_radio.read) < 0x40000) { /* by itself, not by a button */
			if ((g_rdAds || g_rdNews) && (int32_t)++s_songs >= g_rdEvery) {
				s_brk.stop = start;
				__atomic_store_n(&s_brk.armed, 1, __ATOMIC_RELEASE);
			}
		}
	}

	static int options;
	int have = (g_rdAds ? 1 : 0) | (g_rdNews ? 2 : 0);
	if (!s_plan.phase) {
		if (options != have) s_plan.parts = 0;
		options = have;
		if (s_wish) {
			plan_make(s_wish);
			s_wish = 0;
			if (s_plan.parts) {
				s_plan.now = true;
				s_brk.stop = g_radio.read;
				__atomic_store_n(&s_brk.armed, 1, __ATOMIC_RELEASE);
				__atomic_store_n(&s_brk.hold, 1, __ATOMIC_RELEASE);
			}
		} else if (!s_plan.parts || t.now == s_plan.item[0])
			plan_make(0); /* the old one went by unheard */
	}
	if (!s_plan.parts) {
		if (__atomic_load_n(&s_brk.hold, __ATOMIC_ACQUIRE)) break_end(false);
		break_force(station, 0);
		return;
	}
	bool ready = t.next == s_plan.item[0], first = t.now == s_plan.item[0], second = s_plan.parts > 1 && t.now == s_plan.item[1];
	if (ready || first)
		break_force(station, s_plan.parts > 1 && t.next != s_plan.item[1] ? s_plan.hash[1] : 0);
	else
		break_force(station, second ? 0 : s_plan.hash[0]);

	if (!s_plan.phase) {
		if (!__atomic_load_n(&s_brk.hold, __ATOMIC_ACQUIRE)) return;
		s_plan.phase = 1;
		s_plan.since = g_frame;
		s_plan.asked = g_frame - 1000;
		s_plan.shown = s_plan.kind[0];
		++g_rdBreak[0];
		g_rdBreak[4] = s_plan.kind[0];
	}
	if (s_plan.phase < 3 && g_frame - s_plan.since > 500) { /* about ten seconds: the game does not want to */
		break_end(false);
		return;
	}
	if (s_plan.phase == 1) {
		if (ready) {
			__atomic_store_n(&s_brk.pass, 1, __ATOMIC_RELEASE);
			s_plan.phase = 2;
			s_plan.asked = g_frame - 1000;
		} else if (t.next)
			break_skip(station, &t); /* past the native song that was picked before */
	}
	if (s_plan.phase == 2) {
		if (first || second) s_plan.phase = 3;
		else if (ready) break_skip(station, &t);
	}
	if (s_plan.phase == 3) {
		if (!first && !second) {
			break_end(true);
			return;
		}
		s_plan.shown = s_plan.kind[second ? 1 : 0];
		bool last = second || s_plan.parts < 2 || (t.next && t.next != s_plan.item[1]);
		if (!last || !t.next) return;
		if (t.begin - t.time < 3) __atomic_store_n(&s_brk.pass, 0, __ATOMIC_RELEASE); /* what comes now is native music */
		if (t.begin - t.time < 0.08) break_end(true);
	}
}

/* ---- the station ---- */
static uintptr_t station_find(uintptr_t radio, uint32_t* order, uint32_t* index)
{
	uint32_t count = AT(radio, 0x840, uint32_t), wheel = AT(radio, 0x964, uint32_t);
	uintptr_t found = 0;
	*order = 0;
	if (!count || count > 256 || !wheel || wheel > count) return 0;
	for (uint32_t i = 0; i < count; ++i) {
		uintptr_t station = AT(radio, 0x40 + 8 * i, uintptr_t);
		if (!pointer(station)) return 0;
		uintptr_t asset = AT(station, 0x368, uintptr_t);
		if (!pointer(asset)) return 0;
		if (AT(asset, 8, uint32_t) == STATION_HASH) {
			if (found) return 0;
			found = station;
			*index = i;
		} else if (i < wheel && AT(asset, 0xc, uint32_t) > *order && AT(asset, 0xc, uint32_t) < 1000000)
			*order = AT(asset, 0xc, uint32_t);
	}
	return found;
}

static void station_tick(void)
{
	static uint32_t last, steady;
	static bool redraw;
	bool want = g_rdOn && !*(volatile uint32_t*)&g_args->stop;
	static uintptr_t radio, station;
	static uint32_t order, index, ticks;
	bool look = !(ticks++ & 15); /* 141 stations: not every frame */
	if (radio != GAME_AT(RADIO_OBJECT, uintptr_t)) look = true;
	if (s_st.on && (AT(s_st.station, 0x368, uintptr_t) != s_st.asset || AT(s_st.asset, 8, uint32_t) != STATION_HASH)) look = true;
	if (look) {
		radio = GAME_AT(RADIO_OBJECT, uintptr_t);
		station = pointer(radio) ? station_find(radio, &order, &index) : 0;
	}
	g_goDraw = (uintptr_t)g_args->game_base + 0x1b00510;
	g_goSort = (uintptr_t)g_args->game_base + 0x69d8600;
	g_goWrap = (uintptr_t)g_args->game_base + 0x8c5b7f0;
	g_goText = (uintptr_t)g_args->game_base + 0x1e19c46;
	g_goTrack = (uintptr_t)g_args->game_base + 0xf9c0bf;
	g_trackLock = (uintptr_t)g_args->game_base + 0xf9c0bf + 0x93a9c71;
	if (look) {
		uint32_t count = station ? AT(radio, 0x840, uint32_t) : 0;
		steady = count && count == last ? steady + 1 : 0;
		last = count;
	}
	g_rdSeen[5] = 0;

	if (s_st.on && (station != s_st.station || AT(station, 0x368, uintptr_t) != s_st.asset)) {
		/* the game has made its stations anew */
		break_off(0);
		s_sound = 0xffff;
		g_stStation = 0;
		s_st.on = false;
		steady = 0;
	}
	if (want && !s_st.on) {
		if (steady < 8) return; /* two seconds */
		if (!slots(true)) { /* not the code we know */
			slots(false);
			g_rdOn = 0;
			++g_valRev;
			return;
		}
		uintptr_t asset = AT(station, 0x368, uintptr_t);
		s_st.station = station;
		s_st.asset = asset;
		if (AT(asset, 1, uint32_t) & 0x3c) { /* else it still is as we left it */
			s_st.flags = AT(asset, 1, uint32_t);
			s_st.order = AT(asset, 0xc, uint32_t);
			s_st.fx = AT(asset, 0x2c, uint32_t);
		} else if (!s_st.flags) {
			s_st.flags = AT(asset, 1, uint32_t) | 0x10;
			s_st.order = STATION_ORDER;
			s_st.fx = STATION_FX;
		}
		s_st.on = true;
		s_mix.track = 0;
		g_stStation = station;
		AT(asset, 0xc, uint32_t) = order + 1000;
		if (AT(asset, 0x2c, uint32_t) == STATION_FX) AT(asset, 0x2c, uint32_t) = UINT32_MAX;
	}
	if (!want) {
		if (s_st.on) {
			break_off(s_st.station);
			s_sound = 0xffff;
			g_stStation = 0;
			AT(s_st.asset, 1, uint32_t) = s_st.flags;
			AT(s_st.asset, 0xc, uint32_t) = s_st.order;
			AT(s_st.asset, 0x2c, uint32_t) = s_st.fx;
			AT(radio, 0x978, uint8_t) = 1;
			logo_tick(radio, false);
			s_st.on = false;
		}
		text_back();
		slots(false);
		g_rdSeen[0] = 0;
		return;
	}
	g_rdSeen[0] = 1;
	s_words.text = s_label[s_side];
	s_words.class = (uintptr_t)g_args->game_base + TEXT_CLASS;
	logo_tick(radio, true);
	uint32_t flags = AT(s_st.asset, 1, uint32_t);
	if (flags & 0x3c) { /* hidden or locked */
		AT(s_st.asset, 1, uint32_t) = flags & ~UINT32_C(0x3c);
		AT(radio, 0x978, uint8_t) = 1;
	}
	if (AT(station, 0x64c, float) <= 0) AT(station, 0x64c, float) = 1.0f;
	s_sound = AT(station, 8, uint16_t);

	/* The wheel's script asks to hear about stations for as long as it is open. */
	uint8_t slow = GAME_AT(TIME_FLAGS, uint8_t);
	bool open = (slow & 4) && AT(radio, 0xd8c, uint32_t) && AT(radio, 0xf68, uintptr_t) == station;
	g_rdSeen[5] = open;
	static bool held;
	static int32_t rest;
	bool left = g_dvL2, right = g_rdR2;
	if (open && left != right && !held && g_frame - rest > 20) {
		song_move(right);
		rest = g_frame;
	}
	held = left || right;
	static bool stick;
	if (open && g_rdL3 && !stick && g_radio.lists > 1) list_move();
	stick = g_rdL3;
	break_tick(station, AT(radio, 0xf68, uintptr_t) == station);
	redraw |= label_update();
	if (open) buttons_show(left, right, g_rdL3);
	if (!open) redraw = false;
	else if (redraw && wheel_redraw(index)) redraw = false;
}

bool radio_busy(void)
{
	return s_st.on || s_words.class;
}
bool radio_wanted(void)
{
	return *(volatile uintptr_t*)&g_stStation != 0;
}

/* Every script frame. */
void radio_tick(void)
{
	static int32_t songs = -2, state = -1;
	static uint32_t title;
	if (!g_args || !g_args->game_base) return;
	if (g_rdReq == 1 || g_rdReq == 2) song_move(g_rdReq == 1);
	if (g_rdReq == 3 && g_radio.lists > 1) list_move();
	if (g_rdReq == 4 || g_rdReq == 5) s_wish = g_rdReq - 3;
	g_rdReq = 0;
	g_radio.shuffle = g_rdShuffle;
	g_radio.even = g_rdEven;
	g_radio.want = g_rdOn;
	station_tick();
	if (songs == g_radio.songs && state == g_radio.state && title == g_radio.titles) return;
	songs = g_radio.songs;
	state = g_radio.state;
	title = g_radio.titles;
	const char* end = g_rdSongs + sizeof g_rdSongs - 1;
	if (state != 1)
		put(g_rdSongs, end, "switch the station on");
	else if (songs <= 0)
		put(g_rdSongs, end, "put music in /data/malice/radio");
	else
		number_text(g_rdSongs, end, songs, songs == 1 ? " song" : " songs");
	end = g_rdList + sizeof g_rdList - 1;
	if (state == 1 && g_radio.lists > 0) {
		char list[32];
		for (int i = 0; i < 32; ++i) list[i] = i < 31 ? g_radio.list[i] : 0;
		number_text(number_text(put(put(g_rdList, end, list), end, " ("), end, g_radio.at, "/"), end, g_radio.lists, ")");
	} else
		put(g_rdList, end, "-");
	char all[64];
	for (int i = 0; i < 64; ++i) all[i] = i < 63 && state == 1 ? g_radio.title[i] : 0;
	int n = 0;
	while (all[n]) ++n;
	bool cut = n > 38; /* what fits in the row */
	if (cut)
		for (n = 36; n && ((unsigned char)all[n] & 0xc0) == 0x80;) --n;
	all[n] = 0;
	put(put(g_rdTitle, g_rdTitle + 60, n ? all : "-"), g_rdTitle + 63, cut ? "..." : "");
	++g_rev;
}

/* The opening's sound, made from nothing while it plays: siren, six rising star hits, the stamp,
 * falling glass, a typewriter, the last chord and the flight to the header.
 * A thread of our own feeds a sound port of our own; both are gone when the opening is over. */
#include "globals.h"
#include "intro_times.h"
#include "offsets.h"

#define RATE 48000
#define BLOCK 256
#define TAIL 0.55f /* what still rings after the picture has ended */

/* ---- the synthesiser: one sample after the other, all state in here ---- */
static struct {
	float siren[2], star[6][3], blink, boom, low, chord[5], fly, glass[7], land, rumble; /* phases, 0..1 */
	float lp[8];
	uint32_t seed;
	float echo[9600]; /* 0.2 s */
	uint32_t at;
} s_syn;

static float turn(float* phase, float hz)
{
	*phase += hz / RATE;
	if (*phase >= 1.0f) *phase -= (float)(int)*phase;
	return *phase;
}
/* A sine from a phase of 0..1 */
static float sine(float v)
{
	float sign = 1.0f;
	if (v >= 0.5f) v -= 0.5f, sign = -1.0f;
	float p = v * (0.5f - v);
	return sign * 16.0f * p / (1.25f - 4.0f * p);
}
static float saw(float v)
{
	return 2.0f * v - 1.0f;
}
/* Dies away like exp(-t / fall); nothing before its time */
static float fade(float t, float fall)
{
	if (t < 0) return 0;
	float x = t / fall;
	if (x > 14.0f) return 0;
	float y = 1.0f + x * 0.25f + x * x * 0.03125f;
	y *= y;
	return 1.0f / (y * y);
}
static float between(float t, float from, float to)
{
	return t <= from ? 0 : t >= to ? 1.0f : (t - from) / (to - from);
}
static float noise(void)
{
	s_syn.seed = s_syn.seed * 1664525u + 1013904223u;
	return (float)(int32_t)s_syn.seed / 2147483648.0f;
}
static float low(int i, float in, float cut) /* cut 0..1: how much of the new comes through */
{
	return s_syn.lp[i] += cut * (in - s_syn.lp[i]);
}
static float soft(float v)
{
	float a = v < 0 ? -v : v;
	return a < 0.6f ? v : (v < 0 ? -1.0f : 1.0f) * (0.6f + 0.38f * (a - 0.6f) / (a - 0.6f + 0.38f));
}

void intro_sound_reset(void)
{
	uint8_t* p = (uint8_t*)&s_syn;
	for (unsigned i = 0; i < sizeof s_syn; ++i) p[i] = 0;
	s_syn.seed = 1986;
}

void intro_sound_sample(float t, float* left, float* right)
{
	float mid = 0, wet = 0, hiss = noise(), l = 0, r = 0;

	/* The dark comes down. */
	mid += 0.5f * sine(turn(&s_syn.rumble, 46.0f)) * fade(t, 0.28f);

	/* The siren sweeps with the lights: red pulls it left and down, blue right and up. */
	float on = t - T_LIGHTS;
	if (on > 0 && t < T_FREEZE + 0.02f) {
		float turns = 0.25f + 0.8f * on + 0.16f * on * on;
		float swing = 0.5f + 0.5f * sine(turns - (float)(int)turns);
		float hz = 640.0f + 620.0f * (1.0f - swing);
		float tone = 0.6f * saw(turn(&s_syn.siren[0], hz)) + 0.4f * saw(turn(&s_syn.siren[1], hz * 1.006f));
		tone = low(1, low(0, tone, 0.16f), 0.16f);
		tone *= 1.25f * between(on, 0, 1.3f) * (1.0f - between(t, T_FREEZE, T_FREEZE + 0.015f));
		l += tone * (0.45f + 0.55f * swing);
		r += tone * (1.0f - 0.55f * swing);
		wet += tone * 0.3f;
	}

	/* The stars: a struck bell each, one step higher every time. */
	static const float note[6] = {523.25f, 622.25f, 698.46f, 783.99f, 932.33f, 1046.5f};
	for (int i = 0; i < 6; ++i) {
		float q = t - kFill[i];
		if (q < 0 || q > 1.1f) continue;
		float ring = sine(turn(&s_syn.star[i][0], note[i])) * fade(q, 0.17f) +
		             0.5f * sine(turn(&s_syn.star[i][1], note[i] * 2.756f)) * fade(q, 0.07f) +
		             0.8f * sine(turn(&s_syn.star[i][2], note[i] * 0.25f)) * fade(q, 0.06f);
		ring = 0.30f * ring + 0.22f * hiss * fade(q, 0.004f);
		float pan = (float)i / 5.0f;
		l += ring * (1.0f - 0.6f * pan);
		r += ring * (0.4f + 0.6f * pan);
		wet += ring * 0.35f;
	}
	/* All six blink. */
	float blink = t < T_FREEZE ? between(t, T_BLINK, T_BLINK + 0.004f) * fade(t - T_BLINK, 0.03f) +
	                                 between(t, T_BLINK + 0.13f, T_BLINK + 0.134f) * fade(t - T_BLINK - 0.13f, 0.03f)
	                           : 0;
	if (blink > 0) mid += 0.20f * blink * sine(turn(&s_syn.blink, 1568.0f));

	/* The stamp comes down ... */
	if (t > T_STAMP - 0.06f && t < T_HIT) {
		float rush = between(t, T_STAMP - 0.06f, T_HIT);
		mid += 0.55f * rush * rush * low(2, hiss, 0.05f + 0.25f * rush);
	}
	/* ... and hits: a falling bass note, a crack, and the table it lands on. */
	float hit = t - T_HIT;
	if (hit >= 0) {
		float body = sine(turn(&s_syn.boom, 38.0f + 110.0f * fade(hit, 0.035f)));
		mid += 1.15f * body * fade(hit, 0.24f);
		mid += 0.9f * low(3, hiss, 0.10f) * fade(hit, 0.05f);
		mid += 0.55f * hiss * fade(hit, 0.006f);
		mid += 0.35f * sine(turn(&s_syn.low, 196.0f)) * fade(hit, 0.045f);
		wet += 0.5f * low(4, hiss, 0.10f) * fade(hit, 0.06f);
		/* The stars break: small, high, never at the same moment. */
		static const float high[7] = {3520, 4700, 2960, 5600, 3950, 6270, 5010}, when[7] = {.03f, .07f, .12f, .16f, .23f, .31f, .42f};
		for (int i = 0; i < 7; ++i) {
			float q = hit - when[i];
			if (q < 0) continue;
			float ping = 0.075f * sine(turn(&s_syn.glass[i], high[i])) * fade(q, 0.05f);
			l += i & 1 ? ping : ping * 0.3f;
			r += i & 1 ? ping * 0.3f : ping;
			wet += ping * 0.6f;
		}
	}

	/* The typewriter: a click and the clunk under it; the status line is one harder stroke. */
	float key = 0;
	for (int i = 0; i < 4; ++i) key += fade(t - T_TYPE - 0.08f * (float)i, 0.0035f) + 0.25f * fade(t - T_TYPE - 0.08f * (float)i, 0.014f);
	key += 1.5f * (fade(t - T_STATUS, 0.004f) + 0.4f * fade(t - T_STATUS, 0.022f));
	if (key > 0) mid += key * (0.50f * (hiss - low(5, hiss, 0.35f)) + 0.50f * low(6, hiss, 0.08f));

	/* UNTOUCHABLE: a dark open chord. */
	float free = t - T_FREE;
	if (free >= 0) {
		static const float tone[5] = {55.0f, 110.0f, 164.81f, 220.0f, 329.63f}, much[5] = {1.0f, .8f, .55f, .5f, .35f};
		float chord = 0;
		for (int i = 0; i < 5; ++i) chord += much[i] * saw(turn(&s_syn.chord[i], tone[i]));
		chord = low(7, chord, 0.02f + 0.16f * fade(free, 0.22f)) * fade(free, 0.42f) * between(free, 0, 0.006f);
		mid += 0.42f * chord;
		wet += 0.22f * chord + 0.10f * hiss * fade(free, 0.05f);
	}

	/* Off to the header, up and to the right, and it clicks into place. */
	float go = between(t, T_FLY, T_OPEN);
	if (go > 0 && go < 1.0f) {
		float air = low(2, hiss, 0.04f + 0.30f * go) * go * (1.0f - go) * 2.4f;
		float zip = 0.10f * go * sine(turn(&s_syn.fly, 220.0f + 700.0f * go * go));
		l += (air * 0.6f + zip) * (1.0f - go);
		r += air * 0.6f + zip;
	}
	float land = t - T_OPEN;
	if (land >= 0) r += 0.7f * sine(turn(&s_syn.land, 150.0f)) * fade(land, 0.05f) + 0.3f * hiss * fade(land, 0.004f);

	/* A little room around it all. */
	float back = s_syn.echo[s_syn.at];
	s_syn.echo[s_syn.at] = wet + back * 0.38f;
	if (++s_syn.at == sizeof s_syn.echo / sizeof s_syn.echo[0]) s_syn.at = 0;
	float across = s_syn.echo[(s_syn.at + 3700) % (sizeof s_syn.echo / sizeof s_syn.echo[0])];
	*left = soft(mid + l + 0.30f * back);
	*right = soft(mid + r + 0.30f * across);
}

#ifndef INTRO_SOUND_PREVIEW
/* ---- the port ---- */
enum { FN_INIT, FN_OPEN, FN_OUTPUT, FN_CLOSE, FN_THREAD, FN_ATTR, FN_DETACHED, FN_PRIORITY, FN_COUNT };
_Static_assert(FN_COUNT == SOUND_FNS, "as many as the loader fills in");
typedef int32_t (*SystemFn)(uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);
static int32_t system_call(int i, uint64_t a, uint64_t b, uint64_t c, uint64_t d, uint64_t e, uint64_t f)
{
	return ((SystemFn)(uintptr_t)g_fnSound[i])(a, b, c, d, e, f);
}

static volatile int32_t s_live, s_quit;
static int64_t s_zero;

static int64_t sound_us(void)
{
	int64_t tv[2] = {0};
	((int (*)(int64_t*, void*))g_fnGettimeofday)(tv, 0);
	return tv[0] * 1000000 + tv[1];
}

static void* sound_thread(void* unused)
{
	(void)unused;
	/* the system user, a main port, 16 bit stereo */
	int32_t port = system_call(FN_OPEN, 0xff, 0, 0, BLOCK, RATE, 1);
	if (port < 0 && g_fnSound[FN_INIT]) {
		g_sndLog[1] = port;
		system_call(FN_INIT, 0, 0, 0, 0, 0, 0);
		port = system_call(FN_OPEN, 0xff, 0, 0, BLOCK, RATE, 1);
	}
	g_sndLog[2] = port;
	if (port >= 0) {
		static int16_t block[2][BLOCK * 2] __attribute__((aligned(64)));
		intro_sound_reset();
		/* A block takes about two blocks' time to be heard. */
		uint32_t n = (uint32_t)((float)(sound_us() - s_zero) * 0.000001f * RATE) + BLOCK * 2, end = (uint32_t)((T_END + TAIL) * RATE);
		float gain = 1.0f;
		for (int side = 0; n < end && gain > 0; side ^= 1) {
			for (int i = 0; i < BLOCK; ++i, ++n) {
				float l, r;
				if (s_quit) gain = gain > 0.0008f ? gain - 0.0008f : 0;
				intro_sound_sample((float)n / RATE, &l, &r);
				block[side][i * 2] = (int16_t)(l * gain * 30000.0f);
				block[side][i * 2 + 1] = (int16_t)(r * gain * 30000.0f);
			}
			int32_t sent = system_call(FN_OUTPUT, port, (uintptr_t)block[side], 0, 0, 0, 0);
			if (sent < 0) {
				g_sndLog[3] = sent;
				break;
			}
			++g_sndLog[4];
		}
		system_call(FN_OUTPUT, port, 0, 0, 0, 0, 0); /* wait until the last block has been read */
		system_call(FN_CLOSE, port, 0, 0, 0, 0, 0);
	}
	__atomic_store_n(&s_live, 0, __ATOMIC_SEQ_CST);
	return 0;
}

/* False when it cannot be had: the caller then uses the game's own small sounds. */
bool intro_sound_start(int64_t zero)
{
	for (int i = FN_OPEN; i < FN_COUNT; ++i)
		if (!g_fnSound[i]) return false;
	if (s_live) return false;
	uint64_t attr = 0, thread = 0;
	s_quit = 0;
	s_zero = zero;
	if (system_call(FN_ATTR, (uintptr_t)&attr, 0, 0, 0, 0, 0) != 0) return false;
	system_call(FN_DETACHED, (uintptr_t)&attr, 1, 0, 0, 0, 0);
	s_live = 1;
	int32_t made = system_call(FN_THREAD, (uintptr_t)&thread, (uintptr_t)&attr, (uintptr_t)sound_thread, 0, (uintptr_t)"MaliceSound", 0);
	g_sndLog[0] = made;
	if (made) {
		s_live = 0;
		return false;
	}
	return true;
}
void intro_sound_stop(void)
{
	s_quit = 1;
}
bool intro_sound_busy(void)
{
	return s_live != 0;
}
#endif

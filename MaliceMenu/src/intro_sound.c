/* A plugin's sounds: a clip played by a thread of our own on a sound port of our own, both gone when it is over,
 * and the game's small sounds for a plugin that asks for one. */
#include "globals.h"
#include "offsets.h"

#define RATE 48000
#define BLOCK 256
#define CLIP_MOST 38400
static uint8_t s_data[CLIP_MOST];

static float soft(float v)
{
	float a = v < 0 ? -v : v;
	return a < 0.6f ? v : (v < 0 ? -1.0f : 1.0f) * (0.6f + 0.38f * (a - 0.6f) / (a - 0.6f + 0.38f));
}
static float between(float t, float from, float to)
{
	return t <= from ? 0 : t >= to ? 1.0f : (t - from) / (to - from);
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
/* A plugin's clip: 8000 Hz G.711 mu-law or 16000 Hz IMA ADPCM, both 8000 bytes a second. */
static uint32_t s_clip; /* its length */
static uint32_t s_block; /* ADPCM: bytes of one block, 0: mu-law */
static float s_loud;
/* Where it comes from, as the two ears get it: how loud, how dull (1: clear), how many samples later.  Set every frame, and the
 * sound goes there little by little, so that nothing clicks when somebody walks or you turn. */
typedef struct Ears {
	float loud[2], clear[2], late[2];
} Ears;
static volatile Ears s_ears;
static volatile bool s_placed;
static float clear_of(float hz) /* a filter of the first order */
{
	float x = hz * (6.2832f / RATE);
	return x / (1.0f + x);
}
static float root(float v)
{
	return __builtin_sqrtf(v > 0 ? v : 0);
}
static bool ears_to(const float* at, bool wall)
{
	uint32_t frame = *(uint32_t*)(uintptr_t)GAME_FRAME_BUFFER_INDEX;
	if (frame >= 2) return false;
	/* the camera: its right at 0x40, backwards at 0x60, its place at 0x70 */
	const float* m = (const float*)((uintptr_t)GAME_CAMERA_FRAME_BASE + frame * 0x730 + 0x40);
	float d[3] = {at[0] - m[12], at[1] - m[13], at[2] - m[14]};
	float far = root(d[0] * d[0] + d[1] * d[1] + d[2] * d[2]), by = far > 1.5f ? far : 1.5f;
	float side = (d[0] * m[0] + d[1] * m[1] + d[2] * m[2]) / by, behind = (d[0] * m[8] + d[1] * m[9] + d[2] * m[10]) / by;
	if (!(far < 100000.0f) || !(side >= -1.1f && side <= 1.1f) || !(behind >= -1.1f && behind <= 1.1f)) return false;
	float loud = 10.0f / (10.0f + (far > 4.0f ? far - 4.0f : 0)) * (1.0f - between(far, 70.0f, 110.0f));
	float hz = 9000.0f / (1.0f + far * 0.02f);
	if (behind > 0) hz *= 1.0f - 0.45f * behind, loud *= 1.0f - 0.15f * behind;
	if (wall) hz = hz < 1100.0f ? hz : 1100.0f, loud *= 0.6f;
	for (int ear = 0; ear < 2; ++ear) {
		float to = ear ? side : -side; /* 1: right at this ear */
		s_ears.loud[ear] = loud * root(1.0f + 0.85f * to);
		s_ears.clear[ear] = clear_of(to < 0 ? hz * (1.0f + 0.6f * to) : hz);
		s_ears.late[ear] = to < 0 ? -to * 31.0f : 0; /* 0.65 ms around the head */
	}
	return true;
}
static float clip_at(uint32_t i)
{
	if (i >= s_clip) return 0;
	uint32_t u = (uint8_t)~s_data[i];
	int32_t v = (int32_t)((((u & 15) << 3) + 132) << (u >> 4 & 7)) - 132;
	return (float)(u & 0x80 ? -v : v) / 32768.0f;
}
/* ADPCM: a block starts with a whole sample and its step, then half a byte for each one more */
static struct {
	uint32_t at, half;
	int32_t value, step;
} s_ima;
static uint32_t ima_samples(void)
{
	uint32_t rest = s_clip % s_block;
	return s_clip / s_block * ((s_block - 4) * 2 + 1) + (rest >= 4 ? (rest - 4) * 2 + 1 : 0);
}
static float ima_next(void)
{
	static const int16_t size[89] = {
	    7,    8,    9,    10,   11,   12,   13,   14,   16,   17,   19,   21,   23,    25,    28,    31,    34,    37,    41,    45,    50,    55,    60,
	    66,   73,   80,   88,   97,   107,  118,  130,  143,  157,  173,  190,  209,   230,   253,   279,   307,   337,   371,   408,   449,   494,   544,
	    598,  658,  724,  796,  876,  963,  1060, 1166, 1282, 1411, 1552, 1707, 1878,  2066,  2272,  2499,  2749,  3024,  3327,  3660,  4026,  4428,  4871,
	    5358, 5894, 6484, 7132, 7845, 8630, 9493, 10442, 11487, 12635, 13899, 15289, 16818, 18500, 20350, 22385, 24623, 27086, 29794, 32767};
	static const int8_t turn[8] = {-1, -1, -1, -1, 2, 4, 6, 8};
	const uint8_t* clip = s_data;
	if (!s_ima.half && s_ima.at % s_block == 0) {
		if (s_ima.at + 4 > s_clip) return 0;
		s_ima.value = (int16_t)(clip[s_ima.at] | clip[s_ima.at + 1] << 8);
		s_ima.step = clip[s_ima.at + 2] > 88 ? 88 : clip[s_ima.at + 2];
		s_ima.at += 4;
	} else {
		if (s_ima.at >= s_clip) return 0;
		int32_t code = clip[s_ima.at] >> (s_ima.half ? 4 : 0) & 15, by = size[s_ima.step], move = by >> 3;
		if (code & 4) move += by;
		if (code & 2) move += by >> 1;
		if (code & 1) move += by >> 2;
		s_ima.value += code & 8 ? -move : move;
		s_ima.value = s_ima.value > 32767 ? 32767 : s_ima.value < -32768 ? -32768 : s_ima.value;
		s_ima.step += turn[code & 7];
		s_ima.step = s_ima.step < 0 ? 0 : s_ima.step > 88 ? 88 : s_ima.step;
		s_ima.at += s_ima.half;
		s_ima.half ^= 1;
	}
	return (float)s_ima.value / 32768.0f;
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
		uint32_t clip = s_clip;
		uint32_t each = s_block ? 3 : 6; /* samples of the port for one of the clip */
		float from = 0, to = 0;
		uint32_t n = 0, end = (s_block ? ima_samples() : clip) * each;
		s_ima.at = s_ima.half = 0;
		if (s_block) to = ima_next();
		float gain = 1.0f;
		bool placed = s_placed;
		static float past[64]; /* the last samples, for the ear that hears it later */
		Ears now = s_ears;
		float dull[2] = {0, 0}, duller[2] = {0, 0}; /* the filter twice: a wall takes away what is high for good */
		for (int i = 0; i < 64; ++i) past[i] = 0;
		for (int side = 0; n < end && gain > 0; side ^= 1) {
			for (int i = 0; i < BLOCK; ++i, ++n) {
				float l, r;
				if (s_quit) gain = gain > 0.0008f ? gain - 0.0008f : 0;
				if (n % each == 0) from = s_block ? to : clip_at(n / 6), to = s_block ? ima_next() : clip_at(n / 6 + 1);
				l = r = (from + (to - from) * (float)(n % each) / (float)each) * s_loud;
				if (placed) {
					float out[2];
					past[n & 63] = l;
					for (int ear = 0; ear < 2; ++ear) {
						now.loud[ear] += (s_ears.loud[ear] - now.loud[ear]) * 0.0008f;
						now.clear[ear] += (s_ears.clear[ear] - now.clear[ear]) * 0.0008f;
						now.late[ear] += (s_ears.late[ear] - now.late[ear]) * 0.0008f;
						uint32_t back = (uint32_t)now.late[ear];
						float part = now.late[ear] - (float)back, x = past[(n - back) & 63] * (1.0f - part) + past[(n - back - 1) & 63] * part;
						dull[ear] += now.clear[ear] * (x - dull[ear]);
						duller[ear] += now.clear[ear] * (dull[ear] - duller[ear]);
						out[ear] = soft(duller[ear] * now.loud[ear]);
					}
					l = out[0];
					r = out[1];
				}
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

static bool sound_start(const uint8_t* clip, uint32_t bytes)
{
	for (int i = FN_OPEN; i < FN_COUNT; ++i)
		if (!g_fnSound[i]) return false;
	if (s_live) return false;
	for (uint32_t i = 0; i < bytes; ++i) s_data[i] = clip[i];
	s_clip = bytes;
	uint64_t attr = 0, thread = 0;
	s_quit = 0;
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
/* False when another one is playing.  block: 0 mu-law, else the block size of ADPCM. */
bool plugin_play(const uint8_t* clip, uint32_t bytes, uint32_t block, float loud, const float* at)
{
	if (!bytes || bytes > CLIP_MOST || (block && block < 8) || s_live) return false;
	s_block = block;
	s_loud = loud > 0 ? loud < 1 ? loud : 1 : 0;
	s_placed = at && ears_to(at, false);
	return sound_start(clip, bytes);
}
/* The one who speaks is here now.  False when it is over. */
bool plugin_hear(const float at[3], bool wall)
{
	if (!s_live || !s_clip) return false;
	ears_to(at, wall);
	return true;
}
/* Before the menu is unloaded the thread has to be gone. */
void intro_sound_stop(void)
{
	s_quit = 1;
}
bool intro_sound_busy(void)
{
	return s_live != 0;
}
#endif

/* Only into a free place: this is not the thread that may play one itself. */
static void cue(uint32_t hash)
{
	for (int i = 0; i < 4; ++i)
		if (!g_sndQueue[i]) {
			g_sndDue[i] = (uint32_t)g_frame + 1;
			g_sndQueue[i] = hash;
			return;
		}
}
void plugin_sound(uint32_t hash)
{
	cue(hash);
}

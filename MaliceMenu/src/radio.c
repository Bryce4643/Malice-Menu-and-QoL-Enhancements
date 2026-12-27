/* Malice Radio: your own songs in the car.  The loader's helper reads them from /data/malice/radio, turns them into
 * 48 kHz stereo and keeps a ring of about five seconds full, in the memory slot no menu is in.  A thread here plays it
 * on a sound port of its own; next, previous and the rest go to the helper through g_radio. */
#include "globals.h"
#include "natives.h"
#include "offsets.h"
#include "runtime.h"

#define PN(rva) (MALICE_GAME_BASE + UINT64_C(rva))
#define RATE 48000
#define BLOCK 512
enum { FN_INIT, FN_OPEN, FN_OUTPUT, FN_CLOSE, FN_THREAD, FN_ATTR, FN_DETACHED };
typedef int32_t (*SystemFn)(uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);

RadioMail g_radio;
int32_t g_rdOn, g_rdFoot, g_rdShuffle = 1, g_rdVolume = 70, g_rdReq;
int32_t g_rdSeen[4]; /* the game's own radio: station index, has one; ours: the port, blocks played */
char g_rdTitle[64] = "-", g_rdSongs[48] = "-";

static volatile int32_t s_radioLive;

static int32_t system_call(int i, uint64_t a, uint64_t b, uint64_t c, uint64_t d, uint64_t e, uint64_t f)
{
	return ((SystemFn)(uintptr_t)g_fnSound[i])(a, b, c, d, e, f);
}
/* The loader needs the ring's memory for a new menu, or this menu goes away. */
static bool must_end(void)
{
	return g_gone || *(volatile uint32_t*)&g_args->stop || *(volatile uint32_t*)&g_args->radio_stop;
}
static bool wanted(void)
{
	/* No script runs while the game is paused. */
	bool runs = (uint32_t)(g_frame - g_scriptFrame) < 60;
	return *(volatile int32_t*)&g_rdOn && runs && (g_spIn || g_rdFoot) && !g_ui_active && !intro_sound_busy();
}

static void* radio_thread(void* unused)
{
	(void)unused;
	static int16_t block[2][BLOCK * 2] __attribute__((aligned(64)));
	int32_t port = -1;
	float gain = 0;
	int side = 0;
	while (!must_end()) {
		uint32_t write = __atomic_load_n(&g_radio.write, __ATOMIC_ACQUIRE), read = g_radio.read, size = g_radio.size;
		const int16_t* ring = (const int16_t*)(uintptr_t)g_radio.ring;
		bool some = ring && size && (int32_t)(write - read) >= BLOCK, play = some && wanted();
		if (!play && (gain <= 0 || !some)) {
			gain = 0;
			if (port >= 0) {
				system_call(FN_OUTPUT, port, 0, 0, 0, 0, 0);
				system_call(FN_CLOSE, port, 0, 0, 0, 0, 0);
				port = -1;
			}
			g_args->usleep(30000);
			continue;
		}
		if (port < 0) {
			port = system_call(FN_OPEN, 0xff, 0, 0, BLOCK, RATE, 1);
			if (port < 0) {
				system_call(FN_INIT, 0, 0, 0, 0, 0, 0);
				port = system_call(FN_OPEN, 0xff, 0, 0, BLOCK, RATE, 1);
			}
			g_rdSeen[2] = port;
			if (port < 0) {
				for (int i = 0; i < 40 && !must_end(); ++i) g_args->usleep(50000);
				continue;
			}
		}
		float loud = (float)g_rdVolume * 0.01f;
		loud = play ? loud * loud : 0;
		for (int i = 0; i < BLOCK; ++i, ++read) {
			gain += loud > gain + 0.0002f ? 0.0002f : loud < gain - 0.0002f ? -0.0002f : loud - gain;
			const int16_t* p = ring + (size_t)(read & (size - 1)) * 2;
			block[side][i * 2] = (int16_t)((float)p[0] * gain);
			block[side][i * 2 + 1] = (int16_t)((float)p[1] * gain);
		}
		__atomic_store_n(&g_radio.read, read, __ATOMIC_RELEASE);
		if (system_call(FN_OUTPUT, port, (uintptr_t)block[side], 0, 0, 0, 0) < 0) {
			system_call(FN_CLOSE, port, 0, 0, 0, 0, 0);
			port = -1;
			g_args->usleep(200000);
		}
		side ^= 1;
		++g_rdSeen[3];
	}
	if (port >= 0) {
		system_call(FN_OUTPUT, port, 0, 0, 0, 0, 0);
		system_call(FN_CLOSE, port, 0, 0, 0, 0, 0);
	}
	__atomic_store_n(&s_radioLive, 0, __ATOMIC_SEQ_CST);
	return 0;
}

bool radio_busy(void)
{
	return s_radioLive != 0;
}

static void put_text(char* out, const char* text)
{
	while ((*out++ = *text++)) {}
}
static void number_text(char* out, int n, const char* after)
{
	char digit[12];
	int k = 0;
	do digit[k++] = (char)('0' + n % 10);
	while (n /= 10);
	while (k) *out++ = digit[--k];
	put_text(out, after);
}

/* Every script frame. */
void radio_tick(void)
{
	static int32_t songs = -2, state = -1;
	static uint32_t title;
	if (g_rdReq == 1) ++g_radio.next;
	if (g_rdReq == 2) ++g_radio.previous;
	g_rdReq = 0;
	g_radio.shuffle = g_rdShuffle;
	g_radio.want = g_rdOn;
	if (g_spIn && !(g_frame & 63)) {
		g_rdSeen[0] = (int32_t)nat0(PN(0x69f62b0));
		g_rdSeen[1] = (int32_t)nat0(PN(0x69f5a40));
	}
	if (songs != g_radio.songs || state != g_radio.state || title != g_radio.titles) {
		songs = g_radio.songs;
		state = g_radio.state;
		title = g_radio.titles;
		if (state != 1)
			put_text(g_rdSongs, "switch the radio on");
		else if (songs <= 0)
			put_text(g_rdSongs, "put music in /data/malice/radio");
		else
			number_text(g_rdSongs, songs, songs == 1 ? " song" : " songs");
		for (int i = 0; i < 63; ++i) g_rdTitle[i] = g_radio.title[i];
		if (!g_rdTitle[0] || state != 1) put_text(g_rdTitle, "-");
		++g_rev;
	}
	if (!g_rdOn || s_radioLive || must_end()) return;
	for (int i = FN_INIT; i <= FN_DETACHED; ++i)
		if (!g_fnSound[i]) return;
	static uint32_t retry;
	if ((int32_t)((uint32_t)g_frame - retry) < 0) return;
	retry = (uint32_t)g_frame + 300;
	uint64_t attr = 0, thread = 0;
	if (system_call(FN_ATTR, (uintptr_t)&attr, 0, 0, 0, 0, 0) != 0) return;
	system_call(FN_DETACHED, (uintptr_t)&attr, 1, 0, 0, 0, 0);
	s_radioLive = 1;
	if (system_call(FN_THREAD, (uintptr_t)&thread, (uintptr_t)&attr, (uintptr_t)radio_thread, 0, (uintptr_t)"MaliceRadio", 0)) s_radioLive = 0;
}

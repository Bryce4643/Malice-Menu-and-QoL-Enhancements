/* Songs for Malice Radio: MP3, FLAC, OGG Vorbis and WAV from a folder, resampled to 48 kHz stereo.
 * The decoders in third_party are dr_libs (David Reid) and stb_vorbis (Sean Barrett), both public domain. */
#include "radio.h"

#include <dirent.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include <sys/stat.h>
#include <time.h>

#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Weverything"
#define DR_MP3_IMPLEMENTATION
#include "../third_party/dr_mp3.h"
#define DR_FLAC_IMPLEMENTATION
#include "../third_party/dr_flac.h"
#define DR_WAV_IMPLEMENTATION
#include "../third_party/dr_wav.h"
#define STB_VORBIS_NO_PUSHDATA_API
#include "../third_party/stb_vorbis.c"
#undef L
#undef C
#undef R
#pragma clang diagnostic pop

#define MOST 2000
#define PIECE 1024
static char *s_name[MOST];
static int s_order[MOST], s_count;
static char s_folder[200];
static uint32_t s_seed = 0x4d414c49;
static int s_opened = -1;
#define HEARD 512
static uint32_t s_heard[HEARD]; /* names of the songs heard last, the newest first */
static int s_heards;
static char s_heard_file[200];

static enum { NONE, MP3, FLAC, WAV, OGG } s_kind;
static drmp3 s_mp3;
static drflac *s_flac;
static drwav s_wav;
static stb_vorbis *s_ogg;
static int s_channels;
static double s_step, s_at;
static float s_in[PIECE + 4][2]; /* four older frames, then what was read last */
static int s_have;               /* frames in s_in */
static bool s_over;
static float s_gain = 1;

static int kind_of(const char *name)
{
	const char *dot = strrchr(name, '.');
	if (!dot || name[0] == '.') return NONE;
	return !strcasecmp(dot, ".mp3") ? MP3 : !strcasecmp(dot, ".flac") ? FLAC : !strcasecmp(dot, ".wav") ? WAV : !strcasecmp(dot, ".ogg") ? OGG : NONE;
}
static int by_name(const void *a, const void *b)
{
	return strcasecmp(*(char *const *)a, *(char *const *)b);
}

#define LISTS 33
static char s_list[LISTS][64]; /* 0: everything, then one for each folder with songs */
static int s_lists, s_in_list[MOST], s_pick, s_picked;

static void folder_scan(const char *folder, const char *sub, int list)
{
	char path[600], name[600];
	snprintf(path, sizeof(path), "%s%s%s", folder, sub ? "/" : "", sub ? sub : "");
	DIR *d = opendir(path);
	if (!d) return;
	for (struct dirent *e; s_count < MOST && (e = readdir(d));) {
		if (!kind_of(e->d_name)) continue;
		snprintf(name, sizeof(name), "%s%s%s", sub ? sub : "", sub ? "/" : "", e->d_name);
		if ((s_name[s_count] = strdup(name))) s_in_list[s_count++] = list;
	}
	closedir(d);
}
static int folder_order(const void *a, const void *b)
{
	return strcasecmp(a, b);
}

int songs_scan(const char *folder)
{
	for (int i = 0; i < s_count; ++i) free(s_name[i]);
	s_count = 0;
	s_opened = -1;
	snprintf(s_folder, sizeof(s_folder), "%s", folder);
	snprintf(s_list[0], sizeof(s_list[0]), "All Music");
	folder_scan(folder, NULL, 0);
	static char sub[128][64];
	int subs = 0;
	DIR *d = opendir(folder);
	if (d) {
		for (struct dirent *e; subs < 128 && (e = readdir(d));)
			if (e->d_name[0] != '.' && !kind_of(e->d_name) && strlen(e->d_name) < sizeof(sub[0])) strcpy(sub[subs++], e->d_name);
		closedir(d);
	}
	qsort(sub, (size_t)subs, sizeof(sub[0]), folder_order);
	s_lists = 1;
	for (int i = 0; i < subs && s_lists < LISTS; ++i) {
		int before = s_count;
		folder_scan(folder, sub[i], s_lists);
		if (s_count > before) strcpy(s_list[s_lists++], sub[i]);
	}
	/* by name within each list; the list of a song goes along */
	for (int l = 0, from = 0; l < s_lists; ++l) {
		int to = from;
		while (to < s_count && s_in_list[to] == l) ++to;
		qsort(s_name + from, (size_t)(to - from), sizeof(s_name[0]), by_name);
		from = to;
	}
	if (s_pick >= s_lists) s_pick = 0;
	songs_order(false, false);
	return s_count;
}
int songs_count(void)
{
	return s_picked;
}
int songs_lists(void)
{
	return s_lists;
}
int songs_list(void)
{
	return s_pick;
}
const char *songs_list_name(int list)
{
	return list >= 0 && list < s_lists ? s_list[list] : "";
}
void songs_pick(int list)
{
	s_pick = list >= 0 && list < s_lists ? list : 0;
}
static uint32_t name_hash(const char *name)
{
	uint32_t h = 2166136261u;
	while (*name) h = (h ^ (unsigned char)*name++) * 16777619u;
	return h;
}
void songs_heard(const char *file)
{
	snprintf(s_heard_file, sizeof(s_heard_file), "%s", file);
	s_heards = 0;
	FILE *f = fopen(file, "rb");
	if (!f) return;
	s_heards = (int)fread(s_heard, sizeof(s_heard[0]), HEARD, f);
	fclose(f);
}
void song_heard(void)
{
	if (s_opened < 0 || s_opened >= s_count) return;
	uint32_t name = name_hash(s_name[s_opened]);
	int at = 0;
	while (at < s_heards && s_heard[at] != name) ++at;
	if (at == s_heards) {
		if (s_heards < HEARD)
			++s_heards;
		else
			--at;
	}
	memmove(s_heard + 1, s_heard, (size_t)at * sizeof(s_heard[0]));
	s_heard[0] = name;
	FILE *f = s_heard_file[0] ? fopen(s_heard_file, "wb") : NULL;
	if (!f) return;
	fwrite(s_heard, sizeof(s_heard[0]), (size_t)s_heards, f);
	fclose(f);
}
/* What was heard lately goes to the back, up to half of the playlist: every start of the game makes a new order, and by
 * chance alone the same songs would often be among the first again. */
static void heard_last(void)
{
	static uint32_t hash[MOST];
	static bool late[MOST];
	static int order[MOST];
	int most = s_picked / 2, found = 0, n = 0;
	for (int i = 0; i < s_picked; ++i) hash[i] = name_hash(s_name[s_order[i]]), late[i] = false;
	for (int h = 0; h < s_heards && found < most; ++h)
		for (int i = 0; i < s_picked; ++i)
			if (hash[i] == s_heard[h] && !late[i]) {
				late[i] = true;
				++found;
				break;
			}
	for (int pass = 0; pass < 2; ++pass)
		for (int i = 0; i < s_picked; ++i)
			if (late[i] == (pass == 1)) order[n++] = s_order[i];
	memcpy(s_order, order, (size_t)n * sizeof(order[0]));
}
/* A different number each time: from a fixed one every start of the game played the same order. */
static uint32_t new_seed(void)
{
	struct timespec t = {0}, u = {0};
	clock_gettime(CLOCK_REALTIME, &t);
	clock_gettime(CLOCK_MONOTONIC, &u);
	uint32_t x = s_seed * 1664525u + 1013904223u;
	x ^= (uint32_t)t.tv_sec * 2654435761u ^ (uint32_t)t.tv_nsec ^ (uint32_t)u.tv_nsec << 7;
	x = (x ^ x >> 16) * 0x85ebca6bu;
	x = (x ^ x >> 13) * 0xc2b2ae35u;
	return x ^ x >> 16;
}
void songs_order(bool shuffle, bool again)
{
	s_picked = 0;
	for (int i = 0; i < s_count; ++i)
		if (!s_pick || s_in_list[i] == s_pick) s_order[s_picked++] = i;
	if (!shuffle) return;
	uint32_t seed = again ? (s_seed = new_seed()) : s_seed;
	for (int i = s_picked - 1; i > 0; --i) {
		seed = seed * 1664525u + 1013904223u;
		int j = (int)((uint64_t)seed * (uint32_t)(i + 1) >> 32), t = s_order[i];
		s_order[i] = s_order[j];
		s_order[j] = t;
	}
	heard_last();
}

/* "07 - Some_Song.mp3" -> "Some Song", short enough for a row and without what the menu's text would take for a tag */
static void title_of(const char *name, char title[64])
{
	if (strrchr(name, '/')) name = strrchr(name, '/') + 1;
	int digits = 0;
	while (digits < 3 && name[digits] >= '0' && name[digits] <= '9') ++digits;
	const char *p = name + digits;
	while (*p == ' ') ++p;
	if (digits && (*p == '-' || *p == '.' || *p == '_') && kind_of(p + 1)) {
		++p;
		while (*p == ' ') ++p;
		name = p;
	}
	int n = (int)(strrchr(name, '.') - name);
	bool cut = n > 60;
	if (cut)
		for (n = 57; n > 0 && ((unsigned char)name[n] & 0xc0) == 0x80;) --n; /* not in the middle of a letter */
	for (int i = 0; i < n; ++i) {
		char c = name[i];
		title[i] = c == '_' || (unsigned char)c < 32 ? ' ' : c == '~' ? '-' : c == '&' ? '+' : c == '<' ? '(' : c == '>' ? ')' : c;
	}
	snprintf(title + n, (size_t)(64 - n), "%s", cut ? "..." : "");
}

void song_close(void)
{
	if (s_kind == MP3) drmp3_uninit(&s_mp3);
	if (s_kind == FLAC) drflac_close(s_flac);
	if (s_kind == WAV) drwav_uninit(&s_wav);
	if (s_kind == OGG) stb_vorbis_close(s_ogg);
	s_kind = NONE;
}

static bool song_start(int place, char title[64])
{
	song_close();
	if (place < 0 || place >= s_picked) return false;
	const char *name = s_name[s_order[place]];
	char path[600];
	snprintf(path, sizeof(path), "%s/%s", s_folder, name);
	int kind = kind_of(name), rate = 0;
	s_channels = 0;
	if (kind == MP3 && drmp3_init_file(&s_mp3, path, NULL)) s_channels = (int)s_mp3.channels, rate = (int)s_mp3.sampleRate;
	if (kind == FLAC && (s_flac = drflac_open_file(path, NULL))) s_channels = s_flac->channels, rate = (int)s_flac->sampleRate;
	if (kind == WAV && drwav_init_file(&s_wav, path, NULL)) s_channels = s_wav.channels, rate = (int)s_wav.sampleRate;
	if (kind == OGG && (s_ogg = stb_vorbis_open_filename(path, NULL, NULL))) s_channels = s_ogg->channels, rate = (int)s_ogg->sample_rate;
	if (!s_channels) return false;
	s_kind = kind;
	s_opened = s_order[place];
	if (s_channels > 8 || rate < 8000 || rate > 192000) {
		song_close();
		return false;
	}
	s_step = rate / 48000.0;
	memset(s_in, 0, sizeof(s_in));
	s_have = 4;
	s_at = 1;
	s_over = false;
	title_of(name, title);
	return true;
}

/* Keep the last four frames and read the next piece behind them. */
static void more(void)
{
	static float raw[PIECE * 8];
	memmove(s_in, s_in + s_have - 4, sizeof(s_in[0]) * 4);
	s_at -= s_have - 4;
	int n = 0;
	if (s_kind == MP3) n = (int)drmp3_read_pcm_frames_f32(&s_mp3, PIECE, raw);
	if (s_kind == FLAC) n = (int)drflac_read_pcm_frames_f32(s_flac, PIECE, raw);
	if (s_kind == WAV) n = (int)drwav_read_pcm_frames_f32(&s_wav, PIECE, raw);
	if (s_kind == OGG) n = stb_vorbis_get_samples_float_interleaved(s_ogg, s_channels, raw, PIECE * s_channels);
	if (n <= 0) {
		n = 0;
		s_over = true;
	}
	for (int i = 0; i < n; ++i) {
		s_in[4 + i][0] = raw[i * s_channels];
		s_in[4 + i][1] = raw[i * s_channels + (s_channels > 1)];
	}
	s_have = 4 + n;
}

int song_read(int16_t *out, int frames)
{
	if (s_kind == NONE) return 0;
	for (int done = 0; done < frames; ++done, s_at += s_step) {
		while ((int)s_at + 2 >= s_have) {
			if (s_over) return done;
			more();
		}
		int i = (int)s_at;
		float t = (float)(s_at - i);
		for (int c = 0; c < 2; ++c) { /* a curve through four neighbours */
			float a = s_in[i - 1][c], b = s_in[i][c], d = s_in[i + 1][c], e = s_in[i + 2][c];
			float v = b + 0.5f * t * (d - a + t * (2 * a - 5 * b + 4 * d - e + t * (3 * (b - d) + e - a)));
			v *= s_gain;
			if (s_gain > 1 && (v > 0.8f || v < -0.8f)) { /* made louder: round the peaks off instead of cutting them */
				float over = (v < 0 ? -v : v) - 0.8f;
				over = 0.8f + over / (1 + over * 5);
				v = v < 0 ? -over : over;
			}
			v *= 32000.0f;
			out[done * 2 + c] = (int16_t)(v > 32767 ? 32767 : v < -32768 ? -32768 : v);
		}
	}
	return frames;
}

/*
 * All songs equally loud: each is measured once as streaming services do it (ITU-R BS.1770: weighted like the ear,
 * quiet parts left out) and turned up or down to the same level.  What was measured is kept in a file.
 */
#define TARGET (-11.0f)
#define LONGEST (48000 * 60 * 12)
typedef struct { double x1, x2, y1, y2; } filter_state;
static double filter(filter_state *f, double x, double b0, double b1, double b2, double a1, double a2)
{
	double y = b0 * x + b1 * f->x1 + b2 * f->x2 - a1 * f->y1 - a2 * f->y2;
	f->x2 = f->x1, f->x1 = x, f->y2 = f->y1, f->y1 = y;
	return y;
}
/* The song that is open, from here to its end. */
static float song_measure(void)
{
	static int16_t pcm[4800 * 2];
	static float power[LONGEST / 4800]; /* of each tenth of a second */
	filter_state f[2][2] = {0};
	int parts = 0;
	while (parts < LONGEST / 4800 && song_read(pcm, 4800) == 4800) {
		double sum = 0;
		for (int i = 0; i < 4800; ++i)
			for (int c = 0; c < 2; ++c) {
				double v = filter(&f[c][0], pcm[i * 2 + c] / 32000.0, 1.53512485958697, -2.69169618940638, 1.19839281085285, -1.69065929318241, 0.73248077421585);
				v = filter(&f[c][1], v, 1, -2, 1, -1.99004745483398, 0.99007225036621);
				sum += v * v;
			}
		power[parts++] = (float)(sum / 4800);
	}
	double gate = pow(10, (-70 + 0.691) / 10), level = 0;
	for (int round = 0; round < 2; ++round) {
		double sum = 0;
		int n = 0;
		for (int i = 0; i + 4 <= parts; ++i) {
			double p = (power[i] + power[i + 1] + power[i + 2] + power[i + 3]) / 4;
			if (p > gate) sum += p, ++n;
		}
		if (!n) return TARGET; /* silence, or too short */
		level = sum / n;
		gate = level / 10;
	}
	return (float)(-0.691 + 10 * log10(level));
}

static struct { char *name; long size; float level; } s_known[MOST];
static int s_knowns;
static char s_file[200];
static bool s_even;
void songs_levels(const char *file)
{
	char line[700];
	snprintf(s_file, sizeof(s_file), "%s", file);
	for (; s_knowns > 0; free(s_known[--s_knowns].name)) {}
	FILE *f = fopen(file, "r");
	while (f && s_knowns < MOST && fgets(line, sizeof(line), f)) {
		int level, at = 0;
		long size;
		line[strcspn(line, "\r\n")] = 0;
		if (sscanf(line, "%d %ld %n", &level, &size, &at) < 2 || !at || !line[at]) continue;
		s_known[s_knowns].name = strdup(line + at);
		s_known[s_knowns].size = size;
		s_known[s_knowns++].level = (float)level / 100;
	}
	if (f) fclose(f);
}
void songs_even(bool on)
{
	s_even = on;
}

bool song_open(int place, char title[64])
{
	s_gain = 1;
	if (!song_start(place, title)) return false;
	if (!s_even) return true;
	char path[600];
	struct stat st = {0};
	const char *name = s_name[s_order[place]], *base = strrchr(name, '/') ? strrchr(name, '/') + 1 : name;
	snprintf(path, sizeof(path), "%s/%s", s_folder, name);
	stat(path, &st);
	int i = 0;
	while (i < s_knowns && (s_known[i].size != (long)st.st_size || strcmp(s_known[i].name, base))) ++i;
	if (i == s_knowns) {
		float level = song_measure();
		if (!song_start(place, title)) return false;
		if (s_knowns == MOST) free(s_known[i = --s_knowns].name);
		s_known[i].name = strdup(base);
		s_known[i].size = (long)st.st_size;
		s_known[i].level = level;
		++s_knowns;
		FILE *f = fopen(s_file, "a");
		if (f) {
			fprintf(f, "%d %ld %s\n", (int)(level * 100), (long)st.st_size, base);
			fclose(f);
		}
	}
	float up = TARGET - s_known[i].level;
	s_gain = powf(10, (up > 10 ? 10 : up < -15 ? -15 : up) / 20);
	return true;
}

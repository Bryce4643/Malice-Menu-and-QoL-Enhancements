/* Songs for Malice Radio: MP3, FLAC, OGG Vorbis and WAV from a folder, resampled to 48 kHz stereo.
 * The decoders in third_party are dr_libs (David Reid) and stb_vorbis (Sean Barrett), both public domain. */
#include "radio.h"

#include <dirent.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>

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

int songs_scan(const char *folder)
{
	for (int i = 0; i < s_count; ++i) free(s_name[i]);
	s_count = 0;
	snprintf(s_folder, sizeof(s_folder), "%s", folder);
	DIR *d = opendir(folder);
	if (!d) return 0;
	for (struct dirent *e; s_count < MOST && (e = readdir(d));)
		if (kind_of(e->d_name) && (s_name[s_count] = strdup(e->d_name))) ++s_count;
	closedir(d);
	qsort(s_name, (size_t)s_count, sizeof(s_name[0]), by_name);
	for (int i = 0; i < s_count; ++i) s_order[i] = i;
	return s_count;
}
int songs_count(void)
{
	return s_count;
}
void songs_order(bool shuffle, bool again)
{
	for (int i = 0; i < s_count; ++i) s_order[i] = i;
	if (!shuffle) return;
	uint32_t seed = again ? (s_seed = s_seed * 1664525u + 1013904223u) : s_seed;
	for (int i = s_count - 1; i > 0; --i) {
		seed = seed * 1664525u + 1013904223u;
		int j = (int)((uint64_t)seed * (uint32_t)(i + 1) >> 32), t = s_order[i];
		s_order[i] = s_order[j];
		s_order[j] = t;
	}
}

/* "07 - Some_Song.mp3" -> "Some Song", short enough for a row and without what the menu's text would take for a tag */
static void title_of(const char *name, char title[64])
{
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
	bool cut = n > 38;
	if (cut)
		for (n = 36; n > 0 && ((unsigned char)name[n] & 0xc0) == 0x80;) --n; /* not in the middle of a letter */
	for (int i = 0; i < n; ++i) {
		char c = name[i];
		title[i] = c == '_' || (unsigned char)c < 32 ? ' ' : c == '&' ? '+' : c == '<' ? '(' : c == '>' ? ')' : c;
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

bool song_open(int place, char title[64])
{
	song_close();
	if (place < 0 || place >= s_count) return false;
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
			v *= 32000.0f;
			out[done * 2 + c] = (int16_t)(v > 32767 ? 32767 : v < -32768 ? -32768 : v);
		}
	}
	return frames;
}

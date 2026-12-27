/* Songs from a folder, as 48 kHz 16 bit stereo. */
#pragma once
#include <stdbool.h>
#include <stdint.h>
int songs_scan(const char *folder);        /* how many there are */
void songs_order(bool shuffle, bool again); /* again: a new random order */
int songs_count(void);
bool song_open(int place, char title[64]); /* place in the order */
int song_read(int16_t *out, int frames);   /* less than asked: the song is over */
void song_close(void);

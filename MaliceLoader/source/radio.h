/* Songs from a folder, as 48 kHz 16 bit stereo.  Folders in it are playlists. */
#pragma once
#include <stdbool.h>
#include <stdint.h>
int songs_scan(const char *folder); /* how many there are in all */
int songs_lists(void);              /* playlists; number 0 is all music */
int songs_list(void);
const char *songs_list_name(int list);
void songs_pick(int list);                  /* songs_order comes next */
void songs_order(bool shuffle, bool again); /* again: a new random order */
int songs_count(void);                      /* of the playlist */
void songs_levels(const char *file);        /* where the songs' loudness is kept */
void songs_even(bool on);                   /* all songs equally loud, from the next one on */
void songs_heard(const char *file);         /* where the songs heard lately are kept, for the shuffle */
void song_heard(void);                      /* the one opened last was really listened to */
bool song_open(int place, char title[64]);  /* place in the order */
int song_read(int16_t *out, int frames);    /* less than asked: the song is over */
void song_close(void);

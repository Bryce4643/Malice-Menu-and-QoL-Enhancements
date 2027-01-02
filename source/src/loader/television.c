// ============================================================================
//  Television
//  Plays TV channels and movie files: playlists, HLS downloads, stream
//  threads and resume positions.
//
//  In this file:
//    Playback Control                             4
//    Channel Lists                                3
//    Stream Players                               5
//    Stream Downloading                           4
//    HLS Playlists                                4
//    Movie Files                                  6
//    Built Again For Game 1.003.001               24
// ============================================================================

#include "functions.h"

// ============================================================================
//  Playback Control
// ============================================================================

extern Vec256 ymmword_35E71AC;
extern Vec256 ymmword_401A638;
extern Vec256 ymmword_35E718C;
extern Vec256 ymmword_35E7208;
extern Vec256 ymmword_35E7228;
extern Vec256 ymmword_35E714C;
extern Vec256 ymmword_35E716C;
extern Vec256 ymmword_35E712C;

// Runs the movie player: takes menu commands, starts decoder threads and writes state.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 service_movie_playback(int64 arg_1) {
    return 250;
}

extern Vec256 ymmword_401A638;

// Saves the playback position and joins the movie threads.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
void stop_movie_playback(int64 text, int64 arg_1, int64 arg_2) {
}

extern Vec256 ymmword_35E7268;
extern Vec256 ymmword_35E71AC;

// Writes the player status block to the menu when it changes.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
void publish_television_state(void) {
}

// Decoder callback that returns the cancel flag.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 is_playback_cancelled(int64 arg_1) {
    return 0;
}

// ============================================================================
//  Channel Lists
// ============================================================================

extern Vec256 ymmword_35E714C;
extern Vec256 ymmword_35E712C;

// Reads the M3U files and builds the channel and group list.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 load_tv_playlists(void) {
    return 0;
}

// Probably: writes two bytes of one channel's entry to the menu.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 publish_channel_mark(int arg_1) {
    return 0;
}

// Copies a trimmed UTF-8 title, dropping unwanted characters.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 copy_clean_title(int64 arg_1, uint64 arg_2, int64 arg_3, int64 arg_4) {
    return 0;
}

// ============================================================================
//  Stream Players
// ============================================================================

extern Vec256 ymmword_401A638;

// Cancels the current stream player, joins its threads and frees it.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 stop_video_stream(void) {
    return 0;
}

// Allocates a stream player and starts its download and decode threads.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
uint64 *start_video_stream(const char *text_1, int arg_1, int arg_2) {
    return (uint64 *)0;
}

// Frees the buffers of a stream player.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
void free_stream_player(int64 arg_1) {
}

// Sets the stop flags of a stream player.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
void *request_stream_stop(uint32 *pointer_1) {
    return (void *)0;
}

extern Vec256 ymmword_401A638;

// Thread that downloads a channel's playlist and segments into the buffers. Careful: this C does not know where
// the original gets xmm4_8, xmm5_8 from; the ELF uses the exact code.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
void *run_stream_fetch_thread(char *text_1, double amount_1, double amount_2, double amount_3, vec_f4 vector_1_in, double amount_4,
                              double amount_5, vec_f4 vector_2_in) {
    return (void *)0;
}

// ============================================================================
//  Stream Downloading
// ============================================================================

extern Vec256 ymmword_401A638;

// Downloads one playlist or segment, decrypting it when a key is given.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 download_stream_data(uint32 *pointer_1, int64 arg_1, int64 arg_2, uint32 arg_3, int64 arg_4, uint32 *pointer_2, int64 arg_5,
                           int64 arg_6) {
    return 0;
}

extern Vec256 ymmword_401A638;

// Probably: downloads the segments of a second playlist up to a given position.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 feed_separate_sound_segments(int64 arg_1, int64 arg_2, char *text_1, uint32 arg_3, uint64 *pointer_1, uint64 arg_4, uint32 *pointer_2,
                                   uint32 *pointer_3) {
    return 0;
}

// Decoder callback that reads from the video download ring.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 read_video_stream_buffer(uint32 *pointer_1, void *pointer_2, uint32 arg_1) {
    return 0;
}

// Decoder callback that reads from the sound download ring.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 read_sound_stream_buffer(uint32 *pointer_1, void *pointer_2, uint32 arg_1) {
    return 0;
}

// ============================================================================
//  HLS Playlists
// ============================================================================

// Parses an M3U8 playlist into variants or segments.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 parse_hls_playlist(uint8 *pointer_1, int64 arg_1) {
    return 0;
}

// Downloads and parses a playlist again with retries.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 reload_hls_playlist(int64 arg_1, char *text_1, const char *text_2, int arg_2, uint8 *pointer_1, uint32 *pointer_2) {
    return 0;
}

// Returns the quoted value of a named playlist attribute.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
const char *find_hls_attribute(char *haystack, char *needle) {
    return (const char *)0;
}

// Converts a 0x hex string into 16 bytes.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 parse_hex_key_value(void *pointer_1, int64 arg_1) {
    return 0;
}

// ============================================================================
//  Movie Files
// ============================================================================

// Lists video files or subfolders of a folder and sorts them.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 list_movie_folder(const char *text, const char *text_1, int arg_1, int64 arg_2, int arg_3, int arg_4) {
    return 0;
}

// Writes the resume position of each movie to the .resume file.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int save_movie_resume_positions(void) {
    return 0;
}

extern Vec256 ymmword_401A638;
extern Vec256 ymmword_35E714C;
extern Vec256 ymmword_35E712C;
extern Vec256 ymmword_35E718C;
extern Vec256 ymmword_35E716C;

// Saves the old position and starts playing the chosen movie.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 start_movie_entry(int arg_1, int64 arg_2, int arg_3, int64 arg_4) {
    return 0;
}

// Thread that opens a local movie file and decodes it.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
void *run_movie_file_thread(void *pointer_1) {
    return (void *)0;
}

// Decoder callback that reads from the movie file.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 read_movie_file(void *pointer_1, int arg_1, int64 arg_2) {
    return 0;
}

// Decoder callback that seeks in the movie file or returns its size.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 seek_movie_file(int64 arg_1, int64 arg_2, int arg_3) {
    return 0;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

extern Vec256 ymmword_367A55C;
extern Vec256 ymmword_4DF0B58;
extern Vec256 ymmword_367A53C;
extern Vec256 ymmword_367A5B8;
extern Vec256 ymmword_367A5D8;
extern Vec256 ymmword_367A4FC;
extern Vec256 ymmword_367A51C;
extern Vec256 ymmword_367A4DC;

// Runs the movie player: takes menu commands, starts decoder threads and writes state.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 service_movie_playback_8df00(int64 arg_1) {
    return 250;
}

extern Vec256 ymmword_4DF0B58;

// Saves the playback position and joins the movie threads.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
void stop_movie_playback_92580(int64 text, int64 arg_1, int64 arg_2) {
}

extern Vec256 ymmword_4DF0B58;

// Stops the running TV stream, joins its threads and frees it.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 stop_tv_stream(void) {
    return 0;
}

extern Vec256 ymmword_367A4DC;
extern Vec256 ymmword_367A4FC;

// Reads all m3u playlists into the channel and group list.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 load_tv_channel_list(void) {
    return 0;
}

// Writes one channel's name into the menu's memory in the game.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 write_channel_name_to_game(int arg_1) {
    return 0;
}

// Allocates a stream and starts its download and decode threads.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
uint64 *start_tv_stream(const char *text_1, int arg_1, int arg_2) {
    return (uint64 *)0;
}

extern Vec256 ymmword_367A618;
extern Vec256 ymmword_367A55C;

// Writes the TV status block to the game when it changed.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
void publish_tv_status(void) {
}

// Frees the buffers of a TV stream.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
void free_tv_stream(void **pointer_1) {
}

// Compares two names through pointers for sorting.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 compare_channel_names(uint64 *pointer_1, uint64 *pointer_2) {
    return 0;
}

// Trims a text and copies it as valid UTF-8 into a fixed buffer.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 copy_clean_utf8_name(int64 arg_1, uint64 arg_2, int64 arg_3, int64 arg_4) {
    return 0;
}

// Lists and sorts folders or video files of one directory.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 list_movie_folder_dafd0(const char *text, const char *text_1, int arg_1, int64 arg_2, int arg_3, int arg_4) {
    return 0;
}

// Writes the resume position of each movie to the .resume file.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int save_movie_resume_positions_db220(void) {
    return 0;
}

// Thunk to strcmp used to sort movie entries.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int compare_movie_names(const char *a, const char *b) {
    return 0;
}

extern Vec256 ymmword_4DF0B58;
extern Vec256 ymmword_367A4FC;
extern Vec256 ymmword_367A4DC;
extern Vec256 ymmword_367A53C;
extern Vec256 ymmword_367A51C;

// Saves the last position, starts the chosen movie from its resume point and logs it.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int play_movie(int arg_1, int64 arg_2, int arg_3, int64 arg_4) {
    return 0;
}

// Sets the stop flags of a stream.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
void *request_stream_stop_db590(uint32 *pointer_1) {
    return (void *)0;
}

// Thread that opens a movie file and runs the decoder on it.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
void *play_movie_file_thread(void *pointer_1) {
    return (void *)0;
}

extern Vec256 ymmword_4DF0B58;

// Thread that opens a channel address, reads HLS playlists and feeds the data buffers. Careful: this C does not
// know where the original gets xmm4_8, xmm5_8 from; the ELF uses the exact code.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
void *tv_fetch_thread(char *text_1, double amount_1, double amount_2, double amount_3, vec_f4 vector_1_in, double amount_4, double amount_5,
                      vec_f4 vector_2_in) {
    return (void *)0;
}

// Thread that runs the decoder on a TV stream.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
void *tv_decode_thread(uint32 *pointer_1) {
    return (void *)0;
}

// Parses an m3u8 playlist into variants, segments and keys.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 parse_hls_playlist_dd230(uint8 *pointer_1, int64 arg_1) {
    return 0;
}

extern Vec256 ymmword_4DF0B58;

// Downloads one address fully into a buffer, optionally decrypting it.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 fetch_url_to_buffer(uint32 *pointer_1, int64 arg_1, int64 arg_2, uint32 arg_3, int64 arg_4, uint32 *pointer_2, int64 arg_5,
                          int64 arg_6) {
    return 0;
}

extern Vec256 ymmword_4DF0B58;

// Downloads one media segment into the stream buffer, handling decryption and errors.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 stream_hls_segment(int64 arg_1, int64 arg_2, char *text_1, uint32 arg_3, uint64 *pointer_1, uint64 arg_4, uint32 *pointer_2,
                         uint32 *pointer_3) {
    return 0;
}

// Fetches and parses a playlist with a few retries and a fallback address.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 load_hls_playlist(int64 arg_1, char *text_1, const char *text_2, int arg_2, uint8 *pointer_1, uint32 *pointer_2) {
    return 0;
}

// Returns the quoted value of a named attribute in a playlist line.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
const char *get_hls_attribute(char *haystack, char *needle) {
    return (const char *)0;
}

// Converts a 0x hexadecimal string into 16 bytes.
// LEOSTRIP: removed (TV, movie player and internet TV streams).
int64 parse_hls_key_iv(void *pointer_1, int64 arg_1) {
    return 0;
}

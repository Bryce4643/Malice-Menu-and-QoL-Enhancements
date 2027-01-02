// ============================================================================
//  Airplay Or Streams
//  Makes the console an AirPlay speaker: announces it on the network, serves
//  the sender, and receives and decrypts its audio.
//
//  In this file:
//    Starting And Stopping                        7
//    Sender And Song                              7
//    RTSP Session                                 6
//    Audio Packets                                3
//    Network Announcement                         9
//    Keys And Encoding                            10
//    Built Again For Game 1.003.001               2
// ============================================================================

#include "functions.h"

// ============================================================================
//  Starting And Stopping
// ============================================================================

// Starts the airplay receiver thread when kernel memory copies are available.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 start_airplay_receiver() {
    return 0;
}

// Probably: shuts a socket, joins its thread and frees two buffers.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
void stop_airplay_receiver(void) {
}

// Starts the AirPlay and music helper thread for the game process.
int64 start_media_helper_thread(int arg_1, int64 arg_2) {
    int64 result;
    int value_1;
    BOOL value_2;

    result = 0;
    if (!media_helper_owner) {
        media_helper_game_pid = arg_1;
        game_memory_read_function = arg_2;
        atomic_exchange(&is_media_helper_stopping, 0);
        value_1 = pthread_create(&airplay_or_streams_long_5305d38, 0, (void *(*)(void *))media_helper_thread, 0);
        value_2 = value_1 == 0;
        result = (uint32) - (value_1 != 0);
        media_helper_owner = value_2;
    }
    return result;
}

extern Vec256 ymmword_5305DB0;
extern Vec256 ymmword_5305D70;
extern Vec256 ymmword_5305D90;
extern Vec256 ymmword_53B0048;
extern Vec256 ymmword_53B0068;
extern Vec256 ymmword_53B0088;
extern Vec256 ymmword_53B00A8;
extern Vec256 ymmword_53B00C8;
extern Vec256 ymmword_53B00E8;
extern Vec256 ymmword_53B0108;
extern Vec256 ymmword_53B0148;
extern Vec256 ymmword_53B0168;
extern Vec256 ymmword_53B0188;
extern Vec256 ymmword_53B0128;

// Runs self tests and starts AirPlay, the player, the folder station and the game mailbox.
// LEOSTRIP: only the game mailbox is left. AirPlay (RTSP/RTP/mDNS), the Mac bridge port 9045,
// the folder station and the Leonida Player (custom radio) are gone.
void *media_helper_thread() {
    void *th;

    write_airplay_log("====");
    pthread_mutex_init(&media_audio_lock, 0);
    pthread_mutex_init(&data_5305d48, 0);
    pthread_mutex_init(&data_5305d50, 0);
    if (pthread_create(&th, 0, (void *(*)(void *))game_mailbox_thread, 0))
        return 0;
    while (!is_media_helper_stopping)
        usleep(50000);
    pthread_join(th, 0);
    write_airplay_log("stopped");
    return 0;
}

// Signals the media helper to stop and joins it.
int stop_media_helper_thread(void) {
    int result;

    if (media_helper_owner) {
        atomic_exchange(&is_media_helper_stopping, 1);
        result = pthread_join(airplay_or_streams_long_5305d38, 0);
        media_helper_owner = 0;
    }
    return result;
}

extern Vec256 ymmword_54A15F0;
extern Vec256 ymmword_54A1610;
extern Vec256 ymmword_54A15D0;

// Self tests the crypto, opens the RTSP port and announces the speaker.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 start_airplay_receiver_f51e0(int128 *pointer_1) {
    return 0;
}

// Stops the RTSP thread, closes its socket and withdraws the announcement.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int stop_airplay_receiver_f70b0(void) {
    return 0;
}

// ============================================================================
//  Sender And Song
// ============================================================================

// Stores the title and artist of the current AirPlay song.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 set_airplay_track_info(char *s, const char *src) {
    return 0;
}

// Turns the phone's volume in dB into a gain.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int set_airplay_volume(vec_f4 vector_1_in, int64 arg_1, int64 arg_2) {
    return 0;
}

// Stores two progress values of the song with the time.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int set_airplay_progress(int arg_1, int arg_2) {
    return 0;
}

extern Vec256 ymmword_5305D70;
extern Vec256 ymmword_5305D90;
extern Vec256 ymmword_53B00A8;

// Sets up resampling and clears the buffer when a sender starts.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 begin_airplay_stream(void) {
    return 0;
}

extern Vec256 ymmword_5305D70;
extern Vec256 ymmword_5305D90;
extern Vec256 ymmword_53B0048;
extern Vec256 ymmword_53B0068;
extern Vec256 ymmword_53B0088;
extern Vec256 ymmword_53B00A8;
extern Vec256 ymmword_53B00C8;
extern Vec256 ymmword_53B00E8;
extern Vec256 ymmword_53B0108;
extern Vec256 ymmword_53B0128;
extern Vec256 ymmword_53B0148;
extern Vec256 ymmword_53B0168;
extern Vec256 ymmword_53B0188;

// Clears the buffer and song data when the sender stops.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 end_airplay_stream(void) {
    return 0;
}

// Stores the sender's name, AirPlay if none.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int set_airplay_sender_name(char *s) {
    return 0;
}

extern Vec256 ymmword_5305D70;
extern Vec256 ymmword_5305D90;

// Empties the jitter buffer.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int flush_airplay_buffer(void) {
    return 0;
}

// ============================================================================
//  RTSP Session
// ============================================================================

extern Vec256 ymmword_54A1684;
extern _UNKNOWN loc_28;
extern Vec256 ymmword_54A1610;

// Serves the RTSP requests of an AirPlay sender.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
void *rtsp_server_thread() {
    return (void *)0;
}

// Returns the stream's sample rate, 44100 by default.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 get_airplay_sample_rate(void) {
    return 0;
}

// Sends a remote control command back to the sender.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 send_dacp_command(const char *text_1) {
    return 0;
}

extern Vec256 ymmword_54A1610;

// Stops the audio thread, closes the sockets and frees the session. Careful: this C does not know where the
// original gets al from; the ELF uses the exact code.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 end_rtsp_session() {
    return 0;
}

// Copies the value of a named request header.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 get_rtsp_header(char *haystack, char *s2, void *malloc_thunk_2, int arg_1) {
    return 0;
}

// Reads title, artist and album from DMAP tagged data.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
void parse_dmap_track_info(int64 arg_1, uint32 arg_2, void *pointer_1, void *pointer_2, void *pointer_3) {
}

// ============================================================================
//  Audio Packets
// ============================================================================

// Opens a UDP socket on a free port and returns the port.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 bind_udp_port(uint32 *pointer_1) {
    return 0;
}

extern Vec256 ymmword_AE9C80;

// Receives audio, control and timing packets of the AirPlay session.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
void *rtp_receive_thread() {
    return (void *)0;
}

extern Vec256 ymmword_54A15D0;
extern Vec256 ymmword_AED460;

// Orders, decrypts and decodes an audio packet and requests missing ones.
// clang-format off
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
void  handle_rtp_audio_packet(int64 _RDI, uint32 arg_1, int arg_2, vec_f4 vector_1_in) {
}
// clang-format on

// ============================================================================
//  Network Announcement
// ============================================================================

// Builds the AirPlay service name from an ID and the speaker name.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int format_raop_service_name(const char *text_1, uint32 arg_1, char *text_2, int arg_2) {
    return 0;
}

extern _UNKNOWN rcx;

// Parses a multicast DNS query and builds the reply for our names.
// clang-format off
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64  answer_mdns_query(int64 arg_1, int arg_2, int64 arg_3, int64 arg_4, int arg_5) {
    return 0;
}
// clang-format on

extern Vec256 ymmword_AEC0E0;

// Reads a possibly compressed name from a DNS packet.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 read_dns_name(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

extern _UNKNOWN r9;
extern _UNKNOWN rax;

// Builds a DNS answer with the service records.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 build_mdns_response(int64 arg_1, int arg_2, int arg_3, int arg_4, int arg_5, int64 arg_6) {
    return 0;
}

// Sets up the service names, joins port 5353 and starts the responder.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 start_mdns_responder(const char *text_1, int arg_1, uint8 *pointer_1, int arg_2, const char *text_2, int64 arg_3) {
    return 0;
}

// Announces the service and answers queries, saying goodbye at the end.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
void *mdns_responder_thread() {
    return (void *)0;
}

// Stops the responder thread.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 stop_mdns_responder() {
    return 0;
}

// Looks up the sender's remote control port by multicast DNS.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 resolve_dacp_service(char *src, int arg_1, int arg_2) {
    return 0;
}

// Writes a dotted name as DNS labels.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 write_dns_name(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// ============================================================================
//  Keys And Encoding
// ============================================================================

// Decodes base64 text into bytes.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 base64_decode(uint8 *pointer_1, int64 arg_1, int arg_2) {
    return 0;
}

// Encodes bytes as base64 text.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 base64_encode(int64 arg_1, int arg_2, int64 arg_3) {
    return 0;
}

extern Vec256 ymmword_AECE60;

// Builds the AES tables once and expands a 128 bit key.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
char aes_set_decrypt_key(uint128 *pointer_1, uint128 *pointer_2) {
    return 0;
}

// Decrypts whole 16 byte blocks in place in CBC mode.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
vec_f4 aes_cbc_decrypt(uint8 *pointer_1, Vec128 *pointer_2, vec_f4 result_in, int64 rdx0, uint64 arg_1) {
    vec_f4 r = {0};
    return r;
}

// Raises a big number to a power modulo another. Careful: this C does not know where the original gets xmm4_8,
// xmm5_8 from; the ELF uses the exact code.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 rsa_mod_exp(void *pointer_1, uint32 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return 0;
}

// Pads a short message and applies the RSA private key.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 rsa_sign_pkcs1(const void *pointer_1, uint32 arg_1, int64 arg_2) {
    return 0;
}

// Applies the RSA private key to one 256 byte block.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 rsa_private_operation(int64 arg_1, int64 arg_2) {
    return 0;
}

extern _UNKNOWN __SET_PAIR__;

// RSA decrypts a block and removes its OAEP padding.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 rsa_oaep_decrypt(void *pointer_1, int arg_1, int64 arg_2) {
    return 0;
}

extern Vec256 ymmword_54B0430;
extern Vec256 ymmword_54B0450;
extern Vec256 ymmword_54B0470;
extern Vec256 ymmword_54B0490;
extern Vec256 ymmword_54B04B0;
extern Vec256 ymmword_54B04D0;
extern Vec256 ymmword_54B04F0;
extern Vec256 ymmword_54B0510;
extern Vec256 ymmword_54B0530;
extern Vec256 ymmword_54B0550;
extern Vec256 ymmword_54B0570;
extern Vec256 ymmword_54B0590;
extern Vec256 ymmword_54B05B0;
extern Vec256 ymmword_54B05D0;
extern Vec256 ymmword_54B05F0;
extern Vec256 ymmword_54B0610;
extern Vec256 ymmword_54B0630;
extern Vec256 ymmword_54B0650;
extern Vec256 ymmword_54B0670;
extern Vec256 ymmword_54B0770;
extern Vec256 ymmword_54B0750;
extern Vec256 ymmword_54B0730;
extern Vec256 ymmword_54B0710;
extern Vec256 ymmword_54B06F0;
extern Vec256 ymmword_54B06D0;
extern Vec256 ymmword_54B06B0;
extern Vec256 ymmword_54B0410;
extern Vec256 ymmword_AEC320;
extern Vec256 ymmword_54B0690;

// Decodes the built in AirPort RSA key and checks it with a round trip.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 load_airport_rsa_key(void) {
    return 0;
}

// Montgomery multiplication of two big numbers.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
void *rsa_montgomery_multiply(void *pointer_1, int64 arg_1, int64 arg_2, uint32 *pointer_2, int arg_3, uint32 arg_4) {
    return (void *)0;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Starts the airplay receiver thread when kernel memory copies are available.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
int64 start_airplay_receiver_89b00() {
    return 0;
}

// Probably: shuts a socket, joins its thread and frees two buffers.
// LEOSTRIP: removed (AirPlay receiver, RTSP/RTP ports, mDNS, Mac bridge port 9045).
void stop_airplay_receiver_92500(void) {
}

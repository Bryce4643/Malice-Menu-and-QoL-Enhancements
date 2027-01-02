// ============================================================================
//  Login
//  Discord login with QR code and the download of profile pictures.
//
//  In this file:
//    Login                                        4
//    Avatars                                      5
//    Built Again For Game 1.003.001               5
// ============================================================================

#include "functions.h"

// ============================================================================
//  Login
// ============================================================================

// Forgets the saved login and shows a status message.
// LEOSTRIP: removed (Discord sign-in and avatar downloads).
int64 reset_discord_login(const char *text) {
    return 0;
}

extern Vec256 ymmword_411E674;
extern Vec256 ymmword_411E694;

// Turns the login code into a QR code for the menu. Careful: this C does not know where the original gets xmm0
// from; the ELF uses the exact code.
// LEOSTRIP: removed (Discord sign-in and avatar downloads).
uint32 build_login_qr_code(int arg_1) {
    return 0;
}

// Writes the login file or removes it.
// LEOSTRIP: removed (Discord sign-in and avatar downloads).
int save_login_file(int arg_1) {
    return 0;
}

// Builds a numbered account request and sends it to the server.
// LEOSTRIP: removed (Discord sign-in and avatar downloads).
int64 send_account_request(int64 arg_1, int64 arg_2) {
    return 0;
}

// ============================================================================
//  Avatars
// ============================================================================

// Starts the thread that downloads the account avatar.
// LEOSTRIP: removed (Discord sign-in and avatar downloads).
void start_avatar_thread(void) {
}

// Builds the Discord avatar address and starts the download if it changed.
// LEOSTRIP: removed (Discord sign-in and avatar downloads).
uint8 request_account_avatar(void) {
    return 0;
}

// Thread that downloads players' avatar pictures and stores them.
// LEOSTRIP: removed (Discord sign-in and avatar downloads).
void *download_avatars_thread() {
    return (void *)0;
}

// Crops and scales a downloaded picture into the player's avatar slot.
// LEOSTRIP: removed (Discord sign-in and avatar downloads).
int store_player_avatar(char *text_1, int64 decode_picture_file_2, int arg_1, int arg_2, void *malloc_thunk_2) {
    return 0;
}

// Thread that downloads and decodes the account avatar picture.
// LEOSTRIP: removed (Discord sign-in and avatar downloads).
void *load_account_avatar_thread(void *pointer_1) {
    return (void *)0;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Forgets the saved login and shows a status message.
// LEOSTRIP: removed (Discord sign-in and avatar downloads).
int64 reset_discord_login_c0a10(const char *text) {
    return 0;
}

// Starts the thread that downloads the account avatar.
// LEOSTRIP: removed (Discord sign-in and avatar downloads).
void start_avatar_thread_c0f20(void) {
}

extern Vec256 ymmword_4EF4B94;
extern Vec256 ymmword_4EF4BB4;

// Turns the login code into a QR code for the menu. Careful: this C does not know where the original gets xmm0
// from; the ELF uses the exact code.
// LEOSTRIP: removed (Discord sign-in and avatar downloads).
uint32 build_login_qr_code_cd780(int arg_1) {
    return 0;
}

// Builds the Discord avatar address and starts the download if it changed.
// LEOSTRIP: removed (Discord sign-in and avatar downloads).
uint8 request_account_avatar_cdb80(void) {
    return 0;
}

// Writes the login file or removes it.
// LEOSTRIP: removed (Discord sign-in and avatar downloads).
int save_login_file_cdd00(int arg_1) {
    return 0;
}

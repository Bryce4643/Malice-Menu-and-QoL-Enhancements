// ============================================================================
//  Web Browser
//  The web browser of the menu: fetches pages and receives pictures from a
//  web render server.
//
//  In this file:
//    Web View Mailbox                             2
//    Loading Pages                                5
//    Render Server                                5
//    Built Again For Game 1.003.001               11
// ============================================================================

#include "functions.h"

// ============================================================================
//  Web View Mailbox
// ============================================================================

// Serves the menu's web view mailbox and writes page frames to its framebuffer block.
// LEOSTRIP: removed (phone web browser and remote web render).
int64 service_web_browser(int64 arg_1) {
    return 0;
}

// Probably: writes result values of a web request back to the menu.
// LEOSTRIP: removed (phone web browser and remote web render).
int64 publish_web_result(int64 arg_1, int arg_2, uint32 arg_3, uint32 arg_4) {
    return 0;
}

// ============================================================================
//  Loading Pages
// ============================================================================

extern Vec256 ymmword_401A638;

// Cancels and joins the web fetch thread.
// LEOSTRIP: removed (phone web browser and remote web render).
void stop_web_fetch_thread(void) {
}

// Starts the thread that loads a web page.
// LEOSTRIP: removed (phone web browser and remote web render).
int64 start_web_fetch_thread(void) {
    return 0;
}

// Loads the requested page or runs probe addresses and logs the results.
// LEOSTRIP: removed (phone web browser and remote web render).
void *web_fetch_thread() {
    return (void *)0;
}

extern Vec256 ymmword_4075510;
extern Vec256 ymmword_4075530;
extern Vec256 ymmword_4075550;
extern Vec256 ymmword_4075570;
extern Vec256 ymmword_4075590;
extern Vec256 ymmword_40755B0;
extern Vec256 ymmword_40754B0;

// Turns an address or search into a fetched, laid out page for the menu.
// LEOSTRIP: removed (phone web browser and remote web render).
int64 load_web_page(int64 arg_1, uint32 arg_2, uint32 arg_3) {
    return 0;
}

// Turns a link into an absolute URL, unwrapping search result redirects.
// LEOSTRIP: removed (phone web browser and remote web render).
int64 resolve_link_url(char *s, int64 arg_1, char *text_1) {
    return 0;
}

// ============================================================================
//  Render Server
// ============================================================================

// Writes the web renderer status block to the menu.
// LEOSTRIP: removed (phone web browser and remote web render).
int64 publish_web_render_status(void) {
    return 0;
}

extern Vec256 ymmword_AEB480;
extern Vec256 ymmword_AEA4E0;

// Thread that connects to a remote web render server and receives its frames.
// LEOSTRIP: removed (phone web browser and remote web render).
void *run_web_render_thread() {
    return (void *)0;
}

// Sends a typed, length prefixed message to the render server.
// LEOSTRIP: removed (phone web browser and remote web render).
int64 send_web_render_message(void *pointer_1, uint32 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Writes data into the game in pieces that stay inside 4 KB pages.
// LEOSTRIP: removed (phone web browser and remote web render).
int64 write_web_pixels_paged(int64 arg_1, int64 text, uint32 arg_2) {
    return 0;
}

// Receives an exact number of bytes from the render server, keeping it alive.
// LEOSTRIP: removed (phone web browser and remote web render).
int64 receive_web_render_bytes(int arg_1, char *text_1, uint32 arg_2, uint64 *pointer_1) {
    return 0;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Serves the menu's web view mailbox and writes page frames to its framebuffer block.
// LEOSTRIP: removed (phone web browser and remote web render).
int64 service_web_browser_918c0(int64 arg_1) {
    return 0;
}

extern Vec256 ymmword_4DF0B58;

// Cancels and joins the web fetch thread.
// LEOSTRIP: removed (phone web browser and remote web render).
void stop_web_fetch_thread_924a0(void) {
}

// Starts the thread that loads a web page.
// LEOSTRIP: removed (phone web browser and remote web render).
int64 start_web_fetch_thread_b0010(void) {
    return 0;
}

// Probably: writes result values of a web request back to the menu.
// LEOSTRIP: removed (phone web browser and remote web render).
int64 publish_web_result_b0140(int64 arg_1, int arg_2, int arg_3, int arg_4) {
    return 0;
}

// Loads the requested page or runs probe addresses and logs the results. Careful: this C does not know where the
// original gets al from; the ELF uses the exact code.
// LEOSTRIP: removed (phone web browser and remote web render).
void *web_fetch_thread_b0240() {
    return (void *)0;
}

extern Vec256 ymmword_4E4BA30;
extern Vec256 ymmword_4E4BA50;
extern Vec256 ymmword_4E4BA70;
extern Vec256 ymmword_4E4BA90;
extern Vec256 ymmword_4E4BAB0;
extern Vec256 ymmword_4E4BAD0;
extern Vec256 ymmword_4E4B9D0;

// Turns an address or search into a fetched, laid out page for the menu.
// LEOSTRIP: removed (phone web browser and remote web render).
int64 load_web_page_b0340(int64 arg_1, uint32 arg_2, uint32 arg_3) {
    return 0;
}

// Turns a link into an absolute URL, unwrapping search result redirects.
// LEOSTRIP: removed (phone web browser and remote web render).
int64 resolve_link_url_b83e0(char *s, int64 arg_1, char *text_1) {
    return 0;
}

// Writes the web renderer status block to the game.
// LEOSTRIP: removed (phone web browser and remote web render).
int64 publish_webrender_status(void) {
    return 0;
}

extern Vec256 ymmword_AEB480;
extern Vec256 ymmword_AEA4E0;

// Thread that connects to a web render server and receives picture frames.
// LEOSTRIP: removed (phone web browser and remote web render).
void *webrender_client_thread() {
    return (void *)0;
}

// Sends a type and length header plus payload to the render server under a lock.
// LEOSTRIP: removed (phone web browser and remote web render).
int64 send_webrender_message(void *pointer_1, uint32 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Receives an exact number of bytes, pinging while the server is silent.
// LEOSTRIP: removed (phone web browser and remote web render).
int64 receive_webrender_bytes(int arg_1, char *text_1, uint32 arg_2, uint64 *pointer_1) {
    return 0;
}

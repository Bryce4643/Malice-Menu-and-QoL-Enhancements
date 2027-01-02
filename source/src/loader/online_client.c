// ============================================================================
//  Online Client
//  The online session: connection, state, menu pages and the data shared with
//  the menu in the game.
//
//  In this file:
//    Connecting                                   8
//    Sessions                                     8
//    Menu Status                                  8
//    Online Menu Pages                            7
//    Menu Box Access                              8
//    Event Queues                                 4
//    Shared Ring                                  7
//    Built Again For Game 1.003.001               52
// ============================================================================

#include "functions.h"

// ============================================================================
//  Connecting
// ============================================================================

// Leaves the online and realtime sessions when the helper stops.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 stop_online_services(void) {
    return 0;
}

extern Vec256 ymmword_36C1300;
extern Vec256 ymmword_36C1320;

// Clears the session and reports why the server connection failed.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 handle_server_failure(int arg_1, uint32 arg_2) {
    return 0;
}

// Probably: resolves the server address and starts the chosen transport to it.
// LEOSTRIP: removed (online mode: server transport).
int64 start_server_transport(int arg_1) {
    return -1;
}

extern Vec256 ymmword_36C15DC;
extern Vec256 ymmword_36C15FC;
extern Vec256 ymmword_36C1300;

// Closes the socket and clears all connection state.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
void *close_online_connection(void) {
    return (void *)0;
}

extern _UNKNOWN _SI;

// Thread that carries the online traffic over a secure web socket.
// clang-format off
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
void * websocket_tunnel_thread(uint32 *pointer_1) {
    return (void *)0;
}
// clang-format on

extern Vec256 ymmword_36C1300;

// Leaves the session, closes the connection and publishes the final status.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 shutdown_online_client(int64 text) {
    return 0;
}

extern Vec256 ymmword_36C15BC;
extern Vec256 ymmword_36C1584;

// Resolves the server, opens the socket and prepares the key exchange.
// LEOSTRIP: removed (online mode: opened the server socket).
int64 open_online_connection(int64 arg_1) {
    return -1;
}

extern Vec256 ymmword_36C1300;
extern Vec256 ymmword_36C1320;

// Opens the server connection when online is on and reports a failure.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
void connect_online_if_needed(int64 arg_1) {
}

// ============================================================================
//  Sessions
// ============================================================================

// Handles the menu's online session commands, keyboard input and status.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 service_online_requests(void *pointer_1, vec_f4 vector_1_in) {
    return 250;
}

extern Vec256 ymmword_36C157C;
extern Vec256 ymmword_36C1440;
extern Vec256 ymmword_36C1340;
extern _UNKNOWN loc_1000;
extern Vec256 ymmword_36C1990;
extern Vec256 ymmword_36C1748;
extern Vec256 ymmword_36C1300;
extern Vec256 ymmword_36C1320;

// Receives and sends server packets and runs the online session state.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 online_client_tick(uint64 arg_1) {
    return 0;
}

extern Vec256 ymmword_36C1300;
extern Vec256 ymmword_36C1320;
extern _UNKNOWN locret_17;

// Sends a leave message and clears the session state.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
char leave_online_session(const char *text, int arg_1, int64 arg_2) {
    return 0;
}

extern Vec256 ymmword_36C1300;

// Saves what is needed and resets state to join the session again.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 begin_session_rejoin(int64 text, int arg_1, int64 arg_2) {
    return 0;
}

extern Vec256 ymmword_36C1300;
extern Vec256 ymmword_36C1320;

// Ends a rejoin attempt, reporting success or why there is no way back.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
char finish_session_rejoin(int arg_1, char arg_2) {
    return 0;
}

extern Vec256 ymmword_4173C58;
extern Vec256 ymmword_3565FF0;
extern Vec256 ymmword_3566010;
extern Vec256 ymmword_3566030;
extern Vec256 ymmword_3566050;
extern Vec256 ymmword_3566070;
extern Vec256 ymmword_3566090;
extern Vec256 ymmword_35660B0;
extern Vec256 ymmword_35660D0;
extern Vec256 ymmword_35660F0;
extern Vec256 ymmword_3566110;
extern Vec256 ymmword_3566148;
extern Vec256 ymmword_3566188;
extern Vec256 ymmword_35661A8;
extern Vec256 ymmword_35661C8;
extern Vec256 ymmword_35661E8;
extern Vec256 ymmword_3566208;
extern Vec256 ymmword_3566228;
extern Vec256 ymmword_3566248;
extern Vec256 ymmword_3566268;

// Sends a last realtime packet and clears the realtime state.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
void leave_realtime_session(int64 text) {
}

extern Vec256 ymmword_35660F0;

// Sets the realtime connection state and posts a notice to the menu.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
uint64 queue_realtime_state_notice(int arg_1, char arg_2) {
    return 0;
}

// Keeps the last eight delay and time offset samples.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
void record_clock_sample(uint64 arg_1, int64 arg_2, uint64 arg_3) {
}

// ============================================================================
//  Menu Status
// ============================================================================

// Sets the status message of the online menu and logs it.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 set_online_status_text(const char *text) {
    return 0;
}

// Asks the menu to open the on screen keyboard for an online text.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 open_online_keyboard(int arg_1, int64 arg_2, uint64 arg_3) {
    return 0;
}

extern Vec256 ymmword_36C1420;
extern Vec256 ymmword_36C1400;
extern Vec256 ymmword_36C13E0;
extern Vec256 ymmword_36C13C0;
extern Vec256 ymmword_36C13A0;
extern Vec256 ymmword_36C1380;
extern Vec256 ymmword_36C1360;
extern Vec256 ymmword_36C1340;
extern Vec256 ymmword_36C1300;
extern Vec256 ymmword_36C1320;
extern Vec256 ymmword_36C1460;
extern Vec256 ymmword_36C1440;

// Fills the status block the menu shows from the session state.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 build_online_status_block(void) {
    return 0;
}

extern Vec256 ymmword_36C1748;
extern Vec256 ymmword_36C1300;

// Writes changed parts of the status block to the menu.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
uint64 publish_online_status() {
    return 0;
}

// Returns the game color name closest to an RGB value.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
char *pick_game_color_name(uint32 arg_1) {
    return (char *)0;
}

// Sets the status text and queues a notification for the menu.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 show_online_notice(const char *text) {
    return 0;
}

// Sets the online status text and logs it.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 set_online_error_text(const char *text_1) {
    return 0;
}

// Probably: reads a 24 bit value the menu keeps before the online box, defaulting to white.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 read_online_menu_color(void) {
    return 0;
}

// ============================================================================
//  Online Menu Pages
// ============================================================================

extern Vec256 ymmword_36C1320;
extern Vec256 ymmword_41A4840;
extern Vec256 ymmword_36C1440;
extern Vec256 ymmword_36C1300;

// Builds the rows and labels of the online menu for the current state.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 build_online_menu_page(void) {
    return 0;
}

// Writes a command such as keyboard input or a notice into the menu's online box.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
void post_online_menu_command(void *pointer_1, int arg_1, int64 arg_2, int64 arg_3) {
}

extern Vec256 ymmword_35660F0;

// Appends a short record to the ring shared with the menu and flushes it. Careful: this C does not know where
// the original gets xmm0_8 from; the ELF uses the exact code.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 queue_menu_notice_record(char arg_1, char arg_2) {
    return 0;
}

// Probably: decides from a setting and time limit whether a player request is accepted.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 check_invite_cooldown(void *pointer_1, int arg_1) {
    return 0;
}

// Adds one row with label and value text to an online menu page.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int add_online_menu_row(int arg_1, char arg_2, char arg_3, int arg_4, const char *text, const char *text_2) {
    return 0;
}

// Writes the distance to a player in metres or kilometres.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
char *format_player_distance(void *pointer_1, int64 text) {
    return (char *)0;
}

extern Vec256 ymmword_4429DD8;
extern Vec256 ymmword_4429DB8;

// Probably: moves an 8 byte id to the front of a list of eight recent entries.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 promote_recent_entry(int64 arg_1) {
    return 0;
}

// ============================================================================
//  Menu Box Access
// ============================================================================

// Writes to the menu's online data only if the range is allowed for that kind.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 write_online_box(int arg_1, uint64 arg_2, int64 text, int64 arg_3) {
    return 0;
}

extern Vec256 ymmword_36C1970;

// Checks that a write falls inside an allowed part of the realtime shared box.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 is_realtime_box_write_allowed(uint64 arg_1, uint64 arg_2) {
    return 0;
}

// Reads the menu's arena address and size from its control page.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 read_menu_arena_bounds(void) {
    return 0;
}

extern Vec256 ymmword_36C1990;
extern Vec256 ymmword_36C1970;

// Reads where the menu's realtime shared box is and sets up its rings.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 locate_realtime_box(int64 arg_1) {
    return 0;
}

extern Vec256 ymmword_41B2AC0;
extern _UNKNOWN loc_FF;
extern Vec256 ymmword_36C1990;

// Writes changed realtime room settings into the menu's box.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 publish_realtime_room_info(int64 arg_1) {
    return 0;
}

extern Vec256 ymmword_36C1990;

// Writes the changed list of nearby players into the menu's box.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int publish_realtime_players(void) {
    return 0;
}

extern Vec256 ymmword_36C1970;

// Writes a block with an odd and even version number around it.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 write_menu_versioned_block(void *pointer_1, int64 arg_1, int arg_2, int64 arg_3) {
    return 0;
}

extern Vec256 ymmword_36C1970;

// Reads a block from the menu's box only if it changed and is complete.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 read_menu_versioned_block(void *pointer_1, int arg_1, int64 arg_2) {
    return 0;
}

// ============================================================================
//  Event Queues
// ============================================================================

// Probably: scans waiting reliable events and counts certain kinds up to a limit.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 check_reliable_queue_room(void) {
    return 0;
}

extern Vec256 ymmword_36C1990;
extern Vec256 ymmword_36C1970;

// Copies queued event records into the menu's ring in the game.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
char flush_events_to_menu(double amount_1) {
    return 0;
}

// Takes the menu's outgoing records and handles them by type.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 read_menu_event_ring(uint32 arg_1, int arg_2) {
    return 0;
}

// Stores an event in the queue of events that must arrive.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 queue_reliable_event(uint8 *src) {
    return 0;
}

// ============================================================================
//  Shared Ring
// ============================================================================

// Reads records of one type from a ring buffer and hands each to a handler.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
uint64 drain_shared_ring(void **pointer_1, uint32 arg_1, uint32 (*pointer_2)(int16 *, int64), int64 arg_2, int arg_3) {
    return 0;
}

// Appends a typed record to the ring shared with the menu.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
uint64 push_shared_ring_record(void *pointer_1, uint32 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Ring match callback comparing a type byte and a 16 bit key.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 match_record_type_and_key(int64 arg_1, int64 arg_2) {
    return 0;
}

// Ring match callback comparing a 16 bit key.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 match_record_key(void *pointer_1, int64 arg_1) {
    return 0;
}

// Ring match callback comparing a type byte.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 match_record_type(void *pointer_1, int64 arg_1) {
    return 0;
}

// Ring match callback comparing a type byte and the byte at offset 20.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 match_record_type_and_slot(void *pointer_1, int64 arg_1) {
    return 0;
}

// Ring match callback comparing a type byte and the byte at offset 8.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 match_record_type_and_index(void *pointer_1, int64 arg_1) {
    return 0;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Handles the menu's online session commands, keyboard input and status.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 service_online_requests_89b50(void *pointer_1, vec_f4 vector_1_in) {
    return 250;
}

// Leaves the online and realtime sessions when the helper stops.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 stop_online_services_92460(void) {
    return 0;
}

// Writes to the menu's online data only if the range is allowed for that kind.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 write_online_box_9ce80(int arg_1, uint64 arg_2, int64 text, int64 arg_3) {
    return 0;
}

extern Vec256 ymmword_4497E90;

// Checks that a write falls inside an allowed part of the realtime shared box.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 is_realtime_box_write_allowed_a1450(uint64 arg_1, uint64 arg_2) {
    return 0;
}

extern Vec256 ymmword_4497A9C;
extern Vec256 ymmword_4497960;
extern Vec256 ymmword_4497860;
extern _UNKNOWN loc_1000;
extern Vec256 ymmword_4497EB0;
extern Vec256 ymmword_4497C68;
extern Vec256 ymmword_4497820;
extern Vec256 ymmword_4497840;

// Receives and sends server packets and runs the online session state.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 online_client_tick_ba280(uint64 arg_1) {
    return 0;
}

// Sets the status message of the online menu and logs it.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 set_online_status_text_c0b50(const char *text) {
    return 0;
}

// Asks the menu to open the on screen keyboard for an online text.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 open_online_keyboard_c0bc0(int arg_1, int64 arg_2, uint64 arg_3) {
    return 0;
}

extern Vec256 ymmword_4497820;
extern Vec256 ymmword_4497840;
extern _UNKNOWN locret_17;

// Sends a leave message and clears the session state.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
char leave_online_session_c1010(const char *text, int arg_1, int64 arg_2) {
    return 0;
}

extern Vec256 ymmword_4497940;
extern Vec256 ymmword_4497920;
extern Vec256 ymmword_4497900;
extern Vec256 ymmword_44978E0;
extern Vec256 ymmword_44978C0;
extern Vec256 ymmword_44978A0;
extern Vec256 ymmword_4497880;
extern Vec256 ymmword_4497860;
extern Vec256 ymmword_4497820;
extern Vec256 ymmword_4497840;
extern Vec256 ymmword_4497980;
extern Vec256 ymmword_4497960;

// Fills the status block the menu shows from the session state.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 build_online_status_block_c1350(void) {
    return 0;
}

extern Vec256 ymmword_4497C68;
extern Vec256 ymmword_4497820;

// Writes changed parts of the status block to the menu.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
uint64 publish_online_status_c1700() {
    return 0;
}

extern Vec256 ymmword_4497820;
extern Vec256 ymmword_4497840;

// Clears the session and reports why the server connection failed.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 handle_server_failure_c1970(int arg_1, uint32 arg_2) {
    return 0;
}

// Probably: resolves the server address and starts the chosen transport to it.
// LEOSTRIP: removed (online mode: server transport).
int64 start_server_transport_c1cc0(int arg_1) {
    return -1;
}

extern Vec256 ymmword_4497820;

// Saves what is needed and resets state to join the session again.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 begin_session_rejoin_c1f30(int64 text, int arg_1, int64 arg_2) {
    return 0;
}

extern Vec256 ymmword_4497820;
extern Vec256 ymmword_4497840;

// Ends a rejoin attempt, reporting success or why there is no way back.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
char finish_session_rejoin_c2420(int arg_1, char arg_2) {
    return 0;
}

extern Vec256 ymmword_4497AFC;
extern Vec256 ymmword_4497B1C;
extern Vec256 ymmword_4497820;

// Closes the socket and clears all connection state.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
void *close_online_connection_c7dd0(void) {
    return (void *)0;
}

extern _UNKNOWN _SI;

// Thread that carries the online traffic over a secure web socket.
// clang-format off
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
void * websocket_tunnel_thread_c82e0(uint32 *pointer_1, double amount_1) {
    return (void *)0;
}
// clang-format on

extern Vec256 ymmword_4F4A178;
extern Vec256 ymmword_35F93A0;
extern Vec256 ymmword_35F93C0;
extern Vec256 ymmword_35F93E0;
extern Vec256 ymmword_35F9400;
extern Vec256 ymmword_35F9420;
extern Vec256 ymmword_35F9440;
extern Vec256 ymmword_35F9460;
extern Vec256 ymmword_35F9480;
extern Vec256 ymmword_35F94A0;
extern Vec256 ymmword_35F94C0;
extern Vec256 ymmword_35F94F8;
extern Vec256 ymmword_35F9538;
extern Vec256 ymmword_35F9558;
extern Vec256 ymmword_35F9578;
extern Vec256 ymmword_35F9598;
extern Vec256 ymmword_35F95B8;
extern Vec256 ymmword_35F95D8;
extern Vec256 ymmword_35F95F8;
extern Vec256 ymmword_35F9618;

// Sends a last realtime packet and clears the realtime state.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
void leave_realtime_session_c9080(int64 text) {
}

extern Vec256 ymmword_35F94A0;

// Sets the realtime connection state and posts a notice to the menu.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
uint64 queue_realtime_state_notice_c9260(int arg_1, char arg_2) {
    return 0;
}

// Reads records of one type from a ring buffer and hands each to a handler.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
uint64 drain_shared_ring_cbec0(void **pointer_1, uint32 arg_1, uint32 (*pointer_2)(int16 *, int64), int64 arg_2, int arg_3) {
    return 0;
}

// Appends a typed record to the ring shared with the menu.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
uint64 push_shared_ring_record_cc190(void *pointer_1, uint32 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Ring match callback comparing a type byte and a 16 bit key.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 match_record_type_and_key_cc440(int64 arg_1, int64 arg_2) {
    return 0;
}

// Ring match callback comparing a 16 bit key.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 match_record_key_cc460(void *pointer_1, int64 arg_1) {
    return 0;
}

// Ring match callback comparing a type byte.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 match_record_type_cc470(void *pointer_1, int64 arg_1) {
    return 0;
}

// Ring match callback comparing a type byte and the byte at offset 20.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 match_record_type_and_slot_cc480(void *pointer_1, int64 arg_1) {
    return 0;
}

// Ring match callback comparing a type byte and the byte at offset 8.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 match_record_type_and_index_cc4a0(void *pointer_1, int64 arg_1) {
    return 0;
}

// Reads the menu's arena address and size from its control page.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 read_menu_arena_bounds_cc4c0(void) {
    return 0;
}

// Keeps the last eight delay and time offset samples.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
void record_clock_sample_cd530(uint64 arg_1, int64 arg_2, uint64 arg_3) {
}

// Probably: scans waiting reliable events and counts certain kinds up to a limit.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 check_reliable_queue_room_cd5b0(void) {
    return 0;
}

// Returns the game color name closest to an RGB value.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
char *pick_game_color_name_cdfd0(uint32 arg_1) {
    return (char *)0;
}

// Sets the status text and queues a notification for the menu.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 show_online_notice_ce190(const char *text) {
    return 0;
}

extern Vec256 ymmword_4497820;

// Leaves the session, closes the connection and publishes the final status.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 shutdown_online_client_ce3d0(int64 text) {
    return 0;
}

extern Vec256 ymmword_4497ADC;
extern Vec256 ymmword_4497AA4;

// Resolves the server, opens the socket and prepares the key exchange.
// LEOSTRIP: removed (online mode: opened the server socket).
int64 open_online_connection_ce470(int64 arg_1) {
    return -1;
}

extern Vec256 ymmword_4497EB0;
extern Vec256 ymmword_4497E90;

// Reads where the menu's realtime shared box is and sets up its rings.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 locate_realtime_box_cedc0(int64 arg_1) {
    return 0;
}

extern Vec256 ymmword_4F88FE0;
extern _UNKNOWN loc_FF;
extern Vec256 ymmword_4497EB0;

// Writes changed realtime room settings into the menu's box.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 publish_realtime_room_info_cf140(int64 arg_1) {
    return 0;
}

extern Vec256 ymmword_4497EB0;

// Writes the changed list of nearby players into the menu's box.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int publish_realtime_players_cf3e0(void) {
    return 0;
}

extern Vec256 ymmword_4497EB0;
extern Vec256 ymmword_4497E90;

// Copies queued event records into the menu's ring in the game.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
char flush_events_to_menu_cf680(void) {
    return 0;
}

// Takes the menu's outgoing records and handles them by type.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 read_menu_event_ring_cfbf0(uint32 arg_1, int arg_2) {
    return 0;
}

extern Vec256 ymmword_4497E90;

// Writes a block with an odd and even version number around it.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 write_menu_versioned_block_d0110(void *pointer_1, int64 arg_1, int arg_2, int64 arg_3) {
    return 0;
}

// Stores an event in the queue of events that must arrive.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 queue_reliable_event_d2b20(uint8 *src) {
    return 0;
}

extern Vec256 ymmword_4497E90;

// Reads a block from the menu's box only if it changed and is complete.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 read_menu_versioned_block_d2ca0(void *pointer_1, int arg_1, int64 arg_2) {
    return 0;
}

// Sets the online status text and logs it.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 set_online_error_text_d2dc0(const char *text_1) {
    return 0;
}

// Probably: reads a 24 bit value the menu keeps before the online box, defaulting to white.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 read_online_menu_color_d2ee0(void) {
    return 0;
}

extern Vec256 ymmword_4497820;
extern Vec256 ymmword_4497840;

// Opens the server connection when online is on and reports a failure.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
void connect_online_if_needed_d2fc0(int64 arg_1) {
}

extern Vec256 ymmword_4497840;
extern Vec256 ymmword_4F7AD60;
extern Vec256 ymmword_4497960;
extern Vec256 ymmword_4497820;

// Builds the rows and labels of the online menu for the current state.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 build_online_menu_page_d30f0(void) {
    return 0;
}

// Acts on a vi2gether command using state read from game memory and logs the outcome.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
void handle_vi2gether_command(void *pointer_1, int arg_1, int64 arg_2, int64 arg_3) {
}

extern Vec256 ymmword_35F94A0;

// Appends a two byte event with a header to the outgoing ring buffer and flushes it.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 queue_vi2gether_event(char arg_1, char arg_2) {
    return 0;
}

// Probably: decides from mode and key whether talking is on and writes that flag to the game.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 update_voice_talk_state(void *pointer_1, int arg_1) {
    return 0;
}

// Adds a row with flags, value, name hash and text to one player's list, at most 56.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int add_player_list_row(int arg_1, char arg_2, char arg_3, int arg_4, const char *text, const char *text_2) {
    return 0;
}

// Formats the distance to a player as metres or kilometres.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
char *format_player_distance_d7110(void *pointer_1, int64 text) {
    return (char *)0;
}

// Thread that downloads players' avatar pictures, several per request or one by one.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
void *fetch_player_avatars_thread() {
    return (void *)0;
}

extern Vec256 ymmword_52002F8;
extern Vec256 ymmword_52002D8;

// Probably: moves the record with the given key to the front of a short recent list.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
int64 touch_recent_player_record(int64 arg_1) {
    return 0;
}

// Thread that downloads, decodes and publishes one avatar picture.
// LEOSTRIP: removed (online mode, talks to the VI2GETHER server).
void *fetch_own_avatar_thread(void *pointer_1) {
    return (void *)0;
}

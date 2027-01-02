// ============================================================================
//  Online Protocol
//  Builds, sends and reads the packets of the online and realtime sessions.
//
//  In this file:
//    Sending To Server                            3
//    Server Messages                              4
//    Realtime Sending                             6
//    Realtime Receiving                           6
//    Checking Received Data                       3
//    Built Again For Game 1.003.001               23
// ============================================================================

#include "functions.h"

// ============================================================================
//  Sending To Server
// ============================================================================

// Picks a transport and sends the first handshake packet.
// LEOSTRIP: removed (online mode packets).
int64 send_connect_request(int64 arg_1) {
    return 0;
}

// Encrypts a message and sends it to the server.
// LEOSTRIP: removed (online mode packets).
char send_encrypted_packet(void *pointer_1, int arg_1, int64 arg_2) {
    return 0;
}

extern _UNKNOWN loc_2A;

// Probably: sends a server message of type 42.
// LEOSTRIP: removed (online mode packets).
int64 send_packet_type_42(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// ============================================================================
//  Server Messages
// ============================================================================

extern Vec256 ymmword_36C1320;
extern Vec256 ymmword_36C1300;

// Reads the member list after a rejoin and matches the players.
// LEOSTRIP: removed (online mode packets).
char handle_rejoin_member_list(int arg_1) {
    return 0;
}

// Applies the server's player list and session rules.
// LEOSTRIP: removed (online mode packets).
char handle_roster_packet(int arg_1, int64 arg_2) {
    return 0;
}

// Takes per player values from a server table into the roster.
// LEOSTRIP: removed (online mode packets).
void update_player_pings(uint32 arg_1) {
}

extern Vec256 ymmword_411F78C;
extern Vec256 ymmword_36C1320;
extern Vec256 ymmword_36C1300;
extern Vec256 ymmword_411F76C;

// Handles server chat, notices, errors and login messages.
// LEOSTRIP: removed (online mode packets).
void handle_server_message(int arg_1, int64 arg_2, int64 arg_3) {
}

// ============================================================================
//  Realtime Sending
// ============================================================================

extern Vec256 ymmword_4173C58;

// Builds a realtime packet and remembers its sequence number.
// LEOSTRIP: removed (online mode packets).
int64 build_keepalive_packet(void) {
    return 0;
}

extern Vec256 ymmword_4173C58;

// Serialises players, events and entities into an outgoing realtime packet.
// LEOSTRIP: removed (online mode packets).
int64 build_realtime_packet(int64 arg_1, uint64 arg_2, int64 arg_3) {
    return 0;
}

// Serialises one event according to its type.
// LEOSTRIP: removed (online mode packets).
uint64 encode_realtime_event(uint64 *pointer_1, uint8 *pointer_2) {
    return 0;
}

// Appends a group of 32 bit values to a packet.
// LEOSTRIP: removed (online mode packets).
uint64 encode_vector_fields(uint64 *pointer_1, int64 *pointer_2) {
    return 0;
}

// Serialises one entity's state in compact form.
// LEOSTRIP: removed (online mode packets).
uint64 encode_entity_state(uint64 *pointer_1, int64 arg_1) {
    return 0;
}

extern Vec256 ymmword_4173C58;
extern Vec256 ymmword_411FD4A;
extern Vec256 ymmword_411FD8A;
extern Vec256 ymmword_411FDAA;

// Builds and sends the first realtime packet with the player's name and look.
// LEOSTRIP: removed (online mode packets).
int64 send_realtime_join_packet(void) {
    return 0;
}

// ============================================================================
//  Realtime Receiving
// ============================================================================

extern Vec256 ymmword_4178AB2;
extern Vec256 ymmword_4178AD2;
extern Vec256 ymmword_4173C58;
extern Vec256 ymmword_411FE74;
extern Vec256 ymmword_4178B32;
extern Vec256 ymmword_4178A92;

// Parses an incoming realtime sync packet with poses, events and entities.
// LEOSTRIP: removed (online mode packets).
void handle_realtime_packet(uint32 arg_1, int64 arg_2) {
}

// Reads a length prefixed UTF-8 string from a packet.
// LEOSTRIP: removed (online mode packets).
void decode_packet_string(uint8 **pointer_1, uint64 arg_1, uint8 *pointer_2, void *pointer_3) {
}

// Reads a group of 32 and 64 bit values from a packet.
// LEOSTRIP: removed (online mode packets).
uint64 decode_packet_value_group(uint32 **pointer_1, uint64 *pointer_2) {
    return 0;
}

// Reads a counted list of typed values from a packet.
// LEOSTRIP: removed (online mode packets).
void decode_packet_value_list(void *pointer_1, int64 arg_1, int64 arg_2) {
}

extern _UNKNOWN loc_2C;
extern _UNKNOWN loc_2D;

// Unpacks one entity's state from a packet.
// LEOSTRIP: removed (online mode packets).
int64 decode_entity_state(uint32 **pointer_1, int16 *pointer_2) {
    return 0;
}

extern Vec256 ymmword_41A4840;
extern Vec256 ymmword_3565FF0;
extern Vec256 ymmword_3566010;
extern Vec256 ymmword_3566030;
extern _UNKNOWN loc_43;
extern Vec256 ymmword_36C1970;
extern Vec256 ymmword_35660F0;

// Handles join, leave, refusal and role messages of the realtime session.
// LEOSTRIP: removed (online mode packets).
int handle_realtime_server_event(int64 arg_1, int64 arg_2) {
    return 0;
}

// ============================================================================
//  Checking Received Data
// ============================================================================

// Copies a received name keeping only valid characters.
// LEOSTRIP: removed (online mode packets).
int64 sanitize_player_name(int64 arg_1, int64 arg_2, int arg_3) {
    return 0;
}

// Copies received text into a fixed field, dropping bad characters.
// LEOSTRIP: removed (online mode packets).
int64 sanitize_chat_name(uint128 *pointer_1, int64 arg_1, int arg_2) {
    return 0;
}

// Checks that a record's length fits its type.
// LEOSTRIP: removed (online mode packets).
int64 is_menu_record_size_valid(uint16 *pointer_1, int arg_1) {
    return 0;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Copies a received name keeping only valid characters.
// LEOSTRIP: removed (online mode packets).
int64 sanitize_player_name_c1a70(int64 arg_1, int64 arg_2, int arg_3) {
    return 0;
}

extern Vec256 ymmword_4497840;
extern Vec256 ymmword_4497820;

// Reads the member list after a rejoin and matches the players.
// LEOSTRIP: removed (online mode packets).
char handle_rejoin_member_list_c21a0(int arg_1) {
    return 0;
}

// Applies the server's player list and session rules.
// LEOSTRIP: removed (online mode packets).
char handle_roster_packet_c2660(int arg_1, int64 arg_2) {
    return 0;
}

extern Vec256 ymmword_4F4EFD2;
extern Vec256 ymmword_4F4EFF2;
extern Vec256 ymmword_4F4A178;
extern Vec256 ymmword_4EF6394;
extern Vec256 ymmword_4F4F052;
extern Vec256 ymmword_4F4EFB2;

// Parses an incoming realtime sync packet with poses, events and entities.
// LEOSTRIP: removed (online mode packets).
void handle_realtime_packet_c2dd0(uint32 arg_1, int64 arg_2) {
}

// Takes per player values from a server table into the roster.
// LEOSTRIP: removed (online mode packets).
void update_player_pings_c6c30(uint32 arg_1) {
}

extern Vec256 ymmword_4EF5CAC;
extern Vec256 ymmword_4497840;
extern Vec256 ymmword_4497820;
extern Vec256 ymmword_4EF5C8C;

// Handles server chat, notices, errors and login messages.
// LEOSTRIP: removed (online mode packets).
void handle_server_message_c6d20(int arg_1, int64 arg_2, int64 arg_3) {
}

extern Vec256 ymmword_4F4A178;

// Builds a realtime packet and remembers its sequence number.
// LEOSTRIP: removed (online mode packets).
int64 build_keepalive_packet_c94f0(void) {
    return 0;
}

extern Vec256 ymmword_4F4A178;

// Serialises players, events and entities into an outgoing realtime packet.
// LEOSTRIP: removed (online mode packets).
int64 build_realtime_packet_c9790(int64 arg_1, uint64 arg_2, int64 arg_3) {
    return 0;
}

// Serialises one event according to its type.
// LEOSTRIP: removed (online mode packets).
uint64 encode_realtime_event_cacd0(uint64 *pointer_1, uint8 *pointer_2) {
    return 0;
}

// Appends a group of 32 bit values to a packet.
// LEOSTRIP: removed (online mode packets).
uint64 encode_vector_fields_cb7f0(uint64 *pointer_1, int64 *pointer_2) {
    return 0;
}

// Serialises one entity's state in compact form.
// LEOSTRIP: removed (online mode packets).
uint64 encode_entity_state_cb8d0(uint64 *pointer_1, int64 arg_1) {
    return 0;
}

// Reads a length prefixed UTF-8 string from a packet.
// LEOSTRIP: removed (online mode packets).
void decode_packet_string_cc550(uint8 **pointer_1, uint64 arg_1, uint8 *pointer_2, void *pointer_3) {
}

// Reads a group of 32 and 64 bit values from a packet.
// LEOSTRIP: removed (online mode packets).
uint64 decode_packet_value_group_cc750(uint32 **pointer_1, uint64 *pointer_2) {
    return 0;
}

// Reads a counted list of typed values from a packet.
// LEOSTRIP: removed (online mode packets).
void decode_packet_value_list_cc8c0(void *pointer_1, int64 arg_1, int64 arg_2) {
}

extern _UNKNOWN loc_2C;
extern _UNKNOWN loc_2D;

// Unpacks one entity's state from a packet.
// LEOSTRIP: removed (online mode packets).
int64 decode_entity_state_cc9e0(uint32 **pointer_1, int16 *pointer_2) {
    return 0;
}

extern Vec256 ymmword_4F4A178;
extern Vec256 ymmword_4EF626A;
extern Vec256 ymmword_4EF62AA;
extern Vec256 ymmword_4EF62CA;

// Builds and sends the first realtime packet with the player's name and look.
// LEOSTRIP: removed (online mode packets).
int64 send_realtime_join_packet_cd3c0(void) {
    return 0;
}

// Copies received text into a fixed field, dropping bad characters.
// LEOSTRIP: removed (online mode packets).
int64 sanitize_chat_name_cdd90(uint128 *pointer_1, int64 arg_1, int arg_2) {
    return 0;
}

// Picks a transport and sends the first handshake packet.
// LEOSTRIP: removed (online mode packets).
int64 send_connect_request_ceaa0(int64 arg_1) {
    return 0;
}

// Encrypts a message and sends it to the server.
// LEOSTRIP: removed (online mode packets).
char send_encrypted_packet_cec90(void *pointer_1, int arg_1, int64 arg_2) {
    return 0;
}

// Checks that a record's length fits its type.
// LEOSTRIP: removed (online mode packets).
int64 is_menu_record_size_valid_d02e0(uint16 *pointer_1, int arg_1) {
    return 0;
}

extern _UNKNOWN loc_2A;

// Probably: sends a server message of type 42.
// LEOSTRIP: removed (online mode packets).
int64 send_packet_type_42_d0430(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

extern Vec256 ymmword_4F7AD60;
extern Vec256 ymmword_35F93A0;
extern Vec256 ymmword_35F93C0;
extern Vec256 ymmword_35F93E0;
extern _UNKNOWN loc_43;
extern Vec256 ymmword_4497E90;
extern Vec256 ymmword_35F94A0;

// Handles join, leave, refusal and role messages of the realtime session.
// LEOSTRIP: removed (online mode packets).
int handle_realtime_server_event_d0440(int64 arg_1, int64 arg_2) {
    return 0;
}

// Builds a small numbered packet of the given type and sends it.
// LEOSTRIP: removed (online mode packets).
int64 send_vi2gether_packet(int64 arg_1, int64 arg_2) {
    return 0;
}

// ============================================================================
//  Helper Requests
//  Requests to the loader and the status blocks it shares with the menu.
//
//  In this file:
//    Loader Requests                              6
//    Helper Status                                5
// ============================================================================

#include "functions.h"

// ============================================================================
//  Loader Requests
// ============================================================================

// Returns the loader's shared file request block when its magic is present.
int64 get_loader_file_channel(void) {
    int64 result;

    result = 0;
    if ((*(uint64 *)0x9200000800) && (*(uint64 *)0x9200000800) != -64592) {
        result = 0;
        if (*(uint32 *)((*(uint64 *)0x9200000800) + 64592LL) == 826691400)
            return (*(uint64 *)0x9200000800) + 64592LL;
    }
    return result;
}

// Fills the loader request for reading or writing the outfit presets.
int64 post_outfit_file_request(int64 loader_file_channel, int arg_1, int arg_2) {
    int64 result;

    AT(uint32, loader_file_channel, 4) = arg_1;
    AT(uint64, loader_file_channel, 16) = outfit_config_data;
    AT(uint32, loader_file_channel, 24) = 0x4000;
    AT(uint32, loader_file_channel, 28) = arg_2;
    AT(uint32, loader_file_channel, 8) = (AT(uint32, loader_file_channel, 8) | 1) + 1;
    outfit_file_request = arg_1;
    result = menu_frame_counter | 1u;
    int_2e2674 = menu_frame_counter | 1;
    return result;
}

// Returns a second loader shared block when its magic is present.
int64 get_old_loader_block(void) {
    int64 result;

    result = 0;
    if ((*(uint64 *)0x9200000800) && (*(uint64 *)0x9200000800) != -63488) {
        result = 0;
        if (*(uint32 *)((*(uint64 *)0x9200000800) + 63488LL) == 827345992)
            return (*(uint64 *)0x9200000800) + 63488LL;
    }
    return result;
}

// Posts a new file request to the loader when the channel is idle.
int64 send_loader_file_request(int64 arg_1, int64 loader_file_channel, int arg_2, uint32 *pointer_1, int arg_3, int arg_4) {
    int64 result;
    int value_1;

    result = 0;
    if (!outfit_file_request && AT(uint32, loader_file_channel, 8) == AT(uint32, loader_file_channel, 12)) {
        *pointer_1 = 826753356;
        AT(uint32, loader_file_channel, 4) = arg_2;
        AT(uint64, loader_file_channel, 16) = pointer_1;
        AT(uint32, loader_file_channel, 24) = arg_3;
        AT(uint32, loader_file_channel, 28) = arg_4;
        AT(uint32, arg_1, 8) = arg_2;
        AT(uint64, arg_1, 16) = pointer_1;
        value_1 = (AT(uint32, loader_file_channel, 8) | 1) + 1;
        *(uint32 *)arg_1 = value_1;
        AT(uint32, arg_1, 4) = menu_frame_counter;
        AT(uint32, loader_file_channel, 8) = value_1;
        return 1;
    }
    return result;
}

// Returns done, pending or failed for a loader request and its result size.
int64 poll_loader_file_reply(int64 arg_1, int64 loader_file_channel, uint32 *model_hash, uint32 *pointer_1) {
    int value_1, value_2;

    value_1 = AT(uint32, loader_file_channel, 12);
    value_2 = AT(uint32, loader_file_channel, 8);
    if (value_1 == *(uint32 *)arg_1) {
        if (value_2 == value_1 && AT(uint32, loader_file_channel, 4) == AT(uint32, arg_1, 8) &&
            AT(uint64, loader_file_channel, 16) == AT(uint64, arg_1, 16)) {
            *model_hash = AT(uint32, loader_file_channel, 32);
            *pointer_1 = AT(uint32, loader_file_channel, 28);
            return 1;
        }
    } else if (value_2 == value_1) {
        return -1;
    }
    return 2 * (uint32)((uint32)(menu_frame_counter - AT(uint32, arg_1, 4)) < 0x12D) - 2;
}

// Probably: pushes a small code into an eight entry ring in shared memory.
int64 post_sound_or_event_code(int arg_1) {
    int64 result;
    int value_1;

    result = shared_helper_state;
    if (shared_helper_state)
        value_1 = AT(uint32, shared_helper_state, 8);
    else
        value_1 = 0;
    if ((uint32)(arg_1 - 1) <= 2)
        int_2e0ccc = arg_1;
    if (shared_helper_state) {
        if (arg_1) {
            *(uint8 *)(shared_helper_state + (value_1 & 7) + 16) = arg_1;
            AT(uint32, result, 8) = value_1 + 1;
        }
    } else {
        int_2e3acc = arg_1;
    }
    return result;
}

// ============================================================================
//  Helper Status
// ============================================================================

// Returns the large buffer shared with the loader, allocating it once.
int64 get_shared_file_buffer(void) {
    int64 value_1, current_language_file_buffer, value_2;
    int is_valid;

    value_1 = (*(uint64 *)0x9200000700);
    current_language_file_buffer = language_file_buffer;
    if (!language_file_buffer) {
        is_valid = is_valid_pointer((*(uint64 *)0x9200000700));
        if (!is_valid || AT(uint64, value_1, 24) != 0x314F494800204000LL ||
            (current_language_file_buffer = AT(uint64, value_1, 16), !(uint32)is_valid_pointer(current_language_file_buffer)) ||
            (language_file_buffer = current_language_file_buffer) == 0) {
            value_2 = game_9D0100(2113536, 16);
            current_language_file_buffer = value_2;
            language_file_buffer = value_2;
            if (value_2 && is_valid) {
                AT(uint64, value_1, 16) = value_2;
                AT(uint64, value_1, 24) = 0x314F494800204000LL;
            }
        }
    }
    return current_language_file_buffer;
}

// Maps a page id to a setting group number.
int64 get_helper_setting_index(int arg_1) {
    uint32 value_1;

    if (arg_1 == 147)
        return 8;
    if ((uint32)(arg_1 - 151) <= 4)
        return (uint32)(arg_1 - 148);
    if ((uint32)(arg_1 - 170) <= 4)
        return (uint32)(arg_1 - 161);
    value_1 = 14;
    if ((uint32)(arg_1 - 144) < 3)
        return (uint32)(arg_1 - 144);
    return value_1;
}

// Fills a row for a setting provided by the loader's helper.
int64 build_helper_setting_row(int arg_1, uint32 arg_2, int64 text, int64 text_2) {
    uint32 helper_setting_index, value_1, helper_setting_index_2, value_2, value_6;
    int64 value_3, cycle_entry_address, value_12, current_shared_helper_state;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8;
    int value_4, value_14;
    bool value_5, value_7, value_13;
    char value_8, value_9, value_10, value_11;
    Vec128 vector_1;
    int32 value_15;
    char *text_1;
    const char *text_3;
    uint8 *pointer_1;

    helper_setting_index = get_helper_setting_index(arg_1);
    value_1 = 0;
    if (helper_setting_index <= 0xD) {
        helper_setting_index_2 = helper_setting_index;
        value_2 = 3 * (arg_1 == 153);
        value_1 = 1;
        if (arg_1 == 147)
            value_2 = 1;
        if (arg_2 >= value_2) {
            current_shared_helper_state = shared_helper_state;
            if ((uint32)get_weather_table_byte(shared_helper_state, helper_setting_index_2)) {
                value_4 = -1;
                if (arg_1 != 147)
                    value_4 = 3 * (arg_1 != 153) - 3;
                value_5 = 0;
                value_6 = arg_2 + value_4;
                if (value_6 >= 0x38)
                    value_6 = 0;
                cycle_entry_address = get_cycle_entry_address(current_shared_helper_state, helper_setting_index_2, value_6);
                wide_5 = AT(uint128, cycle_entry_address, 24);
                wide_4 = AT(uint128, cycle_entry_address, 8);
                wide_6 = AT(uint128, cycle_entry_address, 56);
                wide_8 = AT(uint128, cycle_entry_address, 79);
                wide_7 = AT(uint128, cycle_entry_address, 63);
                value_7 = 0;
                AT(uint128, text_2, 32) = AT(uint128, cycle_entry_address, 40);
                AT(uint128, text_2, 48) = wide_6;
                *(uint128 *)text_2 = wide_4;
                AT(uint128, text_2, 16) = wide_5;
                AT(uint128, text_2, 55) = wide_7;
                AT(uint128, text_2, 71) = wide_8;
                AT(uint8, text_2, 87) = 0;
                AT(uint8, text_2, 43) = 0;
                value_8 = *(uint8 *)cycle_entry_address;
                if (*(uint8 *)cycle_entry_address == 1) {
                    value_5 = AT(uint8, cycle_entry_address, 1) >= 3u && AT(uint8, cycle_entry_address, 1) < 8u;
                    value_7 = AT(uint8, cycle_entry_address, 1) >= 9u && AT(uint8, cycle_entry_address, 1) < 0xEu;
                }
                value_9 = 5;
                if (value_8 == 6)
                    value_9 = 6;
                if (!value_8)
                    value_9 = *(uint8 *)cycle_entry_address;
                if (value_8 == 3)
                    value_9 = *(uint8 *)cycle_entry_address;
                if (value_5 || value_7) {
                    value_9 = *(uint8 *)cycle_entry_address;
                    value_10 = -95;
                    if (value_5)
                        value_10 = -108;
                    value_11 = AT(uint8, cycle_entry_address, 1) + value_10;
                } else {
                    value_11 = 0;
                }
                if (helper_setting_index_2 == 10 && AT(uint8, cycle_entry_address, 3))
                    pointer_1 = (uint8 *)(cycle_entry_address + 3);
                else
                    pointer_1 = (uint8 *)(cycle_entry_address + 1);
                vector_1 = v_pmovsxbd((Vec128)0x10802u);
                value_12 = 0;
                value_13 = value_8 == 3;
                value_14 = *pointer_1;
                value_15 = AT(uint32, cycle_entry_address, 4);
                *(uint8 *)text = value_9;
                AT(uint8, text, 1) = value_11;
                AT(uint16, text, 2) = 80;
                if (value_13)
                    value_12 = current_shared_helper_state + 48456;
                AT(uint32, text, 4) = value_14;
                AT(uint64, text, 8) = text_2;
                AT(uint64, text, 16) = value_12;
                vector_1.m128i_i32[3] = value_15;
                AT(Vec128, text, 24) = vector_1;
                AT(uint64, text, 40) = text_2 + 44;
                if (value_15 == -1245010722)
                    AT(uint32, text, 36) = -669610328;
            } else {
                text_3 = "Waiting for the helper";
                *(uint64 *)text = 5;
                if (!current_shared_helper_state)
                    text_3 = "Needs loader update";
                AT(uint64, text, 8) = text_3;
                AT(uint64, text, 16) = 0;
                AT(uint128, text, 24) = block_241f20;
                AT(uint64, text, 40) = &data_265828;
            }
        } else {
            text_1 = (char *)&helper_requests_data_230910;
            if (arg_1 == 153)
                text_1 = (char *)&helper_requests_data_2309d0;
            value_3 = 48LL * arg_2;
            wide_2 = *(uint128 *)&text_1[value_3 + 16];
            wide_1 = *(uint128 *)&text_1[value_3];
            wide_3 = *(uint128 *)&text_1[value_3 + 32];
            AT(uint128, text, 16) = wide_2;
            AT(uint128, text, 32) = wide_3;
            *(uint128 *)text = wide_1;
            AT(uint128, text, 16) = wide_2;
        }
    }
    return value_1;
}

// Returns the shared block at the end of the helper memory if valid.
int64 get_helper_status_block(void) {
    int64 result;

    if (!(*(uint64 *)0x9200000800))
        return 0;
    result = 0;
    if (*(uint32 *)((*(uint64 *)0x9200000800) + 65472LL) == 1161909580)
        return (*(uint64 *)0x9200000800) + 65472LL;
    return result;
}

// Returns the shared media block if its magic matches.
int64 get_helper_media_block(void) {
    int64 result;

    result = 0;
    if ((*(uint64 *)0x9200000800) && (*(uint64 *)0x9200000800) != -65424) {
        result = 0;
        if (*(uint32 *)((*(uint64 *)0x9200000800) + 65424LL) == 826429512)
            return (*(uint64 *)0x9200000800) + 65424LL;
    }
    return result;
}

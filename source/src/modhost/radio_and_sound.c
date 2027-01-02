// ============================================================================
//  Radio And Sound
//  Radio, sounds and XAudio2 for the mods.
//
//  In this file:
//    Radio And Sound                              173
// ============================================================================

#include "functions.h"

// ============================================================================
//  Radio And Sound
// ============================================================================

// Probably: forwards to a routine next to the sound setting.
int64 forward_to_sound_query(void) {
    return report_sound_statistics();
}

// Probably: sets up the next of eight 696-byte voice objects with their method tables.
char *PC_CALL create_audio_voice_object(int64 arg_1, int64 arg_2) {
    int value_1, value_2, value_3;
    char *value_4;

    value_1 = arg_2;
    value_2 = radio_and_sound_int_2aa200;
    value_3 = radio_and_sound_int_2aa200 + 7;
    if (radio_and_sound_int_2aa200 >= 0)
        value_3 = radio_and_sound_int_2aa200;
    ++radio_and_sound_int_2aa200;
    value_4 = (char *)&radio_and_sound_data_2a8c40 + 696 * (int)(value_2 - (value_3 & 0xFFFFFFF8));
    memset();
    *(uint64 *)value_4 = &radio_and_sound_data_1ea130;
    *((uint64 *)value_4 + 46) = &radio_and_sound_pointer_1ea150;
    value_4[389] = 1;
    *((uint32 *)value_4 + 99) = value_1;
    return value_4;
}

// Probably: calls a query and writes a count limited to the caller's maximum.
bool PC_CALL call_guarded_size_query(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int describe_inventory_item_2;
    uint32 value_1, value_4;
    int64 value_2, value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint32 *pointer_1;
    uint64 *pointer_2;
    uint64 buffer_1[28];
    void *pointer_3;

    if (!arg_4 || (uint32)arg_2 == 2084597891 || pointer_3) {
        if ((uint32)arg_2 != 2084597891 || arg_3 <= 0 || !arg_4 || !AT(uint64, arg_4, 8) || !*(uint32 *)arg_4)
            return 0;
        pointer_1 = (uint32 *)&radio_and_sound_data_189e8c;
        if (pointer_3 == &radio_and_sound_data_189e8c) {
            buffer_1[0] = 0;
        } else {
            pointer_1 = (uint32 *)&radio_and_sound_data_189e90;
            buffer_1[0] = 0;
            if (pointer_3 != &radio_and_sound_data_189e90)
                return 0;
        }
        value_2 = *pointer_1;
        if (!(uint32)list_money_item_amounts(*pointer_1, arg_3, buffer_1)) {
            value_3 = buffer_1[0];
            pointer_2 = *(uint64 **)(arg_4 + 8);
            *pointer_2 = 1;
            pointer_2[1] = 1;
            pointer_2[2] = value_2 + 1470889984;
            pointer_2[3] = 1;
            pointer_2[4] = value_3;
            pointer_2[5] = 0;
            pointer_2[6] = (uint32)(value_2 + 1355218944);
            AT(uint32, arg_4, 4) = 1;
            return 1;
        }
        return 0;
    }
    if (!AT(uint64, arg_4, 8) || !*(uint32 *)arg_4)
        return 0;
    describe_inventory_item_2 = describe_inventory_item((uint32)arg_2, arg_3, buffer_1);
    if (!describe_inventory_item_2) {
        value_1 = *(uint32 *)arg_4;
        if (value_4 < *(uint32 *)arg_4)
            value_1 = value_4;
        AT(uint32, arg_4, 4) = value_1;
        memcpy_import();
    }
    return describe_inventory_item_2 == 0;
}

// Probably: fills a structure for one of two known ids, else copies given data.
int64 PC_CALL fill_audio_format_query(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 result, i;
    int value_1;
    uint32 value_2;
    uint8 buffer_1[20];

    result = value_2;
    if ((uint32)arg_2 == 2084597891) {
        for (i = 0; i != 8; i += 4) {
            value_1 = *(uint32 *)((char *)&radio_and_sound_data_189e8c + i);
            if (value_1 + 1355218944 == value_2) {
                *(uint32 *)arg_1 = -995696639;
                AT(uint32, arg_1, 4) = value_1;
                AT(uint64, arg_1, 8) = arg_3;
                AT(uint32, arg_1, 16) = 0;
                AT(uint32, arg_1, 40) = 0;
                AT(uint128, arg_1, 24) = 0;
            }
        }
    } else if ((uint32)arg_2 && arg_4) {
        *(uint128 *)&buffer_1[4] = *(uint128 *)arg_4;
        *(uint64 *)arg_1 = 3299270657LL;
        AT(uint64, arg_1, 8) = arg_3;
        AT(uint32, arg_1, 16) = arg_2;
        AT(uint128, arg_1, 20) = *(uint128 *)buffer_1;
        AT(uint32, arg_1, 36) = *(uint32 *)&buffer_1[16];
        AT(uint32, arg_1, 40) = value_2;
    }
    return result;
}

// Probably: adds a buffer or byte count to a voice object's queue.
int64 PC_CALL submit_voice_buffer(int64 arg_1, int64 arg_2) {
    int value_1, value_4, value_5;
    int64 result, value_2, value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint128 buffer_1[2];

    value_1 = AT(uint32, arg_2, 16);
    if (value_1) {
        buffer_1[0] = AT(uint128, arg_2, 24);
        buffer_1[1] = 0;
        value_2 = AT(uint64, arg_2, 8);
        value_3 = 0;
        value_4 = AT(uint32, arg_2, 40);
        value_5 = 0;
        LOW8(result) = queue_voice_buffer(arg_1, value_1, 1, (int64 *)buffer_1);
    } else {
        LOW8(result) = add_voice_stream_bytes(arg_1, AT(uint32, arg_2, 4), 1, AT(uint64, arg_2, 8));
    }
    return result;
}

// Probably: answers a property query for known ids by filling a description.
int64 PC_CALL get_audio_property_info(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_3, value_6;
    int64 value_2, value_4, value_5;
    int player_money_value;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint32 *pointer_1;
    uint64 *pointer_2;
    uint64 buffer_1[28];
    void *pointer_3;

    value_2 = arg_3;
    if (arg_4 && (uint32)arg_2 != 2084597891 && !pointer_3) {
        if (AT(uint64, arg_4, 8) && *(uint32 *)arg_4 && !(uint32)forward_item_description((uint32)arg_2, arg_3, buffer_1)) {
            value_3 = *(uint32 *)arg_4;
            if (value_6 < *(uint32 *)arg_4)
                value_3 = value_6;
            AT(uint32, arg_4, 4) = value_3;
            memcpy_import();
        LABEL_24:
            LOW8(value_1) = 1;
            return value_1;
        }
        return 0;
    }
    value_1 = 0;
    if ((uint32)arg_2 == 2084597891 && arg_3 > 0 && arg_4) {
        if (!AT(uint64, arg_4, 8))
            return 0;
        if (!*(uint32 *)arg_4)
            return 0;
        pointer_1 = &radio_and_sound_data_189e8c;
        if (pointer_3 != &radio_and_sound_data_189e8c) {
            pointer_1 = &radio_and_sound_data_189e90;
            if (pointer_3 != &radio_and_sound_data_189e90)
                return 0;
        }
        value_4 = (uint32)*pointer_1;
        if (!*pointer_1)
            return 0;
        value_1 = 0;
        buffer_1[0] = 0;
        player_money_value = get_player_money_value((uint32)value_4, buffer_1);
        value_5 = 0;
        if (!player_money_value)
            value_5 = buffer_1[0];
        if (value_5 > 0) {
            if (value_5 < value_2)
                value_2 = value_5;
            pointer_2 = *(uint64 **)(arg_4 + 8);
            *pointer_2 = 1;
            pointer_2[1] = 1;
            pointer_2[2] = value_4 + 1470889984;
            pointer_2[3] = 1;
            pointer_2[4] = value_2;
            pointer_2[5] = 0;
            pointer_2[6] = (uint32)(value_4 + 1355218944);
            AT(uint32, arg_4, 4) = 1;
            goto LABEL_24;
        }
    }
    return value_1;
}

// Probably: adds a buffer to a voice object's queue with the end flag off.
int64 PC_CALL submit_voice_buffer_without_flag(int64 arg_1, int64 arg_2) {
    int value_1;
    int64 result, value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    uint128 buffer_1[2];

    value_1 = AT(uint32, arg_2, 48);
    if (!value_1)
        return 0;
    if (value_1 == 2084597891) {
        if (AT(uint64, arg_2, 24) == 1470889985) {
            LOW8(result) = add_voice_stream_bytes(arg_1, 1, 0, AT(uint64, arg_2, 40));
            return result;
        }
        return 0;
    }
    buffer_1[0] = 0;
    buffer_1[1] = AT(uint128, arg_2, 24);
    value_2 = AT(uint64, arg_2, 40);
    wide_1 = 0;
    LOW8(result) = queue_voice_buffer(arg_1, value_1, 0, (int64 *)buffer_1);
    return result;
}

// Probably: returns the device count of the first kind.
int64 count_audio_devices_type_one(void) {
    int64 value_1, value_2;

    value_1 = 0;
    value_2 = 0;
    if (!(uint32)get_player_money_value(1, &value_2))
        return value_2;
    return value_1;
}

// Probably: returns the device count of the second kind.
int64 count_audio_devices_type_zero(void) {
    int64 value_1, value_2;

    value_1 = 0;
    value_2 = 0;
    if (!(uint32)get_player_money_value(0, &value_2))
        return value_2;
    return value_1;
}

// Probably: adds the device counts of both kinds.
int64 count_all_audio_devices(void) {
    int64 value_1, value_2;
    uint64 buffer_1[3];

    value_1 = 0;
    buffer_1[0] = 0;
    value_2 = 0;
    if (!(uint32)get_player_money_value(1, buffer_1))
        value_2 = buffer_1[0];
    buffer_1[0] = 0;
    if (!(uint32)get_player_money_value(0, buffer_1))
        value_1 = buffer_1[0];
    return value_2 + value_1;
}

// Probably: tells whether the device count query succeeds.
int64 has_audio_device_query(void) {
    int64 value_1;

    return (uint32)get_player_money_value(1, &value_1) == 0;
}

// Probably: returns a static object for one of two known ids.
void *get_interface_by_id(int arg_1) {
    void *pointer_1;
    void *result;

    pointer_1 = 0;
    if (arg_1 == 1415227194)
        pointer_1 = &radio_and_sound_data_189e90;
    result = &radio_and_sound_data_189e8c;
    if (arg_1 != -1762468255)
        return pointer_1;
    return result;
}

// Probably: returns the static device record when the id matches.
void *find_audio_device_by_id(int arg_1) {
    int player_money_value;
    int64 value_1;
    void *result;
    int buffer_1[5];

    get_player_index_and_object(buffer_1);
    radio_and_sound_int_2a89f4 = buffer_1[0];
    radio_and_sound_long_2a8b80 = (int64)&radio_and_sound_data_2a8bf0;
    radio_and_sound_long_2a89f8 = (int64)&radio_and_sound_data_2a8bf0;
    result = 0;
    if (arg_1 && buffer_1[0] == arg_1) {
        player_money_value = get_player_money_value(1, &value_1);
        result = 0;
        if (!player_money_value)
            return &radio_and_sound_data_2a89e8;
    }
    return result;
}

// Probably: passes a given record on, else returns zero.
int64 read_device_record_if_set(int64 arg_1) {
    if (arg_1)
        return get_person_object_of_handle((int128 *)arg_1);
    else
        return 0;
}

// Probably: returns a value for the static device record. Careful: this C does not know where the original gets
// rax from; the ELF uses the exact code.
int64 get_device_record_value(void *pointer_1) {
    int64 value_1, value_2;

    value_1 = 0;
    if (pointer_1 == &radio_and_sound_data_2a89e8) {
        value_2 = 0;
        if (!(uint32)get_player_money_value(0, &value_2))
            return value_2;
    }
    return value_1;
}

// Probably: starts a playback for an id and returns a new handle number. Careful: this C does not know where the
// original gets xmm0_8 from; the ELF uses the exact code.
void start_sound_by_id(int64 arg_1, int *pointer_1, uint32 arg_2, int64 arg_3, uint32 arg_4) {
    double amount_1;
    int give_player_money_2;
    uint8 buffer_1[232];
    uint64 buffer_2[4];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    buffer_2[0] = 0;
    if (arg_2 == 2084597891) {
        if (arg_3 <= 0)
            return;
        give_player_money_2 = give_player_money(0, arg_3, buffer_2, amount_1);
    } else {
        if ((uint32)describe_inventory_item(arg_2, arg_3, buffer_1))
            return;
        give_player_money_2 = give_item_and_report(arg_2, arg_4, buffer_1);
    }
    if (pointer_1) {
        if (!give_player_money_2)
            *pointer_1 = ++radio_and_sound_int_2a8c30 & 0x7FFFFFFF;
    }
}

// Marks the matching voice object as unused.
uint8 *free_audio_voice_object(int64 arg_1) {
    int64 value_1, value_2;
    uint8 *result;

    result = radio_and_sound_data_2a8c40;
    value_1 = arg_1 - (uint64)radio_and_sound_data_2a8c40;
    value_2 = 0;
    while (value_1 != value_2 || !radio_and_sound_data_2a8c40[value_2 + 389]) {
        value_2 += 696;
        if (value_2 == 5568)
            return result;
    }
    radio_and_sound_data_2a8c40[value_2 + 389] = 0;
    return result;
}

// Stores a buffer in a live voice object's ring and counts it.
char queue_voice_buffer(int64 arg_1, int arg_2, char arg_3, int64 *pointer_1) {
    int64 value_1, value_2, value_4, value_5;
    int value_3;
    int128 wide_1, wide_2;
    uint8 *pointer_2;

    value_1 = arg_1 - (uint64)radio_and_sound_data_2a8c40;
    value_2 = 0;
    while (value_1 != value_2 || !radio_and_sound_data_2a8c40[value_2 + 389]) {
        value_2 += 696;
        if (value_2 == 5568)
            return 0;
    }
    if (pointer_1[4] <= 0)
        return 0;
    value_3 = *(uint32 *)&radio_and_sound_data_2a8c40[value_2 + 364];
    value_4 = *(uint32 *)&radio_and_sound_data_2a8c40[value_2 + 624];
    if (value_4 == 4 || value_3 && (*(uint32 *)&radio_and_sound_data_2a8c40[value_2 + 392] != arg_2 ||
                                    radio_and_sound_data_2a8c40[value_2 + 388] != arg_3)) {
        radio_and_sound_data_2a8c40[value_2 + 390] = 1;
    } else {
        pointer_2 = &radio_and_sound_data_2a8c40[value_2];
        *(uint32 *)&radio_and_sound_data_2a8c40[value_2 + 624] = value_4 + 1;
        value_5 = 56 * value_4;
        *(uint64 *)&pointer_2[value_5 + 448] = pointer_1[6];
        wide_1 = *(uint128 *)pointer_1;
        wide_2 = *((uint128 *)pointer_1 + 1);
        *(uint128 *)&pointer_2[value_5 + 432] = *((uint128 *)pointer_1 + 2);
        *(uint128 *)&pointer_2[value_5 + 416] = wide_2;
        *(uint128 *)&pointer_2[value_5 + 400] = wide_1;
    }
    *(uint32 *)&radio_and_sound_data_2a8c40[value_2 + 392] = arg_2;
    radio_and_sound_data_2a8c40[value_2 + 388] = arg_3;
    *(uint32 *)&radio_and_sound_data_2a8c40[value_2 + 364] = value_3 + 1;
    return 1;
}

// Probably: adds a streamed length to a live voice object.
char add_voice_stream_bytes(int64 arg_1, int arg_2, char arg_3, int64 arg_4) {
    int64 value_1, value_2;
    int value_3;

    value_1 = arg_1 - (uint64)radio_and_sound_data_2a8c40;
    value_2 = 0;
    while (value_1 != value_2 || !radio_and_sound_data_2a8c40[value_2 + 389]) {
        value_2 += 696;
        if (value_2 == 5568)
            return 0;
    }
    if (arg_4 <= 0)
        return 0;
    value_3 = *(uint32 *)&radio_and_sound_data_2a8c40[value_2 + 364];
    if (value_3 && (*(uint32 *)&radio_and_sound_data_2a8c40[value_2 + 392] ||
                    *(uint32 *)&radio_and_sound_data_2a8c40[value_2 + 384] != arg_2 || radio_and_sound_data_2a8c40[value_2 + 388] != arg_3))
        radio_and_sound_data_2a8c40[value_2 + 390] = 1;
    *(uint32 *)&radio_and_sound_data_2a8c40[value_2 + 384] = arg_2;
    radio_and_sound_data_2a8c40[value_2 + 388] = arg_3;
    *(uint64 *)&radio_and_sound_data_2a8c40[value_2 + 376] += arg_4;
    *(uint32 *)&radio_and_sound_data_2a8c40[value_2 + 364] = value_3 + 1;
    return 1;
}

extern _UNKNOWN inside_58b17;

// Probably: continues only when a voice pointer is given. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 start_voice_if_given(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (!arg_3)
        continue_at(inside_58b17);
    return start_voice_playback(arg_1, (uint32 *)arg_2, (uint64 *)arg_3);
}

// Probably: starts playback for a live voice object and returns a handle number. Careful: this C does not know
// where the original gets rax, xmm0_8 from; the ELF uses the exact code.
int64 start_voice_playback(int64 arg_1, uint32 *pointer_1, uint64 *pointer_2) {
    int64 result, value_1, value_3, value_5, value_6;
    double amount_1;
    char value_2;
    uint32 value_4;
    char *text_1;
    uint32 *pointer_3;
    char *text_2;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    result = (int64)pointer_2;
    text_1 = (char *)&radio_and_sound_data_2a8c40 - *pointer_2;
    pointer_3 = &radio_and_sound_data_2a8dd0;
    text_2 = 0;
    while (text_1 != text_2 || !*((uint8 *)pointer_3 - 11)) {
        pointer_3 += 174;
        text_2 -= 696;
        if (text_2 == (char *)-5568LL)
            return result;
    }
    *((uint8 *)pointer_3 - 11) = 0;
    *(uint64 *)result = 0;
    value_6 = 0;
    if (!*((uint8 *)pointer_3 - 10) && *(pointer_3 - 9)) {
        value_1 = (uint32) * (pointer_3 - 2);
        value_2 = *((uint8 *)pointer_3 - 12);
        if ((uint32)value_1) {
            value_3 = (uint32) * (pointer_3 - 1);
            if (value_2)
                result = give_item_and_report(value_1, value_3, pointer_3);
            else
                result = remove_item_and_report(value_1, value_3, pointer_3);
        } else {
            value_4 = *(pointer_3 - 4);
            value_5 = *((uint64 *)pointer_3 - 3);
            if (value_2)
                result = give_player_money(value_4, value_5, &value_6, amount_1);
            else
                result = take_player_money(value_4, value_5);
        }
        if (pointer_1) {
            if (!(uint32)result) {
                result = ++radio_and_sound_int_2a8c30 & 0x7FFFFFFF;
                *pointer_1 = result;
            }
        }
    }
    return result;
}

// Watches the vehicle radio and starts or stops tracks of a script's station. Careful: this C does not know
// where the original gets xmm0_8 from; the ELF uses the exact code.
char update_script_radio_station(int64 arg_1) {
    double amount_1;
    int value_1, current_radio_station, radio_station_tracks, game_tick_time, value_4, value_5;
    bool value_2;
    int64 value_3;
    char *text_1;
    const char *text_2;
    const char *text_3;
    uint64 malloc_2[66];
    uint8 buffer_1[208];
    char buffer_2[128];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    if ((uint32)get_game_tick_time() - radio_and_sound_int_384f48 >= 0x3E8) {
        radio_and_sound_int_384f48 = get_game_tick_time();
        restore_added_stations();
    }
    malloc_2[0] = 1;
    malloc_2[1] = 0;
    value_1 = 0;
    if (*(uint8 *)call_game_native(0x53342055DCF38688LL, malloc_2, 1)) {
        current_radio_station = get_current_radio_station();
        text_1 = 0;
        value_2 = current_radio_station == 0;
        if (current_radio_station) {
            value_3 = (uint32)int_383c70;
            if (int_383c70 > 0) {
                text_1 = (char *)&radio_and_sound_data_383c80;
                while (*(uint32 *)text_1 != current_radio_station) {
                    text_1 += 100;
                    if (!--value_3) {
                        value_2 = 0;
                        goto LABEL_11;
                    }
                }
                value_2 = 0;
            }
        }
    } else {
        value_2 = 1;
        current_radio_station = 0;
    LABEL_11:
        text_1 = 0;
    }
    if (text_1)
        value_1 = current_radio_station;
    if (radio_and_sound_int_384f40 == value_1) {
        LOW8(radio_station_tracks) = radio_and_sound_byte_384f50 == 0;
    } else {
        if (radio_and_sound_int_384f44) {
            text_2 = aAnotherStation;
            if (value_2)
                text_2 = aTheRadioIsOff;
            write_log_line_cc1cc("radio: 0x%08X stops (%s)", radio_and_sound_int_384f40, text_2);
            if (radio_and_sound_int_384f44)
                stop_sound(radio_and_sound_int_384f44);
        }
        LOW8(radio_station_tracks) = 1;
        radio_and_sound_int_384f44 = 0;
        radio_and_sound_int_384f40 = value_1;
        radio_and_sound_int_384f4c = 0;
        radio_and_sound_byte_384f50 = 0;
        radio_and_sound_byte_384f60 = 0;
    }
    if (text_1 && (uint8)radio_station_tracks) {
        if (radio_and_sound_int_384f44) {
            LOW8(radio_station_tracks) = is_sound_playing(radio_and_sound_int_384f44);
            if ((uint8)radio_station_tracks)
                return radio_station_tracks;
            if (radio_and_sound_int_384f44) {
                game_tick_time = get_game_tick_time();
                value_4 = 0;
                if ((uint32)(game_tick_time - radio_and_sound_int_384fc0) < 0x3E8)
                    value_4 = radio_and_sound_int_384f4c + 1;
                radio_and_sound_int_384f4c = value_4;
                if (radio_and_sound_int_384f44)
                    stop_sound(radio_and_sound_int_384f44);
            }
        }
        radio_and_sound_int_384f44 = 0;
        value_5 = radio_and_sound_int_384f4c;
        radio_station_tracks = load_radio_station_tracks(text_1 + 4, &radio_and_sound_byte_384f60, buffer_2, 0);
        radio_and_sound_byte_384f50 = value_5 >= radio_station_tracks;
        if (value_5 < radio_station_tracks) {
            copy_string_bounded_import();
            measure_text_length_import();
            convert_utf8_to_utf16(65001, 0, buffer_1, -1, malloc_2, 260);
            radio_and_sound_int_384fc0 = get_game_tick_time();
            radio_and_sound_int_384f44 = play_sound_file(malloc_2, 0, amount_1);
            if (radio_and_sound_int_384f44) {
                text_3 = aPlays;
            } else {
                ++radio_and_sound_int_384f4c;
                text_3 = aCanTBePlayed;
            }
            LOW8(radio_station_tracks) = write_log_line_cc1cc("radio: %s %s on 0x%08X", buffer_2, text_3, current_radio_station);
        }
    }
    return radio_station_tracks;
}

// Registers a new radio station with id, name and track folder.
int64 add_script_radio_station(uint8 *pointer_1, uint8 *pointer_2, int64 malloc_2, int64 arg_1, int arg_2, int arg_3) {
    uint32 hash_name;
    int64 value_1, hash_name_2, value_5, value_6, value_7;
    int value_3, radio_station_tracks, value_8;
    uint8 *pointer_3;
    char *text_1;
    int64 (*value_2)(char *, uint8 *, uint8 *, uint64);
    const char *text_2;
    char *add_radio_station_2;
    char *add_radio_station_3;
    void (*value_4)(char *, int64, int64, uint64);
    char *text_3;
    uint8 buffer_1[108];
    char *text_4;

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    if (!pointer_1) {
        pointer_3 = &data_15b0c2;
    LABEL_9:
        text_1 = aItTakesAnIdAnd;
        goto LABEL_10;
    }
    pointer_3 = pointer_1;
    if (!pointer_2 || !*pointer_1 || !*pointer_2)
        goto LABEL_9;
    if (!(uint8)is_on_script_thread()) {
        text_1 = aFromAScriptOnl;
        goto LABEL_10;
    }
    if (int_383c70 == 48) {
        text_1 = aNoRoomForAnoth_0;
    LABEL_10:
        hash_name = 0;
        write_log_line_cc1cc(aRadiostationad, pointer_3, text_1);
        return hash_name;
    }
    hash_name = hash_name_if_present(pointer_1);
    if (hash_name && int_383c70 > 0) {
        value_1 = 0;
        while (*(uint32 *)&radio_and_sound_data_383c80[value_1] != hash_name) {
            value_1 += 100;
            if (100LL * (uint32)int_383c70 == value_1)
                goto LABEL_18;
        }
        text_1 = aThereIsAStatio;
        goto LABEL_10;
    }
LABEL_18:
    value_2 = (int64 (*)(char *, uint8 *, uint8 *, uint64))find_script_api_function(aTextlabelset);
    if (value_2) {
        value_3 = value_2(aTextlabelset, pointer_2, pointer_2, hash_name);
        hash_name_2 = hash_name;
        if (!value_3)
            hash_name_2 = 1213500454;
        text_2 = (const char *)&data_15b0c2;
        if (!value_3)
            text_2 = aTheWheelShowsI;
        text_4 = (char *)text_2;
    } else {
        hash_name_2 = 1213500454;
        text_4 = aTheWheelShowsI;
    }
    add_radio_station_2 = add_radio_station(hash_name, hash_name_2);
    if (add_radio_station_2) {
        add_radio_station_3 = add_radio_station_2;
        value_4 = (void (*)(char *, int64, int64, uint64))find_script_api_function(aTextlabelclear);
        if (value_4)
            value_4(aTextlabelclear, hash_name_2, value_5, hash_name);
        hash_name = 0;
        write_log_line_cc1cc("radioStationAdd: %s: %s", pointer_1, add_radio_station_3);
    } else {
        value_6 = int_383c70++;
        value_7 = 100 * value_6;
        text_3 = &radio_and_sound_data_383c80[value_7 + 4];
        *((uint32 *)text_3 - 1) = hash_name;
        *(uint128 *)text_3 = 0;
        *((uint128 *)text_3 + 1) = 0;
        *((uint128 *)text_3 + 2) = 0;
        *((uint128 *)text_3 + 3) = 0;
        *((uint128 *)text_3 + 4) = 0;
        *((uint128 *)text_3 + 5) = 0;
        if (malloc_2 && !(uint8)resolve_windows_path(malloc_2, &radio_and_sound_data_383c80[value_7 + 4]))
            *text_3 = 0;
        value_8 = 0;
        radio_station_tracks = load_radio_station_tracks(text_3, &data_15b0c2, buffer_1, &value_8);
        write_log_line_cc1cc("radioStationAdd: %s (0x%08X) \"%s\", %d tracks%s", pointer_1, hash_name, pointer_2, radio_station_tracks,
                             text_4);
        if (value_8)
            write_log_line_cc1cc("radioStationAdd: %s: %d files are left out, only MP3 and WAV can be played here", pointer_1, value_8);
    }
    return hash_name;
}

// Lists the MP3 and WAV files of a station in name order.
int64 load_radio_station_tracks(uint8 *pointer_1, int64 arg_1, uint8 *pointer_2, uint32 *pointer_3) {
    int64 i, value_2, value_3;
    uint32 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    uint8 buffer_1[120];
    uint8 *pointer_4;
    int buffer_2[11];

    wide_6 = 0;
    wide_5 = 0;
    wide_4 = 0;
    wide_3 = 0;
    wide_2 = 0;
    wide_1 = 0;
    *pointer_2 = 0;
    buffer_2[0] = 0;
    if (!*pointer_1) {
        value_1 = 0;
    LABEL_25:
        copy_string_bounded_import();
        return value_1;
    }
    value_2 = arg_1;
    pointer_4 = pointer_2;
    value_3 = 0;
    do {
        if (!find_next_directory_entry(pointer_1, buffer_2, buffer_1))
            break;
        if (!buffer_1[112]) {
            for (i = 0; i != 4; ++i) {
                if (pointer_3 && has_audio_extension(buffer_1, (int64)radio_and_sound_pointer_1ec438[i]))
                    ++*pointer_3;
            }
            if (has_audio_extension(buffer_1, aMp3) || has_audio_extension(buffer_1, aWav)) {
                if (!(uint8)wide_1 || (int)strstr() < 0)
                    copy_string_bounded_import();
                if ((int)strstr() > 0 && (!*pointer_4 || (int)strstr() < 0))
                    copy_string_bounded_import();
                value_3 = (uint32)(value_3 + 1);
            }
        }
    } while (*pointer_1);
    value_1 = value_3;
    if (!*pointer_4)
        goto LABEL_25;
    return value_1;
}

// Tests whether a file name ends with a given extension.
bool has_audio_extension(int64 arg_1, int64 arg_2) {
    uint64 strlen_2;

    strlen_2 = strlen();
    return strlen_2 > strlen() && (uint32)strstr() == 0;
}

// Removes a script station by its hash and clears its text label.
int64 remove_script_radio_station(int64 arg_1, int64 arg_2) {
    int64 value_1, value_4, value_5, value_6;
    uint32 value_2;
    char *text_1;
    void (*value_3)(char *, int64, int64, uint64);
    uint32 *pointer_1;
    uint32 *pointer_2;

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    if ((uint32)arg_1 && int_383c70 > 0) {
        value_1 = 0;
        while (*(uint32 *)((char *)&radio_and_sound_data_383c80 + value_1) != (uint32)arg_1) {
            value_1 += 100;
            if (100LL * (uint32)int_383c70 == value_1)
                goto LABEL_6;
        }
        value_2 = 0;
        if ((uint8)is_on_script_thread() && (uint8)clear_text_label(arg_1)) {
            if (radio_and_sound_int_384f40 == (uint32)arg_1) {
                if (radio_and_sound_int_384f44)
                    stop_sound(radio_and_sound_int_384f44);
                radio_and_sound_int_384f44 = 0;
                radio_and_sound_int_384f40 = 0;
            }
            text_1 = (char *)&radio_and_sound_data_383c80 + value_1;
            value_3 = (void (*)(char *, int64, int64, uint64))find_script_api_function(aTextlabelclear);
            if (value_3)
                value_3(aTextlabelclear, arg_2, value_4, (uint32)arg_1);
            value_5 = --int_383c70;
            value_6 = 25;
            pointer_1 = text_1;
            pointer_2 = (uint32 *)((char *)&radio_and_sound_data_383c80 + 100 * value_5);
            while (value_6) {
                *pointer_1++ = *pointer_2++;
                --value_6;
            }
            return 1;
        }
    } else {
    LABEL_6:
        is_on_script_thread();
        return 0;
    }
    return value_2;
}

// Probably: finds a script station by hash and passes it a second value.
int64 apply_station_value_by_hash(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int64 value_2;

    value_1 = 0;
    if ((uint8)is_on_script_thread() && (uint32)arg_1 && int_383c70 > 0) {
        value_2 = 0;
        while (*(uint32 *)((char *)&radio_and_sound_data_383c80 + value_2) != (uint32)arg_1) {
            value_2 += 100;
            if (100LL * (uint32)int_383c70 == value_2)
                return 0;
        }
        return (uint8)set_text_label_100440(arg_1, arg_2);
    }
    return value_1;
}

// Tunes the radio to a station and logs why it failed.
int64 tune_radio_station(int64 arg_1) {
    uint32 value_1;
    int64 value_2;
    int64 *pointer_1;
    char *play_radio_station_2;
    char *play_radio_station_3;

    value_1 = 0;
    if ((uint8)is_on_script_thread()) {
        if (LOW32(long_203d40[0]) && (value_2 = long_203d68, value_2 == get_thread_block_pointer()) && LOW8(long_203d40[0]))
            pointer_1 = &long_203d40[24 * (uint32)LOW8(long_203d40[0]) + 20];
        else
            pointer_1 = 0;
        play_radio_station_2 = play_radio_station(arg_1, pointer_1);
        play_radio_station_3 = play_radio_station_2;
        if (play_radio_station_2)
            write_log_line_cc1cc("radioStationTune: 0x%08X: %s", arg_1, play_radio_station_2);
        return play_radio_station_3 == 0;
    }
    return value_1;
}

// Calls a native and returns the current radio station hash. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
int64 get_current_radio_station() {
    int64 value_2;
    uint32 value_1;

    value_1 = 0;
    if ((uint8)is_on_script_thread()) {
        value_2 = 0;
        return *(uint32 *)call_game_native(0x329D4DB2FC4C2D5LL, &value_2, 0);
    }
    return value_1;
}

// Starts a sound file through the common start routine.
int64 play_sound_file(int64 arg_1, int64 arg_2, double amount_1) {
    return play_sound_default((uint16 *)arg_1);
}

// Returns whether a sound id exists and is not paused.
bool is_sound_playing(int arg_1) {
    int64 value_1;

    if (arg_1 <= 0)
        return 0;
    value_1 = 0;
    while (*(uint32 *)&radio_and_sound_data_386d90[value_1] != arg_1) {
        value_1 += 72;
        if (value_1 == 18432)
            return 0;
    }
    return radio_and_sound_data_386d90[value_1 + 50] == 0;
}

// Returns minus one for unknown sounds, else whether it plays.
int64 get_sound_play_state(int arg_1) {
    int64 result, value_1;

    result = 0xFFFFFFFFLL;
    if (arg_1 > 0) {
        value_1 = 0;
        while (*(uint32 *)&radio_and_sound_data_386d90[value_1] != arg_1) {
            value_1 += 72;
            if (value_1 == 18432)
                return result;
        }
        return radio_and_sound_data_386d90[value_1 + 50] ^ 1u;
    }
    return result;
}

// Finds a sound by id and releases its slot.
void *stop_sound(int arg_1) {
    int64 value_1;
    void *result;

    if (arg_1 > 0) {
        value_1 = 0;
        result = &radio_and_sound_data_386d90;
        while (*(uint32 *)((char *)&radio_and_sound_data_386d90 + value_1) != arg_1) {
            value_1 += 72;
            if (value_1 == 18432)
                return result;
        }
        return (void *)release_sound_slot((int64)&radio_and_sound_data_386d90 + value_1);
    }
    return result;
}

// Finds a sound by id and stops it, returning success.
int64 stop_sound_by_id(int arg_1) {
    int64 value_1, value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (arg_1 <= 0)
        return 0;
    value_3 = 0;
    while (*(uint32 *)((char *)&radio_and_sound_data_386d90 + value_3) != arg_1) {
        value_3 += 72;
        if (value_3 == 18432)
            return 0;
    }
    return release_sound_and_succeed(*(int64 *)&arg_1, value_2, value_1, value_3);
}

// Releases a sound slot and returns one. Careful: this C does not know where the original gets rax from; the ELF
// uses the exact code.
int64 release_sound_and_succeed(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    release_sound_slot(arg_4 + value_1);
    return 1;
}

// Probably: only calls one helper and returns its byte.
int64 forward_sound_helper(void) {
    int64 result;

    LOW8(result) = is_sound_note_enabled();
    return result;
}

// Recomputes each sound's volume from distance to the listener. Careful: this C does not know where the original
// gets xmm3_8 from; the ELF uses the exact code.
int64 update_sound_volumes(void) {
    double amount_1, amount_3;
    int64 result, i, value_5, value_6;
    char value_1;
    int value_2, value_3, value_4;
    float amount_2, amount_4, amount_5, amount_6, amount_7;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    result = forward_to_sound_query();
    amount_5 = 0.0;
    value_1 = 0;
    amount_6 = 0.0;
    amount_7 = 0.0;
    for (i = 0; i != 18432; i += 72) {
        if (*(uint32 *)&radio_and_sound_data_386d90[i]) {
            value_2 = *(uint32 *)&radio_and_sound_data_386d90[i + 4];
            if (value_2) {
                LOW8(result) = get_mixer_channel_state(value_2, &value_4);
                if ((uint8)result) {
                    if (!value_4) {
                        result = *(uint64 *)&radio_and_sound_data_386d90[i + 16];
                        if (!result || AT(uint8, result, 6712))
                            result = end_sound_voice((int64)&radio_and_sound_data_386d90[i], value_5);
                    }
                }
            }
            if (radio_and_sound_data_386d90[i + 48] && !radio_and_sound_data_386d90[i + 50]) {
                if ((value_1 & 1) == 0) {
                    value_6 = 0;
                    result = call_game_native(0xF467A691A6ACDFDFLL, &value_6, 0);
                    amount_5 = *(float *)result;
                    amount_6 = AT(float, result, 4);
                    amount_7 = AT(float, result, 8);
                    value_1 = 1;
                }
                amount_2 = fsqrt((float)((float)(amount_7 - *(float *)&radio_and_sound_data_386d90[i + 60]) *
                                         (float)(amount_7 - *(float *)&radio_and_sound_data_386d90[i + 60])) +
                                 (float)((float)((float)(amount_5 - *(float *)&radio_and_sound_data_386d90[i + 52]) *
                                                 (float)(amount_5 - *(float *)&radio_and_sound_data_386d90[i + 52])) +
                                         (float)((float)(amount_6 - *(float *)&radio_and_sound_data_386d90[i + 56]) *
                                                 (float)(amount_6 - *(float *)&radio_and_sound_data_386d90[i + 56]))));
                *(uint64 *)&amount_3 = *(uint32 *)&radio_and_sound_data_386d90[i + 32];
                amount_4 = 0.0;
                if (*(float *)&amount_3 > amount_2)
                    amount_4 = (float)(*(float *)&int_16c594 - (float)(amount_2 / *(float *)&amount_3)) *
                               *(float *)&radio_and_sound_data_386d90[i + 24];
                *(float *)&radio_and_sound_data_386d90[i + 28] = amount_4;
                value_3 = *(uint32 *)&radio_and_sound_data_386d90[i + 4];
                if (value_3)
                    LOW8(result) = set_mixer_channel_volume(value_3, amount_4, amount_4, amount_3, amount_1);
            }
        }
    }
    return result;
}

extern _UNKNOWN inside_89146;

// Clears the last error and starts a sound with default options. Careful: it goes on inside of another function,
// and this C does not show what it hands over; the ELF uses the exact code.
int64 play_sound_default(uint16 *pointer_1) {
    int value_1;
    double amount_1, amount_2, amount_3;
    int128 *pointer_2;

    // Never set in the original either: leftovers of the registers.
    memset_zero(pointer_2);
    value_1 = 0;
    amount_1 = 0;
    amount_2 = 0;
    amount_3 = 0;
    radio_and_sound_pointer_1ec8b8 = &data_15b0c2;
    if (!pointer_1 || !*pointer_1)
        continue_at(inside_89146);
    return start_sound(pointer_1, value_1, pointer_2, amount_1, amount_2, amount_3);
}

// Checks the file and range and fills a free sound slot.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/radio_and_sound.s.
int64 start_sound(int64 malloc_2, int arg_1, int128 *pointer_1, double amount_1, double amount_2, double amount_3) {
    int64 result, i, j;
    Vec128 vector_1;
    char forward_two_argument_call_2;
    uint32 value_1, value_2;
    int128 wide_1;
    float amount_4;
    int32 value_3;
    char *text_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint32 *pointer_4;
    char *sound_buffer;
    char *sound_buffer_2;
    char buffer_1[96];
    int64 buffer_2[3];

    value_3 = LOW32(amount_1);
    amount_4 = *(float *)&amount_2;
    if (!(uint8)translate_windows_path(malloc_2, buffer_1, 0x60u) || !find_file_info(buffer_1, buffer_2)) {
        text_1 = aNoSuchFile;
        goto LABEL_7;
    }
    if (pointer_1 && amount_4 <= 0.0) {
        text_1 = aTheRangeMustBe;
    LABEL_7:
        radio_and_sound_pointer_1ec8b8 = text_1;
        return 0;
    }
    if (!is_sound_note_enabled()) {
        text_1 = aNoSoundDevice;
        goto LABEL_7;
    }
    pointer_2 = 0;
    for (i = 0; i != 18432; i += 72) {
        pointer_3 = pointer_2;
        pointer_2 = &radio_and_sound_data_386d90[i];
        if (pointer_3)
            pointer_2 = pointer_3;
        if (*(uint32 *)&radio_and_sound_data_386d90[i])
            pointer_2 = pointer_3;
    }
    for (j = 0; j != 18432; j += 72) {
        pointer_4 = &radio_and_sound_data_386d90[j];
        if (!pointer_2) {
            if (!radio_and_sound_data_386d90[j + 50])
                pointer_4 = 0;
        LABEL_24:
            pointer_2 = pointer_4;
            continue;
        }
        if (*(uint32 *)pointer_2 && radio_and_sound_data_386d90[j + 50] && (!pointer_2[50] || *pointer_4 < *(uint32 *)pointer_2))
            goto LABEL_24;
    }
    if (!pointer_2 || (sound_buffer = acquire_sound_buffer(buffer_1, buffer_2), vector_1.m128_i32[0] = value_3, !sound_buffer)) {
        text_1 = aTooManySounds;
        goto LABEL_7;
    }
    sound_buffer_2 = sound_buffer;
    if (!radio_and_sound_byte_38b590) {
        forward_two_argument_call_2 = forward_two_argument_call(run_sound_decode_thread, 1);
        vector_1.m128_i32[0] = value_3;
        radio_and_sound_byte_38b590 = forward_two_argument_call_2;
        if (!forward_two_argument_call_2) {
            text_1 = aNoThreadToDeco;
            goto LABEL_7;
        }
    }
    ++*((uint32 *)sound_buffer_2 + 51);
    if (*(uint32 *)pointer_2) {
        release_sound_slot(pointer_2);
        vector_1.m128_i32[0] = value_3;
    }
    result = (uint32)++radio_and_sound_int_38b594;
    value_1 = 0;
    value_2 = mm_cmplt_ss((Vec128)0LL, vector_1).m128_u32[0] & AS_UINT32(fminf(vector_1.m128_f32[0], *(float *)&int_16c594));
    if (pointer_1) {
        wide_1 = *pointer_1;
    } else {
        wide_1 = 0;
        value_1 = value_2;
    }
    *(uint32 *)pointer_2 = result;
    *((uint32 *)pointer_2 + 1) = 0;
    *((uint64 *)pointer_2 + 1) = sound_buffer_2;
    *((uint64 *)pointer_2 + 2) = 0;
    *((uint32 *)pointer_2 + 6) = value_2;
    *((float *)pointer_2 + 8) = amount_4;
    *((uint64 *)pointer_2 + 5) = 0;
    pointer_2[48] = pointer_1 != 0;
    pointer_2[49] = arg_1 != 0;
    pointer_2[50] = 0;
    AT(uint128, pointer_2, 52) = wide_1;
    *((uint32 *)pointer_2 + 7) = value_1;
    return result;
}
#endif

// Finds a cached decoded sound or takes a free cache slot.
char *acquire_sound_buffer(const char *text_1, int64 *pointer_1) {
    int64 value_1, value_2, value_3, value_5, value_6;
    int value_4, strcmp_2;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;

    value_1 = *pointer_1;
    value_2 = pointer_1[1];
    text_2 = 0;
    value_3 = 0;
    text_3 = 0;
    value_6 = value_2;
    do {
        value_4 = *(uint32 *)((char *)&radio_and_sound_data_38b5a0 + value_3 + 208);
        if (value_4) {
            if (*(uint64 *)((char *)&radio_and_sound_data_38b5a0 + value_3 + 96) == value_1 &&
                *(uint64 *)((char *)&radio_and_sound_data_38b5a0 + value_3 + 104) == value_2) {
                text_4 = text_2;
                text_5 = text_3;
                value_5 = value_1;
                strcmp_2 = strcmp();
                value_2 = value_6;
                value_1 = value_5;
                text_3 = text_5;
                text_2 = text_4;
                if (!strcmp_2) {
                    ++radio_and_sound_int_38eba0;
                    text_2 = (char *)&radio_and_sound_data_38b5a0 + value_3;
                    *(uint32 *)((char *)&radio_and_sound_data_38b5a0 + value_3 + 148) = radio_and_sound_int_38eba0;
                    return text_2;
                }
            }
            if (value_4 != 1 && !*(uint32 *)((char *)&radio_and_sound_data_38b5a0 + value_3 + 204) &&
                (!text_3 || *(uint32 *)((char *)&radio_and_sound_data_38b5a0 + value_3 + 148) < *((uint32 *)text_3 + 37)))
                text_3 = (char *)&radio_and_sound_data_38b5a0 + value_3;
        } else if (!text_2) {
            text_2 = (char *)&radio_and_sound_data_38b5a0 + value_3;
        }
        value_3 += 216;
    } while (value_3 != 13824);
    if (!text_2 && text_3) {
        text_2 = text_3;
        free();
        memset();
    LABEL_18:
        measure_text_length_import();
        *((uint128 *)text_2 + 6) = *(uint128 *)pointer_1;
        *((uint32 *)text_2 + 37) = ++radio_and_sound_int_38eba0;
        *((uint32 *)text_2 + 52) = 1;
        return text_2;
    }
    if (text_2)
        goto LABEL_18;
    return 0;
}

// Thread that reads and decodes WAV or MP3 files. Careful: this C does not know where the original gets xmm2_8,
// xmm3_8 from; the ELF uses the exact code.
void __noreturn run_sound_decode_thread(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int arg_5, int arg_6, double amount_1) {
    double amount_2, amount_3;
    int64 value_1, value_5, value_6, value_7, value_8;
    uint64 value_2, value_3, malloc_2, malloc_3;
    char mp3dec_iterate_start_info_2;
    int value_4, mixer_channel;
    char *text_1;
    uint8 *whole_file;
    const char *text_2;
    char *text_3;
    int128 buffer_1[6];
    char *text_4;
    uint64 buffer_2[6];

    // Never set in the original either: leftovers of the registers.
    amount_2 = 0;
    amount_3 = 0;
    text_1 = (char *)&radio_and_sound_data_38b5a0;
    value_1 = 0;
LABEL_2:
    while (2) {
        if (*((uint32 *)text_1 + 52) != 1)
            goto LABEL_15;
        copy_memory(buffer_1, text_1, sizeof(buffer_1));
        buffer_2[0] = 0;
        if (*((uint64 *)text_1 + 12) >= 0x2000001u) {
            *((uint64 *)text_1 + 14) = 0;
            text_2 = aIsOver32Mb;
        } else {
            whole_file = (uint8 *)load_whole_file(buffer_1, buffer_2);
            value_2 = *((uint64 *)text_1 + 12);
            *((uint64 *)text_1 + 14) = whole_file;
            text_2 = aIsOver32Mb;
            if (value_2 <= 0x2000000) {
                text_2 = aCouldNotBeRead;
                if (whole_file) {
                    value_3 = buffer_2[0];
                    text_4 = text_1 + 120;
                    if ((uint8)parse_wav_file(whole_file, buffer_2[0], (int64)(text_1 + 120), (uint64 *)text_1 + 17,
                                              (uint32 *)text_1 + 36)) {
                    LABEL_12:
                        *((uint32 *)text_1 + 52) = 2;
                    LABEL_15:
                        text_1 = (char *)&radio_and_sound_data_38b5a0 + value_1 + 216;
                        value_1 += 216;
                        if (value_1 != 13824)
                            continue;
                        value_5 = 0;
                        while (1) {
                            if (*(uint64 *)&radio_and_sound_data_386d90[value_5 + 16]) {
                                stream_mp3_to_voice((int64)&radio_and_sound_data_386d90[value_5]);
                            } else {
                                if (!*(uint32 *)&radio_and_sound_data_386d90[value_5])
                                    goto LABEL_19;
                                if (*(uint32 *)&radio_and_sound_data_386d90[value_5 + 4])
                                    goto LABEL_19;
                                if (radio_and_sound_data_386d90[value_5 + 50])
                                    goto LABEL_19;
                                value_6 = *(uint64 *)&radio_and_sound_data_386d90[value_5 + 8];
                                if (AT(int, value_6, 208) < 2)
                                    goto LABEL_19;
                                if (AT(uint32, value_6, 208) == 2) {
                                    mixer_channel = open_mixer_channel(value_6 + 120, amount_1);
                                    *(uint32 *)&radio_and_sound_data_386d90[value_5 + 4] = mixer_channel;
                                    if (mixer_channel) {
                                        *(uint64 *)&amount_1 = *(uint32 *)&radio_and_sound_data_386d90[value_5 + 28];
                                        set_mixer_channel_volume(mixer_channel, *(float *)&amount_1,
                                                                 *(float *)&radio_and_sound_data_386d90[value_5 + 28], amount_2, amount_3);
                                        value_7 = AT(uint64, value_6, 136);
                                        if (value_7) {
                                            amount_1 = 0.0;
                                            *(int128 *)((char *)&buffer_1[1] + 8) = 0;
                                            *(int128 *)((char *)buffer_1 + 8) = 0;
                                            *((uint64 *)&buffer_1[2] + 1) = 0;
                                            *(uint64 *)&buffer_1[0] = value_7;
                                            HIGH32(buffer_1[0]) = AT(uint32, value_6, 144);
                                            DWORD2(buffer_1[1]) = -(char)radio_and_sound_data_386d90[value_5 + 49];
                                            queue_mixer_buffer(*(uint32 *)&radio_and_sound_data_386d90[value_5 + 4], buffer_1);
                                        LABEL_37:
                                            set_mixer_channel_playing(*(uint32 *)&radio_and_sound_data_386d90[value_5 + 4], 1);
                                            goto LABEL_19;
                                        }
                                        value_8 = AT(uint32, value_6, 144) / 0x900u + 2;
                                        if (AT(uint32, value_6, 144) >= 0x1A700uLL)
                                            value_8 = 48;
                                        if (radio_and_sound_data_386d90[value_5 + 49])
                                            value_8 = 48;
                                        malloc_2 = malloc(4608 * value_8 * AT(uint16, value_6, 124) + 6728);
                                        if (malloc_2) {
                                            malloc_3 = malloc_2;
                                            memset();
                                            AT(uint32, malloc_3, 6696) = value_8;
                                            AT(uint64, malloc_3, 6720) = malloc_3 + 6728;
                                            *(uint64 *)&radio_and_sound_data_386d90[value_5 + 16] = malloc_3;
                                            stream_mp3_to_voice((int64)&radio_and_sound_data_386d90[value_5]);
                                            goto LABEL_37;
                                        }
                                        *(uint64 *)&radio_and_sound_data_386d90[value_5 + 16] = 0;
                                        write_log_line_cc1cc("sound %s: no memory to unpack it", (const char *)value_6);
                                    }
                                } else {
                                    *(uint32 *)&radio_and_sound_data_386d90[value_5 + 4] = 0;
                                }
                                end_sound_voice((int64)&radio_and_sound_data_386d90[value_5], 0);
                            }
                        LABEL_19:
                            value_5 += 72;
                            if (value_5 == 18432) {
                                sleep_or_keep_waiting(15);
                                text_1 = (char *)&radio_and_sound_data_38b5a0;
                                value_1 = 0;
                                goto LABEL_2;
                            }
                        }
                    }
                    mp3dec_iterate_start_info_2 = mp3dec_iterate_start_info(whole_file, value_3, text_1 + 152);
                    text_2 = aIsNoWavOrMp3Th;
                    if (mp3dec_iterate_start_info_2) {
                        text_3 = text_4;
                        *((uint32 *)text_4 + 2) = *((uint32 *)text_1 + 44);
                        *(uint64 *)text_3 = *((uint64 *)text_1 + 21);
                        value_4 = *((uint32 *)text_1 + 48);
                        *((uint32 *)text_1 + 36) = *((uint32 *)text_1 + 47);
                        if (value_4)
                            write_log_line_cc1cc("sound %s: broken MP3, %u bytes are no sound and are skipped", text_1, value_4);
                        if (*((uint32 *)text_1 + 49))
                            write_log_line_cc1cc("sound %s: MP3 cut off, %u ms are missing", text_1,
                                                 1000 * (uint64) * ((uint32 *)text_1 + 49) / *((uint32 *)text_1 + 30));
                        goto LABEL_12;
                    }
                }
            }
        }
        break;
    }
    *((uint32 *)text_1 + 52) = 3;
    write_log_line_cc1cc("sound %s: %s", text_1, text_2);
    free();
    *((uint64 *)text_1 + 14) = 0;
    goto LABEL_15;
}

// Closes the voice, drops the buffer and clears a sound slot.
int64 release_sound_slot(int64 arg_1) {
    int value_1;
    int64 result, value_2;

    value_1 = AT(uint32, arg_1, 4);
    if (value_1)
        close_mixer_channel(value_1);
    result = free();
    value_2 = AT(uint64, arg_1, 8);
    if (value_2)
        result = release_sound_buffer(value_2);
    AT(uint128, arg_1, 48) = 0;
    AT(uint128, arg_1, 32) = 0;
    AT(uint128, arg_1, 16) = 0;
    *(uint128 *)arg_1 = 0;
    AT(uint64, arg_1, 64) = 0;
    return result;
}

// Closes a sound's voice and buffer and marks it finished.
int64 end_sound_voice(int64 arg_1, int64 arg_2) {
    int value_1;
    int64 result, value_2;

    value_1 = AT(uint32, arg_1, 4);
    if (value_1)
        close_mixer_channel(value_1);
    result = free();
    value_2 = AT(uint64, arg_1, 8);
    if (value_2)
        result = release_sound_buffer(value_2);
    AT(uint128, arg_1, 4) = 0;
    AT(uint32, arg_1, 20) = 0;
    AT(uint8, arg_1, 50) = 1;
    AT(uint64, arg_1, 40) = arg_2;
    return result;
}

// Lowers a buffer's use count and frees large ones at zero.
int64 release_sound_buffer(int64 arg_1) {
    int64 result;

    result = AT(uint32, arg_1, 204);
    AT(uint32, arg_1, 204) = result - 1;
    if ((int)result <= 1) {
        result = AT(uint32, arg_1, 208);
        if ((uint32)result == 3 || (uint32)result == 2 && AT(uint64, arg_1, 96) >= 0x100001u) {
            free();
            return memset();
        }
    }
    return result;
}

// Script function that plays a sound file.
int64 PC_CALL audioPlay(int64 arg_1, int64 arg_2, int64 arg_3) {
    return play_sound_default((uint16 *)arg_1);
}

// Script function that plays a sound at a position.
int64 PC_CALL audioPlayAt(int64 arg_1, int64 arg_2, double amount_1, double amount_2) {
    return play_sound_default((uint16 *)arg_1);
}

// Script function that moves a positioned sound.
int64 audioMove(int64 arg_1, int64 arg_2, uint64 *pointer_1, int arg_3, double amount_1, double amount_2) {
    int64 result, value_1;
    Vec128 vector_1, vector_2;

    result = 0;
    if (arg_3 > 0) {
        vector_1 = (Vec128)*pointer_1;
        vector_2 = (Vec128)pointer_1[1];
        value_1 = 60;
        while (*(uint32 *)&radio_and_sound_data_386d90[value_1 - 60] != arg_3) {
            value_1 += 72;
            if (value_1 == 18492)
                return result;
        }
        if (radio_and_sound_data_386d90[value_1 - 12]) {
            *(Vec128 *)&radio_and_sound_data_386d90[value_1 - 8] = mm_movelh_ps(vector_1, vector_2);
            return 1;
        }
    }
    return result;
}

// Script function that sets a sound's volume.
int64 PC_CALL audioVolume(int64 arg_1, double amount_1, double amount_2, double amount_3) {
    int64 value_1;
    uint32 value_2;
    double fminf_2;
    float amount_4;

    if ((int)arg_1 <= 0) {
        return 0;
    } else {
        value_1 = 0;
        while (*(uint32 *)&radio_and_sound_data_386d90[value_1] != (uint32)arg_1) {
            value_1 += 72;
            if (value_1 == 18432)
                return 0;
        }
        HIGH32(fminf_2) = HIGH32(amount_1);
        *(float *)&fminf_2 = AS(float, fminf(AS(vec_f4, *(float *)&amount_1), AS(vec_f4, *(float *)&int_16c594)));
        LOW32(amount_4) = mm_cmplt_ss((Vec128)0LL, *(Vec128 *)&amount_1).m128_u32[0] & LOW32(fminf_2);
        *(float *)&radio_and_sound_data_386d90[value_1 + 24] = amount_4;
        value_2 = 1;
        if (!radio_and_sound_data_386d90[value_1 + 48]) {
            *(float *)&radio_and_sound_data_386d90[value_1 + 28] = amount_4;
            set_mixer_channel_volume(*(uint32 *)&radio_and_sound_data_386d90[value_1 + 4], amount_4, amount_4, fminf_2, amount_3);
        }
    }
    return value_2;
}

// Returns a sound's position, length and volume.
int64 get_sound_info(int arg_1, uint64 *pointer_1, uint32 *pointer_2, double amount_1) {
    int64 value_1, value_4, value_5;
    int value_2, value_3;

    value_1 = 0;
    while (*(uint32 *)&radio_and_sound_data_386d90[value_1] != arg_1) {
        value_1 += 72;
        if (value_1 == 18432)
            return 0;
    }
    value_3 = 0;
    value_4 = *(uint64 *)&radio_and_sound_data_386d90[value_1 + 40];
    value_5 = 0;
    value_2 = *(uint32 *)&radio_and_sound_data_386d90[value_1 + 4];
    if (value_2)
        get_mixer_channel_state(value_2, &value_3);
    if (pointer_1)
        *pointer_1 = value_4;
    if (pointer_2)
        *pointer_2 = *(uint32 *)&radio_and_sound_data_386d90[value_1 + 28];
    return 1;
}

// Copies the last sound error into a caller's buffer.
int64 get_sound_error_text(int64 arg_1, uint32 arg_2) {
    return copy_text_to_buffer(radio_and_sound_pointer_1ec8b8, arg_1, arg_2);
}

// Reads a wave format description into a sound format record.
int64 parse_wave_format(uint16 *pointer_1, int64 arg_1) {
    uint16 value_1, value_3, value_4;
    int value_2;
    int64 result;
    uint16 *pointer_2;

    if (!pointer_1)
        return 0;
    value_1 = *pointer_1;
    if (*pointer_1 == 0xFFFE) {
        pointer_2 = pointer_1 + 12;
        if (pointer_1[8] < 0x16u)
            pointer_2 = pointer_1;
        value_1 = *pointer_2;
    }
    value_2 = *((uint32 *)pointer_1 + 1);
    value_3 = pointer_1[1];
    value_4 = pointer_1[7];
    *(uint32 *)arg_1 = value_2;
    AT(uint16, arg_1, 4) = value_3;
    AT(uint16, arg_1, 6) = value_4;
    AT(uint8, arg_1, 8) = value_1 == 3;
    if ((value_1 | 2) != 3)
        return 0;
    LOW8(result) = is_wave_format_supported(arg_1);
    return result;
}

// Starts once per object a thread that tells the mod about sound.
int64 start_sound_notify_thread(int64 arg_1) {
    int64 i, result;

    for (i = 0; i != 32; i += 8) {
        result = *(uint64 *)((char *)&radio_and_sound_data_3e25d0 + i);
        if (result == arg_1)
            break;
        if (!result) {
            result = create_mod_thread(run_sound_notify_loop, arg_1, 0);
            if (!result)
                return write_log_line_cc1cc(aSoundNoThreadT);
            *(uint64 *)((char *)&radio_and_sound_data_3e25d0 + i) = arg_1;
            return result;
        }
    }
    return result;
}

// Waits forever and calls the sound notify routine of an object.
void __noreturn PC_CALL run_sound_notify_loop(int64 arg_1, int64 arg_2, int64 arg_3, int64 *pointer_1) {
    int64 value_1;

    while (1) {
        do
            value_1 = *pointer_1;
        while (!(uint8)wait_until_condition_true(*pointer_1, 0, 0xFFFFFFFFLL));
        (*(void (**)(int64))((char *)0x8LL + (uint64)pointer_1))(value_1);
    }
}

// Returns the table of sound functions.
char ***get_sound_export_table(void) {
    return &radio_and_sound_pointer_1f7938;
}

// Opens a wave output device for a given format. Careful: this C does not know where the original gets xmm0_8
// from; the ELF uses the exact code.
int64 waveOutOpen(uint64 *pointer_1, int arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int arg_5) {
    double amount_1;
    uint32 value_1;
    int64 value_2;
    int mixer_channel, value_3;
    uint16 value_4, value_5;
    char *text_1;
    uint8 buffer_1[4];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    value_1 = 2;
    if ((uint32)(arg_1 - 1) >= 0xFFFFFFFE) {
        value_1 = 32;
        if ((uint8)parse_wave_format((uint16 *)arg_2, buffer_1)) {
            if (is_sound_note_enabled()) {
                value_1 = 0;
                if ((arg_5 & 1) == 0) {
                    if (pointer_1) {
                        value_2 = 0;
                        while (*(uint32 *)((char *)&radio_and_sound_data_3e25f0 + value_2)) {
                            value_2 += 40;
                            if (value_2 == 640)
                                goto LABEL_15;
                        }
                        mixer_channel = open_mixer_channel(buffer_1, amount_1);
                        if (mixer_channel) {
                            value_3 = value_4 * (value_5 >> 3);
                            *(uint32 *)((char *)&radio_and_sound_data_3e25f0 + value_2) = mixer_channel;
                            *(uint32 *)((char *)&radio_and_sound_data_3e25f0 + value_2 + 4) = value_3;
                            *(uint32 *)((char *)&radio_and_sound_data_3e25f0 + value_2 + 8) = (uint32)0x70000LL & arg_5;
                            *(uint64 *)((char *)&radio_and_sound_data_3e25f0 + value_2 + 16) = arg_3;
                            *(uint64 *)((char *)&radio_and_sound_data_3e25f0 + value_2 + 24) = arg_4;
                            *(uint32 *)((char *)&radio_and_sound_data_3e25f0 + value_2 + 32) = -1;
                            text_1 = (char *)&radio_and_sound_data_3e25f0 + value_2;
                            *pointer_1 = (char *)&radio_and_sound_data_3e25f0 + value_2;
                            set_mixer_channel_playing(mixer_channel, 1);
                            start_sound_notify_thread(&radio_and_sound_data_1f7a40);
                            value_1 = 0;
                            notify_wave_out_client(text_1, 0x3BBu, 0);
                            return value_1;
                        }
                    LABEL_15:
                        *pointer_1 = 0;
                        return 7;
                    } else {
                        return 11;
                    }
                }
            } else {
                value_1 = 6;
                if (pointer_1)
                    *pointer_1 = 0;
            }
        }
    }
    return value_1;
}

// Tells the mod of a wave event by callback, event or window message.
int64 notify_wave_out_client(int64 arg_1, uint32 arg_2, int64 arg_3) {
    uint32 current_caller_mod;
    int64 current_caller_mod_2, value_2, value_4;
    int value_1;
    void (*value_3)(char *, int64, int64, int64);
    void (*value_5)(char *, int64, uint64, int64, int64, int64);
    int buffer_1[9];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    current_caller_mod = find_current_caller_mod();
    current_caller_mod_2 = current_caller_mod;
    enter_mod_context(buffer_1, current_caller_mod, 8);
    value_1 = AT(uint32, arg_1, 8);
    if (value_1 == 196608) {
        (*(void (**)(int *, int64, uint64, int64, uint64, int64))(arg_1 + 16))(buffer_1, current_caller_mod_2, arg_2, arg_1,
                                                                               AT(uint64, arg_1, 24), arg_3);
        value_1 = AT(uint32, arg_1, 8);
    }
    value_2 = AT(uint64, arg_1, 16);
    if (value_1 == 327680) {
        value_3 = (void (*)(char *, int64, int64, int64))find_builtin_windows_function(aSetevent);
        value_3(aSetevent, current_caller_mod_2, value_4, value_2);
        value_1 = AT(uint32, arg_1, 8);
    }
    if (value_1 == (uint32)0x10000LL) {
        value_5 = (void (*)(char *, int64, uint64, int64, int64, int64))find_builtin_windows_function(aPostmessagew);
        value_5(aPostmessagew, current_caller_mod_2, arg_2, value_2, arg_1, arg_3);
    }
    return leave_mod_context(buffer_1);
}

// Reports whether any open wave device still plays.
char is_any_wave_out_busy(void) {
    int64 value_1;
    int value_2;

    value_1 = 0;
    while (1) {
        value_2 = *(uint32 *)((char *)&radio_and_sound_data_3e25f0 + value_1);
        if (value_2) {
            if (has_finished_mixer_buffers(value_2))
                break;
        }
        value_1 += 40;
        if (value_1 == 640)
            return 0;
    }
    return 1;
}

// Reports finished buffers for every open wave device.
int64 deliver_all_finished_wave_buffers(void) {
    int64 value_1, result;
    uint32 *pointer_1;

    value_1 = 0;
    pointer_1 = (uint32 *)&radio_and_sound_data_3e25f0;
    do {
        do {
            if (!*(uint32 *)((char *)&radio_and_sound_data_3e25f0 + value_1))
                break;
            result = deliver_finished_wave_buffer(pointer_1);
        } while ((uint8)result);
        pointer_1 = (uint32 *)((char *)&radio_and_sound_data_3e25f0 + value_1 + 40);
        value_1 += 40;
    } while (value_1 != 640);
    return result;
}

// Takes one finished buffer, marks it done and notifies the mod.
int64 deliver_finished_wave_buffer(uint32 *pointer_1) {
    uint32 value_1, value_2;
    int64 value_3;
    int64 buffer_1[3];

    LOW8(value_1) = pop_finished_mixer_buffer(*pointer_1, buffer_1);
    value_2 = value_1;
    if ((uint8)value_1) {
        value_3 = buffer_1[0];
        *(uint32 *)(buffer_1[0] + 24) = *(uint32 *)(buffer_1[0] + 24) & 0xFFFFFFEE | 1;
        notify_wave_out_client(pointer_1, 0x3BDu, value_3);
    }
    return value_2;
}

// Marks a wave buffer header as prepared.
int64 waveOutPrepareHeader(uint32 *pointer_1, int64 arg_1, uint32 arg_2) {
    int64 value_1, result;

    value_1 = 0;
    while ((uint32 *)((char *)&radio_and_sound_data_3e25f0 + value_1) != pointer_1 || !*pointer_1) {
        value_1 += 40;
        if (value_1 == 640)
            return 5;
    }
    result = 11;
    if (arg_1) {
        if (arg_2 >= 0x28) {
            AT(uint32, arg_1, 24) = AT(uint32, arg_1, 24) & 0xFFFFFFEC | 2;
            return 0;
        }
    }
    return result;
}

// Clears the prepared mark unless the buffer still plays.
int64 waveOutUnprepareHeader(uint32 *pointer_1, int64 arg_1) {
    int64 value_1, result;
    int value_2;

    value_1 = 0;
    while ((uint32 *)((char *)&radio_and_sound_data_3e25f0 + value_1) != pointer_1 || !*pointer_1) {
        value_1 += 40;
        if (value_1 == 640)
            return 5;
    }
    if (!arg_1)
        return 11;
    value_2 = AT(uint32, arg_1, 24);
    result = 33;
    if ((value_2 & 0x10) == 0) {
        AT(uint32, arg_1, 24) = value_2 & 0xFFFFFFED;
        return 0;
    }
    return result;
}

// Queues a prepared wave buffer for playing.
int64 waveOutWrite(uint32 *pointer_1, int64 *pointer_2) {
    int64 value_1, result, value_4, value_8, value_9;
    uint32 value_2, value_5, value_6, value_7;
    int value_3;
    char queue_mixer_buffer_2;
    int128 wide_1, wide_2;

    value_1 = 0;
    while (1) {
        if ((uint32 *)((char *)&radio_and_sound_data_3e25f0 + value_1) == pointer_1) {
            value_2 = *pointer_1;
            if (*pointer_1)
                break;
        }
        value_1 += 40;
        if (value_1 == 640)
            return 5;
    }
    if (!pointer_2)
        return 11;
    value_3 = *((uint32 *)pointer_2 + 6);
    result = 34;
    if ((value_3 & 2) != 0) {
        result = 33;
        if ((value_3 & 0x10) == 0) {
            wide_2 = 0;
            wide_1 = 0;
            value_9 = 0;
            value_4 = *pointer_2;
            value_8 = *pointer_2;
            value_5 = *((uint32 *)pointer_2 + 2);
            value_6 = pointer_1[1];
            DWORD1(wide_1) = *((uint32 *)pointer_2 + 2) / value_6;
            *((uint64 *)&wide_2 + 1) = pointer_2;
            if ((~(uint8)value_3 & 0xC) == 0) {
                value_7 = *((uint32 *)pointer_2 + 7);
                if (value_7 >= 2)
                    LOW32(wide_2) = value_7 - 1;
            }
            if (value_4) {
                if (value_6 <= value_5) {
                    *((uint32 *)pointer_2 + 6) = value_3 & 0xFFFFFFEE | 0x10;
                    queue_mixer_buffer_2 = queue_mixer_buffer(value_2, (int128 *)&value_8);
                    result = 0;
                    if (!queue_mixer_buffer_2) {
                        *((uint8 *)pointer_2 + 24) &= ~0x10u;
                        return 7;
                    }
                } else {
                    *((uint32 *)pointer_2 + 6) = value_3 | 1;
                    notify_wave_out_client(pointer_1, 0x3BDu, pointer_2);
                    return 0;
                }
                return result;
            }
            return 11;
        }
    }
    return result;
}

// Stops a wave device and returns all its buffers.
int64 waveOutReset(uint32 *pointer_1) {
    int64 value_1;
    uint32 value_2;

    value_1 = 0;
    while ((uint32 *)((char *)&radio_and_sound_data_3e25f0 + value_1) != pointer_1 || !*pointer_1) {
        value_1 += 40;
        if (value_1 == 640)
            return 5;
    }
    value_2 = 0;
    set_mixer_channel_playing(*pointer_1, 0);
    flush_mixer_channel(*pointer_1);
    while (*pointer_1) {
        if (!(uint8)deliver_finished_wave_buffer(pointer_1)) {
            value_2 = *pointer_1;
            break;
        }
    }
    set_mixer_channel_playing(value_2, 1);
    return 0;
}

// Closes a wave device when nothing is playing.
int64 waveOutClose(uint32 *pointer_1) {
    int64 value_1;
    uint32 value_2, value_3;
    uint32 buffer_1[10];

    value_1 = 0;
    while ((uint32 *)((char *)&radio_and_sound_data_3e25f0 + value_1) != pointer_1 || !*pointer_1) {
        value_1 += 40;
        if (value_1 == 640)
            return 5;
    }
    if (!get_mixer_channel_state(*pointer_1, buffer_1) || (value_2 = 33, !buffer_1[0])) {
        do {
            value_2 = 0;
            if (!*pointer_1) {
                value_3 = 0;
                goto LABEL_14;
            }
        } while ((uint8)deliver_finished_wave_buffer(pointer_1));
        value_3 = *pointer_1;
    LABEL_14:
        close_mixer_channel(value_3);
        notify_wave_out_client(pointer_1, 0x3BCu, 0);
        *((uint128 *)pointer_1 + 1) = 0;
        *(uint128 *)pointer_1 = 0;
        *((uint64 *)pointer_1 + 4) = 0;
    }
    return value_2;
}

// Pauses the voice of a wave device.
int64 waveOutPause(uint32 *pointer_1) {
    int64 value_1;
    uint32 value_2;

    value_1 = 0;
    while ((uint32 *)((char *)&radio_and_sound_data_3e25f0 + value_1) != pointer_1 || !*pointer_1) {
        value_1 += 40;
        if (value_1 == 640)
            return 5;
    }
    value_2 = 0;
    set_mixer_channel_playing(*pointer_1, 0);
    return value_2;
}

// Checks the device and resumes it.
int64 waveOutRestart(uint32 *pointer_1, int64 arg_1) {
    int64 value_1;

    value_1 = 0;
    while ((uint32 *)((char *)&radio_and_sound_data_3e25f0 + value_1) != pointer_1 || !*pointer_1) {
        value_1 += 40;
        if (value_1 == 640)
            return 5;
    }
    return resume_wave_out_voice();
}

// Resumes a paused voice. Careful: this C does not know where the original gets eax from; the ELF uses the exact
// code.
int64 resume_wave_out_voice() {
    int value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    set_mixer_channel_playing(value_1, 1);
    return 0;
}

// Checks the device and sets its volume. Careful: this C does not know where the original gets xmm0_8, xmm1_8,
// xmm2_8, xmm3_8 from; the ELF uses the exact code.
int64 waveOutSetVolume(uint32 *pointer_1, int64 arg_1) {
    double amount_1, amount_2, amount_3, amount_4;
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    amount_2 = 0;
    amount_3 = 0;
    amount_4 = 0;
    value_1 = 0;
    while ((uint32 *)((char *)&radio_and_sound_data_3e25f0 + value_1) != pointer_1 || !*pointer_1) {
        value_1 += 40;
        if (value_1 == 640)
            return 5;
    }
    return apply_wave_out_volume(pointer_1, arg_1, amount_1, amount_2, amount_3, amount_4);
}

// Stores the volume and applies left and right levels to the voice. Careful: this C does not know where the
// original gets eax from; the ELF uses the exact code.
int64 apply_wave_out_volume(int64 arg_1, uint32 arg_2, double amount_1, double amount_2, double amount_3, double amount_4) {
    int value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    AT(uint32, arg_1, 32) = arg_2;
    set_mixer_channel_volume(value_1, (float)(uint16)arg_2 / *(float *)&radio_and_sound_int_16ca74,
                             (float)HIGH16(arg_2) / *(float *)&radio_and_sound_int_16ca74, AS_DOUBLE(radio_and_sound_int_16ca74), amount_4);
    return 0;
}

// Returns the stored volume of a wave device.
int64 waveOutGetVolume(int64 arg_1, uint32 *pointer_1) {
    int64 value_1;

    value_1 = 0;
    while ((uint8 *)((char *)&radio_and_sound_data_3e25f0 + value_1) != (uint8 *)arg_1 || !*(uint32 *)arg_1) {
        value_1 += 40;
        if (value_1 == 640)
            return 5;
    }
    if (!pointer_1)
        return 11;
    *pointer_1 = AT(uint32, arg_1, 32);
    return 0;
}

// Returns whether sound output is available.
int64 waveOutGetNumDevs(void) {
    return is_sound_note_enabled();
}

// Plays a sound from memory or file, stopping the previous one. Careful: this C does not know where the original
// gets xmm0_8 from; the ELF uses the exact code.
int64 play_sound_source(int64 arg_1, int64 arg_2, int arg_3) {
    double amount_1;
    uint32 value_1;
    int value_2, play_sound_file_2, mixer_channel;
    int128 wide_1, wide_2, wide_3;
    uint8 buffer_1[44];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    if ((arg_3 & 0x10) == 0 || (value_1 = 0, !is_sound_still_playing())) {
        stop_sound(radio_and_sound_int_3e2874);
        radio_and_sound_int_3e2874 = 0;
        if (radio_and_sound_int_3e2878) {
            close_mixer_channel(radio_and_sound_int_3e2878);
            radio_and_sound_int_3e2878 = 0;
        }
        if (!arg_1 || (arg_3 & 0x40) != 0)
            return 1;
        value_1 = 0;
        if (is_sound_note_enabled()) {
            if ((arg_3 & 0x10000) != 0 || ((uint32)0x40004LL & arg_3) == (uint32)0x40004LL) {
                if (!radio_and_sound_byte_3e2870) {
                    radio_and_sound_byte_3e2870 = 1;
                    value_1 = 0;
                    write_log_line_cc1cc(aPlaysoundAsksF, arg_2);
                }
            } else {
                value_2 = arg_3 & 9;
                if ((arg_3 & 4) != 0) {
                    wide_3 = 0;
                    wide_2 = 0;
                    wide_1 = 0;
                    play_sound_file_2 = 0;
                    if ((uint8)parse_wav_file(arg_1, AT(uint32, arg_1, 4) + 8LL, buffer_1, &wide_1, (uint32 *)&wide_1 + 3)) {
                        mixer_channel = open_mixer_channel(buffer_1, 0.0);
                        radio_and_sound_int_3e2878 = mixer_channel;
                        if (mixer_channel) {
                            DWORD2(wide_2) = -(value_2 == 9);
                            queue_mixer_buffer(mixer_channel, &wide_1);
                            play_sound_file_2 = 1;
                            set_mixer_channel_playing(radio_and_sound_int_3e2878, 1);
                        }
                    }
                } else {
                    play_sound_file_2 = play_sound_file(arg_1, value_2 == 9, amount_1);
                    radio_and_sound_int_3e2874 = play_sound_file_2;
                }
                if (play_sound_file_2) {
                    if ((arg_3 & 1) == 0)
                        wait_until_condition_true(has_sound_finished, 0, 0xFFFFFFFFLL);
                    return 1;
                }
            }
        }
    }
    return value_1;
}

// Reports whether the current PlaySound sound still runs.
bool is_sound_still_playing(void) {
    bool is_sound_playing_2, result;
    uint32 buffer_1[6];

    is_sound_playing_2 = is_sound_playing(radio_and_sound_int_3e2874);
    result = 1;
    if (!is_sound_playing_2)
        return radio_and_sound_int_3e2878 && get_mixer_channel_state(radio_and_sound_int_3e2878, buffer_1) && buffer_1[0] != 0;
    return result;
}

// Returns true when the current sound has ended.
char has_sound_finished(void) {
    return !is_sound_still_playing();
}

// Converts a narrow sound name and plays it.
int64 play_sound_from_narrow_name(int64 arg_1, int64 arg_2, uint32 arg_3) {
    uint32 value_1;
    uint8 malloc_2[544];

    if (!arg_1 || (arg_3 & 4) != 0)
        return play_sound_source(arg_1, arg_2, arg_3);
    value_1 = 0;
    if ((int)convert_utf8_to_utf16(65001, 0, arg_1, -1, malloc_2, 260) > 0)
        return (uint32)play_sound_source(malloc_2, 0, arg_3);
    return value_1;
}

// Forwards a wide sound request to the player.
int64 PlaySoundW(int64 arg_1, int64 arg_2) {
    return play_sound_source(arg_1, arg_2, arg_2);
}

// Forwards a narrow sound request to the converter and player.
int64 PlaySoundA(int64 arg_1, int64 arg_2) {
    return play_sound_from_narrow_name(arg_1, arg_2, arg_2);
}

// Allocates the emulated XAudio2 engine object with its method table.
int64 XAudio2Create(int64 *pointer_1) {
    uint64 malloc_2;
    uint32 value_1;

    malloc_2 = malloc(16);
    if (malloc_2) {
        *(uint64 *)malloc_2 = &radio_and_sound_data_1f9ef0;
        AT(uint32, malloc_2, 8) = 1;
        AT(uint8, malloc_2, 12) = 1;
        value_1 = 0;
    } else {
        value_1 = -2147024882;
    }
    *pointer_1 = malloc_2;
    return value_1;
}

// Creates a source voice for a wave format, refusing unsupported formats and effects. Careful: this C does not
// know where the original gets xmm0_8 from; the ELF uses the exact code.
void PC_CALL xaudio2_create_source_voice(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    double amount_1;
    int value_1, value_2;
    uint16 value_3, value_4;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    if (arg_3) {
        value_1 = arg_4;
        if ((uint8)parse_wave_format((uint16 *)arg_3, &value_2)) {
            if (!(uint32)allocate_xaudio2_voice(arg_1, 0, &radio_and_sound_data_1f9f60, value_3, value_2, value_1)) {
                HIGH32((*(int64 *)0xD0LL)) = value_3 * (value_4 >> 3);
                HIGH32((*(int64 *)0xC8LL)) = open_mixer_channel(&value_2, amount_1);
                xaudio2_destroy_voice(0);
                write_log_line_cc1cc(aXaudio2NoRoomF);
            }
        } else {
            write_log_line_cc1cc("XAudio2: format %u, %u bits, %u channels: not supported", *(uint16 *)arg_3, AT(uint16, arg_3, 14),
                                 AT(uint16, arg_3, 2));
        }
    }
}

// Probably: passes four reordered arguments to the Windows-convention call helper.
int64 PC_CALL call_audio_callback_first(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                        int64 arg_8) {
    return ((int64 (*)())xaudio2_create_submix_voice)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Probably: second identical thunk into the Windows-convention call helper.
int64 PC_CALL call_audio_callback_second(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                         int64 arg_8) {
    return ((int64 (*)())xaudio2_create_mastering_voice)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Returns the engine object for the known interface ids and refuses others.
int64 xaudio2_query_interface(int64 arg_1, int *pointer_1, uint64 *pointer_2) {
    int value_1;

    if (!pointer_2)
        return 2147500035LL;
    if (pointer_1 && ((value_1 = *pointer_1, *pointer_1 == 1624824520) || value_1 == 721609679 ||
                      !value_1 && !pointer_1[1] && pointer_1[2] == 192 && pointer_1[3] == 1174405120)) {
        *pointer_2 = arg_1;
        ++AT(uint32, arg_1, 8);
        return 0;
    } else {
        *pointer_2 = 0;
        return 2147500034LL;
    }
}

// Increments the engine reference count.
int64 xaudio2_add_reference(int64 arg_1) {
    int64 result;

    result = (uint32)(AT(uint32, arg_1, 8) + 1);
    AT(uint32, arg_1, 8) = result;
    return result;
}

// Decrements the engine reference count and destroys the engine at zero.
int64 xaudio2_release_engine(int64 arg_1) {
    int64 result;

    result = (uint32)(AT(uint32, arg_1, 8) - 1);
    AT(uint32, arg_1, 8) = result;
    if (!(uint32)result)
        return xaudio2_destroy_engine(arg_1);
    return result;
}

// Destroys every voice that belongs to the engine.
int64 xaudio2_destroy_engine(int64 arg_1) {
    int64 i, value_1;

    for (i = 0; i != 1536; i += 8) {
        value_1 = *(uint64 *)((char *)&radio_and_sound_data_3e9310 + i);
        if (value_1 && AT(uint64, value_1, 16) == arg_1)
            xaudio2_destroy_voice(value_1);
    }
    free();
    return 0;
}

// Removes a voice from the voice table and closes its mixer channel.
int64 xaudio2_destroy_voice(int64 arg_1) {
    int64 result;
    int value_1;

    result = 0;
    while (!arg_1 || *(uint64 *)((char *)&radio_and_sound_data_3e9310 + result) != arg_1) {
        result += 8;
        if (result == 1536)
            return result;
    }
    *(uint64 *)((char *)&radio_and_sound_data_3e9310 + result) = 0;
    value_1 = AT(uint32, arg_1, 204);
    if (value_1)
        close_mixer_channel(value_1);
    free();
    return ((char (*)())apply_all_voice_volumes)(arg_1);
}

// Recomputes output volumes of every voice and sends them to the mixer.
char apply_all_voice_volumes(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int64 i, value_1;
    int value_2;
    char result;
    Vec128 buffer_1[3];

    for (i = 0; i != 1536; i += 8) {
        value_1 = *(uint64 *)((char *)&radio_and_sound_data_3e9310 + i);
        if (value_1) {
            value_2 = AT(uint32, value_1, 204);
            if (value_2) {
                *(double *)vector_1.m128_u64 =
                    compute_voice_output_gains(value_1, 0, *(double *)vector_1.m128_u64, *(double *)vector_2.m128_u64);
                vector_1 = mm_movelh_ps(vector_1, vector_2);
                buffer_1[0] = vector_1;
                result = set_mixer_channel_gains(value_2, (uint32 *)buffer_1, *(double *)vector_1.m128_u64);
            }
        }
    }
    return result;
}

// Multiplies a voice's volumes and matrices through its sends into left and right gains.
double compute_voice_output_gains(int64 arg_1, int arg_2, double amount_1, double amount_2) {
    float amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13;
    Vec128 vector_1, vector_2;
    uint64 value_1, value_3, value_15, value_16, value_17;
    int value_2;
    int64 value_4, value_5, value_8, value_10, value_12, value_14;
    bool value_6, value_7;
    char value_9, value_11, value_13;
    int128 wide_1;
    uint128 buffer_1[4];

    amount_3 = AT(float, arg_1, 40);
    vector_1 = (Vec128)AT(uint32, arg_1, 48);
    vector_1.m128_f32[0] = vector_1.m128_f32[0] * amount_3;
    LOW32(wide_1) = vector_1.m128_i32[0];
    *(uint64 *)((char *)&wide_1 + 4) = 0;
    *((float *)&wide_1 + 3) = amount_3 * AT(float, arg_1, 52);
    if (AT(uint32, arg_1, 8) == 2) {
        buffer_1[0] = wide_1;
    } else {
        vector_2 = AS(Vec128, 0);
        buffer_1[0] = 0;
        if (arg_2 <= 7) {
            value_1 = AT(uint32, arg_1, 200);
            if ((int)value_1 > 0) {
                value_2 = arg_2 + 1;
                value_3 = 0;
                value_15 = AT(uint32, arg_1, 200);
                do {
                    value_4 = *(uint64 *)(arg_1 + 24 * value_3 + 104);
                    value_5 = 0;
                    do {
                        value_6 = radio_and_sound_data_3e9310[value_5] != 0 && radio_and_sound_data_3e9310[value_5] == value_4;
                        if (value_6)
                            break;
                        value_7 = value_5++ == 191;
                    } while (!value_7);
                    if (value_6) {
                        *(double *)vector_2.m128_u64 =
                            compute_voice_output_gains(value_4, value_2, *(double *)vector_2.m128_u64, *(double *)vector_1.m128_u64);
                        value_8 = arg_1 + 24 * value_3 + 112;
                        LOW32(amount_4) = mm_movehdup_ps(vector_2).m128_u32[0];
                        LOW32(amount_5) = mm_movehdup_ps(vector_1).m128_u32[0];
                        value_9 = 1;
                        value_10 = 0;
                        do {
                            amount_6 = *(float *)(value_8 + 4 * value_10);
                            amount_7 = *(float *)(value_8 + 4 * value_10 + 8);
                            *((float *)&value_16 + value_10) = (float)(vector_2.m128_f32[0] * amount_6) + (float)(amount_4 * amount_7);
                            *((float *)&value_17 + value_10) = (float)(amount_6 * vector_1.m128_f32[0]) + (float)(amount_7 * amount_5);
                            value_10 = 1;
                            value_7 = (value_9 & 1) == 0;
                            value_9 = 0;
                        } while (!value_7);
                        amount_8 = *(float *)&value_16;
                        amount_9 = *(float *)&value_17;
                        LOW32(amount_10) = mm_movehdup_ps((Vec128)value_16).m128_u32[0];
                        LOW32(amount_11) = mm_movehdup_ps((Vec128)value_17).m128_u32[0];
                        value_11 = 1;
                        value_12 = 0;
                        do {
                            amount_12 = *((float *)&wide_1 + value_12);
                            amount_13 = *((float *)&wide_1 + value_12 + 2);
                            *((float *)&value_16 + value_12) = (float)(amount_8 * amount_12) + (float)(amount_10 * amount_13);
                            *((float *)&value_17 + value_12) = (float)(amount_12 * amount_9) + (float)(amount_13 * amount_11);
                            value_12 = 1;
                            value_7 = (value_11 & 1) == 0;
                            value_11 = 0;
                        } while (!value_7);
                        value_13 = 1;
                        value_14 = 0;
                        value_1 = value_15;
                        do {
                            vector_2 = (Vec128) * ((uint32 *)&value_16 + value_14);
                            vector_2.m128_f32[0] = vector_2.m128_f32[0] + *((float *)buffer_1 + value_14);
                            vector_1 = (Vec128) * ((uint32 *)&value_17 + value_14);
                            *((uint32 *)buffer_1 + value_14) = vector_2.m128_i32[0];
                            vector_1.m128_f32[0] = vector_1.m128_f32[0] + *((float *)buffer_1 + value_14 + 2);
                            *((uint32 *)buffer_1 + value_14 + 2) = vector_1.m128_i32[0];
                            value_14 = 1;
                            value_7 = (value_13 & 1) == 0;
                            value_13 = 0;
                        } while (!value_7);
                    }
                    ++value_3;
                } while (value_3 < value_1);
            }
        }
    }
    return *(double *)buffer_1;
}

// Engine method stub that reports success without registering anything.
int64 xaudio2_register_callbacks(void) {
    return 0;
}

// Engine method stub that does nothing.
void xaudio2_unregister_callbacks(void) {
    ;
}

// Finds a free table slot, allocates a voice and sets its outputs.
int64 allocate_xaudio2_voice(int64 arg_1, int arg_2, int64 arg_3, int arg_4, int arg_5, int arg_6) {
    int64 value_1, malloc_3;
    uint64 malloc_2;
    uint32 value_2, set_outputs_unless_master_2, set_outputs_unless_master_3;
    int128 wide_1;
    int64 *a6a;

    value_1 = 0;
    while (*(uint64 *)((char *)&radio_and_sound_data_3e9310 + value_1)) {
        value_1 += 8;
        if (value_1 == 1536)
            return (uint32)-2147024882;
    }
    malloc_2 = malloc(1256);
    if (!malloc_2)
        return (uint32)-2147024882;
    malloc_3 = malloc_2;
    value_2 = 0;
    memset();
    *(uint64 *)malloc_3 = arg_3;
    AT(uint32, malloc_3, 8) = arg_2;
    AT(uint64, malloc_3, 16) = arg_1;
    AT(uint32, malloc_3, 24) = ++radio_and_sound_int_3e9910;
    AT(uint32, malloc_3, 28) = arg_6;
    AT(uint32, malloc_3, 32) = arg_4;
    AT(uint32, malloc_3, 36) = arg_5;
    wide_1 = block_16c3c0;
    AT(uint128, malloc_3, 40) = block_16c3c0;
    AT(uint64, malloc_3, 92) = block_16b8d0;
    AT(uint128, malloc_3, 56) = wide_1;
    AT(uint128, malloc_3, 72) = wide_1;
    *(uint64 *)((char *)&radio_and_sound_data_3e9310 + value_1) = malloc_3;
    if (arg_2 == 2 || (set_outputs_unless_master_2 = set_outputs_unless_master(malloc_3)) == 0) {
        *a6a = malloc_3;
    } else {
        set_outputs_unless_master_3 = set_outputs_unless_master_2;
        xaudio2_destroy_voice(malloc_3);
        return set_outputs_unless_master_3;
    }
    return value_2;
}

extern _UNKNOWN inside_f8ebb;

// Accepts an empty effect chain and reports a requested effect as unsupported once. Careful: it goes on inside
// of another function, and this C does not show what it hands over; the ELF uses the exact code.
int64 voice_set_effect_chain(int64 arg_1, uint32 *pointer_1) {
    int value_1, value_2, value_3, value_4;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    if (!pointer_1 || !*pointer_1 || (radio_and_sound_byte_3e9916 & 1) != 0)
        continue_at(inside_f8ebb);
    return report_unsupported_effects(arg_1, pointer_1, value_1, value_2, value_3, value_4);
}

// Logs once that the mod asks for audio effects.
int64 report_unsupported_effects(int64 arg_1, int64 arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    radio_and_sound_byte_3e9916 = 1;
    write_log_line_cc1cc("XAudio2: the mod asks for %s, not supported", aEffects);
    return 0;
}

extern _UNKNOWN inside_f90a7;

// Calls the output setup only for one kind of voice. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 set_outputs_unless_master(int64 arg_1) {
    if (AT(uint32, arg_1, 8) == 2)
        continue_at(inside_f90a7);
    return ((int64 (*)())voice_set_output_voices)();
}

// Builds a voice's list of send targets and default output matrices.
int64 voice_set_output_voices(int64 arg_1, uint32 *pointer_1, double amount_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_4, vector_5;
    uint64 value_1, value_12;
    int64 result, value_2, value_3, value_4, value_5, value_11, value_13;
    int128 wide_1;
    bool value_6, value_7, value_8, value_9, value_14, value_15;
    int value_10;
    uint128 buffer_1[7];

    vector_2 = AS(Vec128, 0);
    ((int64 (*)())memset)(buffer_1, 0, 96);
    if (!pointer_1) {
        value_10 = 0;
        vector_1 = (Vec128)block_16c210;
        vector_5 = AS(Vec128, 0);
        value_11 = 0;
        value_12 = 0;
    LABEL_17:
        value_1 = value_12;
        value_13 = value_11;
        do {
            value_12 = *(uint64 *)((char *)&radio_and_sound_data_3e9310 + value_13);
            if (value_12) {
                if (!value_10) {
                    value_10 = 0;
                    if (AT(uint32, value_12, 8) == 2 && AT(uint64, value_12, 16) == AT(uint64, arg_1, 16)) {
                        value_14 = AT(uint32, value_12, 32) == 1;
                        value_15 = AT(uint32, arg_1, 32) >= 2u;
                        vector_5 = (Vec128)block_16c210;
                        if (!value_14 || !value_15)
                            vector_5 = (Vec128)(uint32)int_16c594;
                        vector_2 = (Vec128)block_16c210;
                        if (!value_14 || !value_15)
                            vector_2 = (Vec128)block_16c170;
                        value_11 = value_13 + 8;
                        value_10 = 1;
                        if (value_13 == 1528) {
                            *(Vec128 *)((char *)buffer_1 + 8) = mm_movelh_ps(vector_5, vector_2);
                            *(uint64 *)&buffer_1[0] = value_12;
                            LOW32(value_1) = 1;
                            goto LABEL_33;
                        }
                        goto LABEL_17;
                    }
                }
            }
            value_13 += 8;
        } while (value_13 != 1536);
        *(Vec128 *)((char *)buffer_1 + 8) = mm_movelh_ps(vector_5, vector_2);
        *(uint64 *)&buffer_1[0] = value_1;
        LOW32(value_1) = 1;
        if (!value_10)
            return 2291531777LL;
        goto LABEL_33;
    }
    value_1 = *pointer_1;
    result = 2291531777LL;
    if (value_1 > 4)
        return result;
    if (!(uint32)value_1) {
        LOW32(value_1) = 0;
    LABEL_33:
        copy_memory((void *)(arg_1 + 104), buffer_1, 0x60u);
        AT(uint32, arg_1, 200) = value_1;
        apply_all_voice_volumes(AS(vec_f4, vector_2), AS(vec_f4, vector_1));
        return 0;
    }
    value_2 = AT(uint64, pointer_1, 1);
    value_3 = 0;
    vector_2 = (Vec128)block_16c210;
    vector_1 = (Vec128)(uint32)int_16c594;
    wide_1 = block_16c170;
    while (1) {
        value_4 = *(uint64 *)(value_2 + 12 * value_3 + 4);
        value_5 = 0;
        do {
            value_6 = *(uint64 *)((char *)&radio_and_sound_data_3e9310 + value_5) != 0 &&
                      *(uint64 *)((char *)&radio_and_sound_data_3e9310 + value_5) == value_4;
            if (value_6)
                break;
            value_7 = value_5 == 1528;
            value_5 += 8;
        } while (!value_7);
        if (!value_6 || !AT(uint32, value_4, 8))
            return result;
        value_8 = AT(uint32, value_4, 32) == 1;
        value_9 = AT(uint32, arg_1, 32) >= 2u;
        vector_3 = vector_2;
        if (!value_8 || !value_9)
            vector_3 = vector_1;
        vector_4 = vector_2;
        if (!value_8 || !value_9)
            vector_4 = (Vec128)wide_1;
        *((uint64 *)buffer_1 + 3 * value_3) = value_4;
        *(Vec128 *)((char *)buffer_1 + 24 * value_3++ + 8) = mm_movelh_ps(vector_3, vector_4);
        if (value_3 == value_1)
            goto LABEL_33;
    }
}

// Stores the voice volume and updates the gains.
int64 PC_CALL voice_set_volume(int64 arg_1, double amount_1) {
    AT(uint32, arg_1, 40) = LOW32(amount_1);
    ((char (*)())apply_all_voice_volumes)();
    return 0;
}

// Stores the frequency ratio and passes it to the mixer channel.
int64 PC_CALL voice_set_frequency_ratio(int64 arg_1, double amount_1, double amount_2) {
    AT(uint32, arg_1, 44) = LOW32(amount_1);
    set_mixer_channel_pitch(AT(uint32, arg_1, 204), AS(vec_f4, amount_1));
    return 0;
}

// Returns the voice's flags, channel count and sample rate.
void voice_get_details(int64 arg_1, Vec128 *pointer_1) {
    *pointer_1 = mm_shuffle_ps((Vec128)AT(uint32, arg_1, 28), (Vec128)AT(uint64, arg_1, 32), 64);
}

// Effect enable or disable stub that returns success.
int64 voice_toggle_effect(void) {
    return 0;
}

// Reports the effect as not enabled.
void voice_get_effect_state(int64 arg_1, int64 arg_2, uint32 *pointer_1) {
    *pointer_1 = 0;
}

// Stub that accepts effect parameters and returns success.
int64 voice_set_effect_parameters(void) {
    return 0;
}

// Stub that returns success without filling parameters.
int64 voice_get_effect_parameters(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4) {
    memset();
    return 0;
}

// Stores filter settings, applies them to the channel, reporting filters on a mix as unsupported.
int64 voice_set_filter_parameters(int64 arg_1, int *pointer_1, int arg_2, int arg_3, int arg_4, int arg_5, double amount_1,
                                  double amount_2) {
    uint32 value_1;
    int value_2, value_3;
    double amount_3;

    if (!pointer_1)
        return (uint32)-2003435519;
    value_1 = 0;
    if ((AT(uint8, arg_1, 28) & 8) != 0) {
        AT(uint32, arg_1, 96) = pointer_1[2];
        AT(uint64, arg_1, 88) = *(uint64 *)pointer_1;
        value_2 = AT(uint32, arg_1, 204);
        if (value_2) {
            value_3 = *pointer_1;
            amount_3 = AT(double, pointer_1, 1);
            set_mixer_channel_filter(value_2, &value_3, amount_3, amount_2);
            return value_1;
        }
        if (*pointer_1) {
            if (radio_and_sound_byte_3e9914)
                return value_1;
        LABEL_12:
            radio_and_sound_byte_3e9914 = 1;
            value_1 = 0;
            write_log_line_cc1cc("XAudio2: the mod asks for %s, not supported", aAFilterOnAMix);
            return value_1;
        }
        if (*(float *)&int_16c594 > *((float *)pointer_1 + 1) && (radio_and_sound_byte_3e9914 & 1) == 0)
            goto LABEL_12;
    }
    return value_1;
}

// Returns the stored filter settings.
int64 voice_get_filter_parameters(int64 arg_1, int64 arg_2) {
    int64 result;

    AT(uint32, arg_2, 8) = AT(uint32, arg_1, 96);
    result = AT(uint64, arg_1, 88);
    *(uint64 *)arg_2 = result;
    return result;
}

extern _UNKNOWN inside_f94a1;

// Accepts a neutral output filter and reports any other as unsupported. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 voice_set_output_filter(int64 arg_1, int64 arg_2, int64 arg_3, double amount_1) {
    int value_1, value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (!arg_3)
        goto LABEL_10;
    if (!*(uint32 *)arg_3) {
        if (*(float *)&int_16c594 > AT(float, arg_3, 4) && (radio_and_sound_byte_3e9915 & 1) == 0)
            return report_unsupported_output_filter(arg_1, arg_2, arg_3, value_1, value_2, value_3);
    LABEL_10:
        continue_at(inside_f94a1);
    }
    if (radio_and_sound_byte_3e9915)
        goto LABEL_10;
    return report_unsupported_output_filter(arg_1, arg_2, arg_3, value_1, value_2, value_3);
}

// Logs once that the mod asks for a filter on an output.
int64 report_unsupported_output_filter(int64 arg_1, int64 arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    radio_and_sound_byte_3e9915 = 1;
    write_log_line_cc1cc("XAudio2: the mod asks for %s, not supported", aAFilterOnAnOut);
    return 0;
}

// Returns default output filter settings.
void voice_get_output_filter(int64 arg_1, int64 arg_2, int64 arg_3, double amount_1) {
    *(uint32 *)arg_3 = 0;
    AT(uint64, arg_3, 4) = block_16b8d0;
}

// Returns the stored voice volume.
void voice_get_volume(int64 arg_1, uint32 *pointer_1, double amount_1) {
    *pointer_1 = AT(uint32, arg_1, 40);
}

extern _UNKNOWN inside_f9536;

// Checks the pointer and forwards to the channel volume setter. Careful: it goes on inside of another function,
// and this C does not show what it hands over; the ELF uses the exact code.
int64 voice_set_channel_volumes(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (!arg_3)
        continue_at(inside_f9536);
    return store_voice_channel_volumes((uint32 *)arg_1, arg_2, (uint32 *)arg_3);
}

// Stores up to two channel volumes and updates the gains.
int64 store_voice_channel_volumes(uint32 *pointer_1, uint32 arg_1, uint32 *pointer_2) {
    int64 result;

    if (arg_1 <= 8 && pointer_1[8] == arg_1) {
        memcpy_import();
        pointer_1[12] = *pointer_2;
        pointer_1[13] = pointer_2[arg_1 >= 2];
        apply_all_voice_volumes(AS(vec_f4, pointer_1 + 14), AS(vec_f4, pointer_2));
        return 0;
    }
    return result;
}

// Copies the channel volumes to the caller.
int64 voice_get_channel_volumes(int64 arg_1, uint32 arg_2, int64 arg_3) {
    return memcpy_import();
}

// Stores the volume matrix for one send of a voice.
int64 voice_set_output_matrix(int64 arg_1, int64 arg_2, uint32 arg_3, uint32 arg_4, uint32 *pointer_1, double amount_1, double amount_2,
                              double amount_3, double amount_4) {
    int64 value_1, value_4, value_5, value_7, value_9;
    uint32 value_2;
    char value_3;
    uint8 value_6;
    bool value_8;
    int value_10, value_11, value_12;
    int *pointer_2;

    value_1 = AT(uint32, arg_1, 200);
    value_2 = -2003435519;
    if ((int)value_1 > 0) {
        value_3 = (arg_2 | value_1 ^ 1) == 0;
        value_4 = 24 * value_1;
        value_5 = 0;
        value_6 = ~value_3;
        while (1) {
            value_7 = *(uint64 *)(arg_1 + value_5 + 104);
            if (((value_7 != arg_2) & value_6) == 0)
                break;
            value_5 += 24;
            if (value_4 == value_5)
                return value_2;
        }
        if (pointer_1 && AT(uint32, arg_1, 32) == arg_3 && AT(uint32, value_7, 32) == arg_4) {
            value_2 = 0;
            value_8 = arg_4 < 2;
            value_9 = 0;
            if (!value_8)
                value_9 = arg_3;
            pointer_2 = &pointer_1[value_9];
            value_10 = 0;
            if (arg_3 == 1) {
                value_11 = 0;
            } else {
                value_10 = pointer_1[1];
                value_11 = *pointer_2++;
            }
            value_12 = *pointer_2;
            *(uint32 *)(arg_1 + value_5 + 112) = *pointer_1;
            *(uint32 *)(arg_1 + value_5 + 116) = value_10;
            *(uint32 *)(arg_1 + value_5 + 120) = value_11;
            *(uint32 *)(arg_1 + value_5 + 124) = value_12;
            ((char (*)())apply_all_voice_volumes)();
        }
    }
    return value_2;
}

// Copies the volume matrix of one send back to the caller.
char voice_get_output_matrix(int64 arg_1, int64 arg_2, uint32 arg_3, uint32 arg_4, int64 arg_5) {
    int64 value_1, value_2, value_4, value_5, value_6, value_7, i, value_8;
    char value_3;
    uint64 *pointer_1;
    uint32 *pointer_2;
    uint32 *pointer_3;

    value_2 = AT(uint32, arg_1, 200);
    if ((int)value_2 > 0) {
        value_3 = (arg_2 | value_2 ^ 1) == 0;
        value_4 = 24 * value_2;
        pointer_1 = (uint64 *)(arg_1 + 104);
        value_5 = 0;
        LOW8(value_1) = ~value_3;
        while (((*pointer_1 != arg_2) & (uint8)value_1) != 0) {
            value_5 -= 24;
            pointer_1 += 3;
            if (!(value_5 + value_4))
                return value_1;
        }
        if (arg_5) {
            LOW8(value_1) = memset();
            if (arg_4) {
                value_1 = 2;
                if (arg_4 < 2)
                    value_1 = arg_4;
                value_6 = arg_1 - value_5 + 112;
                value_7 = arg_1 - value_5 + 120;
                for (i = 0; i != value_1; ++i) {
                    pointer_2 = (uint32 *)value_7;
                    if (!i)
                        pointer_2 = (uint32 *)value_6;
                    if (arg_3 == 1) {
                        pointer_3 = &pointer_2[i];
                        value_8 = i;
                    } else {
                        *(uint32 *)(arg_5 + 4 * arg_3 * i) = *pointer_2;
                        pointer_3 = pointer_2 + 1;
                        value_8 = arg_3 * (uint32)i + 1;
                    }
                    *(uint32 *)(arg_5 + 4 * value_8) = *pointer_3;
                }
            }
        }
    }
    return value_1;
}

// Marks a source voice as playing.
int64 source_voice_start(int64 arg_1) {
    AT(uint8, arg_1, 208) = 1;
    update_voice_play_states();
    return 0;
}

// Sets every mixer channel playing or paused from voice and engine flags.
int64 update_voice_play_states(void) {
    int64 i, result;
    int value_1;
    char value_2;

    for (i = 0; i != 1536; i += 8) {
        result = *(uint64 *)((char *)&radio_and_sound_data_3e9310 + i);
        if (result) {
            value_1 = AT(uint32, result, 204);
            if (value_1) {
                if (AT(uint8, result, 208))
                    value_2 = *(uint8 *)(AT(uint64, result, 16) + 12LL) != 0;
                else
                    value_2 = 0;
                LOW8(result) = set_mixer_channel_playing(value_1, value_2);
            }
        }
    }
    return result;
}

// Marks a source voice as stopped.
int64 source_voice_stop(int64 arg_1) {
    AT(uint8, arg_1, 208) = 0;
    update_voice_play_states();
    return 0;
}

extern _UNKNOWN inside_f98a6;

// Checks the buffer pointer and forwards to buffer submission. Careful: it goes on inside of another function,
// and this C does not show what it hands over; the ELF uses the exact code.
int64 source_voice_submit_buffer(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (!arg_2)
        continue_at(inside_f98a6);
    return queue_source_buffer((uint32 *)arg_1, arg_2, arg_3, 0x88960001);
}

// Validates a sound buffer's ranges and queues it on the mixer channel.
int64 queue_source_buffer(uint32 *pointer_1, int64 arg_1, int64 arg_2, uint32 arg_3) {
    uint32 value_1, value_2, value_3, value_4, value_6, value_7, value_8, value_11, value_14, value_15;
    bool value_5, value_10, value_13;
    int value_9, value_12;
    char queue_mixer_buffer_2;
    int128 wide_1, wide_2, wide_3;

    if (!AT(uint64, arg_1, 8))
        return arg_3;
    value_1 = AT(uint32, arg_1, 16);
    value_2 = AT(uint32, arg_1, 4) / pointer_1[53];
    if (value_2 <= value_1 || AT(uint32, arg_1, 20) > value_2 - value_1)
        return arg_3;
    drain_buffers_without_callbacks(pointer_1);
    wide_3 = 0;
    wide_2 = 0;
    *(uint64 *)&wide_1 = AT(uint64, arg_1, 8);
    value_3 = AT(uint32, arg_1, 16);
    DWORD2(wide_1) = value_3;
    value_4 = value_2 - value_3;
    if (AT(uint32, arg_1, 20))
        value_4 = AT(uint32, arg_1, 20);
    HIGH32(wide_1) = value_4;
    value_5 = (*(uint8 *)arg_1 & 0x40) != 0;
    BYTE8(wide_3) = value_5;
    value_6 = pointer_1[312];
    *(uint64 *)&wide_3 = value_6;
    value_7 = AT(uint32, arg_1, 32);
    if (!value_7)
        goto LABEL_15;
    value_8 = AT(uint32, arg_1, 24);
    value_9 = 0;
    value_10 = value_8 < value_3;
    value_11 = value_8 - value_3;
    if (value_10)
        value_11 = 0;
    value_12 = -1;
    if (value_7 < 0xFF)
        value_12 = AT(uint32, arg_1, 32);
    DWORD2(wide_2) = value_12;
    LOW32(wide_2) = value_11;
    arg_3 = -2003435519;
    value_13 = value_4 <= value_11;
    value_14 = value_4 - value_11;
    if (!value_13) {
        if (AT(uint32, arg_1, 28) < value_14)
            value_9 = AT(uint32, arg_1, 28);
        DWORD1(wide_2) = value_9;
    LABEL_15:
        value_15 = 4 * (value_6 & 0x3F);
        *(uint64 *)&pointer_1[value_15 + 56] = AT(uint64, arg_1, 36);
        LOW8(pointer_1[value_15 + 58]) = value_5;
        BYTE1(pointer_1[value_15 + 58]) = 0;
        queue_mixer_buffer_2 = queue_mixer_buffer(pointer_1[51], &wide_1);
        arg_3 = -2003435519;
        if (queue_mixer_buffer_2) {
            ++pointer_1[312];
            return 0;
        }
    }
    return arg_3;
}

// Removes finished buffers only when the voice has no callback object.
int64 drain_buffers_without_callbacks(int64 arg_1) {
    int64 result;

    if (!AT(uint64, arg_1, 216))
        return discard_finished_buffers(arg_1);
    return result;
}

// Pops finished buffers from the channel until none are left.
int64 discard_finished_buffers(int64 arg_1) {
    int64 result;
    uint64 buffer_1[3];

    do
        LOW8(result) = pop_finished_mixer_buffer(AT(uint32, arg_1, 204), buffer_1);
    while ((uint8)result && !AT(uint64, arg_1, 216));
    return result;
}

// Flushes the queued buffers of the voice's channel.
int64 source_voice_flush_buffers(int64 arg_1) {
    flush_mixer_channel(AT(uint32, arg_1, 204));
    drain_buffers_without_callbacks(arg_1);
    return 0;
}

// Stub that returns success.
int64 source_voice_discontinuity(void) {
    return 0;
}

// Ends the loop of the current buffer on the voice's channel.
int64 source_voice_exit_loop(int64 arg_1) {
    exit_mixer_channel_loop(AT(uint32, arg_1, 204));
    return 0;
}

// Reports current buffer context, queued count and samples played.
int64 source_voice_get_state(int64 arg_1, int64 arg_2, int16 arg_3) {
    int64 result, value_1, value_2, value_3;
    int128 wide_1;

    wide_1 = 0;
    value_3 = 0;
    drain_buffers_without_callbacks(arg_1);
    get_mixer_channel_state(AT(uint32, arg_1, 204), &wide_1);
    result = (uint32)wide_1;
    if ((uint32)wide_1)
        value_1 = *(uint64 *)(arg_1 + 16 * (uint32)(value_3 & 0x3F) + 224);
    else
        value_1 = 0;
    if ((arg_3 & 0x100) != 0)
        value_2 = 0;
    else
        value_2 = *((uint64 *)&wide_1 + 1);
    *(uint64 *)arg_2 = value_1;
    AT(uint32, arg_2, 8) = result;
    AT(uint64, arg_2, 12) = value_2;
    return result;
}

// Returns the stored frequency ratio.
void voice_get_frequency_ratio(int64 arg_1, uint32 *pointer_1, double amount_1) {
    *pointer_1 = AT(uint32, arg_1, 44);
}

// Sets the channel pitch from a new source sample rate.
int64 voice_set_source_rate(int64 arg_1, int arg_2, double amount_1, double amount_2, double amount_3) {
    set_mixer_channel_pitch(AT(uint32, arg_1, 204), AS(vec_f4, (float)((float)arg_2 * AT(float, arg_1, 44)) / (float)AT(int, arg_1, 36)));
    return 0;
}

// Tells whether any voice has a callback waiting to be delivered.
char has_pending_voice_events(void) {
    int64 value_1, value_2;

    value_1 = 0;
    while (1) {
        value_2 = *(uint64 *)((char *)&radio_and_sound_data_3e9310 + value_1);
        if (value_2) {
            if ((uint8)check_voice_callback_pending(value_2))
                break;
        }
        value_1 += 8;
        if (value_1 == 1536)
            return 0;
    }
    return 1;
}

// Delivers buffer start, end and stream end callbacks of all voices to the mod.
void run_voice_callbacks(void) {
    int64 i, value_1, value_2, value_4, value_5, value_7, value_8, value_10, value_11, current_caller_mod_2, value_13, value_16, j;
    int value_3, value_15;
    char value_6;
    bool value_9;
    uint32 current_caller_mod, value_14;
    uint64 *pointer_1;
    void (*value_12)(int *, int64, int64, uint64 *);
    int buffer_1[4];
    uint64 *pointer_2;

    // Never set in the original either: leftovers of the registers.
    value_13 = 0;
    for (i = 0; i != 192; ++i) {
        value_1 = radio_and_sound_data_3e9310[i];
        for (j = i; value_1; value_1 = radio_and_sound_data_3e9310[i]) {
            if (!(uint8)check_voice_callback_pending(value_1))
                break;
            value_2 = radio_and_sound_data_3e9310[i];
            pointer_2 = *(uint64 **)(value_2 + 216);
            value_3 = AT(uint32, value_2, 24);
            if (pop_finished_mixer_buffer(AT(uint32, value_2, 204), &value_16)) {
                value_4 = 16 * (uint32)(value_16 & 0x3F);
                value_5 = *(uint64 *)(value_2 + value_4 + 224);
                value_6 = *(uint8 *)(value_2 + value_4 + 232);
                if ((*(uint8 *)(value_2 + value_4 + 233) & 1) == 0)
                    call_voice_callback(pointer_2, 3u, *(uint64 *)(value_2 + value_4 + 224));
                value_7 = 0;
                do {
                    value_8 = radio_and_sound_data_3e9310[value_7];
                    if (value_8 == value_2)
                        break;
                    value_9 = value_7++ == 191;
                } while (!value_9);
                if (value_8 == value_2 && AT(uint32, value_2, 24) == value_3)
                    call_voice_callback(pointer_2, 4u, value_5);
                value_9 = (value_6 & 1) == 0;
                i = j;
                if (!value_9) {
                    value_10 = 0;
                    do {
                        value_11 = radio_and_sound_data_3e9310[value_10];
                        if (value_11 == value_2)
                            break;
                        value_9 = value_10++ == 191;
                    } while (!value_9);
                    if (value_11 == value_2 && AT(uint32, value_2, 24) == value_3) {
                        pointer_1 = pointer_2;
                        value_12 = *(void (**)(int *, int64, int64, uint64 *))(*pointer_2 + 16LL);
                        current_caller_mod = find_current_caller_mod();
                        current_caller_mod_2 = current_caller_mod;
                        enter_mod_context(buffer_1, current_caller_mod, 8);
                        value_12(buffer_1, current_caller_mod_2, value_13, pointer_1);
                        leave_mod_context(buffer_1);
                    }
                }
            } else if (get_mixer_channel_state(AT(uint32, value_2, 204), buffer_1) && buffer_1[0]) {
                value_14 = 16 * (value_15 & 0x3F);
                *(uint8 *)(value_2 + value_14 + 233) = 1;
                call_voice_callback(pointer_2, 3u, *(uint64 *)(value_2 + value_14 + 224));
            }
        }
    }
}

extern _UNKNOWN inside_f9c3a;

// Checks for pending events only when the voice has a callback object. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 check_voice_callback_pending(int64 arg_1) {
    int64 result;

    if (!AT(uint64, arg_1, 216))
        continue_at(inside_f9c3a);
    LOW8(result) = voice_has_pending_event(arg_1);
    return result;
}

// Tells whether a voice has a finished or newly started buffer to report.
bool voice_has_pending_event(int64 arg_1) {
    int value_1, value_2;
    bool has_finished_mixer_buffers_2, result;
    char mixer_channel_state;
    uint32 buffer_1[4];

    value_1 = AT(uint32, arg_1, 204);
    if (!value_1)
        return 0;
    has_finished_mixer_buffers_2 = has_finished_mixer_buffers(value_1);
    result = 1;
    if (has_finished_mixer_buffers_2)
        return result;
    if (!AT(uint8, arg_1, 208) || !*(uint8 *)(AT(uint64, arg_1, 16) + 12LL))
        return 0;
    mixer_channel_state = get_mixer_channel_state(AT(uint32, arg_1, 204), buffer_1);
    result = 0;
    if (mixer_channel_state) {
        if (buffer_1[0])
            return *(uint8 *)(arg_1 + 16 * (value_2 & 0x3Fu) + 233) == 0;
    }
    return result;
}

// Calls one method of the mod's voice callback object inside the mod's context.
int64 call_voice_callback(uint64 *pointer_1, uint32 arg_1, int64 arg_2) {
    uint32 current_caller_mod;
    int64 current_caller_mod_2;
    void (*value_1)(int *, int64, int64, uint64 *);
    int buffer_1[9];

    value_1 = *(void (**)(int *, int64, int64, uint64 *))(*pointer_1 + 8LL * arg_1);
    current_caller_mod = find_current_caller_mod();
    current_caller_mod_2 = current_caller_mod;
    enter_mod_context(buffer_1, current_caller_mod, 8);
    value_1(buffer_1, current_caller_mod_2, arg_2, pointer_1);
    return leave_mod_context(buffer_1);
}

// Creates a submix voice with one to eight channels, reporting effects as unsupported.
int64 xaudio2_create_submix_voice(int arg_1, int64 arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    uint32 *a6a;

    if (!arg_2 || (uint32)(arg_3 - 9) < 0xFFFFFFF8)
        return 2291531777LL;
    if (a6a && *a6a && (radio_and_sound_byte_3e9916 & 1) == 0) {
        radio_and_sound_byte_3e9916 = 1;
        write_log_line_cc1cc("XAudio2: the mod asks for %s, not supported", aEffects);
    }
    return allocate_xaudio2_voice(*(int64 *)&arg_1, 1, &radio_and_sound_data_1fa060, arg_3, arg_4, arg_5);
}

// Creates the stereo mastering voice at the given or 48000 sample rate.
int64 xaudio2_create_mastering_voice(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int value_1, value_2, value_4;
    uint32 value_3;
    uint32 *a5a;

    if (!arg_2)
        return (uint32)-2003435519;
    value_1 = arg_5;
    value_2 = arg_4;
    value_3 = -2147023728;
    if (!is_sound_note_enabled())
        return value_3;
    if (a5a && *a5a && (radio_and_sound_byte_3e9916 & 1) == 0) {
        radio_and_sound_byte_3e9916 = 1;
        write_log_line_cc1cc("XAudio2: the mod asks for %s, not supported", aEffects);
    }
    value_4 = 48000;
    if (value_2)
        value_4 = value_2;
    return allocate_xaudio2_voice(arg_1, 2, &radio_and_sound_data_1fa100, 2, value_4, value_1);
}

// Returns the stereo channel mask.
int64 mastering_voice_get_channel_mask(int64 arg_1, uint32 *pointer_1) {
    *pointer_1 = 3;
    return 0;
}

// Sets the engine running flag.
int64 xaudio2_start_engine(int64 arg_1) {
    AT(uint8, arg_1, 12) = 1;
    update_voice_play_states();
    return 0;
}

// Clears the engine running flag and pauses the voices.
int64 xaudio2_stop_engine(int64 arg_1) {
    AT(uint8, arg_1, 12) = 0;
    return update_voice_play_states();
}

// Stub that returns success.
int64 xaudio2_commit_changes(void) {
    return 0;
}

// Fills the performance data structure with zeros.
void xaudio2_get_performance_data(int64 arg_1, int64 arg_2) {
    AT(uint128, arg_2, 32) = 0;
    AT(uint128, arg_2, 16) = 0;
    *(uint128 *)arg_2 = 0;
    AT(uint64, arg_2, 48) = 0;
}

// Engine method stub that does nothing.
void xaudio2_set_debug_configuration(void) {
    ;
}

extern _UNKNOWN inside_f9e89;

// Checks the output pointer and forwards to engine creation. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 create_xaudio2_engine_checked(int64 arg_1) {
    if (!arg_1)
        continue_at(inside_f9e89);
    return allocate_xaudio2_engine((int64 *)arg_1);
}

// Allocates a second-path engine object with reference count one.
int64 allocate_xaudio2_engine(int64 *pointer_1) {
    uint64 malloc_2;
    uint32 value_1;

    malloc_2 = malloc(16);
    if (malloc_2) {
        *(uint64 *)malloc_2 = &radio_and_sound_data_1f9ef0;
        AT(uint32, malloc_2, 8) = 1;
        AT(uint8, malloc_2, 12) = 1;
        value_1 = 0;
    } else {
        value_1 = -2147024882;
    }
    *pointer_1 = malloc_2;
    return value_1;
}

// Stores the game functions used for radio stations.
int64 set_radio_functions(int64 arg_1) {
    int64 result;
    int128 wide_1;

    result = AT(uint64, arg_1, 32);
    radio_and_sound_long_3ef210 = result;
    wide_1 = *(uint128 *)arg_1;
    radio_and_sound_block_3ef200 = AT(uint128, arg_1, 16);
    radio_and_sound_block_3ef1f0 = wide_1;
    return result;
}

// Adds a new radio station based on an existing one, with error texts.
char *add_radio_station(uint32 arg_1, int arg_2) {
    int64 value_2, value_3, value_4, station, value_5;
    char *value_1;
    char *i;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *append_station_to_game_2;

    value_1 = aTheRadioIsnTMa;
    if (!(uint64)radio_and_sound_block_3ef1f0)
        return value_1;
    memcpy_import();
    if (!value_5)
        return value_1;
    memcpy_import();
    if ((int)value_5 <= 0)
        return value_1;
    value_2 = 0;
    value_1 = aThereIsAStatio;
    for (i = (char *)&radio_and_sound_data_3ef220;; i = (char *)&radio_and_sound_data_3ef220 + value_2) {
        if (!arg_1) {
            value_2 += 48;
            if (value_2 == 2304)
                return value_1;
            continue;
        }
        if (*(uint32 *)((char *)&radio_and_sound_data_3ef220 + value_2) == arg_1)
            break;
        value_2 += 48;
        if (value_2 == 2304) {
            if (find_station_by_hash(value_5, arg_1))
                return value_1;
            i = 0;
            goto LABEL_13;
        }
    }
    if (i[40])
        return value_1;
LABEL_13:
    station = find_station_by_hash(value_5, 1389740740);
    memcpy_import();
    memcpy_import();
    value_1 = aSymphonyFmSSta;
    if (value_5 && (uint16)value_5) {
        value_3 = 0;
        while (AT(uint32, value_5, value_3) != 1389740740) {
            value_3 += 24;
            if (24LL * (uint16)value_5 == value_3)
                return value_1;
        }
        if (station) {
            text_1 = (char *)&radio_and_sound_data_3ef280;
            value_4 = 2304;
            do {
                text_2 = i;
                if (!i)
                    text_2 = text_1 - 96;
                if (*((uint32 *)text_1 - 24))
                    text_2 = i;
                text_3 = text_2;
                if (!text_2)
                    text_3 = text_1 - 48;
                if (*((uint32 *)text_1 - 12))
                    text_3 = text_2;
                text_4 = text_3;
                if (!text_3)
                    text_4 = text_1;
                if (*(uint32 *)text_1)
                    text_4 = text_3;
                i = text_4;
                if (!text_4)
                    i = text_1 + 48;
                if (*((uint32 *)text_1 + 12))
                    i = text_4;
                text_1 += 192;
                value_4 -= 192;
            } while (value_4);
            if (i) {
                *(uint32 *)i = arg_1;
                *((uint32 *)i + 1) = arg_2;
                *((uint64 *)i + 2) = *(uint64 *)(value_5 + value_3 + 8);
                memcpy_import();
                memcpy_import();
                *((uint32 *)i + 2) = -1431655765 * ((uint64)(i - (char *)&radio_and_sound_data_3ef220) >> 4) + value_5 + 1;
                append_station_to_game_2 = append_station_to_game(value_5, (uint32 *)i);
                value_1 = append_station_to_game_2;
                if (append_station_to_game_2 && !*((uint64 *)i + 3))
                    *(uint32 *)i = 0;
                i[40] = append_station_to_game_2 == 0;
            } else {
                return aNoRoomForAnoth_0;
            }
        }
    }
    return value_1;
}

// Searches the game's station list for a name hash.
int64 find_station_by_hash(int64 arg_1, int arg_2) {
    int64 value_1, value_3, value_6;
    uint64 value_2, value_4;
    int value_5;

    memcpy_import();
    value_1 = 0;
    if (arg_2 && (int)value_6 > 0) {
        value_2 = 256;
        if ((int)value_6 < 256)
            value_2 = (uint32)value_6;
        value_3 = arg_1 + 64;
        value_4 = 0;
        while (1) {
            memcpy_import();
            value_1 = value_6;
            value_5 = 0;
            if (value_6) {
                memcpy_import();
                memcpy_import();
                value_5 = value_6;
            }
            if (value_5 == arg_2)
                break;
            ++value_4;
            value_3 += 8;
            if (value_4 >= value_2)
                return 0;
        }
    }
    return value_1;
}

// Puts a made station into the game's station list and radio wheel.
char *append_station_to_game(int64 arg_1, uint32 *pointer_1) {
    int value_1, value_7;
    uint32 value_2;
    int64 value_3, value_4, value_5, value_6;

    if (!*((uint64 *)pointer_1 + 3) || find_station_by_hash(arg_1, *pointer_1) != *((uint64 *)pointer_1 + 3)) {
        memcpy_import();
        value_1 = 256;
        if (value_7 < 256)
            value_1 = value_7;
        value_2 = 0;
        if (value_1 > 0)
            value_2 = value_1;
        if (value_7 > 255)
            return aNoRoomForAnoth_0;
        if (!*((uint64 *)pointer_1 + 4)) {
            value_3 = (*((int64(**)(int64, int64)) & radio_and_sound_block_3ef1f0 + 1))(128, arg_1 + 2112);
            *((uint64 *)pointer_1 + 4) = value_3;
            if (!value_3)
                return aTheGameGaveNoM;
        }
        memset();
        value_4 = *((uint64 *)pointer_1 + 4);
        *(uint8 *)value_4 = 16;
        AT(uint32, value_4, 1) = -1431658478;
        AT(uint32, value_4, 8) = *pointer_1;
        AT(uint32, value_4, 12) = pointer_1[2];
        AT(uint128, value_4, 20) = -1;
        AT(uint128, value_4, 36) = -1;
        value_5 = (*((int64(**)(int64, uint64)) & radio_and_sound_block_3ef1f0 + 1))(1648, 0);
        if (!value_5)
            return aTheGameGaveNoM;
        value_6 = value_5;
        ((long (*)())radio_and_sound_block_3ef200)(value_5, *((uint64 *)pointer_1 + 4));
        *(uint64 *)value_6 = value_6;
        AT(uint32, value_6, 1568) = *pointer_1 & 0x7FFF7FFF;
        AT(uint8, value_6, 1625) = 1;
        *(uint64 *)(arg_1 + 8LL * value_2 + 64) = value_6;
        AT(uint32, arg_1, 2112) = value_2 + 1;
        *((uint64 *)pointer_1 + 3) = value_6;
    }
    if (!insert_label_into_game_table(arg_1, (uint64 *)pointer_1))
        return aNoRoomForAnoth_1;
    *(uint32 *)(*((uint64 *)pointer_1 + 4) + 1LL) = -1431658494;
    AT(uint8, arg_1, 2424) = 1;
    return 0;
}

// Removes a text label a mod set and restores the game's text.
int64 clear_text_label(int arg_1) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, station, value_7, value_8, value_9;
    int128 wide_1, wide_2, wide_3;
    char *text_1;

    LOW32(value_1) = arg_1;
    if ((uint64)radio_and_sound_block_3ef1f0 && (memcpy_import(), value_8)) {
        memcpy_import();
        value_2 = 0;
        if ((int)value_8 > 0)
            value_2 = value_8;
    } else {
        value_2 = 0;
    }
    value_3 = 0;
    while (1) {
        if (arg_1) {
            if (*(uint32 *)((char *)&radio_and_sound_data_3ef220 + value_3) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3ef220 + value_3;
                if (!value_2)
                    goto LABEL_27;
                goto LABEL_21;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3ef220 + value_3 + 48) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3ef220 + value_3 + 48;
                if (!value_2)
                    goto LABEL_27;
                goto LABEL_21;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3ef220 + value_3 + 96) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3ef220 + value_3 + 96;
                if (value_2)
                    goto LABEL_21;
            LABEL_27:
                LOW32(value_1) = 0;
                return (uint32)value_1;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3ef220 + value_3 + 144) == arg_1)
                break;
        }
        value_3 += 192;
        if (value_3 == 2304)
            goto LABEL_27;
    }
    text_1 = (char *)&radio_and_sound_data_3ef220 + value_3 + 144;
    if (!value_2)
        goto LABEL_27;
LABEL_21:
    if (!text_1[40])
        goto LABEL_27;
    text_1[40] = 0;
    *(uint32 *)(*((uint64 *)text_1 + 4) + 1LL) = -1431658478;
    AT(uint8, value_2, 2424) = 1;
    value_4 = *((uint64 *)&radio_and_sound_block_3efb20 + 1);
    if (*((uint64 *)&radio_and_sound_block_3efb20 + 1) == *((uint64 *)text_1 + 3) &&
        (value_1 = radio_and_sound_block_3efb20, value_7 = radio_and_sound_block_3efb30, radio_and_sound_block_3efb20 = 0,
         radio_and_sound_block_3efb30 = 0, value_1) &&
        value_7 && (*((int64(**)(int64, uint64)) & radio_and_sound_block_3ef200 + 1))(value_2, 0) == value_1 &&
        ((memcpy_import(), value_8 == value_4) || value_8 == value_7)) {
        value_8 = value_7;
        wide_1 = 0;
        wide_2 = 0;
        wide_3 = radio_and_sound_block_16bc30;
        value_9 = 89;
        radio_and_sound_long_3ef210(value_1, &value_8);
        LOW8(value_1) = 1;
    } else {
        value_5 = (*((int64(**)(int64, uint64)) & radio_and_sound_block_3ef200 + 1))(value_2, 0);
        LOW8(value_1) = 1;
        if (value_5) {
            value_6 = value_5;
            memcpy_import();
            if (value_8 == *((uint64 *)text_1 + 3)) {
                station = find_station_by_hash(value_2, 1389740740);
                if (station) {
                    value_8 = station;
                    wide_1 = 0;
                    wide_2 = 0;
                    wide_3 = radio_and_sound_block_16bc30;
                    value_9 = 89;
                    radio_and_sound_long_3ef210(value_6, &value_8);
                }
            }
        }
    }
    return (uint32)value_1;
}

// Stores a mod's text for a label hash and adds it to the game's table.
int64 set_text_label_100440(int arg_1, int64 arg_2) {
    int64 value_1, value_2, result, value_3;
    int value_4;
    char *text_1;

    if ((uint64)radio_and_sound_block_3ef1f0 && (memcpy_import(), value_3)) {
        memcpy_import();
        value_1 = 0;
        if (value_4 > 0)
            value_1 = value_3;
    } else {
        value_1 = 0;
    }
    value_2 = 0;
    while (1) {
        if (!arg_1)
            goto LABEL_8;
        if (*(uint32 *)((char *)&radio_and_sound_data_3ef220 + value_2) == arg_1) {
            text_1 = (char *)&radio_and_sound_data_3ef220 + value_2;
            if (!value_1)
                return 0;
            goto LABEL_21;
        }
        if (*(uint32 *)((char *)&radio_and_sound_data_3ef220 + value_2 + 48) == arg_1) {
            text_1 = (char *)&radio_and_sound_data_3ef220 + value_2 + 48;
            if (!value_1)
                return 0;
            goto LABEL_21;
        }
        if (*(uint32 *)((char *)&radio_and_sound_data_3ef220 + value_2 + 96) == arg_1)
            break;
        if (*(uint32 *)((char *)&radio_and_sound_data_3ef220 + value_2 + 144) == arg_1) {
            text_1 = (char *)&radio_and_sound_data_3ef220 + value_2 + 144;
            if (!value_1)
                return 0;
            goto LABEL_21;
        }
    LABEL_8:
        value_2 += 192;
        if (value_2 == 2304)
            return 0;
    }
    text_1 = (char *)&radio_and_sound_data_3ef220 + value_2 + 96;
    if (!value_1)
        return 0;
LABEL_21:
    if (text_1[40]) {
        *((uint64 *)text_1 + 2) = arg_2;
        LOW8(result) = insert_label_into_game_table(value_1, (uint64 *)text_1);
        return result;
    }
    return 0;
}

// Appends an entry for a label to the game's text table if absent.
char insert_label_into_game_table(int64 arg_1, uint64 *pointer_1) {
    int64 value_1, value_3, value_5, value_6, value_7;
    int value_2;
    char result;
    uint64 value_4;
    Vec128 vector_1;
    uint16 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;

    pointer_2 = (uint16 *)(arg_1 + 16);
    memcpy_import();
    memcpy_import();
    pointer_3 = pointer_5;
    memcpy_import();
    pointer_4 = 0;
    if (pointer_5 && (uint16)pointer_5) {
        value_1 = (uint16)pointer_5;
        pointer_4 = 0;
        while (*pointer_3 != 1389740740) {
            pointer_3 += 6;
            if (!--value_1)
                goto LABEL_8;
        }
        pointer_4 = pointer_3;
    }
LABEL_8:
    value_2 = *(uint32 *)pointer_1;
    memcpy_import();
    memcpy_import();
    if (pointer_5 && (uint16)pointer_5) {
        value_3 = 0;
        while (pointer_5[value_3] != value_2) {
            value_3 += 6;
            if (6LL * (uint16)pointer_5 == value_3)
                goto LABEL_13;
        }
        pointer_5[value_3 + 1] = *((uint32 *)pointer_1 + 1);
        *(uint64 *)&pointer_5[value_3 + 2] = pointer_1[2];
        return 1;
    }
LABEL_13:
    result = 0;
    if ((uint16)pointer_5 <= 0x5Fu && pointer_4) {
        if (!radio_and_sound_long_3efb40) {
            radio_and_sound_long_3efb40 = (*((int64(**)(int64, uint16 *)) & radio_and_sound_block_3ef1f0 + 1))(2304, pointer_2);
            if (!radio_and_sound_long_3efb40)
                return 0;
        }
        vector_1 = (Vec128)*pointer_1;
        value_4 = pointer_1[2];
        value_5 = *((uint64 *)pointer_4 + 2);
        memcpy_import();
        value_6 = (int64)pointer_5;
        if (pointer_5 != (uint32 *)radio_and_sound_long_3efb40) {
            memcpy_import();
            value_6 = radio_and_sound_long_3efb40;
            AT(uint64, arg_1, 8) = radio_and_sound_long_3efb40;
            AT(uint16, arg_1, 18) = 96;
        }
        value_7 = value_6 + 24LL * (uint16)pointer_5;
        mm_storel_ps((double *)value_7, vector_1);
        AT(uint64, value_7, 8) = value_4;
        AT(uint64, value_7, 16) = value_5;
        *pointer_2 = (uint16)pointer_5 + 1;
        return 1;
    }
    return result;
}

// Switches the player's radio to a given station.
char *play_radio_station(uint32 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_3, value_4, station, value_5, station_2, value_6, value_7, value_8, value_9, value_10, value_11, value_12;
    int64 value_13, value_14;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    char *text_1;
    char *text_2;

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    text_1 = aTheRadioIsnTMa;
    if (!(uint64)radio_and_sound_block_3ef1f0)
        return text_1;
    memcpy_import();
    value_1 = value_12;
    if (!value_12)
        return text_1;
    memcpy_import();
    if ((int)value_12 <= 0)
        return text_1;
    if (*((uint64 *)&radio_and_sound_block_3efb30 + 1) && *((uint64 *)&radio_and_sound_block_3efb30 + 1) != arg_2) {
    LABEL_11:
        value_3 = 0;
        goto LABEL_12;
    }
    wide_1 = radio_and_sound_block_3efb20;
    value_2 = radio_and_sound_block_3efb30;
    radio_and_sound_block_3efb20 = 0;
    radio_and_sound_block_3efb30 = 0;
    value_3 = 0;
    if ((uint64)wide_1 && value_2) {
        value_14 = *((uint64 *)&wide_1 + 1);
        if ((*((int64(**)(int64, uint64, uint64)) & radio_and_sound_block_3ef200 + 1))(value_12, 0, 0) == (uint64)wide_1) {
            memcpy_import();
            if (value_12 == value_14 || value_12 == value_2) {
                value_12 = value_2;
                wide_3 = 0;
                wide_4 = 0;
                wide_5 = radio_and_sound_block_16bc30;
                value_13 = 89;
                radio_and_sound_long_3ef210(wide_1, &value_12);
                value_3 = value_2;
                if (arg_1)
                    goto LABEL_13;
                return 0;
            }
        }
        goto LABEL_11;
    }
LABEL_12:
    if (!arg_1)
        return 0;
LABEL_13:
    value_4 = 0;
    while (1) {
        if (*(uint32 *)((char *)&radio_and_sound_data_3ef220 + value_4) == arg_1) {
            text_2 = (char *)&radio_and_sound_data_3ef220 + value_4;
            goto LABEL_28;
        }
        if (*(uint32 *)((char *)&radio_and_sound_data_3ef220 + value_4 + 48) == arg_1) {
            text_2 = (char *)&radio_and_sound_data_3ef220 + value_4 + 48;
            goto LABEL_28;
        }
        if (*(uint32 *)((char *)&radio_and_sound_data_3ef220 + value_4 + 96) == arg_1) {
            text_2 = (char *)&radio_and_sound_data_3ef220 + value_4 + 96;
            goto LABEL_28;
        }
        if (*(uint32 *)((char *)&radio_and_sound_data_3ef220 + value_4 + 144) == arg_1) {
            text_2 = (char *)&radio_and_sound_data_3ef220 + value_4 + 144;
            goto LABEL_28;
        }
        if (*(uint32 *)((char *)&radio_and_sound_data_3ef220 + value_4 + 192) == arg_1) {
            text_2 = (char *)&radio_and_sound_data_3ef220 + value_4 + 192;
            goto LABEL_28;
        }
        if (*(uint32 *)((char *)&radio_and_sound_data_3ef220 + value_4 + 240) == arg_1)
            break;
        value_4 += 288;
        if (value_4 == 2304)
            goto LABEL_29;
    }
    text_2 = (char *)&radio_and_sound_data_3ef220 + value_4 + 240;
LABEL_28:
    if (!text_2[40])
        return aNoSuchStation;
LABEL_29:
    value_14 = value_3;
    station = find_station_by_hash(value_1, arg_1);
    if (!station)
        return aNoSuchStation;
    station_2 = station;
    value_6 = (*((int64(**)(int64, int64, int64)) & radio_and_sound_block_3ef200 + 1))(value_1, 1, value_5);
    if (value_6) {
        value_7 = value_6;
        wide_2 = radio_and_sound_block_3efb20;
        value_8 = radio_and_sound_block_3efb30;
        radio_and_sound_block_3efb20 = 0;
        radio_and_sound_block_3efb30 = 0;
        value_9 = 0;
        if ((uint64)wide_2) {
            value_10 = value_14;
            if (!value_8) {
            LABEL_43:
                if (value_9)
                    value_10 = value_9;
                if (!value_10) {
                    memcpy_import();
                    value_10 = value_12;
                }
                *(uint64 *)&radio_and_sound_block_3efb20 = value_7;
                *((uint64 *)&radio_and_sound_block_3efb20 + 1) = station_2;
                *(uint64 *)&radio_and_sound_block_3efb30 = value_10;
                *((uint64 *)&radio_and_sound_block_3efb30 + 1) = arg_2;
                value_12 = station_2;
                wide_3 = 0;
                wide_4 = 0;
                wide_5 = radio_and_sound_block_16bc30;
                value_13 = 89;
                radio_and_sound_long_3ef210(value_7, &value_12);
                return 0;
            }
            value_11 = value_8;
            value_9 = 0;
            if ((*((int64(**)(int64, uint64, uint64)) & radio_and_sound_block_3ef200 + 1))(value_1, 0, wide_2) == (uint64)wide_2) {
                memcpy_import();
                value_9 = value_11;
                if (value_12 == *((uint64 *)&wide_2 + 1) || value_12 == value_11) {
                    value_12 = value_11;
                    wide_3 = 0;
                    wide_4 = 0;
                    wide_5 = radio_and_sound_block_16bc30;
                    value_13 = 89;
                    radio_and_sound_long_3ef210(wide_2, &value_12);
                } else {
                    value_9 = 0;
                }
            }
        }
        value_10 = value_14;
        goto LABEL_43;
    }
    return aNoRadioPlaying;
}

// Re-adds made radio stations and labels after the game dropped them.
void *restore_added_stations(void) {
    int64 value_1, i, value_3, value_4;
    int value_2;
    uint32 *pointer_1;
    void *result;

    if ((uint64)radio_and_sound_block_3ef1f0 && (memcpy_import(), value_4)) {
        memcpy_import();
        value_1 = 0;
        if ((int)value_4 > 0)
            value_1 = value_4;
    } else {
        value_1 = 0;
    }
    pointer_1 = (uint32 *)&radio_and_sound_data_3ef220;
    for (i = 0; i != 2304; i += 48) {
        if (value_1 && *((uint8 *)pointer_1 + 40)) {
            if (find_station_by_hash(value_1, *(uint32 *)((char *)&radio_and_sound_data_3ef220 + i)) == *((uint64 *)pointer_1 + 3) &&
                (value_2 = *(uint32 *)((char *)&radio_and_sound_data_3ef220 + i), memcpy_import(), memcpy_import(), value_4) &&
                (uint16)value_4) {
                value_3 = 0;
                while (AT(uint32, value_4, value_3) != value_2) {
                    value_3 += 24;
                    if (24LL * (uint16)value_4 == value_3)
                        goto LABEL_8;
                }
            } else {
            LABEL_8:
                append_station_to_game(value_1, pointer_1);
            }
        }
        result = &radio_and_sound_data_3ef220;
        pointer_1 = (uint32 *)((char *)&radio_and_sound_data_3ef220 + i + 48);
    }
    return result;
}

// Checks sample rate, channel count and bit depth of a wave format.
bool is_wave_format_supported(int64 arg_1) {
    int16 value_1;

    if ((uint32)(*(uint32 *)arg_1 - 100) > 0x5DB9C || (uint16)(AT(uint16, arg_1, 4) - 1) > 7u)
        return 0;
    value_1 = AT(uint16, arg_1, 6);
    if (AT(uint8, arg_1, 8))
        return value_1 == 32;
    else
        return ((value_1 - 8) & 0xFFE7) == 0;
}

// Claims a mixer channel for a wave format and returns its id.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/radio_and_sound.s.
int64 open_mixer_channel(int64 arg_1, double amount_1) {
    int64 result, value_3, value_4, value_5, value_7, value_8;
    int16 value_1;
    char value_2;
    double amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13,
        amount_14, amount_15;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9;
    int value_6;
    char *text_1;
    Vec128 buffer_1[8];

    result = 0;
    if ((uint32)(*(uint32 *)arg_1 - 100) <= 0x5DB9C && (uint16)(AT(uint16, arg_1, 4) - 1) <= 7u) {
        value_1 = AT(uint16, arg_1, 6);
        if (AT(uint8, arg_1, 8)) {
            if (value_1 != 32)
                return result;
        } else if (((value_1 - 8) & 0xFFE7) != 0) {
            return result;
        }
        while (1) {
            value_2 = radio_and_sound_byte_477530;
            radio_and_sound_byte_477530 = 1;
            if (!value_2)
                break;
            mm_pause();
        }
        if (*(float *)&radio_and_sound_int_3f4cfc == 0.0) {
            value_3 = 0;
            amount_2 = *(double *)&radio_and_sound_long_16d128;
            amount_3 = *(double *)&long_16d1c8;
            *(uint64 *)&vector_1.m128d_f64[0] = long_16d138;
            vector_2 = (Vec128)(uint64)long_16d040;
            amount_4 = *(double *)&radio_and_sound_long_16d208;
            amount_5 = *(double *)&radio_and_sound_long_16d0f8;
            amount_6 = *(double *)&radio_and_sound_long_16d180;
            do {
                amount_7 = (double)(int)value_3 * *(double *)&radio_and_sound_long_16d2f8;
                value_5 = 0;
                vector_6 = 0;
                amount_15 = amount_7;
                do {
                    amount_10 = (double)((int)value_5 - 7) - amount_7;
                    vector_7.m128d_f64[1] = 0.0;
                    amount_11 = amount_10 * amount_2 + amount_3;
                    vector_8 = (Vec128) * ((uint64 *)&data_16b370 + (amount_11 < 0.0));
                    vector_8.m128d_f64[0] = vector_8.m128d_f64[0] + amount_11;
                    amount_12 = (amount_11 - mm_cvtepi32_pd(mm_cvttpd_epi32(vector_8)).m128d_f64[0]) * *(double *)&long_16d380;
                    amount_13 =
                        (amount_12 * amount_12 / *(double *)&radio_and_sound_long_16d0a0 *
                             (amount_12 * amount_12 / *(double *)&long_16d238 *
                                  (amount_12 * amount_12 / *(double *)&radio_and_sound_long_16d028 *
                                       (amount_12 * amount_12 / *(double *)&radio_and_sound_long_16d008 *
                                            (amount_12 * amount_12 / *(double *)&radio_and_sound_long_16d330 *
                                                 (amount_12 * amount_12 / *(double *)&radio_and_sound_long_16d020 + vector_1.m128d_f64[0]) +
                                             vector_1.m128d_f64[0]) +
                                        vector_1.m128d_f64[0]) +
                                   vector_1.m128d_f64[0]) +
                              vector_1.m128d_f64[0]) +
                         vector_1.m128d_f64[0]) *
                        amount_12;
                    if (((int)vector_8.m128d_f64[0] & 1) != 0)
                        amount_13 = -amount_13;
                    if (amount_4 <= amount_10 || (amount_8 = vector_1.m128d_f64[0], amount_10 <= *(double *)&radio_and_sound_long_16d2d8)) {
                        vector_9 = (Vec128) * ((uint64 *)&data_16b370 + (amount_10 < 0.0));
                        vector_9.m128d_f64[0] = vector_9.m128d_f64[0] + amount_10;
                        value_6 = (int)vector_9.m128d_f64[0];
                        vector_9.m128d_f64[0] =
                            (amount_10 - mm_cvtepi32_pd(mm_cvttpd_epi32(vector_9)).m128d_f64[0]) * *(double *)&long_16d380;
                        amount_14 =
                            (vector_9.m128d_f64[0] * vector_9.m128d_f64[0] / *(double *)&radio_and_sound_long_16d0a0 *
                                 (vector_9.m128d_f64[0] * vector_9.m128d_f64[0] / *(double *)&long_16d238 *
                                      (vector_9.m128d_f64[0] * vector_9.m128d_f64[0] / *(double *)&radio_and_sound_long_16d028 *
                                           (vector_9.m128d_f64[0] * vector_9.m128d_f64[0] / *(double *)&radio_and_sound_long_16d008 *
                                                (vector_9.m128d_f64[0] * vector_9.m128d_f64[0] / *(double *)&radio_and_sound_long_16d330 *
                                                     (vector_9.m128d_f64[0] * vector_9.m128d_f64[0] /
                                                          *(double *)&radio_and_sound_long_16d020 +
                                                      vector_1.m128d_f64[0]) +
                                                 vector_1.m128d_f64[0]) +
                                            vector_1.m128d_f64[0]) +
                                       vector_1.m128d_f64[0]) +
                                  vector_1.m128d_f64[0]) +
                             vector_1.m128d_f64[0]) *
                            vector_9.m128d_f64[0];
                        if ((value_6 & 1) != 0)
                            amount_14 = -amount_14;
                        amount_8 = amount_14 / (amount_10 * *(double *)&long_16d380);
                        amount_7 = amount_15;
                    }
                    vector_7.m128d_f64[0] = amount_10 * amount_2;
                    amount_9 = AS_DOUBLE(*(uint128 *)&mm_cmplt_sd(vector_7, vector_1) &
                                         AS_UINT64(((amount_13 + amount_13) * amount_13 + vector_2.m128d_f64[0]) * amount_6 +
                                                   amount_13 * amount_3 + amount_5) &
                                         *(uint128 *)&mm_cmplt_sd(vector_2, vector_7)) *
                               amount_8;
                    buffer_1[0].m128d_f64[value_5] = amount_9;
                    vector_6.m128d_f64[0] = vector_6.m128d_f64[0] + amount_9;
                    ++value_5;
                } while (value_5 != 16);
                value_4 = value_3 << 6;
                vector_3 = mm_unpacklo_pd(vector_6, vector_6);
                vector_4 = buffer_1[2];
                vector_5 = buffer_1[3];
                *(Vec128 *)((char *)&radio_and_sound_data_3f4ce0 + value_4) = mm_unpacklo_pd(
                    (Vec128)mm_cvtpd_ps(mm_div_pd(buffer_1[0], vector_3)), (Vec128)mm_cvtpd_ps(mm_div_pd(buffer_1[1], vector_3)));
                *(Vec128 *)((char *)&radio_and_sound_data_3f4ce0 + value_4 + 16) =
                    mm_unpacklo_pd((Vec128)mm_cvtpd_ps(mm_div_pd(vector_4, vector_3)), (Vec128)mm_cvtpd_ps(mm_div_pd(vector_5, vector_3)));
                *(Vec128 *)((char *)&radio_and_sound_data_3f4ce0 + value_4 + 32) = mm_unpacklo_pd(
                    (Vec128)mm_cvtpd_ps(mm_div_pd(buffer_1[4], vector_3)), (Vec128)mm_cvtpd_ps(mm_div_pd(buffer_1[5], vector_3)));
                *(Vec128 *)((char *)&radio_and_sound_data_3f4ce0 + value_4 + 48) = mm_unpacklo_pd(
                    (Vec128)mm_cvtpd_ps(mm_div_pd(buffer_1[6], vector_3)), (Vec128)mm_cvtpd_ps(mm_div_pd(buffer_1[7], vector_3)));
                ++value_3;
            } while (value_3 != 257);
        }
        value_7 = 0;
        while (1) {
            if (!*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_7)) {
                value_8 = arg_1;
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_7;
                goto LABEL_32;
            }
            if (!*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_7 + 3984)) {
                value_8 = arg_1;
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_7 + 3984;
                goto LABEL_32;
            }
            if (!*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_7 + 7968)) {
                value_8 = arg_1;
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_7 + 7968;
                goto LABEL_32;
            }
            if (!*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_7 + 11952))
                break;
            value_7 += 15936;
            if (value_7 == 509952) {
                result = 0;
                goto LABEL_35;
            }
        }
        value_8 = arg_1;
        text_1 = (char *)&radio_and_sound_data_3f8d20 + value_7 + 11952;
    LABEL_32:
        memset();
        result = 1;
        if (radio_and_sound_int_475520 != 0x7FFFFFFF)
            result = (uint32)(radio_and_sound_int_475520 + 1);
        radio_and_sound_int_475520 = result;
        *((uint32 *)text_1 + 3) = AT(uint32, value_8, 8);
        AT(uint64, text_1, 4) = *(uint64 *)value_8;
        *((uint32 *)text_1 + 5) = 1065353216;
        AT(uint128, text_1, 40) = block_16c4f0;
        AT(uint128, text_1, 24) = AT(uint128, text_1, 40);
        *(uint32 *)text_1 = result;
    LABEL_35:
        radio_and_sound_byte_477530 = 0;
    }
    return result;
}
#endif

// Frees the mixer channel with the given id.
char close_mixer_channel(int arg_1) {
    int64 value_1;
    char *text_1;

    while (1) {
        LOW8(text_1) = radio_and_sound_byte_477530;
        radio_and_sound_byte_477530 = 1;
        if (!(uint8)text_1)
            break;
        mm_pause();
    }
    if (arg_1 > 0) {
        value_1 = 0;
        text_1 = (char *)&radio_and_sound_data_3f8d20;
        while (1) {
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 3984) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 3984;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 7968) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 7968;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 11952) == arg_1)
                break;
            value_1 += 15936;
            if (value_1 == 509952)
                goto LABEL_16;
        }
        text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 11952;
    LABEL_15:
        *(uint32 *)text_1 = 0;
    }
LABEL_16:
    radio_and_sound_byte_477530 = 0;
    return (char)text_1;
}

// Appends a sound buffer to a channel's queue.
char queue_mixer_buffer(int arg_1, int128 *pointer_1) {
    char value_1, result;
    int64 value_2, value_10;
    uint32 value_3, value_6;
    int value_4, value_7, value_8, value_9;
    bool value_5;
    int128 wide_1, wide_2;
    char *text_1;

    while (1) {
        value_1 = radio_and_sound_byte_477530;
        radio_and_sound_byte_477530 = 1;
        if (!value_1)
            break;
        mm_pause();
    }
    if (arg_1 <= 0)
        goto LABEL_22;
    value_2 = 0;
    while (1) {
        if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_2) == arg_1) {
            text_1 = (char *)&radio_and_sound_data_3f8d20 + value_2;
            if (!*(uint64 *)pointer_1)
                goto LABEL_22;
            goto LABEL_18;
        }
        if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_2 + 3984) == arg_1) {
            text_1 = (char *)&radio_and_sound_data_3f8d20 + value_2 + 3984;
            if (!*(uint64 *)pointer_1)
                goto LABEL_22;
            goto LABEL_18;
        }
        if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_2 + 7968) == arg_1) {
            text_1 = (char *)&radio_and_sound_data_3f8d20 + value_2 + 7968;
            if (!*(uint64 *)pointer_1)
                goto LABEL_22;
            goto LABEL_18;
        }
        if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_2 + 11952) == arg_1)
            break;
        value_2 += 15936;
        if (value_2 == 509952)
            goto LABEL_22;
    }
    text_1 = (char *)&radio_and_sound_data_3f8d20 + value_2 + 11952;
    if (!*(uint64 *)pointer_1)
        goto LABEL_22;
LABEL_18:
    value_3 = *((uint32 *)pointer_1 + 3);
    if (value_3 && (value_4 = *((uint32 *)text_1 + 783), value_4 + *((uint32 *)text_1 + 917) <= 63) &&
        (value_5 = value_3 <= *((uint32 *)pointer_1 + 4), value_6 = value_3 - *((uint32 *)pointer_1 + 4), !value_5) &&
        *((uint32 *)pointer_1 + 5) <= value_6) {
        value_7 = *((uint32 *)text_1 + 782);
        *((uint32 *)text_1 + 783) = value_4 + 1;
        value_8 = value_7 + value_4 + 63;
        value_9 = value_4 + value_7;
        if (value_9 >= 0)
            value_8 = value_9;
        value_10 = 48LL * (int)(value_9 - (value_8 & 0xFFFFFFC0));
        wide_1 = *pointer_1;
        wide_2 = pointer_1[1];
        *(uint128 *)&text_1[value_10 + 88] = pointer_1[2];
        *(uint128 *)&text_1[value_10 + 72] = wide_2;
        *(uint128 *)&text_1[value_10 + 56] = wide_1;
        result = 1;
    } else {
    LABEL_22:
        result = 0;
    }
    radio_and_sound_byte_477530 = 0;
    return result;
}

// Sets a channel's playing flag.
char set_mixer_channel_playing(int arg_1, char arg_2) {
    int64 value_1;
    char *text_1;

    while (1) {
        LOW8(text_1) = radio_and_sound_byte_477530;
        radio_and_sound_byte_477530 = 1;
        if (!(uint8)text_1)
            break;
        mm_pause();
    }
    if (arg_1 > 0) {
        value_1 = 0;
        text_1 = (char *)&radio_and_sound_data_3f8d20;
        while (1) {
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 3984) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 3984;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 7968) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 7968;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 11952) == arg_1)
                break;
            value_1 += 15936;
            if (value_1 == 509952)
                goto LABEL_16;
        }
        text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 11952;
    LABEL_15:
        text_1[16] = arg_2;
    }
LABEL_16:
    radio_and_sound_byte_477530 = 0;
    return (char)text_1;
}

// Sets left and right volume of a channel.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/radio_and_sound.s.
char set_mixer_channel_volume(int arg_1, float fmaxf_2, float fmaxf_3, double amount_1, double amount_2) {
    Vec128 vector_1, vector_2;
    int64 value_1;
    float amount_3, fminf_2;
    char *text_1;

    while (1) {
        LOW8(text_1) = radio_and_sound_byte_477530;
        radio_and_sound_byte_477530 = 1;
        if (!(uint8)text_1)
            break;
        mm_pause();
    }
    if (arg_1 > 0) {
        vector_1.m128_f32[0] = fmaxf(fmaxf_2, 0.0);
        vector_2.m128_f32[0] = fmaxf(fmaxf_3, 0.0);
        value_1 = 0;
        text_1 = (char *)&radio_and_sound_data_3f8d20;
        while (1) {
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 3984) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 3984;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 7968) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 7968;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 11952) == arg_1)
                break;
            value_1 += 15936;
            if (value_1 == 509952)
                goto LABEL_17;
        }
        text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 11952;
    LABEL_15:
        amount_3 = mm_cmplt_ss((Vec128)(uint32)int_16c800, vector_2).m128_f32[0];
        fminf_2 = fminf(vector_2.m128_f32[0], *(float *)&int_16c6d0);
        *((uint32 *)text_1 + 6) =
            AS_UINT32(fminf(vector_1.m128_f32[0], *(float *)&int_16c6d0)) & mm_cmplt_ss((Vec128)(uint32)int_16c800, vector_1).m128_u32[0];
        AT(uint64, text_1, 28) = 0;
        *((uint32 *)text_1 + 9) = LOW32(fminf_2) & LOW32(amount_3);
        if (!text_1[3940])
            AT(uint128, text_1, 40) = AT(uint128, text_1, 24);
    }
LABEL_17:
    radio_and_sound_byte_477530 = 0;
    return (char)text_1;
}
#endif

// Sets a channel's gains from an array of values.
char set_mixer_channel_gains(int arg_1, uint32 *pointer_1, double amount_1) {
    int64 value_1;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    float fminf_2, fminf_3, fminf_4, fminf_5;
    char *text_1;

    while (1) {
        LOW8(text_1) = radio_and_sound_byte_477530;
        radio_and_sound_byte_477530 = 1;
        if (!(uint8)text_1)
            break;
        mm_pause();
    }
    if (arg_1 > 0) {
        value_1 = 0;
        text_1 = (char *)&radio_and_sound_data_3f8d20;
        while (1) {
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 3984) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 3984;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 7968) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 7968;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 11952) == arg_1)
                break;
            value_1 += 15936;
            if (value_1 == 509952)
                goto LABEL_29;
        }
        text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 11952;
    LABEL_15:
        vector_1 = (Vec128)*pointer_1;
        if (vector_1.m128_f32[0] <= *(float *)&int_16c800)
            LOW32(fminf_2) = mm_cmple_ss(vector_1, (Vec128)(uint32)int_16c800).m128_u32[0] & int_16c800;
        else
            fminf_2 = AS(float, fminf(AS(vec_f4, vector_1.m128_f32[0]), AS(vec_f4, *(float *)&int_16c6d0)));
        vector_2 = (Vec128)pointer_1[1];
        if (vector_2.m128_f32[0] <= *(float *)&int_16c800)
            LOW32(fminf_3) = mm_cmple_ss(vector_2, (Vec128)(uint32)int_16c800).m128_u32[0] & int_16c800;
        else
            fminf_3 = AS(float, fminf(AS(vec_f4, vector_2.m128_f32[0]), AS(vec_f4, *(float *)&int_16c6d0)));
        vector_3 = (Vec128)pointer_1[2];
        if (vector_3.m128_f32[0] <= *(float *)&int_16c800)
            LOW32(fminf_4) = mm_cmple_ss(vector_3, (Vec128)(uint32)int_16c800).m128_u32[0] & int_16c800;
        else
            fminf_4 = AS(float, fminf(AS(vec_f4, vector_3.m128_f32[0]), AS(vec_f4, *(float *)&int_16c6d0)));
        vector_4 = (Vec128)pointer_1[3];
        if (vector_4.m128_f32[0] <= *(float *)&int_16c800)
            LOW32(fminf_5) = mm_cmple_ss(vector_4, (Vec128)(uint32)int_16c800).m128_u32[0] & int_16c800;
        else
            fminf_5 = AS(float, fminf(AS(vec_f4, vector_4.m128_f32[0]), AS(vec_f4, *(float *)&int_16c6d0)));
        *((float *)text_1 + 6) = fminf_2;
        *((float *)text_1 + 7) = fminf_3;
        *((float *)text_1 + 8) = fminf_4;
        *((float *)text_1 + 9) = fminf_5;
        if (!text_1[3940])
            AT(uint128, text_1, 40) = AT(uint128, text_1, 24);
    }
LABEL_29:
    radio_and_sound_byte_477530 = 0;
    return (char)text_1;
}

// Sets or clears a channel's filter coefficients.
char set_mixer_channel_filter(int arg_1, int64 arg_2, double amount_1, double amount_2) {
    int64 value_1;
    float amount_3, amount_4, amount_5;
    bool value_2;
    char *text_1;

    while (1) {
        LOW8(text_1) = radio_and_sound_byte_477530;
        radio_and_sound_byte_477530 = 1;
        if (!(uint8)text_1)
            break;
        mm_pause();
    }
    if (arg_1 > 0) {
        value_1 = 0;
        text_1 = (char *)&radio_and_sound_data_3f8d20;
        while (1) {
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 3984) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 3984;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 7968) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 7968;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 11952) == arg_1)
                break;
            value_1 += 15936;
            if (value_1 == 509952)
                goto LABEL_22;
        }
        text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 11952;
    LABEL_15:
        amount_3 = AT(float, arg_2, 4);
        if (amount_3 >= 0.0) {
            amount_4 = *(float *)&int_16c594;
            if (*(float *)&int_16c594 >= amount_3) {
                amount_5 = AT(float, arg_2, 8);
                if (amount_5 > 0.0 && *(float *)&int_16c648 >= amount_5 && *(uint32 *)arg_2 <= 3u) {
                    *((uint32 *)text_1 + 990) = AT(uint32, arg_2, 8);
                    *((uint64 *)text_1 + 494) = *(uint64 *)arg_2;
                    value_2 = *(uint32 *)arg_2 == 0 && amount_4 <= AT(float, arg_2, 4);
                    text_1[3964] = *(uint32 *)arg_2 != 0 || amount_4 > AT(float, arg_2, 4);
                    if (value_2)
                        *((uint128 *)text_1 + 248) = 0;
                }
            }
        }
    }
LABEL_22:
    radio_and_sound_byte_477530 = 0;
    return (char)text_1;
}

// Sets a channel's playback speed within limits.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/radio_and_sound.s.
char set_mixer_channel_pitch(int arg_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 value_1;
    Vec128 vector_2;
    char *text_1;

    while (1) {
        LOW8(text_1) = radio_and_sound_byte_477530;
        radio_and_sound_byte_477530 = 1;
        if (!(uint8)text_1)
            break;
        mm_pause();
    }
    if (arg_1 > 0) {
        value_1 = 0;
        text_1 = (char *)&radio_and_sound_data_3f8d20;
        while (1) {
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 3984) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 3984;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 7968) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 7968;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 11952) == arg_1)
                break;
            value_1 += 15936;
            if (value_1 == 509952)
                goto LABEL_16;
        }
        text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 11952;
    LABEL_15:
        vector_2 = mm_cmplt_ss((Vec128)(uint32)int_16ca18, vector_1);
        *((uint32 *)text_1 + 5) = mm_andnot_ps(vector_2, (Vec128)(uint32)int_16ca18).m128_u32[0] |
                                  AS_UINT32(fminf(vector_1.m128_f32[0], *(float *)&int_16c9ec)) & vector_2.m128_i32[0];
    }
LABEL_16:
    radio_and_sound_byte_477530 = 0;
    return (char)text_1;
}
#endif

// Returns current context, queued count and played samples of a channel.
char get_mixer_channel_state(int arg_1, int64 arg_2) {
    char value_1, result;
    int64 value_2, value_4, value_5;
    int value_3;
    char *text_1;

    while (1) {
        value_1 = radio_and_sound_byte_477530;
        radio_and_sound_byte_477530 = 1;
        if (!value_1)
            break;
        mm_pause();
    }
    if (arg_1 <= 0) {
    LABEL_10:
        result = 0;
    } else {
        value_2 = 0;
        while (1) {
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_2) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_2;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_2 + 3984) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_2 + 3984;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_2 + 7968) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_2 + 7968;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_2 + 11952) == arg_1)
                break;
            value_2 += 15936;
            if (value_2 == 509952)
                goto LABEL_10;
        }
        text_1 = (char *)&radio_and_sound_data_3f8d20 + value_2 + 11952;
    LABEL_15:
        value_3 = *((uint32 *)text_1 + 783);
        value_4 = *((uint64 *)text_1 + 459);
        if (value_3)
            value_5 = *(uint64 *)&text_1[48 * *((int *)text_1 + 782) + 88];
        else
            value_5 = 0;
        *(uint32 *)arg_2 = value_3;
        AT(uint64, arg_2, 8) = value_4;
        AT(uint64, arg_2, 16) = value_5;
        result = 1;
    }
    radio_and_sound_byte_477530 = 0;
    return result;
}

// Takes the next finished buffer notice from a channel.
char pop_finished_mixer_buffer(int arg_1, uint64 *pointer_1) {
    char value_1, result;
    int64 value_2, value_4;
    int value_3, value_5;
    char *text_1;

    while (1) {
        value_1 = radio_and_sound_byte_477530;
        radio_and_sound_byte_477530 = 1;
        if (!value_1)
            break;
        mm_pause();
    }
    if (arg_1 <= 0)
        goto LABEL_19;
    value_2 = 0;
    while (1) {
        if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_2) == arg_1) {
            text_1 = (char *)&radio_and_sound_data_3f8d20 + value_2;
            goto LABEL_15;
        }
        if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_2 + 3984) == arg_1) {
            text_1 = (char *)&radio_and_sound_data_3f8d20 + value_2 + 3984;
            goto LABEL_15;
        }
        if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_2 + 7968) == arg_1) {
            text_1 = (char *)&radio_and_sound_data_3f8d20 + value_2 + 7968;
            goto LABEL_15;
        }
        if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_2 + 11952) == arg_1)
            break;
        value_2 += 15936;
        if (value_2 == 509952)
            goto LABEL_19;
    }
    text_1 = (char *)&radio_and_sound_data_3f8d20 + value_2 + 11952;
LABEL_15:
    value_3 = *((uint32 *)text_1 + 917);
    if (value_3) {
        value_4 = *((int *)text_1 + 916);
        value_5 = value_4 + 64;
        if ((int)value_4 + 1 >= 0)
            value_5 = value_4 + 1;
        *pointer_1 = *(uint64 *)&text_1[8 * value_4 + 3152];
        *((uint32 *)text_1 + 916) = value_4 - (value_5 & 0xFFFFFFC0) + 1;
        *((uint32 *)text_1 + 917) = value_3 - 1;
        result = 1;
    } else {
    LABEL_19:
        result = 0;
    }
    radio_and_sound_byte_477530 = 0;
    return result;
}

// Tells whether a channel has finished buffers waiting.
bool has_finished_mixer_buffers(int arg_1) {
    char value_1;
    int64 value_2;
    bool result;
    char *text_1;

    while (1) {
        value_1 = radio_and_sound_byte_477530;
        radio_and_sound_byte_477530 = 1;
        if (!value_1)
            break;
        mm_pause();
    }
    if (arg_1 <= 0) {
    LABEL_10:
        result = 0;
    } else {
        value_2 = 0;
        while (1) {
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_2) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_2;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_2 + 3984) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_2 + 3984;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_2 + 7968) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_2 + 7968;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_2 + 11952) == arg_1)
                break;
            value_2 += 15936;
            if (value_2 == 509952)
                goto LABEL_10;
        }
        text_1 = (char *)&radio_and_sound_data_3f8d20 + value_2 + 11952;
    LABEL_15:
        result = *((uint32 *)text_1 + 917) != 0;
    }
    radio_and_sound_byte_477530 = 0;
    return result;
}

// Drops the queued buffers of a channel and records them as finished.
char flush_mixer_channel(int arg_1) {
    int64 value_1, value_3, value_6, value_9, value_14;
    bool value_2, value_12;
    int value_4, value_5, value_7, value_8, value_10, value_11, value_13;
    Vec128 vector_1;
    int128 wide_1, wide_2, wide_3;
    uint8 *pointer_1;

    while (1) {
        LOW8(pointer_1) = radio_and_sound_byte_477530;
        radio_and_sound_byte_477530 = 1;
        if (!(uint8)pointer_1)
            break;
        mm_pause();
    }
    if (arg_1 <= 0)
        goto LABEL_39;
    value_1 = 0;
    pointer_1 = radio_and_sound_data_3f8d20;
    while (1) {
        if (*(uint32 *)&radio_and_sound_data_3f8d20[value_1] == arg_1) {
            pointer_1 = &radio_and_sound_data_3f8d20[value_1];
            if (!radio_and_sound_data_3f8d20[value_1 + 16])
                goto LABEL_18;
            goto LABEL_16;
        }
        if (*(uint32 *)&radio_and_sound_data_3f8d20[value_1 + 3984] == arg_1) {
            pointer_1 = &radio_and_sound_data_3f8d20[value_1 + 3984];
            if (!radio_and_sound_data_3f8d20[value_1 + 4000])
                goto LABEL_18;
            goto LABEL_16;
        }
        if (*(uint32 *)&radio_and_sound_data_3f8d20[value_1 + 7968] == arg_1)
            break;
        if (*(uint32 *)&radio_and_sound_data_3f8d20[value_1 + 11952] == arg_1) {
            pointer_1 = &radio_and_sound_data_3f8d20[value_1 + 11952];
            if (!radio_and_sound_data_3f8d20[value_1 + 11968])
                goto LABEL_18;
        LABEL_16:
            value_2 = pointer_1[3144] != 0;
            goto LABEL_19;
        }
        value_1 += 15936;
        if (value_1 == 509952)
            goto LABEL_39;
    }
    pointer_1 = &radio_and_sound_data_3f8d20[value_1 + 7968];
    if (radio_and_sound_data_3f8d20[value_1 + 7984])
        goto LABEL_16;
LABEL_18:
    value_2 = 0;
LABEL_19:
    value_3 = *((int *)pointer_1 + 782);
    wide_3 = *(uint128 *)&pointer_1[48 * value_3 + 88];
    wide_2 = *(uint128 *)&pointer_1[48 * value_3 + 72];
    wide_1 = *(uint128 *)&pointer_1[48 * value_3 + 56];
    if (value_2) {
        value_4 = value_3 + 64;
        if ((int)value_3 + 1 >= 0)
            value_4 = value_3 + 1;
        LOW32(value_3) = value_3 - (value_4 & 0xFFFFFFC0) + 1;
        *((uint32 *)pointer_1 + 782) = value_3;
        value_5 = *((uint32 *)pointer_1 + 783) - 1;
        *((uint32 *)pointer_1 + 783) = value_5;
    } else {
        value_5 = *((uint32 *)pointer_1 + 783);
    }
    vector_1 = (Vec128) * ((uint64 *)pointer_1 + 392);
    value_6 = *((uint64 *)pointer_1 + 459);
    if (value_5) {
        value_7 = *((uint32 *)pointer_1 + 917);
        do {
            if (value_7 <= 63) {
                value_9 = *(uint64 *)&pointer_1[48 * (int)value_3 + 88];
                value_10 = *((uint32 *)pointer_1 + 916);
                value_11 = value_10 + value_7 + 63;
                value_12 = value_7 + value_10 < 0;
                value_13 = value_7 + value_10;
                *((uint32 *)pointer_1 + 917) = ++value_7;
                if (!value_12)
                    value_11 = value_13;
                *(uint64 *)&pointer_1[8 * (value_13 - (value_11 & 0xFFFFFFC0)) + 3152] = value_9;
            }
            if (pointer_1[48 * (int)value_3 + 96])
                *((uint64 *)pointer_1 + 459) = 0;
            value_8 = value_3 + 64;
            if ((int)value_3 + 1 >= 0)
                value_8 = value_3 + 1;
            LOW32(value_3) = value_3 - (value_8 & 0xFFFFFFC0) + 1;
            --value_5;
        } while (value_5);
        *((uint32 *)pointer_1 + 782) = value_3;
        *((uint32 *)pointer_1 + 783) = 0;
        pointer_1[3144] = 0;
    }
    *((uint64 *)pointer_1 + 459) = value_6;
    if (value_2) {
        value_14 = 48LL * (int)value_3;
        *(uint128 *)&pointer_1[value_14 + 88] = wide_3;
        *(uint128 *)&pointer_1[value_14 + 72] = wide_2;
        *(uint128 *)&pointer_1[value_14 + 56] = wide_1;
        *((uint32 *)pointer_1 + 783) = 1;
        pointer_1[3144] = 1;
        mm_storel_ps((double *)pointer_1 + 392, vector_1);
    } else {
        pointer_1[3940] = 0;
        *((uint32 *)pointer_1 + 986) = 0;
    }
LABEL_39:
    radio_and_sound_byte_477530 = 0;
    return (char)pointer_1;
}

// Clears the loop count of the current buffer.
char exit_mixer_channel_loop(int arg_1) {
    int64 value_1;
    char *text_1;

    while (1) {
        LOW8(text_1) = radio_and_sound_byte_477530;
        radio_and_sound_byte_477530 = 1;
        if (!(uint8)text_1)
            break;
        mm_pause();
    }
    if (arg_1 > 0) {
        value_1 = 0;
        text_1 = (char *)&radio_and_sound_data_3f8d20;
        while (1) {
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 3984) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 3984;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 7968) == arg_1) {
                text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 7968;
                goto LABEL_15;
            }
            if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_1 + 11952) == arg_1)
                break;
            value_1 += 15936;
            if (value_1 == 509952)
                goto LABEL_16;
        }
        text_1 = (char *)&radio_and_sound_data_3f8d20 + value_1 + 11952;
    LABEL_15:
        *((uint32 *)text_1 + 785) = 0;
    }
LABEL_16:
    radio_and_sound_byte_477530 = 0;
    return (char)text_1;
}

// Mixes all playing channels into a block of 16-bit stereo samples.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/radio_and_sound.s.
int64 mix_sound_block(int64 arg_1, int arg_2) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25,
        vector_26, vector_27, vector_28;
    Vec128 vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39,
        vector_40, vector_41, vector_42;
    Vec128 vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53;
    int value_1, value_4, value_13;
    uint32 value_2;
    char value_3, value_5, value_6, value_7, value_8, value_9, value_11;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, fmaxf_2, fmaxf_3, amount_10, amount_11,
        amount_12;
    int64 value_10, value_12, value_14, value_15, value_16, value_17, value_18, value_19, value_20, value_21, value_22, value_23;
    char *text_1;

    value_1 = arg_2;
    value_2 = 0;
    memset();
    if ((uint32)(arg_2 - 1025) < 0xFFFFFC00)
        goto LABEL_2;
    value_3 = radio_and_sound_byte_477530;
    radio_and_sound_byte_477530 = 1;
    if (value_3) {
        value_4 = 20000;
        do {
            mm_pause();
            value_5 = radio_and_sound_byte_477530;
            radio_and_sound_byte_477530 = 1;
            if (!value_5)
                break;
            mm_pause();
            value_6 = radio_and_sound_byte_477530;
            radio_and_sound_byte_477530 = 1;
            if (!value_6)
                break;
            mm_pause();
            value_7 = radio_and_sound_byte_477530;
            radio_and_sound_byte_477530 = 1;
            if (!value_7)
                break;
            mm_pause();
            value_8 = radio_and_sound_byte_477530;
            radio_and_sound_byte_477530 = 1;
            if (!value_8)
                break;
            value_4 -= 5;
            if (!value_4) {
                value_2 = 0;
                goto LABEL_2;
            }
            mm_pause();
            value_9 = radio_and_sound_byte_477530;
            radio_and_sound_byte_477530 = 1;
        } while (value_9);
    }
    amount_1 = *(float *)&int_16c594;
    vector_2 = (Vec128)(uint32)int_16c594;
    vector_2.m128_f32[0] = *(float *)&int_16c594 / (float)arg_2;
    value_22 = (uint32)arg_2;
    vector_46 = mm_shuffle_ps(vector_2, vector_2, 0);
    value_10 = 0;
    text_1 = (char *)&radio_and_sound_data_3f8d20;
    value_11 = 0;
    do {
        if (*(uint32 *)((char *)&radio_and_sound_data_3f8d20 + value_10) && text_1[16]) {
            value_23 = value_10;
            if ((value_11 & 1) == 0)
                memset();
            if (!text_1[3940]) {
                if (!*((uint32 *)text_1 + 783)) {
                    value_11 = 1;
                    amount_1 = *(float *)&int_16c594;
                LABEL_14:
                    value_10 = value_23;
                    goto LABEL_15;
                }
                memset();
                *((uint32 *)text_1 + 987) = 0;
                text_1[3940] = 1;
                mix_one_channel_frame(text_1, 0);
                mix_one_channel_frame(text_1, 0);
                mix_one_channel_frame(text_1, 0);
                mix_one_channel_frame(text_1, 0);
                mix_one_channel_frame(text_1, 0);
                mix_one_channel_frame(text_1, 0);
                mix_one_channel_frame(text_1, 0);
                mix_one_channel_frame(text_1, 0);
                mix_one_channel_frame(text_1, 0);
            }
            amount_11 = (float)*((int *)text_1 + 1) * *((float *)text_1 + 5);
            memcpy_import();
            memcpy_import();
            vector_49 = mm_mul_ps(mm_sub_ps(vector_49, vector_47), vector_46);
            amount_12 = amount_11 / *(float *)&radio_and_sound_int_16c8e4;
            amount_1 = *(float *)&int_16c594;
            if (value_1 > 0) {
                value_12 = 0;
                while (*((uint32 *)text_1 + 783) | *((uint32 *)text_1 + 986)) {
                    vector_3 = (Vec128) * ((uint32 *)text_1 + 987);
                    vector_3.m128_f32[0] = vector_3.m128_f32[0] * *(float *)&int_16c54c;
                    value_13 = (int)vector_3.m128_f32[0];
                    if ((int)vector_3.m128_f32[0] >= 255)
                        value_13 = 255;
                    vector_3.m128_f32[0] = vector_3.m128_f32[0] - (float)value_13;
                    memcpy_import();
                    memcpy_import();
                    memcpy_import();
                    memcpy_import();
                    vector_4 = mm_add_ps(mm_mul_ps(mm_sub_ps(vector_51, vector_50), mm_shuffle_ps(vector_3, vector_3, 0)), vector_50);
                    memcpy_import();
                    memcpy_import();
                    memcpy_import();
                    memcpy_import();
                    memcpy_import();
                    memcpy_import();
                    memcpy_import();
                    memcpy_import();
                    vector_48 =
                        mm_add_ps(mm_mul_ps(vector_4, vector_53),
                                  mm_add_ps(mm_mul_ps(vector_4, vector_53), mm_add_ps(mm_mul_ps(vector_4, vector_53), (Vec128)0LL)));
                    memcpy_import();
                    memcpy_import();
                    memcpy_import();
                    value_14 = (int64)&text_1[4 * *((int *)text_1 + 984) + 3856];
                    memcpy_import();
                    amount_1 = *(float *)&int_16c594;
                    vector_5 = vector_4;
                    vector_6 = mm_add_ps(
                        mm_mul_ps(vector_52, vector_4),
                        mm_add_ps(mm_mul_ps(vector_52, vector_4),
                                  mm_add_ps(mm_mul_ps(vector_52, vector_4), mm_add_ps(mm_mul_ps(vector_52, vector_4), (Vec128)0LL))));
                    vector_1.m128_f32[0] = (float)(int)value_12;
                    vector_7 = mm_add_ps(mm_mul_ps(vector_5, vector_53), vector_48);
                    vector_8 = mm_shuffle_ps(vector_1, vector_1, 0);
                    vector_9 = mm_add_ps(
                        mm_mul_ps(mm_shuffle_ps(mm_movelh_ps((Vec128)vector_49.m128_u32[2], vector_49), vector_49, 226), vector_8),
                        mm_unpacklo_ps(vector_47, (Vec128)vector_47.m128_u32[2]));
                    amount_2 = *(float *)mm_unpackhi_pd((Vec128)vector_7, (Vec128)vector_7).m128d_f64 +
                               (float)(mm_shuffle_ps(vector_7, vector_7, 85).m128_f32[0] + vector_7.m128_f32[0]);
                    vector_10 = mm_shuffle_ps(vector_7, vector_7, 255);
                    vector_10.m128_f32[0] = vector_10.m128_f32[0] + amount_2;
                    vector_11 = mm_mul_ps(
                        mm_unpacklo_ps(vector_10, vector_10),
                        mm_add_ps(mm_mul_ps(mm_unpacklo_ps((Vec128)vector_49.m128_u32[1], (Vec128)vector_49.m128_u32[3]), vector_8),
                                  mm_unpacklo_ps((Vec128)vector_47.m128_u32[1], (Vec128)vector_47.m128_u32[3])));
                    vector_1 = mm_shuffle_ps(vector_6, vector_6, 85);
                    amount_3 = *(float *)mm_unpackhi_pd((Vec128)vector_6, (Vec128)vector_6).m128d_f64 +
                               (float)(vector_1.m128_f32[0] + vector_6.m128_f32[0]);
                    vector_12 = mm_shuffle_ps(vector_6, vector_6, 255);
                    vector_12.m128_f32[0] = vector_12.m128_f32[0] + amount_3;
                    mm_storel_ps((double *)&radio_and_sound_data_475530 + value_12,
                                 mm_add_ps((Vec128) * ((uint64 *)&radio_and_sound_data_475530 + value_12),
                                           mm_add_ps(mm_mul_ps(mm_unpacklo_ps(vector_12, vector_12), vector_9), vector_11)));
                    amount_4 = *((float *)text_1 + 987) + amount_12;
                    *((float *)text_1 + 987) = amount_4;
                    amount_5 = *(float *)&int_16c684;
                    if (amount_4 >= amount_1) {
                        do {
                            *((float *)text_1 + 987) = amount_4 + amount_5;
                            mix_one_channel_frame(text_1, value_14);
                            amount_5 = *(float *)&int_16c684;
                            amount_1 = *(float *)&int_16c594;
                            amount_4 = *((float *)text_1 + 987);
                        } while (amount_4 >= *(float *)&int_16c594);
                    }
                    if (++value_12 == value_22)
                        goto LABEL_13;
                }
                text_1[3940] = 0;
            }
        LABEL_13:
            AT(uint128, text_1, 40) = AT(uint128, text_1, 24);
            value_11 = 1;
            value_1 = arg_2;
            goto LABEL_14;
        }
    LABEL_15:
        text_1 = (char *)&radio_and_sound_data_3f8d20 + value_10 + 3984;
        value_10 += 3984;
    } while (value_10 != 509952);
    radio_and_sound_byte_477530 = 0;
    value_2 = 0;
    if ((value_11 & 1) != 0 && value_1) {
        value_15 = (uint32)(2 * value_1 == 0) + 2 * value_1;
        if ((uint32)value_1 >= 4) {
            value_16 = ((2 * value_1 == 0) + 2 * (uint16)value_1) & 0xFF8;
            value_17 = 0;
            vector_13 = (Vec128)block_16c1e0;
            vector_14 = (Vec128)radio_and_sound_block_16b690;
            vector_15 = (Vec128)radio_and_sound_block_16b490;
            vector_16 = 0;
            vector_17 = 0;
            vector_18 = (Vec128)radio_and_sound_block_16bc50;
            vector_19 = (Vec128)block_16c3c0;
            do {
                vector_20 = *(Vec128 *)((char *)&radio_and_sound_data_475530 + 4 * value_17);
                vector_21 = *(Vec128 *)((char *)&radio_and_sound_data_475530 + 4 * value_17 + 16);
                vector_16 = mm_or_ps(vector_16, mm_or_ps(mm_cmplt_ps(vector_20, (Vec128)radio_and_sound_block_16b480),
                                                         mm_cmplt_ps((Vec128)radio_and_sound_block_16c080, vector_20)));
                vector_17 = mm_or_ps(vector_17, mm_or_ps(mm_cmplt_ps(vector_21, (Vec128)radio_and_sound_block_16b480),
                                                         mm_cmplt_ps((Vec128)radio_and_sound_block_16c080, vector_21)));
                vector_22 = mm_xor_ps(vector_20, vector_13);
                vector_23 = mm_cmplt_ps(vector_20, vector_22);
                vector_24 = mm_xor_ps(vector_21, vector_13);
                vector_25 = mm_cmplt_ps(vector_21, vector_24);
                vector_26 = mm_max_ps(vector_22, vector_20);
                vector_27 = mm_max_ps(vector_24, vector_21);
                vector_28 = mm_cmpnlt_ps(vector_14, vector_26);
                vector_29 = mm_cmpnlt_ps(vector_14, vector_27);
                vector_30 = mm_add_ps(vector_26, (Vec128)radio_and_sound_block_16b3d0);
                vector_31 = mm_add_ps(vector_27, (Vec128)radio_and_sound_block_16b3d0);
                vector_32 = mm_add_ps(mm_div_ps(mm_mul_ps(vector_30, vector_18), mm_add_ps(vector_30, vector_19)), vector_14);
                vector_33 = mm_add_ps(mm_div_ps(mm_mul_ps(vector_31, vector_18), mm_add_ps(vector_31, vector_19)), vector_14);
                vector_34 = mm_mul_ps(mm_or_ps(mm_andnot_ps(vector_28, mm_or_ps(mm_and_ps(mm_xor_ps(vector_32, vector_13), vector_23),
                                                                                mm_andnot_ps(vector_23, vector_32))),
                                               mm_and_ps(vector_20, vector_28)),
                                      (Vec128)radio_and_sound_block_16bda0);
                vector_35 = mm_mul_ps(mm_or_ps(mm_andnot_ps(vector_29, mm_or_ps(mm_and_ps(mm_xor_ps(vector_33, vector_13), vector_25),
                                                                                mm_andnot_ps(vector_25, vector_33))),
                                               mm_and_ps(vector_21, vector_29)),
                                      (Vec128)radio_and_sound_block_16bda0);
                vector_36 = mm_cmplt_ps(vector_34, (Vec128)0LL);
                vector_37 = mm_cmplt_ps(vector_35, (Vec128)0LL);
                *(Vec128 *)(arg_1 + 2 * value_17) = mm_packs_epi32(
                    mm_cvttps_epi32(
                        mm_add_ps(mm_or_ps(mm_andnot_ps(vector_36, (Vec128)block_16c150), mm_and_ps(vector_15, vector_36)), vector_34)),
                    mm_cvttps_epi32(
                        mm_add_ps(mm_or_ps(mm_andnot_ps(vector_37, (Vec128)block_16c150), mm_and_ps(vector_15, vector_37)), vector_35)));
                value_17 += 8;
            } while (value_16 != value_17);
            LOW8(value_2) = mm_movemask_ps((Vec128)mm_slli_epi32((Vec128)mm_or_ps(vector_17, vector_16), 0x1Fu)) != 0;
            amount_1 = *(float *)&int_16c594;
            if (value_16 != value_15)
                goto LABEL_40;
        } else {
            value_16 = 0;
            value_2 = 0;
        LABEL_40:
            value_18 = arg_1 + 2 * value_16;
            value_19 = (uint32)(4 * value_16);
            value_20 = value_15 - value_16;
            value_21 = 0;
            vector_38 = (Vec128)(uint32)radio_and_sound_int_16c7b4;
            vector_39 = (Vec128)(uint32)int_16c570;
            vector_40 = (Vec128)block_16c1e0;
            amount_6 = *(float *)&int_16c6e8;
            amount_7 = *(float *)&radio_and_sound_int_16c6a4;
            amount_8 = *(float *)&radio_and_sound_int_16c9d4;
            vector_41.m128_i32[0] = 0;
            amount_9 = *(float *)&radio_and_sound_int_16ca0c;
            fmaxf_2 = *(float *)&radio_and_sound_int_16c9b8;
            fmaxf_3 = *(float *)&int_16c638;
            do {
                vector_42 = (Vec128) * (uint32 *)((char *)&radio_and_sound_data_475530 + 4 * value_21 + value_19);
                vector_43 = mm_xor_ps(vector_42, vector_40);
                vector_43.m128_f32[0] = fmaxf(vector_43.m128_f32[0], vector_42.m128_f32[0]);
                amount_10 = *(float *)((char *)&radio_and_sound_data_475530 + 4 * value_21 + value_19);
                if (vector_43.m128_f32[0] > amount_6) {
                    vector_43.m128_f32[0] = vector_43.m128_f32[0] + amount_7;
                    vector_44 = vector_43;
                    vector_44.m128_f32[0] =
                        (float)((float)(vector_43.m128_f32[0] * amount_8) / (float)(vector_43.m128_f32[0] + amount_1)) + amount_6;
                    vector_45 = mm_cmplt_ss(vector_42, vector_41);
                    LOW32(amount_10) = (vector_44.m128_i32[0] ^ vector_40.m128_i32[0]) & vector_45.m128_i32[0] |
                                       mm_andnot_ps(vector_45, vector_44).m128_u32[0];
                }
                LOW8(value_2) =
                    mm_cvtsi128_si32((Vec128)mm_or_ps(mm_cmplt_ps(vector_42, vector_38), mm_cmplt_ps(vector_39, vector_42))) | value_2;
                *(uint16 *)(value_18 + 2 * value_21++) =
                    (int)fminf(fmaxf_3, fmaxf(fmaxf_2, (float)(amount_10 * amount_9) + data_16d108[(float)(amount_10 * amount_9) < 0.0]));
            } while (value_20 != value_21);
        }
    }
LABEL_2:
    LOW8(value_2) = value_2 & 1;
    return value_2;
}
#endif

// Finds the format and data chunks of a RIFF WAVE file in memory.
int64 parse_wav_file(int64 arg_1, uint64 arg_2, int64 arg_3, uint64 *pointer_1, uint32 *pointer_2) {
    uint32 value_1, value_8, value_14, value_18;
    int memcmp_2;
    int64 value_2, value_4, value_9;
    uint64 value_3, value_5, value_6, value_7, value_10, value_12, value_13;
    uint16 value_11, value_15, value_16;
    char value_17;

    value_1 = 0;
    if (arg_1 && arg_2 >= 0xC) {
        if ((uint32)memcmp())
            return 0;
        memcmp_2 = memcmp();
        value_1 = 0;
        if (!memcmp_2) {
            value_2 = arg_1;
            if (arg_2 >= 0x14) {
                value_3 = arg_2;
                value_13 = arg_2 - 8;
                value_17 = 0;
                value_4 = 12;
                value_1 = 0;
                value_16 = 0;
                value_15 = 0;
                value_14 = 0;
                while (1) {
                    value_8 = value_1;
                    value_9 = value_2 + value_4;
                    value_10 = value_13 - value_4;
                    memcpy_import();
                    if (value_13 - value_4 >= value_18)
                        value_10 = value_18;
                    if ((uint32)memcmp() || value_10 < 0x10) {
                        if (!(uint32)memcmp()) {
                            if ((value_17 & 1) != 0) {
                                value_12 = (value_16 >> 3) * (uint64)value_15;
                                *(uint32 *)arg_3 = value_14;
                                AT(uint16, arg_3, 4) = value_15;
                                AT(uint16, arg_3, 6) = value_16;
                                AT(uint8, arg_3, 8) = value_8;
                                AT(uint16, arg_3, 9) = 0;
                                AT(uint8, arg_3, 11) = 0;
                                *pointer_1 = value_9 + 8;
                                *pointer_2 = (uint32)value_10 / (uint32)value_12;
                                LOW8(value_1) = value_12 <= value_10;
                                return value_1;
                            }
                            return 0;
                        }
                        value_2 = arg_1;
                        value_1 = value_8;
                    } else {
                        memcpy_import();
                        value_11 = value_18;
                        if (value_10 >= 0x1A && (uint16)value_18 == 0xFFFE) {
                            memcpy_import();
                            value_11 = -2;
                        }
                        memcpy_import();
                        memcpy_import();
                        value_15 = value_18;
                        memcpy_import();
                        if ((value_11 | 2) != 3)
                            return 0;
                        value_1 = 0;
                        if (value_18 - 100 > 0x5DB9C)
                            return value_1;
                        value_2 = arg_1;
                        if ((uint16)(value_18 - 1) > 7u)
                            return value_1;
                        value_14 = value_18;
                        if (value_11 == 3) {
                            if ((uint16)value_18 != 32)
                                return 0;
                            LOW8(value_1) = 1;
                            value_16 = 32;
                        } else {
                            value_1 = 0;
                            if ((((uint16)value_18 - 8) & 0xFFE7) != 0)
                                return value_1;
                            value_16 = value_18;
                        }
                        value_17 = 1;
                        value_3 = arg_2;
                    }
                    value_5 = value_10 & 1;
                    value_6 = value_10 + value_4;
                    value_7 = value_5 + value_6 + 16;
                    value_4 = value_5 + value_6 + 8;
                    if (value_7 > value_3)
                        return 0;
                }
            }
        }
    }
    return value_1;
}

// Resamples one channel, handles loops and buffer ends and applies the filter.
int64 mix_one_channel_frame(int64 arg_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int value_1, value_4, value_9, value_10, value_13, value_14, value_15, value_17, value_18, value_20, value_22, value_23, value_31,
        value_33;
    int value_36;
    int64 value_2, value_5, value_11, value_19, value_21, value_24, value_26, value_27, value_28, value_29, value_34, result, value_37;
    uint32 value_3, value_6, value_7, value_8, value_25;
    bool value_12, value_30;
    int value_16;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13,
        vector_14, vector_15;
    Vec128 vector_16, vector_17, vector_18;
    float sample_as_float, amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9;
    uint64 value_32;
    uint32 value_35;
    int16 value_38;
    uint16 *pointer_1;
    uint16 *pointer_2;

    value_1 = AT(uint32, arg_1, 3132);
    if (!value_1) {
    LABEL_42:
        value_31 = AT(uint32, arg_1, 3944);
        vector_2 = AS(Vec128, 0);
        if (value_31)
            AT(uint32, arg_1, 3944) = value_31 - 1;
        goto LABEL_61;
    }
    value_2 = AT(int, arg_1, 3128);
    if (AT(uint8, arg_1, 3144)) {
        value_3 = AT(uint32, arg_1, 3136);
        value_4 = AT(uint32, arg_1, 3140);
    } else {
        AT(uint8, arg_1, 3144) = 1;
        AT(uint32, arg_1, 3136) = 0;
        value_4 = *(uint32 *)(arg_1 + 48 * value_2 + 80);
        AT(uint32, arg_1, 3140) = value_4;
        value_3 = 0;
    }
    value_5 = 48 * value_2;
    value_6 = *(uint32 *)(arg_1 + 48 * value_2 + 72);
    value_7 = *(uint32 *)(arg_1 + 48 * value_2 + 76);
    if (!value_7)
        value_7 = *(uint32 *)(arg_1 + value_5 + 68) - value_6;
    if (value_4) {
        value_8 = value_6 + value_7;
        if (value_8 > value_6 && value_3 >= value_8) {
            AT(uint32, arg_1, 3136) = value_6;
            if (value_4 != -1)
                AT(uint32, arg_1, 3140) = value_4 - 1;
            value_3 = value_6;
        }
    }
    if (value_3 >= *(uint32 *)(arg_1 + value_5 + 68)) {
        value_9 = AT(uint32, arg_1, 3668);
        value_10 = AT(uint32, arg_1, 3664);
        if (value_9 <= 63) {
            value_11 = *(uint64 *)(arg_1 + value_5 + 88);
            value_12 = value_9 + value_10 < 0;
            value_13 = value_9 + value_10;
            value_14 = value_10 + value_9++ + 63;
            AT(uint32, arg_1, 3668) = value_9;
            if (!value_12)
                value_14 = value_13;
            *(uint64 *)(arg_1 + 8LL * (int)(value_13 - (value_14 & 0xFFFFFFC0)) + 3152) = value_11;
        }
        if (*(uint8 *)(arg_1 + value_5 + 96))
            AT(uint64, arg_1, 3672) = 0;
        value_15 = value_2 + 64;
        if ((int)value_2 + 1 >= 0)
            value_15 = value_2 + 1;
        value_16 = value_2 - (value_15 & 0xFFFFFFC0) + 1;
        AT(uint32, arg_1, 3128) = value_16;
        AT(uint32, arg_1, 3132) = value_1 - 1;
        AT(uint8, arg_1, 3144) = 0;
        if (value_1 != 1) {
            value_17 = value_1 - 2;
            do {
                value_2 = value_16;
                value_19 = 48LL * value_16;
                value_20 = *(uint32 *)(arg_1 + value_19 + 80);
                if (*(uint32 *)(arg_1 + value_19 + 68)) {
                    AT(uint8, arg_1, 3144) = 1;
                    AT(uint32, arg_1, 3136) = 0;
                    AT(uint32, arg_1, 3140) = value_20;
                    value_3 = 0;
                    goto LABEL_35;
                }
                if (value_9 <= 63) {
                    value_21 = *(uint64 *)(arg_1 + value_19 + 88);
                    value_12 = value_9 + value_10 < 0;
                    value_22 = value_9 + value_10;
                    value_23 = value_10 + value_9++ + 63;
                    AT(uint32, arg_1, 3668) = value_9;
                    if (!value_12)
                        value_23 = value_22;
                    *(uint64 *)(arg_1 + 8LL * (int)(value_22 - (value_23 & 0xFFFFFFC0)) + 3152) = value_21;
                }
                if (*(uint8 *)(arg_1 + value_19 + 96))
                    AT(uint64, arg_1, 3672) = 0;
                value_18 = value_16 + 64;
                if (value_16 + 1 >= 0)
                    value_18 = value_16 + 1;
                value_16 = value_16 - (value_18 & 0xFFFFFFC0) + 1;
                AT(uint32, arg_1, 3128) = value_16;
                AT(uint32, arg_1, 3132) = value_17;
            } while (value_17-- != 0);
            AT(uint8, arg_1, 3144) = 0;
            AT(uint32, arg_1, 3136) = 0;
            AT(uint32, arg_1, 3140) = value_20;
        }
        goto LABEL_42;
    }
LABEL_35:
    value_24 = 48 * value_2;
    value_25 = value_3 + 1;
    value_26 = *(uint32 *)(arg_1 + value_24 + 64) + value_3;
    AT(uint32, arg_1, 3136) = value_25;
    value_27 = AT(uint16, arg_1, 10) >> 3;
    value_28 = *(uint64 *)(arg_1 + value_24 + 56);
    value_29 = AT(uint16, arg_1, 8) * value_26;
    pointer_1 = (uint16 *)(value_28 + value_27 * value_29);
    value_37 = arg_1 + 4;
    vector_1.m128_f32[0] = read_sample_as_float(pointer_1, arg_1 + 4);
    if (AT(uint16, arg_1, 8) == 1) {
        vector_2 = mm_shuffle_ps(vector_1, vector_1, 0);
    } else {
        vector_16 = vector_1;
        vector_1.m128_f32[0] = read_sample_as_float((uint16 *)((char *)pointer_1 + value_27), value_37);
        vector_2 = mm_shuffle_ps(mm_movelh_ps(vector_1, vector_16), vector_16, 226);
        if (AT(uint16, arg_1, 8) >= 3u) {
            vector_15 = vector_1;
            vector_18 = vector_2;
            value_38 = AT(uint16, arg_1, 8);
            vector_3 = vector_16;
            sample_as_float = read_sample_as_float(&pointer_1[value_27], value_37) * *(float *)&radio_and_sound_int_16c718;
            vector_3.m128_f32[0] = vector_16.m128_f32[0] + sample_as_float;
            if (value_38 == 4) {
                vector_2.m128_f32[0] = vector_3.m128_f32[0];
                value_30 = AT(uint16, arg_1, 8) == 4;
                if (AT(uint16, arg_1, 8) < 4u)
                    goto LABEL_51;
            } else {
                vector_4 = vector_15;
                vector_4.m128_f32[0] = vector_15.m128_f32[0] + sample_as_float;
                vector_2 = mm_shuffle_ps(mm_movelh_ps(vector_4, vector_3), vector_18, 226);
                value_30 = AT(uint16, arg_1, 8) == 4;
                if (AT(uint16, arg_1, 8) < 4u)
                    goto LABEL_51;
            }
            if (!value_30 || (vector_5 = vector_2, vector_6 = mm_shuffle_ps(vector_5, vector_5, 85),
                              vector_6.m128_f32[0] = vector_6.m128_f32[0] +
                                                     (float)(read_sample_as_float((uint16 *)((char *)pointer_1 + 3 * value_27), value_37) *
                                                             *(float *)&radio_and_sound_int_16c718),
                              vector_2 = mm_shuffle_ps(mm_movelh_ps(vector_6, vector_5), vector_5, 226), AT(uint16, arg_1, 8) >= 5u)) {
                pointer_2 = (uint16 *)(value_27 * (value_29 + 4) + value_28);
                value_32 = 4;
                vector_7 = vector_2;
                do {
                    vector_17 = vector_7;
                    vector_7.m128_f32[0] = read_sample_as_float(pointer_2, value_37) * *(float *)&radio_and_sound_int_16c718;
                    vector_2.m128_f32[0] = vector_2.m128_f32[0] + vector_7.m128_f32[0];
                    if ((value_32 & 1) != 0) {
                        vector_7.m128_f32[0] = vector_7.m128_f32[0] + mm_shuffle_ps(vector_17, vector_17, 85).m128_f32[0];
                        vector_2 = mm_shuffle_ps(mm_movelh_ps(vector_7, vector_17), vector_17, 226);
                    }
                    ++value_32;
                    pointer_2 = (uint16 *)((char *)pointer_2 + value_27);
                    vector_7 = vector_2;
                } while (value_32 < AT(uint16, arg_1, 8));
            }
        }
    }
LABEL_51:
    ++AT(uint64, arg_1, 3672);
    if (AT(uint8, arg_1, 3964)) {
        vector_8 = (Vec128)AT(uint32, arg_1, 3956);
        amount_1 = AT(float, arg_1, 3976);
        vector_9 = vector_8;
        vector_9.m128_f32[0] = (float)(vector_8.m128_f32[0] * amount_1) + AT(float, arg_1, 3968);
        AT(uint32, arg_1, 3968) = vector_9.m128_i32[0];
        vector_12 = vector_2;
        vector_10 = (Vec128)AT(uint32, arg_1, 3960);
        vector_11 = mm_xor_ps((Vec128)block_16c1e0, vector_10);
        vector_12.m128_f32[0] = (float)(vector_2.m128_f32[0] - vector_9.m128_f32[0]) - (float)(vector_10.m128_f32[0] * amount_1);
        vector_13 = vector_8;
        vector_13.m128_f32[0] = (float)(vector_8.m128_f32[0] * vector_12.m128_f32[0]) + amount_1;
        AT(uint32, arg_1, 3976) = vector_13.m128_i32[0];
        value_33 = AT(uint32, arg_1, 3952);
        if (value_33) {
            if (value_33 == 2) {
                amount_4 = AT(float, arg_1, 3980);
                amount_5 = (float)(vector_8.m128_f32[0] * amount_4) + AT(float, arg_1, 3972);
                AT(float, arg_1, 3972) = amount_5;
                vector_11.m128_f32[0] =
                    (float)(vector_11.m128_f32[0] * amount_4) + (float)(mm_shuffle_ps(vector_2, vector_2, 85).m128_f32[0] - amount_5);
                AT(float, arg_1, 3980) = (float)(vector_8.m128_f32[0] * vector_11.m128_f32[0]) + amount_4;
                vector_13 = vector_12;
            } else if (value_33 == 1) {
                amount_2 = AT(float, arg_1, 3980);
                amount_3 = (float)(vector_8.m128_f32[0] * amount_2) + AT(float, arg_1, 3972);
                AT(float, arg_1, 3972) = amount_3;
                vector_11.m128_f32[0] = (float)((float)((float)(vector_11.m128_f32[0] * amount_2) +
                                                        (float)(mm_shuffle_ps(vector_2, vector_2, 85).m128_f32[0] - amount_3)) *
                                                vector_8.m128_f32[0]) +
                                        amount_2;
                AT(uint32, arg_1, 3980) = vector_11.m128_i32[0];
            } else {
                vector_9.m128_f32[0] = vector_9.m128_f32[0] + vector_12.m128_f32[0];
                amount_7 = AT(float, arg_1, 3980);
                amount_8 = (float)(vector_8.m128_f32[0] * amount_7) + AT(float, arg_1, 3972);
                AT(float, arg_1, 3972) = amount_8;
                amount_9 =
                    (float)(vector_11.m128_f32[0] * amount_7) + (float)(mm_shuffle_ps(vector_2, vector_2, 85).m128_f32[0] - amount_8);
                AT(float, arg_1, 3980) = (float)(vector_8.m128_f32[0] * amount_9) + amount_7;
                vector_11.m128_f32[0] = amount_9 + amount_8;
                vector_13 = vector_9;
            }
        } else {
            amount_6 = AT(float, arg_1, 3980);
            vector_14 = vector_8;
            vector_14.m128_f32[0] = (float)(vector_8.m128_f32[0] * amount_6) + AT(float, arg_1, 3972);
            AT(uint32, arg_1, 3972) = vector_14.m128_i32[0];
            AT(float, arg_1, 3980) = (float)((float)((float)(vector_11.m128_f32[0] * amount_6) +
                                                     (float)(mm_shuffle_ps(vector_2, vector_2, 85).m128_f32[0] - vector_14.m128_f32[0])) *
                                             vector_8.m128_f32[0]) +
                                     amount_6;
            vector_13 = vector_9;
            vector_11 = vector_14;
        }
        vector_2 = mm_unpacklo_ps(vector_13, vector_11);
    }
    AT(uint32, arg_1, 3944) = 15;
LABEL_61:
    value_34 = AT(int, arg_1, 3936);
    *(uint32 *)(arg_1 + 4 * value_34 + 3744) = vector_2.m128_i32[0];
    *(uint32 *)(arg_1 + 4 * value_34 + 3680) = vector_2.m128_i32[0];
    value_35 = mm_shuffle_ps(vector_2, vector_2, 85).m128_u32[0];
    *(uint32 *)(arg_1 + 4 * value_34 + 3872) = value_35;
    *(uint32 *)(arg_1 + 4 * value_34 + 3808) = value_35;
    value_36 = value_34 + 16;
    if ((int)value_34 + 1 >= 0)
        value_36 = value_34 + 1;
    result = (uint32)value_34 - (value_36 & 0xFFFFFFF0) + 1;
    AT(uint32, arg_1, 3936) = result;
    return result;
}

// Converts one 8, 16, 24 or 32-bit sample to a float.
float read_sample_as_float(uint16 *pointer_1, int64 arg_1) {
    Vec128 vector_1;
    float result;
    int value_1, value_2;
    uint32 value_3;
    int16 value_4;

    if (AT(uint8, arg_1, 8)) {
        memcpy_import();
        vector_1.m128_i32[0] = int_16c5f8;
        LOW32(result) = mm_cmplt_ss((Vec128)value_3, vector_1).m128_u32[0] & value_3 &
                        mm_cmplt_ss((Vec128)(uint32)radio_and_sound_int_16c7b8, (Vec128)value_3).m128_u32[0];
    } else {
        value_1 = AT(uint16, arg_1, 6);
        switch (value_1) {
        case 24:
            return (float)(((*pointer_1 << 8) | (*((uint8 *)pointer_1 + 2) << 24)) >> 8) * *(float *)&radio_and_sound_int_16c71c;
        case 16:
            memcpy_import();
            return (float)value_4 * *(float *)&radio_and_sound_int_16c6a8;
        case 8:
            return (float)(*(uint8 *)pointer_1 - 128) * *(float *)&radio_and_sound_int_16c5c0;
        default:
            memcpy_import();
            return (float)value_2 * *(float *)&radio_and_sound_int_16c8c8;
        }
    }
    return result;
}

// Opens the console's audio output and starts the mixing thread unless switched off.
int64 open_sound_output(int arg_1, double amount_1) {
    uint32 value_1;
    int value_2, value_3;
    uint8 buffer_1[120];
    uint64 buffer_2[3];

    if (radio_and_sound_int_477540) {
        LOW8(value_1) = radio_and_sound_int_477540 == 1;
    } else if (arg_1 == 2) {
        write_log_line(aSoundSwitchedO);
        radio_and_sound_int_477540 = 2;
        return 0;
    } else {
        if (((uint64)(*(uint64 *)0xA7EA508) - 0x10000) >> 16 > 0x7FFFFFFE || (uint64)(*(uint64 *)0xA7EA510) - 0x10000 >= 0x7FFFFFFF0000LL ||
            (uint64)(*(uint64 *)0xA7EA958) - 0x10000 >= 0x7FFFFFFF0000LL || (uint64)(*(uint64 *)0xA7EA980) - 0x10000 >= 0x7FFFFFFF0000LL ||
            (uint64)(*(uint64 *)0xA7EA628) - 0x10000 >= 0x7FFFFFFF0000LL) {
            value_1 = 0;
        } else {
            radio_and_sound_int_477544 = arg_1;
            if (!arg_1) {
                value_2 = ((int64 (*)())0xA7EA508)(255, 0, 0, 256, 48000, 1, amount_1);
                radio_and_sound_int_477548 = value_2;
                if (value_2 < 0) {
                    disable_sound_output(aTheConsoleGive_0, value_2);
                    return 0;
                }
            }
            buffer_2[0] = 0;
            value_3 = ((int64 (*)())0xA7EA958)(buffer_2, 0, run_sound_mixer_thread, 0, aModSound, amount_1);
            LOW8(value_1) = value_3 == 0;
            if (!value_3) {
                ((int64 (*)())0xA7EA980)(buffer_2[0], 500);
                radio_and_sound_int_477540 = 1;
                measure_text_length_import();
                write_log_line(buffer_1);
                return value_1;
            }
        }
        measure_text_length_import();
        write_log_line(buffer_1);
        radio_and_sound_int_477540 = 2;
    }
    return value_1;
}

// Logs a sound error and marks the sound as off.
int64 disable_sound_output(const char *text_1, int arg_1) {
    int64 result;
    uint8 buffer_1[128];

    measure_text_length_import();
    result = write_log_line(buffer_1);
    radio_and_sound_int_477540 = 2;
    return result;
}

// Endlessly mixes blocks and sends them to the console's audio output.
void __noreturn run_sound_mixer_thread(void) {
    uint32 value_1;
    int i, value_2, value_3, value_4;

    value_1 = 0;
    for (i = 0;; i = value_2) {
        if ((uint8)mix_sound_block((int64)&radio_and_sound_data_477580 + 1024 * (uint64)value_1, 256))
            atomic_increment(&radio_and_sound_int_477558);
        value_3 = 0;
        if (radio_and_sound_int_477544 ||
            (value_3 = ((int64 (*)())0xA7EA510)((uint32)radio_and_sound_int_477548,
                                                (char *)&radio_and_sound_data_477580 + 1024 * (uint64)value_1),
             radio_and_sound_int_477544))
            ((int64 (*)())0xA7EA628)(5333);
        atomic_increment(radio_and_sound_int_47755c);
        value_2 = 0;
        if (value_3 < 0) {
            radio_and_sound_int_477554 = value_3;
            atomic_increment(&radio_and_sound_int_47754c);
            value_4 = i + 1;
            if (value_4 == 50)
                radio_and_sound_int_477544 = 1;
            ((int64 (*)())0xA7EA628)(5333);
            value_2 = value_4;
        }
        value_1 ^= 1u;
    }
}

extern _UNKNOWN inside_10d92f;

// Calls the statistics report only when sound is running. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 report_sound_statistics(void) {
    if (radio_and_sound_int_477540 != 1)
        continue_at(inside_10d92f);
    return log_sound_statistics_once();
}

// Logs once a refused block and once the block counters.
int64 log_sound_statistics_once(void) {
    int64 result;
    uint8 buffer_1[144];

    result = (uint32)radio_and_sound_int_477550;
    if (radio_and_sound_int_47754c && (radio_and_sound_int_477550 & 1) == 0) {
        radio_and_sound_int_477550 |= 1u;
        measure_text_length_import();
        write_log_line(buffer_1);
        result = (uint32)radio_and_sound_int_477550;
    }
    if ((result & 2) == 0 && (uint32)radio_and_sound_int_477558 >= 0x64) {
        radio_and_sound_int_477550 = result | 2;
        measure_text_length_import();
        return write_log_line(buffer_1);
    }
    return result;
}

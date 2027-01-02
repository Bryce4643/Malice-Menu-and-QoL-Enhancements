// ============================================================================
//  Runtime
//  General helpers: time and frames, hashing, small lists and records.
//
//  In this file:
//    Time And Frames                              11
//    Hashing                                      18
//    Lists And Records                            12
//    Small Helpers                                19
// ============================================================================

#include "functions.h"

// ============================================================================
//  Time And Frames
// ============================================================================

// Returns the current time in microseconds, from the frame count if need be.
uint64 get_time_microseconds(void) {
    int value_1;
    int128 wide_1;

    wide_1 = 0u;
    if (clock_gettime_function && (value_1 = clock_gettime_function(&wide_1), value_1 == 0 && (int64)wide_1 > 0))
        return *((uint64 *)&wide_1 + 1) + 1000000 * wide_1;
    else
        return 1000000 * (uint64)(*(uint64 *)GAME_EB99614) / 0x1E;
}

// Returns a never decreasing time in microseconds.
uint64 get_monotonic_time_us(void) {
    bool value_1;
    uint64 value_2, result;
    int128 wide_1;

    wide_1 = 0u;
    if (clock_gettime_function && (value_1 = (uint32)clock_gettime_function(&wide_1) == 0, value_1 && (int64)wide_1 > 0))
        value_2 = *((uint64 *)&wide_1 + 1) + 1000000 * wide_1;
    else
        value_2 = 33333LL * (*(uint64 *)GAME_EB99614);
    result = AT(uint64, game_world_state, 10368);
    if (value_2 > result)
        result = value_2;
    AT(uint64, game_world_state, 10368) = result;
    return result;
}

// Tells whether a time is zero or old enough.
int64 is_interval_elapsed(int arg_1, int remote_player_record, uint32 arg_2) {
    return (arg_1 == 0) | (uint8)(remote_player_record - arg_1 >= arg_2);
}

// Checks a value among the last entries of a ring.
int64 was_used_recently(int64 arg_1, uint32 arg_2, uint32 arg_3, uint32 arg_4, int hash_text_nonzero_2) {
    uint32 value_1, value_2, value_3;

    if (arg_4 >= arg_2)
        arg_4 = arg_2;
    value_1 = arg_2 - 1;
    value_2 = 0;
    while (arg_4-- != 0) {
        value_3 = value_1 % arg_3;
        --value_1;
        if (*(uint32 *)(arg_1 + 4LL * value_3) == hash_text_nonzero_2)
            return 1;
    }
    return value_2;
}

// Reads the clock and splits it into date and time fields.
int64 read_system_date_time(uint32 *pointer_1) {
    uint32 value_1;
    int value_2;
    bool value_3;
    uint64 value_4, value_5, value_11;
    int64 value_6;
    int64 value_7, value_8, value_9, value_10;
    int128 wide_1, wide_2;
    uint64 buffer_1[5];

    value_11 = 0;
    buffer_1[0] = 0;
    value_1 = 0;
    wide_1 = 0u;
    wide_2 = 0u;
    if (clock_gettime_function) {
        if (log_guard_function) {
            value_2 = clock_gettime_function(&wide_1);
            if (value_2 == 0 && (int64)wide_1 > 0) {
                value_3 = (uint32)log_guard_function(wide_1, &value_11, &wide_2, buffer_1) == 0;
                value_4 = value_11;
                if (value_3 && (int64)value_11 > 0) {
                    *pointer_1 = value_11 % 0x15180 / 0xE10;
                    pointer_1[1] = value_4 % 0x15180 % 0xE10 / 0x3C;
                    pointer_1[2] = value_4 % 0x15180 % 0x3C;
                    pointer_1[6] = (value_4 / 0x15180 + 4) % 7;
                    value_5 = (value_4 / 0x15180 + 719468) / 0x23AB1;
                    value_6 = -146097LL * value_5 + value_4 / 0x15180 + 719468;
                    value_7 = value_6 + value_6 / -1460 + value_6 / 36524 + value_6 / -146096;
                    value_8 = -365 * (value_7 / 365) + value_7 / 36500 + value_6 + value_7 / -1460;
                    value_9 = (5 * value_8 + 2) / 153;
                    value_10 = value_9 - 9;
                    if (value_8 < 306)
                        value_10 = value_9 + 3;
                    pointer_1[3] = (153 * value_9 + 2) / -5 + value_8 + 1;
                    pointer_1[4] = value_10 - 1;
                    pointer_1[5] = 400 * value_5 + value_7 / 365 + (value_10 < 3);
                    return 1;
                }
            }
        }
    }
    return value_1;
}

// Reads a clock function and returns microseconds.
int64 get_time_microseconds_16d229(void) {
    int128 wide_1;

    wide_1 = 0u;
    if (!clock_gettime_function)
        return 0;
    clock_gettime_function(&wide_1);
    return (uint32)(DWORD2(wide_1) + 1000000 * wide_1);
}

// Returns the processor time stamp counter.
uint64 read_cpu_timestamp(void) {
    return __rdtsc();
}

// Returns elapsed time since the last call, capped at four frames.
float get_frame_delta_seconds(uint32 *pointer_1) {
    uint32 value_1;
    int64 value_2;

    value_1 = menu_frame_counter - *pointer_1;
    *pointer_1 = menu_frame_counter;
    value_2 = 1;
    if (value_1 < 4)
        value_2 = value_1;
    return (float)((float)value_2 * (float)(uint32)frame_time_microseconds) * 0.000001;
}

// Probably: returns a stored value times 10000 when two conditions allow.
int64 get_script_time_offset() {
    uint32 value_1;
    int value_2;

    value_1 = 0;
    if (!byte_2f4710) {
        LOW8(value_2) = is_game_flag_set();
        if (!value_2)
            return (uint32)(10000 * script_time_offset_level);
    }
    return value_1;
}

// Stores the current frame number.
int64 record_effect_frame(void) {
    int64 result;

    result = (uint32)menu_frame_counter;
    int_2f4860 = menu_frame_counter;
    return result;
}

// Returns the process time in microseconds, or an estimate from the frame count.
int64 get_time_microseconds_1cde3c(void) {
    bool value_1;
    int128 wide_1;

    wide_1 = 0u;
    if (clock_gettime_function && (value_1 = (uint32)clock_gettime_function(&wide_1) == 0, value_1 && (uint64)wide_1 != 0))
        return (uint32)(DWORD2(wide_1) + 1000000 * wide_1);
    else
        return (uint32)(33333 * menu_frame_counter);
}

// ============================================================================
//  Hashing
// ============================================================================

// Mixes two 64-bit values into one hash.
uint64 hash_two_values(int64 arg_1, int64 arg_2) {
    uint64 value_1;

    value_1 = 0x9DDFEA08EB382D69LL * ((0x9DDFEA08EB382D69LL * (arg_2 ^ (arg_1 + 0x651E95C4D06FBFB1LL))) ^ arg_2 ^
                                      ((0x9DDFEA08EB382D69LL * (arg_2 ^ (arg_1 + 0x651E95C4D06FBFB1LL))) >> 47));
    return 0x9DDFEA08EB382D69LL * (value_1 ^ (value_1 >> 47));
}

// Computes the 32 bit FNV-1a hash of a byte block.
int64 compute_fnv1a_checksum(int64 text, int arg_1) {
    int64 result, i;
    int value_1;

    result = 2166136261LL;
    for (i = 0; arg_1 != (uint32)i; ++i) {
        value_1 = AT(uint8, text, i);
        result = 16777619 * (value_1 ^ (uint32)result);
    }
    return result;
}

// Computes a 64 bit MurmurHash3 of a byte block.
int64 compute_murmur_name_hash(int64 arg_1, int arg_2) {
    int64 value_1, value_2, value_4, value_5, value_6, value_8, value_9, value_10, value_11, value_12, value_13, value_16, value_17,
        value_18;
    int64 value_19, value_20, value_21, value_22, value_24;
    int value_3, value_15;
    uint64 value_7, value_23, mix_murmur_final_2;
    char value_14;

    value_1 = arg_2;
    value_2 = 0;
    value_3 = arg_2;
    value_4 = 0;
    value_5 = 0;
    while (value_2 + 16 <= value_1) {
        value_6 = AT(uint64, arg_1, value_2);
        value_3 -= 16;
        value_7 = (0x4E8B26FE00000000LL * *(uint64 *)(arg_1 + value_2 + 8)) |
                  ((uint64)(0x4CF5AD432745937FLL * *(uint64 *)(arg_1 + value_2 + 8)) >> 31);
        value_2 += 16;
        value_8 =
            5 * (value_4 +
                 __ROR8__(value_5 ^ (0x4CF5AD432745937FLL * ((0x88A129EA80000000LL * value_6) | ((0x87C37B91114253D5LL * value_6) >> 33))),
                          37));
        value_5 = value_8 + 1390208809;
        value_4 = 5 * (__ROR8__(value_4 ^ (0x87C37B91114253D5LL * value_7), 33) + value_8 + 1390208809) + 944331445;
    }
    value_9 = value_3;
    value_10 = arg_1 + value_2 - 1;
    value_11 = 8LL * value_3 + 4294967224LL;
    value_12 = 0;
    value_24 = value_3;
    while (value_9 > 8) {
        value_13 = AT(uint8, value_10, value_9);
        value_14 = value_11;
        --value_9;
        value_11 -= 8;
        value_12 ^= value_13 << (value_14 & 0xF8);
    }
    value_15 = arg_2 - value_2;
    if (arg_2 - (int)value_2 > 8)
        value_4 ^= 0x87C37B91114253D5LL * ((0x4E8B26FE00000000LL * value_12) | ((uint64)(0x4CF5AD432745937FLL * value_12) >> 31));
    value_16 = 8;
    value_17 = 8;
    if (value_24 < 8) {
        value_16 = value_24;
        value_17 = value_24;
    }
    value_18 = 0;
    value_19 = 8 * value_16 - 8;
    while (value_17 > 0) {
        value_20 = *(uint8 *)(value_10 + value_17--);
        value_21 = value_20 << value_19;
        value_19 -= 8;
        value_18 ^= value_21;
    }
    if (value_15 > 0)
        value_5 ^= 0x4CF5AD432745937FLL * ((0x88A129EA80000000LL * value_18) | ((0x87C37B91114253D5LL * value_18) >> 33));
    value_22 = value_1 ^ value_4;
    value_23 = value_22 + (value_1 ^ value_5);
    mix_murmur_final_2 = mix_murmur_final(value_23);
    return mix_murmur_final_2 + mix_murmur_final(value_23 + value_22);
}

// Final mixing step of MurmurHash3.
uint64 mix_murmur_final(uint64 arg_1) {
    uint64 value_1;

    value_1 = 0xC4CEB9FE1A85EC53LL *
              ((0xFF51AFD7ED558CCDLL * (arg_1 ^ (arg_1 >> 33))) ^ ((0xFF51AFD7ED558CCDLL * (arg_1 ^ (arg_1 >> 33))) >> 33));
    return value_1 ^ (value_1 >> 33);
}

// Scrambles a 32-bit value into a hash.
int64 mix_hash_bits(uint32 arg_1) {
    return (-1028477387 * ((-2048144789 * (arg_1 ^ HIGH16(arg_1))) ^ ((-2048144789 * (arg_1 ^ HIGH16(arg_1))) >> 13))) ^
           ((-1028477387 * ((-2048144789 * (arg_1 ^ HIGH16(arg_1))) ^ ((-2048144789 * (arg_1 ^ HIGH16(arg_1))) >> 13))) >> 16);
}

// Computes a rotate-and-xor checksum over 32-bit words.
int64 checksum_words(int64 arg_1, uint32 arg_2) {
    int64 result, i;

    result = arg_2;
    for (i = 0; arg_2 != i; ++i)
        result = (uint32)(*(uint32 *)(arg_1 + 4 * i) ^ __ROR4__(result, 27));
    return result;
}

// Computes the FNV-1a hash of a string.
int64 hash_string_fnv(uint8 *text) {
    int64 result;
    int value_1;

    for (result = 2166136261LL; text; result = 16777619 * (value_1 ^ (uint32)result)) {
        value_1 = (uint8)*text;
        if (!*text)
            break;
        ++text;
    }
    return result;
}

// Finds an active 576-byte record with a given value.
int64 find_record_index_by_hash(int64 arg_1, uint32 arg_2, int arg_3) {
    int64 result, value_1, i;
    uint8 *pointer_1;

    result = -1;
    if (arg_1 != 0 && arg_2 < 0x41) {
        value_1 = arg_2;
        pointer_1 = (uint8 *)(arg_1 + 4);
        for (i = 0; value_1 != i; ++i) {
            if (*((uint32 *)pointer_1 - 1) == arg_3 && *pointer_1 == 1)
                return (uint32)i;
            pointer_1 += 576;
        }
    }
    return result;
}

// Computes a string hash that is never zero.
int64 hash_text_nonzero(uint8 *pointer_1) {
    int i, value_1;

    for (i = -2128831035;; i = 16777619 * (value_1 ^ i)) {
        value_1 = (uint8)*pointer_1;
        if (!*pointer_1)
            break;
        ++pointer_1;
    }
    return (uint32)(i == 0) + i;
}

// Writes a 64-bit value as 0x hex text.
uint8 *write_hex_hash(uint16 *pointer_1, uint64 arg_1) {
    int i;
    uint64 value_1;
    uint8 *result;

    *pointer_1 = 30768;
    result = pointer_1 + 1;
    for (i = 60; i >= 0; i -= 4) {
        value_1 = arg_1 >> i;
        *result++ = a0123456789abcd_0[value_1 & 0xF];
    }
    *result = 0;
    return result;
}

// Lower-cases text, fixes slashes and hashes it.
int64 hash_path_text(int64 arg_1, char *text_1) {
    uint64 i;
    char value_1, value_3, value_4, value_5;
    uint8 value_2;
    uint8 buffer_1[96];

    for (i = 0;; ++i) {
        value_1 = AT(uint8, arg_1, i);
        if (!value_1 || i >= 0x5F)
            break;
        buffer_1[i] = value_1;
    }
    while (1) {
        value_5 = *text_1;
        if (!*text_1 || i > 0x5E)
            break;
        value_2 = value_5 - 65;
        value_3 = 47;
        if (value_5 != 92)
            value_3 = *text_1;
        value_4 = value_5 + 32;
        if (value_2 >= 0x1Au)
            value_4 = value_3;
        ++text_1;
        buffer_1[i++] = value_4;
    }
    return compute_murmur_name_hash(buffer_1, i);
}

// Applies the final step of the one-at-a-time hash.
int64 finish_joaat_hash(int arg_1) {
    return 32769 * ((9 * arg_1) ^ ((uint32)(9 * arg_1) >> 11));
}

// Feeds lower-cased text into the one-at-a-time hash.
int64 update_joaat_hash(uint32 arg_1, uint8 *pointer_1) {
    int64 result;
    int value_1, value_2;

    for (result = arg_1;; result = (1025 * ((uint32)result + value_2)) ^ ((uint32)(1025 * (result + value_2)) >> 6)) {
        value_1 = (uint8)*pointer_1;
        if (!*pointer_1)
            break;
        value_2 = value_1 + 32;
        if ((uint8)(value_1 - 65) >= 0x1Au)
            value_2 = (uint8)*pointer_1;
        ++pointer_1;
    }
    return result;
}

// Searches a parameter list for a float entry by hash and returns its address.
int64 find_float_parameter_by_hash(int64 arg_1, int arg_2) {
    uint32 value_1;
    int64 value_2, result;

    value_1 = AT(uint32, arg_1, 80);
    if (arg_2 == 0 || value_1 >= 0x1000)
        return 0;
    value_2 = AT(uint64, arg_1, 32);
    result = 0;
    while (value_1-- != 0) {
        if (*(uint32 *)value_2 == arg_2 && AT(uint32, value_2, 4) == 770636509)
            return AT(uint64, arg_1, 104) + 4 * (uint32)AT(uint16, value_2, 10);
        value_2 += 12;
    }
    return result;
}

// Continues a Jenkins style string hash over a text.
int64 hash_string_append(uint32 hash_string_append_2, uint8 *text) {
    int64 result;
    int value_1;

    for (result = hash_string_append_2;; result = (1025 * (value_1 + (uint32)result)) ^ ((uint32)(1025 * (value_1 + result)) >> 6)) {
        value_1 = (uint8)*text;
        if (!*text)
            break;
        ++text;
    }
    return result;
}

// Hashes three integers into a float 0..1.
float hash_noise_value(int arg_1, int arg_2, int arg_3) {
    return (float)(((1274126177 * ((374761393 * arg_1 + 668265263 * arg_2 - 2048144777 * arg_3) ^
                                   ((uint32)(374761393 * arg_1 + 668265263 * arg_2 - 2048144777 * arg_3) >> 13))) >>
                    16) ^
                   (uint16)(-24735 * ((26545 * arg_1 - 5329 * arg_2 - 13705 * arg_3) ^
                                      ((uint32)(374761393 * arg_1 + 668265263 * arg_2 - 2048144777 * arg_3) >> 13)))) *
           0.000015259022;
}

// Combines several 64 bit keys into one hash.
uint64 hash_key_list(uint64 *pointer_1, int arg_1) {
    uint64 result, value_2, value_3;
    int64 value_1, i;

    if (arg_1)
        result = *pointer_1;
    else
        result = 0;
    value_1 = arg_1;
    for (i = 1; i < value_1; ++i) {
        value_2 = pointer_1[i];
        value_3 = 0x9DDFEA08EB382D69LL * ((0x9DDFEA08EB382D69LL * (value_2 ^ (result + 0x651E95C4D06FBFB1LL))) ^ value_2 ^
                                          ((0x9DDFEA08EB382D69LL * (value_2 ^ (result + 0x651E95C4D06FBFB1LL))) >> 47));
        result = 0x9DDFEA08EB382D69LL * (value_3 ^ (value_3 >> 47));
    }
    return result;
}

// Returns the FNV-1a hash of a text.
int64 hash_string(uint8 *text) {
    int64 result, value_1;

    for (result = 0xCBF29CE484222325LL;; result = 0x100000001B3LL * (value_1 ^ result)) {
        value_1 = (uint8)*text;
        if (!*text)
            break;
        ++text;
    }
    return result;
}

// ============================================================================
//  Lists And Records
// ============================================================================

// Insertion sorts a list of 32 bit numbers.
int64 sort_small_number_list(int64 arg_1, uint32 arg_2) {
    int64 result, value_2;
    uint32 value_1, value_3, value_4;

    for (result = 1;; result = (uint32)(result + 1)) {
        value_1 = result;
        if ((uint32)result >= arg_2)
            break;
        while (value_1) {
            value_2 = value_1 - 1;
            value_3 = *(uint32 *)(arg_1 + 4 * value_2);
            value_4 = *(uint32 *)(arg_1 + 4LL * value_1);
            if (value_3 <= value_4)
                break;
            *(uint32 *)(arg_1 + 4LL * value_1) = value_3;
            *(uint32 *)(arg_1 + 4 * value_2) = value_4;
            --value_1;
        }
    }
    return result;
}

// Checks whether a 32-bit value is in an array.
int64 is_value_in_list(int64 text, int arg_1, int arg_2) {
    int64 result, value_1;

    result = 0;
    value_1 = 0;
    while (arg_1 != value_1) {
        if (*(uint32 *)(text + 4 * value_1++) == arg_2)
            return 1;
    }
    return result;
}

// Finds the 88-byte entry with a given id byte.
int64 find_entry_by_id(int64 arg_1, int arg_2, uint8 arg_3) {
    int64 value_1, value_2, result;
    bool value_3;

    value_1 = arg_1 - 24;
    value_2 = (arg_2 & (uint32) ~(arg_2 >> 31)) + 1LL;
    while (--value_2) {
        result = value_1 + 88;
        value_3 = AT(uint8, value_1, 24) == arg_3;
        value_1 += 88;
        if (value_3)
            return result;
    }
    return 0;
}

// Scans a grouped hash table for a key.
uint64 *find_in_group_table(uint32 *pointer_1, int64 arg_1, int arg_2) {
    int64 value_1, value_2, i, j;
    uint64 *pointer_2;
    uint64 *result;

    value_1 = *pointer_1;
    value_2 = *((uint64 *)pointer_1 + 1);
    if ((uint32)is_valid_pointer(value_2) && (uint32)value_1 < 0x1001 && ((uint32)value_1 & ((uint32)value_1 - 1)) == 0) {
        pointer_2 = (uint64 *)(value_2 + 16);
        for (i = 0; i != value_1; ++i) {
            result = pointer_2;
            for (j = 0; j != 16; ++j) {
                if (AT(char, value_2, j) >= 0) {
                    if (arg_2) {
                        if (*result == arg_1)
                            return result;
                    } else if (*(uint32 *)result == (uint32)arg_1) {
                        return result;
                    }
                }
                ++result;
            }
            pointer_2 += 18;
            value_2 += 144;
        }
    }
    return 0;
}

// Removes one element from an array by shifting the rest.
int64 remove_array_element(int64 arg_1, int arg_2, int arg_3, int *pointer_1) {
    int value_1, value_2;
    int64 value_3, result, value_4, value_5;

    value_1 = *pointer_1 - 1;
    *pointer_1 = value_1;
    value_2 = value_1 - arg_3;
    value_3 = (uint32)(arg_2 * arg_3);
    result = (uint32)(arg_2 * value_2);
    value_4 = 0;
    value_5 = arg_1 + value_3;
    while (result != value_4) {
        AT(uint8, value_5, value_4) = *(uint8 *)(value_5 + (uint32)(arg_2 + value_4));
        ++value_4;
    }
    return result;
}

// Returns the index of the Nth non-zero entry of 50.
int64 get_nth_used_index(int arg_1) {
    int64 value_1, result;

    value_1 = 0;
    result = -1;
    while (value_1 != 50) {
        if (*(uint16 *)(ped_model_usage_table + 2 * value_1)) {
            if (arg_1-- == 0)
                return (uint32)value_1;
        }
        ++value_1;
    }
    return result;
}

// Finds a clear bit in a 32-bit mask starting at an index.
int64 find_free_bit_slot(int64 arg_1, int arg_2, char arg_3) {
    int value_1;
    char value_2;
    int64 result;

    if (arg_1) {
        value_1 = 0;
        while (value_1 != 32) {
            value_2 = arg_3 + value_1++;
            result = value_2 & 0x1F;
            if (!_bittest(&arg_2, result))
                return result;
        }
    }
    return 0xFFFFFFFFLL;
}

// Looks up a key and returns its 48 byte record, or zero when missing.
int64 get_table_record_by_key(int64 arg_1) {
    int cached_item_index;
    int64 cached_item_index_2, result;

    if (*(uint32 *)get_thread_text_buffer())
        cached_item_index = get_cached_item_index(data_2c9a2c, selected_catalog_category, arg_1);
    else
        cached_item_index = find_or_note_missing_key(data_2c9a2c, (uint32)selected_catalog_category, arg_1);
    cached_item_index_2 = cached_item_index;
    result = 0;
    if ((int)cached_item_index_2 >= 0)
        return long_2ed440 + 48 * cached_item_index_2;
    return result;
}

// Checks a non-zero handle is found in the list.
int64 is_handle_registered(uint128 *pointer_1) {
    return *pointer_1 != 0 && (int)find_parked_animation_index(pointer_1) >= 0;
}

// Probably: rewrites values in a game data table when a switch changes.
char toggle_tuning_table_values(int arg_1) {
    int64 value_1, game_global_pointer, game_global_pointer_2, value_2, value_3, value_5, value_6, value_8,
        current_are_tuning_values_swapped;
    int value_4;
    uint16 value_7;
    float amount_1, amount_2;
    float *pointer_1;

    LOW8(value_1) = arg_1 == 0;
    if ((arg_1 == 0) == (are_tuning_values_swapped == 0))
        return value_1;
    game_global_pointer = read_game_global_pointer(GAME_B5134F8);
    game_global_pointer_2 = game_global_pointer;
    value_2 = game_global_pointer ? AT(uint64, game_global_pointer, 24) : 0LL;
    LOW32(value_1) = is_valid_pointer(value_2);
    if (!(uint32)value_1)
        return value_1;
    value_3 = 0;
    value_4 = 16 * AT(uint16, game_global_pointer_2, 32);
    while (1) {
        if (value_4 == value_3)
            return value_1;
        value_5 = *(uint64 *)(value_2 + value_3 + 8);
        LOW32(value_1) = is_valid_pointer(value_5);
        value_6 = (uint32)value_1 ? *(uint64 *)value_5 : 0LL;
        if (AT(uint32, value_2, value_3) == 472646402) {
            LOW32(value_1) = is_valid_pointer(value_6);
            if ((uint32)value_1)
                break;
        }
        value_3 += 16;
    }
    value_7 = 8;
    if (AT(uint16, value_5, 8) < 8u)
        value_7 = AT(uint16, value_5, 8);
    pointer_1 = (float *)&runtime_data_2ef9a0;
    value_8 = 0;
    value_1 = value_7;
    current_are_tuning_values_swapped = are_tuning_values_swapped;
    while (value_1 != value_8) {
        if (arg_1) {
            amount_1 = *(float *)(value_6 + 8 * value_8 + 4);
            *pointer_1 = amount_1;
            amount_2 = amount_1 * 1000.0;
        LABEL_20:
            *(float *)(value_6 + 8 * value_8 + 4) = amount_2;
            goto LABEL_23;
        }
        if (value_8 < current_are_tuning_values_swapped) {
            amount_2 = *pointer_1;
            if (*(float *)(value_6 + 8 * value_8 + 4) == (float)(*pointer_1 * 1000.0))
                goto LABEL_20;
        }
    LABEL_23:
        ++value_8;
        ++pointer_1;
    }
    if (!arg_1)
        LOW32(value_1) = 0;
    are_tuning_values_swapped = value_1;
    return value_1;
}

// Returns a cached record by hash, queuing the hash if missing.
int64 find_or_queue_cached_entry(int64 arg_1) {
    int64 value_1, value_2, result;
    uint64 value_3;

    if (!(uint32)arg_1)
        return 0;
    value_1 = -48;
    do {
        value_2 = value_1 + 56;
        if (value_1 == 3536) {
            if (!*(uint32 *)get_thread_text_buffer())
                *(uint64 *)(cached_entry_queue + 56LL * (atomic_fetch_add(&runtime_int_2f3a60, 1u) & 0x3F)) = (uint32)arg_1;
            return 0;
        }
        value_3 = *(uint64 *)(cached_entry_queue + value_1 + 48);
        value_1 += 56;
    } while ((uint32)arg_1 != (uint32)value_3);
    if (!HIGH32(value_3))
        return 0;
    result = 0;
    if (AT(uint8, cached_entry_queue, value_2))
        return cached_entry_queue + value_2;
    return result;
}

// Picks a free or outdated slot for an id and marks it used.
int64 assign_cache_slot(int64 arg_1, uint32 arg_2, int *pointer_1, int arg_3, uint32 arg_4, uint32 arg_5) {
    uint32 value_1;
    int64 result;
    uint64 i;
    int value_2;

    value_1 = 0;
    result = 0xFFFFFFFFLL;
LABEL_2:
    if (value_1 <= 2 && (int)result < 0) {
        for (i = 0;; ++i) {
            if (i >= arg_2 || (int)result >= 0) {
                ++value_1;
                goto LABEL_2;
            }
            value_2 = *pointer_1;
            if (!_bittest(&value_2, i)) {
                if (!value_1) {
                    if (*(uint32 *)(arg_1 + 4 * i) != arg_3)
                        continue;
                LABEL_13:
                    result = (uint32)i;
                    continue;
                }
                if (value_1 == 2 || *(uint32 *)(arg_1 + 4 * i) < arg_4 || *(uint32 *)(arg_1 + 4 * i) > arg_5)
                    goto LABEL_13;
            }
        }
    }
    if ((int)result >= 0) {
        *pointer_1 |= 1 << result;
        *(uint32 *)(arg_1 + 4LL * (uint32)result) = arg_3;
    }
    return result;
}

// ============================================================================
//  Small Helpers
// ============================================================================

// Compares two 16 byte handles.
int64 is_same_entity_handle(uint64 *pointer_1, uint64 *pointer_2) {
    int64 result;

    result = 0;
    if (*pointer_1 == *pointer_2)
        return pointer_1[1] == pointer_2[1];
    return result;
}

// Maps an age under 400 to a falling 0 to 255 value.
int64 get_fade_alpha_value(uint32 arg_1) {
    int64 result;

    result = 0;
    if (arg_1 <= 0x18F)
        return 255 - 255 * arg_1 / 0x190;
    return result;
}

// Scales a float within a range to an integer up to a maximum.
int64 quantize_value_to_range(uint32 arg_1, float amount_1, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int64 result;
    float amount_2;

    result = 0;
    LOW32(amount_2) = v_cmpltss(vector_1, vector_2).m128_u32[0] &
                      AS_UINT32((float)(amount_1 - vector_1.m128_f32[0]) / (float)(vector_2.m128_f32[0] - vector_1.m128_f32[0]));
    if (amount_2 > 0.0) {
        if (amount_2 >= 1.0)
            return arg_1;
        else
            return (int64)(float)((float)(amount_2 * (float)(int)arg_1) + 0.5);
    }
    return result;
}

// Tells whether a number is 1 or 2.
int64 is_state_one_or_two(int arg_1) {
    return (uint32)(arg_1 - 1) < 2;
}

// Sets bit 0 of a word and returns it.
int64 set_lowest_bit(uint32 *pointer_1) {
    int64 result;

    result = *pointer_1 | 1u;
    *pointer_1 = result;
    return result;
}

// Returns the absolute difference of two bytes.
int64 abs_byte_difference(int arg_1, int arg_2) {
    int64 result;

    result = (uint32)(arg_1 - arg_2);
    if ((uint8)arg_1 <= (uint8)arg_2)
        return (uint32)(arg_2 - arg_1);
    return result;
}

// Returns a vector's length from its dot product.
float get_length_via_dot(int64 text) {
    return sqrtf(dot_product((float *)text, (float *)text));
}

// Stores a new byte value and reports whether it should be applied.
int64 update_byte_if_changed(uint8 *pointer_1, int arg_1, int vehicle_light_bit, int arg_2) {
    int64 result;

    if (arg_1 != (uint8)*pointer_1 || (result = 0, vehicle_light_bit != arg_1) && vehicle_light_bit >= 0 && arg_2) {
        *pointer_1 = arg_1;
        return 1;
    }
    return result;
}

// Probably: returns 12, 32 or 0 for a type number.
float get_size_for_type(int arg_1) {
    float result;

    if (arg_1 == 1)
        result = 12.0;
    else
        result = 0.0;
    if (arg_1 == 2)
        return 32.0;
    return result;
}

// Probably: returns 16, 2 or 5 depending on an id.
int64 get_value_for_special_id(int arg_1) {
    int64 result;

    result = 16;
    if (arg_1 != 230)
        return 3 * (uint32)(arg_1 != 231) + 2;
    return result;
}

// Probably: returns sub_FCF06(6) plus 49.
int64 pick_offset_after_49(void) {
    return (uint32)count_search_matches(6u) + 49;
}

// Rounds a value to the nearest multiple of a step.
float snap_value_to_step(vec_f4 vector_1_in, float amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_4, vector_5;
    float amount_2;

    vector_2 = vector_1;
    vector_2.m128_f32[0] = vector_1.m128_f32[0] / amount_1;
    vector_3.m128_i32[0] = -1090519040;
    vector_3.m128_i32[1] = -1090519040;
    vector_3.m128_i32[2] = -1090519040;
    vector_3.m128_i32[3] = -1090519040;
    vector_4.m128_i32[0] = 1056964608;
    vector_4.m128_i32[1] = 1056964608;
    vector_4.m128_i32[2] = 1056964608;
    vector_4.m128_i32[3] = 1056964608;
    amount_2 = (float)(vector_1.m128_f32[0] / amount_1) + v_blendvps(vector_4, vector_3, v_cmpltss(vector_1, (Vec128)0)).m128_f32[0];
    vector_5 = vector_2;
    vector_5.m128_f32[0] = amount_2;
    return amount_1 * v_cvtdq2ps(v_cvttps2dq(vector_5)).m128_f32[0];
}

// Converts a base position plus two 16-bit grid offsets into floats.
int64 unpack_packed_position(int64 arg_1, int64 arg_2) {
    int64 result;
    int value_1;

    result = (uint32)AT(int16, arg_1, 12);
    value_1 = AT(int16, arg_1, 14);
    *(float *)arg_2 = (float)(32.0 * (float)(int)result) + *(float *)arg_1;
    AT(float, arg_2, 4) = (float)(32.0 * (float)value_1) + AT(float, arg_1, 4);
    AT(uint32, arg_2, 8) = AT(uint32, arg_1, 8);
    return result;
}

// Reads a byte or integer field described by offset and size.
int64 read_byte_or_int_field(int64 arg_1, uint16 *pointer_1) {
    int64 value_1;

    value_1 = *pointer_1;
    if (*((uint8 *)pointer_1 + 2) == 1)
        return AT(uint8, arg_1, value_1);
    else
        return AT(uint32, arg_1, value_1);
}

// Writes a byte or integer field described by offset and size.
int64 write_byte_or_int_field(int64 arg_1, uint16 *pointer_1, int byte) {
    int64 result;

    result = *pointer_1;
    if (*((uint8 *)pointer_1 + 2) == 1)
        AT(uint8, arg_1, result) = byte;
    else
        AT(uint32, arg_1, result) = byte;
    return result;
}

// Copies up to 36 printable characters.
uint64 copy_printable_ascii(int64 arg_1, int64 arg_2, uint32 arg_3) {
    uint64 result, i;
    int value_1;
    int64 value_2;
    char value_3;

    result = arg_3;
    value_1 = 0;
    for (i = 0;; ++i) {
        value_2 = value_1;
        if (i >= result || value_1 >= 36)
            break;
        value_3 = AT(uint8, arg_2, i);
        if ((uint8)(value_3 - 32) <= 0x5Eu) {
            ++value_1;
            AT(uint8, arg_1, value_2) = value_3;
        }
    }
    AT(uint8, arg_1, value_1) = 0;
    return result;
}

// Probably: calls the virtual method at offset 24 of an object.
int64 call_object_method_24(int64 arg_1) {
    return (*(int64(**)(int64))(*(uint64 *)arg_1 + 24LL))(arg_1);
}

// Compares two 16 byte values.
int64 are_handles_equal_1bfc0d(uint64 *model_hash, uint64 *pointer_1) {
    int64 result;

    result = 0;
    if (*model_hash == *pointer_1)
        return model_hash[1] == pointer_1[1];
    return result;
}

// Checks that two rectangles differ by less than 0.02.
int64 are_rects_nearly_equal(vec_f4 vector_1_in, vec_f4 vector_2_in, vec_f4 vector_3_in, vec_f4 vector_4_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4 = {.f4 = vector_4_in};
    int128 wide_1;
    int64 result;
    Vec128 vector_5, vector_6, vector_7;

    LOW32(wide_1) = 0x7FFFFFFF;
    DWORD1(wide_1) = 0x7FFFFFFF;
    DWORD2(wide_1) = 0x7FFFFFFF;
    HIGH32(wide_1) = 0x7FFFFFFF;
    result = 0;
    if (fabs(vector_1.m128_f32[0] - vector_3.m128_f32[0]) < 0.02) {
        vector_5 = v_subps(v_blendps(vector_2, vector_1, 2), v_blendps(vector_4, vector_3, 2));
        vector_6.m128_i32[0] = 1017370378;
        vector_6.m128_i32[1] = 1017370378;
        vector_6.m128_i32[2] = 1017370378;
        vector_6.m128_i32[3] = 1017370378;
        vector_7 = v_cmpltps((Vec128)(*(uint128 *)&vector_5 & wide_1), vector_6);
        if (v_testpdc((Vec128)v_shufps(vector_7, vector_7, 80), (Vec128)v_pcmpeqd((Vec128)vector_6, (Vec128)vector_6)))
            return AS_FLOAT(v_subps(vector_2, vector_4).m128_i32[1] & 0x7FFFFFFF) < 0.02;
    }
    return result;
}

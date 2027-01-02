// ============================================================================
//  Loose Files
//  Files of mods in place of files of the game.
//
//  In this file:
//    Loose Files                                  59
// ============================================================================

#include "functions.h"

// ============================================================================
//  Loose Files
// ============================================================================

// Lowercases a path, turns backslashes into slashes and drops a trailing slash.
char normalize_file_path(char *text_1, int64 arg_1) {
    char value_1;
    int64 value_2, value_3;
    char *text_2;

    value_1 = *text_1;
    if (*text_1) {
        text_2 = text_1 + 1;
        value_2 = 0;
        while (1) {
            if (value_1 != 92) {
                if ((uint8)(value_1 - 65) <= 0x19u) {
                    value_1 |= 0x20u;
                LABEL_10:
                    if ((uint64)(value_2 + 1) > 0x5F)
                        return 0;
                    *(uint8 *)(arg_1 + value_2++) = value_1;
                    goto LABEL_13;
                }
                if (value_1 != 47)
                    goto LABEL_10;
            }
            if (value_2) {
                value_1 = 47;
                if (*(uint8 *)(arg_1 + value_2 - 1) != 47)
                    goto LABEL_10;
            } else {
                value_2 = 0;
            }
        LABEL_13:
            value_1 = *text_2++;
            if (!value_1) {
                if (!value_2)
                    break;
                value_3 = value_2 - (*(uint8 *)(arg_1 + value_2 - 1) == 47);
                goto LABEL_17;
            }
        }
    }
    value_3 = 0;
LABEL_17:
    AT(uint8, arg_1, value_3) = 0;
    return 1;
}

// Returns the path and record of a mod file by index, from built-in or host file lists.
char get_mod_file_entry(int64 arg_1, int *pointer_1, int64 arg_2, int64 *pointer_2) {
    int64 value_1, strlen_2, value_2, strchr_2, value_3, value_4, value_5, value_8, strlen_3, value_10, value_11, strlen_4;
    bool strncmp_2, value_6, value_7;
    int value_9;
    int *pointer_3;
    char *file_slot_table;
    char *text_1;
    char *file_slot_table_2;
    char *text_2;
    int64 *pointer_4;
    char *file_slot_table_3;

    pointer_3 = pointer_1;
    strlen_4 = strlen();
    file_slot_table_3 = (char *)get_file_slot_table();
    LOW32(value_1) = *pointer_1;
    if (*pointer_1 > 255)
        return 0;
    value_11 = arg_2;
    pointer_4 = pointer_2;
    file_slot_table = file_slot_table_3;
    strlen_2 = strlen_4;
    while (1) {
        value_2 = 136LL * (int)value_1;
        if (!file_slot_table[value_2])
            goto LABEL_22;
        if (*(uint32 *)&file_slot_table[value_2 + 116])
            goto LABEL_22;
        text_1 = &file_slot_table[value_2];
        if ((uint32)strncmp())
            goto LABEL_22;
        if (strlen_2) {
            if (text_1[strlen_2] != 47)
                goto LABEL_22;
            text_1 += strlen_2 + 1;
        }
        strchr_2 = strchr();
        if (!strchr_2)
            break;
        value_3 = strchr_2 - (uint64)text_1;
        value_1 = *pointer_3;
        strlen_2 = strlen_4;
        if (value_1 <= 0)
            goto LABEL_24;
        value_10 = value_3;
        value_4 = 1;
        file_slot_table_2 = file_slot_table;
        value_5 = 0;
        do {
            strncmp_2 = 0;
            if (*file_slot_table_2 && !*((uint32 *)file_slot_table_2 + 29)) {
                if ((uint32)strncmp() || strlen_2 && file_slot_table_2[strlen_2] != 47) {
                    strncmp_2 = 0;
                } else {
                    strlen_2 = strlen_4;
                    strncmp_2 = (uint32)strncmp() == 0;
                }
            }
            if (value_4 >= value_1)
                break;
            ++value_5;
            ++value_4;
            file_slot_table_2 += 136;
        } while (!strncmp_2);
        value_6 = !strncmp_2;
        pointer_3 = pointer_1;
        file_slot_table = file_slot_table_3;
        value_3 = value_10;
        if (value_6) {
        LABEL_24:
            value_8 = value_3;
            memcpy_import();
            AT(uint8, value_11, value_8) = 0;
            value_9 = *pointer_3;
            text_2 = 0;
            goto LABEL_26;
        }
    LABEL_22:
        *pointer_3 = value_1 + 1;
        value_7 = (int)value_1 < 255;
        LOW32(value_1) = value_1 + 1;
        if (!value_7)
            return 0;
    }
    strlen_3 = strlen();
    memcpy_import();
    AT(uint8, value_11, strlen_3) = 0;
    value_9 = *pointer_3;
    text_2 = &file_slot_table_3[136 * *pointer_3];
LABEL_26:
    *pointer_4 = (int64)text_2;
    *pointer_3 = value_9 + 1;
    return 1;
}

extern Vec256 ymmword_234580;

// Copies the fields of one loose file record by index.
char get_loose_file_info(int arg_1, int64 arg_2) {
    char result, value_5;
    int64 value_1, value_2;
    int value_3, value_4;

    result = 0;
    if (arg_1 >= 0 && LOW_INT32(ymmword_234580.m256_f32[4]) > arg_1) {
        if (*(uint64 *)ymmword_234580.m256_f32) {
            value_1 = 112 * (LOW_INT32(ymmword_234580.m256_f32[3]) + (int64)arg_1);
            value_2 = *(uint64 *)(*(uint64 *)ymmword_234580.m256_f32 + value_1);
            value_3 = *(uint32 *)(*(uint64 *)ymmword_234580.m256_f32 + value_1 + 88);
            value_4 = *(uint32 *)(*(uint64 *)ymmword_234580.m256_f32 + value_1 + 44);
            value_5 = *(uint8 *)(*(uint64 *)ymmword_234580.m256_f32 + value_1 + 92);
            LOW8(value_1) = *(uint8 *)(*(uint64 *)ymmword_234580.m256_f32 + value_1 + 85);
            *(uint64 *)arg_2 = value_2;
            AT(uint32, arg_2, 8) = value_3;
            AT(uint32, arg_2, 12) = value_4;
            AT(uint8, arg_2, 16) = value_5;
            AT(uint8, arg_2, 17) = value_1;
            return 1;
        }
    }
    return result;
}

extern Vec256 ymmword_234580;

// Searches the loose file records for a key and returns the paired value.
int64 find_loose_value_by_key(int arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    int64 result, value_1;
    uint32 *i;

    result = 0;
    if (LOW_INT32(ymmword_234580.m256_f32[4]) > 0) {
        value_1 = LOW_INT32(ymmword_234580.m256_f32[3]);
        for (i = (uint32 *)(112LL * LOW_INT32(ymmword_234580.m256_f32[3]) + *(uint64 *)ymmword_234580.m256_f32 + 48); *(i - 1) != arg_1;
             i += 28) {
            if (++value_1 >= LOW_INT32(ymmword_234580.m256_f32[3]) + (int64)LOW_INT32(ymmword_234580.m256_f32[4]))
                return result;
        }
        return *i;
    }
    return result;
}

extern _UNKNOWN inside_3b2a7;

// Takes a lock and runs the loose file update if nobody else holds it. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 run_loose_update_if_free(void) {
    if (atomic_compare_exchange(&loose_files_int_2345b8, 1, 0))
        continue_at(inside_3b2a7);
    return update_loose_file_slots();
}

extern Vec256 ymmword_234580;

// Per tick work that keeps the replaced files in place in the game's table.
int64 update_loose_file_slots(void) {
    int64 result, value_6, value_7, value_9, value_10;
    uint32 value_1, value_5;
    char value_2;
    int value_3, value_8;
    uint64 value_4;
    float amount_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;

    LOW8(result) = ensure_loose_list_loaded();
    if ((uint8)result) {
        apply_loose_files_if_any();
        result = __rdtsc();
        value_1 = HIGH32(result);
        result = (uint32)result;
        if (LOW_INT32(ymmword_234580.m256_f32[3]) > 0) {
            value_2 = loose_files_byte_2345b5;
            value_3 = LOW32(ymmword_234580.m256_f32[3]) + 1;
            value_4 = ((uint64)value_1 << 32) | (uint32)result;
            do {
                if (value_2) {
                    result = __rdtsc();
                    value_5 = HIGH32(result);
                    result = (uint32)result;
                    if (((uint32)result | ((uint64)value_5 << 32)) - value_4 > 0xBFFFFF)
                        break;
                }
                amount_1 = ymmword_234580.m256_f32[6];
                if (LOW_INT32(ymmword_234580.m256_f32[6]) >= LOW_INT32(ymmword_234580.m256_f32[3])) {
                    amount_1 = 0.0;
                    ymmword_234580.m256_f32[6] = 0.0;
                }
                value_6 = 112LL * LOW_INT32(amount_1);
                value_7 = *(uint64 *)ymmword_234580.m256_f32 + value_6 + 40;
                result = read_game_record_checked((uint64 *)(*(uint64 *)ymmword_234580.m256_f32 + value_6), value_7, 0);
                AT(uint32, value_7, 60) = result;
                if ((uint32)result == 2)
                    break;
                value_8 = result;
                if (!loose_files_byte_2345b5) {
                    loose_files_byte_2345b5 = 1;
                    loose_files_int_2345ac = get_game_tick_time();
                }
                if (value_8) {
                    result = (uint32)++LOW32(ymmword_234580.m256_f32[6]);
                } else {
                    result = 112LL * LOW_INT32(ymmword_234580.m256_f32[6]);
                    value_9 = LOW_INT32(ymmword_234580.m256_f32[3]) - 1LL;
                    --LOW32(ymmword_234580.m256_f32[3]);
                    value_9 *= 112;
                    value_10 = *(uint64 *)ymmword_234580.m256_f32;
                    wide_14 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + result + 96);
                    wide_12 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + result + 64);
                    wide_13 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + result + 80);
                    wide_10 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + result + 32);
                    wide_11 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + result + 48);
                    wide_8 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + result);
                    wide_9 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + result + 16);
                    wide_1 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_9);
                    wide_2 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_9 + 16);
                    wide_3 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_9 + 32);
                    wide_4 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_9 + 48);
                    wide_5 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_9 + 64);
                    wide_6 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_9 + 80);
                    wide_7 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_9 + 96);
                    *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + result + 80) = wide_6;
                    *(uint128 *)(value_10 + result + 96) = wide_7;
                    *(uint128 *)(value_10 + result + 64) = wide_5;
                    *(uint128 *)(value_10 + result + 80) = wide_6;
                    *(uint128 *)(value_10 + result + 32) = wide_3;
                    *(uint128 *)(value_10 + result + 48) = wide_4;
                    AT(uint128, value_10, result) = wide_1;
                    *(uint128 *)(value_10 + result + 16) = wide_2;
                    *(uint128 *)(value_10 + value_9 + 64) = wide_12;
                    *(uint128 *)(value_10 + value_9 + 80) = wide_13;
                    *(uint128 *)(value_10 + value_9 + 80) = wide_13;
                    *(uint128 *)(value_10 + value_9 + 96) = wide_14;
                    *(uint128 *)(value_10 + value_9 + 32) = wide_10;
                    *(uint128 *)(value_10 + value_9 + 48) = wide_11;
                    AT(uint128, value_10, value_9) = wide_8;
                    *(uint128 *)(value_10 + value_9 + 16) = wide_9;
                    *(uint64 *)&ymmword_234580.m256_f32[4] =
                        v_psubd((Vec128) * (uint64 *)&ymmword_234580.m256_f32[4], (Vec128)block_16b0f0).m128i_u64[0];
                }
                --value_3;
            } while (value_3 > 1);
        }
    }
    loose_files_int_2345b8 = 0;
    return result;
}

extern Vec256 ymmword_234580;

// Loads the loose file list once and tells whether there are records. Careful: this C does not know where the
// original gets rdi from; the ELF uses the exact code.
char ensure_loose_list_loaded(void) {
    int64 value_1;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    text_1 = 0;
    if (loose_files_byte_2345b4)
        return *(uint64 *)ymmword_234580.m256_f32 != 0;
    else
        return load_loose_file_list(value_1, text_1);
}

extern Vec256 ymmword_234580;

// Reads the loose file list, parses each line into a record and counts them.
char load_loose_file_list(int64 arg_1, char *text_1) {
    int64 calloc_2, calloc_3, strlen_2, i, value_2, value_3, value_4, value_5, value_7, value_9;
    float amount_1;
    uint8 value_1;
    bool value_6;
    int128 wide_1;
    int value_8;
    char result;
    char *loose_list_text;
    uint8 *malloc_2;
    char *text_2;
    uint64 buffer_1[3];

    loose_files_byte_2345b4 = 1;
    loose_files_int_2345ac = get_game_tick_time();
    loose_list_text = (char *)read_loose_list_text();
    if (!loose_list_text) {
        *(uint64 *)ymmword_234580.m256_f32 = 0;
        goto LABEL_27;
    }
    calloc_2 = calloc(0x1000u, 0x70u);
    *(uint64 *)ymmword_234580.m256_f32 = calloc_2;
    if (!calloc_2) {
    LABEL_27:
        free();
        return 0;
    }
    calloc_3 = calloc_2;
    strlen_2 = strlen();
    malloc_2 = (uint8 *)malloc(strlen_2 + 1);
    if (malloc_2)
        memcpy_import();
    if (*loose_list_text) {
        amount_1 = 0.0;
        do {
            text_2 = &loose_list_text[count_leading_delimiter_chars(loose_list_text, &data_1632a9)];
            if (*text_2)
                *text_2++ = 0;
            for (i = 0; i != 5; ++i) {
                value_1 = *loose_list_text;
                if ((uint8)(*loose_list_text - 48) < 0xAu || (uint8)(value_1 - 97) <= 5u) {
                    value_2 = 0;
                    do {
                        value_3 = 16 * value_2;
                        value_4 = value_1 - 87LL;
                        value_5 = value_1 - 48LL;
                        value_6 = value_1 < 0x3Au;
                        value_1 = loose_list_text[1];
                        if (value_6)
                            value_4 = value_5;
                        ++loose_list_text;
                        value_2 = value_3 | value_4;
                    } while ((uint8)(value_1 - 48) < 0xAu || (uint8)(value_1 - 97) < 6u);
                } else {
                    value_2 = 0;
                }
                buffer_1[i] = value_2;
                loose_list_text += value_1 == 32;
            }
            if (*loose_list_text == 47 && (!malloc_2 || !(uint8)is_loose_list_name_matching(malloc_2, loose_list_text))) {
                value_7 = LOW_INT32(amount_1);
                value_8 = buffer_1[0];
                ++LOW32(amount_1);
                value_7 *= 112;
                value_9 = buffer_1[1] | (buffer_1[2] << 32);
                AT(uint64, calloc_3, value_7) = loose_list_text;
                *(uint32 *)(calloc_3 + value_7 + 8) = value_8;
                *(uint64 *)(calloc_3 + value_7 + 16) = value_9;
                *(uint128 *)(calloc_3 + value_7 + 24) = wide_1;
                *(uint128 *)(calloc_3 + value_7 + 40) = 0u;
                *(uint128 *)(calloc_3 + value_7 + 56) = 0u;
                *(uint128 *)(calloc_3 + value_7 + 64) = 0u;
                *(uint128 *)(calloc_3 + value_7 + 80) = 0u;
                *(uint64 *)(calloc_3 + value_7 + 96) = -1;
                *(uint8 *)(calloc_3 + value_7 + 104) = 0;
            }
            if (!*text_2)
                break;
            loose_list_text = text_2;
        } while (LOW_INT32(amount_1) < 4096);
    } else {
        amount_1 = 0.0;
    }
    free();
    result = 1;
    ymmword_234580.m256_f32[3] = amount_1;
    ymmword_234580.m256_f32[2] = amount_1;
    return result;
}

extern Vec256 ymmword_234580;
extern _UNKNOWN inside_3b5e0;

// Runs the placing step only when there are records. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 apply_loose_files_if_any(void) {
    if (LOW_INT32(ymmword_234580.m256_f32[4]) <= 0)
        continue_at(inside_3b5e0);
    return place_loose_files();
}

extern Vec256 ymmword_234580;

// Puts each loose file into the game's entry, retrying or swapping records that are not ready.
int64 place_loose_files(void) {
    int value_1;
    int64 value_2, result, value_3, value_4;
    float amount_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;

    value_1 = LOW32(ymmword_234580.m256_f32[3]);
    do {
        value_2 = 112LL * value_1;
        if (is_asset_header_matching((uint32 *)(*(uint64 *)ymmword_234580.m256_f32 + value_2 + 40))) {
            result = LOW32(ymmword_234580.m256_f32[3]);
            amount_1 = ymmword_234580.m256_f32[4];
            ++value_1;
        } else {
            value_3 = *(uint64 *)ymmword_234580.m256_f32;
            value_4 = 112LL * LOW_INT32(ymmword_234580.m256_f32[3]);
            result = (uint32)(LOW32(ymmword_234580.m256_f32[3]) + 1);
            wide_14 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_2 + 96);
            wide_12 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_2 + 64);
            wide_13 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_2 + 80);
            wide_10 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_2 + 32);
            wide_11 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_2 + 48);
            wide_8 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + 112LL * value_1);
            wide_9 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_2 + 16);
            wide_1 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_4);
            wide_2 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_4 + 16);
            wide_3 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_4 + 32);
            wide_4 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_4 + 48);
            wide_5 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_4 + 64);
            wide_6 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_4 + 80);
            wide_7 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_4 + 96);
            *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_2 + 80) = wide_6;
            *(uint128 *)(value_3 + value_2 + 96) = wide_7;
            *(uint128 *)(value_3 + value_2 + 64) = wide_5;
            *(uint128 *)(value_3 + value_2 + 80) = wide_6;
            *(uint128 *)(value_3 + value_2 + 32) = wide_3;
            *(uint128 *)(value_3 + value_2 + 48) = wide_4;
            *(uint128 *)(value_3 + 112LL * value_1) = wide_1;
            *(uint128 *)(value_3 + value_2 + 16) = wide_2;
            *(uint128 *)(value_3 + value_4 + 80) = wide_13;
            *(uint128 *)(value_3 + value_4 + 96) = wide_14;
            AT(uint128, value_3, value_4) = wide_8;
            *(uint128 *)(value_3 + value_4 + 16) = wide_9;
            *(uint128 *)(value_3 + value_4 + 64) = wide_12;
            *(uint128 *)(value_3 + value_4 + 80) = wide_13;
            *(uint128 *)(value_3 + value_4 + 32) = wide_10;
            *(uint128 *)(value_3 + value_4 + 48) = wide_11;
            *(uint32 *)(value_3 + value_4 + 96) = -1;
            LOW32(ymmword_234580.m256_f32[3]) = result;
            *(uint64 *)&ymmword_234580.m256_f32[4] =
                v_paddd((Vec128) * (uint64 *)&ymmword_234580.m256_f32[4], (Vec128)block_16b0f0).m128i_u64[0];
            ++loose_files_int_2345a0;
            amount_1 = ymmword_234580.m256_f32[4];
            if (value_1 <= (int)result)
                value_1 = result;
        }
    } while (value_1 < (int)result + LOW32(amount_1));
    return result;
}

// Reads something of the game safely and once notes a related flag.
int64 read_game_record_checked(uint64 *pointer_1, int64 arg_1, int64 arg_2) {
    uint32 request_streamed_asset_2;

    request_streamed_asset_2 = request_streamed_asset((char **)pointer_1, arg_1, arg_2);
    if (request_streamed_asset_2 != 2 && !loose_files_byte_2345bc)
        loose_files_byte_2345bc = install_present_vtable_hook(*pointer_1);
    return request_streamed_asset_2;
}

extern Vec256 ymmword_234580;

// Thread that replaces game files before scripts run, watches them and logs progress. Careful: this C does not
// know where the original gets r8, r9, rcx, rdx from; the ELF uses the exact code.
int64 run_loose_files_thread(Vec256 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int32 value_1;
    int64 result, value_3, value_7, value_8, value_10, strrchr_2, value_11, value_12, value_13, value_14, value_15, value_16, value_17,
        value_18;
    int64 value_19, value_20, value_21, value_22, value_23, value_24, value_25, value_26, value_27;
    char value_2;
    int value_4, value_5, value_6, value_28;
    float amount_1, amount_2;
    uint32 game_record_checked, value_9;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22, wide_23, wide_24, wide_25, wide_26, wide_27, wide_28;
    int128 wide_29, wide_30, wide_31, wide_32, wide_33, wide_34, wide_35, wide_36, wide_37, wide_38, wide_39, wide_40, wide_41, wide_42;
    int128 wide_43, wide_44, wide_45, wide_46, wide_47, wide_48, wide_49, wide_50, wide_51, wide_52, wide_53, wide_54, wide_55, wide_56;
    int128 wide_57, wide_58, wide_59, wide_60, wide_61;
    Vec256 vector_1, vector_2, vector_3;
    int64 *pointer_2;
    uint32 *pointer_3;

    // Never set in the original either: leftovers of the registers.
    value_21 = 0;
    value_22 = 0;
    value_23 = 0;
    value_24 = 0;
    while (1) {
        value_1 = atomic_compare_exchange(&loose_files_int_2345b8, 2, 0);
        if (!value_1 || value_1 == 2)
            break;
        result = sleep_or_keep_waiting(0);
        if (!(uint8)result)
            return result;
    }
    if (loose_files_byte_2345b6) {
        free();
        *(uint128 *)&ymmword_234580.m256_f32[6] = 0u;
        *(uint128 *)&loose_files_int_2345a8 = 0u;
        *(uint128 *)ymmword_234580.m256_f32 = 0u;
        *(uint128 *)&ymmword_234580.m256_f32[4] = 0u;
    }
    value_2 = loose_files_byte_2345b4;
    LOW8(result) = ensure_loose_list_loaded();
    if (!(uint8)result) {
        *(uint128 *)&ymmword_234580.m256_f32[6] = 0u;
        *(uint128 *)&loose_files_int_2345a8 = 0u;
        *(uint128 *)ymmword_234580.m256_f32 = 0u;
        *(uint128 *)&ymmword_234580.m256_f32[4] = 0u;
        return result;
    }
    if (value_2) {
        apply_loose_files_if_any();
        if (LOW_INT32(ymmword_234580.m256_f32[3]) > 0) {
            value_3 = 0;
            value_4 = 0;
            do {
                value_5 = *(uint32 *)(*(uint64 *)ymmword_234580.m256_f32 + value_3 + 100) == 1;
                value_3 += 112;
                value_4 += value_5;
            } while (112LL * LOW32(ymmword_234580.m256_f32[3]) != value_3);
        }
        get_game_tick_time();
        arg_1 = 160;
        measure_text_length_import();
        write_log_line_39870(&vector_1);
    }
    if (!LOW32(ymmword_234580.m256_f32[3])) {
    LABEL_45:
        result = log_loose_progress();
        loose_files_byte_2345b6 = 1;
        return result;
    }
    amount_2 = NAN;
    while (2) {
        value_6 = 0;
        while (1) {
            amount_1 = ymmword_234580.m256_f32[3];
            if (value_6 >= LOW_INT32(ymmword_234580.m256_f32[3]))
                break;
            value_28 = value_6;
            value_7 = *(uint64 *)ymmword_234580.m256_f32;
            value_8 = 112LL * value_6;
            pointer_2 = (int64 *)(*(uint64 *)ymmword_234580.m256_f32 + value_8);
            pointer_3 = (uint32 *)(*(uint64 *)ymmword_234580.m256_f32 + value_8 + 40);
            arg_1 = (int64)pointer_3;
            game_record_checked = read_game_record_checked((uint64 *)(*(uint64 *)ymmword_234580.m256_f32 + value_8), pointer_3, 1);
            value_9 = pointer_3[14];
            if (game_record_checked != value_9 && game_record_checked | ~value_9 && LOW_INT32(ymmword_234580.m256_f32[7]) <= 199) {
                value_10 = *pointer_2;
                strrchr_2 = strrchr();
                value_11 = strrchr_2 + 1;
                if (!strrchr_2)
                    value_11 = value_10;
                value_27 = value_11;
                get_asset_status_text(game_record_checked);
                value_25 = *pointer_3;
                value_26 = *(uint32 *)(value_7 + value_8 + 48);
                arg_1 = 400;
                measure_text_length_import();
                write_log_line_39870(&vector_1);
                ++LOW32(ymmword_234580.m256_f32[7]);
            }
            *(uint32 *)(value_7 + value_8 + 96) = game_record_checked;
            if (!game_record_checked) {
                loose_files_int_2345a4 += *(uint8 *)(value_7 + value_8 + 85);
                value_12 = LOW_INT32(ymmword_234580.m256_f32[3]) - 1LL;
                --LOW32(ymmword_234580.m256_f32[3]);
                value_12 *= 112;
                value_13 = *(uint64 *)ymmword_234580.m256_f32;
                wide_1 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_8);
                wide_2 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_8 + 16);
                wide_3 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_8 + 32);
                wide_4 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_8 + 48);
                wide_5 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_8 + 64);
                wide_6 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_8 + 80);
                *(uint128 *)&vector_3.m256_f32[4] = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_8 + 96);
                wide_61 = wide_5;
                *(uint128 *)vector_3.m256_f32 = wide_6;
                *(uint128 *)vector_2.m256_f32 = wide_3;
                *(uint128 *)&vector_2.m256_f32[4] = wide_4;
                *(uint128 *)vector_1.m256_f32 = wide_1;
                *(uint128 *)&vector_1.m256_f32[4] = wide_2;
                wide_7 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_12);
                wide_8 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_12 + 16);
                wide_9 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_12 + 32);
                wide_10 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_12 + 48);
                wide_11 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_12 + 64);
                wide_12 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_12 + 80);
                wide_13 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_12 + 96);
                *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_8 + 80) = wide_12;
                *(uint128 *)(value_13 + value_8 + 96) = wide_13;
                *(uint128 *)(value_13 + value_8 + 64) = wide_11;
                *(uint128 *)(value_13 + value_8 + 80) = wide_12;
                *(uint128 *)(value_13 + value_8 + 32) = wide_9;
                *(uint128 *)(value_13 + value_8 + 48) = wide_10;
                AT(uint128, value_13, value_8) = wide_7;
                *(uint128 *)(value_13 + value_8 + 16) = wide_8;
                wide_14 = *(uint128 *)vector_1.m256_f32;
                wide_15 = *(uint128 *)&vector_1.m256_f32[4];
                wide_17 = *(uint128 *)&vector_2.m256_f32[4];
                wide_16 = *(uint128 *)vector_2.m256_f32;
                wide_18 = *(uint128 *)vector_3.m256_f32;
                wide_20 = *(uint128 *)&vector_3.m256_f32[4];
                wide_19 = *(uint128 *)vector_3.m256_f32;
                *(uint128 *)(value_13 + value_12 + 64) = wide_61;
                *(uint128 *)(value_13 + value_12 + 80) = wide_18;
                *(uint128 *)(value_13 + value_12 + 80) = wide_19;
                *(uint128 *)(value_13 + value_12 + 96) = wide_20;
                *(uint128 *)(value_13 + value_12 + 32) = wide_16;
                *(uint128 *)(value_13 + value_12 + 48) = wide_17;
                AT(uint128, value_13, value_12) = wide_14;
                *(uint128 *)(value_13 + value_12 + 16) = wide_15;
                *(uint64 *)&ymmword_234580.m256_f32[4] =
                    v_psubd((Vec128) * (uint64 *)&ymmword_234580.m256_f32[4], (Vec128)block_16b0f0).m128i_u64[0];
            LABEL_30:
                value_6 = value_28;
                goto LABEL_31;
            }
            if (game_record_checked != 1) {
                value_14 = LOW_INT32(ymmword_234580.m256_f32[3]) - 1LL;
                --LOW32(ymmword_234580.m256_f32[3]);
                value_15 = 112 * value_14;
                value_16 = *(uint64 *)ymmword_234580.m256_f32;
                wide_21 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_8);
                wide_22 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_8 + 16);
                wide_23 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_8 + 32);
                wide_24 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_8 + 48);
                wide_25 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_8 + 64);
                wide_26 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_8 + 80);
                *(uint128 *)&vector_3.m256_f32[4] = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_8 + 96);
                wide_61 = wide_25;
                *(uint128 *)vector_3.m256_f32 = wide_26;
                *(uint128 *)vector_2.m256_f32 = wide_23;
                *(uint128 *)&vector_2.m256_f32[4] = wide_24;
                *(uint128 *)vector_1.m256_f32 = wide_21;
                *(uint128 *)&vector_1.m256_f32[4] = wide_22;
                wide_27 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + 112 * value_14);
                wide_28 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + 112 * value_14 + 16);
                wide_29 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + 112 * value_14 + 32);
                wide_30 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + 112 * value_14 + 48);
                wide_31 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + 112 * value_14 + 64);
                wide_32 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + 112 * value_14 + 80);
                wide_33 = *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + 112 * value_14 + 96);
                *(uint128 *)(*(uint64 *)ymmword_234580.m256_f32 + value_8 + 80) = wide_32;
                *(uint128 *)(value_16 + value_8 + 96) = wide_33;
                *(uint128 *)(value_16 + value_8 + 64) = wide_31;
                *(uint128 *)(value_16 + value_8 + 80) = wide_32;
                *(uint128 *)(value_16 + value_8 + 32) = wide_29;
                *(uint128 *)(value_16 + value_8 + 48) = wide_30;
                AT(uint128, value_16, value_8) = wide_27;
                *(uint128 *)(value_16 + value_8 + 16) = wide_28;
                wide_34 = *(uint128 *)vector_1.m256_f32;
                wide_35 = *(uint128 *)&vector_1.m256_f32[4];
                wide_36 = *(uint128 *)&vector_2.m256_f32[4];
                wide_37 = wide_61;
                wide_38 = *(uint128 *)vector_3.m256_f32;
                wide_39 = *(uint128 *)vector_3.m256_f32;
                wide_40 = *(uint128 *)&vector_3.m256_f32[4];
                *(uint128 *)(value_16 + value_15 + 32) = *(uint128 *)vector_2.m256_f32;
                *(uint128 *)(value_16 + value_15 + 48) = wide_36;
                AT(uint128, value_16, value_15) = wide_34;
                *(uint128 *)(value_16 + value_15 + 16) = wide_35;
                *(uint128 *)(value_16 + value_15 + 64) = wide_37;
                *(uint128 *)(value_16 + value_15 + 80) = wide_38;
                *(uint128 *)(value_16 + value_15 + 80) = wide_39;
                *(uint128 *)(value_16 + value_15 + 96) = wide_40;
                arg_1 = LOW_INT32(ymmword_234580.m256_f32[4]);
                wide_41 = *(uint128 *)(value_16 + 112 * value_14);
                wide_42 = *(uint128 *)(value_16 + 112 * value_14 + 16);
                wide_43 = *(uint128 *)(value_16 + 112 * value_14 + 32);
                wide_44 = *(uint128 *)(value_16 + 112 * value_14 + 48);
                wide_45 = *(uint128 *)(value_16 + 112 * value_14 + 64);
                wide_46 = *(uint128 *)(value_16 + 112 * value_14 + 96);
                value_17 = 112 * (LOW_INT32(ymmword_234580.m256_f32[4]) + (int64)(int)value_14);
                *(uint128 *)vector_3.m256_f32 = *(uint128 *)(value_16 + value_15 + 80);
                *(uint128 *)&vector_3.m256_f32[4] = wide_46;
                wide_61 = wide_45;
                *(uint128 *)vector_2.m256_f32 = wide_43;
                *(uint128 *)&vector_2.m256_f32[4] = wide_44;
                *(uint128 *)vector_1.m256_f32 = wide_41;
                *(uint128 *)&vector_1.m256_f32[4] = wide_42;
                wide_47 = AT(uint128, value_16, value_17);
                wide_48 = *(uint128 *)(value_16 + value_17 + 16);
                wide_49 = *(uint128 *)(value_16 + value_17 + 32);
                wide_50 = *(uint128 *)(value_16 + value_17 + 48);
                wide_51 = *(uint128 *)(value_16 + value_17 + 64);
                wide_52 = *(uint128 *)(value_16 + value_17 + 80);
                wide_53 = *(uint128 *)(value_16 + value_17 + 96);
                *(uint128 *)(value_16 + value_15 + 80) = wide_52;
                *(uint128 *)(value_16 + value_15 + 96) = wide_53;
                *(uint128 *)(value_16 + value_15 + 64) = wide_51;
                *(uint128 *)(value_16 + value_15 + 80) = wide_52;
                *(uint128 *)(value_16 + value_15 + 32) = wide_49;
                *(uint128 *)(value_16 + value_15 + 48) = wide_50;
                AT(uint128, value_16, value_15) = wide_47;
                *(uint128 *)(value_16 + value_15 + 16) = wide_48;
                wide_55 = *(uint128 *)&vector_1.m256_f32[4];
                wide_54 = *(uint128 *)vector_1.m256_f32;
                wide_57 = *(uint128 *)&vector_2.m256_f32[4];
                wide_56 = *(uint128 *)vector_2.m256_f32;
                wide_58 = *(uint128 *)vector_3.m256_f32;
                wide_60 = *(uint128 *)&vector_3.m256_f32[4];
                wide_59 = *(uint128 *)vector_3.m256_f32;
                *(uint128 *)(value_16 + value_17 + 64) = wide_61;
                *(uint128 *)(value_16 + value_17 + 80) = wide_58;
                *(uint128 *)(value_16 + value_17 + 80) = wide_59;
                *(uint128 *)(value_16 + value_17 + 96) = wide_60;
                *(uint128 *)(value_16 + value_17 + 32) = wide_56;
                *(uint128 *)(value_16 + value_17 + 48) = wide_57;
                AT(uint128, value_16, value_17) = wide_54;
                *(uint128 *)(value_16 + value_17 + 16) = wide_55;
                goto LABEL_30;
            }
            value_6 = value_28 + 1;
        LABEL_31:
            result = sleep_or_keep_waiting(0);
            if (!(uint8)result)
                return result;
        }
        if (LOW_INT32(ymmword_234580.m256_f32[4]) > 0) {
            value_18 = LOW_INT32(ymmword_234580.m256_f32[3]);
            value_19 = 112LL * LOW_INT32(ymmword_234580.m256_f32[3]) + 104;
            do {
                value_20 = *(uint64 *)ymmword_234580.m256_f32;
                if (!*(uint8 *)(*(uint64 *)ymmword_234580.m256_f32 + value_19) &&
                    is_asset_request_complete(*(uint64 *)ymmword_234580.m256_f32 + value_19 - 64)) {
                    ((void *(*)())flush_pending_asset_loads)(
                        *(uint64 *)(value_20 + value_19 - 104), arg_1, value_21, value_22, value_23, value_24, *(uint64 *)vector_1.m256_f32,
                        *(uint64 *)&vector_1.m256_f32[2], *(uint64 *)&vector_1.m256_f32[4], *(uint64 *)&vector_1.m256_f32[6],
                        *(uint64 *)vector_2.m256_f32, *(uint64 *)&vector_2.m256_f32[2], *(uint64 *)&vector_2.m256_f32[4],
                        *(uint64 *)&vector_2.m256_f32[6], wide_61, *((uint64 *)&wide_61 + 1), *(uint64 *)vector_3.m256_f32,
                        *(uint64 *)&vector_3.m256_f32[2], *(uint64 *)&vector_3.m256_f32[4], *(uint64 *)&vector_3.m256_f32[6]);
                    AT(uint8, value_20, value_19) = 1;
                    ++loose_files_int_2345a8;
                    loose_files_int_2345b0 = get_game_tick_time();
                }
                amount_1 = ymmword_234580.m256_f32[3];
                ++value_18;
                value_19 += 112;
            } while (value_18 < LOW_INT32(ymmword_234580.m256_f32[3]) + (int64)LOW_INT32(ymmword_234580.m256_f32[4]));
        }
        if (amount_1 != 0.0 && LOW32(amount_1) != LOW32(amount_2)) {
            log_loose_progress();
            amount_1 = ymmword_234580.m256_f32[3];
            amount_2 = ymmword_234580.m256_f32[3];
        }
        if (amount_1 == 0.0 || (result = sleep_or_keep_waiting(500), (uint8)result)) {
            apply_loose_files_if_any();
            if (!LOW32(ymmword_234580.m256_f32[3]))
                goto LABEL_45;
            continue;
        }
        return result;
    }
}

extern Vec256 ymmword_234580;

// Logs how many loose files are in place, new or still missing.
int64 log_loose_progress(void) {
    uint8 buffer_1[144];

    measure_text_length_import();
    if (loose_files_int_2345a4)
        measure_text_length_import();
    if (LOW32(ymmword_234580.m256_f32[3]))
        measure_text_length_import();
    return write_log_line_39870(buffer_1);
}

// Reads the loose list text, hands it to the original-file dump and frees it.
int64 load_and_dump_originals(int64 arg_1) {
    int64 result;

    result = read_loose_list_text();
    if (result) {
        dump_originals_if_text(result);
        return free();
    }
    return result;
}

// Reads layer/loose.txt into a new zero-ended buffer.
int64 read_loose_list_text(void) {
    int64 value_1, value_3;
    uint64 value_2;
    uint64 buffer_1[4];

    buffer_1[0] = 0;
    if (load_whole_file(aLayerLooseTxt, buffer_1) && (value_1 = buffer_1[0], (value_2 = malloc(buffer_1[0] + 1LL)) != 0)) {
        value_3 = value_2;
        memcpy_import();
        AT(uint8, value_3, value_1) = 0;
    } else {
        value_3 = 0;
    }
    free();
    return value_3;
}

extern Vec256 ymmword_234580;

// Thread that periodically logs archetype loads, disk reads and repairs.
int64 run_loose_report_thread(void) {
    int64 result, value_1, value_2, value_4, value_5, value_6, value_9;
    int value_3, value_7, value_8, value_10, value_11, value_13;
    bool is_asset_resident_2;
    Vec128 vector_1, vector_2;
    uint32 value_12;
    uint8 buffer_1[304];

    value_10 = 0;
    value_12 = 0;
    value_13 = 0;
    value_11 = 0;
    vector_1 = AS(Vec128, 0u);
    while (1) {
        result = sleep_or_keep_waiting(200);
        if (!(uint8)result)
            return result;
        if (!loose_files_int_2345a8)
            goto LABEL_17;
        if (LOW_INT32(ymmword_234580.m256_f32[4]) > 0) {
            value_1 = LOW_INT32(ymmword_234580.m256_f32[3]);
            value_2 = *(uint64 *)ymmword_234580.m256_f32;
            value_3 = 0;
            value_4 = 0;
            value_5 = 112LL * LOW_INT32(ymmword_234580.m256_f32[3]) + 104;
            do {
                if (AT(uint8, value_2, value_5)) {
                    is_asset_resident_2 = is_asset_resident(value_2 + value_5 - 64);
                    value_6 = *(uint64 *)ymmword_234580.m256_f32;
                    if (is_asset_resident_2) {
                        ++value_3;
                    } else if (AT(uint8, value_2, value_5)) {
                        value_4 = *(uint64 *)(value_2 + value_5 - 104);
                    }
                } else {
                    value_6 = value_2;
                }
                ++value_1;
                value_5 += 112;
                value_2 = value_6;
            } while (value_1 < LOW_INT32(ymmword_234580.m256_f32[3]) + (int64)LOW_INT32(ymmword_234580.m256_f32[4]));
            if (value_4) {
                if ((uint32)get_game_tick_time() - loose_files_int_2345b0 < 0x7530)
                    goto LABEL_17;
                measure_text_length_import();
                strrchr();
            }
        }
        measure_text_length_import();
        write_log_line_39870(buffer_1);
        loose_files_int_2345a8 = 0;
    LABEL_17:
        if (loose_files_byte_2345bc) {
            if (value_13 <= 399) {
                while (pop_present_hook_record(&value_7)) {
                    measure_text_length_import();
                    write_log_line_39870(buffer_1);
                    if (++value_13 == 400) {
                        value_13 = 400;
                        break;
                    }
                }
            }
            get_present_hook_counters(&value_7);
            if (v_testpsc((Vec128)v_pslld(v_pcmpeqd(vector_2, vector_1), 31), (Vec128)block_16b0f0) && (value_10 != 0 || value_8 == 0) &&
                (uint32)value_9 == value_11) {
                result = value_12;
            } else {
                measure_text_length_import();
                if ((uint32)value_9)
                    measure_text_length_import();
                if (vector_2.m128i_i32[2])
                    measure_text_length_import();
                if (vector_2.m128i_i32[0])
                    measure_text_length_import();
                write_log_line_39870(buffer_1);
                value_10 = value_8;
                result = value_12 + 1;
                vector_1 = vector_2;
                value_11 = value_9;
            }
            value_12 = result;
            if ((int)result >= 60)
                return result;
        }
    }
}

extern _UNKNOWN inside_3e09c;

// Starts the dump of original files when a list text exists. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 dump_originals_if_text(int64 arg_1) {
    if (!arg_1)
        continue_at(inside_3e09c);
    return (int64)dump_original_files((uint8 *)arg_1);
}

// Parses list lines and copies the game's original files and class places into logs/originals.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/loose_files.s.
uint8 *dump_original_files(uint8 *pointer_1) {
    Vec256 vector_1, vector_3, vector_4, vector_5;
    uint32 value_1, value_5, value_26, value_29, value_33;
    int64 value_2;
    int64 value_3, value_10, value_18, value_19, value_20, value_21, value_22, value_23, malloc_5, value_31, value_34, value_36;
    int64 value_37;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22;
    uint8 value_4, write_virtual_file_2;
    int value_6, value_7, value_8, game_table_count, value_11, value_12, value_13, value_14, value_15, value_17, value_24, value_25,
        value_27, game_table_count_2;
    int value_28, value_32, value_35;
    bool value_9, value_16;
    uint64 malloc_2, malloc_3, malloc_4, value_30;
    Vec256 vector_2, vector_8, vector_9, vector_10, vector_11, vector_12;
    Vec128 vector_6, vector_7;
    uint8 *pointer_2;
    uint8 *result;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 buffer_1[680];

    pointer_2 = pointer_1;
    value_1 = 0;
    result = pointer_1;
    do {
        value_2 = *result == 10;
        pointer_3 = &result[value_2];
        if (result[value_2] == 61 && pointer_3[1] != 42 && !(uint8)dump_original_line((int64)&result[value_2]) && value_1 <= 0x3F) {
            value_3 = value_1++;
            *(uint64 *)&buffer_1[8 * value_3 + 96] = pointer_3;
        }
        result = (uint8 *)strchr();
    } while (result);
    if (pointer_1) {
        *(uint64 *)&wide_1 = long_16d1d0;
        *((uint64 *)&wide_1 + 1) = long_16d1d0;
        *(uint64 *)&wide_2 = long_16d1d0;
        *((uint64 *)&wide_2 + 1) = long_16d1d0;
        *(uint128 *)vector_8.m256_f32 = wide_1;
        *(uint128 *)&vector_8.m256_f32[4] = wide_2;
        do {
            pointer_4 = &pointer_2[*pointer_2 == 10];
            if (*pointer_4 == 61 && pointer_4[1] == 42 && pointer_4[2] == 32) {
                value_4 = pointer_4[3];
                pointer_5 = pointer_4 + 3;
                pointer_8 = &pointer_2[*pointer_2 == 10];
                if ((uint8)(value_4 - 48) < 0xAu || (value_5 = 0, (uint8)(value_4 - 97) <= 5u)) {
                    value_5 = 0;
                    do {
                        value_6 = 16 * value_5;
                        value_7 = value_4 - 87;
                        value_8 = value_4 - 48;
                        value_9 = value_4 < 0x3Au;
                        value_4 = pointer_5[1];
                        if (!value_9)
                            value_8 = value_7;
                        ++pointer_5;
                        value_5 = value_6 | value_8;
                    } while ((uint8)(value_4 - 48) < 0xAu || (uint8)(value_4 - 97) < 6u);
                }
                pointer_6 = &pointer_5[value_4 == 32];
                game_table_count = get_game_table_count(value_5);
                value_10 = 0;
                game_table_count_2 = game_table_count;
                while (value_10 != 16) {
                    value_11 = (uint8)*pointer_6;
                    if (!*pointer_6 || value_11 == 10) {
                        value_29 = value_10;
                        goto LABEL_36;
                    }
                    if ((uint8)(value_11 - 48) < 0xAu || (value_12 = 0, (uint8)(value_11 - 97) <= 5u)) {
                        value_12 = 0;
                        pointer_7 = pointer_6;
                        do {
                            value_13 = 16 * value_12;
                            value_14 = (uint8)value_11 - 87;
                            value_15 = (uint8)value_11 - 48;
                            value_9 = (uint8)value_11 < 0x3Au;
                            LOW8(value_11) = pointer_7[1];
                            if (!value_9)
                                value_15 = value_14;
                            ++pointer_7;
                            value_12 = value_13 | value_15;
                        } while ((uint8)(value_11 - 48) < 0xAu || (uint8)(value_11 - 97) < 6u);
                    } else {
                        pointer_7 = pointer_6;
                    }
                    LOW32(vector_12.m256_f32[value_10++]) = value_12;
                    value_16 = &pointer_7[(uint8)value_11 == 32] == pointer_6;
                    pointer_6 = &pointer_7[(uint8)value_11 == 32];
                    if (value_16)
                        goto LABEL_73;
                }
                value_29 = 16;
            LABEL_36:
                malloc_2 = malloc((int64)0x3F0000LL);
                malloc_3 = malloc((int64)0x10000LL);
                malloc_5 = malloc_3;
                if (malloc_2 && game_table_count_2 && malloc_3) {
                    value_17 = 0;
                    value_27 = 0;
                    value_36 = value_29;
                    value_31 = 0;
                    value_28 = 0;
                    *(uint64 *)&wide_3 = (value_29 - 1LL) ^ *(uint64 *)vector_8.m256_f32;
                    *((uint64 *)&wide_3 + 1) = (value_29 - 1LL) ^ *(uint64 *)&vector_8.m256_f32[2];
                    *(uint64 *)&wide_4 = (value_29 - 1LL) ^ *(uint64 *)&vector_8.m256_f32[4];
                    *((uint64 *)&wide_4 + 1) = (value_29 - 1LL) ^ *(uint64 *)&vector_8.m256_f32[6];
                    *(uint128 *)vector_9.m256_f32 = wide_3;
                    *(uint128 *)&vector_9.m256_f32[4] = wide_4;
                    do {
                        value_34 = 0;
                        value_35 = 0;
                        if ((~(uint8)value_17 & 0x3F) == 0 && !(uint8)sleep_or_keep_waiting(0))
                            break;
                        if ((uint8)read_game_table_offset_entry(value_5, value_17, &value_32) && value_33 >= 0x11) {
                            read_game_record_field(&value_32);
                            value_18 = value_31;
                            if ((int)value_31 + 64 <= (uint32)0x3EFFFFLL)
                                value_18 = (uint32)value_31 + (uint32)measure_text_length_import();
                            value_31 = value_18;
                            ++value_27;
                            if (value_29) {
                                if (value_33 >= 0x4000 && value_33 <= (uint32)0x100000LL) {
                                    value_19 = value_33 - 16;
                                    if ((uint32)value_19 >= (uint32)0x10000LL)
                                        value_19 = (uint32)0x10000LL;
                                    if (call_game_record_method(&value_32, 16, malloc_5, value_19) == value_19) {
                                        wide_5 = *(uint128 *)ymmword_186860.m256_f32;
                                        wide_6 = *(uint128 *)&ymmword_186860.m256_f32[4];
                                        wide_7 = *(uint128 *)ymmword_1868E0.m256_f32;
                                        wide_8 = *(uint128 *)&ymmword_1868E0.m256_f32[4];
                                        wide_9 = *(uint128 *)vector_8.m256_f32;
                                        wide_10 = *(uint128 *)&vector_8.m256_f32[4];
                                        vector_2 = vector_9;
                                        value_20 = value_36;
                                        value_21 = (uint32)value_19 >> 2;
                                        value_22 = 0;
                                        vector_1 = v256_pcmpeqd(vector_1, vector_1);
                                        memset(&vector_11, 0, sizeof(vector_11));
                                        memset(&vector_10, 0, sizeof(vector_10));
                                        do {
                                            _RCX = 0;
                                            do {
                                                *(uint64 *)&wide_13 = _RCX | wide_5;
                                                *((uint64 *)&wide_13 + 1) = _RCX | *((uint64 *)&wide_5 + 1);
                                                *(uint64 *)&wide_14 = _RCX | wide_6;
                                                *((uint64 *)&wide_14 + 1) = _RCX | *((uint64 *)&wide_6 + 1);
                                                wide_11 = wide_13;
                                                wide_12 = wide_14;
                                                *(uint64 *)&wide_17 = _RCX | wide_7;
                                                *((uint64 *)&wide_17 + 1) = _RCX | *((uint64 *)&wide_7 + 1);
                                                *(uint64 *)&wide_18 = _RCX | wide_8;
                                                *((uint64 *)&wide_18 + 1) = _RCX | *((uint64 *)&wide_8 + 1);
                                                wide_15 = wide_17;
                                                wide_16 = wide_18;
                                                *(uint64 *)&wide_19 = (_RCX | wide_7) ^ wide_9;
                                                *((uint64 *)&wide_19 + 1) = *((uint64 *)&wide_15 + 1) ^ *((uint64 *)&wide_9 + 1);
                                                *(uint64 *)&wide_20 = (_RCX | wide_8) ^ wide_10;
                                                *((uint64 *)&wide_20 + 1) = *((uint64 *)&wide_16 + 1) ^ *((uint64 *)&wide_10 + 1);
                                                *(uint128 *)vector_3.m256i_i8 = wide_19;
                                                *(uint128 *)&vector_3.m256i_u64[2] = wide_20;
                                                *(uint64 *)&wide_21 = (_RCX | wide_5) ^ wide_9;
                                                *((uint64 *)&wide_21 + 1) = *((uint64 *)&wide_11 + 1) ^ *((uint64 *)&wide_9 + 1);
                                                *(uint64 *)&wide_22 = (_RCX | wide_6) ^ wide_10;
                                                *((uint64 *)&wide_22 + 1) = *((uint64 *)&wide_12 + 1) ^ *((uint64 *)&wide_10 + 1);
                                                *(uint128 *)vector_4.m256i_i8 = wide_21;
                                                *(uint128 *)&vector_4.m256i_u64[2] = wide_22;
                                                vector_5 = v256_packssdw(v256_pcmpgtq(vector_4, (Vec256)vector_2),
                                                                         v256_pcmpgtq(vector_3, (Vec256)vector_2));
                                                vector_6.m128i_i64[0] = vector_5.m256i_i64[0] ^ vector_1.m256i_i64[0];
                                                vector_6.m128i_i64[1] = vector_5.m256i_i64[1] ^ vector_1.m256i_i64[1];
                                                vector_7.m128i_i64[0] = vector_5.m256i_i64[2] ^ vector_1.m256i_i64[2];
                                                vector_7.m128i_i64[1] = vector_5.m256i_i64[3] ^ vector_1.m256i_i64[3];
                                                _YMM1 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(vector_6, vector_7), 216)), 31);
                                                __asm { vpmaskmovd [rsp+rcx*4+468h+var_388], ymm1, ymm2 }
                                                _RCX += 8;
                                            } while (((value_29 + 7LL) & 0xFFFFFFFFFFFFFFF8LL) != _RCX);
                                            ++value_22;
                                        } while (value_22 != value_21);
                                        value_23 = 0;
                                        value_24 = 0;
                                        do {
                                            value_25 = value_23;
                                            if (LOW32(vector_10.m256_f32[value_23]) <= LOW32(vector_10.m256_f32[value_24]))
                                                value_25 = value_24;
                                            ++value_23;
                                            value_24 = value_25;
                                        } while (value_20 != value_23);
                                        if (!(uint8)sleep_or_keep_waiting(0))
                                            break;
                                        if (LOW32(vector_10.m256_f32[value_25]) >= 3) {
                                            value_30 = value_33 - 16;
                                            malloc_4 = malloc(value_30);
                                            measure_text_length_import();
                                            write_virtual_file_2 = 0;
                                            if (malloc_4) {
                                                if (write_file_in_chunks(&value_32, malloc_4, value_30) == value_30)
                                                    write_virtual_file_2 = write_virtual_file(buffer_1, malloc_4, value_30);
                                                else
                                                    write_virtual_file_2 = 0;
                                            }
                                            value_28 += write_virtual_file_2;
                                            free();
                                        }
                                    }
                                }
                            }
                        }
                        ++value_17;
                    } while (value_17 != game_table_count_2);
                    measure_text_length_import();
                    if ((uint32)value_31)
                        write_virtual_file(buffer_1, malloc_2, (uint32)value_31);
                } else {
                    measure_text_length_import();
                }
                free();
                free();
                measure_text_length_import();
                write_log_line_39870(&vector_10);
            }
        LABEL_73:
            result = (uint8 *)strchr();
            pointer_2 = result;
        } while (result);
    }
    while (value_1) {
        result = (uint8 *)sleep_or_keep_waiting(1000);
        if (!(uint8)result)
            break;
        value_26 = 0;
        do {
            result = (uint8 *)dump_original_line(*(uint64 *)&buffer_1[8 * value_26 + 96]);
            if ((uint8)result) {
                result = *(uint8 **)&buffer_1[8 * --value_1 + 96];
                *(uint64 *)&buffer_1[8 * value_26 + 96] = result;
            } else {
                ++value_26;
            }
        } while (value_26 < value_1);
    }
    return result;
}
#endif

extern _UNKNOWN inside_3e3b5;

// Handles one list line that is not followed by a space. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 dump_original_line(int64 arg_1) {
    int value_1;
    int64 result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (AT(uint8, arg_1, 1) != 32)
        continue_at(inside_3e3b5);
    LOW8(result) = copy_original_file(arg_1, value_1);
    return result;
}

// Parses a hex file id and copies that original file of the game into logs/originals.
char copy_original_file(int64 arg_1, int arg_2) {
    uint8 value_1, value_9, value_15, game_table_entry;
    int64 value_2, value_10, value_16, value_17, value_18, value_19, leading_delimiter_chars, write_file_2, value_24;
    uint32 value_3, value_11, value_21, value_23;
    int value_4, value_5, value_6, value_12, value_13, value_14, value_22, value_25, value_27;
    bool value_7;
    int64 value_8;
    char result, value_20, write_virtual_file_2, write_virtual_file_3;
    uint64 malloc_2, value_26;
    uint8 *pointer_1;
    uint64 *malloc_3;
    uint8 buffer_1[304];
    uint8 buffer_2[160];

    value_1 = AT(uint8, arg_1, 2);
    value_2 = arg_1 + 2;
    if ((uint8)(value_1 - 48) < 0xAu || (value_3 = 0, (uint8)(value_1 - 97) <= 5u)) {
        value_3 = 0;
        do {
            value_4 = 16 * value_3;
            value_5 = value_1 - 87;
            value_6 = value_1 - 48;
            value_7 = value_1 < 0x3Au;
            value_1 = AT(uint8, value_2, 1);
            if (!value_7)
                value_6 = value_5;
            ++value_2;
            value_3 = value_4 | value_6;
        } while ((uint8)(value_1 - 48) < 0xAu || (uint8)(value_1 - 97) < 6u);
    }
    value_8 = value_1 == 32;
    value_9 = AT(uint8, value_2, value_8);
    value_10 = value_2 + value_8;
    if ((uint8)(value_9 - 48) < 0xAu || (value_11 = 0, (uint8)(value_9 - 97) <= 5u)) {
        value_11 = 0;
        do {
            value_12 = 16 * value_11;
            value_13 = value_9 - 87;
            value_14 = value_9 - 48;
            value_7 = value_9 < 0x3Au;
            value_9 = AT(uint8, value_10, 1);
            if (!value_7)
                value_14 = value_13;
            ++value_10;
            value_11 = value_12 | value_14;
        } while ((uint8)(value_9 - 48) < 0xAu || (uint8)(value_9 - 97) < 6u);
    }
    value_27 = arg_2;
    pointer_1 = (uint8 *)(value_10 + (value_9 == 32));
    value_15 = *pointer_1;
    if ((uint8)(*pointer_1 - 48) < 0xAu || (uint8)(value_15 - 97) <= 5u) {
        value_16 = 0;
        do {
            value_17 = 16 * value_16;
            value_18 = value_15 - 87LL;
            value_19 = value_15 - 48LL;
            value_7 = value_15 < 0x3Au;
            value_15 = pointer_1[1];
            if (value_7)
                value_18 = value_19;
            ++pointer_1;
            value_16 = value_17 | value_18;
        } while ((uint8)(value_15 - 48) < 0xAu || (uint8)(value_15 - 97) < 6u);
    } else {
        value_16 = 0;
    }
    leading_delimiter_chars = count_leading_delimiter_chars((char *)&pointer_1[value_15 == 32], &data_1632a9);
    result = 1;
    if ((uint64)(leading_delimiter_chars - 64) < 0xFFFFFFFFFFFFFFC1LL)
        return result;
    memcpy_import();
    buffer_2[leading_delimiter_chars + 96] = 0;
    value_24 = 0;
    value_25 = 0;
    game_table_entry = read_game_table_entry(value_3, value_11, value_16, &value_22);
    value_20 = value_27;
    if ((game_table_entry & (value_23 >= 0x11)) == 0 && !(uint8)value_27)
        return 0;
    value_21 = value_23 - 16;
    if (value_23 - 16 >= (uint32)0x3FFFF0LL)
        value_21 = (uint32)0x3FFFF0LL;
    if ((game_table_entry & (value_23 >= 0x11)) != 0 && (malloc_2 = malloc(value_21 + 16)) != 0) {
        malloc_3 = (uint64 *)malloc_2;
        value_26 = value_21 + 16;
        write_file_2 = write_file_in_chunks(&value_22, malloc_2 + 16, value_21);
        *malloc_3 = 0x1F6238435352LL;
        measure_text_length_import();
        if (write_file_2 == value_21) {
            write_virtual_file_2 = write_virtual_file(buffer_2, malloc_3, value_26);
            value_20 = value_27;
            write_virtual_file_3 = write_virtual_file_2;
            goto LABEL_34;
        }
        value_20 = value_27;
    } else {
        measure_text_length_import();
    }
    write_virtual_file_3 = 0;
LABEL_34:
    free();
    if (!write_virtual_file_3 && !value_20)
        return 0;
    measure_text_length_import();
    write_log_line_39870(buffer_1);
    return write_virtual_file_3;
}

// Probably: compares the file name part of a path against names in a list.
int is_loose_list_name_matching(uint8 *pointer_1, int64 arg_1) {
    int64 strrchr_2, leading_delimiter_chars, leading_delimiter_chars_2;
    int i;
    char value_1;
    uint8 *strchr_2;
    char *text_1;
    uint8 *pointer_2;
    char *text_2;

    strchr_2 = pointer_1;
    strrchr_2 = strrchr();
    text_1 = (char *)(strrchr_2 + 1);
    if (!strrchr_2)
        text_1 = (char *)arg_1;
    leading_delimiter_chars = count_leading_delimiter_chars(text_1, text_15b13b);
    if (!pointer_1)
        return 0;
    leading_delimiter_chars_2 = leading_delimiter_chars;
    while (1) {
        pointer_2 = &strchr_2[*strchr_2 == 10];
        if (*pointer_2 == 61 && pointer_2[1] == 32) {
            text_2 = pointer_2 + 2;
            for (i = 0; i != 3; ++i) {
                value_1 = *text_2;
                if ((uint8)(*text_2 - 48) < 0xAu || (uint8)(value_1 - 97) <= 5u) {
                    do {
                        do
                            value_1 = *++text_2;
                        while ((uint8)(value_1 - 48) < 0xAu);
                    } while ((uint8)(value_1 - 97) < 6u);
                }
                text_2 += value_1 == 32;
            }
            if (count_leading_delimiter_chars(text_2, &data_1632a9) == leading_delimiter_chars_2 && !(uint32)strcasecmp())
                break;
        }
        strchr_2 = (uint8 *)strchr();
        if (!strchr_2)
            return 0;
    }
    return 1;
}

// Writes a buffer to a file in 64 KB chunks while the host keeps running.
int64 write_file_in_chunks(int64 arg_1, int64 arg_2, uint32 arg_3) {
    uint32 value_1;
    int64 value_2, value_3, call_game_record_method_2;

    value_1 = 0;
    while (1) {
        value_2 = arg_3 - value_1;
        if (arg_3 <= value_1)
            return arg_3;
        value_3 = value_1;
        if ((uint32)value_2 >= (uint32)0x10000LL)
            value_2 = (uint32)0x10000LL;
        call_game_record_method_2 = call_game_record_method(arg_1, value_1 + 16, value_1 + arg_2, value_2);
        if (call_game_record_method_2 != value_2)
            break;
        value_1 += value_2;
        if (!(uint8)sleep_or_keep_waiting(0))
            return -1;
    }
    if (call_game_record_method_2 < 0)
        value_3 = 0;
    return call_game_record_method_2 + value_3;
}

// Thread that finds in which game data sheets a mod's parts are and saves the results. Careful: this C does not
// know where the original gets rdx from; the ELF uses the exact code.
char run_sheet_search_thread(void) {
    uint64 malloc_2, value_6, value_12, value_13, value_17, value_55, malloc_3, value_72, value_73;
    uint32 value_1, value_4, value_5, value_9, value_11, game_table_count, value_15, value_39, value_79, value_80;
    int missing_part_ids, list_sheet_index_parts_2, value_14, value_18, value_40, value_41, value_42, game_table_count_2, game_tick_time,
        value_52, value_53, value_56, game_record_field, text_length_import;
    int value_64, value_67, value_70, value_71, game_record_field_2, value_74;
    int64 value_2, value_3, value_7, value_8, value_10, value_16, value_20, value_21, sheets_list_text, value_22, value_23, value_24,
        value_25, value_27;
    int64 value_28, value_29, value_30, value_34, value_35, value_36, value_37, value_45, value_46, value_47, value_48, value_49, value_50,
        value_51;
    int64 value_54, value_57, value_58, value_59, value_60, value_61, strlen_2, value_62, value_63, value_65, value_66, value_68, value_69;
    int64 value_75, value_76, sheets_list_text_3, strlen_3, value_77, value_78, sheets_list_text_4, value_81;
    char sleep, sleep_2;
    bool value_19, value_31, value;
    uint8 value_26, value_33, value_38, value_44;
    int64 value_32, value_43;
    int128 wide_1;
    Vec256 vector_1, vector_2;
    uint8 *sheets_list_text_2;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    char buffer_1[128];
    char buffer_2[48];
    uint64 buffer_3[16];
    uint8 buffer_4[40];
    uint32 buffer_5[8];

    value_74 = 0;
    value_73 = 0;
    LOW8(malloc_2) = sleep_or_keep_waiting(500);
    if ((uint8)malloc_2) {
        value_1 = 0;
        LOW32(value_81) = 0;
        value_72 = 0;
        while (1) {
            missing_part_ids = take_missing_part_ids(buffer_3, 0x10u);
            if (missing_part_ids)
                break;
        LABEL_137:
            LOW8(malloc_2) = sleep_or_keep_waiting(500);
            if (!(uint8)malloc_2)
                return malloc_2;
        }
        LOW32(strlen_3) = missing_part_ids;
        measure_text_length_import();
        write_log_line_39870(buffer_1);
        loose_files_long_29a788 = __rdtsc();
        if (!loose_files_long_29a790) {
            malloc_2 = malloc((int64)0x10000LL);
            loose_files_long_29a790 = malloc_2;
            if (!malloc_2)
                return malloc_2;
        }
        if ((uint8)value_72) {
        LABEL_50:
            value_21 = 20;
            value_79 = value_1;
            do {
                *(uint64 *)((char *)&buffer_3[14] + value_21 + 4) = 0;
                *(uint32 *)((char *)&buffer_3[15] + value_21 + 4) = 0;
                buffer_4[value_21] = 0;
                value_21 += 24;
            } while (value_21 != 404);
            sheets_list_text = read_sheets_list_text();
            value_22 = 0;
            if ((int)strlen_3 > 0) {
                value_23 = (uint32)value_81;
                value_24 = 0;
                value_22 = 0;
                sheets_list_text_4 = sheets_list_text;
                value_78 = (uint32)strlen_3;
                do {
                    value_25 = buffer_3[value_24];
                    if (sheets_list_text) {
                        sheets_list_text_2 = (uint8 *)sheets_list_text;
                        value_77 = value_22;
                        while (1) {
                            pointer_1 = &sheets_list_text_2[*sheets_list_text_2 == 10];
                            value_26 = *pointer_1;
                            if ((uint8)(*pointer_1 - 48) < 0xAu || (uint8)(value_26 - 97) <= 5u) {
                                pointer_2 = pointer_1;
                                value_27 = 0;
                                do {
                                    value_28 = 16 * value_27;
                                    value_29 = value_26 - 87LL;
                                    value_30 = value_26 - 48LL;
                                    value_31 = value_26 < 0x3Au;
                                    value_26 = pointer_2[1];
                                    if (value_31)
                                        value_29 = value_30;
                                    ++pointer_2;
                                    value_27 = value_28 | value_29;
                                } while ((uint8)(value_26 - 48) < 0xAu || (uint8)(value_26 - 97) < 6u);
                            } else {
                                value_27 = 0;
                                pointer_2 = pointer_1;
                            }
                            if (value_27 == value_25) {
                                value_32 = value_26 == 32;
                                value_33 = pointer_2[value_32];
                                pointer_3 = &pointer_2[value_32];
                                if ((uint8)(value_33 - 48) < 0xAu || (uint8)(value_33 - 97) <= 5u) {
                                    value_34 = 0;
                                    do {
                                        value_35 = 16 * value_34;
                                        value_36 = value_33 - 87LL;
                                        value_37 = value_33 - 48LL;
                                        value_31 = value_33 < 0x3Au;
                                        value_33 = pointer_3[1];
                                        if (value_31)
                                            value_36 = value_37;
                                        ++pointer_3;
                                        value_34 = value_35 | value_36;
                                    } while ((uint8)(value_33 - 48) < 0xAu || (uint8)(value_33 - 97) < 6u);
                                } else {
                                    value_34 = 0;
                                }
                                if (value_34 == value_23) {
                                    pointer_4 = &pointer_3[value_33 == 32];
                                    value_38 = *pointer_4;
                                    if ((uint8)(*pointer_4 - 48) < 0xAu || (value_39 = 0, (uint8)(value_38 - 97) <= 5u)) {
                                        value_39 = 0;
                                        do {
                                            value_40 = 16 * value_39;
                                            value_41 = value_38 - 87;
                                            value_42 = value_38 - 48;
                                            value_31 = value_38 < 0x3Au;
                                            value_38 = pointer_4[1];
                                            if (!value_31)
                                                value_42 = value_41;
                                            ++pointer_4;
                                            value_39 = value_40 | value_42;
                                        } while ((uint8)(value_38 - 48) < 0xAu || (uint8)(value_38 - 97) < 6u);
                                    }
                                    value_43 = value_38 == 32;
                                    value_44 = pointer_4[value_43];
                                    if ((uint8)(value_44 - 48) < 0xAu || (uint8)(value_44 - 97) <= 5u) {
                                        pointer_5 = &pointer_4[value_43 + 1];
                                        value_45 = 0;
                                        do {
                                            value_46 = 16 * value_45;
                                            value_47 = value_44 - 87LL;
                                            value_48 = value_44 - 48LL;
                                            value_31 = value_44 < 0x3Au;
                                            value_44 = *pointer_5;
                                            if (value_31)
                                                value_47 = value_48;
                                            ++pointer_5;
                                            value_45 = value_46 | value_47;
                                        } while ((uint8)(value_44 - 48) < 0xAu || (uint8)(value_44 - 97) < 6u);
                                    } else {
                                        value_45 = 0;
                                    }
                                    value_69 = 0;
                                    *(uint128 *)vector_1.m256_f32 = (uint64)value_25;
                                    vector_1.m256_f32[4] = 0.0;
                                    value_70 = 0;
                                    LOW8(vector_1.m256_f32[5]) = 0;
                                    if ((uint8)read_game_table_entry(value_81, value_39, value_45, &value_68)) {
                                        if (find_value_in_file(&value_68, &vector_1, 1u, 0x800000u) && LOW8(vector_1.m256_f32[5]))
                                            break;
                                    }
                                }
                            }
                            sheets_list_text_2 = (uint8 *)strchr();
                            if (!sheets_list_text_2) {
                                value_25 = buffer_3[value_24];
                                LOW32(value_22) = value_77;
                                sheets_list_text = sheets_list_text_4;
                                goto LABEL_94;
                            }
                        }
                        note_sheet_part(value_25, &value_73, &value_68, aKnownBefore);
                        value_22 = value_77;
                        sheets_list_text = sheets_list_text_4;
                    } else {
                    LABEL_94:
                        value_49 = (int)value_22;
                        value_22 = (uint32)(value_22 + 1);
                        value_49 *= 3;
                        *(uint64 *)&buffer_4[8 * value_49] = value_25;
                        *(uint64 *)&buffer_4[8 * value_49 + 8] = 0;
                        *(uint32 *)&buffer_4[8 * value_49 + 16] = 0;
                        buffer_4[8 * value_49 + 20] = 0;
                    }
                    ++value_24;
                } while (value_24 != value_78);
            }
            value_50 = value_22;
            free();
            game_table_count_2 = get_game_table_count(value_79);
            game_tick_time = get_game_tick_time();
            LOW32(sheets_list_text_4) = game_table_count_2;
            LOW32(value_78) = game_tick_time;
            ((int64 (*)())memset)(&vector_2, 0, sizeof(vector_2));
            ((int64 (*)())memset)(&vector_1, 0, sizeof(vector_1));
            if (game_table_count_2) {
                value_51 = value_50;
                if ((uint32)value_50) {
                    value_52 = 0;
                    value_53 = 0;
                    value_80 = 0;
                    while (1) {
                        value_69 = 0;
                        value_54 = value_51;
                        value_70 = 0;
                        value_55 = __rdtsc();
                        if (((uint32)value_55 | ((uint64)HIGH32(value_55) << 32)) - loose_files_long_29a788 >= 0x2DC6C0) {
                            sleep_2 = sleep_or_keep_waiting(0);
                            loose_files_long_29a788 = __rdtsc();
                            if (!sleep_2)
                                goto LABEL_136;
                        }
                        if ((uint8)read_game_table_offset_entry(value_79, value_53, &value_68)) {
                            value_51 = value_54;
                            value_56 = value_52;
                            if (HIGH32(value_68) >= 0x11) {
                                value_57 = (uint32)value_54;
                                if ((int)value_54 > 0) {
                                    value_58 = 0;
                                    do {
                                        *(uint64 *)&buffer_4[value_58 + 8] = 0;
                                        *(uint32 *)&buffer_4[value_58 + 16] = 0;
                                        buffer_4[value_58 + 20] = 0;
                                        value_58 += 24;
                                    } while (24LL * (uint32)value_54 != value_58);
                                }
                                LOW32(value_81) = value_56 + 1;
                                value = find_value_in_file(&value_68, buffer_4, value_54, 0x800000u);
                                value_51 = value_54;
                                value_80 += !value;
                                if ((int)value_54 <= 0) {
                                    value_56 = value_81;
                                } else {
                                    value_56 = value_81;
                                    value_59 = 0;
                                    do {
                                        value_51 = value_57;
                                        value_60 = value_59 << 32;
                                        value_59 = (int)value_59;
                                        pointer_6 = &buffer_4[24 * (int)value_59];
                                        while (!pointer_6[20]) {
                                            LOW32(vector_1.m256_f32[value_59++]) -= (*((uint32 *)pointer_6 + 4) == 0) - 1;
                                            value_60 += 0x100000000LL;
                                            pointer_6 += 24;
                                            if (value_59 >= value_57)
                                                goto LABEL_126;
                                        }
                                        value_77 = value_57;
                                        get_game_tick_time();
                                        measure_text_length_import();
                                        note_sheet_part(*(uint64 *)pointer_6, &value_73, &value_68, buffer_2);
                                        value_61 = *(uint64 *)pointer_6;
                                        sheets_list_text_3 = read_sheets_list_text();
                                        value_75 = value_61;
                                        if (sheets_list_text_3)
                                            strlen_2 = strlen();
                                        else
                                            strlen_2 = 0;
                                        strlen_3 = strlen_2;
                                        malloc_3 = malloc(strlen_2 + 80);
                                        game_record_field = read_game_record_field((int *)&value_68);
                                        if (malloc_3) {
                                            if (strlen_3) {
                                                game_record_field_2 = game_record_field;
                                                memcpy_import();
                                            }
                                            text_length_import = measure_text_length_import();
                                            if (!write_virtual_file(aLayerSheetsTxt, malloc_3, strlen_3 + text_length_import))
                                                write_log_line_39870(aSheetsCouldNot);
                                        }
                                        free();
                                        free();
                                        value_62 = value_77;
                                        value_56 = value_81;
                                        value_57 = value_77 - 1;
                                        value_63 = 3 * (value_77 - 1);
                                        AT(uint64, pointer_6, 13) = *(uint64 *)&buffer_4[24 * value_77 - 11];
                                        wide_1 = *(uint128 *)&buffer_4[8 * value_63];
                                        LOW32(vector_1.m256_f32[value_59]) = *(&value_71 + value_62);
                                        *(uint128 *)pointer_6 = wide_1;
                                    } while (value_60 >> 32 < value_57);
                                    value_51 = (uint32)value_57;
                                }
                            }
                        } else {
                            value_51 = value_54;
                            value_56 = value_52;
                        }
                    LABEL_126:
                        if (++value_53 >= (uint32)sheets_list_text_4) {
                            value_52 = value_56;
                            goto LABEL_133;
                        }
                        value_52 = value_56;
                        if (!(uint32)value_51)
                            goto LABEL_133;
                    }
                }
                value_80 = 0;
                value_52 = 0;
            } else {
                value_52 = 0;
                LOW32(value_51) = value_50;
                value_80 = 0;
            }
        LABEL_133:
            if ((int)value_51 > 0) {
                value_64 = value_52;
                pointer_7 = buffer_4;
                value_65 = 0;
                sheets_list_text_4 = (uint32)value_51;
                LOW32(value_81) = value_64;
                do {
                    value_77 = LOW32(vector_1.m256_f32[value_65]);
                    get_game_tick_time();
                    measure_text_length_import();
                    write_log_line_39870(&value_68);
                    ++value_65;
                    pointer_7 += 24;
                } while (sheets_list_text_4 != value_65);
            }
        LABEL_136:
            value_1 = value_79;
            LOW32(value_81) = value_79;
            goto LABEL_137;
        }
        list_sheet_index_parts_2 = list_sheet_index_parts(&value_68, 0xCu);
        value_2 = buffer_5[0] & 0xFFC00000;
        if (!list_sheet_index_parts_2)
            value_2 = 0;
        LOW32(value_3) = 0;
        value_75 = value_2;
        value_4 = (uint32)value_2 >> 22;
        if (list_sheet_index_parts_2 < 2) {
            value_8 = 0;
            value_1 = (uint32)value_2 >> 22;
        } else {
            LOW8(value_5) = 1;
            value_6 = 16;
            value_7 = 16LL * (uint32)list_sheet_index_parts_2;
            do {
                if ((value_5 & 1) != 0) {
                    value_5 = buffer_5[value_6 / 4] & 0xFFC00000;
                    LOW8(value_5) = value_5 == (uint32)value_2;
                } else {
                    value_5 = 0;
                }
                value_6 += 16LL;
            } while (value_7 != value_6);
            LOW32(value_76) = value_5;
            value_8 = 0;
            if ((list_sheet_index_parts_2 == 2) | (uint8)value_5 ^ 1) {
                LOW32(value_3) = 0;
                value_1 = (uint32)value_2 >> 22;
            } else {
                value_9 = (uint32)value_2 >> 22;
                value_10 = 0;
                LOW32(value_77) = 0;
                value_80 = (uint32)value_2 >> 22;
                value_78 = 0;
                while (1) {
                    LOW32(sheets_list_text_4) = value_9;
                    if ((int)value_10 >= 3 && 4 * (int)value_10 >= 3 * (int)value_78)
                        break;
                    value_11 = value_77 - 1;
                    if (!(uint32)value_77)
                        value_11 = value_4;
                    if (value_11 > 0xFE || value_11 == value_4 && (uint32)value_77 != 0) {
                        value_1 = sheets_list_text_4;
                        value_8 = value_78;
                        LOW32(value_3) = value_10;
                    } else {
                        sheets_list_text_3 = value_10;
                        value_79 = value_11;
                        game_table_count = get_game_table_count(value_11);
                        value_12 = 0;
                        value_3 = 0;
                        value_8 = 0;
                        LOW32(value_81) = game_table_count;
                        while ((uint32)value_3 || (int)value_8 <= 2) {
                            value_13 = *(uint64 *)&buffer_5[value_12 / 4 - 2];
                            value_14 = buffer_5[value_12 / 4];
                            value_66 = 0;
                            value_67 = 0;
                            *(uint128 *)vector_1.m256_f32 = value_13;
                            vector_1.m256_f32[4] = 0.0;
                            LOW8(vector_1.m256_f32[5]) = 0;
                            value_15 = (uint32)0x3FFFFFLL & value_14;
                            if (value_15 < game_table_count) {
                                value_16 = value_3;
                                if ((uint8)read_game_table_offset_entry(value_79, value_15, buffer_4) &&
                                    find_value_in_file(buffer_4, &vector_1, 1u, (uint32)&data_200000)) {
                                    value_8 = (uint32)(value_8 + 1);
                                    value_3 = LOW8(vector_1.m256_f32[5]) + (uint32)value_16;
                                } else {
                                    value_3 = value_16;
                                }
                                game_table_count = value_81;
                            }
                            value_12 += 16LL;
                            if (value_7 == value_12)
                                goto LABEL_36;
                        }
                        LOW32(value_3) = 0;
                    LABEL_36:
                        value_1 = value_79;
                        if ((int)sheets_list_text_3 >= (int)value_3 && (uint32)value_77 != 0) {
                            value_8 = (uint32)value_78;
                            LOW32(value_3) = sheets_list_text_3;
                            value_1 = sheets_list_text_4;
                        }
                        value_17 = __rdtsc();
                        if (((uint32)value_17 | ((uint64)HIGH32(value_17) << 32)) - loose_files_long_29a788 >= 0x2DC6C0) {
                            value_18 = value_3;
                            sleep = sleep_or_keep_waiting(0);
                            malloc_2 = __rdtsc();
                            value_4 = value_80;
                            LOW32(value_3) = value_18;
                            loose_files_long_29a788 = malloc_2;
                            if (!sleep)
                                return malloc_2;
                        } else {
                            value_4 = value_80;
                        }
                    }
                    value_9 = value_1;
                    value_10 = (uint32)value_3;
                    value_78 = (uint32)value_8;
                    LOW32(value_77) = value_77 + 1;
                    if ((uint32)value_77 == 256)
                        goto LABEL_46;
                }
                value_1 = sheets_list_text_4;
                value_8 = value_78;
                LOW32(value_3) = value_10;
            }
        LABEL_46:
            if (!(uint8)value_76) {
                value_19 = 0;
                count_sheet_index_parts();
                value_81 = value_8;
            LABEL_49:
                value_20 = value_75;
                measure_text_length_import();
                write_log_line_39870(buffer_4);
                LOW32(value_81) = value_1;
                malloc_2 = (value_20 << 32) | value_1;
                value_73 = malloc_2;
                LOW8(malloc_2) = 1;
                LOW8(value_74) = value_19;
                value_72 = malloc_2;
                if (!value_19)
                    return malloc_2;
                goto LABEL_50;
            }
        }
        value_81 = value_8;
        value_19 = (int)value_3 >= 3 && 4 * (int)value_3 >= 3 * (int)value_8;
        count_sheet_index_parts();
        goto LABEL_49;
    }
    return malloc_2;
}

// Probably: reads a file in 64 KB pieces and searches it for a 32-bit value.
bool find_value_in_file(int64 arg_1, int64 arg_2, uint32 arg_3, uint32 arg_4) {
    uint32 value_1, value_2, value_4, value_7, value_9;
    bool value_3;
    int64 value_5, value_6;
    uint64 value_8;
    char sleep;
    int64 *pointer_1;

    value_1 = AT(uint32, arg_1, 4);
    value_2 = 0;
    value_3 = value_1 < 0x10;
    value_4 = value_1 - 16;
    if (value_3)
        value_4 = 0;
    if (value_4 >= arg_4)
        value_4 = arg_4;
    if (value_4) {
        value_2 = 0;
        value_9 = value_4;
        do {
            value_5 = value_4 - value_2;
            if ((uint32)value_5 >= (uint32)0x10000LL)
                value_5 = (uint32)0x10000LL;
            if (call_game_record_method(arg_1, value_2 | 0x10, loose_files_long_29a790, value_5) != value_5)
                break;
            if ((int)arg_3 > 0) {
                value_6 = arg_3;
                pointer_1 = (int64 *)arg_2;
                value_7 = (uint32)value_5 >> 3;
                do {
                    mark_matching_part_seen(pointer_1, loose_files_long_29a790, value_7, value_2 >> 3);
                    pointer_1 += 3;
                    --value_6;
                } while (value_6);
            }
            value_8 = __rdtsc();
            if (((uint32)value_8 | ((uint64)HIGH32(value_8) << 32)) - loose_files_long_29a788 >= 0x2DC6C0) {
                sleep = sleep_or_keep_waiting(0);
                loose_files_long_29a788 = __rdtsc();
                if (!sleep) {
                    value_4 = value_9;
                    return value_4 - 1 < value_2;
                }
            }
            value_4 = value_9;
            value_2 += (uint32)0x10000LL;
        } while (value_2 < value_9);
    }
    return value_4 - 1 < value_2;
}

// Reads layer/sheets.txt into a new zero-ended buffer.
int64 read_sheets_list_text(void) {
    int64 value_1, value_3;
    uint64 value_2;
    uint64 buffer_1[4];

    buffer_1[0] = 0;
    if (load_whole_file(aLayerSheetsTxt, buffer_1) && (value_1 = buffer_1[0], (value_2 = malloc(buffer_1[0] + 1LL)) != 0)) {
        value_3 = value_2;
        memcpy_import();
        AT(uint8, value_3, value_1) = 0;
    } else {
        value_3 = 0;
    }
    free();
    return value_3;
}

// Records in which sheet a part was found and logs it unless the game knows it. Careful: this C does not know
// where the original gets rdx from; the ELF uses the exact code.
int64 note_sheet_part(int64 arg_1, int64 arg_2, int64 arg_3, const char *text_1) {
    int64 value_1, value_3;
    uint32 sheet_index_size;
    uint64 malloc_2;
    int value_2, game_record_field;
    const char *text_2;

    text_2 = text_1;
    game_record_field = read_game_record_field((int *)arg_3);
    sheet_index_size = get_sheet_index_size(arg_1);
    malloc_2 = malloc(sheet_index_size);
    if ((uint8)is_part_in_sheet_index(arg_1) ||
        (value_1 = arg_1, value_2 = AT(uint32, arg_2, 4) | AT(uint32, arg_3, 48), !(uint8)add_part_to_sheet_index(&value_1, malloc_2)))
        free();
    measure_text_length_import();
    return write_log_line_39870(&value_1);
}

extern _UNKNOWN inside_3fa1a;

// Calls the package parser when the block has at least eight bytes. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 read_mod_package_if_sized(int64 arg_1, uint64 arg_2) {
    if (arg_2 < 8)
        continue_at(inside_3fa1a);
    return unpack_mod_files(arg_1, arg_2);
}

// Walks the records of a packed block and registers each file in memory.
int64 unpack_mod_files(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_3, result, value_4, value_7, value_8;
    int value_5, value_10;
    uint32 value_6, value_9;
    char *or_take_file_slot;
    char buffer_1[96];
    char buffer_2[104];

    value_1 = arg_1;
    value_2 = arg_1 + arg_2;
    do {
        memcpy_import();
        memcpy_import();
        value_3 = value_1 + 8;
        value_8 = 0;
        result = (uint32)value_10;
        if (value_10 < 0) {
            result = value_2 - value_3;
            if ((uint64)(value_2 - value_3) < 8)
                return result;
            memcpy_import();
            result = value_10 & 0x7FFFFFFF;
            value_10 &= ~0x80000000;
            value_3 = value_1 + 16;
        }
        if ((uint32)(result - 96) < 0xFFFFFFA1)
            break;
        value_4 = (uint32)result;
        result = value_2 - value_3;
        if (value_2 - value_3 < value_4 + (uint64)value_9)
            break;
        memcpy_import();
        value_5 = value_10;
        buffer_2[value_10] = 0;
        if (normalize_mod_path(buffer_2, buffer_1)) {
            or_take_file_slot = get_or_take_file_slot(buffer_1);
            value_5 = value_10;
            value_6 = value_9;
            if (or_take_file_slot) {
                *((uint64 *)or_take_file_slot + 12) = value_3 + (uint32)value_10;
                *((uint32 *)or_take_file_slot + 26) = value_6;
                *((uint32 *)or_take_file_slot + 27) = 0;
                *((uint64 *)or_take_file_slot + 16) = value_8;
            }
        } else {
            value_6 = value_9;
        }
        value_7 = value_5 + value_6 + value_3;
        result = value_2 - value_7;
        value_1 = value_7;
    } while ((uint64)(value_2 - value_7) > 7);
    return result;
}

// Lowercases and cleans a path into a 96-byte buffer and rejects empty or long ones.
bool normalize_mod_path(char *text_1, int64 arg_1) {
    char value_1, value_4, value_5;
    int64 value_2, value_3;
    char *text_2;

    value_1 = *text_1;
    if (*text_1) {
        text_2 = text_1 + 1;
        value_2 = 0;
        while (1) {
            value_3 = value_2 + 1;
            if ((uint64)(value_2 + 1) > 0x5F)
                return 0;
            value_4 = value_1;
            if (value_1 == 92)
                value_4 = 47;
            value_5 = value_4 | 0x20;
            if ((uint8)(value_4 - 65) >= 0x1Au)
                value_5 = value_4;
            if (value_5 != 47)
                goto LABEL_12;
            if (!value_2) {
                value_3 = 0;
                goto LABEL_14;
            }
            if (*(uint8 *)(arg_1 + value_2 - 1) == 47)
                value_3 = value_2;
            else
            LABEL_12:
                AT(uint8, arg_1, value_2) = value_5;
        LABEL_14:
            value_1 = *text_2++;
            value_2 = value_3;
            if (!value_1)
                goto LABEL_17;
        }
    }
    value_3 = 0;
LABEL_17:
    AT(uint8, arg_1, value_3) = 0;
    return value_3 != 0;
}

// Finds the written-file slot of a name or takes a free one of 256.
char *get_or_take_file_slot(int64 arg_1) {
    int64 value_1, value_3;
    char *value_2;
    char *text_1;

    value_1 = 0;
    while (1) {
        value_2 = &loose_files_data_29a7a0[value_1];
        if (!(uint32)strcmp())
            break;
        value_1 += 136;
        if (value_1 == 34816) {
            value_2 = 0;
            value_3 = 0;
            while (loose_files_data_29a7a0[value_3]) {
                value_3 += 136;
                if (value_3 == 34816)
                    return value_2;
            }
            text_1 = &loose_files_data_29a7a0[value_3];
            strncpy();
            set_packaged_file_hidden(arg_1, 1u);
            return text_1;
        }
    }
    return value_2;
}

// Returns the address of the written-file table.
void *get_file_slot_table(void) {
    return &loose_files_data_29a7a0;
}

// Returns the slot of a written file by name if it is not deleted.
char *find_written_file(int64 arg_1) {
    int64 value_2;
    char *value_1;
    uint8 buffer_1[144];

    value_1 = 0;
    if (normalize_mod_path((char *)arg_1, buffer_1)) {
        value_2 = 0;
        while ((uint32)strcmp()) {
            value_2 += 136;
            if (value_2 == 34816)
                return value_1;
        }
        value_1 = 0;
        if (!*(uint32 *)((char *)&loose_files_data_29a7a0 + value_2 + 116))
            return (char *)&loose_files_data_29a7a0 + value_2;
    }
    return value_1;
}

// Replaces the in-memory contents of a file with new data.
char write_virtual_file(int64 arg_1, int64 malloc_2, uint64 arg_2) {
    int64 or_take_file_slot_2;
    int value_1;
    uint64 value_2;
    char result;
    char *or_take_file_slot;
    char buffer_1[128];

    if (!normalize_mod_path((char *)arg_1, buffer_1))
        return 0;
    if (is_program_write_refused(buffer_1))
        return 0;
    or_take_file_slot = get_or_take_file_slot(buffer_1);
    if (!or_take_file_slot)
        return 0;
    or_take_file_slot_2 = (int64)or_take_file_slot;
    value_1 = *((uint32 *)or_take_file_slot + 26);
    atomic_exchange((volatile int32 *)or_take_file_slot + 31, 1);
    value_2 = *((uint32 *)or_take_file_slot + 27);
    if (!value_2 || value_2 < arg_2)
        AT(uint32, or_take_file_slot_2, 104) = 0;
    if (grow_file_slot_buffer(or_take_file_slot_2, arg_2, arg_2 + (arg_2 >> 1) + 64)) {
        memcpy_import();
        AT(uint32, or_take_file_slot_2, 104) = arg_2;
        AT(uint32, or_take_file_slot_2, 116) = 0;
        stamp_file_changed(or_take_file_slot_2);
        return 1;
    }
    AT(uint32, or_take_file_slot_2, 104) = value_1;
    atomic_exchange((volatile int32 *)(or_take_file_slot_2 + 124), 0);
    result = 0;
    if (!AT(uint64, or_take_file_slot_2, 96)) {
        if (!AT(uint32, or_take_file_slot_2, 116))
            release_file_slot_data(or_take_file_slot_2);
        return 0;
    }
    return result;
}

// Refuses writing .asi and .dll files and logs the first few attempts.
char is_program_write_refused(const char *text_1) {
    int value_1;
    uint8 buffer_1[160];

    if ((uint64)strlen() < 4 || (uint32)strcmp() && (uint32)strcmp())
        return 0;
    value_1 = loose_files_int_2a3000++;
    if (value_1 <= 7) {
        measure_text_length_import();
        write_log_line_39870(buffer_1);
    }
    return 1;
}

// Gets size and time of a file from written files or the mod package.
bool find_file_info(int64 arg_1, int64 arg_2) {
    int64 i, value_1, value_2, value_3;
    int package_file_index, package_file_index_2;
    char buffer_1[128];

    if (normalize_mod_path((char *)arg_1, buffer_1)) {
        for (i = 0; i != 34816; i += 136) {
            if (!(uint32)strcmp()) {
                value_3 = *(uint64 *)&loose_files_data_29a7a0[i + 128];
                *(uint64 *)arg_2 = *(uint32 *)&loose_files_data_29a7a0[i + 104];
                AT(uint64, arg_2, 8) = value_3;
                AT(uint32, arg_2, 16) = -1;
                LOW32(value_2) = *(uint32 *)&loose_files_data_29a7a0[i + 116] == 0;
                return value_2;
            }
        }
        package_file_index = find_package_file_index(buffer_1);
        if (package_file_index < 0)
            goto LABEL_7;
        package_file_index_2 = package_file_index;
        value_1 = *(uint64 *)get_package_record(package_file_index);
        value_2 = *(uint64 *)(get_package_record(package_file_index_2) + 8);
        *(uint64 *)arg_2 = value_1;
        AT(uint64, arg_2, 8) = value_2;
        AT(uint32, arg_2, 16) = package_file_index_2;
        LOW8(value_2) = 1;
    } else {
    LABEL_7:
        LOW8(value_2) = 0;
    }
    return value_2;
}

// Reads a whole file into newly allocated memory and returns its size.
int64 load_whole_file(int64 arg_1, uint64 *pointer_1) {
    int64 value_1, malloc_3, value_2;
    uint64 malloc_2;
    int value_3;

    if (!find_file_info(arg_1, &value_2))
        return 0;
    value_1 = value_2;
    malloc_2 = malloc(value_2 + 1);
    if (!malloc_2)
        return 0;
    malloc_3 = malloc_2;
    if (value_3 < 0) {
        find_written_file(arg_1);
        memcpy_import();
        goto LABEL_8;
    }
    if (read_mod_package_file(value_3, 0, malloc_2, value_1) == value_1) {
    LABEL_8:
        *pointer_1 = value_1;
        return malloc_3;
    }
    free();
    return 0;
}

// Returns a writable slot for a file, first copying a packaged one of up to 8 MB.
volatile int32 *open_file_for_writing(int64 arg_1) {
    int64 whole_file, whole_file_2, i;
    int value_1, value_2;
    volatile int32 *result;
    uint8 buffer_1[104];
    uint64 buffer_2[2];
    uint64 buffer_3[6];

    if (!find_file_info(arg_1, buffer_2) || value_2 < 0)
        return (volatile int32 *)find_written_file(arg_1);
    buffer_3[0] = 0;
    if (buffer_2[0] <= 0x800000u) {
        whole_file = load_whole_file(arg_1, buffer_3);
        if (whole_file) {
            whole_file_2 = whole_file;
            normalize_mod_path((char *)arg_1, buffer_1);
            for (i = 0; i != 34816; i += 136) {
                if (!(uint32)strcmp()) {
                    free();
                    result = 0;
                    if (!*(uint32 *)((char *)&loose_files_data_29a7a0 + i + 116))
                        return (volatile int32 *)((char *)&loose_files_data_29a7a0 + i);
                    return result;
                }
            }
            result = (volatile int32 *)get_or_take_file_slot(buffer_1);
            if (result) {
                atomic_exchange(result + 31, 1);
                *((uint64 *)result + 12) = whole_file_2;
                value_1 = buffer_3[0];
                *((uint32 *)result + 26) = buffer_3[0];
                *((uint32 *)result + 27) = value_1 + 1;
                *((uint64 *)result + 16) = buffer_2[1];
                atomic_exchange(result + 31, 0);
                return result;
            }
            free();
        }
    }
    return 0;
}

// Writes bytes at an offset of a file and extends its size.
bool write_virtual_file_range(int64 arg_1, uint64 arg_2, int64 arg_3, int64 arg_4) {
    uint64 value_1;
    int64 reserve_virtual_file_2, reserve_virtual_file_3;

    value_1 = arg_4 + arg_2;
    reserve_virtual_file_2 = reserve_virtual_file(arg_1, arg_4 + arg_2);
    reserve_virtual_file_3 = reserve_virtual_file_2;
    if (reserve_virtual_file_2) {
        if (arg_2 > AT(uint32, reserve_virtual_file_2, 104))
            memset();
        memcpy_import();
        if (value_1 > AT(uint32, reserve_virtual_file_3, 104))
            AT(uint32, reserve_virtual_file_3, 104) = value_1;
        stamp_file_changed(reserve_virtual_file_3);
    }
    return reserve_virtual_file_3 != 0;
}

// Gets a writable file slot with room for the wanted size.
int64 reserve_virtual_file(int64 arg_1, uint64 arg_2) {
    uint64 value_1;
    uint32 *file;
    char buffer_1[96];
    uint8 buffer_2[48];

    if (!normalize_mod_path((char *)arg_1, buffer_1))
        return 0;
    if (is_program_write_refused(buffer_1))
        return 0;
    file = open_file_for_writing(arg_1);
    if (!file) {
        if (find_file_info(arg_1, buffer_2))
            return 0;
        file = get_or_take_file_slot(buffer_1);
        if (!file)
            return 0;
    }
    if (file[29]) {
        value_1 = 0;
        file[26] = 0;
        file[29] = 0;
    } else {
        value_1 = (uint32)file[26];
    }
    if (value_1 <= arg_2)
        value_1 = arg_2;
    if (!grow_file_slot_buffer(file, arg_2, ((3 * value_1) >> 1) + 64)) {
        if (!*((uint64 *)file + 12) && !file[29])
            release_file_slot_data(file);
        return 0;
    }
    return (int64)file;
}

// Sets a file slot's write time and change number.
int64 stamp_file_changed(int64 arg_1) {
    snprintf_import();
    AT(uint64, arg_1, 128) = 116444736000000000LL;
    if (!loose_files_byte_2a2fa0 || (strlen(), (uint32)strncmp()))
        AT(uint32, arg_1, 112) = ++loose_files_int_2a3004;
    return (uint32)atomic_exchange((volatile int32 *)(arg_1 + 124), 0);
}

// Makes a file at least or exactly the given size.
bool resize_virtual_file(int64 arg_1, uint64 arg_2) {
    int64 reserve_virtual_file_2, reserve_virtual_file_3;

    reserve_virtual_file_2 = reserve_virtual_file(arg_1, arg_2);
    reserve_virtual_file_3 = reserve_virtual_file_2;
    if (reserve_virtual_file_2) {
        if (arg_2 > AT(uint32, reserve_virtual_file_2, 104))
            memset();
        AT(uint32, reserve_virtual_file_3, 104) = arg_2;
        stamp_file_changed(reserve_virtual_file_3);
    }
    return reserve_virtual_file_3 != 0;
}

// Marks a file as deleted and sets its size to zero.
char delete_virtual_file(int64 arg_1) {
    char *or_take_file_slot;
    uint8 buffer_1[24];
    uint8 buffer_2[96];

    if (!normalize_mod_path((char *)arg_1, buffer_2))
        return 0;
    if (!find_file_info(buffer_2, buffer_1))
        return 0;
    or_take_file_slot = get_or_take_file_slot(buffer_2);
    if (!or_take_file_slot)
        return 0;
    atomic_exchange((volatile int32 *)or_take_file_slot + 31, 1);
    AT(uint64, or_take_file_slot, 116) = 1;
    *((uint32 *)or_take_file_slot + 26) = 0;
    stamp_file_changed(or_take_file_slot);
    create_parent_folder(buffer_2);
    return 1;
}

// Cuts a path at its last slash and creates that folder if missing.
uint8 *create_parent_folder(int64 arg_1) {
    uint8 *result;
    uint8 buffer_1[112];

    copy_string_bounded_import();
    result = (uint8 *)strrchr();
    if (result) {
        *result = 0;
        LOW8(result) = does_folder_exist(buffer_1);
        if (!(uint8)result)
            return (uint8 *)create_virtual_folder(buffer_1);
    }
    return result;
}

// Copies a file to a new name and deletes the old one.
int64 rename_virtual_file(int64 arg_1, int64 arg_2) {
    uint32 value_1, value_2;
    int64 value_3;
    volatile int32 *file;
    volatile int32 *file_2;
    char *written_file;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 buffer_1[96];
    char buffer_2[144];

    value_1 = arg_2;
    if (!normalize_mod_path((char *)arg_1, buffer_2))
        return 0;
    if (!normalize_mod_path((char *)arg_2, buffer_1))
        return 0;
    file = open_file_for_writing(buffer_2);
    if (!file)
        return 0;
    file_2 = file;
    LOW8(value_1) = 1;
    if (!(uint32)strcmp())
        return value_1;
    if (!write_virtual_file(buffer_1, *((uint64 *)file_2 + 12), *((uint32 *)file_2 + 26)))
        return 0;
    written_file = find_written_file(buffer_1);
    if (written_file)
        *((uint32 *)written_file + 30) = 0;
    if ((int)find_package_file_index(buffer_2) >= 0)
        goto LABEL_9;
    pointer_1 = loose_files_data_29a7a0;
    if ((uint32)strcmp()) {
        pointer_1 = loose_files_data_29a7a0;
        do
            pointer_1 += 136;
        while ((uint32)strcmp());
    }
    if (*((uint32 *)pointer_1 + 27)) {
        value_3 = 0;
        while (1) {
            pointer_2 = &loose_files_data_29a7a0[value_3];
            if (!(uint32)strcmp())
                break;
            value_3 += 136;
            if (value_3 == 34816) {
                pointer_2 = 0;
                break;
            }
        }
        release_file_slot_data(pointer_2);
        create_parent_folder(buffer_2);
    } else {
    LABEL_9:
        LOW8(value_2) = delete_virtual_file(buffer_2);
        return value_2;
    }
    return value_1;
}

// Stores a number in the slot of a written file.
int64 set_file_attribute_value(int64 arg_1, int arg_2) {
    int64 result;

    result = (int64)find_written_file(arg_1);
    if (result)
        AT(uint32, result, 120) = arg_2;
    return result;
}

// Clears the packaged-file hidden flag and resets the slot's data.
int64 release_file_slot_data(int64 arg_1) {
    set_packaged_file_hidden(arg_1, 0);
    if (AT(uint32, arg_1, 108))
        free();
    return memset();
}

// Drops a written file's slot data and marks it gone.
int64 forget_written_file(int64 arg_1) {
    int64 result, value_1;
    uint8 buffer_1[128];

    LOW8(result) = normalize_mod_path((char *)arg_1, buffer_1);
    if ((uint8)result) {
        value_1 = 0;
        while (1) {
            result = strcmp();
            if (!(uint32)result)
                break;
            value_1 += 136;
            if (value_1 == 34816)
                return result;
        }
        if (!*(uint32 *)((char *)&loose_files_data_29a7a0 + value_1 + 116)) {
            atomic_exchange((volatile int32 *)((char *)&loose_files_data_29a7a0 + value_1 + 124), 1);
            *(uint32 *)((char *)&loose_files_data_29a7a0 + value_1 + 112) = 0;
            if (*(uint32 *)((char *)&loose_files_data_29a7a0 + value_1 + 108))
                free();
            *(uint128 *)((char *)&loose_files_data_29a7a0 + value_1 + 96) = 0;
            *(uint32 *)((char *)&loose_files_data_29a7a0 + value_1 + 116) = 1;
            return (uint32)atomic_exchange((volatile int32 *)((char *)&loose_files_data_29a7a0 + value_1 + 124), 0);
        }
    }
    return result;
}

// Stores a time value on a writable file slot.
bool set_virtual_file_time(int64 arg_1, int64 arg_2) {
    volatile int32 *file;

    file = open_file_for_writing(arg_1);
    if (file)
        *((uint64 *)file + 16) = arg_2;
    return file != 0;
}

// Returns the file time of the year 1970.
int64 get_default_file_time(void) {
    snprintf_import();
    return 116444736000000000LL;
}

// Sets or clears a flag on a packaged file's entry.
int64 set_packaged_file_hidden(int64 arg_1, uint8 arg_2) {
    int package_file_index;
    int64 result;

    package_file_index = find_package_file_index((char *)arg_1);
    result = get_package_record(package_file_index);
    if (result)
        AT(uint32, result, 32) = (AT(uint32, result, 32) & 0xFFFFFFFD) + 2 * arg_2;
    return result;
}

// Makes sure a file slot's buffer is large enough, copying old contents.
int64 grow_file_slot_buffer(int64 arg_1, uint64 arg_2, uint64 arg_3) {
    int value_1;
    int64 result;
    uint64 malloc_2, malloc_3;

    value_1 = arg_3;
    if (AT(uint32, arg_1, 108) && AT(uint32, arg_1, 108) >= arg_2) {
        atomic_exchange((volatile int32 *)(arg_1 + 124), 1);
        return arg_1;
    }
    result = 0;
    if (arg_3 > arg_2 && !HIGH32(arg_3)) {
        malloc_2 = malloc(arg_3);
        if (!malloc_2)
            return 0;
        malloc_3 = malloc_2;
        if (AT(uint32, arg_1, 104))
            memcpy_import();
        atomic_exchange((volatile int32 *)(arg_1 + 124), 1);
        AT(uint64, arg_1, 96) = malloc_3;
        AT(uint32, arg_1, 108) = value_1;
        free();
        return arg_1;
    }
    return result;
}

// Looks through the files under mods for one whose name matches.
int64 *find_mod_file_by_name(int64 *pointer_1, int64 arg_1) {
    int64 i;
    int128 wide_1;

    list_mod_files_in_folder(pointer_1, (int64 *)aMods, 0);
    for (i = *pointer_1; *pointer_1; i = *pointer_1) {
        if (is_same_dll_name(i, (char *)arg_1))
            break;
        list_mod_files_in_folder(&wide_1, (int64 *)aMods, i);
        *(uint128 *)pointer_1 = wide_1;
    }
    return pointer_1;
}

// Collects the next file name after a given one inside a mod folder.
uint64 *list_mod_files_in_folder(uint64 *pointer_1, int64 *pointer_2, int64 arg_1) {
    int64 i, value_1, package_file_name, package_record;
    int package_file_index;
    char *file_slot_table;
    int64 *buffer_1[3];
    int64 *pointer_3;
    char *text_1;

    pointer_3 = pointer_2;
    value_1 = arg_1;
    *(uint128 *)pointer_1 = 0;
    pointer_1[2] = 0;
    buffer_1[0] = (int64 *)&pointer_3;
    buffer_1[1] = &value_1;
    buffer_1[2] = pointer_1;
    for (i = 0; i != 34816; i += 136) {
        file_slot_table = (char *)get_file_slot_table();
        if (!*(uint32 *)&file_slot_table[i + 116]) {
            package_file_name = (int64)&file_slot_table[i];
            text_1 = &file_slot_table[i];
            package_record = 0;
            consider_folder_entry(buffer_1, &package_file_name);
        }
    }
    if ((int)get_package_file_count() > 0) {
        package_file_index = 0;
        do {
            if ((*(uint8 *)(get_package_record(package_file_index) + 32) & 1) != 0) {
                package_file_name = get_package_file_name(package_file_index);
                text_1 = 0;
                package_record = get_package_record(package_file_index);
                consider_folder_entry(buffer_1, &package_file_name);
            }
            ++package_file_index;
        } while (package_file_index < (int)get_package_file_count());
    }
    return pointer_1;
}

// Keeps the smallest .dll or .asi name after the previous one while listing.
int64 consider_folder_entry(int64 **pointer_1, int64 package_file_name) {
    int64 result;
    char value_1, value_3, value_5, value_6, value_7, value_9, value_11, value_14, value_16, value_17, value_18, value_20;
    uint8 value_2, value_4, value_8, value_10, value_13, value_15, value_19, value_21;
    uint32 value_12;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;

    text_1 = *(char **)package_file_name;
    strlen();
    result = strcasecmp();
    if (!(uint32)result) {
        result = strchr();
        if (!result) {
            if (has_file_extension(text_1, aDll) || (LOW8(result) = has_file_extension(text_1, aAsi), (uint8)result)) {
                text_2 = (char *)*pointer_1[1];
                if (!text_2)
                    goto LABEL_26;
                value_1 = *text_1;
                result = 0;
                if (*text_1) {
                    text_3 = text_1 + 1;
                    while (1) {
                        value_2 = value_1 - 65;
                        value_3 = value_1;
                        if (value_1 == 92)
                            value_3 = 47;
                        value_4 = value_1 | 0x20;
                        if (value_2 >= 0x1Au)
                            value_4 = value_3;
                        value_5 = *text_2;
                        if (*text_2 == 92)
                            value_5 = 47;
                        value_6 = *text_2 | 0x20;
                        if ((uint8)(*text_2 - 65) >= 0x1Au)
                            value_6 = value_5;
                        if (value_4 != value_6)
                            break;
                        ++text_2;
                        value_1 = *text_3++;
                        if (!value_1)
                            goto LABEL_21;
                    }
                    result = value_4;
                }
            LABEL_21:
                value_7 = *text_2;
                value_8 = value_7 - 65;
                value_9 = 47;
                if (value_7 != 92)
                    value_9 = value_7;
                value_10 = value_7 | 0x20;
                if (value_8 >= 0x1Au)
                    value_10 = value_9;
                if ((uint32)result > value_10) {
                LABEL_26:
                    result = (int64)pointer_1[2];
                    text_4 = *(char **)result;
                    if (!*(uint64 *)result)
                        goto LABEL_46;
                    value_11 = *text_1;
                    value_12 = 0;
                    if (*text_1) {
                        text_5 = text_1 + 1;
                        while (1) {
                            value_13 = value_11 - 65;
                            value_14 = value_11;
                            if (value_11 == 92)
                                value_14 = 47;
                            value_15 = value_11 | 0x20;
                            if (value_13 >= 0x1Au)
                                value_15 = value_14;
                            value_16 = *text_4;
                            if (*text_4 == 92)
                                value_16 = 47;
                            value_17 = *text_4 | 0x20;
                            if ((uint8)(*text_4 - 65) >= 0x1Au)
                                value_17 = value_16;
                            if (value_15 != value_17)
                                break;
                            ++text_4;
                            value_11 = *text_5++;
                            if (!value_11)
                                goto LABEL_41;
                        }
                        value_12 = value_15;
                    }
                LABEL_41:
                    value_18 = *text_4;
                    value_19 = value_18 - 65;
                    value_20 = 47;
                    if (value_18 != 92)
                        value_20 = value_18;
                    value_21 = value_18 | 0x20;
                    if (value_19 >= 0x1Au)
                        value_21 = value_20;
                    if (value_12 < value_21) {
                    LABEL_46:
                        AT(uint64, result, 16) = AT(uint64, package_file_name, 16);
                        *(uint128 *)result = *(uint128 *)package_file_name;
                    }
                }
            }
        }
    }
    return result;
}

// Builds the path of a file named after the calling module.
int64 build_module_file_path(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 module, strrchr_2;
    uint32 value_1;
    char value_2;
    uint8 buffer_1[260];

    module = find_module_by_address();
    if (module && !AT(uint8, module, 48)) {
        value_1 = 0;
        if ((uint32)measure_text_length_import() - 1 > 0x102)
            return value_1;
        strrchr_2 = strrchr();
        if (strrchr_2 && strrchr_2 + strlen() < (uint64)&value_2) {
            copy_string_bounded_import();
            return (uint32)map_path_to_console_path(buffer_1, (uint8 *)arg_3);
        }
    }
    return 0;
}

// Converts a Windows path to the console's path.
int64 map_path_to_console_path(int64 arg_1, uint8 *pointer_1) {
    uint32 value_1;
    uint8 malloc_2[544];

    if (!arg_1)
        return 0;
    value_1 = 0;
    if ((int)convert_utf8_to_utf16(65001, 0, arg_1, -1, malloc_2, 260) > 0) {
        if ((uint8)translate_windows_path(malloc_2, pointer_1, 0x60u)) {
            LOW8(value_1) = *pointer_1 != 0;
            return value_1;
        }
        return 0;
    }
    return value_1;
}

// Builds a path for a name with an extension and checks it.
bool build_named_file_path(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint64 strlen_2;
    bool result, value_2;
    int64 value_1;
    int strcasecmp_2;

    if (!(uint8)map_path_to_console_path(arg_1, (uint8 *)arg_3))
        return 0;
    strlen_2 = strlen();
    if (strlen_2 <= strlen() || (uint32)strstr())
        return 0;
    strrchr();
    value_1 = 0;
    do {
        strlen();
        strcasecmp_2 = strcasecmp();
        value_2 = strcasecmp_2 == 0;
        result = strcasecmp_2 != 0;
        if (value_2)
            break;
        value_2 = value_1 == 16;
        value_1 += 8;
    } while (!value_2);
    return result;
}

// Probably: creates a listed file object for every registry entry that has flag 4.
int64 open_handles_for_flagged_entries() {
    int64 result;
    int package_file_index;

    result = get_package_file_count();
    if ((int)result > 0) {
        package_file_index = 0;
        do {
            if ((*(uint8 *)(get_package_record(package_file_index) + 32) & 4) != 0) {
                result = (int64)allocate_file_object();
                if (!result)
                    return result;
                AT(uint64, result, 8) = destroy_file_object;
                AT(uint64, result, 184) = long_3d82b8;
                long_3d82b8 = result;
                get_package_file_name(package_file_index);
                strncpy();
            }
            ++package_file_index;
            result = get_package_file_count();
        } while (package_file_index < (int)result);
    }
    return result;
}

// Returns a size from the package source if it has the entry, else from the normal one.
int64 get_package_entry_size(uint32 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    if (is_packed_store_handle(arg_1))
        return read_store_if_current(arg_1);
    else
        return read_mod_package_file(arg_1, arg_2, arg_3, arg_4);
}

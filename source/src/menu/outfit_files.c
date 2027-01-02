// ============================================================================
//  Outfit Files
//  Outfit packs and saved presets, and loading the assets they need.
//
//  In this file:
//    Outfit Packs                                 4
//    Loading Assets                               14
//    Saved Presets                                8
// ============================================================================

#include "functions.h"

// ============================================================================
//  Outfit Packs
// ============================================================================

// Follows the loading of the outfit pack blocks and takes them over.
char poll_outfit_packs_load(void) {
    int64 outfit_packs_block, value_3, value_5, value_13, current_outfit_pack_data, value_17, value_18;
    int value_1, value_4, value_9, value_10, value_11, value_14, current_outfit_pack_block_index, value_15;
    uint64 value_2, i;
    uint32 value_6, value_7, value_8, value_12, value_16;
    int *current_outfit_pack_buffer;
    int *current_outfit_pack_magic;
    int *pointer_1;

    outfit_packs_block = get_outfit_packs_block();
    if (outfit_pack_checksum_value == 0 || outfit_packs_block == 0 || AT(uint32, outfit_packs_block, 8) != outfit_pack_checksum_value)
        goto LABEL_38;
    if (AT(uint32, outfit_packs_block, 12) != outfit_pack_checksum_value) {
        LOW8(current_outfit_pack_buffer) = menu_frame_counter - outfit_pack_request_frame;
        if ((uint32)(menu_frame_counter - outfit_pack_request_frame) >= 0x259) {
            outfit_pack_checksum_value = 0;
            LOW32(current_outfit_pack_buffer) = outfit_pack_error_code + 1;
            outfit_pack_error_code = (int)current_outfit_pack_buffer;
            if ((uint32)current_outfit_pack_buffer >= 3)
                LOW8(current_outfit_pack_buffer) = report_missing_packs_file(-60);
        }
        return (char)current_outfit_pack_buffer;
    }
    value_1 = AT(uint32, outfit_packs_block, 32);
    if (!value_1)
        value_1 = 5 * (AT(uint32, outfit_packs_block, 28) == outfit_files_int_2c9a08) - 5;
    outfit_pack_error_code = 0;
    if (value_1 != 0 || outfit_pack_buffer != 0) {
        if (value_1 || outfit_pack_data) {
            if (!value_1) {
                value_11 = outfit_files_int_2c9a08 + outfit_pack_next_offset;
                outfit_pack_next_offset = value_11;
                if (value_11 == *(uint32 *)(outfit_pack_buffer + 16LL * outfit_pack_block_index + 24)) {
                    write_log_line("packs: block %d in, %u bytes", outfit_pack_block_index, value_11);
                    outfit_pack_block_states[outfit_pack_block_index] = 2;
                    outfit_pack_block_index = -1;
                    ++game_native_call_count;
                    ++int_2d3a90;
                }
                goto LABEL_38;
            }
        } else {
            value_1 = -8;
            if (*(uint32 *)outfit_pack_buffer == 827019340) {
                value_2 = AT(uint32, outfit_pack_buffer, 4);
                if (value_2 <= 0x80 && AT(uint32, outfit_pack_buffer, 8) == outfit_pack_total_size) {
                    value_3 = 0;
                    value_4 = 16 * value_2;
                    value_5 = 16 * value_2 + 16;
                    value_6 = value_4 + 16;
                    while (value_5 != value_3 + 16) {
                        value_7 = *(uint32 *)(outfit_pack_buffer + value_3 + 20);
                        value_8 = outfit_pack_total_size - value_7;
                        if (outfit_pack_total_size >= value_7 && value_6 <= value_7 && (value_7 & 0x3F) == 0) {
                            value_9 = *(uint32 *)(outfit_pack_buffer + value_3 + 24);
                            value_3 += 16;
                            if (value_9 - 1 < value_8)
                                continue;
                        }
                        goto LABEL_37;
                    }
                    outfit_pack_data = outfit_pack_buffer;
                    goto LABEL_38;
                }
            }
        }
        goto LABEL_37;
    }
    value_1 = -8;
    if (outfit_pack_magic != 827019340 || (uint32)outfit_pack_block_count >= 0x81 ||
        (value_10 = outfit_pack_total_size, (uint32)outfit_pack_total_size > 0xFFFFFFFuLL) ||
        (uint32)outfit_files_int_2c9a08 + 16 * (uint64)(uint32)outfit_pack_block_count > (uint32)outfit_pack_total_size) {
    LABEL_37:
        report_missing_packs_file(value_1);
        goto LABEL_38;
    }
    if ((*(uint64 *)0x9200000728) != 0x3150454B4B434150LL || (*(uint64 *)0x9200000738) < (uint64)(uint32)outfit_pack_total_size ||
        !(uint32)is_valid_pointer((*(uint64 *)0x9200000730))) {
        value_12 = (value_10 + 0x3FFFF) & 0x1FFC0000;
        value_13 = game_9D0100(value_12, 64);
        if (value_13) {
            (*(uint64 *)0x9200000730) = value_13;
            (*(uint64 *)0x9200000738) = value_12;
            (*(uint64 *)0x9200000728) = 0x3150454B4B434150LL;
            outfit_pack_buffer = value_13;
            goto LABEL_38;
        }
        outfit_pack_buffer = 0;
        goto LABEL_36;
    }
    outfit_pack_buffer = (*(uint64 *)0x9200000730);
    if (!(*(uint64 *)0x9200000730)) {
    LABEL_36:
        value_1 = -12;
        goto LABEL_37;
    }
LABEL_38:
    LOW32(current_outfit_pack_buffer) = data_file_error_code;
    outfit_pack_checksum_value = 0;
    if ((uint32)data_file_error_code < 0xFFFFFFEA && data_file_error_code != 0 ||
        (value_14 = 4210689, !_bittest(&value_14, data_file_error_code + 22))) {
        LOW8(current_outfit_pack_buffer) = menu_frame_counter - outfit_pack_request_frame;
        if ((uint32)(menu_frame_counter - outfit_pack_request_frame) < 0x385)
            return (char)current_outfit_pack_buffer;
        clear_packs_error();
        LOW32(current_outfit_pack_buffer) = data_file_error_code;
    }
    LOW8(current_outfit_pack_buffer) = outfit_packs_block != 0 && (uint32)current_outfit_pack_buffer == 0;
    if ((uint8)current_outfit_pack_buffer == 1) {
        LOW8(current_outfit_pack_buffer) = has_data_file_been_requested;
        if (has_data_file_been_requested) {
            if (!int_2c9aac && !HIGH32(current_menu_page) && !HIGH32(current_media_page_state) && !DWORD1(block_2d3a9c)) {
                current_outfit_pack_data = outfit_pack_data;
                current_outfit_pack_magic = &outfit_pack_magic;
                outfit_files_int_2c9a08 = 16;
                current_outfit_pack_buffer = (int *)outfit_pack_buffer;
                if (!outfit_pack_buffer)
                    current_outfit_pack_buffer = &outfit_pack_magic;
                if (!outfit_pack_data) {
                    value_15 = 1342177280;
                    if (!outfit_pack_buffer) {
                        value_16 = 16;
                        goto LABEL_67;
                    }
                    current_outfit_pack_magic = (int *)outfit_pack_buffer;
                    value_16 = 16 * outfit_pack_block_count + 16;
                LABEL_66:
                    outfit_files_int_2c9a08 = value_16;
                LABEL_67:
                    AT(uint32, outfit_packs_block, 4) = 3;
                    AT(uint64, outfit_packs_block, 16) = current_outfit_pack_magic;
                    AT(uint32, outfit_packs_block, 24) = value_16;
                    AT(uint32, outfit_packs_block, 36) = value_15;
                    AT(uint32, outfit_packs_block, 28) = 0;
                    outfit_pack_request_frame = menu_frame_counter;
                    LOW32(current_outfit_pack_buffer) = (AT(uint32, outfit_packs_block, 8) | 1) + 1;
                    outfit_pack_checksum_value = (int)current_outfit_pack_buffer;
                    AT(uint32, outfit_packs_block, 8) = (uint32)current_outfit_pack_buffer;
                    return (char)current_outfit_pack_buffer;
                }
                current_outfit_pack_block_index = outfit_pack_block_index;
                if (outfit_pack_block_index >= 0) {
                LABEL_63:
                    value_17 = 16LL * (uint32)current_outfit_pack_block_index;
                    value_18 = (uint32)(outfit_pack_next_offset + *(uint32 *)(current_outfit_pack_data + value_17 + 20));
                    value_16 = *(uint32 *)(current_outfit_pack_data + value_17 + 24) - outfit_pack_next_offset;
                    pointer_1 = (int *)((char *)current_outfit_pack_buffer + value_18);
                    if (value_16 >= 0x40000)
                        value_16 = 0x40000;
                    value_15 = value_18 | 0x50000000;
                    current_outfit_pack_magic = pointer_1;
                    goto LABEL_66;
                }
                atomic_exchange(&has_data_file_been_requested, 0);
                for (i = 0; i < AT(uint32, current_outfit_pack_data, 4) && current_outfit_pack_block_index < 0; ++i) {
                    if (outfit_pack_block_states[i] == 1) {
                        outfit_pack_block_index = i;
                        outfit_pack_next_offset = 0;
                        current_outfit_pack_block_index = i;
                    } else {
                        current_outfit_pack_block_index = outfit_pack_block_index;
                    }
                    current_outfit_pack_data = outfit_pack_data;
                }
                if (current_outfit_pack_block_index >= 0) {
                    has_data_file_been_requested = 1;
                    goto LABEL_63;
                }
            }
        }
    }
    return (char)current_outfit_pack_buffer;
}

// Returns the shared pack loading block if its mark is right.
int64 get_outfit_packs_block(void) {
    int64 result;

    result = 0;
    if ((*(uint64 *)0x9200000800) && (*(uint64 *)0x9200000800) != -64632) {
        result = 0;
        if (*(uint32 *)((*(uint64 *)0x9200000800) + 64632LL) == 827212104)
            return (*(uint64 *)0x9200000800) + 64632LL;
    }
    return result;
}

// Stores the error and logs that packs.bin could not be read.
int64 report_missing_packs_file(int arg_1) {
    data_file_error_code = arg_1;
    outfit_pack_request_frame = menu_frame_counter;
    ++game_native_call_count;
    return write_log_line("packs: no packs.bin (errno %d)", -arg_1);
}

// Resets the pack loading error and retry count.
void clear_packs_error(void) {
    data_file_error_code = 0;
    outfit_pack_error_code = 0;
}

// ============================================================================
//  Loading Assets
// ============================================================================

// Asks the game to load one asset when the flag says so.
int64 request_model_asset(int64 arg_1, int arg_2) {
    uint64 buffer_1[2];

    buffer_1[0] = arg_1;
    buffer_1[1] = 4278387716LL;
    if (arg_2)
        return start_asset_request(buffer_1);
    game_2EEE7D0(buffer_1);
    return 1;
}

// Releases one asset request and clears its record.
int64 release_asset_request(int64 arg_1) {
    int64 value_1, result, text;
    uint8 buffer_1[32];

    if (AT(uint32, arg_1, 20)) {
        value_1 = AT(uint32, arg_1, 16);
        memset(buffer_1, 0, sizeof(buffer_1));
        text = value_1;
        result = call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &text, 1u, buffer_1);
    } else if (*(uint64 *)arg_1) {
        result = game_2EEE7D0(arg_1);
    }
    AT(uint64, arg_1, 16) = 0;
    *(uint128 *)arg_1 = 0u;
    return result;
}

// Calls the game's loader for one asset request.
int64 start_asset_request(int64 arg_1) {
    int64 value_1, value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    return game_1D07E80(arg_1, 0, &outfit_files_data_2de9e0, value_1, value_2, value_3, 0.0, 0, 0, 0, 0, 0, 0, 0, 0) != 0;
}

// Reads an outfit's record and name from the data file.
int64 get_outfit_data_record(uint32 arg_1, uint64 *pointer_1, uint32 *pointer_2) {
    int64 data_table_record;
    uint32 value_1, value_2;
    uint64 *data_table_record_2;
    uint32 buffer_1[5];

    data_table_record = get_data_table_record(0xAu, arg_1, buffer_1);
    if (!data_table_record)
        return (uint32) - (buffer_1[0] == 1);
    value_1 = AT(uint32, data_table_record, 4);
    if (pointer_2)
        *pointer_2 = value_1;
    value_2 = 1;
    if (pointer_1) {
        data_table_record_2 = (uint64 *)get_data_table_record(0xBu, HIGH16(value_1), buffer_1);
        if (data_table_record_2) {
            *pointer_1 = *data_table_record_2;
            return value_2;
        }
        return (uint32) - (buffer_1[0] == 1);
    }
    return value_2;
}

// Keeps the assets of a ped slot loaded, up to twelve.
int64 hold_outfit_assets(uint32 arg_1, int64 text, int64 arg_2, int arg_3) {
    uint64 value_1, value_8, value_10, value_11;
    int64 value_2, value_3, value_4, value_5, i, value_6, value_7, value_9, value_12, value_13, value_14, result, value_17, value_18;
    int64 value_19, value_20, value_21, value_22, value_23;
    bool j;
    int value_15, value_16;
    char *text_1;
    uint64 buffer_1[12];
    uint64 *pointer_1;

    value_1 = (uint32)arg_2;
    value_2 = 0;
    LOW32(value_23) = arg_3;
    value_22 = arg_2;
    text_1 = (char *)&data_2dfc20 + 96 * arg_1;
    while (value_2 != value_1) {
        value_3 = *(uint64 *)(text + 8 * value_2);
        value_4 = 0;
        while (value_4 != 12) {
            if (*(uint64 *)&text_1[8 * value_4++] == value_3)
                goto LABEL_8;
        }
        request_model_asset(value_3, 1);
    LABEL_8:
        ++value_2;
    }
    value_5 = 0;
    for (i = 0;; ++i) {
        value_6 = (int)value_5;
        if (i == 12)
            break;
        value_7 = *(uint64 *)&text_1[8 * i];
        value_8 = 0;
        for (j = 0; value_8 < value_1 && !j; j = value_7 == *(uint64 *)(text + 8 * value_8++))
            ;
        if (j || (uint32)value_23 == 0 || value_7 == 0) {
            if (!j && value_7 != 0)
                request_model_asset(value_7, 0);
        } else {
            value_5 = (uint32)(value_5 + 1);
            buffer_1[value_6] = value_7;
        }
    }
    value_9 = 12;
    if ((int)value_5 + (int)value_22 >= 13)
        value_9 = (uint32)(value_5 + value_22);
    value_10 = 0;
    value_20 = value_5;
    value_11 = (uint32)(value_9 - 12);
    value_21 = value_9;
    value_12 = (uint32)value_5 & ~((int)value_5 >> 31);
    value_23 = value_12;
    pointer_1 = &buffer_1[-value_11];
    while (value_12 != value_10) {
        value_13 = buffer_1[value_10];
        if (value_10 >= value_11) {
            pointer_1[value_10] = value_13;
        } else {
            value_14 = value_6;
            request_model_asset(value_13, 0);
            value_12 = value_23;
            LOW32(value_5) = value_20;
            value_6 = value_14;
        }
        ++value_10;
    }
    value_15 = value_5 - value_11;
    result = value_15;
    value_16 = value_15 + value_22;
    value_17 = 0;
    value_18 = text + 8LL * (uint32)value_21 - 8 * value_6 - 96;
    while (value_17 != 12) {
        if (value_17 >= result) {
            if (value_17 >= value_16)
                value_19 = 0;
            else
                value_19 = *(uint64 *)(value_18 + 8 * value_17);
        } else {
            value_19 = buffer_1[value_17];
        }
        *(uint64 *)&text_1[8 * value_17++] = value_19;
    }
    return result;
}

// Keeps one appearance pack per category loaded.
char pin_appearance_pack(int item_category_hash, int64 arg_1) {
    int value_1, value_3;
    int64 value_2, value_4, value_5, current_appearance_pack_table_2;
    char result;
    uint32 *current_appearance_pack_table;

    value_1 = -1;
    value_2 = 0;
    current_appearance_pack_table = (uint32 *)appearance_pack_table;
    while (value_2 != 16) {
        if (*current_appearance_pack_table == item_category_hash)
            goto LABEL_10;
        value_3 = value_1;
        if (!*current_appearance_pack_table)
            value_3 = value_2;
        if (value_1 < 0)
            value_1 = value_3;
        ++value_2;
        current_appearance_pack_table += 4;
    }
    LOW32(value_2) = value_1 & ~(value_1 >> 31);
LABEL_10:
    value_4 = 16LL * (uint32)value_2;
    value_5 = *(uint64 *)(appearance_pack_table + value_4 + 8);
    result = value_5 == arg_1;
    if (value_5 != arg_1 || AT(uint32, appearance_pack_table, value_4) != item_category_hash) {
        if (value_5)
            request_model_asset(value_5, 0);
        request_model_asset(arg_1, 1);
        current_appearance_pack_table_2 = appearance_pack_table;
        AT(uint32, appearance_pack_table, value_4) = item_category_hash;
        *(uint64 *)(current_appearance_pack_table_2 + value_4 + 8) = arg_1;
        return write_log_line("item load: appearance pack pinned (cat %x, %x)", item_category_hash, arg_1);
    }
    return result;
}

// Asks by native whether one asset is loaded.
int64 is_asset_loaded(int64 arg_1) {
    uint8 buffer_1[32];
    uint64 buffer_2[4];

    buffer_2[0] = arg_1;
    buffer_2[1] = 4278387716LL;
    memset(buffer_1, 0, sizeof(buffer_1));
    call_native_guarded(NATIVE_HAS_OUTFIT_REQUEST_LOADED, buffer_2, 2u, buffer_1);
    return buffer_1[0] & 1;
}

// Gathers the assets that a list of items needs.
int64 collect_item_asset_needs(int64 arg_1, int arg_2, int64 arg_3, int64 arg_4) {
    int64 game_global_pointer, value_2, value_3, i, value_4, j, k, result, value_6, value_7, value_8, value_13, n, value_14;
    int64 value_17, ii, value_19, value_20, value_22, value_23, value_24, value_26, value_27, value_28, m;
    int value_1, value_12, value_15, value_18;
    uint32 value_5, value_9, value_11, value_29;
    uint8 is_valid;
    uint64 value_10, value_16, value_25;
    int32 value_21;
    uint32 *pointer_1;
    Vec256 *pointer_2;
    uint32 *pointer_3;
    int8 *pointer_4;
    uint32 buffer_1[322];
    Vec256 *pointer_5;

    value_28 = arg_1;
    value_27 = arg_4;
    pointer_5 = (Vec256 *)arg_3;
    game_global_pointer = read_game_global_pointer(GAME_E95FB70);
    value_1 = 0;
    if (game_global_pointer) {
        value_2 = AT(uint64, game_global_pointer, 16);
        value_3 = AT(uint64, game_global_pointer, 32);
        value_29 = AT(uint32, game_global_pointer, 24);
    } else {
        value_3 = 0;
        value_2 = 0;
        value_29 = 0;
    }
    pointer_1 = buffer_1;
    for (i = 256; i; --i)
        *pointer_1++ = 0;
    value_26 = arg_2 & (uint32) ~(arg_2 >> 31);
    value_4 = value_28;
    for (j = 0; j != value_26; ++j) {
        for (k = 0; k != 4; ++k) {
            value_5 = *(uint32 *)(value_4 + 4 * k);
            if (!value_5)
                break;
            value_1 = 1;
            buffer_1[(uint8)(value_5 >> 5)] |= 1 << value_5;
        }
        value_4 += 16;
    }
    result = (int64)memset(pointer_5, 0, 16LL * arg_2);
    if (value_1) {
        result = is_valid_pointer(value_2);
        if ((uint32)result) {
            if (value_29 <= 0x10000) {
                for (m = 0;; m = (uint32)(m + 1)) {
                    result = is_valid_pointer(value_3);
                    if (!(uint32)result)
                        break;
                    result = m;
                    if ((uint32)m >= value_29)
                        break;
                    value_6 = 0;
                    value_24 = value_3;
                    while (value_6 != 16) {
                        value_23 = value_6;
                        value_7 = 80LL * *(uint32 *)(value_3 + 12 * value_6 + 20);
                        if (AT(char, value_3, value_6) >= 0 && (value_8 = *(uint64 *)(value_2 + value_7 + 64)) != 0) {
                            value_9 = *(uint32 *)(value_2 + value_7 + 60);
                        } else {
                            value_8 = 0;
                            value_9 = 0;
                        }
                        is_valid = is_valid_pointer(value_8 & 0xFFFFFFFFFFFFFFFBLL);
                        value_10 = 0;
                        value_11 = 0;
                        while (1) {
                            value_25 = value_11;
                            if (((value_10 < value_9) & is_valid & (value_9 < 0x100)) == 0)
                                break;
                            value_12 = buffer_1[(uint8)(*(uint32 *)(value_8 + 8 * value_10) >> 5)];
                            if (_bittest(&value_12, *(uint32 *)(value_8 + 8 * value_10))) {
                                ++value_11;
                                *((uint8 *)&buffer_1[256] + value_25) = value_10;
                            }
                            ++value_10;
                        }
                        if (value_11) {
                            value_13 = value_27;
                            pointer_2 = pointer_5;
                            for (n = 0; n != value_26; n = value_22 + 1) {
                                value_22 = n;
                                value_14 = 16 * n;
                                value_15 = 0;
                                value_16 = 0;
                                pointer_3 = (uint32 *)(value_28 + value_14);
                                value_17 = value_14 + value_27;
                                pointer_4 = &pointer_5->m256i_i8[value_14];
                                while (!value_15 && *pointer_3 && value_16 < value_25) {
                                    value_15 = 0;
                                    for (ii = 0; ii != 4; ++ii) {
                                        if (value_15)
                                            break;
                                        value_18 = pointer_3[ii];
                                        if (!value_18)
                                            break;
                                        value_15 = 0;
                                        if (*(uint32 *)(value_8 + 8LL * *((uint8 *)&buffer_1[256] + value_16)) == value_18) {
                                            if (*((uint32 *)pointer_4 + 3) && AT(uint32, value_17, 12) <= value_9) {
                                                value_15 = 1;
                                                break;
                                            }
                                            value_19 = 3;
                                            while (1) {
                                                value_20 = value_19;
                                                if (value_19-- == 0)
                                                    break;
                                                value_21 = pointer_2->m256i_i32[value_19];
                                                if (value_21) {
                                                    if (*(uint32 *)(value_13 + 4 * value_19) <= value_9)
                                                        break;
                                                    pointer_2->m256i_i32[value_20] = value_21;
                                                    *(uint32 *)(value_13 + 4 * value_20) = *(uint32 *)(value_13 + 4 * value_19);
                                                }
                                            }
                                            pointer_2->m256i_i32[value_20] = AT(uint32, value_2, value_7);
                                            *(uint32 *)(value_13 + 4 * value_20) = value_9;
                                            value_15 = 1;
                                        }
                                    }
                                    ++value_16;
                                }
                                pointer_2 = (Vec256 *)((char *)pointer_2 + 16);
                                value_13 += 16;
                            }
                        }
                        value_3 = value_24;
                        value_6 = value_23 + 1;
                    }
                    value_3 += 208;
                }
            }
        }
    }
    return result;
}

// Asks by native whether an asset with its variant is loaded.
int64 is_appearance_asset_ready(int64 text) {
    int64 value_1;
    uint8 buffer_1[32];
    uint64 buffer_2[4];

    buffer_2[0] = *(uint64 *)text;
    value_1 = AT(uint32, text, 8);
    memset(buffer_1, 0, sizeof(buffer_1));
    buffer_2[1] = value_1;
    call_native_guarded(NATIVE_HAS_OUTFIT_REQUEST_LOADED, buffer_2, 2u, buffer_1);
    return buffer_1[0] & 1;
}

// Retires queued asset requests whose loading is done.
int64 release_finished_asset_requests(void) {
    int64 value_1, result, value_2, value_5;
    uint64 value_3, value_4;
    int128 wide_1, wide_2, wide_3;
    Vec256 vector_1;
    uint8 *pointer_1;
    uint64 buffer_1[6];

    value_1 = 0;
    result = outfit_files_int_2e21c0 & 0x3F;
    value_2 = 56 * result;
    ++outfit_files_int_2e21c0;
    while (value_1 != 3584) {
        result = cached_entry_queue;
        value_3 = AT(uint64, cached_entry_queue, value_1);
        if ((uint32)value_3) {
            value_4 = HIGH32(value_3);
            if (!HIGH32(value_3) || value_2 == value_1 && !*(uint8 *)(cached_entry_queue + value_1 + 8)) {
                buffer_1[0] = 0xFFFFFFFF00000000LL;
                pointer_1 = (uint8 *)game_3D1DC90(buffer_1, value_3);
                result = copy_text_escaping_markup(&vector_1, 48, pointer_1);
                if (!value_4 || LOW8(vector_1.m256_f32[0])) {
                    wide_2 = *(uint128 *)&vector_1.m256_f32[4];
                    wide_1 = *(uint128 *)vector_1.m256_f32;
                    value_5 = cached_entry_queue + value_1;
                    AT(uint128, value_5, 24) = *(uint128 *)&vector_1.m256_f32[4];
                    AT(uint128, value_5, 40) = wide_3;
                    AT(uint128, value_5, 8) = wide_1;
                    AT(uint128, value_5, 24) = wide_2;
                    if (value_4) {
                        result = *(uint64 *)value_5;
                        if (*(uint64 *)value_5 != value_3)
                            goto LABEL_15;
                    LABEL_14:
                        have_assets_finished = 1;
                        goto LABEL_15;
                    }
                    result = atomic_compare_exchange((volatile int64 *)value_5, value_3 | 0x100000000LL, value_3);
                    if (value_3 == result)
                        goto LABEL_14;
                }
            }
        }
    LABEL_15:
        value_1 += 56;
    }
    return result;
}

// Reads an item row from the data file and requests its asset. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
int64 resolve_item_from_data(int64 arg_1, int64 arg_2, int64 *pointer_1) {
    int64 value_4, value_5, value_6, value_8, value_9, value_11, ready_outfit_list, i, value_12;
    uint32 value_1, value_2;
    uint64 value_3;
    int value_7, value_10;
    bool is_valid;
    uint32 *data_table_record;
    char *text_1;
    char *text_2;
    uint64 buffer_1[6];

    value_1 = arg_1 - 1;
    value_2 = 0;
    if ((uint32)(arg_1 - 1) <= 0x571 && outfit_changer_model_group == value_1 >= 0x221) {
        data_table_record = (uint32 *)get_data_table_record(0x11u, value_1, buffer_1);
        if (data_table_record) {
            value_3 = *data_table_record;
            value_4 = data_table_record[1];
            HIGH32(buffer_1[0]) = 0;
            value_5 = 0;
            value_6 = *((uint16 *)data_table_record + 10);
            while (value_5 != 3) {
                *(uint32 *)(arg_2 + 4 * value_5) = data_table_record[value_5 + 2];
                ++value_5;
            }
            if (HIGH32(arg_1) == 4) {
                value_7 = AT(uint32, arg_2, 4);
                value_2 = 0;
                if ((uint32)outfit_changer_model_group < 2uLL && value_7 != 0) {
                    value_8 = (uint32)outfit_changer_model_group + 8LL;
                    value_2 = 0;
                    text_1 = (char *)&data_26bca0 + 96 * (uint32)outfit_changer_model_group + 4;
                    value_9 = 1;
                    while (--value_8) {
                        text_2 = text_1;
                        if ((uint32)arg_1 == *((uint16 *)text_1 - 2)) {
                            value_9 = 0;
                        LABEL_16:
                            if (*(uint32 *)&text_2[4 * value_9] != value_7)
                                return value_2;
                            goto LABEL_17;
                        }
                        value_10 = *((uint16 *)text_1 - 1);
                        text_1 += 12;
                        if ((uint32)arg_1 == value_10)
                            goto LABEL_16;
                    }
                }
            } else {
            LABEL_17:
                value_2 = 0;
                if ((uint32)(value_6 - 2) <= 0x9B9) {
                    if ((uint32)value_4) {
                        value_11 = value_4;
                        if (!(uint32)is_model_allowed(value_3) &&
                            *(uint32 *)(local_player_slot_table + 12 * value_6 + 8) == (uint32)value_3) {
                            ready_outfit_list = get_ready_outfit_list(value_3, (uint32 *)buffer_1 + 1);
                            is_valid = (uint32)is_valid_pointer(ready_outfit_list) == 0;
                            if (!is_valid && HIGH32(buffer_1[0]) < 0x141) {
                                value_2 = 0;
                                for (i = 0; 32LL * HIGH32(buffer_1[0]) + 32 != i + 32; i += 32) {
                                    is_valid = *(uint32 *)(ready_outfit_list + ((uint32)i & 0xFFFFFFE0)) == (uint32)value_11;
                                    if (is_valid) {
                                        value_12 = value_11 | (value_3 << 32);
                                        *pointer_1 = value_12;
                                        value_2 = 1;
                                        request_model_asset(value_12, 1);
                                        return value_2;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        } else {
            return (uint32) - (LOW32(buffer_1[0]) == 1);
        }
    }
    return value_2;
}

// Stores a request and clears it if the load cannot start.
int64 request_asset_into_record(int64 arg_1, int64 arg_2, int arg_3) {
    *(uint64 *)arg_1 = arg_2;
    AT(uint32, arg_1, 8) = arg_3;
    if (start_asset_request(arg_1))
        return 1;
    *(uint64 *)arg_1 = 0;
    return 0;
}

// Waits for an asset and falls back to another variant.
int64 wait_for_asset_variant(int64 text, uint32 *pointer_1) {
    int64 result;
    uint32 value_1, value_2, value_3;
    int value_4;
    uint128 buffer_1[3];

    if ((uint32)is_appearance_asset_ready(text)) {
        *pointer_1 = 0;
        return 1;
    }
    result = 0;
    if (AT(uint8, text, 10) << 16 == 983040) {
        buffer_1[0] = *(uint128 *)text;
        value_1 = DWORD2(buffer_1[0]) & 0xFFF3FFFF;
        DWORD2(buffer_1[0]) &= 0xFFF3FFFF;
        if ((uint32)is_appearance_asset_ready(buffer_1)) {
            value_2 = (*pointer_1)++;
            value_3 = 30;
            if (!is_frame_rate_high)
                value_3 = 15;
            result = 0;
            if (value_2 >= value_3) {
                value_4 = value_1 | 0x40000;
                DWORD2(buffer_1[0]) = value_1 | 0x40000;
                if (!(uint32)is_appearance_asset_ready(buffer_1))
                    value_4 = value_1;
                AT(uint32, text, 8) = value_4;
                return 1;
            }
        } else {
            *pointer_1 = 0;
            return 0;
        }
    }
    return result;
}

// Asks by native whether every component of a model group is loaded.
int64 are_model_components_ready(uint32 arg_1, int arg_2, int64 arg_3) {
    int64 value_1, value_2, value_3, value_4, value_5, value_8;
    int value_6, value_7;
    uint32 *item_list;
    uint64 buffer_1[4];
    uint64 buffer_2[3];

    value_6 = arg_2;
    item_list = get_look_item_list((uint32 *)&value_6, &value_7);
    value_1 = arg_3 << 32;
    buffer_2[0] = arg_1;
    memset(buffer_1, 0, sizeof(buffer_1));
    value_8 = value_7;
    value_2 = (uint32)value_8 & ~((int)value_8 >> 31);
    value_3 = 0;
    do {
        value_4 = value_3;
        if (value_2 == value_3)
            break;
        value_5 = item_list[value_3];
        buffer_1[0] = 0;
        buffer_2[1] = value_1 | value_5;
        call_native_guarded(NATIVE_INSERT_OUTFIT_COLLECTION_ITEM, buffer_2, 2u, buffer_1);
        value_3 = value_4 + 1;
    } while ((buffer_1[0] & 1) != 0);
    return value_4 >= value_8;
}

// ============================================================================
//  Saved Presets
// ============================================================================

// Reads a ped's worn items and tags and stores them in one preset slot.
int64 store_outfit_preset_slot(int64 text, int64 arg_1) {
    int capture_ped_appearance_2, capture_ped_appearance_3, save_outfit_tag_maps_2, value_2, value_3, value_4, value_5,
        capture_ped_appearance_4, value_7;
    char value_1;
    uint32 value_6;
    int64 ped_model_key, current_captured_outfit_buffer, ped_model_key_2, current_captured_outfit_header, ped_model_key_3;
    Vec256 vector_1;
    int *pointer_1;

    memset(&vector_1, 0, sizeof(vector_1));
    capture_ped_appearance_2 = capture_ped_appearance((int128 *)text);
    if (capture_ped_appearance_2 < 0) {
        return 0;
    } else {
        capture_ped_appearance_3 = capture_ped_appearance_2;
        value_1 = 1;
        if (AT(uint32, ped_appearance_data, 108) && (pointer_1 = *(int **)(ped_appearance_data + 112)) != 0) {
            value_1 = 0;
            value_7 = *pointer_1;
        } else {
            pointer_1 = 0;
            value_7 = 0;
        }
        ped_model_key_3 = get_ped_model_key((uint64 *)text);
        save_outfit_tag_maps_2 = save_outfit_tag_maps(ped_appearance_data, capture_ped_appearance_3);
        value_2 = save_outfit_tag_maps_2 - capture_ped_appearance_3;
        if (value_1) {
            value_3 = 0;
            value_4 = 0;
            value_5 = 0;
        } else {
            value_4 = *pointer_1;
            value_3 = pointer_1[1];
            value_5 = pointer_1[2];
        }
        capture_ped_appearance_4 = capture_ped_appearance_3;
        ped_model_key = ped_model_key_3;
        value_6 = 0;
        write_log_line("outfits: slot %d = %d items + %d tag pairs (maps %d / %d keys), base %x/%x/%x, model %x", arg_1,
                       capture_ped_appearance_4, value_2, AT(uint16, ped_appearance_data, 40), AT(uint16, ped_appearance_data, 64), value_4,
                       value_3, value_5, ped_model_key_3);
        current_captured_outfit_header = (uint32)captured_outfit_header;
        call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &current_captured_outfit_header, 1u, &vector_1);
        if ((int)arg_1 > 30) {
            if ((uint32)arg_1 == 31)
                current_captured_outfit_buffer = captured_outfit_buffer;
            else
                current_captured_outfit_buffer = outfit_preset_records + 2056LL * (uint32)arg_1 - 65792;
            ped_model_key_2 = ped_model_key_3;
            memcpy((uint128 *)(current_captured_outfit_buffer + 16), (char *)outfit_work_buffer, 8LL * save_outfit_tag_maps_2);
            *(uint64 *)current_captured_outfit_buffer = ped_model_key_2;
            AT(uint16, current_captured_outfit_buffer, 10) = save_outfit_tag_maps_2;
            goto LABEL_17;
        }
        if ((uint32)write_preset_slot_pairs(arg_1, ped_model_key, save_outfit_tag_maps_2)) {
            current_captured_outfit_buffer = outfit_config_data + 16LL * (int)arg_1 + 16;
        LABEL_17:
            value_6 = 1;
            AT(uint32, current_captured_outfit_buffer, 12) = value_7;
        }
    }
    return value_6;
}

// Compacts the preset pool and writes a slot's item pairs, logging when the file is full.
int64 write_preset_slot_pairs(int arg_1, int64 arg_2, int arg_3) {
    int64 current_outfit_config_data, value_1, value_8, value_9, value_11, value_13, value_14, current_outfit_work_buffer, value_15;
    int value_2, value_16;
    uint64 value_3, value_6;
    uint32 value_4, value_5, value_7, value_10;
    uint16 value_12;

    current_outfit_config_data = outfit_config_data;
    value_1 = 16LL * arg_1;
    value_2 = *(uint16 *)(outfit_config_data + value_1 + 26);
    value_3 = AT(uint32, outfit_config_data, 8);
    if ((uint32)(value_3 + arg_3 - value_2) < 0x681) {
        value_5 = *(uint16 *)(outfit_config_data + value_1 + 24);
        value_6 = value_2 + value_5;
        value_7 = value_5;
        while (value_6 < value_3) {
            value_8 = *(uint64 *)(current_outfit_config_data + 8 * value_6 + 3072);
            value_9 = value_7;
            ++value_6;
            ++value_7;
            *(uint64 *)(current_outfit_config_data + 8 * value_9 + 3072) = value_8;
        }
        value_10 = value_3 - value_2;
        value_11 = 0;
        AT(uint32, current_outfit_config_data, 8) = value_10;
        while (value_11 != 496) {
            value_12 = *(uint16 *)(current_outfit_config_data + value_11 + 24);
            if (value_12 > (uint16)value_5)
                *(uint16 *)(current_outfit_config_data + value_11 + 24) = value_12 - value_2;
            value_11 += 16;
        }
        value_13 = 0;
        if (!arg_3)
            arg_2 = 0;
        *(uint64 *)(current_outfit_config_data + value_1 + 16) = arg_2;
        value_14 = 0;
        *(uint16 *)(current_outfit_config_data + value_1 + 24) = value_10;
        *(uint16 *)(current_outfit_config_data + value_1 + 26) = arg_3;
        if (arg_3 > 0)
            value_14 = (uint32)arg_3;
        *(uint32 *)(current_outfit_config_data + value_1 + 28) = 0;
        current_outfit_work_buffer = outfit_work_buffer;
        value_4 = 1;
        while (value_14 != value_13) {
            value_15 = value_10++;
            *(uint32 *)(current_outfit_config_data + 8 * value_15 + 3072) = *(uint32 *)(current_outfit_work_buffer + 8 * value_13);
            value_16 = *(uint32 *)(current_outfit_work_buffer + 8 * value_13++ + 4);
            *(uint32 *)(current_outfit_config_data + 8 * value_15 + 3076) = value_16;
            AT(uint32, current_outfit_config_data, 8) = value_10;
        }
    } else {
        value_4 = 0;
        write_log_line("outfits: presets file full: slot %d needs %d pairs, %d of %d used", arg_1, arg_3, value_3, 1664);
        has_preset_slot_pairs = 1;
    }
    return value_4;
}

// Stores the player's current look in a preset slot when it is empty or for another model.
void save_default_player_outfit(void) {
    uint32 protagonist_index;
    int64 value_1, value_2;
    int value_3;
    int128 model_hash[2];

    if (!(uint32)outfit_request_countdown) {
        if ((uint32)get_player_position(model_hash, &value_3)) {
            protagonist_index = get_protagonist_index_fccd6(model_hash);
            value_1 = 2056LL * protagonist_index;
            if (!*(uint16 *)(outfit_preset_records + value_1 + 10) ||
                (value_2 = AT(uint64, value_1, outfit_preset_records), value_2 != get_ped_model_key(model_hash)))
                save_player_outfit_slot(protagonist_index | 0x20);
        }
    }
}

// Stores the player's current outfit in the given preset slot.
int64 save_player_outfit_slot(uint32 arg_1) {
    uint8 buffer_1[12];
    int128 model_hash[2];

    if ((uint32)get_player_position(model_hash, buffer_1))
        return store_outfit_preset_slot(model_hash, arg_1);
    else
        return 0;
}

// Writes the outfit presets file, or hands it to the loader, and shows the result.
int64 save_outfits_config(void) {
    int64 current_outfit_config_data, loader_file_channel;
    int value_1, value_2;
    char *text;
    uint8 *text_2;

    current_outfit_config_data = outfit_config_data;
    *(uint64 *)outfit_config_data = 0x1F000431464F4CLL;
    value_1 = AT(uint32, current_outfit_config_data, 8);
    value_2 = 8 * value_1 + 3072;
    AT(uint32, current_outfit_config_data, 12) = compute_fnv1a_checksum(current_outfit_config_data + 16, 8 * value_1 + 3056);
    loader_file_channel = get_loader_file_channel();
    if (loader_file_channel) {
        post_outfit_file_request(loader_file_channel, 2, value_2);
        text = "saving...";
    } else if (get_old_loader_block()) {
        text = "loader update needed: kept until restart";
    } else {
        text = "saved";
        if ((int)write_file_atomically("/data/leonida/config/outfits.cfg", current_outfit_config_data, value_2) < 0)
            text = "write error";
    }
    text_2 = translate_text(text);
    return set_outfit_status_text(text_2);
}

// Validates and upgrades loaded preset data and shows the status.
int64 load_outfit_presets_data(int arg_1) {
    int64 current_outfit_config_data, value_5, i, value_9, value_10, value_11, value_14;
    int16 value_1;
    int value_2, value_4, value_6, value_15;
    uint32 value_3, value_7, value_8, value_12, value_13;
    uint32 *current_outfit_config_data_2;
    char *text;
    uint32 *current_outfit_config_data_3;
    uint8 *text_2;

    current_outfit_config_data = outfit_config_data;
    value_1 = AT(uint16, outfit_config_data, 4);
    value_2 = 230;
    if (value_1 == 2)
        value_2 = 32;
    value_3 = 0;
    value_4 = 3072;
    if (value_1 != 1)
        value_3 = value_2;
    if (value_1 != 4)
        value_4 = 8 * value_3 + 352;
    if (arg_1 >= value_4) {
        if ((uint16)(value_1 - 5) < 0xFFFCu || *(uint32 *)outfit_config_data != 826691404)
            goto LABEL_34;
        value_6 = 21;
        if (value_1 == 4)
            value_6 = 31;
        if (value_6 != AT(uint16, outfit_config_data, 6))
            goto LABEL_34;
        value_7 = AT(uint32, outfit_config_data, 8);
        value_8 = 1024;
        if (value_1 == 4)
            value_8 = 1664;
        if (value_7 <= value_8 && arg_1 == value_4 + 8 * value_7 &&
            (value_15 = AT(uint32, outfit_config_data, 8),
             (uint32)compute_fnv1a_checksum(outfit_config_data + 16, arg_1 - 16) == AT(uint32, current_outfit_config_data, 12))) {
            if (value_1 != 4) {
                move_preset_bytes_up(0xC00u, 8 * value_3 + 352, 8 * value_15);
                move_preset_bytes_up(0x200u, 0x160u, 8 * value_3);
                AT(uint128, current_outfit_config_data, 496) = AT(uint128, current_outfit_config_data, 336);
                AT(uint128, current_outfit_config_data, 368) = 0u;
                AT(uint128, current_outfit_config_data, 384) = 0u;
                AT(uint128, current_outfit_config_data, 400) = 0u;
                AT(uint128, current_outfit_config_data, 416) = 0u;
                AT(uint128, current_outfit_config_data, 432) = 0u;
                AT(uint128, current_outfit_config_data, 448) = 0u;
                AT(uint128, current_outfit_config_data, 464) = 0u;
                AT(uint128, current_outfit_config_data, 480) = 0u;
                AT(uint128, current_outfit_config_data, 336) = 0u;
                AT(uint128, current_outfit_config_data, 352) = 0u;
                memset((Vec256 *)(current_outfit_config_data + 8LL * value_3 + 512), 0, 1840 - 8 * value_3);
                memset((void *)(current_outfit_config_data + 2352), 0, 0x2D0u);
                AT(uint32, current_outfit_config_data, 4) = 2031620;
            }
            for (i = 0; i != 230; ++i) {
                if (!*(uint64 *)(current_outfit_config_data + 8 * i + 512)) {
                    value_9 = i;
                    while (value_9 != 229) {
                        if (*(uint64 *)(current_outfit_config_data + 8 * value_9++ + 520) != 0)
                            goto LABEL_8;
                    }
                }
            }
            value_11 = 0;
            while (value_11 != 496) {
                value_12 = *(uint16 *)(current_outfit_config_data + value_11 + 26);
                if (value_12 <= 0xFF) {
                    value_13 = *(uint16 *)(current_outfit_config_data + value_11 + 24) + value_12;
                    value_11 += 16;
                    if (value_13 <= AT(uint32, current_outfit_config_data, 8))
                        continue;
                }
                goto LABEL_8;
            }
            value_14 = 0;
            text = "loaded";
            while (value_14 != 720) {
                *(uint8 *)(current_outfit_config_data + value_14 + 2375) = 0;
                value_14 += 24;
            }
        } else {
        LABEL_34:
            value_10 = 768;
            current_outfit_config_data_3 = (uint32 *)current_outfit_config_data;
            while (value_10) {
                *current_outfit_config_data_3++ = 0;
                --value_10;
            }
            text = "damaged file, not used";
        }
    } else {
    LABEL_8:
        value_5 = 768;
        current_outfit_config_data_2 = (uint32 *)current_outfit_config_data;
        while (value_5) {
            *current_outfit_config_data_2++ = 0;
            --value_5;
        }
        text = "no presets saved yet";
        if (arg_1 > 0)
            text = "damaged file, not used";
    }
    text_2 = translate_text(text);
    return set_outfit_status_text(text_2);
}

// Stores the outfit file status text and redraws.
int64 set_outfit_status_text(int64 text) {
    int64 result;

    result = (int64)copy_utf8_string(&outfit_files_data_2e2680, &outfit_status_text_size, text);
    ++game_native_call_count;
    return result;
}

// Copies a block within the preset buffer from high to low address order.
int64 move_preset_bytes_up(uint32 arg_1, uint32 arg_2, int arg_3) {
    int64 result, value_1, value_2;

    result = arg_3;
    value_1 = arg_1 + outfit_config_data - 1;
    value_2 = arg_2 + outfit_config_data - 1;
    while (result > 0) {
        AT(uint8, value_1, result) = AT(uint8, value_2, result);
        --result;
    }
    return result;
}

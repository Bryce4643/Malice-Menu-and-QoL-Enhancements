// ============================================================================
//  Menu Search
//  Searching all of the menu's options and jumping to a result.
//
//  In this file:
//    Searching                                    5
//    Matching Text                                6
// ============================================================================

#include "functions.h"

// ============================================================================
//  Searching
// ============================================================================

// Counts entries of one kind across the search result groups.
int64 count_search_matches(uint32 arg_1) {
    int64 saved_item_count, i;
    uint32 value_1;

    saved_item_count = (uint32)get_saved_item_count();
    value_1 = 0;
    for (i = favorite_vehicle_list + 16; saved_item_count-- != 0; i += 32)
        value_1 += is_saved_item_of_kind(i, arg_1);
    return value_1;
}

// Walks menu pages and collects up to 120 options that match the typed search text.
uint32 *build_menu_search_results(int64 arg_1, uint32 arg_2, int64 arg_3) {
    int64 value_1, value_8, value_15, value_16, i, value_20;
    uint32 value_2, value_10, value_11, value_24;
    bool value_3;
    int value_4, page_row_count, value_5, value_7, value_9, page_row_count_2, value_14, value_21, value_22, value_23;
    int64 value_6;
    char value_12, value_17, value_19;
    uint8 value_13, value_18;
    char *thread_text_buffer;
    uint8 *text;
    uint8 *text_2;
    uint32 *result;
    char *text_3;
    uint8 buffer_1[256];
    char *buffer_2[25];
    char buffer_3[16];
    uint32 *pointer_1;
    uint8 *text_4;
    uint32 *pointer_2;
    uint8 *pointer_3;

    value_1 = 0;
    pointer_3 = (uint8 *)arg_3;
    value_24 = arg_2;
    AT(uint128, arg_1, 1504) = 0u;
    AT(uint32, arg_1, 1520) = arg_2;
    while (value_1 != 256)
        *(uint16 *)(arg_1 + 2 * value_1++) = -1;
    thread_text_buffer = get_thread_text_buffer();
    value_2 = 0;
    value_3 = pointer_3 == 0;
    value_4 = 0;
    *(uint32 *)thread_text_buffer = 1;
    if (!value_3) {
        page_row_count = get_page_row_count(value_24);
        value_4 = page_row_count & ~(page_row_count >> 31);
    }
    while (value_4 != value_2) {
        if ((uint32)get_page_row(value_24, value_2, &value_17, buffer_2) && is_option_selectable(&value_17)) {
            text = translate_text(text_4);
            if (!text) {
                LOW32(value_6) = 0;
            LABEL_19:
                AT(uint32, arg_1, 1516) |= value_6;
                goto LABEL_20;
            }
            value_5 = (uint8)*text;
            if (!*text || value_5 == 46 && text[1] == 46 && text[2] == 46 && !text[3]) {
                value_6 = (uint8)value_5 != 0;
                goto LABEL_19;
            }
            if ((uint32)contains_text_ignore_case(text, pointer_3))
                add_search_result(arg_1, value_24, value_2);
        }
    LABEL_20:
        ++value_2;
    }
    AT(uint32, arg_1, 1508) = AT(uint32, arg_1, 1504);
    *(uint16 *)arg_1 = 0;
    buffer_1[0] = 0;
    value_7 = 1;
    value_8 = 0;
LABEL_22:
    if (value_8 < value_7) {
        value_9 = (uint8)buffer_1[value_8];
        value_23 = value_7;
        value_20 = value_8;
        value_10 = (uint16)value_9;
        value_22 = value_9;
        page_row_count_2 = get_page_row_count((uint16)value_9);
        value_11 = 0;
        value_21 = page_row_count_2 & ~(page_row_count_2 >> 31);
        while (1) {
            if (value_11 == value_21) {
                value_7 = value_23;
                value_8 = value_20 + 1;
                goto LABEL_22;
            }
            if (!(uint32)get_page_row(value_10, value_11, &value_17, buffer_2) || !is_option_selectable(&value_17))
                goto LABEL_48;
            value_12 = value_17;
            value_13 = value_18;
            if (value_17 == 1 && value_18 != 0xBF && (*(&pointer_2381d0 + 3 * value_18) || (uint32)value_18 - 52 < 2 || value_18 == 224)) {
                if (!pointer_3 && value_18 <= 0x3Du) {
                    value_15 = 0x2010000000000002LL;
                    if (_bittest64(&value_15, value_18))
                        goto LABEL_41;
                }
                if (*(int16 *)(arg_1 + 2LL * value_18) < 0) {
                    value_14 = value_23;
                    if (value_23 <= 255) {
                        *(uint16 *)(arg_1 + 2LL * value_18) = value_22;
                        *(uint16 *)(arg_1 + 2LL * value_13 + 512) = value_11;
                        value_23 = value_14 + 1;
                        buffer_1[value_14] = value_13;
                    }
                }
            }
            if (pointer_3) {
                if (value_24 != value_10) {
                    text_2 = translate_text(text_4);
                    if ((uint32)contains_text_ignore_case(text_2, pointer_3))
                        goto LABEL_38;
                }
                goto LABEL_48;
            }
        LABEL_41:
            if (is_setting_value_on(&value_17) && *pointer_2 && (value_12 != 4 || !value_19)) {
                value_16 = 0;
                while ((AT(uint32, arg_1, 2600) & ~(AT(int, arg_1, 2600) >> 31)) != value_16) {
                    value_3 = *(uint64 *)(arg_1 + 8 * value_16++ + 1640) == (uint64)pointer_2;
                    if (value_3)
                        goto LABEL_48;
                }
                for (i = 0; i < AT(int, arg_1, 1504); ++i) {
                    if ((uint32)get_page_row(*(uint8 *)(arg_1 + 4 * i + 1024), *(uint16 *)(arg_1 + 4 * i + 1026), buffer_3, &text_3) &&
                        pointer_1 == pointer_2)
                        goto LABEL_48;
                }
            LABEL_38:
                add_search_result(arg_1, value_10, value_11);
            }
        LABEL_48:
            ++value_11;
        }
    }
    result = get_thread_text_buffer();
    *result = 0;
    return result;
}

// Stores a page and row pair in the result list, or counts overflow past 120.
int64 add_search_result(int64 arg_1, char arg_2, int16 arg_3) {
    int64 result;

    result = AT(int, arg_1, 1504);
    if (result > 119) {
        ++AT(uint32, arg_1, 1512);
    } else {
        *(uint8 *)(arg_1 + 4 * result + 1024) = arg_2;
        AT(uint32, arg_1, 1504) = result + 1;
        *(uint16 *)(arg_1 + 4 * result + 1026) = arg_3;
    }
    return result;
}

// Probably: does a staged build of sorted index tables for a long list, using binary search.
int64 advance_page_index_build(void) {
    int64 result, value_1, value_2, value_4, current_page_index_built_bits, value_10, current_page_index_build_position_2, value_12,
        current_model_entry_table, i, value_14, value_15, value_17, value_21;
    int64 value_24, current_item_group_sizes, value_29, value_30, value_31, value_32, value_33, value_38, value_40, value_41, value_42,
        current_page_index_build_position_3;
    int value_3, current_page_index_build_position, item_name_hash, value_25, value_27, value_28, value_34, value_36, value_37, value_43,
        value_44;
    uint32 value_5, current_page_index_build_limit, current_page_index_build_step, value_8, value_9, value_11, value_13, value_16, value_18,
        value_19, value_20, value_22;
    uint64 value_6, value_7, value_26, value_35, value_39, value_45;
    bool value_23;
    int *current_page_index_build_step_2;
    uint32 *data_table_record;
    char *model_group_record;

    result = (uint32)item_index_build_state;
    if (item_index_build_state == 1) {
        result = (uint32)page_index_build_cursor;
        if (page_index_build_cursor == open_submenu_index) {
            value_1 = game_data_table_base + 8660;
            value_2 = 0;
            value_3 = 614;
            LOW32(current_page_index_build_position_3) = selected_item_category;
            while ((int)value_2 < value_3) {
                value_4 = ((int)value_2 + value_3) / 2;
                value_5 = value_4 + 1;
                if (*(uint32 *)(value_1 + 4 * value_4) > (uint32)page_index_build_limit)
                    value_5 = value_2;
                else
                    LOW32(value_4) = value_3;
                value_3 = value_4;
                value_2 = value_5;
            }
            current_page_index_build_position = page_index_build_position;
            value_6 = (uint32)(value_2 - 1);
            value_42 = 0;
            value_7 = 0;
            value_44 = 1;
            value_40 = game_data_table_base + 8660;
            value_41 = value_2;
            while ((int)value_2 > 0) {
                if (value_6 > 0x265)
                    break;
                if (value_7 > 0x3F)
                    break;
                current_page_index_build_limit = page_index_build_limit;
                current_page_index_build_step = page_index_build_step;
                if (page_index_build_limit >= (uint32)page_index_build_step)
                    break;
                current_page_index_build_step_2 = (int *)(value_1 + 4 * value_6 + 4);
                value_8 = *(uint32 *)(value_1 + 4 * value_6);
                if (value_8 > page_index_build_limit)
                    current_page_index_build_limit = *(uint32 *)(value_1 + 4 * value_6);
                if (value_6 >= 0x265)
                    current_page_index_build_step_2 = &page_index_build_step;
                if (value_8 >= page_index_build_step)
                    break;
                current_page_index_built_bits = page_index_built_bits;
                if (!_bittest64(&current_page_index_built_bits, value_7)) {
                    value_9 = *current_page_index_build_step_2;
                    value_45 = value_7;
                    value_39 = value_6;
                    if (value_9 < page_index_build_step)
                        current_page_index_build_step = value_9;
                    if (get_data_table_record(0xCu, current_page_index_build_limit, &value_43)) {
                        value_38 = 1LL << value_45;
                        while (current_page_index_build_limit < current_page_index_build_step) {
                            if ((uint32)current_page_index_build_position > 0x9FF)
                                break;
                            data_table_record = (uint32 *)get_data_table_record(0xCu, current_page_index_build_limit, &value_43);
                            if (!data_table_record)
                                break;
                            value_10 = *data_table_record;
                            value_11 = data_table_record[1];
                            if (!game_82DEB0(GAME_E95FB08, (uint32)value_10)) {
                                current_page_index_build_position_2 = (uint32)current_page_index_build_position;
                                value_12 = (uint16)value_11 >> 14;
                                if ((uint32)current_page_index_build_position_3 == 2)
                                    value_12 = 2;
                                ++current_page_index_build_position;
                                *(uint64 *)(model_entry_table + 8 * current_page_index_build_position_2) = value_10 | (value_12 << 32);
                                ++*((uint32 *)&category_count_work_buffer + value_12);
                            }
                            ++current_page_index_build_limit;
                        }
                        page_index_built_bits |= value_38;
                    } else {
                        value_44 = 0;
                        value_42 = (value_43 != 1) | (uint32)value_42;
                    }
                    value_1 = value_40;
                    LOW32(value_2) = value_41;
                    value_6 = value_39;
                    value_7 = value_45;
                }
                ++value_6;
                ++value_7;
            }
            result = (uint32)value_42 | value_44;
            page_index_build_position = current_page_index_build_position;
            if ((uint32)value_42 | value_44) {
                current_model_entry_table = model_entry_table;
                for (i = 0; (current_page_index_build_position & ~(current_page_index_build_position >> 31)) != i; ++i) {
                    value_13 = *(uint32 *)(current_model_entry_table + 8 * i);
                    model_group_record = find_model_group_record(value_13);
                    if (model_group_record != 0 && model_group_record < menu_search_data_26c2a0) {
                        item_name_hash = ((uint64)(model_group_record - (char *)&data_26bd60) >> 5) + 1;
                    } else {
                        item_name_hash = find_item_name_hash(value_13, &value_37);
                        current_model_entry_table = model_entry_table;
                    }
                    *(uint32 *)(long_303208 + 4 * i) = item_name_hash;
                }
                value_14 = long_303208;
                current_page_index_build_position_3 = current_page_index_build_position;
                while (1) {
                    LOW32(value_15) = current_page_index_build_position / 2;
                    if ((uint32)(current_page_index_build_position + 1) < 3)
                        break;
                    current_page_index_build_position /= 2;
                    value_15 = (int)value_15;
                    value_16 = 0;
                    while (value_15 < current_page_index_build_position_3) {
                        value_17 = *(uint64 *)(current_model_entry_table + 8 * value_15);
                        value_18 = *(uint32 *)(value_14 + 4 * value_15);
                        value_19 = value_16;
                        while (1) {
                            value_20 = current_page_index_build_position + value_19;
                            if ((int)(current_page_index_build_position + value_19) < current_page_index_build_position)
                                break;
                            value_21 = *(uint64 *)(current_model_entry_table + 8LL * value_19);
                            value_22 = *(uint32 *)(value_14 + 4LL * value_19);
                            if (HIGH32(value_17) == HIGH32(value_21)) {
                                if ((value_18 == 0) == (value_22 != 0)) {
                                    if (value_22)
                                        break;
                                } else {
                                    value_23 = (uint32)value_17 < (uint32)value_21;
                                    if (value_18 != value_22)
                                        value_23 = value_18 < value_22;
                                    if (!value_23)
                                        break;
                                }
                            } else if (HIGH32(value_17) >= HIGH32(value_21)) {
                                break;
                            }
                            value_19 -= current_page_index_build_position;
                            *(uint64 *)(current_model_entry_table + 8LL * (int)value_20) = value_21;
                            *(uint32 *)(value_14 + 4LL * (int)value_20) = value_22;
                        }
                        ++value_15;
                        ++value_16;
                        *(uint64 *)(current_model_entry_table + 8LL * (int)value_20) = value_17;
                        *(uint32 *)(value_14 + 4LL * (int)value_20) = value_18;
                    }
                }
                category_model_starts[0] = 0;
                value_24 = long_2e1580;
                value_25 = 0;
                value_26 = 0;
                menu_search_int_2e10dc = category_count_work_buffer;
                current_page_index_build_position_3 = item_group_start_offsets;
                menu_search_int_2e10e0 = HIGH32(category_count_work_buffer) + category_count_work_buffer;
                current_item_group_sizes = item_group_sizes;
            LABEL_61:
                if (value_26 != 3) {
                    value_45 = value_26;
                    value_27 = value_25;
                    name_sort_bucket_starts[value_26] = value_25;
                    value_28 = category_model_starts[value_26];
                    value_29 = *((int *)&category_count_work_buffer + value_26);
                    value_30 = 0;
                    value_31 = value_28 + value_29;
                    value_32 = value_14 + 4LL * value_28;
                    while (1) {
                        if (value_28 + value_30 >= value_31) {
                            value_35 = value_45;
                            value_36 = value_27 - value_25;
                            value_25 = value_27;
                            name_sort_bucket_counts[value_45] = value_36;
                            value_26 = value_35 + 1;
                            goto LABEL_61;
                        }
                        value_33 = value_27;
                        if (value_30) {
                            value_34 = *(uint32 *)(value_32 + 4 * value_30);
                            if (value_27 < 1024 && value_34 != *(uint32 *)(value_32 + 4 * value_30 - 4))
                                goto LABEL_69;
                        } else if (value_27 <= 1023) {
                            value_34 = *(uint32 *)(value_14 + 4LL * value_28);
                        LABEL_69:
                            ++value_27;
                            *(uint16 *)(current_page_index_build_position_3 + 2 * value_33) = value_28 + value_30;
                            *(uint16 *)(current_item_group_sizes + 2 * value_33) = 1;
                            *(uint32 *)(value_24 + 4 * value_33) = value_34;
                            goto LABEL_72;
                        }
                        if (value_27 > value_25)
                            ++*(uint16 *)(current_item_group_sizes + 2LL * value_27 - 2);
                    LABEL_72:
                        ++value_30;
                    }
                }
                item_index_build_state = 2;
                result = (uint32)item_index_version;
                item_index_built_version = item_index_version;
            }
        }
    }
    return result;
}

// Opens the page and row of a chosen search result and rebuilds the history.
int64 jump_to_search_result(uint32 arg_1) {
    int64 result, step_to_selectable_row_2, value_5, value_6, i, value_7, value_9;
    uint32 value_1, value_2, value_3, value_8, value_12, value_13, value_14;
    int page_row_count, value_4;
    char value_10;
    uint8 value_11;
    uint8 buffer_1[192];
    uint32 buffer_2[16];

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    value_9 = 0;
    result = arg_1;
    if (arg_1 < AT(uint32, menu_search_data, 1504)) {
        value_1 = *(uint8 *)(menu_search_data + 4LL * arg_1 + 1024);
        value_2 = *(uint16 *)(menu_search_data + 4LL * arg_1 + 1026);
        if ((int)arg_1 >= AT(uint32, menu_search_data, 1508)) {
            result = build_parent_index_path(menu_search_data, *(uint8 *)(menu_search_data + 4LL * arg_1 + 1024), buffer_2);
            if (!(uint32)result)
                return result;
            menu_tab_depth = 0;
            value_13 = value_1;
            value_6 = (int)result;
            value_14 = value_2;
            menu_page_number = -1;
            for (i = 1; i < value_6; ++i) {
                value_7 = (int)buffer_2[i];
                value_8 = *(uint32 *)&buffer_1[4 * i + 188];
                set_page_selection_keep_scroll(value_8, *(uint16 *)(menu_search_data + 2 * value_7 + 512));
                result = get_menu_row((char **)value_8, *(uint16 *)(menu_search_data + 2 * value_7 + 512), &value_10, buffer_1);
                if (!(uint32)result || value_10 != 1 || (result = value_11, (uint32)value_7 != value_11)) {
                    ++game_native_call_count;
                    return result;
                }
                open_menu_page(value_7, value_12, value_9);
            }
        } else {
            value_14 = *(uint16 *)(menu_search_data + 4LL * arg_1 + 1026);
            value_13 = value_1;
            restore_saved_menu_position();
        }
        value_3 = value_13;
        page_row_count = get_page_row_count(value_13);
        value_4 = value_14;
        step_to_selectable_row_2 = value_14;
        if (page_row_count <= (int)value_14)
            step_to_selectable_row_2 = (uint32)step_to_selectable_row(value_3, 0xFFFFFFFF, 1u);
        set_page_selection_keep_scroll(value_3, step_to_selectable_row_2);
        ++game_native_call_count;
        play_ui_sound(3);
        write_log_line("search go p%d r%d", value_3, value_4);
        result = get_menu_row((char **)value_3, selected_menu_row, &value_10, buffer_1);
        if ((uint32)result) {
            if (value_10 == 1)
                return open_menu_page(value_11, value_12, value_5);
        }
    }
    return result;
}

// ============================================================================
//  Matching Text
// ============================================================================

// Copies a UTF-8 safe truncated name into a string pool and returns its offset.
int16 push_item_name_string(int64 arg_1, int arg_2) {
    int value_1, current_item_name_string_used, current_item_name_string_used_2;
    int16 result;
    int64 current_item_name_strings;

    value_1 = 47;
    if (arg_2 < 47)
        value_1 = arg_2;
    result = -1;
    while (value_1 > 0) {
        if (*(char *)(arg_1 + (uint32)value_1) > -65) {
            current_item_name_string_used = item_name_string_used;
            if ((uint32)(item_name_string_used + value_1 - 0x8000) >= 0xFFFF7FFF) {
                current_item_name_strings = item_name_strings;
                current_item_name_string_used_2 = (uint16)item_name_string_used;
                memcpy((uint128 *)(item_name_strings + (uint16)item_name_string_used), (char *)arg_1, (uint32)value_1);
                *(uint8 *)(current_item_name_strings + (uint32)(current_item_name_string_used_2 + value_1)) = 0;
                item_name_string_used = current_item_name_string_used + value_1 + 1;
                return current_item_name_string_used;
            }
            return result;
        }
        --value_1;
    }
    return result;
}

// Case-insensitively checks a prefix, returning 2 for an exact match.
int64 match_text_prefix(uint8 *pointer_1, int64 arg_1) {
    int64 result, value_1, value_2;
    uint8 value_3, value_4;
    uint8 *pointer_2;

    result = 0;
    value_1 = 0;
    pointer_2 = pointer_1;
LABEL_2:
    if (*pointer_2) {
        value_2 = 0;
        while (1) {
            value_3 = AT(uint8, arg_1, value_2);
            if (!value_3)
                break;
            value_4 = pointer_1[value_1 + value_2];
            if (value_4) {
                ++value_2;
                if (((value_3 ^ value_4) & 0xDF) == 0)
                    continue;
            }
            ++pointer_2;
            ++value_1;
            goto LABEL_2;
        }
        if (pointer_2 == pointer_1)
            return (uint32)(pointer_1[value_2] == 0) + 1;
        else
            return 1;
    }
    return result;
}

// Finds an entry in a sorted name table.
int64 find_entry_by_name(int64 arg_1) {
    int cached_item_index;
    int64 cached_item_index_2, result;

    if (*(uint32 *)get_thread_text_buffer())
        cached_item_index = get_cached_item_index(&block_2c9a90, menu_page_key_cache_id, arg_1);
    else
        cached_item_index = find_or_note_missing_key(&block_2c9a90, (uint32)menu_page_key_cache_id, arg_1);
    cached_item_index_2 = cached_item_index;
    result = 0;
    if ((int)cached_item_index_2 >= 0)
        return long_2f36f8 + 32 * cached_item_index_2;
    return result;
}

// Checks whether one text contains another, ignoring letter case.
int64 contains_text_ignore_case(uint8 *text, uint8 *pointer_1) {
    int64 result, value_1;
    char value_2, value_3, lower_char;
    uint8 *text_2;

    result = 0;
    if (text != 0 && pointer_1 != 0 && *pointer_1) {
        text_2 = text;
    LABEL_4:
        result = 0;
        if (*text_2) {
            value_1 = 0;
            while (1) {
                value_2 = pointer_1[value_1];
                if (!value_2)
                    return 1;
                value_3 = text_2[value_1];
                if (value_3) {
                    lower_char = to_lower_char(value_3);
                    ++value_1;
                    if (lower_char == (uint8)to_lower_char(value_2))
                        continue;
                }
                ++text_2;
                goto LABEL_4;
            }
        }
    }
    return result;
}

// Reads a row's label and says whether it is usable and selectable.
int64 get_row_label_state(int64 arg_1, int64 arg_2, uint64 *pointer_1) {
    int64 result;
    uint8 *text;
    uint8 buffer_1[8];
    uint8 *text_2;

    if (!(uint32)get_menu_row((char **)arg_1, arg_2, buffer_1, &menu_search_data_303240))
        return 0;
    text = translate_text(text_2);
    *pointer_1 = text;
    result = 1;
    if (text && *text && (*text != 46 || text[1] != 46 || text[2] != 46 || text[3]))
        return 3 - (uint32)!is_option_selectable(buffer_1);
    return result;
}

// Says whether a label is neither empty nor a lone dot or three dots.
int64 is_real_label(uint8 *text) {
    int64 result;

    if (!text)
        return 0;
    result = *text;
    if (*text) {
        if ((uint32)result == 46) {
            result = 1;
            if (text[1] == 46 && text[2] == 46)
                return text[3] != 0;
        } else {
            return 1;
        }
    }
    return result;
}

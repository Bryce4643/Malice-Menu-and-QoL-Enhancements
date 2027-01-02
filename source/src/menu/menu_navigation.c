// ============================================================================
//  Menu Navigation
//  Moving through the menu: selection, scrolling, tabs, page history,
//  favorites and hotkeys.
//
//  In this file:
//    Selection And Input                          7
//    Tabs And Pages                               15
//    Favorites And Hotkeys                        9
// ============================================================================

#include "functions.h"

// ============================================================================
//  Selection And Input
// ============================================================================

// Maps a row in a list page to the option table index, skipping unavailable entries.
int64 map_row_to_option_index(uint32 arg_1, int favourite_vehicle_index) {
    uint32 value_1, value_3, value_8, value_9, value_14;
    int64 result, value_2, value_7, value_11, value_12;
    int value_4, value_13;
    uint64 value_5, value_6, value_10;
    uint64 *pointer_1;

    if (arg_1 < 0x1A) {
        value_2 = 12LL * arg_1;
        value_3 = *(uint16 *)&text_26ea10[value_2 + 4];
        result = *(uint16 *)&text_26ea10[value_2 + 6];
        if (arg_1 == 1) {
            value_4 = menu_navigation_int_2ca200;
            if (menu_navigation_int_2ca200 < 0) {
                value_5 = value_3;
                value_6 = (uint32)result + value_3;
                value_4 = 0;
                value_13 = result;
                value_14 = value_3;
                pointer_1 = (uint64 *)(local_player_slot_table + 12LL * value_3);
                while (value_5 < value_6 && value_4 < 8) {
                    if ((uint32)is_model_allowed(*pointer_1)) {
                        value_7 = value_4++;
                        menu_navigation_data_2e1b70[value_7] = value_5;
                    }
                    ++value_5;
                    pointer_1 = (uint64 *)((char *)pointer_1 + 12);
                }
                menu_navigation_int_2ca200 = value_4;
                LOW32(result) = value_13;
                value_3 = value_14;
            }
            result = (uint32)(result - value_4);
            if (favourite_vehicle_index >= 0) {
                if (favourite_vehicle_index >= (int)result) {
                    return -1;
                } else {
                    value_1 = value_3 + favourite_vehicle_index;
                    value_10 = 0;
                    value_11 = value_4 & (uint32) ~(value_4 >> 31);
                    result = value_1 + (uint32)value_11;
                    value_12 = 4 * value_11;
                    while (value_12 != value_10) {
                        if (menu_navigation_data_2e1b70[value_10 / 4] > (int)value_1)
                            return value_1;
                        ++value_1;
                        value_10 += 4LL;
                    }
                }
            }
        } else {
            value_8 = favourite_vehicle_index + value_3;
            value_9 = -1;
            if (favourite_vehicle_index < (int)result)
                value_9 = value_8;
            if (favourite_vehicle_index >= 0)
                return value_9;
        }
    } else {
        return (uint32)(~favourite_vehicle_index >> 31);
    }
    return result;
}

// Returns what a menu row points to, across favorites, search results and pinned entries.
int64 get_list_row_target(int arg_1, uint32 arg_2) {
    int favorite_entries;
    int search_matches, nth_saved_item, nth_saved_item_2, option_index, value_2, value_3, nth_saved_item_3;
    uint32 value_1, nth_favorite_slot;
    int64 value_4;

    favorite_entries = count_favorite_entries();
    if (arg_1 == 115) {
        search_matches = count_search_matches(3u);
        nth_saved_item = find_nth_saved_item(3, search_matches + ~arg_2);
        if (nth_saved_item < 0) {
            return (uint32)-1;
        } else {
            nth_saved_item_2 = nth_saved_item;
            option_index = find_option_index_by_key(*(uint64 *)(favorite_vehicle_list + 32LL * (uint32)nth_saved_item + 16));
            value_1 = nth_saved_item_2 + 3004;
            if (option_index >= 0)
                return (uint32)option_index;
        }
    } else {
        value_2 = arg_2 - 2;
        value_3 = arg_2 - 2 - favorite_entries;
        if ((int)(arg_2 - 2) >= favorite_entries) {
            nth_saved_item_3 = find_nth_saved_item(0, value_3);
            value_1 = -1;
            if (nth_saved_item_3 >= 0)
                return (uint32)(nth_saved_item_3 + 3004);
        } else {
            value_1 = -1;
            if (arg_2 >= 2) {
                nth_favorite_slot = find_nth_favorite_slot(value_2);
                if (nth_favorite_slot <= 0xE5) {
                    value_4 = *(uint64 *)(outfit_config_data + 8LL * nth_favorite_slot + 512);
                    if (value_4)
                        return find_option_index_by_key(value_4);
                }
            }
        }
    }
    return value_1;
}

// Follows parent links to list the path from the root to a node.
int64 build_parent_index_path(int64 arg_1, uint32 arg_2, uint32 *pointer_1) {
    int64 value_1, result, i;
    uint32 value_2;
    int value_3;
    bool value_4;
    uint32 buffer_1[19];

    value_1 = 0;
    value_2 = 16;
    while (value_1 != 16) {
        result = 0;
        if (arg_2 > 0xFF)
            return result;
        value_3 = *(int16 *)(arg_1 + 2LL * arg_2);
        if (value_3 < 0)
            return result;
        buffer_1[++value_1] = arg_2;
        value_4 = arg_2 == 0;
        arg_2 = value_3;
        if (value_4) {
            if ((int)value_1 > 16)
                return result;
            value_2 = value_1;
            break;
        }
    }
    result = 0;
    if (!buffer_1[value_2]) {
        for (i = value_2; i-- != 0; *pointer_1++ = buffer_1[i + 1])
            ;
        return value_2;
    }
    return result;
}

extern Vec256 ymmword_2F3550;
extern Vec256 ymmword_2CABD0;
extern Vec256 ymmword_2DF5C0;
extern Vec256 ymmword_303150;
extern Vec256 ymmword_2F6790;

// Runs the menu each frame: open and close, input, actions, search and hotkeys.
char handle_menu_frame(Vec256 *pointer_1, int64 arg_1, double amount_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6;
    uint32 value_1, value_4, value_12, value_13, value_16, value_17, value_20, value_22, current_selected_menu_row_2,
        step_to_selectable_row_2, current_tab_index, current_selected_menu_row_3, current_menu_scroll_top_row, value_36;
    uint32 value_54, value_55, value_63, current_menu_page_number_3, step_to_selectable_row_3, value_72, value_74,
        current_selected_menu_row_4, value_77, value_81, i, value_82, value_84, value_85;
    uint32 selectable_row_near, saved_item_count, current_menu_page_number_4, current_menu_page_number_5, value_110, value_118,
        current_menu_page_number_6, step_to_selectable_row_6, value_127, value_128, current_tab_index_2, step_to_selectable_row_7,
        current_tab_index_3, current_menu_page_number_7;
    uint32 current_menu_navigation_direction, value_133, value_134, value_135, value_140, value_142, value_143;
    int64 value_2, current_vehicle_drive_time_mode, value_14, current_menu_tab_depth, value_21, current_menu_page_number, value_29,
        value_30, value_31, value_34, current_menu_page_number_2, current_menu_scroll_top_index, current_frame_time_microseconds, value_38;
    int64 value_39, value_46, value_47, value_49, current_menu_scroll_top_index_2, value_57, value_58, value_59, value_60, value_61,
        value_62, current_menu_search_data, value_67, value_78;
    int64 value_89, value_90, value_93, step_to_selectable_row_4, value_95, step_to_selectable_row_5, value_100, j, value_104, k, value_105,
        current_menu_tab_depth_2, current_menu_back_stack_depth_2, value_115;
    int64 value_117, value_119, step_to_selectable_row_9, value_132, value_136, current_selected_menu_row_9, value_144, value_145;
    uint64 value_3, value_5, value_6, value_26, catalog_model_name, list_item_hash, list_item_hash_2;
    int value_7, value_8, configured_button_code, value_9, value_18, value_19, page_row_count, current_selected_menu_row, page_row_count_2,
        visible_row_count, value_24, value_25, value_27, clear_picker_preview_2;
    int value_32, value_33, page_row_count_3, page_row_count_4, value_37, value_41, value_42, value_43, value_44, value_45,
        color_channel_value, value_50, visible_row_count_2, value_53;
    int value_66, value_68, value_69, value_70, page_row_count_5, value_73, current_menu_cursor_row, value_76, value_80, value_83, menu_row,
        value_87, value_91, nth_saved_item;
    int value_92, part_hash, used_hotkeys, used_hotkeys_2, current_selected_menu_row_5, row_binding_id, free_shortcut_key, free_slot,
        current_selected_menu_row_6, value_96, value_97, current_selected_menu_row_7, value_98, value_99;
    int value_101, value_102, free_shortcut_key_2, value_106, current_selected_menu_row_8, value, value_107, value_108, color_list_kind,
        shift_color_hue_2, value_111, page_row_count_6, is_tab_bar_page_2, current_menu_back_stack_depth;
    int value_114, value_116, value_120, value_121, value_122, current_frame_time_microseconds_3, value_123, value_124, value_126,
        theme_tab_index, current_note_page_selection, value_129, page_row_count_7, value_130;
    int step_to_selectable_row_8, value_131, to_option_index, value_141, value_146;
    uint16 value_10;
    bool value_11, value_23, is_option_selectable_2, value_48, value_52, value_56, value_71, value_75, value_86, value_88, value_94,
        value_109, value_125, should_fire_repeat_step_4;
    int value_15, value_28, should_fire_repeat_step_2, should_fire_repeat_step_3, should_fire_repeat_step_5;
    int16 value_35, configured_button_code_2, configured_button_code_3, value_64, value_65;
    double apply_stick_deadzone_2;
    float amount_2, current_frame_time_microseconds_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10,
        amount_11;
    int32 value_40;
    char value_51, value_103, value_112, value_137, value_139;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    int value_79;
    uint8 value_113, value_138;
    Vec256 current_colour_picker_state_3, vector_7;
    const char *text;
    uint8 *text_2;
    uint8 *text_3;
    uint8 *text_4;
    uint64 *picture_shared_block;
    uint64 *picture_shared_block_2;
    float *pointer_2;
    uint8 *append_string_2;
    uint8 *utf8_string;
    uint8 *append_string_3;
    uint32 *current_menu_search_data_2;
    char *text_5;
    uint8 *append_number_2;
    uint8 *text_6;
    uint8 *utf8_string_2;
    uint8 *utf8_string_3;
    uint8 *utf8_string_4;
    uint8 *text_7;
    Vec256 *current_colour_picker_state;
    Vec256 *current_colour_picker_state_2;
    char *text_1;
    int128 *current_spawn_file_name;
    uint8 *text_8;
    uint8 *utf8_string_5;
    uint8 *utf8_string_6;
    uint8 *utf8_string_7;
    uint8 *text_9;
    uint32 *current_favourite_slot_targets;
    uint8 *text_10;
    const char *text_11;
    float *pointer_3;
    uint8 *text_12;
    uint32 *pointer_4;
    uint8 *text_13;
    const char *text_14;
    uint8 *picker_color_entry;
    uint32 *theme_settings_block;
    uint32 *theme_settings_block_2;
    char *text_15;
    uint8 *text_16;
    uint8 *skip_to_nth_string_2;
    uint8 *text_17;
    uint8 *utf8_string_8;
    uint8 *append_string_4;
    uint8 *text_18;
    char *text_19;
    const char *text_20;
    char *text_21;
    uint8 buffer_1[192];
    uint8 *text_22;
    int *pointer_5;
    char *text_23;
    int64 buffer_2[6];

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    value_38 = 0;
    value_39 = 0;
    value_61 = 0;
    value_62 = 0;
    value_67 = 0;
    value_117 = 0;
    value_1 = 0;
    *(uint128 *)current_colour_picker_state_3.m256_f32 = 0u;
    if (clock_gettime_function) {
        ((long (*)())clock_gettime_function)(&current_colour_picker_state_3, arg_1);
        value_2 = *(uint64 *)&current_colour_picker_state_3.m256_f32[2] + 1000000LL * *(uint64 *)current_colour_picker_state_3.m256_f32;
    } else {
        value_2 = 0;
    }
    value_3 = value_2 - menu_navigation_long_3031d8;
    value_4 = (*(uint64 *)GAME_E7BE220);
    menu_navigation_long_3031d8 = value_2;
    value_5 = value_3 - 4000;
    if ((*(uint64 *)GAME_E7BE220) > 0x8234u) {
    LABEL_8:
        day_length_setting = value_1;
        goto LABEL_9;
    }
    if (value_5 <= 0x17700) {
        value_1 = (uint32)(value_3 + 15 * day_length_setting) >> 4;
        if (!day_length_setting)
            value_1 = value_3;
        goto LABEL_8;
    }
LABEL_9:
    LOW32(value_6) = get_clamped_day_length();
    value_7 = value_6;
    if (value_5 <= 0x17700) {
        if (value_4 < 0x8235 || (value_6 = (uint32)value_6 + (uint32)value_6 / 5, value_3 >= value_6))
            value_7 = value_3;
    }
    frame_time_microseconds = value_7;
    if (is_game_input_blocked) {
        menu_navigation_int_3030d4 = (int)pointer_1;
        menu_navigation_int_3030dc = 1;
        return value_6;
    }
    keep_selection_and_scroll_valid();
    advance_page_index_build();
    value_8 = 0;
    configured_button_code = get_configured_button_code(0);
    value_9 = configured_button_code | get_configured_button_code(1);
    value_10 = data_27d726[bound_button_choice_one] | data_27d71c[bound_button_choice_two];
    LOW32(text_23) = (uint32)pointer_1 & value_9;
    current_vehicle_drive_time_mode = value_9 | (uint32)value_10;
    value_11 = ((uint32)pointer_1 & value_9) == value_9 || (value_10 & ~(uint32)pointer_1) == 0;
    LOW32(current_selected_menu_row_9) = value_9 | value_10;
    if (value_11)
        value_8 = value_9 | value_10;
    value_12 = (uint32)pointer_1 & menu_navigation_int_3030d4 | value_8;
    value_13 = (uint32)pointer_1 & ~value_12;
    menu_navigation_int_3030d4 = value_12;
    if (menu_navigation_int_2f646c) {
        if (((uint8)pointer_1 & (uint8) ~(uint8)value_12 & 2) != 0 && !menu_navigation_int_3030d0 && !is_menu_open) {
            current_vehicle_drive_time_mode = (uint32)vehicle_drive_time_mode;
            if (vehicle_drive_time_mode != 2 && !is_spooner_camera_active)
                int_2eff6c = 1;
        }
    }
    menu_navigation_int_3030d0 = (uint8)pointer_1 & (uint8) ~(uint8)value_12 & 2;
    value_14 = value_11;
    if (menu_navigation_int_3030e0) {
        value_15 = value_11;
        memset(&current_colour_picker_state_3, 0, sizeof(current_colour_picker_state_3));
        wide_5 = 0u;
        LOW32(current_colour_picker_state_3.m256_f32[1]) = (menu_navigation_int_3030e0 - 1) | 0xA00;
        menu_navigation_int_3030e0 = 0;
        handle_theme_option(&current_colour_picker_state_3);
        value_14 = value_15;
    }
    value_16 = value_13 & 0x2000;
    value_17 = value_13 & 0x4000;
    value_18 = value_16 >> 13;
    value_19 = value_17 >> 14;
    LOW32(value_145) = int_300028;
    LOW8(current_vehicle_drive_time_mode) = int_30002c == 0;
    if ((uint32)value_14 && !menu_navigation_int_3030dc) {
        LOW8(buffer_2[0]) = int_30002c == 0;
        LOW32(value_144) = (uint16)(value_13 & 0x4000) >> 14;
        if (is_menu_open || (*(uint64 *)0x920000083C)) {
            value_143 = value_14;
            if (is_menu_open_blocked && !is_menu_open) {
                text_2 = translate_text("The menu cannot be drawn: another mod replaced its UI hook");
                show_refusal_message(text_2);
                LOW8(current_vehicle_drive_time_mode) = buffer_2[0];
                value_14 = value_143;
                value_19 = value_144;
            } else {
                is_menu_open ^= 1u;
                text = "menu open";
                if (!is_menu_open)
                    text = "menu close";
                write_log_line(text, value_14, current_vehicle_drive_time_mode);
                if (!is_menu_open && menu_navigation_long_3030e8 && int_2ed714 && (uint32)settings_counter_value <= 0x1869E) {
                    menu_navigation_data_2cabf0 = menu_frame_settings_copy;
                    theme_color_slots = menu_navigation_block_3030f0;
                    is_colour_picker_open = menu_navigation_int_303130;
                    weather_override_mode = menu_navigation_int_303134;
                    *(uint32 *)menu_navigation_long_3030e8 = menu_navigation_int_303138;
                    ++game_script_call_count;
                }
                int_2cebb4 = is_menu_open;
                play_ui_sound(is_menu_open == 0);
                if (!is_menu_open)
                    goto LABEL_70;
                menu_navigation_int_3030d4 |= value_13;
                value_142 = value_13 & 0x4000;
                value_140 = value_13 & 0x2000;
                value_146 = value_140 >> 13;
                while (1) {
                    current_menu_tab_depth = menu_tab_depth;
                    if (!menu_tab_depth || !is_wide_preview_page(menu_page_number))
                        break;
                    value_20 = LOW32(ymmword_2DF5C0.m256_f32[current_menu_tab_depth - 1]);
                    value_21 = LOW32(ymmword_2F6790.m256_f32[current_menu_tab_depth - 1]);
                    value_22 = LOW32(ymmword_303150.m256_f32[current_menu_tab_depth - 1]);
                    menu_tab_depth = current_menu_tab_depth - 1;
                    open_page_at_row(value_20, value_21, value_22);
                }
                page_row_count = get_page_row_count(menu_page_number);
                current_selected_menu_row = selected_menu_row;
                page_row_count_2 = page_row_count;
                visible_row_count = get_visible_row_count((uint32)menu_page_number);
                if (page_row_count_2 <= 0) {
                    menu_tab_depth = 0;
                    menu_page_number = -1;
                    step_to_selectable_row_2 = step_to_selectable_row(0, 0xFFFFFFFF, 1u);
                    set_page_selection_keep_scroll(0, step_to_selectable_row_2);
                    value_18 = value_146;
                } else {
                    value_18 = value_146;
                    if (menu_scroll_top_index > page_row_count_2 - visible_row_count)
                        menu_scroll_top_index = (page_row_count_2 - visible_row_count) & ~((page_row_count_2 - visible_row_count) >> 31);
                    current_selected_menu_row_2 = page_row_count_2 - 1;
                    if (current_selected_menu_row < (int)current_selected_menu_row_2)
                        current_selected_menu_row_2 = current_selected_menu_row;
                    value_23 = current_selected_menu_row < 0;
                    is_option_selectable_2 = 0;
                    if (value_23)
                        current_selected_menu_row_2 = 0;
                    *(uint32 *)get_thread_text_buffer() = 1;
                    if ((uint32)get_menu_row((char **)(uint32)menu_page_number, current_selected_menu_row_2, buffer_1,
                                             &current_colour_picker_state_3))
                        is_option_selectable_2 = is_option_selectable(buffer_1);
                    *(uint32 *)get_thread_text_buffer() = 0;
                    current_menu_page_number = (uint32)menu_page_number;
                    if (!is_option_selectable_2) {
                        current_menu_page_number = (uint32)menu_page_number;
                        current_selected_menu_row_2 = step_to_selectable_row(menu_page_number, current_selected_menu_row_2, 0xFFFFFFFF);
                    }
                    set_page_selection_keep_scroll(current_menu_page_number, current_selected_menu_row_2);
                }
                value_16 = value_140;
                value_17 = value_142;
                if (is_spooner_mode_on) {
                    value_24 = menu_page_number == 64;
                    value_25 = 8;
                    if ((menu_tab_depth & ~(menu_tab_depth >> 31)) < 8)
                        value_25 = menu_tab_depth & ~(menu_tab_depth >> 31);
                    value_26 = 0;
                    value_27 = 4 * value_25;
                    while (value_27 != value_26) {
                        value_28 = LOW32(ymmword_2DF5C0.m256_f32[value_26 / 4]) == 64;
                        value_26 += 4LL;
                        value_24 |= value_28;
                    }
                    if (!value_24)
                        reset_all_tab_positions();
                }
                value_13 = 0;
                if ((uint32)get_selected_theme_id() == 32) {
                    LOW8(current_vehicle_drive_time_mode) = buffer_2[0];
                    value_14 = value_143;
                    value_19 = value_144;
                    if (!is_theme_editing_ready) {
                        text_3 = translate_text("Open Photo Studio once from the pause menu to activate Photo Mode.");
                        show_refusal_message(text_3);
                        value_19 = value_144;
                        value_14 = value_143;
                        LOW8(current_vehicle_drive_time_mode) = buffer_2[0];
                    }
                } else {
                LABEL_70:
                    LOW8(current_vehicle_drive_time_mode) = buffer_2[0];
                    value_14 = value_143;
                    value_19 = value_144;
                }
                if ((uint32)text_23 == value_9 && is_menu_open) {
                    bound_button_choice_one = menu_open_first_button;
                    bound_button_choice_two = menu_open_second_button;
                }
                ++game_native_call_count;
            }
        } else {
            text_4 = translate_text("Leonida is still loading");
            show_refusal_message(text_4);
            value_19 = value_144;
            LOW8(current_vehicle_drive_time_mode) = buffer_2[0];
            value_14 = (uint32)value_14;
        }
    }
    menu_navigation_int_3030dc = value_14;
    int_30002c = value_18;
    int_300028 = value_19;
    value_29 = 0;
    if (!is_menu_open || !is_menu_input_captured || integrity_failure_code)
        goto LABEL_81;
    if ((value_13 & 0x1000) != 0 && !menu_navigation_int_30313c) {
        value_29 = stick_sample_toggle ^ 1u;
    LABEL_81:
        stick_sample_toggle = value_29;
    }
    menu_navigation_int_30313c = value_13 & 0x1000;
    LOW8(value_6) = is_menu_open;
    menu_navigation_int_3030d8 &= is_menu_open;
    if (!is_menu_open)
        return value_6;
    LOW8(value_18) = current_vehicle_drive_time_mode & value_18;
    LOW8(value_6) = value_18 | (stick_sample_toggle == 0);
    if (!(value_18 & 1 | (stick_sample_toggle == 0)))
        return value_6;
    LOW8(value_6) = value_18 & (stick_sample_toggle != 0);
    if ((uint8)value_6 == 1) {
        stick_sample_toggle = 0;
        return value_6;
    }
    LOW8(value_6) = menu_page_number;
    if (integrity_failure_code) {
        if (menu_page_number != 243) {
            menu_tab_depth = 0;
            menu_page_number = -1;
            LOW8(value_6) = set_page_selection_keep_scroll(243, 0);
            ++game_native_call_count;
        }
        if ((uint8)value_18) {
            is_menu_open = 0;
            LOW8(value_6) = play_ui_sound(1);
            ++game_native_call_count;
        }
        return value_6;
    }
    if (!menu_page_number && (uint32)is_tab_bar_page()) {
        current_tab_index = get_current_tab_index();
        switch_to_tab(current_tab_index);
    }
    value_142 = value_17;
    if (menu_page_number == 16 && (menu_frame_counter & 0xF) == 0) {
        value_146 = value_18;
        value_140 = value_16;
        LOW32(buffer_2[0]) = *((uint32 *)get_picture_shared_block() + 2);
        clear_picker_preview_2 = clear_picker_preview();
        value_30 = 5;
        value_31 = 0;
        LOW32(text_23) = page_row_marked_bits;
        while (value_31 < *((int *)get_picture_shared_block() + 2)) {
            if (LOW32(get_picture_shared_block()[value_30])) {
                value_32 = *((uint32 *)get_picture_shared_block() + value_31 + 324);
                if (value_32 == LOW32(get_picture_shared_block()[value_30])) {
                    value_33 = (int)text_23;
                    if (!_bittest(&value_33, value_31))
                        clear_picker_preview_2 = 1;
                }
            }
            ++value_31;
            value_30 += 5;
        }
        value_16 = value_140;
        value_18 = value_146;
        if (clear_picker_preview_2 || (picture_shared_block = get_picture_shared_block(), value_29 = LOW32(buffer_2[0]),
                                       LOW32(buffer_2[0]) != *((uint32 *)picture_shared_block + 2))) {
            page_row_count_3 = get_page_row_count(0x10u);
            picture_shared_block_2 = get_picture_shared_block();
            value_29 = LOW32(buffer_2[0]);
            if (LOW32(buffer_2[0]) != *((uint32 *)picture_shared_block_2 + 2)) {
                if (selected_menu_row >= page_row_count_3)
                    current_selected_menu_row_3 = page_row_count_3 - 1;
                else
                    current_selected_menu_row_3 = selected_menu_row;
                value_14 = current_selected_menu_row_3;
                set_page_selection_keep_scroll(16, current_selected_menu_row_3);
            }
            ++game_native_call_count;
        }
    }
    if (have_assets_finished) {
        have_assets_finished = 0;
        ++game_native_call_count;
    }
    if (int_2cb200 == menu_page_number) {
        page_row_count_4 = get_page_row_count(menu_page_number);
        current_menu_scroll_top_row = menu_scroll_top_row;
        value_34 = (uint32)(page_row_count_4 - 1);
        if (menu_scroll_top_row + 6 < (int)value_34)
            value_34 = (uint32)(menu_scroll_top_row + 6);
        set_page_selection_keep_scroll((uint32)menu_page_number, value_34);
        value_14 = current_menu_scroll_top_row;
        set_page_selection_keep_scroll((uint32)menu_page_number, current_menu_scroll_top_row);
        ++game_native_call_count;
    }
    int_2cb200 = -1;
    LOW16(value_6) = colour_picker_held_buttons;
    colour_picker_held_buttons = value_13;
    if (int_2f34f0) {
        value_35 = value_13 & ~(uint16)value_6;
        if ((value_35 & 0x6000) != 0) {
            value_36 = value_35 & 0x2000;
            open_colour_picker((value_36 >> 13) ^ 1);
            LOW8(value_6) = play_ui_sound(((value_36 | 0x400000000uLL) - 1) >> 32);
            return value_6;
        }
        HIGH32(apply_stick_deadzone_2) = LOW32(ymmword_2F3550.m256_f32[1]);
        current_colour_picker_state_3 = colour_picker_state;
        current_frame_time_microseconds = (uint32)frame_time_microseconds;
        *(float *)&apply_stick_deadzone_2 =
            AS(float, ((Vec128 (*)())apply_stick_deadzone_1cd31d)((uint8)menu_stick_raw_value, value_14, current_vehicle_drive_time_mode,
                                                                  value_29, *(double *)ymmword_2F3550.m256_f32));
        LOW32(buffer_2[0]) = LOW32(apply_stick_deadzone_2);
        LOW32(text_23) = AS(_DWORD, ((Vec128 (*)())apply_stick_deadzone_1cd31d)(BYTE1(menu_stick_raw_value), value_14, value_38, value_39,
                                                                                apply_stick_deadzone_2));
        amount_2 = ymmword_2F3550.m256_f32[3];
        value_40 = atomic_exchange(&int_2f3500, 0);
        if (value_40)
            convert_rgb_to_hsv((int64)&ymmword_2F3550.m256_f32[4], value_40 & 0xFFFFFF);
        if ((value_35 & 2) != 0) {
            LOW8(ymmword_2F3550.m256_f32[2]) ^= 1u;
            play_ui_sound(5);
        }
        if (value_35 < 0)
            spooner_action_cooldown = 14;
        value_41 = ((value_13 >> 4) & 1) + 2 * ((value_13 >> 6) & 1);
        value_42 = ((value_13 & 0x20) != 0) + ((char)value_13 >> 7);
        if ((uint8)is_hold_repeat_complete(value_41, int_2f352c, menu_navigation_int_2f3530) | (value_42 == 0)) {
            value_42 = 0;
        } else {
            value_43 = 0;
            if (*(float *)&menu_navigation_long_2f3548 <= 0.30000001)
                value_43 = ((value_13 >> 4) & 1) + 2 * ((value_13 >> 6) & 1);
            if (value_42 == int_2f3544)
                value_41 = value_43;
        }
        should_fire_repeat_step_2 = should_fire_repeat_step(value_41, &int_2f352c, (uint32 *)&menu_navigation_int_2f3530);
        if (value_41 != 3 && should_fire_repeat_step_2) {
            value_44 = (LOW32(amount_2) >> 31) ^ 7;
            value_45 = 1;
            if ((value_41 & 2) == 0)
                value_45 = value_44 - 1;
            LOW32(ymmword_2F3550.m256_f32[1]) = (LOW32(ymmword_2F3550.m256_f32[1]) + value_45) % value_44;
            play_ui_sound(2);
            value_42 = 0;
        }
        current_frame_time_microseconds_2 = (float)current_frame_time_microseconds;
        if (value_42 != 0 && value_42 != int_2f3544) {
            block_2f3570 = colour_picker_state;
            int_2f3590 = int_2f350c;
            LOW32(long_2f3534) = menu_frame_counter;
        }
        value_46 = LOW_INT32(ymmword_2F3550.m256_f32[1]);
        value_47 = LOW32(ymmword_2F3550.m256_f32[3]);
        pointer_2 = &ymmword_2F3550.m256_f32[4];
        value_48 = value_42 == int_2f3544;
        *(float *)&value_144 = current_frame_time_microseconds_2 * 0.000001;
        color_channel_value = get_color_channel_value((int64)&ymmword_2F3550.m256_f32[4], LOW32(ymmword_2F3550.m256_f32[3]),
                                                      LOW_INT32(ymmword_2F3550.m256_f32[1]));
        value_49 = (uint32)menu_navigation_data_2c4018[value_46];
        if (value_48 && value_42 != 0) {
            amount_3 = *(float *)&value_144;
            vector_2 = (Vec128)LOW32(buffer_2[0]);
            vector_3 = (Vec128)(uint32)value_144;
            vector_3.m128_f32[0] = *(float *)&value_144 + *(float *)&menu_navigation_long_2f3548;
            amount_4 = (float)(*(float *)&value_144 + *(float *)&menu_navigation_long_2f3548) + -0.30000001;
            *(float *)&menu_navigation_long_2f3548 = *(float *)&value_144 + *(float *)&menu_navigation_long_2f3548;
            amount_5 = minf(*(float *)&value_144, amount_4);
            if (amount_5 <= 0.0) {
            LABEL_184:
                menu_navigation_int_2f353c |=
                    v_cmpeqss(vector_2, (Vec128)0).m128_u8[0] & v_cmpeqss((Vec128)0, (Vec128)(uint32)text_23).m128_u8[0] & 1;
                if (menu_navigation_int_2f353c && (vector_2.m128_f32[0] != 0.0 || *(float *)&text_23 != 0.0)) {
                    amount_8 = (float)((float)(amount_3 * *((float *)&data_2443c8 + (LOW32(ymmword_2F3550.m256_f32[2]) == 0))) *
                                       vector_2.m128_f32[0]) +
                               ymmword_2F3550.m256_f32[5];
                    *(float *)&value_144 = amount_3 * *((float *)&data_2443c8 + (LOW32(ymmword_2F3550.m256_f32[2]) == 0));
                    LOW32(buffer_2[0]) = AS(_DWORD, ((Vec128 (*)())clamp_to_unit_range_1cd541)(pointer_2, value_47, value_49, amount_8));
                    ymmword_2F3550.m256_f32[5] = *(float *)buffer_2;
                    ymmword_2F3550.m256_f32[6] =
                        AS(float, ((Vec128 (*)())clamp_to_unit_range_1cd541)(pointer_2, value_47, value_61,
                                                                             ymmword_2F3550.m256_f32[6] -
                                                                                 (float)(*(float *)&value_144 * *(float *)&text_23)));
                    LOW32(ymmword_2F3550.m256_f32[7]) = ((int64 (*)())convert_hsv_to_rgb)(
                        pointer_2, value_47, value_62, ymmword_2F3550.m256_f32[4], *(float *)buffer_2, ymmword_2F3550.m256_f32[6]);
                }
                if (LOW32(ymmword_2F3550.m256_f32[7]) != LOW32(current_colour_picker_state_3.m256_f32[7]) ||
                    LOW32(ymmword_2F3550.m256_f32[3]) != LOW32(current_colour_picker_state_3.m256_f32[3]) ||
                    ymmword_2F3550.m256_f32[4] != current_colour_picker_state_3.m256_f32[4] ||
                    ymmword_2F3550.m256_f32[5] != current_colour_picker_state_3.m256_f32[5]) {
                    int_2f350c = 1;
                }
                LOW32(value_6) = memcmp(&colour_picker_state, &current_colour_picker_state_3, 0x20u);
                if ((uint32)value_6)
                    LOW8(value_6) = (uint8)commit_colour_picker_change();
                return value_6;
            }
            vector_4 = vector_1;
            vector_4.m128_f32[0] = (float)(int)value_49;
            vector_5 = (Vec128) * ((uint32 *)&data_2443c8 + (LOW32(ymmword_2F3550.m256_f32[2]) == 0));
            vector_5.m128_f32[0] =
                (float)((float)((float)((float)(amount_5 * (float)value_42) * (float)(int)value_49) / 3.0) * vector_5.m128_f32[0]) +
                *((float *)&menu_navigation_long_2f3548 + 1);
            vector_6 = vector_4;
            vector_6.m128_i32[0] = minf((float)(int)value_49, vector_5.m128_f32[0]);
            *((float *)&menu_navigation_long_2f3548 + 1) = v_andnps(v_cmpltss(vector_5, (Vec128)0LL), vector_6).m128_f32[0];
            value_49 = v_cmpeqss(vector_3, (Vec128)0LL).m128_u8[0] & 1;
            value_50 = (int)(float)(*((float *)&menu_navigation_long_2f3548 + 1) + 0.5);
        } else {
            value_47 = (uint32)(color_channel_value + value_42);
            int_2f3544 = value_42;
            LOW32(menu_navigation_long_2f3548) = 0;
            amount_3 = *(float *)&value_144;
            if ((int)value_47 < (int)value_49)
                value_49 = (uint32)value_47;
            value_50 = 0;
            if ((int)value_47 >= 0)
                value_50 = value_49;
            LOW8(value_49) = 1;
            *((float *)&menu_navigation_long_2f3548 + 1) = (float)value_50;
            vector_2 = (Vec128)LOW32(buffer_2[0]);
        }
        if (value_50 != color_channel_value) {
            value_51 = value_49 & (value_42 != 0);
            if ((uint32)value_46 == 6) {
                LOW32(ymmword_2F3550.m256_f32[3]) = value_50;
            } else if ((int)value_46 < 3) {
                amount_6 = (float)value_50;
                value_58 = 0;
                if ((uint32)value_46)
                    amount_6 = amount_6 / 100.0;
                LOW8(value_58) = (uint32)value_46 != 1;
                value_59 = 4 * value_58 + 116;
                value_60 = 112;
                if ((uint32)value_46)
                    value_60 = value_59;
                *(float *)((char *)&int_2f34f0 + value_60) = amount_6;
                LOW8(value_49) = (uint32)value_46 != 1;
                LOW32(amount_7) =
                    ((int64 (*)())convert_hsv_to_rgb)(&ymmword_2F3550.m256_f32[4], value_47, value_49, ymmword_2F3550.m256_f32[4],
                                                      ymmword_2F3550.m256_f32[5], ymmword_2F3550.m256_f32[6]);
                vector_2 = (Vec128)LOW32(buffer_2[0]);
                amount_3 = *(float *)&value_144;
                ymmword_2F3550.m256_f32[7] = amount_7;
            } else {
                pointer_2 = &ymmword_2F3550.m256_f32[4];
                value_47 = LOW32(ymmword_2F3550.m256_f32[7]) & ~(255 << (40 - 8 * value_46)) | (uint32)(value_50 << (40 - 8 * value_46));
                convert_rgb_to_hsv((int64)&ymmword_2F3550.m256_f32[4], value_47);
                amount_3 = *(float *)&value_144;
                vector_2 = (Vec128)LOW32(buffer_2[0]);
            }
            if (value_51) {
                pointer_2 = (float *)(&loc_4 + 1);
                play_ui_sound(5);
                amount_3 = *(float *)&value_144;
                vector_2 = (Vec128)LOW32(buffer_2[0]);
            }
        }
        goto LABEL_184;
    }
    int_2f3524 &= value_13;
    if (int_2f3524)
        return value_6;
    value_146 = value_18;
    current_menu_page_number_2 = (uint32)menu_page_number;
    current_menu_scroll_top_index = (uint32)menu_scroll_top_index;
    if ((uint32)menu_page_number <= 0xFFuLL && (uint32)selected_menu_row <= 0xFFFE)
        *(uint16 *)(long_303238 + 2LL * (uint32)menu_page_number) = selected_menu_row + 1;
    value_37 = 25;
    value_140 = value_16;
    if ((uint32)current_menu_page_number_2 != menu_navigation_int_2cb9c0) {
        if ((uint32)(current_menu_page_number_2 - 200) < 5 ||
            (uint32)(current_menu_page_number_2 - 105) <= 4 && _bittest(&value_37, current_menu_page_number_2 - 105))
            goto LABEL_196;
    LABEL_164:
        if (!(uint32)get_page_note_rows(current_menu_page_number_2, 0)) {
            visible_row_count_2 = get_visible_row_count((uint32)current_menu_page_number_2);
            LOW32(text_23) = get_page_row_count(current_menu_page_number_2);
            buffer_2[0] = current_menu_page_number_2;
            value_52 = (uint32)current_menu_page_number_2 == menu_navigation_int_2cb9c0 &&
                       (int)current_menu_scroll_top_index < menu_shown_row_limit;
            value_53 = (22 - visible_row_count_2) & ~((22 - visible_row_count_2) >> 31);
            if (value_53 >= 4)
                value_53 = 4;
            current_menu_scroll_top_index_2 = current_menu_scroll_top_index;
            value_54 = current_menu_scroll_top_index - 1;
            value_55 = current_menu_scroll_top_index_2 + visible_row_count_2;
            value_144 = current_menu_scroll_top_index_2;
            while (1) {
                value_56 = value_53-- == 0;
                if (value_56)
                    break;
                value_57 = value_55;
                if (value_52)
                    value_57 = value_54;
                if ((int)value_57 >= 0 && (int)value_57 < (int)text_23)
                    get_row_label_state(buffer_2[0], value_57, &current_colour_picker_state_3);
                --value_54;
                ++value_55;
            }
            LOW32(current_menu_scroll_top_index) = value_144;
            LOW32(current_menu_page_number_2) = buffer_2[0];
        }
        goto LABEL_196;
    }
    if ((uint32)current_menu_page_number_2 != 105 && (uint32)current_menu_scroll_top_index != menu_shown_row_limit &&
        (uint32)(current_menu_page_number_2 - 200) >= 5 && (uint32)(current_menu_page_number_2 - 108) >= 2)
        goto LABEL_164;
LABEL_196:
    menu_navigation_int_2cb9c0 = current_menu_page_number_2;
    menu_shown_row_limit = current_menu_scroll_top_index;
    value_63 = 24;
    if (!is_frame_rate_high)
        value_63 = 12;
    configured_button_code_2 = get_configured_button_code(0);
    configured_button_code_3 = get_configured_button_code(1);
    value_64 = data_27d726[bound_button_choice_one];
    value_65 = data_27d71c[bound_button_choice_two];
    if ((uint32)(menu_frame_counter - menu_navigation_int_30321c) >= 2) {
        menu_navigation_int_30322c = 0;
        menu_navigation_int_303228 = 0;
    }
    menu_navigation_int_30321c = menu_frame_counter;
    if (int_2f37f8) {
        menu_navigation_int_30322c = 3;
        current_menu_page_number_3 = menu_navigation_int_2f3804;
        LOW8(value_6) = int_2f37f8;
        if ((value_13 & 0xFCF6) != 0) {
            value_66 = 0;
            if (int_2f37f8 == 1)
                goto LABEL_342;
        }
        if (int_2f37f8 != 1 || int_2f3800) {
            if (int_2f37f8 == 1) {
                int_2f3800 = 0;
                current_menu_page_number_3 = menu_page_number;
                menu_navigation_int_2f3804 = menu_page_number;
                menu_cursor_row = selected_menu_row;
                menu_page_row_count = get_page_row_count(menu_page_number);
                menu_navigation_int_2f380c = selected_menu_row + 1;
                menu_navigation_int_2f3818 = menu_frame_counter;
                menu_navigation_int_2f3814 = -1;
                int_2f37f8 = 2;
            }
            page_row_count_5 = get_page_row_count(current_menu_page_number_3);
            buffer_2[0] = get_visible_row_count(current_menu_page_number_3);
            LOW32(value_6) = menu_page_row_count;
            value_71 = page_row_count_5 <= 0 || (current_menu_page_number_3 ^ menu_page_number | value_13 & 0xFCF6) != 0;
            if (value_71 || menu_page_row_count <= 0)
                goto LABEL_221;
            value_72 = 1200;
            if (!is_frame_rate_high)
                value_72 = 600;
            if (menu_frame_counter - menu_navigation_int_2f3818 > value_72) {
            LABEL_221:
                int_2f37f8 = 0;
                LOW8(value_6) = page_row_count_5 <= 0;
                if (page_row_count_5 <= 0 || menu_page_number != current_menu_page_number_3) {
                    value_66 = 1;
                } else {
                    current_menu_cursor_row = page_row_count_5 - 1;
                    if (menu_cursor_row < current_menu_cursor_row)
                        current_menu_cursor_row = menu_cursor_row;
                    LOW8(value_6) = set_page_selection_keep_scroll(current_menu_page_number_3, (uint32)current_menu_cursor_row);
                    value_66 = 1;
                    if (!value_71) {
                        text_6 = translate_text("Leonida: no row on this page contains ");
                        utf8_string_2 = copy_utf8_string(&menu_navigation_data_303300, &menu_navigation_data_30335a, text_6);
                        utf8_string_3 = copy_utf8_string(utf8_string_2, &menu_navigation_data_30335c, "\"");
                        utf8_string_4 = copy_utf8_string(utf8_string_3, &menu_navigation_data_30339e, &typed_name_text);
                        copy_utf8_string(utf8_string_4, &menu_navigation_data_3033a0, "\"");
                        set_game_text_translated(&menu_navigation_data_303300);
                        value_66 = 0;
                        text_7 = translate_text("No row on this page contains");
                        LOW8(value_6) = notify_formatted("%s \"%s\"", text_7, &typed_name_text);
                    }
                }
                goto LABEL_342;
            }
            current_colour_picker_state = &current_colour_picker_state_3;
            value_76 = 0;
            LOW32(value_144) = page_row_count_5;
            LOW32(text_23) = current_menu_page_number_3;
            while (2) {
                LOW32(current_selected_menu_row_9) = value_76;
                if (value_76 != 2) {
                    value_77 = menu_navigation_int_2f380c;
                    if (menu_navigation_int_2f380c >= (int)value_144)
                        value_77 = 0;
                    value_78 = (uint32)value_144 - value_77;
                    if ((int)value_78 >= LOW_INT32(buffer_2[0]))
                        value_78 = LOW32(buffer_2[0]);
                    if ((int)value_78 >= (int)value_6)
                        value_78 = (uint32)value_6;
                    LOW32(value_6) = menu_navigation_int_2f3814;
                    value_145 = value_78;
                    if (menu_navigation_int_2f3814 < 0) {
                        menu_navigation_int_2f380c = value_77;
                        menu_navigation_int_2f3814 = 0;
                        menu_row_action_at = menu_frame_counter;
                        if ((int)value_77 < menu_scroll_top_index ||
                            (value_79 = value_78 + value_77, (int)(value_78 + value_77) > LOW32(buffer_2[0]) + menu_scroll_top_index)) {
                            value_80 = value_78;
                            value_81 = value_77 + LOW32(buffer_2[0]);
                            if ((int)(value_77 + LOW32(buffer_2[0])) >= (int)value_144)
                                value_81 = value_144;
                            set_page_selection_keep_scroll(current_menu_page_number_3, value_81 - 1);
                            if ((uint32)get_active_theme_id() != 13 && (uint32)get_active_theme_id() != 18 &&
                                (uint32)get_active_theme_id() != 52 && (uint32)get_active_theme_id() != 53 &&
                                (uint32)get_active_theme_id() != 54) {
                                set_page_selection_keep_scroll((uint32)text_23, value_77);
                            }
                            current_menu_page_number_3 = (uint32)text_23;
                            value_79 = value_80 + value_77;
                            menu_navigation_int_2f3814 = 3 * (is_frame_rate_high != 0) + 3;
                        }
                        for (i = value_77; (int)i < value_79; ++i)
                            get_row_label_state(current_menu_page_number_3, i, current_colour_picker_state);
                        LOW32(value_6) = menu_navigation_int_2f3814;
                        LOW32(value_78) = value_145;
                    }
                    current_colour_picker_state_2 = current_colour_picker_state;
                    value_82 = menu_frame_counter - menu_row_action_at;
                    if (menu_frame_counter - menu_row_action_at >= (uint32)value_6) {
                        value_83 = value_78 + value_77;
                        value_84 = value_77;
                        while ((int)value_84 < value_83) {
                            value_85 = 90;
                            if (!is_frame_rate_high)
                                value_85 = 45;
                            if (value_82 >= value_85)
                                break;
                            LOW32(value_6) = get_row_label_state((uint32)text_23, value_84++, current_colour_picker_state_2);
                            if ((uint32)value_6 == 1)
                                goto LABEL_341;
                        }
                        current_colour_picker_state = current_colour_picker_state_2;
                        current_menu_page_number_3 = (uint32)text_23;
                        while ((int)value_77 < value_83) {
                            if ((uint32)get_row_label_state(current_menu_page_number_3, value_77, current_colour_picker_state) == 3 &&
                                (uint32)match_text_prefix(*(uint8 **)current_colour_picker_state_3.m256_f32, &typed_name_text)) {
                                int_2f37f8 = 0;
                                set_page_selection_keep_scroll(current_menu_page_number_3, value_77);
                                LOW8(value_6) = play_ui_sound(3);
                                goto LABEL_341;
                            }
                            ++value_77;
                        }
                        menu_navigation_int_2f3814 = -1;
                        value_66 = 0;
                        value_76 = current_selected_menu_row_9 + 1;
                        value_86 = menu_page_row_count <= (int)value_145;
                        LOW32(value_6) = menu_page_row_count - value_145;
                        menu_page_row_count -= value_145;
                        menu_navigation_int_2f380c = value_83;
                        if (!value_86)
                            continue;
                        goto LABEL_342;
                    }
                }
                break;
            }
        } else {
            if (menu_page_number == 133)
                restore_saved_menu_position();
            current_menu_search_data = menu_search_data;
            AT(uint32, menu_search_data, 1524) = menu_page_number;
            AT(uint32, current_menu_search_data, 1528) = selected_menu_row;
            AT(uint32, current_menu_search_data, 1532) = menu_scroll_top_index;
            AT(uint32, current_menu_search_data, 1536) = menu_tab_depth;
            wide_1 = *(uint128 *)&ymmword_303150.m256_f32[4];
            AT(uint128, current_menu_search_data, 1604) = *(uint128 *)ymmword_303150.m256_f32;
            AT(uint128, current_menu_search_data, 1620) = wide_1;
            wide_2 = *(uint128 *)&ymmword_2DF5C0.m256_f32[4];
            AT(uint128, current_menu_search_data, 1540) = *(uint128 *)ymmword_2DF5C0.m256_f32;
            AT(uint128, current_menu_search_data, 1556) = wide_2;
            wide_3 = *(uint128 *)&ymmword_2F6790.m256_f32[4];
            AT(uint128, current_menu_search_data, 1572) = *(uint128 *)ymmword_2F6790.m256_f32;
            AT(uint128, current_menu_search_data, 1588) = wide_3;
            build_menu_search_results(current_menu_search_data, menu_page_number, &typed_name_text);
            append_string_2 = append_string(data_2f6a60, "\"");
            utf8_string = copy_utf8_string(append_string_2, &menu_navigation_data_2f6aa0, &typed_name_text);
            append_string_3 = append_string(utf8_string, "\"  ");
            current_menu_search_data_2 = (uint32 *)menu_search_data;
            text_5 = "+";
            append_number_2 = append_number(append_string_3, AT(uint32, menu_search_data, 1504));
            if (!current_menu_search_data_2[378])
                text_5 = (char *)&data_265828;
            append_string(append_number_2, text_5);
            write_log_line("search p%d '%s': %d hits, %d here, more %d, pending %d", menu_page_number, &typed_name_text,
                           current_menu_search_data_2[376], current_menu_search_data_2[377], current_menu_search_data_2[378],
                           current_menu_search_data_2[379]);
            LOW8(value_6) = menu_search_data;
            value_68 = AT(uint32, menu_search_data, 1504);
            if (value_68) {
                int_2f37f8 = 0;
                if (value_68 == 1 && !AT(uint32, menu_search_data, 1516)) {
                    value_66 = 0;
                    LOW8(value_6) = jump_to_search_result(0);
                } else {
                    value_66 = 0;
                    open_menu_page(0x85u, 0, value_67);
                    step_to_selectable_row_3 = step_to_selectable_row(0x85u, 0xFFFFFFFF, 1u);
                    set_page_selection_keep_scroll(133, step_to_selectable_row_3);
                    ++game_native_call_count;
                    LOW8(value_6) = play_ui_sound(3);
                }
                goto LABEL_342;
            }
            if (!AT(uint32, menu_search_data, 1516)) {
                int_2f37f8 = 0;
                text_8 = translate_text("Leonida: no row in the menu contains ");
                utf8_string_5 = copy_utf8_string(&menu_navigation_data_3033a0, &menu_navigation_data_3033fa, text_8);
                utf8_string_6 = copy_utf8_string(utf8_string_5, &menu_navigation_data_3033fc, "\"");
                utf8_string_7 = copy_utf8_string(utf8_string_6, &menu_navigation_data_30343e, &typed_name_text);
                copy_utf8_string(utf8_string_7, &menu_navigation_int_303440, "\"");
                set_game_text_translated(&menu_navigation_data_3033a0);
                value_66 = 0;
                text_9 = translate_text("No row in the menu contains");
                LOW8(value_6) = notify_formatted("%s \"%s\"", text_9, &typed_name_text);
            LABEL_342:
                menu_navigation_int_303228 = value_66;
                return value_6;
            }
            int_2f3800 = 1;
        }
    LABEL_341:
        value_66 = 0;
        goto LABEL_342;
    }
    value_69 = (uint16)value_13 & ((uint16)(value_65 | value_64 | configured_button_code_3 | configured_button_code_2) | 0xFCF2) & 0xFFFB;
    if (menu_navigation_int_303228) {
        value_70 = value_69 | value_13 & 4;
        value_6 = value_70 != 0;
        menu_navigation_int_303228 = value_70 != 0;
        return value_6;
    }
    if (menu_navigation_int_30322c == 0 && (value_13 & 4) != 0) {
        value_73 = value_145;
        menu_navigation_int_303220 = 0;
        menu_navigation_int_30322c = 2 * (value_69 != 0) + 1;
        goto LABEL_232;
    }
    if (menu_navigation_int_30322c != 1)
        goto LABEL_590;
    if (value_69)
        goto LABEL_231;
    if (++menu_navigation_int_303220 > value_63)
        goto LABEL_231;
    if ((value_13 & 4) == 0) {
        menu_navigation_int_303224 = 0;
        value_73 = value_145;
        menu_navigation_int_30322c = 2;
    } else {
    LABEL_590:
        if (menu_navigation_int_30322c == 2 && value_69 | value_13 & 4) {
        LABEL_231:
            value_73 = value_145;
            menu_navigation_int_30322c = 3;
            goto LABEL_232;
        }
        if (menu_navigation_int_30322c == 2) {
            value_73 = value_145;
            if (++menu_navigation_int_303224 >= value_63 >> 1) {
                menu_navigation_int_30322c = 0;
                if (is_theme_header_art_shown) {
                    if ((uint32)(current_menu_page_number_2 - 105) > 4 ||
                        (value_92 = 25, !_bittest(&value_92, current_menu_page_number_2 - 105))) {
                        if ((uint32)(current_menu_page_number_2 - 200) >= 5 && !is_menu_in_alternate_style)
                            int_2f37f4 = 1;
                    }
                }
            }
        } else {
            value_73 = value_145;
            if ((value_13 & 4) == 0 && menu_navigation_int_30322c == 3 && !value_69)
                menu_navigation_int_30322c = 0;
        }
    }
LABEL_232:
    LOW8(value_143) = value_73 == 0;
    LOW8(value_142) = value_142 != 0;
    value_74 = value_13 & 0xFFFF3FFF;
    if ((uint32)(menu_frame_counter - menu_repeat_last_at) >= 2)
        value_74 = value_13;
    LOW8(value_144) = (uint32)(menu_frame_counter - menu_repeat_last_at) >= 2;
    LOW32(buffer_2[0]) = value_74;
    text_23 = &value_137;
    if (!(uint32)get_menu_row((char **)(uint32)menu_page_number, selected_menu_row, &value_137, buffer_1) ||
        (value_75 = 1, !is_option_selectable(&value_137))) {
        if (selected_menu_row < 0)
            current_selected_menu_row_4 = 0;
        else
            current_selected_menu_row_4 = selected_menu_row;
        selectable_row_near = find_selectable_row_near(menu_page_number, current_selected_menu_row_4);
        if ((uint32)get_menu_row((char **)(uint32)menu_page_number, selectable_row_near, &value_137, buffer_1) &&
            (text_23 = &value_137, is_option_selectable(&value_137))) {
            set_page_selection_keep_scroll((uint32)menu_page_number, selectable_row_near);
            value_75 = 1;
        } else {
            menu_row = get_menu_row((char **)(uint32)menu_page_number, selected_menu_row, &value_137, buffer_1);
            text_1 = 0;
            value_75 = menu_row != 0;
            if (menu_row)
                text_1 = &value_137;
            text_23 = text_1;
        }
    }
    value_87 = buffer_2[0] & 0x8000;
    if (value_75 && (buffer_2[0] & 0x8000) != 0 && !menu_navigation_int_303440 && value_139 == 16 && (uint32)to_option_index <= 0x9BB)
        pending_menu_row_action = to_option_index + 1;
    menu_navigation_int_303440 = buffer_2[0] & 0x8000;
    LOW8(value_145) = value_75;
    value_88 = menu_navigation_int_303444 == 0;
    menu_navigation_int_303444 = buffer_2[0] & 0x8000;
    if (value_87 != 0 && value_75 && value_88) {
        if (value_139 == 16) {
            if (to_option_index >= 2492) {
                list_item_hash = get_list_item_hash((uint32)to_option_index);
                list_item_hash_2 = list_item_hash;
                if (to_option_index <= 3003 && spawn_file_entry_state == 1)
                    current_spawn_file_name = &spawn_file_name;
                else
                    current_spawn_file_name = (int128 *)get_favorite_custom_name(list_item_hash);
                value_93 = 0;
            LABEL_351:
                queue_favorite_change(1, value_93, list_item_hash_2, 0, current_spawn_file_name);
                value_75 = value_145;
                goto LABEL_352;
            }
        } else if (value_139 == 25 && (uint32)to_option_index <= 0x146uLL && (menu_page_number == 39 || menu_page_number == 113)) {
            catalog_model_name = *((uint64 *)&data_2668f0 + 2 * (uint32)to_option_index);
            value_89 = 1;
        LABEL_329:
            queue_favorite_change(1, value_89, catalog_model_name, 0, 0);
            goto LABEL_352;
        }
        if (value_139 == 28 && menu_page_number == 41 && (uint32)open_menu_page_id <= 0x7A && to_option_index >= 0LL &&
            to_option_index < livery_sticker_split_count) {
            catalog_model_name =
                ((uint64) * (uint32 *)&data_271590[4 * open_menu_page_id] << 32) | *(uint32 *)(model_entry_table + 8LL * to_option_index);
            value_136 = 5;
        LABEL_328:
            value_89 = value_136;
            goto LABEL_329;
        }
        if (value_139 == 82 && menu_page_number == 121 && (uint32)get_part_hash_by_id((uint32)to_option_index)) {
            list_item_hash_2 = (uint32)get_part_hash_by_id((uint32)to_option_index);
            if (to_option_index < 100) {
                part_hash = get_part_hash_by_id((uint32)to_option_index);
                current_spawn_file_name = (int128 *)get_vehicle_name_by_hash(part_hash);
            } else {
                value_90 = (uint32)(to_option_index - 100);
                saved_item_count = get_saved_item_count();
                current_spawn_file_name = 0;
                if ((uint32)value_90 < saved_item_count)
                    current_spawn_file_name = (int128 *)(favorite_vehicle_list + 32 * value_90 + 28);
            }
            value_93 = 4;
            goto LABEL_351;
        }
        if (menu_page_number == 65 && value_139 == 54) {
            value_91 = to_option_index;
            if (value_91 < (int)count_search_matches(6u)) {
                value_89 = 6;
                catalog_model_name = get_catalog_model_name(to_option_index, (int64 *)&current_colour_picker_state_3);
                goto LABEL_329;
            }
        }
        if (menu_page_number == 114 && value_139 == 53) {
            nth_saved_item = find_nth_saved_item(2, to_option_index - 65542);
            if (nth_saved_item >= 0) {
                catalog_model_name = *(uint64 *)(favorite_vehicle_list + 32LL * (uint32)nth_saved_item + 16);
                value_136 = 2;
                goto LABEL_328;
            }
        }
    }
LABEL_352:
    value_88 = menu_navigation_int_303448 == 0;
    menu_navigation_int_303448 = value_87;
    value_94 = value_88;
    used_hotkeys = count_used_hotkeys();
    if (value_87 != 0 && value_75 && value_94) {
        used_hotkeys_2 = used_hotkeys;
        if (menu_page_number == 61) {
            if (selected_menu_row >= 7 && selected_menu_row - 7 < used_hotkeys) {
                remove_favourite_slot(selected_menu_row - 7);
                current_selected_menu_row_5 = selected_menu_row;
                if (current_selected_menu_row_5 >= (int)get_page_row_count(menu_page_number)) {
                    current_menu_page_number_4 = menu_page_number;
                    step_to_selectable_row_4 = (uint32)step_to_selectable_row(menu_page_number, selected_menu_row, 0xFFFFFFFF);
                    set_page_selection_keep_scroll(current_menu_page_number_4, step_to_selectable_row_4);
                }
            }
        } else if (*(&pointer_2381d0 + 3 * menu_page_number) && is_row_bindable(text_23)) {
            row_binding_id = get_row_binding_id(menu_page_number, text_23);
            value_95 = 0;
            current_favourite_slot_targets = favourite_slot_targets;
            while ((used_hotkeys_2 & ~(used_hotkeys_2 >> 31)) != value_95) {
                if (*current_favourite_slot_targets == row_binding_id) {
                    remove_favourite_slot(value_95);
                    text_11 = ": hotkey removed";
                    goto LABEL_366;
                }
                ++value_95;
                ++current_favourite_slot_targets;
            }
            if (used_hotkeys_2 == 6) {
                text_10 = translate_text("All 6 custom hotkeys are taken");
                show_refusal_message(text_10);
                text_11 = ": all 6 custom hotkeys taken";
            LABEL_366:
                show_leonida_message(text_22, text_11, -1);
                goto LABEL_368;
            }
            free_shortcut_key = find_free_shortcut_key();
            favourite_slot_targets[used_hotkeys_2] = row_binding_id;
            favourite_slot_values[used_hotkeys_2] = free_shortcut_key;
            int_2cb86c = 0;
            show_leonida_message(text_22, ": hotkey ", free_shortcut_key);
            ++game_native_call_count;
            play_ui_sound(3);
        LABEL_368:
            value_75 = value_145;
        }
    }
    value_88 = menu_message_text == 0;
    menu_message_text = value_87;
    if (value_88 && value_75 && value_87 != 0) {
        free_slot = find_free_slot_of_six();
        if (menu_page_number == 61) {
            current_selected_menu_row_6 = selected_menu_row;
            value_96 = current_selected_menu_row_6 - count_used_hotkeys();
            value_23 = value_96 - 8 < 0;
            value_97 = value_96 - 8;
            if (!value_23 && value_97 < free_slot) {
                remove_hotkey_slot(value_97);
                current_selected_menu_row_7 = selected_menu_row;
                if (current_selected_menu_row_7 >= (int)get_page_row_count(menu_page_number)) {
                    current_menu_page_number_5 = menu_page_number;
                    step_to_selectable_row_5 = (uint32)step_to_selectable_row(menu_page_number, selected_menu_row, 0xFFFFFFFF);
                    set_page_selection_keep_scroll(current_menu_page_number_5, step_to_selectable_row_5);
                }
            }
            goto LABEL_408;
        }
        if (menu_page_number != 70 && menu_page_number != 71 || value_139 != 53)
            goto LABEL_408;
        memset(&vector_7, 0, sizeof(vector_7));
        if (to_option_index < 4096) {
            if ((uint32)(to_option_index - 16) <= 0xB4) {
                value_100 = 24LL * (uint32)to_option_index;
                pointer_3 = &vector_7.m256_f32[1];
                amount_9 = *(float *)((char *)&data_223360 + value_100 - 384);
                value_98 = *(uint32 *)((char *)&data_223360 + value_100 - 380);
                value_99 = 0;
                vector_7.m256_f32[0] = amount_9;
                goto LABEL_383;
            }
            if ((uint32)(to_option_index - 2048) <= 9) {
                LOW32(vector_7.m256_f32[0]) = data_224d80[4 * (to_option_index - 2048)];
                LOW32(vector_7.m256_f32[1]) = to_option_index - 2048;
                value_102 = 2;
                goto LABEL_386;
            }
        } else if (to_option_index - 4096 < SDWORD1(selected_animation_state) && (uint32)animation_play_state == 2) {
            pointer_3 = &vector_7.m256_f32[2];
            *(uint64 *)vector_7.m256_f32 = JOIN64(menu_page_key_cache_id[to_option_index - 4096 + 134], selected_animation_state);
            value_98 = animation_list_category == 0;
            value_99 = value_98;
        LABEL_383:
            *(uint32 *)pointer_3 = value_98;
            value_101 = 0;
            if (!(animation_flag_choice ^ 5 | selected_spooner_list ^ 2))
                value_101 = (selected_spooner_index << 9) + 512;
            value_102 = value_101 | value_99 | (16 * animation_flag_choice);
        LABEL_386:
            LOW32(vector_7.m256_f32[2]) = value_102 | ((animation_option_second != 0) << 8);
            text_12 = translate_text(text_22);
            for (j = 0; j != 19; ++j) {
                value_103 = text_12[j];
                if (!value_103)
                    break;
                *((uint8 *)&vector_7.m256_f32[3] + j) = value_103;
            }
            do {
                value_104 = j;
                value_56 = j-- == 0;
            } while (!value_56 && (char)text_12[value_104] <= -65);
            *((uint8 *)&vector_7.m256_f32[3] + value_104) = 0;
            if (int_2cb930) {
                queue_favorite_change(1, 2, *(uint64 *)vector_7.m256_f32, LOW32(vector_7.m256_f32[2]), (int64)&vector_7.m256_f32[3]);
            } else {
                format_place_label(&current_colour_picker_state_3, (uint32 *)&vector_7);
                pointer_4 = &menu_navigation_data_2e2e78;
                for (k = 0; (free_slot & ~(free_slot >> 31)) != k; ++k) {
                    if (*(pointer_4 - 2) == LOW32(vector_7.m256_f32[0]) && *(uint64 *)(pointer_4 - 1) == *(uint64 *)&vector_7.m256_f32[1]) {
                        remove_hotkey_slot(k);
                        text_14 = ": hotkey removed";
                        goto LABEL_406;
                    }
                    pointer_4 += 8;
                }
                if (free_slot != 6) {
                    free_shortcut_key_2 = find_free_shortcut_key();
                    wide_4 = *(uint128 *)&vector_7.m256_f32[4];
                    value_105 = 32LL * free_slot;
                    *(uint128 *)((char *)&saved_place_slots + value_105) = *(uint128 *)vector_7.m256_f32;
                    *(uint128 *)((char *)&saved_place_slots + value_105 + 16) = wide_4;
                    hotkey_slot_values[free_slot] = free_shortcut_key_2;
                    int_2cb86c = 0;
                    show_leonida_message(&current_colour_picker_state_3, ": hotkey ", free_shortcut_key_2);
                    ++game_native_call_count;
                    play_ui_sound(3);
                    goto LABEL_407;
                }
                text_13 = translate_text("All 6 animation hotkeys are taken");
                show_refusal_message(text_13);
                text_14 = ": all 6 animation hotkeys taken";
            LABEL_406:
                show_leonida_message(&current_colour_picker_state_3, text_14, -1);
            }
        }
    LABEL_407:
        value_75 = value_145;
    }
LABEL_408:
    value_106 = menu_navigation_int_303554;
    menu_navigation_int_303554 = value_87;
    current_selected_menu_row_8 = selected_menu_row;
    value = get_value_for_special_id(menu_page_number);
    if (value_87 && !value_106) {
        value_107 = value;
        if (menu_page_number == 233 && selected_menu_row >= 9 && selected_menu_row - 9 < int_2e35e0) {
            chosen_ped_voice_index = selected_menu_row + 759;
            play_ui_sound(3);
        }
        if (menu_page_number == 244 && selected_menu_row >= 9 && selected_menu_row - 9 < int_2e39fc) {
            chosen_ped_style_index = selected_menu_row + 1271;
            play_ui_sound(3);
        }
        value_108 = current_selected_menu_row_8 - value_107;
        if (menu_page_number == 251 || menu_page_number == 230) {
            if (value_108 < 0)
                goto LABEL_425;
        } else if (value_108 < 0 || menu_page_number != 231) {
            goto LABEL_425;
        }
        if (value_108 < nearby_ped_count) {
            toggle_picked_entity((uint64 *)(nearby_ped_list + 24LL * (uint32)value_108));
            play_ui_sound(3);
        }
    }
LABEL_425:
    color_list_kind = 0;
    value_109 = value_87 != 0 && menu_navigation_int_303558 == 0;
    if (text_23 && !is_menu_input_captured)
        color_list_kind = get_color_list_kind((uint32)menu_page_number, text_23);
    menu_navigation_int_303558 = value_87;
    int_2f34f8 = color_list_kind != 0;
    if (color_list_kind != 0 && value_109) {
        if (color_list_kind != 60 || is_portal_view_blocking) {
            value_141 = 0xFFFFFF;
            *(uint128 *)ymmword_2F3550.m256_f32 = 0u;
            *(uint128 *)&ymmword_2F3550.m256_f32[4] = 0u;
            if (color_list_kind >= 64) {
                LOW32(text_23) = color_list_kind;
                picker_color_entry = get_picker_color_entry(color_list_kind, &vector_7);
                theme_settings_block = get_theme_settings_block();
                amount_10 = vector_7.m256_f32[0];
                theme_settings_block_2 = theme_settings_block;
                shift_color_hue_2 =
                    shift_color_hue_30(theme_settings_block[LOW_INT32(vector_7.m256_f32[0]) + 11] & 0xFFFFFF, (uint32)theme_accent_setting);
                value_141 = shift_color_hue_2;
                if ((uint32)theme_has_second_feature(picker_color_entry))
                    value_110 = (uint16)(255 * HIGH8(theme_settings_block_2[*picker_color_entry + 11]) + 50) / 0x64u;
                else
                    value_110 = -1;
                skip_to_nth_string_2 = skip_to_nth_string("Header", (uint8)text_23 & 0x3F);
                text_17 = translate_text(skip_to_nth_string_2);
                utf8_string_8 = copy_utf8_string(&data_2f35d8, &browser_option_flags, text_17);
                if ((picker_color_entry[1] & 1) != 0) {
                    append_string_4 = append_string(utf8_string_8, ": ");
                    text_18 = translate_text(*(&pointer_23e020 + (LOW32(amount_10) != *picker_color_entry)));
                    copy_utf8_string(append_string_4, &browser_option_flags, text_18);
                }
                amount_11 = *(float *)&text_23;
                goto LABEL_580;
            }
            value_111 = 0;
            text_15 = 0;
            if (value_75)
                text_15 = &value_137;
            buffer_2[0] = (int64)translate_text(*((uint8 **)text_15 + 1));
            page_row_count_6 = get_page_row_count(menu_page_number);
            while (*text_23 == 3 && value_111 < page_row_count_6) {
                if ((uint32)get_menu_row((char **)(uint32)menu_page_number, value_111, &vector_7, &current_colour_picker_state_3) &&
                    LOW8(vector_7.m256_f32[0]) == 4 &&
                    (uint32)get_color_list_kind((uint32)menu_page_number, &vector_7) == color_list_kind) {
                    buffer_2[0] = (int64)translate_text(*(uint8 **)&vector_7.m256_f32[2]);
                }
                ++value_111;
            }
            copy_utf8_string(&data_2f35d8, &browser_option_flags, buffer_2[0]);
            amount_11 = *(float *)&color_list_kind;
            if (color_list_kind == 60) {
                shift_color_hue_2 = get_current_color_value();
                value_141 = shift_color_hue_2;
            LABEL_579:
                value_110 = -1;
            LABEL_580:
                convert_rgb_to_hsv((int64)&ymmword_2F3550.m256_f32[4], shift_color_hue_2);
                ymmword_2F3550.m256_f32[0] = amount_11;
                LOW32(ymmword_2F3550.m256_f32[3]) = value_110;
                int_2f3510 = shift_color_hue_2;
                menu_navigation_int_2f3514 = value_110;
                text_21 = &value_137;
                block_2f3570 = colour_picker_state;
                int_2f3504 = menu_page_number;
                if (!(uint8)value_145)
                    text_21 = 0;
                int_2f3508 = *((uint32 *)text_21 + 7);
                long_2f3518 = *((uint64 *)text_21 + 2);
                int_2f3520 = game_blocking_state_flags;
                colour_picker_owner = 0;
                menu_navigation_int_2f353c = 0;
                int_2f350c = 0;
                int_2f3500 = 0;
                int_2f3524 = 0;
                int_2f352c = 0;
                int_2f3544 = 0;
                menu_navigation_long_2f3548 = 0;
                long_2f3534 = 0;
                commit_colour_picker_change();
                ++int_2f34f4;
                ++game_script_call_count;
                int_2f34f0 = 1;
                format_hex_color(&current_colour_picker_state_3, shift_color_hue_2);
                write_log_line("colour picker: %d, %s", LOW32(amount_11), (const char *)&current_colour_picker_state_3);
                LOW8(value_6) = play_ui_sound(3);
                int_2ed714 = 0;
                return value_6;
            }
            if (color_list_kind < 40) {
                text_19 = 0;
                if ((uint8)value_145)
                    text_19 = &value_137;
                if ((uint32)get_choice_color(text_23, **((uint32 **)text_19 + 2), &value_141)) {
                    shift_color_hue_2 = value_141;
                    amount_11 = *(float *)&color_list_kind;
                    goto LABEL_579;
                }
                amount_11 = *(float *)&color_list_kind;
                shift_color_hue_2 = theme_palette_colors[color_list_kind - 1] & 0xFFFFFF;
            } else {
                amount_11 = *(float *)&color_list_kind;
                shift_color_hue_2 = LOW32(ymmword_2CABD0.m256_f32[4 * color_list_kind - 157]) |
                                    (LOW32(ymmword_2CABD0.m256_f32[4 * color_list_kind - 159]) << 16) |
                                    (LOW32(ymmword_2CABD0.m256_f32[4 * color_list_kind - 158]) << 8);
            }
            value_141 = shift_color_hue_2;
            goto LABEL_579;
        }
        text_16 = translate_text("Not in a vehicle");
        show_refusal_message(text_16);
    }
    value_112 = value_146;
    value_113 = value_143 & value_142 & value_144;
    LOW8(value_144) = value_113;
    if (!(uint8)value_146) {
        if ((value_75 & value_113) != 1)
            goto LABEL_484;
        ++int_303170;
        if (value_137 == 1) {
            write_log_line("page %d '%s' a%d", value_138, text_22, to_option_index);
            open_menu_page(value_138, to_option_index, value_117);
        } else if (value_137 == 4 && value_139 || !value_137) {
            activate_menu_option(&value_137);
        } else {
            value_112 = value_146;
            value_75 = value_145;
            if (value_137 != 4 && value_137 != 2)
                goto LABEL_484;
            value_129 = 1;
            if (value_137 == 4 && menu_page_number == 148 && *pointer_5 > 0)
                value_129 = -*pointer_5;
            change_option_value(&value_137, value_129, 0);
        }
        goto LABEL_483;
    }
    if (!is_spooner_mode_on || menu_page_number != 64 || (uint32)is_tab_bar_page()) {
        current_menu_tab_depth_2 = menu_tab_depth;
        if (menu_tab_depth) {
            is_tab_bar_page_2 = is_tab_bar_page();
            if ((uint32)current_menu_tab_depth_2 != 1 || !is_tab_bar_page_2 || LOW32(ymmword_2DF5C0.m256_f32[0])) {
                if (menu_page_number == 70) {
                    current_menu_back_stack_depth = menu_back_stack_depth;
                    if (menu_back_stack_depth)
                        goto LABEL_459;
                } else {
                    current_menu_back_stack_depth = menu_back_stack_depth;
                    if (menu_back_stack_depth != 0 && menu_page_number == 71) {
                    LABEL_459:
                        current_menu_back_stack_depth_2 = current_menu_back_stack_depth;
                        value_114 = current_menu_back_stack_depth - 1;
                        value_115 = current_menu_back_stack_depth - 1LL;
                        menu_back_stack_depth = value_114;
                        value_116 = menu_page_key_cache_id[current_menu_back_stack_depth_2 + 70];
                        if (value_116 >= 0 && menu_page_number == 70) {
                            menu_page_key_cache_id[0] = value_116;
                            HIGH32(long_2c9a88) = -1;
                            HIGH32(block_2c9a90) = 0;
                            menu_page_scroll_offset = 0;
                        }
                        open_page_at_row(0x46u, (uint32)menu_page_key_cache_id[value_115 + 95], menu_page_key_cache_id[value_115 + 390]);
                        ++int_30355c;
                        goto LABEL_482;
                    }
                }
                value_118 = LOW32(ymmword_2DF5C0.m256_f32[current_menu_tab_depth_2 - 1]);
                value_119 = LOW32(ymmword_2F6790.m256_f32[current_menu_tab_depth_2 - 1]);
                menu_tab_depth = current_menu_tab_depth_2 - 1;
                open_page_at_row(value_118, value_119, LOW32(ymmword_303150.m256_f32[current_menu_tab_depth_2 - 1]));
            LABEL_482:
                ++game_native_call_count;
                play_ui_sound(4);
                goto LABEL_483;
            }
        } else if (menu_page_number) {
            set_page_selection_keep_scroll(0, 0);
            goto LABEL_482;
        }
        is_menu_open = 0;
        write_log_line("menu close");
        play_ui_sound(1);
        ++game_native_call_count;
    LABEL_483:
        value_112 = value_146;
        value_75 = value_145;
        goto LABEL_484;
    }
    menu_navigation_int_3030d8 = 1;
LABEL_484:
    value_120 = ((buffer_2[0] & 0x10) != 0) + 2 * ((LOW32(buffer_2[0]) >> 6) & 1);
    value_121 = (LOW32(buffer_2[0]) >> 7) & 1 | (LOW32(buffer_2[0]) >> 4) & 2;
    if (value_112 || (value_75 & (uint8)value_144) == 1 && value_137 == 1 || menu_page_number != menu_navigation_int_2cb9a8) {
        menu_navigation_int_2cb9a8 = menu_page_number;
        menu_navigation_int_303174 = menu_tab_depth;
        goto LABEL_492;
    }
    value_88 = menu_tab_depth == menu_navigation_int_303174;
    menu_navigation_int_2cb9a8 = menu_page_number;
    menu_navigation_int_303174 = menu_tab_depth;
    if (!value_88) {
    LABEL_492:
        menu_shoulder_button_bits = ((buffer_2[0] & 0x10) != 0) + 2 * ((LOW32(buffer_2[0]) >> 6) & 1);
        if (value_120)
            current_frame_time_microseconds_3 = frame_time_microseconds;
        else
            current_frame_time_microseconds_3 = 0;
        value_122 = (LOW32(buffer_2[0]) >> 7) & 1 | (LOW32(buffer_2[0]) >> 4) & 2;
        menu_hold_repeat_value = current_frame_time_microseconds_3;
        goto LABEL_496;
    }
    value_122 = (LOW32(buffer_2[0]) >> 7) & 1 | (LOW32(buffer_2[0]) >> 4) & 2;
    if ((uint32)(menu_frame_counter - menu_repeat_last_at) >= 2)
        value_122 = value_121 & menu_navigation_int_303178;
LABEL_496:
    menu_navigation_int_303178 = value_122;
    value_123 = 0;
    if (!(uint32)is_hold_repeat_complete(value_120, menu_shoulder_button_bits, menu_hold_repeat_value)) {
        value_123 = value_121 & ~value_122;
        if ((uint32)is_hold_repeat_complete(value_123, int_2ed714, settings_counter_value))
            value_120 = 0;
    }
    should_fire_repeat_step_3 = should_fire_repeat_step(value_120, &menu_shoulder_button_bits, (uint32 *)&menu_hold_repeat_value);
    if (value_120 != 3 && should_fire_repeat_step_3) {
        update_repeat_phase_timing(menu_hold_repeat_value);
        current_menu_page_number_6 = menu_page_number;
        step_to_selectable_row_6 = step_to_selectable_row(menu_page_number, selected_menu_row, (value_120 & 0xFFFFFFFE) - 1);
        set_page_selection_keep_scroll(current_menu_page_number_6, step_to_selectable_row_6);
        play_ui_sound(2);
    }
    value_124 = value_123 & int_2ed714;
    if (wardrobe_rebuild_flags)
        value_125 = menu_page_number == 27;
    else
        value_125 = 0;
    if (!value_124)
        menu_navigation_long_3030e8 = 0;
    should_fire_repeat_step_4 = should_fire_repeat_step(value_123, &int_2ed714, (uint32 *)&settings_counter_value);
    LOW8(text_23) = value_144 | value_112;
    if (!((((value_123 != 3) & should_fire_repeat_step_4 & (uint8)value_145) == 0) | ((uint8)(value_144 | value_112) | value_125) & 1) &&
        value_137 != 2) {
        if (!value_124 && (buffer_2[0] & (uint8)current_selected_menu_row_9 & 0xA0) != 0) {
            menu_navigation_long_3030e8 = (int64)pointer_5;
            if (pointer_5) {
                menu_frame_settings_copy = menu_navigation_data_2cabf0;
                menu_navigation_block_3030f0 = theme_color_slots;
                menu_navigation_int_303130 = is_colour_picker_open;
                menu_navigation_int_303134 = weather_override_mode;
                menu_navigation_int_303138 = *pointer_5;
            }
        }
        change_option_value(&value_137, (value_123 & 0xFFFFFFFE) - 1, value_124);
    }
    value_126 = buffer_2[0] & 0xC00;
    should_fire_repeat_step_5 = should_fire_repeat_step(value_126, &menu_navigation_data_303184, (uint32 *)&menu_navigation_int_303188);
    if (menu_page_number == 77 || menu_page_number == 95) {
        if (!value_126)
            goto LABEL_518;
    } else if (!value_126 || menu_page_number != 98) {
        goto LABEL_518;
    }
    if (value_126 != menu_navigation_int_303180) {
        current_note_page_selection = 0;
        note_page_selection += (_bittest((const int32 *)buffer_2, 0xBu) - 1) | 1;
        if (note_page_selection >= 0) {
            current_note_page_selection = 4;
            if (note_page_selection <= 4)
                current_note_page_selection = note_page_selection;
        }
        value_127 = 5;
        note_page_selection = current_note_page_selection;
        goto LABEL_527;
    }
LABEL_518:
    if (!(value_144 & 1 | !should_fire_repeat_step_5 | (uint8)(value_112 & 1 | (value_126 == 3072)))) {
        value_127 = 2;
        if ((uint32)is_tab_navigation_active()) {
            value_128 = (_bittest((const int32 *)buffer_2, 0xBu) - 1) | 1;
            if (menu_page_number == 193) {
                theme_tab_index = get_theme_tab_index();
                if (theme_tab_index >= 0) {
                    LOW32(ymmword_2F6790.m256_f32[menu_tab_depth - 1]) = (value_128 + theme_tab_index + 7) % 7;
                    set_selection_and_scroll(193, 0, 0);
                LABEL_527:
                    ++game_native_call_count;
                LABEL_557:
                    play_ui_sound(value_127);
                    goto LABEL_558;
                }
                step_to_selectable_row_7 = step_to_selectable_row(0xC1u, selected_menu_row, value_128);
                value_132 = 193;
                goto LABEL_555;
            }
            current_tab_index_3 = get_current_tab_index();
            step_to_selectable_row_7 = step_to_selectable_row(0, current_tab_index_3, value_128);
            if (!menu_page_number) {
                value_132 = 0;
            LABEL_555:
                step_to_selectable_row_9 = step_to_selectable_row_7;
            LABEL_556:
                set_page_selection_keep_scroll(value_132, step_to_selectable_row_9);
                goto LABEL_557;
            }
        LABEL_534:
            switch_to_tab(step_to_selectable_row_7);
            goto LABEL_557;
        }
        if ((uint32)is_tab_bar_page()) {
            current_tab_index_2 = get_current_tab_index();
            step_to_selectable_row_7 = step_to_selectable_row(0, current_tab_index_2, (_bittest((const int32 *)buffer_2, 0xBu) - 1) | 1u);
            goto LABEL_534;
        }
        switch (menu_page_number) {
        case 'M':
            goto LABEL_558;
        case '_':
            goto LABEL_558;
        case 'b':
            goto LABEL_558;
        }
        page_row_count_7 = get_page_row_count(menu_page_number);
        if (page_row_count_7 <= (int)get_visible_row_count((uint32)menu_page_number))
            goto LABEL_558;
        update_repeat_phase_timing(menu_navigation_int_303188);
        LOW32(value_145) = menu_page_number;
        current_selected_menu_row_9 = (uint32)selected_menu_row;
        value_143 = 1;
        current_menu_page_number_7 = menu_page_number;
        LOW32(value_144) = step_to_selectable_row(menu_page_number, 0xFFFFFFFF, 1u);
        value_142 = current_menu_page_number_7;
        value_130 = -1;
        step_to_selectable_row_8 = step_to_selectable_row(current_menu_page_number_7, 0, 0xFFFFFFFF);
        value_131 = current_selected_menu_row_9 - 10;
        if (_bittest((const int32 *)buffer_2, 0xBu)) {
            value_131 = current_selected_menu_row_9 + 10;
            step_to_selectable_row_9 = (uint32)value_144;
            if ((int)current_selected_menu_row_9 >= step_to_selectable_row_8)
                goto LABEL_586;
            step_to_selectable_row_9 = (uint32)step_to_selectable_row_8;
            if ((int)current_selected_menu_row_9 + 10 >= step_to_selectable_row_8)
                goto LABEL_586;
        } else {
            step_to_selectable_row_9 = (uint32)step_to_selectable_row_8;
            if ((int)current_selected_menu_row_9 <= (int)value_144)
                goto LABEL_586;
            step_to_selectable_row_9 = (uint32)value_144;
            if (value_131 <= (int)value_144)
                goto LABEL_586;
            value_143 = -1;
            value_130 = 1;
        }
        step_to_selectable_row_9 = (uint32)step_to_selectable_row(value_142, value_131 + value_130, value_143);
    LABEL_586:
        value_132 = (uint32)value_145;
        goto LABEL_556;
    }
LABEL_558:
    menu_navigation_int_303180 = value_126;
    if (!(value_126 | value_120))
        menu_scroll_repeat_phase = 0;
    current_menu_navigation_direction = menu_navigation_direction;
    value_133 = value_140;
    value_134 = 0;
    if (value_140)
        value_134 = menu_navigation_direction + frame_time_microseconds;
    menu_navigation_direction = value_134;
    if (current_menu_navigation_direction <= 0x7A11A && value_134 >= 0x7A11B && menu_tab_depth) {
        menu_tab_depth = 0;
        open_page_at_row(LOW32(ymmword_2DF5C0.m256_f32[0]), LOW32(ymmword_2F6790.m256_f32[0]), LOW32(ymmword_303150.m256_f32[0]));
        ++game_native_call_count;
        play_ui_sound(4);
    }
    menu_navigation_int_3030d8 = (menu_page_number == 64) & (uint8)menu_navigation_int_3030d8;
    if (menu_navigation_int_3030d8 && !value_133) {
        is_menu_open = 0;
        menu_navigation_int_3030d8 = 0;
        write_log_line("menu close");
        play_ui_sound(1);
        ++game_native_call_count;
    }
    if (((uint8)text_23 & 1) != 0 || (LOW32(buffer_2[0]) = buffer_2[0] & 0x8C00) != 0)
        keep_selection_and_scroll_valid();
    LOW8(value_6) = edited_option_value_pointer;
    if (edited_option_value_pointer != 0 && value_123 == 0) {
        value_135 = *(uint32 *)edited_option_value_pointer;
        edited_option_value_pointer = 0;
        if (edited_option_callback != 0 && (value_135 & 0x80000000) == 0)
            text_20 = *(const char **)(edited_option_callback + 8LL * value_135);
        else
            text_20 = (const char *)&data_265828;
        LOW8(value_6) = write_log_line("set p%d '%s' %d %s", menu_page_number, data_3031a0, value_135, text_20);
    }
    return value_6;
}

// Restores a pending selection and repairs highlight and scroll when page or row count changes.
char keep_selection_and_scroll_valid(void) {
    int page_row_count, value_2, value_3, value_4, value_5;
    uint32 value_1, current_selected_menu_row, selectable_row_near;
    bool page_note_rows, value_6;

    if (is_menu_open)
        page_row_count = get_page_row_count(menu_page_number);
    else
        page_row_count = -1;
    if (pending_page_row >= 0) {
        if (menu_page_number == pending_page_row && selected_menu_row == menu_opened_row &&
            (value_1 = menu_frame_counter - menu_navigation_int_3031ec, value_1 <= (uint32)scale_by_frame_rate(60))) {
            if (menu_navigation_int_3031e0 < page_row_count) {
                set_selection_and_scroll((uint32)menu_page_number, menu_navigation_int_3031e0, menu_navigation_int_3031e4);
                pending_page_row = -1;
                ++game_native_call_count;
            }
        } else {
            pending_page_row = -1;
        }
    }
    value_2 = menu_navigation_int_2cb9ac;
    if (menu_page_number != menu_navigation_int_2cb9ac || page_row_count != menu_navigation_int_2cb9b0) {
        value_3 = 0;
        menu_navigation_int_2cb9b0 = page_row_count;
        menu_navigation_int_2cb9ac = menu_page_number;
        if (page_row_count > 0) {
            value_6 = menu_page_number == value_2;
            value_4 = page_row_count - get_visible_row_count((uint32)menu_page_number);
            if (selected_menu_row < 0) {
                current_selected_menu_row = 0;
            } else if (selected_menu_row >= page_row_count) {
                current_selected_menu_row = page_row_count - 1;
            } else {
                current_selected_menu_row = selected_menu_row;
            }
            value_5 = value_4 & ~(value_4 >> 31);
            if (selected_menu_row < 0 || selected_menu_row >= page_row_count) {
                page_note_rows = 0;
            } else {
                page_note_rows = 1;
                if (menu_scroll_top_index > value_5)
                    page_note_rows = (uint32)get_page_note_rows(menu_page_number, 0) != 0;
            }
            selectable_row_near = find_selectable_row_near(menu_page_number, current_selected_menu_row);
            if (page_note_rows) {
                if (selectable_row_near == current_selected_menu_row) {
                LABEL_30:
                    LOW8(value_2) = value_6;
                    LOW8(value_3) = value_6;
                    game_native_call_count += value_3;
                    return value_2;
                }
            } else if (selected_menu_row < 0 && (int)step_to_selectable_row(menu_page_number, 0xFFFFFFFF, 1u) < 0) {
                goto LABEL_30;
            }
            if (menu_scroll_top_index > value_5)
                menu_scroll_top_index = value_5;
            set_page_selection_keep_scroll((uint32)menu_page_number, selectable_row_near);
            ++game_native_call_count;
            LOW8(value_2) = selected_menu_row;
            menu_opened_row = selected_menu_row;
        }
    }
    return value_2;
}

// Sets the selected row and moves the scroll so that it stays visible.
int64 set_selection_and_scroll(int64 arg_1, int arg_2, int arg_3) {
    int visible_row_count, value_1, page_row_count, value_2, value_3, page_row_count_2, page_row_count_3, step_to_selectable_row_2, value_4,
        current_menu_scroll_top_index, step_to_selectable_row_3, page_row_count_4;
    int64 result;
    bool value_5;
    int *current_game_native_call_count;

    visible_row_count = get_visible_row_count(arg_1);
    if (arg_2 < arg_3)
        arg_3 = arg_2;
    value_1 = arg_2 - visible_row_count + 1;
    if (arg_2 >= visible_row_count + arg_3)
        arg_3 = arg_2 - visible_row_count + 1;
    if ((uint32)get_active_theme_id() == 13 || (uint32)get_active_theme_id() == 18 || (uint32)get_active_theme_id() == 52 ||
        (uint32)get_active_theme_id() == 53 || (uint32)get_active_theme_id() == 54) {
        if (arg_2 < visible_row_count)
            value_1 = 0;
        arg_3 = value_1;
    }
    if (((uint32)get_active_theme_id() == 33 || (uint32)get_active_theme_id() == 51) && !(uint32)get_page_note_rows(arg_1, 0)) {
        page_row_count = get_page_row_count(arg_1) - visible_row_count;
        arg_3 = arg_2 + (visible_row_count - ((uint32)get_active_theme_id() == 51)) / -2;
        if (arg_3 >= page_row_count)
            arg_3 = page_row_count;
    }
    if ((uint32)get_page_note_rows(arg_1, 0)) {
        value_2 = arg_3;
    } else {
        page_row_count_3 = get_page_row_count(arg_1) - visible_row_count;
        page_row_count_2 = page_row_count_3;
        if (arg_3 < page_row_count_3)
            page_row_count_3 = arg_3;
        page_row_count_4 = page_row_count_3;
        if (page_row_count_3 <= 0 || arg_2 >= visible_row_count ||
            (step_to_selectable_row_2 = step_to_selectable_row(arg_1, 0xFFFFFFFF, 1u), value_2 = 0, step_to_selectable_row_2 != arg_2)) {
            if (arg_3 >= page_row_count_2 || arg_2 < page_row_count_2) {
                value_2 = page_row_count_4;
            } else {
                step_to_selectable_row_3 = step_to_selectable_row(arg_1, 0, 0xFFFFFFFF);
                value_2 = page_row_count_4;
                if (step_to_selectable_row_3 == arg_2)
                    value_2 = page_row_count_2;
            }
        }
    }
    value_3 = value_2 & ~(value_2 >> 31);
    if ((uint32)get_page_note_rows(arg_1, 0))
        result = count_page_options(arg_1);
    else
        result = -1;
    value_4 = arg_2 - result;
    if ((int)result < 0)
        value_4 = value_3;
    if (arg_2 < (int)result)
        value_4 = value_3;
    value_5 = (uint32)arg_1 == menu_page_number;
    current_menu_scroll_top_index = menu_scroll_top_index;
    menu_page_number = arg_1;
    menu_scroll_top_index = value_4;
    selected_menu_row = arg_2;
    if (!value_5) {
        current_game_native_call_count = &game_native_call_count;
    LABEL_38:
        ++*current_game_native_call_count;
        return result;
    }
    current_game_native_call_count = &option_change_revision;
    if ((int)result >= 0 || value_4 != current_menu_scroll_top_index)
        goto LABEL_38;
    return result;
}

// Probably: says whether grid style rows fit so no scrolling is needed.
int64 is_list_end_visible(void) {
    int64 value_1;
    int current_selected_menu_row;

    LOW32(value_1) = 0;
    if ((uint32)get_page_note_rows(menu_page_number, 0)) {
        current_selected_menu_row = selected_menu_row;
        if (current_selected_menu_row < (int)count_page_options(menu_page_number))
            return *(double *)&menu_visible_height >= (double)(selected_menu_row - menu_scroll_top_index + 1);
    } else {
        LOW32(value_1) = 1;
    }
    return (uint32)value_1;
}

// ============================================================================
//  Tabs And Pages
// ============================================================================

// Says whether an option's kind byte is one the highlight may rest on.
int64 is_option_selectable(uint8 *text) {
    return (uint8)(*text - 7) < 0xFEu;
}

// Puts every tab back to its start position.
int64 reset_all_tab_positions(void) {
    int i;
    int64 result;

    for (i = 0;; ++i) {
        if (i == 8) {
            result = switch_to_tab(8u);
            continue;
        }
        if (i == 19)
            break;
    }
    return result;
}

// Selects a row on a page, keeping the scroll position if it is the current page.
int64 set_page_selection_keep_scroll(int64 arg_1, int64 arg_2) {
    if ((uint32)arg_1 == menu_page_number)
        return set_selection_and_scroll(arg_1, arg_2, menu_scroll_top_index);
    else
        return set_selection_and_scroll(arg_1, arg_2, 0);
}

// Probably: says whether the current menu style and page allow the tab-like handling.
int64 is_tab_bar_page() {
    int64 value_1;

    if ((uint32)is_new_menu_style_active() || (LOW32(value_1) = 0, menu_page_number == 143) && (uint32)does_theme_use_new_style()) {
        LOW32(value_1) = 0;
        if (menu_page_number != 77 && menu_page_number != 95 && menu_page_number != 98)
            return menu_page_number != 243;
    }
    return (uint32)value_1;
}

// Clears the page history and opens the start page of the chosen tab.
int64 switch_to_tab(uint32 arg_1) {
    int64 value_1, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_1 <= 0x12) {
        menu_tab_depth = 0;
        set_page_selection_keep_scroll(0, arg_1);
        result = open_menu_page(*((uint8 *)&data_225d50 + 48 * arg_1 + 1), 0, value_1);
        ++game_native_call_count;
    }
    return result;
}

extern Vec256 ymmword_2F6790;
extern Vec256 ymmword_2DF5C0;

// Finds which tab the current page or its history root belongs to.
int64 get_current_tab_index(void) {
    int page_row_count;
    int64 result, value_1, value_2;
    float amount_1;
    uint8 *pointer_1;

    page_row_count = get_page_row_count(0);
    if (menu_page_number)
        result = menu_tab_depth == 0 ? -1 : LOW32(ymmword_2F6790.m256_f32[0]) | (uint32) - (LOW32(ymmword_2DF5C0.m256_f32[0]) != 0);
    else
        result = (uint32)selected_menu_row;
    if ((uint32)result >= page_row_count) {
        if (menu_tab_depth)
            amount_1 = ymmword_2DF5C0.m256_f32[0];
        else
            amount_1 = *(float *)&menu_page_number;
        pointer_1 = (uint8 *)&menu_navigation_data_225d51;
        value_1 = 0;
        value_2 = page_row_count & (uint32) ~(page_row_count >> 31);
        result = 0;
        while (value_2 != value_1) {
            if (LOW32(amount_1) == *pointer_1)
                return (uint32)value_1;
            ++value_1;
            pointer_1 += 48;
        }
    }
    return result;
}

// Keeps the given row if selectable, else finds the nearest selectable row.
int64 find_selectable_row_near(uint32 arg_1, uint32 arg_2) {
    int is_option_selectable_2;
    int64 result;
    uint8 buffer_1[200];
    uint8 buffer_2[72];

    *(uint32 *)get_thread_text_buffer() = 1;
    if ((uint32)get_menu_row((char **)arg_1, arg_2, buffer_2, buffer_1)) {
        is_option_selectable_2 = is_option_selectable(buffer_2);
        *(uint32 *)get_thread_text_buffer() = 0;
        if (is_option_selectable_2)
            return arg_2;
    } else {
        *(uint32 *)get_thread_text_buffer() = 0;
    }
    result = step_to_selectable_row(arg_1, arg_2, 0xFFFFFFFF);
    if ((int)result > (int)arg_2)
        return step_to_selectable_row(arg_1, arg_2, 1u);
    return result;
}

// Selects a row on a page and remembers it for retry if the page is not filled yet.
int64 open_page_at_row(uint32 arg_1, int64 arg_2, uint32 arg_3) {
    int value_1;
    uint32 value_2;
    int64 result;

    value_1 = arg_2;
    if (arg_1 == 193 && menu_page_number == 193)
        ++game_native_call_count;
    if ((int)arg_2 >= (int)get_page_row_count(arg_1)) {
        LOW32(arg_2) = step_to_selectable_row(arg_1, 0, 0xFFFFFFFF);
        value_2 = arg_1;
    } else {
        value_2 = -1;
    }
    set_selection_and_scroll(arg_1, arg_2, arg_3);
    pending_page_row = value_2;
    menu_navigation_int_3031e0 = value_1;
    menu_navigation_int_3031e4 = arg_3;
    menu_opened_row = selected_menu_row;
    result = (uint32)menu_frame_counter;
    menu_navigation_int_3031ec = menu_frame_counter;
    return result;
}

extern Vec256 ymmword_2F6790;

// Enters a page: prepares its data, pushes history and picks the selected row. Careful: this C does not know
// where the original gets rax from; the ELF uses the exact code.
int64 open_menu_page(uint32 arg_1, uint32 arg_2, int64 arg_3) {
    uint64 value_1, value_45, value_73;
    uint32 value_2, value_4, value_6, value_12, value_16, value_33, value_44, value_68, value_71, k, value_83;
    int64 value_3, value_7, current_bodyguard_handles, value_8, j, value_9, value_14, value_15, value_17, value_19, value_21, i, value_24,
        entry;
    int64 result, value_29, value_30, value_31, value_32, value_35, value_40, value_42, value_43, ready_outfit_list,
        current_item_info_records, game_global_pointer, value_47, m;
    int64 current_saved_list_header, value_56, current_nearby_ped_list, value_57, value_58, value_59, game_global_pointer_2,
        game_global_pointer_3, game_global_pointer_4, value_60, value_61, value_62, ready_outfit_list_2, value_65;
    int64 value_66, value_67, value_69, value_70, value_72, current_model_entry_table, value_74, value_76, ready_outfit_list_3, value_78,
        value_80, value_84, value_87, value_91;
    int64 value_92, ready_outfit_list_4;
    uint8 value_5, value_22;
    int current_menu_back_stack_depth, current_spawned_ped_first_mask, value_10, value_11, value_13, value_18, value_20, value_25, value_26,
        value_27, value_34, step_to_selectable_row_2, value_38, value_39;
    int value_41, value_46, value_48, value_49, value_50, value_51, value_52, value_53, value_54, value_55, is_valid, value_63, value_64,
        value_75;
    int value_77, value_79, value_81, ped_gender_letter, value_82, value_85, value_86, value_88, value_89, value_90, value_93;
    bool value_23, value_37;
    int128 wide_1, wide_2, wide_3;
    int64 value_28;
    Vec256 vector_1, vector_2;
    uint16 value_36;
    uint32 *current_current_page_row_table;
    int *current_is_spooner_edit_button_down;
    char *text_1;
    uint8 *text;
    char *text_2;
    uint8 *text_3;
    uint32 *entry_2;
    uint32 *pointer_1;
    int *current_channel_filter_kind;
    int *current_selected_brand_group;
    char *text_4;
    uint8 *pointer_2;
    uint32 *theme_settings_block;
    uint64 *bodyguard_slot;
    uint64 *pointer_3;
    int *pointer_4;
    uint32 *pointer_5;
    int64 buffer_1[24];
    uint32 buffer_2[12];

    // Never set in the original either: leftovers of the registers.
    value_9 = 0;
    value_1 = arg_2;
    value_2 = arg_1;
    value_3 = arg_2;
    value_4 = arg_2 - 1;
    if (arg_1 == 63 && arg_2 - 1 < 6) {
        animation_flag_choice = arg_2;
        goto LABEL_3;
    }
    if (arg_1 - 72 >= 0xFFFFFFFE) {
        if (menu_page_number == 70) {
            current_menu_back_stack_depth = menu_back_stack_depth;
            if (menu_back_stack_depth > 23)
                goto LABEL_64;
        } else {
            current_menu_back_stack_depth = menu_back_stack_depth;
            if (menu_back_stack_depth >= 24 || menu_page_number != 71) {
                if (menu_page_number != 71) {
                    menu_back_stack_depth = 0;
                    push_page_history();
                    menu_page_key_cache_id[0] = -1;
                    animation_list_category = arg_2;
                }
            LABEL_64:
                menu_page_subgroup = -1;
                value_92 = arg_1;
                if (arg_1 == 70 && (int)arg_2 >= 0x100000) {
                    value_15 = 0;
                    value_16 = arg_2 - 0x100000;
                    if (arg_2 >= 0x100009)
                        value_16 = 0;
                    menu_page_subgroup = value_16;
                    value_17 = 181;
                    if (value_16 == 5)
                        value_17 = 10;
                    value_18 = 0;
                    value_91 = value_17;
                    LOW32(ready_outfit_list_4) = value_16;
                    while (1) {
                        if (value_15 == value_91) {
                            menu_subgroup_row_count = value_18;
                            menu_page_key_cache_id[0] = -1;
                            HIGH32(long_2c9a88) = 0;
                            goto LABEL_102;
                        }
                        if (value_16 == 5) {
                            text_1 = (char *)&data_224d80 + 16 * value_15 + 8;
                        } else {
                            if (value_16 != (data_223360[24 * value_15 + 8] & 0xF)) {
                                value_25 = value_18;
                                goto LABEL_88;
                            }
                            text_1 = &data_223360[24 * value_15 + 16];
                        }
                        text = translate_text(*(uint8 **)text_1);
                        value_19 = (uint32)value_18;
                        value_93 = value_18 + 1;
                        value_16 = ready_outfit_list_4;
                        value_20 = value_18 & (value_18 >> 31);
                        while ((int)value_19 > 0) {
                            value_21 = *((uint8 *)&menu_page_key_cache_id[17] + value_19 + 3);
                            text_2 = &data_223360[24 * value_21 + 16];
                            if (value_16 == 5)
                                text_2 = (char *)&data_224d80 + 16 * (uint32) * ((uint8 *)&menu_page_key_cache_id[17] + value_19 + 3) + 8;
                            text_3 = translate_text(*(uint8 **)text_2);
                            for (i = 0;; ++i) {
                                value_22 = text_3[i];
                                if (!value_22) {
                                    value_16 = ready_outfit_list_4;
                                    goto LABEL_86;
                                }
                                value_23 = value_22 <= text[i];
                                if (value_22 != text[i])
                                    break;
                            }
                            value_16 = ready_outfit_list_4;
                            if (value_23)
                                goto LABEL_86;
                            *((uint8 *)&menu_page_key_cache_id[18] + value_19--) = value_21;
                        }
                        LOW32(value_19) = value_20;
                    LABEL_86:
                        value_24 = (int)value_19;
                        value_2 = value_92;
                        *((uint8 *)&menu_page_key_cache_id[18] + value_24) = value_15;
                        value_25 = value_93;
                    LABEL_88:
                        ++value_15;
                        value_18 = value_25;
                    }
                }
                if (arg_1 != 70) {
                    result = find_entry_by_name(arg_2 - (uint32)long_2c9a88);
                    if (!result)
                        return result;
                    pointer_1 = (uint32 *)result;
                    copy_name_24(&data_2c9c80, result + 8);
                    wide_1 = *pointer_1;
                    value_2 = value_92;
                    animation_play_state = 1;
                    selected_animation_state = wide_1;
                    goto LABEL_102;
                }
                if (menu_page_key_cache_id[0] < 0 || (int)arg_2 < (int)long_2c9a88 ||
                    (int)arg_2 >= HIGH32(long_2c9a88) + (int)long_2c9a88) {
                    has_custom_page_title = 0;
                } else {
                    entry = find_entry_by_name(arg_2 - (uint32)long_2c9a88);
                    has_custom_page_title = 0;
                    if (entry) {
                        entry_2 = (uint32 *)entry;
                        copy_name_24(&has_custom_page_title, entry + 8);
                        menu_page_key_cache_id[0] = arg_2;
                        HIGH32(block_2c9a90) = 0;
                        menu_page_scroll_offset = 0;
                        LOW32(long_2c9a88) = *entry_2;
                        value_26 = entry_2[1];
                        value_2 = value_92;
                    LABEL_101:
                        HIGH32(long_2c9a88) = value_26;
                    LABEL_102:
                        set_page_selection_keep_scroll(value_2, 0);
                        ++int_30355c;
                        ++game_native_call_count;
                        return play_ui_sound(3);
                    }
                }
                value_26 = -1;
                menu_page_key_cache_id[0] = arg_2;
                HIGH32(block_2c9a90) = 0;
                menu_page_scroll_offset = 0;
                LOW32(long_2c9a88) = 0;
                goto LABEL_101;
            }
        }
        if (menu_page_number == 70)
            value_10 = menu_page_key_cache_id[0];
        else
            value_10 = -1;
        menu_page_key_cache_id[current_menu_back_stack_depth + 71] = value_10;
        menu_page_key_cache_id[menu_back_stack_depth + 390] = menu_scroll_top_index;
        value_14 = menu_back_stack_depth++;
        menu_page_key_cache_id[value_14 + 95] = selected_menu_row;
        goto LABEL_64;
    }
    if (arg_1 - 163 <= 1) {
        *(uint64 *)&arg_2 = arg_2;
        store_preview_color_request(arg_1, arg_2);
    }
    switch (arg_1) {
    case 0x78u:
        dress_target_mode = 0;
        goto LABEL_3;
    case 0xACu:
        LOW8(arg_3) = shared_helper_state == 0 || (int)arg_2 <= 0;
        if (!(uint8)arg_3)
            AT(uint8, shared_helper_state, 48735) = arg_2;
        goto LABEL_3;
    case 0xC2u:
        int_2f68c8 = 0;
        atomic_compare_exchange(&teleport_file_request, 10, 0);
        goto LABEL_3;
    case 0xFEu:
        selected_media_folder = arg_2;
        int_2c9a6c = 0;
        ++game_native_call_count;
        goto LABEL_3;
    case 0xD8u:
        selected_mission_category = arg_2;
        goto LABEL_3;
    case 0xD2u:
        is_mods_page_refresh_needed = 1;
        goto LABEL_3;
    }
    if (arg_1 == 217 && arg_2 < 0x6F) {
        selected_mission_index = arg_2;
        last_option_press_frame = 0x80000000;
        goto LABEL_3;
    }
    if (arg_1 != 248) {
    LABEL_3:
        if ((arg_1 & 0xFE) == 186 || arg_1 - 245 < 3) {
            spawn_file_page_id = 0;
            spawn_file_state = 0;
            ++menu_page_open_count;
        }
        value_5 = arg_1;
        if (arg_1 != 129 && arg_1 != 125)
            goto LABEL_24;
        if (arg_2 > 0xE) {
            value_6 = arg_2;
            if (arg_1 != 125 || arg_2 < 0x10000)
                goto LABEL_24;
        } else {
            open_model_list_id = arg_2;
            value_6 = *((uint32 *)&pointer_23be60 + 6 * arg_2 + 3);
        }
        vehicle_list_range = value_6;
    LABEL_24:
        is_spooner_edit_button_down = 0;
        switch ((char)arg_1) {
        case 'I':
            selected_catalog_category = arg_2;
            int_2c9a38 = 0;
            value_5 = 73;
            goto LABEL_115;
        case 'J':
            goto LABEL_50;
        case 'K':
            value_12 = 0;
            value_5 = 75;
            if (arg_2 < 0x1A)
                value_12 = arg_2;
            edited_weapon_index = value_12;
            goto LABEL_115;
        case 'L':
            collect_spawned_history();
            value_5 = 76;
            goto LABEL_115;
        case 'M':
            value_11 = 0;
            int_2cae64 = arg_2;
            note_page_selection = 2;
            if ((arg_2 & 0x80000000) != 0) {
                *(uint64 *)&arg_2 = 0;
            } else {
                *(uint64 *)&arg_2 = 0;
                if ((int)value_1 < spawned_history_count) {
                    value_11 = spawned_history_entries[2 * value_3];
                    *(uint64 *)&arg_2 = spawned_history_entries[2 * value_3 + 1];
                }
            }
            select_spooner_object(value_11, arg_2);
            value_5 = 77;
            goto LABEL_115;
        default:
            if ((uint8)arg_1 == 95) {
                menu_navigation_int_2ed868 = 0;
                long_2ed860 = 0;
                value_5 = 95;
                current_is_spooner_edit_button_down = &int_2ed870;
                goto LABEL_49;
            }
            if ((uint8)arg_1 == 98) {
                arg_3 = current_page_row_table;
                value_7 = 128;
                option_page_row_base = 0;
                *(uint64 *)&arg_2 = 0;
                value_5 = 98;
                current_current_page_row_table = (uint32 *)current_page_row_table;
                while (value_7) {
                    *current_current_page_row_table++ = 0;
                    --value_7;
                }
                if (selected_spooner_list == 1) {
                    current_bodyguard_handles = bodyguard_handles;
                    current_spawned_ped_first_mask = spawned_ped_first_mask;
                    value_8 = 8;
                    for (j = 0; j != 32; ++j) {
                        if (*(uint128 *)(value_9 + value_8 - 8) != 0 && !_bittest(&current_spawned_ped_first_mask, j)) {
                            *(uint64 *)(arg_3 + value_8 - 8) = *(uint64 *)(value_9 + value_8 - 8);
                            *(uint64 *)&arg_2 = arg_2 + 1;
                            AT(uint64, arg_3, value_8) = AT(uint64, value_9, value_8);
                            option_page_row_base = arg_2;
                        }
                        value_8 += 16;
                    }
                }
            }
            break;
        }
        goto LABEL_50;
    }
    current_saved_list_header = saved_list_header;
    value_5 = -8;
    *(uint32 *)saved_list_header = -1;
    AT(uint32, current_saved_list_header, 4) = arg_2 + 1;
    current_is_spooner_edit_button_down = &is_spooner_edit_button_down;
LABEL_49:
    *current_is_spooner_edit_button_down = 0;
LABEL_50:
    if (value_2 != 72 || (int)current_menu_page >= 0 || (uint32)current_menu_page == -2) {
        switch (value_2) {
        case 0xA1u:
            ready_outfit_list_4 = value_3;
            has_parked_animations_changed = 1;
            break;
        case 0x96u:
            ready_outfit_list_4 = value_3;
            nearby_ped_count = 0;
            nearby_list_refresh_flags = 1;
            break;
        case 0x63u:
            value_13 = 0;
            ready_outfit_list_4 = value_3;
            if (value_4 < 2)
                value_13 = value_1;
            int_2ee27c = value_13;
            break;
        default:
        LABEL_115:
            ready_outfit_list_4 = value_3;
            if (value_2 == 123 && (uint32)value_1 < 0x18)
                open_vehicle_class = value_1;
            break;
        }
    } else {
        LOW32(current_menu_page) = 0;
        ready_outfit_list_4 = value_3;
    }
    switch (value_5) {
    case 'd':
        *(uint32 *)weapon_editor_data = 0;
        value_27 = 0;
        int_2f2404 = 1;
        if (value_4 < 2)
            value_27 = value_1;
        weapon_editor_target_kind = value_27;
        break;
    case 'e':
        selected_list_owner_id = value_1;
        AT(uint32, weapon_mod_option_list, 4) = 0;
        int_2f2404 = value_1 + 2;
        break;
    case 'f':
    case 'g':
    case 'h':
    case 'i':
    case 'j':
        break;
    case 'k':
        open_entry_type = value_1;
        break;
    case 'l':
        radio_list_page_id = value_1;
        sorted_list_page_id = -1;
        break;
    case 'm':
        sorted_list_source_id = value_1;
        radio_list_cache_id = -2;
        break;
    default:
        if (value_5 == 188) {
            current_channel_filter_kind = &channel_filter_kind;
        } else {
            if (value_5 != 199)
                break;
            current_channel_filter_kind = &selected_list_entry;
        }
        *current_channel_filter_kind = value_1;
        break;
    }
    switch (value_2) {
    case 0x16u:
        goto LABEL_140;
    case 0xA8u:
        collectibles_category_index = value_1;
        break;
    case 0x94u:
        *(uint64 *)&arg_2 = -1;
        build_menu_search_results(menu_shared_list_data, 0xFFFFFFFF, 0);
        break;
    case 0x8Eu:
        title_page_variant = value_1;
        int_2fffd8 = 1;
        break;
    }
    value_28 = (uint32)value_1 != 0;
    LOW32(value_29) = value_2;
    HIGH32(value_29) = value_2;
    LOW32(value_30) = value_2;
    HIGH32(value_30) = value_2;
    LOW32(value_31) = value_2;
    HIGH32(value_31) = value_2;
    LOW32(value_32) = value_2;
    HIGH32(value_32) = value_2;
    *(uint64 *)&wide_2 = value_29 & 0xFEFFFFFFFFLL;
    *((uint64 *)&wide_2 + 1) = value_30;
    *(uint64 *)&wide_3 = value_31;
    *((uint64 *)&wide_3 + 1) = value_32;
    *(uint128 *)vector_1.m256i_i8 = wide_2;
    *(uint128 *)&vector_1.m256i_u64[2] = wide_3;
    vector_2 = v256_pcmpeqd(vector_1, (Vec256)menu_navigation_block_244cc0);
    if ((mm_movemask_epi8(
             v_psllw((Vec128)(*(uint128 *)&PUT_DOWN(v_packssdw(*(Vec128 *)vector_2.m256i_i8, *(Vec128 *)&vector_2.m256i_u64[2])) &
                              *(uint128 *)&PUT_DOWN(v_pinsrw(v_pbroadcastb((Vec128)0xFFu), *(Vec128 *)(&arg_3 - 1), 7))),
                     15)) &
         0xAAAA) != 0) {
        if (value_2 - 233 <= 1) {
            has_fearless_list_changed = 1;
            goto LABEL_148;
        }
    LABEL_140:
        if (value_5 == 0xF4 || value_5 == 189) {
            has_object_list_changed = 1;
            goto LABEL_147;
        }
        if ((value_2 & 0xFE) == 0xE6 ||
            (value_33 = value_5 - 229, value_33 <= 0x16) && (value_34 = 4194313, _bittest(&value_34, value_33))) {
            nearby_list_refresh_flags = 1;
            goto LABEL_147;
        }
        if ((int)value_1 <= 255) {
            if ((uint32)(value_1 - 16) >= 0x33) {
                value_53 = 0;
                if (value_4 < 2)
                    value_53 = value_1;
                goto LABEL_241;
            }
            value_88 = 2;
        } else {
            value_88 = 3;
        }
        value_53 = value_88;
    LABEL_241:
        dress_target_mode = value_53;
        if ((int)value_1 >= 16 && value_53 == 2)
            dress_bodyguard_number = value_1 - 16;
        if (dress_target_mode == 3) {
            value_55 = value_1 - 256;
            if ((int)value_1 - 256 >= nearby_ped_count) {
                dress_target_ped_handle = 0;
                current_nearby_ped_list = nearby_ped_list;
                value_56 = value_55;
                bodyguard_name_title[0] = 0;
                value_58 = 0;
                *(uint64 *)&arg_2 = 0;
            } else {
                value_56 = value_55;
                current_nearby_ped_list = nearby_ped_list;
                value_57 = 24LL * value_55;
                dress_target_ped_handle = AT(uint64, nearby_ped_list, value_57);
                value_58 = *(uint64 *)(nearby_ped_list + value_57 + 8);
                bodyguard_name_title[0] = 0;
                *(uint64 *)&arg_2 = (uint32) * (int16 *)(nearby_ped_list + value_57 + 16);
            }
            value_59 = 24 * value_56;
            bodyguard_slot = 0;
            menu_navigation_long_2e14c8 = value_58;
            pointer_3 = (uint64 *)(current_nearby_ped_list + value_59);
            if (value_55 < nearby_ped_count)
                bodyguard_slot = pointer_3;
            build_ped_display_name(bodyguard_name_title, arg_2, bodyguard_slot);
        }
    }
LABEL_147:
    if ((uint32)value_1 | value_2 ^ 0x18) {
    LABEL_148:
        push_page_history();
        result = (uint8)value_2;
        switch ((char)value_2) {
        case 9:
            value_35 = 0x3FFFFFFFE3CF01LL;
            open_vehicle_list_id = value_1;
            if (_bittest64(&value_35, value_1))
                long_2cebb8 = data_23bfd0[3 * (int)value_1];
            value_87 = 9;
            goto LABEL_316;
        case 10:
        case 11:
        case 12:
        case 14:
        case 17:
        case 19:
        case 21:
        case 22:
        case 24:
        case 28:
        case 29:
        case 30:
        case 32:
        case 33:
        case 34:
        case 36:
        case 37:
        case 38:
        case 42:
        case 45:
        case 46:
        case 47:
        case 49:
        case 50:
        case 51:
        case 52:
        case 53:
        case 54:
            goto LABEL_153;
        case 13:
            selected_first_table_list = value_1;
            value_87 = 13;
            goto LABEL_316;
        case 15:
            selected_second_table_list = value_1;
            value_87 = 15;
            goto LABEL_316;
        case 16:
            clear_picker_preview();
            value_87 = 16;
            goto LABEL_316;
        case 18:
            option_list_page_id = value_1;
            value_87 = 18;
            goto LABEL_316;
        case 20:
            if ((int)value_1 < 16) {
                if ((uint32)value_1 >= 5)
                    goto LABEL_230;
                if ((uint32)value_1 == 4) {
                    LOW32(value_1) = 2;
                } else if ((uint32)value_1 >= 2) {
                    LOW32(value_1) = is_entry_currently_chosen((int)value_1 - 2, *(int64 *)&arg_2);
                }
                model_group_entries = 0;
                model_group_entry_count = 0;
                open_theme_part_index = 0;
                model_list_kind = value_1;
                game_global_pointer_2 = read_game_global_pointer(GAME_E0DBCB0);
                game_global_pointer_3 = read_game_global_pointer(GAME_B50C730);
                if (game_global_pointer_2 != 0 && game_global_pointer_3 != 0) {
                    if (model_list_kind) {
                        pointer_4 = model_list_kind == 2 ? &chosen_bodyguard_model : &chosen_entry_hash;
                        value_81 = *pointer_4;
                        value_79 = *(uint32 *)game_global_pointer_3;
                        value_80 = AT(uint64, game_global_pointer_3, 8);
                        ped_gender_letter = menu_navigation_data_2e1140[model_list_kind];
                    } else {
                        value_78 = AT(uint64, game_global_pointer_2, 32);
                        value_79 = *(uint32 *)game_global_pointer_3;
                        value_80 = AT(uint64, game_global_pointer_3, 8);
                        value_81 = AT(uint32, value_78, 104);
                        ped_gender_letter = get_ped_gender_letter(value_78);
                    }
                    open_theme_part_index = ped_gender_letter;
                    value_82 = value_79 - 1;
                    if (value_79 != 0 && value_80 != 0) {
                        for (k = value_81;; k = value_83 + 1) {
                            if (value_79-- == 0)
                                goto LABEL_315;
                            value_83 = value_82 & k;
                            value_84 = 24LL * value_83;
                            value_85 = AT(uint32, value_80, value_84);
                            if (!value_85)
                                goto LABEL_315;
                            if (value_85 == value_81)
                                break;
                        }
                        model_group_entries = *(uint64 *)(value_80 + value_84 + 16);
                        if (model_group_entries)
                            value_86 = *(uint32 *)(value_80 + value_84 + 12);
                        else
                            value_86 = 0;
                        model_group_entry_count = value_86;
                    }
                }
            LABEL_315:
                value_87 = 20;
                goto LABEL_316;
            }
            if ((uint32)value_1 <= 0x97F) {
                value_44 = value_1 - 16;
                result = get_data_table_record(0x10u, value_44, buffer_1);
                if (result) {
                    value_45 = *(uint32 *)result;
                    value_46 = AT(uint16, result, 8);
                    buffer_2[0] = 0;
                    value_47 = result;
                    if (value_45 >= 2) {
                        result = is_model_allowed(value_45);
                        if (!(uint32)result) {
                            result = (uint32)(value_46 - 321);
                            if ((uint16)(value_46 - 321) >= 0xFEC0u) {
                                ready_outfit_list_4 = get_ready_outfit_list((uint32)value_45, buffer_2);
                                result = is_valid_pointer(ready_outfit_list_4);
                                if ((uint32)result) {
                                    if (buffer_2[0] == value_46) {
                                        result = 0;
                                        value_48 = 0;
                                        text_4 = (char *)(value_47 + 10);
                                        while (value_46 != (uint32)result) {
                                            if ((text_4[(uint32)result >> 2] & 0xF0) != 0x40)
                                                goto LABEL_230;
                                            value_49 = (uint8)text_4[(uint32)result >> 2];
                                            value_48 += _bittest(&value_49, result & 3);
                                            result = (uint32)(result + 1);
                                        }
                                        if (value_48) {
                                            result = AT(uint16, value_47, 6);
                                            if (value_48 == (uint32)result) {
                                                memcpy(menu_navigation_data_2e1010, text_4, (uint32)(value_46 + 3) >> 2);
                                                ready_outfit_list_id = value_45;
                                                int_2e100c = value_46;
                                                model_list_kind = 3;
                                                model_group_entry_count = value_48;
                                                model_group_entries = ready_outfit_list_4;
                                                open_theme_part_index = get_entry_category(value_44);
                                                goto LABEL_315;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            goto LABEL_230;
        case 23:
            if ((uint32)value_1 >= 0x203)
                goto LABEL_230;
            ready_outfit_list = ready_outfit_list_4;
            current_item_info_records = item_info_records;
            open_submenu_index = value_1;
            if ((*(uint8 *)(item_info_records + 20 * ready_outfit_list_4 + 19) & 4) != 0) {
                value_54 = 2;
                goto LABEL_267;
            }
            if (!dress_target_mode) {
                game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
                goto LABEL_258;
            }
            if ((uint32)get_outfit_target_ped(buffer_1, buffer_2)) {
                game_global_pointer = get_entity_from_handle(buffer_1);
            LABEL_258:
                game_global_pointer_4 = game_global_pointer;
                goto LABEL_260;
            }
            game_global_pointer_4 = 0;
        LABEL_260:
            if ((uint32)is_valid_pointer(game_global_pointer_4))
                value_60 = AT(uint64, game_global_pointer_4, 32);
            else
                value_60 = 0;
            is_valid = is_valid_pointer(value_60);
            value_54 = 2;
            if (is_valid && AT(uint32, value_60, 612) == -156825994)
                value_54 = (AT(uint8, value_60, 660) & 4) == 0;
            current_item_info_records = item_info_records;
            ready_outfit_list = (uint32)open_submenu_index;
        LABEL_267:
            int_2e15b8 = 0;
            int_2e10f0 = 0;
            category_count_work_buffer = 0;
            category_model_counts = 0;
            LOW32(value_92) = value_54;
            selected_item_category = value_54;
            item_index_build_state = 1;
            ++item_index_version;
            value_61 = (*(uint64 *)GAME_E95FB18);
            value_62 = (*(uint64 *)GAME_E95FB28);
            value_90 = (*(uint64 *)GAME_E95FB20);
            if ((*(uint64 *)GAME_E95FB18) == 0 || (*(uint64 *)GAME_E95FB28) == 0 || (*(uint64 *)GAME_E95FB20) >= 0x10001u) {
                item_index_build_state = 0;
            } else {
                ready_outfit_list_2 = 0;
                pointer_5 = (uint32 *)&data_26bd60;
                value_63 = *(uint32 *)(current_item_info_records + 20 * ready_outfit_list);
                value_64 = 0;
                value_93 = value_63;
                value_91 = (*(uint64 *)GAME_E95FB18);
                while (value_64 != value_90) {
                    value_65 = 0;
                    value_89 = value_64;
                    while (value_65 != 16) {
                        if (AT(char, value_62, value_65) >= 0) {
                            value_66 = 12 * value_65;
                            value_67 = value_61 + 88LL * *(uint32 *)(value_62 + 12 * value_65 + 20);
                            if (AT(uint32, value_67, 24) == value_63 && (int)ready_outfit_list_2 < 2560) {
                                value_68 = *(uint32 *)(value_62 + value_66 + 16);
                                ready_outfit_list_4 = ready_outfit_list_2;
                                if ((uint32)is_hash_in_sorted_list(value_68)) {
                                    ready_outfit_list_2 = ready_outfit_list_4;
                                    value_63 = value_93;
                                    value_61 = value_91;
                                    pointer_5 = (uint32 *)&data_26bd60;
                                } else {
                                    value_69 = 2;
                                    if ((uint32)value_92 != 2) {
                                        LOW32(value_69) = classify_item_tags(value_67);
                                        value_68 = *(uint32 *)(value_62 + value_66 + 16);
                                        value_69 = (uint32)value_69;
                                    }
                                    value_70 = 0;
                                    value_71 = -42;
                                    value_61 = value_91;
                                    pointer_5 = (uint32 *)&data_26bd60;
                                    while (value_70 != 1824) {
                                        if (value_71 <= 0xE && *(uint32 *)((char *)&data_26bd60 + value_70 + 20) == value_68) {
                                            value_68 = *(uint32 *)((char *)&data_26bd60 + value_70);
                                            break;
                                        }
                                        ++value_71;
                                        value_70 += 32;
                                    }
                                    value_72 = value_68;
                                    value_63 = value_93;
                                    ready_outfit_list_2 = (uint32)(ready_outfit_list_4 + 1);
                                    *(uint64 *)(model_entry_table + 8LL * (int)ready_outfit_list_4) = value_72 | (value_69 << 32);
                                    ++*((uint32 *)&category_count_work_buffer + value_69);
                                }
                            }
                        }
                        ++value_65;
                    }
                    value_62 += 208;
                    value_64 = value_89 + 1;
                }
                current_model_entry_table = model_entry_table;
                value_73 = 0;
                value_74 = 0x1FFFE57F7C6A100LL;
                value_75 = value_92;
                while (value_73 <= 0x38 && (int)ready_outfit_list_2 < 2560) {
                    if (pointer_5[1] == value_63 && _bittest64(&value_74, value_73)) {
                        value_76 = 2;
                        if (value_75 != 2)
                            value_76 = *((uint8 *)pointer_5 + 12);
                        ready_outfit_list_3 = (int)ready_outfit_list_2;
                        LOW32(ready_outfit_list_2) = ready_outfit_list_2 + 1;
                        *(uint64 *)(current_model_entry_table + 8 * ready_outfit_list_3) = (value_76 << 32) | *pointer_5;
                        ++*((uint32 *)&category_count_work_buffer + value_76);
                    }
                    ++value_73;
                    pointer_5 += 8;
                }
                page_index_build_cursor = open_submenu_index;
                page_index_build_limit = *(uint32 *)(menu_navigation_long_2d16e8 + 4LL * open_submenu_index);
                value_77 = *(uint32 *)(menu_navigation_long_2d16e8 + 4LL * open_submenu_index + 4);
                page_index_built_bits = 0;
                page_index_build_position = ready_outfit_list_2;
                page_index_build_step = value_77;
                advance_page_index_build();
            }
            value_87 = 23;
        LABEL_316:
            value_43 = value_87;
            goto LABEL_317;
        case 25:
            value_50 = 0;
            value_51 = 0;
            if ((int)value_1 < 11)
                value_51 = value_1;
            first_person_row_count = 0;
            first_person_row_offset = 0;
            open_submenu_kind = value_51;
            pointer_2 = (uint8 *)(item_info_records + 18);
            for (m = 0; m != 515; ++m) {
                if ((uint32)value_1 == *pointer_2) {
                    value_37 = value_50++ == 0;
                    first_person_row_count = value_50;
                    if (value_37) {
                        value_50 = 1;
                        first_person_row_offset = m;
                    }
                }
                pointer_2 += 20;
            }
            value_87 = 25;
            goto LABEL_316;
        case 26:
            wardrobe_entry_count = 0;
            wardrobe_refresh_state = 1;
            wardrobe_page_age = 0;
            value_87 = 26;
            goto LABEL_316;
        case 27:
            wardrobe_rebuild_flags = 1;
            value_87 = 27;
            goto LABEL_316;
        case 31:
            current_selected_brand_group = &selected_brand_group;
            goto LABEL_176;
        case 35:
            label_group_id = value_1;
            value_87 = 35;
            goto LABEL_316;
        case 39:
            selected_vehicle_category = value_1;
            value_87 = 39;
            goto LABEL_316;
        case 40:
            vehicle_part_order_count = 0;
            menu_page_open_direction = 2;
            value_87 = 40;
            goto LABEL_316;
        case 41:
            if ((int)value_1 < 1000) {
                open_menu_page_id = value_1;
                value_52 = -1;
            } else {
                value_52 = value_1 - 1000;
            }
            selected_livery_slot = value_52;
            livery_sticker_split_count = 0;
            menu_page_open_direction = 1;
            value_87 = 41;
            goto LABEL_316;
        case 43:
            vehicle_part_page_id = value_1;
            value_87 = 43;
            goto LABEL_316;
        case 44:
            value_42 = 0;
            open_menu_page_id = value_1;
            selected_livery_slot = -1;
            livery_sticker_split_count = 0;
            menu_page_open_direction = 1;
            while (value_42 != 11)
                vehicle_part_group_counts[value_42++] = 0;
            value_87 = 44;
            goto LABEL_316;
        case 48:
            open_item_category = value_1;
            value_87 = 48;
            goto LABEL_316;
        case 55:
            color_picker_target = value_1;
            theme_color_edit_value = 0;
            load_color_edit_channels();
            goto LABEL_153;
        default:
            switch ((uint8)value_2) {
            case 2u:
                open_picture_setting_index = value_1;
                theme_settings_block = get_theme_settings_block();
                set_page_selection_keep_scroll(2, (uint32)theme_settings_block[(int)value_1 + 2]);
                goto LABEL_318;
            case 0x44u:
            LABEL_177:
                value_43 = value_2;
                goto LABEL_317;
            case 0x80u:
                if ((uint32)value_1 >= 0x15) {
                LABEL_230:
                    --menu_tab_depth;
                    return result;
                }
                open_costume_category = value_1;
                value_43 = 128;
                goto LABEL_317;
            }
            if ((uint8)value_2 != 193) {
                if ((uint8)value_2 != 214) {
                    if ((uint8)value_2 != 255)
                        goto LABEL_153;
                    current_selected_brand_group = &selected_item_group;
                LABEL_176:
                    *current_selected_brand_group = value_1;
                    goto LABEL_177;
                }
                first_person_group_id = value_1;
                value_43 = 214;
            LABEL_317:
                set_page_selection_keep_scroll(value_43, 0);
                ++game_native_call_count;
                goto LABEL_318;
            }
            if ((uint32)value_1 <= 6 && menu_page_number == 193 && menu_tab_depth) {
                value_40 = 193;
                value_41 = 0;
                LOW32(ymmword_2F6790.m256_f32[menu_tab_depth - 1]) = value_1;
                goto LABEL_162;
            }
            break;
        }
        goto LABEL_153;
    }
    dress_target_mode = 0;
    push_page_history();
LABEL_153:
    step_to_selectable_row_2 = step_to_selectable_row(value_2, 0xFFFFFFFF, 1u);
    value_36 = *(uint16 *)(long_303238 + 2LL * value_2);
    value_37 = *(uint32 *)(long_303560 + 4LL * value_2) == (uint32)value_1;
    *(uint32 *)(long_303560 + 4LL * value_2) = value_1;
    if (value_37 && menu_navigation_int_2cb898 != 0 && value_36 != 0) {
        value_38 = value_36;
        if ((int)get_page_row_count(value_2) >= value_36 && (uint32)get_page_note_rows(value_2, 0) == 0 && value_2 != 105 &&
            (value_2 & 0xFE) != 108 && value_2 - 200 >= 5 && !is_wide_preview_page(value_2)) {
            value_39 = value_38 - 1;
            *(uint32 *)get_thread_text_buffer() = 1;
            if ((uint32)get_menu_row((char **)value_2, value_39, buffer_2, buffer_1) && is_option_selectable(buffer_2))
                step_to_selectable_row_2 = value_39;
            *(uint32 *)get_thread_text_buffer() = 0;
        }
    }
    value_40 = value_2;
    value_41 = step_to_selectable_row_2;
LABEL_162:
    set_selection_and_scroll(value_40, value_41, 0);
LABEL_318:
    ++game_native_call_count;
    return play_ui_sound(3);
}

// Moves in a direction with wrap-around to the next selectable row of a page.
int64 step_to_selectable_row(uint32 arg_1, uint32 arg_2, uint32 arg_3) {
    int64 value_1, value_5, value_6;
    int page_row_count, value_2, value_3;
    uint32 value_4, value_7;
    uint8 buffer_1[192];
    uint8 buffer_2[48];

    value_1 = arg_3;
    value_7 = arg_1;
    page_row_count = get_page_row_count(arg_1);
    value_5 = value_1;
    value_2 = arg_2 + value_1;
    *(uint32 *)get_thread_text_buffer() = 1;
    value_6 = arg_2;
    value_3 = page_row_count & ~(page_row_count >> 31);
    while (value_3-- != 0) {
        value_4 = (value_2 % page_row_count + page_row_count) % page_row_count;
        if ((uint32)get_menu_row((char **)value_7, value_4, buffer_2, buffer_1) && is_option_selectable(buffer_2))
            goto LABEL_7;
        value_2 += value_5;
    }
    value_4 = value_6;
LABEL_7:
    *(uint32 *)get_thread_text_buffer() = 0;
    return value_4;
}

// Probably: says whether a menu style of kind 56 handles tabs on the current page.
int64 is_tab_navigation_active() {
    int64 value_1;

    LOW32(value_1) = 0;
    if ((uint32)get_active_theme_id() == 56 && !(uint32)is_new_menu_style_active() && menu_page_number != 77 && menu_page_number != 95 &&
        menu_page_number != 98)
        return menu_page_number != 243;
    return (uint32)value_1;
}

extern Vec256 ymmword_2DF5C0;
extern Vec256 ymmword_2F6790;
extern Vec256 ymmword_303150;

// Restores page history, page, row and scroll saved before the search.
int64 restore_saved_menu_position(void) {
    int128 wide_1, wide_2, wide_3;
    int64 result;

    wide_1 = AT(uint128, menu_search_data, 1556);
    *(uint128 *)ymmword_2DF5C0.m256_f32 = AT(uint128, menu_search_data, 1540);
    *(uint128 *)&ymmword_2DF5C0.m256_f32[4] = wide_1;
    wide_2 = AT(uint128, menu_search_data, 1588);
    *(uint128 *)ymmword_2F6790.m256_f32 = AT(uint128, menu_search_data, 1572);
    *(uint128 *)&ymmword_2F6790.m256_f32[4] = wide_2;
    wide_3 = AT(uint128, menu_search_data, 1620);
    *(uint128 *)ymmword_303150.m256_f32 = AT(uint128, menu_search_data, 1604);
    *(uint128 *)&ymmword_303150.m256_f32[4] = wide_3;
    menu_tab_depth = AT(uint32, menu_search_data, 1536);
    result = open_page_at_row(AT(uint32, menu_search_data, 1524), AT(uint32, menu_search_data, 1528), AT(uint32, menu_search_data, 1532));
    ++game_native_call_count;
    return result;
}

extern Vec256 ymmword_2DF5C0;
extern Vec256 ymmword_2F6790;
extern Vec256 ymmword_303150;

// Saves the current page, row and scroll on the history stack of eight.
int64 push_page_history(void) {
    int current_menu_tab_depth;
    int64 value_1, result;
    float amount_1, amount_2;

    current_menu_tab_depth = menu_tab_depth;
    if (menu_tab_depth == 8) {
        value_1 = 2;
        current_menu_tab_depth = 7;
        while (value_1 != 8) {
            amount_1 = ymmword_2F6790.m256_f32[value_1];
            amount_2 = ymmword_303150.m256_f32[value_1];
            ymmword_2DF5C0.m256_f32[value_1 - 1] = ymmword_2DF5C0.m256_f32[value_1];
            ymmword_2F6790.m256_f32[value_1 - 1] = amount_1;
            ymmword_303150.m256_f32[value_1++ - 1] = amount_2;
        }
    }
    LOW32(ymmword_2DF5C0.m256_f32[current_menu_tab_depth]) = menu_page_number;
    LOW32(ymmword_2F6790.m256_f32[current_menu_tab_depth]) = selected_menu_row;
    result = (uint32)menu_scroll_top_index;
    LOW32(ymmword_303150.m256_f32[current_menu_tab_depth]) = menu_scroll_top_index;
    menu_tab_depth = current_menu_tab_depth + 1;
    return result;
}

// Returns the number of rows of a page, adding header rows for grid pages.
int64 get_row_count_for_page(int64 arg_1) {
    int page_options;

    if (!(uint32)get_page_note_rows(arg_1, 0))
        return get_page_row_count(arg_1);
    page_options = count_page_options(arg_1);
    return page_options + (uint32)get_rows_per_page(arg_1);
}

extern Vec256 ymmword_2DF5C0;

// Returns the page at a history depth, skipping repeats.
int64 get_history_page_at(int arg_1, int arg_2) {
    uint32 value_1;
    int64 result;
    int value_2;

    value_1 = arg_2;
    if (arg_1 < menu_tab_depth)
        value_1 = LOW32(ymmword_2DF5C0.m256_f32[arg_1]);
    if (!menu_tab_depth)
        return value_1;
    result = -1;
    if (value_1) {
        if (arg_1 >= menu_tab_depth)
            return value_1;
        value_2 = arg_1 + 1;
        if (value_2 < menu_tab_depth)
            arg_2 = LOW32(ymmword_2DF5C0.m256_f32[value_2]);
        if (value_1 != arg_2)
            return value_1;
    }
    return result;
}

// ============================================================================
//  Favorites And Hotkeys
// ============================================================================

// Counts the filled slots of the six custom hotkeys.
int64 count_used_hotkeys(void) {
    int64 value_1, result;
    uint32 *current_favourite_slot_targets;

    current_favourite_slot_targets = &favourite_slot_targets;
    value_1 = 0;
    result = 6;
    while (value_1 != 6) {
        if (!*current_favourite_slot_targets)
            return (uint32)value_1;
        ++value_1;
        ++current_favourite_slot_targets;
    }
    return result;
}

// Finds a favorite by type and two ids.
int64 find_favorite_index(int64 arg_1, int list_item_hash, int arg_2) {
    int64 saved_item_count, value_1, result;
    int value_2;
    uint32 *pointer_1;

    saved_item_count = (uint32)get_saved_item_count();
    value_1 = 0;
    pointer_1 = (uint32 *)(favorite_vehicle_list + 24);
    result = -1;
    while (saved_item_count != value_1) {
        value_2 = *pointer_1 >> 28;
        if ((*pointer_1 & 0xF0800000) == 0x50800000)
            value_2 = 6;
        if (value_2 == (uint32)arg_1 && *(pointer_1 - 2) == list_item_hash && *(pointer_1 - 1) == arg_2)
            return (uint32)value_1;
        ++value_1;
        pointer_1 += 8;
    }
    return result;
}

// Searches all pages for the row a stored hotkey id refers to.
int64 does_hotkey_target_exist(uint32 arg_1, int64 text) {
    int64 i, j, value_4, value_6;
    int value_1, page_row_count, value_3, row_binding_id;
    uint32 value_2, value_5;
    char *text_2;

    value_5 = arg_1;
    value_4 = HIGH8(arg_1);
    for (i = 0;; i = (uint32)(value_6 + 1)) {
        value_6 = i;
        if ((uint32)i == 2)
            break;
        for (j = 0; j != 256; ++j) {
            if (j != 61 && *(&pointer_2381d0 + 3 * j)) {
                if ((uint32)value_6 != 0 || j == value_4)
                    goto LABEL_10;
                value_1 = 66;
                if ((uint32)(j - 235) >= 2 && (j & 0xFE) != 178) {
                    value_1 = 33;
                    if ((uint8)j != 0xA5 && (uint8)j != 185) {
                        if ((uint8)j == 167) {
                            value_1 = 29;
                        } else if ((uint8)j != 182) {
                            value_1 = j;
                            if ((uint8)j == 166)
                                value_1 = 209;
                        }
                    }
                }
                if (value_1 == (uint32)value_4) {
                LABEL_10:
                    page_row_count = get_page_row_count(j);
                    value_2 = 0;
                    value_3 = page_row_count & ~(page_row_count >> 31);
                    while (value_3 != value_2) {
                        if ((uint32)get_page_row(j, value_2, (char *)text, &text_2)) {
                            if (is_row_bindable((char *)text)) {
                                row_binding_id = get_row_binding_id(j, text);
                                if (((value_5 ^ row_binding_id) & 0xFFFFFF) == 0)
                                    return (uint32)value_6 < 2;
                            }
                        }
                        ++value_2;
                    }
                }
            }
        }
    }
    return (uint32)value_6 < 2;
}

// Checks whether a row may get a hotkey.
int64 is_row_bindable(char *text) {
    char value_1;
    int64 result;
    uint32 value_2;
    int64 value_3;
    int *pointer_1;

    value_1 = *text;
    pointer_1 = (int *)*((uint64 *)text + 2);
    if (*text == 2)
        return (pointer_1 != 0) & (uint8)(pointer_1 != &is_pad_modifier_bit_on && pointer_1 != &int_2eee28);
    result = 1;
    if (pointer_1 != &vehicle_feature_hotkey_mode && pointer_1 != &slow_motion_level && pointer_1 != &vehicle_hotkey_feature_mode) {
        value_2 = (uint8)text[2];
        result = 0;
        if (!value_1 || value_1 == 4) {
            if (value_2 > 0x39)
                goto LABEL_14;
            value_3 = 0x20380000001003FLL;
            if (_bittest64(&value_3, (uint8)text[2]))
                return result;
            if (text[2] == 53) {
                if (*((uint32 *)text + 1) == 5)
                    return 1;
            } else {
            LABEL_14:
                if (value_2 == 79)
                    return (text[5] & 1) == 0;
                if (value_2 != 81)
                    return 1;
            }
        }
    }
    return result;
}

// Builds an id from page and label hash for hotkeys.
int64 get_row_binding_id(int arg_1, int64 text) {
    int value_1, value_3, value_4;
    uint32 value_2;
    int *pointer_1;
    char *text_2;

    pointer_1 = *(int **)(text + 16);
    if (pointer_1 == &vehicle_hotkey_feature_mode)
        text_2 = "Flying car (R1 up, R1 twice glides down)";
    else
        text_2 = *(char **)(text + 8);
    value_1 = 1107296256;
    value_2 = arg_1 - 165;
    if ((uint32)(arg_1 - 165) <= 0x14) {
        value_3 = 1179649;
        if (_bittest(&value_3, value_2)) {
            value_1 = 553648128;
            return value_1 | (uint32)hash_string_fnv(text_2) & 0xFFFFFF;
        }
        value_4 = 24576;
        if (_bittest(&value_4, value_2))
            return value_1 | (uint32)hash_string_fnv(text_2) & 0xFFFFFF;
        if (arg_1 == 167) {
        LABEL_14:
            value_1 = 486539264;
            return value_1 | (uint32)hash_string_fnv(text_2) & 0xFFFFFF;
        }
    }
    if ((uint32)(arg_1 - 235) < 2)
        return value_1 | (uint32)hash_string_fnv(text_2) & 0xFFFFFF;
    switch (arg_1) {
    case 'Q':
        value_1 = 620756992;
        if (pointer_1 == &vehicle_size_percent || pointer_1 == &ped_size_option || AT(uint8, text, 2) == 30 && AT(uint32, text, 4) == 2)
            return value_1 | (uint32)hash_string_fnv(text_2) & 0xFFFFFF;
        break;
    case 'W':
        value_1 = 486539264;
        if (pointer_1 == &int_2df830 || pointer_1 == &world_engine_saved_option || AT(uint8, text, 2) == 45 && AT(uint32, text, 4) == 40)
            return value_1 | (uint32)hash_string_fnv(text_2) & 0xFFFFFF;
        break;
    case 'u':
        if (pointer_1 == &int_2ce9e8) {
            value_1 = 620756992;
            return value_1 | (uint32)hash_string_fnv(text_2) & 0xFFFFFF;
        }
        break;
    default:
        if (arg_1 == 119 && pointer_1 == &world_engine_state_mode)
            goto LABEL_14;
        break;
    }
    value_1 = -788529152;
    if (arg_1 != 166)
        value_1 = arg_1 << 24;
    return value_1 | (uint32)hash_string_fnv(text_2) & 0xFFFFFF;
}

// Returns the custom name of a favorite if set.
uint8 *get_favorite_custom_name(uint64 list_item_hash) {
    int favorite_index;
    uint8 *value_1;
    uint8 *pointer_1;

    value_1 = 0;
    favorite_index = find_favorite_index(0, list_item_hash, HIGH_INT32(list_item_hash));
    if (favorite_index >= 0) {
        value_1 = 0;
        pointer_1 = (uint8 *)(favorite_vehicle_list + 32LL * (uint32)favorite_index + 28);
        if (*pointer_1)
            return pointer_1;
    }
    return value_1;
}

// Appends a row to the favorites list if allowed.
int64 add_favorite(int64 arg_1) {
    uint32 saved_item_count, saved_item_count_2, value_4, value_5;
    int64 current_favorite_vehicle_list, value_1, i, value_7;
    int value_2, value_3, value_6;
    int128 wide_1;

    saved_item_count = get_saved_item_count();
    current_favorite_vehicle_list = favorite_vehicle_list;
    saved_item_count_2 = saved_item_count;
    value_1 = 32 * saved_item_count;
    value_2 = 0;
    for (i = 0; value_1 != i; i += 32) {
        value_3 = *(uint32 *)(favorite_vehicle_list + i + 24);
        value_2 += (value_3 & 0xF0800000) != 1350565888 && (value_3 & 0xF0000000) == 805306368;
    }
    value_4 = 0;
    if (are_favorites_loaded) {
        value_5 = AT(uint32, arg_1, 8);
        value_6 = 6;
        if ((value_5 & 0xF0800000) != 0x50800000)
            value_6 = value_5 >> 28;
        if ((uint32)is_saved_item_of_kind(arg_1, value_6) != 0 && saved_item_count_2 < 0xC8 &&
            ((AT(uint32, arg_1, 8) & 0xF0800000) != 0x50800000 && (AT(uint32, arg_1, 8) & 0xF0000000) == 0x30000000 ||
             (int)(saved_item_count_2 - value_2) <= 189)) {
            wide_1 = AT(uint128, arg_1, 16);
            value_7 = 32 * saved_item_count_2;
            *(uint128 *)(current_favorite_vehicle_list + value_7 + 16) = *(uint128 *)arg_1;
            *(uint128 *)(current_favorite_vehicle_list + value_7 + 32) = wide_1;
            *(uint8 *)(current_favorite_vehicle_list + value_7 + 47) = 0;
            AT(uint16, current_favorite_vehicle_list, 8) = saved_item_count_2 + 1;
            int_2fffd0 = 1;
            ++game_native_call_count;
            return 1;
        }
    }
    return value_4;
}

// Removes a favorite by index and closes the gap.
int64 remove_favorite(int64 arg_1) {
    uint32 value_1;
    int64 result, current_favorite_vehicle_list, value_2, value_3;
    int128 wide_1;
    uint128 *i;

    value_1 = arg_1;
    result = get_saved_item_count();
    if ((value_1 & 0x80000000) == 0 && value_1 < (uint32)result) {
        current_favorite_vehicle_list = favorite_vehicle_list;
        value_2 = favorite_vehicle_list + 16;
        for (i = (uint128 *)(32LL * (uint32)arg_1 + favorite_vehicle_list + 48); (int)result > (int)++value_1; i += 2) {
            wide_1 = i[1];
            *(i - 2) = *i;
            *(i - 1) = wide_1;
        }
        value_3 = (int)result;
        result = (uint32)(result - 1);
        value_3 *= 32;
        *(uint128 *)(value_3 + value_2 - 32) = 0u;
        *(uint128 *)(value_3 + value_2 - 32 + 16) = 0u;
        AT(uint16, current_favorite_vehicle_list, 8) = result;
        int_2fffd0 = 1;
        ++game_native_call_count;
    }
    return result;
}

// Computes a checksum over the favorites list.
int64 hash_favorites(int arg_1) {
    uint32 value_1, value_2;
    int64 result;

    value_1 = (32 * arg_1) | 0x10;
    value_2 = 8;
    result = 2166136261LL;
    while (value_2 < value_1) {
        result = 16777619 * (AT(uint8, favorite_vehicle_list, value_2) ^ (uint32)result);
        value_2 += 4 * (value_2 == 11) + 1;
    }
    return result;
}

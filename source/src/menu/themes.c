// ============================================================================
//  Themes
//  Menu themes: loading, saving, choosing and applying them and their colors.
//
//  In this file:
//    Loading And Saving                           13
//    Applying Themes                              2
//    Choosing A Theme                             6
//    Theme Colors                                 23
//    Theme Traits                                 23
// ============================================================================

#include "functions.h"

// ============================================================================
//  Loading And Saving
// ============================================================================

// Writes the default values into the theme settings.
int64 reset_theme_settings(int64 arg_1, int arg_2) {
    int64 i, result;

    for (i = 0; i != 20; i += 4)
        AT(uint32, arg_1, i) = *(uint32 *)((char *)&themes_data_266580 + i);
    AT(uint128, arg_1, 20) = 0u;
    result = load_theme_colors(arg_1, 0, 0);
    if (arg_2)
        return soften_theme_alpha((uint32 *)arg_1);
    return result;
}

// Copies the colors of a theme preset into the settings.
int64 load_theme_colors(int64 arg_1, uint32 arg_2, int arg_3) {
    uint64 value_1;
    int64 value_2, result, value_3;
    int value_4;
    char *text_1;

    value_1 = 0;
    value_2 = 0x663FFFFFFFLL;
    result = 40LL * arg_2;
    text_1 = (char *)&data_2665a0 + result;
    while (value_1 != 39) {
        value_3 = themes_data_266760[value_1];
        if (_bittest64(&value_2, value_1)) {
            result = *(uint32 *)&text_1[4 * value_3];
        } else if (value_1 == 30) {
            result = mix_colors(*((uint32 *)text_1 + 4), 0x969696u, 55);
            value_2 = 0x663FFFFFFFLL;
        } else {
            result = themes_data_240ce0[value_3 - 11];
        }
        value_4 = 1677721600;
        if (((value_1 - 14) & 0xFFFFFFFFFFFFFFFDLL) == 0)
            value_4 = 1509949440;
        if ((uint32)(value_1 - 27) < 2)
            value_4 = 671088640;
        if (arg_3)
            value_4 = *(uint8 *)(arg_1 + 4 * value_1 + 39) << 24;
        *(uint32 *)(arg_1 + 4 * value_1++ + 36) = result | value_4;
    }
    return result;
}

// Loads and saves the theme file and follows the loader's requests.
int64 sync_theme_config() {
    int64 theme_settings_block_2, value_5, i, j, k, value_8, n, kk, value_12, ii, jj, value_13, value_15, result;
    int16 value_1, value_23;
    int hash_appearance_state_2, hash_appearance_state_3, file_2, file_3, value_3, value_4, fnv1a_checksum, value_9, value_10, value_11,
        value_14, theme_color_slot, value_16, value_17;
    int value_20, value_21, value_22, value_24, hash_appearance_state_4;
    uint32 selected_theme_id, value_2, value_6, value_7, value_18, value_19;
    uint64 m;
    uint32 *theme_settings_block;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint32 *pointer_3;
    char *theme_traits;
    uint32 *pointer_4;
    uint32 *pointer_5;
    uint8 buffer_1[524];
    uint32 *theme_settings_block_3;

    theme_settings_block = get_theme_settings_block();
    theme_settings_block_2 = (int64)theme_settings_block;
    value_1 = *((uint16 *)theme_settings_block + 3);
    if (theme_settings_block == (uint32 *)themes_long_3038f8) {
        if (value_1)
            goto LABEL_101;
        themes_long_3038f8 = (int64)theme_settings_block;
    } else {
        themes_long_3038f8 = (int64)theme_settings_block;
        if (value_1)
            goto LABEL_3;
    }
    file_2 = read_file_or_shared_copy(0, "/data/leonida/config/theme.cfg", &value_22, 0x218u);
    file_3 = file_2;
    *((uint16 *)theme_settings_block + 3) = 1;
    value_3 = 3 * (file_2 >= 0) + 2;
    value_4 = 1;
    if (file_3 != -1)
        value_4 = value_3;
    theme_save_state = value_4;
    write_log_line("theme file %d", file_3);
    if (file_3 >= 12 && value_22 == 826823756 && value_23 == 1 && value_2 <= file_3 - 12) {
        fnv1a_checksum = compute_fnv1a_checksum(buffer_1, value_2);
        if (fnv1a_checksum == value_24) {
            value_5 = 460;
            if (value_2 < 0x1CC)
                value_5 = value_2;
            for (i = 0; value_5 != i; ++i)
                *((uint8 *)theme_settings_block + i + 8) = buffer_1[i];
            for (j = 2; j != 7; ++j) {
                if (theme_settings_block[j] >= 0x1Fu)
                    theme_settings_block[j] = 30;
            }
            for (k = 11; k != 50; ++k) {
                value_7 = theme_settings_block[k];
                if (value_7 >= 0x65000000)
                    theme_settings_block[k] = value_7 & 0xFFFFFF | 0x64000000;
            }
            theme_save_state = 3;
        }
    }
LABEL_3:
    hash_appearance_state_2 = hash_appearance_state();
    selected_theme_id = theme_settings_block[9];
    hash_appearance_state_3 = hash_appearance_state_2;
    pointer_1 = theme_settings_block + 2;
    if (!(uint32)is_theme_allowed(selected_theme_id, menu_sub_tab_index)) {
        write_log_line("theme: saved GUI %d -> Leonida", selected_theme_id);
        apply_gui_preset_values((int64)(theme_settings_block + 2), 0);
        value_6 = 0;
    LABEL_30:
        push_theme_colors_to_shared(value_6);
    LABEL_95:
        start_theme_apply_delay(31);
        goto LABEL_96;
    }
    if (!selected_theme_id && !theme_settings_block[8]) {
        soften_theme_alpha(theme_settings_block + 2);
        goto LABEL_95;
    }
    if (is_picture_theme_index(selected_theme_id) && *((uint8 *)theme_settings_block + 210) != 73) {
        (*(uint64 *)0x9200000888) = 1;
        *((uint8 *)theme_settings_block + 210) = 73;
        goto LABEL_95;
    }
    switch (selected_theme_id) {
    case 5u:
        if (*((uint8 *)theme_settings_block + 210) != 67) {
            for (m = 0; m < 5; m += 4LL) {
                if (theme_settings_block[m + 11] == 1342177280)
                    theme_settings_block[m + 11] = *((uint32 *)&data_2c17d0 + m + 156);
            }
            *((uint8 *)theme_settings_block + 210) = 67;
            goto LABEL_95;
        }
        goto LABEL_96;
    case 0x10u:
        if (*((uint8 *)theme_settings_block + 210) != 75) {
            for (n = 0; n != 39; ++n) {
                if (theme_settings_block[n + 11] == *(uint32 *)((char *)&themes_data_2c40a0 + n * 4))
                    theme_settings_block[n + 11] = *(uint32 *)((char *)&data_2c17d0 + n * 4 + 2340);
            }
            for (ii = 0; ii != 5; ++ii) {
                if (pointer_1[ii] == themes_data_2c3d00[ii + 80])
                    pointer_1[ii] = themes_data_2c3d00[ii + 75];
            }
            for (jj = 0; jj != 4; ++jj) {
                value_13 = themes_data_2401cc[jj];
                if (*(uint32 *)(4 * value_13 + 0x9200000864LL) == data_2c0380[value_13 + 288])
                    *(uint32 *)(4 * value_13 + 0x9200000864LL) = data_2c0380[value_13 + 270];
            }
            *((uint8 *)theme_settings_block + 210) = 75;
            goto LABEL_95;
        }
        goto LABEL_96;
    case 0x15u:
        if (*((uint8 *)theme_settings_block + 210) != 72) {
            pointer_2 = theme_settings_block + 11;
            value_8 = 0;
            pointer_3 = &themes_data_2c4148;
            value_9 = 0;
            while (value_8 != 14) {
                if ((value_8 & 0xE) == 2 || (uint32)value_8 == 13 || (uint32)value_8 == 10) {
                    value_10 = pointer_2[*(pointer_3 - 2)] & 0xFFFFFF;
                    value_9 = (value_10 == *pointer_3) + value_9 - (value_10 == *(pointer_3 - 1));
                }
                ++value_8;
                pointer_3 += 3;
            }
            hash_appearance_state_4 = hash_appearance_state_3;
            theme_settings_block_3 = theme_settings_block;
            for (kk = 0; kk != 42; kk += 3) {
                if (AT(uint8, theme_settings_block_2, 210) != 71) {
                    value_12 = (int)themes_data_2c4140[kk];
                    if ((pointer_2[value_12] & 0xFFFFFF) == themes_data_2c4140[(value_9 > 0) + 1 + kk]) {
                        set_color_keep_alpha((int64)&pointer_2[value_12], *((uint32 *)&data_2c17d0 + value_12 + 780));
                        theme_settings_block = theme_settings_block_3;
                    }
                }
            }
            if (AT(uint32, theme_settings_block_2, 152) == 1023410176)
                AT(uint32, theme_settings_block_2, 152) = 1593835520;
            hash_appearance_state_3 = hash_appearance_state_4;
            AT(uint8, theme_settings_block_2, 210) = 72;
            goto LABEL_95;
        }
        goto LABEL_96;
    case 0x22u:
        if (*((uint8 *)theme_settings_block + 210) == 86)
            goto LABEL_96;
        apply_gui_preset_values((int64)(theme_settings_block + 2), 0x22u);
        value_6 = 34;
        goto LABEL_30;
    }
    if (selected_theme_id != 50) {
        if (selected_theme_id != 48 || *((uint8 *)theme_settings_block + 210) == 77)
            goto LABEL_96;
        apply_preset_color_overrides((int64)(theme_settings_block + 2), 1);
        migrate_old_palette_values(48);
        goto LABEL_95;
    }
    value_11 = *((uint8 *)theme_settings_block + 210);
    if (value_11 == 79)
        goto LABEL_59;
    if (value_11 != 80) {
        if (*pointer_1 == 12)
            *pointer_1 = 25;
        if (theme_settings_block[5] == 14)
            theme_settings_block[5] = 26;
        migrate_old_palette_values(50);
    LABEL_59:
        migrate_old_theme_colors((int64)(theme_settings_block + 2));
        goto LABEL_95;
    }
LABEL_96:
    if ((uint32)hash_appearance_state() != hash_appearance_state_3)
        layout_save_due_at = (menu_frame_counter + 45) | 1;
    value_14 = 0;
    if (AT(uint32, theme_settings_block_2, 28) < 0x169u)
        value_14 = AT(uint32, theme_settings_block_2, 28);
    AT(uint32, theme_settings_block_2, 28) = value_14;
    theme_accent_setting = value_14;
    request_menu_refresh(0x1Fu);
LABEL_101:
    if (AT(uint32, theme_settings_block_2, 28) != theme_accent_setting) {
        AT(uint32, theme_settings_block_2, 28) = theme_accent_setting;
        start_theme_apply_delay(31);
    }
    if (menu_page_number == 55 && is_menu_open) {
        theme_traits = get_theme_traits();
        theme_color_slot = get_theme_color_slot();
        value_15 = (uint8)*theme_traits;
        value_16 = color_edit_blue | (color_edit_red << 16) | (color_edit_green << 8);
        if (themes_int_303218 != theme_color_edit_value)
            return load_color_edit_channels();
        value_17 = 0;
        pointer_4 = &theme_settings_block[theme_color_slot + 11];
        if ((*pointer_4 & 0xFFFFFF) != value_16) {
            value_17 = 1;
            set_color_keep_alpha(pointer_4, value_16);
        }
        if ((uint32)theme_has_second_feature(theme_traits)) {
            pointer_5 = theme_settings_block + 11;
            value_18 = pointer_5[value_15];
            if (HIGH8(value_18) != color_edit_alpha) {
                pointer_5[value_15] = (color_edit_alpha << 24) | value_18 & 0xFFFFFF;
                value_17 = 1;
            }
        }
        if ((theme_traits[1] & 4) != 0 &&
            (value_19 = AT(uint32, theme_settings_block_2, 40), ((value_19 >> *theme_traits) & 1) != theme_flag_edit_value)) {
            AT(uint32, theme_settings_block_2, 40) = value_19 ^ (1 << *theme_traits);
        } else if (!value_17) {
            goto LABEL_118;
        }
        start_theme_apply_delay((uint8)theme_traits[2]);
    }
LABEL_118:
    result = (uint32)theme_save_state;
    if (theme_save_state == 7) {
        result = get_old_loader_block();
        if (!result) {
            theme_save_state = 1;
            value_21 = 0;
            goto LABEL_126;
        }
        if (AT(uint32, result, 56) == AT(uint32, result, 48)) {
            value_20 = 2 * (AT(uint32, result, 72) >> 31) + 4;
        LABEL_125:
            theme_save_state = value_20;
            value_21 = AT(uint32, result, 72);
        LABEL_126:
            write_log_line("theme save ack %d", value_21);
            result = (uint32)menu_page_number;
            if (menu_page_number == 53)
                ++game_native_call_count;
            goto LABEL_128;
        }
        if ((uint32)(menu_frame_counter - AT(uint32, result, 4)) >= 0x12C) {
            value_20 = 8;
            goto LABEL_125;
        }
    }
LABEL_128:
    if (int_2f6d44) {
        result = (uint32)(menu_frame_counter - int_2f6d44);
        if ((int)result >= 91) {
            int_2f6d44 = 0;
            ++game_native_call_count;
        }
    }
    if (theme_apply_due_at) {
        result = (uint32)menu_frame_counter;
        if (menu_frame_counter - theme_apply_due_at >= 0) {
            theme_apply_due_at = 0;
            save_theme_file(theme_settings_block_2);
            result = (uint32)menu_page_number;
            if (menu_page_number == 53)
                ++game_native_call_count;
        }
    }
    return result;
}

// Applies a chosen GUI preset to the theme, pushes its colours and logs it.
int64 apply_theme_gui_preset(uint32 arg_1) {
    uint32 *theme_settings_block;

    theme_settings_block = get_theme_settings_block();
    apply_gui_preset_values((int64)(theme_settings_block + 2), arg_1);
    theme_settings_block[7] = theme_accent_setting;
    push_theme_colors_to_shared(theme_settings_block[9]);
    is_theme_picture_change_pending = 1;
    header_picture_index = 0;
    theme_picture_requested_index = 0;
    write_log_line("theme gui %d", arg_1);
    return start_theme_apply_delay(31);
}

// Fills the theme structure with the values of the chosen GUI preset.
char apply_gui_preset_values(int64 arg_1, uint32 selected_theme_id) {
    int is_video_theme_index_2, value_2;
    int64 value_1, i, j, m, k;
    char *text_1;

    is_video_theme_index_2 = is_video_theme_index(selected_theme_id);
    LOW8(value_1) = reset_theme_settings(arg_1, is_video_theme_index_2);
    if (selected_theme_id == 23 || selected_theme_id == 32)
        goto LABEL_5;
    if (selected_theme_id == 55) {
        AT(uint32, arg_1, 8) = 12;
        AT(uint32, arg_1, 16) = 13;
        AT(uint32, arg_1, 168) = mix_colors(AT(uint32, arg_1, 60), 0xFFFFFFu, 35) | 0x64000000;
    LABEL_5:
        AT(uint32, arg_1, 28) = selected_theme_id;
        goto LABEL_6;
    }
    if ((int)selected_theme_id <= 0)
        return value_1;
LABEL_6:
    if (selected_theme_id > 0x37 || (value_1 = 0x80000100800000LL, !_bittest64(&value_1, selected_theme_id))) {
        LOW32(value_1) = is_theme_allowed(selected_theme_id, menu_sub_tab_index);
        if ((uint32)value_1) {
            for (i = -39; i; ++i)
                *(uint32 *)(arg_1 + 4 * i + 192) = data_2c17d0[39 * selected_theme_id + i];
            text_1 = (char *)&themes_data_2c3d00 + 5 * selected_theme_id;
            for (j = 0; j != 5 && *(text_1 - 5); ++j)
                *(uint32 *)(arg_1 + 4 * j) = (uint8)text_1[j - 5];
            value_2 = themes_data_2c3e40[selected_theme_id - 1];
            AT(uint32, arg_1, 32) = value_2;
            AT(uint32, arg_1, 28) = selected_theme_id;
            switch (selected_theme_id) {
            case '2':
                AT(uint64, arg_1, 36) = 0x5C190F375C762ABELL;
                AT(uint32, arg_1, 32) = value_2 | 1;
                migrate_old_theme_colors(arg_1);
                break;
            case '0':
                for (k = 28; k != 34; ++k)
                    *(uint32 *)(arg_1 + 4 * k) = 1679235099;
                AT(uint32, arg_1, 124) = 1684235115;
                AT(uint64, arg_1, 132) = 0x640062C96463636BLL;
                AT(uint64, arg_1, 180) = 0x649B9BA1640062C9LL;
                apply_preset_color_overrides(arg_1, 0);
                break;
            case '(':
                for (m = 19;; ++m) {
                    if (m != 22) {
                        if (m == 26)
                            goto LABEL_32;
                        *(uint32 *)(arg_1 + 4 * m + 36) = 1692982990;
                    }
                }
                break;
            }
        LABEL_32:
            LOW32(value_1) = is_picture_theme_index(selected_theme_id);
            if ((uint32)value_1)
                AT(uint8, arg_1, 202) = 73;
            switch (selected_theme_id) {
            case 5u:
                LOW8(value_1) = 67;
                break;
            case 0x10u:
                LOW8(value_1) = 75;
                break;
            case 0x15u:
                LOW8(value_1) = 72;
                break;
            case 0x22u:
                LOW8(value_1) = 86;
                break;
            default:
                return value_1;
            }
            AT(uint8, arg_1, 202) = value_1;
        }
    }
    return value_1;
}

// Splits the edited theme colour into the slider values shown on the page.
int64 load_color_edit_channels(void) {
    int value_1, value_3;
    int64 value_2, result;
    char *theme_traits;
    uint32 *theme_settings_block;

    theme_traits = get_theme_traits();
    theme_settings_block = get_theme_settings_block();
    value_1 = theme_settings_block[(uint32)get_theme_color_slot() + 11];
    color_edit_red = BYTE2(value_1);
    color_edit_green = BYTE1(value_1);
    color_edit_blue = (uint8)value_1;
    value_2 = (uint8)*theme_traits;
    color_edit_alpha = HIGH8(theme_settings_block[value_2 + 11]);
    value_3 = 0;
    if ((theme_traits[1] & 4) != 0)
        value_3 = (theme_settings_block[10] >> value_2) & 1;
    theme_flag_edit_value = value_3;
    result = (uint32)theme_color_edit_value;
    themes_int_303218 = theme_color_edit_value;
    ++game_native_call_count;
    return result;
}

// Writes the preset's colour table into the shared memory palette.
uint64 push_theme_colors_to_shared(uint32 selected_theme_id) {
    int64 value_1;
    uint64 result;
    uint32 *pointer_1;
    uint32 *pointer_2;

    pointer_1 = (uint32 *)&themes_data_2c12b0;
    pointer_2 = (uint32 *)&themes_data_2c1780;
    value_1 = 0;
    result = (uint64)&data_2c0380[18 * selected_theme_id];
    while (1) {
        if (value_1 == 17)
            goto LABEL_11;
        if (value_1 == 18)
            return result;
        if ((uint32)is_theme_excluded(selected_theme_id)) {
            result = *pointer_2;
        } else if ((int)selected_theme_id > 0 && selected_theme_id != 32 && (uint32)is_theme_allowed(selected_theme_id, 1)) {
            result = (uint32)data_2c0380[18 * selected_theme_id - 18 + value_1];
        } else {
            result = *pointer_1;
        }
        *(uint32 *)(4 * value_1 + 0x9200000864LL) = result;
    LABEL_11:
        ++value_1;
        ++pointer_1;
        ++pointer_2;
    }
}

// Replaces old default colour values in a loaded theme with newer ones.
void migrate_old_theme_colors(int64 arg_1) {
    int value_1, value_2;

    if (AT(uint32, arg_1, 52) == 1678970157 && AT(uint32, arg_1, 56) == 1678970157) {
        value_1 = AT(uint32, arg_1, 36);
        value_2 = AT(uint32, arg_1, 32);
        AT(uint32, arg_1, 52) = value_1 & 0xFF000000 | AT(uint32, arg_1, 40) & 0xFFFFFF;
        AT(uint32, arg_1, 56) = value_1;
        if ((value_2 & 1) != 0)
            AT(uint32, arg_1, 32) = value_2 | 0x10;
    }
    if (AT(uint32, arg_1, 60) == 1683096497)
        AT(uint32, arg_1, 60) = 592577457;
    if (AT(uint32, arg_1, 148) == 671088640)
        AT(uint32, arg_1, 148) = 1511591735;
    AT(uint8, arg_1, 202) = 80;
}

// Overwrites theme colours from a preset table, optionally only those still at default.
int64 apply_preset_color_overrides(int64 arg_1, int arg_2) {
    int64 result, value_1;

    for (result = 8; result != 224; result += 12) {
        value_1 = themes_data_2c3f40[result - 8];
        if (!arg_2 || *(uint32 *)(arg_1 + 4 * value_1 + 36) == *(uint32 *)&themes_data_2c3f40[result - 4])
            *(uint32 *)(arg_1 + 4 * value_1 + 36) = *(uint32 *)&themes_data_2c3f40[result];
    }
    if (arg_2) {
        result = AT(uint32, arg_1, 144);
        if ((uint32)result == 1693643511 || (uint32)result == 1691801824)
            AT(uint32, arg_1, 144) = 1688315829;
    }
    AT(uint8, arg_1, 202) = 77;
    return result;
}

// Writes the default colour table and marker into shared memory.
int64 reset_shared_palette(void) {
    int64 result, i;

    result = 0x9200000860LL;
    for (i = 0; i != 72; i += 4)
        AT(uint32, i, 0x9200000864LL) = *(uint32 *)((char *)&themes_data_2c12b0 + i);
    (*(uint64 *)0x9200000860) = 844710220;
    return result;
}

// Saves the theme with header and checksum to theme.cfg.
int64 save_theme_file(int64 theme_settings_block) {
    int64 i, value_3;
    uint32 save_file;
    int value_1, value_2, fnv1a_checksum;
    uint8 buffer_1[468];

    for (i = 12; i != 472; ++i)
        *((uint8 *)&value_3 + i) = *(uint8 *)(theme_settings_block + i - 4);
    value_3 = 0x1CC00013148544CLL;
    fnv1a_checksum = compute_fnv1a_checksum(buffer_1, 460);
    save_file = save_file_or_queue(0, "/data/leonida/config/theme.cfg", &value_3, 0x1D8u);
    if (save_file == -1) {
        value_2 = 1;
    } else {
        if (save_file != 1) {
            value_1 = 2 * (save_file >> 31) + 4;
            goto LABEL_10;
        }
        value_2 = 7;
    }
    value_1 = value_2;
LABEL_10:
    theme_save_state = value_1;
    return write_log_line("theme save %d", save_file);
}

// Replaces outdated colours in the shared palette for certain presets.
int64 migrate_old_palette_values(int arg_1) {
    int64 result;

    result = 0x920000086CLL;
    if ((*(uint64 *)0x920000087C) == 190)
        (*(uint64 *)0x920000087C) = data_2c0380[18 * arg_1 - 12];
    if (arg_1 == 48) {
        (*(uint64 *)0x9200000888) = 0;
        if ((*(uint64 *)0x920000086C) == 19)
            (*(uint64 *)0x920000086C) = 15;
        if ((*(uint64 *)0x9200000880) == 56)
            (*(uint64 *)0x9200000880) = 72;
        if ((*(uint64 *)0x9200000884) == 15)
            (*(uint64 *)0x9200000884) = 16;
    } else if (arg_1 == 50) {
        (*(uint64 *)0x920000088C) = 1;
    }
    return result;
}

// Stores two neighbouring theme colours for later blending.
int64 load_gradient_colors(int64 arg_1) {
    int64 result;

    accent_color_secondary = get_shifted_accent_color(arg_1);
    result = get_shifted_accent_color((uint32)(arg_1 + 1));
    accent_color_primary = result;
    return result;
}

// ============================================================================
//  Applying Themes
// ============================================================================

// Acts on theme page options: presets, reset, colour changes and Photo Mode.
int64 handle_theme_option(int64 arg_1) {
    int value_1, value_6, value_8, value_9, value_11, theme_color_slot, value_14;
    int64 result, value_2, value_4, value_5, value_7, value_10, i, value_12, value_13;
    uint8 value_3;
    uint32 *theme_settings_block;
    char *theme_traits;
    char *theme_traits_2;
    uint32 *pointer_1;
    const char *skip_to_nth_string_2;
    uint8 *text;
    char buffer_1[32];
    uint32 buffer_2[116];

    theme_settings_block = get_theme_settings_block();
    theme_traits = get_theme_traits();
    value_1 = AT(uint32, arg_1, 4);
    theme_traits_2 = theme_traits;
    result = (uint32)(value_1 >> 8);
    value_2 = (uint8)*theme_traits_2;
    value_3 = theme_traits_2[1];
    value_4 = (int64)(theme_settings_block + 2);
    value_5 = (uint8)value_1;
    switch ((int)result) {
    case 1:
        load_theme_colors(value_4, (uint8)value_1, 1);
        if ((uint32)value_5 == 10) {
            for (i = 0; i != 2; ++i) {
                *(uint32 *)((char *)&theme_custom_colors + i * 4) = 2142403185;
                header_picture_load_states[i] = 2;
                *(uint32 *)((char *)&theme_second_values + i * 4) = 1;
            }
            themes_int_2f6a40 = 2;
            theme_toggle_values[0] = 2;
        } else {
            int_2f5304 = 0;
            header_picture_load_states[0] = 0;
        }
        skip_to_nth_string_2 = skip_to_nth_string("Leonida (default)", value_5);
        write_log_line("theme preset %s", skip_to_nth_string_2);
        goto LABEL_34;
    case 2:
        theme_color_slot = get_theme_color_slot();
        value_9 = data_2c1720[value_5];
        value_10 = (int64)&theme_settings_block[theme_color_slot + 11];
        goto LABEL_40;
    case 3:
        result = 0x100400841LL;
        if (_bittest64(&result, (uint8)value_1))
            return result;
        value_7 = data_27f5d0[3 * (uint8)value_1];
        pointer_1 = theme_settings_block + 11;
        value_8 = theme_settings_block[value_7 + 11];
        if (((1LL << value_1) & 0x1CFFAAF738LL) != 0 || (value_3 & 1) == 0) {
            value_9 = value_8;
            value_10 = (int64)&pointer_1[(uint32)get_theme_color_slot()];
        } else {
            value_11 = pointer_1[value_7 + 1];
            set_color_keep_alpha((int64)&pointer_1[(uint8)*theme_traits_2], value_8);
            value_10 = (int64)&pointer_1[(uint32)value_2 + 1];
        LABEL_39:
            value_9 = value_11;
        }
    LABEL_40:
        set_color_keep_alpha(value_10, value_9);
    LABEL_41:
        value_13 = (uint8)theme_traits_2[2];
        goto LABEL_42;
    case 4:
        if ((value_3 & 1) == 0)
            return result;
        value_11 = theme_settings_block[value_2 + 11];
        set_color_keep_alpha((int64)&theme_settings_block[value_2 + 11], theme_settings_block[value_2 + 12]);
        value_10 = (int64)&theme_settings_block[value_2 + 12];
        goto LABEL_39;
    case 5:
        apply_gui_preset_values(buffer_1, theme_settings_block[9]);
        *(uint32 *)((char *)theme_settings_block + (uint32)(4 * value_2) + 44) = *(uint32 *)((char *)buffer_2 + (uint32)(4 * value_2));
        if ((value_3 & 1) != 0)
            *(uint32 *)((char *)theme_settings_block + (uint32)(4 * value_2) + 48) =
                *(uint32 *)((char *)&buffer_2[1] + (uint32)(4 * value_2));
        if ((theme_traits_2[1] & 4) != 0)
            theme_settings_block[10] = theme_settings_block[10] & ~(1 << value_2) | value_14 & (1 << value_2);
        goto LABEL_41;
    case 6:
        if (int_2f6d44) {
            int_2f6d44 = 0;
            apply_gui_preset_values(value_4, theme_settings_block[9]);
            value_12 = 0;
            theme_accent_setting = 0;
            while (value_12 != 2) {
                header_picture_load_states[value_12] = 0;
                theme_toggle_values[value_12] = 0;
                *(uint32 *)((char *)&theme_second_values + value_12 * 4) = 0;
                ++value_12;
            }
            write_log_line("theme reset", 8, &theme_second_values, theme_toggle_values);
        LABEL_34:
            value_13 = 31;
        LABEL_42:
            start_theme_apply_delay(value_13);
            return load_color_edit_channels();
        } else {
            result = menu_frame_counter | 1u;
            int_2f6d44 = menu_frame_counter | 1;
            ++game_native_call_count;
        }
        return result;
    case 7:
    case 9:
        value_6 = ((uint32)result == 9) ^ 3;
        goto LABEL_29;
    case 8:
        value_6 = 1;
    LABEL_29:
        config_theme_value = value_6;
        return load_color_edit_channels();
    case 10:
        if ((uint8)value_1 == 32 && !is_theme_editing_ready) {
            text = translate_text("Open Photo Studio once from the pause menu, then come back and select Photo Mode.");
            show_refusal_message(text);
        } else if ((uint8)value_1 != theme_settings_block[9] && (uint32)theme_has_picture((uint8)value_1) && can_capture_photo_theme() &&
                   !is_theme_picture_change_pending) {
            header_picture_index = value_5 + 1;
            theme_picture_requested_index = value_5 + 1;
        } else {
            apply_theme_gui_preset(value_5);
        }
        return load_color_edit_channels();
    default:
        return load_color_edit_channels();
    }
}

// Sets a frame stamp 45 frames ahead for the theme change.
int64 start_theme_apply_delay(int64 arg_1) {
    int64 result;

    request_menu_refresh(arg_1);
    result = (menu_frame_counter + 45) | 1u;
    theme_apply_due_at = (menu_frame_counter + 45) | 1;
    return result;
}

// ============================================================================
//  Choosing A Theme
// ============================================================================

// Returns the theme to draw with, after filtering.
int64 get_active_theme_id(void) {
    uint32 selected_theme_id;

    selected_theme_id = get_selected_theme_id();
    return filter_theme_id(selected_theme_id);
}

// Replaces themes that may not be used with the default.
int64 filter_theme_id(int64 selected_theme_id) {
    bool is_theme_excluded_2;
    int64 result;

    is_theme_excluded_2 = (uint32)is_theme_excluded(selected_theme_id) == 0;
    result = (uint32)selected_theme_id;
    if (!is_theme_excluded_2)
        result = 0;
    if ((uint32)selected_theme_id == 32)
        result = 0;
    if ((uint32)selected_theme_id == 55)
        return 0;
    return result;
}

// Returns the chosen theme number and caches its validity.
int64 get_selected_theme_id() {
    uint32 theme_settings_block;
    int value_1;

    theme_settings_block = 0;
    if (!is_menu_in_alternate_style)
        theme_settings_block = get_theme_settings_block()[9];
    value_1 = (menu_sub_tab_index != 0) + 2 * theme_settings_block;
    if ((theme_override_entry & 0x8000u) != 0 && HIGH16(theme_override_entry) == value_1) {
        return theme_override_entry & 0x7FFF;
    } else {
        if (!(uint32)is_theme_allowed(theme_settings_block, menu_sub_tab_index))
            theme_settings_block = 0;
        theme_override_entry = theme_settings_block | (value_1 << 16) | 0x8000;
    }
    return theme_settings_block;
}

// Returns the built-in picture id of the current theme for a slot.
int64 get_theme_picture_id(uint32 arg_1, int arg_2) {
    int theme_settings_block;

    if (!arg_2 && !header_picture_load_states[arg_1] &&
        (header_picture_index || (*(uint64 *)0x9200000888) && (!arg_1 || (*(uint64 *)0x9200000890))) &&
        (!header_picture_index ? (theme_settings_block = get_theme_settings_block()[9]) : (theme_settings_block = header_picture_index - 1),
         is_picture_theme_index(theme_settings_block))) {
        return lookup_theme_picture_table(theme_settings_block - 35, arg_1);
    } else {
        return 0;
    }
}

// Reads the picture id from the theme table by theme and slot.
int64 lookup_theme_picture_table(uint32 arg_1, int arg_2) {
    int64 result;

    result = 0;
    if (arg_1 <= 0xA)
        return themes_data_27df00[2 * arg_1 + arg_2];
    return result;
}

// Returns which picture theme uses a picture id.
int64 find_theme_of_picture(uint32 arg_1, int arg_2) {
    uint32 i;

    for (i = 1; i != 12; ++i) {
        if (arg_2 && arg_2 == (uint32)lookup_theme_picture_table(i - 1, arg_1))
            return i;
    }
    return 0;
}

// ============================================================================
//  Theme Colors
// ============================================================================

// Returns the shared theme settings block, filling in defaults first.
uint32 *get_theme_settings_block(void) {
    uint32 *value_1;

    if ((*(uint64 *)0x9200000800))
        value_1 = (uint32 *)((*(uint64 *)0x9200000800) + 61440LL);
    else
        value_1 = (uint32 *)long_2d4450;
    if (*value_1 != 1296585812 || *((uint16 *)value_1 + 2) != 468) {
        reset_theme_settings((int64)(value_1 + 2), 1);
        value_1[1] = 468;
        *value_1 = 1296585812;
    }
    return value_1;
}

// Lowers the opacity of two theme colors that use the default value.
int64 soften_theme_alpha(uint32 *pointer_1) {
    int value_1;
    int64 result;

    value_1 = pointer_1[11];
    if ((value_1 & 0xFF000000) == 0x64000000)
        pointer_1[11] = value_1 & 0xFFFFFF | 0x23000000;
    result = (uint32)pointer_1[15];
    if ((pointer_1[15] & 0xFF000000) == 0x64000000) {
        result = result & 0xFFFFFF | 0x23000000;
        pointer_1[15] = result;
    }
    pointer_1[6] = 1;
    return result;
}

// Blends two RGB colors by a percentage.
int64 mix_colors(uint32 shifted_accent_color, uint32 shifted_accent_color_2, int arg_1) {
    uint32 value_1, i, value_2;

    value_1 = 0;
    for (i = 0; i < 0x18; i += 8) {
        value_2 = (((100 - arg_1) * (uint8)(shifted_accent_color >> i) + arg_1 * (uint32)(uint8)(shifted_accent_color_2 >> i)) / 0x64) << i;
        value_1 |= value_2;
    }
    return value_1;
}

// Returns the RGB value at offset 68 of the current theme.
int64 get_theme_accent_color(void) {
    return get_theme_settings_block()[17] & 0xFFFFFF;
}

extern Vec256 ymmword_2CABD0;

// Returns a theme color, using the live preview value when editing it. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 get_color_pair(int arg_1) {
    int64 value_1, value_2, value_3, value_4;
    uint32 buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    if ((uint32)get_preview_color(arg_1 + 40, (int *)buffer_1)) {
        value_2 = HIGH16(buffer_1[0]);
        value_3 = 1;
    } else {
        value_4 = 4LL * arg_1;
        value_3 = LOW32(ymmword_2CABD0.m256_f32[value_4]);
        value_2 = LOW32(ymmword_2CABD0.m256_f32[value_4 + 1]);
    }
    return value_3 | (value_2 << 32);
}

// Returns the color being edited for a given index.
int64 get_preview_color(int arg_1, int *pointer_1) {
    int64 result;

    result = 0;
    if (HIGH8(picked_timecycle_color) == arg_1) {
        *pointer_1 = picked_timecycle_color & 0xFFFFFF;
        return 1;
    }
    return result;
}

// Returns the RGB bytes for a color index.
char *get_indexed_color(int arg_1) {
    int64 value_2, value_3;
    int16 value_4;
    int value_5;
    char *value_1;

    if (arg_1 <= 63)
        return (char *)&data_2798b0 + 3 * arg_1;
    value_2 = (uint32)(arg_1 - 64);
    value_3 = 3 * value_2;
    value_5 = 0xFFFFFF;
    value_1 = &indexed_color_bytes[3 * value_2];
    get_theme_color(value_2, 1, &value_5);
    value_4 = value_5;
    *value_1 = BYTE2(value_5);
    indexed_color_bytes[value_3 + 1] = HIGH8(value_4);
    indexed_color_bytes[value_3 + 2] = value_4;
    return value_1;
}

// Returns a theme color, preferring the one being edited.
int64 get_theme_color(int arg_1, int arg_2, int *pointer_1) {
    int preview_color;
    int64 result;

    preview_color = get_preview_color(arg_1 + 1, pointer_1);
    result = 1;
    if (!preview_color) {
        if (arg_2)
            *pointer_1 = theme_palette_colors[arg_1] & 0xFFFFFF;
        else
            return 0;
    }
    return result;
}

// Interpolates a colour from a seven step table by phase.
int64 get_cycling_color(int arg_1) {
    uint32 value_1, value_4, value_5, value_6;
    int value_2, value_3, value_7;

    value_1 = 0;
    value_2 = arg_1 / 20;
    if (arg_1 <= 139) {
        value_3 = arg_1 % 20;
        value_1 = 0;
        value_4 = 0;
        value_5 = themes_data_27a110[value_2];
        value_6 = themes_data_27a110[value_2 + 1];
        while (value_4 <= 0x17) {
            value_7 = (((20 - value_3) * (uint8)(value_5 >> value_4) + value_3 * (uint8)(value_6 >> value_4)) / 20) << value_4;
            value_4 += 8;
            value_1 |= value_7;
        }
    }
    return value_1;
}

// Returns a theme colour with its hue shifted by 30 degrees.
int64 get_shifted_accent_color(int64 arg_1) {
    int64 theme_color, current_theme_accent_setting;

    theme_color = get_theme_color_173f76(arg_1);
    current_theme_accent_setting = 0;
    if (!is_menu_in_alternate_style)
        current_theme_accent_setting = (uint32)theme_accent_setting;
    return shift_color_hue_30(theme_color & 0xFFFFFF, current_theme_accent_setting);
}

// Shifts a colour's hue by 30 degrees.
int64 shift_color_hue_30(int64 arg_1, int64 arg_2) {
    return rotate_color_hue(arg_1, arg_2, 30);
}

// Returns a colour of the current theme by index, with overrides.
int64 get_theme_color_173f76(int64 arg_1) {
    int64 result;
    int value_1;
    int *current_picker_edited_colour_slot;

    if (is_menu_in_alternate_style) {
        result = 0;
        if ((uint32)(arg_1 - 14) >= 4) {
            value_1 = 1677721600;
            if ((uint32)arg_1 >= 2) {
                value_1 = 671088640;
                if ((uint32)(arg_1 - 27) >= 2) {
                    value_1 = 1677721600;
                    if ((arg_1 & 0xFFFFFFFB) == 2)
                        value_1 = 587202560;
                }
            }
            return themes_data_27cce0[(int)arg_1] | (uint32)value_1;
        }
    } else {
        result = (uint32)get_theme_settings_block()[(int)arg_1 + 11];
        if (picker_edited_colour_slot == (uint32)arg_1 + 1) {
            current_picker_edited_colour_slot = &picker_edited_colour_slot;
        } else {
            if (picker_preview_colour_slot != (uint32)arg_1 + 1)
                return result;
            current_picker_edited_colour_slot = &picker_preview_colour_slot;
        }
        return (uint32)current_picker_edited_colour_slot[1];
    }
    return result;
}

// Rotates the hue of a packed colour by a given angle.
int64 rotate_color_hue(uint32 arg_1, int arg_2, int arg_3) {
    uint32 value_1, value_2, value_14, value_21;
    int value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_16, value_17, value_18;
    int value_19, value_20, value_22, value_23;
    bool value_15;

    if ((uint32)(arg_2 - 360) >= 0xFFFFFE99) {
        value_1 = BYTE1(arg_1);
        value_2 = BYTE1(arg_1);
        if (BYTE2(arg_1) > (uint32)BYTE1(arg_1))
            value_1 = BYTE2(arg_1);
        if (BYTE2(arg_1) < (uint32)BYTE1(arg_1))
            value_2 = BYTE2(arg_1);
        if (value_1 <= (uint8)arg_1)
            value_1 = (uint8)arg_1;
        if (value_2 >= (uint8)arg_1)
            value_2 = (uint8)arg_1;
        value_3 = value_1 - value_2;
        if (value_1 != value_2) {
            if (value_1 == BYTE2(arg_1)) {
                value_4 = BYTE1(arg_1) - (uint8)arg_1;
            } else if (value_1 == BYTE1(arg_1)) {
                value_4 = (uint8)arg_1 - BYTE2(arg_1) + 2 * value_3;
            } else {
                value_4 = BYTE2(arg_1) - BYTE1(arg_1) + 4 * value_3;
            }
            value_5 = (arg_3 + value_3 * arg_2) / 60;
            value_6 = 6 * value_3;
            value_7 = 2 * value_3;
            value_8 = 2 * value_3;
            value_9 = value_4 + value_5 + ((6 * value_3) & ((value_4 + value_5) >> 31));
            if (value_9 < 6 * value_3)
                value_6 = 0;
            value_10 = value_9 - value_6;
            value_11 = 3 * value_3 - value_10;
            if (value_11 < 0)
                value_11 = value_10 - 3 * value_3;
            value_12 = value_1 - value_2;
            value_13 = value_11 - value_3;
            if (value_13 < value_3)
                value_12 = value_13;
            if (value_13 < 0)
                value_12 = 0;
            value_14 = value_2 + value_12;
            value_15 = value_8 < value_10;
            value_16 = value_8 - value_10;
            if (value_15)
                value_16 = value_10 - value_7;
            value_17 = value_1 - value_2;
            value_18 = 2 * value_3 - value_16;
            value_19 = 4 * value_3;
            if (value_18 < value_3)
                value_17 = value_18;
            if (value_18 < 0)
                value_17 = 0;
            value_20 = value_10 - value_19;
            value_21 = value_2 + value_17;
            value_15 = value_19 < value_10;
            value_22 = value_19 - value_10;
            if (value_15)
                value_22 = value_20;
            value_23 = value_7 - value_22;
            if (value_23 < value_3)
                value_3 = value_23;
            if (value_23 < 0)
                value_3 = 0;
            return (value_14 << 16) | (value_2 + value_3) | arg_1 & 0xFF000000 | (value_21 << 8);
        }
    }
    return arg_1;
}

// Returns the theme index, keeping 55 as is.
int64 get_effective_theme_index(int selected_theme_id) {
    if (selected_theme_id == 55)
        return 55;
    else
        return filter_theme_id(*(int64 *)&selected_theme_id);
}

// Returns the preview or saved color value.
int64 get_current_color_value(void) {
    int *current_picker_vehicle_color_extra;

    current_picker_vehicle_color_extra = &picker_vehicle_color_extra;
    if (picker_vehicle_color_value)
        current_picker_vehicle_color_extra = &picker_vehicle_color_value;
    if (*current_picker_vehicle_color_extra && picker_color_owner == vehicle_paint_color_setting)
        return *current_picker_vehicle_color_extra & 0xFFFFFF;
    else
        return get_cycling_color(vehicle_paint_color_setting);
}

// Replaces the RGB part of a colour and keeps its alpha.
int64 set_color_keep_alpha(int64 arg_1, int arg_2) {
    int64 result;

    result = AT(uint8, arg_1, 3) << 24;
    *(uint32 *)arg_1 = result | arg_2 & 0xFFFFFF;
    return result;
}

// Returns which theme colour slot is being edited.
int64 get_theme_color_slot(void) {
    int64 value_1;
    char *theme_traits;

    theme_traits = get_theme_traits();
    LOW32(value_1) = 0;
    if ((theme_traits[1] & 1) != 0)
        value_1 = theme_color_edit_value != 0;
    return (uint8)*theme_traits + (uint32)value_1;
}

// Blends the two stored colours at a position from 0 to 1.
int64 sample_theme_gradient(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2;

    vector_2 = (Vec128)0x3FF0000000000000uLL;
    vector_2.m128d_f64[0] = min_double(1.0, vector_1.m128d_f64[0]);
    return blend_colors(accent_color_secondary, accent_color_primary, v_andnpd(v_cmpltsd(vector_1, (Vec128)0), vector_2).m128d_f64[0]);
}

// Returns the first of three theme colours that is bright enough, else white.
int64 pick_bright_theme_color(int64 arg_1) {
    int64 value_1, result;

    value_1 = 0;
    while (value_1 != 3) {
        result = get_shifted_accent_color(*(uint8 *)(arg_1 + value_1++));
        if (587 * BYTE1(result) + 299 * BYTE2(result) + 114 * (uint32)(uint8)result >= 0xFA00)
            return result;
    }
    return 0xFFFFFF;
}

// Returns a lightened version of theme colour six.
int64 get_light_accent_color(void) {
    uint32 shifted_accent_color;

    shifted_accent_color = get_shifted_accent_color(6);
    return mix_colors(shifted_accent_color, 0xFFFFFFu, 24);
}

// Probably: adds flag bits to a colour value depending on page kind.
int64 pack_color_argument(int64 arg_1, int arg_2) {
    int value_1;

    value_1 = 0;
    if ((uint32)get_active_theme_id() == 14) {
        value_1 = 0x2000000;
        if (arg_2) {
            if ((uint32)get_theme_color_173f76(38) != 1694498815)
                value_1 = ((uint32)arg_1 != (uint32)get_shifted_accent_color(38)) << 25;
        }
    }
    return value_1 | (uint32)arg_1 | 0x1000000;
}

// Rebuilds a theme copy when the current preset changes.
int64 cache_theme_for_style() {
    int64 result;
    int value_1;

    result = get_selected_theme_id();
    if ((uint32)result != themes_int_2cd2c4) {
        value_1 = result;
        LOW8(result) = apply_gui_preset_values(&gui_preset_values, result);
        themes_int_2cd2c4 = value_1;
    }
    return result;
}

// Returns the colour string used for a row's value.
int64 get_value_color_text(int64 active_theme_id) {
    uint32 mix_colors_2, shifted_accent_color;

    if ((uint32)get_selected_theme_id() == 55 && !((uint32)active_theme_id | is_menu_in_alternate_style)) {
        shifted_accent_color = get_shifted_accent_color(24);
        mix_colors_2 = mix_colors(shifted_accent_color, 0, 22);
    } else {
        mix_colors_2 = get_shifted_accent_color((((uint32)active_theme_id | 0x1900000000uLL) - 1) >> 32);
    }
    return (int64)format_hex_color_1b9a5a(mix_colors_2);
}

// ============================================================================
//  Theme Traits
// ============================================================================

// Tells whether a theme number is 23 or 34.
int64 is_theme_excluded(int selected_theme_id) {
    return (selected_theme_id == 23) | (uint8)(selected_theme_id == 34);
}

// Checks that a theme number may be selected.
int64 is_theme_allowed(uint32 selected_theme_id, int arg_1) {
    int64 value_1, value_2;

    LOW32(value_1) = 0;
    if ((selected_theme_id & 0x3D) != 20 && selected_theme_id < 0x3E && selected_theme_id != 3) {
        if (selected_theme_id > 0x31 || (value_2 = 0x2000000000780LL, !_bittest64(&value_2, selected_theme_id))) {
            if (arg_1 | selected_theme_id ^ 0x13) {
                LOW32(value_1) = 1;
                if (selected_theme_id >= 0x18 && !is_special_theme(selected_theme_id) && selected_theme_id - 32 >= 0xE)
                    return selected_theme_id >= 0x30;
            }
        }
    }
    return (uint32)value_1;
}

// Tells whether a theme number is 27, 30 or 51.
int64 is_special_theme(int active_theme_id) {
    int64 result;

    result = 1;
    if (active_theme_id != 27 && active_theme_id != 30)
        return active_theme_id == 51;
    return result;
}

// Tests whether a theme index is one of the eleven picture themes.
int64 is_picture_theme_index(int arg_1) {
    return (uint32)(arg_1 - 35) < 0xB;
}

// Tests whether the theme index is 0 or 55.
int64 is_video_theme_index(int selected_theme_id) {
    return (selected_theme_id == 0) | (uint8)(selected_theme_id == 55);
}

extern Vec256 ymmword_2DF5C0;
extern Vec256 ymmword_2F6790;

// Returns the tab chosen on page 193 or -1.
int64 get_theme_tab_index(void) {
    int value_1;
    int64 result;
    float amount_1;

    value_1 = menu_tab_depth - 1;
    result = -1;
    if ((uint32)(menu_tab_depth - 1) <= 7 && LOW32(ymmword_2DF5C0.m256_f32[value_1]) == 193) {
        amount_1 = ymmword_2F6790.m256_f32[value_1];
        result = -1;
        if (LOW32(amount_1) < 7)
            return LOW32(amount_1);
    }
    return result;
}

// Builds the list of rows the theme page shows for the current theme.
int64 build_theme_page_layout(uint8 *pointer_1) {
    char theme_traits;
    int64 value_1, value_2, value_3;
    uint32 value_4;
    char *theme_traits_2;

    theme_traits = get_theme_traits()[1];
    *pointer_1 = 0;
    if ((theme_traits & 1) != 0) {
        pointer_1[1] = 1;
        value_4 = 2;
    } else {
        value_4 = 1;
    }
    *(uint16 *)&pointer_1[value_4] = 770;
    pointer_1[value_4 + 2] = 4;
    value_1 = value_4 + 3LL;
    theme_traits_2 = get_theme_traits();
    if ((uint32)theme_has_second_feature(theme_traits_2)) {
        pointer_1[value_1] = 5;
        LOW32(value_1) = value_4 | 4;
    }
    if ((theme_traits & 4) != 0) {
        value_2 = (uint32)value_1;
        LOW32(value_1) = value_1 + 1;
        pointer_1[value_2] = 6;
    }
    if ((theme_traits & 1) != 0) {
        value_3 = (uint32)value_1;
        LOW32(value_1) = value_1 + 1;
        pointer_1[value_3] = 7;
    }
    *(uint16 *)&pointer_1[(uint32)value_1] = 2312;
    pointer_1[(uint32)value_1 + 2] = 10;
    return (uint32)(value_1 + 3);
}

// Returns the trait bytes of the current theme.
char *get_theme_traits(void) {
    int64 current_color_picker_target;

    current_color_picker_target = (uint32)color_picker_target;
    if (((1LL << color_picker_target) & 0x100400841LL) != 0)
        current_color_picker_target = 1;
    if ((uint32)(color_picker_target - 1) >= 0x24)
        current_color_picker_target = 1;
    return (char *)&data_27f5d0 + 3 * current_color_picker_target;
}

// Probably: checks a theme trait flag or a fallback condition.
int64 theme_has_second_feature(uint8 *theme_traits) {
    int64 result;

    if ((theme_traits[1] & 2) != 0)
        return 1;
    result = 0;
    if (*theme_traits == 2)
        return theme_shows_header_option();
    return result;
}

// Probably: decides from the theme index whether a header option applies.
int64 theme_shows_header_option() {
    int active_theme_id, selected_theme_id, selected_theme_id_2;
    uint32 value_1;

    active_theme_id = get_active_theme_id();
    value_1 = 1;
    if (is_menu_in_alternate_style || (selected_theme_id_2 = get_selected_theme_id(), !(uint32)is_video_theme_index(selected_theme_id_2))) {
        if (!is_special_theme(active_theme_id)) {
            selected_theme_id = get_selected_theme_id();
            if (!is_theme_33_or_34(selected_theme_id) && active_theme_id != 52)
                return active_theme_id == 54;
        }
    }
    return value_1;
}

// Tests whether the theme index is 33 or 34.
int64 is_theme_33_or_34(int selected_theme_id) {
    return (uint32)(selected_theme_id - 33) < 2;
}

// Tests whether the theme index is 57 or 61.
int64 is_theme_57_or_61(int active_theme_id) {
    return (active_theme_id & 0xFFFFFFFB) == 57;
}

// Tests whether a theme is a video or picture theme.
int64 theme_has_picture(int64 selected_theme_id) {
    return (uint32)is_video_theme_index(selected_theme_id) || is_picture_theme_index(selected_theme_id);
}

// Says whether the game photo state allows opening Photo Mode now.
int64 can_capture_photo_theme(void) {
    int64 helper_media_block;
    int64 result;

    helper_media_block = get_helper_media_block();
    result = 0;
    if (helper_media_block && AT(uint32, helper_media_block, 4) && !byte_2f532c && !header_picture_override && !header_picture_load_states)
        return int_2f5304 == 0;
    return result;
}

// Probably: says whether a picture effect applies for a slot under the current theme.
int64 is_theme_effect_enabled(int arg_1) {
    uint32 value_1;

    value_1 = 1;
    if (header_picture_load_states[arg_1] != 1) {
        if ((uint32)is_picture_feature_enabled(arg_1)) {
            if (arg_1)
                return is_menu_in_alternate_style == 0;
        } else {
            return 0;
        }
    }
    return value_1;
}

// Returns the theme's opacity byte divided by 100.
double get_theme_opacity(int64 arg_1) {
    return (double)((uint32)get_theme_color_173f76(arg_1) >> 24) / 100.0;
}

// Probably: returns which built in font applies for a theme kind and role.
int64 get_theme_font_index(int64 arg_1) {
    uint32 active_theme_id, value_1, active_theme_id_2;
    int value_2;
    uint32 *theme_settings_block;

    active_theme_id = get_active_theme_id();
    value_1 = -1;
    if (menu_bitmap_target) {
        active_theme_id_2 = active_theme_id;
        if ((uint32)does_theme_kind_use_font(active_theme_id)) {
            theme_settings_block = get_theme_settings_block();
            value_2 = themes_data_2c3d00[5 * active_theme_id_2 - 5 + (uint32)arg_1];
            if (theme_settings_block[(uint32)arg_1 + 2] == value_2) {
                if (active_theme_id_2 ^ 1 | (uint32)arg_1 ^ 1) {
                    if (value_2 == 12) {
                        return 3;
                    } else {
                        if (value_2 != 19)
                            return value_2 == 26;
                        return 2;
                    }
                } else {
                    return 1;
                }
            }
        }
    }
    return value_1;
}

// Says whether a theme kind draws with its own fonts.
int64 does_theme_kind_use_font(uint32 active_theme_id) {
    uint32 value_1;
    int64 value_2;

    value_1 = 1;
    if (active_theme_id != 1 && active_theme_id != 6 && !is_special_theme(active_theme_id)) {
        if (active_theme_id > 0x36)
            return active_theme_id == 18;
        value_2 = 0x70000200000000LL;
        if (!_bittest64(&value_2, active_theme_id))
            return active_theme_id == 18;
    }
    return value_1;
}

// Returns a theme opacity chosen by a setting.
int64 get_panel_opacity(void) {
    int theme_shows_header_option_2;
    int64 result;

    theme_shows_header_option_2 = theme_shows_header_option();
    get_theme_opacity((uint32)(2 * theme_shows_header_option_2));
    return result;
}

// Probably: says whether the theme's two header colours are equal and effects off.
int64 is_plain_header_color(void) {
    uint32 value_1;
    int shifted_accent_color;

    if ((*(uint64 *)0x9200000888)) {
        value_1 = 0;
        if (!(uint32)is_theme_effect_enabled(0) && get_theme_settings_block()[2] == 13) {
            shifted_accent_color = get_shifted_accent_color(12);
            return shifted_accent_color == (uint32)get_shifted_accent_color(13);
        }
    } else {
        return 0;
    }
    return value_1;
}

// Returns one flag bit of the current theme's style record.
int64 get_theme_style_flag(int64 selected_theme_id) {
    return data_2bee30[16 * (int)filter_theme_id(selected_theme_id) + 10] & 0x40;
}

// Says whether theme colour 27 is one specific value.
int64 is_default_accent_color(void) {
    return (uint32)get_theme_color_173f76(27) == 1688315829;
}

// Says whether a theme colour differs from the preset's default.
int64 is_theme_color_changed(int64 arg_1) {
    int64 result;

    result = 0;
    if (!is_menu_in_alternate_style)
        return ((gui_preset_values[(uint32)arg_1 + 9] ^ (uint32)get_theme_color_173f76(arg_1)) & 0xFFFFFF) != 0;
    return result;
}

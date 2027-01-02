// ============================================================================
//  Settings
//  Loading, saving and reading the menu's settings.
//
//  In this file:
//    Loading And Saving                           2
//    Named Settings                               4
// ============================================================================

#include "functions.h"

// ============================================================================
//  Loading And Saving
// ============================================================================

extern Vec256 ymmword_2F6640;

// Loads, applies, saves and deletes config.json through the helper. Careful: this C does not know where the
// original gets ymm0 from; the ELF uses the exact code.
char update_config_load_save() {
    Vec256 vector_1;
    int64 loader_file_channel, current_language_file_buffer, loader_file_channel_2, value_1, loader_file_channel_4;
    int poll_loader_file_reply_2, value_2, current_config_request_sent_at, current_config_buffer_toggle, loader_file_channel_3,
        current_config_theme_value, sync_named_settings_2, value_3, current_config_saved_buffer_choice, current_config_operation,
        hash_string_fnv_2, current_config_operation_2, hash_string_fnv_3, current_config_operation_3;
    int value_6, value_9, value_10, value_11, value_12, value_13, value_14, poll_loader_file_reply_3, current_config_saved_buffer_choice_2;
    bool value_4, value_5;
    uint64 i, value_7, j, k;
    float amount_1;
    int64 value_8;
    uint32 *pointer_1;
    char *text;
    uint8 *text_2;
    char *text_3;
    char *text_4;
    uint8 *text_5;
    const char *text_6;
    uint8 *text_7;
    char *text_8;
    uint8 *text_9;
    char *text_1;
    char *text_10;
    uint8 *text_11;
    char *text_12;
    uint8 *text_13;
    char *text_14;
    uint8 *append_string_2;
    uint8 *append_string_3;
    uint8 *append_string_4;
    char *text_15;
    uint8 *append_string_5;
    char *text_16;
    uint8 *append_string_6;
    uint8 *append_number_2;
    uint32 *pointer_2;
    uint8 *model_hash[6];

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    loader_file_channel = get_loader_file_channel();
    current_language_file_buffer = language_file_buffer;
    loader_file_channel_2 = loader_file_channel;
    pointer_1 = (uint32 *)(language_file_buffer + 0x200000);
    value_1 = language_file_buffer + 0x200000;
    if (!language_file_buffer)
        value_1 = 0;
    if (!settings_byte_2f657c) {
        settings_byte_2f657c = 1;
        settings_int_2f658c = 4;
        LOW8(loader_file_channel) = is_config_autosave_enabled;
        config_autosave_saved_value = is_config_autosave_enabled;
    }
    if (!loader_file_channel_2) {
        if (!config_theme_value)
            return loader_file_channel;
        text = "needs the loader's helper";
        goto LABEL_16;
    }
    loader_file_channel = get_shared_file_buffer();
    if (!loader_file_channel) {
        if (!config_theme_value)
            return loader_file_channel;
        text = "out of memory";
    LABEL_16:
        config_theme_value = 0;
        text_2 = translate_text(text);
        LOW8(loader_file_channel) = set_spawn_status_text(&config_status_text, text_2, -1);
        return loader_file_channel;
    }
    if (config_operation) {
        poll_loader_file_reply_2 = poll_loader_file_reply(&settings_data_2f6598, loader_file_channel_2, model_hash, &value_14);
        if (poll_loader_file_reply_2 == -2) {
            text_7 = translate_text("helper not answering");
            set_spawn_status_text(&config_status_text, text_7, -1);
            LOW8(value_2) = 1;
        } else {
            if (poll_loader_file_reply_2 == -1)
                settings_int_2f658c = config_saved_buffer_choice;
            value_2 = 0;
        }
        value_3 = (int)model_hash[0];
        value_4 = poll_loader_file_reply_2 == 1 && LOW32(model_hash[0]) != 0;
        if (value_4) {
            LOW32(loader_file_channel_4) = value_2;
            switch (LOW32(model_hash[0])) {
            case 0xFFFFFFEA:
                text_8 = "loader update needed";
                break;
            case 0xFFFFFFDB:
                text_8 = "not loaded: the game closed right after the last load";
                break;
            case 0xFFFFFFAA:
                text_8 = "config.json is not valid JSON (loader.log)";
                break;
            default:
                text_8 = "file error";
                break;
            }
            text_9 = translate_text(text_8);
            set_spawn_status_text(&config_status_text, text_9, -1);
            write_log_line("config: op %d res %d", config_operation, value_3);
            LOW8(value_2) = loader_file_channel_4;
        }
        current_config_saved_buffer_choice = config_saved_buffer_choice;
        if (config_saved_buffer_choice == 6) {
            if (!(value_4 | (uint8)value_2)) {
                current_config_operation = config_operation;
                goto LABEL_48;
            }
            settings_int_2f6660 = -1;
            config_values_buffer = (Vec256)v256_pcmpeqd(vector_1, vector_1);
        }
        current_config_operation = config_operation;
        if (config_operation == 9 && value_4) {
            value_5 = 0;
            settings_int_2f658c = 7;
            goto LABEL_56;
        }
    LABEL_48:
        current_config_saved_buffer_choice_2 = config_saved_buffer_choice;
        LOW32(loader_file_channel_4) = value_3;
        value_5 = poll_loader_file_reply_2 != 1;
        if (poll_loader_file_reply_2 == 1 && value_3 == 0) {
            value_5 = 0;
            if ((current_config_operation == 6 || current_config_operation == 9) && !is_job_save_loaded) {
                poll_loader_file_reply_3 = poll_loader_file_reply_2;
                pointer_2 = pointer_1;
                for (i = 0; i != 36; i += 4LL) {
                    text_1 = (&settings_pointer_23baf0)[i / 2 + 1];
                    hash_string_fnv_2 = hash_string_fnv((&settings_pointer_23baf0)[i / 2]);
                    LOW32(amount_1) = lookup_value_by_hash((uint32 *)value_1, hash_string_fnv_2, 0);
                    ymmword_2F6640.m256_f32[i / 4] = amount_1;
                    *(float *)text_1 = amount_1;
                }
                is_job_save_loaded = 1;
                value_5 = 0;
                pointer_1 = pointer_2;
                poll_loader_file_reply_2 = poll_loader_file_reply_3;
            }
        }
        value_3 = loader_file_channel_4;
        current_config_saved_buffer_choice = current_config_saved_buffer_choice_2;
        if (!value_5 && (uint32)loader_file_channel_4 == 0) {
            current_config_operation_2 = config_operation;
            if (config_operation == 9 ||
                (value_3 = loader_file_channel_4, current_config_saved_buffer_choice = current_config_saved_buffer_choice_2,
                 config_operation == 6 && current_config_saved_buffer_choice_2 != 7)) {
                hash_string_fnv_3 = hash_string_fnv("loadOnStart");
                is_config_autosave_enabled = lookup_value_by_hash((uint32 *)value_1, hash_string_fnv_3, 0) != 0;
                config_autosave_saved_value = is_config_autosave_enabled;
                settings_int_2f6588 = current_config_operation_2 == 6;
                if (current_config_operation_2 == 6) {
                    config_request_sent_at = menu_frame_counter | 1;
                    current_config_operation_3 = 6;
                } else {
                    if (is_config_autosave_enabled) {
                        value_6 = 301;
                        if ((uint32)menu_frame_counter >= 0x12D)
                            value_6 = menu_frame_counter | 1;
                        config_request_sent_at = value_6;
                    }
                    text_12 = "loading on start...";
                    if (!is_config_autosave_enabled)
                        text_12 = "found";
                    text_13 = translate_text(text_12);
                    set_spawn_status_text(&config_status_text, text_13, -1);
                    current_config_operation_3 = config_operation;
                }
                LOW8(loader_file_channel) = write_log_line("config: op %d, %d keys, load on start %d", current_config_operation_3,
                                                           *pointer_1, is_config_autosave_enabled);
                goto LABEL_72;
            }
        }
    LABEL_56:
        LOW8(loader_file_channel) = value_5 || value_3 != 0 || (uint32)(current_config_saved_buffer_choice - 8) >= 0xFFFFFFFE;
        if (!(uint8)loader_file_channel) {
            text_10 = "saved";
            if (config_operation == 8)
                text_10 = "deleted";
            text_11 = translate_text(text_10);
            LOW8(loader_file_channel) = set_spawn_status_text(&config_status_text, text_11, -1);
        }
    LABEL_72:
        if (poll_loader_file_reply_2)
            config_operation = 0;
        return loader_file_channel;
    }
    LOW8(loader_file_channel) = config_request_sent_at;
    if (!config_request_sent_at)
        goto LABEL_27;
    if (menu_frame_counter - config_request_sent_at >= 0) {
        LOW8(loader_file_channel) = integrity_block_frame | ghost_mode_stage;
        if (!(integrity_block_frame | ghost_mode_stage)) {
            current_config_request_sent_at = 0;
            LOW32(loader_file_channel) = sync_named_settings(0, 0, value_1);
            current_config_buffer_toggle = config_buffer_toggle;
            config_buffer_toggle ^= 1u;
            if (config_buffer_toggle)
                current_config_request_sent_at = (menu_frame_counter + 15) | 1;
            ++game_native_call_count;
            config_request_sent_at = current_config_request_sent_at;
            if (current_config_buffer_toggle == 1) {
                text_3 = "loaded, rows:";
                loader_file_channel_4 = loader_file_channel_2;
                text_4 = data_265828;
                loader_file_channel_3 = loader_file_channel;
                if (!settings_int_2f6588) {
                    text_3 = "loaded on start, rows:";
                    text_4 = " on start";
                }
                text_5 = translate_text(text_3);
                set_spawn_status_text(&config_status_text, text_5, loader_file_channel_3);
                text_6 = text_4;
                loader_file_channel_2 = loader_file_channel_4;
                LOW8(loader_file_channel) =
                    write_log_line("config: applied%s, %d rows of %d keys", text_6, loader_file_channel_3, *pointer_1);
                current_config_request_sent_at = config_request_sent_at;
            }
            if (!current_config_request_sent_at) {
            LABEL_27:
                current_config_theme_value = settings_int_2f658c;
                if (config_theme_value != 0 && settings_int_2f658c == 0) {
                    current_config_theme_value = config_theme_value;
                    settings_int_2f658c = config_theme_value;
                    config_theme_value = 0;
                }
                if (current_config_theme_value) {
                    model_hash[0] = (uint8 *)(value_1 + 4);
                    if (current_config_theme_value == 1) {
                        sync_named_settings_2 = sync_named_settings((int64 *)model_hash, current_language_file_buffer + 2113424, 0);
                        write_log_line("config: saving %d rows", sync_named_settings_2);
                        current_config_theme_value = settings_int_2f658c;
                    }
                } else {
                    if (is_config_autosave_enabled == config_autosave_saved_value) {
                        LOW32(loader_file_channel) = 0;
                        value_7 = 0;
                        for (j = 0; is_job_save_loaded && j < 9; ++j) {
                            value_8 = *(uint32 *)(&settings_pointer_23baf0)[value_7 / 2 + 1] != LOW32(ymmword_2F6640.m256_f32[value_7 / 4]);
                            value_7 += 4LL;
                            LOW32(loader_file_channel) = value_8 + loader_file_channel;
                        }
                        if (!(uint32)loader_file_channel)
                            return loader_file_channel;
                        LOW8(loader_file_channel) = menu_frame_counter - config_change_seen_at;
                        if ((uint32)(menu_frame_counter - config_change_seen_at) < 0x258)
                            return loader_file_channel;
                        config_change_seen_at = menu_frame_counter;
                        value_13 = 6;
                    } else {
                        value_13 = 5;
                    }
                    current_config_theme_value = value_13;
                    settings_int_2f658c = value_13;
                    model_hash[0] = (uint8 *)(value_1 + 4);
                }
                if ((current_config_theme_value & 0xFFFFFFFB) == 1) {
                    text_14 = "true";
                    append_string_2 = append_string(model_hash[0], "loadOnStart=");
                    if (!is_config_autosave_enabled)
                        text_14 = "false";
                    append_string_3 = append_string(append_string_2, text_14);
                    current_config_theme_value = settings_int_2f658c;
                    model_hash[0] = append_string_3;
                }
                if (current_config_theme_value == 6) {
                    append_string_4 = model_hash[0];
                    loader_file_channel_4 = loader_file_channel_2;
                    for (k = 0; k != 36; k += 4LL) {
                        text_15 = (&settings_pointer_23baf0)[k / 2];
                        value_9 = *(uint32 *)(&settings_pointer_23baf0)[k / 2 + 1];
                        LOW32(ymmword_2F6640.m256_f32[k / 4]) = value_9;
                        append_string_5 = append_string(append_string_4, text_15);
                        text_16 = "=";
                        if (value_9 < 0)
                            text_16 = "=-";
                        append_string_6 = append_string(append_string_5, text_16);
                        value_10 = -value_9;
                        if (value_9 > 0)
                            value_10 = value_9;
                        append_number_2 = append_number(append_string_6, value_10);
                        append_string_4 = append_string(append_number_2, "\n");
                    }
                    current_config_theme_value = settings_int_2f658c;
                    loader_file_channel_2 = loader_file_channel_4;
                    model_hash[0] = append_string_4;
                }
                if (((0x27u >> (current_config_theme_value - 2)) & ((uint32)(current_config_theme_value - 2) < 6)) != 0) {
                    value_11 = 0;
                    value_12 = settings_data_2c73cc[current_config_theme_value - 2];
                } else {
                    value_11 = LOW32(model_hash[0]) - value_1 - 4;
                    value_12 = 7;
                }
                LOW32(loader_file_channel) =
                    send_loader_file_request(&settings_data_2f6598, loader_file_channel_2, value_12, (uint32 *)value_1, 0x4000, value_11);
                if ((uint32)loader_file_channel) {
                    if (current_config_theme_value == 3) {
                        is_config_autosave_enabled = 0;
                        settings_int_2f6660 = -1;
                        config_values_buffer = (Vec256)v256_pcmpeqd(vector_1, vector_1);
                    }
                    LOW8(loader_file_channel) = is_config_autosave_enabled;
                    settings_int_2f658c = 0;
                    config_saved_buffer_choice = current_config_theme_value;
                    config_autosave_saved_value = is_config_autosave_enabled;
                }
            }
        }
    }
    return loader_file_channel;
}

// Saves the 76 byte layout settings to layout.cfg and logs the result.
int64 save_layout_file() {
    int save_file;

    layout_save_due_at = 0;
    save_file = save_file_or_queue(1u, "/data/leonida/config/layout.cfg", 0x9200000860LL, 0x4Cu);
    return write_log_line("layout.cfg save %d", save_file);
}

// ============================================================================
//  Named Settings
// ============================================================================

// Returns the value stored for a key hash, or a default.
int64 lookup_value_by_hash(uint32 *pointer_1, int hash_string_fnv_2, uint32 arg_1) {
    int64 result, value_1, value_2, value_3;

    result = arg_1;
    value_1 = 2047;
    if (*pointer_1 < 0x7FFu)
        value_1 = (uint32)*pointer_1;
    value_2 = 0;
    while (value_1 != value_2) {
        value_3 = value_2 + 1;
        if (pointer_1[2 * value_2++ + 2] == hash_string_fnv_2)
            return (uint32)pointer_1[2 * value_3 + 1];
    }
    return result;
}

// Probably: maps option labels to key names and writes or reads their values.
int64 sync_named_settings(int64 *pointer_1, uint64 arg_1, int64 arg_2) {
    int64 value_1, i, value_7, value_8, m, value_11, value_12, value_14, current_collectibles_item_table, n, ii;
    int page_row_count, value_4, value_5, hash_string_fnv_2, hash_string_fnv_3, hash_string_fnv_4, hash_string_fnv_5, hash_string_fnv_6,
        value_17, value_21, value_22, hash_string_fnv_7, value_23, value_25;
    int hash_string_fnv_8, value_26, value_27, value_28, value_29, value_31, value_32;
    uint32 value_2, value_20, value_24, value_33, value_36;
    bool value_3, value_9, value_13, value_15, value_35;
    uint64 j, value_6, k, value_10, value_19, jj, kk, value_34;
    int value, value_16;
    char value_18, value_30;
    int **pointer_2;
    char *text_1;
    int *current_world_engine_state_mode;
    uint8 *pointer_3;
    int **pointer_4;
    char *text_2;
    uint8 *setting_key_name;
    uint8 *skip_to_nth_string_2;
    int *current_is_model_option_one_enabled;
    char *text;
    int *current_saved_invisibility_switch;
    uint8 *append_string_2;
    uint8 *append_string_3;
    char *text_3;
    uint8 *append_string_4;
    uint8 *append_string_5;
    uint8 *append_string_6;
    uint8 *append_string_7;
    uint8 *append_string_8;
    uint8 *append_number_2;
    uint8 *append_string_9;
    int *current_theme_palette_colors;
    uint8 *append_string_10;
    uint8 *append_string_11;
    uint8 *append_string_12;
    uint8 *append_number_3;
    uint8 *append_string_13;
    char *text_4;
    char buffer_1[56];
    char buffer_2[8];
    char buffer_3[2];
    int *pointer_5;
    char **pointer_6;
    int64 *pointer_7;
    uint32 *pointer_8;

    value_1 = 0;
    pointer_8 = (uint32 *)arg_2;
    value_34 = arg_1;
    pointer_7 = pointer_1;
    value_36 = 0;
LABEL_2:
    if (value_1 != 256) {
        page_row_count = 0;
        if ((uint32)(value_1 - 200) < 5 || *(&pointer_2381d0 + 3 * value_1) != 0)
            page_row_count = get_page_row_count(value_1);
        if (value_1 == 198)
            page_row_count = 7;
        for (i = 0; i != 37; ++i) {
            if (value_1 == settings_data_27e8c0[i])
                page_row_count = 0;
        }
        value_33 = value_1 - 134;
        value_2 = 0;
        value_35 = value_1 != 50 && (value_1 & 0xFE) != 126;
        value_32 = page_row_count & ~(page_row_count >> 31);
        while (1) {
            if (value_2 == value_32) {
                ++value_1;
                goto LABEL_2;
            }
            if ((uint32)get_page_row(value_1, value_2, buffer_3, &text_4)) {
                value_3 = pointer_5 != 0 && value_30 == 0 && (uint8)(buffer_3[0] - 2) <= 2u && (value_35 || buffer_3[0] == 2);
                pointer_2 = settings_pointer_23bb80;
                for (j = 0; j <= 0x2B && value_3; ++j)
                    value_3 = pointer_5 != *pointer_2++;
                if (value_3)
                    break;
            }
        LABEL_141:
            ++value_2;
        }
        if (value_33 <= 3) {
            if (pointer_6 == settings_pointer_239e70) {
                pointer_3 = (uint8 *)&settings_data_22ed21;
                for (k = 0; k != 7; ++k) {
                    if (k <= 3 && value_1 == *pointer_3)
                        text_1 = *(char **)(pointer_3 + 7);
                    pointer_3 += 48;
                }
            }
        LABEL_26:
            value_4 = 119;
            value_5 = 29;
            current_world_engine_state_mode = &world_engine_state_mode;
            goto LABEL_27;
        }
        value_6 = (uint32)(uint8)value_1 - 178;
        if ((uint32)value_6 <= 0x3A) {
            value_7 = 0x600000000000003LL;
            if (_bittest64(&value_7, value_6)) {
                value_27 = 66;
            LABEL_62:
                value_5 = value_27;
                goto LABEL_63;
            }
            value_8 = 144;
            if (_bittest64(&value_8, value_6)) {
            LABEL_47:
                value_27 = 33;
                goto LABEL_62;
            }
        }
        switch ((uint8)value_1) {
        case 0x51u:
            if (pointer_5 == &vehicle_size_percent || pointer_5 == &ped_size_option) {
                value_27 = 37;
                goto LABEL_62;
            }
            if (value_30 == 30) {
                value_9 = value_31 == 2;
                value_4 = 81;
                value_28 = 37;
                goto LABEL_58;
            }
            value_29 = 81;
            break;
        case 0x57u:
            if (pointer_5 == &int_2df830 || pointer_5 == &world_engine_saved_option)
                goto LABEL_60;
            if (value_30 == 45) {
                value_9 = value_31 == 40;
                value_4 = 87;
                value_28 = 29;
            LABEL_58:
                value_5 = value_28;
                if (value_9)
                    goto LABEL_63;
                goto LABEL_28;
            }
            value_29 = 87;
            break;
        case 0x75u:
            value_4 = 117;
            value_5 = 37;
            current_world_engine_state_mode = &int_2ce9e8;
        LABEL_27:
            if (pointer_5 == current_world_engine_state_mode) {
            LABEL_63:
                pointer_4 = (int **)&settings_pointer_23ed70;
                for (m = 0; m != 21; ++m) {
                    if (*pointer_4 == pointer_5) {
                        skip_to_nth_string_2 = skip_to_nth_string("godMode", m);
                        append_string(buffer_1, skip_to_nth_string_2);
                        goto LABEL_86;
                    }
                    ++pointer_4;
                }
                value_10 = 0;
                text_2 = 0;
                while (value_10 <= 0xFF && !text_2) {
                    value_11 = (int64) * (&pointer_2381d0 + 3 * value_10);
                    if (value_11) {
                        value_12 = 0;
                        text_2 = 0;
                        while (value_12 < *((int *)&pointer_2381d0 + 6 * value_10 + 2) && !text_2) {
                            if (*(uint8 *)value_11 == 1 && value_5 == AT(uint8, value_11, 1))
                                text_2 = *(char **)(value_11 + 8);
                            else
                                text_2 = 0;
                            ++value_12;
                            value_11 += 48;
                        }
                    } else {
                        text_2 = 0;
                    }
                    ++value_10;
                }
                if (text_2)
                    setting_key_name = make_setting_key_name(buffer_1, buffer_2, text_2, 1);
                else
                    setting_key_name = append_string(buffer_1, "radio");
                make_setting_key_name(setting_key_name, buffer_2, text_1, 0);
            LABEL_86:
                current_is_model_option_one_enabled = pointer_5;
                if (byte_2ee878 == 1) {
                    value_13 = pointer_5 == &is_model_option_one_enabled || pointer_5 == &is_model_option_two_enabled;
                    if (!pointer_7)
                        goto LABEL_94;
                    if (value_13) {
                        LOW32(value_14) = 0;
                        if (pointer_5 == &is_model_option_one_enabled) {
                            value_15 = is_model_option_one_disabled == 0;
                            current_is_model_option_one_enabled = &is_model_option_one_enabled;
                        } else {
                            value_15 = is_model_option_two_disabled == 0;
                        }
                        LOW8(value_14) = value_15;
                        goto LABEL_118;
                    }
                } else if (!pointer_7) {
                    value_13 = 0;
                LABEL_94:
                    hash_string_fnv_2 = hash_string_fnv(buffer_1);
                    value = lookup_value_by_hash(pointer_8, hash_string_fnv_2, 0x80000000);
                    if (__OFSUB__(-value, 1) && current_is_model_option_one_enabled == &int_2f4808) {
                        hash_string_fnv_3 = hash_string_fnv("bulletsNoSlowMotionCamera");
                        value = lookup_value_by_hash(pointer_8, hash_string_fnv_3, 0x80000000);
                    }
                    if (!__OFSUB__(-value, 1))
                        goto LABEL_109;
                    if (current_is_model_option_one_enabled == &int_2cb424 ||
                        (value = 0x80000000, current_is_model_option_one_enabled == &int_2cb420)) {
                        hash_string_fnv_4 = hash_string_fnv("viewCameraFOV");
                        value = lookup_value_by_hash(pointer_8, hash_string_fnv_4, 0x80000000);
                    }
                    if (__OFSUB__(-value, 1) && current_is_model_option_one_enabled == &int_2cb888) {
                        hash_string_fnv_5 = hash_string_fnv("drivingFlyingTopSpeed");
                        value = lookup_value_by_hash(pointer_8, hash_string_fnv_5, 0x80000000);
                    }
                    if (!__OFSUB__(-value, 1))
                        goto LABEL_109;
                    if (current_is_model_option_one_enabled == &speedometer_position_setting ||
                        current_is_model_option_one_enabled == &speedometer_size_percent) {
                        text = "drivingViceBackground";
                        if (current_is_model_option_one_enabled == &speedometer_position_setting)
                            text = "drivingViceSize";
                        hash_string_fnv_6 = hash_string_fnv(text);
                        value = lookup_value_by_hash(pointer_8, hash_string_fnv_6, 0x80000000);
                        if (!__OFSUB__(-value, 1)) {
                        LABEL_109:
                            ++value_36;
                            if (value_13) {
                                if (current_is_model_option_one_enabled == &is_model_option_one_enabled)
                                    is_model_option_one_disabled = value == 0;
                                else
                                    is_model_option_two_disabled = value == 0;
                            } else {
                                value_16 = 0;
                                if (buffer_3[0] == 2) {
                                    value_17 = 1;
                                } else {
                                    if (buffer_3[0] == 3)
                                        ;
                                }
                                if (value < value_17)
                                    value_17 = value;
                                if (value < value_16)
                                    value_17 = value_16;
                                *current_is_model_option_one_enabled = value_17;
                            }
                        }
                    }
                    goto LABEL_141;
                }
                LOW32(value_14) = *pointer_5;
            LABEL_118:
                if (ghost_mode_stage && (current_is_model_option_one_enabled == &is_player_control_blocked ||
                                         current_is_model_option_one_enabled == &is_invisibility_enabled)) {
                    value_9 = (uint32)value_14 == 0;
                    LOW32(value_14) = 1;
                    if (value_9) {
                        current_saved_invisibility_switch = &saved_invisibility_switch;
                        if (current_is_model_option_one_enabled == &is_player_control_blocked)
                            current_saved_invisibility_switch = &saved_invincibility_switch;
                        value_14 = *current_saved_invisibility_switch != 0;
                    }
                }
                if (*pointer_7 >= value_34)
                    return value_36;
                append_string_2 = append_string((uint8 *)*pointer_7, buffer_1);
                append_string_3 = append_string(append_string_2, "=");
                value_18 = buffer_3[0];
                if ((int)value_14 < 0 && buffer_3[0] != 2) {
                    *append_string_3++ = 45;
                    LOW32(value_14) = -(int)value_14;
                    value_18 = buffer_3[0];
                }
                if (value_18 == 2) {
                    text_3 = "true";
                    if (!(uint32)value_14)
                        text_3 = "false";
                    append_string_4 = append_string(append_string_3, text_3);
                } else {
                    append_string_4 = append_number(append_string_3, value_14);
                }
                append_string_5 = append_string(append_string_4, "\n");
                ++value_36;
                *pointer_7 = (int64)append_string_5;
                goto LABEL_141;
            }
        LABEL_28:
            value_5 = value_4;
            goto LABEL_63;
        case 0xA7u:
        LABEL_60:
            value_27 = 29;
            goto LABEL_62;
        case 0xA5u:
            goto LABEL_47;
        case 0xA6u:
            value_5 = 209;
            goto LABEL_63;
        default:
            value_4 = value_1;
            if ((uint8)value_1 != 119)
                goto LABEL_28;
            goto LABEL_26;
        }
        value_4 = value_29;
        goto LABEL_28;
    }
    current_collectibles_item_table = collectibles_item_table;
    value_19 = 0;
    for (n = collectibles_item_table;; n += 120) {
        if (value_19 > 0x7F || !current_collectibles_item_table) {
            value_24 = value_36;
            current_theme_palette_colors = theme_palette_colors;
            for (ii = 0;; ++ii) {
                if (ii == 11)
                    return value_24;
                append_string_10 = append_string(buffer_1, "ownColor");
                append_number(append_string_10, ii);
                if (pointer_7) {
                    if (*pointer_7 >= value_34)
                        return value_24;
                    value_25 = *current_theme_palette_colors;
                    append_string_11 = append_string((uint8 *)*pointer_7, buffer_1);
                    append_string_12 = append_string(append_string_11, "=");
                    append_number_3 = append_number(append_string_12, value_25);
                    append_string_13 = append_string(append_number_3, "\n");
                    *pointer_7 = (int64)append_string_13;
                } else {
                    hash_string_fnv_8 = hash_string_fnv(buffer_1);
                    value_26 = lookup_value_by_hash(pointer_8, hash_string_fnv_8, 0xFFFFFFFF);
                    if (value_26 < 0)
                        goto LABEL_175;
                    *current_theme_palette_colors = value_26 & 0xFFFFFF;
                }
                ++value_24;
            LABEL_175:
                ++current_theme_palette_colors;
            }
        }
        value_20 = 128 - value_19;
        if ((uint32)(128 - value_19) >= 0x1E)
            value_20 = 30;
        append_string_6 = append_string(buffer_1, "interactiveMapCategories");
        append_number(append_string_6, (uint8)value_19 / 0x1Eu);
        if (pointer_7) {
            if (*pointer_7 >= value_34)
                break;
        }
        value_21 = 0;
        for (jj = 0; pointer_7 && jj < value_20; ++jj) {
            value_22 = (*(uint32 *)(n + 4 * jj) != 0) << jj;
            value_21 |= value_22;
        }
        if (pointer_7) {
            append_string_7 = append_string((uint8 *)*pointer_7, buffer_1);
            append_string_8 = append_string(append_string_7, "=");
            append_number_2 = append_number(append_string_8, value_21);
            append_string_9 = append_string(append_number_2, "\n");
            *pointer_7 = (int64)append_string_9;
        LABEL_159:
            ++value_36;
            goto LABEL_160;
        }
        hash_string_fnv_7 = hash_string_fnv(buffer_1);
        value_23 = lookup_value_by_hash(pointer_8, hash_string_fnv_7, 0xFFFFFFFF);
        if (value_23 >= 0) {
            for (kk = 0; kk < value_20; ++kk)
                *(uint32 *)(n + 4 * kk) = ((uint32)value_23 >> kk) & 1;
            goto LABEL_159;
        }
    LABEL_160:
        value_19 += 30LL;
    }
    return value_36;
}

// Fills a row of the settings and theme pages.
int64 build_settings_row(int64 arg_1, uint32 arg_2, int64 arg_3, int64 text) {
    uint64 value_1, value_4;
    int value_2, group_item_id, group_item_id_2, value_11, value_12, current_theme_save_state, value_13;
    int64 value_3, value_5, value_6, value_8, value_9, value_10, old_loader_block;
    uint32 value_7, shifted_accent_color, shifted_accent_color_2, shifted_accent_color_3;
    int theme_tab_index;
    const char *text_2;
    int *current_is_config_autosave_enabled;
    const char *current_config_status_text;
    char *text_3;
    const char *skip_to_nth_string_2;
    const char *text_4;
    uint8 *skip_to_nth_string_3;
    const char *text_5;
    char *text_6;
    char *theme_traits;
    char *format_hex_color_2;
    uint8 *append_string_2;
    uint8 *append_string_3;
    char *format_hex_color_3;
    char *text_1;
    int *current_theme_flag_edit_value;
    char **pointer_1;
    uint8 buffer_1[52];

    if (!((uint32)arg_1 ^ 0x35 | arg_2 ^ 4)) {
        *(uint16 *)arg_3 = -29439;
        AT(uint32, arg_3, 36) = 1795287611;
        text_2 = "Header & footer";
    LABEL_3:
        AT(uint64, arg_3, 8) = text_2;
        return 1;
    }
    if (!(arg_2 ^ 5 | (uint32)arg_1 ^ 0x35)) {
        *(uint8 *)arg_3 = 3;
        AT(uint64, arg_3, 8) = "Menu hue";
        AT(uint32, arg_3, 36) = -2062694130;
        AT(uint64, arg_3, 16) = &theme_accent_setting;
        AT(uint32, arg_3, 28) = 360;
        AT(uint32, arg_3, 32) = 4 * ((uint32)settings_counter_value >= 0xA2C25) + 1;
        return 1;
    }
    value_1 = arg_2 - 2;
    value_2 = arg_1;
    if (arg_2 < 6)
        value_1 = arg_2;
    if ((uint32)arg_1 != 53)
        value_1 = arg_2;
    if ((uint32)arg_1 != 224 && (uint32)arg_1 != 52) {
    LABEL_16:
        if (value_2 == 52 && (uint32)value_1 == 14) {
            AT(uint8, arg_3, 2) = 63;
            AT(uint64, arg_3, 8) = "Disable all mods";
            AT(uint32, arg_3, 36) = -333410127;
            return 1;
        }
        if (value_2 == 52 && (uint32)value_1 == 17) {
            *(uint16 *)arg_3 = -27647;
            AT(uint32, arg_3, 4) = 0;
            AT(uint64, arg_3, 8) = "Enabled mods";
            AT(uint32, arg_3, 36) = -1968646633;
            return 1;
        }
        if (value_2 == 52 && (uint32)value_1 == 16) {
            *(uint16 *)arg_3 = -22271;
            AT(uint32, arg_3, 4) = 0;
            AT(uint64, arg_3, 8) = "Navigation";
            AT(uint32, arg_3, 36) = 2080573969;
            return 1;
        }
        if (value_2 == 52 && (uint32)value_1 == 3) {
            text_2 = "Save settings now";
            AT(uint8, arg_3, 2) = 49;
            goto LABEL_3;
        }
        if (value_2 == 52 && (uint32)(value_1 - 4) <= 4) {
            if ((uint32)value_1 != 8) {
                if ((uint32)value_1 != 4) {
                    value_8 = (uint32)(value_1 - 5);
                    AT(uint8, arg_3, 2) = 47;
                    AT(uint32, arg_3, 4) = (uint8)aSaveSettings[value_8] << 8;
                    text_2 = skip_to_nth_string("Save settings", value_8);
                    goto LABEL_3;
                }
                *(uint8 *)arg_3 = 2;
                AT(uint64, arg_3, 8) = "Load on start";
                current_is_config_autosave_enabled = &is_config_autosave_enabled;
            LABEL_40:
                AT(uint64, arg_3, 16) = current_is_config_autosave_enabled;
                return 1;
            }
            *(uint8 *)arg_3 = 5;
            AT(uint64, arg_3, 8) = "Saved settings";
            current_config_status_text = (const char *)&config_status_text;
        LABEL_45:
            AT(uint64, arg_3, 40) = current_config_status_text;
            return 1;
        }
        if (value_2 == 52 && (uint32)value_1 == 9) {
            *(uint8 *)arg_3 = 2;
            AT(uint64, arg_3, 8) = "Language file";
            current_is_config_autosave_enabled = &menu_language_choice;
            goto LABEL_40;
        }
        if (value_2 == 52 && (uint32)value_1 == 10) {
            *(uint8 *)arg_3 = 5;
            AT(uint64, arg_3, 8) = "Language";
            current_config_status_text = (const char *)&language_status_text;
            goto LABEL_45;
        }
        if (value_2 == 52 && (uint32)value_1 >= 0xC) {
            *(uint8 *)arg_3 = 4;
            if ((uint32)value_1 == 12) {
                AT(uint64, arg_3, 8) = "Open menu: left button";
                AT(uint64, arg_3, 16) = &menu_open_first_button;
                AT(uint64, arg_3, 40) = &pointer_224670;
                AT(uint32, arg_3, 28) = 6;
            } else {
                AT(uint64, arg_3, 8) = "Open menu: right button";
                AT(uint64, arg_3, 16) = &menu_open_second_button;
                AT(uint64, arg_3, 40) = &pointer_224640;
                AT(uint32, arg_3, 28) = 4;
            }
            return 1;
        }
        if (value_2 == 52 || value_2 == 53 && (uint32)value_1 <= 3) {
            value_9 = (uint32)(value_1 + 3);
            *(uint8 *)arg_3 = 1;
            text_3 = "Theme";
            if (value_2 == 52)
                value_9 = (uint32)value_1;
            AT(uint8, arg_3, 1) = settings_data_282164[value_9];
            AT(uint32, arg_3, 36) = settings_data_282170[value_9];
        LABEL_57:
            skip_to_nth_string_2 = skip_to_nth_string(text_3, value_9);
        LABEL_58:
            AT(uint64, arg_3, 8) = skip_to_nth_string_2;
            goto LABEL_59;
        }
        if (value_2 == 193) {
            theme_tab_index = get_theme_tab_index();
            if (theme_tab_index < 0) {
                if ((uint32)value_1 <= 6) {
                    *(uint16 *)arg_3 = -16127;
                    AT(uint32, arg_3, 4) = value_1;
                    AT(uint32, arg_3, 36) = settings_data_2821c0[(uint32)value_1];
                    text_2 = ((char **)&pointer_23d950)[(uint32)value_1];
                    goto LABEL_3;
                }
            } else {
                group_item_id = get_group_item_id(theme_tab_index, (uint32)value_1, (uint32)menu_sub_tab_index);
                if (group_item_id >= 0) {
                    group_item_id_2 = group_item_id;
                    AT(uint32, arg_3, 4) = group_item_id | 0xA00;
                    AT(uint64, arg_3, 8) = skip_to_nth_string("Leonida (default)", group_item_id);
                    if (group_item_id_2 == 32 && !is_theme_editing_ready) {
                        text_4 = "Open Photo Studio once";
                    } else {
                        if (group_item_id_2 != (uint32)get_selected_theme_id())
                            goto LABEL_59;
                        text_4 = "Active";
                    }
                    goto LABEL_103;
                }
            }
            return 0;
        }
        if (value_2 != 53) {
            value_7 = 0;
            switch (value_2) {
            case '6':
            case '9':
                skip_to_nth_string_3 = skip_to_nth_string("Header", value_1);
                value_10 = 0x100400841LL;
                AT(uint64, arg_3, 8) = skip_to_nth_string_3;
                if (_bittest64(&value_10, value_1)) {
                    *(uint8 *)arg_3 = 6;
                    return 1;
                }
                text_1 = (char *)&data_27f5d0[3 * (uint32)value_1];
                if (value_2 == 54) {
                    *(uint16 *)arg_3 = 14081;
                    AT(uint32, arg_3, 36) = -2062694130;
                    shifted_accent_color_3 = get_shifted_accent_color((uint8)*text_1);
                    format_hex_color((uint8 *)text, shifted_accent_color_3);
                    AT(uint64, arg_3, 40) = text;
                    goto LABEL_59;
                }
                if (get_theme_traits() != text_1) {
                    AT(uint32, arg_3, 4) = value_1 | 0x300;
                    goto LABEL_59;
                }
                current_config_status_text = "editing";
                *(uint8 *)arg_3 = 5;
                goto LABEL_45;
            case '7':
                theme_traits = get_theme_traits();
                if ((uint32)value_1 >= (uint32)build_theme_page_layout(buffer_1))
                    return value_7;
                value_12 = (uint8)buffer_1[(uint32)value_1];
                AT(uint64, arg_3, 8) = skip_to_nth_string("Preview", value_12);
                if (value_12 == 6 || value_12 == 1) {
                    current_theme_flag_edit_value = &theme_flag_edit_value;
                    pointer_1 = settings_pointer_23e030;
                    *(uint8 *)arg_3 = 4;
                    AT(uint32, arg_3, 28) = 1;
                    if ((uint8)value_12 == 1) {
                        current_theme_flag_edit_value = &theme_color_edit_value;
                        pointer_1 = (char **)&pointer_23e020;
                    }
                    AT(uint64, arg_3, 16) = current_theme_flag_edit_value;
                    AT(uint64, arg_3, 40) = pointer_1;
                } else if (value_12) {
                    if ((uint8)value_12 > 5u) {
                        if ((value_12 & 0xFE) == 8) {
                            *(uint8 *)arg_3 = 1;
                            AT(uint8, arg_3, 1) = ((uint8)value_12 == 8) ^ 0x39;
                            AT(uint32, arg_3, 36) = -2062694130;
                        } else {
                            AT(uint32, arg_3, 4) = (((uint8)value_12 != 7) | 4) << 8;
                        }
                    } else {
                        *(uint8 *)arg_3 = 3;
                        value_13 = 255;
                        if ((uint8)value_12 == 5)
                            value_13 = 100;
                        AT(uint32, arg_3, 28) = value_13;
                        AT(uint32, arg_3, 32) = 4 * ((uint32)settings_counter_value >= 0xA2C25) + 1;
                        if ((uint8)(value_12 - 2) <= 2u) {
                            AT(uint64, arg_3, 16) = *((uint64 *)&settings_pointer_23fbc0 + (uint8)(value_12 - 2));
                            goto LABEL_59;
                        }
                        AT(uint64, arg_3, 16) = &color_edit_alpha;
                        if ((theme_traits[1] & 8) != 0 && (*theme_traits || !(uint32)theme_shows_header_option())) {
                            skip_to_nth_string_2 = "Opacity % (both)";
                            goto LABEL_58;
                        }
                    }
                } else {
                    shifted_accent_color = get_shifted_accent_color((uint8)*theme_traits);
                    format_hex_color_2 = format_hex_color_1b9a5a(shifted_accent_color);
                    append_string_2 = append_string(settings_data_2f6d50, format_hex_color_2);
                    if ((theme_traits[1] & 1) != 0) {
                        append_string_3 = append_string(append_string_2, "  >  ");
                        shifted_accent_color_2 = get_shifted_accent_color((uint32)(uint8)*theme_traits + 1);
                        format_hex_color_3 = format_hex_color_1b9a5a(shifted_accent_color_2);
                        append_string(append_string_3, format_hex_color_3);
                    }
                    *(uint8 *)arg_3 = 5;
                    AT(uint64, arg_3, 40) = settings_data_2f6d50;
                }
                break;
            case '8':
                text_3 = "White";
                value_11 = value_1 | 0x200;
                goto LABEL_95;
            case ':':
                *(uint16 *)arg_3 = 513;
                AT(uint32, arg_3, 36) = -669610328;
                text_3 = "Title font";
                AT(uint64, arg_3, 16) = &PUT_DOWN(get_theme_settings_block())[(uint32)value_1 + 2];
                goto LABEL_97;
            case ';':
                text_3 = "Leonida (default)";
                value_11 = value_1 | 0x100;
            LABEL_95:
                AT(uint32, arg_3, 4) = value_11;
            LABEL_97:
                LOW32(value_9) = value_1;
                goto LABEL_57;
            default:
                return value_7;
            }
            goto LABEL_59;
        }
        if ((uint32)value_1 == 5) {
            AT(uint32, arg_3, 4) = 1536;
            text_5 = "Press again: reset colors + fonts";
            if (!int_2f6d44)
                text_5 = "Reset theme";
            AT(uint64, arg_3, 8) = text_5;
            goto LABEL_59;
        }
        if ((uint32)value_1 == 4) {
            *(uint8 *)arg_3 = 6;
            text_2 = "Manage";
            goto LABEL_3;
        }
        *(uint8 *)arg_3 = 5;
        AT(uint64, arg_3, 8) = "Theme file";
        if (theme_apply_due_at) {
            text_6 = "saving...";
        } else {
            old_loader_block = get_old_loader_block();
            if (!old_loader_block || (uint32)(menu_frame_counter - AT(uint32, old_loader_block, 4)) < 0x12C) {
                current_theme_save_state = 0;
                if ((uint32)theme_save_state <= 8)
                    current_theme_save_state = theme_save_state;
                text_4 = skip_to_nth_string("-", current_theme_save_state);
                goto LABEL_103;
            }
            text_6 = "helper not running";
        }
        text_4 = translate_text(text_6);
    LABEL_103:
        AT(uint64, arg_3, 40) = text_4;
    LABEL_59:
        value_7 = 1;
        if (!*(uint8 *)arg_3)
            AT(uint8, arg_3, 2) = 47;
        return value_7;
    }
    value_3 = 13;
    if ((uint32)arg_1 != 224)
        value_3 = 0;
    value_4 = (uint32)value_1 + value_3;
    value_5 = 2054975;
    value_1 = settings_data_2820d0[value_4];
    if (_bittest64(&value_5, value_4)) {
        value_2 = 52;
        goto LABEL_16;
    }
    value_6 = 1LL << value_4;
    *(uint8 *)arg_3 = 5 * (((1LL << value_4) & 0x40) == 0) + 1;
    AT(uint64, arg_3, 8) = skip_to_nth_string("Open menu", value_1 & 0x3F);
    value_7 = 1;
    if ((value_6 & 0x40) != 0) {
        AT(uint8, arg_3, 1) = -32;
        AT(uint32, arg_3, 36) = -2034218975;
    }
    return value_7;
}

// Turns a label into a camelCase key, skipping brackets.
uint8 *make_setting_key_name(uint8 *pointer_1, uint64 arg_1, char *text_1, int arg_2) {
    int value_1, value_2, value_5;
    char value_3;
    bool value_4, value_6;
    uint8 *result;

    result = pointer_1;
    value_1 = 0;
    value_2 = 1;
    while (1) {
        value_3 = *text_1;
        if (!*text_1 || (uint64)result >= arg_1)
            break;
        value_4 = 1;
        if ((uint8)(value_3 - 97) >= 0x1Au && (uint8)(value_3 - 65) >= 0x1Au)
            value_4 = (uint8)(value_3 - 48) < 0xAu;
        value_5 = -(value_3 == 41 && value_1 != 0);
        if (value_3 == 40)
            value_5 = 1;
        value_6 = value_5 + value_1 == 0;
        value_1 += value_5;
        if (!value_6 || !value_4)
            goto LABEL_16;
        if (value_2) {
            if (value_3 == 77 && text_1[1] == 101 && text_1[2] == 110 && text_1[3] == 117 && (text_1[4] & 0xDF) == 0) {
                text_1 += 3;
            LABEL_16:
                value_2 = 1;
                goto LABEL_21;
            }
            if (!arg_2) {
                if ((uint8)(value_3 - 97) > 0x19u)
                    goto LABEL_20;
            LABEL_19:
                value_3 ^= 0x20u;
                goto LABEL_20;
            }
            if ((uint8)(value_3 - 65) < 0x1Au)
                goto LABEL_19;
        }
    LABEL_20:
        *result++ = value_3;
        arg_2 = 0;
        value_2 = 0;
    LABEL_21:
        ++text_1;
    }
    *result = 0;
    return result;
}

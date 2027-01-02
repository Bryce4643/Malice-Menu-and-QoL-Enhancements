// ============================================================================
//  Plugins
//  Third-party mod pages and the Lua HUD layer.
//
//  In this file:
//    Plugin Pages                                 7
//    Lua Layer                                    3
// ============================================================================

#include "functions.h"

// ============================================================================
//  Plugin Pages
// ============================================================================

// Builds the page of third-party ASI and DLL mods and handles their switches.
void draw_thirdparty_mods_page() {
    uint32 value_1, poll_loader_file_reply_2, value_2, value_4, value_8, value_28;
    int64 current_thirdparty_mods_data, loader_file_channel, active_text_view, current_thirdparty_mods_data_2, value_3, text_3, value_5,
        value_6, value_7, value_10, value_11, i, current_thirdparty_mods_data_4, value_20;
    int64 loader_file_channel_2, loader_file_channel_3, current_thirdparty_mods_data_5, active_text_view_3, value_24, value_25, value_26,
        value_27, current_thirdparty_mods_data_6;
    uint64 j, value_15, value_16, value_17, value_23;
    double amount_1, amount_2, amount_3;
    int value_9;
    int value_12, scale_to_pixel_int_2, value_13, value_14, value_18, value_19, value_21, model_hash;
    Vec128 vector_1;
    bool value_22;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    uint8 *text;
    uint8 *text_2;
    uint64 *active_text_view_2;
    char *current_thirdparty_mods_data_3;
    uint64 *pointer_1;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    int *pointer_2;
    uint32 buffer_1[34];
    uint64 *pointer_3;
    uint64 *active_text_view_4;

    current_thirdparty_mods_data = thirdparty_mods_data;
    if (plugins_int_2ff7b0) {
        loader_file_channel = get_loader_file_channel();
        if (loader_file_channel) {
            poll_loader_file_reply_2 = poll_loader_file_reply(&plugins_data_2ff7a8, loader_file_channel, &model_hash, &value_28);
            if (!poll_loader_file_reply_2)
                return;
            plugins_int_2ff7b0 = 0;
            if (poll_loader_file_reply_2 == -1) {
                if (mods_page_selected_control > 33LL)
                    is_mods_page_refresh_needed = 1;
                else
                    *(uint8 *)(current_thirdparty_mods_data + 4LL * mods_page_selected_control + 55324) ^= 1u;
                return;
            }
            value_1 = value_28;
            value_2 = poll_loader_file_reply_2 >> 31;
        } else {
            plugins_int_2ff7b0 = 0;
            LOW8(value_2) = 1;
        }
        plugins_long_2ff7c0 = get_monotonic_time_us();
        if (((uint8)value_2 | (value_1 - 9857 < 0xFFFFD9FF)) == 1) {
            if (mods_page_selected_control <= 33) {
                text = translate_text("helper not answering");
                show_refusal_message(text);
            }
            reset_text_view((uint8)value_2 + 1);
        } else {
            if (model_hash) {
                text_2 = translate_text("file error");
                show_refusal_message(text_2);
            }
            text_view_page = 0;
            active_text_view = get_active_text_view();
            current_thirdparty_mods_data_2 = thirdparty_mods_data;
            active_text_view_2 = (uint64 *)active_text_view;
            current_thirdparty_mods_data_3 = (char *)thirdparty_mods_data;
            value_3 = 22664 * (AT(uint32, thirdparty_mods_data, 55184) ^ 1LL);
            text_3 = thirdparty_mods_data + value_3 + 9856;
            memset((void *)text_3, 0, 0x5888u);
            memcpy((uint128 *)text_3, current_thirdparty_mods_data_3, value_1);
            value_4 = AT(uint32, text_3, 20);
            value_5 = (uint16)(value_1 - 128) / 0x130u;
            if (value_4 < (uint32)value_5)
                value_5 = value_4;
            value_24 = value_5;
            AT(uint32, text_3, 20) = value_5;
            current_thirdparty_mods_data_6 = current_thirdparty_mods_data_2;
            value_27 = value_3;
            value_26 = current_thirdparty_mods_data_2 + value_3 + 9984;
            active_text_view_4 = active_text_view_2;
            pointer_3 = active_text_view_2 + 16;
            amount_1 = 0.0;
            value_25 = text_3;
            while (*(uint64 *)&amount_1 != value_24) {
                value_6 = value_26;
                value_7 = 304LL * *(uint64 *)&amount_1;
                amount_3 = amount_1;
                pointer_1 = pointer_3;
                *(uint8 *)(value_26 + value_7 + 295) = 0;
                *(uint8 *)(value_6 + value_7 + 95) = 0;
                value_8 = *(uint32 *)(value_6 + 304LL * *(uint64 *)&amount_1 + 296);
                if (value_8 >= 6)
                    value_8 = 0;
                *(uint32 *)(value_6 + value_7 + 296) = value_8;
                value_9 = *(uint32 *)(value_6 + value_7 + 300) != 0;
                value_10 = 0;
                *(uint32 *)(value_6 + value_7 + 300) = value_9;
                buffer_1[*(uint64 *)&amount_1] = value_9;
                value_11 = *((uint32 *)active_text_view_4 + 5);
                while (value_11 != value_10) {
                    if (!(uint32)memcmp((uint64 *)(value_6 + 304LL * *(uint64 *)&amount_1), pointer_1, 0x60u)) {
                        value_12 = *(uint32 *)(current_thirdparty_mods_data_6 + 4 * value_10 + 55188);
                        if (value_12 != *(uint32 *)(current_thirdparty_mods_data_6 + 4 * value_10 + 55324))
                            buffer_1[*(uint64 *)&amount_3] = value_12;
                        break;
                    }
                    ++value_10;
                    pointer_1 += 38;
                }
                text_3 = value_25;
                *(uint64 *)&amount_1 = *(uint64 *)&amount_3 + 1LL;
            }
            amount_3 = *(double *)&menu_side_padding * -2.0 + *(double *)&screen_stage_height;
            scale_to_pixel_int_2 = scale_to_pixel_int(*(double *)&menu_border_thickness);
            amount_2 = amount_3 / ((double)scale_to_pixel_int_2 * 0.547);
            value_13 = (int)min_double(40.0, amount_2);
            value_14 = 20;
            if (amount_2 >= 20.0)
                value_14 = value_13;
            text_view_line_width = value_14;
            push_text_line_offset(text_3, 32);
            if (AT(uint32, text_3, 20))
                push_text_line_offset(text_3, 33);
            value_15 = 0;
            for (i = value_27 + current_thirdparty_mods_data_6 + 10080;; i += 304) {
                value_16 = AT(uint32, text_3, 20);
                if (value_15 >= value_16)
                    break;
                push_text_line_offset(text_3, value_15);
                if (AT(uint32, i, 200) == 4) {
                    text_4 = translate_text("It closed the game and was switched off by itself. Switch it on to try it again.");
                    wrap_text_into_view(text_3, "      ", text_4);
                }
                wrap_text_into_view(text_3, "      ", (char *)i);
                ++value_15;
            }
            if (AT(uint32, text_3, 24)) {
                push_text_line_offset(text_3, 34);
                LOW32(value_16) = AT(uint32, text_3, 20);
            }
            current_thirdparty_mods_data_4 = current_thirdparty_mods_data_6;
            if (!(uint32)value_16) {
                text_5 = translate_text("No mods yet. Copy one into a folder below and start the game again.");
                wrap_text_into_view(text_3, data_265828, text_5);
            }
            if (AT(uint32, text_3, 4))
                push_text_line_offset(text_3, 35);
            push_text_line_offset(text_3, 36);
            if (AT(uint32, text_3, 8)) {
                text_6 = translate_text("It ends when you close the game.");
                wrap_text_into_view(text_3, "      ", text_6);
            }
            push_text_line_offset(text_3, 37);
            text_7 = translate_text("Copy its .asi or .dll file, and the folder with the same name, to:");
            wrap_text_into_view(text_3, data_265828, text_7);
            wrap_text_into_view(text_3, data_265828, "/data/leonida/mods/thirdparty/asi");
            wrap_text_into_view(text_3, data_265828, "/data/leonida/mods/thirdparty/dll");
            text_8 = translate_text("Changes need a restart of the game");
            wrap_text_into_view(text_3, data_265828, text_8);
            if ((uint32)memcmp((uint64 *)text_3, active_text_view_4, 0x5888u)) {
                AT(uint32, thirdparty_mods_data, 55184) ^= 1u;
                ++game_native_call_count;
            }
            value_17 = 0;
            pointer_2 = (int *)(value_27 + current_thirdparty_mods_data_4 + 10284);
            while (value_17 != 32) {
                value_18 = 0;
                value_19 = 0;
                if (value_17 < AT(uint32, text_3, 20))
                    value_19 = buffer_1[value_17];
                *(uint32 *)(current_thirdparty_mods_data_4 + 4 * value_17 + 55188) = value_19;
                if (value_17 < AT(uint32, text_3, 20))
                    value_18 = *pointer_2;
                *(uint32 *)(current_thirdparty_mods_data_4 + 4 * value_17++ + 55324) = value_18;
                pointer_2 += 76;
            }
            vector_1.m128i_i32[0] = 1;
            vector_1.m128i_i32[1] = 1;
            vector_1.m128i_i32[2] = 1;
            vector_1.m128i_i32[3] = 1;
            value_20 = 0;
            value_23 = v_pandn(v_pcmpeqd((Vec128)AT(uint64, text_3, 12), (Vec128)0), vector_1).m128i_u64[0];
            while (value_20 != 2) {
                value_21 = *((uint32 *)&value_23 + value_20);
                if (*(uint32 *)(current_thirdparty_mods_data_4 + 4 * value_20 + 55316) ==
                    *(uint32 *)(current_thirdparty_mods_data_4 + 4 * value_20 + 55452))
                    *(uint32 *)(current_thirdparty_mods_data_4 + 4 * value_20 + 55316) = value_21;
                *(uint32 *)(current_thirdparty_mods_data_4 + 4 * value_20++ + 55452) = value_21;
            }
        }
    } else {
        for (j = 0; j != 34; ++j) {
            if (*(uint32 *)(thirdparty_mods_data + 4 * j + 55188) != *(uint32 *)(thirdparty_mods_data + 4 * j + 55324)) {
                value_22 = j < 0x22;
                goto LABEL_67;
            }
        }
        if (!is_menu_open)
            return;
        if (menu_page_number != 210)
            return;
        LOW32(j) = 34;
        if (!is_mods_page_refresh_needed && (text_view_page || get_monotonic_time_us() - plugins_long_2ff7c0 < 0x1E8480))
            return;
        value_22 = 0;
    LABEL_67:
        loader_file_channel_2 = get_loader_file_channel();
        if (loader_file_channel_2) {
            loader_file_channel_3 = loader_file_channel_2;
            LOW32(loader_file_channel_2) = 0;
            *(uint64 *)&amount_3 = (uint32)j;
            if (value_22)
                loader_file_channel_2 = *(uint32 *)(current_thirdparty_mods_data + 4LL * *(uint64 *)&amount_3 + 55188) != 0;
            current_thirdparty_mods_data_5 = thirdparty_mods_data;
            AT(uint32, thirdparty_mods_data, 28) = loader_file_channel_2;
            AT(uint128, current_thirdparty_mods_data_5, 32) = 0u;
            AT(uint128, current_thirdparty_mods_data_5, 48) = 0u;
            AT(uint128, current_thirdparty_mods_data_5, 64) = 0u;
            AT(uint128, current_thirdparty_mods_data_5, 80) = 0u;
            AT(uint128, current_thirdparty_mods_data_5, 96) = 0u;
            AT(uint128, current_thirdparty_mods_data_5, 112) = 0u;
            if ((uint32)j <= 0x1F) {
                active_text_view_3 = get_active_text_view();
                wide_1 = *(uint128 *)(active_text_view_3 + 304LL * *(uint64 *)&amount_3 + 144);
                wide_3 = *(uint128 *)(active_text_view_3 + 304LL * *(uint64 *)&amount_3 + 176);
                wide_2 = *(uint128 *)(active_text_view_3 + 304LL * *(uint64 *)&amount_3 + 160);
                wide_5 = *(uint128 *)(active_text_view_3 + 304LL * *(uint64 *)&amount_3 + 208);
                wide_4 = *(uint128 *)(active_text_view_3 + 304LL * *(uint64 *)&amount_3 + 192);
                AT(uint128, current_thirdparty_mods_data_5, 32) = *(uint128 *)(active_text_view_3 + 304LL * *(uint64 *)&amount_3 + 128);
                AT(uint128, current_thirdparty_mods_data_5, 48) = wide_1;
                AT(uint128, current_thirdparty_mods_data_5, 64) = wide_2;
                AT(uint128, current_thirdparty_mods_data_5, 80) = wide_3;
                AT(uint128, current_thirdparty_mods_data_5, 96) = wide_4;
                AT(uint128, current_thirdparty_mods_data_5, 112) = wide_5;
            }
            if ((uint32)send_loader_file_request(&plugins_data_2ff7a8, loader_file_channel_3, value_22 + (uint32)((uint32)j == 33) + 31,
                                                 (uint32 *)current_thirdparty_mods_data_5, 9856, 0)) {
                is_mods_page_refresh_needed = 0;
                mods_page_selected_control = j;
                if (value_22)
                    *(uint32 *)(current_thirdparty_mods_data + 4LL * *(uint64 *)&amount_3 + 55324) =
                        AT(uint32, current_thirdparty_mods_data_5, 28);
            }
        } else {
            is_mods_page_refresh_needed = 0;
            if (text_view_page != 1)
                reset_text_view(1);
        }
    }
}

// Counts the rows of the two plugin pages.
int64 count_plugin_page_rows(int64 arg_1) {
    int64 active_plugin_record, result, selected_plugin_control, selected_plugin_control_2, value_5;
    int value_1, value_2, value_3, value_4, split_text, split_text_2, i;
    uint32 *active_plugin_record_2;

    active_plugin_record = get_active_plugin_record();
    active_plugin_record_2 = (uint32 *)active_plugin_record;
    if ((uint32)arg_1 == 164) {
        selected_plugin_control = get_selected_plugin_control(active_plugin_record);
        if (selected_plugin_control) {
            selected_plugin_control_2 = selected_plugin_control;
            if (AT(uint32, selected_plugin_control, 144) == 4) {
                return build_plugin_permission_row(active_plugin_record_2, selected_plugin_control, -1, 0, 0);
            } else {
                value_4 = active_plugin_record_2[67];
                split_text = split_text_into_lines((uint8 *)selected_plugin_control, 0, 0);
                value_5 = 232;
                split_text_2 = split_text_into_lines((uint8 *)(selected_plugin_control_2 + 64), 0, 0) +
                               _bittest(&value_4, (selected_plugin_control_2 - (int64)active_plugin_record_2 - 844) / 360) + split_text + 3;
                while (value_5 != 360) {
                    split_text_2 += split_text_into_lines((uint8 *)(selected_plugin_control_2 + value_5), 0, 0);
                    value_5 += 64;
                }
                for (i = AT(uint32, selected_plugin_control_2, 148); i; i &= i - 1)
                    ++split_text_2;
                return split_text_2 + (uint32)get_plugin_control_flags(active_plugin_record_2, selected_plugin_control_2);
            }
        } else {
            return 1;
        }
    } else {
        result = 0;
        if ((uint32)arg_1 == 163) {
            value_1 = active_plugin_record_2[183];
            value_2 = 3;
            if (value_1)
                value_2 = value_1 + 2;
            value_3 = value_2 - ((active_plugin_record_2[185] == 0) - 1);
            return value_3 + 2 * (uint32)has_plugin_choices(active_plugin_record_2);
        }
    }
    return result;
}

// Returns the currently published plugin record.
int64 get_active_plugin_record(void) {
    return 41012LL * AT(uint32, plugin_shared_data, 123112) + plugin_shared_data + 41012;
}

// Checks a plugin record has between 1 and 16 choices.
int64 has_plugin_choices(uint32 *pointer_1) {
    int64 result;
    uint32 value_1;

    result = 0;
    if (*pointer_1 == 827675468) {
        value_1 = pointer_1[184];
        if (value_1)
            return value_1 < 0x11;
    }
    return result;
}

// Returns the selected control of a plugin if indices are valid.
int64 get_selected_plugin_control(int64 active_plugin_record) {
    int64 value_1;

    value_1 = AT(uint32, plugin_shared_data, 123124);
    if ((uint32)value_1 < AT(uint32, active_plugin_record, 732) &&
        *(uint32 *)((char *)0x1E0F8LL + plugin_shared_data) == AT(uint32, active_plugin_record, 728))
        return active_plugin_record + 360 * value_1 + 844;
    else
        return 0;
}

// Fills one row of the plugin permission prompt.
int64 build_plugin_permission_row(int64 arg_1, int64 selected_plugin_control, int arg_2, int64 arg_3, int64 text) {
    int value_1, split_text;
    int64 i;

    if (arg_3 == 0 || arg_2 != 0) {
        if (arg_3 == 0 || arg_2 != 1)
            goto LABEL_6;
        AT(uint64, arg_3, 8) = "Requested permissions";
        value_1 = -1960014161;
    } else {
        *(uint8 *)arg_3 = 0;
        AT(uint64, arg_3, 8) = "Cancel";
        AT(uint8, arg_3, 2) = 86;
        AT(uint32, arg_3, 4) = 3;
        value_1 = -921464653;
    }
    AT(uint32, arg_3, 36) = value_1;
LABEL_6:
    split_text = split_text_into_lines((uint8 *)selected_plugin_control, arg_2 - 2, text) + 2;
    if (arg_3 != 0 && arg_2 >= 2 && arg_2 < split_text)
        AT(uint64, arg_3, 8) = text;
    for (i = 8; i != 392; i += 16) {
        if ((*(uint32 *)((uint8 *)&plugins_data_23bce0 + i - 8) &
             *(uint32 *)(arg_1 + 4LL * (uint32)((selected_plugin_control - arg_1 - 844) / 360) + 400)) != 0) {
            if (arg_3 != 0 && arg_2 == split_text)
                AT(uint64, arg_3, 8) = *(uint64 *)((char *)&plugins_data_23bce0 + i);
            ++split_text;
        }
    }
    if (arg_3 != 0 && arg_2 == split_text) {
        *(uint8 *)arg_3 = 0;
        AT(uint64, arg_3, 8) = "Allow and start";
        AT(uint8, arg_3, 2) = 86;
        AT(uint32, arg_3, 4) = 8;
        AT(uint32, arg_3, 36) = -1968646633;
    }
    return (uint32)(split_text + 1);
}

// Returns an extra flag value for certain plugin control types.
int64 get_plugin_control_flags(uint32 *pointer_1, int64 arg_1) {
    int value_1;
    int64 result;

    value_1 = AT(uint32, arg_1, 144);
    result = 0;
    if (value_1 == 3) {
        if (*pointer_1 == 827675468)
            return *(uint16 *)((char *)pointer_1 + (arg_1 - (int64)pointer_1 - 844) / 45 + 10) != 0;
    } else if (value_1 == 1) {
        return 4 * (uint32)has_plugin_choices(pointer_1);
    }
    return result;
}

// ============================================================================
//  Lua Layer
// ============================================================================

// Finds, creates or removes the lnLua4uHUD sprite for plugin drawings.
int64 setup_lua_hud_layer(int64 row_alpha, int64 arg_1, int64 arg_2) {
    int value_1;
    uint32 value_2;
    Vec256 vector_1;
    int64 value_3;
    const char *text;

    value_1 = arg_2;
    vector_1 = block_2450c0;
    value_3 = 0;
    text = "lnLua4uHUD";
    clear_flash_value(&lua_hud_layer_value);
    if ((uint8)game_21516D0(row_alpha, (*(uint64 *)0x9200001038), &lua_hud_layer_value, "getChildByName", &vector_1, 1) &&
        is_flash_object_valid(&lua_hud_layer_value) && (plugins_int_311fa0 & 0x3F) == 0xA) {
        if (value_1 != 0 && (uint32)arg_1 == 0)
            return 1;
        value_2 = 0;
        set_flash_property(row_alpha, &lua_hud_layer_value, "visible", 2u, 0);
        if (!(uint32)invoke_flash_method(row_alpha, 0x9200001018LL, "removeChild", &lua_hud_layer_value, 1u))
            return value_2;
    }
    release_flash_value(&lua_hud_layer_value);
    if (!(uint32)arg_1 && value_1 && lua_hud_child_count)
        return 0;
    lua_hud_child_count = 0;
    value_2 = 1;
    if (!value_1)
        return value_2;
    if (!(uint32)create_flash_object(row_alpha, &lua_hud_layer_value, "flash.display.Sprite")) {
        return 0;
    } else {
        value_2 = 0;
        if (is_flash_object_valid(&lua_hud_layer_value)) {
            set_flash_property(row_alpha, &lua_hud_layer_value, "name", 6u, "lnLua4uHUD");
            set_flash_property(row_alpha, &lua_hud_layer_value, "mouseEnabled", 2u, 0);
            set_flash_property(row_alpha, &lua_hud_layer_value, "mouseChildren", 2u, 0);
            return (uint32)invoke_flash_method(row_alpha, 0x9200001018LL, "addChild", &lua_hud_layer_value, 1u);
        }
    }
    return value_2;
}

// Removes children of the plugin HUD sprite above a given count.
int64 trim_lua_hud_children(int64 row_alpha, uint32 replace_tags) {
    uint32 current_lua_hud_child_count;
    int invoke_flash_method_2;
    void *current_lua_hud_layer_value;
    void *current_lua_hud_layer_value_2;

    current_lua_hud_child_count = lua_hud_child_count;
    current_lua_hud_layer_value = &lua_hud_layer_value;
    while (1) {
        if (current_lua_hud_child_count <= replace_tags)
            return 1;
        if (!(uint32)get_flash_child_at(row_alpha, current_lua_hud_layer_value, current_lua_hud_child_count - 1, &lua_hud_removed_child))
            break;
        current_lua_hud_layer_value_2 = current_lua_hud_layer_value;
        invoke_flash_method_2 = invoke_flash_method(row_alpha, current_lua_hud_layer_value, "removeChild", &lua_hud_removed_child, 1u);
        release_flash_value(&lua_hud_removed_child);
        if (!invoke_flash_method_2)
            return 0;
        current_lua_hud_layer_value = current_lua_hud_layer_value_2;
        current_lua_hud_child_count = --lua_hud_child_count;
    }
    release_flash_value(&lua_hud_removed_child);
    return 0;
}

// Cleans a text to 63 characters and puts it in a text field.
int64 set_plugin_text(int64 arg_1, int64 arg_2, int64 text, uint32 arg_3, int64 text_2, int64 arg_4, double amount_1, double amount_2,
                      double amount_3) {
    uint64 value_1;
    int64 value_2, result, row_label_object, row_alpha;
    uint32 value_3;
    char value_4;
    double amount_4, amount_5, amount_6;
    uint32 *theme_settings_block;
    uint8 buffer_1[244];
    uint8 buffer_2[76];

    value_1 = 0;
    amount_4 = amount_3;
    amount_5 = amount_2;
    amount_6 = amount_1;
    row_label_object = arg_2;
    row_alpha = arg_1;
    value_2 = 0x5000004000000000LL;
    while (1) {
        value_3 = AT(uint8, arg_4, value_1);
        if (!AT(uint8, arg_4, value_1) || value_1 > 0x3E)
            break;
        if (value_3 > 0x3E || (value_4 = 32, !_bittest64(&value_2, AT(uint8, arg_4, value_1)))) {
            if ((uint8)value_3 < 0x21u)
                LOW8(value_3) = 32;
            value_4 = value_3;
        }
        buffer_2[value_1++ + 12] = value_4;
    }
    buffer_2[value_1 + 12] = 0;
    theme_settings_block = get_theme_settings_block();
    build_html_text(buffer_1, buffer_2, text, theme_settings_block[4], arg_3, text_2);
    set_text_field(row_alpha, row_label_object, buffer_1, amount_6, amount_5, 0.0, amount_4);
    return result;
}

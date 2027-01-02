// ============================================================================
//  Menu Widgets
//  Extra menu parts: colour picker, wrapped text views, lists and side
//  panels.
//
//  In this file:
//    Labels And Lists                             4
//    Colour Picker                                11
//    Text Views                                   11
//    Side Panels                                  12
// ============================================================================

#include "functions.h"

// ============================================================================
//  Labels And Lists
// ============================================================================

// Returns a choice's label or hex color text.
int64 get_choice_label(int64 text, int64 arg_1) {
    uint32 buffer_1[5];

    if ((uint32)get_choice_color(text, arg_1, (int *)buffer_1) == 2)
        return (int64)format_hex_color_1b9a5a(buffer_1[0]);
    else
        return (int64)translate_text(*(uint8 **)(AT(uint64, text, 40) + 8LL * (int)arg_1));
}

// Appends a comma separated item, optionally marked as highlighted.
uint16 *append_list_item(uint8 *append_list_item_2, int64 text, int64 text_2, uint32 arg_1, uint32 *pointer_1) {
    uint16 *result;

    if ((*pointer_1)++)
        append_list_item_2 = append_plain_text(append_list_item_2, text, ", ");
    if (arg_1 != 0 && (uint64)append_list_item_2 < text - 2)
        *append_list_item_2++ = 1;
    result = append_plain_text(append_list_item_2, text - arg_1, (uint8 *)text_2);
    if (arg_1) {
        if ((uint64)result < text - 1) {
            *result = 2;
            return (uint16 *)((char *)result + 1);
        }
    }
    return result;
}

// Formats a value and appends it to the text.
int64 append_formatted_number(int64 append_plain_text_2, int64 text, uint32 arg_1, uint32 arg_2) {
    uint8 buffer_1[48];

    format_fixed_point(buffer_1, arg_1, arg_2);
    return (int64)append_plain_text((uint8 *)append_plain_text_2, text, buffer_1);
}

// Appends the names of a page's selectable rows to a description.
uint32 *append_page_row_names(int64 arg_1, int64 text, uint32 arg_2, uint32 arg_3, int page_row_count, int arg_4) {
    int64 text_6;
    int value_1, value_2;
    uint8 *text_2;
    uint8 *text_3;
    uint32 *result;
    char *text_4;
    char buffer_1[8];
    uint8 *text_5;
    uint8 *append_list_item_2;
    int *pointer_1;

    value_1 = arg_4;
    text_6 = text;
    append_list_item_2 = (uint8 *)arg_1;
    *(uint32 *)get_thread_text_buffer() = 1;
    while (1) {
        if ((int)arg_3 >= page_row_count) {
            result = get_thread_text_buffer();
            *result = 0;
            return result;
        }
        if (*pointer_1 > 15)
            break;
        if ((uint32)get_page_row(arg_2, arg_3, buffer_1, &text_4) && is_option_selectable(buffer_1) && (!value_2 || buffer_1[0] == 1)) {
            text_2 = translate_text(text_5);
            if ((uint32)is_real_label(text_2)) {
                text_3 = translate_text(text_5);
                append_list_item_2 = append_list_item(append_list_item_2, text_6, text_3, value_1 == arg_3, pointer_1);
            }
        }
        ++arg_3;
    }
    *(uint32 *)get_thread_text_buffer() = 0;
    return append_plain_text(append_list_item_2, text_6, ", ...");
}

// ============================================================================
//  Colour Picker
// ============================================================================

extern Vec256 ymmword_2CABD0;

// Returns the color of a choice in a color list.
int64 get_choice_color(int64 text, uint32 arg_1, int *pointer_1) {
    uint32 value_1, color_list_kind, value_2, value_7;
    int value_3, value_8;
    int64 value_4, value_5, value_6;
    char *text_1;
    char *text_2;
    char *text_3;

    value_1 = 0;
    if (*(uint8 *)text == 4) {
        color_list_kind = get_color_list_kind(-1, text);
        if (color_list_kind - 40 > 4) {
            if (color_list_kind - 12 >= 0xFFFFFFF5) {
                if (arg_1 == AT(uint32, text, 28)) {
                    value_3 = theme_palette_colors[color_list_kind - 1] & 0xFFFFFF;
                    goto LABEL_11;
                }
                switch (color_list_kind) {
                case 1u:
                    if (arg_1 - 1 < 9) {
                        value_4 = (int)arg_1;
                        text_2 = (char *)&data_272720;
                        goto LABEL_18;
                    }
                    return value_1;
                case 2u:
                    if (arg_1 <= 6) {
                        value_3 = data_2bf270[4 * arg_1 + 2];
                        goto LABEL_30;
                    }
                    return value_1;
                case 3u:
                    if (arg_1 - 1 < 0xB) {
                        value_4 = (int)arg_1;
                        text_2 = (char *)&data_272eb0;
                    LABEL_18:
                        value_5 = 3 * value_4;
                        goto LABEL_19;
                    }
                    return value_1;
                case 4u:
                    if (arg_1 <= 7) {
                        value_6 = data_242870[arg_1];
                        goto LABEL_28;
                    }
                    return value_1;
                default:
                    if (color_list_kind > 7) {
                        value_7 = arg_1 - 1;
                        if (color_list_kind == 10) {
                            if (value_7 >= 4)
                                return value_1;
                            value_5 = 3LL * (int)arg_1;
                            text_2 = (char *)&data_27da0b;
                        } else {
                            if (value_7 > 4)
                                return value_1;
                            value_5 = 3LL * (int)arg_1;
                            text_2 = (char *)&data_27d658;
                        }
                    LABEL_19:
                        text_3 = &text_2[value_5 - 3];
                        if (!text_3)
                            return value_1;
                    } else {
                        if (arg_1 >= 9)
                            return value_1;
                        value_6 = arg_1;
                    LABEL_28:
                        text_3 = (char *)&data_2798b0 + 3 * value_6;
                    }
                    value_3 = ((uint8)*text_3 << 16) | ((uint8)text_3[1] << 8) | (uint8)text_3[2];
                    goto LABEL_30;
                }
            }
        } else {
            text_1 = (char *)&data_2bf240;
            value_2 = arg_1 - 15;
            if (color_list_kind == 44)
                text_1 = (char *)&data_2bf210;
            if (value_2 >= 0xFFFFFFF2) {
                if (arg_1 != 1) {
                    value_3 = ((uint8)text_1[3 * arg_1 - 6] << 16) | ((uint8)text_1[3 * arg_1 - 5] << 8) | (uint8)text_1[3 * arg_1 - 4];
                LABEL_30:
                    value_8 = 1;
                    goto LABEL_31;
                }
                value_3 = LOW32(ymmword_2CABD0.m256_f32[4 * color_list_kind - 157]) |
                          (LOW32(ymmword_2CABD0.m256_f32[4 * color_list_kind - 159]) << 16) |
                          (LOW32(ymmword_2CABD0.m256_f32[4 * color_list_kind - 158]) << 8);
            LABEL_11:
                value_8 = 2;
            LABEL_31:
                value_1 = value_8;
                *pointer_1 = value_3;
            }
        }
    }
    return value_1;
}

// Identifies which color list a row edits.
int64 get_color_list_kind(int64 arg_1, int64 text) {
    uint32 value_1, value_5;
    int64 value_2, i;
    int value_3, value_4;
    int *pointer_1;
    Vec256 *current_theme_color_slots;
    char *theme_traits;

    pointer_1 = *(int **)(text + 16);
    if ((uint32)arg_1 == 55) {
        if (pointer_1 == &theme_color_edit_value || pointer_1 == &color_edit_alpha || pointer_1 == &color_edit_blue ||
            pointer_1 == &color_edit_red || pointer_1 == &color_edit_green) {
            value_3 = color_picker_target + 64;
            theme_traits = get_theme_traits();
            value_4 = 0;
            if ((theme_traits[1] & 1) != 0)
                value_4 = (theme_color_edit_value != 0) << 6;
            return (uint32)(value_4 + value_3);
        }
    } else if ((uint32)arg_1 == 54 && *(uint8 *)text == 1) {
        return (uint32)(AT(uint32, text, 4) + 64);
    }
    if (pointer_1) {
        if (pointer_1 == &vehicle_paint_color_setting) {
            return 60;
        } else {
            value_2 = -5;
            current_theme_color_slots = &theme_color_slots;
            while (value_2) {
                if (current_theme_color_slots == (Vec256 *)pointer_1 || pointer_1 >= (int *)&current_theme_color_slots->m256_f32[1] &&
                                                                            pointer_1 <= (int *)&current_theme_color_slots->m256_f32[3])
                    return (uint32)(value_2 + 45);
                ++value_2;
                current_theme_color_slots = (Vec256 *)((char *)current_theme_color_slots + 16);
            }
            value_5 = 1;
            value_1 = 0;
            for (i = 0; i != 88; i += 8) {
                if (pointer_1 == *(int **)((char *)&menu_widgets_pointer_23ee60 + i))
                    return value_5;
                ++value_5;
            }
        }
    } else {
        return 0;
    }
    return value_1;
}

// Probably: passes minus one to a helper that resets a current choice.
int64 clear_picker_preview(void) {
    return refresh_object_pool_cache(-1);
}

extern Vec256 ymmword_2F3550;

// Sets up the colour picker for a target and applies the picked colour to it.
int64 open_colour_picker(int arg_1) {
    uint32 value_1, value_4;
    float amount_1, amount_2;
    int64 value_2, i, result;
    int scale_hue_value_2, value_3;
    uint8 *picker_color_entry;
    uint32 *theme_settings_block;
    uint32 *pointer_1;
    char *text_1;
    uint8 *picker_color_entry_2;
    char buffer_1[8];
    uint32 buffer_2[9];

    if (arg_1) {
        value_1 = LOW32(ymmword_2F3550.m256_f32[7]);
        amount_1 = ymmword_2F3550.m256_f32[0];
        if (LOW_INT32(ymmword_2F3550.m256_f32[0]) < 64LL) {
            if (LOW32(ymmword_2F3550.m256_f32[0]) == 60) {
                int_2ffdfc = LOW32(ymmword_2F3550.m256_f32[7]) | 0x1000000;
                picker_vehicle_color_value = LOW32(ymmword_2F3550.m256_f32[7]) | 0x1000000;
                picker_color_owner = vehicle_paint_color_setting;
            } else if (LOW_INT32(ymmword_2F3550.m256_f32[0]) < 40) {
                theme_palette_colors[LOW_INT32(ymmword_2F3550.m256_f32[0]) - 1] = LOW32(ymmword_2F3550.m256_f32[7]);
                *(uint32 *)long_2f3518 = int_2f3508;
            } else {
                text_1 = (char *)&theme_color_slots + 16 * LOW_INT32(ymmword_2F3550.m256_f32[0]);
                value_3 = 16;
                for (i = 0; i != 3; ++i) {
                    value_4 = value_1 >> value_3;
                    value_3 -= 8;
                    *(uint32 *)&text_1[4 * i - 636] = (uint8)value_4;
                }
                *((uint32 *)text_1 - 160) = 1;
                if (LOW32(amount_1) == 44)
                    is_colour_picker_open = 0;
            }
        } else {
            picker_color_entry = get_picker_color_entry(LOW_INT32(ymmword_2F3550.m256_f32[0]), buffer_2);
            theme_settings_block = get_theme_settings_block();
            if (int_2f350c) {
                pointer_1 = theme_settings_block + 11;
                value_2 = (int64)&theme_settings_block[buffer_2[0] + 11];
                scale_hue_value_2 = scale_hue_value(value_1, theme_accent_setting);
                set_color_keep_alpha(value_2, scale_hue_value_2);
                if (int_2f350c) {
                    if (ymmword_2F3550.m256_f32[3] >= 0.0)
                        HIGH8(pointer_1[*picker_color_entry]) = byte_to_percent(LOW_INT32(ymmword_2F3550.m256_f32[3]));
                }
            }
            if (menu_page_number == 55)
                load_color_edit_channels();
            start_theme_apply_delay(picker_color_entry[2]);
        }
        amount_2 = ymmword_2F3550.m256_f32[0];
        format_hex_color(buffer_1, value_1);
        write_log_line("colour picker: %d is %s now", LOW32(amount_2), buffer_1);
    }
    picked_timecycle_color = 0;
    if (picker_edited_colour_slot) {
        picker_preview_colour_slot = 0;
        picker_edited_colour_slot = 0;
        picker_color_entry_2 = get_picker_color_entry(LOW_INT32(ymmword_2F3550.m256_f32[0]), buffer_1);
        request_menu_refresh(picker_color_entry_2[2]);
    }
    HIGH32(long_2f3534) = 1;
    int_2f3500 = 0;
    result = (uint32)colour_picker_held_buttons;
    int_2f3524 = colour_picker_held_buttons;
    int_2f34f0 = 0;
    ++game_script_call_count;
    ++option_change_revision;
    ++game_native_call_count;
    return result;
}

// Returns one channel or HSV value of a colour as a whole number.
int64 get_color_channel_value(int64 arg_1, uint32 arg_2, int arg_3) {
    int64 result;
    float amount_1;

    result = arg_2;
    switch (arg_3) {
    case 0:
        result = (uint32)(int)(float)(*(float *)arg_1 + 0.5);
        break;
    case 1:
        amount_1 = AT(float, arg_1, 4);
        goto LABEL_5;
    case 2:
        amount_1 = AT(float, arg_1, 8);
    LABEL_5:
        result = (uint32)(int)(float)((float)(amount_1 * 100.0) + 0.5);
        break;
    case 6:
        return result;
    default:
        result = (uint8)(AT(uint32, arg_1, 12) >> (40 - 8 * arg_3));
        break;
    }
    return result;
}

extern Vec256 ymmword_2F3550;

// Publishes the picker state and writes the picked colour into its target.
int *commit_colour_picker_change(void) {
    int128 wide_1;
    int value_1;
    int64 value_2;
    int value_3, byte_to_percent_2, value_4, value_5, value_6, scale_hue_value_2, value_7, value_8, value_9;
    int *result;
    uint8 *picker_color_entry;
    uint32 *theme_settings_block;
    uint32 *theme_settings_block_2;
    int *pointer_1;

    wide_1 = *(uint128 *)&ymmword_2F3550.m256_f32[4];
    result = &int_2f34f0;
    value_1 = (int_2f35d4 & 1) == 0;
    value_2 = (uint32)(32 * value_1);
    *(uint128 *)((char *)&int_2f34f0 + value_2 + 164) = *(uint128 *)ymmword_2F3550.m256_f32;
    *(uint128 *)((char *)&int_2f34f0 + value_2 + 180) = wide_1;
    int_2f35d4 = value_1;
    if (int_2f350c) {
        if (LOW_INT32(ymmword_2F3550.m256_f32[0]) > 63) {
            pointer_1 = &int_2f34f0;
            picker_color_entry = get_picker_color_entry(LOW_INT32(ymmword_2F3550.m256_f32[0]), (uint32 *)&pointer_1 + 1);
            theme_settings_block = get_theme_settings_block();
            value_3 = LOW32(ymmword_2F3550.m256_f32[3]);
            theme_settings_block_2 = theme_settings_block;
            if (ymmword_2F3550.m256_f32[3] < 0.0) {
                value_4 = HIGH32(pointer_1);
                value_5 = HIGH8(theme_settings_block[HIGH_INT32(pointer_1) + 11]);
            } else {
                byte_to_percent_2 = byte_to_percent(LOW_INT32(ymmword_2F3550.m256_f32[3]));
                value_4 = HIGH32(pointer_1);
                value_5 = byte_to_percent_2;
            }
            value_6 = value_5 << 24;
            scale_hue_value_2 = scale_hue_value(LOW32(ymmword_2F3550.m256_f32[7]), theme_accent_setting);
            value_7 = *picker_color_entry;
            value_8 = value_6;
            if (value_4 != value_7)
                value_8 = HIGH8(theme_settings_block_2[value_4 + 11]) << 24;
            menu_widgets_int_2f3a74 = scale_hue_value_2 | value_8;
            menu_widgets_int_2f3a7c = value_6 | theme_settings_block_2[value_7 + 11] & 0xFFFFFF;
            picker_edited_colour_slot = value_4 + 1;
            value_9 = 0;
            if (value_4 != value_7)
                value_9 = value_7 + 1;
            picker_preview_colour_slot = value_9 & ~(value_3 >> 31);
            request_menu_refresh(picker_color_entry[2]);
        } else {
            picked_timecycle_color = LOW32(ymmword_2F3550.m256_f32[7]) | (LOW32(ymmword_2F3550.m256_f32[0]) << 24);
        }
    }
    return result;
}

// Looks up a picker target's table entry and its colour slot.
uint8 *get_picker_color_entry(int arg_1, uint32 *pointer_1) {
    uint8 *result;

    result = (uint8 *)&data_27f5d0 + 3 * (arg_1 & 0x3F);
    *pointer_1 = *result + (arg_1 > 127);
    return result;
}

// Probably: converts an angle up to 360 with a fixed factor helper.
int64 scale_hue_value(int64 arg_1, uint32 arg_2) {
    int value_1;

    value_1 = 360 - arg_2;
    if (arg_2 > 0x168)
        value_1 = 360;
    return rotate_color_hue(arg_1, value_1, 29);
}

// Probably: writes a requested colour or slot number for two special pages.
int64 store_preview_color_request(int64 arg_1, uint32 arg_2) {
    int64 result, current_plugin_shared_data;
    int value_1, value_2;

    if ((uint32)arg_1 == 163) {
        result = plugin_shared_data;
        AT(uint32, plugin_shared_data, 123120) = 1;
    } else {
        result = *(uint32 *)(get_active_plugin_record() + 728);
        value_1 = (uint8)arg_2;
        value_2 = 32;
        current_plugin_shared_data = plugin_shared_data;
        if (arg_2 >> 8 == (result & 0xFFFFFF))
            value_2 = value_1;
        AT(uint32, plugin_shared_data, 123124) = value_2;
        *(uint32 *)((char *)0x1E0F8LL + current_plugin_shared_data) = result;
    }
    return result;
}

// Draws twenty colour rectangles forming a gradient strip.
double draw_hue_gradient_strip(int64 row_alpha, int64 effect_shape_layer, double amount_1, double amount_2, double amount_3) {
    double result;
    int i;
    uint32 blend_color_toward_accent_2;

    result = 0.0;
    for (i = 0; i != 15200; i += 760) {
        blend_color_toward_accent_2 = blend_color_toward_accent(0xB9719Bu, result / 19.0);
        draw_filled_rect(row_alpha, effect_shape_layer, blend_color_toward_accent_2, amount_3, (double)i / 20.0, amount_1, 38.0, amount_2);
        result = result + 1.0;
    }
    return result;
}

// Draws a small rounded square in one of seven colours.
double draw_colored_square_dot(int64 row_alpha, int64 effect_shape_layer, double amount_1, double amount_2, double amount_3,
                               double amount_4, int64 arg_1) {
    draw_filled_round_rect(row_alpha, effect_shape_layer, amount_1, amount_2, amount_3 + amount_4 * -0.5, amount_4, amount_4,
                           amount_4 * 0.23, menu_widgets_data_2c5940[(uint32)arg_1 % 7]);
    return amount_4 * 0.76;
}

// ============================================================================
//  Text Views
// ============================================================================

// Builds the text naming a two-button combination.
int64 build_button_hint_text(int64 arg_1, int64 text, int arg_2) {
    int current_menu_open_first_button;
    uint32 current_menu_open_second_button;
    uint8 *utf8_string;
    uint8 *skip_to_nth_string_2;
    uint8 *utf8_string_2;
    uint8 *utf8_string_3;
    uint8 *skip_to_nth_string_3;
    uint8 *utf8_string_4;
    uint8 *text_2;
    uint8 *utf8_string_5;
    uint8 *utf8_string_6;
    uint8 *text_3;

    current_menu_open_first_button = menu_open_first_button;
    current_menu_open_second_button = menu_open_second_button;
    if ((uint32)menu_open_first_button >= 7 || (uint32)menu_open_second_button >= 5) {
        current_menu_open_first_button = 0;
        current_menu_open_second_button = 0;
    }
    if (arg_2) {
        utf8_string = copy_utf8_string(arg_1, text, "~INPUT_SCRIPT_");
        skip_to_nth_string_2 = skip_to_nth_string(menu_widgets_data_278fe8, current_menu_open_second_button);
        utf8_string_2 = copy_utf8_string(utf8_string, text, skip_to_nth_string_2);
        utf8_string_3 = copy_utf8_string(utf8_string_2, text, "~ + ~INPUT_SCRIPT_");
        skip_to_nth_string_3 = skip_to_nth_string("PAD_RIGHT", current_menu_open_first_button);
        utf8_string_4 = copy_utf8_string(utf8_string_3, text, skip_to_nth_string_3);
        return (int64)copy_utf8_string(utf8_string_4, text, "~");
    } else {
        text_2 = translate_text(*(&pointer_224640 + current_menu_open_second_button));
        utf8_string_5 = copy_utf8_string(arg_1, text, text_2);
        utf8_string_6 = copy_utf8_string(utf8_string_5, text, " + ");
        text_3 = translate_text((&pointer_224670)[current_menu_open_first_button]);
        return (int64)copy_utf8_string(utf8_string_6, text, text_3);
    }
}

// Returns the current half of the double buffered text view.
int64 get_active_text_view(void) {
    return thirdparty_mods_data + 22664LL * AT(uint32, thirdparty_mods_data, 55184) + 9856;
}

// Switches the text view buffer and empties it.
int64 reset_text_view(int arg_1) {
    int64 result;

    copy_memory((void *)(thirdparty_mods_data + 55188), (const void *)(thirdparty_mods_data + 55324), 0x88u);
    result = get_active_text_view();
    AT(uint32, result, 9856) = 0;
    text_view_page = arg_1;
    ++game_native_call_count;
    return result;
}

// Appends a line start to the text view.
uint64 push_text_line_offset(int64 text, int16 arg_1) {
    uint64 result;

    result = AT(uint32, text, 9856);
    if (result <= 0x18F) {
        AT(uint32, text, 9856) = result + 1;
        *(uint16 *)(text + 2 * result + 9864) = arg_1;
    }
    return result;
}

// Word wraps text into the lines of the text view.
char wrap_text_into_view(int64 text, uint8 *text_2, char *text_3) {
    char result;
    int value_1, current_text_view_line_width, value_3, value_4, value_5;
    bool value_2;
    uint64 line_break;
    int64 current_text_view_line_width_2;
    char *text_4;
    uint8 *text_5;
    uint8 *append_string_2;
    uint8 buffer_1[192];
    uint8 *text_6;

    result = *text_3;
    text_4 = text_3;
    text_5 = text_2;
    text_6 = text_2;
    value_5 = -10664 - text;
    current_text_view_line_width_2 = (uint32)text_view_line_width;
    value_4 = text_view_line_width - 4;
    while (result) {
        value_1 = AT(uint32, text, 9860);
        result = value_1 - 64;
        if ((uint32)(value_1 + 192) > 0x2EE0 || AT(uint32, text, 9856) > 0x18Fu)
            break;
        value_2 = *text_5 == 0;
        current_text_view_line_width = value_4;
        if (value_2)
            current_text_view_line_width = current_text_view_line_width_2;
        line_break = (int)find_line_break(text_4, current_text_view_line_width + 4);
        if (text_4[line_break])
            line_break = (int)find_line_break(text_4, current_text_view_line_width);
        memcpy(buffer_1, text_4, line_break);
        buffer_1[line_break] = 0;
        push_text_line_offset(text, value_1 + 0x8000);
        text_5 = text_6;
        append_string_2 = append_string((uint8 *)(text + 10664 + AT(uint32, text, 9860)), text_6);
        copy_text_escaping_markup(append_string_2, 184, buffer_1);
        value_3 = value_5 + (uint32)append_string_2;
        do {
            ++value_3;
            value_2 = *append_string_2++ == 0;
        } while (!value_2);
        text_4 = &text_4[line_break - 1];
        AT(uint32, text, 9860) = value_3;
        do
            result = *++text_4;
        while (result == 32);
    }
    return result;
}

// Returns how many bytes of text fit on a line, breaking at spaces.
int64 find_line_break(int64 text, int arg_1) {
    int64 result;
    uint32 value_1;
    uint8 value_2;
    uint64 value_3;
    int value_4;

    result = 0;
    value_1 = 0;
    while (1) {
        value_2 = *(uint8 *)(text + (uint32)result);
        if (!value_2)
            break;
        value_3 = 1;
        do {
            value_4 = value_3 + 1;
            if (*(char *)(text + (uint32)result + value_3) > -65)
                break;
        } while (value_3++ < 4);
        arg_1 += (value_2 < 0xE0u) - 2;
        if (arg_1 < 0) {
            if (!value_1)
                value_1 = result;
            if (value_2 != 32)
                return value_1;
            return result;
        }
        if (value_2 == 32)
            value_1 = result;
        result = (uint32)(result + value_4 - 1);
    }
    return result;
}

// Probably: measures sample text to work out box height and space width for blanks.
int64 init_marquee_metrics(int64 text, int64 row_alpha, int64 row_label_object) {
    Vec128 vector_1;
    double amount_1, amount_2, amount_3;
    int active_theme_id, active_theme_id_2;

    vector_1.m128_u64[0] = *((uint64 *)&menu_row_height + 1);
    AT(uint64, text, 24) = 0;
    get_active_theme_id();
    vector_1 = (Vec128)vector_1.m128_u64[0];
    *(double *)vector_1.m128_u64 = *(double *)vector_1.m128_u64 * 0.62;
    amount_3 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_1)).m128d_f64[0];
    *(double *)text = amount_3;
    amount_1 = min_double(71.0, AS(Vec128, scale_to_screen_pixels(6.0)).m128d_f64[0] + amount_3);
    AT(double, text, 8) = amount_1;
    active_theme_id = get_active_theme_id();
    measure_text_width_1fcc18(row_alpha, row_label_object, 2 * (active_theme_id != 52) + 36, "x          x");
    active_theme_id_2 = get_active_theme_id();
    measure_text_width_1fcc18(row_alpha, row_label_object, 2 * (active_theme_id_2 != 52) + 36, "xx");
    amount_2 = (amount_1 - amount_1) / 10.0;
    if (amount_2 <= 1.0)
        amount_2 = (double)(2 * ((uint32)get_active_theme_id() != 52) + 36) * 0.25;
    AT(double, text, 16) = amount_2;
    AT(uint32, text, 24) = (int)((AS(Vec128, scale_to_screen_pixels(10.0)).m128d_f64[0] + amount_3) / amount_2) + 1;
    return text;
}

// Composes the description text of an option's choices or its number range.
int build_option_help_values(uint8 *append_plain_text_2, int64 arg_1, uint8 *text) {
    int64 text_2, value_1, value_2, value_4, value_8, text_15;
    int value_3, page_row_count;
    uint32 value_5, value_6, value_7, value_9, value_10;
    uint8 *append_formatted_number_2;
    uint8 *text_3;
    uint16 *append_list_item_2;
    uint8 *text_4;
    uint8 *text_5;
    uint8 *text_6;
    uint8 *append_plain_text_3;
    uint8 *text_7;
    uint8 *text_8;
    uint8 *text_9;
    uint8 *append_plain_text_4;
    uint8 *append_plain_text_5;
    uint8 *append_plain_text_6;
    uint8 *append_plain_text_7;
    uint8 *text_10;
    uint8 *append_plain_text_8;
    uint8 *append_plain_text_9;
    uint8 *append_formatted_number_3;
    uint8 *append_plain_text_10;
    uint8 *append_plain_text_11;
    uint8 *text_11;
    uint8 *append_plain_text_12;
    uint8 *append_plain_text_13;
    uint8 *text_12;
    uint8 *text_13;
    uint8 *text_14;
    uint8 buffer_1[8];
    uint8 *append_plain_text_14;
    uint32 buffer_2[11];

    buffer_2[0] = 0;
    *append_plain_text_2 = 0;
    text_2 = arg_1;
    LOW32(append_formatted_number_2) = *text;
    switch ((uint32)append_formatted_number_2) {
    case 1:
        arg_1 = (int64)text;
        LOW32(append_formatted_number_2) = get_choice_range(menu_page_number, text, &value_9, &value_10);
        if ((uint32)append_formatted_number_2) {
            value_6 = value_9;
            if (value_9 != value_10) {
                text_9 = translate_text("Start");
                append_plain_text_4 = append_plain_text(append_plain_text_2, text_2, text_9);
                append_plain_text_5 = append_plain_text(append_plain_text_4, text_2, " ");
                format_hex_color(buffer_1, value_6);
                append_plain_text_6 = append_plain_text(append_plain_text_5, text_2, buffer_1);
                append_plain_text_7 = append_plain_text(append_plain_text_6, text_2, ", ");
                text_10 = translate_text("End");
                append_plain_text_8 = append_plain_text(append_plain_text_7, text_2, text_10);
                append_plain_text_9 = append_plain_text(append_plain_text_8, text_2, " ");
                format_hex_color(buffer_1, value_10);
                LOW32(append_formatted_number_2) = (uint32)append_plain_text(append_plain_text_9, text_2, buffer_1);
            }
            return (int)append_formatted_number_2;
        }
        LOW32(append_formatted_number_2) = *text;
        break;
    case 4:
        value_1 = 0;
        value_2 = **((uint32 **)text + 2);
        text_15 = arg_1;
        append_plain_text_14 = append_plain_text_2;
        value_8 = value_2;
        if ((int)value_2 >= 0 && (int)value_2 <= *((uint32 *)text + 7))
            value_1 = (uint32)value_2;
        value_3 = 90;
        value_4 = 0;
        while (1) {
            value_5 = value_1;
            if (value_1-- == 0)
                break;
            text_5 = *(uint8 **)(*((uint64 *)text + 5) + 8 * value_1);
            if (text_5)
                text_6 = translate_text(text_5);
            else
                text_6 = 0;
            value_3 = value_3 - get_string_length(text_6) - 2;
            if (value_3 <= 0) {
                value_4 = value_5;
                append_plain_text_14 = append_plain_text(append_plain_text_14, text_15, "... ");
                break;
            }
        }
        append_plain_text_3 = append_plain_text_14;
        LOW32(append_formatted_number_2) = 0;
        while (*((uint32 *)text + 7) >= (int)value_4 && (int)append_formatted_number_2 <= 63) {
            text_7 = *(uint8 **)(*((uint64 *)text + 5) + 8 * value_4);
            if (text_7) {
                text_8 = translate_text(text_7);
                append_plain_text_3 = append_list_item(append_plain_text_3, text_15, text_8, value_8 == value_4, buffer_2);
                LOW32(append_formatted_number_2) = buffer_2[0];
            }
            ++value_4;
        }
        return (int)append_formatted_number_2;
    case 2:
        text_3 = translate_text("Off");
        append_list_item_2 = append_list_item(append_plain_text_2, arg_1, text_3, **((uint32 **)text + 2) == 0, buffer_2);
        text_4 = translate_text("On");
        LOW32(append_formatted_number_2) =
            (uint32)append_list_item(append_list_item_2, arg_1, text_4, **((uint32 **)text + 2) != 0, buffer_2);
        return (int)append_formatted_number_2;
    }
    if ((uint8)append_formatted_number_2 != 3 || *((int **)text + 2) == &vehicle_paint_color_setting) {
        text_12 = (uint8 *)*((uint64 *)text + 5);
        if (text_12 && !*((uint64 *)text + 2)) {
            text_13 = translate_text(text_12);
            if ((uint32)is_real_label(text_13)) {
                text_14 = translate_text(*((uint8 **)text + 5));
                LOW32(append_formatted_number_2) = (uint32)append_plain_text(append_plain_text_2, text_2, text_14);
                return (int)append_formatted_number_2;
            }
            LOW32(append_formatted_number_2) = *text;
        }
        if ((uint8)append_formatted_number_2 == 1) {
            value_7 = text[1];
            LOW32(append_formatted_number_2) = does_page_have_static_rows(value_7, arg_1, text);
            if ((uint32)append_formatted_number_2) {
                page_row_count = get_page_row_count(value_7);
                LOW32(append_formatted_number_2) =
                    (uint32)append_page_row_names(append_plain_text_2, text_2, value_7, 0, page_row_count, -1);
            }
        }
    } else {
        append_formatted_number_3 = (uint8 *)append_formatted_number(append_plain_text_2, text_2, *((uint32 *)text + 6), text[3]);
        append_plain_text_10 = append_plain_text(append_formatted_number_3, text_2, " .. ");
        append_formatted_number_2 = (uint8 *)append_formatted_number(append_plain_text_10, text_2, *((uint32 *)text + 7), text[3]);
        if (*((int *)text + 8) > 0) {
            append_plain_text_11 = append_plain_text(append_formatted_number_2, text_2, ", ");
            text_11 = translate_text("step");
            append_plain_text_12 = append_plain_text(append_plain_text_11, text_2, text_11);
            append_plain_text_13 = append_plain_text(append_plain_text_12, text_2, " ");
            LOW32(append_formatted_number_2) = append_formatted_number(append_plain_text_13, text_2, *((uint32 *)text + 8), text[3]);
        }
    }
    return (int)append_formatted_number_2;
}

// Cuts the next line that fits from a long description.
int64 wrap_next_text_line(int64 arg_1, int64 arg_2, uint32 arg_3, uint64 *pointer_1, uint32 *pointer_2, int arg_4, double amount_1) {
    int64 value_1, i, j, k, text_2, value_6;
    int value_2, value_4;
    char value_3;
    bool value_5;
    uint8 *append_string_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    char *text;
    uint8 *pointer_5;
    uint8 *append_string_3;
    uint8 *append_string_4;
    uint8 *append_string_5;
    uint8 *append_string_6;
    uint8 *text_3;
    uint8 *pointer_6;

    append_string_2 = pointer_6;
    pointer_3 = (uint8 *)*pointer_1;
    do
        pointer_4 = pointer_3++;
    while (*pointer_4 == 32);
    text = (char *)&data_265828;
    pointer_5 = pointer_4;
    if (arg_4)
        text = " ...";
    value_1 = 0;
    text_2 = (int64)text;
    while (value_1 != 150 && *pointer_5) {
        ++value_1;
        ++pointer_5;
    }
    while (*pointer_5 && (uint32)is_bad_line_cut(pointer_4, (uint32)value_1)) {
        --value_1;
        --pointer_5;
    }
    *pointer_6 = 0;
    *pointer_1 = pointer_4;
    if (!value_1)
        return 0;
    measure_text_without_marks(arg_1, arg_2, arg_3, pointer_4, value_1, &data_265828);
    value_5 = *pointer_5 != 0;
    if (*pointer_5) {
        for (i = (uint32)value_1; (int)i > 0; --i) {
            if ((pointer_3[i - 1] & 0xDF) == 0) {
                if (i == 1) {
                    LOW32(value_1) = 1;
                } else {
                    LOW32(value_1) = i;
                LABEL_23:
                    measure_text_without_marks(arg_1, arg_2, arg_3, pointer_4, value_1, text_2);
                }
                goto LABEL_26;
            }
        }
        while ((int)value_1 >= 2) {
            if (!(uint32)is_bad_line_cut(pointer_4, (uint32)value_1))
                goto LABEL_23;
            LOW32(value_1) = value_1 - 1;
        }
    LABEL_26:
        value_2 = value_1;
        for (j = (int)value_1 - 1LL;; --j) {
            if (arg_4) {
                if (j <= (int)value_1 / 2)
                    goto LABEL_37;
                value_3 = pointer_3[j - 1];
                if (value_3 == 1)
                    goto LABEL_37;
            } else {
                if (j <= 2 * (int)value_1 / 3)
                    goto LABEL_37;
                value_3 = pointer_3[j - 1];
            }
            if (value_3 == 44 && pointer_3[j] == 32)
                break;
            --value_2;
        }
        LOW32(value_1) = value_2;
    }
LABEL_37:
    if (*pointer_2) {
        append_string_3 = append_string(pointer_6, "<font color=\"");
        append_string_4 = append_string(append_string_3, text_3);
        append_string_2 = append_string(append_string_4, "\">");
    }
    for (k = 0; k < (int)value_1 && (uint64)append_string_2 < value_6 - 48; ++k) {
        value_4 = (uint8)pointer_3[k - 1];
        if (value_4 == 2) {
            append_string_2 = append_string(append_string_2, "</font>");
            *pointer_2 = 0;
        } else if (value_4 == 1) {
            append_string_5 = append_string(append_string_2, "<font color=\"");
            append_string_6 = append_string(append_string_5, text_3);
            append_string_2 = append_string(append_string_6, "\">");
            *pointer_2 = 1;
        } else {
            *append_string_2++ = value_4;
        }
    }
    if (*pointer_2)
        append_string_2 = append_string(append_string_2, "</font>");
    if (arg_4 != 0 && value_5)
        append_string_2 = append_string(append_string_2, &aRevealingTheMa[(pointer_4[(int)value_1 - 1] != 44) + 39]);
    *append_string_2 = 0;
    *pointer_1 = &pointer_4[(int)value_1];
    return (uint32)value_5 + 1;
}

// Removes highlight marks from a text and measures its width.
int64 measure_text_without_marks(int64 arg_1, int64 row_label_object, uint32 arg_2, int64 arg_3, int arg_4, int64 text) {
    int64 i;
    char value_1;
    uint8 *pointer_1;
    uint8 buffer_1[192];

    pointer_1 = buffer_1;
    for (i = 0; (arg_4 & ~(arg_4 >> 31)) != i; ++i) {
        value_1 = AT(uint8, arg_3, i);
        if ((uint8)(value_1 - 1) >= 2u)
            *pointer_1++ = value_1;
    }
    append_string(pointer_1, (uint8 *)text);
    return (int64)measure_text_width_1fcc18(arg_1, row_label_object, arg_2, buffer_1);
}

// Measures the height of the text up to a given position. Careful: this C does not know where the original gets
// xmm0_8 from; the ELF uses the exact code.
double measure_text_height_prefix(int64 row_alpha, int64 arg_1, uint32 arg_2) {
    int64 current_menu_html_text_buffer, value_1;
    char value_2;
    double result;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    current_menu_html_text_buffer = menu_html_text_buffer;
    value_1 = arg_2;
    value_2 = AT(uint8, menu_html_text_buffer, arg_2);
    AT(uint8, menu_html_text_buffer, arg_2) = 0;
    set_flash_property(row_alpha, arg_1 + 64, "htmlText", 6u, current_menu_html_text_buffer);
    AT(uint8, menu_html_text_buffer, value_1) = value_2;
    get_flash_number_member(row_alpha, arg_1 + 64, "textHeight");
    return result;
}

// ============================================================================
//  Side Panels
// ============================================================================

// Draws the help panel below the list, including pictures and the phone QR code.
int64 draw_description_panel(int64 *pointer_1, uint32 arg_1, int arg_2) {
    int value_1, nth_vehicle, nth_vehicle_2, value_7, is_row_in_listed_set_2, value_10, value_11, is_row_in_listed_set_3,
        visible_row_height_count, active_theme_id, nth_vehicle_3, active_theme_id_2, selected_theme_id, value_19;
    int draw_preview_window_frame_2, visible_row_height_count_2, value_27, value_28;
    int value_2, value_9;
    uint32 current_menu_page_number, category_item, favourite_vehicle_index, value_12, current_menu_page_number_2, shifted_accent_color,
        value_22, value_23, theme_font_index, value_26, theme_settings_block, scale_to_pixel_int_2, theme_settings_block_2,
        scale_to_pixel_int_3;
    uint32 value_30;
    double current_selected_menu_row, scale_to_screen_pixels_2, current_selected_menu_row_2, bottom_free_position,
        current_selected_menu_row_3, scale_to_screen_pixels_3, scale_to_screen_pixels_4, scale_to_screen_pixels_5, scale_to_screen_pixels_6,
        amount_1, theme_opacity, text_line_height, amount_2, scale_to_screen_pixels_7;
    double scale_to_screen_pixels_8, scale_to_screen_pixels_9, amount_3, amount_4, amount_5, amount_6, amount_7,
        current_selected_menu_row_4, scale_to_screen_pixels_10, row_alpha_2, amount_8, scale_to_screen_pixels_11;
    uint64 mission_preview_key, effective_theme_index;
    int64 value_3, current_vehicle_preview_table, current_vehicle_preview_table_2, value_8, highlighted_preview_item, value_13, value_14,
        picture_slot_buffer, mission_page_title, result, value_16, value_17, value_18, value_21;
    int64 current_description_scroll_time, value_24, text_8, value_29, current_menu_page_number_3, value_31;
    bool value_4, vehicle_preview, value_5, active_theme_id_3;
    int64 value_6, value_25;
    char value_15, effective_theme_index_2;
    uint8 value_20;
    char *text;
    char *text_2;
    int64 *pointer_2;
    uint32 *animation_entry;
    uint8 *animation_name;
    uint8 *append_number_2;
    uint8 *pointer_3;
    int64 *pointer_4;
    char *text_3;
    uint64 *catalog_entry;
    uint8 *append_number_3;
    uint8 *append_string_2;
    uint8 *append_number_4;
    uint8 *append_string_3;
    char *data_status_text;
    uint8 *text_4;
    int64 *pointer_5;
    char *text_5;
    int64 *pointer_6;
    uint8 *text_6;
    uint8 *utf8_string;
    uint64 buffer_1[24];
    uint8 buffer_2[8];
    uint8 *text_7;
    uint64 buffer_3[6];
    uint128 append_string_4[5];
    uint8 buffer_4[11];
    uint8 buffer_5[96];
    int64 *row_alpha;

    row_alpha = pointer_1;
    value_2 = 0;
    current_menu_page_number = menu_page_number;
    *(uint64 *)&current_selected_menu_row = selected_menu_row;
    current_menu_page_number_3 = (uint32)menu_page_number;
    if (!arg_1)
        goto LABEL_17;
    LOW32(mission_preview_key) = is_special_menu_row_kind(menu_page_number);
    if (((uint8)mission_preview_key & (current_menu_page_number == 39)) == 1) {
        if (LOW_INT32(current_selected_menu_row) < 0) {
        LABEL_17:
            LOW32(mission_preview_key) = value_2;
            goto LABEL_18;
        }
        if (LOW32(current_selected_menu_row) >= HIGH16(data_267d60[3 * selected_vehicle_category])) {
            nth_vehicle = find_nth_vehicle_in_category(
                selected_vehicle_category, LOW32(current_selected_menu_row) - (uint32)HIGH16(data_267d60[3 * selected_vehicle_category]));
            if ((int)find_vehicle_index_for_category_entry(nth_vehicle) < 0) {
                value_5 = 0;
                goto LABEL_16;
            }
            current_vehicle_preview_table_2 = vehicle_preview_table;
            nth_vehicle_2 = find_nth_vehicle_in_category(
                selected_vehicle_category, LOW32(current_selected_menu_row) - (uint32)HIGH16(data_267d60[3 * selected_vehicle_category]));
            value_4 = *(uint64 *)(current_vehicle_preview_table_2 + 8LL * (int)find_vehicle_index_for_category_entry(nth_vehicle_2)) == 0;
            current_menu_page_number = current_menu_page_number_3;
        } else {
            value_4 = *(uint64 *)(vehicle_preview_table + 8LL * (LOW32(current_selected_menu_row) +
                                                                 (uint32)LOW16(data_267d60[3 * selected_vehicle_category]))) == 0;
        }
        value_5 = !value_4;
    LABEL_16:
        value_2 = value_5;
        goto LABEL_17;
    }
    if (((uint8)mission_preview_key & (current_menu_page_number == 123)) == 1) {
        vehicle_preview = get_vehicle_preview(LOW32(current_selected_menu_row)) == 0;
    LABEL_11:
        LOW8(mission_preview_key) = !vehicle_preview;
    LABEL_12:
        LOW32(mission_preview_key) = (uint8)mission_preview_key;
        goto LABEL_18;
    }
    if (((uint8)mission_preview_key & (current_menu_page_number == 113)) == 1) {
        if ((int)get_favourite_vehicle_index(LOW32(current_selected_menu_row) - 1) >= 0) {
            current_vehicle_preview_table = vehicle_preview_table;
            vehicle_preview = *(uint64 *)(current_vehicle_preview_table +
                                          8LL * (int)get_favourite_vehicle_index(LOW32(current_selected_menu_row) - 1)) == 0;
            current_menu_page_number = current_menu_page_number_3;
            goto LABEL_11;
        }
    LABEL_43:
        LOW8(mission_preview_key) = 0;
        goto LABEL_12;
    }
    LOW8(value_3) = mission_preview_key & (current_menu_page_number == 48);
    if ((uint8)value_3 == 1) {
        if (LOW_INT32(current_selected_menu_row) >= 0) {
            category_item = get_category_item_1b5141(open_item_category, LOW_INT32(current_selected_menu_row), *(int64 *)&arg_2, value_3);
            LOW8(mission_preview_key) = (int)get_loaded_model_index(category_item) >= 0;
            goto LABEL_12;
        }
        goto LABEL_43;
    }
    if (((uint8)mission_preview_key & (current_menu_page_number == 225)) == 1)
        LOW32(mission_preview_key) = get_preview_for_wardrobe_item(LOW32(current_selected_menu_row), &value_27) != 0;
LABEL_18:
    value_30 = arg_1;
    if (!(uint32)mission_preview_key ||
        (LOW32(mission_preview_key) = current_menu_page_number & 0xFFFFFFFE, (current_menu_page_number & 0xFFFFFFFE) == 0xD8) &&
            (LOW_INT32(current_selected_menu_row) < 0 ||
             (mission_preview_key = get_mission_preview_key(LOW_INT32(current_selected_menu_row))) == 0)) {
        LOW8(value_1) = current_menu_page_number == 41;
        LOW32(value_6) = 0;
        goto LABEL_32;
    }
    if (current_menu_page_number != 15 && current_menu_page_number != 18) {
        LOW32(value_6) = 0;
        value_1 = 0;
        if (current_menu_page_number == 41) {
            LOW8(value_1) = 1;
            if (!get_wheel_preview(LOW32(current_selected_menu_row), &value_28)) {
                is_row_in_listed_set_2 = 1;
                LOW32(amount_6) = 1;
                LOW32(amount_7) = 0;
                LOW32(row_alpha_2) = 0;
                goto LABEL_48;
            }
        }
        goto LABEL_29;
    }
    mission_preview_key = get_list_row_preview(current_menu_page_number, LOW_INT32(current_selected_menu_row), &value_27);
    value_1 = 0;
    LOW32(value_6) = 0;
    if (mission_preview_key) {
    LABEL_29:
        LOW32(mission_preview_key) = is_row_in_listed_set(current_menu_page_number);
        if ((uint32)mission_preview_key) {
            mission_preview_key = get_row_item_preview(LOW_INT32(current_selected_menu_row), &value_28);
            value_6 = mission_preview_key != 0;
        } else {
            LOW32(value_6) = 1;
        }
    }
LABEL_32:
    LOW8(mission_preview_key) = current_menu_page_number == 15;
    LOW32(row_alpha_2) = mission_preview_key;
    LOW8(mission_preview_key) = 1;
    LOW8(arg_2) = current_menu_page_number == 217;
    LOW32(amount_8) = mission_preview_key;
    LOW32(amount_7) = arg_2;
    LOW32(amount_6) = value_1;
    if (current_menu_page_number > 0x30 || (value_8 = 0x1028000048000LL, !_bittest64(&value_8, current_menu_page_number))) {
        if (current_menu_page_number - 216 > 9 || (value_7 = 515, !_bittest(&value_7, current_menu_page_number - 216))) {
            if (current_menu_page_number != 113 && current_menu_page_number != 123) {
                is_row_in_listed_set_2 = is_row_in_listed_set(current_menu_page_number);
            LABEL_48:
                LOW32(amount_8) = is_row_in_listed_set_2;
            }
        }
    }
    value_9 = 0;
    highlighted_preview_item = get_highlighted_preview_item(0);
    if (highlighted_preview_item)
        value_9 = value_6;
    int_30d57c = highlighted_preview_item != 0;
    if (!LOW8(amount_8))
        value_9 = value_6;
    value_10 = !value_9 ? -1 : current_menu_page_number;
    value_11 = -1;
    if (value_10 == 113) {
        favourite_vehicle_index = get_favourite_vehicle_index(LOW32(current_selected_menu_row) - 1);
    } else {
        if (LOW_INT32(current_selected_menu_row) < 0 || value_10 != 39)
            goto LABEL_61;
        value_12 = HIGH16(data_267d60[3 * selected_vehicle_category]);
        if (LOW32(current_selected_menu_row) >= value_12) {
            nth_vehicle_3 = find_nth_vehicle_in_category(selected_vehicle_category, LOW32(current_selected_menu_row) - value_12);
            favourite_vehicle_index = find_vehicle_index_for_category_entry(nth_vehicle_3);
        } else {
            favourite_vehicle_index = LOW32(current_selected_menu_row) + LOW16(data_267d60[3 * selected_vehicle_category]);
        }
    }
    if (favourite_vehicle_index <= 0x146)
        value_11 = data_2c4cb0[5 * favourite_vehicle_index + 4] == 0 ? -1 : favourite_vehicle_index;
LABEL_61:
    int_2cc418 = value_11;
    if (value_11 < 0 && int_318360) {
        set_flash_property(row_alpha, &data_318170, "visible", 2u, 0);
        int_318360 = 0;
        int_31838c = 0;
        value_11 = int_2cc418;
        block_31837c = 0u;
    }
    current_selected_menu_row_4 = current_selected_menu_row;
    if (value_11 < 0) {
        scale_to_screen_pixels_2 = 0.0;
    } else {
        scale_to_screen_pixels_10 = AS(double, scale_to_screen_pixels(12.0));
        scale_to_screen_pixels_2 = AS(double, scale_to_screen_pixels(46.0)) * 4.0 + scale_to_screen_pixels_10;
    }
    value_13 = 0;
    scale_to_screen_pixels_11 = scale_to_screen_pixels_2;
    buffer_3[0] = 0x92000020F0LL;
    value_29 = 0x9200002120LL;
    buffer_3[1] = 0x9200002120LL;
    value_31 = 0x9200002150LL;
    buffer_3[2] = 0x9200002150LL;
    *(uint64 *)&scale_to_screen_pixels_10 = 0x9200002180LL;
    buffer_3[3] = 0x9200002180LL;
    text_8 = 0x92000021B0LL;
    buffer_3[4] = 0x92000021B0LL;
    while (value_13 != 5) {
        value_14 = buffer_3[value_13];
        if (AT(uint32, value_14, 24))
            set_flash_property(row_alpha, value_14, "visible", 2u, value_9);
        ++value_13;
    }
    if (description_panel_object) {
        picture_slot_buffer = get_picture_slot_buffer(3);
        set_flash_property(row_alpha, picture_slot_buffer + 64, "visible", 2u, value_9);
    }
    current_menu_page_number_2 = current_menu_page_number_3;
    if (!value_9 || !(*(uint64 *)0x92000021C8)) {
        pointer_2 = row_alpha;
        description_scroll_time = 0;
        draw_preview_window_frame(row_alpha, 0, 0.0);
        visible_row_height_count = get_visible_row_height_count(current_menu_page_number_2);
        draw_menu_panel_background(pointer_2, value_30, visible_row_height_count);
        return result;
    }
    if (LOW8(amount_8)) {
        is_row_in_listed_set_3 = is_row_in_listed_set(current_menu_page_number_3);
        current_selected_menu_row_2 = current_selected_menu_row_4;
        if (is_row_in_listed_set_3 || LOW8(amount_6) && is_special_wheel_category()) {
            bottom_free_position = get_bottom_free_position();
            value_15 = LOW8(amount_7);
        } else {
            value_15 = LOW8(amount_7);
            if (LOW8(row_alpha_2)) {
                if ((uint32)get_active_theme_id() == 52)
                    scale_to_screen_pixels_4 = AS(double, scale_to_screen_pixels(520.0));
                else
                    scale_to_screen_pixels_4 = *(double *)&menu_panel_width;
                LOW8(append_string_4[0]) = 0;
                buffer_5[0] = 0;
                amount_8 = scale_to_screen_pixels_4 + scale_to_screen_pixels_11;
                LOW32(row_alpha_2) = 1;
                goto LABEL_120;
            }
            LOW32(row_alpha_2) = 0;
            bottom_free_position = *(double *)&menu_panel_width * 0.5;
        }
        LOW8(append_string_4[0]) = 0;
        buffer_5[0] = 0;
        amount_8 = bottom_free_position + scale_to_screen_pixels_11;
        if (value_15) {
            mission_page_title = get_mission_page_title(217);
            copy_utf8_string(buffer_5, &text_8, mission_page_title);
        LABEL_81:
            text = pointer_23d080[*((uint8 *)&data_278410 + 24 * selected_mission_index + 18)];
        LABEL_82:
            text_2 = translate_text(text);
        LABEL_125:
            pointer_3 = append_string_4;
            pointer_4 = (int64 *)buffer_5;
            goto LABEL_126;
        }
        if (current_menu_page_number_2 == 31 && (uint32)is_row_in_listed_set(31)) {
            value_16 = 0;
            value_17 =
                *(int16 *)(item_name_offsets + 2LL * *(uint16 *)(sorted_item_indices +
                                                                 2 * (*(uint16 *)(brand_group_start_offsets + 2LL * selected_brand_group) +
                                                                      *(uint64 *)&current_selected_menu_row_2)));
            if (value_17 >= 0)
                value_16 = value_17 + item_name_strings;
            append_category_name(buffer_5, value_16);
        LABEL_124:
            text_2 = get_page_title(current_menu_page_number_2);
            goto LABEL_125;
        }
    LABEL_120:
        if ((uint32)get_menu_row((char **)current_menu_page_number_2, LOW_INT32(current_selected_menu_row_2), buffer_2, buffer_1)) {
            text_4 = translate_text(text_7);
            copy_utf8_string(buffer_5, &text_8, text_4);
        }
        if (LOW8(row_alpha_2))
            goto LABEL_128;
        if (!value_15)
            goto LABEL_124;
        goto LABEL_81;
    }
    active_theme_id = get_active_theme_id();
    current_selected_menu_row_3 = current_selected_menu_row_4;
    if (active_theme_id == 52)
        scale_to_screen_pixels_3 = AS(double, scale_to_screen_pixels(520.0));
    else
        scale_to_screen_pixels_3 = *(double *)&menu_panel_width;
    LOW8(append_string_4[0]) = 0;
    buffer_5[0] = 0;
    amount_8 = scale_to_screen_pixels_3 + scale_to_screen_pixels_11;
    switch (current_menu_page_number_2) {
    case 0x9Bu:
        if (shared_helper_state) {
            append_string_4[0] = AT(uint128, shared_helper_state, 48460);
            if (LOW8(append_string_4[0]))
                text_3 = translate_text("Scan with your phone");
            else
                text_3 = "Discord";
        } else {
            text_3 = "Discord";
        }
        pointer_3 = buffer_5;
        pointer_4 = &text_8;
        goto LABEL_127;
    case 0xAu:
        append_string(buffer_5, pointer_23e040[7 * *(uint64 *)&current_selected_menu_row_3]);
        if ((uint32)(LOW32(current_selected_menu_row_3) - 36) <= 0xFFFFFFFD) {
            append_number_2 = append_number(append_string_4, LOW16(pointer_23e040[7 * *(uint64 *)&current_selected_menu_row_3 + 3]));
            text_2 = translate_text(" frames   30 fps");
            pointer_3 = append_number_2;
            pointer_4 = (int64 *)buffer_5;
        LABEL_126:
            text_3 = text_2;
            goto LABEL_127;
        }
        text = "pulse";
        if (LOW32(current_selected_menu_row_3) == 34)
            text = "rotation";
        goto LABEL_82;
    case 7u:
        animation_entry = (uint32 *)get_animation_entry(LOW_INT32(current_selected_menu_row_3));
        animation_name = (uint8 *)lookup_animation_name(data_280980[*(uint64 *)&current_selected_menu_row_3], buffer_1);
        if (animation_name) {
            if (*animation_name)
                copy_label_text(buffer_5, animation_name);
            else
                append_hex_number(buffer_5, *animation_entry);
        } else {
            data_status_text = get_data_status_text(buffer_1[0]);
            copy_utf8_string(buffer_5, &text_8, data_status_text);
        }
        text_6 = translate_text("id ");
        utf8_string = copy_utf8_string(append_string_4, buffer_4, text_6);
        append_hex_number(utf8_string, *animation_entry);
        if (animation_entry[1])
            goto LABEL_128;
        text = "  (GFx blip, no texture)";
        goto LABEL_82;
    }
    catalog_entry = get_catalog_entry(LOW_INT32(current_selected_menu_row_3), buffer_1);
    if (!catalog_entry) {
        pointer_4 = &text_8;
        text_3 = "...";
        pointer_3 = buffer_5;
    LABEL_127:
        copy_utf8_string(pointer_3, pointer_4, text_3);
        goto LABEL_128;
    }
    copy_label_text(buffer_5, (int64)(catalog_entry + 1));
    append_number_3 = append_number(append_string_4, WORD2(buffer_1[0]));
    append_string_2 = append_string(append_number_3, "x");
    append_number_4 = append_number(append_string_2, HIGH16(buffer_1[0]));
    append_string_3 = append_string(append_number_4, "   ");
    append_string(append_string_3, *((uint8 **)&data_23bfd0 + 3 * open_vehicle_list_id + 1));
LABEL_128:
    amount_4 = *(double *)&description_scroll_time;
    amount_5 = amount_8 + *((double *)&menu_row_height + 1) + *(double *)&menu_bottom_margin;
    *(double *)&description_scroll_time = amount_5;
    active_theme_id_2 = get_active_theme_id();
    active_theme_id_3 = 1;
    if (active_theme_id_2 != 52)
        active_theme_id_3 = (uint32)get_active_theme_id() == 53;
    selected_theme_id = get_selected_theme_id();
    effective_theme_index = (uint32)get_effective_theme_index(selected_theme_id);
    value_18 = 0x3FDFFFFFBFFFF98DLL;
    value_19 = 0;
    value_20 = _bittest64(&value_18, effective_theme_index);
    draw_preview_window_frame_2 = draw_preview_window_frame(row_alpha, !active_theme_id_3, amount_8);
    *(double *)&value_21 = 0.0;
    current_selected_menu_row_4 = 0.0;
    if (!active_theme_id_3)
        *(double *)&value_21 = 1.0;
    scale_to_screen_pixels_5 = 0.0;
    if (!draw_preview_window_frame_2)
        scale_to_screen_pixels_5 = *(double *)&value_21;
    scale_to_screen_pixels_11 = scale_to_screen_pixels_5;
    if (active_theme_id_2 == 52) {
        scale_to_screen_pixels_6 = AS(double, scale_to_screen_pixels(38.0));
        scale_to_screen_pixels_5 = scale_to_screen_pixels_11;
        current_selected_menu_row_4 = scale_to_screen_pixels_6;
    }
    style_flash_text_box((int64)row_alpha, 0x92000020F0LL, 0, *(double *)&menu_left_edge, *(double *)&menu_footer_height,
                         *(double *)&menu_panel_width, *((double *)&menu_row_height + 1), scale_to_screen_pixels_5);
    amount_1 = *(double *)&menu_footer_height;
    if (!active_theme_id_3)
        amount_1 = *(double *)&menu_footer_height + *((double *)&menu_row_height + 1);
    LOW8(value_19) = value_20;
    amount_7 = amount_1;
    if (active_theme_id_3)
        current_description_scroll_time = description_scroll_time;
    else
        *(double *)&current_description_scroll_time = amount_8;
    row_alpha_2 = *(double *)&current_description_scroll_time;
    amount_3 = *(double *)&menu_left_edge;
    amount_6 = *(double *)&menu_panel_width;
    shifted_accent_color = get_shifted_accent_color(27);
    if (active_theme_id_2 == 52) {
        theme_opacity = 0.93;
    } else if (is_emote_wheel_open && (*(uint64 *)0x92000008A0) && (*(uint64 *)GAME_A7DF5A0) != GAME_90F0C10 ||
               (uint32)get_active_theme_id()) {
        theme_opacity = get_theme_opacity(27);
    } else {
        theme_opacity = 0.95;
    }
    value_22 = 8 * value_19 + 12;
    pointer_5 = row_alpha;
    style_flash_text_box(row_alpha, value_31, shifted_accent_color, amount_3, amount_7, amount_6, row_alpha_2, theme_opacity);
    style_flash_text_box((int64)pointer_5, *(int64 *)&scale_to_screen_pixels_10, 0, *(double *)&menu_left_edge,
                         *(double *)&menu_footer_height + *((double *)&menu_row_height + 1) + amount_8, *(double *)&menu_panel_width,
                         *(double *)&menu_bottom_margin, scale_to_screen_pixels_11);
    if (description_panel_object) {
        effective_theme_index_2 = effective_theme_index;
        value_23 = value_22;
        value_24 = 1LL << effective_theme_index_2;
        theme_font_index = get_theme_font_index(2);
        value_25 = theme_font_index == 3;
        scale_to_screen_pixels_11 = *((double *)&menu_row_height + 1);
        text_line_height = get_text_line_height(theme_font_index);
        amount_2 = menu_widgets_data_2425c0[value_25];
        *(double *)&value_31 = text_line_height;
        scale_to_screen_pixels_10 = amount_2;
        scale_to_screen_pixels_7 = scale_to_screen_pixels_11;
        if (amount_4 != amount_5) {
            clear_dirty_tiles(&description_panel_object, 0, menu_widgets_int_3183a4);
            scale_to_screen_pixels_7 = *((double *)&menu_row_height + 1);
        }
        scale_to_screen_pixels_11 = scale_to_screen_pixels_11 + amount_8;
        begin_bitmap_drawing(&description_panel_object, 0.0, scale_to_screen_pixels_7);
        value_26 = 2 * ((value_24 & 0x3FDFFFFFBFFFF98DLL) != 0);
        scale_to_screen_pixels_8 = AS(double, scale_to_screen_pixels(10.0));
        value_22 = value_23;
        if ((uint32)draw_software_text_line(&description_panel_object, value_26, buffer_5, value_23, active_theme_id_2 != 52,
                                            current_selected_menu_row_4 + scale_to_screen_pixels_8,
                                            *(double *)&menu_panel_width - current_selected_menu_row_4 - scale_to_screen_pixels_8, 0.0,
                                            *((double *)&menu_row_height + 1), AS(vec_f4, *(double *)&value_31), scale_to_screen_pixels_10))
            buffer_5[0] = 0;
        blend_drawing_target();
        begin_bitmap_drawing(&description_panel_object, scale_to_screen_pixels_11, *(double *)&menu_bottom_margin);
        scale_to_screen_pixels_9 = AS(double, scale_to_screen_pixels(10.0));
        if ((uint32)draw_software_text_line(&description_panel_object, 1, append_string_4, value_23, active_theme_id_2 != 52,
                                            current_selected_menu_row_4 + scale_to_screen_pixels_9,
                                            *(double *)&menu_panel_width - current_selected_menu_row_4 - scale_to_screen_pixels_9,
                                            scale_to_screen_pixels_11, *(double *)&menu_bottom_margin,
                                            AS(vec_f4, *(double *)&value_31 * 0.85), scale_to_screen_pixels_10))
            LOW8(append_string_4[0]) = 0;
        blend_drawing_target();
    }
    text_5 = "left";
    if (active_theme_id_2 != 52)
        text_5 = "center";
    *(double *)&value_31 = current_selected_menu_row_4 + *(double *)&menu_left_edge;
    scale_to_screen_pixels_10 = -2.0;
    row_alpha_2 = current_selected_menu_row_4 * -2.0 + *(double *)&menu_panel_width;
    scale_to_screen_pixels_11 = *(double *)&menu_footer_height;
    amount_7 = *((double *)&menu_row_height + 1);
    theme_settings_block = get_theme_settings_block()[4];
    scale_to_pixel_int_2 = scale_to_pixel_int(*(double *)&menu_border_thickness);
    pointer_6 = row_alpha;
    draw_text_shrunk_to_fit(row_alpha, value_29, text_5, theme_settings_block, scale_to_pixel_int_2, value_22, *(double *)&value_31,
                            row_alpha_2, scale_to_screen_pixels_11, amount_7);
    *(double *)&value_29 = current_selected_menu_row_4 + *(double *)&menu_left_edge;
    scale_to_screen_pixels_10 = current_selected_menu_row_4 * scale_to_screen_pixels_10 + *(double *)&menu_panel_width;
    amount_8 = *(double *)&menu_footer_height + *((double *)&menu_row_height + 1) + amount_8;
    current_selected_menu_row_4 = *(double *)&menu_bottom_margin;
    theme_settings_block_2 = get_theme_settings_block()[3];
    scale_to_pixel_int_3 = scale_to_pixel_int(34.0);
    draw_text_shrunk_to_fit(pointer_6, text_8, text_5, theme_settings_block_2, scale_to_pixel_int_3, value_22, *(double *)&value_29,
                            scale_to_screen_pixels_10, amount_8, current_selected_menu_row_4);
    visible_row_height_count_2 = get_visible_row_height_count(current_menu_page_number_3);
    draw_menu_panel_background(pointer_6, value_30, visible_row_height_count_2);
    return result;
}

extern Vec256 ymmword_31D628;
extern Vec256 ymmword_31D688;
extern Vec256 ymmword_31D658;

// Probably: draws small Enable or Disable boxes beside grid style pages.
char draw_status_badges(int64 arg_1, int arg_2) {
    int active_theme_id, visible_row_height_count, menu_row, active_theme_id_2, value_5, value_6, visible_row_height_count_2,
        active_theme_id_3, page_row_count, value_7, value_8, value_9, value_11, current_selected_menu_row;
    int value_14, active_theme_id_4, value_17, page_row_count_2, visible_row_height_count_4, active_theme_id_5;
    bool value_1, value_2, value_3, value_12;
    float amount_1;
    int value_4;
    uint32 scale_to_pixel_int_2, shifted_accent_color, scale_to_pixel_int_3, shifted_accent_color_2, value_10, value_13,
        shifted_accent_color_3, shifted_accent_color_4, shifted_accent_color_5, shifted_accent_color_6, shifted_accent_color_7;
    double scale_to_screen_pixels_2, amount_2, amount_3, amount_4, scale_to_screen_pixels_3, amount_5, amount_6, amount_7,
        scale_to_screen_pixels_4, theme_opacity, amount_8, amount_9, amount_10, scale_to_screen_pixels_5;
    double amount_11, scale_to_screen_pixels_6, amount_12, amount_13, amount_14, amount_15, amount_16, scale_to_screen_pixels_7, amount_17,
        visible_row_height_count_3, shifted_accent_color_8, amount_18, amount_19, shifted_accent_color_9;
    double shifted_accent_color_10, amount_20, scale_to_screen_pixels_8, amount_21, row_top_position;
    int64 row_label_object, value_15, row_alpha, value_16, row_alpha_2;
    uint8 *text;
    char *text_2;
    uint8 *text_3;
    uint8 *append_plain_text_2;
    uint8 *append_plain_text_3;
    char *format_hex_color_2;
    uint32 *theme_settings_block;
    uint8 buffer_1[192];
    uint64 append_plain_text_4[50];
    uint8 buffer_2[9];
    uint8 buffer_3[8];
    uint8 *text_4;
    uint32 *pointer_1;
    uint64 *pointer_2;

    row_alpha_2 = arg_1;
    active_theme_id = get_active_theme_id();
    active_theme_id_5 = active_theme_id;
    if (arg_2 && (active_theme_id = is_grid_page_kind(active_theme_id)) != 0) {
        active_theme_id = is_new_menu_style_active();
        value_1 = active_theme_id == 0;
    } else {
        value_1 = 0;
    }
    if (!value_1 && !menu_widgets_int_31d6b8)
        return active_theme_id;
    if (menu_widgets_long_31d620 != (*(uint64 *)0x9200001008)) {
        menu_widgets_long_31d620 = (*(uint64 *)0x9200001008);
        *(uint128 *)ymmword_31D628.m256_f32 = 0u;
        *(uint128 *)ymmword_31D658.m256_f32 = 0u;
        *(uint128 *)ymmword_31D688.m256_f32 = 0u;
        *(uint128 *)&ymmword_31D628.m256_f32[4] = 0u;
        data_31d648 = 0u;
        *(uint128 *)&ymmword_31D658.m256_f32[4] = 0u;
        data_31d678 = 0u;
        *(uint128 *)&ymmword_31D688.m256_f32[4] = 0u;
        data_31d6a8 = 0u;
    }
    menu_widgets_int_31d6b8 = value_1;
    if (value_1 && is_theme_57_or_61(active_theme_id_5)) {
        amount_1 = ymmword_31D688.m256_f32[6];
        value_2 = (*(uint64 *)0x9200000890) != 0;
        if ((*(uint64 *)0x9200000890) == 0 || LOW32(ymmword_31D688.m256_f32[6]) != 0)
            goto LABEL_15;
        call_flash_on_stage(row_alpha_2, &menu_widgets_block_31d688);
        value_2 = 1;
    } else {
        value_2 = 0;
    }
    amount_1 = ymmword_31D688.m256_f32[6];
LABEL_15:
    if (amount_1 != 0.0)
        set_flash_property(row_alpha_2, &menu_widgets_block_31d688, "visible", 2u, value_2);
    active_theme_id = LOW32(ymmword_31D628.m256_f32[6]);
    if (LOW32(ymmword_31D628.m256_f32[6]) == 0 && value_1) {
        if (!(*(uint64 *)0x9200002078))
            goto LABEL_22;
        ensure_shape_layer(row_alpha_2, (double *)ymmword_31D628.m256_f32, &menu_widgets_block_31d658, 0x9200002060LL);
        active_theme_id = LOW32(ymmword_31D628.m256_f32[6]);
    }
    if (active_theme_id)
        LOW8(active_theme_id) = set_flash_property(row_alpha_2, &menu_widgets_block_31d628, "visible", 2u, value_1);
LABEL_22:
    if (value_1) {
        visible_row_height_count = get_visible_row_height_count((uint32)menu_page_number);
        LOW8(active_theme_id) = LOW32(ymmword_31D688.m256_f32[6]) != 0;
        if (LOW32(ymmword_31D688.m256_f32[6]) != 0 && value_2) {
            visible_row_height_count_4 = visible_row_height_count;
            LOW8(append_plain_text_4[0]) = 0;
            menu_row = get_menu_row((char **)(uint32)menu_page_number, selected_menu_row, buffer_3, buffer_1);
            active_theme_id_2 = active_theme_id_5;
            if (menu_row) {
                text = translate_text(text_4);
                if (buffer_3[0] == 2 && pointer_1 != 0) {
                    text_2 = "Disable";
                    if (!*pointer_1)
                        text_2 = "Enable";
                    text_3 = translate_text(text_2);
                    append_plain_text_2 = append_plain_text(append_plain_text_4, &amount_8, text_3);
                    append_plain_text_3 = append_plain_text(append_plain_text_2, &amount_8, " ");
                    append_plain_text(append_plain_text_3, &amount_8, text);
                } else if (buffer_3[0] != 4 || value_16) {
                    build_option_help_values(append_plain_text_4, &amount_8, buffer_3);
                }
                if (!LOW8(append_plain_text_4[0]))
                    append_plain_text(append_plain_text_4, &amount_8, text);
            }
            value_17 = 0;
            value_3 = active_theme_id_2 == 61;
            value_4 = active_theme_id_2 == 61;
            value_5 = 40;
            if (value_3)
                value_5 = 74;
            scale_to_pixel_int_2 = scale_to_pixel_int((double)(value_4 ^ 0x1Fu));
            scale_to_screen_pixels_8 = AS(Vec128, scale_to_screen_pixels((double)value_5)).m128d_f64[0];
            amount_21 = *(double *)&screen_stage_height - scale_to_screen_pixels_8;
            scale_to_screen_pixels_2 = AS(Vec128, scale_to_screen_pixels(20.0)).m128d_f64[0];
            pointer_2 = append_plain_text_4;
            amount_21 = amount_21 - scale_to_screen_pixels_2;
            shifted_accent_color = get_shifted_accent_color(34);
            format_hex_color_2 = format_hex_color_1b9a5a(shifted_accent_color);
            append_string(buffer_2, format_hex_color_2);
            value_6 = row_alpha_2;
            wrap_next_text_line(row_alpha_2, &menu_widgets_block_31d688, scale_to_pixel_int_2, &pointer_2, &value_17, 1, amount_21 + -5.0);
            visible_row_height_count_2 = visible_row_height_count_4;
            scale_to_screen_pixels_8 = scale_to_screen_pixels_8 + *(double *)&screen_stage_width;
            row_top_position = get_row_top_position(visible_row_height_count_4) + *(double *)&menu_stage_scale;
            row_top_position = AS(Vec128, scale_to_screen_pixels(14.0)).m128d_f64[0] + row_top_position;
            *(uint64 *)&amount_18 = *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(80.0));
            theme_settings_block = get_theme_settings_block();
            scale_to_pixel_int_3 = scale_to_pixel_int_2;
            visible_row_height_count = visible_row_height_count_2;
            ((void (*)())draw_text_shrunk_to_fit)(value_6, (uint32)&menu_widgets_block_31d688, "left", theme_settings_block[4],
                                                  scale_to_pixel_int_3, 23, &amount_8);
        }
        if (LOW32(ymmword_31D658.m256_f32[6])) {
            invoke_flash_method(row_alpha_2, &menu_widgets_block_31d658, "clear", 0, 0);
            active_theme_id_3 = active_theme_id_5;
            if (active_theme_id_5 == 59) {
                amount_18 = 0.25;
                if ((*(uint64 *)0x9200000894) != 0 && visible_row_height_count >= 2) {
                    row_top_position = *(double *)&screen_stage_width;
                    *(uint64 *)&shifted_accent_color_10 = *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(21.0));
                    amount_20 = *(double *)&menu_first_row_position;
                    *(uint64 *)&amount_19 = *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(39.0));
                    visible_row_height_count_3 = (double)visible_row_height_count;
                    amount_21 = *((double *)&menu_row_height + 1);
                    shifted_accent_color_9 =
                        (double)visible_row_height_count * amount_21 - AS(Vec128, scale_to_screen_pixels(78.0)).m128d_f64[0];
                    *(uint64 *)&scale_to_screen_pixels_8 = *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(10.0));
                    page_row_count = get_page_row_count(menu_page_number);
                    value_7 = page_row_count - visible_row_height_count;
                    if (shifted_accent_color_9 > scale_to_screen_pixels_8 + scale_to_screen_pixels_8 &&
                        page_row_count > visible_row_height_count) {
                        page_row_count_2 = page_row_count;
                        visible_row_height_count_4 = visible_row_height_count;
                        row_top_position = shifted_accent_color_10 + row_top_position;
                        shifted_accent_color_8 = amount_19 + amount_20;
                        *(uint64 *)&amount_21 = *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(4.0));
                        shifted_accent_color_2 = get_shifted_accent_color(20);
                        set_line_style(row_alpha_2, &menu_widgets_block_31d658, amount_21, 0.6, shifted_accent_color_2);
                        shifted_accent_color_10 = shifted_accent_color_8 - scale_to_screen_pixels_8;
                        amount_20 = row_top_position - scale_to_screen_pixels_8;
                        amount_19 = row_top_position + scale_to_screen_pixels_8;
                        amount_17 = scale_to_screen_pixels_8 + shifted_accent_color_8 + shifted_accent_color_9;
                        value_8 = -1;
                        amount_2 = -1.0;
                        while (value_8 < 2) {
                            amount_3 = shifted_accent_color_10;
                            if (value_8 >= 0)
                                amount_3 = amount_17;
                            amount_21 = amount_2;
                            *(double *)append_plain_text_4 = amount_20;
                            *(double *)&append_plain_text_4[1] = amount_3;
                            *(double *)&append_plain_text_4[2] = row_top_position;
                            *(double *)&append_plain_text_4[3] = amount_2 * scale_to_screen_pixels_8 + amount_3;
                            *(double *)&append_plain_text_4[4] = amount_19;
                            *(double *)&append_plain_text_4[5] = amount_3;
                            trace_polygon(row_alpha_2, &menu_widgets_block_31d658, append_plain_text_4, 3);
                            value_8 += 2;
                            amount_2 = amount_21 + 2.0;
                        }
                        *(uint64 *)&amount_21 = *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(3.0));
                        shifted_accent_color_5 = get_shifted_accent_color(10);
                        row_alpha = row_alpha_2;
                        set_line_style(row_alpha_2, &menu_widgets_block_31d658, amount_21, 0.8, shifted_accent_color_5);
                        add_round_rect_to_shape(row_alpha, &menu_widgets_block_31d658, scale_to_screen_pixels_8 * -0.7 + row_top_position,
                                                shifted_accent_color_8, scale_to_screen_pixels_8 * 1.4, shifted_accent_color_9,
                                                scale_to_screen_pixels_8);
                        set_line_style(row_alpha, &menu_widgets_block_31d658, 0.0, 0.0, 0);
                        shifted_accent_color_6 = get_shifted_accent_color(28);
                        theme_opacity = get_theme_opacity(28);
                        draw_pill(theme_opacity, row_top_position - scale_to_screen_pixels_8 * 0.5, shifted_accent_color_8,
                                  scale_to_screen_pixels_8, shifted_accent_color_9, row_alpha, &menu_widgets_block_31d658,
                                  shifted_accent_color_6);
                        amount_21 = shifted_accent_color_9 - scale_to_screen_pixels_8;
                        shifted_accent_color_10 =
                            (shifted_accent_color_9 - scale_to_screen_pixels_8) * visible_row_height_count_3 / (double)page_row_count_2;
                        shifted_accent_color_7 = get_shifted_accent_color(11);
                        draw_pill(1.0, scale_to_screen_pixels_8 * -0.33 + row_top_position,
                                  scale_to_screen_pixels_8 * 0.5 + shifted_accent_color_8 +
                                      (amount_21 - shifted_accent_color_10) * (double)menu_scroll_top_index / (double)value_7,
                                  scale_to_screen_pixels_8 * 0.66, shifted_accent_color_10, row_alpha, (int64)&menu_widgets_block_31d658,
                                  shifted_accent_color_7);
                        active_theme_id_3 = active_theme_id_5;
                        visible_row_height_count = visible_row_height_count_4;
                    }
                }
            } else {
                amount_18 = 0.17;
            }
            value_9 = 25;
            if (active_theme_id_3 == 61)
                value_9 = 37;
            LOW32(shifted_accent_color_10) = value_9;
            if (active_theme_id_3 == 57)
                amount_18 = 0.1;
            value_10 = 0;
            active_theme_id = visible_row_height_count >> 31;
            amount_21 = 0.0;
            value_11 = visible_row_height_count & ~(visible_row_height_count >> 31);
            LOW32(amount_19) = active_theme_id_5 | 4;
            while (1) {
                if (value_11 == value_10)
                    return active_theme_id;
                active_theme_id =
                    get_menu_row((char **)(uint32)menu_page_number, value_10 + menu_scroll_top_index, buffer_1, append_plain_text_4);
                if (active_theme_id) {
                    value_12 = active_theme_id_5 == 57;
                    scale_to_screen_pixels_8 = *((double *)&menu_row_height + 1);
                    row_top_position = *((double *)&menu_row_height + 1) * amount_21 + *(double *)&menu_first_row_position;
                    scale_to_screen_pixels_8 = scale_to_screen_pixels_8 * 0.5 + row_top_position - get_style_offset(value_10) +
                                               *(double *)&list_scroll_animation_offset;
                    current_selected_menu_row = selected_menu_row;
                    LOW8(active_theme_id) = buffer_1[0];
                    value_13 = value_10 + menu_scroll_top_index;
                    if (value_12 && buffer_1[0] == 6) {
                        amount_4 = *(double *)&screen_stage_width + *(double *)&menu_side_padding;
                        row_top_position = *(double *)&screen_stage_width + *(double *)&menu_side_padding;
                        row_label_object = get_row_label_object(value_10);
                        get_flash_number_member(row_alpha_2, row_label_object, "textWidth");
                        row_top_position = amount_4 + row_top_position;
                        scale_to_screen_pixels_3 = AS(Vec128, scale_to_screen_pixels(22.0)).m128d_f64[0] + row_top_position;
                        if (*(double *)&menu_right_edge > scale_to_screen_pixels_3) {
                            row_top_position = scale_to_screen_pixels_3;
                            amount_20 = *(double *)&menu_right_edge;
                            shifted_accent_color_3 = get_shifted_accent_color(8);
                            amount_20 = amount_20 - row_top_position;
                            *(uint64 *)&amount_5 = *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(2.0));
                            draw_filled_rect(row_alpha_2, &menu_widgets_block_31d658, shifted_accent_color_3, 0.5, row_top_position,
                                             scale_to_screen_pixels_8, amount_20, amount_5);
                        }
                        LOW8(active_theme_id) = buffer_1[0];
                    }
                    if ((uint8)active_theme_id == 1) {
                        value_14 = value_11;
                        active_theme_id_4 = active_theme_id_5;
                        value_15 = 37;
                        if (active_theme_id_5 != 59)
                            value_15 = LOW32(shifted_accent_color_10);
                        if (value_13 != current_selected_menu_row)
                            value_15 = 37;
                        shifted_accent_color_4 = get_shifted_accent_color(value_15);
                        row_top_position = *(double *)&menu_right_edge;
                        amount_6 = row_top_position - AS(Vec128, scale_to_screen_pixels(2.0)).m128d_f64[0];
                        amount_7 = amount_18 * *((double *)&menu_row_height + 1);
                        if (active_theme_id_4 == 59) {
                            row_top_position = amount_6;
                            amount_20 = amount_18 * *((double *)&menu_row_height + 1);
                            scale_to_screen_pixels_4 = AS(Vec128, scale_to_screen_pixels(28.0)).m128d_f64[0];
                            amount_7 = amount_20;
                            amount_6 = row_top_position - scale_to_screen_pixels_4;
                        } else if (LOW32(amount_19) == 61) {
                            amount_8 = amount_7 * -1.35 + amount_6;
                            amount_9 = scale_to_screen_pixels_8 - amount_7;
                            amount_10 = amount_6;
                            scale_to_screen_pixels_5 = scale_to_screen_pixels_8;
                            amount_11 = amount_8;
                            scale_to_screen_pixels_6 = scale_to_screen_pixels_8 + amount_7;
                            LOW8(active_theme_id) =
                                fill_polygon(row_alpha_2, &menu_widgets_block_31d658, 1.0, shifted_accent_color_4, &amount_8, 3u);
                            value_11 = value_14;
                            goto LABEL_68;
                        }
                        value_11 = value_14;
                        amount_8 = amount_6 - amount_7 - amount_7 * 0.57;
                        amount_9 = scale_to_screen_pixels_8 - amount_7;
                        amount_10 = amount_6 - amount_7;
                        scale_to_screen_pixels_5 = scale_to_screen_pixels_8 - amount_7;
                        amount_11 = amount_6;
                        scale_to_screen_pixels_6 = scale_to_screen_pixels_8;
                        amount_12 = amount_6 - amount_7;
                        amount_13 = scale_to_screen_pixels_8 + amount_7;
                        amount_14 = amount_8;
                        amount_15 = scale_to_screen_pixels_8 + amount_7;
                        amount_16 = amount_6 - amount_7 * 0.57;
                        scale_to_screen_pixels_7 = scale_to_screen_pixels_8;
                        LOW8(active_theme_id) =
                            fill_polygon(row_alpha_2, &menu_widgets_block_31d658, 1.0, shifted_accent_color_4, &amount_8, 6u);
                    }
                }
            LABEL_68:
                ++value_10;
                amount_21 = amount_21 + 1.0;
            }
        }
    }
    return active_theme_id;
}

// Draws list pages as cards with pictures, loading and unloading their images.
void draw_picture_grid(int64 arg_1, int arg_2) {
    int64 row_alpha, value_3, value_4, value_5, value_8, value_9, text, value_11, value_16, row_alpha_2, row_alpha_3, row_alpha_4, value_18,
        value_19;
    int64 value_23, row_alpha_6, value_24, row_alpha_8, text_2, value_25, text_3, text_4, value_28, value_30, text_5, k, value_32, value_33;
    int64 m256i_i64, current_menu_scroll_top_index, value_35, text_6, row_alpha_9;
    int visible_row_height_count, value_1, value_2, selected_theme_id, selected_theme_id_2, is_new_menu_style_active_2, selected_theme_id_3,
        value_6, wrapped_row_index, selected_theme_id_5, selected_theme_id_6, active_theme_id, current_menu_content_width, flash_member;
    int value_12, value_13, i, value_17, shifted_accent_color_2, value_20, current_grid_item_count, value_21, value_22, active_theme_id_2,
        j, active_theme_id_3, is_theme_effect_enabled_2, selected_theme_id_9;
    int is_theme_effect_enabled_4, selected_theme_id_10, selected_theme_id_11, selected_theme_id_12, active_theme_id_4, value_37,
        current_clock_gettime_function_2, visible_row_height_count_2;
    double amount_1, amount_2, amount_3, amount_4, drawn_row_count, amount_5, amount_6, row_top_position, amount_7, amount_8, amount_9,
        drawn_row_count_2, row_top_position_2, style_offset;
    double amount_10, amount_11, amount_12, amount_13, amount_14, row_top_position_3, row_alpha_5, row_alpha_7, style_offset_2, amount_15,
        amount_16, amount_17, amount_18, amount_19;
    double scale_to_screen_pixels_2, amount_20, amount_21, row_top_position_4, drawn_row_count_3, amount_22, row_top_position_5,
        drawn_row_count_4, row_top_position_6, amount_23, amount_24, amount_25, amount_26, amount_27;
    double amount_28, amount_29, amount_30, amount_31, amount_32, drawn_row_count_5, row_top_position_7;
    char value_7, value_29;
    uint32 selected_theme_id_4, mix_colors_2, selected_theme_id_7, value_15, shifted_accent_color, mix_colors_3, current_menu_page_number,
        selected_theme_id_8, is_theme_effect_enabled_3, value_34, value_36, shifted_accent_color_3, current_menu_page_number_2;
    uint64 effective_theme_index, effective_theme_index_2;
    bool value_10, value_14, value_31;
    int128 wide_1, wide_2, wide_3, wide_4, current_menu_header_height, current_menu_content_width_2;
    Vec128 vector_1, vector_2, vector_5;
    int8 value_26;
    uint8 value_27;
    Vec256 vector_3, vector_4;
    Vec256 *pointer_1;
    uint64 *current_clock_gettime_function;
    int8 *pointer_2;
    Vec256 *pointer_3;
    char *text_1;
    uint32 *pointer_4;
    Vec256 *pointer_5;
    Vec256 *pointer_6;
    Vec256 *pointer_7;
    Vec256 *pointer_8;
    int8 *pointer_9;
    int8 *pointer_10;
    char buffer_1[192];
    char buffer_2[16];
    uint32 *pointer_11;
    Vec256 *pointer_12;
    int8 *pointer_13;
    Vec256 *pointer_14;

    pointer_1 = (Vec256 *)(*(uint64 *)0x9200000800);
    if (!(*(uint64 *)0x9200000800) || *(_QWORD *)((*(uint64 *)0x9200000800)) != 0x314E4F4349584647LL)
        return;
    row_alpha = arg_1;
    current_menu_scroll_top_index = (uint32)menu_scroll_top_index;
    current_menu_page_number_2 = menu_page_number;
    visible_row_height_count_2 = get_visible_row_height_count((uint32)menu_page_number);
    pointer_14 = pointer_1;
    wide_4 = 0u;
    memset(&vector_4, 0, 26);
    memset(&vector_3, 0, sizeof(vector_3));
    if (arg_2) {
        if ((uint32)get_selected_theme_id() == 55) {
            visible_row_height_count = visible_row_height_count_2;
            if (!is_menu_in_alternate_style && (*(uint64 *)0x92000008A4)) {
                current_clock_gettime_function = &clock_gettime_function;
                LOW8(current_clock_gettime_function) = clock_gettime_function != 0;
                current_clock_gettime_function_2 = (int)current_clock_gettime_function;
                goto LABEL_11;
            }
        } else {
            visible_row_height_count = visible_row_height_count_2;
        }
        current_clock_gettime_function_2 = 0;
    LABEL_11:
        selected_theme_id = get_selected_theme_id();
        if (is_grid_page_kind(selected_theme_id) || (uint32)get_selected_theme_id() == 34 ||
            (selected_theme_id_2 = get_selected_theme_id(), is_picture_theme_index(selected_theme_id_2)) ||
            (uint32)get_selected_theme_id() == 50) {
            if ((uint32)is_theme_effect_enabled(0) || (uint32)is_theme_effect_enabled(1)) {
                is_new_menu_style_active_2 = is_new_menu_style_active();
                row_top_position_7 = *(double *)&screen_stage_width;
                if (is_new_menu_style_active_2) {
                    amount_1 = 402.0;
                    if ((uint32)get_selected_theme_id() != 55)
                        amount_1 = 420.0;
                    row_top_position_7 = row_top_position_7 - AS(Vec128, scale_to_screen_pixels(amount_1)).m128d_f64[0];
                    selected_theme_id_3 = get_selected_theme_id();
                    *(uint64 *)&current_menu_content_width_2 =
                        *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(data_240f30[selected_theme_id_3 == 55]));
                    amount_2 = 402.0;
                    if ((uint32)get_selected_theme_id() != 55)
                        amount_2 = 420.0;
                    row_top_position_7 = row_top_position_7 - *(double *)&current_menu_content_width_2;
                    *(uint64 *)&current_menu_content_width_2 = *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(amount_2));
                    drawn_row_count_5 = *((double *)&screen_stage_width + 1);
                    if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style)
                        *(uint64 *)&amount_3 = *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(137.0));
                    else
                        amount_3 = *(double *)&menu_row_height;
                    amount_4 = *(double *)&current_menu_content_width_2;
                    drawn_row_count = drawn_row_count_5;
                } else {
                    amount_4 = *(double *)&screen_stage_height;
                    drawn_row_count = *((double *)&screen_stage_width + 1);
                    amount_3 = *(double *)&menu_row_height;
                }
                *(double *)&current_menu_content_width_2 = amount_4;
                draw_clip_mask(arg_1, 1u, (int64)pointer_1[17].m256i_i64, row_top_position_7, drawn_row_count, amount_4,
                               amount_3 + *(double *)&menu_content_width, *(double *)&menu_content_width);
                if (is_new_menu_style_active_2) {
                    if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style) {
                        if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style) {
                            drawn_row_count_5 = *((double *)&screen_stage_width + 1);
                            if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style)
                                *(uint64 *)&amount_22 = *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(137.0));
                            else
                                amount_22 = *(double *)&menu_row_height;
                            amount_15 = amount_22 + drawn_row_count_5;
                        } else {
                            amount_15 = *(double *)&menu_top_position;
                        }
                        drawn_row_count_5 = amount_15;
                        if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style) {
                            *(uint64 *)&amount_16 = *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(61.0));
                        } else if ((uint32)get_active_theme_id() == 48) {
                            amount_16 = *((double *)&menu_row_height + 1);
                        } else {
                            active_theme_id_3 = get_active_theme_id();
                            amount_16 = *(double *)&menu_header_height;
                            if (active_theme_id_3 == 51) {
                                vector_5.m128d_f64[0] = amount_16 - AS(Vec128, scale_to_screen_pixels(2.0)).m128d_f64[0];
                                amount_16 = vector_5.m128d_f64[0];
                            }
                        }
                        amount_5 = amount_16 + drawn_row_count_5;
                    } else {
                        amount_5 = *(double *)&menu_first_row_position;
                    }
                    drawn_row_count_5 = (double)(int)get_drawn_row_count() * *((double *)&menu_row_height + 1) + amount_5;
                    if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style)
                        amount_6 = 0.0;
                    else
                        amount_6 = *(double *)&menu_row_top_offset;
                    row_top_position = amount_6 + drawn_row_count_5;
                } else {
                    row_top_position = get_row_top_position(visible_row_height_count_2);
                }
                amount_7 = *(double *)&current_menu_content_width_2;
                amount_8 = *(double *)&menu_content_width;
                amount_9 = *(double *)&menu_content_width + *(double *)&menu_stage_scale;
                drawn_row_count_2 = row_top_position - *(double *)&menu_content_width;
                row_top_position_2 = row_top_position_7;
                value_3 = (int64)&pointer_1[18].m256i_i64[2];
                goto LABEL_37;
            }
            goto LABEL_38;
        }
        *(double *)&current_menu_content_width_2 = *(double *)&menu_row_height * 0.0009765625;
        amount_17 = *(double *)&menu_row_height * 0.0009765625;
        selected_theme_id_8 = get_selected_theme_id();
        value_31 = 1;
        if (!(*(uint64 *)0x9200000888)) {
            value_31 = (selected_theme_id_8 > 0x30 || (value_32 = 0x1000100000001LL, !_bittest64(&value_32, selected_theme_id_8))) &&
                       !(uint32)is_theme_excluded(selected_theme_id_8) && data_2c0380[18 * selected_theme_id_8 - 9] == 0;
            amount_17 = *(double *)&current_menu_content_width_2;
        }
        value_33 = 0;
        drawn_row_count_5 = amount_17 * 2048.0;
        vector_5.m128d_f64[0] = amount_17 * 1024.0;
        while (1) {
            if (value_33) {
                if (value_33 == 2) {
                    if ((uint32)is_new_menu_style_active() && ((uint32)get_selected_theme_id() != 55 || is_menu_in_alternate_style)) {
                        m256i_i64 = (int64)pointer_1[17].m256i_i64;
                        if ((uint32)is_picture_feature_enabled(0)) {
                            row_top_position_7 = *(double *)&screen_stage_width;
                            amount_19 = 402.0;
                            if ((uint32)get_selected_theme_id() != 55)
                                amount_19 = 420.0;
                            scale_to_screen_pixels_2 = AS(Vec128, scale_to_screen_pixels(amount_19)).m128d_f64[0];
                            *(double *)&current_menu_content_width_2 = row_top_position_7 - scale_to_screen_pixels_2;
                            selected_theme_id_9 = get_selected_theme_id();
                            *(uint64 *)&drawn_row_count_5 =
                                *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(data_240f30[selected_theme_id_9 == 55]));
                            row_top_position_7 = *((double *)&screen_stage_width + 1);
                            amount_20 = 402.0;
                            if ((uint32)get_selected_theme_id() != 55)
                                amount_20 = 420.0;
                            *(double *)&current_menu_content_width_2 = *(double *)&current_menu_content_width_2 - drawn_row_count_5;
                            *(uint64 *)&amount_21 = *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(amount_20));
                            row_top_position_4 = *(double *)&current_menu_content_width_2;
                            drawn_row_count_3 = row_top_position_7;
                        LABEL_194:
                            draw_clip_mask(arg_1, 1u, m256i_i64, row_top_position_4, drawn_row_count_3, amount_21,
                                           *(double *)&menu_content_width + *(double *)&menu_row_height, *(double *)&menu_content_width);
                            row_top_position_5 = get_row_top_position(visible_row_height_count_2);
                            drawn_row_count_4 = *(double *)&menu_stage_scale;
                            row_top_position_6 = row_top_position_5;
                            row_top_position_7 = row_top_position_5;
                            amount_23 = drawn_row_count_4 + drawn_row_count_4;
                            current_menu_content_width_2 = AS_UINT64(drawn_row_count_4 + drawn_row_count_4);
                            if (value_31) {
                                is_theme_effect_enabled_3 = 0;
                                value_34 = 0;
                                if ((*(uint64 *)0x9200000890)) {
                                    drawn_row_count_5 = *(double *)&menu_stage_scale;
                                    is_theme_effect_enabled_4 = is_theme_effect_enabled(1);
                                    drawn_row_count_4 = drawn_row_count_5;
                                    amount_23 = *(double *)&current_menu_content_width_2;
                                    row_top_position_6 = row_top_position_7;
                                    value_34 = is_theme_effect_enabled_4 ^ 1;
                                }
                                place_glow_sprite(arg_1, 0x48u, value_34,
                                                  *(double *)&screen_stage_width + *(double *)&screen_stage_height - amount_23,
                                                  row_top_position_6, amount_23, drawn_row_count_4);
                                LOW8(vector_4.m256_f32[6]) = 1;
                                if ((*(uint64 *)0x9200000890))
                                    is_theme_effect_enabled_3 = is_theme_effect_enabled(1) ^ 1;
                            } else {
                                is_theme_effect_enabled_3 = 0;
                                place_glow_sprite(arg_1, 0x48u, 0,
                                                  *(double *)&screen_stage_width + *(double *)&screen_stage_height - amount_23,
                                                  row_top_position_5, amount_23, *(double *)&menu_stage_scale);
                                LOW8(vector_4.m256_f32[6]) = 1;
                            }
                            place_glow_sprite(arg_1, 0x49u, is_theme_effect_enabled_3,
                                              *(double *)&current_menu_content_width_2 + *(double *)&screen_stage_width, row_top_position_7,
                                              AS_DOUBLE(current_menu_content_width_2 ^ 0x8000000000000000LL), *(double *)&menu_stage_scale);
                            BYTE1(vector_4.m256_f32[6]) = 1;
                            if ((uint32)is_new_menu_style_active() &&
                                ((uint32)get_selected_theme_id() != 55 || is_menu_in_alternate_style)) {
                                pointer_10 = &pointer_1[18].m256i_i8[16];
                                if ((uint32)is_picture_feature_enabled(1)) {
                                    row_top_position_7 = *(double *)&screen_stage_width;
                                    selected_theme_id_10 = get_selected_theme_id();
                                    *(uint64 *)&drawn_row_count_5 =
                                        *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(data_242090[selected_theme_id_10 == 55]));
                                    selected_theme_id_11 = get_selected_theme_id();
                                    *(uint64 *)&current_menu_content_width_2 =
                                        *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(data_240f30[selected_theme_id_11 == 55]));
                                    if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style) {
                                        if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style) {
                                            vector_5.m128d_f64[0] = *((double *)&screen_stage_width + 1);
                                            if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style)
                                                *(uint64 *)&amount_31 = *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(137.0));
                                            else
                                                amount_31 = *(double *)&menu_row_height;
                                            amount_29 = amount_31 + vector_5.m128d_f64[0];
                                            pointer_1 = pointer_14;
                                        } else {
                                            amount_29 = *(double *)&menu_top_position;
                                        }
                                        vector_5.m128d_f64[0] = amount_29;
                                        if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style) {
                                            *(uint64 *)&amount_30 = *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(61.0));
                                        } else if ((uint32)get_active_theme_id() == 48) {
                                            amount_30 = *((double *)&menu_row_height + 1);
                                        } else {
                                            active_theme_id_4 = get_active_theme_id();
                                            amount_30 = *(double *)&menu_header_height;
                                            if (active_theme_id_4 == 51) {
                                                *(uint64 *)&current_menu_header_height = menu_header_height;
                                                *(double *)&current_menu_header_height =
                                                    amount_30 - AS(Vec128, scale_to_screen_pixels(2.0)).m128d_f64[0];
                                                amount_30 = *(double *)&current_menu_header_height;
                                            }
                                        }
                                        amount_24 = amount_30 + vector_5.m128d_f64[0];
                                    } else {
                                        amount_24 = *(double *)&menu_first_row_position;
                                    }
                                    vector_5.m128d_f64[0] = amount_24;
                                    row_top_position_7 = row_top_position_7 - drawn_row_count_5;
                                    drawn_row_count_5 = (double)(int)get_drawn_row_count() * *((double *)&menu_row_height + 1) + amount_24;
                                    if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style)
                                        amount_25 = 0.0;
                                    else
                                        amount_25 = *(double *)&menu_row_top_offset;
                                    amount_26 = row_top_position_7 - *(double *)&current_menu_content_width_2;
                                    *(uint64 *)&current_menu_content_width_2 = menu_content_width;
                                    row_top_position_7 = amount_26;
                                    drawn_row_count_5 = amount_25 + drawn_row_count_5 - *(double *)&menu_content_width;
                                    selected_theme_id_12 = get_selected_theme_id();
                                    *(uint64 *)&amount_27 =
                                        *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(data_242090[selected_theme_id_12 == 55]));
                                    drawn_row_count_2 = drawn_row_count_5;
                                    amount_28 = row_top_position_7;
                                    amount_8 = *(double *)&current_menu_content_width_2;
                                    amount_7 = amount_27;
                                LABEL_213:
                                    amount_9 = amount_8 + *(double *)&menu_stage_scale;
                                    value_3 = (int64)pointer_10;
                                    row_top_position_2 = amount_28;
                                LABEL_37:
                                    draw_clip_mask(arg_1, 4u, value_3, row_top_position_2, drawn_row_count_2, amount_7, amount_9, amount_8);
                                    visible_row_height_count = visible_row_height_count_2;
                                LABEL_38:
                                    pointer_2 = &pointer_1[157].m256i_i8[8];
                                    value_4 = (int64)&pointer_1[15].m256i_i64[2];
                                    pointer_3 = pointer_1 + 38;
                                    value_5 = 0;
                                    value_6 = 0;
                                    row_alpha_9 = arg_1;
                                    value_37 = 0;
                                    pointer_13 = pointer_2;
                                    value_35 = value_4;
                                    pointer_12 = pointer_3;
                                    while (2) {
                                        if (value_5 >= (int)get_scrolling_row_count((uint32)visible_row_height_count, 0x13u)) {
                                            pointer_1 = pointer_14;
                                            value_1 = value_37;
                                            row_alpha = row_alpha_9;
                                            value_2 = ~value_6;
                                            goto LABEL_116;
                                        }
                                        wrapped_row_index = get_wrapped_row_index(value_5, visible_row_height_count);
                                        LOW32(drawn_row_count_5) = wrapped_row_index + current_menu_scroll_top_index;
                                        if (!(uint32)get_menu_row((char **)current_menu_page_number_2,
                                                                  wrapped_row_index + (int)current_menu_scroll_top_index, buffer_2,
                                                                  buffer_1)) {
                                        LABEL_113:
                                            ++value_5;
                                            continue;
                                        }
                                        break;
                                    }
                                    row_top_position_7 = *((double *)&menu_row_height + 1);
                                    *(double *)&current_menu_content_width_2 =
                                        *((double *)&menu_row_height + 1) * (double)wrapped_row_index + *(double *)&menu_first_row_position;
                                    style_offset = get_style_offset((uint32)wrapped_row_index);
                                    value_7 = buffer_2[0];
                                    if (value_5 == wrapped_row_index)
                                        visible_row_height_count = value_5;
                                    *(double *)&current_menu_content_width_2 =
                                        *(double *)&current_menu_content_width_2 - style_offset + *(double *)&list_scroll_animation_offset;
                                    row_top_position_7 = row_top_position_7 * 0.5;
                                    if (buffer_2[0] == 2) {
                                        if ((uint32)get_active_theme_id() == 33 && menu_bitmap_target) {
                                        LABEL_46:
                                            visible_row_height_count = visible_row_height_count_2;
                                            goto LABEL_113;
                                        }
                                        value_7 = buffer_2[0];
                                        if (buffer_2[0] == 2) {
                                            selected_theme_id_4 = get_selected_theme_id();
                                            if ((uint32)get_theme_style_flag(selected_theme_id_4)) {
                                                if (visible_row_height_count < (int)get_row_slot_count() &&
                                                    *(uint8 *)get_row_flag_address(visible_row_height_count) != 0xFF)
                                                    goto LABEL_46;
                                            } else {
                                                selected_theme_id_5 = get_selected_theme_id();
                                                effective_theme_index = get_effective_theme_index(selected_theme_id_5);
                                                value_8 = 0x1D87FFFDB7DBDB8DLL;
                                                if (!_bittest64(&value_8, effective_theme_index))
                                                    goto LABEL_46;
                                            }
                                            value_7 = buffer_2[0];
                                        }
                                    }
                                    visible_row_height_count = visible_row_height_count_2;
                                    if (value_7 == 1) {
                                        selected_theme_id_6 = get_selected_theme_id();
                                        effective_theme_index_2 = get_effective_theme_index(selected_theme_id_6);
                                        value_9 = 0x1D87FFFDB7DBDB8DLL;
                                        if (!_bittest64(&value_9, effective_theme_index_2))
                                            goto LABEL_113;
                                        if ((uint32)get_active_theme_id() == 12)
                                            goto LABEL_113;
                                        active_theme_id = get_active_theme_id();
                                        if (is_grid_page_kind(active_theme_id) && !(uint32)is_new_menu_style_active())
                                            goto LABEL_113;
                                    }
                                    row_top_position_7 = row_top_position_7 + *(double *)&current_menu_content_width_2;
                                    if (buffer_2[0] == 1) {
                                        if (LOW32(drawn_row_count_5) != selected_menu_row)
                                            goto LABEL_74;
                                        selected_theme_id_7 = get_selected_theme_id();
                                        if (is_picture_grid_kind(selected_theme_id_7))
                                            goto LABEL_113;
                                        if (buffer_2[0] == 1) {
                                        LABEL_74:
                                            if ((uint32)get_active_theme_id() != 11) {
                                                amount_12 = *((double *)&menu_content_width + 1);
                                                value_15 = value_5 + 38;
                                                amount_13 = *((double *)&menu_content_width + 1) * 0.5;
                                                amount_14 = *(double *)&menu_right_edge - *((double *)&menu_content_width + 1) * 0.5;
                                                row_top_position_3 = row_top_position_7 - *((double *)&menu_content_width + 1) * 0.5;
                                                goto LABEL_111;
                                            }
                                        }
                                    } else if (buffer_2[0] == 2) {
                                        LOW32(current_menu_content_width_2) = *pointer_11;
                                        if ((uint32)get_selected_theme_id() != 55)
                                            goto LABEL_88;
                                        current_menu_content_width = current_menu_content_width_2;
                                        if (!is_menu_in_alternate_style && pointer_14[67].m256i_i32[12 * value_5 + 2]) {
                                            value_6 |= 1 << value_5;
                                            value_10 = *(uint32 *)&pointer_13[104 * value_5 + 24] == 0;
                                            text = (int64)&pointer_13[104 * value_5];
                                            text_6 = text;
                                            if (!value_10 ||
                                                (value_16 = row_alpha_9,
                                                 (uint32)create_flash_object(row_alpha_9, (int64)&pointer_13[104 * value_5],
                                                                             "flash.display.Shape")) &&
                                                    (row_alpha_2 = value_16, text = text_6,
                                                     (uint32)invoke_flash_method(row_alpha_2, value_35, "addChild", text_6, 1u))) {
                                                *(uint64 *)&amount_10 = text + 48;
                                                if (AT(uint32, text, 72) ||
                                                    (flash_member = get_flash_member(row_alpha_9, text, "graphics", text + 48),
                                                     *(uint64 *)&amount_10 = text + 48, flash_member)) {
                                                    vector_5.m128d_f64[0] = amount_10;
                                                    shifted_accent_color_3 = get_shifted_accent_color(34);
                                                    value_11 = text;
                                                    if (AT(uint32, text, 96) != (shifted_accent_color_3 | 0x1000000)) {
                                                        value_36 = shifted_accent_color_3 | 0x1000000;
                                                        invoke_flash_method(row_alpha_9, *(int64 *)&vector_5.m128d_f64[0], "clear", 0, 0);
                                                        value_12 = 10;
                                                        value_13 = 10;
                                                        for (i = 10;; value_12 = i) {
                                                            value_14 = i-- == 0;
                                                            if (value_14)
                                                                break;
                                                            amount_11 = (double)value_12 * 0.1;
                                                            wide_1 = 0x4039CCCCCCCCCCCDuLL;
                                                            *(double *)&wide_1 = amount_11 * 25.8 + 24.0;
                                                            amount_32 = amount_11;
                                                            current_menu_header_height = wide_1;
                                                            wide_2 = 0x40338F5C28F5C28FuLL;
                                                            *(double *)&wide_2 = amount_11 * 19.56 + 12.0;
                                                            wide_3 = wide_2;
                                                            mix_colors_2 = mix_colors(shifted_accent_color_3, 0xFFFFFFu, value_13);
                                                            draw_pill((1.0 - amount_32) * ((1.0 - amount_32) * 0.18) + 0.018,
                                                                      AS_DOUBLE(current_menu_header_height ^ 0x8000000000000000LL),
                                                                      AS_DOUBLE(wide_3 ^ 0x8000000000000000LL),
                                                                      *(double *)&current_menu_header_height +
                                                                          *(double *)&current_menu_header_height,
                                                                      *(double *)&wide_3 + *(double *)&wide_3, row_alpha_9,
                                                                      *(int64 *)&vector_5.m128d_f64[0], mix_colors_2);
                                                            value_13 += 2;
                                                        }
                                                        shifted_accent_color = shifted_accent_color_3;
                                                        mix_colors_3 = mix_colors(shifted_accent_color_3, 0xFFFFFFu, 45);
                                                        draw_pill(0.52, -24.0, -12.0, 48.0, 24.0, row_alpha_9,
                                                                  *(int64 *)&vector_5.m128d_f64[0], mix_colors_3);
                                                        LOW32(current_menu_header_height) = mix_colors(shifted_accent_color, 0xFFFFFFu, 77);
                                                        value_17 = 22;
                                                        shifted_accent_color_2 = 44;
                                                        while (value_17 != 14) {
                                                            draw_pill(0.11, -(double)value_17, -(double)(value_17 - 12),
                                                                      (double)shifted_accent_color_2, (double)(shifted_accent_color_2 - 24),
                                                                      row_alpha_9, *(int64 *)&vector_5.m128d_f64[0],
                                                                      (uint32)current_menu_header_height);
                                                            shifted_accent_color_2 -= 4;
                                                            value_17 -= 2;
                                                        }
                                                        value_11 = text_6;
                                                        visible_row_height_count = visible_row_height_count_2;
                                                        AT(uint32, text_6, 96) = value_36;
                                                    }
                                                    row_alpha_3 = row_alpha_9;
                                                    vector_5 = (Vec128)AS_UINT64(0.3 * *((double *)&menu_content_width + 1));
                                                    set_flash_property(row_alpha_9, value_11, "x", 5u,
                                                                       COERCE__INT64(0.3 * *((double *)&menu_content_width + 1) * -2.0 +
                                                                                     *(double *)&menu_right_edge));
                                                    set_flash_property(row_alpha_3, text_6, "y", 5u, *(int64 *)&row_top_position_7);
                                                    row_alpha_4 = row_alpha_3;
                                                    value_18 = text_6;
                                                    set_flash_property(row_alpha_4, text_6, "scaleX", 5u,
                                                                       COERCE__INT64(vector_5.m128d_f64[0] / 12.0));
                                                    vector_1 = (Vec128) * ((uint64 *)&menu_row_height + 1);
                                                    vector_1.m128d_f64[0] = *((double *)&menu_row_height + 1) / 5.26;
                                                    vector_2.m128d_f64[1] = vector_5.m128d_f64[1];
                                                    vector_2.m128d_f64[0] = vector_5.m128d_f64[0] * 2.63;
                                                    set_flash_property(
                                                        row_alpha_9, value_18, "scaleY", 5u,
                                                        COERCE__INT64(
                                                            v_blendvpd(vector_5, vector_1,
                                                                       v_cmpltsd((Vec128)AS_UINT64(*((double *)&menu_row_height + 1) * 0.5),
                                                                                 vector_2))
                                                                .m128d_f64[0] /
                                                            12.0));
                                                }
                                            }
                                        LABEL_88:
                                            current_menu_content_width = current_menu_content_width_2;
                                        }
                                        if ((uint8)current_clock_gettime_function_2 && pointer_14[149].m256i_i8[value_5 + 19] &&
                                            pointer_14[149].m256i_i8[value_5]) {
                                            value_19 = row_alpha_9;
                                            text_1 = (char *)&grid_item_records + 40 * value_5;
                                            value_20 = 10;
                                            current_grid_item_count = grid_item_count;
                                            if (!current_menu_content_width)
                                                value_20 = 0;
                                            value_14 = _bittest(&current_grid_item_count, value_5);
                                            pointer_4 = pointer_11;
                                            if (!value_14 || *(uint32 **)text_1 != pointer_11 ||
                                                *((uint32 *)text_1 + 2) != current_menu_page_number_2 ||
                                                *((uint32 *)text_1 + 3) != LOW32(drawn_row_count_5) ||
                                                LOW32(drawn_row_count_5) != selected_menu_row && *((uint32 *)text_1 + 5) != value_20) {
                                                *((uint32 *)text_1 + 4) = value_20;
                                            }
                                            value_21 = value_37;
                                            current_menu_page_number = current_menu_page_number_2;
                                            *(uint64 *)text_1 = pointer_4;
                                            value_22 = 1 << value_5;
                                            *((uint32 *)text_1 + 2) = current_menu_page_number;
                                            value_37 = value_21 | (1 << value_5);
                                            *((uint32 *)text_1 + 3) = LOW32(drawn_row_count_5);
                                            *((uint32 *)text_1 + 5) = value_20;
                                            if (*((uint32 *)text_1 + 4) != value_20) {
                                                grid_visible_item_bits |= value_22;
                                                *((double *)text_1 + 3) = row_top_position_7;
                                                row_alpha_7 = get_row_fade_alpha(wrapped_row_index);
                                                pointer_5 = pointer_14;
                                                *((double *)text_1 + 4) = row_alpha_7;
                                                draw_fading_glow_pair(value_19, pointer_5, value_5);
                                                *((uint8 *)&vector_3.m256_f32[4] + value_5 + 3) = 1;
                                                *((uint8 *)vector_3.m256_f32 + value_5) = 1;
                                                goto LABEL_46;
                                            }
                                            visible_row_height_count = visible_row_height_count_2;
                                            grid_visible_item_bits &= ~value_22;
                                        }
                                        if (_bittest(&value_6, value_5)) {
                                            if (current_menu_content_width)
                                                row_alpha_5 = get_row_fade_alpha(wrapped_row_index);
                                            else
                                                row_alpha_5 = 0.0;
                                            set_layer_alpha(row_alpha_9, pointer_14, value_5, row_alpha_5);
                                            current_menu_content_width = current_menu_content_width_2;
                                        }
                                        if (current_menu_content_width)
                                            current_menu_content_width = 19;
                                        value_15 = value_5 + current_menu_content_width;
                                        *(uint64 *)&current_menu_content_width_2 = *((uint64 *)&menu_content_width + 1);
                                        active_theme_id_2 = get_active_theme_id();
                                        row_top_position_3 = *(double *)&current_menu_content_width_2 * -0.3 + row_top_position_7;
                                        amount_13 =
                                            *(double *)&current_menu_content_width_2 * menu_widgets_data_241af0[active_theme_id_2 == 19];
                                        amount_12 = *(double *)&current_menu_content_width_2 * 0.6;
                                        amount_14 = *(double *)&menu_right_edge - amount_13;
                                    LABEL_111:
                                        place_glow_sprite(row_alpha_9, value_15, 1u, amount_14, row_top_position_3, amount_13, amount_12);
                                        if ((value_15 & 0x80000000) != 0)
                                            goto LABEL_113;
                                    LABEL_112:
                                        value_23 = (int64)&pointer_12->m256i_i64[6 * value_15];
                                        *((uint8 *)vector_3.m256_f32 + value_15) = 1;
                                        *(double *)&row_alpha_6 = get_row_fade_alpha(wrapped_row_index);
                                        value_24 = value_23;
                                        visible_row_height_count = visible_row_height_count_2;
                                        set_flash_property(row_alpha_9, value_24, "alpha", 5u, row_alpha_6);
                                        goto LABEL_113;
                                    }
                                    if (current_menu_page_number_2 != 2 ||
                                        LOW32(drawn_row_count_5) != get_theme_settings_block()[open_picture_setting_index + 2] ||
                                        (uint32)get_active_theme_id() == 53)
                                        goto LABEL_113;
                                    value_15 = 57;
                                    place_glow_sprite(
                                        row_alpha_9, 0x39u, 1u, *(double *)&menu_right_edge - *((double *)&menu_content_width + 1) * 0.8,
                                        *((double *)&menu_content_width + 1) * -0.4 + row_top_position_7,
                                        *((double *)&menu_content_width + 1) * 0.8, *((double *)&menu_content_width + 1) * 0.8);
                                    goto LABEL_112;
                                }
                            } else {
                                pointer_10 = &pointer_1[18].m256i_i8[16];
                            }
                            amount_8 = *(double *)&menu_content_width;
                            amount_28 = *(double *)&screen_stage_width;
                            amount_7 = *(double *)&screen_stage_height;
                            drawn_row_count_2 = row_top_position_7 - *(double *)&menu_content_width;
                            goto LABEL_213;
                        }
                    } else {
                        m256i_i64 = (int64)pointer_1[17].m256i_i64;
                    }
                    row_top_position_4 = *(double *)&screen_stage_width;
                    drawn_row_count_3 = *((double *)&screen_stage_width + 1);
                    amount_21 = *(double *)&screen_stage_height;
                    goto LABEL_194;
                }
                amount_18 = amount_17 * -2048.0 + *(double *)&screen_stage_width + *(double *)&screen_stage_height;
            } else {
                amount_18 = *(double *)&screen_stage_width;
            }
            row_top_position_7 = amount_18;
            is_theme_effect_enabled_2 = is_theme_effect_enabled(0);
            place_glow_sprite(arg_1, value_33 + 70, value_31 && is_theme_effect_enabled_2 == 0, row_top_position_7,
                              *((double *)&screen_stage_width + 1), drawn_row_count_5, vector_5.m128d_f64[0]);
            amount_17 = *(double *)&current_menu_content_width_2;
            *((uint8 *)&vector_4.m256_f32[5] + value_33++ + 2) = 1;
        }
    }
    value_1 = 0;
    value_2 = -1;
LABEL_116:
    grid_item_count = value_1;
    grid_visible_item_bits &= value_1;
    for (j = pointer_1[219].m256i_i32[0] & value_2; j; j &= j - 1)
        set_layer_alpha(row_alpha, pointer_1, _tzcnt_u32(j), 0.0);
    if (custom_station_id || second_custom_station_id || is_custom_radio_enabled || has_free_loading_slot())
        LOW32(pointer_6) = is_art_slot_available();
    else
        LOW32(pointer_6) = 0;
    *(uint64 *)&current_menu_content_width_2 = screen_stage_width;
    row_top_position_7 = *((double *)&menu_row_height + 1) * 0.0 + *(double *)&menu_first_row_position;
    style_offset_2 = get_style_offset(0);
    value_10 = pointer_1[154].m256i_i32[0] == 1196247363;
    row_top_position_7 = row_top_position_7 - style_offset_2 + *(double *)&list_scroll_animation_offset;
    if (!value_10) {
        pointer_7 = pointer_14 + 154;
        memset(pointer_14 + 154, 0, 0x68u);
        pointer_7->m256i_i32[0] = 1196247363;
        pointer_1 = pointer_14;
    }
    row_alpha_8 = row_alpha;
    if (((uint8)pointer_6 & ((uint8)menu_widgets_byte_31d6bd ^ 1)) == 1 && (pointer_1[154].m256i_i8[4] & 1) != 0 &&
        pointer_1[156].m256i_i32[4]) {
        pointer_8 = pointer_14;
        menu_widgets_byte_31d6bd = 1;
        pointer_14[154].m256i_i8[4] = 1;
        pointer_9 = &pointer_8[155].m256i_i8[24];
        text_2 = (int64)&pointer_14[154].m256i_i64[1];
        set_flash_property(row_alpha, (int64)&pointer_14[154].m256i_i64[1], "url", 6u, "img://0/1936745588");
        value_25 = (int64)pointer_9;
        pointer_1 = pointer_14;
        invoke_flash_method(row_alpha, value_25, "load", text_2, 1u);
        write_log_line("cimg reload in this image");
    }
    value_26 = pointer_1[154].m256i_i8[4];
    if ((value_26 != 0) | (uint8)pointer_6 ^ 1) {
        if (!(uint8)pointer_6) {
        LABEL_137:
            value_27 = 0;
            goto LABEL_139;
        }
    } else {
        value_26 = 0;
        value_27 = 0;
        if ((*(uint64 *)GAME_A7DF5A0) == GAME_90F0C10)
            goto LABEL_139;
        current_menu_page_number_2 = (uint32)pointer_6;
        pointer_6 = pointer_14;
        text_3 = (int64)&pointer_14[155].m256i_i64[3];
        text_4 = (int64)&pointer_14[154].m256i_i64[1];
        if (create_picture_loader(row_alpha, (int64)&pointer_14[154].m256i_i64[1], (int64)&pointer_14[155].m256i_i64[3],
                                  "img://0/1936745588")) {
            set_flash_property(row_alpha, text_3, "visible", 2u, 0);
            invoke_flash_method(row_alpha, 0x9200001018LL, "addChild", text_3, 1u);
            pointer_6 = pointer_14;
            invoke_flash_method(row_alpha, text_3, "load", text_4, 1u);
        }
        pointer_6[154].m256i_i8[4] = 1;
        row_alpha_8 = row_alpha;
        write_log_line("cimg loader %u", pointer_6[156].m256i_i32[4]);
        value_26 = pointer_6[154].m256i_i8[4];
        LOW32(pointer_6) = current_menu_page_number_2;
    }
    if ((value_26 & 2) == 0)
        goto LABEL_137;
    current_menu_page_number_2 = (uint32)pointer_6;
    pointer_6 = pointer_14;
    value_28 = (int64)&pointer_14[155].m256i_i64[3];
    set_flash_property(row_alpha_8, (int64)&pointer_14[155].m256i_i64[3], "x", 5u, current_menu_content_width_2);
    set_flash_property(row_alpha_8, value_28, "y", 5u, *(int64 *)&row_top_position_7);
    set_flash_property(row_alpha_8, value_28, "scaleX", 5u, 0x3F90000000000000LL);
    set_flash_property(row_alpha_8, value_28, "scaleY", 5u, 0x3F90000000000000LL);
    value_26 = pointer_6[154].m256i_i8[4];
    LOW8(pointer_6) = current_menu_page_number_2;
    value_27 = 1;
LABEL_139:
    if ((value_26 & 2) != 0 && value_27 == ((value_26 & 4) == 0)) {
        value_29 = (char)pointer_6;
        pointer_6 = pointer_14;
        set_flash_property(row_alpha_8, (int64)&pointer_14[155].m256i_i64[3], "visible", 2u, value_27);
        value_26 = pointer_6[154].m256i_i8[4] & 0xFB | (4 * value_27);
        pointer_6[154].m256i_i8[4] = value_26;
        LOW8(pointer_6) = value_29;
    }
    value_30 = row_alpha_8;
    is_preview_panel_requested = value_27;
    if ((value_26 & 2) != 0) {
        text_5 = 0x3FF0000000000000LL;
        if ((uint8)pointer_6)
            text_5 = 0x3F947AE147AE147BLL;
        set_flash_property(row_alpha_8, (int64)&pointer_14[155].m256i_i64[3], "alpha", 5u, text_5);
    }
    if ((uint8)pointer_6)
        is_preview_panel_requested = 0;
    for (k = 0; k != 74; ++k) {
        if (!*((uint8 *)vector_3.m256_f32 + k))
            place_glow_sprite(value_30, k, 0, 0.0, 0.0, 0.0, 0.0);
    }
}

// Picks which preview panel to draw for the current page kind.
int64 draw_preview_for_page_kind(int64 arg_1) {
    int64 result;
    int value_1;
    uint32 visible_row_height_count;
    int64 (*value_2)(int64, int64, uint64);

    result = get_active_theme_id();
    value_1 = result;
    if ((uint32)result == 54 || (result = get_active_theme_id(), (uint32)result == 52)) {
        if ((*(uint64 *)0x92000027F8)) {
            ((double (*)())draw_scrollbar)(arg_1, 1);
            value_2 = (int64 (*)(int64, int64, uint64))draw_side_scroll_indicator;
            if (value_1 == 54)
                value_2 = (int64 (*)(int64, int64, uint64))draw_alternate_side_panel;
            visible_row_height_count = get_visible_row_height_count((uint32)menu_page_number);
            result = value_2(arg_1, 0x92000027E0LL, visible_row_height_count);
        }
        if (value_1 == 54)
            goto LABEL_9;
    }
    result = get_active_theme_id();
    if ((uint32)result == 15) {
    LABEL_9:
        if (!(*(uint64 *)0x9200000898))
            return result;
        return draw_preview_panel(arg_1, 1);
    }
    result = get_active_theme_id();
    if ((uint32)result == 52 && !menu_page_number)
        return draw_preview_panel(arg_1, 1);
    return result;
}

// Creates and draws the side preview panel with shapes and picture loaders.
int64 draw_preview_panel(int64 arg_1, int arg_2) {
    int64 result, row_alpha, current_menu_page_number, value_3, value_4, value_5, effect_shape_layer, value_14, value_15, value_16,
        value_23, value_24, i, text;
    int64 value_29, row_alpha_3, value_38, current_menu_page_number_3, row_alpha_5;
    uint32 visible_row_height_count, current_menu_page_number_2, shifted_accent_color_2, value_17, value_28, j, value_33, value_34,
        visible_row_height_count_2, value_36, value_37;
    int value_1, wrapped_row_index, value_2, wrapped_row_index_2, shifted_accent_color, menu_row, active_theme_id_2, active_theme_id_3,
        value_8, value_9, value_10, value_11, value_12, value_13;
    int value_19, value_20, value_21, value_22, value_25, value_26, value_27, value_31, value_32, current_menu_scroll_top_index, value_35,
        page_row_count, value_39, value_40;
    int value_41, value_42;
    bool active_theme_id, value_43;
    double amount_1, scale_to_screen_pixels_2, amount_2, scale_to_screen_pixels_3, row_alpha_2, draw_colored_square_dot_2, amount_3,
        amount_4, amount_5, amount_6, row_alpha_4, scale_to_screen_pixels_4, amount_7, scale_to_screen_pixels_5;
    double amount_8, amount_9, amount_10, amount_11;
    char value_6, tinted_picture, value_18;
    uint64 value_7;
    uint8 value_30;
    Vec256 *pointer_1;
    int *pointer_2;
    char *animation_entry;
    char *hash_table_entry;
    uint64 *picture_shared_block;
    int8 *pointer_3;
    Vec256 *pointer_4;
    int8 *pointer_5;
    uint8 buffer_1[40];
    uint8 buffer_2[4];
    Vec256 *pointer_6;
    int8 *pointer_7;
    int8 *pointer_8;
    Vec256 *pointer_9;
    int64 *pointer_10;

    LOW32(amount_11) = arg_2;
    row_alpha_5 = arg_1;
    result = 0x9200000800LL;
    if (!(*(uint64 *)0x9200000800))
        return result;
    pointer_1 = (Vec256 *)((*(uint64 *)0x9200000800) + 40960LL);
    if ((*(uint64 *)0x9200000800) == -40960)
        return result;
    value_38 = (*(uint64 *)0x9200000800) + 40960LL;
    if (pointer_1->m256i_i64[0] == 0x3153504C42574F52LL &&
        (result = *(uint64 *)((*(uint64 *)0x9200000800) + 40968LL), result == (*(uint64 *)0x9200001008))) {
        if (!*(uint32 *)((*(uint64 *)0x9200000800) + 41000LL))
            return result;
    } else {
        memset(pointer_1, 0, 0x1788u);
        pointer_1->m256i_i64[0] = 0x3153504C42574F52LL;
        pointer_1->m256i_i64[1] = (*(uint64 *)0x9200001008);
        for (i = 2; i != 710; i += 6)
            clear_flash_value((int64)&pointer_1->m256i_i64[i]);
        pointer_10 = &pointer_1->m256i_i64[2];
        result = game_214F9B0(row_alpha_5, &pointer_1->m256i_u64[2], "flash.display.Sprite", 0, 0, 0);
        if (!(uint8)result)
            return result;
        invoke_flash_method(row_alpha_5, 0x9200001018LL, "addChild", pointer_10, 1u);
        create_flash_object(row_alpha_5, (int64)pointer_1[2].m256i_i64, "flash.net.URLRequest");
        value_28 = 0;
        if ((uint8)game_214F9B0(row_alpha_5, &pointer_1[3].m256i_u64[2], "flash.display.Shape", 0, 0, 0)) {
            get_flash_member(row_alpha_5, (int64)&pointer_1[3].m256i_i64[2], "graphics", (int64)pointer_1[5].m256i_i64);
            invoke_flash_method(row_alpha_5, pointer_10, "addChild", (int64)&pointer_1[3].m256i_i64[2], 1u);
        }
        pointer_3 = &pointer_1[6].m256i_i8[16];
        while (value_28 != 38) {
            text = (int64)&pointer_3[96 * (value_28 >> 1) + 48 * (value_28 & 1)];
            if ((uint32)create_flash_object(row_alpha_5, text, "flash.display.Loader")) {
                set_flash_property(row_alpha_5, text, "visible", 2u, 0);
                invoke_flash_method(row_alpha_5, pointer_10, "addChild", text, 1u);
            }
            pointer_1 = (Vec256 *)value_38;
            ++value_28;
        }
    }
    row_alpha = row_alpha_5;
    update_row_spinners(row_alpha_5, LOW_INT32(amount_11));
    memset(buffer_1, 0, 38);
    pointer_9 = pointer_1 + 5;
    invoke_flash_method(row_alpha_5, (int64)pointer_1[5].m256i_i64, "clear", 0, 0);
    current_menu_page_number = (uint32)menu_page_number;
    visible_row_height_count = 0;
    current_menu_scroll_top_index = menu_scroll_top_index;
    if (LOW32(amount_11) && is_flash_menu_ready)
        visible_row_height_count = get_visible_row_height_count((uint32)menu_page_number);
    current_menu_page_number_3 = current_menu_page_number;
    page_row_count = get_page_row_count(current_menu_page_number);
    value_1 = 0;
    visible_row_height_count_2 = visible_row_height_count;
    pointer_8 = &pointer_1[177].m256i_i8[16];
    pointer_7 = &pointer_1[6].m256i_i8[16];
    pointer_6 = pointer_1 + 2;
    while (1) {
        result = get_scrolling_row_count(visible_row_height_count, 0x13u);
        if (value_1 >= (int)result)
            break;
        wrapped_row_index = get_wrapped_row_index(value_1, visible_row_height_count);
        value_2 = current_menu_scroll_top_index + wrapped_row_index;
        if (current_menu_scroll_top_index + wrapped_row_index < 0 || value_2 >= page_row_count)
            goto LABEL_52;
        wrapped_row_index_2 = wrapped_row_index;
        value_35 = value_1;
        if ((uint32)get_active_theme_id() != 15 && (uint32)get_active_theme_id() != 54 || (value_3 = 25, value_2 != selected_menu_row))
            value_3 = 38;
        shifted_accent_color = get_shifted_accent_color(value_3);
        current_menu_page_number_2 = current_menu_page_number_3;
        value_39 = 0;
        LOW32(amount_11) = shifted_accent_color;
        menu_row = get_menu_row((char **)(uint32)current_menu_page_number_3, value_2, buffer_2, &amount_3);
        LOW32(pointer_10) = 0;
        value_43 = 1;
        if (menu_row && !is_row_using_toggle_art(current_menu_page_number_2, buffer_2)) {
            value_17 = value_33;
            if (value_33 == 14630035) {
                if ((uint32)is_row_with_color_preview(current_menu_page_number_2, buffer_2))
                    goto LABEL_19;
                value_17 = value_33;
            }
            value_18 = buffer_2[0];
            if (value_17 && buffer_2[0] == 1 && buffer_2[1] == 105) {
                if (is_preview_panel_requested)
                    goto LABEL_19;
            } else if (!value_17) {
                if ((uint32)current_menu_page_number_3 == 7) {
                    animation_entry = get_animation_entry(value_2);
                    value_22 = 0xFFFFFF;
                } else {
                    if ((uint32)current_menu_page_number_3 != 16 || buffer_2[0] != 0)
                        goto LABEL_19;
                    picture_shared_block = get_picture_shared_block();
                    value_24 = 5LL * value_32;
                    animation_entry = find_hash_table_entry(HIGH32(picture_shared_block[value_24 + 2]));
                    if (!animation_entry) {
                        row_alpha = row_alpha_5;
                        goto LABEL_19;
                    }
                    value_25 = LOW8(picture_shared_block[value_24 + 3]);
                    value_26 = BYTE1(picture_shared_block[value_24 + 3]);
                    value_27 = BYTE2(picture_shared_block[value_24 + 3]);
                    row_alpha = row_alpha_5;
                    value_22 = (value_25 << 16) | (value_26 << 8) | value_27;
                }
                value_19 = *((uint32 *)animation_entry + 1);
                if (!value_19)
                    goto LABEL_19;
                value_21 = *((uint32 *)animation_entry + 2);
                value_39 = value_21;
                value_40 = value_22;
                value_41 = value_19;
                if (value_21)
                    value_22 = 0xFFFFFF;
                value_20 = value_22;
                value_31 = 5;
                goto LABEL_116;
            }
            if (!(*(uint64 *)0x9200000898))
                goto LABEL_19;
            if (buffer_2[0] == 0 && value_17 == -669610328) {
                value_19 = value_37;
                value_20 = LOW32(amount_11);
                value_21 = 0;
                value_31 = 2;
            LABEL_116:
                LOW32(pointer_10) = value_31;
                value_34 = value_20;
                value_42 = value_20;
                value_37 = value_19;
                value_43 = value_21 == 0;
                goto LABEL_19;
            }
            hash_table_entry = find_hash_table_entry(value_17);
            LOW32(pointer_10) = 0;
            if (hash_table_entry) {
                value_19 = *((uint32 *)hash_table_entry + 1);
                if (value_19) {
                    value_21 = *((uint32 *)hash_table_entry + 2);
                    if (value_21) {
                        if ((uint32)(current_menu_page_number_3 - 126) < 2)
                            goto LABEL_80;
                        if ((uint32)current_menu_page_number_3 != 27) {
                            if ((uint32)current_menu_page_number_3 != 51) {
                                if ((uint32)current_menu_page_number_3 == 50) {
                                LABEL_80:
                                    value_39 = value_21;
                                    value_23 = (uint32)(value_17 == -1761238197) + 1;
                                    if (value_17 == 1330455290)
                                        value_23 = 0;
                                    value_20 = menu_widgets_data_2c5c68[value_23];
                                LABEL_115:
                                    value_40 = 0xFFFFFF;
                                    value_41 = value_19;
                                    value_31 = 1;
                                    goto LABEL_116;
                                }
                            LABEL_105:
                                value_21 = 0;
                                if (value_18 == 0 && buffer_2[2] == 19 && value_32 == -1) {
                                    value_20 = 16753951;
                                } else if (value_17 == -1968646633) {
                                    value_20 = 3983450;
                                } else if ((uint32)current_menu_page_number_3 ^ 0xE9 | value_17 ^ 0x8B2C8EAF) {
                                    value_20 = LOW32(amount_11);
                                    if (!value_18)
                                        value_20 = 16762940;
                                    if (value_17 != 14630035)
                                        value_20 = LOW32(amount_11);
                                } else {
                                    value_20 = 16765500;
                                }
                                goto LABEL_115;
                            }
                        LABEL_92:
                            value_20 = 14168122;
                            value_39 = value_21;
                            if (value_18 == 4)
                                value_20 = 2136525;
                            if (value_17 != -321239115)
                                value_20 = 14168122;
                            if (value_17 == -1386487985)
                                value_20 = 8947848;
                            goto LABEL_115;
                        }
                    } else if ((uint32)current_menu_page_number_3 != 27) {
                        if ((uint32)current_menu_page_number_3 != 51)
                            goto LABEL_105;
                        goto LABEL_92;
                    }
                    if (value_17 == -333410127 || value_17 == -1968646633) {
                        value_39 = 0;
                        value_20 = 14168122;
                        if (value_17 == -1968646633)
                            value_20 = 3983450;
                        value_21 = 0;
                        goto LABEL_115;
                    }
                    goto LABEL_105;
                }
            }
        }
    LABEL_19:
        value_36 = value_2 % 0x13u;
        scale_to_screen_pixels_5 = AS(double, scale_to_screen_pixels(44.0));
        amount_11 = *((double *)&menu_row_height + 1);
        value_4 = 0;
        active_theme_id = (uint32)get_active_theme_id() == 52;
        amount_10 = amount_11 * (double)wrapped_row_index_2 + *(double *)&menu_first_row_position;
        amount_1 = amount_10 - get_style_offset((uint32)wrapped_row_index_2) + *(double *)&list_scroll_animation_offset;
        amount_7 = scale_to_screen_pixels_5 * 0.5;
        if ((uint32)pointer_10 < 4) {
            amount_10 = amount_1;
            amount_8 = *(double *)&screen_stage_width;
            if ((uint32)get_active_theme_id() == 52) {
                scale_to_screen_pixels_2 = AS(double, scale_to_screen_pixels(36.0));
                amount_1 = amount_10;
            LABEL_28:
                amount_2 = scale_to_screen_pixels_2 + amount_8;
                goto LABEL_29;
            }
            amount_9 = *(double *)&menu_side_padding;
            scale_to_screen_pixels_4 = AS(double, scale_to_screen_pixels(44.0)) * 0.5;
            scale_to_screen_pixels_3 = 0.0;
            if ((uint32)get_selected_theme_id() == 55) {
                amount_1 = amount_10;
                if (!is_menu_in_alternate_style) {
                    scale_to_screen_pixels_3 = AS(double, scale_to_screen_pixels(3.5));
                    goto LABEL_26;
                }
            } else {
            LABEL_26:
                amount_1 = amount_10;
            }
            scale_to_screen_pixels_2 = scale_to_screen_pixels_4 + amount_9 + scale_to_screen_pixels_3;
            goto LABEL_28;
        }
        amount_2 = -0.5 * *((double *)&menu_content_width + 1) + *(double *)&menu_right_edge;
    LABEL_29:
        amount_9 = amount_2;
        LOW8(value_4) = active_theme_id;
        amount_8 = amount_1 + max_double(amount_7, amount_11 * data_242150[value_4]);
        amount_10 = amount_8 - amount_7;
        amount_4 = amount_8 - amount_7;
        amount_5 = scale_to_screen_pixels_5 * 0.015625;
        amount_6 = scale_to_screen_pixels_5 * 0.015625;
        if ((uint32)is_smooth_highlight_enabled()) {
            row_alpha_2 = get_row_fade_alpha(wrapped_row_index_2);
            value_5 = value_38;
            effect_shape_layer = (int64)pointer_9;
        } else {
            active_theme_id_2 = get_active_theme_id();
            row_alpha_2 = 1.0;
            value_5 = value_38;
            effect_shape_layer = (int64)pointer_9;
            if (!((uint32)current_menu_page_number_3 | active_theme_id_2 ^ 0x34))
                row_alpha_2 = data_241d60[value_2 == selected_menu_row];
        }
        amount_11 = row_alpha_2;
        row_alpha_4 = row_alpha_2;
        active_theme_id_3 = get_active_theme_id();
        value_6 = (char)pointer_10;
        if (value_43 && (active_theme_id_3 ^ 0x30 | (uint32)pointer_10 ^ 1) == 0) {
            if (AT(uint32, value_5, 184)) {
                draw_colored_square_dot_2 = draw_colored_square_dot(row_alpha, effect_shape_layer, amount_11, amount_9 - amount_7, amount_8,
                                                                    scale_to_screen_pixels_5, value_37);
                amount_7 = draw_colored_square_dot_2 * 0.5;
                amount_4 = amount_8 - draw_colored_square_dot_2 * 0.5;
                amount_6 = draw_colored_square_dot_2 * 0.015625;
                amount_5 = draw_colored_square_dot_2 * 0.015625;
            }
        } else {
            if ((uint32)pointer_10 == 2) {
                value_7 = 0;
                scale_to_screen_pixels_5 = scale_to_screen_pixels_5 * 0.0078125;
                amount_8 = amount_9 - amount_7;
                while (value_7 != 14) {
                    if (value_7 > 5) {
                        value_12 = value_7 - 10;
                        if ((uint32)(value_7 - 6) < 4)
                            value_12 = value_7 - 6;
                        value_9 = 44;
                        if ((uint32)(value_7 - 6) >= 4)
                            value_9 = 59;
                        value_13 = 20 * value_12;
                        value_11 = value_9 + 10;
                        value_8 = value_13 + 27;
                        value_10 = value_13 + 41;
                    } else {
                        value_8 = menu_widgets_data_2c5c80[4 * value_7];
                        value_9 = menu_widgets_data_2c5c80[4 * value_7 + 1];
                        value_10 = menu_widgets_data_2c5c80[4 * value_7 + 2];
                        value_11 = menu_widgets_data_2c5c80[4 * value_7 + 3];
                    }
                    shifted_accent_color_2 = value_34;
                    if (!value_7)
                        shifted_accent_color_2 = 0;
                    draw_filled_rect(
                        row_alpha, effect_shape_layer, shifted_accent_color_2, amount_11,
                        scale_to_screen_pixels_5 * (double)value_8 + amount_8, scale_to_screen_pixels_5 * (double)value_9 + amount_10,
                        scale_to_screen_pixels_5 * (double)(value_10 - value_8), scale_to_screen_pixels_5 * (double)(value_11 - value_9));
                    ++value_7;
                }
            }
            value_6 = (char)pointer_10;
        }
        amount_3 = amount_9 - amount_7;
        if ((value_6 & 1) != 0) {
            value_14 = 0;
            value_15 = 0;
            value_16 = value_38 + 96LL * value_36;
            pointer_2 = (int *)&pointer_8[8 * value_36];
            *(uint64 *)&amount_11 = &buffer_1[2 * value_36];
            while (value_14 != 96) {
                if (*(&value_39 + 2 * value_15)) {
                    if (*(uint32 *)(value_16 + value_14 + 232)) {
                        pack_color_argument((uint32) * (&value_40 + 2 * value_15), value_43 && (uint32)pointer_10 == 1 && value_14 == 48);
                        tinted_picture = update_tinted_picture(row_alpha_5, pointer_6, value_16 + value_14 + 208,
                                                               value_16 + value_14 + 3856, value_16 + value_14 + 2032, pointer_2);
                        *(uint8 *)(*(uint64 *)&amount_11 + value_15) = tinted_picture;
                    }
                }
                ++value_15;
                value_14 += 48;
                ++pointer_2;
            }
        }
        row_alpha = row_alpha_5;
        pointer_1 = (Vec256 *)value_38;
        value_1 = value_35;
    LABEL_52:
        visible_row_height_count = visible_row_height_count_2;
        ++value_1;
    }
    pointer_4 = pointer_1 + 187;
    for (j = 0; j != 38; ++j) {
        value_29 = j & 0xFFFFFFFE;
        result = j & 1;
        pointer_5 = &pointer_4->m256i_i8[value_29];
        value_30 = buffer_1[value_29 + result];
        if (pointer_5[result] != value_30) {
            row_alpha_3 = row_alpha_5;
            pointer_5[result] = value_30;
            result = set_flash_property(row_alpha_3, (int64)&pointer_7[96 * (j >> 1) + 48 * result], "visible", 2u, value_30);
        }
    }
    return result;
}

// Probably: says whether a side panel should show on the start page for kind 51.
int64 is_start_panel_shown() {
    int active_theme_id, is_new_menu_style_active_2;
    int64 result;

    active_theme_id = get_active_theme_id();
    result = 0;
    if (active_theme_id == 51) {
        if ((*(uint64 *)0x9200000890)) {
            if ((*(uint64 *)0x920000088C) && !menu_page_number) {
                is_new_menu_style_active_2 = is_new_menu_style_active();
                result = 1;
                if (!is_new_menu_style_active_2)
                    return start_panel_state != 1;
            }
        } else {
            return 1;
        }
    }
    return result;
}

// Probably: says whether a side panel should show on the start page for kind 54.
int64 is_home_panel_shown(void) {
    int active_theme_id, is_new_menu_style_active_2;
    int64 result;

    active_theme_id = get_active_theme_id();
    result = 0;
    if (active_theme_id == 54 && !menu_page_number) {
        is_new_menu_style_active_2 = is_new_menu_style_active();
        result = 1;
        if (is_new_menu_style_active_2) {
            if ((*(uint64 *)0x9200000890))
                return (*(uint64 *)0x920000088C) != 0;
        }
    }
    return result;
}

// Probably: says whether a side panel object exists for page kind 54.
int64 is_side_panel_active() {
    int64 value_1;

    LOW32(value_1) = 0;
    if ((uint32)get_active_theme_id() == 54) {
        if ((*(uint64 *)0x9200000888)) {
            LOW32(value_1) = 0;
            if (!(uint32)is_picture_feature_enabled(0))
                return long_31c4c0 != 0;
        }
    }
    return (uint32)value_1;
}

// Builds and scrolls a formatted multi line text panel with images.
char draw_rich_text_panel(int64 arg_1, int arg_2) {
    int64 current_menu_bitmap_object, value_1, value_2, i, row_alpha, value_3, row_alpha_2, j, text, row_alpha_3, value_4,
        current_menu_page_number_2, value_7, value_10;
    int64 value_13, k, value_24, n, value_29, value_31, row_alpha_4, row_label_object, value_32, value_33, value_34, value_36,
        tinted_picture, value_39;
    int64 row_alpha_5, row_label_object_2, value_42, row_alpha_6, text_7, value_43, value_46, value_47, value_48, scale_to_screen_pixels_6,
        value_49, row_alpha_7;
    uint32 current_menu_page_number, value_5, shifted_accent_color, shifted_accent_color_4, finish_joaat_hash_2, joaat_hash, value_38,
        tinted_picture_2, current_menu_page_number_3;
    double scale_to_screen_pixels_2, amount_1, scale_to_screen_pixels_3, scale_to_screen_pixels_5, amount_2, amount_3, amount_4,
        text_height_prefix, amount_5, amount_6, amount_7, amount_8;
    char value_6, value_23;
    int current_is_video_theme_playing, selected_theme_id, effective_theme_index, value_8, value_9, value_12, value_14,
        shifted_accent_color_2, value_17, shifted_accent_color_3, value_18, value_19, value_20, scale_to_pixel_int_2;
    int value_21, value_22, joaat_hash_2, value_25, value_26, value_27, value_28, value_35, value_40, value_41, visible_row_height_count,
        value_44, value_45;
    uint64 value_11, m;
    uint8 value_15, value_16;
    bool value_30, value_50;
    uint16 append_string_5, value_37;
    Vec128 vector_1, scale_to_screen_pixels_4, vector_2, vector_3;
    Vec256 *pointer_1;
    uint8 *current_menu_html_text_buffer;
    uint8 *text_2;
    uint8 *pointer_2;
    char *text_1;
    uint8 *current_menu_html_text_buffer_2;
    char *text_3;
    uint8 *current_menu_html_text_buffer_3;
    char *text_4;
    uint8 *append_string_2;
    uint8 *append_string_3;
    char *text_5;
    uint8 *append_string_4;
    uint8 *append_number_2;
    uint8 *pointer_3;
    char *format_hex_color_2;
    char *text_6;
    uint8 *panel_paragraph_tag;
    char *hash_table_entry;
    uint8 *panel_paragraph_tag_2;
    uint64 buffer_1[25];
    int64 *pointer_4;

    LOW32(amount_8) = arg_2;
    current_menu_bitmap_object = menu_bitmap_object;
    current_menu_page_number = menu_page_number;
    pointer_1 = (Vec256 *)(menu_bitmap_object + 8);
    LOW32(vector_3.m128d_f64[0]) = get_page_note_rows(menu_page_number, &pointer_4);
    current_menu_page_number_3 = current_menu_page_number;
    LOW32(value_1) = count_page_options(current_menu_page_number);
    value_45 = value_1;
    value_2 = (int64)pointer_1;
    if (*(double *)&current_menu_bitmap_object == 0.0)
        value_2 = 0;
    value_46 = value_2;
    if (*(double *)&current_menu_bitmap_object != 0.0) {
        row_alpha_7 = arg_1;
        amount_7 = *(double *)&current_menu_bitmap_object;
        if (pointer_1->m256i_i64[0] == 0x3154584554484352LL &&
            (value_1 = AT(uint64, current_menu_bitmap_object, 16), value_1 == (*(uint64 *)0x9200001008))) {
            if (!AT(uint32, current_menu_bitmap_object, 96))
                return value_1;
        } else {
            memset(pointer_1, 0, 0x12A0u);
            AT(uint64, current_menu_bitmap_object, 8) = 0x3154584554484352LL;
            AT(uint64, current_menu_bitmap_object, 16) = (*(uint64 *)0x9200001008);
            for (i = 24; i != 4536; i += 48)
                clear_flash_value(current_menu_bitmap_object + i);
            row_alpha = row_alpha_7;
            LOW8(value_1) = game_214F9B0(row_alpha_7, current_menu_bitmap_object + 24, "flash.display.Sprite", 0, 0, 0);
            if (!(uint8)value_1)
                return value_1;
            value_3 = current_menu_bitmap_object + 24;
            invoke_flash_method(row_alpha, 0x9200001018LL, "addChild", current_menu_bitmap_object + 24, 1u);
            game_214F9B0(row_alpha, current_menu_bitmap_object + 120, "flash.geom.Rectangle", 0, 0, 0);
            create_flash_object(row_alpha, current_menu_bitmap_object + 168, "flash.net.URLRequest");
            row_alpha_2 = row_alpha_7;
            for (j = 216; j != 1656; j += 48) {
                text = *(uint64 *)&amount_7 + j;
                if ((uint32)create_flash_object(row_alpha_2, *(uint64 *)&amount_7 + j, "flash.display.Loader")) {
                    set_flash_property(row_alpha_2, text, "visible", 2u, 0);
                    invoke_flash_method(row_alpha_2, value_3, "addChild", text, 1u);
                }
            }
            row_alpha_3 = row_alpha_7;
            value_4 = value_46 + 64;
            LOW32(value_1) = create_flash_text_field(row_alpha_7, value_3, value_46 + 64, 0x92000010A8LL);
            *(double *)&current_menu_bitmap_object = amount_7;
            if (!(uint32)value_1)
                return value_1;
            set_flash_property(row_alpha_3, value_4, "multiline", 2u, 1);
            set_flash_property(row_alpha_3, value_4, "wordWrap", 2u, 1);
            set_flash_property(row_alpha_3, value_4, "selectable", 2u, 0);
            set_flash_property(row_alpha_3, value_4, "visible", 2u, 1);
        }
        amount_3 = *(double *)&menu_side_padding + *(double *)&screen_stage_width;
        amount_4 = *(double *)&menu_side_padding * -2.0 + *(double *)&screen_stage_height;
        scale_to_screen_pixels_2 = AS(double, scale_to_screen_pixels(10.0));
        value_5 = LOW32(vector_3.m128d_f64[0]);
        current_menu_page_number_2 = current_menu_page_number_3;
        *(double *)&scale_to_screen_pixels_6 = scale_to_screen_pixels_2;
        value_6 = LOW32(amount_8) == 0 || LOW32(vector_3.m128d_f64[0]) == 0;
        if (!value_6 && (menu_widgets_int_31c894 != game_native_call_count || menu_widgets_int_2cd2b8 != current_menu_page_number_3)) {
            value_50 = LOW32(amount_8) == 0 || LOW32(vector_3.m128d_f64[0]) == 0;
            menu_widgets_int_2cd2b8 = current_menu_page_number_3;
            menu_widgets_int_31c894 = game_native_call_count;
            current_is_video_theme_playing = is_video_theme_playing;
            selected_theme_id = get_selected_theme_id();
            effective_theme_index = get_effective_theme_index(selected_theme_id);
            value_48 = current_menu_bitmap_object + 72;
            value_7 = 1LL << effective_theme_index;
            if (current_is_video_theme_playing && (value_7 & 0x2012) != 0) {
                value_8 = 3;
            } else {
                value_8 = 2 * (effective_theme_index == 53);
                if ((value_7 & 0xAEFFFFF7D7279FLL) == 0)
                    value_8 = 2;
                if (!current_is_video_theme_playing)
                    value_8 = 2;
            }
            apply_text_filter(row_alpha_7, value_48, value_8);
            value_9 = 0;
            amount_6 = *(double *)&pointer_4;
            if (is_flash_menu_ready) {
                value_10 = 0x9200001008LL;
                LOW8(value_10) = (*(uint64 *)0x9200000898) != 0;
            } else {
                value_10 = 0;
            }
            current_menu_html_text_buffer = (uint8 *)menu_html_text_buffer;
            *(uint64 *)&amount_8 = menu_html_text_buffer + 7104;
            *(uint64 *)&amount_5 = value_5;
            LOW8(value_10) = value_10 ^ 1;
            amount_1 = 0.0;
            LOW32(vector_3.m128d_f64[0]) = -1;
            value_49 = 0;
            value_47 = value_10;
        LABEL_33:
            if (*(uint64 *)&amount_1 != *(uint64 *)&amount_5) {
                text_height_prefix = amount_1;
                text_2 = *(uint8 **)(*(uint64 *)&amount_6 + 8LL * *(uint64 *)&amount_1);
                if (text_2)
                    value_11 = (uint64)translate_text(text_2);
                else
                    value_11 = 0;
                while (1) {
                    *(uint64 *)&vector_2.m128d_f64[0] = 16LL * LOW32(vector_3.m128d_f64[0]);
                    while (1) {
                        while (1) {
                            if (!value_11 || (value_12 = *(uint8 *)value_11, !*(uint8 *)value_11) ||
                                (uint64)current_menu_html_text_buffer >= *(uint64 *)&amount_8) {
                                *(uint64 *)&amount_1 = *(uint64 *)&text_height_prefix + 1LL;
                                goto LABEL_33;
                            }
                            if (!value_9)
                                break;
                            pointer_2 = (uint8 *)(value_11 + 1);
                            if ((uint8)value_12 == 123) {
                                text_1 = (char *)(value_11 + 1);
                                value_13 = (int64)&pointer_2[~value_11];
                                for (k = 8;; --k) {
                                    if (!*text_1)
                                        goto LABEL_54;
                                    if (*text_1 == 125)
                                        break;
                                    if (value_13 > 11)
                                        goto LABEL_54;
                                    ++text_1;
                                    ++value_13;
                                }
                                value_14 = (uint8)*pointer_2;
                                if (value_14 != 118 && value_14 != 97) {
                                    switch (value_14) {
                                    case 'c':
                                        if (AT(uint8, value_11, 2) != 58 || k != 0)
                                            goto LABEL_97;
                                        append_string_3 = append_string(current_menu_html_text_buffer, "<font color=\"#");
                                        current_menu_html_text_buffer_2 = append_string_3 + 6;
                                        *(uint32 *)append_string_3 = AT(uint32, value_11, 3);
                                        *((uint16 *)append_string_3 + 2) = AT(uint16, value_11, 7);
                                        break;
                                    case 's':
                                        if (AT(uint8, value_11, 2) != 58)
                                            goto LABEL_97;
                                        text_5 = (char *)(value_11 + 3);
                                        value_19 = 0;
                                        while (text_5 < text_1) {
                                            value_20 = *text_5++;
                                            value_19 = 10 * value_19 + value_20 - 48;
                                        }
                                        append_string_4 = append_string(current_menu_html_text_buffer, "<font size=\"");
                                        scale_to_pixel_int_2 = scale_to_pixel_int((double)value_19);
                                        append_number_2 = append_number(append_string_4, scale_to_pixel_int_2);
                                    LABEL_94:
                                        current_menu_html_text_buffer_2 = append_number_2;
                                        break;
                                    case '/':
                                        current_menu_html_text_buffer_2 = current_menu_html_text_buffer;
                                        text_3 = "</font>";
                                        goto LABEL_96;
                                    default:
                                        goto LABEL_97;
                                    }
                                    text_3 = "\">";
                                LABEL_96:
                                    current_menu_html_text_buffer = append_string(current_menu_html_text_buffer_2, text_3);
                                LABEL_97:
                                    value_11 = (uint64)(text_1 + 1);
                                    goto LABEL_66;
                                }
                                if (k != 7)
                                    goto LABEL_97;
                                append_string_2 = append_string(current_menu_html_text_buffer, "<font color=\"");
                                if (*pointer_2 == 118) {
                                    shifted_accent_color = get_shifted_accent_color(24);
                                } else {
                                    shifted_accent_color_4 = get_shifted_accent_color(6);
                                    shifted_accent_color = mix_colors(shifted_accent_color_4, 0xFFFFFFu, 35);
                                }
                                format_hex_color_2 = format_hex_color_1b9a5a(shifted_accent_color);
                                append_number_2 = append_string(append_string_2, format_hex_color_2);
                                goto LABEL_94;
                            }
                            switch (value_12) {
                            case 62:
                                current_menu_html_text_buffer_3 = current_menu_html_text_buffer;
                                text_4 = "&gt;";
                                goto LABEL_64;
                            case 38:
                                current_menu_html_text_buffer_3 = current_menu_html_text_buffer;
                                text_4 = "&amp;";
                            LABEL_64:
                                current_menu_html_text_buffer = append_string(current_menu_html_text_buffer_3, text_4);
                                goto LABEL_65;
                            case 60:
                                current_menu_html_text_buffer_3 = current_menu_html_text_buffer;
                                text_4 = "&lt;";
                                goto LABEL_64;
                            case 10:
                                value_9 = 0;
                                current_menu_html_text_buffer = append_string(current_menu_html_text_buffer, "</font></p>");
                                ++value_11;
                                if (LOW_INT32(vector_3.m128d_f64[0]) >= 0) {
                                    value_11 = (uint64)pointer_2;
                                    *(uint16 *)(long_31c898 + *(uint64 *)&vector_2.m128d_f64[0] + 2) =
                                        (uint16)current_menu_html_text_buffer - menu_html_text_buffer;
                                }
                                break;
                            default:
                            LABEL_54:
                                *(uint16 *)current_menu_html_text_buffer++ = (uint8)value_12;
                            LABEL_65:
                                ++value_11;
                            LABEL_66:
                                value_9 = 1;
                                break;
                            }
                        }
                        shifted_accent_color_2 = get_shifted_accent_color(38);
                        value_15 = *(uint8 *)value_11;
                        value_16 = AT(uint8, value_11, 1);
                        value_17 = value_49;
                        shifted_accent_color_3 = shifted_accent_color_2;
                        if (value_16 != 32) {
                            if (value_15 == 45) {
                                value_18 = 0;
                                goto LABEL_121;
                            }
                            value_18 = 0;
                            if (value_15 ^ 0x7B | value_16 ^ 0x69 || AT(uint8, value_11, 2) != 58) {
                                finish_joaat_hash_2 = 0;
                            } else {
                                pointer_3 = (uint8 *)(value_11 + 3);
                                for (m = 0;; ++m) {
                                    value_21 = (uint8)pointer_3[m];
                                    if (!pointer_3[m] || value_21 == 125 || (uint8)value_21 == 58 || m > 0x2E)
                                        break;
                                    *((uint8 *)buffer_1 + m) = value_21;
                                }
                                *((uint8 *)buffer_1 + m) = 0;
                                joaat_hash = update_joaat_hash(0, "blip_");
                                joaat_hash_2 = update_joaat_hash(joaat_hash, buffer_1);
                                finish_joaat_hash_2 = finish_joaat_hash(joaat_hash_2);
                                value_23 = pointer_3[m];
                                if (value_23 == 58) {
                                    value_24 = value_11 + m + 4;
                                    shifted_accent_color_3 = 0;
                                    for (n = 0; n != 6; ++n) {
                                        value_25 = 16 * shifted_accent_color_3;
                                        value_26 = AT(char, value_24, n) | 0x20;
                                        value_27 = value_26 - 87;
                                        if ((char)(AT(uint8, value_24, n) | 0x20) < 97)
                                            value_27 = value_26 - 48;
                                        shifted_accent_color_3 = value_25 | value_27;
                                    }
                                    text_6 = (char *)(value_11 + m + 10);
                                    value_23 = *text_6;
                                } else {
                                    text_6 = &pointer_3[m];
                                }
                                value_17 = value_49;
                                value_11 = (uint64)&text_6[value_23 == 125];
                                value_18 = 0;
                            }
                            goto LABEL_113;
                        }
                        value_18 = 0;
                        if (value_15 == 35) {
                            value_44 = 1;
                        LABEL_101:
                            value_22 = value_44;
                            goto LABEL_102;
                        }
                        if (value_15 != 45) {
                            if (value_15 != 62) {
                                finish_joaat_hash_2 = 0;
                                goto LABEL_114;
                            }
                            value_44 = 2;
                            goto LABEL_101;
                        }
                        value_18 = 1618655526;
                        value_22 = 0;
                    LABEL_102:
                        finish_joaat_hash_2 = value_18;
                        value_11 += 2LL;
                        value_18 = value_22;
                    LABEL_113:
                        value_15 = *(uint8 *)value_11;
                    LABEL_114:
                        if (value_15 != 10)
                            break;
                        panel_paragraph_tag = build_panel_paragraph_tag(current_menu_html_text_buffer, 3);
                        current_menu_html_text_buffer = append_string(panel_paragraph_tag, " </font></p>");
                        ++value_11;
                        value_9 = 0;
                    }
                    if (!((uint8)value_47 | (finish_joaat_hash_2 == 0))) {
                        LOW32(vector_2.m128d_f64[0]) = finish_joaat_hash_2;
                        hash_table_entry = find_hash_table_entry(finish_joaat_hash_2);
                        if (hash_table_entry) {
                            value_28 = *((uint32 *)hash_table_entry + 1);
                            if (value_28 != 0 && value_17 < 30) {
                                LOW32(vector_3.m128d_f64[0]) = value_17;
                                value_29 = 16LL * value_17;
                                value_30 = LOW32(vector_2.m128d_f64[0]) == 1618655526;
                                value_31 = long_31c898;
                                AT(uint16, long_31c898, value_29) = (uint16)current_menu_html_text_buffer - menu_html_text_buffer;
                                *(uint32 *)(value_31 + value_29 + 4) = value_28;
                                *(uint32 *)(value_31 + value_29 + 8) = shifted_accent_color_3;
                                value_49 = (uint32)(value_17 + 1);
                                *(uint8 *)(value_31 + value_29 + 12) = value_30;
                                goto LABEL_122;
                            }
                        }
                    }
                LABEL_121:
                    LOW32(vector_3.m128d_f64[0]) = -1;
                LABEL_122:
                    current_menu_html_text_buffer = build_panel_paragraph_tag(current_menu_html_text_buffer, value_18);
                    value_9 = 1;
                }
            }
            if (value_9) {
                append_string_5 = (uint16)append_string(current_menu_html_text_buffer, "</font></p>");
                if (LOW_INT32(vector_3.m128d_f64[0]) >= 0)
                    *(uint16 *)(long_31c898 + 16LL * LOW32(vector_3.m128d_f64[0]) + 2) = append_string_5 - menu_html_text_buffer;
            }
            scale_to_screen_pixels_3 = 0.0;
            amount_8 = 0.0;
            if ((uint32)value_49) {
                vector_3.m128d_f64[0] = AS(double, scale_to_screen_pixels(44.0));
                scale_to_screen_pixels_3 = AS(double, scale_to_screen_pixels(14.0)) + vector_3.m128d_f64[0];
            }
            vector_3.m128d_f64[0] = scale_to_screen_pixels_3;
            row_alpha_4 = row_alpha_7;
            row_label_object = value_48;
            set_flash_property(row_alpha_7, value_48, "x", 5u, *(int64 *)&scale_to_screen_pixels_3);
            set_flash_property(row_alpha_4, row_label_object, "y", 5u, scale_to_screen_pixels_6);
            vector_1 = (Vec128) * (uint64 *)&amount_4;
            vector_1.m128d_f64[0] = amount_4 - vector_3.m128d_f64[0];
            set_flash_property(row_alpha_4, row_label_object, "width", 5u, COERCE__INT64(amount_4 - vector_3.m128d_f64[0]));
            value_32 = 0;
            panel_paragraph_tag_2 = build_panel_paragraph_tag(buffer_1, 0);
            append_string(panel_paragraph_tag_2, "X</font></p>");
            set_flash_property(row_alpha_4, row_label_object, "htmlText", 6u, buffer_1);
            get_flash_number_member(row_alpha_4, row_label_object, "textHeight");
            vector_3 = vector_1;
            value_33 = (int)value_49;
            value_34 = *(uint64 *)&amount_7 + 3096LL;
            value_47 = *(uint64 *)&amount_7 + 168LL;
            amount_5 = vector_1.m128d_f64[0] * 1.5;
            scale_to_screen_pixels_4 = (Vec128)(uint64)scale_to_screen_pixels_6;
            scale_to_screen_pixels_4.m128d_f64[0] = *(double *)&scale_to_screen_pixels_6 + 2.0;
            amount_6 = *(double *)&scale_to_screen_pixels_6 + 2.0;
            value_35 = -1;
            value_36 = 0;
            value_49 = (int)value_49;
            while (value_32 != 120) {
                if (value_36 < value_33 && (value_37 = *(uint16 *)(long_31c898 + 4 * value_32 + 2)) != 0) {
                    value_38 = *(uint16 *)(long_31c898 + 4 * value_32);
                    if (value_35 != value_38) {
                        if (*(uint16 *)(long_31c898 + 4 * value_32)) {
                            scale_to_screen_pixels_4.m128d_f64[0] = measure_text_height_prefix(row_alpha_7, value_46, value_38);
                            value_37 = *(uint16 *)(long_31c898 + 4 * value_32 + 2);
                        } else {
                            scale_to_screen_pixels_4 = (Vec128)0LL;
                        }
                        amount_8 = scale_to_screen_pixels_4.m128d_f64[0];
                    }
                    value_39 = row_alpha_7;
                    value_35 = value_37;
                    text_height_prefix = measure_text_height_prefix(row_alpha_7, value_46, value_37);
                    scale_to_screen_pixels_4.m128d_f64[0] = text_height_prefix - amount_8;
                    vector_2 =
                        v_blendvpd(vector_3, scale_to_screen_pixels_4, v_cmpltsd(scale_to_screen_pixels_4, (Vec128) * (uint64 *)&amount_5));
                    scale_to_screen_pixels_5 = AS(double, scale_to_screen_pixels(44.0));
                    amount_2 = min_double(scale_to_screen_pixels_5, vector_3.m128d_f64[0]) *
                               menu_widgets_data_241fb0[*(uint8 *)(long_31c898 + 4 * value_32 + 12) == 0];
                    *(double *)&buffer_1[20] = scale_to_screen_pixels_5 * 0.5 - amount_2 * 0.5;
                    *(double *)&buffer_1[21] = amount_8 + amount_6 + 0.5 * vector_2.m128d_f64[0] - amount_2 * 0.5;
                    *(double *)&buffer_1[22] = amount_2 * 0.015625;
                    *(double *)&buffer_1[23] = amount_2 * 0.015625;
                    buffer_1[24] = 0x3FF0000000000000LL;
                    tinted_picture_2 = update_tinted_picture(value_39, value_47, value_34 - 2880, value_34, value_34 - 1440,
                                                             (int *)(*(uint64 *)&amount_7 + value_32 + 4536));
                    if (!tinted_picture_2)
                        menu_widgets_int_31c894 = ~game_native_call_count;
                    scale_to_screen_pixels_4 = (Vec128) * (uint64 *)&text_height_prefix;
                    value_33 = value_49;
                    tinted_picture = tinted_picture_2;
                    amount_8 = text_height_prefix;
                } else {
                    tinted_picture = 0;
                }
                set_flash_property(row_alpha_7, value_34 - 2880, "visible", 2u, tinted_picture);
                ++value_36;
                value_32 += 4;
                value_34 += 48;
            }
            row_alpha_5 = row_alpha_7;
            row_label_object_2 = value_48;
            set_flash_property(row_alpha_7, value_48, "htmlText", 6u, menu_html_text_buffer);
            get_flash_number_member(row_alpha_5, row_label_object_2, "textHeight");
            amount_8 = scale_to_screen_pixels_4.m128d_f64[0];
            set_flash_property(row_alpha_5, row_label_object_2, "height", 5u,
                               COERCE__INT64(scale_to_screen_pixels_4.m128d_f64[0] + *(double *)&scale_to_screen_pixels_6));
            current_menu_page_number_2 = current_menu_page_number_3;
            value_40 = (int)((*(double *)&scale_to_screen_pixels_6 * 2.0 + amount_8) / *((double *)&menu_row_height + 1) + 0.99);
            if (rich_text_rows_per_page != value_40 || current_menu_page_number_3 != text_panel_page_id) {
                value_41 = 1;
                if (value_40 >= 2)
                    value_41 = (int)((*(double *)&scale_to_screen_pixels_6 * 2.0 + amount_8) / *((double *)&menu_row_height + 1) + 0.99);
                rich_text_rows_per_page = value_41;
                text_panel_page_id = current_menu_page_number_3;
                ++game_native_call_count;
            }
            *(double *)&current_menu_bitmap_object = amount_7;
            value_6 = value_50;
        }
        vector_3.m128d_f64[0] =
            *((double *)&menu_row_height + 1) * (double)value_45 -
            (*((double *)&menu_row_height + 1) * (double)menu_scroll_top_index - *(double *)&list_scroll_animation_offset);
        amount_8 = max_double(vector_3.m128d_f64[0], 0.0);
        visible_row_height_count = get_visible_row_height_count(current_menu_page_number_2);
        value_42 = current_menu_bitmap_object + 24;
        amount_7 = (double)visible_row_height_count * *((double *)&menu_row_height + 1) - amount_8;
        row_alpha_6 = row_alpha_7;
        set_flash_property(row_alpha_7, current_menu_bitmap_object + 24, "visible", 2u, (amount_7 > 0.0) & (uint8)~value_6);
        LOW8(value_1) = value_6 | (amount_7 <= 0.0);
        if (!(uint8)value_1) {
            set_flash_property(row_alpha_6, value_42, "x", 5u, *(int64 *)&amount_3);
            set_flash_property(row_alpha_6, value_42, "y", 5u, COERCE__INT64(amount_8 + *(double *)&menu_first_row_position));
            buffer_1[0] = 0;
            text_7 = current_menu_bitmap_object + 120;
            value_43 = 0;
            *(double *)&buffer_1[1] = amount_8 - vector_3.m128d_f64[0];
            *(double *)&buffer_1[2] = amount_4;
            *(double *)&buffer_1[3] = amount_7;
            while (value_43 != 4) {
                set_flash_property(row_alpha_7, text_7, *(int64 *)((char *)&pointer_23fb60 + value_43 * 8), 5u, buffer_1[value_43]);
                ++value_43;
            }
            LOW8(value_1) = set_flash_member(row_alpha_7, value_42, "scrollRect", text_7);
        }
    }
    return value_1;
}

// Writes the HTML opening tag for one of three paragraph styles.
uint8 *build_panel_paragraph_tag(uint8 *pointer_1, int arg_1) {
    int64 value_1;
    bool value_2;
    int scale_to_pixel_int_2;
    uint32 shifted_accent_color, shifted_accent_color_2;
    char *text;
    uint8 *append_string_2;
    uint32 *theme_settings_block;
    uint8 *append_number_2;
    uint8 *append_string_3;
    uint8 *append_number_3;
    uint8 *append_string_4;
    char *format_hex_color_2;
    uint8 *append_string_5;

    value_1 = 0;
    value_2 = arg_1 == 1;
    text = "<p><font face=\"$font";
    if (value_2)
        text = "<p align=\"center\"><font face=\"$font";
    LOW8(value_1) = !value_2;
    append_string_2 = append_string(pointer_1, text);
    theme_settings_block = get_theme_settings_block();
    append_number_2 = append_number(append_string_2, theme_settings_block[2 * value_1 + 2]);
    append_string_3 = append_string(append_number_2, "\" size=\"");
    scale_to_pixel_int_2 = scale_to_pixel_int((double)menu_widgets_data_240ae4[arg_1] + *(double *)&menu_border_thickness);
    append_number_3 = append_number(append_string_3, scale_to_pixel_int_2);
    append_string_4 = append_string(append_number_3, "\" color=\"");
    if (arg_1 == 1) {
        shifted_accent_color = get_shifted_accent_color(26);
    } else if (arg_1 == 2) {
        shifted_accent_color_2 = get_shifted_accent_color(24);
        shifted_accent_color = mix_colors(shifted_accent_color_2, 0, 25);
    } else {
        shifted_accent_color = get_shifted_accent_color(23);
    }
    format_hex_color_2 = format_hex_color_1b9a5a(shifted_accent_color);
    append_string_5 = append_string(append_string_4, format_hex_color_2);
    return append_string(append_string_5, "\">");
}

// Draws a panel with coloured polygons for page kind 54.
char draw_alternate_side_panel(int64 row_alpha, int64 effect_shape_layer, int arg_1) {
    int is_home_panel_shown_2, visible_row_height_count, value_1, current_selected_menu_row, value_2, value_9;
    uint32 shifted_accent_color, shifted_accent_color_2, shifted_accent_color_3, shifted_accent_color_5, value_8, shifted_accent_color_6,
        shifted_accent_color_7;
    double scale_to_screen_pixels_2, amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, theme_opacity;
    Vec128 vector_1, vector_3, vector_5, vector_6;
    Vec128 vector_2, vector_4, vector_7, vector_8, vector_9;
    int64 value_3, value_4, value_5, effect_shape_layer_2, shifted_accent_color_4, value_6, i;
    bool value_7;
    void *pointer_1;
    uint8 buffer_1[192];
    uint8 buffer_2[16];
    uint32 *pointer_2;

    value_9 = arg_1;
    amount_7 = *((double *)&menu_row_height + 1) / 62.77;
    *(uint64 *)&vector_9.m128d_f64[0] = screen_stage_width;
    amount_8 = *(double *)&screen_stage_width + *(double *)&screen_stage_height;
    is_home_panel_shown_2 = is_home_panel_shown();
    if (is_home_panel_shown_2) {
        shifted_accent_color = get_shifted_accent_color(4);
        theme_opacity = get_theme_opacity(4) * 0.78;
        visible_row_height_count = get_visible_row_height_count((uint32)menu_page_number);
        vector_8.m128d_f64[0] = get_row_top_position(visible_row_height_count) + *(double *)&menu_stage_scale;
        vector_8.m128d_f64[0] = AS(double, scale_to_screen_pixels(14.0)) + vector_8.m128d_f64[0];
        *(uint64 *)&vector_7.m128d_f64[0] = screen_stage_height;
        scale_to_screen_pixels_2 = AS(double, scale_to_screen_pixels(56.0));
        LOW8(is_home_panel_shown_2) =
            draw_filled_rect(row_alpha, effect_shape_layer, shifted_accent_color, theme_opacity, vector_9.m128d_f64[0],
                             vector_8.m128d_f64[0], vector_7.m128d_f64[0], scale_to_screen_pixels_2);
    }
    vector_1 = (Vec128)0x4042800000000000uLL;
    value_1 = 0;
    *(double *)vector_1.m128_u64 = amount_7 * 37.0 + 0.5;
    vector_2 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_1));
    vector_3 = (Vec128)0x4010000000000000uLL;
    vector_8 = vector_2;
    *(double *)vector_3.m128_u64 = amount_7 * 4.0 + 0.5;
    vector_4 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_3));
    vector_5 = (Vec128)0x4023333333333333uLL;
    vector_7 = vector_4;
    *(double *)vector_5.m128_u64 = amount_7 * 9.6 + 0.5;
    amount_5 = vector_2.m128d_f64[0] * 0.5;
    amount_6 = amount_8 - v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_5)).m128d_f64[0] - vector_2.m128d_f64[0];
    amount_4 = amount_6 + vector_2.m128d_f64[0] - vector_4.m128d_f64[0];
    while (value_1 < value_9 && !menu_bitmap_target) {
        is_home_panel_shown_2 = get_menu_row((char **)(uint32)menu_page_number, value_1 + menu_scroll_top_index, buffer_2, buffer_1);
        if (!is_home_panel_shown_2)
            goto LABEL_28;
        current_selected_menu_row = selected_menu_row;
        value_2 = value_1 + menu_scroll_top_index;
        vector_9.m128d_f64[0] = *((double *)&menu_row_height + 1);
        theme_opacity = *((double *)&menu_row_height + 1) * (double)value_1 + *(double *)&menu_first_row_position;
        vector_9.m128d_f64[0] =
            vector_9.m128d_f64[0] * 0.5 + theme_opacity - get_style_offset((uint32)value_1) + *(double *)&list_scroll_animation_offset;
        if (buffer_2[0] == 1) {
            value_6 = 37;
            if (value_2 == current_selected_menu_row)
                value_6 = 25;
            shifted_accent_color_5 = get_shifted_accent_color(value_6);
            value_5 = row_alpha;
            effect_shape_layer_2 = effect_shape_layer;
            shifted_accent_color_4 = shifted_accent_color_5;
            pointer_1 = &data_2c5b20;
            amount_3 = amount_8;
            amount_2 = vector_9.m128d_f64[0];
            goto LABEL_20;
        }
        if (buffer_2[0] == 2) {
            value_3 = 25;
            if (value_2 != current_selected_menu_row)
                value_3 = (uint32)(*pointer_2 == 0) + 34;
            shifted_accent_color_2 = get_shifted_accent_color(value_3);
            vector_6 = (Vec128) * (uint64 *)&vector_9.m128d_f64[0];
            amount_1 = vector_7.m128d_f64[0];
            if (*pointer_2)
                amount_1 = vector_8.m128d_f64[0];
            *(double *)vector_6.m128_u64 = vector_9.m128d_f64[0] - amount_5 + 0.5;
            LOW32(theme_opacity) = shifted_accent_color_2;
            vector_9 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_6));
            draw_filled_rect(row_alpha, effect_shape_layer, shifted_accent_color_2, 1.0, amount_6, vector_9.m128d_f64[0],
                             vector_8.m128d_f64[0], amount_1);
            if (*pointer_2) {
                value_4 = 27;
                if (value_2 == current_selected_menu_row)
                    value_4 = 6;
                shifted_accent_color_3 = get_shifted_accent_color(value_4);
                value_5 = row_alpha;
                effect_shape_layer_2 = effect_shape_layer;
                shifted_accent_color_4 = shifted_accent_color_3;
                pointer_1 = &data_2c5b68;
                amount_2 = vector_9.m128d_f64[0] + amount_5;
                amount_3 = amount_8;
            LABEL_20:
                LOW8(is_home_panel_shown_2) = fill_scaled_polygon(value_5, effect_shape_layer_2, shifted_accent_color_4, pointer_1, 6,
                                                                  AS(vec_f4, amount_3), AS(vec_f4, amount_2), AS(vec_f4, amount_7));
                goto LABEL_28;
            }
            shifted_accent_color_7 = LOW32(theme_opacity);
            draw_filled_rect(row_alpha, effect_shape_layer, LOW32(theme_opacity), 1.0, amount_6, vector_9.m128d_f64[0],
                             vector_7.m128d_f64[0], vector_8.m128d_f64[0]);
            draw_filled_rect(row_alpha, effect_shape_layer, shifted_accent_color_7, 1.0, amount_4, vector_9.m128d_f64[0],
                             vector_7.m128d_f64[0], vector_8.m128d_f64[0]);
            LOW8(is_home_panel_shown_2) = draw_filled_rect(row_alpha, effect_shape_layer, shifted_accent_color_7, 1.0, amount_6,
                                                           vector_8.m128d_f64[0] + vector_9.m128d_f64[0] - vector_7.m128d_f64[0],
                                                           vector_8.m128d_f64[0], vector_7.m128d_f64[0]);
        } else {
            LOW8(is_home_panel_shown_2) = buffer_2[0] - 3;
            if ((uint8)(buffer_2[0] - 3) <= 1u) {
                value_7 = value_2 == current_selected_menu_row;
                value_8 = 36;
                LOW8(is_home_panel_shown_2) = 25;
                if (value_7)
                    value_8 = 25;
                for (i = 0; i != 48; i += 24) {
                    shifted_accent_color_6 = get_shifted_accent_color(value_8);
                    LOW8(is_home_panel_shown_2) =
                        fill_scaled_polygon(row_alpha, effect_shape_layer, shifted_accent_color_6, (char *)&data_2c5b20 + i + 24, 6,
                                            AS(vec_f4, amount_8), AS(vec_f4, vector_9.m128d_f64[0]), AS(vec_f4, amount_7));
                }
            }
        }
    LABEL_28:
        ++value_1;
    }
    return is_home_panel_shown_2;
}

// Creates and draws the frame and mask of the preview window. Careful: this C does not know where the original
// gets r8, r9, rcx, rdx from; the ELF uses the exact code.
int64 draw_preview_window_frame(int64 row_alpha, uint32 arg_1, double amount_1) {
    uint32 value_1, value_5;
    int64 value_2, value_4, value_7, value_9, value_10, value_11, value_12, effect_shape_layer;
    bool value_3, value_6;
    double flash_number, theme_opacity, amount_2, corner_radius, scale_to_screen_pixels_2, scale_to_screen_pixels_3, amount_3, amount_4,
        amount_5, theme_opacity_2, amount_6, amount_7, shifted_accent_color;
    int selected_theme_id, active_theme_id;
    int value_8;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    Vec256 vector_1;
    uint32 *theme_settings_block;
    uint32 *theme_settings_block_2;
    uint8 buffer_1[56];

    // Never set in the original either: leftovers of the registers.
    value_9 = 0;
    value_10 = 0;
    value_11 = 0;
    value_12 = 0;
    value_1 = 0;
    if ((*(uint64 *)0x9200000800)) {
        value_2 = (*(uint64 *)0x9200000800) + 31744LL;
        if ((*(uint64 *)0x9200000800) != -31744 && *(uint64 *)value_2 == 0x52554C4258464748LL &&
            *(uint64 *)((*(uint64 *)0x9200000800) + 31752LL) == (*(uint64 *)0x9200001008) && (*(uint64 *)0x9200002198)) {
            value_3 = *(uint32 *)((*(uint64 *)0x9200000800) + 32280LL) == 0;
            value_4 = (*(uint64 *)0x9200000800) + 32256LL;
            amount_7 = amount_1;
            if (value_3) {
                if (!arg_1 ||
                    !(uint32)ensure_flash_shape(row_alpha, (*(uint64 *)0x9200000800) + 32256LL, (*(uint64 *)0x9200000800) + 32304LL))
                    return value_1;
                vector_1 = block_245140;
                wide_6 = 0u;
                if ((uint8)game_21516D0(row_alpha, (*(uint64 *)0x9200001038), &vector_1, "getChildIndex", 0x9200002180LL, 1))
                    flash_number = get_flash_number(&vector_1) + 1.0;
                else
                    flash_number = 0.0;
                wide_2 = AT(uint128, value_2, 528);
                wide_1 = AT(uint128, value_2, 512);
                wide_5 = AT(uint128, value_2, 544);
                wide_3 = wide_1;
                wide_4 = wide_2;
                set_flash_number(buffer_1, flash_number);
                invoke_flash_method(row_alpha, 0x9200001018LL, "addChildAt", &wide_3, 2u);
                clear_flash_value(value_2 + 608);
                if ((uint8)game_214F9B0(row_alpha, value_2 + 608, "flash.display.Shape", 0, 0, 0)) {
                    invoke_flash_method(row_alpha, 0x9200001018LL, "addChild", value_2 + 608, 1u);
                    clear_flash_value(value_2 + 656);
                    get_flash_member(row_alpha, value_2 + 608, "graphics", value_2 + 656);
                    set_flash_member(row_alpha, value_2 + 512, "mask", value_2 + 608);
                } else {
                    AT(uint32, value_2, 632) = 0;
                }
                menu_widgets_long_31cfc8 = 0;
                write_log_line("preview chrome: shape %d mask %d", AT(uint32, value_2, 584) != 0, AT(uint32, value_2, 680) != 0);
                value_4 = value_2 + 512;
            }
            set_flash_property(row_alpha, value_4, "visible", 2u, arg_1);
            if (arg_1 && AT(uint32, value_2, 584)) {
                active_theme_id = get_active_theme_id();
                if (active_theme_id == 50) {
                    value_5 = 0;
                    value_6 = 1;
                } else {
                    selected_theme_id = get_selected_theme_id();
                    value_7 = 1LL << get_effective_theme_index(selected_theme_id);
                    value_8 = (value_7 & 0x20000040000672LL) == 0;
                    value_6 = (value_7 & 0x20000040000672LL) != 0;
                    value_5 = 2 * value_8;
                }
                theme_opacity = amount_7 + *((double *)&menu_row_height + 1);
                shifted_accent_color = *(double *)&menu_bottom_margin;
                amount_6 = amount_7 + *((double *)&menu_row_height + 1);
                if (value_6)
                    theme_opacity = get_theme_opacity(0);
                else
                    get_panel_opacity();
                theme_opacity_2 = theme_opacity;
                amount_6 = shifted_accent_color + amount_6;
                shifted_accent_color = shifted_accent_color * 7.0 + amount_7 * 5.0 + 3.0 * *(double *)&menu_layout_revision_value +
                                       *(double *)&menu_panel_width;
                shifted_accent_color = (double)(uint32)get_shifted_accent_color(value_5) + shifted_accent_color;
                shifted_accent_color = (double)(uint32)get_shifted_accent_color(value_5 | 1) * 3.0 + shifted_accent_color + theme_opacity_2;
                shifted_accent_color = (double)(int)get_active_theme_id() * 11.0 + shifted_accent_color;
                shifted_accent_color = (double)(uint32)get_shifted_accent_color(0) * 0.5 + shifted_accent_color;
                amount_2 = (double)((2 * (uint8)(get_theme_settings_block()[10] >> value_5)) & 2) + shifted_accent_color +
                           (double)(uint32)(9 * int_30fef8);
                if (amount_2 != *(double *)&menu_widgets_long_31cfc8) {
                    shifted_accent_color = amount_2;
                    invoke_flash_method(row_alpha, value_2 + 560, "clear", 0, 0);
                    ((int64 (*)())prepare_header_bitmap)(row_alpha, 3, value_9, value_10, value_11, value_12, 0.0, 0.0,
                                                         *(double *)&menu_panel_width, amount_6, wide_3, *((uint64 *)&wide_3 + 1), wide_4,
                                                         *((uint64 *)&wide_4 + 1), wide_5, *((uint64 *)&wide_5 + 1));
                    load_gradient_colors(value_5);
                    amount_4 = *(double *)&menu_panel_width;
                    amount_5 = *((double *)&menu_row_height + 1);
                    theme_settings_block = get_theme_settings_block();
                    draw_gradient_box(row_alpha, (void *)(value_2 + 560), (theme_settings_block[10] >> value_5) & 1, 0.0, 0.0, amount_4,
                                      amount_5, theme_opacity_2, 0.0, 1.0);
                    amount_5 = *(double *)&menu_panel_width;
                    amount_3 = *(double *)&menu_bottom_margin;
                    amount_4 = amount_7 + *((double *)&menu_row_height + 1);
                    theme_settings_block_2 = get_theme_settings_block();
                    draw_gradient_box(row_alpha, (void *)(value_2 + 560), (theme_settings_block_2[10] >> value_5) & 1, 0.0, amount_4,
                                      amount_5, amount_3, theme_opacity_2, 0.0, 1.0);
                    draw_footer_decoration(row_alpha, value_2 + 560, *(double *)&menu_panel_width, *((double *)&menu_row_height + 1),
                                           *((double *)&menu_row_height + 1) + amount_7, amount_6);
                    set_flash_property(row_alpha, value_2 + 512, "alpha", 5u, 0x3FF0000000000000LL);
                    menu_widgets_long_31cfc8 = *(uint64 *)&shifted_accent_color;
                }
                set_flash_property(row_alpha, value_2 + 512, "x", 5u, menu_left_edge);
                set_flash_property(row_alpha, value_2 + 512, "y", 5u, menu_footer_height);
                value_1 = 1;
                if (AT(uint32, value_2, 680)) {
                    effect_shape_layer = value_2 + 656;
                    invoke_flash_method(row_alpha, effect_shape_layer, "clear", 0, 0);
                    if (active_theme_id == 50) {
                        amount_7 = *(double *)&menu_panel_width;
                        corner_radius = get_corner_radius(*(double *)&menu_panel_width, amount_6);
                        fill_rounded_shape(row_alpha, effect_shape_layer, 0, 1.0, *(double *)&menu_left_edge,
                                           *(double *)&menu_footer_height, amount_7, amount_6, corner_radius, corner_radius);
                    } else if ((uint32)get_active_theme_id() == 51) {
                        amount_7 = *(double *)&menu_left_edge;
                        scale_to_screen_pixels_2 = AS(double, scale_to_screen_pixels(2.0));
                        theme_opacity_2 = *(double *)&menu_footer_height - scale_to_screen_pixels_2;
                        amount_7 = amount_7 - scale_to_screen_pixels_2;
                        shifted_accent_color = *(double *)&menu_panel_width;
                        shifted_accent_color = AS(double, scale_to_screen_pixels(4.0)) + shifted_accent_color;
                        scale_to_screen_pixels_3 = AS(double, scale_to_screen_pixels(6.0));
                        draw_filled_rect(row_alpha, effect_shape_layer, 0, 1.0, amount_7, theme_opacity_2, shifted_accent_color,
                                         scale_to_screen_pixels_3 + amount_6);
                    } else {
                        draw_filled_round_rect(row_alpha, effect_shape_layer, 1.0, *(double *)&menu_left_edge,
                                               *(double *)&menu_footer_height, *(double *)&menu_panel_width, amount_6,
                                               *(double *)&menu_content_width, 0);
                    }
                }
            }
        }
    }
    return value_1;
}

// ============================================================================
//  Hud
//  The custom HUD: speedometers, gauges, drone display, status bars and their
//  shapes.
//
//  In this file:
//    Hooks And Visibility                         9
//    Text And Icons                               10
//    Speedometer                                  14
//    Speed Shapes                                 5
//    Drone Display                                3
//    Status Bars                                  4
//    Basic Shapes                                 6
// ============================================================================

#include "functions.h"

// ============================================================================
//  Hooks And Visibility
// ============================================================================

// Probably: puts one patched game pointer back if it still holds the menu's value.
int64 restore_patched_pointer(int arg_1, int64 arg_2) {
    int64 result, value_1;
    volatile int64 **value_2;

    result = arg_1;
    value_1 = 16LL * arg_1;
    if (*(uint64 *)((char *)&data_2d3ba0 + value_1 + 8)) {
        value_2 = (volatile int64 **)((char *)&data_2d3ba0 + value_1);
        result = read_game_global_pointer(data_222490[3 * arg_1]);
        if (*value_2 == (volatile int64 *)result)
            return atomic_compare_exchange(value_2[1], data_222490[3 * arg_1 + 1], arg_2);
    }
    return result;
}

// Probably: restores all three patched game pointers.
int64 restore_all_patched_pointers(void) {
    int64 i, result;
    int64 *pointer_1;

    pointer_1 = (int64 *)&data_2227e0;
    for (i = 0; i != 3; ++i)
        result = restore_patched_pointer(i, *pointer_1++);
    return result;
}

// Probably: fills a few fields and calls a function on a game interface.
int64 call_game_hud_method(int64 (*pointer_1)(int64, int64), int64 arg_1, int arg_2, int arg_3, float amount_1) {
    int64 result;

    result = read_game_global_pointer(GAME_B3B1B18);
    if (result) {
        if ((*(uint64 *)GAME_B3A9500)) {
            AT(uint32, arg_1, 44) = arg_3;
            AT(uint32, arg_1, 64) = arg_2;
            AT(float, arg_1, 68) = amount_1;
            return pointer_1(result, arg_1);
        }
    }
    return result;
}

// Probably: returns the first listed slot that is set but not yet active.
int64 find_first_idle_slot(int64 arg_1) {
    int64 i, result, value_1;

    for (i = 0; i != 11; ++i) {
        result = (uint32)hud_data_26581e[i];
        if (i != 3 || (AT(uint8, arg_1, 5516) & 1) != 0) {
            value_1 = 32LL * hud_data_26581e[i];
            if (*(uint32 *)(arg_1 + value_1 + 5128)) {
                if (!*(uint8 *)(arg_1 + value_1 + 5152))
                    return result;
            }
        }
    }
    return 0xFFFFFFFFLL;
}

// Probably: waits some frames for the draw object, then clears hook state.
int64 finish_render_shutdown() {
    int64 current_original_portal_phase, result;

    current_original_portal_phase = original_portal_phase;
    portal_view_phase_pointer = 0;
    if (original_portal_phase) {
        if (!is_render_shutdown_started)
            render_shutdown_wait_frames = 0;
        if (AT(uint64, original_portal_phase, 1888) &&
            (result = (uint32)render_shutdown_wait_frames, ++render_shutdown_wait_frames, (uint32)result <= 0x3B)) {
            if (!is_render_shutdown_started)
                is_render_shutdown_started = 1;
        } else {
            if (int_2cd648)
                reset_portal_view_globals();
            int_2cd648 = 0;
            int_2c902c = -1;
            long_2cd7c0 = 0;
            long_2cd938 = 0;
            return (int64)remove_portal_view_phase(current_original_portal_phase);
        }
    }
    return result;
}

// Restores the hooked function table and clears render callbacks.
int64 remove_render_hook(void) {
    int64 result;

    if (render_hook_slot && *(uint8 **)render_hook_slot == &data_2f61f0)
        *(uint64 *)render_hook_slot = long_2f61c8;
    render_hook_slot = 0;
    result = 0;
    portal_render_hook_slot = -1;
    portal_view_phase_pointer = 0;
    portal_render_callback = 0;
    return result;
}

// Probably: checks a helper state or a game flag.
int64 is_overlay_blocking_screen(void) {
    int value_1;
    int64 result;

    value_1 = 0;
    if ((*(uint64 *)0x9200000800) && (*(uint64 *)0x9200000800) != -64800 && *(uint32 *)((*(uint64 *)0x9200000800) + 64800LL) == 827084367)
        value_1 = (uint8)(*(uint8 *)((*(uint64 *)0x9200000800) + 64820LL) - 3) < 6u;
    result = 1;
    if (!player_state_flags)
        return value_1;
    return result;
}

// Says whether no game screen or state forbids drawing the HUD.
int64 is_hud_allowed_now(void) {
    int64 result;

    result = 0;
    if (!is_menu_open && !is_menu_hidden_by_layout && !is_game_input_blocked && !game_blocking_state_flags)
        return int_2f47e0 == 0;
    return result;
}

// Changes a HUD item's visibility only when it differs.
int64 set_item_visible_cached(int64 row_alpha, uint64 arg_1, uint32 arg_2) {
    int64 value_1;
    bool value_2;
    int64 value_3, result, value_4;

    value_1 = arg_1 - (uint64)&hud_picture_item_values;
    value_2 = arg_1 >= (uint64)&hud_picture_item_values && arg_1 < (uint64)&hud_picture_value_base;
    if (value_2)
        value_3 = value_1 / 48 + 25;
    else
        value_3 = (int64)(arg_1 - (uint64)&hud_text_item_values) / 48;
    result = 32LL * (int)value_3;
    if (*(uint32 *)((char *)&hud_item_visibility_cache + result + 28) != arg_2) {
        set_flash_property(row_alpha, arg_1, "visible", 2u, arg_2);
        if (value_2)
            value_4 = value_1 / 48 + 25;
        else
            value_4 = (int64)(arg_1 - (uint64)&hud_text_item_values) / 48;
        result = 32LL * (int)value_4;
        *(uint32 *)((char *)&hud_item_visibility_cache + result + 28) = arg_2;
    }
    return result;
}

// ============================================================================
//  Text And Icons
// ============================================================================

// Draws a HUD text from a style record and returns its width.
double draw_hud_text_item(int64 row_alpha, uint64 row_label_object, int64 data_file_entry, double amount_1, double amount_2, int64 text,
                          int64 arg_1, uint32 arg_2) {
    int128 wide_1;
    int64 value_1, i, value_7, value_8, value_9, text_4;
    char value_2;
    Vec128 vector_1, vector_2;
    double amount_3, amount_4, amount_6;
    int value_3;
    uint32 theme_settings_block, value_4;
    int64 value_5;
    bool value_6;
    float amount_5;
    int16 *data_table_record;
    int16 *data_table_record_2;
    char *text_2;
    char *text_3;

    amount_6 = amount_2;
    *(double *)vector_2.m128_u64 = amount_1;
    data_table_record = (int16 *)get_data_table_record_1517d9(data_file_entry, 0xDu, text);
    data_table_record_2 = data_table_record;
    text_4 = 0x30303030303023LL;
    if (!arg_2)
        arg_2 = *((uint32 *)data_table_record + 2);
    value_1 = 6;
    for (i = 6; i-- != 0; value_1 = i) {
        value_2 = arg_2;
        arg_2 >>= 4;
        *((uint8 *)&text_4 + value_1) = a0123456789abcd_1[value_2 & 0xF];
    }
    vector_1.m128_u64[1] = *((uint64 *)&wide_1 + 1);
    *(double *)vector_1.m128_u64 = (double)*data_table_record + *(double *)vector_2.m128_u64;
    amount_3 = (double)data_table_record[1];
    value_3 = *((uint8 *)data_table_record + 5);
    if (value_3 == 1) {
        *(double *)vector_1.m128_u64 = *(double *)vector_1.m128_u64 + -640.0 + 2.0 + (double)(*((uint8 *)data_table_record_2 + 4) >> 2);
    } else if (value_3 == 2) {
        *(double *)vector_1.m128_u64 = *(double *)vector_1.m128_u64 + -320.0;
    } else {
        *(double *)vector_1.m128_u64 = *(double *)vector_1.m128_u64 + -2.0;
    }
    text_2 = "center";
    text_3 = "right";
    vector_2 = vector_1;
    if (!(uint8)value_3)
        text_2 = "left";
    theme_settings_block = *((uint8 *)data_table_record_2 + 6);
    if ((uint8)value_3 != 1)
        text_3 = text_2;
    value_4 = *((uint8 *)data_table_record_2 + 4);
    amount_6 = amount_6 + amount_3;
    build_html_text((uint8 *)menu_html_text_buffer, menu_html_text_buffer + 1000, text_3, theme_settings_block, value_4, &text_4);
    set_item_visible_cached(row_alpha, row_label_object, 1u);
    value_5 = row_label_object - (uint64)&hud_picture_item_values;
    value_6 = row_label_object >= (uint64)&hud_picture_item_values && row_label_object < (uint64)&hud_picture_value_base;
    if (value_6)
        value_7 = value_5 / 48 + 25;
    else
        value_7 = (int64)(row_label_object - (uint64)&hud_text_item_values) / 48;
    *(uint64 *)&amount_4 = *(uint128 *)&PUT_DOWN(v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_2)));
    if (update_cached_text_field(
            row_alpha, row_label_object, (int64)&hud_item_visibility_cache[8 * (int)value_7], (uint8 *)menu_html_text_buffer, amount_4,
            640.0, (double)((int)((double)*((uint8 *)data_table_record_2 + 4) * 0.62 + amount_6) - *((uint8 *)data_table_record_2 + 4)),
            (double)(2 * *((uint8 *)data_table_record_2 + 4)))) {
        get_flash_number_member(row_alpha, row_label_object, "textWidth");
        amount_5 = amount_4;
        if (value_6)
            value_8 = value_5 / 48 + 25;
        else
            value_8 = (int64)(row_label_object - (uint64)&hud_text_item_values) / 48;
        hud_item_visibility_cache[8 * (int)value_8 + 6] = amount_5;
    }
    if (value_6)
        value_9 = value_5 / 48 + 25;
    else
        value_9 = (int64)(row_label_object - (uint64)&hud_text_item_values) / 48;
    return hud_item_visibility_cache[8 * (int)value_9 + 6];
}

// Loads a HUD image once, then positions and scales it.
int64 draw_hud_picture(int64 row_alpha, int64 text, int64 loaded_texture, double amount_1, double amount_2, double amount_3,
                       double amount_4, double amount_5, double amount_6) {
    int64 result, text_2;
    void *current_hud_picture_value_base;

    result = AT(uint32, text, 72);
    text_2 = text + 48;
    if ((uint32)result == 0 && loaded_texture != 0) {
        if (create_picture_loader(row_alpha, text, text_2, loaded_texture)) {
            current_hud_picture_value_base = &data_316e10;
            if ((uint8 *)text == &data_317590)
                current_hud_picture_value_base = &hud_picture_value_base;
            invoke_flash_method(row_alpha, current_hud_picture_value_base, "addChild", text_2, 1u);
            invoke_flash_method(row_alpha, text_2, "load", text, 1u);
        }
        result = AT(uint32, text, 72);
    }
    if ((uint32)result) {
        set_flash_property(row_alpha, text_2, "visible", 2u, amount_3 > 0.0);
        set_flash_property(row_alpha, text_2, "x", 5u, *(int64 *)&amount_1);
        set_flash_property(row_alpha, text_2, "y", 5u, *(int64 *)&amount_2);
        set_flash_property(row_alpha, text_2, "scaleX", 5u, COERCE__INT64(amount_3 / amount_5));
        return set_flash_property(row_alpha, text_2, "scaleY", 5u, COERCE__INT64(amount_4 / amount_6));
    }
    return result;
}

// Draws a centred string with the speedometer's vector font.
int64 draw_centered_vector_text(int64 row_alpha, int64 effect_shape_layer, int64 arg_1, int64 text, uint8 *text_2) {
    double amount_1, amount_2, amount_3;
    int64 i, j;
    uint8 *text_3;
    uint8 *text_4;

    text_3 = (uint8 *)(text + 20);
    if (text_2)
        text_3 = text_2;
    text_4 = text_3;
    amount_2 = (float)(AT(float, text, 8) / 1000.0);
    amount_1 = 0.0;
    while (*text_4) {
        for (i = 0; AT(uint32, arg_1, 8) != i; ++i) {
            if (((uint8)*text_4 | (AT(int16, text, 14) << 8)) == *(uint16 *)(arg_1 + 8 * i + 516))
                amount_1 = (double)*(int16 *)(arg_1 + 8 * i + 518) * amount_2 + amount_1;
        }
        ++text_4;
    }
    amount_3 = *(float *)text + amount_1 * (double)AT(int16, text, 12) * -0.5;
    call_shape_method(row_alpha, effect_shape_layer, "beginFill", 2u, (double)AT(uint32, text, 16), 1.0, 0.0);
    while (*text_3) {
        draw_vector_glyph(row_alpha, effect_shape_layer, arg_1, (uint8)*text_3 | (AT(int16, text, 14) << 8), amount_3, AT(float, text, 4),
                          amount_2);
        for (j = 0; AT(uint32, arg_1, 8) != j; ++j) {
            if (((AT(int16, text, 14) << 8) | (uint8)*text_3) == *(uint16 *)(arg_1 + 8 * j + 516))
                amount_3 = (double)*(int16 *)(arg_1 + 8 * j + 518) * amount_2 + amount_3;
        }
        ++text_3;
    }
    return call_shape_method(row_alpha, effect_shape_layer, "endFill", 0, 0.0, 0.0, 0.0);
}

extern Vec256 ymmword_31A218;

// Calls lineStyle on a HUD shape.
int64 set_hud_line_style(int64 row_alpha, double amount_1, double amount_2, int64 arg_1) {
    double amount_3, amount_4;
    uint8 buffer_1[48];
    uint8 buffer_2[48];
    uint8 buffer_3[56];

    amount_3 = amount_2;
    amount_4 = amount_1;
    set_flash_number(buffer_1, amount_1);
    set_flash_number(buffer_2, (double)(uint32)arg_1);
    set_flash_number(buffer_3, amount_3);
    return invoke_flash_method(row_alpha, (int64)&ymmword_31A218.m256_f32[4], "lineStyle", buffer_1, 3 * (uint32)(amount_4 > 0.0));
}

// Positions and scales a HUD icon around its centre.
int64 scale_hud_icon(int64 row_alpha, int64 arg_1, double amount_1, double amount_2) {
    int64 text, result;

    if (AT(uint32, arg_1, 24)) {
        set_flash_property(row_alpha, arg_1, "x", 5u, COERCE__INT64(amount_1 + (56.0 - amount_2 * 56.0) * 0.5));
        set_flash_property(row_alpha, arg_1, "y", 5u, COERCE__INT64(438.0 - 0.5 * (amount_2 * 56.0)));
        *(double *)&text = amount_2 * 56.0 * 0.015625;
        set_flash_property(row_alpha, arg_1, "scaleX", 5u, text);
        return set_flash_property(row_alpha, arg_1, "scaleY", 5u, text);
    }
    return result;
}

// Stores an icon's position and applies it at normal scale.
int64 set_hud_icon_position(int64 arg_1, void *pointer_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    double amount_1;

    *(uint64 *)&amount_1 = *(uint128 *)&PUT_DOWN(v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_1)));
    *(double *)&long_31a260[(pointer_1 == &data_31a398) + 51] = amount_1;
    return scale_hud_icon(arg_1, pointer_1, amount_1, 1.0);
}

// Places a text field and sets its HTML in one of four fonts.
int64 draw_hud_html_text(int64 row_alpha, int64 arg_1, uint32 arg_2, int arg_3, int64 text, int64 text_2, double amount_1, double amount_2,
                         double amount_3) {
    double amount_4, amount_5;
    int64 value_1;
    uint32 theme_settings_block;
    char *text_3;
    uint8 buffer_1[540];
    uint8 buffer_2[20];
    uint64 buffer_3[10];

    *(double *)buffer_3 = amount_1;
    amount_4 = (double)arg_3 * 1.7;
    value_1 = 0;
    amount_5 = (double)arg_3 * -0.6 + amount_2 + -2.0;
    theme_settings_block = (arg_2 < 4) + 14;
    text_3 = (char *)hud_data_2c5448 + hud_data_2c5448[arg_2 & 3];
    *(double *)&buffer_3[1] = amount_5;
    *(double *)&buffer_3[2] = amount_3;
    *(double *)&buffer_3[3] = amount_4;
    build_html_text(buffer_1, buffer_2, text_3, theme_settings_block, arg_3, text);
    while (value_1 != 4) {
        set_flash_property(row_alpha, arg_1, *(int64 *)((char *)&pointer_23fb60 + value_1 * 8), 5u, buffer_3[value_1]);
        ++value_1;
    }
    set_flash_property(row_alpha, arg_1, "htmlText", 6u, buffer_1);
    return set_flash_property(row_alpha, arg_1, "visible", 2u, 1);
}

// Draws one pooled HUD text with alignment and rotation.
int64 draw_hud_text_element(int64 row_alpha, int64 text, int arg_1, int64 arg_2, int64 arg_3, int arg_4, double amount_1, double amount_2) {
    int64 value_1, i, row_alpha_2, text_5, row_alpha_3, value_10, sine_approximation_4;
    uint32 value_2, value_8, value_9, value_12;
    int value_3, current_hud_attitude_value, value_5, value_6, value_7, sine_approximation_2, draw_fitted_session_text_2, value_11;
    uint64 value_4;
    float amount_3, absolute_value_drone_2, amount_7;
    double amount_4, sine_approximation_3, amount_5, amount_6;
    uint8 *text_2;
    uint8 *append_string_2;
    uint8 *append_string_3;
    char *text_3;
    char *text_4;
    uint8 buffer_1[104];

    value_1 = int_31b710;
    text_2 = (uint8 *)text;
    value_2 = 0;
    ++int_31b710;
    value_3 = 0;
    if (arg_1) {
        value_3 = arg_2;
        if (arg_1 != 2)
            value_3 = (int)arg_2 / 2;
    }
    current_hud_attitude_value = hud_attitude_value;
    hud_attitude_value = 0;
    if ((int)value_1 <= 41) {
        sine_approximation_4 = arg_2;
        amount_6 = amount_2;
        LOW32(sine_approximation_3) = arg_1;
        LOW32(amount_4) = arg_4;
        amount_5 = *(double *)&arg_3;
        amount_7 = *(float *)&current_hud_attitude_value;
        row_alpha_3 = row_alpha;
        value_11 = (int)amount_1 - value_3;
        value_4 = -1;
        while (*(uint8 *)(text + value_4++ + 1) != 0)
            ;
        value_5 = (7 * (int)(float)(amount_7 * 100.0)) ^ value_12 ^ (int_31b714 << 30) ^ compute_fnv1a_checksum(text, value_4) ^
                      ((int)amount_6 << 12) ^ (31 * (int)amount_1) ^ (LOW32(amount_5) << 24) |
                  1;
        if (value_5 != *((uint32 *)&hud_text_last_values + value_1)) {
            value_10 = 35;
            *(uint64 *)&amount_6 = (uint32)(int)amount_6;
            if (int_31b714 != 0 && value_4 < 0x50) {
                append_string_2 = append_string(buffer_1, "<i>");
                append_string_3 = append_string(append_string_2, (uint8 *)text);
                append_string(append_string_3, "</i>");
                text_2 = buffer_1;
            }
            value_6 = value_11;
            value_7 = 20;
            for (i = 1; i != 7; ++i) {
                value_8 = value_12 >> value_7;
                value_7 -= 4;
                *((uint8 *)&value_10 + i) = a0123456789abcd_1[value_8 & 0xF];
            }
            *((uint32 *)&hud_text_last_values + value_1) = value_5;
            row_alpha_2 = row_alpha_3;
            HIGH8(value_10) = 0;
            if (*((float *)&hud_text_last_values + value_1 + 68) != 0.0) {
                *((uint32 *)&hud_text_last_values + value_1 + 68) = 0;
                set_flash_property(row_alpha_2, (int64)&data_31b7c0 + 48 * value_1 + 192, "rotation", 5u, 0);
                value_6 = value_11;
            }
            text_3 = "center";
            if (LOW32(sine_approximation_3) == 2)
                text_3 = "right";
            text_4 = "left";
            if (LOW32(sine_approximation_3))
                text_4 = text_3;
            value_9 = 16;
            if (LOW32(amount_4))
                value_9 = LOW32(amount_4);
            text_5 = (int64)text_2;
            sine_approximation_2 = sine_approximation_4;
            draw_fitted_session_text_2 =
                draw_fitted_session_text(row_alpha_2, (int64)&data_31b7c0 + 48 * value_1 + 192, text_4, value_9, text_5, value_6);
            amount_3 = amount_7;
            *((uint32 *)&hud_text_last_values + value_1 + 113) = draw_fitted_session_text_2;
            if (amount_3 != 0.0) {
                amount_6 = (double)sine_approximation_2 * 0.5;
                get_flash_number_member(row_alpha_2, (int64)&data_31b7c0 + 48 * value_1 + 192, "height");
                amount_5 = (double)sine_approximation_2 * 0.5 * 0.5;
                get_flash_number_member(row_alpha_2, (int64)&data_31b7c0 + 48 * value_1 + 192, "y");
                amount_4 = (double)sine_approximation_2 * 0.5 * 0.5;
                *(double *)&sine_approximation_4 = sine_approximation(AS(vec_f4, amount_7 / 57.29578));
                absolute_value_drone_2 = absolute_value_drone(amount_7);
                sine_approximation_3 = sine_approximation(AS(vec_f4, 1.5707964 - (float)(absolute_value_drone_2 / 57.29578)));
                set_flash_property(row_alpha_2, (int64)&data_31b7c0 + 48 * value_1 + 192, "x", 5u,
                                   COERCE__INT64(*(double *)&sine_approximation_4 * amount_5 + amount_6 + (double)value_11 -
                                                 amount_6 * sine_approximation_3));
                set_flash_property(
                    row_alpha_2, (int64)&data_31b7c0 + 48 * value_1 + 192, "y", 5u,
                    COERCE__INT64(amount_5 + amount_4 - amount_6 * *(double *)&sine_approximation_4 - amount_5 * sine_approximation_3));
                set_flash_property(row_alpha_2, (int64)&data_31b7c0 + 48 * value_1 + 192, "rotation", 5u, COERCE__INT64(amount_7));
                *((float *)&hud_text_last_values + value_1 + 68) = amount_7;
            }
        }
        return *((uint32 *)&hud_text_last_values + value_1 + 113);
    }
    return value_2;
}

// Formats a value with one decimal below about ten, plus a unit.
int64 format_hud_number(int64 text, int64 text_2, float absolute_value_drone_2) {
    float absolute_value_drone_3, amount_1, amount_2;
    Vec128 vector_1, vector_2;
    int value_1;
    bool value_2, value_3, value_4;
    uint8 *format_fixed_point_2;

    absolute_value_drone_3 = absolute_value_drone(absolute_value_drone_2);
    vector_1.m128_i32[0] = -1090519040;
    vector_1.m128_i32[1] = -1090519040;
    vector_1.m128_i32[2] = -1090519040;
    vector_1.m128_i32[3] = -1090519040;
    vector_2.m128_i32[0] = 1056964608;
    vector_2.m128_i32[1] = 1056964608;
    vector_2.m128_i32[2] = 1056964608;
    vector_2.m128_i32[3] = 1056964608;
    value_1 = 0;
    value_2 = absolute_value_drone_3 > 9.9499998;
    value_3 = absolute_value_drone_3 == 9.9499998;
    value_4 = absolute_value_drone_3 >= 9.9499998;
    LOW32(amount_1) = v_blendvps(vector_2, vector_1, v_cmpltss((Vec128)LOW32(absolute_value_drone_2), (Vec128)0)).m128_u32[0];
    if (value_4)
        amount_2 = absolute_value_drone_2 + amount_1;
    else
        amount_2 = (float)(absolute_value_drone_2 * 10.0) + amount_1;
    LOW8(value_1) = !value_2 && !value_3;
    format_fixed_point_2 = format_fixed_point((uint8 *)text, (int)amount_2, value_1);
    return (int64)append_string(format_fixed_point_2, (uint8 *)text_2);
}

// Sets a numeric property of a HUD object.
int64 set_hud_number_property(int64 row_alpha, int64 arg_1, int64 text, double amount_1) {
    return set_flash_property(row_alpha, arg_1, text, 5u, *(int64 *)&amount_1);
}

// ============================================================================
//  Speedometer
// ============================================================================

extern Vec256 ymmword_2FF8B0;
extern Vec256 ymmword_31872C;

// Draws and updates the speedometer with needle, digits and neon. Careful: this C does not know where the
// original gets rdx from; the ELF uses the exact code.
void draw_speedometer(int64 row_alpha) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15;
    int64 row_alpha_2, value_2, current_speedometer_movie, value_3, row_alpha_3, value_5, value_9, row_alpha_4, value_14, text_3, value_15,
        i, value_17, value_18;
    int64 j, value_23, value_25, row_alpha_5, value_27, value_28, value_30, loaded_texture, loaded_texture_2, data_file_entry_2, value_32,
        value_33, m, row_alpha_6;
    int64 text_7, text_8, row_alpha_7, n, value_36, value_37, value_38, current_speedometer_color_choice, value_40, value_41, value_42,
        row_alpha_8, value_49, jj;
    int64 kk, row_alpha_9, mm, row_alpha_10, nn, row_alpha_11, value_61, value_67, value_70, row_alpha_12, value_73, value_74,
        append_number_4, value_78;
    int64 value_80, value_81, value_83, value_85, value_87, value_93, row_alpha_13, value_98, value_99, value_100,
        current_speedometer_position_choice, text_18, text_19, value_103;
    int64 value_104, value_105, i2, value_107, value_108, value_110, row_alpha_14, value_114, value_116, text_20, value_117, i4, value_118,
        value_119;
    int64 value_120, row_alpha_15;
    bool value_1, value_4, value_31, value_55, value_106, value_115;
    int is_valid_speedo_font_2, is_game_object_alive_2;
    uint32 track_game_menu_widgets_2, value_11, track_game_menu_widgets_3, value_35, blend_colors_2, value_62, blend_colors_3, value_88,
        blend_colors_4, value_101, sample_theme_gradient_2, value_125, value_127;
    int draw_live_overlay_picture_2, value_6, value_10, gauge_scale_steps, gauge_scale_steps_2, gauge_scale_steps_4, value_12, value_13,
        value_16, value_19, value_21, value_22, value_24, value_26;
    int value_29, data_entry_index_2, data_entry_index_3, current_speedometer_speed_value, draw_live_overlay_picture_3, theme_color,
        theme_color_2, current_speedometer_color_choice_2, value_43, value_44, ii, value_45, value_47, value_48;
    int value_50, value_53, value_54, value_56, value_57, value_59, value_60, value_63, value_64, value_66, value_68, i1, value_71,
        value_72;
    int value_75, value_76, value_77, gauge_scale_steps_9, value_82, speedometer_shown_extra_values_2, value_84, lit_segment_count,
        value_86, value_89, value_90, value_92, value_95, value_96;
    int value_97, lit_segment_count_2, value_102, current_speedometer_speed_value_2, current_speedometer_style, track_game_menu_widgets_4,
        current_speedometer_shown_gear, value_109, value_111, i3, value_112, value_113, value_122, data_entry_index_4;
    uint8 data_entry_index, value_20;
    int value_7, append_number_3, value_126;
    int64 value_8, value_79;
    double gauge_scale_steps_3, amount_1, amount_2, amount_3, amount_4, gauge_scale_steps_5, amount_5, amount_6,
        current_frame_time_microseconds, amount_7, amount_8, amount_9, amount_10, amount_11;
    double gauge_scale_steps_6, amount_12, current_speedometer_size_percent, gauge_scale_steps_7, amount_13, amount_14, amount_15,
        amount_19, amount_20, amount_21, amount_22, amount_23, amount_24, amount_25;
    double amount_26, amount_27, gauge_scale_steps_8, amount_28, amount_29, gauge_scale_steps_10, amount_30, amount_31, amount_32,
        amount_33, amount_34, amount_35, amount_36, amount_37;
    double amount_38, current_speedometer_position_nudge, amount_39, amount_40, amount_41, amount_42, amount_43, amount_44,
        current_speedometer_speed_value_3, amount_45, amount_46, amount_51, amount_53, amount_54;
    double amount_55, gauge_scale_steps_11, amount_56, amount_57, current_speedometer_size_percent_2;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26, vector_27;
    uint64 value_34, value_39, tachometer_scale, value_51, value_52, value_58, value_65, value_91, value_121, value_123, value_124,
        tachometer_scale_2;
    float amount_16, amount_17, amount_18, amount_47, amount_48, amount_49, amount_50, amount_52;
    char value_46, value_94;
    Vec256 vector_17, vector_18, vector_19;
    int16 value_69;
    Vec256 *pointer_1;
    uint32 *pointer_2;
    char *text_2;
    char *text_4;
    int *pointer_3;
    uint8 *append_number_2;
    char *text_5;
    uint32 *k;
    double *pointer_4;
    uint32 *data_file_entry;
    char *text_6;
    char *text_1;
    char *text_9;
    float *pointer_5;
    char *text_10;
    uint8 *text_11;
    uint8 *text_12;
    uint8 *text_13;
    uint8 *text_14;
    uint8 *text_15;
    char *effect_shape_layer;
    int128 *pointer_6;
    char *text_16;
    uint8 *text_17;
    float *pointer_7;
    float *pointer_8;
    uint32 *pointer_9;
    uint32 *pointer_10;
    uint32 *pointer_11;
    Vec256 *pointer_12;
    uint8 *append_string_2;
    uint32 *theme_settings_block;
    uint8 *append_number_5;
    uint8 *append_string_3;
    uint8 *append_number_6;
    uint8 *append_string_4;
    uint32 *theme_settings_block_2;
    uint8 *append_number_7;
    uint8 *append_string_5;
    char *text_21;
    uint8 *text_22;
    uint8 *append_string_6;
    uint8 append_string_7[40];
    uint128 buffer_1[2];
    double buffer_2[2];
    Vec256 *pointer_13;

    // Never set in the original either: leftovers of the registers.
    value_39 = 0;
    value_51 = 0;
    value_85 = 0;
    value_87 = 0;
    value_99 = 0;
    if ((*(uint64 *)0x9200000800)) {
        pointer_1 = (Vec256 *)((*(uint64 *)0x9200000800) + 40448LL);
        if ((*(uint64 *)0x9200000800) != -40448) {
            row_alpha_2 = row_alpha;
            if (pointer_1->m256i_i64[0] != (*(uint64 *)0x9200001008) ||
                *(uint32 *)((*(uint64 *)0x9200000800) + 40480LL) && !is_flash_object_valid((*(uint64 *)0x9200000800) + 40456LL)) {
                memset(pointer_1, 0, 0xF8u);
                pointer_1->m256i_i64[0] = (*(uint64 *)0x9200001008);
            }
            value_1 = 1;
            if (speedometer_style && speedometer_unit_choice == 1 &&
                (value_1 = 0, (pointer_2 = (uint32 *)get_data_file_entry("speedo", 0, (int *)&value_127)) != 0)) {
                value_2 = (int64)pointer_2;
                if (pointer_2 == (uint32 *)speedometer_movie) {
                    value_1 = 0;
                } else {
                    is_valid_speedo_font_2 = is_valid_speedo_font(pointer_2, value_127);
                    value_1 = !is_valid_speedo_font_2;
                    if (!is_valid_speedo_font_2)
                        value_2 = 0;
                }
            } else {
                value_2 = 0;
            }
            current_speedometer_movie = value_2;
            pointer_13 = pointer_1;
            if (!value_2)
                current_speedometer_movie = speedometer_movie;
            speedometer_movie = current_speedometer_movie;
            vector_27.m128d_f64[0] = (double)speedometer_position_setting * 3.0;
            *(double *)&wide_15 = vector_27.m128d_f64[0] + vector_27.m128d_f64[0];
            get_speedo_position(&amount_55, &amount_53, vector_27.m128d_f64[0] + vector_27.m128d_f64[0],
                                vector_27.m128d_f64[0] + vector_27.m128d_f64[0]);
            track_game_menu_widgets_2 = 0;
            if (value_2 && speedometer_speed_value >= 0 && !is_speedometer_suppressed && is_hud_allowed_now())
                track_game_menu_widgets_2 =
                    track_game_menu_widgets(row_alpha, 8u, &amount_55, &amount_53, *(double *)&wide_15, *(double *)&wide_15);
            draw_live_overlay_picture_2 =
                draw_live_overlay_picture(row_alpha, &hud_pointer_2cc428, track_game_menu_widgets_2, &hud_data_2c5350, 4, 526864,
                                          AS(vec_f4, vector_27.m128d_f64[0] + amount_55), AS(vec_f4, vector_27.m128d_f64[0] + amount_53),
                                          AS(vec_f4, vector_27.m128d_f64[0] / 475.5), (double)speedometer_size_percent / 100.0);
            row_alpha_15 = row_alpha;
            if (draw_live_overlay_picture_2) {
                *(uint64 *)&vector_27.m128d_f64[0] = value_2;
                if (draw_live_overlay_picture_2 == 2) {
                    text_2 = (char *)&hud_data_318460;
                    value_3 = 7;
                    row_alpha_3 = row_alpha_15;
                    while (1) {
                        value_4 = value_3-- == 0;
                        if (value_4)
                            break;
                        if ((uint32)create_flash_object(row_alpha_3, text_2, "flash.display.Shape")) {
                            invoke_flash_method(row_alpha_3, &hud_data_2cc438, "addChild", text_2, 1u);
                            get_flash_member(row_alpha_3, text_2, "graphics", (int64)(text_2 + 48));
                        }
                        text_2 += 96;
                    }
                    value_5 = row_alpha_15;
                    set_flash_member(row_alpha_15, &hud_data_3184c0, "mask", &hud_data_318520);
                    draw_rotated_quad(value_5, &hud_data_3185b0, 0, 0.35, 0.0, 346.5, 440.0, AS(vec_f4, (Vec128)0x4015333333333333uLL));
                    draw_rotated_quad(value_5, &hud_data_3185b0, 0xFFFFFFu, 1.0, 0.0, 348.5, 438.5,
                                      AS(vec_f4, (Vec128)0x400D99999999999AuLL));
                    hud_long_318710 = -1;
                    value_2 = *(uint64 *)&vector_27.m128d_f64[0];
                    hud_block_318700 = (int128)AS(long, v_pcmpeqd((Vec128)0x3FF0000000000000uLL, (Vec128)0x3FF0000000000000uLL));
                    hud_long_318718 = 0;
                    value_6 = -1;
                } else {
                    value_6 = hud_block_318700;
                }
                amount_49 = ymmword_2FF8B0.m256_f32[0];
                value_7 = LOW32(ymmword_2FF8B0.m256_f32[1]);
                amount_47 = ymmword_2FF8B0.m256_f32[2];
                value_126 = LOW32(ymmword_2FF8B0.m256_f32[1]);
                wide_14 = *(uint128 *)&ymmword_2FF8B0.m256_f32[3];
                amount_48 = ymmword_2FF8B0.m256_f32[7];
                amount_51 = *(double *)&speedometer_extra_values;
                value_8 = speedometer_style == 2;
                value_9 = (int)((double)LOW_INT32(ymmword_2FF8B0.m256_f32[7]) / hud_data_240ff0[value_8]);
                *(float *)vector_26.m128d_f64 = ymmword_2FF8B0.m256_f32[2];
                LOW32(amount_54) = value_9 % 1000000;
                *(uint64 *)&wide_15 = (ymmword_2FF8B0.m256_f32[4] >= 0.0) + 4 * (LOW32(ymmword_2FF8B0.m256_f32[3]) != 99) +
                                      2 * (uint32)(ymmword_2FF8B0.m256_f32[5] >= 0.0);
                LOW32(current_speedometer_size_percent_2) = value_6;
                LOW32(amount_56) =
                    value_8 |
                    (((LOW32(ymmword_2FF8B0.m256_f32[1]) << 10) | (16 * (LOW_INT32(ymmword_2FF8B0.m256_f32[2]) / 500))) + 2 * wide_15);
                if (LOW32(amount_56) != value_6) {
                    row_alpha_4 = row_alpha_15;
                    *(float *)&value_124 = ymmword_2FF8B0.m256_f32[3];
                    value_10 = 0;
                    call_shape_method(row_alpha_15, &speedometer_dial_shape, "clear", 0, 0.0, 0.0, 0.0);
                    call_shape_method(row_alpha_4, &hud_data_3184f0, "clear", 0, 0.0, 0.0, 0.0);
                    if (value_7 > 0) {
                        gauge_scale_steps = get_gauge_scale_steps(value_7, &value_125);
                        value_11 = value_125;
                        gauge_scale_steps_2 = gauge_scale_steps;
                        draw_dial_face(row_alpha_4, &speedometer_dial_shape, value_2, gauge_scale_steps, value_125,
                                       LOW_INT32(vector_26.m128d_f64[0]), 0.0);
                        draw_dial_face(row_alpha_4, &hud_data_3184f0, value_2, gauge_scale_steps_2, value_11,
                                       LOW_INT32(vector_26.m128d_f64[0]), 0.0);
                        gauge_scale_steps_3 = (double)gauge_scale_steps_2;
                        *(uint64 *)&amount_1 = value_2 + 184;
                        gauge_scale_steps_4 = gauge_scale_steps_2;
                        value_12 = 0;
                        amount_57 = amount_1;
                        gauge_scale_steps_11 = gauge_scale_steps_3;
                        LOW32(vector_25.m128d_f64[0]) = 1000 * value_11;
                        while (value_10 <= gauge_scale_steps_4) {
                            vector_2 = **(Vec128 **)&amount_57;
                            *(uint128 *)((char *)buffer_1 + 12) = *(uint128 *)(*(uint64 *)&amount_57 + 12LL);
                            buffer_1[0] = AS(uint128, vector_2);
                            compute_sin_cos_degrees((double *)&wide_13, buffer_2, (double)value_10 * 210.0 / gauge_scale_steps_11 + 150.0);
                            vector_1 = (Vec128)(uint64)wide_13;
                            value_13 = 16735326;
                            DWORD2(buffer_1[0]) = 1107296256;
                            vector_2.m128d_f64[1] = 0.0;
                            if (value_12 < LOW_INT32(vector_26.m128d_f64[0]))
                                value_13 = 15263985;
                            vector_1.m128d_f64[0] = 318.0 * *(double *)&wide_13 + 16.0;
                            vector_2.m128d_f64[0] = 318.0 * buffer_2[0];
                            *(uint64 *)&buffer_1[0] = v_cvtpd2ps((Vec128)v_unpcklpd(vector_2, vector_1)).m128_u64[0];
                            HIGH16(buffer_1[0]) = 1;
                            LOW32(buffer_1[1]) = value_13;
                            append_number(append_string_7, value_10);
                            draw_centered_vector_text(row_alpha_15, &speedometer_dial_shape, *(int64 *)&vector_27.m128d_f64[0], buffer_1,
                                                      append_string_7);
                            value_12 += LOW32(vector_25.m128d_f64[0]);
                            value_10 += value_11;
                        }
                        row_alpha_4 = row_alpha_15;
                        value_2 = *(uint64 *)&vector_27.m128d_f64[0];
                        draw_centered_vector_text(row_alpha_15, &speedometer_dial_shape, *(int64 *)&vector_27.m128d_f64[0],
                                                  *(int64 *)&amount_57, 0);
                    }
                    value_14 = row_alpha_4;
                    if ((uint32)value_124 != 99) {
                        draw_gauge_bar(row_alpha_4, &speedometer_dial_shape, value_2 + 268, 1.0);
                        draw_gauge_bar(row_alpha_4, &speedometer_dial_shape, value_2 + 296, 1.0);
                    }
                    text_3 = value_2 + 212;
                    value_15 = value_2 + 352;
                    for (i = 0; i != 2; ++i) {
                        value_16 = wide_15;
                        if (_bittest(&value_16, i)) {
                            draw_centered_vector_text(value_14, &speedometer_dial_shape, *(int64 *)&vector_27.m128d_f64[0], text_3, 0);
                            draw_gauge_bar(value_14, &speedometer_dial_shape, value_15 - 28, 1.0);
                            draw_gauge_bar(value_14, &speedometer_dial_shape, value_15, 1.0);
                        }
                        text_3 += 28;
                        value_15 += 84;
                    }
                    value_2 = *(uint64 *)&vector_27.m128d_f64[0];
                    text_4 = "KM/H";
                    if (speedometer_style == 2)
                        text_4 = "MPH";
                    draw_centered_vector_text(value_14, &speedometer_dial_shape, *(int64 *)&vector_27.m128d_f64[0],
                                              *(uint64 *)&vector_27.m128d_f64[0] + 44LL, text_4);
                    value_6 = LOW32(current_speedometer_size_percent_2);
                    LOW32(hud_block_318700) = LOW32(amount_56);
                }
                row_alpha_2 = row_alpha_15;
                if (speedometer_speed_value != HIGH32(hud_block_318700)) {
                    HIGH32(hud_block_318700) = speedometer_speed_value;
                    append_number(buffer_1, speedometer_speed_value & ~(speedometer_speed_value >> 31));
                    call_shape_method(row_alpha_2, &hud_data_318670, "clear", 0, 0.0, 0.0, 0.0);
                    value_6 = LOW32(current_speedometer_size_percent_2);
                    draw_centered_vector_text(row_alpha_2, &hud_data_318670, value_2, value_2 + 16, buffer_1);
                }
                if (LOW32(amount_56) != value_6 ||
                    (wide_14 & 0x7F | ((uint8)(BYTE4(wide_14) & 0x7F) << 7) | ((uint8)(BYTE8(wide_14) & 0x7F) << 14)) !=
                        DWORD2(hud_block_318700) ||
                    LOW32(amount_54) != (uint32)hud_long_318710) {
                    LOW32(wide_15) = wide_14 & 0x7F | ((BYTE4(wide_14) & 0x7F) << 7) | ((BYTE8(wide_14) & 0x7F) << 14);
                    call_shape_method(row_alpha_2, &speedometer_gauge_shape, "clear", 0, 0.0, 0.0, 0.0);
                    value_17 = row_alpha_15;
                    value_18 = value_2 + 380;
                    for (j = 128; j != 184; j += 28) {
                        pointer_3 = (int *)&wide_14 + 2;
                        if (j == 128)
                            pointer_3 = (int *)&wide_14 + 1;
                        value_19 = *pointer_3;
                        if (*pointer_3 >= 0) {
                            draw_gauge_bar(value_17, &speedometer_gauge_shape, value_18, (double)value_19 / 100.0);
                            append_number_2 = append_number(buffer_1, value_19);
                            append_string(append_number_2, "%");
                            draw_centered_vector_text(value_17, &speedometer_gauge_shape, *(int64 *)&vector_27.m128d_f64[0],
                                                      *(uint64 *)&vector_27.m128d_f64[0] + j, buffer_1);
                        }
                        row_alpha_2 = row_alpha_15;
                        value_18 += 84;
                    }
                    if ((uint32)(wide_14 - 1) >= 0x61) {
                        value_6 = LOW32(current_speedometer_size_percent_2);
                        if ((uint32)wide_14 == 99) {
                            value_20 = 0;
                        } else if ((uint32)wide_14 == 98) {
                            value_20 = 68;
                        } else if ((uint32)wide_14) {
                            value_20 = 82;
                        } else {
                            value_20 = 78;
                        }
                        LOW16(buffer_1[0]) = value_20;
                    } else {
                        append_number(buffer_1, wide_14);
                        value_6 = LOW32(current_speedometer_size_percent_2);
                    }
                    draw_centered_vector_text(row_alpha_2, &speedometer_gauge_shape, *(int64 *)&vector_27.m128d_f64[0],
                                              *(uint64 *)&vector_27.m128d_f64[0] + 72LL, buffer_1);
                    value_21 = LOW32(amount_54);
                    value_22 = 5;
                    while (value_22 >= 0) {
                        value_23 = (uint32)value_22--;
                        value_24 = value_21 % 10;
                        value_21 /= 10;
                        *((uint8 *)buffer_1 + value_23) = value_24 + 48;
                    }
                    text_5 = " KM";
                    if (speedometer_style == 2)
                        text_5 = " MI";
                    append_string((uint8 *)buffer_1 + 6, text_5);
                    draw_centered_vector_text(row_alpha_2, &speedometer_gauge_shape, *(int64 *)&vector_27.m128d_f64[0],
                                              *(uint64 *)&vector_27.m128d_f64[0] + 100LL, buffer_1);
                    DWORD2(hud_block_318700) = wide_15;
                    LOW32(hud_long_318710) = LOW32(amount_54);
                }
                if (HIGH32(wide_14) != DWORD1(hud_block_318700)) {
                    value_25 = 0;
                    call_shape_method(row_alpha_2, &speedometer_fill_shape, "clear", 0, 0.0, 0.0, 0.0);
                    row_alpha_5 = row_alpha_15;
                    for (k = (uint32 *)&hud_data_2c5360;; ++k) {
                        value_26 = HIGH32(wide_14);
                        if (value_25 == 5)
                            break;
                        amount_2 = 0.22;
                        amount_3 = 16777215.0;
                        if (_bittest(&value_26, value_25)) {
                            amount_2 = 1.0;
                            amount_3 = (double)*k;
                        }
                        call_shape_method(row_alpha_5, &speedometer_fill_shape, "beginFill", 2u, amount_3, amount_2, 0.0);
                        draw_vector_glyph(row_alpha_5, &speedometer_fill_shape, *(int64 *)&vector_27.m128d_f64[0], value_25 | 0x700, 0.0,
                                          0.0, 0.0625);
                        call_shape_method(row_alpha_5, &speedometer_fill_shape, "endFill", 0, 0.0, 0.0, 0.0);
                        ++value_25;
                    }
                    row_alpha_2 = row_alpha_15;
                    value_6 = LOW32(current_speedometer_size_percent_2);
                    DWORD1(hud_block_318700) = HIGH32(wide_14);
                }
                *(uint128 *)append_string_7 = 0u;
                if (clock_gettime_function) {
                    clock_gettime_function(append_string_7);
                    value_27 = *(uint64 *)&append_string_7[8] + 1000000LL * *(uint64 *)append_string_7;
                } else {
                    value_27 = 0;
                }
                wide_2 = 0x3F91111111111111uLL;
                if (speedometer_shown_since) {
                    value_28 = value_27 - speedometer_shown_since;
                    if (value_27 > speedometer_shown_since && value_28 <= 249999) {
                        *((uint64 *)&wide_2 + 1) = *((uint64 *)&wide_1 + 1);
                        *(double *)&wide_2 = (double)value_28 * 0.000001;
                    }
                }
                value_29 = 0;
                if (value_126 > 0)
                    value_29 = LOW32(amount_49);
                amount_4 = *(double *)&hud_long_318718;
                speedometer_shown_since = value_27;
                vector_3.m128d_f64[1] = *((double *)&wide_2 + 1);
                vector_3.m128d_f64[0] =
                    ((double)value_29 - *(double *)&hud_long_318718) * (*(double *)&wide_2 / (*(double *)&wide_2 + 0.05)) +
                    *(double *)&hud_long_318718;
                hud_long_318718 = *(int64 *)&vector_3.m128d_f64[0];
                if (LOW32(amount_56) != value_6 || vector_3.m128d_f64[0] - amount_4 > 0.5 || amount_4 - vector_3.m128d_f64[0] > 0.5) {
                    if (value_126 <= 0) {
                        gauge_scale_steps_5 = 1000.0;
                    } else {
                        vector_27.m128d_f64[0] = vector_3.m128d_f64[0];
                        gauge_scale_steps_5 = (double)(int)get_gauge_scale_steps(value_126, &value_125) * 1000.0;
                        vector_3 = (Vec128) * (uint64 *)&vector_27.m128d_f64[0];
                    }
                    pointer_4 = (double *)&buffer_1[1] + 1;
                    value_30 = 0;
                    vector_4.m128d_f64[1] = vector_3.m128d_f64[1];
                    vector_4.m128d_f64[0] = vector_3.m128d_f64[0] * 210.0 / gauge_scale_steps_5;
                    vector_5.m128d_f64[0] = 213.0;
                    vector_5.m128d_f64[1] = 213.0;
                    vector_6 = v_blendvpd((Vec128)AS_UINT64(max_double(0.0, vector_4.m128d_f64[0])), vector_5,
                                          v_cmpltsd((Vec128)0x406AA00000000000uLL, vector_4));
                    vector_7.m128d_f64[0] = 520.0;
                    vector_7.m128d_f64[1] = 520.0;
                    vector_5.m128d_f64[0] = 1.0;
                    vector_5.m128d_f64[1] = 1.0;
                    wide_12 = 0u;
                    wide_10 = 0u;
                    wide_11 = 0u;
                    wide_8 = 0u;
                    wide_9 = 0u;
                    memset(buffer_1, 0, sizeof(buffer_1));
                    vector_26 = vector_6;
                    vector_27 = v_blendvpd(vector_5, vector_7, v_cmpltsd((Vec128)0x403E000000000000uLL, vector_3));
                    *(double *)&wide_15 = vector_6.m128d_f64[0] + 4.0;
                    while (value_30 != 6) {
                        compute_sin_cos_degrees((double *)&wide_13, buffer_2, (double)(int)value_30++ * *(double *)&wide_15 / 5.0 + 146.0);
                        amount_5 = vector_27.m128d_f64[0] * *(double *)&wide_13;
                        *(pointer_4 - 1) = vector_27.m128d_f64[0] * buffer_2[0];
                        *pointer_4 = amount_5;
                        pointer_4 += 2;
                    }
                    call_shape_method(row_alpha_2, &hud_data_318550, "clear", 0, 0.0, 0.0, 0.0);
                    fill_polygon(row_alpha_2, &hud_data_318550, 1.0, 0, buffer_1, 7u);
                    set_flash_property(row_alpha_2, &hud_data_318580, "rotation", 5u, COERCE__INT64(vector_26.m128d_f64[0] + 150.0));
                    set_flash_property(row_alpha_2, &hud_data_318580, "visible", 2u, value_126 > 0);
                }
                data_entry_index = 1;
            } else if (value_1 || value_2 != 0) {
                data_entry_index = !value_1;
            } else {
                data_entry_index = (uint32)find_data_entry_index("speedo") != -1 && data_file_error_code == 0;
            }
            if (speedometer_style)
                value_31 = speedometer_unit_choice == 2;
            else
                value_31 = 0;
            data_entry_index_2 = data_entry_index;
            if (menu_frame_counter != speedometer_redraw_frame || hud_int_318728 != value_31) {
                data_entry_index_4 = data_entry_index;
                amount_6 = (double)(uint32)(menu_frame_counter - speedometer_redraw_frame);
                hud_int_318728 = value_31;
                speedometer_redraw_style = value_31;
                current_frame_time_microseconds = (double)(uint32)frame_time_microseconds;
                speedometer_redraw_frame = menu_frame_counter;
                if (value_31) {
                    vector_26.m128d_f64[0] = (double)(uint32)frame_time_microseconds;
                    *(double *)&wide_15 = amount_6;
                    data_file_entry = (uint32 *)get_data_file_entry("neon", 0, (int *)&value_127);
                    amount_56 = AS_DOUBLE(get_loaded_texture("neon_digits"));
                    loaded_texture = get_loaded_texture("neon_glow");
                    loaded_texture_2 = get_loaded_texture("neon_sheen");
                    data_file_entry_2 = hud_long_318758;
                    *(uint64 *)&vector_27.m128d_f64[0] = loaded_texture_2;
                    if (data_file_entry) {
                        if (data_file_entry != (uint32 *)hud_long_318758) {
                            if (!is_valid_speedo_font(data_file_entry, value_127)) {
                                speedometer_redraw_style = 0;
                                data_file_entry = 0;
                            }
                            row_alpha_2 = row_alpha_15;
                        }
                    } else {
                        data_file_entry = 0;
                    }
                    amount_6 = *(double *)&wide_15;
                    current_frame_time_microseconds = vector_26.m128d_f64[0];
                } else {
                    data_file_entry_2 = hud_long_318758;
                    vector_27.m128d_f64[0] = 0.0;
                    loaded_texture = 0;
                    amount_56 = 0.0;
                    data_file_entry = 0;
                }
                amount_7 = amount_6 * current_frame_time_microseconds;
                *(uint64 *)&vector_26.m128d_f64[0] = data_file_entry;
                if (data_file_entry)
                    data_file_entry_2 = (int64)data_file_entry;
                hud_long_318758 = data_file_entry_2;
                if (data_file_entry == 0 && value_31) {
                    *(double *)&wide_15 = amount_7;
                    data_entry_index_3 = find_data_entry_index("neon");
                    amount_7 = *(double *)&wide_15;
                    if (data_entry_index_3 == -1 || data_file_error_code)
                        speedometer_redraw_style = 0;
                }
                amount_8 = amount_7 * 0.000001;
                current_speedometer_speed_value = speedometer_speed_value;
                value_32 = *(uint64 *)&vector_27.m128d_f64[0];
                if (speedometer_speed_value >= 0) {
                    speedometer_shown_extra_values = speedometer_extra_values;
                    speedometer_shown_values = speedometer_values_block;
                }
                vector_8 = (Vec128)0LL;
                amount_57 = min_double(0.1, amount_8);
                vector_9 = (Vec128)0LL;
                if (*(uint64 *)&vector_26.m128d_f64[0] != 0 && *(uint64 *)&amount_56 != 0 && loaded_texture != 0 &&
                    *(uint64 *)&vector_27.m128d_f64[0] != 0) {
                    vector_8 = (Vec128)0LL;
                    vector_9 = (Vec128)0LL;
                    if (is_hud_allowed_now()) {
                        vector_9 = (Vec128)(uint64)speedometer_digit_drum_state[0];
                        if (current_speedometer_speed_value < 0 || is_speedometer_suppressed)
                            amount_9 = -0.2;
                        else
                            amount_9 = 0.3;
                        vector_9.m128d_f64[0] = *(double *)speedometer_digit_drum_state + amount_57 / amount_9;
                    }
                }
                vector_10 = (Vec128)0x3FF0000000000000uLL;
                vector_10.m128d_f64[0] = min_double(1.0, vector_9.m128d_f64[0]);
                vector_25 = v_andnpd(v_cmpltsd(vector_9, vector_8), vector_10);
                speedometer_digit_drum_state[0] = *(uint64 *)&vector_25.m128d_f64[0];
                amount_10 = (double)speedometer_position_setting / 100.0;
                *(double *)&wide_15 = amount_10;
                amount_54 = amount_10 * 896.0;
                gauge_scale_steps_11 = amount_10 * 368.0;
                current_speedometer_size_percent_2 = (double)speedometer_size_percent;
                get_speedo_position(&amount_53, &amount_51, amount_10 * 896.0, amount_10 * 368.0);
                amount_11 = amount_51;
                if (speedometer_position_choice <= 0) {
                    amount_11 = amount_51 + 484.0;
                    amount_53 = 3776.0 - amount_54;
                }
                vector_11 = (Vec128)0x40A0700000000000uLL;
                value_33 = 0;
                gauge_scale_steps_6 = vector_25.m128d_f64[0] * -2.0 + 3.0;
                amount_12 = vector_25.m128d_f64[0] * vector_25.m128d_f64[0];
                current_speedometer_size_percent = current_speedometer_size_percent_2 / 100.0;
                gauge_scale_steps_7 = gauge_scale_steps_11;
                vector_11.m128d_f64[0] = min_double(2104.0 - gauge_scale_steps_11, amount_11);
                amount_51 = vector_11.m128d_f64[0];
                if (*(double *)speedometer_digit_drum_state > 0.0) {
                    gauge_scale_steps_11 = vector_25.m128d_f64[0] * -2.0 + 3.0;
                    vector_25.m128d_f64[0] = vector_25.m128d_f64[0] * vector_25.m128d_f64[0];
                    current_speedometer_size_percent_2 = current_speedometer_size_percent_2 / 100.0;
                    track_game_menu_widgets_3 =
                        track_game_menu_widgets(row_alpha_2, 8u, &amount_53, &amount_51, amount_54, gauge_scale_steps_7);
                    current_speedometer_size_percent = current_speedometer_size_percent_2;
                    amount_12 = vector_25.m128d_f64[0];
                    gauge_scale_steps_6 = gauge_scale_steps_11;
                    vector_11 = (Vec128) * (uint64 *)&amount_51;
                    value_33 = track_game_menu_widgets_3;
                }
                amount_13 = 1.0 - current_speedometer_size_percent;
                vector_12 = v_unpcklpd((Vec128) * (uint64 *)&amount_53, vector_11);
                if (hud_byte_2cc73c) {
                    vector_13.m128d_f64[0] = 0.5;
                    vector_13.m128d_f64[1] = 0.5;
                    vector_14 = v_subpd(vector_12, (Vec128)hud_long_3188a0);
                    vector_15.m128d_f64[0] = amount_57 / (amount_57 + 0.09);
                    vector_15.m128d_f64[1] = vector_15.m128d_f64[0];
                    vector_12 =
                        v_blendvpd(v_fmadd213pd(vector_15, vector_14, (Vec128)hud_long_3188a0), vector_12,
                                   (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpltpd(v_subpd((Vec128)hud_long_3188a0, vector_12), vector_13)) &
                                            *(uint128 *)&PUT_DOWN(v_cmpltpd(vector_14, vector_13))));
                }
                hud_long_3188a0 = (int128)AS(long, vector_12);
                current_speedometer_size_percent_2 = amount_12 * gauge_scale_steps_6;
                draw_live_overlay_picture_3 = draw_live_overlay_picture(
                    row_alpha_2, &hud_pointer_2cc5b8, value_33, &hud_data_2c5380, 21, 1513242, AS(vec_f4, vector_12.m128d_f64[0]),
                    AS(vec_f4, *(double *)&wide_15 * ((1.0 - amount_12 * gauge_scale_steps_6) * 36.0) +
                                   v_shufpd(vector_12, vector_12, 1).m128d_f64[0]),
                    AS(vec_f4, *(double *)&wide_15), 1.0 - amount_13 * (amount_13 * (amount_13 * (amount_13 * amount_13))));
                if (draw_live_overlay_picture_3) {
                    if (draw_live_overlay_picture_3 == 2) {
                        create_flash_object(row_alpha_2, &speedometer_color_transform, "flash.geom.ColorTransform");
                        load_gauge_picture(row_alpha_2, &speedometer_dial_clip, 6, value_32, -32.0, -32.0);
                        for (m = 0; m != 1440; m += 96) {
                            create_gauge_shape(row_alpha_2, &speedometer_dial_clip, (int64)&speedometer_shapes + m);
                            if (m == 96)
                                load_gauge_picture(row_alpha_2, &speedometer_dial_clip, 5, loaded_texture, -32.0, -32.0);
                        }
                        set_flash_member(row_alpha_2, &hud_data_318980, "mask", &hud_data_3189e0);
                        amount_14 = 0.0;
                        *(uint64 *)&vector_25.m128d_f64[0] = &hud_data_318e60;
                        while (*(uint64 *)&amount_14 != 5) {
                            row_alpha_6 = row_alpha_15;
                            gauge_scale_steps_11 = amount_14;
                            text_6 = (char *)&speedometer_shapes + 240 * *(uint64 *)&amount_14 + 1440;
                            text_1 = (char *)&speedometer_shapes + 240 * *(uint64 *)&amount_14;
                            if ((uint32)create_flash_object(row_alpha_15, text_6, "flash.display.Sprite")) {
                                invoke_flash_method(row_alpha_6, &speedometer_dial_clip, "addChild", text_6, 1u);
                                load_gauge_picture(row_alpha_6, text_6, LOW_INT32(gauge_scale_steps_11), *(int64 *)&amount_56, 0.0, -138.0);
                                set_flash_property(row_alpha_6, text_6, "visible", 2u, 0);
                                create_gauge_shape(row_alpha_6, text_6, (int64)(text_1 + 1488));
                            }
                            text_7 = (int64)(text_1 + 1584);
                            create_gauge_shape(row_alpha_6, &speedometer_dial_clip, text_7);
                            set_flash_member(row_alpha_6, text_6, "mask", text_7);
                            text_8 = *(uint64 *)&vector_25.m128d_f64[0];
                            value_34 = 0;
                            value_35 = 8 * (*(uint64 *)&gauge_scale_steps_11 == 4);
                            wide_3 = *(uint64 *)((char *)&hud_data_241870 + value_35);
                            *(uint64 *)&wide_15 = *(uint64 *)((char *)&hud_data_241470 + value_35);
                            *(uint64 *)&vector_27.m128d_f64[0] = wide_3;
                            while (value_34 < 4) {
                                row_alpha_7 = row_alpha_15;
                                set_flash_number_property(row_alpha_15, text_8, "y", *(double *)&wide_15);
                                set_flash_number_property(row_alpha_7, text_8, "scaleX", vector_27.m128d_f64[0]);
                                set_flash_number_property(row_alpha_7, text_8, "scaleY", vector_27.m128d_f64[0]);
                                value_34 += 3LL;
                                text_8 += 144;
                            }
                            *(uint64 *)&vector_25.m128d_f64[0] += 240LL;
                            *(uint64 *)&amount_14 = *(uint64 *)&gauge_scale_steps_11 + 1LL;
                        }
                        row_alpha_2 = row_alpha_15;
                        for (n = 0; n != 288; n += 48)
                            create_flash_text_field(row_alpha_2, &speedometer_dial_clip, (int64)&speedometer_shapes + n + 3504,
                                                    0x92000010A8LL);
                        memset(&hud_data_318780, 255, 0x118u);
                        hud_long_318778 = 0x4022000000000000LL;
                        value_36 = -7;
                        text_9 = (char *)&hud_data_318b60;
                        while (value_36) {
                            speedometer_digit_drum_state[value_36 + 18] = 0;
                            speedometer_digit_drum_state[value_36 + 11] = 0;
                            set_flash_number_property(row_alpha_2, text_9, "alpha", 0.0);
                            ++value_36;
                            text_9 += 96;
                        }
                    } else if (*(double *)&hud_long_3188b0 == current_speedometer_size_percent_2) {
                    LABEL_169:
                        value_37 = 0xE34B6600000000LL;
                        value_125 = 0;
                        theme_color = get_theme_color(1, speedometer_color_choice == 7, (int *)&value_125);
                        value_38 = value_125;
                        theme_color_2 = theme_color;
                        buffer_1[0] = 0u;
                        convert_rgb_to_hsv(buffer_1, value_125);
                        if (*((float *)buffer_1 + 1) >= 0.30000001 && (*(float *)buffer_1 < 15.0 || *(float *)buffer_1 >= 290.0)) {
                            value_37 = 0xEE9A3C00000000LL;
                            if (*(float *)buffer_1 >= 345.0)
                                value_37 = 0xEFC54800000000LL;
                            if (*(float *)buffer_1 < 290.0)
                                value_37 = 0xEFC54800000000LL;
                        }
                        blend_colors_2 = blend_colors(value_38, 0xFFFFFFu, 0.59);
                        *(uint64 *)&buffer_2[0] = (blend_colors(value_38, 0xFFFFFFu, 0.28) << 32) | blend_colors_2;
                        *(uint64 *)&buffer_2[1] = value_38 | value_37;
                        if (theme_color_2) {
                            *(uint64 *)&vector_27.m128d_f64[0] = buffer_2;
                        } else {
                            if ((uint32)speedometer_color_choice > 6)
                                current_speedometer_color_choice = 0;
                            else
                                current_speedometer_color_choice = speedometer_color_choice;
                            *(uint64 *)&vector_27.m128d_f64[0] = (char *)&data_2bf270 + 16 * current_speedometer_color_choice;
                        }
                        amount_16 = ymmword_31872C.m256_f32[1];
                        tachometer_scale_2 = get_tachometer_scale(LOW_INT32(ymmword_31872C.m256_f32[1]));
                        value_123 = value_39;
                        if (theme_color_2)
                            current_speedometer_color_choice_2 = value_38 | 0x1000000;
                        else
                            current_speedometer_color_choice_2 = speedometer_color_choice;
                        LOW32(wide_13) = current_speedometer_color_choice_2;
                        DWORD1(wide_13) = speedometer_style == 2;
                        DWORD2(wide_13) = menu_language_choice ^ active_translation_table;
                        *((float *)&wide_13 + 3) = amount_16;
                        amount_52 = ymmword_31872C.m256_f32[2];
                        if ((uint32)memcmp(&wide_13, &hud_block_318838, 0xCu)) {
                            value_40 = 0;
                            call_shape_method(row_alpha_2, &hud_data_3188f0, "clear", 0, 0.0, 0.0, 0.0);
                            call_shape_method(row_alpha_2, &hud_data_318e30, "clear", 0, 0.0, 0.0, 0.0);
                            value_41 = row_alpha_15;
                            value_42 = *(uint64 *)&vector_26.m128d_f64[0];
                            pointer_5 = (float *)&hud_data_242190;
                            LOW32(wide_15) = 622;
                            while (value_40 != 4) {
                                draw_colored_glyph(value_41, &hud_data_3188f0, value_42, value_40 + 1811, 0x9A96A8u, *pointer_5, 0.0, 0.0);
                                value_43 = wide_15;
                                draw_colored_glyph(value_41, &hud_data_3188f0, value_42, value_40++ | 0x700, 0xFFFFFFu, 0.17,
                                                   (double)(int)wide_15, 49.0);
                                ++pointer_5;
                                LOW32(wide_15) = value_43 + 71;
                            }
                            row_alpha_8 = row_alpha_15;
                            value_44 = 0;
                            for (ii = 0; ii != 135; ii += 45)
                                draw_colored_glyph(row_alpha_8, &hud_data_3188f0, *(int64 *)&vector_26.m128d_f64[0], value_44++ | 0x704,
                                                   0xF1EFF6u, 1.0, 594.0, (double)ii + 231.5);
                            value_45 = 0;
                            value_46 = 0;
                            while (value_45 != 60) {
                                draw_filled_round_rect(
                                    row_alpha_8, (int64)&hud_data_3188f0, 0.2,
                                    (double)((uint8)(value_46 + 36 * ((uint8)value_45 / 0x14u)) + 625),
                                    (double)((uint8)(45 * ((uint8)value_45 / 0x14u)) + 235), 8.0, 13.0, 1.8,
                                    *(uint32 *)(*(uint64 *)&vector_27.m128d_f64[0] + 8LL * ((uint8)value_45 % 0x14u < 3) + 4));
                                ++value_45;
                                value_46 += 11;
                            }
                            value_47 = 0;
                            value_48 = 3;
                            while (1) {
                                value_4 = value_48-- == 0;
                                if (value_4)
                                    break;
                                draw_colored_glyph(row_alpha_8, &hud_data_318e30, *(int64 *)&vector_26.m128d_f64[0], value_47++ | 0x710,
                                                   **(uint32 **)&vector_27.m128d_f64[0], 1.0, 0.0, 0.0);
                            }
                            text_10 = "km/h";
                            if (speedometer_style == 2)
                                text_10 = "mph";
                            text_11 = translate_text(text_10);
                            value_49 = *(uint64 *)&vector_26.m128d_f64[0];
                            draw_speedo_label(row_alpha_8, *(int64 *)&vector_26.m128d_f64[0], &hud_data_318e30, 1u, text_11);
                            text_12 = translate_text("GEAR");
                            draw_speedo_label(row_alpha_8, value_49, &hud_data_318e30, 3u, text_12);
                            text_13 = translate_text("FUEL");
                            draw_speedo_label(row_alpha_8, value_49, &hud_data_318e30, 5u, text_13);
                            text_14 = translate_text("ENGINE");
                            draw_speedo_label(row_alpha_8, value_49, &hud_data_318e30, 6u, text_14);
                            text_15 = translate_text("BODY");
                            draw_speedo_label(row_alpha_8, value_49, &hud_data_318e30, 7u, text_15);
                            value_50 = 16;
                            for (jj = 0; jj != 3; ++jj) {
                                set_flash_number_property(
                                    row_alpha_8, (int64)&speedometer_color_transform, (int64)pointer_23faa0[jj],
                                    (double)(uint8)(*(uint32 *)(*(uint64 *)&vector_27.m128d_f64[0] + 8LL) >> value_50) / 255.0);
                                value_50 -= 8;
                            }
                            for (kk = 0; kk != 288; kk += 48)
                                set_flash_member(row_alpha_8, (int64)&speedometer_shapes + kk + 2976, "colorTransform",
                                                 &speedometer_color_transform);
                            row_alpha_9 = row_alpha_15;
                            effect_shape_layer = (char *)&hud_data_318f20;
                            for (mm = 0; mm != 5; ++mm) {
                                call_shape_method(row_alpha_9, (int64)(effect_shape_layer - 96), "clear", 0, 0.0, 0.0, 0.0);
                                *((uint32 *)&speedometer_digit_drum_state[34] + mm + 1) = 0;
                                call_shape_method(row_alpha_9, effect_shape_layer, "clear", 0, 0.0, 0.0, 0.0);
                                draw_filled_rect(row_alpha_9, effect_shape_layer, 0, 1.0, 0.0, -138.0, 144.0, 168.0);
                                effect_shape_layer += 240;
                            }
                            hud_int_318888 = 0;
                            row_alpha_10 = row_alpha_15;
                            for (nn = 0; nn != 672; nn += 96)
                                call_shape_method(row_alpha_10, (int64)&speedometer_shapes + nn + 720, "clear", 0, 0.0, 0.0, 0.0);
                        }
                        if ((uint32)memcmp(&wide_13, &hud_block_318838, 0x14u)) {
                            amount_17 = ymmword_31872C.m256_f32[1];
                            amount_18 = ymmword_31872C.m256_f32[2];
                            tachometer_scale = get_tachometer_scale(LOW_INT32(ymmword_31872C.m256_f32[1]));
                            value_52 = value_51;
                            value_124 = tachometer_scale;
                            value_122 = LOW32(amount_17);
                            value_53 = 0x100000;
                            amount_50 = amount_18;
                            value_54 = value_51 * tachometer_scale;
                            value_55 = LOW_INT32(amount_17) <= 0;
                            row_alpha_11 = row_alpha_15;
                            if (!value_55)
                                value_53 = LOW32(amount_18);
                            value_56 = 0;
                            LOW32(amount_54) = value_54;
                            current_speedometer_size_percent_2 = 441.0 / (double)value_54;
                            *(uint64 *)&wide_15 = 0;
                            call_shape_method(row_alpha_15, &speedometer_plate_shape, "clear", 0, 0.0, 0.0, 0.0);
                            call_shape_method(row_alpha_11, &speedometer_glow_shape, "clear", 0, 0.0, 0.0, 0.0);
                            call_shape_method(row_alpha_11, &hud_data_318a10, "clear", 0, 0.0, 0.0, 0.0);
                            call_shape_method(row_alpha_11, &hud_data_318a70, "clear", 0, 0.0, 0.0, 0.0);
                            draw_glow_rect(row_alpha_11, &speedometer_glow_shape, 0.26, 18.0, 49.5, 258.0, 461.0, 30.0,
                                           *(uint32 *)(*(uint64 *)&vector_27.m128d_f64[0] + 8LL));
                            value_57 = value_52 * value_53;
                            value_58 = value_52;
                            value_121 = value_52;
                            value_59 = 0;
                            *(uint64 *)&amount_56 = HIGH32(value_58);
                            value_60 = value_57;
                            value_61 = row_alpha_15;
                            gauge_scale_steps_11 = current_speedometer_size_percent_2 * 0.7;
                            while (value_59 <= LOW_INT32(amount_54)) {
                                vector_16 = (Vec128) * (uint64 *)&current_speedometer_size_percent_2;
                                vector_16.m128d_f64[0] = *(double *)&wide_15 * current_speedometer_size_percent_2 + 46.5;
                                value_62 = *(uint32 *)(*(uint64 *)&vector_27.m128d_f64[0] + 8LL * (value_56 >= value_60) + 4);
                                vector_25.m128d_f64[0] = vector_16.m128d_f64[0];
                                draw_beveled_plate(value_61, &speedometer_plate_shape, value_62, 0.2, AS(vec_f4, vector_16),
                                                   gauge_scale_steps_11);
                                draw_beveled_plate(value_61, &speedometer_glow_shape, value_62, 1.0,
                                                   AS(vec_f4, (Vec128) * (uint64 *)&vector_25.m128d_f64[0]), gauge_scale_steps_11);
                                value_56 += LOW32(amount_56);
                                ++value_59;
                                *(double *)&wide_15 = *(double *)&wide_15 + 1.0;
                            }
                            if (value_122 > 0) {
                                value_63 = 0;
                                value_64 = 0;
                                pointer_6 = (int128 *)(*(uint64 *)&vector_26.m128d_f64[0] + 240LL);
                                value_65 = HIGH32(value_124);
                                *(double *)&wide_15 = (double)(int)value_124;
                                *(uint64 *)&amount_56 = (uint32)(HIGH32(value_124) * LOW32(amount_56));
                                while (value_63 <= (int)value_124) {
                                    wide_4 = *pointer_6;
                                    *(uint128 *)((char *)buffer_1 + 12) = *(int128 *)((char *)pointer_6 + 12);
                                    buffer_1[0] = wide_4;
                                    *(float *)&wide_4 = (double)value_63 * 441.0 / *(double *)&wide_15;
                                    *(float *)buffer_1 = *(float *)&wide_4 + *(float *)buffer_1;
                                    if (value_64 >= LOW_INT32(amount_50))
                                        value_66 = *(uint32 *)(*(uint64 *)&vector_27.m128d_f64[0] + 12LL);
                                    else
                                        value_66 = buffer_1[1];
                                    LOW32(buffer_1[1]) = value_66;
                                    append_number(append_string_7, value_63);
                                    draw_centered_vector_text(row_alpha_15, &speedometer_plate_shape, *(int64 *)&vector_26.m128d_f64[0],
                                                              buffer_1, append_string_7);
                                    value_64 += LOW32(amount_56);
                                    value_63 += value_65;
                                }
                            }
                            text_16 = "RPM x1000";
                            if ((uint32)(value_121 >> 35) < 0x7D)
                                text_16 = "RPM x100";
                            text_17 = translate_text(text_16);
                            value_67 = row_alpha_15;
                            draw_speedo_label(row_alpha_15, *(int64 *)&vector_26.m128d_f64[0], &speedometer_plate_shape, 4u, text_17);
                            wide_5 = *(uint64 *)&current_speedometer_size_percent_2;
                            *(uint128 *)vector_17.m256d_f64 = block_241200;
                            *(uint128 *)&vector_17.m256d_f64[2] = block_241200;
                            *(double *)&wide_5 = current_speedometer_size_percent_2 * -0.15;
                            *(uint64 *)append_string_7 = 0xC07E100000000000LL;
                            wide_15 = wide_5;
                            vector_18.m256d_f64[0] = current_speedometer_size_percent_2 * -0.15;
                            vector_18.m256d_f64[1] = current_speedometer_size_percent_2 * -0.15;
                            vector_18.m256d_f64[2] = current_speedometer_size_percent_2 * -0.15;
                            vector_18.m256d_f64[3] = current_speedometer_size_percent_2 * -0.15;
                            vector_19 = v256_blendpd(vector_18, (Vec256)(*(Vec256 *)0x245000LL), 7);
                            *(Vec128 *)vector_18.m256d_f64 = v_unpcklpd((Vec128)block_241200, *(Vec128 *)vector_18.m256d_f64);
                            vector_18.m256d_f64[2] = 0.0;
                            vector_18.m256d_f64[3] = 0.0;
                            *(Vec256 *)&append_string_7[8] = v256_addpd(vector_19, v256_blendpd(vector_17, vector_18, 3));
                            wide_7 = hud_block_242500;
                            value_120 = 0x406DC00000000000LL;
                            fill_polygon(value_67, &hud_data_318a10, 1.0, 0, append_string_7, 4u);
                            value_68 = 18;
                            for (i1 = 5; i1 != 15; ++i1) {
                                value_69 = (uint16)(i1 * value_68) / 0x8Cu;
                                amount_19 = (double)value_69;
                                amount_20 = (double)(int16)(value_69 + 288);
                                *(double *)buffer_1 = 0.2 * (288.0 - amount_20) + *(double *)&wide_15;
                                *((double *)buffer_1 + 1) = amount_20;
                                *(double *)&buffer_1[1] = amount_19 * 0.4 + *(double *)buffer_1;
                                *((double *)&buffer_1[1] + 1) = amount_20;
                                *(double *)&wide_8 = 0.2 * (amount_19 * 0.4 - amount_20 + 288.0) + *(double *)&wide_15 + amount_19;
                                *((uint64 *)&wide_8 + 1) = 0x4072000000000000LL;
                                value_70 = *(uint32 *)(*(uint64 *)&vector_27.m128d_f64[0] + 8LL);
                                *(double *)&wide_9 =
                                    0.2 * (288.0 - (258.0 - amount_19 + amount_19 * 0.4)) + *(double *)&wide_15 + amount_19;
                                *((double *)&wide_9 + 1) = 258.0 - amount_19 + amount_19;
                                *(double *)&wide_10 = amount_19 * 0.4 + 0.2 * (288.0 - (258.0 - amount_19)) + *(double *)&wide_15;
                                *((double *)&wide_10 + 1) = 258.0 - amount_19;
                                *(double *)&wide_11 = 0.2 * (288.0 - (258.0 - amount_19)) + *(double *)&wide_15;
                                *((double *)&wide_11 + 1) = 258.0 - amount_19;
                                fill_polygon(row_alpha_15, &hud_data_318a70, 0.026, value_70, buffer_1, 6u);
                                value_68 += 18;
                            }
                            hud_int_318848 = LOW32(amount_52);
                            hud_block_318838 = wide_13;
                            hud_int_31885c = -1;
                            hud_long_318854 = -1;
                            hud_long_318778 = 0x4022000000000000LL;
                        }
                        amount_21 = *(double *)&speedometer_needle_smoothing;
                        if (speedometer_gear_value >= 0)
                            amount_21 = (double)speedometer_gear_value * 0.1;
                        row_alpha_12 = row_alpha_15;
                        pointer_7 = *(float **)&vector_26.m128d_f64[0];
                        *(double *)&speedometer_needle_smoothing =
                            (amount_21 - *(double *)&speedometer_needle_smoothing) * (amount_57 / (amount_57 + 0.04)) +
                            *(double *)&speedometer_needle_smoothing;
                        value_71 = hud_int_318850;
                        vector_20.m128d_f64[1] = *((double *)&wide_1 + 1);
                        vector_21.m128d_f64[1] = *((double *)&wide_1 + 1);
                        vector_21.m128d_f64[0] = (double)hud_int_31884c + 0.6;
                        vector_20.m128d_f64[0] = (double)hud_int_31884c + -0.6;
                        value_72 = (int)(*(double *)&speedometer_needle_smoothing + 0.5);
                        if (!((uint8) * (uint128 *)&PUT_DOWN(v_cmpnltsd(vector_21, (Vec128)(uint64)speedometer_needle_smoothing)) &
                                  (uint8) * (uint128 *)&PUT_DOWN(v_cmpnltsd((Vec128)(uint64)speedometer_needle_smoothing, vector_20)) & 1 |
                              (hud_int_31884c == value_72))) {
                            hud_int_31884c = (int)(*(double *)&speedometer_needle_smoothing + 0.5);
                            value_75 = 9999;
                            value_76 = value_72 & ~(value_72 >> 31);
                            if (value_76 < 9999)
                                value_75 = value_76;
                            append_number_3 = (uint32)append_number(hud_data_31888c, value_75) - (uint32)hud_data_31888c;
                            append_number_4 = append_number_3;
                            hud_int_318850 = append_number_3;
                            value_77 = append_number_3 - 1;
                            amount_24 = hud_data_241280[append_number_4 - 1];
                            while (value_77 >= 0) {
                                value_78 = (uint32)value_77;
                                value_79 = *((uint8 *)&speedometer_digit_drum_state[37] + (uint32)value_77-- + 4) == 49;
                                wide_6 = *((uint64 *)&hud_data_241750 + value_79);
                                amount_25 = amount_24 + *(double *)&wide_6 * -0.5;
                                amount_24 = amount_24 - *(double *)&wide_6;
                                *(double *)&speedometer_digit_drum_state[value_78 + 23] = amount_25;
                            }
                        }
                        value_73 = 0;
                        tachometer_scale_2 = (uint32)(value_123 * tachometer_scale_2);
                        while (value_73 != 4) {
                            value_74 = 0xFFFFFFFFLL;
                            amount_22 = 0.0;
                            if (value_73 < hud_int_318850) {
                                amount_22 = *(double *)&speedometer_digit_drum_state[value_73 + 23];
                                value_74 = (uint32)(*((char *)&speedometer_digit_drum_state[37] + value_73 + 4) - 48);
                            }
                            amount_23 = amount_57;
                            if (hud_int_318850 != value_71)
                                amount_23 = 0.0;
                            animate_digit_drum(row_alpha_12, pointer_7, 0xFFFFFF, (uint32)value_73++, value_74, AS(vec_f4, amount_22), 1.0,
                                               AS(vec_f4, amount_23));
                        }
                        blend_colors_3 = blend_colors(0xFFFFFFu, **(uint32 **)&vector_27.m128d_f64[0], 0.7);
                        if (LOW32(ymmword_31872C.m256_f32[3]) == 98) {
                            value_119 = 12;
                        } else if (LOW32(ymmword_31872C.m256_f32[3]) == 99) {
                            value_119 = 13;
                        } else {
                            value_80 = 10;
                            if (ymmword_31872C.m256_f32[3] < 0.0)
                                goto LABEL_251;
                            if (LOW32(ymmword_31872C.m256_f32[3])) {
                                value_80 = 14;
                                if (LOW32(ymmword_31872C.m256_f32[3]) < 0xA)
                                    value_80 = LOW32(ymmword_31872C.m256_f32[3]);
                                goto LABEL_251;
                            }
                            value_119 = 11;
                        }
                        value_80 = value_119;
                    LABEL_251:
                        pointer_8 = pointer_7;
                        animate_digit_drum(row_alpha_12, pointer_7, blend_colors_3, 4, value_80, AS(vec_f4, pointer_7[18]),
                                           0.6666666666666666, AS(vec_f4, 0.0));
                        amount_26 = 0.0;
                        if (LOW_INT32(ymmword_31872C.m256_f32[1]) > 0)
                            amount_26 = (double)LOW_INT32(ymmword_31872C.m256_f32[0]);
                        amount_27 = ((amount_26 - *(double *)&speedometer_bar_smoothing) * (amount_57 / (amount_57 + 0.05)) +
                                     *(double *)&speedometer_bar_smoothing) *
                                    (double)(int)value_123;
                        *(double *)&speedometer_bar_smoothing =
                            (amount_26 - *(double *)&speedometer_bar_smoothing) * (amount_57 / (amount_57 + 0.05)) +
                            *(double *)&speedometer_bar_smoothing;
                        gauge_scale_steps_8 = 0.0;
                        amount_28 = amount_27 / (double)HIGH32(value_123);
                        if (amount_28 >= 0.02) {
                            value_81 = (uint32)(tachometer_scale_2 + 1);
                            gauge_scale_steps_8 = min_double((double)(int)value_81, amount_28);
                        }
                        gauge_scale_steps_9 = (int)gauge_scale_steps_8;
                        if ((uint32)hud_long_318854 == (int)gauge_scale_steps_8) {
                            amount_29 = *(double *)&hud_long_318778;
                            gauge_scale_steps_10 = (double)gauge_scale_steps_9;
                        } else {
                            gauge_scale_steps_11 = gauge_scale_steps_8;
                            value_82 = 0;
                            vector_25.m128d_f64[0] = (double)gauge_scale_steps_9;
                            amount_56 = 441.0 / (double)(int)tachometer_scale_2;
                            if ((int)tachometer_scale_2 < gauge_scale_steps_9 || LOW_INT32(ymmword_31872C.m256_f32[1]) <= 0) {
                                LOW8(value_82) = (int)tachometer_scale_2 < gauge_scale_steps_9;
                                LOW32(value_83) = 2 * value_82;
                            } else {
                                value_83 = gauge_scale_steps_9 * HIGH32(value_123) >= (int)value_123 * LOW32(ymmword_31872C.m256_f32[2]);
                            }
                            *(double *)&wide_15 = (double)gauge_scale_steps_9 * (441.0 / (double)(int)tachometer_scale_2) + 46.5;
                            set_flash_number_property(row_alpha_12, &hud_data_3189e0, "x", *(double *)&wide_15);
                            set_flash_number_property(row_alpha_12, &hud_data_318a40, "x", *(double *)&wide_15);
                            pointer_8 = (float *)&hud_data_318aa0;
                            set_flash_number_property(row_alpha_12, &hud_data_318aa0, "x", *(double *)&wide_15);
                            if ((int)hud_long_318854 < 0 || ((uint32)hud_long_318854 == 0) != (gauge_scale_steps_9 == 0)) {
                                pointer_8 = (float *)&hud_data_318a40;
                                set_flash_property(row_alpha_12, &hud_data_318a40, "visible", 2u, gauge_scale_steps_9 > 0);
                            }
                            if ((uint32)value_83 != HIGH32(hud_long_318854)) {
                                pointer_8 = (float *)&hud_data_318ad0;
                                call_shape_method(row_alpha_12, &hud_data_318ad0, "clear", 0, 0.0, 0.0, 0.0);
                                if ((uint32)value_83 <= 1) {
                                    pointer_8 = (float *)&hud_data_318ad0;
                                    draw_beveled_plate(row_alpha_12, (int64)&hud_data_318ad0,
                                                       *(uint32 *)(*(uint64 *)&vector_27.m128d_f64[0] + 8LL * ((uint32)value_83 != 0) + 4),
                                                       1.0, AS(vec_f4, (Vec128)0), amount_56 * 0.7);
                                }
                            }
                            amount_29 = 9.0;
                            gauge_scale_steps_8 = gauge_scale_steps_11;
                            gauge_scale_steps_10 = vector_25.m128d_f64[0];
                            LOW32(hud_long_318854) = gauge_scale_steps_9;
                            HIGH32(hud_long_318854) = value_83;
                            hud_long_318778 = 0x4022000000000000LL;
                        }
                        amount_30 = gauge_scale_steps_8 - gauge_scale_steps_10;
                        if (amount_30 > amount_29 + 0.01 || amount_29 + -0.01 > amount_30) {
                            pointer_8 = (float *)&hud_data_318aa0;
                            hud_long_318778 = *(uint64 *)&amount_30;
                            set_flash_number_property(row_alpha_12, &hud_data_318aa0, "alpha", amount_30);
                        }
                        speedometer_shown_extra_values_2 = speedometer_shown_extra_values;
                        value_84 = HIGH32(speedometer_shown_extra_values);
                        *(float *)buffer_1 = ymmword_31872C.m256_f32[4];
                        *(uint64 *)((char *)buffer_1 + 4) = speedometer_shown_extra_values;
                        lit_segment_count = get_lit_segment_count(LOW_INT32(ymmword_31872C.m256_f32[4]), pointer_8, value_81);
                        value_86 = lit_segment_count | (32 * get_lit_segment_count(speedometer_shown_extra_values_2, pointer_8, value_85));
                        value_88 = value_86 | ((uint32)get_lit_segment_count(value_84, pointer_8, value_87) << 10);
                        if (value_88 != hud_int_31885c) {
                            hud_int_31885c = value_88;
                            value_98 = 0;
                            call_shape_method(row_alpha_12, &hud_data_318b30, "clear", 0, 0.0, 0.0, 0.0);
                            while (value_98 != 3) {
                                lit_segment_count_2 = get_lit_segment_count(*((uint32 *)buffer_1 + value_98), &hud_data_318b30, value_99);
                                if (lit_segment_count_2) {
                                    value_100 = *(uint32 *)(*(uint64 *)&vector_27.m128d_f64[0] + 8LL);
                                    *(double *)&wide_15 = (double)(45 * (int)value_98 + 235);
                                    draw_glow_rect(row_alpha_12, &hud_data_318b30, 0.24, 14.0, 625.0, *(double *)&wide_15,
                                                   (double)(11 * lit_segment_count_2 - 3), 13.0, value_100);
                                } else {
                                    *(double *)&wide_15 = (double)(45 * (int)value_98 + 235);
                                }
                                value_101 = 0;
                                value_102 = 625;
                                while (lit_segment_count_2 != value_101) {
                                    draw_filled_round_rect(row_alpha_15, (int64)&hud_data_318b30, 1.0, (double)value_102,
                                                           *(double *)&wide_15, 8.0, 13.0, 1.8,
                                                           *(uint32 *)(*(uint64 *)&vector_27.m128d_f64[0] + 8LL * (value_101++ < 3) + 4));
                                    value_102 += 11;
                                }
                                row_alpha_12 = row_alpha_15;
                                ++value_98;
                            }
                        }
                        *(uint64 *)&vector_27.m128d_f64[0] += 12LL;
                        amount_31 = AS_DOUBLE(&hud_data_318b90);
                        amount_32 = AS_DOUBLE(&hud_data_241cb0);
                        value_89 = -180;
                        value_90 = 622;
                        value_91 = 0;
                        *(double *)&wide_15 = amount_57 / (amount_57 + 0.03);
                        while (1) {
                            if (value_91 == 3) {
                                value_92 = LOW32(ymmword_31872C.m256_f32[5]);
                                value_93 = LOW_INT32(ymmword_31872C.m256_f32[5]) > 0;
                            } else {
                                if (value_91 == 7) {
                                    row_alpha_2 = row_alpha_15;
                                    goto LABEL_327;
                                }
                                value_92 = 100;
                                if (value_91 >= 4)
                                    value_92 = *((uint32 *)&wide_7 + value_91 + 2);
                                if ((uint32)value_91 == 2) {
                                    LOW32(value_93) = LOW8(ymmword_31872C.m256_f32[6]) & 5;
                                } else if ((uint32)value_91 == 1) {
                                    LOW32(value_93) = LOW8(ymmword_31872C.m256_f32[6]) & 0x40;
                                } else if ((uint32)value_91) {
                                    LOW32(value_93) = (uint32)value_92 < 0x10;
                                } else {
                                    LOW32(value_93) = LOW8(ymmword_31872C.m256_f32[6]) & 0x20;
                                }
                            }
                            amount_33 = 0.0;
                            if ((uint32)value_93) {
                                if (value_91 == 1 || value_92 <= 15) {
                                    value_94 = 1;
                                    amount_33 = amount_57 + *(double *)&speedometer_digit_drum_state[value_91 + 11];
                                } else {
                                    value_94 = 0;
                                }
                                amount_34 = 1.0;
                            } else {
                                value_94 = 0;
                                amount_34 = 0.0;
                            }
                            *(double *)&speedometer_digit_drum_state[value_91 + 11] = amount_33;
                            amount_35 = *(double *)&speedometer_digit_drum_state[value_91 + 4];
                            if (!(((uint32)value_93 == 0) | (uint8)value_94 ^ 1)) {
                                amount_55 = 1.0;
                                amount_34 = 1.0;
                                if (amount_33 < 3.0) {
                                    LOW32(gauge_scale_steps_11) = value_90;
                                    vector_25.m128d_f64[0] = amount_31;
                                    value_95 = value_89;
                                    pointer_9 = *(uint32 **)&amount_32;
                                    amount_56 = amount_35;
                                    compute_sin_cos_degrees((double *)append_string_7, &amount_55, amount_33 * 600.0);
                                    amount_35 = amount_56;
                                    amount_32 = *(double *)&pointer_9;
                                    value_89 = value_95;
                                    value_90 = LOW32(gauge_scale_steps_11);
                                    amount_31 = vector_25.m128d_f64[0];
                                    amount_34 = amount_55 * 0.44 + 0.5600000000000001;
                                }
                            }
                            amount_36 = (amount_34 - amount_35) * *(double *)&wide_15 + amount_35;
                            if ((uint32)value_93 || (amount_37 = 0.0, amount_36 >= 0.01)) {
                                if ((!(uint32)value_93 || (amount_37 = 1.0, (amount_36 <= 0.99) | (uint8)value_94)) &&
                                    (amount_37 = (amount_34 - amount_35) * *(double *)&wide_15 + amount_35, amount_36 <= 0.0)) {
                                    amount_37 = (amount_34 - amount_35) * *(double *)&wide_15 + amount_35;
                                } else {
                                    value_96 = hud_int_318888;
                                    if (!_bittest(&value_96, value_91)) {
                                        amount_56 = amount_37;
                                        amount_38 = 49.0;
                                        vector_25.m128d_f64[0] = amount_32;
                                        value_97 = 594;
                                        LOW32(gauge_scale_steps_11) = value_90;
                                        hud_int_318888 |= 1 << value_91;
                                        pointer_10 = *(uint32 **)&vector_27.m128d_f64[0];
                                        if (value_91 >= 4) {
                                            amount_38 = (double)value_89 + 231.5;
                                        } else {
                                            value_97 = value_90;
                                            pointer_10 = *(uint32 **)&amount_32;
                                        }
                                        blend_colors_4 = *pointer_10;
                                        current_speedometer_size_percent_2 = amount_38;
                                        draw_glow_rect(row_alpha_15, *(int64 *)&amount_31, 0.34, 20.0, (double)(value_97 - 12),
                                                       amount_38 + -8.0, 24.0, 16.0, blend_colors_4);
                                        if (value_91 <= 3)
                                            blend_colors_4 = blend_colors(blend_colors_4, 0xFFFFFFu, 0.3);
                                        draw_colored_glyph(row_alpha_15, *(int64 *)&amount_31, *(int64 *)&vector_26.m128d_f64[0],
                                                           value_91 | 0x700, blend_colors_4, 1.0, (double)value_97,
                                                           current_speedometer_size_percent_2);
                                        amount_37 = amount_56;
                                        amount_32 = vector_25.m128d_f64[0];
                                        value_90 = LOW32(gauge_scale_steps_11);
                                        amount_35 = *(double *)&speedometer_digit_drum_state[value_91 + 4];
                                    }
                                }
                            }
                            if (amount_37 != amount_35) {
                                row_alpha_13 = row_alpha_15;
                                pointer_11 = *(uint32 **)&amount_32;
                                *(double *)&speedometer_digit_drum_state[value_91 + 4] = amount_37;
                                set_flash_number_property(row_alpha_13, *(uint64 *)&amount_31 - 48LL, "alpha", amount_37);
                                amount_32 = *(double *)&pointer_11;
                            }
                            ++value_91;
                            *(uint64 *)&amount_31 += 96LL;
                            *(uint64 *)&amount_32 += 4LL;
                            value_89 += 45;
                            value_90 += 71;
                        }
                    }
                    hud_long_3188b0 = *(uint64 *)&current_speedometer_size_percent_2;
                    set_flash_number_property(row_alpha_2, &speedometer_dial_clip, "alpha", current_speedometer_size_percent_2);
                    goto LABEL_169;
                }
                if (current_speedometer_speed_value < 0)
                    amount_15 = 0.0;
                else
                    amount_15 = (double)speedometer_gear_value * 0.1;
                speedometer_needle_smoothing = *(uint64 *)&amount_15;
                speedometer_bar_smoothing = 0;
            LABEL_327:
                data_entry_index_2 = data_entry_index_4;
            }
            current_speedometer_speed_value_2 = -1;
            if (!(data_entry_index_2 | speedometer_redraw_style) && !is_menu_open && !is_game_input_blocked && !is_emote_wheel_enabled)
                current_speedometer_speed_value_2 = speedometer_speed_value;
            current_speedometer_style = speedometer_style;
            if ((uint32)speedometer_position_choice > 4)
                current_speedometer_position_choice = 0;
            else
                current_speedometer_position_choice = speedometer_position_choice;
            if (speedometer_position_nudge >= -10) {
                if (speedometer_position_nudge <= 10)
                    current_speedometer_position_nudge = (double)speedometer_position_nudge;
                else
                    current_speedometer_position_nudge = 10.0;
            } else {
                current_speedometer_position_nudge = -10.0;
            }
            amount_39 = hud_data_2c5320[2 * current_speedometer_position_choice] + -200.0;
            amount_40 = hud_data_2c5320[2 * current_speedometer_position_choice + 1];
            buffer_2[0] = amount_39;
            amount_41 = current_speedometer_position_nudge * -40.0 + amount_40 + -200.0;
            amount_55 = amount_41;
            if (current_speedometer_speed_value_2 >= 0) {
                track_game_menu_widgets_4 = track_game_menu_widgets(row_alpha_2, 8u, buffer_2, &amount_55, 400.0, 400.0);
                amount_39 = buffer_2[0];
                amount_41 = amount_55;
                current_speedometer_speed_value_2 = track_game_menu_widgets_4 == 0 ? -1 : current_speedometer_speed_value_2;
            }
            amount_42 = amount_39 + -3228.0;
            *(double *)&text_18 = amount_41 + -1652.0;
            pointer_12 = pointer_13;
            text_19 = (int64)&pointer_13->m256i_i64[1];
            value_103 = (int64)&pointer_13[1].m256i_i64[3];
            *(uint64 *)&vector_27.m128d_f64[0] = &pointer_13[3].m256i_i64[1];
            *(uint64 *)&wide_15 = (char *)pointer_13 + 152;
            *(uint64 *)&gauge_scale_steps_11 = &pointer_13[6].m256i_i64[1];
            buffer_2[0] = amount_39 + -3228.0;
            amount_55 = *(double *)&text_18;
            if (pointer_13[1].m256i_i32[0] &&
                (pointer_13[2].m256i_i32[4] && pointer_13[5].m256i_i32[4] || hud_long_318428 == (*(uint64 *)0x9200001008)))
                goto LABEL_357;
            if (current_speedometer_speed_value_2 >= 0) {
                *(uint64 *)&current_speedometer_size_percent_2 = &pointer_13[1].m256i_i64[3];
                *(uint64 *)&vector_26.m128d_f64[0] = text_18;
                amount_57 = amount_39 + -3228.0;
                hud_long_318428 = (*(uint64 *)0x9200001008);
                if (!pointer_13[2].m256i_i32[4]) {
                    clear_flash_value((int64)&pointer_13[1].m256i_i64[3]);
                    if ((uint8)game_214F9B0(row_alpha_2, &pointer_12[1].m256i_u64[3], "flash.display.Shape", 0, 0, 0)) {
                        invoke_flash_method(row_alpha_2, 0x9200001018LL, "addChild", (int64)&pointer_12[1].m256i_i64[3], 1u);
                        clear_flash_value((int64)&pointer_12[3].m256i_i64[1]);
                        get_flash_member(row_alpha_2, (int64)&pointer_12[1].m256i_i64[3], "graphics", (int64)&pointer_12[3].m256i_i64[1]);
                    }
                }
                if (!pointer_12[5].m256i_i32[4] &&
                    create_picture_loader(row_alpha_2, (int64)&pointer_12[6].m256i_i64[1], (int64)&pointer_12[4].m256i_i64[3],
                                          "img://-523501708138004287/1377970515:0,0,224,4")) {
                    value_104 = wide_15;
                    invoke_flash_method(row_alpha_2, 0x9200001018LL, "addChild", wide_15, 1u);
                    set_flash_property(row_alpha_2, value_104, "x", 5u, COERCE__INT64(amount_57 + 3428.0));
                    set_flash_property(row_alpha_2, value_104, "y", 5u, COERCE__INT64(vector_26.m128d_f64[0] + 1852.0));
                    set_flash_property(row_alpha_2, value_104, "scaleX", 5u, 0x3FEA000000000000LL);
                    value_105 = value_104;
                    pointer_12 = pointer_13;
                    set_flash_property(row_alpha_2, value_105, "scaleY", 5u, 0x4004000000000000LL);
                }
                if (pointer_12[1].m256i_i32[0]) {
                    invoke_flash_method(row_alpha_2, 0x9200001018LL, "addChild", text_19, 1u);
                } else {
                    call_flash_on_stage(row_alpha_2, text_19);
                    if (pointer_12[1].m256i_i32[0] && is_video_theme_playing)
                        apply_text_filter(row_alpha_2, text_19, 0);
                }
                speedometer_shown_gear = -2;
                speedometer_shown_speed = -1;
                is_speedometer_shown = 0;
                speedometer_retry_at = 0;
                hud_long_318440 = 0x41CDCD6500000000LL;
                write_log_line("speedo gauge made: text %d dial %d needle %d", pointer_12[1].m256i_i32[0] != 0,
                               pointer_12[4].m256i_i32[0] != 0, pointer_12[5].m256i_i32[4] != 0);
                amount_42 = amount_57;
                text_18 = *(int64 *)&vector_26.m128d_f64[0];
                value_103 = *(uint64 *)&current_speedometer_size_percent_2;
                if (pointer_12[1].m256i_i32[0]) {
                LABEL_357:
                    *(uint64 *)append_string_7 = value_103;
                    *(uint64 *)&append_string_7[8] = wide_15;
                    *(uint64 *)&append_string_7[16] = text_19;
                    if (current_speedometer_speed_value_2 < 0) {
                        if (speedometer_shown_gear != -1) {
                            for (i2 = 0; i2 != 3; ++i2) {
                                value_107 = *(uint64 *)&append_string_7[8 * i2];
                                if (AT(uint32, value_107, 24))
                                    set_flash_property(row_alpha_2, value_107, "visible", 2u, 0);
                            }
                        }
                        speedometer_shown_gear = -1;
                    } else {
                        value_106 = pointer_12[5].m256i_i32[4] == 0;
                        current_speedometer_size_percent_2 = *(double *)&text_19;
                        LOW32(vector_25.m128d_f64[0]) = current_speedometer_style;
                        if (!value_106 && (is_speedometer_shown & 1) == 0 && menu_frame_counter - speedometer_retry_at >= 0) {
                            *(uint64 *)&vector_26.m128d_f64[0] = text_18;
                            amount_57 = amount_42;
                            speedometer_retry_at = menu_frame_counter + 30;
                            if ((uint32)get_flash_member(row_alpha_2, wide_15, "width", 0x92000010A8LL) && (*(uint64 *)0x92000010C0) == 5 &&
                                (*(uint64 *)0x92000010C8)) {
                                amount_42 = amount_57;
                                text_18 = *(int64 *)&vector_26.m128d_f64[0];
                                current_speedometer_style = LOW32(vector_25.m128d_f64[0]);
                                is_speedometer_shown = 1;
                            } else {
                                is_game_object_alive_2 = is_game_object_alive(0xF8BC25F8571FC0C1LL);
                                amount_42 = amount_57;
                                text_18 = *(int64 *)&vector_26.m128d_f64[0];
                                current_speedometer_style = LOW32(vector_25.m128d_f64[0]);
                                if (is_game_object_alive_2) {
                                    invoke_flash_method(row_alpha_2, wide_15, "load", *(int64 *)&gauge_scale_steps_11, 1u);
                                    text_18 = *(int64 *)&vector_26.m128d_f64[0];
                                    amount_42 = amount_57;
                                }
                            }
                        }
                        if (*(double *)&hud_long_318440 != amount_42 || *(double *)&hud_long_318448 != *(double *)&text_18) {
                            value_106 = pointer_12[2].m256i_i32[4] == 0;
                            amount_57 = amount_42;
                            *(uint64 *)&vector_26.m128d_f64[0] = text_18;
                            if (!value_106) {
                                set_flash_property(row_alpha_2, value_103, "x", 5u, *(int64 *)&amount_42);
                                pointer_12 = pointer_13;
                                set_flash_property(row_alpha_2, value_103, "y", 5u, text_18);
                                text_18 = *(int64 *)&vector_26.m128d_f64[0];
                                amount_42 = amount_57;
                            }
                            if (pointer_12[5].m256i_i32[4]) {
                                value_108 = wide_15;
                                set_flash_property(row_alpha_2, wide_15, "x", 5u, COERCE__INT64(amount_42 + 3428.0));
                                pointer_12 = pointer_13;
                                set_flash_property(row_alpha_2, value_108, "y", 5u, COERCE__INT64(vector_26.m128d_f64[0] + 1852.0));
                                text_18 = *(int64 *)&vector_26.m128d_f64[0];
                                amount_42 = amount_57;
                            }
                            hud_long_318440 = *(uint64 *)&amount_42;
                            hud_long_318448 = text_18;
                            current_speedometer_shown_gear = -3;
                            if (speedometer_shown_gear < 0)
                                current_speedometer_shown_gear = speedometer_shown_gear;
                            speedometer_shown_gear = current_speedometer_shown_gear;
                        }
                        if (speedometer_rpm_fraction < 0)
                            amount_43 = NAN;
                        else
                            *(uint64 *)&amount_43 = (uint32)(speedometer_rpm_fraction / 5);
                        value_109 = 0;
                        LOW32(amount_56) = current_speedometer_speed_value_2;
                        if (pointer_12[4].m256i_i32[0]) {
                            LOW8(value_109) = current_speedometer_style == 2;
                            if ((value_109 << 6) + LOW32(amount_43) + 65 != speedometer_shown_speed) {
                                value_110 = *(uint64 *)&vector_27.m128d_f64[0];
                                row_alpha_14 = row_alpha_2;
                                LOW32(vector_26.m128d_f64[0]) = (value_109 << 6) + LOW32(amount_43) + 65;
                                amount_57 = amount_43;
                                value_111 = 0;
                                invoke_flash_method(row_alpha_14, *(int64 *)&vector_27.m128d_f64[0], "clear", 0, 0);
                                draw_arc_segment(row_alpha_14, value_110, 0, 36, 3428.0, 1852.0, 0.45, 0.0, 360.0, 0.0, 200.0);
                                draw_arc_segment(row_alpha_14, value_110, 0xFFFFFFu, 30, 3428.0, 1852.0, 0.3, 135.0, 405.0, 194.0, 200.0);
                                draw_arc_segment(row_alpha_14, value_110, 0xE0203Au, 8, 3428.0, 1852.0, 0.9, 356.4, 405.0, 176.0, 192.0);
                                for (i3 = 0; i3 != 17; ++i3) {
                                    value_112 = 26;
                                    if ((i3 & 1) == 0)
                                        value_112 = 40;
                                    draw_arc_segment(
                                        row_alpha_15, *(int64 *)&vector_27.m128d_f64[0], 0xFFFFFFu, 1, 3428.0, 1852.0,
                                        hud_data_240dc0[(i3 & 1) == 0], (double)value_111 * 0.0625 + 135.0 - data_242120[(i3 & 1) == 0],
                                        data_242120[(i3 & 1) == 0] + (double)value_111 * 0.0625 + 135.0, 200.0 - (double)value_112, 192.0);
                                    value_111 += 270;
                                }
                                value_113 = LOW32(amount_57);
                                row_alpha_2 = row_alpha_15;
                                if (LOW_INT32(amount_57) >= 0) {
                                    draw_arc_segment(row_alpha_15, *(int64 *)&vector_27.m128d_f64[0], 0xFFFFFFu, 10, 3428.0, 1852.0, 0.18,
                                                     120.0, 60.0, 170.0, 184.0);
                                    if (value_113) {
                                        sample_theme_gradient_2 = sample_theme_gradient(AS(vec_f4, 0.5));
                                        draw_arc_segment(row_alpha_2, *(int64 *)&vector_27.m128d_f64[0], sample_theme_gradient_2, 10,
                                                         3428.0, 1852.0, 0.95, 120.0, (double)value_113 * -60.0 / 20.0 + 120.0, 170.0,
                                                         184.0);
                                    }
                                }
                                current_speedometer_speed_value_2 = LOW32(amount_56);
                                current_speedometer_style = LOW32(vector_25.m128d_f64[0]);
                                speedometer_shown_speed = LOW32(vector_26.m128d_f64[0]);
                            }
                        }
                        value_114 = 0;
                        wide_13 = 0u;
                        value_115 = current_speedometer_style == 2;
                        if (clock_gettime_function) {
                            clock_gettime_function(&wide_13);
                            value_116 = *((uint64 *)&wide_13 + 1) + 1000000 * wide_13;
                        } else {
                            value_116 = 0;
                        }
                        if (value_116 > speedometer_last_time_us)
                            amount_44 = (double)(value_116 - speedometer_last_time_us) * 0.000001;
                        else
                            amount_44 = 0.01666666666666667;
                        if (!speedometer_last_time_us)
                            amount_44 = 0.01666666666666667;
                        if (speedometer_gear_value < 0)
                            current_speedometer_speed_value_3 = (double)current_speedometer_speed_value_2;
                        else
                            current_speedometer_speed_value_3 = (double)speedometer_gear_value * 0.1;
                        speedometer_last_time_us = value_116;
                        amount_45 = min_double(0.25, amount_44);
                        vector_22.m128d_f64[1] = 0.0;
                        vector_22.m128d_f64[0] =
                            (current_speedometer_speed_value_3 - *(double *)&speedometer_smoothed_speed) * (amount_45 / (amount_45 + 0.1)) +
                            *(double *)&speedometer_smoothed_speed;
                        speedometer_smoothed_speed = *(int64 *)&vector_22.m128d_f64[0];
                        if (pointer_13[5].m256i_i32[4]) {
                            LOW8(value_114) = value_115;
                            amount_46 = hud_data_240e90[value_114];
                            if (vector_22.m128d_f64[0] <= amount_46) {
                                vector_23 = (Vec128)0x4070E00000000000uLL;
                                vector_24.m128d_f64[0] = 135.0;
                                vector_24.m128d_f64[1] = 135.0;
                                vector_23.m128d_f64[0] = vector_22.m128d_f64[0] / amount_46 * 270.0 + 135.0;
                                text_20 = *(uint128 *)&PUT_DOWN(v_blendvpd(vector_23, vector_24, v_cmpltsd(vector_22, (Vec128)0)));
                            } else {
                                text_20 = 0x4079500000000000LL;
                            }
                            set_flash_property(row_alpha_2, wide_15, "rotation", 5u, text_20);
                        }
                        if (current_speedometer_speed_value_2 != speedometer_shown_gear) {
                            append_string_2 = append_string(buffer_1, "<p align=\"center\"><font face=\"$font");
                            theme_settings_block = get_theme_settings_block();
                            append_number_5 = append_number(append_string_2, theme_settings_block[4]);
                            append_string_3 = append_string(append_number_5, "\" size=\"96\" color=\"#FFFFFF\">");
                            append_number_6 = append_number(append_string_3, current_speedometer_speed_value_2);
                            append_string_4 = append_string(append_number_6, "</font><font face=\"$font");
                            theme_settings_block_2 = get_theme_settings_block();
                            append_number_7 = append_number(append_string_4, theme_settings_block_2[4]);
                            append_string_5 = append_string(append_number_7, "\" size=\"36\" color=\"#BBBBBB\"> ");
                            text_21 = "km/h";
                            if (LOW32(vector_25.m128d_f64[0]) == 2)
                                text_21 = "mph";
                            text_22 = translate_text(text_21);
                            append_string_6 = append_string(append_string_5, text_22);
                            append_string(append_string_6, "</font></p>");
                            value_117 = *(uint64 *)&current_speedometer_size_percent_2;
                            set_flash_property(row_alpha_2, *(int64 *)&current_speedometer_size_percent_2, "x", 5u,
                                               COERCE__INT64(buffer_2[0] + 3228.0));
                            set_flash_property(row_alpha_2, value_117, "y", 5u, COERCE__INT64(amount_55 + 1888.0));
                            set_flash_property(row_alpha_2, value_117, "width", 5u, 0x4079000000000000LL);
                            set_flash_property(row_alpha_2, value_117, "height", 5u, 0x4060400000000000LL);
                            set_flash_property(row_alpha_2, value_117, "htmlText", 6u, buffer_1);
                            if (speedometer_shown_gear < 0) {
                                for (i4 = 0; i4 != 3; ++i4) {
                                    value_118 = *(uint64 *)&append_string_7[8 * i4];
                                    if (AT(uint32, value_118, 24))
                                        set_flash_property(row_alpha_2, value_118, "visible", 2u, 1);
                                }
                            }
                            speedometer_shown_gear = LOW32(amount_56);
                        }
                    }
                }
            }
        }
    }
}

// Checks the header and contents of the speedo data file.
int64 is_valid_speedo_font(uint32 *pointer_1, uint32 arg_1) {
    int64 result;
    uint64 value_1, value_5, value_6;
    int64 value_2, value_3;
    uint32 i;
    int value_4;
    bool value_7;
    uint8 *pointer_2;

    result = 0;
    if (arg_1 >= 0x204 && *pointer_1 == 827019347 && pointer_1[1] == arg_1) {
        value_1 = (uint32)pointer_1[2];
        if (value_1 <= 0x100) {
            value_2 = (uint32)pointer_1[3];
            if (2 * value_2 + 8 * value_1 + 516 == arg_1) {
                value_3 = 0;
            LABEL_7:
                if (value_3 == value_1) {
                    pointer_2 = (char *)pointer_1 + 43;
                    value_5 = 0;
                    do {
                        value_6 = value_5;
                        if (value_5 == 9)
                            break;
                        value_7 = *pointer_2 == 0;
                        ++value_5;
                        pointer_2 += 28;
                    } while (value_7);
                    return value_6 >= 9;
                } else {
                    for (i = pointer_1[2 * value_3 + 130];; i += 2 * value_4 + 1) {
                        result = 0;
                        if (i >= (uint32)value_2)
                            break;
                        value_4 = *((uint16 *)&pointer_1[2 * value_1 + 129] + i);
                        if ((uint16)(value_4 - 3) > 0x18Du) {
                            ++value_3;
                            if (!*((uint16 *)&pointer_1[2 * value_1 + 129] + i))
                                goto LABEL_7;
                            return result;
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Computes the speedometer's position from preset and offset settings.
int64 get_speedo_position(double *pointer_1, double *pointer_2, double amount_1, double amount_2) {
    int64 current_speedometer_position_choice, result;
    double current_speedometer_position_nudge, amount_3;

    if ((uint32)speedometer_position_choice > 4)
        current_speedometer_position_choice = 0;
    else
        current_speedometer_position_choice = speedometer_position_choice;
    if (speedometer_position_nudge >= -10) {
        if (speedometer_position_nudge <= 10)
            current_speedometer_position_nudge = (double)speedometer_position_nudge;
        else
            current_speedometer_position_nudge = 10.0;
    } else {
        current_speedometer_position_nudge = -10.0;
    }
    *pointer_1 = hud_data_2c5320[2 * current_speedometer_position_choice] - amount_1 * 0.5 -
                 (double)hud_data_2c5374[2 * current_speedometer_position_choice] * (amount_1 * 0.5 + -200.0);
    amount_3 = hud_data_2c5320[2 * current_speedometer_position_choice + 1];
    result = (uint32)hud_data_2c5374[2 * current_speedometer_position_choice + 1];
    *pointer_2 = current_speedometer_position_nudge * -40.0 + amount_3 - amount_2 * 0.5 - (double)(int)result * (amount_2 * 0.5 + -200.0);
    return result;
}

// Picks the step and maximum of the dial scale.
int64 get_gauge_scale_steps(uint32 arg_1, uint32 *pointer_1) {
    uint32 value_1, value_2;

    value_1 = (arg_1 + 999) / 0x3E8;
    if (arg_1 < 0x3A99)
        value_2 = 1;
    else
        value_2 = (value_1 + 14) / 0xF;
    *pointer_1 = value_2;
    return value_2 + value_1 - 1 - (value_2 + value_1 - 1) % value_2;
}

// Draws the speedometer dial with arcs, tick marks and labels.
char draw_dial_face(int64 row_alpha, int64 effect_shape_layer, int64 arg_1, int gauge_scale_steps, int64 arg_2, int arg_3,
                    double amount_1) {
    double amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13,
        amount_14, amount_15;
    double amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22;
    int value_1, value_2, value_4, value_5, value_6, value_7, value_11, gauge_scale_steps_2, value_12, value_14;
    int64 value_3, value_8, value_10;
    uint32 blend_gauge_color_2, blend_gauge_color_3, blend_gauge_color_4;
    bool value_9;
    uint8 value_13;

    value_10 = arg_2;
    gauge_scale_steps_2 = gauge_scale_steps;
    if (value_14)
        amount_3 = (double)AT(uint32, arg_1, 496);
    else
        amount_3 = 16731469.0;
    amount_22 = amount_3;
    value_12 = arg_3;
    value_13 = value_14 == 0;
    amount_19 = 210.0 / (double)gauge_scale_steps;
    amount_4 = 1.0;
    if (value_14)
        amount_4 = 0.0;
    compute_sin_cos_degrees(&amount_14, &amount_15, amount_4 * 210.0 + 150.0);
    call_shape_method(row_alpha, effect_shape_layer, "beginFill", 2u, amount_22, 1.0, 0.0);
    call_shape_method(row_alpha, effect_shape_layer, "drawCircle", 3u, 407.8 * amount_15, 407.8 * amount_14, 15.5);
    amount_5 = 0.0;
    amount_6 = 0.0;
    value_1 = 0;
    call_shape_method(row_alpha, effect_shape_layer, "endFill", 0, 0.0, 0.0, 0.0);
    LOW8(value_2) = 6 * value_10;
    value_3 = arg_1 + 492;
    value_11 = 6 * value_10;
    amount_18 = (double)value_12;
    amount_8 = (double)value_12 * amount_19 / 1000.0 + 150.0;
    amount_17 = amount_8 + -150.0;
    amount_21 = amount_8;
    while (value_1 < gauge_scale_steps_2) {
        amount_9 = 0.0;
        if (value_1)
            amount_9 = 1.7;
        amount_5 = 1.7;
        value_2 = value_1 + value_10;
        if (value_1 + (int)value_10 >= gauge_scale_steps_2)
            amount_5 = 0.0;
        amount_10 = (double)value_1;
        value_1 += value_10;
        amount_6 = amount_19 * amount_10 + 150.0;
        amount_2 = amount_6 + amount_9;
        amount_11 = amount_19 * (double)value_2 + 150.0;
        amount_7 = amount_11 - amount_5;
        if (value_14) {
            amount_20 = amount_11 - amount_5;
            while (amount_7 > amount_2 && amount_8 > amount_2) {
                amount_22 = amount_2;
                amount_16 = min_double(amount_2 + 2.3, amount_7);
                blend_gauge_color_2 = ((int64 (*)())blend_gauge_color)(value_3, (amount_2 + 1.0 + -150.0) / amount_17, amount_5, amount_6,
                                                                       amount_2, amount_7, amount_8);
                amount_6 = 1.0;
                amount_5 = 0.0;
                LOW8(value_2) = draw_arc_segment(row_alpha, effect_shape_layer, blend_gauge_color_2, 1, 0.0, 0.0, 1.0, amount_22,
                                                 min_double(amount_16, amount_21), 392.2, 423.3);
                amount_7 = amount_20;
                amount_8 = amount_21;
                amount_2 = amount_22 + 2.0;
            }
        } else {
            if (amount_8 > amount_2) {
                amount_20 = amount_11 - amount_5;
                amount_6 = 0.18;
                amount_5 = 0.0;
                amount_22 = amount_2;
                LOW8(value_2) = draw_arc_segment(row_alpha, effect_shape_layer, 0xFFFFFFu, value_11, 0.0, 0.0, 0.18, amount_2,
                                                 min_double(amount_7, amount_8), 392.2, 423.3);
                amount_2 = amount_22;
                amount_7 = amount_20;
                amount_8 = amount_21;
            }
            if (amount_7 > amount_8) {
                amount_2 = max_double(amount_2, amount_8);
                amount_6 = 1.0;
                amount_5 = 0.0;
                LOW8(value_2) =
                    draw_arc_segment(row_alpha, effect_shape_layer, 0xFF4D4Du, value_11, 0.0, 0.0, 1.0, amount_2, amount_7, 392.2, 423.3);
                amount_8 = amount_21;
            }
        }
    }
    value_4 = 1000 * value_10;
    value_13 ^= 1u;
    value_5 = 0;
    value_6 = 0;
    LOW32(amount_22) = 1000 * value_10;
    while (value_6 <= gauge_scale_steps_2) {
        LOW8(value_2) = value_14 != 0;
        if (value_5 < value_12 || value_14 == 0) {
            value_7 = value_12;
            if (((value_5 < value_12) & value_13) != 0) {
                amount_21 = (double)value_6;
                blend_gauge_color_4 = ((int64 (*)())blend_gauge_color)(value_3, (double)value_6 * 1000.0 / amount_18, amount_5, amount_6,
                                                                       amount_2, amount_7, amount_8);
                amount_12 = amount_21;
                value_7 = value_12;
                blend_gauge_color_3 = blend_gauge_color_4;
            } else {
                blend_gauge_color_3 = 0xFFFFFF;
                amount_12 = (double)value_6;
                if (value_5 >= value_12)
                    blend_gauge_color_3 = 16731469;
            }
            amount_13 = 1.0;
            value_8 = 0;
            value_9 = value_5 >= value_7;
            if (!value_14) {
                LOW8(value_8) = value_9;
                amount_13 = hud_data_241940[value_8];
            }
            amount_2 = 426.5;
            amount_5 = amount_12 * amount_19 + 150.0;
            amount_6 = 358.5;
            LOW8(value_2) = draw_rotated_quad(row_alpha, effect_shape_layer, blend_gauge_color_3, amount_13, amount_5, 358.5, 426.5,
                                              AS(vec_f4, (Vec128)0x400E666666666666uLL));
            value_4 = LOW32(amount_22);
        }
        value_6 += value_10;
        value_5 += value_4;
    }
    return value_2;
}

// Draws a rounded bar filled to a fraction.
int64 draw_gauge_bar(int64 row_alpha, int64 effect_shape_layer, int64 arg_1, double amount_1) {
    double amount_2;
    int64 result;

    amount_2 = amount_1 * AT(float, arg_1, 8);
    if (amount_2 >= 1.0)
        return draw_filled_round_rect(row_alpha, effect_shape_layer, AT(float, arg_1, 20), *(float *)arg_1, AT(float, arg_1, 4), amount_2,
                                      AT(float, arg_1, 12), min_double(amount_2 * 0.5, AT(float, arg_1, 16)), AT(uint32, arg_1, 24));
    return result;
}

// Draws a filled ring segment as a polygon.
int64 draw_arc_segment(int64 arg_1, int64 arg_2, uint32 arg_3, int arg_4, double amount_1, double amount_2, double amount_3,
                       double amount_4, double amount_5, double amount_6, double amount_7) {
    uint64 value_1;
    int value_2, value_4, value_9;
    double amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14, amount_15, amount_16, amount_17, amount_18, amount_19,
        amount_20, theme_opacity;
    int64 value_3, value_5, effect_shape_layer, value_7;
    char value_6;
    uint32 value_8;
    double *pointer_1;
    double *pointer_2;
    uint8 buffer_1[8];

    amount_14 = amount_7;
    amount_15 = amount_6;
    theme_opacity = amount_3;
    value_8 = arg_3;
    amount_17 = amount_2;
    amount_18 = amount_1;
    effect_shape_layer = arg_2;
    value_7 = arg_1;
    value_1 = 1;
    if (arg_4 >= 2)
        value_1 = (uint32)arg_4;
    value_2 = 36;
    if ((int)value_1 < 36)
        value_2 = value_1;
    pointer_1 = (double *)&value_6;
    amount_16 = amount_4;
    value_9 = 2 * value_2;
    amount_19 = amount_5 - amount_4;
    amount_8 = (double)value_2;
    value_3 = (uint32)(value_2 + 1);
    amount_20 = amount_8;
    value_4 = 36;
    if (value_1 < 0x24)
        value_4 = value_1;
    value_5 = 0;
    pointer_2 = (double *)&buffer_1[32 * value_4 + 24];
    while (value_3 != value_5) {
        compute_sin_cos_degrees(&amount_12, &amount_13, (double)(int)value_5++ * amount_19 / amount_20 + amount_16);
        amount_9 = amount_12 * amount_14 + amount_17;
        amount_10 = amount_15 * amount_12 + amount_17;
        amount_11 = amount_15 * amount_13 + amount_18;
        *(pointer_1 - 1) = amount_13 * amount_14 + amount_18;
        *pointer_1 = amount_9;
        *(pointer_2 - 1) = amount_11;
        *pointer_2 = amount_10;
        pointer_1 += 2;
        pointer_2 -= 2;
    }
    return fill_polygon(value_7, effect_shape_layer, theme_opacity, value_8, buffer_1, value_9 + 2);
}

// Picks a colour between gradient stops for a value.
int64 blend_gauge_color(int64 arg_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    uint32 value_1;
    Vec128 vector_2;

    value_1 = 8 * (vector_1.m128d_f64[0] > AT(float, arg_1, 8));
    vector_1.m128d_f64[0] =
        (vector_1.m128d_f64[0] - AT(float, arg_1, value_1)) / (float)(*(float *)(arg_1 + value_1 + 8) - AT(float, arg_1, value_1));
    vector_2 = (Vec128)0x3FF0000000000000uLL;
    vector_2.m128d_f64[0] = min_double(1.0, vector_1.m128d_f64[0]);
    return blend_colors(*(uint32 *)(arg_1 + value_1 + 4), *(uint32 *)(arg_1 + value_1 + 12),
                        v_andnpd(v_cmpltsd(vector_1, (Vec128)0), vector_2).m128d_f64[0]);
}

// Creates and places one scaled picture of the gauge.
int64 load_gauge_picture(int64 row_alpha, int64 arg_1, int arg_2, int64 text, double amount_1, double amount_2) {
    int64 value_1, value_2, result, text_3;
    char *text_2;
    char *text_1;

    value_1 = 48LL * arg_2;
    text_2 = (char *)&speedometer_shapes + value_1 + 2640;
    value_2 = 4;
    if (arg_2 >= 5)
        value_2 = (uint32)arg_2;
    result = create_flash_object(row_alpha, (int64)&speedometer_shapes + value_1 + 2640, "flash.display.Loader");
    if ((uint32)result) {
        text_1 = (char *)&speedometer_shapes + 48 * value_2;
        text_3 = (int64)(text_1 + 3120);
        if (*((uint32 *)text_1 + 786) || (result = create_url_request(row_alpha, text_3, text), (uint32)result)) {
            invoke_flash_method(row_alpha, arg_1, "addChild", text_2, 1u);
            invoke_flash_method(row_alpha, text_2, "load", text_3, 1u);
            set_flash_number_property(row_alpha, text_2, "x", amount_1);
            set_flash_number_property(row_alpha, text_2, "y", amount_2);
            set_flash_number_property(row_alpha, text_2, "scaleX", 3.0);
            set_flash_number_property(row_alpha, text_2, "scaleY", 3.0);
            return get_flash_member(row_alpha, text_2, "transform", (int64)&speedometer_shapes + value_1 + 2976);
        }
    }
    return result;
}

// Creates a shape layer for the gauge.
int64 create_gauge_shape(int64 row_alpha, int64 arg_1, int64 text) {
    int64 result;

    result = create_flash_object(row_alpha, text, "flash.display.Shape");
    if ((uint32)result) {
        invoke_flash_method(row_alpha, arg_1, "addChild", text, 1u);
        return get_flash_member(row_alpha, text, "graphics", text + 48);
    }
    return result;
}

// Returns the maximum and label step for an RPM style scale.
uint64 get_tachometer_scale(int arg_1) {
    uint32 value_1, value_2;

    value_1 = 1000;
    if ((uint32)(arg_1 - 1) < 0x3E7)
        value_1 = 100;
    if (arg_1 <= 0)
        value_2 = 6;
    else
        value_2 = (value_1 + arg_1 - 1) / value_1;
    return ((uint64)((value_2 + 9) / 0xA) << 32) |
           ((value_2 + 9) / 0xA + value_2 - 1 - (int)((value_2 + 9) / 0xA + value_2 - 1) % (int)((value_2 + 9) / 0xA));
}

// Moves a rolling digit column smoothly to its new value.
int64 animate_digit_drum(int64 row_alpha, int64 arg_1, int arg_2, int arg_3, int arg_4, vec_f4 vector_1_in, double amount_1,
                         vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int64 value_1, result, value_4, value_6, value_7;
    int value_2, value_3, value_5;
    Vec128 vector_3, vector_4, vector_5, vector_6, vector_7;
    float amount_2, amount_3;
    double amount_4;
    char *text_1;
    char *text;
    float buffer_1[5];

    value_1 = arg_3;
    result = arg_1;
    value_2 = 5 * arg_3;
    vector_3 = vector_1;
    value_3 = *((uint32 *)&speedometer_digit_drum_state[32] + arg_3);
    value_4 = 48LL * value_2;
    if (value_3 >= 0 && *(double *)vector_2.m128_u64 > 0.0) {
        *(uint64 *)&vector_3.m128d_f64[1] = vector_2.m128_u64[1];
        vector_3.m128d_f64[0] = (vector_1.m128d_f64[0] - *(double *)&speedometer_digit_drum_state[value_1 + 18]) *
                                    (*(double *)vector_2.m128_u64 / (*(double *)vector_2.m128_u64 + 0.04)) +
                                *(double *)&speedometer_digit_drum_state[value_1 + 18];
    }
    vector_4.m128d_f64[1] = vector_1.m128d_f64[1];
    vector_4.m128d_f64[0] = vector_1.m128d_f64[0] - vector_3.m128d_f64[0];
    vector_5.m128d_f64[1] = vector_3.m128d_f64[1];
    vector_5.m128d_f64[0] = vector_3.m128d_f64[0] - vector_1.m128d_f64[0];
    text_1 = (char *)&speedometer_shapes + value_4;
    amount_4 = amount_1;
    vector_6 = v_blendvpd(vector_3, v_blendvpd(vector_3, vector_1, v_cmpltsd(vector_4, (Vec128)0x3FB999999999999AuLL)),
                          v_cmpltsd(vector_5, (Vec128)0x3FB999999999999AuLL));
    vector_7 = vector_6;
    if (arg_4 >= 0) {
        value_5 = *((uint32 *)&speedometer_digit_drum_state[34] + value_1 + 1);
        if (!_bittest(&value_5, arg_4)) {
            amount_2 = *(float *)&hud_data_243af8[arg_4 == 14];
            *((uint32 *)&speedometer_digit_drum_state[34] + value_1 + 1) = (1 << arg_4) | value_5;
            amount_3 = ((double)arg_4 + 0.5) * 144.0;
            buffer_1[0] = amount_3;
            buffer_1[1] = 0.0;
            buffer_1[2] = amount_2;
            LOW32(buffer_1[3]) = 1;
            LOW32(buffer_1[4]) = arg_2;
            value_6 = 0;
            result = draw_centered_vector_text(row_alpha, (int64)(text_1 + 1536), result, buffer_1, &hud_data_2c53e0[3 * arg_4]);
            vector_6.m128d_f64[0] = vector_7.m128d_f64[0];
            amount_1 = amount_4;
            value_3 = *((uint32 *)&speedometer_digit_drum_state[32] + value_1);
        }
    }
    text = (char *)&speedometer_shapes + value_4 + 1440;
    if (arg_4 != value_3) {
        if ((arg_4 | value_3) < 0) {
            value_7 = row_alpha;
            result = set_flash_property(row_alpha, text, "visible", 2u, arg_4 >= 0);
            vector_6.m128d_f64[0] = vector_7.m128d_f64[0];
            amount_1 = amount_4;
            row_alpha = value_7;
            *((uint32 *)&speedometer_digit_drum_state[32] + value_1) = arg_4;
            speedometer_digit_drum_state[value_1 + 18] = *(uint64 *)&vector_6.m128d_f64[0];
            if (arg_4 < 0)
                return result;
            goto LABEL_13;
        }
    LABEL_11:
        *((uint32 *)&speedometer_digit_drum_state[32] + value_1) = arg_4;
        speedometer_digit_drum_state[value_1 + 18] = *(uint64 *)&vector_6.m128d_f64[0];
    LABEL_13:
        set_flash_number_property(row_alpha, (int64)(text_1 + 1584), "x", amount_1 * -72.0 + vector_6.m128d_f64[0]);
        return set_flash_number_property(row_alpha, text, "x", ((double)arg_4 + 0.5) * -144.0 * amount_4 + vector_7.m128d_f64[0]);
    }
    if (arg_4 >= 0 && vector_6.m128d_f64[0] != *(double *)&speedometer_digit_drum_state[value_1 + 18])
        goto LABEL_11;
    return result;
}

// Converts a percentage into 0 to 20 segments.
int64 get_lit_segment_count(int arg_1, int64 arg_2, int64 arg_3) {
    if (arg_1 <= 0)
        return 0;
    if ((uint32)arg_1 <= 0x5F)
        return (uint8)(arg_1 + 4) / 5u;
    return 20;
}

// Draws a text with vector glyphs, or with a text field if glyphs are missing.
int64 draw_speedo_label(int64 row_alpha, int64 arg_1, int64 arg_2, uint32 arg_3, int64 text) {
    int64 text_2, value_5, value_6, value_9, value_10;
    uint64 value_1, value_4, j;
    int value_2, value_3, value_7;
    uint32 i;
    bool value_8;
    char *text_3;
    char *text_4;
    uint8 buffer_1[32];

    value_10 = arg_2;
    text_2 = arg_1 + 28LL * arg_3 + 16;
    value_1 = 0;
    value_2 = 1;
    while (value_2) {
        LOW8(value_3) = AT(uint8, text, value_1);
        if (!(uint8)value_3)
            break;
        value_3 = (uint8)value_3;
        value_2 = 0;
        for (i = 0; !value_2 && i <= 1; ++i) {
            value_4 = AT(uint32, arg_1, 8);
            value_2 = 0;
            for (j = 0; !value_2 && j < value_4 && value_1 < 0x1F; ++j) {
                value_2 = 0;
                if ((value_3 | (AT(int16, text_2, 14) << 8)) == *(uint16 *)(arg_1 + 8 * j + 516)) {
                    value_2 = 1;
                    buffer_1[value_1] = value_3;
                }
            }
            value_3 = 32 * ((uint32)(value_3 - 97) >= 0x1A) + value_3 - 32;
        }
        ++value_1;
    }
    value_5 = value_10;
    value_6 = (uint32)value_1;
    if (value_2)
        text = 0;
    else
        value_6 = 0;
    buffer_1[value_6] = 0;
    draw_centered_vector_text(row_alpha, value_5, arg_1, text_2, buffer_1);
    value_7 = AT(int16, text_2, 12);
    text_3 = "center";
    text_4 = "left";
    if (value_7 >= 2)
        text_3 = "right";
    if (AT(uint16, text_2, 12))
        text_4 = text_3;
    value_8 = arg_3 < 2;
    value_9 = arg_3 - 2;
    if (value_8)
        value_9 = 0;
    return draw_fitted_session_text(row_alpha, (int64)&speedometer_shapes + 48 * value_9 + 3504, text_4, 0xEu, text,
                                    (int)*(float *)text_2 - 105 * value_7);
}

// ============================================================================
//  Speed Shapes
// ============================================================================

// Draws a filled rectangle rotated by an angle.
int64 draw_rotated_quad(int64 arg_1, int64 effect_shape_layer, uint32 arg_2, double amount_1, double amount_2, double amount_3,
                        double amount_4, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    double amount_5, amount_6, amount_7, amount_8, theme_opacity, amount_9, amount_10;
    Vec128 vector_2;
    double buffer_1[8];

    theme_opacity = amount_1;
    vector_2 = vector_1;
    amount_9 = amount_4;
    amount_10 = amount_3;
    compute_sin_cos_degrees(&amount_7, &amount_8, amount_2);
    amount_5 = amount_7 * AS_DOUBLE(vector_2.m128_u64[0] ^ 0x8000000000000000LL);
    amount_6 = amount_8 * AS_DOUBLE(vector_2.m128_u64[0] ^ 0x8000000000000000LL);
    buffer_1[0] = amount_8 * amount_10 + amount_5;
    buffer_1[1] = amount_7 * amount_10 + *(double *)vector_2.m128_u64 * amount_8;
    buffer_1[2] = amount_8 * amount_9 + amount_5;
    buffer_1[3] = amount_7 * amount_9 + *(double *)vector_2.m128_u64 * amount_8;
    buffer_1[4] = amount_8 * amount_9 + *(double *)vector_2.m128_u64 * amount_7;
    buffer_1[5] = amount_7 * amount_9 + amount_6;
    buffer_1[6] = amount_10 * amount_8 + *(double *)vector_2.m128_u64 * amount_7;
    buffer_1[7] = amount_7 * amount_10 + amount_6;
    return fill_polygon(arg_1, effect_shape_layer, theme_opacity, arg_2, buffer_1, 4u);
}

// Draws an eight point beveled shape.
int64 draw_beveled_plate(int64 arg_1, int64 effect_shape_layer, int64 arg_2, double theme_opacity, vec_f4 vector_1_in,
                         double gauge_scale_steps) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 value_1, value_2;
    Vec256 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_11, vector_12, vector_13;
    double amount_1, amount_2, amount_3;
    Vec128 vector_10, vector_14;

    *(double *)&value_1 = vector_1.m128d_f64[0] + 6.0;
    *(uint128 *)vector_2.m256d_f64 = (*(int128 *)0x241C80LL);
    *(uint128 *)&vector_2.m256d_f64[2] = (*(int128 *)0x241C80LL);
    amount_3 = vector_1.m128d_f64[0] + 1.8;
    amount_1 = vector_1.m128d_f64[0] + gauge_scale_steps;
    amount_2 = vector_1.m128d_f64[0] + 6.0 + gauge_scale_steps;
    vector_1.m128d_f64[0] = vector_1.m128d_f64[0] + 0.36;
    vector_3.m256d_f64[0] = amount_1;
    vector_3.m256d_f64[1] = amount_1;
    vector_3.m256d_f64[2] = amount_1;
    vector_3.m256d_f64[3] = amount_1;
    vector_4 = v256_blendpd(vector_3, (Vec256)(*(Vec256 *)0x244C60LL), 7);
    vector_5.m256d_f64[0] = amount_2;
    vector_5.m256d_f64[1] = amount_2;
    vector_5.m256d_f64[2] = amount_2;
    vector_5.m256d_f64[3] = amount_2;
    *(Vec128 *)vector_3.m256d_f64 = v_unpcklpd((Vec128)(*(int128 *)0x241C80LL), *(Vec128 *)vector_3.m256d_f64);
    vector_3.m256d_f64[2] = 0.0;
    vector_3.m256d_f64[3] = 0.0;
    vector_6 = v256_addpd(vector_4, v256_blendpd(vector_2, vector_3, 3));
    *(uint128 *)vector_4.m256d_f64 = (*(int128 *)0x242660LL);
    *(uint128 *)&vector_4.m256d_f64[2] = (*(int128 *)0x242660LL);
    vector_11 = vector_6;
    vector_7 = v256_blendpd(vector_5, (Vec256)(*(Vec256 *)0x245180LL), 7);
    *(Vec128 *)vector_5.m256d_f64 = v_unpcklpd((Vec128)(*(int128 *)0x242660LL), *(Vec128 *)vector_5.m256d_f64);
    vector_5.m256d_f64[2] = 0.0;
    vector_5.m256d_f64[3] = 0.0;
    vector_8 = v256_addpd(vector_7, v256_blendpd(vector_4, vector_5, 3));
    *(uint128 *)vector_7.m256d_f64 = (*(int128 *)0x241F80LL);
    *(uint128 *)&vector_7.m256d_f64[2] = (*(int128 *)0x241F80LL);
    vector_12 = vector_8;
    *(uint64 *)&vector_8.m256d_f64[0] = value_1;
    *(uint64 *)&vector_8.m256d_f64[1] = value_1;
    *(uint64 *)&vector_8.m256d_f64[2] = value_1;
    *(uint64 *)&vector_8.m256d_f64[3] = value_1;
    vector_9 = v256_blendpd(vector_8, (Vec256)(*(Vec256 *)0x244D40LL), 7);
    *(Vec128 *)vector_8.m256d_f64 = v_unpcklpd((Vec128)(*(int128 *)0x241F80LL), *(Vec128 *)vector_8.m256d_f64);
    vector_8.m256d_f64[2] = 0.0;
    vector_8.m256d_f64[3] = 0.0;
    vector_10.m128d_f64[0] = 259.8;
    vector_10.m128d_f64[1] = 259.8;
    vector_13 = v256_addpd(vector_9, v256_blendpd(vector_7, vector_8, 3));
    vector_14 = v_unpcklpd(vector_10, vector_1);
    value_2 = 0x4071E33333333333LL;
    return fill_polygon(arg_1, effect_shape_layer, theme_opacity, arg_2, &amount_3, 8u);
}

// Draws ten fading rounded rectangles as a glow.
int64 draw_glow_rect(int64 row_alpha, int64 effect_shape_layer, double amount_1, double amount_2, double amount_3, double amount_4,
                     double amount_5, double amount_6, int64 arg_1) {
    uint32 shifted_accent_color;
    int value_1, value_2;
    double amount_7, amount_8, amount_9, amount_10;
    int64 result;

    shifted_accent_color = arg_1;
    amount_9 = amount_1 / 10.0;
    value_1 = 1;
    amount_7 = 1.0;
    value_2 = 10;
    while (value_2-- != 0) {
        amount_10 = amount_7;
        amount_8 = amount_7 * amount_2 * (double)(value_1 + 4) / 140.0;
        result = draw_filled_round_rect(row_alpha, effect_shape_layer, amount_9, amount_3 - amount_8, amount_4 - amount_8,
                                        amount_8 * 2.0 + amount_5, amount_8 * 2.0 + amount_6, amount_8 + 3.0, shifted_accent_color);
        ++value_1;
        amount_7 = amount_10 + 1.0;
    }
    return result;
}

// Draws one vector glyph in a colour.
int64 draw_colored_glyph(int64 row_alpha, int64 effect_shape_layer, int64 arg_1, uint32 arg_2, uint32 arg_3, double amount_1,
                         double amount_2, double amount_3) {
    call_shape_method(row_alpha, effect_shape_layer, "beginFill", 2u, (double)arg_3, amount_1, 0.0);
    draw_vector_glyph(row_alpha, effect_shape_layer, arg_1, arg_2, amount_2, amount_3, 0.03125);
    return call_shape_method(row_alpha, effect_shape_layer, "endFill", 0, 0.0, 0.0, 0.0);
}

extern Vec256 ymmword_31A218;

// Probably: draws a mirrored 15 point curved line on the left or right.
int64 draw_wing_curve(int64 row_alpha, int arg_1, double amount_1, double amount_2, double amount_3, int64 arg_2) {
    Vec128 vector_1, vector_2;
    int64 value_1;
    int64 result;
    int value_2;
    double amount_4, amount_8;
    float amount_5, amount_6, amount_7;
    char *text;
    uint8 buffer_1[48];
    uint8 buffer_2[56];

    amount_4 = amount_1;
    value_1 = arg_1 != 0;
    result = set_hud_line_style(row_alpha, amount_2, amount_3, (uint32)arg_2);
    value_2 = 0;
    amount_8 = (float)(2 * value_1 - 1) * amount_1;
    amount_7 = (float)(16 * value_1 - 8);
    while (value_2 != 15) {
        vector_1.m128_f32[0] = (float)((float)((float)((float)value_2 / 14.0) * 2.0) + -1.0) * 0.71210003;
        vector_2 = vector_1;
        vector_2.m128_f32[0] = vector_1.m128_f32[0] + 6.2831855;
        compute_sine_cosine(&amount_5, &amount_6,
                            AS(vec_f4, *(double *)v_blendvps(vector_1, vector_2, v_cmpltss(vector_1, (Vec128)0)).m128_u64));
        set_flash_number(buffer_1, (float)((float)(66.0 * amount_5) + -23.0) * amount_8 + 1920.0);
        set_flash_number(buffer_2, (float)((float)(66.0 * amount_6) + amount_7) * amount_4 + 1080.0);
        text = "lineTo";
        if (!value_2)
            text = "moveTo";
        result = invoke_flash_method(row_alpha, (int64)&ymmword_31A218.m256_f32[4], text, buffer_1, 2u);
        ++value_2;
    }
    return result;
}

// ============================================================================
//  Drone Display
// ============================================================================

extern Vec256 ymmword_2D8084;

// Formats one flight value such as speed or flight mode as text.
int64 format_drone_hud_value(uint8 *text, int arg_1) {
    int64 result;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, absolute_value_drone_2, dot_product_2, amount_7;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    int hud_heading_value, value_1, value_2, value_4, value_5, value_6, value_7;
    bool value_3;
    uint8 *text_2;
    uint8 *append_number_2;
    char *text_3;
    char *text_4;
    uint8 *append_number_3;
    uint8 *append_string_2;
    uint8 *append_number_4;
    uint8 *append_string_3;
    const char *text_5;
    uint8 *append_number_5;
    uint8 *append_string_4;

    result = drone_physics_parameters;
    amount_1 = *(float *)&drone_position_xy;
    amount_2 = *(float *)&drone_home_position_xy;
    amount_3 = *((float *)&drone_position_xy + 1);
    amount_4 = *((float *)&drone_home_position_xy + 1);
    amount_5 = ymmword_2D8084.m256_f32[1] / AT(float, drone_physics_parameters, 164);
    *text = 0;
    text_2 = text;
    amount_6 = 1.0 - amount_5;
    vector_1 = (Vec128)0x3F800000u;
    vector_1.m128_f32[0] = amount_6;
    switch (arg_1) {
    case 1:
        absolute_value_drone_2 = *(float *)&drone_position_z - *(float *)&drone_home_position_z;
        goto LABEL_14;
    case 2:
        absolute_value_drone_2 = absolute_value_drone(*(float *)&drone_velocity_z);
        goto LABEL_12;
    case 3:
        absolute_value_drone_2 = sqrtf((float)((float)(amount_1 - amount_2) * (float)(amount_1 - amount_2)) +
                                       (float)((float)(amount_3 - amount_4) * (float)(amount_3 - amount_4)));
    LABEL_14:
        text_4 = "m";
        return format_hud_number(text, text_4, absolute_value_drone_2);
    case 4:
        absolute_value_drone_2 = sqrtf((float)(*(float *)&drone_velocity_xy * *(float *)&drone_velocity_xy) +
                                       (float)(*((float *)&drone_velocity_xy + 1) * *((float *)&drone_velocity_xy + 1)));
    LABEL_12:
        text_4 = "m/s";
        return format_hud_number(text, text_4, absolute_value_drone_2);
    case 5:
        dot_product_2 = dot_product_18378e((float *)&drone_velocity_xy, (float *)&drone_velocity_xy);
        append_number_2 = append_number(text, (int)(float)(sqrtf(dot_product_2) * 3.5999999));
        text_3 = " KM/H";
        goto LABEL_41;
    case 6:
        vector_2 = (Vec128)0x42C80000u;
        vector_2.m128_f32[0] = (float)(minf(1.0, amount_6) * 100.0) + 0.5;
        vector_3.m128_i32[0] = 1056964608;
        vector_3.m128_i32[1] = 1056964608;
        vector_3.m128_i32[2] = 1056964608;
        vector_3.m128_i32[3] = 1056964608;
        value_1 = (int)v_blendvps(vector_2, vector_3, v_cmpltss(vector_1, (Vec128)0)).m128_f32[0];
        return (int64)append_number(text, value_1);
    case 7:
        if (ymmword_2D8084.m256_f32[1] <= 5.0 || ymmword_2D8084.m256_f32[2] <= 5.0) {
            amount_7 = amount_6 * 930.0;
        } else {
            vector_6 = (Vec128)AT(uint32, drone_physics_parameters, 164);
            vector_6.m128_f32[0] = (float)(vector_6.m128_f32[0] - ymmword_2D8084.m256_f32[1]) /
                                   (float)(ymmword_2D8084.m256_f32[1] / ymmword_2D8084.m256_f32[2]);
            vector_7 = (Vec128)0x4560F000u;
            vector_7.m128_i32[0] = minf(3599.0, vector_6.m128_f32[0]);
            LOW32(amount_7) = v_andnps(v_cmpltss(vector_6, (Vec128)0), vector_7).m128_u32[0];
        }
        value_4 = (int)amount_7;
        if ((int)amount_7 <= 599)
            text_2 = append_string(text, "0");
        value_5 = value_4 / 60;
        value_6 = value_4 % 60;
        append_number_5 = append_number(text_2, value_5);
        append_string_4 = append_string(append_number_5, "'");
        if (value_6 <= 9)
            append_string_4 = append_string(append_string_4, "0");
        append_number_2 = append_number(append_string_4, value_6);
        text_3 = "\"";
        goto LABEL_41;
    case 8:
        append_number_2 = format_fixed_point(text, (int)(float)((float)(ymmword_2D8084.m256_f32[0] * 10.0) + 0.5), 1);
        goto LABEL_32;
    case 9:
        append_number_2 = format_fixed_point(
            text, (int)(float)((float)((float)(ymmword_2D8084.m256_f32[0] / AT(float, drone_physics_parameters, 160)) * 100.0) + 0.5), 2);
    LABEL_32:
        text_3 = "V";
        goto LABEL_41;
    case 12:
        value_7 = 50;
        goto LABEL_28;
    case 13:
        value_7 = 20;
    LABEL_28:
        value_1 = value_7;
        return (int64)append_number(text, value_1);
    case 14:
        vector_4 = (Vec128)LOW32(ymmword_2D8084.m256_f32[2]);
        vector_5 = (Vec128)0x41C80000u;
        vector_4.m128_f32[0] = ymmword_2D8084.m256_f32[2] / 90.0;
        vector_5.m128_i32[0] = minf(25.0, ymmword_2D8084.m256_f32[2] / 90.0);
        append_number_2 = append_number(text, 100 - (int)v_andnps(v_cmpltss(vector_4, (Vec128)0), vector_5).m128_f32[0]);
        text_3 = "%";
        goto LABEL_41;
    case 16:
        if (is_drone_hud_alternate <= 1) {
            value_3 = is_drone_hud_alternate == 0;
            text_5 = "ACRO";
            text_3 = "ANGL";
        LABEL_43:
            if (value_3)
                text_3 = (char *)text_5;
        } else {
            text_3 = "EASY";
        }
        break;
    case 17:
        hud_heading_value = get_hud_heading_value();
        append_number_2 = format_fixed_point(text, hud_heading_value, 0);
        text_3 = "°";
        goto LABEL_41;
    case 18:
        if (*(float *)&drone_hud_distance_value >= 10.0)
            return result;
        append_number_2 = format_fixed_point(text, (int)(float)(*(float *)&drone_hud_distance_value * 10.0), 1);
        text_3 = "m";
    LABEL_41:
        text = append_number_2;
        break;
    case 19:
        value_2 = (int)ymmword_2D8084.m256_f32[2];
        if ((int)ymmword_2D8084.m256_f32[2]) {
            if (value_2 <= 599)
                text_2 = append_string(text, "0");
            append_number_3 = append_number(text_2, value_2 / 60);
            append_string_2 = append_string(append_number_3, ":");
            append_number_4 = append_number(append_string_2, value_2 % 60 / 10);
            append_string_3 = append_string(append_number_4, data_265828);
            return (int64)append_number(append_string_3, value_2 % 10);
        }
        return result;
    case 20:
        text_3 = (char *)drone_physics_parameters;
        return (int64)append_string(text, text_3);
    case 21:
        value_3 = BYTE4(drone_status_block) == 0;
        text_5 = "DISARMED";
        text_3 = data_265828;
        goto LABEL_43;
    default:
        return result;
    }
    return (int64)append_string(text, text_3);
}

// Returns a stored whole value, or a rounded float one.
int64 get_hud_heading_value(void) {
    Vec128 vector_1, vector_2;

    if (is_drone_hud_alternate < 2)
        return (uint32)drone_mode_index;
    vector_1.m128_i32[0] = -1090519040;
    vector_1.m128_i32[1] = -1090519040;
    vector_1.m128_i32[2] = -1090519040;
    vector_1.m128_i32[3] = -1090519040;
    vector_2.m128_i32[0] = 1056964608;
    vector_2.m128_i32[1] = 1056964608;
    vector_2.m128_i32[2] = 1056964608;
    vector_2.m128_i32[3] = 1056964608;
    return (uint32)(int)(float)(*(float *)&drone_heading_degrees +
                                v_blendvps(vector_2, vector_1, v_cmpltss((Vec128)(uint32)drone_heading_degrees, (Vec128)0)).m128_f32[0]);
}

// Probably: draws two shaped markers and a rotated text element.
int64 draw_attitude_tape(int64 row_alpha, uint32 arg_1, int arg_2, int arg_3, float amount_1, float amount_2, float amount_3,
                         float amount_4, float amount_5) {
    float amount_6, amount_7, amount_8, atan2_approx_2;
    int value_1, value_3;
    int64 value_2, text;
    int128 wide_1, wide_2;
    Vec256 vector_1, vector_2, vector_3;
    uint32 value_4;

    *(float *)&wide_1 = amount_1 + amount_3;
    amount_6 = amount_2 + amount_4;
    amount_7 = amount_2 - amount_5;
    value_1 = 0;
    text = *(uint64 *)&arg_2;
    *((float *)&wide_1 + 1) = (float)(amount_2 + amount_4) - amount_5;
    *(float *)&value_2 = amount_1 + (float)(amount_4 * 0.22);
    *((float *)&value_2 + 1) = amount_2;
    *((float *)&wide_1 + 2) = amount_1;
    *(uint64 *)&wide_2 = value_2;
    *((float *)&wide_1 + 3) = amount_6;
    *((float *)&wide_2 + 3) = amount_7;
    while (value_1 != 2) {
        value_3 = 0;
        if (!value_1)
            value_3 = 7;
        *((float *)&wide_2 + 2) = *(float *)&wide_1 + (float)(amount_4 * 0.22);
        *(uint128 *)vector_1.m256_f32 = wide_2;
        *(uint128 *)&vector_1.m256_f32[4] = wide_1;
        value_4 = arg_1;
        if (!value_1)
            value_4 = 919570;
        vector_2.m256_f32[0] = (float)value_3;
        vector_2.m256_f32[1] = (float)value_3;
        vector_2.m256_f32[2] = (float)value_3;
        vector_2.m256_f32[3] = (float)value_3;
        vector_2.m256_f32[4] = (float)value_3;
        vector_2.m256_f32[5] = (float)value_3;
        vector_2.m256_f32[6] = (float)value_3;
        vector_2.m256_f32[7] = (float)value_3;
        vector_3 = v256_blendps(v256_subps(vector_1, vector_2), v256_addps(vector_1, vector_2), 180);
        fill_hud_polygon(row_alpha, value_4, &vector_3, 4u, 1.0);
        ++value_1;
    }
    amount_8 = amount_5;
    atan2_approx_2 = 0.0;
    if (amount_5 > 0.0) {
        atan2_approx_2 = AS(double, ((Vec128 (*)())atan2_approx)(amount_5)) * -57.29578;
        amount_8 = amount_5;
    }
    hud_attitude_value = LOW32(atan2_approx_2);
    return draw_hud_text_element(row_alpha, text, 1, (uint32)((int)amount_3 - 16), (uint32)arg_3, 16,
                                 (float)((float)(amount_4 * 0.1) + (float)((float)(amount_3 * 0.5) + amount_1)),
                                 (float)((float)((float)(amount_4 - amount_8) * 0.5) + amount_2));
}

// ============================================================================
//  Status Bars
// ============================================================================

// Returns a colour according to where a value lies against two limits.
int64 pick_value_status_color(int arg_1, int arg_2, int arg_3, int arg_4) {
    bool value_1;
    char value_2;
    uint32 value_3;
    int64 result;

    value_1 = arg_4 == 0;
    value_2 = (arg_4 == 0) ^ (arg_1 < arg_3);
    value_3 = 6086778;
    if (value_1 != arg_1 < arg_2)
        value_3 = 16762940;
    result = 16730955;
    if (!value_2)
        return value_3;
    return result;
}

// Removes the lnHunger child from its parent if present.
int64 remove_hunger_sprite(int64 row_alpha, int64 arg_1) {
    Vec256 vector_1;
    int64 value_1;
    const char *text;

    vector_1 = block_2450c0;
    value_1 = 0;
    text = "lnHunger";
    clear_flash_value(&hunger_sprite_value);
    if ((uint8)game_21516D0(row_alpha, AT(uint64, arg_1, 32), &hunger_sprite_value, "getChildByName", &vector_1, 1) &&
        (hud_int_319ca0 & 0x3F) == 0xA)
        invoke_flash_method(row_alpha, arg_1, "removeChild", &hunger_sprite_value, 1u);
    return release_flash_value(&hunger_sprite_value);
}

// Draws one labelled status bar with its fill.
int64 draw_status_bar_row(int64 arg_1, uint32 arg_2, double amount_1, float amount_2) {
    int64 value_1, value_2, value_3, row_alpha, value_6, result, value_7, value_8, value_9, value_10, value_11;
    double amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14,
        amount_15, amount_16;
    double amount_17, amount_18, amount_19, amount_20, row_alpha_2, amount_22, amount_23, amount_24, amount_25;
    bool value_4;
    int value_5;
    float amount_21;
    double buffer_1[3];
    int64 *pointer_1;
    int *pointer_2;

    amount_21 = amount_2;
    value_1 = arg_2;
    value_2 = arg_2;
    value_3 = 12LL * arg_2;
    LOW32(amount_24) = hud_int_2cc900;
    amount_18 = (double)hud_int_2cc900;
    amount_19 = (double)hud_int_2cc8f4;
    amount_23 = (double)int_2cc8f8;
    row_alpha_2 = (double)status_bar_fill_width * 0.5;
    value_7 = 0;
    amount_11 = amount_1;
    amount_25 = amount_1 + row_alpha_2;
    amount_12 = (double)status_bar_fill_width * 0.015625;
    amount_13 = amount_12;
    value_8 = 0x3FF0000000000000LL;
    amount_14 = ((double)status_bar_fill_width - (double)hud_int_2cc904) * 0.5;
    amount_22 = (double)hud_int_2cc8fc;
    amount_15 = amount_1 + amount_14;
    amount_16 = (double)hud_int_2cc904 * 0.015625;
    amount_17 = amount_16;
    value_9 = 0x3FF0000000000000LL;
    amount_20 = (double)hud_int_2cc8fc * 0.5;
    value_11 = arg_1;
    pointer_2 = (int *)&status_bar_row_values[value_1 + 163];
    pointer_1 = &status_bar_row_values[value_1 + 165];
    update_tinted_picture(arg_1, &data_319ec8, (int64)&status_bar_row_values[value_3 + 91], (int64)&status_bar_row_values[value_3 + 115],
                          (int64)&status_bar_row_values[value_3 + 139], pointer_2);
    value_10 = value_2;
    if ((uint32)value_2) {
        amount_3 = (double)hud_int_2cc90c / 34.0;
        buffer_1[0] = row_alpha_2;
        buffer_1[1] = amount_3 * -17.0 + amount_25 - amount_3;
        buffer_1[2] = amount_3 * 9.6 + row_alpha_2;
        amount_8 = amount_3 * 2.0 + amount_25 - amount_3;
        amount_9 = amount_3 * -9.6 + row_alpha_2;
        amount_10 = amount_8;
        row_alpha = value_11;
        draw_filled_circle(value_11, &data_319e98, 1.0, row_alpha_2, amount_3 * 6.0 + amount_25 - amount_3, amount_3 * 11.0,
                           (uint32)hud_int_2cc928);
        fill_polygon(row_alpha, &data_319e98, 1.0, (uint32)hud_int_2cc928, buffer_1, 3u);
    } else {
        row_alpha = value_11;
        update_tinted_picture(value_11, &data_319ec8, (int64)&status_bar_row_values[value_3 + 97],
                              (int64)&status_bar_row_values[value_3 + 121], (int64)&status_bar_row_values[value_3 + 145], pointer_2 + 1);
    }
    amount_4 = amount_22;
    value_4 = LOW_INT32(amount_24) <= 0;
    value_5 = value_10;
    amount_5 = amount_18 * -2.0 + amount_23;
    amount_6 = amount_18 + amount_19;
    amount_7 = amount_25 - amount_20;
    amount_25 = amount_18 + amount_19;
    amount_24 = amount_7;
    amount_23 = amount_5;
    if (!value_4) {
        draw_filled_rect(row_alpha, &status_bar_shape, hud_int_2cc920, 1.0, amount_6 - amount_18, amount_7 - amount_18,
                         amount_18 * 2.0 + amount_5, amount_18 * 2.0 + amount_22);
        amount_7 = amount_24;
        amount_6 = amount_25;
        amount_5 = amount_23;
        amount_4 = amount_22;
    }
    value_6 = (uint32)(2 * value_5);
    result = draw_filled_rect(row_alpha, &status_bar_shape, hud_data_2cc910[value_6 + 1], 1.0, amount_6, amount_7, amount_5, amount_4);
    if (amount_21 > 0.0)
        return draw_filled_rect(row_alpha, &status_bar_shape, hud_data_2cc910[value_6], 1.0, amount_25, amount_24, amount_21 * amount_23,
                                amount_22);
    return result;
}

// Draws a background bar and, if above zero, its filled part.
int64 draw_hud_meter(int64 row_alpha, uint32 shifted_accent_color, int arg_1, int64 arg_2, double amount_1, double amount_2,
                     double amount_3, double amount_4) {
    int value_1;
    int64 result;

    value_1 = arg_2;
    result = draw_filled_round_rect(row_alpha, &data_31a630, 1.0, amount_1, amount_2, amount_3, amount_4, amount_4 * 0.5, 3359578);
    if (arg_1 > 0)
        return draw_filled_round_rect(row_alpha, &data_31a630, 1.0, amount_1, amount_2,
                                      max_double(amount_4, (double)arg_1 * amount_3 / (double)value_1), amount_4, amount_4 * 0.5,
                                      shifted_accent_color);
    return result;
}

// ============================================================================
//  Basic Shapes
// ============================================================================

// Draws one glyph of the vector font as polygons.
uint64 draw_vector_glyph(int64 row_alpha, int64 effect_shape_layer, int64 arg_1, int arg_2, double amount_1, double amount_2,
                         double amount_3) {
    uint64 result, i;
    int j;
    int64 value_1;
    uint16 *pointer_1;
    const char *text;

    result = AT(uint32, arg_1, 8);
    pointer_1 = 0;
    for (i = 0; i < result && !pointer_1; ++i) {
        if (arg_2 == *(uint16 *)(arg_1 + 8 * i + 516))
            pointer_1 = (uint16 *)(arg_1 + 8 * result + 516 + 2LL * *(uint32 *)(arg_1 + 8 * i + 520));
        else
            pointer_1 = 0;
    }
    while (pointer_1) {
        result = (uint16)*pointer_1;
        if (!(uint16)result)
            break;
        for (j = 0; j <= (int16)result; ++j) {
            value_1 = (uint32)(2 * (j % (int16)result));
            text = "lineTo";
            if (!j)
                text = "moveTo";
            call_shape_method(row_alpha, effect_shape_layer, text, 2u, amount_3 * (double)(int16)pointer_1[value_1 + 1] + amount_1,
                              amount_3 * (double)(int16)pointer_1[value_1 + 2] + amount_2, 0.0);
            LOW16(result) = *pointer_1;
        }
        result = 2 * (int16)result;
        pointer_1 += result + 1;
    }
    return result;
}

// Probably: fills a layout record of rectangles for one of three shapes.
int64 init_shape_bounds(int64 text, int arg_1, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int64 result;
    Vec128 vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12;
    int32 value_1;
    float amount_1, amount_2, amount_3, amount_4;

    result = text;
    *(Vec128 *)text = v_movlhps(vector_1, vector_2);
    AT(uint128, text, 16) = hud_block_241890;
    AT(uint64, text, 32) = 0x13F800000LL;
    if (arg_1 == 1) {
        vector_3.m128_i32[0] = 1139802112;
        vector_3.m128_i32[1] = 1139802112;
        vector_3.m128_i32[2] = 1139802112;
        vector_3.m128_i32[3] = 1139802112;
        vector_4.m128_i32[0] = 1141964800;
        vector_4.m128_i32[1] = 1141964800;
        vector_4.m128_i32[2] = 1141964800;
        vector_4.m128_i32[3] = 1141964800;
        AT(uint32, text, 36) = 2;
        vector_5.m128_i32[0] = vector_1.m128_i32[1];
        *(uint64 *)((char *)vector_5.m128_u64 + 4) = JOIN64(vector_1.m128_u32[3], vector_1.m128_u32[1]);
        vector_5.m128_i32[3] = vector_1.m128_i32[3];
        value_1 = v_blendvps(vector_4, vector_3, v_cmpeqss(vector_5, (Vec128)0x43A80000u)).m128_u32[0];
        amount_1 = vector_1.m128_f32[1] * (float)(624.0 / (float)(vector_1.m128_f32[1] + 160.0));
        vector_3.m128_f32[0] = amount_1 * 0.5;
        amount_2 = amount_1 / (float)(994.0 / (float)(vector_1.m128_f32[0] + 160.0));
        vector_6.m128_i32[0] = 1056964608;
        vector_6.m128_i32[1] = 1056964608;
        vector_6.m128_i32[2] = 1056964608;
        vector_6.m128_i32[3] = 1056964608;
        AT(uint32, text, 16) = vector_3.m128_i32[0];
        AT(uint32, text, 4) = vector_1.m128_i32[1];
        vector_3.m128_i32[0] = value_1;
        vector_3.m128_i32[1] = value_1;
        vector_3.m128_i32[2] = value_1;
        vector_3.m128_i32[3] = value_1;
        *(float *)text = amount_2;
        amount_3 = amount_2;
        vector_7 = vector_1;
        vector_7.m128_f32[0] = amount_3;
        vector_8 = v_subps(vector_1, vector_7);
        vector_9 = v_divps(vector_3, vector_7);
        vector_10 = v_addps(v_mulps(vector_8, vector_6), vector_2);
        vector_11 = vector_10;
        AT(uint64, text, 8) = vector_10.m128_u64[0];
        vector_11.m128_f32[0] = (float)(vector_10.m128_f32[0] + 80.0) - vector_2.m128_f32[0];
        vector_2.m128_i32[0] = 1117782016;
        vector_2.m128_i32[2] = 1117782016;
        vector_2.m128_i32[3] = 1117782016;
        amount_4 = vector_5.m128_f32[0] + (float)((float)(vector_10.m128_f32[1] + 80.0) - vector_2.m128_f32[1]);
        vector_12 = vector_11;
        vector_12.m128_f32[1] = amount_4;
        vector_2.m128_f32[1] = vector_5.m128_f32[0] + 80.0;
        AT(Vec128, text, 20) = v_movlhps(v_fnmadd231ps(vector_2, vector_9, vector_12), vector_9);
    } else if (arg_1 == 2) {
        AT(uint32, text, 16) = 1074266112;
    }
    return result;
}

// Draws one glyph from the HUD shape data as filled polygons.
int64 draw_hud_vector_glyph(int64 row_alpha, int arg_1, uint32 arg_2, double amount_1, double amount_2, double amount_3, double amount_4) {
    int64 value_1, value_2, value_3, value_4, value_5, result, value_11, value_12, value_13, value_15, value_16, value_17, value_18,
        row_alpha_2;
    double amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14, amount_15;
    uint64 value_6;
    int value_7, value_8, value_14;
    uint32 value_9, value_10;
    char *text;
    uint8 buffer_1[48];
    uint8 buffer_2[56];

    row_alpha_2 = row_alpha;
    amount_10 = amount_1;
    value_1 = 0;
    amount_9 = amount_2;
    amount_11 = amount_4;
    value_17 = arg_1;
    value_2 = fpv_drone_data + AT(uint32, fpv_drone_data, 48);
    value_3 = fpv_drone_data + AT(uint32, fpv_drone_data, 56);
    value_4 = *(uint16 *)(value_2 + 8LL * arg_1);
    value_16 = value_2;
    value_5 = value_3 + 4 * value_4;
    result = arg_2;
    value_15 = fpv_drone_data + AT(uint32, fpv_drone_data, 64);
    amount_14 = amount_3 / (double)*(uint16 *)(value_2 + 8 * value_17 + 4);
    amount_13 = amount_4 * 0.22;
    amount_12 = (double)arg_2;
    while (value_1 != 9) {
        amount_5 = amount_12;
        amount_6 = amount_11;
        if (value_1 != 8) {
            amount_6 = amount_13;
            amount_5 = 0.0;
        }
        amount_15 = amount_6;
        set_flash_number(buffer_1, amount_5);
        set_flash_number(buffer_2, amount_15);
        invoke_flash_method(row_alpha_2, &hud_vector_shape, "beginFill", buffer_1, 2u);
        *(double *)&value_6 = 0.0;
        value_18 = value_1;
        while (value_6 < *(uint16 *)(value_16 + 8 * value_17 + 2)) {
            amount_15 = *(double *)&value_6;
            value_7 = hud_data_2c54c0[2 * value_1];
            value_8 = hud_data_2c54c0[2 * value_1 + 1];
            value_9 = 0;
            amount_7 = (double)value_7;
            amount_8 = (double)value_8;
            while (1) {
                value_10 = *(uint16 *)(value_5 + 4 * value_6 + 2);
                if (value_9 > value_10)
                    break;
                value_11 = *(uint16 *)(value_5 + 4 * value_6);
                value_12 = value_5;
                value_13 = value_15 + 4LL * (uint16)((uint16)value_9 % (uint16)value_10);
                set_flash_number(buffer_1, amount_14 * (double)*(int16 *)(value_13 + 4 * value_11) + amount_10 + amount_7);
                value_14 = *(int16 *)(value_13 + 4 * value_11 + 2);
                value_5 = value_12;
                set_flash_number(buffer_2, amount_14 * (double)value_14 + amount_9 + amount_8);
                text = "lineTo";
                if (!value_9)
                    text = "moveTo";
                invoke_flash_method(row_alpha_2, &hud_vector_shape, text, buffer_1, 2u);
                *(double *)&value_6 = amount_15;
                ++value_9;
            }
            value_1 = value_18;
            ++value_6;
        }
        result = invoke_flash_method(row_alpha_2, &hud_vector_shape, "endFill", 0, 0);
        ++value_1;
    }
    return result;
}

// Draws a circle given its centre and radius.
int64 draw_hud_dot(double row_alpha, double amount_1, double amount_2, double amount_3, int64 row_alpha_2, int64 effect_shape_layer,
                   int64 shifted_accent_color) {
    return draw_filled_round_rect(row_alpha_2, effect_shape_layer, row_alpha, amount_1 - amount_3, amount_2 - amount_3, amount_3 + amount_3,
                                  amount_3 + amount_3, amount_3, shifted_accent_color);
}

// Draws a rectangle's four edges as thin filled bars.
int64 draw_rect_outline(int64 row_alpha, uint32 shifted_accent_color, double amount_1, double amount_2, double amount_3, double amount_4,
                        double amount_5, double amount_6) {
    double amount_7;

    draw_filled_rect(row_alpha, &hud_vector_shape, shifted_accent_color, amount_1, amount_2, amount_3, amount_4, amount_6);
    draw_filled_rect(row_alpha, &hud_vector_shape, shifted_accent_color, amount_1, amount_2, amount_3 + amount_5 - amount_6, amount_4,
                     amount_6);
    amount_7 = amount_6 * -2.0 + amount_5;
    draw_filled_rect(row_alpha, &hud_vector_shape, shifted_accent_color, amount_1, amount_2, amount_6 + amount_3, amount_6, amount_7);
    return draw_filled_rect(row_alpha, &hud_vector_shape, shifted_accent_color, amount_1, amount_4 + amount_2 - amount_6,
                            amount_6 + amount_3, amount_6, amount_7);
}

// Fills a polygon from a list of float points.
int64 fill_hud_polygon(int64 row_alpha, int arg_1, int64 text, uint32 arg_2, double amount_1) {
    int64 value_1, value_5, value_6, row_alpha_2;
    int value_2, value_3, value_4, value_7;
    char *text_2;
    uint8 buffer_1[48];
    uint8 buffer_2[48];

    row_alpha_2 = *(uint64 *)&amount_1;
    value_1 = arg_2;
    set_flash_number(buffer_1, (double)arg_1);
    set_flash_number(buffer_2, *(double *)&row_alpha_2);
    row_alpha_2 = row_alpha;
    invoke_flash_method(row_alpha, &hud_polygon_shape, "beginFill", buffer_1, 2u);
    value_2 = value_1 + 1;
    value_6 = value_1;
    value_3 = 0;
    value_4 = 0;
    value_7 = value_2;
    while (value_7 != value_4) {
        value_5 = (uint32)(2 * value_3);
        set_flash_number(buffer_1, *(float *)(text + 4 * value_5));
        set_flash_number(buffer_2, *(float *)(text + 4 * value_5 + 4));
        text_2 = "lineTo";
        if (!value_4)
            text_2 = "moveTo";
        invoke_flash_method(row_alpha_2, &hud_polygon_shape, text_2, buffer_1, 2u);
        if (++value_3 == (uint32)value_6)
            value_3 = 0;
        ++value_4;
    }
    return invoke_flash_method(row_alpha_2, &hud_polygon_shape, "endFill", 0, 0);
}

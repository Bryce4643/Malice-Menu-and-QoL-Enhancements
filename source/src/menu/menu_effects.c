// ============================================================================
//  Menu Effects
//  Visual effects: menu backdrop animation, particles, beams, glows, trails
//  and game effects.
//
//  In this file:
//    Menu Backdrop                                18
//    Particles                                    15
//    Game Effects                                 23
//    Beams And Glows                              12
//    Trails And Geometry                          8
//    Sky And Resources                            12
//    Colors And Timing                            12
// ============================================================================

#include "functions.h"

// ============================================================================
//  Menu Backdrop
// ============================================================================

// Animates and draws the menu's background shapes over time through Flash graphics.
char draw_menu_backdrop_effects(int64 row_alpha, int arg_1) {
    int128 wide_1, wide_2;
    int64 value_1, value_4, value_5, effect_shape_layer_2, value_10, effect_shape_layer_4, effect_shape_layer_6, value_30, value_33,
        value_42, n, value_44, value_45, value_47;
    int64 value_52, value_53;
    uint64 value_2, value_9, k;
    int64 value_3;
    int value_6, active_theme_id, value_7, value_8, is_new_menu_style_active_2, selected_theme_id, selected_theme_id_2, i, value_12, j,
        value_13, value_17, selected_theme_id_3, value_19;
    int selected_theme_id_4, value_25, value_26, selected_theme_id_5, value_28, is_smooth_highlight_enabled_2, value_32,
        current_grid_visible_item_bits, active_theme_id_2, value_34, current_highlight_pulse_width, current_menu_effect_objects_2, value_35,
        value_36;
    int current_menu_tab_depth, current_highlight_pulse_width_2, value_38, visible_row_count, current_menu_tab_depth_2,
        current_menu_page_number, value_41, current_is_row_fade_active, selected_theme_id_6, value_46, value_48, value_49, value_50,
        value_51;
    int value_54, value_55, value_56;
    uint32 visible_row_height_count, blend_colors_2, value_11, value_14, value_15, value_16, value_18, value_20, value_21, value_27,
        elapsed_frames_time, elapsed_frames_time_2, elapsed_frames_time_3, elapsed_frames_time_4;
    uint32 visible_row_count_2, value_43;
    double row_top_position, amount_1, amount_2, amount_3, scale_to_screen_pixels_2, scale_to_screen_pixels_3, scale_to_screen_pixels_4,
        amount_4, scale_to_screen_pixels_5, sine, amount_5, amount_6, scale_to_screen_pixels_6, scale_to_screen_pixels_7;
    double amount_7, amount_8, amount_9, scale_to_screen_pixels_8, scale_to_screen_pixels_9, row_alpha_2, amount_10, amount_11,
        scale_to_screen_pixels_10, m, amount_12, scale_to_screen_pixels_11, amount_13, sine_2;
    double scale_to_screen_pixels_12, amount_14, scale_to_screen_pixels_13, amount_15, scale_to_screen_pixels_14, amount_16, width_scale,
        sine_3, scale_to_screen_pixels_15, amount_17, amount_18, amount_19, scale_to_screen_pixels_16, sine_4;
    double current_menu_scroll_smoothness, decay_value_over_time_2, current_menu_animation_speed, scale_to_screen_pixels_17,
        current_menu_animation_speed_2, amount_20, scale_to_screen_pixels_18, decay_value_over_time_3, scroll_smoothness_factor,
        decay_value_over_time_4, visible_row_count_3, current_menu_animation_speed_3, amount_21, amount_22;
    double scale_to_screen_pixels_19, amount_23, amount_24, amount_25, row_top_position_2, amount_26, amount_27, amount_28,
        scale_to_screen_pixels_20, scale_to_screen_pixels_21, width_scale_2, sine_5, scale_to_screen_pixels_22;
    Vec128 vector_1, vector_3, vector_4;
    Vec128 vector_2;
    bool is_picture_feature_enabled_2, value_39, value_40;
    char value_22, value_23, value_29, value_37, current_is_row_fade_active_2;
    uint8 value_24;
    int value_31;
    uint64 *effect_shape_layer;
    double *current_menu_effect_objects;
    uint32 *pointer_1;
    uint64 *effect_shape_layer_3;
    uint64 *effect_shape_layer_5;
    char *text_1;
    char *text_2;
    uint8 buffer_1[40];

    value_56 = arg_1;
    wide_2 = 0u;
    if (clock_gettime_function) {
        clock_gettime_function(&wide_2);
        value_1 = *((uint64 *)&wide_2 + 1) + 1000000 * wide_2;
    } else {
        value_1 = 0;
    }
    value_2 = value_1 - menu_effects_long_30ddd0;
    value_52 = value_1;
    menu_effects_long_30ddd0 = value_1;
    if (value_2 >= 0x30D41)
        value_2 = 16667;
    value_3 = menu_effects_long_30ddd8 + value_2;
    value_4 = value_3 / 16667;
    value_5 = (int)(value_3 / 16667);
    menu_effects_long_30ddd8 = value_3 - 16667 * value_5;
    value_6 = 12;
    if ((int)value_5 < 12)
        value_6 = value_4;
    value_53 = value_4;
    value_55 = value_6;
    active_theme_id = get_active_theme_id();
    LOW8(value_7) = (uint32)value_5 != 0;
    value_54 = value_7;
    if (value_56) {
        if (active_theme_id == 16) {
            if ((uint32)value_53) {
                if ((*(uint64 *)0x92000008A4)) {
                    value_8 = value_55 + menu_effects_int_30dde0;
                    menu_effects_int_30dde0 = value_8;
                    if (value_8 >= 2) {
                        menu_effects_int_30dde0 = value_8 & 1;
                        *(double *)&menu_animation_time = (double)(value_8 & 0x7FFFFFFE) / 60.0 + *(double *)&menu_animation_time;
                        visible_row_height_count = get_visible_row_height_count((uint32)menu_page_number);
                        draw_footer_button_icons(row_alpha, visible_row_height_count);
                    }
                }
            }
        }
    }
    if ((uint32)get_active_theme_id() == 17 && (uint32)value_53) {
        LOW32(scale_to_screen_pixels_21) = get_visible_row_height_count((uint32)menu_page_number);
        row_top_position = get_row_top_position(LOW_INT32(scale_to_screen_pixels_21));
        amount_25 = (double)value_55 / 60.0 + *(double *)&menu_effects_long_30ddf0;
        *(double *)&menu_effects_long_30ddf0 = amount_25;
        if (!value_56) {
            get_effect_shape_layer(row_alpha, 1u);
            LOW32(current_menu_effect_objects) = 0;
            goto LABEL_129;
        }
        amount_1 = *(double *)&screen_stage_width * 8192.0 + row_top_position;
        if (menu_effects_int_30ddf8 != menu_frame_counter || *(double *)&menu_effects_long_30de00 != amount_1) {
            menu_effects_long_30de00 = *(uint64 *)&amount_1;
            menu_effects_int_30ddf8 = menu_frame_counter;
            effect_shape_layer = get_effect_shape_layer(row_alpha, 1u);
            if (effect_shape_layer) {
                effect_shape_layer_2 = (int64)effect_shape_layer;
                is_new_menu_style_active_2 = is_new_menu_style_active();
                amount_2 = *(double *)&screen_stage_width;
                amount_3 = *(double *)&screen_stage_width;
                if (is_new_menu_style_active_2) {
                    scale_to_screen_pixels_22 = *(double *)&screen_stage_width;
                    selected_theme_id = get_selected_theme_id();
                    scale_to_screen_pixels_2 = AS(double, scale_to_screen_pixels(data_242090[selected_theme_id == 55]));
                    vector_4.m128d_f64[0] = scale_to_screen_pixels_22 - scale_to_screen_pixels_2;
                    selected_theme_id_2 = get_selected_theme_id();
                    scale_to_screen_pixels_3 = AS(double, scale_to_screen_pixels(data_240f30[selected_theme_id_2 == 55]));
                    amount_2 = scale_to_screen_pixels_22;
                    amount_3 = vector_4.m128d_f64[0] - scale_to_screen_pixels_3;
                }
                amount_27 = amount_3;
                amount_24 = amount_2 + *(double *)&screen_stage_height - amount_3;
                amount_26 = *((double *)&screen_stage_width + 1);
                row_top_position_2 = get_row_top_position(LOW_INT32(scale_to_screen_pixels_21));
                amount_22 = *(double *)&menu_stage_scale;
                scale_to_screen_pixels_19 = AS(double, scale_to_screen_pixels(60.0));
                vector_1 = (Vec128)0xC000000000000000LL;
                *(double *)&value_9 = 0.5 * amount_25 - v_cvtdq2pd((Vec128)v_cvttpd2dq((Vec128)AS_UINT64(0.5 * amount_25))).m128d_f64[0];
                vector_1.m128d_f64[0] = *(double *)&value_9 * -2.0 + 2.0;
                vector_4.m128d_f64[0] = v_blendvpd(vector_1, (Vec128)AS_UINT64(*(double *)&value_9 + *(double *)&value_9),
                                                   v_cmpltsd((Vec128)value_9, (Vec128)0x3FE0000000000000uLL))
                                                .m128d_f64[0] *
                                            0.22 +
                                        0.1;
                sine_5 = 0.5 * amount_24 + amount_27;
                scale_to_screen_pixels_22 = AS(double, scale_to_screen_pixels(17.0));
                width_scale_2 = AS(double, get_width_scale());
                scale_to_screen_pixels_22 = amount_26 - width_scale_2 * scale_to_screen_pixels_22;
                scale_to_screen_pixels_4 = AS(double, scale_to_screen_pixels(66.0)) * width_scale_2;
                draw_filled_circle(row_alpha, effect_shape_layer_2, vector_4.m128d_f64[0], sine_5, scale_to_screen_pixels_22,
                                   scale_to_screen_pixels_4, 16771488);
                value_10 = 0;
                *(uint64 *)&amount_4 = (int)(amount_25 * 2.5) & 3;
                amount_23 = amount_4;
                while (value_10 != 4) {
                    for (i = 0; i != 2; ++i) {
                        if (i || value_10 == *(uint64 *)&amount_4) {
                            blend_colors_2 = menu_effects_data_241a00[value_10];
                            if (i && value_10 != *(uint64 *)&amount_4)
                                blend_colors_2 = blend_colors(blend_colors_2, 0x101010u, 0.45);
                            LOW32(amount_28) = i;
                            value_11 = 8 * (i != 0);
                            begin_shape_fill(row_alpha, effect_shape_layer_2, blend_colors_2,
                                             *(double *)((char *)&menu_effects_data_240ca0 + value_11));
                            value_12 = 0;
                            scale_to_screen_pixels_20 = *(double *)((char *)&menu_effects_data_241920 + value_11);
                            while (1) {
                                if (value_12) {
                                    if (value_12 == 2) {
                                        invoke_flash_method(row_alpha, effect_shape_layer_2, "endFill", 0, 0);
                                        amount_4 = amount_23;
                                        i = LOW32(amount_28);
                                        break;
                                    }
                                    scale_to_screen_pixels_22 = get_row_top_position(LOW_INT32(scale_to_screen_pixels_21));
                                    width_scale_2 = scale_to_screen_pixels_22 - AS(double, scale_to_screen_pixels(4.0));
                                    vector_4.m128d_f64[0] = 1.0;
                                } else {
                                    vector_4.m128d_f64[0] = AS(double, get_width_scale());
                                    scale_to_screen_pixels_22 = *(double *)&menu_top_position;
                                    width_scale_2 =
                                        scale_to_screen_pixels_22 - AS(double, scale_to_screen_pixels(22.0)) * vector_4.m128d_f64[0];
                                }
                                for (j = value_10; (uint32)j < 0x14; j += 4) {
                                    sine_5 = amount_27 + amount_24 * ((double)j + 0.5) / 20.0;
                                    scale_to_screen_pixels_22 =
                                        compute_wave_offset(AS(vec_f4, sine_5), amount_27, amount_24, width_scale_2, vector_4.m128d_f64[0]);
                                    scale_to_screen_pixels_22 =
                                        AS(double, scale_to_screen_pixels(7.0)) * vector_4.m128d_f64[0] + scale_to_screen_pixels_22;
                                    scale_to_screen_pixels_5 = AS(double, scale_to_screen_pixels(scale_to_screen_pixels_20));
                                    add_circle_to_shape(row_alpha, effect_shape_layer_2, sine_5, scale_to_screen_pixels_22,
                                                        scale_to_screen_pixels_5 * vector_4.m128d_f64[0]);
                                }
                                ++value_12;
                            }
                        }
                    }
                    ++value_10;
                }
                value_13 = 0;
                amount_28 = amount_22 + row_top_position_2;
                scale_to_screen_pixels_21 = amount_22 + row_top_position_2 - amount_26;
                amount_23 = scale_to_screen_pixels_21 + scale_to_screen_pixels_19;
                row_top_position_2 = amount_24 + amount_27;
                while (value_13 != 12) {
                    sine = compute_sine((1.6 * amount_25 + (double)value_13 * 0.37) * 3.14159265);
                    if (sine > 0.05) {
                        scale_to_screen_pixels_22 = sine;
                        amount_5 = ((double)(value_13 & 1) * 0.2 + (double)((uint32)value_13 >> 2) + 0.5) / 3.2;
                        amount_6 = 1.0 - amount_5;
                        switch (value_13 & 3) {
                        case 0:
                            vector_4.m128d_f64[0] = amount_24 * amount_5 + amount_27;
                            scale_to_screen_pixels_6 = amount_26 - AS(double, scale_to_screen_pixels(2.0));
                            goto LABEL_50;
                        case 1:
                            vector_4.m128d_f64[0] = row_top_position_2;
                            sine_5 = scale_to_screen_pixels_21 * amount_5 + amount_26;
                            break;
                        case 2:
                            vector_4.m128d_f64[0] = amount_24 * amount_6 + amount_27;
                            scale_to_screen_pixels_6 = AS(double, scale_to_screen_pixels(2.0)) + amount_28;
                        LABEL_50:
                            sine_5 = scale_to_screen_pixels_6;
                            break;
                        case 3:
                            vector_4.m128d_f64[0] = amount_27;
                            sine_5 = scale_to_screen_pixels_21 * amount_6 + amount_26;
                            break;
                        }
                        scale_to_screen_pixels_7 = AS(double, scale_to_screen_pixels(9.0));
                        scale_to_screen_pixels_20 = scale_to_screen_pixels_22 * scale_to_screen_pixels_7;
                        draw_filled_circle(row_alpha, effect_shape_layer_2, scale_to_screen_pixels_22 * 0.3, vector_4.m128d_f64[0], sine_5,
                                           scale_to_screen_pixels_22 * scale_to_screen_pixels_7, 16771488);
                        amount_7 = scale_to_screen_pixels_20 * 2.6;
                        width_scale_2 = scale_to_screen_pixels_20 * 2.6;
                        scale_to_screen_pixels_20 = scale_to_screen_pixels_20 * 0.45;
                        draw_filled_ellipse(row_alpha, effect_shape_layer_2, scale_to_screen_pixels_22, vector_4.m128d_f64[0], sine_5,
                                            amount_7, scale_to_screen_pixels_20, 16774864);
                        draw_filled_ellipse(row_alpha, effect_shape_layer_2, scale_to_screen_pixels_22, vector_4.m128d_f64[0], sine_5,
                                            scale_to_screen_pixels_20, width_scale_2, 16774864);
                    }
                    ++value_13;
                }
                pointer_1 = (uint32 *)&menu_effects_data_241270;
                for (k = 0; k != 4; ++k) {
                    scale_to_screen_pixels_20 = AS(double, scale_to_screen_pixels(22.0));
                    value_14 = 8 * (k < 2);
                    amount_8 = *((double *)&menu_row_height + 1) * *(double *)((char *)&menu_effects_data_240db0 + value_14) +
                               *(double *)&menu_first_row_position;
                    amount_28 = *((double *)&menu_row_height + 1);
                    amount_9 = *(double *)((char *)&menu_effects_data_241460 + value_14);
                    width_scale_2 = amount_8;
                    scale_to_screen_pixels_21 = AS(double, scale_to_screen_pixels(amount_9));
                    vector_4.m128d_f64[0] = compute_sine(1.9 * amount_25 + (double)(int)k * 1.3) * 0.28;
                    scale_to_screen_pixels_22 = compute_sine(vector_4.m128d_f64[0]);
                    sine_5 = compute_sine(vector_4.m128d_f64[0] + 1.570796327);
                    vector_4.m128d_f64[0] = AS(double, scale_to_screen_pixels(*(double *)((char *)&menu_effects_data_241740 + value_14)));
                    scale_to_screen_pixels_8 = AS(double, scale_to_screen_pixels(2.0));
                    set_line_style(row_alpha, effect_shape_layer_2, scale_to_screen_pixels_8, 1.0, 14857534);
                    scale_to_screen_pixels_9 = AS(double, scale_to_screen_pixels(15.0));
                    if ((k & 1) != 0)
                        row_alpha_2 = scale_to_screen_pixels_20 + row_top_position_2;
                    else
                        row_alpha_2 = amount_27 - scale_to_screen_pixels_20;
                    amount_10 = 0.0;
                    if ((k & 1) != 0)
                        amount_10 = amount_28;
                    amount_11 = amount_10 + width_scale_2;
                    scale_to_screen_pixels_22 = scale_to_screen_pixels_21 * scale_to_screen_pixels_22 + row_alpha_2;
                    sine_5 = scale_to_screen_pixels_21 * sine_5 + amount_11;
                    if ((k & 1) != 0)
                        *(uint64 *)&scale_to_screen_pixels_9 ^= 0x8000000000000000LL;
                    scale_to_screen_pixels_21 = row_alpha_2;
                    scale_to_screen_pixels_20 = amount_11;
                    draw_line(row_alpha, effect_shape_layer_2, row_alpha_2 + scale_to_screen_pixels_9, amount_11, row_alpha_2, amount_11);
                    width_scale_2 = sine_5 - vector_4.m128d_f64[0];
                    draw_line(row_alpha, effect_shape_layer_2, scale_to_screen_pixels_21, scale_to_screen_pixels_20,
                              scale_to_screen_pixels_22, sine_5 - vector_4.m128d_f64[0]);
                    set_line_style(row_alpha, effect_shape_layer_2, 0.0, 0.0, 0);
                    draw_filled_circle(row_alpha, effect_shape_layer_2, 1.0, scale_to_screen_pixels_22, sine_5, vector_4.m128d_f64[0],
                                       *pointer_1);
                    draw_filled_circle(row_alpha, effect_shape_layer_2, 0.5, scale_to_screen_pixels_22 - vector_4.m128d_f64[0] * 0.35,
                                       sine_5 - vector_4.m128d_f64[0] * 0.35, vector_4.m128d_f64[0] * 0.28, 0xFFFFFF);
                    scale_to_screen_pixels_22 = vector_4.m128d_f64[0] * -0.3 + scale_to_screen_pixels_22;
                    sine_5 = width_scale_2 - AS(double, scale_to_screen_pixels(5.0));
                    vector_4.m128d_f64[0] = vector_4.m128d_f64[0] * 0.6;
                    scale_to_screen_pixels_10 = AS(double, scale_to_screen_pixels(6.0));
                    draw_filled_rect(row_alpha, effect_shape_layer_2, 0xE2B53Eu, 1.0, scale_to_screen_pixels_22, sine_5,
                                     vector_4.m128d_f64[0], scale_to_screen_pixels_10);
                    ++pointer_1;
                }
                for (m = 0.0; LOW32(m) != 2; *(uint64 *)&m = (uint32)(LOW32(row_top_position_2) + 1)) {
                    row_top_position_2 = m;
                    value_15 = -1640531527;
                    if (!LOW32(m))
                        value_15 = 625341585;
                    value_16 = 8 * (LOW32(m) == 0);
                    begin_shape_fill(row_alpha, effect_shape_layer_2, 0xFFFFFFu, *(double *)((char *)&data_242120 + value_16));
                    amount_12 = *(double *)((char *)&menu_effects_data_241f70 + value_16);
                    scale_to_screen_pixels_21 = *(double *)((char *)&menu_effects_data_241860 + value_16);
                    amount_28 = amount_12;
                    value_17 = 32;
                    while (value_17-- != 0) {
                        value_15 = 1103515245 * value_15 + 12345;
                        scale_to_screen_pixels_22 = (double)((value_15 >> 8) & 0x3FF) / 1023.0;
                        vector_4.m128d_f64[0] = (double)((value_15 >> 18) & 0x3FF) / 1023.0;
                        scale_to_screen_pixels_11 = AS(double, scale_to_screen_pixels(scale_to_screen_pixels_21));
                        amount_13 = amount_23 * vector_4.m128d_f64[0] +
                                    ((double)(uint8)value_15 / 400.0 + 0.7) * scale_to_screen_pixels_11 * amount_25;
                        vector_2.m128_u64[1] = *((uint64 *)&wide_1 + 1);
                        *(double *)vector_2.m128_u64 = amount_13 / amount_23;
                        vector_3 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_2));
                        vector_3.m128d_f64[0] = amount_13 - amount_23 * vector_3.m128d_f64[0];
                        vector_4 = vector_3;
                        width_scale_2 = amount_27 - AS(double, scale_to_screen_pixels(20.0));
                        sine_5 = AS(double, scale_to_screen_pixels(40.0));
                        width_scale_2 = (sine_5 + amount_24) * scale_to_screen_pixels_22 + width_scale_2;
                        scale_to_screen_pixels_20 = AS(double, scale_to_screen_pixels(9.0));
                        sine_2 = compute_sine(amount_25 * 1.3 + scale_to_screen_pixels_22 * 17.0);
                        scale_to_screen_pixels_22 = scale_to_screen_pixels_20 * sine_2 + width_scale_2;
                        vector_4.m128d_f64[0] = amount_26 - sine_5 + vector_4.m128d_f64[0];
                        scale_to_screen_pixels_12 = AS(double, scale_to_screen_pixels(amount_28));
                        add_circle_to_shape(row_alpha, effect_shape_layer_2, scale_to_screen_pixels_22, vector_4.m128d_f64[0],
                                            scale_to_screen_pixels_12);
                    }
                    invoke_flash_method(row_alpha, effect_shape_layer_2, "endFill", 0, 0);
                }
            }
        }
    }
    LOW32(current_menu_effect_objects) = 0;
    if (!value_56)
        goto LABEL_129;
    if (!(uint32)value_53)
        goto LABEL_129;
    selected_theme_id_3 = get_selected_theme_id();
    LOW8(current_menu_effect_objects) = 1;
    if (!is_theme_33_or_34(selected_theme_id_3))
        goto LABEL_129;
    value_18 = (*(uint64 *)0x92000008A4);
    value_19 = value_55;
    if (!(*(uint64 *)0x92000008A4))
        value_19 = 0;
    value_20 = menu_effects_int_30de84 + value_19;
    menu_effects_int_30de84 = value_20;
    if ((*(uint64 *)0x92000008A4)) {
        if (value_20 >= 3)
            goto LABEL_84;
    LABEL_82:
        if (*(double *)&menu_effects_long_30de88 == *(double *)&screen_stage_width &&
            *(double *)&menu_effects_long_30de90 == *((double *)&screen_stage_width + 1))
            goto LABEL_129;
        goto LABEL_84;
    }
    if (int_30de98)
        goto LABEL_82;
LABEL_84:
    menu_effects_int_30de80 += value_20;
    menu_effects_int_30de84 = 0;
    effect_shape_layer_3 = get_effect_shape_layer(row_alpha, 1u);
    if (effect_shape_layer_3) {
        amount_28 = *(double *)&screen_stage_height;
        if (*(double *)&screen_stage_height > 0.0) {
            amount_26 = *(double *)&menu_row_height;
            if (*(double *)&menu_row_height > 0.0) {
                effect_shape_layer_4 = (int64)effect_shape_layer_3;
                value_21 = value_18;
                if (value_18)
                    value_21 = menu_effects_int_30de80;
                scale_to_screen_pixels_21 = *((double *)&screen_stage_width + 1);
                amount_23 = *(double *)&screen_stage_width;
                if ((uint32)is_new_menu_style_active())
                    is_picture_feature_enabled_2 = (uint32)is_picture_feature_enabled(0) == 0;
                else
                    is_picture_feature_enabled_2 = 0;
                value_22 = *(uint128 *)&PUT_DOWN(
                    v_cmpeqsd((Vec128) * (uint64 *)&scale_to_screen_pixels_21, (Vec128)(uint64)menu_effects_long_30de90));
                value_23 = *(uint128 *)&PUT_DOWN(v_cmpeqsd((Vec128) * (uint64 *)&amount_23, (Vec128)(uint64)menu_effects_long_30de88));
                int_30de98 = value_18 == 0;
                menu_effects_long_30de88 = *(uint64 *)&amount_23;
                menu_effects_long_30de90 = *(uint64 *)&scale_to_screen_pixels_21;
                value_24 = value_23 & value_22;
                draw_rain_effect(row_alpha, effect_shape_layer_4, value_21, amount_23, scale_to_screen_pixels_21, amount_28, amount_26);
                if (is_picture_feature_enabled_2) {
                    scale_to_screen_pixels_22 = *(double *)&screen_stage_width;
                    amount_14 = 402.0;
                    if ((uint32)get_selected_theme_id() != 55)
                        amount_14 = 420.0;
                    scale_to_screen_pixels_13 = AS(double, scale_to_screen_pixels(amount_14));
                    scale_to_screen_pixels_22 = scale_to_screen_pixels_22 - scale_to_screen_pixels_13;
                    selected_theme_id_4 = get_selected_theme_id();
                    vector_4.m128d_f64[0] = AS(double, scale_to_screen_pixels(data_240f30[selected_theme_id_4 == 55]));
                    amount_15 = 402.0;
                    if ((uint32)get_selected_theme_id() != 55)
                        amount_15 = 420.0;
                    scale_to_screen_pixels_22 = scale_to_screen_pixels_22 - vector_4.m128d_f64[0];
                    vector_4.m128d_f64[0] = AS(double, scale_to_screen_pixels(amount_15));
                    if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style)
                        scale_to_screen_pixels_14 = AS(double, scale_to_screen_pixels(137.0));
                    else
                        scale_to_screen_pixels_14 = *(double *)&menu_row_height;
                    draw_rain_effect(row_alpha, effect_shape_layer_4, value_21, scale_to_screen_pixels_22, scale_to_screen_pixels_21,
                                     vector_4.m128d_f64[0], scale_to_screen_pixels_14);
                }
                if (((uint8)byte_30dea4 & value_24 & 1) != 0) {
                    LOW32(current_menu_effect_objects) = value_21 / 0x3C;
                    if (menu_effects_int_30de9c == (uint32)current_menu_effect_objects &&
                        menu_effects_int_30dea0 == is_picture_feature_enabled_2) {
                    LABEL_128:
                        LOW8(current_menu_effect_objects) = 1;
                        goto LABEL_129;
                    }
                } else {
                    LOW32(current_menu_effect_objects) = value_21 / 0x3C;
                }
                effect_shape_layer_5 = get_effect_shape_layer(row_alpha, 0);
                menu_effects_int_30de9c = (int)current_menu_effect_objects;
                menu_effects_int_30dea0 = is_picture_feature_enabled_2;
                byte_30dea4 = 1;
                if (effect_shape_layer_5) {
                    effect_shape_layer_6 = (int64)effect_shape_layer_5;
                    value_25 = is_picture_feature_enabled_2 + 1;
                    amount_16 = 0.0;
                    LOW32(row_top_position_2) = value_25;
                    while (LOW32(amount_16) != value_25) {
                        width_scale = amount_28;
                        sine_3 = amount_23;
                        scale_to_screen_pixels_15 = amount_26;
                        value_26 = menu_effects_int_30de9c;
                        amount_25 = amount_16;
                        if (LOW32(amount_16)) {
                            scale_to_screen_pixels_22 = *(double *)&screen_stage_width;
                            amount_17 = 402.0;
                            if ((uint32)get_selected_theme_id() != 55)
                                amount_17 = 420.0;
                            vector_4.m128d_f64[0] = AS(double, scale_to_screen_pixels(amount_17));
                            selected_theme_id_5 = get_selected_theme_id();
                            sine_5 = AS(double, scale_to_screen_pixels(data_240f30[selected_theme_id_5 == 55]));
                            amount_18 = 402.0;
                            if ((uint32)get_selected_theme_id() != 55)
                                amount_18 = 420.0;
                            sine_5 = scale_to_screen_pixels_22 - vector_4.m128d_f64[0] - sine_5;
                            width_scale_2 = AS(double, scale_to_screen_pixels(amount_18));
                            if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style)
                                scale_to_screen_pixels_15 = AS(double, scale_to_screen_pixels(137.0));
                            else
                                scale_to_screen_pixels_15 = *(double *)&menu_row_height;
                            sine_3 = sine_5;
                            width_scale = width_scale_2;
                        }
                        sine_5 = sine_3;
                        width_scale_2 = width_scale;
                        scale_to_screen_pixels_20 = scale_to_screen_pixels_15;
                        init_effect_area(buffer_1, sine_3, width_scale, scale_to_screen_pixels_15);
                        LOW32(current_menu_effect_objects) = 3 * value_26;
                        amount_19 = 0.0;
                        while (*(uint64 *)&amount_19 != 10) {
                            value_27 = 0;
                            amount_24 = amount_19;
                            LOW32(amount_27) = (uint32)current_menu_effect_objects;
                            value_28 = menu_effects_data_2c43b0[*(uint64 *)&amount_19];
                            scale_to_screen_pixels_16 = 0.0;
                            vector_4.m128d_f64[0] =
                                ((double)LOW_INT32(amount_19) * 4.65 + 10.0) * scale_to_screen_pixels_20 / 72.0 + scale_to_screen_pixels_21;
                            while (value_27 != 8) {
                                if (_bittest(&value_28, value_27)) {
                                    scale_to_screen_pixels_22 = scale_to_screen_pixels_16;
                                    draw_effect_glyph(row_alpha, effect_shape_layer_6, buffer_1, (char)current_menu_effect_objects,
                                                      (scale_to_screen_pixels_16 * 7.25 + 18.0) * width_scale_2 / 285.0 + sine_5,
                                                      vector_4.m128d_f64[0], 1.0, 0.0);
                                    scale_to_screen_pixels_16 = scale_to_screen_pixels_22;
                                }
                                scale_to_screen_pixels_16 = scale_to_screen_pixels_16 + 1.0;
                                ++value_27;
                                LOW8(current_menu_effect_objects) = (uint8)current_menu_effect_objects + 7;
                            }
                            *(uint64 *)&amount_19 = *(uint64 *)&amount_24 + 1LL;
                            LOW32(current_menu_effect_objects) = LOW32(amount_27) + 5;
                        }
                        set_line_style(row_alpha, effect_shape_layer_6, 0.0, 0.0, 0);
                        value_25 = LOW32(row_top_position_2);
                        *(uint64 *)&amount_16 = (uint32)(LOW32(amount_25) + 1);
                    }
                }
                goto LABEL_128;
            }
        }
    }
LABEL_129:
    is_smooth_highlight_enabled_2 = is_smooth_highlight_enabled();
    sine_4 = 0.0;
    if (is_smooth_highlight_enabled_2) {
        value_29 = (char)current_menu_effect_objects;
        if ((uint32)get_active_theme_id() != 51 || (get_theme_settings_block()[10] & 0x40) != 0) {
            value_54 = 0;
            sine_4 = 0.0;
        } else {
            sine_4 = compute_sine((double)(value_52 % 4020000) * 0.000001562981419651741) * 0.09;
        }
    } else {
        value_29 = (char)current_menu_effect_objects;
        value_54 = 0;
    }
    highlight_horizontal_scale = *(uint64 *)&sine_4;
    if (value_56) {
        if ((uint32)is_new_menu_style_active()) {
            elapsed_frames_time = get_elapsed_frames_time(menu_effects_data_30dea8);
            current_menu_effect_objects = (double *)menu_effect_objects;
            if (menu_effect_objects) {
                elapsed_frames_time_2 = elapsed_frames_time;
                if (*(uint64 *)menu_effect_objects == (*(uint64 *)0x9200001008)) {
                    if (AT(uint32, menu_effect_objects, 4264)) {
                        if (elapsed_frames_time) {
                            sine_4 = AT(double, menu_effect_objects, 4296);
                            if (AT(double, menu_effect_objects, 4288) != 0.0 || sine_4 != 0.0) {
                                current_menu_scroll_smoothness = 65.0;
                                scale_to_screen_pixels_22 = AT(double, menu_effect_objects, 4288);
                                if (menu_scroll_smoothness >= 10 && menu_scroll_smoothness <= 95)
                                    current_menu_scroll_smoothness = (double)menu_scroll_smoothness;
                                decay_value_over_time_2 =
                                    AS(double, decay_value_over_time(elapsed_frames_time, AS(vec_f4, sine_4),
                                                                     AS(vec_f4, current_menu_scroll_smoothness / 100.0)));
                                current_menu_animation_speed = 80.0;
                                current_menu_effect_objects[537] = decay_value_over_time_2;
                                if (menu_animation_speed < 10) {
                                    scale_to_screen_pixels_17 = scale_to_screen_pixels_22;
                                } else {
                                    scale_to_screen_pixels_17 = scale_to_screen_pixels_22;
                                    if (menu_animation_speed <= 95)
                                        current_menu_animation_speed = (double)menu_animation_speed;
                                }
                                sine_4 = AS(double, decay_value_over_time(elapsed_frames_time_2, AS(vec_f4, scale_to_screen_pixels_17),
                                                                          AS(vec_f4, current_menu_animation_speed / 100.0)));
                                current_menu_effect_objects[536] = sine_4;
                                position_scroll_layers(row_alpha, current_menu_effect_objects);
                            }
                        }
                    }
                }
            }
        }
    }
    LOW32(scale_to_screen_pixels_22) = is_smooth_highlight_enabled_2;
    if (value_29 && ((uint32)get_active_theme_id() == 48 || (uint32)get_active_theme_id() == 56)) {
        value_30 = 16;
        current_menu_effect_objects = (double *)&visible_row_draw_records;
        while (value_30 != 112) {
            value_31 = *(uint32 *)((char *)&visible_row_draw_records + value_30 - 4) - menu_scroll_top_index;
            if ((int)value_53 > 0 && *(uint64 *)((char *)&visible_row_draw_records + value_30 - 16)) {
                value_32 = value_55 + *(uint32 *)((char *)&visible_row_draw_records + value_30);
                value_33 = *(uint32 *)((char *)&visible_row_draw_records + value_30 - 8);
                *(uint32 *)((char *)&visible_row_draw_records + value_30) = value_32;
                if (value_32 >= 13)
                    *(uint64 *)((char *)&visible_row_draw_records + value_30 - 16) = 0;
                if ((uint32)value_33 == menu_page_number && menu_scroll_top_index == highlight_last_scroll_top &&
                    (*(uint64 *)0x920000152C) == game_native_call_count && value_31 >= 0 &&
                    value_31 < (int)get_visible_row_height_count(value_33)) {
                    if (value_32 > 12 || *(uint8 *)get_row_flag_address(value_31) == 0xFE) {
                        draw_option_list((Vec256 *)row_alpha, 1);
                    } else {
                        draw_option_row(row_alpha, value_31, 1, sine_4);
                        if (value_31 == (*(uint64 *)0x9200001528) - menu_scroll_top_index)
                            resize_highlight_to_text(row_alpha, value_31);
                    }
                }
            }
            value_30 += 24;
        }
    }
    if (value_56) {
        current_grid_visible_item_bits = grid_visible_item_bits;
        if (grid_visible_item_bits) {
            if ((uint32)value_53) {
                current_menu_effect_objects = (double *)(*(uint64 *)0x9200000800);
                if ((*(uint64 *)0x9200000800) && *(_QWORD *)((*(uint64 *)0x9200000800)) == 0x314E4F4349584647LL &&
                    *(uint64 *)((*(uint64 *)0x9200000800) + 8LL) == (*(uint64 *)0x9200001008) && (uint32)get_selected_theme_id() == 55 &&
                    !is_menu_in_alternate_style) {
                    value_46 = -value_55;
                    while (current_grid_visible_item_bits) {
                        value_47 = (uint32)_tzcnt_u32(current_grid_visible_item_bits);
                        text_2 = (char *)&grid_item_records + 40 * value_47;
                        value_48 = *((uint32 *)text_2 + 4);
                        value_49 = *((uint32 *)text_2 + 5);
                        if ((*(uint64 *)0x92000008A4) &&
                            ((value_50 = value_49 - value_48, value_49 - value_48 > value_55) || value_50 < value_46)) {
                            value_51 = value_55;
                            if (value_50 < 0)
                                value_51 = value_46;
                            *((uint32 *)text_2 + 4) = value_48 + value_51;
                        } else {
                            *((uint32 *)text_2 + 4) = value_49;
                            grid_visible_item_bits &= __ROL4__(-2, value_47);
                        }
                        draw_fading_glow_pair(row_alpha, current_menu_effect_objects, value_47);
                        current_grid_visible_item_bits &= current_grid_visible_item_bits - 1;
                    }
                } else {
                    grid_item_count = 0;
                    grid_visible_item_bits = 0;
                }
            }
        }
    }
    active_theme_id_2 = get_active_theme_id();
    value_34 = LOW32(scale_to_screen_pixels_22);
    if (active_theme_id_2 == 53) {
        current_highlight_pulse_width = highlight_pulse_width;
        current_menu_effect_objects_2 = int_303170;
        if (value_56) {
            value_35 = menu_effects_int_30e220 + value_55;
            menu_effects_int_30e220 += value_55;
            value_36 = 2;
            if (menu_effects_byte_30e224 == 1 && menu_effects_int_30e234 == int_303170) {
                current_menu_tab_depth = menu_tab_depth;
                if (menu_effects_int_30e228 == menu_page_number && menu_effects_int_30e22c == menu_tab_depth &&
                    menu_effects_int_30e230 != selected_menu_row) {
                    highlight_pulse_width = 40;
                    menu_effects_byte_30e218 = 1;
                    menu_effects_int_30e220 = 2;
                    current_highlight_pulse_width_2 = 40;
                } else {
                    current_highlight_pulse_width_2 = highlight_pulse_width;
                    value_36 = value_35;
                }
            } else {
                current_menu_tab_depth = menu_tab_depth;
                highlight_pulse_width = 60;
                menu_effects_int_30e220 = 2;
                menu_effects_byte_30e21c = 1;
                menu_effects_byte_30e218 = 1;
                current_highlight_pulse_width_2 = 60;
            }
            menu_effects_int_30e234 = int_303170;
            menu_effects_int_30e22c = current_menu_tab_depth;
            value_37 = menu_effects_byte_30e21c;
            LOW8(current_menu_effect_objects_2) = menu_effects_byte_30e218;
            menu_effects_int_30e228 = menu_page_number;
            menu_effects_int_30e230 = selected_menu_row;
            menu_effects_byte_30e224 = 1;
            while (1) {
                if (value_36 < 2) {
                    if (!(*(uint64 *)0x92000008A4)) {
                        highlight_pulse_width = 60;
                        menu_effects_byte_30e21c = 0;
                        menu_effects_byte_30e218 = 0;
                        current_highlight_pulse_width_2 = 60;
                    }
                    if (current_highlight_pulse_width_2 != current_highlight_pulse_width)
                        byte_30d578 = 1;
                    goto LABEL_205;
                }
                if ((value_37 & 1) != 0) {
                    value_37 = 1;
                    value_38 = 40;
                    text_1 = &menu_effects_byte_30e21c;
                    LOW32(current_menu_effect_objects) = current_menu_effect_objects_2;
                    value_39 = current_highlight_pulse_width_2 < 44;
                    current_highlight_pulse_width_2 -= 4;
                    highlight_pulse_width = current_highlight_pulse_width_2;
                    if (value_39)
                        goto LABEL_198;
                } else {
                    if ((current_menu_effect_objects_2 & 1) != 0) {
                        LOW8(current_menu_effect_objects) = 1;
                        current_menu_effect_objects_2 = 0;
                        value_38 = 60;
                        text_1 = &menu_effects_byte_30e218;
                        value_37 = 0;
                        value_39 = current_highlight_pulse_width_2 < 57;
                        current_highlight_pulse_width_2 += 4;
                        highlight_pulse_width = current_highlight_pulse_width_2;
                        if (value_39)
                            goto LABEL_200;
                    LABEL_198:
                        value_37 = 0;
                        current_highlight_pulse_width_2 = value_38;
                        LOW32(current_menu_effect_objects) = current_menu_effect_objects_2;
                        highlight_pulse_width = value_38;
                        *text_1 = 0;
                        goto LABEL_200;
                    }
                    LOW32(current_menu_effect_objects) = 0;
                    value_37 = 0;
                }
            LABEL_200:
                value_36 -= 2;
                current_menu_effect_objects_2 = (int)current_menu_effect_objects;
                menu_effects_int_30e220 = value_36;
            }
        }
        menu_effects_byte_30e224 = 0;
        goto LABEL_209;
    }
LABEL_205:
    if (!value_56)
        goto LABEL_209;
    value_40 = 0;
    if (value_34 && is_menu_open) {
        if (!is_menu_in_alternate_style) {
            selected_theme_id_6 = get_selected_theme_id();
            if ((uint32)is_video_theme_index(selected_theme_id_6)) {
                value_40 = clock_gettime_function != 0;
                goto LABEL_210;
            }
        }
    LABEL_209:
        value_40 = 0;
    }
LABEL_210:
    LOW8(visible_row_count) = value_40;
    if (menu_effects_int_30de18 == value_40) {
        if (!value_40) {
            current_is_row_fade_active = (uint8)is_row_fade_active;
            goto LABEL_228;
        }
        current_menu_tab_depth_2 = menu_tab_depth;
        if (backdrop_shown_page_key == JOIN64(menu_tab_depth, menu_page_number)) {
            LOW8(visible_row_count) = (*(uint64 *)0x920000152C);
            if ((*(uint64 *)0x920000152C) == game_native_call_count) {
                if (is_row_fade_active != 1)
                    goto LABEL_230;
                LOW8(visible_row_count) = menu_effects_int_30de30;
                if (menu_effects_int_30de30 == menu_frame_counter) {
                LABEL_229:
                    value_42 = menu_effects_long_30de48;
                    goto LABEL_231;
                }
            }
        }
        current_menu_page_number = menu_page_number;
    } else {
        current_menu_page_number = menu_page_number;
        current_menu_tab_depth_2 = menu_tab_depth;
        visible_row_count = 0;
        if (!value_40)
            goto LABEL_219;
    }
    visible_row_count = get_visible_row_count((uint32)menu_page_number);
LABEL_219:
    value_41 = HIGH32(backdrop_shown_page_key);
    if (!value_40 || visible_row_count <= 0 || !menu_effects_int_30de18 ||
        backdrop_shown_page_key == JOIN64(current_menu_tab_depth_2, current_menu_page_number) &&
            visible_row_count != backdrop_stable_frame_count) {
        current_is_row_fade_active_2 = is_row_fade_active;
        is_row_fade_active = 0;
        LOW32(backdrop_shown_page_key) = current_menu_page_number;
        HIGH32(backdrop_shown_page_key) = current_menu_tab_depth_2;
        backdrop_stable_frame_count = visible_row_count;
        row_fade_progress = 0x3FF0000000000000LL;
        *(double *)&menu_effects_long_30de48 = (double)visible_row_count;
        menu_effects_int_30de18 = visible_row_count > 0 && value_40;
        current_is_row_fade_active = 0;
        if (current_is_row_fade_active_2 != 1)
            goto LABEL_230;
        goto LABEL_226;
    }
    if (backdrop_shown_page_key != JOIN64(current_menu_tab_depth_2, current_menu_page_number)) {
        backdrop_stable_frame_count = visible_row_count;
        LOW32(backdrop_shown_page_key) = current_menu_page_number;
        HIGH32(backdrop_shown_page_key) = current_menu_tab_depth_2;
        menu_effects_int_30de30 = menu_frame_counter;
        is_row_fade_active = 1;
        row_fade_progress = 0;
        menu_effects_int_30de28 = current_menu_tab_depth_2 < value_41;
        menu_effects_long_30de38 = value_52;
        menu_effects_long_30de40 = menu_effects_long_30de48;
        current_is_row_fade_active = 1;
    LABEL_226:
        LOW8(visible_row_count) = 44;
        (*(uint64 *)0x920000152C) = -1;
        goto LABEL_228;
    }
    current_is_row_fade_active = (uint8)is_row_fade_active;
    if (is_row_fade_active == 1 && menu_frame_counter != menu_effects_int_30de30) {
        menu_effects_int_30de30 = menu_frame_counter;
        value_43 = 210000;
        visible_row_count_3 = (double)visible_row_count;
        if (!menu_effects_int_30de28)
            value_43 = 250000;
        value_44 = 150000;
        if (visible_row_count_3 != *(double *)&menu_effects_long_30de40)
            value_44 = value_43;
        value_45 = value_52 - menu_effects_long_30de38;
        if (value_52 - menu_effects_long_30de38 < 0 || value_45 >= value_44) {
            menu_effects_long_30de48 = *(uint64 *)&visible_row_count_3;
            row_fade_progress = 0x3FF0000000000000LL;
            is_row_fade_active = 0;
            current_is_row_fade_active = 0;
        } else {
            *(double *)&row_fade_progress = (double)value_45 / (double)(int)value_44;
            *(double *)&menu_effects_long_30de48 = (double)value_45 / (double)(int)value_44 * ((double)value_45 / (double)(int)value_44) *
                                                       ((double)value_45 / (double)(int)value_44 * -2.0 + 3.0) *
                                                       (visible_row_count_3 - *(double *)&menu_effects_long_30de40) +
                                                   *(double *)&menu_effects_long_30de40;
        }
        goto LABEL_226;
    }
LABEL_228:
    if (current_is_row_fade_active)
        goto LABEL_229;
LABEL_230:
    value_42 = 0x4058C00000000000LL;
LABEL_231:
    menu_visible_height = value_42;
    if (value_34) {
        if (value_56) {
            if (menu_page_number == menu_effects_int_2cba48 && menu_effects_int_30e238 == menu_tab_depth) {
                elapsed_frames_time_3 = get_elapsed_frames_time(&int_30e250);
                if (elapsed_frames_time_3) {
                    elapsed_frames_time_4 = elapsed_frames_time_3;
                    for (n = 0; n != 16; n += 8) {
                        current_menu_animation_speed_2 = 80.0;
                        if (menu_animation_speed >= 10) {
                            current_menu_animation_speed_2 = 80.0;
                            if (menu_animation_speed <= 95)
                                current_menu_animation_speed_2 = (double)menu_animation_speed;
                        }
                        *(double *)((char *)&highlight_decay_values + n) =
                            AS(double,
                               decay_value_over_time(elapsed_frames_time_4, AS(vec_f4, *(double *)((char *)&highlight_decay_values + n)),
                                                     AS(vec_f4, current_menu_animation_speed_2 / 100.0)));
                    }
                    decay_value_over_time_4 = *(double *)&list_scroll_animation_offset;
                    scale_to_screen_pixels_22 = *(double *)&list_scroll_animation_offset;
                    if (*(double *)&list_scroll_speed == 0.0) {
                        current_menu_animation_speed_3 = 80.0;
                        if (menu_animation_speed >= 10 && menu_animation_speed <= 95)
                            current_menu_animation_speed_3 = (double)menu_animation_speed;
                        decay_value_over_time_4 =
                            AS(double, decay_value_over_time(elapsed_frames_time_4, AS(vec_f4, *(double *)&list_scroll_animation_offset),
                                                             AS(vec_f4, current_menu_animation_speed_3 / 100.0)));
                    } else {
                        move_toward_zero(AS(vec_f4, *(double *)&list_scroll_animation_offset),
                                         AS(vec_f4, *(double *)&list_scroll_speed * (double)elapsed_frames_time_4));
                    }
                    list_scroll_animation_offset = *(uint64 *)&decay_value_over_time_4;
                    if (decay_value_over_time_4 == 0.0)
                        list_scroll_speed = 0;
                    if ((*(uint64 *)0x920000152C) != -1) {
                        amount_21 = 0.0;
                        if (scale_to_screen_pixels_22 == 0.0) {
                            if (*(double *)&highlight_decay_values != 0.0 ||
                                (amount_21 = *((double *)&highlight_decay_values + 1), *((double *)&highlight_decay_values + 1) != 0.0))
                                draw_scrollbar(row_alpha, 1, amount_21);
                        } else {
                            draw_option_list((Vec256 *)row_alpha, 1);
                            (*(uint64 *)0x9200001FF8) = option_change_revision;
                        }
                    }
                }
            } else {
                menu_effects_long_30de78 = 0;
                list_scroll_speed = 0;
                list_scroll_animation_offset = 0;
                amount_20 = 0.0;
                if ((uint32)get_active_theme_id() == 51)
                    amount_20 =
                        (double)(menu_scroll_top_index + (*(uint64 *)0x9200001528) - (selected_menu_row + highlight_last_scroll_top)) *
                            *((double *)&menu_row_height + 1) +
                        *(double *)&list_scroll_start_offset;
                list_scroll_start_offset = *(uint64 *)&amount_20;
                *((uint64 *)&highlight_decay_values + 1) = 0;
                long_30e248 = 0;
                highlight_last_scroll_top = menu_scroll_top_index;
                (*(uint64 *)0x9200001528) = selected_menu_row;
                menu_effects_int_2cba48 = menu_page_number;
                menu_effects_int_30e238 = menu_tab_depth;
                (*(uint64 *)0x920000152C) = -1;
            }
            if ((uint8)value_54 && (*(uint64 *)0x9200002078)) {
                scale_to_screen_pixels_22 = *(double *)&screen_stage_width;
                scale_to_screen_pixels_18 = AS(double, scale_to_screen_pixels(2.5));
                set_flash_property(row_alpha, 0x9200002060LL, "x", 5u,
                                   COERCE__INT64(*(double *)&highlight_horizontal_scale * *(double *)&screen_stage_height +
                                                 scale_to_screen_pixels_18 + scale_to_screen_pixels_22));
            }
            visible_row_count = get_elapsed_frames_time(&backdrop_last_frame_stamp);
            decay_value_over_time_3 = *(double *)&list_scroll_start_offset;
            visible_row_count_2 = visible_row_count;
            LOW8(visible_row_count) = *(double *)&list_scroll_start_offset != 0.0 && visible_row_count != 0;
            if ((uint8)visible_row_count == 1) {
                if (*(double *)&menu_effects_long_30de78 == 0.0) {
                    scale_to_screen_pixels_22 = *(double *)&list_scroll_start_offset;
                    scroll_smoothness_factor = get_scroll_smoothness_factor();
                    decay_value_over_time_3 = AS(double, decay_value_over_time(visible_row_count_2, AS(vec_f4, scale_to_screen_pixels_22),
                                                                               AS(vec_f4, scroll_smoothness_factor)));
                } else {
                    move_toward_zero(AS(vec_f4, *(double *)&list_scroll_start_offset),
                                     AS(vec_f4, *(double *)&menu_effects_long_30de78 * (double)visible_row_count_2));
                }
                list_scroll_start_offset = *(uint64 *)&decay_value_over_time_3;
                if (decay_value_over_time_3 == 0.0)
                    menu_effects_long_30de78 = 0;
                LOW8(visible_row_count) = draw_selection_highlight(row_alpha, (*(uint64 *)0x9200001528) - highlight_last_scroll_top);
            }
        }
    } else {
        list_scroll_animation_offset = 0;
        highlight_decay_values = 0u;
    }
    return visible_row_count;
}

// Creates and plays the animated clip shown on the start page with fades.
void animate_menu_intro(int64 row_alpha, int arg_1, double amount_1) {
    int64 value_1, value_2, current_selected_menu_row, value_5, row_alpha_2, value_7, value_8, value_9, row_alpha_3, value_12, text_2,
        row_label_object, row_alpha_4, value_14;
    int64 value_15, value_17, value_18, current_menu_panel_width, text_4, text_5;
    uint32 value_3;
    int8 value_4;
    int32 value_6;
    int value_10, value_11, active_theme_id, current_menu_frame_counter, scale, current_menu_frame_counter_2, current_menu_frame_counter_3;
    float amount_2, amount_3;
    double amount_4, amount_5, scale_to_screen_pixels_2, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        scale_to_screen_pixels_3, amount_13, amount_14;
    bool value_13;
    int is_game_object_alive_2;
    uint32 value_16;
    int128 wide_1;
    Vec256 *pointer_1;
    uint8 *text;
    char **pointer_2;
    char *text_1;
    char *text_3;
    uint8 buffer_1[192];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if ((*(uint64 *)0x9200000800))
        pointer_1 = (Vec256 *)((*(uint64 *)0x9200000800) + 49152LL);
    else
        pointer_1 = 0;
    if (int_2cba50 && is_flash_menu_ready && pointer_1) {
        if (pointer_1->m256i_i64[0] != 0x314D494E41584647LL || pointer_1->m256i_i64[1] != (*(uint64 *)0x9200001008)) {
            if (!arg_1)
                return;
            if (menu_page_number != 10)
                return;
            memset(pointer_1, 0, 0x1E08u);
            clear_flash_value((int64)&pointer_1->m256i_i64[2]);
            if (!(uint8)game_214F9B0(row_alpha, &pointer_1->m256i_u64[2], "flash.display.Sprite", 0, 0, 0))
                return;
            invoke_flash_method(row_alpha, 0x9200001018LL, "addChild", (int64)&pointer_1->m256i_i64[2], 1u);
            pointer_1[238].m256i_i32[2] = -1;
            pointer_1->m256i_i64[1] = (*(uint64 *)0x9200001008);
            pointer_1->m256i_i64[0] = 0x314D494E41584647LL;
        }
        if (!pointer_1[239].m256i_i32[4]) {
            wide_1 = 0u;
            amount_14 = *(double *)&menu_panel_width;
            current_menu_panel_width = menu_panel_width;
            amount_1 = *(double *)&menu_panel_width;
            if ((uint32)get_active_theme_id() == 52)
                amount_1 = AS(double, scale_to_screen_pixels(520.0));
            text = buffer_1;
            value_2 = 0;
            amount_9 = amount_1;
            while (value_2 != 4) {
                amount_1 = *((double *)&wide_1 + value_2);
                set_flash_number(text, amount_1);
                ++value_2;
                text += 48;
            }
            clear_flash_value((int64)&pointer_1[238].m256i_i64[3]);
            if ((uint8)game_214F9B0(row_alpha, &pointer_1[238].m256i_u64[3], "flash.geom.Rectangle", buffer_1, 4, 0))
                set_flash_member(row_alpha, (int64)&pointer_1->m256i_i64[2], "scrollRect", (int64)&pointer_1[238].m256i_i64[3]);
            pointer_1[238].m256i_i32[2] = -1;
        }
        if (!menu_effects_byte_30e640) {
            pointer_1[238].m256i_i32[2] = -1;
            menu_effects_byte_30e640 = 1;
        }
        if (arg_1)
            value_3 = menu_page_number == 10;
        else
            value_3 = 0;
        current_selected_menu_row = (uint32)selected_menu_row;
        if (pointer_1[238].m256i_i32[3] != value_3) {
            set_flash_property(row_alpha, (int64)&pointer_1->m256i_i64[2], "visible", 2u, value_3);
            pointer_1[238].m256i_i32[3] = value_3;
        }
        if (value_3 != 0 && (uint32)current_selected_menu_row < 0x24 && menu_frame_counter != pointer_1[238].m256i_i32[4]) {
            pointer_1[238].m256i_i32[4] = menu_frame_counter;
            pointer_2 = &pointer_23e040[7 * current_selected_menu_row];
            value_4 = pointer_1[236].m256i_i8[current_selected_menu_row];
            if (!value_4) {
                value_5 = 6 * current_selected_menu_row;
                text_5 = row_alpha;
                pointer_1[236].m256i_i8[current_selected_menu_row] = 2;
                clear_flash_value((int64)&pointer_1[2].m256i_i64[6 * current_selected_menu_row]);
                *(uint64 *)&amount_14 = &pointer_23e040[7 * current_selected_menu_row];
                if ((uint32)current_selected_menu_row > 0x21) {
                    row_alpha_2 = text_5;
                    if ((uint8)game_214F9B0(text_5, (char *)&pointer_1[2] + 48 * current_selected_menu_row, "flash.display.Sprite", 0, 0,
                                            0)) {
                        set_flash_property(row_alpha_2, (int64)&pointer_1[2].m256i_i64[6 * current_selected_menu_row], "visible", 2u, 0);
                        invoke_flash_method(row_alpha_2, (int64)&pointer_1->m256i_i64[2], "addChild",
                                            (int64)&pointer_1[2].m256i_i64[6 * current_selected_menu_row], 1u);
                        value_7 = (int64)&pointer_1[164].m256i_i64[value_5];
                        value_8 = (int64)&pointer_1[110].m256i_i64[value_5];
                        if (create_picture_loader(row_alpha_2, value_7, value_8, *(uint64 *)(*(uint64 *)&amount_14 + 16LL))) {
                            LOW32(amount_13) = *(uint16 *)(*(uint64 *)&amount_14 + 26LL);
                            LOW32(scale_to_screen_pixels_3) = -LOW32(amount_13);
                            set_flash_property(row_alpha_2, value_8, "x", 5u, COERCE__INT64((double)-LOW32(amount_13) * 0.5));
                            value_9 = value_8;
                            text_4 = value_8;
                            value_10 = *(uint16 *)(*(uint64 *)&amount_14 + 28LL);
                            LOW32(amount_12) = value_10;
                            value_11 = -value_10;
                            set_flash_property(row_alpha_2, value_9, "y", 5u, COERCE__INT64((double)-value_10 * 0.5));
                            row_alpha_3 = row_alpha_2;
                            *(double *)&pointer_2 = amount_14;
                            invoke_flash_method(row_alpha_3, (int64)&pointer_1[2].m256i_i64[6 * current_selected_menu_row], "addChild",
                                                text_4, 1u);
                            *(float *)&pointer_1[218].m256i_i32[current_selected_menu_row] =
                                (float)LOW_INT32(scale_to_screen_pixels_3) * 0.5;
                            *(float *)&pointer_1[222].m256i_i32[current_selected_menu_row + 4] = (float)value_11 * 0.5;
                            *(float *)&pointer_1[227].m256i_i32[current_selected_menu_row] = (float)LOW_INT32(amount_13);
                            HIGH32(amount_1) = HIGH32(value_1);
                            *(float *)&amount_1 = (float)LOW_INT32(amount_12);
                            goto LABEL_38;
                        }
                    }
                } else {
                    text_1 = pointer_2[1];
                    row_alpha_2 = text_5;
                    if ((uint8)game_214F9B0(text_5, (char *)&pointer_1[2] + 48 * current_selected_menu_row, text_1, 0, 0, 0)) {
                        set_flash_property(row_alpha_2, (int64)&pointer_1[2].m256i_i64[6 * current_selected_menu_row], "visible", 2u, 0);
                        invoke_flash_method(row_alpha_2, (int64)&pointer_1->m256i_i64[2], "addChild",
                                            (int64)&pointer_1[2].m256i_i64[6 * current_selected_menu_row], 1u);
                        *(double *)&pointer_2 = amount_14;
                        value_6 = *(uint32 *)(*(uint64 *)&amount_14 + 40LL);
                        pointer_1[218].m256i_i32[current_selected_menu_row] = *(uint32 *)(*(uint64 *)&amount_14 + 36LL);
                        pointer_1[222].m256i_i32[current_selected_menu_row + 4] = value_6;
                        pointer_1[227].m256i_i32[current_selected_menu_row] = *((uint32 *)pointer_2 + 11);
                        *(uint64 *)&amount_1 = *((uint32 *)pointer_2 + 12);
                    LABEL_38:
                        row_alpha = text_5;
                        pointer_1[231].m256i_i32[current_selected_menu_row + 4] = LOW32(amount_1);
                        pointer_1[236].m256i_i8[current_selected_menu_row] = 1;
                        goto LABEL_41;
                    }
                }
                row_alpha = row_alpha_2;
                value_4 = pointer_1[236].m256i_i8[current_selected_menu_row];
                *(double *)&pointer_2 = amount_14;
            }
            if (value_4 != 1)
                return;
        LABEL_41:
            value_12 = pointer_1[238].m256i_u32[2];
            if ((uint32)value_12 != (uint32)current_selected_menu_row) {
                if ((int)value_12 >= 0 && pointer_1[236].m256i_i8[value_12] == 1)
                    set_flash_property(row_alpha, (int64)&pointer_1[2].m256i_i64[6 * value_12], "visible", 2u, 0);
                pointer_1[238].m256i_i32[2] = current_selected_menu_row;
                amount_2 = *((float *)pointer_2 + 11);
                amount_3 = *((float *)pointer_2 + 12);
                amount_4 = amount_2;
                value_13 = amount_2 <= amount_3;
                amount_5 = amount_2;
                amount_10 = amount_4;
                if (value_13)
                    amount_5 = amount_3;
                amount_12 = amount_3;
                amount_14 = *(double *)&pointer_2;
                *(double *)&text_5 = *(double *)&menu_scale_factors * 0.8 / amount_5;
                amount_11 = *((float *)pointer_2 + 9);
                *(double *)&text_4 = *((float *)pointer_2 + 10);
                amount_13 = *(double *)&menu_panel_width * 0.5;
                active_theme_id = get_active_theme_id();
                scale_to_screen_pixels_2 = amount_13;
                if (active_theme_id == 52)
                    scale_to_screen_pixels_2 = AS(double, scale_to_screen_pixels(520.0)) * 0.5;
                scale_to_screen_pixels_3 = scale_to_screen_pixels_2;
                set_flash_property(row_alpha, (int64)&pointer_1->m256i_i64[2], "x", 5u, menu_left_edge);
                set_flash_property(row_alpha, (int64)&pointer_1->m256i_i64[2], "y", 5u,
                                   COERCE__INT64(*(double *)&menu_footer_height + *((double *)&menu_row_height + 1)));
                text_2 = text_5;
                set_flash_property(row_alpha, (int64)&pointer_1[2].m256i_i64[6 * current_selected_menu_row], "scaleX", 5u, text_5);
                set_flash_property(row_alpha, (int64)&pointer_1[2].m256i_i64[6 * current_selected_menu_row], "scaleY", 5u, text_2);
                if ((uint32)current_selected_menu_row >= 0x22) {
                    set_flash_property(row_alpha, (int64)&pointer_1[2].m256i_i64[6 * current_selected_menu_row], "x", 5u,
                                       *(int64 *)&amount_13);
                    amount_1 = scale_to_screen_pixels_3;
                    set_flash_property(row_alpha, (int64)&pointer_1[2].m256i_i64[6 * current_selected_menu_row], "y", 5u,
                                       *(int64 *)&scale_to_screen_pixels_3);
                } else {
                    set_flash_property(row_alpha, (int64)&pointer_1[2].m256i_i64[6 * current_selected_menu_row], "x", 5u,
                                       COERCE__INT64(amount_13 - *(double *)&text_5 * (0.5 * amount_10 + amount_11)));
                    set_flash_property(
                        row_alpha, (int64)&pointer_1[2].m256i_i64[6 * current_selected_menu_row], "y", 5u,
                        COERCE__INT64(scale_to_screen_pixels_3 - *(double *)&text_5 * (0.5 * amount_12 + *(double *)&text_4)));
                    amount_1 = 1.0;
                    set_flash_number(buffer_1, 1.0);
                    invoke_flash_method(row_alpha, (int64)&pointer_1[2].m256i_i64[6 * current_selected_menu_row], "gotoAndPlay", buffer_1,
                                        1u);
                }
                set_flash_property(row_alpha, (int64)&pointer_1[2].m256i_i64[6 * current_selected_menu_row], "visible", 2u, 1);
                current_menu_frame_counter = menu_frame_counter;
                scale = scale_by_frame_rate(15);
                *(double *)&pointer_2 = amount_14;
                pointer_1[238].m256i_i32[5] = current_menu_frame_counter + scale;
            }
            if ((uint32)current_selected_menu_row <= 0x21) {
                if (menu_frame_counter - pointer_1[238].m256i_i32[5] >= 0) {
                    current_menu_frame_counter_2 = menu_frame_counter;
                    pointer_1[238].m256i_i32[5] = current_menu_frame_counter_2 + scale_by_frame_rate(15);
                    row_label_object = (int64)&pointer_1[2].m256i_i64[6 * current_selected_menu_row];
                    get_flash_number_member(row_alpha, row_label_object, "currentFrame");
                    amount_14 = amount_1;
                    get_flash_number_member(row_alpha, row_label_object, "totalFrames");
                    if (amount_1 > 1.0 && amount_14 >= amount_1) {
                        set_flash_number(buffer_1, 1.0);
                        invoke_flash_method(row_alpha, row_label_object, "gotoAndPlay", buffer_1, 1u);
                    }
                }
                return;
            }
            if (pointer_1[237].m256i_i8[current_selected_menu_row + 4] || menu_frame_counter - pointer_1[238].m256i_i32[5] < 0)
                goto LABEL_67;
            amount_14 = *(double *)&pointer_2;
            current_menu_frame_counter_3 = menu_frame_counter;
            row_alpha_4 = row_alpha;
            pointer_1[238].m256i_i32[5] = current_menu_frame_counter_3 + scale_by_frame_rate(15);
            text_5 = (int64)&pointer_1[110].m256i_i64[6 * current_selected_menu_row];
            get_flash_number_member(row_alpha, text_5, "width");
            if (amount_1 <= 0.0) {
                value_14 = 0x5901D069D0C283ACLL;
                if ((uint32)current_selected_menu_row == 35)
                    value_14 = 0x75C5206AEF67001BLL;
                is_game_object_alive_2 = is_game_object_alive(value_14);
                *(double *)&pointer_2 = amount_14;
                row_alpha = row_alpha_4;
                if (!is_game_object_alive_2)
                    goto LABEL_67;
                invoke_flash_method(row_alpha_4, text_5, "load", (int64)&pointer_1[164].m256i_i64[6 * current_selected_menu_row], 1u);
            } else {
                *(double *)&pointer_2 = amount_14;
                pointer_1[237].m256i_i8[current_selected_menu_row + 4] = 1;
            }
            row_alpha = row_alpha_4;
        LABEL_67:
            value_15 = (int64)((float)(*((float *)pointer_2 + 8) * 30.0) + 0.5);
            value_16 = menu_frame_counter % (uint32)value_15;
            if ((uint32)current_selected_menu_row == 34) {
                value_17 = (int64)&pointer_1[2].m256i_i64[6 * current_selected_menu_row];
                value_18 = value_16;
                text_3 = "rotation";
                amount_6 = (double)value_18 * 358.0 / (double)(uint32)value_15;
            } else {
                amount_7 = (double)value_16 / 30.0;
                if (amount_7 >= 0.3) {
                    if (amount_7 >= 0.55) {
                        if (amount_7 >= 0.85)
                            amount_8 = 1.0;
                        else
                            amount_8 = (amount_7 + -0.55) * 0.5 / 0.3 + 0.5;
                    } else {
                        amount_8 = 0.5;
                    }
                } else {
                    amount_8 = amount_7 * -0.5 / 0.3 + 1.0;
                }
                amount_6 = amount_8;
                text_3 = "alpha";
                value_17 = (int64)&pointer_1[2].m256i_i64[6 * current_selected_menu_row];
            }
            set_flash_property(row_alpha, value_17, text_3, 5u, *(int64 *)&amount_6);
        }
    }
}

// Advances the smooth scrolling offset of the highlight with easing.
double animate_scroll_offset(double amount_1) {
    uint32 current_menu_scroll_repeat_phase, current_frame_time_microseconds;
    double amount_2, amount_3, scroll_smoothness_factor, amount_4, amount_5;

    if ((uint32)get_active_theme_id() == 51) {
        current_menu_scroll_repeat_phase = menu_scroll_repeat_phase;
        amount_2 = amount_1;
        amount_3 = 0.0;
    } else {
        amount_2 = amount_1;
        if (amount_1 > *((double *)&menu_row_height + 1) * 4.0 || *((double *)&menu_row_height + 1) * -4.0 > amount_1) {
            menu_effects_long_30de78 = 0;
            return 0.0;
        }
        current_menu_scroll_repeat_phase = menu_scroll_repeat_phase;
        if (menu_scroll_repeat_phase) {
            amount_3 =
                max_double(AS_DOUBLE(*(uint64 *)&amount_1 ^ 0x8000000000000000LL), amount_1) / (double)(uint32)menu_scroll_repeat_phase;
        } else {
            amount_3 = 0.0;
            current_menu_scroll_repeat_phase = 0;
        }
    }
    menu_effects_long_30de78 = *(uint64 *)&amount_3;
    backdrop_last_frame_stamp = menu_frame_counter;
    if (amount_3 != 0.0)
        return amount_2 * (double)(uint32)menu_repeat_phase_remaining / (double)current_menu_scroll_repeat_phase;
    amount_5 = *(double *)&list_scroll_start_offset;
    amount_4 = amount_2 - *(double *)&list_scroll_start_offset;
    current_frame_time_microseconds = frame_time_microseconds;
    scroll_smoothness_factor = get_scroll_smoothness_factor();
    return AS(double, decay_value_over_time(current_frame_time_microseconds, AS(vec_f4, amount_4), AS(vec_f4, scroll_smoothness_factor))) +
           amount_5;
}

// Returns the time passed since the last call, capped at four frames.
int64 get_elapsed_frames_time(uint32 *pointer_1) {
    uint32 value_1;
    int value_2;

    value_1 = menu_frame_counter - *pointer_1;
    *pointer_1 = menu_frame_counter;
    value_2 = 4;
    if (value_1 < 4)
        value_2 = value_1;
    return (uint32)(frame_time_microseconds * value_2);
}

// Shrinks an offset by a factor per time step until below 0.5.
vec_f4 decay_value_over_time(uint32 elapsed_frames_time, vec_f4 vector_1_in, vec_f4 scroll_smoothness_factor_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 scroll_smoothness_factor = {.f4 = scroll_smoothness_factor_in};
    uint32 i, j;
    bool value_1;

    for (i = 16667; i >= 0x1F5; i >>= 1) {
        for (j = elapsed_frames_time;; elapsed_frames_time = j) {
            value_1 = j < i;
            j -= i;
            if (value_1)
                break;
            *(uint64 *)&vector_1.m128d_f64[1] = scroll_smoothness_factor.m128_u64[1];
            vector_1.m128d_f64[0] = *(double *)scroll_smoothness_factor.m128_u64 * vector_1.m128d_f64[0];
        }
        scroll_smoothness_factor.m128_u64[0] = sqrt(*(double *)scroll_smoothness_factor.m128_u64);
    }
    return AS(vec_f4, v_andnpd(v_cmpltsd((Vec128)(*(uint128 *)&vector_1 & JOIN128(0x7FFFFFFFFFFFFFFFLL, 0x7FFFFFFFFFFFFFFFLL)),
                                         (Vec128)0x3FE0000000000000uLL),
                               vector_1));
}

// Returns the per step factor used to ease scrolling.
double get_scroll_smoothness_factor() {
    double current_menu_scroll_smoothness;

    if ((uint32)get_active_theme_id() == 51)
        return 0.78;
    if (!(uint32)is_smooth_highlight_enabled())
        return 0.6;
    current_menu_scroll_smoothness = 65.0;
    if (menu_scroll_smoothness >= 10 && menu_scroll_smoothness <= 95)
        current_menu_scroll_smoothness = (double)menu_scroll_smoothness;
    return current_menu_scroll_smoothness / 100.0;
}

// Returns a position shifted by a periodic wave.
double compute_wave_offset(vec_f4 vector_1_in, double amount_1, double amount_2, double amount_3, double width_scale) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    double sine;

    *(double *)vector_1.m128_u64 = (*(double *)vector_1.m128_u64 - amount_1) / amount_2 * 4.0;
    sine = compute_sine((*(double *)vector_1.m128_u64 - v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_1)).m128d_f64[0]) * 3.14159265);
    *(double *)vector_1.m128_u64 = AS(double, scale_to_screen_pixels(12.0)) * sine * width_scale + amount_3;
    return *(double *)vector_1.m128_u64;
}

// Probably: draws animated soft ellipses moving over a given area.
int64 draw_rain_effect(int64 arg_1, int64 effect_shape_layer, uint32 arg_2, double amount_1, double amount_2, double amount_3,
                       double amount_4) {
    int128 wide_1, wide_2;
    int value_1, value_3, value_4, value_10, value_12;
    double amount_5, amount_6, amount_7, amount_8, amount_9, sine, amount_10, amount_11, amount_12, amount_13, amount_14, amount_15,
        amount_16, sine_2;
    double row_alpha, amount_17, amount_18, amount_19, sine_3, amount_20;
    Vec128 vector_1;
    char value_2;
    uint32 value_5, value_8, i, value_13, value_14;
    int64 value_6, value_7, result, value_9, value_11, effect_shape_layer_2, effect_shape_layer_3, row_alpha_2;
    Vec128 vector_2, vector_3, vector_4;
    uint8 buffer_1[40];

    sine_3 = amount_2;
    row_alpha_2 = arg_1;
    amount_20 = amount_3;
    effect_shape_layer_3 = effect_shape_layer;
    amount_17 = amount_1;
    amount_19 = amount_4;
    init_effect_area(buffer_1, amount_1, amount_3, amount_4);
    value_14 = arg_2;
    value_1 = 0;
    amount_5 = 0.0;
    value_13 = arg_2 % 0x780;
    while (value_1 != 2) {
        amount_6 = amount_5 * 0.038 + 0.162;
        value_12 = value_1 + 1;
        amount_16 = amount_5 + 1.0;
        vector_1.m128_u64[1] = *((uint64 *)&wide_1 + 1);
        *(double *)vector_1.m128_u64 = (double)(int)(value_13 * (value_1 + 1)) * 0.01875;
        value_2 = 5 * value_1;
        value_3 = 0;
        value_4 = 72 - (int)*(double *)vector_1.m128_u64;
        amount_7 = *(double *)vector_1.m128_u64 - v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_1)).m128d_f64[0];
        amount_13 = amount_7;
        amount_14 = amount_6 * amount_20;
        amount_8 = 0.0;
        amount_15 = amount_6 * amount_19 * 1.78;
        while (value_3 != 10) {
            amount_9 = (amount_7 + amount_8) * 0.174532925;
            if (amount_9 >= 0.095 && amount_9 <= 1.48) {
                row_alpha = (amount_7 + amount_8) * 0.174532925;
                amount_18 = amount_8;
                sine_2 = compute_sine(amount_9);
                sine = compute_sine(1.570796327 - row_alpha);
                draw_effect_glyph(row_alpha_2, effect_shape_layer_3, buffer_1, (value_4 + value_3) % 36 + value_2,
                                  amount_14 * sine + amount_17, amount_15 * sine_2 + sine_3, sine_2, sine);
                amount_8 = amount_18;
                amount_7 = amount_13;
            }
            amount_8 = amount_8 + 1.0;
            ++value_3;
        }
        amount_5 = amount_16;
        value_1 = value_12;
    }
    set_line_style(row_alpha_2, effect_shape_layer_3, 0.0, 0.0, 0);
    value_5 = value_14 % 0xA7A;
    value_6 = 1;
    do {
        value_7 = value_6;
        if (value_6 == 7)
            break;
        ++value_6;
    } while (menu_effects_data_2c43a0[value_7] <= (uint16)value_5);
    wide_2 = *(uint64 *)&amount_20;
    result = menu_effects_data_2c43a0[value_7 - 1];
    value_8 = value_5 - result;
    if (value_8 <= 0x3E) {
        value_9 = (uint8)value_8 / 9u;
        value_10 = menu_effects_data_241da0[value_9];
        result = (uint8)value_8 % 9u * (menu_effects_data_241da0[value_9 + 1] - value_10);
        amount_10 = ((double)result / 9.0 + (double)value_10) / 855.0;
        if (amount_10 > 0.0) {
            vector_2.m128d_f64[1] = 0.0;
            vector_2.m128d_f64[0] = amount_20 * amount_10;
            amount_18 = amount_20 * amount_10;
            if (amount_10 > 0.6899999999999999 && amount_20 * 0.98 > vector_2.m128d_f64[0]) {
                value_11 = row_alpha_2;
                effect_shape_layer_2 = effect_shape_layer_3;
                row_alpha = vector_2.m128d_f64[0] + amount_17;
                sine_2 = (amount_10 + -0.6899999999999999) * 0.92;
                draw_filled_ellipse(row_alpha_2, effect_shape_layer_3, sine_2, vector_2.m128d_f64[0] + amount_17, amount_19 * 0.63 + sine_3,
                                    amount_20 * 0.029, amount_19 * 0.66, 14090239);
                draw_filled_ellipse(value_11, effect_shape_layer_2, sine_2, row_alpha, amount_19 * 0.895 + sine_3, amount_20 * 0.038,
                                    amount_19 * 0.14, 14090239);
                vector_2 = (Vec128) * (uint64 *)&amount_18;
                wide_2 = *(uint64 *)&amount_20;
            }
            sine_3 = amount_19 * 0.945 + sine_3;
            result = 5;
            for (i = 5; i-- != 0; result = i) {
                vector_3.m128d_f64[1] = *((double *)&wide_2 + 1);
                vector_3.m128d_f64[0] = *(double *)&wide_2 * (double)(int)result * 0.026;
                vector_4.m128d_f64[1] = vector_2.m128d_f64[1];
                vector_4.m128d_f64[0] = vector_2.m128d_f64[0] - vector_3.m128d_f64[0];
                amount_11 = v_andnpd(v_cmpltsd(vector_2, vector_3), vector_4).m128d_f64[0];
                amount_12 = min_double(amount_20, vector_2.m128d_f64[0] + vector_3.m128d_f64[0]);
                draw_filled_ellipse(row_alpha_2, effect_shape_layer_3, (double)(int)result * -0.044 + 0.3,
                                    (amount_11 + amount_12) * 0.5 + amount_17, sine_3, amount_12 - amount_11,
                                    (double)(int)result * amount_19 * 0.02, 13041663);
                vector_2 = (Vec128) * (uint64 *)&amount_18;
                wide_2 = *(uint64 *)&amount_20;
            }
        }
    }
    return result;
}

// Fills an effect's area, size and theme colours.
int64 init_effect_area(int64 arg_1, double amount_1, double amount_2, double amount_3) {
    int selected_theme_id;

    *(double *)arg_1 = amount_1;
    AT(double, arg_1, 8) = amount_2;
    AT(double, arg_1, 16) = amount_3;
    AT(uint64, arg_1, 24) = 0x73FF630073FF63LL;
    AT(uint32, arg_1, 32) = 0;
    selected_theme_id = get_selected_theme_id();
    AT(uint32, arg_1, 36) = selected_theme_id == 34;
    if (selected_theme_id == 34) {
        AT(uint32, arg_1, 24) = get_shifted_accent_color(12);
        AT(uint32, arg_1, 28) = get_shifted_accent_color(13);
    }
    return arg_1;
}

// Draws one of 16 small line figures in the effect colour.
int64 draw_effect_glyph(int64 arg_1, int64 effect_shape_layer, int64 arg_2, char arg_3, double amount_1, double amount_2, double amount_3,
                        double amount_4) {
    uint32 blend_colors_2;
    int value_1;
    int64 value_2, result, effect_shape_layer_2, row_alpha;
    char value_3;
    double amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14, amount_15;
    char *text_1;
    char *text;
    uint8 buffer_1[48];
    uint8 buffer_2[48];

    blend_colors_2 = AT(uint32, arg_2, 24);
    value_1 = AT(uint32, arg_2, 36);
    amount_11 = amount_4;
    amount_12 = amount_3;
    amount_13 = amount_2;
    effect_shape_layer_2 = effect_shape_layer;
    row_alpha = arg_1;
    amount_14 = amount_1;
    if (value_1)
        blend_colors_2 = blend_colors(blend_colors_2, AT(uint32, arg_2, 28), (amount_1 - *(double *)arg_2) / AT(double, arg_2, 8));
    if (blend_colors_2 != AT(uint32, arg_2, 32)) {
        set_line_style(row_alpha, effect_shape_layer_2, AT(double, arg_2, 8) / 515.0, menu_effects_data_240cc0[value_1 == 0],
                       blend_colors_2);
        AT(uint32, arg_2, 32) = blend_colors_2;
    }
    value_2 = 0;
    result = 9LL * (arg_3 & 0xF);
    text_1 = (char *)&menu_effects_data_2c4310 + result;
    while (1) {
        value_3 = text_1[value_2];
        if (value_3 == -1)
            break;
        amount_5 = AT(double, arg_2, 16);
        amount_6 = AT(double, arg_2, 8);
        amount_7 = (double)(int)((value_3 & 0xFu) % 3 - 1);
        amount_8 = (double)(int)((value_3 & 0xFu) / 3 - 2);
        amount_9 = amount_12 * amount_8 - amount_11 * amount_7;
        amount_10 = (amount_7 * amount_12 + amount_11 * amount_8) * (amount_6 / 186.0) + amount_14;
        if ((value_3 & 0x20) != 0) {
            result = add_circle_to_shape(row_alpha, effect_shape_layer_2, amount_10, amount_9 * (amount_5 / 105.0) + amount_13,
                                         amount_6 / 1150.0);
        } else {
            amount_15 = amount_9 * (amount_5 / 105.0) + amount_13;
            set_flash_number(buffer_1, amount_10);
            set_flash_number(buffer_2, amount_15);
            text = "moveTo";
            if ((value_3 & 0x10) == 0)
                text = "lineTo";
            if (!value_2)
                text = "moveTo";
            result = invoke_flash_method(row_alpha, effect_shape_layer_2, text, buffer_1, 2u);
        }
        ++value_2;
    }
    return result;
}

// Fades in two glow pictures around a position.
void draw_fading_glow_pair(int64 row_alpha, int64 arg_1, int arg_2) {
    int i, value_2;
    int64 value_1;
    int value_3;
    bool value_4;
    double amount_1, amount_2, amount_3, amount_4;
    int *pointer_1;

    pointer_1 = (int *)((char *)&grid_item_records + 40 * arg_2);
    amount_4 = (double)pointer_1[4] / 10.0 * ((double)pointer_1[4] / 10.0) * ((double)pointer_1[4] / 10.0 * -2.0 + 3.0);
    amount_2 = *((double *)&menu_content_width + 1) * 1.2 * ((1.0 - amount_4) * (amount_4 * -0.32) + 1.0);
    amount_3 = (*((double *)&menu_content_width + 1) * 1.2 + amount_2) * -0.5 + *(double *)&menu_right_edge;
    set_layer_alpha(row_alpha, arg_1, arg_2, amount_4 * *((double *)pointer_1 + 4));
    for (i = 0; i != 2; ++i) {
        value_1 = amount_4 > 0.0;
        value_2 = 19;
        if (!i) {
            LOW8(value_1) = amount_4 < 1.0;
            value_2 = 0;
        }
        value_3 = arg_2 + value_2;
        value_4 = value_1;
        place_glow_sprite(row_alpha, value_3, value_1, amount_3, *((double *)&menu_content_width + 1) * -0.3 + *((double *)pointer_1 + 3),
                          amount_2, *((double *)&menu_content_width + 1) * 0.6);
        if (value_4) {
            amount_1 = 1.0;
            if (i)
                amount_1 = amount_4;
            set_flash_property(row_alpha, arg_1 + 1216 + 48LL * value_3, "alpha", 5u, COERCE__INT64(amount_1 * *((double *)pointer_1 + 4)));
        }
    }
}

// Positions, scales and shows or hides one glow sprite.
void place_glow_sprite(int64 row_alpha, uint32 arg_1, uint32 arg_2, double amount_1, double row_top_position, double amount_2,
                       double amount_3) {
    int64 value_1, value_2, value_3;
    uint8 picture_slot_type;
    double amount_4, amount_5;

    value_1 = (*(uint64 *)0x9200000800);
    picture_slot_type = get_picture_slot_type(arg_1);
    value_2 = 48LL * (int)arg_1;
    if (*(uint32 *)(value_1 + value_2 + 1240)) {
        value_3 = value_1 + value_2 + 1216;
        if (arg_2) {
            amount_4 = (double)(uint16)menu_effects_text_2c43c4[picture_slot_type];
            amount_5 = amount_4;
            if (picture_slot_type == 4) {
                amount_4 = 4.0;
            } else if (picture_slot_type <= 4u) {
                if (picture_slot_type == 3) {
                    amount_4 = 64.0;
                } else if (picture_slot_type < 2u) {
                    amount_4 = 32.0;
                }
            } else {
                amount_4 = 1024.0;
            }
            set_flash_property(row_alpha, value_3, "x", 5u, *(int64 *)&amount_1);
            set_flash_property(row_alpha, value_3, "y", 5u, *(int64 *)&row_top_position);
            set_flash_property(row_alpha, value_3, "scaleX", 5u, COERCE__INT64(amount_2 / amount_5));
            set_flash_property(row_alpha, value_3, "scaleY", 5u, COERCE__INT64(amount_3 / amount_4));
        }
        if (arg_2 != *(uint8 *)(value_1 + (int)arg_1 + 4842)) {
            set_flash_property(row_alpha, value_3, "visible", 2u, arg_2);
            *(uint8 *)(value_1 + (int)arg_1 + 4842) = arg_2;
        }
    }
}

// Returns the effects memory block, initialising its sections by their markers.
int64 get_effects_shared_block(void) {
    int64 value_1;

    if (!(*(uint64 *)0x9200000800))
        return 0;
    value_1 = (*(uint64 *)0x9200000800) + 57344LL;
    if ((*(uint64 *)0x9200000800) == -57344)
        return 0;
    if (*(uint64 *)value_1 != 0x5846585346584647LL || *(uint64 *)((*(uint64 *)0x9200000800) + 57352LL) != (*(uint64 *)0x9200001008)) {
        memset((Vec256 *)((*(uint64 *)0x9200000800) + 57344LL), 0, 0x3F8u);
        *(uint64 *)value_1 = 0x5846585346584647LL;
        AT(uint64, value_1, 8) = (*(uint64 *)0x9200001008);
    }
    if (AT(uint64, value_1, 304) != 0x3254554F58464746LL) {
        memset((Vec256 *)(value_1 + 312), 0, 0x60u);
        AT(uint64, value_1, 304) = 0x3254554F58464746LL;
    }
    if (AT(uint64, value_1, 408) != 0x3344455258464746LL) {
        memset((Vec256 *)(value_1 + 416), 0, 0x60u);
        AT(uint64, value_1, 408) = 0x3344455258464746LL;
    }
    if (AT(uint64, value_1, 616) != 0x35454E4946584647LL) {
        memset((Vec256 *)(value_1 + 624), 0, 0x60u);
        AT(uint64, value_1, 616) = 0x35454E4946584647LL;
    }
    if (AT(uint64, value_1, 512) != 0x344C4E5058464746LL) {
        memset((Vec256 *)(value_1 + 512), 0, 0x68u);
        AT(uint64, value_1, 512) = 0x344C4E5058464746LL;
    }
    if (AT(uint64, value_1, 720) != 0x36584C5058464746LL) {
        memset((Vec256 *)(value_1 + 720), 0, 0x128u);
        AT(uint64, value_1, 720) = 0x36584C5058464746LL;
    }
    return value_1;
}

// Returns a row's alpha near the list edges and during the opening animation.
double get_row_fade_alpha(int wrapped_row_index) {
    int128 wide_1;
    int visible_row_height_count;
    double amount_1, amount_2, amount_3, amount_4, amount_5;
    Vec128 vector_1, vector_2;

    visible_row_height_count = get_visible_row_height_count((uint32)menu_page_number);
    amount_5 = *((double *)&menu_row_height + 1);
    amount_1 =
        (double)wrapped_row_index * amount_5 - get_style_offset((uint32)wrapped_row_index) + *(double *)&list_scroll_animation_offset;
    if (amount_1 >= 0.0) {
        vector_1.m128d_f64[1] = *((double *)&wide_1 + 1);
        vector_1.m128d_f64[0] = amount_5 * min_double((double)visible_row_height_count, *(double *)&menu_visible_height) - amount_1;
    } else {
        vector_1.m128d_f64[1] = 0.0;
        vector_1.m128d_f64[0] = amount_5 + amount_1;
    }
    amount_2 = 1.0;
    if (is_row_fade_active == 1) {
        if (backdrop_stable_frame_count >= 2)
            amount_3 = (double)wrapped_row_index / (double)(backdrop_stable_frame_count - 1);
        else
            amount_3 = 0.0;
        amount_2 = 1.0;
        if (menu_effects_int_30de28)
            amount_3 = 1.0 - amount_3;
        amount_4 = (amount_3 * -0.3 + *(double *)&row_fade_progress) / 0.65;
        if (amount_4 <= 0.0) {
            amount_2 = 0.35;
        } else if (amount_4 < 1.0) {
            amount_2 = amount_4 * (amount_4 * 0.65) * (amount_4 * -2.0 + 3.0) + 0.35;
        }
    }
    vector_1.m128d_f64[0] = vector_1.m128d_f64[0] / amount_5;
    vector_2.m128d_f64[0] = 1.0;
    vector_2.m128d_f64[1] = 1.0;
    vector_1.m128d_f64[0] =
        v_blendvpd((Vec128)AS_UINT64(max_double(0.0, vector_1.m128d_f64[0])), vector_2, v_cmpltsd((Vec128)0x3FF0000000000000uLL, vector_1))
            .m128d_f64[0] *
        amount_2;
    return vector_1.m128d_f64[0];
}

// Draws a glow around a box in a lightened theme colour.
int64 draw_accent_glow(int64 arg_1, int64 arg_2, double amount_1, double amount_2, double amount_3, double amount_4, double amount_5,
                       double amount_6) {
    uint32 shifted_accent_color, mix_colors_2;

    shifted_accent_color = get_shifted_accent_color(6);
    mix_colors_2 = mix_colors(shifted_accent_color, 0xFFFFFFu, 24);
    {
        draw_glow_outline(arg_1, arg_2, mix_colors_2, 0, amount_1, amount_2, AS(vec_f4, amount_3), amount_4, amount_5, 1.0, amount_6);
        return 0;
    }
}

// Draws a soft glow from several rounded outlines.
void draw_glow_outline(int64 row_alpha, int64 effect_shape_layer, uint32 mix_colors_2, int arg_1, double amount_1, double amount_2,
                       vec_f4 vector_1_in, double amount_3, double amount_4, double amount_5, double amount_6) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    uint32 value_1;
    Vec128 vector_2;
    double amount_7, amount_8, amount_9, amount_10, amount_11, amount_12;
    int value_2, value_3, value_4;

    amount_12 = amount_6 * 4.25;
    if (amount_6 * 4.25 < amount_3 && amount_5 > 0.0 && amount_12 < *(double *)vector_1.m128_u64) {
        value_1 = 8 * (arg_1 == 0);
        *(uint64 *)&vector_2.m128d_f64[1] = vector_1.m128_u64[1];
        vector_2.m128d_f64[0] = min_double(*(double *)vector_1.m128_u64 * 0.5, min_double(amount_3 * 0.5, amount_4));
        *(uint64 *)&amount_7 = *(uint128 *)&PUT_DOWN(v_cmpltsd((Vec128)AS_UINT64(amount_12 * 0.5), vector_2)) &
                               AS_UINT64(vector_2.m128d_f64[0] - amount_12 * 0.5 + vector_2.m128d_f64[0] - amount_12 * 0.5);
        amount_11 = *(double *)((char *)&menu_effects_data_241e60 + value_1);
        amount_9 = *(double *)((char *)&menu_effects_data_241bf0 + value_1);
        amount_10 = amount_2 + amount_12 * 0.5;
        value_2 = 6;
        value_3 = 1;
        while (value_2 >= 0) {
            amount_8 = amount_9;
            value_4 = value_2 - 1;
            if (value_2)
                amount_8 = (double)value_3 * amount_11;
            set_line_style(row_alpha, effect_shape_layer, 6.5 * ((double)value_2 * amount_6) + amount_12, amount_8 * amount_5,
                           mix_colors_2);
            add_round_rect_to_shape(row_alpha, effect_shape_layer, amount_1 + amount_12 * 0.5, amount_10,
                                    *(double *)vector_1.m128_u64 - amount_12, amount_3 - amount_12, amount_7);
            ++value_3;
            value_2 = value_4;
        }
        set_line_style(row_alpha, effect_shape_layer, 0.0, 0.0, 0);
    }
}

// Draws pseudo randomly placed small shapes over an area.
int64 draw_header_sparkles(int64 arg_1, int64 arg_2, int arg_3, double amount_1, double amount_2, double amount_3, double amount_4) {
    int128 wide_1;
    uint32 value_1, value_2;
    int value_3, value_4;
    int64 result;
    double scale_to_screen_pixels_2;
    Vec128 vector_1, vector_2;

    value_1 = 625341585;
    value_2 = 0;
    value_3 = arg_3 & ~(arg_3 >> 31);
    while (1) {
        result = value_2 / 3;
        if (value_3 == value_2)
            break;
        value_4 = 3 * result;
        value_1 = 1103515245 * value_1 + 12345;
        scale_to_screen_pixels_2 = AS(double, scale_to_screen_pixels((double)(value_2 & 1 | 2)));
        vector_1.m128d_f64[1] = *((double *)&wide_1 + 1);
        vector_1.m128d_f64[0] = (double)(uint8)(value_1 >> 20) / 580.0;
        vector_2.m128d_f64[1] = *((double *)&wide_1 + 1);
        vector_2.m128d_f64[0] = vector_1.m128d_f64[0] + 0.5600000000000001;
        draw_quad(arg_1, arg_2, 0xFFFFFF, 0, menu_effects_data_240eb0[value_4 == value_2],
                  (double)((value_1 >> 8) & 0x3FF) / 1023.0 * (amount_3 - scale_to_screen_pixels_2) + amount_1,
                  v_blendvpd(vector_2, vector_1, v_cmpltsd(vector_1, (Vec128)0x3FCC28F5C28F5C29uLL)).m128d_f64[0] *
                          (amount_4 - scale_to_screen_pixels_2) +
                      amount_4 * (double)(value_2 / 3) + amount_2,
                  0.0, scale_to_screen_pixels_2, scale_to_screen_pixels_2, scale_to_screen_pixels_2);
        ++value_2;
    }
    return result;
}

// Draws the header's triangle and line figure pattern.
int64 draw_header_pattern_art(int64 arg_1, int64 arg_2, vec_f4 vector_1_in, double amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    double amount_2, i, amount_3, amount_4, amount_5, sine, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13;
    double amount_14, sine_2, amount_15;
    int64 j, result, value_6, effect_shape_layer, row_alpha;
    int value_1, k, value_4, value_5, value_9;
    uint64 m, value_7;
    uint32 value_2, value_3;
    Vec128 vector_2;
    char value_8;
    Vec128 vector_3;
    double *pointer_1;
    double *pointer_2;
    uint128 buffer_1[2];
    uint8 buffer_2[36];

    effect_shape_layer = arg_2;
    row_alpha = arg_1;
    vector_3 = vector_1;
    if (*(double *)vector_1.m128_u64 > 0.0 && amount_1 > 0.0) {
        amount_15 = amount_1;
        init_effect_area(buffer_2, 0.0, *(double *)vector_3.m128_u64, amount_1);
        amount_2 = amount_15;
        if (!value_9) {
            buffer_1[0] = AS_UINT64(*(double *)vector_3.m128_u64 * 0.33);
            buffer_1[1] = vector_3.m128_u64[0];
            value_7 = vector_3.m128_u64[0];
            amount_9 = amount_15 * 0.71;
            fill_polygon(row_alpha, effect_shape_layer, 0.08500000000000001, 0xFFFFFF, buffer_1, 3u);
            value_4 = 0;
            for (i = 0.0;; i = amount_14 + 1.0) {
                amount_2 = amount_15;
                if (value_4 == 2)
                    break;
                amount_14 = i;
                pointer_1 = (double *)&value_8;
                pointer_2 = (double *)buffer_1 + 1;
                amount_3 = i * 0.038 + 0.146;
                amount_10 = *(double *)vector_3.m128_u64 * amount_3;
                amount_4 = amount_15 * amount_3;
                amount_5 = amount_3 + 0.032;
                amount_11 = amount_4 * 1.78;
                amount_12 = *(double *)vector_3.m128_u64 * amount_5;
                amount_13 = amount_15 * amount_5 * 1.78;
                value_5 = 8;
                value_6 = 0;
                while (value_6 != 9) {
                    sine_2 = compute_sine((double)value_5 * 0.19634954);
                    sine = compute_sine((double)(int)value_6 * 0.19634954);
                    amount_6 = sine * amount_11;
                    amount_7 = sine * amount_13;
                    ++value_6;
                    --value_5;
                    amount_8 = sine_2 * amount_12;
                    *(pointer_2 - 1) = sine_2 * amount_10;
                    *pointer_2 = amount_6;
                    *(pointer_1 - 1) = amount_8;
                    *pointer_1 = amount_7;
                    pointer_2 += 2;
                    pointer_1 -= 2;
                }
                fill_polygon(row_alpha, effect_shape_layer, 0.12, 1063747, buffer_1, 0x12u);
                ++value_4;
            }
        }
        for (j = 0; j != 9; ++j) {
            value_1 = menu_effects_data_2c5610[4 * j + 2];
            for (k = 0; k != value_1; ++k) {
                draw_effect_glyph(row_alpha, effect_shape_layer, (int64)buffer_2, k + menu_effects_data_2c5610[4 * j + 3],
                                  (double)(menu_effects_data_2c5610[4 * j] + 7 * k) * *(double *)vector_3.m128_u64 / 285.0 + 0.0,
                                  amount_2 * (double)menu_effects_data_2c5610[4 * j + 1] / 72.0 + 0.0, 1.0, 0.0);
                amount_2 = amount_15;
            }
        }
        for (m = 0; m != 13; ++m) {
            value_2 = menu_effects_data_2c5640[m];
            value_3 = 251;
            vector_2 = v_subpd((Vec128)v_punpckldq((Vec128)m, (Vec128)(*(int128 *)0x241070LL)), (Vec128)block_240b70);
            sine_2 = amount_2 * (v_haddpd(vector_2, vector_2).m128d_f64[0] * 4.4 + 10.0) / 72.0 + 0.0;
            while (value_2) {
                if ((value_2 & 0xF) != 0) {
                    draw_effect_glyph(row_alpha, effect_shape_layer, buffer_2, value_2,
                                      (double)value_3 * *(double *)vector_3.m128_u64 / 285.0 + 0.0, sine_2, 1.0, 0.0);
                    amount_2 = amount_15;
                }
                value_2 >>= 4;
                value_3 += 8;
            }
        }
        return set_line_style(row_alpha, effect_shape_layer, 0.0, 0.0, 0);
    }
    return result;
}

// ============================================================================
//  Particles
// ============================================================================

// Probably: ages, moves and writes the menu's own particles into game buffers.
void update_custom_particles(double amount_1) {
    int64 value_1, value_2, value_5, value_6, value_7, value_8, value_9, value_10, value_12, value_14, value_17, value_18, value_19,
        value_20;
    int64 value_21, value_22, value_23, value_24, value_25, value_28, value_29, value_30, value_31, value_32, value_33, value_34, value_36,
        i;
    int64 value_37, value_38, value_39, value_40, value_41, value_42, value_43, value_44, value_45, value_46, value_47, value_48, value_49,
        value_50;
    int64 value_51, value_52, value_53, value_54, value_55;
    int value_3, value_4, value_11, value_13, value_15, value_16, value_27, value_35, value_56;
    Vec128 vector_1, vector_2;
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7;
    uint64 value_26;
    uint32 *pointer_1;
    float *pointer_2;
    float *pointer_3;
    float *pointer_4;
    uint32 *pointer_5;
    char *effect_resource;
    char *effect_resource_2;
    uint32 buffer_1[176];
    uint32 *pointer_6;

    if (!(*(uint64 *)0x9200000800))
        return;
    amount_7 = *(float *)&amount_1;
    shift_particle_times(0.0);
    pointer_1 = (uint32 *)(*(uint64 *)GAME_C54EF98);
    if (*(float *)&amount_1 <= 0.0) {
        if ((*(uint64 *)GAME_C54EF98)) {
            value_24 = *(_QWORD *)((*(uint64 *)GAME_C54EF98));
            value_25 = (*(uint64 *)GAME_C54EF98) + 312LL;
            expire_particle_entries(0.0);
            *(uint32 *)((*(uint64 *)0x9200000800) + 29568LL) = 0;
            while (*(uint32 *)((*(uint64 *)0x9200000800) + 24580LL)) {
                --*(uint32 *)((*(uint64 *)0x9200000800) + 24580LL);
                *(uint32 *)(value_25 +
                            12LL * *(uint16 *)((*(uint64 *)0x9200000800) + 24LL * *(int *)((*(uint64 *)0x9200000800) + 24580LL) + 28104) +
                            8) = *(uint32 *)((*(uint64 *)0x9200000800) + 24LL * *(int *)((*(uint64 *)0x9200000800) + 24580LL) + 28124);
                *(uint32 *)(value_25 +
                            12LL * *(uint16 *)((*(uint64 *)0x9200000800) + 24LL * *(int *)((*(uint64 *)0x9200000800) + 24580LL) + 28104)) =
                    *(uint32 *)((*(uint64 *)0x9200000800) + 24LL * *(int *)((*(uint64 *)0x9200000800) + 24580LL) + 28116);
                *(uint32 *)(value_25 +
                            12LL * *(uint16 *)((*(uint64 *)0x9200000800) + 24LL * *(int *)((*(uint64 *)0x9200000800) + 24580LL) + 28104) +
                            4) = *(uint32 *)((*(uint64 *)0x9200000800) + 24LL * *(int *)((*(uint64 *)0x9200000800) + 24580LL) + 28120);
                *(uint64 *)(value_24 +
                            40LL * *(uint16 *)((*(uint64 *)0x9200000800) + 24LL * *(int *)((*(uint64 *)0x9200000800) + 24580LL) + 28106)) =
                    *(uint64 *)((*(uint64 *)0x9200000800) + 24LL * *(int *)((*(uint64 *)0x9200000800) + 24580LL) + 28108);
            }
            *(float *)&amount_1 = amount_7;
            while (*(uint32 *)((*(uint64 *)0x9200000800) + 24576LL)) {
                --*(uint32 *)((*(uint64 *)0x9200000800) + 24576LL);
                *(uint64 *)(value_24 +
                            40LL * *(uint16 *)((*(uint64 *)0x9200000800) + 2LL * *(int *)((*(uint64 *)0x9200000800) + 24576LL) + 24584)) =
                    *(uint64 *)((*(uint64 *)0x9200000800) + 8LL * *(int *)((*(uint64 *)0x9200000800) + 24576LL) + 25288);
            }
        } else {
            *(uint32 *)((*(uint64 *)0x9200000800) + 29568LL) = 0;
            *(uint32 *)((*(uint64 *)0x9200000800) + 24580LL) = 0;
            *(uint32 *)((*(uint64 *)0x9200000800) + 24576LL) = 0;
        }
        goto LABEL_76;
    }
    if (*(uint32 *)((*(uint64 *)0x9200000800) + 24576LL) != 0 || (*(uint64 *)GAME_C54EF98) == 0 ||
        *(uint16 *)((*(uint64 *)GAME_C54EF98) + 8LL) != 7216)
        goto LABEL_75;
    value_1 = *(_QWORD *)((*(uint64 *)GAME_C54EF98));
    value_2 = 0;
    value_48 = (*(uint64 *)GAME_C54EF98) + 312LL;
    value_53 = value_1;
    value_49 = value_1 + 28;
    value_50 = value_1 + 24;
    value_3 = 0;
    value_4 = 0;
    pointer_6 = (uint32 *)(*(uint64 *)GAME_C54EF98);
    while (1) {
        LOW32(value_55) = value_3;
        value_52 = value_4;
        if (value_2 == 4080)
            break;
        value_56 = value_4;
        value_54 = value_2;
        value_5 = LOW_INT16(pointer_1[3 * value_2 + 80]);
        value_6 = HIGH_INT16(pointer_1[3 * value_2 + 80]);
        value_47 = value_5;
        value_7 = value_6 + value_5;
        get_atlas_cell_coords(value_2, &value_51);
        vector_1 = (Vec128)0x4E6E6B28u;
        value_8 = 40 * value_6;
        value_9 = value_51;
        value_10 = value_6;
        value_11 = 0;
        value_12 = value_53 + 40 * value_6;
        value_13 = 0;
        while (value_10 < value_7) {
            vector_2 = (Vec128)AT(uint32, value_12, 24);
            if (vector_2.m128_f32[0] <= 0.28999999 || vector_2.m128_f32[0] >= 0.31) {
                if ((v_cmpltss((Vec128)0x3E9EB852u, vector_2).m128_u8[0] & v_cmpltss(vector_2, vector_1).m128_u8[0] & 1) == 0)
                    vector_2 = vector_1;
                vector_1 = vector_2;
            } else {
                value_13 = 1;
            }
            if (*(uint64 *)value_12 == value_51)
                value_11 = 1;
            ++value_10;
            value_12 += 40;
        }
        *(float *)&amount_1 = amount_7;
        value_3 = value_55;
        if (!(uint16)value_47 || value_11)
            goto LABEL_33;
        if (value_13)
            vector_1.m128_i32[0] = 1050253722;
        value_14 = value_6;
        pointer_2 = (float *)(value_49 + value_8);
        pointer_3 = (float *)(value_49 + value_8);
        value_15 = -1;
        while (vector_1.m128_f32[0] <= 3.0999999 && value_14 < value_7) {
            if (!*(uint8 *)pointer_3) {
                amount_2 = *(pointer_3 - 1);
                value_16 = value_15;
                if ((float)(vector_1.m128_f32[0] + 0.0099999998) > amount_2)
                    value_16 = value_14;
                if (amount_2 > (float)(vector_1.m128_f32[0] + -0.0099999998))
                    value_15 = value_16;
            }
            ++value_14;
            pointer_3 += 10;
        }
        if (value_15 >= 0) {
            if (*(int *)((*(uint64 *)0x9200000800) + 24576LL) <= 351) {
                if (value_13) {
                    while (value_6 < value_7 && value_3 <= 130) {
                        if (value_15 != value_6 && !*(uint8 *)pointer_2) {
                            amount_5 = *(pointer_2 - 1);
                            if (amount_5 > 0.29499999 && amount_5 < 0.30500001) {
                                value_19 = value_3++;
                                *((uint16 *)&buffer_1[72] + value_19) = value_6;
                            }
                        }
                        ++value_6;
                        pointer_2 += 10;
                    }
                    LOW32(value_55) = value_3;
                }
                value_20 = 40LL * (uint32)value_15;
                *(uint16 *)((*(uint64 *)0x9200000800) + 2LL * *(int *)((*(uint64 *)0x9200000800) + 24576LL) + 24584) = value_15;
                value_21 = (*(uint64 *)0x9200000800);
                value_22 = value_53;
                value_23 = *(int *)((*(uint64 *)0x9200000800) + 24576LL);
                *(uint32 *)((*(uint64 *)0x9200000800) + 24576LL) = value_23 + 1;
                memcpy((uint128 *)(value_21 + 8 * value_23 + 25288), (char *)(value_22 + value_20), 8u);
                AT(uint64, value_22, value_20) = value_9;
                *(float *)&amount_1 = amount_7;
                pointer_1 = pointer_6;
                value_3 = value_55;
            } else {
            LABEL_33:
                pointer_1 = pointer_6;
            }
            value_17 = value_54;
            value_4 = value_56;
            goto LABEL_35;
        }
        amount_3 = -1000000000.0;
        pointer_4 = (float *)(value_50 + value_8);
        value_17 = value_54;
        value_4 = value_56;
        while (value_6 < value_7) {
            amount_4 = *pointer_4;
            ++value_6;
            pointer_4 += 10;
            amount_3 = maxf(amount_4, amount_3);
        }
        if (value_56 < 70) {
            value_18 = value_52;
            value_4 = value_56 + 1;
            *((uint16 *)&buffer_1[140] + value_52) = value_54;
            *(float *)&buffer_1[value_18] = amount_3;
        }
        pointer_1 = pointer_6;
    LABEL_35:
        value_2 = value_17 + 1;
    }
    pointer_5 = pointer_1 + 80;
    value_26 = 0;
    value_27 = 0;
    while (1) {
        value_28 = value_27;
        if (value_26 > 0xFEF || value_27 >= value_3 || *(int *)((*(uint64 *)0x9200000800) + 24580LL) >= 61)
            break;
        if (!*(uint16 *)pointer_5) {
            value_29 = *((uint16 *)&buffer_1[72] + value_27);
            LOW32(value_54) = value_27 + 1;
            get_atlas_cell_coords(value_26, &value_51);
            *(uint16 *)((*(uint64 *)0x9200000800) + 24LL * *(int *)((*(uint64 *)0x9200000800) + 24580LL) + 28104) = value_26;
            *(uint16 *)((*(uint64 *)0x9200000800) + 24LL * *(int *)((*(uint64 *)0x9200000800) + 24580LL) + 28106) = value_29;
            value_30 = (*(uint64 *)0x9200000800);
            value_31 = 24LL * *(int *)((*(uint64 *)0x9200000800) + 24580LL);
            *(uint32 *)((*(uint64 *)0x9200000800) + value_31 + 28124) = *pointer_5;
            *(uint64 *)(value_30 + value_31 + 28116) = *((uint64 *)pointer_5 - 1);
            value_32 = (*(uint64 *)0x9200000800);
            pointer_6 = pointer_5;
            value_33 = value_53;
            value_34 = *(int *)((*(uint64 *)0x9200000800) + 24580LL);
            *(uint32 *)((*(uint64 *)0x9200000800) + 24580LL) = value_34 + 1;
            memcpy((uint128 *)(value_32 + 24 * value_34 + 28108), (char *)(value_33 + 40 * value_29), 8u);
            value_27 = value_54;
            value_3 = value_55;
            *(float *)&amount_1 = amount_7;
            *(uint64 *)(value_33 + 40 * value_29) = value_51;
            value_35 = *(uint32 *)(value_33 + 40 * value_29 + 24);
            pointer_5 = pointer_6;
            *(pointer_6 - 1) = value_35;
            *(pointer_5 - 2) = value_35;
            *pointer_5 = ((uint32)value_29 << 16) + 1;
        }
        ++value_26;
        pointer_5 += 3;
    }
    value_36 = value_3;
    for (i = 0; i < value_52 && value_28 + i < value_36; ++i) {
        amount_6 = *(float *)&buffer_1[i];
        *(uint128 *)&amount_1 = 0xC53B8000;
        if (amount_6 >= -3000.0) {
            *(uint128 *)&amount_1 = 0x453B8000u;
            if (amount_6 <= 3000.0)
                *(uint128 *)&amount_1 = (uint32)buffer_1[i];
        }
        value_37 = *((uint16 *)&buffer_1[140] + i);
        value_38 = *((uint16 *)&buffer_1[72] + value_28 + i);
        *(uint16 *)((*(uint64 *)0x9200000800) + 28LL * *(int *)((*(uint64 *)0x9200000800) + 29568LL) + 29572) = value_37;
        value_37 *= 12;
        *(uint16 *)((*(uint64 *)0x9200000800) + 28LL * *(int *)((*(uint64 *)0x9200000800) + 29568LL) + 29574) = value_38;
        *(uint16 *)((*(uint64 *)0x9200000800) + 28LL * *(int *)((*(uint64 *)0x9200000800) + 29568LL) + 29596) =
            (int)(float)((float)(*(float *)&amount_1 * 10.0) +
                         AS_FLOAT(v_cmpltss((Vec128)0, *(Vec128 *)&amount_1).m128_u32[0] & 0x3F7D70A4));
        value_39 = (*(uint64 *)0x9200000800);
        value_40 = value_48;
        value_41 = 28LL * *(int *)((*(uint64 *)0x9200000800) + 29568LL);
        *(uint32 *)((*(uint64 *)0x9200000800) + value_41 + 29592) = *(uint32 *)(value_48 + value_37 + 8);
        *(uint64 *)(value_39 + value_41 + 29584) = AT(uint64, value_40, value_37);
        *(uint8 *)((*(uint64 *)0x9200000800) + 28LL * *(int *)((*(uint64 *)0x9200000800) + 29568LL) + 29598) = 0;
        value_42 = (*(uint64 *)0x9200000800);
        value_43 = *(int *)((*(uint64 *)0x9200000800) + 29568LL);
        *(uint32 *)((*(uint64 *)0x9200000800) + 29568LL) = value_43 + 1;
        memcpy((uint128 *)(value_42 + 28 * value_43 + 29576), (char *)(value_53 + 40 * value_38), 8u);
        *(float *)&amount_1 = amount_7;
    }
LABEL_75:
    expire_particle_entries(*(float *)&amount_1);
    *(float *)&amount_1 = amount_7;
LABEL_76:
    if (*(uint32 *)((*(uint64 *)0x9200000800) + 31532LL) == *(float *)&amount_1 > 0.0)
        goto LABEL_88;
    value_44 = 6976;
    LOW32(value_52) = *(float *)&amount_1 > 0.0;
    LOW8(value_53) = *(float *)&amount_1 <= 0.0;
    value_45 = 0;
    while (2) {
        if (value_45 != 2) {
            value_55 = value_44;
            effect_resource = (char *)find_effect_resource((int)value_45 + 1, 0.0);
            effect_resource_2 = (char *)find_effect_resource((int)value_45 + 1, 1.0);
            if (effect_resource_2 != 0 && *(float *)&amount_1 > 0.0 && effect_resource != 0) {
                value_46 = value_55;
                memcpy((uint128 *)((*(uint64 *)0x9200000800) + value_55 + 24576), effect_resource, 0x20u);
                *(uint64 *)((*(uint64 *)0x9200000800) + 8 * value_45 + 31536) = effect_resource;
                memcpy(effect_resource, effect_resource_2, 0x20u);
                *(float *)&amount_1 = amount_7;
            LABEL_86:
                ++value_45;
                value_44 = value_46 + 32;
                continue;
            }
            if (((uint8)value_53 & (effect_resource != 0)) == 1) {
                *(float *)&amount_1 = amount_7;
                value_46 = value_55;
                if (effect_resource == *(char **)((*(uint64 *)0x9200000800) + 8 * value_45 + 31536)) {
                    memcpy(effect_resource, (char *)((*(uint64 *)0x9200000800) + value_55 + 24576), 0x20u);
                    *(float *)&amount_1 = amount_7;
                }
            } else {
                *(float *)&amount_1 = amount_7;
                value_46 = value_55;
                if (amount_7 > 0.0)
                    goto LABEL_86;
            }
            *(uint64 *)((*(uint64 *)0x9200000800) + 8 * value_45 + 31536) = 0;
            goto LABEL_86;
        }
        break;
    }
    *(uint32 *)((*(uint64 *)0x9200000800) + 31532LL) = value_52;
LABEL_88:
    shift_particle_times(*(float *)&amount_1);
    (*(uint64 *)GAME_E08B864) = 0;
}

// Moves the timestamps of the game's particle entries by a time difference.
int64 shift_particle_times(float amount_1) {
    int64 result, value_1, value_2, value_3, value_4, i, j;
    Vec128 vector_1;

    result = 0x9200000800LL;
    value_1 = (*(uint64 *)GAME_C54EF98);
    if ((*(uint64 *)GAME_C54EF98)) {
        vector_1.m128_f32[0] = amount_1 - *(float *)((*(uint64 *)0x9200000800) + 31616LL);
        if (vector_1.m128_f32[0] != 0.0) {
            value_2 = *(uint16 *)((*(uint64 *)GAME_C54EF98) + 8LL);
            if ((uint16)value_2 <= *(uint16 *)((*(uint64 *)GAME_C54EF98) + 10LL)) {
                value_3 = *(_QWORD *)((*(uint64 *)GAME_C54EF98));
                value_4 = 40 * value_2;
                for (i = 0; value_4 != i; i += 40)
                    *(float *)(value_3 + i + 24) = vector_1.m128_f32[0] + *(float *)(value_3 + i + 24);
                vector_1.m128_i32[1] = vector_1.m128_i32[0];
                vector_1.m128_i32[2] = vector_1.m128_i32[0];
                vector_1.m128_i32[3] = vector_1.m128_i32[0];
                for (j = 0; j != 48960; j += 12) {
                    if (*(int16 *)(value_1 + j + 320) > 0)
                        *(uint64 *)(value_1 + j + 312) = v_addps(vector_1, (Vec128) * (uint64 *)(value_1 + j + 312)).m128_u64[0];
                }
                result = (*(uint64 *)0x9200000800);
                *(float *)((*(uint64 *)0x9200000800) + 31616LL) = amount_1;
            }
        }
    }
    return result;
}

// Probably: advances each particle group and writes its draw entries.
void expire_particle_entries(float amount_1) {
    float amount_2, amount_3, amount_4, amount_5;
    int64 value_1, value_2, value_3, value_5, value_7, value_9, value_11, value_12, value_13, value_14;
    uint64 value_4;
    int value_6, value_8;
    char value_10;
    char *text_1;

    if ((*(uint64 *)GAME_C54EF98)) {
        amount_2 = amount_1 + 0.30000001;
        value_1 = *(_QWORD *)((*(uint64 *)GAME_C54EF98));
        value_2 = (*(uint64 *)GAME_C54EF98) + 312LL;
        value_3 = 5022;
        value_4 = 0;
        amount_4 = amount_1;
        value_14 = value_1;
        amount_5 = amount_1 + 0.30000001;
        while (1) {
            if ((int64)value_4 >= *(int *)((*(uint64 *)0x9200000800) + 29568LL) || value_4 > 0x45)
                return;
            value_5 = (*(uint64 *)0x9200000800) + 24576LL;
            if (amount_1 <= 0.0)
                break;
            amount_3 = (float)(0.1 * (float)*(int16 *)(value_5 + value_3 - 2)) + 0.050000001;
            if (AT(uint8, value_5, value_3) == amount_2 >= amount_3)
                goto LABEL_14;
            if (amount_2 < amount_3) {
                text_1 = (char *)((*(uint64 *)0x9200000800) + 28 * value_4 + 29598);
            LABEL_12:
                value_11 = 12LL * *(uint16 *)(value_5 + value_3 - 26);
                *(uint32 *)(value_2 + value_11 + 8) = *(uint32 *)(value_5 + value_3 - 6);
                AT(uint64, value_2, value_11) = *(uint64 *)(value_5 + value_3 - 14);
                *(uint64 *)(value_1 + 40LL * *(uint16 *)(value_5 + value_3 - 24)) = *(uint64 *)(value_5 + value_3 - 22);
                value_10 = 0;
                goto LABEL_13;
            }
            value_6 = *(uint16 *)(value_5 + value_3 - 26);
            text_1 = (char *)(value_5 + value_3);
            value_13 = *(uint16 *)(value_5 + value_3 - 26);
            get_atlas_cell_coords(value_6, &value_12);
            value_7 = *(uint16 *)(value_5 + value_3 - 24);
            value_1 = value_14;
            amount_2 = amount_5;
            amount_1 = amount_4;
            *(uint64 *)(value_14 + 40 * value_7) = value_12;
            value_8 = *(uint32 *)(value_1 + 40 * value_7 + 24);
            value_9 = 12 * value_13;
            *(uint32 *)(value_2 + value_9 + 4) = value_8;
            AT(uint32, value_2, value_9) = value_8;
            *(uint32 *)(value_2 + value_9 + 8) = ((uint32)value_7 << 16) + 1;
            value_10 = 1;
        LABEL_13:
            *text_1 = value_10;
        LABEL_14:
            ++value_4;
            value_3 += 28;
        }
        if (!AT(uint8, value_5, value_3))
            goto LABEL_14;
        text_1 = (char *)(value_5 + value_3);
        goto LABEL_12;
    }
}

// Computes the texture coordinates of a cell in a 68-wide atlas.
int64 get_atlas_cell_coords(int arg_1, uint64 *pointer_1) {
    Vec128 vector_1, vector_2;
    int64 result;

    vector_1.m128i_i64[1] = 68;
    vector_1.m128i_i64[0] = (uint32)(arg_1 >> 31);
    vector_1.m128i_i32[0] = arg_1 % 68;
    result = (uint32)(arg_1 / 68);
    vector_2.m128i_i32[0] = v_psllw(v_pinsrw((Vec128)(uint32)result, vector_1, 1), 9).m128i_u32[0];
    vector_2.m128i_i32[1] = vector_2.m128i_i32[0];
    vector_2.m128i_i32[2] = vector_2.m128i_i32[0];
    vector_2.m128i_i32[3] = vector_2.m128i_i32[0];
    *pointer_1 = v_paddw(vector_2, (Vec128)menu_effects_block_242370).m128i_u64[0];
    return result;
}

// Maintains the started particle effects and starts new ones.
int64 update_spawned_particle_effects() {
    int64 alive_player_target, entity, entity_2, entity_3, text, current_online_effect_callback, entity_4, entity_extension, value_5,
        value_7, value_9, entity_extension_2, value_10, is_valid_2;
    int64 value_13, value_14, i, effect_color_index_2, alive_player_target_2, value_17, j, value_18, value_19, value_20, entity_5,
        stored_entity_handle, validate_effect_target_2, value_24;
    int64 current_particle_effect_mode, value_28, current_tornado_effect_state_2, alive_player_target_3, effect_target_entity, value_37,
        value_44, value_48, value_51, result, value_55, value_56, value_57, value_58;
    int64 game_global_pointer, game_global_pointer_2, alive_player_target_4, entity_extension_5, entity_6, game_global_pointer_3, value_62;
    int value_1, is_entity_vehicle_2, current_vehicle_secondary_color_value, theme_color, value_2, value_4, value_6, is_valid, memcmp_2,
        is_valid_3, value_15, does_particle_exist_2, value_22, current_particle_effect_count;
    int current_particle_effect_count_2, value_30, value_31, value_32, value_33, value_34, entity_extension_3, value_36, value_38, value_39,
        value_40, value_41, value_42, value_43;
    int value_46, protagonist_index, value_47, theme_color_2, current_particle_color_mode, value_54;
    uint64 value_3, value_11, effect_color_index, value_16, value_23, value_25, k, value_60, value_63;
    uint32 value_8, value_21, value_26, value_29, value_49, value_50, value_52, value_53, value_59, value_61;
    bool value_12;
    char value_27;
    float amount_1;
    int64 value_35, value_45;
    int entity_extension_4;
    int128 wide_1, job_entity, wide_2;
    Vec128 vector_1;
    Vec256 vector_2, vector_3;
    uint64 *pointer_1;
    uint64 *pointer_2;
    uint32 *current_tornado_effect_state;
    uint32 *current_tornado_effect_state_3;
    uint32 **pointer_3;
    int *pointer_4;
    uint8 *text_2;
    uint64 *pointer_5;

    job_entity = 0u;
    memset(&vector_3, 0, sizeof(vector_3));
    memset(&vector_2, 0, sizeof(vector_2));
    alive_player_target = get_alive_player_target(&job_entity);
    value_1 = AT(uint32, tornado_effect_state, 832);
    if (value_1 && (uint32)(menu_frame_counter - value_1) >= 0xD) {
        AT(uint32, tornado_effect_state, 832) = 0;
        pending_ped_effect_action = 5;
    }
    alive_player_target_4 = alive_player_target;
    if (alive_player_target && (get_ped_vehicle(&job_entity, &vector_3), (entity = get_entity_from_handle(&vector_3)) != 0)) {
        entity_2 = entity;
        is_entity_vehicle_2 = is_entity_vehicle(entity);
        entity_3 = 0;
        if (is_entity_vehicle_2)
            entity_3 = entity_2;
        entity_6 = entity_3;
    } else {
        entity_6 = 0;
    }
    current_vehicle_secondary_color_value = vehicle_secondary_color_value;
    LOW32(wide_2) = 0;
    text = 2;
    theme_color = get_theme_color(2, vehicle_secondary_color_value == 12, (int *)&wide_2);
    if (integrity_block_frame || theme_color == 0 && (uint32)(current_vehicle_secondary_color_value - 1) >= 0xB)
        goto LABEL_23;
    if ((*(uint64 *)0x9200000834) >= 0 && (*(uint64 *)0x9200000E60) >= 0) {
        if (current_vehicle_secondary_color_value) {
            vehicle_secondary_color_value = 0;
            ++game_native_call_count;
            text = (int64)translate_text("Needs loader update");
            set_game_text_translated(text);
        }
    LABEL_23:
        if (integrity_block_frame)
            current_online_effect_callback = 0;
        else
            current_online_effect_callback = online_effect_callback;
        goto LABEL_26;
    }
    if (!entity_6)
        goto LABEL_23;
    if (*(uint128 *)vector_3.m256_f32 == 0)
        goto LABEL_23;
    if (AT(uint8, entity_6, 48) != 2)
        goto LABEL_23;
    text = AT(uint32, entity_6, 156);
    if ((AT(uint32, entity_6, 156) & 0x3E0000) != 0x40000)
        goto LABEL_23;
    if (theme_color) {
        current_online_effect_callback = pack_argb_with_value(text, wide_2);
        goto LABEL_26;
    }
    current_online_effect_callback = get_packed_glow_color(text, current_vehicle_secondary_color_value);
    if (!current_online_effect_callback)
        goto LABEL_23;
LABEL_26:
    if ((*(uint64 *)0x9200000834) < 0) {
        if (current_online_effect_callback | menu_effects_long_2f52e0) {
            value_2 = (*(uint64 *)GAME_EB94B10);
            if ((*(uint64 *)GAME_EB94B10) <= 0 &&
                value_2 ==
                    atomic_compare_exchange((volatile int32 *)GAME_EB94B10, (*(uint64 *)GAME_EB94B10) - 1, (*(uint64 *)GAME_EB94B10))) {
                game_global_pointer_3 = read_game_global_pointer(GAME_EB94AE0);
                game_global_pointer = read_game_global_pointer(GAME_EB7DFA0);
                game_global_pointer_2 = read_game_global_pointer(GAME_EB7DFB8);
                if (current_online_effect_callback && (entity_4 = get_entity_by_script_index(current_online_effect_callback)) != 0)
                    entity_extension = get_entity_extension(entity_4, 0x32u);
                else
                    entity_extension = 0;
                text = game_global_pointer_3;
                entity_extension_5 = entity_extension;
                if (game_global_pointer_3 != 0 && game_global_pointer != 0 && game_global_pointer_2 != 0)
                    value_3 = (*(uint64 *)GAME_EB94AD8);
                else
                    value_3 = 0;
                value_4 = menu_effects_long_2f52e0;
                value_5 = 0;
                value_63 = value_3;
                value_62 = menu_effects_long_2f52e0;
                while (value_5 != value_3) {
                    value_6 = *(uint32 *)(text + 32 * value_5);
                    if (value_6 == (uint32)current_online_effect_callback || value_6 == value_4) {
                        pointer_1 = (uint64 *)(text + 32 * value_5);
                        if (pointer_1[2] <= 5u) {
                            value_7 = pointer_1[3];
                            is_valid = is_valid_pointer(value_7);
                            value_4 = value_62;
                            value_3 = value_63;
                            text = game_global_pointer_3;
                            if (is_valid) {
                                value_8 = AT(uint32, value_7, 24);
                                if ((uint16)value_8 < 0x200u && value_8 >= 0x10000 &&
                                    HIGH16(value_8) == *(uint16 *)(game_global_pointer + 2LL * (uint16)value_8)) {
                                    value_9 = 4256LL * (uint16)value_8;
                                    unpack_color_to_floats(value_62, &wide_1);
                                    value_4 = value_62;
                                    pointer_2 = (uint64 *)(game_global_pointer_2 + value_9 + 768);
                                    if (value_62 != current_online_effect_callback && value_6 == (uint32)value_62) {
                                        memcmp_2 = memcmp(pointer_2, &wide_1, 0x10u);
                                        value_4 = value_62;
                                        if (!memcmp_2) {
                                            unpack_color_to_floats(0, pointer_2);
                                            value_4 = value_62;
                                        }
                                    }
                                    text = game_global_pointer_3;
                                    value_3 = value_63;
                                    pointer_5 = pointer_2;
                                    if (value_6 == (uint32)current_online_effect_callback) {
                                        entity_extension_2 = entity_extension_5;
                                        value_10 = pointer_1[1];
                                        is_valid_2 =
                                            (uint32)is_valid_pointer(entity_extension_5) ? AT(uint64, entity_extension_2, 152) : 0LL;
                                        is_valid_3 = is_valid_pointer(is_valid_2);
                                        text = game_global_pointer_3;
                                        value_3 = value_63;
                                        value_4 = value_62;
                                        if (is_valid_3) {
                                            value_11 = 0;
                                            while (value_11 != 22 && value_11 < AT(uint32, entity_extension_5, 148)) {
                                                value_12 = *(uint64 *)(is_valid_2 + 8 * value_11++) == value_10;
                                                if (value_12) {
                                                    unpack_color_to_floats(current_online_effect_callback, pointer_5);
                                                    value_4 = value_62;
                                                    value_3 = value_63;
                                                    text = game_global_pointer_3;
                                                    break;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                    ++value_5;
                }
                atomic_increment((volatile int32 *)GAME_EB94B10);
                menu_effects_long_2f52e0 = current_online_effect_callback;
            }
        }
    } else if ((*(uint64 *)0x9200000E58) != current_online_effect_callback) {
        (*(uint64 *)0x9200000E58) = current_online_effect_callback;
    }
    update_burnout_tuning();
    value_13 = game_2CD14D0(text);
    value_14 = 248;
    for (i = 0; i != 32; ++i) {
        value_15 = AT(uint32, tornado_effect_state, value_14);
        if (value_15 > 0) {
            if (value_13 && *(uint64 *)(tornado_effect_state + value_14 - 8) == value_13) {
                set_particle_flag(value_15);
                AT(uint32, tornado_effect_state, value_14) = 0;
                does_particle_exist_2 = does_particle_exist(value_15);
                write_log_line("fx pend h %d removed by its script, exists after %d", value_15, does_particle_exist_2);
            } else if (30 * ((menu_frame_counter + (int)i) / 0x1Eu) - menu_frame_counter == (uint32)i &&
                       !(uint32)does_particle_exist(value_15)) {
                AT(uint32, tornado_effect_state, value_14) = 0;
                write_log_line("fx pend h %d gone (owner script ended)", value_15);
            }
        }
        value_14 += 16;
    }
    effect_color_index = (uint32)resolve_effect_color_index(7, effect_color_choice);
    effect_color_index_2 = (uint32)resolve_effect_color_index(8, particle_color_choice);
    value_63 = effect_color_index << 56;
    alive_player_target_2 = alive_player_target_4;
    if (alive_player_target_4 && is_particle_switch_three_on)
        value_16 = value_63 ^ alive_player_target_4 ^ ((uint64)(uint32)is_particle_switch_three_on << 40);
    else
        value_16 = 0;
    *(float *)&game_global_pointer_3 = (float)particle_effect_scale_tenths * 0.1;
    if (load_effect_assets(0, value_16, particle_effect_scale_tenths))
        AT(uint32, tornado_effect_state, 16) = start_particle_effect(1, data_27d3d0[is_particle_switch_three_on - 1], 3082165970LL,
                                                                     &job_entity, 0, 0, *(float *)&game_global_pointer_3);
    entity_extension_5 = effect_color_index_2;
    if (alive_player_target_2) {
        value_17 = 0;
        if (is_particle_switch_two_on)
            value_17 = alive_player_target_2 ^ value_63;
    } else {
        value_17 = 0;
    }
    if (load_effect_assets(1, value_17, particle_effect_scale_tenths)) {
        for (j = 0; j != 3; ++j)
            *(uint32 *)(tornado_effect_state + j * 4 + 56) =
                start_particle_effect(1, 1690834266, 3082165970LL, &job_entity, data_27a0f0[j], 0, *(float *)&game_global_pointer_3);
    }
    value_62 = effect_color_index;
    value_18 = 1;
    if (!is_particle_switch_two_on)
        value_18 = (uint32)int_2f4b78;
    value_19 = 0;
    if ((uint32)value_18)
        value_19 = value_63 ^ entity_6 ^ (value_18 << 40);
    if (!entity_6)
        value_19 = 0;
    AT(uint32, tornado_effect_state, 792) = entity_6 != 0;
    if (load_effect_assets(2, value_19, particle_effect_scale_tenths)) {
        value_20 = 0;
        value_21 = data_27d3d0[(int)value_18 - 1];
        while (value_20 != 16) {
            *(uint32 *)(tornado_effect_state + value_20 + 96) =
                start_particle_effect(1, value_21, 3082165970LL, (int128 *)&vector_3,
                                      *(uint32 *)((char *)&menu_effects_data_241e90 + value_20), 0, *(float *)&game_global_pointer_3);
            value_20 += 4;
        }
    }
    wide_2 = 0u;
    if (is_particle_switch_five_on || effect_target_mode == 1)
        record_effect_frame();
    value_22 = value_62;
    if (!alive_player_target_4) {
        entity_5 = entity_6;
    LABEL_111:
        value_23 = 0;
        goto LABEL_112;
    }
    entity_5 = entity_6;
    if (!is_particle_switch_five_on)
        goto LABEL_111;
    value_23 = 0;
    stored_entity_handle = load_stored_entity_handle((int64 *)&wide_2, 0);
    validate_effect_target_2 = validate_effect_target(stored_entity_handle);
    if (!validate_effect_target_2)
        goto LABEL_112;
    value_23 = value_63 ^ validate_effect_target_2 ^ ((uint64)(uint32)is_particle_switch_five_on << 40);
    if (!value_23)
        goto LABEL_111;
    value_24 = AT(uint64, tornado_effect_state, 120);
    if (value_24 && value_23 != value_24 && (menu_frame_counter + 3) % 0x1Eu)
        value_23 = AT(uint64, tornado_effect_state, 120);
LABEL_112:
    if (load_effect_assets(3, value_23, particle_effect_scale_tenths))
        AT(uint32, tornado_effect_state, 136) = start_particle_effect(1, data_27d3d0[is_particle_switch_five_on - 1], 3082165970LL, &wide_2,
                                                                      0, 0, *(float *)&game_global_pointer_3);
    if (entity_5 && is_particle_switch_four_on)
        value_25 = value_63 ^ entity_5 ^ ((uint64)(uint32)is_particle_switch_four_on << 40);
    else
        value_25 = 0;
    if (load_effect_assets(4, value_25, particle_effect_scale_tenths))
        AT(uint32, tornado_effect_state, 176) = start_particle_effect(1, data_27d3d0[is_particle_switch_four_on - 1], 3082165970LL,
                                                                      (int128 *)&vector_3, 0, 0, *(float *)&game_global_pointer_3);
    current_particle_effect_mode = 0;
    if (entity_5) {
        current_particle_effect_count = 2;
        if (particle_effect_mode > 0 && particle_effect_mode <= 4)
            current_particle_effect_mode = (uint32)particle_effect_mode;
    } else {
        current_particle_effect_count = 2;
    }
    if (is_menu_open)
        LOW8(value_26) = 0;
    else
        value_26 = ((uint32)pressed_pad_buttons >> 9) & 1;
    value_27 = 1;
    if ((uint32)current_particle_effect_mode != 2 && (uint32)current_particle_effect_mode != 4) {
        value_27 = value_26;
        if ((uint32)current_particle_effect_mode != 3)
            value_27 = 0;
    }
    if (particle_effect_count >= 2) {
        if (particle_effect_count <= 10)
            current_particle_effect_count = particle_effect_count;
        else
            current_particle_effect_count = 10;
    }
    value_28 = 0;
    if (value_27)
        value_28 = (current_particle_effect_mode << 40) ^ entity_5 ^ (entity_extension_5 << 56);
    *(float *)&value_63 = (float)current_particle_effect_count * 0.1;
    current_particle_effect_count_2 = current_particle_effect_count;
    if (load_effect_assets(5, value_28, current_particle_effect_count)) {
        current_tornado_effect_state = (uint32 *)tornado_effect_state;
        value_29 = menu_effects_data_242540[(int)current_particle_effect_mode - 1];
        start_effect_on_body_bones(1u, value_29, &vector_3, (uint32 *)(tornado_effect_state + 216), *(float *)&value_63);
        value_30 = current_tornado_effect_state[54];
        value_31 = current_tornado_effect_state[55];
        value_32 = current_tornado_effect_state[56];
        value_33 = current_tornado_effect_state[57];
        value_22 = value_62;
        write_log_line("fx5 start fx %x h %d %d %d %d scale %d col %d owner %x", value_29, value_30, value_31, value_32, value_33,
                       current_particle_effect_count_2, particle_color_choice, AT(uint64, tornado_effect_state, 208));
    }
    LOW32(value_62) = current_particle_effect_count_2;
    if (!((menu_effects_int_2f52d4 == 0) | ((uint32)current_particle_effect_mode != 1) | value_26 & 1)) {
        wide_1 = *(uint128 *)vector_3.m256_f32;
        vector_1.m128i_i64[0] = 0;
        call_native_guarded(NATIVE_GET_ENTITY_SPEED_VECTOR, &wide_1, 3u, &vector_2);
        value_34 = value_22;
        if ((float)((float)(vector_2.m256_f32[0] * vector_2.m256_f32[0]) + (float)(vector_2.m256_f32[1] * vector_2.m256_f32[1])) > 121.0) {
            particle_retry_count = 3;
            particle_last_started_at = menu_frame_counter - 99;
            write_log_line("fx5 pops col %d scale %d", particle_color_choice, value_62);
        }
        amount_1 = *(float *)&value_63;
        goto LABEL_146;
    }
    amount_1 = *(float *)&value_63;
    value_34 = value_22;
    if ((uint32)current_particle_effect_mode == 1) {
    LABEL_146:
        entity_extension_3 = entity_extension_5;
        if (particle_retry_count && menu_frame_counter - particle_last_started_at >= 3 * (uint32)(is_frame_rate_high != 0) + 3) {
            --particle_retry_count;
            particle_last_started_at = menu_frame_counter;
            start_effect_on_body_bones(0, 0x2EF70754u, &vector_3, 0, amount_1);
        }
        goto LABEL_149;
    }
    particle_retry_count = 0;
    entity_extension_3 = entity_extension_5;
LABEL_149:
    menu_effects_int_2f52d4 = (uint8)value_26;
    if ((value_34 >= 6 || entity_extension_3 >= 6) && !(menu_frame_counter % (3 * (uint32)(is_frame_rate_high != 0) + 3))) {
        value_48 = 740;
        for (k = 0; k != 32; ++k) {
            entity_extension_4 = entity_extension_3;
            if ((uint32)k >> 2 != 5) {
                if (k < 0x18 || (entity_extension_4 = 0, effect_color_choice >= 6))
                    entity_extension_4 = value_34;
            }
            pointer_4 = (int *)(tornado_effect_state + 40LL * ((uint32)k >> 2) + 4 * (k & 3) + 16);
            if (k >= 0x18)
                pointer_4 = (int *)(value_48 + tornado_effect_state);
            if (entity_extension_4 < 6)
                entity_extension_4 = 0;
            set_looped_effect_color(*pointer_4, entity_extension_4);
            value_48 += 4;
        }
    }
    current_tornado_effect_state_2 = tornado_effect_state;
    if (AT(uint32, tornado_effect_state, 800)) {
        update_effect_asset_states();
        current_tornado_effect_state_2 = tornado_effect_state;
    }
    alive_player_target_3 = alive_player_target_4;
    if (int_2f4b88 && menu_frame_counter - AT(uint32, current_tornado_effect_state_2, 824) >=
                          menu_effects_int_2cb600 * (3 * (uint32)(is_frame_rate_high != 0) + 3)) {
        AT(uint32, current_tornado_effect_state_2, 824) = menu_frame_counter;
        effect_target_entity = get_effect_target_entity(&wide_1);
        if (effect_target_entity) {
            start_particle_effect(0, data_27d380[2 * particle_effect_choice], data_27d380[2 * particle_effect_choice + 1], &wide_1,
                                  data_27a0f0[int_2f4c74], 0, *(float *)&game_global_pointer_3);
        } else if (alive_player_target_3 && effect_target_mode && !AT(uint32, tornado_effect_state, 804)) {
            text_2 = translate_text(pointer_2253a0[effect_target_mode == 2]);
            set_game_text_translated(text_2);
        }
        current_tornado_effect_state_2 = tornado_effect_state;
        AT(uint32, tornado_effect_state, 804) = effect_target_entity == 0;
    }
    if (AT(uint32, current_tornado_effect_state_2, 768) &&
        get_entity_from_handle((uint64 *)(current_tornado_effect_state_2 + 752)) != alive_player_target_3)
        set_entity_hidden_for_effect((int128 *)(tornado_effect_state + 752), 0);
    if (alive_player_target_3) {
        value_35 = 1;
        if (is_particle_switch_three_on != 1 && is_particle_switch_three_on != 7)
            value_35 = is_particle_switch_two_on != 0;
        set_entity_hidden_for_effect(&job_entity, value_35);
    }
    value_36 = 31;
    if (!int_2f4b60)
        value_36 = 0;
    current_tornado_effect_state_3 = (uint32 *)tornado_effect_state;
    pointer_3 = (uint32 **)&menu_effects_pointer_2253c0;
    value_37 = 0;
    value_38 = value_36 ^ AT(uint32, tornado_effect_state, 816);
    value_39 = 1;
    while (value_37 != 5) {
        value_40 = current_tornado_effect_state_3[203];
        value_41 = 1 << value_37;
        if (_bittest(&value_40, value_37) && !**pointer_3) {
            value_40 &= ~value_41;
            current_tornado_effect_state_3[203] = value_40;
        }
        if ((value_38 & value_41) != 0) {
            if ((value_36 & value_41) != 0) {
                if (**pointer_3)
                    goto LABEL_180;
                **pointer_3 = 1;
                value_42 = current_tornado_effect_state_3[203] | value_41;
            } else {
                if ((value_41 & value_40) == 0)
                    goto LABEL_180;
                **pointer_3 = 0;
                value_42 = current_tornado_effect_state_3[203] & ~value_41;
            }
            current_tornado_effect_state_3[203] = value_42;
        }
    LABEL_180:
        ++value_37;
        ++pointer_3;
    }
    current_tornado_effect_state_3[204] = value_36;
    value_43 = current_tornado_effect_state_3[194];
    if (value_43) {
        if (selected_chaos_effect && selected_chaos_effect != -2041189695) {
            current_tornado_effect_state_3[194] = 0;
            value_43 = 0;
            is_weapon_particle_effect_on = 0;
        }
    } else {
        value_43 = 0;
    }
    if (value_43 != (is_weapon_particle_effect_on != 0)) {
        if (is_weapon_particle_effect_on)
            value_39 = -2041189695;
        current_tornado_effect_state_3[194] = is_weapon_particle_effect_on != 0;
        selected_chaos_effect = value_39;
    }
    if (current_tornado_effect_state_3[195] != (is_particle_option_attached != 0) && alive_player_target_3 && !(uint32)outfit_apply_stage) {
        value_44 = AT(uint64, alive_player_target_3, 32);
        value_12 = is_particle_option_attached == 0;
        value_45 = is_particle_option_attached != 0;
        current_tornado_effect_state_3[195] = value_45;
        value_46 = 1155669136;
        is_weapon_particle_effect_on = value_45;
        if (!value_12)
            goto LABEL_194;
        if (!integrity_block_frame) {
            value_46 = 0;
        LABEL_194:
            chosen_variant_value = value_46;
            protagonist_index = get_protagonist_index(value_44);
            value_47 = -1798627102;
            if (!protagonist_index)
                value_47 = -1494983994;
            LOW32(outfit_apply_stage) = value_47;
        }
    }
    value_49 = (uint32)menu_frame_counter >> (is_frame_rate_high != 0);
    value_59 = 0;
    theme_color_2 = get_theme_color(9, particle_color_mode == 8, (int *)&value_59);
    current_particle_color_mode = 8;
    if (!theme_color_2)
        current_particle_color_mode = particle_color_mode;
    if (alive_player_target_3 != 0 && current_particle_color_mode != 0 && (current_particle_color_mode != 6 || (value_49 & 8) != 0)) {
        switch (current_particle_color_mode) {
        case 6:
            value_50 = 0;
            goto LABEL_228;
        case 7:
            value_50 = ((value_49 & 8) != 0) + 1;
            goto LABEL_228;
        case 8:
            unpack_rgb_color(value_59, &value_60);
            break;
        case 5:
            convert_hue_to_rgb_18f0fa(value_49, &value_60);
            break;
        default:
            value_50 = current_particle_color_mode - 1;
        LABEL_228:
            value_51 = 3LL * value_50;
            value_52 = *(uint16 *)&data_27da0b[value_51];
            LOW32(value_51) = data_27da0b[value_51 + 2];
            value_60 = v_pmovzxbd((Vec128)value_52).m128i_u64[0];
            value_61 = value_51;
            break;
        }
        transform_bound_vertex(alive_player_target_4, (float *)&value_55, 0.0, 0.0, 0.5);
        *(uint64 *)&wide_1 = value_55;
        vector_1 = v_pmovzxdq((Vec128)value_60);
        value_56 = value_61;
        value_57 = AS_UINT32((float)menu_effects_int_2cb604);
        value_58 = 1082130432;
        call_native_guarded(NATIVE_DRAW_LIGHT_WITH_RANGE, &wide_1, 7u, &vector_2);
    }
    if (is_particle_switch_one_on)
        value_53 = menu_effects_data_2446d8[is_particle_switch_one_on - 1];
    else
        value_53 = 0;
    value_54 = AT(uint32, tornado_effect_state, 808);
    if (value_53 == value_54 && applied_effect_scale_tenths == AT(uint32, tornado_effect_state, 796)) {
        if (!value_53)
            goto LABEL_244;
        if (menu_frame_counter % 0x1Eu)
            goto LABEL_244;
        call_native_guarded(NATIVE_IS_GAMEPLAY_CAM_SHAKING, 0, 0, &vector_2);
        if ((LOW8(vector_2.m256_f32[0]) & 1) != 0)
            goto LABEL_244;
    LABEL_243:
        *(uint64 *)&wide_1 = value_53;
        *((uint64 *)&wide_1 + 1) = AS_UINT32((float)applied_effect_scale_tenths * 0.1);
        call_native_guarded(NATIVE_SHAKE_GAMEPLAY_CAM, &wide_1, 2u, &vector_2);
        goto LABEL_244;
    }
    if (value_54) {
        *(uint64 *)&wide_1 = 1;
        call_native_guarded(NATIVE_STOP_GAMEPLAY_CAM_SHAKING, &wide_1, 1u, &vector_2);
    }
    if (value_53) {
        call_native_guarded(NATIVE_IS_GAMEPLAY_CAM_SHAKING, 0, 0, &vector_2);
        goto LABEL_243;
    }
LABEL_244:
    result = tornado_effect_state;
    AT(uint32, tornado_effect_state, 808) = value_53;
    AT(uint32, result, 796) = applied_effect_scale_tenths;
    return result;
}

// Starts a particle effect (looped or one-shot) on a target with offset, bone and scale, and colors it.
int64 start_particle_effect(int64 arg_1, int64 arg_2, int64 arg_3, int128 *pointer_1, int64 arg_4, uint32 *pointer_2, float amount_1) {
    uint32 value_1, value_2, value_3, value_4, value_8, value_15;
    int64 i, value_6, text, entity_bone_index, value_7, value_10, value_13;
    int128 wide_1, wide_2;
    int value_5, value_9, value_11, value_12, value_14;
    Vec256 vector_1;
    float amount_2;
    uint32 *pointer_3;

    amount_2 = amount_1;
    value_1 = arg_4;
    value_2 = arg_3;
    value_14 = arg_1;
    text = (uint32)arg_2;
    wide_2 = *pointer_1;
    entity_bone_index = -1;
    for (i = 32; i != 112; i += 8)
        *(int64 *)((char *)&text + i) = 0;
    memset(&vector_1, 0, sizeof(vector_1));
    value_3 = 0;
    if (is_model_loaded()) {
        if (value_1)
            entity_bone_index = (int)get_entity_bone_index(pointer_1, value_1);
        pointer_3 = (uint32 *)&data_27d640;
        if (pointer_2)
            pointer_3 = pointer_2;
        value_4 = pointer_3[2];
        value_7 = *(uint64 *)pointer_3;
        value_8 = value_4;
        value_9 = 0;
        wide_1 = pointer_3[5];
        value_10 = AT(uint64, pointer_3, 3);
        value_11 = wide_1;
        value_12 = 0;
        value_13 = LOW32(amount_2);
        if ((uint32)request_particle_asset(value_2)) {
            value_5 = value_14;
            value_6 = NATIVE_START_PTFX_LOOPED_ON_ENTITY_BONE;
            *(uint64 *)vector_1.m256_f32 = 0;
            if (!value_14)
                value_6 = NATIVE_START_PARTICLE_FX_NON_LOOPED_ON_ENTITY_BONE;
            call_native_guarded(value_6, &text, 0xEu, &vector_1);
            if (value_5) {
                set_looped_effect_color(LOW_INT32(vector_1.m256_f32[0]), value_15);
                return LOW32(vector_1.m256_f32[0]);
            }
        }
    }
    return value_3;
}

// Resets the particle counters for a new frame.
int64 begin_particle_frame(int64 arg_1) {
    int64 result;

    set_particle_render_hook(0);
    *(uint32 *)((char *)0x3001CLL + arg_1) = 0;
    AT(uint64, arg_1, 255400) = 0;
    int_2f5b78 = 0;
    result = (uint32)(AT(uint32, arg_1, 196608) - AT(uint32, arg_1, 196612));
    int_2f5b7c = AT(uint32, arg_1, 196608) - AT(uint32, arg_1, 196612);
    return result;
}

// Installs or removes the particle drawing callback.
int64 set_particle_render_hook(int arg_1) {
    int64 result;

    if (arg_1)
        return set_render_callback(draw_spawn_particles, (*(uint64 *)GAME_EB99614));
    result = portal_render_callback;
    if ((int64 (*)(int64))portal_render_callback == draw_spawn_particles)
        return clear_render_callback();
    return result;
}

// Probably: simulates and draws the menu's lit ember and ash particles.
int64 draw_spawn_particles(int64 arg_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25,
        vector_26, vector_27, vector_28;
    Vec128 vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39,
        vector_40, vector_41, vector_42;
    Vec128 vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50;
    float scene_light_level, amount_1, amount_2, amount_3, vector_distance, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9,
        amount_10, amount_12, effect_age_scaled;
    float effect_age_scaled_2, amount_14, amount_15, random_signed_float_2, amount_16, random_signed_float_3, amount_17, amount_18,
        amount_19, amount_20, amount_21, amount_22, random_signed_float_4, amount_23;
    float amount_24, amount_25, amount_26, amount_27, amount_28, amount_29, amount_30, amount_31, amount_32, amount_34,
        effect_duration_factor, amount_35, amount_36, amount_37;
    float amount_38, amount_39, amount_40, vector_distance_2, amount_41, amount_42, amount_43, amount_44, amount_45, amount_46, amount_47,
        amount_48, vector_distance_3, amount_49;
    float amount_50, amount_51, amount_52, amount_53, amount_54, amount_55, amount_56, amount_57, amount_58, amount_59, amount_60,
        amount_61, amount_62, amount_63;
    float amount_64, amount_65, amount_66, amount_67, amount_68, amount_69, amount_70, amount_71, amount_72, amount_73, amount_74,
        amount_75, amount_76, amount_77;
    float amount_78, amount_79, amount_80, amount_81, amount_82;
    int64 value_1, value_2, current_spawn_particle_data, value_3, model_hash, i, value_6, current_spawn_particle_data_2, value_7, value_9,
        value_10, value_11, value_12, j;
    int64 k, value_23, current_spawn_particle_data_3, value_29, value_33, value_34, value_36, result, value_37, value_40,
        current_spawn_particle_data_4, m, current_spawn_particle_data_5, n;
    int64 value_51, value_56, current_rewind_paint_texture, value_61, value_64, value_65, jj, value_73, value_75, value_78, value_80,
        value_82, nn, value_84;
    int64 value_85, value_87, kk, i2, value_93, value_94, value_95, value_96, model_hash_2, current_spawn_particle_data_6, value_100,
        value_101, value_102, entity_position_6;
    int64 value_105, value_106, value_107, value_108, model_hash_4, value_111, model_hash_5, model_hash_6, current_spawn_particle_data_7;
    double amount_11, amount_13, amount_33;
    int value_4, value_5, value_8, value_14, value_17, value_18, value_19, value_24, value_25, value_26, value_27, value_30, value_31,
        value_32;
    int value_35, value_45, value_57, value_58, value_67, value_68, value_69, value_70, value_71, value_72, value_74, value_76, value_79,
        value_89;
    int value_90, mm, value_92, value_98, value_99, value_103, value_104, value_112;
    uint32 value_13, value_20, value_28, value_42, value_43, value_44, value_46, value_47, value_48, ii, value_49, value_50, value_55,
        value_59;
    uint32 value_60, value_91, value_97;
    int64 value_15;
    bool value_16, value_22, value_38, value_39, value_86;
    char value_21, value_77;
    uint64 value_41, value_52, value_53, value_54, value_81, value_83, i1, value_88, entity_position_3, value_109, value_110,
        entity_position_8;
    int64 value_62;
    int32 value_63;
    uint8 value_66;
    int128 wide_1, wide_2;
    int model_hash_3;
    Vec128 *pointer_1;
    Vec128 *pointer_2;
    int64 *pointer_3;
    uint64 *pointer_4;
    char *text_1;
    uint64 *pointer_5;
    float *pointer_6;
    float *pointer_7;
    float *pointer_8;
    Vec128 *pointer_9;
    float *pointer_10;
    float *pointer_11;
    char *text_2;
    char *entity_position;
    uint64 *pointer_12;
    uint32 *entity_position_2;
    int8 *pointer_13;
    uint64 *pointer_14;
    int64 buffer_1[2];
    uint32 *pointer_15;
    uint32 buffer_2[9];
    Vec128 entity_position_4[3];
    float buffer_3[3];
    char *entity_position_5;
    uint32 *entity_position_7;
    char *text_3;
    char *text_4;
    int8 *pointer_16;
    uint64 *model_hash_7;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    pointer_15 = (uint32 *)arg_1;
    vector_50 = v_blendvps((Vec128)0x3F800000u,
                           v_blendvps((Vec128)0x3F800000u, (Vec128)(*(uint64 *)GAME_DB9B164),
                                      v_cmpltss((Vec128)(*(uint64 *)GAME_DB9B164), (Vec128)0x43480000u)),
                           v_cmpltss((Vec128)0x3F800000u, (Vec128)(*(uint64 *)GAME_DB9B164)));
    unpack_packed_position(GAME_DC269A0, buffer_3);
    scene_light_level = get_scene_light_level();
    apply_exposure_bits(sky_exposure_bits, scene_light_level);
    value_1 = 0;
    amount_1 = (float)((float)(sqrtf(scene_light_level) * 1.3) + (float)((float)(scene_light_level * 0.69999999) + 1.0)) * 4.75;
    amount_2 = vector_50.m128_f32[0];
    amount_3 = (float)(vector_50.m128_f32[0] * 0.029999999) + 1.0;
    value_2 = (uint32)menu_effects_int_2cb73c;
    current_spawn_particle_data = spawn_particle_data;
    amount_73 = amount_1;
    AT(uint32, spawn_particle_data, 255408) = 0;
    current_spawn_particle_data_7 = current_spawn_particle_data;
    text_3 = (char *)0x30028LL + current_spawn_particle_data;
    amount_74 = maxf(amount_2 * amount_3, amount_1);
    amount_75 = scene_light_level * (float)((float)value_2 * 0.0099999998);
    *(float *)&value_110 = amount_1 / amount_74;
    *(float *)&text_4 = (float)(amount_75 / amount_74) * 20.0;
    while (value_1 < AT(int, current_spawn_particle_data, 255400)) {
        vector_44.m128_u64[0] = value_1;
        value_3 = *(uint32 *)&text_3[16 * value_1];
        vector_50.m128_u64[0] = (uint64)&text_3[16 * value_1];
        value_3 <<= 6;
        vector_48.m128_u64[0] = current_spawn_particle_data + value_3;
        LOW32(model_hash_6) = -1640531535 * *(uint32 *)(current_spawn_particle_data + value_3 + 48);
        vector_47.m128_i32[0] = model_hash_6;
        follow_anchor_point(current_spawn_particle_data, *(uint32 *)(vector_50.m128_u64[0] + 4), current_spawn_particle_data + value_3 + 24,
                            &entity_position_6);
        model_hash = current_spawn_particle_data + value_3 + 36;
        vector_distance = get_vector_distance(&entity_position_6, model_hash);
        for (i = 0; i != 3; ++i) {
            amount_4 = *(float *)(model_hash + i * 4);
            amount_5 = *(float *)((char *)&entity_position_6 + i * 4);
            amount_6 = buffer_3[i];
            entity_position_4[0].m128_f32[i] = amount_4 - amount_5;
            *(float *)((char *)&entity_position_8 + i * 4) = amount_4 - amount_6;
            *(float *)((char *)&entity_position_6 + i * 4) = amount_5 - amount_6;
        }
        vector_49.m128_i32[0] = minf(vector_distance, 120.0);
        normalize_vector_192282(entity_position_4[0].m128_f32, &menu_effects_data_27e4ac);
        amount_7 = *(float *)(vector_50.m128_u64[0] + 8);
        amount_8 = *(float *)(vector_50.m128_u64[0] + 12);
        if (amount_7 >= amount_8) {
            amount_12 = amount_7 - amount_8;
            *(uint64 *)&amount_11 = *(uint32 *)(vector_50.m128_u64[0] + 8);
            *(float *)&amount_11 = amount_12;
            value_4 = 0;
            value_5 = 0;
            vector_49.m128_f32[0] = amount_12;
            if ((uint8)(*(uint8 *)(vector_48.m128_u64[0] + 60) - 1) <= 1u) {
                value_5 = 26;
                if (!*(uint8 *)(vector_48.m128_u64[0] + 61))
                    value_5 = 7;
                if (amount_12 < 0.039999999) {
                    *(float *)&amount_11 = (float)(amount_12 / -0.039999999) + 1.0;
                    add_particle_simple(current_spawn_particle_data_7, &entity_position_8, &menu_effects_data_27e4a0, AS_DOUBLE(1034147594),
                                        amount_11);
                    LOW32(amount_11) = vector_49.m128_i32[0];
                }
            }
            vector_46.m128_f32[0] = *(float *)&amount_11 + -0.0070000002;
            vector_45.m128_f32[0] = (float)(*(float *)&amount_11 * 6.0) + 1.0;
            vector_43.m128_f32[0] = *(float *)&amount_11 * -4.9000001;
            while (value_4 != value_5) {
                vector_50.m128_i32[0] = random_signed_float((uint32 *)&model_hash_6);
                vector_48.m128_i32[0] = random_signed_float((uint32 *)&model_hash_6);
                value_6 = 0;
                LOW32(model_hash_7) = random_signed_float((uint32 *)&model_hash_6);
                while (value_6 != 3) {
                    *((float *)&entity_position_3 + value_6) = (float)(random_signed_float((uint32 *)&model_hash_6) * 0.89999998) +
                                                               (float)(-0.80000001 * entity_position_4[0].m128_f32[value_6]);
                    ++value_6;
                }
                if ((float)((float)(vector_49.m128_f32[0] /
                                    (float)((float)((float)(vector_48.m128_f32[0] * 0.30000001) + 0.69999999) * -0.16)) +
                            1.0) > 0.0) {
                    vector_47.m128_f32[0] = (float)(vector_49.m128_f32[0] /
                                                    (float)((float)((float)(vector_48.m128_f32[0] * 0.30000001) + 0.69999999) * -0.16)) +
                                            1.0;
                    vector_50.m128_f32[0] = (float)(vector_50.m128_f32[0] * 5.0) + 6.5;
                    vector_48.m128_i32[0] = maxf((float)(*(float *)&model_hash_7 * -0.0040000002) + vector_46.m128_f32[0], 0.0);
                    normalize_vector_192282((float *)&entity_position_3, &menu_effects_data_27e4ac);
                    LOW32(model_hash_7) = value_4;
                    add_scaled_vector(&entity_position_8, &entity_position_3, &model_hash_5,
                                      (float)(vector_50.m128_f32[0] * vector_49.m128_f32[0]) / vector_45.m128_f32[0]);
                    add_scaled_vector((int64)&entity_position_8, (int64)&entity_position_3, (int64)&model_hash_4,
                                      (float)(vector_48.m128_f32[0] * vector_50.m128_f32[0]) /
                                          (float)((float)(vector_48.m128_f32[0] * 6.0) + 1.0));
                    value_4 = (int)model_hash_7;
                    amount_82 = (float)(vector_43.m128_f32[0] * vector_49.m128_f32[0]) + amount_82;
                    amount_77 = (float)(vector_48.m128_f32[0] * (float)(vector_48.m128_f32[0] * -4.9000001)) + amount_77;
                    add_particle_with_life(0.0, 0.0, AS_DOUBLE((uint64)vector_47.m128_u32[0]), 0.0, current_spawn_particle_data_7,
                                           &model_hash_5, &model_hash_4, &menu_effects_data_27e4a0, 4);
                }
                ++value_4;
            }
        } else {
            vector_2 = (Vec128)0x41600000u;
            vector_3.m128_i32[0] = 1061997773;
            vector_3.m128_i32[1] = 1061997773;
            vector_3.m128_i32[2] = 1061997773;
            vector_3.m128_i32[3] = 1061997773;
            vector_4 = (Vec128)vector_49.m128_u32[0];
            vector_4.m128_f32[0] = vector_49.m128_f32[0] * 0.34999999;
            vector_2.m128_i32[0] = minf(14.0, vector_49.m128_f32[0] * 0.34999999);
            LOW32(amount_9) = v_blendvps(vector_2, vector_3, v_cmpltss(vector_4, (Vec128)0x3F4CCCCDu)).m128_u32[0];
            *(float *)&model_hash_7 = amount_7 + -0.079999998;
            if ((float)(amount_7 + -0.079999998) <= 0.0) {
                vector_46.m128_f32[0] = (float)(amount_9 * amount_7) / 0.079999998;
                amount_10 = 0.0;
            } else {
                amount_10 = (float)(vector_49.m128_f32[0] * (float)(amount_7 + -0.079999998)) / (float)(amount_8 + -0.079999998);
                vector_46.m128_f32[0] = amount_9 + amount_10;
            }
            current_spawn_particle_data_2 = current_spawn_particle_data_7;
            add_scaled_vector(&entity_position_6, entity_position_4, &model_hash_5, amount_10);
            add_scaled_vector(&entity_position_6, entity_position_4, &model_hash_4, minf(vector_46.m128_f32[0], vector_49.m128_f32[0]));
            add_particle_with_life(AS_DOUBLE(1023611503), 0.014, AS_DOUBLE(1058642330), 0.0, current_spawn_particle_data_2, &model_hash_5,
                                   &model_hash_4, &menu_effects_data_27e494, 2);
            *(uint64 *)&amount_13 = 1060320051;
            if (*(float *)&model_hash_7 <= 0.0) {
                HIGH32(amount_13) = 0;
                *(float *)&amount_13 = (float)(0.69999999 * *(float *)(vector_50.m128_u64[0] + 8)) / 0.079999998;
            }
            add_particle_simple(current_spawn_particle_data_2, &model_hash_5, &menu_effects_data_27e494, AS_DOUBLE(1027101164), amount_13);
            if (*(float *)&model_hash_7 <= 0.0) {
                if (*(uint8 *)(vector_48.m128_u64[0] + 61))
                    emit_spark_burst(current_spawn_particle_data_7, (int64)&entity_position_6, (int64)entity_position_4,
                                     vector_47.m128_i32[0],
                                     (float)((float)(*(float *)(vector_50.m128_u64[0] + 8) / -0.079999998) * 0.69999999) + 1.0);
            }
        }
        current_spawn_particle_data = current_spawn_particle_data_7;
        value_1 = vector_44.m128_u64[0] + 1;
    }
    value_109 = AT(uint64, current_spawn_particle_data, 255424);
    *(float *)&model_hash_4 = 0.5 * *(float *)&text_4;
    *((float *)&model_hash_4 + 1) = 0.5 * *(float *)&text_4;
    amount_77 = 0.5 * *(float *)&text_4;
    LOW32(value_7) = *(uint32 *)((char *)0x5BB88LL + spawn_particle_data);
    value_8 = 64;
    if ((uint32)value_7 < 0x40)
        value_8 = *(uint32 *)((char *)0x5BB88LL + spawn_particle_data);
    value_102 = spawn_particle_data + 373128;
    value_95 = spawn_particle_data + 373136;
    value_9 = 0;
    value_99 = value_8;
    value_112 = value_7 + 63;
    *(float *)&current_spawn_particle_data_6 = 0.5 * *(float *)&value_110;
    while (1) {
        value_107 = value_9;
        if ((uint32)value_9 == value_8)
            break;
        value_7 = (uint32)(value_7 - 1);
        value_10 = value_102 + 40 * (value_7 & 0x3F);
        effect_age_scaled = get_effect_age_scaled((uint64 *)value_10, value_109);
        if (effect_age_scaled >= 1.5)
            break;
        effect_age_scaled_2 = effect_age_scaled;
        if (effect_age_scaled >= 0.0) {
            LOW8(value_110) = AT(uint8, value_10, 36);
            if ((uint8)value_110) {
                pointer_1 = entity_position_4;
                value_11 = 0;
                value_12 = value_95 + 40LL * (value_112 & 0x3F);
                LOW32(model_hash_2) = *(uint32 *)value_10 - 1640531535 * AT(uint32, value_10, 28);
                value_13 = AT(uint32, value_10, 32);
                LOW32(model_hash_7) = AT(uint32, value_10, 20);
                amount_14 = 0.0;
                while (value_11 != 24) {
                    value_14 = (uint8)(value_13 >> value_11);
                    value_15 = value_11 == 8;
                    value_11 += 8;
                    amount_15 = (float)value_14 / 255.0;
                    amount_14 = (float)(amount_15 * menu_effects_data_242da8[value_15]) + amount_14;
                    pointer_1->m128_f32[0] = amount_15;
                    pointer_1 = (Vec128 *)((char *)pointer_1 + 4);
                }
                for (j = 0; j != 3; ++j)
                    entity_position_4[0].m128_f32[j] = (float)((float)(entity_position_4[0].m128_f32[j] * 0.64999998) + amount_14) *
                                                       *(float *)((char *)&menu_effects_data_27e524 + j * 4);
                for (k = 0; k != 3; ++k)
                    *((float *)&entity_position_3 + k) = *(float *)(value_12 + 4 * k) - buffer_3[k];
                value_100 = value_7;
                vector_49.m128_f32[0] = effect_age_scaled_2;
                value_16 = (uint8)value_110 == 1 && value_13 >= 2;
                *(float *)&model_hash_7 = (float)(*(float *)&model_hash_7 * 0.75) + 0.46000001;
                LOW32(entity_position_5) = minf((float)(1.5 - effect_age_scaled_2) * 3.0, 1.0);
                LOW32(value_108) = get_vector_distance(&entity_position_3, &menu_effects_data_27e530);
                *(float *)&text_3 = amount_71;
                vector_50.m128_f32[0] = amount_71 - AT(float, value_10, 24);
                LOW32(value_101) = menu_effects_int_2cb740;
                value_17 = 9;
                vector_5 = (Vec128)vector_49.m128_u32[0];
                if (*(float *)&value_108 > 40.0)
                    value_17 = 3;
                LOW8(text_4) = value_16;
                vector_48 = (Vec128)entity_position_3;
                amount_69 = (float)(vector_49.m128_f32[0] * 5.0) + 1.0;
                if (value_16) {
                    value_18 = 0;
                    vector_6.m128_i32[0] = 1056964608;
                    vector_6.m128_i32[1] = 1056964608;
                    vector_6.m128_i32[2] = 1056964608;
                    vector_6.m128_i32[3] = 1056964608;
                    vector_44.m128_f32[0] = 1.0 - (float)(1.0 / (float)((float)(vector_49.m128_f32[0] * 5.0) + 1.0));
                    vector_5.m128_f32[0] = (float)(vector_49.m128_f32[0] / 0.12) * 0.5;
                    vector_7 = v_blendvps(vector_6, vector_5, v_cmpltss((Vec128)vector_49.m128_u32[0], (Vec128)0x3DF5C28Fu));
                    *(float *)&pointer_16 = vector_7.m128_f32[0] * *(float *)&entity_position_5;
                    while (value_17 != value_18) {
                        vector_7.m128_f32[0] = random_signed_float((uint32 *)&model_hash_2);
                        vector_46 = vector_7;
                        vector_7.m128_f32[0] = random_signed_float((uint32 *)&model_hash_2);
                        vector_45 = vector_7;
                        vector_47.m128_i32[0] = random_signed_float((uint32 *)&model_hash_2);
                        vector_43.m128_i32[0] = random_signed_float((uint32 *)&model_hash_2);
                        random_signed_float((uint32 *)&model_hash_2);
                        random_signed_float_2 = random_signed_float((uint32 *)&model_hash_2);
                        vector_8 = vector_46;
                        LOW32(model_hash_6) = 1065353216;
                        vector_8.m128_i32[1] = vector_45.m128_i32[0];
                        vector_9.m128_f32[0] = sqrtf((float)(vector_8.m128_f32[0] * vector_8.m128_f32[0]) +
                                                     (float)(vector_45.m128_f32[0] * vector_45.m128_f32[0])) +
                                               0.0099999998;
                        vector_9.m128_f32[1] = vector_9.m128_f32[0];
                        vector_9.m128_f32[2] = vector_9.m128_f32[0];
                        vector_9.m128_f32[3] = vector_9.m128_f32[0];
                        vector_10.m128_f32[0] =
                            (float)((float)(*(float *)&model_hash_7 * (float)((float)(vector_43.m128_f32[0] * 0.69999999) + 1.1)) *
                                    vector_44.m128_f32[0]) *
                            1.5;
                        vector_10.m128_f32[1] = vector_10.m128_f32[0];
                        vector_10.m128_f32[2] = vector_10.m128_f32[0];
                        vector_10.m128_f32[3] = vector_10.m128_f32[0];
                        *((float *)&model_hash_6 + 1) = random_signed_float_2 * 0.30000001;
                        entity_position_8 = v_addps(v_divps(v_mulps(vector_8, vector_10), vector_9), vector_48).m128_u64[0];
                        vector_11 = (Vec128)(uint32)model_hash_7;
                        vector_11.m128_f32[0] =
                            *(float *)&model_hash_7 * (float)((float)(0.30000001 * vector_49.m128_f32[0]) +
                                                              (float)((float)(vector_47.m128_f32[0] * 0.11) + 0.36000001));
                        vector_7 = vector_11;
                        amount_78 = (float)(vector_11.m128_f32[0] * 0.69999999) + vector_50.m128_f32[0];
                        add_directed_particle(current_spawn_particle_data_7, (value_18++ & 3) + 32 * (vector_43.m128_f32[0] > 0.0) + 8,
                                              (int64)&entity_position_8, &model_hash_6, (int64)entity_position_4, 32, vector_11.m128_f32[0],
                                              *(float *)&pointer_16, *(float *)&pointer_16);
                    }
                }
                value_19 = 0;
                *(float *)&pointer_16 = *(float *)&model_hash_7 * 0.44999999;
                amount_70 = (float)(vector_49.m128_f32[0] * 22.0) + 1.0;
                amount_72 = vector_49.m128_f32[0] * 160.0;
                vector_44.m128_f32[0] = (float)(vector_49.m128_f32[0] * 0.69999999) + 0.60000002;
                vector_12 = v_cmpltss((Vec128)vector_49.m128_u32[0], (Vec128)0x3ECCCCCDu);
                if (vector_49.m128_f32[0] > 0.12) {
                    vector_13.m128_i32[0] = 1065353216;
                    vector_13.m128_i32[1] = 1065353216;
                    vector_13.m128_i32[2] = 1065353216;
                    vector_13.m128_i32[3] = 1065353216;
                    LOW8(value_19) = *(float *)&value_108 > 40.0;
                    value_20 = 0;
                    LOW32(entity_position_7) = 2 * value_19 + 1;
                    vector_42 = v_movshdup(vector_48);
                    *(float *)&value_111 =
                        v_blendvps(vector_13, (Vec128)vector_49.m128_u32[0], vector_12).m128_f32[0] * *(float *)&entity_position_5;
                    while (1) {
                        value_21 = AT(uint8, value_10, 38);
                        value_22 = (uint8)value_110 == 1;
                        if (!value_21)
                            value_22 = (char)text_4;
                        if (value_20 >= (5 * (uint32)(value_21 != 0) + 3) / (uint32)entity_position_7 || !value_22)
                            break;
                        vector_45.m128_i32[0] = random_signed_float((uint32 *)&model_hash_2);
                        vector_46.m128_i32[0] = random_signed_float((uint32 *)&model_hash_2);
                        vector_47.m128_i32[0] = random_signed_float((uint32 *)&model_hash_2);
                        vector_43.m128_i32[0] = random_signed_float((uint32 *)&model_hash_2);
                        LOW32(model_hash_6) = random_signed_float((uint32 *)&model_hash_2);
                        HIGH32(model_hash_6) = random_signed_float((uint32 *)&model_hash_2);
                        pointer_2 = (Vec128 *)&menu_effects_data_27e518;
                        if (!value_21)
                            pointer_2 = entity_position_4;
                        value_23 = 4 * (uint32)(value_21 == 0);
                        *(float *)&entity_position_8 = (float)(*(float *)&pointer_16 * vector_45.m128_f32[0]) + vector_48.m128_f32[0];
                        *((float *)&entity_position_8 + 1) = (float)(*(float *)&pointer_16 * vector_46.m128_f32[0]) + vector_42.m128_f32[0];
                        amount_16 = *(float *)&value_111 * *(float *)((char *)&menu_effects_data_243a60 + value_23);
                        amount_78 = (float)(vector_49.m128_f32[0] * *(float *)((char *)&menu_effects_data_244270 + value_23)) +
                                    (float)((float)(*(float *)&model_hash_7 * (float)((float)(0.34999999 * vector_47.m128_f32[0]) + 0.5)) +
                                            *(float *)&text_3);
                        add_directed_particle(
                            current_spawn_particle_data_7, (value_20++ & 3) + 32 * (vector_43.m128_f32[0] > 0.0) + 8,
                            (int64)&entity_position_8, &model_hash_6, (int64)pointer_2, 32,
                            (float)(*(float *)&model_hash_7 * (float)((float)(vector_43.m128_f32[0] * 0.15000001) + 0.55000001)) *
                                vector_44.m128_f32[0],
                            amount_16 * *(float *)((char *)&data_242ee0 + value_23), amount_16);
                    }
                }
                vector_14 = (Vec128)0x3F800000u;
                vector_14.m128_f32[0] = 1.0 - (float)(1.0 / (float)((float)(vector_49.m128_f32[0] * amount_72) + amount_70));
                value_24 = 16;
                if (*(float *)&value_108 > 40.0)
                    value_24 = 5;
                vector_42.m128_f32[0] = vector_49.m128_f32[0] * 0.89999998;
                *(float *)&entity_position_7 = (float)(uint32)value_101 * 0.0099999998;
                *(float *)&pointer_16 = (float)(vector_14.m128_f32[0] * 0.64999998) + 0.34999999;
                if ((uint8)value_110 == 1) {
                    value_25 = 0;
                    *(float *)&value_111 = vector_14.m128_f32[0] * (float)(*(float *)&model_hash_7 * 1.05);
                    while (value_24 != value_25) {
                        vector_14.m128_f32[0] = random_signed_float((uint32 *)&model_hash_2);
                        vector_43 = vector_14;
                        vector_14.m128_f32[0] = random_signed_float((uint32 *)&model_hash_2);
                        vector_44 = vector_14;
                        vector_14.m128_f32[0] = random_signed_float((uint32 *)&model_hash_2);
                        vector_47 = vector_14;
                        vector_14.m128_f32[0] = random_signed_float((uint32 *)&model_hash_2);
                        vector_46 = vector_14;
                        vector_45.m128_i32[0] = random_signed_float((uint32 *)&model_hash_2);
                        random_signed_float_3 = random_signed_float((uint32 *)&model_hash_2);
                        vector_15 = (Vec128)0x3E4CCCCDu;
                        vector_16 = (Vec128)vector_49.m128_u32[0];
                        vector_16.m128_f32[0] = vector_49.m128_f32[0] / (float)((float)(vector_46.m128_f32[0] * 0.14) + 0.5);
                        amount_17 = (float)(vector_16.m128_f32[0] * 0.15000001) + *(float *)&pointer_16;
                        if (vector_16.m128_f32[0] < 1.0) {
                            vector_15.m128_f32[0] = (float)((float)(vector_47.m128_f32[0] * 0.2) + 0.74000001) * *(float *)&model_hash_7;
                            vector_17 = vector_15;
                            vector_17.m128_f32[0] = vector_15.m128_f32[0] * amount_17;
                            vector_18 = vector_43;
                            vector_18.m128_i32[1] = vector_44.m128_i32[0];
                            vector_19.m128_f32[0] =
                                (float)((float)(AS_FLOAT(vector_46.m128_i32[0] & 0x7FFFFFFF) * 0.5) + 0.34999999) * *(float *)&value_111;
                            vector_19.m128_f32[1] = vector_19.m128_f32[0];
                            vector_19.m128_f32[2] = vector_19.m128_f32[0];
                            vector_19.m128_f32[3] = vector_19.m128_f32[0];
                            vector_20 = v_mulps(vector_18, vector_19);
                            vector_19.m128_f32[0] = sqrtf((float)(vector_47.m128_f32[0] * vector_47.m128_f32[0]) +
                                                          (float)((float)(vector_43.m128_f32[0] * vector_43.m128_f32[0]) +
                                                                  (float)(vector_44.m128_f32[0] * vector_44.m128_f32[0]))) +
                                                    0.0099999998;
                            vector_19.m128_f32[1] = vector_19.m128_f32[0];
                            vector_19.m128_f32[2] = vector_19.m128_f32[0];
                            vector_19.m128_f32[3] = vector_19.m128_f32[0];
                            entity_position_8 = v_addps(v_divps(vector_20, vector_19), vector_48).m128_u64[0];
                            vector_21 = AS(Vec128, 0u);
                            amount_78 =
                                (float)(vector_49.m128_f32[0] * vector_42.m128_f32[0]) +
                                (float)((float)((float)((float)(vector_15.m128_f32[0] * amount_17) * 0.60000002) + *(float *)&text_3) +
                                        (float)((float)(AS_FLOAT(vector_47.m128_i32[0] & 0x7FFFFFFF) *
                                                        (float)((float)((float)(AS_FLOAT(vector_46.m128_i32[0] & 0x7FFFFFFF) * 0.5) +
                                                                        0.34999999) *
                                                                *(float *)&value_111)) /
                                                vector_19.m128_f32[0]));
                            if (vector_16.m128_f32[0] >= 0.44999999) {
                                vector_22 = vector_16;
                                vector_22.m128_f32[0] = vector_16.m128_f32[0] + -0.44999999;
                                vector_21 = vector_22;
                                vector_21.m128_f32[0] = (float)(vector_16.m128_f32[0] + -0.44999999) * 4.0;
                                if (vector_16.m128_f32[0] > 0.69999999)
                                    vector_21 = (Vec128)0x3F800000u;
                            }
                            value_26 = 32 * (vector_43.m128_f32[0] > 0.0);
                            *(float *)&model_hash_6 =
                                (float)(vector_49.m128_f32[0] * (float)((float)(vector_44.m128_f32[0] * random_signed_float_3) +
                                                                        (float)(vector_44.m128_f32[0] * random_signed_float_3))) +
                                vector_45.m128_f32[0];
                            *((float *)&model_hash_6 + 1) =
                                (float)(vector_49.m128_f32[0] * (float)((float)(vector_44.m128_f32[0] * *(float *)&model_hash_6) * -2.0)) +
                                random_signed_float_3;
                            if (vector_21.m128_f32[0] > 0.0) {
                                vector_47.m128_i32[0] = vector_17.m128_i32[0];
                                vector_46.m128_i32[0] = vector_21.m128_i32[0];
                                vector_23 = (Vec128)0x3F800000u;
                                vector_23.m128_f32[0] = (float)(1.0 - vector_16.m128_f32[0]) * 4.0;
                                vector_23.m128_f32[0] =
                                    v_blendvps(vector_23, (Vec128)0x3F800000u, v_cmpltss(vector_16, (Vec128)0x3F400000u)).m128_f32[0];
                                vector_24 = vector_21;
                                vector_24.m128_f32[0] = vector_21.m128_f32[0] * 3.0;
                                amount_18 =
                                    vector_23.m128_f32[0] *
                                    v_blendvps((Vec128)0x3F800000u, vector_24, v_cmpltss(vector_21, (Vec128)0x3EA8F5C3u)).m128_f32[0];
                                add_directed_particle(current_spawn_particle_data_7, (value_25 & 3) + value_26 + 4, &entity_position_8,
                                                      &model_hash_6, &menu_effects_data_27e500, 0, vector_17.m128_f32[0] * 1.05,
                                                      amount_18 * *(float *)&entity_position_7, amount_18);
                                vector_21.m128_i32[0] = vector_46.m128_i32[0];
                                vector_17 = (Vec128)vector_47.m128_u32[0];
                            }
                            vector_14 = (Vec128)0x3F800000u;
                            if (vector_21.m128_f32[0] < 1.0) {
                                vector_14 = vector_17;
                                add_directed_particle(current_spawn_particle_data_7, value_25 & 3 | value_26, (int64)&entity_position_8,
                                                      &model_hash_6, (int64)&menu_effects_data_27e500, 0, vector_17.m128_f32[0],
                                                      (float)(1.0 - vector_21.m128_f32[0]) * *(float *)&entity_position_7,
                                                      1.0 - vector_21.m128_f32[0]);
                            }
                        }
                        ++value_25;
                    }
                }
                value_27 = 32;
                if (*(float *)&value_108 > 40.0)
                    value_27 = 10;
                current_spawn_particle_data_3 = current_spawn_particle_data_7;
                vector_25 = (Vec128)0x3E800000u;
                *(float *)&pointer_16 = (float)(*(float *)&model_hash_7 * 0.27000001) + 0.60000002;
                if ((uint8)text_4) {
                    value_28 = 0;
                    *(float *)&text_4 = (float)((float)(vector_49.m128_f32[0] * 0.25) + 0.25999999) * *(float *)&model_hash_7;
                    while (value_28 != value_27) {
                        vector_25.m128_f32[0] = random_signed_float((uint32 *)&model_hash_2);
                        vector_47 = vector_25;
                        vector_25.m128_f32[0] = random_signed_float((uint32 *)&model_hash_2);
                        vector_46 = vector_25;
                        vector_45.m128_i32[0] = random_signed_float((uint32 *)&model_hash_2);
                        vector_44.m128_i32[0] = random_signed_float((uint32 *)&model_hash_2);
                        vector_43.m128_i32[0] = random_signed_float((uint32 *)&model_hash_2);
                        LOW32(model_hash_6) = vector_43.m128_i32[0];
                        vector_25.m128_f32[0] = random_signed_float((uint32 *)&model_hash_2);
                        value_29 = 0;
                        HIGH32(model_hash_6) = vector_25.m128_i32[0];
                        amount_19 = (float)(vector_44.m128_f32[0] * 2.4000001) + 4.1999998;
                        amount_20 = minf(vector_49.m128_f32[0], amount_19 * 0.20389999);
                        amount_21 =
                            (float)(vector_43.m128_f32[0] * 3.0) * (float)((float)(amount_20 * 2.0) - (float)(amount_19 * 0.20389999));
                        *(float *)&model_hash_5 = 1.0 - (float)(amount_21 * amount_21);
                        *((float *)&model_hash_5 + 1) = amount_21 + amount_21;
                        while (value_29 != 3) {
                            *((float *)&entity_position_6 + value_29) =
                                (float)((float)(vector_25.m128_f32[0] * 0.2) + 0.41999999) * entity_position_4[0].m128_f32[value_29];
                            ++value_29;
                        }
                        vector_26 = vector_47;
                        amount_22 = sqrtf((float)(vector_47.m128_f32[0] * vector_47.m128_f32[0]) +
                                          (float)(vector_46.m128_f32[0] * vector_46.m128_f32[0]));
                        vector_27 = vector_25;
                        vector_27.m128_f32[0] = (float)(vector_25.m128_f32[0] * (float)(vector_25.m128_f32[0] * 0.050000001)) + 0.035;
                        vector_25 = (Vec128)(uint32)text_4;
                        if ((uint8)value_28 % 5u != 4)
                            vector_25 = vector_27;
                        vector_26.m128_i32[1] = vector_46.m128_i32[0];
                        vector_28.m128_f32[1] = amount_22 + 0.0099999998;
                        vector_28.m128_f32[2] = amount_22 + 0.0099999998;
                        vector_28.m128_f32[3] = amount_22 + 0.0099999998;
                        vector_29.m128_f32[0] =
                            (float)((float)((float)(2.2 * vector_45.m128_f32[0]) + 2.4000001) * *(float *)&pointer_16) * amount_20;
                        vector_29.m128_f32[1] = vector_29.m128_f32[0];
                        vector_29.m128_f32[2] = vector_29.m128_f32[0];
                        vector_29.m128_f32[3] = vector_29.m128_f32[0];
                        vector_28.m128_f32[0] = amount_22 + 0.0099999998;
                        entity_position_8 = v_addps(v_divps(v_mulps(vector_26, vector_29), vector_28), vector_48).m128_u64[0];
                        amount_78 = (float)(vector_25.m128_f32[0] * 0.60000002) +
                                    (float)((float)(amount_20 * (float)(amount_20 * -4.9050002)) +
                                            (float)((float)(amount_20 * amount_19) + vector_50.m128_f32[0]));
                        if ((uint8)value_28 % 5u == 4) {
                            pointer_3 = &model_hash_6;
                            value_30 = (value_28 / 5) & 1 | 0xC;
                        } else {
                            pointer_3 = &model_hash_5;
                            value_30 = value_28 & 3 | 0x10;
                        }
                        add_directed_particle(current_spawn_particle_data_3, value_30, &entity_position_8, pointer_3, &entity_position_6,
                                              32, vector_25.m128_f32[0], *(float *)&entity_position_5, *(float *)&entity_position_5);
                        ++value_28;
                    }
                }
                value_31 = 80;
                vector_30 = (Vec128)vector_49.m128_u32[0];
                if (*(float *)&value_108 > 40.0)
                    value_31 = 26;
                vector_43.m128_f32[0] = vector_49.m128_f32[0] + -0.07;
                if ((uint8)value_110 == 1) {
                    value_32 = 0;
                    vector_44.m128_f32[0] = (float)(vector_49.m128_f32[0] * 4.9000001) * vector_49.m128_f32[0];
                    while (value_32 != value_31) {
                        LOW32(entity_position_6) = random_signed_float((uint32 *)&model_hash_2);
                        HIGH32(entity_position_6) = random_signed_float((uint32 *)&model_hash_2);
                        vector_30.m128_f32[0] = random_signed_float((uint32 *)&model_hash_2);
                        vector_46 = vector_30;
                        vector_47.m128_i32[0] = random_signed_float((uint32 *)&model_hash_2);
                        model_hash_3 = vector_47.m128_i32[0];
                        vector_50.m128_i32[0] = random_signed_float((uint32 *)&model_hash_2);
                        random_signed_float_4 = random_signed_float((uint32 *)&model_hash_2);
                        amount_23 = (float)(1.8 * vector_47.m128_f32[0]) + 5.0;
                        vector_47.m128_f32[0] =
                            (float)(1.0 - (float)(vector_49.m128_f32[0] / (float)((float)(vector_50.m128_f32[0] * 0.2) + 0.51999998))) *
                            2.5;
                        if (vector_47.m128_f32[0] > 0.0) {
                            vector_50.m128_f32[0] = amount_23 * *(float *)&model_hash_7;
                            vector_45.m128_i32[0] = maxf((float)(random_signed_float_4 * -0.025) + vector_43.m128_f32[0], 0.0);
                            amount_76 = (float)(AS_FLOAT(vector_46.m128_i32[0] & 0x7FFFFFFF) * 1.1) + 0.1;
                            normalize_vector_192282((float *)&entity_position_6, &menu_effects_data_27e4ac);
                            amount_24 = vector_45.m128_f32[0];
                            vector_30 = (Vec128)0x40A00000u;
                            amount_25 = vector_49.m128_f32[0];
                            amount_26 = vector_44.m128_f32[0];
                            value_33 = 0;
                            vector_30.m128_f32[0] = (float)(vector_45.m128_f32[0] * 5.0) + 1.0;
                            amount_27 = vector_45.m128_f32[0] * (float)(vector_45.m128_f32[0] * 4.9000001);
                            while (value_33 != 12) {
                                amount_28 = amount_26;
                                amount_29 = (float)(vector_50.m128_f32[0] * *(float *)((char *)&entity_position_6 + value_33)) * 5.0;
                                if (value_33 != 8)
                                    amount_28 = 0.0;
                                amount_30 = *(float *)((char *)&entity_position_3 + value_33);
                                *(float *)((char *)&entity_position_8 + value_33) =
                                    (float)(amount_30 + (float)((float)(amount_25 * amount_29) / amount_69)) - amount_28;
                                amount_31 = amount_27;
                                if (value_33 != 8)
                                    amount_31 = 0.0;
                                *(float *)((char *)&model_hash_5 + value_33) =
                                    (float)(amount_30 + (float)((float)(amount_24 * amount_29) / vector_30.m128_f32[0])) - amount_31;
                                value_33 += 4;
                            }
                            if (get_vector_distance(&entity_position_8, &menu_effects_data_27e530) > 1.5 &&
                                get_vector_distance(&model_hash_5, &menu_effects_data_27e530) > 1.5) {
                                vector_30 = (Vec128)0x3C83126Fu;
                                add_particle_with_life(AS_DOUBLE(1015222895), 0.0,
                                                       AS_DOUBLE((uint64)AS_UINT32(minf(vector_47.m128_f32[0], 1.0) *
                                                                                   *(float *)&current_spawn_particle_data_6)),
                                                       0.0, current_spawn_particle_data_3, (int64)&entity_position_8, (int64)&model_hash_5,
                                                       (int64)&menu_effects_data_27e50c, 4);
                            }
                        }
                        ++value_32;
                    }
                }
                if (vector_49.m128_f32[0] < 0.13) {
                    value_34 = 4 * (uint32)((uint8)value_110 == 1);
                    vector_50.m128_f32[0] = (float)(vector_49.m128_f32[0] / -0.13) + 1.0;
                    entity_position_8 = vector_48.m128_u64[0];
                    amount_78 = (float)(*(float *)&model_hash_7 * 0.34999999) + *(float *)&text_3;
                    amount_32 = (float)((float)(vector_50.m128_f32[0] * 0.5) + 0.5) *
                                (float)(*(float *)&model_hash_7 * *(float *)((char *)&menu_effects_data_243130 + value_34));
                    buffer_1[0] = 0x3E99999A3F800000LL;
                    add_directed_particle(current_spawn_particle_data_3, 15, &entity_position_8, buffer_1, &menu_effects_data_27e500, 0,
                                          amount_32, vector_50.m128_f32[0], vector_50.m128_f32[0] * 0.5);
                    *(uint64 *)&amount_33 = (uint32)model_hash_7;
                    *(float *)&amount_33 = *(float *)&model_hash_7 * *(float *)((char *)&menu_effects_data_243968 + value_34);
                    model_hash_5 = 0x3F0CCCCD3F800000LL;
                    amount_82 = 0.18000001;
                    add_particle_simple(current_spawn_particle_data_3, &entity_position_8, &model_hash_5, amount_33,
                                        AS_DOUBLE((uint64)vector_50.m128_u32[0]));
                }
                ++menu_effects_int_2f5bbc;
                LOW32(value_7) = value_100;
                value_8 = value_99;
            }
        }
        value_35 = value_112;
        LOW8(value_35) = value_112 + 63;
        value_9 = (uint32)(value_107 + 1);
        value_112 = value_35;
    }
    value_36 = 255536;
    for (result = 0; result != 24; result = vector_49.m128_u64[0] + 1) {
        vector_49.m128_u64[0] = result;
        value_37 = 4904 * result;
        value_38 = *(uint32 *)((char *)0x3E61CLL + spawn_particle_data + value_37) == 0;
        vector_50.m128_u64[0] = spawn_particle_data;
        if (!value_38) {
            pointer_4 = (uint64 *)(vector_50.m128_u64[0] + value_37 + 255432);
            value_39 = value_109 < *pointer_4;
            value_40 = value_109 - *pointer_4;
            vector_48.m128_u64[0] = (uint64)pointer_4;
            if (!value_39 && (*(uint64 *)(vector_48.m128_u64[0] + 56) || value_109 < *(uint64 *)(vector_48.m128_u64[0] + 8))) {
                value_41 = vector_48.m128_u64[0];
                vector_47.m128_u64[0] = value_36;
                sample_motion_history(vector_48.m128_i64[0], value_109, &entity_position_3, entity_position_4, &entity_position_8);
                normalize_vector_192282((float *)&entity_position_8, &menu_effects_data_27e4ac);
                if (value_40 < 0)
                    amount_34 = (float)(((uint64)value_40 >> 1) | value_40 & 1) + (float)(((uint64)value_40 >> 1) | value_40 & 1);
                else
                    amount_34 = (float)value_40;
                current_spawn_particle_data_4 = current_spawn_particle_data_7;
                *(float *)&model_hash_7 = amount_34 * 0.000001;
                effect_duration_factor = get_effect_duration_factor();
                if (AT(uint8, value_41, 92) && !AT(uint8, value_41, 93) &&
                    (float)(*(float *)&model_hash_7 / effect_duration_factor) < 0.079999998) {
                    value_42 = AT(uint32, value_41, 84);
                    *(float *)&model_hash_7 = *(float *)&model_hash_7 / effect_duration_factor;
                    value_39 = value_42 < 0xC8;
                    value_43 = value_42 - 200;
                    if (value_39)
                        value_43 = 0;
                    follow_anchor_point(current_spawn_particle_data_4, AT(char, value_41, 98), value_41 + 24LL * (value_43 % 0xC8) + 104,
                                        &model_hash_6);
                    for (m = 0; m != 3; ++m)
                        *((float *)&model_hash_6 + m) = *((float *)&model_hash_6 + m) - buffer_3[m];
                    emit_spark_burst(current_spawn_particle_data_4, &model_hash_6, &entity_position_8, AT(uint32, value_41, 64),
                                     (float)((float)(*(float *)&model_hash_7 / -0.079999998) * 0.69999999) + 1.0);
                }
                value_36 = vector_47.m128_u64[0];
                if (AT(uint8, value_41, 94) && !*(uint64 *)(vector_48.m128_u64[0] + 56)) {
                    current_spawn_particle_data_5 = current_spawn_particle_data_7;
                    for (n = 0; n != 3; ++n) {
                        amount_35 = *((float *)&entity_position_8 + n);
                        amount_36 = *((float *)&entity_position_3 + n) - buffer_3[n];
                        *((float *)&entity_position_3 + n) = amount_36;
                        *((float *)&model_hash_6 + n) = (float)(amount_35 * -1.5) + amount_36;
                        *((float *)&model_hash_5 + n) = (float)(amount_35 * -0.34999999) + amount_36;
                    }
                    add_particle_simple(current_spawn_particle_data_5, &model_hash_5, &menu_effects_data_27e4f4, AS_DOUBLE(1055286886),
                                        AS_DOUBLE(1065353216));
                    add_particle_with_life(AS_DOUBLE(1049582633), 0.059999999, AS_DOUBLE(1065353216), 0.0, current_spawn_particle_data_5,
                                           &model_hash_5, &model_hash_6, &menu_effects_data_27e4f4, 0);
                    value_36 = vector_47.m128_u64[0];
                    value_44 = *(uint32 *)(vector_48.m128_u64[0] + 84);
                    value_45 = *(uint32 *)vector_48.m128_u64[0];
                    vector_50.m128_u64[0] += vector_47.m128_u64[0];
                    model_hash_7 = (uint64 *)(vector_48.m128_u64[0] + 100);
                    value_46 = value_109 - value_45;
                    value_47 = value_44 - 2;
                    value_48 = value_44 - 1;
                    for (ii = value_44;; ii = value_50) {
                        value_49 = value_44 - 200;
                        if (value_44 < 0xC8)
                            value_49 = 0;
                        if (ii <= value_49 + 1)
                            break;
                        value_50 = ii - 1;
                        value_51 = 3LL * ((ii - 2) % 0xC8);
                        amount_37 = (float)(value_46 - LOW32(model_hash_7[value_51])) * 0.000001;
                        if (value_46 >= LOW32(model_hash_7[value_51])) {
                            value_52 = vector_50.m128_u64[0] + 24LL * value_47 - 4800 * (value_47 / 0xC8uLL);
                            value_53 = vector_50.m128_u64[0] + 24LL * value_48 - 4800 * (value_48 / 0xC8uLL);
                            value_54 = 0;
                            value_55 = model_hash_7[3 * (value_50 % 0xC8)];
                            while (value_54 != 12) {
                                amount_38 = buffer_3[value_54 / 4];
                                if (value_55 <= value_46)
                                    amount_39 = AT(float, value_53, value_54) - amount_38;
                                else
                                    amount_39 = *(float *)((char *)&model_hash_5 + value_54);
                                *(float *)((char *)&entity_position_6 + value_54) = amount_39;
                                *(float *)((char *)&model_hash_3 + value_54) = AT(float, value_52, value_54) - amount_38;
                                value_54 += 4LL;
                            }
                            if (amount_37 < 3.0) {
                                add_particle_with_life(AS_DOUBLE((uint64)AS_UINT32((float)(amount_37 * 0.2) + 0.14)),
                                                       (float)(amount_37 * 0.2) + 0.18000001,
                                                       AS_DOUBLE((uint64)AS_UINT32((float)(amount_37 * -0.18000001) + 0.55000001)),
                                                       (float)(-0.16 * amount_37) + 0.5, current_spawn_particle_data_7,
                                                       (int64)&entity_position_6, (int64)&model_hash_3, (int64)&model_hash_4, 8);
                                value_36 = vector_47.m128_u64[0];
                                value_44 = *(uint32 *)(vector_48.m128_u64[0] + 84);
                            }
                        }
                        --value_47;
                        --value_48;
                    }
                }
            }
        }
        value_36 += 4904;
    }
    value_56 = 0;
    *(float *)&entity_position_8 = amount_74 * 1.6;
    *((float *)&entity_position_8 + 1) = amount_75;
    amount_78 = amount_73;
    amount_79 = amount_75;
    amount_80 = amount_74;
    amount_81 = amount_74 / 20.0;
    while (1) {
        if (value_56 == 6)
            return result;
        amount_76 = 0.0;
        value_57 = 0;
        value_58 = 5120;
        value_107 = value_56;
        if (!value_56)
            value_58 = 512;
        LOW8(value_57) = value_56 == 0;
        model_hash_3 = value_58;
        value_103 = value_57;
        value_104 = 0;
        wide_2 = 0u;
        result = (uint32)(value_56 - 4);
        value_105 = 981668463;
        value_106 = 1065353216;
        if ((uint32)result < 0xFFFFFFFD) {
            current_rewind_paint_texture = 0;
            goto LABEL_156;
        }
        current_rewind_paint_texture = rewind_paint_texture;
        if (rewind_paint_texture) {
            result = (uint32)rewind_texture_index;
            if (rewind_texture_index == 512)
                break;
        }
    LABEL_258:
        value_56 = value_107 + 1;
    }
    menu_effects_int_2f5bd4 = menu_frame_counter;
LABEL_156:
    value_59 = value_107;
    value_60 = 1;
    if (!value_107)
        value_60 = 16;
    result = allocate_vertex_batch(pointer_15, value_58, buffer_3, current_rewind_paint_texture, value_60,
                                   *((float *)&entity_position_8 + value_107));
    entity_position_6 = result;
    if (result) {
        value_97 = value_59 - 1;
        value_101 = value_59;
        current_spawn_particle_data_6 = spawn_particle_data;
        value_108 = spawn_particle_data + 198096;
        value_100 = spawn_particle_data + 198056;
        value_61 = spawn_particle_data + 198056;
        value_62 = 0;
        value_102 = spawn_particle_data + 198068;
        while (1) {
            if (value_62 >= AT(int, current_spawn_particle_data_6, 255408)) {
                result = pop_render_state_entry(pointer_15, LOW32(amount_76));
                goto LABEL_258;
            }
            value_109 = value_62;
            value_111 = value_61;
            value_63 = *(uint8 *)(value_100 + 56 * value_62 + 52);
            value_64 = 0;
            model_hash_7 = (uint64 *)(value_100 + 56 * value_62);
            if ((value_63 & 4) == 0)
                value_64 = value_101;
            text_1 = (char *)&menu_effects_data_27e560 + 36 * value_64;
            if ((value_63 & 8) != 0)
                text_1 = (char *)&menu_effects_data_27e53c;
            vector_48.m128_u64[0] = (uint64)text_1;
            if ((value_63 & 0x10) != 0) {
                value_65 = 2;
                if ((value_63 & 0x20) != 0)
                    value_65 = 2LL * ((*((uint8 *)model_hash_7 + 53) & 0x1Cu) >= 0xC) + 1;
                if (value_107 != value_65)
                    goto LABEL_210;
                pointer_5 = model_hash_7;
                entity_position_4[0].m128_u64[0] = v_subps((Vec128)(uint64)wide_2, (Vec128)*model_hash_7).m128_u64[0];
                amount_40 = *((float *)&wide_2 + 2) - *((float *)model_hash_7 + 2);
                model_hash_4 = 0;
                amount_77 = 0.0;
                entity_position_4[0].m128_f32[2] = amount_40;
                vector_distance_2 = get_vector_distance(entity_position_4, &model_hash_4);
                value_66 = *((uint8 *)pointer_5 + 53);
                value_67 = ((value_66 & 0x10) == 0) << 6;
                value_68 = value_67 + 320;
                if ((value_66 & 1) == 0)
                    value_68 = 256;
                value_69 = (value_66 & 3) << 7;
                if ((value_66 & 0x10) != 0)
                    value_69 = value_68;
                value_70 = (32 * value_66) & 0x180;
                if ((value_66 & 0x10) != 0)
                    value_70 = ((32 * value_66) & 0x1C0) + 384;
                if (LOW32(amount_76) + 4 <= model_hash_3 && vector_distance_2 >= 0.30000001) {
                    vector_31 = vector_1;
                    vector_31.m128_f32[0] = (float)value_69;
                    value_71 = value_67 + 64;
                    pointer_6 = (float *)value_108;
                    vector_45.m128_i32[0] = value_63;
                    vector_50 = vector_31;
                    vector_32 = vector_1;
                    vector_32.m128_f32[0] = (float)value_70;
                    vector_49 = vector_32;
                    vector_32.m128_i32[0] = *((uint32 *)model_hash_7 + 9);
                    value_72 = (int64)(float)((float)(vector_32.m128_f32[0] * 255.0) + 0.5) << 24;
                    if (vector_32.m128_f32[0] >= 1.0)
                        value_72 = -16777216;
                    for (jj = 0; jj != 24; jj += 8) {
                        amount_41 = (float)(255.0 * (float)(*((float *)model_hash_7 + 8) * *pointer_6)) + 0.5;
                        value_73 = (int64)minf(255.0, amount_41);
                        if (amount_41 < 0.0)
                            LOW32(value_73) = 0;
                        ++pointer_6;
                        value_74 = (uint32)value_73 << jj;
                        value_72 |= value_74;
                    }
                    value_75 = LOW_INT32(amount_76);
                    normalize_vector_192282(entity_position_4[0].m128_f32, &menu_effects_data_27e4ac);
                    build_perpendicular_axes(entity_position_4, &entity_position_3, &model_hash_5);
                    vector_33 = (Vec128)entity_position_3;
                    vector_35 = vector_50;
                    vector_34 = (Vec128)(uint64)model_hash_5;
                    amount_42 = amount_71;
                    amount_43 = amount_82;
                    vector_35.m128_i32[1] = vector_49.m128_i32[0];
                    pointer_7 = (float *)(entity_position_6 + 24 * value_75 + 16);
                    value_76 = 0;
                    while (value_76 != 4) {
                        vector_37 = vector_1;
                        vector_37.m128_f32[0] = (float)((uint32)(value_76 - 1) < 2 ? 1 : -1);
                        vector_38 = vector_37;
                        if ((value_66 & 0x20) != 0) {
                            LOW32(wide_1) = 0x80000000;
                            DWORD1(wide_1) = 0x80000000;
                            DWORD2(wide_1) = 0x80000000;
                            HIGH32(wide_1) = 0x80000000;
                            vector_38 = (Vec128)(*(uint128 *)&vector_37 ^ wide_1);
                        }
                        value_77 = value_76++;
                        amount_44 = *((float *)model_hash_7 + 4);
                        amount_45 = *((float *)model_hash_7 + 3);
                        amount_46 = *((float *)model_hash_7 + 6);
                        vector_38.m128_f32[1] = (float)((value_77 & 2) - 1);
                        amount_47 =
                            amount_46 * (float)((float)(vector_37.m128_f32[0] * amount_45) - (float)(amount_44 * vector_38.m128_f32[1]));
                        vector_39.m128_f32[0] =
                            amount_46 * (float)((float)(vector_37.m128_f32[0] * amount_44) + (float)(amount_45 * vector_38.m128_f32[1]));
                        vector_40.m128_f32[0] = amount_47;
                        vector_40.m128_f32[1] = amount_47;
                        vector_40.m128_f32[2] = amount_47;
                        vector_40.m128_f32[3] = amount_47;
                        amount_48 = (float)(vector_39.m128_f32[0] * amount_43) +
                                    (float)((float)(amount_47 * amount_42) + *((float *)model_hash_7 + 2));
                        vector_39.m128_i32[1] = vector_39.m128_i32[0];
                        vector_39.m128_i32[2] = vector_39.m128_i32[0];
                        vector_39.m128_i32[3] = vector_39.m128_i32[0];
                        *((uint64 *)pointer_7 - 2) =
                            v_fmadd213ps(vector_39, vector_34, v_fmadd213ps(vector_40, vector_33, (Vec128)*model_hash_7)).m128_u64[0];
                        vector_39.m128_i32[0] = 1056964608;
                        vector_39.m128_i32[1] = 1056964608;
                        vector_39.m128_i32[2] = 1056964608;
                        vector_39.m128_i32[3] = 1056964608;
                        *(pointer_7 - 2) = amount_48;
                        *((uint32 *)pointer_7 - 1) = value_72;
                        vector_41 = v_fmadd132ps(vector_38, vector_39, (Vec128)(*(int128 *)0x240FA0LL));
                        vector_39.m128_i32[0] = 989855744;
                        vector_39.m128_i32[1] = 989855744;
                        vector_39.m128_i32[2] = 989855744;
                        vector_39.m128_i32[3] = 989855744;
                        vector_36.m128_f32[0] = (float)value_71;
                        vector_36.m128_f32[1] = (float)value_71;
                        vector_36.m128_f32[2] = (float)value_71;
                        vector_36.m128_f32[3] = (float)value_71;
                        *(uint64 *)pointer_7 = v_mulps(v_fmadd213ps(vector_41, vector_36, vector_35), vector_39).m128_u64[0];
                        pointer_7 += 6;
                    }
                    value_63 = vector_45.m128_i32[0];
                    LOW32(amount_76) = value_75 + 4;
                }
                value_61 = value_111;
            }
            if (value_97 >= 3 && (value_63 & 0x10) == 0) {
                if ((uint32)value_107 == 4) {
                    if ((value_63 & 8) != 0)
                        goto LABEL_210;
                } else if ((uint32)value_107) {
                    if ((value_63 & 4) != 0)
                        goto LABEL_210;
                } else if ((value_63 & 2) == 0) {
                    goto LABEL_210;
                }
                value_78 = 0;
                if (value_107 == 5) {
                    LOW8(value_78) = (value_63 & 8) == 0;
                    value_79 = menu_effects_data_243970[value_78];
                } else {
                    value_79 = 1061158912;
                }
                HIGH32(value_105) = value_79;
                if ((value_63 & 1) != 0) {
                    pointer_8 = (float *)model_hash_7;
                    vector_50.m128_f32[0] = 5.0 * *(float *)&value_105;
                    vector_distance_3 = get_vector_distance(&wide_2, model_hash_7);
                    amount_49 = pointer_8[6];
                    value_83 = v_subps((Vec128)(uint64)wide_2, (Vec128) * (uint64 *)pointer_8).m128_u64[0];
                    vector_49.m128_i32[0] = *(uint32 *)vector_48.m128_u64[0];
                    entity_position_4[0].m128_u64[0] = value_83;
                    entity_position_4[0].m128_f32[2] = *((float *)&wide_2 + 2) - pointer_8[2];
                    if (LOW32(amount_76) + 48 * vector_49.m128_i32[0] - 48 <= model_hash_3) {
                        vector_50.m128_i32[0] = maxf(amount_49, vector_distance_3 * vector_50.m128_f32[0]);
                        value_87 = (uint32)value_109 % 3;
                        normalize_vector_192282(entity_position_4[0].m128_f32, &menu_effects_data_27e4ac);
                        build_perpendicular_axes(entity_position_4, &entity_position_3, &model_hash_5);
                        amount_59 = menu_effects_data_27e640[2 * value_87];
                        amount_60 = menu_effects_data_27e640[2 * value_87 + 1];
                        for (kk = 0; kk != 3; ++kk) {
                            amount_61 = *((float *)&model_hash_5 + kk);
                            amount_62 = *((float *)&entity_position_3 + kk);
                            *((float *)&model_hash_4 + kk) = (float)(amount_59 * amount_62) + (float)(amount_60 * amount_61);
                            *((float *)&model_hash_6 + kk) = (float)(amount_59 * amount_61) - (float)(amount_60 * amount_62);
                        }
                        value_90 = 0;
                        pointer_14 = model_hash_7 + 5;
                        while (value_90 != 12) {
                            for (mm = 1; mm < vector_49.m128_i32[0]; ++mm) {
                                value_91 = 0;
                                value_92 = 4;
                                while (1) {
                                    value_39 = value_92-- == 0;
                                    if (value_39)
                                        break;
                                    value_93 = (uint32)(value_91 - 1 < 2) + value_90;
                                    value_94 = (int)((JOIN64(mm, value_91) - 2) >> 32);
                                    amount_68 = vector_50.m128_f32[0] * *(float *)(vector_48.m128_u64[0] + 8 * value_94 + 4);
                                    add_effect_vertex(&entity_position_6, model_hash_7, &model_hash_4, &model_hash_6, pointer_14,
                                                      AS(vec_f4, amount_68 * *((float *)&menu_effects_data_27d880 + 2 * value_93)),
                                                      AS(vec_f4, amount_68 * *((float *)&menu_effects_data_27d880 + 2 * value_93 + 1)),
                                                      *((float *)model_hash_7 + 8) * *(float *)(vector_48.m128_u64[0] + 8 * value_94 + 8));
                                    ++value_91;
                                }
                            }
                            ++value_90;
                        }
                    }
                    value_61 = value_111;
                } else {
                    value_80 = *(int *)vector_48.m128_u64[0];
                    LOW32(current_spawn_particle_data_7) = value_103;
                    vector_47.m128_i8[0] = (value_103 != 0) | ((uint8)(value_63 & 8) >> 3);
                    value_81 = 2 * (vector_47.m128_i8[0] ^ 1u) + 1;
                    if (LOW32(amount_76) + (int)value_81 * (8 * (int)value_80 - 8) <= model_hash_3) {
                        value_82 = value_102;
                        for (nn = 0; nn != 3; ++nn)
                            *((float *)&model_hash_6 + nn) = *(float *)(value_82 + 4 * nn) - *(float *)(value_82 + 4 * nn - 12);
                        pointer_9 = entity_position_4;
                        value_84 = 0;
                        vector_45.m128_i32[0] = value_63;
                        vector_44.m128_u64[0] = value_81;
                        text_3 = (char *)value_80;
                        vector_46.m128_u64[0] = (uint32)(value_81 + 1);
                        vector_43.m128_f32[0] = 4.0 * *(float *)&value_105;
                        while (value_84 != vector_46.m128_u64[0]) {
                            if (vector_47.m128_i8[0]) {
                                if (value_84 < 0) {
                                    amount_51 = (float)(((uint64)value_84 >> 1) | value_84 & 1);
                                    amount_50 = amount_51 + amount_51;
                                } else {
                                    amount_50 = (float)value_84;
                                }
                            } else {
                                amount_50 = menu_effects_data_27e660[3 * value_84];
                            }
                            for (i1 = 0; i1 != 12; i1 += 4LL) {
                                amount_52 = *(float *)((char *)&wide_2 + i1);
                                amount_53 = (float)(amount_50 * *(float *)((char *)&model_hash_6 + i1)) + AT(float, value_61, i1);
                                pointer_9->m128_f32[i1 / 4] = amount_53;
                                *(float *)((char *)buffer_1 + i1) = amount_52 - amount_53;
                            }
                            model_hash_2 = 0;
                            value_98 = 0;
                            vector_50.m128_f32[0] = amount_50;
                            value_85 = 3 * value_84;
                            vector_49.m128_i32[0] = get_vector_distance(buffer_1, &model_hash_2);
                            cross_product_1923da((float *)&model_hash_6, (float *)buffer_1, (float *)&entity_position_3 + 3 * value_84);
                            normalize_vector_192282((float *)&entity_position_3 + 3 * value_84, &menu_effects_data_27e4ac);
                            value_80 = (int64)text_3;
                            if ((uint32)text_3 == 2) {
                                amount_54 = 0.0;
                                if (!(uint32)current_spawn_particle_data_7)
                                    amount_54 = *((float *)model_hash_7 + 6);
                                value_61 = value_111;
                                pointer_10 = (float *)&model_hash_5 + value_84;
                                amount_55 = vector_50.m128_f32[0];
                                amount_56 = minf(maxf(maxf(amount_54, 0.0020000001), (float)(vector_49.m128_f32[0] * 0.00079000002) * 0.75),
                                                 (float)(vector_49.m128_f32[0] * 0.00079000002) * 1.1);
                                *pointer_10 = amount_56;
                            } else {
                                amount_57 = vector_49.m128_f32[0] * vector_43.m128_f32[0];
                                pointer_10 = (float *)&model_hash_5 + value_84;
                                amount_56 =
                                    (float)(vector_50.m128_f32[0] * (float)(*((float *)model_hash_7 + 7) - *((float *)model_hash_7 + 6))) +
                                    *((float *)model_hash_7 + 6);
                                amount_55 = vector_50.m128_f32[0];
                                value_86 = amount_56 <= (float)(vector_49.m128_f32[0] * vector_43.m128_f32[0]);
                                *pointer_10 = amount_56;
                                if (value_86)
                                    amount_56 = amount_57;
                                value_61 = value_111;
                            }
                            if ((uint32)current_spawn_particle_data_7) {
                                *pointer_10 = (float)(1.0 - amount_55) * amount_56;
                                amount_58 = 0.80000001;
                            } else {
                                pointer_11 = (float *)model_hash_7;
                                if ((vector_45.m128_i8[0] & 8) != 0) {
                                    *pointer_10 = amount_56;
                                    amount_58 = (float)(amount_55 * (float)(pointer_11[9] - pointer_11[8])) + pointer_11[8];
                                } else {
                                    *((float *)&model_hash_5 + value_84) = amount_56 * menu_effects_data_27e660[value_85 + 1];
                                    amount_58 = pointer_11[8] * menu_effects_data_27e660[value_85 + 2];
                                }
                            }
                            *((float *)&model_hash_4 + value_84++) = amount_58;
                            pointer_9 = (Vec128 *)((char *)pointer_9 + 12);
                        }
                        model_hash_7 += 5;
                        value_88 = 0;
                        value_112 = 2 * ((uint32)value_80 == 2) - 1;
                        value_96 = vector_44.m128_u32[0];
                        while (value_88 != value_96) {
                            value_110 = value_88;
                            vector_44.m128_u64[0] = value_88 + 1;
                            entity_position_7 = &buffer_2[3 * value_88];
                            value_89 = value_112;
                            text_4 = (char *)entity_position_4 + 12 * value_88;
                            entity_position_5 = (char *)&entity_position_3 + 12 * value_88;
                            pointer_16 = &entity_position_4[0].m128_i8[12 * value_88 + 12];
                            while (value_89 <= 1) {
                                vector_42.m128_i32[0] = value_89;
                                vector_43.m128_f32[0] = (float)value_89;
                                for (i2 = 1; i2 < value_80; ++i2) {
                                    amount_63 = -1.0;
                                    if ((uint32)value_80 != 2)
                                        amount_63 = vector_43.m128_f32[0] * *(float *)(vector_48.m128_u64[0] + 8 * i2 - 4);
                                    vector_47.m128_f32[0] = amount_63;
                                    text_2 = text_4;
                                    entity_position = entity_position_5;
                                    pointer_12 = model_hash_7;
                                    amount_64 = vector_43.m128_f32[0] * *(float *)(vector_48.m128_u64[0] + 8 * i2 + 4);
                                    amount_65 = *((float *)&model_hash_4 + value_110);
                                    LOW32(current_spawn_particle_data_7) = *(uint32 *)(vector_48.m128_u64[0] + 8 * i2);
                                    vector_45.m128_f32[0] = amount_65;
                                    vector_50.m128_f32[0] = amount_64;
                                    vector_46.m128_i32[0] = *((uint32 *)&model_hash_5 + value_110);
                                    vector_49.m128_i32[0] = *(uint32 *)(vector_48.m128_u64[0] + 8 * i2 + 8);
                                    add_effect_vertex(&entity_position_6, text_4, entity_position_5, entity_position_5, model_hash_7,
                                                      AS(vec_f4, amount_63 * vector_46.m128_f32[0]), AS(vec_f4, 0.0),
                                                      *(float *)&current_spawn_particle_data_7 * amount_65);
                                    add_effect_vertex(&entity_position_6, text_2, entity_position, entity_position, pointer_12,
                                                      AS(vec_f4, vector_46.m128_f32[0] * vector_50.m128_f32[0]), AS(vec_f4, 0.0),
                                                      vector_45.m128_f32[0] * vector_49.m128_f32[0]);
                                    entity_position_2 = entity_position_7;
                                    pointer_13 = pointer_16;
                                    amount_66 = *((float *)&model_hash_4 + vector_44.m128_u64[0]);
                                    vector_46.m128_i32[0] = *((uint32 *)&model_hash_5 + vector_44.m128_u64[0]);
                                    amount_67 = vector_46.m128_f32[0] * vector_50.m128_f32[0];
                                    vector_50.m128_f32[0] = amount_66;
                                    add_effect_vertex(&entity_position_6, pointer_16, entity_position_7, entity_position_7, pointer_12,
                                                      AS(vec_f4, amount_67), AS(vec_f4, 0.0), amount_66 * vector_49.m128_f32[0]);
                                    add_effect_vertex(&entity_position_6, pointer_13, entity_position_2, entity_position_2, pointer_12,
                                                      AS(vec_f4, vector_46.m128_f32[0] * vector_47.m128_f32[0]), AS(vec_f4, 0.0),
                                                      vector_50.m128_f32[0] * *(float *)&current_spawn_particle_data_7);
                                    value_80 = (int64)text_3;
                                }
                                value_89 = vector_42.m128_i32[0] + 2;
                            }
                            value_88 = vector_44.m128_u64[0];
                            value_61 = value_111;
                        }
                    }
                }
            }
        LABEL_210:
            value_108 += 56;
            value_102 += 56;
            value_61 += 56;
            value_62 = value_109 + 1;
        }
    }
    return result;
}

// Adds a particle with position and velocity.
int64 add_particle_simple(int64 arg_1, int64 entity_position, int64 arg_2, double amount_1, double amount_2) {
    return add_particle(arg_1, entity_position, entity_position, arg_2, 1, AS(vec_f4, amount_1), AS(vec_f4, amount_2));
}

// Adds a particle and sets two extra size or life values.
int64 add_particle_with_life(double amount_1, float amount_2, double amount_3, float amount_4, int64 arg_1, int64 arg_2, int64 model_hash,
                             int64 arg_3, int64 arg_4) {
    int64 result;

    result = add_particle(arg_1, arg_2, model_hash, arg_3, arg_4, AS(vec_f4, amount_1), AS(vec_f4, amount_3));
    AT(float, result, 28) = amount_2;
    AT(float, result, 36) = amount_4;
    return result;
}

// Emits eight particles in random directions around a normal.
int64 emit_spark_burst(int64 arg_1, int64 arg_2, int64 entity_position, int arg_3, float amount_1) {
    uint64 value_1;
    float random_signed_float_2, amount_2, amount_3, amount_4, amount_5, amount_8, amount_9, random_signed_float_3, random_signed_float_4;
    int64 value_2, result, entity_position_3, value_3;
    double amount_6, amount_7;
    int model_hash_2;
    uint8 model_hash[12];
    float entity_position_2[3];

    value_1 = 0;
    amount_9 = amount_1;
    entity_position_3 = arg_2;
    value_3 = arg_1;
    model_hash_2 = arg_3;
    while (value_1 != 8) {
        random_signed_float_4 = random_signed_float((uint32 *)&model_hash_2);
        random_signed_float_2 = random_signed_float((uint32 *)&model_hash_2);
        value_2 = 0;
        random_signed_float_3 = random_signed_float_2;
        while (value_2 != 3) {
            if (value_1 > 2) {
                amount_2 = (float)(0.40000001 * *(float *)(entity_position + 4 * value_2)) + random_signed_float((uint32 *)&model_hash_2);
                random_signed_float_2 = random_signed_float_3;
            } else {
                amount_2 = *(float *)(entity_position + 4 * value_2);
            }
            entity_position_2[value_2++] = amount_2;
        }
        amount_3 = (float)(random_signed_float_4 * 0.02) + 0.039999999;
        amount_4 = (float)(random_signed_float_2 * 0.025) + 0.079999998;
        amount_5 = 0.30000001;
        if (value_1 < 3) {
            amount_3 = menu_effects_data_27e4d0[3 * value_1];
            amount_4 = menu_effects_data_27e4d0[3 * value_1 + 1];
            amount_5 = menu_effects_data_27e4d0[3 * value_1 + 2];
        }
        random_signed_float_4 = amount_3;
        random_signed_float_3 = amount_4;
        amount_8 = amount_5;
        normalize_vector_192282(entity_position_2, &menu_effects_data_27e4ac);
        add_scaled_vector(entity_position_3, entity_position_2, model_hash, random_signed_float_4 * amount_9);
        *(uint64 *)&amount_6 = LOW32(amount_9);
        *(uint64 *)&amount_7 = LOW32(amount_9);
        *(float *)&amount_7 = amount_9 * random_signed_float_3;
        *(float *)&amount_6 = amount_9 * amount_8;
        result = add_particle_simple(value_3, model_hash, &menu_effects_data_27e4b8, amount_7, amount_6);
        ++value_1;
    }
    return result;
}

// Takes the next of 1024 particle slots and fills it.
char *add_particle(int64 arg_1, int64 arg_2, int64 arg_3, int64 *pointer_1, char arg_4, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int64 value_1, value_3, value_4;
    int value_2;
    int128 wide_1;
    char *result;

    value_1 = AT(int, arg_1, 255408);
    if (value_1 > 1023) {
        result = (char *)&menu_effects_data_2f5b84;
    } else {
        AT(uint32, arg_1, 255408) = value_1 + 1;
        result = (char *)(arg_1 + 56 * value_1 + 198056);
    }
    value_2 = *((uint32 *)pointer_1 + 2);
    value_3 = AT(uint64, arg_3, 4);
    value_4 = *pointer_1;
    DWORD2(wide_1) = AT(uint32, arg_2, 8);
    HIGH32(wide_1) = *(uint32 *)arg_3;
    *(uint64 *)&wide_1 = *(uint64 *)arg_2;
    *(uint128 *)result = wide_1;
    *((uint64 *)result + 2) = value_3;
    AT(Vec128, result, 24) = v_shufps(vector_1, vector_2, 0);
    *((uint64 *)result + 5) = value_4;
    *((uint32 *)result + 12) = value_2;
    result[52] = arg_4;
    result[53] = 0;
    *((uint16 *)result + 27) = 0;
    return result;
}

// Adds a particle with a normalized direction, color kind and size.
int64 add_directed_particle(int64 arg_1, int arg_2, int64 entity_position, int64 *pointer_1, int64 arg_3, int arg_4, float amount_1,
                            float amount_2, float amount_3) {
    int64 value_1, result, entity_position_2, value_4;
    char value_2;
    int value_3, value_5, value_6;
    float amount_4, amount_5, amount_6;

    amount_4 = amount_3;
    amount_5 = amount_2;
    value_1 = *pointer_1;
    value_6 = arg_2;
    amount_6 = amount_1;
    entity_position_2 = value_1;
    value_4 = 1065353216;
    value_3 = 0;
    value_5 = 0;
    normalize_vector_192282((float *)&entity_position_2, &value_4);
    result = add_particle(arg_1, entity_position, &entity_position_2, arg_3, arg_4 | 0x10u, AS(vec_f4, amount_6), AS(vec_f4, amount_5));
    value_2 = value_6;
    AT(float, result, 36) = amount_4;
    AT(uint8, result, 53) = value_2;
    return result;
}

// Finds or creates one of 12 anchor objects that particles follow.
uint64 get_particle_anchor_slot(int64 arg_1, uint32 arg_2, int64 arg_3, int arg_4) {
    int64 value_1, value_2, value_5, value_6, ped_weapon_manager, value_7, value_8, j, k;
    uint64 i;
    uint32 value_3;
    int value_4;
    float amount_1;
    char *text_1;
    uint64 *pointer_1;
    char *text_2;
    int64 *pointer_2;
    uint8 buffer_1[68];
    float buffer_2[3];
    char *text_3;

    value_1 = AT(int, arg_1, 255404);
    text_1 = (char *)0x30428LL + arg_1;
    pointer_1 = (uint64 *)(arg_1 + 197680);
    value_2 = (uint32)value_1 & ~(AT(int, arg_1, 255404) >> 31);
    for (i = 0; value_2 != i; ++i) {
        if (*((uint32 *)pointer_1 - 2) == arg_2 && *((uint32 *)pointer_1 - 1) == arg_4) {
            if (i > 0xB)
                return (uint32)-1;
            else
                return *pointer_1 == 0 ? -1 : (uint32)i;
        }
        pointer_1 += 4;
    }
    value_3 = -1;
    if ((uint32)value_1 != 12) {
        value_4 = value_1 + 1;
        value_5 = 32 * value_1;
        text_3 = (char *)0x30428LL + arg_1;
        AT(uint32, arg_1, 255404) = value_4;
        *(uint32 *)&text_1[value_5] = arg_2;
        *(uint32 *)&text_1[value_5 + 4] = arg_4;
        *(uint64 *)&text_1[value_5 + 24] = 0;
        *(uint128 *)&text_1[value_5 + 8] = 0u;
        if (resolve_ped_handle(arg_2, arg_3))
            value_6 = game_798130(arg_2);
        else
            value_6 = 0;
        if ((uint32)is_valid_pointer(value_6))
            ped_weapon_manager = game_792A50(value_6 + 5136, 0);
        else
            ped_weapon_manager = 0;
        if ((uint32)is_valid_pointer(ped_weapon_manager) && AT(uint32, ped_weapon_manager, 16) == arg_4)
            value_7 = AT(uint64, ped_weapon_manager, 832);
        else
            value_7 = 0;
        if ((uint32)is_valid_pointer(value_7) && AT(uint8, value_7, 48) == 4) {
            text_2 = &text_3[value_5];
            pointer_2 = (int64 *)&text_3[value_5 + 8];
            get_entity_bone_matrix(ped_weapon_manager, buffer_1);
            get_entity_coords_3d(value_7, buffer_2);
            value_8 = value_7 + 64;
            for (j = 0; j != 3; ++j) {
                amount_1 = *(float *)&text_2[4 * j + 16];
                for (k = 0; k != 3; ++k) {
                    amount_1 = (float)((float)(*(float *)&buffer_1[4 * k + 48] - buffer_2[k]) * *(float *)(value_8 + 4 * k)) + amount_1;
                    *(float *)&text_2[4 * j + 16] = amount_1;
                }
                value_8 += 16;
            }
            *pointer_2 = value_7;
            return (uint32)value_2;
        }
    }
    return value_3;
}

// ============================================================================
//  Game Effects
// ============================================================================

// Probably: calls one native to end something the menu started and clears the flag.
int64 stop_held_native_effect(void) {
    int64 result;

    if (scene_load_handle)
        result = call_native_with_arguments(NATIVE_LOAD_SCENE_STOP, 0, 0, 0, 0, 0);
    scene_load_handle = 0;
    return result;
}

// Probably: finds an entry of type 4 in a game list matching a size.
int64 find_effect_resource(uint32 arg_1, float amount_1) {
    int64 value_1, result, value_2;

    if ((*(uint64 *)GAME_E090980) == 0 || (*(uint64 *)GAME_E090988) >= 0x40u)
        return 0;
    value_1 = 0;
    result = 0;
    while (48LL * (*(uint64 *)GAME_E090988) != value_1) {
        value_2 = *(uint64 *)((*(uint64 *)GAME_E090980) + value_1 + 8);
        if (amount_1 == *(float *)((*(uint64 *)GAME_E090980) + value_1 + 4) && value_2 != 0 &&
            arg_1 < *(uint16 *)((*(uint64 *)GAME_E090980) + value_1 + 16) && *(uint16 *)(value_2 + 16LL * arg_1 + 8) == 4) {
            return *(uint64 *)(value_2 + 16LL * arg_1);
        }
        value_1 += 48;
    }
    return result;
}

// Fetches the target handle and resolves it to the player, held item or vehicle by the chosen mode.
int64 get_effect_target_entity(uint64 *pointer_1) {
    int64 result, stored_entity_handle;
    int128 job_entity[2];

    result = get_alive_player_target(job_entity);
    *(uint128 *)pointer_1 = job_entity[0];
    if (!result)
        return 0;
    if (effect_target_mode) {
        if (effect_target_mode == 1) {
            stored_entity_handle = load_stored_entity_handle(pointer_1, 0);
        } else {
            get_ped_vehicle(job_entity, pointer_1);
            stored_entity_handle = get_entity_from_handle(pointer_1);
        }
        return validate_effect_target(stored_entity_handle);
    }
    return result;
}

// Checks that at least the requested number of the 32 effect slots are free.
int64 has_free_effect_slots(int arg_1) {
    uint64 i;
    int64 value_1;
    uint32 *pointer_1;

    pointer_1 = (uint32 *)(tornado_effect_state + 248);
    for (i = 0; i <= 0x1F && arg_1 > 0; ++i) {
        value_1 = *pointer_1 <= 0;
        pointer_1 += 4;
        arg_1 -= value_1;
    }
    return arg_1 <= 0;
}

// Polls eight effect asset handles and stores whether any is still not ready.
int64 update_effect_asset_states(void) {
    int value_1;
    int64 i, result;

    value_1 = 0;
    for (i = 836; i != 868; i += 4) {
        result = (uint32)remove_tornado_effect((int *)(i + tornado_effect_state), *(uint64 *)(tornado_effect_state + 2 * i - 800), 8) ^ 1;
        value_1 |= result;
    }
    AT(uint32, tornado_effect_state, 800) = value_1;
    return result;
}

// Sets the color of a running looped particle effect from the chosen color index.
char set_looped_effect_color(int arg_1, uint32 arg_2) {
    char result;
    Vec256 vector_1, vector_2;
    int64 value_1;

    value_1 = 0;
    *(uint128 *)&vector_2.m256_f32[4] = 0u;
    *(uint128 *)vector_2.m256_f32 = (uint64)arg_1;
    memset(&vector_1, 0, sizeof(vector_1));
    result = arg_1 <= 0;
    if (arg_1 > 0 && (int)arg_2 > 0) {
        get_effect_color_rgb(arg_2, (uint32)menu_frame_counter >> (is_frame_rate_high != 0), (int64)&vector_2.m256_f32[2]);
        return call_native_guarded(NATIVE_SET_PARTICLE_FX_LOOPED_COLOUR, &vector_2, 5u, &vector_1);
    }
    return result;
}

// Returns the color index to use for an effect, falling back to the given value.
int64 resolve_effect_color_index(int64 arg_1, uint32 arg_2) {
    int theme_color;
    uint32 value_1;
    int buffer_1[5];

    theme_color = get_theme_color(arg_1, arg_2 == 7, buffer_1);
    value_1 = ((uint32)arg_1 == 8) + 7;
    if (!theme_color)
        return arg_2;
    return value_1;
}

// Returns the entity only if its ped or vehicle check passes.
int64 validate_effect_target(int64 stored_entity_handle) {
    int value_1, is_entity_vehicle_2;
    int64 stored_entity_handle_2;

    if (!stored_entity_handle)
        return 0;
    value_1 = AT(uint8, stored_entity_handle, 48);
    stored_entity_handle_2 = stored_entity_handle;
    if (value_1 == 2) {
        is_entity_vehicle_2 = is_entity_vehicle(stored_entity_handle);
    } else {
        if (value_1 != 3)
            return stored_entity_handle_2;
        is_entity_vehicle_2 = is_ped_safe_to_use(stored_entity_handle);
    }
    if (!is_entity_vehicle_2)
        return 0;
    return stored_entity_handle_2;
}

// Turns a color index (presets, rainbow, custom) into three float color channels.
int64 get_effect_color_rgb(uint32 arg_1, uint32 arg_2, int64 arg_3) {
    int64 value_1, result;
    uint32 value_2;
    uint64 value_3;
    int value_4;
    uint32 buffer_1[5];

    buffer_1[0] = 0xFFFFFF;
    if (arg_1 == 6) {
        convert_hue_to_rgb_18f0fa(arg_2, &value_3);
    } else if (arg_1 < 7) {
        value_1 = 3LL * arg_1;
        value_2 = *(uint16 *)&data_27d658[value_1 - 3];
        LOW32(value_1) = data_27d658[value_1 - 1];
        value_3 = v_pmovzxbd((Vec128)value_2).m128i_u64[0];
        value_4 = value_1;
    } else {
        get_theme_color((arg_1 != 7) + 7, 1, (int *)buffer_1);
        unpack_rgb_color(buffer_1[0], &value_3);
    }
    for (result = 0; result != 3; ++result)
        *(uint64 *)(arg_3 + 8 * result) = AS_UINT32((float)*((uint32 *)&value_3 + result) / 255.0);
    return result;
}

// Sets up time and distance scaled drawing and runs a geometry callback at an object.
uint64 draw_effect_at_object(uint32 *pointer_1, float *pointer_2, void (*pointer_3)(uint64 *, float *), vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    uint64 result, value_4;
    Vec128 vector_2, vector_3, vector_6, vector_7;
    int value_1, value_6, value_8;
    bool value_2;
    uint32 value_3;
    float amount_1, amount_2;
    int64 i, value_5, value_7, value_9;
    Vec128 vector_4, vector_5;
    float buffer_1[3];

    vector_7 = vector_1;
    vector_6 = v_blendvps((Vec128)0x3F800000u,
                          v_blendvps((Vec128)0x3F800000u, (Vec128)(*(uint64 *)GAME_DB9B164),
                                     v_cmpltss((Vec128)(*(uint64 *)GAME_DB9B164), (Vec128)0x43480000u)),
                          v_cmpltss((Vec128)0x3F800000u, (Vec128)(*(uint64 *)GAME_DB9B164)));
    result = unpack_packed_position(GAME_DC269A0, buffer_1);
    vector_2 = (Vec128)0x3F800000u;
    vector_3.m128_i32[0] = vector_7.m128_i32[0];
    vector_3.m128_i32[1] = vector_7.m128_i32[0];
    vector_3.m128_i32[2] = vector_7.m128_i32[0];
    vector_3.m128_i32[3] = vector_7.m128_i32[0];
    vector_2.m128_f32[0] = (float)(vector_6.m128_f32[0] * 0.029999999) + 1.0;
    amount_2 = (float)(vector_6.m128_f32[0] * 0.079999998) + 1.0;
    vector_7 = vector_2;
    value_1 = 1;
    vector_4 = v_unpcklpd((Vec128)v_mulps(vector_3, (Vec128)menu_effects_block_242630), (Vec128)(*(int128 *)0x241A30LL));
    while (value_1 >= 0) {
        value_5 = 0xA2800000000LL;
        value_6 = value_1;
        value_8 = 0;
        value_7 = 0;
        value_2 = value_1-- == 0;
        vector_5 = vector_4;
        value_9 = 1065353216;
        value_3 = 16;
        amount_1 = vector_7.m128_f32[0];
        if (value_2)
            value_3 = 1;
        else
            amount_1 = amount_2;
        result = allocate_vertex_batch(pointer_1, 2600, pointer_2, 0, value_3, amount_1 * vector_6.m128_f32[0]);
        value_4 = result;
        if (!result)
            break;
        for (i = 0; i != 3; ++i)
            *((float *)&value_7 + i) = buffer_1[i] - pointer_2[i];
        pointer_3(&value_4, pointer_2);
        result = pop_render_state_entry(pointer_1, value_5);
    }
    return result;
}

// Requests the assets of one effect entry and reports when all four are ready.
int64 load_effect_assets(int64 arg_1, int64 arg_2, int arg_3) {
    int64 value_1, value_4, value_5, value_7, j, value_9, value_11, i, current_tornado_effect_state, value_12, value_13;
    int value_2, value_3, value_8, value_14;
    int64 value_6;
    bool value_10;

    value_1 = (uint32)arg_1;
    value_2 = arg_3;
    value_3 = arg_1;
    value_4 = 40LL * (uint32)arg_1;
    value_5 = AT(uint64, tornado_effect_state, value_4);
    if (!arg_2) {
        if (!value_5)
            goto LABEL_19;
    LABEL_15:
        if (has_free_effect_slots(4)) {
            value_11 = 40 * value_1;
            value_14 = value_2;
            for (i = 0;; i += 4) {
                current_tornado_effect_state = tornado_effect_state;
                value_12 = tornado_effect_state + value_11;
                if (i == 16)
                    break;
                remove_tornado_effect((int *)(i + value_11 + 16 + tornado_effect_state), AT(uint64, value_12, 8), value_3);
            }
            *(uint64 *)value_12 = arg_2;
            value_6 = arg_2 != 0;
            AT(uint32, value_12, 32) = value_14;
            *(uint64 *)(tornado_effect_state + value_11 + 8) = game_2CD14D0(current_tornado_effect_state);
            return value_6;
        }
    LABEL_19:
        LOW32(value_6) = 0;
        return value_6;
    }
    if (arg_2 != value_5) {
    LABEL_14:
        if (!game_2CD14D0(arg_1))
            goto LABEL_19;
        goto LABEL_15;
    }
    value_13 = (uint32)arg_1;
    if (arg_3 != *(uint32 *)(value_4 + tornado_effect_state + 32)) {
        value_9 = 0;
        *(uint32 *)(value_4 + tornado_effect_state + 32) = arg_3;
        while (value_9 != 4) {
            arg_1 = *(uint32 *)(value_4 + 16 + tornado_effect_state + 4 * value_9);
            set_particle_value(arg_1, (float)arg_3 * 0.1);
            ++value_9;
        }
    }
    LOW32(value_6) = 0;
    if (!((value_3 + menu_frame_counter) % 0x1Eu)) {
        value_7 = value_4 + 16;
        value_8 = 0;
        for (j = 0; j != 4; ++j) {
            arg_1 = *(uint32 *)(value_7 + tornado_effect_state + 4 * j);
            value_8 |= does_particle_exist(arg_1);
        }
        value_1 = value_13;
        value_10 = value_8 == 0;
        value_2 = arg_3;
        if (!value_10)
            goto LABEL_19;
        goto LABEL_14;
    }
    return value_6;
}

// Starts the effect on up to four bones, or once on the body if none exist.
int64 start_effect_on_body_bones(uint32 arg_1, uint32 arg_2, int64 text, uint32 *pointer_1, float amount_1) {
    int value_1;
    int64 value_2, result;
    uint32 value_3;

    value_1 = 0;
    value_2 = 0;
    result = arg_1 ^ 1;
    body_effect_bone_count += result;
    while (value_2 != 16) {
        value_3 = *(uint32 *)((char *)&menu_effects_data_241790 + value_2);
        result = get_entity_bone_index((int128 *)text, value_3);
        if ((int)result >= 0) {
            result = start_colored_effect(arg_1, arg_2, text, value_3, 0, 30 * body_effect_bone_count, amount_1);
            if (pointer_1)
                pointer_1[value_1] = result;
            ++value_1;
        }
        value_2 += 4;
    }
    if (!value_1) {
        result = start_colored_effect(arg_1, arg_2, text, 0, &menu_effects_data_27da20, 30 * body_effect_bone_count, amount_1);
        if (pointer_1)
            *pointer_1 = result;
    }
    return result;
}

// Saves an entity's alpha, hides it, and restores it later.
int64 set_entity_hidden_for_effect(int128 *pointer_1, int64 arg_1) {
    int64 result, current_tornado_effect_state;
    int value_1;
    uint64 value_2;
    Vec256 vector_1;
    int128 wide_1, wide_2;
    uint64 *pointer_2;

    result = tornado_effect_state;
    wide_1 = *pointer_1;
    wide_2 = 0u;
    memset(&vector_1, 0, sizeof(vector_1));
    value_1 = AT(uint32, tornado_effect_state, 768);
    if ((uint32)arg_1) {
        if (value_1)
            return result;
        call_native_guarded(NATIVE_GET_ENTITY_PROOFS, &wide_1, 2u, &vector_1);
        current_tornado_effect_state = tornado_effect_state;
        value_2 = LOW8(vector_1.m256_f32[0]) | 2u;
        AT(uint32, tornado_effect_state, 772) = LOW8(vector_1.m256_f32[0]) & 2;
        AT(uint128, current_tornado_effect_state, 752) = *pointer_1;
        AT(uint32, current_tornado_effect_state, 768) = 1;
        goto LABEL_7;
    }
    if (value_1) {
        pointer_2 = (uint64 *)(tornado_effect_state + 752);
        wide_1 = AT(uint128, tornado_effect_state, 752);
        AT(uint32, tornado_effect_state, 768) = 0;
        result = get_entity_from_handle(pointer_2);
        if (result) {
            call_native_guarded(NATIVE_GET_ENTITY_PROOFS, &wide_1, 2u, &vector_1);
            value_2 = LOW8(vector_1.m256_f32[0]) & 0xFD | (uint64)AT(int, tornado_effect_state, 772);
        LABEL_7:
            *(uint64 *)&wide_2 = value_2;
            return call_native_guarded(NATIVE_SET_ENTITY_PROOFS, &wide_1, 4u, &vector_1);
        }
    }
    return result;
}

// Sets the effect color, starts the particle effect, then resets the color.
int64 start_colored_effect(int arg_1, int arg_2, int64 arg_3, int arg_4, int64 arg_5, uint32 arg_6, float amount_1) {
    int effect_color_index, effect_color_index_2;
    uint32 particle_effect, value_1;
    Vec256 vector_1;
    float amount_2;
    uint64 buffer_1[4];
    uint32 *pointer_1;
    int128 *pointer_2;

    amount_2 = amount_1;
    pointer_1 = (uint32 *)arg_5;
    value_1 = arg_4;
    pointer_2 = (int128 *)arg_3;
    memset(&vector_1, 0, sizeof(vector_1));
    effect_color_index = resolve_effect_color_index(8, particle_color_choice);
    effect_color_index_2 = 0;
    if (!arg_1)
        effect_color_index_2 = effect_color_index;
    if (effect_color_index_2 > 0) {
        get_effect_color_rgb(effect_color_index_2, arg_6, buffer_1);
        call_native_guarded(NATIVE_SET_PARTICLE_FX_NON_LOOPED_COLOUR, buffer_1, 3u, &vector_1);
    }
    particle_effect = start_particle_effect((uint32)arg_1, (uint32)arg_2, 2373904949LL, pointer_2, value_1, pointer_1, amount_2);
    if (effect_color_index_2 > 0) {
        buffer_1[2] = 3212836864LL;
        buffer_1[1] = 3212836864LL;
        buffer_1[0] = 3212836864LL;
        call_native_guarded(NATIVE_SET_PARTICLE_FX_NON_LOOPED_COLOUR, buffer_1, 3u, &vector_1);
    }
    return particle_effect;
}

// Probably: completes a queued job once the matching game state is reached.
int64 finish_pending_effect_job(void) {
    int64 current_rewind_effect_job_data, result;

    current_rewind_effect_job_data = rewind_effect_job_data;
    *(int *)((char *)((int *)0x2D000CLL) + rewind_effect_job_data) = 0;
    advance_aligned_offset(0);
    if (rewind_effect_job_state == 1 ||
        (result = (uint32)rewind_effect_job_state, rewind_effect_job_state == 2) && (integrity_block_frame || is_menu_shutting_down)) {
        result = read_game_global_pointer(GAME_EBBB860);
        if (result == *(int64 *)((char *)((int64 *)0x2D0000LL) + current_rewind_effect_job_data))
            return release_effect_job_buffer(current_rewind_effect_job_data);
    }
    return result;
}

// Atomically clears the job's buffer flags.
int64 release_effect_job_buffer(int64 arg_1) {
    int64 result;

    atomic_exchange((volatile int64 *)(*(int64 *)((char *)((int64 *)0x2D0000LL) + arg_1) + 8), 0);
    result = *(int64 *)((char *)((int64 *)0x2D0000LL) + arg_1);
    AT(uint8, result, 249107) = 0;
    atomic_exchange(&rewind_effect_job_state, 0);
    return result;
}

// Returns elapsed seconds since a start time divided by the duration factor.
float get_effect_age_scaled(uint64 *pointer_1, int64 arg_1) {
    return (float)((float)(arg_1 - *pointer_1) * 0.000001) / maxf(get_effect_duration_factor(), 1.0);
}

// Returns a duration multiplier from the speed setting.
float get_effect_duration_factor(void) {
    if ((uint32)time_effect_duration_choice > 3)
        return 1.0;
    else
        return (float)(time_effect_duration_choice + 1) * 0.5;
}

// Builds a request record from an entry and looks up its object.
int64 resolve_effect_resource(int64 arg_1) {
    int128 remote_projectile, wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    int64 value_1;

    wide_10 = 0u;
    wide_11 = 0u;
    wide_8 = 0u;
    wide_9 = 0u;
    wide_6 = 0u;
    wide_7 = 0u;
    wide_4 = 0u;
    wide_5 = 0u;
    wide_2 = 0u;
    wide_3 = 0u;
    remote_projectile = 0u;
    wide_1 = 0u;
    value_1 = 0;
    HIGH32(remote_projectile) = AT(uint32, arg_1, 64);
    *((uint64 *)&wide_1 + 1) = AT(uint64, arg_1, 56);
    return resolve_hit_target_slot(&remote_projectile);
}

// Frees effect entries that no active particle group uses anymore.
int64 release_finished_effect_entities(int arg_1) {
    int64 result, value_1, value_5, entity;
    int value_2;
    uint64 value_3;
    int value_4;
    bool value_6;
    char *text_1;
    uint8 *pointer_1;

    result = 0;
    while (result != 8) {
        value_1 = result + 1;
        value_2 = 0;
        value_3 = 0;
        text_1 = (char *)(spawn_particle_data + 255529);
        while (!arg_1 && value_3 < 0x18) {
            value_4 = value_1 == *text_1;
            ++value_3;
            text_1 += 4904;
            value_2 |= value_4;
        }
        value_5 = 24 * result;
        value_6 = effect_entity_slots[value_5 + 20] == 0;
        pointer_1 = &effect_entity_slots[value_5];
        result = value_1;
        if (!value_6) {
            result = value_1;
            if (!value_2) {
                if (pointer_1[8] && ((entity = get_entity_by_script_index(*(uint32 *)pointer_1)) == 0 ||
                                     (remove_entity_from_world(entity), pointer_1[8])) ||
                    (result = value_1, (uint32)(menu_frame_counter - *((uint32 *)pointer_1 + 4)) >= 0x259)) {
                    pointer_1[20] = 0;
                    result = value_1;
                }
            }
        }
    }
    return result;
}

// Pushes a pointer onto the game's release queue after a short delay.
int64 queue_deferred_release(int64 arg_1) {
    int64 result;
    int value_1;

    if (!*(uint64 *)arg_1)
        return 1;
    result = 0;
    if ((uint32)(menu_frame_counter - AT(uint32, arg_1, 20)) >= 0x10) {
        game_401050(GAME_E7B5380);
        value_1 = ((*(uint64 *)GAME_E7B53A4) + 1) & 0xFFF;
        if (value_1 != (*(uint64 *)GAME_E7B53A0)) {
            *(uint64 *)(8LL * (((*(uint64 *)GAME_E7B53A4) + 1) & 0xFFF) + GAME_E7B53B0) = *(uint64 *)arg_1;
            (*(uint64 *)GAME_E7B53A4) = value_1;
            *(uint64 *)arg_1 = 0;
        }
        game_401000(GAME_E7B5380);
        return *(uint64 *)arg_1 == 0;
    }
    return result;
}

// Returns seconds elapsed for an effect including its offset.
float get_effect_elapsed_seconds(int64 arg_1, int64 arg_2) {
    return (float)((float)(AT(uint64, arg_1, 32) - arg_2) * 0.000001) + AT(float, arg_1, 40);
}

// Returns the entity an effect is bound to if it is still the same.
int64 resolve_effect_entity(int64 arg_1) {
    int64 value_1, entity, entity_2, entity_model_hash, result;

    value_1 = AT(char, arg_1, 97);
    if (!AT(uint8, arg_1, 97) || !*((uint8 *)&effect_entity_slots + 24 * value_1 - 16))
        return 0;
    entity = get_entity_by_script_index(*((uint32 *)&effect_entity_slots + 6 * value_1 - 6));
    if (!entity)
        return 0;
    entity_2 = entity;
    if (AT(uint8, entity, 48) != 4)
        return 0;
    entity_model_hash = get_entity_model_hash(entity);
    result = 0;
    if (entity_model_hash == AT(uint64, arg_1, 16))
        return entity_2;
    return result;
}

// ============================================================================
//  Beams And Glows
// ============================================================================

// Draws all queued world shapes through a script call and empties the queue.
int64 draw_queued_marker_lines() {
    int64 i, result, value_2, value_3, text, value_6, value_7, value_8;
    int value_1, value_4, value_5;
    uint64 *pointer_1;
    uint8 buffer_1[32];

    pointer_1 = &menu_effects_data_2e36d0;
    for (i = 0;; ++i) {
        result = marker_line_count;
        if (i >= marker_line_count)
            break;
        value_1 = *((uint32 *)pointer_1 - 2);
        value_2 = *(pointer_1 - 2);
        value_3 = *pointer_1;
        value_6 = 1109393408;
        value_7 = value_3;
        value_8 = 0;
        text = value_2;
        value_4 = value_1;
        value_5 = 0;
        call_native_guarded(NATIVE_REMOVE_MODEL_HIDE, &text, 5u, buffer_1);
        pointer_1 += 3;
    }
    marker_line_count = 0;
    return result;
}

// Draws a soft glowing line from a point as several offset ribbons.
int64 draw_glow_line(int64 arg_1, float *pointer_1, int64 arg_2, float amount_1, float amount_2) {
    Vec128 vector_1, vector_2;
    int64 result, i, value_1;
    double amount_3, amount_4;
    uint64 entity_position_2;
    float amount_5, amount_6, amount_7;
    float *pointer_2;
    uint8 entity_position[12];
    uint8 buffer_1[12];

    amount_6 = amount_1;
    vector_1 = (Vec128)AT(uint64, arg_1, 20);
    vector_2 = (Vec128) * (uint64 *)pointer_1;
    amount_7 = amount_2;
    entity_position_2 = v_subps(vector_1, vector_2).m128_u64[0];
    amount_5 = AT(float, arg_1, 28) - pointer_1[2];
    result = (uint32)(AT(uint32, arg_1, 8) + 24);
    if ((int)result <= AT(uint32, arg_1, 12)) {
        normalize_vector_192282((float *)&entity_position_2, &menu_effects_data_27d868);
        build_perpendicular_axes(&entity_position_2, entity_position, buffer_1);
        pointer_2 = (float *)&menu_effects_data_27d884;
        for (result = 0; (uint32)result <= 0xB; result = value_1 + 2) {
            value_1 = result;
            add_effect_vertex(arg_1, pointer_1, entity_position, buffer_1, arg_2, AS(vec_f4, 0.0), AS(vec_f4, 0.0), amount_7);
            for (i = 0; i != 3; ++i) {
                *(uint64 *)&amount_3 = LOW32(amount_6);
                *(uint64 *)&amount_4 = LOW32(amount_6);
                *(float *)&amount_4 = amount_6 * pointer_2[2 * i - 1];
                *(float *)&amount_3 = amount_6 * pointer_2[2 * i];
                add_effect_vertex(arg_1, pointer_1, entity_position, buffer_1, arg_2, AS(vec_f4, amount_4), AS(vec_f4, amount_3), 0.0);
            }
            pointer_2 += 4;
        }
    }
    return result;
}

// Draws layered glow lines with width and alpha based on camera distance.
void draw_glow_line_layers(int64 arg_1, int64 text, int64 arg_2, int64 arg_3) {
    int value_1, value_2;
    Vec128 vector_1, vector_2, vector_3, current_portal_effect_animation_phase, vector_4;
    float amount_1, amount_2, amount_3, amount_4, vector_distance, amount_5, amount_6, amount_7, amount_8, amount_9;
    int64 value_3, value_4;
    float buffer_1[3];

    value_4 = arg_3;
    if ((uint32)is_glow_line_override_on)
        value_1 = int_2f5138;
    else
        *(float *)&value_1 = 3.6000001;
    amount_9 = *(float *)&value_1;
    value_2 = 0;
    amount_1 = 1.4 / maxf(get_vector_distance(arg_2, &menu_effects_data_27d8e8), 1.0);
    vector_1 = (Vec128)0x3FB33333u;
    vector_1.m128_f32[0] = amount_1;
    vector_2 = vector_1;
    vector_2.m128_f32[0] = amount_1 * 47.0;
    vector_3 = (Vec128)LOW32(amount_9);
    vector_3.m128_f32[0] = amount_9 / 47.0;
    vector_4 = v_blendvps(vector_1, vector_3, v_cmpltss(vector_2, (Vec128)LOW32(amount_9)));
    current_portal_effect_animation_phase = (Vec128)(uint32)portal_effect_animation_phase;
    current_portal_effect_animation_phase.m128_f32[0] = *(float *)&portal_effect_animation_phase + *(float *)&portal_effect_animation_phase;
    amount_2 = amount_9;
    amount_8 = (float)(*(float *)&portal_effect_animation_phase * 2.0) -
               v_roundss((Vec128)(uint32)portal_effect_animation_phase, current_portal_effect_animation_phase, 9).m128_f32[0];
    while (value_2 != 48) {
        amount_3 = (float)((float)value_2 + amount_8) * vector_4.m128_f32[0];
        if (amount_2 <= amount_3)
            break;
        amount_4 = 9.8100004;
        if (portal_effect_line_style != 1)
            amount_4 = 0.0;
        predict_ballistic_point(text, arg_2, buffer_1, amount_4, amount_3);
        vector_distance = get_vector_distance(buffer_1, arg_1 + 20);
        amount_5 = amount_8;
        if (value_2)
            amount_5 = 1.0;
        value_3 = 0;
        amount_6 = amount_5 / (float)((float)(vector_distance * 0.0080000004) + 1.0);
        AT(float, arg_1, 48) = amount_6;
        amount_7 = vector_distance * AT(float, arg_1, 40);
        if (AT(uint32, arg_1, 16))
            amount_6 = 1.0;
        LOW8(value_3) = AT(uint32, arg_1, 16) == 0;
        draw_glow_line(arg_1, buffer_1, value_4,
                       (float)(amount_5 * menu_effects_data_242cd8[value_3]) + (float)(amount_7 * (float)(2 * value_3 + 1)), amount_6);
        amount_2 = amount_9;
        ++value_2;
    }
    AT(uint32, arg_1, 48) = 1065353216;
}

// Shortens a beam length to where it meets a plane.
vec_f4 clip_length_at_plane(float *pointer_1, float *pointer_2, float *pointer_3, int64 arg_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    float amount_1, amount_2;
    Vec128 vector_2, vector_3, vector_4;

    amount_1 = AT(float, arg_1, 4);
    vector_2 = (Vec128)AT(uint32, arg_1, 8);
    amount_2 =
        (float)(vector_2.m128_f32[0] * pointer_2[2]) + (float)((float)(*(float *)arg_1 * *pointer_2) + (float)(amount_1 * pointer_2[1]));
    vector_3 = vector_1;
    if ((float)(amount_2 * amount_2) > 0.0024999999) {
        vector_2.m128_f32[0] =
            (float)((float)(pointer_3[2] - pointer_1[2]) * vector_2.m128_f32[0]) +
            (float)((float)((float)(*pointer_3 - *pointer_1) * *(float *)arg_1) + (float)(amount_1 * (float)(pointer_3[1] - pointer_1[1])));
        vector_3 = vector_2;
        vector_3.m128_f32[0] = vector_2.m128_f32[0] / amount_2;
    }
    vector_4 = (Vec128)0x40000000u;
    vector_4.m128_f32[0] = (float)(vector_1.m128_f32[0] * 2.0) + 5.0;
    return AS(vec_f4, v_blendvps(vector_1, v_blendvps(vector_1, vector_3, v_cmpltss(vector_3, vector_4)),
                                 v_cmpltss((Vec128)0x3D4CCCCDu, vector_3)));
}

// Draws an animated beam made of segments from one point to another.
void draw_beam_between_points(int64 arg_1, float *pointer_1, float *model_hash, int arg_2, int64 arg_3) {
    Vec128 vector_1, vector_2;
    int64 value_1, value_4, i, value_6, value_7, value_8, value_9, value_10, value_11, entity_position, value_14, entity_position_2;
    bool value_2, value_3;
    float amount_1, amount_2, vector_distance, amount_3, amount_4, amount_5, amount_6, amount_7, amount_9, amount_11, amount_12, amount_13,
        amount_15, amount_17;
    float vector_distance_2, amount_18, amount_19, amount_20, amount_21;
    int value_5, value_12, value_13, value_17, value_18;
    double amount_8, amount_10, amount_14, amount_16;
    uint64 entity_position_3, value_15, value_16;
    float *pointer_2;
    float *j;
    float buffer_1[3];
    float *pointer_3;

    vector_1 = (Vec128) * (uint64 *)model_hash;
    vector_2 = (Vec128) * (uint64 *)pointer_1;
    value_1 = 0;
    value_2 = AT(uint32, arg_1, 16) == 0;
    pointer_2 = pointer_1;
    value_17 = arg_2;
    value_3 = value_2;
    entity_position_3 = v_subps(vector_1, vector_2).m128_u64[0];
    amount_17 = model_hash[2] - pointer_1[2];
    vector_distance_2 = get_vector_distance(pointer_1, model_hash);
    if (vector_distance_2 >= 0.050000001 && AT(uint32, arg_1, 8) + 312 <= AT(uint32, arg_1, 12)) {
        LOW8(value_1) = value_3;
        value_10 = 2 * value_1 + 4;
        normalize_vector_192282((float *)&entity_position_3, &menu_effects_data_27d8f4);
        value_4 = 0;
        pointer_3 = pointer_1;
        amount_18 = 0.0;
        value_18 = 1065353216;
        amount_19 = 0.0;
        while ((uint32)value_4 != 14) {
            if ((uint32)value_4)
                amount_1 = (float)((float)((float)((float)(int)value_4 / 13.0) * 0.15000001) +
                                   (float)((float)((float)(int)value_4 / 13.0) *
                                           (float)((float)((float)(int)value_4 / 13.0) *
                                                   (float)((float)((float)(int)value_4 / 13.0) * 0.85000002)))) *
                           vector_distance_2;
            else
                amount_1 = 0.0;
            if ((uint32)value_4 == 1)
                amount_1 = minf(0.30000001, amount_1);
            for (i = 0; i != 3; ++i) {
                amount_2 = (float)(amount_1 * *(float *)((char *)&entity_position_3 + i * 4)) + pointer_2[i];
                *(float *)((char *)&value_14 + i * 4) = amount_2;
                buffer_1[i] = *(float *)(arg_1 + i * 4 + 20) - amount_2;
            }
            amount_21 = amount_1;
            vector_distance = get_vector_distance(buffer_1, &menu_effects_data_27d900);
            if (value_17)
                amount_3 = 1.0;
            else
                amount_3 = (float)(1.0 - (float)(amount_21 / vector_distance_2)) * (float)((float)(amount_21 / vector_distance_2) + 1.0);
            amount_4 = 0.0;
            if ((uint32)value_4)
                amount_4 = amount_3;
            amount_5 = maxf((float)(vector_distance * AT(float, arg_1, 40)) * (float)(2 * (AT(uint32, arg_1, 16) == 0) + 1),
                            *(float *)(arg_1 + 4LL * (AT(uint32, arg_1, 16) != 0) + 32));
            if (AT(uint32, arg_1, 16)) {
                amount_20 = 1.0 / (float)((float)(vector_distance * 0.0080000004) + 1.0);
                amount_21 = amount_4 * amount_5;
            } else {
                amount_21 = amount_5;
                amount_20 = amount_4 * (float)(1.0 / (float)((float)(vector_distance * 0.0080000004) + 1.0));
            }
            cross_product_1923da((float *)&entity_position_3, buffer_1, (float *)&entity_position_2);
            normalize_vector_192282((float *)&entity_position_2, &menu_effects_data_27d8f4);
            amount_6 = amount_21;
            value_5 = LOW32(amount_20);
            value_9 = value_4;
            if ((uint32)value_4) {
                value_6 = value_10;
                for (j = (float *)&menu_effects_data_27d918; value_6-- != 0; j += 2) {
                    amount_7 = amount_18;
                    value_7 = AT(int, arg_1, 16);
                    AT(uint32, arg_1, 48) = value_18;
                    if (value_7)
                        amount_7 = 1.0;
                    value_8 = 14 * value_7;
                    *(uint64 *)&amount_8 = LOW32(j[14 * value_7 - 2]);
                    amount_9 = j[14 * value_7 - 1];
                    value_15 = JOIN64(LOW32(amount_9), LOW32(amount_8));
                    *(float *)&amount_8 = *(float *)&amount_8 * amount_19;
                    add_effect_vertex(arg_1, &value_11, &entity_position, &entity_position, arg_3, AS(vec_f4, amount_8), AS(vec_f4, 0.0),
                                      amount_7 * amount_9);
                    *(uint64 *)&amount_10 = LOW32(j[value_8]);
                    amount_11 = j[value_8 + 1];
                    amount_12 = amount_18;
                    if (AT(uint32, arg_1, 16))
                        amount_12 = 1.0;
                    value_16 = JOIN64(LOW32(amount_11), LOW32(amount_10));
                    *(float *)&amount_10 = *(float *)&amount_10 * amount_19;
                    add_effect_vertex(arg_1, &value_11, &entity_position, &entity_position, arg_3, AS(vec_f4, amount_10), AS(vec_f4, 0.0),
                                      amount_11 * amount_12);
                    amount_13 = amount_20;
                    AT(float, arg_1, 48) = amount_20;
                    if (AT(uint32, arg_1, 16))
                        amount_13 = 1.0;
                    *(uint64 *)&amount_14 = (uint32)value_16;
                    *(float *)&amount_14 = *(float *)&value_16 * amount_21;
                    add_effect_vertex(arg_1, &value_14, &entity_position_2, &entity_position_2, arg_3, AS(vec_f4, amount_14),
                                      AS(vec_f4, 0.0), amount_13 * *((float *)&value_16 + 1));
                    amount_15 = amount_20;
                    if (AT(uint32, arg_1, 16))
                        amount_15 = 1.0;
                    *(uint64 *)&amount_16 = LOW32(amount_21);
                    *(float *)&amount_16 = amount_21 * *(float *)&value_15;
                    add_effect_vertex(arg_1, &value_14, &entity_position_2, &entity_position_2, arg_3, AS(vec_f4, amount_16),
                                      AS(vec_f4, 0.0), amount_15 * *((float *)&value_15 + 1));
                    amount_6 = amount_21;
                    value_5 = LOW32(amount_20);
                }
            }
            pointer_2 = pointer_3;
            value_18 = value_5;
            amount_18 = *(float *)&value_5;
            amount_19 = amount_6;
            value_11 = value_14;
            entity_position = entity_position_2;
            value_4 = (uint32)(value_9 + 1);
        }
        AT(uint32, arg_1, 48) = 1065353216;
    }
}

// Draws the rings and glow discs at the end of a beam.
int64 draw_beam_impact(int64 arg_1, int64 arg_2, int64 entity_position, int64 arg_3, float amount_1, float flicker_factor) {
    int64 value_1, i;
    float amount_2, amount_3, amount_4, flicker_factor_2;
    float entity_position_2[3];
    float buffer_1[3];
    float buffer_2[3];
    float entity_position_3[3];

    amount_4 = amount_1;
    value_1 = 0;
    flicker_factor_2 = flicker_factor;
    while (value_1 != 3) {
        amount_2 = *(float *)(arg_2 + value_1 * 4);
        buffer_2[value_1] = (float)(0.02 * *(float *)(entity_position + value_1 * 4)) + amount_2;
        entity_position_3[value_1] = *(float *)(arg_1 + 20 + value_1 * 4) - amount_2;
        ++value_1;
    }
    build_perpendicular_axes(entity_position, entity_position_2, buffer_1);
    if (!AT(uint32, arg_1, 16)) {
        draw_glow_disc(arg_1, buffer_2, entity_position_2, buffer_1, arg_3, amount_4 * 0.2, flicker_factor_2);
        draw_glow_ring(arg_1, buffer_2, entity_position_2, buffer_1, (float *)arg_3, amount_4 * 0.19, amount_4 * 0.050000001,
                       flicker_factor_2 * 0.44999999);
    }
    normalize_vector_192282(entity_position_3, entity_position);
    for (i = 0; i != 3; ++i)
        buffer_2[i] = (float)(0.1 * entity_position_3[i]) + *(float *)(arg_2 + 4 * i);
    build_perpendicular_axes(entity_position_3, entity_position_2, buffer_1);
    if (AT(uint32, arg_1, 16))
        amount_3 = 1.0;
    else
        amount_3 = flicker_factor_2 * 0.80000001;
    return draw_glow_disc(arg_1, buffer_2, entity_position_2, buffer_1, arg_3,
                          amount_4 * menu_effects_data_244660[AT(uint32, arg_1, 16) == 0], amount_3);
}

// Returns a time based brightness flicker between 0.86 and 1.
float get_flicker_factor(char arg_1) {
    return (float)((float)((float)(uint8)((uint32)(-1640531535 * (*(uint64 *)GAME_EB99614)) >> (8 * arg_1 + 8)) * 0.14) / 255.0) +
           0.86000001;
}

// Draws a 32 segment glowing ring in a plane.
int64 draw_glow_ring(int64 arg_1, float *pointer_1, float *entity_position, float *pointer_2, float *pointer_3, float amount_1,
                     float amount_2, float amount_3) {
    int64 result;
    float amount_4, amount_5, amount_6, amount_7;
    int value_1, value_2, value_3;

    result = (uint32)(AT(uint32, arg_1, 8) + 256);
    if ((int)result <= AT(uint32, arg_1, 12)) {
        result = 0;
        amount_6 = 0.0;
        amount_7 = 1.0;
        while ((uint32)result != 32) {
            amount_5 = 1.0;
            if ((uint32)result != 31)
                amount_5 = (float)(amount_7 * 0.98078531) + (float)(amount_6 * -0.19509029);
            amount_4 = 0.0;
            if ((uint32)result != 31)
                amount_4 = (float)(amount_6 * 0.98078531) + (float)(amount_7 * 0.19509029);
            value_1 = -1;
            value_2 = result;
            while (value_1 < 2) {
                value_3 = value_1;
                add_effect_vertex(arg_1, pointer_1, entity_position, pointer_2, pointer_3, AS(vec_f4, amount_1 * amount_7),
                                  AS(vec_f4, amount_1 * amount_6), amount_3);
                add_effect_vertex(arg_1, pointer_1, entity_position, pointer_2, pointer_3,
                                  AS(vec_f4, (float)((float)((float)value_3 * amount_2) + amount_1) * amount_7),
                                  AS(vec_f4, (float)((float)((float)value_3 * amount_2) + amount_1) * amount_6), 0.0);
                add_effect_vertex(arg_1, pointer_1, entity_position, pointer_2, pointer_3,
                                  AS(vec_f4, (float)((float)((float)value_3 * amount_2) + amount_1) * amount_5),
                                  AS(vec_f4, (float)((float)((float)value_3 * amount_2) + amount_1) * amount_4), 0.0);
                add_effect_vertex(arg_1, pointer_1, entity_position, pointer_2, pointer_3, AS(vec_f4, amount_1 * amount_5),
                                  AS(vec_f4, amount_1 * amount_4), amount_3);
                LOW32(result) = value_2;
                value_1 = value_3 + 2;
            }
            result = (uint32)(result + 1);
            amount_6 = amount_4;
            amount_7 = amount_5;
        }
    }
    return result;
}

// Draws a soft 12 segment disc with a fading outer edge.
int64 draw_glow_disc(int64 arg_1, int64 arg_2, int64 entity_position, int64 arg_3, int64 arg_4, float amount_1, float amount_2) {
    int64 result, i;
    uint64 value_1;
    float amount_3, amount_4, amount_5, amount_6, amount_7, amount_8;

    result = (uint32)(AT(uint32, arg_1, 8) + 72);
    if ((int)result <= AT(uint32, arg_1, 12)) {
        value_1 = 0;
        amount_7 = amount_2 * 0.36000001;
        amount_6 = amount_1 * 0.40000001;
        while (value_1 < 0xC) {
            add_effect_vertex(arg_1, arg_2, entity_position, arg_3, arg_4, AS(vec_f4, 0.0), AS(vec_f4, 0.0), amount_2);
            add_effect_vertex(arg_1, arg_2, entity_position, arg_3, arg_4,
                              AS(vec_f4, amount_6 * *((float *)&menu_effects_data_27d880 + 2 * value_1)),
                              AS(vec_f4, amount_6 * *((float *)&menu_effects_data_27d880 + 2 * value_1 + 1)), amount_7);
            add_effect_vertex(arg_1, arg_2, entity_position, arg_3, arg_4,
                              AS(vec_f4, amount_6 * *((float *)&menu_effects_data_27d880 + 2 * value_1 + 2)),
                              AS(vec_f4, amount_6 * *((float *)&menu_effects_data_27d880 + 2 * value_1 + 3)), amount_7);
            result = add_effect_vertex(arg_1, arg_2, entity_position, arg_3, arg_4,
                                       AS(vec_f4, amount_6 * *((float *)&menu_effects_data_27d880 + 2 * value_1 + 4)),
                                       AS(vec_f4, amount_6 * *((float *)&menu_effects_data_27d880 + 2 * value_1 + 5)), amount_7);
            value_1 += 2LL;
        }
        for (i = 0; i != 12; ++i) {
            amount_8 = *((float *)&menu_effects_data_27d880 + 2 * i);
            amount_5 = *((float *)&menu_effects_data_27d880 + 2 * i + 1);
            add_effect_vertex(arg_1, arg_2, entity_position, arg_3, arg_4, AS(vec_f4, amount_6 * amount_8), AS(vec_f4, amount_6 * amount_5),
                              amount_7);
            add_effect_vertex(arg_1, arg_2, entity_position, arg_3, arg_4, AS(vec_f4, amount_1 * amount_8), AS(vec_f4, amount_1 * amount_5),
                              0.0);
            amount_3 = *((float *)&menu_effects_data_27d880 + 2 * i + 2);
            amount_4 = *((float *)&menu_effects_data_27d880 + 2 * i + 3);
            add_effect_vertex(arg_1, arg_2, entity_position, arg_3, arg_4, AS(vec_f4, amount_1 * amount_3), AS(vec_f4, amount_1 * amount_4),
                              0.0);
            result = add_effect_vertex(arg_1, arg_2, entity_position, arg_3, arg_4, AS(vec_f4, amount_6 * amount_3),
                                       AS(vec_f4, amount_6 * amount_4), amount_7);
        }
    }
    return result;
}

// Computes ambient brightness from the game's sun height and weather values.
float get_scene_light_level(void) {
    float amount_1, amount_2;

    amount_1 = 0.0;
    if ((*(uint64 *)GAME_DB9AB98) <= 0.0) {
        amount_2 = (float)((*(uint64 *)GAME_DB9AB98) * 10.0) + 1.0;
        if (amount_2 > 0.0)
            amount_1 = amount_2 * (float)(amount_2 * (float)(amount_2 * 0.0060000001));
    } else {
        amount_1 =
            (float)((*(uint64 *)GAME_DB9AB98) * (float)((float)((*(uint64 *)GAME_DB9AB98) * 0.40000001) + 0.60000002)) + 0.0060000001;
    }
    return (float)(amount_1 * (float)(minf((float)((*(uint64 *)GAME_DB96D80) * 1.1) + 0.12, 1.0) * 190.0)) + 0.039999999;
}

// Draws a warm orange light with range and intensity at a point.
int64 draw_orange_light(int64 *pointer_1, vec_f4 vector_1_in, float amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int value_1, value_2, value_3;
    int64 text, value_4, value_5, value_6;
    Vec128 vector_2;

    vector_1.m128_f32[2] = amount_1;
    vector_1.m128_i32[1] = 0;
    vector_1.m128_i32[3] = 0;
    value_4 = 255;
    value_5 = 176;
    value_6 = 92;
    vector_2 = vector_1;
    value_1 = *((uint32 *)pointer_1 + 2);
    text = *pointer_1;
    value_2 = value_1;
    value_3 = 0;
    return call_native_no_result_buffer(NATIVE_DRAW_LIGHT_WITH_RANGE, &text, 7);
}

// Draws a light with a given color and intensity at a point.
int64 draw_colored_light(int64 *pointer_1, int64 arg_1, vec_f4 vector_1_in, float amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 i, text, value_4;
    float amount_2;
    int value_1, value_2, value_3;
    int128 wide_1;
    Vec128 vector_2;

    wide_1 = 0u;
    value_4 = 0;
    vector_1.m128_f32[2] = (float)(amount_1 * (float)(uint32)menu_effects_int_2cb7fc) * 0.0099999998;
    vector_1.m128_i32[1] = 0;
    vector_1.m128_i32[3] = 0;
    vector_2 = vector_1;
    for (i = 2; i != 5; ++i) {
        amount_2 = sqrtf(*(float *)(arg_1 + 4 * i - 8)) * 255.0;
        *(&text + i) = (int64)amount_2 | ((int64)amount_2 >> 63) & (int64)(float)(amount_2 - 9.223372e18);
    }
    value_1 = *((uint32 *)pointer_1 + 2);
    text = *pointer_1;
    value_2 = value_1;
    value_3 = 0;
    return call_native_no_result_buffer(NATIVE_DRAW_LIGHT_WITH_RANGE, &text, 7);
}

// ============================================================================
//  Trails And Geometry
// ============================================================================

// Probably: builds and queues geometry for an effect drawn by the render hook.
void update_overlay_effect_geometry(int arg_1, int64 arg_2) {
    Vec128 vector_1, vector_2, vector_3, vertex_batch, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11,
        vector_12, vector_13;
    Vec128 vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24,
        vector_25, vector_26, vector_27;
    Vec128 vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38,
        vector_40, vector_41, vector_42;
    Vec128 vector_43, vector_44;
    int value_1, value_3, value_9, i, ii, value_16, value_17, is_ped_motion_state_kind_2, ped_task_list, value_23, value_35, value_39,
        value_40, value_41;
    int value_45, pack_color, value_60, pack_color_3, pack_color_4, nearer_trail_end, value_62;
    bool value_2, value_8, value_15;
    float amount_1, amount_2, amount_3, amount_4, tiled_value_noise_3, tiled_value_noise_4, amount_5, amount_6, amount_7, amount_8,
        amount_9, amount_10, amount_11, amount_12;
    float amount_14, amount_15, amount_17, amount_18, tiled_value_noise_5, jitter_value_2, amount_21, amount_22, amount_23, amount_24,
        amount_25, amount_26, random_unit_float_2, amount_27;
    float amount_28, amount_29, amount_30, amount_31, amount_32, amount_33, amount_34, scene_light_level, amount_35, amount_36, amount_37,
        amount_38, amount_39, random_unit_float_3;
    float amount_40, amount_41, jitter_value_3, random_unit_float_4, tiled_value_noise_6, amount_42, amount_43, amount_44, amount_45,
        amount_46, amount_47, amount_48, amount_49, amount_50;
    float amount_51, amount_52, amount_53, amount_54, amount_55, amount_56, amount_57, amount_58, amount_59, amount_60, amount_61,
        jitter_value_4;
    uint64 value_4, value_30, time_microseconds, model_hash, value_63;
    uint32 value_5, jj, value_46, value_49, value_64;
    int64 value_6, entity, entity_2, entity_3, j, n, value_11, value_13, value_14, value_18, value_19, value_20, value_21, value_22;
    int64 value_24, value_25, value_26, value_27, value_28, value_29, value_31, value_33, k, value_34, m,
        current_portal_geometry_buffer_index, current_portal_view_buffers, value_36;
    int64 value_38, trail_point, value_42, value_43, value_44, trail_point_2, value_47, value_48, kk, mm, value_50, value_51, value_52,
        value_53;
    int64 value_54, value_55, value_56, value_57, value_58, value_59, value_61, vertex_batch_4, current_overlay_effect_texture, text;
    int128 tiled_value_noise, tiled_value_noise_2, wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11,
        wide_12;
    int128 job_entity, wide_13, wide_14, wide_15, wide_16, wide_17, wide_18;
    double smoothstep_range_2, smoothstep_range_3, smoothstep_range_4, amount_13, amount_16, sanitize_float_2, amount_19, vertex_batch_2,
        amount_20;
    char value_7, value_10;
    uint8 value_12;
    int32 value_32;
    int value_37;
    Vec256 vector_39;
    uint32 *pointer_1;
    float *pointer_2;
    uint32 *pointer_3;
    Vec256 *pointer_4;
    uint32 *pointer_5;
    uint32 *pointer_6;
    uint32 *pointer_7;
    Vec256 *pointer_8;
    uint64 *vertex_batch_3;
    uint32 *pointer_9;
    uint32 *pointer_10;
    uint32 *pointer_11;
    char *text_1;
    uint32 *pointer_12;
    uint32 *pointer_13;
    uint32 buffer_1[11160];
    float buffer_2[3];
    uint8 buffer_3[28];
    float buffer_4[3];
    float buffer_5[3];
    uint32 pack_color_2[2];
    uint32 *pointer_14;
    uint32 *pointer_15;
    char *text_2;
    uint32 *pointer_16;
    uint64 *vertex_batch_5;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    pointer_1 = (uint32 *)long_2f6040;
    value_2 = arg_1 && (menu_effects_int_2f6048 || menu_effects_int_2f604c) && (LOW8(value_1) = is_game_flag_set(), !value_1) &&
              !player_state_flags && !is_sky_switch_active();
    if (!pointer_1)
        return;
    if (!value_2) {
        value_3 = pointer_1[11266];
        if (!value_3 && !overlay_effect_texture)
            return;
        goto LABEL_13;
    }
    if ((arg_2 & 0x15) != 0) {
        value_3 = pointer_1[11266];
    LABEL_13:
        if (value_3) {
            memset(pointer_1, 0, 0xB094u);
            set_flag_bits(4, 0);
        }
        if (overlay_effect_texture != 0 && !value_2 && queue_deferred_release(&overlay_effect_texture))
            overlay_vertex_count = 0;
        menu_effects_int_2f606c = 0;
        return;
    }
    wide_12 = 0u;
    pointer_16 = pointer_1;
    nearer_trail_end = arg_2;
    if ((uint32)overlay_vertex_count >= 0x100) {
        if (overlay_vertex_count == 256) {
            menu_effects_int_2f6064 = menu_frame_counter;
            current_overlay_effect_texture = overlay_effect_texture;
            goto LABEL_40;
        }
    LABEL_39:
        current_overlay_effect_texture = 0;
        goto LABEL_40;
    }
    if (!overlay_effect_texture && !(uint32)create_paint_texture(&overlay_effect_texture, 0x400u, 0x100u)) {
        overlay_effect_texture = 0;
        overlay_vertex_count = -1;
        goto LABEL_39;
    }
    amount_1 = 0.0;
    current_overlay_effect_texture = 0;
    value_61 = menu_effects_long_2f6058;
    while (LOW32(amount_1) != 6 && (uint32)overlay_vertex_count <= 0xFF) {
        amount_57 = amount_1;
        value_4 = 0;
        value_5 = overlay_vertex_count++;
        value_6 = value_61 + value_5 * menu_effects_int_2f6060;
        amount_2 = (float)(value_5 & 0x7F) + 0.5;
        *(float *)&text_2 = (float)(amount_2 * -0.015625) + 1.0;
        jitter_value_4 = *(float *)&text_2 * *(float *)&text_2;
        *(float *)&pointer_15 = (float)(*(float *)&text_2 * 1.7) + 9.0;
        vector_38.m128_f32[0] = (float)(*(float *)&text_2 * 3.5999999) + 9.0;
        *(float *)&vertex_batch_4 = (float)(*(float *)&text_2 * 7.4000001) + 9.0;
        vector_44.m128_f32[0] = (float)(amount_2 * -0.0078125) + 1.0;
        *(float *)&wide_15 = (float)(vector_44.m128_f32[0] * 1.5) + 0.89999998;
        amount_61 = vector_44.m128_f32[0] * (float)((float)(vector_44.m128_f32[0] * 1.1) + 0.25);
        vector_40.m128_f32[0] = (float)(vector_44.m128_f32[0] * -0.55000001) + 1.05;
        *(float *)&wide_16 = sqrtf(1.0 - vector_44.m128_f32[0]) * 0.80000001;
        while (value_4 != 1024) {
            if (value_4 > 0x37F) {
                *(float *)&wide_18 = (float)((float)((float)(value_4 & 0x7F) + 0.5) * 0.015625) + -1.0;
                LOW32(vertex_batch_5) = sqrtf((float)(*(float *)&wide_18 * *(float *)&wide_18) + jitter_value_4);
                smoothstep_range_2 = ((float (*)())smoothstep_range)(1.0, 0.80000001);
                if (value_5 > 0x7F) {
                    amount_5 = sqrtf(1.0 / (float)((float)(*(float *)&vertex_batch_5 * (float)(*(float *)&vertex_batch_5 * 9.0)) + 1.0)) *
                               (float)((float)(1.0 / (float)((float)(*(float *)&vertex_batch_5 * (float)(*(float *)&vertex_batch_5 * 9.0)) +
                                                             1.0)) *
                                       *(float *)&smoothstep_range_2);
                    amount_4 = 0.0;
                } else {
                    vector_43.m128_i32[0] = LOW32(smoothstep_range_2);
                    LOW32(wide_17) = get_tiled_value_noise(1000, 0x15u, (float)(*(float *)&wide_18 * 1.7) + 9.0, *(float *)&pointer_15);
                    tiled_value_noise_3 =
                        get_tiled_value_noise(1000, 0x16u, (float)(*(float *)&wide_18 * 3.5999999) + 9.0, vector_38.m128_f32[0]);
                    *(float *)&wide_17 = (float)(0.5 * *(float *)&wide_17) + (float)(tiled_value_noise_3 * 0.30000001);
                    tiled_value_noise_4 =
                        get_tiled_value_noise(1000, 0x17u, (float)(*(float *)&wide_18 * 7.4000001) + 9.0, *(float *)&vertex_batch_4);
                    *(float *)&wide_17 = (float)((float)(tiled_value_noise_4 * 0.2) + *(float *)&wide_17) + -0.5;
                    smoothstep_range_3 = ((float (*)())smoothstep_range)(-0.1, 1.0);
                    *(float *)&wide_18 = *(float *)&smoothstep_range_3 * vector_43.m128_f32[0];
                    smoothstep_range_4 = ((float (*)())smoothstep_range)(-0.34999999, 0.34999999);
                    amount_4 = *(float *)&wide_18;
                    amount_5 = *(float *)&wide_18 * (float)((float)(*(float *)&smoothstep_range_4 * 0.38) + 0.62);
                }
                *((float *)&wide_13 + 2) = amount_5;
                *((float *)&wide_13 + 1) = amount_5;
                *(float *)&wide_13 = amount_5;
            } else {
                vector_2 = vector_1;
                vector_2.m128_f32[0] = (float)((float)((float)(value_4 & 0x3F) + 0.5) * 0.03125) + -1.0;
                vector_43 = vector_2;
                *(float *)&vertex_batch_5 = (float)(int)(14 * (value_5 >> 7) + ((uint32)value_4 >> 6)) / 28.0;
                tiled_value_noise = 0x40600000u;
                *(float *)&tiled_value_noise =
                    get_tiled_value_noise(4, 0xBu, 3.5, (float)(2.0 * vector_44.m128_f32[0]) + (float)(*(float *)&vertex_batch_5 * -4.0)) +
                    -0.5;
                tiled_value_noise_2 = tiled_value_noise;
                *(float *)&tiled_value_noise_2 = (float)(1.6 * (float)(*(float *)&tiled_value_noise * amount_61)) + vector_43.m128_f32[0];
                wide_18 = tiled_value_noise_2;
                LOW32(wide_17) =
                    get_tiled_value_noise(8, 0xCu, (float)(*(float *)&tiled_value_noise_2 * 1.6) + 20.0,
                                          (float)(vector_44.m128_f32[0] * 2.5999999) + (float)(*(float *)&vertex_batch_5 * -8.0));
                vector_3 = (Vec128)0x4059999Au;
                vector_3.m128_f32[0] =
                    get_tiled_value_noise(16, 0xDu, (float)(*(float *)&wide_18 * 3.4000001) + 40.0,
                                          (float)(vector_44.m128_f32[0] * 5.1999998) + (float)(*(float *)&vertex_batch_5 * -16.0));
                vector_42 = vector_3;
                vector_3.m128_f32[0] =
                    get_tiled_value_noise(32, 0xEu, (float)(*(float *)&wide_18 * 7.0) + 60.0,
                                          (float)(vector_44.m128_f32[0] * 10.0) + (float)(*(float *)&vertex_batch_5 * -32.0));
                *(float *)&wide_17 =
                    (float)((float)((float)(vector_3.m128_f32[0] * 0.15000001) +
                                    (float)((float)(*(float *)&wide_17 * 0.55000001) + (float)(vector_42.m128_f32[0] * 0.30000001))) +
                            -0.5) *
                    *(float *)&wide_15;
                *(float *)&vertex_batch_5 = 1.0 - fabs((float)(2.0 * vector_42.m128_f32[0]) + -1.0);
                *(double *)vector_3.m128_u64 = ((float (*)())smoothstep_range)(0.0, 0.22);
                *(float *)&wide_17 =
                    (float)(vector_44.m128_f32[0] * -0.41999999) +
                    (float)((float)((float)(1.0 - (float)(AS_FLOAT(wide_18 & 0x7FFFFFFF) /
                                                          (float)((float)((float)((float)(vector_3.m128_f32[0] * 0.34) + 0.66000003) *
                                                                          *(float *)&wide_16) +
                                                                  0.02))) *
                                    1.05) +
                            *(float *)&wide_17);
                *(double *)vector_3.m128_u64 = ((float (*)())smoothstep_range)(0.02, 0.41999999);
                LOW32(wide_18) = vector_3.m128_i32[0];
                *(double *)vector_3.m128_u64 = ((float (*)())smoothstep_range)(0.0, 0.1);
                vector_42.m128_i32[0] = vector_3.m128_i32[0];
                *(double *)vector_3.m128_u64 = ((float (*)())smoothstep_range)(1.0, 0.86000001);
                vector_41.m128_i32[0] = vector_3.m128_i32[0];
                *(double *)vector_3.m128_u64 = ((float (*)())smoothstep_range)(1.0, 0.89999998);
                vertex_batch = (Vec128)(uint32)vertex_batch_5;
                vertex_batch.m128_f32[0] =
                    (float)(*(float *)&wide_17 * vector_40.m128_f32[0]) + (float)((float)(*(float *)&vertex_batch_5 + -0.5) * 0.25);
                vector_4 = (Vec128)0x3F800000u;
                vector_4.m128_i32[0] = minf(1.0, vertex_batch.m128_f32[0]);
                vertex_batch.m128_f32[0] = v_andnps(v_cmpltss(vertex_batch, (Vec128)0), vector_4).m128_f32[0];
                amount_3 = (float)((float)(vector_42.m128_f32[0] * *(float *)&wide_18) * vector_41.m128_f32[0]) * vector_3.m128_f32[0];
                vector_4.m128_f32[0] =
                    amount_3 * (float)((float)(vertex_batch.m128_f32[0] * (float)(vertex_batch.m128_f32[0] * 0.94999999)) + 0.050000001);
                amount_4 = amount_3 * (float)((float)(vertex_batch.m128_f32[0] * 0.44999999) + 0.34999999);
                DWORD2(wide_13) = vector_4.m128_i32[0];
                DWORD1(wide_13) = vector_4.m128_i32[0];
                LOW32(wide_13) = vector_4.m128_i32[0];
            }
            *((float *)&wide_13 + 3) = amount_4;
            *(uint32 *)(value_6 + 4 * value_4++) = pack_float_color((float *)&wide_13);
        }
        LOW32(amount_1) = LOW32(amount_57) + 1;
    }
LABEL_40:
    time_microseconds = get_time_microseconds();
    vector_44.m128_i32[0] = (*(uint64 *)GAME_EB9961C);
    if (!get_player_ped(&job_entity) || (entity = get_entity_from_handle(&job_entity)) == 0) {
        value_7 = 0;
        entity_2 = 0;
        goto LABEL_45;
    }
    entity_2 = entity;
    value_7 = 1;
    if (!get_ped_vehicle(&job_entity, &wide_12)) {
    LABEL_45:
        entity_3 = 0;
        goto LABEL_46;
    }
    entity_3 = get_entity_from_handle(&wide_12);
LABEL_46:
    vector_5.m128_u64[0] = vector_44.m128_u32[0];
    pointer_2 = (float *)pointer_16;
    wide_1 = vector_44.m128_u32[0];
    LOW32(wide_1) = minf(vector_44.m128_f32[0], 0.1);
    value_8 = pointer_16[11266] == 0;
    *(uint64 *)&wide_17 = pointer_16 + 11266;
    wide_2 = *(uint128 *)&PUT_DOWN(v_cmpltss((Vec128)0, (Vec128)vector_44.m128_u32[0])) & wide_1;
    if (value_8)
        pointer_16[11266] = time_microseconds | 1;
    amount_6 = *(float *)&wide_2 + pointer_2[11267];
    pointer_3 = pointer_16;
    amount_7 = (float)menu_effects_int_2cb7f8 + 1.9;
    pointer_2[11267] = amount_6;
    value_9 = *((uint32 *)pointer_2 + 11264);
    for (i = *((uint32 *)pointer_2 + 11265); value_9 != i; pointer_3[11265] = i) {
        vector_5.m128_i32[1] = DWORD1(wide_2);
        vector_5.m128_f32[0] = amount_6 - *(float *)&pointer_3[11 * (i & 0x3FF) + 6];
        if (vector_5.m128_f32[0] <= amount_7)
            goto LABEL_53;
        ++i;
    }
    pointer_16[11267] = 0;
LABEL_53:
    vector_6.m128_u64[0] = 0x3E6147AE3F800000LL;
    pointer_4 = &vector_39;
    wide_18 = wide_2;
    vector_39.m256_f32[0] = 0.0;
    *(uint128 *)buffer_3 = menu_effects_block_27e754;
    *(uint128 *)&buffer_3[12] = *(int128 *)((char *)&menu_effects_block_27e754 + 12);
    if ((uint32)get_theme_color(10, overlay_color_mode == 7, (int *)&vector_39)) {
        unpack_rgb_color(LOW32(vector_39.m256_f32[0]), &wide_13);
        amount_8 = *(float *)&wide_18;
        goto LABEL_55;
    }
    amount_8 = *(float *)&wide_18;
    if (overlay_color_mode == 6) {
        *(uint32 *)&buffer_3[24] = 1;
        goto LABEL_63;
    }
    if (overlay_color_mode > 0 && overlay_color_mode <= 5) {
        LOW32(wide_13) = data_27d658[3 * overlay_color_mode - 3];
        DWORD1(wide_13) = data_27d658[3 * overlay_color_mode - 2];
        DWORD2(wide_13) = data_27d658[3 * overlay_color_mode - 1];
    LABEL_55:
        vector_6.m128_u64[0] = 1199440128;
        vector_5.m128_u64[0] = 1011129254;
        *(uint64 *)&wide_2 = 1060320051;
        for (j = 0; j != 3; ++j) {
            amount_9 =
                (float)((float)((float)(uint32)(*((uint32 *)&wide_13 + j) * *((uint32 *)&wide_13 + j)) * 0.98799998) / 65025.0) + 0.012;
            *(float *)&buffer_3[4 * j] = amount_9;
            *(float *)&buffer_3[4 * j + 12] = amount_9 * 0.69999999;
        }
    }
LABEL_63:
    value_10 = 1;
    if ((nearer_trail_end & 0x68) != 0 || ((amount_8 > 0.0) & (uint8)value_7) == 0) {
        pointer_5 = pointer_16;
        goto LABEL_70;
    }
    pointer_5 = pointer_16;
    if (is_rewind_effect_on)
        goto LABEL_70;
    if (entity_3) {
        if (!menu_effects_int_2f6048)
            goto LABEL_100;
        goto LABEL_99;
    }
    if (!menu_effects_int_2f604c) {
        value_10 = 0;
    LABEL_70:
        pointer_5[11281] = 0;
        pointer_5[11274] = 0;
        if ((uint8)value_10 | (entity_3 != 0))
            goto LABEL_165;
        goto LABEL_71;
    }
LABEL_99:
    probe_sky_exposure(pointer_16 + 11299, pointer_16 + 11300, entity_2, &job_entity);
    if (entity_3) {
    LABEL_100:
        if (menu_effects_int_2f6048 && (vector_40.m128_u64[0] = 0, is_live_vehicle_pointer(entity_3, 0))) {
            get_entity_speed(&wide_12);
            amount_59 = 0.0;
            text = 0;
            amount_61 = 0.0;
            if (0.0 > 2.8) {
                is_ped_motion_state_kind_2 = is_ped_motion_state_kind(entity_3);
                vector_41.m128_u64[0] = entity_3;
                if (is_ped_motion_state_kind_2) {
                    value_18 = 0;
                } else {
                    ped_task_list = copy_ped_task_list(entity_3, &wide_13);
                    value_18 = ped_task_list & (uint32) ~(ped_task_list >> 31);
                }
                *(uint64 *)&sanitize_float_2 = 1315859240;
                value_63 = -1;
                value_19 = 0;
                while (value_18 != value_19) {
                    value_20 = *((uint64 *)&wide_13 + value_19);
                    vector_44.m128_i32[0] = LOW32(sanitize_float_2);
                    *(float *)&sanitize_float_2 = ((int128 (*)())sanitize_float)(
                        value_20 + 4612, sanitize_float_2, *(double *)vector_6.m128_u64, *(double *)vector_5.m128_u64, *(double *)&wide_2);
                    ++value_19;
                    vector_6.m128_i32[1] = HIGH32(sanitize_float_2);
                    vector_6.m128_i32[0] = minf(*(float *)&sanitize_float_2, vector_44.m128_f32[0]);
                    vector_44.m128_i32[0] = vector_6.m128_i32[0];
                    *(uint64 *)&sanitize_float_2 = vector_6.m128_u32[0];
                }
                value_21 = 0;
                *(float *)&vertex_batch_5 = *(float *)&sanitize_float_2 + 0.40000001;
                jitter_value_4 = 0.0;
                vector_9.m128_i32[0] = 0x7FFFFFFF;
                vector_9.m128_i32[1] = 0x7FFFFFFF;
                vector_9.m128_i32[2] = 0x7FFFFFFF;
                vector_9.m128_i32[3] = 0x7FFFFFFF;
                vector_42 = vector_9;
                vector_10 = AS(Vec128, 0u);
                vector_43.m128_i32[0] = 0;
                while (value_18 != value_21) {
                    value_22 = *((uint64 *)&wide_13 + value_21);
                    vector_10.m128_f32[0] =
                        ((int128 (*)())sanitize_float)(value_22 + 4608, *(double *)vector_10.m128_u64, *(double *)vector_6.m128_u64,
                                                       *(double *)vector_5.m128_u64, *(double *)&wide_2);
                    vector_44 = vector_10;
                    vector_10.m128_f32[0] =
                        ((int128 (*)())sanitize_float)(value_22 + 4612, *(double *)vector_10.m128_u64, *(double *)vector_6.m128_u64,
                                                       *(double *)vector_5.m128_u64, *(double *)&wide_2);
                    vector_6.m128_u64[0] = (uint32)vertex_batch_5;
                    if (*(float *)&vertex_batch_5 > vector_10.m128_f32[0]) {
                        vector_5.m128_u64[0] = vector_44.m128_u64[0];
                        value_23 = 0;
                        vector_6.m128_u64[0] = vector_43.m128_u32[0];
                        if (vector_44.m128_f32[0] <= 0.12)
                            vector_6.m128_u64[0] = LOW32(jitter_value_4);
                        vector_10 = (Vec128)(*(uint128 *)&vector_44 & *(uint128 *)&vector_42);
                        LOW8(value_23) = vector_44.m128_f32[0] > 0.12;
                        value_24 = (uint32)(4 * value_23);
                        if (*(int *)((char *)&value_63 + value_24) < 0 || vector_10.m128_f32[0] > vector_6.m128_f32[0]) {
                            *(uint32 *)((char *)&value_63 + value_24) = value_21;
                            if (vector_5.m128_f32[0] <= 0.12)
                                jitter_value_4 = vector_10.m128_f32[0];
                            else
                                vector_43.m128_i32[0] = vector_10.m128_i32[0];
                        }
                    }
                    ++value_21;
                }
                pointer_5 = pointer_16;
                pointer_8 = &vector_39;
                value_25 = 0;
                vector_40.m128_u64[0] = 0;
                while (value_25 != 2) {
                    value_26 = *((int *)&value_63 + value_25);
                    if (value_26 >= 0) {
                        value_27 = *((uint64 *)&wide_13 + value_26);
                        if (AT(uint32, value_27, 160)) {
                            vector_10.m128_f32[0] =
                                ((int128 (*)())sanitize_float)(value_27 + 4752, *(double *)vector_10.m128_u64, *(double *)vector_6.m128_u64,
                                                               *(double *)vector_5.m128_u64, *(double *)&wide_2);
                            vector_44.m128_i32[0] = vector_10.m128_i32[0];
                            vector_10.m128_f32[0] =
                                ((int128 (*)())sanitize_float)(value_27 + 4608, *(double *)vector_10.m128_u64, *(double *)vector_6.m128_u64,
                                                               *(double *)vector_5.m128_u64, *(double *)&wide_2);
                            LOW32(vertex_batch_5) = vector_10.m128_i32[0];
                            vector_10.m128_f32[0] =
                                ((int128 (*)())sanitize_float)(value_27 + 4612, *(double *)vector_10.m128_u64, *(double *)vector_6.m128_u64,
                                                               *(double *)vector_5.m128_u64, *(double *)&wide_2);
                            vector_43.m128_i32[0] = vector_10.m128_i32[0];
                            vector_10.m128_f32[0] =
                                ((int128 (*)())sanitize_float)(value_27 + 4616, *(double *)vector_10.m128_u64, *(double *)vector_6.m128_u64,
                                                               *(double *)vector_5.m128_u64, *(double *)&wide_2);
                            HIGH32(amount_19) = vector_10.m128_i32[1];
                            *(float *)&amount_19 = vector_10.m128_f32[0] - vector_44.m128_f32[0];
                            *(uint64 *)&vertex_batch_2 = (uint32)vertex_batch_5;
                            *(uint64 *)&amount_20 = vector_43.m128_u32[0];
                            transform_bound_vertex(vector_41.m128_i64[0], (float *)&model_hash, *(float *)&vertex_batch_5,
                                                   vector_43.m128_f32[0], *(float *)&amount_19);
                            value_28 = value_27 + 176;
                            value_29 = 0;
                            vertex_batch_5 = (uint64 *)((char *)&vector_39 + 12 * value_25);
                            while (value_29 != 3) {
                                *(float *)&vertex_batch_2 = ((int128 (*)())sanitize_float)(value_28 + value_29 * 4, vertex_batch_2,
                                                                                           amount_20, amount_19, *(double *)&wide_2);
                                pointer_8->m256_f32[value_29++] = *(float *)&vertex_batch_2;
                            }
                            vertex_batch_3 = vertex_batch_5;
                            if (get_vector_distance(vertex_batch_5, &model_hash) >= 1.0) {
                                value_30 = model_hash;
                                *((uint32 *)vertex_batch_3 + 2) = value_62;
                                *vertex_batch_3 = value_30;
                            }
                            vector_10 = (Vec128)0x3F666666u;
                            pointer_5 = pointer_16;
                            vector_40.m128_u64[0] |= (uint32)(1 << value_25);
                            vector_10.m128_f32[0] = (float)(minf(0.89999998, vector_44.m128_f32[0]) * 0.75) + 0.16;
                            vector_6 = v_cmpltss((Vec128)vector_44.m128_u32[0], (Vec128)0x3E4CCCCDu);
                            vector_5.m128_i32[0] = 1050589266;
                            vector_5.m128_i32[1] = 1050589266;
                            vector_5.m128_i32[2] = 1050589266;
                            vector_5.m128_i32[3] = 1050589266;
                            vector_10.m128_u64[0] = v_blendvps(vector_10, vector_5, vector_6).m128_u64[0];
                            buffer_5[value_25] = vector_10.m128_f32[0];
                        }
                    }
                    ++value_25;
                    pointer_8 = (Vec256 *)((char *)pointer_8 + 12);
                }
            }
            pointer_9 = pointer_5 + 11268;
            value_31 = 0;
            jitter_value_2 = (float)(int)__popcnt(vector_40.m128_u32[0]);
            pointer_10 = (uint32 *)wide_17;
            pointer_15 = pointer_9;
            jitter_value_4 = jitter_value_2;
            amount_61 = maxf((float)((float)((float)(jitter_value_2 * 1.1) * (float)menu_effects_int_2cb7f8) * amount_61) * 0.0009765625,
                             0.23999999);
            vector_38.m128_f32[0] = (float)(*(float *)&wide_18 * 130.0) + 3.0;
            LOW32(wide_4) = 0x80000000;
            DWORD1(wide_4) = 0x80000000;
            DWORD2(wide_4) = 0x80000000;
            HIGH32(wide_4) = 0x80000000;
            *(float *)&vertex_batch_4 = amount_61 * 0.55000001;
            wide_16 = wide_4;
            wide_15 = wide_18 ^ wide_4;
            while (value_31 != 2) {
                value_32 = vector_40.m128_i32[0];
                if (_bittest(&value_32, value_31)) {
                    amount_21 = buffer_5[value_31];
                    pointer_11 = &pointer_15[7 * value_31];
                    text_2 = (char *)&vector_39 + 12 * value_31;
                    value_33 = 0;
                    vector_43.m128_f32[0] = amount_21;
                    amount_22 = 0.0;
                    while (value_33 != 3) {
                        amount_23 = pointer_4->m256_f32[value_33] - *(float *)&pointer_9[value_33];
                        *((float *)&wide_13 + value_33) = amount_23;
                        amount_22 = (float)(amount_23 * amount_23) + amount_22;
                        ++value_33;
                    }
                    if (pointer_11[6] && (amount_25 = sqrtf(amount_22), amount_24 = amount_25, amount_25 <= vector_38.m128_f32[0])) {
                        vector_42.m128_f32[0] = vector_43.m128_f32[0] * 0.14;
                        amount_26 = *((float *)pointer_11 + 3);
                        if (amount_25 > 0.001) {
                            vector_44.m128_f32[0] = amount_25;
                            vector_41.m128_i32[0] = maxf(vector_43.m128_f32[0] * 0.40000001, *(float *)&vertex_batch_4);
                            while (amount_24 >= amount_26) {
                                *(float *)&vertex_batch_5 = amount_26;
                                LOW32(wide_18) = random_unit_float(pointer_10);
                                random_unit_float_2 = random_unit_float(pointer_10);
                                amount_27 = vector_44.m128_f32[0];
                                for (k = 0; k != 3; ++k)
                                    *((float *)&model_hash + k) = *((float *)&wide_13 + k) / amount_27;
                                value_34 = 0;
                                LOW32(amount_28) = HIGH32(model_hash) ^ wide_16;
                                amount_29 = *(float *)&vertex_batch_5 / amount_27;
                                amount_30 = *(float *)&model_hash;
                                amount_31 = (float)((float)(random_unit_float_2 * 2.0) + -1.0) * vector_42.m128_f32[0];
                                while (value_34 != 3) {
                                    amount_32 = amount_30;
                                    if (value_34 != 1)
                                        amount_32 = 0.0;
                                    amount_33 = amount_28;
                                    if (value_34 * 4)
                                        amount_33 = amount_32;
                                    *(float *)((char *)&value_63 + value_34 * 4) =
                                        (float)(amount_31 * amount_33) +
                                        (float)((float)(amount_29 * *(float *)((char *)&wide_13 + value_34 * 4)) +
                                                *(float *)&pointer_9[value_34]);
                                    ++value_34;
                                }
                                wide_5 = (uint32)wide_18;
                                *(float *)&wide_5 = (float)(*(float *)&wide_18 * 0.60000002) + 0.69999999;
                                wide_6 = wide_5;
                                *(float *)&wide_6 = *(float *)&wide_5 * amount_61;
                                wide_18 = wide_6;
                                add_trail_point(pointer_16, (int64)&value_63, (int64)&model_hash,
                                                (*((float *)pointer_11 + 4) <= 0.0) + 2 * (*((float *)pointer_11 + 5) <= 0.0),
                                                (float)(*(float *)&wide_15 * (float)(1.0 - amount_29)) + *((float *)pointer_16 + 11267),
                                                vector_43.m128_f32[0], vector_41.m128_f32[0]);
                                amount_24 = vector_44.m128_f32[0];
                                vector_11.m128_i32[0] = wide_18;
                                vector_11.m128_i32[1] = wide_18;
                                vector_11.m128_i32[2] = wide_18;
                                vector_11.m128_i32[3] = wide_18;
                                *((uint64 *)pointer_11 + 2) =
                                    v_subps(v_blendvps((Vec128)0x3FA666663F666666uLL, (Vec128) * ((uint64 *)pointer_11 + 2),
                                                       v_cmpnleps((Vec128) * ((uint64 *)pointer_11 + 2), (Vec128)0)),
                                            vector_11)
                                        .m128_u64[0];
                                amount_26 = vector_11.m128_f32[0] + *((float *)pointer_11 + 3);
                                jitter_value_2 = jitter_value_4;
                                *((float *)pointer_11 + 3) = amount_26;
                            }
                        }
                        text_1 = text_2;
                        *((float *)pointer_11 + 3) = amount_26 - amount_24;
                        *(uint64 *)pointer_11 = *(uint64 *)text_1;
                        pointer_11[2] = *((uint32 *)text_1 + 2);
                    } else {
                        value_35 = *((uint32 *)text_2 + 2);
                        *(uint64 *)pointer_11 = *(uint64 *)text_2;
                        pointer_11[2] = value_35;
                        AT(uint64, pointer_11, 3) = 0;
                        AT(uint64, pointer_11, 5) = 0x100000000LL;
                    }
                    for (m = 0; m != 3; ++m)
                        *((float *)&text + m) = (float)(pointer_4->m256_f32[m] / jitter_value_2) + *((float *)&text + m);
                } else {
                    pointer_16[7 * value_31 + 11274] = 0;
                }
                ++value_31;
                pointer_4 = (Vec256 *)((char *)pointer_4 + 12);
                pointer_9 += 7;
            }
            pointer_5 = pointer_16;
            if (vector_40.m128_i32[0]) {
                amount_59 = amount_59 + 0.34999999;
                amount_34 = (float)(get_tiled_value_noise(1024, 0x20u, *((float *)pointer_16 + 11267) * 9.0, 0.0) * 2.0) + 5.0;
                draw_colored_light(&text, buffer_3, AS(vec_f4, 6.0), amount_34);
            }
        } else {
            pointer_5[11281] = 0;
            pointer_5[11274] = 0;
        }
        goto LABEL_165;
    }
    pointer_5[11281] = 0;
    pointer_5[11274] = 0;
LABEL_71:
    if (menu_effects_int_2f604c && (uint32)is_ped_safe_to_use(entity_2)) {
        LOW32(text) = 0;
        vertex_batch_5 = (uint64 *)(pointer_5 + 11295);
        get_entity_coords_3d(entity_2, &value_63);
        amount_10 = *(float *)&wide_18 + *((float *)pointer_5 + 11298);
        *((float *)pointer_5 + 11298) = amount_10;
        if (amount_10 > 0.012) {
            for (n = 11292; n != 11295; ++n) {
                wide_3 = (uint32)buffer_1[n];
                *(float *)&pointer_5[n + 3] = *(float *)&wide_3 - *(float *)&pointer_5[n];
                pointer_5[n] = wide_3;
            }
            pointer_5[11297] = 0;
            vector_44.m128_f32[0] = sqrtf((float)(*((float *)pointer_5 + 11295) * *((float *)pointer_5 + 11295)) +
                                          (float)(*((float *)pointer_5 + 11296) * *((float *)pointer_5 + 11296))) /
                                    *((float *)pointer_5 + 11298);
            normalize_vector_192282((float *)pointer_5 + 11295, &menu_effects_data_27e4ac);
            pointer_6 = pointer_5 + 11282;
            value_11 = 0;
            value_12 = ~(v_cmpltss((Vec128)vector_44.m128_u32[0], (Vec128)0x3F19999Au).m128_u8[0] |
                         v_cmpltss((Vec128)0x42700000u, (Vec128)vector_44.m128_u32[0]).m128_u8[0]);
            vector_42.m128_f32[0] = vector_44.m128_f32[0] * 0.60000002;
            jitter_value_4 = vector_44.m128_f32[0] * 0.34999999;
            vector_43.m128_f32[0] = (float)(vector_44.m128_f32[0] * 0.014) + 0.22;
            *(float *)&wide_17 = vector_43.m128_f32[0] * 0.40000001;
            while (value_11 != 2) {
                value_13 = *((uint32 *)&menu_effects_data_2438a0 + value_11);
                wide_13 = job_entity;
                value_58 = value_13;
                wide_14 = 0u;
                memset(&vector_39, 0, sizeof(vector_39));
                call_native_guarded(NATIVE_GET_PED_BONE_COORDS, &wide_13, 5u, &vector_39);
                value_14 = 5 * value_11;
                amount_11 = vector_39.m256_f32[2];
                amount_12 = vector_39.m256_f32[0] - *(float *)&pointer_6[5 * value_11];
                *(float *)&amount_13 = vector_39.m256_f32[1];
                HIGH32(amount_13) = LOW32(vector_39.m256_f32[1]);
                amount_14 = vector_39.m256_f32[1] - *(float *)&pointer_6[5 * value_11 + 1];
                vector_44 = (Vec128) * (uint64 *)vector_39.m256_f32;
                amount_15 = sqrtf((float)(amount_12 * amount_12) + (float)(amount_14 * amount_14)) / *((float *)pointer_16 + 11298);
                *(uint64 *)&pointer_6[value_14] = *(uint64 *)vector_39.m256_f32;
                *(float *)&pointer_6[value_14 + 2] = amount_11;
                pointer_7 = &pointer_6[5 * value_11];
                value_8 = pointer_7[4] == 0;
                pointer_6[value_14 + 4] = 1;
                if ((!value_8 & value_12) != 0) {
                    if (amount_15 <= vector_42.m128_f32[0]) {
                        value_15 = pointer_7[3] == 0;
                    } else {
                        pointer_7[3] = 0;
                        value_15 = 1;
                    }
                    if (value_15 && jitter_value_4 > amount_15) {
                        amount_16 = *(double *)vector_44.m128_u64;
                        pointer_7[3] = 1;
                        vector_41.m128_f32[0] = amount_11;
                        if ((uint32)get_ground_height_at(&text, amount_16, amount_13, amount_11 + 0.40000001) == 2) {
                            LOW32(wide_18) = text;
                            if ((float)(vector_41.m128_f32[0] - *(float *)&text) < 0.31999999) {
                                for (ii = -1; ii != 2; ++ii) {
                                    amount_17 = (float)ii;
                                    value_16 = 0;
                                    if (!ii)
                                        value_16 = 2 * (value_11 != 1) + 1;
                                    vector_7.m128_f32[0] = (float)(amount_17 * 0.1) + 0.029999999;
                                    vector_7.m128_f32[1] = vector_7.m128_f32[0];
                                    vector_7.m128_f32[2] = vector_7.m128_f32[0];
                                    vector_7.m128_f32[3] = vector_7.m128_f32[0];
                                    model_hash = v_fmadd213ps(vector_7, (Vec128)AT(uint64, pointer_16, 11295), vector_44).m128_u64[0];
                                    value_62 = wide_18;
                                    add_trail_point(pointer_16, (int64)&model_hash, (int64)vertex_batch_5, value_16,
                                                    (float)(0.029999999 * amount_17) + (float)(*((float *)pointer_16 + 11267) + 0.14),
                                                    vector_43.m128_f32[0], *(float *)&wide_17);
                                }
                            }
                        }
                    }
                } else {
                    pointer_7[3] = 1;
                }
                ++value_11;
            }
            pointer_5 = pointer_16;
            pointer_16[11298] = 0;
        }
        value_17 = pointer_5[11264];
        if (value_17 != pointer_5[11265]) {
            amount_18 = *((float *)pointer_5 + 11267);
            if ((float)(amount_18 - *(float *)&pointer_5[11 * (((uint16)value_17 - 1) & 0x3FF) + 6]) < 0.60000002) {
                vector_8.m128_i32[0] = -1093874483;
                vector_8.m128_i32[1] = -1093874483;
                vector_8.m128_i32[2] = -1093874483;
                vector_8.m128_i32[3] = -1093874483;
                amount_60 = amount_60 + -0.75;
                value_63 = v_fmadd213ps(vector_8, (Vec128)*vertex_batch_5, (Vec128)value_63).m128_u64[0];
                tiled_value_noise_5 = get_tiled_value_noise(1024, 0x20u, amount_18 * 9.0, 0.0) + 1.6;
                draw_colored_light(&value_63, buffer_3, AS(vec_f4, 2.5999999), tiled_value_noise_5);
            }
        }
        goto LABEL_166;
    }
LABEL_165:
    pointer_5[11291] = 0;
    pointer_5[11286] = 0;
LABEL_166:
    menu_effects_int_2f606c = pointer_5[11264] - pointer_5[11265];
    if (current_overlay_effect_texture) {
        set_flag_bits(4, menu_effects_int_2f606c != 0);
        if (menu_effects_int_2f606c) {
            current_portal_geometry_buffer_index = portal_geometry_buffer_index;
            current_portal_view_buffers = portal_view_buffers;
            scene_light_level = get_scene_light_level();
            apply_exposure_bits(sky_exposure_bits, scene_light_level);
            value_36 = 0;
            *(float *)&wide_18 = (float)((float)(scene_light_level * 0.090000004) * (float)(uint32)menu_effects_int_2cb800) * 0.0099999998;
            amount_56 =
                (float)((float)((float)(sqrtf(scene_light_level) * 1.3) + (float)((float)(scene_light_level * 0.69999999) + 1.0)) * 4.75) *
                (float)((float)(uint32)menu_effects_int_2cb804 * 0.0099999998);
            amount_35 = (float)(amount_56 * 0.079999998) / (float)((float)(scene_light_level * 0.2) + 1.0);
            amount_36 = *(float *)&wide_18 + amount_35;
            while (value_36 != 3) {
                buffer_2[value_36] = (float)(amount_35 * *(float *)&buffer_3[4 * value_36]) / amount_36;
                ++value_36;
            }
            vector_44.m128_f32[0] = amount_36;
            pointer_12 = (uint32 *)(394208 * current_portal_geometry_buffer_index + current_portal_view_buffers);
            if ((int)current_portal_geometry_buffer_index < 0)
                pointer_12 = 0;
            pointer_14 = pointer_12;
            unpack_packed_position(GAME_DC269A0, buffer_4);
            pointer_13 = pointer_14;
            vertex_batch_4 = allocate_vertex_batch(pointer_14, 1536, buffer_4, current_overlay_effect_texture, 1u, vector_44.m128_f32[0]);
            if (vertex_batch_4) {
                *(float *)&value_61 = (float)menu_effects_int_2cb7f8;
                amount_57 = *(float *)&wide_18 / vector_44.m128_f32[0];
                value_37 = 0;
                value_38 = 0;
                nearer_trail_end = get_nearer_trail_end(pointer_5, buffer_4);
                while ((uint32)value_38 < pointer_5[11264] - pointer_5[11265]) {
                    trail_point = get_trail_point(pointer_5, nearer_trail_end, value_38);
                    pack_color_2[0] = AT(uint32, trail_point, 36);
                    jitter_value_4 = jitter_value(*(float *)&value_61, pack_color_2);
                    amount_37 = (float)(0.5 * random_unit_float(pack_color_2)) + 0.15000001;
                    if ((AT(uint8, trail_point, 40) & 2) != 0 &&
                        (float)((float)(*((float *)pointer_5 + 11267) - AT(float, trail_point, 24)) - amount_37) >= 0.0) {
                        *(float *)&wide_16 = (float)(*((float *)pointer_5 + 11267) - AT(float, trail_point, 24)) - amount_37;
                        amount_61 = amount_37;
                        if ((uint32)is_point_in_view(trail_point, buffer_4, &wide_13, &value_64)) {
                            vector_12 = (Vec128)(uint32)wide_16;
                            vector_13.m128_i32[0] = 1050253722;
                            vector_13.m128_i32[1] = 1050253722;
                            vector_13.m128_i32[2] = 1050253722;
                            vector_13.m128_i32[3] = 1050253722;
                            vector_14.m128_i32[0] = 1065353216;
                            vector_14.m128_i32[1] = 1065353216;
                            vector_14.m128_i32[2] = 1065353216;
                            vector_14.m128_i32[3] = 1065353216;
                            vector_15 = (Vec128)0x3ECCCCCDu;
                            amount_38 = amount_61;
                            value_57 = value_38;
                            value_39 = (int)(float)(*(float *)&wide_16 / 1.4);
                            value_40 = (value_39 - 1) & ~((value_39 - 1) >> 31);
                            vector_40 = (Vec128)(uint64)wide_13;
                            LOW32(wide_15) = value_40;
                            LOW32(text_2) = DWORD2(wide_13);
                            LOW32(pointer_15) = value_64;
                            vector_38 = v_blendvps(vector_14, vector_13, v_cmpltss((Vec128)value_64, (Vec128)0x3FC00000u));
                            while (value_39 >= value_40 && value_37 <= 1532) {
                                vector_16 = vector_12;
                                vector_16.m128_f32[0] = (float)((float)value_39 * -1.4) + vector_12.m128_f32[0];
                                amount_39 = AT(float, trail_point, 28);
                                LOW32(amount_58) = AT(uint32, trail_point, 36) - 1640531535 * value_39;
                                if (vector_16.m128_f32[0] >= 1.9 || (float)((float)((float)value_39 * 1.4) + amount_38) > jitter_value_4) {
                                    value_41 = value_37;
                                } else {
                                    vector_17.m128_i32[0] = 1056964608;
                                    vector_17.m128_i32[1] = 1056964608;
                                    vector_17.m128_i32[2] = 1056964608;
                                    vector_17.m128_i32[3] = 1056964608;
                                    value_41 = value_37 + 4;
                                    vector_44.m128_f32[0] = (float)((float)value_39 * -1.4) + vector_12.m128_f32[0];
                                    *(float *)&wide_18 = (float)(1.0 - (float)(vector_16.m128_f32[0] / 1.9)) *
                                                         v_blendvps(vector_17, vector_16, v_cmpltss(vector_16, vector_15)).m128_f32[0];
                                    *(float *)&vertex_batch_5 = (float)((float)(vector_16.m128_f32[0] * 0.5) + 0.44999999) *
                                                                (float)((float)(amount_39 * 0.80000001) + 0.60000002);
                                    vector_18 = vector_16;
                                    vector_18.m128_f32[0] = vector_16.m128_f32[0] * 0.25;
                                    vector_43 = vector_18;
                                    vector_18.m128_f32[0] = random_unit_float((uint32 *)&amount_58);
                                    vector_41 = vector_18;
                                    wide_7 = vector_44.m128_u32[0];
                                    *(float *)&wide_7 = vector_44.m128_f32[0] * -0.2;
                                    wide_17 = wide_7;
                                    vector_42 = (Vec128)AT(uint32, trail_point, 12);
                                    vector_19.m128_i32[0] = 0x40000000;
                                    vector_19.m128_i32[1] = 0x40000000;
                                    vector_19.m128_i32[2] = 0x40000000;
                                    vector_19.m128_i32[3] = 0x40000000;
                                    random_unit_float_3 = random_unit_float((uint32 *)&amount_58);
                                    vector_20 = vector_41;
                                    vector_20.m128_f32[1] = random_unit_float_3;
                                    vector_21.m128_i32[0] = -1082130432;
                                    vector_21.m128_i32[1] = -1082130432;
                                    vector_21.m128_i32[2] = -1082130432;
                                    vector_21.m128_i32[3] = -1082130432;
                                    vector_22 = v_fmadd213ps(vector_20, vector_19, vector_21);
                                    vector_21.m128_i32[0] = vector_43.m128_i32[0];
                                    vector_21.m128_i32[1] = vector_43.m128_i32[0];
                                    vector_21.m128_i32[2] = vector_43.m128_i32[0];
                                    vector_21.m128_i32[3] = vector_43.m128_i32[0];
                                    vector_23 = vector_42;
                                    vector_24 = v_fmadd213ps(vector_21, vector_22, vector_40);
                                    vector_22.m128_i32[0] = wide_17;
                                    vector_22.m128_i32[1] = wide_17;
                                    vector_22.m128_i32[2] = wide_17;
                                    vector_22.m128_i32[3] = wide_17;
                                    vector_23.m128_i32[1] = AT(uint32, trail_point, 16);
                                    value_63 = v_fmadd213ps(vector_23, vector_22, vector_24).m128_u64[0];
                                    amount_60 = (float)((float)(vector_44.m128_f32[0] * 0.75) +
                                                        (float)((float)(AT(float, trail_point, 28) * 0.69999999) + *(float *)&text_2)) -
                                                *(float *)&vertex_batch_5;
                                    compute_trail_side_vectors(&value_63, &vector_39, &model_hash, *(float *)&pointer_15,
                                                               *(float *)&vertex_batch_5,
                                                               *(float *)&vertex_batch_5 + *(float *)&vertex_batch_5);
                                    amount_40 = amount_57;
                                    value_42 = 0;
                                    wide_8 = 0x3F800000u;
                                    *(float *)&wide_8 = (float)(1.0 - (float)(vector_44.m128_f32[0] / 1.4)) *
                                                        (float)(1.0 - (float)(vector_44.m128_f32[0] / 1.4));
                                    wide_9 = *(uint128 *)&PUT_DOWN(v_cmpltss((Vec128)vector_44.m128_u32[0], (Vec128)0x3FB33333u)) & wide_8;
                                    while (value_42 != 3) {
                                        amount_41 = buffer_2[value_42];
                                        buffer_5[value_42] = (float)((float)(*(float *)&wide_9 * 0.30000001) * amount_41) + amount_40;
                                        *((float *)&text + value_42++) = (float)(*(float *)&wide_9 * amount_41) + amount_40;
                                    }
                                    value_59 = 0;
                                    value_60 = 0;
                                    value_43 = vertex_batch_4 + 24LL * value_37;
                                    vector_44.m128_f32[0] = *(float *)&wide_18 * vector_38.m128_f32[0];
                                    pack_color_3 = pack_color_with_alpha((float *)&text, *(float *)&wide_18 * vector_38.m128_f32[0],
                                                                         *(float *)&wide_18 * vector_38.m128_f32[0]);
                                    pack_color_4 = pack_color_with_alpha(buffer_5, vector_44.m128_f32[0], vector_44.m128_f32[0]);
                                    value_56 = (LOW32(amount_58) >> 8) & 1;
                                    value_55 = 128;
                                    value_54 = 0;
                                    value_53 = 896;
                                    build_textured_quad(value_43, (float *)&value_63, vector_39.m256_f32, (float *)&model_hash,
                                                        (float *)&value_59, &pack_color_3);
                                    vector_15 = (Vec128)0x3ECCCCCDu;
                                    amount_38 = amount_61;
                                    vector_12 = (Vec128)(uint32)wide_16;
                                    value_40 = wide_15;
                                }
                                --value_39;
                                value_37 = value_41;
                            }
                            pointer_5 = pointer_16;
                            LOW32(value_38) = value_57;
                        }
                    }
                    value_38 = (uint32)(value_38 + 1);
                }
                pointer_13 = pointer_14;
                pop_render_state_entry(pointer_14, value_37);
            }
            vertex_batch_5 = (uint64 *)allocate_vertex_batch(pointer_13, 6400, buffer_4, current_overlay_effect_texture, 1u, amount_56);
            if (vertex_batch_5) {
                vector_42.m128_f32[0] = (float)menu_effects_int_2cb7f8;
                LOW32(value_44) = 0;
                value_45 = 0;
                vector_41.m128_i32[0] = get_nearer_trail_end(pointer_5, buffer_4);
                while (value_45 != 2) {
                    for (jj = 0; jj < pointer_5[11264] - pointer_5[11265] && (int)value_44 < 6397; jj = wide_17 + 1) {
                        LOW32(wide_17) = jj;
                        trail_point_2 = get_trail_point(pointer_5, vector_41.m128_i32[0], jj);
                        value_64 = AT(uint32, trail_point_2, 36);
                        vector_43.m128_f32[0] = *((float *)pointer_5 + 11267) - AT(float, trail_point_2, 24);
                        jitter_value_3 = jitter_value(vector_42.m128_f32[0], &value_64);
                        if (vector_43.m128_f32[0] >= 0.0 && (float)(vector_43.m128_f32[0] / jitter_value_3) < 1.0 &&
                            (value_45 || (AT(uint8, trail_point_2, 40) & 1) != 0)) {
                            *(float *)&wide_18 = vector_43.m128_f32[0] / jitter_value_3;
                            if ((uint32)is_point_in_view(trail_point_2, buffer_4, &wide_13, &amount_58)) {
                                vector_44.m128_i32[0] = 1065353216;
                                if (*(float *)&wide_18 > 0.5)
                                    vector_44.m128_f32[0] = (float)((float)((float)((float)(*(float *)&wide_18 + -0.5) * 0.80000001) *
                                                                            (float)(*(float *)&wide_18 + -0.5)) *
                                                                    -4.0) +
                                                            1.0;
                                value_46 = AT(uint32, trail_point_2, 36);
                                jitter_value_4 = 1.0 / (float)((float)(vector_43.m128_f32[0] * (float)(vector_43.m128_f32[0] * 6.0)) + 1.0);
                                LOW32(wide_16) = AT(uint32, trail_point_2, 28);
                                random_unit_float_4 = random_unit_float(&value_64);
                                value_47 = 0;
                                amount_61 = amount_58;
                                while (value_47 != 3) {
                                    wide_10 = *(uint32 *)&buffer_3[4 * value_47 + 12];
                                    *((uint32 *)&text + value_47) = *(uint32 *)&buffer_3[4 * value_47];
                                    LOW32(buffer_5[value_47++]) = wide_10;
                                }
                                *(float *)&wide_15 = random_unit_float_4;
                                tiled_value_noise_6 =
                                    get_tiled_value_noise(1024, 0x1Fu, vector_43.m128_f32[0] * 7.0, (float)((value_46 >> 8) & 0x3FF));
                                vector_25 = (Vec128)vector_43.m128_u32[0];
                                vector_26 = (Vec128)(uint32)wide_18;
                                amount_42 = (float)(0.75 * *(float *)&wide_15) + 0.60000002;
                                vector_25.m128_f32[0] = (float)(vector_43.m128_f32[0] * 0.69999999) / 0.12;
                                vector_27 = (Vec128)0x3F800000u;
                                vector_27.m128_f32[0] = (float)(1.0 - *(float *)&wide_18) * 4.0;
                                vector_28 = vector_25;
                                vector_28.m128_f32[0] = vector_25.m128_f32[0] + 0.30000001;
                                amount_43 = (float)(jitter_value_4 * 0.5) + 1.0;
                                amount_44 = (float)(tiled_value_noise_6 * 0.40000001) + 0.80000001;
                                amount_45 = (float)(tiled_value_noise_6 * 0.25) + 0.75;
                                vector_30 = (Vec128)LOW32(amount_61);
                                vector_29 = v_cmpltss((Vec128)LOW32(amount_61), (Vec128)0x3FC00000u);
                                vector_30.m128_f32[0] = (float)(amount_61 + -0.40000001) / 1.1;
                                if (*(uint32 *)&buffer_3[24]) {
                                    value_48 = 0;
                                    vector_31 = (Vec128)0x3F19999Au;
                                    vector_31.m128_f32[0] = 0.60000002 * AT(float, trail_point_2, 24);
                                    amount_46 = (float)(vector_31.m128_f32[0] - v_cvtdq2ps(v_cvttps2dq(vector_31)).m128_f32[0]) + 1.0;
                                    while (value_48 != 3) {
                                        vector_32 = (Vec128)0x3EAAAAABu;
                                        if (value_48 != 2)
                                            vector_32 = AS(Vec128, 0u);
                                        vector_33 = (Vec128)0x3F2AAAABu;
                                        if (value_48 != 1)
                                            vector_33 = vector_32;
                                        vector_34 = vector_33;
                                        vector_34.m128_f32[0] = vector_33.m128_f32[0] + amount_46;
                                        vector_34.m128_f32[0] = (float)((float)((float)(vector_33.m128_f32[0] + amount_46) -
                                                                                v_cvtdq2ps(v_cvttps2dq(vector_34)).m128_f32[0]) *
                                                                        6.0) +
                                                                -3.0;
                                        LOW32(wide_11) = 0x7FFFFFFF;
                                        DWORD1(wide_11) = 0x7FFFFFFF;
                                        DWORD2(wide_11) = 0x7FFFFFFF;
                                        HIGH32(wide_11) = 0x7FFFFFFF;
                                        vector_36 = (Vec128)(*(uint128 *)&vector_34 & wide_11);
                                        vector_35 = vector_36;
                                        vector_35.m128_f32[0] = vector_36.m128_f32[0] + -1.0;
                                        vector_37 = (Vec128)0x3F800000u;
                                        vector_37.m128_i32[0] = minf(1.0, vector_36.m128_f32[0] + -1.0);
                                        amount_47 = v_andnps(v_cmpltss(vector_35, (Vec128)0LL), vector_37).m128_f32[0];
                                        *((float *)&text + value_48++) = (float)(amount_47 * (float)(amount_47 * 0.98000002)) + 0.02;
                                    }
                                    for (kk = 0; kk != 3; ++kk)
                                        buffer_5[kk] = 0.69999999 * *((float *)&text + kk);
                                }
                                value_44 = (int)value_44;
                                value_49 = 0;
                                *(float *)&wide_16 =
                                    (float)(amount_42 *
                                            (float)((float)(amount_43 * (float)(v_blendvps((Vec128)0x3F800000u, vector_28,
                                                                                           v_cmpltss((Vec128)vector_43.m128_u32[0],
                                                                                                     (Vec128)0x3DF5C28Fu))
                                                                                    .m128_f32[0] *
                                                                                *(float *)&wide_16)) *
                                                    vector_44.m128_f32[0])) *
                                    amount_44;
                                *(float *)&wide_18 =
                                    v_blendvps((Vec128)0x3F800000u, vector_30, vector_29).m128_f32[0] *
                                    (float)(v_blendvps((Vec128)0x3F800000u, vector_27, v_cmpltss((Vec128)0x3F400000u, vector_26))
                                                .m128_f32[0] *
                                            amount_45);
                                while (!value_45 && value_49 <= 1) {
                                    if (value_44 >= 6397) {
                                        pointer_5 = pointer_16;
                                        goto LABEL_245;
                                    }
                                    amount_48 = AT(float, trail_point_2, 28);
                                    amount_49 = (float)(amount_48 * 2.3) + 0.55000001;
                                    amount_50 = amount_49;
                                    if (value_49) {
                                        amount_49 = amount_48 * 0.55000001;
                                        amount_50 = amount_48 + amount_48;
                                    }
                                    for (mm = 0; mm != 3; ++mm) {
                                        if ((uint32)mm == 1) {
                                            amount_51 = amount_49 * AT(float, trail_point_2, 12);
                                        } else {
                                            amount_51 = 0.0;
                                            if (!(uint32)mm)
                                                amount_51 = amount_49 * AS_FLOAT(AT(uint32, trail_point_2, 16) ^ 0x80000000);
                                        }
                                        vector_39.m256_f32[mm] = amount_51;
                                        amount_52 = *(float *)(trail_point_2 + 4 * mm + 12);
                                        *((float *)&model_hash + mm) = (float)(amount_50 + amount_50) * amount_52;
                                        amount_53 = 0.029999999;
                                        if (mm != 2)
                                            amount_53 = 0.0;
                                        *((float *)&value_63 + mm) =
                                            amount_53 + (float)((float)(AS_FLOAT(LOW32(amount_50) ^ 0x80000000) * amount_52) +
                                                                *((float *)&wide_13 + mm));
                                    }
                                    pack_color = pack_color_with_alpha(
                                        (float *)&text,
                                        (float)(*(float *)&wide_18 * menu_effects_data_242768[value_49 == 0]) * vector_44.m128_f32[0], 0.0);
                                    value_59 = 0;
                                    value_60 = 0;
                                    pack_color_3 = pack_color;
                                    pack_color_4 = pack_color;
                                    value_56 = 0;
                                    value_55 = 128;
                                    value_54 = 128;
                                    value_53 = 896;
                                    build_textured_quad((int64)&vertex_batch_5[3 * value_44], (float *)&value_63, vector_39.m256_f32,
                                                        (float *)&model_hash, (float *)&value_59, &pack_color_3);
                                    ++value_49;
                                    value_44 += 4;
                                }
                                pointer_5 = pointer_16;
                                if (value_45) {
                                    vector_44.m128_i32[0] = random_unit_float(&value_64);
                                    compute_trail_side_vectors((int64)&wide_13, (int64)&vector_39, (int64)&model_hash, amount_61,
                                                               (float)(*(float *)&wide_16 * AT(float, trail_point_2, 32)) /
                                                                   AT(float, trail_point_2, 28),
                                                               *(float *)&wide_16 * 1.12);
                                    amount_54 = vector_43.m128_f32[0];
                                    value_50 = 0;
                                    *((float *)&wide_13 + 2) = (float)(*(float *)&wide_16 * -0.050000001) + *((float *)&wide_13 + 2);
                                    amount_55 = (float)(*(float *)&wide_16 * 0.44999999) * jitter_value_4;
                                    while (value_50 != 3) {
                                        *((float *)&value_63 + value_50) = amount_55 * *(float *)(trail_point_2 + 4 * value_50 + 12);
                                        ++value_50;
                                    }
                                    value_51 = (int64)&vertex_batch_5[3 * (int)value_44];
                                    vector_44.m128_i32[0] =
                                        (uint32)(int64)(float)((float)(amount_54 * 21.0) + (float)(vector_44.m128_f32[0] * 28.0)) % 0x1C;
                                    pack_color_2[0] = pack_color_with_alpha((float *)&text, *(float *)&wide_18, *(float *)&wide_18);
                                    pack_color_2[1] = pack_color_with_alpha(buffer_5, *(float *)&wide_18, *(float *)&wide_18);
                                    value_52 = (uint32)((vector_44.m128_i32[0] << 6) - 896);
                                    if (vector_44.m128_i32[0] < 0xEu)
                                        value_52 = (uint32)(vector_44.m128_i32[0] << 6);
                                    value_56 = (AT(uint32, trail_point_2, 36) >> 30) & 1;
                                    value_55 = 64;
                                    value_54 = (uint8)(vector_44.m128_i32[0] >= 0xEu) << 7;
                                    value_53 = value_52;
                                    build_textured_quad(value_51, (float *)&wide_13, vector_39.m256_f32, (float *)&model_hash,
                                                        (float *)&value_63, pack_color_2);
                                    LOW32(value_44) = value_44 + 4;
                                }
                            }
                        }
                    LABEL_245:;
                    }
                    ++value_45;
                }
                pop_render_state_entry(pointer_14, value_44);
            }
        }
    } else {
        set_flag_bits(4, 0);
    }
    menu_effects_int_2f6070 = get_time_microseconds() - time_microseconds;
}

// Writes one vertex with position and color into the draw buffer.
int64 add_effect_vertex(int64 *pointer_1, float *pointer_2, float *entity_position, float *pointer_3, float *pointer_4, vec_f4 vector_1_in,
                        vec_f4 vector_2_in, float amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int value_1, value_3, value_6;
    int64 result, i, value_2, value_4, value_5;
    float amount_2, amount_3, amount_4, amount_5;

    value_1 = *((uint32 *)pointer_1 + 4);
    result = 4278190080LL;
    if (!value_1)
        result = (uint32)(int64)(float)((float)((float)(amount_1 * *((float *)pointer_1 + 11)) * 255.0) + 0.5) << 24;
    for (i = 0; i != 24; i += 8) {
        amount_2 = *pointer_4;
        if (value_1)
            amount_3 = (float)((float)(amount_1 * (float)((float)(1.0 - amount_2) * 0.85000002)) + amount_2) * *((float *)pointer_1 + 12);
        else
            amount_3 = amount_2 * amount_1;
        amount_4 = (float)(255.0 * amount_3) + 0.5;
        value_2 = (int64)minf(255.0, amount_4);
        if (amount_4 < 0.0)
            LOW32(value_2) = 0;
        ++pointer_4;
        value_3 = (uint32)value_2 << i;
        result = value_3 | (uint32)result;
    }
    value_4 = *((int *)pointer_1 + 2);
    value_5 = *pointer_1;
    value_6 = value_4 + 1;
    value_4 *= 24;
    *((uint32 *)pointer_1 + 2) = value_6;
    vector_1.m128_i32[1] = vector_1.m128_i32[0];
    vector_1.m128_i32[2] = vector_1.m128_i32[0];
    vector_1.m128_i32[3] = vector_1.m128_i32[0];
    amount_5 = (float)(vector_2.m128_f32[0] * pointer_3[2]) + (float)((float)(vector_1.m128_f32[0] * entity_position[2]) + pointer_2[2]);
    vector_2.m128_i32[1] = vector_2.m128_i32[0];
    vector_2.m128_i32[2] = vector_2.m128_i32[0];
    vector_2.m128_i32[3] = vector_2.m128_i32[0];
    AT(uint64, value_5, value_4) =
        v_fmadd213ps(vector_2, (Vec128) * (uint64 *)pointer_3,
                     v_fmadd213ps(vector_1, (Vec128) * (uint64 *)entity_position, (Vec128) * (uint64 *)pointer_2))
            .m128_u64[0];
    *(float *)(value_5 + value_4 + 8) = amount_5;
    *(uint32 *)(value_5 + value_4 + 12) = result;
    *(uint64 *)(value_5 + value_4 + 16) = 0;
    return result;
}

// Appends a point to a ring of 1024 trail points.
int64 add_trail_point(uint32 *pointer_1, int64 arg_1, int64 arg_2, int arg_3, float amount_1, float amount_2, float amount_3) {
    int value_1, value_2, value_3;
    int16 value_4;
    int64 result, value_5, value_6;
    int128 wide_1;
    uint32 value_7;

    random_unit_float(pointer_1 + 11266);
    value_1 = pointer_1[11264];
    value_2 = pointer_1[11266];
    value_3 = value_1 + 1;
    value_4 = value_1;
    result = (uint32)(value_1 - 1023);
    pointer_1[11264] = value_3;
    value_5 = AT(uint64, arg_2, 4);
    value_6 = 11LL * (value_4 & 0x3FF);
    DWORD2(wide_1) = AT(uint32, arg_1, 8);
    HIGH32(wide_1) = *(uint32 *)arg_2;
    *(uint64 *)&wide_1 = *(uint64 *)arg_1;
    *(uint128 *)&pointer_1[value_6] = wide_1;
    *(uint64 *)&pointer_1[value_6 + 4] = value_5;
    *(float *)&pointer_1[value_6 + 6] = amount_1;
    *(float *)&pointer_1[value_6 + 7] = amount_2;
    *(float *)&pointer_1[value_6 + 8] = amount_3;
    pointer_1[value_6 + 9] = value_2;
    pointer_1[value_6 + 10] = arg_3;
    value_7 = pointer_1[11265];
    if (value_3 - value_7 < 0x401)
        result = value_7;
    pointer_1[11265] = result;
    return result;
}

// Returns -1 or 1 for which end of the trail is closer to a point.
int64 get_nearer_trail_end(int64 arg_1, int64 arg_2) {
    float amount_1, amount_2, amount_3, amount_4;
    int64 i;

    amount_1 = 0.0;
    for (i = 0; i != 3; ++i) {
        amount_2 = *(float *)(arg_1 + 44LL * (AT(uint32, arg_1, 45060) & 0x3FF) + 4 * i);
        amount_3 = *(float *)(arg_2 + 4 * i);
        amount_4 = *(float *)(arg_1 + 44LL * (((uint16)AT(uint32, arg_1, 45056) - 1) & 0x3FF) + 4 * i);
        amount_1 = amount_1 + (float)((float)((float)(amount_2 - amount_3) * (float)(amount_2 - amount_3)) -
                                      (float)((float)(amount_4 - amount_3) * (float)(amount_4 - amount_3)));
    }
    return 2 * (uint32)(amount_1 > 0.0) - 1;
}

// Returns a trail point counted from either end.
int64 get_trail_point(int64 arg_1, int arg_2, int arg_3) {
    int value_1;

    if (arg_2 <= 0)
        value_1 = AT(uint32, arg_1, 45056) + ~arg_3;
    else
        value_1 = AT(uint32, arg_1, 45060) + arg_3;
    return 44LL * (value_1 & 0x3FF) + arg_1;
}

// Returns distance and direction to a point and whether it is in front.
int64 is_point_in_view(int64 trail_point, int64 arg_1, int64 text, uint32 *pointer_1) {
    Vec128 vector_1, vector_2;
    int64 value_1;
    float amount_1;

    vector_1 = AS(Vec128, 0u);
    value_1 = 0;
    vector_2 = AS(Vec128, 0u);
    while (value_1 != 3) {
        amount_1 = *(float *)(trail_point + 4 * value_1) - *(float *)(arg_1 + 4 * value_1);
        *(float *)(text + 4 * value_1) = amount_1;
        vector_2.m128_f32[0] = (float)(amount_1 * amount_1) + vector_2.m128_f32[0];
        vector_1.m128_f32[0] = (float)(amount_1 * *(float *)(4 * value_1++ + GAME_DC26980)) + vector_1.m128_f32[0];
    }
    vector_2.m128_i32[0] = sqrtf(vector_2.m128_f32[0]);
    *pointer_1 = vector_2.m128_i32[0];
    return v_cmpltss((Vec128)0xBF800000, vector_1).m128_u8[0] & v_cmpltss((Vec128)0x3ECCCCCDu, vector_2).m128_u8[0] & 1;
}

// Computes sideways and upward offset vectors for a direction.
int64 compute_trail_side_vectors(int64 text, int64 text_2, int64 model_hash, float amount_1, float amount_2, float amount_3) {
    float amount_4, amount_5, amount_6, amount_7, amount_8, amount_9;
    int64 result;

    amount_4 = AT(float, text, 4);
    result = 0;
    amount_5 = sqrtf((float)(*(float *)text * *(float *)text) + (float)(amount_4 * amount_4)) + 0.001;
    amount_6 = AS_FLOAT(AT(uint32, text, 8) ^ 0x80000000) / amount_1;
    *(float *)text_2 = amount_2 * (float)(amount_4 / amount_5);
    AT(float, text_2, 4) = amount_2 * (float)(AS_FLOAT(*(uint32 *)text ^ 0x80000000) / amount_5);
    AT(uint32, text_2, 8) = 0;
    amount_7 = (float)(amount_6 * (float)(*(float *)text / amount_5)) * 0.69999999;
    *(float *)model_hash = amount_7;
    amount_8 = (float)(amount_6 * (float)(AT(float, text, 4) / amount_5)) * 0.69999999;
    AT(float, model_hash, 4) = amount_8;
    AT(uint32, model_hash, 8) = 1065353216;
    amount_9 = amount_3 / sqrtf((float)((float)(amount_7 * amount_7) + (float)(amount_8 * amount_8)) + 1.0);
    while (result != 3) {
        *(float *)(model_hash + 4 * result) = amount_9 * *(float *)(model_hash + 4 * result);
        ++result;
    }
    return result;
}

// Writes the four vertices of a textured quad.
int64 build_textured_quad(int64 arg_1, float *pointer_1, float *pointer_2, float *model_hash, float *pointer_3, int64 pack_color) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6;
    int128 wide_1;
    int64 result, value_2;
    uint64 value_1;
    int value_3, value_4, value_5, value_6;
    float amount_1, amount_2;
    uint32 value_7;
    float *pointer_4;

    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    result = value_7;
    pointer_4 = (float *)(arg_1 + 16);
    value_1 = 0;
    while (value_1 != 4) {
        vector_2.m128_i32[0] = 1065353216;
        value_2 = 0;
        if (value_1 < 2)
            vector_2.m128_i32[0] = 0;
        vector_3 = vector_1;
        vector_3.m128_f32[0] = (float)((uint32)(value_1 - 1) < 2 ? 1 : -1);
        vector_4.m128_f32[0] = vector_3.m128_f32[0];
        vector_4.m128_f32[1] = vector_3.m128_f32[0];
        vector_4.m128_f32[2] = vector_3.m128_f32[0];
        vector_4.m128_f32[3] = vector_3.m128_f32[0];
        vector_5 = vector_3;
        if (value_7)
            vector_5 = (Vec128)(*(uint128 *)&vector_4 ^ wide_1);
        vector_1 = (Vec128) * (uint64 *)pointer_1;
        LOW8(value_2) = value_1++ >= 2;
        value_3 = *(uint32 *)(pack_color + 4 * value_2);
        vector_5.m128_f32[0] = (float)((float)value_6 * (float)((float)(0.5 * vector_5.m128_f32[0]) + 0.5)) + (float)value_4;
        amount_1 = (float)(vector_2.m128_f32[0] * (float)(model_hash[2] + pointer_3[2])) +
                   (float)((float)(vector_3.m128_f32[0] * pointer_2[2]) + pointer_1[2]);
        vector_2.m128_i32[1] = vector_2.m128_i32[0];
        vector_2.m128_i32[2] = vector_2.m128_i32[0];
        vector_2.m128_i32[3] = vector_2.m128_i32[0];
        *((uint64 *)pointer_4 - 2) = v_fmadd213ps(vector_2, v_addps((Vec128) * (uint64 *)model_hash, (Vec128) * (uint64 *)pointer_3),
                                                  v_fmadd213ps((Vec128) * (uint64 *)pointer_2, vector_4, vector_1))
                                         .m128_u64[0];
        amount_2 = (float)((float)(1.0 - vector_2.m128_f32[0]) * 128.0) + (float)value_5;
        vector_6 = vector_5;
        vector_6.m128_f32[1] = amount_2;
        *(pointer_4 - 2) = amount_1;
        *((uint32 *)pointer_4 - 1) = value_3;
        *(uint64 *)pointer_4 = v_mulps(vector_6, (Vec128)0x3B8000003A800000uLL).m128_u64[0];
        pointer_4 += 6;
    }
    return result;
}

// ============================================================================
//  Sky And Resources
// ============================================================================

// Removes the custom render callback and disables its hook.
int64 clear_render_callback(void) {
    portal_render_callback = 0;
    return set_flag_bits(2, 0);
}

// Stores a render callback with its argument and enables the hook.
int64 set_render_callback(int64 arg_1, int arg_2) {
    int_2d0e30 = arg_2;
    portal_render_callback = arg_1;
    return set_flag_bits(2, 1);
}

// Restores the previous entry of a small render state stack.
uint64 pop_render_state_entry(uint32 *pointer_1, uint32 arg_1) {
    uint32 value_1;
    int64 value_2;
    uint64 result;

    value_1 = pointer_1[1];
    value_2 = 10LL * (value_1 - 1);
    result = (JOIN64(value_1, arg_1) - 1) >> 32;
    *pointer_1 = arg_1 + pointer_1[value_2 + 8];
    pointer_1[value_2 + 9] = arg_1;
    pointer_1[1] = result;
    return result;
}

// Scales a light value by factors chosen from a visibility bit mask.
int64 apply_exposure_bits(int arg_1, float scene_light_level) {
    float amount_1, amount_2, amount_3;
    int64 result;

    amount_1 = 1.5;
    amount_2 = scene_light_level / 1.5;
    if ((arg_1 & 8) != 0)
        amount_1 = amount_2 * 1.5;
    for (result = 4; (uint32)result; result = (uint32)result >> 1) {
        amount_2 = sqrtf(amount_2);
        amount_3 = 1.0;
        if ((arg_1 & (uint32)result) != 0)
            amount_3 = amount_2;
        amount_1 = amount_1 * amount_3;
    }
    return result;
}

// Interpolates position, rotation and speed from recorded samples at a time.
int64 sample_motion_history(int64 arg_1, uint64 arg_2, int64 entity_position, Vec128 *pointer_1, int64 text) {
    Vec128 vector_1, vector_2, vector_3, vector_4;
    uint32 value_1, value_2, value_3, value_4, value_5, value_6, value_8, value_9, value_10;
    int64 value_7, value_12, value_13, value_14, value_15, value_17, result;
    int value_11;
    bool value_16;
    float amount_1, amount_2, amount_3, amount_4;

    value_1 = AT(uint32, arg_1, 84);
    value_2 = arg_2 - *(uint64 *)arg_1;
    value_3 = value_1 - 1;
    value_4 = value_1;
    if (arg_2 <= *(uint64 *)arg_1)
        value_2 = 0;
    value_5 = value_1 - 200;
    value_6 = value_1 - 1;
    if (value_1 < 0xC8)
        value_5 = 0;
    value_7 = arg_1 + 100;
    if (value_5 < value_3)
        value_6 = value_5;
    while (1) {
        value_8 = value_3;
        value_9 = value_4;
        value_10 = value_3 / 0xC8;
        if (value_8 <= value_5)
            break;
        value_11 = -200 * value_10;
        value_3 = value_8 - 1;
        --value_4;
        value_12 = value_8 + value_11;
        if (*(uint32 *)(value_7 + 24 * value_12) <= value_2)
            goto LABEL_11;
    }
    value_12 = value_6 % 0xC8;
LABEL_11:
    value_13 = value_7 + 24 * value_12;
    value_14 = value_13;
    if (value_8 + 1 < value_1)
        value_14 = 24LL * (value_9 % 0xC8) + value_7;
    value_15 = (uint32)(*(uint32 *)value_14 - *(uint32 *)value_13);
    value_16 = value_2 <= *(uint32 *)value_13;
    value_17 = value_2 - *(uint32 *)value_13;
    vector_1.m128_f32[0] = (float)value_15;
    vector_2 = vector_1;
    vector_2.m128_f32[0] = (float)value_15 * 0.000001;
    if (value_16)
        amount_1 = 0.0;
    else
        amount_1 = (float)((float)value_17 * 0.000001) / vector_2.m128_f32[0];
    amount_4 = (float)value_15 * 0.000001;
    LOW32(amount_2) = v_cmpltss((Vec128)0LL, vector_2).m128_u32[0] & LOW32(amount_1);
    vector_3.m128_i32[0] = 939524352;
    vector_3.m128_i32[1] = 939524352;
    vector_3.m128_i32[2] = 939524352;
    vector_3.m128_i32[3] = 939524352;
    vector_4 = v_mulps(v_cvtdq2ps((Vec128)v_pmovsxwd((Vec128)AT(uint64, value_13, 16))), vector_3);
    *(double *)vector_4.m128_u64 = ((double (*)())slerp_quaternions)(
        *(double *)vector_4.m128_u64,
        *(double *)v_mulps(v_cvtdq2ps((Vec128)v_pmovsxwd((Vec128)AT(uint64, value_14, 16))), vector_3).m128_u64);
    *pointer_1 = vector_4;
    for (result = 0; result != 3; ++result) {
        amount_3 = 0.0;
        *(float *)(entity_position + 4 * result) =
            (float)((float)(*(float *)(value_14 + 4 * result + 4) - *(float *)(value_13 + 4 * result + 4)) * amount_2) +
            *(float *)(value_13 + 4 * result + 4);
        if (amount_4 > 0.0)
            amount_3 = (float)(*(float *)(value_14 + 4 * result + 4) - *(float *)(value_13 + 4 * result + 4)) / amount_4;
        *(float *)(text + 4 * result) = amount_3;
    }
    return result;
}

// Passes the effect state to the sky exposure probe.
int64 update_sky_probe(int64 arg_1, int64 arg_2) {
    return probe_sky_exposure((uint32 *)((char *)0x3E5B4LL + arg_1), (int *)(arg_1 + 255416), AT(uint64, arg_2, 48), arg_2 + 16);
}

// Probably: returns the game table index plus one for a set bit.
int64 get_resource_slot_index(int arg_1) {
    int64 value_1, value_2;
    uint32 value_3;
    int value_4;

    value_1 = (*(uint64 *)GAME_DC27998);
    value_2 = (*(uint64 *)GAME_DC279A8);
    value_3 = 0;
    if ((uint32)is_valid_pointer((*(uint64 *)GAME_DC27998))) {
        if ((uint32)is_valid_pointer(value_2)) {
            value_4 = *(uint32 *)(value_1 + 4LL * (arg_1 / 32));
            if (_bittest(&value_4, arg_1))
                return (uint32) * (uint16 *)(value_2 + 2LL * arg_1) + 1;
        }
    }
    return value_3;
}

// Probably: updates 2048 entries' indices and visits the game's objects if any changed.
void refresh_tracked_drawables(uint64 arg_1, int arg_2) {
    int64 value_1;
    int value_2, resource_slot_index;
    uint32 *pointer_1;
    uint64 buffer_1[6];

    pointer_1 = (uint32 *)(spawn_particle_data + 378276);
    value_1 = 0;
    value_2 = 0;
    buffer_1[0] = arg_1;
    while (value_1 != 2048) {
        if (*(uint64 *)(pointer_1 - 3) > arg_1) {
            resource_slot_index = get_resource_slot_index(value_1);
            if (resource_slot_index) {
                if (arg_2 || *pointer_1 != resource_slot_index) {
                    *pointer_1 = resource_slot_index;
                    value_2 = 1;
                }
            }
        }
        ++value_1;
        pointer_1 += 4;
    }
    if (value_2) {
        game_401050(GAME_EAB6F10);
        game_3505880(buffer_1, visit_drawable_block);
        game_401000(GAME_EAB6F10);
    }
}

// Iteration callback that walks the items of one block.
int64 visit_drawable_block(int64 arg_1, int64 arg_2, int arg_3) {
    game_859C0D0(arg_2, arg_1, count_matching_drawable, arg_3);
    return AT(uint32, arg_2, 96) == 0;
}

// Probably: per item callback that counts items matching a tracked entry.
int64 count_matching_drawable(uint64 *pointer_1, int64 arg_1) {
    int64 value_1, value_2;
    bool value_3;

    LOW32(value_1) = 0;
    if ((uint64)(arg_1 - (*(uint64 *)GAME_DC27990)) <= 0x87FFF) {
        LOW32(value_1) = 0;
        if (*(uint64 *)(spawn_particle_data + 16 * (((int)arg_1 - (*(uint64 *)GAME_DC27990)) / 0x110u) + 378264) > *pointer_1 &&
            !AT(uint64, arg_1, 104)) {
            value_2 = AT(uint64, arg_1, 96);
            if (!value_2 || (AT(uint8, value_2, 292) & 0x44) == 0) {
                value_3 = menu_effects_int_2f5d9c++ == -1;
                return !value_3;
            }
        }
    }
    return (uint32)value_1;
}

// Appends time, position and rotation to a ring of 200 samples.
int64 record_motion_sample(uint32 *pointer_1, int arg_1, int64 arg_2, int64 entity_position) {
    uint32 value_1;
    int64 value_2, result;

    value_1 = pointer_1[21];
    value_2 = 0;
    pointer_1[21] = value_1 + 1;
    result = (int64)&pointer_1[6 * (value_1 % 0xC8) + 25];
    *(uint32 *)result = arg_1 - *pointer_1;
    AT(uint64, result, 4) = *(uint64 *)arg_2;
    AT(uint32, result, 12) = AT(uint32, arg_2, 8);
    while (value_2 != 4) {
        *(uint16 *)(result + 2 * value_2 + 16) = (int)(float)(32767.0 * *(float *)(entity_position + 4 * value_2));
        ++value_2;
    }
    return result;
}

// Casts a rotating upward ray each call and counts how many of eight are open.
int64 probe_sky_exposure(uint32 *pointer_1, int *pointer_2, int64 arg_1, int64 arg_2) {
    uint32 value_1, value_2, value_3;
    int model_hash, cast_ray_2, value_4;
    int64 result;
    Vec128 vector_1, vector_2;
    uint64 value_5, model_hash_2;
    float amount_1, amount_2;

    value_1 = *pointer_1;
    model_hash = arg_2;
    value_2 = *pointer_1 + 1;
    *pointer_1 = value_2;
    value_3 = value_1 % 0xC;
    result = value_1 / 0xC;
    if (!value_3) {
        get_entity_coords_3d(arg_1, &value_5);
        vector_1.m128_i32[0] = 1114636288;
        vector_1.m128_i32[1] = 1114636288;
        vector_1.m128_i32[2] = 1114636288;
        vector_1.m128_i32[3] = 1114636288;
        vector_2 = (Vec128)menu_effects_data_2452c0[(value_2 / 0xC) & 3];
        amount_1 = amount_1 + 1.2;
        model_hash_2 = v_fmadd213ps(vector_1, vector_2, (Vec128)value_5).m128_u64[0];
        amount_2 = amount_1 + 60.0;
        cast_ray_2 = cast_ray((int)&value_5, (int)&model_hash_2, 131073, model_hash, 0, 0) ^ 1;
        if (*pointer_1 == 1)
            value_4 = 255 * cast_ray_2;
        else
            value_4 = cast_ray_2 + 2 * *pointer_2;
        *pointer_2 = value_4;
        result = __popcnt((uint8)value_4);
        sky_exposure_bits = result;
    }
    return result;
}

// ============================================================================
//  Colors And Timing
// ============================================================================

// Gives back the background blur requests the menu made.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/menu/menu_effects.s.
int64 release_blur_requests() {
    int64 result, value_1;

    result = 0x9200000800LL;
    if ((*(uint64 *)0x9200000800)) {
        value_1 = (*(uint64 *)0x9200000800) + 31744LL;
        if ((*(uint64 *)0x9200000800) != -31744 && *(uint64 *)value_1 == 0x52554C4258464748LL) {
            if (!*(uint32 *)((*(uint64 *)0x9200000800) + 32144LL) ||
                (atomic_decrement((volatile int32 *)GAME_C30D454), AT(uint32, value_1, 400) = 0,
                 result = write_log_line("blur released, count %d", (*(uint64 *)GAME_C30D454)),
                 *(uint64 *)value_1 == 0x52554C4258464748LL)) {
                if (!AT(uint32, value_1, 504) || (atomic_decrement((volatile int32 *)GAME_C30D454), AT(uint32, value_1, 504) = 0,
                                                  *(uint64 *)value_1 == 0x52554C4258464748LL)) {
                    result = AT(uint32, value_1, 992);
                    if ((uint32)result) {
                        _InterlockedSub((volatile int32 *)GAME_C30D454, result);
                        AT(uint32, value_1, 992) = 0;
                        ++blur_release_generation;
                    }
                }
            }
        }
    }
    return result;
}
#endif

// Copies one of two stored 16-byte entity handles and resolves it.
int64 load_stored_entity_handle(int64 *pointer_1, int64 arg_1) {
    int64 value_1;
    int64 *pointer_2;
    int64 *pointer_3;

    pointer_2 = &long_2f4848;
    if (!(uint32)arg_1)
        pointer_2 = &long_2f4838;
    value_1 = *pointer_2;
    pointer_3 = &long_2f4850;
    if (!(uint32)arg_1)
        pointer_3 = &long_2f4840;
    *pointer_1 = value_1;
    pointer_1[1] = *pointer_3;
    return get_entity_from_handle(pointer_1);
}

// Converts a hue in degrees into red, green and blue values for the rainbow color.
int64 convert_hue_to_rgb_18f0fa(uint32 arg_1, int64 arg_2) {
    int64 value_1, result;
    int16 i, value_2;

    value_1 = 0;
    for (i = 180 - arg_1;; i -= 60) {
        result = arg_1 / 0xB4;
        if (value_1 == 3)
            break;
        value_2 = i + 180 * result;
        if (arg_1 % 0xB4 < 0x5A)
            value_2 = arg_1 % 0xB4;
        arg_1 += 60;
        *(uint32 *)(arg_2 + 4 * value_1++) = (uint16)(255 * value_2) / 0x5Au;
    }
    return result;
}

// Splits a packed 24-bit color into three integers.
int64 unpack_rgb_color(uint32 arg_1, uint32 *pointer_1) {
    int64 result;

    result = HIGH16(arg_1);
    *pointer_1 = result;
    pointer_1[1] = BYTE1(arg_1);
    pointer_1[2] = (uint8)arg_1;
    return result;
}

// Converts a packed color into four floats with default alpha.
int64 unpack_color_to_floats(uint64 arg_1, int64 arg_2) {
    int64 value_1;
    float amount_1;
    int64 result;
    float *pointer_1;

    value_1 = 32;
    pointer_1 = (float *)arg_2;
    while (value_1 != 56) {
        amount_1 = 1.0;
        if (arg_1)
            amount_1 = (float)(uint8)(arg_1 >> value_1) * 0.0039215689;
        *pointer_1++ = amount_1;
        value_1 += 8;
    }
    result = arg_1 == 0;
    AT(uint32, arg_2, 12) = menu_effects_data_2434e8[result];
    return result;
}

// Advances an 8 byte aligned write offset by a size.
int64 advance_aligned_offset(int arg_1) {
    int64 result;

    result = arg_1 + (aligned_allocation_offset & 0xFFFFFFF8) + 8;
    aligned_allocation_offset = arg_1 + (aligned_allocation_offset & 0xFFFFFFF8) + 8;
    return result;
}

// Moves a point with its parent object's matrix when it is still close.
void follow_anchor_point(int64 arg_1, int particle_anchor_slot, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2, i, j, text;
    float amount_1;
    char *text_1;

    AT(uint32, arg_3, 8) = AT(uint32, arg_2, 8);
    *(uint64 *)arg_3 = *(uint64 *)arg_2;
    if (particle_anchor_slot >= 0) {
        text_1 = (char *)0x30428LL + 32 * (uint32)particle_anchor_slot + arg_1;
        value_1 = *((uint64 *)text_1 + 1);
        get_entity_coords_3d(value_1, &text);
        value_2 = value_1 + 64;
        for (i = 0; i != 3; ++i) {
            amount_1 = *(float *)&text_1[4 * i + 16];
            for (j = 0; j != 3; ++j)
                *((float *)&text + j) = (float)(amount_1 * *(float *)(value_2 + 4 * j)) + *((float *)&text + j);
            value_2 += 16;
        }
        if (get_distance_squared((float *)&text, (float *)arg_2) < 2.25) {
            *(uint64 *)arg_3 = text;
        }
    }
}

// Packs four floats into a 32 bit color.
int64 pack_float_color(float *pointer_1) {
    int64 result, i, value_1;
    float amount_1;
    int value_2;

    result = 0;
    for (i = 0; i != 32; i += 8) {
        amount_1 = *pointer_1;
        LOW32(value_1) = 0;
        if (*pointer_1 >= 0.0) {
            LOW32(value_1) = 255;
            if (amount_1 <= 1.0)
                value_1 = (int64)(float)((float)(255.0 * amount_1) + 0.5);
        }
        value_2 = (uint32)value_1 << i;
        ++pointer_1;
        result = value_2 | (uint32)result;
    }
    return result;
}

// Interpolates a color from a gradient table and scales it.
float *sample_color_ramp(int64 arg_1, vec_f4 vector_1_in, float amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2;
    float amount_2, amount_3, amount_4, amount_5;
    uint32 value_1;
    int64 value_2;
    float *pointer_1;
    float *result;
    float *pointer_2;

    vector_2 = (Vec128)0x3F7FBE77u;
    pointer_1 = (float *)&menu_effects_data_27e6e0;
    vector_2.m128_i32[0] = minf(0.99900001, vector_1.m128_f32[0]);
    LOW32(amount_2) = v_andnps(v_cmpltss(vector_1, (Vec128)0), vector_2).m128_u32[0];
    value_1 = -1;
    do {
        amount_3 = *pointer_1;
        pointer_1 += 4;
        ++value_1;
    } while (amount_2 > amount_3);
    result = pointer_1 - 3;
    pointer_2 = (float *)((char *)&menu_effects_data_27e6d0 + 16 * value_1 + 4);
    value_2 = 0;
    amount_4 = (float)(amount_2 - *(pointer_2 - 1)) / (float)(amount_3 - *(pointer_2 - 1));
    while (value_2 != 3) {
        amount_5 = *result++;
        *(float *)(arg_1 + 4 * value_2) =
            amount_1 * (float)((float)(amount_4 * (float)(amount_5 - pointer_2[value_2])) + pointer_2[value_2]);
        ++value_2;
    }
    return result;
}

// Computes an effect's end time, longer for larger distances.
uint64 get_distance_based_end_time(uint64 *pointer_1, float amount_1) {
    float amount_2;
    uint64 result;

    amount_2 =
        (float)((float)((float)(minf(get_vector_distance((int64)(pointer_1 + 3), (int64)pointer_1 + 36), 110.0) * 0.0020000001) + 0.2) *
                amount_1) *
        1000000.0;
    result = *pointer_1 + ((int64)amount_2 | ((int64)amount_2 >> 63) & (int64)(float)(amount_2 - 9.223372e18));
    if (pointer_1[1] > result)
        return pointer_1[1];
    return result;
}

// Scales a value by a random factor between 0.7 and 1.
float jitter_value(float amount_1, int64 arg_1) {
    return (float)((float)(random_unit_float((uint32 *)arg_1) * 0.30000001) + 0.69999999) * amount_1;
}

// Packs scaled RGB and alpha into one 32 bit color.
int64 pack_color_with_alpha(float *pointer_1, float amount_1, float amount_2) {
    int64 value_1, result;
    float amount_3;
    int value_2;

    value_1 = 0;
    result = (uint32)(int64)(float)((float)(255.0 * minf(amount_2, 1.0)) + 0.5) << 24;
    while (value_1 != 24) {
        amount_3 = amount_1 * *pointer_1++;
        value_2 = (int64)minf(255.0, (float)(255.0 * amount_3) + 0.5) << value_1;
        value_1 += 8;
        result = value_2 | (uint32)result;
    }
    return result;
}

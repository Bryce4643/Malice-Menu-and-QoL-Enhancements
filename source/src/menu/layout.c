// ============================================================================
//  Layout
//  The menu's size and placement: rows, panels, page kinds and screen
//  scaling.
//
//  In this file:
//    Loading The Layout                           3
//    Rows And Panel                               19
//    Text And Values                              9
//    Page Kinds                                   8
//    Screen Scaling                               4
// ============================================================================

#include "functions.h"

// ============================================================================
//  Loading The Layout
// ============================================================================

// Loads the layout file and applies the saved menu position.
int64 load_layout_config(void) {
    int file, active_theme_id, active_theme_id_2, value_1, value_2, value_3, value_4, page_row_count, current_visible_rows_per_page,
        value_5;
    uint64 i;
    int64 result;
    int is_shared_flag_set_in, is_shared_flag_set_in_2;
    double current_configured_rows_per_page, current_configured_rows_per_page_2, current_configured_rows_per_page_3,
        current_configured_rows_per_page_4, amount_1, amount_2, current_configured_rows_per_page_5, current_configured_rows_per_page_6,
        amount_3;
    uint32 buffer_1[19];

    if ((*(uint64 *)0x9200000860) != 844710220) {
        reset_shared_palette();
        file = read_file_or_shared_copy(1u, "/data/leonida/config/layout.cfg", buffer_1, 0x4Cu);
        if (file >= 8 && (buffer_1[0] == 827933004 || buffer_1[0] == 844710220)) {
            for (i = 8; i != 80 && i <= (uint32)file; i += 4LL)
                AT(uint32, i, 0x920000085CLL) = buffer_1[i / 4 - 1];
            if (buffer_1[0] == 827933004 && (*(uint64 *)0x920000086C) == 18) {
                (*(uint64 *)0x920000086C) = 19;
                layout_save_due_at = menu_frame_counter + 90;
            }
            clamp_layout_settings();
            write_log_line("layout.cfg loaded");
        } else {
            write_log_line("layout.cfg not used (%d)", file);
        }
    }
    result = (int64)get_theme_settings_block();
    if (AT(uint16, result, 6)) {
        is_shared_flag_set_in = is_shared_flag_set_in_classic();
        current_configured_rows_per_page = *(double *)&layout_long_3038e8;
        is_shared_flag_set_in_2 = is_shared_flag_set_in;
        amount_3 = *(double *)&layout_long_3038e8;
        if (is_menu_open) {
            if (!layout_int_3038dc && (*(uint64 *)0x92000008A4) != 0 && !is_shared_flag_set_in) {
                active_theme_id = get_active_theme_id();
                current_configured_rows_per_page = amount_3;
                if (active_theme_id != 51) {
                    active_theme_id_2 = get_active_theme_id();
                    current_configured_rows_per_page = amount_3;
                    if (active_theme_id_2 != 53)
                        layout_int_3038e0 = 266664;
                }
            }
        }
        value_1 = layout_int_3038d8;
        if (!layout_int_3038d8) {
            if (is_menu_open) {
                current_configured_rows_per_page = 15.0;
                if (configured_rows_per_page > 0 && configured_rows_per_page <= 60)
                    current_configured_rows_per_page = (double)configured_rows_per_page;
            } else {
                current_configured_rows_per_page = 0.0;
            }
        }
        if (is_shared_flag_set_in_2) {
            current_configured_rows_per_page_2 =
                (double)(3 * (is_menu_open != 0) - 2) * ((double)(uint32)frame_time_microseconds / 16666.5) +
                current_configured_rows_per_page;
            goto LABEL_24;
        }
        if (is_menu_open) {
            current_configured_rows_per_page_2 = 15.0;
            if (configured_rows_per_page > 0 && configured_rows_per_page <= 60) {
                current_configured_rows_per_page_2 = (double)configured_rows_per_page;
            LABEL_24:
                current_configured_rows_per_page_3 = 0.0;
                if (current_configured_rows_per_page_2 < 0.0) {
                LABEL_44:
                    layout_long_3038e8 = *(uint64 *)&current_configured_rows_per_page_3;
                    is_menu_hidden_by_layout = is_menu_open == 0 && current_configured_rows_per_page_3 > 0.0;
                    if (layout_save_due_at && menu_frame_counter - layout_save_due_at >= 0) {
                        save_layout_file();
                        current_configured_rows_per_page_3 = *(double *)&layout_long_3038e8;
                        value_1 = layout_int_3038d8;
                    }
                    current_configured_rows_per_page_6 = current_configured_rows_per_page_3;
                    layout_int_3038dc = is_menu_open;
                    result = hash_appearance_state();
                    value_2 = layout_int_3038e0;
                    if ((uint32)result != value_1 || layout_int_3038e0 || current_configured_rows_per_page_6 != amount_3) {
                        if (value_1 && (uint32)result != value_1)
                            layout_save_due_at = (menu_frame_counter + 45) | 1;
                        clamp_layout_settings();
                        value_3 = layout_int_2cb9f8;
                        if (value_3 != (uint32)is_new_menu_style_active()) {
                            layout_int_2cb9f8 = is_new_menu_style_active();
                            request_menu_refresh(0x1Fu);
                        }
                        value_4 = 0;
                        if (value_2 > frame_time_microseconds)
                            value_4 = value_2 - frame_time_microseconds;
                        layout_int_3038e0 = value_4;
                        if (value_2) {
                            amount_1 = (double)value_4 / 266664.0 * ((double)value_4 / 266664.0 * ((double)value_4 / 266664.0)) *
                                       (double)(2 * ((*(uint64 *)0x9200000870) != 2) - 1) * 2.4 * (double)(*(uint64 *)0x9200000864);
                            amount_2 = 0.0;
                        } else {
                            current_configured_rows_per_page_5 = 15.0;
                            if (configured_rows_per_page > 0 && configured_rows_per_page <= 60)
                                current_configured_rows_per_page_5 = (double)configured_rows_per_page;
                            amount_2 = (1.0 - current_configured_rows_per_page_6 / current_configured_rows_per_page_5) *
                                       ((1.0 - current_configured_rows_per_page_6 / current_configured_rows_per_page_5) *
                                        (1.0 - current_configured_rows_per_page_6 / current_configured_rows_per_page_5));
                            amount_1 = 0.0;
                        }
                        compute_menu_layout(amount_1, amount_2);
                        layout_int_3038d8 = hash_appearance_state();
                        page_row_count = get_page_row_count(menu_page_number);
                        current_visible_rows_per_page = visible_rows_per_page;
                        if (page_row_count < visible_rows_per_page)
                            current_visible_rows_per_page = page_row_count;
                        value_5 = page_row_count - current_visible_rows_per_page;
                        if (menu_scroll_top_index > value_5)
                            menu_scroll_top_index = value_5;
                        result = set_page_selection_keep_scroll((uint32)menu_page_number, (uint32)selected_menu_row);
                        ++game_native_call_count;
                    }
                    return result;
                }
            LABEL_37:
                current_configured_rows_per_page_4 = 15.0;
                current_configured_rows_per_page_3 = current_configured_rows_per_page_2;
                if (configured_rows_per_page > 0 && configured_rows_per_page <= 60)
                    current_configured_rows_per_page_4 = (double)configured_rows_per_page;
                if (current_configured_rows_per_page_2 > current_configured_rows_per_page_4) {
                    current_configured_rows_per_page_3 = 15.0;
                    if (configured_rows_per_page > 0 && configured_rows_per_page <= 60)
                        current_configured_rows_per_page_3 = (double)configured_rows_per_page;
                }
                goto LABEL_44;
            }
        } else {
            current_configured_rows_per_page_2 = 0.0;
        }
        layout_long_3038e8 = *(uint64 *)&current_configured_rows_per_page_2;
        goto LABEL_37;
    }
    return result;
}

// Forces each layout setting into its allowed range.
int *clamp_layout_settings(void) {
    uint64 value_1;
    int64 value_2;
    int value_3, value_4;
    int *result;
    int *pointer_1;

    result = (int *)&layout_data_22909c;
    value_1 = 0;
    value_2 = 2099329;
    while (value_1 != 22) {
        if (!_bittest64(&value_2, value_1)) {
            if (((1LL << value_1) & 0x67E) != 0)
                value_3 = *(result - 1);
            else
                value_3 = 0;
            value_4 = 1;
            if ((uint32)(value_1 - 12) >= 9)
                value_4 = *result;
            pointer_1 = *(int **)(result - 3);
            if (*pointer_1 < value_4)
                value_4 = *pointer_1;
            if (*pointer_1 < value_3)
                value_4 = value_3;
            *pointer_1 = value_4;
        }
        ++value_1;
        result += 12;
    }
    return result;
}

// Computes sizes and positions of the menu from theme and settings and says if they changed.
int64 compute_menu_layout(double amount_1, double amount_2) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int64 value_1, value_3, value_4, value_22, value_24;
    int selected_theme_id, value_2, selected_theme_id_2, is_video_theme_index_2, value_5, value_6, active_theme_id, value_7,
        active_theme_id_2, active_theme_id_3, active_theme_id_4, active_theme_id_5, active_theme_id_6, value_8;
    int active_theme_id_7, active_theme_id_8, active_theme_id_9, active_theme_id_10, value_11, value_13, value_14, value_15,
        selected_theme_id_6, value_19, value_20, value_23, value_25, value_26;
    int value_27, value_28, value_29, value_30, value_31, value_32, value_33, value_34, value_35, value_37, value_38, value_39;
    int active_theme_id_11, value_40, value_41, value_42;
    uint64 effective_theme_index, value_9, value_36;
    uint32 is_new_menu_style_active_2, is_new_menu_style_active_3, selected_theme_id_3, value_21, is_new_menu_style_active_4;
    Vec128 vector_1, vector_3, vector_5, vector_7, vector_8, vector_9, vector_13, vector_14, vector_16, vector_17, vector_18, vector_19,
        vector_20, vector_21;
    Vec128 vector_23, vector_29, vector_30, vector_35, vector_36, vector_37, vector_38, vector_40, vector_55, vector_56, vector_57,
        vector_63, vector_64, vector_66;
    Vec128 vector_69, vector_70, vector_72, vector_79, vector_82, vector_83, vector_90, vector_93, vector_95, vector_96, vector_97;
    Vec128 vector_2, vector_4, vector_6, vector_10, vector_11, vector_12, vector_15, vector_22, vector_24, vector_25, vector_26, vector_27,
        vector_28, vector_31;
    Vec128 vector_32, vector_33, vector_34, vector_39, vector_41, vector_42, vector_43, vector_44, vector_45, vector_47, vector_48,
        vector_49, vector_50, vector_51;
    Vec128 vector_52, vector_53, vector_54, vector_58, vector_59, vector_60, vector_61, vector_62, vector_65, vector_67, vector_68,
        vector_71, vector_73, vector_74;
    Vec128 vector_75, vector_76, vector_77, vector_78, vector_80, vector_81, vector_84, vector_85, vector_86, vector_87, vector_88,
        vector_89, vector_91, vector_92;
    Vec128 vector_94, vector_98;
    double amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14,
        amount_15, min;
    double amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, amount_24, amount_25, amount_26,
        amount_27, amount_28, amount_29;
    double amount_30, amount_31, amount_32, amount_33, amount_34, amount_35, amount_36, amount_37, amount_38, amount_39;
    char value_10;
    int value_12, active_theme_id_12;
    bool value_16, value_17, value_18;
    int32 selected_theme_id_4;
    Vec128 vector_46, selected_theme_id_5;
    int64 result;
    int32 buffer_1[16];
    uint32 buffer_2[10];
    uint8 *pointer_1;

    value_1 = 0;
    vector_85.m128d_f64[0] = amount_2;
    amount_39 = amount_1;
    while (value_1 != 18) {
        *(&value_25 + value_1) = *(uint32 *)(4 * value_1 + 0x9200000864LL);
        ++value_1;
    }
    selected_theme_id = get_selected_theme_id();
    effective_theme_index = (int)get_effective_theme_index(selected_theme_id);
    *(uint64 *)&vector_94.m128d_f64[0] = (uint32)get_theme_settings_block()[9];
    LOW8(vector_87.m128d_f64[0]) = LOW32(vector_94.m128d_f64[0]) < 0x38;
    is_new_menu_style_active_2 = is_new_menu_style_active();
    value_2 = value_31;
    pointer_1 = &data_2bee30[16 * effective_theme_index];
    *((uint64 *)&wide_2 + 1) = *((uint64 *)&wide_1 + 1);
    *(double *)&wide_2 = (double)value_25 / 100.0;
    value_38 = value_25;
    value_39 = value_26;
    vector_1.m128_u64[1] = *((uint64 *)&wide_1 + 1);
    value_42 = value_33;
    *(double *)vector_1.m128_u64 = *(double *)&wide_2 * (double)value_26 + 0.5;
    vector_2 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_1));
    vector_1.m128_u64[1] = *((uint64 *)&wide_1 + 1);
    *(double *)vector_1.m128_u64 = (double)value_31 * *(double *)&wide_2 + 0.5;
    amount_37 = (double)value_31;
    vector_91 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_1));
    if (value_33) {
        vector_3.m128_u64[1] = *((uint64 *)&wide_1 + 1);
        *(double *)vector_3.m128_u64 = *(double *)&wide_2 * (double)data_2bee30[16 * effective_theme_index + 3] + 0.5;
        vector_4 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_3));
    } else {
        vector_4 = (Vec128)0LL;
    }
    wide_10 = wide_2;
    vector_86 = vector_2;
    if (!is_menu_in_alternate_style) {
        vector_98 = vector_4;
        selected_theme_id_2 = get_selected_theme_id();
        is_video_theme_index_2 = is_video_theme_index(selected_theme_id_2);
        vector_4 = vector_98;
        if (is_video_theme_index_2)
            vector_4 = (Vec128)0LL;
        vector_5.m128_u64[1] = *(uint64 *)&vector_86.m128d_f64[1];
        if (value_42) {
            *(uint64 *)&wide_2 = wide_10;
            if (is_video_theme_index_2) {
                *(double *)vector_5.m128_u64 = vector_86.m128d_f64[0] * 150.0 / 1610.0 + 0.5;
                vector_4 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_5));
            }
        } else {
            *(uint64 *)&wide_2 = wide_10;
        }
    }
    value_40 = value_2;
    vector_6 = vector_91;
    value_3 = 0x107FFFDB7FBD985LL;
    value_4 = 1LL << effective_theme_index;
    if (!_bittest64(&value_3, effective_theme_index)) {
        vector_7.m128_u64[1] = *((uint64 *)&wide_1 + 1);
        *(double *)vector_7.m128_u64 = *(double *)&wide_2 * (double)pointer_1[4] + 0.5;
        vector_6 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_7));
    }
    value_5 = *pointer_1;
    value_6 = *((uint16 *)pointer_1 + 3);
    vector_88 = vector_6;
    vector_98 = vector_4;
    if ((value_4 & 0x3F5FFFFFFFF7DFF5LL) != 0) {
        if (is_new_menu_style_active_2)
            active_theme_id_12 = get_active_theme_id() == 17;
        else
            active_theme_id_12 = 0;
    } else {
        active_theme_id_12 = 1;
    }
    vector_8.m128_u64[1] = *((uint64 *)&wide_1 + 1);
    *(double *)vector_8.m128_u64 = (double)value_6;
    vector_90 = vector_8;
    active_theme_id = get_active_theme_id();
    value_7 = value_40;
    if (value_40 < 54)
        amount_3 = amount_37 / 54.0;
    else
        amount_3 = 1.0;
    vector_9.m128_u64[1] = vector_90.m128_u64[1];
    if (active_theme_id != 6)
        amount_3 = 1.0;
    amount_38 = amount_3 * (double)value_5;
    *(double *)vector_9.m128_u64 = *(double *)&wide_10 * *(double *)vector_90.m128_u64 + 0.5;
    vector_90 = v_cvttpd2dq(vector_9);
    if ((uint32)get_active_theme_id() == 11 && amount_38 > amount_37 * 0.72)
        amount_38 = amount_37 * 0.72;
    vector_84 = v_cvtdq2pd((Vec128)vector_90.m128_u64[0]);
    active_theme_id_11 = get_active_theme_id();
    if (!(is_new_menu_style_active_2 | (uint32)get_active_theme_id() ^ 0x39)) {
        vector_10 = vector_91;
        if (menu_page_number)
            vector_10 = vector_88;
        vector_88 = vector_10;
    }
    active_theme_id_2 = get_active_theme_id();
    is_new_menu_style_active_4 = is_new_menu_style_active_2;
    if (active_theme_id_2 == 48) {
        vector_11.m128d_f64[1] = vector_88.m128d_f64[1];
        vector_11.m128d_f64[0] = vector_88.m128d_f64[0] + vector_84.m128d_f64[0];
        vector_88 = vector_11;
    }
    active_theme_id_3 = get_active_theme_id();
    active_theme_id_4 = get_active_theme_id();
    amount_4 = *(double *)&wide_10 * 75.59999999999999;
    *(double *)vector_95.m128_u64 = *(double *)&wide_10 * 75.59999999999999;
    if (value_7 != 76)
        amount_4 = vector_91.m128d_f64[0];
    *(double *)vector_90.m128_u64 = amount_4;
    active_theme_id_5 = get_active_theme_id();
    amount_5 = *(double *)vector_90.m128_u64;
    active_theme_id_6 = active_theme_id_5;
    amount_6 = *(double *)vector_90.m128_u64;
    amount_7 = vector_98.m128d_f64[0];
    LOW8(vector_89.m128d_f64[0]) = active_theme_id_3 != 52;
    if (active_theme_id_3 != 52) {
        amount_6 = vector_91.m128d_f64[0];
        amount_7 = *(double *)vector_95.m128_u64;
    }
    value_8 = active_theme_id_5 ^ 0x33;
    if (active_theme_id_4 != 33) {
        amount_5 = amount_6;
        amount_7 = vector_98.m128d_f64[0];
    }
    if (!(value_7 ^ 0x48 | value_8))
        amount_5 = *(double *)&wide_10 * 72.08333333333334;
    *(double *)vector_90.m128_u64 = amount_5;
    if (!value_42)
        amount_7 = vector_98.m128d_f64[0];
    vector_12.m128d_f64[1] = *((double *)&wide_1 + 1);
    vector_12.m128d_f64[0] = (double)value_41;
    vector_91.m128d_f64[0] = amount_7;
    vector_98 = vector_12;
    active_theme_id_7 = get_active_theme_id();
    if (!(active_theme_id_7 ^ 0x36 | value_7 ^ 0x3E))
        *(double *)vector_90.m128_u64 = *(double *)&wide_10 * 62.77;
    vector_13.m128_u64[1] = *(uint64 *)&vector_98.m128d_f64[1];
    amount_8 = vector_91.m128d_f64[0];
    if (is_new_menu_style_active_4) {
        if (vector_91.m128d_f64[0] > 0.0) {
            vector_14 = (Vec128)0x4049000000000000uLL;
            *(double *)vector_14.m128_u64 = *(double *)&wide_10 * 50.0 + 0.5;
            amount_9 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_14)).m128d_f64[0];
            if (amount_9 > vector_91.m128d_f64[0])
                amount_8 = amount_9;
        }
    }
    *(double *)vector_13.m128_u64 = *(double *)&wide_10 * vector_98.m128d_f64[0] + 0.5;
    vector_15 = (Vec128)v_cvttpd2dq(vector_13);
    vector_91.m128d_f64[0] = amount_8;
    if (active_theme_id_3 == 52) {
        vector_16 = (Vec128)0x404C800000000000uLL;
    } else {
        vector_98 = vector_15;
        active_theme_id_8 = get_active_theme_id();
        vector_15 = vector_98;
        vector_16 = (Vec128) * ((uint64 *)&layout_data_241720 + (active_theme_id_8 == 50));
    }
    vector_98 = v_cvtdq2pd(vector_15);
    if (active_theme_id_3 == 52) {
        vector_17 = (Vec128)0x4039000000000000uLL;
    } else {
        vector_95 = vector_16;
        active_theme_id_9 = get_active_theme_id();
        vector_16 = vector_95;
        vector_17 = (Vec128) * ((uint64 *)&layout_data_241450 + (active_theme_id_9 == 50));
    }
    value_9 = 0x90000200000000uLL >> LOW_INT8(vector_94.m128d_f64[0]);
    if (active_theme_id_3 == 52) {
        vector_18 = (Vec128)0x4030000000000000uLL;
    } else {
        vector_18.m128_u64[1] = *((uint64 *)&wide_1 + 1);
        *(double *)vector_18.m128_u64 = (double)pointer_1[2];
    }
    *(double *)vector_16.m128_u64 = *(double *)&wide_10 * *(double *)vector_16.m128_u64 + 0.5;
    vector_96 = vector_18;
    if (active_theme_id_6 == 51) {
        vector_19 = (Vec128) * ((uint64 *)&layout_data_241850 + (value_42 == 0));
    } else {
        if (active_theme_id_7 != 54) {
            vector_19.m128_u64[0] = 0;
            goto LABEL_66;
        }
        vector_19 = (Vec128)0x4061A00000000000uLL;
    }
    *(double *)vector_19.m128_u64 = *(double *)&wide_10 * *(double *)vector_19.m128_u64 + 0.5;
    vector_19.m128_u64[0] = *(uint128 *)&PUT_DOWN(v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_19)));
LABEL_66:
    *(double *)vector_17.m128_u64 = *(double *)&wide_10 * *(double *)vector_17.m128_u64 + 0.5;
    *(double *)vector_97.m128_u64 =
        vector_88.m128d_f64[0] + vector_98.m128d_f64[0] + vector_91.m128d_f64[0] + vector_84.m128d_f64[0] + *(double *)vector_19.m128_u64;
    vector_95 = v_cvttpd2dq(vector_16);
    vector_93 = vector_17;
    if (is_theme_57_or_61(LOW_INT32(vector_94.m128d_f64[0]))) {
        vector_20 = (Vec128)0x4058000000000000uLL;
        amount_11 = *(double *)&wide_10;
        amount_10 = *(double *)vector_97.m128_u64;
        *(double *)vector_20.m128_u64 = *(double *)&wide_10 * 96.0 + 0.5;
        amount_12 = *(double *)vector_97.m128_u64 + v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_20)).m128d_f64[0];
    } else {
        amount_10 = *(double *)vector_97.m128_u64;
        amount_11 = *(double *)&wide_10;
        amount_12 = *(double *)vector_97.m128_u64;
    }
    vector_21.m128_u64[1] = vector_96.m128_u64[1];
    value_10 = value_9 & LOW8(vector_87.m128d_f64[0]);
    vector_95 = (Vec128)v_cvtdq2pd((Vec128)vector_95.m128_u64[0]);
    vector_22 = (Vec128)v_cvttpd2dq(vector_93);
    if (!value_42)
        amount_12 = amount_10;
    *(double *)vector_93.m128_u64 = amount_12;
    vector_23 = (Vec128)0x4080400000000000uLL;
    vector_87 = v_cvtdq2pd(vector_22);
    *(double *)vector_21.m128_u64 = amount_11 * *(double *)vector_96.m128_u64 + 0.5;
    vector_97 = v_cvttpd2dq(vector_21);
    *(double *)vector_23.m128_u64 = amount_11 * 520.0 + 0.5;
    vector_96 = vector_23;
    active_theme_id_10 = get_active_theme_id();
    if (value_10)
        vector_24 = (Vec128)0x404E000000000000uLL;
    else
        vector_24 = (Vec128)0x4068000000000000uLL;
    vector_25 = (Vec128)v_cvttpd2dq(vector_96);
    vector_26 = (Vec128)0x404B000000000000uLL;
    amount_13 = vector_86.m128d_f64[0];
    *(uint64 *)&amount_14 = *(uint128 *)&PUT_DOWN(v_cvtdq2pd((Vec128)vector_97.m128_u64[0]));
    vector_27 = (Vec128)0x404B000000000000uLL;
    if (!value_10)
        vector_27 = (Vec128)0x405B000000000000uLL;
    vector_28 = v_cvtdq2pd(vector_25);
    amount_15 = vector_87.m128d_f64[0] + *(double *)vector_95.m128_u64 + amount_14;
    if (LOW32(vector_94.m128d_f64[0]) != 53)
        vector_26 = vector_27;
    *((uint64 *)&wide_3 + 1) = *(uint64 *)&vector_87.m128d_f64[1];
    *(double *)&wide_3 = amount_15 + vector_28.m128d_f64[0];
    amount_33 = vector_87.m128d_f64[0] + *(double *)vector_95.m128_u64;
    vector_94 = vector_28;
    vector_96.m128_u64[0] = *(uint64 *)&vector_24.m128d_f64[0];
    if (active_theme_id_7 == 54 && value_32) {
        vector_92.m128d_f64[0] = vector_26.m128d_f64[0];
        *(double *)vector_97.m128_u64 = amount_15 + vector_28.m128d_f64[0];
        min = ((double (*)())min_of_two_ratios)(vector_86.m128d_f64[0], vector_98.m128d_f64[0], amount_14, vector_27.m128d_f64[0]);
        vector_29 = (Vec128)0x405C000000000000uLL;
        vector_30 = (Vec128)0x406E000000000000uLL;
        vector_24 = (Vec128)vector_96.m128_u64[0];
        amount_16 = *(double *)&wide_10;
        value_11 = value_28;
        amount_17 = 0.0;
        *(double *)vector_29.m128_u64 = min * 112.0 + 1.0;
        *(double *)vector_30.m128_u64 = min * 240.0 - vector_98.m128d_f64[0] + 9.0;
        vector_31 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_29));
        vector_32.m128d_f64[1] = vector_31.m128d_f64[1];
        vector_32.m128d_f64[0] = vector_31.m128d_f64[0] + 16.0;
        vector_33 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_30));
        vector_34 = v_cmpltsd((Vec128)vector_96.m128_u64[0], vector_32);
        *(uint64 *)&wide_5 = *(uint64 *)&vector_34.m128d_f64[0] & AS_UINT64(vector_31.m128d_f64[0] + 16.0 - *(double *)vector_96.m128_u64);
        *((uint64 *)&wide_5 + 1) = *(uint64 *)&vector_34.m128d_f64[1] & *(uint64 *)&vector_31.m128d_f64[1];
        wide_4 = wide_5;
        if (value_28 == 2) {
            vector_35 = (Vec128)0x4028000000000000uLL;
            *(double *)vector_35.m128_u64 = *(double *)&wide_10 * 12.0 + 0.5;
            *(double *)vector_35.m128_u64 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_35)).m128d_f64[0];
            vector_35.m128_u64[1] = *((uint64 *)&wide_1 + 1);
            amount_18 = *(double *)vector_35.m128_u64 + vector_31.m128d_f64[0] - vector_87.m128d_f64[0];
            *(double *)vector_35.m128_u64 = *(double *)&wide_10 * (double)pointer_1[2] + 0.5;
            amount_17 = amount_18 - *(double *)vector_95.m128_u64 - v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_35)).m128d_f64[0];
        }
        wide_3 = vector_97.m128_u64[0];
        vector_26.m128d_f64[0] = vector_92.m128d_f64[0];
        amount_34 = max_double(amount_17, 0.0);
        *(double *)&wide_3 = *(double *)vector_97.m128_u64 + amount_34;
        amount_13 = vector_86.m128d_f64[0];
        vector_33.m128d_f64[0] = max_double(vector_33.m128d_f64[0], vector_92.m128d_f64[0]);
    } else {
        amount_16 = *(double *)&wide_10;
        value_11 = value_28;
        wide_4 = 0u;
        amount_34 = 0.0;
        vector_33 = vector_26;
    }
    vector_36 = (Vec128)0x3FE0000000000000uLL;
    LOW32(amount_36) = active_theme_id_3;
    vector_37 = (Vec128) * ((uint64 *)&layout_data_241730 + (active_theme_id_3 == 52));
    *(double *)vector_37.m128_u64 = *(double *)vector_37.m128_u64 * amount_16 + 0.5;
    *(double *)vector_36.m128_u64 = amount_16 * 65.0 + 0.5;
    value_12 = (value_35 | active_theme_id_10 ^ 0x35 | value_27 ^ 0x13) == 0 && menu_bitmap_object != 0;
    value_13 = value_12 + value_27;
    vector_81 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_36));
    amount_19 =
        min_double(2160.0 - vector_26.m128d_f64[0] -
                       (*(double *)vector_90.m128_u64 + v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_37)).m128d_f64[0] + vector_81.m128d_f64[0]),
                   max_double(vector_33.m128d_f64[0], (double)value_30 + 367.0));
    if (value_12 + value_27 >=
        (int)((2160.0 - vector_26.m128d_f64[0] - amount_19 - *(double *)vector_93.m128_u64) / *(double *)vector_90.m128_u64))
        value_13 = (int)((2160.0 - vector_26.m128d_f64[0] - amount_19 - *(double *)vector_93.m128_u64) / *(double *)vector_90.m128_u64);
    value_14 = value_12 + 19;
    value_15 = 1;
    if (value_13 >= 2)
        value_15 = value_13;
    if (value_13 > value_14)
        value_15 = value_14;
    vector_38.m128_u64[1] = *(uint64 *)&vector_33.m128d_f64[1];
    vector_38.m128_u64[0] = max_double(
        vector_33.m128d_f64[0],
        min_double(2160.0 - vector_26.m128d_f64[0] - (*(double *)vector_90.m128_u64 * (double)value_15 + *(double *)vector_93.m128_u64),
                   amount_19));
    if (active_theme_id_7 == 54)
        vector_38 = (Vec128)v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_38));
    is_new_menu_style_active_3 = is_new_menu_style_active_4;
    amount_20 = 0.0;
    amount_21 = 0.0;
    if (!LOW8(vector_89.m128d_f64[0]))
        amount_21 = amount_33;
    amount_22 = 0.0;
    if (value_11 != 2)
        amount_22 = amount_21;
    *(double *)&wide_3 = *(double *)&wide_3 - amount_22;
    if (value_11 == 2) {
        vector_39 = (Vec128)0x406CE00000000000uLL;
    } else {
        if (value_11 == 1) {
            vector_40 = (Vec128)0x40AE000000000000uLL;
            *(double *)vector_40.m128_u64 = (3840.0 - amount_13) * 0.5;
            vector_39 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_40));
        } else {
            vector_39 = (Vec128)0x40AC320000000000uLL;
            vector_39.m128d_f64[0] = 3609.0 - amount_13;
        }
        amount_20 = *(double *)&wide_3;
    }
    vector_41.m128d_f64[1] = vector_39.m128d_f64[1];
    vector_41.m128d_f64[0] = vector_39.m128d_f64[0] + (double)value_29;
    amount_23 = vector_41.m128d_f64[0] + amount_13;
    *((uint64 *)&wide_6 + 1) = *((uint64 *)&wide_4 + 1);
    *(double *)&wide_6 = *(double *)&wide_4 + amount_22;
    wide_7 = wide_3;
    if (value_11 != 2)
        wide_7 = wide_6;
    value_36 = wide_6;
    vector_42.m128d_f64[1] = vector_39.m128d_f64[1];
    vector_42.m128d_f64[0] = vector_41.m128d_f64[0] - amount_20;
    vector_43.m128d_f64[1] = *((double *)&wide_7 + 1);
    vector_43.m128d_f64[0] = *(double *)&wide_7 + amount_23;
    amount_35 = *(double *)&wide_7;
    amount_24 = *(double *)&wide_7 + amount_23 - (3840.0 - vector_24.m128d_f64[0]);
    value_16 = vector_43.m128d_f64[0] <= 3840.0 - vector_24.m128d_f64[0];
    *(uint64 *)&vector_43.m128d_f64[0] = *(uint128 *)&PUT_DOWN(v_cmpltsd((Vec128)AS_UINT64(3840.0 - vector_24.m128d_f64[0]), vector_43));
    *(double *)vector_93.m128_u64 = 3840.0 - vector_24.m128d_f64[0];
    vector_44.m128d_f64[1] = vector_39.m128d_f64[1];
    vector_44.m128d_f64[0] = vector_41.m128d_f64[0] - AS_DOUBLE(*(uint64 *)&vector_43.m128d_f64[0] & *(uint64 *)&amount_24);
    if (!value_16)
        vector_42.m128d_f64[0] = vector_42.m128d_f64[0] - amount_24;
    vector_41.m128d_f64[0] = vector_44.m128d_f64[0] + vector_24.m128d_f64[0] - vector_42.m128d_f64[0];
    vector_45 = v_blendvpd(vector_44, vector_41, v_cmpltsd(vector_42, vector_24));
    if (!is_menu_in_alternate_style) {
        (*(uint64 *)0x9200000874) = (int)(vector_45.m128d_f64[0] - vector_39.m128d_f64[0]);
        (*(uint64 *)0x9200000878) = (int)(*(double *)vector_38.m128_u64 + -367.0);
    }
    vector_97.m128_u64[0] = wide_3;
    vector_89 = vector_45;
    amount_32 = amount_22;
    vector_83 = vector_38;
    if (is_new_menu_style_active_4) {
        selected_theme_id_3 = get_selected_theme_id();
        selected_theme_id_4 = get_selected_theme_id();
        vector_46.m128i_i32[0] = 55;
        vector_46.m128i_i32[1] = 55;
        vector_46.m128i_i32[2] = 55;
        vector_46.m128i_i32[3] = 55;
        selected_theme_id_5 = (Vec128)selected_theme_id_3;
        *(uint64 *)&vector_47.m128d_f64[0] = wide_10;
        *(uint64 *)&vector_47.m128d_f64[1] = wide_10;
        vector_48.m128d_f64[0] = 0.5;
        vector_48.m128d_f64[1] = 0.5;
        selected_theme_id_5.m128i_i32[1] = selected_theme_id_4;
        vector_49 =
            v_cvtdq2pd((Vec128)v_cvttpd2dq((Vec128)v_fmadd231pd(vector_48,
                                                                v_blendvpd((Vec128)layout_block_241f60, (Vec128)layout_block_2419c0,
                                                                           (Vec128)v_pmovsxdq(v_pcmpeqd(selected_theme_id_5, vector_46))),
                                                                vector_47)));
        vector_50 = v_haddpd(vector_49, vector_49);
    } else {
        vector_50 = (Vec128)0LL;
    }
    vector_92 = vector_50;
    value_17 = 0;
    if ((uint32)get_selected_theme_id() != 55) {
        amount_26 = *(double *)&wide_10;
        amount_25 = vector_86.m128d_f64[0];
        vector_51 = vector_94;
        vector_52 = vector_89;
        vector_53 = (Vec128)vector_96.m128_u64[0];
        wide_8 = vector_97.m128_u64[0];
    LABEL_116:
        vector_54 = vector_92;
        goto LABEL_117;
    }
    amount_25 = vector_86.m128d_f64[0];
    vector_51 = vector_94;
    vector_52 = vector_89;
    vector_53 = (Vec128)vector_96.m128_u64[0];
    wide_8 = vector_97.m128_u64[0];
    if (value_11 == 2) {
        amount_26 = *(double *)&wide_10;
        goto LABEL_116;
    }
    amount_26 = *(double *)&wide_10;
    vector_54 = vector_92;
    if (!is_menu_in_alternate_style)
        value_17 = value_34 == 0;
LABEL_117:
    if (is_new_menu_style_active_3) {
        vector_55 = (Vec128)vector_54;
        if (value_11 != 2) {
            if (value_11 == 1) {
                vector_56.m128_u64[1] = *(uint64 *)&vector_54.m128d_f64[1];
                *(double *)vector_56.m128_u64 = vector_54.m128d_f64[0] * 0.5;
                vector_55 = (Vec128)v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_56));
            } else {
                vector_55 = AS(Vec128, 0u);
            }
        }
        amount_27 = *(double *)&wide_8;
        if (value_17) {
            vector_82 = vector_55;
            selected_theme_id_6 = get_selected_theme_id();
            amount_26 = *(double *)&wide_10;
            vector_51 = vector_94;
            vector_55 = (Vec128) * ((uint64 *)&data_240f30 + (selected_theme_id_6 == 55));
            *(double *)vector_55.m128_u64 = *(double *)&wide_10 * *(double *)vector_55.m128_u64 + 0.5;
            amount_27 = vector_94.m128d_f64[0] + v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_55)).m128d_f64[0];
            *(double *)vector_55.m128_u64 = amount_27;
            if (value_11 != 2)
                vector_55.m128_u64[0] = value_36;
            amount_35 = *(double *)vector_55.m128_u64;
            amount_25 = vector_86.m128d_f64[0];
            vector_52 = vector_89;
            vector_53 = (Vec128)vector_96.m128_u64[0];
            wide_8 = vector_97.m128_u64[0];
            vector_54 = vector_92;
            vector_55.m128_u64[0] = vector_82.m128_u64[0];
        }
        vector_55.m128_u64[1] = *(uint64 *)&vector_52.m128d_f64[1];
        *(double *)vector_55.m128_u64 = vector_52.m128d_f64[0] + *(double *)vector_55.m128_u64;
        vector_57 = vector_55;
        if (value_11 != 2) {
            vector_57.m128_u64[1] = *(uint64 *)&vector_52.m128d_f64[1];
            *(double *)vector_57.m128_u64 = *(double *)vector_55.m128_u64 - amount_27;
        }
        *(uint64 *)&vector_58.m128d_f64[1] = vector_57.m128_u64[1];
        vector_58.m128d_f64[0] = *(double *)vector_57.m128_u64 - vector_54.m128d_f64[0];
        vector_59.m128d_f64[1] = vector_52.m128d_f64[1];
        vector_59.m128d_f64[0] = *(double *)vector_55.m128_u64 + amount_25 + amount_35;
        vector_60.m128d_f64[1] = vector_58.m128d_f64[1];
        if (vector_59.m128d_f64[0] > *(double *)vector_93.m128_u64)
            *(double *)vector_55.m128_u64 = *(double *)vector_55.m128_u64 - (vector_59.m128d_f64[0] - *(double *)vector_93.m128_u64);
        vector_60.m128d_f64[0] = vector_58.m128d_f64[0] - (vector_59.m128d_f64[0] - *(double *)vector_93.m128_u64);
        vector_61 = v_blendvpd(vector_58, vector_60, v_cmpltsd((Vec128)vector_93.m128_u64[0], vector_59));
        vector_62.m128d_f64[1] = vector_52.m128d_f64[1];
        vector_62.m128d_f64[0] = *(double *)vector_55.m128_u64 + vector_53.m128d_f64[0] - vector_61.m128d_f64[0];
        vector_52 = v_blendvpd((Vec128)vector_55, vector_62, v_cmpltsd(vector_61, vector_53));
    }
    vector_63.m128_u64[1] = *((uint64 *)&wide_1 + 1);
    *(double *)vector_63.m128_u64 = amount_26 * (double)pointer_1[2] + 0.5;
    vector_64 = (Vec128)v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_63));
    vector_96 = vector_64;
    if (LOW32(amount_36) == 52) {
        if (value_11 == 2) {
            vector_65 = (Vec128)vector_93.m128_u64[0];
            vector_65.m128d_f64[0] = *(double *)vector_93.m128_u64 -
                                     (vector_52.m128d_f64[0] + amount_25 + vector_87.m128d_f64[0] + *(double *)vector_95.m128_u64);
        } else {
            vector_65.m128d_f64[1] = vector_52.m128d_f64[1];
            vector_65.m128d_f64[0] = vector_52.m128d_f64[0] - vector_54.m128d_f64[0] - vector_53.m128d_f64[0];
        }
        vector_64 = (Vec128)0x405D000000000000uLL;
        *(double *)vector_64.m128_u64 = amount_26 * 116.0 + 0.5;
        *(double *)vector_64.m128_u64 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_64)).m128d_f64[0];
        if (vector_65.m128d_f64[0] - vector_51.m128d_f64[0] <= *(double *)vector_64.m128_u64) {
            vector_64 = (Vec128)0x4030000000000000uLL;
            *(double *)vector_64.m128_u64 = amount_26 * 16.0 + 0.5;
            vector_64.m128_u64[0] =
                max_double(v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_64)).m128d_f64[0], vector_65.m128d_f64[0] - vector_51.m128d_f64[0]);
        }
        vector_66 = (Vec128)0x408A600000000000uLL;
        vector_65.m128d_f64[0] = vector_65.m128d_f64[0] - *(double *)vector_64.m128_u64;
        *(double *)vector_66.m128_u64 = amount_26 * 844.0 + 0.5;
        vector_67.m128d_f64[1] = vector_65.m128d_f64[1];
        vector_67.m128d_f64[0] = max_double(vector_65.m128d_f64[0], vector_51.m128d_f64[0]);
        vector_68 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_66));
        vector_51 = v_blendvpd(vector_67, vector_68, v_cmpltsd(vector_68, vector_65));
        wide_9 = *(uint64 *)&amount_33;
        if (value_11 != 2)
            wide_9 = 0u;
        *((uint64 *)&wide_8 + 1) = *((uint64 *)&wide_9 + 1);
        *(double *)&wide_8 = *(double *)&wide_9 + *(double *)vector_64.m128_u64 + vector_51.m128d_f64[0];
    }
    if (value_11 == 2) {
        *(double *)vector_70.m128_u64 = -(*(double *)&wide_8 + vector_52.m128d_f64[0] + amount_25);
        vector_70.m128_u64[1] = *((uint64 *)&wide_8 + 1) ^ 0x8000000000000000LL;
        vector_69 = vector_70;
    } else {
        vector_69.m128_u64[1] = *(uint64 *)&vector_54.m128d_f64[1];
        *(double *)vector_69.m128_u64 = vector_54.m128d_f64[0] + *(double *)&wide_8 + 3840.0 - vector_52.m128d_f64[0];
    }
    *(double *)vector_69.m128_u64 = *(double *)vector_69.m128_u64 * vector_85.m128d_f64[0] + vector_52.m128d_f64[0] + amount_39;
    *(uint64 *)&vector_71.m128d_f64[1] = vector_69.m128_u64[1];
    *(double *)vector_97.m128_u64 = *(double *)vector_69.m128_u64 + amount_25;
    vector_71.m128d_f64[0] = *(double *)vector_69.m128_u64 + amount_25 + vector_87.m128d_f64[0];
    vector_92 = vector_71;
    value_18 = value_11 == 2;
    if (value_11 != 2) {
        *(uint64 *)&vector_71.m128d_f64[1] = vector_69.m128_u64[1];
        vector_71.m128d_f64[0] =
            *(double *)vector_69.m128_u64 - vector_87.m128d_f64[0] - *(double *)vector_95.m128_u64 - vector_54.m128d_f64[0];
    }
    amount_28 = *(double *)vector_64.m128_u64 + amount_34;
    value_19 = value_40;
    value_20 = value_37;
    vector_89 = vector_52;
    vector_85 = vector_71;
    amount_36 = *(double *)vector_64.m128_u64 + amount_34;
    if (value_18)
        amount_29 = amount_28 + vector_71.m128d_f64[0] + *(double *)vector_95.m128_u64;
    else
        amount_29 = vector_71.m128d_f64[0] - amount_28 - vector_51.m128d_f64[0];
    vector_94 = vector_51;
    vector_93 = vector_69;
    amount_39 = *(double *)vector_69.m128_u64 - vector_54.m128d_f64[0];
    if (value_17) {
        vector_72 = (Vec128) * ((uint64 *)&data_240f30 + ((uint32)get_selected_theme_id() == 55));
        *(double *)vector_72.m128_u64 = *(double *)&wide_10 * *(double *)vector_72.m128_u64 + 0.5;
        amount_29 = amount_39 - v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_72)).m128d_f64[0] - vector_94.m128d_f64[0];
    }
    *(double *)&pointer_1 = amount_29;
    buffer_2[0] = value_38;
    buffer_2[1] = value_39;
    buffer_2[2] = value_41;
    buffer_2[3] = value_19;
    buffer_2[4] = value_20;
    buffer_2[5] = value_42;
    buffer_2[6] = get_selected_theme_id();
    value_21 = -2128831035;
    value_22 = 0;
    buffer_2[7] = is_new_menu_style_active_3;
    while (is_new_menu_style_active_3 + 7LL != value_22) {
        value_23 = buffer_2[value_22++] ^ value_21;
        value_21 = 16777619 * value_23;
    }
    if (!(is_new_menu_style_active_3 | (uint32)get_active_theme_id() ^ 0x39) && !menu_page_number)
        value_21 ^= 0x40000000u;
    amount_30 = *(double *)&pointer_1;
    if (amount_32 > 0.0)
        amount_30 = amount_39 - amount_36 - vector_94.m128d_f64[0];
    *(double *)&pointer_1 = amount_30;
    vector_73.m128d_f64[1] = vector_89.m128d_f64[1];
    vector_73.m128d_f64[0] = vector_89.m128d_f64[0] + amount_30 - *(double *)vector_93.m128_u64;
    if (((uint8) * (uint128 *)&PUT_DOWN(v_cmpltsd((Vec128)vector_83, (Vec128)0x4064000000000000uLL)) &
         (uint8) * (uint128 *)&PUT_DOWN(v_cmpltsd(vector_73, (Vec128)0x40A3B00000000000uLL)) & 1) != 0) {
        vector_74.m128d_f64[0] = 160.0;
        vector_74.m128d_f64[1] = 160.0;
        vector_73.m128d_f64[1] = vector_94.m128d_f64[1];
        vector_73.m128d_f64[0] = vector_94.m128d_f64[0] + vector_73.m128d_f64[0];
        *(uint64 *)&vector_73.m128d_f64[0] =
            *(uint128 *)&PUT_DOWN(v_blendvpd((Vec128)vector_83, vector_74, v_cmpltsd((Vec128)0x4094A00000000000uLL, vector_73)));
    } else {
        *(uint64 *)&vector_73.m128d_f64[0] = vector_83.m128_u64[0];
    }
    if (value_19 < 76)
        amount_31 = amount_37 / 76.0 * amount_38;
    else
        amount_31 = amount_38;
    vector_75 = v_cmpltsd((Vec128)0LL, (Vec128) * (uint64 *)&amount_32);
    if (active_theme_id_11 != 13)
        amount_31 = amount_38;
    vector_76.m128d_f64[0] = 0.5;
    vector_76.m128d_f64[1] = 0.5;
    vector_77 = (Vec128)0x4044000000000000uLL;
    *(uint64 *)&vector_78.m128d_f64[0] = wide_10;
    *(uint64 *)&vector_78.m128d_f64[1] = wide_10;
    value_24 = *(uint128 *)&PUT_DOWN(v_blendvpd(vector_85, vector_92, vector_75));
    vector_79 = (Vec128)v_fmadd213pd((Vec128)layout_block_2422f0, vector_78, vector_76);
    if (value_19 < 56) {
        vector_77.m128d_f64[1] = 0.0;
        vector_77.m128d_f64[0] = amount_37 / 56.0 * 40.0;
    }
    vector_80.m128d_f64[1] = *((double *)&wide_10 + 1);
    vector_80.m128d_f64[0] = (double)value_20;
    ((int64 *)&menu_pixel_scale)[0] = wide_10;
    screen_stage_height = *(uint64 *)&vector_86.m128d_f64[0];
    *(uint64 *)&screen_stage_width = vector_93.m128_u64[0];
    *((uint64 *)&screen_stage_width + 1) = vector_83.m128_u64[0];
    *(double *)&menu_top_position = *(double *)vector_83.m128_u64 + vector_98.m128d_f64[0];
    *(double *)&menu_first_row_position = vector_88.m128d_f64[0] + *(double *)vector_83.m128_u64 + vector_98.m128d_f64[0];
    *(double *)&menu_row_height = vector_98.m128d_f64[0];
    *((uint64 *)&menu_row_height + 1) = vector_90.m128_u64[0];
    menu_stage_scale = *(uint64 *)&vector_91.m128d_f64[0];
    menu_content_width =
        (int128)AS(long, v_cvtdq2pd((Vec128)v_cvttpd2dq((Vec128)v_fmadd213pd(vector_78, v_unpcklpd(vector_80, vector_77), vector_76))));
    list_right_margin = value_24;
    menu_left_edge = (int64)pointer_1;
    result = active_theme_id_12;
    *(double *)&menu_layout_revision_value = (double)value_21 + 1.0;
    menu_side_padding = vector_96.m128_u64[0];
    *(double *)&menu_right_edge = *(double *)vector_97.m128_u64 - *(double *)vector_96.m128_u64;
    menu_panel_width = *(uint64 *)&vector_94.m128d_f64[0];
    panel_side_width = vector_95.m128_u64[0];
    layout_long_2cb6a8 = *(uint64 *)&vector_87.m128d_f64[0];
    menu_bottom_margin = *(uint64 *)&vector_81.m128d_f64[0];
    menu_scale_factors = (int128)AS(long, v_divpd(v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_79)), (Vec128)layout_block_2425b0));
    visible_rows_per_page = value_15;
    menu_border_thickness = *(uint64 *)&amount_31;
    menu_header_height = *(uint64 *)&vector_88.m128d_f64[0];
    menu_row_top_offset = *(uint64 *)&vector_84.m128d_f64[0];
    layout_int_2cb6e8 = active_theme_id_12;
    long_2cb6f0 = *(uint64 *)&vector_89.m128d_f64[0];
    menu_footer_height = *(uint64 *)&vector_73.m128d_f64[0];
    atomic_or(buffer_1, 0);
    return result;
}

// ============================================================================
//  Rows And Panel
// ============================================================================

// Returns width and height of a size preset.
int64 get_panel_preset_size(int arg_1, uint32 *pointer_1, int *pointer_2) {
    int64 result;
    int value_1;

    result = 224;
    value_1 = 224;
    if (arg_1 <= 5) {
        result = (uint32)data_2c0c20[4 * arg_1];
        value_1 = data_2c0c20[4 * arg_1 + 1];
    }
    *pointer_1 = result;
    *pointer_2 = value_1;
    return result;
}

// Returns how many rows of a page fit in the list, capped by the layout limit.
int64 get_visible_row_count(int64 arg_1) {
    int row_count, current_visible_rows_per_page;

    row_count = get_row_count_for_page(arg_1);
    current_visible_rows_per_page = visible_rows_per_page;
    if (visible_rows_per_page >= 20 && ((uint32)arg_1 == 16 || (uint32)arg_1 == 7))
        current_visible_rows_per_page = 19;
    if (row_count < current_visible_rows_per_page)
        return (uint32)row_count;
    return (uint32)current_visible_rows_per_page;
}

// Returns the number of rows shown, rounding up an animated row count.
int64 get_visible_row_height_count(int64 arg_1) {
    int64 result;

    result = get_visible_row_count(arg_1);
    if (*(double *)&menu_visible_height < (double)(int)result)
        return (int)*(double *)&menu_visible_height +
               (uint32)(*(double *)&menu_visible_height >
                        v_roundsd((Vec128)(uint64)menu_visible_height, (Vec128)(uint64)menu_visible_height, 11).m128d_f64[0]);
    return result;
}

// Divides the list height by the number of rows.
double get_row_height(void) {
    double row_top_position;

    row_top_position = get_row_top_position(0) - *(double *)&menu_top_position;
    return row_top_position / (double)(int)get_page_row_count(0);
}

// Returns 0.72 of the row height, at least a scaled 44.
double get_row_text_size(void) {
    double result, row_height;

    row_height = get_row_height() * 0.72;
    result = AS(double, scale_to_screen_pixels(44.0));
    if (result > row_height)
        return get_row_height() * 0.72;
    return result;
}

// Returns a scaled margin width that depends on menu style and page.
double get_side_margin_width() {
    int selected_theme_id, selected_theme_id_2;
    double result, scale_to_screen_pixels_2;

    if ((uint32)is_new_menu_style_active()) {
        selected_theme_id = get_selected_theme_id();
        scale_to_screen_pixels_2 = AS(double, scale_to_screen_pixels(data_242090[selected_theme_id == 55]));
        selected_theme_id_2 = get_selected_theme_id();
        return AS(double, scale_to_screen_pixels(data_240f30[selected_theme_id_2 == 55])) + scale_to_screen_pixels_2;
    } else {
        result = 0.0;
        if (!(uint32)is_special_menu_row_kind(menu_page_number))
            return AS(double, scale_to_screen_pixels(76.0));
    }
    return result;
}

// Returns the lower of a panel position and the screen limit 2106.
double get_bottom_free_position(void) {
    return min_double(*(double *)&menu_panel_width,
                      2106.0 - *(double *)&menu_bottom_margin - (*(double *)&menu_footer_height + *((double *)&menu_row_height + 1)));
}

// Probably: returns a scaled size of 0 to 4 that depends on the theme kind.
double get_style_corner_radius(void) {
    int active_theme_id;

    active_theme_id = get_active_theme_id();
    switch (active_theme_id) {
    case 51:
        return AS(double, scale_to_screen_pixels(1.0));
    case 50:
        return AS(double, scale_to_screen_pixels(3.0));
    case 1:
        return AS(double, scale_to_screen_pixels(4.0));
    case 12:
        return 1.0;
    }
    return 0.0;
}

// Returns the vertical position of a row index or of the animated highlight.
double get_row_top_position(int arg_1) {
    int128 wide_1;
    double current_visible_rows_per_page;
    Vec128 vector_1;

    if (layout_int_2cb6e8) {
        current_visible_rows_per_page = (double)visible_rows_per_page;
    } else {
        vector_1.m128d_f64[1] = *((double *)&wide_1 + 1);
        vector_1.m128d_f64[0] = (double)arg_1;
        *(uint64 *)&current_visible_rows_per_page = *(uint128 *)&PUT_DOWN(v_blendvpd(
            vector_1, (Vec128)(uint64)menu_visible_height, v_cmpltsd((Vec128)(uint64)menu_visible_height, (Vec128)0x4058C00000000000uLL)));
    }
    return current_visible_rows_per_page * *((double *)&menu_row_height + 1) + *(double *)&menu_first_row_position +
           *(double *)&menu_row_top_offset;
}

// Returns how many rows fit for the current style, at least one.
int64 get_drawn_row_count(void) {
    int page_row_count, page_row_count_2, page_row_count_3, active_theme_id;
    double amount_1, scale_to_screen_pixels_2, amount_2, scale_to_screen_pixels_3, scale_to_screen_pixels_4, amount_3, amount_4, amount_5;
    int64 result;

    if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style)
        page_row_count = get_page_row_count(0);
    else
        page_row_count = visible_rows_per_page;
    page_row_count_2 = page_row_count;
    if ((uint32)get_selected_theme_id() == 55) {
        page_row_count_2 = page_row_count;
        if (!is_menu_in_alternate_style) {
            if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style) {
                if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style) {
                    amount_5 = *((double *)&screen_stage_width + 1);
                    if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style)
                        scale_to_screen_pixels_4 = AS(double, scale_to_screen_pixels(137.0));
                    else
                        scale_to_screen_pixels_4 = *(double *)&menu_row_height;
                    amount_2 = scale_to_screen_pixels_4 + amount_5;
                } else {
                    amount_2 = *(double *)&menu_top_position;
                }
                amount_4 = amount_2;
                if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style) {
                    scale_to_screen_pixels_3 = AS(double, scale_to_screen_pixels(61.0));
                } else if ((uint32)get_active_theme_id() == 48) {
                    scale_to_screen_pixels_3 = *((double *)&menu_row_height + 1);
                } else {
                    active_theme_id = get_active_theme_id();
                    scale_to_screen_pixels_3 = *(double *)&menu_header_height;
                    if (active_theme_id == 51)
                        scale_to_screen_pixels_3 = scale_to_screen_pixels_3 - AS(double, scale_to_screen_pixels(2.0));
                }
                amount_1 = scale_to_screen_pixels_3 + amount_4;
            } else {
                amount_1 = *(double *)&menu_first_row_position;
            }
            amount_3 = 2106.0 - amount_1;
            if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style)
                scale_to_screen_pixels_2 = AS(double, scale_to_screen_pixels(109.5));
            else
                scale_to_screen_pixels_2 = *(double *)&menu_stage_scale;
            page_row_count_2 = (int)((amount_3 - scale_to_screen_pixels_2) / *((double *)&menu_row_height + 1));
        }
    }
    if ((uint32)get_selected_theme_id() == 55) {
        page_row_count_3 = 17;
        if (page_row_count_2 < 17)
            page_row_count_3 = page_row_count_2;
        if (!is_menu_in_alternate_style)
            page_row_count_2 = page_row_count_3;
    }
    result = 1;
    if (page_row_count_2 >= 2)
        result = (uint32)page_row_count_2;
    if (page_row_count < page_row_count_2)
        return (uint32)page_row_count;
    return result;
}

// Returns the right limit of the list, narrowed for page kind 19.
int128 get_list_right_edge() {
    int active_theme_id;
    int128 current_list_right_margin;
    double amount_1;

    active_theme_id = get_active_theme_id();
    current_list_right_margin = (uint64)list_right_margin;
    if (active_theme_id == 19 && *(double *)&screen_stage_width > *(double *)&list_right_margin) {
        amount_1 = *(double *)&list_right_margin;
        current_list_right_margin = (uint64)list_right_margin;
        if (!(uint32)is_new_menu_style_active())
            *(double *)&current_list_right_margin = amount_1 - get_side_margin_width();
    }
    return current_list_right_margin;
}

// Returns the highlight position relative to the list top.
double get_highlight_offset_in_list(int64 visible_row_count) {
    double row_top_position;

    row_top_position = get_row_top_position(visible_row_count) - *(double *)&menu_row_top_offset - *(double *)&menu_first_row_position;
    return row_top_position - AS(double, scale_to_screen_pixels(12.0));
}

// Returns a corner radius limited by the box size and scaled 16.
double get_corner_radius(double amount_1, double amount_2) {
    return min_double(0.32 * amount_2, min_double(0.32 * amount_1, AS(double, AS(union Vec128, scale_to_screen_pixels(16.0)))));
}

// Probably: returns 9.7 percent of a length for page kind 51.
double get_header_extra_height(double amount_1) {
    if ((uint32)get_active_theme_id() == 51)
        return amount_1 * 0.097;
    else
        return 0.0;
}

// Computes the horizontal limits for a side panel.
void get_panel_side_bounds(int arg_1, double *pointer_1, double *pointer_2) {
    double amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7;
    int is_new_menu_style_active_2, selected_theme_id, selected_theme_id_2;

    if ((uint32)get_active_theme_id() == 19) {
        amount_6 = *(double *)&screen_stage_width;
        amount_1 = *(double *)&screen_stage_width;
        amount_2 = amount_6 - get_side_margin_width();
    } else {
        is_new_menu_style_active_2 = is_new_menu_style_active();
        amount_1 = *(double *)&screen_stage_width;
        if (is_new_menu_style_active_2) {
            amount_7 = *(double *)&screen_stage_width;
            selected_theme_id = get_selected_theme_id();
            amount_5 = amount_7 - AS(double, scale_to_screen_pixels(data_242090[selected_theme_id == 55]));
            selected_theme_id_2 = get_selected_theme_id();
            amount_1 = amount_7;
            amount_2 = amount_5 - AS(double, scale_to_screen_pixels(data_240f30[selected_theme_id_2 == 55]));
        } else {
            amount_2 = *(double *)&screen_stage_width;
        }
    }
    *pointer_1 = amount_2;
    *pointer_2 = amount_1 + *(double *)&screen_stage_height;
    if ((uint32)get_active_theme_id() == 13) {
        *pointer_1 = *pointer_1 - AS(double, scale_to_screen_pixels(27.0));
        *pointer_2 = AS(double, scale_to_screen_pixels(27.0)) + *pointer_2;
    }
    if (arg_1) {
        amount_3 = *(double *)&list_right_margin;
        if (*pointer_1 > *(double *)&list_right_margin)
            *(uint64 *)pointer_1 = list_right_margin;
        amount_4 = amount_3 + *(double *)&panel_side_width;
        if (amount_4 > *pointer_2)
            *pointer_2 = amount_4;
    }
}

// Positions an object using the stored list top.
int64 place_at_list_top(double amount_1, double picture_slot_buffer, double amount_2, int64 arg_1, int64 picture_slot_buffer_2) {
    return set_object_placement(arg_1, picture_slot_buffer_2, amount_1, *((double *)&screen_stage_width + 1), picture_slot_buffer,
                                amount_2);
}

// Returns a scaled 4 for page kind 52.
int64 get_header_extra_gap(void) {
    int64 result;

    result = get_active_theme_id();
    if ((uint32)result == 52)
        scale_to_screen_pixels(4.0);
    return result;
}

// Probably: clamps and rescales a header span to the menu width.
void center_header_span(double *pointer_1, double *pointer_2, double *pointer_3) {
    double amount_1;

    amount_1 = *(double *)&menu_first_row_position - *((double *)&screen_stage_width + 1);
    *pointer_2 = min_double(*pointer_2, *pointer_1);
    *pointer_3 = *pointer_1 / amount_1 * *pointer_3;
    *pointer_1 = amount_1;
}

// Returns extra space to leave right of a row for icons or previews.
double get_row_value_right_padding(int64 text) {
    int value_1;
    bool value_2;
    double result, amount_1, scale_to_screen_pixels_2;

    value_1 = AT(uint32, text, 36);
    if (value_1) {
        value_2 = (*(uint64 *)0x9200000898) != 0;
        if (value_1 == 14630035) {
            result = 0.0;
            if ((uint32)is_row_with_color_preview((uint32)menu_page_number, text))
                return result;
        }
    } else {
        value_2 = 0;
    }
    if ((uint32)get_active_theme_id() == 52) {
        if (value_2)
            return AS(double, scale_to_screen_pixels(92.0));
        result = 0.0;
        if (*(uint8 *)text == 1)
            return AS(double, scale_to_screen_pixels(92.0));
    } else {
        result = 0.0;
        if (value_2) {
            scale_to_screen_pixels_2 = AS(double, scale_to_screen_pixels(44.0));
            if ((uint32)get_selected_theme_id() == 55)
                amount_1 = layout_data_241250[is_menu_in_alternate_style == 0];
            else
                amount_1 = 14.0;
            return AS(double, scale_to_screen_pixels(amount_1)) + scale_to_screen_pixels_2;
        }
    }
    return result;
}

// ============================================================================
//  Text And Values
// ============================================================================

// Returns menu width over a reference width, at most 1.
vec_f4 get_width_scale() {
    Vec128 vector_1, vector_2;
    double amount_1;

    amount_1 = *(double *)&menu_row_height;
    vector_1 = (Vec128)0x4065400000000000uLL;
    vector_1.m128d_f64[0] = AS(double, scale_to_screen_pixels(170.0));
    vector_2.m128d_f64[0] = 1.0;
    vector_2.m128d_f64[1] = 1.0;
    return AS(vec_f4, v_blendvpd(vector_2, (Vec128)AS_UINT64(amount_1 / vector_1.m128d_f64[0]),
                                 v_cmpltsd((Vec128) * (uint64 *)&amount_1, vector_1)));
}

// Converts a shaped text's width to a given size.
double scale_text_width(int64 arg_1, double amount_1) {
    return amount_1 * (double)AT(int, arg_1, 960) * 0.0009765625;
}

// Returns the width left after a fixed margin that depends on a number.
double get_title_max_width(int arg_1) {
    double amount_1;
    int value_1;

    amount_1 = *(double *)&screen_stage_height;
    value_1 = 144;
    if (arg_1 >= 100)
        value_1 = 260;
    return amount_1 - AS(double, scale_to_screen_pixels((double)value_1));
}

// Reduces a text scale when the text is wider than allowed.
vec_f4 fit_text_scale(int64 text, double amount_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3;

    vector_2.m128d_f64[1] = vector_1.m128d_f64[1];
    vector_2.m128d_f64[0] = scale_text_width(text, vector_1.m128d_f64[0]) * 0.8;
    vector_3 = vector_1;
    vector_1.m128d_f64[0] = vector_1.m128d_f64[0] * sqrt(amount_1 / vector_2.m128d_f64[0]);
    return AS(vec_f4, v_blendvpd(vector_3, vector_1, v_cmpltsd((Vec128) * (uint64 *)&amount_1, vector_2)));
}

// Returns the text size used for the current page kind.
double get_text_line_height(int64 theme_font_index) {
    int active_theme_id;

    active_theme_id = get_active_theme_id();
    switch (active_theme_id) {
    case 18:
        return AS(double, scale_to_screen_pixels(57.0));
    case 54:
        return *(double *)&menu_pixel_scale * 34.1;
    case 53:
        return *(double *)&menu_pixel_scale * 38.4;
    case 51:
        return *(double *)&menu_pixel_scale * 35.67;
    }
    return AS(double, scale_to_screen_pixels(*(double *)&menu_border_thickness)) * data_241fd0[(uint32)theme_font_index == 3];
}

// Returns where a row's value text should end.
double get_value_right_edge(int row_toggle_state) {
    if (row_toggle_state)
        return *(double *)&menu_pixel_scale * -33.6 + *(double *)&menu_pixel_scale * -102.0 + *(double *)&screen_stage_height;
    else
        return *(double *)&menu_pixel_scale * -22.8 + *(double *)&screen_stage_height;
}

// Returns a row control's width according to its option kind.
double get_control_width(char *text) {
    char value_1;
    double amount_1;

    value_1 = *text;
    if ((uint8)(*text - 3) >= 2u) {
        if (value_1 == 2)
            amount_1 = 59.0;
        else
            amount_1 = layout_data_241c10[value_1 == 1];
    } else {
        amount_1 = 57.3;
    }
    return *((double *)&menu_row_height + 1) / 62.77 * amount_1;
}

// Returns the width available for a value after the label.
double get_value_max_width(double amount_1, int64 arg_1) {
    double text_column_right, amount_2;

    text_column_right = (double)(int)get_text_column_right(arg_1);
    amount_2 = *((double *)&menu_row_height + 1) * -0.23 + text_column_right - AS(double, scale_to_screen_pixels(88.0));
    return amount_2 - AS(double, scale_to_screen_pixels(12.0)) - amount_1 + -1.0;
}

// Returns the right edge used for row text at an indent.
int64 get_text_column_right(int arg_1) {
    double amount_1;

    amount_1 =
        *((double *)&menu_row_height + 1) * -0.23 + *(double *)&menu_right_edge - (double)arg_1 * *((double *)&menu_scale_factors + 1);
    return (uint32)(int)(amount_1 - AS(double, scale_to_screen_pixels(12.0)));
}

// ============================================================================
//  Page Kinds
// ============================================================================

// Probably: says whether a page number belongs to a fixed set of special pages.
int64 is_wide_preview_page(int arg_1) {
    int64 result;
    uint64 value_1, value_3;
    int64 value_2, value_4;

    result = 1;
    value_1 = (uint32)(arg_1 - 20);
    if ((uint32)value_1 > 0x39 || (value_2 = 0x300000001B000C1LL, !_bittest64(&value_2, value_1))) {
        value_3 = (uint32)(arg_1 - 214);
        if ((uint32)value_3 > 0x25 || (value_4 = 0x2000020001LL, !_bittest64(&value_4, value_3))) {
            if (arg_1 != 95 && arg_1 != 98)
                return arg_1 == 150;
        }
    }
    return result;
}

// Says whether the alternative menu layout is in use and not disabled.
int64 is_new_menu_style_active(void) {
    if (is_menu_in_alternate_style)
        return 0;
    else
        return does_theme_use_new_style();
}

// Says whether the selected theme preset calls for the alternative layout.
int64 does_theme_use_new_style() {
    int64 value_1;

    if (get_theme_settings_block()[9] == 55) {
        LOW32(value_1) = 1;
    } else {
        LOW32(value_1) = 0;
        if ((*(uint64 *)0x92000008A8) && get_theme_settings_block()[9] != 32)
            return get_theme_settings_block()[9] != 56;
    }
    return (uint32)value_1;
}

// Says whether a page kind lies in the range 57 to 61.
int64 is_grid_page_kind(int active_theme_id) {
    return (uint32)(active_theme_id - 57) < 5;
}

// Says whether a page kind is 14, 15, 34 or 56.
int64 is_picture_grid_kind(uint32 selected_theme_id) {
    int64 value_1;

    if (selected_theme_id <= 0x22 && (value_1 = 0x40000C000LL, _bittest64(&value_1, selected_theme_id)))
        return 1;
    else
        return selected_theme_id == 56;
}

// Says whether a page kind uses the extra drawing layer.
int64 does_page_kind_need_layer(int64 selected_theme_id) {
    int64 value_1, result;
    int is_theme_33_or_2;

    result = is_grid_page_kind(selected_theme_id) ||
             (uint32)selected_theme_id <= 0x38 && (value_1 = 0x108000000082000LL, _bittest64(&value_1, (uint32)selected_theme_id)) ||
             (is_theme_33_or_2 = is_theme_33_or_34(selected_theme_id), (selected_theme_id & 0xFFFFFFFE) == 0x10) || is_theme_33_or_2 ||
             is_card_page_kind(selected_theme_id);
    return result;
}

// Says whether a page kind is 48 or 50.
int64 is_card_page_kind(int active_theme_id) {
    return (active_theme_id & 0xFFFFFFFD) == 48;
}

// Says whether a page kind is 45, 49 or 60.
int64 is_list_without_dividers(uint32 selected_theme_id) {
    int64 value_1;

    if (selected_theme_id <= 0x3C && (value_1 = 0x1000022000000000LL, _bittest64(&value_1, selected_theme_id)))
        return 1;
    else
        return selected_theme_id == 45;
}

// ============================================================================
//  Screen Scaling
// ============================================================================

// Scales a layout value and rounds it to a pixel.
vec_f4 scale_to_screen_pixels(double amount_1) {
    Vec128 current_menu_pixel_scale;

    current_menu_pixel_scale = (Vec128)(uint64)menu_pixel_scale;
    *(double *)current_menu_pixel_scale.m128_u64 = amount_1 * *(double *)&menu_pixel_scale + 0.5;
    return AS(vec_f4, v_cvtdq2pd((Vec128)v_cvttpd2dq(current_menu_pixel_scale)));
}

// Scales a layout value and returns an integer pixel.
int64 scale_to_pixel_int(double amount_1) {
    return (uint32)(int)(amount_1 * *(double *)&menu_pixel_scale + 0.5);
}

// Returns one entry of a layout offset table when the style with id 55 is active.
double get_style_offset(int64 arg_1) {
    double result;

    result = 0.0;
    if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style && (uint32)(arg_1 + 1) <= 0x16)
        return row_style_offsets[(uint32)(arg_1 + 1)];
    return result;
}

// Probably: maps two coordinates through the stored stage origin and scale.
int64 convert_screen_to_stage(double amount_1, double row_alpha, double row_top_position, int64 arg_1, int64 arg_2,
                              int64 shifted_accent_color) {
    return style_flash_text_box(arg_1, arg_2, shifted_accent_color, *(double *)&screen_stage_width, amount_1,
                                *(double *)&screen_stage_height, row_alpha, row_top_position);
}

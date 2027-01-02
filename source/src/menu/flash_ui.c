// ============================================================================
//  Flash Ui
//  Drawing through the game's Flash interface: movie calls, objects, text
//  fields, shapes and the draw cache.
//
//  In this file:
//    Movies And Calls                             17
//    Members And Properties                       26
//    Creating Objects                             12
//    Text Fields                                  19
//    Shapes And Lines                             22
//    Buttons And Glyphs                           2
//    Draw Cache                                   9
// ============================================================================

#include "functions.h"

// ============================================================================
//  Movies And Calls
// ============================================================================

// Probably: reads a value from a looked up interface object, or -1.
int64 get_hud_component_value(void) {
    int64 value_1;
    uint64 *interface_movie;

    interface_movie = find_interface_movie(&flash_ui_data_2f4700, -804434849);
    if (interface_movie)
        value_1 = game_90288E0(interface_movie - 1);
    else
        value_1 = 0;
    if ((uint32)is_valid_pointer(value_1))
        return AT(uint32, value_1, 28);
    else
        return -1;
}

// Finds and caches an interface object by hash.
uint64 *find_interface_movie(uint64 *pointer_1, int arg_1) {
    int value_1;
    int64 value_2, value_4;
    uint32 value_3, value_5, value_6;
    int64 *pointer_2;
    uint64 *pointer_3;
    int64 *pointer_4;
    uint64 *value_7;

    value_7 = (uint64 *)*pointer_1;
    if (!(uint32)is_valid_pointer(*pointer_1) || *value_7 != GAME_A7C1550 || *((uint32 *)value_7 + 298) != arg_1) {
        value_1 = 256;
        *pointer_1 = 0;
        value_2 = (*(uint64 *)GAME_C71F968);
        value_7 = 0;
        pointer_2 = (int64 *)((*(uint64 *)GAME_C71F968) + 24LL);
        if ((*(uint64 *)GAME_C71F960) < 0x100u)
            value_1 = (*(uint64 *)GAME_C71F960);
        value_3 = 0;
        value_6 = value_1;
    LABEL_7:
        if ((uint32)is_valid_pointer(value_2) && value_3 < value_6) {
            value_5 = value_3;
            value_4 = 0;
            pointer_4 = pointer_2;
            while (1) {
                if (value_4 == 16) {
                    value_2 += 400;
                    value_3 = value_5 + 1;
                    pointer_2 = pointer_4 + 50;
                    goto LABEL_7;
                }
                if (AT(char, value_2, value_4) >= 0 && *((uint32 *)pointer_2 - 2) == arg_1) {
                    pointer_3 = (uint64 *)*pointer_2;
                    if ((uint32)is_valid_pointer(*pointer_2)) {
                        if (*pointer_3 == GAME_A7C1550)
                            break;
                    }
                }
                ++value_4;
                pointer_2 += 3;
            }
            value_7 = pointer_3;
            *pointer_1 = pointer_3;
        }
    }
    return value_7;
}

// Sets or releases a flag on the game interface and logs it.
uint32 *hold_hud_flag(uint32 arg_1, int arg_2, int arg_3) {
    int64 value_1, value_3, value_5, value_12, value_13, value_15, value_16, value_19, value_21, value_23, value_24, value_27, value_28,
        value_29;
    int64 value_31, value_32;
    uint32 value_2, value_6, value_17, value_18, value_25, value_30, value_34;
    uint16 value_4;
    char is_valid;
    bool value_7, value_8, value_11, value_26;
    int value_9, value_14, value_20, value_22, value_33;
    uint8 value_10;
    uint32 *result;
    uint128 *pointer_1;

    result = hud_flag_hold_values;
    if (arg_3 || hud_flag_hold_values[arg_1]) {
        hud_flag_hold_values[arg_1] = arg_3;
        value_1 = (*(uint64 *)GAME_D036080);
        result = (uint32 *)is_valid_pointer((*(uint64 *)GAME_D036080));
        if ((uint32)result) {
            value_27 = arg_1;
            value_33 = arg_3;
            value_2 = arg_1 + 1279610673;
            value_28 = value_1 + 64;
            game_401050(value_1 + 64);
            value_3 = AT(uint64, value_1, 8);
            value_4 = AT(uint16, value_1, 16);
            value_5 = AT(uint64, value_1, 48);
            value_31 = value_1;
            value_6 = AT(uint32, value_1, 44);
            value_32 = value_3;
            is_valid = is_valid_pointer(value_3);
            value_34 = value_6;
            value_7 = 0;
            value_8 = value_6 < 0x1001;
            value_9 = 0;
            value_10 = is_valid & ((uint16)(value_4 - 1) < 0x1000u);
            value_11 = 0;
            if ((value_8 & value_10) == 1) {
                if (value_34 && !(uint32)is_valid_pointer(value_5)) {
                    value_11 = 0;
                    value_7 = 0;
                    value_9 = 0;
                } else {
                    value_12 = value_4;
                    value_13 = 0;
                    value_9 = 0;
                    while (12LL * value_34 != value_13) {
                        value_14 = *(uint32 *)(value_5 + ((uint32)value_13 & 0xFFFFFFFC)) == value_2;
                        value_13 += 12;
                        value_9 += value_14;
                    }
                    value_15 = value_3;
                    value_16 = 0;
                    do {
                        value_7 = value_4 != value_16;
                        if (value_4 == value_16)
                            break;
                    } while (*(uint32 *)(value_3 + 8 * value_16++) != arg_2);
                    value_11 = value_9 != 0;
                    if (!value_33 && value_9) {
                        value_17 = value_34;
                        value_18 = value_34;
                    LABEL_16:
                        value_19 = value_17;
                        value_20 = -value_17;
                        value_21 = 12 * value_19 - 12;
                        while (value_21 != -12) {
                            value_22 = value_21;
                            ++value_20;
                            value_21 -= 12;
                            value_23 = value_22 & 0xFFFFFFFC;
                            if (AT(uint32, value_5, value_23) == value_2) {
                                value_24 = *(uint16 *)(value_5 + value_23 + 8);
                                if ((uint16)value_12 > (uint16)value_24)
                                    atomic_decrement((volatile int32 *)(value_15 + 8 * value_24 + 4));
                                value_25 = value_18 + value_20;
                                pointer_1 = (uint128 *)(value_5 + value_23);
                                value_17 = -value_20;
                                --value_18;
                                if (value_25 != 1) {
                                    value_30 = value_18;
                                    value_29 = value_12;
                                    memcpy(pointer_1, (char *)(value_5 + 12 * value_18), 0xCu);
                                    value_18 = value_30;
                                    value_12 = value_29;
                                    value_15 = value_32;
                                }
                                goto LABEL_16;
                            }
                        }
                        AT(uint32, value_31, 44) = value_18;
                        value_11 = 1;
                    }
                }
            }
            value_26 = value_11;
            game_401000(value_28);
            if (value_7 && value_33 && !value_26)
                game_33A89C0(value_31, value_2, arg_2, 0);
            result = held_hud_flags;
            if (value_33 != held_hud_flags[value_27]) {
                held_hud_flags[value_27] = value_33;
                return (uint32 *)write_log_line("hud flag %x %d: held %d flag %d entries %d", arg_2, value_33, value_9, value_7, value_34);
            }
        }
    }
    return result;
}

// Looks up one fixed hash in the UI object table.
int64 find_ui_movie_object(void) {
    return (int64)find_interface_movie(&flash_ui_data_2f97f8, -1427545188);
}

// Copies new bytes and notifies the UI only if they changed.
int64 push_changed_ui_value(int64 arg_1, int64 text, uint32 arg_2) {
    int64 result, value_1, i;
    int value_2;
    uint8 value_3;
    bool value_4;

    result = arg_1;
    value_1 = arg_2;
    value_2 = 1;
    for (i = 0; value_1 != i; ++i) {
        value_3 = AT(uint8, text, i);
        value_4 = AT(uint8, arg_1, i) == value_3;
        AT(uint8, arg_1, i) = value_3;
        if (!value_4)
            value_2 = 0;
    }
    if (!value_2)
        return call_native_with_arguments(NATIVE_EVENTS_UI_NOTIFY_FIELD_CHANGED, 1u, arg_1, 0, 0, 0);
    return result;
}

// Looks up a UI object and checks its type tag.
int64 get_ui_movie(uint32 arg_1) {
    int64 result, value_1;

    value_1 = 0;
    find_interface_movie(&value_1, arg_1);
    result = 0;
    if (value_1) {
        if (AT(uint32, value_1, 1224) == 252480046)
            return value_1;
    }
    return result;
}

// Gets the UI movie and calls a game function on it.
int64 call_ui_movie_method(int64 arg_1) {
    int64 ui_movie;

    ui_movie = get_ui_movie(arg_1);
    if (ui_movie)
        return game_90288E0(ui_movie - 8);
    else
        return 0;
}

// Calls a UI native with two integers.
int64 call_ui_two_int_native(int arg_1, int arg_2) {
    return call_native_with_arguments(NATIVE_REGISTER_OBJECT, 2u, (uint32)arg_1, *(int64 *)&arg_2, 0, 0);
}

// Writes the menu's rows and title into the game's Flash list.
int64 update_flash_menu_rows(int64 arg_1, int arg_2) {
    uint32 current_menu_page_number, value_11, value_24;
    int64 current_selected_menu_row, result, value_2, current_flash_counter_handle, current_selected_menu_row_2, value_5, value_6, value_7,
        value_8, value_16, value_17, value_18, value_19, current_flash_counter_handle_2;
    int64 value_20, value_21, value_22, value_25, text_5, value_26, value_27, current_selected_menu_row_4, value_28, value_29, text_6,
        value_32, value_33, value_34;
    int64 value_35, value_37;
    int page_row_count, page_row_count_3;
    uint8 menu_row;
    int value_1, value_3, value_4, value_9, value_10, value_13, value_14, current_selected_menu_row_3, page_row_count_2, value_23, value_30,
        value_31, value_36;
    int value_38, current_menu_page_number_2;
    bool value_12, value_15, value_39;
    void *pointer_1;
    uint64 *pointer_2;
    uint64 *pointer_3;
    uint8 *text;
    uint8 *text_2;
    uint8 *text_3;
    uint64 *ui_string_value;
    char *page_title;
    uint64 *ui_string_value_2;
    uint8 buffer_1[192];
    uint64 buffer_2[12];
    char buffer_3[8];
    uint8 *text_4;
    int *pointer_4;

    value_36 = arg_2;
    current_menu_page_number = menu_page_number;
    current_selected_menu_row = (uint32)selected_menu_row;
    page_row_count = get_page_row_count(menu_page_number);
    result = 0;
    if ((int)current_selected_menu_row < 0 || (int)current_selected_menu_row >= page_row_count || !flash_row_handles[0])
        return result;
    value_33 = arg_1;
    menu_row = get_menu_row((char **)current_menu_page_number, current_selected_menu_row, buffer_3, buffer_1);
    value_1 = 0;
    if ((menu_row & (pointer_4 != 0)) == 1)
        value_1 = *pointer_4;
    if (value_36 || flash_ui_int_2fe564 != current_menu_page_number || flash_ui_int_2fe570 != page_row_count ||
        (int)current_selected_menu_row < flash_ui_int_2fe568 || (int)current_selected_menu_row >= flash_ui_int_2fe568 + 64)
        goto LABEL_13;
    if (flash_shown_selected_row != (uint32)current_selected_menu_row) {
        current_flash_counter_handle_2 = flash_counter_handle;
        LOW32(text_6) = current_selected_menu_row - flash_ui_int_2fe568;
        flash_row_cycle = (flash_row_cycle + 1) % 3;
        value_20 = 42600LL * flash_row_cycle;
        set_page_counter_text(flash_counter_handle + value_20, current_selected_menu_row, page_row_count);
        value_21 = current_flash_counter_handle_2 + value_20 + 856;
        value_22 = value_33;
        buffer_2[0] = value_21;
        push_changed_ui_value(value_33 + 64, buffer_2, 8u);
        push_changed_ui_value(value_22 + 48, &text_6, 4u);
    LABEL_48:
        flash_shown_selected_row = current_selected_menu_row;
        flash_ui_int_2fe574 = value_1;
        flash_menu_movie_stamp = game_native_call_count;
        return 1;
    }
    if (flash_ui_int_2fe574 == value_1 && flash_menu_movie_stamp == game_native_call_count)
        goto LABEL_48;
LABEL_13:
    page_row_count_3 = page_row_count;
    value_31 = value_1;
    value_2 = current_selected_menu_row & 0x7FFFFFC0;
    value_3 = page_row_count - value_2;
    value_4 = 64;
    if (value_3 < 64)
        value_4 = value_3;
    current_flash_counter_handle = flash_counter_handle;
    current_selected_menu_row_2 = current_selected_menu_row;
    value_5 = 0;
    value_6 = flash_counter_handle + 1128;
    flash_counter_cycle = (flash_counter_cycle + 1) % 3;
    value_7 = 42600LL * flash_counter_cycle;
    pointer_1 = (void *)(flash_counter_handle + value_7 + 24);
    value_28 = flash_counter_handle + value_7;
    memset(pointer_1, 0, 0xA650u);
    value_32 = value_2;
    current_selected_menu_row_4 = current_selected_menu_row_2;
    current_menu_page_number_2 = current_menu_page_number;
    value_27 = value_2 - current_selected_menu_row_2;
    value_26 = value_4 & (uint32) ~(value_4 >> 31);
    *((uint64 *)pointer_1 - 3) = flash_row_handles[0];
    pointer_2 = (uint64 *)(current_flash_counter_handle + value_7 + 32);
    *(pointer_2 - 3) = pointer_2;
    *(pointer_2 - 2) = value_4 | ((uint64)(uint32)(value_4 + 1) << 32);
    *pointer_2 = GAME_EB6C690;
    pointer_2[1] = 0x100000001LL * value_4;
    pointer_2[2] = 0x100000008LL;
    pointer_2[3] = 10;
    pointer_2[4] = long_2fe530;
    value_8 = current_flash_counter_handle + 72;
    value_29 = current_flash_counter_handle + 1152;
    while (value_26 != value_5) {
        value_34 = value_8;
        if (!(uint32)get_menu_row((char **)current_menu_page_number, (int)value_32 + (int)value_5, buffer_3, buffer_1))
            return 0;
        value_35 = value_6;
        value_10 = 0;
        value_39 = value_5 + value_27 == 0;
        switch (buffer_3[0]) {
        case 2:
            value_38 = 0;
            value_23 = 1;
            goto LABEL_24;
        case 3:
            LOW8(value_9) = 1;
            value_38 = value_9;
            value_23 = 2;
            goto LABEL_24;
        case 4:
            value_38 = 0;
            value_23 = 3;
        LABEL_24:
            value_11 = value_23;
            goto LABEL_26;
        }
        value_38 = 0;
        value_11 = 0;
    LABEL_26:
        value_37 = value_5;
        if (pointer_4)
            value_10 = *pointer_4;
        pointer_3 = (uint64 *)(current_flash_counter_handle + value_7 + 1232);
        value_12 = (uint8)(buffer_3[0] - 7) < 0xFEu;
        value_13 = value_32;
        *(pointer_3 - 13) = long_2fe530;
        *(pointer_3 - 12) = value_7 + value_29;
        *(pointer_3 - 11) = flash_ui_data_241d90[value_11];
        *(pointer_3 - 10) = flash_row_handles[value_11 + 2];
        value_14 = value_37;
        *((uint8 *)pointer_3 - 68) = value_12;
        *((uint32 *)pointer_3 - 15) = value_13 + value_14 + 1;
        text = translate_text(text_4);
        *(uint64 *)(current_flash_counter_handle + value_7 + 1184) = make_ui_string_value(pointer_3, text);
        if (value_11 == 3) {
            current_menu_page_number = current_menu_page_number_2;
            text_2 = &data_265828;
            if (value_10 <= value_24) {
                text_2 = &data_265828;
                text_3 = *(uint8 **)(value_25 + 8LL * value_10);
                if (text_3)
                    text_2 = translate_text(text_3);
            }
            *(uint64 *)(current_flash_counter_handle + value_7 + 1192) =
                make_ui_string_value((uint64 *)(current_flash_counter_handle + value_7 + 1504), text_2);
            *(uint32 *)(current_flash_counter_handle + value_7 + 1208) = value_10 + 1;
            *(uint32 *)(current_flash_counter_handle + value_7 + 1212) = value_24 + 1;
            *(uint16 *)(current_flash_counter_handle + value_7 + 1216) = 257;
        } else if (value_11 == 1) {
            current_menu_page_number = current_menu_page_number_2;
            *(uint8 *)(current_flash_counter_handle + value_7 + 1192) = value_10 != 0;
            *(uint16 *)(current_flash_counter_handle + value_7 + 1193) = 257;
        } else {
            format_row_value_text(buffer_3, value_39, buffer_2);
            ui_string_value = make_ui_string_value((uint64 *)(current_flash_counter_handle + value_7 + 1504), buffer_2);
            value_15 = (uint8)value_38 == 0;
            current_menu_page_number = current_menu_page_number_2;
            *(uint64 *)(current_flash_counter_handle + value_7 + 1200) = ui_string_value;
            if (value_15) {
                *(uint16 *)(current_flash_counter_handle + value_7 + 1172) = 257;
            } else {
                *(uint32 *)(current_flash_counter_handle + value_7 + 1212) = value_24;
                *(uint32 *)(current_flash_counter_handle + value_7 + 1216) = value_10;
                *(uint16 *)(current_flash_counter_handle + value_7 + 1220) = 257;
            }
        }
        value_16 = value_35;
        value_17 = value_34;
        value_5 = value_37 + 1;
        AT(uint64, value_34, value_7) = value_7 + value_35;
        value_8 = value_17 + 8;
        value_29 += 648;
        current_flash_counter_handle += 648;
        value_6 = value_16 + 648;
    }
    value_18 = value_28;
    current_selected_menu_row_3 = current_selected_menu_row_4;
    page_row_count_2 = page_row_count_3;
    flash_row_cycle = flash_counter_cycle;
    set_page_counter_text(value_28, current_selected_menu_row_4, page_row_count_3);
    if (current_menu_page_number)
        page_title = get_page_title(current_menu_page_number);
    else
        page_title = "Leonida";
    value_19 = value_33;
    ui_string_value_2 = make_ui_string_value((uint64 *)(value_18 + 584), page_title);
    buffer_2[0] = ui_string_value_2;
    text_6 = value_18;
    text_5 = value_18 + 856;
    value_30 = current_selected_menu_row_3 & 0x3F;
    if (value_36) {
        AT(uint8, value_19, 52) = 1;
        AT(uint8, value_19, 32) = 1;
        AT(uint16, value_19, 8) = 257;
        AT(uint8, value_19, 144) = 0;
        AT(uint8, value_19, 72) = 0;
        AT(uint32, value_19, 120) = 0;
        AT(uint32, value_19, 104) = 0;
        AT(uint32, value_19, 88) = 0;
        AT(uint128, value_19, 152) = 0u;
        AT(uint64, value_19, 16) = ui_string_value_2;
        AT(uint64, value_19, 40) = value_18;
        AT(uint32, value_19, 48) = current_selected_menu_row_3 & 0x3F;
        AT(uint64, value_19, 64) = value_18 + 856;
    } else {
        push_changed_ui_value(value_19 + 16, buffer_2, 8u);
        push_changed_ui_value(value_19 + 40, &text_6, 8u);
        push_changed_ui_value(value_19 + 64, &text_5, 8u);
        push_changed_ui_value(value_19 + 48, &value_30, 4u);
    }
    flash_menu_movie_stamp = game_native_call_count;
    flash_ui_int_2fe564 = current_menu_page_number_2;
    flash_shown_selected_row = current_selected_menu_row_3;
    flash_ui_int_2fe568 = value_32;
    flash_ui_int_2fe570 = page_row_count_2;
    flash_ui_int_2fe574 = value_31;
    return 1;
}

// Calls a UI native with one integer.
int64 call_ui_int_native(int arg_1) {
    return call_native_with_arguments(NATIVE_DATABINDING_UNREGISTER_OBJECT_BY_ID, 1u, (uint32)arg_1, 0, 0, 0);
}

// Returns a list item after validating its owner and index.
int64 get_ui_list_item(int64 arg_1, int arg_2, uint32 arg_3, int arg_4) {
    int64 value_1, value_2, value_3, result;

    if (!(uint32)is_valid_pointer(arg_1))
        return 0;
    if (AT(uint32, arg_1, 16) != arg_2)
        return 0;
    if (arg_3 >= AT(uint32, arg_1, 40))
        return 0;
    value_1 = AT(uint64, arg_1, 48);
    if (!(uint32)is_valid_pointer(value_1))
        return 0;
    value_2 = 136LL * arg_3;
    if (*(uint32 *)(value_1 + value_2 + 24) != arg_4)
        return 0;
    value_3 = value_2 + value_1;
    if (AT(uint32, value_3, 28) != arg_3)
        return 0;
    result = 0;
    if (AT(uint64, value_3, 80) == arg_1)
        return value_3;
    return result;
}

// Probably: passes a value to a Flash helper with the two shared root values.
int64 call_flash_on_stage(int64 row_alpha, int64 arg_1) {
    return create_flash_text_field(row_alpha, 0x9200001018LL, arg_1, 0x92000010A8LL);
}

// Creates the menu's root sprite, loaders and buffers in the game's Flash movie.
char create_flash_menu_root(int64 row_alpha) {
    int64 value_1, i, text, j, text_2, value_3, value_4;
    uint64 value_2;
    Vec256 *pointer_1;

    value_4 = (*(uint64 *)0x9200000800);
    LOW8(value_1) = is_flash_menu_ready != 0;
    if (is_flash_menu_ready != 0 && (*(uint64 *)0x9200000800) != 0) {
        if (*(_QWORD *)((*(uint64 *)0x9200000800)) != 0x314E4F4349584647LL ||
            (value_1 = *(uint64 *)((*(uint64 *)0x9200000800) + 8LL), value_1 != (*(uint64 *)0x9200001008))) {
            memset((*(uint64 *)0x9200000800), 0, 0x1B68u);
            for (i = 352; i != 640; i += 48) {
                clear_flash_value(value_4 + i);
                LOW8(value_1) = game_214F9B0(row_alpha, value_4 + i, "flash.display.Sprite", 0, 0, 0);
                if (!(uint8)value_1)
                    return value_1;
                invoke_flash_method(row_alpha, 0x9200001018LL, "addChild", value_4 + i, 1u);
            }
            set_flash_property(row_alpha, value_4 + 496, "alpha", 5u, 0x3FE999999999999ALL);
            text = value_4 + 16;
            for (j = 0; j != 28; j += 4) {
                create_url_request(row_alpha, text, (int64)&flash_ui_data_2c41f8 + *(int *)((char *)&flash_ui_data_2c41f8 + j));
                text += 48;
            }
            value_2 = 0;
            text_2 = value_4 + 1216;
            while (value_2 != 74) {
                if ((uint32)create_flash_object(row_alpha, text_2, "flash.display.Loader")) {
                    set_flash_property(row_alpha, text_2, "visible", 2u, 0);
                    value_3 = 0;
                    if (value_2 >= 0x13) {
                        value_3 = 1;
                        if (value_2 >= 0x26) {
                            value_3 = 2;
                            if (value_2 >= 0x3A) {
                                value_3 = 3;
                                if (value_2 >= 0x46)
                                    value_3 = (JOIN128(5, value_2) - 0x48) >> 64;
                            }
                        }
                    }
                    invoke_flash_method(row_alpha, value_4 + 352 + 48 * value_3, "addChild", text_2, 1u);
                }
                ++value_2;
                text_2 += 48;
            }
            if ((*(uint64 *)0x9200000800))
                pointer_1 = (Vec256 *)((*(uint64 *)0x9200000800) + 0x2000LL);
            else
                pointer_1 = 0;
            memset(pointer_1, 0, 0x19A8u);
            LOW8(value_1) = (*(uint64 *)0x9200001008);
            AT(uint64, value_4, 8) = (*(uint64 *)0x9200001008);
            AT(uint32, value_4, 4920) = 12;
            *(uint64 *)value_4 = 0x314E4F4349584647LL;
        }
    }
    return value_1;
}

// Calls a named method on a Flash object, with a cached direct path for common names.
int64 invoke_flash_method(int64 row_alpha, int64 arg_1, char *text, int64 text_2, uint32 arg_2) {
    int64 value_1, j, value_2, result, value_5, value_6, value_7, value_8, k, value_10, current_draw_cache_used_count_2, value_11, value_13,
        value_14;
    int64 hash_draw_command_3, text_3, value_16, value_17;
    char value_3;
    bool value_4;
    int current_draw_cache_used_count, value_12;
    uint64 value_9, hash_draw_command_2;
    uint32 value_15;
    char **i;
    int64 *pointer_1;
    uint64 *current_draw_cache_entries;
    char *text_1;
    int64 *pointer_2;
    char *text_4;

    if (!is_flash_object_valid(arg_1))
        return 0;
    value_1 = arg_2;
    if (row_alpha != draw_cache_owner)
        return (uint8)game_21516D0(row_alpha, AT(uint64, arg_1, 32), 0, text, text_2, value_1);
    value_15 = arg_2;
    j = 0;
    value_2 = AT(uint64, arg_1, 32);
    for (i = (char **)&flash_ui_pointer_23f6d0;; ++i) {
        if (j == 10) {
            value_16 = value_1;
            value_3 = *text;
            text_3 = text_2;
            pointer_1 = (int64 *)&flash_ui_pointer_23f6d0;
            for (j = 0; j != 10; ++j) {
                if (*(uint8 *)*pointer_1 == value_3 && are_strings_equal(*pointer_1, text)) {
                    text_2 = text_3;
                    value_1 = value_16;
                    goto LABEL_17;
                }
                ++pointer_1;
            }
            text_2 = text_3;
            value_4 = value_3 == 114;
            value_1 = value_16;
            if (value_4 && are_strings_equal(text, "removeChild")) {
                clear_unused_cached_shapes();
                clear_draw_cache();
            }
            return (uint8)game_21516D0(row_alpha, AT(uint64, arg_1, 32), 0, text, text_2, value_1);
        }
        if (*i == text)
            break;
        ++j;
    }
LABEL_17:
    LOW32(value_5) = draw_cache_current_index;
    if (draw_cache_current_index >= draw_cache_entry_count || *((uint64 *)&draw_cache_entries + 4 * draw_cache_current_index) != value_2) {
        current_draw_cache_entries = &draw_cache_entries;
        value_6 = 0;
        value_5 = draw_cache_entry_count & (uint32) ~(draw_cache_entry_count >> 31);
        while (value_5 != value_6) {
            if (*current_draw_cache_entries == value_2) {
                LOW32(value_5) = value_6;
                break;
            }
            ++value_6;
            current_draw_cache_entries += 4;
        }
        draw_cache_current_index = value_5;
    }
    if ((uint32)value_5 == draw_cache_entry_count) {
        if (draw_cache_entry_count != 64 && !(uint32)j && (is_draw_cache_enabled & 1) != 0) {
            value_7 = 32LL * draw_cache_entry_count++;
            *(uint64 *)((char *)&draw_cache_entries + value_7) = value_2;
            *(uint64 *)((char *)&draw_cache_entries + value_7 + 24) = 0;
            *(uint128 *)((char *)&draw_cache_entries + value_7 + 8) = 0u;
            text_1 = (char *)&draw_cache_entries + value_7;
        LABEL_34:
            current_draw_cache_used_count = draw_cache_used_count;
            *((uint16 *)text_1 + 14) = 1;
            *((uint32 *)text_1 + 6) = current_draw_cache_used_count;
            *((uint64 *)text_1 + 2) = 1;
            return 1;
        }
        return (uint8)game_21516D0(row_alpha, AT(uint64, arg_1, 32), 0, text, text_2, value_1);
    }
    text_1 = (char *)&draw_cache_entries + 32 * (int)value_5;
    if (!is_draw_cache_enabled) {
        if (text_1[28]) {
            begin_draw_cache_frame();
            text_1[28] = 0;
        }
        if ((uint32)j)
            clear_unused_cached_shapes();
        text_1[31] = 0;
        *((uint64 *)text_1 + 1) = 0;
        return (uint8)game_21516D0(row_alpha, AT(uint64, arg_1, 32), 0, text, text_2, value_1);
    }
    if (!(uint32)j)
        goto LABEL_34;
    value_17 = value_1;
    if (text_1[28]) {
        value_8 = 16;
    } else {
        value_8 = 8;
        if (text_1[31])
            clear_unused_cached_shapes();
    }
    text_4 = text_1;
    value_9 = (uint64)(uint32)j << 8;
    hash_draw_command_3 = *(uint64 *)&text_1[value_8];
    hash_draw_command_2 = hash_draw_command(hash_draw_command_3, value_17 | value_9);
    for (k = 0; 48 * value_17 != k; k += 48)
        hash_draw_command_2 = hash_draw_command(hash_draw_command_2, *(uint64 *)(text_2 + k + 32));
    value_10 = hash_draw_command_2 | 2;
    if (!hash_draw_command_3)
        value_10 = 0;
    *((uint64 *)text_4 + 2) = value_10;
    if (!text_4[28]) {
        value_1 = value_17;
        *((uint64 *)text_4 + 1) = value_10;
        return (uint8)game_21516D0(row_alpha, AT(uint64, arg_1, 32), 0, text, text_2, value_1);
    }
    value_1 = value_17;
    if (text_4[29])
        return (uint8)game_21516D0(row_alpha, AT(uint64, arg_1, 32), 0, text, text_2, value_1);
    current_draw_cache_used_count_2 = draw_cache_used_count;
    if ((int)(draw_cache_used_count + value_15 + 1) >= 32769) {
        begin_draw_cache_frame();
        return (uint8)game_21516D0(row_alpha, AT(uint64, arg_1, 32), 0, text, text_2, value_1);
    }
    pointer_2 = (int64 *)(text_2 + 32);
    ++draw_cache_used_count;
    value_11 = draw_cache_call_list + 8 * current_draw_cache_used_count_2 + 8;
    value_12 = current_draw_cache_used_count_2 + 2;
    *(uint64 *)(draw_cache_call_list + 8 * current_draw_cache_used_count_2) = draw_cache_current_index | value_9 | (value_17 << 16);
    value_13 = 0;
    result = 1;
    while (value_17 != value_13) {
        value_14 = *pointer_2;
        pointer_2 += 6;
        draw_cache_used_count = value_12 + value_13;
        *(uint64 *)(value_11 + 8 * value_13++) = value_14;
    }
    return result;
}

// Probably: scans the game's display list children and records visible items' rectangles.
int64 track_game_menu_widgets(int64 row_alpha, uint32 arg_1, double *pointer_1, double *pointer_2, double amount_1, double amount_2) {
    uint32 value_1, value_12;
    int value_2, value_3, value_8, value_10, value_11, current_single_session_check_state, value_14;
    int64 value_4, value_5, child_pointer, value_13;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    uint64 value_6, value_7;
    float amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14,
        amount_15, amount_16;
    float amount_17, amount_18, amount_21, amount_22, amount_23, amount_24, amount_25;
    int value_9;
    double amount_19, amount_20;
    float *pointer_3;
    float *pointer_4;
    char *text_1;
    double *pointer_5;
    double *pointer_6;

    amount_19 = amount_2;
    amount_20 = amount_1;
    pointer_5 = pointer_2;
    pointer_6 = pointer_1;
    current_single_session_check_state = single_session_check_state;
    if (!single_session_check_state && (uint32)(menu_frame_counter - flash_ui_int_30f174) >= 4) {
        flash_ui_int_30f174 = menu_frame_counter;
        value_1 = 0;
        tracked_rect_max_age = scale_by_frame_rate(60);
        value_2 = -1;
        while (value_1 <= 0x17 && value_2 <= 4 && (uint32)get_flash_child_at(row_alpha, 0x9200001018LL, value_1, &game_menu_root_child)) {
            if (get_child_pointer_from_name(row_alpha, &game_menu_root_child)) {
                value_3 = value_2 + 1;
                if (value_2 >= 0) {
                    value_14 = value_2 + 1;
                    if (is_child_visible_enough(row_alpha, &game_menu_root_child)) {
                        value_4 = (uint32)(10 * value_2);
                        value_12 = value_1;
                        value_5 = 0;
                        value_13 = value_4;
                        text_1 = (char *)&tracked_widget_rects + 4 * value_4 + 1300;
                        pointer_3 = (float *)((char *)&tracked_widget_rects + 16 * value_4 + 8);
                        while (value_5 != 10 &&
                               (uint32)get_flash_child_at(row_alpha, &game_menu_root_child, value_5, &game_menu_item_child)) {
                            if (is_child_visible_enough(row_alpha, &game_menu_item_child)) {
                                child_pointer = get_child_pointer_from_name(row_alpha, &game_menu_item_child);
                                if (!child_pointer) {
                                    if ((uint32)get_flash_child_at(row_alpha, &game_menu_item_child, 0, &game_menu_leaf_child))
                                        child_pointer = get_child_pointer_from_name(row_alpha, &game_menu_leaf_child);
                                    else
                                        child_pointer = 0;
                                }
                                release_flash_value(&game_menu_leaf_child);
                                if (child_pointer) {
                                    vector_1 = (Vec128)AT(uint64, child_pointer, 288);
                                    if (value_13 + value_5 == 23) {
                                        vector_2.m128_i32[0] = 1112014848;
                                        vector_2.m128_i32[1] = 1112014848;
                                        vector_2.m128_i32[2] = 1112014848;
                                        vector_2.m128_i32[3] = 1112014848;
                                        vector_1 = v_addps(vector_1, vector_2);
                                    }
                                    vector_3 = (Vec128)AT(uint64, child_pointer, 280);
                                    if (value_13 + value_5 == 23) {
                                        vector_4.m128_i32[0] = -1027080192;
                                        vector_4.m128_i32[1] = -1027080192;
                                        vector_4.m128_i32[2] = -1027080192;
                                        vector_4.m128_i32[3] = -1027080192;
                                        vector_3 = v_addps(vector_3, vector_4);
                                    }
                                    vector_5 = v_movlhps(vector_3, vector_1);
                                    vector_6 = v_cmpnltps((Vec128)flash_ui_block_240cd0, vector_5);
                                    if (v_testpsz(vector_6, vector_6)) {
                                        value_6 = v_addps(vector_1, vector_3).m128_u64[0];
                                        if (*(float *)&value_6 < 4040.0) {
                                            amount_3 = *((float *)&value_6 + 1);
                                            if (*((float *)&value_6 + 1) < 2360.0) {
                                                amount_14 = *(float *)&value_6;
                                                vector_7 = (Vec128) * (uint64 *)pointer_3;
                                                amount_23 = *(pointer_3 - 2);
                                                amount_24 = vector_7.m128_f32[1] + *(pointer_3 - 1);
                                                if (is_tracked_rect_fresh((int)value_13 + (int)value_5) &&
                                                    ((amount_4 = maxf(amount_3, amount_24),
                                                      value_7 = v_minps(vector_1, vector_7).m128_u64[0],
                                                      amount_5 = maxf(amount_14, vector_7.m128_f32[0] + amount_23) - *(float *)&value_7,
                                                      (float)(vector_3.m128_f32[0] + 1.0) < amount_5) ||
                                                     (float)(vector_3.m128_f32[1] + 1.0) < (float)(amount_4 - *((float *)&value_7 + 1))) &&
                                                    menu_frame_counter - *(uint32 *)&text_1[4 * value_5] <= (uint32)tracked_rect_max_age) {
                                                    *(pointer_3 - 2) = amount_5;
                                                    *(pointer_3 - 1) = amount_4 - *((float *)&value_7 + 1);
                                                    *(uint64 *)pointer_3 = value_7;
                                                } else {
                                                    *(Vec128 *)(pointer_3 - 2) = vector_5;
                                                    *(uint32 *)&text_1[4 * value_5] = menu_frame_counter;
                                                }
                                                *(uint32 *)&text_1[4 * value_5 - 260] = menu_frame_counter;
                                            }
                                        }
                                    }
                                }
                            }
                            ++value_5;
                            release_flash_value(&game_menu_item_child);
                            pointer_3 += 4;
                        }
                        value_3 = value_14;
                        value_1 = value_12;
                    } else {
                        value_3 = value_2 + 1;
                    }
                }
                value_2 = value_3;
            }
            ++value_1;
            release_flash_value(&game_menu_root_child);
        }
        release_flash_value(&game_menu_root_child);
        amount_2 = amount_19;
        amount_1 = amount_20;
        pointer_2 = pointer_5;
        pointer_1 = pointer_6;
    }
    amount_6 = amount_1;
    amount_7 = amount_2;
    amount_8 = *pointer_2;
    amount_9 = *pointer_1;
    amount_22 = amount_7;
    amount_21 = amount_6;
    amount_15 = (float)(amount_7 * 0.5) + amount_8;
    amount_16 = (float)(amount_6 * 0.5) + amount_9;
    value_8 = 23;
    if (arg_1 != 5)
        value_8 = arg_1 != 4 ? -1 : 0x1E;
    value_9 = arg_1 + 50;
    value_10 = 0;
    amount_18 = *pointer_2;
    while (value_10 < value_9) {
        if (value_10 == value_8) {
            value_11 = value_8;
            goto LABEL_55;
        }
        amount_17 = amount_8;
        amount_25 = amount_9;
        if (!is_tracked_rect_fresh(value_10)) {
            amount_9 = amount_25;
            amount_8 = amount_17;
        LABEL_54:
            value_11 = value_10;
            goto LABEL_55;
        }
        amount_9 = amount_25;
        amount_8 = amount_17;
        pointer_4 = (float *)((char *)&tracked_widget_rects + 16 * value_10);
        amount_10 = pointer_4[2];
        if (amount_10 >= (float)(amount_25 + amount_21))
            goto LABEL_54;
        amount_11 = amount_10 + *pointer_4;
        if (amount_25 >= amount_11)
            goto LABEL_54;
        amount_12 = pointer_4[3];
        if (amount_12 >= (float)(amount_17 + amount_22))
            goto LABEL_54;
        amount_13 = amount_12 + pointer_4[1];
        if (amount_17 >= amount_13)
            goto LABEL_54;
        if (amount_15 <= 1080.0) {
            amount_8 = amount_13 + 24.0;
            if ((float)((float)(amount_13 + 24.0) + amount_22) <= 2104.0)
                goto LABEL_61;
        } else {
            amount_8 = (float)(amount_12 + -24.0) - amount_22;
            if (amount_8 >= 56.0)
                goto LABEL_61;
        }
        if (amount_16 <= 1920.0)
            amount_9 = amount_11 + 24.0;
        else
            amount_9 = (float)(amount_10 + -24.0) - amount_21;
        amount_8 = amount_18;
    LABEL_61:
        if (amount_9 < 0.0)
            return (value_10 >= value_9) & (uint8)(current_single_session_check_state == 0);
        value_11 = -1;
        if ((float)(amount_9 + amount_21) > 3840.0)
            return (value_10 >= value_9) & (uint8)(current_single_session_check_state == 0);
    LABEL_55:
        value_10 = value_11 + 1;
    }
    *pointer_6 = amount_9;
    *pointer_5 = amount_8;
    store_tracked_rect(arg_1, AS(vec_f4, amount_9), AS(vec_f4, amount_8), AS(vec_f4, amount_20), AS(vec_f4, amount_19));
    return (value_10 >= value_9) & (uint8)(current_single_session_check_state == 0);
}

// Calls a drawing method with up to three numbers.
int64 call_shape_method(int64 row_alpha, int64 effect_shape_layer, int64 text, uint32 arg_1, double amount_1, double amount_2,
                        double amount_3) {
    double amount_4, amount_5;
    uint8 buffer_1[48];
    uint8 buffer_2[48];
    uint8 buffer_3[56];

    amount_4 = amount_3;
    amount_5 = amount_2;
    set_flash_number(buffer_1, amount_1);
    set_flash_number(buffer_2, amount_5);
    set_flash_number(buffer_3, amount_4);
    return invoke_flash_method(row_alpha, effect_shape_layer, (char *)text, buffer_1, arg_1);
}

// Calls a Flash method and returns its result as a whole number.
int64 call_flash_int_method(int64 arg_1, int64 row_label_object, int64 text, int64 text_2, uint32 arg_2) {
    int64 value_1;
    double amount_1;
    int value_2, value_3;

    if ((*(uint64 *)0x9200000800))
        value_1 = (*(uint64 *)0x9200000800) + 16640LL;
    else
        value_1 = 0;
    clear_flash_value(value_1 + 24);
    LOW32(amount_1) = -1;
    if (is_flash_object_valid(row_label_object) &&
        (uint8)game_21516D0(arg_1, AT(uint64, row_label_object, 32), value_1 + 24, text, text_2, arg_2)) {
        amount_1 = AT(double, value_1, 56);
        value_2 = AT(uint32, value_1, 48);
        value_3 = -1;
        if (value_2 == 5)
            value_3 = (int)amount_1;
        if (value_2 != 3)
            LOW32(amount_1) = value_3;
    }
    return LOW32(amount_1);
}

// ============================================================================
//  Members And Properties
// ============================================================================

// Checks a pointer lies aligned inside the UI memory pool.
int64 is_valid_heap_pointer_1ba98e(int64 arg_1) {
    int64 game_global_pointer;
    uint64 game_global_pointer_2;
    int64 result;

    game_global_pointer = read_game_global_pointer(GAME_EBC5210);
    game_global_pointer_2 = read_game_global_pointer(GAME_EBC5248);
    result = 0;
    if (game_global_pointer && game_global_pointer_2 >= 0x101 && game_global_pointer_2 <= 0x7FFFFFF &&
        arg_1 - game_global_pointer < game_global_pointer_2 - 128)
        return (arg_1 & 7) == 0;
    return result;
}

// Finds a member by hash and returns its type byte.
int64 find_member_type(int64 arg_1, int arg_2) {
    uint32 value_1;
    int64 value_2, value_5, value_7;
    uint16 value_3;
    int value_4, value_6;

    value_1 = -1;
    if ((uint32)is_valid_pointer(arg_1)) {
        value_2 = AT(uint64, arg_1, 32);
        value_3 = AT(uint16, arg_1, 40);
        if (((uint8)is_valid_pointer(value_2) & (value_3 < 0x81u)) == 1) {
            value_4 = value_3;
            value_5 = 0;
            value_6 = 16 * value_4;
            while (1) {
                if (value_6 == (uint32)value_5)
                    return (uint32)-1;
                if (AT(uint32, value_2, value_5) == arg_2) {
                    value_7 = *(uint64 *)(value_2 + value_5 + 8);
                    if ((uint32)is_valid_pointer(value_7))
                        break;
                }
                value_5 += 16;
            }
            return AT(uint8, value_7, 58);
        }
    }
    return value_1;
}

// Builds a UI string object in place from text.
uint64 *make_ui_string_value(uint64 *pointer_1, uint8 *text) {
    uint64 *value_1;

    if (!text || !*text)
        return 0;
    value_1 = pointer_1;
    copy_utf8_string((uint64)(pointer_1 + 10), (int64)(pointer_1 + 34), text);
    pointer_1[4] = GAME_A7B7E50;
    pointer_1[5] = 0x10000000;
    pointer_1[6] = pointer_1 + 10;
    *pointer_1 = GAME_EAB69A0;
    pointer_1[1] = GAME_A6B85D0;
    pointer_1[2] = GAME_A6C3050;
    pointer_1[3] = pointer_1 + 4;
    return value_1;
}

// Resets a Flash value structure to its empty state.
int64 clear_flash_value(int64 text) {
    int64 result;

    *(Vec256 *)text = block_245140;
    AT(uint128, text, 32) = 0u;
    return result;
}

// Reads a named member of a Flash object.
int64 get_flash_member(int64 row_alpha, int64 text, int64 text_2, int64 text_3) {
    int is_flash_object_valid_2;

    is_flash_object_valid_2 = is_flash_object_valid(text);
    clear_flash_value(text_3);
    if (is_flash_object_valid_2)
        return (uint8)game_2149810(row_alpha, AT(uint64, text, 32), text_2, text_3, 0, 0);
    else
        return 0;
}

// Sets a named member of a Flash object.
int64 set_flash_member(int64 row_alpha, int64 arg_1, int64 text, int64 text_2) {
    if (is_flash_object_valid(arg_1))
        return (uint8)game_214C170(row_alpha, AT(uint64, arg_1, 32), text, text_2, 0, 0);
    else
        return 0;
}

// Returns a Flash value as a number.
double get_flash_number(int64 text) {
    int value_1;
    double result;

    value_1 = AT(uint32, text, 24);
    if ((uint32)(value_1 - 3) < 2)
        return (double)AT(int, text, 32);
    result = 0.0;
    if (value_1 == 5)
        return AT(double, text, 32);
    return result;
}

// Stores a number in a Flash value.
int64 set_flash_number(int64 text, double amount_1) {
    int64 result;

    clear_flash_value(text);
    AT(uint32, text, 24) = 5;
    result = text;
    AT(double, text, 32) = amount_1;
    return result;
}

// Sets a property of a Flash object, using cached property ids where possible.
int64 set_flash_property(int64 row_alpha, int64 text, int64 text_2, uint32 arg_1, int64 text_3) {
    int64 value_1, text_5, result;
    bool value_2, value_4;
    int value_3;
    char *text_4;
    char *i;
    uint8 *text_6;

    if (is_flash_object_valid(text)) {
        text_6 = (uint8 *)text_3;
        text_4 = (char *)&flash_ui_data_31cb60 + 16 * ((uint32)((0x9E3779B97F4A7C15LL * text_2) >> 32) >> 26);
        if (*(uint64 *)text_4 == text_2) {
            value_3 = *((uint32 *)text_4 + 2);
        } else {
            value_1 = -11;
            for (i = (char *)&flash_ui_data_2c5b80;; i += 16) {
                if (!value_1) {
                    value_3 = 0;
                    goto LABEL_11;
                }
                if (are_strings_equal(i, text_2))
                    break;
                ++value_1;
            }
            value_3 = value_1 + 12;
        LABEL_11:
            text_3 = (int64)text_6;
            *((uint32 *)text_4 + 2) = value_3;
            *(uint64 *)text_4 = text_2;
        }
        value_4 = value_3 == 11;
        if (value_3 == 11)
            text_3 = hash_string(text_6);
        value_2 = value_3 != 0;
        if (value_3 && (is_draw_cache_enabled & 1) != 0) {
            result = is_property_already_set(AT(uint64, text, 32), value_3, text_3);
            if ((uint32)result)
                return result;
            value_2 = 1;
        }
        text_5 = (int64)text_6;
    } else {
        value_2 = 0;
        text_5 = text_3;
        value_3 = 0;
        value_4 = 0;
    }
    result = set_flash_member_typed(row_alpha, text, text_2, arg_1, text_5, 0x92000010A8LL);
    if (value_2 && (uint32)result) {
        result = (int64)store_cached_property(AT(uint64, text, 32), value_3, text_3);
        if (value_4)
            return (int64)store_cached_property(AT(uint64, text, 32), 13, 0);
    }
    return result;
}

// Fills a Flash value with a type and data and sets it as a member.
int64 set_flash_member_typed(int64 arg_1, int64 text, int64 text_2, int arg_2, int64 text_3, int64 replace_tags) {
    if (!is_flash_object_valid(text))
        return 0;
    clear_flash_value(replace_tags);
    AT(uint32, replace_tags, 24) = arg_2;
    AT(uint64, replace_tags, 32) = text_3;
    return (uint8)game_214C170(arg_1, AT(uint64, text, 32), text_2, replace_tags, 0, 0);
}

// Says whether a Flash value holds a live object.
int64 is_flash_object_valid(int64 arg_1) {
    int64 result;

    result = 0;
    if (arg_1) {
        if ((AT(uint8, arg_1, 24) & 0x40) != 0)
            return AT(uint64, arg_1, 32) != 0;
    }
    return result;
}

// Releases a managed Flash value if it holds one.
int64 release_flash_value(int64 text) {
    if ((AT(uint8, text, 24) & 0x40) != 0 && AT(uint64, text, 32) && *(uint64 *)text != -1)
        game_21513D0(text);
    return clear_flash_value(text);
}

// Reads a numeric property, caching text widths.
int64 get_flash_number_member(int64 arg_1, int64 row_label_object, int64 text) {
    int64 value_1, value_2, result, value_3;
    char value_4;
    double flash_number_member;
    uint64 *flash_cache_slot;

    if (!is_flash_object_valid(row_label_object) || !are_strings_equal(text, "textWidth")) {
        read_flash_number_member(arg_1, row_label_object, text, 0x92000010A8LL);
        return result;
    }
    value_1 = (16LL * AT(uint64, row_label_object, 32)) | 0xD;
    flash_cache_slot = find_flash_cache_slot(value_1);
    if (*flash_cache_slot == value_1 && (value_2 = flash_cache_slot[1]) != 0 &&
        (result = get_cache_record(flash_cache_slot[1]), *(uint64 *)result == value_2)) {
        value_3 = result;
        value_4 = 1;
        if (AT(double, result, 16) >= 0.0)
            return result;
    } else {
        value_4 = 0;
        value_3 = 0;
    }
    flash_number_member = read_flash_number_member(arg_1, row_label_object, text, 0x92000010A8LL);
    if (value_4) {
        if (flash_number_member > 0.0)
            AT(double, value_3, 16) = flash_number_member;
    }
    return result;
}

// Reads a property and converts it to a number.
double read_flash_number_member(int64 row_alpha, int64 row_label_object, int64 text, int64 text_2) {
    double result;
    int value_1;

    result = 0.0;
    if ((uint32)get_flash_member(row_alpha, row_label_object, text, text_2)) {
        value_1 = AT(uint32, text_2, 24);
        switch (value_1) {
        case 3:
            return (double)AT(int, text_2, 32);
        case 4:
            return (double)AT(uint32, text_2, 32);
        case 5:
            return AT(double, text_2, 32);
        }
    }
    return result;
}

// Gets a child of a display object by index. Careful: this C does not know where the original gets xmm0_8 from;
// the ELF uses the exact code.
int64 get_flash_child_at(int64 row_alpha, int64 text, int arg_1, int64 text_2) {
    double amount_1, amount_2, amount_3;
    uint32 value_1;
    int64 value_2;
    uint8 buffer_1[48];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    get_flash_number_member(row_alpha, text, "numChildren");
    amount_2 = (double)arg_1;
    value_1 = 0;
    if (amount_2 < amount_1) {
        amount_3 = amount_2;
        clear_flash_value(text_2);
        value_2 = AT(uint64, text, 32);
        set_flash_number(buffer_1, amount_2);
        if ((uint8)game_21516D0(row_alpha, value_2, text_2, "getChildAt", buffer_1, 1))
            return is_flash_object_valid(text_2);
    }
    return value_1;
}

// Reads a child's name and turns a numeric name into a pointer.
int64 get_child_pointer_from_name(int64 row_alpha, int64 text) {
    uint64 value_1, value_2, value_10;
    int64 value_3, value_4, value_8;
    int value_5, value_7, is_valid_game_pointer_2;
    uint32 value_6, value_9;
    uint8 buffer_1[24];

    if (!(uint32)get_flash_member(row_alpha, text, "name", buffer_1) || (value_9 & 0xFFFFFFBF) != 6)
        goto LABEL_17;
    value_1 = value_10;
    if (value_9 > 0x3F) {
        if ((uint32)is_valid_game_pointer(value_10)) {
            value_1 = *(uint64 *)value_1;
            goto LABEL_6;
        }
    LABEL_17:
        value_2 = 0;
        goto LABEL_18;
    }
LABEL_6:
    if (value_1 >> 36 == 0 || value_1 >> 37 != 0)
        goto LABEL_17;
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    while (value_3 != 10) {
        value_5 = AT(char, value_1, value_3);
        value_6 = value_5 - 48;
        if ((uint32)(value_5 - 48) >= 0xA) {
            value_7 = value_5 | 0x20;
            if ((uint32)(value_7 - 97) > 5)
                goto LABEL_18;
            value_6 = value_7 - 87;
        }
        ++value_3;
        value_4 = (16 * value_4) | value_6;
    }
    if (!value_4)
        goto LABEL_17;
    value_2 = 0;
    if (!AT(uint8, value_1, 10))
        value_2 = value_4;
LABEL_18:
    release_flash_value(buffer_1);
    is_valid_game_pointer_2 = is_valid_game_pointer(value_2);
    value_8 = 0;
    if (is_valid_game_pointer_2)
        return value_2;
    return value_8;
}

// Says whether an object is visible and its alpha above 0.02. Careful: this C does not know where the original
// gets xmm0_8 from; the ELF uses the exact code.
int64 is_child_visible_enough(int64 arg_1, int64 row_label_object) {
    double amount_1;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    if (!(uint32)get_flash_visible(arg_1, row_label_object))
        return 0;
    get_flash_number_member(arg_1, row_label_object, "alpha");
    return amount_1 > 0.02;
}

// Returns an object's visible property, true if unreadable.
int64 get_flash_visible(int64 row_alpha, int64 row_label_object) {
    int flash_member;
    int64 result;

    flash_member = get_flash_member(row_alpha, row_label_object, "visible", 0x92000010A8LL);
    result = 1;
    if (flash_member) {
        if ((*(uint64 *)0x92000010C0) == 2)
            return (*(uint64 *)0x92000010C8) & 1;
    }
    return result;
}

// Sets a numeric property of a Flash object.
int64 set_flash_number_property(int64 row_alpha, int64 text, int64 text_2, double amount_1) {
    return set_flash_property(row_alpha, text, text_2, 5u, *(int64 *)&amount_1);
}

// Sets x, y and both scales of an object.
int64 set_position_and_scale(int64 row_alpha, int64 text, double amount_1, double amount_2, double amount_3, double amount_4) {
    set_flash_number_property(row_alpha, text, "x", amount_1);
    set_flash_number_property(row_alpha, text, "y", amount_2);
    set_flash_number_property(row_alpha, text, "scaleX", amount_3);
    return set_flash_number_property(row_alpha, text, "scaleY", amount_4);
}

// Sets an object's visible property.
int64 set_flash_visible(int64 row_alpha, int64 arg_1, uint32 arg_2) {
    return set_flash_property(row_alpha, arg_1, "visible", 2u, arg_2);
}

// Sets a numeric property of an object.
int64 set_flash_number_prop(int64 row_alpha, int64 arg_1, int64 text, double amount_1) {
    return set_flash_property(row_alpha, arg_1, text, 5u, *(int64 *)&amount_1);
}

// Builds HTML with a large coloured title and a small grey suffix.
uint8 *format_title_with_subtitle(uint8 *pointer_1, uint8 *text, uint32 shifted_accent_color, uint8 *text_2, uint8 *text_3) {
    uint8 *append_string_2;
    uint32 *theme_settings_block;
    uint8 *append_number_2;
    uint8 *append_string_3;
    char *format_hex_color_2;
    uint8 *append_string_4;
    uint8 *append_string_5;
    uint8 *append_string_6;
    uint8 *append_string_7;
    uint32 *theme_settings_block_2;
    uint8 *append_number_3;
    uint8 *append_string_8;
    uint8 *append_string_9;
    uint8 *append_string_10;

    append_string_2 = append_string(pointer_1, "<font face=\"$font");
    theme_settings_block = get_theme_settings_block();
    append_number_2 = append_number(append_string_2, theme_settings_block[4]);
    append_string_3 = append_string(append_number_2, "\" size=\"46\" color=\"");
    format_hex_color_2 = format_hex_color_1b9a5a(shifted_accent_color);
    append_string_4 = append_string(append_string_3, format_hex_color_2);
    append_string_5 = append_string(append_string_4, "\">");
    append_string_6 = append_string(append_string_5, text);
    append_string_7 = append_string(append_string_6, "</font><font face=\"$font");
    theme_settings_block_2 = get_theme_settings_block();
    append_number_3 = append_number(append_string_7, theme_settings_block_2[4]);
    append_string_8 = append_string(append_number_3, "\" size=\"26\" color=\"#D2D2D2\">  ");
    append_string_9 = append_string(append_string_8, text_2);
    append_string_10 = append_string(append_string_9, text_3);
    return append_string(append_string_10, "</font>");
}

// Sets four numeric placement properties of a child object.
int64 set_object_placement(int64 row_alpha, int64 picture_slot_buffer, double amount_1, double amount_2, double amount_3, double amount_4) {
    int64 value_1, result;
    uint64 buffer_1[10];

    value_1 = 0;
    *(double *)buffer_1 = amount_3;
    *(double *)&buffer_1[1] = amount_4;
    *(double *)&buffer_1[2] = amount_1;
    *(double *)&buffer_1[3] = amount_2;
    while (value_1 != 4) {
        result =
            set_flash_property(row_alpha, picture_slot_buffer + 64,
                               (int64)&flash_ui_data_2c5590 + *(int *)((char *)&flash_ui_data_2c5590 + value_1 * 4), 5u, buffer_1[value_1]);
        ++value_1;
    }
    return result;
}

// Checks the property cache for the same value.
int64 is_property_already_set(int64 arg_1, int arg_2, int64 arg_3) {
    return *(uint128 *)find_flash_cache_slot((16 * arg_1) | arg_2) == JOIN128(arg_3, (16 * arg_1) | (uint64)arg_2);
}

// Hides a run of objects in an array.
int64 hide_object_range(int64 row_alpha, int64 arg_1, int arg_2, int arg_3) {
    int64 value_1, value_2, value_3, result;

    value_1 = arg_2;
    value_2 = arg_3;
    value_3 = arg_1 + 48LL * arg_2;
    while (value_1 < value_2) {
        if (AT(uint32, value_3, 24))
            result = set_flash_property(row_alpha, value_3, "visible", 2u, 0);
        ++value_1;
        value_3 += 48;
    }
    return result;
}

// ============================================================================
//  Creating Objects
// ============================================================================

// Creates colour transform objects that tint the menu's pictures.
char create_tint_transforms(int64 arg_1) {
    char result, value_2, value_13;
    int64 row_alpha, value_3, value_4, text, j, value_5, text_3, value_6, value_8, value_9, text_4, value_10, value_11, value_12;
    int64 text_5, k, value_14, value_15, value_16, row_alpha_2, text_7;
    uint64 value_1, i, value_7, m;
    uint32 shifted_accent_color;
    double theme_opacity, shifted_accent_color_3;
    int32 shifted_accent_color_2;
    Vec128 vector_1;
    Vec256 vector_2;
    Vec128 vector_3;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint64 *pointer_3;
    uint8 *text_2;
    uint8 *text_6;
    uint8 buffer_1[392];
    uint8 buffer_2[360];
    uint64 *pointer_4;
    uint64 *pointer_5;
    uint64 *pointer_6;

    result = 0;
    if (!(*(uint64 *)0x9200000800))
        return result;
    result = 71;
    if (*(_QWORD *)((*(uint64 *)0x9200000800)) != 0x314E4F4349584647LL)
        return result;
    row_alpha = arg_1;
    pointer_1 = buffer_2;
    value_1 = 0;
    pointer_6 = (uint64 *)(*(uint64 *)0x9200000800);
    row_alpha_2 = arg_1;
    while (value_1 != 5) {
        shifted_accent_color = 0xFFFFFF;
        if (value_1 <= 2)
            shifted_accent_color = get_shifted_accent_color(flash_ui_data_2c4219[value_1]);
        buffer_1[72 * value_1 + 384] = flash_ui_data_2c4214[value_1];
        LOW32(text_7) = value_1 - 3;
        value_2 = 16;
        for (i = 0; i != 8; ++i) {
            if (i > 2) {
                theme_opacity = 0.0;
                if (i == 3)
                    theme_opacity = 1.0;
                if (i == 3 && value_1 >= 3) {
                    theme_opacity = 1.0;
                    if (!(uint32)is_theme_effect_enabled(text_7))
                        theme_opacity = get_theme_opacity(flash_ui_data_2c4219[value_1]);
                }
            } else {
                theme_opacity = (double)(uint8)(shifted_accent_color >> value_2) / 255.0;
            }
            *(double *)&pointer_1[8 * i] = theme_opacity;
            value_2 -= 8;
        }
        row_alpha = row_alpha_2;
        ++value_1;
        pointer_1 += 72;
    }
    pointer_2 = buffer_2;
    pointer_3 = pointer_6 + 44;
    value_16 = (int64)(pointer_6 + 116);
    value_3 = 0;
    pointer_6 += 80;
    pointer_5 = pointer_3;
    while (value_3 != 5) {
        value_4 = 6LL * (uint8)buffer_1[72 * value_3 + 384];
        if (!LOW32(pointer_3[value_4 + 3]))
            goto LABEL_32;
        text_7 = value_3;
        text = value_16 + value_4 * 8;
        if (*(uint32 *)(value_16 + value_4 * 8 + 24)) {
            for (j = 0; j != 8; ++j)
                set_flash_property(row_alpha, text, (int64)flash_ui_pointer_23f720[j], 5u, *(uint64 *)&pointer_2[j * 8]);
        } else {
            text_2 = buffer_1;
            value_5 = 0;
            pointer_4 = &pointer_3[value_4];
            while (value_5 != 8) {
                set_flash_number(text_2, *(double *)&pointer_2[8 * value_5++]);
                text_2 += 48;
            }
            clear_flash_value(text);
            text_3 = (int64)&pointer_6[value_4];
            clear_flash_value((int64)&pointer_6[value_4]);
            row_alpha = row_alpha_2;
            if (!(uint8)game_214F9B0(row_alpha_2, text, "flash.geom.ColorTransform", buffer_1, 8, 0) ||
                !(uint32)get_flash_member(row_alpha, pointer_4, "transform", text_3)) {
                goto LABEL_31;
            }
        }
        set_flash_member(row_alpha, (int64)&pointer_6[value_4], "colorTransform", text);
    LABEL_31:
        pointer_3 = pointer_5;
        value_3 = text_7;
    LABEL_32:
        ++value_3;
        pointer_2 += 72;
    }
    if ((*(uint64 *)0x9200000800))
        value_6 = (*(uint64 *)0x9200000800) + 0x2000LL;
    else
        value_6 = 0;
    result = value_6 != 0;
    pointer_5 = (uint64 *)(*(uint64 *)0x9200000800);
    if (value_6 != 0 && (*(uint64 *)0x9200000800) != 0) {
        value_7 = 0;
        value_15 = value_6;
        value_16 = value_6 + 6184;
        pointer_4 = (uint64 *)(value_6 + 6280);
        pointer_6 = pointer_5 + 152;
        while (2) {
            result = 71;
            if (*pointer_5 != 0x314E4F4349584647LL || value_7 > 3)
                return result;
            value_8 = 6 * value_7;
            value_9 = value_6 + 48 * value_7 + 6376;
            text_4 = value_6 + 48 * value_7 + 6280;
            value_10 = (uint32)value_7 | 0xE;
            if (value_7 < 2) {
                value_10 = 17 - (uint32)(value_7 == 0);
                value_9 = (int64)&pointer_4[value_8];
            }
            text_7 = value_9;
            if (value_7 < 2)
                text_4 = value_16 + value_8 * 8;
            value_11 = 73 - value_7;
            if (value_7 >= 2)
                value_11 = value_7 | 0x44;
            value_12 = 6 * value_11;
            shifted_accent_color_2 = get_shifted_accent_color(value_10);
            vector_2 = flash_ui_block_2453a0;
            vector_1.m128i_i32[0] = shifted_accent_color_2;
            vector_1.m128i_i32[1] = shifted_accent_color_2;
            vector_1.m128i_i32[2] = shifted_accent_color_2;
            vector_1.m128i_i32[3] = shifted_accent_color_2;
            vector_3 = v_cvtdq2pd((Vec128)v_pshufb(vector_1, (Vec128)flash_ui_block_241350));
            shifted_accent_color_3 = (double)(uint8)shifted_accent_color_2;
            value_14 = 0;
            if (LOW32(pointer_6[value_12 + 3])) {
                text_5 = (int64)&pointer_6[value_12];
                text_6 = buffer_1;
                for (k = 0; k != 8; ++k) {
                    set_flash_number(text_6, *(double *)&vector_2.m256_f32[2 * k]);
                    text_6 += 48;
                }
                if (AT(uint32, text_4, 24)) {
                    value_6 = value_15;
                    for (m = 0; m != 16; m += 2LL)
                        set_flash_property(row_alpha_2, text_4, (int64)flash_ui_pointer_23f720[m / 2], 5u,
                                           *(uint64 *)&vector_2.m256_f32[m]);
                    goto LABEL_56;
                }
                clear_flash_value(text_4);
                clear_flash_value(text_7);
                value_13 = game_214F9B0(row_alpha_2, text_4, "flash.geom.ColorTransform", buffer_1, 8, 0);
                value_6 = value_15;
                if (value_13 && (uint32)get_flash_member(row_alpha_2, text_5, "transform", text_7))
                LABEL_56:
                    set_flash_member(row_alpha_2, text_7, "colorTransform", text_4);
            }
            ++value_7;
            continue;
        }
    }
    return result;
}

// Creates a sprite with a shape child and fetches its graphics object.
int64 ensure_flash_shape(int64 row_alpha, int64 text, int64 text_2) {
    uint32 value_1;

    if ((uint32)create_flash_object(row_alpha, text, "flash.display.Sprite")) {
        clear_flash_value(text_2);
        if ((uint32)create_flash_object(row_alpha, 0x92000020C0LL, "flash.display.Shape")) {
            invoke_flash_method(row_alpha, text, "addChild", 0x92000020C0LL, 1u);
            get_flash_member(row_alpha, 0x92000020C0LL, "graphics", text_2);
        }
        value_1 = 1;
        release_flash_value(0x92000020C0LL);
    } else {
        AT(uint32, text, 24) = 0;
        return 0;
    }
    return value_1;
}

// Creates a Flash URLRequest for an image address.
int64 create_url_request(int64 row_alpha, int64 text, int64 text_2) {
    Vec256 vector_1;
    int64 text_3, value_1;

    vector_1 = block_2450c0;
    value_1 = 0;
    text_3 = text_2;
    clear_flash_value(text);
    return (uint8)game_214F9B0(row_alpha, text, "flash.net.URLRequest", &vector_1, 1, 0);
}

// Creates a Flash object of the named class without arguments.
int64 create_flash_object(int64 row_alpha, int64 text, int64 text_2) {
    clear_flash_value(text);
    return (uint8)game_214F9B0(row_alpha, text, text_2, 0, 0, 0);
}

// Creates a URL request and a Loader for a picture.
int64 create_picture_loader(int64 row_alpha, int64 text, int64 text_2, int64 text_3) {
    clear_flash_value(text_2);
    return (uint32)create_url_request(row_alpha, text, text_3) &&
           (uint8)game_214F9B0(row_alpha, text_2, "flash.display.Loader", 0, 0, 0) != 0;
}

// Creates a Flash object and adds it to a parent.
int64 create_child_object(int64 row_alpha, int64 arg_1, int64 text, int64 text_2) {
    return (uint32)create_flash_object(row_alpha, text, text_2) && (uint32)invoke_flash_method(row_alpha, arg_1, "addChild", text, 1u) != 0;
}

// Creates a child shape and fetches its graphics.
int64 create_child_shape(int64 row_alpha, int64 arg_1, int64 text) {
    return create_child_object(row_alpha, arg_1, text, "flash.display.Shape") &&
           (uint32)get_flash_member(row_alpha, text, "graphics", text + 48) != 0;
}

// Adds a scaled Loader child and loads an image into it.
int64 create_child_picture(int64 row_alpha, int64 arg_1, int64 arg_2, int arg_3, double amount_1, double amount_2, double amount_3,
                           double amount_4) {
    uint8 *append_string_2;

    if (!create_child_object(row_alpha, arg_1, arg_2, "flash.display.Loader"))
        return 0;
    set_position_and_scale(row_alpha, arg_2, amount_1, amount_2, amount_3 / (double)data_2c0c50[2 * arg_3],
                           amount_4 / (double)data_2c0c50[2 * arg_3 + 1]);
    append_string_2 = append_string(flash_ui_data_30fee0, "img://0/");
    append_number(append_string_2, arg_3 + 8 * overlay_picture_set + 1936800000);
    set_flash_property(row_alpha, &picture_flash_values, "url", 6u, flash_ui_data_30fee0);
    return invoke_flash_method(row_alpha, arg_2, "load", &picture_flash_values, 1u);
}

// Creates a child sprite with graphics.
int64 create_sprite_layer(int64 row_alpha, int64 arg_1, int64 text) {
    if (!(uint32)create_flash_object(row_alpha, text, "flash.display.Sprite"))
        return 0;
    invoke_flash_method(row_alpha, arg_1, "addChild", text, 1u);
    return get_flash_member(row_alpha, text, "graphics", text + 48);
}

// Creates several child sprites in a row, stopping on failure.
int64 create_sprite_layers(int64 row_alpha, uint64 *pointer_1, uint32 arg_1) {
    uint64 value_1, value_2;
    int64 value_3, value_4;
    int sprite_layer;

    value_1 = arg_1;
    value_2 = -2;
    value_3 = 0;
    while (1) {
        value_2 += 2LL;
        if (value_2 >= value_1)
            break;
        value_4 = value_3 + 96;
        sprite_layer = create_sprite_layer(row_alpha, (int64)(pointer_1 + 2), *pointer_1 + value_3);
        value_3 = value_4;
        if (!sprite_layer)
            return 0;
    }
    return 1;
}

// Creates a Flash object and optionally adds it to a parent.
int64 create_and_add_child(int64 row_alpha, int64 text, int64 text_2, int64 arg_1) {
    int64 value_1;

    clear_flash_value(text);
    LOW32(value_1) = 0;
    if ((uint8)game_214F9B0(row_alpha, text, text_2, 0, 0, 0)) {
        if (arg_1)
            return (uint32)invoke_flash_method(row_alpha, arg_1, "addChild", text, 1u) != 0;
        else
            LOW32(value_1) = 1;
    }
    return (uint32)value_1;
}

// Creates a shape child and fetches its graphics.
int64 create_child_with_graphics(int64 row_alpha, int64 text, int64 text_2, int64 arg_1) {
    if (!(uint32)create_and_add_child(row_alpha, text, "flash.display.Shape", arg_1))
        return 0;
    clear_flash_value(text_2);
    return get_flash_member(row_alpha, text, "graphics", text_2);
}

// ============================================================================
//  Text Fields
// ============================================================================

// Returns the non empty string held by a UI object.
uint8 *get_object_text(int64 arg_1) {
    int64 value_1;
    uint64 *pointer_1;
    uint8 *pointer_2;
    uint8 *result;

    pointer_1 = *(uint64 **)(arg_1 + 168);
    if ((uint32)is_valid_pointer(pointer_1) && *pointer_1 == GAME_EAB69A0)
        value_1 = pointer_1[3];
    else
        value_1 = 0;
    if (!(uint32)is_valid_pointer(value_1) || (AT(uint8, value_1, 47) & 0x10) != 0)
        pointer_2 = 0;
    else
        pointer_2 = *(uint8 **)(value_1 + 16);
    if ((uint64)(pointer_2 - 0x10000) >> 16 > 0x7FFFFFFE)
        return 0;
    result = 0;
    if (*pointer_2)
        return pointer_2;
    return result;
}

// Builds the position counter text and assigns it.
int64 set_page_counter_text(int64 arg_1, int arg_2, uint32 page_row_count) {
    uint8 *append_number_2;
    uint8 *append_string_2;
    uint8 append_string_3[64];

    append_number_2 = append_number(append_string_3, arg_2 + 1);
    append_string_2 = append_string(append_number_2, " / ");
    append_number(append_string_2, page_row_count);
    return (int64)make_ui_string_value((uint64 *)(arg_1 + 856), append_string_3);
}

// Probably: copies a game object into a ring of 128 buffers and changes its flag bits.
int64 clone_text_format_object(uint64 *pointer_checked, uint32 arg_1) {
    uint32 value_1, value_5, value_6, value_7, value_8;
    int64 pointer_checked_4, value_3;
    int value_2, value_4;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    int128 *pointer_checked_2;
    int128 *pointer_checked_3;
    uint128 *pointer_checked_5;
    uint128 *pointer_checked_6;
    char *text_1;
    char *text_2;
    char *text_3;

    pointer_checked_2 = (int128 *)read_pointer_checked(pointer_checked);
    value_1 = 0;
    if (pointer_checked_2) {
        pointer_checked_3 = pointer_checked_2;
        if (*(uint64 *)pointer_checked_2 == GAME_A798C50) {
            pointer_checked_4 = read_pointer_checked((int64)pointer_checked_2 + 40);
            if (pointer_checked_4) {
                pointer_checked_5 = (uint128 *)pointer_checked_4;
                pointer_checked_6 = (uint128 *)read_pointer_checked(pointer_checked_4 + 24);
                if (arg_1 <= 6) {
                    if (pointer_checked_6) {
                        value_2 = (uint8)flash_ui_int_30396c++;
                        value_3 = (uint32)(value_2 << 7);
                        wide_1 = *pointer_checked_3;
                        wide_2 = pointer_checked_3[1];
                        wide_3 = pointer_checked_3[3];
                        *(uint128 *)((char *)&cloned_text_format_data + value_3 + 32) = pointer_checked_3[2];
                        *(uint128 *)((char *)&cloned_text_format_data + value_3 + 48) = wide_3;
                        *(uint128 *)((char *)&cloned_text_format_data + value_3) = wide_1;
                        *(uint128 *)((char *)&cloned_text_format_data + value_3 + 16) = wide_2;
                        wide_4 = pointer_checked_5[1];
                        *(uint128 *)((char *)&cloned_text_format_data + value_3 + 64) = *pointer_checked_5;
                        *(uint128 *)((char *)&cloned_text_format_data + value_3 + 80) = wide_4;
                        wide_5 = pointer_checked_6[1];
                        *(uint128 *)((char *)&cloned_text_format_data + value_3 + 96) = *pointer_checked_6;
                        *(uint128 *)((char *)&cloned_text_format_data + value_3 + 112) = wide_5;
                        value_4 = *(uint32 *)((char *)&cloned_text_format_data + value_3 + 108);
                        if ((value_4 & 0xF0000000) == 0x90000000) {
                            value_5 = *(uint32 *)((char *)&cloned_text_format_data + value_3 + 100);
                            value_6 = value_5 >> 20;
                            value_7 = (value_5 >> 20) & 0x1FF;
                            if ((value_7 == 1 || value_7 >= 0xA9) && value_7 < 0xB7) {
                                text_1 = (char *)&cloned_text_format_data + value_3;
                                if ((value_5 & 0x1FB00000) == 0xAA00000 || (uint8)value_6 == 0xB6 || (uint8)value_6 == 172)
                                    *((uint32 *)text_1 + 25) = value_5 - 0x100000;
                                text_2 = (char *)&cloned_text_format_data + value_3 + 96;
                                text_3 = (char *)&cloned_text_format_data + value_3 + 64;
                                if (arg_1 != 4) {
                                    value_8 = flash_ui_data_2c41e8[arg_1] | value_4 & 0x9FFFF000;
                                    *((uint32 *)text_1 + 27) = value_8;
                                    if (arg_1 - 1 <= 2 && (value_7 >= 0xB5 || value_7 - 171 < 4) && (value_8 & 0xF000) == 0 &&
                                        (value_4 & 0xF0000) != 0)
                                        *((uint32 *)text_1 + 27) = value_8 | 0x1000;
                                }
                                *((uint64 *)text_1 + 5) = text_3;
                                *((uint64 *)text_1 + 11) = text_2;
                                *pointer_checked = text_1;
                                return 1;
                            }
                        }
                    }
                }
            }
        }
    }
    return value_1;
}

// Turns the game's colour tags in a text into HTML font colour markup.
uint8 *expand_color_tags_to_html(uint8 *text, uint8 *pointer_1, uint32 arg_1, uint32 arg_2, int arg_3) {
    int64 value_1;
    int gender_tag, gender_tag_2, i, value_4, value_5;
    bool value_2;
    uint32 text_shade_color, value_3;
    uint8 *pointer_2;
    uint8 *text_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    char *text_3;
    uint8 *pointer_5;
    uint8 *result;
    uint8 *pointer_6;

    value_5 = arg_3;
    pointer_2 = pointer_1;
    if (!(uint32)has_gender_tag(text))
        return text;
    value_1 = arg_1;
    text_2 = text;
    pointer_6 = &pointer_1[value_1 - 34];
    while (1) {
        pointer_3 = pointer_2;
        if (!*text_2) {
            result = pointer_1;
            *pointer_2 = 0;
            return result;
        }
        if (pointer_2 > pointer_6)
            break;
        gender_tag = parse_gender_tag(text_2, &value_4);
        value_2 = value_5 < 0;
        gender_tag_2 = gender_tag;
        pointer_4 = text_2 + 1;
        *pointer_2 = *text_2;
        if (value_2 && gender_tag) {
            text_3 = "~COLOR_THEME_ACCENT_PRIMARY~";
            if (gender_tag_2 == 77)
                text_3 = "~COLOR_BLUE~";
            pointer_2 += 5;
            while (*text_3) {
                *(pointer_2 - 4) = *text_3++;
                ++pointer_2;
            }
            *(pointer_2 - 4) = gender_tag_2;
            *(uint16 *)(pointer_2 - 3) = 29566;
            *(pointer_2 - 1) = 126;
            text_2 = &pointer_4[value_4];
        } else {
            ++pointer_2;
            ++text_2;
            if (gender_tag) {
                pointer_5 = pointer_4;
                text_shade_color = pick_text_shade_color(gender_tag, arg_2, value_5);
                copy_memory(pointer_2, "<font color=\"#", 14);
                pointer_2 = pointer_3 + 25;
                for (i = 20; i >= 0; i -= 4) {
                    value_3 = text_shade_color >> i;
                    *(pointer_2 - 10) = a0123456789abcd_1[value_3 & 0xF];
                    ++pointer_2;
                }
                *((uint16 *)pointer_2 - 5) = 15906;
                *(pointer_2 - 8) = gender_tag_2;
                *(uint32 *)(pointer_2 - 7) = 1868967740;
                *((uint32 *)pointer_2 - 1) = 1047817839;
                text_2 = &pointer_5[value_4];
            }
        }
    }
    return text;
}

// Creates a hidden text field with embedded fonts and adds it to a parent.
int64 create_flash_text_field(int64 row_alpha, int64 arg_1, int64 text_2, int64 replace_tags) {
    uint32 value_1;

    clear_flash_value(text_2);
    value_1 = 0;
    if ((uint8)game_214F9B0(row_alpha, text_2, "flash.text.TextField", 0, 0, 0)) {
        set_flash_member_typed(row_alpha, text_2, "embedFonts", 2, 1, replace_tags);
        set_flash_member_typed(row_alpha, text_2, "visible", 2, 0, replace_tags);
        return (uint8)game_21516D0(row_alpha, AT(uint64, arg_1, 32), 0, "addChild", text_2, 1);
    }
    return value_1;
}

// Sets position, size, background colour and alpha of a text field and empties it.
int64 style_flash_text_box(int64 row_alpha, int64 arg_1, uint32 shifted_accent_color, double amount_1, double amount_2, double amount_3,
                           double row_alpha_2, double amount_4) {
    set_flash_property(row_alpha, arg_1, "x", 5u, *(int64 *)&amount_1);
    set_flash_property(row_alpha, arg_1, "y", 5u, *(int64 *)&amount_2);
    set_flash_property(row_alpha, arg_1, "width", 5u, *(int64 *)&amount_3);
    set_flash_property(row_alpha, arg_1, "height", 5u, *(int64 *)&row_alpha_2);
    set_flash_property(row_alpha, arg_1, "background", 2u, 1);
    set_flash_property(row_alpha, arg_1, "backgroundColor", 5u, COERCE__INT64((double)shifted_accent_color));
    set_flash_property(row_alpha, arg_1, "alpha", 5u, *(int64 *)&amount_4);
    return set_flash_property(row_alpha, arg_1, "htmlText", 6u, &data_265828);
}

// Wraps a text in HTML with font, alignment, size and colour.
void build_html_text(uint8 *text, int64 text_2, int64 text_3, uint32 theme_settings_block, uint32 arg_1, int64 text_4) {
    uint32 value_1;
    int64 i;
    int value_2, value_3, value_4, value_5;
    char value_6;
    uint8 *append_string_2;
    uint8 *append_string_3;
    uint8 *append_string_4;
    uint8 *append_number_2;
    uint8 *append_string_5;
    uint8 *append_number_3;
    uint8 *append_string_6;
    uint8 *append_string_7;
    uint8 *append_string_8;
    uint8 *tags_to_html;
    uint8 *utf8_string;
    uint8 *text_5;

    if (protected_block_state) {
        append_string_2 = append_string(text, flash_ui_data_2ebe29);
        append_string_3 = append_string(append_string_2, (uint8 *)text_3);
        append_string_4 = append_string(append_string_3, flash_ui_data_2ebe34);
        append_number_2 = append_number(append_string_4, theme_settings_block);
        append_string_5 = append_string(append_number_2, flash_ui_data_2ebe48);
        append_number_3 = append_number(append_string_5, arg_1);
        append_string_6 = append_string(append_number_3, flash_ui_data_2ebe51);
        append_string_7 = append_string(append_string_6, (uint8 *)text_4);
        append_string_8 = append_string(append_string_7, flash_ui_data_2ebe5b);
        value_1 = 0;
        for (i = 1; i != 7; ++i) {
            value_2 = AT(char, text_4, i);
            if (!AT(uint8, text_4, i))
                break;
            value_3 = value_2 - 48;
            value_4 = 16 * value_1;
            value_5 = (value_2 | 0x20) - 87;
            if (AT(char, text_4, i) < 58)
                value_5 = value_3;
            value_1 = value_4 | value_5;
        }
        tags_to_html = expand_color_tags_to_html(text_5, &value_6, 0x120u, value_1, is_color_tag_text_enabled);
        utf8_string = copy_utf8_string(append_string_8, text_2, tags_to_html);
        append_string(utf8_string, flash_ui_data_2ebe5e);
    } else {
        *text = 0;
    }
}

// Sets position, width and HTML text of a field, only when changed.
double set_text_field(int64 row_alpha, int64 row_label_object, uint8 *text, double amount_1, double amount_2, double amount_3,
                      double amount_4) {
    int value_1, value_2;
    int64 hash_draw_command_2, value_3, j, row_alpha_2, cache_record, row_alpha_3, row_label_object_2, value_4, row_alpha_4;
    uint64 hash_draw_command_3;
    Vec128 vector_1;
    double amount_5, amount_6, amount_7, amount_8, amount_9, value_5;
    uint8 *i;

    hash_draw_command_2 = 0xCBF29CE484222325LL;
    value_2 = 0;
    for (i = text;; ++i) {
        value_3 = (uint8)*i;
        LOW8(value_1) = 1;
        if ((uint32)value_3 == 60)
            goto LABEL_5;
        if (!*i)
            break;
        LOW8(value_2) = ((uint32)value_3 != 62) & value_2;
        value_1 = value_2;
    LABEL_5:
        if (!((value_3 != 35) | (uint8)value_1 ^ 1)) {
            for (j = 0; (uint32)j != 6; ++j) {
                if (!i[j + 1] || i[j + 1] == 34) {
                    i += j;
                    goto LABEL_13;
                }
            }
            i += 6;
        }
    LABEL_13:
        value_2 = value_1;
        hash_draw_command_2 = 0x100000001B3LL * (value_3 ^ hash_draw_command_2);
    }
    row_alpha_2 = row_alpha;
    hash_draw_command_3 = hash_draw_command(hash_draw_command_2, *(int64 *)&amount_2);
    cache_record = get_cache_record(hash_draw_command_3);
    set_flash_property(row_alpha_2, row_label_object, "x", 5u, *(int64 *)&amount_1);
    row_alpha_4 = row_alpha_2;
    row_alpha_3 = row_alpha_2;
    row_label_object_2 = row_label_object;
    set_flash_property(row_alpha_3, row_label_object, "width", 5u, *(int64 *)&amount_2);
    value_4 = *(uint64 *)cache_record;
    if (*(uint64 *)cache_record != hash_draw_command_3) {
        set_flash_property(row_alpha_4, row_label_object, "htmlText", 6u, text);
        row_label_object_2 = row_label_object;
        if ((uint32)get_flash_member(row_alpha_4, row_label_object, "textHeight", 0x92000010A8LL)) {
            if ((*(uint64 *)0x92000010C0) == 5) {
                vector_1 = (Vec128)(*(uint64 *)0x92000010C8);
                if ((*(uint64 *)0x92000010C8) > 0.0) {
                    *(uint64 *)cache_record = hash_draw_command_3;
                    AT(Vec128, cache_record, 8) = v_blendpd(vector_1, (Vec128)(*(int128 *)0x241010LL), 2);
                }
            }
        }
    }
    amount_5 = amount_4;
    amount_6 = amount_4 + -4.0;
    value_5 = 0.0;
    if (*(uint64 *)cache_record == hash_draw_command_3) {
        amount_9 = AT(double, cache_record, 8);
        amount_5 = amount_4;
        if ((uint32)get_active_theme_id() || (amount_5 = amount_4, amount_7 = amount_4, (uint32)get_selected_theme_id() == 55) &&
                                                 (amount_7 = amount_4, !is_menu_in_alternate_style))
            amount_7 = amount_5 + amount_5;
        amount_8 = amount_3;
        amount_6 = amount_4 + -4.0;
        if (amount_7 > amount_9) {
            amount_6 = AT(double, cache_record, 8);
            value_5 = amount_6;
        }
    } else {
        amount_8 = amount_3;
    }
    set_flash_property(row_alpha_4, row_label_object_2, "y", 5u, COERCE__INT64(amount_8 + (amount_5 - amount_6) * 0.5 + -2.0));
    set_flash_property(row_alpha_4, row_label_object_2, "height", 5u, COERCE__INT64(amount_6 + 4.0));
    if (value_4 == hash_draw_command_3)
        set_flash_property(row_alpha_4, row_label_object_2, "htmlText", 6u, text);
    if (*(uint64 *)cache_record == hash_draw_command_3 && is_flash_object_valid(row_label_object_2))
        store_cached_property(AT(uint64, row_label_object_2, 32), 13, hash_draw_command_3);
    return value_5;
}

// Gives an object a cached glow or shadow filter list.
int64 apply_text_filter(int64 row_alpha, int64 arg_1, int arg_2) {
    int64 value_1, row_alpha_2, effects_shared_block, effects_shared_block_2, text, text_2, value_4, value_5, value_6, value_8, value_10,
        row_alpha_3, value_11, value_12;
    uint32 value_2, shifted_accent_color;
    int value_3, value_7, value_13;
    char value_9;
    uint8 *text_3;
    char **pointer_1;
    uint8 buffer_1[528];

    value_13 = arg_2;
    value_1 = arg_1;
    row_alpha_2 = row_alpha;
    effects_shared_block = get_effects_shared_block();
    value_2 = 0;
    if (effects_shared_block && AT(uint32, arg_1, 24)) {
        value_3 = value_13;
        effects_shared_block_2 = effects_shared_block;
        if (value_13 == 3) {
            text = effects_shared_block + 312;
            text_2 = effects_shared_block + 360;
        } else if (value_13 == 5) {
            text = effects_shared_block + 624;
            text_2 = effects_shared_block + 672;
        } else {
            value_4 = effects_shared_block + 416;
            value_5 = effects_shared_block_2 + 464;
            text = effects_shared_block_2 + 48LL * value_13 + 16;
            text_2 = effects_shared_block_2 + 48LL * value_13 + 160;
            if (value_13 == 4) {
                text = value_4;
                text_2 = value_5;
            }
        }
        if (AT(uint32, text, 24))
            goto LABEL_10;
        value_12 = value_13;
        clear_flash_value(text);
        value_2 = 0;
        if ((uint8)game_214F9B0(row_alpha, text, "Array", 0, 0, 0)) {
            if (value_13 == 2)
                return (uint32)set_flash_member(row_alpha_2, value_1, "filters", text);
            value_10 = value_1;
            value_11 = text;
            row_alpha_3 = row_alpha;
            text_3 = buffer_1;
            value_6 = 0;
            pointer_1 = &(&flash_ui_pointer_23f760)[13 * value_12];
            value_7 = *((uint32 *)pointer_1 + 24);
            value_12 = (uint32)value_7;
            value_8 = value_7 & (uint32) ~(value_7 >> 31);
            while (value_8 != value_6) {
                set_flash_number(text_3, *(double *)&pointer_1[++value_6]);
                text_3 += 48;
            }
            clear_flash_value(text_2);
            row_alpha_2 = row_alpha_3;
            value_9 = game_214F9B0(row_alpha_3, text_2, *pointer_1, buffer_1, value_12, 0);
            text = value_11;
            if (value_9)
                invoke_flash_method(row_alpha_2, value_11, "push", text_2, 1u);
            value_1 = value_10;
            value_3 = value_13;
        LABEL_10:
            if (value_3 == 4 && AT(uint32, text_2, 24)) {
                shifted_accent_color = get_shifted_accent_color(8);
                set_flash_property(row_alpha_2, text_2, "color", 5u, COERCE__INT64((double)shifted_accent_color));
            }
            return (uint32)set_flash_member(row_alpha_2, value_1, "filters", text);
        }
    }
    return value_2;
}

// Sets a text in a field and returns its width, cached by hash.
int64 *measure_text_width_1fcc18(int64 row_alpha, int64 row_label_object, uint32 arg_1, int64 text) {
    int64 hash_string_2;
    uint64 hash_draw_command_2;
    Vec128 vector_1;
    uint32 *theme_settings_block;
    int64 *result;
    int64 *hash_draw_command_3;
    uint8 buffer_1[388];
    uint8 buffer_2[60];

    if (row_label_object) {
        theme_settings_block = get_theme_settings_block();
        build_html_text(buffer_1, buffer_2, "left", theme_settings_block[4], arg_1, "#FFFFFF");
        hash_string_2 = hash_string(buffer_1);
        hash_draw_command_2 = hash_draw_command(hash_string_2, 1);
        result = (int64 *)get_cache_record(hash_draw_command_2);
        hash_draw_command_3 = result;
        if (*result != hash_draw_command_2) {
            set_flash_property(row_alpha, row_label_object, "htmlText", 6u, buffer_1);
            result = (int64 *)get_flash_member(row_alpha, row_label_object, "textWidth", 0x92000010A8LL);
            if ((uint32)result) {
                if ((*(uint64 *)0x92000010C0) == 5) {
                    vector_1 = (Vec128)(*(uint64 *)0x92000010C8);
                    if ((*(uint64 *)0x92000010C8) > 0.0) {
                        *hash_draw_command_3 = hash_draw_command_2;
                        AT(Vec128, hash_draw_command_3, 1) = v_unpcklpd((Vec128)0, vector_1);
                    }
                }
            }
        }
    } else {
        measure_text_from_font(text);
    }
    return result;
}

// Probably: computes a text's width from the font's glyph widths.
double measure_text_from_font(int64 text) {
    double result;
    uint32 buffer_1[248];

    result = -1.0;
    if (menu_bitmap_target) {
        if ((uint32)get_theme_font_index(2) == 3) {
            result = -1.0;
            if ((uint32)shape_text_with_font(buffer_1, 3u, text, 0))
                return *(double *)&menu_pixel_scale * 38.4 * (double)buffer_1[240] * 0.0009765625;
        } else {
            return -1.0;
        }
    }
    return result;
}

// Turns text with colour tags into glyph numbers, colours and total width.
int64 shape_text_with_font(int64 text, uint32 theme_font_index, int64 text_2, int64 shifted_accent_color) {
    int shifted_accent_color_2, shifted_accent_color_3, value_3, value_4, value_5, j, starts, value_11, value_12, value_16;
    int64 value_1, i, result, value_8, value_9, text_3, value_15, text_4, value_17;
    uint32 value_2, value_13, value_14;
    bool value_6;
    int value_7;
    uint8 value_10;
    uint8 *tags_to_html;
    uint8 *tags_to_html_2;
    uint8 *tags_to_html_3;
    uint8 *pointer_1;
    uint8 buffer_1[264];

    shifted_accent_color_2 = shifted_accent_color;
    tags_to_html = expand_color_tags_to_html((uint8 *)text_2, buffer_1, 0x100u, shifted_accent_color, is_color_tag_text_enabled);
    AT(uint64, text, 960) = 0;
    text_4 = text;
    AT(uint32, text, 968) = 0;
    tags_to_html_2 = tags_to_html;
    shifted_accent_color_3 = shifted_accent_color_2;
    value_17 = 0;
    value_1 = font_glyph_tables + 3724LL * theme_font_index;
    while (2) {
        tags_to_html_3 = tags_to_html_2;
        while (1) {
            value_2 = *tags_to_html_3;
            if (!*tags_to_html_3)
                return 1;
            tags_to_html_2 = tags_to_html_3 + 1;
            if (value_2 != 60)
                break;
            if (*tags_to_html_2 == 47) {
                if (!(uint32)starts_with((int64)(tags_to_html_3 + 1), "/font>"))
                    return 0;
                tags_to_html_3 += 7;
                shifted_accent_color_3 = shifted_accent_color_2;
            } else {
                if (!(uint32)starts_with((int64)(tags_to_html_3 + 1), "font color=\"#"))
                    return 0;
                shifted_accent_color_3 = 0;
                for (i = 0; (uint32)i != 6; ++i) {
                    value_3 = tags_to_html_3[i + 14];
                    value_4 = value_3 - 48;
                    if ((uint32)(value_3 - 48) >= 0xA) {
                        value_5 = value_3 | 0x20;
                        if ((uint32)(value_5 - 97) > 5)
                            return 0;
                        value_4 = value_5 - 87;
                    }
                    shifted_accent_color_3 = value_4 | (16 * shifted_accent_color_3);
                }
                result = 0;
                if (tags_to_html_3[20] != 34)
                    return result;
                value_6 = tags_to_html_3[21] == 62;
                tags_to_html_3 += 22;
                if (!value_6)
                    return result;
            }
        }
        if (value_2 != 38) {
            if ((uint8)value_2 >= 0xC0u) {
                result = 0;
                if ((uint8)value_2 > 0xEFu)
                    return result;
                value_7 = (uint8)value_2 < 0xE0u;
                value_8 = (uint32)(2 - value_7);
                value_9 = 0;
                tags_to_html_2 += value_8;
                for (j = value_2 & ((16 * value_7) | 0xF);; j = (value_2 << 6) | value_10 & 0x3F) {
                    value_2 = j;
                    if ((uint32)value_8 == (uint32)value_9)
                        break;
                    value_10 = tags_to_html_3[value_9 + 1];
                    if ((value_10 & 0xC0) != 0x80)
                        return result;
                    ++value_9;
                }
            }
            if (value_2 == 160) {
                result = 0;
                if ((uint32)value_17 == 160)
                    return result;
                goto LABEL_52;
            }
            goto LABEL_37;
        }
        if ((uint32)starts_with((int64)(tags_to_html_3 + 1), "amp;")) {
            tags_to_html_2 = tags_to_html_3 + 5;
            value_16 = 6;
            goto LABEL_32;
        }
        if (!(uint32)starts_with((int64)(tags_to_html_3 + 1), "lt;")) {
            starts = starts_with((int64)(tags_to_html_3 + 1), "gt;");
            pointer_1 = tags_to_html_3 + 4;
            if (starts)
                tags_to_html_2 = pointer_1;
            value_2 = 62;
            if (!starts)
                value_2 = 38;
        LABEL_37:
            LOW32(result) = value_2 - 32;
            if (value_2 - 32 < 0x5F)
                goto LABEL_47;
            value_11 = 171;
            value_12 = 0;
            while (value_12 < value_11) {
                value_13 = (uint32)(value_11 + value_12) >> 1;
                value_14 = value_13 + 1;
                if (value_2 <= *(uint16 *)((char *)flash_ui_data_2c4440 + ((value_11 + value_12) & 0xFFFFFFFE)))
                    value_14 = value_12;
                else
                    value_13 = value_11;
                value_12 = value_14;
                value_11 = value_13;
            }
            result = 0;
            if (value_12 <= 170 && value_2 == flash_ui_data_2c4440[value_12]) {
                LOW32(result) = value_12 + 95;
                goto LABEL_47;
            }
            return result;
        }
        tags_to_html_2 = tags_to_html_3 + 4;
        value_16 = 28;
    LABEL_32:
        LOW32(result) = value_16;
    LABEL_47:
        if ((uint32)value_17 != 160) {
            if ((uint32)result) {
                if (!*(uint16 *)(value_1 + 14LL * (uint32)result + 2))
                    return 0;
            } else {
                LOW32(result) = 0;
            }
        LABEL_52:
            text_3 = text_4;
            AT(uint32, text_4, 960) += *(uint16 *)(value_1 + 14LL * (uint32)result + 4);
            *(uint32 *)(text_3 + 4LL * (int)value_17 + 320) = shifted_accent_color_3;
            value_15 = AT(int, text_3, 964);
            AT(uint32, text_3, 964) = value_15 + 1;
            value_17 = (uint32)(value_15 + 1);
            *(uint16 *)(text_3 + 2 * value_15) = result;
            continue;
        }
        return 0;
    }
}

// Returns a field's textWidth or zero.
double read_text_width(int64 row_alpha, int64 text) {
    double result;

    result = 0.0;
    if ((uint32)get_flash_member(row_alpha, text, "textWidth", 0x92000010A8LL)) {
        if ((*(uint64 *)0x92000010C0) == 5)
            return (*(uint64 *)0x92000010C8);
    }
    return result;
}

// Jumps to the routine that sets a text field.
int64 set_text_field_thunk(int64 row_alpha, int64 row_label_object, int64 text, double amount_1, double amount_2, double amount_3,
                           double amount_4) {
    int64 result;

    set_text_field(row_alpha, row_label_object, (uint8 *)text, amount_1, amount_2, amount_3, amount_4);
    return result;
}

// Returns a game object's string pointer and length if valid.
int64 read_game_text_line(int64 arg_1, uint64 *pointer_1) {
    uint32 value_1, value_3;
    int64 value_2;

    value_1 = 0;
    if ((uint32)is_valid_pointer(arg_1)) {
        value_2 = AT(uint64, arg_1, 216);
        value_3 = AT(uint32, arg_1, 224);
        if ((*(uint64 *)arg_1 == GAME_A7E1258 || *(uint64 *)arg_1 == GAME_A7E1AD8) && value_3 - 401 >= 0xFFFFFE70) {
            if ((uint32)is_valid_pointer(value_2)) {
                value_1 = value_3;
                *pointer_1 = value_2;
            }
        }
    }
    return value_1;
}

// Sets a typed property using the captions block's value slot.
int64 set_caption_member(int64 arg_1, int64 row_label_object, int64 text, int64 arg_2, int64 text_2) {
    return set_flash_member_typed(arg_1, row_label_object, text, arg_2, text_2, (*(uint64 *)0x9200000800) + 16664LL);
}

// Sets a numeric property of a caption object.
int64 set_caption_number(int64 arg_1, int64 row_label_object, int64 text, double amount_1) {
    return set_caption_member(arg_1, row_label_object, text, 5, *(int64 *)&amount_1);
}

// Places a text box, sets its HTML and shows it.
int64 set_caption_text_box(int64 arg_1, int64 row_label_object, int64 text, double amount_1, double amount_2, double amount_3) {
    set_caption_number(arg_1, row_label_object, "x", amount_1);
    set_caption_number(arg_1, row_label_object, "y", amount_2);
    set_caption_number(arg_1, row_label_object, "width", amount_3);
    set_caption_number(arg_1, row_label_object, "height", 60.0);
    set_caption_member(arg_1, row_label_object, "htmlText", 6, text);
    return set_caption_member(arg_1, row_label_object, "visible", 2, 1);
}

extern _UNKNOWN loc_1D;

// Reads a game text object's layout numbers, converting from twips.
int64 read_text_line_metrics(int64 arg_1, int64 text) {
    int64 value_1, value_4, value_5;
    uint32 value_2;
    uint64 value_3;
    int value_6, value_7, value_8;
    float amount_1, amount_2;

    if ((uint32)is_valid_pointer(arg_1))
        value_1 = AT(uint64, arg_1, 72);
    else
        value_1 = 0;
    value_2 = 0;
    if ((uint32)is_valid_pointer(value_1) && (value_3 = value_1 & 0xFFF, value_3 >= 0x30) &&
        (value_4 = *(uint64 *)((char *)&loc_1D + (value_1 & 0xFFFFFFFFFFFFF000LL) + 3), (uint32)is_valid_pointer(value_4))) {
        value_5 = *(uint64 *)(value_4 + 8LL * ((uint16)(value_3 - 48) / 0x48u) + 40);
    } else {
        value_5 = 0;
    }
    if ((uint32)is_valid_pointer(value_5)) {
        value_6 = AT(uint32, value_5, 20);
        value_7 = AT(uint32, value_5, 32);
        value_8 = AT(uint32, value_5, 36);
        amount_1 = AT(float, value_5, 28) / 20.0;
        amount_2 = AT(float, value_5, 44) / 20.0;
        *(uint32 *)text = AT(uint32, value_5, 16);
        AT(uint32, text, 4) = value_6;
        AT(float, text, 8) = amount_1;
        AT(uint32, text, 12) = value_7;
        AT(uint32, text, 16) = value_8;
        AT(float, text, 20) = amount_2;
        return 1;
    }
    return value_2;
}

// ============================================================================
//  Shapes And Lines
// ============================================================================

// Returns a cleared drawing layer shape, creating it at the right depth if needed.
uint64 *get_effect_shape_layer(int64 arg_1, uint32 arg_2) {
    uint32 selected_theme_id;
    int kind_need_layer, kind_need_layer_2, kind_need_layer_3;
    int64 row_alpha, value_1, text, value_2, value_4, value_5, value_6, value_7, row_alpha_2;
    double flash_number;
    int128 wide_1, wide_2, wide_3, wide_4;
    Vec256 vector_1, vector_2;
    uint64 *pointer_1;
    uint64 *value_3;
    uint8 buffer_1[48];
    uint64 *pointer_2;
    uint64 *pointer_3;

    row_alpha_2 = arg_1;
    if (!(*(uint64 *)0x9200000800))
        return 0;
    pointer_1 = (uint64 *)((*(uint64 *)0x9200000800) + 31744LL);
    if ((*(uint64 *)0x9200000800) == -31744 || *pointer_1 != 0x52554C4258464748LL)
        return 0;
    selected_theme_id = get_selected_theme_id();
    kind_need_layer = does_page_kind_need_layer(selected_theme_id);
    row_alpha = row_alpha_2;
    value_1 = 0;
    value_4 = 0x92000014F8LL;
    pointer_2 = pointer_1 + 88;
    pointer_3 = pointer_1 + 100;
    text = (int64)(pointer_1 + 88);
    value_6 = 0x9200001018LL;
    value_2 = (int64)&pointer_1[6 * arg_2 + 88];
    value_7 = 48LL * arg_2;
    value_5 = value_2;
    while (value_1 != 12 && !AT(uint32, value_2, 24) && kind_need_layer) {
        if (!AT(uint32, text, 24)) {
            kind_need_layer_2 = kind_need_layer;
            clear_flash_value(text);
            if (!(uint8)game_214F9B0(row_alpha, &pointer_2[value_1], "flash.display.Shape", 0, 0, 0))
                return 0;
            vector_2 = block_245140;
            wide_4 = 0u;
            if ((uint8)game_21516D0(row_alpha, (*(uint64 *)0x9200001038), &vector_2, "getChildIndex", value_4, 1))
                flash_number = get_flash_number(&vector_2);
            else
                flash_number = 0.0;
            wide_1 = *(uint128 *)text;
            wide_2 = AT(uint128, text, 32);
            *(uint128 *)vector_1.m256_f32 = AT(uint128, text, 16);
            *(uint128 *)&vector_1.m256_f32[4] = wide_2;
            wide_3 = wide_1;
            set_flash_number(buffer_1, flash_number);
            invoke_flash_method(row_alpha_2, value_6, "addChildAt", &wide_3, 2u);
            clear_flash_value(text + 96);
            row_alpha = row_alpha_2;
            get_flash_member(row_alpha_2, text, "graphics", text + 96);
            kind_need_layer = kind_need_layer_2;
            value_2 = value_5;
        }
        text += 48;
        value_1 += 6;
    }
    if (!LOW32(pointer_3[(uint64)value_7 / 8 + 3]))
        return 0;
    value_3 = &pointer_3[(uint64)value_7 / 8];
    kind_need_layer_3 = kind_need_layer;
    invoke_flash_method(row_alpha, (int64)&pointer_3[(uint64)value_7 / 8], "clear", 0, 0);
    if (!kind_need_layer_3)
        return 0;
    return value_3;
}

// Calls beginFill with a colour and alpha.
int64 begin_shape_fill(int64 row_alpha, int64 effect_shape_layer, uint32 shifted_accent_color, double amount_1) {
    double amount_2;
    uint8 buffer_1[48];
    uint8 buffer_2[48];

    amount_2 = amount_1;
    set_flash_number(buffer_1, (double)shifted_accent_color);
    set_flash_number(buffer_2, amount_2);
    return invoke_flash_method(row_alpha, effect_shape_layer, "beginFill", buffer_1, 2u);
}

// Calls drawRect on a shape.
int64 add_rect_to_shape(int64 row_alpha, int64 arg_1, double amount_1, double amount_2, double amount_3, double amount_4) {
    double amount_5, amount_6, amount_7;
    uint8 buffer_1[48];
    uint8 buffer_2[48];
    uint8 buffer_3[48];
    uint8 buffer_4[48];

    amount_5 = amount_4;
    amount_6 = amount_3;
    amount_7 = amount_2;
    set_flash_number(buffer_1, amount_1);
    set_flash_number(buffer_2, amount_7);
    set_flash_number(buffer_3, amount_6);
    set_flash_number(buffer_4, amount_5);
    return invoke_flash_method(row_alpha, arg_1, "drawRect", buffer_1, 4u);
}

// Draws a circle and ends the fill.
int64 draw_filled_circle(int64 row_alpha, int64 effect_shape_layer, double theme_opacity, double row_alpha_2, double sine, double amount_1,
                         int64 shifted_accent_color) {
    begin_shape_fill(row_alpha, effect_shape_layer, shifted_accent_color, theme_opacity);
    add_circle_to_shape(row_alpha, effect_shape_layer, row_alpha_2, sine, amount_1);
    return invoke_flash_method(row_alpha, effect_shape_layer, "endFill", 0, 0);
}

// Calls drawCircle on a shape.
int64 add_circle_to_shape(int64 row_alpha, int64 effect_shape_layer, double amount_1, double amount_2, double amount_3) {
    double amount_4, amount_5;
    uint8 buffer_1[48];
    uint8 buffer_2[48];
    uint8 buffer_3[56];

    amount_4 = amount_3;
    amount_5 = amount_2;
    set_flash_number(buffer_1, amount_1);
    set_flash_number(buffer_2, amount_5);
    set_flash_number(buffer_3, amount_4);
    return invoke_flash_method(row_alpha, effect_shape_layer, "drawCircle", buffer_1, 3u);
}

// Draws an ellipse centred on a point and ends the fill.
int64 draw_filled_ellipse(int64 row_alpha, int64 effect_shape_layer, double amount_1, double row_alpha_2, double sine, double amount_2,
                          double amount_3, int64 shifted_accent_color) {
    double sine_2, row_alpha_3, amount_4, amount_5;
    uint8 buffer_1[48];
    uint8 buffer_2[48];
    uint8 buffer_3[48];
    uint8 buffer_4[56];

    amount_4 = amount_3;
    amount_5 = amount_2;
    sine_2 = sine;
    row_alpha_3 = row_alpha_2;
    begin_shape_fill(row_alpha, effect_shape_layer, shifted_accent_color, amount_1);
    set_flash_number(buffer_1, row_alpha_2 - 0.5 * amount_2);
    set_flash_number(buffer_2, sine_2 - 0.5 * amount_4);
    set_flash_number(buffer_3, amount_5);
    set_flash_number(buffer_4, amount_4);
    invoke_flash_method(row_alpha, effect_shape_layer, "drawEllipse", buffer_1, 4u);
    return invoke_flash_method(row_alpha, effect_shape_layer, "endFill", 0, 0);
}

// Calls lineStyle with thickness, colour and alpha, or clears it.
int64 set_line_style(int64 row_alpha, int64 effect_shape_layer, double amount_1, double theme_opacity, int64 shifted_accent_color) {
    uint32 shifted_accent_color_2;
    double theme_opacity_2, amount_2;
    uint8 buffer_1[48];
    uint8 buffer_2[48];
    uint8 buffer_3[48];

    theme_opacity_2 = theme_opacity;
    shifted_accent_color_2 = shifted_accent_color;
    amount_2 = amount_1;
    set_flash_number(buffer_1, amount_1);
    set_flash_number(buffer_2, (double)shifted_accent_color_2);
    set_flash_number(buffer_3, theme_opacity_2);
    return invoke_flash_method(row_alpha, effect_shape_layer, "lineStyle", buffer_1, 3 * (uint32)(amount_2 > 0.0));
}

// Draws a line from one point to another.
int64 draw_line(int64 row_alpha, int64 effect_shape_layer, double row_alpha_2, double amount_1, double row_alpha_3, double amount_2) {
    double amount_3, row_alpha_4, amount_4;
    uint8 buffer_1[48];
    uint8 buffer_2[48];

    amount_3 = amount_2;
    row_alpha_4 = row_alpha_3;
    amount_4 = amount_1;
    set_flash_number(buffer_1, row_alpha_2);
    set_flash_number(buffer_2, amount_4);
    invoke_flash_method(row_alpha, effect_shape_layer, "moveTo", buffer_1, 2u);
    set_flash_number(buffer_1, row_alpha_4);
    set_flash_number(buffer_2, amount_3);
    return invoke_flash_method(row_alpha, effect_shape_layer, "lineTo", buffer_1, 2u);
}

// Fills a rectangle in a colour.
int64 draw_filled_rect(int64 row_alpha, int64 effect_shape_layer, uint32 shifted_accent_color, double amount_1, double amount_2,
                       double amount_3, double amount_4, double amount_5) {
    double amount_6, amount_7, amount_8, amount_9, amount_10;
    uint8 buffer_1[48];
    uint8 buffer_2[48];
    uint8 buffer_3[48];
    uint8 buffer_4[56];

    amount_10 = amount_1;
    amount_6 = amount_5;
    amount_7 = amount_4;
    amount_8 = amount_3;
    amount_9 = amount_2;
    set_flash_number(buffer_1, (double)shifted_accent_color);
    set_flash_number(buffer_2, amount_10);
    invoke_flash_method(row_alpha, effect_shape_layer, "beginFill", buffer_1, 2u);
    set_flash_number(buffer_1, amount_9);
    set_flash_number(buffer_2, amount_8);
    set_flash_number(buffer_3, amount_7);
    set_flash_number(buffer_4, amount_6);
    invoke_flash_method(row_alpha, effect_shape_layer, "drawRect", buffer_1, 4u);
    return invoke_flash_method(row_alpha, effect_shape_layer, "endFill", 0, 0);
}

// Creates a shape above a given child if it does not exist and gets its graphics.
int64 ensure_shape_layer(int64 row_alpha, double *pointer_1, int64 text, int64 arg_1) {
    uint32 value_1;
    char value_2;
    int128 flash_number, wide_1, wide_2;
    Vec256 vector_1;
    uint128 buffer_1[3];
    uint8 buffer_2[56];

    if (is_flash_object_valid(text)) {
        return 1;
    } else {
        vector_1 = block_245140;
        wide_2 = 0u;
        value_2 = game_21516D0(row_alpha, (*(uint64 *)0x9200001038), &vector_1, "getChildIndex", arg_1, 1);
        value_1 = 0;
        if (value_2 && (uint32)create_flash_object(row_alpha, pointer_1, "flash.display.Shape")) {
            flash_number = *(uint128 *)pointer_1;
            wide_1 = *((uint128 *)pointer_1 + 2);
            buffer_1[1] = *((uint128 *)pointer_1 + 1);
            buffer_1[2] = wide_1;
            buffer_1[0] = flash_number;
            *(double *)&flash_number = get_flash_number(&vector_1);
            set_flash_number(buffer_2, *(double *)&flash_number + 1.0);
            invoke_flash_method(row_alpha, 0x9200001018LL, "addChildAt", buffer_1, 2u);
            return (uint32)get_flash_member(row_alpha, pointer_1, "graphics", text);
        }
    }
    return value_1;
}

// Draws a rectangle with fully rounded ends.
int64 draw_pill(double row_alpha, double amount_1, double shifted_accent_color, double shifted_accent_color_2,
                double shifted_accent_color_3, int64 row_alpha_2, int64 effect_shape_layer, int64 shifted_accent_color_4) {
    return draw_filled_round_rect(row_alpha_2, effect_shape_layer, row_alpha, amount_1, shifted_accent_color, shifted_accent_color_2,
                                  shifted_accent_color_3, min_double(shifted_accent_color_2, shifted_accent_color_3) * 0.5,
                                  shifted_accent_color_4);
}

// Builds the eight corner points of a box and fills them.
int64 fill_rounded_shape(int64 arg_1, int64 effect_shape_layer, uint32 sample_theme_gradient_2, double amount_1, double amount_2,
                         double amount_3, double amount_4, double amount_5, double corner_radius, double corner_radius_2) {
    double theme_opacity;
    uint8 buffer_1[152];

    theme_opacity = amount_1;
    build_cut_corner_points(buffer_1, amount_2, amount_3, amount_4, amount_5, corner_radius, corner_radius_2);
    return fill_polygon(arg_1, effect_shape_layer, theme_opacity, sample_theme_gradient_2, buffer_1, 8u);
}

// Computes the eight corner points of a box with cut corners.
int64 build_cut_corner_points(int64 text, double amount_1, double amount_2, double amount_3, double amount_4, double amount_5,
                              double amount_6) {
    double amount_7, amount_8;
    int64 result;
    double buffer_1[19];

    amount_7 = amount_1 + amount_3;
    amount_8 = amount_2 + amount_4;
    result = 0;
    buffer_1[0] = amount_1 + amount_5;
    buffer_1[1] = amount_2;
    buffer_1[2] = amount_7 - amount_5;
    buffer_1[3] = amount_2;
    buffer_1[4] = amount_7;
    buffer_1[5] = amount_2 + amount_5;
    buffer_1[6] = amount_7;
    buffer_1[7] = amount_8 - amount_6;
    buffer_1[8] = amount_7 - amount_6;
    buffer_1[9] = amount_8;
    buffer_1[10] = amount_1 + amount_6;
    buffer_1[11] = amount_8;
    buffer_1[12] = amount_1;
    buffer_1[13] = amount_8 - amount_6;
    buffer_1[14] = amount_1;
    buffer_1[15] = amount_2 + amount_5;
    buffer_1[16] = amount_1 + amount_5;
    buffer_1[17] = amount_2;
    while (result != 18) {
        *(double *)(text + 8 * result) = buffer_1[result];
        ++result;
    }
    return result;
}

// Fills a polygon in a colour.
int64 fill_polygon(int64 row_alpha, int64 effect_shape_layer, double theme_opacity, int64 arg_1, int64 text, uint32 arg_2) {
    double theme_opacity_2;
    uint8 buffer_1[48];
    uint8 buffer_2[48];

    theme_opacity_2 = theme_opacity;
    set_flash_number(buffer_1, (double)(uint32)arg_1);
    set_flash_number(buffer_2, theme_opacity_2);
    invoke_flash_method(row_alpha, effect_shape_layer, "beginFill", buffer_1, 2u);
    trace_polygon(row_alpha, effect_shape_layer, text, arg_2);
    return invoke_flash_method(row_alpha, effect_shape_layer, "endFill", 0, 0);
}

// Moves to the first point and draws lines to the others.
int64 trace_polygon(int64 row_alpha, int64 effect_shape_layer, int64 text, int arg_1) {
    int64 value_1, result, value_2, effect_shape_layer_2;
    char *text_2;
    uint8 buffer_1[48];
    uint8 buffer_2[48];

    value_1 = 0;
    effect_shape_layer_2 = effect_shape_layer;
    result = (uint32)(arg_1 >> 31);
    value_2 = 16LL * (arg_1 & (uint32) ~(uint32)result);
    while (value_2 != value_1) {
        set_flash_number(buffer_1, AT(double, text, value_1));
        set_flash_number(buffer_2, *(double *)(text + value_1 + 8));
        text_2 = "lineTo";
        if (!value_1)
            text_2 = "moveTo";
        result = invoke_flash_method(row_alpha, effect_shape_layer_2, text_2, buffer_1, 2u);
        value_1 += 16;
    }
    return result;
}

// Fills a rounded rectangle in a colour.
int64 draw_filled_round_rect(int64 row_alpha, int64 effect_shape_layer, double amount_1, double amount_2, double amount_3, double amount_4,
                             double amount_5, double amount_6, int64 shifted_accent_color) {
    double amount_7, amount_8, amount_9, amount_10, amount_11, amount_12;
    uint8 buffer_1[48];
    uint8 buffer_2[56];

    amount_12 = amount_1;
    amount_11 = amount_6;
    amount_7 = amount_5;
    amount_8 = amount_4;
    amount_9 = amount_3;
    amount_10 = amount_2;
    set_flash_number(buffer_1, (double)(uint32)shifted_accent_color);
    set_flash_number(buffer_2, amount_12);
    invoke_flash_method(row_alpha, effect_shape_layer, "beginFill", buffer_1, 2u);
    add_round_rect_to_shape(row_alpha, effect_shape_layer, amount_10, amount_9, amount_8, amount_7, amount_11 + amount_11);
    return invoke_flash_method(row_alpha, effect_shape_layer, "endFill", 0, 0);
}

// Calls drawRoundRect on a shape.
int64 add_round_rect_to_shape(int64 row_alpha, int64 effect_shape_layer, double amount_1, double amount_2, double amount_3, double amount_4,
                              double amount_5) {
    double amount_6, amount_7, amount_8, amount_9;
    uint8 buffer_1[48];
    uint8 buffer_2[48];
    uint8 buffer_3[48];
    uint8 buffer_4[48];
    uint8 buffer_5[48];
    uint8 buffer_6[56];

    amount_9 = amount_5;
    amount_6 = amount_4;
    amount_7 = amount_3;
    amount_8 = amount_2;
    set_flash_number(buffer_1, amount_1);
    set_flash_number(buffer_2, amount_8);
    set_flash_number(buffer_3, amount_7);
    set_flash_number(buffer_4, amount_6);
    set_flash_number(buffer_5, amount_9);
    set_flash_number(buffer_6, amount_9);
    return invoke_flash_method(row_alpha, effect_shape_layer, "drawRoundRect", buffer_1, 6u);
}

// Says whether a recorded rectangle was updated in the last frames.
int64 is_tracked_rect_fresh(int arg_1) {
    int64 result;
    uint32 current_tracked_rect_max_age;

    result = 0;
    if (*((float *)&tracked_widget_rects + 4 * arg_1) > 0.0) {
        if (arg_1 >= 50)
            current_tracked_rect_max_age = 2;
        else
            current_tracked_rect_max_age = tracked_rect_max_age;
        return menu_frame_counter - *((uint32 *)&tracked_widget_rects + arg_1 + 260) <= current_tracked_rect_max_age;
    }
    return result;
}

// Stores a rectangle and the current frame for a tracked item.
int64 store_tracked_rect(uint32 arg_1, vec_f4 vector_1_in, vec_f4 vector_2_in, vec_f4 vector_3_in, vec_f4 vector_4_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4 = {.f4 = vector_4_in};
    int64 result;
    Vec256 vector_5;

    result = arg_1;
    *(Vec128 *)vector_5.m256_f32 = v_unpcklpd(vector_3, vector_4);
    *(Vec128 *)&vector_5.m256_f32[4] = v_unpcklpd(vector_1, vector_2);
    *((Vec128 *)&tracked_widget_rects + arg_1 + 50) = v256_cvtpd2ps(vector_5);
    *((uint32 *)&tracked_widget_rects + arg_1 + 310) = menu_frame_counter;
    return result;
}

// Fills a list of circles with one colour and alpha.
int64 draw_dot_batch(int64 row_alpha, int64 effect_shape_layer, int64 text, int64 text_2, int arg_1, uint32 light_accent_color,
                     double amount_1, double amount_2) {
    int64 i;

    call_shape_method(row_alpha, effect_shape_layer, "beginFill", 2u, (double)light_accent_color, amount_2, 0.0);
    for (i = 0; arg_1 != i; ++i)
        call_shape_method(row_alpha, effect_shape_layer, "drawCircle", 3u, *(double *)(text + 8 * i), *(double *)(text_2 + 8 * i),
                          amount_1);
    return call_shape_method(row_alpha, effect_shape_layer, "endFill", 0, 0.0, 0.0, 0.0);
}

// Creates a shape with graphics and adds it to a parent.
int64 create_shape_layer(int64 row_alpha, int64 arg_1, int64 text, int64 text_2) {
    int64 value_1;

    LOW32(value_1) = 0;
    if ((uint32)create_flash_object(row_alpha, text, "flash.display.Shape") &&
        (uint32)get_flash_member(row_alpha, text, "graphics", text_2))
        return (uint32)invoke_flash_method(row_alpha, arg_1, "addChild", text, 1u) != 0;
    return (uint32)value_1;
}

// Fills a circle on a shape.
int64 draw_overlay_circle(int64 row_alpha, int64 arg_1, double amount_1, double amount_2, double amount_3, double amount_4, int64 arg_2) {
    double amount_5, amount_6, amount_7, amount_8;
    uint8 buffer_1[48];
    uint8 buffer_2[48];
    uint8 buffer_3[48];

    amount_8 = amount_1;
    amount_5 = amount_4;
    amount_6 = amount_3;
    amount_7 = amount_2;
    set_flash_number(buffer_1, (double)(int)arg_2);
    set_flash_number(buffer_2, amount_8);
    invoke_flash_method(row_alpha, arg_1, "beginFill", buffer_1, 2u);
    set_flash_number(buffer_1, amount_7);
    set_flash_number(buffer_2, amount_6);
    set_flash_number(buffer_3, amount_5);
    invoke_flash_method(row_alpha, arg_1, "drawCircle", buffer_1, 3u);
    return invoke_flash_method(row_alpha, arg_1, "endFill", 0, 0);
}

// ============================================================================
//  Buttons And Glyphs
// ============================================================================

// Creates the controller button icon objects from the game's input icon classes. Careful: this C does not know
// where the original gets ymm0 from; the ELF uses the exact code.
int64 create_button_glyphs(int64 row_alpha) {
    double amount_1;
    Vec256 vector_1;
    int64 current_button_glyph_objects, value_1, i, value_2;
    char current_button_glyph_load_state;
    Vec256 vector_2;
    uint32 *pointer_1;
    uint32 *pointer_2;
    const char *text_2;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    current_button_glyph_objects = button_glyph_objects;
    if (button_glyph_objects == (*(uint64 *)0x9200001008)) {
        if (button_glyph_load_state > 0)
            return 1;
        if (menu_frame_counter - button_glyph_retry_at < 0)
            return 0;
    } else {
        memset(&button_glyph_objects, 0, 0x1070u);
        flash_ui_int_30c165 = -1;
        long_30c169 = -1;
        flash_ui_short_30c171 = -1;
        button_glyph_used_slots = (Vec256)v256_pcmpeqd(vector_1, vector_1);
        flash_ui_block_30d158 = button_glyph_used_slots;
        amount_1 = NAN;
        button_glyph_objects[0] = (*(uint64 *)0x9200001008);
        vector_2 = block_2450c0;
        value_2 = 0;
        text_2 = "lnHkGlyphs";
        clear_flash_value(&flash_ui_data_30c1a8);
        if (!current_button_glyph_objects &&
            (uint8)game_21516D0(row_alpha, (*(uint64 *)0x9200001038), &flash_ui_data_30c1a8, "getChildByName", &vector_2, 1) &&
            (flash_ui_int_30c1c0 & 0x3F) == 0xA)
            invoke_flash_method(row_alpha, 0x9200001018LL, "removeChild", &flash_ui_data_30c1a8, 1u);
        clear_flash_value(&button_glyph_container);
        if ((uint8)game_214F9B0(row_alpha, &button_glyph_container, "flash.display.Sprite", 0, 0, 0)) {
            set_flash_property(row_alpha, &button_glyph_container, "name", 6u, "lnHkGlyphs");
            invoke_flash_method(row_alpha, 0x9200001018LL, "addChild", &button_glyph_container, 1u);
        } else {
            int_30c190 = 0;
        }
    }
    if (!int_30c190) {
        button_glyph_load_state = -1;
        button_glyph_retry_at = menu_frame_counter + 300;
        return 0;
    }
    pointer_1 = &flash_ui_data_30c478;
    button_glyph_load_state = 1;
    value_1 = 4;
    while (value_1-- != 0) {
        if (*(pointer_1 - 162) || (uint32)create_button_icon(row_alpha, (int64)(pointer_1 - 168), 25)) {
            if (!pointer_1[6])
                create_flash_text_field(row_alpha, &button_glyph_container, pointer_1, 0x92000010A8LL);
        } else {
            button_glyph_load_state = -1;
        }
        pointer_1 += 12;
    }
    pointer_2 = &flash_ui_data_30c298;
    for (i = 0; i != 10; ++i) {
        if (!pointer_2[6] && !(uint32)create_button_icon(row_alpha, pointer_2, flash_ui_data_2c43d2[i]))
            button_glyph_load_state = -1;
        pointer_2 += 12;
    }
    current_button_glyph_load_state = button_glyph_load_state;
    if (button_glyph_load_state < 0) {
        button_glyph_retry_at = menu_frame_counter + 300;
        write_log_line("hotkey glyphs: input_icons classes missing, text", amount_1);
        current_button_glyph_load_state = button_glyph_load_state;
    }
    return current_button_glyph_load_state > 0;
}

// Creates one controller button icon of the game and adds it to a parent.
int64 create_button_icon(int64 row_alpha, int64 text, int arg_1) {
    uint32 value_1;
    uint8 *append_string_2;
    uint8 buffer_1[80];

    append_string_2 = append_string(buffer_1, "platform_ps5.input_icons.Main_Button_");
    append_number(append_string_2, arg_1);
    clear_flash_value(text);
    value_1 = 0;
    if ((uint8)game_214F9B0(row_alpha, text, buffer_1, 0, 0, 0)) {
        set_flash_property(row_alpha, text, "visible", 2u, 0);
        return (uint32)invoke_flash_method(row_alpha, &button_glyph_container, "addChild", text, 1u);
    }
    return value_1;
}

// ============================================================================
//  Draw Cache
// ============================================================================

// Empties the cached draw call table and its per object hashes.
int64 clear_draw_cache(void) {
    int64 value_1, value_3, result;
    int value_2, value_4;
    uint32 *current_draw_cache_hash_table;

    current_draw_cache_hash_table = (uint32 *)draw_cache_hash_table;
    value_1 = 0x4000;
    value_2 = 0;
    value_3 = 0;
    while (value_1) {
        *current_draw_cache_hash_table++ = 0;
        --value_1;
    }
    result = 32LL * (draw_cache_entry_count & (uint32) ~(draw_cache_entry_count >> 31));
    while (result != value_3) {
        *(uint64 *)&draw_cache_entries[value_3 + 8] = 0;
        value_4 = draw_cache_entries[value_3 + 28];
        value_3 += 32;
        value_2 |= value_4;
    }
    if (!value_2)
        draw_cache_entry_count = 0;
    return result;
}

// Sends clear to cached shapes that were not drawn.
int64 clear_unused_cached_shapes(void) {
    int64 result, i;
    uint8 *pointer_1;

    result = (uint32)draw_cache_entry_count;
    pointer_1 = &flash_ui_data_30d5bf;
    for (i = 0; i < (int)result; ++i) {
        if (*pointer_1) {
            *pointer_1 = 0;
            *(uint64 *)(pointer_1 - 23) = 1;
            game_21516D0(draw_cache_owner, *(uint64 *)(pointer_1 - 31), 0, "clear", 0, 0);
            result = (uint32)draw_cache_entry_count;
        }
        pointer_1 += 32;
    }
    return result;
}

// Resets per frame hashes and remembers which shapes were used last.
int64 begin_draw_cache_frame() {
    int64 value_1, value_2, value_3, value_4, result;

    is_draw_cache_frame_open = 0;
    value_1 = 0;
    value_2 = 32LL * (draw_cache_entry_count & (uint32) ~(draw_cache_entry_count >> 31));
    while (value_2 != value_1) {
        if (draw_cache_entries[value_1 + 28])
            value_3 = 0;
        else
            value_3 = *(uint64 *)&draw_cache_entries[value_1 + 8];
        *(uint64 *)&draw_cache_entries[value_1 + 8] = value_3;
        value_1 += 32;
    }
    flush_cached_draw_calls();
    value_4 = 0;
    result = 32LL * (draw_cache_entry_count & (uint32) ~(draw_cache_entry_count >> 31));
    while (result != value_4) {
        draw_cache_entries[value_4 + 29] = draw_cache_entries[value_4 + 28];
        value_4 += 32;
    }
    return result;
}

// Mixes two values into a hash.
uint64 hash_draw_command(int64 hash_draw_command_2, int64 arg_1) {
    return (0x9E3779B97F4A7C15LL * (arg_1 ^ hash_draw_command_2)) ^ ((0x9E3779B97F4A7C15LL * (arg_1 ^ hash_draw_command_2)) >> 29);
}

// Replays the stored drawing commands of changed shapes to Flash.
int64 flush_cached_draw_calls() {
    int current_draw_cache_entry_count;
    int64 i, result, value_3, value_4, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13;
    char value_1;
    bool value_2;
    uint32 value_5;
    bool *pointer_1;
    uint8 *text;
    uint8 *pointer_2;
    uint8 buffer_1[384];

    current_draw_cache_entry_count = draw_cache_entry_count;
    pointer_1 = (bool *)&flash_ui_data_30d5bf;
    for (i = 0; i < current_draw_cache_entry_count; ++i) {
        if (!*(pointer_1 - 3))
            goto LABEL_13;
        value_1 = *(pointer_1 - 2);
        if (value_1 || (is_draw_cache_frame_open & 1) == 0) {
            *pointer_1 = 0;
            if (value_1)
                goto LABEL_13;
            value_2 = 0;
        } else {
            value_2 = *(uint64 *)(pointer_1 - 15) == 1 && *(uint64 *)(pointer_1 - 23) != 1;
            *pointer_1 = value_2;
        }
        if (*(uint64 *)(pointer_1 - 15) == *(uint64 *)(pointer_1 - 23)) {
        LABEL_13:
            *(pointer_1 - 1) = 0;
            goto LABEL_14;
        }
        *(pointer_1 - 1) = !value_2;
        if (!value_2) {
            game_21516D0(draw_cache_owner, *(uint64 *)(pointer_1 - 31), 0, "clear", 0, 0);
            current_draw_cache_entry_count = draw_cache_entry_count;
        }
    LABEL_14:
        pointer_1 += 32;
    }
    result = (uint32)draw_cache_used_count;
    value_3 = 0;
    text = buffer_1;
    while ((int)value_3 < (int)result) {
        value_4 = *(uint64 *)(draw_cache_call_list + 8LL * (uint32)value_3);
        value_5 = WORD1(value_4) & 0xF;
        value_6 = 32 * (uint32)(uint8)value_4;
        if (draw_cache_entries[value_6 + 30]) {
            pointer_2 = &draw_cache_entries[value_6];
            if ((int)value_3 >= *((uint32 *)pointer_2 + 6)) {
                value_7 = value_5;
                value_8 = 0;
                value_13 = *(uint64 *)(draw_cache_call_list + 8LL * (uint32)value_3);
                value_11 = value_3;
                value_12 = WORD1(value_4) & 0xF;
                value_9 = draw_cache_call_list + 8LL * (uint32)(value_3 + 1);
                while (value_7 != value_8) {
                    clear_flash_value(text);
                    *((uint32 *)text + 6) = 5;
                    value_10 = *(uint64 *)(value_9 + 8 * value_8++);
                    *((uint64 *)text + 4) = value_10;
                    text += 48;
                }
                text = buffer_1;
                game_21516D0(draw_cache_owner, *(uint64 *)pointer_2, 0, *(&flash_ui_pointer_23f6d0 + BYTE1(value_13)), buffer_1, value_7);
                result = (uint32)draw_cache_used_count;
                LOW32(value_3) = value_11;
                value_5 = value_12;
            }
        }
        value_3 = (uint32)value_3 + value_5 + 1;
    }
    draw_cache_used_count = 0;
    if (!is_draw_cache_frame_open)
        return clear_unused_cached_shapes();
    return result;
}

// Returns one record of the text measurement cache.
int64 get_cache_record(int16 hash_draw_command_2) {
    return long_30d588 + 24LL * (hash_draw_command_2 & 0x3FF);
}

// Finds or picks the hash table slot for a cache key.
uint64 *find_flash_cache_slot(int64 arg_1) {
    uint64 value_1;
    uint64 *result;
    uint64 *pointer_1;

    value_1 = (0x9E3779B97F4A7C15LL * arg_1) >> 52;
    result = (uint64 *)(draw_cache_hash_table + 16 * ((uint32)((0x9E3779B97F4A7C15LL * arg_1) >> 32) >> 20));
    if (*result != arg_1) {
        pointer_1 = (uint64 *)(draw_cache_hash_table + 16 * ((uint32)value_1 ^ 1));
        if (!*pointer_1)
            result = (uint64 *)(draw_cache_hash_table + 16 * ((uint32)value_1 ^ 1));
        if (*pointer_1 == arg_1)
            return (uint64 *)(draw_cache_hash_table + 16 * ((uint32)value_1 ^ 1));
    }
    return result;
}

// Records a property value in the cache table.
int64 *store_cached_property(int64 arg_1, int arg_2, int64 arg_3) {
    int64 *result;

    result = find_flash_cache_slot((16 * arg_1) | arg_2);
    *result = (16 * arg_1) | arg_2;
    result[1] = arg_3;
    return result;
}

// Sets a text field's HTML only when changed and keeps its position and height current.
int64 update_cached_text_field(int64 row_alpha, int64 row_label_object, int64 arg_1, uint8 *text, double amount_1, double amount_2,
                               double amount_3, double amount_4) {
    uint64 i, value_3;
    int64 value_1;
    bool value_2, value_4;
    double set_text_field_2;
    float set_text_field_3, amount_5, amount_6, amount_7, amount_8, amount_9;
    uint8 *pointer_1;

    pointer_1 = text;
    for (i = AT(uint64, row_label_object, 32) ^ AS_UINT64(amount_4 * 8192.0 + amount_2);; i = 0x100000001B3LL * (value_1 ^ i)) {
        value_1 = (uint8)*pointer_1;
        if (!*pointer_1)
            break;
        ++pointer_1;
    }
    value_2 = *(uint64 *)arg_1 != i || i == 0;
    if (value_2) {
        set_text_field_2 = set_text_field(row_alpha, row_label_object, text, amount_1, amount_2, amount_3, amount_4);
        set_text_field_3 = set_text_field_2;
        value_3 = 0;
        value_4 = set_text_field_2 <= 7.006492321624085e-46;
        amount_5 = amount_1;
        AT(float, arg_1, 16) = set_text_field_3;
        amount_6 = amount_3;
        if (!value_4)
            value_3 = i;
        *(uint64 *)arg_1 = value_3;
    } else {
        amount_7 = amount_1;
        amount_8 = amount_7;
        if (AT(float, arg_1, 8) != amount_7)
            set_flash_property(row_alpha, row_label_object, "x", 5u, *(int64 *)&amount_1);
        amount_6 = amount_3;
        if (AT(float, arg_1, 12) != amount_6) {
            amount_9 = amount_3;
            set_flash_property(row_alpha, row_label_object, "y", 5u,
                               COERCE__INT64(amount_3 + (amount_4 - AT(float, arg_1, 16)) * 0.5 + -2.0));
            amount_6 = amount_9;
        }
        amount_5 = amount_8;
    }
    AT(float, arg_1, 8) = amount_5;
    AT(float, arg_1, 12) = amount_6;
    return value_2;
}

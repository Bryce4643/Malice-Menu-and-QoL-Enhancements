// ============================================================================
//  Vehicle Paint
//  Vehicle looks: parts and liveries, paint recipes, number plates and glow
//  lights.
//
//  In this file:
//    Vehicle Parts                                22
//    Paint And Recipes                            9
//    Number Plates                                4
//    Glow And Draw                                19
// ============================================================================

#include "functions.h"

// ============================================================================
//  Vehicle Parts
// ============================================================================

// Returns the fitted part of one slot type.
int64 find_vehicle_part_of_slot(int64 arg_1, int arg_2) {
    int64 value_1, value_3, i, value_4;
    uint32 value_2;

    value_1 = AT(uint64, arg_1, 776);
    value_2 = AT(uint32, arg_1, 772);
    if (value_1 != 0 && value_2 < 0x400) {
        value_3 = value_2;
        for (i = 0; value_3 != i; ++i) {
            value_4 = *(uint64 *)(value_1 + 8 * i);
            if (value_4 && (uint32)get_model_info_type_hash(*(uint64 *)(value_1 + 8 * i)) == arg_2)
                return value_4;
        }
    }
    return 0;
}

// Replaces the part in one slot of a vehicle with another.
int64 fit_vehicle_part(int64 tracked_entity_slot, int64 arg_1, uint32 arg_2) {
    int64 vehicle_model_info, vehicle_part, value_2;
    uint32 value_1;
    int model_info_type_hash;

    vehicle_model_info = find_vehicle_model_info(arg_2);
    value_1 = 0;
    if (vehicle_model_info) {
        if (AT(uint8, vehicle_model_info, 25) == 1) {
            model_info_type_hash = get_model_info_type_hash(vehicle_model_info);
            if (model_info_type_hash != -1507677888) {
                if (model_info_type_hash) {
                    vehicle_part = find_vehicle_part_of_slot(arg_1, model_info_type_hash);
                    if (vehicle_part) {
                        value_2 = AT(uint32, vehicle_part, 28);
                        if ((uint32)value_2 != arg_2) {
                            if (AT(uint32, vehicle_part, 28))
                                call_native_int(NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE, (int128 *)tracked_entity_slot, 3, value_2, 0, 0);
                            goto LABEL_10;
                        }
                    } else if (arg_2) {
                    LABEL_10:
                        call_native_int(NATIVE_ADD_MOD_ITEM_TO_VEHICLE, (int128 *)tracked_entity_slot, 3, arg_2, 0, 0);
                        return 1;
                    }
                }
            }
        }
    }
    return value_1;
}

// Returns the part fitted in a slot, found by its slot hash.
int64 get_vehicle_part_value(int64 entity, int arg_1) {
    int64 value_1, value_2, result, i, value_4, value_5;
    uint32 value_3;

    if (entity && AT(uint8, entity, 48) == 2 && (value_1 = game_A9CB50(AT(uint32, entity, 156))) != 0 &&
        (value_2 = AT(uint64, value_1, 776)) != 0) {
        value_3 = AT(uint32, value_1, 772);
        result = 0;
        if (value_3 > 0x3FF)
            return result;
    } else {
        value_3 = 0;
        value_2 = 0;
    }
    result = 0;
    for (i = 0; value_3 != i; ++i) {
        value_4 = *(uint64 *)(value_2 + 8 * i);
        if (value_4) {
            value_5 = AT(uint64, value_4, 16);
            if (value_5) {
                if (AT(uint32, value_5, 12) == arg_1)
                    return AT(uint32, value_4, 28);
            }
        }
    }
    return result;
}

// Builds the ordered list of 123 part slots, available ones first.
char build_vehicle_part_order(int64 arg_1, int64 arg_2) {
    int64 j, value_1, value_2, vehicle_model_info, i, vehicle_part, value_6;
    int list_vehicle_mod_options_2, model_info_type_hash, value_3;
    uint64 value_4;
    uint8 value_5;
    int128 wide_1;
    uint8 *pointer_1;
    uint8 buffer_1[107];

    if (!is_sticker_split_enabled) {
        value_1 = 0;
        wide_1 = 0u;
        memset(buffer_1, 0, sizeof(buffer_1));
        list_vehicle_mod_options_2 = list_vehicle_mod_options(arg_1, arg_2, 0, 0, 0);
        value_2 = list_vehicle_mod_options_2 & (uint32) ~(list_vehicle_mod_options_2 >> 31);
        while (value_1 != value_2) {
            vehicle_model_info = find_vehicle_model_info(*(uint32 *)(model_entry_table + 8 * value_1));
            model_info_type_hash = get_model_info_type_hash(vehicle_model_info);
            pointer_1 = buffer_1;
            for (i = 0; i != 246; i += 2) {
                if (data_271590[i] == model_info_type_hash && *pointer_1 != 0xFF)
                    ++*pointer_1;
                ++pointer_1;
            }
            ++value_1;
        }
        j = find_vehicle_part_of_slot(arg_2, 1606258253);
        value_3 = 0;
        value_4 = 0;
        value_6 = j;
        while (1) {
            if (value_4 == 123) {
                vehicle_part_order_count = value_3;
                return j;
            }
            if (value_4 != 114)
                break;
            LOW32(j) = is_part_in_slot(0, arg_2);
            if ((uint32)j)
                break;
        LABEL_29:
            ++value_4;
        }
        value_5 = buffer_1[value_4];
        if (value_5 <= 1u) {
            vehicle_part = find_vehicle_part_of_slot(arg_2, data_271590[2 * value_4]);
            if (vehicle_part != 0 || value_5 != 1) {
                if (vehicle_part) {
                    LOW8(j) = HIGH8(data_271590[2 * value_4 + 1]);
                    if ((j & 1) != 0 || value_4 >= 0x6F && value_6 != 0)
                        goto LABEL_28;
                LABEL_27:
                    if ((j & 8) == 0)
                        goto LABEL_29;
                    goto LABEL_28;
                }
                if (value_6 == 0 || value_4 < 0x6F) {
                    LOW8(j) = HIGH8(data_271590[2 * value_4 + 1]);
                    goto LABEL_27;
                }
            }
        }
    LABEL_28:
        j = value_3++;
        vehicle_part_order[j] = value_4;
        goto LABEL_29;
    }
    for (j = 0; j != 123; ++j)
        vehicle_part_order[j] = j;
    vehicle_part_order_count = 123;
    return j;
}

// Collects a vehicle's parts and separates liveries from stickers.
int64 split_liveries_and_stickers(int64 arg_1, int64 arg_2) {
    int value_1, value_4, list_vehicle_mod_options_2, value_12, part_definition, value_25, slots, value_37, value_39, value_40, value_42;
    int64 value_2, recipe_token_entry, value_5, recipe_token_entry_2, paint_color, result, i, value_7, j, list_vehicle_mod_options_3,
        value_10, vehicle_model_info, n, list_vehicle_mod_options_4;
    int64 recipe_token_entry_3, value_14, recipe_token_entry_4, value_15, value_16, value_18, m, value_20, value_21, value_23,
        current_model_entry_table, list_vehicle_mod_options_5, recipe_token_entry_5, value_26;
    int64 jj, value_28, mm, vehicle_model_info_2, value_29, value_30, kk, current_model_entry_table_2, value_31, value_32, value_33,
        vehicle_model_info_3, nn, list_vehicle_mod_options_6;
    int64 list_vehicle_mod_options_7, recipe_token_entry_6, value_35, ii, list_vehicle_mod_options_8, value_38, vehicle_model_info_4, k,
        vehicle_part, value_43, value_44, value_46;
    uint32 value_3, token_paint_data, value_19, classify_part_category_2, value_41, value_45, value_47;
    uint64 value_6, value_8, value_9, value_22, value_24, value_34;
    bool value_11, value_17, value_27, value_36;
    char value_13;
    int part_definition_2;
    char *text_1;
    uint32 *pointer_1;
    uint8 *mod_group_info;

    value_43 = arg_2;
    if (open_menu_page_id <= -2) {
        value_1 = 0;
        if (open_menu_page_id == -2)
            value_2 = 0;
        else
            value_2 = -3LL - open_menu_page_id;
        value_41 = 0;
        value_4 = data_271510[value_2];
        while (1) {
            recipe_token_entry = find_recipe_token_entry(value_4, &value_41);
            value_5 = value_1;
            if (!recipe_token_entry || value_1 >= 2560)
                break;
            recipe_token_entry_2 = recipe_token_entry;
            token_paint_data = get_token_paint_data(recipe_token_entry);
            if (token_paint_data) {
                paint_color = get_paint_color_and_finish(token_paint_data, &value_42);
                ++value_1;
                *(uint64 *)(model_entry_table + 8 * value_5) =
                    ((uint64)(value_42 | ((uint32)(5 * BYTE1(paint_color) + (uint8)paint_color + 2 * WORD1(paint_color)) >> 9)) << 56) |
                    (paint_color << 32) | AT(uint32, recipe_token_entry_2, 28);
            }
        }
        result = model_entry_table;
        for (i = 1; i < value_1; ++i) {
            value_6 = *(uint64 *)(result + 8 * i);
            value_7 = i;
            for (j = i; j-- != 0; value_7 = j) {
                value_8 = *(uint64 *)(result + 8 * j);
                if (value_8 <= value_6)
                    break;
                *(uint64 *)(result + 8 * value_7) = value_8;
            }
            *(uint64 *)(result + 8 * value_7) = value_6;
        }
        livery_sticker_split_count = value_1;
        return result;
    }
    if (open_menu_page_id < 0)
        value_3 = 0;
    else
        value_3 = *(uint32 *)&data_271590[4 * open_menu_page_id];
    value_45 = 0;
    value_47 = value_3;
    if (open_menu_page_id > 110) {
        LOW32(vehicle_part) = is_livery_slot(open_menu_page_id);
        if ((uint32)vehicle_part && selected_livery_slot < 0) {
            for (k = 0; k != 11; ++k)
                vehicle_part_group_counts[k] = 0;
        }
        value_44 = 0;
        value_46 = 0;
        while (1) {
            recipe_token_entry_3 = find_recipe_token_entry(value_3, &value_45);
            if (!recipe_token_entry_3 || (uint32)value_46 > 0x9FF) {
                value_25 = value_46;
                goto LABEL_117;
            }
            value_14 = AT(uint32, recipe_token_entry_3, 28);
            recipe_token_entry_4 = recipe_token_entry_3;
            if (value_3 == -1866137849)
                break;
            if (value_3 == -2063851352) {
                part_definition = find_part_definition(recipe_token_entry_3);
            LABEL_48:
                if (part_definition)
                    goto LABEL_49;
            } else {
            LABEL_49:
                if ((uint32)vehicle_part) {
                    value_15 = 0;
                    if (value_3 == -434568136) {
                        while (value_15 != 168) {
                            value_16 = value_15 + 8;
                            value_17 = *(uint32 *)((char *)&vehicle_paint_data_27a960 + value_15) == (uint32)value_14;
                            value_15 += 8;
                            if (value_17) {
                                text_1 = (char *)&vehicle_paint_data_27a960 + value_16 - 8;
                                goto LABEL_57;
                            }
                        }
                        value_40 = 4;
                    LABEL_61:
                        value_19 = value_40;
                    LABEL_62:
                        if (selected_livery_slot < 0 || value_19 == selected_livery_slot) {
                            vehicle_part_group_counts[value_19] += (uint32)selected_livery_slot >> 31;
                            goto LABEL_65;
                        }
                    } else {
                        do {
                            if (value_15 == 1512) {
                                value_40 = 8;
                                goto LABEL_61;
                            }
                            value_18 = value_15 + 8;
                            value_17 = *(uint32 *)((char *)&vehicle_paint_data_27aa10 + value_15) == (uint32)value_14;
                            value_15 += 8;
                        } while (!value_17);
                        text_1 = (char *)&vehicle_paint_data_27aa10 + value_18 - 8;
                    LABEL_57:
                        value_19 = (uint8)text_1[4];
                        if (value_19 <= 0xA)
                            goto LABEL_62;
                    }
                } else {
                LABEL_65:
                    pointer_1 = &vehicle_paint_data_27a570;
                    for (m = 0;; --m) {
                        if (m == -251) {
                            part_definition_2 = find_part_definition(recipe_token_entry_4) == 0;
                            goto LABEL_71;
                        }
                        if (*pointer_1 == (uint32)value_14)
                            break;
                        ++pointer_1;
                    }
                    part_definition_2 = 0;
                LABEL_71:
                    value_20 = value_44;
                    value_21 = (uint32)(part_definition_2 - m);
                    value_3 = value_47;
                    value_22 = value_14 | (value_21 << 32);
                    value_23 = value_44;
                    value_46 = (uint32)(value_46 + 1);
                    current_model_entry_table = model_entry_table;
                    while (value_23) {
                        value_24 = *(uint64 *)(current_model_entry_table + value_23 - 8);
                        if (value_24 <= value_22)
                            break;
                        AT(uint64, current_model_entry_table, value_23) = value_24;
                        value_23 -= 8;
                    }
                    AT(uint64, current_model_entry_table, value_23) = value_22;
                    value_44 = value_20 + 8;
                }
            }
        }
        part_definition = is_part_in_slot(value_14, value_43);
        goto LABEL_48;
    }
    value_9 = 0;
    list_vehicle_mod_options_2 = list_vehicle_mod_options(arg_1, value_43, value_3, (uint32)open_menu_page_id >> 31, 0);
    while (1) {
        list_vehicle_mod_options_3 = list_vehicle_mod_options_2;
        if (value_47 != -2141352176 || value_9 > 0x226 || list_vehicle_mod_options_2 > 2559)
            break;
        value_10 = vehicle_paint_data_271970[value_9];
        vehicle_model_info = find_vehicle_model_info(vehicle_paint_data_271970[value_9]);
        if (vehicle_model_info)
            value_11 = AT(uint8, vehicle_model_info, 25) == 1;
        else
            value_11 = 0;
        for (n = 0; n < list_vehicle_mod_options_2 && value_11; ++n)
            value_11 = (uint32)value_10 != *(uint32 *)(model_entry_table + 8 * n);
        if (value_11) {
            ++list_vehicle_mod_options_2;
            *(uint64 *)(model_entry_table + 8 * list_vehicle_mod_options_3) = value_10;
        }
        ++value_9;
    }
    if (open_menu_page_id < 0) {
        value_13 = 0;
        list_vehicle_mod_options_4 = (uint32)list_vehicle_mod_options_2;
    LABEL_78:
        value_12 = value_47;
    } else {
        value_12 = value_47;
        if ((data_271590[4 * open_menu_page_id + 3] & 0x100) != 0) {
            vehicle_part = find_vehicle_part_of_slot(value_43, value_47);
            if (vehicle_part) {
                list_vehicle_mod_options_6 = (uint32)list_vehicle_mod_options_2;
            LABEL_121:
                list_vehicle_mod_options_7 = (int)list_vehicle_mod_options_6;
                value_46 = list_vehicle_mod_options_6;
                while (1) {
                    recipe_token_entry_6 = find_recipe_token_entry(value_47, &value_45);
                    value_13 = 1;
                    if (!recipe_token_entry_6)
                        break;
                    list_vehicle_mod_options_4 = value_46;
                    if ((int)value_46 > 2559)
                        goto LABEL_78;
                    value_35 = AT(uint32, recipe_token_entry_6, 28);
                    slots = count_slots_of_type_sixteen(recipe_token_entry_6);
                    value_36 = slots != (uint32)count_slots_of_type_sixteen(vehicle_part);
                    for (ii = 0; ii < list_vehicle_mod_options_7 && !value_36; ++ii)
                        value_36 = (uint32)value_35 == *(uint32 *)(model_entry_table + 8 * ii);
                    if (!value_36) {
                        value_37 = value_46;
                        *(uint64 *)(model_entry_table + 8 * list_vehicle_mod_options_7) = value_35;
                        list_vehicle_mod_options_6 = (uint32)(value_37 + 1);
                        goto LABEL_121;
                    }
                }
                value_12 = value_47;
                list_vehicle_mod_options_4 = value_46;
            } else {
                value_13 = 0;
                list_vehicle_mod_options_4 = (uint32)list_vehicle_mod_options_2;
            }
        } else {
            value_13 = 0;
            list_vehicle_mod_options_4 = (uint32)list_vehicle_mod_options_2;
        }
    }
    if (!value_13 && is_sticker_split_enabled && value_12 && (data_271590[4 * open_menu_page_id + 3] & 0x100) == 0) {
    LABEL_83:
        list_vehicle_mod_options_5 = (int)list_vehicle_mod_options_4;
        while (1) {
            recipe_token_entry_5 = find_recipe_token_entry(value_47, &value_45);
            if (!recipe_token_entry_5 || (int)list_vehicle_mod_options_4 > 2559)
                break;
            value_26 = AT(uint32, recipe_token_entry_5, 28);
            value_27 = 1;
            if ((int)list_vehicle_mod_options_4 > list_vehicle_mod_options_2)
                value_27 = (uint32)value_26 != *(uint32 *)(model_entry_table + 8LL * (int)list_vehicle_mod_options_4 - 8);
            for (jj = 0; jj < list_vehicle_mod_options_2 && value_27; ++jj)
                value_27 = (uint32)value_26 != *(uint32 *)(model_entry_table + 8 * jj);
            if (value_27) {
                list_vehicle_mod_options_4 = (uint32)(list_vehicle_mod_options_4 + 1);
                *(uint64 *)(model_entry_table + 8 * list_vehicle_mod_options_5) = value_26;
                goto LABEL_83;
            }
        }
    }
    if (selected_livery_slot < 0 && open_menu_page_id >= 0 && (!open_menu_page_id || open_menu_page_id == 84)) {
        for (kk = 0; kk != 11; ++kk)
            vehicle_part_group_counts[kk] = 0;
        list_vehicle_mod_options_8 = list_vehicle_mod_options_4;
        value_38 = 0;
        value_39 = list_vehicle_mod_options_4 & ~((int)list_vehicle_mod_options_4 >> 31);
        while (value_39 != value_38) {
            vehicle_model_info_4 = find_vehicle_model_info(*(uint32 *)(model_entry_table + 8 * value_38));
            classify_part_category_2 = classify_part_category(vehicle_model_info_4);
            if (classify_part_category_2 <= 0xA)
                ++vehicle_part_group_counts[classify_part_category_2];
            ++value_38;
        }
        list_vehicle_mod_options_4 = list_vehicle_mod_options_8;
        if (open_menu_page_id == 84)
            write_log_line("livery split: %d liveries, %d stickers (all parts %d)", vehicle_part_group_counts[0], vehicle_paint_int_2eff24,
                           is_sticker_split_enabled);
    }
    if (selected_livery_slot < 0) {
        value_46 = list_vehicle_mod_options_4;
    } else {
        value_46 = 0;
        value_28 = (uint32)list_vehicle_mod_options_4 & ~((int)list_vehicle_mod_options_4 >> 31);
        for (mm = 0; value_28 != mm; ++mm) {
            vehicle_model_info_2 = find_vehicle_model_info(*(uint32 *)(model_entry_table + 8 * mm));
            if ((uint32)classify_part_category(vehicle_model_info_2) == selected_livery_slot) {
                value_29 = *(uint64 *)(model_entry_table + 8 * mm);
                value_30 = (int)value_46;
                value_46 = (uint32)(value_46 + 1);
                *(uint64 *)(model_entry_table + 8 * value_30) = value_29;
            }
        }
    }
    result = (int64)find_mod_group_info(value_47);
    if (result) {
        current_model_entry_table_2 = model_entry_table;
        mod_group_info = (uint8 *)result;
        value_31 = 0;
        value_32 = 0;
        result = (uint32)((int)value_46 >> 31);
        value_33 = (uint32)value_46 & ~(uint32)result;
        while (value_32 != value_33) {
            vehicle_model_info_3 = find_vehicle_model_info(*(uint32 *)(current_model_entry_table_2 + 8 * value_32));
            result = (uint32)find_current_group_choice(mod_group_info, vehicle_model_info_3);
            value_34 = ((uint64)(uint32)result << 32) | *(uint32 *)(current_model_entry_table_2 + 8 * value_32);
            for (nn = value_31; nn && (uint32)HIGH32(*(uint64 *)(current_model_entry_table_2 + nn - 8)) > (uint32)result; nn -= 8)
                AT(uint64, current_model_entry_table_2, nn) = *(uint64 *)(current_model_entry_table_2 + nn - 8);
            AT(uint64, current_model_entry_table_2, nn) = value_34;
            ++value_32;
            value_31 += 8;
        }
    }
    value_3 = value_47;
    value_25 = value_46;
    if (open_menu_page_id >= 0)
    LABEL_117:
        result = sort_listed_parts_first(value_3, model_entry_table, value_25);
    livery_sticker_split_count = value_25;
    return result;
}

// Stores a slot's original value for the current vehicle once.
int64 remember_original_vehicle_part(int64 arg_1, int arg_2, int arg_3) {
    bool remembered_part_slot;
    int64 result;

    remembered_part_slot = (int)find_remembered_part_slot((int64 *)arg_1, arg_2) < 0;
    result = (uint32)remembered_part_count;
    if (remembered_part_slot && remembered_part_count < 24) {
        *((uint32 *)&original_part_vehicle + remembered_part_count + 4) = arg_2;
        result = remembered_part_count++;
        *((uint32 *)&original_part_vehicle + result + 28) = arg_3;
    }
    return result;
}

// Checks whether any matching table part shares the fitted part's slot.
int64 is_part_in_slot(int arg_1, int64 arg_2) {
    uint64 value_1;
    bool value_2;
    int64 vehicle_model_info, vehicle_part;
    int slots;
    uint32 *pointer_1;

    pointer_1 = (uint32 *)&vehicle_paint_data_27a134;
    value_1 = 0;
    vehicle_part = find_vehicle_part_of_slot(arg_2, -2051130946);
    while (1) {
        value_2 = vehicle_part != 0 && value_1 < 0x5A;
        if (!value_2)
            break;
        if (!arg_1 || *(pointer_1 - 1) == arg_1) {
            vehicle_model_info = find_vehicle_model_info(*pointer_1);
            if (vehicle_model_info) {
                slots = count_slots_of_type_sixteen(vehicle_model_info);
                if (slots == (uint32)count_slots_of_type_sixteen(vehicle_part))
                    break;
            }
        }
        ++value_1;
        pointer_1 += 3;
    }
    return value_2;
}

// Returns true for slot 115 or 116.
int64 is_livery_slot(uint32 arg_1) {
    int64 result;

    result = 0;
    if (arg_1 <= 0x7A)
        return arg_1 == 115 || arg_1 == 116;
    return result;
}

// Binary searches the part definitions by the part's hash.
int64 find_part_definition(int64 recipe_token_entry) {
    int64 value_1, result, value_5, value_7, value_10;
    uint32 value_2, value_8, value_11, value_12;
    int value_3, value_4, value_6, value_9, value_13, value_14;

    value_1 = AT(uint64, recipe_token_entry, 16);
    result = read_game_global_pointer(GAME_E0EDB10);
    if (value_1)
        value_2 = AT(uint32, value_1, 16);
    else
        value_2 = 0;
    value_3 = -1;
    value_4 = 0;
    if (result) {
        value_5 = AT(uint64, result, 272);
        if (value_2 != 0 && value_5 != 0)
            value_3 = AT(uint16, result, 280) - 1;
    } else {
        value_5 = 0;
    }
    while (value_4 <= value_3) {
        value_6 = (value_4 + value_3) >> 1;
        value_7 = 48LL * value_6;
        value_8 = AT(uint32, value_5, value_7);
        if (value_8 == value_2) {
            value_9 = *(uint32 *)(value_5 + value_7 + 24);
            value_10 = *(uint64 *)(value_5 + value_7 + 16);
            if ((uint16)value_9 >= 0x10u)
                LOW16(value_9) = 16;
            value_11 = 0;
            value_12 = (uint16)value_9;
            result = 0;
            while (value_10 && value_11 < value_12) {
                if (*(uint32 *)value_10 == 1930979378 && AT(uint16, value_10, 16)) {
                    result = **(uint32 **)(value_10 + 8);
                    break;
                }
                ++value_11;
                value_10 += 24;
            }
        } else {
            value_13 = value_6 - 1;
            value_14 = value_6 + 1;
            if (value_2 < value_8) {
                value_14 = value_4;
                value_3 = value_13;
            }
            value_4 = value_14;
        }
        if (value_8 == value_2)
            return result;
    }
    return 0;
}

// Reorders pairs so those matching the vehicle type come first.
int64 sort_listed_parts_first(int64 arg_1, int64 arg_2, int arg_3) {
    int value_1, value_3;
    int64 current_favorite_vehicle_list, result, value_4, value_5, value_6, i, value_7;
    uint64 value_2;
    uint32 *pointer_1;

    value_1 = arg_1;
    LOW32(result) = get_saved_item_count();
    current_favorite_vehicle_list = favorite_vehicle_list;
    result = (uint32)result;
    value_2 = 0;
    value_3 = 0;
    value_4 = favorite_vehicle_list + 16;
    while (value_2 < (uint32)result && value_3 < arg_3) {
        value_5 = 32 * value_2;
        if ((*(uint32 *)(current_favorite_vehicle_list + 32 * value_2 + 24) & 0xF0800000) != 1350565888 &&
            (*(uint32 *)(current_favorite_vehicle_list + 32 * value_2 + 24) & 0xF0000000) == 1342177280 &&
            *(uint32 *)(current_favorite_vehicle_list + value_5 + 20) == value_1) {
            value_6 = value_3;
            pointer_1 = (uint32 *)(value_4 + value_5);
            for (i = value_3; i < arg_3; ++i) {
                value_7 = *(uint64 *)(arg_2 + 8 * i);
                if (*pointer_1 == (uint32)value_7) {
                    while (i > value_3) {
                        *(uint64 *)(arg_2 + 8 * i) = *(uint64 *)(arg_2 + 8 * i - 8);
                        --i;
                    }
                    ++value_3;
                    *(uint64 *)(arg_2 + 8 * value_6) = value_7;
                    break;
                }
            }
        }
        ++value_2;
    }
    return result;
}

// Returns the category index of a part from its tags.
int64 classify_part_category(int64 vehicle_model_info) {
    uint32 value_1, value_3;
    int64 value_2, value_5, value_6, value_7;
    uint64 value_4;
    int is_valid, value_8, value_9;
    uint64 *pointer_1;

    if (open_menu_page_id == 84) {
        value_1 = 0;
        if (vehicle_model_info) {
            value_2 = AT(uint64, vehicle_model_info, 80);
            value_3 = AT(uint32, vehicle_model_info, 72);
            value_4 = AT(uint8, vehicle_model_info, 113);
        } else {
            value_3 = 0;
            value_2 = 0;
            value_4 = 0;
        }
        is_valid = is_valid_pointer(value_2 & 0xFFFFFFFFFFFFFFFBLL);
        while (1) {
            if (!is_valid || value_3 > 0xFF || value_4 >= value_3)
                return value_1;
            value_8 = *(uint32 *)(value_2 + 4 * value_4);
            if ((uint32)(value_8 - 57) >= 2) {
                value_9 = 1;
                if (value_8 == 106)
                    goto LABEL_22;
                if (value_8 != 27)
                    return 0;
            }
            value_9 = value_1;
        LABEL_22:
            ++value_4;
            value_1 = value_9;
        }
    }
    if (vehicle_model_info && (value_5 = AT(uint64, vehicle_model_info, 16)) != 0)
        value_6 = AT(uint64, value_5, 64);
    else
        value_6 = 0;
    pointer_1 = &vehicle_paint_data_2250b0;
    value_7 = 0;
    value_1 = 10;
    while (value_7 != 10) {
        if ((value_6 & *pointer_1) != 0)
            return (uint32)value_7;
        ++value_7;
        pointer_1 += 3;
    }
    return value_1;
}

// Finds a slot in the remembered originals, clearing them when the vehicle changes.
int64 find_remembered_part_slot(int64 *pointer_1, int arg_1) {
    int64 value_1, value_2, value_3, result;

    if (original_part_vehicle != *pointer_1) {
        value_1 = pointer_1[1];
        goto LABEL_5;
    }
    value_1 = pointer_1[1];
    if (vehicle_paint_long_2efdc0 != value_1) {
    LABEL_5:
        original_part_vehicle = *pointer_1;
        vehicle_paint_long_2efdc0 = value_1;
        remembered_part_count = 0;
        value_2 = 0;
        goto LABEL_6;
    }
    value_2 = remembered_part_count & (uint32) ~(remembered_part_count >> 31);
LABEL_6:
    value_3 = 0;
    result = -1;
    while (value_2 != value_3) {
        if (*((uint32 *)&original_part_vehicle + value_3 + 4) == arg_1)
            return (uint32)value_3;
        ++value_3;
    }
    return result;
}

// Converts a list id to a hash from a small table or the game's list.
int64 get_part_hash_by_id(int64 to_option_index) {
    uint32 value_1, saved_item_count;
    int64 result, value_2;

    value_1 = to_option_index - 100;
    if ((int)to_option_index < 100) {
        result = 0;
        if ((uint32)(to_option_index - 3) <= 5)
            return data_27b260[(uint32)to_option_index - 3];
    } else {
        saved_item_count = get_saved_item_count();
        result = 0;
        if (value_1 < saved_item_count) {
            value_2 = 32LL * value_1;
            if ((*(uint32 *)(favorite_vehicle_list + value_2 + 24) & 0xF0800000) != 1350565888 &&
                (*(uint32 *)(favorite_vehicle_list + value_2 + 24) & 0xF0000000) == 0x40000000)
                return *(uint32 *)(favorite_vehicle_list + value_2 + 16);
        }
    }
    return result;
}

// Returns the translated name of a rim category.
int64 get_rim_category_name(int arg_1) {
    return (int64)translate_text(&aRims[data_271590[4 * arg_1 + 2]]);
}

// Builds the row text and color of one customization part.
int64 build_mod_part_row(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 value_1, value_2, value_4, value_8, result, value_10, value_11;
    uint32 value_3;
    int value_5, value_6, value_9;
    char value_7;
    uint8 *pointer_1;
    char *text;

    value_1 = 32LL * arg_3;
    value_2 = weapon_editor_data + value_1 + 56;
    value_3 = *(uint32 *)(weapon_editor_data + value_1 + 60);
    value_11 = *(uint8 *)(weapon_editor_data + value_1 + 83);
    if (value_3) {
        value_4 = 0;
        format_part_name((uint8 *)arg_2, value_3, weapon_editor_data + value_1 + 56, 0);
        value_5 = 0;
        value_6 = -1;
        while (1) {
            value_7 = AT(uint8, arg_2, value_4);
            if (!value_7)
                break;
            if (value_7 >= -64) {
                if (value_5 == 24) {
                    text = "...";
                    if (value_6 >= 0)
                        LOW32(value_4) = value_6;
                    pointer_1 = (uint8 *)(arg_2 + (int)value_4);
                    goto LABEL_15;
                }
                ++value_5;
                if (value_7 == 59)
                    value_6 = -1;
                if (value_7 == 38)
                    value_6 = value_4;
            }
            ++value_4;
        }
    } else {
        pointer_1 = (uint8 *)arg_2;
        text = translate_text("None");
    LABEL_15:
        append_string(pointer_1, text);
    }
    value_8 = AT(uint64, value_2, 16);
    *(uint32 *)arg_1 = 25857;
    AT(uint32, arg_1, 4) = arg_3;
    AT(uint64, arg_1, 8) = value_8;
    AT(uint128, arg_1, 16) = 0u;
    AT(uint32, arg_1, 32) = 0;
    AT(uint64, arg_1, 40) = arg_2;
    value_9 = AT(uint8, value_2, 26);
    if (value_9 == 2) {
        result = 2599861815LL;
    } else if (value_9 == 1) {
        result = 2232273166LL;
    } else if (AT(uint8, value_2, 26)) {
        value_10 = 5;
        if ((uint8)(value_11 - 114) < 3u)
            value_10 = value_11 - 112;
        if ((uint8)value_11 < 0x66u)
            value_10 = value_11 - 100;
        result = vehicle_paint_data_2819d0[value_10];
    } else {
        result = vehicle_paint_data_2819b0[AT(uint8, value_2, 29)];
    }
    AT(uint32, arg_1, 36) = result;
    return result;
}

// Builds a readable name for a part or decoration, marking fitted ones.
int64 format_part_name(uint8 *pointer_1, uint32 arg_1, int64 arg_2, int arg_3) {
    int identify_wood_finish_2, value_4, hash_string_append_4;
    uint32 component_definition, value_1, value_2, hash_string_append_2, hash_string_append_3, value_7, remap_component_hash_2;
    int64 result, or_queue_cached_entry, value_3, value_5, value_6;
    char *append_string_2;
    uint8 *utf8_string;
    uint8 *or_queue_cached_entry_2;
    uint8 *text;
    uint8 *append_string_3;
    uint8 *append_string_4;
    uint8 *text_2;
    uint8 *utf8_string_2;
    uint8 *append_string_5;
    uint8 *text_3;
    uint8 *pointer_2;

    LOW32(pointer_2) = arg_3;
    remap_component_hash_2 = remap_component_hash(arg_1);
    identify_wood_finish_2 = 0;
    component_definition = find_component_definition(remap_component_hash_2, &value_7);
    value_6 = arg_2;
    if (AT(uint8, arg_2, 27) == 114)
        identify_wood_finish_2 = identify_wood_finish(arg_1) & 3;
    *pointer_1 = 0;
    if (!component_definition || find_or_queue_cached_entry(component_definition) ||
        (result = lookup_name_override(component_definition), (uint32)result)) {
        append_string_2 = pointer_1;
        if (identify_wood_finish_2) {
            value_1 = identify_wood_finish_2 - 1;
            value_2 = vehicle_paint_data_2819e8[value_1];
            or_queue_cached_entry = find_or_queue_cached_entry(value_2);
            if (!or_queue_cached_entry) {
                result = lookup_name_override(value_2);
                if (!(uint32)result)
                    return result;
                or_queue_cached_entry =
                    (int64)translate_text((uint8 *)&vehicle_paint_data_2819f4 + *((int *)&vehicle_paint_data_2819f4 + value_1));
            }
            utf8_string = copy_utf8_string(pointer_1, (int64)(pointer_1 + 189), or_queue_cached_entry);
            append_string_2 = append_string(utf8_string, ": ");
        }
        or_queue_cached_entry_2 = (uint8 *)find_or_queue_cached_entry(component_definition);
        if (or_queue_cached_entry_2) {
            result = (int64)append_string(append_string_2, or_queue_cached_entry_2);
            pointer_2 = (uint8 *)result;
            if (remap_component_hash_2 == arg_1) {
                value_3 = value_7;
                if (value_7) {
                LABEL_14:
                    result = find_or_queue_cached_entry(value_3);
                    if (result) {
                        text = (uint8 *)result;
                        append_string_3 = append_string(pointer_2, " (");
                        append_string_4 = append_string(append_string_3, text);
                        return (int64)append_string(append_string_4, ")");
                    }
                } else {
                    result = value_6;
                    if (AT(uint8, value_6, 26) == 2) {
                        value_5 = 0;
                        result = hash_string_append(0, "weapondeco_material_");
                        hash_string_append_2 = result;
                        while (value_5 != 24) {
                            hash_string_append_3 = hash_string_append(
                                hash_string_append_2, &vehicle_paint_data_281a00[*(int *)&vehicle_paint_data_281a00[value_5]]);
                            hash_string_append_4 = hash_string_append(hash_string_append_3, "_finish_coatrez_metallic_satin");
                            result = finish_joaat_hash(hash_string_append_4);
                            value_5 += 4;
                            if ((uint32)result == arg_1) {
                                value_3 = 287584748;
                                goto LABEL_14;
                            }
                        }
                    }
                }
            }
        } else {
            result = name_optic_reticle_tint(append_string_2, (int64)(pointer_1 + 192), arg_1);
            if (!result) {
                value_4 = (int)pointer_2;
                if ((uint32)pointer_2) {
                    text_2 = translate_text(*(uint8 **)(value_6 + 16));
                    utf8_string_2 = copy_utf8_string(append_string_2, (int64)(pointer_1 + 179), text_2);
                    append_string_5 = append_string(utf8_string_2, " ");
                    return (int64)append_number(append_string_5, value_4);
                } else {
                    text_3 = translate_text("Fitted");
                    return (int64)copy_utf8_string(append_string_2, (int64)(pointer_1 + 192), text_3);
                }
            }
        }
    }
    return result;
}

// Probably: returns the text name of a pattern id.
char *get_pattern_name(int arg_1) {
    uint64 i;
    uint16 *pointer_1;
    uint32 *pointer_2;
    char *result;

    pointer_1 = (uint16 *)&vehicle_paint_data_282600;
    pointer_2 = &vehicle_paint_data_271970;
    result = 0;
    for (i = 0; i != 573; ++i) {
        if (*pointer_2 == arg_1) {
            if (i >= 0x124)
                return &aAbstract80sgeo[*pointer_1];
            else
                return 0;
        }
        ++pointer_1;
        ++pointer_2;
    }
    return result;
}

// Probably: writes values into three 76 byte records.
int64 set_three_record_fields(int64 arg_1, int arg_2, int arg_3, int arg_4) {
    int64 result;

    for (result = 0; result != 228; result += 76) {
        *(uint32 *)(arg_1 + result + 4) = arg_2;
        if (!result)
            AT(uint32, arg_1, 16) = arg_2;
        if (arg_4)
            *(uint32 *)(arg_1 + result + 32) = arg_3;
    }
    return result;
}

// Builds the internal name of a suspension, wheel or light tint part.
int64 build_mod_part_key(int64 model_hash, int arg_1, int arg_2) {
    int64 model_hash_2;
    int value_1, value_3;
    uint32 value_2;
    char *text;
    uint8 *append_string_2;
    uint8 *skip_to_nth_string_2;
    uint8 *pointer_1;
    uint8 *skip_to_nth_string_3;
    uint8 *append_string_3;
    char *text_2;
    char *text_3;
    uint8 *append_string_4;
    char *text_4;
    char *text_5;
    uint8 *append_string_5;
    uint8 *append_string_6;
    uint8 *append_string_7;

    model_hash_2 = model_hash;
    if (arg_1 >= 18) {
        if ((uint32)(arg_2 - 15) >= 0xFFFFFFF2) {
            text = "light_tint_rear_";
            if (arg_1 == 18)
                text = "light_tint_front_";
            append_string_2 = append_string((uint8 *)model_hash, text);
            skip_to_nth_string_2 = skip_to_nth_string_1beacc("none", arg_2 - 1);
            append_string(append_string_2, skip_to_nth_string_2);
            return model_hash_2;
        }
        return 0;
    }
    value_1 = arg_1 / 3;
    value_2 = -arg_2;
    if (arg_2 > 0)
        value_2 = arg_2;
    if (!arg_2)
        return 0;
    pointer_1 = (uint8 *)&vehicle_paint_data_2c0f4e;
    value_3 = value_1;
    if (arg_2 < 0)
        pointer_1 = (uint8 *)&vehicle_paint_data_2c0f48;
    if (value_2 > pointer_1[value_1])
        return 0;
    append_string_7 = append_string((uint8 *)model_hash, "cmn_statmod_");
    skip_to_nth_string_3 = skip_to_nth_string_1beacc("suspension", value_3);
    append_string_3 = append_string(append_string_7, skip_to_nth_string_3);
    text_2 = "_";
    if (arg_1 % 3 == 2)
        text_2 = "_rear_";
    text_3 = "_front_";
    if (arg_1 % 3 != 1)
        text_3 = text_2;
    append_string_4 = append_string(append_string_3, text_3);
    text_4 = "raise";
    text_5 = "increase";
    if (arg_2 < 0) {
        text_4 = "lower";
        text_5 = "decrease";
    }
    if ((uint32)(arg_1 + 2) < 5)
        text_5 = text_4;
    append_string_5 = append_string(append_string_4, text_5);
    append_string_6 = append_string_5;
    if (arg_2 < 4 || arg_1 < 15 || !(arg_1 % 3)) {
        *append_string_5 = 95;
        append_string_6 = append_string_5 + 1;
    }
    *append_string_6 = (uint8)value_2 / 0xAu + 48;
    append_string_6[1] = ((uint8)value_2 % 0xAu) | 0x30;
    append_string_6[2] = 0;
    return model_hash_2;
}

// Returns the game value for a customization category and choice.
int64 get_mod_choice_value(uint32 arg_1, uint32 arg_2, int arg_3, uint32 arg_4, uint32 *pointer_1) {
    int64 result, i, value_1, value_2, value_3;
    uint32 *pointer_2;
    char *text_1;

    result = 0;
    if ((arg_2 & 0x80000000) == 0 && arg_4 - 3 >= 0xFFFFFFFE) {
        if (!arg_2) {
        LABEL_21:
            *pointer_1 = arg_3;
            return 1;
        }
        if (arg_1 == 23 && arg_2 < 0x10) {
            if (arg_3) {
                pointer_2 = &vehicle_paint_data_2c0fb0;
                for (i = 0; i != 5; ++i) {
                    value_1 = 0;
                    while (value_1 != 15) {
                        if (pointer_2[value_1++] == arg_3)
                            goto LABEL_18;
                    }
                    pointer_2 += 15;
                }
            }
            LOW32(i) = 3 * (arg_4 == 2);
        LABEL_18:
            text_1 = (char *)&vehicle_paint_data_2c0fb0 + 60 * (int)i;
            value_3 = -4;
            goto LABEL_19;
        }
        if (arg_1 == 24 && arg_2 < 0x18) {
            if (arg_2 != 1) {
                text_1 = (char *)&vehicle_paint_data_2c10e0 + 88 * arg_4;
                value_3 = -96;
            LABEL_19:
                value_2 = value_3;
                goto LABEL_20;
            }
            goto LABEL_14;
        }
        value_2 = -4;
        if (arg_2 < 7 && arg_1 == 25) {
            text_1 = (char *)&vehicle_paint_data_2c1190;
        LABEL_20:
            arg_3 = *(uint32 *)&text_1[4 * arg_2 + value_2];
            goto LABEL_21;
        }
        if (arg_2 < 4 && arg_1 == 26) {
            text_1 = (char *)&vehicle_paint_data_2c11a8;
            goto LABEL_20;
        }
        if (arg_1 < 0x17 && arg_2 < 0xD) {
            if (arg_2 != 1) {
                text_1 = (char *)&vehicle_paint_data_2c11c0 + 44 * arg_1;
                value_2 = -888;
                goto LABEL_20;
            }
        LABEL_14:
            arg_3 = 0;
            goto LABEL_21;
        }
    }
    return result;
}

// Swaps five vehicle recipes to the wanted or default ones.
int64 apply_vehicle_part_set(int64 tracked_entity_slot, char *text_1) {
    uint32 value_1, value_2, vehicle_recipe_value, value_3;
    int64 i, entity, entity_2, vehicle_model_info;
    int is_protagonist_model_vehicle_2, current_group_choice;
    char *text_2;
    uint8 *mod_group_info;

    value_1 = 0;
    for (i = 0; i != 20; i += 4) {
        value_2 = *(uint32 *)((char *)&data_2c1250 + i);
        vehicle_recipe_value = get_vehicle_recipe_value(tracked_entity_slot, value_2);
        entity = get_entity_from_handle((uint64 *)tracked_entity_slot);
        is_protagonist_model_vehicle_2 = is_protagonist_model_vehicle(entity, value_2);
        value_3 = 0;
        if (!is_protagonist_model_vehicle_2) {
            text_2 = text_1;
            if (!text_1) {
                text_2 = (char *)&vehicle_paint_data_2c1270;
                if (i == 16) {
                    entity_2 = get_entity_from_handle((uint64 *)tracked_entity_slot);
                    if ((uint32)get_vehicle_kind(entity_2) - 3 < 0xFFFFFFFE)
                        continue;
                    mod_group_info = (uint8 *)find_mod_group_info(321178074);
                    vehicle_model_info = find_vehicle_model_info(vehicle_recipe_value);
                    current_group_choice = find_current_group_choice(mod_group_info, vehicle_model_info);
                    text_2 = (char *)&vehicle_paint_data_2c1270;
                    if (current_group_choice == 4)
                        continue;
                }
            }
            value_3 = *(uint32 *)&text_2[i];
        }
        if (vehicle_recipe_value != value_3) {
            if (vehicle_recipe_value)
                call_native_int(NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE, (int128 *)tracked_entity_slot, 3, vehicle_recipe_value, 0, 0);
            value_1 = 1;
            if (value_3) {
                call_native_int(NATIVE_ADD_MOD_ITEM_TO_VEHICLE, (int128 *)tracked_entity_slot, 3, value_3, 0, 0);
                value_1 = 1;
            }
        }
    }
    return value_1;
}

// Fits a part or plate on the current vehicle, or says why not.
int64 fit_vehicle_part_1bece0(int128 *pointer_1, uint64 *model_hash) {
    int64 entity, entity_2, value_1, entity_3, decor_get_string, value_2, i, value_5, value_6, value_10, value_11, value_12, value_13,
        value_14;
    int64 value_17, item_variant, value_18;
    int vehicle_recipe_value, vehicle_extra_state;
    uint32 current_vehicle_item, value_7, default_item_slot;
    int value_3;
    char value_4;
    uint64 value_8, value_9, value_15, value_16;
    Vec256 vector_1, vector_2;
    int128 wide_1;
    char *text;
    uint8 *text_2;

    *(uint64 *)vector_2.m256_f32 = 0;
    value_14 = 0;
    *(uint64 *)&vector_2.m256_f32[2] = 4;
    *(uint128 *)&vector_2.m256_f32[4] = 4u;
    value_15 = 0xB7B874F9A776CCB3LL;
    value_16 = 0xBBE92A6FD21F1E31LL;
    entity = get_entity_from_handle(pointer_1);
    entity_2 = entity;
    if (entity)
        value_1 = AT(uint64, entity, 32);
    else
        value_1 = 0;
    memset(&vector_1, 0, sizeof(vector_1));
    wide_1 = *pointer_1;
    value_17 = -1;
    text = "Get in a vehicle first";
    if (!(uint32)is_valid_pointer(value_1))
        return (int64)translate_text(text);
    value_18 = value_1;
    call_native_with_result(NATIVE_GET_PED_IN_VEHICLE_SEAT, &wide_1, 3, (char *)&vector_1);
    entity_3 = get_entity_from_handle(&vector_1);
    if (entity_3 != get_entity_from_handle(model_hash))
        return (int64)translate_text(text);
    text = "Not during a mission";
    if ((*(uint64 *)GAME_D05CEC0) || (call_native_with_arguments(NATIVE_UNLOCK_IS_UNLOCKED, 2u, 905702011, 0, 0, 0) & 1) != 0)
        return (int64)translate_text(text);
    if ((call_native_with_arguments(NATIVE_UNLOCK_IS_VISIBLE, 2u, 3306457909LL, 0, 0, 0) & 1) == 0) {
        text = "Not unlocked in the story yet";
        return (int64)translate_text(text);
    }
    if ((int)call_native_with_arguments(NATIVE_GET_PLAYER_WANTED_LEVEL, 2u, *model_hash, model_hash[1], 0, 0) > 0) {
        text = "Lose the cops first";
        return (int64)translate_text(text);
    }
    if ((call_native_int(NATIVE_IS_VEHICLE_DRIVEABLE, pointer_1, 4, 0, 0, 0) & 1) == 0) {
        text = "This vehicle is wrecked";
        return (int64)translate_text(text);
    }
    vehicle_recipe_value = get_vehicle_recipe_value(pointer_1, 0x8C570222);
    current_vehicle_item = call_native_int(NATIVE_GET_CURRENT_VEHICLE_ITEM, pointer_1, 2, 0, 0, 0);
    decor_get_string = 1;
    item_variant = call_native_with_arguments(NATIVE_GET_ITEM_VARIANT, 1u, current_vehicle_item, 0, 0, 0);
    if ((uint32)is_entity_owned_by_online(entity_2))
        goto LABEL_15;
    value_4 = AT(uint8, entity_2, 250);
    value_2 = value_18;
    if ((value_4 & 0xFD) != 0) {
        if (value_4 != 7 || vehicle_recipe_value == 1828576574)
            goto LABEL_16;
    } else if (vehicle_recipe_value == 1828576574) {
        goto LABEL_16;
    }
    if (vehicle_recipe_value != 1235086316 && (uint32)item_variant != 0 &&
        (call_native_with_arguments(NATIVE_ITEMDATABASE_IS_BUNDLE_VALID, 2u, (uint32)item_variant, 0, 0, 0) & 1) != 0 &&
        (call_native_int(NATIVE_DOES_VEHICLE_HAVE_ANY_TAG, pointer_1, 3, &vector_2, 0, 0) & 1) == 0 &&
        (uint32)get_vehicle_extra_state(pointer_1, 0xEFBEAB71) != 1) {
        if ((uint32)get_vehicle_extra_state(pointer_1, 0x4B4CB035u) == 2 || (uint32)get_vehicle_extra_state(pointer_1, 0x34482059u) == 2) {
        LABEL_15:
            value_2 = value_18;
            goto LABEL_16;
        }
        vehicle_extra_state = get_vehicle_extra_state(pointer_1, 0x50B8B193u);
        value_2 = value_18;
        if (vehicle_extra_state != 2)
            decor_get_string = (uint32)call_native_int(NATIVE_DECOR_GET_STRING, pointer_1, 3, 57191524, 0, 0) == 315940897;
    }
LABEL_16:
    for (i = 0; i != 32; i += 8) {
        value_3 = AT(uint64, value_2, 96) == *(uint64 *)((char *)&vehicle_paint_data_245100 + i);
        decor_get_string = value_3 | (uint32)decor_get_string;
    }
    if ((uint32)decor_get_string) {
        text = "The game registers no vehicle of this kind";
        return (int64)translate_text(text);
    }
    value_5 = game_A9CB50(AT(uint32, entity_2, 156));
    if (value_5 && (value_6 = AT(uint64, value_5, 776)) != 0) {
        value_7 = AT(uint32, value_5, 772);
    } else {
        value_6 = 0;
        value_7 = 0;
    }
    value_8 = value_7;
    value_9 = 0;
    text_2 = 0;
    value_18 = value_6;
    item_variant = (uint32)item_variant;
    while ((uint32)value_8 <= 0x3FF && value_9 < value_8) {
        value_10 = *(uint64 *)(value_6 + 8 * value_9);
        if (value_10) {
            value_11 = AT(uint64, value_10, 16);
            if (value_11) {
                value_12 = AT(uint32, value_11, 16);
                if (AT(uint32, value_11, 16)) {
                    if ((call_native_with_arguments(NATIVE_ITEMDATABASE_IS_BUNDLE_VALID, 2u, value_12, 0, 0, 0) & 1) != 0 &&
                        (default_item_slot =
                             call_native_with_arguments(NATIVE_ITEMDATABASE_GET_DEFAULT_ITEM_SLOT, 3u, value_12, item_variant, 0, 0),
                         default_item_slot != -1591664384) &&
                        default_item_slot &&
                        !(uint32)call_native_with_arguments(NATIVE_ITEMDATABASE_GET_ITEM_MAX_COUNT_IN_SLOT, 3u, value_12, default_item_slot,
                                                            0, 0)) {
                        value_13 = AT(uint32, value_11, 12);
                        write_log_line("register: part %x of kind %x is of another model",
                                       *(uint32 *)(*(uint64 *)(value_18 + 8 * value_9) + 28LL), AT(uint32, value_11, 12));
                        if (value_13 == 2721688626LL || (uint32)value_13 == -434568136)
                            text_2 = translate_text("Put its own plate back first");
                        else
                            decor_get_string = (int64)translate_text("It has parts of another model: take them off first");
                        value_6 = value_18;
                        if ((uint32)value_13 != -434568136 && (uint32)value_13 != -1573278670)
                            return decor_get_string;
                    } else {
                        value_6 = value_18;
                    }
                }
            }
        }
        ++value_9;
    }
    return (int64)text_2;
}

// ============================================================================
//  Paint And Recipes
// ============================================================================

// Finds the paint mod whose color is nearest a requested RGB.
int64 find_closest_paint_token(int arg_1, int arg_2, int arg_3, int arg_4) {
    int value_1, value_4, value_6, value_7, value_8;
    uint32 value_2, token_paint_data, token_paint_data_2, paint_color, value_3, value_5, value_9;
    int64 recipe_token_entry, recipe_token_entry_2;

    value_6 = arg_4;
    value_7 = arg_3;
    value_8 = arg_2;
    value_9 = 0;
    value_5 = 0;
    value_1 = data_271510[arg_1];
    value_2 = -1;
    while (1) {
        recipe_token_entry = find_recipe_token_entry(value_1, &value_5);
        if (!recipe_token_entry)
            break;
        recipe_token_entry_2 = recipe_token_entry;
        token_paint_data = get_token_paint_data(recipe_token_entry);
        token_paint_data_2 = token_paint_data;
        if (token_paint_data)
            paint_color = get_paint_color_and_finish(token_paint_data, &value_4);
        else
            paint_color = 0;
        if (token_paint_data_2) {
            value_3 = 3 * ((uint8)paint_color - value_6) * ((uint8)paint_color - value_6) +
                      2 * (HIGH16(paint_color) - value_8) * (HIGH16(paint_color) - value_8) +
                      4 * (BYTE1(paint_color) - value_7) * (BYTE1(paint_color) - value_7);
            if (value_3 < value_2) {
                value_2 = value_3;
                value_9 = AT(uint32, recipe_token_entry_2, 28);
            }
        }
    }
    return value_9;
}

// Queues a mod or paint token on a vehicle and replaces conflicting ones.
int64 apply_vehicle_recipe_token(int128 *tracked_entity_slot, uint32 closest_paint_token, int arg_1, int arg_2) {
    int64 value_1, vehicle_model_info, result, recipe_token_entry, recipe_token_entry_2, i, j, value_3, closest_paint_token_2,
        recipe_token_entry_3, value_4, value_6;
    int token_paint_data, model_info_type_hash, model_info_type_hash_2, token_paint_data_2, value_2, token_paint_data_3, value_7;
    Vec256 vector_1;
    int128 wide_1;
    uint32 value_5;
    char *text_1;
    uint32 *pointer_1;
    char *text_2;
    uint8 buffer_1[32];
    char *text_3;

    LOW32(value_1) = arg_1;
    clear_pending_vehicle_request(tracked_entity_slot, closest_paint_token);
    vehicle_model_info = find_vehicle_model_info(closest_paint_token);
    if (vehicle_model_info)
        token_paint_data = get_token_paint_data(vehicle_model_info);
    else
        token_paint_data = 0;
    wide_1 = *tracked_entity_slot;
    closest_paint_token_2 = closest_paint_token;
    memset(buffer_1, 0, sizeof(buffer_1));
    result = call_native_guarded(NATIVE_ADD_MOD_ITEM_TO_VEHICLE, &wide_1, 3u, buffer_1);
    if (token_paint_data) {
        value_3 = 0;
        token_paint_data_3 = token_paint_data;
        value_5 = 0;
        value_1 = (int)value_1;
        memset(&vector_1, 0, sizeof(vector_1));
        value_4 = arg_2;
        value_6 = value_1;
        value_7 = 2 * (arg_2 - value_1) + 1;
        text_3 = (char *)&vector_1 + 8 * (int)value_1;
        while (value_7) {
            recipe_token_entry = find_recipe_token_entry(0, &value_5);
            if (!recipe_token_entry)
                break;
            recipe_token_entry_3 = recipe_token_entry;
            model_info_type_hash = get_model_info_type_hash(recipe_token_entry);
            text_1 = text_3;
            model_info_type_hash_2 = model_info_type_hash;
            while (value_1 <= value_4) {
                recipe_token_entry_2 = recipe_token_entry_3;
                for (i = value_1 == value_6; i != 2; ++i) {
                    pointer_1 = &vehicle_paint_data_271570;
                    if (!i)
                        pointer_1 = &data_271510;
                    if (model_info_type_hash_2 == pointer_1[value_1] && !*(uint32 *)&text_1[4 * i]) {
                        token_paint_data_2 = get_token_paint_data(recipe_token_entry_2);
                        if (token_paint_data_2 == token_paint_data_3) {
                            value_2 = AT(uint32, recipe_token_entry_2, 28);
                            --value_7;
                            *(uint32 *)&text_1[4 * i] = value_2;
                        }
                    }
                }
                ++value_1;
                text_1 += 8;
            }
            value_1 = value_6;
        }
        text_2 = (char *)&vector_1 + 8 * value_1;
        for (result = value_1;; result = value_6 + 1) {
            value_6 = result;
            if (result > value_4)
                break;
            for (j = 0; j != 2; ++j) {
                closest_paint_token_2 = *(uint32 *)&text_2[4 * j];
                if (closest_paint_token_2)
                    call_native_guarded(NATIVE_ADD_MOD_ITEM_TO_VEHICLE, &wide_1, 3u, buffer_1);
            }
            text_2 += 8;
        }
    }
    return result;
}

// Looks up the game entry of a mod token in an archetype table.
int64 find_recipe_token_entry(int arg_1, uint32 *pointer_1) {
    int64 game_global_pointer, game_global_pointer_2, game_global_pointer_3, value_1, vehicle_model_info, value_7, game_global_pointer_4;
    int value_2, model_info_type_hash;
    uint32 value_3;
    bool value_4;
    uint64 value_5, value_6;
    uint32 *pointer_2;

    game_global_pointer = read_game_global_pointer(GAME_D065280);
    game_global_pointer_2 = read_game_global_pointer(GAME_EA7DAC0);
    game_global_pointer_3 = game_global_pointer_2;
    if (game_global_pointer)
        value_1 = AT(uint64, game_global_pointer, 24);
    else
        value_1 = 0;
    pointer_2 = pointer_1;
    value_2 = arg_1;
    if (value_1 != 0 && game_global_pointer != 0 && game_global_pointer_2 != 0) {
        value_3 = AT(uint32, game_global_pointer, 20);
        value_4 = 0;
        if (value_3 > 0x30D3F)
            return 0;
    } else {
        value_4 = game_global_pointer_2 == 0;
        value_3 = 0;
    }
    value_5 = *pointer_1;
    value_6 = value_3;
    game_global_pointer_4 = game_global_pointer_3;
    while (value_5 < value_6) {
        value_7 = *(uint32 *)(value_1 + 4 * value_5);
        *pointer_2 = value_5 + 1;
        if (!value_4 && value_7 != 0) {
            vehicle_model_info = game_global_pointer_3 + value_7;
            if (*(uint64 *)vehicle_model_info == GAME_A515B30 && AT(uint8, vehicle_model_info, 25) == 1) {
                if (!value_2)
                    return vehicle_model_info;
                model_info_type_hash = get_model_info_type_hash(vehicle_model_info);
                game_global_pointer_3 = game_global_pointer_4;
                value_2 = arg_1;
                pointer_2 = pointer_1;
                if (model_info_type_hash == arg_1)
                    return vehicle_model_info;
            }
        }
        ++value_5;
    }
    return 0;
}

// Returns the paint data hash of a mod token entry.
int64 get_token_paint_data(int64 recipe_token_entry) {
    int64 value_1, value_2, value_4;
    uint32 value_3;

    if ((uint32)is_valid_pointer(recipe_token_entry))
        value_1 = AT(uint64, recipe_token_entry, 48);
    else
        value_1 = 0;
    if ((uint32)is_valid_pointer(value_1))
        value_2 = *(uint64 *)(value_1 + 8LL * AT(uint8, recipe_token_entry, 112));
    else
        value_2 = 0;
    value_3 = 0;
    if ((uint32)is_valid_pointer(value_2))
        value_4 = AT(uint64, value_2, 16);
    else
        value_4 = 0;
    if ((uint32)is_valid_pointer(value_4) && (*(uint64 *)value_4 == GAME_A514238 || *(uint64 *)value_4 == GAME_A5141B8))
        return AT(uint32, value_4, 16);
    return value_3;
}

// Returns a paint's RGB color and its category and finish code.
int64 get_paint_color_and_finish(int64 token_paint_data, int *pointer_1) {
    int64 paint_definition, value_1, i;
    int value_2, value_3, value_4, value_5, value_6;
    uint32 *pointer_2;

    paint_definition = find_paint_definition(token_paint_data);
    if (!paint_definition) {
        *pointer_1 = 228;
        return 0;
    }
    value_1 = AT(uint64, paint_definition, 16);
    *pointer_1 = 228;
    if (!value_1)
        return 0;
    value_2 = AT(uint32, value_1, 28);
    value_3 = 14;
    pointer_2 = &vehicle_paint_data_271530;
    for (i = 0; i != 14; ++i) {
        if (*pointer_2 == AT(uint32, value_1, 24))
            value_3 = i;
        ++pointer_2;
    }
    value_4 = 16 * value_3;
    if (value_2 == -1712162480) {
        value_6 = 8;
        goto LABEL_16;
    }
    if (value_2 == 1118124053) {
        value_6 = 12;
        goto LABEL_16;
    }
    value_5 = 0;
    if (value_2 != 1563321438) {
        value_6 = 4;
    LABEL_16:
        value_5 = value_6;
    }
    *pointer_1 = value_4 | value_5;
    return (AT(uint8, value_1, 20) << 16) | (AT(uint8, value_1, 21) << 8) | (uint32)AT(uint8, value_1, 22);
}

// Finds the paint definition record for a hash.
int64 find_paint_definition(int token_paint_data) {
    int64 game_global_pointer, game_global_pointer_2, value_1, value_4, value_5, i, value_6;
    uint32 value_2;
    bool value_3;

    game_global_pointer = read_game_global_pointer(GAME_D065210);
    game_global_pointer_2 = read_game_global_pointer(GAME_EA7DAC0);
    if (game_global_pointer)
        value_1 = AT(uint64, game_global_pointer, 24);
    else
        value_1 = 0;
    if (value_1 != 0 && game_global_pointer != 0 && game_global_pointer_2 != 0) {
        value_2 = AT(uint32, game_global_pointer, 20);
        value_3 = 0;
        if (value_2 > 0x270F)
            return 0;
    } else {
        value_3 = game_global_pointer_2 == 0;
        value_2 = 0;
    }
    value_5 = value_2;
    for (i = 0; value_5 != i; ++i) {
        value_6 = *(uint32 *)(value_1 + 4 * i);
        if (!value_3 && value_6 != 0) {
            value_4 = game_global_pointer_2 + value_6;
            if (AT(uint32, value_4, 28) == token_paint_data && *(uint64 *)value_4 == GAME_A515BE0)
                return value_4;
        }
    }
    return 0;
}

// Finds or creates a per-vehicle custom paint record and sets its mode.
int64 mark_vehicle_custom_record(int64 *tracked_entity_slot, int squared_rainbow_color) {
    int64 result, value_1, value_2, value_3;

    result = *tracked_entity_slot;
    value_1 = 0;
    value_2 = 0;
    while (value_1 != 38144) {
        value_3 = custom_vehicle_records + value_1;
        if (AT(uint64, custom_vehicle_records, value_1) == result &&
            *(uint64 *)(custom_vehicle_records + value_1 + 8) == tracked_entity_slot[1]) {
            value_2 = custom_vehicle_records + value_1;
            goto LABEL_13;
        }
        if (!value_2) {
            if (AT(uint128, custom_vehicle_records, value_1) != 0)
                value_3 = 0;
            value_2 = value_3;
        }
        value_1 += 256;
    }
    if (!value_2)
        return result;
LABEL_13:
    *(uint64 *)value_2 = result;
    result = tracked_entity_slot[1];
    AT(uint64, value_2, 8) = result;
    AT(uint32, value_2, 16) = squared_rainbow_color;
    AT(uint8, value_2, 222) = 2;
    return result;
}

// Saves or reapplies three vehicle recipes.
int64 sync_vehicle_wheel_recipes(int64 tracked_entity_slot, int64 arg_1) {
    int64 result, value_1, i, vehicle_part;
    uint32 value_2;

    result = get_entity_from_handle((uint64 *)tracked_entity_slot);
    if (result) {
        result = game_A9CB50(AT(uint32, result, 156));
        if (result) {
            value_1 = result;
            for (i = 0;; i += 4) {
                if (i == 12)
                    return result;
                vehicle_part = find_vehicle_part_of_slot(value_1, *(uint32 *)((char *)&data_272264 + i));
                if (vehicle_part)
                    result = AT(uint32, vehicle_part, 28);
                else
                    result = 0;
                value_2 = *(uint32 *)((char *)&data_2682e0 + i + 72);
                if ((uint32)arg_1) {
                    *(uint32 *)(tracked_entity_slot + i + 20) = result;
                } else {
                    if ((uint32)result != value_2)
                        continue;
                    value_2 = *(uint32 *)(tracked_entity_slot + i + 20);
                }
                if ((uint32)result != value_2) {
                    if ((uint32)result)
                        result =
                            call_native_int(NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE, (int128 *)tracked_entity_slot, 3, (uint32)result, 0, 0);
                    if (value_2)
                        result = call_native_int(NATIVE_ADD_MOD_ITEM_TO_VEHICLE, (int128 *)tracked_entity_slot, 3, value_2, 0, 0);
                }
            }
        }
    }
    return result;
}

// Returns the color of a particular fitted part.
int64 get_vehicle_part_color(int64 arg_1) {
    int64 entity, value_1, vehicle_part;
    uint32 value_2, token_paint_data_2;
    int token_paint_data;
    int buffer_1[5];

    entity = get_entity_from_handle((uint64 *)arg_1);
    if ((uint32)is_entity_vehicle(entity) && (value_1 = game_A9CB50(AT(uint32, entity, 156))) != 0) {
        vehicle_part = find_vehicle_part_of_slot(value_1, -38467381);
        value_2 = 0;
        if (vehicle_part) {
            token_paint_data = get_token_paint_data(vehicle_part);
            if (token_paint_data) {
                token_paint_data_2 = token_paint_data;
                if (find_paint_definition(token_paint_data))
                    return (uint32)get_paint_color_and_finish(token_paint_data_2, buffer_1) | 0x1000000;
            }
        }
    } else {
        return 0;
    }
    return value_2;
}

// ============================================================================
//  Number Plates
// ============================================================================

// Puts a new vehicle into a ring that waits for its plate.
int64 queue_plate_for_vehicle(int128 *pointer_1) {
    int value_1;
    uint32 current_menu_frame_counter;
    int128 wide_1;
    char *text_1;

    value_1 = vehicle_paint_int_2df6e0++ & 7;
    current_menu_frame_counter = menu_frame_counter;
    wide_1 = *pointer_1;
    text_1 = (char *)&tracked_plate_vehicles + (uint32)(32 * value_1);
    *(uint128 *)text_1 = wide_1;
    *((uint64 *)text_1 + 2) = current_menu_frame_counter;
    *((uint64 *)text_1 + 3) = 0;
    return apply_queued_plate(text_1);
}

// Sets the plate once the queued vehicle is ready.
int64 apply_queued_plate(int64 spawned_entity_slot) {
    int64 entity, result, value_1, value_2, value_3;

    entity = get_entity_from_handle((uint64 *)spawned_entity_slot);
    result = (uint32)menu_frame_counter;
    if (entity && AT(uint8, entity, 48) == 2 &&
        (result = (uint32)(menu_frame_counter - AT(uint32, spawned_entity_slot, 16)), (uint32)result <= 0x5A) &&
        (!is_plate_skip_current_car ||
         (result = is_same_handle(spawned_entity_slot, (uint64 *)(vehicle_shared_state + 2968)), !(uint32)result))) {
        result = is_entity_vehicle(entity);
        if ((uint32)result) {
            if (!AT(uint64, spawned_entity_slot, 24)) {
                value_2 = game_A9B3A0(AT(uint32, entity, 156));
                if ((uint32)is_valid_pointer(value_2)) {
                    value_3 = AT(uint64, value_2, 1288);
                    if (value_3 != 0x2020202020202020LL &&
                        (value_3 || (uint32)get_vehicle_part_value(entity, -1573278670) == -2125425414)) {
                        AT(uint64, value_2, 1288) = 0x2020202020202020LL;
                        AT(uint8, value_2, 1296) |= 1u;
                    }
                }
            }
            result = get_vehicle_drawable(entity);
            if (result) {
                value_1 = result;
                if (result != AT(uint64, spawned_entity_slot, 24)) {
                    result = set_number_plate_text(entity, &data_265828);
                    if ((uint32)result)
                        AT(uint64, spawned_entity_slot, 24) = value_1;
                }
            }
        }
    } else {
        *(uint128 *)spawned_entity_slot = 0u;
    }
    return result;
}

// Writes a text onto a vehicle's number plate.
int64 set_number_plate_text(int64 entity, int64 arg_1) {
    int64 value_1, value_3, value_4, value_5, value_6, value_7, value_13, value_15, value_17, value_18, value_19, value_20, value_21, j;
    int64 value_22, value_24, value_26, value_29, value_30, value_31, value_32, value_33, value_34, value_35;
    uint32 value_2;
    uint64 i, value_10, value_11, value_12;
    char value_8, value_9, value_16, value_27, value_36;
    bool value_14;
    int value_23, value_25, value_28, value_37;
    Vec256 vector_1;
    uint64 *plate_material_data;
    uint64 *plate_material_data_2;
    uint8 *pointer_1;
    uint8 buffer_1[8];
    uint64 *plate_material_data_3;

    value_29 = 0;
    plate_material_data = find_plate_material_data(entity, &value_29);
    value_1 = game_A9B3A0(AT(uint32, entity, 156));
    value_2 = 0;
    plate_material_data_3 = plate_material_data;
    if (plate_material_data) {
        value_3 = value_1;
        if ((uint32)is_valid_pointer(value_1)) {
            value_4 = plate_material_data_3[17];
            if ((uint32)is_valid_pointer(value_4)) {
                value_5 = AT(uint64, value_4, 16);
                if ((uint32)is_valid_pointer(value_5)) {
                    if (AT(uint16, value_5, 24)) {
                        for (i = 0;; ++i) {
                            value_8 = AT(uint8, arg_1, i);
                            if (!value_8 || i >= 8)
                                break;
                            value_9 = value_8 - 32;
                            if ((uint8)(value_8 - 97) >= 0x1Au)
                                value_9 = AT(uint8, arg_1, i);
                            buffer_1[i] = value_9;
                        }
                        while (1) {
                            value_10 = i;
                            if (i-- == 0)
                                break;
                            if (buffer_1[value_10 - 1] != 32)
                                goto LABEL_15;
                        }
                        LOW32(value_10) = 0;
                    LABEL_15:
                        value_11 = (uint32)((8 - (int)value_10) / 2);
                        value_12 = 0;
                        value_13 = (int)value_11 + (int)value_10;
                        while (value_12 != 8) {
                            value_6 = 32;
                            if (value_12 >= value_11) {
                                value_6 = 32;
                                if ((int64)value_12 < value_13)
                                    value_6 = (uint32)(char)buffer_1[value_12 - value_11];
                            }
                            value_14 =
                                (uint32)(value_6 - 65) <= 0x19 && (int)value_6 - 65 < AT(uint8, value_5, 87) - AT(uint8, value_5, 85);
                            value_7 = (uint32)value_6;
                            if (!value_14)
                                value_7 = 32;
                            if ((uint32)(value_6 - 48) < 0xA)
                                value_7 = (uint32)value_6;
                            *((uint8 *)&value_35 + value_12++) = value_7;
                        }
                        value_15 = 0;
                        value_36 = 0;
                        vector_1 = vehicle_paint_block_245260;
                        while (value_15 != 8) {
                            value_16 = *((uint8 *)&value_35 + value_15);
                            if (value_16 < 65) {
                                if (value_16 < 48)
                                    LOW8(value_13) = AT(uint8, value_5, 87);
                                else
                                    LOW8(value_13) = AT(uint8, value_5, 84) + value_16 - 48;
                            } else {
                                LOW8(value_13) = AT(uint8, value_5, 85) + value_16 - 65;
                            }
                            *((uint8 *)&vector_1.m256_f32[4] + value_15++) = value_13;
                        }
                        pointer_1 = (uint8 *)value_5;
                        value_34 = value_3;
                        value_30 = 0;
                        value_28 = 0;
                        ((void (*)(Vec256 *, int64 *, int *, int64, int64, int64, double))game_810E920)(
                            &vector_1, &value_30, &value_28, value_13, value_6, value_7, AS_DOUBLE(0x100000000LL));
                        value_17 = value_30;
                        plate_material_data_2 = plate_material_data_3;
                        plate_material_data_3[20] = value_30;
                        value_37 = *((uint32 *)plate_material_data_2 + 42);
                        value_18 = AT(uint32, value_29, 2116);
                        value_33 = AT(uint64, value_29, 2120);
                        if ((uint32)value_18 >= 0x40)
                            value_18 = 64;
                        value_19 = 0;
                        value_32 = value_18;
                        while (value_19 != value_32) {
                            value_31 = value_19;
                            value_20 = *(uint64 *)(value_33 + 8 * value_19);
                            if ((uint32)is_valid_pointer(value_20) && (AT(uint8, value_20, 155) & 2) != 0) {
                                value_21 = AT(uint32, value_20, 20);
                                if ((uint32)value_21 >= 0x40)
                                    value_21 = 64;
                                for (j = 0; value_21 != j; ++j) {
                                    value_22 = *(uint64 *)(value_20 + 8 * j + 24);
                                    if ((uint32)is_valid_pointer(value_22) && (uint64 *)(value_22 + 328) != plate_material_data_3) {
                                        value_23 = value_37;
                                        AT(uint64, value_22, 488) = value_17;
                                        AT(uint32, value_22, 496) = value_23;
                                    }
                                }
                            }
                            value_19 = value_31 + 1;
                        }
                        value_24 = value_34;
                        value_27 = 0;
                        value_26 = AT(uint64, value_34, 1288);
                        write_log_line("plate was '%s' font %d %d %d", (const char *)&value_26, pointer_1[84], pointer_1[85],
                                       pointer_1[87]);
                        value_25 = value_37;
                        AT(uint64, value_24, 1288) = value_35;
                        AT(uint8, value_24, 1296) |= 1u;
                        write_log_line("plate '%s' glyphs %x %x col %x", (const char *)&value_35, HIGH32(value_30), value_30, value_25);
                        return 1;
                    }
                }
            }
        }
    }
    return value_2;
}

// Finds the plate data inside a vehicle's drawable.
uint64 *find_plate_material_data(int64 entity, int64 *pointer_1) {
    int64 vehicle_drawable, value_1, value_2, value_3, value_4, value_5, i, value_6, value_7, value_8, value_9;
    uint64 *result;
    int64 *pointer_2;

    vehicle_drawable = get_vehicle_drawable(entity);
    if (!vehicle_drawable)
        return 0;
    *pointer_1 = vehicle_drawable;
    value_1 = AT(uint64, vehicle_drawable, 2120);
    value_2 = AT(uint32, vehicle_drawable, 2116);
    value_9 = value_1;
    if ((uint32)value_2 >= 0x40)
        value_2 = 64;
    value_3 = 0;
    value_8 = value_2;
    result = 0;
    while (value_3 != value_8) {
        value_7 = value_3;
        value_4 = *(uint64 *)(value_9 + 8 * value_3);
        if ((uint32)is_valid_pointer(value_4) && (AT(uint8, value_4, 155) & 2) != 0) {
            value_5 = AT(uint32, value_4, 20);
            if ((uint32)value_5 >= 0x40)
                value_5 = 64;
            for (i = 0; value_5 != i; ++i) {
                pointer_2 = *(int64 **)(value_4 + 8 * i + 24);
                if ((uint32)is_valid_pointer(pointer_2)) {
                    value_6 = *pointer_2;
                    if ((uint32)is_valid_pointer(*pointer_2)) {
                        if (*(uint32 *)(value_6 - 20) == 9)
                            return pointer_2 + 41;
                    }
                }
            }
        }
        result = 0;
        value_3 = value_7 + 1;
    }
    return result;
}

// ============================================================================
//  Glow And Draw
// ============================================================================

// Returns the drawable of a vehicle.
int64 get_vehicle_drawable(int64 entity) {
    int64 value_1, value_3, result;
    uint64 value_2;
    int is_valid;

    value_1 = game_11B9C30(AT(uint32, entity, 156));
    if (!(uint32)is_valid_pointer(value_1))
        return 0;
    value_2 = AT(uint64, value_1, 8) & 0xFFFFFFFFFFFFFFF0LL;
    if (!(uint32)is_valid_pointer(value_2))
        return 0;
    value_3 = AT(uint64, value_2, 40);
    if (!(uint32)is_valid_pointer(value_3))
        return 0;
    is_valid = is_valid_pointer(AT(uint64, value_3, 2120));
    result = 0;
    if (is_valid)
        return value_3;
    return result;
}

// Returns a gamma-squared rainbow color for a hue position. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
int64 get_squared_rainbow_color(int64 arg_1) {
    int64 value_1;
    int value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_3 = HIGH32(value_1);
    convert_hue_to_rgb(arg_1, (char *)&value_3 + 1);
    value_2 = HIGH8(value_3) * HIGH8(value_3);
    LOW16(value_2) = (uint16)(HIGH8(value_3) * HIGH8(value_3)) / 0xFFu;
    return (((uint16)(BYTE2(value_3) * BYTE2(value_3)) / 0xFFu) << 8) | ((uint16)(BYTE1(value_3) * BYTE1(value_3)) / 0xFFu) |
           (value_2 << 16);
}

// Converts a position on the hue wheel to red, green and blue bytes.
int64 convert_hue_to_rgb(uint32 arg_1, char *text_1) {
    uint16 value_1;
    int64 result;
    uint32 value_2;
    char value_3, value_4, value_5, value_6, value_7;

    value_1 = arg_1 % 0x600;
    result = vehicle_paint_data_2725f0[value_1 / 0xCu] +
             (vehicle_paint_data_2725f0[value_1 / 0xCu + 1] - vehicle_paint_data_2725f0[value_1 / 0xCu]) * (value_1 % 0xCu) / 0xC;
    value_2 = (uint32)result >> 8;
    value_3 = -1;
    switch ((uint32)result >> 8) {
    case 0u:
    case 5u:
        break;
    case 1u:
        value_3 = ~(uint8)result;
        break;
    case 4u:
        value_3 = result;
        break;
    default:
        value_3 = 0;
        break;
    }
    value_4 = result;
    value_5 = 0;
    *text_1 = value_3;
    value_6 = ~(uint8)result;
    if (value_2 - 1 < 2)
        value_4 = -1;
    value_7 = 0;
    if (value_2 == 3)
        value_5 = ~(uint8)result;
    if ((uint32)result < 0x300)
        value_5 = value_4;
    if (value_2 - 3 < 2)
        result = 255;
    text_1[1] = value_5;
    if (value_2 == 5)
        value_7 = value_6;
    if (value_2 - 2 < 3)
        value_7 = result;
    text_1[2] = value_7;
    return result;
}

// Replaces choice 11 with the palette entry nearest the theme color.
int64 resolve_theme_color_index_nine(uint32 arg_1) {
    int64 result;

    result = arg_1;
    if (arg_1 == 11)
        return (uint32)find_nearest_palette_color(0, &data_272720, 9) + 1;
    return result;
}

// Replaces choice 12 with the palette entry nearest the theme color.
int64 resolve_theme_color_index_eleven(uint32 arg_1) {
    int64 result;

    result = arg_1;
    if (arg_1 == 12)
        return (uint32)find_nearest_palette_color(2, &data_272eb0, 11) + 1;
    return result;
}

// Finds the palette entry closest to a theme color.
int64 find_nearest_palette_color(int arg_1, int64 arg_2, int arg_3) {
    int hsv_to_rgb, value_1, value_3;
    int64 value_2;
    uint32 value_4;
    uint8 *pointer_1;
    uint128 buffer_1[3];

    buffer_1[0] = 0u;
    convert_rgb_to_hsv(buffer_1, theme_palette_colors[arg_1] & 0xFFFFFF);
    hsv_to_rgb = convert_hsv_to_rgb(AS(vec_f4, *(float *)buffer_1), *((float *)buffer_1 + 1), 1.0);
    pointer_1 = (uint8 *)(arg_2 + 2);
    value_1 = 0x40000000;
    value_2 = 0;
    value_3 = hsv_to_rgb >> 16;
    value_4 = 0;
    while (arg_3 != value_2) {
        if (2 * (value_3 - *(pointer_1 - 2)) * (value_3 - *(pointer_1 - 2)) +
                4 * (BYTE1(hsv_to_rgb) - *(pointer_1 - 1)) * (BYTE1(hsv_to_rgb) - *(pointer_1 - 1)) +
                3 * ((uint8)hsv_to_rgb - *pointer_1) * ((uint8)hsv_to_rgb - *pointer_1) <
            value_1) {
            value_1 = 2 * (value_3 - *(pointer_1 - 2)) * (value_3 - *(pointer_1 - 2)) +
                      4 * (BYTE1(hsv_to_rgb) - *(pointer_1 - 1)) * (BYTE1(hsv_to_rgb) - *(pointer_1 - 1)) +
                      3 * ((uint8)hsv_to_rgb - *pointer_1) * ((uint8)hsv_to_rgb - *pointer_1);
            value_4 = value_2;
        }
        ++value_2;
        pointer_1 += 3;
    }
    return value_4;
}

// Picks a palette or cycling color and draws it around a vehicle.
int64 draw_colored_vehicle_glow(int64 arg_1, uint32 arg_2) {
    int64 result, value_1;
    char value_2;
    uint64 buffer_1[3];

    result = arg_2 - 11;
    if ((uint32)result >= 0xFFFFFFF6) {
        buffer_1[0] = arg_2 - 11;
        if (arg_2 == 10) {
            convert_hue_to_rgb(menu_frame_counter << ((is_frame_rate_high == 0) + 1), (char *)buffer_1 + 4);
        } else {
            value_1 = 3LL * arg_2;
            value_2 = data_272720[value_1 - 1];
            LOW16(value_1) = *(uint16 *)&data_272720[value_1 - 3];
            BYTE6(buffer_1[0]) = value_2;
            WORD2(buffer_1[0]) = value_1;
        }
        return draw_vehicle_glow_lights(arg_1, (uint16 *)buffer_1 + 2);
    }
    return result;
}

// Probably: packs the palette color of a choice together with a given value.
int64 get_packed_glow_color(int64 arg_1, int arg_2) {
    if ((uint32)(arg_2 - 1) > 0xA)
        return 0;
    else
        return pack_argb_with_value(arg_1, (data_272eb0[3 * arg_2 - 3] << 16) | (data_272eb0[3 * arg_2 - 2] << 8) |
                                               (uint32)data_272eb0[3 * arg_2 - 1]);
}

// Probably: walks a vehicle's render data to its assets and returns a status code.
int64 resolve_vehicle_texture_asset(int64 entity, int arg_1, uint32 *pointer_1) {
    uint32 vehicle_draw_handler, value_10;
    int64 entity_extension, value_1, value_3, value_4, value_8, value_9, value_11, value_13, value_14, value_15, entity_extension_2,
        value_16, value_17, value_18;
    int64 value_19, value_21;
    int value_2, value_5, value_7;
    uint64 value_6, value_12, value_20;
    int128 wide_1;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint64 *pointer_4;
    uint64 *pointer_5;

    vehicle_draw_handler = get_vehicle_draw_handler(entity, &value_15);
    if (!vehicle_draw_handler) {
        entity_extension = get_entity_extension(entity, 9u);
        value_1 = (*(uint64 *)GAME_E0F41C0);
        vehicle_draw_handler = 2;
        if ((uint32)(arg_1 - 327) >= 0xFFFFFEB8) {
            entity_extension_2 = entity_extension;
            value_21 = value_15;
            if ((uint32)is_valid_pointer((*(uint64 *)GAME_E0F41C0))) {
                value_2 = arg_1 < 0 ? find_dependency_texture_index(AT(uint64, value_21, 464))
                                    : find_asset_texture_index(*((uint64 *)&data_2668f0 + 2 * (uint32)arg_1));
                wide_1 = 0u;
                if (value_2) {
                    if (value_2 != (*(uint64 *)GAME_C54F390) && (uint8)game_16C1650(value_1, value_2, &wide_1) &&
                        (uint32)is_valid_heap_pointer(wide_1) && (uint32)is_valid_pointer(*((int64 *)&wide_1 + 1))) {
                        value_3 = value_21 + 432;
                        if (arg_1 < 0)
                            ((void (*)(int64, int128 *, int64))game_16C3220)(value_21 + 432, &wide_1, 321178074);
                        else
                            ((int64 (*)())GAME_16C1C70)(value_21 + 432, &wide_1, 321178074);
                        pointer_2 = (uint32 *)wide_1;
                        if ((uint32)is_valid_heap_pointer(wide_1) &&
                            (value_20 = *((uint64 *)&wide_1 + 1), (uint32)is_valid_pointer(*((int64 *)&wide_1 + 1)))) {
                            value_4 = *pointer_2;
                            value_19 = value_3;
                            *pointer_1 = value_4;
                            vehicle_draw_handler = 3;
                            if ((uint32)(value_4 - 140) >= 0xFFFFFFFE) {
                                value_16 = value_4;
                                if ((uint8)game_16C1E60(pointer_2, value_20, -3, 0)) {
                                    value_5 = game_1532540(AT(uint32, wide_1, 8));
                                    value_6 = (uint32)(value_5 - 1) > 0xFFFFFFFC ? 0LL : game_DF9A20(value_1, value_5, 0);
                                    vehicle_draw_handler = 2;
                                    value_20 = value_6;
                                    if ((uint32)is_valid_heap_pointer(value_6)) {
                                        vehicle_draw_handler = 4;
                                        if ((AT(uint8, value_21, 494) & 8) != 0) {
                                            value_7 = AT(uint16, value_21, 456);
                                            value_17 = AT(uint64, value_21, 448);
                                            if ((uint32)is_valid_pointer(value_17)) {
                                                if ((uint16)(value_7 - 257) >= 0xFF00u && (uint16)value_7 <= AT(uint16, value_21, 458)) {
                                                    value_8 = (uint32)(2 * value_7);
                                                    value_9 = 0;
                                                    value_18 = value_8;
                                                    do {
                                                        if (value_8 == value_9)
                                                            break;
                                                        value_10 = *(uint32 *)(value_17 + 4 * value_9);
                                                        if (value_9) {
                                                            if (value_10 <=
                                                                *(uint32 *)(value_17 + 4LL * (((uint32)value_9 - 2) & 0xFFFFFFFE)))
                                                                break;
                                                        }
                                                        value_11 = game_D0D030(value_19, value_10);
                                                        if (!(uint32)is_valid_pointer(value_11) || AT(uint32, value_11, 24) != value_10)
                                                            break;
                                                        pointer_5 = (uint64 *)value_11;
                                                        pointer_3 = *(uint32 **)(value_11 + 16);
                                                        if (pointer_3) {
                                                            if (!(uint32)is_valid_heap_pointer(pointer_3))
                                                                return vehicle_draw_handler;
                                                            if (*pointer_3 == (uint32)value_16) {
                                                                if (value_10 == 321178074) {
                                                                    value_12 = pointer_5[1];
                                                                    if ((uint32)is_valid_heap_pointer(value_12)) {
                                                                        value_13 = wide_1;
                                                                        if (pointer_3 == (uint32 *)wide_1 && value_12 == value_20)
                                                                            return 0;
                                                                        vehicle_draw_handler = 6;
                                                                        if ((uint32)is_draw_handler_ready(pointer_5, value_21)) {
                                                                            if (!is_menu_shutting_down && !integrity_block_frame &&
                                                                                !game_blocking_state_flags &&
                                                                                AT(uint64, entity_extension_2, 40) == value_21 &&
                                                                                AT(uint64, value_21, 176) == entity) {
                                                                                value_14 = value_19;
                                                                                game_2B10440(value_19, &wide_1, 0, 0, 0);
                                                                                pointer_4 = (uint64 *)game_D0D030(value_14, 321178074);
                                                                                vehicle_draw_handler = 5;
                                                                                if (pointer_4 == pointer_5 && pointer_5[2] == value_13 &&
                                                                                    pointer_5[1] == value_20)
                                                                                    return 0;
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                return vehicle_draw_handler;
                                                            }
                                                        }
                                                        value_8 = value_18;
                                                        value_9 += 2;
                                                    } while (value_10 != 321178074);
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            return 2;
                        }
                    }
                }
            }
        }
    }
    return vehicle_draw_handler;
}

// Draws colored lights through a native along a vehicle's bounds.
int64 draw_vehicle_glow_lights(int64 arg_1, uint16 *pointer_1) {
    int64 entity, entity_2, value_1, result, value_6, value_7, value_8;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    float amount_1, amount_2, amount_3, amount_4, amount_5;
    uint32 value_2;
    int32 value_3;
    Vec128 vector_1, vector_2, vector_4;
    Vec256 vector_3;
    uint64 value_4;
    int value_5;
    Vec128 vector_5;
    uint64 buffer_1[2];

    entity = get_entity_from_handle((uint64 *)arg_1);
    entity_2 = entity;
    if (entity)
        value_1 = AT(uint64, entity, 32);
    else
        value_1 = 0;
    result = is_valid_pointer(value_1);
    if ((uint32)result) {
        result = get_entity_coords_2d(entity_2, (float *)buffer_1);
        wide_1 = AT(uint32, value_1, 64);
        *(float *)&wide_1 = AT(float, value_1, 64) * 0.89999998;
        wide_2 = AT(uint32, value_1, 68);
        *(float *)&wide_2 = *(float *)&wide_2 * 0.80000001;
        amount_4 = AT(float, entity_2, 120);
        amount_1 = AT(float, value_1, 56);
        value_2 = 0;
        wide_6 = wide_1;
        wide_4 = wide_2;
        amount_5 = amount_1 + 0.1;
        LOW32(wide_3) = 0x80000000;
        DWORD1(wide_3) = 0x80000000;
        DWORD2(wide_3) = 0x80000000;
        HIGH32(wide_3) = 0x80000000;
        wide_5 = wide_1 ^ wide_3;
        wide_7 = wide_2 ^ wide_3;
        vector_4 = (Vec128)buffer_1[0];
        while (value_2 != 4) {
            value_3 = wide_5;
            if (value_2)
                value_3 = wide_6;
            vector_1.m128_i32[0] = wide_4;
            if (value_2 != 3)
                vector_1.m128_i32[0] = wide_7;
            if (value_2 < 2)
                vector_1.m128_i32[0] = 0;
            else
                *(float *)&value_3 = 0.0;
            memset(&vector_3, 0, sizeof(vector_3));
            vector_2.m128_i32[0] = value_3;
            vector_2.m128_i32[1] = value_3;
            vector_2.m128_i32[2] = value_3;
            vector_2.m128_i32[3] = value_3;
            vector_1.m128_i32[1] = vector_1.m128_i32[0];
            vector_1.m128_i32[2] = vector_1.m128_i32[0];
            vector_1.m128_i32[3] = vector_1.m128_i32[0];
            amount_2 = (float)((float)(vector_1.m128_f32[0] * AT(float, entity_2, 88)) +
                               (float)((float)(*(float *)&value_3 * AT(float, entity_2, 72)) + amount_4)) +
                       amount_5;
            value_4 =
                v_fmadd213ps(vector_1, (Vec128)AT(uint64, entity_2, 80), v_fmadd213ps((Vec128)AT(uint64, entity_2, 64), vector_2, vector_4))
                    .m128_u64[0];
            amount_3 = amount_2;
            value_5 = 0;
            vector_5 = v_pmovzxbq((Vec128)*pointer_1);
            value_6 = *((uint8 *)pointer_1 + 2);
            value_7 = 1080033280;
            value_8 = 1086324736;
            result = call_native_guarded(NATIVE_DRAW_LIGHT_WITH_RANGE, &value_4, 7u, &vector_3);
            ++value_2;
        }
    }
    return result;
}

// Combines an opaque color and a 32-bit value into one 64-bit number.
uint64 pack_argb_with_value(uint32 arg_1, uint32 arg_2) {
    return ((uint64)((swap_bytes32(arg_2) >> 8) + 0x1000000) << 32) | arg_1;
}

// Probably: validates a vehicle's component 9 object and returns a status code.
int64 get_vehicle_draw_handler(int64 entity, uint64 *pointer_1) {
    int64 entity_extension, result;
    int is_valid;
    uint64 *pointer_2;

    if ((uint32)is_valid_pointer(entity) && AT(uint8, entity, 48) == 2)
        entity_extension = get_entity_extension(entity, 9u);
    else
        entity_extension = 0;
    if ((uint32)is_valid_pointer(entity_extension))
        pointer_2 = *(uint64 **)(entity_extension + 40);
    else
        pointer_2 = 0;
    *pointer_1 = 0;
    is_valid = is_valid_pointer(pointer_2);
    result = 1;
    if (is_valid) {
        if (*pointer_2 == GAME_A786EF0 && pointer_2[22] == entity) {
            *pointer_1 = pointer_2;
            result = 6;
            if (pointer_2[54] == GAME_A786858 && (uint64 *)pointer_2[62] == pointer_2 && (uint64 *)pointer_2[87] == pointer_2)
                return ((int)(AT(uint32, entity_extension, 24) << 23) >> 31) & 6;
        }
    }
    return result;
}

// Probably: searches an asset's parameter list for one key and returns its index.
int64 find_dependency_texture_index(int64 arg_1) {
    int is_valid_heap_pointer_2;
    int64 result, value_2, value_3;
    uint64 value_1;
    uint32 value_4;

    is_valid_heap_pointer_2 = is_valid_heap_pointer(arg_1);
    result = 0;
    if (is_valid_heap_pointer_2) {
        value_1 = AT(uint32, arg_1, 4);
        if (value_1 <= 0x100) {
            value_2 = 2 * value_1;
            result = 0;
            value_3 = 0;
            while (value_2 != value_3) {
                value_3 += 2;
                if (*(uint32 *)(arg_1 + 4LL * (uint32)value_3) == 321178074) {
                    value_4 = game_1532540(*(uint32 *)(arg_1 + 4 * value_3 + 4));
                    result = 0;
                    if (value_4 - 1 < 0xFFFFFFFD)
                        return value_4;
                    return result;
                }
            }
        }
    }
    return result;
}

// Probably: loads an asset record by name and searches it for the same key.
int64 find_asset_texture_index(int64 arg_1) {
    int64 value_1, value_4;
    uint64 value_2;
    int value_3;

    value_1 = (*(uint64 *)GAME_E0F41C0);
    if ((uint32)is_valid_pointer((*(uint64 *)GAME_E0F41C0)))
        value_2 = game_DD36A0(value_1, arg_1, 9);
    else
        value_2 = 0;
    if (!(uint32)is_valid_heap_pointer(value_2))
        return 0;
    value_3 = game_1532540(AT(uint32, value_2, 12));
    if ((uint32)(value_3 + 2) < 3)
        return 0;
    value_4 = game_DF9A20(value_1, value_3, 168);
    return find_dependency_texture_index(value_4);
}

// Probably: validates an object's linked render data and a count limit.
int64 is_draw_handler_ready(uint64 *pointer_1, int64 arg_1) {
    int64 value_1, value_3, value_4;
    uint32 value_2;

    value_1 = *pointer_1;
    value_2 = 0;
    if ((uint32)is_valid_pointer(*pointer_1)) {
        if (*(uint64 *)value_1 == GAME_A381800 && AT(uint64, value_1, 64) == arg_1 && *(uint64 **)(value_1 + 72) == pointer_1 &&
            AT(uint32, value_1, 120) == 1) {
            value_3 = AT(uint64, value_1, 104);
            value_4 = (*(uint64 *)GAME_B210E58);
            if ((uint32)is_valid_pointer(value_3)) {
                if (AT(uint64, value_3, 8) == value_1 && (uint32)is_valid_pointer(value_4) &&
                    (uint32)is_valid_pointer(*(uint64 *)value_4) && (uint32)is_valid_pointer(AT(uint64, value_4, 32)))
                    return AT(uint32, value_4, 24) < 0xFFFFFEu;
            }
        }
    }
    return value_2;
}

// Puts the menu's logo texture on the wheels or restores the original.
char apply_wheel_logo_texture(int64 arg_1, int64 arg_2, int64 arg_3, int arg_4) {
    int value_1, value_2, value_4, value_5, value_6;
    int64 texture_registry_entry, value_7, value_10, value_11;
    bool value_3;
    char value_8, value_9;
    int128 wide_1, wide_2;
    int64 *texture_registry_entry_2;
    const char *text;
    const char *text_2;
    char *text_3;
    const char *text_4;

    value_1 = arg_2;
    texture_registry_entry = get_texture_registry_entry();
    texture_registry_entry_2 = (int64 *)texture_registry_entry;
    if (arg_4) {
        if (AT(uint32, arg_1, 16))
            goto LABEL_23;
        value_2 = game_2CCF2F0(arg_2);
        AT(uint8, arg_1, 24) = 0;
        if (value_2 == -1) {
            value_10 = 0;
            wide_1 = block_2420a0;
            wide_2 = 0u;
            value_11 = arg_2;
            value_2 = game_71712A0(&value_10);
            value_3 = value_2 == -1;
            AT(uint8, arg_1, 24) = value_2 != -1;
        } else {
            value_3 = 1;
        }
        value_5 = value_2;
        value_6 = value_2 + 1;
        text_3 = "game's";
        text_4 = "ours";
        AT(uint32, arg_1, 16) = value_6;
        if (!value_6)
            text_3 = "REFUSED";
        if (value_3)
            text_4 = text_3;
        LOW8(texture_registry_entry) = write_log_line("rwheel: key %x registration %x (%s)", value_1, value_5, text_4);
        if (AT(uint32, arg_1, 16)) {
        LABEL_23:
            if (texture_registry_entry_2 && arg_3) {
                value_7 = *texture_registry_entry_2;
                if (*texture_registry_entry_2 == arg_3)
                    return texture_registry_entry;
                if (*(uint64 *)arg_1 && value_7 == AT(uint64, arg_1, 8)) {
                    AT(uint64, arg_1, 8) = arg_3;
                    *texture_registry_entry_2 = arg_3;
                    is_texture_update_pending = is_radio_station_list_needed != 0;
                    LOW8(texture_registry_entry) = write_log_line("rwheel: logo %x -> %x", value_7, arg_3);
                    return texture_registry_entry;
                }
                if ((uint64)(value_7 - 0x10000) >> 16 <= 0x7FFFFFFE && (uint16)(AT(uint16, value_7, 56) - 4097) >= 0xF000u &&
                    (uint16)(AT(uint16, value_7, 58) - 4097) > 0xEFFFu) {
                    *(uint64 *)arg_1 = value_7;
                    AT(uint64, arg_1, 8) = arg_3;
                    *texture_registry_entry_2 = arg_3;
                    is_texture_update_pending = is_radio_station_list_needed != 0;
                    LOW8(texture_registry_entry) =
                        write_log_line("rwheel: logo slot %x: %x (%ux%u) -> ours %x", (uint32)texture_registry_entry_2, value_7,
                                       AT(uint16, value_7, 56), AT(uint16, value_7, 58), arg_3);
                    return texture_registry_entry;
                }
                value_9 = AT(uint8, arg_1, 25);
                if ((value_9 & 2) == 0) {
                    write_log_line("rwheel: slot %x holds %x, not a texture: left alone", (uint32)texture_registry_entry_2, value_7);
                    value_9 = AT(uint8, arg_1, 25);
                }
                LOW8(texture_registry_entry) = value_9 | 2;
            } else {
                value_8 = AT(uint8, arg_1, 25);
                if ((value_8 & 1) == 0) {
                    write_log_line("rwheel: key %x waiting: our tex %x slot %x (open the menu once: it draws our image)", value_1, arg_3,
                                   (uint32)texture_registry_entry_2);
                    value_8 = AT(uint8, arg_1, 25);
                }
                LOW8(texture_registry_entry) = value_8 | 1;
            }
            AT(uint8, arg_1, 25) = texture_registry_entry;
        }
    } else {
        texture_registry_entry = *(uint64 *)arg_1;
        if (*(uint64 *)arg_1) {
            text = "gone (unloaded): nothing to restore";
            if (texture_registry_entry_2 && *texture_registry_entry_2 == AT(uint64, arg_1, 8)) {
                text = "restored";
                *texture_registry_entry_2 = texture_registry_entry;
            }
            write_log_line("rwheel: logo slot %x %s", (uint32)texture_registry_entry_2, text);
            *(uint64 *)arg_1 = 0;
            LOW8(texture_registry_entry) = menu_frame_counter + 10;
            AT(uint32, arg_1, 20) = menu_frame_counter + 10;
        }
        value_4 = AT(uint32, arg_1, 16);
        if (value_4) {
            LOW8(texture_registry_entry) = menu_frame_counter;
            if (menu_frame_counter - AT(uint32, arg_1, 20) >= 0) {
                if (AT(uint8, arg_1, 24)) {
                    game_4536B60(value_4 - 1);
                    value_4 = AT(uint32, arg_1, 16);
                    text_2 = "freed";
                    if (!AT(uint8, arg_1, 24))
                        text_2 = "dropped (game's)";
                } else {
                    text_2 = "dropped (game's)";
                }
                LOW8(texture_registry_entry) = write_log_line("rwheel: registration %x %s", value_4 - 1, text_2);
                AT(uint32, arg_1, 16) = 0;
                AT(uint8, arg_1, 25) = 0;
            }
        }
    }
    return texture_registry_entry;
}

// Returns the registry entry of a texture if it is valid.
int64 get_texture_registry_entry(void) {
    int64 value_1, game_global_pointer, value_2, result, pointer_checked, pointer_checked_2;
    uint8 value_3, value_4;

    value_1 = game_CD8E00();
    game_global_pointer = read_game_global_pointer(GAME_EB6F230);
    if ((uint64)(value_1 - 0x10000) >> 16 >= 0x7FFFFFFF || game_global_pointer == 0)
        return 0;
    value_2 = 16 * (uint32)AT(uint16, value_1, 6);
    value_3 = *(uint8 *)(game_global_pointer + value_2 + 12);
    value_4 = *(uint8 *)(game_global_pointer + value_2 + 14);
    if (value_3 >= value_4) {
        if (!value_4)
            return 0;
    } else if (!value_3) {
        return 0;
    }
    pointer_checked = value_2 + game_global_pointer;
    pointer_checked_2 = read_pointer_checked(pointer_checked);
    result = 0;
    if ((uint64)(pointer_checked_2 - 0x10000) < 0x7FFFFFFF0000LL)
        return pointer_checked;
    return result;
}

// Returns the texture behind a pointer chain only if it is 128 by 128.
int64 get_128_pixel_texture(int64 arg_1) {
    int64 pointer_checked_2, pointer_checked_3, pointer_checked_4, result;
    uint64 *pointer_checked;

    if (!arg_1)
        return 0;
    pointer_checked = (uint64 *)read_pointer_checked(arg_1 + 16);
    if (!pointer_checked)
        return 0;
    if (*pointer_checked != GAME_A7E5C50)
        return 0;
    pointer_checked_2 = read_pointer_checked((int64)(pointer_checked + 12));
    if (!pointer_checked_2)
        return 0;
    pointer_checked_3 = read_pointer_checked(pointer_checked_2);
    if (!pointer_checked_3)
        return 0;
    pointer_checked_4 = pointer_checked_3;
    if (AT(uint16, pointer_checked_3, 56) != 128)
        return 0;
    result = 0;
    if (AT(uint16, pointer_checked_4, 58) == 128)
        return pointer_checked_4;
    return result;
}

// Squares each color channel to convert toward linear color.
int64 square_color_channels(uint32 arg_1) {
    int value_1, value_2;
    uint32 value_3, value_4, value_5;

    value_1 = 16;
    value_2 = 0;
    value_3 = 0;
    while (value_1 != -8) {
        value_4 = arg_1 >> value_1;
        value_1 -= 8;
        value_5 = ((uint16)((uint8)value_4 * (uint8)value_4 + 127) / 0xFFu) << value_2;
        value_2 += 8;
        value_3 |= value_5;
    }
    return value_3;
}

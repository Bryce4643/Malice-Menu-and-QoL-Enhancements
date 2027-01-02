// ============================================================================
//  Game Names
//  Names of models, weapons and items.
//
//  In this file:
//    Game Names                                   19
// ============================================================================

#include "functions.h"

// ============================================================================
//  Game Names
// ============================================================================

// Stores the functions used to look up texts.
int64 set_model_name_source(int64 arg_1) {
    int64 result;

    result = AT(uint64, arg_1, 16);
    long_20fbc0 = result;
    block_20fbb0 = *(uint128 *)arg_1;
    return result;
}

// Stores the 32-byte table of functions for reading game data.
void set_game_type_reader_functions(int128 *pointer_1) {
    int128 wide_1;

    wide_1 = *pointer_1;
    game_names_block_226ce0 = pointer_1[1];
    game_names_block_226cd0 = wide_1;
}

// Probably: finds an entry of a table by small index and number and decodes it.
int64 read_game_table_entry(uint32 arg_1, uint32 arg_2, int64 arg_3, int64 arg_4) {
    int64 result, value_1;
    int value_2, value_3, value_4;
    uint64 buffer_1[2];
    int64 (*value_5)(int64, uint64 *);

    AT(uint128, arg_4, 32) = 0;
    AT(uint128, arg_4, 16) = 0;
    *(uint128 *)arg_4 = 0;
    AT(uint32, arg_4, 48) = 0;
    result = 0;
    if (arg_1 <= 0xFE && *((uint64 *)&game_names_block_226cd0 + 1)) {
        if (8LL * arg_1 + *((uint64 *)&game_names_block_226cd0 + 1)) {
            memcpy_import();
            value_1 = buffer_1[0];
            if ((uint64)(buffer_1[0] - 0x10000LL) >> 16 > 0x7FFFFFFE)
                return 0;
            memcpy_import();
            memcpy_import();
            value_2 = buffer_1[0] & 1;
            buffer_1[0] = (uint32)(value_2 + 3);
            if (!value_2)
                arg_3 = arg_2;
            buffer_1[1] = arg_3;
            memcpy_import();
            memcpy_import();
            value_3 = (uint32)0x3FFFFFLL & value_5(value_1, buffer_1);
            if (value_3 == (uint32)0x3FFFFFLL) {
                return 0;
            } else {
                AT(uint32, arg_4, 48) = value_3;
                value_4 = value_3;
                memcpy_import();
                return decode_game_data_reference(((uint32)value_5 + value_4) & 0xFFFFFFF, (uint32 *)arg_4);
            }
        } else {
            return 0;
        }
    }
    return result;
}

// Reads a reference from game memory and fills a record with its target.
int64 decode_game_data_reference(uint32 arg_1, uint32 *pointer_1) {
    uint32 value_1, value_2, value_4, value_6, value_8;
    int64 game_table_pointer, value_3, value_5, value_7;
    int64 (*value_9)(int64, uint64);

    if (!(uint64)game_names_block_226ce0)
        return 0;
    memcpy_import();
    if ((uint64)value_9 - 0x800000000000LL < 0xFFFF800000010000LL)
        return 0;
    memcpy_import();
    value_2 = (uint32)value_9;
    *pointer_1 = (uint32)value_9;
    if ((uint32)value_9 <= 0xFFFF && *((uint64 *)&game_names_block_226ce0 + 1)) {
        value_2 = (*((int64(**)(uint64, int64)) & game_names_block_226ce0 + 1))(arg_1, (int64)value_9 + 4 * arg_1);
        *pointer_1 = value_2;
    }
    value_1 = 0;
    if (value_2 >= (uint32)0x10000LL && (uint16)value_2 != 0xFFFF) {
        game_table_pointer = resolve_game_table_pointer(HIGH16(value_2));
        *((uint64 *)pointer_1 + 2) = game_table_pointer;
        if (game_table_pointer) {
            memcpy_import();
            *((uint64 *)pointer_1 + 5) = value_9;
            value_3 = *((uint64 *)pointer_1 + 2);
            value_4 = *pointer_1;
            memcpy_import();
            memcpy_import();
            pointer_1[1] = value_9(value_3, value_4);
            value_5 = *((uint64 *)pointer_1 + 2);
            value_6 = *pointer_1;
            memcpy_import();
            memcpy_import();
            *((uint64 *)pointer_1 + 1) = value_9(value_5, value_6);
            value_7 = *((uint64 *)pointer_1 + 2);
            value_8 = *pointer_1;
            memcpy_import();
            memcpy_import();
            *((uint64 *)pointer_1 + 3) = ((int64 (*)(int64, uint64, uint32 *))value_9)(value_7, value_8, pointer_1 + 8);
            LOW8(value_1) = 1;
            return value_1;
        }
        return 0;
    }
    return value_1;
}

// Probably: returns a count for a table index after checking the pointers.
int64 get_game_table_count(uint32 arg_1) {
    int64 result;

    result = 0;
    if (arg_1 <= 0xFE && *((uint64 *)&game_names_block_226cd0 + 1)) {
        if (8LL * arg_1 + *((uint64 *)&game_names_block_226cd0 + 1)) {
            memcpy_import();
            return 0;
        }
    }
    return result;
}

// Reads the entry at an offset inside a table with a given index.
int64 read_game_table_offset_entry(uint32 arg_1, int arg_2, int64 arg_3) {
    int64 result, value_1;
    int value_2;

    AT(uint128, arg_3, 32) = 0;
    AT(uint128, arg_3, 16) = 0;
    *(uint128 *)arg_3 = 0;
    AT(uint32, arg_3, 48) = arg_2;
    result = 0;
    if (arg_1 <= 0xFE && *((uint64 *)&game_names_block_226cd0 + 1)) {
        if (8LL * arg_1 + *((uint64 *)&game_names_block_226cd0 + 1)) {
            memcpy_import();
            if ((uint64)(value_1 - 0x10000) >> 16 > 0x7FFFFFFE) {
                return 0;
            } else {
                memcpy_import();
                return decode_game_data_reference(value_2 + arg_2, (uint32 *)arg_3);
            }
        } else {
            return 0;
        }
    }
    return result;
}

// Probably: calls a stored reader twice on a record and returns the first value.
int64 read_game_record_field(int *pointer_1) {
    int64 value_2, value_5;
    uint32 value_3, value_4, value_6;
    int64 (*value_1)(int64, uint64);
    int64 (*value_7)(int64, uint64);

    value_2 = *((uint64 *)pointer_1 + 2);
    if (value_2) {
        value_3 = *pointer_1;
        memcpy_import();
        memcpy_import();
        value_4 = value_7(value_2, value_3);
        value_5 = *((uint64 *)pointer_1 + 2);
        value_6 = *pointer_1;
        memcpy_import();
        memcpy_import();
        value_7(value_5, value_6);
    } else {
        return 0;
    }
    return value_4;
}

// Checks the record's table and method and calls it with an offset.
int64 call_game_record_method(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4) {
    int64 value_1, value_2, value_3, value_4;
    int64 (*value_5)(int64, int64, int64, int64, uint64);

    value_1 = -1;
    if (arg_4 <= (uint32)0x10000LL) {
        if (AT(uint64, arg_1, 16)) {
            if (resolve_game_table_pointer(AT(uint16, arg_1, 2)) == AT(uint64, arg_1, 16)) {
                memcpy_import();
                if (value_5 == *(int64(**)(int64, int64, int64, int64, uint64))(arg_1 + 40)) {
                    value_2 = AT(uint64, arg_1, 16);
                    value_4 = AT(uint64, arg_1, 24);
                    value_3 = AT(uint64, arg_1, 32) + arg_2;
                    memcpy_import();
                    memcpy_import();
                    return value_5(value_2, value_4, value_3, arg_3, arg_4);
                }
            }
        }
    }
    return value_1;
}

// Returns a checked pointer for a table entry below the count.
int64 resolve_game_table_pointer(uint32 arg_1) {
    int64 value_1, result;
    int64 (*value_2)(char *, char *);

    if (!(uint64)game_names_block_226cd0)
        return 0;
    memcpy_import();
    if ((uint64)value_2 - 0x800000000000LL < 0xFFFF800000010000LL)
        return 0;
    memcpy_import();
    if ((uint16)value_2 <= arg_1)
        return 0;
    memcpy_import();
    if ((uint64)value_2 - 0x800000000000LL < 0xFFFF800000010000LL || (memcpy_import(), (uint64)value_2 - 0x10000 >= 0x7FFFFFFF0000LL)) {
        value_1 = 0;
    } else {
        memcpy_import();
        memcpy_import();
        value_1 = value_2((char *)value_2, (char *)value_2 + 120);
    }
    result = 0;
    if ((uint64)(value_1 - 0x10000) < 0x7FFFFFFF0000LL)
        return value_1;
    return result;
}

// Stores the 40-byte table of functions for names.
int64 set_string_store_functions(int64 arg_1) {
    int64 result;
    int128 wide_1;

    result = AT(uint64, arg_1, 32);
    game_names_long_22ed40 = result;
    wide_1 = *(uint128 *)arg_1;
    game_names_block_22ed30 = AT(uint128, arg_1, 16);
    game_names_block_22ed20 = wide_1;
    return result;
}

// Calls the stored reader and writes one byte of its result.
bool read_game_name_flag(uint8 *pointer_1) {
    int64 value_1;

    value_1 = game_names_block_22ed20;
    if ((uint64)game_names_block_22ed20) {
        memcpy_import();
    }
    return value_1 != 0;
}

// Reads a pointer and two counts of a game array and checks them.
char read_game_array_header(int64 arg_1) {
    char result;
    int64 value_1;
    uint16 value_2, value_3;

    if (!*((uint64 *)&game_names_block_22ed20 + 1))
        return 0;
    memcpy_import();
    memcpy_import();
    memcpy_import();
    if ((uint64)(value_1 - 0x10000) >> 16 > 0x7FFFFFFE)
        return 0;
    result = 0;
    if (value_3 <= value_2 && value_2 <= 0x1000u) {
        *(uint64 *)arg_1 = value_1;
        AT(uint16, arg_1, 8) = value_3;
        AT(uint16, arg_1, 10) = value_2;
        return 1;
    }
    return result;
}

// Reads and checks the header fields of a game list.
char read_game_pool_header(int64 arg_1) {
    char result;
    int64 value_1;

    if (!(uint64)game_names_block_22ed30)
        return 0;
    memcpy_import();
    if ((uint64)(value_1 - 0x10000) >> 16 > 0x7FFFFFFE)
        return 0;
    memcpy_import();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    if ((uint64)(value_1 - 0x10000) >= 0x7FFFFFFF0000LL)
        return 0;
    result = 0;
    if ((uint32)(value_1 - 1) <= 0xFFFF && (uint64)(value_1 - 0x10000) < 0x7FFFFFFF0000LL) {
        *(uint64 *)arg_1 = value_1;
        AT(uint32, arg_1, 8) = value_1;
        AT(uint32, arg_1, 12) = value_1;
        AT(uint64, arg_1, 16) = value_1;
        AT(uint32, arg_1, 24) = value_1;
        return 1;
    }
    return result;
}

// Returns a stored count when the source is set.
int64 get_game_name_count(uint32 *pointer_1) {
    int64 result;
    int value_1;

    result = *((uint64 *)&game_names_block_22ed30 + 1);
    value_1 = 0;
    if (*((uint64 *)&game_names_block_22ed30 + 1))
        value_1 = game_names_long_22ed40;
    *pointer_1 = value_1;
    if (!value_1)
        return 0;
    return result;
}

// Returns zero.
int64 return_zero_third(void) {
    return 0;
}

// Frees the strings of a static table.
int64 destroy_static_name_strings(void) {
    int64 value_1, result;

    value_1 = 256;
    do {
        if ((data_366580[value_1 - 32] & 1) != 0)
            result = operator_delete();
        value_1 -= 32;
    } while (value_1);
    return result;
}

// Gathers addon vehicles and persons into a list text.
int64 list_addon_catalog_entries(int64 arg_1, int64 arg_2, int arg_3) {
    int64 value_1, value_5, value_6, value_9, strrchr_2, value_13, strchr_2, operator_new_2, value_14, value_15, value_19, value_20,
        value_24, value_26;
    int64 value_30;
    bool value_2, value_12;
    uint64 value_3, value_4, value_10, leading_delimiter_chars, value_23, value_25;
    uint32 value_7, value_8;
    int value_11, i, value_16, value_17, value_18, value_27, value_28;
    char value_21, value_22, value_29;
    int128 wide_1, wide_2;
    char **pointer_1;
    uint8 *pointer_2;
    char *text_1;
    char *whole_file;
    char *text_2;
    uint8 **picture_name_table;
    uint8 **picture_name_table_2;
    int64 *pointer_3;
    int64 *pointer_4;
    int64 *pointer_5;
    uint64 *pointer_6;
    int128 *pointer_7;
    int128 *pointer_8;
    int128 *pointer_9;
    char *text_3;
    char *text_4;
    uint64 buffer_1[3];
    int64 buffer_2[2];
    int128 *pointer_10;
    char *text_5;

    // Never set in the original either: leftovers of the registers.
    value_16 = 0;
    value_17 = 0;
    value_18 = 0;
    LOW32(value_1) = -1;
    if (arg_1) {
        value_26 = arg_2;
        value_27 = arg_3;
        value_2 = !(uint32)strcmp() || (uint32)strcmp() == 0;
        pointer_1 = pointer_1eafc0;
        value_3 = 0;
        while ((uint32)strcmp()) {
            value_4 = value_3 + 1;
            ++pointer_1;
            if (value_3++ >= 7)
                goto LABEL_10;
        }
        value_4 = value_3;
    LABEL_10:
        if ((uint32)value_4 != 8) {
            value_5 = 32LL * (uint32)value_4;
            pointer_2 = &data_366580[value_5];
            if (value_2) {
                value_6 = value_26;
                if ((uint32)(value_4 - 3) >= 0xFFFFFFFE) {
                    value_25 = value_4;
                    string_assign_from_cstring(buffer_2, text_15d2fa);
                    goto LABEL_29;
                }
            } else {
                value_6 = value_26;
                if (!data_366580[value_5 + 25]) {
                    if (data_366580[value_5 + 26]) {
                        data_366580[value_5 + 26] = 0;
                    } else {
                        data_366580[value_5 + 24] = 1;
                        LOW32(value_1) = 0;
                        if (!game_names_byte_366698) {
                            if ((block_366680 & 1) != 0) {
                                *(uint8 *)long_366690 = 0;
                                *((uint64 *)&block_366680 + 1) = 0;
                            } else {
                                LOW16(block_366680) = 0;
                            }
                            LOW32(value_1) = 0;
                            game_names_byte_366698 = forward_two_argument_call(build_game_catalog_list, 0);
                        }
                    }
                    return (uint32)value_1;
                }
                if ((uint32)(value_4 - 3) > 0xFFFFFFFD) {
                    value_8 = *pointer_2;
                    value_25 = value_4;
                    if ((value_8 & 1) != 0)
                        value_9 = *((uint64 *)pointer_2 + 1);
                    else
                        value_9 = value_8 >> 1;
                    basic_string_init_substring((uint64 *)buffer_2, pointer_2, 0, value_9 - 1);
                LABEL_29:
                    value_10 = 0x292E82253C0F6216LL;
                    if ((uint32)value_25 == 1)
                        value_10 = 0xD21824F5CAB09D98LL;
                    value_23 = value_10;
                    wide_1 = 0;
                    pointer_10 = &wide_1;
                    value_11 = 0;
                    for (i = 0; get_loose_file_info(i, &text_4); i = value_11) {
                        text_1 = text_4;
                        strrchr_2 = strrchr();
                        whole_file = (char *)(strrchr_2 + 1);
                        if (!strrchr_2)
                            whole_file = text_1;
                        leading_delimiter_chars = count_leading_delimiter_chars(whole_file, text_15b13b);
                        string_init_with_length((uint64 *)&wide_2, whole_file, leading_delimiter_chars);
                        if (value_22) {
                            text_2 = (char *)&wide_2 + 1;
                            if ((wide_2 & 1) != 0)
                                text_2 = text_5;
                            buffer_1[0] = hash_picture_name(text_2);
                            buffer_1[1] = 0;
                            if (*(uint8 *)call_game_native(value_23, buffer_1, 1)) {
                                if ((uint32)value_25 == 1)
                                    picture_name_table = get_first_picture_name_table();
                                else
                                    picture_name_table = get_second_picture_name_table();
                                picture_name_table_2 = picture_name_table;
                                value_12 = *(uint8 *)picture_name_table == 0;
                                value_24 = (uint8)wide_2;
                                if (value_12) {
                                LABEL_49:
                                    pointer_3 = (int64 *)wide_1;
                                    pointer_4 = (int64 *)&wide_1;
                                    pointer_5 = (int64 *)&wide_1;
                                    if ((uint64)wide_1) {
                                        while (1) {
                                            while (1) {
                                                pointer_4 = pointer_3;
                                                if ((int)strstr() >= 0)
                                                    break;
                                                pointer_3 = (int64 *)*pointer_4;
                                                pointer_5 = pointer_4;
                                                if (!*pointer_4)
                                                    goto LABEL_56;
                                            }
                                            if ((int)strstr() >= 0)
                                                break;
                                            pointer_3 = (int64 *)pointer_4[1];
                                            if (!pointer_3) {
                                                pointer_5 = pointer_4 + 1;
                                                goto LABEL_56;
                                            }
                                        }
                                    } else {
                                    LABEL_56:
                                        operator_new_2 = operator_new(56);
                                        pointer_6 = (uint64 *)(operator_new_2 + 32);
                                        if ((value_24 & 1) != 0) {
                                            basic_string_init(pointer_6, text_5, *((uint64 *)&wide_2 + 1));
                                        } else {
                                            AT(uint64, operator_new_2, 48) = text_5;
                                            *(uint128 *)pointer_6 = wide_2;
                                        }
                                        *(uint128 *)operator_new_2 = 0;
                                        AT(uint64, operator_new_2, 16) = pointer_4;
                                        *pointer_5 = operator_new_2;
                                        if (*(uint64 *)pointer_10) {
                                            pointer_10 = *(int128 **)pointer_10;
                                            operator_new_2 = *pointer_5;
                                        }
                                        tree_rebalance_after_insert_checked(wide_1, operator_new_2);
                                        ++*((uint64 *)&wide_1 + 1);
                                    }
                                } else {
                                    if ((value_24 & 1) != 0)
                                        value_13 = *((uint64 *)&wide_2 + 1);
                                    else
                                        value_13 = (uint32)value_24 >> 1;
                                    while (1) {
                                        strchr_2 = strchr();
                                        if (strchr_2 - (uint64)picture_name_table_2 == value_13 && !(uint32)strcasecmp())
                                            break;
                                        picture_name_table_2 = (uint8 **)(strchr_2 + 1);
                                        if (!AT(uint8, strchr_2, 1))
                                            goto LABEL_49;
                                    }
                                }
                            }
                        }
                        if ((wide_2 & 1) != 0)
                            operator_delete();
                        ++value_11;
                    }
                    pointer_7 = pointer_10;
                    if (pointer_10 != &wide_1) {
                        do {
                            value_14 = (int64)pointer_7 + 33;
                            value_15 = (int64)pointer_7 + 33;
                            if ((pointer_7[2] & 1) != 0)
                                value_15 = *((uint64 *)pointer_7 + 6);
                            hash_picture_name(value_15);
                            measure_text_length_import();
                            LOW32(wide_2) = value_25;
                            *((uint64 *)&wide_2 + 1) = buffer_1;
                            if ((pointer_7[2] & 1) != 0)
                                value_14 = *((uint64 *)pointer_7 + 6);
                            text_5 = (char *)value_14;
                            value_28 = 0;
                            value_29 = 0;
                            value_30 = 0;
                            append_catalog_item_json((uint8 *)buffer_2, (uint32 *)&wide_2, 1);
                            pointer_8 = (int128 *)*((uint64 *)pointer_7 + 1);
                            if (pointer_8) {
                                do {
                                    pointer_9 = pointer_8;
                                    pointer_8 = *(int128 **)pointer_8;
                                } while (pointer_8);
                            } else {
                                do {
                                    pointer_9 = (int128 *)*((uint64 *)pointer_7 + 2);
                                    value_12 = *(uint64 *)pointer_9 == (uint64)pointer_7;
                                    pointer_7 = pointer_9;
                                } while (!value_12);
                            }
                            pointer_7 = pointer_9;
                        } while (pointer_9 != &wide_1);
                    }
                    destroy_name_tree(wide_1);
                    if ((buffer_2[0] & 1) != 0)
                        value_19 = buffer_2[1];
                    else
                        value_19 = LOW8(buffer_2[0]) >> 1;
                    value_20 = value_26;
                    ((int64 (*)())string_resize_or_reserve)((uint32)&wide_2, value_19 + 1, (uint32)&pointer_10, value_16, value_17,
                                                            value_18);
                    text_3 = (char *)&wide_2 + 1;
                    if ((wide_2 & 1) != 0)
                        text_3 = text_5;
                    if (value_19)
                        memmove();
                    *(uint16 *)&text_3[value_19] = 93;
                    value_21 = wide_2;
                    if ((wide_2 & 1) != 0)
                        LOW32(value_1) = DWORD2(wide_2);
                    else
                        LOW32(value_1) = (uint8)wide_2 >> 1;
                    if (value_20 && (int)value_1 < value_27)
                        memcpy_import();
                    if ((value_21 & 1) != 0)
                        operator_delete();
                    if ((buffer_2[0] & 1) != 0)
                        operator_delete();
                    return (uint32)value_1;
                }
            }
            value_7 = *pointer_2;
            if ((value_7 & 1) != 0)
                value_1 = *((uint64 *)pointer_2 + 1);
            else
                LOW32(value_1) = value_7 >> 1;
            if (value_6 && (int)value_1 < value_27)
                memcpy_import();
        }
    }
    return (uint32)value_1;
}

// Builds the list of clothing, cosmetics or weapons for catalogGet.
int64 build_game_catalog_list(char *text_1, char *text_2) {
    int64 value_1, value_2, result, value_4, value_5, value_6, value_8, value_11, value_13, value_14, value_15, value_16, value_18,
        string_append_cstring_2;
    int64 string_append_cstring_3, value_21, value_24, value_25, value_27, value_28, value_29, value_30;
    int game_tick_time, value_7, value_9, hash_name, game_tick_time_2, hash_name_2, hash_name_3, value_22, game_tick_time_3,
        game_tick_time_4, hash_name_4;
    uint32 list_part_catalogue_records_2, list_part_catalogue_records_3, value_12, value_17;
    uint64 value_3, indexed_game_entry;
    bool value_10;
    char value_19, value_20, value_23, value_26;
    int128 wide_1, wide_2;
    char *text_3;
    uint8 **picture_name_table;
    char *text_4;
    uint8 *picture_name_table_2;
    uint8 *strchr_2;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 **picture_list;
    uint8 **picture_list_2;
    char *text_5;
    uint8 *pointer_3;
    const char *text_6;
    int buffer_1[8];
    void *pointer_4;
    char *text_7;
    uint8 *pointer_5;

    game_tick_time_4 = get_game_tick_time();
    text_3 = (char *)&value_28 + 1;
    value_1 = 0;
    value_2 = 0;
    while (1) {
        result = 32 * value_1;
        if (!data_366580[32 * value_1 + 24] || data_366580[result + 25])
            goto LABEL_46;
        value_25 = 32 * value_1;
        wide_2 = 0;
        value_27 = 0;
        value_30 = value_1;
        game_tick_time = get_game_tick_time();
        string_assign_cstring(&wide_2, text_15d2fa);
        game_tick_time_3 = game_tick_time;
        if ((uint32)(value_30 - 1) <= 1) {
            if (value_30 == 1)
                picture_name_table = get_first_picture_name_table();
            else
                picture_name_table = get_second_picture_name_table();
            picture_name_table_2 = picture_name_table;
            if (*(uint8 *)picture_name_table) {
                do {
                    strchr_2 = (uint8 *)strchr();
                    construct_string_from_range(&value_28, picture_name_table_2, strchr_2, strchr_2 - picture_name_table_2);
                    value_13 = (int64)text_3;
                    if ((value_28 & 1) != 0)
                        value_13 = (int64)pointer_5;
                    hash_picture_name(value_13);
                    hash_name = 0;
                    measure_text_length_import();
                    pointer_1 = text_3;
                    if ((value_28 & 1) != 0)
                        pointer_1 = pointer_5;
                    LOW32(wide_1) = value_30;
                    *((uint64 *)&wide_1 + 1) = buffer_1;
                    pointer_4 = pointer_1;
                    if (value_30 == 1)
                        hash_name = hash_name_if_present(pointer_1);
                    hash_name_4 = hash_name;
                    value_26 = 0;
                    text_7 = 0;
                    append_catalog_item_json((uint8 *)&wide_2, (uint32 *)&wide_1, 0);
                    pause_loader_periodically();
                    if ((value_28 & 1) != 0)
                        operator_delete();
                    picture_name_table_2 = strchr_2 + 1;
                } while (strchr_2[1]);
            }
        LABEL_36:
            string_append_cstring(&wide_2, text_162ac5);
        LABEL_37:
            value_14 = value_25;
            pointer_2 = &data_366580[value_25];
            if ((data_366580[value_25] & 1) != 0) {
                operator_delete();
                value_14 = value_25;
            }
            *((uint64 *)pointer_2 + 2) = value_27;
            *(uint128 *)pointer_2 = wide_2;
            LOW16(wide_2) = 0;
            data_366580[value_14 + 25] = 1;
            text_4 = pointer_1eafc0[value_30];
            value_15 = *((uint64 *)pointer_2 + 1) >> 10;
            if ((*pointer_2 & 1) == 0)
                LOW32(value_15) = 0;
            game_tick_time_2 = get_game_tick_time();
            result =
                write_log_line_cc1cc("[pictures] catalogGet %s: %u KB in %u ms", text_4, value_15, game_tick_time_2 - game_tick_time_3);
            LOW8(text_4) = 1;
            goto LABEL_42;
        }
        if ((uint32)(value_30 - 5) > 1) {
            if (value_30 == 7) {
                picture_list = get_picture_list_with_count(buffer_1);
                if (buffer_1[0] > 0) {
                    picture_list_2 = picture_list;
                    value_16 = 0;
                    do {
                        measure_text_length_import();
                        LOW32(wide_1) = 7;
                        *((uint64 *)&wide_1 + 1) = &value_28;
                        pointer_4 = &data_15b0c2;
                        hash_name_4 = *((uint32 *)picture_list_2 + value_16);
                        value_26 = 1;
                        text_7 = 0;
                        append_catalog_item_json((uint8 *)&wide_2, (uint32 *)&wide_1, 0);
                        pause_loader_periodically();
                        ++value_16;
                    } while (value_16 < buffer_1[0]);
                }
                goto LABEL_36;
            }
            value_24 = value_2;
            if ((uint32)get_player_count_value()) {
                value_17 = 0;
                do {
                    indexed_game_entry = get_indexed_game_entry(value_17);
                    value_18 = value_30;
                    if (value_30) {
                        hash_name_2 = hash_name_if_present(aClothing);
                        hash_name_3 = hash_name_if_present(aCosmetic);
                        if (value_18 == 3)
                            hash_name_3 = hash_name_2;
                        text_5 = (char *)&value_28 + 1;
                    } else {
                        hash_name_3 = hash_name_if_present(aWeapon);
                        text_5 = text_3;
                    }
                    if (hash_name_3 == HIGH32(indexed_game_entry) && (uint32)indexed_game_entry) {
                        measure_text_length_import();
                        LOW32(wide_1) = value_30;
                        *((uint64 *)&wide_1 + 1) = &value_28;
                        pointer_4 = &data_15b0c2;
                        hash_name_4 = indexed_game_entry;
                        value_26 = 1;
                        text_7 = 0;
                        append_catalog_item_json((uint8 *)&wide_2, (uint32 *)&wide_1, 0);
                        pause_loader_periodically();
                    }
                    text_3 = text_5;
                    ++value_17;
                } while (value_17 < (uint32)get_player_count_value());
            }
            if ((wide_2 & 1) != 0)
                text_4 = (char *)*((uint64 *)&wide_2 + 1);
            else
                text_4 = (char *)((uint8)wide_2 >> 1);
            string_append_cstring(&wide_2, text_162ac5);
            if ((uint64)text_4 >= 2)
                goto LABEL_37;
        } else {
            value_24 = value_2;
            list_part_catalogue_records_2 = list_part_catalogue_records(0, 0);
            create_string_vector(&value_28, list_part_catalogue_records_2);
            value_3 = 0xAAAAAAAAAAAAAAABLL * ((value_29 - value_28) >> 3);
            list_part_catalogue_records_3 = list_part_catalogue_records(value_28, -1431655765 * (uint32)((value_29 - value_28) >> 3));
            if (value_3 >= list_part_catalogue_records_3)
                value_3 = list_part_catalogue_records_3;
            resize_string_vector(&value_28, value_3);
            value_4 = value_28;
            value_5 = value_29;
            if (value_28 != value_29) {
                value_6 = value_30;
                do {
                    value_7 = AT(uint32, value_4, 4);
                    value_8 = 0;
                    do {
                        value_9 = *(uint32 *)((char *)&game_names_data_1a0230 + value_8);
                        if (value_9 == value_7)
                            break;
                        value_10 = value_8 == 16;
                        value_8 += 4;
                    } while (!value_10);
                    if ((value_6 != 6) != (value_9 == value_7)) {
                        value_11 = value_5;
                        measure_text_length_import();
                        measure_text_length_import();
                        LOW32(wide_1) = value_30;
                        *((uint64 *)&wide_1 + 1) = buffer_1;
                        pointer_4 = &data_15b0c2;
                        hash_name_4 = read_valid_pointer_field(value_4);
                        value_26 = 1;
                        text_7 = &value_23;
                        append_catalog_item_json((uint8 *)&wide_2, (uint32 *)&wide_1, 0);
                        pause_loader_periodically();
                        value_5 = value_11;
                        value_6 = value_30;
                    }
                    value_4 += 24;
                } while (value_4 != value_5);
                value_4 = value_28;
            }
            value_12 = (uint8)wide_2;
            text_4 = (char *)*((uint64 *)&wide_2 + 1);
            if (value_4) {
                value_29 = value_4;
                operator_delete();
            }
            if ((value_12 & 1) == 0)
                text_4 = (char *)(value_12 >> 1);
            string_append_cstring(&wide_2, text_162ac5);
            text_3 = (char *)&value_28 + 1;
            if ((uint64)text_4 > 1)
                goto LABEL_37;
        }
        result = (uint32)get_game_tick_time() - game_tick_time_4;
        LOW8(text_4) = 1;
        if ((uint32)result < 0xEA61)
            goto LABEL_43;
        pointer_3 = &data_366580[value_25 + 24];
        *pointer_3 = 0;
        pointer_3[2] = 1;
        string_assign_from_cstring(&value_28, aTheGameHasNoLi);
        string_append_cstring_2 = string_append_cstring(&value_28, (int64)pointer_1eafc0[value_30]);
        wide_1 = *(uint128 *)string_append_cstring_2;
        pointer_4 = *(void **)(string_append_cstring_2 + 16);
        AT(uint64, string_append_cstring_2, 16) = 0;
        *(uint128 *)string_append_cstring_2 = 0;
        string_append_cstring_3 = string_append_cstring(&wide_1, aSNow);
        value_19 = *(uint8 *)string_append_cstring_3;
        value_20 = AT(uint8, string_append_cstring_3, 1);
        *(uint64 *)((char *)&buffer_1[1] + 2) = AT(uint64, string_append_cstring_3, 8);
        *(uint64 *)buffer_1 = AT(uint64, string_append_cstring_3, 2);
        value_21 = AT(uint64, string_append_cstring_3, 16);
        *(uint128 *)string_append_cstring_3 = 0;
        AT(uint64, string_append_cstring_3, 16) = 0;
        if ((block_366680 & 1) != 0)
            operator_delete();
        LOW8(block_366680) = value_19;
        BYTE1(block_366680) = value_20;
        *(uint64 *)((char *)&block_366680 + 2) = *(uint64 *)buffer_1;
        *((uint64 *)&block_366680 + 1) = *(uint64 *)((char *)&buffer_1[1] + 2);
        long_366690 = value_21;
        if ((wide_1 & 1) != 0)
            operator_delete();
        if ((value_28 & 1) != 0)
            operator_delete();
        text_6 = (char *)&block_366680 + 1;
        value_22 = value_24;
        if ((block_366680 & 1) != 0)
            text_6 = (const char *)long_366690;
        result = write_log_line_cc1cc("[pictures] catalogGet: %s", text_6);
        LOW32(text_4) = value_22;
    LABEL_42:
        text_3 = (char *)&value_28 + 1;
    LABEL_43:
        if ((wide_2 & 1) != 0)
            result = operator_delete();
        value_2 = (uint32)text_4;
        value_1 = value_30;
    LABEL_46:
        if (++value_1 == 8) {
            if ((value_2 & 1) == 0)
                break;
            result = sleep_or_keep_waiting(500);
            value_1 = 0;
            value_2 = 0;
            if (!(uint8)result)
                break;
        }
    }
    game_names_byte_366698 = 0;
    return result;
}

// Copies the game's text for a label hash.
int64 get_game_label_text(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 label;
    void *label_2;

    if ((uint8)is_on_script_thread())
        label = get_label_for_hash((uint32)arg_1);
    else
        label = 0;
    label_2 = &data_15b0c2;
    if (label)
        label_2 = (void *)label;
    return copy_text_to_buffer(label_2, arg_2, arg_3);
}

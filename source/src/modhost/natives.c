// ============================================================================
//  Natives
//  Calling the script functions of the game.
//
//  In this file:
//    Natives                                      142
// ============================================================================

#include "functions.h"

// ============================================================================
//  Natives
// ============================================================================

// Binary searches the table of 6828 native hashes and returns the index or -1.
int64 find_native_hash_index(uint64 arg_1) {
    int value_1, value_2, value_3;
    int64 result;

    value_1 = 6828;
    value_2 = 0;
    do {
        while (1) {
            value_3 = (value_2 + value_1) / 2;
            if (*((uint64 *)&natives_data_13c2c0 + 2 * value_3) < arg_1)
                break;
            value_1 = (value_2 + value_1) / 2;
            if (value_2 >= value_3)
                goto LABEL_5;
        }
        value_2 = value_3 + 1;
    } while (value_3 + 1 < value_1);
LABEL_5:
    result = 0xFFFFFFFFLL;
    if (value_2 <= 6827) {
        result = 0xFFFFFFFFLL;
        if (*((uint64 *)&natives_data_13c2c0 + 2 * value_2) == arg_1)
            return (uint32)value_2;
    }
    return result;
}

// Returns the number of entries in the native hash table, 6828.
int64 get_native_table_count(void) {
    return 6828;
}

// Binary searches the native hash table and returns the value paired with a hash, or 0.
int64 lookup_native_hash_value(uint64 arg_1) {
    int value_1, value_3;
    uint32 value_2;
    int64 result;

    value_1 = 6828;
    value_2 = 0;
    do {
        while (1) {
            value_3 = (int)(value_1 + value_2) / 2;
            if (*((uint64 *)&natives_data_13c2c0 + 2 * value_3) < arg_1)
                break;
            value_1 = (int)(value_1 + value_2) / 2;
            if ((int)value_2 >= value_3)
                goto LABEL_5;
        }
        value_2 = value_3 + 1;
    } while (value_3 + 1 < value_1);
LABEL_5:
    result = 0;
    if (value_2 < 0x1AAC && *((uint64 *)&natives_data_13c2c0 + 2 * (int)value_2) == arg_1)
        return *((uint64 *)&natives_data_13c2c0 + 2 * value_2 + 1);
    return result;
}

// Fills a three-field record for a native hash found in the table and returns true.
char describe_native_by_hash(uint64 arg_1, int64 *pointer_1) {
    int64 native_replacement_handler;
    char result;
    int value_1, value_3;
    uint32 value_2;

    native_replacement_handler = ((void *(*)())get_native_replacement_handler)();
    if (native_replacement_handler)
        goto LABEL_2;
    value_1 = 6828;
    value_2 = 0;
    do {
        while (1) {
            value_3 = (int)(value_1 + value_2) / 2;
            if (*((uint64 *)&natives_data_13c2c0 + 2 * value_3) < arg_1)
                break;
            value_1 = (int)(value_1 + value_2) / 2;
            if ((int)value_2 >= value_3)
                goto LABEL_7;
        }
        value_2 = value_3 + 1;
    } while (value_3 + 1 < value_1);
LABEL_7:
    result = 0;
    if (value_2 < 0x1AAC && *((uint64 *)&natives_data_13c2c0 + 2 * (int)value_2) == arg_1) {
        native_replacement_handler = *((uint64 *)&natives_data_13c2c0 + 2 * value_2 + 1);
        if (native_replacement_handler) {
        LABEL_2:
            *pointer_1 = native_replacement_handler;
            pointer_1[1] = 0;
            pointer_1[2] = (int64)&data_15b0c2;
            return 1;
        }
        return 0;
    }
    return result;
}

// Calls a handler and counts calls and those that returned nothing with arguments set.
int64 count_vhst_native_calls(int64 arg_1) {
    int64 result;

    result = (*(int64(**)(int64)) "VHST\x1B")(arg_1);
    atomic_increment(&natives_int_203d60);
    if (!(uint32)result && (AT(uint8, arg_1, 4) || AT(uint8, arg_1, 5)))
        atomic_increment(&natives_int_203d64);
    return result;
}

// Returns the hooked value for allowed native hashes, such as PLAYER_PED_ID, else 0.
int64 filter_native_hook_lookup(int64 arg_1) {
    int native_hash_index, value_1;
    int64 value_2;
    char **pointer_1;

    if (natives_byte_2056a8 == 1) {
        if (natives_long_2056a0 == arg_1)
            return 0;
    } else {
        if ((uint32)strcmp()) {
            pointer_1 = &natives_pointer_1bd508;
            value_2 = 0;
            do {
                ++value_2;
                pointer_1 += 3;
            } while ((uint32)strcmp());
        } else {
            value_2 = 0;
        }
        natives_long_2056a0 = (int64)(&pointer_1bd4f0)[3 * value_2 + 1];
        natives_byte_2056a8 = 1;
        if (natives_long_2056a0 == arg_1)
            return 0;
    }
    native_hash_index = find_native_hash_index(arg_1);
    if (native_hash_index >= 0) {
        value_1 = natives_data_16cb30[(uint32)native_hash_index >> 3];
        if (_bittest(&value_1, native_hash_index & 7))
            return lookup_native_hash_value(arg_1);
    }
    return 0;
}

// Probably: calls the script time query and discards its value.
int64 query_script_clock_tick(void) {
    int game_frame_count;
    int64 result;

    submit_overlay_tick();
    game_frame_count = read_game_frame_count();
    update_bone_overrides_tick(game_frame_count);
    return result;
}

// Traces and adjusts script native calls such as SET_BLIP_SPRITE and REQUEST_MODEL.
int64 hook_native_call_by_name(char *text_1, uint64 *pointer_1, uint64 arg_1) {
    int64 result;

    record_text_draw_native(text_1, pointer_1, arg_1);
    result = record_still_vehicle(text_1, pointer_1, arg_1);
    if (natives_byte_208498) {
        if (natives_byte_2084a8)
            goto LABEL_3;
    } else {
        result = (int64)find_native_name_table_entry(aSetBlipSprite);
        natives_long_208490 = result;
        natives_byte_208498 = 1;
        if (natives_byte_2084a8) {
        LABEL_3:
            if (natives_byte_2084b8)
                goto LABEL_4;
            goto LABEL_10;
        }
    }
    result = (int64)find_native_name_table_entry(aRequestModel);
    natives_long_2084a0 = result;
    natives_byte_2084a8 = 1;
    if (natives_byte_2084b8) {
    LABEL_4:
        if (arg_1 < 2)
            goto LABEL_11;
        goto LABEL_5;
    }
LABEL_10:
    result = (int64)find_native_name_table_entry(aDisablePlayerF);
    natives_long_2084b0 = result;
    natives_byte_2084b8 = 1;
    if (arg_1 < 2)
        goto LABEL_11;
LABEL_5:
    if ((char *)natives_long_208490 == text_1) {
        result = 2475073858LL;
        if (*((uint32 *)pointer_1 + 2) == 3868072624LL)
            pointer_1[1] = 2475073858LL;
        return result;
    }
LABEL_11:
    if (arg_1 && (char *)natives_long_2084a0 == text_1)
        return note_missing_part_id(*pointer_1);
    if (arg_1 >= 2 && (char *)natives_long_2084b0 == text_1) {
        if (*((uint32 *)pointer_1 + 2)) {
            LOW8(result) = is_input_blocked_recently();
            if ((uint8)result)
                block_keys_for_frames(63231);
        }
    }
    return result;
}

// Searches a name table for a matching native name and returns its value.
char *find_native_name_table_entry(int64 arg_1) {
    int64 value_1;
    char *text_1;

    value_1 = 1;
    text_1 = 0;
    while ((uint32)strcmp()) {
        value_1 += 3;
        if (value_1 == 91)
            return text_1;
    }
    return (&natives_pointer_1bd850)[value_1];
}

// Registers a pair of fixed addresses with the hook installer.
char register_native_hook_pair(void) {
    int128 wide_1;

    set_native_hook_installer(0);
    *(uint64 *)&wide_1 = 4198480;
    *((uint64 *)&wide_1 + 1) = 4198400;
    set_native_thread_hooks(&wide_1);
    return 1;
}

// Switch that maps known native hashes to table values.
int64 map_native_hash_to_value(int arg_1) {
    int64 result;
    uint32 *buffer_1;

    result = 0;
    if (arg_1 > 959670862) {
        if (arg_1 > 1662638960) {
            if (arg_1 <= 1877832123) {
                if (arg_1 == 1662638961) {
                    buffer_1 = (uint32 *)&natives_data_16cf50;
                } else {
                    if (arg_1 != 1840825903)
                        return result;
                    buffer_1 = (uint32 *)&natives_data_16cf80;
                }
            } else {
                switch (arg_1) {
                case 1877832124:
                    buffer_1 = (uint32 *)&natives_data_16cfc8;
                    break;
                case 2080465600:
                    buffer_1 = (uint32 *)&natives_data_16cf88;
                    break;
                case 2107936042:
                    buffer_1 = (uint32 *)&natives_data_16cfd8;
                    break;
                default:
                    return result;
                }
            }
        } else if (arg_1 <= 1360019508) {
            if (arg_1 == 959670863) {
                buffer_1 = (uint32 *)&natives_data_16cfa0;
            } else {
                if (arg_1 != 1137550768)
                    return result;
                buffer_1 = (uint32 *)&natives_data_16cfd0;
            }
        } else {
            switch (arg_1) {
            case 1360019509:
                buffer_1 = (uint32 *)&natives_data_16cfc0;
                break;
            case 1463068996:
                buffer_1 = (uint32 *)&natives_data_16cf90;
                break;
            case 1531509048:
                buffer_1 = (uint32 *)&natives_data_16cf98;
                break;
            default:
                return result;
            }
        }
    } else if (arg_1 > -393875691) {
        if (arg_1 <= 359624984) {
            if (arg_1 == -393875690) {
                buffer_1 = (uint32 *)&natives_data_16cfb0;
            } else {
                if (arg_1 != 97156178)
                    return result;
                buffer_1 = (uint32 *)&natives_data_16cf58;
            }
        } else {
            switch (arg_1) {
            case 359624985:
                buffer_1 = (uint32 *)&natives_data_16cf78;
                break;
            case 387518684:
                buffer_1 = (uint32 *)&natives_data_16cfe8;
                break;
            case 398377320:
                buffer_1 = (uint32 *)&natives_data_16cfb8;
                break;
            default:
                return result;
            }
        }
    } else if (arg_1 <= -673289443) {
        if (arg_1 == -1503741260) {
            buffer_1 = (uint32 *)&natives_data_16cf60;
        } else {
            if (arg_1 != -944425974)
                return result;
            buffer_1 = (uint32 *)&natives_data_16cf70;
        }
    } else {
        switch (arg_1) {
        case -673289442:
            buffer_1 = (uint32 *)&natives_data_16cfa8;
            break;
        case -668070958:
            buffer_1 = (uint32 *)&natives_data_16cfe0;
            break;
        case -558677229:
            buffer_1 = (uint32 *)&natives_data_16cf68;
            break;
        default:
            return result;
        }
    }
    return buffer_1[1];
}

// Probably: resolves a list of native names once and runs the handler for the one called.
int64 dispatch_hooked_native(char *text_1, char *text_2, int64 arg_1, uint64 *pointer_1) {
    uint64 value_1;
    int64 value_2, result;
    int value_3;
    bool value_4, value_5;
    char *text_3;
    char *text_4;
    uint64 *pointer_2;
    char *text_5;
    char *text_6;
    char *text_7;

    text_6 = text_1;
    text_7 = text_2;
    if (!natives_byte_208500) {
        value_1 = 0;
        do {
            text_3 = natives_pointer_1bdb20[2 * value_1];
            value_2 = 1;
            while (1) {
                text_1 = (&natives_pointer_1bdb80)[value_2 - 1];
                text_2 = text_3;
                if (!(uint32)strcmp())
                    break;
                value_2 += 3;
                if (value_2 == 91) {
                    text_4 = 0;
                    goto LABEL_8;
                }
            }
            text_4 = (&natives_pointer_1bdb80)[value_2];
        LABEL_8:
            natives_long_2084d0[value_1] = (int64)text_4;
            if (value_1 > 4)
                break;
            ++value_1;
        } while ((natives_byte_208500 & 1) == 0);
    }
    natives_byte_208500 = 1;
    if ((char *)natives_long_2084d0[0] == text_6) {
        LOW32(result) = 0;
        pointer_2 = pointer_1;
        text_5 = text_7;
    } else {
        LOW32(result) = 1;
        pointer_2 = pointer_1;
        text_5 = text_7;
        if ((char *)natives_long_2084d8 != text_6) {
            LOW32(result) = 2;
            if ((char *)natives_long_2084e0 != text_6) {
                LOW32(result) = 3;
                if ((char *)natives_long_2084e8 != text_6) {
                    LOW32(result) = 4;
                    if ((char *)natives_long_2084f0 != text_6) {
                        result = 5;
                        if ((char *)natives_long_2084f8 != text_6)
                            return result;
                    }
                }
            }
        }
    }
    value_3 = *((uint8 *)&natives_pointer_1bdb20[1] + (uint32)(16 * result));
    result = ((long (*)())long_2084c0)(text_1, text_2, arg_1);
    if ((uint8)result) {
        result = map_native_hash_to_value(*((uint32 *)text_5 + 2));
        if ((uint32)result) {
            switch (value_3) {
            case 0:
                *pointer_2 = ((uint32)result & int_2084c8) != 0;
                break;
            case 1:
                *pointer_2 = ((uint32)result & int_2084c8) == 0;
                break;
            case 2:
                value_4 = ((uint32)result & int_2084cc) == 0;
                value_5 = ((uint32)result & int_2084c8) != 0;
                goto LABEL_23;
            case 3:
                value_4 = ((uint32)result & int_2084cc) != 0;
                value_5 = ((uint32)result & int_2084c8) == 0;
            LABEL_23:
                result = value_4 & (uint8)value_5;
                *pointer_2 = (uint8)result;
                break;
            default:
                *pointer_2 = 0;
                result = memcpy_import();
                break;
            }
        }
    }
    return result;
}

// Calls a script native and returns its integer result.
int64 read_game_frame_count(void) {
    int128 wide_1;
    uint128 buffer_1[2];
    uint64 buffer_2[3];

    wide_1 = 0;
    ((int64 (*)())memset)(buffer_1, 0, sizeof(buffer_1));
    buffer_2[0] = &wide_1;
    buffer_2[1] = buffer_1;
    buffer_2[2] = 0x200000000LL;
    call_routine_with_context(*((uint64 *)&script_threads_block_20f850 + 1), buffer_2);
    return LOW32(buffer_1[0]);
}

// Stores a function pointer used to look up game classes.
void set_game_class_lookup(int64 arg_1) {
    natives_long_20fb58 = arg_1;
}

// Looks up an entry for an object through a game function and returns three values.
bool find_game_class_method(int64 arg_1, int64 arg_2) {
    bool result;
    int64 value_1, value_2, value_3, value_4, value_5;
    uint64 buffer_1[33];
    int64 (*value_6)(int64, char *);

    *(uint128 *)arg_2 = 0;
    AT(uint64, arg_2, 16) = 0;
    result = 0;
    if (arg_1 && natives_long_20fb58) {
        if ((uint64)strlen() > 0xFF) {
            return 0;
        } else {
            value_1 = ((long (*)())natives_long_20fb58)(arg_1, 1);
            result = 0;
            if ((uint64)(value_1 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_1 & 7) == 0) {
                memcpy_import();
                result = 0;
                if ((uint64)(buffer_1[0] - 0x10000LL) < 0x7FFFFFFF0000LL && (buffer_1[0] & 7) == 0) {
                    ((int64 (*)())memset)(buffer_1, 0, 256);
                    memcpy_import();
                    memcpy_import();
                    value_2 = value_6(value_1, (char *)value_6 + 320);
                    memcpy_import();
                    memcpy_import();
                    ((void (*)(int64, uint64 *, int64, int64))value_6)(value_1, buffer_1, 256, arg_1);
                    result = 0;
                    if ((uint64)(value_2 - 0x10000) < 0x7FFFFFFF0000LL && (value_2 & 7) == 0) {
                        memcpy_import();
                        result = 0;
                        if ((uint64)value_6 - 0x10000 < 0x7FFFFFFF0000LL && ((uint8)value_6 & 7) == 0 && LOW8(buffer_1[0])) {
                            value_5 = 0;
                            memcpy_import();
                            memcpy_import();
                            value_3 = ((int64 (*)(int64, uint64 *, int64 *))value_6)(value_2, buffer_1, &value_5);
                            result = value_3 != -1;
                            if (value_3 != -1) {
                                value_4 = value_5;
                                *(uint64 *)arg_2 = value_2;
                                AT(uint64, arg_2, 8) = value_3;
                                AT(uint64, arg_2, 16) = value_4;
                            }
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Looks up an entry for a name and calls its creator function.
char create_game_object_instance(int64 arg_1, int64 arg_2, uint64 *pointer_1) {
    int64 value_1, value_2, value_3, value_4;
    int64 (*value_5)(int64, int64, int64 *);

    *(uint128 *)arg_2 = 0;
    AT(uint64, arg_2, 16) = 0;
    *pointer_1 = 0;
    if (!arg_1)
        return 0;
    if (!natives_long_20fb58)
        return 0;
    if ((uint64)strlen() > 0xFF)
        return 0;
    value_1 = ((long (*)())natives_long_20fb58)(arg_1, 1);
    if ((uint64)(value_1 - 0x10000) >> 16 > 0x7FFFFFFE)
        return 0;
    if ((value_1 & 7) != 0)
        return 0;
    memcpy_import();
    if ((uint64)value_5 - 0x10000 >= 0x7FFFFFFF0000LL)
        return 0;
    if (((uint8)value_5 & 7) != 0)
        return 0;
    value_4 = 0;
    memcpy_import();
    memcpy_import();
    value_2 = value_5(value_1, arg_1, &value_4);
    if (value_2 == -1)
        return 0;
    value_3 = value_4;
    *(uint64 *)arg_2 = value_1;
    AT(uint64, arg_2, 8) = value_2;
    AT(uint64, arg_2, 16) = value_3;
    memcpy_import();
    memcpy_import();
    *pointer_1 = ((int64 (*)(int64, int64))value_5)(value_1, arg_1);
    return 1;
}

// Calls a stored method entry with the object offset added.
int64 call_object_method_entry(int64 *pointer_1, int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 value_2, value_3, value_4;
    int (*value_1)(int64, int64, int64, int64, uint64);
    int (*value_5)(int64, int64, int64, int64, uint64);

    value_2 = *pointer_1;
    if (!*pointer_1)
        return -1;
    value_3 = pointer_1[1];
    value_4 = pointer_1[2] + arg_1;
    memcpy_import();
    memcpy_import();
    return value_5(value_2, value_3, value_4, arg_2, arg_3);
}

// Calls the stored destroy function of an instance and clears the record.
int64 destroy_object_instance(int64 *pointer_1) {
    int64 result, value_1, value_2;
    int64 (*value_3)(int64, int64);

    value_3 = (int64 (*)(int64, int64))result;
    value_1 = *pointer_1;
    if (*pointer_1) {
        value_2 = pointer_1[1];
        memcpy_import();
        memcpy_import();
        result = value_3(value_1, value_2);
    }
    *(uint128 *)pointer_1 = 0;
    pointer_1[2] = 0;
    return result;
}

// Keeps a record of the arguments of one certain script native for later replay.
void record_text_draw_native(int64 arg_1, int64 *pointer_1, uint64 arg_2) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11;
    uint32 value_12;
    uint64 *pointer_2;
    uint64 *pointer_3;

    if (!natives_byte_21ccf0) {
        if (arg_1 == 0x53A80D1BF83F0785LL && arg_2 >= 3) {
            value_1 = natives_int_21ccf4;
            value_2 = *pointer_1;
            if (natives_int_21ccf4 <= 0)
                goto LABEL_19;
            pointer_2 = &natives_data_21cd08;
            value_3 = 0;
            do {
                if (*(pointer_2 - 1) == value_2 && *pointer_2 == pointer_1[1]) {
                    value_1 = value_3;
                    goto LABEL_20;
                }
                ++value_3;
                pointer_2 += 5;
            } while (natives_int_21ccf4 != value_3);
            if (natives_int_21ccf4 != 32) {
            LABEL_19:
                ++natives_int_21ccf4;
                value_7 = 5 * value_1;
                value_8 = pointer_1[1];
                *((uint64 *)&natives_data_21cd00 + value_7) = value_2;
                *((uint64 *)&natives_data_21cd00 + value_7 + 1) = value_8;
                *((uint64 *)&natives_data_21cd00 + value_7 + 2) = 0xAAD6FF00000000LL;
                *(uint128 *)((char *)&natives_data_21cd00 + 8 * value_7 + 24) = 0;
            LABEL_20:
                memcpy_import();
                *((uint32 *)&natives_data_21cd00 + 10 * value_1 + 4) = value_12;
                memcpy_import();
                pointer_1[2] = value_12;
            }
        } else if (arg_1 == 0x9DD690B6913D5986LL && arg_2 >= 5) {
            value_4 = natives_int_21ccf4;
            value_5 = *pointer_1;
            if (natives_int_21ccf4 <= 0)
                goto LABEL_22;
            pointer_3 = &natives_data_21cd08;
            value_6 = 0;
            do {
                if (*(pointer_3 - 1) == value_5 && *pointer_3 == pointer_1[1]) {
                    value_4 = value_6;
                    goto LABEL_23;
                }
                ++value_6;
                pointer_3 += 5;
            } while (natives_int_21ccf4 != value_6);
            if (natives_int_21ccf4 != 32) {
            LABEL_22:
                ++natives_int_21ccf4;
                value_9 = 5 * value_4;
                value_10 = pointer_1[1];
                *((uint64 *)&natives_data_21cd00 + value_9) = value_5;
                *((uint64 *)&natives_data_21cd00 + value_9 + 1) = value_10;
                *((uint64 *)&natives_data_21cd00 + value_9 + 2) = 0xAAD6FF00000000LL;
                *(uint128 *)((char *)&natives_data_21cd00 + 8 * value_9 + 24) = 0;
            LABEL_23:
                value_11 = 5 * value_4;
                *((uint8 *)&natives_data_21cd00 + 8 * value_11 + 20) = *((uint8 *)pointer_1 + 16);
                *((uint8 *)&natives_data_21cd00 + 8 * value_11 + 21) = *((uint8 *)pointer_1 + 24);
                *((uint8 *)&natives_data_21cd00 + 8 * value_11 + 22) = *((uint8 *)pointer_1 + 32);
            }
        }
    }
}

// Probably: walks recorded entries younger than one second and calls their natives again.
int64 replay_recorded_text_draws(void) {
    int64 result, value_1, value_2, object_creation, value_3, object_creation_2, object_creation_3, object_creation_5, object_creation_6,
        object_creation_7, object_creation_8, object_creation_9;
    int128 wide_1, object_creation_4, object_creation_10;
    Vec128 vector_1;
    float amount_1, amount_2;
    uint32 value_4, value_5;
    float *pointer_1;
    char *text_1;
    int128 *run_prepared_native_handler_2;
    int128 *run_prepared_native_handler_3;
    int128 *run_prepared_native_handler_4;
    uint8 *pointer_2;
    float *pointer_3;

    result = get_elapsed_milliseconds();
    value_5 = result;
    if (natives_int_21ccf4 > 0) {
        pointer_1 = 0;
        while (1) {
            value_2 = 5LL * (int)pointer_1;
            if (*((uint8 *)&natives_data_21cd00 + 40 * (int)pointer_1 + 23)) {
                result = value_5 - *((uint32 *)&natives_data_21cd00 + 10 * (int)pointer_1 + 9);
                if ((uint32)result < 0x3E8)
                    goto LABEL_18;
            }
            text_1 = (char *)&natives_data_21cd00 + 40 * (int)pointer_1;
            begin_native_call_context(0xD1F0E9882BD42914LL);
            add_native_call_argument(*(uint64 *)text_1);
            add_native_call_argument(*((uint64 *)text_1 + 1));
            natives_byte_21ccf0 = 1;
            run_prepared_native_handler_2 = run_prepared_native_handler();
            natives_byte_21ccf0 = 0;
            if (run_prepared_native_handler_2) {
                if (*(uint8 *)run_prepared_native_handler_2) {
                    object_creation = *(uint64 *)text_1;
                    pointer_3 = pointer_1;
                    value_3 = *((uint64 *)text_1 + 1);
                    begin_native_call_context(0x6C660BB25792A0F9LL);
                    add_native_call_argument(object_creation);
                    object_creation_2 = value_3;
                    pointer_1 = pointer_3;
                    add_native_call_argument(object_creation_2);
                    add_native_call_argument(0);
                    natives_byte_21ccf0 = 1;
                    run_prepared_native_handler_3 = run_prepared_native_handler();
                    natives_byte_21ccf0 = 0;
                    if (run_prepared_native_handler_3)
                        break;
                }
            }
            value_1 = --natives_int_21ccf4;
            result = 5 * value_1;
            *((uint64 *)text_1 + 4) = *((uint64 *)&natives_data_21cd00 + result + 4);
            wide_1 = *(uint128 *)((char *)&natives_data_21cd00 + 8 * result);
            *((uint128 *)text_1 + 1) = *(uint128 *)((char *)&natives_data_21cd00 + 8 * result + 16);
            *(uint128 *)text_1 = wide_1;
        LABEL_4:
            if ((int)pointer_1 >= natives_int_21ccf4)
                return result;
        }
        memcpy_import();
        pointer_2 = (char *)&natives_data_21cd00 + 8 * value_2 + 23;
        if (*pointer_2 && !(uint32)memcmp()) {
            amount_1 = *((float *)&natives_data_21cd00 + 2 * value_2 + 8);
        } else {
            begin_native_call_context(0x6DEF2C9A2589560CLL);
            add_native_call_argument(*(uint64 *)text_1);
            add_native_call_argument(*((uint64 *)text_1 + 1));
            natives_byte_21ccf0 = 1;
            run_prepared_native_handler_4 = run_prepared_native_handler();
            natives_byte_21ccf0 = 0;
            object_creation_4 = 0;
            object_creation_10 = 0;
            if (run_prepared_native_handler_4)
                object_creation_3 = *(uint64 *)run_prepared_native_handler_4;
            else
                object_creation_3 = 0;
            begin_native_call_context(0x2FAB58182347222ALL);
            add_native_call_argument(object_creation_3);
            add_native_call_argument(&object_creation_4);
            add_native_call_argument(&object_creation_10);
            natives_byte_21ccf0 = 1;
            run_prepared_native_handler();
            natives_byte_21ccf0 = 0;
            vector_1 = mm_cmple_ss(mm_xor_ps((Vec128)DWORD2(object_creation_4), (Vec128)block_16c1e0), (Vec128)DWORD2(object_creation_10));
            amount_1 = AS_FLOAT(mm_andnot_ps(vector_1, (Vec128)DWORD2(object_creation_4)).m128_u32[0] |
                                DWORD2(object_creation_10) & vector_1.m128_i32[0]) +
                       amount_2;
        }
        amount_2 = amount_1;
        memcpy_import();
        *pointer_2 = 1;
        result = value_5;
        *((uint32 *)&natives_data_21cd00 + 2 * value_2 + 9) = value_5;
        LOW32(pointer_1) = (uint32)pointer_3;
    LABEL_18:
        pointer_1 = (float *)(uint32)((uint32)pointer_1 + 1);
        if (*((float *)&natives_data_21cd00 + 2 * value_2 + 4) > 0.0) {
            pointer_3 = (float *)((char *)&natives_data_21cd00 + 8 * value_2 + 16);
            object_creation_4 = 0;
            object_creation_5 = *((uint8 *)&natives_data_21cd00 + 8 * value_2 + 20);
            object_creation_6 = *((uint8 *)&natives_data_21cd00 + 8 * value_2 + 21);
            object_creation_7 = *((uint8 *)&natives_data_21cd00 + 8 * value_2 + 22);
            LOW32(object_creation_10) = natives_int_1be094;
            memcpy_import();
            object_creation_8 = value_4;
            *(float *)&object_creation_10 = *pointer_3 * *(float *)&natives_int_1be090;
            memcpy_import();
            object_creation_9 = value_4;
            memcpy_import();
            begin_native_call_context(0xF206D80B2D261FB3LL);
            add_native_call_argument(object_creation_4);
            add_native_call_argument(*((int64 *)&object_creation_4 + 1));
            add_native_call_argument(object_creation_5);
            add_native_call_argument(object_creation_6);
            add_native_call_argument(object_creation_7);
            add_native_call_argument(object_creation_8);
            add_native_call_argument(object_creation_9);
            natives_byte_21ccf0 = 1;
            result = (int64)run_prepared_native_handler();
            natives_byte_21ccf0 = 0;
        }
        goto LABEL_4;
    }
    return result;
}

// Starts a script native call for a hash.
int64 begin_native_call(int64 arg_1) {
    return begin_native_call_context(arg_1);
}

// Adds one argument to the native call.
int64 push_native_argument(int64 object_creation) {
    return add_native_call_argument(object_creation);
}

// Runs the prepared native call and returns the result buffer.
int64 finish_native_call(void) {
    return (int64)run_prepared_native_handler();
}

// Probably: passes a non-null value on to a helper.
int64 forward_nonnull_native_helper(int64 arg_1) {
    int64 result;

    if (arg_1)
        return export_show_screen_message(arg_1);
    return result;
}

// Returns whether the hash has a value in the native table.
int64 is_native_hash_known(int64 arg_1) {
    return lookup_native_hash_value(arg_1) != 0;
}

// Returns the text for a status code from 0 to 5.
char *get_native_call_status_text(uint32 arg_1) {
    if (arg_1 > 5)
        return text_158a67;
    else
        return (char *)natives_data_186900 + natives_data_186900[arg_1];
}

// Stores the function that finds native handlers.
void set_native_table_lookup(int64 arg_1) {
    natives_long_2266d0 = arg_1;
}

// Stores a function pointer used for native hooks.
void set_native_hook_installer(int64 arg_1) {
    natives_long_2266d8 = arg_1;
}

// Stores one of the native call function pointers.
void set_native_setup_callback_one(int64 arg_1) {
    natives_long_2266e0 = arg_1;
}

// Stores another native call function pointer.
void set_native_setup_callback_two(int64 arg_1) {
    natives_long_2266e8 = arg_1;
}

// Stores two native call function pointers.
void set_native_setup_callback_pair(int64 arg_1, int64 arg_2) {
    natives_long_2266f0 = arg_1;
    natives_long_2266f8 = arg_2;
}

// Returns the stored hook function pointer.
int64 get_native_hook_installer(void) {
    return natives_long_2266d8;
}

// Returns the fixed record of three special native hashes.
char get_builtin_native_record(int64 arg_1, uint64 *pointer_1) {
    int64 value_1, value_2, value_3;

    if (arg_1 == 0x742054EA53D89812LL) {
        value_1 = 2;
    } else {
        value_1 = 0;
        if (arg_1 != 0x6471F11FF69D8A77LL) {
            if (arg_1 != 0x92E8F3C3EA28A89FLL)
                return value_1;
            value_1 = 1;
        }
    }
    value_2 = 3 * value_1;
    value_3 = natives_data_1be170[3 * value_1 + 1];
    *pointer_1 = value_3;
    if (natives_long_2266d8)
        value_1 = ((long (*)())natives_long_2266d8)(value_3);
    else
        value_1 = 0;
    pointer_1[1] = value_1;
    pointer_1[2] = natives_data_1be170[value_2 + 2];
    LOW8(value_1) = 1;
    return value_1;
}

// Copies the call counters into the caller's record.
uint128 *get_native_call_statistics(uint128 *pointer_1) {
    uint128 *result;

    result = pointer_1;
    pointer_1[1] = natives_block_226710;
    *pointer_1 = natives_block_226700;
    return result;
}

// Clears the function pointers, argument state and counters.
void reset_native_invoker(void) {
    natives_long_2266d0 = 0;
    natives_long_2266d8 = 0;
    natives_long_2266e0 = 0;
    natives_long_2266e8 = 0;
    natives_byte_226740 = 0;
    natives_block_226720 = 0;
    natives_long_226730 = 0;
    natives_long_226748 = 0;
    natives_byte_226750 = 0;
    natives_block_2267e0 = 0;
    natives_block_2267f0 = 0;
    natives_block_226800 = 0;
    natives_block_226810 = 0;
    natives_block_226820 = 0;
    natives_block_226830 = 0;
    natives_block_226840 = 0;
    natives_block_226850 = 0;
    natives_block_226710 = 0;
    natives_block_226700 = 0;
}

// Looks up the handler of a hash and starts a new argument list.
int64 begin_native_call_context(int64 arg_1) {
    int64 result, value_1, value_2, value_3, value_4;
    int128 wide_1;

    natives_byte_226740 = 0;
    natives_block_226720 = 0;
    natives_long_226730 = 0;
    natives_long_226748 = 0;
    natives_byte_226750 = 0;
    wide_1 = 0;
    value_4 = 0;
    if (!natives_long_2266d0) {
        if (arg_1 == 0x742054EA53D89812LL) {
            value_1 = 2;
        } else if (arg_1 == 0x6471F11FF69D8A77LL) {
            value_1 = 0;
        } else {
            result = 0x92E8F3C3EA28A89FLL;
            if (arg_1 != 0x92E8F3C3EA28A89FLL)
                goto LABEL_8;
            value_1 = 1;
        }
        value_2 = 3 * value_1;
        *(uint64 *)&wide_1 = natives_data_1be170[3 * value_1 + 1];
        if (natives_long_2266d8)
            value_3 = ((long (*)())natives_long_2266d8)();
        else
            value_3 = 0;
        *((uint64 *)&wide_1 + 1) = value_3;
        value_4 = natives_data_1be170[value_2 + 2];
        goto LABEL_15;
    }
    result = ((long (*)())natives_long_2266d0)(arg_1, &wide_1);
    if (!(uint8)result) {
    LABEL_8:
        LOW32(natives_block_226710) = 1;
        return result;
    }
LABEL_15:
    result = value_4;
    natives_long_226730 = value_4;
    natives_block_226720 = wide_1;
    natives_long_226738 = arg_1;
    natives_byte_226740 = 1;
    return result;
}

// Adds one 64-bit argument, flagging overflow past 16.
int64 add_native_call_argument(int64 object_creation) {
    int64 result;

    result = natives_long_226748;
    if ((uint64)natives_long_226748 < 0x10) {
        ++natives_long_226748;
        natives_data_226760[result] = object_creation;
    } else {
        natives_byte_226750 = 1;
    }
    return result;
}

// Calls the found handler with the arguments and returns the result.
int128 *run_prepared_native_handler(void) {
    uint32 value_1;
    int64 value_2, value_7, value_8, value_13, savedregs;
    uint64 value_3, value_4, value_5, value_6, value_9, value_11, value_12, value_15, value_16;
    int128 wide_1, wide_2;
    char value_10;
    int invoke_native_handler_safely_2, value_14;
    int64 *pointer_1;
    uint128 buffer_1[8];

    value_1 = 2;
    if (natives_byte_226740 != 1 || (value_1 = 3, natives_byte_226750) || (value_1 = 4, !is_tick_claimed())) {
        ++*((uint64 *)&natives_block_226700 + 1);
        *(uint64 *)&natives_block_226710 = value_1;
    LABEL_8:
        natives_byte_226740 = 0;
        natives_block_226720 = 0;
        natives_long_226730 = 0;
        natives_long_226748 = 0;
        natives_byte_226750 = 0;
        natives_block_2267e0 = 0;
        natives_block_2267f0 = 0;
        natives_block_226800 = 0;
        natives_block_226810 = 0;
        natives_block_226820 = 0;
        natives_block_226830 = 0;
        natives_block_226840 = 0;
        natives_block_226850 = 0;
        return &natives_block_2267e0;
    }
    value_2 = natives_long_226748;
    if (natives_long_226748) {
        if ((uint64)natives_long_226748 < 4) {
            value_3 = 0;
        LABEL_13:
            value_5 = value_2 - value_3;
            pointer_1 = &savedregs + value_3 - 22;
            value_6 = value_3;
            value_7 = 0;
            do {
                pointer_1[value_7] = natives_data_226760[value_7 + value_6];
                ++value_7;
            } while (value_5 != value_7);
            goto LABEL_15;
        }
        value_3 = natives_long_226748 & 0xFFFFFFFFFFFFFFFCLL;
        value_4 = 0;
        do {
            wide_1 = *(uint128 *)&natives_data_226760[value_4 + 2];
            buffer_1[value_4 / 2] = *(uint128 *)&natives_data_226760[value_4];
            buffer_1[value_4 / 2 + 1] = wide_1;
            value_4 += 4LL;
        } while (value_3 != value_4);
        if (value_2 != value_3)
            goto LABEL_13;
    }
LABEL_15:
    if (natives_long_2266e0)
        ((long (*)())natives_long_2266e0)(natives_long_226738, buffer_1, value_2);
    value_16 = value_2;
    wide_2 = natives_block_226720;
    value_8 = natives_long_226738;
    natives_byte_226740 = 0;
    natives_block_226720 = 0;
    natives_long_226730 = 0;
    natives_long_226748 = 0;
    natives_byte_226750 = 0;
    natives_block_2267e0 = 0;
    natives_block_2267f0 = 0;
    natives_block_226800 = 0;
    natives_block_226810 = 0;
    natives_block_226820 = 0;
    natives_block_226830 = 0;
    natives_block_226840 = 0;
    natives_block_226850 = 0;
    value_9 = __rdtsc();
    if (((uint32)value_9 | ((uint64)HIGH32(value_9) << 32)) - long_2260b8 > *((uint64 *)&block_226060 + 1)) {
        *((uint64 *)&block_226060 + 1) = ((uint32)value_9 | ((uint64)HIGH32(value_9) << 32)) - long_2260b8;
        *(uint64 *)&block_226070 = long_2260c0;
        *((uint64 *)&block_226070 + 1) = natives_long_226738;
    }
    if (natives_long_2266f0) {
        value_10 = natives_long_2266f0();
        value_11 = value_16;
        invoke_native_handler_safely_2 =
            invoke_native_handler_safely(wide_2, *((int64 *)&wide_2 + 1), buffer_1, value_16, &natives_block_2267e0);
        if (value_10)
            natives_long_2266f8();
    } else {
        value_11 = value_16;
        invoke_native_handler_safely_2 =
            invoke_native_handler_safely(wide_2, *((int64 *)&wide_2 + 1), buffer_1, value_16, &natives_block_2267e0);
    }
    long_2260b8 = __rdtsc();
    value_12 = long_2260b8 - value_9;
    *(uint64 *)&block_226040 = long_2260b8 - value_9 + block_226040;
    long_2260c0 = value_8;
    LOW32(block_226050) = block_226050 + 1;
    if (*((uint64 *)&block_2260d0 + 3 * (((uint8)value_8 ^ BYTE4(value_8)) & 0x3F)) == value_8) {
        value_13 = *((uint64 *)&block_2260d0 + 3 * (((uint8)value_8 ^ BYTE4(value_8)) & 0x3F) + 1);
        value_14 = *((uint32 *)&block_2260d0 + 6 * (((uint8)value_8 ^ BYTE4(value_8)) & 0x3F) + 4) + 1;
    } else {
        *((uint64 *)&block_2260d0 + 3 * (((uint8)value_8 ^ BYTE4(value_8)) & 0x3F)) = value_8;
        value_14 = 1;
        value_13 = 0;
    }
    value_15 = value_12 + value_13;
    *((uint64 *)&block_2260d0 + 3 * (((uint8)value_8 ^ BYTE4(value_8)) & 0x3F) + 1) = value_15;
    *((uint32 *)&block_2260d0 + 6 * (((uint8)value_8 ^ BYTE4(value_8)) & 0x3F) + 4) = value_14;
    if (value_15 >= (uint64)block_226060) {
        *((uint64 *)&block_226050 + 1) = value_8;
        *(uint64 *)&block_226060 = value_15;
        DWORD1(block_226050) = value_14;
    }
    if (invoke_native_handler_safely_2) {
        ++*((uint64 *)&natives_block_226700 + 1);
        LOW32(natives_block_226710) = 5;
        DWORD1(natives_block_226710) = invoke_native_handler_safely_2;
        goto LABEL_8;
    }
    if (natives_long_2266e8)
        ((long (*)())natives_long_2266e8)(value_8, buffer_1, value_11, &natives_block_2267e0);
    *(uint64 *)&natives_block_226700 = natives_block_226700 + 1;
    *((uint64 *)&natives_block_226710 + 1) = value_8;
    *(uint64 *)&natives_block_226710 = 0;
    return &natives_block_2267e0;
}

// Returns the text for a status code from 0 to 6.
char *get_native_invoke_status_text(uint32 arg_1) {
    if (arg_1 > 6)
        return text_158a67;
    else
        return (char *)natives_data_186918 + natives_data_186918[arg_1];
}

// Stores a 16-byte pair of functions for native calls.
void set_native_thread_hooks(int128 *pointer_1) {
    natives_block_226890 = *pointer_1;
}

// Returns the first stored function of that pair.
int64 get_native_thread_hooks(void) {
    return natives_block_226890;
}

// Returns the flag that a native call is in progress.
int64 is_native_call_running(void) {
    return (uint8)natives_byte_2268a0;
}

// Tells whether a pointer equals the active call context.
bool is_current_native_context(int64 arg_1) {
    return arg_1 && natives_long_2268a8 == arg_1;
}

// Validates handler and arguments, builds a call context and calls it, returning a status.
int64 invoke_native_handler_safely(int64 arg_1, int64 arg_2, int64 arg_3, uint64 arg_4, int64 arg_5) {
    int64 value_1, result;
    uint64 value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8;
    int value_3, value_4;
    uint64 buffer_1[2];

    if (natives_byte_2268a0)
        return 6;
    if (!arg_1)
        return 1;
    if (!arg_2 || (value_1 = 0, result = 2, natives_block_226890) && *((uint64 *)&natives_block_226890 + 1)) {
        if (arg_4 > 0x10)
            return 3;
        if (!arg_3 && arg_4)
            return 4;
        if (!arg_5)
            return 5;
        wide_8 = 0;
        wide_7 = 0;
        wide_6 = 0;
        wide_5 = 0;
        wide_4 = 0;
        wide_3 = 0;
        wide_2 = 0;
        wide_1 = 0;
        if (!arg_4)
            goto LABEL_23;
        if (arg_4 == 1) {
            value_2 = 0;
        } else {
            value_2 = arg_4 & 0x1E;
            value_1 = 0;
            do {
                *(int128 *)((char *)&wide_1 + 8 * value_1) = *(uint128 *)(arg_3 + 8 * value_1);
                value_1 += 2;
            } while (value_2 != value_1);
            if (value_2 == arg_4) {
            LABEL_23:
                buffer_1[0] = &wide_1;
                buffer_1[1] = arg_5;
                value_3 = arg_4;
                value_4 = 2;
                natives_byte_2268a0 = 1;
                natives_long_2268a8 = (int64)buffer_1;
                if (arg_2)
                    ((int64 (*)())call_handler_in_context)(
                        arg_1, buffer_1, arg_2, natives_block_226890, *((uint64 *)&natives_block_226890 + 1), value_1, wide_1,
                        *((uint64 *)&wide_1 + 1), wide_2, *((uint64 *)&wide_2 + 1), wide_3, *((uint64 *)&wide_3 + 1), wide_4,
                        *((uint64 *)&wide_4 + 1), wide_5, *((uint64 *)&wide_5 + 1), wide_6, *((uint64 *)&wide_6 + 1), wide_7,
                        *((uint64 *)&wide_7 + 1), wide_8, *((uint64 *)&wide_8 + 1));
                else
                    ((int64 (*)())call_routine_with_context)(
                        arg_1, buffer_1, arg_3, arg_4, arg_5, value_1, wide_1, *((uint64 *)&wide_1 + 1), wide_2, *((uint64 *)&wide_2 + 1),
                        wide_3, *((uint64 *)&wide_3 + 1), wide_4, *((uint64 *)&wide_4 + 1), wide_5, *((uint64 *)&wide_5 + 1), wide_6,
                        *((uint64 *)&wide_6 + 1), wide_7, *((uint64 *)&wide_7 + 1), wide_8, *((uint64 *)&wide_8 + 1));
                natives_long_2268a8 = 0;
                natives_byte_2268a0 = 0;
                return 0;
            }
        }
        do {
            value_1 = *(uint64 *)(arg_3 + 8 * value_2);
            *((uint64 *)&wide_1 + value_2++) = value_1;
        } while (arg_4 != value_2);
        goto LABEL_23;
    }
    return result;
}

// Calls a handler with its context and returns the result.
int64 call_handler_in_context(int64 (*pointer_1)(int64), int64 arg_1, int64 arg_2, void (*pointer_2)(int64), void (*pointer_3)(int64)) {
    int64 value_1;

    pointer_2(arg_2);
    value_1 = pointer_1(arg_1);
    pointer_3(arg_2);
    return value_1;
}

// Stores the 40-byte table used to replace one native.
int64 set_native_replacement_data(int64 arg_1) {
    int64 result;
    int128 wide_1;

    result = AT(uint64, arg_1, 32);
    natives_long_22b318 = result;
    wide_1 = *(uint128 *)arg_1;
    natives_block_22b308 = AT(uint128, arg_1, 16);
    natives_block_22b2f8 = wide_1;
    natives_long_22b320 = 0;
    natives_int_22b328 = 0;
    return result;
}

// Returns the replacement routine for one native when its checks pass.
void *get_native_replacement_handler(int64 arg_1) {
    bool is_catalogue_copy_in_place_2;
    int64 (*result)();

    result = 0;
    if (arg_1 && (uint64)natives_block_22b2f8 == arg_1 && *((uint64 *)&natives_block_22b2f8 + 1) && !natives_int_22b328) {
        if (is_catalogue_copy_in_place(natives_block_22b308)) {
            is_catalogue_copy_in_place_2 = is_catalogue_copy_in_place(*((int64 *)&natives_block_22b308 + 1));
            result = 0;
            if (is_catalogue_copy_in_place_2)
                return inside_2d030;
        } else {
            return 0;
        }
    }
    return result;
}

// Probably: computes own values for a native and writes them into its results. Careful: this C does not know
// where the original gets rax from; the ELF uses the exact code.
char run_replaced_native(uint64 *pointer_1, int64 arg_1, int64 arg_2, void (*pointer_2)(uint64 *)) {
    int64 value_1;
    int value_2, value_3, value_4;
    uint32 *pointer_3;
    uint8 *pointer_4;

    // Never set in the original either: leftovers of the registers.
    pointer_3 = 0;
    LOW8(pointer_4) = compute_replacement_values(*pointer_3, &value_2);
    if ((uint8)pointer_4 && HIGH32(natives_long_22b320) <= 3) {
        ++HIGH32(natives_long_22b320);
        pointer_2(pointer_1);
        pointer_4 = (uint8 *)pointer_1[1];
        if (*pointer_4 != 1 || (LOW32(pointer_4) = **(uint32 **)(*pointer_1 + 8LL), (uint32)pointer_4 != value_2) ||
            (LOW32(pointer_4) = **(uint32 **)(*pointer_1 + 16LL), (uint32)pointer_4 != value_3) ||
            (LOW32(pointer_4) = **(uint32 **)(*pointer_1 + 24LL), (uint32)pointer_4 != value_4)) {
            ++natives_int_22b328;
        }
    } else {
        LOW32(natives_long_22b320) = natives_long_22b320 + 1;
        *(uint64 *)pointer_1[1] = (uint8)pointer_4;
        if ((uint8)pointer_4) {
            value_1 = *pointer_1;
            **(uint32 **)(*pointer_1 + 8LL) = value_2;
            **(uint32 **)(value_1 + 16) = value_3;
            pointer_4 = *(uint8 **)(value_1 + 24);
            *(uint32 *)pointer_4 = value_4;
        }
    }
    return (char)pointer_4;
}

// Probably: reads game objects to build the replacement values.
char compute_replacement_values(uint32 arg_1, uint32 *pointer_1) {
    char value_1;

    if (find_catalogue_record(natives_block_22b308, arg_1)) {
        memcpy_import();
        if (value_1 == 1)
            memcpy_import();
    }
    return 0;
}

// Returns the counters of the replacement.
int64 get_native_replacement_counts(void) {
    return natives_long_22b320;
}

// Binary searches 6828 PC offsets and returns the matching native hash.
char find_native_by_offset(uint32 arg_1, uint64 *pointer_1) {
    int value_1, value_2, value_3;

    value_1 = 0;
    value_2 = 6828;
    do {
        value_3 = (value_2 + value_1) / 2;
        if (natives_data_18a0a0[value_3] < arg_1)
            value_1 = value_3 + 1;
        else
            value_2 = (value_2 + value_1) / 2;
    } while (value_1 < value_2);
    if (value_1 == 6828 || natives_data_18a0a0[value_1] != arg_1)
        return 0;
    *pointer_1 = natives_data_190b50[value_1];
    return 1;
}

// Returns the address of the routine that calls natives for a mod.
void *get_native_caller_standin() {
    return inside_58c00;
}

// Calls a native for a mod after checking argument count and pointers.
void call_native_for_mod(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    uint64 value_2;

    if (arg_1 && AT(uint64, arg_1, 8)) {
        value_1 = AT(uint32, arg_1, 16);
        if (!value_1)
            goto LABEL_8;
        if (!*(uint64 *)arg_1)
            return;
        if (value_1 >= 0x11) {
            if (!natives_long_2aa210++)
                write_log_line_cc1cc("a native with %u arguments: too many", value_1);
        } else {
        LABEL_8:
            ++natives_long_2aa208;
            make_script_program_value(arg_2, arg_2);
            if (AT(uint32, arg_1, 16)) {
                value_2 = 0;
                do
                    check_native_vector_argument(*(uint64 **)(*(uint64 *)arg_1 + 8 * value_2++));
                while (value_2 < AT(uint32, arg_1, 16));
            }
            if (restore_changed_arguments())
                memcpy_import();
        }
    }
}

// Stores the game base used to read the player value.
void set_player_base(int64 arg_1) {
    natives_long_2aa228 = arg_1;
}

// Returns the stand-in for function id 29.
void *get_player_ped_standin(int arg_1) {
    int64 (*result)();

    result = 0;
    if (arg_1 == 29)
        return inside_58ef2;
    return result;
}

// Returns whether the watched player field is set up.
int64 is_player_field_ready(void) {
    int64 result;

    if (!natives_long_2aa228)
        return 0;
    LOW8(result) = is_player_field_set();
    return result;
}

// Tells whether the field is no longer its unset marker. Careful: this C does not know where the original gets
// rax from; the ELF uses the exact code.
bool is_player_field_set() {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    return AT(uint32, value_1, 72369320) != 13034644;
}

// Tells whether an address range lies inside the watched player field.
bool is_range_in_player_field(uint64 arg_1, uint64 arg_2) {
    bool result;

    result = 0;
    if (natives_long_2aa228 && arg_2 <= 5 && natives_long_2aa228 + 72369319 <= arg_1)
        return arg_1 + arg_2 <= natives_long_2aa228 + 72369324;
    return result;
}

// Calls a game function at a fixed offset from the base.
int64 call_game_player_function(void) {
    return ((int64 (*)(void))(natives_long_2aa228 + 72369280))();
}

// Copies a pair of values the host provides, or zeros.
uint64 *copy_host_pair(uint64 *pointer_1) {
    int64 value_1;
    uint64 *finish_native_call_2;

    begin_native_call(0x6471F11FF69D8A77LL);
    finish_native_call_2 = (uint64 *)finish_native_call();
    if (finish_native_call_2) {
        *pointer_1 = *finish_native_call_2;
        value_1 = finish_native_call_2[1];
    } else {
        *pointer_1 = 0;
        value_1 = 0;
    }
    pointer_1[1] = value_1;
    return pointer_1;
}

// Special-cases natives that create script-typed things, refusing ones that cannot run.
int64 make_script_program_value(int64 arg_1, int64 arg_2) {
    int64 value_1, value_3, current_script_program;
    uint64 value_2;
    int current_routine_index, value_4;

    value_1 = arg_1;
    if (arg_1 <= (int64)0xD726B338CE1546BELL) {
        if (arg_1 > (int64)0xBE0CD35CB9D2103CLL) {
            if (arg_1 <= (int64)0xC66E5C39D8F38064LL) {
                if (arg_1 > (int64)0xC362C39E29C959CDLL) {
                    if (arg_1 == 0xC362C39E29C959CELL)
                        goto LABEL_54;
                    value_2 = 0xC3A8018F37C83A00LL;
                } else {
                    if (arg_1 == 0xBE0CD35CB9D2103DLL)
                        goto LABEL_54;
                    value_2 = 0xC1D326E309B1F532LL;
                }
            } else if (arg_1 <= (int64)0xCB938A84ADA7AA52LL) {
                if (arg_1 == 0xC66E5C39D8F38065LL)
                    goto LABEL_54;
                value_2 = 0xCAC8B3FE410DB19ELL;
            } else {
                if (arg_1 == 0xCB938A84ADA7AA53LL || arg_1 == 0xCF902F3C2A90438DLL)
                    goto LABEL_54;
                value_2 = 0xD4FDD90280068F62LL;
            }
        } else if (arg_1 <= (int64)0xA0A1CFBB9A79C348LL) {
            if (arg_1 > (int64)0x8BA8C1C246006183LL) {
                if (arg_1 == 0x8BA8C1C246006184LL)
                    goto LABEL_54;
                value_2 = 0x9F27CDC3B3F9CCBFLL;
            } else {
                if (arg_1 == 0x8028290CFD9E5C58LL)
                    goto LABEL_54;
                value_2 = 0x84FAC91ED5FE7B56LL;
            }
        } else if (arg_1 <= (int64)0xB5D931480F975EE6LL) {
            if (arg_1 == 0xA0A1CFBB9A79C349LL)
                goto LABEL_54;
            value_2 = 0xA490361132B4E30ALL;
        } else {
            if (arg_1 == 0xB5D931480F975EE7LL || arg_1 == 0xB776F68AB1521E6BLL)
                goto LABEL_54;
            value_2 = 0xBAE974AEF471004CLL;
        }
    LABEL_53:
        if (arg_1 != value_2)
            return begin_native_call(value_1);
        goto LABEL_54;
    }
    if (arg_1 <= 0x369B62E9F091CA36LL) {
        if (arg_1 <= (int64)0xEEE1A7927BDBDDFCLL) {
            if (arg_1 > (int64)0xDE519674CF96B70CLL) {
                if (arg_1 == 0xDE519674CF96B70DLL)
                    goto LABEL_54;
                value_2 = 0xE964952958DEF7B3LL;
            } else {
                if (arg_1 == 0xD726B338CE1546BFLL)
                    goto LABEL_54;
                value_2 = 0xDA34BB10F77B476CLL;
            }
        } else if (arg_1 <= (int64)0xF6BF758C39719D59LL) {
            if (arg_1 == 0xEEE1A7927BDBDDFDLL)
                goto LABEL_54;
            value_2 = 0xF6B90B9A3B4F8493LL;
        } else {
            if (arg_1 == 0xF6BF758C39719D5ALL || arg_1 == 0x565F19B487129C6LL)
                goto LABEL_54;
            value_2 = 0x28C06A9D385C0DAELL;
        }
        goto LABEL_53;
    }
    if (arg_1 > 0x62D7F2A8EC299D66LL) {
        if (arg_1 <= 0x6616897E9C93C20BLL) {
            if (arg_1 == 0x62D7F2A8EC299D67LL)
                goto LABEL_54;
            value_2 = 0x6321D48241F15CF0LL;
        } else {
            if (arg_1 == 0x6616897E9C93C20CLL || arg_1 == 0x7CB2C44217AD78A0LL)
                goto LABEL_54;
            value_2 = 0x6938061DC7C7076CLL;
        }
        goto LABEL_53;
    }
    if (arg_1 <= 0x42687BA33EC86A15LL) {
        if (arg_1 == 0x369B62E9F091CA37LL)
            goto LABEL_54;
        value_2 = 0x38DF8677F06E106CLL;
        goto LABEL_53;
    }
    if (arg_1 != 0x42687BA33EC86A16LL && arg_1 != 0x5E25DF8A99A4AFA9LL) {
        value_2 = 0x60C8B2411C930723LL;
        goto LABEL_53;
    }
LABEL_54:
    current_routine_index = get_current_routine_index();
    if (current_routine_index < 0)
        value_3 = 0;
    else
        value_3 = data_2c9a90[current_routine_index];
    value_4 = 301;
    while (1) {
        if (!is_script_tick_running()) {
            current_script_program = get_current_script_program();
            if (current_script_program) {
                if (current_script_program == value_3 || value_3 == 0)
                    break;
            }
        }
        advance_expected_frame();
        if (!--value_4 || !(uint8)give_mods_frame_turn(0)) {
            write_log_line_cc1cc("%016llx makes something with a type of script program %#llx, and that does not run: refused", arg_1,
                                 value_3);
            value_1 = 0;
            return begin_native_call(value_1);
        }
    }
    return begin_native_call(value_1);
}

// Validates an array of object pointers in native arguments before use.
int64 check_native_vector_argument(uint64 *translate_image_address_2) {
    uint64 value_1, translate_image_address_4, value_3, value_4;
    int64 value_2;
    int64 *translate_image_address_3;

    value_1 = __rdtsc();
    if ((uint64)(translate_image_address_2 - 0x2000) >> 16 <= 0x7FFFFFFE && ((uint8)translate_image_address_2 & 7) == 0 &&
        is_memory_readable(translate_image_address_2, 8)) {
        fix_object_pointer_if_low(translate_image_address_2);
        value_2 = 0;
        translate_image_address_3 = translate_image_address_2;
        do {
            if ((uint64)(0x7FFFFFFF0000LL - (uint64)translate_image_address_2 + 65543) >> 3 == value_2 ||
                !is_memory_readable(translate_image_address_3, 8))
                break;
            translate_image_address_4 = *translate_image_address_3;
            if ((uint64)(*translate_image_address_3 - 0x10000) < 0x7FFFFFFF0000LL && (translate_image_address_4 & 7) == 0 &&
                is_memory_readable(translate_image_address_4, 8))
                fix_object_pointer_if_low(*translate_image_address_3);
            ++value_2;
            ++translate_image_address_3;
        } while (value_2 != 8);
    }
    value_3 = __rdtsc();
    value_4 = ((uint32)value_3 | ((uint64)HIGH32(value_3) << 32)) - value_1;
    *(uint64 *)&block_226860 = value_4 + block_226860;
    ++DWORD2(block_226860);
    long_299940 += value_4;
    return push_native_argument(translate_image_address_2);
}

extern _UNKNOWN inside_5adf0;

// Continues only for pointers in the normal user range. Careful: it goes on inside of another function, and this
// C does not show what it hands over; the ELF uses the exact code.
int64 fix_object_pointer_if_low(int64 arg_1) {
    if ((uint64)(arg_1 - 65512) >> 16 > 0x7FFFFFFE)
        continue_at(inside_5adf0);
    return (int64)check_native_object_argument(arg_1);
}

// Checks the object behind a native's argument and saves and replaces a bad field.
uint64 *check_native_object_argument(int64 arg_1) {
    uint64 value_1, value_2;
    int64 value_3, value_4, value_5, value_6, value_7, value_8, value_9;
    Vec128 vector_1;
    uint64 *result;
    uint64 *pointer_1;
    uint64 *pointer_2;
    char *text_1;

    result = (uint64 *)(arg_1 & 7);
    if ((arg_1 & 7) == 0) {
        pointer_1 = (uint64 *)(arg_1 + 24);
        LOW8(result) = is_memory_readable(arg_1 + 24, 8);
        if ((uint8)result) {
            value_1 = *pointer_1;
            result = (uint64 *)(*pointer_1 - 0x10000);
            if ((uint64)result < 0x7FFFFFFF0000LL) {
                result = (uint64 *)(*pointer_1 & 7);
                if ((value_1 & 7) == 0) {
                    LOW8(result) = is_memory_readable(*pointer_1, 8);
                    if ((uint8)result) {
                        value_2 = *(uint64 *)value_1;
                        result = (uint64 *)(*(uint64 *)value_1 - 0x10000LL);
                        if ((uint64)result < 0x7FFFFFFF0000LL) {
                            result = (uint64 *)(*(uint64 *)value_1 & 7LL);
                            if ((value_2 & 7) == 0) {
                                LOW8(result) = is_memory_readable(*(uint64 *)value_1, 32);
                                if ((uint8)result) {
                                    result = (uint64 *)find_module_by_address();
                                    if (result) {
                                        if (result[4]) {
                                            value_3 = 0;
                                            while (1) {
                                                value_4 = *(uint64 *)(value_2 + 8 * value_3);
                                                if (value_4) {
                                                    if ((uint64)(value_4 - result[2]) >= result[3])
                                                        break;
                                                }
                                                if (++value_3 == 3) {
                                                    if (AT(uint64, value_2, 24) - result[2] < result[3]) {
                                                        pointer_2 = &natives_data_2d2698;
                                                        if (natives_int_2d2584 <= 15) {
                                                            result = (uint64 *)is_memory_writable();
                                                            if ((uint8)result) {
                                                                result = *(uint64 **)value_1;
                                                                value_5 = natives_int_2d26a0;
                                                                if (natives_int_2d26a0 <= 0) {
                                                                LABEL_23:
                                                                    ++natives_int_2d26a0;
                                                                    value_7 = 136 * value_5;
                                                                    text_1 = (char *)&natives_data_2d26b0 + value_7 + 8;
                                                                    *(uint64 *)((char *)&natives_data_2d26b0 + value_7) = result;
                                                                    value_8 = 0;
                                                                    vector_1 = mm_shuffle_epi32((Vec128)(uint64)standin_return_zero_f, 68);
                                                                    do {
                                                                        *(Vec128 *)&text_1[8 * value_8] = vector_1;
                                                                        value_8 += 2;
                                                                    } while (value_8 != 16);
                                                                    *(uint64 *)((char *)&natives_data_2d26b0 + value_7 + 72) =
                                                                        strip_markup_from_game_text;
                                                                    result = *(uint64 **)value_1;
                                                                } else {
                                                                    text_1 = (char *)&natives_data_2d26b8;
                                                                    value_6 = (uint32)natives_int_2d26a0;
                                                                    while (*((uint64 **)text_1 - 1) != result) {
                                                                        text_1 += 136;
                                                                        if (!--value_6) {
                                                                            if (natives_int_2d26a0 == 16)
                                                                                goto LABEL_27;
                                                                            goto LABEL_23;
                                                                        }
                                                                    }
                                                                }
                                                                value_9 = natives_int_2d2584++;
                                                                value_9 *= 16;
                                                                *(uint64 *)((char *)&natives_data_2d2590 + value_9) = value_1;
                                                                *(uint64 *)((char *)&natives_data_2d2590 + value_9 + 8) = result;
                                                                *(uint64 *)value_1 = text_1;
                                                                pointer_2 = &natives_data_2d2690;
                                                            }
                                                        }
                                                    LABEL_27:
                                                        ++*pointer_2;
                                                    }
                                                    return result;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Restores the values that were replaced during a native call.
int64 restore_changed_arguments(void) {
    int64 result, value_2;
    int value_1;
    bool value_3;
    uint64 *pointer_1;

    result = finish_native_call();
    if (natives_int_2d2584) {
        value_1 = natives_int_2d2584 - 1;
        pointer_1 = (uint64 *)((char *)&natives_data_2d2590 + 16 * natives_int_2d2584 - 8);
        value_2 = natives_int_2d2584 - 1LL;
        do {
            *(uint64 *)*(pointer_1 - 1) = *pointer_1;
            --value_2;
            pointer_1 -= 2;
            value_3 = value_1 == 0;
            value_1 = value_2;
        } while (!value_3);
        natives_int_2d2584 = 0;
    }
    return result;
}

// Returns the replacement function for a numbered game function.
void *get_replacement_native_function(int arg_1) {
    int64 (*result)();

    switch (arg_1) {
    case 30:
        result = inside_5c50a;
        break;
    case 31:
        result = inside_5c522;
        break;
    case 32:
        result = inside_5c52e;
        break;
    case 33:
        result = inside_5c53a;
        break;
    case 34:
        result = inside_5c806;
        break;
    case 35:
        result = inside_5c812;
        break;
    case 36:
        result = inside_5c8ea;
        break;
    case 37:
        result = inside_5c8f6;
        break;
    case 38:
        result = inside_5c902;
        break;
    case 39:
        result = inside_5c90e;
        break;
    case 40:
        result = (int64 (*)())return_clothing_lookup_native;
        break;
    case 41:
        result = (int64 (*)())apply_ped_clothing_native;
        break;
    case 42:
        result = (int64 (*)())ignore_native_call_third;
        break;
    case 43:
        result = (int64 (*)())build_outfit_native;
        break;
    case 44:
        result = (int64 (*)())ignore_native_call_fourth;
        break;
    case 45:
        result = (int64 (*)())ignore_native_call_fifth;
        break;
    case 46:
        result = (int64 (*)())forward_part_list_item_native;
        break;
    case 47:
        result = (int64 (*)())ignore_native_call_second;
        break;
    case 48:
        result = inside_5c7fa;
        break;
    case 49:
        result = (int64 (*)())forward_clothing_query_native;
        break;
    case 50:
        result = inside_5c5dc;
        break;
    case 51:
        result = inside_5c5e8;
        break;
    case 52:
        result = (int64 (*)())handle_dressed_watch_native;
        break;
    case 70:
        result = inside_5c516;
        break;
    case 71:
        result = (int64 (*)())ignore_native_call_first;
        break;
    default:
        result = 0;
        break;
    }
    return result;
}

// Probably: replacement native that passes its arguments to a ped clothing function.
int64 PC_CALL forward_clothing_query_native(int64 arg_1, int64 arg_2) {
    return find_vehicle_model_entry(arg_1, (uint32 *)arg_2);
}

// Handles a clothing native and logs that dressing notifications are not supported.
int64 PC_CALL handle_dressed_watch_native(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint8 value_1;
    uint32 value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    int64 value_3, value_4;

    if (arg_2) {
        value_1 = arg_3;
        value_2 = 0;
        if (find_catalogue_of_record(arg_1, 0, &wide_1)) {
            if (value_3 && AT(uint64, value_3, 8) || value_4 && AT(uint64, value_4, 8)) {
                value_2 = 0;
                write_log_line_cc1cc(aTheModWantsToK);
            } else {
                return (uint8)start_vehicle_game_action(&wide_1, arg_2, value_1, arg_4);
            }
        }
    } else {
        return 0;
    }
    return value_2;
}

// Finds the part list buffer of the caller and passes one item to the game.
void *PC_CALL forward_part_list_item_native(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;
    int value_3;
    void *result;

    result = &natives_data_2ddc00;
    value_1 = arg_1 - (uint64)&natives_data_2ddc00 - 8;
    value_2 = 0;
    while (1) {
        if (arg_2) {
            value_3 = *(uint32 *)((char *)&natives_data_2ddc00 + value_2);
            if (value_3) {
                if (value_1 == value_2)
                    break;
            }
        }
        value_2 += 53256;
        if (value_2 == 213024)
            return result;
    }
    LOW8(result) = fit_vehicle_part(value_3, AT(uint32, arg_2, 32), arg_3, arg_4);
    return result;
}

// Empty replacement for a native.
int64 PC_CALL ignore_native_call_first(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                       int64 arg_8) {
    return ((int64 (*)())forward_part_list_release)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Empty replacement for a native.
int64 PC_CALL ignore_native_call_second(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                        int64 arg_8) {
    return ((int64 (*)())check_list_output_first)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Passes a ped and a list of clothing categories to the clothing removal function.
int64 PC_CALL remove_ped_clothing_native(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint8 value_1;
    int64 result;
    uint32 handle_pair;
    int128 player_person_handle, wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;

    value_1 = arg_4;
    LOW8(result) = find_catalogue_of_record(arg_1, 0, &player_person_handle);
    if ((uint8)result) {
        handle_pair = resolve_handle_pair(&player_person_handle);
        apply_vehicle_data_buffer(handle_pair, *(uint64 *)arg_2, AT(uint32, arg_2, 8), value_1);
    }
    return result;
}

// Probably: stores the result of a clothing lookup as the native's return value.
uint32 *PC_CALL return_clothing_lookup_native(int64 arg_1, int64 arg_2, int64 arg_3) {
    *(uint32 *)arg_1 = get_vehicle_state_flag(arg_3, (uint8 *)arg_2);
    return (uint32 *)arg_1;
}

// Probably: resolves a ped handle and calls a clothing function with two arguments.
int64 PC_CALL apply_ped_clothing_native(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint8 value_1;
    uint32 value_2, value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;

    value_1 = arg_3;
    value_2 = arg_2;
    value_3 = 0;
    if (find_catalogue_of_record(arg_1, 0, &wide_1))
        return (uint8)set_vehicle_indexed_flag(&wide_1, value_2, value_1);
    return value_3;
}

// Empty replacement for a native.
int64 PC_CALL ignore_native_call_third(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                       int64 arg_8) {
    return ((int64 (*)())apply_to_ped_by_handle)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Builds an outfit for a known request, else logs that it was not done.
int64 PC_CALL build_outfit_native(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;
    uint32 value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    int value_3;
    int128 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_3 && AT(uint64, arg_3, 8) == long_2d96b8 + 59047200) {
        pointer_1 = *(int128 **)arg_3;
        wide_1 = *(uint128 *)*(uint64 *)arg_3;
        value_3 = *((uint32 *)pointer_1 + 4);
        value_2 = 0;
        if (DWORD1(wide_1) == (uint32)arg_1)
            return (uint8)apply_outfit_item_to_ped((int *)&wide_1);
    } else {
        value_2 = 0;
        write_log_line_cc1cc(aTheModBuildsAn, value_1, arg_2, arg_1);
    }
    return value_2;
}

// Empty replacement for a native.
int64 PC_CALL ignore_native_call_fourth(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                        int64 arg_8) {
    return ((int64 (*)())apply_outfit_item_if_given)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Empty replacement for a native.
int64 PC_CALL ignore_native_call_fifth(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                       int64 arg_8) {
    return ((int64 (*)())forward_clothing_value_native)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Returns the game object for a given handle, or zero.
int64 get_object_from_handle_native(int64 arg_1) {
    int64 object_pointer;

    if (!arg_1)
        return 0;
    object_pointer = resolve_object_pointer((int128 *)arg_1);
    note_person_object_fetched(object_pointer);
    return object_pointer;
}

// Writes the full handle for a script handle to the output.
uint128 *get_handle_by_index_native(int64 arg_1, uint128 *pointer_1, uint32 arg_2) {
    int128 wide_1;

    wide_1 = 0;
    find_catalogue_of_record(arg_1, arg_2, &wide_1);
    if (pointer_1)
        *pointer_1 = wide_1;
    return pointer_1;
}

// Checks a vehicle handle and returns its object.
int64 get_vehicle_object_native(int64 arg_1) {
    if (arg_1 && (uint32)is_handle_of_type((uint128 *)arg_1))
        return resolve_object_pointer((int128 *)arg_1);
    else
        return 0;
}

// Reads a vehicle's parts into one of four buffers and returns a filled record.
char *list_vehicle_parts_native(int64 arg_1) {
    int64 i, value_6, value_7;
    int value_1, value_2, value_8;
    uint32 value_4, value_5, value_9;
    char *text_1;
    char *value_3;
    char *text_2;
    uint8 *pointer_1;

    if (!(uint8)list_vehicle_parts(arg_1, &value_8, &natives_data_2db800, 0x180u))
        return 0;
    for (i = 0; i != 213024; i += 53256) {
        if (*(uint32 *)((char *)&natives_data_2ddc00 + i) == (uint32)arg_1) {
            text_1 = (char *)&natives_data_2ddc00 + i;
            goto LABEL_10;
        }
    }
    value_1 = natives_int_311c20++;
    value_2 = value_1 + 3;
    if (value_1 >= 0)
        value_2 = value_1;
    text_1 = (char *)&natives_data_2ddc00 + 53256 * (int)(value_1 - (value_2 & 0xFFFFFFFC));
    *(uint32 *)text_1 = arg_1;
LABEL_10:
    value_4 = value_9;
    value_5 = 384;
    if (value_9 < 0x180)
        value_5 = value_9;
    value_3 = text_1 + 8;
    memset();
    if (value_4) {
        text_2 = text_1 + 4136;
        pointer_1 = &natives_data_2db810;
        value_6 = 1032;
        value_7 = 0;
        do {
            *(uint128 *)&text_2[value_7 + 80] = 0;
            *(uint128 *)&text_2[value_7 + 64] = 0;
            *(uint128 *)&text_2[value_7 + 48] = 0;
            *(uint128 *)&text_2[value_7 + 32] = 0;
            *(uint128 *)&text_2[value_7 + 16] = 0;
            *(uint128 *)&text_2[value_7] = 0;
            *(uint128 *)&text_2[value_7 - 16] = 0;
            *(uint128 *)&text_2[value_7 - 32] = 0;
            *(uint64 *)&text_2[value_7 - 16] = *((uint64 *)pointer_1 - 1);
            text_2[value_7 - 7] = *pointer_1;
            *(uint32 *)&text_2[value_7] = *((uint32 *)pointer_1 - 4);
            *(uint64 *)&text_1[value_6] = &text_1[value_7 + 4104];
            pointer_1 += 24;
            value_7 += 128;
            value_6 += 8;
        } while ((uint64)value_5 << 7 != value_7);
    }
    *((uint32 *)text_1 + 186) = value_8;
    *((uint32 *)text_1 + 195) = value_5;
    *((uint64 *)text_1 + 98) = text_1 + 1032;
    return value_3;
}

extern _UNKNOWN inside_5cdbe;

// Returns early on a null output, else continues storing a part value. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 check_and_store_part_value(int64 arg_1) {
    uint32 value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (!arg_1)
        continue_at(inside_5cdbe);
    return store_part_value_result((uint32 *)arg_1, value_2, value_1);
}

// Writes the result of a vehicle part lookup to the output.
int64 store_part_value_result(uint32 *pointer_1, uint32 arg_1, uint32 arg_2) {
    int64 result;

    result = find_vehicle_part_in_slot(arg_1, arg_2);
    *pointer_1 = result;
    return result;
}

// Returns its argument unchanged.
int64 return_first_argument_native(int64 arg_1) {
    read_vehicle_second_vector(arg_1);
    return arg_1;
}

// Calls a ped function only if the argument is not null.
int64 forward_nonnull_ped_call(int64 arg_1) {
    if (arg_1)
        return get_vehicle_vector_lookup(arg_1);
    else
        return 0;
}

// Finds the part list slot of the caller and passes its id to the game.
int64 forward_part_list_release(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2, result;

    value_1 = arg_1 - (uint64)&natives_data_2ddc00 - 8;
    value_2 = 0;
    while (1) {
        result = *(uint32 *)((char *)&natives_data_2ddc00 + value_2);
        if ((uint32)result) {
            if (value_1 == value_2)
                break;
        }
        value_2 += 53256;
        if (value_2 == 213024)
            return result;
    }
    return remove_slot_part_checked(result);
}

extern _UNKNOWN inside_5ce9d;

// Returns early on a null output, else fetches the first kind of list. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 check_list_output_first(int64 arg_1, int64 arg_2) {
    if (!arg_2)
        continue_at(inside_5ce9d);
    return fetch_list_to_ring_buffer(arg_1, arg_2);
}

// Reads up to 4096 entries into one of two buffers and describes them in the output.
int64 fetch_list_to_ring_buffer(int64 arg_1, int64 arg_2) {
    int value_1, value_2;
    int64 result;
    char *text_1;
    char *text_2;

    value_1 = natives_int_319c30++;
    text_1 = (char *)&natives_data_311c30 + 0x4000 * (int64)(value_1 % 2);
    result = list_fitting_vehicle_parts(arg_1, text_1, 4096);
    value_2 = 4096;
    if ((uint32)result < 0x1000)
        value_2 = result;
    text_2 = 0;
    if ((uint32)result)
        text_2 = text_1;
    *(uint32 *)arg_2 = 4096;
    AT(uint32, arg_2, 4) = value_2;
    AT(uint64, arg_2, 8) = text_2;
    return result;
}

extern _UNKNOWN inside_5cf15;

// Returns early on a null output, else fetches the second kind of list. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 check_list_output_second(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (!arg_3)
        continue_at(inside_5cf15);
    return fetch_filtered_list_to_buffer(arg_1, arg_2, arg_3);
}

// Reads a two-argument list into one of two buffers and describes it in the output.
int64 fetch_filtered_list_to_buffer(int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1, value_2;
    int64 result;
    char *text_1;
    char *text_2;

    value_1 = natives_int_319c30++;
    text_1 = (char *)&natives_data_311c30 + 0x4000 * (int64)(value_1 % 2);
    result = list_vehicle_slot_options(arg_1, arg_2, text_1, 4096);
    value_2 = 4096;
    if ((uint32)result < 0x1000)
        value_2 = result;
    text_2 = 0;
    if ((uint32)result)
        text_2 = text_1;
    *(uint32 *)arg_3 = 4096;
    AT(uint32, arg_3, 4) = value_2;
    AT(uint64, arg_3, 8) = text_2;
    return result;
}

// Forwards to the function that returns a ped's clothing data.
int64 get_ped_clothing_data_native(int64 arg_1) {
    return get_vehicle_by_handle(arg_1);
}

// Forwards three arguments to a ped clothing function.
int64 forward_clothing_call_native(int64 arg_1, int64 arg_2, int64 arg_3) {
    return set_vehicle_part_value(arg_1, arg_2, arg_3);
}

// Returns its argument unchanged.
int64 return_argument_unchanged_native(int64 arg_1) {
    read_vehicle_vector_value(arg_1);
    return arg_1;
}

// Returns zero on a null pointer, else calls a clothing function.
int64 check_pointer_before_clothing_call(int64 arg_1) {
    if (arg_1)
        return call_clothing_check_native(arg_1);
    else
        return 0;
}

// Returns the boolean result of a ped clothing function.
int64 call_clothing_check_native(int64 arg_1) {
    return (uint8)apply_vehicle_vector_value((int64 *)arg_1);
}

// Copies a clothing record to the output, or a default one.
int64 get_clothing_record_native(int64 arg_1, int64 *pointer_1) {
    int64 value_1, value_2;
    bool test_vehicle;
    int value_3;
    int64 *pointer_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_3 = *((uint32 *)pointer_1 + 2);
    value_2 = *pointer_1;
    test_vehicle = test_vehicle_at_position(&value_2, pointer_1, value_1);
    pointer_2 = (int64 *)&natives_data_19e258;
    if (test_vehicle)
        pointer_2 = &value_2;
    *(uint64 *)arg_1 = *pointer_2;
    AT(uint32, arg_1, 8) = *((uint32 *)pointer_2 + 2);
    return arg_1;
}

// Resolves a ped handle and calls a clothing function for it.
int64 apply_to_ped_by_handle(uint32 arg_1, int64 arg_2, int64 arg_3) {
    int64 result;
    uint128 buffer_1[2];

    LOW8(result) = find_catalogue_of_record(arg_2, 0, buffer_1);
    if ((uint8)result)
        attach_vehicle_component_action(arg_1, buffer_1, arg_3);
    return result;
}

// Decodes a packed pool reference and applies the item to that ped.
int64 apply_outfit_item_to_ped(int *pointer_1) {
    int value_1;
    uint32 value_2, value_5, value_6;
    int64 value_3, value_4;
    uint128 buffer_1[2];

    value_1 = *pointer_1;
    value_2 = 0;
    if ((uint8)get_catalogue_pool_info(0, &value_4)) {
        value_3 = value_1 & 0x1FFFF;
        if ((uint32)value_3 < value_6) {
            value_2 = 0;
            if (find_catalogue_of_record(value_4 + value_3 * value_5, 0, buffer_1))
                return (uint32)create_vehicle_effect_action(pointer_1[1], buffer_1, *((uint8 *)pointer_1 + 8));
        }
    }
    return value_2;
}

// Applies the outfit item only if the pointer is not null.
int64 apply_outfit_item_if_given(int64 arg_1) {
    int64 result;

    if (arg_1)
        return apply_outfit_item_to_ped((int *)arg_1);
    return result;
}

// Forwards one argument to a ped clothing function.
int64 forward_clothing_value_native(int64 arg_1) {
    return stop_game_task_by_id(arg_1);
}

// Pushes the arguments and calls the game script function.
int64 call_game_native(int64 arg_1, int64 arg_2, int arg_3) {
    int64 value_1;

    begin_native_call(arg_1);
    if (arg_3 > 0) {
        value_1 = 0;
        do
            push_native_argument(*(uint64 *)(arg_2 + 8 * value_1++));
        while (arg_3 != value_1);
    }
    return finish_native_call();
}

// Returns false for an empty handle, else asks the game.
int64 check_entity_exists(int128 player_person_handle) {
    int64 value_1, value_2, value_3, value_4, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    if (player_person_handle == 0)
        return 0;
    LOW8(result) = ask_game_entity_exists(player_person_handle, *((int64 *)&player_person_handle + 1), value_1, value_2, value_3, value_4);
    return result;
}

// Calls the game function that tells whether an entity exists.
bool ask_game_entity_exists(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    uint64 buffer_1[4];

    buffer_1[0] = arg_1;
    buffer_1[1] = arg_2;
    buffer_1[2] = 0;
    return *(uint8 *)call_game_native(0xD1F0E9882BD42914LL, buffer_1, 2) != 0;
}

// Returns the player's handle from a native call.
int64 get_player_person_handle(void) {
    begin_native_call(0x6471F11FF69D8A77LL);
    return *(uint64 *)finish_native_call();
}

// Compares a name with gameFn.
bool is_not_game_function_name(int64 arg_1) {
    return (uint32)strcmp() != 0;
}

extern _UNKNOWN inside_7235c;

// Returns if already reported, else reports. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
int64 refuse_game_function_once(void) {
    int value_1, value_2, value_5, value_6;
    int64 value_3, value_4;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    value_6 = 0;
    if (natives_byte_367ab0)
        continue_at(inside_7235c);
    return refuse_game_function_call(value_3, value_4, value_1, value_2, value_5, value_6);
}

// Logs that gameFn calls are refused.
int64 refuse_game_function_call(int64 arg_1, int64 arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    const char *text_1;

    natives_byte_367ab0 = 1;
    text_1 = (const char *)&data_15b0c2;
    if (arg_1)
        text_1 = (const char *)arg_1;
    write_log_line_cc1cc("gameFn(\"%s\"): refused, the game's functions take their arguments differently here than a PC mod gives them",
                         text_1);
    return 0;
}

// Shows a text through the game's own notification and records it.
int64 show_game_notification(int64 arg_1) {
    uint32 value_1;
    int64 value_2, value_3, duplicate_text_2, savedregs;

    savedregs = (int64)&savedregs;
    value_1 = 0;
    if ((uint8)is_on_script_thread()) {
        value_1 = 0;
        if (check_display_text((uint8 *)arg_1, 0xFFu, 0)) {
            value_2 = 0;
            while (*(uint32 *)((char *)&data_1ebb50 + value_2) != 1367437629) {
                value_2 += 16;
                if (value_2 == 64)
                    return 0;
            }
            if (*(uint64 *)((char *)&data_1ebb50 + value_2 + 8)) {
                value_3 = 0;
                while (*(uint32 *)((char *)&data_36ff90 + value_3)) {
                    value_3 += 16;
                    if (value_3 == 256)
                        return 0;
                }
                duplicate_text_2 = duplicate_text(arg_1);
                if (duplicate_text_2) {
                    value_1 = int_1ebb4c++;
                    *(uint32 *)((char *)&data_36ff90 + value_3) = value_1;
                    *(uint32 *)((char *)&data_36ff90 + value_3 + 4) = 1367437629;
                    *(uint64 *)((char *)&data_36ff90 + value_3 + 8) = duplicate_text_2;
                    return value_1;
                }
            }
            return 0;
        }
    }
    return value_1;
}

// Asks the game whether a recorded notification is active.
int64 is_game_notification_showing(int64 arg_1) {
    int64 value_1, value_2, value_3;
    uint64 buffer_1[6];

    LOW32(value_1) = 0;
    if ((uint8)is_on_script_thread()) {
        value_2 = 0;
        while (!(uint32)arg_1 || *(uint32 *)((char *)&data_36ff90 + value_2) != (uint32)arg_1) {
            value_2 += 16;
            if (value_2 == 256) {
                LOW32(value_1) = 0;
                return (uint32)value_1;
            }
        }
        value_3 = *(uint32 *)((char *)&data_36ff90 + value_2 + 4);
        buffer_1[0] = 0;
        buffer_1[1] = value_3;
        buffer_1[2] = 0;
        return *(uint8 *)call_game_native(0xE224B6D0A7FBE8EFLL, buffer_1, 2) != 0;
    }
    return (uint32)value_1;
}

// Tells whether an id is in the notification table.
int64 is_game_notification_recorded(int arg_1) {
    int64 value_1;

    value_1 = 0;
    while (!arg_1 || *(uint32 *)((char *)&data_36ff90 + value_1) != arg_1) {
        value_1 += 16;
        if (value_1 == 256)
            return 0;
    }
    return 1;
}

// Removes a recorded notification.
int64 remove_game_notification(int arg_1) {
    int64 value_1, result;

    value_1 = 0;
    while (!arg_1 || *(uint32 *)((char *)&data_36ff90 + value_1) != arg_1) {
        value_1 += 16;
        if (value_1 == 256)
            return result;
    }
    result = free();
    *(uint128 *)((char *)&data_36ff90 + value_1) = 0;
    return result;
}

// Asks the game for an existing entity's position.
int64 get_entity_position(uint64 *pointer_1, uint128 *pointer_2) {
    uint32 check_entity_exists_2;
    uint128 buffer_1[4];

    check_entity_exists_2 = check_entity_exists(*(uint128 *)pointer_1);
    if ((uint8)check_entity_exists_2) {
        buffer_1[0] = *(uint128 *)pointer_1;
        buffer_1[1] = 0;
        *pointer_2 = *(uint128 *)call_game_native(0x6C660BB25792A0F9LL, buffer_1, 3);
    }
    return check_entity_exists_2;
}

// Probably: checks buffer and size before a listing function.
int64 list_game_entries_checked(int64 arg_1, int64 arg_2) {
    if (arg_1 || !(uint32)arg_2)
        return export_set_phone_texts(arg_1, arg_2);
    else
        return 0xFFFFFFFFLL;
}

// Probably: passes a value and a boolean to another function.
int64 set_game_switch(int64 arg_1, int arg_2) {
    return (uint8)set_phone_app_flag(arg_1, arg_2 != 0);
}

// Probably: fills a buffer with up to a count of entries on a script thread.
int64 list_script_function_entries(int64 arg_1, int64 arg_2, uint32 arg_3) {
    char is_on_script_thread_2;

    is_on_script_thread_2 = is_on_script_thread();
    if ((arg_3 & 0x80000000) == 0 && is_on_script_thread_2 && (arg_1 || !arg_3))
        return list_running_scripts(arg_1, arg_2, arg_3);
    else
        return 0xFFFFFFFFLL;
}

// Probably: forwards two values to a script function helper.
int64 forward_script_function_query(int64 arg_1, int64 arg_2) {
    return get_script_variable_address(arg_1, arg_2);
}

// Calls a function inside a game script and logs a failure.
int64 call_game_script_function(uint32 arg_1, uint32 arg_2, int64 arg_3, uint32 arg_4, int64 arg_5, uint32 arg_6) {
    char is_on_script_thread_2;
    int64 result;
    char *call_script_function_2;
    char *call_script_function_3;

    is_on_script_thread_2 = is_on_script_thread();
    result = 0;
    if (arg_4 <= 0x40 && is_on_script_thread_2 && (arg_4 == 0 || arg_3 != 0) && arg_6 <= 0x10 && (arg_5 || !arg_6)) {
        call_script_function_2 = call_script_function(arg_1, arg_2, (uint64 *)arg_3, arg_4, (uint64 *)arg_5, arg_6);
        call_script_function_3 = call_script_function_2;
        if (call_script_function_2)
            write_log_line_cc1cc("scriptFunctionCall: 0x%X in %08X: %s", arg_2, arg_1, call_script_function_2);
        return call_script_function_3 == 0;
    }
    return result;
}

// Switches to a given script thread and invokes a native there.
int64 invoke_native_in_script(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4, int64 arg_5, uint32 arg_6) {
    char is_on_script_thread_2;
    uint32 value_1;

    is_on_script_thread_2 = is_on_script_thread();
    value_1 = 0;
    if (arg_4 <= 0x10 && is_on_script_thread_2 && (arg_4 == 0 || arg_3 != 0) && arg_6 <= 4 && (arg_5 || !arg_6) &&
        is_native_hash_known(arg_2)) {
        if (select_call_script_thread(arg_1)) {
            call_game_native(arg_2, arg_3, arg_4);
            select_call_script_thread(0);
            value_1 = 1;
            if (arg_6)
                memcpy_import();
        }
    }
    return value_1;
}

// Looks up a loader script function by name.
int64 find_script_api_function(int64 arg_1) {
    uint64 *builtin_export_list_cached;

    builtin_export_list_cached = (uint64 *)get_builtin_export_list_cached();
    return find_name_in_export_table(builtin_export_list_cached, arg_1);
}

// Stores the function used to call a script method.
void set_script_call_function(int128 *pointer_1) {
    natives_block_3efc00 = *pointer_1;
}

// Resolves a script object and calls one of its methods, returning a result vector.
char call_anim_scene_method_105a60(uint64 arg_1, int arg_2, int64 arg_3, int arg_4, Vec128 *pointer_1) {
    int value_1, value_10, value_13;
    uint64 value_2;
    int64 current_script_context, current_script_context_2, value_3, pointer_above_limit, value_5, i, value_8, value_9,
        current_script_context_3, value_11, value_12;
    char result;
    uint32 value_4, value_7;
    int32 value_6;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    uint8 value_14;
    Vec128 *pointer_2;
    Vec128 buffer_1[2];

    value_1 = arg_2;
    value_2 = arg_1;
    current_script_context = get_current_script_context();
    if (!current_script_context)
        return 0;
    current_script_context_2 = current_script_context;
    result = 0;
    if ((arg_1 - 0x10000) >> 16 > 0x7FFFFFFE || (arg_1 & 7) != 0)
        return result;
    current_script_context_3 = current_script_context_2;
    memcpy_import();
    value_3 = vector_1.m128i_i64[0];
    if (natives_long_3efc50 != vector_1.m128i_i64[0]) {
        value_13 = arg_2;
        vector_4 = AS(Vec128, 0);
        vector_3 = AS(Vec128, 0);
        vector_2 = AS(Vec128, 0);
        vector_1 = AS(Vec128, 0);
        if ((uint64)(value_3 - 0x10000) >= 0x7FFFFFFF0000LL)
            return 0;
        if ((value_3 & 7) != 0)
            return 0;
        value_12 = value_3;
        memcpy_import();
        value_11 = buffer_1[0].m128i_i64[0];
        if ((uint64)(buffer_1[0].m128i_i64[0] - 0x10000) >= 0x7FFFFFFF0000LL)
            return 0;
        if ((value_11 & 7) != 0)
            return 0;
        memcpy_import();
        value_9 = buffer_1[0].m128i_u16[0];
        if (!buffer_1[0].m128i_i16[0])
            return 0;
        value_10 = arg_4;
        pointer_2 = pointer_1;
        value_5 = 0;
        do {
            memcpy_import();
            if ((buffer_1[0].m128i_i64[0] & 0xFFFFFFFF00080000LL) == 0xFF00080000LL) {
                value_6 = buffer_1[0].m128i_i32[0] & 0x7FFFF;
                if (read_pointer_above_limit(buffer_1[0].m128i_i32[0] & 0x7FFFF)) {
                    value_7 = value_6 | 0xC0000000;
                    for (i = 0; i != 16; ++i) {
                        memcpy_import();
                        if (buffer_1[0].m128i_i32[0] == *(uint32 *)((char *)&natives_data_1bca90 + i * 4))
                            vector_1.m128i_i32[i] = value_7;
                    }
                }
            }
            ++value_5;
        } while (value_5 != value_9);
        pointer_1 = pointer_2;
        arg_4 = value_10;
        value_2 = arg_1;
        if (mm_movemask_epi8(
                mm_packs_epi16(mm_packs_epi32(mm_cmpeq_epi32((Vec128)0LL, vector_1), mm_cmpeq_epi32(mm_load_si128(&vector_2), (Vec128)0LL)),
                               mm_packs_epi32(mm_cmpeq_epi32(mm_load_si128(&vector_3), (Vec128)0LL),
                                              mm_cmpeq_epi32(mm_load_si128(&vector_4), (Vec128)0LL))))) {
            return 0;
        }
        value_8 = value_12;
        memcpy_import();
        natives_long_3efc50 = value_8;
        value_1 = value_13;
    }
    value_4 = natives_data_3efc10[value_1];
    vector_4 = AS(Vec128, 0);
    vector_3 = AS(Vec128, 0);
    vector_2 = AS(Vec128, 0);
    vector_1 = (Vec128)value_2;
    ((int64 (*)())memset)(buffer_1, 0, sizeof(buffer_1));
    pointer_above_limit = read_pointer_above_limit(value_4 & 0x7FFFF);
    result = 0;
    if (arg_4 > 7 || !pointer_above_limit)
        return result;
    memcpy_import();
    if (arg_4 + 1 != value_14)
        return 0;
    if (arg_4)
        memcpy_import();
    natives_block_3efc00(current_script_context_3, value_4, &vector_1, buffer_1, 0xFFFFFFFFLL);
    result = 1;
    if (pointer_1)
        *pointer_1 = mm_load_si128(buffer_1);
    return result;
}

// Returns a validated pointer only when it lies above a given value. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 read_pointer_above_limit(uint32 arg_1) {
    int64 result, value_2;
    uint64 value_1;

    memcpy_import();
    result = 0;
    if ((uint64)(value_2 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_2 & 7) == 0) {
        memcpy_import();
        if ((uint32)value_2 <= arg_1) {
            result = 0;
        } else {
            memcpy_import();
            result = value_2;
        }
    }
    value_1 = result - 0x10000;
    if ((result & 7) != 0)
        result = 0;
    if (value_1 >= 0x7FFFFFFF0000LL)
        return 0;
    return result;
}

// Returns the information record of one of the used game functions.
char *get_script_function_info(uint32 arg_1) {
    return (char *)&natives_data_1fa2c0 + 24 * arg_1;
}

// Returns the word for how certain a found function is.
char *get_confidence_text(int arg_1) {
    char *text_1;
    char *result;

    text_1 = text_158a67;
    if (arg_1 == 1)
        text_1 = aProbable;
    result = aReady;
    if (arg_1)
        return text_1;
    return result;
}

// Returns the text for a status code from 0 to 4.
char *get_native_status_text(uint8 arg_1) {
    if (arg_1 > 4u)
        return text_158a67;
    else
        return (char *)natives_data_1bcbdc + natives_data_1bcbdc[arg_1];
}

// Searches the table of used script functions for a hash and returns its name.
char find_script_function_by_hash(int64 arg_1, char **pointer_1, int64 arg_2) {
    int64 value_1, value_3;
    uint64 *pointer_2;
    char *text_1;
    int64 (*value_2)(char *);
    char *text_2;
    uint64 *pointer_3;
    char *text_3;

    pointer_2 = &natives_data_1fa358;
    value_1 = 0;
    while (*pointer_2 != arg_1) {
        if (pointer_2[3] == arg_1) {
            ++value_1;
            break;
        }
        if (pointer_2[6] == arg_1) {
            value_1 += 2;
            break;
        }
        if (pointer_2[9] == arg_1) {
            value_1 += 3;
            break;
        }
        if (pointer_2[12] == arg_1) {
            value_1 += 4;
            break;
        }
        value_1 += 5;
        pointer_2 += 15;
        if (value_1 == 30)
            return get_builtin_native_record(arg_1, pointer_1);
    }
    text_1 = (&natives_pointer_1fa350)[3 * value_1 + 2];
    value_2 = (int64 (*)(char *))get_native_hook_installer();
    *pointer_1 = text_1;
    if (value_2)
        text_2 = (char *)value_2(text_1);
    else
        text_2 = 0;
    pointer_1[1] = text_2;
    pointer_3 = &natives_data_1fa358;
    text_3 = 0;
    value_3 = 0;
    while (*pointer_3 != arg_1) {
        if (pointer_3[3] == arg_1) {
            ++value_3;
            break;
        }
        if (pointer_3[6] == arg_1) {
            value_3 += 2;
            break;
        }
        if (pointer_3[9] == arg_1) {
            value_3 += 3;
            break;
        }
        if (pointer_3[12] == arg_1) {
            value_3 += 4;
            break;
        }
        value_3 += 5;
        pointer_3 += 15;
        if (value_3 == 30)
            goto LABEL_29;
    }
    text_3 = (&natives_pointer_1fa350)[3 * value_3];
LABEL_29:
    pointer_1[2] = text_3;
    return 1;
}

// Stub that returns its current result.
int64 ignore_overlay_setup_step(void) {
    int64 result;

    set_native_table_lookup(find_script_function_by_hash);
    return result;
}

// Copies the sprite call arguments into place.
int64 fill_sprite_arguments(int64 arg_1, uint32 arg_2, float *pointer_1, uint32 arg_3, uint32 arg_4, uint32 arg_5, float amount_1,
                            float amount_2, float amount_3, float amount_4, float amount_5) {
    memcpy_import();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    return memcpy_import();
}

// Calls the sprite argument builder with a fixed default block.
int64 draw_sprite_default_color(int overlay_texture_address, int arg_1, int arg_2, int arg_3, int arg_4, char arg_5, double amount_1,
                                double amount_2, double amount_3, double amount_4) {
    int128 wide_1;

    wide_1 = block_16b1a0;
    return fill_sprite_arguments(*(int64 *)&overlay_texture_address, arg_1, (float *)&wide_1, arg_2, arg_3, arg_4, *(float *)&amount_1,
                                 *(float *)&amount_2, *(float *)&amount_3, *(float *)&amount_4, 0.0);
}

// Fills a structure with the default lookup and call functions.
uint64 *fill_default_native_interface(uint64 *pointer_1) {
    uint64 *result;

    result = pointer_1;
    *pointer_1 = resolve_native_by_hash;
    pointer_1[1] = invoke_native_with_arguments;
    pointer_1[2] = 16;
    pointer_1[3] = 0;
    return result;
}

// Looks up a hash in the function table and returns its handler.
bool resolve_native_by_hash(int64 arg_1, uint64 *pointer_1) {
    int64 value_1;
    int strcmp_2;

    value_1 = 1;
    while (1) {
        strcmp_2 = strcmp();
        if (!strcmp_2)
            break;
        value_1 += 3;
        if (value_1 == 91)
            return strcmp_2 == 0;
    }
    *pointer_1 = (&natives_pointer_1fa350)[value_1];
    return strcmp_2 == 0;
}

// Pushes arguments, calls the handler and checks the context stayed the same.
bool invoke_native_with_arguments(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3;
    int128 *run_prepared_native_handler_2;
    uint128 buffer_1[4];

    get_native_call_statistics(buffer_1);
    value_1 = *((uint64 *)&buffer_1[0] + 1);
    begin_native_call_context(arg_1);
    if (arg_3) {
        value_2 = 0;
        do
            add_native_call_argument(*(uint64 *)(arg_2 + 8 * value_2++));
        while (arg_3 != value_2);
    }
    run_prepared_native_handler_2 = run_prepared_native_handler();
    get_native_call_statistics(buffer_1);
    value_3 = *((uint64 *)&buffer_1[0] + 1);
    if (*((uint64 *)&buffer_1[0] + 1) == value_1 && arg_4 && run_prepared_native_handler_2)
        memcpy_import();
    return value_3 == value_1;
}

// Stores the lookup and call functions or the defaults.
int64 set_native_interface(int64 arg_1) {
    int64 value_1, value_2;
    bool (*current_resolve_native_by_hash)(int64, uint64 *);
    bool (*current_invoke_native_with_arguments)(int64, int64, int64, int64);

    if (arg_1) {
        current_resolve_native_by_hash = *(bool (**)(int64, uint64 *))arg_1;
        current_invoke_native_with_arguments = *(bool (**)(int64, int64, int64, int64))(arg_1 + 8);
        value_1 = AT(uint64, arg_1, 16);
        value_2 = AT(uint64, arg_1, 24);
    } else {
        current_resolve_native_by_hash = resolve_native_by_hash;
        current_invoke_native_with_arguments = invoke_native_with_arguments;
        value_1 = 16;
        value_2 = 0;
    }
    natives_long_484730 = (int64)current_resolve_native_by_hash;
    natives_long_484738 = (int64)current_invoke_native_with_arguments;
    natives_long_484740 = value_1;
    natives_long_484748 = value_2;
    natives_byte_484750 = 1;
    return memset();
}

// Resolves the script functions needed for drawing and reports how many work.
int64 resolve_drawing_natives(void) {
    uint8 value_1, value_5, value_9, value_13, value_17, value_21;
    int64 value_2, value_4, value_6, value_8, value_10, value_12, value_14, value_16, value_18, value_20, value_22, value_23;
    bool (*current_resolve_native_by_hash)(int64, uint64 *);
    int64 (*value_3)(char *, uint64 *, int64);
    int64 (*value_7)(char *, uint64 *, int64);
    int64 (*value_11)(char *, uint64 *, int64);
    int64 (*value_15)(char *, uint64 *, int64);
    int64 (*value_19)(char *, uint64 *, int64);
    uint64 buffer_1[7];

    if (natives_byte_484750 == 1) {
        current_resolve_native_by_hash = (bool (*)(int64, uint64 *))natives_long_484730;
    } else {
        current_resolve_native_by_hash = resolve_native_by_hash;
        natives_long_484730 = (int64)resolve_native_by_hash;
        natives_long_484738 = (int64)invoke_native_with_arguments;
        natives_long_484740 = 16;
        natives_long_484748 = 0;
        natives_byte_484750 = 1;
    }
    buffer_1[0] = 0;
    if (current_resolve_native_by_hash) {
        value_1 = ((int64 (*)(char *, uint64 *, int64))current_resolve_native_by_hash)(aGetAspectRatio, buffer_1, natives_long_484748);
        if (value_1)
            value_2 = buffer_1[0];
        else
            value_2 = 0;
        value_3 = (int64 (*)(char *, uint64 *, int64))natives_long_484730;
        value_4 = value_1;
    } else {
        value_3 = 0;
        value_1 = 0;
        value_4 = 0;
        value_2 = 0;
    }
    natives_byte_484760[0] = value_1;
    natives_long_484768 = value_2;
    buffer_1[0] = 0;
    if (value_3) {
        value_5 = value_3(aGetActualScree, buffer_1, natives_long_484748);
        if (value_5)
            value_6 = buffer_1[0];
        else
            value_6 = 0;
        value_7 = (int64 (*)(char *, uint64 *, int64))natives_long_484730;
        value_8 = value_5;
    } else {
        value_7 = 0;
        value_5 = 0;
        value_8 = 0;
        value_6 = 0;
    }
    natives_byte_484788 = value_5;
    natives_long_484790 = value_6;
    buffer_1[0] = 0;
    if (value_7) {
        value_9 = value_7(aIsControlPress, buffer_1, natives_long_484748);
        if (value_9)
            value_10 = buffer_1[0];
        else
            value_10 = 0;
        value_11 = (int64 (*)(char *, uint64 *, int64))natives_long_484730;
        value_12 = value_9;
    } else {
        value_11 = 0;
        value_9 = 0;
        value_12 = 0;
        value_10 = 0;
    }
    natives_byte_4847b0 = value_9;
    natives_long_4847b8 = value_10;
    buffer_1[0] = 0;
    if (value_11) {
        value_13 = value_11(aDisableControl, buffer_1, natives_long_484748);
        if (value_13)
            value_14 = buffer_1[0];
        else
            value_14 = 0;
        value_15 = (int64 (*)(char *, uint64 *, int64))natives_long_484730;
        value_16 = value_13;
    } else {
        value_15 = 0;
        value_13 = 0;
        value_16 = 0;
        value_14 = 0;
    }
    natives_byte_4847d8 = value_13;
    natives_long_4847e0 = value_14;
    buffer_1[0] = 0;
    if (value_15) {
        value_17 = value_15(aVpUiSpriteDict, buffer_1, natives_long_484748);
        if (value_17)
            value_18 = buffer_1[0];
        else
            value_18 = 0;
        value_19 = (int64 (*)(char *, uint64 *, int64))natives_long_484730;
        value_20 = value_17;
    } else {
        value_19 = 0;
        value_17 = 0;
        value_20 = 0;
        value_18 = 0;
    }
    natives_byte_484800 = value_17;
    natives_long_484808 = value_18;
    buffer_1[0] = 0;
    if (value_19) {
        value_21 = value_19(aSetTextRenderI, buffer_1, natives_long_484748);
        if (value_21)
            value_22 = buffer_1[0];
        else
            value_22 = 0;
        value_23 = value_21;
    } else {
        value_21 = 0;
        value_23 = 0;
        value_22 = 0;
    }
    natives_byte_484828 = value_21;
    natives_long_484830 = value_22;
    return value_23 + value_20 + value_8 + value_4 + value_16 + value_12;
}

// Sets the enable byte of one drawing function group.
int64 set_native_group_enabled(uint32 arg_1, char arg_2) {
    int64 result;

    result = 5LL * arg_1;
    natives_byte_484760[40 * arg_1 + 1] = arg_2;
    return result;
}

// Returns the state byte of a function group.
int64 get_native_group_state(int arg_1) {
    return (uint8)natives_byte_484760[40 * arg_1];
}

// Tells whether a function group is unresolved.
bool is_native_group_missing(int arg_1) {
    return natives_byte_484760[40 * arg_1] == 0;
}

// Checks that a function group is resolved, allowed and has enough argument space.
bool is_drawing_native_usable(uint32 arg_1) {
    uint64 value_1, value_2;

    if (!natives_byte_484760[40 * arg_1] || ((uint8)arg_1 == 4 || (uint8)arg_1 == 1) && !natives_byte_484760[40 * arg_1 + 1])
        return 0;
    value_1 = natives_data_1fa2c0[24 * arg_1 + 16];
    if (natives_byte_484750 == 1) {
        value_2 = natives_long_484740;
    } else {
        natives_long_484730 = (int64)resolve_native_by_hash;
        natives_long_484738 = (int64)invoke_native_with_arguments;
        natives_long_484740 = 16;
        natives_long_484748 = 0;
        natives_byte_484750 = 1;
        value_2 = 16;
    }
    return value_2 >= value_1;
}

// Calls a resolved drawing function and counts refusals and failures. Careful: this C does not know where the
// original gets r9 from; the ELF uses the exact code.
char call_drawing_native(int arg_1, int64 arg_2, uint64 arg_3, int128 *pointer_1) {
    char result, value_2;
    int64 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8;
    int128 *pointer_2;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!natives_byte_484750) {
        natives_long_484730 = (int64)resolve_native_by_hash;
        natives_long_484738 =
            (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64, uint64, uint64, uint64, uint64, uint64, uint64, uint64, uint64,
                       uint64, uint64, uint64, uint64, uint64, uint64, uint64, uint64))invoke_native_with_arguments;
        natives_long_484740 = 16;
        natives_long_484748 = 0;
        natives_byte_484750 = 1;
    }
    if (natives_byte_484760[40 * arg_1]) {
        if (((uint8)arg_1 == 4 || (uint8)arg_1 == 1) && !natives_byte_484760[40 * arg_1 + 1] || !natives_long_484738) {
            ++*(uint64 *)&natives_byte_484760[40 * arg_1 + 24];
            return 2;
        } else if (natives_long_484740 >= arg_3) {
            wide_8 = 0;
            wide_7 = 0;
            wide_6 = 0;
            wide_5 = 0;
            wide_4 = 0;
            wide_3 = 0;
            wide_2 = 0;
            wide_1 = 0;
            pointer_2 = &wide_1;
            if (pointer_1)
                pointer_2 = pointer_1;
            memset();
            value_2 = ((long (*)())natives_long_484738)(
                *(uint64 *)&natives_byte_484760[40 * arg_1 + 8], arg_2, arg_3, pointer_2, natives_long_484748, value_1, wide_1,
                *((uint64 *)&wide_1 + 1), wide_2, *((uint64 *)&wide_2 + 1), wide_3, *((uint64 *)&wide_3 + 1), wide_4,
                *((uint64 *)&wide_4 + 1), wide_5, *((uint64 *)&wide_5 + 1), wide_6, *((uint64 *)&wide_6 + 1), wide_7,
                *((uint64 *)&wide_7 + 1), wide_8, *((uint64 *)&wide_8 + 1));
            text_1 = &natives_byte_484760[40 * arg_1 + 32];
            if (value_2)
                text_1 = &natives_byte_484760[40 * arg_1 + 16];
            result = 4 * (value_2 ^ 1);
            ++*(uint64 *)text_1;
        } else {
            ++*(uint64 *)&natives_byte_484760[40 * arg_1 + 24];
            return 3;
        }
    } else {
        ++*(uint64 *)&natives_byte_484760[40 * arg_1 + 24];
        return 1;
    }
    return result;
}

// Copies one function group's record.
int64 get_native_group_record(int64 arg_1, int arg_2) {
    int64 result;

    result = arg_1;
    AT(uint64, arg_1, 16) = *(uint64 *)&natives_byte_484760[40 * arg_2 + 32];
    *(uint128 *)arg_1 = *(uint128 *)&natives_byte_484760[40 * arg_2 + 16];
    return result;
}

// Clears the interface set flag and the records.
int64 reset_native_interface(void) {
    natives_byte_484750 = 0;
    return memset();
}

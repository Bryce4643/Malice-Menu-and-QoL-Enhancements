// ============================================================================
//  Game Objects
//  Peds, vehicles and objects of the game, for the mods.
//
//  In this file:
//    Game Objects                                 178
// ============================================================================

#include "functions.h"

// ============================================================================
//  Game Objects
// ============================================================================

// Stores the 32-byte description of the object pool.
void set_entity_pool_layout(int128 *pointer_1) {
    int128 wide_1;

    wide_1 = *pointer_1;
    game_objects_block_2056e8 = pointer_1[1];
    game_objects_block_2056d8 = wide_1;
}

// Checks that the stored pool description has all fields in range.
bool is_entity_pool_layout_valid(void) {
    return (uint64)game_objects_block_2056d8 != 0 && (uint64)game_objects_block_2056e8 != 0 && DWORD2(game_objects_block_2056e8) != 0 &&
           DWORD2(game_objects_block_2056e8) < 0x100;
}

// Reads the object pool through a safe read callback and walks its entries.
int64 walk_entity_pool_entries(uint8 (*pointer_1)(int64, int64)) {
    int64 result, value_2, value_6, value_7, value_8, value_9, value_15;
    int value_3, value_4, value_5, value_12, value_13, value_14;
    char value_10;
    bool value_11;
    uint8 (*value_1)(int64, int64);

    value_1 = pointer_1;
    result = 0;
    if ((uint64)game_objects_block_2056d8 && (uint64)game_objects_block_2056e8 && DWORD2(game_objects_block_2056e8) &&
        DWORD2(game_objects_block_2056e8) <= 0xFF) {
        if (!pointer_1(game_objects_block_2056d8, 16))
            return 0;
        memcpy_import();
        memcpy_import();
        result = 0;
        if (!(uint32)value_15)
            return result;
        if ((uint32)value_15 > (uint32)0x10000LL)
            return result;
        if ((16843009 * (((((uint32)value_15 - (((uint32)value_15 >> 1) & 0x55555555)) & 0x33333333) +
                          ((((uint32)value_15 - (((uint32)value_15 >> 1) & 0x55555555)) >> 2) & 0x33333333) +
                          (((((uint32)value_15 - (((uint32)value_15 >> 1) & 0x55555555)) & 0x33333333) +
                            ((((uint32)value_15 - (((uint32)value_15 >> 1) & 0x55555555)) >> 2) & 0x33333333)) >>
                           4)) &
                         0xF0F0F0F)) >>
            24 > 1)
            return result;
        value_2 = value_15;
        result = 0;
        if ((uint64)(value_15 - 0x10000) >> 16 > 0x7FFFFFFE || (value_15 & 7) != 0)
            return result;
        value_3 = value_15 - 1;
        value_13 = BYTE8(game_objects_block_2056d8) & 0x7F;
        value_4 = 63;
        if ((uint32)(value_15 - 1) < 0x3F)
            value_4 = value_15 - 1;
        value_14 = value_4;
        value_5 = 0;
        while (2) {
            value_12 = value_5;
            value_6 = 272LL * (value_3 & (uint32)(value_5 + (DWORD2(game_objects_block_2056d8) >> 7)));
            value_7 = value_6 + value_2;
            if (!value_1(value_6 + value_2, 272))
                return 0;
            value_8 = value_15 + 16 + value_6;
            value_9 = 0;
            value_10 = 0;
            do {
                memcpy_import();
                value_11 = (uint8)value_15 == 128;
                if (value_13 == (uint8)value_15) {
                    memcpy_import();
                    value_11 = (uint8)value_15 == 128;
                    if ((uint32)value_15 == DWORD2(game_objects_block_2056d8)) {
                        memcpy_import();
                        result = 0;
                        if ((uint64)(value_15 - 0x10000) < 0x7FFFFFFF0000LL && (value_15 & 7) == 0) {
                            if (!pointer_1(value_15, 256))
                                return 0;
                            memcpy_import();
                            result = 0;
                            if (value_15 == (uint64)game_objects_block_2056e8)
                                return value_15;
                        }
                        return result;
                    }
                }
                value_10 |= value_11;
                ++value_7;
                value_9 -= 16;
                value_8 += 16;
            } while (value_9 != -256);
            if ((value_10 & 1) != 0)
                return 0;
            value_5 = value_12 + 1;
            result = 0;
            value_1 = pointer_1;
            value_3 = value_15 - 1;
            value_2 = value_15;
            if (value_12 != value_14)
                continue;
            break;
        }
    }
    return result;
}

// Atomically changes the state field of a pool entry and marks its flag byte.
int64 update_pool_entry_state(int64 arg_1, uint32 arg_2, int32 arg_3, int32 arg_4) {
    uint32 value_1;

    if (arg_2 != 168 && arg_2 != 164 || (uint32)(arg_4 + 1) > 3 || arg_4 == 1)
        return 0;
    value_1 = arg_2;
    if (arg_3 == atomic_compare_exchange((volatile int32 *)(arg_2 + arg_1), arg_4, arg_3)) {
        if (arg_2 == 168 && arg_4 == -1) {
            value_1 = 0;
            atomic_compare_exchange((volatile int32 *)(arg_1 + 156), 0, 2);
        } else {
            LOW8(value_1) = 1;
            if (arg_2 != 164 || arg_4 == -1)
                return value_1;
        }
        *(uint8 *)(DWORD2(game_objects_block_2056e8) + arg_1) = value_1;
        LOW8(value_1) = 1;
    } else {
        return 0;
    }
    return value_1;
}

// Stores the 88-byte table of game functions used to access objects.
int64 set_game_object_accessors(int64 arg_1) {
    int64 result;
    int128 wide_1, wide_2, wide_3;

    result = AT(uint64, arg_1, 80);
    game_objects_long_205750 = result;
    game_objects_block_205740 = AT(uint128, arg_1, 64);
    wide_1 = *(uint128 *)arg_1;
    wide_2 = AT(uint128, arg_1, 16);
    wide_3 = AT(uint128, arg_1, 32);
    game_objects_block_205730 = AT(uint128, arg_1, 48);
    game_objects_block_205720 = wide_3;
    game_objects_block_205710 = wide_2;
    game_objects_block_205700 = wide_1;
    return result;
}

// Turns a script handle of a wanted type into a checked game object pointer.
int64 get_object_from_handle(int arg_1, int arg_2) {
    int64 result, value_1;

    result = 0;
    if (((uint32)0x3E0000LL & arg_1) == (uint32)0x3FFFFLL + 1) {
        if ((uint64)game_objects_block_205700) {
            memcpy_import();
            memcpy_import();
            result = 0;
            if ((uint64)(value_1 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_1 & 3) == 0) {
                result = 0;
                if ((uint64)(value_1 - 0x10000) < 0x7FFFFFFF0000LL && (value_1 & 3) == 0) {
                    memcpy_import();
                    memcpy_import();
                    if ((uint16)value_1 == 0xFFFF) {
                        return 0;
                    } else {
                        memcpy_import();
                        memcpy_import();
                        return value_1 + value_1 * (uint16)value_1;
                    }
                }
            }
        }
    }
    return result;
}

// Looks up a component by a fixed hash on an object and returns it with a value.
int64 get_script_object_model(int64 arg_1, uint32 *pointer_1) {
    int64 result, value_1;
    int value_2;

    result = resolve_object_of_type((uint128 *)arg_1, 0xF820AAA9);
    if (result) {
        value_1 = result;
        memcpy_import();
        result = value_1;
    } else {
        value_2 = 0;
    }
    *pointer_1 = value_2;
    return result;
}

// Resolves a handle of type 23 and returns a checked pointer from the object.
int64 read_object_component_pointer(int64 arg_1, char arg_2) {
    int64 value_1, value_3, value_4, value_5, savedregs;
    uint64 value_2;

    savedregs = (int64)&savedregs;
    value_3 = game_objects_block_205720;
    if (!get_object_from_handle(arg_1, 23))
        return 0;
    memcpy_import();
    value_1 = value_5;
    value_4 = 0;
    if ((uint64)(value_5 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_5 & 3) == 0) {
        memcpy_import();
        if ((uint32)(value_5 - 65) >= 0xFFFFFFC0) {
            value_2 = 1;
            value_4 = 0;
            while (1) {
                memcpy_import();
                if ((uint64)(value_5 - 0x10000) < 0x7FFFFFFF0000LL && (value_5 & 3) == 0) {
                    memcpy_import();
                    if (value_5 == value_3)
                        break;
                }
                if ((uint32)value_5 <= 0x40) {
                    value_1 += 8;
                    if (value_2++ < (uint32)value_5)
                        continue;
                }
                return value_4;
            }
            if (!arg_2)
                return value_5;
            memcpy_import();
            if ((uint64)(value_5 - 0x10000) >= 0x7FFFFFFF0000LL)
                return value_5;
            if ((value_5 & 3) != 0)
                return value_5;
            memcpy_import();
            if ((uint64)(value_5 - 0x10000) >= 0x7FFFFFFF0000LL)
                return value_5;
            if ((value_5 & 3) != 0)
                return value_5;
            memcpy_import();
            if (!(uint32)value_5)
                return value_5;
            memcpy_import();
        }
        return 0;
    }
    return value_4;
}

// Resolves a handle of type 16 and returns the field at offset 24 after checking it. Careful: this C does not
// know where the original gets rax from; the ELF uses the exact code.
int64 get_weapon_owner_part(int64 arg_1) {
    int64 object, value_1, result, value_2;

    object = get_object_from_handle(arg_1, 16);
    if (!object)
        return 0;
    value_1 = object + 24;
    memcpy_import();
    result = 0;
    if ((uint64)(value_2 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_2 & 3) == 0) {
        memcpy_import();
        result = 0;
        if (value_2 == *((uint64 *)&game_objects_block_205720 + 1))
            return value_1;
    }
    return result;
}

// Calls the game's handle-to-address function for a valid handle type.
int64 get_entity_address_by_handle(int arg_1) {
    if (((uint32)0x3E0000LL & arg_1) == (uint32)0x3FFFFLL + 1 && game_objects_block_205730)
        return game_objects_block_205730();
    else
        return 0;
}

// Walks linked objects of a handle and writes the matching pointers into an array.
int64 collect_child_objects(int64 arg_1, int64 arg_2) {
    int value_1;
    uint32 value_2;
    int64 i, value_4, value_6, value_8, value_9, value_10, object, value_12;
    uint8 value_3;
    bool value_5, value_7, value_11;

    value_1 = 0;
    object = resolve_object_of_type((uint128 *)arg_1, 0xF820AAA9);
    if (object) {
        memcpy_import();
        value_2 = 0;
        if (get_object_from_handle(value_12, 50)) {
            memcpy_import();
            if ((uint64)(value_12 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_12 & 3) == 0) {
                memcpy_import();
                value_2 = value_12;
            }
        }
    } else {
        value_2 = 0;
    }
    for (i = 0; i != 8; ++i) {
        if (value_2) {
            memcpy_import();
            value_3 = value_12;
        } else {
            value_3 = -1;
        }
        if (value_2 <= value_3) {
            value_4 = 0;
            if (value_1 <= 0) {
            LABEL_14:
                value_5 = 0;
                goto LABEL_23;
            }
        } else {
            memcpy_import();
            value_4 = value_12;
            if (value_1 <= 0)
                goto LABEL_14;
        }
        if ((uint32)value_1 >= 4) {
            value_6 = 0;
            value_7 = 0;
            do {
                value_11 = value_7;
                value_7 = 1;
                if (!value_11 && *(uint64 *)(arg_2 + 8 * value_6) != value_4 && *(uint64 *)(arg_2 + 8 * value_6 + 8) != value_4 &&
                    *(uint64 *)(arg_2 + 8 * value_6 + 16) != value_4)
                    value_7 = *(uint64 *)(arg_2 + 8 * value_6 + 24) == value_4;
                value_6 += 4;
            } while ((value_1 & 0x7FFFFFFC) != value_6);
        } else {
            value_6 = 0;
            value_7 = 0;
        }
        value_5 = value_7;
        if ((value_1 & 3) != 0) {
            value_8 = arg_2 + 8 * value_6;
            value_9 = 0;
            do {
                value_5 = 1;
                if (!value_7)
                    value_5 = *(uint64 *)(value_8 + 8 * value_9) == value_4;
                ++value_9;
                value_7 = value_5;
            } while ((value_1 & 3) != value_9);
        }
    LABEL_23:
        if ((uint64)(value_4 - 0x800000000000LL) >= 0xFFFF800000010000LL && (value_4 & 3) == 0 && !value_5) {
            memcpy_import();
            if (value_12 == object) {
                value_10 = value_1++;
                *(uint64 *)(arg_2 + 8 * value_10) = value_4;
            }
        }
    }
    return (uint32)value_1;
}

// Returns a pointer only when the object's field equals its own offset 464. Careful: this C does not know where
// the original gets rax from; the ELF uses the exact code.
int64 check_object_self_pointer(int64 arg_1) {
    int64 result, value_1;

    if (!arg_1)
        return 0;
    memcpy_import();
    if ((uint64)(value_1 - 0x10000) >> 16 > 0x7FFFFFFE || (value_1 & 3) != 0)
        return 0;
    memcpy_import();
    result = 0;
    if (value_1 == value_1 + 464)
        result = value_1;
    if (!value_1)
        return 0;
    return result;
}

// Probably: validates an object pointer chain and applies a float value to it.
int64 set_object_float_value(int64 arg_1, float amount_1) {
    int64 result, value_1;

    if (!arg_1)
        return 0;
    memcpy_import();
    result = 0;
    if ((uint64)(value_1 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_1 & 3) == 0) {
        memcpy_import();
        result = 0;
        if (value_1)
            return 0;
    }
    return result;
}

// Calls a virtual method and applies a stored override value for that object.
int64 call_object_virtual_with_override(int64 arg_1) {
    int64 value_1, i, value_2;
    int64 (*value_3)(int64, int64);

    value_1 = *((uint64 *)&game_objects_block_205710 + 1) + 136LL;
    memcpy_import();
    value_2 = value_3(arg_1, value_1);
    for (i = 0; i != 512; i += 16) {
        if (*(uint64 *)((char *)&game_objects_data_205760 + i) == arg_1) {
            memcpy_import();
            if (value_3 == (int64 (*)(int64, int64))(arg_1 + 464)) {
                LOW32(value_3) = *(uint32 *)((char *)&game_objects_data_205760 + i + 8);
                memcpy_import();
                memcpy_import();
            }
        }
    }
    return value_2;
}

// Removes an object from the override table and can restore its original pointer. Careful: this C does not know
// where the original gets rax from; the ELF uses the exact code.
int64 clear_object_override_slot(uint64 *pointer_1, char arg_1) {
    int64 result;
    void *pointer_2;

    if (pointer_1) {
        if (arg_1) {
            memcpy_import();
            if (pointer_2 == &game_objects_data_2059a0)
                *pointer_1 = *((uint64 *)&game_objects_block_205710 + 1);
        }
    }
    for (result = 0; result != 512; result += 32) {
        if (pointer_1 && *(uint64 **)((char *)&game_objects_data_205760 + result) == pointer_1)
            *(uint64 *)((char *)&game_objects_data_205760 + result) = 0;
        if (pointer_1) {
            if (*(uint64 **)((char *)&game_objects_data_205760 + result + 16) == pointer_1)
                *(uint64 *)((char *)&game_objects_data_205760 + result + 16) = 0;
        }
    }
    return result;
}

// Resolves a type 12 handle and calls a game function with a float and two numbers.
char apply_object_value_by_handle(int64 arg_1, uint32 arg_2, uint32 arg_3, float amount_1) {
    int64 object, object_2;
    float amount_2;
    uint64 buffer_1[2];

    amount_2 = amount_1;
    if (!*((uint64 *)&game_objects_block_205730 + 1))
        return 0;
    object = get_object_from_handle(arg_1, 12);
    if (!object)
        return 0;
    object_2 = object;
    buffer_1[0] = 0;
    memcpy_import();
    memcpy_import();
    (*((void (**)(uint64, uint64 *))&game_objects_block_205740 + 1))(game_objects_block_205740, buffer_1);
    (*((void (**)(int64, uint64, uint64, int64, double))&game_objects_block_205730 + 1))(object_2, (uint64)arg_2 << 32, arg_3, 1,
                                                                                         *(double *)&buffer_1[1]);
    game_objects_long_205750(game_objects_block_205740);
    return 1;
}

// Probably: gets an entity address and fills a record with its sub items.
int64 list_entity_bones_info(uint32 arg_1, int64 *pointer_1) {
    uint32 value_1;
    int64 value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9;

    if (((uint32)0x3E0000LL & arg_1) != (uint32)0x3FFFFLL + 1 || !game_objects_block_205730) {
        *pointer_1 = 0;
        AT(uint128, pointer_1, 1) = 0;
        pointer_1[3] = 0;
        return 0;
    }
    value_1 = arg_1;
    value_2 = game_objects_block_205730();
    *pointer_1 = value_2;
    AT(uint128, pointer_1, 1) = 0;
    pointer_1[3] = 0;
    if (!value_2)
        return 0;
    LOW8(value_1) = 1;
    if (get_object_from_handle(arg_1, 22)) {
        memcpy_import();
        if ((uint64)(value_9 - 0x10000) >> 16 <= 0x7FFFFFFE) {
            memcpy_import();
            if ((uint64)(value_9 - 0x10000) < 0x7FFFFFFF0000LL && (value_9 & 3) == 0) {
                memcpy_import();
                if ((uint64)(value_9 - 0x10000) < 0x7FFFFFFF0000LL && (value_9 & 3) == 0) {
                    memcpy_import();
                    value_3 = (uint32)value_9;
                    if ((uint32)value_9) {
                        if ((uint32)value_9 >= 0x40)
                            value_3 = 64;
                        value_4 = 0;
                        value_8 = value_3;
                        do {
                            value_7 = value_4;
                            memcpy_import();
                            if ((uint64)(value_9 - 0x10000) < 0x7FFFFFFF0000LL && (value_9 & 3) == 0) {
                                memcpy_import();
                                if ((value_9 & 2) != 0) {
                                    memcpy_import();
                                    value_5 = (uint32)value_9;
                                    if ((uint32)value_9 >= 0x40)
                                        value_5 = 64;
                                    value_6 = value_9 + 24;
                                    do {
                                        memcpy_import();
                                        if ((uint64)(value_9 - 0x10000) < 0x7FFFFFFF0000LL && (value_9 & 3) == 0) {
                                            memcpy_import();
                                            value_1 = value_9;
                                            memcpy_import();
                                            if (!pointer_1[1] && (uint64)(value_9 - 0x10000) < 0x7FFFFFFF0000LL && (value_9 & 3) == 0) {
                                                value_1 = value_9 - 20;
                                                memcpy_import();
                                            }
                                        }
                                        value_6 += 8;
                                        --value_5;
                                    } while (value_5);
                                }
                            }
                            value_4 = value_7 + 1;
                        } while (value_7 + 1 != value_8);
                        LOW8(value_1) = 1;
                    }
                }
            }
        }
    }
    return value_1;
}

// Probably: frees or finishes a record after a stack check.
int64 release_entity_info_record(uint64 *pointer_1, int64 arg_1) {
    return memcpy_import();
}

// Probably: copies values from an entity's sub items into the given record.
uint64 copy_entity_info_values(uint64 *pointer_1, int64 arg_1, int64 arg_2) {
    uint64 result;
    int64 value_1, value_2, value_3, value_4, value_5, value_6;

    memcpy_import();
    memcpy_import();
    LOW8(value_6) = value_6 | 1;
    result = memcpy_import();
    if (pointer_1[1]) {
        memcpy_import();
        memcpy_import();
        memcpy_import();
        result = (uint64)(value_6 - 0x10000) >> 16;
        if (result <= 0x7FFFFFFE) {
            result = value_6 & 3;
            if ((value_6 & 3) == 0) {
                result = memcpy_import();
                if ((uint32)value_6) {
                    value_1 = (uint32)value_6;
                    if ((uint32)value_6 >= 0x40)
                        value_1 = 64;
                    value_5 = value_1;
                    value_2 = 0;
                    do {
                        memcpy_import();
                        result = value_6 - 0x10000;
                        if ((uint64)(value_6 - 0x10000) < 0x7FFFFFFF0000LL) {
                            result = value_6 & 3;
                            if ((value_6 & 3) == 0) {
                                result = memcpy_import();
                                if ((value_6 & 2) != 0) {
                                    result = memcpy_import();
                                    value_3 = (uint32)value_6;
                                    if ((uint32)value_6) {
                                        if ((uint32)value_6 >= 0x40)
                                            value_3 = 64;
                                        value_4 = value_6 + 24;
                                        do {
                                            memcpy_import();
                                            result = value_6 - 0x800000000000LL;
                                            if ((uint64)(value_6 - 0x800000000000LL) >= 0xFFFF800000010000LL) {
                                                result = value_6 & 3;
                                                if ((value_6 & 3) == 0) {
                                                    result = (uint64)pointer_1;
                                                    if (pointer_1[1] != value_6) {
                                                        memcpy_import();
                                                        result = memcpy_import();
                                                    }
                                                }
                                            }
                                            value_4 += 8;
                                            --value_3;
                                        } while (value_3);
                                    }
                                }
                            }
                        }
                        ++value_2;
                    } while (value_2 != value_5);
                }
            }
        }
    }
    return result;
}

// Stores the 80-byte table of game global addresses.
void set_game_global_pointers(int128 *pointer_1) {
    int128 wide_1, wide_2, wide_3;

    game_objects_block_20fba0 = pointer_1[4];
    wide_1 = *pointer_1;
    wide_2 = pointer_1[1];
    wide_3 = pointer_1[2];
    game_objects_block_20fb90 = pointer_1[3];
    game_objects_block_20fb80 = wide_3;
    game_objects_block_20fb70 = wide_2;
    game_objects_block_20fb60 = wide_1;
}

// Returns the address of the stored game global table.
int128 *get_game_global_pointers(void) {
    return &game_objects_block_20fb60;
}

// Reads a checked chain of game pointers and returns a count.
int64 get_player_count_value(void) {
    uint32 value_1;
    uint16 value_2;
    int64 value_3;

    value_1 = 0;
    if ((uint64)game_objects_block_20fb60) {
        memcpy_import();
        if ((uint64)(value_3 - 0x800000000000LL) >= 0xFFFF800000010000LL && (value_3 & 3) == 0) {
            memcpy_import();
            if ((uint64)(value_3 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_3 & 3) == 0) {
                memcpy_import();
                value_2 = value_3;
                if ((uint16)value_3 < 0x3E8u)
                    return 0;
                return value_2;
            }
        }
    }
    return value_1;
}

// Returns an entry for an index below the count, packed into 64 bits. Careful: this C does not know where the
// original gets eax from; the ELF uses the exact code.
uint64 get_indexed_game_entry(uint32 arg_1) {
    uint32 value_1;

    if ((uint32)get_player_count_value() <= arg_1)
        return 0;
    if ((uint64)game_objects_block_20fb60)
        memcpy_import();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    return value_1 | ((uint64)value_1 << 32);
}

// Calls a game lookup and returns true when it yields a valid pointer.
bool is_game_object_known(int64 arg_1) {
    bool result;
    int64 value_1;

    result = 0;
    if (arg_1) {
        if (*((uint64 *)&game_objects_block_20fb60 + 1)) {
            value_1 = (*((int64(**)(void)) & game_objects_block_20fb60 + 1))();
            return (uint64)(value_1 - 0x10000) >> 16 < 0x7FFFFFFF && (value_1 & 3) == 0;
        }
    }
    return result;
}

// Probably: looks up an object and passes a record with constants to a game create function.
int64 create_blip_for_object(int64 arg_1) {
    int64 result, value_1, value_4, value_5;
    bool value_2;
    int value_3;
    int128 wide_1, wide_2;

    result = 0;
    if (*((uint64 *)&game_objects_block_20fb70 + 1) && arg_1 && *((uint64 *)&game_objects_block_20fb60 + 1)) {
        value_1 = (*((int64(**)(void)) & game_objects_block_20fb60 + 1))();
        if ((uint64)(value_1 - 0x10000) >> 16 > 0x7FFFFFFE) {
            return 0;
        } else {
            value_2 = (value_1 & 3) == 0;
            result = 0;
            if (value_2) {
                value_3 = ((long (*)())game_objects_block_20fb80)(arg_1);
                result = 0x80000000LL;
                if (value_3 == -1) {
                    value_4 = 0;
                    wide_1 = game_objects_block_16c030;
                    wide_2 = 0;
                    value_5 = arg_1;
                    return (*((uint32(**)(int64 *)) & game_objects_block_20fb70 + 1))(&value_4) + 1;
                }
            }
        }
    }
    return result;
}

// Calls the game's remove function for a non-zero handle.
int64 remove_created_game_item(int arg_1) {
    int64 result;

    if ((arg_1 & 0x7FFFFFFF) != 0)
        return (*((int64(**)(uint64)) & game_objects_block_20fb80 + 1))((uint32)(arg_1 - 1));
    return result;
}

// Validates pointers and returns the object behind a created item.
int64 get_created_item_object(int64 arg_1) {
    int64 value_1, value_3, value_4, value_5;
    uint64 value_2;

    if ((uint64)game_objects_block_20fb70) {
        memcpy_import();
        value_1 = value_5;
    } else {
        value_1 = 0;
    }
    value_2 = (uint64)(value_1 - 0x10000) >> 16;
    value_3 = 0;
    if ((value_1 & 3) != 0)
        value_1 = 0;
    if (value_2 >= 0x7FFFFFFF)
        value_1 = 0;
    if (arg_1) {
        if (value_1) {
            value_4 = (*((int64(**)(int64)) & game_objects_block_20fb60 + 1))(arg_1);
            value_3 = 0;
            if ((uint64)(value_4 - 0x10000) < 0x7FFFFFFF0000LL && (value_4 & 3) == 0) {
                memcpy_import();
                memcpy_import();
                if ((uint8)value_5) {
                    value_3 = value_1 + 16 * (uint32)(uint16)value_5;
                    memcpy_import();
                    memcpy_import();
                    if ((value_5 & 3) != 0)
                        value_3 = 0;
                    if ((uint64)(value_5 - 0x10000) >= 0x7FFFFFFF0000LL)
                        return 0;
                } else {
                    return 0;
                }
            }
        }
    }
    return value_3;
}

// Probably: walks a list in an object of the game and sums values below 100000.
int64 get_game_statistic_value(int handle_pair, int64 arg_1) {
    int64 value_1, value_2, value_4, value_5, value_7;
    uint64 value_3;
    int value_6;

    value_6 = -1;
    if (handle_pair) {
        if (block_20fbb0) {
            value_1 = ((long (*)())block_20fbb0)();
            if (value_1) {
                value_2 = value_1 + 144;
                value_6 = 0;
                value_3 = -1;
                do {
                    memcpy_import();
                    if ((uint64)(value_7 - 0x10000) < 0x7FFFFFFF0000LL && (value_7 & 3) == 0) {
                        memcpy_import();
                        memcpy_import();
                        value_4 = ((uint32)0x1FFFDLL + 2) & (uint32)value_7;
                        if (value_4 != 0x1FFFF && (uint64)(value_7 - 0x10000) < 0x7FFFFFFF0000LL && (value_7 & 3) == 0) {
                            memcpy_import();
                            if ((uint32)value_4 < (uint32)value_7) {
                                memcpy_import();
                                memcpy_import();
                                memcpy_import();
                                if ((~(uint32)value_7 & (uint32)value_7) == 0 && (value_7 & 0x7FE0000) == (value_7 & 0xFFFE0000)) {
                                    memcpy_import();
                                    memcpy_import();
                                    memcpy_import();
                                    if ((uint32)value_7) {
                                        if (((int64 (*)(uint64, int64)) * (&block_20fbb0 + 1))((uint32)value_7,
                                                                                               value_7 + value_4 * (uint32)value_7 + 156)) {
                                            memcpy_import();
                                            if ((uint64)(value_7 - 0x10000) < 0x7FFFFFFF0000LL && (value_7 & 3) == 0) {
                                                memcpy_import();
                                                memcpy_import();
                                                memcpy_import();
                                                if ((uint64)(value_7 - 0x10000) < 0x7FFFFFFF0000LL && (value_7 & 3) == 0 &&
                                                    (uint64)(value_7 - 0x10000) < 0x7FFFFFFF0000LL && (value_7 & 3) == 0) {
                                                    memcpy_import();
                                                    if ((value_7 & 2) != 0) {
                                                        memcpy_import();
                                                        if ((uint32)value_7 < (uint16)value_7) {
                                                            value_5 = arg_1 + 24LL * value_6;
                                                            memcpy_import();
                                                            memcpy_import();
                                                            memcpy_import();
                                                            memcpy_import();
                                                            *(uint32 *)value_5 = value_7;
                                                            AT(uint32, value_5, 4) = value_7;
                                                            AT(uint32, value_5, 8) = value_7;
                                                            AT(uint32, value_5, 12) = value_7;
                                                            AT(uint64, value_5, 16) = value_7 + 20LL * (uint32)value_7;
                                                            if ((uint32)value_7 <= (uint32)0x1869FLL + 1 && (int)value_7 >= 0)
                                                                value_6 += (int)value_7 < (int)0x1869FLL + 2;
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
                    ++value_3;
                    value_2 += 40;
                } while (value_3 < 5);
            }
        }
    }
    return (uint32)value_6;
}

// Stores a callback used to report changes of items.
int64 set_item_log_callback(int64 arg_1, int64 arg_2) {
    int64 result;

    result = memcpy_import();
    game_objects_long_21a6a8 = arg_2;
    return result;
}

// Returns the table of game functions used for items.
int64 *get_item_game_functions(void) {
    return &game_objects_long_21a5f0;
}

// Returns the stored item report callback.
int64 get_item_log_callback(void) {
    return game_objects_long_21a6a8;
}

// Returns the object only when a game check accepts it. Careful: this C does not know where the original gets
// rax from; the ELF uses the exact code.
int64 get_valid_inventory_owner() {
    int64 result, value_1;

    memcpy_import();
    if (!value_1)
        return 0;
    memcpy_import();
    result = 0;
    if ((uint32)value_1 && game_objects_long_21a5f8) {
        if (((long (*)())game_objects_long_21a5f8)((uint32)value_1, value_1 + 156)) {
            memcpy_import();
            if (value_1) {
                memcpy_import();
                memcpy_import();
                return value_1;
            }
        }
        return 0;
    }
    return result;
}

// Queries an item of the player and tells whether its state differs from before.
int64 check_item_owned_state(int arg_1, int arg_2, int arg_3, int arg_4) {
    uint32 value_1;
    int value_2, value_4;
    int64 value_3;

    value_1 = 0;
    if (arg_2) {
        if (game_objects_long_21a698) {
            value_1 = 0;
            if (arg_1) {
                if (game_objects_long_21a5f8) {
                    if (((long (*)())game_objects_long_21a5f8)() && (memcpy_import(), value_3)) {
                        game_objects_block_21a6c0 = 0;
                        game_objects_block_21a6b0 = 0;
                        game_objects_long_21a6d0 = 0;
                        game_objects_long_21a6d8 = 0x100000001LL;
                        game_objects_block_21a6e0 = 0;
                        game_objects_block_21a6f0 = 0;
                        game_objects_block_21a700 = 0;
                        game_objects_int_21a710 = 0;
                        game_objects_int_21a714 = arg_2;
                        game_objects_long_21a718 = 0;
                        game_objects_int_21a720 = arg_4;
                        game_objects_int_21a724 = arg_3;
                        game_objects_int_21a728 = -1591664384;
                        game_objects_long_21a72c = 0;
                        game_objects_int_21a734 = 0;
                        value_1 = 0;
                        memset();
                        game_objects_int_21a7b0 = 0;
                        game_objects_long_21a688(game_objects_long_21a680, 0);
                        game_objects_long_21a698(&game_objects_int_21a7b0, value_3 + 400, &game_objects_block_21a6b0,
                                                 &game_objects_data_21a740);
                        game_objects_long_21a690(game_objects_long_21a680);
                        value_2 = game_objects_int_21a7b0;
                        if (game_objects_int_21a7b0) {
                            memcpy_import();
                            LOW8(value_1) = value_2 != value_4;
                        }
                    } else {
                        return 0;
                    }
                }
            }
        }
    }
    return value_1;
}

// Looks up an item through game functions and copies its values out.
int64 read_item_record_values(int handle_pair, int arg_1, uint32 *pointer_1) {
    uint32 value_1;
    int64 value_2, value_3, value_5, value_7, value_8;
    uint64 value_4, value_6;

    value_1 = 0;
    if (arg_1) {
        if (game_objects_long_21a6a0) {
            value_1 = 0;
            if (handle_pair) {
                if (game_objects_long_21a5f8) {
                    if (game_objects_long_21a5f8(handle_pair, arg_1) && (memcpy_import(), value_8) &&
                        (memcpy_import(), value_2 = value_8, memcpy_import(), (uint32)value_8)) {
                        value_3 = 1024;
                        if ((uint32)value_8 < 0x400)
                            value_3 = (uint32)value_8;
                        value_6 = value_3;
                        value_7 = -value_3;
                        LOW8(value_1) = 1;
                        value_4 = 1;
                        while (1) {
                            memcpy_import();
                            if (value_8) {
                                memcpy_import();
                                memcpy_import();
                                if ((uint32)value_8 == arg_1) {
                                    memcpy_import();
                                    if (value_8 == game_objects_long_21a6a0) {
                                        memcpy_import();
                                        memcpy_import();
                                        memcpy_import();
                                        if (!(uint32)value_8)
                                            break;
                                    }
                                }
                            }
                            LOW8(value_1) = value_4 < value_6;
                            value_2 += 8;
                            value_5 = value_4 + value_7 + 1;
                            ++value_4;
                            if (value_5 == 1)
                                goto LABEL_18;
                        }
                        memcpy_import();
                        *pointer_1 = HIGH32(value_8);
                        pointer_1[1] = 0;
                    } else {
                        value_1 = 0;
                    }
                }
            }
        }
    }
LABEL_18:
    LOW8(value_1) = value_1 & 1;
    return value_1;
}

// Initializes a request record for an item and fills it through a callback.
int64 build_item_request_header(int64 arg_1, int64 (*pointer_1)(int64, uint64, int64, int64, int64, uint64), int64 valid_inventory_owner,
                                uint32 arg_2, int64 arg_3, int64 money_entry) {
    bool value_1;
    int64 result;

    *(uint64 *)arg_1 = 4;
    AT(uint128, arg_1, 16) = 0;
    AT(uint128, arg_1, 32) = 0;
    AT(uint128, arg_1, 48) = 0;
    AT(uint128, arg_1, 64) = 0;
    AT(uint128, arg_1, 80) = 0;
    AT(uint128, arg_1, 96) = 0;
    AT(uint128, arg_1, 112) = 0;
    AT(uint128, arg_1, 128) = 0;
    AT(uint128, arg_1, 144) = 0;
    AT(uint128, arg_1, 160) = 0;
    AT(uint128, arg_1, 176) = 0;
    AT(uint128, arg_1, 192) = 0;
    AT(uint128, arg_1, 208) = 0;
    AT(uint128, arg_1, 224) = 0;
    AT(uint64, arg_1, 8) = arg_1 + 16;
    value_1 = 0;
    result = pointer_1(valid_inventory_owner, arg_2, arg_3, arg_1, money_entry, 0);
    if ((uint8)result && AT(uint64, arg_1, 8)) {
        result = AT(uint32, arg_1, 4);
        if ((uint32)result)
            value_1 = (uint32)result < 0x41;
        else
            value_1 = 0;
    }
    AT(uint8, arg_1, 240) = value_1;
    return result;
}

// Frees the record's buffer when it is not the built-in one.
int64 free_item_request_buffer(int64 arg_1) {
    int64 result, value_1;

    result = arg_1;
    value_1 = AT(uint64, arg_1, 8);
    if (value_1) {
        result += 16;
        if (value_1 != result)
            return game_objects_long_21a670();
    }
    return result;
}

// Forwards a lookup of an item number to the game.
int64 call_game_item_lookup(int64 valid_inventory_owner, uint32 arg_1) {
    return game_objects_long_21a620(valid_inventory_owner, 0, arg_1, 0);
}

// Builds an event record for an item, sends it and destroys it.
int64 submit_item_event(int64 arg_1, uint32 arg_2, int64 arg_3, int64 arg_4, int arg_5) {
    uint32 value_2;
    void (*value_1)(void *, uint64, int64, int64, uint64, uint64, int);

    memset();
    value_1 = (void (*)(void *, uint64, int64, int64, uint64, uint64, int))game_objects_long_21a650;
    value_2 = AT(uint32, arg_4, 48);
    memcpy_import();
    value_1(&game_objects_data_21a7c0, arg_2, arg_3, arg_4, value_2, 0, arg_5);
    game_objects_long_21a658(arg_1, &game_objects_data_21a7c0, 0);
    return game_objects_long_21a660(&game_objects_data_21a7c0);
}

// Fills a request record and passes it to the game, returning success.
bool send_item_change_request(int64 arg_1, int arg_2, int128 *pointer_1, int64 arg_3, int arg_4) {
    int128 wide_1;

    wide_1 = *pointer_1;
    game_objects_long_21a9c0 = game_objects_long_21a648;
    game_objects_long_21a9c8 = 0;
    game_objects_int_21a9d0 = arg_4;
    game_objects_int_21a9d4 = 0;
    game_objects_block_21a9d8 = wide_1;
    game_objects_long_21a9e8 = arg_3;
    game_objects_int_21a9f0 = arg_2;
    game_objects_int_21a9f4 = 0;
    game_objects_long_21a9f8 = 0;
    return (uint8)game_objects_long_21a640(arg_1, &game_objects_long_21a9c0, 0) != 0;
}

// Tries the game's add function for an item and falls back to a second one. Careful: this C does not know where
// the original gets rax from; the ELF uses the exact code.
char apply_item_to_target(int64 valid_inventory_owner, int64 arg_1, char arg_2) {
    int64 value_1, value_2;
    char value_3, result;
    int value_4;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_4 = HIGH32(value_1);
    value_2 = arg_1 + 364;
    memcpy_import();
    if (value_4 && arg_2) {
        value_2 = arg_1;
        value_3 = game_objects_long_21a628(valid_inventory_owner, arg_1);
        result = 1;
        if (value_3)
            return result;
        goto LABEL_6;
    }
    if (value_4)
    LABEL_6:
        game_objects_long_21a630(arg_1);
    game_objects_long_21a638(arg_1, value_2);
    return 0;
}

// Checks an item and fills a status record saying whether it can be given. Careful: this C does not know where
// the original gets rax from; the ELF uses the exact code.
int64 describe_inventory_item(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 item_game_functions, result, valid_inventory_owner, value_5, value_9, savedregs;
    uint32 value_1, value_6, value_7;
    uint64 value_2, value_3, value_4;
    int128 wide_1, wide_2;
    char value_8;
    int64 *item_game_functions_2;
    int128 *pointer_1;
    uint8 buffer_1[4];

    value_1 = arg_1;
    item_game_functions = get_item_game_functions()[5];
    savedregs = (int64)&savedregs;
    AT(uint128, arg_3, 208) = 0;
    AT(uint128, arg_3, 192) = 0;
    AT(uint128, arg_3, 176) = 0;
    AT(uint128, arg_3, 160) = 0;
    AT(uint128, arg_3, 144) = 0;
    AT(uint128, arg_3, 128) = 0;
    AT(uint128, arg_3, 112) = 0;
    AT(uint128, arg_3, 96) = 0;
    AT(uint128, arg_3, 80) = 0;
    AT(uint128, arg_3, 64) = 0;
    AT(uint128, arg_3, 48) = 0;
    AT(uint128, arg_3, 32) = 0;
    AT(uint128, arg_3, 16) = 0;
    *(uint128 *)arg_3 = 0;
    AT(uint64, arg_3, 224) = 0;
    item_game_functions_2 = get_item_game_functions();
    result = 1;
    if ((uint64)(arg_2 - 1) <= 0x7FFFFFFE && value_1 != 2084597891 && value_1 && *item_game_functions_2) {
        valid_inventory_owner = get_valid_inventory_owner();
        if (valid_inventory_owner) {
            build_item_request_header(buffer_1, item_game_functions, valid_inventory_owner, value_1, arg_2, 0);
            if (value_8) {
                value_2 = value_7;
                if (value_7) {
                    value_3 = 0;
                    do {
                        value_4 = AT(uint32, arg_3, 224);
                        if (value_4 >= 4)
                            break;
                        if (*((uint32 *)pointer_1 + 12) && *(uint64 *)pointer_1 && *((uint64 *)pointer_1 + 1) &&
                            *((int64 *)pointer_1 + 4) >= 0) {
                            AT(uint32, arg_3, 224) = value_4 + 1;
                            value_5 = 56 * value_4;
                            *(uint64 *)(arg_3 + value_5 + 48) = *((uint64 *)pointer_1 + 6);
                            wide_1 = *pointer_1;
                            wide_2 = pointer_1[1];
                            *(uint128 *)(arg_3 + value_5 + 32) = pointer_1[2];
                            *(uint128 *)(arg_3 + value_5 + 16) = wide_2;
                            AT(uint128, arg_3, value_5) = wide_1;
                        }
                        ++value_3;
                        pointer_1 = (int128 *)((char *)pointer_1 + 56);
                    } while (value_3 < value_2);
                }
            }
            value_6 = 3 * (AT(uint32, arg_3, 224) == 0);
            free_item_request_buffer(buffer_1);
            return value_6;
        } else {
            return 2;
        }
    }
    return result;
}

// Passes an item description request on. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
int64 forward_item_description(int64 arg_1, int64 arg_2, int64 arg_3) {
    get_item_game_functions();
    continue_at(inside_12c00);
}

// Gives an item and reports the outcome through the log callback.
int64 give_item_and_report(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 change_inventory_item_2;
    void (*value_1)(uint8 *, int64);
    uint8 buffer_1[128];

    change_inventory_item_2 = change_inventory_item(arg_1, arg_2, arg_3, 0);
    if (get_item_log_callback()) {
        measure_text_length_import();
        value_1 = (void (*)(uint8 *, int64))get_item_log_callback();
        value_1(buffer_1, 96);
    }
    return change_inventory_item_2;
}

// Gives or removes an item of an inventory and returns a result code.
int64 change_inventory_item(uint32 arg_1, uint32 arg_2, int64 arg_3, uint8 arg_4) {
    int value_1;
    uint32 value_2, value_4, value_9, value_23, value_24;
    uint64 value_3, value_5, value_6, value_7, value_8, value_21;
    int64 value_10, value_11, value_13, value_14, value_15, value_16, value_17, value_19, valid_inventory_owner, valid_inventory_owner_2,
        value_20, valid_inventory_owner_3, call_game_item_lookup_2;
    bool value_12, value_18, send_item_change_request_2;
    char value_22, value_25;
    int64 *item_game_functions;
    uint64 *pointer_1;
    uint8 buffer_1[456];

    value_1 = AT(uint32, arg_3, 224);
    value_2 = 1;
    if ((uint32)(value_1 - 5) < 0xFFFFFFFC)
        return value_2;
    value_3 = AT(uint64, arg_3, 32);
    if (value_3 > 0x7FFFFFFF)
        return value_2;
    if (value_1 == 1)
        goto LABEL_4;
    value_5 = AT(uint64, arg_3, 88);
    if (value_5 > 0x7FFFFFFF)
        return value_2;
    value_3 += value_5;
    if (value_1 == 2)
        goto LABEL_4;
    value_6 = AT(uint64, arg_3, 144);
    if (value_6 > 0x7FFFFFFF)
        return value_2;
    value_3 += value_6;
    if (value_1 == 3) {
    LABEL_4:
        value_24 = arg_2;
    } else {
        value_7 = AT(uint64, arg_3, 200);
        if (value_7 > 0x7FFFFFFF)
            return value_2;
        value_24 = arg_2;
        value_3 += value_7;
    }
    item_game_functions = get_item_game_functions();
    value_4 = ((int64 (*)(int64, uint64, uint64, uint8 *))inside_12c00)(item_game_functions[(arg_4 ^ 1u) + 4], arg_1,
                                                                        (value_3 == 0) + value_3, buffer_1);
    if (value_4) {
        value_2 = 4;
        if (value_4 != 3)
            return value_4;
        return value_2;
    }
    memcpy_import();
    value_8 = AT(uint32, arg_3, 224);
    if (!AT(uint32, arg_3, 224))
        goto LABEL_32;
    value_9 = value_23;
    value_10 = 56LL * value_23;
    value_11 = 0;
    value_12 = 0;
    while (2) {
        if (!value_9)
            return 4;
        pointer_1 = (uint64 *)(arg_3 + 56 * value_11);
        value_13 = 0;
        while (1) {
            if (arg_4) {
                value_14 = *(uint64 *)&buffer_1[value_13 + 248];
                if (value_14 != *(uint64 *)(arg_3 + 56 * value_11 + 16))
                    goto LABEL_19;
                value_15 = *(uint64 *)&buffer_1[value_13 + 256];
                if (value_15 != *(uint64 *)(arg_3 + 56 * value_11 + 24) || !(value_14 | value_15))
                    goto LABEL_19;
            } else if (*(uint64 *)&buffer_1[value_13 + 232] != *pointer_1 || *(uint64 *)&buffer_1[value_13 + 240] != pointer_1[1] ||
                       *(uint32 *)&buffer_1[value_13 + 280] != *(uint32 *)(arg_3 + 56 * value_11 + 48)) {
                goto LABEL_19;
            }
            value_16 = *(uint64 *)(arg_3 + 56 * value_11 + 32);
            if (value_16 > 0) {
                value_17 = *(uint64 *)&buffer_1[value_13 + 264];
                value_18 = value_17 < value_16;
                value_19 = value_17 - value_16;
                if (!value_18)
                    break;
            }
        LABEL_19:
            value_13 += 56;
            if (value_10 == value_13)
                goto LABEL_31;
        }
        *(uint64 *)&buffer_1[value_13 + 264] = value_19;
        value_12 = ++value_11 >= value_8;
        if (value_11 != value_8)
            continue;
        break;
    }
LABEL_31:
    value_2 = 4;
    if (value_12) {
    LABEL_32:
        valid_inventory_owner = get_valid_inventory_owner();
        value_2 = 5;
        if (valid_inventory_owner) {
            valid_inventory_owner_2 = valid_inventory_owner;
            call_game_item_lookup_2 = call_game_item_lookup(valid_inventory_owner, value_24);
            if (call_game_item_lookup_2) {
                if (AT(uint32, arg_3, 224)) {
                    valid_inventory_owner_3 = valid_inventory_owner_2;
                    value_20 = arg_3 + 16;
                    value_25 = 1;
                    value_21 = 0;
                    do {
                        if (arg_4) {
                            send_item_change_request_2 = send_item_change_request(call_game_item_lookup_2, arg_1, (int128 *)value_20,
                                                                                  AT(uint64, value_20, 16), value_24);
                            value_25 &= send_item_change_request_2;
                        } else {
                            submit_item_event(call_game_item_lookup_2, arg_1, AT(uint64, value_20, 16), value_20 - 16, value_24);
                        }
                        ++value_21;
                        value_20 += 56;
                    } while (value_21 < AT(uint32, arg_3, 224));
                    value_22 = value_25 & 1;
                    valid_inventory_owner_2 = valid_inventory_owner_3;
                } else {
                    value_22 = 1;
                }
                return 5 * ((uint8)apply_item_to_target(valid_inventory_owner_2, call_game_item_lookup_2, value_22) ^ 1u);
            }
        }
    }
    return value_2;
}

// Removes an item and reports the outcome through the log callback.
int64 remove_item_and_report(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 change_inventory_item_2;
    void (*value_1)(uint8 *, int64);
    uint8 buffer_1[128];

    change_inventory_item_2 = change_inventory_item(arg_1, arg_2, arg_3, 1u);
    if (get_item_log_callback()) {
        measure_text_length_import();
        value_1 = (void (*)(uint8 *, int64))get_item_log_callback();
        value_1(buffer_1, 96);
    }
    return change_inventory_item_2;
}

// Probably: stores a block of game functions after a stack check.
int64 set_game_resource_functions(int64 arg_1) {
    return memcpy_import();
}

// Checks an asset request by name and starts loading it, reporting a status code.
int64 request_streamed_asset(char **pointer_1, int64 arg_1, int arg_2) {
    int64 result, value_7, value_10, validate_asset_pointer_2, validate_asset_pointer_3, value_11, value_16, value_17;
    char value_1, value_2, value_18;
    bool strcmp_2, value_12, value_13, test_asset_type_bit_2, advance_asset_loading_2;
    uint16 value_8;
    uint32 value_9;
    uint32 asset_type_index, value_15;
    int value_14, asset_slot_id, asset_slot_id_2;
    char *text_1;
    char *text_2;
    char *text_3;
    volatile int64 *value_3;
    volatile int64 *value_4;
    volatile int64 *value_5;
    volatile int64 *value_6;
    volatile int64 *value_19;

    AT(uint128, arg_1, 32) = 0;
    AT(uint128, arg_1, 16) = 0;
    *(uint128 *)arg_1 = 0;
    AT(uint64, arg_1, 48) = 0;
    text_1 = pointer_1[2];
    AT(uint128, arg_1, 24) = *((uint128 *)pointer_1 + 1);
    AT(uint32, arg_1, 12) = (uint8)(16 * (uint8)text_1) | BYTE4(text_1) & 0xF;
    result = 4;
    if ((uint8) * ((uint32 *)pointer_1 + 2) && ((uint32)pointer_1[1] & 0x1F00) == 0x1F00) {
        text_2 = *pointer_1;
        value_1 = **pointer_1;
        if (!value_1)
            goto LABEL_21;
        text_3 = 0;
        do {
            if (value_1 == 46)
                text_3 = text_2;
            value_1 = *++text_2;
        } while (value_1);
        if (!text_3 || text_3[1] != 122 || !text_3[2])
            goto LABEL_21;
        value_2 = arg_2;
        strcmp_2 = 1;
        if ((uint32)strcmp() && (uint32)strcmp() && (uint32)strcmp() && (uint32)strcmp() && (uint32)strcmp() && (uint32)strcmp() &&
            (uint32)strcmp()) {
            strcmp_2 = (uint32)strcmp() == 0;
        }
        LOW8(arg_2) = value_2;
        if (!strcmp_2 || (result = 8, !((uint64)pointer_1[2] >> 36))) {
        LABEL_21:
            value_18 = arg_2;
            if (game_objects_long_21d2f0) {
                memcpy_import();
                value_3 = value_19;
            } else {
                value_3 = 0;
            }
            value_4 = 0;
            if ((uint64)(value_3 - 0x2000) >> 16 >= 0x7FFFFFFF)
                value_3 = 0;
            if (game_objects_long_21d308) {
                memcpy_import();
                value_4 = value_19;
            }
            value_5 = 0;
            if ((uint64)(value_4 - 0x2000) >= 0x7FFFFFFF0000LL)
                value_4 = 0;
            if (game_objects_long_21d310) {
                memcpy_import();
                value_5 = value_19;
            }
            value_6 = 0;
            if ((uint64)(value_5 - 0x2000) >= 0x7FFFFFFF0000LL)
                value_5 = 0;
            if (game_objects_long_21d318) {
                memcpy_import();
                value_6 = value_19;
            }
            value_7 = 0;
            if ((uint64)(value_6 - 0x2000) < 0x7FFFFFFF0000LL)
                value_7 = (int64)value_6;
            result = 2;
            if (value_3) {
                if (value_4 && value_5 && value_7 && game_objects_long_21d2f8 && game_objects_long_21d300) {
                    value_16 = value_7;
                    value_17 = (int64)value_4;
                    memcpy_import();
                    if (value_19 != (volatile int64 *)&game_objects_data_21d3a0) {
                        if ((uint64)(value_19 - 0x2000) >= 0x7FFFFFFF0000LL)
                            return 2;
                        if (!game_objects_long_21d320)
                            return 2;
                        memcpy_import();
                        if (value_19 != (volatile int64 *)game_objects_long_21d320)
                            return 2;
                        memcpy_import();
                        memcpy_import();
                        atomic_exchange(value_3, &game_objects_data_21d3a0);
                    }
                    value_8 = game_objects_long_21d2f8(value_3, *pointer_1, 1, 255);
                    value_9 = value_8;
                    result = 3;
                    if (value_8 != 0xFFFF) {
                        memcpy_import();
                        if (value_8 >= (uint32)value_19)
                            return 3;
                        memcpy_import();
                        result = 3;
                        if ((uint64)(value_19 - 0x2000) < 0x7FFFFFFF0000LL) {
                            value_10 = (int64)&value_19[6 * (value_8 & 0x3FFu)];
                            *(uint32 *)arg_1 = value_9;
                            memcpy_import();
                            if (value_19 != (volatile int64 *)*pointer_1)
                                read_asset_store_pointer(value_10, (int64 *)pointer_1);
                            asset_type_index = resolve_asset_type_index(value_3, value_9, value_10, pointer_1);
                            result = 5;
                            if (asset_type_index <= 0xFE) {
                                validate_asset_pointer_2 = validate_asset_pointer(game_objects_long_21d300 + 8 * asset_type_index);
                                if (!validate_asset_pointer_2)
                                    return 5;
                                validate_asset_pointer_3 = validate_asset_pointer_2;
                                memcpy_import();
                                value_11 = arg_1;
                                AT(uint32, arg_1, 16) = (uint32)value_19;
                                AT(uint32, arg_1, 48) = asset_type_index;
                                if (game_objects_long_21d348) {
                                    memcpy_import();
                                    memcpy_import();
                                    value_11 = arg_1;
                                    value_12 = value_19 == (volatile int64 *)game_objects_long_21d348;
                                } else {
                                    value_12 = 0;
                                }
                                AT(uint8, value_11, 52) = value_12;
                                if (game_objects_long_21d360) {
                                    memcpy_import();
                                    memcpy_import();
                                    value_11 = arg_1;
                                    value_13 = value_19 == (volatile int64 *)game_objects_long_21d360;
                                } else {
                                    value_13 = 0;
                                }
                                result = 5;
                                AT(uint8, value_11, 53) = value_13;
                                value_14 = AT(uint32, value_11, 16);
                                if (!value_14 || value_14 == AT(uint32, value_11, 12)) {
                                    asset_slot_id = lookup_asset_slot_id(value_3, validate_asset_pointer_3, value_9);
                                    if (asset_slot_id == (uint32)0x3FFFFFLL && value_18) {
                                        result = register_asset_file(validate_asset_pointer_3, value_9, arg_1);
                                        if ((uint32)result)
                                            return result;
                                        asset_slot_id_2 = lookup_asset_slot_id(value_3, validate_asset_pointer_3, value_9);
                                        AT(uint8, arg_1, 45) = asset_slot_id_2 != (uint32)0x3FFFFFLL;
                                        asset_slot_id = asset_slot_id_2;
                                    }
                                    result = 6;
                                    if (asset_slot_id != (uint32)0x3FFFFFLL) {
                                        memcpy_import();
                                        value_15 = ((uint32)value_19 + asset_slot_id) & 0xFFFFFFF;
                                        AT(uint32, arg_1, 4) = value_15;
                                        memcpy_import();
                                        AT(uint32, arg_1, 8) = (uint32)value_19;
                                        if ((uint32)value_19 == value_9) {
                                            result = 0;
                                            if (AT(uint8, arg_1, 45))
                                                value_9 = 0;
                                            AT(uint32, arg_1, 8) = value_9;
                                        } else if ((uint16)value_19 == 0xFFFF) {
                                            return 6;
                                        } else {
                                            test_asset_type_bit_2 = test_asset_type_bit(value_16, value_15) == 0;
                                            result = 6;
                                            if (!test_asset_type_bit_2) {
                                                advance_asset_loading_2 = advance_asset_loading(value_17, value_15, arg_1, value_18);
                                                result = 1;
                                                if (advance_asset_loading_2) {
                                                    atomic_exchange((volatile int32 *)value_5 + value_15, value_9);
                                                    return 0;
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

// Returns a pointer only when it lies in a sane address range.
int64 validate_asset_pointer(int64 arg_1) {
    int64 value_1, result;

    if (arg_1) {
        memcpy_import();
    } else {
        value_1 = 0;
    }
    result = 0;
    if ((uint64)(value_1 - 0x10000) >> 16 < 0x7FFFFFFF)
        return value_1;
    return result;
}

// Probably: reads a value through a stack-checked helper.
int64 read_asset_store_pointer(int64 arg_1, int64 *pointer_1) {
    return memcpy_import();
}

// Takes the extension of a name and finds the matching asset store index.
int64 resolve_asset_type_index(int64 arg_1, uint32 arg_2, int64 arg_3, char **pointer_1) {
    char value_1;
    int64 result;
    int128 wide_1;
    char *text_1;
    char *text_2;
    uint8 *pointer_2;
    char **pointer_3;
    int64 (*value_2)(int64, uint64);

    text_1 = *pointer_1;
    value_1 = **pointer_1;
    if (!value_1)
        goto LABEL_11;
    text_2 = 0;
    do {
        if (value_1 == 46)
            text_2 = text_1;
        value_1 = *++text_1;
    } while (value_1);
    if (text_2 && text_2[1] == 122 && text_2[2] &&
        (pointer_3 = pointer_1, wide_1 = game_objects_block_16c330, pointer_2 = (uint8 *)(arg_3 + 40), memcpy_import(),
         (uint8)value_2 == 0xFF) &&
        (uint64)strlen() < 0xD) {
        strlen();
        memcpy_import();
        AT(uint64, arg_3, 32) = &wide_1;
        memcpy_import();
        memcpy_import();
        result = value_2(arg_1, arg_2);
        AT(uint64, arg_3, 32) = *pointer_3;
        if ((uint32)result <= 0xFE)
            *pointer_2 = result;
    } else {
    LABEL_11:
        memcpy_import();
        memcpy_import();
        return value_2(arg_1, arg_2);
    }
    return result;
}

// Asks a store for the slot number of a hashed name.
int64 lookup_asset_slot_id(int64 arg_1, int64 validate_asset_pointer_2, uint32 arg_2) {
    uint32 value_1;
    int64 value_2, value_5;
    int value_3;
    bool value_4;
    uint32 (*value_6)(int64, uint64 *);
    uint64 buffer_1[6];

    memcpy_import();
    memcpy_import();
    value_1 = ((int64 (*)(int64, uint64))buffer_1[0])(arg_1, arg_2);
    memcpy_import();
    memcpy_import();
    value_2 = ((int64 (*)(int64, uint64))buffer_1[0])(arg_1, arg_2);
    memcpy_import();
    memcpy_import();
    value_3 = buffer_1[0] & 1;
    buffer_1[0] = (uint32)(value_3 + 3);
    value_4 = value_3 == 0;
    value_5 = value_1;
    if (!value_4)
        value_5 = value_2;
    buffer_1[1] = value_5;
    memcpy_import();
    memcpy_import();
    return (uint32)0x3FFFFFLL & value_6(validate_asset_pointer_2, buffer_1);
}

// Probably: copies a file's header into a new game resource after checking its type.
int64 register_asset_file(int64 arg_1, uint32 arg_2, int64 arg_3) {
    bool value_1;
    int64 result, value_6, value_7, value_8, value_11, value_13;
    uint32 value_2, value_4, value_5, value_9, value_10, value_12;
    int value_3;

    memcpy_import();
    memcpy_import();
    value_1 = 0;
    if (value_13 != game_objects_long_21d360 && value_13 != game_objects_long_21d340 && value_13 != game_objects_long_21d348 &&
        value_13 != game_objects_long_21d358)
        value_1 = value_13 != game_objects_long_21d368;
    result = 6;
    if (value_13 && game_objects_long_21d350 && !value_1 && (value_13 == game_objects_long_21d360 || AT(uint32, arg_3, 16))) {
        memcpy_import();
        memcpy_import();
        memcpy_import();
        value_2 = 16;
        if ((uint32)value_13 < 0x3E8)
            value_2 = 4;
        memcpy_import();
        memcpy_import();
        memcpy_import();
        result = 7;
        if ((uint64)(value_13 - 0x10000) >> 16 <= 0x7FFFFFFE && (uint32)value_13 <= 0xFFFFFFFD) {
            value_12 = arg_2;
            value_3 = 0;
            do {
                memcpy_import();
                value_4 = value_2 + value_3--;
            } while (value_4 != 1 && (uint32)value_13 < 0xFFFFFFFE);
            if (-value_3 < value_2)
                return 7;
            memcpy_import();
            memcpy_import();
            if ((uint64)(value_13 - 0x10000) >= 0x7FFFFFFF0000LL)
                return 7;
            value_5 = value_13;
            if ((uint32)value_13 > 0xFFFFFFFD) {
                return 7;
            } else {
                value_6 = value_13 & 1;
                value_7 = 4 * value_6 + 12;
                value_8 = value_13 + 4 * value_6 + 8;
                value_9 = 0;
                do {
                    value_10 = value_9;
                    value_11 = value_8 + value_7 * value_5;
                    memcpy_import();
                    value_9 = value_10 + 1;
                    if (value_2 - 1 == value_10)
                        break;
                    value_5 = value_13;
                } while ((uint32)value_13 < 0xFFFFFFFE);
                result = 7;
                if (value_9 >= value_2) {
                    game_objects_long_21d350(value_12, value_11);
                    return 0;
                }
            }
        }
    }
    return result;
}

// Tests one bit of a mask. Careful: this C does not know where the original gets rax from; the ELF uses the
// exact code.
uint8 test_asset_type_bit(int64 arg_1, uint32 arg_2) {
    int64 value_1;
    int value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_3 = HIGH32(value_1);
    memcpy_import();
    value_2 = value_3;
    return _bittest(&value_2, arg_2);
}

// Requests loading of an asset and records its resident state.
bool advance_asset_loading(int64 arg_1, int64 arg_2, int64 arg_3, char arg_4) {
    int asset_load_state, asset_load_state_2;
    bool result;

    asset_load_state = get_asset_load_state(arg_1, arg_2);
    if (!asset_load_state)
        return 1;
    asset_load_state_2 = asset_load_state;
    result = 0;
    if (asset_load_state_2 == 2 && arg_4 && game_objects_long_21d328 && game_objects_long_21d330 && game_objects_long_21d338) {
        AT(uint32, arg_3, 40) = game_objects_long_21d338(arg_1, (uint32)arg_2);
        if ((uint8)game_objects_long_21d328((uint32)arg_2)) {
            AT(uint8, arg_3, 44) = (uint8)game_objects_long_21d330(arg_1, (uint32)arg_2, 0) != 0;
            return (uint32)get_asset_load_state(arg_1, arg_2) == 0;
        } else {
            return 0;
        }
    }
    return result;
}

// Compares the first value of a game pointer with the expected one.
bool is_asset_header_matching(uint32 *pointer_1) {
    int64 value_1;
    int value_2;

    if (!game_objects_long_21d310)
        return 0;
    memcpy_import();
    if ((uint64)(value_1 - 0x800000000000LL) < 0xFFFF800000010000LL)
        return 0;
    memcpy_import();
    return value_2 == *pointer_1;
}

// Checks that two flags of a request record are set.
bool is_asset_request_complete(int64 arg_1) {
    return AT(uint8, arg_1, 45) != 0 && AT(uint8, arg_1, 53) != 0;
}

// Calls the stored game function when present.
void *flush_pending_asset_loads() {
    int64 (*result)(void);

    result = game_objects_long_21d370;
    if (game_objects_long_21d370)
        return (int64 (*)(void))game_objects_long_21d370();
    return result;
}

// Returns true when the asset of a record is reported loaded. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
bool is_asset_resident(int64 arg_1) {
    int64 value_1;

    if (!game_objects_long_21d308)
        return 0;
    memcpy_import();
    return (uint64)(value_1 - 0x800000000000LL) >= 0xFFFF800000010000LL && (uint32)get_asset_load_state(value_1, AT(uint32, arg_1, 4)) == 2;
}

// Reads two bit sets for an index and returns its loading state.
int64 get_asset_load_state(int64 arg_1, uint32 arg_2) {
    int64 result, value_3;
    int value_1, value_2;

    memcpy_import();
    memcpy_import();
    result = 1;
    if ((uint64)(value_3 - 0x10000) >> 16 <= 0x7FFFFFFE && (uint64)(value_3 - 0x10000) < 0x7FFFFFFF0000LL) {
        memcpy_import();
        value_1 = value_3;
        result = 2;
        if (!_bittest(&value_1, arg_2)) {
            memcpy_import();
            value_2 = value_3;
            return _bittest(&value_2, arg_2 / 0x1F7);
        }
    }
    return result;
}

// Returns the text for a status code from 0 to 8.
char *get_asset_status_text(uint32 arg_1) {
    if (arg_1 > 8)
        return (char *)&data_15b0c2;
    else
        return (char *)game_objects_data_184900 + game_objects_data_184900[arg_1];
}

// Passes the report callback to the item code.
int64 export_set_item_log(int64 arg_1, int64 arg_2) {
    return set_item_log_callback(arg_1, arg_2);
}

// Reads an amount of one of the money kinds from the player's inventory.
int64 get_player_money_value(int64 arg_1, uint64 *pointer_1) {
    int64 valid_inventory_owner, valid_inventory_owner_2;
    int64 *item_game_functions;

    *pointer_1 = 0;
    if (!*get_item_game_functions())
        return 1;
    valid_inventory_owner = get_valid_inventory_owner();
    if (!valid_inventory_owner)
        return 2;
    valid_inventory_owner_2 = valid_inventory_owner;
    item_game_functions = get_item_game_functions();
    *pointer_1 = ((int64 (*)(int64, int64, uint64))item_game_functions[2])(valid_inventory_owner_2, 2084597891,
                                                                           game_objects_data_1be100[4 * (int)arg_1]);
    return 0;
}

// Checks the player inventory and reads the amounts for a money kind.
int64 list_money_item_amounts(uint32 arg_1, int64 arg_2, uint64 *pointer_1) {
    uint32 value_1, value_6;
    int64 valid_inventory_owner, valid_inventory_owner_2, money_entry, money_entry_2, value_2, value_3, value_4, value_5;
    char value_7;
    int64 *item_game_functions;
    int64 *item_game_functions_2;
    uint8 buffer_1[4];

    *pointer_1 = 0;
    item_game_functions = get_item_game_functions();
    value_1 = 1;
    if (arg_2 > 0) {
        if (*item_game_functions) {
            valid_inventory_owner = get_valid_inventory_owner();
            value_1 = 2;
            if (valid_inventory_owner) {
                valid_inventory_owner_2 = valid_inventory_owner;
                money_entry = find_money_entry_by_kind(arg_1);
                if (money_entry) {
                    money_entry_2 = money_entry;
                    item_game_functions_2 = get_item_game_functions();
                    build_item_request_header(buffer_1, item_game_functions_2[5], valid_inventory_owner_2, 2084597891, arg_2,
                                              money_entry_2);
                    if (value_7) {
                        if (value_6) {
                            value_3 = 56LL * value_6;
                            value_4 = 0;
                            do {
                                if (*(uint32 *)(value_2 + value_4 + 48)) {
                                    if (AT(uint64, value_2, value_4)) {
                                        if (*(uint64 *)(value_2 + value_4 + 8)) {
                                            value_5 = *(uint64 *)(value_2 + value_4 + 32);
                                            if (value_5 > 0)
                                                *pointer_1 += value_5;
                                        }
                                    }
                                }
                                value_4 += 56;
                            } while (value_3 != value_4);
                        }
                        value_1 = 0;
                    } else {
                        value_1 = 5;
                    }
                    free_item_request_buffer(buffer_1);
                }
            }
        }
    }
    return value_1;
}

// Searches 32-byte entries for the item hash of a money kind. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
int64 find_money_entry_by_kind(int arg_1) {
    int64 result, value_2;
    uint64 value_1;

    get_item_game_functions();
    memcpy_import();
    if (!value_2)
        return 0;
    memcpy_import();
    memcpy_import();
    result = 0;
    if ((uint16)value_2) {
        result = value_2 + 8;
        value_1 = 0;
        while (*(uint32 *)(result - 8) != game_objects_data_1be100[4 * arg_1]) {
            ++value_1;
            result += 32;
            if (value_1 >= (uint16)value_2)
                return 0;
        }
    }
    return result;
}

// Removes an amount of money from the player and logs the result.
int64 take_player_money(uint32 arg_1, int64 arg_2) {
    uint32 value_1, value_5, value_11, value_14;
    int64 valid_inventory_owner, valid_inventory_owner_2, money_entry, money_entry_2, value_2, value_3, value_4, call_game_item_lookup_2,
        call_game_item_lookup_3, value_6, value_8, value_9, value_12, call_game_item_lookup_4;
    int64 valid_inventory_owner_3;
    uint64 value_7;
    char value_13;
    int64 *item_game_functions;
    int64 *item_game_functions_2;
    uint64 *pointer_1;
    void (*value_10)(uint8 *, int64);
    uint8 buffer_1[4];

    item_game_functions = get_item_game_functions();
    value_1 = 1;
    if (arg_2 > 0) {
        if (*item_game_functions) {
            valid_inventory_owner = get_valid_inventory_owner();
            value_1 = 2;
            if (valid_inventory_owner) {
                valid_inventory_owner_2 = valid_inventory_owner;
                money_entry = find_money_entry_by_kind(arg_1);
                if (money_entry) {
                    money_entry_2 = money_entry;
                    item_game_functions_2 = get_item_game_functions();
                    build_item_request_header(buffer_1, item_game_functions_2[4], valid_inventory_owner_2, 2084597891, arg_2,
                                              money_entry_2);
                    value_2 = 0;
                    if (value_13 && value_11) {
                        if (value_11 >= 4) {
                            pointer_1 = (uint64 *)(value_12 + 32);
                            value_3 = 0;
                            value_2 = 0;
                            do {
                                value_2 += pointer_1[21] + pointer_1[14] + pointer_1[7] + *pointer_1;
                                value_3 += 4;
                                pointer_1 += 28;
                            } while ((value_11 & 0xFFFFFFFC) != value_3);
                        } else {
                            value_3 = 0;
                            value_2 = 0;
                        }
                        if ((value_11 & 3) != 0) {
                            value_4 = 0;
                            do {
                                value_2 += *(uint64 *)(56 * value_3 + value_12 + 32 + value_4);
                                value_4 += 56;
                            } while (56LL * (value_11 & 3) != value_4);
                        }
                    }
                    value_1 = 3;
                    if (value_2 >= arg_2) {
                        call_game_item_lookup_2 = call_game_item_lookup(valid_inventory_owner_2, 0x3B8F078Au);
                        if (call_game_item_lookup_2) {
                            call_game_item_lookup_3 = call_game_item_lookup_2;
                            valid_inventory_owner_3 = valid_inventory_owner_2;
                            value_14 = arg_1;
                            value_5 = value_11;
                            value_6 = arg_2;
                            if (value_11) {
                                value_7 = 1;
                                value_8 = 0;
                                value_6 = arg_2;
                                call_game_item_lookup_4 = call_game_item_lookup_3;
                                do {
                                    value_9 = *(uint64 *)(value_12 + value_8 + 32);
                                    if (value_9 >= value_6)
                                        value_9 = value_6;
                                    if (*(uint32 *)(value_12 + value_8 + 48) && AT(uint64, value_12, value_8) &&
                                        *(uint64 *)(value_12 + value_8 + 8) && *(uint64 *)(value_12 + value_8 + 16) &&
                                        *(uint64 *)(value_12 + value_8 + 24) && value_9 > 0) {
                                        if (!send_item_change_request(call_game_item_lookup_3, 2084597891,
                                                                      (int128 *)(value_12 + value_8 + 16), value_9, 999229322))
                                            value_9 = 0;
                                        value_6 -= value_9;
                                        value_5 = value_11;
                                        call_game_item_lookup_3 = call_game_item_lookup_4;
                                    }
                                    if (value_7 >= value_5)
                                        break;
                                    ++value_7;
                                    value_8 += 56;
                                } while (value_6 > 0);
                            }
                            value_1 = 5 * ((uint8)apply_item_to_target(valid_inventory_owner_3, call_game_item_lookup_3, value_6 == 0) ^ 1);
                        } else {
                            value_1 = 5;
                        }
                    }
                    free_item_request_buffer(buffer_1);
                }
            }
        }
    }
    if (get_item_log_callback()) {
        measure_text_length_import();
        value_10 = (void (*)(uint8 *, int64))get_item_log_callback();
        value_10(buffer_1, 160);
    }
    return value_1;
}

// Adds an amount of money to the player and logs the result.
int64 give_player_money(uint32 arg_1, int64 arg_2, uint64 *pointer_1, double amount_1) {
    uint32 value_1, value_2, value_8, value_11;
    int64 valid_inventory_owner, money_entry, money_entry_2, valid_inventory_owner_2, call_game_item_lookup_2, call_game_item_lookup_3,
        value_3, value_5, value_6, value_9, valid_inventory_owner_3, value_12;
    uint64 value_4;
    char value_10;
    int64 *item_game_functions;
    int64 *item_game_functions_2;
    void (*value_7)(uint8 *, int64, double);
    uint8 buffer_1[4];
    uint64 *pointer_2;

    *pointer_1 = 0;
    item_game_functions = get_item_game_functions();
    value_1 = 1;
    if (arg_2 > 0) {
        if (*item_game_functions) {
            valid_inventory_owner = get_valid_inventory_owner();
            value_1 = 2;
            if (valid_inventory_owner) {
                valid_inventory_owner_3 = valid_inventory_owner;
                money_entry = find_money_entry_by_kind(arg_1);
                if (money_entry) {
                    money_entry_2 = money_entry;
                    pointer_2 = pointer_1;
                    item_game_functions_2 = get_item_game_functions();
                    valid_inventory_owner_2 = valid_inventory_owner_3;
                    ((int64 (*)())build_item_request_header)(buffer_1, item_game_functions_2[5], valid_inventory_owner_3, 2084597891, arg_2,
                                                             money_entry_2, amount_1);
                    value_1 = 5;
                    if (value_10) {
                        call_game_item_lookup_2 = call_game_item_lookup(valid_inventory_owner_2, 0xBC9403C8);
                        if (call_game_item_lookup_2) {
                            call_game_item_lookup_3 = call_game_item_lookup_2;
                            value_11 = arg_1;
                            value_2 = value_8;
                            if (value_8) {
                                value_3 = 0;
                                value_4 = 0;
                                value_12 = 0;
                                do {
                                    value_5 = value_9;
                                    if (*(uint32 *)(value_9 + value_3 + 48)) {
                                        if (AT(uint64, value_9, value_3)) {
                                            if (*(uint64 *)(value_9 + value_3 + 8)) {
                                                value_6 = *(uint64 *)(value_9 + value_3 + 32);
                                                if (value_6 > 0) {
                                                    submit_item_event(call_game_item_lookup_3, 0x7C407083u, value_6, value_9 + value_3,
                                                                      -1131150392);
                                                    value_12 += *(uint64 *)(value_5 + value_3 + 32);
                                                    value_2 = value_8;
                                                }
                                            }
                                        }
                                    }
                                    ++value_4;
                                    value_3 += 56;
                                } while (value_4 < value_2);
                            } else {
                                value_12 = 0;
                            }
                            if (apply_item_to_target(valid_inventory_owner_3, call_game_item_lookup_3, 1)) {
                                *pointer_2 = value_12;
                                value_1 = 0;
                            } else {
                                value_1 = 5 - (value_12 == 0);
                            }
                        }
                    }
                    free_item_request_buffer(buffer_1);
                }
            }
        }
    }
    if (get_item_log_callback()) {
        measure_text_length_import();
        value_7 = (void (*)(uint8 *, int64, double))get_item_log_callback();
        value_7(buffer_1, 160, amount_1);
    }
    return value_1;
}

// Stores the 56-byte table of functions used for the phone.
int64 set_phone_game_functions(int64 arg_1, int64 arg_2) {
    int64 result;
    int128 wide_1, wide_2;

    result = AT(uint64, arg_1, 48);
    game_objects_long_22b380 = result;
    wide_1 = *(uint128 *)arg_1;
    wide_2 = AT(uint128, arg_1, 16);
    game_objects_block_22b370 = AT(uint128, arg_1, 32);
    game_objects_block_22b360 = wide_2;
    game_objects_block_22b350 = wide_1;
    game_objects_long_22b388 = arg_2;
    return result;
}

// Installs the phone hooks if needed and adds an app with an id to the list.
char add_phone_app(int arg_1, int64 arg_2) {
    char result, value_2;
    uint32 value_1;
    int64 value_3, value_4, value_5;

    result = 0;
    if (arg_1 && *((uint64 *)&game_objects_block_22b350 + 1)) {
        if (!game_objects_byte_22bae3) {
            if (!(uint8)add_hook_listener(0x635B9DBEC306DF1DLL, inside_2f2b0)) {
                game_objects_byte_22bae3 = 0;
                return 0;
            }
            game_objects_byte_22bae3 = add_hook_listener(0xD8086C86FDC8EFCLL, inside_30680);
            if (!game_objects_byte_22bae3)
                return 0;
        }
        value_1 = 0;
        do {
            value_2 = game_objects_byte_22bae4;
            game_objects_byte_22bae4 = 1;
            if (value_1 > 0xFFFE)
                break;
            ++value_1;
        } while ((value_2 & 1) != 0);
        if ((value_2 & 1) != 0)
            return 0;
        value_3 = game_objects_int_22b390;
        if (game_objects_int_22b390 <= 0) {
        LABEL_17:
            ++game_objects_int_22b390;
            value_5 = 8 * value_3;
            game_objects_int_22b3a0[value_5] = arg_1;
            *(uint64 *)&game_objects_int_22b3a0[value_5 + 2] = arg_2;
            game_objects_int_22b3a0[value_5 + 4] = 0;
            LOW16(game_objects_int_22b3a0[value_5 + 5]) = 0;
            game_objects_int_22b3a0[value_5 + 6] = 0;
        LABEL_20:
            result = 1;
        } else {
            value_4 = 0;
            do {
                if (game_objects_int_22b3a0[value_4] == arg_1) {
                    *(uint64 *)&game_objects_int_22b3a0[value_4 + 2] = arg_2;
                    goto LABEL_20;
                }
                value_4 += 8;
            } while (8LL * (uint32)game_objects_int_22b390 != value_4);
            if (game_objects_int_22b390 != 14)
                goto LABEL_17;
            result = 0;
        }
        game_objects_byte_22bae4 = 0;
    }
    return result;
}

// Sets a value for the app with the given id under a lock.
char set_phone_app_value(int arg_1, int arg_2) {
    uint32 value_1;
    char value_2, result;
    bool value_3;
    uint64 value_4;
    int *pointer_1;

    value_1 = 0;
    do {
        value_2 = game_objects_byte_22bae4;
        game_objects_byte_22bae4 = 1;
        value_3 = (value_2 & 1) == 0;
        if (value_1 > 0xFFFE)
            break;
        ++value_1;
    } while (!value_3);
    if (value_3 && game_objects_int_22b390 > 0) {
        pointer_1 = &game_objects_int_22b3a0;
        value_4 = 0;
        while (*pointer_1 != arg_1) {
            ++value_4;
            pointer_1 += 8;
            if (value_4 >= (uint32)game_objects_int_22b390)
                goto LABEL_9;
        }
        pointer_1[6] = arg_2;
        result = 1;
        goto LABEL_12;
    }
LABEL_9:
    result = 0;
    if (value_3)
    LABEL_12:
        game_objects_byte_22bae4 = 0;
    return result;
}

// Sets a flag for the app with the given id under a lock.
char set_phone_app_flag(int arg_1, char arg_2) {
    uint32 value_1;
    char value_2, result;
    bool value_3;
    uint64 value_4;
    char *text_1;

    value_1 = 0;
    do {
        value_2 = game_objects_byte_22bae4;
        game_objects_byte_22bae4 = 1;
        value_3 = (value_2 & 1) == 0;
        if (value_1 > 0xFFFE)
            break;
        ++value_1;
    } while (!value_3);
    if (value_3 && game_objects_int_22b390 > 0) {
        text_1 = &game_objects_byte_22b3b5;
        value_4 = 0;
        while (*(uint32 *)(text_1 - 21) != arg_1) {
            ++value_4;
            text_1 += 32;
            if (value_4 >= (uint32)game_objects_int_22b390)
                goto LABEL_9;
        }
        result = 1;
        if (*(text_1 - 1) != arg_2) {
            *(text_1 - 1) = arg_2;
            *text_1 = 1;
            game_objects_int_22b560 = 3600;
        }
        goto LABEL_13;
    }
LABEL_9:
    result = 0;
    if (value_3)
    LABEL_13:
        game_objects_byte_22bae4 = 0;
    return result;
}

extern _UNKNOWN inside_2e8e6;

// Checks the number before copying phone entries. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 export_set_phone_texts(int64 arg_1, int arg_2) {
    int64 result;

    if (arg_2 < 0 || !*((uint64 *)&game_objects_block_22b350 + 1))
        continue_at(inside_2e8e6);
    copy_phone_text_entry(arg_1, arg_2);
    return result;
}

// Stores 16-byte values of an app entry under a lock after installing hooks.
void copy_phone_text_entry(int64 arg_1, int arg_2) {
    uint32 value_1;
    char value_2, value_3;
    int64 value_4, value_5, value_6;

    if (game_objects_byte_22bae3)
        goto LABEL_2;
    if (!(uint8)add_hook_listener(0x635B9DBEC306DF1DLL, inside_2f2b0)) {
        game_objects_byte_22bae3 = 0;
        return;
    }
    game_objects_byte_22bae3 = add_hook_listener(0xD8086C86FDC8EFCLL, inside_30680);
    if (game_objects_byte_22bae3) {
    LABEL_2:
        value_1 = 0;
        do {
            value_2 = game_objects_byte_22bae4;
            game_objects_byte_22bae4 = 1;
            if (value_1 > 0xFFFE)
                break;
            ++value_1;
        } while ((value_2 & 1) != 0);
        if ((value_2 & 1) == 0) {
            if (arg_2 >= game_objects_int_22b564)
                arg_2 = game_objects_int_22b564;
            if (arg_2 > 0) {
                value_3 = arg_2;
                if (arg_2 == 1) {
                    value_4 = 0;
                } else {
                    value_5 = arg_2 & 0x7FFFFFFE;
                    value_6 = 1;
                    value_4 = 0;
                    do {
                        *(uint128 *)(arg_1 + value_6 * 16 - 16) = game_objects_data_22b570[value_6 - 1];
                        *(uint128 *)(arg_1 + value_6 * 16) = game_objects_data_22b570[value_6];
                        value_4 += 2;
                        value_6 += 2;
                    } while (value_5 != value_4);
                }
                if ((value_3 & 1) != 0)
                    *(uint128 *)(arg_1 + 16 * value_4) = game_objects_data_22b570[value_4];
            }
            game_objects_byte_22bae4 = 0;
        }
    }
}

// Removes the app with an id from the list and closes the gap.
char remove_phone_app(int arg_1) {
    uint32 value_1, value_6;
    char value_2, result;
    int value_3, value_4;
    int64 value_5;
    int128 wide_1;

    value_1 = 0;
    do {
        value_2 = game_objects_byte_22bae4;
        game_objects_byte_22bae4 = 1;
        if (value_1 > 0xFFFE)
            break;
        ++value_1;
    } while ((value_2 & 1) != 0);
    if ((value_2 & 1) != 0)
        return 0;
    value_3 = game_objects_int_22b390;
    if (game_objects_int_22b390 <= 0) {
    LABEL_10:
        result = 0;
    } else {
        value_4 = 1;
        value_5 = 0;
        while (game_objects_int_22b3a0[value_5] != arg_1) {
            value_5 += 8;
            ++value_4;
            if (8LL * (uint32)game_objects_int_22b390 == value_5)
                goto LABEL_10;
        }
        value_6 = game_objects_int_22b390 - 1;
        if (value_4 < game_objects_int_22b390) {
            do {
                wide_1 = *(uint128 *)&game_objects_int_22b3a0[value_5 + 8];
                *(uint128 *)&game_objects_int_22b3a0[value_5 + 4] = *(uint128 *)&game_objects_int_22b3a0[value_5 + 12];
                *(uint128 *)&game_objects_int_22b3a0[value_5] = wide_1;
                value_5 += 8;
            } while (8LL * value_6 != value_5);
        }
        game_objects_int_22b390 = value_3 - 1;
        result = 1;
    }
    game_objects_byte_22bae4 = 0;
    return result;
}

// Returns the stored value of the app with an id, or -1.
int64 get_phone_app_value(int arg_1) {
    uint32 value_1;
    char value_2;
    int64 result, value_3;

    value_1 = 0;
    do {
        value_2 = game_objects_byte_22bae4;
        game_objects_byte_22bae4 = 1;
        if (value_1 > 0xFFFE)
            break;
        ++value_1;
    } while ((value_2 & 1) != 0);
    result = 0xFFFFFFFFLL;
    if ((value_2 & 1) == 0) {
        if (game_objects_int_22b390 > 0) {
            value_3 = 0;
            while (game_objects_int_22b3a0[value_3] != arg_1) {
                value_3 += 8;
                if (8LL * (uint32)game_objects_int_22b390 == value_3)
                    goto LABEL_11;
            }
            result = (uint32)game_objects_int_22b3a0[value_3 + 4];
        }
    LABEL_11:
        game_objects_byte_22bae4 = 0;
    }
    return result;
}

extern _UNKNOWN inside_2eb35;

// Checks the count before listing phone apps. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
int64 export_list_phone_apps(int64 arg_1, int64 arg_2, int arg_3) {
    if (arg_3 < 0 || !*((uint64 *)&game_objects_block_22b350 + 1))
        continue_at(inside_2eb35);
    return copy_phone_app_list(arg_1, arg_2, arg_3);
}

// Copies app ids and values of up to the given count.
int64 copy_phone_app_list(int64 arg_1, int64 arg_2, int arg_3) {
    uint32 value_1;
    char value_2, value_3;
    int64 result, value_4, value_6;
    int value_5;

    if (!game_objects_byte_22bae3) {
        value_5 = arg_3;
        if (!(uint8)add_hook_listener(0x635B9DBEC306DF1DLL, inside_2f2b0)) {
            game_objects_byte_22bae3 = 0;
            return 0xFFFFFFFFLL;
        }
        game_objects_byte_22bae3 = add_hook_listener(0xD8086C86FDC8EFCLL, inside_30680);
        result = 0xFFFFFFFFLL;
        arg_3 = value_5;
        if (!game_objects_byte_22bae3)
            return result;
    }
    value_1 = 0;
    do {
        value_2 = game_objects_byte_22bae4;
        game_objects_byte_22bae4 = 1;
        if (value_1 > 0xFFFE)
            break;
        ++value_1;
    } while ((value_2 & 1) != 0);
    if ((value_2 & 1) == 0) {
        result = (uint32)game_objects_int_22b770;
        if (arg_3 >= game_objects_int_22b770)
            arg_3 = game_objects_int_22b770;
        if (arg_3 > 0) {
            value_3 = arg_3;
            if (arg_3 == 1) {
                value_4 = 0;
            } else {
                value_6 = arg_3 & 0x7FFFFFFE;
                value_4 = 0;
                do {
                    if (arg_1)
                        *(uint32 *)(arg_1 + 4 * value_4) = game_objects_data_22b780[value_4];
                    if (arg_2)
                        *(uint32 *)(arg_2 + 4 * value_4) = game_objects_data_22b880[value_4];
                    if (arg_1)
                        *(uint32 *)(arg_1 + 4 * value_4 + 4) = game_objects_data_22b780[value_4 + 1];
                    if (arg_2)
                        *(uint32 *)(arg_2 + 4 * value_4 + 4) = game_objects_data_22b880[value_4 + 1];
                    value_4 += 2;
                } while (value_6 != value_4);
            }
            if ((value_3 & 1) != 0) {
                if (arg_1)
                    *(uint32 *)(arg_1 + 4 * value_4) = game_objects_data_22b780[value_4];
                if (arg_2)
                    *(uint32 *)(arg_2 + 4 * value_4) = game_objects_data_22b880[value_4];
            }
        }
        game_objects_byte_22bae4 = 0;
    }
    return result;
}

extern _UNKNOWN inside_2ec22;

// Returns early when the phone functions are missing. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 export_get_focused_app(void) {
    if (!*((uint64 *)&game_objects_block_22b350 + 1))
        continue_at(inside_2ec22);
    return get_phone_focused_app();
}

// Installs the hooks if needed and returns the focused app value.
int64 get_phone_focused_app(void) {
    int64 result;

    if (game_objects_byte_22bae3)
        return (uint32)game_objects_int_22b980;
    if ((uint8)add_hook_listener(0x635B9DBEC306DF1DLL, inside_2f2b0)) {
        game_objects_byte_22bae3 = add_hook_listener(0xD8086C86FDC8EFCLL, inside_30680);
        result = 0xFFFFFFFFLL;
        if (game_objects_byte_22bae3)
            return (uint32)game_objects_int_22b980;
    } else {
        game_objects_byte_22bae3 = 0;
        return 0xFFFFFFFFLL;
    }
    return result;
}

extern _UNKNOWN inside_2ec9c;

// Returns early when the phone functions are missing. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 export_get_phone_item(void) {
    if (!*((uint64 *)&game_objects_block_22b350 + 1))
        continue_at(inside_2ec9c);
    return get_phone_item_index();
}

// Installs the hooks if needed and returns a second phone value.
int64 get_phone_item_index(void) {
    int64 result;

    if (game_objects_byte_22bae3)
        return (uint32)game_objects_int_22b984;
    if ((uint8)add_hook_listener(0x635B9DBEC306DF1DLL, inside_2f2b0)) {
        game_objects_byte_22bae3 = add_hook_listener(0xD8086C86FDC8EFCLL, inside_30680);
        result = 0;
        if (game_objects_byte_22bae3)
            return (uint32)game_objects_int_22b984;
    } else {
        game_objects_byte_22bae3 = 0;
        return 0;
    }
    return result;
}

extern _UNKNOWN inside_2ed0c;

// Returns early when the phone functions are missing. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 export_get_phone_home_state(void) {
    if (!*((uint64 *)&game_objects_block_22b350 + 1))
        continue_at(inside_2ed0c);
    return get_phone_home_state();
}

// Installs the hooks if needed and returns the third phone value.
int64 get_phone_home_state(void) {
    int64 result;

    if (game_objects_byte_22bae3)
        return (uint32)game_objects_int_22b988;
    if ((uint8)add_hook_listener(0x635B9DBEC306DF1DLL, inside_2f2b0)) {
        game_objects_byte_22bae3 = add_hook_listener(0xD8086C86FDC8EFCLL, inside_30680);
        result = 0;
        if (game_objects_byte_22bae3)
            return (uint32)game_objects_int_22b988;
    } else {
        game_objects_byte_22bae3 = 0;
        return 0;
    }
    return result;
}

extern _UNKNOWN inside_2ed7c;

// Returns early when the phone functions are missing. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 export_get_phone_open_state(void) {
    if (!*((uint64 *)&game_objects_block_22b350 + 1))
        continue_at(inside_2ed7c);
    return get_phone_open_state();
}

// Installs the hooks if needed and returns the fourth phone value.
int64 get_phone_open_state(void) {
    int64 result;

    if (game_objects_byte_22bae3)
        return (uint32)game_objects_int_22b98c;
    if ((uint8)add_hook_listener(0x635B9DBEC306DF1DLL, inside_2f2b0)) {
        game_objects_byte_22bae3 = add_hook_listener(0xD8086C86FDC8EFCLL, inside_30680);
        result = 0;
        if (game_objects_byte_22bae3)
            return (uint32)game_objects_int_22b98c;
    } else {
        game_objects_byte_22bae3 = 0;
        return 0;
    }
    return result;
}

// Copies an app's name into a buffer without cutting a UTF-8 character.
int64 copy_phone_app_name(int arg_1, int64 arg_2, int arg_3) {
    uint32 value_1, value_2, value_5;
    char value_3, value_9, value_12;
    bool value_4;
    int64 value_6, value_7, value_8, value_10, value_11;
    uint8 *pointer_1;

    value_1 = 0;
    if (arg_1 && arg_2 && arg_3 >= 2 && game_objects_long_22b380) {
        value_2 = 0;
        do {
            value_3 = game_objects_byte_22bae4;
            game_objects_byte_22bae4 = 1;
            value_4 = (value_3 & 1) == 0;
            if (value_2 > 0xFFFE)
                break;
            ++value_2;
        } while (!value_4);
        value_5 = 0;
        if (value_4 && game_objects_int_22b770 > 0) {
            if (game_objects_int_22b770 == 1) {
                value_6 = 0;
                value_5 = 0;
            } else {
                value_6 = 0;
                value_5 = 0;
                do {
                    if (game_objects_data_22b780[value_6] == arg_1)
                        value_5 = game_objects_data_22b990[value_6];
                    if (game_objects_data_22b780[value_6 + 1] == arg_1)
                        value_5 = game_objects_data_22b990[value_6 + 1];
                    value_6 += 2;
                } while ((game_objects_int_22b770 & 0x7FFFFFFE) != value_6);
            }
            if ((game_objects_int_22b770 & 1) != 0 && game_objects_data_22b780[value_6] == arg_1)
                value_5 = game_objects_data_22b990[value_6];
        }
        if (value_4)
            game_objects_byte_22bae4 = 0;
        if (!value_5)
            return 0;
        value_1 = 0;
        pointer_1 = (uint8 *)((long (*)())game_objects_long_22b380)(value_5, 0);
        if (!pointer_1)
            return value_1;
        if (!*pointer_1)
            return 0;
        value_7 = (uint32)(arg_3 - 1);
        value_8 = 0;
        while (1) {
            value_9 = pointer_1[value_8];
            if (!value_9)
                break;
            *(uint8 *)(arg_2 + value_8++) = value_9;
            if (value_7 == value_8)
                goto LABEL_32;
        }
        LOW32(value_7) = value_8;
    LABEL_32:
        value_10 = (int)value_7;
        do {
            value_11 = value_10 - 1;
            LOW8(value_1) = value_10 > 0;
            if (value_10 <= 0)
                break;
            value_12 = pointer_1[value_10--] & 0xC0;
        } while (value_12 == (char)0x80);
        *(uint8 *)(arg_2 + value_11 + 1) = 0;
    }
    return value_1;
}

// Tells whether the phone was seen open recently.
bool is_phone_open(void) {
    if (!*((uint64 *)&game_objects_block_22b350 + 1))
        return 0;
    if (game_objects_byte_22bae3)
        goto LABEL_3;
    if ((uint8)add_hook_listener(0x635B9DBEC306DF1DLL, inside_2f2b0)) {
        game_objects_byte_22bae3 = add_hook_listener(0xD8086C86FDC8EFCLL, inside_30680);
        if (game_objects_byte_22bae3) {
        LABEL_3:
            if ((game_objects_byte_22ba90 & 1) != 0)
                return (uint32)game_objects_int_1be990 < 0x14;
        }
    } else {
        game_objects_byte_22bae3 = 0;
    }
    return 0;
}

// Detects phone open, close and selection and queues events for the mods.
int64 update_phone_events(void) {
    int value_1;
    uint32 value_2;
    char value_3, value_4, value_5, value_6;
    int64 result;
    char *text_1;

    value_1 = game_objects_int_22b560;
    if (game_objects_int_22b560) {
        --game_objects_int_22b560;
        if (value_1 == 1) {
            value_2 = 0;
            do {
                value_3 = game_objects_byte_22bae4;
                game_objects_byte_22bae4 = 1;
                if (value_2 > 0xFFFE)
                    break;
                ++value_2;
            } while ((value_3 & 1) != 0);
            game_objects_byte_22b3b5 = 0;
            game_objects_byte_22b3d5 = 0;
            game_objects_byte_22b3f5 = 0;
            game_objects_byte_22b415 = 0;
            game_objects_byte_22b435 = 0;
            game_objects_byte_22b455 = 0;
            game_objects_byte_22b475 = 0;
            game_objects_byte_22b495 = 0;
            game_objects_byte_22b4b5 = 0;
            game_objects_byte_22b4d5 = 0;
            game_objects_byte_22b4f5 = 0;
            game_objects_byte_22b515 = 0;
            game_objects_byte_22b535 = 0;
            game_objects_byte_22b555 = 0;
            if ((value_3 & 1) == 0)
                game_objects_byte_22bae4 = 0;
        }
    }
    if ((uint32)game_objects_int_1be990 <= 0x13 && (uint32)(atomic_fetch_add(&game_objects_int_1be990, 1u) - 19) <= 0xFFFFFFEB)
        game_objects_byte_22ba90 = 0;
    if ((game_objects_byte_22ba91 & 1) != 0 && (uint32)(atomic_fetch_add(&game_objects_int_22ba94, 1u) - 9) <= 0xFFFFFFF5) {
        game_objects_byte_22ba91 = 0;
        game_objects_byte_22ba90 = 0;
    }
    value_4 = (game_objects_byte_22ba90 & 1) != 0 && (uint32)game_objects_int_1be990 < 0x14;
    value_5 = game_objects_byte_22ba98;
    if (game_objects_byte_22ba98 != value_4 && game_objects_long_22b388) {
        text_1 = aPhoneClosed;
        if (value_4)
            text_1 = aPhoneOpen;
        game_objects_long_22b388(text_1);
        value_5 = game_objects_byte_22ba98;
    }
    if (!value_4 && value_5)
        game_objects_int_22b98c = 0;
    game_objects_byte_22ba98 = value_4;
    result = (uint8)game_objects_byte_22ba99;
    game_objects_byte_22ba99 = 0;
    if ((result & 1) != 0) {
        measure_text_length_import();
        LOW8(result) = queue_named_event((uint8 *)aPhoneSelect, &value_6);
    }
    return result;
}

// Copies the phone counters into the caller's record.
int64 get_phone_statistics(int64 arg_1) {
    int64 result;

    result = arg_1;
    AT(uint64, arg_1, 32) = game_objects_long_22bac8;
    AT(uint128, arg_1, 16) = game_objects_block_22bab8;
    *(uint128 *)arg_1 = game_objects_block_22baa8;
    return result;
}

// Clears the phone functions, app list and state.
void reset_phone_apps(void) {
    game_objects_block_22b370 = 0;
    game_objects_block_22b360 = 0;
    game_objects_block_22b350 = 0;
    game_objects_long_22b380 = 0;
    game_objects_long_22b388 = 0;
    game_objects_block_22baa8 = 0;
    game_objects_block_22bab8 = 0;
    game_objects_long_22bac8 = 0;
    game_objects_int_22b564 = 0;
    game_objects_int_22b770 = 0;
    game_objects_int_22b390 = 0;
    game_objects_int_22b560 = 0;
    game_objects_long_22bad0 = 0;
    game_objects_long_22bad8 = 0;
    game_objects_byte_22ba98 = 0;
    game_objects_byte_22baa4 = 0;
    game_objects_byte_22ba99 = 0;
    game_objects_byte_22ba91 = 0;
    game_objects_byte_22ba90 = 0;
    game_objects_byte_22bae0 = 0;
    game_objects_byte_22bae1 = 0;
    game_objects_byte_22bae2 = 0;
    game_objects_int_22baa0 = 0;
    game_objects_int_22ba9c = 0;
    game_objects_int_22ba94 = 0;
    game_objects_int_22b98c = 0;
    game_objects_int_22b988 = 0;
    game_objects_int_22b984 = 0;
    game_objects_int_22b980 = 0;
    game_objects_int_1be990 = 20;
    game_objects_byte_22bae3 = 0;
}

// Hooked routine that adds the mods' apps to the phone's sheet and logs problems.
int64 enlarge_phone_app_list(int64 **pointer_1, int64 arg_1) {
    int64 value_1, result, value_7, value_8, value_11, value_12, value_14, value_15, value_16, value_17, value_20, value_21, value_23,
        value_25;
    int64 value_29, value_30, value_31, value_32, value_33, value_34, value_37, value_38, value_39, value_40, value_42, value_44, value_47,
        referenced_script_object_8;
    int64 value_49, value_50, value_51, value_52, value_53, value_55, value_56, value_57, value_60, value_61, value_62, value_63, value_64,
        value_65;
    int64 value_66, value_67, value_68, value_69, value_70, value_71, value_72, value_73, value_74, value_76, value_85, value_88, value_89;
    int64 value_90, value_94, value_95, value_96, referenced_script_object_17, value_98, value_99;
    uint64 referenced_script_object, value_3, referenced_script_object_2, value_4, value_5, referenced_script_object_3, value_6, value_9,
        value_18, referenced_script_object_4, referenced_script_object_5, value_35, i, value_36;
    uint64 j, value_41, referenced_script_object_6, referenced_script_object_7, value_45, value_46, value_48, value_54,
        referenced_script_object_9, referenced_script_object_10, referenced_script_object_11, value_75, referenced_script_object_13,
        value_81;
    uint64 value_91, referenced_script_object_15, referenced_script_object_16, value_97;
    char value_2, value_27, value_80;
    int value_10, value_13, value_24, value_26, value_28, value_59, value_82, value_84, value_86, value_92;
    int value_93;
    bool value_19;
    int128 wide_1, referenced_script_object_14, wide_2, wide_3;
    uint32 value_22, value_43, value_58, value_77, value_78, value_79, value_83;
    uint8 value_87;
    int *pointer_2;
    uint64 *pointer_3;
    int *pointer_4;
    uint8 *pointer_5;
    int64 **pointer_6;
    char *text_1;
    char *text_2;
    char *text_3;
    int64 **pointer_7;
    uint64 *pointer_8;
    uint64 *referenced_script_object_12;
    uint32 buffer_1[193];
    uint8 buffer_2[24];
    int64 **pointer_9;
    int128 *pointer_10;
    uint64 *pointer_11;

    // Never set in the original either: leftovers of the registers.
    value_50 = 0;
    value_51 = 0;
    value_52 = 0;
    value_53 = 0;
    value_1 = arg_1;
    LOW8(result) = is_address_in_script_heap(**pointer_1, 8);
    if ((uint8)result) {
        referenced_script_object = **pointer_1;
        result = 0;
        do {
            value_2 = game_objects_byte_22bae4;
            game_objects_byte_22bae4 = 1;
            if ((uint32)result > 0xFFFE)
                break;
            result = (uint32)(result + 1);
        } while ((value_2 & 1) != 0);
        if ((value_2 & 1) == 0) {
            pointer_9 = pointer_1;
            *(uint64 *)&game_objects_block_22baa8 = game_objects_block_22baa8 + 1;
            LOW8(result) = is_address_in_script_heap(referenced_script_object, 8);
            if (!(uint8)result)
                goto LABEL_23;
            value_3 = referenced_script_object & 0xFFFFFFFFFFFFC000LL;
            referenced_script_object_2 = referenced_script_object - 256;
            if ((referenced_script_object & 0x3F00) == 0)
                referenced_script_object_2 = referenced_script_object & 0xFFFFFFFFFFFFC000LL;
            value_4 = referenced_script_object + 256;
            if (referenced_script_object_2 > value_4)
                goto LABEL_23;
            value_5 = value_3 + 0x4000;
            if (referenced_script_object_2 >= value_5)
                goto LABEL_23;
            while (1) {
                referenced_script_object_16 = referenced_script_object_2;
                LOW8(result) = is_address_in_script_heap(referenced_script_object_2, 8);
                if ((uint8)result) {
                    memcpy_import();
                    referenced_script_object_3 = referenced_script_object_14;
                    memcpy_import();
                    result = referenced_script_object_14;
                    if ((int64)referenced_script_object_14 - 1 < referenced_script_object_3 &&
                        referenced_script_object_3 - (uint64)referenced_script_object_14 <= 0x1FFFFF) {
                        LOW8(result) = read_phone_app_array(referenced_script_object_3, &referenced_script_object_12);
                        if ((uint8)result)
                            break;
                    }
                    if (game_objects_int_22b560) {
                        if (game_objects_long_22bad0) {
                            LOW8(result) = is_address_in_script_heap(referenced_script_object_3, 8);
                            if ((uint8)result) {
                                memcpy_import();
                                result = referenced_script_object_14 & 0xFFFFFFFFFFFFFFLL;
                                if ((referenced_script_object_14 & 0xFFFFFFFFFFFFFFLL) == game_objects_long_22bad0) {
                                    LOW8(result) = read_phone_app_array(referenced_script_object_3, &referenced_script_object_12);
                                    if ((uint8)result) {
                                        if (value_80)
                                            break;
                                    }
                                }
                            }
                        }
                    }
                }
                referenced_script_object_2 = referenced_script_object_16 + 8;
                if (referenced_script_object_16 + 8 > value_4 || referenced_script_object_2 >= value_5)
                    goto LABEL_23;
            }
            value_6 = referenced_script_object_16;
            if (!referenced_script_object_16) {
            LABEL_23:
                game_objects_byte_22bae4 = 0;
                return result;
            }
            ++*((uint64 *)&game_objects_block_22baa8 + 1);
            if (!game_objects_byte_22bae1 && game_objects_long_22b388)
                game_objects_long_22b388(aPhoneFoundTheL);
            game_objects_byte_22bae1 = 1;
            value_96 = arg_1;
            if (value_80 || value_79 == -1526810889) {
                game_objects_int_22b770 = 0;
                value_7 = value_77;
                pointer_11 = referenced_script_object_12;
                value_8 = (int64)referenced_script_object_12;
                if (value_77) {
                    value_9 = (uint32)game_objects_int_22b390;
                    value_10 = game_objects_int_22b3a0[0];
                    value_11 = (uint32)game_objects_int_22b390 - 1LL;
                    value_12 = 0;
                    value_8 = (int64)pointer_11;
                    value_13 = 0;
                    do {
                        value_17 = (uint32)buffer_1[value_12];
                        if ((int)value_9 > 0) {
                            if (value_10 == (uint32)value_17)
                                goto LABEL_34;
                            pointer_2 = &game_objects_int_22b3c0;
                            value_18 = 0;
                            while (value_11 != value_18) {
                                ++value_18;
                                value_19 = *pointer_2 == (uint32)value_17;
                                pointer_2 += 8;
                                if (value_19) {
                                    if (value_18 >= value_9)
                                        break;
                                    goto LABEL_34;
                                }
                            }
                        }
                        value_14 = value_13;
                        game_objects_data_22b780[value_13] = value_17;
                        value_15 = 31 * value_8;
                        value_16 = (uint32)buffer_1[value_12 + 64];
                        game_objects_data_22b990[value_13++] = buffer_1[value_12 + 128];
                        game_objects_int_22b770 = value_13;
                        game_objects_data_22b880[value_14] = value_16;
                        value_8 = value_17 + value_15 + (value_16 << 32);
                    LABEL_34:
                        ++value_12;
                    } while (value_12 != value_7);
                }
                value_1 = value_96;
                value_6 = referenced_script_object_16;
                if (value_8 != game_objects_long_22bad8) {
                    game_objects_long_22bad8 = value_8;
                    atomic_increment(&game_objects_int_22b980);
                }
            }
            game_objects_byte_22ba90 = 1;
            game_objects_byte_22ba91 = 0;
            memcpy_import();
            game_objects_long_22bad0 = referenced_script_object_14 & 0xFFFFFFFFFFFFFFLL;
            if (is_address_in_script_heap(value_6 + 8, 8)) {
                memcpy_import();
                if (is_address_in_script_heap(referenced_script_object_14, 24)) {
                    memcpy_import();
                    wide_1 = referenced_script_object_14;
                    value_21 = *(uint32 *)buffer_2;
                    if (is_address_in_script_heap(*((uint64 *)&referenced_script_object_14 + 1), 40)) {
                        memcpy_import();
                        if ((referenced_script_object_14 & 0xFFFFFFFFFFFFFFLL) == (uint64)game_objects_block_22b370 &&
                            *(uint32 *)buffer_2 == 8 && (wide_1 & 7) == 0 &&
                            ((uint64)wide_1 & 0xFFFFFFFFFFFFFFLL) - 0x10000 < 0x7FFFFFFF0000LL) {
                            value_22 = DWORD2(referenced_script_object_14);
                            memcpy_import();
                            if ((uint64)referenced_script_object_14 == 0x55DF1EBC096FA077LL && (uint32)value_21 <= 0x20 &&
                                (uint32)value_21 <= value_22) {
                                value_98 = value_21;
                                if ((uint32)value_21) {
                                    referenced_script_object_17 = 8 * value_98;
                                    value_23 = 0;
                                    while (is_address_in_script_heap(value_23 + *((uint64 *)&wide_1 + 1) + 40LL, 8)) {
                                        memcpy_import();
                                        if (!is_address_in_script_heap(referenced_script_object_13, 16))
                                            break;
                                        memcpy_import();
                                        if ((referenced_script_object_13 & 7) != 0)
                                            break;
                                        if ((referenced_script_object_13 & 0xFFFFFFFFFFFFFFLL) - 0x10000 >= 0x7FFFFFFF0000LL)
                                            break;
                                        referenced_script_object_4 = value_81;
                                        memcpy_import();
                                        if (referenced_script_object_13 != 0xF01BB5A624D7087ALL)
                                            break;
                                        if (!is_address_in_script_heap(referenced_script_object_4, 56))
                                            break;
                                        memcpy_import();
                                        if ((referenced_script_object_13 & 7) != 0)
                                            break;
                                        if ((referenced_script_object_13 & 0xFFFFFFFFFFFFFFLL) - 0x10000 >= 0x7FFFFFFF0000LL)
                                            break;
                                        LOW32(pointer_11) = value_81;
                                        memcpy_import();
                                        if (referenced_script_object_13 != 0xBEC03CD7F9EF99A4LL)
                                            break;
                                        if (value_25 == 0x3656CF6A2E116706LL) {
                                            value_24 = 1;
                                        } else if (value_25 == 0x7F9823C73700F193LL) {
                                            value_24 = 2;
                                        } else {
                                            value_24 = 3 * (value_25 == 0);
                                        }
                                        *(uint32 *)&buffer_2[2 * value_23 - 16] = (uint32)pointer_11;
                                        *(uint32 *)&buffer_2[2 * value_23 - 4] = value_24;
                                        value_23 += 8;
                                        if (referenced_script_object_17 == value_23)
                                            goto LABEL_71;
                                    }
                                } else {
                                LABEL_71:
                                    memcpy_import();
                                    game_objects_int_22b564 = value_98;
                                }
                                value_1 = value_96;
                            }
                        }
                    }
                }
            }
            value_26 = game_objects_int_22b560;
            LOW32(value_99) = 0;
            value_27 = value_80;
            value_28 = game_objects_int_22b390;
            if (game_objects_int_22b560 && value_80 && game_objects_int_22b390 > 0) {
                value_98 = value_77;
                value_20 = value_74 + 8LL * value_77 + 32;
                value_97 = value_20;
                pointer_3 = 0;
                LOW8(value_20) = 1;
                pointer_4 = game_objects_int_22b3a0;
                LOW32(value_99) = 0;
                LOW8(referenced_script_object_17) = value_80;
                do {
                    value_29 = 8LL * (uint64)pointer_3;
                    if (BYTE1(game_objects_int_22b3a0[8 * (uint64)pointer_3 + 5])) {
                        pointer_11 = pointer_3;
                        pointer_5 = (char *)&game_objects_int_22b3a0[value_29 + 5] + 1;
                        referenced_script_object_5 = value_97;
                        value_30 = value_98;
                        do {
                            if (value_30-- == 0)
                                break;
                            if (buffer_1[value_30] == game_objects_int_22b3a0[value_29] &&
                                is_address_in_script_heap(referenced_script_object_5, 8)) {
                                memcpy_import();
                                if (is_address_in_script_heap(referenced_script_object_14 + 8, 8)) {
                                    memcpy_import();
                                    value_31 = referenced_script_object_14 + 24;
                                    LOW8(referenced_script_object_14) =
                                        LOW8(game_objects_int_22b3a0[value_29 + 5]) | buffer_1[value_30 + 64] & 0xFE;
                                    memcpy_import();
                                    value_32 = (int)value_99;
                                    LOW32(value_99) = value_99 + 1;
                                    *(&value_60 + value_32) = value_31;
                                    *pointer_5 = 0;
                                    break;
                                }
                            }
                            referenced_script_object_5 -= 8LL;
                        } while (*pointer_5);
                        value_26 = game_objects_int_22b560;
                        value_28 = game_objects_int_22b390;
                        value_27 = referenced_script_object_17;
                        value_20 = (uint8)referenced_script_object_17;
                        value_1 = value_96;
                        pointer_3 = pointer_11;
                        pointer_4 = game_objects_int_22b3a0;
                    }
                    if (!value_26)
                        break;
                    if (!(uint8)value_20)
                        break;
                    pointer_3 = (uint64 *)((char *)pointer_3 + 1);
                } while ((int64)pointer_3 < value_28);
            }
            value_33 = value_79;
            if (value_79 != -1526810889)
                game_objects_byte_22bae2 = 1;
            LOW32(pointer_11) = 0;
            if (value_28 && game_objects_byte_22bae2 == 1 && !value_27 && value_79 == -1526810889) {
                game_objects_byte_22bae2 = 0;
                memcpy_import();
                LOW32(pointer_11) = game_objects_int_22b390;
            }
            game_objects_byte_22bae4 = 0;
            pointer_6 = pointer_9;
            result = (uint32)value_99;
            if (value_1 && (int)value_99 > 0) {
                value_34 = value_1;
                value_35 = (uint32)value_99;
                for (i = 0; i < value_35; ++i) {
                    *(uint64 *)&wide_3 = *(&value_60 + i);
                    *(uint128 *)buffer_2 = 0;
                    referenced_script_object_14 = 0;
                    value_91 = (uint64)&wide_3;
                    pointer_10 = &referenced_script_object_14;
                    value_92 = 1;
                    value_93 = *((uint32 *)pointer_6 + 5);
                    result = ((int64 (*)())call_routine_with_context)(value_34, &value_91, value_20, value_33, pointer_3, pointer_4,
                                                                      value_60, value_61, value_62, value_63, value_64, value_65, value_66,
                                                                      value_67, value_68, value_69, value_70, value_71, value_72, value_73,
                                                                      referenced_script_object_12, value_74);
                }
            }
            if ((uint32)pointer_11) {
                referenced_script_object_17 = value_75;
                memcpy_import();
                value_36 = (uint16)referenced_script_object_14;
                result = (uint32)(uint16)referenced_script_object_14 - 8;
                if ((uint16)(referenced_script_object_14 - 8) > 0x18u)
                    goto LABEL_143;
                result = referenced_script_object_14 & 7;
                if ((referenced_script_object_14 & 7) != 0)
                    goto LABEL_143;
                result = memcpy_import();
                if ((uint16)referenced_script_object_14 != (uint16)value_36)
                    goto LABEL_143;
                result = memcpy_import();
                if ((referenced_script_object_14 & 0x40) != 0)
                    goto LABEL_143;
                value_97 = value_77;
                if (value_77) {
                    value_98 = value_74;
                    value_37 = 0;
                    while (1) {
                        value_38 = value_37;
                        LOW8(result) = is_address_in_script_heap(value_98 + 8 * value_37 + 40, 8);
                        if (!(uint8)result)
                            break;
                        memcpy_import();
                        if ((uint16)value_36 >= 9u) {
                            value_39 = referenced_script_object_14;
                            for (j = 8; j < value_36; j += 8LL) {
                                LOW8(result) = is_address_in_script_heap(value_39 + j + 8, 8);
                                if (!(uint8)result)
                                    goto LABEL_143;
                                result = memcpy_import();
                                if ((uint64)referenced_script_object_14)
                                    goto LABEL_143;
                            }
                        }
                        value_37 = value_38 + 1;
                        if (value_38 + 1 == value_97)
                            goto LABEL_115;
                    }
                LABEL_143:
                    text_2 = aTheGameSSheetD;
                    if ((char *)game_objects_long_22bac8 == aTheGameSSheetD || !game_objects_long_22b388)
                        goto LABEL_146;
                LABEL_145:
                    measure_text_length_import();
                    result = game_objects_long_22b388(&referenced_script_object_14);
                LABEL_146:
                    game_objects_long_22bac8 = (int64)text_2;
                    return result;
                }
            LABEL_115:
                value_40 = value_76;
                result = memcpy_import();
                if ((uint16)referenced_script_object_14 != 24)
                    goto LABEL_143;
                result = memcpy_import();
                if ((referenced_script_object_14 & 0x40) != 0)
                    goto LABEL_143;
                value_41 = value_97;
                wide_2 = 0;
                LOW8(result) = hold_script_object_reference(referenced_script_object_12, &wide_2);
                if (!(uint8)result) {
                    text_2 = aCouldNotHoldTh;
                    if ((char *)game_objects_long_22bac8 == aCouldNotHoldTh || !game_objects_long_22b388)
                        goto LABEL_146;
                    goto LABEL_145;
                }
                value_42 = (uint32)(24 - value_41);
                value_98 = 0;
                if ((uint32)value_41 > 0x18)
                    value_42 = 0;
                if ((uint32)value_42 >= (uint32)pointer_11)
                    value_42 = (uint32)pointer_11;
                value_90 = value_42;
                value_43 = value_42 + value_41;
                if ((int)value_42 + (int)value_41 > value_78) {
                    if (*((uint64 *)&game_objects_block_22b370 + 1)) {
                        referenced_script_object_6 =
                            (*((int64(**)(int64, uint64)) & game_objects_block_22b370 + 1))(referenced_script_object_17, value_43);
                        pointer_11 = (uint64 *)aPhoneCouldNotE;
                        if (referenced_script_object_6) {
                            value_99 = value_43;
                            if (is_address_in_script_heap(referenced_script_object_6, 8LL * value_43 + 40)) {
                                referenced_script_object_7 = get_referenced_script_object((int *)&wide_2);
                                if (read_phone_app_array(referenced_script_object_7, &referenced_script_object_14)) {
                                    if (value_82 == (uint32)value_41 && *(uint64 *)&buffer_2[8] == referenced_script_object_17 &&
                                        *(uint64 *)&buffer_2[16] == value_40) {
                                        value_44 = *((uint64 *)&referenced_script_object_14 + 1);
                                        memcpy_import();
                                        memcpy_import();
                                        pointer_11 = (uint64 *)aPhoneCouldNotE;
                                        if ((((uint64)wide_3 ^ value_91) & 0xFFFFFFFFFFFFFFLL) == 0 && DWORD2(wide_3) == value_43 &&
                                            value_86 == value_92 && value_87 == (uint8)value_93 && value_88 == value_94 &&
                                            value_89 == value_95) {
                                            value_45 = referenced_script_object_6 + 40;
                                            value_99 *= 8;
                                            value_46 = referenced_script_object_6 + 40;
                                            while (1) {
                                                memcpy_import();
                                                if (referenced_script_object_15)
                                                    break;
                                                value_46 += 8LL;
                                                value_99 -= 8;
                                                if (!value_99) {
                                                    if (value_41) {
                                                        value_47 = value_44 + 40;
                                                        value_48 = value_41;
                                                        do {
                                                            memcpy_import();
                                                            mark_script_heap_card(value_45, referenced_script_object_15);
                                                            value_47 += 8;
                                                            value_45 += 8LL;
                                                            --value_48;
                                                        } while (value_48);
                                                    }
                                                    mark_script_heap_card(referenced_script_object_14 + 8, referenced_script_object_6);
                                                    text_1 = aPhoneListEnlar;
                                                    goto LABEL_151;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        text_1 = aPhoneCouldNotE;
                    LABEL_151:
                        pointer_11 = (uint64 *)text_1;
                    }
                    if (!game_objects_byte_22bae0 && game_objects_long_22b388)
                        game_objects_long_22b388(pointer_11);
                    game_objects_byte_22bae0 = 1;
                }
                if ((uint32)value_41 > 0x17) {
                LABEL_157:
                    text_3 = 0;
                LABEL_158:
                    value_99 = (int64)text_3;
                LABEL_159:
                    referenced_script_object_8 = get_referenced_script_object((int *)&wide_2);
                    release_script_object_reference((int64 *)&wide_2);
                    if (value_99 && game_objects_long_22bac8 != value_99 && game_objects_long_22b388) {
                        measure_text_length_import();
                        game_objects_long_22b388(&referenced_script_object_14);
                    }
                    *(uint64 *)&game_objects_block_22bab8 = (uint32)value_98 + (uint64)game_objects_block_22bab8;
                    if (!(uint32)value_98)
                        referenced_script_object_8 = 0;
                    result = value_99;
                    game_objects_long_22bac8 = value_99;
                    value_49 = value_96;
                    pointer_7 = pointer_9;
                    if (value_96) {
                        if (referenced_script_object_8) {
                            LOW8(result) = is_address_in_script_heap(referenced_script_object_16, 8);
                            if ((uint8)result) {
                                result = memcpy_import();
                                if ((uint64)referenced_script_object_14 == referenced_script_object_8) {
                                    *(uint64 *)&wide_3 = referenced_script_object_16;
                                    *(uint128 *)buffer_2 = 0;
                                    referenced_script_object_14 = 0;
                                    value_91 = (uint64)&wide_3;
                                    pointer_10 = &referenced_script_object_14;
                                    value_92 = 1;
                                    value_93 = *((uint32 *)pointer_7 + 5);
                                    return ((int64 (*)())call_routine_with_context)(
                                        value_49, &value_91, value_50, value_51, value_52, value_53, value_60, value_61, value_62, value_63,
                                        value_64, value_65, value_66, value_67, value_68, value_69, value_70, value_71, value_72, value_73,
                                        referenced_script_object_12, value_74);
                                }
                            }
                        }
                    }
                    return result;
                }
                value_85 = (uint32)value_90;
                pointer_11 = &referenced_script_object_13;
                value_99 = (int64)aCouldNotCreate;
                value_98 = 0;
                while (1) {
                    value_54 = value_75;
                    value_55 = value_76;
                    value_97 = value_77;
                    value_56 = ((long (*)())game_objects_block_22b350)(value_76, 0);
                    wide_3 = 0;
                    if (!value_56 || !hold_script_object_reference(value_56, &wide_3)) {
                        text_3 = aCouldNotCreate_0;
                        goto LABEL_158;
                    }
                    value_57 = ((long (*)())game_objects_block_22b350)(value_54, 0);
                    referenced_script_object_9 = get_referenced_script_object((int *)&wide_3);
                    release_script_object_reference((int64 *)&wide_3);
                    referenced_script_object_17 = value_57;
                    if (!value_57 || !is_address_in_script_heap(referenced_script_object_17, 16) ||
                        !is_address_in_script_heap(referenced_script_object_9, 32))
                        goto LABEL_159;
                    referenced_script_object_10 = get_referenced_script_object((int *)&wide_2);
                    if (!read_phone_app_array(referenced_script_object_10, &referenced_script_object_14) ||
                        (value_58 = value_98 + value_97, (uint32)value_98 + (uint32)value_97 != value_82) ||
                        *(uint64 *)&buffer_2[8] != value_54 || *(uint64 *)&buffer_2[16] != value_55) {
                        text_3 = aTheListChanged;
                        goto LABEL_158;
                    }
                    if (value_83 <= value_58) {
                        text_3 = aNoRoomForMoreA;
                        goto LABEL_158;
                    }
                    memcpy_import();
                    pointer_8 = pointer_11;
                    memcpy_import();
                    memcpy_import();
                    memcpy_import();
                    referenced_script_object_15 = value_94 & 0xFFFFFFFFFFFFFFFELL | *((uint8 *)pointer_8 + 20);
                    memcpy_import();
                    referenced_script_object_11 = referenced_script_object_17;
                    mark_script_heap_card(referenced_script_object_17 + 8, referenced_script_object_9);
                    mark_script_heap_card(*((uint64 *)&referenced_script_object_14 + 1) + 8LL * value_58 + 40, referenced_script_object_11);
                    referenced_script_object_15 = ((uint64)(uint32)(value_84 + 1) << 32) | (uint32)(value_97 + value_98 + 1);
                    memcpy_import();
                    value_59 = *(uint32 *)pointer_8;
                    if (game_objects_int_22b3a0[0] == *(uint32 *)pointer_8) {
                        atomic_increment(&game_objects_int_22b3b0);
                        value_59 = *(uint32 *)pointer_11;
                        if (game_objects_int_22b3c0 != *(uint32 *)pointer_11)
                            goto LABEL_184;
                    } else if (game_objects_int_22b3c0 != value_59) {
                    LABEL_184:
                        if (game_objects_int_22b3e0 == value_59)
                            goto LABEL_185;
                        goto LABEL_199;
                    }
                    atomic_increment(&game_objects_int_22b3d0);
                    value_59 = *(uint32 *)pointer_11;
                    if (game_objects_int_22b3e0 == *(uint32 *)pointer_11) {
                    LABEL_185:
                        atomic_increment(&game_objects_int_22b3f0);
                        value_59 = *(uint32 *)pointer_11;
                        if (game_objects_int_22b400 != *(uint32 *)pointer_11)
                            goto LABEL_186;
                        goto LABEL_200;
                    }
                LABEL_199:
                    if (game_objects_int_22b400 != value_59) {
                    LABEL_186:
                        if (game_objects_int_22b420 == value_59)
                            goto LABEL_187;
                        goto LABEL_201;
                    }
                LABEL_200:
                    atomic_increment(&game_objects_int_22b410);
                    value_59 = *(uint32 *)pointer_11;
                    if (game_objects_int_22b420 == *(uint32 *)pointer_11) {
                    LABEL_187:
                        atomic_increment(&game_objects_int_22b430);
                        value_59 = *(uint32 *)pointer_11;
                        if (game_objects_int_22b440 != *(uint32 *)pointer_11)
                            goto LABEL_188;
                        goto LABEL_202;
                    }
                LABEL_201:
                    if (game_objects_int_22b440 != value_59) {
                    LABEL_188:
                        if (game_objects_int_22b460 == value_59)
                            goto LABEL_189;
                        goto LABEL_203;
                    }
                LABEL_202:
                    atomic_increment(&game_objects_int_22b450);
                    value_59 = *(uint32 *)pointer_11;
                    if (game_objects_int_22b460 == *(uint32 *)pointer_11) {
                    LABEL_189:
                        atomic_increment(&game_objects_int_22b470);
                        value_59 = *(uint32 *)pointer_11;
                        if (game_objects_int_22b480 != *(uint32 *)pointer_11)
                            goto LABEL_190;
                        goto LABEL_204;
                    }
                LABEL_203:
                    if (game_objects_int_22b480 != value_59) {
                    LABEL_190:
                        if (game_objects_int_22b4a0 == value_59)
                            goto LABEL_191;
                        goto LABEL_205;
                    }
                LABEL_204:
                    atomic_increment(&game_objects_int_22b490);
                    value_59 = *(uint32 *)pointer_11;
                    if (game_objects_int_22b4a0 == *(uint32 *)pointer_11) {
                    LABEL_191:
                        atomic_increment(&game_objects_int_22b4b0);
                        value_59 = *(uint32 *)pointer_11;
                        if (game_objects_int_22b4c0 != *(uint32 *)pointer_11)
                            goto LABEL_192;
                        goto LABEL_206;
                    }
                LABEL_205:
                    if (game_objects_int_22b4c0 != value_59) {
                    LABEL_192:
                        if (game_objects_int_22b4e0 == value_59)
                            goto LABEL_193;
                        goto LABEL_207;
                    }
                LABEL_206:
                    atomic_increment(&game_objects_int_22b4d0);
                    value_59 = *(uint32 *)pointer_11;
                    if (game_objects_int_22b4e0 == *(uint32 *)pointer_11) {
                    LABEL_193:
                        atomic_increment(&game_objects_int_22b4f0);
                        value_59 = *(uint32 *)pointer_11;
                        if (game_objects_int_22b500 != *(uint32 *)pointer_11)
                            goto LABEL_194;
                        goto LABEL_208;
                    }
                LABEL_207:
                    if (game_objects_int_22b500 != value_59) {
                    LABEL_194:
                        if (game_objects_int_22b520 == value_59)
                            goto LABEL_195;
                        goto LABEL_209;
                    }
                LABEL_208:
                    atomic_increment(&game_objects_int_22b510);
                    value_59 = *(uint32 *)pointer_11;
                    if (game_objects_int_22b520 == *(uint32 *)pointer_11) {
                    LABEL_195:
                        atomic_increment(&game_objects_int_22b530);
                        if (game_objects_int_22b540 == *(uint32 *)pointer_11)
                            goto LABEL_210;
                        goto LABEL_171;
                    }
                LABEL_209:
                    if (game_objects_int_22b540 == value_59)
                    LABEL_210:
                        atomic_increment(&game_objects_int_22b550);
                LABEL_171:
                    pointer_11 += 4;
                    if (value_85 == ++value_98) {
                        value_98 = value_90;
                        goto LABEL_157;
                    }
                }
            }
        }
    }
    return result;
}

// Watches messages of the phone screen and records focus, item and home.
char *track_phone_screen_message(char **pointer_1) {
    uint32 value_1, value_15;
    char value_2;
    bool value_3, value_4, value_6, value_9, value_10, value_13;
    int64 value_5, value_7, value_8, value_11;
    uint64 value_12;
    int value_14, value_16;
    char *result;
    int *pointer_2;
    int *pointer_3;

    result = *pointer_1;
    if (*(uint32 *)*pointer_1 == -1001778985) {
        game_objects_int_1be990 = 0;
        if (*pointer_1[1]) {
            if (*((uint64 *)result + 1)) {
                memcpy_import();
                memcpy_import();
                result = (char *)value_15;
                if (value_16 == -1203660660 || value_16 == -1740156697) {
                    _InterlockedIncrement64((uint64 *)&game_objects_block_22bab8 + 1);
                    if (value_16 != -1740156697) {
                        if (value_15 == -565370421) {
                            game_objects_int_22ba94 = 0;
                            game_objects_byte_22ba91 = 1;
                        }
                        game_objects_int_22b98c = 0;
                        game_objects_int_22ba9c = game_objects_int_22b984;
                        game_objects_int_22baa0 = value_15;
                        game_objects_byte_22baa4 = game_objects_int_22b988 == game_objects_int_22b984;
                        result = &game_objects_byte_22ba99;
                        goto LABEL_47;
                    }
                    value_1 = 0;
                    do {
                        value_2 = game_objects_byte_22bae4;
                        game_objects_byte_22bae4 = 1;
                        value_3 = (value_2 & 1) == 0;
                        if (value_1 > 0xFFFE)
                            break;
                        ++value_1;
                    } while (!value_3);
                    value_4 = 0;
                    if (value_3 && game_objects_int_22b770 > 0) {
                        if ((uint32)game_objects_int_22b770 >= 4) {
                            value_5 = 0;
                            value_6 = 0;
                            do {
                                value_10 = value_6;
                                value_6 = 1;
                                if (!value_10 && game_objects_data_22b780[value_5] != value_15 &&
                                    game_objects_data_22b780[value_5 + 1] != value_15 && game_objects_data_22b780[value_5 + 2] != value_15)
                                    value_6 = game_objects_data_22b780[value_5 + 3] == value_15;
                                value_5 += 4;
                            } while ((game_objects_int_22b770 & 0x7FFFFFFC) != value_5);
                        } else {
                            value_5 = 0;
                            value_6 = 0;
                        }
                        value_4 = value_6;
                        if ((game_objects_int_22b770 & 3) != 0) {
                            value_7 = value_5;
                            value_8 = 0;
                            do {
                                value_4 = 1;
                                if (!value_6)
                                    value_4 = game_objects_data_22b780[value_8 + value_7] == value_15;
                                ++value_8;
                                value_6 = value_4;
                            } while ((game_objects_int_22b770 & 3) != value_8);
                        }
                    }
                    value_9 = value_4;
                    if (!value_4) {
                        value_9 = value_4;
                        if (value_3) {
                            if (game_objects_int_22b390 <= 0) {
                                game_objects_byte_22bae4 = 0;
                                pointer_2 = &game_objects_int_22b988;
                            LABEL_43:
                                *pointer_2 = value_15;
                            LABEL_44:
                                value_14 = 0;
                                if (value_4)
                                    value_14 = value_15;
                                game_objects_int_22b98c = value_14;
                                game_objects_byte_22ba91 = 0;
                                result = &game_objects_byte_22ba90;
                            LABEL_47:
                                *result = 1;
                                return result;
                            }
                            if (game_objects_int_22b3a0 == value_15) {
                                game_objects_byte_22bae4 = 0;
                                game_objects_int_22b988 = value_15;
                            LABEL_42:
                                pointer_2 = &game_objects_int_22b984;
                                goto LABEL_43;
                            }
                            value_11 = 1;
                            pointer_3 = &game_objects_int_22b3c0;
                            do {
                                value_12 = value_11;
                                if (game_objects_int_22b390 == value_11)
                                    break;
                                ++value_11;
                                value_13 = *pointer_3 == value_15;
                                pointer_3 += 8;
                            } while (!value_13);
                            value_9 = value_12 < (uint32)game_objects_int_22b390;
                        }
                    }
                    if (value_3)
                        game_objects_byte_22bae4 = 0;
                    game_objects_int_22b988 = value_15;
                    if (!value_9)
                        goto LABEL_44;
                    goto LABEL_42;
                }
            }
        }
    }
    return result;
}

// Checks that a memory range lies within a few megabytes of the heap base. Careful: this C does not know where
// the original gets rax from; the ELF uses the exact code.
bool is_address_in_script_heap(uint64 referenced_script_object, int64 arg_1) {
    int64 value_2;
    bool result;
    uint64 value_1;

    if ((referenced_script_object & 7) != 0)
        return 0;
    memcpy_import();
    if (value_2 - 1 >= referenced_script_object || referenced_script_object - value_2 > 0x1FFFFF ||
        (value_1 = referenced_script_object + arg_1 - 1, memcpy_import(), value_2 - 1 >= value_1) ||
        (result = 1, value_1 - value_2 >= 0x200000)) {
        memcpy_import();
        result = 0;
        if (value_2 - 1 < referenced_script_object && referenced_script_object - value_2 <= 0xFFFFFF) {
            memcpy_import();
            return value_2 - 1 < referenced_script_object + arg_1 - 1 && referenced_script_object + arg_1 - 1 - value_2 < 0x1000000;
        }
    }
    return result;
}

// Validates a game array object and reads its entries into records.
char read_phone_app_array(uint64 referenced_script_object, int64 referenced_script_object_2) {
    char result;
    int64 value_1, value_4, value_5, value_6;
    uint64 value_2, value_7, referenced_script_object_3, referenced_script_object_4;
    bool value_3, value_8;
    uint32 value_9;
    int *pointer_1;

    if (!is_address_in_script_heap(referenced_script_object, 24))
        return 0;
    memcpy_import();
    if (!is_address_in_script_heap(referenced_script_object_4, 40))
        return 0;
    memcpy_import();
    result = 0;
    if ((referenced_script_object_3 & 0xFFFFFFFFFFFFFFLL) == (uint64)game_objects_block_22b370 && value_9 == 8) {
        result = 0;
        if ((uint32)referenced_script_object_4 <= 0x40 && value_9 <= (uint32)referenced_script_object_4) {
            value_1 = 0;
            memset();
            *(uint64 *)referenced_script_object_2 = referenced_script_object;
            AT(uint64, referenced_script_object_2, 8) = referenced_script_object_4;
            AT(uint32, referenced_script_object_2, 40) = value_9;
            AT(uint32, referenced_script_object_2, 44) = referenced_script_object_4;
            value_2 = referenced_script_object_4 + 40;
            while (is_address_in_script_heap(value_2 + (uint32)(8 * value_1), 8)) {
                memcpy_import();
                if (!is_address_in_script_heap(referenced_script_object_3, 16))
                    break;
                memcpy_import();
                if (!is_address_in_script_heap(referenced_script_object_4, 32))
                    break;
                memcpy_import();
                value_4 = referenced_script_object_3 & 0xFFFFFFFFFFFFFFLL;
                value_5 = referenced_script_object_3 & 0xFFFFFFFFFFFFFFLL;
                if (value_1) {
                    if (value_5 != AT(uint64, referenced_script_object_2, 24) || value_4 != AT(uint64, referenced_script_object_2, 32))
                        break;
                }
                AT(uint64, referenced_script_object_2, 24) = value_5;
                AT(uint64, referenced_script_object_2, 32) = value_4;
                AT(uint64, referenced_script_object_2, 16) = referenced_script_object_4;
                AT(uint32, referenced_script_object_2, 52) = referenced_script_object_4;
                *(uint32 *)(referenced_script_object_2 + 4 * value_1 + 60) = referenced_script_object_4;
                *(uint32 *)(referenced_script_object_2 + 4 * value_1 + 572) = HIGH32(referenced_script_object_4);
                result = 1;
                value_3 = 1;
                value_2 = referenced_script_object_4 + 40;
                if (!AT(uint8, referenced_script_object_2, 56)) {
                    if (game_objects_int_22b390 <= 0) {
                        value_3 = 0;
                    } else {
                        value_3 = 1;
                        if (game_objects_int_22b3a0[0] != (uint32)referenced_script_object_4) {
                            value_6 = 1;
                            pointer_1 = &game_objects_int_22b3c0;
                            do {
                                value_7 = value_6;
                                if (game_objects_int_22b390 == value_6)
                                    break;
                                ++value_6;
                                value_8 = *pointer_1 == (uint32)referenced_script_object_4;
                                pointer_1 += 8;
                            } while (!value_8);
                            value_3 = value_7 < (uint32)game_objects_int_22b390;
                        }
                    }
                }
                AT(uint8, referenced_script_object_2, 56) = value_3;
                if (++value_1 == value_9)
                    return result;
            }
            return 0;
        }
    }
    return result;
}

// Marks the heap card of a changed reference for the game's collector.
int64 mark_script_heap_card(uint64 arg_1, uint64 referenced_script_object) {
    int64 result, value_1;

    memcpy_import();
    memcpy_import();
    result = value_1;
    if (value_1 - 1 < referenced_script_object && referenced_script_object - value_1 <= 0x1FFFFF) {
        memcpy_import();
        result = value_1;
        if (value_1 - 1 < arg_1 && arg_1 - value_1 <= 0xFFFFFF) {
            memcpy_import();
            result = memcpy_import();
            *(uint8 *)(((arg_1 - value_1) >> 9) + value_1) = 1;
        }
    }
    return result;
}

// Exported wrapper that adds a phone app.
int64 export_add_phone_app(int64 arg_1, int64 arg_2) {
    return (uint8)add_phone_app(arg_1, arg_2);
}

// Exported wrapper that removes a phone app.
int64 export_remove_phone_app(int64 arg_1) {
    return (uint8)remove_phone_app(arg_1);
}

// Exported wrapper that returns an app's value.
int64 export_get_app_value(int64 arg_1) {
    return get_phone_app_value(arg_1);
}

// Checks arguments and lists app ids.
int64 export_get_app_ids(int64 arg_1, uint32 arg_2) {
    if (arg_1 || !arg_2)
        return export_list_phone_apps(arg_1, 0, arg_2);
    else
        return 0xFFFFFFFFLL;
}

// Checks arguments and lists app ids with values.
int64 export_app_ids_values(int64 arg_1, int64 arg_2, int arg_3) {
    if (!arg_3 || arg_1 && arg_2)
        return export_list_phone_apps(arg_1, arg_2, arg_3);
    else
        return 0xFFFFFFFFLL;
}

// Exported wrapper for the focused app.
int64 export_focused_app(void) {
    return export_get_focused_app();
}

// Exported wrapper for the phone item value.
int64 export_item_index(void) {
    return export_get_phone_item();
}

// Exported wrapper for the phone home value.
int64 export_home_state(void) {
    return export_get_phone_home_state();
}

// Exported wrapper for the phone open value.
int64 export_open_state(void) {
    return export_get_phone_open_state();
}

// Exported wrapper that copies an app's name.
int64 export_app_name(int64 arg_1, int64 arg_2, int64 arg_3) {
    return (uint8)copy_phone_app_name(arg_1, arg_2, arg_3);
}

// Exported wrapper around a phone check.
int64 export_is_phone_open(int64 arg_1) {
    return (uint8)set_phone_draw_list(arg_1);
}

// Second exported wrapper around the phone open check.
int64 export_is_phone_open_again(void) {
    install_sprite_hooks();
    return is_phone_open();
}

// Stores the 80-byte table of functions used to draw on the phone.
void set_phone_screen_functions(int128 *pointer_1, int64 arg_1) {
    int128 wide_1, wide_2, wide_3;

    block_22bb28 = pointer_1[4];
    wide_1 = *pointer_1;
    wide_2 = pointer_1[1];
    wide_3 = pointer_1[2];
    block_22bb18 = pointer_1[3];
    block_22bb08 = wide_3;
    block_22baf8 = wide_2;
    block_22bae8 = wide_1;
    long_22bb38 = arg_1;
}

// Walks the game's textures to find the phone's and returns its value.
int64 get_phone_texture_info(void) {
    int64 value_1;
    int value_2;

    value_2 = 0;
    value_1 = 0;
    enumerate_game_textures(match_phone_screen_texture, &value_1);
    return value_1;
}

// Returns the text of the last failure of the story message functions.
void *get_story_error_text(void) {
    return game_objects_pointer_1be9a8;
}

// Reads the message threads from the story scripts' memory, with error texts.
int64 list_phone_message_threads(int64 arg_1, int arg_2) {
    uint32 game_frame_count, game_frame_count_2, game_frame_count_3, game_frame_count_4, game_frame_count_5, game_frame_count_6;
    char value_1, thread_order_list, value_2, value_3;
    int64 result, value_4;
    int value_5;
    char *text_1;
    char *text_2;
    uint32 *buffer_1[2];
    uint64 buffer_2[3];
    int buffer_3[7];

    value_4 = arg_1;
    value_5 = arg_2;
    buffer_1[0] = &value_5;
    buffer_1[1] = &value_4;
    if (!get_script_heap_range(buffer_2))
        goto LABEL_36;
    game_frame_count = read_game_frame_count() - game_objects_int_22bc8c;
    buffer_3[0] = -1;
    game_objects_pointer_1be9b0 = &data_15b0c2;
    value_1 = game_objects_byte_22bc90;
    if (game_objects_byte_22bc90 && game_frame_count <= 0x752F) {
        game_frame_count_2 = game_frame_count;
        thread_order_list = 1;
        if (read_thread_order_list(buffer_1, buffer_2, buffer_3))
            goto LABEL_10;
        value_1 = game_objects_byte_22bc90;
        game_frame_count = game_frame_count_2;
    }
    if (value_1 && game_frame_count < 0x2710) {
        thread_order_list = 0;
    } else {
        locate_story_script_objects(buffer_2);
        thread_order_list = read_thread_order_list(buffer_1, buffer_2, buffer_3);
    }
LABEL_10:
    if (!is_script_heap_unchanged(buffer_2)) {
        game_objects_byte_22bc90 = 0;
        if (!get_script_heap_range(buffer_2))
            goto LABEL_36;
        game_frame_count_3 = read_game_frame_count() - game_objects_int_22bc8c;
        buffer_3[0] = -1;
        game_objects_pointer_1be9b0 = &data_15b0c2;
        value_2 = game_objects_byte_22bc90;
        if (game_objects_byte_22bc90 && game_frame_count_3 <= 0x752F) {
            game_frame_count_4 = game_frame_count_3;
            thread_order_list = 1;
            if (read_thread_order_list(buffer_1, buffer_2, buffer_3))
                goto LABEL_27;
            value_2 = game_objects_byte_22bc90;
            game_frame_count_3 = game_frame_count_4;
        }
        if (value_2 && game_frame_count_3 < 0x2710) {
            thread_order_list = 0;
        } else {
            locate_story_script_objects(buffer_2);
            thread_order_list = read_thread_order_list(buffer_1, buffer_2, buffer_3);
        }
    LABEL_27:
        if (is_script_heap_unchanged(buffer_2))
            goto LABEL_11;
        game_objects_byte_22bc90 = 0;
        if (get_script_heap_range(buffer_2)) {
            game_frame_count_5 = read_game_frame_count() - game_objects_int_22bc8c;
            buffer_3[0] = -1;
            game_objects_pointer_1be9b0 = &data_15b0c2;
            value_3 = game_objects_byte_22bc90;
            if (game_objects_byte_22bc90 && game_frame_count_5 <= 0x752F) {
                game_frame_count_6 = game_frame_count_5;
                thread_order_list = 1;
                if (read_thread_order_list(buffer_1, buffer_2, buffer_3)) {
                LABEL_39:
                    if (is_script_heap_unchanged(buffer_2))
                        goto LABEL_11;
                    game_objects_byte_22bc90 = 0;
                    text_2 = aTheGameKeepsTi;
                LABEL_37:
                    game_objects_pointer_1be9a8 = text_2;
                    return 0xFFFFFFFFLL;
                }
                value_3 = game_objects_byte_22bc90;
                game_frame_count_5 = game_frame_count_6;
            }
            if (value_3 && game_frame_count_5 < 0x2710) {
                thread_order_list = 0;
            } else {
                locate_story_script_objects(buffer_2);
                thread_order_list = read_thread_order_list(buffer_1, buffer_2, buffer_3);
            }
            goto LABEL_39;
        }
    LABEL_36:
        text_2 = aTheScriptsMemo;
        goto LABEL_37;
    }
LABEL_11:
    text_1 = aTheMessageThre;
    if (!game_objects_byte_22bc90)
        text_1 = aTheStorySScrip;
    if (thread_order_list)
        text_1 = (char *)game_objects_pointer_1be9b0;
    game_objects_pointer_1be9a8 = text_1;
    result = 0xFFFFFFFFLL;
    if (thread_order_list)
        return (uint32)buffer_3[0];
    return result;
}

// Probably: acts on one message thread in the scripts' memory given by number.
int64 mark_message_thread_read(uint32 arg_1, uint8 *pointer_1, int64 arg_2) {
    uint32 game_frame_count, game_frame_count_2, game_frame_count_3, game_frame_count_4, game_frame_count_5, game_frame_count_6, value_4;
    char value_1, clear_thread_unread_marks_2, value_2, value_3;
    int64 result;
    int value_5;
    char *text_1;
    char *text_2;
    uint8 *pointer_2;
    uint64 buffer_1[3];
    uint64 buffer_2[3];
    uint32 buffer_3[7];

    value_4 = arg_1;
    pointer_2 = pointer_1;
    value_5 = arg_2;
    buffer_1[0] = &value_4;
    buffer_1[1] = &value_5;
    buffer_1[2] = &pointer_2;
    if (!get_script_heap_range(buffer_2))
        goto LABEL_36;
    game_frame_count = read_game_frame_count() - game_objects_int_22bc8c;
    buffer_3[0] = -1;
    game_objects_pointer_1be9b0 = &data_15b0c2;
    value_1 = game_objects_byte_22bc90;
    if (game_objects_byte_22bc90 && game_frame_count <= 0x752F) {
        game_frame_count_2 = game_frame_count;
        clear_thread_unread_marks_2 = 1;
        if (clear_thread_unread_marks(buffer_1, buffer_2, buffer_3))
            goto LABEL_10;
        value_1 = game_objects_byte_22bc90;
        game_frame_count = game_frame_count_2;
    }
    if (value_1 && game_frame_count < 0x2710) {
        clear_thread_unread_marks_2 = 0;
    } else {
        locate_story_script_objects(buffer_2);
        clear_thread_unread_marks_2 = clear_thread_unread_marks(buffer_1, buffer_2, buffer_3);
    }
LABEL_10:
    if (!is_script_heap_unchanged(buffer_2)) {
        game_objects_byte_22bc90 = 0;
        if (!get_script_heap_range(buffer_2))
            goto LABEL_36;
        game_frame_count_3 = read_game_frame_count() - game_objects_int_22bc8c;
        buffer_3[0] = -1;
        game_objects_pointer_1be9b0 = &data_15b0c2;
        value_2 = game_objects_byte_22bc90;
        if (game_objects_byte_22bc90 && game_frame_count_3 <= 0x752F) {
            game_frame_count_4 = game_frame_count_3;
            clear_thread_unread_marks_2 = 1;
            if (clear_thread_unread_marks(buffer_1, buffer_2, buffer_3))
                goto LABEL_27;
            value_2 = game_objects_byte_22bc90;
            game_frame_count_3 = game_frame_count_4;
        }
        if (value_2 && game_frame_count_3 < 0x2710) {
            clear_thread_unread_marks_2 = 0;
        } else {
            locate_story_script_objects(buffer_2);
            clear_thread_unread_marks_2 = clear_thread_unread_marks(buffer_1, buffer_2, buffer_3);
        }
    LABEL_27:
        if (is_script_heap_unchanged(buffer_2))
            goto LABEL_11;
        game_objects_byte_22bc90 = 0;
        if (get_script_heap_range(buffer_2)) {
            game_frame_count_5 = read_game_frame_count() - game_objects_int_22bc8c;
            buffer_3[0] = -1;
            game_objects_pointer_1be9b0 = &data_15b0c2;
            value_3 = game_objects_byte_22bc90;
            if (game_objects_byte_22bc90 && game_frame_count_5 <= 0x752F) {
                game_frame_count_6 = game_frame_count_5;
                clear_thread_unread_marks_2 = 1;
                if (clear_thread_unread_marks(buffer_1, buffer_2, buffer_3)) {
                LABEL_39:
                    if (is_script_heap_unchanged(buffer_2))
                        goto LABEL_11;
                    game_objects_byte_22bc90 = 0;
                    text_2 = aTheGameKeepsTi;
                LABEL_37:
                    game_objects_pointer_1be9a8 = text_2;
                    return 0xFFFFFFFFLL;
                }
                value_3 = game_objects_byte_22bc90;
                game_frame_count_5 = game_frame_count_6;
            }
            if (value_3 && game_frame_count_5 < 0x2710) {
                clear_thread_unread_marks_2 = 0;
            } else {
                locate_story_script_objects(buffer_2);
                clear_thread_unread_marks_2 = clear_thread_unread_marks(buffer_1, buffer_2, buffer_3);
            }
            goto LABEL_39;
        }
    LABEL_36:
        text_2 = aTheScriptsMemo;
        goto LABEL_37;
    }
LABEL_11:
    text_1 = aTheMessageThre;
    if (!game_objects_byte_22bc90)
        text_1 = aTheStorySScrip;
    if (clear_thread_unread_marks_2)
        text_1 = (char *)game_objects_pointer_1be9b0;
    game_objects_pointer_1be9a8 = text_1;
    result = 0xFFFFFFFFLL;
    if (clear_thread_unread_marks_2)
        return buffer_3[0];
    return result;
}

// Reads the read state of a message from the scripts' memory.
int64 get_message_read_state(int arg_1) {
    int value_1, value_8, value_9;
    uint32 game_frame_count, game_frame_count_2, value_11, value_12;
    char value_2, value_5;
    int64 value_3, value_6, result, value_10;
    uint64 value_4, value_7;
    char *text_1;
    char *text_2;
    uint64 buffer_1[3];

    value_1 = 0;
    while (1) {
        if (!get_script_heap_range(buffer_1)) {
            text_1 = aTheScriptsMemo;
            goto LABEL_34;
        }
        game_frame_count = read_game_frame_count() - game_objects_int_22bc8c;
        game_objects_pointer_1be9b0 = &data_15b0c2;
        value_2 = game_objects_byte_22bc90;
        if (!game_objects_byte_22bc90 || game_frame_count > 0x752F)
            goto LABEL_14;
        if (!*((uint64 *)&game_objects_block_22bbd0 + 1)) {
            value_2 = 1;
        LABEL_14:
            if (value_2)
                goto LABEL_15;
            goto LABEL_18;
        }
        game_frame_count_2 = game_frame_count;
        if (read_script_array_header(buffer_1, *((uint64 *)&game_objects_block_22bbd0 + 1), *((int64 *)&game_objects_block_22bb60 + 1), 8u,
                                     &value_10)) {
            value_12 = -1;
            if (arg_1 && value_11) {
                value_3 = 0;
                value_4 = 0;
                while (1) {
                    memcpy_import();
                    if (value_8 == arg_1)
                        break;
                    ++value_4;
                    value_3 += 8;
                    if (value_4 >= value_11)
                        goto LABEL_28;
                }
                value_12 = value_9 & 0x7FFFFFFF;
            }
        LABEL_28:
            value_5 = 1;
            goto LABEL_30;
        }
        game_frame_count = game_frame_count_2;
        if (game_objects_byte_22bc90) {
        LABEL_15:
            if (game_frame_count < 0x2710) {
                value_5 = 0;
                value_12 = -1;
                goto LABEL_30;
            }
        }
    LABEL_18:
        locate_story_script_objects(buffer_1);
        value_12 = -1;
        if (*((uint64 *)&game_objects_block_22bbd0 + 1) &&
            read_script_array_header(buffer_1, *((uint64 *)&game_objects_block_22bbd0 + 1), *((int64 *)&game_objects_block_22bb60 + 1), 8u,
                                     &value_10)) {
            value_5 = 1;
            if (arg_1 && value_11) {
                value_6 = 0;
                value_7 = 0;
                while (1) {
                    memcpy_import();
                    if (value_8 == arg_1)
                        break;
                    ++value_7;
                    value_6 += 8;
                    if (value_7 >= value_11)
                        goto LABEL_30;
                }
                value_12 = value_9 & 0x7FFFFFFF;
            }
        } else {
            value_5 = 0;
        }
    LABEL_30:
        if (is_script_heap_unchanged(buffer_1))
            break;
        game_objects_byte_22bc90 = 0;
        if (++value_1 == 3) {
            text_1 = aTheGameKeepsTi;
        LABEL_34:
            game_objects_pointer_1be9a8 = text_1;
            return 0xFFFFFFFFLL;
        }
    }
    text_2 = aTheMessagesRea;
    if (!game_objects_byte_22bc90)
        text_2 = aTheStorySScrip;
    if (value_5)
        text_2 = (char *)game_objects_pointer_1be9b0;
    game_objects_pointer_1be9a8 = text_2;
    result = 0xFFFFFFFFLL;
    if (value_5)
        return value_12;
    return result;
}

// Reads the contacts from the story scripts' memory.
int64 list_phone_contacts(int64 arg_1, int arg_2) {
    int value_1, value_5, value_14, value_15, value_16, value_17, value_18, value_22;
    uint32 game_frame_count, value_3, value_9, value_19, value_21, value_23;
    char value_2;
    int64 value_4, value_6, value_7, value_8, value_10, value_11, value_12, value_13, result, value_20;
    uint64 i, j;
    char *text_1;
    char *text_2;
    uint64 buffer_1[3];

    value_22 = arg_2;
    value_1 = 0;
    while (1) {
        if (!get_script_heap_range(buffer_1)) {
            text_2 = aTheScriptsMemo;
            goto LABEL_53;
        }
        game_frame_count = read_game_frame_count() - game_objects_int_22bc8c;
        game_objects_pointer_1be9b0 = &data_15b0c2;
        value_2 = game_objects_byte_22bc90;
        if (!game_objects_byte_22bc90 || game_frame_count > 0x752F)
            goto LABEL_20;
        if (!(uint64)game_objects_block_22bbe0) {
            value_2 = 1;
        LABEL_20:
            if (value_2)
                goto LABEL_21;
            goto LABEL_24;
        }
        if (read_script_array_header(buffer_1, game_objects_block_22bbe0, game_objects_block_22bb70, 0x2Cu, &value_20)) {
            if (value_21) {
                value_4 = 0;
                value_5 = 0;
                for (i = 0; i < value_21; ++i) {
                    memcpy_import();
                    if (value_14) {
                        value_6 = value_19;
                        if (value_19 <= 8) {
                            if (value_5 < value_22) {
                                value_7 = 3LL * value_5;
                                *(uint32 *)(arg_1 + 8 * value_7) = value_14;
                                *(uint32 *)(arg_1 + 8 * value_7 + 4) = value_6;
                                *(uint128 *)(arg_1 + 8 * value_7 + 8) = 0;
                                if ((uint32)value_6) {
                                    *(uint32 *)(arg_1 + 24LL * value_5 + 8) = value_15;
                                    value_8 = value_6 - 1;
                                    if (value_8) {
                                        *(uint32 *)(arg_1 + 24LL * value_5 + 12) = value_16;
                                        if (value_8 != 1) {
                                            *(uint32 *)(arg_1 + 24LL * value_5 + 16) = value_17;
                                            if (value_8 != 2)
                                                *(uint32 *)(arg_1 + 24LL * value_5 + 20) = value_18;
                                        }
                                    }
                                }
                            }
                            ++value_5;
                        }
                    }
                    value_3 = value_21;
                    value_4 += 44;
                }
            } else {
                value_5 = 0;
            }
            LOW8(value_3) = 1;
            value_23 = value_3;
            goto LABEL_41;
        }
        if (game_objects_byte_22bc90) {
        LABEL_21:
            if (game_frame_count < 0x2710) {
                value_23 = 0;
                value_5 = -1;
                goto LABEL_41;
            }
        }
    LABEL_24:
        locate_story_script_objects(buffer_1);
        value_5 = -1;
        if ((uint64)game_objects_block_22bbe0) {
            LOW8(value_9) = read_script_array_header(buffer_1, game_objects_block_22bbe0, game_objects_block_22bb70, 0x2Cu, &value_20);
            value_23 = 0;
            if ((uint8)value_9) {
                LOW8(value_9) = 1;
                value_23 = value_9;
                if (value_21) {
                    value_10 = 0;
                    value_5 = 0;
                    for (j = 0; j < value_21; ++j) {
                        memcpy_import();
                        if (value_14) {
                            value_11 = value_19;
                            if (value_19 <= 8) {
                                if (value_5 < value_22) {
                                    value_12 = 3LL * value_5;
                                    *(uint32 *)(arg_1 + 8 * value_12) = value_14;
                                    *(uint32 *)(arg_1 + 8 * value_12 + 4) = value_11;
                                    *(uint128 *)(arg_1 + 8 * value_12 + 8) = 0;
                                    if ((uint32)value_11) {
                                        *(uint32 *)(arg_1 + 24LL * value_5 + 8) = value_15;
                                        value_13 = value_11 - 1;
                                        if (value_13) {
                                            *(uint32 *)(arg_1 + 24LL * value_5 + 12) = value_16;
                                            if (value_13 != 1) {
                                                *(uint32 *)(arg_1 + 24LL * value_5 + 16) = value_17;
                                                if (value_13 != 2)
                                                    *(uint32 *)(arg_1 + 24LL * value_5 + 20) = value_18;
                                            }
                                        }
                                    }
                                }
                                ++value_5;
                            }
                        }
                        value_10 += 44;
                    }
                } else {
                    value_5 = 0;
                }
            }
        } else {
            value_23 = 0;
        }
    LABEL_41:
        if (is_script_heap_unchanged(buffer_1))
            break;
        game_objects_byte_22bc90 = 0;
        if (++value_1 == 3) {
            text_2 = aTheGameKeepsTi;
        LABEL_53:
            game_objects_pointer_1be9a8 = text_2;
            return 0xFFFFFFFFLL;
        }
    }
    text_1 = aTheContactsAre;
    if (!game_objects_byte_22bc90)
        text_1 = aTheStorySScrip;
    if ((uint8)value_23)
        text_1 = (char *)game_objects_pointer_1be9b0;
    game_objects_pointer_1be9a8 = text_1;
    result = 0xFFFFFFFFLL;
    if ((uint8)value_23)
        return (uint32)value_5;
    return result;
}

// Reads the SIM entries from the story scripts' memory.
int64 list_phone_sims(int64 arg_1, int arg_2) {
    uint32 game_frame_count, game_frame_count_2, game_frame_count_3, game_frame_count_4, game_frame_count_5, game_frame_count_6;
    char value_1, sim_owner_entries, value_2, value_3;
    int64 result, value_4;
    int value_5;
    char *text_1;
    char *text_2;
    uint64 buffer_1[2];
    uint64 buffer_2[3];
    int buffer_3[7];

    value_4 = arg_1;
    value_5 = arg_2;
    buffer_1[0] = &value_5;
    buffer_1[1] = &value_4;
    if (!get_script_heap_range(buffer_2))
        goto LABEL_36;
    game_frame_count = read_game_frame_count() - game_objects_int_22bc8c;
    buffer_3[0] = -1;
    game_objects_pointer_1be9b0 = &data_15b0c2;
    value_1 = game_objects_byte_22bc90;
    if (game_objects_byte_22bc90 && game_frame_count <= 0x752F) {
        game_frame_count_2 = game_frame_count;
        sim_owner_entries = 1;
        if (read_sim_owner_entries(buffer_1, buffer_2, buffer_3))
            goto LABEL_10;
        value_1 = game_objects_byte_22bc90;
        game_frame_count = game_frame_count_2;
    }
    if (value_1 && game_frame_count < 0x2710) {
        sim_owner_entries = 0;
    } else {
        locate_story_script_objects(buffer_2);
        sim_owner_entries = read_sim_owner_entries(buffer_1, buffer_2, buffer_3);
    }
LABEL_10:
    if (!is_script_heap_unchanged(buffer_2)) {
        game_objects_byte_22bc90 = 0;
        if (!get_script_heap_range(buffer_2))
            goto LABEL_36;
        game_frame_count_3 = read_game_frame_count() - game_objects_int_22bc8c;
        buffer_3[0] = -1;
        game_objects_pointer_1be9b0 = &data_15b0c2;
        value_2 = game_objects_byte_22bc90;
        if (game_objects_byte_22bc90 && game_frame_count_3 <= 0x752F) {
            game_frame_count_4 = game_frame_count_3;
            sim_owner_entries = 1;
            if (read_sim_owner_entries(buffer_1, buffer_2, buffer_3))
                goto LABEL_27;
            value_2 = game_objects_byte_22bc90;
            game_frame_count_3 = game_frame_count_4;
        }
        if (value_2 && game_frame_count_3 < 0x2710) {
            sim_owner_entries = 0;
        } else {
            locate_story_script_objects(buffer_2);
            sim_owner_entries = read_sim_owner_entries(buffer_1, buffer_2, buffer_3);
        }
    LABEL_27:
        if (is_script_heap_unchanged(buffer_2))
            goto LABEL_11;
        game_objects_byte_22bc90 = 0;
        if (get_script_heap_range(buffer_2)) {
            game_frame_count_5 = read_game_frame_count() - game_objects_int_22bc8c;
            buffer_3[0] = -1;
            game_objects_pointer_1be9b0 = &data_15b0c2;
            value_3 = game_objects_byte_22bc90;
            if (game_objects_byte_22bc90 && game_frame_count_5 <= 0x752F) {
                game_frame_count_6 = game_frame_count_5;
                sim_owner_entries = 1;
                if (read_sim_owner_entries(buffer_1, buffer_2, buffer_3)) {
                LABEL_39:
                    if (is_script_heap_unchanged(buffer_2))
                        goto LABEL_11;
                    game_objects_byte_22bc90 = 0;
                    text_2 = aTheGameKeepsTi;
                LABEL_37:
                    game_objects_pointer_1be9a8 = text_2;
                    return 0xFFFFFFFFLL;
                }
                value_3 = game_objects_byte_22bc90;
                game_frame_count_5 = game_frame_count_6;
            }
            if (value_3 && game_frame_count_5 < 0x2710) {
                sim_owner_entries = 0;
            } else {
                locate_story_script_objects(buffer_2);
                sim_owner_entries = read_sim_owner_entries(buffer_1, buffer_2, buffer_3);
            }
            goto LABEL_39;
        }
    LABEL_36:
        text_2 = aTheScriptsMemo;
        goto LABEL_37;
    }
LABEL_11:
    text_1 = aTheSimsArenTIn;
    if (!game_objects_byte_22bc90)
        text_1 = aTheStorySScrip;
    if (sim_owner_entries)
        text_1 = (char *)game_objects_pointer_1be9b0;
    game_objects_pointer_1be9a8 = text_1;
    result = 0xFFFFFFFFLL;
    if (sim_owner_entries)
        return (uint32)buffer_3[0];
    return result;
}

// Reads the threads of one SIM from the scripts' memory.
int64 list_sim_message_threads(uint32 arg_1, uint64 *pointer_1, int64 arg_2) {
    uint32 game_frame_count, game_frame_count_2, game_frame_count_3, game_frame_count_4, game_frame_count_5, game_frame_count_6, value_4;
    char value_1, sim_thread_entries, value_2, value_3;
    int64 result;
    int value_5;
    char *text_1;
    char *text_2;
    uint64 *pointer_2;
    uint64 buffer_1[3];
    uint64 buffer_2[3];
    uint32 buffer_3[7];

    value_4 = arg_1;
    pointer_2 = pointer_1;
    value_5 = arg_2;
    buffer_1[0] = &value_4;
    buffer_1[1] = &value_5;
    buffer_1[2] = &pointer_2;
    if (!get_script_heap_range(buffer_2))
        goto LABEL_36;
    game_frame_count = read_game_frame_count() - game_objects_int_22bc8c;
    buffer_3[0] = -1;
    game_objects_pointer_1be9b0 = &data_15b0c2;
    value_1 = game_objects_byte_22bc90;
    if (game_objects_byte_22bc90 && game_frame_count <= 0x752F) {
        game_frame_count_2 = game_frame_count;
        sim_thread_entries = 1;
        if (read_sim_thread_entries(buffer_1, buffer_2, buffer_3))
            goto LABEL_10;
        value_1 = game_objects_byte_22bc90;
        game_frame_count = game_frame_count_2;
    }
    if (value_1 && game_frame_count < 0x2710) {
        sim_thread_entries = 0;
    } else {
        locate_story_script_objects(buffer_2);
        sim_thread_entries = read_sim_thread_entries(buffer_1, buffer_2, buffer_3);
    }
LABEL_10:
    if (!is_script_heap_unchanged(buffer_2)) {
        game_objects_byte_22bc90 = 0;
        if (!get_script_heap_range(buffer_2))
            goto LABEL_36;
        game_frame_count_3 = read_game_frame_count() - game_objects_int_22bc8c;
        buffer_3[0] = -1;
        game_objects_pointer_1be9b0 = &data_15b0c2;
        value_2 = game_objects_byte_22bc90;
        if (game_objects_byte_22bc90 && game_frame_count_3 <= 0x752F) {
            game_frame_count_4 = game_frame_count_3;
            sim_thread_entries = 1;
            if (read_sim_thread_entries(buffer_1, buffer_2, buffer_3))
                goto LABEL_27;
            value_2 = game_objects_byte_22bc90;
            game_frame_count_3 = game_frame_count_4;
        }
        if (value_2 && game_frame_count_3 < 0x2710) {
            sim_thread_entries = 0;
        } else {
            locate_story_script_objects(buffer_2);
            sim_thread_entries = read_sim_thread_entries(buffer_1, buffer_2, buffer_3);
        }
    LABEL_27:
        if (is_script_heap_unchanged(buffer_2))
            goto LABEL_11;
        game_objects_byte_22bc90 = 0;
        if (get_script_heap_range(buffer_2)) {
            game_frame_count_5 = read_game_frame_count() - game_objects_int_22bc8c;
            buffer_3[0] = -1;
            game_objects_pointer_1be9b0 = &data_15b0c2;
            value_3 = game_objects_byte_22bc90;
            if (game_objects_byte_22bc90 && game_frame_count_5 <= 0x752F) {
                game_frame_count_6 = game_frame_count_5;
                sim_thread_entries = 1;
                if (read_sim_thread_entries(buffer_1, buffer_2, buffer_3)) {
                LABEL_39:
                    if (is_script_heap_unchanged(buffer_2))
                        goto LABEL_11;
                    game_objects_byte_22bc90 = 0;
                    text_2 = aTheGameKeepsTi;
                LABEL_37:
                    game_objects_pointer_1be9a8 = text_2;
                    return 0xFFFFFFFFLL;
                }
                value_3 = game_objects_byte_22bc90;
                game_frame_count_5 = game_frame_count_6;
            }
            if (value_3 && game_frame_count_5 < 0x2710) {
                sim_thread_entries = 0;
            } else {
                locate_story_script_objects(buffer_2);
                sim_thread_entries = read_sim_thread_entries(buffer_1, buffer_2, buffer_3);
            }
            goto LABEL_39;
        }
    LABEL_36:
        text_2 = aTheScriptsMemo;
        goto LABEL_37;
    }
LABEL_11:
    text_1 = aTheSimsThreads;
    if (!game_objects_byte_22bc90)
        text_1 = aTheStorySScrip;
    if (sim_thread_entries)
        text_1 = (char *)game_objects_pointer_1be9b0;
    game_objects_pointer_1be9a8 = text_1;
    result = 0xFFFFFFFFLL;
    if (sim_thread_entries)
        return buffer_3[0];
    return result;
}

// Finds the call manager in the scripts' memory and copies its state.
int64 read_phone_call_manager(int64 arg_1) {
    int value_1, value_7, value_14;
    uint32 game_frame_count, game_frame_count_2;
    int16 value_2, value_8;
    char value_3, value_4, value_5, value_9, value_10, value_12;
    Vec128 vector_1, vector_2;
    int64 value_6, value_11, value_13, value_15;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9;
    char *text_1;
    char *text_2;
    uint128 *pointer_1;
    uint64 buffer_1[3];

    value_13 = arg_1;
    wide_9 = 0;
    wide_8 = 0;
    wide_7 = 0;
    wide_6 = 0;
    value_15 = 0;
    value_1 = 3;
    while (1) {
        if (!get_script_heap_range(buffer_1)) {
            text_1 = aTheScriptsMemo;
        LABEL_22:
            game_objects_pointer_1be9a8 = text_1;
        LABEL_23:
            value_7 = -1;
            if (SDWORD2(game_objects_block_22bc30) >= 2)
                game_objects_pointer_1be9a8 = aMoreThanOneCal;
            return (uint32)value_7;
        }
        game_frame_count = read_game_frame_count() - game_objects_int_22bc8c;
        game_objects_pointer_1be9b0 = &data_15b0c2;
        value_3 = game_objects_byte_22bc90;
        if (game_objects_byte_22bc90 && game_frame_count <= 0x752F) {
            game_frame_count_2 = game_frame_count;
            if (game_objects_byte_22bc88 == 1) {
                value_14 = game_objects_block_22bc70;
                wide_5 = game_objects_block_22bc60;
                wide_4 = game_objects_block_22bc50;
                wide_3 = game_objects_block_22bc40;
                value_4 = BYTE4(game_objects_block_22bc70);
                value_5 = BYTE5(game_objects_block_22bc70);
                value_2 = WORD3(game_objects_block_22bc70);
                vector_1 = (Vec128) * ((uint64 *)&game_objects_block_22bc70 + 1);
                value_6 = game_objects_long_22bc80;
            } else {
                wide_5 = game_objects_block_186c20;
                wide_4 = game_objects_block_186c10;
                wide_3 = game_objects_block_186c00;
                value_14 = 0;
                vector_1 = AS(Vec128, 0);
                value_5 = 1;
                value_6 = 0;
                value_4 = 0;
            }
            LOW32(wide_9) = value_14;
            wide_8 = wide_5;
            wide_7 = wide_4;
            wide_6 = wide_3;
            BYTE4(wide_9) = value_4;
            BYTE5(wide_9) = value_5;
            WORD3(wide_9) = value_2;
            mm_storel_ps((double *)&wide_9 + 1, vector_1);
            value_15 = value_6;
            if ((uint8)read_call_manager_state(buffer_1, &wide_6)) {
            LABEL_16:
                value_7 = (uint32)(wide_6 - 1) < 3;
                value_12 = 1;
                goto LABEL_18;
            }
            value_3 = game_objects_byte_22bc90;
            game_frame_count = game_frame_count_2;
        }
        value_7 = -1;
        if (!value_3 || game_frame_count >= 0x2710) {
            locate_story_script_objects(buffer_1);
            if (game_objects_byte_22bc88 == 1) {
                value_14 = game_objects_block_22bc70;
                wide_5 = game_objects_block_22bc60;
                wide_4 = game_objects_block_22bc50;
                wide_3 = game_objects_block_22bc40;
                value_9 = BYTE4(game_objects_block_22bc70);
                value_10 = BYTE5(game_objects_block_22bc70);
                value_8 = WORD3(game_objects_block_22bc70);
                vector_2 = (Vec128) * ((uint64 *)&game_objects_block_22bc70 + 1);
                value_11 = game_objects_long_22bc80;
            } else {
                wide_5 = game_objects_block_186c20;
                wide_4 = game_objects_block_186c10;
                wide_3 = game_objects_block_186c00;
                value_14 = 0;
                vector_2 = AS(Vec128, 0);
                value_10 = 1;
                value_11 = 0;
                value_9 = 0;
            }
            LOW32(wide_9) = value_14;
            wide_8 = wide_5;
            wide_7 = wide_4;
            wide_6 = wide_3;
            BYTE4(wide_9) = value_9;
            BYTE5(wide_9) = value_10;
            WORD3(wide_9) = value_8;
            mm_storel_ps((double *)&wide_9 + 1, vector_2);
            value_15 = value_11;
            if ((uint8)read_call_manager_state(buffer_1, &wide_6))
                goto LABEL_16;
        }
        value_12 = 0;
    LABEL_18:
        if (is_script_heap_unchanged(buffer_1))
            break;
        game_objects_byte_22bc90 = 0;
        if (!--value_1) {
            text_1 = aTheGameKeepsTi;
            goto LABEL_22;
        }
    }
    text_2 = aTheCallManager;
    if (!game_objects_byte_22bc90)
        text_2 = aTheStorySScrip;
    if (value_12)
        text_2 = (char *)game_objects_pointer_1be9b0;
    game_objects_pointer_1be9a8 = text_2;
    if (!value_12 || value_7 < 0)
        goto LABEL_23;
    game_objects_long_22bc80 = value_15;
    game_objects_block_22bc70 = wide_9;
    game_objects_block_22bc60 = wide_8;
    game_objects_block_22bc50 = wide_7;
    game_objects_block_22bc40 = wide_6;
    game_objects_byte_22bc88 = 1;
    if (value_13) {
        pointer_1 = (uint128 *)value_13;
        AT(uint32, value_13, 48) = wide_9;
        wide_1 = wide_6;
        wide_2 = wide_7;
        pointer_1[2] = wide_8;
        pointer_1[1] = wide_2;
        *pointer_1 = wide_1;
    }
    return (uint32)value_7;
}

// Rereads the call manager and keeps the copy when the read succeeds.
int64 refresh_call_manager_snapshot(void) {
    int64 result, value_1;
    int128 wide_1, wide_2, wide_3, wide_4;
    uint64 buffer_1[3];

    LOW8(result) = get_script_heap_range(buffer_1);
    if ((uint8)result) {
        value_1 = game_objects_long_22bc80;
        wide_4 = game_objects_block_22bc70;
        wide_3 = game_objects_block_22bc60;
        wide_2 = game_objects_block_22bc50;
        wide_1 = game_objects_block_22bc40;
        result = read_call_manager_state(buffer_1, &wide_1);
        if ((uint8)result) {
            LOW8(result) = is_script_heap_unchanged(buffer_1);
            if ((uint8)result) {
                result = value_1;
                game_objects_long_22bc80 = value_1;
                game_objects_block_22bc70 = wide_4;
                game_objects_block_22bc60 = wide_3;
                game_objects_block_22bc50 = wide_2;
                game_objects_block_22bc40 = wide_1;
            }
        }
    }
    return result;
}

// Reads and validates the call manager's fields into a record.
char read_call_manager_state(uint64 *pointer_1, Vec128 *pointer_2) {
    int64 value_1, value_2, value_19;
    bool call_entry_fields, value_7, value_10, value_12;
    int32 value_3, value_4, value_5, value_9, value_13;
    uint32 value_6, value_11;
    uint32 value_8;
    int value_14, value_17, value_18;
    int8 value_15;
    int16 value_16;
    int128 wide_1, wide_2;
    Vec128 *pointer_3;
    uint32 buffer_1[7];

    wide_2 = 0;
    wide_1 = 0;
    if (DWORD2(game_objects_block_22bc30) != 1)
        return 0;
    if (!is_script_object_valid(pointer_1, game_objects_block_22bc30, game_objects_block_22bbc0, 0x30u))
        return 0;
    memcpy_import();
    if (value_19 != game_objects_long_22bc28 ||
        !read_current_call_entry(pointer_1, &game_objects_block_22bb60, value_19, &value_19, buffer_1))
        return 0;
    pointer_3 = pointer_2;
    value_1 = pointer_2[4].m128i_i64[0];
    value_2 = value_19;
    if (value_1) {
        if (value_19 != value_1 && !pointer_2[3].m128i_i8[5]) {
            call_entry_fields = read_call_entry_fields(pointer_1, &game_objects_block_22bb60, value_1, &wide_1);
            pointer_3 = pointer_2;
            if (call_entry_fields && (uint32)wide_1 == pointer_2[1].m128i_i32[2]) {
                pointer_2[2].m128i_i32[0] = wide_2;
                pointer_2[3].m128i_i8[4] |= (uint32)(HIGH32(wide_2) - 4) < 3;
            }
        }
    }
    if (!value_2) {
        value_8 = pointer_3->m128i_i32[0] - 1;
        value_9 = buffer_1[0];
        value_10 = value_8 < 3 && pointer_3[1].m128i_i32[2] == 0;
        if (!buffer_1[0])
            pointer_3[3].m128i_i32[2] = 0;
        if (pointer_3->m128i_i32[1] == value_9 && value_10)
            goto LABEL_49;
        pointer_3[3].m128i_i8[5] = 1;
        if (value_8 > 2) {
            if (value_9 && pointer_3[3].m128i_i32[2] != value_9) {
                *pointer_3 = (Vec128)game_objects_block_186c00;
                pointer_3[2] = AS(Vec128, game_objects_block_186c20);
                pointer_3[1] = mm_loadu_si128((const Vec128 *)&game_objects_block_186c10);
                pointer_3[3].m128i_i32[0] = 0;
                pointer_3[3].m128i_i16[2] = 0;
                pointer_3->m128i_i32[0] = 2;
                pointer_3[3].m128i_i32[2] = value_9;
                pointer_3->m128i_i32[1] = value_9;
                pointer_3->m128i_i32[2] = 2;
            }
            goto LABEL_49;
        }
        goto LABEL_32;
    }
    if (!read_call_entry_fields(pointer_1, &game_objects_block_22bb60, value_2, &wide_1))
        return 0;
    pointer_3 = pointer_2;
    value_3 = pointer_2->m128i_i32[0];
    value_4 = pointer_2[1].m128i_i32[2];
    value_5 = wide_1;
    value_6 = pointer_2->m128i_i32[0] - 1;
    value_7 = 0;
    if (value_6 <= 2 && !value_4)
        value_7 = pointer_2->m128i_i32[1] == HIGH32(wide_1) && DWORD1(wide_2) != 0;
    if (value_7 || pointer_2[3].m128i_i8[5] == 0 && value_4 == (uint32)wide_1) {
        value_11 = HIGH32(wide_2);
        if (wide_2 >= 0) {
            pointer_2[3].m128i_i32[2] = buffer_1[0];
            pointer_2[3].m128i_i8[5] = 0;
            value_12 = 1;
            if (value_3 == 4)
                goto LABEL_41;
            goto LABEL_38;
        }
        goto LABEL_49;
    }
    if (value_6 <= 2) {
        pointer_2[3].m128i_i8[5] = 1;
    LABEL_32:
        value_13 = pointer_3[2].m128i_i32[0];
        pointer_3->m128i_i32[0] = 4;
        value_14 = 1;
        if ((value_13 & 0x100) == 0 && (value_13 & 0x8C) != 0x80)
            value_14 = (pointer_3[3].m128i_i8[4] != 0 || (value_13 & 0x42) != 0) | 2;
        pointer_3->m128i_i32[3] = value_14;
        goto LABEL_49;
    }
    value_11 = HIGH32(wide_2);
    if (wide_2 >= 0) {
        pointer_2[3].m128i_i32[2] = buffer_1[0];
        *pointer_2 = (Vec128)game_objects_block_186c00;
        pointer_2[1] = (Vec128)game_objects_block_186c10;
        pointer_2[2] = mm_loadu_si128(&game_objects_block_186c20);
        pointer_2[3].m128i_i32[0] = 0;
        pointer_2[3].m128i_i16[2] = 0;
    LABEL_38:
        if (value_11 == 7) {
            value_12 = 1;
            value_11 = 7;
        } else {
            value_12 = DWORD2(wide_2) == 2;
        }
    LABEL_41:
        value_15 = pointer_2[3].m128i_i8[4] | (value_11 - 4 < 3);
        pointer_2[3].m128i_i8[4] = value_15;
        pointer_2->m128i_i32[1] = HIGH32(wide_1);
        pointer_2->m128i_i32[2] = ((DWORD1(wide_2) | 0x200000000uLL) - 1) >> 32;
        pointer_2[1].m128i_i64[0] = mm_shuffle_epi32(mm_loadl_epi64((const Vec128 *)((char *)&wide_1 + 4)), 225).m128i_u64[0];
        pointer_2[1].m128i_i32[2] = value_5;
        pointer_2[1].m128i_i32[3] = value_11;
        value_16 = wide_2;
        pointer_2[2].m128i_i32[0] = wide_2;
        if (value_12) {
            pointer_2->m128i_i32[0] = 4;
            value_17 = 1;
            if ((value_16 & 0x100) == 0 && (value_16 & 0x8C) != 0x80)
                value_17 = (value_15 != 0 || (value_16 & 0x42) != 0) | 2;
            pointer_2->m128i_i32[3] = value_17;
        } else {
            value_18 = 2 * (value_11 >= 4) + 1;
            if (value_11 < 2)
                value_18 = 2;
            pointer_2->m128i_i32[0] = value_18;
        }
    }
LABEL_49:
    pointer_3[4].m128i_i64[0] = value_2;
    return 1;
}

// Follows two pointers to the current call and reads it.
char read_current_call_entry(int64 arg_1, int64 arg_2, int64 arg_3, uint64 *pointer_1, uint32 *pointer_2) {
    uint64 value_1;
    int64 value_2;
    uint64 buffer_1[4];
    uint64 *pointer_3;

    pointer_3 = pointer_1;
    if (is_script_object_valid((uint64 *)arg_1, arg_3, AT(uint64, arg_2, 72), 0x60u)) {
        memcpy_import();
        value_1 = buffer_1[0];
    } else {
        value_1 = 0;
    }
    if (!is_script_object_valid((uint64 *)arg_1, value_1, AT(uint64, arg_2, 80), 0x50u))
        return 0;
    memcpy_import();
    *pointer_2 = buffer_1[0];
    memcpy_import();
    value_2 = buffer_1[0];
    *pointer_3 = buffer_1[0];
    return !value_2 || read_call_entry_fields(arg_1, arg_2, value_2, buffer_1);
}

// Copies the fields of a call entry and checks their ranges.
bool read_call_entry_fields(int64 arg_1, int64 arg_2, int64 arg_3, uint32 *pointer_1) {
    int value_1;

    if (!is_script_object_valid((uint64 *)arg_1, arg_3, AT(uint64, arg_2, 88), 0x60u))
        return 0;
    memcpy_import();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    *pointer_1 = value_1;
    pointer_1[1] = value_1;
    pointer_1[2] = value_1;
    pointer_1[3] = value_1;
    pointer_1[4] = (uint16)value_1;
    pointer_1[5] = (uint8)value_1;
    pointer_1[6] = (char)value_1;
    pointer_1[7] = (char)value_1;
    return (uint8)value_1 <= 2u && (uint8)value_1 < 3u && (uint8)(value_1 + 1) < 9u;
}

// Reads the order of the message threads and their read state.
char read_thread_order_list(uint32 **pointer_1, int64 arg_1, int *pointer_2) {
    uint32 value_1, value_11, value_21, value_36, value_38, value_40;
    int64 value_2, value_8, value_10, value_12, value_14, value_15, value_18, value_19, value_22, value_24, value_25, value_26, value_29,
        value_35;
    int64 value_37, value_39, value_41, value_42, value_43, value_44;
    char result;
    uint64 value_3, value_9, value_16, value_34;
    int value_4, value_5, value_6, value_7, value_13, value_17, value_20, value_23, value_27, value_28, value_30, value_31, value_32,
        value_33;
    int value_45;
    int128 wide_1, wide_2, wide_3;
    uint32 **pointer_3;
    uint32 *pointer_4;
    char *text_1;
    char *text_2;
    char *text_3;
    int **pointer_5;
    uint128 *pointer_6;
    uint128 *pointer_7;
    int *pointer_8;
    uint32 **pointer_9;
    uint64 *pointer_10;

    if (!(uint64)game_objects_block_22bbd0)
        return 0;
    pointer_3 = pointer_1;
    if (!read_script_array_header((uint64 *)arg_1, game_objects_block_22bbd0, game_objects_block_22bb60, 0x18u, &value_35))
        return 0;
    pointer_4 = *pointer_1;
    LOW8(value_44) = 1;
    if (*pointer_4) {
        if (*((uint64 *)&game_objects_block_22bbd0 + 1)) {
            LOW8(value_1) = read_script_array_header((uint64 *)arg_1, *((uint64 *)&game_objects_block_22bbd0 + 1),
                                                     *((int64 *)&game_objects_block_22bb60 + 1), 8u, &value_37);
            value_2 = value_1;
            if (!**pointer_1)
                goto LABEL_12;
        } else {
            value_2 = 0;
        }
        if ((uint64)game_objects_block_22bbf0)
            LOW8(value_44) =
                !read_script_array_header((uint64 *)arg_1, game_objects_block_22bbf0, game_objects_block_22bb80, 4u, &value_39);
        goto LABEL_12;
    }
    value_2 = 0;
LABEL_12:
    if (!value_36) {
        *pointer_2 = 0;
        return 1;
    }
    pointer_10 = (uint64 *)arg_1;
    pointer_8 = pointer_2;
    value_41 = value_2;
    LOW32(value_42) = (char)(value_2 - 1);
    value_3 = 0;
    value_4 = 0;
    pointer_9 = pointer_1;
    do {
        value_5 = value_4;
        memcpy_import();
        if (value_32 < 0 || !value_34 || !is_script_object_valid(pointer_10, value_34, *((int64 *)&game_objects_block_22bb90 + 1), 0x10u)) {
        LABEL_14:
            value_4 = value_5;
            goto LABEL_15;
        }
        memcpy_import();
        if (*((uint64 *)&wide_3 + 1) || (uint32)value_43) {
            if (!read_script_array_header(pointer_10, *((uint64 *)&wide_3 + 1), 0, 4u, &wide_2))
                goto LABEL_14;
            value_6 = value_43;
            if ((uint32)value_43 > 0x1000 || (uint32)value_43 > DWORD2(wide_2))
                goto LABEL_14;
        } else {
            *(uint64 *)&wide_2 = 0;
            value_6 = 0;
        }
        DWORD2(wide_2) = value_6;
        value_4 = value_5 + 1;
        if (value_5 <= 255) {
            value_7 = 0;
            if (!(uint8)value_44) {
                value_7 = -1;
                if (value_40) {
                    value_45 = value_5 + 1;
                    value_8 = 0;
                    value_9 = 0;
                    while (1) {
                        memcpy_import();
                        if ((uint32)wide_3 == value_33)
                            break;
                        ++value_9;
                        value_8 += 4;
                        if (value_9 >= value_40) {
                            pointer_3 = pointer_9;
                            value_4 = value_45;
                            value_7 = -1;
                            goto LABEL_34;
                        }
                    }
                    value_7 = value_9;
                    pointer_3 = pointer_9;
                    value_4 = value_45;
                }
            }
        LABEL_34:
            value_10 = 32LL * value_5;
            *(uint32 *)((char *)&game_objects_data_22bca0 + value_10) = value_33;
            *(uint32 *)((char *)&game_objects_data_22bca0 + value_10 + 4) = value_7;
            *(uint128 *)((char *)&game_objects_data_22bca0 + value_10 + 8) = wide_2;
            *(uint32 *)((char *)&game_objects_data_22bca0 + value_10 + 24) = value_42;
        }
    LABEL_15:
        ++value_3;
    } while (value_3 < value_36);
    *pointer_8 = value_4;
    result = 1;
    if (value_4 && **pointer_3) {
        text_1 = (char *)&data_15b0c2;
        if ((uint8)value_44)
            text_1 = aTheOrderOfTheT;
        value_11 = 256;
        value_45 = value_4;
        if (value_4 < 256)
            value_11 = value_4;
        text_2 = aTheMessagesRea;
        value_44 = value_11;
        if ((uint8)value_41)
            text_2 = text_1;
        game_objects_pointer_1be9b0 = text_2;
        if ((uint8)value_41 && value_38) {
            value_12 = 0;
            do {
                value_42 = value_12;
                memcpy_import();
                value_13 = wide_3;
                if ((uint32)wide_3 && (wide_3 & 0xFF00000000000LL) == 0x100000000000LL && value_45 > 0) {
                    value_14 = 0;
                    while (1) {
                        pointer_10 = (uint64 *)(32 * value_14);
                        if (*((uint32 *)&game_objects_data_22bca0 + 8 * value_14 + 4))
                            break;
                    LABEL_52:
                        if (++value_14 == value_44)
                            goto LABEL_47;
                    }
                    text_3 = (char *)&game_objects_data_22bca0 + (uint64)pointer_10 + 8;
                    value_15 = 0;
                    value_16 = 0;
                    while (1) {
                        memcpy_import();
                        if ((uint32)wide_3 == value_13)
                            break;
                        ++value_16;
                        value_15 += 4;
                        if (value_16 >= *((uint32 *)text_3 + 2))
                            goto LABEL_52;
                    }
                    ++*(uint32 *)((char *)&game_objects_data_22bca0 + (uint64)pointer_10 + 24);
                }
            LABEL_47:
                value_12 = value_42 + 1;
            } while (value_42 + 1 < (uint64)value_38);
        }
        value_17 = value_45;
        pointer_5 = pointer_9;
        if (value_45 >= 2) {
            value_18 = 1;
            pointer_6 = &game_objects_data_22bcc0;
            do {
                value_20 = *((uint32 *)&game_objects_data_22bca0 + 8 * value_18);
                value_21 = *((uint32 *)&game_objects_data_22bca0 + 8 * value_18 + 1);
                wide_3 = *(uint128 *)((char *)&game_objects_data_22bca0 + 32 * value_18 + 8);
                value_43 = *((uint64 *)&game_objects_data_22bca0 + 4 * value_18 + 3);
                pointer_7 = pointer_6;
                value_22 = value_18;
                while (1) {
                    value_23 = value_22--;
                    value_24 = 32LL * (uint32)value_22;
                    if (*(uint32 *)((char *)&game_objects_data_22bca0 + value_24 + 4) <= value_21)
                        break;
                    wide_1 = *(uint128 *)((char *)&game_objects_data_22bca0 + value_24);
                    pointer_7[1] = *(uint128 *)((char *)&game_objects_data_22bca0 + value_24 + 16);
                    *pointer_7 = wide_1;
                    pointer_7 -= 2;
                    if (value_22 + 1 <= 1) {
                        value_23 = 0;
                        break;
                    }
                }
                value_19 = 32LL * value_23;
                *(uint32 *)((char *)&game_objects_data_22bca0 + value_19) = value_20;
                *(uint32 *)((char *)&game_objects_data_22bca0 + value_19 + 4) = value_21;
                *(uint128 *)((char *)&game_objects_data_22bca0 + value_19 + 8) = wide_3;
                *(uint64 *)((char *)&game_objects_data_22bca0 + value_19 + 24) = value_43;
                ++value_18;
                pointer_6 += 2;
            } while (value_18 != value_44);
        }
        if (value_17 > 0) {
            value_25 = 12;
            value_26 = 0;
            do {
                if (value_26 >= **pointer_5)
                    break;
                value_30 = *(uint32 *)((char *)&game_objects_data_22bca0 + 2 * value_25 - 24);
                value_31 = *(uint32 *)((char *)&game_objects_data_22bca0 + 2 * value_25 - 8);
                if (value_31) {
                    memcpy_import();
                    value_27 = wide_3;
                } else {
                    value_27 = 0;
                }
                value_28 = *(uint32 *)((char *)&game_objects_data_22bca0 + 2 * value_25);
                pointer_5 = pointer_9;
                value_29 = *(uint64 *)pointer_9[1];
                *(uint32 *)(value_29 + value_25 - 12) = value_30;
                *(uint32 *)(value_29 + value_25 - 8) = value_31;
                *(uint32 *)(value_29 + value_25 - 4) = value_27;
                AT(uint32, value_29, value_25) = value_28;
                ++value_26;
                value_25 += 16;
            } while (value_44 != value_26);
        }
        return 1;
    }
    return result;
}

// Searches the story scripts' memory for the seven objects the phone needs.
int64 locate_story_script_objects(uint64 *pointer_1) {
    int64 result, script_program_record, value_2, value_3, script_program_record_2, value_4, value_5, value_7, value_8, value_12, value_14,
        value_17, value_19, value_25;
    int64 script_program_record_3, script_program_record_4, script_program_record_5, script_program_record_6, script_program_record_7,
        script_program_record_8, script_program_record_9, script_program_record_10, script_program_record_11, value_27, value_29, value_31,
        value_34, value_36;
    int64 value_37, value_38;
    uint64 value_1, value_9, value_10, value_15, value_16, value_18, value_20, value_24, value_30, value_32;
    int value_6, value_13, value_22, value_23;
    uint32 value_11, value_21, value_26, value_28, value_33, value_35, value_39;
    bool is_script_object_valid_2, script_array_header;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    uint64 *pointer_2;
    uint32 *pointer_3;
    uint64 buffer_1[7];
    char *text_1;
    uint64 *pointer_4;

    pointer_2 = pointer_1;
    wide_7 = 0;
    wide_6 = 0;
    wide_5 = 0;
    wide_4 = 0;
    wide_3 = 0;
    wide_2 = 0;
    wide_1 = 0;
    LOW32(text_1) = 0;
    memset();
    buffer_1[0] = find_script_program_record(game_objects_data_1be9c0);
    buffer_1[1] = find_script_program_record(game_objects_data_1be9e0);
    buffer_1[2] = find_script_program_record(game_objects_data_1bea00);
    buffer_1[3] = find_script_program_record(game_objects_data_1bea20);
    buffer_1[4] = find_script_program_record(game_objects_data_1bea40);
    buffer_1[5] = find_script_program_record(game_objects_data_1bea60);
    buffer_1[6] = find_script_program_record(game_objects_data_1bea80);
    script_program_record_5 = find_script_program_record(game_objects_data_186b70);
    script_program_record_6 = find_script_program_record(game_objects_data_186b88);
    script_program_record_7 = find_script_program_record(game_objects_data_186ba0);
    script_program_record_8 = find_script_program_record(game_objects_data_186bb8);
    script_program_record_9 = find_script_program_record(game_objects_data_186bd0);
    script_program_record_10 = find_script_program_record(game_objects_data_186be8);
    script_program_record_11 = find_script_program_record(game_objects_data_186c38);
    game_objects_byte_22bc90 = buffer_1[0] != 0 && script_program_record_5 != 0;
    result = read_game_frame_count();
    game_objects_int_22bc8c = result;
    if (!game_objects_byte_22bc90) {
        game_objects_block_22bc30 = 0;
        game_objects_data_22bc20 = 0;
        game_objects_block_22bc10 = 0;
        game_objects_block_22bc00 = 0;
        game_objects_block_22bbf0 = 0;
        game_objects_block_22bbe0 = 0;
        game_objects_block_22bbd0 = 0;
        game_objects_block_22bbc0 = 0;
        game_objects_block_22bbb0 = 0;
        game_objects_block_22bba0 = 0;
        game_objects_block_22bb90 = 0;
        game_objects_block_22bb80 = 0;
        game_objects_block_22bb70 = 0;
        game_objects_block_22bb60 = 0;
        return result;
    }
    value_1 = *pointer_1 + 0x200000LL;
    if (pointer_1[1] - *pointer_1 < 0x200001u)
        value_1 = pointer_1[1];
    scan_script_memory_blocks(pointer_1, value_1, pointer_1[1], buffer_1);
    pointer_4 = pointer_1;
    if (game_objects_int_22e3e0 > 0) {
        value_30 = value_1;
        script_program_record = script_program_record_10;
        value_37 = *((uint64 *)&wide_6 + 1);
        value_36 = wide_7;
        value_2 = 0;
        LOW32(text_1) = 0;
        do {
            if (game_objects_int_22e3e4 > 0) {
                value_3 = 0;
                while (1) {
                    if (is_script_object_valid(pointer_4, *((uint64 *)&game_objects_data_22dca0 + value_3 + 8), script_program_record,
                                               0x30u)) {
                        memcpy_import();
                        if (value_31 == *((uint64 *)&game_objects_data_22dca0 + value_2))
                            break;
                    }
                    if (++value_3 >= game_objects_int_22e3e4)
                        goto LABEL_6;
                }
                value_36 = *((uint64 *)&game_objects_data_22dca0 + value_3 + 8);
                LOW32(text_1) = (uint32)text_1 + 1;
                value_37 = value_31;
            }
        LABEL_6:
            ++value_2;
        } while (value_2 < game_objects_int_22e3e0);
        *((uint64 *)&wide_6 + 1) = value_37;
        *(uint64 *)&wide_7 = value_36;
        pointer_2 = pointer_4;
        value_1 = value_30;
    }
    DWORD2(wide_7) = (uint32)text_1;
    if ((uint64)wide_1)
        DWORD2(wide_4) = -1;
    if (*((uint64 *)&wide_1 + 1))
        HIGH32(wide_4) = -1;
    if ((uint64)wide_2)
        LOW32(wide_5) = -1;
    if (*((uint64 *)&wide_2 + 1))
        DWORD1(wide_5) = -1;
    if ((uint64)wide_3)
        DWORD2(wide_5) = -1;
    if (*((uint64 *)&wide_3 + 1))
        HIGH32(wide_5) = -1;
    if ((uint64)wide_4)
        LOW32(wide_6) = -1;
    scan_script_memory_blocks(pointer_2, *pointer_2, value_1, buffer_1);
    if (!DWORD2(wide_7)) {
        if (game_objects_int_22e3e0 <= 0) {
            value_6 = 0;
        } else {
            script_program_record_2 = script_program_record_10;
            value_37 = *((uint64 *)&wide_6 + 1);
            text_1 = (char *)wide_7;
            value_4 = 0;
            LOW32(value_36) = 0;
            do {
                if (game_objects_int_22e3e4 > 0) {
                    value_5 = 0;
                    while (1) {
                        if (is_script_object_valid(pointer_4, *((uint64 *)&game_objects_data_22dca0 + value_5 + 8), script_program_record_2,
                                                   0x30u)) {
                            memcpy_import();
                            if (value_31 == *((uint64 *)&game_objects_data_22dca0 + value_4))
                                break;
                        }
                        if (++value_5 >= game_objects_int_22e3e4)
                            goto LABEL_31;
                    }
                    text_1 = (char *)*((uint64 *)&game_objects_data_22dca0 + value_5 + 8);
                    LOW32(value_36) = value_36 + 1;
                    value_37 = value_31;
                }
            LABEL_31:
                ++value_4;
            } while (value_4 < game_objects_int_22e3e0);
            *((uint64 *)&wide_6 + 1) = value_37;
            *(uint64 *)&wide_7 = text_1;
            value_6 = value_36;
        }
        DWORD2(wide_7) = value_6;
        pointer_2 = pointer_4;
    }
    script_program_record_3 = script_program_record_6;
    script_program_record_4 = script_program_record_11;
    value_7 = 4;
    while (2) {
        if (*((int *)&game_objects_data_22dca0 + value_7 + 462) <= 0)
            goto LABEL_43;
        LOW32(value_36) = game_objects_data_1be9c0[8 * value_7 + 4];
        value_29 = 3LL * (value_7 != 4);
        pointer_3 = &game_objects_data_1be9c0[24 * (value_7 != 4) + 4];
        value_37 = buffer_1[value_7];
        text_1 = (char *)&game_objects_data_22dca0 + 512 * value_7 - 2048;
        value_8 = 0;
        value_38 = value_7;
        while (2) {
            value_30 = *(uint64 *)&text_1[8 * value_8 + 320];
            if (!read_script_array_header(pointer_2, value_30, value_37, value_36, &value_27))
                goto LABEL_47;
            value_9 = *((uint64 *)&wide_1 + value_29);
            if (!value_9 || !read_script_array_header(pointer_4, value_9, buffer_1[value_29], *pointer_3, &value_34) || !value_28) {
            LABEL_46:
                pointer_2 = pointer_4;
                value_7 = value_38;
                goto LABEL_47;
            }
            value_10 = 0;
            value_11 = 0;
            value_7 = value_38;
            do {
                if (value_7 == 4) {
                    value_39 = value_11;
                    memcpy_import();
                    value_13 = value_31;
                    if ((uint32)value_31) {
                        if (!value_35)
                            goto LABEL_46;
                        value_14 = 0;
                        value_15 = 0;
                        while (1) {
                            memcpy_import();
                            if ((int)value_31 >= 0) {
                                memcpy_import();
                                if (value_23 == value_13)
                                    break;
                            }
                            ++value_15;
                            value_14 += 24;
                            if (value_15 >= value_35)
                                goto LABEL_46;
                        }
                    }
                    value_12 = value_13 != 0;
                    goto LABEL_54;
                }
                if (value_7 == 5) {
                    memcpy_import();
                    LOW32(value_12) = 0;
                    if ((int)value_31 >= 0) {
                        value_16 = HIGH32(value_32);
                        if (HIGH32(value_32)) {
                            if (value_35) {
                                value_39 = value_11;
                                value_17 = 0;
                                value_18 = 0;
                                while (1) {
                                    memcpy_import();
                                    if ((uint32)value_31 == (uint32)value_16)
                                        break;
                                    ++value_18;
                                    value_17 += 28;
                                    if (value_18 >= value_35)
                                        goto LABEL_78;
                                }
                                LOW32(value_12) = 1;
                            LABEL_54:
                                value_7 = value_38;
                                value_11 = value_39;
                            }
                        }
                    }
                } else {
                    memcpy_import();
                    LOW32(value_12) = 0;
                    if (value_22 >= 0 && value_23 && value_35) {
                        value_39 = value_11;
                        value_19 = 0;
                        value_20 = 0;
                        while (1) {
                            memcpy_import();
                            if ((uint32)value_31 == value_23)
                                break;
                            ++value_20;
                            value_19 += 28;
                            if (value_20 >= value_35) {
                            LABEL_78:
                                value_7 = value_38;
                                value_11 = value_39;
                                LOW32(value_12) = 0;
                                goto LABEL_55;
                            }
                        }
                        is_script_object_valid_2 = is_script_object_valid(pointer_4, value_24, script_program_record_3, 0x10u);
                        value_7 = value_38;
                        value_11 = value_39;
                        LOW32(value_12) = 0;
                        if (is_script_object_valid_2) {
                            memcpy_import();
                            if (!value_32 && !value_33) {
                                value_25 = 0;
                                value_21 = 0;
                            LABEL_83:
                                value_26 = value_21;
                                LOW32(value_12) = 1;
                                goto LABEL_55;
                            }
                            script_array_header = read_script_array_header(pointer_4, value_32, script_program_record_4, 4u, &value_25);
                            LOW32(value_12) = 0;
                            if (script_array_header) {
                                value_21 = value_33;
                                if (value_33 <= 0x1000 && value_33 <= value_26)
                                    goto LABEL_83;
                            }
                        }
                    }
                }
            LABEL_55:
                value_11 += value_12;
                ++value_10;
            } while (value_10 < value_28);
            pointer_2 = pointer_4;
            if (value_11 > *((uint32 *)&wide_4 + value_7 + 2)) {
                *((uint32 *)&wide_4 + value_7 + 2) = value_11;
                *((uint64 *)&wide_1 + value_7) = value_30;
            }
        LABEL_47:
            if (++value_8 < *((int *)&game_objects_data_22dca0 + value_7 + 462))
                continue;
            break;
        }
    LABEL_43:
        if (++value_7 != 7)
            continue;
        return memcpy_import();
    }
}

// Walks a memory range and recognizes the wanted script objects.
char scan_script_memory_blocks(uint64 *pointer_1, uint64 arg_1, uint64 arg_2, int64 arg_3) {
    uint64 value_1, value_2, value_8, value_14, value_17, value_18, value_19, value_21, value_28;
    int64 script_type_base, value_4, value_5, value_6, value_7, value_10, script_program_record, value_15, script_type_base_2, value_20,
        value_23, value_24, value_25, value_27;
    uint32 value_3, value_9, value_12, value_16, value_22, value_26;
    bool value_11, script_array_header, value_13;
    int buffer_1[4];
    uint64 *pointer_2;

    value_1 = arg_1;
    pointer_2 = pointer_1;
    script_type_base = get_script_type_base();
    script_type_base_2 = script_type_base;
    if (arg_1 < arg_2) {
        value_24 = arg_3;
        value_19 = arg_2;
        while (1) {
            memcpy_import();
            script_type_base = value_20 & 0xFFFFFFFFFFFFFFLL;
            if (arg_2 - value_1 >= 0x29 && script_type_base == script_type_base_2)
                break;
            if (script_type_base) {
                if (script_type_base == AT(uint64, arg_3, 72)) {
                    if (game_objects_int_22e3e0 <= 7) {
                        LOW8(script_type_base) = read_current_call_entry(pointer_2, arg_3, value_1, &value_20, buffer_1);
                        if ((uint8)script_type_base) {
                            script_type_base = game_objects_int_22e3e0++;
                            *((uint64 *)&game_objects_data_22dca0 + script_type_base) = value_1;
                        }
                    }
                } else if (script_type_base == AT(uint64, arg_3, 96)) {
                    script_type_base = game_objects_int_22e3e4;
                    if (game_objects_int_22e3e4 <= 31LL) {
                        ++game_objects_int_22e3e4;
                        *((uint64 *)&game_objects_data_22dca0 + script_type_base + 8) = value_1;
                    }
                }
            }
        LABEL_3:
            value_1 += 8LL;
            if (value_1 >= arg_2)
                return script_type_base;
        }
        memcpy_import();
        value_23 = value_20;
        value_2 = 0;
        value_18 = value_1;
    LABEL_8:
        LOW8(script_type_base) = value_23;
        if (value_23 != *(uint64 *)(arg_3 + 8 * value_2))
            goto LABEL_7;
        value_3 = game_objects_data_1be9c0[8 * value_2 + 4];
        value_28 = value_2;
        LOW8(script_type_base) = read_script_array_header(pointer_2, value_1, value_23, value_3, &value_25);
        value_2 = value_28;
        if (!(uint8)script_type_base)
            goto LABEL_7;
        if (value_28 >= 4) {
            script_type_base = *((int *)&game_objects_data_22dca0 + value_28 + 462);
            if (script_type_base <= 63) {
                *((uint32 *)&game_objects_data_22dca0 + value_28 + 462) = script_type_base + 1;
                *((uint64 *)&game_objects_data_22dca0 + 64 * value_2 + script_type_base - 216) = value_1;
            }
            goto LABEL_7;
        }
        if (!value_26)
            goto LABEL_7;
        value_4 = 0;
        value_5 = 0;
        value_6 = 0;
        value_7 = 0;
        value_8 = 0;
        value_9 = 0;
        while (1) {
            value_27 = value_4;
            if ((uint32)value_2 == 2 || (uint32)value_2 == 1) {
                memcpy_import();
                value_10 = value_27;
                value_2 = value_28;
                value_11 = (uint32)value_20 != 0;
            } else {
                if ((uint32)value_2) {
                    memcpy_import();
                    value_11 = (uint32)value_20 != 0;
                LABEL_29:
                    value_2 = value_28;
                    value_10 = value_27;
                    goto LABEL_16;
                }
                memcpy_import();
                value_11 = 0;
                if (buffer_1[0] < 0)
                    goto LABEL_29;
                value_2 = value_28;
                value_10 = value_27;
                if (value_14) {
                    script_program_record = AT(uint64, value_24, 56);
                    value_17 = value_14;
                    if (!is_script_object_valid(pointer_2, value_14, script_program_record, 0x10u)) {
                        value_11 = 0;
                        goto LABEL_29;
                    }
                    memcpy_import();
                    if (value_21 || value_22) {
                        script_array_header = read_script_array_header(pointer_2, value_21, 0, 4u, &value_15);
                        value_11 = 0;
                        value_2 = value_28;
                        value_10 = value_27;
                        if (!script_array_header)
                            goto LABEL_16;
                        value_12 = value_22;
                        value_11 = 0;
                        if (value_22 > 0x1000 || value_22 > value_16)
                            goto LABEL_16;
                    } else {
                        value_15 = 0;
                        value_12 = 0;
                        value_2 = value_28;
                        value_10 = value_27;
                    }
                    value_16 = value_12;
                    value_11 = 1;
                }
            }
        LABEL_16:
            value_9 += value_11;
            ++value_8;
            value_7 += 28;
            value_6 += 24;
            value_5 += 8;
            value_4 = value_10 + 44;
            if (value_8 >= value_26) {
                arg_3 = value_24;
                LOW32(script_type_base) = value_9;
                value_13 = value_9 <= *(uint32 *)(value_24 + 4 * value_2 + 168);
                arg_2 = value_19;
                value_1 = value_18;
                if (!value_13) {
                    *(uint32 *)(value_24 + 4 * value_2 + 168) = script_type_base;
                    *(uint64 *)(arg_3 + 8 * value_2 + 112) = value_1;
                }
            LABEL_7:
                if (++value_2 == 7)
                    goto LABEL_3;
                goto LABEL_8;
            }
        }
    }
    return script_type_base;
}

// Walks a list in script memory and zeroes the value of a matching entry.
char clear_thread_unread_marks(int64 arg_1, int64 arg_2, uint32 *pointer_1) {
    char result;
    uint64 i, value_5, value_6;
    int64 value_1, value_2, value_8, value_10;
    int value_3, value_4;
    uint32 value_7, value_9, value_11;
    int *pointer_2;
    uint64 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;

    pointer_5 = pointer_1;
    if (!(uint64)game_objects_block_22bbd0 ||
        !read_script_array_header((uint64 *)arg_2, game_objects_block_22bbd0, game_objects_block_22bb60, 0x18u, &value_8))
        return 0;
    result = 1;
    if (value_9) {
        pointer_4 = *(uint32 **)arg_1;
        pointer_2 = *(int **)(arg_1 + 8);
        pointer_3 = *(uint64 **)(arg_1 + 16);
        for (i = 0; i < value_9; ++i) {
            memcpy_import();
            if (value_3 >= 0 && value_5 &&
                is_script_object_valid((uint64 *)arg_2, value_5, *((int64 *)&game_objects_block_22bb90 + 1), 0x10u)) {
                memcpy_import();
                if (value_6 || value_7) {
                    if (read_script_array_header((uint64 *)arg_2, value_6, 0, 4u, &value_10) && value_7 <= 0x1000 && value_7 <= value_11) {
                        value_11 = value_7;
                        if (*pointer_4 == value_4) {
                            *pointer_5 = value_7;
                            if (value_7) {
                                value_1 = 0;
                                value_2 = 0;
                                do {
                                    if (value_2 >= *pointer_2)
                                        break;
                                    memcpy_import();
                                    value_1 += 4;
                                } while (value_2 < (int)*pointer_5);
                            }
                        }
                    }
                } else {
                    value_10 = 0;
                    if (*pointer_4 == value_4)
                        *pointer_5 = 0;
                }
            }
        }
        return 1;
    }
    return result;
}

// Reads the SIMs' owners from the scripts' memory into the result list.
char read_sim_owner_entries(int64 arg_1, int64 arg_2, int *pointer_1) {
    int value_1, value_3, value_4, value_5, value_8, value_9, value_12, value_13, value_14, value_20;
    char result;
    uint64 value_2, value_7;
    int64 value_6, value_10, value_11, value_15, value_17, value_19;
    uint32 value_16, value_18;
    char *text_1;
    int *pointer_2;
    int *pointer_3;

    if (!*((uint64 *)&game_objects_block_22bbe0 + 1) ||
        !read_script_array_header((uint64 *)arg_2, *((uint64 *)&game_objects_block_22bbe0 + 1), *((int64 *)&game_objects_block_22bb70 + 1),
                                  0x1Cu, &value_15)) {
        return 0;
    }
    if (*((uint64 *)&game_objects_block_22bbf0 + 1)) {
        LOW8(value_1) = read_script_array_header((uint64 *)arg_2, *((uint64 *)&game_objects_block_22bbf0 + 1),
                                                 *((int64 *)&game_objects_block_22bb80 + 1), 0x10u, &value_17);
        text_1 = aTheSimsOwnersA;
        value_20 = value_1;
        if ((uint8)value_1)
            text_1 = (char *)&data_15b0c2;
    } else {
        text_1 = aTheSimsOwnersA;
        value_20 = 0;
    }
    game_objects_pointer_1be9b0 = text_1;
    *pointer_1 = 0;
    result = 1;
    if (value_16) {
        value_19 = arg_1;
        value_2 = 0;
        pointer_3 = pointer_1;
        do {
            memcpy_import();
            value_4 = value_12;
            if (((uint8)value_20 & (value_12 != 0)) == 1) {
                value_5 = 0;
                if (value_18) {
                    value_6 = 0;
                    value_7 = 1;
                    value_5 = 0;
                    do {
                        value_8 = value_5;
                        memcpy_import();
                        value_4 = value_12;
                        if (value_12 != value_14)
                            value_5 = value_8;
                        if (value_13 < 0)
                            value_5 = value_8;
                        if (!value_12)
                            break;
                        value_6 += 16;
                    } while (value_7++ < value_18);
                }
            } else {
                value_5 = 0;
            }
            pointer_2 = pointer_3;
            value_9 = *pointer_3;
            if (value_4) {
                value_3 = 1;
                if (value_9 < **(uint32 **)value_19) {
                    value_10 = **(uint64 **)(value_19 + 8);
                    value_11 = 3LL * value_9;
                    *(uint32 *)(value_10 + 4 * value_11) = value_4;
                    *(uint32 *)(value_10 + 4 * value_11 + 4) = value_5;
                    value_3 = value_12;
                    value_9 = *pointer_2;
                }
            } else {
                value_3 = 0;
            }
            *pointer_2 = value_9 - ((value_3 == 0) - 1);
            ++value_2;
        } while (value_2 < value_16);
        return 1;
    }
    return result;
}

// Copies the threads of a SIM from script memory into the output arrays.
char read_sim_thread_entries(int64 arg_1, uint64 *pointer_1, uint32 *pointer_2) {
    char result;
    uint64 value_1, value_7, value_8;
    int64 value_2, value_3, value_4, value_10, value_12;
    int value_5, value_6;
    uint32 value_9, value_11, value_13;
    uint32 *pointer_3;
    uint64 *pointer_4;
    uint32 *pointer_5;

    if (!(uint64)game_objects_block_22bc00 ||
        !read_script_array_header(pointer_1, game_objects_block_22bc00, game_objects_block_22bb90, 0x18u, &value_10))
        return 0;
    result = 1;
    if (**(uint32 **)arg_1 && value_11) {
        pointer_4 = pointer_1;
        pointer_5 = pointer_2;
        value_1 = 1;
        value_2 = 0;
        while (1) {
            memcpy_import();
            if (value_5 >= 0 && value_6 == **(uint32 **)arg_1) {
                value_3 = *((uint64 *)&game_objects_block_22bbc0 + 1);
                if (is_script_object_valid(pointer_4, value_7, game_objects_block_22bba0, 0x10u)) {
                    memcpy_import();
                    if (!value_8 && !value_9) {
                        *pointer_5 = 0;
                        return 1;
                    }
                    if (read_script_array_header(pointer_4, value_8, value_3, 4u, &value_12) && value_9 <= 0x1000 && value_9 <= value_13)
                        break;
                }
            }
            if (**(uint32 **)arg_1) {
                value_2 += 24;
                if (value_1++ < value_11)
                    continue;
            }
            return 1;
        }
        value_13 = value_9;
        pointer_3 = pointer_5;
        *pointer_5 = value_9;
        if (value_9) {
            value_4 = 0;
            do {
                if (value_4 >= **(int **)(arg_1 + 8))
                    break;
                memcpy_import();
            } while (value_4 < (int)*pointer_3);
        }
        return 1;
    }
    return result;
}

// Probably: clears a byte of a game object when the given record meets several conditions.
int64 clear_flag_on_game_object(uint32 *pointer_1) {
    int64 result, value_1;

    result = get_weather_watch_target();
    if (result) {
        if (byte_2d96b1) {
            if (pointer_1[4] >= 5u) {
                value_1 = *(uint64 *)pointer_1;
                if (!*(uint32 *)(*(uint64 *)pointer_1 + 16LL) && AT(uint32, value_1, 24) && AT(uint32, value_1, 32) &&
                    AT(uint32, result, 112) != -1)
                    AT(uint8, result, 133) = 0;
            }
        }
    }
    return result;
}

// Returns the object for a handle if it is valid or is the player's handle. Careful: this C does not know where
// the original gets rdx from; the ELF uses the exact code.
int64 get_person_object_of_handle(int128 *pointer_1) {
    int64 value_1, object_pointer;
    int128 buffer_1[2];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = *pointer_1;
    if (is_entity_vehicle_component(buffer_1) ||
        (object_pointer = 0, *(uint64 *)&buffer_1[0] == get_player_handle()) && *((uint64 *)&buffer_1[0] + 1) == value_1) {
        object_pointer = resolve_object_pointer(buffer_1);
        note_person_object_fetched(object_pointer);
    }
    return object_pointer;
}

// Returns the handle of the player, or zero.
int64 get_player_handle(void) {
    int64 *finish_native_call_2;

    begin_native_call(0x6471F11FF69D8A77LL);
    finish_native_call_2 = (int64 *)finish_native_call();
    if (finish_native_call_2)
        return *finish_native_call_2;
    else
        return 0;
}

// Marks the current thread when the game's own object of a person is handed out.
int64 note_person_object_fetched(int64 object_pointer) {
    int64 value_1, thread_block_pointer, value_3;
    char value_2;

    if (LOW32(long_203d40[0])) {
        value_1 = long_203d68;
        thread_block_pointer = get_thread_block_pointer();
        value_2 = 0;
        if (value_1 == thread_block_pointer)
            value_2 = long_203d40[0] & 0x3F;
    } else {
        value_2 = 0;
    }
    value_3 = 1LL << value_2;
    if (object_pointer && (value_3 & game_objects_long_2d9af0) == 0 && AT(uint8, object_pointer, 48) == 3) {
        game_objects_long_2d9af0 |= value_3;
        write_log_line_cc1cc(aGetsTheGameSOw);
    }
    return object_pointer;
}

// Reads the full handle belonging to a small script handle.
int64 read_handle_by_index(int64 arg_1, int64 arg_2) {
    int64 result;

    LOW8(result) = find_catalogue_of_record(arg_1, 0, (uint128 *)arg_2);
    return result;
}

// Writes the player's script handle and returns the player's object. Careful: this C does not know where the
// original gets rdx from; the ELF uses the exact code.
int64 get_player_index_and_object(uint32 *pointer_1) {
    int128 player_person_handle[2];

    *(uint64 *)&player_person_handle[0] = get_player_handle();
    *pointer_1 = resolve_handle_pair(player_person_handle);
    return resolve_object_pointer(player_person_handle);
}

// Reads a named field of the game.
int64 PC_CALL gameFieldGet(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;
    uint32 value_2;
    int value_3;
    double amount_1;
    float amount_2;
    char **pointer_1;
    float *game_field_start;

    pointer_1 = 0;
    value_1 = 0;
    while (!arg_2 || (uint32)strcmp()) {
        value_1 += 3;
        if (value_1 == 54)
            goto LABEL_7;
    }
    pointer_1 = &(&game_objects_pointer_1eb4c0)[value_1];
LABEL_7:
    value_2 = 0;
    if (arg_3) {
        game_field_start = (float *)resolve_game_field_start(pointer_1);
        if (game_field_start) {
            value_3 = *((uint32 *)pointer_1 + 4);
            if (value_3) {
                if (value_3 == 2) {
                    LOW32(amount_2) = *(uint8 *)game_field_start;
                } else {
                    if (value_3 == 1) {
                        amount_1 = *game_field_start;
                        goto LABEL_17;
                    }
                    LOW32(amount_2) = *(uint16 *)game_field_start;
                }
            } else {
                amount_2 = *game_field_start;
            }
            amount_1 = (double)LOW_INT32(amount_2);
        LABEL_17:
            if (amount_1 - amount_1 == 0.0) {
                *(double *)arg_3 = amount_1;
                return 1;
            }
        }
    }
    return value_2;
}

// Writes a named field of the game.
int64 PC_CALL gameFieldSet(int64 arg_1, int64 arg_2, double amount_1) {
    int64 value_1, game_field_start, value_4;
    uint32 value_2;
    int value_3;
    float amount_2;
    double amount_3, amount_4, amount_5;
    char **pointer_1;
    float *game_field_start_2;

    pointer_1 = 0;
    value_1 = 0;
    amount_5 = amount_1;
    while (1) {
        if (arg_2) {
            amount_1 = amount_5;
            if (!(uint32)strcmp())
                break;
        }
        value_1 += 3;
        if (value_1 == 54)
            goto LABEL_7;
    }
    pointer_1 = &(&game_objects_pointer_1eb4c0)[value_1];
LABEL_7:
    value_2 = 0;
    if (amount_1 - amount_1 == 0.0) {
        game_field_start = resolve_game_field_start(pointer_1);
        if (game_field_start) {
            game_field_start_2 = (float *)game_field_start;
            value_3 = *((uint32 *)pointer_1 + 4);
            if (value_3 == 1) {
                if (*(double *)&game_objects_long_16d378 >= AS_DOUBLE(block_16b0e0 & *(uint64 *)&amount_5) && (uint8)is_memory_writable()) {
                    amount_2 = amount_5;
                    *game_field_start_2 = amount_2;
                    return 1;
                }
            } else {
                value_4 = 0;
                if (value_3) {
                    amount_3 = 0.0;
                    LOW8(value_4) = value_3 == 2;
                    amount_4 = game_objects_data_16bfa0[value_4];
                } else {
                    amount_3 = *(double *)&game_objects_long_16d320;
                    amount_4 = *(double *)&long_16d228;
                }
                if (amount_3 <= amount_5 && amount_5 <= amount_4) {
                    if (value_3 == 2) {
                        if ((uint8)is_memory_writable()) {
                            *(uint8 *)game_field_start_2 = (int)amount_5;
                            return 1;
                        }
                    } else if (value_3) {
                        if ((uint8)is_memory_writable()) {
                            *(uint16 *)game_field_start_2 = (int)amount_5;
                            return 1;
                        }
                    } else if ((uint8)is_memory_writable()) {
                        *(uint32 *)game_field_start_2 = (int)amount_5;
                        return 1;
                    }
                }
            }
        }
    }
    return value_2;
}

// Copies where a named game field is, or why it is unavailable.
int64 describe_game_field(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 i, value_1, value_2;
    int128 wide_1;
    int64 *append_text_to_builder_2;
    char *story_error_text;
    void *pointer_1;

    for (i = 2; i != 56; i += 3) {
        if (arg_1 && !(uint32)strcmp()) {
            wide_1 = 0;
            value_2 = 0;
            append_text_to_builder_2 = append_text_to_builder(
                (int64 *)&wide_1, (int64)game_objects_data_1a0254 + game_objects_data_1a0254[LOW_INT32((&game_objects_pointer_1eb4c0)[i])]);
            story_error_text = aOfTheGameSRela;
            if (LOW32((&game_objects_pointer_1eb4c0)[i - 1]) == 1)
                story_error_text = aOfTheGameSWeat;
            append_text_to_builder(append_text_to_builder_2, story_error_text);
            pointer_1 = &data_15b0c2;
            if ((uint64)wide_1)
                pointer_1 = (void *)wide_1;
            copy_text_to_buffer(pointer_1, arg_2, arg_3);
            free();
            return 1;
        }
    }
    value_1 = 0;
    while (!arg_1 || (uint32)strcmp()) {
        value_1 += 8;
        if (value_1 == 224) {
            copy_text_to_buffer(aNoGameFieldOfT, arg_2, arg_3);
            return 0xFFFFFFFFLL;
        }
    }
    copy_text_to_buffer(aUnavailableNot, arg_2, arg_3);
    return 0;
}

extern _UNKNOWN inside_7230d;

// Returns on a null field, else resolves its address. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 resolve_game_field_start(int64 arg_1) {
    if (!arg_1)
        continue_at(inside_7230d);
    return resolve_game_field_address(arg_1);
}

// Returns the address of a field in its game object.
int64 resolve_game_field_address(int64 arg_1) {
    int64 weather_state_pointer;

    if ((uint8)is_on_script_thread() && (AT(uint32, arg_1, 8) != 1 ? (weather_state_pointer = find_weather_state_pointer())
                                                                   : (weather_state_pointer = get_weather_watch_target()),
                                         weather_state_pointer))
        return AT(uint32, arg_1, 12) + weather_state_pointer;
    else
        return 0;
}

// Returns the money of a chosen kind.
int64 get_money_amount(int64 arg_1) {
    int64 value_1;
    int player_money_value;
    uint64 buffer_1[3];

    buffer_1[0] = 0;
    value_1 = -1;
    if ((uint32)arg_1 <= 3 && (uint8)is_on_script_thread()) {
        player_money_value = get_player_money_value(game_objects_data_16bb20[(uint32)arg_1], buffer_1);
        return buffer_1[0] | -(int64)(player_money_value != 0);
    }
    return value_1;
}

// Adds or takes money and verifies the result. Careful: this C does not know where the original gets xmm0_8
// from; the ELF uses the exact code.
int64 moneyAdd(int64 arg_1, int64 arg_2) {
    double amount_1;
    char is_on_script_thread_2;
    uint32 value_1, value_2;
    int give_player_money_2;
    int64 value_3;
    uint64 buffer_1[5];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    is_on_script_thread_2 = is_on_script_thread();
    value_1 = 0;
    if ((uint64)(arg_2 - 1000000000) >= 0xFFFFFFFF88CA6C01LL && arg_2 && is_on_script_thread_2) {
        if ((uint32)arg_1 > 2 || (uint32)arg_1 && arg_2 < 0) {
            value_1 = 0;
            write_log_line_cc1cc(aMoneyaddOnlyTh);
        } else if ((uint32)arg_1 != 2 || arg_2 <= 0x1000000) {
            value_2 = ((uint32)arg_1 == 1) + 1;
            if (!(uint32)arg_1)
                value_2 = 0;
            if (arg_2 < 0) {
                return (uint32)take_player_money(value_2, -arg_2) == 0;
            } else {
                value_1 = 0;
                value_3 = 0;
                buffer_1[0] = 0;
                if (!(uint32)list_money_item_amounts(value_2, arg_2, &value_3) && value_3 >= arg_2) {
                    give_player_money_2 = give_player_money(value_2, arg_2, buffer_1, amount_1);
                    return (give_player_money_2 == 0) & (uint8)(buffer_1[0] == arg_2);
                }
            }
        }
    }
    return value_1;
}

// Adds 250000 to the first money account. Careful: this C does not know where the original gets xmm0_8 from; the
// ELF uses the exact code.
int64 add_fixed_money_amount(int64 arg_1) {
    double amount_1;
    uint32 value_1;
    int64 value_2;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    value_2 = 0;
    value_1 = 0;
    if ((uint8)is_on_script_thread())
        return (uint32)give_player_money(0, 250000, &value_2, amount_1) == 0;
    return value_1;
}

// Script function that binds an entity to an animation scene.
int64 PC_CALL animSceneBind(int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1;
    int64 value_2, value_3, value_4;
    uint8 call_anim_scene_method_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    char *text_1;
    uint8 buffer_1[16];

    value_1 = arg_1;
    value_3 = (uint32)arg_2;
    wide_1 = *(uint128 *)arg_3;
    value_4 = 0;
    text_1 = 0;
    value_2 = 0;
    while (!value_1 || *(uint32 *)((char *)&game_objects_data_385fd0 + value_2) != value_1 || !(uint8)is_on_script_thread()) {
        value_2 += 96;
        if (value_2 == 1536)
            goto LABEL_8;
    }
    text_1 = (char *)&game_objects_data_385fd0 + value_2;
LABEL_8:
    call_anim_scene_method_2 = call_anim_scene_method(text_1, 5u, &value_3, 4u, buffer_1);
    return call_anim_scene_method_2 & (buffer_1[0] == 0);
}

// Script function that makes an entity enter an animation scene.
int64 PC_CALL animSceneEnter(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int value_2;
    int64 value_3, value_4, value_5;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, player_person_handle, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13;
    int128 wide_14, wide_15, wide_16;
    char *text_1;
    char *text_2;
    uint8 buffer_1[24];

    value_1 = arg_3;
    value_2 = arg_1;
    player_person_handle = *(uint128 *)arg_2;
    text_1 = 0;
    value_3 = 0;
    while (!value_2 || *(uint32 *)((char *)&game_objects_data_385fd0 + value_3) != value_2 || !(uint8)is_on_script_thread()) {
        value_3 += 96;
        if (value_3 == 1536)
            goto LABEL_8;
    }
    text_1 = (char *)&game_objects_data_385fd0 + value_3;
LABEL_8:
    wide_5 = 0;
    *(uint64 *)&wide_6 = 0;
    *((uint64 *)&wide_6 + 1) = value_1 | 0xBF80000000000000LL;
    *(uint64 *)buffer_1 = 9;
    *(uint32 *)&buffer_1[8] = 20000;
    *(uint64 *)&buffer_1[12] = block_16b2f0;
    *(uint32 *)&buffer_1[20] = -1082130432;
    wide_1 = player_person_handle;
    LOW32(value_4) = 0;
    if ((uint8)check_entity_exists(player_person_handle)) {
        LOW32(value_4) = 0;
        if ((uint8)call_anim_scene_method(text_1, 0xFu, 0, 0, (int64)&wide_5 + 8)) {
            *((uint64 *)text_1 + 10) = *(uint64 *)&buffer_1[16];
            wide_2 = wide_5;
            wide_3 = wide_6;
            *((uint128 *)text_1 + 4) = *(uint128 *)buffer_1;
            *((uint128 *)text_1 + 3) = wide_3;
            *((uint128 *)text_1 + 2) = wide_2;
            wide_4 = wide_1;
            text_2 = text_1 + 32;
            value_5 = 0;
            return *(uint64 *)call_game_native(0xF9BD99BB3DCD64FDLL, &wide_4, 3) != 0;
        }
    }
    return (uint32)value_4;
}

// Script function that sets a value of an animation scene.
int64 PC_CALL animSceneSet(int64 arg_1, int64 arg_2, int64 arg_3, double amount_1) {
    int value_1;
    int64 value_2, value_3, result, value_4, value_5, value_6;
    Vec128 vector_1;
    uint32 value_7, value_8;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    uint128 buffer_1[2];

    buffer_1[1] = 0;
    buffer_1[0] = (uint32)arg_2;
    if (amount_1 - amount_1 == 0.0) {
        value_1 = arg_1;
        switch ((int)arg_3) {
        case 1:
            *((uint64 *)&buffer_1[0] + 1) = *(uint128 *)&PUT_DOWN(mm_cmpneq_sd(*(Vec128 *)&amount_1, (Vec128)0LL)) & 1;
            text_1 = 0;
            value_2 = 0;
            while (!value_1 || *(uint32 *)((char *)&game_objects_data_385fd0 + value_2) != value_1 || !(uint8)is_on_script_thread()) {
                value_2 += 96;
                if (value_2 == 1536)
                    goto LABEL_32;
            }
            text_1 = (char *)&game_objects_data_385fd0 + value_2;
        LABEL_32:
            value_6 = (int64)text_1;
            value_7 = 6;
            goto LABEL_35;
        case 2:
            *((uint64 *)&buffer_1[0] + 1) = (uint32)(int)amount_1;
            text_4 = 0;
            value_5 = 0;
            while (!value_1 || *(uint32 *)((char *)&game_objects_data_385fd0 + value_5) != value_1 || !(uint8)is_on_script_thread()) {
                value_5 += 96;
                if (value_5 == 1536)
                    goto LABEL_34;
            }
            text_4 = (char *)&game_objects_data_385fd0 + value_5;
        LABEL_34:
            value_6 = (int64)text_4;
            value_7 = 10;
            goto LABEL_35;
        case 3:
            vector_1 = AS(Vec128, 0);
            *(float *)vector_1.m128i_i32 = amount_1;
            if ((float)(*(float *)vector_1.m128i_i32 - *(float *)vector_1.m128i_i32) != 0.0)
                goto LABEL_16;
            *((uint64 *)&buffer_1[0] + 1) = (uint32)mm_cvtsi128_si32(vector_1);
            text_2 = 0;
            value_3 = 0;
            while (!value_1 || *(uint32 *)((char *)&game_objects_data_385fd0 + value_3) != value_1 || !(uint8)is_on_script_thread()) {
                value_3 += 96;
                if (value_3 == 1536)
                    goto LABEL_39;
            }
            text_2 = (char *)&game_objects_data_385fd0 + value_3;
        LABEL_39:
            value_6 = (int64)text_2;
            value_7 = 8;
            value_8 = 4;
            goto LABEL_36;
        case 4:
            *((uint64 *)&buffer_1[0] + 1) = (uint32)(int)amount_1;
            text_3 = 0;
            value_4 = 0;
            break;
        default:
            goto LABEL_16;
        }
        while (!value_1 || *(uint32 *)((char *)&game_objects_data_385fd0 + value_4) != value_1 || !(uint8)is_on_script_thread()) {
            value_4 += 96;
            if (value_4 == 1536)
                goto LABEL_30;
        }
        text_3 = (char *)&game_objects_data_385fd0 + value_4;
    LABEL_30:
        value_6 = (int64)text_3;
        value_7 = 12;
    LABEL_35:
        value_8 = 3;
    LABEL_36:
        LOW8(result) = call_anim_scene_method(value_6, value_7, buffer_1, value_8, 0);
    } else {
    LABEL_16:
        LOW8(result) = 0;
    }
    return (uint8)result;
}

// Creates an animation scene at a position and keeps it in one of 16 slots.
int64 make_anim_scene(int64 arg_1, int64 *pointer_1) {
    uint32 value_1, value_4;
    int64 value_2, i, value_5, value_6, value_7, value_8;
    int value_3;
    int128 wide_1;
    uint32 *pointer_2;
    uint64 *pointer_3;
    int64 *pointer_4;

    value_1 = 0;
    if ((uint8)is_on_script_thread()) {
        if (pointer_1) {
            value_2 = -1;
            while ((float)(*((float *)pointer_1 + value_2 + 1) - *((float *)pointer_1 + value_2 + 1)) == 0.0) {
                if ((uint64)++value_2 > 2)
                    goto LABEL_6;
            }
        } else {
        LABEL_6:
            pointer_2 = 0;
            for (i = 0; i != 1536; i += 96) {
                if (!pointer_2) {
                    pointer_2 = (uint32 *)((char *)&game_objects_data_385fd0 + i);
                    if (*(uint32 *)((char *)&game_objects_data_385fd0 + i))
                        pointer_2 = 0;
                }
            }
            if (pointer_2) {
                value_5 = (uint32)arg_1;
                wide_1 = 0;
                value_1 = 0;
                value_6 = 0;
                value_7 = 1;
                value_8 = 0;
                pointer_3 = *(uint64 **)call_game_native(0x6E60C14FB1196778LL, &value_5, 5);
                pointer_4 = (int64 *)(pointer_2 + 2);
                if (hold_script_object_reference(pointer_3, (int64)(pointer_2 + 2))) {
                    *pointer_2 = ++game_objects_int_3865d0;
                    *((uint64 *)pointer_2 + 3) = *pointer_3;
                    value_1 = 0;
                    if ((uint8)call_anim_scene_method(pointer_2, 0xFu, 0, 0, 0)) {
                        if (pointer_1) {
                            value_3 = *((uint32 *)pointer_1 + 2);
                            value_4 = *((uint32 *)pointer_1 + 3);
                            value_7 = 2;
                            value_5 = *pointer_1;
                            LOW32(wide_1) = value_3;
                            *(uint64 *)((char *)&wide_1 + 4) = 0;
                            HIGH32(wide_1) = 0;
                            value_6 = value_4;
                            call_anim_scene_method(pointer_2, 4u, &value_5, 5u, 0);
                        }
                        return *pointer_2;
                    } else {
                        release_script_object_reference(pointer_4);
                        *((uint128 *)pointer_2 + 5) = 0;
                        *((uint128 *)pointer_2 + 4) = 0;
                        *((uint128 *)pointer_2 + 3) = 0;
                        *((uint128 *)pointer_2 + 2) = 0;
                        *((uint128 *)pointer_2 + 1) = 0;
                        *(uint128 *)pointer_2 = 0;
                        write_log_line_cc1cc(aAnimscenemakeW);
                    }
                } else {
                    write_log_line_cc1cc(aAnimscenemakeT, (uint32)arg_1);
                }
            } else {
                value_1 = 0;
                write_log_line_cc1cc(aAnimscenemakeD, 16);
            }
        }
    }
    return value_1;
}

// Checks a held scene is still the same object and calls its method.
int64 call_anim_scene_method(int64 arg_1, uint32 arg_2, int64 arg_3, uint32 arg_4, int64 arg_5) {
    uint64 *referenced_script_object;

    if (arg_1 && (referenced_script_object = (uint64 *)get_referenced_script_object((int *)(arg_1 + 8))) != 0 &&
        *referenced_script_object == AT(uint64, arg_1, 24))
        return call_anim_scene_method_105a60(referenced_script_object, arg_2, arg_3, arg_4, arg_5);
    else
        return 0;
}

// Releases a held animation scene and clears its slot.
int64 release_anim_scene(int64 arg_1) {
    int64 value_1;

    value_1 = 0;
    while (!(uint32)arg_1 || *(uint32 *)((char *)&game_objects_data_385fd0 + value_1) != (uint32)arg_1 || !(uint8)is_on_script_thread()) {
        value_1 += 96;
        if (value_1 == 1536)
            return 0;
    }
    release_script_object_reference((int64 *)((char *)&game_objects_data_385fd0 + value_1 + 8));
    *(uint128 *)((char *)&game_objects_data_385fd0 + value_1 + 80) = 0;
    *(uint128 *)((char *)&game_objects_data_385fd0 + value_1 + 64) = 0;
    *(uint128 *)((char *)&game_objects_data_385fd0 + value_1 + 48) = 0;
    *(uint128 *)((char *)&game_objects_data_385fd0 + value_1 + 32) = 0;
    *(uint128 *)((char *)&game_objects_data_385fd0 + value_1 + 16) = 0;
    *(uint128 *)((char *)&game_objects_data_385fd0 + value_1) = 0;
    return 1;
}

// Probably: calls method 0 on a held animation scene.
int64 start_anim_scene(int64 arg_1) {
    int64 value_1;
    char *text_1;

    text_1 = 0;
    value_1 = 0;
    while (!(uint32)arg_1 || *(uint32 *)((char *)&game_objects_data_385fd0 + value_1) != (uint32)arg_1 || !(uint8)is_on_script_thread()) {
        value_1 += 96;
        if (value_1 == 1536)
            return (uint8)call_anim_scene_method(text_1, 0, 0, 0, 0);
    }
    text_1 = (char *)&game_objects_data_385fd0 + value_1;
    return (uint8)call_anim_scene_method(text_1, 0, 0, 0, 0);
}

// Returns state flags and a value of a held animation scene.
int64 get_anim_scene_state(int64 arg_1, uint32 *pointer_1) {
    int64 value_1, result, value_3;
    char call_anim_scene_method_2, call_anim_scene_method_3, call_anim_scene_method_4;
    int value_2, value_4, value_5;
    uint8 call_anim_scene_method_5, call_anim_scene_method_6;
    char *text_1;
    uint8 buffer_1[16];
    uint32 buffer_2[4];
    uint64 buffer_3[6];

    text_1 = 0;
    value_1 = 0;
    while (!(uint32)arg_1 || *(uint32 *)((char *)&game_objects_data_385fd0 + value_1) != (uint32)arg_1 || !(uint8)is_on_script_thread()) {
        value_1 += 96;
        if (value_1 == 1536)
            goto LABEL_8;
    }
    text_1 = (char *)&game_objects_data_385fd0 + value_1;
LABEL_8:
    if (pointer_1) {
        *pointer_1 = 0;
        call_anim_scene_method_2 = call_anim_scene_method(text_1, 0xEu, 0, 0, buffer_2);
        result = 0xFFFFFFFFLL;
        if (!call_anim_scene_method_2)
            return result;
        *pointer_1 = buffer_2[0];
    } else {
        call_anim_scene_method_3 = call_anim_scene_method(text_1, 0xEu, 0, 0, buffer_2);
        result = 0xFFFFFFFFLL;
        if (!call_anim_scene_method_3)
            return result;
    }
    buffer_3[0] = 0;
    value_2 = 2;
    call_anim_scene_method_4 = call_anim_scene_method(text_1, 2u, buffer_3, 1u, buffer_1);
    value_3 = buffer_1[0];
    buffer_3[0] = 0;
    call_anim_scene_method_5 = call_anim_scene_method(text_1, 3u, buffer_3, 1u, buffer_1);
    value_4 = call_anim_scene_method_5 & (buffer_1[0] != 0);
    if (!call_anim_scene_method_4 || (value_5 = 4, !value_3)) {
        buffer_3[0] = 0;
        call_anim_scene_method_6 = call_anim_scene_method(text_1, 1u, buffer_3, 1u, buffer_1);
        value_2 = 2 * (call_anim_scene_method_6 & (buffer_1[0] != 0));
        value_5 = 0;
    }
    return value_4 | value_2 | (uint32)value_5;
}

// Reads one typed value of an animation scene as a double.
int64 get_anim_scene_value(int64 arg_1, int64 arg_2, int arg_3, double *pointer_1) {
    int64 result, value_2, value_3;
    int value_1;
    char call_anim_scene_method_2;
    double amount_1;
    uint32 value_4;
    char *text_1;
    float buffer_1[5];

    value_3 = (uint32)arg_2;
    result = 0;
    if (pointer_1) {
        *pointer_1 = 0.0;
        if ((uint32)(arg_3 - 5) >= 0xFFFFFFFC) {
            value_1 = 7;
            if (arg_3 != 1) {
                value_1 = 11;
                if (arg_3 != 2)
                    value_1 = 4 * (arg_3 == 4) + 9;
            }
            value_4 = value_1;
            value_2 = 0;
            while (!(uint32)arg_1 || *(uint32 *)((char *)&game_objects_data_385fd0 + value_2) != (uint32)arg_1 ||
                   !(uint8)is_on_script_thread()) {
                value_2 += 96;
                if (value_2 == 1536) {
                    text_1 = 0;
                    goto LABEL_13;
                }
            }
            text_1 = (char *)&game_objects_data_385fd0 + value_2;
        LABEL_13:
            call_anim_scene_method_2 = call_anim_scene_method(text_1, value_4, &value_3, 1u, buffer_1);
            result = 0;
            if (call_anim_scene_method_2) {
                switch (arg_3) {
                case 1:
                    if (LOW8(buffer_1[0]))
                        amount_1 = *(double *)&long_16d138;
                    else
                        amount_1 = 0.0;
                    break;
                case 2:
                    amount_1 = (double)LOW_INT32(buffer_1[0]);
                    break;
                case 4:
                    amount_1 = (double)LOW_INT32(buffer_1[0]);
                    break;
                default:
                    amount_1 = buffer_1[0];
                    break;
                }
                *pointer_1 = amount_1;
                return 1;
            }
        }
    }
    return result;
}

// Copies the handles of held animation scenes and returns their count.
int64 list_anim_scenes(int64 arg_1, int arg_2) {
    int64 result, i;
    int value_1;

    result = 0xFFFFFFFFLL;
    if (arg_2 >= 0 && (arg_1 || !arg_2)) {
        result = 0;
        for (i = 0; i != 1536; i += 96) {
            value_1 = *(uint32 *)((char *)&game_objects_data_385fd0 + i);
            if (value_1) {
                if ((int)result < arg_2)
                    *(uint32 *)(arg_1 + 4LL * (int)result) = value_1;
                result = (uint32)(result + 1);
            }
        }
    }
    return result;
}

// Removes dead entity owners at most once a second. Careful: this C does not know where the original gets xmm0_8
// from; the ELF uses the exact code.
int64 prune_entity_owners_periodically(void) {
    double amount_1;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    if ((uint32)get_game_tick_time() - game_objects_int_38eebc >= 0x3E8)
        prune_entity_owners();
    return apply_timecycle_overrides(amount_1);
}

// Script function that records which mod owns an entity.
int64 PC_CALL entityOwnerSet(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_6, value_8;
    uint32 value_3;
    int value_4, value_5, value_7;
    int128 player_person_handle;
    uint64 *pointer_1;

    value_1 = *(uint64 *)arg_1;
    value_2 = AT(uint64, arg_1, 8);
    value_3 = 0;
    if ((uint8)is_on_script_thread() && measure_text_length_limited(arg_2, 0x40u) <= 0x40) {
        value_4 = int_38eeb8;
        value_5 = -1;
        if (int_38eeb8 > 0) {
            pointer_1 = (uint64 *)(game_objects_long_38eeb0 + 8);
            value_6 = 0;
            while (*(pointer_1 - 1) != value_1 || *pointer_1 != value_2) {
                ++value_6;
                pointer_1 += 11;
                if (int_38eeb8 == value_6)
                    goto LABEL_10;
            }
            value_5 = value_6;
        }
    LABEL_10:
        if (arg_2 && *(uint8 *)arg_2) {
            *(uint64 *)&player_person_handle = value_1;
            *((uint64 *)&player_person_handle + 1) = value_2;
            if ((uint8)check_entity_exists(player_person_handle)) {
                if (game_objects_long_38eeb0 || (game_objects_long_38eeb0 = malloc(360448)) != 0) {
                    value_7 = int_38eeb8;
                    if (value_5 < 0 && int_38eeb8 == 4096) {
                        prune_entity_owners();
                        value_7 = int_38eeb8;
                    }
                    if (value_5 >= 0 || value_7 != 4096) {
                        if (value_5 < 0) {
                            int_38eeb8 = value_7 + 1;
                            value_5 = value_7;
                        }
                        value_8 = game_objects_long_38eeb0 + 88LL * value_5 + 16;
                        *(uint64 *)(value_8 - 16) = value_1;
                        *(uint64 *)(value_8 - 8) = value_2;
                        strlen();
                        memcpy_import();
                        return 1;
                    }
                }
            }
        } else if (value_5 >= 0) {
            --int_38eeb8;
            copy_memory((void *)(game_objects_long_38eeb0 + 88LL * (uint32)value_5),
                        (const void *)(game_objects_long_38eeb0 + 88LL * (value_4 - 1)), 0x58u);
            return 1;
        }
    }
    return value_3;
}

// Script function that returns an entity's owner name.
int64 PC_CALL entityOwnerGet(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int64 value_2, value_3, value_4, value_5, value_6;
    int128 player_person_handle;

    value_1 = arg_3;
    value_2 = *(uint64 *)arg_1;
    value_3 = AT(uint64, arg_1, 8);
    copy_text_to_buffer(&data_15b0c2, arg_2, arg_3);
    if ((uint8)is_on_script_thread() && int_38eeb8 > 0) {
        value_4 = 16;
        value_5 = 0;
        while (*(uint64 *)(game_objects_long_38eeb0 + value_4 - 16) != value_2 ||
               *(uint64 *)(game_objects_long_38eeb0 + value_4 - 8) != value_3) {
            ++value_5;
            value_4 += 88;
            if (int_38eeb8 == value_5)
                return 0;
        }
        if ((int)value_5 >= 0) {
            *(uint64 *)&player_person_handle = value_2;
            *((uint64 *)&player_person_handle + 1) = value_3;
            if ((uint8)check_entity_exists(player_person_handle))
                return copy_text_to_buffer(value_4 + game_objects_long_38eeb0, arg_2, value_1);
            value_6 = --int_38eeb8;
            copy_memory((void *)(value_4 + game_objects_long_38eeb0 - 16), (const void *)(game_objects_long_38eeb0 + 88 * value_6), 0x58u);
        }
    }
    return 0;
}

// Probably: copies entries of one of three entity pools.
int64 list_pool_objects(int64 arg_1, int64 arg_2, uint32 arg_3) {
    if ((uint32)arg_1 <= 2 && (arg_3 & 0x80000000) == 0 && (arg_2 || !arg_3) && (uint8)is_on_script_thread())
        return list_catalogue_keys((uint32)arg_1, arg_2, arg_3);
    else
        return 0xFFFFFFFFLL;
}

// Returns two counts of one of three entity pools. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
int64 get_pool_usage(int64 arg_1, uint32 *pointer_1, uint32 *pointer_2) {
    uint32 value_1;
    uint64 buffer_1[4];

    value_1 = 0;
    if ((uint32)arg_1 <= 2 && (uint8)get_catalogue_data_and_count(arg_1, buffer_1, (uint32 *)buffer_1 + 1)) {
        if (pointer_1)
            *pointer_1 = buffer_1[0];
        value_1 = 1;
        if (pointer_2)
            *pointer_2 = HIGH32(buffer_1[0]);
    }
    return value_1;
}

// Returns how many pool entries exist and the pool size.
int64 get_pool_statistics(int64 arg_1, uint32 *pointer_1, uint32 *pointer_2) {
    uint32 value_1;
    int value_2, value_3;
    int64 value_4, value_5, savedregs;
    char value_6;
    char *text_1;
    char *text_2;
    uint64 buffer_1[2];

    value_1 = 0;
    if ((uint32)arg_1 <= 2 && (uint8)is_on_script_thread()) {
        buffer_1[0] = 0;
        value_2 = 0;
        value_3 = *(uint32 *)call_game_native(0x9410969FAAADA3CBLL, buffer_1, 0);
        LOW32(value_4) = collect_pool_entities((uint32)arg_1, buffer_1);
        if ((int)value_4 > 0) {
            value_4 = (uint32)value_4;
            value_5 = 0;
            text_1 = &value_6;
            value_2 = 0;
            do {
                if (*((uint32 *)text_1 - 4) == value_3) {
                    if ((uint32)arg_1) {
                        if ((uint32)arg_1 == 1)
                            text_2 = (char *)&savedregs + 20 * value_5 - 1320;
                        else
                            text_2 = text_1;
                    } else {
                        text_2 = (char *)&savedregs + 20 * value_5 - 1316;
                    }
                    value_2 = *(uint32 *)text_2;
                }
                ++value_5;
                text_1 += 20;
                --value_4;
            } while (value_4);
        }
        if (pointer_1)
            *pointer_1 = value_2;
        if (pointer_2)
            *pointer_2 = game_objects_data_1a0860[(uint32)arg_1];
        return 1;
    }
    return value_1;
}

// Walks the three entity pools and copies their handles. Careful: this C does not know where the original gets
// rdx from; the ELF uses the exact code.
int64 collect_pool_entities(int64 arg_1, uint32 *pointer_1) {
    int value_1, list_catalogue_keys_2, list_pool_objects_2, value_8, value_9, value_13, value_14;
    int64 list_catalogue_keys_3, value_4, player_person_handle, value_5, player_person_handle_2, value_6, value_7, value_10, value_11,
        value_12, list_catalogue_keys_4, player_person_handle_3;
    uint32 value_2, value_3;
    uint64 malloc_2, malloc_3, malloc_4, malloc_5;
    int128 wide_1;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;

    pointer_5 = pointer_1;
    value_1 = arg_1;
    player_person_handle_3 = get_player_person_handle();
    value_2 = 0;
    value_3 = 0;
    value_13 = arg_1;
    do {
        if (value_1 < 0 || value_3 == value_1) {
            if ((uint8)is_on_script_thread()) {
                list_catalogue_keys_2 = list_catalogue_keys(value_3, 0, 0);
                if (list_catalogue_keys_2 > 0) {
                    list_catalogue_keys_3 = (uint32)list_catalogue_keys_2;
                    malloc_2 = malloc(16LL * (uint32)list_catalogue_keys_2);
                    if (malloc_2) {
                        malloc_3 = malloc_2;
                        value_14 = value_2;
                        list_pool_objects_2 = list_pool_objects(value_3, malloc_2, list_catalogue_keys_3);
                        malloc_4 = malloc_3;
                        if (list_pool_objects_2 > 0) {
                            if (list_pool_objects_2 < (int)list_catalogue_keys_3)
                                list_catalogue_keys_3 = (uint32)list_pool_objects_2;
                            value_4 = 0;
                            player_person_handle = player_person_handle_3;
                            list_catalogue_keys_4 = list_catalogue_keys_3;
                            malloc_5 = malloc_4;
                            do {
                                value_5 = *(uint64 *)(malloc_4 + 16 * value_4 + 8);
                                if (*(uint64 *)(malloc_4 + 16 * value_4) != player_person_handle || value_5 != value_11) {
                                    player_person_handle_2 = player_person_handle;
                                    *(uint64 *)&wide_1 = *(uint64 *)(malloc_4 + 16 * value_4);
                                    *((uint64 *)&wide_1 + 1) = value_5;
                                    value_12 = 0;
                                    if (*(uint8 *)call_game_native(0xB24B442EEC7E6F09LL, &wide_1, 2)) {
                                        wide_1 = *(uint128 *)(malloc_5 + 16 * value_4);
                                        value_12 = 0;
                                        value_6 = *(uint64 *)call_game_native(0x5B4D4934A2E49B9ELL, &wide_1, 2);
                                        if (value_14 <= 0) {
                                            LOW32(value_7) = 0;
                                            list_catalogue_keys_3 = list_catalogue_keys_4;
                                        } else {
                                            pointer_2 = pointer_5;
                                            value_7 = 0;
                                            list_catalogue_keys_3 = list_catalogue_keys_4;
                                            while (*pointer_2 != (uint32)value_6) {
                                                ++value_7;
                                                pointer_2 += 5;
                                                if (value_14 == value_7) {
                                                    LOW32(value_7) = value_14;
                                                    break;
                                                }
                                            }
                                        }
                                        if (!(uint32)value_6 || (uint32)value_7 == 64) {
                                            player_person_handle = player_person_handle_3;
                                            malloc_4 = malloc_5;
                                        } else {
                                            value_8 = value_14;
                                            if ((uint32)value_7 == value_14) {
                                                wide_1 = (uint32)value_6;
                                                value_9 = *(uint32 *)call_game_native(0xCA4D7C2F8DB34762LL, &wide_1, 1);
                                                value_14 = value_8 + 1;
                                                value_10 = 5LL * value_8;
                                                pointer_3 = pointer_5;
                                                pointer_5[value_10] = value_6;
                                                pointer_3[value_10 + 1] = value_9;
                                                *(uint64 *)&pointer_3[value_10 + 2] = 0;
                                                pointer_3[value_10 + 4] = 0;
                                            }
                                            list_catalogue_keys_3 = list_catalogue_keys_4;
                                            if (value_3) {
                                                player_person_handle = player_person_handle_3;
                                                malloc_4 = malloc_5;
                                                if (value_3 == 1)
                                                    pointer_4 = &pointer_5[5 * (uint32)value_7 + 2];
                                                else
                                                    pointer_4 = &pointer_5[5 * (uint32)value_7 + 4];
                                            } else {
                                                pointer_4 = &pointer_5[5 * (uint32)value_7 + 3];
                                                player_person_handle = player_person_handle_3;
                                                malloc_4 = malloc_5;
                                            }
                                            ++*pointer_4;
                                        }
                                    } else {
                                        malloc_4 = malloc_5;
                                        player_person_handle = player_person_handle_2;
                                        list_catalogue_keys_3 = list_catalogue_keys_4;
                                    }
                                }
                                ++value_4;
                            } while (value_4 != list_catalogue_keys_3);
                        }
                        free();
                        value_1 = value_13;
                        value_2 = value_14;
                    }
                }
            }
        }
        ++value_3;
    } while (value_3 != 3);
    return value_2;
}

// Copies handles of all pooled entities up to a limit.
int64 list_world_entities(int64 arg_1, int arg_2) {
    int value_1, collect_pool_entities_2;
    uint32 value_2;
    uint32 buffer_1[328];

    value_1 = arg_2;
    value_2 = -1;
    if ((uint8)is_on_script_thread() && (arg_1 || arg_2 <= 0)) {
        collect_pool_entities_2 = collect_pool_entities(0xFFFFFFFFLL, buffer_1);
        value_2 = collect_pool_entities_2;
        if (collect_pool_entities_2 < arg_2)
            value_1 = collect_pool_entities_2;
        if (value_1 > 0)
            memcpy_import();
    }
    return value_2;
}

// Drops owner records of entities that no longer exist.
int64 prune_entity_owners() {
    int64 value_1, value_3, result;
    uint64 value_2;

    if (int_38eeb8 > 0) {
        value_1 = 88LL * (uint32)int_38eeb8;
        value_2 = (uint32)int_38eeb8 + 1LL;
        do {
            if (!(uint8)check_entity_exists(*(uint128 *)(game_objects_long_38eeb0 + value_1 - 88))) {
                value_3 = --int_38eeb8;
                copy_memory((void *)(game_objects_long_38eeb0 + value_1 - 88), (const void *)(game_objects_long_38eeb0 + 88 * value_3),
                            0x58u);
            }
            --value_2;
            value_1 -= 88;
        } while (value_2 > 1);
    }
    result = get_game_tick_time();
    game_objects_int_38eebc = result;
    return result;
}

// Copies the entities owned by a named mod.
int64 list_owned_entities(uint8 *pointer_1, int64 arg_1, int arg_2) {
    int value_1;
    int64 value_2, value_3;

    value_1 = 0;
    if ((uint8)is_on_script_thread()) {
        prune_entity_owners();
        value_2 = (uint32)int_38eeb8;
        if (int_38eeb8 > 0) {
            value_3 = game_objects_long_38eeb0 + 16;
            value_1 = 0;
            do {
                if (!pointer_1 || !*pointer_1 || !(uint32)strcmp()) {
                    if (arg_1 && value_1 < arg_2)
                        *(uint128 *)(arg_1 + 16LL * value_1) = *(uint128 *)(value_3 - 16);
                    ++value_1;
                }
                value_3 += 88;
                --value_2;
            } while (value_2);
        }
    }
    return (uint32)value_1;
}

// Returns a pointer to a positive float at offset 628 of an entity.
float *get_entity_float_field(int64 arg_1) {
    int is_handle_of_type_2;
    int64 object;
    float *value_1;

    is_handle_of_type_2 = is_handle_of_type((uint128 *)arg_1);
    if (!is_handle_of_type_2)
        return 0;
    object = get_object_from_handle(is_handle_of_type_2, 1);
    if (!object)
        return 0;
    value_1 = (float *)(object + 628);
    if (!is_memory_readable(object + 628, 4) || *value_1 <= 0.0)
        return 0;
    if ((float)(*value_1 - *value_1) != 0.0)
        return 0;
    return value_1;
}

// Stores the address of the game's part index and clears noted ids.
void set_part_sheet_index(int64 arg_1) {
    game_objects_long_3f42a0 = arg_1;
    game_objects_int_3f42a8 = 0;
    game_objects_int_3f42ac = 0;
}

// Tells whether a 64-bit part id is already in the game's index.
int64 is_part_in_sheet_index(uint64 arg_1) {
    uint32 value_1, value_4, value_5;
    int64 value_2, value_3, value_6, value_7;

    LOW8(value_1) = 1;
    if (game_objects_long_3f42a0) {
        memcpy_import();
        if ((uint32)(value_7 - 1048577) >= 0xFFF00000) {
            memcpy_import();
            value_2 = value_7;
            if ((uint64)(value_7 - 0x10000) >= 0x7FFFFFFF0000LL || (memcpy_import(), value_3 = (uint32)value_7, !(uint32)value_7)) {
            LABEL_7:
                memcpy_import();
                if ((uint64)(value_7 - 0x10000) < 0x7FFFFFFF0000LL) {
                    memcpy_import();
                    value_1 = 0;
                    if (!(uint16)value_7)
                        return value_1;
                    value_4 = (uint16)value_7;
                    do {
                        while (1) {
                            value_5 = (value_4 - value_1) >> 1;
                            if (*(uint64 *)(value_7 + 16LL * (value_5 + value_1)) < arg_1)
                                break;
                            value_4 = value_5 + value_1;
                            if (value_1 >= value_5 + value_1)
                                goto LABEL_13;
                        }
                        value_1 += value_5 + 1;
                    } while (value_1 < value_4);
                LABEL_13:
                    if (value_1 < (uint16)value_7) {
                        value_6 = 16LL * value_1;
                        if (AT(uint64, value_7, value_6) == arg_1) {
                            LOW8(value_1) = ((uint32)0x3FFFFFLL & ~*(uint32 *)(value_7 + value_6 + 8)) != 0;
                            return value_1;
                        }
                    }
                }
                return 0;
            }
            while (1) {
                memcpy_import();
                if (value_7 == arg_1)
                    break;
                value_2 += 8;
                if (!--value_3)
                    goto LABEL_7;
            }
        }
    }
    return value_1;
}

// Sums the part counts over the index's groups.
int64 count_sheet_index_parts(void) {
    uint32 value_1, value_5;
    int64 value_2, value_4;
    int value_3;

    value_1 = 0;
    if (game_objects_long_3f42a0) {
        memcpy_import();
        if (value_5 - 1048577 >= 0xFFF00000) {
            value_2 = 0;
            value_1 = 0;
            do {
                memcpy_import();
                value_3 = 0;
                if ((uint64)(value_4 - 0x10000) >> 16 <= 0x7FFFFFFE) {
                    memcpy_import();
                }
                value_1 += value_3;
                value_2 += 88;
            } while (88LL * value_5 != value_2);
        }
    }
    return value_1;
}

// Collects part entries of the index into a buffer.
int64 list_sheet_index_parts(int64 arg_1, uint32 arg_2) {
    uint32 value_1, value_7, value_19, value_21;
    int64 value_2, value_10, value_13, value_14, value_17;
    uint64 value_3, value_4, value_5, value_6, value_8, value_9, value_11, value_15, value_16, value_18;
    int value_12;
    int16 value_20;

    if (game_objects_long_3f42a0) {
        memcpy_import();
        value_1 = value_19;
        value_21 = 0;
        if (value_19 >= 0x100001)
            value_1 = 0;
        if (value_1 && (int)arg_2 > 0) {
            value_2 = value_1;
            value_3 = arg_2;
            value_4 = 0;
            value_5 = 0;
            value_21 = 0;
            value_17 = value_1;
            value_18 = arg_2;
            do {
                if ((value_2 * value_4) >> 32)
                    value_6 = value_2 * value_4 / value_3;
                else
                    LOW32(value_6) = (int)value_2 * (int)value_4 / (uint32)value_3;
                value_7 = value_2 * ++value_4;
                if ((value_2 * value_4) >> 32) {
                    value_8 = value_2 * value_4 / value_3;
                    if ((uint32)value_6 < (uint32)value_8)
                        goto LABEL_16;
                } else {
                    LOW32(value_8) = value_7 / (uint32)value_3;
                    if ((uint32)value_6 < value_7 / (uint32)value_3) {
                    LABEL_16:
                        value_15 = value_4;
                        value_16 = value_5;
                        if (HIGH32(value_5))
                            value_9 = value_5 / value_3;
                        else
                            LOW32(value_9) = (uint32)value_5 / (uint32)value_3;
                        value_10 = (uint32)value_9;
                        value_11 = (uint32)value_8;
                        while (1) {
                            memcpy_import();
                            if ((uint64)(value_14 - 0x10000) >> 16 <= 0x7FFFFFFE) {
                                memcpy_import();
                                if (value_20) {
                                    value_12 = AT(uint32, value_14, 8);
                                    if (((uint32)0x3FFFFFLL & ~value_12) != 0)
                                        break;
                                }
                            }
                            if (++value_10 >= value_11)
                                goto LABEL_7;
                        }
                        value_13 = (int)value_21++;
                        value_13 *= 16;
                        AT(uint64, arg_1, value_13) = *(uint64 *)value_14;
                        *(uint32 *)(arg_1 + value_13 + 8) = value_12;
                    LABEL_7:
                        value_2 = value_17;
                        value_3 = value_18;
                        value_4 = value_15;
                        value_5 = value_16;
                    }
                }
                value_5 += value_2;
            } while (value_4 < value_3);
        }
    } else {
        return 0;
    }
    return value_21;
}

// Computes how many bytes the part index occupies.
int64 get_sheet_index_size(uint64 arg_1) {
    uint32 value_1;
    int64 value_2;
    int value_3;
    uint16 value_4;

    value_1 = 0;
    if (game_objects_long_3f42a0) {
        memcpy_import();
        if ((uint32)(value_3 - 1048577) >= 0xFFF00000) {
            memcpy_import();
            value_1 = 512;
            if ((uint64)(value_2 - 0x10000) >> 16 <= 0x7FFFFFFE) {
                memcpy_import();
                return 16 * (uint32)value_4 + 512;
            }
        }
    }
    return value_1;
}

// Inserts a part id and its value into a free slot of the game's index.
int64 add_part_to_sheet_index(int64 *pointer_1, int64 arg_1) {
    uint32 value_1, value_2, value_8, value_9, value_12, value_13, value_18;
    uint64 value_3, value_4, value_7;
    int64 value_5, value_11, value_14, value_16, value_17;
    int value_6, value_15, value_19, value_20;
    bool value_10, value_21;
    uint16 value_22;

    value_1 = 0;
    if (game_objects_long_3f42a0) {
        memcpy_import();
        value_2 = value_18;
        if (value_18 >= 0x100001)
            value_2 = 0;
        if (arg_1) {
            if (value_2) {
                value_3 = *pointer_1;
                if (*pointer_1) {
                    if (((uint32)0x3FFFFFLL & ~*((uint32 *)pointer_1 + 2)) == 0 || (uint8)is_part_in_sheet_index(value_3))
                        return 0;
                    if (HIGH32(*pointer_1))
                        value_4 = *pointer_1 % (uint64)value_2;
                    else
                        value_4 = (uint32)*pointer_1 % value_2;
                    value_5 = game_objects_long_3f42a0 + 8 + 88 * value_4;
                    memcpy_import();
                    value_6 = 32;
                    if ((uint64)(value_16 - 0x10000) >> 16 > 0x7FFFFFFE) {
                        value_17 = value_5;
                        value_1 = 0;
                        value_20 = 0;
                    } else {
                        memcpy_import();
                        value_1 = 0;
                        if (value_22 > 0xFFDFu)
                            return value_1;
                        value_17 = value_5;
                        if (!value_22) {
                            value_20 = 0;
                            value_21 = 0;
                            value_6 = 32;
                            goto LABEL_26;
                        }
                        value_7 = *pointer_1;
                        value_1 = 0;
                        value_8 = value_22;
                        do {
                            while (1) {
                                value_9 = (value_8 - value_1) >> 1;
                                if (*(uint64 *)(value_16 + 16LL * (value_9 + value_1)) < value_7)
                                    break;
                                value_8 = value_9 + value_1;
                                if (value_1 >= value_9 + value_1)
                                    goto LABEL_21;
                            }
                            value_1 += value_9 + 1;
                        } while (value_1 < value_8);
                    LABEL_21:
                        value_6 = value_22 + 32;
                        value_20 = value_22;
                        if (value_1 < value_22) {
                            value_10 = *(uint64 *)(value_16 + 16LL * value_1) == value_7;
                        LABEL_25:
                            value_21 = value_10;
                        LABEL_26:
                            value_19 = value_6;
                            value_11 = 0;
                            memset();
                            value_12 = value_1 + value_21;
                            if (value_1) {
                                value_11 = value_1;
                                value_1 = value_21;
                                memcpy_import();
                            }
                            value_13 = *((uint32 *)pointer_1 + 2);
                            value_14 = 16 * value_11;
                            AT(uint64, arg_1, value_14) = *pointer_1;
                            *(uint64 *)(arg_1 + value_14 + 8) = value_13;
                            value_15 = value_20;
                            if (value_20 != value_12) {
                                memcpy_import();
                                value_15 = value_20;
                            }
                            atomic_exchange((volatile int64 *)(value_17 + 72), arg_1);
                            atomic_exchange((volatile int32 *)(value_17 + 80), (value_19 << 16) | (!value_21 + value_15));
                            LOW8(value_1) = 1;
                            return value_1;
                        }
                    }
                    value_10 = 0;
                    goto LABEL_25;
                }
            }
        }
    }
    return value_1;
}

// Remembers up to 16 part ids the game asked for but does not know.
uint64 note_missing_part_id(uint64 arg_1) {
    uint64 result, value_3;
    int64 value_1, value_2;
    int value_4;

    result = HIGH32(arg_1);
    if (HIGH32(arg_1)) {
        if (game_objects_int_3f42ac != 16) {
            result = is_part_in_sheet_index(arg_1);
            if (!(uint8)result) {
                result = (uint32)game_objects_int_3f42a8;
                if (game_objects_int_3f42a8 <= 0) {
                LABEL_10:
                    ++game_objects_int_3f42a8;
                    value_4 = result + 255;
                    if ((result & 0x80000000) == 0LL)
                        value_4 = result;
                    game_objects_data_3f42b0[(int)(result - (value_4 & 0xFFFFFF00))] = arg_1;
                    result = game_objects_int_3f42ac++;
                    game_objects_data_3f4ab0[result] = arg_1;
                } else {
                    value_1 = 256;
                    if (game_objects_int_3f42a8 < 256)
                        value_1 = (uint32)game_objects_int_3f42a8;
                    value_2 = 8 * value_1;
                    value_3 = 0;
                    while (game_objects_data_3f42b0[value_3 / 8] != arg_1) {
                        value_3 += 8LL;
                        if (value_2 == value_3)
                            goto LABEL_10;
                    }
                }
            }
        }
    }
    return result;
}

// Hands out and removes noted unknown part ids.
int64 take_missing_part_ids(int64 arg_1, uint32 arg_2) {
    if (game_objects_int_3f42ac < (int)arg_2)
        arg_2 = game_objects_int_3f42ac;
    memcpy_import();
    memmove();
    game_objects_int_3f42ac -= arg_2;
    return arg_2;
}

// Notes on a wanted entry that its id appeared, with tick and count.
void mark_matching_part_seen(int64 *pointer_1, int64 arg_1, uint32 arg_2, int64 arg_3) {
    int64 value_1, value_2, value_3, value_4, value_6;
    bool value_5;

    if (arg_2) {
        value_1 = *pointer_1;
        value_2 = arg_3 + 1;
        value_3 = 8LL * arg_2;
        value_4 = 0;
        do {
            if (AT(uint64, arg_1, value_4) == value_1) {
                value_5 = 1;
                if (!*((uint8 *)pointer_1 + 20)) {
                    value_6 = pointer_1[1];
                    if (value_6)
                        value_5 = (uint64)(value_2 - value_6) < 9;
                    else
                        value_5 = 0;
                }
                *((uint8 *)pointer_1 + 20) = value_5;
                pointer_1[1] = value_2;
                ++*((uint32 *)pointer_1 + 4);
            }
            value_4 += 8;
            ++value_2;
        } while (value_3 != value_4);
    }
}

// Probably: asks a game function for the record with an id and validates it.
uint64 find_record_by_id(int arg_1) {
    uint64 result, value_1, value_2;

    result = 0;
    if (arg_1 && *((uint64 *)&world_block_484630 + 1)) {
        value_1 = (*((int64(**)(void)) & world_block_484630 + 1))();
        value_2 = 0;
        if (value_1 >= 0x10000 && (value_1 & 7) == 0) {
            memcpy_import();
        }
        result = 0;
        if ((value_2 & 7) == 0)
            result = value_2;
        if (value_2 < 0x10000)
            return 0;
    }
    return result;
}

// Probably: writes the ids of a game list to a buffer and returns the count.
int64 list_record_ids(int64 arg_1, int arg_2) {
    int value_1, value_4;
    uint64 value_2, value_3;

    if (!(uint64)block_484650)
        return 0;
    memcpy_import();
    if (value_3 < 0x10000 || (value_3 & 7) != 0) {
        return 0;
    } else {
        memcpy_import();
        value_4 = 0;
        memcpy_import();
        if ((uint32)(value_3 - 1) <= 0xFFF) {
            memcpy_import();
            value_1 = 0;
            value_2 = 0;
            value_4 = 0;
            do {
                memcpy_import();
                if ((uint32)value_3) {
                    memcpy_import();
                    if ((uint8)value_3) {
                        memcpy_import();
                        if ((uint32)value_3) {
                            memcpy_import();
                            if (value_3 >= 0x10000 && (value_3 & 7) == 0) {
                                if (value_4 < arg_2) {
                                    memcpy_import();
                                    *(uint32 *)(arg_1 + 4LL * value_4) = value_3;
                                }
                                ++value_4;
                            }
                        }
                    }
                }
                ++value_2;
                value_1 += 4;
            } while (value_2 < (uint32)value_3);
        }
    }
    return (uint32)value_4;
}

// Probably: returns a record for an id after checking a float value is in range.
int64 get_validated_float_record(int arg_1) {
    int64 result, value_2;
    uint64 value_1, value_3;

    result = 0;
    if (arg_1) {
        if (*((uint64 *)&world_block_484630 + 1)) {
            value_1 = (*((int64(**)(void)) & world_block_484630 + 1))();
            result = 0;
            if (value_1 >= 0x10000 && (value_1 & 7) == 0) {
                memcpy_import();
                result = 0;
                if (value_3 >= 0x10000 && (value_3 & 7) == 0) {
                    memcpy_import();
                    value_2 = value_3;
                    memcpy_import();
                    result = 0;
                    if (*(float *)&value_3 >= 0.0 && *(float *)&int_16c9f4 >= *(float *)&value_3) {
                        memcpy_import();
                        result = 0;
                        if (*(float *)&value_3 >= 0.0 && *(float *)&int_16c9f4 >= *(float *)&value_3) {
                            memcpy_import();
                            result = 0;
                            if (*(float *)&value_3 >= 0.0 && *(float *)&int_16c9f4 >= *(float *)&value_3) {
                                memcpy_import();
                                if (*(float *)&int_16c9f4 < *(float *)&value_3)
                                    value_2 = 0;
                                if (*(float *)&value_3 < 0.0)
                                    return 0;
                                return value_2;
                            }
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Turns a 16-byte handle into a validated object value.
int64 resolve_handle_pair(uint128 *player_person_handle) {
    uint32 value_1;
    int128 wide_1;

    value_1 = 0;
    if (long_4891f0) {
        if (*(uint64 *)player_person_handle) {
            wide_1 = *player_person_handle;
            if ((uint64)(long_4891f0(&wide_1) - 0x10000) >> 16 <= 0x7FFFFFFE) {
                memcpy_import();
                return (uint32)wide_1;
            }
        }
    }
    return value_1;
}

// Returns the object pointer behind a 16-byte handle.
int64 resolve_object_pointer(int128 *pointer_1) {
    int64 result, value_1;
    int128 wide_1;

    result = 0;
    if (long_4891f0 && *(uint64 *)pointer_1) {
        wide_1 = *pointer_1;
        value_1 = long_4891f0(&wide_1);
        result = 0;
        if ((uint64)(value_1 - 0x10000) >> 16 < 0x7FFFFFFF)
            return value_1;
    }
    return result;
}

// Returns the object behind a handle if it is of the asked type.
int64 resolve_object_of_type(uint128 *pointer_1, uint32 arg_1) {
    int64 result, value_1, value_2;
    char value_3;
    int128 wide_1;

    result = 0;
    if (long_4891f0 && *(uint64 *)pointer_1) {
        wide_1 = *pointer_1;
        value_1 = long_4891f0(&wide_1);
        if ((uint64)(value_1 - 0x10000) >> 16 > 0x7FFFFFFE) {
            return 0;
        } else {
            value_2 = value_1;
            memcpy_import();
            memcpy_import();
            value_3 = ((int64 (*)(int64, uint64))wide_1)(value_2, arg_1);
            result = 0;
            if (value_3)
                return value_2;
        }
    }
    return result;
}

// Checks through the object's test function whether a handle has the stored type.
int64 is_handle_of_type(uint128 *pointer_1) {
    uint32 value_1, value_2;
    int64 value_3;
    uint128 buffer_1[3];

    value_1 = 0;
    if (long_4891f0) {
        if (*(uint64 *)pointer_1) {
            value_2 = game_objects_int_4891f8;
            buffer_1[0] = *pointer_1;
            value_3 = long_4891f0(buffer_1);
            if ((uint64)(value_3 - 0x10000) >> 16 <= 0x7FFFFFFE) {
                memcpy_import();
                memcpy_import();
                if ((*(uint8(**)(int64, uint64)) & buffer_1[0])(value_3, value_2)) {
                    memcpy_import();
                    return LOW32(buffer_1[0]);
                }
            }
        }
    }
    return value_1;
}

// Returns the pointer at offset 8 if it is in a valid range.
int64 read_valid_pointer_field(int64 arg_1) {
    int64 result;
    uint32 value_1;

    result = 0;
    if ((uint64)(AT(uint64, arg_1, 8) - 0x10000LL) >> 16 <= 0x7FFFFFFE) {
        memcpy_import();
        return value_1;
    }
    return result;
}

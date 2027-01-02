// ============================================================================
//  Vehicles
//  Vehicles for the mods: making, painting, driving, damage.
//
//  In this file:
//    Vehicles                                     84
// ============================================================================

#include "functions.h"

// ============================================================================
//  Vehicles
// ============================================================================

// Tells whether an object has the component looked up by a stored hash.
bool is_entity_vehicle_component(int64 arg_1) {
    return vehicles_long_21d250 && resolve_object_of_type((uint128 *)arg_1, int_21d208) != 0;
}

// Returns a value of the component found on an object, or 0.
int64 get_vehicle_component_value(int64 arg_1) {
    int64 value_1;

    if (!vehicles_long_21d250)
        return 0;
    if (!resolve_object_of_type((uint128 *)arg_1, int_21d208))
        return 0;
    memcpy_import();
    return value_1;
}

// Probably: searches a list for a key and returns it with its index.
int64 find_vehicle_model_entry(uint64 arg_1, uint32 *pointer_1) {
    int64 result, value_1, value_3, value_8;
    uint64 i, j;
    uint32 value_2, value_6, value_7;
    int value_4, value_5;

    if (!vehicles_long_21d210)
        return 0;
    memcpy_import();
    result = 0;
    if (arg_1 && value_5) {
        memcpy_import();
        if (!value_6)
            return 0;
        value_1 = 0;
        for (i = 0; i < value_6; ++i) {
            memcpy_import();
            if (value_8 == arg_1)
                break;
            value_1 += 8;
        }
        if (value_6 <= (uint32)i)
            return 0;
        memcpy_import();
        value_2 = (uint32)0x3FFFFFLL & value_8;
        if (value_7) {
            value_3 = 0;
            for (j = 0; j < value_7; ++j) {
                memcpy_import();
                if (((uint32)0x3FFFFFLL & (uint32)value_8) == value_2)
                    return 0;
                value_3 += 4;
            }
        }
        memcpy_import();
        memcpy_import();
        result = 0;
        if (value_2 != (uint32)0x3FFFFFLL && value_8) {
            memcpy_import();
            value_4 = (uint8)value_8;
            if (_bittest(&value_4, value_8 & 7)) {
                if (pointer_1)
                    *pointer_1 = value_2;
                memcpy_import();
                memcpy_import();
                return value_8;
            }
            return 0;
        }
    }
    return result;
}

// Returns the game vehicle object of a handle.
int64 get_vehicle_by_handle(int arg_1) {
    if (arg_1 && vehicles_long_21d250)
        return ((long (*)())vehicles_long_21d250)();
    else
        return 0;
}

// Probably: resolves a vehicle handle and passes a data buffer to a game function.
void apply_vehicle_data_buffer(int64 handle_pair, int64 arg_1, uint32 arg_2, uint8 arg_3) {
    int64 value_1, value_2, value_3;
    uint8 value_5;
    void (*value_4)(int64, int64, uint64, uint64, uint64);

    if ((uint32)handle_pair) {
        if (vehicles_long_21d250) {
            value_5 = HIGH8(vehicles_long_21d250);
            value_1 = ((long (*)())vehicles_long_21d250)(handle_pair);
            if (value_1) {
                value_2 = value_1;
                value_3 = vehicles_long_21d248((uint32)handle_pair);
                if (arg_2) {
                    if (arg_1 && value_3) {
                        value_4 = (void (*)(int64, int64, uint64, uint64, uint64))vehicles_long_21d258;
                        if (!arg_3) {
                            memcpy_import();
                            arg_3 = value_5;
                        }
                        value_4(value_2, arg_1, arg_2, arg_3, 0);
                    }
                }
            }
        }
    }
}

// Probably: calls a game function on a vehicle with two numbers.
void *set_vehicle_part_value(int64 arg_1, uint32 arg_2, uint32 arg_3) {
    int64 (*result)(uint64);

    if ((uint32)arg_1) {
        result = vehicles_long_21d250;
        if (vehicles_long_21d250) {
            result = (int64 (*)(uint64))((long (*)())vehicles_long_21d250)(arg_1);
            if (result)
                return (int64 (*)(uint64))vehicles_long_21d260((uint32)arg_1, arg_2, arg_3);
        }
    }
    return result;
}

// Probably: clears a three-value record and lets the game fill it.
int64 read_vehicle_vector_value(int64 arg_1) {
    int64 result;

    *(uint64 *)arg_1 = 0;
    AT(uint32, arg_1, 8) = 0;
    if (vehicles_long_21d250)
        return vehicles_long_21d268();
    return result;
}

// Probably: passes a copied three-value record to a game function.
int64 apply_vehicle_vector_value(int64 *pointer_1) {
    int64 value_1;
    int value_2;

    value_2 = *((uint32 *)pointer_1 + 2);
    value_1 = *pointer_1;
    if (vehicles_long_21d250)
        return vehicles_long_21d270(&value_1);
    else
        return 0;
}

// Probably: runs a many-argument game test with a position and returns yes or no. Careful: this C does not know
// where the original gets r8, r9, rcx from; the ELF uses the exact code.
bool test_vehicle_at_position(int64 *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_3, value_4;
    int value_5;
    uint8 buffer_1[80];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (!vehicles_long_21d250)
        return 0;
    value_5 = *((uint32 *)pointer_1 + 2);
    value_4 = *pointer_1;
    ((int64 (*)())memset)(buffer_1, 0, sizeof(buffer_1));
    return ((int64 (*)(int64 *, uint64, uint8 *, int64, int64, int64, uint64, uint64, uint64, uint64, uint64, uint64, uint64,
                       uint64))vehicles_long_21d278)(&value_4, 0, buffer_1, value_1, value_2, value_3, 0, 0, 0, 0, 0, 0, 0, 0) != 0;
}

// Probably: clears a three-value record and lets another game function fill it.
int64 read_vehicle_second_vector(int64 arg_1) {
    int64 result;

    *(uint64 *)arg_1 = 0;
    AT(uint32, arg_1, 8) = 0;
    if (vehicles_long_21d250)
        return vehicles_long_21d230();
    return result;
}

// Probably: forwards a lookup on a vehicle to a game function.
int64 get_vehicle_vector_lookup(int64 arg_1) {
    int64 value_1;
    uint32 value_2;

    memcpy_import();
    memcpy_import();
    if (vehicles_long_21d250)
        return vehicles_long_21d238(value_1, value_2);
    else
        return 0;
}

// Probably: finds a vehicle component and starts a game action with many arguments.
int64 start_vehicle_game_action(int64 arg_1, int64 arg_2, uint8 arg_3, int64 arg_4) {
    int64 object, object_2, value_1;
    uint32 value_2;

    if (!vehicles_long_21d250)
        return 0;
    object = resolve_object_of_type((uint128 *)arg_1, int_21d208);
    if (!object)
        return 0;
    object_2 = object;
    memcpy_import();
    memcpy_import();
    if (!vehicles_long_21d250 || !vehicles_long_21d238(value_1, value_2))
        return 0;
    memcpy_import();
    memcpy_import();
    return vehicles_long_21d240(object_2, value_1, value_2, arg_3, 0, arg_4, 0, 0, 0, 0, 0, 0, 0, 0, 0);
}

// Collects up to a given count of matching entries from a vehicle's list.
int64 list_vehicle_extra_entries(int64 arg_1, int64 arg_2, int arg_3) {
    int64 value_1, value_4;
    int value_2;
    uint64 value_3;

    if (get_vehicle_entry_container(arg_1)) {
        memcpy_import();
        value_1 = value_4;
        memcpy_import();
        memcpy_import();
        value_2 = 0;
        if ((uint32)(value_4 - 1) <= 0xFFF) {
            value_2 = 0;
            value_3 = 1;
            do {
                memcpy_import();
                if (HIGH32(value_4) == 770636509) {
                    memcpy_import();
                    if (value_2 < arg_3) {
                        *(uint32 *)(arg_2 + 8LL * value_2) = value_4;
                        *(uint32 *)(arg_2 + 8LL * value_2 + 4) = value_4;
                    }
                    ++value_2;
                }
                if ((uint32)value_4 > 0x1000)
                    break;
                value_1 += 12;
            } while (value_3++ < (uint32)value_4);
        }
    } else {
        return (uint32)-1;
    }
    return (uint32)value_2;
}

// Returns the list object of a vehicle component when present.
int64 get_vehicle_entry_container(int64 arg_1) {
    int64 result;

    result = 0;
    if (vehicles_long_21d2d8 && vehicles_long_21d250) {
        if (resolve_object_of_type((uint128 *)arg_1, int_21d208))
            memcpy_import();
        return 0;
    }
    return result;
}

// Finds one entry of a vehicle list by id and returns its value.
char read_vehicle_entry_value(int64 arg_1, int arg_2, uint32 *pointer_1) {
    int64 value_1, value_3;
    uint64 value_2;
    char result;
    uint32 *pointer_2;

    if (!get_vehicle_entry_container(arg_1))
        return 0;
    memcpy_import();
    value_1 = value_3;
    memcpy_import();
    memcpy_import();
    if ((uint32)(value_3 - 1) > 0xFFF)
        return 0;
    pointer_2 = pointer_1;
    value_2 = 1;
    while (1) {
        memcpy_import();
        if (HIGH32(value_3) == 770636509) {
            memcpy_import();
            if ((uint32)value_3 == arg_2)
                break;
        }
        result = 0;
        if ((uint32)value_3 <= 0x1000) {
            value_1 += 12;
            if (value_2++ < (uint32)value_3)
                continue;
        }
        return result;
    }
    *pointer_2 = value_3;
    return 1;
}

// Writes a value to a vehicle list entry and checks that it took.
bool set_vehicle_entry_value(int64 arg_1, int64 arg_2, float amount_1) {
    int64 vehicle_entry_container;
    float amount_2, amount_3;
    char value_1;

    amount_3 = amount_1;
    if (!read_vehicle_entry_value(arg_1, arg_2, &amount_2))
        return 0;
    vehicle_entry_container = get_vehicle_entry_container(arg_1);
    vehicles_long_21d2d8(vehicle_entry_container, (uint32)arg_2, amount_3);
    memcpy_import();
    if (value_1) {
        if (read_vehicle_entry_value(arg_1, arg_2, &amount_2) && *(float *)&int_16ca18 > (float)(amount_2 - amount_3))
            return *(float *)&int_16ca18 > (float)(amount_3 - amount_2);
        return 0;
    }
    return 1;
}

// Asks the game for a value and a flag for a small index. Careful: this C does not know where the original gets
// rax from; the ELF uses the exact code.
int64 get_vehicle_state_flag(uint8 arg_1, uint8 *pointer_1) {
    int64 value_1;
    uint32 value_2;
    int value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_3 = HIGH32(value_1);
    value_2 = -1;
    HIGH8(value_3) = 0;
    if (vehicles_long_21d250)
        vehicles_long_21d280(&value_2, (char *)&value_3 + 3, arg_1);
    if (pointer_1)
        *pointer_1 = HIGH8(value_3);
    return value_2;
}

// Calls a game function on a vehicle component with an index and flag.
int64 set_vehicle_indexed_flag(int64 arg_1, uint32 arg_2, uint8 arg_3) {
    int64 object;

    if (vehicles_long_21d250 && (object = resolve_object_of_type((uint128 *)arg_1, int_21d208)) != 0)
        return vehicles_long_21d288(object, arg_2, arg_3);
    else
        return 0;
}

// Probably: calls a game function with a vehicle component and a data value.
void attach_vehicle_component_action(uint32 arg_1, int64 arg_2, int64 arg_3) {
    int64 object;

    if (vehicles_long_21d250) {
        object = resolve_object_of_type((uint128 *)arg_2, int_21d208);
        if (object)
            vehicles_long_21d298(arg_1, object, arg_3, 0, 0, 0);
    }
}

// Probably: builds a game request for a vehicle component and submits it. Careful: this C does not know where
// the original gets r8, r9, rdx from; the ELF uses the exact code.
int64 create_vehicle_effect_action(uint32 arg_1, int64 arg_2, int arg_3) {
    int64 object, result, value_3, value_4, value_5, value_12;
    uint64 object_2, value_2, value_8;
    bool value_1;
    uint32 value_6;
    int value_7;
    char value_9, value_11;
    int16 value_10;

    // Never set in the original either: leftovers of the registers.
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    value_6 = arg_1;
    if (!vehicles_long_21d250)
        return 0;
    value_7 = arg_3;
    object = resolve_object_of_type((uint128 *)arg_2, int_21d208);
    if (!object)
        return 0;
    object_2 = object;
    memcpy_import();
    if (!value_8)
        return 0;
    memcpy_import();
    memcpy_import();
    memcpy_import();
    result = 0;
    value_1 = object_2 < value_8;
    value_2 = object_2 - value_8;
    if (!value_1 && (uint32)value_8) {
        if (HIGH32(value_2))
            value_2 /= (uint32)value_8;
        else
            LOW32(value_2) = (uint32)value_2 / (uint32)value_8;
        memcpy_import();
        if ((((uint32)0x1FFFDLL + 2) & (uint32)value_2 | value_8 & 0xFFFE0000) != (uint32)0x1FFFDLL + 2) {
            LOW32(value_8) = ((uint32)0x1FFFDLL + 2) & value_2 | value_8 & 0xFFFE0000;
            HIGH32(value_8) = arg_1;
            value_9 = value_7;
            value_10 = 0;
            value_11 = 0;
            value_12 = 0;
            return vehicles_long_21d2a0(arg_1, 1, value_3, &value_6, value_4, value_5, &value_8, vehicles_block_21d2a8,
                                        *((uint64 *)&vehicles_block_21d2a8 + 1), vehicles_long_21d2c8, &value_6, vehicles_block_21d2b8,
                                        *((uint64 *)&vehicles_block_21d2b8 + 1), vehicles_long_21d2c8);
        }
        return 0;
    }
    return result;
}

// Probably: calls a game function with a 16-bit id and type 6.
int64 start_game_task_by_id(int64 arg_1) {
    int64 value_1, value_2, value_3, value_4;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    if ((uint16)arg_1 == 0xFFFF || !vehicles_long_21d250)
        return 0;
    else
        return ((long (*)())vehicles_long_21d2a0)(arg_1, 6, value_1, value_2, value_3, value_4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                                  0);
}

// Probably: calls a game function when the id is valid.
int64 stop_game_task_by_id(int16 arg_1) {
    int64 result;

    if (arg_1 != -1) {
        if (vehicles_long_21d250)
            return vehicles_long_21d290();
    }
    return result;
}

// Builds and orders the catalogue of vehicle parts, kits and colours.
int64 build_vehicle_part_catalogue() {
    int64 part_catalogue_count, value_1, value_4, value_5, value_6, value_9, value_10, value_12, weather_watch_target, value_13,
        game_heap_start, game_heap_length, i, value_17;
    int64 result, catalogue_states;
    uint32 list_part_catalogue_records_2, list_part_catalogue_records_3, value_8, value_11;
    int value_2, value_15, value_18, value_20, value_23;
    uint64 value_3, malloc_2, malloc_3, value_7, value_14, value_21, value_22;
    bool value_16, value_19;
    char catalogue_pool_info;
    uint64 *pointer_1;
    uint64 *pointer_2;
    uint64 buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_20 = 0;
    if (long_2d96b8) {
        part_catalogue_count = get_part_catalogue_count();
        if (part_catalogue_count && part_catalogue_count != vehicles_long_2db720) {
            vehicles_long_2db720 = part_catalogue_count;
            list_part_catalogue_records_2 = list_part_catalogue_records(0, 0);
            list_part_catalogue_records_3 = list_part_catalogue_records_2;
            if (list_part_catalogue_records_2 &&
                (value_1 = list_part_catalogue_records_2, value_2 = 4 * list_part_catalogue_records_2 + 127,
                 value_3 = (4LL * list_part_catalogue_records_2 + 127) & 0xFFFFFFFFFFFFFF80LL,
                 value_21 = (uint64)list_part_catalogue_records_2 << 7, value_4 = value_21 + value_3 + 128,
                 value_23 = list_part_catalogue_records_2, (malloc_2 = malloc(value_4 + 24LL * list_part_catalogue_records_2)) != 0)) {
                malloc_3 = malloc_2;
                memset();
                value_22 = value_21 + value_3 + 128;
                list_part_catalogue_records(malloc_3 + value_4, value_23);
                value_5 = -value_1;
                value_6 = value_3 + value_21 + 144;
                value_7 = value_3 + 160;
                value_8 = (value_2 & 0xFFFFFF80) + 128;
                value_9 = 32;
                do {
                    *(uint64 *)(malloc_3 + value_7 - 16) = *(uint64 *)(malloc_3 + value_6 - 8);
                    *(uint8 *)(malloc_3 + value_7 - 7) = AT(uint8, malloc_3, value_6);
                    AT(uint32, malloc_3, value_7) = *(uint32 *)(malloc_3 + value_6 - 16);
                    *(uint32 *)(malloc_3 + 4 * value_9) = value_8;
                    value_10 = value_5 + value_9++ + 1;
                    value_7 += 128LL;
                    value_6 += 24;
                    value_8 += 128;
                } while (value_10 != 32);
                value_11 = value_23;
                vehicles_int_2db73c = value_23;
                vehicles_long_2db740 = malloc_3 + 128;
                value_12 = long_2d96b8;
                AT(uint64, long_2d96b8, 179846840) = &vehicles_data_2db728;
                AT(uint64, value_12, 179846848) = malloc_3;
                write_log_line_cc1cc("catalogue of vehicle parts: %u, %u KB", value_11, value_22 >> 10);
            } else {
                write_log_line_cc1cc("no catalogue of vehicle parts: %u parts", list_part_catalogue_records_3);
            }
        }
        weather_watch_target = get_weather_watch_target();
        if (weather_watch_target) {
            value_13 = long_2d96b8;
            value_14 = 0;
            do {
                if (*(uint32 *)(value_13 + value_14 + 179593536) == *(uint32 *)((char *)&data_2d96d0 + value_14)) {
                    value_15 = AT(uint32, weather_watch_target, value_14);
                    *(uint32 *)(value_13 + value_14 + 179593536) = value_15;
                } else {
                    AT(uint32, weather_watch_target, value_14) = *(uint32 *)(value_13 + value_14 + 179593536);
                    value_15 = *(uint32 *)(value_13 + value_14 + 179593536);
                }
                *(uint32 *)((char *)&data_2d96d0 + value_14) = value_15;
                value_16 = value_14 < 0x40C;
                value_14 += 4LL;
            } while (value_16);
        }
        game_heap_start = get_game_heap_start();
        game_heap_length = get_game_heap_length();
        AT(uint64, long_2d96b8, 180150648) = game_heap_start;
        AT(uint64, long_2d96b8, 180150704) = game_heap_length;
        pointer_1 = &vehicles_data_2db750;
        for (i = 0; i != 3; ++i) {
            catalogue_pool_info = get_catalogue_pool_info(vehicles_data_19e240[2 * i], buffer_1);
            if (catalogue_pool_info) {
                value_17 = buffer_1[1];
                *pointer_1 = buffer_1[0];
                pointer_1[1] = buffer_1[2];
                *((uint128 *)pointer_1 + 1) = 0;
                pointer_1[4] = 0;
                pointer_1[5] = value_17;
                *((uint32 *)pointer_1 + 12) = value_18;
            }
            value_19 = catalogue_pool_info == 0;
            pointer_2 = 0;
            if (!value_19)
                pointer_2 = pointer_1;
            *(uint64 *)(long_2d96b8 + vehicles_data_19e240[2 * i + 1]) = pointer_2;
            pointer_1 += 7;
        }
        AT(uint64, long_2d96b8, 179662392) = get_player_index_and_object(buffer_1);
    }
    LOW8(result) = install_enlarged_catalogues();
    if ((uint8)result) {
        catalogue_states = get_catalogue_states();
        result = write_log_line_cc1cc("catalogues in order (the game: parts %d, kits %d, colours %d)", catalogue_states,
                                      HIGH32(catalogue_states), value_20);
    }
    if (byte_2d9ae0 == 1) {
        result = get_mod_tick_count();
        if ((uint32)(result - int_2d9ae4) < 0xEA61) {
            result = (uint32)(result - int_2d9ae8);
            if ((uint32)result >= 0xA)
                return ((int64 (*)(void))inside_5bd3d)();
        } else {
            byte_2d9ae0 = 0;
        }
    }
    return result;
}

// Spawns a vehicle at a position.
int64 PC_CALL spawnVehicle(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return ((int64 (*)())spawn_model_with_heading)(arg_1, arg_4, *(double *)arg_2, AT(double, arg_2, 8));
}

// Copies the ids of a vehicle's parts.
int64 PC_CALL getVehicleParts(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, result, value_2;
    int is_handle_of_type_2, value_3;
    char list_vehicle_parts_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    uint32 value_4;

    value_1 = (uint32)arg_3;
    wide_1 = *(uint128 *)arg_1;
    is_handle_of_type_2 = is_handle_of_type(&wide_1);
    list_vehicle_parts_2 = list_vehicle_parts(is_handle_of_type_2, &value_3, &vehicles_data_360470, 0x400u);
    result = 0xFFFFFFFFLL;
    if (list_vehicle_parts_2) {
        result = value_4;
        if ((int)value_1 > 0 && arg_2 && value_4) {
            if (value_4 < (uint32)value_1)
                value_1 = value_4;
            value_2 = 0;
            do {
                *(uint32 *)arg_2 = *(uint32 *)((char *)&vehicles_data_360470 + value_2);
                value_2 += 24;
                arg_2 += 4;
            } while (24 * value_1 != value_2);
        }
    }
    return result;
}

// Adds a part to a vehicle.
int64 PC_CALL addVehiclePart(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int is_handle_of_type_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;

    value_1 = arg_2;
    wide_1 = *(uint128 *)arg_1;
    is_handle_of_type_2 = is_handle_of_type(&wide_1);
    return (uint8)add_vehicle_part(is_handle_of_type_2, value_1);
}

// Removes a part from a vehicle.
int64 PC_CALL removeVehiclePart(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int is_handle_of_type_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;

    value_1 = arg_2;
    wide_1 = *(uint128 *)arg_1;
    is_handle_of_type_2 = is_handle_of_type(&wide_1);
    return (uint8)remove_vehicle_part(is_handle_of_type_2, value_1);
}

// Tells whether a part fits a vehicle.
int64 PC_CALL vehicleModFits(int64 arg_1, int64 arg_2) {
    int value_1;
    uint32 is_handle_of_type_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;

    value_1 = arg_2;
    wide_1 = *(uint128 *)arg_1;
    is_handle_of_type_2 = is_handle_of_type(&wide_1);
    return does_vehicle_mod_fit(is_handle_of_type_2, value_1) ? 1 : -1;
}

// Compares a name with vehiclePartValue.
bool is_not_part_value_name(int64 arg_1) {
    return (uint32)strcmp() != 0;
}

// Finds the nearest paint and puts it on a vehicle.
int64 PC_CALL vehiclePaintNearest(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_2;
    int is_handle_of_type_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    int64 value_3, value_4;

    value_1 = 0;
    if ((uint32)((int64 (*)())find_nearest_paint_color)((uint32)arg_2, (uint32)arg_3, &value_2, value_3, value_4, arg_4, *(uint64 *)arg_1,
                                                        AT(uint64, arg_1, 8))) {
        if (arg_4)
            *(uint32 *)arg_4 = value_2;
        if ((uint8)is_on_script_thread()) {
            is_handle_of_type_2 = is_handle_of_type(&wide_1);
            return (uint8)add_vehicle_part(is_handle_of_type_2, value_2);
        }
    }
    return value_1;
}

// Sets how traffic reacts to a vehicle's siren through a native.
int64 PC_CALL vehicleSirenTraffic(int64 arg_1, int64 arg_2) {
    int value_1;
    uint32 value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12;
    int64 value_3;
    int64 value_4;

    value_1 = arg_2;
    wide_2 = *(uint128 *)arg_1;
    value_2 = 0;
    if ((uint8)is_on_script_thread() && (uint32)is_handle_of_type(&wide_2)) {
        wide_1 = wide_2;
        value_3 = value_1 != 0;
        value_4 = 0;
        call_game_native(0x313396396BBC68B5LL, &wide_1, 3);
        return 1;
    }
    return value_2;
}

// Picks the palette colour closest to a given one.
int64 find_nearest_paint_color(int arg_1, uint32 arg_2, uint32 *pointer_1, uint32 *pointer_2, float *pointer_3, vec_f4 vector_1_in,
                               vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int64 result, value_1, value_3;
    int value_2;
    Vec128 vector_3, vector_4, vector_5;
    float amount_1, amount_2;
    uint32 *pointer_4;
    uint32 *pointer_5;

    result = 0;
    if ((uint32)(arg_1 - 6) >= 0xFFFFFFFB) {
        *(double *)vector_1.m128_u64 = AS(double, convert_color_to_perceptual(arg_2));
        vector_5 = vector_1;
        amount_2 = vector_2.m128_f32[0];
        value_1 = 16LL * (uint32)(arg_1 - 1);
        value_2 = *(uint32 *)((char *)&vehicles_pointer_1eaf20 + value_1 + 8);
        pointer_4 = *(uint8 **)((char *)&vehicles_pointer_1eaf20 + value_1);
        value_3 = 1;
        if (value_2 >= 2)
            value_3 = (uint32)value_2;
        vector_3 = AS(Vec128, 0);
        pointer_5 = 0;
        do {
            amount_1 = vector_3.m128_f32[0];
            *(double *)vector_3.m128_u64 = AS(double, convert_color_to_perceptual((uint32)pointer_4[1]));
            vector_4 = mm_sub_ps(vector_3, vector_5);
            vector_2.m128_f32[0] =
                (float)((float)(vector_2.m128_f32[0] - amount_2) * (float)(vector_2.m128_f32[0] - amount_2)) +
                (float)((float)(vector_4.m128_f32[0] * vector_4.m128_f32[0]) + mm_movehdup_ps(mm_mul_ps(vector_4, vector_4)).m128_f32[0]);
            if (pointer_5 == 0 || amount_1 > vector_2.m128_f32[0])
                pointer_5 = pointer_4;
            else
                vector_2 = (Vec128)LOW32(amount_1);
            pointer_4 += 2;
            vector_3 = vector_2;
            --value_3;
        } while (value_3);
        if (pointer_1)
            *pointer_1 = *pointer_5;
        if (pointer_2)
            *pointer_2 = pointer_5[1];
        result = 1;
        if (pointer_3)
            *pointer_3 = fsqrt(vector_2.m128_f32[0]);
    }
    return result;
}

// Keeps changed handling applied and restores it for gone vehicles.
void maintain_vehicle_handling_changes(void) {
    Vec128 vector_1;
    int64 value_1, value_2, value_4, value_5, i, j, value_7, k, value_10, value_11;
    uint32 value_3;
    int value_6, value_9;
    Vec128 vector_2;
    bool value_8;
    int128 player_person_handle;
    char *text_1;
    uint64 *pointer_1;
    char *text_2;
    uint64 *pointer_2;
    uint64 buffer_1[9];
    uint64 *pointer_3;

    value_1 = (uint32)vehicles_int_36a070;
    if (vehicles_int_36a070 > 0) {
        text_1 = (char *)&vehicles_data_36a080 + 80 * (uint32)vehicles_int_36a070 - 36;
        do {
            value_10 = value_1 - 1;
            value_2 = 80 * (value_1 - 1);
            if ((uint8)check_entity_exists(*(uint128 *)((char *)&vehicles_data_36a080 + value_2))) {
                value_3 = *(uint32 *)((char *)&vehicles_data_36a080 + value_2 + 16);
                value_11 = (int64)&vehicles_data_36a080 + value_2;
                if (read_vehicle_handling_field((char *)&vehicles_data_36a080 + value_2, value_3, 1u, buffer_1)) {
                    value_4 = buffer_1[0];
                    if (buffer_1[0] != *(uint64 *)((char *)&vehicles_data_36a080 + value_2 + 24)) {
                        pointer_1 = *(uint64 **)((char *)&vehicles_data_36a080 + value_2 + 32);
                        if (pointer_1) {
                            pointer_3 = (uint64 *)((char *)&vehicles_data_36a080 + value_2 + 32);
                            clear_object_override_slot(pointer_1, 0);
                            *pointer_3 = 0;
                        }
                        text_2 = (char *)&vehicles_data_36a080 + value_2 + 24;
                        *(uint64 *)text_2 = value_4;
                        value_5 = (uint32)value_9;
                        *((uint32 *)text_2 + 4) = value_9;
                        if ((int)value_5 > 0) {
                            for (i = 0; i != value_5; ++i) {
                                vector_1.m128i_i64[0] = *(uint32 *)buffer_1[i + 1];
                                *(uint32 *)&text_1[4 * i] = vector_1.m128i_i32[0];
                            }
                        }
                    }
                    LOW8(value_6) = 1;
                    if (*(uint32 *)((char *)&vehicles_data_36a080 + value_2 + 16) == 1271239883)
                        LOW8(value_6) = *(uint64 *)((char *)&vehicles_data_36a080 + value_2 + 32) != 0;
                    if (value_9 > 0) {
                        for (j = 0; j != value_9; ++j) {
                            if ((value_6 & 1) != 0) {
                                vector_2.m128_i32[0] = *(uint32 *)buffer_1[j + 1];
                                vector_1 =
                                    (Vec128)mm_cmpeq_ss((Vec128) * (uint32 *)((char *)&vehicles_data_36a080 + value_2 + 20), vector_2);
                                value_6 = mm_cvtsi128_si32(vector_1) & 1;
                            } else {
                                LOW8(value_6) = 0;
                            }
                        }
                    }
                    if (!(uint8)value_6)
                        write_vehicle_handling_value(value_11, value_11, buffer_1, (float *)((char *)&vehicles_data_36a080 + value_2 + 20),
                                                     1, *(double *)vector_1.m128i_i64);
                }
            } else {
                pointer_2 = *(uint64 **)((char *)&vehicles_data_36a080 + value_2 + 32);
                if (pointer_2)
                    clear_object_override_slot(pointer_2, 0);
                value_7 = --vehicles_int_36a070;
                copy_memory((char *)&vehicles_data_36a080 + value_2, (char *)&vehicles_data_36a080 + 80 * value_7, 0x50u);
            }
            text_1 -= 80;
            value_8 = value_1 <= 1;
            value_1 = value_10;
        } while (!value_8);
    }
    for (k = 0; k != 2048; k += 32) {
        *(uint64 *)&player_person_handle = *(uint64 *)((char *)&vehicles_data_369870 + k);
        if ((uint64)player_person_handle) {
            *((uint64 *)&player_person_handle + 1) = *(uint64 *)((char *)&vehicles_data_369870 + k + 8);
        } else {
            *((uint64 *)&player_person_handle + 1) = *(uint64 *)((char *)&vehicles_data_369870 + k + 8);
            if (!*((uint64 *)&player_person_handle + 1))
                continue;
        }
        if (!(uint8)check_entity_exists(player_person_handle)) {
            *(uint128 *)((char *)&vehicles_data_369870 + k) = 0;
            *(uint32 *)((char *)&vehicles_data_369870 + k + 24) = get_game_tick_time();
        }
    }
}

// Reads one handling value of a vehicle.
int64 PC_CALL vehicleHandlingGet(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, value_2;
    float amount_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    uint64 buffer_1[10];

    wide_1 = *(uint128 *)arg_1;
    value_1 = 0;
    if (arg_3) {
        value_2 = arg_2;
        if ((uint8)is_on_script_thread()) {
            value_1 = 0;
            if (read_vehicle_handling_field(&wide_1, value_2, 0, buffer_1)) {
                if (value_2 == -146523693) {
                    if (buffer_1[0] < 0LL)
                        amount_1 = (float)(int)((buffer_1[0] >> 1) | buffer_1[0] & 1) + (float)(int)((buffer_1[0] >> 1) | buffer_1[0] & 1);
                    else
                        amount_1 = (float)LOW_INT32(buffer_1[0]);
                } else {
                    amount_1 = *(float *)buffer_1[1];
                }
                *(float *)arg_3 = amount_1;
                return 1;
            }
        }
    }
    return value_1;
}

// Changes one handling value and remembers the change.
int64 PC_CALL vehicleHandlingSet(int64 arg_1, int64 arg_2, double amount_1) {
    uint32 value_1, value_2, value_16;
    int64 value_3, value_4, value_5, value_6, value_7, i, value_8, value_9, value_11, value_12, value_13;
    double amount_2;
    int value_10, value_14, value_15;
    float amount_3, amount_4;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    uint32 *pointer_1;
    char *text_1;
    float *pointer_2;
    uint64 buffer_1[9];

    value_1 = arg_2;
    wide_1 = *(uint128 *)arg_1;
    value_15 = LOW32(amount_1);
    value_16 = LOW32(amount_1);
    value_2 = 0;
    if (!(uint8)check_handling_value_range((uint32)arg_2, AS(vec_f4, amount_1)) || !(uint8)is_on_script_thread() ||
        !read_vehicle_handling_field(&wide_1, value_1, 1u, buffer_1))
        return value_2;
    value_3 = vehicles_int_36a070;
    if (vehicles_int_36a070 <= 0) {
        LOW32(value_4) = 0;
    LABEL_13:
        if ((uint32)value_4 == vehicles_int_36a070) {
            ++vehicles_int_36a070;
            value_5 = 80 * value_3;
            *(uint128 *)((char *)&vehicles_data_36a080 + value_5) = wide_1;
            *(uint32 *)((char *)&vehicles_data_36a080 + value_5 + 16) = value_1;
            *(uint32 *)((char *)&vehicles_data_36a080 + value_5 + 20) = value_16;
            *(uint128 *)((char *)&vehicles_data_36a080 + value_5 + 24) = 0;
            *(uint128 *)((char *)&vehicles_data_36a080 + value_5 + 40) = 0;
            *(uint128 *)((char *)&vehicles_data_36a080 + value_5 + 56) = 0;
            *(uint32 *)((char *)&vehicles_data_36a080 + value_5 + 72) = 0;
            value_6 = 80LL * (uint32)value_3;
            *(uint64 *)((char *)&vehicles_data_36a080 + value_6 + 24) = buffer_1[0];
            value_7 = (uint32)value_14;
            *(uint32 *)((char *)&vehicles_data_36a080 + value_6 + 40) = value_14;
            if ((int)value_7 > 0) {
                text_1 = (char *)&vehicles_data_36a080 + value_6 + 44;
                for (i = 0; i != value_7; ++i)
                    *(uint32 *)&text_1[4 * i] = *(uint32 *)buffer_1[i + 1];
            }
        }
        value_8 = 80LL * (uint32)value_4;
        *(uint64 *)&amount_2 = value_16;
        *(uint32 *)((char *)&vehicles_data_36a080 + value_8 + 20) = value_16;
        value_2 = 1;
        write_vehicle_handling_value(&wide_1, (int64)&vehicles_data_36a080 + value_8, buffer_1, (float *)&value_15, 1, amount_2);
        if (value_1 != 1271239883 || *(uint64 *)((char *)&vehicles_data_36a080 + value_8 + 32))
            return value_2;
        value_9 = (uint32)value_14;
        if (value_14 <= 0) {
        LABEL_27:
            value_13 = --vehicles_int_36a070;
            copy_memory((char *)&vehicles_data_36a080 + value_8, (char *)&vehicles_data_36a080 + 80 * value_13, 0x50u);
            return 0;
        }
        value_10 = *(uint32 *)((char *)&vehicles_data_36a080 + value_8 + 16);
        value_11 = 0;
        amount_3 = *(float *)&int_16c594;
        while (1) {
            amount_4 = *(float *)((char *)&vehicles_data_36a080 + 4 * value_11 + value_8 + 44);
            pointer_2 = (float *)buffer_1[value_11 + 1];
            *pointer_2 = amount_4;
            if (value_10 == 1313905421)
                break;
            if (value_10 == 1271239883) {
                value_12 = 4;
            LABEL_25:
                pointer_2[value_12] = amount_3 / amount_4;
            }
            if (value_9 == ++value_11)
                goto LABEL_27;
        }
        value_12 = 1;
        goto LABEL_25;
    }
    pointer_1 = &vehicles_data_36a090;
    value_4 = 0;
    while (*pointer_1 != value_1 || *((uint128 *)pointer_1 - 1) != wide_1) {
        ++value_4;
        pointer_1 += 20;
        if (vehicles_int_36a070 == value_4) {
            LOW32(value_4) = vehicles_int_36a070;
            break;
        }
    }
    value_2 = 0;
    if ((uint32)value_4 != 256)
        goto LABEL_13;
    return value_2;
}

// Restores the original handling values.
int64 PC_CALL vehicleHandlingReset(int64 arg_1) {
    int64 value_1, value_2, result, value_3, value_4, value_5, value_6, value_8, value_9, value_10, value_11, weapon_owner_part, value_13,
        value_14;
    int64 value_15, value_16;
    int128 player_person_handle, wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    char check_entity_exists_2, check_entity_exists_3;
    int value_7, value_12;
    float amount_1;
    bool value_17;
    char *text_1;
    uint64 *pointer_1;
    uint64 *pointer_2;
    float *pointer_3;
    uint64 *weapon_owner_part_2;
    uint64 buffer_1[9];

    value_1 = *(uint64 *)arg_1;
    value_2 = AT(uint64, arg_1, 8);
    value_15 = value_1;
    value_16 = value_2;
    value_17 = (value_2 | value_1) == 0;
    result = is_on_script_thread();
    if ((uint8)result) {
        value_3 = (uint32)vehicles_int_36a070;
        if (vehicles_int_36a070 > 0) {
            text_1 = (char *)&vehicles_data_36a080 + 80 * (uint32)vehicles_int_36a070 - 36;
            do {
                value_4 = value_3--;
                value_5 = 80 * value_3;
                pointer_1 = (uint64 *)((char *)&vehicles_data_36a080 + 80 * value_3);
                *(uint64 *)&player_person_handle = *pointer_1;
                if (value_17) {
                    *((uint64 *)&player_person_handle + 1) = pointer_1[1];
                } else {
                    if ((uint64)player_person_handle != value_15)
                        goto LABEL_23;
                    *((uint64 *)&player_person_handle + 1) = value_16;
                    if (pointer_1[1] != value_16)
                        goto LABEL_23;
                }
                value_14 = value_4;
                value_13 = value_3;
                check_entity_exists_2 = check_entity_exists(player_person_handle);
                check_entity_exists_3 = check_entity_exists_2;
                pointer_2 = *(uint64 **)((char *)&vehicles_data_36a080 + value_5 + 32);
                if (pointer_2)
                    clear_object_override_slot(pointer_2, check_entity_exists_2);
                if (check_entity_exists_3) {
                    if (read_vehicle_handling_field(pointer_1, *(uint32 *)((char *)&vehicles_data_36a080 + value_5 + 16), 0, buffer_1) &&
                        buffer_1[0] == *(uint64 *)((char *)&vehicles_data_36a080 + value_5 + 24)) {
                        value_6 = (uint32)value_12;
                        if (value_12 == *(uint32 *)((char *)&vehicles_data_36a080 + value_5 + 40) && value_12 > 0) {
                            value_7 = *(uint32 *)((char *)&vehicles_data_36a080 + value_5 + 16);
                            value_8 = 0;
                            while (1) {
                                amount_1 = *(float *)&text_1[4 * value_8];
                                pointer_3 = (float *)buffer_1[value_8 + 1];
                                *pointer_3 = amount_1;
                                if (value_7 == 1313905421)
                                    break;
                                if (value_7 == 1271239883) {
                                    value_9 = 4;
                                LABEL_20:
                                    pointer_3[value_9] = *(float *)&int_16c594 / amount_1;
                                }
                                if (value_6 == ++value_8)
                                    goto LABEL_22;
                            }
                            value_9 = 1;
                            goto LABEL_20;
                        }
                    }
                }
            LABEL_22:
                value_10 = --vehicles_int_36a070;
                copy_memory(pointer_1, (char *)&vehicles_data_36a080 + 80 * value_10, 0x50u);
                value_3 = value_13;
                value_4 = value_14;
            LABEL_23:
                text_1 -= 80;
            } while (value_4 > 1);
        }
        value_11 = 0;
        while (1) {
            result = *(uint64 *)((char *)&vehicles_data_369870 + value_11);
            if (!result && !*(uint64 *)((char *)&vehicles_data_369870 + value_11 + 8))
                goto LABEL_36;
            if (!value_17) {
                if (result != value_15)
                    goto LABEL_36;
                result = value_16;
                if (*(uint64 *)((char *)&vehicles_data_369870 + value_11 + 8) != value_16)
                    goto LABEL_36;
            }
            if (!get_script_object_model((int64)&vehicles_data_369870 + value_11, buffer_1))
                goto LABEL_35;
            weapon_owner_part = get_weapon_owner_part(LOW32(buffer_1[0]));
            if (!weapon_owner_part)
                goto LABEL_35;
            weapon_owner_part_2 = (uint64 *)weapon_owner_part;
            result = do_nothing_stub();
            if (result)
                break;
        LABEL_36:
            value_11 += 32;
            if (value_11 == 2048)
                return result;
        }
        if (*weapon_owner_part_2 == *(uint64 *)((char *)&vehicles_data_369870 + value_11 + 16))
            *weapon_owner_part_2 = result;
    LABEL_35:
        *(uint128 *)((char *)&vehicles_data_369870 + value_11) = 0;
        result = get_game_tick_time();
        *(uint32 *)((char *)&vehicles_data_369870 + value_11 + 24) = result;
        goto LABEL_36;
    }
    return result;
}

// Returns data about a vehicle's wheels.
int64 PC_CALL vehicleWheels(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int value_2, collect_child_objects_2, value_5, value_6, value_7, value_8, value_9;
    int64 i, value_3, value_4;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    int *pointer_1;
    uint64 buffer_1[8];

    wide_1 = *(uint128 *)arg_1;
    value_1 = -1;
    if ((int)arg_3 >= 0) {
        value_2 = arg_3;
        if (arg_2 || !(uint32)arg_3) {
            if ((uint8)is_on_script_thread()) {
                collect_child_objects_2 = collect_child_objects(&wide_1, buffer_1);
                value_1 = collect_child_objects_2;
                if (collect_child_objects_2 < value_2)
                    value_2 = collect_child_objects_2;
                if (value_2 > 0) {
                    pointer_1 = (int *)(arg_2 + 16);
                    for (i = 0; i != value_2; ++i) {
                        value_3 = buffer_1[i];
                        value_4 = AT(uint64, value_3, 4488);
                        if (value_4) {
                            value_5 = AT(uint32, value_4, 8);
                            value_6 = AT(uint32, value_4, 20);
                        } else {
                            value_6 = 0;
                            value_5 = 0;
                        }
                        value_7 = AT(uint32, value_3, 2684);
                        value_8 = AT(uint32, value_3, 3004);
                        value_9 = (AT(uint8, value_3, 4504) >> 4) & 1;
                        *(pointer_1 - 4) = value_7;
                        *(pointer_1 - 3) = value_6;
                        *(pointer_1 - 2) = value_8;
                        *(pointer_1 - 1) = value_5;
                        *pointer_1 = value_9;
                        pointer_1 += 5;
                    }
                }
            }
        }
    }
    return value_1;
}

// Sets a pedal value of a vehicle. Careful: this C does not know where the original gets xmm2_4 from; the ELF
// uses the exact code.
int64 PC_CALL vehiclePedal(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    float amount_1, amount_2;
    uint32 value_1, value_2, value_4;
    int value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    value_1 = arg_4;
    wide_1 = *(uint128 *)arg_1;
    value_2 = 0;
    if ((uint32)(arg_4 - 1) <= 0xC7 && *(float *)&int_16c594 >= amount_1) {
        value_3 = arg_2;
        if ((uint32)arg_2 <= 1 && amount_1 >= 0.0) {
            amount_2 = amount_1;
            if ((uint8)is_on_script_thread()) {
                if (get_script_object_model(&wide_1, &value_4))
                    return (uint8)apply_object_value_by_handle(value_4, vehicles_data_16d170[value_3], value_1, amount_2);
            }
        }
    }
    return value_2;
}

// Reads the number plate text.
int64 PC_CALL vehiclePlateGet(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, value_2;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int64 buffer_1[4];

    vector_6 = mm_loadu_si128((const Vec128 *)arg_1);
    if (arg_2 && (int)arg_3 > 0)
        *(uint8 *)arg_2 = 0;
    value_1 = 0;
    if (arg_2 && (int)arg_3 >= 9 && (uint8)is_on_script_thread() && get_script_object_model(&vector_6, &value_2) &&
        (uint8)list_entity_bones_info(value_2, buffer_1)) {
        release_entity_info_record(buffer_1, arg_2);
        vector_1 = mm_loadl_epi64((const Vec128 *)arg_2);
        vector_2 = mm_cmpeq_epi8((Vec128)0LL, vector_1);
        if ((mm_cvtsi128_si32(vector_2) & 1) != 0)
            *(uint8 *)arg_2 = 32;
        if ((mm_extract_epi8(vector_2, 1) & 1) != 0)
            AT(uint8, arg_2, 1) = 32;
        vector_3 = mm_cmpeq_epi8((Vec128)0LL, vector_1);
        if ((mm_extract_epi8(vector_3, 2) & 1) != 0)
            AT(uint8, arg_2, 2) = 32;
        if ((mm_extract_epi8(vector_3, 3) & 1) != 0)
            AT(uint8, arg_2, 3) = 32;
        vector_4 = mm_cmpeq_epi8((Vec128)0LL, vector_1);
        if ((mm_extract_epi8(vector_4, 4) & 1) != 0)
            AT(uint8, arg_2, 4) = 32;
        if ((mm_extract_epi8(vector_4, 5) & 1) != 0)
            AT(uint8, arg_2, 5) = 32;
        vector_5 = mm_cmpeq_epi8(vector_1, (Vec128)0LL);
        if ((mm_extract_epi8(vector_5, 6) & 1) != 0)
            AT(uint8, arg_2, 6) = 32;
        if ((mm_extract_epi8(vector_5, 7) & 1) != 0)
            AT(uint8, arg_2, 7) = 32;
        AT(uint8, arg_2, 8) = 0;
        return 1;
    }
    return value_1;
}

// Writes the number plate text.
int64 PC_CALL vehiclePlateSet(int64 arg_1, int64 arg_2) {
    uint32 value_1, value_10;
    int value_2;
    char give_mods_frame_turn_2, value_7, value_8;
    bool value_3;
    int64 encode_plate_characters_2, value_4, value_5, value_6;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12;
    uint8 value_9;
    char buffer_1[8];

    wide_2 = *(uint128 *)arg_1;
    value_1 = 0;
    if (check_plate_text((char *)arg_2, buffer_1) && (uint8)is_on_script_thread() && get_script_object_model(&wide_2, &value_10) &&
        (uint8)list_entity_bones_info(value_10, &value_5)) {
        if (!value_6)
            goto LABEL_14;
        if (!(uint32)find_vehicle_part_in_slot(value_10, -1507677888))
            goto LABEL_12;
        wide_1 = wide_2;
        value_4 = 0;
        call_game_native(0x627BE048D91DF1C7LL, &wide_1, 2);
        value_2 = 5;
        do {
            give_mods_frame_turn_2 = give_mods_frame_turn(0);
            value_3 = value_2-- != 0;
        } while (give_mods_frame_turn_2 && value_3);
        value_1 = 0;
        if (get_script_object_model(&wide_2, &value_10)) {
            if ((uint8)list_entity_bones_info(value_10, &value_5)) {
            LABEL_12:
                if (value_6) {
                    encode_plate_characters_2 = encode_plate_characters(buffer_1, value_7, value_8, value_9);
                LABEL_15:
                    copy_entity_info_values(&value_5, buffer_1, encode_plate_characters_2);
                    return 1;
                }
            LABEL_14:
                encode_plate_characters_2 = 0;
                goto LABEL_15;
            }
        }
    }
    return value_1;
}

// Collects the addresses and value of a handling field.
bool read_vehicle_handling_field(uint64 *pointer_1, uint32 arg_1, uint8 arg_2, int64 arg_3) {
    int64 script_object_model, script_object_model_2, object, value_1, value_2, value_3, value_4, value_5, i, value_8, value_9,
        object_component_pointer, object_component_pointer_2, value_10;
    int64 value_11, check_object_self_pointer_2, check_object_self_pointer_3, value_12;
    bool result, value_6, value_7;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6;
    int collect_child_objects_2;
    uint64 malloc_2;
    uint32 value_13;
    float *pointer_2;
    float *pointer_3;
    uint64 *weapon_owner_part;
    char *text_1;
    float *pointer_4;
    char *text_2;
    char *text_3;
    uint64 buffer_1[9];
    uint64 *weapon_owner_part_2;
    uint16 buffer_2[21];

    buffer_2[0] = 0;
    script_object_model = get_script_object_model(pointer_1, &value_13);
    *(uint128 *)arg_3 = 0;
    AT(uint128, arg_3, 16) = 0;
    AT(uint128, arg_3, 32) = 0;
    AT(uint128, arg_3, 48) = 0;
    AT(uint128, arg_3, 64) = 0;
    if (!script_object_model)
        return 0;
    script_object_model_2 = script_object_model;
    switch ((uint32)find_handling_field_offset(arg_1, buffer_2)) {
    case 1u:
        weapon_owner_part = (uint64 *)get_weapon_owner_part(value_13);
        if (!weapon_owner_part)
            return 0;
        value_4 = *weapon_owner_part;
        if (!arg_2)
            goto LABEL_61;
        value_5 = 16;
        do {
            value_6 = *(uint64 *)((char *)&vehicles_data_369870 + value_5) != 0 &&
                      *(uint64 *)((char *)&vehicles_data_369870 + value_5) == value_4;
            if (value_6)
                break;
            value_7 = value_5 == 2032;
            value_5 += 32;
        } while (!value_7);
        if (value_6)
            goto LABEL_61;
        weapon_owner_part_2 = weapon_owner_part;
        text_1 = 0;
        for (i = 0; i != 2048; i += 32) {
            value_8 = *(uint64 *)((char *)&vehicles_data_369870 + i);
            value_9 = *(uint64 *)((char *)&vehicles_data_369870 + i + 8);
            if (value_8 == *pointer_1 && value_9 == pointer_1[1]) {
                text_1 = (char *)&vehicles_data_369870 + i;
                goto LABEL_58;
            }
            if (!text_1) {
                if (value_9 | value_8 || *(uint64 *)((char *)&vehicles_data_369870 + i + 16) &&
                                             (uint32)get_game_tick_time() - *(uint32 *)((char *)&vehicles_data_369870 + i + 24) < 0x3E9)
                    text_1 = 0;
                else
                    text_1 = (char *)&vehicles_data_369870 + i;
            }
        }
        if (!text_1)
            return 0;
    LABEL_58:
        if (!*((uint64 *)text_1 + 2)) {
            text_2 = text_1;
            malloc_2 = malloc(256);
            text_1 = text_2;
            *((uint64 *)text_2 + 2) = malloc_2;
            if (!malloc_2)
                return 0;
        }
        text_3 = text_1;
        memcpy_import();
        *(uint128 *)text_3 = *(uint128 *)pointer_1;
        value_4 = *((uint64 *)text_3 + 2);
        *weapon_owner_part_2 = value_4;
    LABEL_61:
        if (!value_4)
            return 0;
        pointer_4 = (float *)(value_4 + buffer_2[0]);
        *(uint64 *)arg_3 = value_4;
    LABEL_63:
        AT(uint64, arg_3, 8) = pointer_4;
        goto LABEL_64;
    case 2u:
        object_component_pointer = read_object_component_pointer(value_13, arg_2);
        if (!object_component_pointer)
            return 0;
        object_component_pointer_2 = object_component_pointer;
        value_10 = 4;
        while ((uint8)check_handling_value_range(
            *(uint32 *)((char *)&vehicles_data_1a0460 + value_10 - 4),
            AS(vec_f4, *(float *)(object_component_pointer_2 + *(uint16 *)((char *)&vehicles_data_1a0460 + value_10))))) {
            value_10 += 8;
            if (value_10 == 60) {
                amount_4 = AT(float, object_component_pointer_2, 8) * AT(float, object_component_pointer_2, 12);
                result = 0;
                if (amount_4 > *(float *)&vehicles_int_16c9c4 && *(float *)&vehicles_int_16c960 > amount_4) {
                    value_11 = buffer_2[0] + object_component_pointer_2;
                    *(uint64 *)arg_3 = object_component_pointer_2;
                    AT(uint64, arg_3, 8) = value_11;
                LABEL_64:
                    AT(uint128, arg_3, 16) = 0;
                    AT(uint128, arg_3, 32) = 0;
                    AT(uint128, arg_3, 48) = 0;
                    AT(uint64, arg_3, 64) = 0;
                    AT(uint64, arg_3, 72) = 1;
                    return 1;
                }
                return result;
            }
        }
        return 0;
    case 3u:
        collect_child_objects_2 = collect_child_objects(pointer_1, buffer_1);
        if (collect_child_objects_2 <= 0)
            goto LABEL_18;
        value_2 = 0;
        amount_2 = *(float *)&int_16c5b0;
        break;
    case 4u:
    case 5u:
        object = get_object_from_handle(value_13, 16);
        if (!object)
            return 0;
        pointer_2 = *(float **)(object + 56);
        if ((uint64)pointer_2 < 0x10000)
            return 0;
        value_1 = AT(uint32, object, 64);
        if ((uint32)(value_1 - 17) < 0xFFFFFFF1)
            return 0;
        result = 0;
        if (*pointer_2 >= 0.0)
            return result;
        if (*pointer_2 <= *(float *)&vehicles_int_16c85c)
            return result;
        amount_1 = pointer_2[1];
        result = 0;
        if (amount_1 <= 0.0 || *(float *)&int_16c9f0 <= amount_1)
            return result;
        if (arg_1 == -146523693) {
            *(uint64 *)arg_3 = value_1;
            return 1;
        }
        if ((uint32)value_1 <= buffer_2[0])
            return 0;
        pointer_4 = &pointer_2[buffer_2[0]];
        *(uint64 *)arg_3 = pointer_2;
        goto LABEL_63;
    case 6u:
        check_object_self_pointer_2 = check_object_self_pointer(script_object_model_2);
        if (!check_object_self_pointer_2)
            return 0;
        check_object_self_pointer_3 = check_object_self_pointer_2;
        amount_5 = AT(float, check_object_self_pointer_2, 76);
        if ((float)(amount_5 - amount_5) != 0.0)
            return 0;
        result = 0;
        if (amount_5 <= *(float *)&int_16c594)
            return result;
        if (*(float *)&int_16c820 <= amount_5)
            return result;
        amount_6 = AT(float, check_object_self_pointer_3, 92);
        result = 0;
        if (amount_6 <= 0.0 || *(float *)&int_16c594 <= amount_6)
            return result;
        value_12 = 76;
        if (arg_1 != 1271239883)
            value_12 = 4LL * (arg_1 != 66118232) + 100;
        if (!(uint8)check_handling_value_range(arg_1, AS(vec_f4, AT(float, check_object_self_pointer_3, value_12))))
            return 0;
        pointer_4 = (float *)(value_12 + check_object_self_pointer_3);
        *(uint64 *)arg_3 = check_object_self_pointer_3;
        goto LABEL_63;
    default:
        return 0;
    }
    while (1) {
        pointer_3 = (float *)(buffer_1[value_2] + 2824LL);
        *(uint64 *)(arg_3 + 8 * value_2 + 8) = pointer_3;
        amount_3 = *pointer_3;
        result = 0;
        if ((float)(amount_3 - amount_3) != 0.0 || amount_3 <= 0.0 || amount_2 <= amount_3)
            break;
        if (collect_child_objects_2 == ++value_2) {
        LABEL_18:
            if (collect_child_objects_2)
                value_3 = buffer_1[0];
            else
                value_3 = 0;
            *(uint64 *)arg_3 = value_3;
            AT(uint32, arg_3, 72) = collect_child_objects_2;
            return collect_child_objects_2 > 0;
        }
    }
    return result;
}

// Maps a handling name hash to an offset and kind.
int64 find_handling_field_offset(int arg_1, uint16 *pointer_1) {
    int64 i, j, result;

    for (i = 4; i != 308; i += 8) {
        if (*(uint32 *)((char *)&vehicles_data_1a0330 + i - 4) == arg_1) {
            *pointer_1 = *(uint16 *)((char *)&vehicles_data_1a0330 + i);
            return 1;
        }
    }
    for (j = 4; j != 60; j += 8) {
        if (*(uint32 *)((char *)&vehicles_data_1a0460 + j - 4) == arg_1) {
            *pointer_1 = *(uint16 *)((char *)&vehicles_data_1a0460 + j);
            return 2;
        }
    }
    if (arg_1 == 1873613400)
        return 3;
    if (arg_1 == -146523693)
        return 4;
    if ((uint32)(arg_1 - 439709425) > 0xF) {
        result = 6;
        if (arg_1 != -1522616558 && arg_1 != 66118232 && arg_1 != 1271239883)
            return 0;
    } else {
        *pointer_1 = arg_1 - 28401;
        return 5;
    }
    return result;
}

// Tells whether a value is allowed for a handling field.
char check_handling_value_range(int arg_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_4, vector_5;
    char value_1;

    vector_2 = AS(Vec128, 0);
    if ((float)(vector_1.m128_f32[0] - vector_1.m128_f32[0]) != 0.0)
        goto LABEL_2;
    if (arg_1 <= 66118231) {
        if (arg_1 == -2131779129) {
            vector_3 = (Vec128)(uint32)int_16c578;
            goto LABEL_24;
        }
        if (arg_1 == -1522616558)
            goto LABEL_16;
        if (arg_1 != -567245244)
            goto LABEL_11;
    LABEL_15:
        vector_4 = mm_cmple_ps((Vec128)0LL, vector_1);
        vector_5 = mm_cmple_ps(vector_1, (Vec128)(uint32)int_16c594);
    LABEL_25:
        value_1 = mm_cvtsi128_si32((Vec128)mm_and_ps(vector_5, vector_4));
        return value_1 & 1;
    }
    if (arg_1 > 1313905420) {
        if (arg_1 == 1313905421) {
            vector_3 = (Vec128)(uint32)vehicles_int_16ca58;
            goto LABEL_24;
        }
        if (arg_1 != 1525013817)
            goto LABEL_11;
        goto LABEL_15;
    }
    if (arg_1 == 66118232) {
    LABEL_16:
        vector_3 = (Vec128)(uint32)int_16c9f4;
        goto LABEL_24;
    }
    if (arg_1 == 1271239883) {
        vector_3 = (Vec128)(uint32)int_16c820;
        vector_2 = (Vec128)(uint32)int_16c594;
    LABEL_24:
        vector_4 = mm_cmplt_ps(vector_2, vector_1);
        vector_5 = mm_cmplt_ps(vector_1, vector_3);
        goto LABEL_25;
    }
LABEL_11:
    if ((uint32)(arg_1 - 439709425) <= 0xF) {
        value_1 = mm_cvtsi128_si32(
                      (Vec128)mm_and_ps(mm_cmpneq_ps((Vec128)0LL, vector_1), mm_cmplt_ps((Vec128)(uint32)vehicles_int_16c85c, vector_1))) &
                  (*(float *)&int_16c9f0 > vector_1.m128_f32[0]);
        return value_1 & 1;
    }
    if (arg_1 > 839080190) {
        if (arg_1 == 839080191 || arg_1 == 1873613400 || arg_1 == 1770479753)
            goto LABEL_23;
        goto LABEL_29;
    }
    if (arg_1 != -146523693) {
        if (arg_1 == 380259026) {
        LABEL_23:
            vector_3 = (Vec128)(uint32)int_16c5b0;
            goto LABEL_24;
        }
    LABEL_29:
        value_1 = 1;
        return value_1 & 1;
    }
LABEL_2:
    value_1 = 0;
    return value_1 & 1;
}

// Writes a handling value to all of its places.
int64 write_vehicle_handling_value(int64 arg_1, int64 arg_2, int64 arg_3, float *pointer_1, char arg_4, double amount_1) {
    int64 result, value_2, value_3, value_4, script_object_model;
    int value_1;
    float amount_2, amount_3;
    float *pointer_2;
    uint32 buffer_1[5];

    result = AT(uint32, arg_3, 72);
    value_1 = AT(uint32, arg_2, 16);
    if ((int)result > 0) {
        value_2 = 0;
        amount_2 = *(float *)&int_16c594;
        while (1) {
            value_3 = 0;
            if (!arg_4)
                value_3 = value_2;
            amount_3 = pointer_1[value_3];
            pointer_2 = *(float **)(arg_3 + 8 * value_2 + 8);
            *pointer_2 = amount_3;
            if (value_1 == 1313905421)
                break;
            if (value_1 == 1271239883) {
                value_4 = 4;
            LABEL_9:
                pointer_2[value_4] = amount_2 / amount_3;
            }
            if (result == ++value_2)
                goto LABEL_11;
        }
        value_4 = 1;
        goto LABEL_9;
    }
LABEL_11:
    if (value_1 == 1271239883) {
        if (arg_4) {
            script_object_model = get_script_object_model(arg_1, buffer_1);
            result = set_object_float_value(script_object_model, *pointer_1);
            AT(uint64, arg_2, 32) = result;
        }
    }
    return result;
}

// Validates and upper-cases a plate text of up to 8 characters.
bool check_plate_text(char *text_1, int64 arg_1) {
    char value_1, value_4, value_5;
    int64 value_2;
    bool value_3, result;

    if (text_1) {
        value_1 = *text_1;
        value_2 = 0;
        while (value_1) {
            value_3 = (uint8)(value_1 - 97) < 0x1Au;
            value_4 = value_1;
            value_5 = value_1 - 32;
            if (!value_3)
                value_5 = value_4;
            if (value_2 == 8 || (uint8)(value_5 - 65) >= 0x1Au && value_5 != 32 && (uint8)(value_5 - 48) > 9u)
                return 0;
            AT(uint8, arg_1, value_2) = value_5;
            value_1 = text_1[++value_2];
        }
        result = 1;
        if ((uint32)value_2 <= 7)
            goto LABEL_14;
    } else {
        LOW32(value_2) = 0;
    LABEL_14:
        memset();
        return (uint32)value_2 != 0;
    }
    return result;
}

// Packs plate characters into the game's 64-bit form.
int64 encode_plate_characters(char *text_1, char arg_1, char arg_2, uint8 arg_3) {
    char value_1, value_2, value_4;
    int64 value_3, result;
    uint8 value_5;
    bool value_6;

    value_1 = arg_1 - 48;
    value_2 = arg_2 - 65;
    value_3 = 0;
    result = 0;
    do {
        value_4 = *text_1;
        if ((uint8)(*text_1 - 65) > 0x19u) {
            value_6 = (uint8)(value_4 - 48) < 0xAu;
            value_5 = value_1 + value_4;
            if (!value_6)
                value_5 = arg_3;
        } else {
            value_5 = value_2 + value_4;
        }
        result |= (uint64)value_5 << ((uint8)value_3 ^ 0x18u);
        value_3 += 8;
        ++text_1;
    } while (value_3 != 64);
    return result;
}

// Restores any swapped catalogues, then stores new slot addresses.
int64 set_catalogue_slots(int128 *pointer_1) {
    int64 result;
    int128 wide_1, wide_2;

    if ((uint64)vehicles_block_3f4b90) {
        result = atomic_compare_exchange((volatile int64 *)vehicles_block_3f4c80, vehicles_block_3f4b90, &vehicles_block_3f4b60);
        *(uint64 *)&vehicles_block_3f4b90 = 0;
    }
    if ((uint64)vehicles_block_3f4c00) {
        result = atomic_compare_exchange(*((volatile int64 **)&vehicles_block_3f4c80 + 1), vehicles_block_3f4c00, &vehicles_block_3f4bd0);
        *(uint64 *)&vehicles_block_3f4c00 = 0;
    }
    if ((uint64)vehicles_block_3f4c70) {
        result = atomic_compare_exchange((volatile int64 *)vehicles_block_3f4c90, vehicles_block_3f4c70, &vehicles_block_3f4c40);
        *(uint64 *)&vehicles_block_3f4c70 = 0;
    }
    if (vehicles_long_3f4b48)
        result = ((long (*)())vehicles_long_3f4cb8)(vehicles_long_3f4b48);
    wide_1 = 0;
    vehicles_block_3f4b90 = 0;
    vehicles_block_3f4b80 = 0;
    vehicles_block_3f4b70 = 0;
    vehicles_block_3f4b60 = 0;
    vehicles_block_3f4b50 = 0;
    vehicles_data_3f4b40 = 0;
    vehicles_block_3f4b30[0] = 0;
    if (vehicles_long_3f4bb8) {
        result = ((long (*)())vehicles_long_3f4cb8)(vehicles_long_3f4bb8);
        wide_1 = 0;
    }
    vehicles_block_3f4c00 = wide_1;
    vehicles_block_3f4bf0 = wide_1;
    vehicles_block_3f4be0 = wide_1;
    vehicles_block_3f4bd0 = wide_1;
    vehicles_block_3f4bc0 = wide_1;
    vehicles_data_3f4bb0 = wide_1;
    vehicles_block_3f4ba0 = wide_1;
    if (vehicles_long_3f4c28)
        result = ((long (*)())vehicles_long_3f4cb8)(vehicles_long_3f4c28);
    vehicles_block_3f4c70 = 0;
    vehicles_block_3f4c60 = 0;
    vehicles_block_3f4c50 = 0;
    vehicles_block_3f4c40 = 0;
    vehicles_block_3f4c30 = 0;
    vehicles_data_3f4c20 = 0;
    vehicles_block_3f4c10 = 0;
    wide_2 = pointer_1[1];
    vehicles_block_3f4c80 = *pointer_1;
    vehicles_block_3f4c90 = wide_2;
    vehicles_long_3f4ca0 = 0;
    vehicles_int_3f4ca8 = 0;
    return result;
}

// Puts the game's original three catalogue pointers back.
int64 restore_game_catalogues(void) {
    int64 result;

    if ((uint64)vehicles_block_3f4b90) {
        result = atomic_compare_exchange((volatile int64 *)vehicles_block_3f4c80, vehicles_block_3f4b90, &vehicles_block_3f4b60);
        *(uint64 *)&vehicles_block_3f4b90 = 0;
    }
    if ((uint64)vehicles_block_3f4c00) {
        result = atomic_compare_exchange(*((volatile int64 **)&vehicles_block_3f4c80 + 1), vehicles_block_3f4c00, &vehicles_block_3f4bd0);
        *(uint64 *)&vehicles_block_3f4c00 = 0;
    }
    if ((uint64)vehicles_block_3f4c70) {
        result = atomic_compare_exchange((volatile int64 *)vehicles_block_3f4c90, vehicles_block_3f4c70, &vehicles_block_3f4c40);
        *(uint64 *)&vehicles_block_3f4c70 = 0;
    }
    return result;
}

// Stores the allocate and free functions for catalogue copies.
void set_catalogue_allocator(int64 arg_1, int64 arg_2) {
    vehicles_long_3f4cb0 = arg_1;
    vehicles_long_3f4cb8 = arg_2;
}

// Builds sorted copies of parts, kits and colours catalogues with additions and swaps them in.
char install_enlarged_catalogues() {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_9, value_10, value_11, value_12, value_13, value_14,
        value_15;
    int64 value_16, value_18, value_19, value_20, value_21, value_22, value_23, value_24, value_26, value_27, value_37, value_38, value_39,
        value_40;
    int64 value_41, value_42, value_43, value_44, value_45, value_53, value_54, value_55, value_57, value_58, value_59, value_60;
    char result, value_56, value_61;
    uint32 value_8, value_30, value_32, value_33, value_34, value_49, value_51;
    bool value_17, value_25;
    int value_28, value_31, value_47;
    uint64 value_29, value_35, value_36, value_46, value_48, value_50, value_52;
    int128 *pointer_1;
    int128 *pointer_2;
    int128 *pointer_3;
    uint64 *pointer_4;
    uint64 *pointer_5;
    uint64 buffer_1[7];

    // Never set in the original either: leftovers of the registers.
    value_11 = 0;
    value_12 = 0;
    value_13 = 0;
    value_15 = 0;
    value_42 = 0;
    value_43 = 0;
    result = 0;
    if (vehicles_long_3f4cb0 && vehicles_long_3f4cb8) {
        value_3 = 0;
        pointer_1 = vehicles_block_3f4b30;
        value_56 = 0;
        do {
            value_4 = 7 * value_3;
            pointer_2 = &pointer_1[7 * value_3];
            value_5 = *((uint64 *)&vehicles_block_3f4c80 + value_3);
            if (!value_5)
                goto LABEL_20;
            value_6 = *(uint64 *)&pointer_1[value_4 + 6];
            if (!value_6) {
                memcpy_import();
                value_6 = buffer_1[0];
            }
            value_2 = 0x7FFFFFFF0000LL;
            if ((uint64)(value_6 - 0x10000) >= 0x7FFFFFFF0000LL)
                goto LABEL_20;
            value_57 = value_6;
            memcpy_import();
            pointer_3 = pointer_1;
            value_7 = buffer_1[0];
            memcpy_import();
            value_55 = buffer_1[0];
            memcpy_import();
            value_5 = value_57;
            value_1 = value_7;
            pointer_1 = pointer_3;
            value_2 = 0x7FFFFFFF0000LL;
            if ((uint64)(value_1 - 0x10000) >= 0x7FFFFFFF0000LL)
                goto LABEL_20;
            if ((uint64)(value_55 - 0x10000) < 0x7FFFFFFF0000LL &&
                (value_2 = LOW32(buffer_1[0]), (uint32)(LOW32(buffer_1[0]) - 1) < 0x40000)) {
                if (*(uint64 *)pointer_2 == value_57 && *((uint64 *)&pointer_3[value_4] + 1) == value_1 &&
                    LOW32(pointer_3[value_4 + 1]) == LOW32(buffer_1[0])) {
                    if (!LOW8(pointer_3[value_4 + 2])) {
                        value_8 = DWORD1(pointer_3[value_4 + 1]) + 1;
                        DWORD1(pointer_3[value_4 + 1]) = value_8;
                        if (value_8 >= 0x3C) {
                            value_53 = value_1;
                            LOW8(pointer_3[value_4 + 2]) = 1;
                            value_9 = value_2;
                            value_10 = vehicles_long_3f4cb0(8 * value_2, value_57, value_1, value_2, buffer_1);
                            value_58 = value_9;
                            value_14 = vehicles_long_3f4cb0(4 * value_9, value_57, value_11, value_12, value_13);
                            value_16 = value_14;
                            value_17 = value_10 != 0 && value_14 != 0;
                            if (value_17) {
                                value_54 = value_14;
                                value_18 = 0;
                                value_19 = value_53;
                                value_60 = 0;
                                pointer_5 = (uint64 *)value_10;
                                do {
                                    memcpy_import();
                                    value_24 = 0;
                                    value_25 = LOW32(buffer_1[0]) == 0;
                                    if (LOW32(buffer_1[0])) {
                                        memcpy_import();
                                        value_24 = LOW32(buffer_1[0]);
                                    }
                                    value_23 = value_60;
                                    LOW8(value_23) = value_25 | value_60;
                                    value_60 = value_23;
                                    pointer_4 = pointer_5;
                                    pointer_5[value_18] = value_18 + (value_24 << 32);
                                    ++value_18;
                                    value_19 += 4;
                                } while (value_58 != value_18);
                                if ((uint32)value_58 >= 2) {
                                    LOW32(value_26) = (uint32)value_58 >> 1;
                                    do {
                                        value_28 = value_26;
                                        value_26 = (uint32)(value_26 - 1);
                                        value_29 = pointer_5[value_26];
                                        value_30 = 2 * value_28 - 1;
                                        value_27 = value_26;
                                        if (value_30 < (uint32)value_58) {
                                            value_31 = 2 * value_28 - 2;
                                            value_32 = value_26;
                                            while (1) {
                                                value_33 = value_31 + 2;
                                                if (value_33 >= (uint32)value_58) {
                                                    value_34 = value_30;
                                                } else {
                                                    if (pointer_5[value_33] <= pointer_5[value_30])
                                                        value_33 = value_30;
                                                    value_34 = value_33;
                                                }
                                                value_27 = value_34;
                                                value_35 = pointer_5[value_34];
                                                if (value_35 <= value_29)
                                                    break;
                                                pointer_5[value_32] = value_35;
                                                value_31 = 2 * value_34;
                                                value_30 = 2 * value_34 + 1;
                                                value_32 = value_34;
                                                if (value_30 >= (uint32)value_58)
                                                    goto LABEL_35;
                                            }
                                            value_27 = value_32;
                                        }
                                    LABEL_35:
                                        pointer_5[value_27] = value_29;
                                    } while ((uint32)value_26);
                                    value_36 = value_58 - 1;
                                    value_37 = *pointer_5;
                                    *pointer_5 = pointer_5[value_58 - 1];
                                    pointer_5[value_58 - 1] = value_37;
                                    if ((uint64)(value_58 - 1) >= 2) {
                                        do {
                                            value_46 = *pointer_5;
                                            value_47 = 0;
                                            LOW32(value_48) = 1;
                                            value_49 = 0;
                                            while (1) {
                                                value_50 = (uint32)(value_47 + 2);
                                                if (value_36 <= value_50) {
                                                    value_51 = value_48;
                                                } else {
                                                    if (pointer_5[value_50] <= pointer_5[(uint32)value_48])
                                                        LOW32(value_50) = value_48;
                                                    value_51 = value_50;
                                                }
                                                value_44 = value_51;
                                                value_52 = pointer_5[value_51];
                                                if (value_52 <= value_46)
                                                    break;
                                                pointer_5[value_49] = value_52;
                                                value_47 = 2 * value_51;
                                                value_48 = 2 * value_51 + 1;
                                                value_49 = value_51;
                                                if (value_36 <= value_48)
                                                    goto LABEL_52;
                                            }
                                            value_44 = value_49;
                                        LABEL_52:
                                            pointer_5[value_44] = value_46;
                                            value_45 = *pointer_5;
                                            *pointer_5 = pointer_5[value_36 - 1];
                                            pointer_5[--value_36] = value_45;
                                        } while (value_36 > 1);
                                    }
                                }
                                value_61 = value_60 ^ 1;
                                value_38 = (value_58 == 0) + value_58;
                                value_39 = 0;
                                do {
                                    value_40 = value_53 + 4LL * (uint32)pointer_4[value_39];
                                    value_41 = value_38;
                                    memcpy_import();
                                    pointer_4 = pointer_5;
                                    value_38 = value_41;
                                    *(uint32 *)(value_54 + 4 * value_39++) = buffer_1[0];
                                } while (value_41 != value_39);
                                vehicles_long_3f4cb8(pointer_5, value_40, value_42, value_54, value_43);
                                *((uint64 *)&pointer_1[value_4 + 1] + 1) = value_54;
                                BYTE1(pointer_1[value_4 + 2]) = value_61 & 1;
                                memcpy_import();
                                buffer_1[0] = value_54;
                                memcpy_import();
                                LOW8(buffer_1[0]) = 1;
                                memcpy_import();
                                LOW8(buffer_1[0]) = 0;
                                memcpy_import();
                                LOW32(vehicles_long_3f4ca0) = vehicles_long_3f4ca0 + 1;
                                value_17 = 1;
                            } else {
                                if (value_10)
                                    vehicles_long_3f4cb8(value_10, value_57, value_1, value_2, value_15);
                                if (value_16)
                                    vehicles_long_3f4cb8(value_16, value_57, value_1, value_2, value_15);
                            }
                            value_56 = (value_56 | value_17) & 1;
                        }
                    }
                } else {
                    value_21 = *((uint64 *)&pointer_3[value_4 + 1] + 1);
                    if (value_21) {
                        value_22 = value_1;
                        value_59 = LOW32(buffer_1[0]);
                        vehicles_long_3f4cb8(value_21, value_57, value_1, LOW32(buffer_1[0]), buffer_1);
                        value_2 = value_59;
                        value_5 = value_57;
                        value_1 = value_22;
                        pointer_1 = pointer_3;
                    }
                    *((uint64 *)&pointer_1[value_4 + 1] + 1) = 0;
                    LOW16(pointer_1[value_4 + 2]) = 0;
                    DWORD1(pointer_1[value_4 + 1]) = 0;
                    *(uint64 *)pointer_2 = value_5;
                    *((uint64 *)&pointer_1[value_4] + 1) = value_1;
                    LOW32(pointer_1[value_4 + 1]) = value_2;
                }
            } else {
            LABEL_20:
                value_20 = *((uint64 *)&pointer_1[value_4 + 1] + 1);
                if (value_20)
                    vehicles_long_3f4cb8(value_20, value_5, value_1, value_2, buffer_1);
                *((uint64 *)&pointer_1[value_4 + 1] + 1) = 0;
                LOW16(pointer_1[value_4 + 2]) = 0;
                DWORD1(pointer_1[value_4 + 1]) = 0;
                *(uint64 *)pointer_2 = 0;
            }
            ++value_3;
        } while (value_3 != 3);
        return value_56;
    }
    return result;
}

// Reads a catalogue's data address and count and checks the count. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
bool read_catalogue_header(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_3;
    bool result;

    if (!arg_1)
        return 0;
    if ((uint64)vehicles_block_3f4c80 == arg_1) {
        value_1 = 0;
    } else {
        value_1 = 1;
        if (*((uint64 *)&vehicles_block_3f4c80 + 1) != arg_1) {
            value_1 = 2;
            if ((uint64)vehicles_block_3f4c90 != arg_1)
                return 0;
        }
    }
    value_2 = *(uint64 *)&vehicles_block_3f4b30[7 * value_1 + 6];
    if (!value_2) {
        memcpy_import();
        value_2 = value_3;
    }
    if ((uint64)(value_2 - 0x10000) >> 16 > 0x7FFFFFFE)
        return 0;
    memcpy_import();
    memcpy_import();
    memcpy_import();
    *(uint64 *)arg_2 = value_3;
    AT(uint64, arg_2, 8) = value_3;
    AT(uint32, arg_2, 16) = value_3;
    result = 0;
    if ((uint64)(value_3 - 0x10000) < 0x7FFFFFFF0000LL)
        return (uint32)(value_3 - 1) < 0x40000;
    return result;
}

// Looks up a record by name hash in a vehicle catalogue.
int64 find_catalogue_record(int64 arg_1, uint32 arg_2) {
    int64 value_1, value_2, value_3, value_4, value_5, result, value_6, value_7, value_9;
    int value_8, value_10;
    uint64 buffer_1[2];

    if (!arg_1)
        return 0;
    if ((uint64)vehicles_block_3f4c80 != arg_1) {
        value_1 = 1;
        if (*((uint64 *)&vehicles_block_3f4c80 + 1) == arg_1)
            goto LABEL_6;
        value_1 = 2;
        if ((uint64)vehicles_block_3f4c90 == arg_1)
            goto LABEL_6;
        return 0;
    }
    value_1 = 0;
LABEL_6:
    if (!arg_2)
        return 0;
    value_9 = 112 * value_1;
    value_2 = *(uint64 *)&vehicles_block_3f4b30[7 * value_1 + 6];
    if (!value_2) {
        memcpy_import();
        value_2 = buffer_1[0];
    }
    if ((uint64)(value_2 - 0x10000) >> 16 > 0x7FFFFFFE)
        return 0;
    memcpy_import();
    value_3 = buffer_1[0];
    memcpy_import();
    value_4 = buffer_1[0];
    memcpy_import();
    value_5 = LOW32(buffer_1[0]);
    value_6 = buffer_1[0];
    value_7 = buffer_1[0];
    value_8 = buffer_1[0];
    result = 0;
    if ((uint64)(buffer_1[0] - 0x10000LL) < 0x7FFFFFFF0000LL && LOW32(buffer_1[0]) - 1 <= (uint32)0x3FFFFLL) {
        if (*(uint64 *)((char *)&vehicles_block_3f4b30[1] + value_9 + 8) &&
            *(uint64 *)((char *)vehicles_block_3f4b30 + value_9) == value_2 &&
            *(uint64 *)((char *)vehicles_block_3f4b30 + value_9 + 8) == buffer_1[0] &&
            *(uint32 *)((char *)&vehicles_block_3f4b30[1] + value_9) == LOW32(buffer_1[0])) {
            buffer_1[0] = *(uint64 *)((char *)&vehicles_block_3f4b30[1] + value_9 + 8);
            buffer_1[1] = value_4;
            value_10 = value_5;
            return search_catalogue_index(buffer_1, arg_2);
        } else {
            memcpy_import();
            if (LOW8(buffer_1[0]) == 1)
                memcpy_import();
            LOW32(value_9) = arg_2;
            ++vehicles_int_3f4ca8;
            while (1) {
                memcpy_import();
                if (LOW32(buffer_1[0])) {
                    memcpy_import();
                    if (LOW32(buffer_1[0]) == (uint32)value_9)
                        break;
                }
                value_3 += 4;
                if (!--value_5)
                    return 0;
            }
            return LOW32(buffer_1[0]) + buffer_1[0];
        }
    }
    return result;
}

// Searches a catalogue's sorted index for a hash and returns the record. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 search_catalogue_index(int64 arg_1, uint32 arg_2) {
    int64 value_1, value_3;
    uint32 value_2, value_4, value_5;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_5 = HIGH32(value_1);
    value_2 = AT(uint32, arg_1, 16);
    value_3 = 0;
    if (value_2) {
        do {
            memcpy_import();
            if (value_5) {
                memcpy_import();
                value_4 = value_5;
            } else {
                value_4 = 0;
            }
            if (value_4 < arg_2)
                LOW32(value_3) = value_3 + ((value_2 - (uint32)value_3) >> 1) + 1;
            else
                value_2 = value_3 + ((value_2 - (uint32)value_3) >> 1);
        } while ((uint32)value_3 < value_2);
        if ((uint32)value_3 < AT(uint32, arg_1, 16) && (memcpy_import(), value_5) && (memcpy_import(), value_5 == arg_2))
            return AT(uint64, arg_1, 8) + value_5;
        else
            return 0;
    }
    return value_3;
}

// Checks that a catalogue slot still holds the expected data.
bool is_catalogue_copy_in_place(int64 arg_1) {
    int64 value_1, value_2, value_3, value_4;
    bool result;

    if (!arg_1)
        return 0;
    if ((uint64)vehicles_block_3f4c80 == arg_1) {
        value_1 = 0;
        goto LABEL_6;
    }
    value_1 = 1;
    if (*((uint64 *)&vehicles_block_3f4c80 + 1) != arg_1) {
        value_1 = 2;
        if ((uint64)vehicles_block_3f4c90 != arg_1)
            return 0;
    }
LABEL_6:
    value_4 = value_1;
    value_2 = 7 * value_1;
    value_3 = *(uint64 *)&vehicles_block_3f4b30[7 * value_1 + 6];
    if (!value_3) {
        memcpy_import();
        value_3 = value_4;
    }
    if ((uint64)(value_3 - 0x10000) >> 16 > 0x7FFFFFFE)
        return 0;
    memcpy_import();
    memcpy_import();
    memcpy_import();
    result = 0;
    if ((uint64)(value_4 - 0x10000) < 0x7FFFFFFF0000LL && (int)value_4 - 1 <= (uint32)0x3FFFFLL) {
        if (!*((uint64 *)&vehicles_block_3f4b30[value_2 + 1] + 1) || *(uint64 *)&vehicles_block_3f4b30[value_2] != value_3 ||
            *((uint64 *)&vehicles_block_3f4b30[value_2] + 1) != value_4 ||
            (result = 1, LOW32(vehicles_block_3f4b30[value_2 + 1]) != (uint32)value_4)) {
            memcpy_import();
            if ((uint8)value_4 == 1) {
                memcpy_import();
                return 0;
            }
            return 0;
        }
    }
    return result;
}

// Swaps our catalogue copies back in where the game replaced them.
char reapply_catalogue_copies(void) {
    int64 value_1, value_3, value_5;
    uint64 value_2;
    char value_4;
    int128 *pointer_1;
    int128 *pointer_2;
    uint64 *pointer_3;
    uint64 *pointer_4;
    uint64 buffer_1[6];

    pointer_1 = &vehicles_block_3f4b90;
    pointer_2 = &vehicles_block_3f4b60;
    value_1 = 0;
    pointer_3 = buffer_1;
    value_4 = 0;
    do {
        if (*((uint8 *)pointer_1 - 63) && !*(uint64 *)pointer_1) {
            pointer_4 = pointer_3;
            memcpy_import();
            if ((uint64)(buffer_1[0] - 0x10000LL) >= 0x7FFFFFFF0000LL)
                goto LABEL_2;
            value_5 = buffer_1[0];
            memcpy_import();
            value_3 = buffer_1[0];
            memcpy_import();
            value_2 = buffer_1[0] - 0x10000LL;
            memcpy_import();
            if ((uint64)(value_3 - 0x10000) >= 0x7FFFFFFF0000LL) {
                pointer_3 = buffer_1;
            } else {
                pointer_3 = buffer_1;
                if (value_2 < 0x7FFFFFFF0000LL && LOW32(buffer_1[0]) - 1 <= (uint32)0x3FFFFLL && *((uint64 *)pointer_1 - 12) == value_5 &&
                    *((uint64 *)pointer_1 - 11) == value_3 && *((uint32 *)pointer_1 - 20) == LOW32(buffer_1[0])) {
                    pointer_4 = buffer_1;
                    memcpy_import();
                    if (LOW8(buffer_1[0]) != 1) {
                    LABEL_2:
                        pointer_3 = pointer_4;
                        goto LABEL_3;
                    }
                    memcpy_import();
                    pointer_3 = buffer_1;
                    if (LOW8(buffer_1[0]) == 1) {
                        *(uint64 *)pointer_1 = value_5;
                        **(uint64 **)((char *)&vehicles_block_3f4c80 + value_1) = pointer_2;
                        ++HIGH32(vehicles_long_3f4ca0);
                        value_4 = 1;
                    }
                }
            }
        }
    LABEL_3:
        value_1 += 8;
        pointer_1 += 7;
        pointer_2 += 7;
    } while (value_1 != 24);
    return value_4;
}

// Returns one stored catalogue value.
int64 get_catalogue_status_value(void) {
    return vehicles_long_3f4ca0;
}

// Returns whether a slot holds our copy, the game's data or neither.
int64 get_catalogue_slot_state(int64 arg_1) {
    int64 value_1, result, value_2;
    char value_3, value_4;

    if (!arg_1)
        return 0;
    if ((uint64)vehicles_block_3f4c80 == arg_1) {
        value_1 = 0;
    } else {
        value_1 = 1;
        if (*((uint64 *)&vehicles_block_3f4c80 + 1) != arg_1) {
            result = 0;
            value_1 = 2;
            if ((uint64)vehicles_block_3f4c90 != arg_1)
                return result;
        }
    }
    value_2 = *(uint64 *)&vehicles_block_3f4b30[7 * value_1 + 6];
    if (!value_2) {
        memcpy_import();
    }
    result = 0;
    if ((uint64)(value_2 - 0x10000) >> 16 <= 0x7FFFFFFE) {
        memcpy_import();
        result = 3;
        if (value_4 == 1) {
            memcpy_import();
            return (uint32)(value_3 == 1) + 1;
        }
    }
    return result;
}

// Creates a vehicle through the script function and holds a reference to it.
int64 create_vehicle_object(int64 object_creation, int64 arg_1, int64 arg_2, float amount_1) {
    uint32 object_creation_2, object_creation_3;
    int64 result;
    int64 *run_prepared_native_handler_2;

    object_creation_2 = begin_object_creation(0xB160382E3F59FF92LL, (uint128 *)arg_2);
    if (!object_creation_2)
        return 0;
    object_creation_3 = object_creation_2;
    memcpy_import();
    memcpy_import();
    memcpy_import();
    begin_native_call_context(0xE964952958DEF7B3LL);
    add_native_call_argument(object_creation);
    add_native_call_argument(0);
    add_native_call_argument(0);
    add_native_call_argument(0xFFFFFFFF00000000LL);
    add_native_call_argument(0);
    add_native_call_argument(0);
    add_native_call_argument(0);
    add_native_call_argument(65792);
    add_native_call_argument(0);
    add_native_call_argument(0);
    add_native_call_argument(0);
    add_native_call_argument(0);
    add_native_call_argument(0);
    add_native_call_argument(object_creation_3);
    run_prepared_native_handler_2 = (int64 *)run_prepared_native_handler();
    LOW8(result) = finish_object_creation(*run_prepared_native_handler_2, (uint64 *)arg_2);
    return result;
}

// From a hooked script call records a vehicle placed with a near-zero vector.
int64 record_still_vehicle(int64 arg_1, int64 *pointer_1, uint64 arg_2) {
    int64 result, value_1, value_2, value_3, value_4;
    float amount_1, amount_2, amount_3;

    result = 0x91692E90E3664484LL;
    if (arg_1 == 0x91692E90E3664484LL && arg_2 >= 4) {
        result = memcpy_import();
        if (*(float *)&int_16c7d8 <=
            (float)((float)(amount_3 * amount_3) + (float)((float)(amount_1 * amount_1) + (float)(amount_2 * amount_2)))) {
            result = get_elapsed_milliseconds();
            value_1 = vehicles_int_488740;
            if (vehicles_int_488740 <= 0)
                goto LABEL_11;
            value_2 = *pointer_1;
            value_3 = 0;
            do {
                if (*(uint64 *)((char *)&vehicles_data_488750 + value_3) == value_2 &&
                    *(uint64 *)((char *)&vehicles_data_488750 + value_3 + 8) == pointer_1[1]) {
                    *(uint32 *)((char *)&vehicles_data_488750 + value_3 + 32) = result;
                    return result;
                }
                value_3 += 40;
            } while (40LL * (uint32)vehicles_int_488740 != value_3);
            if (vehicles_int_488740 <= 31) {
            LABEL_11:
                ++vehicles_int_488740;
                value_4 = 5 * value_1;
                *(uint128 *)((char *)&vehicles_data_488750 + 8 * value_4) = *(uint128 *)pointer_1;
                *((uint64 *)&vehicles_data_488750 + value_4 + 2) = 0;
                *((uint32 *)&vehicles_data_488750 + 2 * value_4 + 6) = 0;
                *((uint32 *)&vehicles_data_488750 + 2 * value_4 + 7) = result;
                *((uint32 *)&vehicles_data_488750 + 2 * value_4 + 8) = result;
                *((uint16 *)&vehicles_data_488750 + 4 * value_4 + 18) = 0;
            }
        }
    }
    return result;
}

// Logs recorded vehicles that started moving or still stand with physics on.
int64 check_still_vehicles(void) {
    int64 result;
    int value_1, value_2;
    int128 wide_1;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7;
    char value_3;
    char *text_1;
    int128 *run_prepared_native_handler_2;
    int128 *run_prepared_native_handler_3;
    char *text_2;
    uint8 buffer_1[100];
    uint8 *pointer_1;

    result = get_elapsed_milliseconds();
    if (vehicles_int_488740 > 0) {
        value_1 = result;
        value_2 = 0;
        do {
            while (1) {
                text_1 = (char *)&vehicles_data_488750 + 40 * value_2;
                if ((uint32)(value_1 - *((uint32 *)text_1 + 8)) > 0x5DC)
                    goto LABEL_4;
                begin_native_call_context(0xD1F0E9882BD42914LL);
                add_native_call_argument(*(uint64 *)text_1);
                add_native_call_argument(*((uint64 *)text_1 + 1));
                run_prepared_native_handler_2 = run_prepared_native_handler();
                if (!run_prepared_native_handler_2 || !*(uint8 *)run_prepared_native_handler_2)
                    goto LABEL_4;
                if (*((uint8 *)&vehicles_data_488750 + 40 * value_2 + 37))
                    break;
                pointer_1 = (char *)&vehicles_data_488750 + 40 * value_2 + 37;
                begin_native_call_context(0xA03313B33C26950BLL);
                add_native_call_argument(*(uint64 *)text_1);
                add_native_call_argument(*((uint64 *)text_1 + 1));
                run_prepared_native_handler_3 = run_prepared_native_handler();
                if (!run_prepared_native_handler_3 || !*(uint8 *)run_prepared_native_handler_3 ||
                    (begin_native_call_context(0x6C660BB25792A0F9LL), add_native_call_argument(*(uint64 *)text_1),
                     add_native_call_argument(*((uint64 *)text_1 + 1)), add_native_call_argument(0), !run_prepared_native_handler())) {
                    *pointer_1 = 0;
                    goto LABEL_4;
                }
                memcpy_import();
                *pointer_1 = 1;
            LABEL_24:
                ++value_2;
                result = (uint32)vehicles_int_488740;
                if (value_2 >= vehicles_int_488740)
                    return result;
            }
            if ((uint32)(value_1 - *((uint32 *)&vehicles_data_488750 + 10 * value_2 + 7)) < 0xC8)
                goto LABEL_24;
            begin_native_call_context(0x6C660BB25792A0F9LL);
            add_native_call_argument(*(uint64 *)text_1);
            add_native_call_argument(*((uint64 *)text_1 + 1));
            add_native_call_argument(0);
            if (!run_prepared_native_handler())
                goto LABEL_24;
            memcpy_import();
            amount_1 = amount_5 - *((float *)&vehicles_data_488750 + 10 * value_2 + 4);
            amount_2 = amount_6 - *((float *)&vehicles_data_488750 + 10 * value_2 + 5);
            amount_3 = (float)(amount_2 * amount_2) + (float)((float)(amount_1 * amount_1) + *(float *)&int_16c598);
            amount_4 = amount_7 - *((float *)&vehicles_data_488750 + 10 * value_2 + 6);
            value_3 = *((uint8 *)&vehicles_data_488750 + 40 * value_2 + 36);
            if ((float)((float)(amount_4 * amount_4) + amount_3) > *(float *)&vehicles_int_16c90c) {
                if (!value_3 || vehicles_int_488c50 > 19)
                    goto LABEL_4;
                ++vehicles_int_488c50;
                goto LABEL_22;
            }
            if (!value_3) {
                text_2 = (char *)&vehicles_data_488750 + 40 * value_2 + 28;
                begin_native_call_context(0x2646BDFDE8E92878LL);
                add_native_call_argument(*(uint64 *)text_1);
                add_native_call_argument(*((uint64 *)text_1 + 1));
                add_native_call_argument(1);
                run_prepared_native_handler();
                text_2[8] = 1;
                *(uint32 *)text_2 = value_1;
                goto LABEL_24;
            }
            if (vehicles_int_488c50 <= 19) {
                ++vehicles_int_488c50;
            LABEL_22:
                measure_text_length_import();
                write_log_line(buffer_1);
            }
        LABEL_4:
            result = --vehicles_int_488740;
            *((uint64 *)text_1 + 4) = *((uint64 *)&vehicles_data_488750 + 5 * result + 4);
            wide_1 = *(uint128 *)((char *)&vehicles_data_488750 + 40 * result);
            *((uint128 *)text_1 + 1) = *(uint128 *)((char *)&vehicles_data_488750 + 40 * result + 16);
            *(uint128 *)text_1 = wide_1;
        } while (value_2 < (int)result);
    }
    return result;
}

// Rearranges the found addresses and sets the catalogue slots.
int64 apply_catalogue_addresses(int64 arg_1) {
    int128 buffer_1[3];

    memcpy_import();
    buffer_1[0] = AT(uint128, arg_1, 72);
    buffer_1[1] = (int128)AS(long, mm_shuffle_epi32(mm_loadu_si128((const Vec128 *)(arg_1 + 88)), 78));
    return set_catalogue_slots(buffer_1);
}

// Writes the parts fitted to a vehicle into records.
int64 list_vehicle_parts(int arg_1, uint32 *pointer_1, int64 arg_2, uint32 arg_3) {
    uint32 value_1, value_3;
    int64 value_2, value_4;
    int128 catalogue_record;

    value_1 = 0;
    if (arg_1 && vehicles_long_489200) {
        value_2 = vehicles_long_489200();
        if ((uint64)(value_2 - 0x10000) >> 16 > 0x7FFFFFFE)
            return 0;
        memcpy_import();
        value_3 = catalogue_record;
        memcpy_import();
        if ((uint32)catalogue_record > 0x400 || (uint32)catalogue_record && (uint64)(catalogue_record - 0x10000) >= 0x7FFFFFFF0000LL) {
            return 0;
        } else {
            value_1 = value_2 + 736;
            memcpy_import();
            *pointer_1 = catalogue_record;
            pointer_1[1] = value_3;
            if (value_3 < arg_3)
                arg_3 = value_3;
            LOW8(value_1) = 1;
            if (arg_3) {
                value_4 = 0;
                do {
                    memcpy_import();
                    read_part_record_header(&catalogue_record, catalogue_record);
                    *(uint128 *)arg_2 = catalogue_record;
                    value_4 += 8;
                    arg_2 += 24;
                } while (8LL * arg_3 != value_4);
            }
        }
    }
    return value_1;
}

// Returns the part of a vehicle in a given slot hash.
int64 find_vehicle_part_in_slot(int arg_1, int arg_2) {
    int64 result, value_1, value_2, catalogue_record;

    result = 0;
    if (arg_2 && arg_1 && vehicles_long_489200) {
        if ((uint64)(vehicles_long_489200() - 0x10000) >> 16 > 0x7FFFFFFE)
            return 0;
        memcpy_import();
        value_1 = (uint32)catalogue_record;
        memcpy_import();
        if ((uint32)(catalogue_record - 1) > 0x3FF)
            return 0;
        value_2 = catalogue_record;
        if ((uint64)(catalogue_record - 0x10000) >= 0x7FFFFFFF0000LL) {
            return 0;
        } else {
            while (1) {
                memcpy_import();
                read_part_record_header(&catalogue_record, catalogue_record);
                if (HIGH32(catalogue_record) == arg_2)
                    break;
                value_2 += 8;
                if (!--value_1)
                    return 0;
            }
            return (uint32)catalogue_record;
        }
    }
    return result;
}

// Looks up a part and calls the game's add function with it.
char fit_vehicle_part(int arg_1, uint32 arg_2, uint32 arg_3, uint8 arg_4) {
    char result, value_5;
    int64 value_1, catalogue_record, value_2, value_3;
    uint32 value_4;

    if (!vehicles_long_489228)
        return 0;
    result = 0;
    if (arg_1 && vehicles_long_489200) {
        value_1 = vehicles_long_489200();
        if ((uint64)(value_1 - 0x10000) >> 16 <= 0x7FFFFFFE && (memcpy_import(), memcpy_import(), value_4 <= 0x400) &&
            (!value_4 || (uint64)(value_3 - 0x10000) < 0x7FFFFFFF0000LL) &&
            (catalogue_record = find_catalogue_record(vehicles_long_489238, arg_2)) != 0 &&
            (value_2 = catalogue_record, memcpy_import(), value_5 == 1)) {
            vehicles_long_489228(value_1, value_2, arg_3, arg_4);
            return 1;
        } else {
            return 0;
        }
    }
    return result;
}

extern _UNKNOWN inside_11f50e;
extern _UNKNOWN inside_11f510;

// Checks the arguments and forwards to part removal. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 remove_slot_part_checked(int arg_1) {
    if (!vehicles_long_489230)
        continue_at(inside_11f50e);
    if (!arg_1 || !vehicles_long_489200)
        continue_at(inside_11f510);
    return ((char (*)())remove_vehicle_slot_part)();
}

// Calls the game's removal function for a slot after checking the catalogue.
char remove_vehicle_slot_part(int64 arg_1, uint32 arg_2, uint32 arg_3, int64 (*pointer_1)(int64)) {
    int64 value_1, value_2;
    uint32 value_3;
    char value_4;

    value_1 = pointer_1(arg_1);
    if ((uint64)(value_1 - 0x10000) >> 16 > 0x7FFFFFFE)
        return 0;
    memcpy_import();
    memcpy_import();
    if (value_3 > 0x400 || value_3 && (uint64)(value_2 - 0x10000) >= 0x7FFFFFFF0000LL)
        return 0;
    if (!find_catalogue_record(vehicles_long_489238, arg_2))
        return 0;
    memcpy_import();
    if (value_4 != 1)
        return 0;
    vehicles_long_489230(value_1, arg_2, arg_3);
    return 1;
}

// Fits a part to a vehicle, first handling parts that conflict.
int64 add_vehicle_part(int arg_1, uint32 arg_2) {
    uint32 value_1, value_5, value_7, value_10;
    int64 value_2, value_3, value_4, catalogue_record, value_6, value_9, value_11, catalogue_record_2, value_12;
    int value_8;
    char value_13;
    uint8 *pointer_1;
    uint64 buffer_1[1152];

    if (!vehicles_long_489228)
        return 0;
    value_1 = 0;
    if (arg_1 && vehicles_long_489200) {
        value_2 = vehicles_long_489200();
        if ((uint64)(value_2 - 0x10000) >> 16 > 0x7FFFFFFE)
            return 0;
        memcpy_import();
        value_3 = LOW32(buffer_1[0]);
        memcpy_import();
        if (LOW32(buffer_1[0]) > 0x400uLL)
            return 0;
        value_4 = buffer_1[0];
        if (LOW32(buffer_1[0])) {
            if ((uint64)(buffer_1[0] - 0x10000LL) >= 0x7FFFFFFF0000LL)
                return 0;
        }
        catalogue_record = find_catalogue_record(vehicles_long_489238, arg_2);
        value_1 = 0;
        if (catalogue_record) {
            value_11 = value_2;
            catalogue_record_2 = catalogue_record;
            memcpy_import();
            value_13 = buffer_1[0];
            value_10 = 0;
            if (LOW32(buffer_1[0])) {
                value_1 = 0;
                value_5 = 0;
                do {
                    memcpy_import();
                    if ((uint64)(value_12 - 0x10000) < 0x7FFFFFFF0000LL) {
                        if (value_5 == 1024) {
                            value_5 = 1024;
                        } else {
                            pointer_1 = (uint8 *)(value_12 + 25);
                            memcpy_import();
                            if ((uint8)value_12 != 1) {
                                buffer_1[value_5] = pointer_1;
                                *((uint8 *)&buffer_1[1024] + value_5) = *pointer_1;
                                value_6 = value_10++;
                                value_1 = value_10;
                                *(uint8 *)buffer_1[value_6] = 1;
                                value_5 = value_1;
                            }
                        }
                    }
                    value_4 += 8;
                    --value_3;
                } while (value_3);
            }
            vehicles_long_489228(value_11, catalogue_record_2, 0, value_13 == 1);
            if (value_1) {
                value_7 = value_1;
                value_8 = value_1 & 3;
                if ((value_1 & 3) != 0) {
                    do {
                        value_10 = --value_7;
                        *(uint8 *)buffer_1[value_7] = *((uint8 *)&buffer_1[1024] + value_7);
                        --value_8;
                    } while (value_8);
                }
                if (value_1 >= 4) {
                    value_9 = 0;
                    do {
                        value_10 = value_7 - 1 + value_9;
                        *(uint8 *)buffer_1[value_7 - 1 + (uint32)value_9] = *((uint8 *)&buffer_1[1023] + value_7 + (uint32)value_9 + 7);
                        value_10 = value_7 - 2 + value_9;
                        *(uint8 *)buffer_1[value_7 - 2 + (uint32)value_9] = *((uint8 *)&buffer_1[1023] + value_7 + (uint32)value_9 + 6);
                        value_10 = value_7 - 3 + value_9;
                        *(uint8 *)buffer_1[value_7 - 3 + (uint32)value_9] = *((uint8 *)&buffer_1[1023] + value_7 + (uint32)value_9 + 5);
                        value_10 = value_7 - 4 + value_9;
                        *(uint8 *)buffer_1[value_7 - 4 + (uint32)value_9] = *((uint8 *)&buffer_1[1023] + value_7 + (uint32)value_9 + 4);
                        value_9 -= 4;
                    } while ((uint32)value_9 + value_7);
                }
            }
            LOW8(value_1) = 1;
        }
    }
    return value_1;
}

// Removes a part from a vehicle with a temporary flag change.
char remove_vehicle_part(int arg_1, uint32 arg_2) {
    char result, value_2, value_5;
    int64 value_1, catalogue_record, value_3;
    uint32 value_4;
    char *text_1;

    if (!vehicles_long_489230)
        return 0;
    result = 0;
    if (arg_1 && vehicles_long_489200) {
        value_1 = vehicles_long_489200();
        if ((uint64)(value_1 - 0x10000) >> 16 > 0x7FFFFFFE)
            return 0;
        memcpy_import();
        memcpy_import();
        if (value_4 > 0x400 || value_4 && (uint64)(value_3 - 0x10000) >= 0x7FFFFFFF0000LL)
            return 0;
        catalogue_record = find_catalogue_record(vehicles_long_489238, arg_2);
        if (!catalogue_record) {
            return 0;
        } else {
            if ((uint64)(catalogue_record - 0x10000) >= 0x7FFFFFFF0000LL ||
                (text_1 = (char *)(catalogue_record + 25), memcpy_import(), value_5 == 1)) {
                vehicles_long_489230(value_1, arg_2, 0);
            } else {
                value_2 = *text_1;
                *text_1 = 1;
                vehicles_long_489230(value_1, arg_2, 0);
                *text_1 = value_2;
            }
            return 1;
        }
    }
    return result;
}

// Tells whether a part fits a vehicle by comparing the catalogue lists.
bool does_vehicle_mod_fit(uint32 arg_1, int arg_2) {
    int64 catalogue_record, catalogue_record_2, catalogue_record_3, value_1, value_2, value_3, value_5, value_6, value_7, value_9,
        catalogue_record_4;
    int value_4, value_8, value_10, value_11;
    char value_12;

    catalogue_record = find_catalogue_record(vehicles_long_489238, arg_2);
    if (catalogue_record) {
        catalogue_record_2 = catalogue_record;
        memcpy_import();
        catalogue_record_3 = 0;
        if ((uint8)catalogue_record_4 == 1)
            catalogue_record_3 = catalogue_record_2;
    } else {
        catalogue_record_3 = 0;
    }
    read_part_record_header(&catalogue_record_4, catalogue_record_3);
    value_10 = HIGH32(catalogue_record_4);
    if (!HIGH32(catalogue_record_4) || !find_vehicle_kit_record(arg_1))
        return 0;
    value_12 = 0;
    memcpy_import();
    value_1 = catalogue_record_4;
    memcpy_import();
    value_9 = (uint32)catalogue_record_4;
    if ((uint32)catalogue_record_4 && (uint32)catalogue_record_4 < 0x1001uLL &&
        (uint64)(value_1 - 0x800000000000LL) >= 0xFFFF800000010000LL) {
        value_2 = 0;
        do {
            memcpy_import();
            if ((uint64)(catalogue_record_4 - 0x10000) < 0x7FFFFFFF0000LL) {
                memcpy_import();
                if ((uint64)(catalogue_record_4 - 0x10000) < 0x7FFFFFFF0000LL) {
                    memcpy_import();
                    value_5 = catalogue_record_4;
                    memcpy_import();
                    value_6 = (uint32)catalogue_record_4;
                    if ((uint32)catalogue_record_4 < 0x1001uLL && (uint64)(value_5 - 0x10000) < 0x7FFFFFFF0000LL) {
                        if ((uint32)catalogue_record_4) {
                            while (1) {
                                memcpy_import();
                                if ((uint32)catalogue_record_4 == value_10)
                                    break;
                                value_5 += 4;
                                if (!--value_6)
                                    goto LABEL_15;
                            }
                            memcpy_import();
                            value_3 = catalogue_record_4;
                            memcpy_import();
                            value_4 = catalogue_record_4;
                            if ((uint32)catalogue_record_4 >= 0x1001 || (uint64)(value_3 - 0x10000) >= 0x7FFFFFFF0000LL) {
                                value_3 = 0;
                                value_4 = 0;
                            }
                            catalogue_record_4 = value_3;
                            value_11 = value_4;
                            check_part_in_kit(&catalogue_record_4);
                        }
                    }
                }
            }
        LABEL_15:
            ++value_2;
        } while (value_2 != value_9);
    }
    memcpy_import();
    value_7 = catalogue_record_4;
    memcpy_import();
    value_8 = 0;
    if ((uint32)catalogue_record_4 < 0x1001 && (uint64)(value_7 - 0x10000) < 0x7FFFFFFF0000LL)
        value_8 = catalogue_record_4;
    else
        value_7 = 0;
    catalogue_record_4 = value_7;
    value_11 = value_8;
    check_part_in_kit(&catalogue_record_4);
    return value_12 != 0;
}

// Reads a catalogue record's id, list and type into a small structure.
int64 read_part_record_header(int64 catalogue_record, int64 catalogue_record_2) {
    int value_1;
    int64 value_2;

    if ((uint64)(catalogue_record_2 - 0x10000) >> 16 >= 0x7FFFFFFF) {
        *(uint128 *)catalogue_record = 0;
        AT(uint64, catalogue_record, 16) = 0;
    } else {
        memcpy_import();
        memcpy_import();
        value_1 = 0;
        if ((uint64)(value_2 - 0x10000) < 0x7FFFFFFF0000LL) {
            memcpy_import();
        }
        AT(uint32, catalogue_record, 4) = value_1;
        AT(uint64, catalogue_record, 8) = value_2;
        memcpy_import();
    }
    return catalogue_record;
}

// Finds the catalogue record listing what a vehicle can take.
int64 find_vehicle_kit_record(int arg_1) {
    int64 result, value_1, catalogue_record, catalogue_record_2, value_2;

    result = 0;
    if (arg_1 && vehicles_long_489200) {
        if ((uint64)(vehicles_long_489200() - 0x10000) >> 16 > 0x7FFFFFFE)
            return 0;
        memcpy_import();
        memcpy_import();
        if ((uint32)value_2 > 0x400 || (uint32)value_2 && (uint64)(value_2 - 0x10000) >= 0x7FFFFFFF0000LL)
            return 0;
        value_1 = vehicles_long_489240;
        memcpy_import();
        catalogue_record = find_catalogue_record(value_1, value_2);
        if (!catalogue_record) {
            return 0;
        } else {
            catalogue_record_2 = catalogue_record;
            memcpy_import();
            result = 0;
            if ((uint8)value_2 == 1)
                return catalogue_record_2;
        }
    }
    return result;
}

// Walks a kit's groups looking for a given part.
int64 check_part_in_kit(int64 catalogue_record) {
    int64 result, catalogue_record_2, value_3, value_4, value_6, value_7, value_9;
    uint64 value_1;
    char value_2;
    int value_5, value_8;
    char *text_1;
    char *text_2;
    int *pointer_1;
    int *pointer_2;

    if (AT(uint32, catalogue_record, 8)) {
        catalogue_record_2 = catalogue_record;
        text_1 = text_2;
        value_1 = 0;
        while (1) {
            memcpy_import();
            if ((uint64)(value_9 - 0x10000) >= 0x7FFFFFFF0000LL)
                goto LABEL_5;
            if (*text_1)
                goto LABEL_3;
            memcpy_import();
            if ((uint64)(value_9 - 0x10000) >= 0x7FFFFFFF0000LL)
                goto LABEL_21;
            memcpy_import();
            value_3 = value_9;
            memcpy_import();
            value_4 = (uint32)value_9;
            value_2 = 0;
            if ((uint32)value_9 < 0x1001uLL && (uint64)(value_9 - 0x10000) < 0x7FFFFFFF0000LL) {
                if (!(uint32)value_9)
                    goto LABEL_21;
                value_5 = *pointer_1;
                while (1) {
                    memcpy_import();
                    if ((uint32)value_9 == value_5)
                        break;
                    value_3 += 4;
                    value_2 = 0;
                    if (!--value_4)
                        goto LABEL_4;
                }
                memcpy_import();
                if ((uint64)(value_9 - 0x10000) >= 0x7FFFFFFF0000LL) {
                LABEL_21:
                    value_2 = 0;
                    goto LABEL_4;
                }
                memcpy_import();
                value_6 = value_9;
                memcpy_import();
                value_7 = (uint32)value_9;
                value_2 = 0;
                if ((uint32)value_9 < 0x1001uLL && (uint64)(value_9 - 0x10000) < 0x7FFFFFFF0000LL)
                    break;
            }
        LABEL_4:
            text_1 = text_2;
            *text_2 = value_2;
            catalogue_record_2 = catalogue_record;
        LABEL_5:
            ++value_1;
            result = AT(uint32, catalogue_record_2, 8);
            if (value_1 >= result)
                return result;
        }
        value_8 = *pointer_2;
        while (1) {
            memcpy_import();
            if ((uint32)value_9 == value_8)
                break;
            value_6 += 4;
            value_2 = 0;
            if (!--value_7)
                goto LABEL_4;
        }
    LABEL_3:
        value_2 = 1;
        goto LABEL_4;
    }
    return result;
}

// Collects the parts a vehicle can take into an array.
int64 list_fitting_vehicle_parts(int64 arg_1, int64 arg_2, int arg_3) {
    int64 value_1, value_4, value_5, value_8, value_10;
    int value_2, value_3, value_6, value_9, value_11;
    uint32 value_7;

    value_5 = arg_2;
    value_6 = arg_3;
    value_7 = 0;
    if (!find_vehicle_kit_record(arg_1))
        return 0;
    memcpy_import();
    value_1 = value_8;
    memcpy_import();
    value_2 = value_8;
    value_3 = 0;
    if ((uint32)value_8 >= 0x1001 || (uint64)(value_8 - 0x10000) >> 16 >= 0x7FFFFFFF) {
        value_1 = 0;
        value_2 = 0;
    }
    value_8 = value_1;
    value_9 = value_2;
    collect_kit_part_ids(&value_8, &value_5);
    memcpy_import();
    value_4 = value_10;
    memcpy_import();
    if ((uint32)value_10 < 0x1001 && (uint64)(value_4 - 0x10000) >> 16 < 0x7FFFFFFF)
        value_3 = value_10;
    else
        value_4 = 0;
    value_10 = value_4;
    value_11 = value_3;
    collect_kit_part_ids(&value_10, &value_5);
    return value_7;
}

// Adds the part ids of each group to the output without duplicates.
void collect_kit_part_ids(int64 arg_1, int64 arg_2) {
    uint64 value_1;
    int64 value_2, value_4, value_6, value_7;
    uint32 value_3, value_5;

    if (AT(uint32, arg_1, 8)) {
        value_1 = 0;
        do {
            memcpy_import();
            if ((uint64)(value_7 - 0x10000) < 0x7FFFFFFF0000LL) {
                memcpy_import();
                memcpy_import();
                memcpy_import();
                if ((uint32)value_7) {
                    if ((uint32)value_7 < 0x1001uLL && (uint64)(value_7 - 0x800000000000LL) >= 0xFFFF800000010000LL) {
                        value_2 = 0;
                        do {
                            memcpy_import();
                            value_3 = AT(uint32, arg_2, 8);
                            value_4 = AT(uint32, arg_2, 12);
                            value_5 = value_3;
                            if ((uint32)value_4 < value_3)
                                value_5 = AT(uint32, arg_2, 12);
                            if (value_5) {
                                value_6 = 0;
                                while (*(uint32 *)(*(uint64 *)arg_2 + 4 * value_6) != (uint32)value_7) {
                                    if (value_5 == ++value_6)
                                        goto LABEL_16;
                                }
                            } else {
                            LABEL_16:
                                if ((uint32)value_4 < value_3) {
                                    *(uint32 *)(*(uint64 *)arg_2 + 4 * value_4) = value_7;
                                    LOW32(value_4) = AT(uint32, arg_2, 12);
                                }
                                AT(uint32, arg_2, 12) = value_4 + 1;
                            }
                            ++value_2;
                        } while (value_2 != (uint32)value_7);
                    }
                }
            }
            ++value_1;
        } while (value_1 < AT(uint32, arg_1, 8));
    }
}

// Collects the parts a vehicle can take in one slot.
int64 list_vehicle_slot_options(int64 arg_1, int arg_2, int64 arg_3, int arg_4) {
    uint32 value_1, value_14;
    int64 value_2, value_3, value_5, value_6, value_8, value_9, value_11, value_12, value_17;
    int value_4, value_10, value_13, value_15, value_16, value_18;
    bool value_7;

    value_16 = arg_2;
    value_12 = arg_3;
    value_13 = arg_4;
    value_14 = 0;
    value_1 = 0;
    value_15 = arg_2;
    if (arg_2 && find_vehicle_kit_record(arg_1)) {
        memcpy_import();
        memcpy_import();
        value_11 = (uint32)value_17;
        if ((uint32)value_17 && (uint32)value_17 < 0x1001uLL && (uint64)(value_17 - 0x800000000000LL) >= 0xFFFF800000010000LL) {
            value_2 = 0;
            do {
                memcpy_import();
                if ((uint64)(value_17 - 0x10000) < 0x7FFFFFFF0000LL) {
                    memcpy_import();
                    if ((uint64)(value_17 - 0x10000) < 0x7FFFFFFF0000LL) {
                        memcpy_import();
                        value_5 = value_17;
                        memcpy_import();
                        value_6 = (uint32)value_17;
                        value_7 = (uint32)value_17 >= 0x1001uLL || (uint64)(value_5 - 0x800000000000LL) < 0xFFFF800000010000LL;
                        value_8 = 0;
                        if (!value_7)
                            value_8 = value_5;
                        if ((uint32)value_17 && !value_7) {
                            while (1) {
                                memcpy_import();
                                if ((uint32)value_17 == value_15)
                                    break;
                                value_8 += 4;
                                if (!--value_6)
                                    goto LABEL_9;
                            }
                            memcpy_import();
                            value_3 = value_17;
                            memcpy_import();
                            value_4 = value_17;
                            if ((uint32)value_17 >= 0x1001 || (uint64)(value_3 - 0x10000) >= 0x7FFFFFFF0000LL) {
                                value_3 = 0;
                                value_4 = 0;
                            }
                            value_17 = value_3;
                            value_18 = value_4;
                            collect_slot_part_ids(&value_17, &value_16, &value_12);
                        }
                    }
                }
            LABEL_9:
                ++value_2;
            } while (value_2 != value_11);
        }
        memcpy_import();
        value_9 = value_17;
        memcpy_import();
        value_10 = 0;
        if ((uint32)value_17 < 0x1001 && (uint64)(value_9 - 0x10000) < 0x7FFFFFFF0000LL)
            value_10 = value_17;
        else
            value_9 = 0;
        value_17 = value_9;
        value_18 = value_10;
        collect_slot_part_ids(&value_17, &value_16, &value_12);
        return value_14;
    }
    return value_1;
}

// Gathers the ids matching a slot from all groups.
int64 collect_slot_part_ids(int64 arg_1, int *pointer_1, int64 arg_2) {
    int64 result, value_2, value_3, value_5, value_6, catalogue_record, catalogue_record_2, value_9, value_11, value_12;
    uint64 value_1;
    int value_4;
    uint32 value_7, value_8, value_10;
    uint32 catalogue_record_3[16];

    if (AT(uint32, arg_1, 8)) {
        value_1 = 0;
        do {
            memcpy_import();
            if ((uint64)(*(uint64 *)catalogue_record_3 - 0x10000LL) < 0x7FFFFFFF0000LL) {
                memcpy_import();
                if ((uint64)(*(uint64 *)catalogue_record_3 - 0x10000LL) < 0x7FFFFFFF0000LL) {
                    memcpy_import();
                    value_2 = *(uint64 *)catalogue_record_3;
                    memcpy_import();
                    value_3 = catalogue_record_3[0];
                    if (catalogue_record_3[0] < 0x1001uLL && (uint64)(value_2 - 0x10000) < 0x7FFFFFFF0000LL) {
                        if (catalogue_record_3[0]) {
                            value_4 = *pointer_1;
                            while (1) {
                                memcpy_import();
                                if (catalogue_record_3[0] == value_4)
                                    break;
                                value_2 += 4;
                                if (!--value_3)
                                    goto LABEL_3;
                            }
                            memcpy_import();
                            if ((uint64)(*(uint64 *)catalogue_record_3 - 0x10000LL) < 0x7FFFFFFF0000LL) {
                                memcpy_import();
                                value_5 = *(uint64 *)catalogue_record_3;
                                memcpy_import();
                                value_12 = catalogue_record_3[0];
                                if (catalogue_record_3[0]) {
                                    if (catalogue_record_3[0] < 0x1001uLL && (uint64)(value_5 - 0x800000000000LL) >= 0xFFFF800000010000LL) {
                                        value_6 = 0;
                                        do {
                                            memcpy_import();
                                            value_7 = catalogue_record_3[0];
                                            catalogue_record = find_catalogue_record(vehicles_long_489238, catalogue_record_3[0]);
                                            if (catalogue_record) {
                                                catalogue_record_2 = catalogue_record;
                                                memcpy_import();
                                                if (LOW8(catalogue_record_3[0]) != 1)
                                                    catalogue_record_2 = 0;
                                            } else {
                                                catalogue_record_2 = 0;
                                            }
                                            read_part_record_header(catalogue_record_3, catalogue_record_2);
                                            if (catalogue_record_3[1] == *pointer_1) {
                                                value_8 = AT(uint32, arg_2, 8);
                                                value_9 = AT(uint32, arg_2, 12);
                                                value_10 = value_8;
                                                if ((uint32)value_9 < value_8)
                                                    value_10 = AT(uint32, arg_2, 12);
                                                if (value_10) {
                                                    value_11 = 0;
                                                    while (*(uint32 *)(*(uint64 *)arg_2 + 4 * value_11) != value_7) {
                                                        if (value_10 == ++value_11)
                                                            goto LABEL_30;
                                                    }
                                                } else {
                                                LABEL_30:
                                                    if ((uint32)value_9 < value_8) {
                                                        *(uint32 *)(*(uint64 *)arg_2 + 4 * value_9) = value_7;
                                                        LOW32(value_9) = AT(uint32, arg_2, 12);
                                                    }
                                                    AT(uint32, arg_2, 12) = value_9 + 1;
                                                }
                                            }
                                            ++value_6;
                                        } while (value_6 != value_12);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        LABEL_3:
            ++value_1;
            result = (int64)catalogue_record_3;
        } while (value_1 < AT(uint32, arg_1, 8));
    }
    return result;
}

// Returns the states of two catalogue slots packed together.
int64 get_catalogue_states(void) {
    uint32 catalogue_slot_state;
    int64 catalogue_slot_state_2;

    catalogue_slot_state = get_catalogue_slot_state(vehicles_long_489238);
    catalogue_slot_state_2 = (uint32)get_catalogue_slot_state(vehicles_long_489240);
    get_catalogue_slot_state(vehicles_long_489250);
    return (catalogue_slot_state_2 << 32) | catalogue_slot_state;
}

// Returns the record count of the parts catalogue.
int64 get_part_catalogue_count(void) {
    int64 buffer_1[3];

    if (read_catalogue_header(vehicles_long_489238, buffer_1))
        return buffer_1[0];
    else
        return 0;
}

// Copies matching records of the parts catalogue to a buffer.
int64 list_part_catalogue_records(int64 arg_1, uint32 arg_2) {
    uint32 value_1, value_7, value_9;
    int64 value_2, value_4, catalogue_record, value_5, value_6, value_8;
    uint64 value_3;
    int128 catalogue_record_2;
    uint64 buffer_1[2];

    value_9 = arg_2;
    value_8 = arg_1;
    value_1 = 0;
    if (read_catalogue_header(vehicles_long_489238, buffer_1) && value_7) {
        value_2 = 0;
        value_3 = 0;
        value_1 = 0;
        do {
            memcpy_import();
            value_4 = (uint32)catalogue_record_2;
            if ((uint32)catalogue_record_2) {
                memcpy_import();
                if ((uint8)catalogue_record_2 == 1) {
                    catalogue_record = buffer_1[1] + value_4;
                    if (catalogue_record) {
                        if (value_8 && value_1 < value_9) {
                            read_part_record_header(&catalogue_record_2, catalogue_record);
                            value_5 = 3LL * value_1;
                            value_6 = value_8;
                            *(uint128 *)(value_6 + 8 * value_5) = catalogue_record_2;
                        }
                        ++value_1;
                    }
                }
            }
            ++value_3;
            value_2 += 4;
        } while (value_3 < value_7);
    }
    return value_1;
}

// Returns the records address and count of one of three catalogues.
int64 get_catalogue_data_and_count(int64 arg_1, uint32 *pointer_1, uint32 *pointer_2) {
    int64 result, value_1, value_2, value_6;
    int value_3, value_4, value_7;
    uint32 value_5;
    uint8 value_8;
    uint8 buffer_1[8];
    uint32 *pointer_3;
    uint32 *pointer_4;

    LOW8(result) = read_catalogue_pool(arg_1, buffer_1);
    if ((uint8)result) {
        pointer_4 = pointer_1;
        pointer_3 = pointer_2;
        value_8 = result;
        value_1 = value_5;
        value_6 = value_5;
        if (value_5) {
            value_3 = 0;
            do {
                memcpy_import();
                value_3 += (value_4 & ~value_7) == 0;
                value_2 += 4;
                --value_1;
            } while (value_1);
        } else {
            value_3 = 0;
        }
        *pointer_4 = value_3;
        *pointer_3 = value_6;
        return value_8;
    }
    return result;
}

// Reads and validates the header of one of the three game catalogues.
bool read_catalogue_pool(int arg_1, int64 arg_2) {
    bool result;
    int64 value_1;

    if (!*((uint64 *)&block_489280 + arg_1))
        return 0;
    memcpy_import();
    if ((uint64)(value_1 - 0x10000) >> 16 > 0x7FFFFFFE)
        return 0;
    memcpy_import();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    *(uint64 *)arg_2 = value_1;
    AT(uint64, arg_2, 8) = value_1;
    AT(uint32, arg_2, 16) = value_1;
    AT(uint32, arg_2, 20) = value_1;
    AT(uint32, arg_2, 24) = value_1;
    result = 0;
    if ((uint64)(value_1 - 0x10000) < 0x7FFFFFFF0000LL && (uint32)(value_1 - 64) <= 0x3FC0)
        return (int)value_1 - 1 < (uint32)0x10000LL && (uint32)value_1 != 0;
    return result;
}

// Writes the keys of a catalogue's records to a buffer.
int64 list_catalogue_keys(int64 arg_1, int64 arg_2, int arg_3) {
    int value_1, value_8, value_9, value_10;
    int64 value_2, value_3, value_4, value_5, value_7;
    uint32 value_6;
    int128 wide_1;
    char value_11;
    uint64 buffer_1[2];

    value_9 = arg_3;
    value_7 = arg_2;
    value_1 = -1;
    if (*((uint64 *)&world_block_489290 + 1)) {
        value_10 = arg_1;
        if (read_catalogue_pool(arg_1, buffer_1)) {
            value_2 = value_6;
            if (value_6) {
                value_11 = vehicles_data_1bcbf0[value_10];
                value_3 = buffer_1[0];
                value_4 = buffer_1[1];
                value_1 = 0;
                do {
                    memcpy_import();
                    if ((~(uint32)wide_1 & value_8) == 0) {
                        if (value_10 == 1 || (memcpy_import(), (uint8)wide_1 == value_11)) {
                            wide_1 = 0;
                            (*((void (**)(int64, int128 *, uint64))&world_block_489290 + 1))(value_3, &wide_1, 0);
                            if ((uint64)(wide_1 + 1) >= 2 && *((uint64 *)&wide_1 + 1) && *((uint64 *)&wide_1 + 1) != -1) {
                                if (value_1 < value_9)
                                    *(uint128 *)(value_7 + 16LL * value_1) = wide_1;
                                ++value_1;
                            }
                        }
                    }
                    value_3 += value_5;
                    value_4 += 4;
                    --value_2;
                } while (value_2);
            } else {
                return 0;
            }
        }
    }
    return (uint32)value_1;
}

// Returns one catalogue's header.
int64 get_catalogue_pool_info(int64 arg_1, int64 arg_2) {
    int64 result;

    LOW8(result) = read_catalogue_pool(arg_1, arg_2);
    return result;
}

// Determines which catalogue a record address belongs to and its position.
bool find_catalogue_of_record(uint64 arg_1, uint32 arg_2, uint128 *pointer_1) {
    uint32 value_1, value_6, value_7;
    uint64 value_2, value_3, value_5;
    int64 value_4;
    bool result;
    int value_8;
    uint128 *pointer_2;
    uint128 buffer_1[4];

    value_1 = 0;
    if (*((uint64 *)&world_block_489290 + 1)) {
        pointer_2 = pointer_1;
        while (1) {
            if (!read_catalogue_pool(value_1, &value_5))
                goto LABEL_11;
            value_2 = arg_1 - value_5;
            if (arg_1 < value_5)
                goto LABEL_11;
            if (HIGH32(value_2)) {
                value_3 = value_2 / value_6;
                if ((arg_1 - value_5) % value_6)
                    goto LABEL_11;
            } else {
                value_4 = (uint32)value_2 % value_6;
                value_3 = (uint32)value_2 / value_6;
                if ((uint32)value_4)
                    goto LABEL_11;
            }
            if (value_3 < value_7) {
                memcpy_import();
                if ((~LOW32(buffer_1[0]) & value_8) == 0) {
                    buffer_1[0] = 0;
                    (*((void (**)(uint64, uint128 *, uint64))&world_block_489290 + 1))(arg_1, buffer_1, arg_2);
                    *pointer_2 = buffer_1[0];
                    return buffer_1[0] != 0;
                }
            }
        LABEL_11:
            result = 0;
            if (*((uint64 *)&world_block_489290 + 1)) {
                if (value_1++ < 2)
                    continue;
            }
            return result;
        }
    }
    return 0;
}

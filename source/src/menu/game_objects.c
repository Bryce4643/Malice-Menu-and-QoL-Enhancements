// ============================================================================
//  Game Objects
//  Reaching game entities: handles, pools, positions, bones, models,
//  components and raycasts.
//
//  In this file:
//    Events And Scripts                           6
//    Forced Values                                9
//    Entity Handles                               33
//    Position And Motion                          29
//    Models And Assets                            17
//    Raycasts And Ground                          6
//    Bones And Skeletons                          7
//    Entity Queries                               23
//    Data And Components                          33
//    Native Thunks                                11
// ============================================================================

#include "functions.h"

// ============================================================================
//  Events And Scripts
// ============================================================================

// Builds and runs a game script event, temporarily patching a running thread.
int64 trigger_game_script_event(int arg_1, int arg_2, int arg_3) {
    uint32 value_1, value_3;
    int64 value_2, game_global_pointer, game_global_pointer_2, value_4, value_5;
    uint64 i;
    int is_valid, value_6, value_7;
    uint16 *pointer_1;
    char buffer_1[20];
    uint128 *pointer_2;

    if ((*(uint64 *)GAME_C71EE78))
        value_1 = (*(uint64 *)GAME_C71EE80);
    else
        value_1 = 0;
    pointer_1 = (uint16 *)((*(uint64 *)GAME_C71EE78) + 16LL);
    value_2 = 0;
    for (i = 0; i < value_1 && value_1 <= 0xFFF && !value_2; ++i) {
        if (*((uint32 *)pointer_1 - 4) == 135732626 && *pointer_1 == 1)
            value_2 = **((uint64 **)pointer_1 - 1);
        else
            value_2 = 0;
        pointer_1 += 12;
    }
    value_3 = 0;
    if (value_2 && *(uint64 *)value_2 == GAME_A72FA80) {
        pointer_2 = (uint128 *)(value_2 + 24);
        memcpy(buffer_1, (char *)(value_2 + 24), sizeof(buffer_1));
        AT(uint32, value_2, 24) = *((uint32 *)&data_26f930 + 7 * arg_1);
        AT(uint32, value_2, 28) = arg_2;
        AT(uint32, value_2, 32) = 0;
        AT(uint32, value_2, 36) = arg_3;
        AT(uint32, value_2, 40) = 0;
        game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
        game_global_pointer_2 = game_global_pointer;
        if (game_global_pointer)
            value_4 = game_1EDFF60(AT(uint32, game_global_pointer, 156));
        else
            value_4 = 0;
        value_3 = 0;
        if ((uint32)is_valid_pointer(value_4))
            value_5 = AT(uint64, value_4, 24);
        else
            value_5 = 0;
        is_valid = is_valid_pointer(value_5);
        script_event_result = 0;
        if (value_5 && is_valid) {
            value_6 = AT(uint32, value_5, 8);
            value_7 = game_1EDCDB0(*(uint64 *)value_5, value_6);
            memset(script_event_arguments, 0, 0x1E0u);
            if (value_7) {
                game_1EDC2B0(&script_event_result, game_global_pointer_2, 135732626, 107295453, 1, 0, script_event_arguments,
                             &game_objects_data_2e2960, &game_objects_data_2e2a00);
            } else {
                patched_script_thread = value_5;
                game_objects_int_2e2ab0 = value_6;
                game_objects_long_2e2910 = (int64)return_zero_stub_one;
                game_objects_long_2e2918 = (int64)restore_patched_thread_state;
                game_objects_long_2e2920 = (int64)return_zero_stub_one;
                AT(uint32, value_5, 8) = -1073741823;
                game_1EDC2B0(&script_event_result, game_global_pointer_2, 135732626, 107295453, 0, 0, script_event_arguments,
                             &game_objects_data_2e2960, &game_objects_data_2e2a00);
                AT(uint32, value_5, 8) = value_6;
                patched_script_thread = 0;
            }
            value_3 = 0;
            if (script_event_result)
                LOW8(value_3) = script_event_result != (*(uint64 *)GAME_DB96260);
        }
        memcpy(pointer_2, buffer_1, 0x14u);
    }
    return value_3;
}

// Tells whether a game pool still has more than 400 free entries.
int64 has_free_task_slots(void) {
    int64 game_global_pointer;

    game_global_pointer = read_game_global_pointer(GAME_DC27100);
    return game_global_pointer && (uint32)(AT(uint32, game_global_pointer, 16) + 400) < AT(uint32, game_global_pointer, 12);
}

// Runs a script event on a ped's behalf, temporarily patching thread state.
int64 run_event_as_ped_thread(int64 arg_1, int arg_2) {
    int64 value_1, value_3;
    uint32 value_2;
    int value_4, value_5;

    if (arg_1)
        value_1 = game_1EDFF60(AT(uint32, arg_1, 156));
    else
        value_1 = 0;
    value_2 = 0;
    if ((uint32)is_valid_pointer(value_1))
        value_3 = AT(uint64, value_1, 24);
    else
        value_3 = 0;
    if ((uint32)is_valid_pointer(value_3)) {
        value_4 = AT(uint32, value_3, 8);
        value_5 = game_1EDCDB0(*(uint64 *)value_3, value_4);
        memset(ped_event_arguments, 0, 0x1E0u);
        ped_event_result = 0;
        if (value_5) {
            game_1EDC2B0(&ped_event_result, arg_1, arg_2, 107295453, 1, 0, ped_event_arguments, &game_objects_data_2e3030,
                         &game_objects_data_2e30d0);
        } else {
            event_thread_state = value_3;
            game_objects_int_2e3180 = value_4;
            game_objects_long_2e2fe0 = (int64)return_zero_stub_two;
            game_objects_long_2e2fe8 = (int64)restore_event_thread_state;
            game_objects_long_2e2ff0 = (int64)return_zero_stub_two;
            AT(uint32, value_3, 8) = -1073741823;
            game_1EDC2B0(&ped_event_result, arg_1, arg_2, 107295453, 0, 0, ped_event_arguments, &game_objects_data_2e3030,
                         &game_objects_data_2e30d0);
            AT(uint32, value_3, 8) = value_4;
            event_thread_state = 0;
        }
        value_2 = 0;
        if (ped_event_result)
            LOW8(value_2) = ped_event_result != (*(uint64 *)GAME_DB96260);
    }
    return value_2;
}

// Restores the patched script thread state.
int64 restore_event_thread_state(void) {
    if (event_thread_state)
        AT(uint32, event_thread_state, 8) = game_objects_int_2e3180;
    return 0;
}

// Tells whether an entity is local enough to be changed.
int64 can_control_entity(int64 arg_1) {
    uint32 value_1, value_2;
    int64 value_3;

    value_1 = 0;
    if (AT(uint64, arg_1, 56)) {
        value_2 = AT(uint32, arg_1, 156);
        if (game_897140(value_2)) {
            value_3 = game_417710(value_2);
            return !value_3 || AT(uint8, value_3, 332) == 0;
        }
    }
    return value_1;
}

// Probably: builds a small event record and hands it to a game function.
int64 send_ped_script_event(int64 arg_1, int arg_2, int arg_3) {
    int64 scratch_record, value_2, result;
    int value_1;
    uint32 value_3;
    uint128 buffer_1[4];

    scratch_record = get_scratch_record(arg_1);
    value_1 = 1514917833;
    AT(uint32, scratch_record, 72) = 0;
    if (!arg_2)
        value_1 = 1690524213;
    AT(uint32, scratch_record, 64) = value_1;
    value_2 = 1119201898;
    if (!arg_2)
        value_2 = 3913647399LL;
    AT(float, scratch_record, 68) = (float)arg_3;
    buffer_1[0] = 0xA647FF0u;
    *(uint64 *)&buffer_1[1] = 3163816904LL;
    *((uint64 *)&buffer_1[1] + 1) = value_2;
    *(uint64 *)&buffer_1[2] = 0x100000001LL;
    *((uint64 *)&buffer_1[2] + 1) = scratch_record + 64;
    buffer_1[3] = 0u;
    memcpy((uint128 *)scratch_record, (char *)buffer_1, 0x40u);
    game_24D8E20(scratch_record + 76, arg_1, scratch_record, 2);
    value_3 = AT(uint32, scratch_record, 76);
    result = 0;
    if (value_3) {
        if (value_3 != (*(uint64 *)GAME_DB96260))
            return value_3;
    }
    return result;
}

// ============================================================================
//  Forced Values
// ============================================================================

// Wraps a game update so that forced values survive it.
int64 hook_forced_values_reset(int64 arg_1) {
    int64 value_1;
    int64 result, game_global_pointer, game_global_pointer_2, i, value_3;
    bool value_2, value_4;
    int byte, byte_2;

    if (!(uint32)reapply_forced_values(arg_1, 0xEA8u))
        return game_1B519B0(arg_1, 0);
    value_1 = AT(uint8, arg_1, 8945) != 0;
    result = (uint32)value_1 | (uint32)run_update_with_values_restored(GAME_CODE_1B519B0, arg_1, 0);
    if ((uint32)result) {
        game_global_pointer = read_game_global_pointer(GAME_EB6F510);
        game_global_pointer_2 = game_global_pointer;
        if (game_global_pointer)
            value_2 = AT(uint64, game_global_pointer, 8) == arg_1;
        else
            value_2 = 0;
        memcpy(forced_values_copy, (char *)arg_1, 0x22F8u);
        value_4 = value_2;
        if (value_2)
            atomic_exchange((volatile int64 *)(game_global_pointer_2 + 8), forced_values_copy);
        for (i = 0; i != 88; i += 8) {
            if (is_display_setting_stale(arg_1, (int64)&data_284180 + i)) {
                byte = read_byte_or_int_field(arg_1 + 7144, (uint16 *)((char *)&data_284180 + i));
                write_byte_or_int_field(arg_1 + 2056, (uint16 *)((char *)&data_284180 + i), byte);
            }
        }
        value_3 = 0;
        result = game_7375810(arg_1, 0);
        while (value_3 != 88) {
            byte_2 = read_byte_or_int_field(&game_objects_data_2f7668, (uint16 *)((char *)&data_284180 + value_3));
            result = write_byte_or_int_field(arg_1 + 2056, (uint16 *)((char *)&data_284180 + value_3), byte_2);
            value_3 += 8;
        }
        if (value_4) {
            result = game_global_pointer_2;
            atomic_exchange((volatile int64 *)(game_global_pointer_2 + 8), arg_1);
        }
    }
    return result;
}

// Writes forced values again where the game has put its own back.
int64 reapply_forced_values(int64 arg_1, uint32 arg_2) {
    int64 value_1, value_3, value_5;
    uint32 value_2, current_forced_values_source;
    int is_display_setting_stale_2;
    int byte;
    bool value_4;

    value_1 = arg_1;
    value_2 = 0;
    value_3 = 0;
    current_forced_values_source = forced_values_source;
    value_5 = arg_1 + arg_2;
    while (value_3 != 88) {
        is_display_setting_stale_2 = is_display_setting_stale(value_1, (int64)&data_284180[value_3]);
        if (is_display_setting_stale_2 &&
            ((uint32)is_display_option_on(data_284180[value_3 + 3]) || current_forced_values_source <= 0x12C)) {
            byte = read_byte_or_int_field(value_5, (uint16 *)&data_284180[value_3]);
            value_4 = byte == (uint32)read_byte_or_int_field(arg_1 + 7144, (uint16 *)&data_284180[value_3]);
            value_1 = arg_1;
            if (value_4)
                write_byte_or_int_field(value_5, (uint16 *)&data_284180[value_3], *(uint32 *)&data_284180[value_3 + 4]);
        }
        value_2 |= is_display_setting_stale_2;
        value_3 += 8;
    }
    return value_2;
}

// Runs a game function and then restores the forced values it overwrote.
int64 run_update_with_values_restored(void (*pointer_1)(int64, uint64), int64 arg_1, int arg_2) {
    int64 value_1, value_2, value_5;
    uint32 value_3;
    signed char value_4;
    int value_6;
    uint16 *pointer_2;
    uint16 *pointer_3;
    uint32 buffer_1[13];

    value_1 = arg_1 + 7144;
    pointer_2 = (uint16 *)&data_284180;
    value_2 = 0;
    value_6 = arg_2;
    while (value_2 != 11) {
        buffer_1[value_2++] = read_byte_or_int_field(value_1, pointer_2);
        pointer_2 += 4;
    }
    AT(uint8, arg_1, 8945) = 2;
    value_3 = 0;
    pointer_1(arg_1, 0);
    value_4 = atomic_compare_exchange((volatile signed char *)(arg_1 + 8945), value_6, 2);
    if (value_4 != 2 && value_4 == 0) {
        pointer_3 = (uint16 *)&data_284180;
        value_5 = 0;
        value_3 = 1;
        while (value_5 != 11) {
            if ((uint32)read_byte_or_int_field(value_1, pointer_3) == *((uint32 *)pointer_3 + 1))
                write_byte_or_int_field(value_1, pointer_3, buffer_1[value_5]);
            ++value_5;
            pointer_3 += 4;
        }
    }
    return value_3;
}

// Second hook that keeps forced values across another game function.
int64 hook_forced_values_update(int64 arg_1) {
    uint32 value_1;
    int64 result;

    value_1 = AT(uint8, arg_1, 8945);
    reapply_forced_values(arg_1, 0x1548u);
    result = run_update_with_values_restored(GAME_7377930, arg_1, value_1);
    if ((uint32)result)
        AT(uint8, arg_1, 8945) = 1;
    return result;
}

// Probably: atomically sets or clears a game byte when a checked state allows it.
int64 toggle_game_state_byte(volatile signed char *pointer_1, int arg_1, int *pointer_2) {
    int value_1, value_4, value_6;
    uint32 value_2;
    bool value_3;
    signed char value_5;

    value_1 = *pointer_2;
    value_2 = 0;
    if (*pointer_2 | arg_1) {
        if (arg_1) {
            value_3 = (*(uint64 *)GAME_E784C10) && (*(uint64 *)GAME_E784C18) && (*(uint64 *)GAME_E7849A0) && (*(uint64 *)GAME_E7849C0) &&
                      (*(uint64 *)GAME_E784CFC) == 66307 && (*(uint64 *)GAME_E784D3C) == 66306 && !(*(uint64 *)GAME_E784D00) &&
                      !(*(uint64 *)GAME_E784D40) && !(*(uint64 *)GAME_E784D04) && !(*(uint64 *)GAME_E784D44) &&
                      (*(uint64 *)GAME_E784D08) == 257 && (*(uint64 *)GAME_E784D48) == 257;
            value_4 = value_3;
        } else {
            value_3 = 0;
            value_4 = 0;
        }
        value_5 = 4 * (value_1 != 0);
        if (value_4 == value_1) {
            value_6 = 0;
            value_2 = *pointer_2;
            if (*pointer_1 == value_5)
                return value_2;
        } else {
            value_6 = value_3 & (4 * (value_1 != 0) == atomic_compare_exchange(pointer_1, 4 * value_3, value_5));
        }
        value_2 = value_6;
        *pointer_2 = value_6;
    }
    return value_2;
}

// Probably: writes a game byte when the menu has that permission.
void write_game_flag_byte(char arg_1) {
    if (byte_2ce8bd)
        (*(uint64 *)GAME_B3D1C80) = arg_1;
}

// Multiplies a game value by a percentage and restores it when off.
int64 scale_game_float(int32 *pointer_1, volatile int32 *pointer_2, int arg_1, int arg_2) {
    int32 value_1;
    float amount_1, amount_2;
    uint32 value_3;
    volatile int32 value_2;

    value_1 = pointer_1[1];
    if (arg_1) {
        value_2 = *pointer_2;
        if (value_1 == *pointer_2) {
            amount_1 = *(float *)pointer_2;
            if (value_1)
                amount_1 = *(float *)pointer_1;
        } else {
            pointer_1[1] = 0;
            amount_1 = *(float *)&value_2;
        }
        value_3 = 0;
        if ((uint32)(LOW32(amount_1) - 1065353217) >= 0xC0800000 && (LOW32(amount_1) == 1065353216 || arg_2 == 0)) {
            *(float *)pointer_1 = amount_1;
            amount_2 = (float)((float)arg_1 * 0.0099999998) + 1.0;
            if (value_2 == AS_INT32(amount_2 * amount_1) ||
                value_2 == atomic_compare_exchange(pointer_2, COERCE_SIGNED_INT32(amount_2 * amount_1), value_2)) {
                *((float *)pointer_1 + 1) = amount_2 * amount_1;
                return 1;
            }
        LABEL_14:
            pointer_1[1] = 0;
        }
    } else {
        value_3 = 0;
        if (value_1) {
            if (value_1 == *pointer_2)
                atomic_compare_exchange(pointer_2, *pointer_1, *pointer_2);
            goto LABEL_14;
        }
    }
    return value_3;
}

// Restores the saved state of the patched script thread.
int64 restore_patched_thread_state(void) {
    if (patched_script_thread)
        AT(uint32, patched_script_thread, 8) = game_objects_int_2e2ab0;
    return 0;
}

// Checks an object's vtables and self pointer.
uint64 *validate_menu_patched_object(uint64 *pointer_1) {
    uint64 *result;

    if (!(uint32)is_valid_pointer(pointer_1) || *pointer_1 != GAME_A6DF1D8 || pointer_1[1649] != GAME_A6F82D0)
        return 0;
    result = 0;
    if ((uint64 *)pointer_1[1651] == pointer_1 + 1639)
        return pointer_1;
    return result;
}

// ============================================================================
//  Entity Handles
// ============================================================================

// Returns the ped in a given slot of the game's ped pool.
uint64 get_ped_by_pool_index(uint32 vehicle_seat_occupant) {
    int64 game_global_pointer, value_1;

    game_global_pointer = read_game_global_pointer(GAME_E0ECE80);
    if (game_global_pointer && vehicle_seat_occupant < AT(uint32, game_global_pointer, 12) &&
        (value_1 = AT(uint64, game_global_pointer, 32)) != 0 && (~*(uint32 *)(value_1 + 4LL * vehicle_seat_occupant) & 0x1FFFF) == 0)
        return *(uint64 *)game_global_pointer + vehicle_seat_occupant * (uint64)AT(uint32, game_global_pointer, 8);
    else
        return 0;
}

// Returns the entity of a handle only if it differs from the one known.
int64 get_changed_entity_by_handle(int arg_1, int64 game_global_pointer) {
    uint64 ped;
    int is_valid;
    int64 result;

    ped = get_ped_by_pool_index(arg_1 & 0x1FFFF);
    is_valid = is_valid_pointer(ped);
    result = 0;
    if (ped != game_global_pointer && is_valid) {
        result = 0;
        if (AT(uint32, ped, 156) == arg_1)
            return ped;
    }
    return result;
}

// Turns a script handle into the entity pointer.
int64 get_entity_from_handle(uint64 *pointer_1) {
    if (*pointer_1 || pointer_1[1])
        return game_ACCC70(pointer_1);
    else
        return 0;
}

// Verifies a pointer belongs to a pool and returns its handle.
int64 get_pool_handle_of_pointer(int64 arg_1, uint64 arg_2, uint32 *pointer_1) {
    int64 game_global_pointer, result, value_2;
    uint64 value_1, value_5, value_6;
    uint32 value_3;
    bool value_4;

    game_global_pointer = read_game_global_pointer(arg_1);
    result = 0;
    if (game_global_pointer != 0 && arg_2 != 0) {
        value_1 = *(uint64 *)game_global_pointer;
        if (*(uint64 *)game_global_pointer) {
            value_2 = AT(uint64, game_global_pointer, 32);
            if (value_2) {
                value_3 = AT(uint32, game_global_pointer, 8);
                value_4 = arg_2 < value_1;
                value_5 = arg_2 - value_1;
                if (!value_4 && value_3 != 0) {
                    value_6 = value_5 / value_3;
                    result = 0;
                    if (!(value_5 % value_3) && value_6 < AT(uint32, game_global_pointer, 12) &&
                        (~*(uint32 *)(value_2 + 4 * value_6) & 0x1FFFF) == 0) {
                        result = 1;
                        if (pointer_1)
                            *pointer_1 = *(uint32 *)(value_2 + 4 * value_6);
                    }
                }
            }
        }
    }
    return result;
}

// Gets the script handle of an entity pointer.
int64 get_entity_script_handle(int64 arg_1, int64 text) {
    int64 result;

    *(uint128 *)text = 0u;
    if (arg_1) {
        if (AT(uint64, arg_1, 32)) {
            game_C962F0(arg_1, text, 0);
            if (*(uint128 *)text == 0) {
                result = has_free_script_handle_slots();
                if ((uint32)result)
                    game_C962F0(arg_1, text, 2);
            }
        }
    }
    return result;
}

// Checks that both game handle pools still have room.
int64 has_free_script_handle_slots(void) {
    int64 game_global_pointer, game_global_pointer_2;
    uint32 value_1;

    game_global_pointer = read_game_global_pointer(GAME_EB58108);
    game_global_pointer_2 = read_game_global_pointer(GAME_EA3A6C0);
    value_1 = 0;
    if (game_global_pointer != 0 && game_global_pointer_2 != 0 &&
        (uint32)(AT(uint32, game_global_pointer, 16) + 512) < AT(uint32, game_global_pointer, 12))
        return (uint32)(AT(uint32, game_global_pointer_2, 16) + 512) < AT(uint32, game_global_pointer_2, 12);
    return value_1;
}

// Returns the model hash of the entity behind a handle.
int64 get_model_hash_by_handle(uint64 *pointer_1) {
    int64 entity;

    entity = get_entity_from_handle(pointer_1);
    if (entity)
        return *(uint64 *)(AT(uint64, entity, 32) + 96LL);
    else
        return 0;
}

// Deletes an entity by native and removes it by hand if that fails.
int64 delete_entity_by_handle(int128 *pointer_1) {
    int128 wide_1, wide_2;
    int64 result, value_1;
    Vec256 vector_1;
    int128 *pointer_2;

    wide_1 = *pointer_1;
    pointer_2 = &wide_2;
    wide_2 = wide_1;
    memset(&vector_1, 0, sizeof(vector_1));
    result = get_entity_from_handle(&wide_2);
    if (result) {
        value_1 = result;
        call_native_guarded(NATIVE_DELETE_PED, &pointer_2, 1u, &vector_1);
        result = get_entity_from_handle(pointer_1);
        if (result == value_1 && AT(uint8, value_1, 48) == 3) {
            result = read_game_global_pointer(GAME_E0DBCB0);
            if (value_1 != result) {
                if (!game_4226D0(AT(uint32, value_1, 156)))
                    write_log_line("model: ped %x has no comp 0x12, left in the world", *(uint64 *)pointer_1);
                result = remove_entity_from_world(value_1);
            }
        }
    }
    *pointer_1 = 0u;
    return result;
}

// Gets an entity's script handle, creating one only within a budget.
int64 get_entity_handle_limited(int64 arg_1, int64 arg_2, int *pointer_1) {
    int64 value_1;

    LOW32(value_1) = 0;
    *(uint128 *)arg_2 = 0u;
    if (arg_1) {
        if (AT(uint64, arg_1, 32)) {
            game_C962F0(arg_1, arg_2, 0);
            LOW32(value_1) = 1;
            if (*(uint128 *)arg_2 == 0) {
                LOW32(value_1) = 0;
                if (*pointer_1 > 0 && (uint32)has_free_script_handle_slots() &&
                    (AT(uint8, arg_1, 48) != 3 || game_4226D0(AT(uint32, arg_1, 156)))) {
                    --*pointer_1;
                    LOW32(value_1) = 1;
                    game_C962F0(arg_1, arg_2, 1);
                    if (!*(uint64 *)arg_2)
                        return AT(uint64, arg_2, 8) != 0;
                }
            }
        }
    }
    return (uint32)value_1;
}

// Looks up an entity in the game's pools from its packed index.
int64 get_entity_by_script_index(uint32 arg_1) {
    int64 value_1, value_2, value_3, value_6, result;
    int value_4;
    uint32 value_5, value_7;

    value_1 = *(uint64 *)(8LL * ((arg_1 >> 17) & 0x1F) + GAME_EB99500);
    if (!(uint32)is_valid_pointer(value_1))
        return 0;
    value_2 = *(uint64 *)value_1;
    if (!(uint32)is_valid_pointer(*(uint64 *)value_1))
        return 0;
    value_3 = AT(uint64, value_1, 32);
    value_4 = AT(uint32, value_1, 40);
    if (!(uint32)is_valid_pointer(value_3))
        return 0;
    value_5 = arg_1 & 0x1FFFF;
    if ((arg_1 & 0x1FFFF) >= AT(uint32, value_1, 12))
        return 0;
    value_6 = value_5;
    value_7 = *(uint32 *)(value_3 + 4LL * value_5);
    result = 0;
    if (((value_7 >> 17) & 0x3FF) == arg_1 >> 22 && (value_4 & value_7) == value_4)
        return value_6 * AT(uint32, value_1, 8) + value_2;
    return result;
}

// Tells whether two 16-byte handles are set and equal.
int64 is_same_handle(int64 spawned_entity_slot, uint64 *tracked_entity_slot) {
    int64 result;

    result = 0;
    if (*(uint128 *)spawned_entity_slot != 0 && *(uint64 *)spawned_entity_slot == *tracked_entity_slot)
        return AT(uint64, spawned_entity_slot, 8) == tracked_entity_slot[1];
    return result;
}

// Tells whether a game pool has fewer free slots than wanted.
int64 is_game_pool_nearly_full(int64 arg_1, int arg_2, uint32 arg_3) {
    int64 game_global_pointer;
    int64 result;
    uint32 value_1, value_4, value_5;
    bool value_2, value_3;

    game_global_pointer = read_game_global_pointer(arg_1);
    result = 1;
    if (game_global_pointer) {
        value_1 = AT(uint32, game_global_pointer, 12);
        value_2 = value_1 >= 0x1001;
        value_3 = value_1 < AT(uint32, game_global_pointer, 16);
        value_4 = value_1 - AT(uint32, game_global_pointer, 16);
        if (!value_2 && !value_3) {
            value_5 = arg_3 >> 1;
            if (!arg_2)
                value_5 = 0;
            return value_4 < arg_3 + value_5;
        }
    }
    return result;
}

// Compares two 16-byte handles.
int64 are_handles_equal(uint64 *pointer_1, uint64 *pointer_2) {
    int64 result;

    result = 0;
    if (*pointer_1 == *pointer_2)
        return pointer_1[1] == pointer_2[1];
    return result;
}

// Returns a live entry of a game pool by index.
int64 get_vehicle_pool_entry(uint32 arg_1) {
    int64 game_global_pointer, value_1, result, value_3;
    uint64 value_2;

    game_global_pointer = read_game_global_pointer(GAME_EB69488);
    if (!game_global_pointer)
        return 0;
    if (arg_1 >= AT(uint32, game_global_pointer, 12))
        return 0;
    value_1 = *(uint64 *)game_global_pointer;
    value_2 = arg_1 * (uint64)AT(uint32, game_global_pointer, 8);
    if (*(uint8 *)(value_1 + value_2 + 330))
        return 0;
    value_3 = value_2 + value_1;
    result = 0;
    if (AT(uint32, value_3, 256))
        return value_3;
    return result;
}

// Returns a pool entity by index and tells when the pool ends.
int64 get_vehicle_pool_entity(uint32 vehicle_seat_occupant, uint32 *pointer_1) {
    int64 game_global_pointer;
    bool value_1;

    game_global_pointer = read_game_global_pointer(GAME_E0ECE80);
    if (game_global_pointer) {
        value_1 = vehicle_seat_occupant < AT(uint32, game_global_pointer, 12);
        *pointer_1 = vehicle_seat_occupant >= AT(uint32, game_global_pointer, 12);
        if (value_1)
            return get_ped_by_pool_index(vehicle_seat_occupant);
    } else {
        *pointer_1 = 1;
    }
    return 0;
}

// Returns the free entries of a game pool.
int64 get_free_pool_slots(int64 arg_1) {
    int64 game_global_pointer, game_global_pointer_2, result;
    uint32 value_1, value_2, value_3;
    bool value_4;

    game_global_pointer = read_game_global_pointer(arg_1);
    if (game_global_pointer) {
        game_global_pointer_2 = game_global_pointer;
        value_1 = AT(uint32, game_global_pointer, 12);
        value_2 = AT(uint32, game_global_pointer_2, 16);
    } else {
        value_1 = 0;
        value_2 = 0;
    }
    value_3 = value_1 - 100000;
    value_4 = value_1 < value_2;
    result = value_1 - value_2;
    if (value_4)
        result = 1000;
    if (value_3 < 0xFFFE7961)
        return 1000;
    return result;
}

// Probably: calls a game helper with the entity and its field at offset 156.
int64 call_with_entity_handle_field(int64 entity) {
    return find_entity_physics_record(entity, AT(uint32, entity, 156));
}

// Turns a component's stored pool handle back into an object pointer.
int64 resolve_entity_pool_handle(int64 arg_1, int arg_2) {
    int64 entity_component_checked, value_1, game_global_pointer, value_3;
    int value_2, value_4;

    entity_component_checked = get_entity_component_checked(GAME_796CC0, arg_1);
    if (entity_component_checked)
        value_1 = *(uint64 *)(entity_component_checked + 40LL * arg_2 + 144);
    else
        value_1 = 0;
    game_global_pointer = read_game_global_pointer(GAME_E0EBCB0);
    if ((uint32)is_valid_pointer(value_1) && (value_2 = AT(uint32, value_1, 24), value_3 = value_2 & 0x1FFFFLL, value_3 != 0x1FFFF) &&
        (uint32)is_valid_pointer(game_global_pointer) && (uint32)value_3 < AT(uint32, game_global_pointer, 12) &&
        (value_4 = *(uint32 *)(AT(uint64, game_global_pointer, 32) + 4 * value_3), (AT(uint32, game_global_pointer, 40) & ~value_4) == 0) &&
        (value_4 & 0x7FE0000) == (value_2 & 0xFFFE0000)) {
        return *(uint64 *)game_global_pointer + value_3 * AT(uint32, game_global_pointer, 8);
    } else {
        return 0;
    }
}

// Returns the index of the highest used entry in a game pool.
int64 get_pool_used_size(void) {
    int64 game_global_pointer, value_1, value_3;
    uint32 value_2;
    int value_4;

    game_global_pointer = read_game_global_pointer(GAME_DC27178);
    if (game_global_pointer && (value_1 = AT(uint64, game_global_pointer, 32)) != 0) {
        value_2 = AT(uint32, game_global_pointer, 12);
        value_3 = 1024;
        if (value_2 < 0x400)
            value_3 = value_2;
    } else {
        value_1 = 0;
        value_3 = 0;
    }
    while (value_3) {
        value_4 = *(uint32 *)(value_1 + 4 * value_3-- - 4);
        if ((~value_4 & 0x1FFFF) == 0)
            return (uint32)(value_3 + 1);
    }
    return 0;
}

// Returns a live pool entry and its handle for an index.
int64 get_pool_object_by_index(int arg_1, int *pointer_1) {
    int64 game_global_pointer, game_global_pointer_2, value_1, value_3;
    int value_2;

    game_global_pointer = read_game_global_pointer(GAME_E095D90);
    game_global_pointer_2 = read_game_global_pointer(GAME_E095D98);
    value_1 = (*(uint64 *)GAME_E095DA8);
    *pointer_1 = 0;
    if (game_global_pointer == 0 || game_global_pointer_2 == 0 || value_1 == 0)
        return 0;
    value_2 = *(uint32 *)(game_global_pointer_2 + 4LL * (arg_1 >> 5));
    if (!_bittest(&value_2, arg_1))
        return 0;
    value_3 = 592 * arg_1 + game_global_pointer;
    if ((AT(uint8, value_3, 292) & 1) == 0)
        return 0;
    *pointer_1 = arg_1 | (*(uint16 *)(value_1 + 2LL * arg_1) << 16) | 0x8000;
    return value_3;
}

// Returns the entity of a small index when its own index matches.
int64 get_entity_from_handle_index(uint16 arg_1) {
    int64 vehicle, vehicle_2, result;

    if ((uint16)(arg_1 - 1) > 0x3FEu)
        return 0;
    vehicle = get_vehicle_by_pool_index(arg_1);
    if (!vehicle)
        return 0;
    vehicle_2 = vehicle;
    result = 0;
    if (arg_1 == AT(uint16, vehicle_2, 156))
        return vehicle_2;
    return result;
}

// Thunk to the helper that makes a script handle for an entity.
int64 get_entity_script_handle_13cb88(int64 arg_1, int64 text) {
    return get_entity_script_handle(arg_1, text);
}

// Reads the per-entity byte of a pool by entity index.
int64 get_entity_pool_byte(int64 arg_1) {
    int64 game_global_pointer;

    game_global_pointer = read_game_global_pointer(GAME_B4F6398);
    if (game_global_pointer)
        return *(uint8 *)(game_global_pointer + (AT(uint32, arg_1, 156) & 0x1FFFF));
    else
        return 0;
}

// Returns a live pool entry of the wanted type.
uint64 get_typed_pool_entry(int64 entity_pool, uint32 arg_1, int arg_2) {
    int64 value_1;
    uint64 value_2, result;

    value_1 = AT(uint64, entity_pool, 32);
    if (!value_1)
        return 0;
    if (arg_1 >= AT(uint32, entity_pool, 12))
        return 0;
    if ((~*(uint32 *)(value_1 + 4LL * arg_1) & 0x1FFFF) != 0)
        return 0;
    value_2 = arg_1 * (uint64)AT(uint32, entity_pool, 8);
    if (arg_2 != *(uint8 *)(*(uint64 *)entity_pool + value_2 + 48))
        return 0;
    result = value_2 + *(uint64 *)entity_pool;
    if (!AT(uint64, result, 32))
        return 0;
    return result;
}

// Deletes the entity of a handle and clears the handle.
int64 delete_entity_by_handle_15446a(uint128 *pointer_1, int64 model_hash) {
    int64 entity;
    int128 wide_1;
    uint64 buffer_1[2];

    entity = get_entity_from_handle(pointer_1);
    wide_1 = 0u;
    get_ped_vehicle((int128 *)model_hash, buffer_1);
    if (!entity || AT(uint8, entity, 48) != 2)
        goto LABEL_6;
    if (entity != get_entity_from_handle(buffer_1)) {
        if (AT(uint8, entity, 48) == 2)
            remove_entity_from_world(entity);
    LABEL_6:
        *pointer_1 = 0u;
        return 1;
    }
    return 0;
}

// Validates a pool handle and returns its object if the type matches.
uint64 *resolve_script_handle_object(uint32 arg_1) {
    int64 game_global_pointer, value_2, value_3;
    uint32 value_1;
    int value_4;
    uint64 *result;
    uint64 *pointer_1;

    game_global_pointer = read_game_global_pointer(GAME_EB58108);
    if (game_global_pointer == 0 || arg_1 + 1 < 2)
        return 0;
    value_1 = arg_1 >> 8;
    if (arg_1 >> 8 >= AT(uint32, game_global_pointer, 12))
        return 0;
    value_2 = AT(uint64, game_global_pointer, 32);
    value_3 = *(uint64 *)game_global_pointer;
    if (!(uint32)is_valid_pointer(value_2))
        return 0;
    if (!(uint32)is_valid_pointer(value_3))
        return 0;
    value_4 = *(uint32 *)(value_2 + 4LL * value_1);
    if ((AT(uint32, game_global_pointer, 40) & ~value_4) != 0)
        return 0;
    if ((((arg_1 << 24) ^ value_4) & 0x7F000000) != 0)
        return 0;
    pointer_1 = *(uint64 **)(value_3 + value_1 * (uint64)AT(uint32, game_global_pointer, 8) + 24);
    if (!(uint32)is_valid_pointer(pointer_1))
        return 0;
    result = 0;
    if (*pointer_1 == GAME_A76CF10)
        return pointer_1;
    return result;
}

// Converts a pool entity pointer into its script handle.
int64 get_handle_from_entity(int64 arg_1) {
    int64 game_global_pointer, value_1;
    uint64 value_2;

    game_global_pointer = read_game_global_pointer(GAME_E0ECE80);
    value_1 = AT(uint64, game_global_pointer, 32);
    value_2 = ((arg_1 - *(uint64 *)game_global_pointer) / (uint64)AT(uint32, game_global_pointer, 8)) & 0x1FFFF;
    return *(uint32 *)(value_1 + 4 * value_2) & 0xFFFE0000 | (uint32)value_2;
}

// Validates a handle and returns its object from a pool.
int64 get_pool_object_by_handle(int arg_1) {
    int64 game_global_pointer, value_2, value_4;
    uint32 value_1;
    int value_3;

    game_global_pointer = read_game_global_pointer(GAME_C754BA8);
    if (game_global_pointer == 0 || arg_1 < 0)
        return 0;
    value_1 = (uint32)arg_1 >> 8;
    if ((uint32)arg_1 >> 8 >= AT(uint32, game_global_pointer, 12))
        return 0;
    value_2 = AT(uint64, game_global_pointer, 32);
    if (!(uint32)is_valid_pointer(value_2))
        return 0;
    value_3 = *(uint32 *)(value_2 + 4LL * value_1);
    if ((AT(uint32, game_global_pointer, 40) & ~value_3) != 0)
        return 0;
    if ((((arg_1 << 24) ^ value_3) & 0x7F000000) != 0)
        return 0;
    value_4 = *(uint64 *)game_global_pointer;
    if (!(uint32)is_valid_pointer(*(uint64 *)game_global_pointer))
        return 0;
    else
        return AT(uint32, game_global_pointer, 8) * value_1 + value_4;
}

// Searches a pool's chunks for an entry with a hash.
int64 find_pool_object_by_hash(int arg_1) {
    uint32 value_1;
    int64 game_global_pointer, value_2, game_global_pointer_3, result, value_3, value_4, value_5, value_6;
    int is_valid;
    char *game_global_pointer_2;
    char *i;

    value_1 = (*(uint64 *)GAME_DC27360);
    game_global_pointer = read_game_global_pointer(GAME_DC27368);
    if (!game_global_pointer)
        return 0;
    game_global_pointer_2 = (char *)game_global_pointer;
    value_2 = 64;
    game_global_pointer_3 = game_global_pointer;
    if (value_1 < 0x40)
        value_2 = value_1;
    result = 0;
    value_3 = 0;
    value_4 = game_global_pointer_3 + 24;
LABEL_5:
    if (value_3 != value_2) {
        value_5 = 0;
        for (i = game_global_pointer_2;; ++i) {
            if (value_5 == 256) {
                ++value_3;
                game_global_pointer_2 += 272;
                value_4 += 272;
                goto LABEL_5;
            }
            if (*i >= 0 && *(uint32 *)(value_4 + value_5 - 8) == arg_1)
                break;
            value_5 += 16;
        }
        value_6 = AT(uint64, value_4, value_5);
        is_valid = is_valid_pointer(value_6);
        result = 0;
        if (is_valid)
            return value_6;
    }
    return result;
}

// Returns a checked entity pool for a type number and its size.
uint64 *get_entity_pool_by_type(int arg_1, uint32 *pointer_1) {
    int64 value_1, value_3;
    bool value_2;
    int value_4;
    uint32 value_5;
    int64 *game_global_pointer;
    int64 *game_global_pointer_2;

    value_1 = GAME_EB99520;
    if (arg_1 == 3)
        value_1 = GAME_E0ECE80;
    value_2 = arg_1 == 2;
    value_3 = GAME_DC27180;
    if (!value_2)
        value_3 = value_1;
    game_global_pointer = (int64 *)read_game_global_pointer(value_3);
    *pointer_1 = 0;
    if (!game_global_pointer)
        return 0;
    game_global_pointer_2 = game_global_pointer;
    if (!(uint32)is_valid_pointer(*game_global_pointer))
        return 0;
    if (!(uint32)is_valid_pointer(game_global_pointer_2[4]))
        return 0;
    value_4 = *((uint32 *)game_global_pointer_2 + 2);
    if (!value_4)
        return 0;
    value_5 = *((uint32 *)game_global_pointer_2 + 3);
    if (arg_1 != 4) {
        if (value_5 > 0x1000)
            return 0;
    LABEL_14:
        *pointer_1 = value_5;
        return game_global_pointer_2;
    }
    if (value_4 == 272 && value_5 < 0x8000)
        goto LABEL_14;
    return 0;
}

// Returns the entity for a handle when its model matches.
int64 resolve_ped_handle(int arg_1, int64 arg_2) {
    uint64 ped;
    int is_ped_safe_to_use_2;
    int64 result;

    if ((arg_1 & 0x3E0000) == 0x60000)
        ped = get_ped_by_pool_index(arg_1 & 0x1FFFF);
    else
        ped = 0;
    if (!(uint32)is_valid_pointer(ped) || AT(uint32, ped, 156) != arg_1 || get_entity_model_hash(ped) != arg_2)
        return 0;
    is_ped_safe_to_use_2 = is_ped_safe_to_use(ped);
    result = 0;
    if (is_ped_safe_to_use_2)
        return ped;
    return result;
}

// Iterates a game pool and returns the next valid entry.
int64 get_next_pool_vehicle(int64 arg_1, uint32 *tracked_entity_slot) {
    int64 value_1, value_4, value_5, value_6, value_8, value_9, value_11, value_12;
    uint32 value_2, value_3, value_7, value_13;
    uint64 value_10;

    value_1 = AT(uint64, arg_1, 640);
    value_2 = AT(uint32, arg_1, 772);
    value_11 = AT(uint64, arg_1, 776);
    if ((uint32)is_valid_pointer(value_11) != 0 && value_2 < 0x400) {
        value_3 = *tracked_entity_slot;
        value_12 = value_1;
        value_13 = value_2;
        value_10 = value_1 & 0xFFFFFFFFFFFFFFF8LL;
        while (1) {
            value_4 = HIGH16(value_3);
            if ((uint32)value_4 >= value_2)
                break;
            if ((uint32)is_valid_pointer(value_10) && AT(uint8, value_12, value_4))
                value_5 = *(uint64 *)(value_11 + 8 * value_4);
            else
                value_5 = 0;
            if ((uint32)is_valid_pointer(value_5))
                value_6 = AT(uint64, value_5, 48);
            else
                value_6 = 0;
            if ((uint32)is_valid_pointer(value_6)) {
                while (1) {
                    value_7 = (uint16)value_3 + AT(uint8, value_5, 112);
                    if (value_7 >= AT(uint32, value_5, 44) || (uint16)value_3 > 0x3FFu)
                        break;
                    ++value_3;
                    value_8 = *(uint64 *)(value_6 + 8LL * value_7);
                    *tracked_entity_slot = value_3;
                    if ((uint32)is_valid_pointer(value_8))
                        value_9 = AT(uint64, value_8, 16);
                    else
                        value_9 = 0;
                    if ((uint32)is_valid_pointer(value_9))
                        return value_9;
                }
            }
            value_2 = value_13;
            value_3 = (value_3 | 0xFFFF) + 1;
            *tracked_entity_slot = value_3;
        }
    }
    return 0;
}

// Probably: updates a cache of pool objects, one slice per call.
int64 refresh_object_pool_cache(int arg_1) {
    int64 game_global_pointer, value_2, value_3, value_4, value_5, value_6, held_special_weapon, held_special_weapon_2, vehicle, vehicle_2,
        value_10, j, value_12, value_13;
    int64 value_14, k, value_15, value_16, value_17, value_21, held_special_weapon_3, value_26;
    uint32 value_1, i, value_27, value_28;
    int value_7, value_11, value_20, value_22, value_24, value_25;
    char value_8, value_9;
    bool value_18;
    uint64 value_19, value_23;
    float amount_1;
    Vec128 vector_1;
    uint64 *picture_shared_block;
    uint64 *picture_shared_block_2;
    uint32 *pointer_1;
    uint64 *picture_shared_block_3;
    uint64 *picture_shared_block_4;
    uint64 *picture_shared_block_5;
    uint64 *picture_shared_block_6;
    uint64 *picture_shared_block_7;

    game_global_pointer = read_game_global_pointer(GAME_EB69488);
    value_27 = 0;
    if (game_global_pointer)
        value_27 = AT(uint32, game_global_pointer, 12);
    if (arg_1 < 0) {
        value_28 = 0;
    } else {
        value_1 = (arg_1 * value_27) >> 5;
        value_27 = (value_27 * (arg_1 + 1)) >> 5;
        value_28 = value_1;
    }
    value_2 = 2;
    value_3 = 0;
    vector_1.m128_i32[0] = 0;
    while (1) {
        if (arg_1 > 0) {
            value_6 = 0;
            goto LABEL_18;
        }
        if (value_3 >= *((int *)get_picture_shared_block() + 2))
            break;
        picture_shared_block = get_picture_shared_block();
        value_4 = LOW32(picture_shared_block[value_2]);
        picture_shared_block_2 = picture_shared_block;
        pointer_1 = &picture_shared_block[value_2];
        if ((int)value_4 >= 0 && !get_held_special_weapon(value_4)) {
            *pointer_1 = -1;
            vector_1.m128_i32[0] = 1;
        }
        if ((uint32)is_recorded_vehicle_valid(pointer_1)) {
            value_5 = picture_shared_block_2[value_2 + 4];
            get_entity_coords_2d(value_5, (float *)&value_23);
            *(uint64 *)((char *)&picture_shared_block_2[value_2 + 1] + 4) = value_23;
            HIGH32(picture_shared_block_2[value_2 + 2]) = AT(uint32, value_5, 120);
        } else {
            picture_shared_block_2[value_2 + 4] = 0;
        }
        ++value_3;
        value_2 += 5;
    }
    value_6 = vector_1.m128_u32[0];
LABEL_18:
    for (i = value_28; i < value_27; ++i) {
        held_special_weapon = get_held_special_weapon(i);
        if (!held_special_weapon)
            continue;
        held_special_weapon_2 = held_special_weapon;
        value_23 = AT(uint64, held_special_weapon, 208);
        vector_1 = (Vec128)value_23;
        value_25 = AT(uint32, held_special_weapon, 216);
        value_24 = value_25;
        vehicle = find_vehicle_at_position((float *)&value_23);
        held_special_weapon_3 = held_special_weapon_2;
        if (vehicle) {
            value_7 = AT(uint32, held_special_weapon_2, 256);
            vehicle_2 = vehicle;
            value_8 = AT(uint8, vehicle, 250);
            value_9 = value_7 == 1381811047;
            if (value_8 != 9)
                value_9 = (value_7 == 1381811047) ^ (value_8 != 10);
            if (!value_9)
                vehicle_2 = 0;
        } else {
            vehicle_2 = 0;
        }
        value_10 = 2;
        for (j = 0; j < *((int *)get_picture_shared_block() + 2) && LOW32(get_picture_shared_block()[value_10]) != i; ++j)
            value_10 += 5;
        value_26 = value_6;
        value_28 = i;
        value_11 = 0;
        value_12 = 0;
        value_13 = 0;
        while (vehicle_2) {
            if (value_13 >= *((int *)get_picture_shared_block() + 2)) {
                if (value_11 && *((uint32 *)get_picture_shared_block() + 2) == (uint32)j) {
                    i = value_28;
                    value_6 = value_26;
                    goto LABEL_60;
                }
                break;
            }
            if (j != value_13 && get_picture_shared_block()[value_12 + 6] == vehicle_2)
                value_11 |= LOW_INT32(get_picture_shared_block()[value_12 + 2]) >= 0;
            ++value_13;
            value_12 += 5;
        }
        LOW32(amount_1) = v_movshdup(vector_1).m128_u32[0];
        value_14 = 6;
        for (k = 0; (uint32)j == *((uint32 *)get_picture_shared_block() + 2) && k < *((int *)get_picture_shared_block() + 2); ++k) {
            picture_shared_block_3 = get_picture_shared_block();
            if (LOW_INT32(picture_shared_block_3[value_14 - 4]) < 0 &&
                (vehicle_2 && vehicle_2 == picture_shared_block_3[value_14] ||
                 (float)((float)((float)(*((float *)&picture_shared_block_3[value_14 - 2] - 1) - vector_1.m128_f32[0]) *
                                 (float)(*((float *)&picture_shared_block_3[value_14 - 2] - 1) - vector_1.m128_f32[0])) +
                         (float)((float)(*(float *)&picture_shared_block_3[value_14 - 2] - amount_1) *
                                 (float)(*(float *)&picture_shared_block_3[value_14 - 2] - amount_1))) < 4.0)) {
                LOW32(j) = k;
            }
            value_14 += 5;
        }
        if ((uint32)j == *((uint32 *)get_picture_shared_block() + 2)) {
            picture_shared_block_4 = get_picture_shared_block();
            i = value_28;
            value_6 = value_26;
            if (*((uint32 *)picture_shared_block_4 + 2) == 16)
                continue;
            picture_shared_block_5 = get_picture_shared_block();
            value_15 = (int)j;
            value_16 = 5LL * (int)j;
            LOW32(picture_shared_block_5[value_16 + 2]) = -1;
            HIGH32(picture_shared_block_5[value_16 + 6]) = 0;
            *(uint128 *)((char *)&picture_shared_block_5[value_16 + 2] + 4) = 0u;
            *(uint128 *)((char *)&picture_shared_block_5[value_16 + 4] + 4) = 0u;
            picture_shared_block_6 = get_picture_shared_block();
            ++*((uint32 *)picture_shared_block_6 + 2);
        } else {
            i = value_28;
            value_6 = value_26;
            value_15 = (int)j;
        }
        picture_shared_block_7 = get_picture_shared_block();
        value_17 = 5 * value_15;
        value_18 = LOW32(picture_shared_block_7[5 * value_15 + 2]) == i;
        LOW32(picture_shared_block_7[5 * value_15 + 2]) = i;
        value_19 = vector_1.m128_u64[0];
        value_20 = value_25;
        if (!value_18)
            value_6 = 1;
        HIGH32(picture_shared_block_7[value_17 + 2]) = AT(uint32, held_special_weapon_3, 256);
        LOW8(picture_shared_block_7[value_17 + 3]) = AT(uint8, held_special_weapon_3, 240);
        BYTE1(picture_shared_block_7[value_17 + 3]) = AT(uint8, held_special_weapon_3, 241);
        BYTE2(picture_shared_block_7[value_17 + 3]) = AT(uint8, held_special_weapon_3, 242);
        *(uint64 *)((char *)&picture_shared_block_7[value_17 + 3] + 4) = value_19;
        HIGH32(picture_shared_block_7[value_17 + 4]) = value_20;
        if (vehicle_2) {
            value_21 = (int64)&picture_shared_block_7[value_17 + 2];
            value_22 = *(uint32 *)(AT(uint64, vehicle_2, 32) + 104LL);
            value_18 = value_22 == AT(uint32, value_21, 24);
            AT(uint64, value_21, 32) = vehicle_2;
            AT(uint32, value_21, 24) = value_22;
            if (!value_18)
                value_6 = 1;
        }
    LABEL_60:;
    }
    return (uint32)value_6;
}

// ============================================================================
//  Position And Motion
// ============================================================================

// Builds an entity's rotation from its matrix axes.
int64 get_entity_rotation_quaternion(double *pointer_1) {
    double normalize_vector4_2, normalize_vector4_3;

    normalize_vector4_3 = AS(double, normalize_vector4(AS(vec_f4, *pointer_1)));
    normalize_vector4_2 = AS(double, normalize_vector4(AS(vec_f4, pointer_1[4])));
    return make_quaternion_from_axes(normalize_vector4_3, normalize_vector4_2);
}

// Returns an entity's position vector.
double get_entity_position(int64 arg_1) {
    Vec128 vector_1;
    double result;

    vector_1.m128_i32[0] = 1107296256;
    vector_1.m128_i32[1] = 1107296256;
    vector_1.m128_i32[2] = 1107296256;
    vector_1.m128_i32[3] = 1107296256;
    *(uint64 *)&result =
        v_fmadd213ps(vector_1, v_cvtdq2ps((Vec128)v_pmovsxwd((Vec128)AT(uint32, arg_1, 60))), (Vec128)AT(uint64, arg_1, 48)).m128_u64[0];
    return result;
}

// Returns an entity's full position with height.
int64 get_entity_coords_3d(int64 arg_1, int64 text) {
    int64 result;

    result = get_entity_coords_2d(arg_1, (float *)text);
    AT(uint32, text, 8) = AT(uint32, arg_1, 120);
    return result;
}

// Tells whether an entity is within a squared distance of a point.
int64 is_entity_within_range(int64 arg_1, float *pointer_1, float amount_1) {
    float amount_2, amount_3, amount_4, amount_5;

    amount_5 = amount_1;
    get_entity_coords_3d(arg_1, &amount_2);
    return amount_5 >= (float)((float)((float)(amount_4 - pointer_1[2]) * (float)(amount_4 - pointer_1[2])) +
                               (float)((float)((float)(amount_2 - *pointer_1) * (float)(amount_2 - *pointer_1)) +
                                       (float)((float)(amount_3 - pointer_1[1]) * (float)(amount_3 - pointer_1[1]))));
}

// Computes an entity's world X and Y from sector and offset.
int64 get_entity_coords_2d(int64 arg_1, float *pointer_1) {
    int64 result;

    *pointer_1 = (float)(32.0 * (float)AT(int16, arg_1, 124)) + AT(float, arg_1, 112);
    result = (uint32)AT(int16, arg_1, 126);
    pointer_1[1] = (float)(32.0 * (float)(int)result) + AT(float, arg_1, 116);
    return result;
}

// Returns the speed of an entity.
int64 get_entity_speed(int128 *pointer_1) {
    int64 result;
    Vec256 vector_1;
    int128 wide_1;

    wide_1 = *pointer_1;
    memset(&vector_1, 0, sizeof(vector_1));
    result = get_entity_from_handle(pointer_1);
    if (result)
        return call_native_guarded(NATIVE_GET_ENTITY_SPEED, &wide_1, 2u, &vector_1);
    return result;
}

// Keeps an entity resized by hooking its update function.
int64 hook_entity_scale(int64 *entity, uint64 *tracked_entity_slot, float amount_1) {
    uint64 value_1, i;
    int value_2, value_3;
    int64 result, value_4, value_5;
    int64 *current_entity_scale_hook_data;
    int64 **pointer_1;
    uint64 *pointer_2;
    float *pointer_3;

    current_entity_scale_hook_data = (int64 *)entity_scale_hook_data;
    pointer_1 = (int64 **)(entity_scale_hook_data + 40);
    value_1 = 0;
    value_2 = -1;
    while (value_1 <= 0x1F && value_2 < 0) {
        value_2 = -1;
        if (*pointer_1 == entity)
            value_2 = value_1;
        ++value_1;
        pointer_1 += 4;
    }
    pointer_2 = (uint64 *)(entity_scale_hook_data + 40);
    for (i = 0; i <= 0x1F && value_2 < 0; ++i) {
        value_3 = -(*pointer_2 != 0);
        pointer_2 += 4;
        value_2 = i | value_3;
    }
    if (value_2 < 0) {
        value_2 = (AT(uint32, entity_scale_hook_data, 16))++ & 0x1F;
        remove_entity_scale_slot(value_2, 1u);
        current_entity_scale_hook_data = (int64 *)entity_scale_hook_data;
    }
    result = (uint32)value_2;
    value_4 = 4LL * (uint32)value_2;
    if ((int64 *)current_entity_scale_hook_data[value_4 + 5] == entity)
        goto LABEL_18;
    value_5 = *entity;
    if (*entity == *current_entity_scale_hook_data) {
    LABEL_15:
        current_entity_scale_hook_data[value_4 + 3] = *tracked_entity_slot;
        pointer_3 = (float *)&current_entity_scale_hook_data[value_4];
        *((uint64 *)pointer_3 + 4) = tracked_entity_slot[1];
        pointer_3[12] = amount_1;
        *((uint64 *)pointer_3 + 5) = entity;
        *entity = (int64)&entity_scale_vtable;
        (*(uint64 *)0x9200000E08) = &entity_scale_vtable;
        (*(uint64 *)0x9200000E10) = value_5;
        (*(uint64 *)0x9200000E00) = 0x5345565448554B33LL;
        if (!result) {
            (*(uint64 *)0x9200000E18) = entity;
            (*(uint64 *)0x9200000E20) = *tracked_entity_slot;
            (*(uint64 *)0x9200000E28) = tracked_entity_slot[1];
        }
        result = write_log_line("scale hook %d on %x (vt %x)", result, (uint32)entity, value_5);
        current_entity_scale_hook_data = (int64 *)entity_scale_hook_data;
    LABEL_18:
        *(float *)&current_entity_scale_hook_data[value_4 + 6] = amount_1;
        return result;
    }
    if ((uint64)(value_5 - GAME_EBC8000) >= 0xFFFFFFFFF1838000LL && AT(uint64, value_5, 376) == GAME_CODE_57A760) {
        copy_memory(&game_objects_data_2da990, (const void *)(value_5 - 16), 0x510u);
        current_entity_scale_hook_data[1] = game_objects_long_2dab18;
        game_objects_long_2dab18 = (int64)reapply_entity_scale_hook;
        *current_entity_scale_hook_data = value_5;
        goto LABEL_15;
    }
    return result;
}

// Sets the three axes of an entity matrix to a chosen length.
int64 set_matrix_scale(int64 entity, float amount_1) {
    int64 result;
    Vec128 vector_1, vector_2;
    float amount_2, amount_3;

    for (result = 0; result != 48; result += 16) {
        vector_1 = (Vec128) * (uint64 *)(entity + result + 64);
        amount_2 = *(float *)(entity + result + 72);
        amount_3 = sqrtf((float)(amount_2 * amount_2) +
                         (float)((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) + AS_FLOAT(v_mulps(vector_1, vector_1).m128_i32[1])));
        if (amount_3 > 0.000099999997) {
            vector_2.m128_f32[0] = amount_1 / amount_3;
            vector_2.m128_f32[1] = amount_1 / amount_3;
            vector_2.m128_f32[2] = amount_1 / amount_3;
            vector_2.m128_f32[3] = amount_1 / amount_3;
            *(uint64 *)(entity + result + 64) = v_mulps(vector_1, vector_2).m128_u64[0];
            *(float *)(entity + result + 72) = amount_2 * (float)(amount_1 / amount_3);
        }
    }
    return result;
}

// Frees one resized entity slot and restores its size.
int64 remove_entity_scale_slot(int arg_1, uint32 arg_2) {
    int64 result, value_1;
    uint64 *pointer_1;

    result = entity_scale_hook_data;
    value_1 = 32LL * arg_1;
    pointer_1 = *(uint64 **)(entity_scale_hook_data + value_1 + 40);
    *(uint64 *)(entity_scale_hook_data + value_1 + 40) = 0;
    if (pointer_1)
        restore_entity_vtable(pointer_1, result + value_1 + 24, &entity_scale_vtable, *(uint64 *)result, arg_2);
    if (arg_1 <= 0) {
        result = 3 * arg_1;
        *(uint64 *)(8 * result + 0x9200000E18LL) = 0;
    }
    return result;
}

// Hooked update that sets the entity's size again each time.
int64 reapply_entity_scale_hook(int64 entity) {
    int64 result, current_entity_scale_hook_data, i;

    result = (*(int64(**)(int64))(entity_scale_hook_data + 8))(entity);
    current_entity_scale_hook_data = entity_scale_hook_data;
    for (i = 0; i != 1024; i += 32) {
        if (entity == *(uint64 *)(current_entity_scale_hook_data + i + 40))
            result = set_matrix_scale(entity, *(float *)(current_entity_scale_hook_data + i + 48));
    }
    return result;
}

// Removes size hooks for one entity or for entities that are gone.
int64 release_entity_scale_slots(int64 entity) {
    int64 value_1, i, result, value_2;

    value_1 = 40;
    for (i = 0; i != 32; ++i) {
        result = entity_scale_hook_data;
        value_2 = AT(uint64, entity_scale_hook_data, value_1);
        if (!value_2)
            goto LABEL_7;
        if (entity) {
            if (value_2 != entity)
                goto LABEL_7;
        LABEL_6:
            result = remove_entity_scale_slot(i, 0);
            goto LABEL_7;
        }
        result = get_entity_from_handle((uint64 *)(entity_scale_hook_data + value_1 - 16));
        if (result != AT(uint64, entity_scale_hook_data, value_1))
            goto LABEL_6;
    LABEL_7:
        value_1 += 32;
    }
    return result;
}

// Probably: asks a native for an id at the entity's position.
int64 get_interior_at_entity(int64 model_hash) {
    int64 text, text_2;
    float amount_1, amount_2;
    int value_1;
    Vec256 vector_1;

    memset(&vector_1, 0, sizeof(vector_1));
    if (!get_entity_coords((int128 *)model_hash, &text_2))
        return 0;
    text = text_2;
    amount_1 = amount_2 + 1.0;
    value_1 = 0;
    call_native_guarded(NATIVE_GET_INTERIOR_AT_COORDS, &text, 2u, &vector_1);
    return LOW32(vector_1.m256_f32[0]);
}

// Gets the coordinates of an entity.
int64 get_entity_coords(int128 *job_entity, int64 text) {
    int128 wide_1, wide_2;
    int64 value_1;
    uint64 buffer_1[4];

    wide_2 = *job_entity;
    value_1 = 1;
    memset(buffer_1, 0, sizeof(buffer_1));
    call_native_guarded(NATIVE_GET_ENTITY_COORDS, &wide_2, 3u, buffer_1);
    wide_1 = LOW32(buffer_1[1]);
    *(uint64 *)text = buffer_1[0];
    AT(uint32, text, 8) = wide_1;
    return get_entity_from_handle(job_entity) != 0;
}

// Copies an entity's matrix and bounding box and checks the box is sane.
int64 read_entity_bounds(int64 arg_1, int64 text) {
    int64 value_1, value_2, value_3;
    uint64 value_4, value_5;
    float amount_1, amount_2;

    value_1 = AT(uint64, arg_1, 64);
    value_2 = AT(uint64, arg_1, 32);
    AT(uint32, text, 8) = AT(uint32, arg_1, 72);
    *(uint64 *)text = value_1;
    AT(uint32, text, 20) = AT(uint32, arg_1, 88);
    AT(uint64, text, 12) = AT(uint64, arg_1, 80);
    AT(uint64, text, 24) = AT(uint64, arg_1, 96);
    AT(uint32, text, 32) = AT(uint32, arg_1, 104);
    get_entity_coords_3d(arg_1, text + 36);
    if (!(uint32)is_valid_pointer(value_2))
        return 0;
    value_3 = text + 48;
    value_4 = 0;
    AT(uint32, text, 56) = AT(uint32, value_2, 56);
    AT(uint64, text, 48) = AT(uint64, value_2, 48);
    AT(uint64, text, 60) = AT(uint64, value_2, 64);
    AT(uint32, text, 68) = AT(uint32, value_2, 72);
    do {
        value_5 = value_4;
        if (value_4 == 3)
            break;
        amount_1 = *(float *)(value_3 + 4 * value_4);
        if (amount_1 <= -50.0)
            break;
        amount_2 = *(float *)(value_3 + 4 * value_4 + 12);
        if (amount_2 >= 50.0)
            break;
        ++value_4;
    } while (amount_2 > amount_1);
    return value_5 >= 3;
}

// Probably: passes the entity matrix at offset 80 to a math helper.
int64 get_entity_heading(int64 arg_1) {
    return get_heading_from_vector((float *)(arg_1 + 80));
}

// Probably: calls a native for a result and converts it to an entity pointer.
int64 get_native_position_entity(void) {
    uint64 buffer_1[6];

    memset(buffer_1, 0, 32);
    call_native_with_result(NATIVE_GET_LAST_DRIVEN_VEHICLE, 0, 0, (char *)buffer_1);
    return get_entity_from_handle(buffer_1);
}

extern _UNKNOWN loc_9A;

// Reads a 32-bit id from the object behind a tagged pointer.
int64 get_physics_object_id(int64 arg_1) {
    return *(uint32 *)((char *)&loc_9A + (AT(uint64, arg_1, 8) & 0xFFFFFFFFFFFFFFF0LL) + 2);
}

// Probably: thunk to a math helper used for a heading.
int64 get_matrix_heading(int64 arg_1) {
    float amount_1, amount_2, amount_3;
    float buffer_1[3];

    amount_1 = AT(float, arg_1, 8);
    amount_2 = (float)(*(float *)arg_1 * AT(float, arg_1, 4)) - (float)(amount_1 * AT(float, arg_1, 12));
    amount_3 = (float)((float)((float)(*(float *)arg_1 * *(float *)arg_1) + (float)(amount_1 * amount_1)) * -2.0) + 1.0;
    buffer_1[0] = amount_2 + amount_2;
    buffer_1[1] = amount_3;
    buffer_1[2] = 0.0;
    return get_heading_from_vector(buffer_1);
}

// Moves an entity to a position through a native.
int64 set_entity_coords(int64 tracked_entity_slot, int64 text) {
    return call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, (int128 *)tracked_entity_slot, 8, (int64 *)text, 1, 0);
}

// Freezes or unfreezes an entity through a native.
int64 set_entity_frozen(int128 *pointer_1, uint32 arg_1) {
    int128 wide_1;
    int64 value_1;
    uint8 buffer_1[32];

    wide_1 = *pointer_1;
    value_1 = arg_1;
    memset(buffer_1, 0, sizeof(buffer_1));
    return call_native_guarded(NATIVE_FREEZE_ENTITY_POSITION, &wide_1, 3u, buffer_1);
}

// Sets an entity's velocity through a native.
int64 set_entity_velocity_14ed36(int128 *model_hash, float amount_1, float amount_2, float amount_3) {
    int128 wide_1;
    float amount_4, amount_5, amount_6;
    int value_1;

    wide_1 = *model_hash;
    amount_4 = amount_1;
    amount_5 = amount_2;
    amount_6 = amount_3;
    value_1 = 0;
    return call_native_no_result_buffer(NATIVE_SET_ENTITY_VELOCITY, &wide_1, 4);
}

extern Vec256 ymmword_2E3870;

// Returns the min and max corners of an entity's model.
int64 get_entity_bounds(int64 listed_entity, int64 arg_1, int64 text) {
    int value_1, is_valid, value_12, value_13, value_17, value_19;
    int64 value_2, value_3, value_4, value_6, value_7, value_8, value_9, value_10, drawable_bounds_cache_2, i, j, k, value_14, value_15;
    int64 result, value_16, value_18;
    uint32 value_5;
    int16 value_11;
    float amount_1, amount_2, amount_3, amount_4;
    float *pointer_1;

    *(uint64 *)arg_1 = 0xBE99999ABE99999ALL;
    *(uint64 *)text = 0x3E99999A3E99999ALL;
    AT(uint32, arg_1, 8) = -1082130432;
    AT(uint32, text, 8) = 1061997773;
    value_1 = AT(uint8, listed_entity, 48);
    if (value_1 == 4) {
        value_6 = AT(uint64, listed_entity, 56);
        if ((uint32)is_valid_pointer(value_6)) {
            if (value_6 == *(uint64 *)&ymmword_2E3870.m256_f32[4])
                value_7 = *(uint64 *)&ymmword_2E3870.m256_f32[6];
            else
                value_7 = AT(uint64, value_6, 8);
        } else {
            value_7 = 0;
        }
        if ((uint32)is_valid_pointer(value_7))
            value_14 = AT(uint64, value_7, 32);
        else
            value_14 = 0;
        is_valid = is_valid_pointer(value_14);
        value_9 = value_14 + 48;
        value_10 = value_14 + 32;
    } else {
        if (value_1 == 3) {
            if ((AT(uint8, listed_entity, 176) & 0x10) != 0 &&
                (value_2 = (*(int64(**)(int64))(*(uint64 *)listed_entity + 176LL))(listed_entity)) != 0) {
                value_3 = *(uint64 *)value_2;
                value_4 = AT(uint64, value_2, 24);
                value_5 = AT(uint32, value_2, 472);
            } else {
                value_4 = 0;
                value_3 = 0;
                value_5 = 0;
            }
            if (value_3 != 0 && value_4 != 0 && value_5 - 1 < 0xFFF)
                drawable_bounds_cache_2 = get_drawable_bounds_cache(value_4);
            else
                drawable_bounds_cache_2 = 0;
            value_19 = 0;
            value_18 = 0;
            value_17 = 0;
            value_16 = 0;
            if (drawable_bounds_cache_2) {
                value_11 = AT(uint16, drawable_bounds_cache_2, 18);
                value_12 = 0;
                if (value_11 <= 0)
                    value_11 = 0;
                for (i = 0; i != (uint16)value_11; ++i) {
                    value_13 = *(int16 *)(value_3 + 96 * value_5 + 48 + 2LL * *(uint16 *)(drawable_bounds_cache_2 + 2 * i + 22));
                    if (value_5 > value_13) {
                        pointer_1 = (float *)(value_3 + 48 * value_5 + 64 + 48 * (value_13 & (uint32) ~(value_13 >> 31)));
                        if ((float)((float)(pointer_1[2] * pointer_1[2]) +
                                    (float)((float)(*pointer_1 * *pointer_1) + (float)(pointer_1[1] * pointer_1[1]))) < 400.0) {
                            for (j = 0; j != 3; ++j) {
                                if (value_12) {
                                    amount_1 = pointer_1[j];
                                    *((float *)&value_18 + j) = minf(*((float *)&value_18 + j), amount_1);
                                    amount_2 = *((float *)&value_16 + j);
                                    if (amount_2 <= amount_1)
                                        amount_2 = amount_1;
                                } else {
                                    amount_2 = pointer_1[j];
                                    *((float *)&value_18 + j) = amount_2;
                                }
                                *((float *)&value_16 + j) = amount_2;
                            }
                            ++value_12;
                        }
                    }
                }
                if (value_12 >= 4) {
                    for (k = 0; k != 12; k += 4) {
                        AT(float, arg_1, k) = *(float *)((char *)&value_18 + k) + -0.13;
                        AT(float, text, k) = game_objects_data_244780[k == 8] + *(float *)((char *)&value_16 + k);
                    }
                }
            }
            return 1;
        }
        value_8 = AT(uint64, listed_entity, 32);
        is_valid = is_valid_pointer(value_8);
        value_9 = value_8 + 48;
        value_10 = value_8 + 64;
    }
    AT(uint32, arg_1, 8) = -1097229926;
    AT(uint32, text, 8) = 1050253722;
    if (!is_valid) {
        value_10 = 0;
        value_9 = 0;
    }
    value_15 = 0;
    while (value_15 != 3) {
        result = 0;
        if (value_9) {
            amount_3 = *(float *)(value_9 + 4 * value_15);
            if (amount_3 >= -500.0) {
                amount_4 = *(float *)(value_10 + 4 * value_15);
                if (amount_4 <= 500.0) {
                    ++value_15;
                    if (amount_4 >= amount_3)
                        continue;
                }
            }
        }
        return result;
    }
    AT(uint32, arg_1, 8) = AT(uint32, value_9, 8);
    *(uint64 *)arg_1 = *(uint64 *)value_9;
    AT(uint32, text, 8) = AT(uint32, value_10, 8);
    *(uint64 *)text = *(uint64 *)value_10;
    return 1;
}

// Returns the horizontal distance between two entities.
float get_flat_entity_distance(int64 entity, int64 entity_2) {
    float amount_1, amount_2, amount_3, amount_4;

    get_entity_coords_2d(entity, &amount_1);
    get_entity_coords_2d(entity_2, &amount_3);
    return sqrtf((float)((float)(amount_1 - amount_3) * (float)(amount_1 - amount_3)) +
                 (float)((float)(amount_2 - amount_4) * (float)(amount_2 - amount_4)));
}

// Copies an entity's position and height into a buffer.
int64 get_entity_position_copy(int64 arg_1, int64 text) {
    int64 result;

    result = get_entity_coords_2d(arg_1, (float *)text);
    AT(uint32, text, 8) = AT(uint32, arg_1, 120);
    return result;
}

// Returns a pointer 24 bytes into the entity's sub object.
int64 get_physics_flags_pointer(int64 arg_1) {
    int64 value_1, value_2, value_3;
    int is_valid;

    value_1 = AT(uint64, arg_1, 56);
    is_valid = is_valid_pointer(value_1);
    value_2 = value_1 + 24;
    value_3 = 0;
    if (is_valid)
        return value_2;
    return value_3;
}

// Checks an entity is within a distance of a point.
int64 is_entity_within_radius(int64 ped, float *pointer_1, float amount_1) {
    float amount_2, amount_3, amount_4, amount_5;

    amount_5 = amount_1;
    get_entity_coords_2d(ped, &amount_3);
    amount_2 = AT(float, ped, 120) - pointer_1[2];
    return (float)(amount_5 * amount_5) >=
           (float)((float)(amount_2 * amount_2) + (float)((float)((float)(amount_3 - *pointer_1) * (float)(amount_3 - *pointer_1)) +
                                                          (float)((float)(amount_4 - pointer_1[1]) * (float)(amount_4 - pointer_1[1]))));
}

// Converts a position with 32 metre sector offsets to world coordinates.
int64 get_world_position(int64 arg_1, int64 text) {
    int64 result;
    int value_1;

    result = (uint32)AT(int16, arg_1, 12);
    value_1 = AT(int16, arg_1, 14);
    *(float *)text = (float)(32.0 * (float)(int)result) + *(float *)arg_1;
    AT(float, text, 4) = (float)(32.0 * (float)value_1) + AT(float, arg_1, 4);
    AT(uint32, text, 8) = AT(uint32, arg_1, 8);
    return result;
}

// Reads an entity's box axes, centre and half sizes.
int64 get_entity_bounding_box(int64 entity, int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, i, value_4, j;
    uint64 value_3;
    float amount_1, amount_2, amount_3;

    value_1 = AT(uint64, entity, 32);
    if (!value_1)
        return 0;
    get_world_position(entity + 112, arg_1 + 48);
    value_2 = entity + 64;
    value_3 = 0;
    for (i = arg_1; value_3 != 3; i += 12) {
        amount_1 = *(float *)(value_1 + 4 * value_3 + 48);
        amount_2 = *(float *)(value_1 + 4 * value_3 + 64);
        value_4 = 12 * value_3;
        *(float *)(arg_1 + 4 * value_3 + 36) = (float)(amount_2 - amount_1) * 0.5;
        *(float *)(arg_2 + 4 * value_3) = (float)(amount_1 + amount_2) * 0.5;
        *(uint32 *)(arg_1 + value_4 + 8) = *(uint32 *)(value_2 + 16 * value_3 + 8);
        AT(uint64, arg_1, value_4) = *(uint64 *)(value_2 + 16 * value_3);
        amount_3 = *(float *)(arg_1 + 4 * value_3 + 36);
        if (amount_3 <= 0.0049999999 || amount_3 >= 40.0)
            break;
        for (j = 0; j != 3; ++j)
            *(float *)(arg_1 + 48 + 4 * j) =
                (float)(*(float *)(i + 4 * j) * *(float *)(arg_2 + 4 * value_3)) + *(float *)(arg_1 + 48 + 4 * j);
        ++value_3;
    }
    return value_3 >= 3;
}

// Writes the current matrix back into an entity's physics object.
int64 refresh_entity_physics_pose(uint64 *pointer_1, int64 entity_position, int64 normalize_vector4_2) {
    int64 value_1, result;
    uint8 buffer_1[96];

    value_1 = *pointer_1;
    result = is_valid_pointer(*pointer_1);
    if ((uint32)result) {
        if (AT(uint64, value_1, 376) == GAME_CODE_57A760) {
            build_world_matrix(pointer_1, (float *)entity_position, (uint64 *)normalize_vector4_2, buffer_1);
            game_401050(GAME_EAB6F10);
            game_57A760(pointer_1, buffer_1, 1, 1, 1);
            return game_401000(GAME_EAB6F10);
        }
    }
    return result;
}

// ============================================================================
//  Models And Assets
// ============================================================================

// Rejects a model hash found on the list of forbidden models.
int64 is_model_allowed(uint64 arg_1) {
    int64 result, value_1, value_2, value_3;

    result = 0;
    value_1 = 0x281400280200650ELL;
    if (!game_objects_byte_2d1170)
        game_objects_byte_2d1170 = 1;
    if (_bittest64(&value_1, arg_1)) {
        value_2 = 8;
        while (value_2 != 136) {
            if (arg_1 != *(uint64 *)((char *)&game_objects_data_265c10 + value_2 - 8)) {
                value_3 = *(uint32 *)((char *)&game_objects_data_265c10 + value_2);
                value_2 += 16;
                if (arg_1 != value_3)
                    continue;
            }
            return 1;
        }
    }
    return result;
}

// Returns the model hash of an entity.
int64 get_entity_model_hash(int64 arg_1) {
    int64 value_1;

    value_1 = AT(uint64, arg_1, 32);
    if ((uint32)is_valid_pointer(value_1))
        return AT(uint64, value_1, 96);
    else
        return 0;
}

// Hashes a name and returns it only if the game has such a model. Careful: this C does not know where the
// original gets rdx from; the ELF uses the exact code.
int64 find_archetype_by_name(int64 arg_1) {
    int64 murmur_name_hash, value_1;
    uint64 buffer_1[4];

    game_401050(GAME_EAB6F10);
    buffer_1[0] = game_23BC1E0(arg_1);
    murmur_name_hash = compute_murmur_name_hash(buffer_1, 16);
    value_1 = game_23BD310(murmur_name_hash);
    game_401000(GAME_EAB6F10);
    if (!value_1)
        return 0;
    return murmur_name_hash;
}

// Binary searches a sorted game table by hash.
int64 find_model_info_entry(uint32 arg_1) {
    int64 game_global_pointer, value_1, value_3, value_4, value_7, value_9;
    int value_2, value_5, value_6, is_valid;
    uint32 value_8;

    game_global_pointer = read_game_global_pointer(GAME_C7E7FC8);
    if (game_global_pointer)
        value_1 = AT(uint64, game_global_pointer, 8);
    else
        value_1 = 0;
    value_2 = 0;
    if ((uint32)is_valid_pointer(value_1))
        value_3 = AT(uint64, value_1, 160);
    else
        value_3 = 0;
    if ((uint32)is_valid_pointer(value_3))
        value_2 = AT(uint16, value_1, 168);
    value_4 = 0;
    value_5 = 0;
    while (value_5 < value_2) {
        value_6 = (value_2 + value_5) / 2;
        value_7 = 16LL * value_6;
        value_8 = AT(uint32, value_3, value_7);
        if (value_8 == arg_1) {
            value_9 = *(uint64 *)(value_7 + value_3 + 8);
            is_valid = is_valid_pointer(value_9);
            value_4 = 0;
            if (is_valid)
                return value_9;
            return value_4;
        }
        if (value_8 >= arg_1)
            value_2 = (value_2 + value_5) / 2;
        else
            value_5 = value_6 + 1;
    }
    return value_4;
}

// Returns one of two sub objects from a component of an entity.
int64 get_entity_drawable_part(int64 entity_drawable_part, int arg_1) {
    int64 entity_component_checked, value_1, value_2;
    int is_valid;

    entity_component_checked = get_entity_component_checked(GAME_CODE_417710, entity_drawable_part);
    if (entity_component_checked)
        value_1 = *(uint64 *)(entity_component_checked + 8LL * (arg_1 != 0) + 24);
    else
        value_1 = 0;
    is_valid = is_valid_pointer(value_1);
    value_2 = 0;
    if (is_valid)
        return value_1;
    return value_2;
}

// Probably: builds and caches per-model data while skipping parts by name.
int64 get_drawable_bounds_cache(int64 arg_1) {
    int64 value_1, current_drawable_bounds_cache, value_2, i, value_3, value_4, value_5, value_6, value_7, value_10, k, value_13, value_14,
        value_15;
    int64 value_16, value_17;
    bool contains_substring_2;
    uint64 j;
    uint32 value_8;
    uint16 value_9, value_18;
    int value_11, value_12;
    uint8 *pointer_1;
    int *pointer_2;

    value_1 = AT(uint64, arg_1, 40);
    current_drawable_bounds_cache = drawable_bounds_cache;
    value_18 = AT(uint16, arg_1, 108);
    value_2 = value_18;
    for (i = 0; i != 2304; i += 144) {
        if (AT(uint64, drawable_bounds_cache, i) == arg_1 && *(uint64 *)(drawable_bounds_cache + i + 8) == value_1 &&
            *(uint16 *)(drawable_bounds_cache + i + 16) == AT(uint16, arg_1, 108))
            return i + drawable_bounds_cache;
    }
    value_3 = 144LL * (int_2ed5b0++ & 0xF);
    AT(uint64, drawable_bounds_cache, value_3) = 0;
    *(uint32 *)(current_drawable_bounds_cache + value_3 + 18) = -65536;
    if (value_1 == 0 || value_18 >= 0x801u)
        return 0;
    value_4 = value_3 + current_drawable_bounds_cache;
    value_5 = 0;
    value_6 = 0;
    value_16 = arg_1;
    value_17 = value_1;
    while (value_6 != value_2 && (int16)value_5 < 40) {
        value_7 = 80 * value_6;
        value_14 = value_5;
        value_15 = value_6;
        pointer_1 = *(uint8 **)(value_1 + 80 * value_6 + 48);
        contains_substring_2 =
            pointer_1 && *pointer_1 == 83 && pointer_1[1] == 75 && pointer_1[2] == 69 && pointer_1[3] == 76 && pointer_1[4] == 95;
        pointer_2 = (int *)&game_objects_data_279830;
        for (j = 0; contains_substring_2 && j < 0xB; ++j)
            contains_substring_2 = (uint32)contains_substring(pointer_1, (int64)&game_objects_data_279830 + *pointer_2++) == 0;
        if (contains_substring_2) {
            value_8 = 0;
            value_9 = 0;
            if ((int16)value_14 > 0)
                value_9 = value_14;
            value_10 = value_9;
            value_11 = -1;
            arg_1 = value_16;
            value_1 = value_17;
            value_2 = value_18;
            while (1) {
                value_12 = *(int16 *)(value_17 + value_7 + 70);
                if (value_12 < 0 || value_12 >= value_18 || value_11 >= 0 || value_8 > 0x3F)
                    break;
                for (k = 0; value_10 != k; ++k) {
                    if (*(uint16 *)(value_4 + 2 * k + 22) == value_12)
                        value_11 = k;
                }
                value_7 = (uint32)(80 * value_12);
                ++value_8;
            }
            if (pointer_1[5] == 72 && pointer_1[6] == 101 && pointer_1[7] == 97 && pointer_1[8] == 100 && !pointer_1[9])
                AT(uint16, value_4, 20) = value_14;
            value_13 = value_15;
            *(uint16 *)(value_4 + 2LL * (int16)value_14 + 22) = value_15;
            *(uint8 *)(value_4 + AT(int16, value_4, 18) + 102) = value_11;
            value_5 = (uint32)(uint16)(AT(uint16, value_4, 18))++ + 1;
        } else {
            arg_1 = value_16;
            value_1 = value_17;
            value_2 = value_18;
            value_5 = value_14;
            value_13 = value_15;
        }
        value_6 = value_13 + 1;
    }
    *(uint64 *)value_4 = arg_1;
    AT(uint64, value_4, 8) = value_1;
    AT(uint16, value_4, 16) = value_18;
    return value_4;
}

// Returns the game data for an entity's model, or zero.
int64 get_entity_model_data(int64 arg_1) {
    if (arg_1)
        return game_9856F0(AT(uint32, arg_1, 156));
    else
        return 0;
}

// Calls a model data getter and returns the result only if the pointer is valid.
int64 get_valid_model_data(int64 (*pointer_1)(uint64), int64 ped) {
    int64 value_1, value_2;
    int is_valid;

    value_1 = pointer_1(AT(uint32, ped, 156));
    is_valid = is_valid_pointer(value_1);
    value_2 = 0;
    if (is_valid)
        return value_1;
    return value_2;
}

// Returns validated data fetched for an entity's model.
int64 get_entity_model_extra_data(int64 arg_1) {
    int64 value_1, value_2;
    int is_valid;

    value_1 = game_AC5720(AT(uint32, arg_1, 156));
    is_valid = is_valid_pointer(value_1);
    value_2 = 0;
    if (is_valid)
        return value_1;
    return value_2;
}

// Returns the address after a structure's 28 byte entries.
int64 get_asset_name_table(int64 arg_1) {
    return 28LL * AT(uint16, arg_1, 16) + get_asset_third_section(arg_1);
}

// Returns an address further into the packed structure.
int64 get_asset_data_entry(int64 arg_1, uint32 arg_2) {
    return 24LL * AT(uint32, arg_1, 20) + arg_2 + get_asset_name_table(arg_1);
}

// Returns the address after the header's two arrays.
int64 get_asset_third_section(int64 arg_1) {
    return 32 * (uint32)AT(uint16, arg_1, 14) + arg_1 + 20LL * AT(uint16, arg_1, 12) + 28;
}

// Returns a checked data object for the entity's model.
int64 get_model_extension(int64 arg_1) {
    int64 value_1, value_2;
    int is_valid;

    value_1 = game_4113B0(AT(uint32, arg_1, 156));
    is_valid = is_valid_pointer(value_1);
    value_2 = 0;
    if (is_valid)
        return value_1;
    return value_2;
}

// Returns a checked sub-object of the entity's model when it has the flag.
int64 get_model_fragment_data(int64 arg_1) {
    int64 value_1, value_2, value_3;
    int is_valid;

    value_1 = game_411560(AT(uint32, arg_1, 156));
    if ((uint32)is_valid_pointer(value_1) && (AT(uint8, value_1, 16) & 0x20) != 0)
        value_2 = AT(uint64, value_1, 2216);
    else
        value_2 = 0;
    is_valid = is_valid_pointer(value_2);
    value_3 = 0;
    if (is_valid)
        return value_2;
    return value_3;
}

// Checks a flag byte in the entity's model data.
int64 has_model_flag_set(int64 arg_1) {
    int64 value_1;

    value_1 = game_417710(AT(uint32, arg_1, 156));
    return value_1 && AT(uint8, value_1, 332) != 0;
}

// Enters or leaves a game critical section.
int64 lock_fragment_manager(int arg_1) {
    int64 result;
    int64 (*value_1)(int64);

    result = read_game_global_pointer(GAME_E945BF0);
    if (result) {
        value_1 = (int64 (*)(int64))game_401050;
        if (!arg_1)
            value_1 = game_401000;
        return value_1(result);
    }
    return result;
}

// Returns a model's data if its stored hash matches.
int64 get_model_info_by_hash(int64 arg_1) {
    int64 value_1, result;

    value_1 = game_1AE9120(arg_1);
    if (!(uint32)is_valid_pointer(value_1))
        return 0;
    result = 0;
    if (AT(uint32, value_1, 560) == (uint32)arg_1)
        return value_1;
    return result;
}

// ============================================================================
//  Raycasts And Ground
// ============================================================================

// Shortcut that casts a ray with default output.
int64 cast_ray(int arg_1, int model_hash, int arg_2, int model_hash_2, int arg_3, int arg_4) {
    return run_shape_test_ray(*(int64 **)&arg_1, *(int64 *)&model_hash, arg_2, *(int128 **)&model_hash_2, *(int64 *)&arg_3,
                              *(uint128 **)&arg_4);
}

// Asks the game for the ground height under a point.
int64 get_ground_height_at(int64 text, double amount_1, double amount_2, float amount_3) {
    int64 value_1, text_2;
    float buffer_1[4];
    uint32 buffer_2[12];

    buffer_1[0] = *(float *)&amount_1;
    buffer_1[1] = *(float *)&amount_2;
    buffer_1[2] = amount_3;
    buffer_1[3] = 0.0;
    value_1 = 1;
    memset(buffer_2, 0, 32);
    text_2 = text;
    call_native_guarded(NATIVE_TEST_VERTICAL_PROBE_AGAINST_ALL_WATER, buffer_1, 4u, buffer_2);
    return buffer_2[0];
}

// Casts a ray and returns hit point, normal and what was hit.
int64 run_shape_test_ray(int64 *pointer_1, int64 arg_1, uint32 arg_2, int128 *pointer_2, int64 arg_3, uint128 *pointer_3) {
    int value_1, value_3, value_4, value_6, value_7, value_8;
    int128 wide_1, wide_2;
    int64 value_2, text, value_5;
    Vec256 vector_1, vector_2;
    uint128 *pointer_4;
    int128 *pointer_5;
    uint64 buffer_1[6];
    uint128 buffer_2[2];
    uint32 buffer_3[8];
    uint64 buffer_4[4];
    uint64 buffer_5[4];
    uint32 *pointer_6;

    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_1, 0, sizeof(vector_1));
    value_1 = *((uint32 *)pointer_1 + 2);
    text = *pointer_1;
    value_3 = value_1;
    value_4 = 0;
    wide_1 = AT(uint32, arg_1, 8);
    value_5 = *(uint64 *)arg_1;
    value_6 = wide_1;
    value_7 = 0;
    *(uint64 *)vector_2.m256_f32 = (uint16)arg_2;
    *(uint64 *)&vector_2.m256_f32[6] = HIGH16(arg_2);
    if (pointer_2)
        *(uint128 *)&vector_2.m256_f32[2] = *pointer_2;
    call_native_guarded(NATIVE_START_EXPENSIVE_SYNCHRONOUS_SHAPE_TEST_LOS_PROBE, &text, 8u, &vector_1);
    pointer_4 = buffer_2;
    pointer_5 = &wide_2;
    value_8 = 0;
    wide_2 = 0u;
    memset(buffer_2, 0, sizeof(buffer_2));
    memset(buffer_4, 0, sizeof(buffer_4));
    memset(buffer_5, 0, sizeof(buffer_5));
    if (!pointer_6) {
        pointer_5 = buffer_2;
        pointer_4 = 0;
    }
    buffer_1[0] = *(uint64 *)vector_1.m256_f32;
    buffer_1[1] = &value_8;
    buffer_1[2] = buffer_4;
    buffer_1[3] = buffer_5;
    buffer_1[4] = pointer_5;
    buffer_1[5] = pointer_4;
    value_2 = NATIVE_GET_SHAPE_TEST_RESULT_INCLUDING_MATERIAL;
    memset(buffer_3, 0, sizeof(buffer_3));
    if (!pointer_6)
        value_2 = NATIVE_GET_SHAPE_TEST_RESULT;
    call_native_guarded(value_2, buffer_1, 6u, buffer_3);
    if (pointer_6)
        *pointer_6 = wide_2;
    if (arg_3) {
        *(uint64 *)arg_3 = buffer_4[0];
        AT(uint32, arg_3, 8) = buffer_4[1];
    }
    raycast_hit_position_xy = buffer_5[0];
    raycast_hit_position_z = buffer_5[1];
    if (pointer_3)
        *pointer_3 = buffer_2[0];
    return (buffer_3[0] == 2) & (uint8)(value_8 != 0);
}

// Casts a ray between two points and returns entity, point and material.
int64 raycast_line(int64 *pointer_1, int64 *pointer_2, int64 arg_1) {
    int value_1, value_2, bone_tag, value_10, value_11, value_13, value_14;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    int64 value_3, value_4, value_6, value_7, value_8, value_9, ped_skeleton_data, text, value_12;
    uint32 value_5;
    uint32 buffer_1[8];

    wide_6 = 0u;
    wide_7 = 0u;
    memset(buffer_1, 0, sizeof(buffer_1));
    wide_4 = 0u;
    wide_5 = 0u;
    wide_2 = 0u;
    wide_3 = 0u;
    value_1 = *((uint32 *)pointer_1 + 2);
    text = *pointer_1;
    value_10 = value_1;
    value_11 = 0;
    wide_1 = *((uint32 *)pointer_2 + 2);
    value_12 = *pointer_2;
    value_13 = wide_1;
    value_14 = 0;
    *(uint64 *)&wide_6 = 2;
    call_native_guarded(NATIVE_START_EXPENSIVE_SYNCHRONOUS_SHAPE_TEST_LOS_PROBE, &text, 8u, buffer_1);
    game_401050(GAME_EAB6F10);
    value_2 = game_29538D0(buffer_1[0], &wide_2);
    game_401000(GAME_EAB6F10);
    value_3 = (*(uint64 *)GAME_EB99600);
    value_4 = wide_4;
    value_5 = 0;
    if ((uint32)is_valid_pointer((*(uint64 *)GAME_EB99600)))
        value_6 = AT(uint64, value_3, 40);
    else
        value_6 = 0;
    if (value_2 == 2) {
        if ((uint32)is_valid_pointer(value_6)) {
            value_7 = 16 * (uint32)(uint16)value_4;
            if (WORD1(value_4) == *(uint16 *)(value_6 + value_7 + 8)) {
                value_8 = AT(uint64, value_6, value_7);
                if ((uint32)is_valid_pointer(value_8)) {
                    if ((AT(uint8, value_8, 332) & 1) != 0) {
                        value_9 = AT(uint64, value_8, 72);
                        *(uint64 *)arg_1 = value_9;
                        if ((uint32)is_valid_pointer(value_9)) {
                            value_5 = 0;
                            if (is_live_vehicle_pointer(value_9, 0)) {
                                AT(uint32, arg_1, 16) = DWORD2(wide_2);
                                AT(uint64, arg_1, 8) = wide_2;
                                AT(uint64, arg_1, 20) = wide_3;
                                AT(uint32, arg_1, 28) = DWORD2(wide_3);
                                ped_skeleton_data = get_ped_skeleton_data(*(uint64 *)arg_1);
                                bone_tag = 0;
                                if (ped_skeleton_data && AT(uint32, ped_skeleton_data, 16) == (uint32)value_4)
                                    bone_tag = get_bone_tag_by_index(*(uint64 *)arg_1, WORD2(value_4));
                                AT(uint32, arg_1, 32) = bone_tag;
                                return 1;
                            }
                        }
                    }
                }
            }
        }
    }
    return value_5;
}

extern Vec256 ymmword_2EB3C0;
extern Vec256 ymmword_2EB3E0;
extern Vec256 ymmword_2EB400;
extern Vec256 ymmword_2EB420;
extern Vec256 ymmword_2EB440;
extern Vec256 ymmword_2EB460;

// Probably: runs a shape test through the game and returns its result code.
int64 probe_for_ground_or_obstacle(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 game_global_pointer, result, value_1;
    Vec128 vector_1;
    Vec128 vector_2;
    int64 buffer_1[6];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    game_global_pointer = read_game_global_pointer(GAME_DB000C0);
    buffer_1[0] = 0x3F80000000000000LL;
    result = -2;
    if (game_global_pointer) {
        if (AT(uint32, game_global_pointer, 24) != AT(uint32, game_global_pointer, 28)) {
            get_player_facing_direction(buffer_1);
            *(uint128 *)ymmword_2EB3C0.m256_f32 = 0u;
            *(uint128 *)&ymmword_2EB3C0.m256_f32[4] = 0u;
            *(uint128 *)ymmword_2EB3E0.m256_f32 = 0u;
            *(uint128 *)&ymmword_2EB3E0.m256_f32[4] = 0u;
            *(uint128 *)ymmword_2EB400.m256_f32 = 0u;
            *(uint128 *)&ymmword_2EB400.m256_f32[4] = 0u;
            *(uint128 *)ymmword_2EB420.m256_f32 = 0u;
            *(uint128 *)&ymmword_2EB420.m256_f32[4] = 0u;
            *(uint128 *)ymmword_2EB440.m256_f32 = 0u;
            *(uint128 *)&ymmword_2EB440.m256_f32[4] = 0u;
            *(uint128 *)ymmword_2EB460.m256_f32 = 0u;
            *(uint128 *)&ymmword_2EB460.m256_f32[4] = 0u;
            game_objects_block_2eb480 = 0u;
            vector_1.m128i_i32[0] = is_ground_probe_wanted;
            vector_1.m128i_i32[1] = is_ground_probe_wanted;
            vector_1.m128i_i32[2] = is_ground_probe_wanted;
            vector_1.m128i_i32[3] = is_ground_probe_wanted;
            vector_2 = v_blendvps((Vec128)(uint64)buffer_1[0], (Vec128)(uint64)spooner_aim_position, (Vec128)v_pslld(vector_1, 31));
            vector_1.m128i_i32[2] = AT(uint32, arg_1, 8);
            vector_1.m128i_i32[3] = vector_1.m128i_i32[2];
            vector_1.m128i_i64[0] = *(uint64 *)arg_1;
            game_objects_int_2eb490 = 0;
            *(Vec128 *)&ymmword_2EB3C0.m256_f32[6] = v_movlhps((Vec128)0, vector_2);
            LOW32(ymmword_2EB3C0.m256_f32[4]) = vector_2.m128_i32[1];
            LOW32(ymmword_2EB3C0.m256_f32[5]) = vector_2.m128_i32[0] ^ 0x80000000;
            *(uint128 *)&ymmword_2EB3E0.m256_f32[2] = 0u;
            *(uint64 *)&ymmword_2EB3E0.m256_f32[6] = 1065353216;
            *(Vec128 *)ymmword_2EB400.m256_f32 = v_shufps((Vec128)vector_1, (Vec128)vector_1, 36);
            LOW8(ymmword_2EB400.m256_f32[4]) = 2;
            *(uint64 *)&ymmword_2EB400.m256_f32[5] = 0xFFFFFFFF003FFFFFLL;
            LOW32(ymmword_2EB400.m256_f32[7]) = 0x3FFFFF;
            *(uint64 *)ymmword_2EB420.m256_f32 = arg_2;
            *(uint64 *)&ymmword_2EB420.m256_f32[2] = 0x1FFFF;
            LOW32(ymmword_2EB420.m256_f32[4]) = 5;
            ymmword_2EB420.m256_f32[6] = 1.0;
            *(double *)vector_2.m128_u64 = game_561A70(&game_objects_int_2eb490);
            LOW32(ymmword_2EB420.m256_f32[7]) = game_objects_int_2eb490;
            *(Vec128 *)&ymmword_2EB440.m256_f32[2] = v_pcmpeqd((Vec128)vector_2, (Vec128)vector_2);
            *(uint64 *)&ymmword_2EB440.m256_f32[6] = 0xDFFFFFFFFLL;
            *(uint16 *)((char *)ymmword_2EB460.m256_f32 + 1) = 2081;
            LOW16(ymmword_2EB460.m256_f32[6]) = 1;
            *(uint128 *)arg_3 = 0u;
            AT(uint32, arg_3, 4) = -1;
            result = game_1FD8210(game_global_pointer, &game_objects_block_2eb3c0, 0, &game_objects_block_2eb480, arg_3, value_1, 0.0, 0, 0,
                                  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
            AT(uint32, arg_3, 4) = result;
        }
    }
    return result;
}

// Casts a ray and returns hit point, normal and entity.
int64 raycast_between_points(int64 *pointer_1, int64 *pointer_2, uint32 arg_1, int128 *tracked_entity_slot, int64 arg_2,
                             uint64 *pointer_3) {
    int128 wide_1, wide_2;
    int value_1, value_2, is_valid_2, value_8, value_9, value_11, value_12;
    int64 game_global_pointer, value_3, value_4, value_5, value_6, value_7, text, value_10, value_13;
    uint32 is_valid;
    Vec256 vector_1, vector_2, vector_3;
    uint8 buffer_1[24];

    wide_1 = 0u;
    memset(&vector_3, 0, sizeof(vector_3));
    memset(&vector_2, 0, sizeof(vector_2));
    vector_3.m256_f32[1] = NAN;
    *(uint128 *)&buffer_1[8] = 0u;
    memset(&vector_1, 0, sizeof(vector_1));
    value_1 = *((uint32 *)pointer_1 + 2);
    text = *pointer_1;
    value_8 = value_1;
    value_9 = 0;
    wide_2 = *((uint32 *)pointer_2 + 2);
    value_10 = *pointer_2;
    value_11 = wide_2;
    value_12 = 0;
    value_13 = arg_1;
    if (tracked_entity_slot)
        wide_1 = *tracked_entity_slot;
    *(uint128 *)buffer_1 = wide_1;
    call_native_guarded(NATIVE_START_EXPENSIVE_SYNCHRONOUS_SHAPE_TEST_LOS_PROBE, &text, 8u, &vector_1);
    game_401050(GAME_EAB6F10);
    value_2 = game_29538D0(LOW32(vector_1.m256_f32[0]), &vector_2);
    game_global_pointer = read_game_global_pointer(GAME_EB99600);
    if ((uint32)is_valid_pointer(game_global_pointer))
        value_3 = AT(uint64, game_global_pointer, 40);
    else
        value_3 = 0;
    if (value_2 == 2 && (uint32)is_valid_pointer(value_3) &&
        (value_4 = 16 * (uint32)LOW16(vector_3.m256_f32[0]), HIGH16(vector_3.m256_f32[0]) == *(uint16 *)(value_3 + value_4 + 8))) {
        value_5 = AT(uint64, value_3, value_4);
    } else {
        value_5 = 0;
    }
    is_valid = is_valid_pointer(value_5);
    if (is_valid && (AT(uint8, value_5, 332) & 1) != 0)
        value_6 = AT(uint64, value_5, 72);
    else
        value_6 = 0;
    game_401000(GAME_EAB6F10);
    if (arg_2) {
        AT(float, arg_2, 8) = vector_2.m256_f32[2];
        *(uint64 *)arg_2 = *(uint64 *)vector_2.m256_f32;
    }
    raycast_hit_position_z = LOW32(vector_2.m256_f32[6]);
    raycast_hit_position_xy = *(uint64 *)&vector_2.m256_f32[4];
    if (pointer_3) {
        is_valid_2 = is_valid_pointer(value_6);
        value_7 = 0;
        if (is_valid_2)
            value_7 = value_6;
        *pointer_3 = value_7;
    }
    return is_valid;
}

// ============================================================================
//  Bones And Skeletons
// ============================================================================

// Returns an entity's animation object through its virtual call.
int64 get_ped_skeleton(uint8 *pointer_1) {
    if (pointer_1 && (uint32)is_ped_safe_to_use(pointer_1) && (pointer_1[176] & 0x10) != 0)
        return (*(int64(**)(uint8 *))(*(uint64 *)pointer_1 + 176LL))(pointer_1);
    else
        return 0;
}

// Probably: reads one value from the object linked to an entity.
int64 get_skeleton_bone_data(int64 arg_1) {
    int64 value_1;

    value_1 = AT(uint64, arg_1, 48);
    if ((uint32)is_valid_pointer(value_1))
        return AT(uint64, value_1, 152);
    else
        return 0;
}

// Computes a bone's position from the skeleton matrix.
float *get_bone_world_position(int64 arg_1, int arg_2, float *pointer_1) {
    int64 value_1, value_2;
    int value_3, value_4, value_5;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8;
    float *result;

    value_1 = *(uint64 *)(AT(uint64, arg_1, 8) + 400LL);
    if ((uint32)is_valid_pointer(value_1))
        value_2 = *(uint64 *)value_1;
    else
        value_2 = 0;
    if (!(uint32)is_valid_pointer(value_2))
        return 0;
    result = 0;
    if (arg_2 < 0)
        return result;
    value_3 = AT(uint32, value_1, 472);
    if (!value_3)
        return result;
    if (arg_2 >= AT(uint32, value_1, 464))
        return 0;
    value_4 = *(int16 *)(value_2 + 96LL * value_3 + 2LL * (uint32)arg_2 + 48);
    result = 0;
    if (value_4 >= 0 && value_3 > value_4) {
        value_5 = value_4 + value_3;
        result = (float *)(value_2 + (uint32)(48 * value_5 + 48) + 16);
        amount_1 = *(float *)(value_2 + (uint32)(48 * value_5 + 48) + 4);
        amount_2 = *(float *)(value_2 + (uint32)(48 * value_5 + 48) + 24);
        amount_3 = *(float *)(value_2 + (uint32)(48 * value_5 + 48) + 8);
        amount_4 = *(float *)(value_2 + (uint32)(48 * value_5 + 48) + 20);
        amount_5 = *(float *)(value_2 + (uint32)(48 * value_5 + 48));
        amount_6 = (float)(amount_5 * amount_2) - (float)(amount_3 * *result);
        amount_7 = (float)((float)(amount_3 * amount_4) - (float)(amount_1 * amount_2)) +
                   (float)((float)(amount_3 * amount_4) - (float)(amount_1 * amount_2));
        amount_8 = (float)((float)(amount_1 * *result) - (float)(amount_5 * amount_4)) +
                   (float)((float)(amount_1 * *result) - (float)(amount_5 * amount_4));
        *pointer_1 = (float)((float)((float)(amount_6 + amount_6) * amount_3) +
                             (float)((float)(amount_7 * *(float *)(value_2 + (uint32)(48 * value_5 + 48) + 12)) + *result)) -
                     (float)(amount_8 * amount_1);
        pointer_1[1] = (float)((float)(amount_8 * *(float *)(value_2 + (uint32)(48 * value_5 + 48))) +
                               (float)((float)((float)(amount_6 + amount_6) * *(float *)(value_2 + (uint32)(48 * value_5 + 48) + 12)) +
                                       *(float *)(value_2 + (uint32)(48 * value_5 + 48) + 20))) -
                       (float)(amount_7 * *(float *)(value_2 + (uint32)(48 * value_5 + 48) + 8));
        pointer_1[2] = (float)((float)(amount_7 * *(float *)(value_2 + (uint32)(48 * value_5 + 48) + 4)) +
                               (float)((float)(amount_8 * *(float *)(value_2 + (uint32)(48 * value_5 + 48) + 12)) +
                                       *(float *)(value_2 + (uint32)(48 * value_5 + 48) + 24))) -
                       (float)((float)(amount_6 + amount_6) * *(float *)(value_2 + (uint32)(48 * value_5 + 48)));
    }
    return result;
}

// Gets a bone matrix, or the entity's own matrix when there is no bone.
int64 get_entity_bone_matrix(int64 ped_weapon_manager, int64 text) {
    int64 value_1, result;
    int128 wide_1, wide_2, wide_3;
    uint128 *pointer_1;

    pointer_1 = *(uint128 **)(ped_weapon_manager + 832);
    value_1 = AT(uint32, ped_weapon_manager, 3168);
    if ((int)value_1 >= 0)
        return game_7D5600(pointer_1, value_1, text);
    wide_2 = pointer_1[5];
    wide_1 = pointer_1[4];
    wide_3 = pointer_1[6];
    AT(uint128, text, 16) = wide_2;
    AT(uint128, text, 32) = wide_3;
    *(uint128 *)text = wide_1;
    AT(uint128, text, 16) = wide_2;
    result = get_entity_coords_3d(pointer_1, text + 48);
    AT(uint32, text, 60) = 0;
    return result;
}

// Returns a validated data pointer from a ped component.
int64 get_ped_skeleton_data(int64 arg_1) {
    int64 entity_component_checked, value_1, value_2;
    int is_valid;

    entity_component_checked = get_entity_component_checked(GAME_411450, arg_1);
    if (entity_component_checked)
        value_1 = AT(uint64, entity_component_checked, 24);
    else
        value_1 = 0;
    is_valid = is_valid_pointer(value_1);
    value_2 = 0;
    if (is_valid)
        return value_1;
    return value_2;
}

// Returns the bone tag of a bone index of a ped.
int64 get_bone_tag_by_index(int64 arg_1, int arg_2) {
    int64 ped_skeleton_data, value_1, value_3, value_4;
    uint32 value_2;
    int value_5;

    ped_skeleton_data = get_ped_skeleton_data(arg_1);
    if (ped_skeleton_data)
        value_1 = AT(uint64, ped_skeleton_data, 408);
    else
        value_1 = 0;
    value_2 = 0;
    if ((uint32)is_valid_pointer(value_1) && (value_3 = AT(uint64, value_1, 40)) != 0) {
        value_4 = AT(uint64, value_1, 32);
    } else {
        value_3 = 0;
        value_4 = 0;
    }
    if ((uint32)is_valid_pointer(value_3) && (uint32)is_valid_pointer(value_4)) {
        value_2 = 0;
        value_5 = 0;
        if (arg_2 >= 0 && (value_5 = *(int16 *)(value_3 + 80LL * (uint32)arg_2 + 72), value_5 < 0)) {
            return 0;
        } else if (value_5 < AT(int16, value_1, 52)) {
            return *(uint32 *)(value_4 + 112LL * (uint32)value_5 + 8);
        }
    }
    return value_2;
}

// Finds a bone by hash in the entity's skeleton and returns its transform.
int64 get_bone_transform_by_hash(int64 arg_1, int arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;
    uint64 value_3, i;
    uint32 *pointer_1;

    value_1 = AT(uint64, arg_1, 24);
    if ((uint32)is_valid_pointer(value_1))
        value_2 = AT(uint64, value_1, 40);
    else
        value_2 = 0;
    if ((uint32)is_valid_pointer(value_2))
        value_3 = AT(uint16, value_1, 108);
    else
        value_3 = 0;
    pointer_1 = (uint32 *)(value_2 + 108);
    for (i = 1;; ++i) {
        if (i >= value_3)
            return 0;
        if (*pointer_1 == arg_2)
            break;
        pointer_1 += 20;
    }
    return read_parent_bone_transform((int64 *)arg_1, i, (double *)arg_3, (uint128 *)arg_4);
}

// ============================================================================
//  Entity Queries
// ============================================================================

// Reads a scrambled game address and returns the pointer only if it looks valid.
int64 read_game_global_pointer(int64 arg_1) {
    int64 value_1, value_2;
    int is_valid;

    value_1 = native_pointer_key ^ arg_1;
    value_2 = *(uint64 *)(native_pointer_key ^ arg_1);
    is_valid = is_valid_pointer(value_2);
    if (value_2 && !is_valid) {
        if (value_1 != game_objects_long_2d1160 || (uint32)(menu_frame_counter - game_objects_int_2d1168) >= 0x12D) {
            game_objects_long_2d1160 = value_1;
            game_objects_int_2d1168 = menu_frame_counter;
            log_bad_pointer_guard(6u, value_2, value_1);
        }
        return 0;
    }
    return value_2;
}

// Checks that a ped is complete and has an allowed model.
int64 is_ped_safe_to_use(int64 arg_1) {
    uint32 value_1, value_2;
    int64 value_3;

    value_1 = 0;
    if (AT(uint8, arg_1, 48) == 3) {
        value_2 = AT(uint32, arg_1, 156);
        value_3 = AT(uint64, arg_1, 32);
        if (game_4226D0(value_2)) {
            if ((uint32)is_valid_pointer(AT(uint64, arg_1, 56)) && game_897140(value_2) && (uint32)is_valid_pointer(value_3))
                return (uint32)is_model_allowed(AT(uint64, value_3, 96)) ^ 1;
        }
    }
    return value_1;
}

// Probably: returns the arrays and counts of a game pool, at most 64.
int64 get_game_pool_arrays(uint64 *pointer_1, uint32 *pointer_2, uint64 *pointer_3, uint32 *pointer_4) {
    int64 value_1, value_2, result;
    uint32 value_3;
    uint64 *game_global_pointer;
    uint32 *game_global_pointer_2;

    game_global_pointer = (uint64 *)read_game_global_pointer(GAME_C56B2C8);
    game_global_pointer_2 = game_global_pointer;
    if (game_global_pointer) {
        value_1 = *game_global_pointer;
        value_2 = game_global_pointer[4];
    } else {
        value_1 = 0;
        value_2 = 0;
    }
    *pointer_1 = value_1;
    *pointer_3 = value_2;
    if (!(uint32)is_valid_pointer(value_1) || !value_2)
        return 0;
    *pointer_2 = game_global_pointer_2[2];
    *pointer_4 = game_global_pointer_2[10];
    value_3 = game_global_pointer_2[3];
    result = 64;
    if (value_3 < 0x40)
        return value_3;
    return result;
}

// Probably: tests whether three flag bits of an entity equal 3.
int64 is_entity_type_state_three(int64 ped) {
    return (AT(uint32, ped, 232) & 0x380000) == 1572864;
}

// Returns the data block of a given type that belongs to an entity.
int64 get_entity_extension(int64 entity, uint32 arg_1) {
    int value_1;
    int64 value_2;

    value_1 = AT(uint32, entity, 156);
    if ((value_1 & 0x3E0000) != 0x40000 || (*(uint64 *)GAME_E0DBC80) == 0 || (*(uint64 *)GAME_E0DBC90) == 0 ||
        arg_1 >= (*(uint64 *)GAME_E0DBC74))
        return 0;
    value_2 = *(uint16 *)((*(uint64 *)GAME_E0DBC80) + 2LL * (arg_1 + (*(uint64 *)GAME_E0DBC74) * (value_1 & 0x1FFFF)));
    if (value_2 == 0xFFFF)
        return 0;
    else
        return *(uint64 *)((*(uint64 *)GAME_E0DBC90) + 16LL * arg_1) + *(uint64 *)((*(uint64 *)GAME_E0DBC90) + 16LL * arg_1 + 8) * value_2;
}

// Probably: reads one flag byte from a game structure.
bool is_game_flag_set(void) {
    bool result;

    result = 0;
    if (game_world_state)
        return AT(uint8, game_world_state, 10402) != 0;
    return result;
}

// Removes an entity pointer from the world and notes its attached id.
int64 remove_entity_from_world(int64 arg_1) {
    int64 result;
    char value_1;
    float amount_1;
    uint64 i;
    int value_2;
    Vec256 *pointer_1;
    uint8 buffer_1[20];

    if (arg_1) {
        value_1 = AT(uint8, arg_1, 48);
        if (value_1 == 2) {
            value_2 = 0;
            if ((uint32)get_entity_handle_limited(arg_1, buffer_1, &value_2))
                LOW32(amount_1) = get_entity_attached_id(buffer_1);
            else
                amount_1 = 0.0;
            pointer_1 = &block_2ce910;
            for (i = 0; amount_1 != 0.0 && i <= 0x1F; ++i) {
                if (!LOW32(pointer_1->m256_f32[0]) || LOW32(pointer_1->m256_f32[0]) == LOW32(amount_1)) {
                    pointer_1->m256_f32[0] = amount_1;
                    int_2d1998 = menu_frame_counter;
                    amount_1 = 0.0;
                }
                pointer_1 = (Vec256 *)((char *)pointer_1 + 4);
            }
            value_1 = AT(uint8, arg_1, 48);
        }
        if (value_1 != 3 || (result = game_4226D0(AT(uint32, arg_1, 156))) != 0)
            game_20748C0(arg_1);
    }
    return result;
}

// Probably: reads a stored number from an entity if it has one.
int64 get_entity_attached_id(int64 tracked_entity_slot) {
    uint32 value_1;

    value_1 = 0;
    if ((call_native_int(NATIVE_DECOR_EXIST_ON, (int128 *)tracked_entity_slot, 3, 1173273981, 0, 0) & 1) != 0)
        return (uint32)call_native_int(NATIVE_DECOR_GET_INT, (int128 *)tracked_entity_slot, 3, 1173273981, 0, 0);
    return value_1;
}

// Finds an object of a given type in a game manager's list.
int64 find_game_system_object(int arg_1) {
    int64 game_global_pointer, value_1, result, value_5, value_6, value_7, value_9, value_10, value_11;
    int value_2, value_4;
    uint16 value_3;
    bool value_8;

    game_global_pointer = read_game_global_pointer(GAME_EB6F518);
    if (game_global_pointer) {
        value_1 = AT(uint64, game_global_pointer, 32);
        value_2 = AT(uint32, game_global_pointer, 40);
        value_3 = 64;
        if ((uint16)value_2 < 0x40u)
            value_3 = value_2;
        value_4 = value_3;
    } else {
        value_1 = 0;
        value_4 = 0;
    }
    if (!(uint32)is_valid_pointer(value_1))
        return 0;
    result = 0;
    value_5 = 0;
    value_6 = (uint32)(16 * value_4) + 16LL;
    while (1) {
        value_7 = value_5 + 16;
        if (value_6 == value_5 + 16)
            break;
        value_8 = AT(uint32, value_1, value_5) == arg_1;
        value_5 += 16;
        if (value_8) {
            value_9 = *(uint64 *)(value_1 + value_7 - 8);
            value_10 = 0;
            value_11 = value_9 + 24;
            if ((uint32)is_valid_pointer(value_9))
                value_10 = AT(uint64, value_9, 24);
            else
                value_11 = 0;
            if ((uint32)is_valid_pointer(value_10) && (arg_1 != 29649618 || value_10 == GAME_A4C4628)) {
                result = 0;
                if (AT(uint8, value_9, 58) >= 2u)
                    return value_11;
                return result;
            }
            return 0;
        }
    }
    return result;
}

// Returns the object's field at 80 when below 1024, else zero.
int64 get_valid_small_index(int64 entity_weapon_object) {
    uint32 value_1;
    int64 result;

    value_1 = AT(uint32, entity_weapon_object, 80);
    result = 0;
    if (value_1 < 0x400)
        return value_1;
    return result;
}

// Probably: asks a boolean native about an entity.
int64 is_entity_native_flag_set(int64 entity_pool_handle) {
    int128 buffer_1[2];

    get_entity_script_handle(entity_pool_handle, buffer_1);
    return call_native_int(NATIVE_IS_FLASHLIGHT_ON_WEAPON_OBJECT, buffer_1, 2, 0, 0, 0) & 1;
}

// Returns the value a lookup writes for an entity, or zero.
int64 get_entity_sync_value(int64 arg_1) {
    int64 result;
    uint32 value_1;

    value_1 = 0;
    result = is_live_vehicle_pointer(arg_1, &value_1);
    if ((uint32)result)
        return value_1;
    return result;
}

// Checks that the flag bits of an object mark it as live.
int64 is_object_flag_live(int64 pool_object_slot) {
    return (AT(uint32, pool_object_slot, 32) & 0x29) == 1;
}

// Probably: calls a game function on an object when not null.
int64 call_game_if_object(int64 arg_1) {
    if (arg_1)
        return game_6C8510(arg_1, 1, 0);
    else
        return 0;
}

// Checks an entity is a ped or a vehicle.
int64 is_ped_or_vehicle(int64 entity) {
    if (!entity)
        return 0;
    if (AT(uint8, entity, 48) == 3)
        return is_ped_safe_to_use(entity);
    return is_entity_vehicle(entity);
}

// Calls a function for every pool entity within a radius.
void for_entities_near_point(float *pointer_1, uint32 *pointer_2, void (*pointer_3)(int64, int64, int64), int64 arg_1, float amount_1) {
    int64 game_global_pointer, value_1, game_global_pointer_2, value_5, archetype, value_6, value_8;
    uint32 value_2, value_4;
    int value_3;
    float squared_distance_to_entity, amount_2;
    float entity_position[3];
    float *pointer_4;
    void (*value_7)(int64, int64, int64);

    pointer_4 = pointer_1;
    value_6 = arg_1;
    value_7 = pointer_3;
    amount_2 = amount_1;
    game_global_pointer = read_game_global_pointer(GAME_EB99520);
    if (game_global_pointer) {
        value_1 = AT(uint64, game_global_pointer, 32);
        game_global_pointer_2 = game_global_pointer;
        if (value_1) {
            value_2 = AT(uint32, game_global_pointer, 12);
            if (value_2 - 0x8000 >= 0xFFFF8001) {
                value_8 = AT(uint64, game_global_pointer, 32);
                value_3 = (value_2 >> 3) + 1;
                amount_2 = amount_2 * amount_2;
                while (value_3-- != 0) {
                    value_4 = *pointer_2 % value_2;
                    ++*pointer_2;
                    if ((~*(uint32 *)(value_1 + 4LL * value_4) & 0x1FFFF) == 0) {
                        value_5 = *(uint64 *)game_global_pointer_2 + value_4 * (uint64)AT(uint32, game_global_pointer_2, 8);
                        if (AT(uint8, value_5, 48) == 4) {
                            if (AT(uint64, value_5, 32)) {
                                squared_distance_to_entity = get_squared_distance_to_entity(
                                    *(uint64 *)game_global_pointer_2 + value_4 * (uint64)AT(uint32, game_global_pointer_2, 8), pointer_4,
                                    entity_position);
                                value_1 = value_8;
                                if (squared_distance_to_entity <= amount_2) {
                                    archetype = find_archetype_by_name(value_5);
                                    value_1 = value_8;
                                    if (archetype) {
                                        value_7(value_5, archetype, value_6);
                                        value_1 = value_8;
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

// Deletes an entity unless it is the player, and clears the handle.
int64 delete_spawned_entity(uint128 *pointer_1) {
    int64 result, value_1;

    result = get_entity_from_handle(pointer_1);
    if (result) {
        value_1 = result;
        if (AT(uint8, result, 48) == 3) {
            result = read_game_global_pointer(GAME_E0DBCB0);
            if (value_1 != result)
                result = remove_entity_from_world(value_1);
        }
    }
    *pointer_1 = 0u;
    return result;
}

// Probably: returns a sub object only if it points back to the entity.
int64 get_entity_owned_controller(int64 arg_1) {
    int64 value_1, value_2, result;

    if (arg_1)
        value_1 = game_7975A0(AT(uint32, arg_1, 156));
    else
        value_1 = 0;
    if ((uint32)is_valid_pointer(value_1))
        value_2 = AT(uint64, value_1, 7944);
    else
        value_2 = 0;
    if (!(uint32)is_valid_pointer(value_2))
        return 0;
    result = 0;
    if (AT(uint64, value_2, 832) == arg_1)
        return value_2;
    return result;
}

// Probably: returns true for invalid entities, two stored handles, or ones found in a per-entity list.
int64 is_entity_excluded_from_effects(int64 entity) {
    if (!is_entity_type_state_three(entity) || entity == get_entity_from_handle(&current_vehicle_handle) ||
        entity == get_entity_from_handle(&previous_vehicle_handle))
        return 1;
    else
        return is_entity_in_attached_list(entity);
}

// Probably: searches up to 16 records of the entity's related list for the entity itself.
int64 is_entity_in_attached_list(int64 arg_1) {
    int64 value_1;
    uint32 value_2;
    uint64 value_3;
    bool picture_shared_block;

    value_1 = 6;
    value_2 = 0;
    value_3 = 0;
    while ((int64)value_3 < *((int *)get_picture_shared_block() + 2) && value_3 <= 0xF) {
        ++value_3;
        picture_shared_block = get_picture_shared_block()[value_1] == arg_1;
        value_1 += 5;
        if (picture_shared_block)
            return 1;
    }
    return value_2;
}

// Reads the entity's type byte from the pool's flag array.
char get_entity_population_type(int64 arg_1) {
    int64 game_global_pointer;

    game_global_pointer = read_game_global_pointer(GAME_B4F6398);
    if (game_global_pointer)
        return *(uint8 *)(game_global_pointer + (AT(uint32, arg_1, 156) & 0x1FFFF));
    else
        return 0;
}

// Looks a pointer up in a game table and checks that its slot is still in use.
int64 is_game_object_alive(int64 arg_1) {
    int64 result;
    int64 value_1, value_2, value_3;
    int value_4, value_6;
    uint32 value_5;

    result = 0;
    if ((game_blocking_state_flags & 0x1C) == 0) {
        value_1 = (*(uint64 *)GAME_EB92428);
        if ((*(uint64 *)GAME_EB923E8) != 0 && (*(uint64 *)GAME_EB92408) != 0 && (*(uint64 *)GAME_EB92428) != 0 &&
            (*(uint64 *)GAME_EB923F0) != 0 && (*(uint64 *)GAME_EB923F4) < 0x100001u) {
            value_2 = (*(uint64 *)GAME_EB923F4) + 1LL;
            while (--value_2) {
                value_3 = value_1;
                value_1 += 16;
                if (*(uint64 *)value_3 == arg_1) {
                    value_4 = AT(uint32, value_3, 8);
                    value_5 = value_4 & 0x3FFFFF;
                    if ((value_4 & 0x3FFFFFu) < (*(uint64 *)GAME_EB923F4)) {
                        value_6 = *(uint8 *)((*(uint64 *)GAME_EB92408) + (value_5 >> 3));
                        if (_bittest(&value_6, value_4 & 7))
                            return *(uint64 *)((*(uint64 *)GAME_EB923F0) * (uint64)value_5 + (*(uint64 *)GAME_EB923E8)) != 0;
                    }
                    return result;
                }
            }
        }
    }
    return result;
}

// Checks an object's vtable and its stored id.
int64 is_matching_game_object(int64 arg_1, int arg_2) {
    int is_valid;
    int64 result;

    is_valid = is_valid_pointer(arg_1);
    result = 0;
    if (is_valid && (*(uint64 *)arg_1 == GAME_A7CCA20 || *(uint64 *)arg_1 == GAME_A7CC7E0))
        return AT(uint32, arg_1, 308) == arg_2;
    return result;
}

// ============================================================================
//  Data And Components
// ============================================================================

// Finds and validates the physics record of an entity.
int64 find_entity_physics_record(int64 entity, int arg_1) {
    int64 value_1, value_3;
    uint64 value_2;
    uint64 *pointer_1;

    value_1 = game_18563B0(arg_1);
    pointer_1 = (uint64 *)game_4113B0(arg_1);
    if (!(uint32)is_valid_pointer(value_1))
        return 0;
    if (!(uint32)is_valid_pointer(pointer_1))
        return 0;
    value_2 = AT(uint64, value_1, 8) & 0xFFFFFFFFFFFFFFF0LL;
    if (value_2 != entity)
        return 0;
    if ((pointer_1[1] & 0xFFFFFFFFFFFFFFF0LL) != value_2)
        return 0;
    if (AT(float, value_1, 60) > 0.0)
        return 0;
    value_3 = pointer_1[266];
    if (!(uint32)is_valid_pointer(value_3) || value_3 != AT(uint64, entity, 56) || !(uint32)is_valid_pointer(pointer_1[290]))
        return 0;
    if (!(uint32)is_valid_pointer(pointer_1[291]))
        return 0;
    return value_1;
}

// Puts the original function table back on a resized entity.
void restore_entity_vtable(uint64 *entity, int64 arg_1, int64 arg_2, int64 arg_3, int arg_4) {
    if (entity && (uint64 *)get_entity_from_handle((uint64 *)arg_1) == entity && *entity == arg_2) {
        *entity = arg_3;
        if (!arg_4)
            set_matrix_scale(entity, 1.0);
    }
}

// Returns the component of an entity with a given function table.
uint64 *find_entity_component_by_type(int64 entity, int arg_1) {
    int64 value_1, value_2, value_4, i;
    uint32 value_3;
    uint64 *result;

    if (!entity || AT(uint8, entity, 48) != 2)
        return 0;
    value_1 = game_A5A6C0(AT(uint32, entity, 156));
    if (value_1) {
        value_2 = AT(uint64, value_1, 40);
        value_3 = AT(uint32, value_1, 36);
        if (value_2 != 0 && value_3 < 0x41) {
            value_4 = value_3;
            for (i = 0; value_4 != i; ++i) {
                result = *(uint64 **)(value_2 + 8 * i);
                if (result && *result == arg_1)
                    return result;
            }
        }
    }
    return 0;
}

// Checks whether an entity's list holds a given component.
int64 has_entity_component(int64 entity, int64 arg_1) {
    uint32 value_1, value_5;
    int64 value_2, value_3, value_4, value_6;

    value_1 = 0;
    if (entity) {
        if (AT(uint8, entity, 48) == 2) {
            value_2 = game_A5A6C0(AT(uint32, entity, 156));
            if (value_2) {
                value_3 = AT(uint64, value_2, 88);
                if (value_3) {
                    value_4 = AT(uint64, value_3, 24);
                    value_5 = AT(uint32, value_3, 20);
                    if (value_4 != 0 && value_5 < 0x41) {
                        value_1 = 0;
                        value_6 = 0;
                        while (value_5 != value_6) {
                            if (*(uint64 *)(value_4 + 8 * value_6++) == arg_1)
                                return 1;
                        }
                    }
                }
            }
        }
    }
    return value_1;
}

// Probably: reads a byte for a key from two game hash tables.
char get_player_info_byte(int arg_1) {
    int64 game_global_pointer, value_3, value_5;
    uint16 value_1, value_7;
    uint64 value_2, value_4;
    int value_6;
    char result;
    uint64 *pointer_1;

    game_global_pointer = read_game_global_pointer(GAME_B570508);
    value_1 = 300;
    pointer_1 = (uint64 *)(game_global_pointer + 8);
    if ((*(uint64 *)GAME_B570510) < 0x12Cu)
        value_1 = (*(uint64 *)GAME_B570510);
    value_2 = 0;
    value_3 = 0;
    value_4 = value_1;
    value_5 = 0;
    while (game_global_pointer && value_2 < value_4) {
        value_6 = *((uint32 *)pointer_1 - 2);
        if (value_6 == arg_1) {
            value_3 = *pointer_1;
        } else if (value_6 == 1862763509) {
            value_5 = *pointer_1;
        }
        ++value_2;
        pointer_1 += 2;
    }
    result = 0;
    if (value_5) {
        if (value_3) {
            value_7 = AT(uint16, value_5, 326);
            if (value_7 <= 0x12Bu)
                return *(uint8 *)(value_3 + value_7 + 20);
        }
    }
    return result;
}

// Tells whether an entity carries the extension of a given type.
int64 has_entity_component_bit(int64 ped) {
    int64 result;
    int value_1;

    result = 0;
    if ((*(uint64 *)GAME_E0ECD34) <= 0x3DuLL) {
        value_1 = *(uint32 *)(ped + 4LL * (((*(uint64 *)GAME_E0ECD34) >> 5) & 1) + 24);
        if (_bittest(&value_1, (*(uint64 *)GAME_E0ECD34)))
            return AT(uint64, ped, 16) != 0;
    }
    return result;
}

// Walks an entity's extension list for the wanted type.
int64 find_entity_component(int64 entity) {
    int64 value_1;
    int64 *pointer_1;

    if (has_entity_component_bit(entity))
        pointer_1 = *(int64 **)(entity + 16);
    else
        pointer_1 = 0;
    value_1 = 0;
    while (pointer_1) {
        if ((*(uint32(**)(int64))(*(uint64 *)*pointer_1 + 16LL))(*pointer_1) == (*(uint64 *)GAME_E0ECD34))
            return *pointer_1;
        pointer_1 = (int64 *)pointer_1[1];
    }
    return value_1;
}

// Probably: reads one of 14 bytes from three places of a big structure.
int64 get_weather_table_byte(int64 arg_1, uint32 helper_setting_index) {
    int64 result;

    if (arg_1 == 0 || helper_setting_index >= 0xE) {
        LOW8(result) = 0;
    } else if (helper_setting_index > 2) {
        if (helper_setting_index > 8)
            LOW8(result) = *(uint8 *)(arg_1 + helper_setting_index + 601107);
        else
            LOW8(result) = *(uint8 *)(arg_1 + helper_setting_index + 48445);
    } else {
        LOW8(result) = *(uint8 *)(arg_1 + helper_setting_index + 13);
    }
    return (uint8)result;
}

// Finds a hash in a game table and returns its index below 64.
int64 find_name_index_in_table(int64 arg_1, uint32 arg_2, int arg_3) {
    int64 result, value_1, value_2, i;
    uint32 value_3;

    result = -1;
    if (arg_1) {
        value_1 = 256;
        if (arg_2 < 0x100)
            value_1 = arg_2;
        value_2 = 0;
    LABEL_5:
        if (value_2 != value_1) {
            for (i = 2;; ++i) {
                if (i == 18) {
                    ++value_2;
                    arg_1 += 144;
                    goto LABEL_5;
                }
                if (*(char *)(arg_1 + i - 2) >= 0 && *(uint32 *)(arg_1 + 8 * i) == arg_3)
                    break;
            }
            value_3 = *(uint32 *)(arg_1 + 8 * i + 4);
            result = -1;
            if (value_3 < 0x40)
                return value_3;
        }
    }
    return result;
}

// Searches a hashed game map for one key and tag.
int64 find_tagged_entry_in_map(uint32 *pointer_1, int64 *pointer_2, uint32 arg_1, uint32 arg_2, uint32 *pointer_3) {
    uint32 value_1, value_6, value_11;
    int64 value_2, value_3, value_4, result, value_8, value_9, i;
    int value_5, value_7;
    char value_10;

    value_1 = *pointer_1;
    value_2 = *pointer_2;
    if (!*pointer_1)
        return 0;
    value_11 = value_1 - 1;
    if (((value_1 - 1) & value_1) != 0 || value_1 >= 0x10001 || !(uint32)is_valid_pointer(value_2)) {
        *pointer_3 = 1;
        return 0;
    }
    value_3 = arg_1;
    value_4 = arg_2;
    result = 0;
    value_5 = 0;
    value_6 = value_11 & 0xBED83B;
    while (value_5 != value_1) {
        value_7 = 0;
        value_8 = value_2 + value_3 * value_6;
        value_9 = 16;
        for (i = 0; i != 16; ++i) {
            value_10 = AT(uint8, value_8, i);
            if (value_10 == 3 && AT(uint32, value_8, value_9) == 1600920963)
                return value_6 * value_3 + value_9 + value_2;
            value_9 += value_4;
            value_7 |= __OFSUB__(-value_10, 1);
        }
        if (value_7)
            return result;
        value_6 = value_11 & (value_6 + 1);
        ++value_5;
    }
    return result;
}

// Probably: reads one integer from a game global through a game function.
int64 read_game_frame_id(void) {
    int64 value_1;

    value_1 = 0;
    game_13E73A0(&value_1, GAME_DB44780);
    return value_1;
}

// Looks up one component's data for an entity in the game's component tables.
int64 get_entity_component_data(int64 recorded_vehicle, uint32 arg_1) {
    uint32 value_1, value_3, value_4;
    int64 value_2, pointer_safely, pointer_safely_2, value_5, value_6, result;
    int is_valid;

    value_1 = AT(uint32, recorded_vehicle, 156);
    value_2 = 568LL * ((value_1 >> 17) & 0x1F);
    pointer_safely = read_pointer_safely(value_2 + GAME_EB6F710);
    pointer_safely_2 = read_pointer_safely(value_2 + GAME_EB6F720);
    value_3 = AT(uint32, value_2, GAME_EB6F704);
    if (!value_3)
        return 0;
    value_4 = *(uint8 *)(568LL * ((value_1 >> 17) & 0x1F) + GAME_EB6F6F0 + arg_1);
    if (value_4 == 255)
        return 0;
    if (value_3 <= value_4 || pointer_safely == 0 || pointer_safely_2 == 0)
        return 0;
    value_5 = *(uint16 *)(pointer_safely + 2LL * (value_4 + (value_1 & 0x1FFFF) * value_3));
    if (value_5 == 0xFFFF)
        return 0;
    value_6 = *(uint64 *)(pointer_safely_2 + 16 * value_4) + *(uint64 *)(pointer_safely_2 + 16 * value_4 + 8) * value_5;
    is_valid = is_valid_pointer(value_6);
    result = 0;
    if (is_valid)
        return value_6;
    return result;
}

// Returns the pointer at offset 336 of an entity's component 77.
int64 get_component_item_list(int64 recorded_vehicle) {
    int64 entity_component_data;

    entity_component_data = get_entity_component_data(recorded_vehicle, 0x4Du);
    if (entity_component_data)
        return read_pointer_safely(entity_component_data + 336);
    else
        return 0;
}

// Fills a struct with the pointers and count of an entity's component 97.
int64 read_item_component_info(int64 text, int64 recorded_vehicle) {
    int64 entity_component_data, pointer_safely, pointer_safely_2, pointer_safely_3, pointer_safely_4, pointer_safely_5, pointer_safely_6,
        pointer_safely_7, pointer_safely_8, result;
    int64 *pointer_safely_9;

    entity_component_data = get_entity_component_data(recorded_vehicle, 0x61u);
    if (!entity_component_data || (pointer_safely = read_pointer_safely(entity_component_data + 24)) == 0) {
        pointer_safely_7 = 0;
        *(uint128 *)text = 0u;
        AT(uint64, text, 16) = 0;
        goto LABEL_7;
    }
    pointer_safely_2 = pointer_safely;
    pointer_safely_3 = pointer_safely;
    pointer_safely_4 = read_pointer_safely(pointer_safely + 352);
    pointer_safely_5 = read_pointer_safely(pointer_safely_2 + 408);
    pointer_safely_6 = pointer_safely_5;
    *(uint64 *)text = pointer_safely_3;
    if (pointer_safely_5) {
        pointer_safely_7 = read_pointer_safely(pointer_safely_5 + 32);
        AT(uint64, text, 8) = pointer_safely_7;
        if (!pointer_safely_4) {
            AT(uint64, text, 16) = 0;
            goto LABEL_13;
        }
        pointer_safely_8 = pointer_safely_6;
        pointer_safely_9 = (int64 *)(text + 16);
        goto LABEL_10;
    }
    AT(uint64, text, 8) = 0;
    pointer_safely_8 = 0;
    if (pointer_safely_4) {
        pointer_safely_9 = (int64 *)(text + 16);
        pointer_safely_7 = 0;
    LABEL_10:
        *pointer_safely_9 = read_pointer_safely(pointer_safely_4 + 384);
        if (pointer_safely_6) {
            pointer_safely_6 = pointer_safely_8;
        LABEL_13:
            LOW32(pointer_safely_8) = AT(int16, pointer_safely_6, 52);
            goto LABEL_14;
        }
    LABEL_7:
        LOW32(pointer_safely_8) = 0;
        goto LABEL_14;
    }
    AT(uint64, text, 16) = 0;
    pointer_safely_7 = 0;
LABEL_14:
    AT(uint32, text, 28) = 0;
    result = text;
    if ((uint32)(pointer_safely_8 - 1) >= 0x100)
        LOW32(pointer_safely_8) = 0;
    if (!pointer_safely_7)
        LOW32(pointer_safely_8) = 0;
    AT(uint32, text, 24) = pointer_safely_8;
    return result;
}

// Returns a pointer from an entity's component 18 when it is in use.
int64 get_component_state_pointer(int64 recorded_vehicle) {
    int64 entity_extension;

    entity_extension = get_entity_extension(recorded_vehicle, 0x12u);
    if (entity_extension && AT(uint32, entity_extension, 196))
        return read_pointer_safely(entity_extension + 200);
    else
        return 0;
}

// Reads one 32-bit entry from an array inside component data.
int64 read_indexed_component_value(int64 entity_component_data, uint32 arg_1, int arg_2) {
    uint32 value_1;
    int64 pointer_safely;

    value_1 = 0;
    if (entity_component_data) {
        pointer_safely = read_pointer_safely(arg_1 + entity_component_data);
        if (pointer_safely)
            return *(uint32 *)(pointer_safely + 4LL * arg_2);
    }
    return value_1;
}

// Returns a float field when it is positive and below a million.
uint128 get_sane_component_float(int64 arg_1) {
    return *(uint128 *)&PUT_DOWN(v_cmpltss((Vec128)0, (Vec128)AT(uint32, arg_1, 16))) &
           *(uint128 *)&PUT_DOWN(v_cmpltss((Vec128)AT(uint32, arg_1, 16), (Vec128)0x49742400u)) & AT(uint32, arg_1, 16);
}

// Follows validated pointers to the hash of an item's selected entry.
int64 get_item_definition_hash(int64 pointer_safely) {
    int64 pointer_safely_2, pointer_safely_3, pointer_safely_4, pointer_safely_5, pointer_safely_6, pointer_safely_7;
    uint32 value_1, value_2;
    char value_3;

    pointer_safely_2 = read_pointer_safely(pointer_safely);
    value_1 = 0;
    if (pointer_safely_2) {
        pointer_safely_3 = pointer_safely_2;
        pointer_safely_4 = read_pointer_safely(pointer_safely + 8);
        pointer_safely_5 = read_pointer_safely(pointer_safely_3 + 8);
        if (!pointer_safely_4) {
            pointer_safely_6 = read_pointer_safely(pointer_safely_3 + 16);
            pointer_safely_4 = pointer_safely_6 + 8;
            if (!pointer_safely_6)
                pointer_safely_4 = 0;
        }
        value_2 = 0;
        if (pointer_safely_5)
            pointer_safely_7 = read_pointer_safely(pointer_safely_5 + 48);
        else
            pointer_safely_7 = 0;
        if (pointer_safely_4) {
            value_2 = AT(uint32, pointer_safely_4, 4);
            value_3 = 1;
        } else {
            value_3 = 0;
        }
    } else {
        value_3 = 0;
        pointer_safely_7 = 0;
        value_2 = 0;
    }
    if (value_3 && pointer_safely_7 && value_2 <= 0xFF)
        return *(uint32 *)(pointer_safely_7 + 24LL * value_2);
    return value_1;
}

// Checks whether entry N of a list is 0xFFFF.
int64 is_item_entry_empty(int64 text, int arg_1) {
    int64 value_1;

    value_1 = AT(uint64, text, 16);
    return value_1 && *(uint16 *)(value_1 + 2LL * arg_1) == 0xFFFF;
}

// Checks whether an entity has a particular component.
int64 has_vehicle_component(int64 radio_station_list) {
    return get_entity_component_checked(GAME_6865F0, radio_station_list) != 0;
}

// Probably: binary searches a built-in table of 1609 entries for a hash.
char *find_hash_table_entry(uint32 arg_1) {
    int value_1, value_2;
    int64 value_3;
    uint32 value_4;
    char *result;

    result = 0;
    value_1 = 1608;
    value_2 = 0;
    while (value_2 <= value_1) {
        value_3 = (uint32)(value_2 + value_1) >> 1;
        value_4 = data_273090[3 * value_3];
        if (value_4 == arg_1)
            return (char *)&data_273090[3 * value_3];
        if (value_4 < arg_1)
            value_2 = value_3 + 1;
        else
            value_1 = value_3 - 1;
    }
    return result;
}

// Looks up a key in one of the game's grouped hash maps.
uint64 *find_in_game_hash_map(int64 arg_1, int64 hash_change_key_2, uint32 arg_2, int arg_3) {
    uint32 value_1, value_4, value_7;
    int value_2, value_5, i, value_8, value_11, value_12, value_14;
    bool value_3;
    int64 value_6, value_9, value_10, value_13, value_15;
    uint64 *result;

    value_1 = *(uint32 *)arg_1;
    value_13 = AT(uint64, arg_1, 8);
    value_2 = *(uint32 *)arg_1 - 1;
    value_3 = *(uint32 *)arg_1 != 0;
    if ((value_3 & (uint8)is_valid_pointer(value_13)) == 1 && (value_1 & (value_1 - 1)) == 0 && value_1 < 0x10001) {
        value_4 = (uint32)hash_change_key_2 >> 7;
        value_5 = hash_change_key_2 & 0x7F;
        value_6 = arg_2;
        value_15 = 16 * arg_2 + 16;
        for (i = 0; i != value_1; i = value_14 + 1) {
            value_7 = value_2 & value_4;
            value_14 = i;
            value_8 = 0;
            value_9 = 0;
            value_10 = value_13 + value_15 * value_7;
            result = (uint64 *)(value_10 + 16);
            while (value_9 != 16) {
                value_11 = AT(uint8, value_10, value_9);
                value_12 = 0;
                if (value_5 == value_11) {
                    if (arg_3) {
                        if (*result == hash_change_key_2)
                            return result;
                    } else if (*(uint32 *)result == (uint32)hash_change_key_2) {
                        return result;
                    }
                }
                LOW8(value_12) = value_11 == 128;
                ++value_9;
                result = (uint64 *)((char *)result + value_6);
                value_8 |= value_12;
            }
            if (value_8)
                break;
            value_4 = value_7 + 1;
        }
    }
    return 0;
}

// Probably: returns a record's resource only when no other record shares it.
int64 get_unshared_record_resource(int64 arg_1, uint32 arg_2, uint32 arg_3, uint32 arg_4) {
    int64 result, value_1, value_2, value_3, value_4, value_5, value_6;
    uint64 i;
    uint64 *pointer_1;

    if (arg_4 - 97 < 0x18F)
        return 0;
    if (arg_1 == 0 || arg_2 >= 0x41 || arg_3 >= arg_2)
        return 0;
    value_1 = arg_3;
    value_2 = 576LL * arg_3;
    if (AT(uint32, arg_1, value_2) != 194566570)
        return 0;
    value_3 = arg_1 + value_2;
    value_4 = arg_4;
    if (*(uint16 *)(value_3 + arg_4 + 8) != 1)
        return 0;
    value_5 = AT(uint64, value_3, arg_4);
    if (!(uint32)is_valid_pointer(value_5))
        return 0;
    pointer_1 = (uint64 *)(value_4 + arg_1);
    for (i = 0; arg_2 != i && (value_1 == i || *pointer_1 != value_5); ++i)
        pointer_1 += 72;
    value_6 = value_5 + 16;
    result = 0;
    if (i >= arg_2)
        return value_6;
    return result;
}

// Searches a game array for a typed object with a given hash.
int64 find_data_object_by_hash(int arg_1) {
    uint16 value_1;
    int64 i, result;

    if ((*(uint64 *)GAME_C97EE48)) {
        value_1 = 4096;
        if ((*(uint64 *)GAME_C97EE50) < 0x1000u)
            value_1 = (*(uint64 *)GAME_C97EE50);
        for (i = 0; value_1 != i; ++i) {
            result = *(uint64 *)((*(uint64 *)GAME_C97EE48) + 8 * i);
            if (result && *(uint64 *)result == GAME_A6B3160 && AT(uint32, result, 8) == arg_1)
                return result;
        }
    }
    return 0;
}

// Looks a hash up in a game hash table and returns one 136 byte record.
int64 find_hashed_record_entry(uint32 arg_1, uint32 arg_2, int64 arg_3) {
    int64 value_1, value_2, value_5, value_8, value_9, value_10, value_11, value_12;
    uint32 value_3, value_4, i, value_6, value_7;
    uint8 is_valid;
    uint32 *pointer_1;
    uint32 *pointer_2;

    value_1 = (*(uint64 *)GAME_DC2F590);
    value_2 = (*(uint64 *)GAME_DC2F5A0);
    value_3 = (*(uint64 *)GAME_DC2F5A8);
    value_4 = (*(uint64 *)GAME_DC2F55C);
    value_12 = (*(uint64 *)GAME_DC2F550);
    if (!(uint32)is_valid_pointer((*(uint64 *)GAME_DC2F550)) || !(uint32)is_valid_pointer(value_1))
        return 0;
    is_valid = is_valid_pointer(value_2);
    value_5 = 0;
    if ((is_valid & (value_3 != 0)) == 1) {
        pointer_1 = (uint32 *)(value_2 + 4LL * (arg_1 % value_3));
        for (i = 0;; ++i) {
            value_6 = *pointer_1;
            if (value_6 >= value_4 || i > 0x3F)
                break;
            pointer_2 = (uint32 *)(value_1 + 12 * value_6);
            if (*pointer_2 == arg_1) {
                value_7 = pointer_2[1];
                if (value_7 >= value_4)
                    return 0;
                value_8 = 56 * value_7;
                if ((*(uint32 *)(value_12 + value_8 + 32) & 0xFFFFFFFB) != 1)
                    return 0;
                value_9 = AT(uint64, value_12, value_8);
                if (!(uint32)is_valid_pointer(value_9))
                    return 0;
                if (arg_2 >= AT(uint32, value_9, 40))
                    return 0;
                value_10 = AT(uint64, value_9, 48);
                if (!(uint32)is_valid_pointer(value_10))
                    return 0;
                value_5 = 0;
                value_11 = 136LL * arg_2;
                if (*(uint64 *)(value_10 + value_11 + 16) == arg_3)
                    return value_10 + value_11;
                return value_5;
            }
            pointer_1 = pointer_2 + 2;
        }
    }
    return value_5;
}

// Returns the first entry of type 9 in an object's list.
int64 find_component_of_type_nine(int64 arg_1) {
    int64 value_1, value_2, value_4, i, value_5;
    uint32 value_3;

    value_1 = AT(uint64, arg_1, 40);
    if ((uint32)is_valid_pointer(value_1)) {
        if ((AT(uint8, value_1, 45) & 1) != 0) {
            value_2 = AT(uint64, value_1, 32);
            if ((uint32)is_valid_pointer(value_2)) {
                value_3 = AT(uint32, value_1, 28);
                value_4 = 64;
                if (value_3 < 0x40)
                    value_4 = value_3;
                for (i = 0; value_4 != i; ++i) {
                    value_5 = *(uint64 *)(value_2 + 8 * i);
                    if ((uint32)is_valid_pointer(value_5) && AT(uint32, value_5, 16) == 9)
                        return value_5;
                }
            }
        }
    }
    return 0;
}

// Looks up the object with one fixed hash.
int64 find_fixed_hash_object(void) {
    return find_pool_object_by_hash(731245150);
}

// Probably: walks a hash table a few entries per call, building active bit masks.
int64 update_entry_active_masks(int arg_1) {
    uint32 value_1;
    int64 value_2, result, value_3, value_4, value_5, value_7, value_8;
    int i, value_6;

    value_1 = (*(uint64 *)GAME_C759118);
    value_2 = (*(uint64 *)GAME_C759120);
    result = is_valid_pointer((*(uint64 *)GAME_C759120));
    if (((uint8)result & (value_1 != 0)) == 1) {
        result = value_1 - 1;
        if (((uint32)result & value_1) == 0 && value_1 < 0x201) {
            value_3 = long_2f47a0;
            for (i = game_objects_int_2f4798; arg_1-- != 0; game_objects_int_2f4798 = i) {
                value_4 = 0;
                value_5 = 40;
                value_6 = 0;
                value_7 = (uint32)result & i;
                value_8 = value_2 + 3344 * value_7;
                while (value_4 != 16) {
                    if (AT(char, value_8, value_4) >= 0 && (AT(uint32, value_8, value_5) & 1) != 0)
                        value_6 |= 1 << value_4;
                    ++value_4;
                    value_5 += 208;
                }
                ++i;
                *(uint16 *)(value_3 + 2 * value_7) = value_6;
            }
        }
    }
    return result;
}

// Returns the value from a game lookup, or zero.
int64 read_game_lookup_value(int64 arg_1) {
    uint32 value_1;
    uint32 *pointer_1;

    value_1 = 0;
    if ((uint32)arg_1)
        pointer_1 = (uint32 *)game_384E150(arg_1);
    else
        pointer_1 = 0;
    if ((uint32)is_valid_pointer(pointer_1))
        return *pointer_1;
    return value_1;
}

// Calls a component getter for the entity's handle and checks the pointer.
int64 get_ped_component(int64 (*pointer_1)(uint64), int64 arg_1) {
    int64 value_1, value_2;
    int is_valid;

    value_1 = pointer_1(AT(uint32, arg_1, 156));
    is_valid = is_valid_pointer(value_1);
    value_2 = 0;
    if (is_valid)
        return value_1;
    return value_2;
}

// Returns an entry's value when its type matches and it is not flagged.
int64 get_registry_entry_value(int64 arg_1, int arg_2) {
    int64 registry_entry;

    registry_entry = find_registry_entry_by_hash(arg_1);
    if (registry_entry && AT(uint32, registry_entry, 4) == arg_2 && !AT(uint64, registry_entry, 40))
        return AT(uint64, registry_entry, 8);
    else
        return 0;
}

// Binary searches a game table for a hash.
int64 find_registry_entry_by_hash(uint32 arg_1) {
    int64 game_global_pointer, result, value_4, value_6;
    uint32 value_1, value_2, value_3, value_5;
    int is_valid, is_valid_2;

    game_global_pointer = read_game_global_pointer(GAME_DB97188);
    value_1 = (*(uint64 *)GAME_DB97190);
    is_valid = is_valid_pointer(game_global_pointer);
    result = 0;
    if ((uint16)value_1 >= 0x2000u)
        value_1 = 0;
    if (!is_valid)
        value_1 = 0;
    value_2 = 0;
    while (value_2 < value_1) {
        value_3 = (value_2 + value_1) >> 1;
        value_4 = 4 * value_3;
        value_5 = *(uint32 *)(game_global_pointer + 4 * value_4);
        if (value_5 == arg_1) {
            value_6 = *(uint64 *)(game_global_pointer + 4 * value_4 + 8);
            is_valid_2 = is_valid_pointer(value_6);
            result = 0;
            if (is_valid_2)
                return value_6;
            return result;
        }
        if (value_5 < arg_1)
            value_2 = value_3 + 1;
        else
            value_1 = (value_2 + value_1) >> 1;
    }
    return result;
}

// Searches chained blocks for an entry with an id.
int64 find_parameter_entry(int64 arg_1, int arg_2) {
    int64 value_1, value_3, result, value_4;
    uint32 value_2;
    uint64 value_5;
    bool value_6;

    value_1 = AT(int16, arg_1, 162);
    value_2 = 0;
    value_3 = 0;
    if (value_1 >= 0)
        value_3 = 144 * value_1 + GAME_E17A408;
    while (value_3) {
        result = 0;
        if (value_2 > 0x1F)
            return result;
        value_4 = value_3 - 4;
        value_5 = 0;
        while ((int64)value_5 < AT(int, value_3, 128) && value_5 <= 0xF) {
            result = value_4 + 8;
            ++value_5;
            value_6 = AT(uint32, value_4, 4) == arg_2;
            value_4 += 8;
            if (value_6)
                return result;
        }
        value_3 = AT(uint64, value_3, 136);
        ++value_2;
    }
    return 0;
}

// ============================================================================
//  Native Thunks
// ============================================================================

// Thunk to the entity dead test.
int64 thunk_is_entity_dead(int64 ped) {
    return is_entity_type_state_three(ped);
}

// Thunk to getting an entity's handle.
int64 thunk_get_entity_handle(int64 arg_1, int64 text) {
    return get_entity_script_handle(arg_1, text);
}

// Thunk to getting a ped's vehicle.
int64 thunk_get_ped_vehicle(int64 arg_1) {
    return remove_entity_from_world(arg_1);
}

// Thunk to resolving an entity handle.
int64 thunk_get_entity_from_handle(int64 arg_1) {
    return get_entity_from_handle((uint64 *)arg_1);
}

// Thunk to the entity type test.
int64 thunk_is_entity_vehicle(int64 entity) {
    return is_entity_vehicle(entity);
}

// Probably: thunk to another helper.
int64 thunk_native_helper_one(int64 text) {
    return delete_entity_by_handle((int128 *)text);
}

// Probably: thunk to another helper.
int64 thunk_native_helper_two(int64 text) {
    return delete_entity_by_handle((int128 *)text);
}

// Thunk to the handle release helper.
int64 thunk_release_handle(int64 arg_1, int64 arg_2) {
    return request_model_asset(arg_1, arg_2);
}

// Probably: thunk to an entity value getter.
int64 thunk_entity_helper(int64 arg_1) {
    return get_entity_model_hash(arg_1);
}

// Thunk to the position getter.
int64 thunk_get_entity_position(int64 arg_1, int64 text) {
    return get_entity_coords_3d(arg_1, text);
}

// Thunk to resolving an entity handle.
int64 thunk_resolve_entity_handle(int64 arg_1) {
    return get_entity_from_handle((uint64 *)arg_1);
}

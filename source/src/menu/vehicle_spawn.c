// ============================================================================
//  Vehicle Spawn
//  Spawning vehicles: previews, streaming, spawn history and saved garage
//  cars.
//
//  In this file:
//    Spawning Vehicles                            10
//    Preview And Loading                          15
//    Vehicle History                              9
//    Saved Garage Cars                            8
//    Vehicle Lookup                               15
// ============================================================================

#include "functions.h"

// ============================================================================
//  Spawning Vehicles
// ============================================================================

// Probably: tells whether a spawn flag is set.
int64 is_vehicle_spawn_pending(void) {
    return is_garage_spawn_pending != 0;
}

// Checks the player sits in the new car and then removes the old one.
int64 confirm_vehicle_swap(int64 job_entity) {
    int64 result, entity, value_2, entity_2, value_3;
    int value_1, vehicle_seat_count_2;
    uint32 vehicle_seat_count, value_4;
    int128 wide_1;
    uint64 buffer_1[2];

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_3 = 0;
    result = get_entity_from_handle((uint64 *)job_entity);
    if (result) {
        value_1 = AT(uint32, result, 156) & 0x1FFFF;
        if (int_2ece30) {
            entity = get_entity_from_handle(&block_2ece18);
            wide_1 = 0u;
            get_ped_vehicle((int128 *)job_entity, buffer_1);
            if (entity && AT(uint8, entity, 48) == 2 && get_entity_from_handle(buffer_1) == entity &&
                (uint32)get_vehicle_seat_occupant(entity, 0, value_2) == value_1) {
                write_log_line("veh swap seated input %u warp %u", menu_frame_counter - int_2ece2c,
                               menu_frame_counter - vehicle_swap_warp_at);
            } else {
                result = (uint32)vehicle_swap_warp_at;
                if (entity && has_pending_seat_warp && seat_warp_vehicle == entity &&
                    (uint32)(menu_frame_counter - vehicle_swap_warp_at) < 0x20)
                    return result;
                write_log_line("veh swap unconfirmed warp %u", menu_frame_counter - vehicle_swap_warp_at);
            }
            int_2ece30 = 0;
        }
        result = previous_vehicle_handle | *((uint64 *)&previous_vehicle_handle + 1);
        if (previous_vehicle_handle == 0)
            return result;
        result = get_entity_from_handle(&previous_vehicle_handle);
        if (!result)
            goto LABEL_25;
        entity_2 = result;
        if (AT(uint8, result, 48) != 2)
            goto LABEL_25;
        if (!has_pending_seat_warp || seat_warp_vehicle != result) {
            vehicle_seat_count = get_vehicle_seat_count(result);
            vehicle_seat_count_2 = 16;
            if (vehicle_seat_count < 0x10)
                vehicle_seat_count_2 = vehicle_seat_count;
            value_4 = 0;
            while (vehicle_seat_count_2 != value_4) {
                result = get_vehicle_seat_occupant(entity_2, value_4++, value_3);
                if ((uint32)result == value_1)
                    return result;
            }
        LABEL_25:
            result = delete_entity_by_handle_15446a(&previous_vehicle_handle, job_entity);
            if ((uint32)result)
                return write_log_line("veh swap retired after %u", menu_frame_counter - vehicle_swap_warp_at);
        }
    }
    return result;
}

// Deletes the older spawned car and keeps the newer as previous.
int64 retire_previous_vehicle(int64 model_hash) {
    int64 result;

    result = delete_entity_by_handle_15446a(&current_vehicle_handle, model_hash);
    if (!(uint32)result) {
        previous_vehicle_handle = current_vehicle_handle;
        current_vehicle_handle = 0u;
    }
    return result;
}

// Keeps a short history of recent spawned vehicle handles.
int64 remember_spawned_vehicle(int64 arg_1) {
    int vehicle_history_index;
    int64 i;
    int64 *current_last_spawned_vehicle;

    if ((uint64)last_spawned_vehicle == arg_1)
        return 1;
    commit_pending_history();
    vehicle_history_index = find_vehicle_history_index(arg_1);
    if (vehicle_history_index >= 0) {
        current_last_spawned_vehicle = (int64 *)&last_spawned_vehicle;
        for (i = 2LL * (uint32)vehicle_history_index;; i += 2) {
            *(uint128 *)current_last_spawned_vehicle = *(uint128 *)&vehicle_history_list[i];
            if (i == 8)
                break;
            current_last_spawned_vehicle = &vehicle_history_list[i];
        }
        vehicle_history_last_slot = 0u;
        return 1;
    }
    return request_model_with_refcount((int64 *)&last_spawned_vehicle, arg_1);
}

// Returns 400 for certain models that must spawn in the air.
float get_spawn_extra_height(int64 arg_1, int arg_2) {
    float result;
    uint32 value_1;
    int64 i;

    result = 0.0;
    if (!arg_2 && vehicle_spawn_int_2ed164 && !is_ufo_active) {
        value_1 = -241;
        for (i = 0; i != 5232; i += 16) {
            if (*(uint64 *)((char *)&data_2668f0 + i) == arg_1) {
                result = 0.0;
                if (value_1 >= 0xFFFFFFE9)
                    return 400.0;
                return result;
            }
            ++value_1;
        }
    }
    return result;
}

// Probably: checks a distance under 2 for the normal spawn case.
int64 is_spawn_point_reached(int64 text) {
    int64 value_1;
    float spawn_extra_height;

    LOW32(value_1) = 0;
    if (AT(uint32, spawn_mod_data, 32)) {
        spawn_extra_height = get_spawn_extra_height(AT(uint64, spawn_mod_data, 48), AT(uint32, spawn_mod_data, 4));
        if (spawn_extra_height == 0.0) {
            get_entity_speed((int128 *)text);
            return spawn_extra_height < 2.0;
        }
    }
    return (uint32)value_1;
}

// Clears a byte in the game's model data for one model.
int64 clear_model_spawn_flag(int arg_1) {
    int64 game_global_pointer, value_3, value_4, result, i;
    uint32 value_1, value_2;
    uint8 *pointer_1;

    game_global_pointer = read_game_global_pointer(GAME_D036168);
    if ((uint32)is_valid_pointer(game_global_pointer) && (value_1 = AT(uint32, game_global_pointer, 12)) != 0) {
        value_2 = AT(uint32, game_global_pointer, 8);
        value_3 = AT(uint64, game_global_pointer, 32);
        value_4 = *(uint64 *)game_global_pointer;
    } else {
        value_3 = 0;
        value_1 = 0;
        value_2 = 0;
        value_4 = 0;
    }
    result = is_valid_pointer(value_4);
    if ((uint32)result) {
        result = is_valid_pointer(value_3);
        if (value_1 <= 0x400 && (uint32)result && value_2 >= 0xAC6) {
            result = value_2;
            pointer_1 = (uint8 *)(value_4 + 2757);
            for (i = 0; value_1 != i; ++i) {
                if ((~*(uint32 *)(value_3 + 4 * i) & 0x1FFFF) == 0 && *(uint32 *)(pointer_1 - 2757) == arg_1) {
                    if (*pointer_1 == 1)
                        *pointer_1 = 0;
                    return result;
                }
                pointer_1 += value_2;
            }
        }
    }
    return result;
}

// Stores a new car in an eight-slot list and unlocks it.
int64 remember_spawned_car_keys(uint64 *pointer_1) {
    int64 value_1;

    value_1 = vehicle_spawn_int_2ed168++ & 7;
    value_1 *= 24;
    *(uint64 *)&spawned_car_key_handles[value_1] = *pointer_1;
    *(uint64 *)&spawned_car_key_handles[value_1 + 8] = pointer_1[1];
    *(uint32 *)&spawned_car_key_handles[value_1 + 16] = menu_frame_counter;
    spawned_car_key_handles[value_1 + 20] = 0;
    return unlock_car_without_key(pointer_1, 0);
}

// Removes the key requirement and locks from a car.
int64 unlock_car_without_key(int64 *tracked_entity_slot, int64 arg_1) {
    int64 entity, result, value_1, value_2, value_4, value_5, value_6, value_7, value_8;
    int value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    entity = get_entity_from_handle(tracked_entity_slot);
    result = is_entity_vehicle(entity);
    if ((uint32)result) {
        value_3 = AT(uint32, entity, 156);
        value_4 = game_4029D0(value_3, arg_1, value_1, value_2);
        value_5 = game_68BDB0(value_3);
        value_6 = value_5;
        if (value_4)
            value_7 = AT(uint32, value_4, 3916);
        else
            value_7 = -1;
        value_8 = *tracked_entity_slot;
        if (value_5) {
            write_log_line("nokey %d: car %x lock %d keybits %x", (uint32)arg_1, value_8, value_7, AT(uint32, value_5, 16) & 0x83004);
            AT(uint8, value_6, 18) &= ~8u;
        } else {
            write_log_line("nokey %d: car %x lock %d keybits %x", (uint32)arg_1, value_8, value_7, 0xFFFFFFFFLL);
        }
        if (!is_car_unlock_disabled && !is_driving_ped_vehicle && !is_passenger_ride_active)
            call_native_int(NATIVE_SET_VEHICLE_DOORS_LOCKED, (int128 *)tracked_entity_slot, 3, 1, 0, 0);
        call_native_int(NATIVE_SET_VEHICLE_NEEDS_KEYS, (int128 *)tracked_entity_slot, 3, 0, 0, 0);
        return call_native_int(NATIVE_SET_VEHICLE_NEVER_UNLOCKS, (int128 *)tracked_entity_slot, 3, 0, 0, 0);
    }
    return result;
}

// Checks no pool entity's box covers the chosen spot.
int64 is_spawn_spot_clear(float *pointer_1, uint64 *pointer_2, int64 entity) {
    int64 game_global_pointer, result, value_1, value_3, value_4, value_5, value_6;
    int128 wide_1, wide_2;
    uint32 value_2;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    float buffer_1[12];

    game_global_pointer = read_game_global_pointer(GAME_DC27180);
    result = 1;
    if (game_global_pointer) {
        value_1 = AT(uint64, game_global_pointer, 32);
        value_6 = *(uint64 *)game_global_pointer;
        if (*(uint64 *)game_global_pointer != 0 && value_1 != 0) {
            LOW32(wide_1) = 0x7FFFFFFF;
            DWORD1(wide_1) = 0x7FFFFFFF;
            DWORD2(wide_1) = 0x7FFFFFFF;
            HIGH32(wide_1) = 0x7FFFFFFF;
            value_2 = AT(uint32, game_global_pointer, 12);
            value_3 = 1024;
            if (value_2 < 0x400)
                value_3 = value_2;
            value_4 = 0;
            wide_2 = wide_1;
            while (1) {
                if (value_3 == value_4)
                    return 1;
                if ((~*(uint32 *)(value_1 + 4 * value_4) & 0x1FFFF) == 0) {
                    value_5 = value_6 + value_4 * AT(uint32, game_global_pointer, 8);
                    if (value_5 != entity) {
                        get_entity_coords_2d(value_5, buffer_1);
                        vector_1 = (Vec128)(uint64)*pointer_2;
                        vector_2.m128_f32[0] = buffer_1[1] - pointer_1[1];
                        vector_2.m128_f32[1] = vector_2.m128_f32[0];
                        vector_2.m128_f32[2] = vector_2.m128_f32[0];
                        vector_2.m128_f32[3] = vector_2.m128_f32[0];
                        vector_3.m128_f32[0] = buffer_1[0] - *pointer_1;
                        vector_3.m128_f32[1] = vector_3.m128_f32[0];
                        vector_3.m128_f32[2] = vector_3.m128_f32[0];
                        vector_3.m128_f32[3] = vector_3.m128_f32[0];
                        vector_4.m128_i32[0] = HIGH32(*pointer_2);
                        *(uint64 *)((char *)vector_4.m128_u64 + 4) = JOIN64(vector_1.m128_u32[3], vector_4.m128_u32[0]);
                        vector_4.m128_i32[3] = vector_1.m128_i32[3];
                        vector_5 = vector_4;
                        vector_5.m128_i32[1] = vector_1.m128_i32[0] ^ 0x80000000;
                        vector_6 = v_mulps(vector_2, vector_5);
                        vector_7 = v_cmpltps((Vec128)(*(uint128 *)&PUT_DOWN(v_fmadd213ps(vector_3, vector_1, vector_6)) & wide_2),
                                             (Vec128)vehicle_spawn_block_2417f0);
                        if (v_testpdc((Vec128)v_shufps(vector_7, vector_7, 80), (Vec128)v_pcmpeqd((Vec128)vector_6, (Vec128)vector_6)))
                            break;
                    }
                }
                ++value_4;
            }
            return 0;
        }
    }
    return result;
}

// ============================================================================
//  Preview And Loading
// ============================================================================

// Probably: releases every model in a held request list and empties it.
int64 release_held_model_requests(void) {
    int64 i, result;

    for (i = 0; i < HIGH_INT32(held_model_requests[0]); ++i)
        request_model_asset(held_model_requests[i + 2], 0);
    result = 0xFFFFFFFFLL;
    held_model_requests[0] = 0xFFFFFFFFLL;
    return result;
}

extern Vec256 ymmword_2DEA50;

// Prepares the highlighted vehicle ahead of spawning and releases it when unused.
int64 prepare_vehicle_spawn_preview(int arg_1) {
    int value_1, current_ped_model_picker_choice, current_prepared_vehicle_index, is_valid, is_valid_2, is_entity_vehicle_2,
        current_vehicle_upgrade_target, value_14, current_ped_model_picker_choice_2, current_prepared_vehicle_index_2;
    uint32 value_2, value_9, prepared_vehicle_age, value_10, value_12, prepared_vehicle_age_2, value_13, value_16;
    int64 game_global_pointer, value_3, value_4, value_5, value_6, value_7, i, value_8, entity, entity_2, value_11, game_global_pointer_2,
        current_spawned_vehicle_setup_state, value_15;
    int128 current_spawned_vehicle_handle;

    if (!HIGH32(vehicle_prepare_stage))
        goto LABEL_68;
    value_2 = menu_frame_counter - int_2dea10;
    current_ped_model_picker_choice = ped_model_picker_choice;
    current_prepared_vehicle_index = prepared_vehicle_index;
    LOW8(value_1) = ped_model_picker_choice == prepared_vehicle_index;
    if (ped_model_picker_choice == prepared_vehicle_index && !HIGH32(prepared_vehicle_created_time))
        HIGH32(prepared_vehicle_created_time) = menu_frame_counter;
    if (arg_1 || !(uint32)can_prepare_vehicle_now() || prepared_with_spawn_option != (is_vehicle_preparation_allowed != 0) ||
        current_ped_model_picker_choice != current_prepared_vehicle_index &&
            (ped_model_picker_choice >= 0 || get_highlighted_vehicle_hash() != prepared_vehicle_hash ||
             (uint32)get_highlighted_vehicle_index() != prepared_vehicle_index)) {
        goto LABEL_6;
    }
    value_9 = 1800;
    if (!is_frame_rate_high)
        value_9 = 900;
    if (value_2 > value_9)
        goto LABEL_6;
    if (current_ped_model_picker_choice == current_prepared_vehicle_index) {
        prepared_vehicle_age = get_prepared_vehicle_age();
        value_10 = 60;
        if (!is_frame_rate_high)
            value_10 = 30;
        if (prepared_vehicle_age >= value_10)
        LABEL_6:
            is_prepared_vehicle_adjusted = 1;
    }
    current_ped_model_picker_choice_2 = current_ped_model_picker_choice;
    current_prepared_vehicle_index_2 = current_prepared_vehicle_index;
    if (HIGH32(vehicle_prepare_stage) != 1) {
    LABEL_44:
        record_vehicle_ready_times(&vehicle_ready_timing);
        entity = get_entity_from_handle(&prepared_vehicle_handle);
        entity_2 = entity;
        if (entity && AT(uint8, entity, 48) == 2)
            value_11 = AT(uint64, entity, 32);
        else
            value_11 = 0;
        if (!(uint32)is_valid_pointer(value_11) || AT(uint64, value_11, 96) != prepared_vehicle_hash) {
            HIGH32(vehicle_prepare_stage) = 0;
        LABEL_68:
            LOW8(value_1) = 0;
            return (uint8)value_1;
        }
        if (current_ped_model_picker_choice_2 != current_prepared_vehicle_index_2 && !is_prepared_vehicle_adjusted &&
            (!prepared_with_spawn_option || is_prepared_vehicle_forced) && (AT(uint8, entity_2, 49) & 4) != 0 && (value_2 & 7) != 0) {
        LABEL_85:
            finish_vehicle_streaming(&prepared_vehicle_handle, 1);
            goto LABEL_68;
        }
        is_entity_vehicle_2 = is_entity_vehicle(entity_2);
        if (is_entity_vehicle_2) {
            if ((uint32)is_prepared_vehicle_clean(entity_2) &&
                (is_prepared_vehicle_forced || !prepared_with_spawn_option || (uint32)are_prepared_seats_empty(entity_2))) {
                if (!is_prepared_vehicle_adjusted) {
                    if ((AT(uint8, entity_2, 49) & 4) == 0) {
                        call_native_int(NATIVE_SET_ENTITY_ALPHA, &prepared_vehicle_handle, 4, 0, 0, 0);
                        call_native_int(NATIVE_SET_ENTITY_COMPLETELY_DISABLE_COLLISION, &prepared_vehicle_handle, 4, 0, 0, 0);
                    }
                    if (!(uint32)is_vehicle_look_idle(&prepared_vehicle_handle))
                        return (uint8)value_1;
                    if (prepared_with_spawn_option && !is_prepared_vehicle_forced) {
                        current_spawned_vehicle_setup_state = spawned_vehicle_setup_state;
                        current_spawned_vehicle_handle = spawned_vehicle_handle;
                        current_vehicle_upgrade_target = vehicle_upgrade_target;
                        if ((uint32)apply_full_customization(&prepared_vehicle_handle)) {
                            int_2dea18 = spawned_vehicle_setup_state;
                            LOW32(prepared_vehicle_created_time) = vehicle_upgrade_target;
                            is_prepared_vehicle_forced = menu_frame_counter;
                            spawned_vehicle_handle = current_spawned_vehicle_handle;
                            spawned_vehicle_setup_state = current_spawned_vehicle_setup_state;
                            vehicle_upgrade_target = current_vehicle_upgrade_target;
                        }
                        return (uint8)value_1;
                    }
                    if (current_ped_model_picker_choice_2 == current_prepared_vehicle_index_2) {
                        prepared_vehicle_age_2 = get_prepared_vehicle_age();
                        value_13 = 30;
                        if (!is_frame_rate_high)
                            value_13 = 15;
                        if (prepared_vehicle_age_2 < value_13 &&
                            !is_prepared_vehicle_ready(&prepared_vehicle_handle, prepared_with_spawn_option)) {
                            finish_vehicle_streaming(&prepared_vehicle_handle, 1);
                            LOW8(value_1) = 1;
                            return (uint8)value_1;
                        }
                        goto LABEL_68;
                    }
                    goto LABEL_85;
                }
            } else {
                is_prepared_vehicle_adjusted = 1;
            }
        } else if (!is_prepared_vehicle_adjusted) {
            return (uint8)value_1;
        }
        if (is_prepared_vehicle_forced && (uint32)(menu_frame_counter - is_prepared_vehicle_forced) <= 0x1D &&
            (menu_frame_counter == is_prepared_vehicle_forced || !(uint32)is_vehicle_look_idle(&prepared_vehicle_handle))) {
            goto LABEL_68;
        }
        forget_tracked_vehicle(&prepared_vehicle_handle);
        if (is_entity_vehicle_2) {
            if ((uint32)are_prepared_seats_empty(entity_2)) {
                game_global_pointer_2 = read_game_global_pointer(GAME_DC27180);
                if (game_global_pointer_2) {
                    value_12 = AT(uint32, entity_2, 156) & 0x1FFFF;
                    if (value_12 < AT(uint32, game_global_pointer_2, 12) && value_12 < 0x400)
                        *(uint32 *)(spawn_mod_data + 4 * value_12 + 92) = *(uint32 *)(AT(uint64, game_global_pointer_2, 32) + 4 * value_12);
                }
                game_2CCA6B0(entity_2);
            }
        } else if (value_2 < 0x258) {
            goto LABEL_68;
        }
        HIGH32(vehicle_prepare_stage) = 0;
        LOW8(value_1) = 0;
        write_log_line("veh prepare released idx %d age %u", prepared_vehicle_index, value_2);
        return (uint8)value_1;
    }
    value_16 = value_2;
    value_14 = value_1;
    game_global_pointer = read_game_global_pointer(GAME_DC27180);
    if (game_global_pointer) {
        value_3 = *(uint64 *)game_global_pointer;
        value_4 = AT(uint32, game_global_pointer, 12);
        value_5 = AT(uint32, game_global_pointer, 8);
        value_6 = AT(uint64, game_global_pointer, 32);
        if ((uint32)is_valid_pointer(*(uint64 *)game_global_pointer)) {
            value_15 = value_5;
            is_valid = is_valid_pointer(value_6);
            value_7 = value_5;
            if (is_valid) {
                if ((uint32)value_15 && (uint32)value_4 <= 0x400) {
                    for (i = 0; value_4 != i; ++i) {
                        if ((~*(uint32 *)(value_6 + 4 * i) & 0x1FFFF) == 0 &&
                            *(uint32 *)(value_6 + 4 * i) != *(uint32 *)(spawn_mod_data + 4 * i + 4188) && AT(uint8, value_3, 48) == 2) {
                            value_8 = AT(uint64, value_3, 32);
                            is_valid_2 = is_valid_pointer(value_8);
                            value_7 = value_15;
                            if (is_valid_2) {
                                if (AT(uint64, value_8, 96) == prepared_vehicle_hash) {
                                    get_entity_coords_2d(value_3, (float *)&current_spawned_vehicle_handle);
                                    if ((float)((float)((float)(*(float *)&current_spawned_vehicle_handle -
                                                                *(float *)&prepared_position_xy) *
                                                        (float)(*(float *)&current_spawned_vehicle_handle -
                                                                *(float *)&prepared_position_xy)) +
                                                (float)((float)(*((float *)&current_spawned_vehicle_handle + 1) -
                                                                *((float *)&prepared_position_xy + 1)) *
                                                        (float)(*((float *)&current_spawned_vehicle_handle + 1) -
                                                                *((float *)&prepared_position_xy + 1)))) < 0.039999999 &&
                                        (float)((float)(AT(float, value_3, 120) - *(float *)&prepared_heading) *
                                                (float)(AT(float, value_3, 120) - *(float *)&prepared_heading)) < 1.0) {
                                        get_entity_script_handle(value_3, &prepared_vehicle_handle);
                                        if (value_3 == get_entity_from_handle(&prepared_vehicle_handle)) {
                                            HIGH32(vehicle_prepare_stage) = 2;
                                            LOW8(value_1) = value_14;
                                            value_2 = value_16;
                                            *(uint128 *)ymmword_2DEA50.m256_f32 = prepared_vehicle_handle;
                                            ymmword_2DEA50.m256_f32[4] = 0.0;
                                            LOW32(ymmword_2DEA50.m256_f32[5]) = menu_frame_counter;
                                            *(uint128 *)&ymmword_2DEA50.m256_f32[6] = 0u;
                                            vehicle_spawn_long_2dea78 = 0;
                                            goto LABEL_44;
                                        }
                                    }
                                    value_7 = value_15;
                                }
                            }
                        }
                        value_3 += value_7;
                    }
                }
            }
        }
    }
    if (value_16 >= 0x258)
        HIGH32(vehicle_prepare_stage) = 0;
    LOW8(value_1) = (is_prepared_vehicle_adjusted | current_prepared_vehicle_index_2 ^ current_ped_model_picker_choice_2) == 0;
    return (uint8)value_1;
}

// Probably: removes the stored preview entity with a native and forgets its handle.
int64 delete_preview_entity(void) {
    int64 result;

    result = teleport_preview_entity | *((uint64 *)&teleport_preview_entity + 1);
    if (teleport_preview_entity != 0 && !(uint32)long_2ca1bc)
        result = call_native_int(NATIVE_SET_ENTITY_SHOULD_FREEZE_WAITING_ON_COLLISION, &teleport_preview_entity, 3, 0, 0, 0);
    teleport_preview_entity = 0u;
    return result;
}

// Checks all conditions for preparing a vehicle in the background.
int64 can_prepare_vehicle_now() {
    int64 value_1;

    LOW32(value_1) = 0;
    if (!integrity_block_frame && !game_blocking_state_flags && !player_state_flags && !(*(uint64 *)GAME_D05CEC0) && !is_ufo_active &&
        !is_vehicle_spawn_pending() && (is_spawn_request_busy & 1) == 0 && !is_spawn_request_pending &&
        !AT(uint32, spawn_queue_state, 1880) && !forced_weapon_hash && !int_2deac0 && !data_2ceca4 && !data_2cecac && !int_2deac4 &&
        !int_2deac8) {
        if (int_2deacc)
            return is_vehicle_preparation_allowed != 0;
        else
            LOW32(value_1) = 1;
    }
    return (uint32)value_1;
}

extern Vec256 ymmword_2DEA50;

// Returns how many frames the prepared vehicle has waited.
int64 get_prepared_vehicle_age(void) {
    float amount_1;

    amount_1 = ymmword_2DEA50.m256_f32[5];
    if (LOW32(ymmword_2DEA50.m256_f32[5]) - HIGH32(prepared_vehicle_created_time) <= 0)
        amount_1 = *((float *)&prepared_vehicle_created_time + 1);
    if (HIGH32(vehicle_prepare_stage) != 2)
        amount_1 = *((float *)&prepared_vehicle_created_time + 1);
    return (uint32)(menu_frame_counter - LOW32(amount_1));
}

// Notes the frame at which each loading stage was reached.
int64 record_vehicle_ready_times(uint32 *pointer_1) {
    int64 result;

    if (!pointer_1[8]) {
        result = get_vehicle_load_stage(pointer_1);
        if ((uint32)result) {
            if (!pointer_1[6])
                pointer_1[6] = menu_frame_counter;
            if ((uint32)result != 1) {
                if (!pointer_1[7])
                    pointer_1[7] = menu_frame_counter;
                if ((uint32)result == 3 && !pointer_1[8]) {
                    result = (uint32)menu_frame_counter;
                    pointer_1[8] = menu_frame_counter;
                }
            }
        }
    }
    return result;
}

// Pushes the game to finish loading a prepared vehicle's model.
char finish_vehicle_streaming(int64 arg_1, int arg_2) {
    int64 entity, value_1, entity_extension;
    uint64 entity_2;
    uint32 value_2;
    int value_3, value_4;
    uint32 buffer_1[10];

    entity = get_entity_from_handle((uint64 *)arg_1);
    LOW32(entity_2) = is_entity_vehicle(entity);
    if ((uint32)entity_2) {
        value_1 = __readfsqword(0);
        LOW32(entity_2) = is_valid_pointer(value_1);
        if ((uint32)entity_2) {
            if ((*(uint8 *)(value_1 - 238) & 0x10) == 0) {
                value_2 = AT(uint32, entity, 156);
                LOW8(entity_2) = 0;
                if ((value_2 & 0x3E0000) == 0x40000) {
                    entity_2 = get_entity_by_script_index(value_2);
                    if (entity_2 == entity) {
                        entity_extension = get_entity_extension(entity, 0x1Eu);
                        LOW32(entity_2) = is_valid_pointer(entity_extension);
                        if ((uint32)entity_2) {
                            entity_2 = AT(uint64, entity_extension, 8) & 0xFFFFFFFFFFFFFFF0LL;
                            if (entity_2 == entity) {
                                LOW32(entity_2) = is_valid_pointer(AT(uint64, entity_extension, 664));
                                if ((uint32)entity_2) {
                                    if (!AT(uint64, entity_extension, 728) && AT(uint32, entity_extension, 1192) == -1) {
                                        LOW8(entity_2) = AT(uint8, entity_extension, 1256) & 0x12;
                                        if ((uint8)entity_2 == 2 && (AT(uint8, entity_extension, 1258) & 2) == 0 &&
                                            !AT(uint8, entity_extension, 1276)) {
                                            entity_2 = get_vehicle_stream_record(value_2);
                                            if (entity_2) {
                                                if (AT(uint32, entity_2, 12)) {
                                                    value_3 = AT(uint32, entity_2, 196);
                                                    value_4 = AT(uint32, entity_2, 204);
                                                    if (value_3 <= 0) {
                                                        if (!(value_4 | value_3) && AT(uint8, entity_2, 225) && AT(uint32, entity_2, 200)) {
                                                            AT(uint8, entity_2, 228) = 1;
                                                        } else if (!(arg_2 | value_4)) {
                                                            return entity_2;
                                                        }
                                                        goto LABEL_27;
                                                    }
                                                    if (value_3 == value_4 && AT(uint8, entity_2, 225) && !AT(uint8, entity_2, 228)) {
                                                    LABEL_27:
                                                        buffer_1[0] = value_2 & 0x1FFFF | (value_2 >> 5) & 0x7FE0000;
                                                        buffer_1[1] = 0;
                                                        LOW8(entity_2) = game_5129C90(buffer_1);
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
    }
    return entity_2;
}

// Rejects a prepared vehicle that is damaged or wet.
int64 is_prepared_vehicle_clean(int64 arg_1) {
    int64 value_1, value_2, value_3, value_5, value_6;
    int value_4, value_7;
    float amount_1;
    uint32 value_8;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = AT(uint32, arg_1, 156);
    value_5 = game_4029D0(value_4, value_3, value_1, value_2);
    value_6 = game_5725E0(value_4);
    if ((uint32)is_valid_pointer(value_5))
        value_7 = AT(uint32, value_5, 3956) & 0x5FF;
    else
        value_7 = 0xFFFF;
    if ((uint32)is_valid_pointer(value_6))
        amount_1 = AT(float, value_6, 68);
    else
        amount_1 = 0.0;
    if (value_7 || amount_1 > 0.5) {
        value_8 = 0;
        write_log_line("veh prepare reject mask %x wet %d", value_7, (int)(float)(amount_1 * 100.0));
    } else {
        return 1;
    }
    return value_8;
}

// Rejects a prepared vehicle that has someone in a seat.
int64 are_prepared_seats_empty(int64 entity) {
    uint32 vehicle_seat_count, vehicle_seat_count_2, i;
    int64 value_1;
    int vehicle_seat_count_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    vehicle_seat_count = get_vehicle_seat_count(entity);
    vehicle_seat_count_2 = vehicle_seat_count;
    vehicle_seat_count_3 = 16;
    if (vehicle_seat_count < 0x10)
        vehicle_seat_count_3 = vehicle_seat_count;
    for (i = 0; vehicle_seat_count_3 != i; ++i) {
        if ((uint32)get_vehicle_seat_occupant(entity, i, value_1) != 0x1FFFF) {
            write_log_line("veh prepare occupied seat %d", i);
            return (i >= vehicle_seat_count_2) | (uint8)(i >= 0x10);
        }
    }
    return (i >= vehicle_seat_count_2) | (uint8)(i >= 0x10);
}

// Asks whether a vehicle has finished changing its look.
int64 is_vehicle_look_idle(int64 tracked_entity_slot) {
    int64 entity;

    entity = get_entity_from_handle((uint64 *)tracked_entity_slot);
    if ((uint32)is_entity_vehicle(entity))
        return call_native_int(NATIVE_IS_VEHICLE_READY_FOR_USE, (int128 *)tracked_entity_slot, 2, 0, 0, 0) & 1;
    else
        return 0;
}

// Checks that loading and, if asked, the upgrades are complete.
int64 is_prepared_vehicle_ready(int64 arg_1, int arg_2) {
    int vehicle_load_stage;
    int64 result;
    int64 entity;

    vehicle_load_stage = get_vehicle_load_stage(arg_1);
    result = 0;
    if (vehicle_load_stage == 3) {
        if (arg_2) {
            entity = get_entity_from_handle((uint64 *)arg_1);
            return (uint32)get_vehicle_part_value(entity, -38467381) == -915775320;
        } else {
            return 1;
        }
    }
    return result;
}

// Returns how far a vehicle's loading has come, 0 to 3.
int64 get_vehicle_load_stage(int64 arg_1) {
    int64 entity, entity_extension, vehicle_stream_record, result;
    int is_valid;

    if (!(uint32)is_vehicle_look_idle(arg_1))
        return 0;
    entity = get_entity_from_handle((uint64 *)arg_1);
    entity_extension = get_entity_extension(entity, 0x1Eu);
    vehicle_stream_record = get_vehicle_stream_record(AT(uint32, entity, 156));
    is_valid = is_valid_pointer(entity_extension);
    result = 1;
    if (is_valid) {
        if (AT(uint8, entity_extension, 1276) == 0 && vehicle_stream_record != 0) {
            if (AT(uint32, vehicle_stream_record, 12)) {
                if (AT(uint8, vehicle_stream_record, 225)) {
                    result = 2;
                    if (!AT(uint32, entity_extension, 1196) && !AT(uint32, vehicle_stream_record, 204))
                        return (uint32)(AT(uint32, vehicle_stream_record, 200) == 0) + 2;
                }
            }
        }
    }
    return result;
}

// Returns the streaming record of a vehicle.
int64 get_vehicle_stream_record(int64 arg_1) {
    int64 value_1, value_2, value_3;
    int is_valid;

    value_1 = game_AA7940(arg_1);
    if ((uint32)is_valid_pointer(value_1))
        value_2 = AT(uint64, value_1, 16);
    else
        value_2 = 0;
    is_valid = is_valid_pointer(value_2);
    value_3 = 0;
    if (is_valid)
        return value_2;
    return value_3;
}

// Swaps the requested model: releases the old one and requests the new one once.
int64 request_model_with_refcount(int64 *pointer_1, int64 arg_1) {
    int64 value_1, i, value_2, value_3, value_4, value_5;

    if (*pointer_1 == arg_1)
        return arg_1 != 0;
    release_script_resource(pointer_1);
    if (!arg_1) {
        LOW32(value_1) = 0;
        return (uint32)value_1;
    }
    for (i = 0xFFFFFFFFFFFFFFFLL;; ++i) {
        value_2 = i * 16 + 16;
        if (16LL * (uint32)requested_resource_count == i * 16 + 16)
            break;
        if (*(uint64 *)&requested_resource_list[i + 1] == arg_1) {
            value_3 = (uint32)(requested_resource_count - 1);
            *(uint128 *)pointer_1 = *(uint128 *)((char *)requested_resource_list + value_2);
            requested_resource_count = value_3;
            *(uint128 *)((char *)requested_resource_list + value_2) = requested_resource_list[value_3];
            LOW32(value_1) = 1;
            return (uint32)value_1;
        }
    }
    LOW32(value_1) = 0;
    if ((call_native_with_arguments(NATIVE_HAS_MODEL_LOADED, 1u, arg_1, 0, 0, 0) & 1) != 0) {
    LABEL_13:
        LOW32(value_1) = 1;
        return (uint32)value_1;
    }
    value_4 = game_2CD14D0(NATIVE_HAS_MODEL_LOADED);
    if (value_4 && (uint32)requested_resource_count <= 0xA) {
        value_5 = value_4;
        call_native_with_arguments(NATIVE_REQUEST_MODEL, 2u, arg_1, 0, 0, 0);
        *pointer_1 = arg_1;
        pointer_1[1] = value_5;
        goto LABEL_13;
    }
    return (uint32)value_1;
}

extern Vec256 ymmword_2ED0B0;
extern Vec256 ymmword_2ED0D0;
extern _UNKNOWN algn_2ED0F0;
extern Vec256 ymmword_2ED100;
extern Vec256 ymmword_2ED120;
extern Vec256 ymmword_2ED140;
extern Vec256 ymmword_2ED050;
extern Vec256 ymmword_2ED090;
extern Vec256 ymmword_2ED070;

// Loads the model and data of the next car to spawn. Careful: this C does not know where the original gets
// xmm0_4 from; the ELF uses the exact code.
void prepare_vehicle_spawn(int64 arg_1) {
    float amount_1, amount_2;
    int64 value_1, current_vehicle_history_state, highlighted_vehicle_index_2, value_4, game_global_pointer, value_7;
    uint32 highlighted_vehicle_index, value_2, value_5, value_8, value_9;
    char value_3;
    int is_valid, value_6;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5;
    int128 model_hash;
    char *text_1;
    char *text_2;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    if (!HIGH32(vehicle_prepare_stage)) {
        value_1 = long_2dea08;
        current_vehicle_history_state = vehicle_history_state;
        if (long_2dea08 != vehicle_history_state) {
            long_2dea08 = 0;
            value_1 = 0;
        }
        if ((int)arg_1 >= 0)
            goto LABEL_5;
        if (vehicle_history_state && !is_spawn_delay_over && !value_1 && int_2df77c) {
            if (!(uint32)vehicle_prepare_stage)
                goto LABEL_5;
            value_2 = 12;
            if (!is_frame_rate_high)
                value_2 = 6;
            if (menu_frame_counter - (int)vehicle_prepare_stage >= value_2) {
            LABEL_5:
                highlighted_vehicle_index = get_highlighted_vehicle_index();
                if ((int)arg_1 < 0) {
                    is_spawn_delay_over = 1;
                    if (highlighted_vehicle_index > 0x146)
                        return;
                    highlighted_vehicle_index_2 = highlighted_vehicle_index;
                    if (*((uint64 *)&data_2668f0 + 2 * highlighted_vehicle_index) != current_vehicle_history_state)
                        return;
                } else {
                    if (highlighted_vehicle_index >= 0x147 || highlighted_vehicle_index != (uint32)arg_1)
                        return;
                    highlighted_vehicle_index_2 = highlighted_vehicle_index;
                }
                if (highlighted_vehicle_index - 159 >= 0x52 && highlighted_vehicle_index - 290 >= 0x25) {
                    text_1 = (char *)&data_2668f0 + 16 * highlighted_vehicle_index_2;
                    value_3 = text_1[13];
                    if ((value_3 & 0xEF) == 0 && (uint32)can_prepare_vehicle_now() && (*(uint64 *)GAME_D064B00) <= 0x59u) {
                        value_4 = *(uint64 *)text_1;
                        if ((int)arg_1 >= 0 || held_weapon_hash_seen ||
                            (uint32)call_native_one_argument(NATIVE_HAS_MODEL_LOADED, value_4)) {
                            if ((uint32)get_player_position(&model_hash, &value_7)) {
                                get_entity_speed(&model_hash);
                                if (amount_1 <= vehicle_spawn_data_243708[held_weapon_hash_seen == 0]) {
                                    game_global_pointer = read_game_global_pointer(GAME_DC27180);
                                    if (game_global_pointer && (value_5 = AT(uint32, game_global_pointer, 12)) != 0) {
                                        text_2 = *(char **)(game_global_pointer + 32);
                                    } else {
                                        value_5 = 0;
                                        text_2 = 0;
                                    }
                                    is_valid = is_valid_pointer(text_2);
                                    if (value_5 <= 0x400) {
                                        if (is_valid) {
                                            vector_1.m128_i32[0] = 1066192077;
                                            vector_1.m128_i32[1] = 1066192077;
                                            vector_1.m128_i32[2] = 1066192077;
                                            vector_1.m128_i32[3] = 1066192077;
                                            vehicle_spawn_probe_result = 0;
                                            *(uint128 *)ymmword_2ED050.m256_f32 = 0u;
                                            *(uint128 *)&ymmword_2ED050.m256_f32[4] = 0u;
                                            *(uint128 *)ymmword_2ED0D0.m256_f32 = 0u;
                                            *(uint128 *)ymmword_2ED070.m256_f32 = 0u;
                                            *(uint128 *)&ymmword_2ED070.m256_f32[4] = 0u;
                                            *(uint128 *)ymmword_2ED090.m256_f32 = 0u;
                                            *(uint128 *)&ymmword_2ED090.m256_f32[4] = 0u;
                                            *(uint128 *)ymmword_2ED0B0.m256_f32 = 0u;
                                            *(uint128 *)&ymmword_2ED0B0.m256_f32[4] = 0u;
                                            *(uint128 *)&ymmword_2ED0D0.m256_f32[4] = 0u;
                                            *(uint128 *)algn_2ED0F0 = 0u;
                                            *(uint128 *)ymmword_2ED100.m256_f32 = 0u;
                                            *(uint128 *)&ymmword_2ED100.m256_f32[4] = 0u;
                                            *(uint128 *)ymmword_2ED120.m256_f32 = 0u;
                                            *(uint128 *)&ymmword_2ED120.m256_f32[4] = 0u;
                                            *(uint128 *)ymmword_2ED140.m256_f32 = 0u;
                                            *(uint128 *)&ymmword_2ED140.m256_f32[4] = 0u;
                                            *(uint64 *)ymmword_2ED050.m256_f32 = value_4;
                                            ymmword_2ED050.m256_f32[7] = NAN;
                                            value_9 = value_8;
                                            prepared_position_xy = value_7;
                                            *(uint64 *)ymmword_2ED070.m256_f32 = value_7;
                                            vector_2 = (Vec128)value_8;
                                            vector_2.m128_f32[0] = *(float *)&value_8 + -14.25;
                                            vector_3 = v_blendvps(vector_1, vector_2, v_cmpltss((Vec128)0x4175999Au, (Vec128)value_8));
                                            vector_4 = (Vec128)value_8;
                                            vector_4.m128_f32[0] = *(float *)&value_8 + 20.0;
                                            vector_5 = (Vec128)value_8;
                                            vector_5.m128_f32[0] = *(float *)&value_8 - vector_3.m128_f32[0];
                                            LOW32(ymmword_2ED070.m256_f32[2]) =
                                                v_blendvps(
                                                    vector_3, vector_4,
                                                    v_cmpltss(vector_5, (Vec128) * ((uint32 *)&vehicle_spawn_data_244860 + (value_3 == 0))))
                                                    .m128_u32[0];
                                            BYTE1(ymmword_2ED090.m256_f32[1]) = 1;
                                            prepared_heading = LOW32(ymmword_2ED070.m256_f32[2]);
                                            BYTE2(ymmword_2ED070.m256_f32[6]) = 1;
                                            memcpy((uint128 *)(spawn_mod_data + 4188), text_2, 4 * value_5);
                                            long_2dea08 = value_4;
                                            LOW32(vehicle_prepare_stage) = menu_frame_counter;
                                            value_6 = game_71DD370(&vehicle_spawn_query_vector_one, &vehicle_spawn_query_vector_two,
                                                                   &vehicle_spawn_probe_result);
                                            if (value_6 != -1 && vehicle_spawn_probe_result == 5) {
                                                amount_2 = *(float *)&prepared_heading;
                                                if (*(float *)&value_9 > *(float *)&prepared_heading) {
                                                    clear_model_spawn_flag(value_6);
                                                    amount_2 = *(float *)&prepared_heading;
                                                }
                                                prepared_vehicle_hash = value_4;
                                                prepared_vehicle_index = highlighted_vehicle_index;
                                                int_2dea10 = menu_frame_counter;
                                                prepared_vehicle_created_time = 0;
                                                is_prepared_vehicle_forced = 0;
                                                prepared_with_spawn_option = is_vehicle_preparation_allowed != 0;
                                                *(int64 *)((char *)&vehicle_prepare_stage + 4) = 1;
                                                write_log_line("veh prepare idx %d custom %d dz %d", highlighted_vehicle_index,
                                                               is_vehicle_preparation_allowed != 0,
                                                               (int)(float)((float)(amount_2 - *(float *)&value_9) * 100.0));
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            is_spawn_delay_over = (uint32)(menu_frame_counter - int_2df778) >= 0x5A;
                        }
                    }
                }
            }
        }
    }
}

// ============================================================================
//  Vehicle History
// ============================================================================

// Clears a handle from a list of eight tracked vehicles.
int64 forget_tracked_vehicle(int64 tracked_entity_slot) {
    int64 i, result;

    for (i = 0; i != 8; ++i) {
        result = is_same_handle((int64)&tracked_plate_vehicles[i], (uint64 *)tracked_entity_slot);
        if ((uint32)result)
            *(uint128 *)tracked_plate_vehicles[i].m256_f32 = 0u;
    }
    return result;
}

// Commits the pending history entry and clears the current one.
int64 reset_vehicle_history(void) {
    int64 result;

    result = commit_pending_history();
    vehicle_history_state = 0;
    return result;
}

extern Vec256 ymmword_2ED000;

// Returns the frames passed since a stored stamp.
int64 get_frames_since_stamp(int arg_1) {
    int64 result;

    result = 999;
    if (arg_1)
        return (uint32)(arg_1 - LOW32(ymmword_2ED000.m256_f32[4]));
    return result;
}

// Finds a handle among five history entries.
int64 find_vehicle_history_index(int64 arg_1) {
    int64 value_1, result;
    int64 *current_vehicle_history_list;

    current_vehicle_history_list = &vehicle_history_list;
    value_1 = 0;
    result = -1;
    while (value_1 != 5) {
        if (*current_vehicle_history_list == arg_1)
            return (uint32)value_1;
        ++value_1;
        current_vehicle_history_list += 2;
    }
    return result;
}

// Shifts the history and inserts a new first entry.
int64 push_vehicle_history(int64 arg_1, int64 arg_2) {
    int64 result, value_1;
    int128 *current_vehicle_history_last_slot;

    current_vehicle_history_last_slot = &vehicle_history_last_slot;
    release_script_resource(&vehicle_history_last_slot);
    for (result = 3; result != -1; --result) {
        value_1 = (uint32)result;
        *current_vehicle_history_last_slot-- = *(uint128 *)&vehicle_history_list[2 * value_1];
    }
    vehicle_history_list[0] = arg_1;
    vehicle_spawn_long_2df728 = arg_2;
    return result;
}

// Moves the pending vehicle into the history.
int64 commit_pending_history(void) {
    int64 result;

    if ((uint64)last_spawned_vehicle) {
        result = push_vehicle_history(last_spawned_vehicle, *((int64 *)&last_spawned_vehicle + 1));
        last_spawned_vehicle = 0u;
    }
    return result;
}

// Removes a personal vehicle's blip and clears its record.
int64 remove_vehicle_blip_record(int arg_1, int arg_2) {
    int value_1, remove_blip_2;
    int64 result;
    int *pointer_1;

    pointer_1 = (int *)((char *)&personal_vehicle_blips + 24 * arg_1 + 16);
    value_1 = *pointer_1;
    remove_blip_2 = remove_blip_if_possible(pointer_1);
    result = write_log_line("pv removed (%s): blip %x gone %d", arg_2, value_1, remove_blip_2);
    *((uint128 *)pointer_1 - 1) = 0u;
    return result;
}

// Combines a 16 byte handle into one key.
int64 make_entity_key(uint64 *pointer_1, int64 entity) {
    if (entity)
        return pointer_1[1] + 31LL * *pointer_1;
    else
        return 0;
}

// Checks a vehicle against a model and the tracked records.
int64 is_tracked_personal_vehicle(uint64 *pointer_1) {
    int64 result, i;

    result = call_native_int(NATIVE_GET_BLIP_FROM_ENTITY, (int128 *)pointer_1, 3, 3576200908LL, 0, 0) != 0;
    for (i = 16; i != 208; i += 24) {
        if (*(uint32 *)((char *)&personal_vehicle_blips + i)) {
            if (*(uint64 *)((char *)&personal_vehicle_blips + i - 16) == *pointer_1)
                result = (*(uint64 *)((char *)&personal_vehicle_blips + i - 8) == pointer_1[1]) | (uint32)result;
        }
    }
    return result;
}

// ============================================================================
//  Saved Garage Cars
// ============================================================================

// Fits the chosen upgrade parts to a vehicle.
int64 apply_full_customization(int128 *pointer_1) {
    int64 entity, value_2, value_3, vehicle_part, value_6, i;
    uint32 value_1;
    int value_4, value_5;

    entity = get_entity_from_handle(pointer_1);
    value_1 = 0;
    if ((uint32)is_entity_vehicle(entity)) {
        value_2 = game_A9CB50(AT(uint32, entity, 156));
        if (value_2) {
            value_3 = value_2;
            if ((uint32)is_valid_pointer(AT(uint64, value_2, 776))) {
                if ((uint32)(AT(uint32, value_3, 772) - 1024) >= 0xFFFFFC01) {
                    vehicle_part = find_vehicle_part_of_slot(value_3, 970318419);
                    value_4 = 0;
                    value_5 = 0;
                    if (vehicle_part)
                        value_5 = AT(uint32, vehicle_part, 28);
                    LOW32(spawned_vehicle_setup_state) = value_5;
                    value_6 = 0;
                    spawned_vehicle_handle = *pointer_1;
                    HIGH32(spawned_vehicle_setup_state) = menu_frame_counter;
                    while (value_6 != 148) {
                        value_4 += fit_vehicle_part(pointer_1, value_3, *(uint32 *)((char *)&vehicle_spawn_data_268240 + value_6));
                        value_6 += 4;
                    }
                    for (i = 0; i != 3; ++i)
                        value_4 += fit_vehicle_part(pointer_1, value_3, data_2682e0[i + 3]);
                    queue_plate_for_vehicle(pointer_1);
                    vehicle_upgrade_target = value_4;
                    write_log_line("veh customized %u parts", value_4);
                    return 1;
                }
            }
        }
    }
    return value_1;
}

// Queues the car saved in a garage slot for spawning.
int64 request_garage_car_spawn(int arg_1) {
    int64 value_1, result;
    int64 *current_garage_file_io_request;

    if (arg_1 == 10)
        current_garage_file_io_request = (int64 *)garage_file_io_request;
    else
        current_garage_file_io_request = (int64 *)(garage_file_buffer + 1016LL * arg_1 + 16);
    value_1 = *current_garage_file_io_request;
    result = 0;
    if (value_1) {
        if (!is_garage_spawn_pending) {
            forced_weapon_hash = value_1;
            is_garage_spawn_pending = 1;
            garage_spawn_kind = arg_1;
            garage_spawn_request_frame = menu_frame_counter;
            long_2deae0 = current_vehicle_handle;
            return 1;
        }
    }
    return result;
}

// Returns the chosen garage slot from a setting.
int64 get_selected_garage_slot(void) {
    int64 result;

    result = 0;
    if ((uint32)(vehicle_spawn_int_2cb8bc - 2) < 9)
        return (uint32)(vehicle_spawn_int_2cb8bc - 1);
    return result;
}

// Stores the garage status message and redraws.
int64 set_garage_status_text(int64 text) {
    int64 result;

    result = (int64)copy_utf8_string(&vehicle_spawn_data_2f6540, &log_flush_requested, text);
    ++garage_list_revision;
    ++game_native_call_count;
    return result;
}

// Adds and removes recipes until a vehicle matches the saved parts.
int64 apply_saved_vehicle_parts(int128 *pointer_1, uint64 entity, int arg_1, int64 arg_2, uint32 arg_3, int arg_4) {
    int64 value_1, value_2, value_3, result, value_4, vehicle_model_info, vehicle_model_info_2, value_14, value_15, value_18, value_19,
        value_20, value_22, value_23;
    int64 value_24, value_27;
    uint64 value_5, value_7, value_10, value_11, value_12, value_13, value_16, j, value_21, entity_2;
    int value_6, value_17, value_25;
    int value_8, model_info_type_hash, value_9, model_info_type_hash_2, value_26, value_29;
    bool i;
    Vec256 vector_1;
    int128 wide_1;
    uint32 value_28;
    uint32 *pointer_2;
    uint8 *text;
    uint32 buffer_1[252];

    value_1 = AT(uint32, entity, 156);
    value_26 = arg_4;
    value_28 = arg_3;
    value_22 = arg_2;
    value_29 = arg_1;
    entity_2 = entity;
    value_2 = game_A9CB50(value_1);
    value_24 = value_2;
    if (value_2)
        value_3 = AT(uint64, value_2, 776);
    else
        value_3 = 0;
    wide_1 = *pointer_1;
    value_19 = 0;
    memset(&vector_1, 0, sizeof(vector_1));
    result = is_valid_pointer(value_3);
    if (!value_28 || !(uint32)result)
        return result;
    value_4 = 250;
    if (value_28 < 0xFA)
        value_4 = value_28;
    value_5 = 0;
    value_21 = value_4;
    value_6 = value_29 == 10;
    while (value_6 && value_5 < value_21) {
        value_6 = 1;
        if (*(uint32 *)(value_22 + 4 * value_5) == -18026495)
            value_6 = !is_missing_custom_part(-18026495);
        ++value_5;
    }
    value_25 = value_6;
    value_7 = 0;
    value_8 = 0;
    value_20 = 0;
    value_23 = 0;
    result = 4 * value_21;
    value_27 = 4 * value_21;
    while (value_27 != value_7) {
        vehicle_model_info = find_vehicle_model_info(AT(uint32, value_22, value_7));
        if (vehicle_model_info && AT(uint8, vehicle_model_info, 25) == 1) {
            model_info_type_hash = get_model_info_type_hash(vehicle_model_info);
            pointer_2 = &buffer_1[value_7 / 4];
            buffer_1[value_7 / 4] = model_info_type_hash;
            if (model_info_type_hash == -1940454878 || (value_9 = model_info_type_hash, model_info_type_hash == -1507677888)) {
            LABEL_24:
                *pointer_2 = 0;
                value_9 = 0;
                goto LABEL_25;
            }
            pointer_2 = &buffer_1[value_23];
        } else {
            pointer_2 = &buffer_1[value_7 / 4];
            value_9 = 0;
            buffer_1[value_7 / 4] = 0;
        }
        if (value_25 && !is_model_saveable(value_9))
            goto LABEL_24;
    LABEL_25:
        result = is_protagonist_model_vehicle(entity_2, value_9);
        if ((uint32)result) {
            *pointer_2 = 0;
            value_9 = 0;
            result = 1;
            value_20 = 1;
        }
        value_8 -= (value_9 == 0) - 1;
        ++value_23;
        value_7 += 4LL;
    }
    if (value_26 == 1 && value_29 != 10 && (uint32)value_20) {
        text = translate_text("No nitrous or KERS on this vehicle: it crashes the game");
        result = set_game_text_translated(text);
    }
    if (value_8) {
        value_10 = value_28;
        value_11 = 0;
        value_27 = 0;
        value_12 = AT(uint32, value_24, 772);
        while ((uint32)value_12 <= 0x3FF && value_11 < value_12) {
            vehicle_model_info_2 = *(uint64 *)(value_3 + 8 * value_11);
            if ((uint32)is_valid_pointer(vehicle_model_info_2))
                model_info_type_hash_2 = get_model_info_type_hash(vehicle_model_info_2);
            else
                model_info_type_hash_2 = 0;
            value_13 = 0;
            for (i = 0; !i && value_13 < value_10 && value_13 < 0xFA; i = buffer_1[value_13++] == model_info_type_hash_2)
                ;
            if (!i && model_info_type_hash_2 != -1940454878 && model_info_type_hash_2 != -1507677888 && model_info_type_hash_2 &&
                (!value_25 || is_model_saveable(model_info_type_hash_2))) {
                value_19 = AT(uint32, vehicle_model_info_2, 28);
                call_native_guarded(NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE, &wide_1, 3u, &vector_1);
                value_27 = (uint32)(value_27 + 1);
            }
            ++value_11;
        }
        value_14 = value_24;
        value_15 = 0;
        entity_2 = 0;
        while (value_15 != value_21) {
            if (buffer_1[value_15]) {
                value_16 = AT(uint32, value_14, 772);
                LOW32(value_23) = buffer_1[value_15];
                value_17 = 0;
                for (j = 0; (uint32)value_16 <= 0x3FF && j < value_16 && !value_17; ++j) {
                    value_18 = *(uint64 *)(value_3 + 8 * j);
                    if ((uint32)is_valid_pointer(value_18))
                        value_17 = AT(uint32, value_18, 28) == *(uint32 *)(value_22 + 4 * value_15);
                    else
                        value_17 = 0;
                }
                if ((uint32)value_23 == -1940454878) {
                    value_14 = value_24;
                } else {
                    value_14 = value_24;
                    if (!value_17) {
                        value_19 = *(uint32 *)(value_22 + 4 * value_15);
                        call_native_guarded(NATIVE_ADD_MOD_ITEM_TO_VEHICLE, &wide_1, 3u, &vector_1);
                        entity_2 = (uint32)(entity_2 + 1);
                    }
                }
            }
            ++value_15;
        }
        return write_log_line("garage: slot %d try %d: %d added, %d removed", value_29 + 1, value_26, entity_2, value_27);
    }
    return result;
}

// Applies saved paint and dirt values to a spawned vehicle.
uint8 apply_saved_vehicle_look(int128 *tracked_entity_slot, int64 arg_1, uint32 arg_2, uint32 arg_3) {
    int64 current_vehicle_shared_state, model_record, value_5, value_6, value_13, value_15;
    uint64 value_1, value_2;
    uint32 value_3, value_4, value_8, value_11, value_12, value_14, value_16;
    int value_7, value_9, value_10, value_17;
    uint8 result;
    int128 *pointer_1;
    uint64 *i;
    uint64 *pointer_2;
    uint64 *pointer_3;
    uint8 *model_record_2;

    current_vehicle_shared_state = vehicle_shared_state;
    pointer_1 = tracked_entity_slot;
    model_record = find_model_record(tracked_entity_slot);
    if (!model_record) {
        value_1 = AT(uint32, current_vehicle_shared_state, 3180);
        if (value_1 >= 0x4A) {
            value_2 = 0;
            for (i = (uint64 *)current_vehicle_shared_state;; i = pointer_3 + 5) {
                pointer_2 = *(uint64 **)(current_vehicle_shared_state + 2960);
                if (value_2 >= (uint32)value_1)
                    break;
                pointer_3 = i;
                if (i != pointer_2) {
                    if (!get_entity_from_handle(i)) {
                        pointer_1 = tracked_entity_slot;
                        model_record = (int64)i;
                        goto LABEL_14;
                    }
                    LOW32(value_1) = AT(uint32, current_vehicle_shared_state, 3180);
                    pointer_3 = i;
                }
                ++value_2;
            }
            value_3 = AT(uint32, current_vehicle_shared_state, 3184);
            do {
                value_4 = value_3 % (uint32)value_1;
                ++value_3;
                model_record = current_vehicle_shared_state + 40LL * value_4;
            } while ((uint64 *)model_record == pointer_2);
            pointer_1 = tracked_entity_slot;
            AT(uint32, current_vehicle_shared_state, 3184) = value_3;
        } else {
            AT(uint32, current_vehicle_shared_state, 3180) = value_1 + 1;
            model_record = current_vehicle_shared_state + 40 * value_1;
        }
    }
LABEL_14:
    if (arg_3 >= 0xB)
        LOW8(arg_3) = 0;
    value_5 = 0;
    *(uint64 *)model_record = *(uint64 *)pointer_1;
    value_6 = *((uint64 *)pointer_1 + 1);
    value_7 = 0;
    AT(uint64, model_record, 8) = value_6;
    AT(uint32, model_record, 16) = menu_frame_counter;
    AT(uint8, model_record, 21) = arg_3;
    AT(uint8, model_record, 20) = -1;
    AT(uint16, model_record, 22) = 127;
    value_16 = 0;
    model_record_2 = (uint8 *)model_record;
    value_15 = arg_2;
    value_17 = 0;
    while (value_15 != value_5) {
        value_8 = *(uint32 *)(arg_1 + 4 * value_5);
        if ((uint32)is_missing_part_code(value_8)) {
            value_9 = ((uint16)value_8 >> 12) - 9;
            value_10 = value_7 | value_17 & (1 << (((uint16)value_8 >> 12) - 9));
            value_17 |= 1 << (((uint16)value_8 >> 12) - 9);
            if ((uint16)value_8 >> 12 == 13) {
                value_16 = value_8 & 0xFFF;
            } else {
                value_11 = (value_8 >> 6) & 0x3F;
                value_12 = value_8 & 0x3F;
                value_10 |= value_11 >= 0x25 || value_12 >= 0x25;
                value_13 = (uint32)(2 * value_9);
                model_record_2[value_13 + 24] = decode_plate_character(value_11);
                model_record_2[value_13 + 25] = decode_plate_character(value_12);
            }
        } else {
            value_10 = value_7;
        }
        ++value_5;
        value_7 = value_10;
    }
    if ((value_17 & 0x10) != 0 && (value_7 & 0x10) == 0) {
        value_14 = value_16 & 0xF;
        if (value_14 <= 0xB && (value_16 >> 4 == 127 || value_16 < 0x650)) {
            model_record_2[20] = value_14;
            model_record_2[22] = value_16 >> 4;
        }
    }
    if ((~(uint8)value_17 & 0xF) == 0 && (value_7 & 0xF) == 0) {
        model_record_2[32] = 0;
        model_record_2[23] = 1;
    }
    result = model_record_2[22];
    if (result <= 0x64u)
        return call_native_int(NATIVE_SET_VEHICLE_DIRT_LEVEL, tracked_entity_slot, 3, AS_UINT32((float)(char)result * 0.0099999998), 0, 0);
    return result;
}

// Checks a marked custom id that the game does not know.
int64 is_missing_custom_part(int arg_1) {
    int64 result;

    result = 0;
    if ((arg_1 & 0xFFFF0000) == 0xFEEC0000)
        return find_vehicle_model_info(arg_1) == 0;
    return result;
}

// Checks a code in a certain range for a missing custom part.
int64 is_missing_part_code(uint16 arg_1) {
    return (uint32)(arg_1 >> 12) - 9 <= 4 && is_missing_custom_part(arg_1);
}

// ============================================================================
//  Vehicle Lookup
// ============================================================================

// Returns the model of the highlighted menu row.
int64 get_highlighted_vehicle_hash(void) {
    return get_vehicle_hash_for_row(selected_menu_row);
}

extern Vec256 ymmword_2DF5C0;

// Returns the vehicle table index of the highlighted row.
int64 get_highlighted_vehicle_index(void) {
    int64 result, i, value_1;
    float amount_1;

    result = -1;
    if ((uint32)menu_tab_depth <= 8uLL) {
        for (i = 0; menu_tab_depth != i; ++i) {
            amount_1 = ymmword_2DF5C0.m256_f32[i];
            if (LOW32(amount_1) == 159 || LOW32(amount_1) == 234)
                return result;
        }
        if (menu_page_number == 39 && (uint32)selected_vehicle_category < 0x18 &&
            (value_1 = 3LL * (uint32)selected_vehicle_category, selected_menu_row < (uint32)HIGH16(data_267d60[value_1]))) {
            return (uint32)LOW16(data_267d60[value_1]) + selected_menu_row;
        } else if (menu_page_number == 113 && selected_menu_row > 0) {
            return get_favourite_vehicle_index(selected_menu_row - 1);
        }
    }
    return result;
}

// Returns the model hash shown on a row of the vehicle lists.
int64 get_vehicle_hash_for_row(uint32 arg_1) {
    int64 result;
    uint32 value_1, value_2, vehicle_index;
    int nth_vehicle;
    int buffer_1[5];

    if (!is_menu_open || is_game_input_blocked || integrity_block_frame)
        return 0;
    result = 0;
    if ((arg_1 & 0x80000000) == 0 && !game_blocking_state_flags) {
        if (menu_page_number == 39 && (uint32)selected_vehicle_category < 0x18) {
            value_1 = HIGH16(data_267d60[3 * selected_vehicle_category]);
            if (arg_1 < value_1) {
                value_2 = LOW16(data_267d60[3 * selected_vehicle_category]) + arg_1;
                goto LABEL_15;
            }
            nth_vehicle = find_nth_vehicle_in_category(selected_vehicle_category, arg_1 - value_1);
            vehicle_index = find_vehicle_index_for_category_entry(nth_vehicle);
        } else {
            if (menu_page_number != 113 || arg_1 == 0) {
                if (menu_page_number != 125)
                    return 0;
                value_2 = -1;
                if (arg_1 < HIGH16(vehicle_list_range) && (uint32)read_list_entry_row(arg_1 + (uint16)vehicle_list_range, buffer_1, 0) &&
                    LOW16(buffer_1[0]) < 0x147u)
                    value_2 = buffer_1[1] == 0 ? -1 : LOW16(buffer_1[0]);
            LABEL_15:
                if (value_2 <= 0x146)
                    return *((uint64 *)&data_2668f0 + 2 * value_2);
                return 0;
            }
            vehicle_index = get_favourite_vehicle_index(arg_1 - 1);
        }
        value_2 = vehicle_index;
        goto LABEL_15;
    }
    return result;
}

// Finds the vehicle table index of a list entry.
int64 find_vehicle_index_for_category_entry(int nth_vehicle) {
    int64 result, i;
    uint64 *pointer_1;

    result = -1;
    if (nth_vehicle >= 0) {
        pointer_1 = &data_2668f0;
        for (i = 0; i != 327; ++i) {
            if (*pointer_1 == data_267e80[6 * (uint32)nth_vehicle])
                return (uint32)i;
            pointer_1 += 2;
        }
    }
    return result;
}

// Returns the position of the nth vehicle of a category.
int64 find_nth_vehicle_in_category(int arg_1, int arg_2) {
    int64 result;
    int value_1;
    bool value_2;

    result = 0;
    while (2) {
        value_1 = 14;
        switch ((int)result) {
        case 8:
            goto LABEL_7;
        case 9:
            value_1 = 13;
            goto LABEL_7;
        case 14:
            value_1 = 17;
            goto LABEL_7;
        case 15:
            value_1 = 19;
            goto LABEL_7;
        case 16:
            return 0xFFFFFFFFLL;
        default:
            value_1 = 16;
        LABEL_7:
            if (value_1 != arg_1 || (value_2 = arg_2 == 0, --arg_2, !value_2)) {
                result = (uint32)(result + 1);
                continue;
            }
            return result;
        }
    }
}

// Returns the vehicle table index of the nth saved vehicle.
int64 get_favourite_vehicle_index(uint32 arg_1) {
    int nth_saved_item;

    nth_saved_item = find_nth_saved_item(1, arg_1);
    if (nth_saved_item < 0)
        return -1;
    else
        return find_vehicle_index_by_hash(*(uint32 *)(favorite_vehicle_list + 32LL * (uint32)nth_saved_item + 16),
                                          *(uint32 *)(favorite_vehicle_list + 32LL * (uint32)nth_saved_item + 20));
}

// Looks up a vehicle hash in the table with a small cache.
int64 find_vehicle_index_by_hash(uint32 arg_1, int64 arg_2) {
    int64 value_1, value_2, result, value_3, value_4;
    uint64 *pointer_1;

    value_1 = arg_1;
    value_2 = arg_1 & 0x3F;
    result = vehicle_index_cache[value_2];
    value_3 = (arg_2 << 32) | value_1;
    pointer_1 = &data_2668f0;
    if (*((uint64 *)&data_2668f0 + 2 * (uint32)vehicle_index_cache[value_2]) != value_3) {
        value_4 = 0;
        result = -1;
        while (value_4 != 327) {
            if (*pointer_1 == value_3) {
                result = (uint32)value_4;
                vehicle_index_cache[value_2] = value_4;
                return result;
            }
            ++value_4;
            pointer_1 += 2;
        }
    }
    return result;
}

// Probably: steps a counter through the 327 vehicles, twelve per call.
int64 advance_vehicle_scan_index(void) {
    int64 result;
    uint32 value_1;
    int value_2, value_3;

    result = long_2e2300;
    value_1 = vehicle_spawn_int_2e22f8;
    value_2 = 12;
    value_3 = vehicle_spawn_int_2e22fc;
    while (value_2-- != 0) {
        if (value_1 >= 0x147) {
            ++value_3;
            value_1 = 0;
            vehicle_spawn_int_2e22fc = value_3;
        }
        ++value_1;
    }
    vehicle_spawn_int_2e22f8 = value_1;
    return result;
}

// Returns the index of a model in the 327 entry vehicle table, or -1.
int64 find_vehicle_table_index(int64 model_hash) {
    int64 result, i;
    uint64 *pointer_1;

    result = -1;
    if (model_hash) {
        pointer_1 = &data_2668f0;
        for (i = 0; i != 327; ++i) {
            if (*pointer_1 == model_hash)
                return (uint32)i;
            pointer_1 += 2;
        }
    }
    return result;
}

// Checks an entity's model against the vehicle table.
int64 is_known_vehicle_model(int64 arg_1) {
    int64 value_1, value_2, i;
    int64 result;
    uint32 value_3;

    value_1 = AT(uint64, arg_1, 32);
    result = 0;
    if (value_1) {
        value_2 = AT(uint64, value_1, 96);
        if (value_2) {
            value_3 = -318;
            result = 0;
            for (i = 0; i != 5232; i += 16) {
                if (*(uint64 *)((char *)&data_2668f0 + i) == value_2)
                    return value_3 < 9;
                ++value_3;
            }
        }
    }
    return result;
}

// Returns a model's name from the table or from the game.
char *get_vehicle_display_name(int arg_1) {
    int64 i, value_1;
    uint64 value_2;

    value_2 = 0xFFFFFFFF00000000LL;
    for (i = -2;; i += 16) {
        value_1 = i + 16;
        if (i == 5230)
            break;
        if (*(uint32 *)((char *)&data_2668f0 + i + 10) == arg_1)
            return (char *)&data_26eb50 + *(uint16 *)((char *)&data_2668f0 + value_1);
    }
    return (char *)game_3D1DC90(&value_2, arg_1);
}

// Returns a vehicle's name from the model table.
char *get_vehicle_name_by_hash(int arg_1) {
    int64 i, value_1;

    for (i = -2;; i += 16) {
        value_1 = i + 16;
        if (i == 5230)
            break;
        if (*(uint32 *)((char *)&data_2668f0 + i + 10) == arg_1)
            return (char *)&data_26eb50 + *(uint16 *)((char *)&data_2668f0 + value_1);
    }
    return (char *)find_or_queue_cached_entry(*(int64 *)&arg_1);
}

// Returns the translated name of a vehicle class.
int64 get_vehicle_class_name(int arg_1) {
    return (int64)translate_text(&data_26eb50[data_267d60[3 * arg_1 + 1]]);
}

// Returns the nth available vehicle of the selected class.
int64 get_nth_class_vehicle(int arg_1) {
    int64 value_1, result;
    uint64 value_2, value_3;

    value_1 = 12LL * open_vehicle_class;
    value_2 = *(uint16 *)((char *)&data_267d60 + value_1);
    value_3 = value_2 + *(uint16 *)((char *)&data_267d60 + value_1 + 2);
    result = -1;
    while (value_2 < value_3) {
        if (data_2f68e0[value_2]) {
            if (arg_1-- == 0)
                return (uint32)value_2;
        }
        ++value_2;
    }
    return result;
}

// Returns the next filled and valid save slot from an index.
int64 find_next_used_slot(int arg_1, uint32 arg_2) {
    uint64 value_1, value_2;
    int value_3;
    uint16 *pointer_1;
    uint64 *i;

    value_1 = 10;
    value_2 = arg_2;
    if (arg_1 == 1)
        value_1 = 30;
    value_3 = arg_1;
    pointer_1 = (uint16 *)(16LL * arg_2 + outfit_config_data + 26);
    for (i = (uint64 *)(1016LL * arg_2 + garage_file_buffer + 16);; i += 127) {
        if ((arg_2 & 0x80000000) != 0 || value_2 >= value_1)
            return -1;
        if (arg_1 == 1)
            break;
        if (*i)
            return (uint32)value_2;
    LABEL_11:
        ++value_2;
        pointer_1 += 8;
    }
    if (!*pointer_1)
        goto LABEL_11;
    arg_1 = value_3;
    if ((uint32)is_model_allowed(*(uint64 *)(pointer_1 - 5)))
        goto LABEL_11;
    return (uint32)value_2;
}

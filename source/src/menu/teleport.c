// ============================================================================
//  Teleport
//  Teleporting the player and vehicles: destinations, scene loading and
//  moving.
//
//  In this file:
//    Starting A Teleport                          9
//    Destinations                                 5
//    Scene Loading                                6
//    Moving Entities                              7
// ============================================================================

#include "functions.h"

// ============================================================================
//  Starting A Teleport
// ============================================================================

extern Vec256 ymmword_2E0EA0;

// Sends and receives the helper requests for saved location XML files. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 handle_teleport_xml_request() {
    int64 result, loader_file_channel, current_teleport_file_data_2;
    uint32 current_teleport_file_request;
    int value_1, value_2, value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    uint128 *current_teleport_file_data;
    uint8 *text;
    char *text_2;
    uint8 *text_3;
    int64 *pointer_1;
    char *text_4;
    uint64 buffer_1[4];

    result = get_loader_file_channel();
    current_teleport_file_request = teleport_file_request;
    if (!teleport_file_request)
        return result;
    loader_file_channel = result;
    if (!result) {
        text_2 = "needs the loader's helper";
    LABEL_13:
        text_3 = translate_text(text_2);
        result = set_spawn_status_text(&teleport_data_2ebb00, text_3, -1);
        teleport_int_2ebaf0 = 0;
    LABEL_32:
        teleport_file_request = 0;
        return result;
    }
    current_teleport_file_data = (uint128 *)teleport_file_data;
    if (!teleport_file_data) {
        current_teleport_file_data = (uint128 *)game_9D0100(16096, 16);
        teleport_file_data = (int64)current_teleport_file_data;
        if (!current_teleport_file_data) {
            text_2 = "out of memory";
            goto LABEL_13;
        }
    }
    if (teleport_int_2ebaf0) {
        result = poll_loader_file_reply(&teleport_data_2ebae8, loader_file_channel, (uint32 *)buffer_1 + 1, buffer_1);
        if ((uint32)result) {
            teleport_int_2ebaf0 = 0;
            if ((uint32)result != -1) {
                if ((int)result < 0) {
                    HIGH32(buffer_1[0]) = -60;
                    value_1 = -60;
                    write_log_line("tpxml: op %d res %d n %d bad %d", (uint8)current_teleport_file_request, -60, teleport_entry_count,
                                   AT(uint32, teleport_file_data, 8));
                } else {
                    value_1 = HIGH32(buffer_1[0]);
                    current_teleport_file_data_2 = teleport_file_data;
                    if (!HIGH32(buffer_1[0])) {
                        value_3 = 0;
                        if (AT(uint32, teleport_file_data, 4) < 0xC9u)
                            value_3 = AT(uint32, teleport_file_data, 4);
                        teleport_entry_count = value_3;
                        teleport_entry_total = AT(uint32, teleport_file_data, 12);
                        if (AT(uint8, teleport_file_data, 64) && !int_2e0e14) {
                            wide_6 = AT(uint128, teleport_file_data, 80);
                            *(uint128 *)ymmword_2E0EA0.m256_f32 = AT(uint128, teleport_file_data, 64);
                            *(uint128 *)&ymmword_2E0EA0.m256_f32[4] = wide_6;
                        }
                        write_log_line("tpxml: op %d res %d n %d bad %d", (uint8)current_teleport_file_request, 0, teleport_entry_count,
                                       AT(uint32, teleport_file_data, 8));
                        text_4 = "locations (bad files: loader.log):";
                        if (!AT(uint32, current_teleport_file_data_2, 8))
                            text_4 = "locations:";
                        text = translate_text(text_4);
                        value_2 = AT(uint32, current_teleport_file_data_2, 12);
                        goto LABEL_31;
                    }
                    write_log_line("tpxml: op %d res %d n %d bad %d", (uint8)current_teleport_file_request, HIGH32(buffer_1[0]),
                                   teleport_entry_count, AT(uint32, teleport_file_data, 8));
                    if (value_1 == -22) {
                        text = translate_text("loader update needed");
                        value_2 = -1;
                    LABEL_31:
                        result = set_spawn_status_text(&teleport_data_2ebb00, text, value_2);
                        goto LABEL_32;
                    }
                }
                text = translate_text("file error");
                value_2 = -value_1;
                goto LABEL_31;
            }
        }
    } else {
        if ((uint8)current_teleport_file_request == 11)
            pointer_1 = &long_2e0e1c;
        else
            pointer_1 = (int64 *)&current_teleport_file_data[5 * ((current_teleport_file_request >> 8) % 0xC8) + 6];
        wide_2 = *((uint128 *)pointer_1 + 1);
        wide_1 = *(uint128 *)pointer_1;
        wide_4 = *((uint128 *)pointer_1 + 3);
        wide_3 = *((uint128 *)pointer_1 + 2);
        wide_5 = *((uint128 *)pointer_1 + 4);
        current_teleport_file_data[4] = wide_4;
        current_teleport_file_data[5] = wide_5;
        current_teleport_file_data[3] = wide_3;
        current_teleport_file_data[4] = wide_4;
        current_teleport_file_data[1] = wide_1;
        current_teleport_file_data[2] = wide_2;
        return send_loader_file_request(&teleport_data_2ebae8, loader_file_channel, (uint8)current_teleport_file_request,
                                        (uint32 *)teleport_file_data, 16096, 0);
    }
    return result;
}

// Moves a ped to a spot offset from a vehicle's side.
int64 teleport_beside_vehicle(float *pointer_1, uint32 vehicle_seat_occupant) {
    int64 result;
    float amount_1, amount_2, amount_3;
    int128 wide_1;
    float buffer_1[2];

    result = get_ped_by_pool_index(vehicle_seat_occupant);
    if (result) {
        wide_1 = 0u;
        get_entity_script_handle(result, &wide_1);
        amount_1 = pointer_1[21];
        amount_2 = pointer_1[20];
        amount_3 = amount_1;
        get_entity_coords_2d(pointer_1, buffer_1);
        return set_entity_position(&wide_1, (float)(amount_3 * -3.0) + buffer_1[0], (float)(amount_2 * 3.0) + buffer_1[1],
                                   pointer_1[30] + 1.0, 1000000000.0);
    }
    return result;
}

// Teleports, using a fixed spot when the target lies in a listed area.
int64 teleport_with_area_fix(double amount_1, double amount_2, double amount_3, double amount_4) {
    int current_switched_map_part_id, value_1;
    int64 i, result;

    current_switched_map_part_id = -1;
    for (i = 24; i != 360; i += 28) {
        if (*(float *)&teleport_data_271100[i - 20] <= *(float *)&amount_1 &&
            *(float *)&amount_1 <= *(float *)&teleport_data_271100[i - 12] &&
            *(float *)&teleport_data_271100[i - 16] <= *(float *)&amount_2 &&
            *(float *)&amount_2 <= *(float *)&teleport_data_271100[i - 8] &&
            *(float *)&teleport_data_271100[i - 4] <= *(float *)&amount_3 && *(float *)&amount_3 <= *(float *)&teleport_data_271100[i]) {
            if (switched_map_part_id == teleport_data_271100[i - 24]) {
                current_switched_map_part_id = switched_map_part_id;
                break;
            }
            if (current_switched_map_part_id < 0)
                current_switched_map_part_id = teleport_data_271100[i - 24];
        }
    }
    if (current_switched_map_part_id < 0 || map_switch_state || is_map_teleport_pending)
        return teleport_player_to_coords(amount_1, amount_2, amount_3, amount_4);
    value_1 = current_switched_map_part_id + 1;
    result = (uint32)(current_switched_map_part_id + 2);
    int_2e23bc = LOW32(amount_1);
    teleport_int_2e23c0 = LOW32(amount_2);
    teleport_int_2e23c4 = LOW32(amount_3);
    int_2e23c8 = value_1;
    int_2e23cc = result;
    return result;
}

// Teleports the player to a point.
int64 teleport_player_to_coords(double amount_1, double amount_2, double amount_3, double amount_4) {
    return start_teleport(amount_1, amount_2, *(float *)&amount_4, *(float *)&amount_3 + 1.0, *(float *)&amount_3, *(float *)&amount_1,
                          *(float *)&amount_2, *(float *)&amount_3);
}

// Teleports to an X and Y with the height found on arrival.
int64 teleport_to_map_point(float amount_1, float amount_2) {
    int64 result;
    int128 model_hash;
    float amount_3, amount_4;
    uint8 *text;
    float buffer_1[3];

    amount_3 = amount_2;
    amount_4 = amount_1;
    if ((uint32)get_player_position(&model_hash, buffer_1)) {
        result = start_teleport(AS_DOUBLE((uint64)LOW32(amount_4)), AS_DOUBLE((uint64)LOW32(amount_3)), 1000000000.0, 1000.0, 40.0,
                                buffer_1[0], buffer_1[1], buffer_1[2]);
    } else {
        text = translate_text("No player");
        result = show_refusal_message(text);
    }
    DWORD2(teleport_state) = 1;
    return result;
}

// Teleports to a stored location entry.
int64 teleport_to_saved_location(float *pointer_1) {
    float amount_1, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10;
    double amount_2, amount_3;
    int player_position;
    int128 model_hash;
    uint32 buffer_1[3];

    amount_1 = pointer_1[2];
    *(uint64 *)&amount_2 = *(uint32 *)pointer_1;
    *(uint64 *)&amount_3 = *((uint32 *)pointer_1 + 1);
    if (amount_1 <= -99999.0) {
        amount_8 = pointer_1[2];
        amount_9 = *(float *)&amount_2;
        amount_10 = *(float *)&amount_3;
        player_position = get_player_position(&model_hash, buffer_1);
        amount_7 = amount_10;
        amount_6 = amount_9;
        amount_1 = amount_8;
        if (player_position) {
            amount_6 = *(float *)buffer_1;
            amount_7 = *(float *)&buffer_1[1];
            amount_1 = *(float *)&buffer_1[2];
        }
        *(uint64 *)&amount_2 = *(uint32 *)pointer_1;
        *(uint64 *)&amount_3 = *((uint32 *)pointer_1 + 1);
        amount_5 = 40.0;
        amount_4 = 1000.0;
    } else {
        amount_4 = amount_1 + 2.0;
        amount_5 = amount_1 + 1.0;
        amount_6 = *pointer_1;
        amount_7 = pointer_1[1];
    }
    return start_teleport(amount_2, amount_3, pointer_1[3], amount_4, amount_5, amount_6, amount_7, amount_1);
}

// Probes the ground at a teleport target and lands or starts a scene load.
int64 probe_teleport_ground(uint64 *pointer_1, int arg_1, int arg_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 current_teleport_target_xy, entity, result, value_2, value_3, value_4;
    int128 current_teleport_target_xy_2, current_teleport_target_xy_3, current_teleport_target_xy_4, wide_1, wide_2, wide_3,
        current_teleport_target_xy_5;
    int32 value_1;
    Vec128 vector_2;
    uint128 buffer_1[2];
    uint64 buffer_2[4];

    current_teleport_target_xy = teleport_target_xy;
    current_teleport_target_xy_5 = (uint64)teleport_target_xy;
    if (arg_2 == 1 && arg_1 != 0) {
        vector_2 = vector_1;
        entity = get_entity_from_handle(pointer_1);
        current_teleport_target_xy = current_teleport_target_xy_5;
        if (!entity || AT(uint8, entity, 48) != 2 || (uint8)(AT(uint8, entity, 250) - 9) >= 2u) {
            *(uint64 *)&current_teleport_target_xy_2 = current_teleport_target_xy_5;
            DWORD2(current_teleport_target_xy_2) = vector_2.m128_i32[0];
            HIGH32(current_teleport_target_xy_2) = 0;
            current_teleport_target_xy_4 = current_teleport_target_xy_2;
            *(uint64 *)&wide_1 = &wide_2;
            *((uint64 *)&wide_1 + 1) = buffer_2;
            value_2 = 1;
            value_3 = 1077936128;
            LOW32(buffer_2[0]) = 0;
            value_4 = 0;
            wide_2 = 0u;
            wide_3 = 0u;
            memset(buffer_1, 0, sizeof(buffer_1));
            result = call_native_guarded(NATIVE_GET_CLOSEST_VEHICLE_NODE_WITH_HEADING, &current_teleport_target_xy_4, 7u, buffer_1);
            if (*(uint64 *)&buffer_1[0]) {
                teleport_target_xy = wide_2;
                *((float *)&teleport_heading_values + 1) = *((float *)&wide_2 + 2) + 3.0;
                *(float *)&teleport_heading_values = *(float *)buffer_2 * 0.017453291;
                int_2df7a0 = 0;
                return result;
            }
            current_teleport_target_xy = current_teleport_target_xy_5;
            vector_1 = vector_2;
        }
    }
    teleport_target_xy = current_teleport_target_xy;
    int_2df7e0 = vector_1.m128_i32[0];
    vector_1.m128_f32[0] = vector_1.m128_f32[0] + 1.0;
    current_teleport_target_xy_4 = 0u;
    wide_1 = 0u;
    vector_2 = vector_1;
    value_1 = vector_1.m128_i32[0];
    *(uint64 *)&current_teleport_target_xy_3 = current_teleport_target_xy;
    DWORD2(current_teleport_target_xy_3) = value_1;
    HIGH32(current_teleport_target_xy_3) = 0;
    buffer_1[0] = current_teleport_target_xy_3;
    call_native_guarded(NATIVE_GET_INTERIOR_AT_COORDS, buffer_1, 2u, &current_teleport_target_xy_4);
    HIGH32(teleport_probe_state) = current_teleport_target_xy_4;
    if (!(uint32)current_teleport_target_xy_4 || int_2df7a8)
        return land_after_teleport(pointer_1, arg_1, *(float *)&current_teleport_target_xy_5, *((float *)&current_teleport_target_xy_5 + 1),
                                   vector_2.m128_f32[0]);
    buffer_2[0] = (uint32)current_teleport_target_xy_4;
    wide_2 = 0u;
    wide_3 = 0u;
    result = call_native_guarded(NATIVE_PIN_INTERIOR_IN_MEMORY, buffer_2, 1u, &wide_2);
    DWORD1(teleport_state) = 1;
    LOW32(teleport_probe_state) = 0;
    return result;
}

// Records a teleport destination and heading, loads the scene and logs it.
int64 start_teleport(double amount_1, double amount_2, float amount_3, float amount_4, float amount_5, float amount_6, float amount_7,
                     float amount_8) {
    int64 player_ped;
    float amount_9, amount_10, amount_11, amount_12, amount_13, amount_14, amount_15, amount_16;
    int64 buffer_1[2];
    uint64 job_entity[3];

    amount_9 = amount_5;
    amount_10 = *(float *)&amount_2;
    amount_11 = *(float *)&amount_1;
    if (!(uint32)teleport_state) {
        amount_12 = amount_8;
        amount_13 = amount_4;
        amount_14 = amount_7;
        amount_15 = amount_6;
        amount_16 = amount_3;
        player_ped = get_player_ped(job_entity);
        amount_3 = amount_16;
        amount_6 = amount_15;
        amount_7 = amount_14;
        amount_4 = amount_13;
        amount_8 = amount_12;
        if (player_ped) {
            get_vehicle_or_self_entity(job_entity, buffer_1);
            record_trailer_chain(buffer_1);
            amount_3 = amount_16;
            amount_6 = amount_15;
            amount_7 = amount_14;
            amount_4 = amount_13;
            amount_8 = amount_12;
        }
    }
    LOW32(block_2df7f0) = 0;
    teleport_state = 1u;
    teleport_probe_state = 0;
    int_2df7a0 = 0;
    int_2df7a8 = 0;
    *(float *)&teleport_target_xy = amount_11;
    *((float *)&teleport_target_xy + 1) = amount_10;
    *(float *)&teleport_heading_values = amount_3;
    *((float *)&teleport_heading_values + 1) = amount_4;
    *((float *)&teleport_heading_values + 2) = amount_9;
    *((float *)&teleport_heading_values + 3) = amount_6;
    *(float *)&teleport_extra_value = amount_7;
    *((float *)&teleport_extra_value + 1) = amount_8;
    write_log_line("tp to %d %d probe %d hold %d", (int)amount_11, (int)amount_10, (int)amount_4, (int)amount_9);
    delete_preview_entity();
    request_scene_load_at(AS_DOUBLE((uint64)LOW32(amount_11)), AS_DOUBLE((uint64)LOW32(amount_10)), AS_DOUBLE((uint64)LOW32(amount_9)));
    return play_ui_sound(3);
}

// Calls the position jump with the stored free camera coordinates.
int64 teleport_to_free_camera(void) {
    return move_focus_to_point((float *)&free_camera_position_xy);
}

// ============================================================================
//  Destinations
// ============================================================================

// Reads the coordinates of the map waypoint.
int64 get_waypoint_position(uint32 *pointer_1) {
    int64 game_global_pointer, result;

    game_global_pointer = read_game_global_pointer(GAME_B392958);
    result = 0;
    if (game_global_pointer) {
        if (!AT(uint8, game_global_pointer, 330)) {
            *pointer_1 = AT(uint32, game_global_pointer, 208);
            pointer_1[1] = AT(uint32, game_global_pointer, 212);
            return 1;
        }
    }
    return result;
}

// Probably: finds another map marker than the waypoint and returns its position.
int64 get_mission_marker_position(uint32 *pointer_1) {
    int64 game_global_pointer, game_global_pointer_2, vehicle_pool_entry, vehicle_pool_entry_2, vehicle_pool_entry_3, game_global_pointer_3,
        vehicle_pool_entry_4;
    int value_1;
    uint32 value_2, i;

    game_global_pointer = read_game_global_pointer(GAME_B392958);
    value_1 = (*(uint64 *)GAME_B393110);
    game_global_pointer_2 = game_global_pointer;
    vehicle_pool_entry = get_vehicle_pool_entry((*(uint64 *)GAME_B393110) >> 8);
    value_2 = 0;
    vehicle_pool_entry_2 = 0;
    if (vehicle_pool_entry && AT(uint32, vehicle_pool_entry, 320) == value_1)
        vehicle_pool_entry_2 = vehicle_pool_entry;
    vehicle_pool_entry_3 = 0;
    if (vehicle_pool_entry_2 != game_global_pointer_2)
        vehicle_pool_entry_3 = vehicle_pool_entry_2;
    game_global_pointer_3 = read_game_global_pointer(GAME_EB69488);
    if (game_global_pointer_3)
        value_2 = AT(uint32, game_global_pointer_3, 12);
    for (i = 0; !vehicle_pool_entry_3 && i < value_2; ++i) {
        vehicle_pool_entry_4 = get_vehicle_pool_entry(i);
        if (!vehicle_pool_entry_4)
            goto LABEL_15;
        vehicle_pool_entry_3 = 0;
        if (vehicle_pool_entry_4 == game_global_pointer_2)
            continue;
        if (AT(uint32, vehicle_pool_entry_4, 136) == 408396114 || (AT(uint8, vehicle_pool_entry_4, 276) & 8) != 0)
            vehicle_pool_entry_3 = vehicle_pool_entry_4;
        else
        LABEL_15:
            vehicle_pool_entry_3 = 0;
    }
    if (!vehicle_pool_entry_3)
        return 0;
    *pointer_1 = AT(uint32, vehicle_pool_entry_3, 208);
    pointer_1[1] = AT(uint32, vehicle_pool_entry_3, 212);
    return 1;
}

// Gets the waypoint, a point ahead or the aimed-at point.
int64 find_destination_point(int64 arg_1, int64 model_hash, int arg_2, float *pointer_1) {
    float amount_1, amount_2;
    int64 i;
    uint32 value_1;
    uint8 *text;
    uint8 *text_2;
    float buffer_1[3];
    float buffer_2[3];
    float buffer_3[11];

    if (is_destination_from_waypoint && !(uint32)get_waypoint_position(pointer_1)) {
        text_2 = translate_text("Set a waypoint on the map first");
        show_refusal_message(text_2);
        return 0;
    } else {
        get_camera_position_rotation(buffer_1, buffer_2);
        if (arg_2 && !is_destination_from_waypoint) {
            *pointer_1 = (float)(25.0 * buffer_2[0]) + *(float *)arg_1;
            pointer_1[1] = (float)(25.0 * buffer_2[1]) + AT(float, arg_1, 4);
        }
        if (is_destination_from_waypoint | arg_2) {
            if (is_destination_from_waypoint)
                amount_1 = 1000.0;
            else
                amount_1 = AT(float, arg_1, 8) + 50.0;
            if ((uint32)get_ground_height_at(buffer_3, AS_DOUBLE((uint64) * (uint32 *)pointer_1),
                                             AS_DOUBLE((uint64) * ((uint32 *)pointer_1 + 1)), amount_1) == 2)
                amount_2 = buffer_3[0];
            else
                amount_2 = AT(float, arg_1, 8) + -1.0;
            pointer_1[2] = amount_2;
            return 1;
        }
        for (i = 0; i != 3; ++i)
            buffer_3[i] = (float)(300.0 * buffer_2[i]) + buffer_1[i];
        value_1 = 0;
        if ((uint32)cast_ray((int)buffer_1, (int)buffer_3, 23, model_hash, (int)pointer_1, 0))
            return 1;
        text = translate_text("Nothing in sight");
        show_refusal_message(text);
    }
    return value_1;
}

// Formats a saved place name with its source kind in brackets.
int64 format_place_label(int64 text, uint32 *pointer_1) {
    uint32 value_1;
    int64 result, value_2;
    int animation_table_index;
    uint8 *append_string_2;
    uint8 *text_2;
    uint8 *append_string_3;

    value_1 = pointer_1[2];
    if ((value_1 & 3) != 0 || (animation_table_index = find_animation_table_index(*pointer_1, pointer_1[1]), animation_table_index < 0))
        result = (int64)append_string((uint8 *)text, (uint8 *)pointer_1 + 12);
    else
        result = copy_animation_label(text, 0x28u, animation_table_index);
    if ((pointer_1[2] & 3) != 2) {
        append_string_2 = append_string((uint8 *)result, " (");
        value_2 = 0;
        if ((uint8)((uint8)value_1 >> 4) < 7u)
            value_2 = (uint8)value_1 >> 4;
        text_2 = translate_text((uint8 *)&teleport_data_281730 + *((int *)&teleport_data_281730 + value_2));
        append_string_3 = append_string(append_string_2, text_2);
        return (int64)append_string(append_string_3, ")");
    }
    return result;
}

// Returns the squared distance to a stored point.
float get_distance_squared_from_stored(float amount_1, float amount_2) {
    return (float)((float)(amount_1 - *(float *)&int_2f3ae4) * (float)(amount_1 - *(float *)&int_2f3ae4)) +
           (float)((float)(amount_2 - *(float *)&int_2f3ae8) * (float)(amount_2 - *(float *)&int_2f3ae8));
}

// ============================================================================
//  Scene Loading
// ============================================================================

// Finishes a teleport at the ground position, restoring velocity and heading and logging timing.
int64 land_after_teleport(int64 tracked_entity_slot, int arg_1, float amount_1, float amount_2, float amount_3) {
    int64 result, value_1;
    int128 wide_1, wide_2;
    float amount_4, amount_5, amount_6;
    uint128 buffer_1[2];

    amount_4 = amount_3;
    amount_5 = amount_2;
    amount_6 = amount_1;
    write_log_line("tp land %d %d %d veh %d stage %d f%d, %u frames from start, scene %d loaded after %u", (int)amount_1, (int)amount_2,
                   (int)amount_3, arg_1, DWORD1(teleport_state), teleport_probe_state, menu_frame_counter - int_2df7b8, scene_load_handle,
                   int_2df7bc);
    stop_held_native_effect();
    stop_and_place_entity(tracked_entity_slot, AS_DOUBLE((uint64)LOW32(amount_1)), AS_DOUBLE((uint64)LOW32(amount_2)),
                          AS_DOUBLE((uint64)LOW32(amount_3)));
    buffer_1[0] = *(uint128 *)tracked_entity_slot;
    buffer_1[1] = 0u;
    if (arg_1) {
        value_1 = 0;
        wide_1 = 0u;
        wide_2 = 0u;
        call_native_guarded(NATIVE_SET_VEHICLE_ON_GROUND_PROPERLY, buffer_1, 5u, &wide_1);
        move_entity_with_trailers((int128 *)tracked_entity_slot, 1, amount_6, amount_5, amount_4);
    } else {
        wide_1 = 0u;
        wide_2 = 0u;
        call_native_guarded(NATIVE_CLEAR_PED_TASKS_IMMEDIATELY, buffer_1, 4u, &wide_1);
    }
    get_game_timer_value();
    LOW32(teleport_state) = 0;
    block_2df7f0 = 0x96u;
    teleport_preview_entity = 0u;
    *(float *)&long_2df810 = amount_6;
    *((float *)&long_2df810 + 1) = amount_5;
    int_2df818 = LOW32(amount_4);
    teleport_data_2df81c = AS(uint128, v_shufps((Vec128)teleport_heading_values, (Vec128)(uint64)teleport_extra_value, 76));
    teleport_int_2df82c = 0;
    result = int_2df7a4 | (uint32)long_2ca1bc;
    if (!(int_2df7a4 | (uint32)long_2ca1bc)) {
        call_native_int(NATIVE_SET_ENTITY_SHOULD_FREEZE_WAITING_ON_COLLISION, (int128 *)tracked_entity_slot, 3, 1, 0, 0);
        *(uint64 *)&teleport_preview_entity = *(uint64 *)tracked_entity_slot;
        result = AT(uint64, tracked_entity_slot, 8);
        *((uint64 *)&teleport_preview_entity + 1) = result;
    }
    return result;
}

// Probably: asks a script function about a position and returns its yes or no.
int64 is_position_scene_ready(double amount_1, double amount_2, double amount_3) {
    uint8 buffer_1[32];
    uint32 buffer_2[8];

    buffer_2[0] = LOW32(amount_1);
    buffer_2[1] = LOW32(amount_2);
    buffer_2[2] = LOW32(amount_3);
    buffer_2[3] = 0;
    memset(buffer_1, 0, sizeof(buffer_1));
    call_native_guarded(NATIVE_HAS_COLLISION_LOADED_AROUND_POSITION, buffer_2, 2u, buffer_1);
    return buffer_1[0] & 1;
}

// Starts loading the world around a target position and times it.
int64 request_scene_load_at(double amount_1, double amount_2, double amount_3) {
    int64 result;
    int128 wide_1;
    uint32 buffer_1[4];
    uint8 buffer_2[48];

    wide_1 = 0u;
    buffer_1[0] = LOW32(amount_1);
    buffer_1[1] = LOW32(amount_2);
    buffer_1[2] = LOW32(amount_3);
    buffer_1[3] = 0;
    memset(buffer_2, 0, 32);
    call_native_guarded(NATIVE_SET_FOCUS_POS_AND_VEL, buffer_1, 4u, buffer_2);
    stop_held_native_effect();
    *(uint64 *)&wide_1 = 1101004800;
    *((uint64 *)&wide_1 + 1) = 1;
    int_2df7b8 = menu_frame_counter;
    int_2df7bc = 0;
    result = call_native_no_result_buffer(NATIVE_LOAD_SCENE_START_SPHERE, buffer_1, 4) & 1;
    scene_load_handle = result;
    return result;
}

// Probably: passes a position to the helper that moves there.
int64 move_focus_to_point(float *pointer_1) {
    int value_1, value_2, value_3;

    value_1 = *(uint32 *)pointer_1;
    value_2 = *((uint32 *)pointer_1 + 1);
    value_3 = *((uint32 *)pointer_1 + 2);
    is_spooner_camera_active = 0;
    ++game_native_call_count;
    is_camera_focus_moved = 0;
    finish_pending_load_scene();
    return teleport_player_to_coords(AS_DOUBLE(value_1), AS_DOUBLE(value_2), AS_DOUBLE(value_3), AS_DOUBLE(1315859240));
}

// Probably: ends a pending state-5 request and stops the related streaming-style natives.
int64 finish_pending_load_scene() {
    int64 result, value_1, value_3, value_4;
    bool value_2;
    Vec256 vector_1;
    int128 current_camera_working_data, wide_1;

    result = (uint32)camera_view_mode;
    if (camera_view_mode == 5 && is_sky_camera_updating) {
        *(uint64 *)&current_camera_working_data = 0;
        value_1 = 1200;
        value_2 = integrity_block_frame == 0;
        if (integrity_block_frame)
            value_1 = 0;
        *((uint64 *)&current_camera_working_data + 1) = integrity_block_frame == 0;
    } else {
        value_2 = 0;
        value_1 = 0;
        current_camera_working_data = 0u;
    }
    value_3 = value_1;
    value_4 = 1;
    wide_1 = 0u;
    memset(&vector_1, 0, sizeof(vector_1));
    if (camera_view_mode) {
        release_expired_scene_handle(1);
        if ((uint32)call_native_one_argument(NATIVE_DOES_CAM_EXIST, camera_working_data)) {
            if (camera_view_setup_step < 10 || (uint32)call_native_one_argument(NATIVE_IS_CAM_RENDERING, camera_working_data))
                call_native_guarded(NATIVE_RENDER_SCRIPT_CAMS, &current_camera_working_data, 6u, &vector_1);
            *(uint64 *)&current_camera_working_data = camera_working_data;
            *((uint64 *)&current_camera_working_data + 1) = 1;
            if (value_2) {
                load_scene_started_at = camera_working_data;
                teleport_int_2edb14 = menu_frame_counter;
            } else {
                call_native_guarded(NATIVE_DESTROY_CAM, &current_camera_working_data, 2u, &vector_1);
            }
        }
        result = camera_view_mode & 0xFFFFFFFB;
        if ((uint32)result == 1)
            result = call_native_guarded(NATIVE_CLEAR_FOCUS, 0, 0, &vector_1);
        camera_view_mode = 0;
    }
    return result;
}

// Probably: after a delay or when forced, stops the stored native handle and clears it.
void release_expired_scene_handle(int arg_1) {
    int current_load_scene_started_at;
    uint32 value_1;
    Vec256 vector_1;
    uint64 buffer_1[4];

    current_load_scene_started_at = load_scene_started_at;
    memset(&vector_1, 0, sizeof(vector_1));
    buffer_1[0] = load_scene_started_at;
    buffer_1[1] = 1;
    if (load_scene_started_at) {
        if (arg_1 || (value_1 = menu_frame_counter - teleport_int_2edb14, value_1 >= (uint32)scale_by_frame_rate(42))) {
            if ((uint32)call_native_one_argument(NATIVE_DOES_CAM_EXIST, current_load_scene_started_at))
                call_native_guarded(NATIVE_DESTROY_CAM, buffer_1, 2u, &vector_1);
            load_scene_started_at = 0;
        }
    }
}

// ============================================================================
//  Moving Entities
// ============================================================================

// Moves an entity to coordinates with a heading.
int64 set_entity_position(int128 *pointer_1, float amount_1, float amount_2, float amount_3, float atan2) {
    int128 wide_1, wide_2, atan2_2, wide_3;
    float amount_4, amount_5, amount_6;
    int value_1;
    uint8 buffer_1[32];

    atan2_2 = 0u;
    wide_3 = 0u;
    wide_1 = *pointer_1;
    memset(buffer_1, 0, sizeof(buffer_1));
    wide_2 = wide_1;
    amount_4 = amount_1;
    amount_5 = amount_2;
    amount_6 = amount_3;
    value_1 = 0;
    *(float *)&atan2_2 = atan2;
    return call_native_guarded(NATIVE_SET_ENTITY_COORDS_AND_HEADING_NO_OFFSET, &wide_2, 8u, buffer_1);
}

// Returns an entity handle, replaced by its vehicle when it is in one.
int64 get_vehicle_or_self_entity(uint64 *model_hash, uint64 *pointer_1) {
    int64 result;
    int128 wide_1;

    *pointer_1 = *model_hash;
    pointer_1[1] = model_hash[1];
    result = get_ped_vehicle((int128 *)model_hash, &wide_1);
    if (result)
        *(uint128 *)pointer_1 = wide_1;
    return result;
}

// Zeroes an entity's velocity and moves it, with its trailers, to a position.
int64 stop_and_place_entity(int64 tracked_entity_slot, double amount_1, double amount_2, double amount_3) {
    int64 result, text;
    int value_1;
    float amount_4, amount_5, amount_6;

    amount_4 = *(float *)&amount_3;
    amount_5 = *(float *)&amount_2;
    amount_6 = *(float *)&amount_1;
    set_entity_position((int128 *)tracked_entity_slot, *(float *)&amount_1, *(float *)&amount_2, *(float *)&amount_3,
                        *(float *)&teleport_heading_values);
    value_1 = 0;
    text = 0;
    call_native_with_position(NATIVE_SET_ENTITY_VELOCITY, (int128 *)tracked_entity_slot, 4, &text, 0, 0);
    move_entity_with_trailers((int128 *)tracked_entity_slot, 0, amount_6, amount_5, amount_4);
    return result;
}

// Probably: calls a script function with a position vector.
int64 call_position_query_native(double amount_1, float amount_2, float amount_3) {
    uint8 buffer_1[32];
    float buffer_2[4];

    buffer_2[0] = *(float *)&amount_1;
    buffer_2[1] = amount_2;
    buffer_2[2] = amount_3;
    buffer_2[3] = 0.0;
    memset(buffer_1, 0, sizeof(buffer_1));
    return call_native_guarded(NATIVE_REQUEST_ADDITIONAL_COLLISION_AT_COORD, buffer_2, 2u, buffer_1);
}

// Moves an entity to coordinates and repositions its recorded trailer chain.
void move_entity_with_trailers(int128 *tracked_entity_slot, int arg_1, float amount_1, float amount_2, float amount_3) {
    int64 entity, value_1, value_2, value_3, value_4, value_5, text, value_7;
    uint128 wide_1, wide_3, wide_4;
    float amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14, amount_15,
        amount_16;
    double atan2_approx_2;
    int vehicle_trailer, value_6;
    int128 wide_2, model_hash;
    int128 *tracked_entity_slot_2;
    float *pointer_1;
    int128 *tracked_entity_slot_3;
    uint128 buffer_1[2];
    int128 *tracked_entity_slot_4;

    amount_10 = amount_3;
    amount_11 = amount_2;
    amount_12 = amount_1;
    if (trailer_chain_entities[0]) {
        if (*(uint64 *)tracked_entity_slot == teleport_long_2e2338 && *((uint64 *)tracked_entity_slot + 1) == teleport_long_2e2340) {
            tracked_entity_slot_4 = tracked_entity_slot;
            entity = get_entity_from_handle(tracked_entity_slot);
            value_6 = 0;
            text = 0;
            if (entity) {
                if ((uint32)get_horizontal_forward_vector(entity, &value_7)) {
                    LOW32(wide_1) = 0x80000000;
                    DWORD1(wide_1) = 0x80000000;
                    DWORD2(wide_1) = 0x80000000;
                    HIGH32(wide_1) = 0x80000000;
                    tracked_entity_slot_2 = (int128 *)&teleport_data_2e2348;
                    pointer_1 = (float *)&teleport_data_2e2388;
                    value_1 = 0;
                    amount_16 = *(float *)&value_7;
                    wide_3 = wide_1;
                    wide_2 = HIGH32(value_7);
                    wide_4 = HIGH32(value_7) ^ wide_1;
                    while (1) {
                        if (value_1 >= trailer_chain_entities[0] || !get_entity_from_handle(tracked_entity_slot_2))
                            return;
                        amount_4 = *(pointer_1 - 3);
                        amount_5 = (float)(amount_4 * *(float *)&wide_4) + (float)((float)(amount_16 * *(pointer_1 - 4)) + amount_12);
                        amount_6 = (float)(*(float *)&wide_2 * *(pointer_1 - 4)) + (float)((float)(amount_16 * amount_4) + amount_11);
                        amount_13 = amount_5;
                        amount_7 = *pointer_1;
                        amount_8 = amount_10 + *(pointer_1 - 2);
                        amount_15 = amount_6;
                        amount_9 = *(pointer_1 - 1);
                        amount_14 = amount_8;
                        HIGH32(value_2) = DWORD1(wide_2);
                        *(float *)&value_2 = (float)(amount_16 * amount_9) - (float)(*(float *)&wide_2 * amount_7);
                        atan2_approx_2 =
                            AS(double, atan2_approx(AS(vec_f4, AS_DOUBLE(value_2 ^ wide_3)),
                                                    AS(vec_f4, (float)(amount_16 * amount_7) + (float)(*(float *)&wide_2 * amount_9))));
                        set_entity_position(tracked_entity_slot_2, amount_13, amount_15, amount_14, *(float *)&atan2_approx_2);
                        call_native_with_position(NATIVE_SET_ENTITY_VELOCITY, tracked_entity_slot_2, 4, &text, 0, 0);
                        if (arg_1) {
                            tracked_entity_slot_3 = tracked_entity_slot_2 - 1;
                            if (!value_1)
                                tracked_entity_slot_3 = tracked_entity_slot_4;
                            buffer_1[0] = *tracked_entity_slot_2;
                            buffer_1[1] = 0u;
                            value_5 = 0;
                            call_native_no_result_buffer(NATIVE_SET_VEHICLE_ON_GROUND_PROPERLY, buffer_1, 5);
                            vehicle_trailer = get_vehicle_trailer(tracked_entity_slot_3, &model_hash);
                            value_3 = *(uint64 *)tracked_entity_slot_2;
                            if (!vehicle_trailer) {
                                value_4 = *((uint64 *)tracked_entity_slot_2 + 1);
                            LABEL_16:
                                call_native_int(NATIVE_ATTACH_VEHICLE_TO_TRAILER, tracked_entity_slot_3, 5, value_3, value_4, 0);
                                goto LABEL_17;
                            }
                            value_4 = *((uint64 *)tracked_entity_slot_2 + 1);
                            if (model_hash != JOIN128(value_4, value_3))
                                goto LABEL_16;
                        }
                    LABEL_17:
                        ++value_1;
                        ++tracked_entity_slot_2;
                        pointer_1 += 5;
                    }
                }
            }
        }
    }
}

// Normalizes an entity's forward vector and reports whether it is usable.
int64 get_horizontal_forward_vector(int64 entity, uint64 *pointer_1) {
    Vec128 vector_1, vector_2;
    int64 result;
    float amount_1;

    vector_1 = (Vec128)AT(uint64, entity, 80);
    result = 0;
    amount_1 = sqrtf((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) + AS_FLOAT(v_mulps(vector_1, vector_1).m128_i32[1]));
    vector_2.m128_f32[0] = amount_1;
    if (amount_1 > 0.0099999998) {
        vector_2.m128_f32[1] = amount_1;
        vector_2.m128_f32[2] = amount_1;
        vector_2.m128_f32[3] = amount_1;
        *pointer_1 = v_divps(vector_1, vector_2).m128_u64[0];
        return 1;
    }
    return result;
}

extern _UNKNOWN __SET_PAIR__;

// Records the trailers attached behind a vehicle with their offsets before teleporting.
int64 record_trailer_chain(int64 *pointer_1) {
    int64 entity, entity_2, result, value_3, value_4, value_9;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11;
    uint64 value_1, value_7, value_8, value_10;
    int value_2;
    float amount_1;
    int32 value_5, value_6;
    int64 *pointer_2;
    int *pointer_3;
    int64 *pointer_4;

    entity = get_entity_from_handle(pointer_1);
    trailer_chain_entities[0] = 0;
    entity_2 = entity;
    teleport_long_2e2338 = *pointer_1;
    result = pointer_1[1];
    teleport_long_2e2340 = result;
    if (entity_2) {
        if (AT(uint8, entity_2, 48) == 2) {
            result = get_horizontal_forward_vector(entity_2, &value_9);
            if ((uint32)result) {
                get_entity_coords_2d(entity_2, (float *)&value_7);
                vector_1.m128_i32[0] = value_9;
                vector_1.m128_i32[1] = value_9;
                ((long (*)())__SET_PAIR__)(vector_2.m128_u32[0], vector_1.m128_u32[2], value_9);
                value_1 = value_9;
                vector_2.m128_i32[1] = HIGH32(value_1);
                vector_1.m128_i32[3] = value_1;
                vector_2.m128_i32[2] = HIGH32(value_9);
                vector_2.m128_i32[3] = HIGH32(value_9);
                value_2 = 0;
                vector_8 = (Vec128)value_7;
                vector_9 = vector_1;
                vector_1.m128_i32[0] = 0x80000000;
                vector_1.m128_i32[1] = 0x80000000;
                vector_1.m128_i32[2] = 0x80000000;
                vector_1.m128_i32[3] = 0x80000000;
                vector_10 = vector_2;
                vector_11 = vector_1;
                pointer_4 = pointer_1;
                while (value_2 <= 2) {
                    result = get_vehicle_trailer(pointer_1, &trailer_chain_entities[4 * value_2 + 6]);
                    value_2 = trailer_chain_entities[0];
                    if (!(uint32)result)
                        goto LABEL_13;
                    value_3 = trailer_chain_entities[0];
                    result = get_entity_from_handle(&trailer_chain_entities[4 * trailer_chain_entities[0] + 6]);
                    if (!result) {
                        value_2 = trailer_chain_entities[0];
                    LABEL_13:
                        if (!value_2)
                            return result;
                        return write_log_line("tp trailer chain %d", value_2);
                    }
                    value_4 = result;
                    result = get_horizontal_forward_vector(result, &value_8);
                    value_2 = trailer_chain_entities[0];
                    if (!(uint32)result)
                        goto LABEL_13;
                    if (*(uint64 *)&trailer_chain_entities[4 * trailer_chain_entities[0] + 6] == *pointer_4) {
                        result = *(uint64 *)&trailer_chain_entities[4 * trailer_chain_entities[0] + 8];
                        if (result == pointer_4[1])
                            goto LABEL_13;
                    }
                    pointer_2 = (int64 *)&trailer_chain_entities[4 * trailer_chain_entities[0] + 6];
                    pointer_3 = &trailer_chain_entities[5 * value_3 + 18];
                    get_entity_coords_2d(value_4, (float *)&value_10);
                    vector_3 = vector_10;
                    vector_4 = vector_9;
                    vector_5 = (Vec128)value_8;
                    ++value_2;
                    pointer_1 = pointer_2;
                    value_10 = v_subps((Vec128)value_10, vector_8).m128_u64[0];
                    amount_1 =
                        (float)(vector_9.m128_f32[0] * *((float *)&value_10 + 1)) - (float)(vector_10.m128_f32[0] * *(float *)&value_10);
                    value_5 = value_8 ^ vector_11.m128_i32[0];
                    *(float *)pointer_3 =
                        (float)(vector_9.m128_f32[0] * *(float *)&value_10) + (float)(*((float *)&value_10 + 1) * vector_10.m128_f32[0]);
                    vector_6.m128_i32[0] = vector_5.m128_i32[1];
                    *(uint64 *)((char *)vector_6.m128_u64 + 4) = JOIN64(vector_5.m128_u32[3], vector_5.m128_u32[1]);
                    vector_6.m128_i32[3] = vector_5.m128_i32[3];
                    *((float *)pointer_3 + 1) = amount_1;
                    value_6 = value_5;
                    vector_7 = vector_6;
                    vector_7.m128_i32[1] = value_6;
                    *((float *)pointer_3 + 2) = AT(float, value_4, 120) - AT(float, entity_2, 120);
                    AT(uint64, pointer_3, 3) = v_fmadd231ps(v_mulps(vector_3, vector_7), vector_4, vector_5).m128_u64[0];
                    trailer_chain_entities[0] = value_2;
                }
                return write_log_line("tp trailer chain %d", value_2);
            }
        }
    }
    return result;
}

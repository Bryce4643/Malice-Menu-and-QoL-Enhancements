// ============================================================================
//  Online Combat
//  Online fights: sending and replaying shots, hits, projectiles and vehicle
//  impacts.
//
//  In this file:
//    Outgoing Hits                                8
//    Replaying Hits                               21
//    Weapons And Aiming                           10
//    Vehicle Impacts                              9
//    Projectiles                                  23
//    Helpers                                      16
// ============================================================================

#include "functions.h"

// ============================================================================
//  Outgoing Hits
// ============================================================================

// Queues a pending hit on a target with its position and clears it.
void flush_pending_hit_event(char *remote_projectile) {
    int64 hit_target_slot, hit_target_slot_2;
    int16 value_1;
    uint8 value_2;
    int value_3;
    char is_hit_object_breakable_2;
    uint8 buffer_1[28];
    uint8 buffer_2[52];

    if (remote_projectile[1] == 2) {
        hit_target_slot = resolve_hit_target_slot(remote_projectile);
        if (hit_target_slot) {
            hit_target_slot_2 = hit_target_slot;
            ((int64 (*)())get_object_bone_position)(hit_target_slot, buffer_2, buffer_1);
            value_1 = *((uint16 *)remote_projectile + 2);
            value_2 = *remote_projectile;
            value_3 = *((uint32 *)remote_projectile + 3);
            if (remote_projectile[2])
                is_hit_object_breakable_2 = is_hit_object_breakable(remote_projectile, hit_target_slot_2);
            else
                is_hit_object_breakable_2 = 0;
            queue_outgoing_hit_event(value_2, value_1, value_3, buffer_2, is_hit_object_breakable_2);
            game_5D09280(hit_target_slot_2);
        }
    }
    remote_projectile[1] = 0;
}

// Writes a hit event into a 16 entry send ring with a timestamp.
int64 queue_outgoing_hit_event(int64 arg_1, int16 arg_2, int arg_3, int64 arg_4, char arg_5) {
    int64 current_outgoing_hit_events, value_2, result;
    int value_1;

    current_outgoing_hit_events = outgoing_hit_events;
    value_1 = AT(uint32, outgoing_hit_events, 21004);
    value_2 = 24LL * (value_1 & 0xF);
    AT(uint32, outgoing_hit_events, 21004) = value_1 + 1;
    *(uint8 *)(current_outgoing_hit_events + value_2 + 20620) = arg_1;
    *(uint16 *)(current_outgoing_hit_events + value_2 + 20622) = arg_2;
    *(uint32 *)(current_outgoing_hit_events + value_2 + 20624) = arg_3;
    *(uint8 *)(current_outgoing_hit_events + value_2 + 20621) = arg_5;
    *(uint32 *)(current_outgoing_hit_events + value_2 + 20628) = get_session_time_ms();
    *(uint64 *)(current_outgoing_hit_events + value_2 + 20632) = *(uint64 *)arg_4;
    result = AT(uint32, arg_4, 8);
    *(uint32 *)(current_outgoing_hit_events + value_2 + 20640) = result;
    return result;
}

// Probably: scans two game object lists and records new entries in the combat state.
char collect_world_events(void) {
    int64 current_online_hit_table, game_global_pointer, game_global_pointer_2, value_1, value_2, value_4, game_global_pointer_3,
        game_global_pointer_4, game_global_pointer_5, current_online_hit_table_2, game_global_pointer_6;
    int value_3;
    uint32 i;

    current_online_hit_table = online_hit_table;
    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    game_global_pointer_5 = game_global_pointer;
    if (current_online_hit_table) {
        LOW8(game_global_pointer) = AT(uint8, current_online_hit_table, 8672) != 0;
        if (((uint8)game_global_pointer & (game_global_pointer_5 != 0)) == 1) {
            current_online_hit_table_2 = current_online_hit_table;
            LOW32(game_global_pointer) = (*(uint64 *)GAME_DB416F0) & ~((int)(*(uint64 *)GAME_DB416F0) >> 31);
            game_global_pointer_2 = 256;
            if ((int)game_global_pointer < 256)
                game_global_pointer_2 = (uint32)game_global_pointer;
            value_1 = 0;
            game_global_pointer_3 = game_global_pointer_2;
            while (value_1 != game_global_pointer_3) {
                value_2 = *(uint64 *)(8 * value_1 + 0xDB42710);
                if (value_2) {
                    game_global_pointer = *(uint64 *)(8 * value_1 + 0xDB43720);
                    game_global_pointer_6 = game_global_pointer;
                    if (value_2 == game_global_pointer_5 || value_2 == AT(uint64, current_online_hit_table, 7192)) {
                        ++AT(uint32, current_online_hit_table, 7176);
                        value_3 = AT(uint32, current_online_hit_table, 7168);
                        LOW32(game_global_pointer) = is_valid_pointer(game_global_pointer);
                        if ((uint32)game_global_pointer) {
                            LOW8(game_global_pointer) = game_global_pointer_6;
                            if (AT(uint8, game_global_pointer_6, 48) == 2) {
                                LOW32(game_global_pointer) = AT(uint32, current_online_hit_table, 7172);
                                if ((uint32)(value_3 - game_global_pointer) <= 0x3F) {
                                    game_global_pointer_4 = current_online_hit_table + 112LL * (value_3 & 0x3F);
                                    LOW32(game_global_pointer) = read_entity_bounds(game_global_pointer_6, game_global_pointer_4 + 8);
                                    if ((uint32)game_global_pointer) {
                                        value_4 = 0;
                                        for (i = (*(uint64 *)GAME_DB406E0) - 1; !value_4 && i < 0x64; --i) {
                                            value_4 = *(uint64 *)(8LL * i + GAME_DB403C0);
                                            if ((uint32)is_valid_pointer(value_4)) {
                                                if (AT(uint64, value_4, 72) != value_2)
                                                    value_4 = 0;
                                            } else {
                                                value_4 = 0;
                                            }
                                        }
                                        *(uint64 *)game_global_pointer_4 = game_global_pointer_6;
                                        if (value_4) {
                                            AT(uint32, game_global_pointer_4, 104) = AT(uint32, value_4, 644);
                                            AT(uint64, game_global_pointer_4, 80) = *(uint64 *)(16 * value_1 + GAME_DB406F0);
                                            AT(uint32, game_global_pointer_4, 88) = *(uint32 *)(16 * value_1 + 0xDB406F8);
                                            AT(uint64, game_global_pointer_4, 92) = *(uint64 *)value_4;
                                            AT(uint32, game_global_pointer_4, 100) = AT(uint32, value_4, 8);
                                        } else {
                                            AT(uint32, game_global_pointer_4, 104) = 0;
                                            AT(uint64, game_global_pointer_4, 80) = *(uint64 *)(16 * value_1 + GAME_DB406F0);
                                            AT(uint32, game_global_pointer_4, 88) = *(uint32 *)(16 * value_1 + 0xDB406F8);
                                        }
                                        current_online_hit_table = current_online_hit_table_2;
                                        LOW32(game_global_pointer) = AT(uint32, current_online_hit_table_2, 7168) + 1;
                                        AT(uint32, current_online_hit_table_2, 7168) = game_global_pointer;
                                    }
                                }
                            }
                        }
                    }
                }
                ++value_1;
            }
        }
    }
    return game_global_pointer;
}

// Sends a short message of kind 7 carrying one value.
int64 send_hit_notice(int64 arg_1, int64 arg_2) {
    int16 value_1;
    uint8 buffer_1[2];

    buffer_1[0] = arg_1;
    buffer_1[1] = 0;
    value_1 = 0;
    record_player_hit_time(arg_1, arg_2);
    return queue_outgoing_online_message(7u, buffer_1, 4u);
}

// Stores the time for a player id in a 32-slot table, replacing the oldest.
int64 record_player_hit_time(char arg_1, int arg_2) {
    int64 result, value_3;
    uint64 value_1, i;
    int value_2, value_4, value_5;

    result = online_local_packet;
    value_1 = 0;
    value_2 = -1;
    while (value_1 <= 0x1F && value_2 < 0) {
        value_2 = -1;
        if (*(uint8 *)(online_local_packet + 8 * value_1 + 6976) == arg_1)
            value_2 = value_1;
        ++value_1;
    }
    for (i = 0; i <= 0x1F && value_2 < 0; ++i)
        value_2 = *(uint8 *)(online_local_packet + 8 * i + 6976) != 0 ? -1 : i;
    if (value_2 < 0) {
        value_3 = 0;
        value_2 = 0;
        while (value_3 != 31) {
            value_4 = *(uint32 *)(online_local_packet + 8 * value_3++ + 6988);
            value_5 = value_3;
            if (value_4 - *(uint32 *)(online_local_packet + 8LL * (uint32)value_2 + 6980) >= 0)
                value_5 = value_2;
            value_2 = value_5;
        }
    }
    *(uint8 *)(online_local_packet + 8LL * value_2 + 6976) = arg_1;
    *(uint32 *)(result + 8LL * value_2 + 6980) = (arg_2 == 0) + arg_2;
    return result;
}

// Builds a 72-byte record of a shot and queues it.
int64 send_shot_record(int64 arg_1, int64 arg_2, int64 arg_3, int64 *pointer_1) {
    int64 value_1, value_2, value_3, result, text, value_4, value_5;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_14;
    int128 wide_1;
    Vec128 vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13;
    int is_finite_float_118b6f_2;
    int16 value_6;
    char value_7, value_8;
    uint64 value_9;
    float amount_1;
    uint32 value_10;
    uint8 buffer_1[12];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    text = *pointer_1;
    value_4 = *((uint32 *)pointer_1 + 2);
    value_5 = (uint32)arg_2;
    *(uint128 *)vector_14.m256_f32 = 0x3F800000u;
    *(uint128 *)&vector_14.m256_f32[4] = 0u;
    memset(buffer_1, 0, sizeof(buffer_1));
    value_6 = 0;
    value_7 = 0;
    value_8 = arg_1;
    if (arg_3) {
        value_3 = 0;
        HIGH32(value_5) = AT(uint32, arg_3, 412);
        *(uint64 *)vector_1.m256_f32 = AT(uint64, arg_3, 400);
        *(uint64 *)&vector_1.m256_f32[2] = *(uint64 *)vector_1.m256_f32;
        *(uint64 *)&vector_1.m256_f32[4] = *(uint64 *)vector_1.m256_f32;
        *(uint64 *)&vector_1.m256_f32[6] = *(uint64 *)vector_1.m256_f32;
        wide_1 = *(uint128 *)vector_1.m256_f32;
        HIGH32(wide_1) = AT(uint32, arg_3, 468);
        *(uint128 *)vector_2.m256_f32 = wide_1;
        *(uint64 *)&vector_2.m256_f32[4] = 0;
        *(uint64 *)&vector_2.m256_f32[6] = 0;
        vector_3 = v256_blendps(vector_1, vector_2, 15);
        vector_2.m256_f32[0] = AT(float, arg_3, 228);
        vector_2.m256_f32[1] = vector_2.m256_f32[0];
        vector_2.m256_f32[2] = vector_2.m256_f32[0];
        vector_2.m256_f32[3] = vector_2.m256_f32[0];
        vector_2.m256_f32[4] = vector_2.m256_f32[0];
        vector_2.m256_f32[5] = vector_2.m256_f32[0];
        vector_2.m256_f32[6] = vector_2.m256_f32[0];
        vector_2.m256_f32[7] = vector_2.m256_f32[0];
        vector_4 = v256_blendps(vector_3, vector_2, 16);
        *(uint128 *)vector_2.m256_f32 = AT(uint64, arg_3, 212);
        *(uint64 *)&vector_2.m256_f32[4] = 0;
        *(uint64 *)&vector_2.m256_f32[6] = 0;
        vector_5 = v256_blendps(vector_4, vector_2, 3);
        *(uint64 *)vector_2.m256_f32 = AT(uint64, arg_3, 220);
        *(uint64 *)&vector_2.m256_f32[2] = *(uint64 *)vector_2.m256_f32;
        *(uint64 *)&vector_2.m256_f32[4] = *(uint64 *)vector_2.m256_f32;
        *(uint64 *)&vector_2.m256_f32[6] = *(uint64 *)vector_2.m256_f32;
        vector_14 = v256_blendps(vector_5, vector_2, 192);
        *(uint32 *)buffer_1 = AT(uint32, arg_3, 264);
        *(uint64 *)&buffer_1[4] = AT(uint64, arg_3, 168);
        *(uint128 *)vector_5.m256_f32 = AT(uint64, arg_3, 128);
        vector_6.m128_i32[0] = AT(uint32, arg_3, 140);
        vector_6.m128_i32[1] = vector_6.m128_i32[0];
        vector_6.m128_i32[2] = vector_6.m128_i32[0];
        vector_6.m128_i32[3] = vector_6.m128_i32[0];
        vector_7.m128_i32[0] = HIGH32(AT(uint64, arg_3, 128));
        vector_7.m128_i32[1] = vector_7.m128_i32[0];
        vector_7.m128_i32[2] = HIGH32(*(uint128 *)vector_5.m256_f32);
        vector_7.m128_i32[3] = HIGH32(*(uint128 *)vector_5.m256_f32);
        vector_8 = vector_7;
        vector_8.m128_i32[1] = LOW32(vector_5.m256_f32[0]) ^ 0x80000000;
        vector_9 = v_mulps(vector_6, vector_8);
        vector_6.m128_i32[0] = AT(uint32, arg_3, 136);
        vector_6.m128_i32[1] = vector_6.m128_i32[0];
        vector_6.m128_i32[2] = vector_6.m128_i32[0];
        vector_6.m128_i32[3] = vector_6.m128_i32[0];
        vector_10 = v_fmadd213ps(vector_6, *(Vec128 *)vector_5.m256_f32, vector_9);
        value_9 = v_addps(vector_10, vector_10).m128_u64[0];
        amount_1 = (float)((float)((float)(vector_5.m256_f32[0] * vector_5.m256_f32[0]) +
                                   AS_FLOAT(v_mulps(*(Vec128 *)&vector_5, *(Vec128 *)&vector_5).m128_i32[1])) *
                           -2.0) +
                   1.0;
        while (value_3 != 3) {
            value_10 = *((uint32 *)&value_9 + value_3);
            is_finite_float_118b6f_2 =
                ((int64 (*)())is_finite_float_118b6f)(arg_1, arg_2, arg_3, pointer_1, value_1, value_2, text, value_4, value_5,
                                                      *(uint64 *)vector_14.m256_f32, *(uint64 *)&vector_14.m256_f32[2]);
            vector_11 = (Vec128)0x3F800000u;
            vector_12 = (Vec128)0x3F800000u;
            if (value_3 != 2)
                vector_12 = AS(Vec128, 0u);
            if (is_finite_float_118b6f_2)
                vector_12 = (Vec128)value_10;
            vector_11.m128_f32[0] = minf(1.0, vector_12.m128_f32[0]) * 127.0;
            vector_13.m128_i32[0] = -1023541248;
            vector_13.m128_i32[1] = -1023541248;
            vector_13.m128_i32[2] = -1023541248;
            vector_13.m128_i32[3] = -1023541248;
            *((uint8 *)&value_6 + value_3++) = (int)v_blendvps(vector_11, vector_13, v_cmpltss(vector_12, (Vec128)0xBF800000)).m128_f32[0];
        }
    }
    result = queue_outgoing_record(6, &text, 0x48u);
    AT(uint32, remote_model_table, 10824) += result;
    return result;
}

// Records a shot's position and weapon in a ring of sixteen.
int64 log_replayed_shot(int64 arg_1, int arg_2) {
    int64 result, value_2;
    int value_1;

    result = remote_model_table;
    value_1 = AT(uint32, remote_model_table, 13480);
    AT(uint32, remote_model_table, 13480) = value_1 + 1;
    value_2 = 20LL * (value_1 & 0xF);
    *(uint32 *)(result + value_2 + 520) = AT(uint32, arg_1, 8);
    *(uint64 *)(result + value_2 + 512) = *(uint64 *)arg_1;
    *(uint32 *)(result + value_2 + 524) = arg_2;
    *(uint8 *)(result + value_2 + 528) = AT(uint8, arg_1, 43);
    *(uint8 *)(result + value_2 + 529) = 1;
    return result;
}

// Sends the queued hit points to their owner and resets the count.
void flush_pending_hit_record(int64 text, int64 arg_1) {
    char value_1;
    uint32 value_2;

    value_1 = AT(uint8, text, 19);
    if (value_1) {
        value_2 = AT(uint16, text, 16);
        if ((uint16)value_2 < 0xF000u || (value_2 & 0x3FC) == 0 || (uint32)can_players_interact(AT(uint8, arg_1, 53), value_2 >> 2)) {
            if ((uint32)queue_outgoing_record(10, text, 6 * value_1 + 24))
                ++AT(uint32, online_hit_table, 8676);
        }
        AT(uint8, text, 19) = 0;
    }
}

// ============================================================================
//  Replaying Hits
// ============================================================================

extern _UNKNOWN loc_9A;

// Finds the pool slot of a hit object and checks its model.
int64 resolve_hit_target_slot(int64 remote_projectile) {
    int64 game_global_pointer, value_2, value_3, pool_object_slot;
    uint32 value_1;

    game_global_pointer = read_game_global_pointer(GAME_DC27178);
    if (game_global_pointer)
        value_1 = AT(uint32, game_global_pointer, 8);
    else
        value_1 = 0;
    value_2 = AT(uint64, remote_projectile, 24);
    if (value_2 == 0 || value_1 == 0)
        return 0;
    value_3 = 0;
    pool_object_slot = get_pool_object_slot((value_2 - *(uint64 *)game_global_pointer) / (uint64)value_1);
    if (pool_object_slot) {
        if (pool_object_slot == AT(uint64, remote_projectile, 24)) {
            value_3 = 0;
            if (*(uint32 *)((char *)&loc_9A + (AT(uint64, pool_object_slot, 8) & 0xFFFFFFFFFFFFFFF0LL) + 2) ==
                AT(uint32, remote_projectile, 12))
                return pool_object_slot;
        }
    }
    return value_3;
}

// Checks whether the hit object has the breakable component.
int64 is_hit_object_breakable(int64 arg_1, int64 hit_target_slot) {
    int64 entity_component_checked;

    entity_component_checked = get_entity_component_checked(GAME_CODE_417710, AT(uint64, hit_target_slot, 8) & 0xFFFFFFFFFFFFFFF0LL);
    if (AT(uint8, arg_1, 2) && entity_component_checked && AT(uint8, entity_component_checked, 332))
        return is_valid_pointer(AT(uint64, entity_component_checked, 16));
    else
        return 0;
}

// Probably: applies a remote player's action to peds and vehicles around a point.
char damage_nearby_entities_from_body(int64 *monotonic_time_us, float *pointer_1, int arg_1) {
    float remote_player_record, amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7;
    int64 value_1, game_global_pointer, ped, game_global_pointer_2, ped_2, value_5, value_6, value_7, value_8, value_10, value_12, value_14,
        game_global_pointer_3, value_16;
    bool value_2, value_17;
    int value_3, value_4, value_15;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    uint32 vehicle_seat_occupant, value_9, value_11, value_13;
    uint64 *pointer_2;
    uint128 buffer_1[3];
    float *pointer_3;
    float buffer_2[5];
    float buffer_3[3];
    int64 *monotonic_time_us_2;

    remote_player_record = pointer_1[5];
    monotonic_time_us_2 = monotonic_time_us;
    sin_cos_approx(&value_13, &amount_6, AS(vec_f4, remote_player_record));
    value_1 = *(uint64 *)pointer_1;
    pointer_3 = pointer_1;
    *(uint128 *)buffer_2 = value_13;
    amount_7 = amount_6;
    get_entity_script_handle(value_1, &wide_3);
    game_global_pointer = read_game_global_pointer(GAME_B4F6398);
    value_15 = arg_1;
    value_2 = arg_1 == 0;
    value_3 = 12;
    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    LOW32(wide_2) = 0x7FFFFFFF;
    DWORD1(wide_2) = 0x7FFFFFFF;
    DWORD2(wide_2) = 0x7FFFFFFF;
    HIGH32(wide_2) = 0x7FFFFFFF;
    if (!value_2)
        value_3 = 6;
    vehicle_seat_occupant = 0;
    value_4 = 0;
    LOW8(ped) = !value_2 + 7;
    value_14 = !value_2 + 7LL;
    wide_4 = wide_2;
    *(uint128 *)buffer_2 ^= wide_1;
    while (vehicle_seat_occupant <= 0x7FF && value_4 < value_3) {
        game_global_pointer_2 = game_global_pointer;
        ped = get_ped_by_pool_index(vehicle_seat_occupant);
        if (!ped) {
            ped = read_game_global_pointer(GAME_E0ECE80);
            if (!ped)
                return ped;
            game_global_pointer = game_global_pointer_2;
            if (vehicle_seat_occupant >= AT(uint32, ped, 12))
                return ped;
            goto LABEL_13;
        }
        ped_2 = ped;
        if (ped == monotonic_time_us_2[3])
            goto LABEL_10;
        if (AT(uint8, ped, 48) != 3)
            goto LABEL_10;
        LOW32(ped) = is_entity_script_protected(ped);
        if ((uint32)ped)
            goto LABEL_10;
        LOW32(ped) = is_human_ped(ped_2);
        if (!(uint32)ped)
            goto LABEL_10;
        get_entity_coords_3d(ped_2, buffer_3);
        LOW8(ped) = (uint8)pointer_3;
        amount_1 = buffer_3[1] - pointer_3[3];
        amount_2 = buffer_3[0] - pointer_3[2];
        amount_3 = buffer_3[2] - pointer_3[4];
        amount_4 = (float)(amount_2 * amount_2) + (float)(amount_1 * amount_1);
        if (value_15) {
            amount_5 = sqrtf(amount_4);
            if (amount_5 < 0.5 || amount_5 > 12.0)
                goto LABEL_10;
            game_global_pointer = game_global_pointer_2;
            if ((float)((float)((float)(amount_2 * buffer_2[0]) + (float)(amount_1 * amount_7)) / amount_5) < 0.81999999 ||
                AS_FLOAT(LOW32(amount_3) & wide_4) > 3.0)
                goto LABEL_13;
        } else {
            game_global_pointer = game_global_pointer_2;
            if ((float)((float)(amount_3 * amount_3) + amount_4) > 900.0)
                goto LABEL_13;
        }
        value_5 = AT(uint32, ped_2, 156);
        game_global_pointer_3 = game_global_pointer;
        value_17 = game_global_pointer != 0;
        value_16 = value_5;
        ped = get_ped_network_object(ped_2);
        LOW8(ped) = value_17 && ped == 0;
        if ((uint8)ped == 1) {
            game_global_pointer = game_global_pointer_3;
            ped = value_16 & 0x1FFFF;
            if (!AT(uint8, game_global_pointer_3, ped)) {
                LOW32(ped) = has_task_component(ped_2);
                if ((uint32)ped) {
                    value_6 = 0;
                    ped = *monotonic_time_us_2;
                    while (value_6 != 2048) {
                        value_7 = *(uint64 *)(online_sync_data + value_6 + 1896);
                        if (value_7 && (uint64)(ped - value_7) <= 0xE4E1BF &&
                            *(uint32 *)(online_sync_data + value_6 + 1904) == (uint32)value_16)
                            goto LABEL_10;
                        value_6 += 16;
                    }
                    get_entity_script_handle(ped_2, &wide_5);
                    LOW8(ped) = wide_5;
                    if (wide_5 != 0) {
                        buffer_1[0] = wide_5;
                        buffer_1[1] = wide_3;
                        buffer_1[2] = 0u;
                        call_native_no_result_buffer(NATIVE_TASK_FLEE_PED, buffer_1, 6);
                        value_8 = 0;
                        value_9 = 0;
                        ped = *monotonic_time_us_2;
                        value_10 = online_sync_data + 1896;
                        pointer_2 = (uint64 *)(online_sync_data + 1896);
                        while (value_8 != 128) {
                            value_11 = value_8;
                            if (*pointer_2 >= *(uint64 *)(value_10 + 16LL * value_9))
                                value_11 = value_9;
                            ++value_8;
                            pointer_2 += 2;
                            value_9 = value_11;
                        }
                        value_12 = 16LL * value_9;
                        ++value_4;
                        *(uint32 *)(online_sync_data + value_12 + 1904) = value_16;
                        AT(uint64, value_10, value_12) = ped;
                        LOW8(ped) = value_14;
                        ++online_damage_counters[value_14];
                    }
                }
            LABEL_10:
                game_global_pointer = game_global_pointer_2;
            }
        } else {
            game_global_pointer = game_global_pointer_3;
        }
    LABEL_13:
        ++vehicle_seat_occupant;
    }
    return ped;
}

// Tells whether an entity is in a 16 entry list.
int64 is_entity_in_hit_list(int64 value) {
    int64 result, i;

    result = 0;
    if (remote_model_table) {
        for (i = 0; i != 256; i += 16) {
            if (*(uint64 *)(remote_model_table + i + 13208) == value)
                return 1;
        }
    }
    return result;
}

// Gives a remote body the weapon its player holds.
int64 set_remote_body_weapon(int128 *remote_player_record, uint32 vehicle_ped_is, int remote_player_record_2) {
    int64 current_online_local_packet, current_online_local_packet_2, value_3;
    uint32 value_1, vehicle_ped_is_2;
    uint64 i;
    int remote_player_record_3, value_2, remote_player_record_4;
    int128 wide_1;

    current_online_local_packet = online_local_packet;
    if (!online_local_packet)
        return 1;
    remote_player_record_4 = remote_player_record_2;
    value_1 = 2;
    if (!(uint32)is_online_feature_enabled(2))
        return 1;
    vehicle_ped_is_2 = 0;
    if (vehicle_ped_is != -1569615261) {
        if (vehicle_ped_is) {
            if (vehicle_ped_is != 1435859023) {
                vehicle_ped_is_2 = 1668290678;
                if ((uint32)is_known_weapon_hash(vehicle_ped_is))
                    vehicle_ped_is_2 = vehicle_ped_is;
            }
        }
    }
    for (i = 0; vehicle_ped_is_2 && i < 8; ++i) {
        if (*(uint32 *)(current_online_local_packet + 4 * i + 8396) == vehicle_ped_is_2)
            vehicle_ped_is_2 = 1668290678;
    }
    if (vehicle_ped_is_2 == *((uint32 *)remote_player_record + 22) && !*((uint8 *)remote_player_record + 35))
        return 0;
    if (!vehicle_ped_is_2) {
        equip_body_weapon_object(remote_player_record, 0x5595784Fu);
        force_body_motion_state(remote_player_record);
        *((uint32 *)remote_player_record + 22) = 0;
        *((uint8 *)remote_player_record + 35) = 0;
        return value_1;
    }
    if (!(uint32)is_known_weapon_hash(vehicle_ped_is_2)) {
        *((uint32 *)remote_player_record + 22) = vehicle_ped_is_2;
        return 3;
    }
    if (!get_ped_weapon_inventory(remote_player_record))
        return 1;
    if (!*((uint8 *)remote_player_record + 35) || *((uint32 *)remote_player_record + 23) != vehicle_ped_is_2) {
        if (!(uint32)has_ped_weapon(remote_player_record, vehicle_ped_is_2))
            find_ped_weapon_slot(remote_player_record, vehicle_ped_is_2);
        remote_player_record_3 = remote_player_record_4;
        *((uint32 *)remote_player_record + 23) = vehicle_ped_is_2;
        *((uint32 *)remote_player_record + 19) = remote_player_record_3;
        *((uint8 *)remote_player_record + 35) = 1;
        return 1;
    }
    if (!(uint32)has_ped_weapon(remote_player_record, vehicle_ped_is_2)) {
        if ((uint32)(remote_player_record_4 - *((uint32 *)remote_player_record + 19)) >= 0x1389) {
            *((uint8 *)remote_player_record + 35) = 0;
            if (vehicle_ped_is_2 == 1668290678) {
                *((uint32 *)remote_player_record + 22) = 1668290678;
                return 3;
            }
            current_online_local_packet_2 = online_local_packet;
            value_2 = AT(uint32, online_local_packet, 8428);
            AT(uint32, online_local_packet, 8428) = value_2 + 1;
            *(uint32 *)(current_online_local_packet_2 + 4LL * (value_2 & 7) + 8396) = vehicle_ped_is_2;
        }
        return 1;
    }
    if (!(uint32)get_weapon_ready_state(*((uint64 *)remote_player_record + 2))) {
        wide_1 = *remote_player_record;
        value_3 = 1;
        call_native_no_result_buffer(NATIVE_SET_ALLOW_ANY_WEAPON_DROP, &wide_1, 3);
    }
    equip_body_weapon_object(remote_player_record, vehicle_ped_is_2);
    *((uint8 *)remote_player_record + 35) = 0;
    *((uint32 *)remote_player_record + 22) = vehicle_ped_is_2;
    return value_1;
}

// Probably: returns a factor from a 16 entry table, else 1.
float get_weapon_damage_scale(int arg_1) {
    if ((uint64)(arg_1 - 18LL) >= 0xFFFFFFFFFFFFFFF2LL)
        return *(float *)data_222510[2 * arg_1 + 1];
    else
        return 1.0;
}

// Finds which player or part a hit object belongs to.
int64 get_hit_player_id(int64 text, uint32 arg_1, uint64 *pointer_1) {
    uint32 value_1;
    int64 value_2, i;
    char value_3;
    uint64 *car_copy;

    if (AT(uint32, text, 24))
        value_2 = *(uint64 *)(AT(uint64, text, 104) + 16LL);
    else
        value_2 = 0;
    if (!(uint32)is_valid_pointer(value_2))
        return 0;
    if (value_2 == pointer_1[3] || value_2 == pointer_1[14])
        return arg_1;
    value_3 = AT(uint8, value_2, 48);
    if (value_3 != 3) {
        if (value_3 == 2) {
            for (i = 16; i != 5392; i += 168) {
                LOW8(value_1) = *(uint8 *)(pointer_1[19] + i);
                if ((uint8)value_1) {
                    if ((uint8)value_1 != (uint8)arg_1) {
                        car_copy = (uint64 *)find_car_copy_of_player((uint8)value_1);
                        if (car_copy) {
                            if (*car_copy == value_2)
                                return value_1;
                        }
                    }
                }
            }
        }
        return 0;
    }
    return (uint32)find_player_number_of_ped(value_2);
}

// Fires another player's shot locally and marks the bullet as replayed.
int64 replay_remote_shot(int64 vehicle, int64 arg_1, int64 arg_2, int arg_3, uint32 arg_4, int arg_5, float amount_1, float amount_2) {
    uint32 value_1, value_20, value_21, value_23;
    int64 value_2, result, value_5, value_6, value_7, value_8, value_9, i, value_10, value_12, value_19, text, value_24, value_25;
    bool value_3;
    float amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8;
    char value_4, value_14, value_15, value_16, value_17;
    int is_finite_float_118b6f_2, value_22, value_26;
    uint64 value_11;
    int128 wide_1;
    int16 value_13, value_18;
    int64 *pointer_1;
    uint8 buffer_1[12];
    uint32 buffer_2[3];
    float buffer_3[2];
    float buffer_4[3];

    // Never set in the original either: leftovers of the registers.
    value_6 = 0;
    value_7 = 0;
    value_8 = 0;
    value_9 = 0;
    value_1 = AT(uint32, vehicle, 160);
    text = arg_1;
    value_2 = 0;
    amount_10 = amount_2;
    amount_11 = amount_1;
    value_22 = arg_5;
    value_24 = arg_2;
    value_21 = arg_4;
    value_3 = arg_3 == 0;
    result = read_weapon_stats(arg_4, buffer_3);
    if ((uint32)result) {
        result = is_instant_hit_weapon(value_1);
        amount_3 = buffer_4[(uint32)result == 0];
        if (amount_3 > 0.0) {
            LOW8(value_2) = value_3;
            value_23 = value_1;
            amount_4 = *((float *)&online_combat_data_244260 + value_2);
            amount_5 = (float)(amount_3 * amount_8) * amount_9;
            amount_6 = (float)(amount_3 * amount_8) - amount_5;
            if (amount_6 >= 0.001) {
                amount_7 = amount_4 - amount_5;
                vector_2 = (Vec128) * ((uint32 *)&online_combat_data_244260 + value_2);
                vector_2.m128_f32[0] = amount_7 / amount_6;
                vector_3 = (Vec128)0x3F800000u;
                vector_3.m128_i32[0] = minf(1.0, vector_2.m128_f32[0]);
                vector_1 = v_andnps(v_cmpltss(vector_2, (Vec128)0), vector_3);
                vector_1.m128_f32[0] = (float)((float)(buffer_3[1] - buffer_3[0]) * vector_1.m128_f32[0]) + buffer_3[0];
            } else {
                vector_1 = (Vec128)LOW32(buffer_3[amount_4 >= (float)(amount_3 * amount_8)]);
            }
            if (vector_1.m128_f32[0] > 0.0) {
                vector_8 = vector_1;
                amount_12 = amount_3;
                value_4 = result;
                amount_13 = amount_4;
                get_entity_coords_3d(vehicle, buffer_1);
                compute_bullet_end_point(buffer_1, value_24, &value_19, amount_13 + 0.25);
                value_5 = text;
                read_entity_velocity_if_physical(vehicle, text, buffer_2);
                for (i = 0; i != 3; ++i) {
                    pointer_1 = (int64 *)buffer_1;
                    if (!arg_3)
                        pointer_1 = &value_19;
                    LOW32(text) = *(uint32 *)((char *)pointer_1 + i * 4);
                    LOW32(value_24) = buffer_2[i];
                    is_finite_float_118b6f_2 =
                        ((int64 (*)())is_finite_float_118b6f)(vehicle, value_5, value_6, value_7, value_8, value_9, value_10, value_11,
                                                              value_12, wide_1, *((uint64 *)&wide_1 + 1));
                    vector_4 = (Vec128)(uint32)value_24;
                    vector_5 = AS(Vec128, 0u);
                    if (is_finite_float_118b6f_2) {
                        vector_4.m128_f32[0] = *(float *)&value_24 * 0.050000001;
                        vector_5 = vector_4;
                    }
                    vector_6 = (Vec128)0x3F000000u;
                    vector_7.m128_i32[0] = -1090519040;
                    vector_7.m128_i32[1] = -1090519040;
                    vector_7.m128_i32[2] = -1090519040;
                    vector_7.m128_i32[3] = -1090519040;
                    vector_6.m128_i32[0] = minf(0.5, vector_5.m128_f32[0]);
                    *(float *)((char *)&value_19 + i * 4) =
                        v_blendvps(vector_6, vector_7, v_cmpltss(vector_5, (Vec128)0xBF000000)).m128_f32[0] + *(float *)&text;
                }
                value_10 = value_19;
                value_11 = JOIN64(value_22, value_20);
                value_12 = 0;
                *(float *)&wide_1 = 0.80000001 / amount_12;
                *(uint64 *)((char *)&wide_1 + 4) = 0;
                HIGH32(wide_1) = 0;
                value_13 = 0;
                value_14 = 127;
                value_15 = value_21;
                value_16 = (16 * value_4) | 2;
                value_17 = 0;
                value_18 = 0;
                log_replayed_shot(&value_10, value_26);
                fire_replayed_bullet(&value_10, value_25, value_23, 0, amount_11 / vector_8.m128_f32[0], amount_10);
                result = (int64)find_spawned_bullet(&value_10);
                if (result) {
                    AT(uint8, result, 4398) = 1;
                    AT(uint32, result, 4296) = 1057971241;
                }
            }
        }
    }
    return result;
}

// Raycasts toward a target and builds the hit, faking one if the ray misses.
void apply_hit_on_target(int64 remote_player_record, int64 arg_1, float amount_1, float amount_2, int64 arg_2, int64 arg_3, int64 arg_4) {
    int value_1, value_2, value_4, value_7, value_8, value_9, value_11, value_15, value_17;
    int64 i, remote_player_record_2, value_3, value_5, remote_player_record_3, value_10, value_12, value_13, value_14,
        remote_player_record_4, value_16, text;
    float amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, length_via_dot;
    uint32 value_6;
    uint32 *pointer_1;
    uint32 *pointer_2;
    int64 *pointer_3;
    uint8 buffer_1[56];
    uint32 buffer_2[3];
    uint32 buffer_3[3];

    amount_9 = amount_2;
    amount_10 = amount_1;
    if (online_hit_table) {
        value_1 = arg_3;
        value_2 = arg_2;
        if ((uint32)is_vehicle_with_physics(arg_1)) {
            if (read_entity_bounds(arg_1, buffer_1)) {
                value_12 = 0;
                amount_8 = (float)(amount_6 + amount_7) * 0.5;
                add_bounds_centre_offset(buffer_1, &value_12, &value_16);
                for (i = 0; i != 3; ++i)
                    *((float *)&text + i) = *((float *)&value_16 + i) - *(float *)(arg_4 + 4 * i);
                remote_player_record_4 = remote_player_record;
                length_via_dot = get_length_via_dot(&text);
                if (!(uint32)normalize_vector(&text)) {
                    text = 0;
                    value_17 = -1082130432;
                }
                remote_player_record_2 = remote_player_record_4;
                value_3 = 0;
                amount_3 = maxf(length_via_dot, 4.0);
                while (value_3 != 3) {
                    *((float *)&value_13 + value_3) = *((float *)&value_16 + value_3) - (float)(amount_3 * *((float *)&text + value_3));
                    ++value_3;
                }
                if (!(uint32)raycast_line(&value_13, &value_16, &value_14) || (value_4 = value_15, value_15 == 0 || value_14 != arg_1)) {
                    value_5 = 0;
                    value_15 = 1744947660;
                    while (value_5 != 3) {
                        value_6 = *((uint32 *)&text + value_5) ^ 0x80000000;
                        buffer_2[value_5] = *(uint32 *)(arg_4 + 4 * value_5);
                        buffer_3[value_5++] = value_6;
                    }
                    value_4 = 1744947660;
                }
                remote_player_record_3 = remote_player_record_2;
                value_7 = value_2;
                value_8 = 7;
                value_9 = value_4;
                amount_4 = amount_10;
                pointer_1 = buffer_2;
                pointer_2 = buffer_3;
                pointer_3 = &text;
                value_10 = arg_4;
                amount_5 = amount_9;
                value_11 = value_1;
                apply_damage_event(arg_1, &remote_player_record_3);
            }
        }
    }
}

// Builds a damage event for a hit entity and raises it through a native.
int64 apply_damage_event(int64 arg_1, int64 remote_player_record) {
    float amount_1, amount_2;
    int64 value_1, value_3, value_4, value_5, value_6, result, value_8, value_9, value_10;
    int value_2, hit_body_part, value_7;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5;
    uint8 *pointer_1;
    uint8 buffer_1[48];
    Vec256 *pointer_2;
    uint32 buffer_2[13];

    amount_1 = 0.0;
    value_10 = 0;
    wide_7 = 0u;
    pointer_2 = 0;
    wide_4 = 0u;
    wide_5 = 0u;
    wide_6 = 0u;
    memset(&vector_3, 0, sizeof(vector_3));
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_1, 0, sizeof(vector_1));
    memset(&vector_5, 0, sizeof(vector_5));
    memset(&vector_4, 0, sizeof(vector_4));
    wide_3 = 0u;
    memset(buffer_1, 0, sizeof(buffer_1));
    value_1 = AT(uint64, remote_player_record, 48);
    value_2 = AT(uint32, remote_player_record, 16);
    if (!value_1) {
        hit_body_part = find_hit_body_part(value_2);
        if (hit_body_part > 21) {
            buffer_2[0] = value_2;
        } else {
            value_3 = 12LL * hit_body_part;
            buffer_2[0] = *(uint32 *)((char *)&online_combat_data_272d70 + value_3 + 4);
            if ((uint64)(hit_body_part - 4LL) >= 0x12) {
                buffer_2[1] = *(uint32 *)((char *)&online_combat_data_272d70 + value_3 + 8);
                value_7 = 2;
            LABEL_7:
                LOW32(amount_1) = value_7 + 1;
                buffer_2[value_7] = 1970334199;
                goto LABEL_8;
            }
        }
        value_7 = 1;
        goto LABEL_7;
    }
LABEL_8:
    DWORD2(wide_5) = value_2;
    value_4 = AT(uint64, remote_player_record, 24);
    LOW32(value_10) = AT(uint32, value_4, 8);
    *((uint64 *)&wide_6 + 1) = *(uint64 *)value_4;
    if (value_1 || (int)find_hit_body_part(value_2) >= 8) {
        value_5 = AT(uint64, remote_player_record, 32);
        DWORD2(wide_7) = AT(uint32, value_5, 8);
        *(uint64 *)&wide_7 = *(uint64 *)value_5;
    }
    value_6 = AT(uint64, remote_player_record, 40);
    vector_3.m256_f32[4] = AT(float, value_6, 8);
    *(uint64 *)&vector_3.m256_f32[2] = *(uint64 *)value_6;
    vector_3.m256_f32[6] = AT(float, remote_player_record, 8);
    *(uint32 *)&buffer_1[8] = AT(uint32, remote_player_record, 20);
    *(uint32 *)&buffer_1[16] = AT(uint32, remote_player_record, 12);
    LOW8(wide_3) = 1;
    pointer_2 = &vector_3;
    if (value_2)
        *((uint64 *)&wide_3 + 1) = &wide_5;
    if (amount_1 != 0.0) {
        vector_4.m256_f32[2] = amount_1;
        LOW32(vector_4.m256_f32[4]) = 4;
        memcpy(&vector_5.m256_f32[2], (char *)buffer_2, (uint32)(4 * LOW32(amount_1)));
        *(uint64 *)&buffer_1[40] = &vector_4;
    }
    if (value_1) {
        vector_1.m256_f32[6] = AT(float, remote_player_record, 60);
        *(uint64 *)&vector_2.m256_f32[2] = *(uint64 *)value_1;
        vector_2.m256_f32[4] = AT(float, value_1, 8);
        amount_2 = AT(float, remote_player_record, 56);
        *(uint64 *)&wide_4 = &vector_1;
        vector_2.m256_f32[6] = amount_2;
    }
    if (*(uint64 *)remote_player_record)
        *(uint128 *)&buffer_1[20] = *(uint128 *)*(uint64 *)remote_player_record;
    get_entity_script_handle(arg_1, &wide_2);
    wide_1 = wide_2;
    pointer_1 = buffer_1;
    value_8 = 0xFFFFFFFFLL;
    value_9 = 0;
    call_native_no_result_buffer(GAME_4EF0C30, &wide_1, 5);
    result = online_hit_table;
    ++AT(uint32, online_hit_table, 8692);
    return result;
}

// Finds a hash in a 22-entry table and returns its index.
int64 find_hit_body_part(int arg_1) {
    int64 value_1, result;
    uint32 *pointer_1;

    pointer_1 = &online_combat_data_272d70;
    value_1 = 0;
    result = 22;
    while (value_1 != 22) {
        if (*pointer_1 == arg_1)
            return (uint32)value_1;
        ++value_1;
        pointer_1 += 3;
    }
    return result;
}

// Computes a short, height-limited end point from start toward target.
void compute_bullet_end_point(int64 text, int64 arg_1, int64 arg_2, float amount_1) {
    float amount_2, amount_3, amount_4, amount_5;
    Vec128 vector_1, vector_2, vector_3;

    amount_2 = AT(float, arg_1, 4) - AT(float, text, 4);
    amount_3 = *(float *)arg_1 - *(float *)text;
    amount_4 = maxf(sqrtf((float)(amount_3 * amount_3) + (float)(amount_2 * amount_2)), 0.050000001);
    amount_5 = minf(amount_1, amount_4);
    *(float *)arg_2 = (float)(amount_5 * (float)(amount_3 / amount_4)) + *(float *)text;
    AT(float, arg_2, 4) = (float)(amount_5 * (float)(amount_2 / amount_4)) + AT(float, text, 4);
    vector_1 = (Vec128)AT(uint32, text, 8);
    vector_2 = (Vec128)AT(uint32, arg_1, 8);
    vector_3 = vector_1;
    vector_3.m128_f32[0] = vector_1.m128_f32[0] + -0.40000001;
    vector_1.m128_i32[0] = minf(vector_1.m128_f32[0] + 0.40000001, vector_2.m128_f32[0]);
    AT(uint32, arg_2, 8) = v_blendvps(vector_1, vector_3, v_cmpltss(vector_2, vector_3)).m128_u32[0];
}

// Fires a game bullet for a remote player and keeps existing bullets apart.
int64 fire_replayed_bullet(int64 arg_1, int64 arg_2, int arg_3, char arg_4, float amount_1, float amount_2) {
    int64 value_1, i, value_2, value_3, value_4, value_6, value_7, j, value_9, result, value_10, value_13, value_15;
    uint64 value_5;
    Vec128 vector_1, vector_2, vector_3;
    uint32 value_8, value_14;
    int value_11, value_12, value_16, value_17, value_18, value_21;
    float amount_3, amount_4, amount_5;
    char value_19, value_20;
    uint32 *pointer_1;
    uint64 buffer_1[3];
    uint8 buffer_2[20];
    uint32 buffer_3[12];
    uint64 buffer_4[25];

    value_1 = remote_model_table + 5056;
    for (i = 0; i != 16; ++i) {
        value_2 = *(uint64 *)(8 * i + GAME_DB44800);
        if ((uint32)is_valid_pointer(value_2)) {
            value_3 = 0;
            if (!AT(uint8, value_2, 4403))
                value_3 = value_2;
        } else {
            value_3 = 0;
        }
        value_4 = value_1;
        value_5 = 0;
        buffer_4[i] = value_3;
        while (arg_4 && value_3 && value_5 < 0x10) {
            if (*(uint64 *)value_4 == value_2 && AT(uint8, value_4, 36) == arg_4 && AT(uint32, value_4, 8) == AT(uint32, value_2, 6760)) {
                buffer_4[i] = 0;
                value_3 = 0;
            }
            ++value_5;
            value_4 += 136;
        }
        if (value_3)
            AT(uint8, value_3, 4403) = 1;
    }
    value_6 = 0;
    value_7 = 80;
    vector_1.m128i_i64[1] = (int64)buffer_1;
    value_8 = v_pbroadcastb((Vec128)1u).m128i_u32[0];
    pointer_1 = buffer_1;
    while (value_7) {
        *pointer_1++ = 0;
        --value_7;
    }
    LOW32(buffer_1[0]) = AT(uint8, arg_1, 43);
    buffer_1[2] = *(uint64 *)arg_1;
    value_11 = AT(uint32, arg_1, 8);
    value_12 = AT(uint32, arg_1, 24);
    amount_3 = amount_2;
    value_13 = AT(uint64, arg_1, 32);
    vector_1.m128i_i64[0] = AT(uint8, arg_1, 44);
    value_14 = v_pshufb(v_pmullw(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)AT(uint8, arg_1, 44), vector_1, 2), vector_1, 4), vector_1, 6),
                                 (Vec128)online_combat_block_241ab0),
                        (Vec128)online_combat_block_241410)
                   .m128i_u32[0] &
               value_8;
    while (value_6 != 3) {
        *(float *)&buffer_3[value_6] = (float)*(char *)(arg_1 + value_6 + 40) / 127.0;
        ++value_6;
    }
    buffer_3[9] = -1;
    buffer_3[10] = AT(uint32, arg_1, 20);
    vector_2 = v_pshufd((Vec128)AT(uint64, arg_1, 12), 225);
    value_15 = vector_2.m128i_i64[0];
    value_16 = arg_3;
    vector_3 = v_pcmpeqd(vector_2, vector_2);
    value_17 = 8;
    value_18 = 1065353216;
    amount_4 = amount_2;
    amount_5 = amount_1;
    value_19 = -1;
    value_20 = 1;
    value_21 = -1;
    game_401050(GAME_EAB6F10);
    if (arg_2)
        game_C79890(buffer_2, arg_2);
    game_86538D0(buffer_1, 1, 6);
    for (j = 0; j != 4; ++j) {
        value_9 = *(uint64 *)((char *)buffer_1 + (uint8)aP0[j]);
        if (value_9)
            game_1C32910(value_9, (char *)buffer_1 + (uint8)aP0[j]);
    }
    game_401000(GAME_EAB6F10);
    for (result = 0; result != 16; ++result) {
        value_10 = buffer_4[result];
        if (value_10 && *(uint64 *)(8 * result + GAME_DB44800) == value_10)
            AT(uint8, value_10, 4403) = 0;
    }
    return result;
}

// Finds the new bullet object matching owner, frame and start position.
uint32 *find_spawned_bullet(int64 text) {
    int64 i, value_2, game_frame_id;
    uint32 *value_1;

    value_1 = 0;
    game_frame_id = read_game_frame_id();
    for (i = 0; i != 16; ++i) {
        value_2 = *(uint64 *)(8 * i + GAME_DB44800);
        if ((uint32)is_valid_pointer(value_2) && *(uint32 *)value_2 == AT(uint8, text, 43) &&
            AT(uint32, value_2, 6760) == (*(uint64 *)GAME_EB99610) && !(uint32)memcmp((uint64 *)(value_2 + 96), (uint64 *)text, 0xCu)) {
            value_1 = (uint32 *)value_2;
        }
    }
    game_13E65A0(game_frame_id);
    return value_1;
}

// Detects health lost on a remote ped, reports the damage and restores it.
void sync_remote_ped_health(int128 *remote_player_record, char *text_1, int arg_1, int remote_player_record_2) {
    int clear_ped_tasks_2, value_1, value_2, queue_outgoing_online_message_2, value_7;
    float clear_ped_tasks_3, amount_1, ped_max_health;
    char value_3;
    int64 value_4, current_online_local_packet, value_5, value_6;
    int128 wide_1, wide_2, wide_3;
    uint128 buffer_1[2];

    if (text_1[2]) {
        *((uint8 *)remote_player_record + 46) = 0;
    } else if (online_local_packet && arg_1 && !*((uint8 *)remote_player_record + 30) && *((uint8 *)remote_player_record + 266)) {
        clear_ped_tasks_2 = clear_ped_tasks(remote_player_record);
        clear_ped_tasks_3 = (float)clear_ped_tasks_2;
        if (*((uint8 *)remote_player_record + 46) &&
            (ped_max_health = *((float *)remote_player_record + 36), (float)(ped_max_health + -0.5) > clear_ped_tasks_3)) {
            value_1 = 2;
            if (AT(uint8, online_local_packet, 6937) && (uint32)(remote_player_record_2 - AT(uint32, online_local_packet, 6948)) <= 0x5DB) {
                amount_1 = (float)(ped_max_health - clear_ped_tasks_3) + 0.5;
                value_2 = (int)minf(65535.0, amount_1);
                value_1 = 1;
                if (amount_1 < 1.0)
                    value_2 = 1;
                value_3 = 1;
                value_7 = value_2;
            } else {
                value_7 = 0;
                value_3 = 0;
            }
            if (has_ped_task_type(4, *((uint64 *)remote_player_record + 2))) {
                value_4 = AT(uint64, online_player_table, 12816);
                if (value_4) {
                    wide_3 = *remote_player_record;
                    get_entity_script_handle(value_4, &wide_2);
                    wide_1 = *remote_player_record;
                    buffer_1[1] = wide_2;
                    buffer_1[0] = wide_1;
                    value_5 = 1;
                    value_6 = 0;
                    if (value_3)
                        value_1 = 2 - (call_native_no_result_buffer(NATIVE_HAS_ENTITY_BEEN_DAMAGED_BY_ENTITY, buffer_1, 6) & 1);
                    else
                        value_1 = 2;
                    call_native_no_result_buffer(NATIVE_CLEAR_ENTITY_LAST_DAMAGE_ENTITY, &wide_3, 2);
                }
            }
            if (value_1 == 1) {
                LOW16(buffer_1[0]) = (uint8)*text_1;
                WORD1(buffer_1[0]) = value_7;
                queue_outgoing_online_message_2 = queue_outgoing_online_message(7u, buffer_1, 4u);
                current_online_local_packet = online_local_packet;
                if (!queue_outgoing_online_message_2)
                    ++AT(uint32, online_local_packet, 8372);
                record_player_hit_time(*text_1, remote_player_record_2);
                ++AT(uint32, current_online_local_packet, 8348);
            } else {
                ++AT(uint32, online_local_packet, 8352);
            }
            task_ped_play_move(*((uint64 *)remote_player_record + 2), remote_player_record, (uint32)(int)ped_max_health);
        } else if (clear_ped_tasks_2 > 0) {
            *((float *)remote_player_record + 36) = clear_ped_tasks_3;
            *((uint8 *)remote_player_record + 46) = 1;
        }
    }
}

// Probably: loads an asset and creates it at a point with a heading from a table.
int64 spawn_remote_throw_effect(int weapon_table_group, int64 arg_1, float *pointer_1) {
    int64 result, value_1, value_4, value_5;
    int128 wide_1, wide_2, wide_3, wide_4;
    float amount_1, amount_2, amount_3;
    int value_2, value_3;
    uint32 value_6;
    uint64 buffer_1[4];

    if ((call_native_with_arguments(NATIVE_HAS_NAMED_PTFX_ASSET_LOADED, 1u, 3057138200LL, 0, 0, 0) & 1) != 0) {
        call_native_with_arguments(NATIVE_USE_PARTICLE_FX_ASSET, 1u, 3057138200LL, 0, 0, 0);
        wide_1 = *(uint32 *)pointer_1;
        amount_3 = pointer_1[1];
        wide_4 = wide_1;
        value_6 = AT(uint32, arg_1, 8);
        amount_1 = pointer_1[2];
        atan2_approx(AS(vec_f4, amount_1),
                     AS(vec_f4, AS_DOUBLE((uint64)AS_UINT32(
                                    maxf(sqrtf((float)(*(float *)&wide_1 * *(float *)&wide_1) + (float)(amount_3 * amount_3)), 0.001)))));
        amount_2 = amount_1;
        atan2_approx(AS(vec_f4, AS_FLOAT(wide_1 ^ 0x80000000)), AS(vec_f4, AS_DOUBLE((uint64)LOW32(amount_3))));
        value_1 = online_combat_data_272f90[weapon_table_group];
        wide_2 = 0u;
        wide_3 = 0u;
        value_5 = 0;
        buffer_1[0] = value_1;
        value_4 = 1065353216;
        buffer_1[1] = *(uint64 *)arg_1;
        buffer_1[2] = value_6;
        buffer_1[3] = LOW32(amount_1);
        value_2 = wide_1 ^ 0x80000000;
        value_3 = 0;
        call_native_no_result_buffer(NATIVE_TRIGGER_PARTICLE_FX_NON_LOOPED_AT_COORD, buffer_1, 11);
        result = online_local_packet;
        ++AT(uint32, online_local_packet, 8456);
    } else {
        result = online_local_packet;
        ++AT(uint32, online_local_packet, 8464);
    }
    return result;
}

// Returns the stored hit time of a player id.
int64 get_player_hit_time(int arg_1) {
    int64 result, value_1, value_2;

    result = 0;
    if (arg_1 != 0 && online_local_packet != 0) {
        result = 0;
        value_1 = 0;
        while (value_1 != 32) {
            value_2 = value_1 + 1;
            if (*(uint8 *)(online_local_packet + 8 * value_1++ + 6976) == (uint8)arg_1)
                return *(uint32 *)(online_local_packet + 8 * value_2 + 6972);
        }
    }
    return result;
}

// Probably: fills a large parameter struct with defaults.
int64 init_damage_parameters(int64 text, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, float amount_1) {
    int64 result;

    memset((void *)text, 0, 0x110u);
    result = 0x3FFFFFFFFFFF01LL;
    AT(uint64, text, 36) = 0xBF8000003F800000LL;
    AT(uint32, text, 48) = -1;
    AT(uint64, text, 56) = -1;
    AT(uint8, text, 72) = 2;
    AT(uint64, text, 80) = arg_1;
    AT(uint64, text, 104) = arg_2;
    AT(uint64, text, 112) = arg_3;
    AT(uint64, text, 120) = arg_4;
    AT(uint64, text, 196) = -1;
    AT(uint64, text, 208) = 0x3FFFFFFFFFFFFFLL;
    AT(uint32, text, 216) = 18;
    AT(uint8, text, 220) = 1;
    AT(float, text, 232) = amount_1;
    AT(uint64, text, 236) = 0xFF7FFFFFBF800000LL;
    AT(uint32, text, 256) = -1082130432;
    AT(uint64, text, 248) = 0xBF8000003F800000LL;
    AT(uint16, text, 265) = 257;
    AT(uint8, text, 260) = 1;
    return result;
}

// Finds or creates the relationship group used for player versus player.
int64 choose_pvp_group(int64 arg_1, int arg_2) {
    int64 current_online_local_packet, value_1, value_2, value_3, value_5, vehicle_pool_entity, vehicle_pool_entity_2, value_9, value_10,
        value_11, value_12, value_13, value_14, value_15;
    float amount_1, amount_2, amount_3;
    int ped_model_native, value_4, value_6, value_7, ped_model_native_2;
    uint64 i;
    uint32 value_8;
    int128 wide_1;
    Vec256 vector_1, vector_2, vector_3, vector_4;
    int *pointer_1;
    uint32 buffer_1[32];
    uint32 buffer_2[11];

    current_online_local_packet = online_local_packet;
    amount_1 = AT(float, online_local_packet, 8256);
    if (amount_1 == 0.0) {
        if (!AT(uint8, online_local_packet, 8268) || (amount_1 = 0.0, (uint32)(arg_2 - AT(uint32, online_local_packet, 8260)) >= 0x3E8)) {
            value_1 = 0;
            value_2 = 0;
            AT(uint8, online_local_packet, 8268) = 1;
            AT(uint32, current_online_local_packet, 8260) = arg_2;
            while (value_2 != 9472) {
                if (*(uint8 *)(online_player_table + value_2 + 29)) {
                    if ((uint32)is_remote_body_valid(value_2 + online_player_table, AT(uint64, arg_1, 24))) {
                        ped_model_native = get_ped_model_native((int128 *)(value_2 + online_player_table));
                        value_3 = (int)value_1;
                        value_1 = (uint32)(value_1 + 1);
                        buffer_1[value_3] = ped_model_native;
                    }
                }
                value_2 += 296;
            }
            amount_1 = 0.0;
            pointer_1 = (int *)&online_combat_data_243478;
            value_15 = value_1;
            value_14 = arg_1;
            for (i = 0; i <= 1 && amount_1 == 0.0; ++i) {
                value_4 = *pointer_1;
                amount_1 = 0.0;
                if ((call_native_with_arguments(NATIVE_IS_RELATIONSHIP_GROUP_ADDED, 1u, (uint32)*pointer_1, 0, 0, 0) & 1) != 0) {
                    if (!(uint32)is_group_hash_unused(value_4, buffer_1, value_15))
                        *(float *)&value_4 = 0.0;
                    amount_1 = *(float *)&value_4;
                }
                ++pointer_1;
            }
            if (amount_1 != 0.0)
                goto LABEL_50;
            value_5 = value_14;
            value_6 = 0;
            value_7 = 0;
            value_8 = 0;
            memset(&vector_1, 0, sizeof(vector_1));
            memset(&vector_2, 0, sizeof(vector_2));
            memset(&vector_3, 0, sizeof(vector_3));
            memset(&vector_4, 0, sizeof(vector_4));
            while (value_8 <= 0xFFF && !value_7) {
                vehicle_pool_entity = get_vehicle_pool_entity(value_8, buffer_2);
                if (vehicle_pool_entity) {
                    vehicle_pool_entity_2 = vehicle_pool_entity;
                    if (vehicle_pool_entity != AT(uint64, value_5, 24) && !(uint32)is_entity_remote_player_body(vehicle_pool_entity)) {
                        if ((uint32)is_human_ped(vehicle_pool_entity_2)) {
                            if (has_task_component(vehicle_pool_entity_2)) {
                                get_entity_script_handle(vehicle_pool_entity_2, &wide_1);
                                ped_model_native_2 = get_ped_model_native(&wide_1);
                                if ((uint32)is_group_hash_unused(ped_model_native_2, buffer_1, value_15)) {
                                    value_9 = 0;
                                    value_10 = value_6 & (uint32) ~(value_6 >> 31);
                                    while (value_10 != value_9) {
                                        if (LOW32(vector_1.m256_f32[2 * value_9]) == ped_model_native_2) {
                                            LOW32(value_10) = value_9;
                                            break;
                                        }
                                        ++value_9;
                                    }
                                    if ((uint32)value_10 == value_6 && value_6 < 16) {
                                        value_11 = value_6++;
                                        LOW32(vector_1.m256_f32[2 * value_11]) = ped_model_native_2;
                                    }
                                    if ((int)value_10 < value_6)
                                        ++LOW32(vector_1.m256_f32[2 * (uint32)value_10 + 1]);
                                }
                            }
                        }
                    }
                }
                value_7 = buffer_2[0];
                ++value_8;
            }
            value_12 = 0;
            amount_2 = 0.0;
            value_13 = value_6 & (uint32) ~(value_6 >> 31);
            amount_1 = 0.0;
            while (value_13 != value_12) {
                amount_3 = vector_1.m256_f32[2 * value_12 + 1];
                if (LOW32(amount_3) <= LOW32(amount_2)) {
                    if (amount_2 == 0.0 || LOW32(amount_3) != LOW32(amount_2)) {
                        amount_3 = amount_2;
                    } else if (LOW32(vector_1.m256_f32[2 * value_12]) <= LOW32(amount_1)) {
                        amount_3 = amount_2;
                    } else {
                        amount_1 = vector_1.m256_f32[2 * value_12];
                    }
                } else {
                    amount_1 = vector_1.m256_f32[2 * value_12];
                }
                ++value_12;
                amount_2 = amount_3;
            }
            if (amount_1 == 0.0) {
                amount_1 = 0.0;
            } else {
            LABEL_50:
                write_log_line("rv pvp: bodies' PvP group %x", LOW32(amount_1));
                AT(float, online_local_packet, 8256) = amount_1;
            }
        }
    }
    return LOW32(amount_1);
}

extern _UNKNOWN algn_2EB9D0;
extern Vec256 ymmword_2EB9B0;

// Replays other players' shots, blasts, projectiles and hits locally.
char replay_remote_combat_events(int64 arg_1, int arg_2, uint32 arg_3, char *text_1, uint32 arg_4, uint32 arg_5) {
    int64 value_1, value_2, value_3, value_7, value_11, value_12, current_online_scale_table, value_14, value_16, value_18, value_20, i,
        value_25, ped_weapon_manager;
    int64 ped_weapon_manager_2, ped_weapon_manager_3, ped_weapon_manager_4, value_26, value_27, value_29, j, value_32, value_33,
        current_online_scale_table_2, ii, value_36, current_outgoing_hit_events, current_outgoing_hit_events_2;
    int64 k, value_42, value_43, vehicle, value_47, n, value_48, value_49, current_remote_model_table, value_53, value_54, value_56, nn,
        value_64;
    int64 value_66, current_online_local_packet, value_69, value_70, value_74, remote_projectile_2, value_76, value_77, remote_projectile_3,
        hit_target_slot, text, value_78, remote_player_record_4, value_81;
    int64 usable_network_entity, usable_network_entity_2, value_86, value_87, value_88, value_89, i1, value_92, is_valid, value_94,
        value_96, value_109, value_110, value_111;
    int64 value_112, value_113, value_114, entity_component_checked, value_115, remote_projectile_4, value_117, hit_target_slot_2,
        hit_target_slot_3, value_118, value_126, value, value_127, value_129;
    int64 value_131, value_133, value_134, current_world_copy_table, value_135, current_outgoing_hit_events_3, value_139, value_140,
        native_position_entity, native_position_entity_2, mm, value_152, value_153, current_remote_model_table_2;
    int64 value_158, spawned_bullet_2, value_159, value_161, value_162, value_163, value_164, value_166, value_167, value_169,
        entity_component_checked_2, entity_component_checked_3, value_170, jj;
    int64 value_171, value_173, value_174, current_remote_model_table_3, value_181, current_online_local_packet_2, value_182, value_184,
        current_outgoing_hit_events_4, value_185, value_189, value_190, value_191, value_193;
    int64 value_194, remote_player_record_7, value_196, value_197, value_198, value_199, value_200;
    char value_4, value_8, value_13, value_19, value_30, value_60, value_71, value_83, value_98, value_144, value_148, value_150, value_176,
        value_186;
    int8 value_5, value_102, value_138;
    uint32 value_6, value_9, value_22, weapon_table_group, value_37, entity_network_id, value_52, value_68, value_79, value_85, value_90,
        value_95, value_97, vehicle_seat_occupant;
    uint32 value_142, value_145, value_151, value_187, value_201, value_202;
    int value_10, is_packed_direction_unit_2, value_15, value_17, value_21, value_23, value_24, is_packed_direction_unit_3, value_28,
        value_31, apply_remote_glass_break_2, value_34, value_35, remote_fire_points;
    int value_38, refresh_player_position_table_2, value_45, is_network_id_current_2, value_55, value_57, value_59, value_61, value_67,
        value_73, value_75, is_remote_body_valid_2, value_80, value_91;
    int value_93, value_99, value_101, value_106, expand_short_timestamp_2, is_hit_object_breakable_2, value_121, value_122, value_124,
        value_125, vehicle_pool_size, value_128, value_130, clear_ped_tasks_2;
    int value_136, value_137, session_time_ms, value_143, value_146, value_147, value_155, value_156, value_157, value_160, value_165,
        value_168, value_172, value_175;
    int value_177, value_178, value_179, value_180, value_183, add_blood_decals_2, value_188;
    float amount_1, vector_length, amount_2, amount_3, amount_4, m, amount_5, amount_6, amount_7, amount_8, capsule_distance,
        projectile_lead_time, amount_9, capsule_distance_2;
    float amount_10, amount_11, amount_12, amount_13, weapon_damage_value, capsule_distance_3, amount_14, capsule_distance_4, amount_15,
        amount_16, amount_17, amount_18, amount_19, amount_20;
    float amount_21, amount_22, amount_23, amount_24;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22, wide_23, wide_24, wide_25, wide_26, wide_27, wide_28;
    int128 wide_29, wide_30, wide_31, vehicle_2, wide_32, wide_33, wide_34, wide_35;
    int16 value_39, value_108, value_116;
    uint64 value_40, value_44, value_46, value_63, value_65, value_103, value_104, value_105, value_107, value_120, kk, value_141,
        value_149, value_192;
    uint64 value_195;
    uint8 value_41, value_50, value_58, value_62, value_119;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24;
    uint16 value_51, value_84, entity_network_id_2, value_123;
    bool value_72, value_82, value_100;
    int is_recipe_hash_kind_one_2, value_132;
    int32 value_154;
    uint64 *remote_player_record;
    uint8 *pointer_1;
    char *text_2;
    uint32 *pointer_2;
    uint64 *remote_player_record_2;
    char *remote_projectile;
    float *pointer_3;
    uint8 *pointer_4;
    uint64 *remote_player_record_3;
    char *text_3;
    uint32 *current_online_hit_table;
    char *text_4;
    uint32 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    uint64 *remote_player_record_5;
    uint128 *is_valid_2;
    uint32 *spawned_bullet;
    char *current_remote_combat_records;
    float *remote_player_record_6;
    char buffer_1[36];
    Vec256 buffer_2[2];
    uint64 buffer_3[6];
    Vec256 buffer_4[3];
    char *text_5;
    uint64 *remote_player_record_8;

    // Never set in the original either: leftovers of the registers.
    value_12 = 0;
    value_42 = 0;
    value_88 = 0;
    value_200 = arg_1;
    value_1 = arg_4;
    value_2 = arg_3;
    vector_23.m128_i32[0] = arg_2;
    remote_player_record = (uint64 *)find_remote_player_record(arg_2);
    value_199 = value_2;
    value_198 = value_1;
    LOW8(value_3) = (uint8)(value_2 - 12) < 0xF5u;
    if ((uint8)value_3 | ((uint8)value_1 < 0x10u))
        return value_3;
    wide_23 = *(uint128 *)text_1;
    if (!(uint32)is_vector_finite(&wide_23)) {
        value_11 = 66748;
    LABEL_15:
        LOW8(value_3) = player_link_state;
        ++AT(uint32, player_link_state, value_11);
        return value_3;
    }
    value_201 = arg_5;
    value_4 = value_199;
    value_5 = vector_23.m128_i8[0];
    value_6 = vector_23.m128_u8[0];
    value_7 = vector_23.m128_u8[0];
    if (!is_point_near_body_record(value_200, vector_23.m128_i8[0], &wide_23, online_combat_data_242ec0[(uint8)(value_199 - 3) < 2u])) {
        value_11 = 66736;
        goto LABEL_15;
    }
    value_8 = value_4;
    value_9 = value_201;
    text_5 = text_1;
    value_202 = value_6;
    if ((uint8)((value_8 & 7) - 1) <= 1u) {
        value_10 = HIGH32(wide_23);
        value_11 = 66752;
        if (!HIGH32(wide_23) || !(uint32)is_known_weapon_hash(HIGH_INT32(wide_23)) && !game_1ED7BE0(value_10, value_7, value_12))
            goto LABEL_15;
    }
    ++AT(uint32, player_link_state, 66740);
    if (remote_player_record && (uint32)is_remote_body_valid(remote_player_record, AT(uint64, value_200, 24))) {
        if (!*((uint8 *)remote_player_record + 266))
            remote_player_record = 0;
    } else {
        remote_player_record = 0;
    }
    value_13 = value_199;
    remote_player_record_8 = remote_player_record;
    value_195 = (uint8)value_198;
    LOW32(amount_24) = (uint8)value_199;
    if (((uint8)value_199 | 8) == 9) {
        online_current_step_name = "play: shot";
        current_online_scale_table = online_scale_table;
        if ((uint8)value_198 != 24)
            goto LABEL_40;
        if ((uint8)value_199 != 9)
            goto LABEL_40;
        if (!online_scale_table)
            goto LABEL_40;
        value_191 = *((uint64 *)text_5 + 2);
        wide_24 = *(uint128 *)text_5;
        is_packed_direction_unit_2 = is_packed_direction_unit((int64)&value_191 + 2);
        if (value_9 > 0x3E8 || !is_packed_direction_unit_2)
            goto LABEL_40;
        value_14 = current_online_scale_table + 140;
        value_15 = -1;
        value_16 = 0;
        pointer_1 = (uint8 *)(current_online_scale_table + 140);
        while (value_16 != 32) {
            value_17 = value_15;
            if (!*pointer_1)
                value_17 = value_16;
            if (value_15 >= 0)
                value_17 = value_15;
            if (*pointer_1 == value_5)
                value_17 = value_16;
            ++value_16;
            pointer_1 += 16;
            value_15 = value_17;
        }
        if (value_15 < 0)
            goto LABEL_40;
        value_18 = 16LL * (uint32)value_15;
        if (AT(uint8, value_14, value_18) == value_5) {
            value_19 = 0;
            if ((uint8)value_191)
                value_19 = value_202;
        } else {
            value_19 = value_5;
            if (!(uint8)value_191)
                goto LABEL_40;
        }
        AT(uint8, value_18, value_14) = value_19;
        value_20 = value_200;
        *(uint32 *)(current_online_scale_table + value_18 + 148) = HIGH32(wide_24);
        *(uint32 *)(current_online_scale_table + value_18 + 152) = AT(uint32, value_20, 8) + 250;
        *(uint32 *)(current_online_scale_table + value_18 + 142) = *(uint32 *)((char *)&value_191 + 2);
        *(uint16 *)(current_online_scale_table + value_18 + 146) = HIGH16(value_191);
    LABEL_40:
        if (value_9 > 0x3E8 || (uint8)(value_198 + 95) < 0x7Du || (uint8)value_199 != 1 || !current_online_scale_table)
            goto LABEL_100;
        value_21 = *((uint32 *)text_5 + 3);
        if (value_21) {
            value_22 = -59;
            for (i = 0; i != 3108; i += 28) {
                if (*(uint32 *)((char *)&data_26f930 + i) == value_21) {
                    if (value_22 > 0xFFFFFFF6)
                        goto LABEL_100;
                    break;
                }
                ++value_22;
            }
        }
        wide_28 = 0u;
        wide_29 = 0u;
        wide_26 = 0u;
        wide_27 = 0u;
        memset(buffer_4, 0, sizeof(buffer_4));
        memcpy(buffer_4, text_5, value_195);
        value_23 = LOW8(buffer_4[0].m256_f32[4]);
        if (LOW8(buffer_4[0].m256_f32[4]) > 0x10uLL || 8 * LOW8(buffer_4[0].m256_f32[4]) + 30 != (uint32)value_195)
            goto LABEL_100;
        if (!LOW8(buffer_4[0].m256_f32[4])) {
            if (remote_player_record_8) {
                ped_weapon_manager = get_ped_weapon_manager(remote_player_record_8[2]);
                if (ped_weapon_manager) {
                    ped_weapon_manager_2 = ped_weapon_manager;
                    if (AT(uint32, ped_weapon_manager, 16) == LOW32(buffer_4[0].m256_f32[3])) {
                        shatter_more_glass_pieces(ped_weapon_manager, remote_player_record_8[2], BYTE1(buffer_4[0].m256_f32[4]));
                        apply_remote_glass_break(ped_weapon_manager_2, buffer_4);
                    }
                }
            }
            goto LABEL_100;
        }
        value_24 = 1;
        text_2 = (char *)&buffer_4[0].m256_f32[7] + 2;
        value_25 = LOW8(buffer_4[0].m256_f32[4]) + 1LL;
        while (--value_25) {
            is_packed_direction_unit_3 = is_packed_direction_unit(text_2);
            text_2 += 8;
            if (!is_packed_direction_unit_3)
                goto LABEL_100;
        }
        if (remote_player_record_8) {
            ped_weapon_manager_3 = get_ped_weapon_manager(remote_player_record_8[2]);
            if (ped_weapon_manager_3) {
                ped_weapon_manager_4 = ped_weapon_manager_3;
                if (AT(uint32, ped_weapon_manager_3, 16) == LOW32(buffer_4[0].m256_f32[3])) {
                    wide_32 = 0u;
                    *(uint128 *)buffer_2[0].m256_f32 = *(uint128 *)remote_player_record_8;
                    buffer_2[1] = online_combat_block_244ca0;
                    value_26 = AT(uint64, ped_weapon_manager_3, 24);
                    if ((uint32)is_valid_pointer(value_26))
                        value_27 = AT(uint64, value_26, 48);
                    else
                        value_27 = 0;
                    value_28 = 0;
                    if ((uint32)is_valid_pointer(value_27))
                        value_29 = AT(uint64, value_27, 16);
                    else
                        value_29 = 0;
                    value_30 = 1;
                    if ((uint32)is_valid_pointer(value_29)) {
                        value_28 = AT(uint32, value_29, 76);
                        if ((uint32)(value_28 - 2) > 0xE) {
                            pointer_2 = 0;
                            value_28 = 0;
                        } else {
                            pointer_2 = (uint32 *)(value_29 + 76);
                            value_30 = 0;
                        }
                    } else {
                        pointer_2 = 0;
                    }
                    for (j = 0; j != 3; ++j)
                        *((float *)&wide_32 + j) = (float)(100.0 * (float)((float)*((int16 *)&buffer_4[0].m256_f32[7] + j + 1) / 32767.0)) +
                                                   buffer_4[0].m256_f32[j];
                    *(uint128 *)&buffer_2[0].m256_f32[4] = wide_32;
                    if (!value_30)
                        *pointer_2 = 2 * value_23 - 1;
                    value_31 = (*(uint64 *)GAME_DB00108);
                    call_native_no_result_buffer(NATIVE_SHOOT_TRIGGER_AT_COORDS, buffer_2, 8);
                    if (!value_30)
                        *pointer_2 = value_28;
                    value_9 = value_201;
                    if ((*(uint64 *)GAME_DB00108) != value_31 && (uint32)update_remote_fire_points(remote_player_record_8[2], buffer_4)) {
                        apply_remote_glass_break_2 = apply_remote_glass_break(ped_weapon_manager_4, buffer_4);
                        ++AT(uint32, online_scale_table, 656);
                        value_32 = BYTE1(buffer_4[0].m256_f32[4]);
                        if (BYTE1(buffer_4[0].m256_f32[4]) && !apply_remote_glass_break_2)
                            shatter_more_glass_pieces(ped_weapon_manager_4, remote_player_record_8[2], BYTE1(buffer_4[0].m256_f32[4]));
                    LABEL_99:
                        queue_position_fix(remote_player_record_8[2], buffer_4, value_32);
                    LABEL_100:
                        value_13 = value_199;
                        remote_player_record = remote_player_record_8;
                        if ((uint8)value_199 == 1) {
                            if ((uint32)((*(uint64 *)GAME_DB406E0) - 1) > 0x63)
                                value_36 = 0;
                            else
                                value_36 = *(uint64 *)(8LL * (*(uint64 *)GAME_DB406E0) + GAME_DB403B8);
                            *(uint64 *)&wide_24 = v_cvtpd2ps(AT(Vec128, value_200, 72)).m128_u64[0];
                            amount_1 = AT(double, value_200, 88);
                            *((float *)&wide_24 + 2) = amount_1;
                            LOW32(wide_31) = 1023879938;
                            if ((*(uint64 *)GAME_EB9961C) > 0.0049999999 && (*(uint64 *)GAME_EB9961C) < 0.1)
                                LOW32(wide_31) = (*(uint64 *)GAME_EB9961C);
                            if ((uint32)is_valid_pointer(value_36))
                                value_37 = AT(uint32, value_36, 496);
                            else
                                value_37 = 0;
                            if (online_hit_table && value_37 - 17 >= 0xFFFFFFF0 && AT(uint32, value_36, 272) == (*(uint64 *)GAME_EB99614) &&
                                AT(float, value_36, 264) <= 0.0) {
                                *(uint64 *)&wide_33 = value_37;
                                for (k = 0; (uint64)wide_33 != k; ++k)
                                    buffer_2[0].m256_f32[k] = 9.0;
                                *(uint64 *)&wide_34 = value_36;
                                vector_1.m128_i32[0] = 0x7FFFFFFF;
                                vector_1.m128_i32[1] = 0x7FFFFFFF;
                                vector_1.m128_i32[2] = 0x7FFFFFFF;
                                vector_1.m128_i32[3] = 0x7FFFFFFF;
                                refresh_player_position_table_2 = refresh_player_position_table();
                                value_43 = 0;
                                LOW32(remote_player_record_7) = refresh_player_position_table_2;
                                vector_24 = vector_1;
                                while ((uint32)value_43 != refresh_player_position_table_2) {
                                    if (is_player_near_point(value_43, (float *)&wide_24, 100.0, value_42)) {
                                        vehicle = get_vehicle_by_pool_index(value_43);
                                        if (vehicle) {
                                            value_194 = value_43;
                                            *(uint64 *)&vehicle_2 = vehicle;
                                            if (read_entity_bounds(vehicle, buffer_4)) {
                                                value_44 = 0;
                                                value_45 = -1;
                                                while (value_44 < (uint64)wide_33 && value_45) {
                                                    pointer_3 = *(float **)(wide_34 + 8 * value_44 + 368);
                                                    *(float *)&wide_35 = buffer_2[0].m256_f32[value_44];
                                                    if ((uint32)is_valid_pointer(pointer_3)) {
                                                        world_to_local_point(buffer_4, pointer_3, &wide_32);
                                                        rotate_into_local_space(buffer_4, pointer_3 + 8, &wide_30);
                                                        amount_3 = *(float *)&wide_35;
                                                        vector_2.m128_i32[0] = 981668463;
                                                        vector_2.m128_i32[1] = 981668463;
                                                        vector_2.m128_i32[2] = 981668463;
                                                        vector_2.m128_i32[3] = 981668463;
                                                        amount_4 = 0.0;
                                                        value_46 = 0;
                                                        for (m = *(float *)&wide_35; value_46 <= 2 && m > amount_4;
                                                             m = minf(maxf(vector_4.m128_f32[1], vector_4.m128_f32[0]), m)) {
                                                            vector_3.m128_i32[0] = *((uint32 *)&wide_32 + value_46);
                                                            vector_3.m128_i32[1] = vector_3.m128_i32[0];
                                                            vector_3.m128_i32[2] = vector_3.m128_i32[0];
                                                            vector_3.m128_i32[3] = vector_3.m128_i32[0];
                                                            vector_4.m128_i32[0] =
                                                                v_blendvps(vector_2, (Vec128) * ((uint32 *)&wide_30 + value_46),
                                                                           v_cmpltss((Vec128)0x3A83126Fu,
                                                                                     (Vec128)(*((uint32 *)&wide_30 + value_46) &
                                                                                              *(uint128 *)&vector_24)))
                                                                    .m128_u32[0];
                                                            vector_5 =
                                                                (Vec128)v_permilps(*(Vec128 *)&buffer_4[1].m256_f32[value_46++ + 4], 236);
                                                            vector_4.m128_i32[1] = vector_4.m128_i32[0];
                                                            vector_4.m128_i32[2] = vector_4.m128_i32[0];
                                                            vector_4.m128_i32[3] = vector_4.m128_i32[0];
                                                            vector_4.m128_u64[0] =
                                                                v_divps(v_subps(vector_5, vector_3), vector_4).m128_u64[0];
                                                            amount_4 = maxf(minf(vector_4.m128_f32[0], vector_4.m128_f32[1]), amount_4);
                                                        }
                                                        if (amount_4 > 0.0 && m > amount_4) {
                                                            if (value_45 < 0) {
                                                                vector_22.m128_f32[0] = amount_4;
                                                                entity_network_id = (uint16)get_entity_network_id(vehicle_2);
                                                                is_network_id_current_2 = is_network_id_current(entity_network_id);
                                                                amount_4 = vector_22.m128_f32[0];
                                                                amount_3 = *(float *)&wide_35;
                                                                value_45 = is_network_id_current_2;
                                                            }
                                                            if (value_45)
                                                                amount_3 = amount_4;
                                                            buffer_2[0].m256_f32[value_44] = amount_3;
                                                        }
                                                    }
                                                    ++value_44;
                                                }
                                            }
                                            refresh_player_position_table_2 = remote_player_record_7;
                                            LOW32(value_43) = value_194;
                                        }
                                    }
                                    value_43 = (uint32)(value_43 + 1);
                                }
                                value_47 = wide_34;
                                value_9 = value_201;
                                for (n = 0; n != (uint64)wide_33; ++n) {
                                    value_48 = *(uint64 *)(value_47 + 8 * n + 368);
                                    if ((uint32)is_valid_pointer(value_48)) {
                                        amount_5 = buffer_2[0].m256_f32[n];
                                        if (amount_5 < 9.0) {
                                            amount_6 = (float)((int)(float)(amount_5 / *(float *)&wide_31) + 1);
                                            value_49 = 0;
                                            amount_7 = amount_5 / (float)(*(float *)&wide_31 * amount_6);
                                            while (value_49 != 3) {
                                                *(float *)(value_48 + 4 * value_49 + 32) =
                                                    amount_7 * *(float *)(value_48 + 4 * value_49 + 32);
                                                ++value_49;
                                            }
                                            AT(float, value_48, 144) = (float)(amount_6 + -0.5) * *(float *)&wide_31;
                                        }
                                    }
                                }
                            }
                            value_13 = value_199;
                            remote_player_record = remote_player_record_8;
                        }
                        goto LABEL_115;
                    }
                    value_24 = 0;
                    ++AT(uint32, online_scale_table, 672);
                }
            }
        }
        AT(uint32, online_scale_table, 668) += value_24;
        value_33 = 0;
        *(uint64 *)&wide_32 = *(uint64 *)buffer_4[0].m256_f32;
        *((uint64 *)&wide_32 + 1) = LOW32(buffer_4[0].m256_f32[2]);
        wide_30 = 0u;
        while (value_33 != 3) {
            *((float *)&wide_30 + value_33) =
                (float)(100.0 * (float)((float)*((int16 *)&buffer_4[0].m256_f32[7] + value_33 + 1) / 32767.0)) +
                *((float *)&wide_32 + value_33);
            ++value_33;
        }
        *(uint64 *)buffer_2[1].m256_f32 = 0;
        *(uint128 *)&buffer_2[1].m256_f32[4] = 0u;
        *(uint64 *)&wide_25 = 0;
        memset(buffer_3, 0, sizeof(buffer_3));
        value_34 = LOW32(buffer_4[0].m256_f32[3]);
        *(uint64 *)&buffer_2[1].m256_f32[2] = 1;
        *(uint64 *)&buffer_2[1].m256_f32[4] = LOW32(buffer_4[0].m256_f32[3]);
        *((uint64 *)&wide_25 + 1) = 1;
        buffer_3[0] = 3212836864LL;
        *(uint128 *)buffer_2[0].m256_f32 = wide_32;
        *(uint128 *)&buffer_2[0].m256_f32[4] = wide_30;
        value_35 = (*(uint64 *)GAME_DB00108);
        call_native_no_result_buffer(NATIVE_SHOOT_SINGLE_BULLET_BETWEEN_COORDS_IGNORE_ENTITY, buffer_2, 16);
        current_online_scale_table_2 = online_scale_table;
        remote_fire_points = 0;
        ++AT(uint32, online_scale_table, 660);
        if ((*(uint64 *)GAME_DB00108) != value_35) {
            remote_fire_points = update_remote_fire_points(0, buffer_4);
            current_online_scale_table_2 = online_scale_table;
        }
        AT(uint32, current_online_scale_table_2, 664) += remote_fire_points;
        weapon_table_group = get_weapon_table_group(value_34);
        remote_player_record_2 = remote_player_record_8;
        if (weapon_table_group <= 8) {
            for (ii = 0; ii != 3; ++ii)
                *((float *)&wide_30 + ii) = (float)*((int16 *)&buffer_4[0].m256_f32[7] + ii + 1);
            spawn_remote_throw_effect(weapon_table_group, &wide_32, (float *)&wide_30);
        }
        if (!remote_player_record_2)
            goto LABEL_100;
        goto LABEL_99;
    }
LABEL_115:
    if ((uint8)(value_13 - 2) <= 2u) {
        online_current_step_name = "play: flight";
        current_outgoing_hit_events = outgoing_hit_events;
        if (!outgoing_hit_events) {
        LABEL_184:
            remote_player_record = remote_player_record_8;
            value_13 = value_199;
            value_9 = value_201;
            goto LABEL_185;
        }
        value_38 = AT(uint32, value_200, 8);
        if ((uint8)value_199 != 3) {
            if (LOW32(amount_24) == 2) {
                if ((uint8)value_198 == 68) {
                    LOW32(wide_25) = *((uint32 *)text_5 + 16);
                    wide_2 = *((uint128 *)text_5 + 1);
                    wide_1 = *(uint128 *)text_5;
                    wide_3 = *((uint128 *)text_5 + 3);
                    *(uint128 *)buffer_2[1].m256_f32 = *((uint128 *)text_5 + 2);
                    *(uint128 *)&buffer_2[1].m256_f32[4] = wide_3;
                    *(uint128 *)buffer_2[0].m256_f32 = wide_1;
                    *(uint128 *)&buffer_2[0].m256_f32[4] = wide_2;
                    if ((uint32)is_vector_finite((int64)&buffer_2[0].m256_f32[4])) {
                        vector_length = get_vector_length(&buffer_2[0].m256_f32[4]);
                        if (vector_length <= 400.0) {
                            value_39 = HIGH16(buffer_2[1].m256_f32[6]);
                            if (!find_remote_projectile(value_202, HIGH_INT16(buffer_2[1].m256_f32[6])) &&
                                is_recipe_hash_kind_one(LOW32(buffer_2[1].m256_f32[0]))) {
                                current_outgoing_hit_events_2 = outgoing_hit_events;
                                LOW16(wide_33) = value_39;
                                LOW8(wide_34) = wide_25;
                                if ((wide_25 & 2) == 0)
                                    goto LABEL_332;
                                value_40 = 1024;
                                amount_2 = buffer_2[0].m256_f32[3];
                                while (value_40 < 0x4F00) {
                                    if (*(uint8 *)(current_outgoing_hit_events_2 + value_40 + 1)) {
                                        if (AT(uint8, current_outgoing_hit_events_2, value_40) == vector_23.m128_i8[0] &&
                                            *(uint32 *)(current_outgoing_hit_events_2 + value_40 + 8) == LOW32(amount_2) &&
                                            (uint32)(value_38 - *(uint32 *)(current_outgoing_hit_events_2 + value_40 + 16)) >= 0x1F5) {
                                            get_distance_between_points_1367d5((float *)(current_outgoing_hit_events_2 + value_40 + 100),
                                                                               buffer_2[0].m256_f32);
                                            if (vector_length < 0.30000001) {
                                                *(uint16 *)(current_outgoing_hit_events_2 + value_40 + 4) = wide_33;
                                                *(uint32 *)(current_outgoing_hit_events_2 + value_40 + 16) = value_38;
                                                goto LABEL_184;
                                            }
                                        }
                                    }
                                    value_40 += 200LL;
                                }
                                value_95 = 0;
                                value_96 = 1025;
                                value_97 = 0;
                                while (value_96 != 20225) {
                                    value_98 = AT(uint8, current_outgoing_hit_events_2, value_96);
                                    value_99 = 0;
                                    value_82 = value_98 == 0;
                                    value_100 = value_98 != 0;
                                    value_101 =
                                        !value_82 && *(uint8 *)(current_outgoing_hit_events_2 + value_96 - 1) == vector_23.m128_i8[0];
                                    LOW8(value_99) = value_100;
                                    value_95 += value_101;
                                    value_96 += 200;
                                    value_97 += value_99;
                                }
                                if (value_95 <= 0xF && value_97 <= 0x5F) {
                                LABEL_332:
                                    value_102 = vector_23.m128_i8[0];
                                    value_103 = 1024;
                                    value_104 = 0;
                                    pointer_6 = 0;
                                    value_105 = 0;
                                    value_106 = 0;
                                    while (value_103 < 0x4F00) {
                                        pointer_7 = (uint8 *)(current_outgoing_hit_events_2 + value_103);
                                        if (*(uint8 *)(current_outgoing_hit_events_2 + value_103 + 1)) {
                                            value_107 = current_outgoing_hit_events_2 + value_103;
                                            if (value_105) {
                                                value_107 = current_outgoing_hit_events_2 + value_103;
                                                if (*(uint32 *)(current_outgoing_hit_events_2 + value_103 + 20) -
                                                        AT(uint32, value_105, 20) >=
                                                    0)
                                                    value_107 = value_105;
                                            }
                                            if (*pointer_7 == vector_23.m128_i8[0]) {
                                                ++value_106;
                                                if (pointer_6 && *(uint32 *)(current_outgoing_hit_events_2 + value_103 + 20) -
                                                                         *((uint32 *)pointer_6 + 5) >=
                                                                     0)
                                                    pointer_7 = pointer_6;
                                                pointer_6 = pointer_7;
                                            }
                                        } else {
                                            value_107 = value_105;
                                            if (!value_104)
                                                value_104 = current_outgoing_hit_events_2 + value_103;
                                        }
                                        value_103 += 200LL;
                                        value_105 = value_107;
                                    }
                                    if (value_106 > 15 || !value_104) {
                                        if (!value_106)
                                            pointer_6 = (uint8 *)value_105;
                                        flush_pending_hit_event(pointer_6);
                                        value_104 = (uint64)pointer_6;
                                    }
                                    value_108 = wide_33;
                                    AT(uint64, value_104, 192) = 0;
                                    value_109 = value_200;
                                    value_110 = value_202;
                                    *(uint64 *)&wide_35 = value_104;
                                    *(uint128 *)value_104 = 0u;
                                    AT(uint128, value_104, 16) = 0u;
                                    AT(uint128, value_104, 160) = 0u;
                                    AT(uint128, value_104, 176) = 0u;
                                    AT(uint128, value_104, 128) = 0u;
                                    AT(uint128, value_104, 144) = 0u;
                                    AT(uint128, value_104, 96) = 0u;
                                    AT(uint128, value_104, 112) = 0u;
                                    AT(uint128, value_104, 64) = 0u;
                                    AT(uint128, value_104, 80) = 0u;
                                    AT(uint128, value_104, 32) = 0u;
                                    AT(uint128, value_104, 48) = 0u;
                                    *(uint8 *)value_104 = value_102;
                                    AT(uint16, value_104, 4) = value_108;
                                    AT(float, value_104, 8) = buffer_2[0].m256_f32[3];
                                    AT(uint32, value_104, 16) = value_38;
                                    AT(uint32, value_104, 20) = value_38;
                                    expand_short_timestamp_2 =
                                        expand_short_timestamp(HIGH_INT16(buffer_2[1].m256_f32[7]), value_110, value_109);
                                    value_82 = (wide_34 & 2) == 0;
                                    AT(uint32, wide_35, 192) = expand_short_timestamp_2;
                                    value_111 = wide_35;
                                    AT(uint8, wide_35, 3) = value_82;
                                    value_112 = wide_35;
                                    wide_15 = *(uint128 *)&buffer_2[0].m256_f32[4];
                                    wide_17 = *(uint128 *)&buffer_2[1].m256_f32[4];
                                    wide_16 = *(uint128 *)buffer_2[1].m256_f32;
                                    AT(uint128, value_111, 32) = *(uint128 *)buffer_2[0].m256_f32;
                                    AT(uint128, value_111, 48) = wide_15;
                                    value_113 = wide_35;
                                    AT(uint128, wide_35, 64) = wide_16;
                                    AT(uint128, value_113, 80) = wide_17;
                                    AT(uint32, value_112, 96) = wide_25;
                                    is_recipe_hash_kind_one_2 = is_recipe_hash_kind_one(LOW32(buffer_2[0].m256_f32[7]));
                                    value_114 = wide_35;
                                    remote_player_record_5 = remote_player_record_8;
                                    if (!is_recipe_hash_kind_one_2)
                                        AT(uint32, wide_35, 60) = 0;
                                    AT(uint128, value_114, 100) = *(uint128 *)buffer_2[0].m256_f32;
                                    AT(uint64, value_114, 116) = *(uint64 *)&buffer_2[0].m256_f32[4];
                                    AT(float, value_114, 124) = buffer_2[0].m256_f32[6];
                                    AT(uint64, value_114, 128) = *(uint64 *)&buffer_2[1].m256_f32[3];
                                    AT(uint16, value_114, 140) = LOW16(buffer_2[1].m256_f32[6]);
                                    AT(float, value_114, 136) = buffer_2[1].m256_f32[5];
                                    AT(float, value_114, 142) = *(float *)((char *)&buffer_2[1].m256_f32[6] + 2);
                                    LOW32(buffer_4[2].m256_f32[0]) = wide_25;
                                    buffer_4[1] = buffer_2[1];
                                    buffer_4[0] = buffer_2[0];
                                    projectile_lead_time = get_projectile_lead_time((uint8 *)value_114, value_109);
                                    predict_ballistic_motion(value_114 + 100, 1, buffer_4, (int64)&buffer_4[0].m256_f32[4],
                                                             projectile_lead_time);
                                    if (!remote_player_record_5 || (wide_25 & 2) != 0)
                                        goto LABEL_507;
                                    if ((uint32)is_online_feature_enabled(2) && (entity_component_checked = get_entity_component_checked(
                                                                                     GAME_A3A4F0, remote_player_record_5[2])) != 0)
                                        value_115 = game_792A50(entity_component_checked + 5136, 0);
                                    else
                                        value_115 = 0;
                                    is_valid_2 = (uint32)is_valid_pointer(value_115) ? *(uint128 **)(value_115 + 832) : 0LL;
                                    *(uint64 *)&wide_24 = 0;
                                    LOW32(wide_33) = get_vector_length(&buffer_4[0].m256_f32[4]);
                                    if (!(uint32)is_valid_pointer(is_valid_2))
                                        goto LABEL_507;
                                    if (AT(uint32, value_115, 16) != LOW32(buffer_4[0].m256_f32[3]))
                                        goto LABEL_507;
                                    if (AT(uint8, value_115, 4168))
                                        goto LABEL_507;
                                    if (*(float *)&wide_33 <= 0.5)
                                        goto LABEL_507;
                                    value_161 = 0;
                                    memset(&online_combat_data_2eb8a0, 0, 0x110u);
                                    amount_17 = *(float *)&wide_33;
                                    while (value_161 != 3) {
                                        amount_18 = buffer_4[0].m256_f32[value_161 + 4];
                                        wide_20 = LOW32(buffer_4[0].m256_f32[value_161]);
                                        *(uint32 *)((char *)&online_combat_block_2eb9f0 + value_161 * 4) = wide_20;
                                        *(float *)((char *)&online_combat_data_2eba00 + value_161 * 4) =
                                            (float)((float)(amount_18 / amount_17) * 30.0) + *(float *)&wide_20;
                                        ++value_161;
                                    }
                                    wide_21 = is_valid_2[4];
                                    wide_22 = is_valid_2[5];
                                    *(uint128 *)algn_2EB9D0 = is_valid_2[6];
                                    *(uint128 *)ymmword_2EB9B0.m256_f32 = wide_21;
                                    *(uint128 *)&ymmword_2EB9B0.m256_f32[4] = wide_22;
                                    online_combat_block_2eb9e0 = online_combat_block_2eb9f0;
                                    online_combat_long_2eb8c4 = 0xBF8000003F800000LL;
                                    online_combat_int_2eb8d0 = -1;
                                    online_combat_long_2eb8d8 = -1;
                                    online_combat_byte_2eb8e8 = 2;
                                    online_combat_long_2eb8f0 = remote_player_record_8[2];
                                    online_combat_long_2eb908 = (int64)&online_combat_block_2eb9b0;
                                    online_combat_long_2eb910 = (int64)&online_combat_block_2eb9f0;
                                    online_combat_long_2eb918 = (int64)&online_combat_data_2eba00;
                                    online_combat_long_2eb964 = -1;
                                    online_combat_long_2eb970 = 0x3FFFFFFFFFFFFFLL;
                                    online_combat_byte_2eb97c = 1;
                                    online_combat_long_2eb988 = 0xBF80000000000000LL;
                                    online_combat_int_2eb990 = decode_projectile_lifetime(LOW16(buffer_4[1].m256_f32[7]));
                                    online_combat_int_2eb994 = wide_33;
                                    online_combat_long_2eb998 = 0xBF8000003F800000LL;
                                    online_combat_int_2eb9a0 = -1082130432;
                                    online_combat_byte_2eb9a4 = 1;
                                    online_combat_short_2eb9a9 = 257;
                                    game_401050(GAME_EAB6F10);
                                    game_385CBB0(value_115, &online_combat_data_2eb8a0, &wide_24, 0);
                                    game_401000(GAME_EAB6F10);
                                    value_169 = wide_24;
                                    if (!(uint32)is_valid_pointer(wide_24))
                                        goto LABEL_507;
                                    entity_component_checked_2 = get_entity_component_checked(GAME_CODE_C68B50, value_169);
                                    if (entity_component_checked_2) {
                                        entity_component_checked_3 = entity_component_checked_2;
                                        bind_projectile_object(wide_35, entity_component_checked_2);
                                        vector_21.m128_i32[0] = 1120403456;
                                        vector_21.m128_i32[1] = 1120403456;
                                        vector_21.m128_i32[2] = 1120403456;
                                        vector_21.m128_i32[3] = 1120403456;
                                        ++AT(uint32, outgoing_hit_events, 21024);
                                        *(uint64 *)&wide_32 =
                                            v_divps(v_cvtdq2ps((Vec128)v_pmovsxwd((Vec128)LOW32(buffer_2[1].m256_f32[5]))), vector_21)
                                                .m128_u64[0];
                                        *((float *)&wide_32 + 2) = (float)LOW_INT16(buffer_2[1].m256_f32[6]) / 100.0;
                                        unpack_quaternion_int16((int64)&buffer_2[1].m256_f32[3], &wide_24);
                                        if ((wide_25 & 1) != 0) {
                                            value_184 = 0;
                                            apply_projectile_transform(entity_component_checked_3, buffer_4, &buffer_4[0].m256_f32[4],
                                                                       &wide_24, &wide_32, 0);
                                            current_outgoing_hit_events_4 = outgoing_hit_events;
                                            while (1) {
                                                value_185 = value_184 + 12;
                                                if (value_184 == 384)
                                                    break;
                                                value_186 = *(uint8 *)(outgoing_hit_events + value_184 + 20224);
                                                if (value_186 != vector_23.m128_i8[0]) {
                                                    value_184 += 12;
                                                    if (value_186)
                                                        continue;
                                                }
                                                *(uint8 *)(outgoing_hit_events + value_185 + 20212) = vector_23.m128_i8[0];
                                                amount_20 = buffer_2[0].m256_f32[3];
                                                *(float *)(current_outgoing_hit_events_4 + value_185 + 20216) = buffer_2[0].m256_f32[3];
                                                *(uint32 *)(current_outgoing_hit_events_4 + value_185 + 20220) = value_38;
                                                remote_player_record_6 = (float *)remote_player_record_8;
                                                *((uint8 *)remote_player_record_8 + 35) = 1;
                                                remote_player_record_6[23] = amount_20;
                                                *((uint32 *)remote_player_record_6 + 19) = value_38;
                                                remote_player_record_6[22] = 0.0;
                                                goto LABEL_184;
                                            }
                                        } else {
                                            set_projectile_velocity(entity_component_checked_3, &buffer_4[0].m256_f32[4], &wide_32);
                                        }
                                    } else {
                                    LABEL_507:
                                        value_170 = *(uint64 *)&buffer_2[1].m256_f32[1];
                                        current_remote_combat_records = (char *)&remote_combat_records;
                                        for (jj = 0; jj != 8; ++jj) {
                                            if (!current_remote_combat_records[20]) {
                                                if ((uint32)is_model_large_enough(*(int64 *)&buffer_2[1].m256_f32[1]) &&
                                                    (uint32)has_free_script_handle_slots() &&
                                                    (int)probe_for_ground_or_obstacle(buffer_2, value_170, current_remote_combat_records) >=
                                                        0) {
                                                    current_remote_combat_records[20] = 1;
                                                    value_171 = wide_35;
                                                    *((uint32 *)current_remote_combat_records + 4) = menu_frame_counter;
                                                    AT(uint8, value_171, 1) = 1;
                                                    AT(uint16, value_171, 6) = jj;
                                                    goto LABEL_184;
                                                }
                                                break;
                                            }
                                            current_remote_combat_records += 24;
                                        }
                                        ++AT(uint32, outgoing_hit_events, 21032);
                                    }
                                }
                            }
                            goto LABEL_184;
                        }
                    }
                }
            } else if ((uint8)value_198 == 20) {
                remote_projectile = (char *)find_remote_projectile(value_202, *((uint16 *)text_5 + 8));
                if (remote_projectile)
                    flush_pending_hit_event(remote_projectile);
                goto LABEL_184;
            }
            goto LABEL_183;
        }
        value_41 = value_198;
        if ((uint8)value_198 == 92 || (uint32)value_195 == 52) {
            memset(buffer_4, 0, 92);
            memcpy(buffer_4, text_5, value_195);
            if ((uint32)is_vector_finite((int64)&buffer_4[0].m256_f32[4])) {
                if (get_vector_length(&buffer_4[0].m256_f32[4]) <= 400.0 && LOW8(buffer_4[1].m256_f32[4]) <= 3u) {
                    if (value_41 ^ 0x5C | LOW8(buffer_4[1].m256_f32[4]) ^ 3) {
                        if ((LOW8(buffer_4[1].m256_f32[4]) != 3) == (value_41 != 92))
                            goto LABEL_256;
                    } else if ((uint32)is_vector_finite((int64)&buffer_4[1].m256_f32[7]) &&
                               (!BYTE2(buffer_4[2].m256_f32[6]) ||
                                BYTE2(buffer_4[2].m256_f32[6]) != 1 && BYTE2(buffer_4[2].m256_f32[6]) <= 4u)) {
                    LABEL_256:
                        remote_projectile_2 = find_remote_projectile(value_202, HIGH_INT16(buffer_4[1].m256_f32[2]));
                        if (remote_projectile_2) {
                            wide_11 = *(uint128 *)&buffer_4[0].m256_f32[4];
                            wide_10 = *(uint128 *)buffer_4[0].m256_f32;
                            wide_13 = *(uint128 *)&buffer_4[1].m256_f32[4];
                            wide_12 = *(uint128 *)buffer_4[1].m256_f32;
                            wide_14 = *(uint128 *)&buffer_4[2].m256_f32[3];
                            value_76 = value_202;
                            value_77 = value_200;
                            remote_projectile_3 = remote_projectile_2;
                            AT(uint128, remote_projectile_2, 160) = *(uint128 *)&buffer_4[1].m256_f32[7];
                            AT(uint128, remote_projectile_2, 176) = wide_14;
                            AT(uint128, remote_projectile_2, 132) = wide_12;
                            AT(uint128, remote_projectile_2, 148) = wide_13;
                            AT(uint128, remote_projectile_2, 100) = wide_10;
                            AT(uint128, remote_projectile_2, 116) = wide_11;
                            AT(uint32, remote_projectile_2, 16) = value_38;
                            AT(uint32, remote_projectile_2, 192) =
                                expand_short_timestamp(HIGH_INT16(buffer_4[1].m256_f32[3]), value_76, value_77);
                            AT(uint8, remote_projectile_3, 3) = 0;
                            if (AT(uint8, remote_projectile_3, 1) == 2) {
                                hit_target_slot = resolve_hit_target_slot(remote_projectile_3);
                                if (hit_target_slot)
                                    drive_remote_projectile(remote_projectile_3, hit_target_slot, value_200);
                            }
                        }
                        goto LABEL_184;
                    }
                }
            }
        }
    LABEL_183:
        ++AT(uint32, current_outgoing_hit_events, 21032);
        goto LABEL_184;
    }
LABEL_185:
    if ((uint8)(value_13 - 5) > 3u)
        goto LABEL_275;
    online_current_step_name = "play: blast";
    current_remote_model_table = remote_model_table;
    if (!remote_model_table)
        goto LABEL_275;
    value_50 = value_198;
    if ((uint8)value_199 == 5 && (uint8)value_198 >= 0x30u) {
        wide_4 = *(uint128 *)text_5;
        wide_5 = *((uint128 *)text_5 + 2);
        *(uint128 *)&buffer_4[0].m256_f32[4] = *((uint128 *)text_5 + 1);
        *(uint128 *)buffer_4[1].m256_f32 = wide_5;
        *(uint128 *)buffer_4[0].m256_f32 = wide_4;
        value_51 = HIGH8(buffer_4[1].m256_f32[2]);
        if ((uint32)(*(uint64 *)GAME_DB455F8) <= HIGH8(buffer_4[1].m256_f32[2]))
            goto LABEL_273;
        if (buffer_4[0].m256_f32[6] <= 0.0)
            goto LABEL_273;
        vector_6 = (Vec128)LOW32(buffer_4[0].m256_f32[7]);
        if (buffer_4[0].m256_f32[7] < 0.0 || buffer_4[1].m256_f32[0] < -1.0 || buffer_4[1].m256_f32[1] < -1.0)
            goto LABEL_273;
        vector_6.m128_i32[1] = LOW32(buffer_4[1].m256_f32[0]);
        value_52 = HIGH8(buffer_4[1].m256_f32[2]);
        value_53 = remote_model_table + 7232;
        vector_7.m128_i32[0] = minf(20.0, buffer_4[0].m256_f32[6]);
        vector_7.m128_i32[3] = LOW32(buffer_4[1].m256_f32[1]);
        vector_7.m128_i32[1] = 0;
        vector_7.m128_i32[2] = 0;
        vector_8 = v_shufps(vector_7, v_minps((Vec128)0x40A0000041A00000uLL, vector_6), 76);
        *(Vec128 *)&buffer_4[0].m256_f32[6] =
            v_blendvps(v_shufps(vector_8, vector_8, 120), (Vec128)online_combat_block_242360,
                       v_blendps(v_cmpltps(*(Vec128 *)&buffer_4[0].m256_f32[6], (Vec128)online_combat_block_242360),
                                 v_cmpltps((Vec128)online_combat_block_242360, *(Vec128 *)&buffer_4[0].m256_f32[6]), 8));
        vector_22 = *(Vec128 *)&buffer_4[0].m256_f32[6];
        value_54 = AT(uint64, value_200, 8);
        value_55 = -1;
        value_56 = 0;
        pointer_4 = (uint8 *)(remote_model_table + 7232);
        while (value_56 != 32) {
            value_57 = value_55;
            if (!*pointer_4)
                value_57 = value_56;
            if (value_55 >= 0)
                value_57 = value_55;
            if (*pointer_4 == vector_23.m128_i8[0])
                value_57 = value_56;
            ++value_56;
            pointer_4 += 12;
            value_55 = value_57;
        }
        if (value_55 < 0) {
            pointer_5 = (uint32 *)(remote_model_table + 7236);
            value_92 = 0;
            value_55 = 0;
            while (value_92 != 32) {
                value_93 = value_92;
                if (*pointer_5 - *(uint32 *)(value_53 + 12LL * (uint32)value_55 + 4) >= 0)
                    value_93 = value_55;
                ++value_92;
                pointer_5 += 3;
                value_55 = value_93;
            }
        }
        value_74 = value_53 + 12LL * value_55;
        if (*(uint8 *)value_74 == vector_23.m128_i8[0]) {
            vector_15 = (Vec128)AT(uint32, value_74, 8);
            value_75 = AT(uint32, value_74, 4);
        } else {
            vector_15 = (Vec128)0x41C00000u;
            value_75 = AT(uint64, value_200, 8);
            *(uint8 *)value_74 = vector_23.m128_i8[0];
        }
        vector_15.m128_f32[0] = vector_15.m128_f32[0] + (float)((float)((float)(uint32)(value_54 - value_75) * 20.0) / 1000.0);
        vector_16 = (Vec128)0x41C00000u;
        vector_16.m128_i32[0] = minf(24.0, vector_15.m128_f32[0]);
        vector_17 = v_andnps(v_cmpltss(vector_15, (Vec128)0), vector_16);
        AT(uint32, value_74, 8) = vector_17.m128_i32[0];
        AT(uint32, value_74, 4) = value_54;
        if (vector_17.m128_f32[0] < 1.0)
            goto LABEL_273;
        value_79 = AT(uint32, current_remote_model_table, 13472);
        if (value_79 >= 0x10)
            goto LABEL_273;
        vector_17.m128_f32[0] = vector_17.m128_f32[0] + -1.0;
        AT(uint32, value_74, 8) = vector_17.m128_i32[0];
        AT(uint32, current_remote_model_table, 13472) = value_79 + 1;
        value_116 = HIGH16(buffer_4[1].m256_f32[3]);
        if (!HIGH16(buffer_4[1].m256_f32[3]))
            goto LABEL_423;
        LOW32(wide_35) = value_51;
        if (outgoing_hit_events && (remote_projectile_4 = find_remote_projectile(value_202, HIGH_INT16(buffer_4[1].m256_f32[3]))) != 0 &&
            (value_117 = remote_projectile_4, AT(uint8, remote_projectile_4, 1) == 2) &&
            (hit_target_slot_2 = resolve_hit_target_slot(remote_projectile_4)) != 0) {
            hit_target_slot_3 = hit_target_slot_2;
            get_object_bone_position(hit_target_slot_2, &value_196, (Vec128 *)buffer_2, AS(vec_f4, vector_17));
            if (AT(uint8, value_117, 2)) {
                is_hit_object_breakable_2 = is_hit_object_breakable(value_117, hit_target_slot_3);
            LABEL_540:
                value_52 = wide_35;
                if (is_hit_object_breakable_2 &&
                    (float)((float)((float)(amount_23 - buffer_4[0].m256_f32[2]) * (float)(amount_23 - buffer_4[0].m256_f32[2])) +
                            (float)((float)((float)(*(float *)&value_196 - buffer_4[0].m256_f32[0]) *
                                            (float)(*(float *)&value_196 - buffer_4[0].m256_f32[0])) +
                                    (float)((float)(*((float *)&value_196 + 1) - buffer_4[0].m256_f32[1]) *
                                            (float)(*((float *)&value_196 + 1) - buffer_4[0].m256_f32[1])))) < 100.0) {
                    buffer_4[0].m256_f32[2] = amount_23;
                    *(uint64 *)buffer_4[0].m256_f32 = value_196;
                }
                goto LABEL_423;
            }
        } else {
            value_138 = vector_23.m128_i8[0];
            if (vector_23.m128_i8[0]) {
                current_outgoing_hit_events_3 = outgoing_hit_events;
                value_139 = 0;
                for (kk = 0; current_outgoing_hit_events_3 && kk <= 0xF; ++kk) {
                    if (*(uint8 *)(current_outgoing_hit_events_3 + value_139 + 20620) == value_138 &&
                        *(uint16 *)(current_outgoing_hit_events_3 + value_139 + 20622) == value_116) {
                        session_time_ms = get_session_time_ms();
                        current_outgoing_hit_events_3 = outgoing_hit_events;
                        if ((uint32)(session_time_ms - *(uint32 *)(outgoing_hit_events + value_139 + 20628)) <= 0x3E7) {
                            amount_23 = *(float *)(outgoing_hit_events + value_139 + 20640);
                            value_196 = *(uint64 *)(outgoing_hit_events + value_139 + 20632);
                            is_hit_object_breakable_2 = *(uint8 *)(outgoing_hit_events + value_139 + 20621);
                            goto LABEL_540;
                        }
                    }
                    value_139 += 24;
                }
            }
        }
        value_52 = wide_35;
    LABEL_423:
        value_140 = value_200;
        value_141 = v_cvtpd2ps(AT(Vec128, value_200, 72)).m128_u64[0];
        LOW32(wide_31) = AT(uint32, value_200, 8);
        *(uint64 *)&wide_30 = value_141;
        *(float *)&value_141 = AT(double, value_200, 88);
        DWORD2(wide_30) = value_141;
        if ((uint32)read_weapon_stats(value_52, &wide_24))
            weapon_damage_value = get_weapon_damage_value(&wide_24, buffer_4);
        else
            weapon_damage_value = 0.0;
        value_142 = 0;
        value_82 = AT(uint8, value_140, 50) == 0;
        *(float *)&wide_35 = weapon_damage_value;
        if (value_82) {
            LOW32(vehicle_2) = 0;
        } else {
            capsule_distance_3 = get_capsule_distance(&wide_30, buffer_4);
            LOW8(value_143) = (float)(*(float *)&wide_35 + 1.0) > capsule_distance_3;
            LOW32(vehicle_2) = value_143;
        }
        value_144 = value_202;
        LOW32(amount_24) = is_plain_bullet_weapon(value_52);
        native_position_entity = get_native_position_entity();
        *(uint64 *)&wide_33 = native_position_entity;
        amount_14 = *(float *)&wide_35;
        if (*(float *)&wide_35 > 0.0) {
            LOW32(native_position_entity) = get_vehicle_pool_size();
            amount_14 = *(float *)&wide_35;
            value_142 = native_position_entity;
        }
        value_145 = 0;
        value_146 = 0;
        vector_24.m128_i32[0] = value_142;
        *(float *)&wide_34 = amount_14 + 6.0;
        while (value_145 < value_142 && value_146 <= 3) {
            native_position_entity = get_vehicle_by_pool_index(value_145);
            if (native_position_entity) {
                native_position_entity_2 = native_position_entity;
                if (native_position_entity == AT(uint64, value_200, 112) ||
                    (LOW32(native_position_entity) = is_entity_ours_to_touch(native_position_entity, wide_33),
                     (uint32)native_position_entity) &&
                        (LOW32(native_position_entity) = is_entity_excluded_from_sync(native_position_entity_2),
                         !(uint32)native_position_entity) &&
                        (LOW32(native_position_entity) = is_own_handle_registered(native_position_entity_2),
                         !(uint32)native_position_entity)) {
                    value_147 = value_146;
                    get_entity_coords_3d(native_position_entity_2, &wide_32);
                    capsule_distance_4 = get_capsule_distance(&wide_32, buffer_4);
                    if (*(float *)&wide_34 > capsule_distance_4) {
                        LOW32(native_position_entity) = value_146++;
                        *(uint64 *)&buffer_2[0].m256_f32[2 * value_147] = native_position_entity_2;
                    }
                    value_142 = vector_24.m128_i32[0];
                }
            }
            value_144 = value_202;
            ++value_145;
        }
        value_148 = vehicle_2 | (value_146 != 0);
        if (value_148 == 1 &&
            (LOW32(native_position_entity) = can_players_interact(AT(uint8, value_200, 53), value_144), !(uint32)native_position_entity)) {
            LOW32(wide_33) = 0;
            LOW32(wide_34) = 1;
        } else {
            LOW32(wide_34) = 0;
            LOW8(native_position_entity) = value_148 & (LOW32(amount_24) != 0);
            LOW32(wide_33) = native_position_entity;
        }
        log_replayed_shot(buffer_4, wide_31);
        if (remote_player_record_8)
            value_149 = remote_player_record_8[2];
        else
            value_149 = 0;
        *(uint64 *)&wide_32 = value_149;
        vector_24.m128_u64[0] = value_149;
        value_150 = LOW8(buffer_4[1].m256_f32[3]);
        *((uint64 *)&wide_32 + 1) = AT(uint64, value_200, 24);
        if ((LOW8(buffer_4[1].m256_f32[3]) & 0x10) != 0) {
            for (mm = 0; mm != 2; ++mm) {
                value_152 = *((uint64 *)&wide_32 + mm);
                if (value_152) {
                    value_151 = AT(uint32, value_152, 160);
                    if ((uint32)is_instant_hit_weapon(value_151))
                        goto LABEL_454;
                }
            }
        }
        value_151 = -196609;
    LABEL_454:
        amount_15 = 0.0;
        if ((uint8)wide_33)
            amount_16 = 9.094947e-13;
        else
            amount_16 = 0.0;
        vector_19 = v_movshdup(vector_22);
        value_153 = vector_24.m128_u64[0];
        if (!(uint8)wide_34)
            amount_15 = vector_19.m128_f32[0];
        vector_24 = vector_19;
        fire_replayed_bullet(buffer_4, value_153, value_151, value_202, amount_16, amount_15);
        current_remote_model_table_2 = remote_model_table;
        ++AT(uint32, remote_model_table, 13488);
        if (amount_24 == 0.0) {
            spawned_bullet = 0;
        } else {
            spawned_bullet = find_spawned_bullet(buffer_4);
            current_remote_model_table_2 = remote_model_table;
        }
        value_154 = vector_24.m128_i32[0];
        value_155 = wide_31 | 1;
        if (((uint8)vehicle_2 & (uint8)wide_34) == 1)
            AT(uint32, current_remote_model_table_2, 10828) = value_155;
        value_156 = AT(uint32, current_remote_model_table_2, 13468);
        value_157 = value_156 + 1;
        value_158 = 136LL * (value_156 & 0xF);
        AT(uint32, current_remote_model_table_2, 13468) = value_157;
        *(uint128 *)(current_remote_model_table_2 + value_158 + 5152) = 0u;
        *(uint128 *)(current_remote_model_table_2 + value_158 + 5168) = 0u;
        *(uint128 *)(current_remote_model_table_2 + value_158 + 5120) = 0u;
        *(uint128 *)(current_remote_model_table_2 + value_158 + 5136) = 0u;
        *(uint128 *)(current_remote_model_table_2 + value_158 + 5088) = 0u;
        *(uint128 *)(current_remote_model_table_2 + value_158 + 5104) = 0u;
        *(uint128 *)(current_remote_model_table_2 + value_158 + 5056) = 0u;
        *(uint128 *)(current_remote_model_table_2 + value_158 + 5072) = 0u;
        *(uint64 *)(current_remote_model_table_2 + value_158 + 5184) = 0;
        wide_19 = (uint32)wide_35;
        *(uint64 *)(current_remote_model_table_2 + value_158 + 5072) = *(uint64 *)buffer_4[0].m256_f32;
        *(float *)(current_remote_model_table_2 + value_158 + 5080) = buffer_4[0].m256_f32[2];
        LOW8(value_157) = vector_23.m128_i8[0];
        *(uint32 *)(current_remote_model_table_2 + value_158 + 5068) = value_155;
        *(uint32 *)(current_remote_model_table_2 + value_158 + 5084) = wide_19;
        *(uint32 *)(current_remote_model_table_2 + value_158 + 5088) = value_154;
        *(uint8 *)(current_remote_model_table_2 + value_158 + 5092) = value_157;
        *(uint8 *)(current_remote_model_table_2 + value_158 + 5093) = value_51;
        value_9 = value_201;
        *(uint8 *)(current_remote_model_table_2 + value_158 + 5094) = (value_150 & 0x10) != 0;
        if (spawned_bullet) {
            spawned_bullet_2 = current_remote_model_table_2 + value_158 + 5056;
            *(uint64 *)spawned_bullet_2 = spawned_bullet;
            AT(uint32, spawned_bullet_2, 8) = spawned_bullet[1690];
            LOW8(spawned_bullet_2) = wide_33 & vehicle_2;
            *((uint8 *)spawned_bullet + 4398) = 1;
            if ((uint8)spawned_bullet_2 == 1)
                queue_replayed_projectile(spawned_bullet, 0, value_202, (int64 *)buffer_4, *(float *)&wide_35);
            if ((uint8)wide_33) {
                value_159 = 0;
                value_160 = value_146 & ~(value_146 >> 31);
                while (value_160 != value_159)
                    queue_replayed_projectile(spawned_bullet, *(uint64 *)&buffer_2[0].m256_f32[2 * value_159++], value_202,
                                              (int64 *)buffer_4, *(float *)&wide_35);
            }
        }
        goto LABEL_275;
    }
    if ((uint8)value_199 == 6 && (uint8)value_198 >= 0x48u) {
        *(uint64 *)buffer_4[2].m256_f32 = *((uint64 *)text_5 + 8);
        wide_7 = *((uint128 *)text_5 + 1);
        wide_6 = *(uint128 *)text_5;
        wide_8 = *((uint128 *)text_5 + 3);
        *(uint128 *)buffer_4[1].m256_f32 = *((uint128 *)text_5 + 2);
        *(uint128 *)&buffer_4[1].m256_f32[4] = wide_8;
        *(uint128 *)buffer_4[0].m256_f32 = wide_6;
        *(uint128 *)&buffer_4[0].m256_f32[4] = wide_7;
        value_58 = HIGH8(buffer_4[2].m256_f32[1]);
        if (HIGH8(buffer_4[2].m256_f32[1]) <= 3u && buffer_4[0].m256_f32[6] > 0.0 && buffer_4[0].m256_f32[7] >= 0.0 &&
            buffer_4[1].m256_f32[0] >= 0.0 && buffer_4[1].m256_f32[1] >= 0.0) {
            wide_35 = LOW32(buffer_4[1].m256_f32[2]);
            if (buffer_4[1].m256_f32[2] >= 0.0) {
                wide_33 = LOW32(buffer_4[1].m256_f32[3]);
                if (buffer_4[1].m256_f32[3] >= 0.0) {
                    *(float *)&wide_34 = buffer_4[0].m256_f32[6];
                    vector_24 = (Vec128)LOW32(buffer_4[0].m256_f32[7]);
                    vector_22 = (Vec128)LOW32(buffer_4[1].m256_f32[0]);
                    vehicle_2 = LOW32(buffer_4[1].m256_f32[1]);
                    wide_31 = LOW32(buffer_4[1].m256_f32[4]);
                    if ((uint32)((int64 (*)())is_finite_float_118b6f)()) {
                        amount_24 = buffer_4[1].m256_f32[5];
                        if ((uint32)((int64 (*)())is_finite_float_118b6f)()) {
                            vector_9 = (Vec128)0x40C00000u;
                            vector_9.m128_i32[0] = minf(6.0, *(float *)&wide_34);
                            vector_10 = v_blendvps(vector_9, (Vec128)0x3D4CCCCDu, v_cmpltss((Vec128)(uint32)wide_34, (Vec128)0x3D4CCCCDu));
                            vector_11.m128_i32[0] = vector_24.m128_i32[0];
                            vector_11.m128_i32[1] = vector_22.m128_i32[0];
                            vector_11.m128_i32[2] = vehicle_2;
                            vector_11.m128_i32[3] = wide_35;
                            LOW32(buffer_4[0].m256_f32[6]) = vector_10.m128_i32[0];
                            vector_12.m128_u64[0] = 0xC2C8000000000000LL;
                            vector_12.m128_u64[1] = 0xC2C8000000000000LL;
                            wide_34 = *(uint128 *)&PUT_DOWN(v_cmpnltps(vector_11, (Vec128)0)) &
                                      *(uint128 *)&PUT_DOWN(v_minps(v_blendps(vector_10, (Vec128)block_242010, 14), vector_11));
                            *(uint128 *)&buffer_4[0].m256_f32[7] = wide_34;
                            vector_13 = (Vec128)wide_33;
                            vector_13.m128_i32[1] = wide_31;
                            *(uint64 *)&buffer_4[1].m256_f32[3] =
                                v_blendvps(v_minps(v_blendps(vector_10, (Vec128)(*(int128 *)0x241C40LL), 14), vector_13), vector_12,
                                           v_cmpltps(vector_13, vector_12))
                                    .m128_u64[0];
                            vector_14 = (Vec128)0x42C80000u;
                            vector_14.m128_i32[0] = minf(100.0, amount_24);
                            LOW32(buffer_4[1].m256_f32[5]) =
                                v_andnps(v_cmpltss((Vec128)LOW32(amount_24), (Vec128)0), vector_14).m128_u32[0];
                            LOW32(wide_35) = AT(uint32, value_200, 8);
                            if (value_58 <= 1u) {
                                value_172 = -1;
                                amount_19 = buffer_4[0].m256_f32[4];
                                value_173 = 0;
                                value_174 = 0;
                                value_175 = 0;
                                while (value_173 != 48) {
                                    value_176 = *(uint8 *)(current_remote_model_table + value_174 + 8909);
                                    if (value_176 && *(uint8 *)(current_remote_model_table + value_174 + 8908) == vector_23.m128_i8[0]) {
                                        if (*(uint32 *)(current_remote_model_table + value_174 + 8916) == LOW32(buffer_4[0].m256_f32[4])) {
                                            value_183 = *(uint32 *)(current_remote_model_table + value_174 + 8912);
                                            if (value_58 == 1) {
                                                release_model_request(value_183);
                                                *(uint8 *)(remote_model_table + value_174 + 8909) = 0;
                                            } else {
                                                apply_spawned_projectile_data(value_183, buffer_4, 0);
                                                *(uint32 *)(remote_model_table + value_174 + 8920) = wide_35;
                                            }
                                            goto LABEL_274;
                                        }
                                        ++value_175;
                                    } else {
                                        value_177 = value_173;
                                        if (value_172 >= 0)
                                            value_177 = value_172;
                                        if (!value_176)
                                            value_172 = value_177;
                                    }
                                    ++value_173;
                                    value_174 += 28;
                                }
                                if (value_58 == 0 && value_172 >= 0 && value_175 < 24) {
                                    if ((uint32)can_players_interact(AT(uint8, value_200, 53), value_202)) {
                                        *(uint64 *)buffer_2[0].m256_f32 = *(uint64 *)buffer_4[0].m256_f32;
                                        *(uint128 *)&buffer_2[0].m256_f32[2] = LOW32(buffer_4[0].m256_f32[2]);
                                        buffer_2[0].m256_f32[6] = NAN;
                                        *(uint64 *)&buffer_2[0].m256_f32[7] = 0x3F80000000000000LL;
                                        *(uint64 *)&buffer_2[1].m256_f32[1] = DWORD2(wide_34);
                                        *(uint128 *)&buffer_2[1].m256_f32[3] = 0xBF800000;
                                        buffer_2[1].m256_f32[7] = 0.0;
                                        game_401050(GAME_EAB6F10);
                                        value_179 = game_859D4F0(buffer_2);
                                        game_401000(GAME_EAB6F10);
                                        if (value_179 != -1) {
                                            current_remote_model_table_3 = remote_model_table;
                                            value_180 = wide_35;
                                            value_181 = 28LL * (uint32)value_172;
                                            *(uint8 *)(remote_model_table + value_181 + 8908) = vector_23.m128_i8[0];
                                            *(uint8 *)(current_remote_model_table_3 + value_181 + 8909) = 1;
                                            *(uint32 *)(current_remote_model_table_3 + value_181 + 8912) = value_179;
                                            *(float *)(current_remote_model_table_3 + value_181 + 8916) = amount_19;
                                            *(uint32 *)(current_remote_model_table_3 + value_181 + 8920) = value_180;
                                            *(uint64 *)(current_remote_model_table_3 + value_181 + 8896) = *(uint64 *)buffer_4[0].m256_f32;
                                            *(float *)(current_remote_model_table_3 + value_181 + 8904) = buffer_4[0].m256_f32[2];
                                            apply_spawned_projectile_data(value_179, buffer_4, 1);
                                        }
                                    }
                                }
                            } else {
                                value_59 = -1;
                                for (nn = 0; nn != 32; ++nn) {
                                    value_60 = *(uint8 *)(current_remote_model_table + 8 * nn + 10304);
                                    value_61 = value_59;
                                    if (!value_60)
                                        value_61 = nn;
                                    if (value_59 >= 0)
                                        value_61 = value_59;
                                    if (value_60 == vector_23.m128_i8[0])
                                        value_61 = nn;
                                    value_59 = value_61;
                                }
                                if (value_59 >= 0) {
                                    value_178 = wide_35;
                                    *(uint8 *)(current_remote_model_table + 8LL * (uint32)value_59 + 10304) = vector_23.m128_i8[0];
                                    *(uint8 *)(current_remote_model_table + 8LL * (uint32)value_59 + 10305) = value_58 == 2;
                                    *(uint32 *)(current_remote_model_table + 8LL * (uint32)value_59 + 10308) = value_178;
                                }
                            }
                            goto LABEL_274;
                        }
                    }
                }
            }
        }
    LABEL_273:
        ++AT(uint32, current_remote_model_table, 13492);
    LABEL_274:
        value_9 = value_201;
        goto LABEL_275;
    }
    if ((uint8)value_199 != 7 || (uint8)value_198 < 0x14u) {
        if ((uint8)value_198 >= 0x14u && (uint8)value_199 == 8) {
            LOW8(value_3) = text_5[16];
            if ((uint8)value_3 == AT(uint8, value_200, 53)) {
                LOW8(value_3) = value_200;
                if (AT(uint8, value_200, 50)) {
                    LOW8(value_3) = value_200;
                    if (!AT(uint8, value_200, 49)) {
                        if (remote_player_record) {
                            LOW8(value_3) = value_200;
                            if (!AT(uint8, value_200, 59)) {
                                LOW32(value_3) = is_remote_body_valid(remote_player_record, AT(uint64, value_200, 24));
                                if ((uint32)value_3) {
                                    LOW32(value_3) = can_players_interact(AT(uint8, value_200, 53), value_202);
                                    if ((uint32)value_3) {
                                        LOW32(value_3) =
                                            is_within_time_window(AT(uint32, value_200, 8), AT(uint32, remote_model_table, 13476), 1500);
                                        if (!(uint32)value_3) {
                                            LOW8(value_3) =
                                                call_native_int(NATIVE_IS_PED_BEING_STUNNED, (int128 *)(value_200 + 32), 2, 0, 0, 0);
                                            if ((value_3 & 1) == 0) {
                                                value_66 = value_200;
                                                value_67 = AT(uint32, value_200, 8);
                                                AT(uint32, remote_model_table, 13476) = value_67 | 1;
                                                *(uint64 *)buffer_4[0].m256_f32 = v_cvtpd2ps(AT(Vec128, value_66, 72)).m128_u64[0];
                                                amount_8 = AT(double, value_66, 88);
                                                buffer_4[0].m256_f32[2] = amount_8 + 0.2;
                                                *(float *)&wide_35 = amount_8 + 0.2;
                                                get_entity_coords_3d(remote_player_record[2], buffer_2);
                                                compute_bullet_end_point(buffer_4, buffer_2, &wide_24, 0.80000001);
                                                current_online_local_packet = online_local_packet;
                                                value_68 = value_202;
                                                DWORD2(wide_24) = wide_35;
                                                AT(uint32, online_local_packet, 6952) = value_202;
                                                AT(uint32, current_online_local_packet, 6956) = (value_67 == 0) + value_67;
                                                AT(uint8, current_online_local_packet, 6938) = 1;
                                                shoot_bullet_between_points((int128 *)remote_player_record, (int64 *)&wide_24,
                                                                            (int64 *)buffer_4, 0xF591E1D5, 1u);
                                                LOW8(value_3) = write_log_line("boom: #%d's stun gun has struck us", value_68);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            return value_3;
        }
    } else {
        value_62 = 80;
        if ((uint8)value_198 < 0x50u)
            value_62 = value_195;
        value_63 = value_62;
        value_64 = 80LL - value_62;
        value_65 = 0;
        if ((uint8)value_198 < 0x50u)
            value_65 = value_64;
        memset((Vec256 *)((char *)buffer_4 + value_63), 0, value_65);
        memcpy(buffer_4, text_5, value_63);
        if (BYTE1(buffer_4[0].m256_f32[4]) <= 0xAu && value_50 >= (uint8)(6 * BYTE1(buffer_4[0].m256_f32[4]) + 20)) {
            if (AT(uint8, value_200, 55) && BYTE2(buffer_4[0].m256_f32[4]) == AT(uint8, value_200, 53)) {
                value_69 = current_remote_model_table + 5056;
                LOW8(wide_33) = BYTE1(buffer_4[0].m256_f32[4]);
                vector_22.m128_u64[0] = AT(uint32, value_200, 8);
                *(float *)&wide_31 = buffer_4[0].m256_f32[1];
                *(float *)&vehicle_2 = buffer_4[0].m256_f32[0];
                value_70 = 16;
                value_71 = LOW8(buffer_4[0].m256_f32[4]);
                *(uint64 *)&wide_35 = 0;
                while (1) {
                    value_72 = value_70-- == 0;
                    if (value_72)
                        break;
                    wide_9 = AT(uint32, value_69, 20);
                    value_73 = AT(uint32, value_69, 12);
                    LOW32(wide_34) = AT(uint32, value_69, 16);
                    vector_24.m128_i32[0] = wide_9;
                    if ((uint32)is_within_time_window(vector_22.m128_i32[0], value_73, 3000) &&
                        AT(uint8, value_69, 36) == vector_23.m128_i8[0] && AT(uint8, value_69, 37) == value_71 &&
                        (float)((float)((float)(*(float *)&wide_34 - *(float *)&vehicle_2) *
                                        (float)(*(float *)&wide_34 - *(float *)&vehicle_2)) +
                                (float)((float)(vector_24.m128_f32[0] - *(float *)&wide_31) *
                                        (float)(vector_24.m128_f32[0] - *(float *)&wide_31))) < 1.0 &&
                        (!(uint64)wide_35 || value_73 - AT(uint32, wide_35, 12) > 0)) {
                        *(uint64 *)&wide_35 = value_69;
                    }
                    value_69 += 136;
                }
                text = current_remote_model_table + 8896;
                LOW32(value_194) = 0;
                value_78 = 48;
                remote_player_record_3 = remote_player_record_8;
                value_9 = value_201;
                while (1) {
                    value_72 = value_78-- == 0;
                    if (value_72)
                        break;
                    if (AT(uint8, text, 13) && AT(uint8, text, 12) == vector_23.m128_i8[0]) {
                        capsule_distance = get_capsule_distance(buffer_4, text);
                        LOW32(value_194) = (capsule_distance < 4.0) | (uint32)value_194;
                    }
                    text += 28;
                }
                if (remote_player_record_3) {
                    is_remote_body_valid_2 = is_remote_body_valid(remote_player_record_3, AT(uint64, value_200, 24));
                    remote_player_record_4 = 0;
                    if (is_remote_body_valid_2)
                        remote_player_record_4 = (int64)remote_player_record_3;
                    remote_player_record_7 = remote_player_record_4;
                } else {
                    remote_player_record_7 = 0;
                }
                value_118 = wide_35;
                value_119 = wide_33;
                value_120 = 0;
                value_193 = wide_35 + 16;
                while (value_120 < value_119) {
                    value_121 = *((uint8 *)&buffer_4[0].m256_f32[6] + 6 * value_120 + 1);
                    value_122 = *((uint8 *)&buffer_4[0].m256_f32[6] + 6 * value_120);
                    vector_24.m128_f32[0] = (float)*((uint16 *)&buffer_4[0].m256_f32[5] + 3 * value_120 + 1) * 0.125;
                    amount_9 = (float)value_122 / 200.0;
                    if (value_118 || (value_121 & 2) != 0 && (uint32)value_194) {
                        value_123 = *((uint16 *)&buffer_4[0].m256_f32[5] + 3 * value_120);
                        LOW32(vehicle_2) = value_121;
                        value_124 = value_121 & 1;
                        value_125 = 600;
                        *(uint64 *)&wide_34 = value_120;
                        LOW8(wide_33) = value_119;
                        if (value_124) {
                            *(float *)&wide_31 = (float)value_122 / 200.0;
                            vehicle_pool_size = get_vehicle_pool_size();
                            amount_9 = *(float *)&wide_31;
                            value_125 = vehicle_pool_size;
                        }
                        vehicle_seat_occupant = 0;
                        LOW32(wide_31) = value_123;
                        amount_24 = minf(1.0, amount_9);
                        while (1) {
                            if (value_125 == vehicle_seat_occupant)
                                goto LABEL_410;
                            value_126 =
                                value_124 ? get_vehicle_by_pool_index(vehicle_seat_occupant) : get_ped_by_pool_index(vehicle_seat_occupant);
                            value = value_126;
                            if (value_126 && value_123 == AT(uint16, value_126, 156) &&
                                (value_124 || AT(uint8, value_126, 48) == 3 && (uint32)is_ped_safe_to_use(value_126)) &&
                                !(uint32)is_entity_taken_already(value)) {
                                break;
                            }
                            ++vehicle_seat_occupant;
                        }
                        get_entity_script_handle(value, &wide_24);
                        get_entity_coords_3d(value, &wide_32);
                        capsule_distance_2 = get_capsule_distance(&wide_32, buffer_4);
                        amount_10 = 0.0;
                        if (value_124)
                            amount_10 = 6.0;
                        amount_11 = 8.0;
                        value_118 = wide_35;
                        value_119 = wide_33;
                        if ((uint64)wide_35)
                            amount_11 = AT(float, wide_35, 28) + 4.0;
                        amount_12 = capsule_distance_2 - amount_10;
                        if (amount_12 > amount_11)
                            goto LABEL_406;
                        if ((vehicle_2 & 3) == 2 && (AT(uint8, value, 177) & 4) == 0) {
                            *(float *)&vehicle_2 = amount_12;
                            call_native_int(NATIVE_START_ENTITY_FIRE, &wide_24, 5, 1065353216, 0, 0);
                            amount_12 = *(float *)&vehicle_2;
                        }
                        if (!value_118)
                            goto LABEL_406;
                        value_127 = value_118;
                        value_128 = 0;
                        value_129 = 0;
                        value_130 = wide_31 + (value_124 << 16);
                        value_131 = AT(uint8, value_127, 39);
                        while (value_131 != value_129) {
                            value_132 = *(uint32 *)(wide_35 + 4 * value_129++ + 40) == value_130;
                            value_128 |= value_132;
                        }
                        if (value_128 || (uint8)value_131 > 0x17u || (*(float *)&vehicle_2 = amount_12, vector_24.m128_f32[0] < 0.5) ||
                            !(uint32)read_weapon_stats(AT(uint8, wide_35, 37), buffer_2)) {
                            value_9 = value_201;
                        } else {
                            value_133 = wide_35;
                            amount_13 = vector_24.m128_f32[0];
                            value_134 = AT(uint8, wide_35, 39);
                            AT(uint8, wide_35, 39) = value_134 + 1;
                            *(uint32 *)(value_133 + 4 * value_134 + 40) = value_130;
                            value_118 = value_133;
                            vector_24.m128_i32[0] = minf(amount_13, buffer_2[0].m256_f32[6]);
                            if (value_124) {
                                queue_remote_impact(value, value_193, AT(uint8, value_133, 37), LOW32(buffer_4[0].m256_f32[3]),
                                                    remote_player_record_7, vector_22.m128_i32[0], vector_24.m128_f32[0],
                                                    AT(float, value_133, 28));
                                value_119 = BYTE1(buffer_4[0].m256_f32[4]);
                            LABEL_406:
                                value_9 = value_201;
                                goto LABEL_412;
                            }
                            if (*(float *)&vehicle_2 >= AT(float, value_133, 28))
                                replay_remote_shot(value, (int64)&wide_24, value_193, 0, AT(uint8, wide_35, 37),
                                                   LOW_INT32(buffer_4[0].m256_f32[3]), vector_24.m128_f32[0],
                                                   (float)((float)(1.0 - amount_24) * AT(float, wide_35, 32)) * 1.6);
                            if (*(uint32 *)((char *)0x436CCLL + world_copy_table) <= 0x1Fu && ensure_ped_task_tree(value)) {
                                *(uint16 *)(world_copy_table + 16LL * *(uint32 *)((char *)0x436CCLL + world_copy_table) + 275660) =
                                    value_123;
                                clear_ped_tasks_2 = clear_ped_tasks(&wide_24);
                                current_world_copy_table = world_copy_table;
                                wide_18 = vector_24.m128_u32[0];
                                value_135 = *(uint32 *)((char *)0x436CCLL + world_copy_table);
                                value_136 = value_135 + 1;
                                value_135 *= 16;
                                *(float *)(world_copy_table + value_135 + 275664) = (float)clear_ped_tasks_2;
                                *(uint32 *)(current_world_copy_table + value_135 + 275668) = wide_18;
                                value_137 = AT(uint32, current_world_copy_table, 376748);
                                *(uint32 *)((char *)0x436CCLL + current_world_copy_table) = value_136;
                                *(uint32 *)(current_world_copy_table + value_135 + 275672) = value_137;
                            }
                        LABEL_410:
                            value_9 = value_201;
                            value_119 = wide_33;
                        }
                        value_118 = wide_35;
                    LABEL_412:
                        value_120 = wide_34;
                    }
                    ++value_120;
                }
            }
        } else {
            ++AT(uint32, current_remote_model_table, 13492);
        }
    }
LABEL_275:
    text_3 = text_5;
    LOW8(value_3) = value_199 & 0xE;
    if ((value_199 & 0xE) != 0xA)
        return value_3;
    online_current_step_name = "play: car hit";
    current_online_hit_table = (uint32 *)online_hit_table;
    LOW8(value_3) = online_hit_table == 0;
    if (online_hit_table == 0 || value_9 >= 0x3E9)
        return value_3;
    LOW32(value_3) = is_online_feature_enabled(3);
    if (!(uint32)value_3)
        return value_3;
    LOW8(value_3) = (uint8)value_199 != 10;
    if ((uint8)value_199 == 10 && (uint8)(value_198 - 30) < 0x5Bu) {
        text_4 = text_3;
        value_80 = value_195;
        wide_25 = 0u;
        memset(buffer_3, 0, 40);
        memset(buffer_2, 0, sizeof(buffer_2));
        memcpy(buffer_2, text_4, value_195);
        value_81 = HIGH8(buffer_2[0].m256_f32[4]);
        value_82 = 6 * HIGH8(buffer_2[0].m256_f32[4]) + 24 == value_80;
        value_83 = BYTE2(buffer_2[0].m256_f32[4]);
        LOW8(value_3) = value_82;
        if (value_82 && BYTE2(buffer_2[0].m256_f32[4]) < 2u) {
            value_84 = LOW16(buffer_2[0].m256_f32[4]);
            value_85 = LOW16(buffer_2[0].m256_f32[4]);
            if ((uint32)is_network_id_current(LOW16(buffer_2[0].m256_f32[4])) &&
                (usable_network_entity = get_usable_network_entity(value_85)) != 0) {
                usable_network_entity_2 = usable_network_entity;
                if (value_84 < 0xF000u || (uint32)can_players_interact(AT(uint8, value_200, 53), value_202)) {
                    value_86 = 8696;
                    if (read_entity_bounds(usable_network_entity_2, &wide_24)) {
                        value_87 = value_202;
                        if (is_point_near_body_record(value_200, value_202, buffer_1, 600.0)) {
                            value_199 = usable_network_entity_2;
                            *(float *)&wide_35 = buffer_2[0].m256_f32[3];
                            value_89 =
                                LOW32(buffer_2[0].m256_f32[3]) ? game_1ED7BE0(LOW32(buffer_2[0].m256_f32[3]), value_87, value_88) : 0LL;
                            is_valid = (uint32)is_valid_pointer(value_89) ? AT(uint64, value_89, 40) : 0LL;
                            if ((uint32)is_valid_pointer(is_valid)) {
                                if (AT(uint16, is_valid, 272)) {
                                    *(uint64 *)&wide_33 = AT(uint64, is_valid, 264);
                                    if ((uint32)is_valid_pointer(wide_33)) {
                                        *(uint64 *)&wide_34 = *(uint64 *)wide_33;
                                        if ((uint32)is_valid_pointer(wide_34)) {
                                            *(uint64 *)&wide_33 = AT(uint64, wide_34, 16);
                                            if ((uint32)is_valid_pointer(wide_33)) {
                                                vector_18 = (Vec128)AT(uint32, wide_33, 24);
                                                LOW32(wide_33) = AT(uint32, wide_33, 28);
                                                DWORD2(wide_32) = wide_33;
                                                vector_23 = vector_18;
                                                *(uint64 *)&wide_32 = v_blendps(vector_18, (Vec128)block_242250, 14).m128_u64[0];
                                                value_197 = 0;
                                                value_198 = AT(uint64, wide_34, 56);
                                                if ((uint32)is_valid_pointer(value_198) ||
                                                    (value_198 = AT(uint64, is_valid, 136), (uint32)is_valid_pointer(value_198)))
                                                    value_94 = AT(uint64, value_198, 16);
                                                else
                                                    value_94 = 0;
                                                if ((uint32)is_valid_pointer(value_94)) {
                                                    LOW32(value_198) = AT(uint32, value_94, 40);
                                                    DWORD1(wide_32) = value_198;
                                                } else {
                                                    LOW32(value_198) = 1065353216;
                                                }
                                                value_162 = AT(uint64, wide_34, 48);
                                                if ((uint32)is_valid_pointer(value_162))
                                                    value_163 = AT(uint64, value_162, 16);
                                                else
                                                    value_163 = 0;
                                                if ((uint32)is_valid_pointer(value_163) && (uint32)(AT(uint32, value_163, 76) - 2) <= 0xE)
                                                    value_197 = value_163 + 76;
                                                if (vector_23.m128_f32[0] >= 0.0 && vector_23.m128_f32[0] < 10000.0 &&
                                                    *(float *)&value_198 >= 0.0 && *(float *)&value_198 < 1000.0 &&
                                                    (uint32)unpack_vector_int8((int64)&buffer_2[0].m256_f32[5], &wide_30) &&
                                                    (uint32)spend_player_event_budget(value_202, value_81)) {
                                                    transform_by_matrix(&wide_24, (float *)&wide_30, &value_196);
                                                    value_164 = 6 * value_81;
                                                    value_165 = 0;
                                                    value_166 = 0;
                                                    *(uint64 *)&wide_34 = value_164;
                                                    while (1) {
                                                        value_167 = value_165;
                                                        if ((uint64)wide_34 == value_166)
                                                            break;
                                                        vector_20.m128_i32[0] = 1148846080;
                                                        vector_20.m128_i32[1] = 1148846080;
                                                        vector_20.m128_i32[2] = 1148846080;
                                                        vector_20.m128_i32[3] = 1148846080;
                                                        value_168 = *(int16 *)((char *)&buffer_2[0].m256_f32[7] + value_166);
                                                        value_192 = v_divps(v_cvtdq2ps((Vec128)v_pmovsxwd(
                                                                                (Vec128) *
                                                                                (uint32 *)((char *)&buffer_2[0].m256_f32[6] + value_166))),
                                                                            vector_20)
                                                                        .m128_u64[0];
                                                        amount_22 = (float)value_168 / 1000.0;
                                                        if ((uint32)is_point_inside_bounds(&wide_24, &value_192, 0.5)) {
                                                            ++value_165;
                                                            add_bounds_centre_offset(&wide_24, &value_192,
                                                                                     (int64)buffer_4 + 12 * value_167);
                                                        }
                                                        value_166 += 6;
                                                    }
                                                    AT(uint32, online_hit_table, 8684) += value_165;
                                                    if (value_165 && value_199 == AT(uint64, value_200, 112)) {
                                                        current_online_local_packet_2 = online_local_packet;
                                                        AT(uint32, online_local_packet, 6952) = value_202;
                                                        AT(uint32, current_online_local_packet_2, 6956) = AT(uint32, value_200, 8) | 1;
                                                        AT(uint8, current_online_local_packet_2, 6938) = 1;
                                                    }
                                                    if (value_83) {
                                                        value_182 = 0;
                                                    } else {
                                                        if (value_84 < 0xF000u)
                                                            find_other_vehicle_occupant(value_199);
                                                        add_blood_decals_2 = add_blood_decals(remote_player_record_8, wide_35, &wide_32,
                                                                                              buffer_4, value_165, &value_196);
                                                        value_182 = add_blood_decals_2;
                                                        AT(uint32, online_hit_table, 8688) += add_blood_decals_2;
                                                    }
                                                    value_187 = ((uint32)wide_33 == 3) | 2;
                                                    *(float *)&value_200 = *(float *)&value_198 * vector_23.m128_f32[0];
                                                    LOW8(value_3) = 70;
                                                    value_188 = 50;
                                                    if ((uint32)wide_35 == -311533560)
                                                        value_188 = 70;
                                                    *(float *)&wide_34 = (float)value_188;
                                                    while (value_182 < value_165) {
                                                        amount_21 = *(float *)&value_200;
                                                        value_189 = (uint32)wide_33;
                                                        if (value_83 == 1) {
                                                            value_190 = 0;
                                                            while (value_190 != 44) {
                                                                value_82 = *(uint32 *)((char *)&online_combat_data_273050 + value_190) ==
                                                                           (uint32)wide_35;
                                                                value_190 += 4;
                                                                if (value_82) {
                                                                    amount_21 = 100.0;
                                                                    goto LABEL_565;
                                                                }
                                                            }
                                                            amount_21 = *(float *)&wide_34;
                                                        LABEL_565:
                                                            value_189 = value_187;
                                                        }
                                                        LOW8(value_3) = replay_remote_blow(remote_player_record_8, value_199, amount_21,
                                                                                           (uint32)wide_35, value_189,
                                                                                           (int64)buffer_4 + 12 * value_182++, &value_196);
                                                    }
                                                    return value_3;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                } else {
                    value_86 = 8696;
                }
            } else {
                value_86 = 8704;
            }
            LOW8(value_3) = online_hit_table;
            ++AT(uint32, online_hit_table, value_86);
            return value_3;
        }
    LABEL_299:
        ++current_online_hit_table[2175];
        return value_3;
    }
    if ((uint8)value_199 ^ 0xB | (uint8)value_198 ^ 0x30)
        goto LABEL_299;
    *(uint128 *)buffer_2[0].m256_f32 = *(uint128 *)text_3;
    entity_network_id_2 = *((uint16 *)text_3 + 8);
    value_90 = *((uint16 *)text_3 + 9);
    *(uint128 *)&buffer_4[0].m256_f32[3] = *((uint128 *)text_3 + 2);
    *(uint128 *)buffer_4[0].m256_f32 = AT(uint128, text_3, 20);
    value_91 = AT(uint32, value_200, 8);
    LOW32(value_3) = is_network_id_current(entity_network_id_2);
    if ((uint32)value_3 && (!(uint16)value_90 || (LOW8(value_3) = (uint16)value_90 >= 0xF000u,
                                                  vector_23.m128_i8[0] == (uint8)(value_90 >> 2) && (uint16)value_90 >= 0xF000u))) {
        if ((entity_network_id_2 < 0xF000u ||
             (LOW32(value_3) = can_players_interact(AT(uint8, value_200, 53), value_202), (uint32)value_3)) &&
            (LOW32(value_3) = spend_player_event_budget(value_202, 4), (uint32)value_3)) {
            for (i1 = 0;; i1 += 14) {
                value_3 = i1 * 4 + 56;
                if (i1 == 56)
                    break;
                value_82 = LOW8(current_online_hit_table[i1 + 2052]) == 0;
                if (value_82) {
                    *((uint8 *)current_online_hit_table + value_3 + 8152) = vector_23.m128_i8[0];
                    *(uint128 *)((char *)current_online_hit_table + value_3 + 8104) = *(uint128 *)buffer_2[0].m256_f32;
                    *(uint16 *)((char *)current_online_hit_table + value_3 + 8120) = entity_network_id_2;
                    *(uint16 *)((char *)current_online_hit_table + value_3 + 8122) = value_90;
                    *(uint128 *)((char *)current_online_hit_table + value_3 + 8124) = *(uint128 *)buffer_4[0].m256_f32;
                    *(uint128 *)((char *)current_online_hit_table + value_3 + 8136) = *(uint128 *)&buffer_4[0].m256_f32[3];
                    *(uint32 *)((char *)current_online_hit_table + value_3 + 8156) = value_91;
                    return value_3;
                }
            }
        } else {
            ++current_online_hit_table[2174];
        }
    } else {
        ++current_online_hit_table[2176];
    }
    return value_3;
}

// Probably: moves a matching game effect and its child points to received data.
int64 update_remote_fire_points(int64 arg_1, int64 text) {
    uint32 value_1;
    int64 value_2, value_4, value_7, i;
    uint64 value_3, value_5, value_6;
    float amount_1, amount_2;
    uint16 value_8;

    value_1 = 0;
    if ((uint32)((*(uint64 *)GAME_DB406E0) - 1) > 0x63)
        value_2 = 0;
    else
        value_2 = *(uint64 *)(8LL * (*(uint64 *)GAME_DB406E0) + GAME_DB403B8);
    if ((uint32)is_valid_pointer(value_2) && AT(uint64, value_2, 72) == arg_1 && AT(uint32, value_2, 272) == (*(uint64 *)GAME_EB99614)) {
        value_3 = 0;
        AT(uint32, value_2, 8) = AT(uint32, text, 8);
        *(uint64 *)value_2 = *(uint64 *)text;
        value_1 = 1;
        while (value_3 < AT(uint32, value_2, 496) && value_3 <= 0xF) {
            value_4 = *(uint64 *)(value_2 + 8 * value_3 + 368);
            if ((uint32)is_valid_pointer(value_4)) {
                value_5 = AT(uint8, text, 16);
                value_6 = 0;
                if (value_3 < value_5)
                    value_6 = value_3;
                value_7 = text + 8 * value_6;
                amount_1 = sqrtf((float)(AT(float, value_4, 40) * AT(float, value_4, 40)) +
                                 (float)((float)(AT(float, value_4, 32) * AT(float, value_4, 32)) +
                                         (float)(AT(float, value_4, 36) * AT(float, value_4, 36))));
                for (i = 8; i != 11; ++i)
                    *(float *)(value_4 + 4 * i) = amount_1 * (float)((float)*(int16 *)(value_7 + 2 * i + 14) / 32767.0);
                amount_2 = 0.00000011920929;
                if (value_3 < value_5) {
                    amount_2 = 0.00000011920929;
                    value_8 = *(uint16 *)(text + 8 * value_3 + 36);
                    if (value_8)
                        amount_2 = (float)value_8 / 20000.0;
                }
                AT(float, value_4, 168) = amount_2;
                *(uint64 *)value_4 = *(uint64 *)text;
                AT(uint32, value_4, 8) = AT(uint32, text, 8);
                AT(uint64, value_4, 16) = *(uint64 *)text;
                AT(uint32, value_4, 24) = AT(uint32, text, 8);
            }
            ++value_3;
        }
    }
    return value_1;
}

// ============================================================================
//  Weapons And Aiming
// ============================================================================

// Probably: reads one bit of a ped's component of type 1.
int64 is_ped_aiming_or_armed(int64 entity) {
    int64 entity_extension;

    entity_extension = get_entity_extension(entity, 1u);
    if (entity_extension)
        return AT(uint8, entity_extension, 534) & 1;
    else
        return 0;
}

// Probably: returns a value of an entity's weapon-like component.
int64 get_current_weapon_hash(int64 arg_1) {
    int64 entity_fragment_data;

    entity_fragment_data = get_entity_fragment_data(arg_1);
    if (entity_fragment_data)
        return AT(uint32, entity_fragment_data, 740);
    else
        return 0;
}

// Derives two aim angles from direction vectors.
void compute_aim_pitch_and_yaw(int64 arg_1, float *pointer_1, int64 arg_2, float *pointer_2, float *pointer_3) {
    *pointer_2 = AS(float, atan2_approx(AS(vec_f4, pointer_1[2]),
                                        AS(vec_f4, sqrtf((float)(*pointer_1 * *pointer_1) + (float)(pointer_1[1] * pointer_1[1])))));
    *pointer_3 = AS(float, atan2_approx(AS(vec_f4, AS_FLOAT(AT(uint32, arg_1, 8) ^ 0x80000000)), AS(vec_f4, AT(float, arg_2, 8))));
}

// Encodes two angles into the low bits of two floats.
void pack_aim_angles(int64 arg_1, float amount_1, float amount_2) {
    AT(float, arg_1, 8) = embed_bits_in_float((int64)(float)((float)((float)((float)(amount_1 / 3.1415927) + 0.5) * 4095.0) + 0.5),
                                              AS(vec_f4, AS_DOUBLE((uint64)AT(uint32, arg_1, 8))));
    AT(float, arg_1, 12) = embed_bits_in_float((int64)(float)((float)((float)(amount_2 / 6.2831855) * 4096.0) + 4096.5),
                                               AS(vec_f4, AS_DOUBLE((uint64)AT(uint32, arg_1, 12))));
}

// Tells whether a hash is in the weapon table.
int64 is_known_weapon_hash(int vehicle_ped_is) {
    int64 result, i;

    result = 0;
    if (vehicle_ped_is) {
        for (i = 0; i != 3108; i += 28) {
            if (*(uint32 *)((char *)&data_26f930 + i) == vehicle_ped_is)
                return 1;
        }
    }
    return result;
}

// Calls a script function to make a body hold a weapon.
int64 equip_body_weapon_object(int128 *remote_player_record, uint32 vehicle_ped_is) {
    int64 entity, result, vehicle_ped_is_2, value_1;
    int128 wide_1, wide_2, wide_3;

    entity = get_entity_from_handle(remote_player_record);
    result = has_task_component(entity);
    if ((uint32)result) {
        wide_1 = *remote_player_record;
        vehicle_ped_is_2 = vehicle_ped_is;
        wide_2 = 1u;
        wide_3 = 0u;
        value_1 = 0;
        return call_native_no_result_buffer(NATIVE_SET_CURRENT_PED_WEAPON, &wide_1, 8);
    }
    return result;
}

// Probably: tests a weapon hash on a ped.
int64 has_ped_weapon(int128 *remote_player_record, uint32 vehicle_ped_is) {
    int128 wide_1, wide_2;
    int64 vehicle_ped_is_2;

    wide_1 = *remote_player_record;
    vehicle_ped_is_2 = vehicle_ped_is;
    wide_2 = 0u;
    return call_native_no_result_buffer(NATIVE_HAS_PED_GOT_WEAPON, &wide_1, 5) & 1;
}

// Returns a state bit of a ped's weapon manager, or -1.
int64 get_weapon_ready_state(int64 arg_1) {
    int64 value_1;

    if ((uint32)is_online_feature_enabled(2))
        value_1 = game_798130(AT(uint32, arg_1, 156));
    else
        value_1 = 0;
    if ((uint32)is_valid_pointer(value_1))
        return (AT(uint8, value_1, 5204) >> 5) & 1;
    else
        return -1;
}

// Looks up a weapon hash in a ped's inventory.
int64 find_ped_weapon_slot(int64 remote_player_record, uint32 vehicle_ped_is) {
    int64 ped_weapon_inventory;

    ped_weapon_inventory = get_ped_weapon_inventory(remote_player_record);
    return remove_or_query_inventory_item(ped_weapon_inventory, vehicle_ped_is, 0, 0, 0x100000001LL);
}

// Returns a byte from the weapon table for a hash.
int64 get_weapon_table_group(int arg_1) {
    int64 result, i, value_1;

    result = -1;
    if (arg_1) {
        for (i = 0;; i += 28) {
            value_1 = i + 28;
            if (i == 3108)
                break;
            if (*(uint32 *)&data_26f930[i] == arg_1)
                return data_26f930[value_1 - 4];
        }
    }
    return result;
}

// ============================================================================
//  Vehicle Impacts
// ============================================================================

// Stores an impact on a player in an eight-slot queue.
int64 queue_remote_impact(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 remote_player_record, int arg_5, float amount_1,
                          float amount_2) {
    uint32 value_1, value_2;
    int64 result, i, value_3;
    float amount_3, amount_4, amount_5, amount_6;
    char value_4;
    int value_5, value_6, value_7;

    value_7 = arg_5;
    amount_5 = amount_2;
    amount_6 = amount_1;
    value_1 = arg_4;
    value_2 = arg_3;
    result = is_live_vehicle_pointer(arg_1, &value_6);
    if ((uint32)result) {
        amount_6 = amount_6 * 0.5;
        apply_hit_on_target(remote_player_record, arg_1, amount_6, amount_5, value_1, value_2, arg_2);
        result = remote_model_table + 4672;
        for (i = 0;; i += 48) {
            value_3 = i + 48;
            if (i == 384)
                break;
            if (AT(uint64, result, i) == 0) {
                amount_3 = amount_6;
                amount_4 = amount_5;
                *(uint64 *)(result + value_3 - 48) = arg_1;
                *(uint32 *)(result + value_3 - 40) = value_6;
                *(uint32 *)(result + value_3 - 36) = value_2;
                *(uint32 *)(result + value_3 - 32) = value_1;
                *(float *)(result + value_3 - 12) = amount_3;
                *(float *)(result + value_3 - 8) = amount_4;
                if (remote_player_record)
                    value_4 = AT(uint8, remote_player_record, 28);
                else
                    value_4 = 0;
                value_5 = value_7;
                *(uint8 *)(result + value_3 - 4) = value_4;
                *(uint32 *)(result + value_3 - 28) = value_5;
                *(uint64 *)(result + value_3 - 24) = *(uint64 *)arg_2;
                *(uint32 *)(result + value_3 - 16) = AT(uint32, arg_2, 8);
                return result;
            }
        }
    }
    return result;
}

// Builds centre, axes and half sizes of a box from min and max.
void build_oriented_box(Vec128 *job_entity, int64 text, int64 text_2, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int64 i;
    double amount_1, amount_2;
    int value_1;
    Vec128 vector_3, vector_4, vector_5, vector_6;

    for (i = 0; i != 3; ++i) {
        LOW32(amount_1) = 1065353216;
        if (i * 4)
            LOW32(amount_1) = 0;
        value_1 = 1065353216;
        if (i != 1)
            value_1 = 0;
        HIGH32(amount_1) = value_1;
        vector_3.m128_u64[1] = vector_2.m128_u64[1];
        *(double *)vector_3.m128_u64 =
            AS(double, rotate_vector_by_quaternion(AS(vec_f4, *(double *)vector_2.m128_u64), AS(vec_f4, amount_1)));
        job_entity[i + 1] = vector_3;
        job_entity[4].m128_f32[i] = (float)(*(float *)(text_2 + i * 4) - *(float *)(text + i * 4)) * 0.5;
    }
    vector_4.m128_i32[0] = 1056964608;
    vector_4.m128_i32[1] = 1056964608;
    vector_4.m128_i32[2] = 1056964608;
    vector_4.m128_i32[3] = 1056964608;
    vector_5 = AS(Vec128, 0u);
    vector_5.m128_f32[0] = (float)(*(float *)text + *(float *)text_2) * 0.5;
    vector_6 = v_shufps(vector_5, v_mulps(v_addps((Vec128)AT(uint64, text, 4), (Vec128)AT(uint64, text_2, 4)), vector_4), 76);
    *(uint64 *)&amount_2 = v_shufps(vector_6, vector_6, 120).m128_u64[0];
    vector_6.m128_u64[1] = vector_2.m128_u64[1];
    *(double *)vector_6.m128_u64 = AS(double, rotate_vector_by_quaternion(AS(vec_f4, *(double *)vector_2.m128_u64), AS(vec_f4, amount_2)));
    *job_entity = v_addps(vector_6, vector_1);
}

// Tests two oriented boxes on 15 axes and returns the fraction of movement.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/menu/online_combat.s.
float sweep_box_against_box(Vec128 *pointer_1, Vec128 *job_entity) {
    uint64 value_1, value_2;
    Vec128 vector_1;
    double dot_product_4d_2, dot_product_4d_3, dot_product_4d_4, normalize_vector4_2, normalize_vector4_3;
    float amount_1, result, amount_2, amount_3, amount_4, value_3;
    int64 i;
    Vec128 *pointer_2;

    pointer_2 = pointer_1 + 1;
    value_1 = 0;
    value_3 = 1000000000.0;
    *(uint64 *)&normalize_vector4_2 = v_subps(*job_entity, *pointer_1).m128_u64[0];
    while (value_1 != 15) {
        if (value_1 > 2) {
            if (value_1 > 5)
                *(double *)vector_1.m128_u64 = cross_product(*(double *)pointer_2[(uint8)(value_1 - 6) / 3u].m128_u64,
                                                             *(double *)job_entity[(uint8)(value_1 - 6) % 3u + 1].m128_u64);
            else
                vector_1 = job_entity[value_1 - 2];
        } else {
            vector_1 = pointer_2[value_1];
        }
        normalize_vector4_3 = *(double *)vector_1.m128_u64;
        dot_product_4d_2 = dot_product_4d(*(double *)vector_1.m128_u64, *(double *)vector_1.m128_u64);
        if (*(float *)&dot_product_4d_2 >= 0.0099999998) {
            amount_4 = *(float *)&dot_product_4d_2;
            dot_product_4d_3 = dot_product_4d(normalize_vector4_2, normalize_vector4_3);
            LOW32(amount_1) = LOW32(dot_product_4d_3) | 0x80000000;
            for (i = 0x3FFFFFFFFFFFFFFDLL; i * 4; ++i) {
                amount_2 = pointer_1[4].m128_f32[i + 3];
                value_2 = AS_UINT64(dot_product_4d(*(double *)pointer_1[i + 4].m128_u64, normalize_vector4_3)) & 0x7FFFFFFF7FFFFFFFLL;
                amount_3 = job_entity[4].m128_f32[i + 3];
                dot_product_4d_4 = dot_product_4d(*(double *)job_entity[i + 4].m128_u64, normalize_vector4_3);
                amount_1 = amount_1 + (float)((float)(*(float *)&value_2 * amount_2) +
                                              (float)(AS_FLOAT(LOW32(dot_product_4d_4) & 0x7FFFFFFF) * amount_3));
            }
            result = 0.0;
            if (amount_1 <= 0.0)
                return result;
            value_3 = minf(amount_1 / sqrtf(amount_4), value_3);
        }
        ++value_1;
    }
    return value_3;
}
#endif

// Corrects a contact point for the car's movement and checks it lies in bounds.
int64 compute_contact_local_point(int64 vehicle, int64 text, int64 arg_1, int arg_2, int64 text_2) {
    int value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    int64 value_2, i, value_3, value_4, text_3;
    double amount_1;
    Vec256 vector_1;
    float amount_2, amount_3;

    amount_2 = 0.0;
    text_3 = 0;
    wide_7 = 0u;
    value_1 = 0;
    amount_3 = 0.0;
    if (arg_2)
        value_1 = (*(uint64 *)GAME_EB9961C);
    LOW32(wide_6) = value_1;
    get_entity_script_handle(vehicle, &wide_3);
    if (arg_2 && *(float *)&wide_6 > 0.0 && *(float *)&wide_6 < 0.2) {
        memset(&vector_1, 0, sizeof(vector_1));
        wide_5 = wide_3;
        read_entity_velocity_if_physical(vehicle, &wide_3, &text_3);
        if ((float)((float)(amount_2 * amount_2) + (float)((float)(*(float *)&text_3 * *(float *)&text_3) +
                                                           (float)(*((float *)&text_3 + 1) * *((float *)&text_3 + 1)))) > 0.0099999998) {
            call_native_with_result(NATIVE_GET_ENTITY_ROTATION_VELOCITY, &wide_5, 2, (char *)&vector_1);
            *(uint64 *)&wide_7 = *(uint64 *)vector_1.m256_f32;
            DWORD2(wide_7) = LOW32(vector_1.m256_f32[2]);
        }
        amount_3 = *(float *)&wide_6;
    }
    LOW32(wide_1) = 0x7FFFFFFF;
    DWORD1(wide_1) = 0x7FFFFFFF;
    DWORD2(wide_1) = 0x7FFFFFFF;
    HIGH32(wide_1) = 0x7FFFFFFF;
    value_2 = 0;
    wide_4 = wide_1;
    while (value_2 != 3) {
        vector_1.m256_f32[value_2] = *(float *)(arg_1 + 4 * value_2) - *(float *)(text + 4 * value_2 + 36);
        *(uint64 *)&amount_1 = *((uint32 *)&wide_7 + value_2);
        wide_6 = *((uint32 *)&wide_7 + value_2);
        if ((uint32)((int64 (*)())is_finite_float_118b6f)(amount_1))
            wide_2 = *(uint128 *)&PUT_DOWN(v_cmpltss((Vec128)(wide_6 & wide_4), (Vec128)0x41A00000u)) & wide_6;
        else
            LOW32(wide_2) = 0;
        *((uint32 *)&wide_7 + value_2++) = wide_2;
    }
    for (i = 0; i != 3; ++i) {
        value_3 = 0;
        value_4 = (uint32)(i - 1);
        if (i != 2)
            value_3 = i + 1;
        if (!i)
            value_4 = 2;
        *((float *)&wide_5 + i) =
            (float)(amount_3 *
                    (float)((float)((float)(*((float *)&wide_7 + value_3) * vector_1.m256_f32[value_4]) + *((float *)&text_3 + i)) -
                            (float)(*((float *)&wide_7 + value_4) * vector_1.m256_f32[value_3]))) +
            *(float *)(arg_1 + 4 * i);
    }
    world_to_local_point(text, (float *)&wide_5, text_2);
    return is_point_inside_bounds(text, text_2, 1.0);
}

// Finds where our vehicle struck another player's and queues the dents.
void detect_vehicle_impacts(int64 arg_1, int64 vehicle, int arg_2) {
    uint32 value_1, entity_network_id_3, value_17, value_24, value_28, value_34, value_35, value_47, value_48, value_49, value_50;
    int64 value_2, value_3, value_4, value_5, vehicle_2, vehicle_3, value_9, i, value_11, value_13, j, vehicle_4, value_14,
        current_online_hit_table;
    int64 value_18, value_20, value_21, value_22, vehicle_5, value_23, value_25, value_26, value_27, current_online_hit_table_2, value_29,
        m, value_30, value_33;
    int64 text, text_2, value_36, value_37, value_38, value_39, text_3, value_45, vehicle_6;
    int entity_network_id, value_6, value_7, value_8, value_15, can_players_interact_2, value_32, value_40, value_41, value_43,
        refresh_player_position_table_2, entity_network_id_6, value_51;
    int value_52, value_53;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, length_via_dot, amount_10, amount_11,
        amount_12, amount_13;
    float amount_14, amount_15, amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, amount_24,
        amount_25, amount_26, amount_27;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9;
    int64 value_10, value_12;
    uint128 wide_1;
    bool value_16;
    uint16 entity_network_id_2, entity_network_id_5, entity_network_id_7;
    int16 value_19, entity_network_id_4, value_42, value_44;
    uint64 value_31, value_46;
    int128 wide_2, wide_3, wide_4;
    float *pointer_1;
    uint32 *pointer_2;
    uint32 *pointer_3;
    float *pointer_4;
    float *recent_entity_velocity;
    uint32 *k;
    uint32 *pointer_5;
    uint64 *pointer_6;
    float *pointer_7;
    uint64 buffer_1[25];
    uint8 buffer_2[36];
    float buffer_3[3];
    uint32 buffer_4[3];
    uint32 buffer_5[3];
    float buffer_6[3];
    uint8 buffer_7[44];
    uint128 buffer_8[2];
    float buffer_9[3];
    float *recent_entity_velocity_2;
    float *pointer_8;

    value_1 = AT(uint32, arg_1, 8);
    value_38 = arg_1;
    value_2 = vehicle;
    entity_network_id_7 = get_entity_network_id(vehicle);
    if (entity_network_id_7) {
        if ((uint32)is_vehicle_with_physics(vehicle)) {
            if (read_entity_bounds(vehicle, buffer_2)) {
                get_entity_script_handle(vehicle, &wide_2);
                read_entity_velocity_if_physical(vehicle, &wide_2, &amount_24);
                recent_entity_velocity_2 = (float *)get_recent_entity_velocity(vehicle, &amount_24, value_1);
                if (!arg_2 ||
                    (float)((float)(amount_26 * amount_26) + (float)((float)(amount_24 * amount_24) + (float)(amount_25 * amount_25))) >=
                        1.0 ||
                    dot_product(recent_entity_velocity_2, recent_entity_velocity_2) >= 1.0) {
                    value_3 = 0;
                    refresh_player_position_table_2 = refresh_player_position_table();
                    value_53 = 0;
                    while (1) {
                        value_5 = value_53;
                        if ((uint32)value_3 == refresh_player_position_table_2)
                            break;
                        value_36 = value_53;
                        if (is_player_near_point(value_3, buffer_3, 16.0, value_4)) {
                            vehicle_2 = get_vehicle_by_pool_index(value_3);
                            if (vehicle_2) {
                                if (vehicle_2 != value_2 && vehicle_2 != AT(uint64, online_hit_table, 8640) && value_53 != 8) {
                                    vehicle_6 = vehicle_2;
                                    entity_network_id = get_entity_network_id(vehicle_2);
                                    if ((uint16)entity_network_id) {
                                        entity_network_id_6 = entity_network_id;
                                        if ((uint32)is_network_id_current((uint16)entity_network_id) == arg_2) {
                                            value_6 = value_1;
                                            value_7 = arg_2;
                                            vehicle_3 = vehicle_6;
                                            if ((uint32)is_vehicle_with_physics(vehicle_6) && read_entity_bounds(vehicle_3, buffer_7)) {
                                                amount_1 = 1000000000.0;
                                                value_8 = 0;
                                                value_52 = value_7;
                                                value_51 = value_6;
                                                value_45 = value_2;
                                                value_37 = value_3;
                                                amount_20 = *(float *)&buffer_4[2];
                                                value_49 = value_34;
                                                value_47 = buffer_4[0];
                                                amount_22 = amount_12;
                                                value_48 = buffer_5[0];
                                                value_50 = value_35;
                                                amount_21 = *(float *)&buffer_5[2];
                                                amount_23 = amount_13;
                                                while (value_8 != 2) {
                                                    value_4 = (int64)buffer_7;
                                                    pointer_1 = (float *)buffer_2;
                                                    pointer_2 = buffer_5;
                                                    pointer_3 = buffer_4;
                                                    vector_9 = (Vec128)value_47;
                                                    vector_1 = (Vec128)value_48;
                                                    if (!value_8) {
                                                        value_4 = (int64)buffer_2;
                                                        pointer_1 = (float *)buffer_7;
                                                    }
                                                    pointer_8 = pointer_1;
                                                    text_2 = value_4;
                                                    if (value_8) {
                                                        vector_9 = (Vec128)value_49;
                                                        vector_1 = (Vec128)value_50;
                                                    } else {
                                                        pointer_2 = &value_35;
                                                        pointer_3 = &value_34;
                                                    }
                                                    amount_2 = amount_20;
                                                    amount_3 = amount_21;
                                                    if (value_8) {
                                                        amount_2 = amount_22;
                                                        amount_3 = amount_23;
                                                    }
                                                    vector_1.m128_f32[0] = vector_1.m128_f32[0] - vector_9.m128_f32[0];
                                                    value_9 = 0;
                                                    vector_8 = vector_1;
                                                    amount_19 = (float)((float)(amount_3 - amount_2) * 0.34999999) + amount_2;
                                                    while (value_9 != 12) {
                                                        amount_27 = amount_1;
                                                        vector_2 = vector_9;
                                                        vector_2.m128_i32[1] = AT(uint32, text_2, 52);
                                                        vector_3 = vector_8;
                                                        vector_3.m128_f32[1] = AT(float, text_2, 64) - vector_2.m128_f32[1];
                                                        *(uint64 *)&buffer_8[0] =
                                                            v_fmadd231ps(vector_2, (Vec128)online_combat_data_272f00[value_9], vector_3)
                                                                .m128_u64[0];
                                                        *((float *)buffer_8 + 2) = amount_19;
                                                        add_bounds_centre_offset(text_2, buffer_8, &value_46);
                                                        world_to_local_point(pointer_8, (float *)&value_46, &text_3);
                                                        for (i = 0; i != 2; ++i)
                                                            *(&amount_15 + i) = maxf(*((float *)&text_3 + i) - *(float *)&pointer_2[i],
                                                                                     *(float *)&pointer_3[i] - *((float *)&text_3 + i));
                                                        amount_4 = amount_15;
                                                        amount_5 = amount_16;
                                                        value_10 = amount_16 > amount_15;
                                                        value_11 = 3 * value_10;
                                                        value_12 = value_10;
                                                        pointer_4 = &pointer_8[value_11];
                                                        amount_6 = *(float *)((char *)&text_3 + value_12 * 4);
                                                        vector_4 = (Vec128)pointer_3[value_12];
                                                        vector_5 = (Vec128)LOW32(amount_6);
                                                        vector_5.m128_f32[0] = amount_6 - *(float *)&pointer_2[value_12];
                                                        value_13 = 0;
                                                        amount_7 = vector_4.m128_f32[0] - amount_6;
                                                        vector_6 = vector_4;
                                                        vector_6.m128_f32[0] = amount_7;
                                                        vector_7 = v_cmpltss(vector_6, vector_5);
                                                        while (value_13 != 3) {
                                                            LOW32(wide_1) = 0x80000000;
                                                            DWORD1(wide_1) = 0x80000000;
                                                            DWORD2(wide_1) = 0x80000000;
                                                            HIGH32(wide_1) = 0x80000000;
                                                            LOW32(buffer_9[value_13]) =
                                                                v_blendvps((Vec128)(LOW32(pointer_4[value_13]) ^ wide_1),
                                                                           (Vec128)LOW32(pointer_4[value_13]), vector_7)
                                                                    .m128_u32[0];
                                                            ++value_13;
                                                        }
                                                        if (amount_5 <= 0.0 || amount_4 <= 0.0)
                                                            amount_8 = maxf(amount_5, amount_4);
                                                        else
                                                            amount_8 = sqrtf((float)(amount_4 * amount_4) + (float)(amount_5 * amount_5));
                                                        amount_1 = amount_27;
                                                        if (amount_8 < (float)(amount_27 + -0.0099999998)) {
                                                            for (j = 0; j != 3; ++j) {
                                                                *((uint32 *)&value_39 + j) = *((uint32 *)&value_46 + j);
                                                                amount_9 = buffer_9[j];
                                                                if (!value_8)
                                                                    LOW32(amount_9) ^= 0x80000000;
                                                                buffer_6[j] = amount_9;
                                                            }
                                                            amount_1 = amount_8;
                                                        }
                                                        ++value_9;
                                                    }
                                                    LOW32(value_3) = value_37;
                                                    ++value_8;
                                                }
                                                if (amount_1 <= 2.5) {
                                                    vehicle_4 = vehicle_6;
                                                    amount_27 = amount_1;
                                                    get_entity_script_handle(vehicle_6, &wide_3);
                                                    read_entity_velocity_if_physical(vehicle_4, &wide_3, &text);
                                                    value_1 = value_51;
                                                    recent_entity_velocity =
                                                        (float *)get_recent_entity_velocity(vehicle_4, &text, value_51);
                                                    value_4 = 24 * value_36;
                                                    ++value_53;
                                                    value_14 = text;
                                                    value_2 = value_45;
                                                    arg_2 = value_52;
                                                    value_16 = amount_27 <= 0.30000001;
                                                    *(uint64 *)((char *)buffer_1 + value_4) = vehicle_4;
                                                    *(uint64 *)((char *)&buffer_1[1] + value_4) = value_14;
                                                    *(uint32 *)((char *)&buffer_1[2] + value_4) = value_15;
                                                    if (value_16 && amount_14 <= (float)((float)(amount_11 + amount_13) + 0.30000001) &&
                                                        (float)((float)(amount_11 + amount_12) + -0.30000001) <= amount_14) {
                                                        amount_27 = amount_14;
                                                        pointer_8 = recent_entity_velocity;
                                                        buffer_8[1] = wide_3;
                                                        buffer_8[0] = wide_2;
                                                        if ((call_native_no_result_buffer(NATIVE_IS_ENTITY_TOUCHING_ENTITY, buffer_8, 4) &
                                                             1) != 0) {
                                                            value_46 = v_subps((Vec128) * (uint64 *)recent_entity_velocity_2,
                                                                               (Vec128) * (uint64 *)pointer_8)
                                                                           .m128_u64[0];
                                                            amount_18 = recent_entity_velocity_2[2] - pointer_8[2];
                                                            length_via_dot = get_length_via_dot(&value_46);
                                                            amount_10 = amount_27;
                                                            current_online_hit_table = online_hit_table;
                                                            entity_network_id_2 = entity_network_id_7;
                                                            entity_network_id_3 = entity_network_id_6;
                                                            value_4 = 0;
                                                            value_17 = 0;
                                                            value_18 = online_hit_table + 7456;
                                                            for (k = (uint32 *)(online_hit_table + 7464);; k += 3) {
                                                                if (value_4 == 16) {
                                                                    if (length_via_dot < 3.0)
                                                                        goto LABEL_52;
                                                                    value_21 = 12LL * value_17;
                                                                    value_4 = value_17;
                                                                    AT(uint16, value_18, value_21) = entity_network_id_7;
                                                                    *(uint16 *)(current_online_hit_table + value_21 + 7458) =
                                                                        entity_network_id_3;
                                                                LABEL_72:
                                                                    value_22 = 12 * value_4;
                                                                    *(uint32 *)(current_online_hit_table + value_22 + 7464) = value_1;
                                                                    *(uint32 *)(current_online_hit_table + value_22 + 7460) = value_1;
                                                                    goto LABEL_73;
                                                                }
                                                                value_19 = *((uint16 *)k - 4);
                                                                if (*(k - 2) == JOIN32(entity_network_id_6, entity_network_id_7) ||
                                                                    value_19 == (uint16)entity_network_id_6 &&
                                                                        *((uint16 *)k - 3) == entity_network_id_7)
                                                                    break;
                                                                value_20 = 12LL * value_17;
                                                                if (AT(uint16, value_18, value_20) &&
                                                                    (!value_19 || (int)(*(uint32 *)(value_18 + value_20 + 8) - *k) > 0))
                                                                    value_17 = value_4;
                                                                ++value_4;
                                                            }
                                                            if (length_via_dot < 3.0) {
                                                                *k = value_1;
                                                                goto LABEL_52;
                                                            }
                                                            if (value_1 - *k > 0x12C)
                                                                goto LABEL_72;
                                                            value_4 = *(k - 1);
                                                            *k = value_1;
                                                            value_28 = value_1 - value_4;
                                                            if (value_1 - (uint32)value_4 >= 0x3E9)
                                                                value_4 = value_1;
                                                            *(k - 1) = value_4;
                                                            if (value_28 < 0x3E9)
                                                                goto LABEL_52;
                                                        LABEL_73:
                                                            vehicle_5 = vehicle_6;
                                                            pointer_5 = (uint32 *)(current_online_hit_table + 7656);
                                                            if (arg_2)
                                                                vehicle_5 = value_2;
                                                            value_23 = 0;
                                                            value_24 = 0;
                                                            vehicle_6 = vehicle_5;
                                                            value_25 = current_online_hit_table + 7648;
                                                            while (value_23 != 8) {
                                                                value_26 = *((uint64 *)pointer_5 - 1);
                                                                if (value_26 == vehicle_6) {
                                                                    value_24 = value_23;
                                                                    break;
                                                                }
                                                                value_27 = 16LL * value_24;
                                                                if (AT(uint64, value_25, value_27) &&
                                                                    (!value_26 || *(uint32 *)(value_25 + value_27 + 8) - *pointer_5 > 0))
                                                                    value_24 = value_23;
                                                                ++value_23;
                                                                pointer_5 += 4;
                                                            }
                                                            value_4 = 16LL * (int)value_24;
                                                            AT(uint64, value_25, value_4) = vehicle_6;
                                                            *(uint32 *)(current_online_hit_table + value_4 + 7656) = value_1;
                                                            ++AT(uint32, current_online_hit_table, 8708);
                                                            if (!arg_2) {
                                                                if ((uint16)entity_network_id_3 < 0xF000u ||
                                                                    (can_players_interact_2 = can_players_interact(
                                                                         AT(uint8, value_38, 53), entity_network_id_3 >> 2),
                                                                     amount_10 = amount_27, entity_network_id_2 = entity_network_id_7,
                                                                     LOW16(entity_network_id_3) = entity_network_id_6,
                                                                     can_players_interact_2)) {
                                                                    text_3 = value_39;
                                                                    amount_17 = amount_10;
                                                                    value_40 = -822986661;
                                                                    entity_network_id_4 = entity_network_id_3;
                                                                    entity_network_id_5 = entity_network_id_2;
                                                                    value_41 = 0;
                                                                    value_42 = 0;
                                                                    value_43 = 0;
                                                                    wide_4 = 0u;
                                                                    value_44 = 0;
                                                                    world_to_local_point(buffer_7, (float *)&value_39, buffer_9);
                                                                    if ((uint32)pack_vector_millimetres(buffer_9, &value_41)) {
                                                                        rotate_into_local_space(buffer_7, buffer_6, buffer_9);
                                                                        pack_vector_int8(buffer_9, &value_43);
                                                                        pack_velocity_int16(recent_entity_velocity_2, &wide_4);
                                                                        pack_velocity_int16(pointer_8, (int64)&wide_4 + 6);
                                                                        queue_outgoing_record(11, &text_3, 0x30u);
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                } else {
                                                    value_2 = value_45;
                                                    value_1 = value_51;
                                                    arg_2 = value_52;
                                                }
                                            } else {
                                                arg_2 = value_7;
                                                value_1 = value_6;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    LABEL_52:
                        value_3 = (uint32)(value_3 + 1);
                    }
                    current_online_hit_table_2 = online_hit_table;
                    value_29 = online_hit_table + 7776;
                    for (m = -1; m < value_5; ++m) {
                        value_30 = value_2;
                        if (m >= 0)
                            value_30 = buffer_1[3 * m];
                        pointer_6 = (uint64 *)value_29;
                        value_31 = 0;
                        value_32 = -1;
                        while (value_31 <= 0xF && value_32 < 0) {
                            value_32 = -1;
                            if (*pointer_6 == value_30)
                                value_32 = value_31;
                            ++value_31;
                            pointer_6 += 3;
                        }
                        if (value_32 < 0)
                            value_32 = (AT(uint32, current_online_hit_table_2, 8652))++ & 0xF;
                        value_33 = 24LL * (uint32)value_32;
                        AT(uint64, value_29, value_33) = value_30;
                        pointer_7 = (float *)&buffer_1[3 * m + 1];
                        *(uint32 *)(current_online_hit_table_2 + value_33 + 7796) = value_1;
                        if (m < 0)
                            pointer_7 = &amount_24;
                        *(uint64 *)(current_online_hit_table_2 + value_33 + 7784) = *(uint64 *)pointer_7;
                        *(float *)(current_online_hit_table_2 + value_33 + 7792) = pointer_7[2];
                    }
                }
            }
        }
    }
}

// Reads a float from a native and clamps it, with 1500 as fallback.
vec_f4 get_vehicle_mass_or_default(int128 *pointer_1) {
    uint32 entity_mass;

    entity_mass = call_native_int(NATIVE_GET_ENTITY_MASS, pointer_1, 2, 0, 0, 0);
    return AS(vec_f4, v_blendvps((Vec128)0x44BB8000u,
                                 v_blendvps((Vec128)0x44BB8000u, (Vec128)entity_mass, v_cmpltss((Vec128)entity_mass, (Vec128)0x48435000u)),
                                 v_cmpltss((Vec128)0x42480000u, (Vec128)entity_mass)));
}

// Raycasts a received hit on a ped and adds blood where it landed.
int64 replay_remote_blow(int64 remote_player_record, int64 arg_1, float amount_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    int value_1, value_2, bone_tag, value_4, value_5, bone_tag_2, value_10;
    int64 value_3, result, i, value_6, value_7, value_8, value_9;
    float amount_2, amount_3, amount_4, amount_5;
    int128 wide_1;
    uint64 *remote_player_record_2;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint32 buffer_1[3];
    uint32 buffer_2[3];
    uint64 *remote_player_record_3;

    amount_5 = amount_1;
    value_1 = arg_3;
    value_2 = arg_2;
    value_3 = 0;
    remote_player_record_3 = (uint64 *)remote_player_record;
    while (value_3 != 3) {
        amount_2 = *(float *)(arg_4 + 4 * value_3);
        amount_3 = *(float *)(arg_5 + 4 * value_3);
        *((float *)&value_7 + value_3) = amount_2 - (float)(amount_3 * 0.60000002);
        *((float *)&value_8 + value_3++) = (float)(0.60000002 * amount_3) + amount_2;
    }
    if ((uint32)raycast_line(&value_7, &value_8, &value_9) && value_9 == arg_1) {
        bone_tag = value_10;
    } else {
        value_10 = 0;
        bone_tag = 0;
        for (i = 0; i != 3; ++i) {
            buffer_1[i] = *(uint32 *)(arg_4 + 4 * i);
            buffer_2[i] = *(uint32 *)(arg_5 + 4 * i) ^ 0x80000000;
        }
    }
    remote_player_record_2 = remote_player_record_3;
    value_4 = value_2;
    value_5 = value_1;
    if (!bone_tag)
        bone_tag = get_bone_tag_by_index(arg_1, -1);
    bone_tag_2 = bone_tag;
    amount_4 = amount_5;
    pointer_1 = buffer_1;
    pointer_2 = buffer_2;
    value_6 = arg_5;
    wide_1 = 0u;
    apply_damage_event(arg_1, &remote_player_record_2);
    result = find_hit_body_part(value_10) & 0xFFFFFFFELL;
    if ((uint32)result == 6) {
        find_other_vehicle_occupant(arg_1);
        return add_blood_decals(remote_player_record_3, 0x362C337Eu, &online_combat_data_272f60, buffer_1, 1, arg_5);
    }
    return result;
}

// Adds several blood marks on a ped around a hit point.
int64 add_blood_decals(uint64 *remote_player_record, uint32 arg_1, int64 arg_2, int64 arg_3, int arg_4, int64 arg_5) {
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8;
    int64 value_1, value_2, value_3, i, value_4, value_5, value_6, value_8, value_9, value_10, value_11, value_13, value_14, value_15;
    int64 value_17, value_19, value_20, value_21, value_22, value_23, value_24, value_25, value_26, value_27, value_28, value_29, value_33;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    uint32 value_7, value_32;
    int is_valid, value_12, value_16, value_18, value_30, value_31;
    Vec256 vector_1, vector_2;
    uint64 *remote_player_record_2;
    int *pointer_1;
    uint32 *pointer_2;
    uint128 buffer_1[2];
    uint64 *remote_player_record_3;

    remote_player_record_3 = remote_player_record;
    value_31 = arg_4;
    value_27 = arg_3;
    amount_1 = 0.033;
    if ((*(uint64 *)GAME_EB9961C) > 0.0049999999 && (*(uint64 *)GAME_EB9961C) < 0.1)
        amount_1 = (*(uint64 *)GAME_EB9961C);
    amount_8 = amount_1;
    wide_5 = 0u;
    wide_3 = 0u;
    wide_2 = 0u;
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_1, 0, sizeof(vector_1));
    wide_4 = 0u;
    if (value_33) {
        get_entity_script_handle(value_33, &wide_4);
        amount_1 = amount_8;
    }
    value_1 = value_31;
    value_2 = 0;
    value_30 = 0;
    value_32 = 0;
    value_26 = arg_2;
    value_24 = arg_1;
    amount_7 = amount_1 * 1.5;
    value_25 = AS_UINT32(1.0 / amount_1);
    while (1) {
        remote_player_record_2 = remote_player_record_3;
        value_29 = value_2;
        value_28 = (uint32)(value_31 - value_2);
        if (value_31 <= (int)value_2)
            break;
        value_3 = value_27 + 12LL * (int)value_29;
        value_22 = (int)value_29;
        for (i = 0; i != 3; ++i) {
            amount_2 = *(float *)(value_3 + 4 * i);
            wide_1 = *(uint32 *)(arg_5 + 4 * i);
            *((float *)&wide_3 + i) = amount_2 + *(float *)&wide_1;
            *((float *)&wide_5 + i) = (float)(*(float *)&wide_1 * -0.30000001) + amount_2;
        }
        value_19 = (uint32)(int)(float)(*(float *)arg_2 + 0.5);
        value_20 = 1;
        *(uint64 *)vector_1.m256_f32 = value_24;
        if (remote_player_record_2) {
            *(uint64 *)&vector_1.m256_f32[2] = *remote_player_record_2;
            value_4 = remote_player_record_2[1];
        } else {
            *(uint64 *)&vector_1.m256_f32[2] = 0;
            value_4 = 0;
        }
        *(uint64 *)&vector_1.m256_f32[4] = value_4;
        *(uint64 *)&vector_1.m256_f32[6] = 1;
        *(uint64 *)&wide_2 = value_25;
        *(uint128 *)vector_2.m256_f32 = wide_4;
        buffer_1[0] = wide_5;
        buffer_1[1] = wide_3;
        pointer_1 = *(int **)(arg_2 + 16);
        if (pointer_1) {
            value_30 = *pointer_1;
            *pointer_1 = 2 * value_28 - 1;
        }
        call_native_no_result_buffer(NATIVE_SHOOT_SINGLE_BULLET_BETWEEN_COORDS_IGNORE_ENTITY, buffer_1, 16);
        pointer_2 = *(uint32 **)(arg_2 + 16);
        if (pointer_2)
            *pointer_2 = value_30;
        value_5 = (uint32)((*(uint64 *)GAME_DB406E0) - 1) > 0x63 ? 0LL : *(uint64 *)(8LL * (*(uint64 *)GAME_DB406E0) + GAME_DB403B8);
        if (!(uint32)is_valid_pointer(value_5))
            break;
        value_6 = remote_player_record_2 ? remote_player_record_2[2] : 0LL;
        if (AT(uint64, value_5, 72) != value_6 || AT(uint32, value_5, 272) != (*(uint64 *)GAME_EB99614))
            break;
        value_7 = AT(uint32, value_5, 496);
        value_8 = 16;
        if (value_7 < 0x10)
            value_8 = value_7;
        value_9 = 0;
        value_23 = AT(uint32, value_5, 496);
        value_21 = value_8;
        while (value_9 != value_21) {
            value_10 = value_5;
            value_11 = *(uint64 *)(value_5 + 8 * value_9 + 368);
            is_valid = is_valid_pointer(value_11);
            amount_3 = amount_8;
            if (is_valid) {
                value_12 = value_29;
                value_13 = value_9 + value_22;
                if (value_9 + value_22 < value_1)
                    value_12 = value_9 + value_22;
                value_14 = 0;
                value_15 = value_27 + 12LL * value_12;
                while (value_14 != 3) {
                    amount_4 = *(float *)(arg_5 + 4 * value_14);
                    *((float *)&wide_5 + value_14) = (float)(amount_4 * -0.30000001) + *(float *)(value_15 + 4 * value_14);
                    if (value_13 < value_1)
                        amount_5 = amount_4 / amount_3;
                    else
                        amount_5 = 0.0;
                    *(float *)(value_11 + 4 * value_14++ + 32) = amount_5;
                }
                amount_6 = amount_7;
                AT(uint32, value_11, 8) = DWORD2(wide_5);
                *(uint64 *)value_11 = wide_5;
                value_16 = DWORD2(wide_5);
                value_17 = wide_5;
                AT(uint32, value_11, 148) = 0;
                AT(uint64, value_11, 16) = value_17;
                AT(uint32, value_11, 24) = value_16;
                if (value_13 >= value_1)
                    amount_6 = 0.0;
                AT(float, value_11, 144) = amount_6;
            }
            ++value_9;
            value_5 = value_10;
        }
        value_18 = value_28;
        arg_2 = value_26;
        if ((int)value_23 < (int)value_28)
            value_18 = value_23;
        value_32 += value_18;
        value_2 = (uint32)value_29 + ((uint32)value_23 == 0) + (uint32)value_23;
    }
    return value_32;
}

// Returns another ped seated in a vehicle.
int64 find_other_vehicle_occupant(int64 entity) {
    int64 value_1, value_2;
    uint32 vehicle_seat_count, i, vehicle_seat_occupant;
    uint64 ped;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    vehicle_seat_count = get_vehicle_seat_count(entity);
    for (i = 0; i <= vehicle_seat_count; ++i) {
        value_2 = 0;
        if (i > 0xF)
            return value_2;
        vehicle_seat_occupant = get_vehicle_seat_occupant(entity, i, value_1);
        if (vehicle_seat_occupant != 0x1FFFF) {
            ped = get_ped_by_pool_index(vehicle_seat_occupant);
            if (ped) {
                value_2 = ped;
                if (!(uint32)get_ped_seat_in_vehicle(entity, ped))
                    return value_2;
            }
        }
    }
    return 0;
}

// ============================================================================
//  Projectiles
// ============================================================================

// Copies a projectile's ids, owner, position, rotation and velocity to a struct.
int64 snapshot_projectile_state(int64 pool_object_slot, int64 text, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 value_1, entity_component_checked, value_4, value_5, result;
    uint64 value_2;
    int value_3, value_6;
    int128 wide_1;
    Vec128 vector_2;

    value_1 = AT(uint64, pool_object_slot, 24);
    value_2 = AT(uint64, pool_object_slot, 8) & 0xFFFFFFFFFFFFFFF0LL;
    entity_component_checked = get_entity_component_checked(GAME_CODE_417710, value_2);
    get_entity_rotation_quaternion((double *)(value_2 + 64));
    vector_2 = vector_1;
    get_entity_script_handle(value_2, &wide_1);
    *(uint64 *)text = pool_object_slot;
    AT(uint32, text, 8) = AT(uint32, value_2, 156);
    AT(uint32, text, 12) = AT(uint32, pool_object_slot, 364);
    AT(uint32, text, 16) = AT(uint32, pool_object_slot, 360);
    if ((uint32)is_valid_pointer(value_1))
        value_3 = AT(uint32, value_1, 28);
    else
        value_3 = 0;
    AT(uint32, text, 20) = value_3;
    value_4 = AT(uint64, pool_object_slot, 32);
    AT(uint64, text, 32) = value_4;
    AT(uint64, text, 40) = get_entity_model_hash(value_2);
    AT(uint32, text, 100) = AT(uint32, pool_object_slot, 692);
    if ((value_4 & 0x20000) == 0 || !entity_component_checked || !AT(uint8, entity_component_checked, 332)) {
        AT(uint64, text, 104) = 0;
        goto LABEL_10;
    }
    AT(uint64, text, 104) = entity_component_checked;
    value_5 = AT(uint64, entity_component_checked, 16);
    if (!(uint32)is_valid_pointer(value_5)) {
    LABEL_10:
        value_6 = 0;
        goto LABEL_11;
    }
    value_6 = AT(uint32, value_5, 156);
LABEL_11:
    AT(uint32, text, 24) = value_6;
    get_entity_coords_3d(value_2, text + 48);
    call_vector_native(NATIVE_GET_ENTITY_VELOCITY, &wide_1, text + 60);
    result = call_vector_native(NATIVE_GET_ENTITY_ROTATION_VELOCITY, &wide_1, text + 72);
    AT(Vec128, text, 84) = vector_2;
    return result;
}

// Sends a record that a tracked projectile ended and clears its slot.
int64 send_projectile_removed(int64 arg_1, int64 *pointer_1, char arg_2) {
    int64 result, text;
    int value_1, value_2;
    int16 value_3;
    char value_4, value_5;

    queue_outgoing_hit_event(0, AT(uint16, arg_1, 28), AT(uint32, arg_1, 8), pointer_1, 0);
    text = *pointer_1;
    value_1 = *((uint32 *)pointer_1 + 2);
    value_2 = AT(uint32, arg_1, 12);
    value_3 = AT(uint16, arg_1, 28);
    value_4 = arg_2;
    value_5 = 0;
    queue_outgoing_record(4, &text, 0x14u);
    result = outgoing_hit_events;
    ++AT(uint32, outgoing_hit_events, 21020);
    AT(uint128, arg_1, 32) = 0u;
    AT(uint128, arg_1, 48) = 0u;
    *(uint128 *)arg_1 = 0u;
    AT(uint128, arg_1, 16) = 0u;
    return result;
}

// Packs position, velocity and rotation of a projectile and queues it.
int64 send_projectile_state(int64 text, int64 arg_1, int64 *pointer_1, int64 *pointer_2, char arg_2) {
    int64 i, j, text_2, value_3, value_5, value_6, value_7;
    int value_1, value_2, value_4;
    int128 wide_1;

    value_7 = 0;
    wide_1 = 0u;
    value_1 = *((uint32 *)pointer_1 + 2);
    text_2 = *pointer_1;
    value_3 = *pointer_2;
    value_4 = *((uint32 *)pointer_2 + 2);
    value_2 = AT(uint32, text, 12);
    value_5 = AT(uint64, text, 16);
    value_6 = AT(uint64, text, 40);
    HIGH16(wide_1) = AT(uint16, arg_1, 28);
    LOW16(value_7) = quantize_time_to_u16(AT(float, text, 100));
    *(uint32 *)((char *)&value_7 + 2) = (uint16)get_send_timestamp();
    BYTE4(value_7) = arg_2;
    for (i = 21; i != 25; ++i)
        *((uint16 *)&text_2 + i + 1) = scale_float_to_int16(AS(vec_f4, *(float *)(text + 4 * i)), 32767.0);
    for (j = 0; j != 3; ++j)
        *((uint16 *)&wide_1 + j + 4) = scale_float_to_int16(AS(vec_f4, *(float *)(text + 4 * j + 72)), 100.0);
    return queue_outgoing_record(2, &text_2, 0x44u);
}

// Returns a player's pose time in ms, or an estimate from the clock.
uint64 get_projectile_time_ms(int64 monotonic_time_us, int64 arg_1) {
    uint64 player_pose_time;
    int session_time_ms, value_1;

    player_pose_time = get_player_pose_time((uint32)arg_1);
    if (player_pose_time)
        return player_pose_time / 0x3E8;
    session_time_ms = get_session_time_ms();
    value_1 = 50;
    if (AT(uint32, monotonic_time_us, 16) < 0x32u)
        value_1 = AT(uint32, monotonic_time_us, 16);
    return (uint32)(session_time_ms - value_1 - 100);
}

// Checks a 16-bit vector has about unit length.
int64 is_packed_direction_unit(int64 arg_1) {
    Vec128 vector_1;
    int64 i;
    int value_1;

    vector_1 = AS(Vec128, 0u);
    for (i = 0; i != 3; ++i) {
        value_1 = *(int16 *)(arg_1 + 2 * i);
        vector_1.m128_f32[0] = (float)((float)value_1 * (float)value_1) + vector_1.m128_f32[0];
    }
    return v_cmpltss((Vec128)0x4E6E6B28u, vector_1).m128_u8[0] & v_cmpltss(vector_1, (Vec128)0x4E8F0D18u).m128_u8[0] & 1;
}

// Finds a tracked projectile by owner and id.
int64 find_remote_projectile(int arg_1, int16 arg_2) {
    int64 value_1, result, i;

    if (!arg_1)
        return 0;
    value_1 = outgoing_hit_events + 1024;
    result = 0;
    for (i = 0; i != 19200; i += 200) {
        if (*(uint8 *)(value_1 + i + 1) && AT(uint8, value_1, i) == (uint8)arg_1 && *(uint16 *)(value_1 + i + 4) == arg_2)
            return i + value_1;
    }
    return result;
}

// Computes position and velocity after a time, with optional gravity.
int64 predict_ballistic_motion(int64 arg_1, int arg_2, int64 text, int64 arg_3, float projectile_lead_time) {
    float amount_1, amount_2, amount_3;
    int64 result;

    amount_1 = 0.0;
    if (arg_2)
        amount_1 = 9.8100004;
    for (result = 0; result != 3; ++result) {
        amount_2 = projectile_lead_time * amount_1;
        if (result != 2)
            amount_2 = 0.0;
        *(float *)(arg_3 + 4 * result) = *(float *)(arg_1 + 4 * result + 16) - amount_2;
        amount_3 = projectile_lead_time * (float)(projectile_lead_time * (float)(amount_1 * 0.5));
        if (result != 2)
            amount_3 = 0.0;
        *(float *)(text + 4 * result) =
            (float)((float)(projectile_lead_time * *(float *)(arg_1 + 4 * result + 16)) + *(float *)(arg_1 + 4 * result)) - amount_3;
    }
    return result;
}

// Returns how far ahead to extrapolate a remote projectile.
float get_projectile_lead_time(uint8 *pointer_1, int64 monotonic_time_us) {
    int projectile_time_ms, value_2, value_4, value_6, value_7;
    uint8 value_1;
    float result;
    bool value_3, value_5;

    projectile_time_ms = get_projectile_time_ms(monotonic_time_us, *pointer_1);
    value_1 = pointer_1[3];
    value_2 = 0;
    if (!value_1) {
        value_2 = (int)(float)((float)((*(uint64 *)GAME_EB9961C) * 1000.0) + 0.5);
        if ((*(uint64 *)GAME_EB9961C) >= 0.1)
            value_2 = 33;
        if ((*(uint64 *)GAME_EB9961C) <= 0.001)
            value_2 = 33;
    }
    result = 0.0;
    value_3 = value_1 == 0;
    value_4 = value_2 + *((uint32 *)pointer_1 + 48);
    value_5 = projectile_time_ms - value_4 < 0;
    value_6 = projectile_time_ms - value_4;
    if (pointer_1[148] <= 1u && (!value_5 || value_3)) {
        value_7 = -200;
        if (value_6 >= -199)
            value_7 = value_6;
        if (value_7 >= 1000)
            value_7 = 1000;
        return (float)value_7 / 1000.0;
    }
    return result;
}

// Links a record to a game projectile and prepares it.
int64 bind_projectile_object(int64 arg_1, int64 entity_component_checked) {
    AT(uint64, arg_1, 24) = entity_component_checked;
    AT(uint32, arg_1, 12) = get_physics_object_id(entity_component_checked);
    AT(uint8, arg_1, 1) = 2;
    return prepare_projectile_for_remote(entity_component_checked);
}

// Unpacks and normalises a 16-bit quaternion.
int64 unpack_quaternion_int16(int64 arg_1, int64 text) {
    float amount_1, amount_2, amount_3, amount_4;
    int64 i, result;

    amount_1 = 0.0;
    for (i = 0; i != 4; ++i) {
        amount_2 = (float)*(int16 *)(arg_1 + 2 * i) / 32767.0;
        *(float *)(text + 4 * i) = amount_2;
        amount_1 = (float)(amount_2 * amount_2) + amount_1;
    }
    amount_3 = sqrtf(amount_1);
    for (result = 0; result != 4; ++result) {
        if (amount_3 <= 0.5) {
            amount_4 = 1.0;
            if (result != 3)
                amount_4 = 0.0;
        } else {
            amount_4 = *(float *)(text + 4 * result) / amount_3;
        }
        *(float *)(text + 4 * result) = amount_4;
    }
    return result;
}

// Sets a projectile's position, rotation and velocities.
int64 apply_projectile_transform(int64 arg_1, int64 text, float *pointer_1, int64 text_2, int64 text_3, int arg_2) {
    int64 value_1, value_2, result;
    int128 wide_1;
    int value_3;
    int64 *pointer_2;
    float *pointer_3;
    uint8 buffer_1[64];
    int64 *pointer_4;
    float *pointer_5;

    value_1 = AT(uint64, arg_1, 8);
    value_3 = arg_2;
    pointer_4 = (int64 *)text_3;
    pointer_5 = pointer_1;
    pointer_2 = (int64 *)(value_1 & 0xFFFFFFFFFFFFFFF0LL);
    value_2 = *pointer_2;
    result = is_valid_pointer(*pointer_2);
    if ((uint32)result) {
        if (AT(uint64, value_2, 376) == GAME_CODE_57A760) {
            build_world_matrix(pointer_2, (float *)text, (uint64 *)text_2, buffer_1);
            get_entity_script_handle(pointer_2, &wide_1);
            game_401050(GAME_EAB6F10);
            game_57A760(pointer_2, buffer_1, 1, 1, value_3);
            game_401000(GAME_EAB6F10);
            pointer_3 = pointer_5;
            AT(uint32, arg_1, 600) = AT(uint32, text, 8);
            AT(uint64, arg_1, 592) = *(uint64 *)text;
            set_projectile_direction(arg_1, pointer_3);
            set_entity_velocity(&wide_1, 1, *pointer_3, pointer_3[1], pointer_3[2]);
            return call_native_with_position(NATIVE_SET_ENTITY_ANGULAR_VELOCITY, &wide_1, 4, pointer_4, 0, 0);
        }
    }
    return result;
}

// Sets a projectile's linear and angular velocity.
int64 set_projectile_velocity(int64 arg_1, float *pointer_1, int64 text) {
    int128 buffer_1[3];

    set_projectile_direction(arg_1, pointer_1);
    get_entity_script_handle(AT(uint64, arg_1, 8) & 0xFFFFFFFFFFFFFFF0LL, buffer_1);
    set_entity_velocity(buffer_1, 1, *pointer_1, pointer_1[1], pointer_1[2]);
    return call_native_with_position(NATIVE_SET_ENTITY_ANGULAR_VELOCITY, buffer_1, 4, (int64 *)text, 0, 0);
}

// Converts a 16-bit value to seconds, with minimum and infinite.
float decode_projectile_lifetime(int arg_1) {
    if (arg_1 == 0xFFFF)
        return 3.4028235e38;
    if ((uint16)arg_1 < 5u)
        return 0.050000001;
    return (float)(uint16)arg_1 / 100.0;
}

// Changes flags and timers so a projectile is controlled remotely.
int64 prepare_projectile_for_remote(int64 arg_1) {
    int64 result;

    result = get_entity_component_checked(GAME_54809B0, AT(uint64, arg_1, 8) & 0xFFFFFFFFFFFFFFF0LL);
    AT(uint64, arg_1, 32) |= 8uLL;
    AT(uint64, arg_1, 528) = 0;
    if (AT(float, arg_1, 692) < 0.050000001)
        AT(uint32, arg_1, 692) = 1028443341;
    if (result)
        AT(uint32, result, 56) = 0;
    return result;
}

// Writes the normalised velocity as the projectile's heading.
char set_projectile_direction(int64 arg_1, int64 text) {
    int64 entity_component_checked, i;
    float vector_length;

    entity_component_checked = get_entity_component_checked(GAME_CODE_5480960, AT(uint64, arg_1, 8) & 0xFFFFFFFFFFFFFFF0LL);
    vector_length = get_vector_length((float *)text);
    LOW8(i) = entity_component_checked != 0;
    if (entity_component_checked != 0 && vector_length > 1.0) {
        for (i = 0; i != 3; ++i)
            *(float *)(entity_component_checked + 4 * i + 32) = *(float *)(text + 4 * i) / vector_length;
    }
    return i;
}

// Each frame moves a remote player's projectile along its predicted path.
int64 drive_remote_projectile(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result, i, value_4, j, k, hit_target_slot;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8;
    int entity_component_checked;
    uint64 value_1, value_6;
    float amount_1, atan2_approx_2, projectile_lead_time, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8,
        projectile_lead_time_2;
    int32 value_2, value_3;
    char value_5;
    int128 wide_1;
    uint128 wide_2;
    float buffer_1[6];
    uint8 buffer_2[16];
    float buffer_3[3];
    float buffer_4[3];
    float buffer_5[3];

    if (AT(uint8, arg_1, 148) == 3)
        return drive_stuck_projectile(arg_1, arg_2, arg_3);
    if (AT(uint8, arg_1, 2)) {
        freeze_projectile_in_place(arg_2);
        AT(uint8, arg_1, 2) = 0;
    }
    AT(float, arg_2, 692) = decode_projectile_lifetime(AT(uint16, arg_1, 144));
    projectile_lead_time_2 = get_projectile_lead_time((uint8 *)arg_1, arg_3);
    vector_1.m128_i32[0] = 1120403456;
    vector_1.m128_i32[1] = 1120403456;
    vector_1.m128_i32[2] = 1120403456;
    vector_1.m128_i32[3] = 1120403456;
    entity_component_checked = 0;
    vector_2 = v_divps(v_cvtdq2ps((Vec128)v_pmovsxwd((Vec128)AT(uint32, arg_1, 136))), vector_1);
    value_6 = vector_2.m128_u64[0];
    vector_7 = vector_2;
    amount_8 = (float)AT(int16, arg_1, 140) / 100.0;
    amount_7 = amount_8;
    if (AT(uint8, arg_1, 148) <= 1u)
        entity_component_checked = get_entity_component_checked(GAME_CODE_5480960, AT(uint64, arg_2, 8) & 0xFFFFFFFFFFFFFFF0LL) == 0;
    hit_target_slot = arg_2;
    vector_3 = (Vec128)LOW32(projectile_lead_time_2);
    predict_ballistic_motion(arg_1 + 100, entity_component_checked, buffer_3, buffer_4, projectile_lead_time_2);
    unpack_quaternion_int16(arg_1 + 128, buffer_2);
    vector_3.m128_f32[0] = get_vector_length((float *)&value_6);
    vector_8 = vector_3;
    sin_cos_approx(buffer_5, &wide_1, AS(vec_f4, (float)(vector_3.m128_f32[0] * projectile_lead_time_2) * 0.5));
    value_1 = 0;
    amount_1 = 0.0;
    if (vector_8.m128_f32[0] > 0.001) {
        vector_4.m128_i32[0] = vector_8.m128_i32[0];
        vector_4.m128_i32[1] = vector_8.m128_i32[0];
        vector_4.m128_i32[2] = vector_8.m128_i32[0];
        vector_4.m128_i32[3] = vector_8.m128_i32[0];
        vector_5.m128_f32[0] = buffer_5[0];
        vector_5.m128_f32[1] = buffer_5[0];
        vector_5.m128_f32[2] = buffer_5[0];
        vector_5.m128_f32[3] = buffer_5[0];
        value_1 = v_mulps(v_divps(vector_7, vector_4), vector_5).m128_u64[0];
        amount_1 = (float)(amount_7 / vector_8.m128_f32[0]) * buffer_5[0];
    }
    vector_6.m128_i32[0] = 1065353216;
    vector_6.m128_i32[1] = 1065353216;
    vector_6.m128_i32[2] = 1065353216;
    vector_6.m128_i32[3] = 1065353216;
    *(uint64 *)&wide_2 = value_1;
    *((float *)&wide_2 + 2) = amount_1;
    value_2 = v_blendvps(vector_6, (Vec128)(uint32)wide_1, v_cmpltss((Vec128)0x3A83126Fu, vector_8)).m128_u32[0];
    HIGH32(wide_2) = value_2;
    multiply_quaternions_14bd50(&wide_2, buffer_2, buffer_2);
    ((int64 (*)())get_object_bone_position)(hit_target_slot, buffer_1, &wide_1);
    get_distance_between_points_1367d5(buffer_3, buffer_1);
    vector_8.m128_i32[0] = value_2;
    wide_2 = wide_1 ^ JOIN128(0x80000000LL, 0x8000000080000000LL);
    multiply_quaternions_14bd50(buffer_2, &wide_2, buffer_5);
    value_3 = LOW32(amount_6);
    if (amount_6 < 0.0) {
        for (i = 0; i != 4; ++i)
            HIGH8(buffer_5[i]) ^= 0x80u;
        value_3 = LOW32(amount_6);
    }
    vector_7.m128_i32[0] = value_3;
    projectile_lead_time_2 = get_vector_length(buffer_5);
    atan2_approx_2 = AS(float, ((vec_f4 (*)())atan2_approx)(projectile_lead_time_2));
    projectile_lead_time = projectile_lead_time_2;
    value_4 = hit_target_slot;
    amount_2 = atan2_approx_2 + atan2_approx_2;
    for (j = 0; j != 3; ++j) {
        amount_3 = 0.0;
        if (projectile_lead_time > 0.000099999997)
            amount_3 = amount_2 * (float)(buffer_5[j] / projectile_lead_time_2);
        buffer_1[j + 3] = amount_3;
    }
    value_5 = AT(uint8, arg_1, 148);
    if (value_5) {
        amount_4 = vector_8.m128_f32[0];
        if (value_5 != 2 && vector_8.m128_f32[0] <= 0.02 && amount_2 <= 0.050000001) {
        LABEL_23:
            result = set_projectile_velocity(value_4, buffer_4, &value_6);
            goto LABEL_30;
        }
    } else {
        amount_4 = vector_8.m128_f32[0];
        if (vector_8.m128_f32[0] <= 0.60000002 && amount_2 <= 1.0) {
            for (k = 0; k != 3; ++k) {
                amount_5 = (float)(9.0 * (float)(buffer_3[k] - buffer_1[k])) + buffer_4[k];
                *((float *)&value_6 + k) = (float)(9.0 * buffer_1[k + 3]) + *((float *)&value_6 + k);
                buffer_4[k] = amount_5;
            }
            goto LABEL_23;
        }
    }
    result = apply_projectile_transform(value_4, buffer_3, buffer_4, buffer_2, &value_6, amount_4 > 2.0);
LABEL_30:
    if (AT(uint8, arg_1, 148) == 2) {
        get_entity_script_handle(AT(uint64, value_4, 8) & 0xFFFFFFFFFFFFFFF0LL, &wide_2);
        result = call_native_int(NATIVE_FREEZE_ENTITY_POSITION, (int128 *)&wide_2, 3, 1, 0, 0);
        AT(uint8, arg_1, 2) = 1;
    }
    return result;
}

// Keeps a remote projectile attached to the thing it stuck to.
int64 drive_stuck_projectile(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2, remote_player_ped, game_global_pointer, value_5, value_9, value_10, entity_model_hash, value_11, result,
        remote_player_ped_2, value_12, value_13, text;
    int64 i, value_15, value_16, entity_bone_index_2, value_19, value_22, value_23, value_24, value_25, value_26, game_global_pointer_2,
        value_27, value_28;
    uint8 value_3, value_4;
    uint64 value_6, value_7, value_14, value_17;
    char value_8;
    int entity_bone_index, value_18, value_20, value_21;
    Vec128 vector_1;
    float amount_1, amount_2, amount_3;
    int128 wide_1, wide_2;
    int64 *car_copy;
    float buffer_1[9];
    uint8 buffer_2[12];
    int128 buffer_3[2];
    float *pointer_1;

    value_1 = AT(uint8, arg_1, 190);
    value_2 = arg_1;
    value_25 = arg_2;
    value_28 = arg_1;
    value_26 = arg_3;
    if ((uint32)value_1 == 2) {
        value_4 = AT(uint8, arg_1, 191);
        if (value_4) {
            if (value_4 == AT(uint8, arg_3, 53)) {
                remote_player_ped = AT(uint64, arg_3, 112);
            } else {
                car_copy = (int64 *)find_car_copy_of_player(value_4);
                if (!car_copy)
                    goto LABEL_13;
                remote_player_ped = *car_copy;
            }
            if (remote_player_ped)
                goto LABEL_29;
        }
    } else if ((uint32)value_1 == 3) {
        value_3 = AT(uint8, arg_1, 191);
        if (value_3) {
            if (value_3 == AT(uint8, arg_3, 53))
                remote_player_ped = AT(uint64, arg_3, 24);
            else
                remote_player_ped = get_remote_player_ped(value_3);
            goto LABEL_29;
        }
    }
LABEL_13:
    value_24 = AT(uint64, arg_1, 152);
    game_global_pointer = read_game_global_pointer(8 * value_1 + GAME_EB99500);
    if (game_global_pointer && (value_5 = AT(uint64, game_global_pointer, 32)) != 0) {
        value_6 = AT(uint32, game_global_pointer, 12);
    } else {
        value_5 = 0;
        value_6 = 0;
    }
    value_7 = 0;
    value_27 = 0;
    game_global_pointer_2 = game_global_pointer;
    value_8 = AT(uint8, value_28, 190);
    pointer_1 = (float *)(value_28 + 160);
    amount_3 = 4.0;
    while (value_8 && value_7 < value_6) {
        if ((~*(uint32 *)(value_5 + 4 * value_7) & 0x1FFFF) == 0) {
            if (*(uint64 *)game_global_pointer) {
                value_9 = value_7 * AT(uint32, game_global_pointer, 8);
                value_10 = value_9 + *(uint64 *)game_global_pointer;
                if (AT(uint8, value_10, 48) == value_8) {
                    entity_model_hash = get_entity_model_hash(value_9 + *(uint64 *)game_global_pointer);
                    if (entity_model_hash == value_24) {
                        get_entity_coords_3d(value_10, buffer_3);
                        get_distance_between_points_1367d5((float *)buffer_3, pointer_1);
                        game_global_pointer = game_global_pointer_2;
                        if (amount_3 > 4.0) {
                            value_27 = value_10;
                            amount_3 = 4.0;
                        }
                    } else {
                        game_global_pointer = game_global_pointer_2;
                    }
                }
            }
        }
        ++value_7;
    }
    value_2 = value_28;
    remote_player_ped = value_27;
LABEL_29:
    value_11 = value_25;
    if (AT(uint8, value_2, 2)) {
        result = is_projectile_stuck_to(value_25, value_2 + 100, remote_player_ped);
        if ((uint32)result)
            return result;
    }
    if (!remote_player_ped) {
        entity_bone_index = -1;
        value_13 = 0;
        goto LABEL_39;
    }
    remote_player_ped_2 = remote_player_ped;
    value_12 = AT(uint32, value_2, 172);
    if (!AT(uint32, value_2, 172)) {
        entity_bone_index = -1;
    LABEL_37:
        get_entity_coords_3d(remote_player_ped_2, buffer_2);
        value_13 = 0;
        if (is_point_near_body_record(value_26, *(uint8 *)value_2, buffer_2, 600.0))
            value_13 = remote_player_ped_2;
        goto LABEL_39;
    }
    get_entity_script_handle(remote_player_ped_2, buffer_3);
    value_13 = 0;
    entity_bone_index = call_native_int(NATIVE_GET_ENTITY_BONE_INDEX_BY_NAME, buffer_3, 3, value_12, 0, 0);
    if (entity_bone_index >= 0)
        goto LABEL_37;
LABEL_39:
    text = value_2 + 100;
    if (!AT(uint8, value_2, 2) || value_13 || (result = is_projectile_stuck_to(value_11, value_2 + 100, 0), !(uint32)result)) {
        value_14 = AT(uint64, value_11, 8) & 0xFFFFFFFFFFFFFFF0LL;
        get_entity_script_handle(value_14, &wide_2);
        if (get_entity_component_checked(game_417710, value_14))
            call_native_int(NATIVE_DETACH_ENTITY, &wide_2, 4, 0, 0, 0);
        if (value_13) {
            get_entity_script_handle(value_13, &wide_1);
            convert_quaternion_to_angles((uint16 *)(value_28 + 182), &value_23);
            buffer_3[1] = wide_1;
            buffer_3[0] = wide_2;
            entity_bone_index_2 = entity_bone_index;
            for (i = 40; i != 112; i += 8)
                *(uint64 *)((char *)buffer_3 + i) = 0;
            value_2 = value_28;
            vector_1.m128_i32[0] = 1148846080;
            vector_1.m128_i32[1] = 1148846080;
            vector_1.m128_i32[2] = 1148846080;
            vector_1.m128_i32[3] = 1148846080;
            memset(buffer_1, 0, 32);
            amount_1 = (float)AT(int16, value_28, 180) / 1000.0;
            value_17 = v_divps(v_cvtdq2ps((Vec128)v_pmovsxwd((Vec128)AT(uint32, value_28, 176))), vector_1).m128_u64[0];
            amount_2 = amount_1;
            value_18 = 0;
            value_19 = value_23;
            value_21 = 0;
            value_22 = 2;
            result = call_native_guarded(NATIVE_ATTACH_ENTITY_TO_ENTITY, buffer_3, 0xEu, buffer_1);
        } else {
            value_15 = value_11;
            value_16 = value_28;
            buffer_1[2] = 0.0;
            *(uint64 *)buffer_1 = 0;
            unpack_quaternion_int16(value_28 + 128, buffer_3);
            value_2 = value_16;
            apply_projectile_transform(value_15, text, buffer_1, buffer_3, buffer_1, 1);
            result = call_native_int(NATIVE_FREEZE_ENTITY_POSITION, &wide_2, 3, 1, 0, 0);
        }
    }
    AT(uint8, value_2, 2) = 1;
    return result;
}

// Turns a property of a projectile's entity on and another off through natives.
int64 freeze_projectile_in_place(int64 arg_1) {
    int128 buffer_1[2];

    get_entity_script_handle(AT(uint64, arg_1, 8) & 0xFFFFFFFFFFFFFFF0LL, buffer_1);
    call_native_int(NATIVE_DETACH_ENTITY, buffer_1, 4, 1, 1, 0);
    return call_native_int(NATIVE_FREEZE_ENTITY_POSITION, buffer_1, 3, 0, 0, 0);
}

// Checks a projectile is attached to the expected object or rests at the point. Careful: this C does not know
// where the original gets xmm0_4 from; the ELF uses the exact code.
int64 is_projectile_stuck_to(int64 arg_1, int64 arg_2, int64 arg_3) {
    float amount_1;
    int64 entity_component_checked, value_1, result;
    float buffer_1[11];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    entity_component_checked = get_entity_component_checked(GAME_CODE_417710, AT(uint64, arg_1, 8) & 0xFFFFFFFFFFFFFFF0LL);
    if (entity_component_checked && AT(uint8, entity_component_checked, 332))
        value_1 = AT(uint64, entity_component_checked, 16);
    else
        value_1 = 0;
    get_entity_coords_3d(AT(uint64, arg_1, 8) & 0xFFFFFFFFFFFFFFF0LL, buffer_1);
    if (arg_3) {
        LOW8(result) = value_1 == arg_3;
    } else if (value_1) {
        LOW8(result) = 0;
    } else {
        get_distance_between_points_1367d5(buffer_1, (float *)arg_2);
        LOW8(result) = amount_1 < 0.029999999;
    }
    return (uint8)result;
}

// Stores a replayed projectile's data in a free entry of an 80-slot list.
int64 queue_replayed_projectile(int64 spawned_bullet, int64 arg_1, char arg_2, int64 *pointer_1, float amount_1) {
    int64 result, value_1, value_2, value_3;
    bool value_4;

    result = remote_model_table;
    value_1 = 0;
    value_2 = remote_model_table + 832;
    while (1) {
        value_3 = value_1 + 48;
        if (value_1 == 3840)
            break;
        value_4 = AT(uint64, value_2, value_1) == 0;
        value_1 += 48;
        if (value_4) {
            *(uint64 *)(value_2 + value_3 - 48) = spawned_bullet;
            *(uint64 *)(value_2 + value_3 - 40) = arg_1;
            *(uint32 *)(value_2 + value_3 - 32) = AT(uint32, spawned_bullet, 6760);
            *(uint32 *)(value_2 + value_3 - 28) = *((uint32 *)pointer_1 + 3);
            *(uint8 *)(value_2 + value_3 - 4) = arg_2;
            *(uint8 *)(value_2 + value_3 - 3) = *((uint8 *)pointer_1 + 43);
            *(float *)(value_2 + value_3 - 8) = amount_1;
            *(uint64 *)(value_2 + value_3 - 20) = *pointer_1;
            *(uint32 *)(value_2 + value_3 - 12) = *((uint32 *)pointer_1 + 2);
            if (arg_1) {
                result = is_live_vehicle_pointer(arg_1, result + value_3 + 808);
                if (!(uint32)result)
                    *(uint64 *)(value_3 + value_2 - 48) = 0;
            }
            return result;
        }
    }
    return result;
}

// Finds the new pool object of an owner and copies the received fields into it.
uint64 apply_spawned_projectile_data(int arg_1, int64 text, int arg_2) {
    uint64 result, value_2;
    int value_1;
    bool value_3;
    int64 value_4, value_5, value_7, value_8;
    int value_6, value_9, value_10;

    value_9 = result;
    value_1 = 0;
    value_10 = arg_2;
    while (value_1 != 128) {
        result = get_pool_object_by_index(value_1, &value_9);
        if (result) {
            value_2 = result;
            if (AT(uint32, result, 272) == arg_1) {
                value_3 = value_10 == 0;
                AT(uint32, result, 212) = AT(uint32, text, 24);
                AT(uint32, result, 228) = AT(uint32, text, 40);
                AT(uint32, result, 404) = AT(uint32, text, 44);
                AT(uint32, result, 400) = AT(uint32, text, 32);
                AT(uint32, result, 468) = AT(uint32, text, 36);
                if (!value_3) {
                    value_4 = (*(uint64 *)GAME_E8F0558);
                    value_5 = AT(uint64, text, 60);
                    AT(uint32, result, 412) = AT(uint32, text, 20);
                    AT(uint32, result, 216) = AT(uint32, text, 28);
                    AT(uint32, result, 220) = AT(uint32, text, 48);
                    AT(uint32, result, 224) = AT(uint32, text, 52);
                    value_6 = AT(uint32, text, 56);
                    result = read_game_global_pointer(GAME_DA5C528);
                    if (result) {
                        value_7 = 0;
                        while (1) {
                            value_8 = value_7 + 16;
                            if (16 * (uint32)(*(uint64 *)GAME_DA5C530) + 16LL == value_7 + 16)
                                break;
                            value_3 = AT(uint32, result, value_7) == value_6;
                            value_7 += 16;
                            if (value_3) {
                                if (*(uint64 *)(result + value_8 - 8)) {
                                    result = AT(uint32, text, 56);
                                    AT(uint32, value_2, 264) = result;
                                }
                                break;
                            }
                        }
                    }
                    if (value_4) {
                        result = value_5 & AT(uint64, value_4, 16);
                        if (result < AT(uint32, value_4, 24))
                            AT(uint64, value_2, 168) = value_5;
                    }
                }
                return result;
            }
        }
        ++value_1;
    }
    return result;
}

// Calls the game native that fires a bullet from one point to another.
int64 shoot_bullet_between_points(int128 *model_hash, int64 *pointer_1, int64 *pointer_2, uint32 weapon_allowed, uint32 arg_1) {
    int value_1, value_2, value_3, value_4, value_6, value_7;
    int64 text, value_5, value_8, value_9, weapon_allowed_2, value_10, value_11, value_12;
    int128 wide_1;

    value_8 = arg_1;
    value_9 = 1;
    weapon_allowed_2 = weapon_allowed;
    wide_1 = *model_hash;
    value_10 = 1;
    value_11 = 3212836864LL;
    value_12 = 1;
    value_1 = *((uint32 *)pointer_1 + 2);
    text = *pointer_1;
    value_3 = value_1;
    value_4 = 0;
    value_2 = *((uint32 *)pointer_2 + 2);
    value_5 = *pointer_2;
    value_6 = value_2;
    value_7 = 0;
    return call_native_no_result_buffer(NATIVE_SHOOT_SINGLE_BULLET_BETWEEN_COORDS, &text, 12);
}

// Limits events per player with a 32-slot allowance table.
int64 spend_player_event_budget(char arg_1, int arg_2) {
    int value_1, value_3;
    int64 current_online_hit_table, i, result;
    char value_2;
    float amount_1;

    value_1 = -1;
    current_online_hit_table = online_hit_table;
    for (i = 0; i != 32; ++i) {
        value_2 = *(uint8 *)(online_hit_table + 8 * i + 7200);
        value_3 = value_1;
        if (!value_2)
            value_3 = i;
        if (value_1 >= 0)
            value_3 = value_1;
        if (value_2 == arg_1)
            value_3 = i;
        value_1 = value_3;
    }
    result = 0;
    if (value_1 >= 0) {
        if (*(uint8 *)(online_hit_table + 8LL * (uint32)value_1 + 7200) == arg_1) {
            amount_1 = *(float *)(online_hit_table + 8LL * (uint32)value_1 + 7204);
            if (amount_1 < 1.0)
                return result;
        } else {
            amount_1 = 32.0;
            *(uint8 *)(online_hit_table + 8LL * (uint32)value_1 + 7200) = arg_1;
        }
        *(float *)(current_online_hit_table + 8LL * (uint32)value_1 + 7204) = amount_1 - (float)arg_2;
        return 1;
    }
    return result;
}

// ============================================================================
//  Helpers
// ============================================================================

// Returns the world position of a part of a hit object.
int64 get_object_bone_position(int64 hit_target_slot, int64 text, Vec128 *pointer_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    uint64 value_1;
    int64 result;

    value_1 = AT(uint64, hit_target_slot, 8) & 0xFFFFFFFFFFFFFFF0LL;
    get_entity_rotation_quaternion((double *)(value_1 + 64));
    result = get_entity_coords_3d(value_1, text);
    *pointer_1 = vector_1;
    return result;
}

// Returns the pool slot of an object index if it is a live object.
int64 get_pool_object_slot(uint32 arg_1) {
    int64 game_global_pointer, value_1, value_2, value_5, result;
    uint64 value_3, value_4;

    game_global_pointer = read_game_global_pointer(GAME_DC27178);
    if (!game_global_pointer)
        return 0;
    value_1 = AT(uint64, game_global_pointer, 32);
    if (!value_1)
        return 0;
    if (arg_1 >= AT(uint32, game_global_pointer, 12))
        return 0;
    if ((~*(uint32 *)(value_1 + 4LL * arg_1) & 0x1FFFF) != 0)
        return 0;
    value_2 = *(uint64 *)game_global_pointer;
    value_3 = arg_1 * (uint64)AT(uint32, game_global_pointer, 8);
    value_4 = *(uint64 *)(*(uint64 *)game_global_pointer + value_3 + 8) & 0xFFFFFFFFFFFFFFF0LL;
    if (!(uint32)is_valid_pointer(value_4))
        return 0;
    value_5 = value_3 + value_2;
    result = 0;
    if (AT(uint8, value_4, 48) == 4)
        return value_5;
    return result;
}

// Probably: returns a game data object of an entity when enabled.
int64 get_entity_fragment_data(int64 arg_1) {
    int64 value_1, value_2;

    value_1 = 0;
    if ((uint32)is_online_feature_enabled(3)) {
        if (is_live_vehicle_pointer(arg_1, 0)) {
            value_2 = game_A9CB50(AT(uint32, arg_1, 156));
            value_1 = 0;
            if ((uint32)is_valid_pointer(value_2))
                return value_2;
        }
    }
    return value_1;
}

// Unpacks two whole-number floats of an event into a word.
uint64 unpack_event_values(int64 arg_1) {
    float amount_1, amount_2;

    amount_1 = AT(float, arg_1, 32);
    if ((uint32)((long (*)())is_whole_number_float)() && (amount_2 = AT(float, arg_1, 36), (uint32)((long (*)())is_whole_number_float)()))
        return ((uint64)AS_UINT32((float)(uint8)(int64)amount_2 / 50.0) << 32) | (uint32)(int64)amount_1 |
               ((int64)amount_2 << 8) & 0xFF000000;
    else
        return 0;
}

// Returns the distance from a point to an upright body shape.
float get_capsule_distance(int64 text, int64 text_2) {
    Vec128 vector_1, vector_2, vector_3;
    float amount_1;

    vector_1 = (Vec128)AT(uint32, text, 8);
    vector_2 = (Vec128)AT(uint32, text_2, 8);
    vector_3 = vector_1;
    vector_3.m128_f32[0] = vector_1.m128_f32[0] + -0.94999999;
    vector_1.m128_i32[0] = minf(vector_1.m128_f32[0] + 0.75, vector_2.m128_f32[0]);
    amount_1 = v_blendvps(vector_1, vector_3, v_cmpltss(vector_2, vector_3)).m128_f32[0] - vector_2.m128_f32[0];
    return maxf(
        sqrtf((float)(amount_1 * amount_1) +
              (float)((float)((float)(*(float *)text - *(float *)text_2) * (float)(*(float *)text - *(float *)text_2)) +
                      (float)((float)(AT(float, text, 4) - AT(float, text_2, 4)) * (float)(AT(float, text, 4) - AT(float, text_2, 4))))) +
            -0.25,
        0.0);
}

extern Vec256 ymmword_2E6340;

// Checks whether an entity is the local one, a protected one or matches a record.
int64 is_entity_ours_to_touch(int64 vehicle, int64 arg_1) {
    uint32 value_1;

    value_1 = 1;
    if (!(uint32)is_same_or_related_entity(vehicle, arg_1) && vehicle != get_entity_from_handle(&current_vehicle_handle) &&
        vehicle != get_entity_from_handle(&previous_vehicle_handle)) {
        value_1 = 0;
        if (vehicle == *(uint64 *)&ymmword_2E6340.m256_f32[4])
            return (uint32)get_entity_sync_value(vehicle) == LOW32(ymmword_2E6340.m256_f32[6]);
    }
    return value_1;
}

// Returns true when two entities are equal or a helper relates them.
int64 is_same_or_related_entity(int64 vehicle, int64 arg_1) {
    if (vehicle == arg_1)
        return 1;
    else
        return is_entity_in_exempt_list(vehicle);
}

// Normalises a vector and packs it into three 16-bit values.
int64 pack_direction_int16(float *pointer_1, int64 arg_1) {
    int64 result, value_1;
    float amount_1;
    Vec128 vector_1, vector_2;

    result = 0;
    amount_1 =
        sqrtf((float)(pointer_1[2] * pointer_1[2]) + (float)((float)(*pointer_1 * *pointer_1) + (float)(pointer_1[1] * pointer_1[1])));
    if (amount_1 > 0.001 && amount_1 < 1000000.0) {
        value_1 = 0;
        result = 1;
        vector_1.m128_i32[0] = -1090519040;
        vector_1.m128_i32[1] = -1090519040;
        vector_1.m128_i32[2] = -1090519040;
        vector_1.m128_i32[3] = -1090519040;
        vector_2.m128_i32[0] = 1056964608;
        vector_2.m128_i32[1] = 1056964608;
        vector_2.m128_i32[2] = 1056964608;
        vector_2.m128_i32[3] = 1056964608;
        while (value_1 != 3) {
            *(uint16 *)(arg_1 + 2 * value_1) =
                (int)(float)((float)((float)(pointer_1[value_1] / amount_1) * 32767.0) +
                             v_blendvps(vector_2, vector_1, v_cmpltss((Vec128)LOW32(pointer_1[value_1]), (Vec128)0LL)).m128_f32[0]);
            ++value_1;
        }
    }
    return result;
}

// Looks up a key in an 8-entry table, adding it with value 1.0.
uint32 *get_or_add_scale_entry(int arg_1) {
    int64 value_1, value_2;
    bool value_3;
    int value_4, value_5;
    uint32 *result;

    value_1 = online_scale_table + 12;
    value_2 = 8;
    while (value_2-- != 0) {
        result = (uint32 *)(value_1 + 8);
        value_3 = AT(uint32, value_1, 4) == arg_1;
        value_1 += 8;
        if (value_3)
            return result;
    }
    value_4 = AT(uint32, online_scale_table, 80);
    value_5 = value_4 + 1;
    result = (uint32 *)(online_scale_table + 8LL * (value_4 & 7) + 20);
    AT(uint32, online_scale_table, 80) = value_5;
    *(result - 1) = arg_1;
    *result = 1065353216;
    return result;
}

// Scales a float by 100 to 16 bits, with 0xFFFF for out of range.
int64 quantize_time_to_u16(float amount_1) {
    int64 result;

    result = (uint32)(int)(float)(amount_1 * 100.0);
    if (amount_1 >= 600.0)
        result = 0xFFFF;
    if (amount_1 < 0.0)
        return 0xFFFF;
    return result;
}

// Checks whether the value at offset 196 is 6 or 10.
int64 is_state_six_or_ten(int64 pool_object) {
    return ((AT(uint32, pool_object, 196) - 6) & 0xFFFFFFFB) == 0;
}

// Returns the velocity cached for an entity within 150 frames.
int64 get_recent_entity_velocity(int64 vehicle, int64 text, int arg_1) {
    int64 result, i;

    result = text;
    for (i = 0; i != 384; i += 24) {
        if (*(uint64 *)(online_hit_table + i + 7776) == vehicle && (uint32)(arg_1 - *(uint32 *)(online_hit_table + i + 7796)) < 0x96)
            return online_hit_table + i + 7784;
    }
    return result;
}

// Scales a velocity by 100 into 16-bit values with limits.
int64 pack_velocity_int16(int64 arg_1, int64 arg_2) {
    int64 result;
    float amount_1;
    int value_1;

    for (result = 0; result != 3; ++result) {
        amount_1 = *(float *)(arg_1 + 4 * result);
        LOW16(value_1) = -30000;
        if (amount_1 >= -300.0) {
            LOW16(value_1) = 30000;
            if (amount_1 <= 300.0)
                value_1 = (int)(float)(amount_1 * 100.0);
        }
        *(uint16 *)(arg_2 + 2 * result) = value_1;
    }
    return result;
}

// Checks a point is within a radius of a stored player record.
int64 is_point_near_body_record(int64 arg_1, char arg_2, int64 text, float amount_1) {
    int64 value_1, value_2, i;
    int64 result;
    double amount_2, amount_3, amount_4;
    double *pointer_1;

    value_1 = AT(uint64, arg_1, 152);
    result = 0;
    if (value_1) {
        pointer_1 = (double *)(value_1 + 56);
        value_2 = 32;
        while (value_2-- != 0) {
            if (*((uint8 *)pointer_1 - 40) == arg_2 && *((uint8 *)pointer_1 - 39)) {
                amount_2 = 0.0;
                for (i = 0; i != 3; ++i) {
                    amount_3 = *(float *)(text + 4 * i);
                    amount_4 = *pointer_1++;
                    amount_2 = (amount_4 - amount_3) * (amount_4 - amount_3) + amount_2;
                }
                return amount_1 * amount_1 >= amount_2;
            }
            pointer_1 += 21;
        }
    }
    return result;
}

// Checks a group hash is valid and not already taken.
int64 is_group_hash_unused(int arg_1, int64 arg_2, int arg_3) {
    int64 result, value_1, value_2;

    result = 0;
    if (arg_1 != -1533126372 && arg_1 && arg_1 != 1862763509) {
        value_1 = arg_3 & (uint32) ~(arg_3 >> 31);
        value_2 = 0;
        result = 1;
        while (value_1 != value_2) {
            if (*(uint32 *)(arg_2 + 4 * value_2++) == arg_1)
                return 0;
        }
    }
    return result;
}

// Rebuilds a full time from its low 16 bits.
int64 expand_short_timestamp(int16 arg_1, int64 arg_2, int64 monotonic_time_us) {
    int projectile_time_ms;

    projectile_time_ms = get_projectile_time_ms(monotonic_time_us, arg_2);
    return (uint32)(projectile_time_ms - (int16)(projectile_time_ms - arg_1));
}

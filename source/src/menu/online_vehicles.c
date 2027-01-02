// ============================================================================
//  Online Vehicles
//  Keeping vehicles in step online: copies, state packets, driving, damage
//  and mods.
//
//  In this file:
//    Updating Copies                              13
//    Finding Copies                               15
//    Creating Copies                              10
//    Removing Copies                              16
//    Driving And Motion                           13
//    State Packets                                25
//    Damage And Glass                             18
//    Mods And Lights                              16
//    Vehicle Checks                               15
// ============================================================================

#include "functions.h"

// ============================================================================
//  Updating Copies
// ============================================================================

// Updates which of 32 bits are claimed for a vehicle and remembers the handle.
int64 update_shared_control_bits(uint64 *pointer_1, int64 arg_1, int arg_2) {
    int64 entity_component_checked, current_online_control_state, value_5, value_6, result;
    int value_1, value_2, value_3, value_4, value_7;
    int128 *tracked_entity_slot;

    if (arg_2)
        entity_component_checked = get_entity_component_checked(GAME_CODE_5421A0, arg_1);
    else
        entity_component_checked = 0;
    current_online_control_state = online_control_state;
    value_1 = ~AT(uint32, online_control_state, 5664);
    if (entity_component_checked)
        value_1 &= ~AT(uint32, entity_component_checked, 1552);
    value_2 = arg_2 & value_1;
    value_3 = AT(uint32, online_control_state, 5664) & ~arg_2;
    value_4 = value_3 | value_2;
    if (value_3 | value_2) {
        value_5 = 0;
        value_7 = value_3;
        while (value_5 != 32) {
            if (_bittest(&value_4, value_5)) {
                value_6 = NATIVE_SET_PED_MELEE_ACTION_DISABLE_FLAG;
                tracked_entity_slot = (int128 *)(online_control_state + 5672);
                if ((value_2 & (1 << value_5)) != 0)
                    tracked_entity_slot = (int128 *)pointer_1;
                else
                    value_6 = NATIVE_CLEAR_PED_MELEE_ACTION_DISABLE_FLAG;
                call_native_int(value_6, tracked_entity_slot, 3, value_5, 0, 0);
            }
            ++value_5;
        }
        current_online_control_state = online_control_state;
        value_3 = value_7;
    }
    if (value_2) {
        AT(uint64, current_online_control_state, 5672) = *pointer_1;
        AT(uint64, current_online_control_state, 5680) = pointer_1[1];
    }
    result = (AT(uint32, current_online_control_state, 5664) | value_2) & (uint32)~value_3;
    AT(uint32, current_online_control_state, 5664) = result;
    return result;
}

// Probably: sets one hashed float parameter on a vehicle component.
int64 set_vehicle_named_parameter(int64 vehicle_audio_component, uint32 arg_1, float amount_1) {
    game_401050(GAME_EAB6F10);
    game_A48CD0(vehicle_audio_component, (uint64)arg_1 << 32, 0, 0x20000, AS_DOUBLE((uint64)LOW32(amount_1)));
    return game_401000(GAME_EAB6F10);
}

// Probably: toggles a script state on a remote vehicle copy only when it changes.
uint8 set_vehicle_hidden_state(int64 car_copy, int arg_1) {
    uint8 result, value_1;

    if (!arg_1)
        leave_remote_seat_state(car_copy);
    result = (uint32)is_remote_entity_still_ours((int64 *)car_copy) != 0;
    value_1 = result & (arg_1 != 0);
    if ((result & (AT(uint8, car_copy, 96) != value_1)) == 1)
        result = call_native_int(NATIVE_SET_VEHICLE_INDIVIDUAL_DOORS_LOCKED, (int128 *)(car_copy + 8), 4, 0, 1 - ((arg_1 == 0) - 1LL), 0);
    AT(uint8, car_copy, 96) = value_1;
    return result;
}

// Restores invincibility and collision on a borrowed entity and clears its record.
int64 restore_borrowed_entity_flags(int64 *pointer_1) {
    int64 value_1, result;
    uint32 buffer_1[5];

    value_1 = *pointer_1;
    if (value_1) {
        result = is_live_vehicle_pointer(value_1, buffer_1);
        if ((uint32)result) {
            result = buffer_1[0];
            if (buffer_1[0] == *((uint32 *)pointer_1 + 8)) {
                set_copy_invincible((int64)(pointer_1 + 1), 0);
                result = set_copy_protection_flags((int64)(pointer_1 + 1), 0);
            }
        }
    }
    pointer_1[4] = 0;
    *(uint128 *)pointer_1 = 0u;
    *((uint128 *)pointer_1 + 1) = 0u;
    return result;
}

// Sets invincibility on an entity.
int64 set_copy_invincible(int64 tracked_entity_slot, uint32 arg_1) {
    return call_native_int(NATIVE_SET_ENTITY_INVINCIBLE, (int128 *)tracked_entity_slot, 3, arg_1, 0, 0);
}

// Sets two protection flags on an entity.
int64 set_copy_protection_flags(int64 text, uint32 arg_1) {
    call_native_int(NATIVE_SET_DISABLE_VEHICLE_ENGINE_FIRES, (int128 *)text, 3, arg_1, 0, 0);
    return call_native_int(NATIVE_SET_DISABLE_VEHICLE_PETROL_TANK_FIRES, (int128 *)text, 3, arg_1, 0, 0);
}

// Sets a vehicle record's state and owner and mirrors it in the index.
int64 set_vehicle_copy_state(int64 arg_1, int arg_2, int arg_3) {
    int value_1;
    int64 result;

    AT(uint8, arg_1, 270) = arg_2;
    AT(uint16, arg_1, 268) = arg_3;
    value_1 = arg_3 | (arg_2 << 16);
    if (!arg_2)
        value_1 = 0;
    result = (arg_1 - world_copy_table - 108160) / 76;
    *(uint32 *)(world_copy_table + result + 186816) = value_1;
    return result;
}

// Drops vehicle copies that moved or changed model compared with an update.
int64 handle_vehicle_copy_update(uint16 *pointer_1) {
    uint32 value_1;
    int64 vehicle_copy, vehicle_copy_2, result;
    int value_2, value_3, value_4;

    value_1 = *pointer_1;
    vehicle_copy = find_vehicle_copy_by_id(value_1, 1u);
    vehicle_copy_2 = find_vehicle_copy_by_id(value_1, 2u);
    if (value_1 <= 0xEFFF) {
        if (vehicle_copy &&
            did_copy_move_too_far(vehicle_copy + 200, pointer_1, AT(uint32, world_copy_table, 376748) - AT(uint32, vehicle_copy, 264)))
            goto LABEL_15;
        if (vehicle_copy_2 &&
            did_copy_move_too_far(vehicle_copy_2 + 200, pointer_1, AT(uint32, world_copy_table, 376748) - AT(uint32, vehicle_copy_2, 264)))
            goto LABEL_14;
    }
    value_2 = vehicle_copy ? AT(uint32, vehicle_copy, 60) : 0;
    value_3 = *((uint32 *)pointer_1 + 1);
    if ((uint32)did_copy_model_change(value_2, vehicle_copy != 0, value_3) ||
        (!vehicle_copy_2 ? (value_4 = 0) : (value_4 = AT(uint32, vehicle_copy_2, 60)),
         result = did_copy_model_change(value_4, vehicle_copy_2 != 0, value_3), (uint32)result)) {
    LABEL_14:
        if (!vehicle_copy) {
        LABEL_16:
            if (vehicle_copy_2) {
                drop_shared_vehicle_copy(vehicle_copy_2);
                result = world_copy_table;
                ++*(uint32 *)((char *)0xA3F98LL + world_copy_table);
            } else {
                result = world_copy_table;
            }
            ++AT(uint32, result, 671656);
            return result;
        }
    LABEL_15:
        drop_shared_vehicle_copy(vehicle_copy);
        ++AT(uint32, world_copy_table, 671620);
        goto LABEL_16;
    }
    return result;
}

// Tells whether car syncing is set up and enabled.
int64 is_car_sync_enabled(void) {
    if (synced_vehicle_table)
        return is_online_feature_enabled(3);
    else
        return 0;
}

extern Vec256 ymmword_2EAB00;
extern Vec256 ymmword_2EAB20;
extern Vec256 ymmword_2EAAA0;
extern Vec256 ymmword_2EAB50;
extern Vec256 ymmword_2EAB70;
extern Vec256 ymmword_2EAB90;
extern Vec256 ymmword_2EAAC0;
extern Vec256 ymmword_2EAAE0;
extern Vec256 ymmword_2D7EB8;

// Creates, moves and removes the copies of other players' vehicles.
uint64 update_remote_vehicle_copies(int64 arg_1, int64 arg_2, uint32 session_time_us) {
    int64 i, value_1, current_synced_vehicle_table, value_3, value_4, value_6, car_copy, value_7, value_10, k, value_13, value_14, value_16,
        catalog_weapon_hash_2;
    int64 catalog_weapon_hash_3, session_time_us_2, m, n, value_20, ii, jj, kk, entity_extension, entity_extension_2, mm, value_24,
        value_26, value_27;
    int64 value_28, value_29, value_30, text, text_2, value_34, value_35;
    int value_2, catalog_weapon_hash, value_11, is_vehicle_engine_state_on_2, value_22, value_23, value_25, value_31;
    int128 distance_3d_world, wide_1, wide_2, wide_3;
    uint64 value_5, result, value_17, value_32;
    int16 value_8;
    bool value_9;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, distance_3d_world_2, amount_7, amount_8, amount_9, amount_10,
        amount_11, amount_12, amount_13;
    float amount_14, amount_15, amount_16, distance_3d_world_3, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23,
        amount_24, amount_25, distance_3d_world_4;
    char value_12, value_18, value_19;
    Vec128 vector_1, vector_2, vector_3, normalize_vector4_2, vector_5, normalize_vector4_4;
    uint32 value_15, session_time_us_3, session_time_us_4;
    uint16 value_21;
    Vec256 vector_4;
    int32 value_33;
    int64 *pointer_1;
    uint16 *j;
    int64 *entity;
    Vec128 *pointer_2;
    float buffer_1[4];
    float buffer_2[3];
    float buffer_3[3];
    uint32 buffer_4[2];
    float normalize_vector4_3[3];

    session_time_us_4 = session_time_us;
    value_34 = arg_2;
    for (i = 0; i != 12; ++i) {
        value_1 = 0;
        pointer_1 = (int64 *)((char *)&remote_entity_slots + 280 * i + 1344);
        value_2 = 0;
        while (39LL * AT(uint8, arg_1, 1) != value_1) {
            if (*(uint16 *)(arg_1 + value_1 + 6) == *((uint16 *)&remote_entity_slots + 140 * i + 772))
                value_2 |= *(uint32 *)(arg_1 + value_1 + 8) == *(uint32 *)((char *)&remote_entity_slots + 280 * i + 1546);
            value_1 += 39;
        }
        if (*((uint16 *)&remote_entity_slots + 140 * i + 772) && (!value_2 || *((uint8 *)&remote_entity_slots + 280 * i + 1617))) {
            if (!*((uint8 *)&remote_entity_slots + 280 * i + 1416)) {
                if (!*((uint8 *)&remote_entity_slots + 280 * i + 1612))
                    goto LABEL_20;
                catalog_weapon_hash = find_catalog_weapon_hash(*(uint32 *)((char *)&remote_entity_slots + 280 * i + 1546));
                release_model_by_hash(catalog_weapon_hash);
                if (!*((uint8 *)&remote_entity_slots + 280 * i + 1416))
                    goto LABEL_20;
            }
            if (*((uint8 *)&remote_entity_slots + 280 * i + 1616) ||
                !(uint32)is_remote_entity_still_ours((int64 *)&remote_entity_slots + 35 * i + 168))
                goto LABEL_20;
            if (!*((uint8 *)&remote_entity_slots + 280 * i + 1617))
                set_wreck_frozen_state((int64)&remote_entity_slots + 280 * i + 1352, 0);
            current_synced_vehicle_table = synced_vehicle_table;
            *((uint8 *)&remote_entity_slots + 280 * i + 1617) = 1;
            if (AT(uint64, current_synced_vehicle_table, 19168) - *((uint64 *)&remote_entity_slots + 35 * i + 171) >= 0x1388u) {
                delete_remote_vehicle_copy(*pointer_1, 1);
            LABEL_20:
                value_3 = value_34;
                *((uint8 *)&remote_entity_slots + 280 * i + 1416) = 0;
                publish_vehicle_copy_id((uint8 *)&remote_entity_slots + 280 * i + 1344, value_3);
                memset(pointer_1, 0, 0x118u);
                continue;
            }
        }
    }
    value_4 = arg_1 + 24;
    LOW32(distance_3d_world) = 0x80000000;
    DWORD1(distance_3d_world) = 0x80000000;
    DWORD2(distance_3d_world) = 0x80000000;
    HIGH32(distance_3d_world) = 0x80000000;
    value_5 = 0;
    wide_3 = distance_3d_world;
    while (1) {
        result = AT(uint8, arg_1, 1);
        if (value_5 >= result)
            return result;
        value_6 = 12;
        car_copy = 0;
        value_7 = arg_1 + 6 + 39 * value_5;
        for (j = &online_vehicles_data_2d49b8; value_6-- != 0; j += 140) {
            value_8 = j[100];
            if (value_8 == *(uint16 *)(arg_1 + 6 + 39 * value_5)) {
                car_copy = (int64)j;
                goto LABEL_35;
            }
            value_9 = value_8 == 0;
            value_10 = 0;
            if (value_9)
                value_10 = (int64)j;
            if (!car_copy)
                car_copy = value_10;
        }
        if (!car_copy)
            goto LABEL_107;
    LABEL_35:
        if (!AT(uint8, car_copy, 273)) {
            if (AT(uint16, car_copy, 200)) {
                if (AT(uint32, car_copy, 202) != *(uint32 *)(arg_1 + 39 * value_5 + 8))
                    goto LABEL_107;
                value_11 = AT(uint32, arg_1, 2) - AT(uint32, car_copy, 240);
                if (value_11) {
                    vector_5.m128_f32[0] = (float)value_11 * 0.001;
                    predict_vehicle_copy_position(car_copy, session_time_us_4, &normalize_vector4_2);
                    amount_1 = vector_5.m128_f32[0];
                    value_12 = v_cmpltss((Vec128)0x3DCCCCCDu, (Vec128)vector_5.m128_u32[0]).m128_u8[0] &
                               v_cmpltss((Vec128)vector_5.m128_u32[0], (Vec128)0x40400000u).m128_u8[0];
                    vector_1 = AS(Vec128, 0u);
                    for (k = 64; k != 67; ++k) {
                        amount_2 = 0.0;
                        if ((value_12 & 1) != 0)
                            amount_2 =
                                (float)((float)(*(int16 *)(value_4 + 2 * k - 128) - *(int16 *)(car_copy + 2 * k + 90)) * 0.0099999998) /
                                amount_1;
                        *(float *)(car_copy + 4 * k) = amount_2;
                        vector_1.m128_f32[0] = (float)(amount_2 * amount_2) + vector_1.m128_f32[0];
                    }
                    value_17 = 0;
                    value_18 = v_cmpltss((Vec128)0x3F800000u, vector_1).m128_u8[0] & v_cmpltss(vector_1, (Vec128)0x44610000u).m128_u8[0];
                    while (!(value_18 & 1 | (value_17 >= 3)))
                        *(uint32 *)(car_copy + 4 * value_17++ + 256) = 0;
                    session_time_us_2 = session_time_us_4;
                    AT(uint64, car_copy, 231) = AT(uint64, value_7, 31);
                    wide_2 = AT(uint128, value_7, 16);
                    AT(uint128, car_copy, 200) = *(uint128 *)value_7;
                    AT(uint128, car_copy, 216) = wide_2;
                    AT(uint32, car_copy, 240) = AT(uint32, arg_1, 2);
                    predict_vehicle_copy_position(car_copy, session_time_us_2, &normalize_vector4_4);
                    *(float *)&distance_3d_world = get_distance_3d_world(normalize_vector4_2.m128_f32, normalize_vector4_4.m128_f32);
                    for (m = 0; m != 3; ++m) {
                        amount_6 = 0.0;
                        if (*(float *)&distance_3d_world <= 200.0)
                            amount_6 = (float)(*(float *)(car_copy + 4 * m + 244) + normalize_vector4_2.m128_f32[m]) -
                                       normalize_vector4_4.m128_f32[m];
                        *(float *)(car_copy + 4 * m + 244) = amount_6;
                    }
                }
            } else {
                AT(uint64, car_copy, 231) = AT(uint64, value_7, 31);
                wide_1 = AT(uint128, value_7, 16);
                distance_3d_world = *(uint128 *)value_7;
                AT(uint128, car_copy, 200) = *(uint128 *)value_7;
                AT(uint128, car_copy, 216) = wide_1;
                AT(uint32, car_copy, 240) = AT(uint32, arg_1, 2);
            }
            if (!AT(uint8, car_copy, 72))
                goto LABEL_61;
            if (!(uint32)is_remote_entity_still_ours((int64 *)car_copy)) {
                value_13 = value_34;
                AT(uint8, car_copy, 272) = 0;
                AT(uint16, car_copy, 269) = 0;
                AT(uint8, car_copy, 72) = 0;
                publish_vehicle_copy_id((uint8 *)car_copy, value_13);
                ++online_vehicles_int_2cee88;
            }
            if (AT(uint8, car_copy, 72)) {
                entity = *(int64 **)car_copy;
                value_14 = *(uint64 *)car_copy;
                value_32 = v_cvtpd2ps(AT(Vec128, value_34, 72)).m128_u64[0];
                amount_3 = AT(double, value_34, 88);
                text = 0;
                amount_20 = amount_3;
                *(float *)&distance_3d_world = (float)AT(uint32, value_34, 16) * 0.001;
                vector_5.m128_f32[0] = *(float *)&distance_3d_world;
                LOW32(amount_4) = is_vehicle_with_physics(value_14);
                if (!AT(uint8, car_copy, 272) && !AT(uint8, car_copy, 271)) {
                    amount_5 = amount_4;
                    if (entity == *(int64 **)(value_34 + 112)) {
                        AT(uint8, car_copy, 272) = 1;
                        goto LABEL_107;
                    }
                    if (amount_4 == 0.0) {
                        if (AT(uint64, synced_vehicle_table, 19168) - AT(uint64, car_copy, 24) < 0x1F4u)
                            goto LABEL_107;
                    } else {
                        if (!AT(uint8, car_copy, 269)) {
                            AT(uint8, car_copy, 269) = 1;
                            AT(uint8, car_copy, 274) = 2;
                            distance_3d_world_4 = amount_4;
                            set_copy_invincible(car_copy + 8, 1u);
                            set_copy_protection_flags(car_copy + 8, 1u);
                            call_native_int(NATIVE_SET_VEHICLE_ENGINE_ON, (int128 *)(car_copy + 8), 5, 1, 1, 0);
                            amount_5 = distance_3d_world_4;
                        }
                        value_15 = AT(uint8, car_copy, 238);
                        if ((value_15 & 1) != 0) {
                            AT(uint8, car_copy, 271) = 1;
                            normalize_vector4_2 = AT(Vec128, car_copy, 8);
                            LOW32(distance_3d_world) = 1;
                            *(uint128 *)vector_4.m256_f32 = 1u;
                            *(uint128 *)&vector_4.m256_f32[4] = 0u;
                            set_copy_invincible(car_copy + 8, 0);
                            call_native_no_result_buffer(NATIVE_EXPLODE_VEHICLE, &normalize_vector4_2, 6);
                            goto LABEL_107;
                        }
                        value_16 = (value_15 >> 1) & 1;
                        if (AT(uint8, car_copy, 274) != (uint8)value_16) {
                            LOW8(amount_25) = AT(uint8, car_copy, 274);
                            value_35 = value_16;
                            distance_3d_world_4 = amount_5;
                            if (get_entity_extension(entity, 0x1Au)) {
                                is_vehicle_engine_state_on_2 = is_vehicle_engine_state_on(entity, car_copy + 8);
                                if (is_vehicle_engine_state_on_2 != (uint32)value_35)
                                    call_native_int(NATIVE_CONTROL_LANDING_GEAR, (int128 *)(car_copy + 8), 3,
                                                    (uint32)value_35 + 2 * (LOW8(amount_25) == 2), 0, 0);
                            }
                            amount_5 = distance_3d_world_4;
                            AT(uint8, car_copy, 274) = (AT(uint8, car_copy, 238) & 2) != 0;
                        }
                    }
                    distance_3d_world_4 = amount_5;
                    *(float *)&value_35 = 0.5 / (float)(vector_5.m128_f32[0] + 0.5);
                    vector_2 = (Vec128)0x3E19999Au;
                    vector_2.m128_f32[0] = 0.15000001 / (float)(vector_5.m128_f32[0] + 0.15000001);
                    vector_5 = vector_2;
                    predict_vehicle_copy_position(car_copy, session_time_us_4, normalize_vector4_3);
                    predict_vehicle_copy_rotation(car_copy, session_time_us_4, &normalize_vector4_4);
                    value_33 = vector_2.m128_i32[0];
                    get_entity_coords_3d(entity, buffer_2);
                    convert_axes_to_quaternion(entity + 8, entity + 10, entity + 12, buffer_1);
                    vector_3 = AS(Vec128, 0u);
                    for (n = 0; n != 4; ++n)
                        vector_3.m128_f32[0] = (float)(buffer_1[n] * normalize_vector4_4.m128_f32[n]) + vector_3.m128_f32[0];
                    value_19 = AT(uint8, car_copy, 270);
                    distance_3d_world_2 = distance_3d_world_4;
                    value_20 = 0;
                    amount_7 = 1.0 - vector_5.m128_f32[0];
                    LOW32(distance_3d_world) = 0;
                    LOW32(amount_8) =
                        v_blendvps(vector_5, (Vec128)(*(uint128 *)&vector_5 ^ wide_3), v_cmpltss(vector_3, (Vec128)0)).m128_u32[0];
                    while (value_20 != 4) {
                        amount_9 = normalize_vector4_4.m128_f32[value_20];
                        if (value_19)
                            amount_9 = (float)(amount_7 * amount_9) + (float)(amount_8 * buffer_1[value_20]);
                        normalize_vector4_4.m128_f32[value_20] = amount_9;
                        *(float *)&distance_3d_world = (float)(amount_9 * amount_9) + *(float *)&distance_3d_world;
                        ++value_20;
                    }
                    amount_10 = *(float *)&value_35;
                    if (*(float *)&distance_3d_world > 0.0099999998) {
                        amount_11 = sqrtf(*(float *)&distance_3d_world);
                        *(float *)&distance_3d_world = amount_11;
                        for (ii = 0; ii != 4; ++ii)
                            normalize_vector4_4.m128_f32[ii] = normalize_vector4_4.m128_f32[ii] / amount_11;
                    }
                    for (jj = 0; jj != 3; ++jj) {
                        amount_12 = (float)*(int16 *)(car_copy + jj * 2 + 218) * 0.0099999998;
                        *(float *)&buffer_4[jj] = amount_12;
                        amount_13 = amount_10 * *(float *)(car_copy + 1 * jj + 244);
                        *(float *)(car_copy + 1 * jj + 244) = amount_13;
                        amount_14 = amount_13 + normalize_vector4_3[jj];
                        *(float *)&distance_3d_world = amount_12 - (float)(amount_13 + amount_13);
                        *(uint32 *)((char *)&text_2 + 1 * jj) = distance_3d_world;
                        normalize_vector4_3[jj] = amount_14;
                    }
                    if (distance_3d_world_2 == 0.0 ||
                        (vector_5 = vector_3, distance_3d_world_4 = get_distance_3d_world(normalize_vector4_3, buffer_2),
                         *(float *)&distance_3d_world =
                             (float)(get_distance_3d_world(normalize_vector4_3, (float *)&value_32) * 0.00050000002) + 0.050000001,
                         distance_3d_world_4 > *(float *)&distance_3d_world) ||
                        (LOW32(distance_3d_world) = vector_5.m128_i32[0] & 0x7FFFFFFF,
                         AS_FLOAT(vector_5.m128_i32[0] & 0x7FFFFFFF) <= 0.99999797)) {
                        if (!is_automobile_entity(entity))
                            goto LABEL_107;
                        build_world_matrix(entity, normalize_vector4_3, (uint64 *)&normalize_vector4_4, &normalize_vector4_2);
                        pointer_2 = &normalize_vector4_2;
                    } else {
                        for (kk = 0; kk != 3; ++kk) {
                            *(float *)&distance_3d_world =
                                (float)(2.0 * (float)(normalize_vector4_3[kk] - buffer_2[kk])) + *((float *)&text_2 + kk);
                            *((uint32 *)&text_2 + kk) = distance_3d_world;
                        }
                        pointer_2 = 0;
                    }
                    apply_vehicle_transform_and_speed(entity, (int128 *)(car_copy + 8), pointer_2, &text_2, &text);
                    if (!AT(uint8, car_copy, 270)) {
                        entity_extension = get_entity_extension(entity, 0x2Fu);
                        if (entity_extension) {
                            value_21 = AT(uint16, car_copy, 236);
                            entity_extension_2 = entity_extension;
                            value_22 = AT(uint32, car_copy, 240);
                            for (mm = 0; mm != 3; ++mm)
                                buffer_3[mm] =
                                    (float)(0.25 * (float)*(int16 *)(car_copy + 2 * mm + 230)) + *(float *)(car_copy + 4 * mm + 206);
                            session_time_us_3 = session_time_us_4;
                            AT(uint8, car_copy, 270) = 1;
                            *(float *)&distance_3d_world = (float)value_21;
                            value_23 = session_time_us_3 - value_22;
                            if (value_21) {
                                vector_5.m128_f32[0] =
                                    (float)(*(float *)&distance_3d_world * 0.0099999998) + (float)((float)value_23 * 0.001);
                                amount_22 = *(float *)buffer_4;
                                amount_24 = *(float *)&buffer_4[1];
                                amount_15 = amount_21;
                                amount_23 = amount_21;
                                get_heading_from_quaternion(normalize_vector4_4.m128_f32);
                                *(float *)&value_35 = amount_15;
                                amount_25 = (*(uint64 *)GAME_EB99610);
                                distance_3d_world_4 = AT(float, entity_extension_2, 1044);
                                *(float *)&distance_3d_world = get_distance_3d_world(normalize_vector4_3, buffer_3);
                                amount_16 = vector_5.m128_f32[0];
                                distance_3d_world_3 = distance_3d_world_4;
                                if (vector_5.m128_f32[0] > 0.1 && distance_3d_world_4 > 1.0 && *(float *)&distance_3d_world > 1.0 &&
                                    (float)(vector_5.m128_f32[0] * 330.0) > *(float *)&distance_3d_world) {
                                    amount_17 = sqrtf((float)(amount_23 * amount_23) +
                                                      (float)((float)(amount_22 * amount_22) + (float)(amount_24 * amount_24)));
                                    value_24 = (uint32)(int64)(float)(*(float *)&distance_3d_world / distance_3d_world_4) + 2;
                                    value_25 = value_35;
                                    amount_18 = amount_25;
                                    if ((uint32)value_24 >= 0x20)
                                        value_24 = 32;
                                    value_26 = 0;
                                    value_27 = entity_extension_2 + 16;
                                    value_28 = entity_extension_2 + 16;
                                    while (value_26 != value_24) {
                                        value_29 = 0;
                                        value_30 = 32 * value_26;
                                        amount_19 = minf((float)(distance_3d_world_3 * (float)(uint32)(value_24 + ~(uint32)value_26)) /
                                                             *(float *)&distance_3d_world,
                                                         1.0);
                                        while (value_29 != 3) {
                                            *(float *)(value_28 + 4 * value_29) =
                                                (float)(amount_19 * (float)(buffer_3[value_29] - normalize_vector4_3[value_29])) +
                                                normalize_vector4_3[value_29];
                                            ++value_29;
                                        }
                                        value_31 = value_26++;
                                        value_28 += 32;
                                        *(float *)(value_27 + value_30 + 12) = amount_18 - (float)(amount_16 * amount_19);
                                        *(uint32 *)(value_27 + value_30 + 16) = value_31 << 16;
                                        *(float *)(value_27 + value_30 + 20) = amount_17;
                                        *(uint32 *)(value_27 + value_30 + 24) = value_25;
                                        *(uint32 *)(value_27 + value_30 + 28) = 0;
                                    }
                                    AT(uint32, entity_extension_2, 1048) = value_24;
                                    AT(uint32, entity_extension_2, 1040) = value_24;
                                }
                            }
                        }
                    }
                }
            } else {
            LABEL_61:
                catalog_weapon_hash_2 = find_catalog_weapon_hash(AT(uint32, car_copy, 202));
                if (catalog_weapon_hash_2 && (AT(uint8, car_copy, 238) & 1) == 0) {
                    catalog_weapon_hash_3 = catalog_weapon_hash_2;
                    if ((uint32)has_model_loaded(catalog_weapon_hash_2)) {
                        if (!BYTE2(ymmword_2D7EB8.m256_f32[6])) {
                            if ((uint32)has_vehicle_budget_room(88)) {
                                predict_vehicle_copy_position(car_copy, session_time_us_4, &normalize_vector4_4);
                                predict_vehicle_copy_rotation(car_copy, session_time_us_4, &normalize_vector4_2);
                                get_heading_from_quaternion(normalize_vector4_2.m128_f32);
                                vehicle_query_result = 0;
                                *(uint128 *)ymmword_2EAAA0.m256_f32 = 0u;
                                *(uint128 *)&ymmword_2EAAA0.m256_f32[4] = 0u;
                                *(uint128 *)ymmword_2EAB20.m256_f32 = 0u;
                                *(uint128 *)ymmword_2EAAC0.m256_f32 = 0u;
                                *(uint128 *)&ymmword_2EAAC0.m256_f32[4] = 0u;
                                *(uint128 *)ymmword_2EAAE0.m256_f32 = 0u;
                                *(uint128 *)&ymmword_2EAAE0.m256_f32[4] = 0u;
                                *(uint128 *)ymmword_2EAB00.m256_f32 = 0u;
                                *(uint128 *)&ymmword_2EAB00.m256_f32[4] = 0u;
                                *(uint128 *)&ymmword_2EAB20.m256_f32[4] = 0u;
                                data_2eab40 = 0u;
                                *(uint64 *)ymmword_2EAAA0.m256_f32 = catalog_weapon_hash_3;
                                ymmword_2EAAA0.m256_f32[7] = NAN;
                                *(uint128 *)ymmword_2EAB50.m256_f32 = 0u;
                                *(uint128 *)&ymmword_2EAB50.m256_f32[4] = 0u;
                                *(uint128 *)ymmword_2EAB70.m256_f32 = 0u;
                                *(uint128 *)&ymmword_2EAB70.m256_f32[4] = 0u;
                                *(uint128 *)ymmword_2EAB90.m256_f32 = 0u;
                                *(uint128 *)&ymmword_2EAB90.m256_f32[4] = 0u;
                                LOW32(ymmword_2EAAC0.m256_f32[2]) = normalize_vector4_4.m128_i32[2];
                                *(uint64 *)ymmword_2EAAC0.m256_f32 = normalize_vector4_4.m128_u64[0];
                                LOW32(ymmword_2EAAC0.m256_f32[4]) = distance_3d_world;
                                BYTE2(ymmword_2EAAC0.m256_f32[6]) = 1;
                                BYTE1(ymmword_2EAAE0.m256_f32[1]) = 1;
                                if ((uint32)game_71DD370(&online_vehicles_block_2eaaa0, &online_vehicles_block_2eab50,
                                                         &vehicle_query_result) != -1 &&
                                    vehicle_query_result == 5) {
                                    BYTE2(ymmword_2D7EB8.m256_f32[6]) = 1;
                                    HIGH8(ymmword_2D7EB8.m256_f32[6]) = (car_copy - (int64)&remote_entity_slots - 1344) / 280;
                                    LOW16(ymmword_2D7EB8.m256_f32[6]) = AT(uint16, car_copy, 200);
                                    *(uint64 *)ymmword_2D7EB8.m256_f32 = catalog_weapon_hash_3;
                                    *(uint64 *)&ymmword_2D7EB8.m256_f32[2] = normalize_vector4_4.m128_u64[0];
                                    *(uint64 *)&ymmword_2D7EB8.m256_f32[4] = normalize_vector4_4.m128_u32[2];
                                }
                            }
                        }
                    } else if (!AT(uint8, car_copy, 268)) {
                        request_model(catalog_weapon_hash_3);
                        AT(uint8, car_copy, 268) = 1;
                    }
                }
            }
        }
    LABEL_107:
        ++value_5;
        value_4 += 39;
    }
}

extern Vec256 ymmword_2EB780;
extern Vec256 ymmword_2EB7A0;
extern Vec256 ymmword_2EB7D0;
extern Vec256 ymmword_2EB7F0;
extern Vec256 ymmword_2EB810;
extern Vec256 ymmword_2EB720;
extern Vec256 ymmword_2EB740;
extern Vec256 ymmword_2EB760;

// Creates and drives the copy of another player's car, including hand-over.
int64 sync_remote_player_vehicle(uint64 *pointer_1, uint8 *pointer_2, Vec256 *pointer_3, Vec256 *pointer_4) {
    int64 value_1, player_vehicle_slot_2, current_synced_vehicle_table, network_object, network_object_2, car_copy, value_7, value_8,
        value_9, value_11, current_synced_vehicle_table_2, value_14, player_vehicle_slot_3, network_object_3;
    int64 value_15, ped_network_object, network_object_4, text, game_global_pointer_2, value_17, network_object_5, network_object_6,
        value_18, value_19, current_synced_vehicle_table_3, car_copy_4, value_21, value_22;
    int64 network_object_7, value_23, value_25, value_26, i, current_synced_vehicle_table_4, j, current_synced_vehicle_table_5,
        native_position_entity, value_28, vehicle, vehicle_2, value_30, register_remote_car_copy_2;
    int64 value_32, network_object_8, value_33, current_synced_vehicle_table_6, value_34, value_35, player_vehicle_slot_4, value_38, k,
        value_39, vehicle_4, vehicle_5, value_41, value_42;
    int64 game_global_pointer_3, network_object_9, ped_network_object_2, network_object_10, value_44, value_45, value_50, value_51,
        game_global_pointer_4, player_vehicle_slot_5, game_global_pointer_5, value_53, vehicle_7, vehicle_8;
    int64 network_object_11, current_synced_vehicle_table_7, vehicle_pool_size_6, m, value_56, value_57, value_59, value_61,
        register_remote_car_copy_3, player_vehicle_slot_6, value_66, value_68, value_70, value_71;
    int64 value_73, value_75, value_76, value_77, text_2, text_3, value_80, value_82, value_83, player_vehicle_slot_7, value_84;
    char value_2, value_43, value_49, is_vehicle_seat_free, value_62;
    int ped_seat, value_6, remote_car_pose, value_13, value_16, ped_seat_2, vehicle_pool_size, vehicle_pool_size_2, entity_model_hash,
        is_same_or_related_entity_2, value_31, vehicle_pool_size_3, value_47, ped_seat_3;
    int vehicle_pool_size_4, vehicle_pool_size_5, value_54, apply_remote_player_body_2, apply_remote_player_body_3, value_58,
        can_task_remote_body_2, value_74, value_81;
    uint64 value_3, value_10, value_20, value_24, value_36, value_37, request_copy_model_2, value_69, value_78, value_79,
        request_copy_model_8, value_85;
    uint8 value_4, value_60, value_64, value_65;
    bool value_5, value_12, value_29, release_copies, value_46, value_48, value_63, value_72;
    int128 wide_1, wide_2, wrap_angle_to_pi_2, wrap_angle_to_pi_3, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11,
        wide_12;
    int128 wide_13, wide_14, wide_15, vehicle_9;
    Vec128 vector_1, vector_2, vector_3, vector_4, request_copy_model_3, request_copy_model_4, vector_5, request_copy_model_5, vector_6,
        vector_7, vector_8, vector_9, vector_10, vector_11;
    Vec128 vector_12, request_copy_model_6, vector_13, request_copy_model_7, vector_14, vector_15, vector_16, vector_17;
    float amount_1, distance, distance_2, amount_2, distance_3, amount_3, distance_4, amount_4, amount_5, distance_5, amount_6, amount_7,
        amount_8, amount_9;
    float amount_10, amount_11, amount_12, amount_13, amount_14, amount_15, amount_16, amount_17, amount_18, amount_19, amount_20,
        amount_21, amount_22, amount_23;
    uint32 value_27, value_40, value_52, value_55;
    uint32 value_67, value_86;
    Vec256 vector_18;
    Vec256 *game_global_pointer;
    uint8 *player_vehicle_slot;
    Vec256 *pointer_5;
    float *pointer_6;
    float *pointer_7;
    Vec256 *pointer_8;
    uint64 *pointer_9;
    uint64 *pointer_10;
    int64 *pointer_11;
    float *pointer_12;
    int64 *car_copy_2;
    int64 *car_copy_3;
    int128 *pointer_13;
    int128 *pointer_14;
    int64 *pointer_15;
    float *pointer_16;
    int128 *vehicle_3;
    int128 *pointer_17;
    float *pointer_18;
    float *pointer_19;
    uint128 *pointer_20;
    int64 *car_copy_5;
    Vec256 *pointer_21;
    int64 *car_copy_6;
    int128 *vehicle_6;
    float *pointer_22;
    int64 *car_copy_7;
    int64 *pointer_23;
    int64 *car_copy_8;
    int64 *car_copy_9;
    int64 *pointer_24;
    int64 *car_copy_10;
    int128 *tracked_entity_slot;
    int64 *car_copy_11;
    int64 *car_copy_12;
    int64 *car_copy_13;
    int64 *car_copy_14;
    int64 *car_copy_15;
    int64 *car_copy_16;
    int64 *car_copy_17;
    int128 *tracked_entity_slot_2;
    int128 *tracked_entity_slot_3;
    float *pointer_25;
    float buffer_1[3];
    Vec256 *game_global_pointer_6;
    float *pointer_26;
    Vec256 *vehicle_10;
    int64 *car_copy_18;

    game_global_pointer = pointer_3;
    request_copy_model_8 = (uint64)pointer_1;
    LOW32(value_1) = 0;
    if ((uint32)is_car_sync_enabled() == 0 || pointer_3 == 0)
        return (uint32)value_1;
    value_2 = *pointer_2;
    if (!*pointer_2)
        return (uint32)value_1;
    vehicle_10 = pointer_4;
    pointer_26 = (float *)pointer_2;
    player_vehicle_slot = get_player_vehicle_slot(value_2, 1);
    if (!player_vehicle_slot)
        return (uint32)value_1;
    player_vehicle_slot_2 = (int64)player_vehicle_slot;
    current_synced_vehicle_table = synced_vehicle_table;
    AT(uint64, synced_vehicle_table, 19168) = AT(uint64, request_copy_model_8, 8);
    *((uint32 *)player_vehicle_slot + 2) = AT(uint32, current_synced_vehicle_table, 19140);
    network_object = get_network_object_if_entity(game_global_pointer);
    network_object_2 = network_object;
    if (network_object) {
        ped_seat = get_ped_seat_in_vehicle(network_object, game_global_pointer);
        if (!ped_seat || ped_seat == 255 && (!*((uint8 *)pointer_26 + 15) || (uint8)(*((uint8 *)pointer_26 + 14) - 1) > 0xFDu))
            goto LABEL_20;
    }
    if (AT(uint128, player_vehicle_slot_2, 72) == 0) {
        if (!network_object_2)
            goto LABEL_20;
        goto LABEL_18;
    }
    if (AT(uint64, player_vehicle_slot_2, 72) == *(uint64 *)vehicle_10->m256_f32) {
        if (network_object_2) {
            if (AT(uint64, player_vehicle_slot_2, 80) == *(uint64 *)&vehicle_10->m256_f32[2] &&
                (uint32)(AT(uint32, synced_vehicle_table, 19168) - AT(uint32, player_vehicle_slot_2, 88)) < 0x7D0)
                goto LABEL_20;
            goto LABEL_18;
        }
    LABEL_19:
        restore_ped_relationship_group(*(uint8 *)pointer_26, (uint64 *)(player_vehicle_slot_2 + 72));
        AT(uint128, player_vehicle_slot_2, 72) = 0u;
        goto LABEL_20;
    }
    if (!network_object_2)
        goto LABEL_19;
LABEL_18:
    pointer_5 = vehicle_10;
    prepare_remote_driver_ped((int128 *)vehicle_10);
    AT(uint64, player_vehicle_slot_2, 72) = *(uint64 *)vehicle_10->m256_f32;
    AT(uint64, player_vehicle_slot_2, 80) = *(uint64 *)&pointer_5->m256_f32[2];
    AT(uint32, player_vehicle_slot_2, 88) = AT(uint32, synced_vehicle_table, 19168);
LABEL_20:
    pointer_6 = pointer_26;
    if (!*((uint8 *)pointer_26 + 15)) {
        AT(uint64, player_vehicle_slot_2, 32) = 0;
        value_6 = *(uint8 *)pointer_6;
        car_copy = find_car_copy_of_player(value_6);
        remote_car_pose = read_remote_car_pose(value_6);
        if (car_copy) {
            ++online_vehicles_int_2cede8;
            set_vehicle_hidden_state(car_copy, 0);
            if ((uint32)is_remote_entity_still_ours((int64 *)car_copy) != 0 && remote_car_pose == 0)
                start_body_driving_task(game_global_pointer, (int128 *)vehicle_10, *(uint64 *)car_copy, 0);
            AT(uint8, player_vehicle_slot_2, 1) = 1;
            value_7 = *(uint64 *)car_copy;
            AT(uint64, player_vehicle_slot_2, 16) = *(uint64 *)car_copy;
            AT(uint64, player_vehicle_slot_2, 40) = AT(uint64, synced_vehicle_table, 19168);
            value_8 = 0;
            if (!AT(uint8, car_copy, 97))
                value_8 = value_7;
            AT(uint64, player_vehicle_slot_2, 24) = value_8;
            AT(uint8, player_vehicle_slot_2, 3) = 1;
        }
        if (remote_car_pose) {
            AT(uint8, player_vehicle_slot_2, 1) = 0;
            AT(uint8, player_vehicle_slot_2, 3) = 1;
        }
        if (car_copy) {
            if (AT(uint8, car_copy, 97)) {
                retire_remote_vehicle_copy((uint64 *)car_copy);
            } else {
                current_synced_vehicle_table_3 = synced_vehicle_table;
                car_copy_4 = 0;
                value_20 = 0;
                value_21 = synced_vehicle_table + 6400;
                value_22 = synced_vehicle_table + 6400;
                while (!car_copy_4 && value_20 < 0x20) {
                    car_copy_4 = 0;
                    if (!AT(uint8, value_22, 72))
                        car_copy_4 = value_22;
                    ++value_20;
                    value_22 += 200;
                }
                if (!car_copy_4) {
                    value_25 = 32;
                    car_copy_4 = 0;
                    while (value_25-- != 0) {
                        if (!car_copy_4 || AT(uint64, value_21, 24) < AT(uint64, car_copy_4, 24))
                            car_copy_4 = value_21;
                        value_21 += 200;
                    }
                }
                if (AT(uint8, car_copy_4, 72)) {
                    retire_remote_vehicle_copy((uint64 *)car_copy_4);
                    current_synced_vehicle_table_3 = synced_vehicle_table;
                }
                copy_memory((void *)car_copy_4, (const void *)car_copy, 0xC8u);
                AT(uint8, car_copy_4, 79) = 0;
                AT(uint8, car_copy_4, 82) = *(uint8 *)pointer_26;
                AT(uint64, car_copy_4, 88) = AT(uint64, current_synced_vehicle_table_3, 19168);
                AT(uint64, car_copy, 192) = 0;
                AT(uint128, car_copy, 160) = 0u;
                AT(uint128, car_copy, 176) = 0u;
                AT(uint128, car_copy, 128) = 0u;
                AT(uint128, car_copy, 144) = 0u;
                AT(uint128, car_copy, 96) = 0u;
                AT(uint128, car_copy, 112) = 0u;
                AT(uint128, car_copy, 64) = 0u;
                AT(uint128, car_copy, 80) = 0u;
                AT(uint128, car_copy, 32) = 0u;
                AT(uint128, car_copy, 48) = 0u;
                *(uint128 *)car_copy = 0u;
                AT(uint128, car_copy, 16) = 0u;
            }
        } else if (!AT(uint8, player_vehicle_slot_2, 1) && !AT(uint8, player_vehicle_slot_2, 3)) {
            if ((uint32)can_task_remote_body(game_global_pointer)) {
                network_object_5 = get_network_object_if_entity(game_global_pointer);
                if (network_object_5) {
                    ++online_vehicles_int_2cee50;
                    network_object_6 = network_object_5;
                    start_body_driving_task(game_global_pointer, (int128 *)vehicle_10, network_object_5, 0);
                    AT(uint8, player_vehicle_slot_2, 1) = 1;
                    AT(uint64, player_vehicle_slot_2, 16) = network_object_6;
                    AT(uint64, player_vehicle_slot_2, 40) = AT(uint64, synced_vehicle_table, 19168);
                    AT(uint8, player_vehicle_slot_2, 3) = 1;
                }
            }
        }
        if (AT(uint8, player_vehicle_slot_2, 1)) {
            network_object_7 = get_network_object_if_entity(game_global_pointer);
            value_23 = AT(uint64, player_vehicle_slot_2, 16);
            if (network_object_7 == value_23) {
                value_24 = AT(uint64, synced_vehicle_table, 19168) - AT(uint64, player_vehicle_slot_2, 40);
                if (value_24 < 0x9C4) {
                    LOW32(value_1) = 1;
                } else {
                    if (AT(uint8, player_vehicle_slot_2, 1) == 1) {
                        start_body_driving_task(game_global_pointer, (int128 *)vehicle_10, value_23, 1);
                        value_24 = AT(uint64, synced_vehicle_table, 19168) - AT(uint64, player_vehicle_slot_2, 40);
                    }
                    AT(uint8, player_vehicle_slot_2, 1) = 2 * (value_24 < 0xFA0);
                }
            } else {
                AT(uint8, player_vehicle_slot_2, 1) = 0;
                ++online_vehicles_int_2cedec;
            }
        }
        return (uint32)value_1;
    }
    pointer_7 = pointer_26 + 26;
    AT(uint8, player_vehicle_slot_2, 3) = 0;
    AT(uint8, player_vehicle_slot_2, 12) = 0;
    value_3 = v_cvtpd2ps(AT(Vec128, pointer_6, 20)).m128_u64[0];
    value_4 = *(uint8 *)pointer_6;
    value_80 = *((uint8 *)pointer_6 + 14);
    LOW8(value_82) = value_4;
    value_86 = value_4;
    value_85 = value_3;
    *(float *)&value_3 = *((double *)pointer_6 + 12);
    amount_22 = *(float *)&value_3;
    get_heading_from_quaternion(pointer_7);
    value_5 = *((uint8 *)pointer_6 + 1) == 4;
    amount_23 = *(float *)&value_3;
    if (value_5) {
        wide_1 = 0u;
        vector_1.m128_u64[0] = 0;
        amount_1 = 0.0;
    } else {
        vector_1 = (Vec128) * ((uint64 *)pointer_6 + 15);
        amount_1 = pointer_6[32];
        vector_2 = v_mulps(vector_1, vector_1);
        LOW32(wide_2) = vector_2.m128_i32[1];
        *(uint64 *)((char *)&wide_2 + 4) = JOIN64(vector_2.m128_u32[3], vector_2.m128_u32[1]);
        HIGH32(wide_2) = vector_2.m128_i32[3];
        wide_1 = wide_2;
        *(float *)&wide_1 = (float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) + *(float *)&wide_2;
    }
    wide_12 = wide_1;
    value_78 = vector_1.m128_u64[0];
    amount_15 = amount_1;
    amount_20 = amount_1;
    value_9 = AT(uint64, request_copy_model_8, 112);
    car_copy_18 = (int64 *)find_car_copy_of_player(value_86);
    *(uint64 *)&vehicle_9 = value_9;
    value_10 = *(uint64 *)&vehicle_10->m256_f32[2];
    if (AT(uint64, player_vehicle_slot_2, 64) != value_10) {
        pointer_8 = vehicle_10;
        *(uint64 *)vector_18.m256_f32 = *(uint64 *)vehicle_10->m256_f32;
        *(uint128 *)&vector_18.m256_f32[2] = value_10;
        call_native_no_result_buffer(NATIVE_SET_PED_CAN_BE_DRAGGED_OUT, &vector_18, 3);
        *(uint64 *)&vector_18.m256_f32[4] = 1;
        value_9 = vehicle_9;
        call_native_no_result_buffer(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, &vector_18, 3);
        AT(uint64, player_vehicle_slot_2, 64) = *(uint64 *)&pointer_8->m256_f32[2];
    }
    if (*((uint8 *)pointer_26 + 16)) {
        AT(float, player_vehicle_slot_2, 4) = pointer_26[5];
        AT(uint8, player_vehicle_slot_2, 2) = 1;
    }
    game_global_pointer_6 = game_global_pointer;
    player_vehicle_slot_7 = player_vehicle_slot_2;
    value_81 = (uint8)value_80;
    if ((uint8)(value_80 - 1) > 0xFDu) {
        pointer_12 = pointer_26;
        goto LABEL_54;
    }
    value_11 = 0;
    value_83 = 0;
    wide_15 = 0u;
    *(uint64 *)&wide_13 = request_copy_model_8 + 120;
    *(uint64 *)&wide_14 = request_copy_model_8 + 128;
    *(float *)&value_84 = (float)(minf(sqrtf(*(float *)&wide_12), 70.0) * 0.60000002) + 4.0;
    while (value_11 != 6600) {
        current_synced_vehicle_table_2 = synced_vehicle_table;
        value_12 = value_11 == 6400 || synced_vehicle_table == 0;
        if (!value_12) {
            if (!*(uint8 *)(synced_vehicle_table + value_11 + 72))
                goto LABEL_52;
            if (*(uint8 *)(synced_vehicle_table + value_11 + 79) == (uint8)value_82)
                goto LABEL_52;
            pointer_11 = (int64 *)(synced_vehicle_table + value_11);
            if (!(uint32)is_remote_entity_still_ours((int64 *)(synced_vehicle_table + value_11)))
                goto LABEL_52;
            value_9 = *pointer_11;
        }
        if (value_9) {
            get_entity_coords_3d(value_9, buffer_1);
            distance = get_distance_for_copies(buffer_1, (float *)&value_85);
            if (*(float *)&value_84 > distance) {
                pointer_9 = (uint64 *)(current_synced_vehicle_table_2 + value_11 + 8);
                pointer_10 = (uint64 *)(current_synced_vehicle_table_2 + value_11 + 16);
                value_83 = value_9;
                *(float *)&value_84 = distance;
                if (value_12) {
                    pointer_9 = (uint64 *)wide_13;
                    pointer_10 = (uint64 *)wide_14;
                }
                *(uint64 *)&wide_15 = *pointer_9;
                *((uint64 *)&wide_15 + 1) = *pointer_10;
            }
        }
    LABEL_52:
        value_9 = vehicle_9;
        value_11 += 200;
    }
    value_14 = value_83;
    *(uint128 *)vector_18.m256_f32 = wide_15;
    if (!value_83) {
        game_global_pointer = game_global_pointer_6;
        pointer_12 = pointer_26;
        if (car_copy_18)
            goto LABEL_54;
        value_18 = AT(uint64, player_vehicle_slot_7, 32);
        value_19 = AT(uint64, synced_vehicle_table, 19168);
        if (!value_18) {
            value_18 = AT(uint64, synced_vehicle_table, 19168);
            AT(uint64, player_vehicle_slot_7, 32) = value_19;
        }
        if ((uint64)(value_19 - value_18) >= 0xBB8) {
            car_copy_18 = 0;
            goto LABEL_54;
        }
        goto LABEL_335;
    }
    player_vehicle_slot_3 = player_vehicle_slot_7;
    game_global_pointer = game_global_pointer_6;
    AT(uint64, player_vehicle_slot_7, 32) = 0;
    network_object_3 = get_network_object_if_entity(game_global_pointer);
    pointer_12 = pointer_26;
    if (network_object_3 == value_14)
        goto LABEL_63;
    pointer_13 = (int128 *)vehicle_10;
    if ((uint32)drive_remote_car(pointer_26, game_global_pointer, vehicle_10, value_14, &vector_18, player_vehicle_slot_3))
        goto LABEL_335;
    seat_body_in_vehicle(game_global_pointer, pointer_13, value_14, &vector_18, value_81);
LABEL_63:
    if (!car_copy_18) {
    LABEL_67:
        online_vehicles_int_2cedf4 = 1;
        goto LABEL_335;
    }
    value_15 = value_83;
    if (*car_copy_18 != value_83 && get_network_object_if_entity(game_global_pointer) == value_15) {
        retire_remote_vehicle_copy(car_copy_18);
        ++online_vehicles_int_2cee00;
        goto LABEL_67;
    }
LABEL_54:
    car_copy_2 = car_copy_18;
    if (!car_copy_18) {
    LABEL_69:
        if (AT(uint8, synced_vehicle_table, 19208) && AT(uint8, synced_vehicle_table, 19209) == (uint8)value_82) {
            claim_spawned_remote_car();
            car_copy_3 = (int64 *)find_car_copy_of_player(value_86);
            if (car_copy_3)
                goto LABEL_110;
            goto LABEL_335;
        }
        ped_network_object = vehicle_9;
        if ((uint64)vehicle_9 != 0 && (uint8)(value_80 + 1) < 2u && !(uint32)is_entity_shared_car(vehicle_9)) {
            value_16 = *((uint32 *)pointer_12 + 8);
            if (value_16 == (uint32)get_entity_model_hash(ped_network_object)) {
                ped_seat_2 = get_ped_seat_in_vehicle(ped_network_object, AT(uint64, request_copy_model_8, 24));
                LOW32(value_84) = sqrtf(*(float *)&wide_12);
                get_entity_coords_3d(ped_network_object, buffer_1);
                distance_2 = get_distance_for_copies(buffer_1, (float *)&value_85);
                amount_2 = (float)(minf(*(float *)&value_84, 70.0) * 0.60000002) + 4.0;
                if (!ped_seat_2 && amount_2 > distance_2) {
                    if (*((uint8 *)pointer_12 + 152) && (*((uint8 *)pointer_26 + 155) & 1) != 0)
                        goto LABEL_335;
                    network_object_4 = get_network_object_if_entity(game_global_pointer_6);
                    if (network_object_4 == (uint64)vehicle_9)
                        goto LABEL_335;
                    text = request_copy_model_8 + 120;
                    game_global_pointer_2 = (int64)game_global_pointer_6;
                    pointer_14 = (int128 *)vehicle_10;
                    value_17 = vehicle_9;
                    goto LABEL_218;
                }
                value_26 = vehicle_9;
                if (amount_2 > distance_2 && ped_seat_2 && ped_seat_2 != 255 &&
                    (get_network_object_if_entity(game_global_pointer) == value_26 ||
                     (call_native_int(NATIVE_IS_VEHICLE_SEAT_FREE, (int128 *)(request_copy_model_8 + 120), 3, -1, 0, 0) & 1) != 0)) {
                    register_remote_car_copy_3 = register_remote_car_copy(value_86, value_26, *((uint32 *)pointer_12 + 8), 1);
                    if (register_remote_car_copy_3) {
                        player_vehicle_slot_6 = player_vehicle_slot_7;
                        AT(uint8, register_remote_car_copy_3, 97) = 1;
                        car_copy_3 = (int64 *)register_remote_car_copy_3;
                        AT(uint64, player_vehicle_slot_6, 32) = 0;
                        ++online_vehicles_int_2cedd4;
                        ++online_vehicles_int_2cee5c;
                        goto LABEL_110;
                    }
                    goto LABEL_335;
                }
            }
        }
        for (i = 0; i != 6400; i += 200) {
            current_synced_vehicle_table_4 = synced_vehicle_table;
            if (*(uint8 *)(synced_vehicle_table + i + 72)) {
                pointer_15 = (int64 *)(synced_vehicle_table + i);
                if ((uint32)is_remote_entity_still_ours((int64 *)(synced_vehicle_table + i))) {
                    get_entity_coords_3d(*pointer_15, buffer_1);
                    if (get_distance_for_copies(buffer_1, (float *)&value_85) < 4.0) {
                        network_object_8 = get_network_object_if_entity(game_global_pointer_6);
                        value_33 = AT(uint64, current_synced_vehicle_table_4, i);
                        if (network_object_8 != value_33 &&
                            !(uint32)drive_remote_car(pointer_26, game_global_pointer_6, vehicle_10, value_33,
                                                      current_synced_vehicle_table_4 + i + 8, player_vehicle_slot_7))
                            set_remote_ped_seat(game_global_pointer_6, vehicle_10, AT(uint64, current_synced_vehicle_table_4, i),
                                                current_synced_vehicle_table_4 + i + 8, value_81);
                        goto LABEL_335;
                    }
                }
            }
        }
        pointer_16 = pointer_26;
        for (j = 6400; j != 12800; j += 200) {
            if (*(uint8 *)(synced_vehicle_table + j + 72) && !(uint32)is_remote_entity_still_ours((int64 *)(j + synced_vehicle_table))) {
                current_synced_vehicle_table_5 = synced_vehicle_table;
                free_vehicle_copy_shared_record(synced_vehicle_table + j);
                *(uint8 *)(current_synced_vehicle_table_5 + j + 72) = 0;
            }
        }
        native_position_entity = get_native_position_entity();
        value_5 = *((uint32 *)pointer_16 + 8) == 0;
        value_84 = native_position_entity;
        if (value_5) {
            current_synced_vehicle_table_6 = synced_vehicle_table;
        } else {
            value_27 = 0;
            LOW32(value_83) = 1080033280;
            vehicle_pool_size = get_vehicle_pool_size();
            value_28 = vehicle_9;
            vehicle_pool_size_2 = vehicle_pool_size;
            vehicle_10 = 0;
            while (vehicle_pool_size_2 != value_27) {
                vehicle = get_vehicle_by_pool_index(value_27);
                if (vehicle) {
                    vehicle_2 = vehicle;
                    if (vehicle != value_28 && !(uint32)is_entity_shared_car(vehicle)) {
                        entity_model_hash = get_entity_model_hash(vehicle_2);
                        if (*((uint32 *)pointer_26 + 8) == entity_model_hash &&
                            (!(uint32)is_same_or_related_entity(vehicle_2, value_84) ||
                             get_network_object_if_entity(game_global_pointer_6) == vehicle_2 ||
                             vehicle_2 == AT(uint64, synced_vehicle_table, 245928) &&
                                 AT(uint64, synced_vehicle_table, 19168) - AT(uint64, synced_vehicle_table, 245936) <= 0x270Fu)) {
                            get_entity_coords_3d(vehicle_2, buffer_1);
                            distance_3 = get_distance_for_copies(buffer_1, (float *)&value_85);
                            vehicle_3 = (int128 *)vehicle_10;
                            value_29 = *(float *)&value_83 <= distance_3;
                            LOW32(value_83) = minf(distance_3, *(float *)&value_83);
                            if (!value_29)
                                vehicle_3 = (int128 *)vehicle_2;
                            vehicle_10 = (Vec256 *)vehicle_3;
                        }
                    }
                }
                ++value_27;
            }
            pointer_17 = (int128 *)vehicle_10;
            if (vehicle_10) {
                is_same_or_related_entity_2 = is_same_or_related_entity(vehicle_10, value_84);
                release_copies = 0;
                pointer_18 = pointer_26;
                if (release_copies_callback && !is_same_or_related_entity_2)
                    release_copies = (uint32)release_copies_of_entity(pointer_17) != 0;
                value_30 = *((uint32 *)pointer_18 + 8);
                value_31 = !release_copies;
                register_remote_car_copy_2 = register_remote_car_copy(value_86, pointer_17, value_30, value_31);
                if ((register_remote_car_copy_2 == 0) | (uint8)value_31) {
                    if (!register_remote_car_copy_2)
                        goto LABEL_335;
                } else {
                    value_32 = AT(uint64, synced_vehicle_table, 19168) - 60000LL;
                    AT(uint64, register_remote_car_copy_2, 32) = value_32;
                    AT(uint64, register_remote_car_copy_2, 24) = value_32;
                }
                player_vehicle_slot_4 = player_vehicle_slot_7;
                AT(uint8, register_remote_car_copy_2, 97) = is_same_or_related_entity_2;
                AT(uint64, player_vehicle_slot_4, 32) = 0;
                ++online_vehicles_int_2cedd4;
                online_vehicles_int_2cee5c += is_same_or_related_entity_2;
                if (is_same_or_related_entity_2)
                    write_log_line("rv: our car %x is #%d's now (they took it over)", (uint32)pointer_17, value_86);
                goto LABEL_335;
            }
            current_synced_vehicle_table_6 = synced_vehicle_table;
            pointer_19 = pointer_26;
            value_34 = AT(uint64, player_vehicle_slot_7, 32);
            value_35 = AT(uint64, synced_vehicle_table, 19168);
            if (!value_34) {
                value_34 = AT(uint64, synced_vehicle_table, 19168);
                AT(uint64, player_vehicle_slot_7, 32) = value_35;
            }
            value_36 = value_35 - value_34;
            if (*((uint8 *)pointer_19 + 152)) {
                value_37 = 300;
                if ((*((uint8 *)pointer_19 + 155) & 1) == 0)
                    value_37 = 1500;
            } else {
                value_37 = 1500;
            }
            if (value_36 < value_37)
                goto LABEL_335;
        }
        value_38 = current_synced_vehicle_table_6 + 6400;
        for (k = 0; k != 6400; k += 200) {
            if (*(uint8 *)(value_38 + k + 72)) {
                get_entity_coords_3d(AT(uint64, value_38, k), buffer_1);
                if (get_distance_for_copies(buffer_1, (float *)&value_85) < 4.0) {
                    pointer_20 = (uint128 *)(k + value_38);
                    value_41 = -200;
                    while (1) {
                        value_42 = value_41 + 200;
                        if (value_41 == 6200)
                            goto LABEL_335;
                        value_5 = *(uint8 *)(current_synced_vehicle_table_6 + value_41 + 272) == 0;
                        value_41 += 200;
                        if (value_5) {
                            copy_memory((void *)(current_synced_vehicle_table_6 + value_42), pointer_20, 0xC8u);
                            *(uint8 *)(current_synced_vehicle_table_6 + value_42 + 79) = value_82;
                            *((uint64 *)pointer_20 + 24) = 0;
                            pointer_20[10] = 0u;
                            pointer_20[11] = 0u;
                            pointer_20[8] = 0u;
                            pointer_20[9] = 0u;
                            pointer_20[6] = 0u;
                            pointer_20[7] = 0u;
                            pointer_20[4] = 0u;
                            pointer_20[5] = 0u;
                            pointer_20[2] = 0u;
                            pointer_20[3] = 0u;
                            *pointer_20 = 0u;
                            pointer_20[1] = 0u;
                            goto LABEL_335;
                        }
                    }
                }
            }
        }
        value_39 = AT(uint64, request_copy_model_8, 24);
        if (value_39) {
            get_entity_coords_3d(value_39, buffer_1);
            if (get_distance_for_copies(buffer_1, (float *)&value_85) >= 3.0) {
                if (!(uint64)vehicle_9 ||
                    (get_entity_coords_3d(vehicle_9, buffer_1), get_distance_for_copies(buffer_1, (float *)&value_85) >= 3.5)) {
                    value_40 = 0;
                    vehicle_pool_size_3 = get_vehicle_pool_size();
                    while (vehicle_pool_size_3 != value_40) {
                        vehicle_4 = get_vehicle_by_pool_index(value_40);
                        if (vehicle_4) {
                            vehicle_5 = vehicle_4;
                            if ((uint32)is_same_or_related_entity(vehicle_4, value_84)) {
                                get_entity_coords_3d(vehicle_5, buffer_1);
                                if (get_distance_for_copies(buffer_1, (float *)&value_85) < 3.5)
                                    goto LABEL_335;
                            }
                        }
                        ++value_40;
                    }
                    request_copy_model_8 = request_copy_model(player_vehicle_slot_7, *((uint32 *)pointer_26 + 8), &value_85, vehicle_9);
                    if (request_copy_model_8) {
                        value_52 = 0;
                        vehicle_pool_size_4 = get_vehicle_pool_size();
                        value_53 = vehicle_9;
                        vehicle_pool_size_5 = vehicle_pool_size_4;
                        while (vehicle_pool_size_5 != value_52) {
                            vehicle_7 = get_vehicle_by_pool_index(value_52);
                            if (vehicle_7) {
                                vehicle_8 = vehicle_7;
                                if (vehicle_7 != value_53 && !(uint32)is_entity_shared_car(vehicle_7) &&
                                    !(uint32)is_same_or_related_entity(vehicle_8, value_84)) {
                                    get_entity_coords_3d(vehicle_8, buffer_1);
                                    if (get_distance_for_copies(buffer_1, (float *)&value_85) <= 3.0 &&
                                        !is_vehicle_occupied(vehicle_8, 0)) {
                                        if (release_copies_callback)
                                            release_copies_of_entity(vehicle_8);
                                        delete_remote_vehicle_copy(vehicle_8, 0);
                                        ++online_vehicles_int_2cedf0;
                                    }
                                }
                            }
                            ++value_52;
                        }
                        if (!AT(uint8, synced_vehicle_table, 19208)) {
                            if ((uint32)has_vehicle_budget_room(90)) {
                                vehicle_pool_size_6 = (uint32)get_vehicle_pool_size();
                                for (m = 0; vehicle_pool_size_6 != m; ++m)
                                    *(uint32 *)(synced_vehicle_table + 4 * m + 19240) = get_vehicle_slot_handle(m);
                                online_vehicles_int_2eb830 = 0;
                                *(uint128 *)ymmword_2EB720.m256_f32 = 0u;
                                *(uint128 *)&ymmword_2EB720.m256_f32[4] = 0u;
                                *(uint128 *)ymmword_2EB7A0.m256_f32 = 0u;
                                *(uint128 *)ymmword_2EB740.m256_f32 = 0u;
                                *(uint128 *)&ymmword_2EB740.m256_f32[4] = 0u;
                                *(uint128 *)ymmword_2EB760.m256_f32 = 0u;
                                *(uint128 *)&ymmword_2EB760.m256_f32[4] = 0u;
                                *(uint128 *)ymmword_2EB780.m256_f32 = 0u;
                                *(uint128 *)&ymmword_2EB780.m256_f32[4] = 0u;
                                *(uint128 *)&ymmword_2EB7A0.m256_f32[4] = 0u;
                                data_2eb7c0 = 0u;
                                *(uint128 *)ymmword_2EB7D0.m256_f32 = 0u;
                                *(uint128 *)&ymmword_2EB7D0.m256_f32[4] = 0u;
                                *(uint128 *)ymmword_2EB7F0.m256_f32 = 0u;
                                *(uint128 *)&ymmword_2EB7F0.m256_f32[4] = 0u;
                                *(uint128 *)ymmword_2EB810.m256_f32 = 0u;
                                *(uint128 *)&ymmword_2EB810.m256_f32[4] = 0u;
                                *(uint64 *)ymmword_2EB720.m256_f32 = request_copy_model_8;
                                ymmword_2EB720.m256_f32[7] = NAN;
                                ymmword_2EB740.m256_f32[2] = amount_22;
                                *(uint64 *)ymmword_2EB740.m256_f32 = value_85;
                                ymmword_2EB740.m256_f32[4] = amount_23;
                                BYTE2(ymmword_2EB740.m256_f32[6]) = 1;
                                BYTE1(ymmword_2EB760.m256_f32[1]) = 1;
                                game_71DD370(&online_vehicles_block_2eb720, &online_vehicles_block_2eb7d0, &online_vehicles_int_2eb830);
                                if (online_vehicles_int_2eb830 != 1)
                                    ++online_vehicles_int_2cee44;
                            }
                        }
                    }
                }
            }
        }
        goto LABEL_335;
    }
    if (!(uint32)is_remote_entity_still_ours(car_copy_18))
        goto LABEL_68;
    value_13 = *((uint32 *)pointer_12 + 8);
    if (!value_13) {
        car_copy_3 = car_copy_18;
        goto LABEL_110;
    }
    car_copy_2 = car_copy_18;
    if (*((uint32 *)car_copy_18 + 15) != value_13) {
    LABEL_68:
        retire_remote_vehicle_copy(car_copy_2);
        goto LABEL_69;
    }
    car_copy_3 = car_copy_18;
LABEL_110:
    *((uint8 *)car_copy_3 + 112) = 0;
    if (!(uint32)is_remote_entity_still_ours(car_copy_3) || !mark_copy_wrecked_time(car_copy_3))
        goto LABEL_335;
    if (*((uint8 *)car_copy_3 + 73))
        goto LABEL_196;
    if ((uint32)is_entity_vehicle(*car_copy_3)) {
        call_native_no_result_buffer(NATIVE_ACTIVATE_PHYSICS, (int64)(car_copy_3 + 1), 2);
        *((uint8 *)car_copy_3 + 73) = 1;
        goto LABEL_196;
    }
    if (!*((uint8 *)car_copy_3 + 73) && (uint64)(AT(uint64, synced_vehicle_table, 19168) - car_copy_3[3]) < 0xBB8)
        goto LABEL_335;
LABEL_196:
    if ((uint64)(AT(uint64, synced_vehicle_table, 19168) - car_copy_3[3]) < 0x1F4)
        goto LABEL_335;
    game_global_pointer_3 = (int64)game_global_pointer_6;
    network_object_9 = get_network_object_if_entity(game_global_pointer_6);
    ped_network_object_2 = *car_copy_3;
    value_43 = *((uint8 *)car_copy_3 + 74);
    network_object_10 = network_object_9;
    LOW8(network_object_9) = network_object_9 == *car_copy_3;
    value_44 = value_43 != (char)network_object_9;
    value_45 = 4 - (uint32)((uint8)network_object_9 & (value_43 == 0));
    ((int *)&online_vehicles_int_2cedd0)[value_45] += value_44;
    car_copy_18 = car_copy_3;
    *((uint8 *)car_copy_3 + 74) = network_object_10 == ped_network_object_2;
    value_46 =
        network_object_10 == ped_network_object_2 && (uint32)get_ped_seat_in_vehicle(ped_network_object_2, game_global_pointer_3) == 0;
    car_copy_5 = car_copy_18;
    set_vehicle_hidden_state(car_copy_18, value_46);
    if (value_46) {
        value_47 = 1;
        if (*((uint8 *)car_copy_5 + 120)) {
            if (*((uint8 *)car_copy_5 + 121) == (uint8)value_82 && car_copy_5[17] == *(uint64 *)vehicle_10->m256_f32 &&
                car_copy_5[18] == *(uint64 *)&vehicle_10->m256_f32[2]) {
                value_47 = 0;
                if ((uint32)(AT(uint32, synced_vehicle_table, 19168) - *((uint32 *)car_copy_5 + 31)) < 0x7D0)
                    goto LABEL_209;
            } else {
                leave_remote_seat_state(car_copy_5);
            }
        }
        online_vehicles_int_2cee68 += value_47;
        value_48 = value_46;
        pointer_21 = vehicle_10;
        set_ped_in_vehicle_task(car_copy_5 + 1, (int128 *)vehicle_10, 0);
        set_ped_in_vehicle_task(car_copy_5 + 1, 0, 1u);
        prepare_remote_driver_ped((int128 *)pointer_21);
        value_49 = value_82;
        *((uint8 *)car_copy_5 + 120) = 1;
        *((uint8 *)car_copy_5 + 121) = value_49;
        car_copy_5[17] = *(uint64 *)pointer_21->m256_f32;
        value_50 = *(uint64 *)&pointer_21->m256_f32[2];
        value_46 = value_48;
        car_copy_5[18] = value_50;
        *((uint32 *)car_copy_5 + 31) = AT(uint32, synced_vehicle_table, 19168);
    }
LABEL_209:
    value_51 = value_80;
    LOW8(value_51) = value_80 + 1;
    ped_seat_3 = get_ped_seat_in_vehicle(*car_copy_5, AT(uint64, request_copy_model_8, 24));
    if (!ped_seat_3) {
        if ((uint8)value_51 >= 2u) {
            release_car_copy_record(car_copy_18);
            goto LABEL_335;
        }
        car_copy_7 = car_copy_18;
        *((uint8 *)car_copy_18 + 81) = 0;
        ++online_vehicles_int_2cee54;
        if (network_object_10 == ped_network_object_2 || *((uint8 *)pointer_26 + 152) && (*((uint8 *)pointer_26 + 155) & 1) != 0)
            goto LABEL_335;
        value_17 = *car_copy_7;
        text = (int64)(car_copy_7 + 1);
        game_global_pointer_2 = (int64)game_global_pointer_6;
        pointer_14 = (int128 *)vehicle_10;
    LABEL_218:
        seat_body_in_vehicle(game_global_pointer_2, pointer_14, value_17, text, 2);
        ++online_vehicles_int_2cee64;
        goto LABEL_335;
    }
    value_80 = value_51;
    game_global_pointer_4 = (int64)game_global_pointer_6;
    if (network_object_10 == ped_network_object_2) {
        LOW8(ped_seat_3) = 1;
        LOW32(value_84) = ped_seat_3;
        if ((uint8)value_80 >= 2u || value_46 || *((uint8 *)pointer_26 + 152) && (*((uint8 *)pointer_26 + 155) & 1) != 0) {
            vehicle_6 = (int128 *)vehicle_10;
        } else {
            pointer_23 = car_copy_18 + 1;
            is_vehicle_seat_free = call_native_int(NATIVE_IS_VEHICLE_SEAT_FREE, (int128 *)(car_copy_18 + 1), 3, -1, 0, 0);
            vehicle_6 = (int128 *)vehicle_10;
            if ((is_vehicle_seat_free & 1) != 0) {
                warp_body_into_seat(vehicle_10, pointer_23, -1);
                ++online_vehicles_int_2cede4;
            }
        }
    } else {
        car_copy_6 = car_copy_18;
        vehicle_6 = (int128 *)vehicle_10;
        pointer_22 = pointer_26;
        player_vehicle_slot_5 = player_vehicle_slot_7;
        game_global_pointer_5 = (int64)game_global_pointer_6;
        *((uint8 *)car_copy_18 + 81) = 0;
        if ((uint32)drive_remote_car(pointer_22, game_global_pointer_5, vehicle_6, *car_copy_6, (int64)(car_copy_6 + 1),
                                     player_vehicle_slot_5)) {
            LOW32(value_84) = 0;
        } else {
            set_remote_ped_seat(game_global_pointer_4, vehicle_6, *car_copy_6, (int64)(car_copy_6 + 1), value_81);
            ++online_vehicles_int_2cede4;
            network_object_11 = get_network_object_if_entity(game_global_pointer_4);
            LOW8(network_object_11) = network_object_11 == *car_copy_6;
            LOW32(value_84) = network_object_11;
        }
    }
    car_copy_8 = car_copy_18;
    get_entity_coords_3d(*car_copy_18, &text_3);
    current_synced_vehicle_table_7 = synced_vehicle_table;
    value_54 = *((uint32 *)car_copy_8 + 42);
    value_55 = AT(uint32, synced_vehicle_table, 19168) - value_54;
    if (value_55 >= 0x1F4) {
        car_copy_9 = car_copy_18;
        pointer_24 = car_copy_18 + 19;
        if (value_54)
            amount_3 = (float)(sqrtf((float)((float)(*(float *)&text_3 - *((float *)car_copy_18 + 38)) *
                                             (float)(*(float *)&text_3 - *((float *)car_copy_18 + 38))) +
                                     (float)((float)(*((float *)&text_3 + 1) - *((float *)car_copy_18 + 39)) *
                                             (float)(*((float *)&text_3 + 1) - *((float *)car_copy_18 + 39)))) *
                               1000.0) /
                       (float)value_55;
        else
            amount_3 = 99.0;
        *((float *)car_copy_18 + 41) = amount_3;
        *((float *)pointer_24 + 2) = amount_21;
        *pointer_24 = text_3;
        *((uint32 *)car_copy_9 + 42) = AT(uint32, current_synced_vehicle_table_7, 19168);
    }
    distance_4 = get_distance_for_copies((float *)&text_3, (float *)&value_85);
    amount_4 = maxf(distance_4, AT(float, current_synced_vehicle_table_7, 19200));
    *(float *)&vehicle_9 = distance_4;
    AT(float, current_synced_vehicle_table_7, 19200) = amount_4;
    if (remote_body_callback) {
        apply_remote_player_body_2 =
            apply_remote_player_body(request_copy_model_8, value_86, *car_copy_18, (uint64)(car_copy_18 + 1), &value_85);
        distance_4 = *(float *)&vehicle_9;
        apply_remote_player_body_3 = apply_remote_player_body_2;
    } else {
        apply_remote_player_body_3 = 0;
    }
    value_56 = LOW32(amount_23);
    if (distance_4 > 20.0 && !apply_remote_player_body_3) {
        car_copy_10 = car_copy_18;
        tracked_entity_slot = (int128 *)(car_copy_18 + 1);
        call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, (int128 *)(car_copy_18 + 1), 8, (int64 *)&value_85, 0, 0);
        call_native_int(NATIVE_SET_ENTITY_HEADING, tracked_entity_slot, 3, value_56, 0, 0);
        *(int64 *)((char *)car_copy_10 + 172) = 0;
        AT(uint128, car_copy_10, 23) = 0u;
        *((uint8 *)car_copy_10 + 77) = 0;
        ++online_vehicles_int_2cedd8;
        goto LABEL_335;
    }
    value_82 = LOW32(amount_23);
    car_copy_11 = car_copy_18;
    if (((uint8)value_84 & (*((uint8 *)car_copy_18 + 76) == 0)) == 1 && (uint32)is_vehicle_with_physics(*car_copy_18)) {
        *((uint8 *)car_copy_11 + 76) = 1;
        call_native_int(NATIVE_SET_VEHICLE_ENGINE_ON, (int128 *)(car_copy_11 + 1), 5, 1, 1, 0);
        call_native_int(NATIVE_SET_VEHICLE_HANDBRAKE, (int128 *)(car_copy_11 + 1), 3, 0, 0, 0);
    }
    value_57 = *car_copy_11;
    get_entity_forward_heading(*car_copy_11);
    if (!apply_remote_player_body_3) {
        *(float *)&wide_15 = distance_4;
        value_59 = AT(uint64, synced_vehicle_table, 19168);
        LOW32(value_83) = sqrtf((float)(amount_20 * amount_20) + *(float *)&wide_12);
        wrap_angle_to_pi_2 = LOW32(amount_23);
        *(double *)&wrap_angle_to_pi_2 = AS(double, wrap_angle_to_pi(AS(vec_f4, amount_23 - *(float *)&wide_15)));
        wrap_angle_to_pi_3 = wrap_angle_to_pi_2;
        LOW32(wide_3) = 0x7FFFFFFF;
        DWORD1(wide_3) = 0x7FFFFFFF;
        DWORD2(wide_3) = 0x7FFFFFFF;
        HIGH32(wide_3) = 0x7FFFFFFF;
        vector_4 = (Vec128)(wrap_angle_to_pi_3 & wide_3);
        wide_4 = wrap_angle_to_pi_3 & wide_3;
        value_60 = v_cmpltss((Vec128)(uint32)value_83, (Vec128)0x3E99999Au).m128_u8[0] &
                   v_cmpltss((Vec128)(wrap_angle_to_pi_3 & wide_3), (Vec128)0x3E99999Au).m128_u8[0];
        if ((value_60 & 1) != 0) {
            car_copy_12 = car_copy_18;
            vector_3 = (Vec128)(uint32)vehicle_9;
            if (*((uint8 *)car_copy_18 + 78) && (float)(*((float *)car_copy_18 + 17) + -0.1) <= *(float *)&vehicle_9) {
                value_61 = car_copy_18[6];
            } else {
                value_61 = value_59;
                *((uint8 *)car_copy_18 + 78) = 1;
                *((uint32 *)car_copy_12 + 17) = vector_3.m128_i32[0];
                car_copy_12[6] = value_59;
            }
            value_66 = value_59;
            *((uint64 *)&wide_15 + 1) = value_59;
            car_copy_14 = car_copy_12;
            value_63 = (uint64)(value_66 - value_61) >= 0x2BC;
            value_5 = *((uint8 *)car_copy_12 + 98) == 0;
            value_67 = v_cmpltss(vector_3, (Vec128)0x3D75C28Fu).m128_u32[0] & v_cmpltss(vector_4, (Vec128)0x3CA3D70Au).m128_u32[0];
            value_65 = value_67;
            if (value_5) {
                amount_5 = amount_23;
                value_59 = *((uint64 *)&wide_15 + 1);
                value_62 = 0;
            } else {
                value_86 = value_67;
                wide_14 = wrap_angle_to_pi_3;
                wide_13 = wrap_angle_to_pi_3 & wide_3;
                distance_5 = get_distance_for_copies((float *)&value_85, (float *)car_copy_14 + 25);
                value_62 = 1;
                if (distance_5 > 0.059999999) {
                    value_62 = 0;
                    value_63 = 0;
                    *((uint8 *)car_copy_14 + 78) = 0;
                    *((uint8 *)car_copy_14 + 98) = 0;
                }
                amount_5 = amount_23;
                vector_3.m128_i32[0] = vehicle_9;
                wide_4 = wide_13;
                wrap_angle_to_pi_3 = wide_14;
                value_59 = *((uint64 *)&wide_15 + 1);
                value_65 = value_86;
            }
        } else {
            vector_3.m128_i32[0] = vehicle_9;
            car_copy_13 = car_copy_18;
            value_62 = 0;
            value_63 = 0;
            value_64 = v_cmpltss((Vec128)(uint32)vehicle_9, (Vec128)0x3D75C28Fu).m128_u8[0];
            *((uint8 *)car_copy_18 + 98) = 0;
            *((uint8 *)car_copy_13 + 78) = 0;
            value_65 = value_64 & v_cmpltss(vector_4, (Vec128)0x3CA3D70Au).m128_u8[0];
            amount_5 = amount_23;
        }
        if (!value_62 && (value_60 & (value_65 ^ 1) & 1) != 0 && value_63) {
            car_copy_11 = car_copy_18;
            request_copy_model_2 = request_copy_model_8;
            game_global_pointer_4 = (int64)game_global_pointer_6;
            vehicle_6 = (int128 *)vehicle_10;
            *((uint8 *)car_copy_18 + 98) = 1;
            *((float *)car_copy_11 + 27) = amount_22;
            *(int64 *)((char *)car_copy_11 + 100) = value_85;
            if (AT(uint64, request_copy_model_2, 112) != value_57) {
                call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, (int128 *)(car_copy_11 + 1), 8, (int64 *)&value_85, 0, 0);
                call_native_int(NATIVE_SET_ENTITY_HEADING, (int128 *)(car_copy_11 + 1), 3, value_82, 0, 0);
                vector_3.m128_i32[0] = vehicle_9;
            }
            goto LABEL_283;
        }
        if (((uint8)(value_65 | value_63 | value_62) & value_60 & 1) != 0) {
            online_vehicles_int_2cee38 += value_63;
            car_copy_11 = car_copy_18;
            *((float *)car_copy_18 + 16) = amount_5;
            car_copy_11[5] = value_59;
            *((uint8 *)car_copy_11 + 77) = 1;
            *(int64 *)((char *)car_copy_11 + 172) = 0;
            AT(uint128, car_copy_11, 23) = 0u;
            ++online_vehicles_int_2cee30;
            game_global_pointer_4 = (int64)game_global_pointer_6;
            vehicle_6 = (int128 *)vehicle_10;
        LABEL_283:
            value_58 = 1;
            goto LABEL_305;
        }
        car_copy_11 = car_copy_18;
        value_68 = car_copy_18[23];
        value_69 = value_59 - value_68;
        if (value_59 - value_68 < 0)
            amount_6 = (float)((value_69 >> 1) | value_69 & 1) + (float)((value_69 >> 1) | value_69 & 1);
        else
            amount_6 = (float)(int64)value_69;
        amount_7 = 0.1;
        if (value_68)
            amount_7 = amount_6 / 1000.0;
        amount_8 = minf(0.1, amount_7);
        request_copy_model_3 = (Vec128)0x3DCCCCCDu;
        request_copy_model_3.m128_f32[0] = amount_8;
        request_copy_model_4 = request_copy_model_3;
        request_copy_model_4.m128_f32[0] = amount_8 * 6.0;
        LOW32(wide_5) = 0x80000000;
        DWORD1(wide_5) = 0x80000000;
        DWORD2(wide_5) = 0x80000000;
        HIGH32(wide_5) = 0x80000000;
        value_70 = 0;
        car_copy_18[23] = value_59;
        while (value_70 != 8) {
            vector_5 = (Vec128) * (uint32 *)((char *)&value_85 + value_70);
            wide_6 = *(uint32 *)((char *)car_copy_11 + value_70 + 172);
            vector_5.m128_f32[0] =
                (float)((float)(vector_5.m128_f32[0] - *(float *)((char *)&text_3 + value_70)) * 2.0) - *(float *)&wide_6;
            request_copy_model_5 = request_copy_model_4;
            request_copy_model_5.m128_i32[0] = minf(request_copy_model_4.m128_f32[0], vector_5.m128_f32[0]);
            amount_9 = *(float *)&wide_6 + v_blendvps(request_copy_model_5, (Vec128)(*(uint128 *)&request_copy_model_4 ^ wide_5),
                                                      v_cmpltss(vector_5, (Vec128)(*(uint128 *)&request_copy_model_4 ^ wide_5)))
                                               .m128_f32[0];
            *(float *)((char *)car_copy_11 + value_70 + 172) = amount_9;
            *(float *)((char *)&value_79 + value_70) = amount_9 + *(float *)((char *)&value_78 + value_70);
            value_70 += 4;
        }
        vector_6 = (Vec128)LOW32(amount_22);
        vector_7.m128_i32[0] = -1073741824;
        vector_7.m128_i32[1] = -1073741824;
        vector_7.m128_i32[2] = -1073741824;
        vector_7.m128_i32[3] = -1073741824;
        vector_6.m128_f32[0] = amount_22 - amount_21;
        vector_8 = (Vec128)0x40000000u;
        vector_8.m128_i32[0] = minf(2.0, amount_22 - amount_21);
        amount_17 = v_blendvps(vector_8, vector_7, v_cmpltss(vector_6, (Vec128)0xC0000000)).m128_f32[0] + amount_20;
        if (*(float *)&value_83 < 0.30000001) {
            amount_10 = sqrtf((float)(*(float *)&value_79 * *(float *)&value_79) +
                              AS_FLOAT(v_mulps((Vec128)value_79, (Vec128)value_79).m128_i32[1]));
            if (amount_10 > 2.0) {
                vector_9.m128_f32[0] = 2.0 / amount_10;
                vector_9.m128_f32[1] = 2.0 / amount_10;
                vector_9.m128_f32[2] = 2.0 / amount_10;
                vector_9.m128_f32[3] = 2.0 / amount_10;
                value_79 = v_mulps((Vec128)value_79, vector_9).m128_u64[0];
            }
        }
        if (*((uint8 *)car_copy_11 + 77)) {
            value_71 = value_59 - car_copy_11[5];
            if ((uint64)value_71 > 0x63) {
                vector_10 = (Vec128)LOW32(amount_23);
                *(float *)&request_copy_model_8 = amount_8;
                wide_14 = wrap_angle_to_pi_3;
                wide_13 = wide_4;
                *(double *)vector_10.m128_u64 = AS(double, wrap_angle_to_pi(AS(vec_f4, amount_23 - *((float *)car_copy_11 + 16))));
                if (value_71 < 0)
                    amount_11 = (float)(((uint64)value_71 >> 1) | value_71 & 1) + (float)(((uint64)value_71 >> 1) | value_71 & 1);
                else
                    amount_11 = (float)value_71;
                car_copy_11 = car_copy_18;
                vector_3.m128_i32[0] = vehicle_9;
                amount_12 = *(float *)&wide_15;
                LOW32(wide_4) = wide_13;
                LOW32(wrap_angle_to_pi_3) = wide_14;
                request_copy_model_3 = (Vec128)(uint32)request_copy_model_8;
                game_global_pointer_4 = (int64)game_global_pointer_6;
                vector_10.m128_f32[0] = vector_10.m128_f32[0] / (float)(amount_11 / 1000.0);
                wide_7 = LOW32(amount_23);
                *((uint32 *)car_copy_18 + 48) = vector_10.m128_i32[0];
                *((uint32 *)car_copy_11 + 16) = wide_7;
                car_copy_11[5] = value_59;
                goto LABEL_304;
            }
            vector_10 = (Vec128) * ((uint32 *)car_copy_11 + 48);
        } else {
            *((float *)car_copy_11 + 16) = amount_23;
            car_copy_11[5] = value_59;
            *((uint8 *)car_copy_11 + 77) = 1;
            *((uint32 *)car_copy_11 + 48) = 0;
            vector_10 = AS(Vec128, 0u);
        }
        amount_12 = *(float *)&wide_15;
        game_global_pointer_4 = (int64)game_global_pointer_6;
    LABEL_304:
        vehicle_6 = (int128 *)vehicle_10;
        vector_11 = (Vec128)0x40800000u;
        vector_12.m128_i32[0] = -1065353216;
        vector_12.m128_i32[1] = -1065353216;
        vector_12.m128_i32[2] = -1065353216;
        vector_12.m128_i32[3] = -1065353216;
        request_copy_model_6 = request_copy_model_3;
        vector_10.m128_f32[0] = (float)(*(float *)&wrap_angle_to_pi_3 * 4.0) + vector_10.m128_f32[0];
        vector_11.m128_i32[0] = minf(4.0, vector_10.m128_f32[0]);
        vector_13 = v_blendvps(vector_11, vector_12, v_cmpltss(vector_10, (Vec128)0xC0800000));
        vector_11.m128_i32[0] = *((uint32 *)car_copy_11 + 49);
        request_copy_model_7 = request_copy_model_3;
        request_copy_model_7.m128_f32[0] = request_copy_model_3.m128_f32[0] * -8.0;
        vector_13.m128_f32[0] = vector_13.m128_f32[0] - vector_11.m128_f32[0];
        request_copy_model_6.m128_i32[0] = minf(request_copy_model_3.m128_f32[0] * 8.0, vector_13.m128_f32[0]);
        amount_13 = vector_11.m128_f32[0] +
                    v_blendvps(request_copy_model_6, request_copy_model_7, v_cmpltss(vector_13, request_copy_model_7)).m128_f32[0];
        *((float *)car_copy_11 + 49) = amount_13;
        amount_18 = amount_13;
        amount_19 = (float)(*(float *)&wrap_angle_to_pi_3 * 0.5) + amount_12;
        value_58 = (*(float *)&wide_4 < 0.60000002) ^ 3;
        goto LABEL_305;
    }
    vector_3.m128_i32[0] = vehicle_9;
    *(int64 *)((char *)car_copy_11 + 172) = 0;
    AT(uint128, car_copy_11, 23) = 0u;
    *((uint8 *)car_copy_11 + 98) = 0;
    *(uint16 *)((char *)car_copy_11 + 77) = 0;
    value_58 = (apply_remote_player_body_3 != 2) + 1;
LABEL_305:
    *((uint8 *)car_copy_11 + 112) = (apply_remote_player_body_3 | value_58 ^ 1) == 0;
    if (value_58 != 1) {
        value_5 = *((uint8 *)car_copy_11 + 81) == 0;
        LOW32(request_copy_model_8) = value_58;
        if (!value_5) {
            can_task_remote_body_2 = can_task_remote_body(game_global_pointer_4);
            car_copy_15 = car_copy_18;
            if (can_task_remote_body_2) {
                *(uint128 *)vector_18.m256_f32 = *vehicle_6;
                *(uint128 *)&vector_18.m256_f32[4] = AT(uint128, car_copy_18, 1);
                value_76 = 1;
                value_77 = 1;
                call_native_no_result_buffer(NATIVE_TASK_VEHICLE_TEMP_ACTION, &vector_18, 6);
            }
            vector_3.m128_i32[0] = vehicle_9;
            *((uint8 *)car_copy_15 + 81) = 0;
        }
        car_copy_16 = car_copy_18;
        if (!apply_remote_player_body_3) {
            if (*(float *)&wide_12 < 25.0 || vector_3.m128_f32[0] < 3.0) {
                amount_14 = amount_22;
            } else {
                amount_14 = amount_22;
                if (*((float *)car_copy_18 + 41) < 1.0 && fabs(amount_22 - amount_21) < 2.0) {
                    *(float *)&vehicle_9 = amount_22;
                    if ((uint32)(AT(uint32, synced_vehicle_table, 19168) - *((uint32 *)car_copy_18 + 32)) >= 0x7D0) {
                        car_copy_17 = car_copy_18;
                        *((uint32 *)car_copy_18 + 32) = AT(uint32, synced_vehicle_table, 19168);
                        tracked_entity_slot_2 = (int128 *)(car_copy_17 + 1);
                        value_72 =
                            (!*((uint8 *)pointer_26 + 152) || (*((uint8 *)pointer_26 + 154) & 1) == 0) && *((uint8 *)pointer_26 + 19) >= 0;
                        wide_10 = *tracked_entity_slot_2;
                        value_75 = 0;
                        memset(&vector_18, 0, sizeof(vector_18));
                        call_native_with_result(NATIVE_GET_ENTITY_VELOCITY, &wide_10, 3, (char *)&vector_18);
                        if ((float)((float)(vector_18.m256_f32[0] * vector_18.m256_f32[0]) +
                                    (float)(vector_18.m256_f32[1] * vector_18.m256_f32[1])) < 1.0 &&
                            (call_native_int(NATIVE_IS_ENTITY_IN_AIR, tracked_entity_slot_2, 2, 0, 0, 0) & 1) == 0 &&
                            (call_native_no_result_buffer(NATIVE_IS_SCREEN_FADED_OUT, 0, 0) & 1) == 0) {
                            value_74 = 0;
                            if ((call_native_int(NATIVE_HAS_COLLISION_LOADED_AROUND_ENTITY, tracked_entity_slot_2, 2, 0, 0, 0) & 1) != 0) {
                                if ((call_native_int(NATIVE_IS_ENTITY_FROZEN, tracked_entity_slot_2, 2, 0, 0, 0) & 1) != 0) {
                                    call_native_int(NATIVE_FREEZE_ENTITY_POSITION, tracked_entity_slot_2, 3, 0, 0, 0);
                                    value_74 = 1;
                                }
                                if ((call_native_int(NATIVE_IS_ENTITY_STATIC, tracked_entity_slot_2, 2, 0, 0, 0) & 1) != 0) {
                                    call_native_int(NATIVE_SET_ENTITY_DYNAMIC, tracked_entity_slot_2, 3, 1, 0, 0);
                                    value_74 |= 2u;
                                }
                                if (value_72 &&
                                    (call_native_int(NATIVE_IS_VEHICLE_BEING_BROUGHT_TO_HALT, tracked_entity_slot_2, 2, 0, 0, 0) & 1) !=
                                        0) {
                                    call_native_int(NATIVE_STOP_BRINGING_VEHICLE_TO_HALT, tracked_entity_slot_2, 2, 0, 0, 0);
                                    value_74 = 1;
                                }
                                call_native_int(NATIVE_ACTIVATE_PHYSICS, tracked_entity_slot_2, 2, 0, 0, 0);
                                if (value_74)
                                    ++online_vehicles_int_2cee6c;
                            }
                        }
                    }
                    amount_14 = *(float *)&vehicle_9;
                    car_copy_16 = car_copy_18;
                }
            }
            LOW32(wide_8) = 0x7FFFFFFF;
            DWORD1(wide_8) = 0x7FFFFFFF;
            DWORD2(wide_8) = 0x7FFFFFFF;
            HIGH32(wide_8) = 0x7FFFFFFF;
            tracked_entity_slot_3 = (int128 *)(car_copy_16 + 1);
            wide_10 = AT(uint128, car_copy_16, 1);
            value_75 = 0;
            vehicle_9 = wide_8;
            memset(&vector_18, 0, sizeof(vector_18));
            if (fabs(amount_14 - amount_21) < 1.0 && is_copy_dead_long(car_copy_16)) {
                call_native_with_result(NATIVE_GET_ENTITY_VELOCITY, &wide_10, 3, (char *)&vector_18);
                DWORD2(wide_11) = LOW32(vector_18.m256_f32[2]);
                *(uint64 *)&wide_11 = *(uint64 *)vector_18.m256_f32;
                if ((float)(vector_18.m256_f32[2] - vector_18.m256_f32[2]) == 0.0) {
                    vector_14 = (Vec128)LOW32(amount_17);
                    vector_15 = (Vec128)LOW32(amount_17);
                    vector_15.m128_f32[0] = amount_17 + -0.30000001;
                    vector_14.m128_i32[0] = minf(amount_17 + 0.30000001, vector_18.m256_f32[2]);
                    LOW32(amount_17) = v_blendvps(vector_14, vector_15, v_cmpltss((Vec128)DWORD2(wide_11), vector_15)).m128_u32[0];
                }
            }
            call_native_with_position(NATIVE_SET_ENTITY_VELOCITY, tracked_entity_slot_3, 4, (int64 *)&value_79, 0, 0);
            if ((uint32)request_copy_model_8 == 2) {
                text_2 = 0;
                amount_16 = amount_18;
                *(uint128 *)vector_18.m256_f32 = 0u;
                call_native_with_result(NATIVE_GET_ENTITY_ROTATION_VELOCITY, &wide_10, 2, (char *)&vector_18);
                wide_9 = vehicle_9;
                value_73 = 0;
                wide_11 = *(uint128 *)vector_18.m256_f32;
                while (value_73 != 2) {
                    vector_16 = (Vec128) * ((uint32 *)&wide_11 + value_73);
                    vector_17 = vector_16;
                    vector_17.m128_f32[0] = vector_16.m128_f32[0] - vector_16.m128_f32[0];
                    *((uint32 *)&text_2 + value_73++) =
                        v_cmpeqss(vector_17, (Vec128)0LL).m128_u32[0] &
                        v_cmpltss((Vec128)(*(uint128 *)&vector_16 & wide_9), (Vec128)0x40800000u).m128_u32[0] & vector_16.m128_i32[0];
                }
                call_native_with_position(NATIVE_SET_ENTITY_ANGULAR_VELOCITY, tracked_entity_slot_3, 4, &text_2, 0, 0);
            } else {
                call_native_int(NATIVE_SET_ENTITY_HEADING, tracked_entity_slot_3, 3, LOW32(amount_19), 0, 0);
                ++online_vehicles_int_2cee3c;
            }
        }
    } else if ((((uint8)value_80 < 2u) & (uint8)value_84) == 1 && (uint32)can_task_remote_body(game_global_pointer_6) &&
               (!*((uint8 *)car_copy_11 + 81) ||
                (uint32)(AT(uint32, synced_vehicle_table, 19168) - *((uint32 *)car_copy_11 + 29)) >= 0xFA)) {
        *(uint128 *)vector_18.m256_f32 = *(uint128 *)vehicle_10->m256_f32;
        *(uint128 *)&vector_18.m256_f32[4] = AT(uint128, car_copy_11, 1);
        value_76 = 1;
        value_77 = 500;
        call_native_no_result_buffer(NATIVE_TASK_VEHICLE_TEMP_ACTION, &vector_18, 6);
        *((uint8 *)car_copy_11 + 81) = 1;
        *((uint32 *)car_copy_11 + 29) = AT(uint32, synced_vehicle_table, 19168);
        ++online_vehicles_int_2cee4c;
    }
LABEL_335:
    pointer_25 = pointer_26;
    LOW32(value_1) = 0;
    if (!is_player_pose_missing(*(uint8 *)pointer_26)) {
        LOW32(value_1) = 1;
        if (*((uint8 *)pointer_25 + 152)) {
            if ((*((uint8 *)pointer_25 + 155) & 1) != 0 && !AT(uint8, player_vehicle_slot_7, 12))
                return get_network_object_if_entity(game_global_pointer_6) != 0;
        }
    }
    return (uint32)value_1;
}

// Applies lights, doors, windows and damage to a remote car.
int64 apply_vehicle_state(int64 radio_station_list, int128 *pointer_1, int *pointer_2) {
    int64 result, keyed_table_entry, keyed_table_entry_2, keyed_table_entry_3, keyed_table_entry_4, value_12, radio_station_list_2,
        value_18, value_21, value_22, value_23, value_24, radio_station_list_3, keyed_table_entry_5;
    int64 value_25, value_26, value_27, value_28, value_31;
    char value_1, value_2, value_3, value_9, value_10, value_11, value_30;
    int convertible_roof_state, value_4, value_6, memcmp_2, value_13, value_14, value_15, value_16, value_17, value_19, value_20, value_29;
    int16 value_5;
    uint8 value_7, value_8;
    int128 wide_1;
    uint64 *pointer_3;
    int128 *pointer_4;

    pointer_4 = pointer_1;
    result = is_vehicle_with_physics(radio_station_list);
    if (!(uint32)result)
        return result;
    value_1 = *((uint8 *)pointer_2 + 1);
    keyed_table_entry = find_keyed_table_entry(synced_vehicle_table + 43824, radio_station_list, 0);
    keyed_table_entry_2 = keyed_table_entry;
    if (!keyed_table_entry || (value_2 = AT(uint8, keyed_table_entry, 30)) == 0) {
        value_2 = (call_native_int(NATIVE_IS_VEHICLE_A_CONVERTIBLE, pointer_4, 3, 0, 0, 0) & 1) + 1;
        if (keyed_table_entry_2) {
        LABEL_7:
            AT(uint8, keyed_table_entry_2, 30) = value_2;
            goto LABEL_8;
        }
        keyed_table_entry_3 = find_keyed_table_entry(synced_vehicle_table + 43824, radio_station_list, 1);
        if (keyed_table_entry_3) {
            AT(uint32, keyed_table_entry_3, 24) = 0;
            keyed_table_entry_2 = keyed_table_entry_3;
            AT(uint16, keyed_table_entry_3, 28) = -1286;
            goto LABEL_7;
        }
    }
LABEL_8:
    convertible_roof_state = 3;
    if (value_2 == 2 && has_vehicle_component(radio_station_list))
        convertible_roof_state = call_native_int(NATIVE_GET_CONVERTIBLE_ROOF_STATE, pointer_4, 2, 0, 0, 0);
    value_3 = ((uint32)(convertible_roof_state - 1) < 2) << 6;
    if (convertible_roof_state == 3)
        value_3 = value_1 & 0x40;
    keyed_table_entry_4 = find_keyed_table_entry(synced_vehicle_table + 43824, radio_station_list, 0);
    pointer_3 = &data_273024;
    if (keyed_table_entry_4)
        pointer_3 = (uint64 *)(keyed_table_entry_4 + 24);
    LOW32(value_28) = *(uint32 *)pointer_3;
    WORD2(value_28) = *((uint16 *)pointer_3 + 2);
    BYTE1(value_28) = value_3 | BYTE1(value_28) & 0xBF;
    result = memcmp(&value_28, pointer_2, 6u);
    if ((uint32)result) {
        keyed_table_entry_5 = keyed_table_entry_4;
        radio_station_list_3 = radio_station_list;
        set_car_copy_frozen(radio_station_list, 1);
        WORD2(value_31) = WORD2(value_28);
        LOW32(value_31) = value_28;
        LOW32(value_27) = *pointer_2;
        value_4 = BYTE1(value_28) & 0xBF;
        value_5 = *((uint16 *)pointer_2 + 2);
        BYTE1(value_31) = BYTE1(value_28) & 0xBF;
        WORD2(value_27) = value_5;
        value_6 = BYTE1(value_27);
        BYTE1(value_27) &= ~0x40u;
        if ((uint32)memcmp(&value_27, &data_273024, 6u) || (memcmp_2 = memcmp(&value_31, &data_273024, 6u), value_10 = 1, !memcmp_2)) {
            value_7 = BYTE4(value_31);
            if ((uint32)BYTE4(value_31) + 8 > *((uint8 *)pointer_2 + 4)) {
                value_8 = BYTE5(value_31);
                if ((uint32)BYTE5(value_31) + 8 > *((uint8 *)pointer_2 + 5) && (value_4 & ~value_6) == 0 &&
                    (BYTE2(value_31) & ~BYTE2(value_27)) == 0) {
                    value_25 = BYTE2(value_31);
                    value_9 = 0;
                    if ((BYTE3(value_31) & ~BYTE3(value_27)) == 0) {
                        value_26 = BYTE3(value_31);
                        goto LABEL_25;
                    }
                }
            }
            value_10 = 0;
        }
        value_9 = value_10;
        value_26 = 0;
        call_native_int(NATIVE_SET_VEHICLE_FIXED, pointer_4, 2, 0, 0, 0);
        LOW32(value_31) = 0;
        WORD2(value_31) = -1286;
        value_8 = -6;
        value_25 = 0;
        LOW8(value_4) = 0;
        value_7 = -6;
    LABEL_25:
        value_11 = *((uint8 *)pointer_2 + 1) & 0x40;
        if (value_3 != value_11) {
            value_12 = NATIVE_LOWER_CONVERTIBLE_ROOF;
            if (!value_11)
                value_12 = NATIVE_RAISE_CONVERTIBLE_ROOF;
            call_native_int(value_12, pointer_4, 3, 0, 0, 0);
        }
        if (value_9) {
        LABEL_30:
            radio_station_list_2 = radio_station_list_3;
            set_car_copy_frozen(radio_station_list_3, 0);
            result = keyed_table_entry_5;
            if (keyed_table_entry_5 || (result = find_keyed_table_entry(synced_vehicle_table + 43824, radio_station_list_2, 1)) != 0) {
                AT(uint16, result, 28) = *((uint16 *)pointer_2 + 2);
                AT(uint32, result, 24) = *pointer_2;
            }
            ++online_vehicles_int_2cee0c;
            return result;
        }
        value_13 = *((uint8 *)pointer_2 + 4);
        if (value_13 + 8 <= (uint32)value_7)
            call_native_int(NATIVE_SET_VEHICLE_BODY_HEALTH, pointer_4, 3, AS_UINT32((float)(uint8)value_13 / 250.0), 0, 0);
        value_14 = *((uint8 *)pointer_2 + 5);
        if (value_14 + 8 <= (uint32)value_8)
            call_native_int(NATIVE_SET_VEHICLE_ENGINE_HEALTH, pointer_4, 3,
                            AS_UINT32((float)((float)((float)(uint8)value_14 / 250.0) * 0.2) + 0.80000001), 0, 0);
        value_15 = (uint8)value_25;
        value_16 = (uint8)value_26;
        value_17 = (uint8)value_4;
        value_18 = 0;
        value_29 = value_17;
        value_30 = value_31;
        while (1) {
            if (value_18 == 6)
                goto LABEL_30;
            value_19 = 1 << value_18;
            value_20 = *((uint8 *)pointer_2 + 1);
            if (_bittest(&value_20, value_18)) {
                if ((value_29 & value_19) == 0)
                    break;
            }
            if ((value_20 & value_19) == 0 && ((uint8)value_19 & (uint8)(value_30 ^ *(uint8 *)pointer_2)) != 0) {
                if ((*(uint8 *)pointer_2 & (uint8)value_19) != 0) {
                    call_native_int(NATIVE_SET_VEHICLE_DOOR_OPEN, pointer_4, 5, value_18, 0, 0);
                    goto LABEL_49;
                }
                value_21 = NATIVE_SET_VEHICLE_DOOR_SHUT;
                goto LABEL_44;
            }
        LABEL_49:
            if ((value_15 & value_19) == 0 && ((uint8)value_19 & *((uint8 *)pointer_2 + 2)) != 0) {
                wide_1 = *pointer_4;
                value_22 = value_18;
                value_23 = 0;
                value_24 = 1148846080;
                call_native_no_result_buffer(NATIVE_SET_VEHICLE_TYRE_BURST, &wide_1, 5);
            }
            if ((value_16 & value_19) == 0 && (*((uint8 *)pointer_2 + 3) & (uint8)value_19) != 0)
                call_native_int(NATIVE_REMOVE_VEHICLE_WINDOW, pointer_4, 3, value_18, 0, 0);
            ++value_18;
        }
        value_21 = NATIVE_SET_VEHICLE_DOOR_BROKEN;
    LABEL_44:
        call_native_int(value_21, pointer_4, 4, value_18, 0, 0);
        goto LABEL_49;
    }
    return result;
}

// Toggles a physics property of a known car copy.
int64 set_car_copy_frozen(int64 radio_station_list, int arg_1) {
    int64 result;

    result = (int64)find_car_copy_record(radio_station_list);
    if (result) {
        if (!AT(uint8, result, 37))
            return set_copy_invincible(result + 8, arg_1 ^ 1u);
    }
    return result;
}

// ============================================================================
//  Finding Copies
// ============================================================================

// Finds or creates a player's vehicle control record.
uint64 find_player_vehicle_record(char arg_1, int arg_2) {
    int value_1, value_2;
    int64 current_online_control_state, value_3;
    uint64 result;
    uint8 *current_online_control_state_2;

    value_1 = -1;
    current_online_control_state = online_control_state;
    result = 0;
    current_online_control_state_2 = (uint8 *)online_control_state;
    while (arg_1 && result <= 0x1F) {
        if (*current_online_control_state_2 == arg_1)
            return result;
        value_2 = value_1;
        if (!*current_online_control_state_2)
            value_2 = result;
        if (value_1 < 0)
            value_1 = value_2;
        ++result;
        current_online_control_state_2 += 176;
    }
    result = -1;
    if (arg_2 && value_1 >= 0) {
        value_3 = 176LL * (uint32)value_1;
        AT(uint128, online_control_state, value_3) = 0u;
        *(uint128 *)(current_online_control_state + value_3 + 16) = 0u;
        *(uint128 *)(current_online_control_state + value_3 + 144) = 0u;
        *(uint128 *)(current_online_control_state + value_3 + 160) = 0u;
        *(uint128 *)(current_online_control_state + value_3 + 128) = 0u;
        *(uint128 *)(current_online_control_state + value_3 + 144) = 0u;
        *(uint128 *)(current_online_control_state + value_3 + 96) = 0u;
        *(uint128 *)(current_online_control_state + value_3 + 112) = 0u;
        *(uint128 *)(current_online_control_state + value_3 + 64) = 0u;
        *(uint128 *)(current_online_control_state + value_3 + 80) = 0u;
        *(uint128 *)(current_online_control_state + value_3 + 32) = 0u;
        *(uint128 *)(current_online_control_state + value_3 + 48) = 0u;
        AT(uint8, current_online_control_state, value_3) = arg_1;
        return (uint32)value_1;
    }
    return result;
}

// Returns the car copy record of a player number.
int64 find_car_copy_of_player(int arg_1) {
    int64 result, i;

    if (!arg_1)
        return 0;
    result = 0;
    for (i = 0; i != 6400; i += 200) {
        if (*(uint8 *)(synced_vehicle_table + i + 72) && *(uint8 *)(synced_vehicle_table + i + 79) == (uint8)arg_1)
            return i + synced_vehicle_table;
    }
    return result;
}

// Looks up a car id in a list and returns its handle.
int64 find_recent_car_entry(int16 arg_1, int arg_2, uint64 *pointer_1) {
    int64 current_synced_vehicle_table, value_1, result;

    current_synced_vehicle_table = synced_vehicle_table;
    value_1 = 0;
    result = 0;
    while (32LL * (AT(uint32, synced_vehicle_table, 232752) & (uint32) ~(AT(int, synced_vehicle_table, 232752) >> 31)) != value_1) {
        if (*(uint16 *)(synced_vehicle_table + value_1 + 225608) == arg_1 &&
            (!arg_2 || (*(uint8 *)(synced_vehicle_table + value_1 + 225610) & 1) != 0)) {
            *pointer_1 = *(uint64 *)(synced_vehicle_table + value_1 + 225592);
            pointer_1[1] = *(uint64 *)(current_synced_vehicle_table + value_1 + 225600);
            return *(uint64 *)(current_synced_vehicle_table + value_1 + 225584);
        }
        value_1 += 32;
    }
    return result;
}

// Fills a list of synced vehicle copies with handles and state bits.
int64 list_shared_vehicles(int64 arg_1, int arg_2) {
    int value_1, value_2, is_remote_entity_still_ours_2;
    uint32 i;
    int64 value_3, car_copy, value_4;
    uint16 value_5, value_9;
    bool value_6, value_7;
    char value_8;

    value_1 = arg_2;
    value_2 = 0;
    for (i = 0; world_copy_table && i <= 0x1FF && value_2 < value_1; ++i) {
        value_3 = 304LL * (uint8)i;
        if ((uint8)(*(uint8 *)(world_copy_table + value_3 + 108430) - 1) <= 1u) {
            car_copy = world_copy_table + value_3 + 108160;
            if (i >= 0x100 != *(uint16 *)(world_copy_table + value_3 + 108428) >= 0xF000u) {
                is_remote_entity_still_ours_2 = is_remote_entity_still_ours((int64 *)car_copy);
                value_4 = 32LL * value_2;
                AT(uint64, arg_1, value_4) = *(uint64 *)car_copy;
                *(uint64 *)(arg_1 + value_4 + 8) = AT(uint64, car_copy, 8);
                *(uint64 *)(arg_1 + value_4 + 16) = AT(uint64, car_copy, 16);
                value_5 = AT(uint16, car_copy, 268);
                *(uint16 *)(arg_1 + value_4 + 24) = value_5;
                if (is_remote_entity_still_ours_2) {
                    value_6 = 1;
                    value_9 = value_5;
                    if (!AT(uint64, car_copy, 32))
                        value_6 = AT(uint8, car_copy, 75) != 0;
                    value_7 = value_6 + 2 * is_copy_dead_long(car_copy);
                    value_8 = value_7 | (4 * should_copy_be_wreck(car_copy, value_9 >= 0xF000u));
                    value_1 = arg_2;
                } else {
                    value_8 = 0;
                }
                ++value_2;
                *(uint8 *)(arg_1 + value_4 + 26) = value_8;
            }
        }
    }
    return (uint32)value_2;
}

// Counts vehicle index entries with a given state.
int64 count_copies_of_state(uint32 arg_1) {
    return count_or_find_free_index(world_copy_table + 186816, 0x100u, arg_1);
}

// Finds the vehicle record with an owner and id.
int64 find_vehicle_copy_by_id(uint32 arg_1, uint32 arg_2) {
    int64 current_world_copy_table, packed_id_index, result, value_2;
    bool value_1;

    current_world_copy_table = world_copy_table;
    packed_id_index = (int)find_packed_id_index(world_copy_table + 186816, 256, arg_2, arg_1);
    result = 0;
    value_1 = (int)packed_id_index < 0;
    value_2 = current_world_copy_table + 304 * packed_id_index + 108160;
    if (!value_1)
        return value_2;
    return result;
}

// Counts vehicle copies of states one to three.
int64 count_all_vehicle_copies(void) {
    int copies, value_1;

    copies = count_copies_of_state(1u);
    value_1 = copies + count_copies_of_state(2u);
    return value_1 + (uint32)count_copies_of_state(3u);
}

// Returns the state three record holding an entity.
char *find_vehicle_copy_of_entity(int64 vehicle) {
    int64 value_1, i;
    char *result;

    value_1 = world_copy_table + 108160;
    result = 0;
    for (i = 0; i != 77824; i += 304) {
        if (*(uint8 *)(value_1 + i + 270) == 3 && AT(uint64, value_1, i) == vehicle)
            return (char *)(i + value_1);
    }
    return result;
}

// Finds the vehicle copy addressed by an event, nearest if several.
int64 find_target_vehicle_copy(int64 arg_1) {
    int64 value_1, vehicle_copy_2, value_5, current_world_copy_table;
    int is_whole_number_float_2, value_2;
    uint16 value_3;
    uint32 value_4;
    float distance, amount_1;
    int64 *vehicle_copy;
    float buffer_1[3];
    float buffer_2[3];

    if ((AT(uint8, arg_1, 3) & 0x10) != 0) {
        amount_1 = AT(float, arg_1, 32);
        is_whole_number_float_2 = ((long (*)())is_whole_number_float)();
        value_2 = (int)amount_1;
        if (!is_whole_number_float_2)
            LOW16(value_2) = 0;
        value_3 = 0;
        if (amount_1 <= 65535.0)
            value_3 = value_2;
        value_4 = value_3;
        vehicle_copy = (int64 *)find_vehicle_copy_by_id(value_3, 1u);
        if (!vehicle_copy) {
            vehicle_copy = (int64 *)find_vehicle_copy_by_id(value_4, 2u);
            if (!vehicle_copy)
                return 0;
        }
        vehicle_copy_2 = (int64)vehicle_copy;
        value_1 = 0;
        if ((uint32)is_remote_entity_still_ours(vehicle_copy))
            return vehicle_copy_2;
    } else {
        if (AT(uint8, world_copy_table, 376696))
            return 0;
        convert_position_to_floats(arg_1, buffer_1);
        value_5 = 108160;
        value_1 = 0;
        amount_1 = 3.0;
        while (value_5 != 185984) {
            if (*(uint8 *)(world_copy_table + value_5 + 270) == 1 && (*(uint8 *)(world_copy_table + value_5 + 203) & 1) != 0) {
                if ((uint32)is_remote_entity_still_ours((int64 *)(value_5 + world_copy_table))) {
                    current_world_copy_table = world_copy_table;
                    convert_position_to_floats(world_copy_table + value_5 + 200, buffer_2);
                    distance = get_distance_for_sync(buffer_2, buffer_1);
                    if (amount_1 > distance) {
                        amount_1 = distance;
                        value_1 = value_5 + current_world_copy_table;
                    }
                }
            }
            value_5 += 304;
        }
    }
    return value_1;
}

// Returns the age of an update, capped at 1.5 seconds.
int64 get_update_age_seconds(int64 car_copy, int session_time_us, float *pointer_1) {
    int value_1;
    int64 result;

    value_1 = session_time_us - AT(uint32, car_copy, 240);
    result = 4294966296LL;
    if (value_1 >= -999)
        result = (uint32)value_1;
    if ((int)result >= 10000)
        result = 10000;
    *pointer_1 = minf((float)(int)result * 0.001, 1.5);
    return result;
}

// Finds, or creates, the 96-byte vehicle record of a player id.
uint8 *get_player_vehicle_slot(char arg_1, int arg_2) {
    uint64 i;
    uint8 *result;
    char *text_1;
    char *text_2;

    result = (uint8 *)(synced_vehicle_table + 16000);
    text_1 = 0;
    for (i = 0; arg_1 && i <= 0x1F; ++i) {
        if (*result == arg_1)
            return result;
        text_2 = 0;
        if (!*result)
            text_2 = result;
        if (!text_1)
            text_1 = text_2;
        result += 96;
    }
    if (arg_2 && text_1) {
        *(uint128 *)text_1 = 0u;
        *((uint128 *)text_1 + 1) = 0u;
        *((uint128 *)text_1 + 4) = 0u;
        *((uint128 *)text_1 + 5) = 0u;
        *((uint128 *)text_1 + 2) = 0u;
        *((uint128 *)text_1 + 3) = 0u;
        *text_1 = arg_1;
    }
    result = 0;
    if (arg_2)
        return text_1;
    return result;
}

// Counts the listed entries, capped at 224, and stores the number.
int64 count_synced_vehicles(void) {
    int value_1, list_shared_vehicles_2, value_2;
    int64 result;

    if (list_shared_vehicles_callback) {
        value_1 = 224;
        list_shared_vehicles_2 = list_shared_vehicles(synced_vehicle_table + 225584, 224);
        value_2 = list_shared_vehicles_2 & ~(list_shared_vehicles_2 >> 31);
        if (value_2 < 224)
            value_1 = value_2;
    } else {
        value_1 = 0;
    }
    result = synced_vehicle_table;
    AT(uint32, synced_vehicle_table, 232752) = value_1;
    return result;
}

// Returns the copy record of a vehicle if it is still the same one. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
char *find_car_copy_record(int64 entity) {
    int64 value_1;
    int value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!entity)
        return 0;
    value_2 = HIGH32(value_1);
    if (is_live_vehicle_pointer(entity, &value_2))
        return search_car_copy_table(entity, value_2);
    else
        return 0;
}

// Searches 64 copy records by vehicle and generation.
char *search_car_copy_table(int64 arg_1, int arg_2) {
    int64 i;
    char *result;

    result = 0;
    if (arg_1) {
        for (i = 0; i != 2560; i += 40) {
            if (*(uint64 *)((char *)&car_copy_table + i) == arg_1 && *(uint32 *)((char *)&car_copy_table + i + 32) == arg_2)
                return (char *)&car_copy_table + i;
        }
    }
    return result;
}

// Picks a slot for a vehicle in a 160-entry table.
int64 find_vehicle_record_slot(int16 arg_1, int64 radio_station_list) {
    int64 current_online_part_cache, result, current_online_part_cache_2, current_online_part_cache_3;
    uint64 value_1;

    current_online_part_cache = online_part_cache;
    result = 0;
    value_1 = 0;
    current_online_part_cache_2 = 0;
    while (value_1 != 160 && *(uint64 *)current_online_part_cache != radio_station_list) {
        if (*(uint64 *)current_online_part_cache) {
            if (AT(uint16, current_online_part_cache, 24) == arg_1)
                current_online_part_cache_2 = current_online_part_cache;
            current_online_part_cache_3 = 0;
        } else {
            current_online_part_cache_3 = current_online_part_cache;
        }
        if (!result)
            result = current_online_part_cache_3;
        ++value_1;
        current_online_part_cache += 48;
    }
    if (current_online_part_cache_2)
        result = current_online_part_cache_2;
    if (value_1 < 0xA0)
        return current_online_part_cache;
    return result;
}

// ============================================================================
//  Creating Copies
// ============================================================================

// Returns the game's vehicle limit plus the menu's added amount.
int64 get_free_vehicle_budget(void) {
    uint32 value_1, value_2;
    int64 game_global_pointer;
    int is_valid, value_3;

    value_1 = (*(uint64 *)GAME_D064B00);
    game_global_pointer = read_game_global_pointer(GAME_D036160);
    is_valid = is_valid_pointer(game_global_pointer);
    value_2 = 0;
    value_3 = 0;
    if (is_valid)
        value_3 = AT(uint32, game_global_pointer, 100);
    if (value_1 < 0x80000001)
        value_2 = value_1;
    return value_3 + value_2;
}

// Counts vehicles held for others and adjusts the added vehicle limit.
int64 update_borrowed_vehicle_budget(int64 arg_1, int arg_2) {
    bool value_1, value_4;
    int64 value_2, result;
    uint64 value_3;
    int value_5;
    int value_6;

    value_1 = arg_2 != 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = value_1 && arg_1 != 0;
    result = 0;
    while (value_3 < 0x100 && value_4) {
        value_5 = 0;
        if (*(uint32 *)(arg_1 + 4 * value_3 + 416768)) {
            if (*(uint32 *)(world_copy_table + 4 * value_3 + 186816))
                value_5 = *(uint16 *)((char *)0x1A78CLL + 4 * value_2 + world_copy_table) < 0xF000u;
        }
        result = (uint32)(value_5 + result);
        ++value_3;
        value_2 += 76;
    }
    if (arg_1 && (uint32)result != AT(uint32, arg_1, 418688)) {
        value_6 = 0;
        if ((*(uint64 *)GAME_D064B00) < 0x80000001)
            value_6 = (*(uint64 *)GAME_D064B00);
        result = (uint32)(result - AT(uint32, arg_1, 418688));
        if ((int)result >= value_6)
            result = (uint32)value_6;
        atomic_add((volatile int32 *)GAME_D064B00, -(int)result);
        AT(uint32, arg_1, 418688) += result;
    }
    return result;
}

// Writes a copy's entity index into the shared table.
int64 publish_vehicle_copy_id(uint8 *pointer_1, int64 arg_1) {
    int value_1;
    int64 result;

    value_1 = 0;
    if (pointer_1[72] && !pointer_1[272])
        value_1 = *(uint32 *)(*(uint64 *)pointer_1 + 156LL);
    result = (pointer_1 - (uint8 *)&remote_entity_slots - 1344) / 70;
    *(uint32 *)((char *)0x65BD0LL + AT(uint64, arg_1, 136) + result) = value_1;
    return result;
}

// Returns a record's data block, allocating one within the sender's quota.
int64 get_or_alloc_part_block(int64 arg_1, int64 arg_2) {
    int64 value_1, current_online_receive_state;
    uint32 value_2;
    int16 value_3;
    uint16 value_4;

    value_1 = AT(uint8, arg_1, 2);
    if (AT(uint8, arg_1, 2)) {
        value_2 = 96;
        if ((uint8)value_1 == AT(uint8, online_receive_state, 615829))
            value_2 = 330;
    } else {
        value_2 = 330;
    }
    if (*(uint16 *)arg_1 < 0x19u || *(uint16 *)(arg_1 + 2LL * (uint32)arg_2 + 4))
        return get_part_data_block((uint16 *)arg_1, arg_2);
    current_online_receive_state = online_receive_state;
    value_3 = AT(uint16, online_receive_state, 609768);
    if (!value_3 || value_2 <= *(uint16 *)((char *)0x94DEALL + 2 * value_1 + online_receive_state))
        return 0;
    value_4 = value_3 - 1;
    AT(uint16, online_receive_state, 609768) = value_4;
    *(uint16 *)(arg_1 + 2LL * (uint32)arg_2 + 4) = *(uint16 *)((char *)0x945E8LL + 2 * value_4 + current_online_receive_state) + 1;
    ++*(uint16 *)((char *)0x94DEALL + 2 * value_1 + current_online_receive_state);
    return get_part_data_block((uint16 *)arg_1, arg_2);
}

// Returns a cleared free vehicle record, counting failures.
int64 alloc_vehicle_copy_record(void) {
    int64 current_world_copy_table;
    int or_find_free_index;

    current_world_copy_table = world_copy_table;
    or_find_free_index = count_or_find_free_index(world_copy_table + 186816, 0x100u, -1);
    if (or_find_free_index < 0) {
        ++*(uint32 *)((char *)0xA408CLL + current_world_copy_table);
        return 0;
    } else {
        memset((void *)(current_world_copy_table + 304LL * (uint32)or_find_free_index + 108160), 0, 0x130u);
        return current_world_copy_table + 304LL * (uint32)or_find_free_index + 108160;
    }
}

// Adopts a matching car or creates a new copy for a received vehicle.
void create_or_adopt_vehicle_copy(int64 arg_1, uint16 *pointer_1) {
    int value_1, refresh_player_position_table_2, entity_model_hash, value_6, is_point_in_vehicle_way_2, refresh_player_position_table_3,
        value_13, value_15, value_17;
    int64 vehicle_copy_record_2, value_4, vehicle, vehicle_2, ped, vehicle_copy_record_3, value_5, current_online_player_table, value_9,
        value_11, vehicle_3, vehicle_4, vehicle_5, value_14;
    int64 value_16;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    bool value_2;
    uint32 value_3, value_10;
    float distance, amount_1, amount_2, amount_3, amount_4, amount_5;
    uint64 value_7, value_8, value_12;
    void *vehicle_copy_record;
    char *vehicle_copy;
    int16 *pointer_2;
    uint8 *pointer_3;
    float buffer_1[3];
    char *vehicle_copy_2;
    float buffer_2[3];
    uint16 *pointer_4;

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_11 = 0;
    if ((*((uint8 *)pointer_1 + 3) & 2) == 0) {
        value_1 = AT(uint32, world_copy_table, 376748);
        if ((uint32)allow_create_attempt_now(*pointer_1)) {
            convert_position_to_floats(pointer_1, buffer_2);
            vehicle_copy_record = (void *)alloc_vehicle_copy_record();
            if (vehicle_copy_record) {
                vehicle_copy_record_2 = (int64)vehicle_copy_record;
                if ((uint32)adopt_pending_vehicle_copy(*((uint32 *)pointer_1 + 1), buffer_2, vehicle_copy_record)) {
                    set_vehicle_copy_state(vehicle_copy_record_2, 2, *pointer_1);
                    wide_2 = *((uint128 *)pointer_1 + 1);
                    wide_1 = *(uint128 *)pointer_1;
                    wide_3 = *((uint128 *)pointer_1 + 3);
                    AT(uint128, vehicle_copy_record_2, 232) = *((uint128 *)pointer_1 + 2);
                    AT(uint128, vehicle_copy_record_2, 248) = wide_3;
                    AT(uint128, vehicle_copy_record_2, 200) = wide_1;
                    AT(uint128, vehicle_copy_record_2, 216) = wide_2;
                    AT(uint32, vehicle_copy_record_2, 264) = value_1;
                    AT(uint8, vehicle_copy_record_2, 271) = AT(uint8, vehicle_copy_record_2, 75) == 0;
                    AT(uint8, vehicle_copy_record_2, 274) = 1;
                    add_copy_to_index(*(uint64 *)vehicle_copy_record_2);
                    return;
                }
            }
            if (!is_spawn_spot_occupied(arg_1, pointer_1, buffer_2, 1, online_vehicles_data_2437f8[*pointer_1 < 0xF000u])) {
                value_2 = *pointer_1 < 0xF000u;
                value_15 = value_1;
                value_16 = arg_1;
                pointer_4 = pointer_1;
                value_3 = 0;
                amount_5 = online_vehicles_data_2434e0[value_2];
                refresh_player_position_table_2 = refresh_player_position_table();
                value_14 = 0;
                vehicle_5 = 0;
                while (refresh_player_position_table_2 != value_3) {
                    if (is_player_near_point(value_3, buffer_2, amount_5, value_4)) {
                        vehicle = get_vehicle_by_pool_index(value_3);
                        if (vehicle) {
                            vehicle_2 = vehicle;
                            if (vehicle != AT(uint64, value_16, 112)) {
                                entity_model_hash = get_entity_model_hash(vehicle);
                                if (*((uint32 *)pointer_4 + 1) == entity_model_hash) {
                                    vehicle_copy = find_vehicle_copy_of_entity(vehicle_2);
                                    if (vehicle_copy || !(uint32)is_entity_excluded_from_sync(vehicle_2)) {
                                        vehicle_copy_2 = vehicle_copy;
                                        get_entity_coords_3d(vehicle_2, buffer_1);
                                        distance = get_distance_for_sync(buffer_1, buffer_2);
                                        if (amount_5 > distance) {
                                            amount_5 = distance;
                                            vehicle_5 = vehicle_2;
                                            value_14 = (int64)vehicle_copy_2;
                                        }
                                    }
                                }
                            }
                        }
                    }
                    ++value_3;
                }
                ped = vehicle_5;
                vehicle_copy_record_3 = value_14;
                if (vehicle_5 == 0 || value_14 != 0) {
                    value_17 = 0;
                    pointer_2 = (int16 *)pointer_4;
                    value_5 = value_16;
                    value_6 = value_15;
                    if (!vehicle_5)
                        goto LABEL_30;
                } else {
                    pointer_2 = (int16 *)pointer_4;
                    value_5 = value_16;
                    value_6 = value_15;
                    if (*pointer_4 > 0xEFFFu || (uint32)is_entity_in_exempt_list(vehicle_5) || is_entity_type_state_three(ped))
                        return;
                    value_17 = 0;
                }
                if (is_live_vehicle_pointer(ped, &value_17)) {
                    if (vehicle_copy_record_3) {
                        AT(uint64, vehicle_copy_record_3, 192) = 0;
                        AT(uint128, vehicle_copy_record_3, 160) = 0u;
                        AT(uint128, vehicle_copy_record_3, 176) = 0u;
                        AT(uint128, vehicle_copy_record_3, 128) = 0u;
                        AT(uint128, vehicle_copy_record_3, 144) = 0u;
                        AT(uint128, vehicle_copy_record_3, 96) = 0u;
                        AT(uint128, vehicle_copy_record_3, 112) = 0u;
                        AT(uint128, vehicle_copy_record_3, 64) = 0u;
                        AT(uint128, vehicle_copy_record_3, 80) = 0u;
                        AT(uint128, vehicle_copy_record_3, 32) = 0u;
                        AT(uint128, vehicle_copy_record_3, 48) = 0u;
                        *(uint128 *)vehicle_copy_record_3 = 0u;
                        AT(uint128, vehicle_copy_record_3, 16) = 0u;
                    LABEL_29:
                        set_vehicle_copy_state(vehicle_copy_record_3, 2, (uint16)*pointer_2);
                        wide_5 = *((uint128 *)pointer_2 + 1);
                        wide_4 = *(uint128 *)pointer_2;
                        wide_6 = *((uint128 *)pointer_2 + 3);
                        AT(uint128, vehicle_copy_record_3, 232) = *((uint128 *)pointer_2 + 2);
                        AT(uint128, vehicle_copy_record_3, 248) = wide_6;
                        AT(uint128, vehicle_copy_record_3, 200) = wide_4;
                        AT(uint128, vehicle_copy_record_3, 216) = wide_5;
                        AT(uint32, vehicle_copy_record_3, 264) = value_6;
                        AT(uint8, vehicle_copy_record_3, 72) = 1;
                        *(uint64 *)vehicle_copy_record_3 = ped;
                        AT(uint32, vehicle_copy_record_3, 56) = value_17;
                        AT(uint32, vehicle_copy_record_3, 60) = *((uint32 *)pointer_2 + 1);
                        AT(uint64, vehicle_copy_record_3, 24) = AT(uint64, synced_vehicle_table, 19168);
                        AT(uint8, vehicle_copy_record_3, 73) = 1;
                        AT(uint8, vehicle_copy_record_3, 75) = 1;
                        get_entity_script_handle(ped, vehicle_copy_record_3 + 8);
                        add_copy_to_index(ped);
                        ++AT(uint32, world_copy_table, 671632);
                        return;
                    }
                    vehicle_copy_record_3 = alloc_vehicle_copy_record();
                    if (vehicle_copy_record_3)
                        goto LABEL_29;
                }
            LABEL_30:
                if ((uint32)is_model_ready_for_copy(value_5, pointer_2, AT(uint32, world_copy_table, 376728))) {
                    value_7 = v_cvtpd2ps(AT(Vec128, value_5, 72)).m128_u64[0];
                    LOW16(amount_5) = *pointer_2;
                    value_12 = value_7;
                    *(float *)&value_7 = AT(double, value_5, 88);
                    value_13 = value_7;
                    is_point_in_vehicle_way_2 = is_point_in_vehicle_way(pointer_2, buffer_2, (float *)&value_12);
                    current_online_player_table = online_player_table;
                    value_8 = 0;
                    pointer_3 = (uint8 *)(online_player_table + 29);
                    while (current_online_player_table && value_8 <= 0x1F && !is_point_in_vehicle_way_2) {
                        is_point_in_vehicle_way_2 = 0;
                        if (*pointer_3) {
                            value_9 = *(uint64 *)(pointer_3 - 13);
                            if (value_9) {
                                get_entity_coords_3d(value_9, buffer_1);
                                is_point_in_vehicle_way_2 = is_point_in_vehicle_way(pointer_4, buffer_2, buffer_1);
                            }
                        }
                        ++value_8;
                        pointer_3 += 296;
                    }
                    if (!is_point_in_vehicle_way_2) {
                        value_10 = 0;
                        amount_1 = online_vehicles_data_243700[LOW16(amount_5) < 0xF000u];
                        amount_5 = amount_1;
                        refresh_player_position_table_3 = refresh_player_position_table();
                        while (1) {
                            if (refresh_player_position_table_3 == value_10)
                                goto LABEL_53;
                            amount_1 = amount_5;
                            if (is_player_near_point(value_10, buffer_2, amount_5, value_11)) {
                                vehicle_3 = get_vehicle_by_pool_index(value_10);
                                if (vehicle_3) {
                                    vehicle_4 = vehicle_3;
                                    if (vehicle_3 != AT(uint64, value_16, 112) && !(uint32)is_entity_excluded_from_sync(vehicle_3) &&
                                        !(uint32)is_entity_in_exempt_list(vehicle_4) && !is_vehicle_occupied(vehicle_4, 0)) {
                                        get_entity_script_handle(vehicle_4, &wide_7);
                                        read_entity_velocity_if_physical(vehicle_4, &wide_7, &amount_2);
                                        amount_1 = amount_2;
                                        if ((float)((float)(amount_4 * amount_4) +
                                                    (float)((float)(amount_1 * amount_1) + (float)(amount_3 * amount_3))) < 0.25)
                                            break;
                                    }
                                }
                            }
                            ++value_10;
                        }
                        get_entity_script_handle(vehicle_4, &wide_7);
                        if (is_entity_type_state_three(vehicle_4) || !(uint32)is_entity_still_present(&wide_7)) {
                            if (!(uint32)delete_remote_vehicle_copy(vehicle_4, 0))
                                return;
                            ++AT(uint32, world_copy_table, 671636);
                        LABEL_53:
                            create_ped_copy_entity(value_16, (int16 *)pointer_4, 2, amount_1);
                            return;
                        }
                        remember_hidden_vehicle(vehicle_4);
                    }
                }
            }
        }
    }
}

// Reuses a car from the pending delete list that matches model and place.
int64 adopt_pending_vehicle_copy(int arg_1, int64 text, void *vehicle_copy_record) {
    int64 value_1, value_2, value_3, vehicle, i;
    int value_4;
    float buffer_1[3];
    float *pointer_1;
    void *vehicle_copy_record_2;

    value_1 = 0;
    vehicle_copy_record_2 = vehicle_copy_record;
    pointer_1 = (float *)text;
    while (1) {
        if (value_1 == 32)
            return 0;
        value_2 = 200 * value_1;
        if (*(uint8 *)(synced_vehicle_table + 200 * value_1 + 6472)) {
            value_3 = synced_vehicle_table + value_2 + 6400;
            if (*(uint32 *)(synced_vehicle_table + value_2 + 6460) == arg_1) {
                if ((uint32)is_remote_entity_still_ours((int64 *)(synced_vehicle_table + value_2 + 6400))) {
                    vehicle = *(uint64 *)value_3;
                    get_entity_coords_3d(*(uint64 *)value_3, buffer_1);
                    if (get_distance_for_copies(buffer_1, pointer_1) <= 3.0) {
                        value_4 = 0;
                        for (i = 0; i != 3072; i += 96) {
                            if (*(uint8 *)(synced_vehicle_table + i + 16000)) {
                                if (*(uint64 *)(synced_vehicle_table + i + 16024) == vehicle)
                                    value_4 |=
                                        AT(uint64, synced_vehicle_table, 19168) - *(uint64 *)(synced_vehicle_table + i + 16040) < 0x1770u;
                            }
                        }
                        if (!value_4 && !is_vehicle_occupied(vehicle, 1))
                            break;
                    }
                }
            }
        }
        ++value_1;
    }
    copy_memory(vehicle_copy_record_2, (const void *)value_3, 0xC8u);
    AT(uint128, value_3, 160) = 0u;
    AT(uint128, value_3, 176) = 0u;
    AT(uint128, value_3, 128) = 0u;
    AT(uint128, value_3, 144) = 0u;
    AT(uint128, value_3, 96) = 0u;
    AT(uint128, value_3, 112) = 0u;
    AT(uint128, value_3, 64) = 0u;
    AT(uint128, value_3, 80) = 0u;
    AT(uint128, value_3, 32) = 0u;
    AT(uint128, value_3, 48) = 0u;
    *(uint128 *)value_3 = 0u;
    AT(uint128, value_3, 16) = 0u;
    AT(uint64, value_3, 192) = 0;
    return 1;
}

// Tells whether enough free vehicle budget remains.
int64 has_vehicle_budget_room(int64 arg_1) {
    uint32 free_vehicle_budget;
    int64 result;

    free_vehicle_budget = get_free_vehicle_budget();
    result = (free_vehicle_budget >= 0x80000001) | (uint8)(free_vehicle_budget < (uint32)arg_1);
    online_vehicles_int_2cee40 += (uint8)result ^ 1;
    return result;
}

// Waits for the requested car to appear and assigns it to the player.
int64 claim_spawned_remote_car(void) {
    int64 result, value_1, vehicle_pool_size, vehicle, vehicle_2, current_synced_vehicle_table, register_remote_car_copy_2,
        register_remote_car_copy_3, current_synced_vehicle_table_2, value_6;
    int vehicle_slot_handle, value_5, free_vehicle_budget;
    uint32 value_2;
    char value_3, value_4;
    int128 wide_1;
    float amount_1, amount_2;
    char *player_vehicle_slot;
    char *player_vehicle_slot_2;

    result = synced_vehicle_table;
    if (AT(uint8, synced_vehicle_table, 19208)) {
        value_1 = 0;
        player_vehicle_slot_2 = get_player_vehicle_slot(AT(uint8, synced_vehicle_table, 19209), 0);
        vehicle_pool_size = (uint32)get_vehicle_pool_size();
        while (vehicle_pool_size != value_1) {
            vehicle = get_vehicle_by_pool_index(value_1);
            if (vehicle) {
                vehicle_2 = vehicle;
                vehicle_slot_handle = get_vehicle_slot_handle(value_1);
                current_synced_vehicle_table = synced_vehicle_table;
                if (vehicle_slot_handle != *(uint32 *)(synced_vehicle_table + 4 * value_1 + 19240) &&
                    get_entity_model_hash(vehicle_2) == AT(uint64, current_synced_vehicle_table, 19216)) {
                    get_entity_coords_3d(vehicle_2, &amount_1);
                    if ((float)((float)((float)(amount_1 - AT(float, current_synced_vehicle_table, 19224)) *
                                        (float)(amount_1 - AT(float, current_synced_vehicle_table, 19224))) +
                                (float)((float)(amount_2 - AT(float, current_synced_vehicle_table, 19228)) *
                                        (float)(amount_2 - AT(float, current_synced_vehicle_table, 19228)))) <= 900.0) {
                        AT(uint8, current_synced_vehicle_table, 19208) = 0;
                        remember_own_entity_id(vehicle_2);
                        player_vehicle_slot = player_vehicle_slot_2;
                        if (!player_vehicle_slot_2)
                            return remove_entity_from_world(vehicle_2);
                        value_3 = *player_vehicle_slot_2;
                        if (find_car_copy_of_player((uint8)*player_vehicle_slot_2))
                            return remove_entity_from_world(vehicle_2);
                        register_remote_car_copy_2 =
                            register_remote_car_copy(value_3, vehicle_2, AT(uint32, synced_vehicle_table, 23336), 0);
                        if (!register_remote_car_copy_2)
                            return remove_entity_from_world(vehicle_2);
                        register_remote_car_copy_3 = register_remote_car_copy_2;
                        wide_1 = AT(uint128, register_remote_car_copy_2, 8);
                        if ((uint32)is_entity_vehicle(vehicle_2)) {
                            call_native_no_result_buffer(NATIVE_ACTIVATE_PHYSICS, &wide_1, 2);
                            value_4 = 1;
                        } else {
                            value_4 = 0;
                        }
                        AT(uint8, register_remote_car_copy_3, 73) = value_4;
                        release_record_requested_model(player_vehicle_slot);
                        *((uint64 *)player_vehicle_slot + 4) = 0;
                        current_synced_vehicle_table_2 = synced_vehicle_table;
                        if (AT(uint32, synced_vehicle_table, 23336) == AT(uint32, synced_vehicle_table, 19216)) {
                            remember_wrecked_vehicle(vehicle_2, (uint128 *)(register_remote_car_copy_3 + 8),
                                                     ((uint8)*player_vehicle_slot << 16) | 0x10000000000LL);
                            current_synced_vehicle_table_2 = synced_vehicle_table;
                        }
                        ++online_vehicles_int_2cedd0;
                        value_5 = (uint8)*player_vehicle_slot;
                        value_6 = AT(uint64, current_synced_vehicle_table_2, 19216);
                        free_vehicle_budget = get_free_vehicle_budget();
                        return write_log_line("rv: car for #%d made (%x), budget %d", value_5, value_6, free_vehicle_budget);
                    }
                }
            }
            ++value_1;
        }
        result = synced_vehicle_table;
        value_2 = AT(uint32, synced_vehicle_table, 19212) + 1;
        AT(uint32, synced_vehicle_table, 19212) = value_2;
        if (value_2 >= 0x259) {
            AT(uint8, result, 19208) = 0;
            ++online_vehicles_int_2cee44;
        }
    }
    return result;
}

// Makes a record for a player's car copy and sets up its state.
int64 register_remote_car_copy(char arg_1, int64 arg_2, int64 arg_3, int arg_4) {
    int64 current_synced_vehicle_table, value_2, i, value_4;
    int value_1, value_3, value_5;
    uint128 wide_1;
    uint32 j;
    uint64 buffer_1[4];
    uint32 buffer_2[11];

    buffer_2[0] = 0;
    current_synced_vehicle_table = synced_vehicle_table;
    value_1 = arg_3;
    wide_1 = 0u;
    while (wide_1 < 0x20) {
        *((uint64 *)&wide_1 + 1) = 0;
        if (!AT(uint8, current_synced_vehicle_table, 72))
            *((uint64 *)&wide_1 + 1) = current_synced_vehicle_table;
        *(uint64 *)&wide_1 = wide_1 + 1;
        current_synced_vehicle_table += 200;
    }
    if (*((uint64 *)&wide_1 + 1) && is_live_vehicle_pointer(arg_2, buffer_2)) {
        *(uint128 *)(*((uint64 *)&wide_1 + 1) + 72LL) = 0u;
        *(uint128 *)(*((uint64 *)&wide_1 + 1) + 88LL) = 0u;
        *(uint128 *)(*((uint64 *)&wide_1 + 1) + 168LL) = 0u;
        *(uint128 *)(*((uint64 *)&wide_1 + 1) + 184LL) = 0u;
        *(uint128 *)(*((uint64 *)&wide_1 + 1) + 136LL) = 0u;
        *(uint128 *)(*((uint64 *)&wide_1 + 1) + 152LL) = 0u;
        *(uint128 *)(*((uint64 *)&wide_1 + 1) + 104LL) = 0u;
        *(uint128 *)(*((uint64 *)&wide_1 + 1) + 120LL) = 0u;
        *(uint128 *)(*((uint64 *)&wide_1 + 1) + 40LL) = 0u;
        *(uint128 *)(*((uint64 *)&wide_1 + 1) + 56LL) = 0u;
        *(uint128 *)(*((uint64 *)&wide_1 + 1) + 8LL) = 0u;
        *(uint128 *)(*((uint64 *)&wide_1 + 1) + 24LL) = 0u;
        *(uint8 *)(*((uint64 *)&wide_1 + 1) + 72LL) = 1;
        *(uint8 *)(*((uint64 *)&wide_1 + 1) + 79LL) = arg_1;
        **((uint64 **)&wide_1 + 1) = arg_2;
        *(uint32 *)(*((uint64 *)&wide_1 + 1) + 56LL) = buffer_2[0];
        *(uint32 *)(*((uint64 *)&wide_1 + 1) + 60LL) = value_1;
        *(uint64 *)(*((uint64 *)&wide_1 + 1) + 24LL) = AT(uint64, synced_vehicle_table, 19168);
        *(uint8 *)(*((uint64 *)&wide_1 + 1) + 75LL) = arg_4;
        get_entity_script_handle(arg_2, *((uint64 *)&wide_1 + 1) + 8LL);
        if (!arg_4) {
            value_2 = 0;
            buffer_1[0] = synced_vehicle_table;
            buffer_1[1] = synced_vehicle_table + 6400;
            buffer_1[2] = synced_vehicle_table + 12800;
            value_3 = 0;
            while (value_2 != 3) {
                for (i = 0; 200LL * (data_273018[value_2] & (uint32) ~(data_273018[value_2] >> 31)) != i; i += 200) {
                    value_4 = buffer_1[value_2];
                    if (*(uint8 *)(value_4 + i + 72)) {
                        value_5 = *(uint8 *)(value_4 + i + 80);
                        if (value_5)
                            value_3 |= 1 << (value_5 - 33);
                    }
                }
                ++value_2;
            }
            for (j = 0; j != 32; ++j) {
                if (!_bittest(&value_3, j)) {
                    if ((uint32)store_remote_attachment(j + 32, (uint64 *)(*((uint64 *)&wide_1 + 1) + 8LL)))
                        *(uint8 *)(*((uint64 *)&wide_1 + 1) + 80LL) = j + 33;
                    return *((uint64 *)&wide_1 + 1);
                }
            }
        }
    } else {
        *((uint64 *)&wide_1 + 1) = 0;
    }
    return *((uint64 *)&wide_1 + 1);
}

// ============================================================================
//  Removing Copies
// ============================================================================

// Zeroes the large remote vehicle state block.
int64 clear_vehicle_sync_state(void) {
    int64 current_online_sync_data, value_1, result;
    uint32 *current_online_sync_data_2;

    current_online_sync_data = online_sync_data;
    value_1 = 59376;
    result = 0;
    current_online_sync_data_2 = (uint32 *)online_sync_data;
    while (value_1) {
        *current_online_sync_data_2++ = 0;
        --value_1;
    }
    AT(uint8, current_online_sync_data, 89) = -1;
    return result;
}

// Releases models and deletes all vehicle copies of other players, then clears them.
int64 cleanup_remote_vehicles(void) {
    int64 value_1, result;
    int catalog_weapon_hash;
    Vec256 current_remote_vehicle_sync_state;

    value_1 = 0;
    current_remote_vehicle_sync_state = remote_vehicle_sync_state;
    while (value_1 != 3360) {
        if (*((uint8 *)&remote_entity_slots + value_1 + 1612) && !*((uint8 *)&remote_entity_slots + value_1 + 1416)) {
            catalog_weapon_hash = find_catalog_weapon_hash(*(uint32 *)((char *)&remote_entity_slots + value_1 + 1546));
            release_model_by_hash(catalog_weapon_hash);
        }
        if (*((uint8 *)&remote_entity_slots + value_1 + 1416) && !*((uint8 *)&remote_entity_slots + value_1 + 1616)) {
            if ((uint32)is_remote_entity_still_ours((int64 *)((char *)&remote_entity_slots + value_1 + 1344)))
                delete_remote_vehicle_copy(*(uint64 *)((char *)&remote_entity_slots + value_1 + 1344), 1);
        }
        value_1 += 280;
    }
    result = 0;
    memset(&remote_entity_slots, 0, 0x3A70u);
    remote_vehicle_sync_state = current_remote_vehicle_sync_state;
    return result;
}

// Restores a vehicle's siren and state and clears its record.
int64 release_borrowed_vehicle_entry(int64 arg_1) {
    int64 result, value_1;
    int128 *tracked_entity_slot;

    tracked_entity_slot = (int128 *)(arg_1 + 8);
    result = get_entity_from_handle((uint64 *)(arg_1 + 8));
    value_1 = *(uint64 *)arg_1;
    if (result == value_1) {
        if (AT(uint8, arg_1, 28)) {
            result = get_vehicle_light_component(value_1);
            if (result)
                apply_vehicle_light_bits(result, 0, 0);
        }
        if ((AT(uint8, arg_1, 32) & 2) != 0)
            result = call_native_int(NATIVE_STOP_VEHICLE_HORN, tracked_entity_slot, 2, 0, 0, 0);
    }
    AT(uint128, arg_1, 16) = 0u;
    AT(uint128, arg_1, 32) = 0u;
    *(uint128 *)arg_1 = 0u;
    AT(uint128, arg_1, 16) = 0u;
    return result;
}

// Deletes a car copy, or hands it to the game when someone is inside.
int64 delete_remote_vehicle_copy(int64 vehicle, int arg_1) {
    uint32 value_1;
    int free_vehicle_budget, vehicle_pool_handle, value_2;
    int64 current_synced_vehicle_table;
    int64 buffer_1[6];

    if (is_vehicle_occupied(vehicle, 1)) {
        value_1 = 0;
        if (arg_1) {
            get_entity_script_handle(vehicle, buffer_1);
            if (is_player_inside_vehicle(vehicle) || !add_to_abandoned_list(buffer_1)) {
                call_delete_entity_native(vehicle);
                ++online_vehicles_int_2cee60;
                free_vehicle_budget = get_free_vehicle_budget();
                value_1 = 0;
                write_log_line("rv: car %x refused delete (someone in it): the game's now, budget %d", vehicle, free_vehicle_budget);
            }
        }
    } else {
        if (arg_1) {
            vehicle_pool_handle = get_vehicle_pool_handle(vehicle);
            current_synced_vehicle_table = synced_vehicle_table;
            value_2 = AT(uint32, synced_vehicle_table, 247184);
            AT(uint32, synced_vehicle_table, 247184) = value_2 + 1;
            *(uint32 *)(current_synced_vehicle_table + 4LL * (value_2 & 0x3F) + 246928) = vehicle_pool_handle;
            *(uint64 *)((char *)0x3C598LL + current_synced_vehicle_table) = AT(uint64, current_synced_vehicle_table, 19168);
        } else {
            value_1 = 0;
            if (is_entity_type_state_three(vehicle))
                return value_1;
        }
        remove_entity_from_world(vehicle);
        return 1;
    }
    return value_1;
}

// Remembers a vehicle that could not be deleted in a list of 256.
int64 add_to_abandoned_list(int64 *pointer_1) {
    int64 value_1, value_3, value_4, entity, current_synced_vehicle_table;
    int value_2, vehicle_pool_handle, value_5;
    int64 result;
    uint64 *pointer_2;

    value_1 = *pointer_1;
    value_2 = -1;
    pointer_2 = &online_vehicles_data_2e64e8;
    value_3 = 0;
    result = 1;
    while (value_3 != 256) {
        if (*(pointer_2 - 1) == value_1 && *pointer_2 == pointer_1[1])
            return result;
        if (value_2 < 0 && *(uint128 *)(pointer_2 - 1) == 0)
            value_2 = value_3;
        ++value_3;
        pointer_2 += 3;
    }
    if (value_2 >= 0) {
        value_4 = 24LL * (uint32)value_2;
        *(uint64 *)((char *)&abandoned_entity_list + value_4) = value_1;
        *(uint64 *)((char *)&abandoned_entity_list + value_4 + 8) = pointer_1[1];
        *(uint64 *)((char *)&abandoned_entity_list + value_4 + 16) = 0;
        if (synced_vehicle_table) {
            if (get_entity_from_handle(pointer_1)) {
                entity = get_entity_from_handle(pointer_1);
                vehicle_pool_handle = get_vehicle_pool_handle(entity);
                current_synced_vehicle_table = synced_vehicle_table;
                value_5 = AT(uint32, synced_vehicle_table, 247184);
                AT(uint32, synced_vehicle_table, 247184) = value_5 + 1;
                *(uint32 *)(current_synced_vehicle_table + 4LL * (value_5 & 0x3F) + 246928) = vehicle_pool_handle;
                *(uint64 *)((char *)0x3C598LL + current_synced_vehicle_table) = AT(uint64, current_synced_vehicle_table, 19168);
            }
        }
    }
    return value_2 >= 0;
}

// Deletes a synced vehicle unless it holds a player or dead ped, counting its passengers.
int64 delete_synced_vehicle_copy(int64 vehicle, int arg_1) {
    uint32 value_1;
    int64 value_2;
    int value_3;
    int128 buffer_1[4];

    value_1 = 0;
    if (!is_entity_type_state_three(vehicle) && !is_vehicle_occupied(vehicle, 1)) {
        value_2 = 0;
        value_3 = 0;
        while ((arg_1 & ~(arg_1 >> 31)) != value_2) {
            if (*(uint64 *)(world_copy_table + 8 * value_2 + 656968) == vehicle) {
                get_entity_script_handle(*(uint64 *)(world_copy_table + 8 * value_2 + 651848), buffer_1);
                delete_entity_by_handle(buffer_1);
                ++value_3;
            }
            ++value_2;
        }
        AT(uint32, world_copy_table, 669000) += value_3 + 1;
        get_entity_script_handle(vehicle, buffer_1);
        if (value_3)
            return add_to_abandoned_list((int64 *)buffer_1);
        else
            return (uint32)delete_remote_vehicle_copy(vehicle, 0);
    }
    return value_1;
}

// Clears the shared record linked to a vehicle copy.
int64 free_vehicle_copy_shared_record(int64 car_copy) {
    int value_1;
    int64 result;

    value_1 = AT(uint8, car_copy, 80);
    if (value_1) {
        result = clear_entity_shared_record(value_1 - 1);
        AT(uint8, car_copy, 80) = 0;
    }
    return result;
}

// Removes one synced vehicle record and its index marks.
int64 clear_synced_vehicle_entry(uint16 *synced_object) {
    int64 value_1, current_online_receive_state, result;

    value_1 = ((int64)synced_object - online_receive_state) / 440;
    free_vehicle_entry_parts(synced_object);
    current_online_receive_state = online_receive_state;
    *((uint8 *)0x1AD28LL + current_online_receive_state + (int)map_network_id_to_index(*synced_object)) = 0;
    *((uint8 *)0x1AC30LL + current_online_receive_state + (int)value_1) = 0;
    *(uint8 *)(current_online_receive_state + (int)value_1 + 109368) = 0;
    *(uint8 *)(current_online_receive_state + (int)value_1 + 109120) = 0;
    result = 0;
    memset(synced_object, 0, 0x1B8u);
    return result;
}

// Deletes a remote car copy or moves it to the pending delete list.
int64 retire_remote_vehicle_copy(uint64 *car_copy) {
    int64 value_1, value_2, value_4, result, value_5, text;
    uint64 value_3;
    float amount_1;

    set_vehicle_hidden_state(car_copy, 0);
    if (*((uint8 *)car_copy + 72) && (uint32)is_remote_entity_still_ours(car_copy) && !*((uint8 *)car_copy + 75)) {
        if (is_vehicle_copy_expired(car_copy)) {
            delete_player_car_copy(car_copy);
        } else {
            value_1 = synced_vehicle_table + 12800;
            value_2 = 0;
            value_3 = 0;
            value_4 = synced_vehicle_table + 12800;
            while (!value_2 && value_3 < 0x10) {
                value_2 = 0;
                if (!AT(uint8, value_4, 72))
                    value_2 = value_4;
                ++value_3;
                value_4 += 200;
            }
            if (!value_2) {
                value_5 = 16;
                value_2 = 0;
                while (value_5-- != 0) {
                    if (!value_2 || AT(uint64, value_1, 24) < AT(uint64, value_2, 24))
                        value_2 = value_1;
                    value_1 += 200;
                }
            }
            if (AT(uint8, value_2, 72))
                delete_player_car_copy(value_2);
            copy_memory((void *)value_2, car_copy, 0xC8u);
            *((uint8 *)car_copy + 80) = 0;
            get_entity_coords_3d(*car_copy, &text);
            amount_1 = amount_1 + 300.0;
            call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, (int128 *)(car_copy + 1), 8, &text, 0, 0);
        }
    }
    result = free_vehicle_copy_shared_record(car_copy);
    car_copy[24] = 0;
    *((uint128 *)car_copy + 10) = 0u;
    *((uint128 *)car_copy + 11) = 0u;
    *((uint128 *)car_copy + 8) = 0u;
    *((uint128 *)car_copy + 9) = 0u;
    *((uint128 *)car_copy + 6) = 0u;
    *((uint128 *)car_copy + 7) = 0u;
    *((uint128 *)car_copy + 4) = 0u;
    *((uint128 *)car_copy + 5) = 0u;
    *((uint128 *)car_copy + 2) = 0u;
    *((uint128 *)car_copy + 3) = 0u;
    *(uint128 *)car_copy = 0u;
    *((uint128 *)car_copy + 1) = 0u;
    return result;
}

// Deletes a player's car copy and logs the remaining budget.
int64 delete_player_car_copy(int64 car_copy) {
    int value_1, free_vehicle_budget;

    if ((uint32)delete_remote_vehicle_copy(*(uint64 *)car_copy, 1)) {
        value_1 = AT(uint8, car_copy, 79);
        if (AT(uint8, car_copy, 79)) {
            free_vehicle_budget = get_free_vehicle_budget();
            write_log_line("rv: car of #%d deleted, budget %d", value_1, free_vehicle_budget);
        }
    }
    return free_vehicle_copy_shared_record(car_copy);
}

// Releases peds in a copied vehicle and then deletes or retires it.
int64 drop_shared_vehicle_copy(int64 vehicle_copy) {
    int value_1, is_remote_entity_still_ours_2;
    int64 value_2, current_world_copy_table;
    uint64 value_3;

    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    while (!AT(uint8, vehicle_copy, 75)) {
        is_remote_entity_still_ours_2 = is_remote_entity_still_ours((int64 *)vehicle_copy);
        current_world_copy_table = world_copy_table;
        if (!is_remote_entity_still_ours_2 || value_3 >= 0xD0)
            goto LABEL_11;
        if (*(uint8 *)(world_copy_table + value_2 + 370) && (uint32)is_synced_ped_alive_local(value_2 + world_copy_table) &&
            get_ped_network_object(*(uint64 *)(world_copy_table + value_2 + 16)) == *(uint64 *)vehicle_copy) {
            release_synced_ped_copy(value_2 + world_copy_table, 1);
            ++value_1;
        }
        ++value_3;
        value_2 += 520;
    }
    current_world_copy_table = world_copy_table;
LABEL_11:
    ++AT(uint32, current_world_copy_table, 669000);
    if (value_1 && is_vehicle_copy_expired(vehicle_copy) && !is_player_inside_vehicle(*(uint64 *)vehicle_copy) &&
        add_to_abandoned_list((int64 *)(vehicle_copy + 8))) {
        AT(uint64, vehicle_copy, 192) = 0;
        AT(uint128, vehicle_copy, 160) = 0u;
        AT(uint128, vehicle_copy, 176) = 0u;
        AT(uint128, vehicle_copy, 128) = 0u;
        AT(uint128, vehicle_copy, 144) = 0u;
        AT(uint128, vehicle_copy, 96) = 0u;
        AT(uint128, vehicle_copy, 112) = 0u;
        AT(uint128, vehicle_copy, 64) = 0u;
        AT(uint128, vehicle_copy, 80) = 0u;
        AT(uint128, vehicle_copy, 32) = 0u;
        AT(uint128, vehicle_copy, 48) = 0u;
        *(uint128 *)vehicle_copy = 0u;
        AT(uint128, vehicle_copy, 16) = 0u;
    }
    retire_remote_vehicle_copy((uint64 *)vehicle_copy);
    return set_vehicle_copy_state(vehicle_copy, 0, 0);
}

// Releases all vehicle records referring to an entity.
int64 release_copies_of_entity(int64 arg_1) {
    int64 current_world_copy_table, value_3;
    uint32 value_1;
    uint64 value_2;

    current_world_copy_table = world_copy_table;
    value_1 = 0;
    value_2 = 0;
    value_3 = world_copy_table + 108160;
    while (current_world_copy_table && value_2 < 0x100) {
        if ((uint8)(AT(uint8, value_3, 270) - 1) <= 1u && *(uint64 *)value_3 == arg_1) {
            value_1 |= AT(uint8, value_3, 271);
            set_vehicle_copy_state(value_3, 0, 0);
        }
        ++value_2;
        value_3 += 304;
    }
    return value_1;
}

// Removes the farthest removable vehicle copy to make room.
void drop_farthest_vehicle_copy(int64 arg_1, int64 text) {
    float amount_1, distance, amount_2, distance_2;
    int64 value_1, vehicle_copy, current_world_copy_table, current_world_copy_table_2;
    uint64 value_2;
    int64 *pointer_1;
    float buffer_1[3];

    value_2 = v_cvtpd2ps(AT(Vec128, arg_1, 72)).m128_u64[0];
    amount_1 = AT(double, arg_1, 88);
    amount_2 = amount_1;
    value_1 = 108160;
    vehicle_copy = 0;
    distance_2 = get_distance_for_sync((float *)text, (float *)&value_2) + 20.0;
    while (value_1 != 185984) {
        if ((uint8)(*(uint8 *)(world_copy_table + value_1 + 270) - 1) <= 1u && *(uint16 *)(world_copy_table + value_1 + 268) <= 0xEFFFu &&
            !*(uint8 *)(world_copy_table + value_1 + 75)) {
            if ((uint32)is_remote_entity_still_ours((int64 *)(value_1 + world_copy_table))) {
                current_world_copy_table = world_copy_table;
                pointer_1 = (int64 *)(world_copy_table + value_1);
                if (is_vehicle_copy_expired(world_copy_table + value_1) && *(uint8 *)(current_world_copy_table + value_1 + 276) <= 1u &&
                    !is_player_inside_vehicle(*pointer_1)) {
                    current_world_copy_table_2 = world_copy_table;
                    get_entity_coords_3d(AT(uint64, world_copy_table, value_1), buffer_1);
                    distance = get_distance_for_sync(buffer_1, (float *)&value_2);
                    if (distance > distance_2) {
                        distance_2 = distance;
                        vehicle_copy = value_1 + current_world_copy_table_2;
                    }
                }
            }
        }
        value_1 += 304;
    }
    if (vehicle_copy)
        drop_or_fade_vehicle_copy(vehicle_copy, 3u);
}

// Starts fading a vehicle copy, or deletes it at once.
int64 drop_or_fade_vehicle_copy(int64 vehicle_copy, uint32 arg_1) {
    if (AT(uint16, vehicle_copy, 268) > 0xEFFFu || !(uint32)is_remote_entity_still_ours((int64 *)vehicle_copy) ||
        AT(uint8, vehicle_copy, 75) || !(uint32)is_entity_still_present((int128 *)(vehicle_copy + 8)) ||
        is_entity_used_by_player(*(uint64 *)vehicle_copy)) {
        return drop_shared_vehicle_copy(vehicle_copy);
    } else {
        return set_fade_direction((uint8 *)(vehicle_copy + 276), (uint32 *)(vehicle_copy + 280), arg_1);
    }
}

// Drops a copied car once the local player drives it.
int64 release_car_copy_record(int64 *car_copy) {
    int64 value_1, result;
    int value_2, free_vehicle_budget;

    set_vehicle_hidden_state(car_copy, 0);
    if ((uint32)is_remote_entity_still_ours(car_copy) && !*((uint8 *)car_copy + 75))
        call_delete_entity_native(*car_copy);
    value_1 = *car_copy;
    value_2 = *((uint8 *)car_copy + 79);
    free_vehicle_budget = get_free_vehicle_budget();
    write_log_line("rv: copy %x taken over by the local driver (car of #%d), budget %d", value_1, value_2, free_vehicle_budget);
    ++online_vehicles_int_2cee70;
    result = free_vehicle_copy_shared_record(car_copy);
    car_copy[24] = 0;
    *((uint128 *)car_copy + 10) = 0u;
    *((uint128 *)car_copy + 11) = 0u;
    *((uint128 *)car_copy + 8) = 0u;
    *((uint128 *)car_copy + 9) = 0u;
    *((uint128 *)car_copy + 6) = 0u;
    *((uint128 *)car_copy + 7) = 0u;
    *((uint128 *)car_copy + 4) = 0u;
    *((uint128 *)car_copy + 5) = 0u;
    *((uint128 *)car_copy + 2) = 0u;
    *((uint128 *)car_copy + 3) = 0u;
    *(uint128 *)car_copy = 0u;
    *((uint128 *)car_copy + 1) = 0u;
    return result;
}

// Blows up or removes a car copy after its owner's car was destroyed.
int64 handle_copy_destroyed(int64 entity, char *text_1, uint64 arg_1) {
    uint32 value_1;
    char value_2;
    uint8 value_3;
    char *car_copy_record;
    char *car_copy_record_2;
    int128 *pointer_1;
    uint128 buffer_1[3];
    int128 *tracked_entity_slot;

    car_copy_record = find_car_copy_record(entity);
    if (!car_copy_record)
        return 0;
    car_copy_record_2 = car_copy_record;
    pointer_1 = (int128 *)(car_copy_record + 8);
    value_1 = 0;
    if ((call_native_int(NATIVE_IS_ENTITY_DEAD, (int128 *)(car_copy_record + 8), 2, 0, 0, 0) & 1) == 0) {
        tracked_entity_slot = pointer_1;
        value_2 = *text_1;
        if (*text_1 < 0 && arg_1 >= *((uint64 *)car_copy_record_2 + 3) && AT(uint64, synced_vehicle_table, 19168) - arg_1 <= 0x270F) {
            if (!car_copy_record_2[37]) {
                set_copy_invincible((int64)(car_copy_record_2 + 8), 0);
                car_copy_record_2[37] = 1;
            }
            if (!car_copy_record_2[38]) {
                value_1 = 0;
                if ((call_native_int(NATIVE_IS_ENTITY_IN_WATER, (int128 *)(car_copy_record_2 + 8), 2, 0, 0, 0) & 1) == 0) {
                    car_copy_record_2[38] = 1;
                    buffer_1[0] = AT(uint128, car_copy_record_2, 8);
                    buffer_1[1] = 1u;
                    buffer_1[2] = 0u;
                    call_native_no_result_buffer(NATIVE_EXPLODE_VEHICLE, buffer_1, 6);
                    ++online_vehicles_int_2cee78;
                    value_1 = 0;
                    write_log_line("rv: copy blew up with its owner's car", AS_DOUBLE(1));
                }
            }
            return value_1;
        }
        if (car_copy_record_2[37]) {
            set_copy_invincible((int64)(car_copy_record_2 + 8), 1u);
            car_copy_record_2[37] = 0;
            value_2 = *text_1;
        }
        value_1 = 1;
        value_3 = value_2 & 0x40;
        if (value_3 >> 6 == car_copy_record_2[36]) {
            if (value_3)
                return value_1;
            goto LABEL_19;
        }
        set_copy_protection_flags((int64)(car_copy_record_2 + 8), value_3 == 0);
        car_copy_record_2[36] = value_3 >> 6;
        if (!value_3) {
        LABEL_19:
            if ((call_native_int(NATIVE_IS_ENTITY_ON_FIRE, tracked_entity_slot, 2, 0, 0, 0) & 1) != 0) {
                call_native_int(NATIVE_STOP_ENTITY_FIRE, tracked_entity_slot, 4, 0, 1, 0);
                ++online_vehicles_int_2cee7c;
            }
            return value_1;
        }
        if ((uint8)text_1[5] <= 7u) {
            set_copy_invincible(tracked_entity_slot, 0);
            call_native_int(NATIVE_SET_VEHICLE_ENGINE_HEALTH, tracked_entity_slot, 3, 0, 0, 0);
            value_1 = 1;
            set_copy_invincible(tracked_entity_slot, 1u);
        }
    }
    return value_1;
}

// ============================================================================
//  Driving And Motion
// ============================================================================

// Returns which seat a ped occupies in a vehicle, or 255.
int64 get_ped_seat_in_vehicle(int64 ped_network_object, int64 game_global_pointer) {
    int64 value_1, value_2, value_3, result, i;
    int is_valid;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if ((uint32)is_online_feature_enabled(3))
        value_3 = game_4029D0(AT(uint32, ped_network_object, 156), game_global_pointer, value_1, value_2);
    else
        value_3 = 0;
    is_valid = is_valid_pointer(value_3);
    result = 255;
    if (game_global_pointer && is_valid) {
        for (i = 0; i != 16; ++i) {
            if (((AT(uint32, game_global_pointer, 156) ^ *(uint32 *)(value_3 + 4 * i + 132)) & 0x1FFFF) == 0) {
                result = 0;
                if (AT(uint8, value_3, 64) != i)
                    return (uint32)(i + 1);
                return result;
            }
        }
    }
    return result;
}

// Returns a ped's passenger seat, with driver and none as zero.
int64 get_passenger_seat_number(int64 ped_network_object, int64 game_global_pointer) {
    uint32 ped_seat, ped_seat_2;

    ped_seat = get_ped_seat_in_vehicle(ped_network_object, game_global_pointer);
    ped_seat_2 = ped_seat;
    if (ped_seat == 1)
        ped_seat_2 = 0;
    if (ped_seat == 255)
        return 0;
    return ped_seat_2;
}

// Probably: periodically reapplies motion to a vehicle copy.
void refresh_copy_vehicle_motion(uint64 *pointer_1, char arg_1) {
    int64 value_1, value_2;
    int32 value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (interpolated_pose_callback) {
        if (!*((uint8 *)pointer_1 + 275) || (*(uint64 *)&arg_1 = (uint32)(online_update_counter + arg_1), (arg_1 & 0xF) == 0)) {
            if (!is_vehicle_recently_hit(*pointer_1)) {
                value_2 = *pointer_1;
                if (!(uint32)is_vehicle_being_driven_remotely(*pointer_1, arg_1, value_1)) {
                    if (*((uint8 *)pointer_1 + 272))
                        value_3 = 2;
                    else
                        value_3 = *((uint8 *)pointer_1 + 275) == 0;
                    apply_interpolated_ped_pose(value_2, (int64)(pointer_1 + 1), (int64)(pointer_1 + 25), 0, value_3);
                    *((uint8 *)pointer_1 + 275) = 1;
                }
            }
        }
    }
}

extern Vec256 ymmword_2E6340;

// Tells whether a vehicle is one currently driven by a player.
int64 is_vehicle_being_driven_remotely(int64 arg_1, int64 text, int64 arg_2) {
    if (arg_1 && arg_1 == *(uint64 *)ymmword_2E6340.m256_f32)
        return 1;
    else
        return is_vehicle_touched_by_other(arg_1, 0xFFFFFFFF, arg_2);
}

// Predicts a copy's position from velocity and acceleration. Careful: this C does not know where the original
// gets xmm0_4 from; the ELF uses the exact code.
int64 predict_vehicle_copy_position(int64 car_copy, int64 session_time_us, int64 normalize_vector4_2) {
    int64 value_1, result;
    float amount_1, amount_2;
    float buffer_1[7];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    buffer_1[0] = *((float *)&value_1 + 1);
    get_update_age_seconds(car_copy, session_time_us, buffer_1);
    result = 0;
    amount_2 = buffer_1[0] * (float)((float)(buffer_1[0] * -0.5) + amount_1);
    while (result != 3) {
        *(float *)(normalize_vector4_2 + 4 * result) =
            (float)(amount_2 * *(float *)(car_copy + 4 * result + 256)) +
            (float)((float)((float)(amount_1 * 0.0099999998) * (float)*(int16 *)(car_copy + 2 * result + 218)) +
                    *(float *)(car_copy + 4 * result + 206));
        ++result;
    }
    return result;
}

// Predicts a copy's rotation quaternion from turn rate.
int64 predict_vehicle_copy_rotation(int64 car_copy, int session_time_us, Vec128 *normalize_vector4_2) {
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9;
    int64 i, result;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5;
    int32 value_1, value_2;

    amount_1 = 0.0;
    amount_2 = (float)AT(int16, car_copy, 218) * 0.0099999998;
    amount_3 = (float)AT(int16, car_copy, 220) * 0.0099999998;
    amount_4 = (float)(amount_2 * amount_2) + (float)(amount_3 * amount_3);
    if (amount_4 > 100.0)
        amount_1 = (float)((float)(amount_2 * AT(float, car_copy, 260)) - (float)(amount_3 * AT(float, car_copy, 256))) / amount_4;
    amount_5 = 1.0;
    for (i = 0; i != 3; ++i) {
        amount_6 = (float)*(int16 *)(car_copy + 2 * i + 224) / 32767.0;
        vector_5.m128_f32[i] = amount_6;
        amount_5 = amount_5 - (float)(amount_6 * amount_6);
    }
    amount_9 = amount_1;
    amount_7 = sqrtf(maxf(amount_5, 0.0));
    ((int64 (*)())get_update_age_seconds)(car_copy, session_time_us, &amount_8);
    result = AS(int64, ((int64 (*)())sin_cos_approx)(&value_1, &value_2, AS(Vec128, (float)(amount_9 * amount_8) * 0.5)));
    vector_1.m128_i32[0] = 0x80000000;
    vector_1.m128_i32[1] = 0x80000000;
    vector_1.m128_i32[2] = 0x80000000;
    vector_1.m128_i32[3] = 0x80000000;
    vector_2.m128_i32[0] = value_1;
    vector_2.m128_i32[1] = value_1;
    vector_2.m128_i32[2] = value_1;
    vector_2.m128_i32[3] = value_1;
    vector_3.m128_i32[0] = value_2;
    vector_3.m128_i32[1] = value_2;
    vector_3.m128_i32[2] = value_2;
    vector_3.m128_i32[3] = value_2;
    vector_4.m128_u64[0] = vector_5.m128_u64[0];
    vector_4.m128_i32[2] = vector_5.m128_i32[2];
    vector_1.m128_u64[0] = v_unpcklps((Vec128)(vector_5.m128_u32[1] ^ *(uint128 *)&vector_1), vector_5).m128_u64[0];
    vector_4.m128_f32[3] = amount_7;
    vector_1.m128_f32[2] = amount_7;
    vector_1.m128_i32[3] = vector_5.m128_i32[2] ^ 0x80000000;
    *normalize_vector4_2 = v_fmadd213ps(vector_4, vector_3, v_mulps(vector_1, vector_2));
    return result;
}

// Writes a vehicle's matrix and linear and angular velocity.
int64 apply_vehicle_transform_and_speed(int64 arg_1, int128 *pointer_1, int64 text, int64 *pointer_2, int64 *pointer_3) {
    int64 current_online_current_step_name, result;

    current_online_current_step_name = online_current_step_name;
    if (text) {
        online_current_step_name = "cars: matrix";
        game_401050(GAME_EAB6F10);
        game_57CB90(arg_1, text, 1, 1, 0);
        game_401000(GAME_EAB6F10);
    }
    online_current_step_name = "cars: speeds";
    result = is_vehicle_with_physics(arg_1);
    if ((uint32)result) {
        call_native_with_position(NATIVE_SET_ENTITY_VELOCITY, pointer_1, 4, pointer_2, 0, 0);
        result = call_native_with_position(NATIVE_SET_ENTITY_ANGULAR_VELOCITY, pointer_1, 4, pointer_3, 0, 0);
    }
    online_current_step_name = current_online_current_step_name;
    return result;
}

// Extracts a player's car position and rotation and checks them.
int64 sample_remote_car_pose(int arg_1, int64 arg_2, float *pointer_1, float *pointer_2) {
    int128 predict_position, predict_position_2, wide_1;
    int64 value_1, live_player_buffer, live_player_buffer_2, value_2, value_3, i, value_4, value_7;
    float amount_1, amount_2;
    int value_5, value_8;
    char value_6;

    LOW32(value_1) = 0;
    if (online_vehicles_int_2ca918) {
        value_8 = arg_1;
        *(uint64 *)&arg_1 = (uint8)arg_1;
        value_7 = arg_2;
        live_player_buffer = get_live_player_buffer((uint8)arg_1);
        if (live_player_buffer) {
            live_player_buffer_2 = live_player_buffer;
            value_2 = 0;
            value_3 = live_player_buffer + 4240;
            while (value_2 != 3) {
                *(uint64 *)&arg_1 = value_3;
                *(double *)&predict_position = AS(double, predict_position_by_velocity(value_3));
                predict_position_2 = predict_position;
                predict_position = *((uint32 *)&predict_position_2 + (value_2 & 3));
                LOW32(pointer_1[value_2++]) = predict_position;
            }
            for (i = 0; i != 4; ++i)
                pointer_2[i] = *(float *)(live_player_buffer_2 + 4 * (i & 3) + 4272);
            wide_1 = *(uint32 *)pointer_1;
            LOW32(value_1) = 0;
            if ((uint32)is_finite_float_118b6f(AS(vec_f4, *(uint64 *)&arg_1), AS(vec_f4, arg_2))) {
                if ((uint32)is_finite_float_118b6f(AS(vec_f4, *(uint64 *)&arg_1), AS(vec_f4, arg_2))) {
                    if ((uint32)is_finite_float_118b6f(AS(vec_f4, *(uint64 *)&arg_1), AS(vec_f4, arg_2))) {
                        amount_1 = (float)(pointer_2[3] * pointer_2[3]) +
                                   (float)((float)(pointer_2[2] * pointer_2[2]) +
                                           (float)((float)(*pointer_2 * *pointer_2) + (float)(pointer_2[1] * pointer_2[1])));
                        if (amount_1 > 0.98000002 && amount_1 < 1.02) {
                            value_4 = value_7;
                            if (value_7) {
                                value_5 = wide_1;
                                if (remote_car_rotation_percent == 0 && remote_interpolation_data != 0) {
                                    value_6 = AT(uint8, remote_interpolation_data, 16920);
                                    if (value_6) {
                                        if (value_6 == (uint8)value_8 || remote_input_mode == 2) {
                                            *(uint64 *)pointer_1 = AT(uint64, value_7, 20);
                                            value_5 = *(uint32 *)pointer_1;
                                            pointer_1[2] = AT(float, value_4, 28);
                                        }
                                    }
                                }
                            } else {
                                value_5 = wide_1;
                            }
                            if (AS_FLOAT(value_5 & 0x7FFFFFFF) < 30000.0 && AS_FLOAT((uint32)pointer_1[1] & 0x7FFFFFFF) < 30000.0) {
                                amount_2 = pointer_1[2];
                                if (amount_2 < 5000.0)
                                    return amount_2 > -1000.0;
                            }
                        }
                    }
                }
            }
        }
    }
    return (uint32)value_1;
}

// Sets config flags and tasks on a ped driving a remote car.
int64 prepare_remote_driver_ped(int128 *pointer_1) {
    int64 result, value_1;
    int128 wide_1;

    set_ped_config_flag(pointer_1, 0xB7u, 0);
    set_ped_config_flag(pointer_1, 0xC1u, 1u);
    set_ped_config_flag(pointer_1, 0x1D0u, 0);
    wide_1 = *pointer_1;
    value_1 = 2756243228LL;
    result = call_native_no_result_buffer(NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH, &wide_1, 2);
    if ((uint32)result != -1538724068)
        return call_native_no_result_buffer(NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH, &wide_1, 3);
    return result;
}

// Moves a remote car toward its owner's pose, or decides it may rest.
int64 drive_remote_car(float *pointer_1, int64 game_global_pointer, int64 vehicle, int64 arg_1, int64 arg_2, int64 player_vehicle_slot) {
    int remote_car_pose;
    uint8 value_1;
    int64 player_pose_buffer;

    remote_car_pose = read_remote_car_pose(*(uint8 *)pointer_1);
    value_1 = *(uint8 *)pointer_1;
    if (remote_car_pose)
        return is_player_pose_missing(value_1);
    if (online_vehicles_int_2ca918) {
        if (value_1) {
            if (motion_device_state) {
                player_pose_buffer = find_player_pose_buffer(value_1, 0);
                if (player_pose_buffer) {
                    if (AT(uint64, player_pose_buffer, 34768) &&
                        get_time_microseconds() - AT(uint64, player_pose_buffer, 34768) <= 0x1E847F &&
                        (float)((float)(pointer_1[30] * pointer_1[30]) + (float)(pointer_1[31] * pointer_1[31])) < 1.0) {
                        return 1;
                    }
                }
            }
        }
    }
    if (long_2eb718 && (uint32)steer_remote_car(pointer_1, game_global_pointer, (uint128 *)vehicle, arg_1, (int128 *)arg_2)) {
        AT(uint8, player_vehicle_slot, 12) = 1;
        return 1;
    }
    if (*((uint8 *)pointer_1 + 152))
        return HIGH8(*((uint16 *)pointer_1 + 77)) & 1;
    else
        return 0;
}

// Puts a remote ped in a seat, or takes it out.
int64 set_remote_ped_seat(int64 game_global_pointer, int64 vehicle, int64 arg_1, int64 text, uint8 arg_2) {
    if ((uint8)(arg_2 + 1) > 1u)
        return seat_body_in_vehicle(game_global_pointer, vehicle, arg_1, text, arg_2);
    warp_body_into_seat((uint64 *)vehicle, (uint128 *)text, -1);
    return get_network_object_if_entity(game_global_pointer);
}

// Gives the local car copy velocity and controls toward the owner's pose.
int64 steer_remote_car(float *pointer_1, int64 game_global_pointer, uint128 *pointer_2, int64 arg_1, int128 *pointer_3) {
    char value_1;
    uint32 value_2;
    int value_3, value_4, value_6, value_7, value_8, value_9, can_task_remote_body_2, value_14;
    float amount_1, amount_2, distance, amount_3;
    uint8 value_5;
    int64 network_object, value_10, value_11, value_12, value_13;
    int128 wide_1;
    uint128 *car_drive_state;
    uint128 *car_drive_state_2;
    uint32 *pointer_4;
    uint128 buffer_1[2];
    float buffer_2[3];
    float buffer_3[3];
    uint128 *pointer_5;
    uint32 *pointer_6;
    int128 *tracked_entity_slot;

    value_1 = *(uint8 *)pointer_1;
    pointer_5 = pointer_2;
    car_drive_state = get_car_drive_state(value_1);
    value_2 = 0;
    if (!car_drive_state)
        return value_2;
    value_3 = AT(uint32, synced_vehicle_table, 19168);
    amount_1 = sqrtf((float)(pointer_1[30] * pointer_1[30]) + (float)(pointer_1[31] * pointer_1[31]));
    if (*((uint64 *)car_drive_state + 3) == arg_1) {
        car_drive_state_2 = car_drive_state;
        value_9 = *((uint32 *)car_drive_state + 18);
        pointer_4 = (uint32 *)car_drive_state_2 + 18;
        if (value_9) {
            if ((uint32)(value_3 - value_9) <= 0x1F3F && amount_1 <= 1.5)
                return 1;
            if (value_9 != 1) {
                ++online_vehicles_int_2ceee0;
                *pointer_4 = 1;
            }
            return value_2;
        }
        amount_2 = amount_1;
        tracked_entity_slot = pointer_3;
        pointer_6 = pointer_4;
        value_14 = value_3;
    } else {
        *((uint64 *)car_drive_state + 3) = arg_1;
        *((uint32 *)car_drive_state + 18) = 0;
        value_14 = value_3;
        amount_2 = amount_1;
        tracked_entity_slot = pointer_3;
        pointer_6 = (uint32 *)car_drive_state + 18;
    }
    get_entity_coords_3d(game_global_pointer, buffer_2);
    get_entity_coords_3d(arg_1, buffer_3);
    value_4 = *((uint8 *)pointer_1 + 14);
    value_5 = value_4 - 1;
    value_6 = value_4 - 2;
    value_7 = -1;
    if (value_5 < 0xFEu)
        value_7 = value_6;
    if (*((uint8 *)pointer_1 + 152))
        value_8 = online_vehicles_data_243290[(*((uint8 *)pointer_1 + 155) & 1) == 0];
    else
        value_8 = 1094713344;
    amount_3 = *(float *)&value_8;
    distance = get_distance_for_copies(buffer_2, buffer_3);
    network_object = get_network_object_if_entity(game_global_pointer);
    can_task_remote_body_2 = can_task_remote_body(game_global_pointer);
    value_2 = 0;
    if (amount_2 <= 1.5 && !network_object) {
        if (can_task_remote_body_2) {
            if (amount_3 >= distance && value_7 <= 13) {
                if (value_7 < 0 ||
                    (value_2 = 0, (call_native_int(NATIVE_IS_VEHICLE_SEAT_FREE, tracked_entity_slot, 3, (uint32)value_7, 0, 0) & 1) != 0)) {
                    wide_1 = *tracked_entity_slot;
                    buffer_1[0] = *pointer_5;
                    buffer_1[1] = wide_1;
                    value_10 = -1;
                    value_11 = value_7;
                    value_12 = ((uint8)(*((uint8 *)pointer_1 + 10) >= 2u || distance > 12.0) << 23) + 1065353216LL;
                    value_13 = 1;
                    call_native_no_result_buffer(NATIVE_TASK_ENTER_VEHICLE, buffer_1, 8);
                    *pointer_6 = (value_14 == 0) + value_14;
                    ++online_vehicles_int_2ceedc;
                    return 1;
                }
            }
        }
    }
    return value_2;
}

// Finds, or creates, the driving state of a player id.
uint128 *get_car_drive_state(char arg_1) {
    uint64 i;
    uint128 *current_remote_car_records;
    uint128 *result;
    uint128 *current_remote_car_records_2;

    current_remote_car_records = &remote_car_records;
    result = 0;
    for (i = 0; arg_1 && i <= 0x1F; ++i) {
        if (*(uint8 *)current_remote_car_records == arg_1)
            return current_remote_car_records;
        current_remote_car_records_2 = 0;
        if (!*(uint8 *)current_remote_car_records)
            current_remote_car_records_2 = current_remote_car_records;
        if (!result)
            result = current_remote_car_records_2;
        current_remote_car_records = (uint128 *)((char *)current_remote_car_records + 88);
    }
    if (!result)
        return 0;
    *result = 0u;
    result[1] = 0u;
    *(uint128 *)((char *)result + 56) = 0u;
    *(uint128 *)((char *)result + 72) = 0u;
    result[2] = 0u;
    result[3] = 0u;
    *(uint8 *)result = arg_1;
    return result;
}

// ============================================================================
//  State Packets
// ============================================================================

// Packs the positions of up to 12 vehicle parts into bytes.
int64 read_vehicle_door_states(int64 entity, int64 arg_1) {
    int64 entity_extension, value_2, value_5, result, value_7;
    int value_1, value_3, value_4, value_8;
    uint64 value_6;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5;

    entity_extension = get_entity_extension(entity, 0xFu);
    value_1 = 0;
    if (entity_extension) {
        value_2 = AT(uint64, entity_extension, 48);
        value_3 = AT(uint32, entity_extension, 36);
        value_4 = 12;
        if (value_3 < 12)
            value_4 = value_3;
        value_8 = value_4;
    } else {
        value_2 = 0;
        value_8 = 0;
    }
    value_5 = value_2 + 8;
    AT(uint16, arg_1, 4) = -1;
    *(uint32 *)arg_1 = -1;
    while (1) {
        result = is_valid_pointer(value_2);
        if (!(uint32)result || value_1 >= value_8)
            break;
        value_6 = AT(uint32, value_5, 88);
        if (value_6 <= 5) {
            value_7 = *(uint64 *)value_5;
            if ((uint32)is_valid_pointer(*(uint64 *)value_5)) {
                vector_1 = (Vec128)AT(uint32, value_7, 8);
                vector_2 = vector_1;
                vector_2.m128_f32[0] = vector_1.m128_f32[0] - vector_1.m128_f32[0];
                vector_3 = (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpeqss(vector_2, (Vec128)0)) & *(uint128 *)&vector_1);
                vector_4 = (Vec128)0x3F800000u;
                vector_4.m128_f32[0] = (float)(minf(1.0, vector_3.m128_f32[0]) * 200.0) + 0.5;
                vector_5.m128_i32[0] = 1056964608;
                vector_5.m128_i32[1] = 1056964608;
                vector_5.m128_i32[2] = 1056964608;
                vector_5.m128_i32[3] = 1056964608;
                AT(uint8, arg_1, value_6) = (int)v_blendvps(vector_4, vector_5, v_cmpltss(vector_3, (Vec128)0)).m128_f32[0];
            }
        }
        ++value_1;
        value_5 += 192;
        value_2 += 192;
    }
    return result;
}

// Reads a bit-packed vehicle message into a state structure.
int64 decode_vehicle_state_packet(int64 arg_1, int64 arg_2, int arg_3) {
    uint32 value_1;
    int64 value_2, value_3, value_4, value_6, value_7, value_10;
    int transfer_packet_bits_2, value_5, value_8, value_9;
    int128 wide_1, wide_2;
    Vec256 vector_1;

    value_1 = 0;
    value_7 = arg_2;
    value_8 = 0;
    value_9 = 8 * arg_3;
    wide_2 = 0u;
    AT(uint128, arg_1, 28) = 0u;
    AT(uint128, arg_1, 44) = 0u;
    *(uint128 *)arg_1 = 0u;
    AT(uint128, arg_1, 16) = 0u;
    if ((uint32)transfer_packet_bits(&value_7, 0, 3) == 3) {
        serialize_vehicle_flags(&value_7, arg_1);
        value_2 = arg_1 + 60;
        while (1) {
            while (1) {
                transfer_packet_bits_2 = transfer_packet_bits(&value_7, 0, 2);
                if (!transfer_packet_bits_2 || DWORD1(wide_2))
                    return DWORD1(wide_2) == 0;
                value_10 = 0;
                memset(&vector_1, 0, sizeof(vector_1));
                HIGH8(vector_1.m256_f32[7]) = 127;
                if (transfer_packet_bits_2 != 3)
                    break;
                if (!AT(uint32, arg_1, 56))
                    return 0;
                value_3 = arg_1 + 40LL * AT(int, arg_1, 56) + 20;
            LABEL_11:
                serialize_vehicle_part_record(&value_7, &vector_1, value_3);
                if (!DWORD1(wide_2)) {
                    value_4 = AT(int, arg_1, 56);
                    if (value_4 <= 127) {
                        value_5 = value_4 + 1;
                        value_6 = 40 * value_4;
                        AT(uint32, arg_1, 56) = value_5;
                        *(uint64 *)(value_2 + value_6 + 32) = value_10;
                        wide_1 = *(uint128 *)&vector_1.m256_f32[4];
                        AT(uint128, value_2, value_6) = *(uint128 *)vector_1.m256_f32;
                        *(uint128 *)(value_2 + value_6 + 16) = wide_1;
                    }
                }
            }
            if (transfer_packet_bits_2 != 1) {
                value_3 = 0;
                goto LABEL_11;
            }
            serialize_vehicle_part_list(&value_7, arg_1, 0, DWORD1(wide_2));
        }
    }
    return value_1;
}

// Fills a compact record with a vehicle's damage and state for sending. Careful: this C does not know where the
// original gets xmm1_4 from; the ELF uses the exact code.
int64 capture_vehicle_part_state(int64 arg_1, int64 vehicle_part_definition, int64 text, double amount_1) {
    float amount_2, amount_4, amount_5, amount_6, amount_9;
    int64 value_1, wheel_definition, wheel_definition_2, value_4, value_5, value_6, handling_array, text_2, i, value_9, j, value_12, text_5;
    uint32 value_2, value_7, value_8, value_10, quantize_value_to_range_3, value_13;
    int16 value_3;
    double amount_3, amount_7, amount_8;
    int quantize_value_to_range_2, value_11;
    int128 wide_1, wide_2;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_12;
    Vec256 vector_8, vector_9, vector_10, vector_11;
    int64 *pointer_1;
    float *pointer_2;
    uint8 *text_3;
    uint8 *text_4;
    float buffer_1[16];
    float buffer_2[7];
    float buffer_3[6];

    // Never set in the original either: leftovers of the registers.
    amount_2 = 0;
    value_1 = 0;
    wide_2 = 0u;
    memset(&vector_11, 0, sizeof(vector_11));
    memset(&vector_10, 0, sizeof(vector_10));
    memset(&vector_9, 0, sizeof(vector_9));
    memset(&vector_8, 0, sizeof(vector_8));
    wheel_definition = get_wheel_definition(AT(uint32, vehicle_part_definition, 624));
    value_13 = 0;
    value_2 = 0;
    value_3 = AT(uint16, vehicle_part_definition, 624);
    AT(uint16, text, 16) = 0;
    *(uint128 *)text = 0u;
    AT(uint16, text, 18) = value_3;
    AT(uint64, text, 27) = 0xF0F0F7F00000000LL;
    AT(uint64, text, 20) = 0;
    AT(uint32, text, 35) = 0;
    AT(uint8, text, 39) = 0;
    if (!wheel_definition)
        return value_2;
    wheel_definition_2 = wheel_definition;
    text_5 = text;
    game_85519B0(&vector_8, arg_1, vehicle_part_definition, 0.0, amount_2);
    if (LOW32(vector_8.m256_f32[0]) != *(uint32 *)wheel_definition_2)
        return value_2;
    if ((AT(uint16, wheel_definition_2, 12) & 0x402) != 0 && (*(uint64 *)GAME_D1C6644) > 0.0)
        vector_8.m256_f32[7] = vector_8.m256_f32[7] / (*(uint64 *)GAME_D1C6644);
    value_4 = LOW32(vector_8.m256_f32[7]);
    LOW32(value_4) = sqrtf(vector_8.m256_f32[7] / 0.50999999);
    pointer_1 = (int64 *)(vehicle_part_definition + 280);
    value_5 = 0;
    AT(uint8, text_5, 26) = quantize_value_to_range(
        127, AS_DOUBLE(v_cmpltss((Vec128)0, (Vec128)LOW32(vector_8.m256_f32[7])).m128_u64[0] & value_4), AS(vec_f4, 0.0), AS(vec_f4, 1.0));
    while (value_5 != 15) {
        if (*((uint8 *)pointer_1 - 11)) {
            value_6 = *pointer_1;
            if ((uint32)is_valid_pointer(*pointer_1)) {
                *(uint64 *)&amount_3 = AT(uint32, value_6, 112);
                if (*(float *)&amount_3 >= 0.0) {
                    amount_4 = AT(float, value_6, 116);
                    if (amount_4 <= *(float *)&amount_3) {
                        amount_5 = AT(float, value_6, 120);
                        amount_6 = AT(float, value_6, 124);
                        if (amount_6 <= amount_5)
                            goto LABEL_15;
                    } else {
                        amount_5 = AT(float, value_6, 120);
                        amount_6 = AT(float, value_6, 124);
                    }
                    buffer_3[0] = amount_5;
                    *(uint64 *)&amount_7 = *((uint32 *)pointer_1 - 11);
                    vector_12.m128_f32[0] = amount_6;
                    quantize_value_to_range_2 = quantize_value_to_range(7, amount_7, AS(vec_f4, amount_3), AS(vec_f4, amount_4));
                    AT(uint16, text_5, 22) |=
                        (uint16)((quantize_value_to_range_2 |
                                  (8 * (uint32)quantize_value_to_range(3, AS_DOUBLE((uint64) * ((uint32 *)pointer_1 - 6)),
                                                                       AS(vec_f4, AS_DOUBLE((uint64)LOW32(buffer_3[0]))),
                                                                       AS(vec_f4, vector_12.m128_f32[0]))))
                                 << value_5) |
                        0x8000;
                }
            }
        }
    LABEL_15:
        value_5 += 5;
        pointer_1 += 18;
    }
    handling_array = find_handling_array(AT(uint32, vehicle_part_definition, 132), (int *)&value_13);
    LOW32(wide_1) = 0x7FFFFFFF;
    DWORD1(wide_1) = 0x7FFFFFFF;
    DWORD2(wide_1) = 0x7FFFFFFF;
    HIGH32(wide_1) = 0x7FFFFFFF;
    text_2 = text_5;
    value_7 = 0;
    amount_9 = vector_11.m256_f32[0];
    *(uint128 *)buffer_3 = wide_1;
    while (handling_array && value_7 < value_13) {
        if (*(uint64 *)handling_array == *(uint64 *)vector_8.m256_f32 &&
            AS_FLOAT(AS_UINT32(AT(float, handling_array, 16) - vector_8.m256_f32[4]) & LOW32(buffer_3[0])) < 0.0020000001 &&
            AS_FLOAT(AS_UINT32(AT(float, handling_array, 20) - vector_8.m256_f32[5]) & LOW32(buffer_3[0])) < 0.0020000001 &&
            AS_FLOAT(AS_UINT32(AT(float, handling_array, 24) - vector_8.m256_f32[6]) & LOW32(buffer_3[0])) < 0.0020000001 &&
            AS_FLOAT(AS_UINT32(AT(float, handling_array, 112) - amount_9) & LOW32(buffer_3[0])) < 1.0 &&
            AS_FLOAT(AS_UINT32(AT(float, handling_array, 28) - vector_8.m256_f32[7]) & LOW32(buffer_3[0])) < 0.0020000001) {
            *(uint32 *)text_5 = AT(uint32, vehicle_part_definition, 132);
            AT(uint8, text_2, 24) = value_7;
            return 1;
        }
        ++value_7;
        handling_array += 144;
    }
    AT(float, text_5, 4) = vector_8.m256_f32[1];
    value_8 = 0;
    buffer_2[0] = (float)((float)(vector_9.m256_f32[0] + 1.0) - vector_9.m256_f32[5]) - vector_10.m256_f32[2];
    buffer_2[1] = (float)((float)(1.0 - vector_9.m256_f32[0]) + vector_9.m256_f32[5]) - vector_10.m256_f32[2];
    buffer_2[2] = (float)((float)(1.0 - vector_9.m256_f32[0]) - vector_9.m256_f32[5]) + vector_10.m256_f32[2];
    buffer_2[3] = (float)((float)(vector_9.m256_f32[0] + 1.0) + vector_9.m256_f32[5]) + vector_10.m256_f32[2];
    for (i = 1;; ++i) {
        value_9 = value_8;
        if (i == 4)
            break;
        value_10 = i;
        if (buffer_2[i] <= buffer_2[value_8])
            value_10 = value_8;
        value_8 = value_10;
    }
    buffer_1[0] = (float)((float)(vector_9.m256_f32[0] + 1.0) - vector_9.m256_f32[5]) - vector_10.m256_f32[2];
    vector_1.m128_i32[0] = 1084227584;
    vector_1.m128_i32[1] = 1084227584;
    vector_1.m128_i32[2] = 1084227584;
    vector_1.m128_i32[3] = 1084227584;
    pointer_2 = &buffer_1[4 * value_8];
    buffer_1[1] = vector_9.m256_f32[4] + vector_9.m256_f32[1];
    buffer_1[2] = vector_9.m256_f32[2] + vector_10.m256_f32[0];
    buffer_1[3] = vector_10.m256_f32[1] - vector_9.m256_f32[6];
    buffer_1[4] = vector_9.m256_f32[4] + vector_9.m256_f32[1];
    buffer_1[5] = (float)((float)(1.0 - vector_9.m256_f32[0]) + vector_9.m256_f32[5]) - vector_10.m256_f32[2];
    buffer_1[6] = vector_10.m256_f32[1] + vector_9.m256_f32[6];
    buffer_1[7] = vector_9.m256_f32[2] - vector_10.m256_f32[0];
    buffer_1[8] = vector_9.m256_f32[2] + vector_10.m256_f32[0];
    buffer_1[9] = vector_10.m256_f32[1] + vector_9.m256_f32[6];
    buffer_1[10] = (float)((float)(1.0 - vector_9.m256_f32[0]) - vector_9.m256_f32[5]) + vector_10.m256_f32[2];
    buffer_1[11] = vector_9.m256_f32[4] - vector_9.m256_f32[1];
    buffer_1[12] = vector_10.m256_f32[1] - vector_9.m256_f32[6];
    buffer_1[13] = vector_9.m256_f32[2] - vector_10.m256_f32[0];
    buffer_1[14] = vector_9.m256_f32[4] - vector_9.m256_f32[1];
    buffer_1[15] = (float)((float)(vector_9.m256_f32[0] + 1.0) + vector_9.m256_f32[5]) + vector_10.m256_f32[2];
    vector_2 = (Vec128)LOW32(buffer_2[value_8]);
    vector_3 = (Vec128)0x3F000000u;
    vector_3.m128_f32[0] = 0.5 / sqrtf(vector_2.m128_f32[0]);
    vector_12 = v_blendvps(vector_1, vector_3, v_cmpltss((Vec128)0x3C23D70Au, vector_2));
    value_11 = 2;
    for (j = 0; j != 4; ++j) {
        if (value_9 != j) {
            HIGH32(amount_8) = vector_12.m128_i32[1];
            *(float *)&amount_8 = vector_12.m128_f32[0] * pointer_2[j];
            quantize_value_to_range_3 =
                (uint32)quantize_value_to_range(255, amount_8, AS(vec_f4, AS_DOUBLE(3207922931LL)), AS(vec_f4, 0.70710677)) << value_11;
            value_11 += 8;
            value_8 |= quantize_value_to_range_3;
        }
    }
    text_3 = (uint8 *)text_5;
    value_12 = 0;
    AT(uint32, text_5, 8) = value_8;
    text_4 = text_3;
    while (value_12 != 3) {
        *(uint16 *)&text_4[2 * value_12 + 12] = quantize_value_to_range(1022, AS_DOUBLE((uint64)LOW32(vector_8.m256_f32[value_12 + 4])),
                                                                        AS(vec_f4, AS_DOUBLE(3213021413LL)), AS(vec_f4, 1.022)) -
                                                511;
        ++value_12;
    }
    vector_4 = (Vec128)LOW32(amount_9);
    vector_4.m128_f32[0] = amount_9 / 360.0;
    vector_5 = v_cmpltss((Vec128)(*(uint128 *)&vector_4 & *(uint128 *)buffer_3), (Vec128)0x41100000u);
    vector_4.m128_f32[0] = (float)(amount_9 / 360.0) - v_cvtdq2ps(v_cvttps2dq(vector_4)).m128_f32[0];
    vector_6 = (Vec128)(*(uint128 *)&vector_5 & *(uint128 *)&vector_4);
    vector_7 = vector_6;
    vector_7.m128_f32[0] = vector_6.m128_f32[0] + 1.0;
    text_4[25] = (int)(float)((float)(v_blendvps(vector_6, vector_7, v_cmpltss(vector_6, (Vec128)0)).m128_f32[0] * 128.0) + 0.5) & 0x7F;
    text_4[27] = quantize_value_to_range(127, AS_DOUBLE((uint64)(uint32)wide_2), AS(vec_f4, 0.0), AS(vec_f4, 2.54));
    vector_6.m128_i32[1] = HIGH32(value_1);
    vector_6.m128_f32[0] = (float)HIGH8(vector_11.m256_f32[4]);
    text_4[28] = quantize_value_to_range(15, *(double *)vector_6.m128_u64, AS(vec_f4, 0.0), AS(vec_f4, 255.0));
    text_4[29] = LOW8(vector_11.m256_f32[4]) & 1 | (2 * BYTE1(vector_11.m256_f32[4])) & 2 | (4 * BYTE2(vector_11.m256_f32[4])) & 4;
    return 1;
}

// Turns a compact vehicle record back into full values.
int64 expand_vehicle_state_record(uint32 *pointer_1, uint128 *pointer_2) {
    uint32 value_1, value_2, value_6, value_9;
    int64 handling_array, value_3, value_5, value_7, i;
    int value_4, value_8;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10;
    uint64 value_10, value_11;
    uint32 *wheel_definition;
    uint32 buffer_1[5];

    buffer_1[0] = 0;
    pointer_2[7] = 0u;
    pointer_2[8] = 0u;
    pointer_2[6] = 0u;
    pointer_2[7] = 0u;
    pointer_2[4] = 0u;
    pointer_2[5] = 0u;
    pointer_2[2] = 0u;
    pointer_2[3] = 0u;
    *pointer_2 = 0u;
    pointer_2[1] = 0u;
    value_1 = *pointer_1;
    if (value_1) {
        handling_array = find_handling_array(value_1, (int *)buffer_1);
        value_2 = 0;
        if (handling_array) {
            value_3 = *((uint8 *)pointer_1 + 24);
            if (buffer_1[0] > (uint32)value_3) {
                copy_memory(pointer_2, (const void *)(144 * value_3 + handling_array), 0x84u);
                *(uint64 *)((char *)pointer_2 + 116) = 0;
                *((uint64 *)pointer_2 + 10) = 0;
                return 1;
            }
        }
    } else {
        wheel_definition = (uint32 *)get_wheel_definition(*((uint16 *)pointer_1 + 9));
        value_2 = 0;
        if (wheel_definition) {
            value_4 = *((uint8 *)pointer_1 + 26);
            if (*((uint8 *)pointer_1 + 26)) {
                *(uint32 *)pointer_2 = *wheel_definition;
                *((uint32 *)pointer_2 + 1) = pointer_1[1];
                value_5 = 0;
                *((float *)pointer_2 + 7) = (float)(value_4 * value_4) * 0.000031620064;
                while (value_5 != 3) {
                    *((float *)pointer_2 + value_5 + 4) = (float)*((int16 *)pointer_1 + value_5 + 6) * 0.0020000001;
                    ++value_5;
                }
                vector_1 = (Vec128)0x3F800000u;
                value_6 = pointer_1[2];
                value_7 = value_6 & 3;
                value_8 = 2;
                for (i = 0; i != 4; ++i) {
                    if (value_7 != i) {
                        value_9 = value_6 >> value_8;
                        value_8 += 8;
                        amount_1 = (float)((float)(2.0 * (float)((float)(uint8)value_9 / 255.0)) + -1.0) * 0.70710677;
                        vector_1.m128_f32[0] = vector_1.m128_f32[0] - (float)(amount_1 * amount_1);
                        *(&amount_9 + i) = amount_1;
                    }
                }
                *(&amount_9 + value_7) = sqrtf(maxf(vector_1.m128_f32[0], 0.0));
                vector_2 = (Vec128)0x3F800000u;
                vector_2.m128_f32[0] = 1.0 / sqrtf(1.0 - vector_1.m128_f32[0]);
                vector_2.m128_f32[0] = v_blendvps((Vec128)0x3F800000u, vector_2, v_cmpltss(vector_1, (Vec128)0)).m128_f32[0];
                amount_2 = vector_2.m128_f32[0] * amount_10;
                amount_3 = vector_2.m128_f32[0] * amount_9;
                vector_2.m128_i32[1] = vector_2.m128_i32[0];
                vector_2.m128_i32[2] = vector_2.m128_i32[0];
                vector_2.m128_i32[3] = vector_2.m128_i32[0];
                vector_3 = v_mulps(vector_2, (Vec128)value_11);
                vector_5.m128_i32[0] = vector_3.m128_i32[1];
                *(uint64 *)((char *)vector_5.m128_u64 + 4) = JOIN64(vector_3.m128_u32[3], vector_3.m128_u32[1]);
                vector_5.m128_i32[3] = vector_3.m128_i32[3];
                vector_4 = vector_5;
                amount_4 = vector_3.m128_f32[0] * amount_2;
                vector_6.m128_f32[0] = amount_3;
                vector_6.m128_f32[1] = amount_3;
                vector_6.m128_f32[2] = amount_3;
                vector_6.m128_f32[3] = amount_3;
                *(float *)&value_10 = -(float)(vector_3.m128_f32[1] * amount_2);
                amount_5 = (float)(amount_3 * vector_3.m128_f32[0]) + (float)(vector_3.m128_f32[1] * amount_2);
                *((float *)&value_10 + 1) = vector_3.m128_f32[0] * amount_2;
                amount_6 = (float)(-2.0 * (float)((float)(vector_3.m128_f32[0] * vector_3.m128_f32[0]) +
                                                  (float)(vector_4.m128_f32[0] * vector_4.m128_f32[0]))) +
                           1.0;
                vector_7 = v_fmadd231ps((Vec128)value_10, vector_3, vector_6);
                amount_7 =
                    (float)(-2.0 * (float)((float)(amount_3 * amount_3) + (float)(vector_4.m128_f32[0] * vector_4.m128_f32[0]))) + 1.0;
                amount_8 =
                    (float)(-2.0 * (float)((float)(amount_3 * amount_3) + (float)(vector_3.m128_f32[0] * vector_3.m128_f32[0]))) + 1.0;
                vector_6.m128_f32[0] = (float)(vector_3.m128_f32[0] * vector_3.m128_f32[1]) - (float)(amount_3 * amount_2);
                vector_3.m128_f32[0] = (float)(vector_3.m128_f32[1] * vector_3.m128_f32[0]) + (float)(amount_3 * amount_2);
                vector_4.m128_f32[0] = (float)(amount_3 * vector_3.m128_f32[1]) - amount_4;
                *((float *)pointer_2 + 8) = amount_6;
                vector_8 = vector_4;
                vector_8.m128_i32[1] = vector_3.m128_i32[0];
                *(uint64 *)((char *)pointer_2 + 36) = v_addps(vector_7, vector_7).m128_u64[0];
                *((uint32 *)pointer_2 + 11) = 0;
                *((float *)pointer_2 + 12) = amount_5 + amount_5;
                *((float *)pointer_2 + 13) = amount_7;
                *((float *)pointer_2 + 14) = vector_6.m128_f32[0] + vector_6.m128_f32[0];
                *((uint32 *)pointer_2 + 15) = 0;
                *((uint64 *)pointer_2 + 8) = v_addps(vector_8, vector_8).m128_u64[0];
                *((float *)pointer_2 + 18) = amount_8;
                *((uint32 *)pointer_2 + 19) = 0;
                *((float *)pointer_2 + 24) = (float)*((uint8 *)pointer_1 + 27) * 0.02;
                *((uint32 *)pointer_2 + 25) = wheel_definition[15];
                *((uint32 *)pointer_2 + 26) = wheel_definition[14];
                *((uint32 *)pointer_2 + 27) = wheel_definition[18];
                *((float *)pointer_2 + 28) = (float)*((uint8 *)pointer_1 + 25) * 2.8125;
                *((uint32 *)pointer_2 + 31) = 1065353216;
                *((uint8 *)pointer_2 + 128) = *((uint8 *)pointer_1 + 29) & 1;
                *((uint8 *)pointer_2 + 129) = (*((uint8 *)pointer_1 + 29) & 2) != 0;
                *((uint8 *)pointer_2 + 130) = (*((uint8 *)pointer_1 + 29) & 4) != 0;
                *((uint8 *)pointer_2 + 131) = 17 * *((uint8 *)pointer_1 + 28);
                return 1;
            }
        }
    }
    return value_2;
}

// Probably: converts a 14 bit counter difference into a float.
float decode_time_offset_value(int64 arg_1, int16 arg_2) {
    float result;
    int value_1;

    result = 0.0;
    value_1 = (arg_2 - AT(uint16, arg_1, 20)) & 0x3FFF;
    if (AT(uint8, arg_1, 30))
        value_1 = AT(uint16, arg_1, 20);
    if ((uint32)value_1 < 0x3F9C)
        return (float)value_1 * 0.0625;
    return result;
}

// Reads or writes the flag block of a vehicle message.
int64 serialize_vehicle_flags(int64 arg_1, int64 arg_2) {
    int value_1, value_4, value_5, value_6, transfer_packet_bits_2, transfer_packet_bits_4, transfer_packet_bits_5;
    uint64 value_2, i;
    int64 value_3, value_7, result;
    int16 transfer_packet_bits_3;
    uint8 *pointer_1;

    value_1 = 0;
    value_2 = 10;
    value_3 = 6717438;
    value_4 = 0;
    while (AT(uint32, arg_1, 16) && value_2 < 0x17) {
        if (_bittest64(&value_3, value_2)) {
            value_5 = value_1;
            if (value_2 < 0x13)
                value_5 = value_4;
            value_6 = *(uint16 *)(arg_2 + 2 * value_2) | value_5;
            if (value_2 >= 0x13)
                value_1 = value_6;
            else
                value_4 = value_6;
        }
        ++value_2;
    }
    transfer_packet_bits_5 = transfer_packet_bits((int64 *)arg_1, value_4 != 0, 1);
    transfer_packet_bits_2 = transfer_packet_bits((int64 *)arg_1, value_1 != 0, 1);
    pointer_1 = (uint8 *)&online_vehicles_data_2727e2;
    for (i = 0; i != 23; ++i) {
        if (i < 0xA)
            goto LABEL_16;
        if (i > 0x12) {
            if (transfer_packet_bits_2) {
            LABEL_16:
                transfer_packet_bits_3 = transfer_packet_bits((int64 *)arg_1, *(uint16 *)(arg_2 + 2 * i), *pointer_1);
                goto LABEL_17;
            }
        } else if (transfer_packet_bits_5) {
            goto LABEL_16;
        }
        value_7 = 6717438;
        transfer_packet_bits_3 = 32 * !_bittest64(&value_7, i);
    LABEL_17:
        *(uint16 *)(arg_2 + 2 * i) = transfer_packet_bits_3;
        pointer_1 += 6;
    }
    if (transfer_packet_bits_2)
        transfer_packet_bits_4 = transfer_packet_bits((int64 *)arg_1, AT(uint32, arg_2, 48), 32);
    else
        transfer_packet_bits_4 = 0;
    AT(uint32, arg_2, 48) = transfer_packet_bits_4;
    result = transfer_packet_bits((int64 *)arg_1, AT(uint32, arg_2, 52), 1);
    AT(uint32, arg_2, 52) = result;
    AT(uint32, arg_1, 24) = result;
    return result;
}

// Reads or writes the list of per-part records of a vehicle message.
int64 serialize_vehicle_part_list(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_3, value_4, value_5, transfer_packet_bits_6, transfer_packet_bits_7;
    uint64 value_2;
    uint8 transfer_packet_bits_2;
    int64 result, value_7, value_8, value_9, value_10, value_11;
    int128 wide_1, wide_2;
    int transfer_packet_bits_4, value_6;
    char transfer_packet_bits_5;
    Vec256 vector_1;
    uint32 *transfer_packet_bits_3;

    value_1 = 0;
    value_2 = 0;
    value_10 = arg_2;
    while (arg_3 && value_2 < 0x80) {
        if (*(int16 *)(arg_3 + 2 * value_2) >= 0)
            value_1 = value_2;
        ++value_2;
    }
    transfer_packet_bits_7 = transfer_packet_bits((int64 *)arg_1, transfer_packet_bits_7, 32);
    serialize_part_header_bits(arg_1, &transfer_packet_bits_7);
    transfer_packet_bits_2 = transfer_packet_bits((int64 *)arg_1, HIGH8(value_11), 7);
    HIGH8(value_11) = transfer_packet_bits_2;
    transfer_packet_bits_6 = transfer_packet_bits((int64 *)arg_1, value_1, 7);
    value_3 = 0;
    result = value_10 + 60;
    value_9 = value_10 + 60;
    while (value_3 <= transfer_packet_bits_6 && !AT(uint32, arg_1, 20)) {
        value_4 = 0;
        if (arg_3)
            LOW8(value_4) = *(uint16 *)(arg_3 + 2LL * value_3) >= 0;
        result = transfer_packet_bits((int64 *)arg_1, value_4, 1);
        if ((uint32)result) {
            transfer_packet_bits_3 = &transfer_packet_bits_7;
            if (arg_3)
                transfer_packet_bits_3 = (uint32 *)(value_9 + 40LL * *(int16 *)(arg_3 + 2LL * value_3));
            wide_1 = *((uint128 *)transfer_packet_bits_3 + 1);
            *(uint128 *)vector_1.m256_f32 = *(uint128 *)transfer_packet_bits_3;
            *(uint128 *)&vector_1.m256_f32[4] = wide_1;
            value_8 = *((uint64 *)transfer_packet_bits_3 + 4);
            value_5 = HIGH8(vector_1.m256_f32[7]);
            transfer_packet_bits_4 = transfer_packet_bits((int64 *)arg_1, HIGH8(vector_1.m256_f32[7]) != transfer_packet_bits_2, 1);
            transfer_packet_bits_5 = transfer_packet_bits_2;
            if (transfer_packet_bits_4)
                transfer_packet_bits_5 = transfer_packet_bits((int64 *)arg_1, value_5, 7);
            HIGH8(vector_1.m256_f32[7]) = transfer_packet_bits_5;
            LOW8(vector_1.m256_f32[6]) = value_3;
            result = serialize_part_damage_values(arg_1, &vector_1);
            if (!arg_3 && !AT(uint32, arg_1, 20)) {
                result = AT(int, value_10, 56);
                if (result <= 127) {
                    value_6 = result + 1;
                    result *= 40;
                    AT(uint32, value_10, 56) = value_6;
                    value_7 = value_9;
                    *(uint64 *)(value_9 + result + 32) = value_8;
                    wide_2 = *(uint128 *)&vector_1.m256_f32[4];
                    AT(uint128, value_7, result) = *(uint128 *)vector_1.m256_f32;
                    *(uint128 *)(value_7 + result + 16) = wide_2;
                }
            }
        }
        ++value_3;
    }
    return result;
}

// Reads or writes one part record, optionally relative to the previous one.
int64 serialize_vehicle_part_record(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint16 transfer_packet_bits_2;
    int value_1, transfer_packet_bits_4;
    int64 value_2, i;
    uint32 value_3, transfer_packet_bits_3;
    uint32 *pointer_1;

    if ((uint32)transfer_packet_bits((int64 *)arg_1, AT(uint32, arg_1, 28) == AT(uint16, arg_2, 18), 1))
        transfer_packet_bits_2 = AT(uint16, arg_1, 28);
    else
        transfer_packet_bits_2 = transfer_packet_bits((int64 *)arg_1, AT(uint16, arg_2, 18), 9);
    AT(uint16, arg_2, 18) = transfer_packet_bits_2;
    AT(uint32, arg_1, 28) = transfer_packet_bits_2;
    if (arg_3) {
        AT(uint64, arg_2, 4) = AT(uint64, arg_3, 4);
        AT(uint16, arg_2, 20) = AT(uint16, arg_3, 20);
        AT(uint8, arg_2, 30) = AT(uint8, arg_3, 30);
        AT(uint32, arg_2, 12) = AT(uint32, arg_3, 12);
        AT(uint16, arg_2, 16) = AT(uint16, arg_3, 16);
    } else {
        value_1 = AT(uint32, arg_2, 4);
        pointer_1 = online_vehicles_data_272870;
        value_2 = 0;
        value_3 = 58;
        while (value_2 != 58) {
            if (*pointer_1 == value_1) {
                value_3 = value_2;
                break;
            }
            ++value_2;
            ++pointer_1;
        }
        transfer_packet_bits_3 = transfer_packet_bits((int64 *)arg_1, value_3, 6);
        if (transfer_packet_bits_3 > 0x39)
            transfer_packet_bits_4 = transfer_packet_bits((int64 *)arg_1, AT(uint32, arg_2, 4), 32);
        else
            transfer_packet_bits_4 = online_vehicles_data_272870[transfer_packet_bits_3];
        AT(uint32, arg_2, 4) = transfer_packet_bits_4;
        for (i = 6; i != 9; ++i)
            *(uint16 *)(arg_2 + 2 * i) = transfer_packet_bits((int64 *)arg_1, *(int16 *)(arg_2 + 2 * i) + 512, 10) - 512;
        AT(uint32, arg_2, 8) = transfer_packet_bits((int64 *)arg_1, AT(uint32, arg_2, 8), 26);
        serialize_part_header_bits(arg_1, arg_2);
    }
    AT(uint8, arg_2, 25) = transfer_packet_bits((int64 *)arg_1, AT(uint8, arg_2, 25), 7);
    AT(uint8, arg_2, 26) = transfer_packet_bits((int64 *)arg_1, AT(uint8, arg_2, 26), 7);
    AT(uint8, arg_2, 27) = transfer_packet_bits((int64 *)arg_1, AT(uint8, arg_2, 27), 7);
    AT(uint8, arg_2, 29) = transfer_packet_bits((int64 *)arg_1, AT(uint8, arg_2, 29), 3);
    AT(uint8, arg_2, 28) = transfer_packet_bits((int64 *)arg_1, AT(uint8, arg_2, 28), 4);
    return serialize_part_damage_values(arg_1, arg_2);
}

// Reads or writes a record's flag bit and 14 bit value.
int64 serialize_part_header_bits(int64 arg_1, int64 arg_2) {
    int64 result;

    AT(uint8, arg_2, 30) = transfer_packet_bits((int64 *)arg_1, AT(uint8, arg_2, 30), 1);
    result = transfer_packet_bits((int64 *)arg_1, AT(uint16, arg_2, 20), 14);
    AT(uint16, arg_2, 20) = result;
    return result;
}

// Packs up to 26 vehicle mod entries into compact words.
int64 pack_vehicle_recipe_values(int64 ped_task_component, int64 text) {
    int value_1;
    int64 result, i;
    uint32 value_2;
    uint64 value_3;

    value_1 = AT(uint32, ped_task_component, 952) & ~(AT(int, ped_task_component, 952) >> 31);
    result = 26;
    if (value_1 < 26)
        result = (uint32)value_1;
    for (i = 0; result != i; ++i) {
        value_2 = *(uint32 *)(ped_task_component + 4 * i + 848);
        HIGH32(value_3) = (uint16)value_2 >> 12;
        LOW32(value_3) = value_2;
        *(uint32 *)(text + 4 * i) = (value_3 >> 16) | (((value_2 >> 8) & 0xF) << 20) |
                                    ((((value_2 >> 8) & 0xF) == *(uint8 *)(ped_task_component + ((uint16)value_2 >> 12) + 968)) << 24);
    }
    return result;
}

// Lists and sorts the hashes of parts fitted on a vehicle, skipping one kind.
int64 collect_vehicle_mod_hashes(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 entity_fragment_data, vehicle_model_info, value_4, value_5;
    uint32 value_1;
    uint64 value_2, i;
    int value_3;

    entity_fragment_data = get_entity_fragment_data(arg_1);
    value_1 = 0;
    if (entity_fragment_data) {
        value_2 = AT(uint32, entity_fragment_data, 772);
        if ((uint32)(value_2 - 1024) >= 0xFFFFFC01) {
            value_5 = AT(uint64, entity_fragment_data, 776);
            if ((uint32)is_valid_pointer(value_5)) {
                value_1 = 0;
                for (i = 0; i < value_2 && value_1 < arg_3; ++i) {
                    vehicle_model_info = *(uint64 *)(value_5 + 8 * i);
                    if ((uint32)is_valid_pointer(vehicle_model_info)) {
                        value_3 = AT(uint32, vehicle_model_info, 28);
                        if (value_3) {
                            if ((uint32)get_model_info_type_hash(vehicle_model_info) != -1940454878) {
                                value_4 = value_1++;
                                *(uint32 *)(arg_2 + 4 * value_4) = value_3;
                            }
                        }
                    }
                }
                sort_small_number_list(arg_2, value_1);
            }
        }
    }
    return value_1;
}

// Encodes a vehicle's colors seed, plate text and dirt level as tagged tokens.
int64 encode_plate_and_dirt_tokens(int64 arg_1, uint32 *pointer_1) {
    uint32 entity_model_hash, value_3, encode_plate_character_2;
    int value_1, value_4, value_6, value_7;
    int64 value_2, value_5;
    float amount_1;
    int128 wide_1;
    uint32 *pointer_2;
    uint64 buffer_1[6];

    pointer_2 = pointer_1;
    entity_model_hash = get_entity_model_hash(arg_1);
    value_1 = -18001920;
    value_2 = 0;
    while (value_2 != 36) {
        value_3 = entity_model_hash >> value_2;
        value_2 += 12;
        value_4 = value_1 + (value_3 & 0xFFF);
        value_1 += 4096;
        *pointer_1++ = value_4;
    }
    if (!(uint32)read_vehicle_plate_text(arg_1, buffer_1))
        return 3;
    value_5 = 0;
    value_6 = 0;
    while (value_5 != 4) {
        encode_plate_character_2 = (uint32)encode_plate_character(*((char *)buffer_1 + 2 * value_5)) << 6;
        value_7 = value_6 | encode_plate_character(*((char *)buffer_1 + 2 * value_5 + 1));
        value_6 += 4096;
        pointer_2[value_5++ + 3] = encode_plate_character_2 | value_7 | 0xFEED0000;
    }
    get_entity_script_handle(arg_1, &wide_1);
    LOW32(amount_1) = call_native_int(NATIVE_GET_VEHICLE_DIRT_LEVEL, &wide_1, 2, 0, 0, 0);
    pointer_2[7] = quantize_unit_to_nibble(amount_1) | 0xFEED4000;
    return 8;
}

// Copies the eight plate characters of a vehicle.
int64 read_vehicle_plate_text(int64 arg_1, uint64 *pointer_1) {
    uint32 value_1;
    int64 value_2;

    value_1 = 0;
    value_2 = 0;
    if ((uint32)is_online_feature_enabled(3) && is_live_vehicle_pointer(arg_1, 0))
        value_2 = game_A9B3A0(AT(uint32, arg_1, 156));
    if ((uint32)is_valid_pointer(value_2)) {
        *pointer_1 = AT(uint64, value_2, 1288);
        return 1;
    }
    return value_1;
}

// Maps a digit or capital letter to a small code, else zero.
int64 encode_plate_character(int arg_1) {
    uint32 value_1;

    if ((uint8)(arg_1 - 48) <= 9u)
        return (uint32)(arg_1 - 47);
    value_1 = 0;
    if ((uint8)(arg_1 - 65) < 0x1Au)
        return (uint32)(arg_1 - 54);
    return value_1;
}

// Scales a 0..1 float to a value from 0 to 15.
int64 quantize_unit_to_nibble(float amount_1) {
    int64 result;

    result = 0;
    if (amount_1 > 0.0 && (float)(amount_1 - amount_1) == 0.0)
        return (int64)(float)((float)(minf(1.0, amount_1) * 15.0) + 0.5);
    return result;
}

// Packs a vehicle's position, motion values and input flags into a record.
char pack_vehicle_input_state(int64 arg_1, int64 arg_2) {
    int64 value_1;
    Vec128 vector_1, vector_2, vector_3;
    char value_2, result;

    AT(uint128, arg_2, 16) = 0u;
    AT(uint128, arg_2, 32) = 0u;
    *(uint128 *)arg_2 = 0u;
    AT(uint128, arg_2, 16) = 0u;
    *(uint64 *)arg_2 = AT(uint64, arg_1, 96);
    AT(uint32, arg_2, 8) = AT(uint32, arg_1, 104);
    AT(uint32, arg_2, 12) = AT(uint32, arg_1, 6724);
    AT(uint32, arg_2, 16) = AT(uint32, arg_1, 6720);
    AT(uint32, arg_2, 20) = AT(uint32, arg_1, 6192);
    AT(uint32, arg_2, 24) = AT(uint32, arg_1, 4332);
    AT(uint32, arg_2, 28) = AT(uint32, arg_1, 4336);
    AT(uint32, arg_2, 32) = AT(uint32, arg_1, 4352);
    AT(uint32, arg_2, 36) = AT(uint32, arg_1, 4356);
    value_1 = 28;
    vector_1.m128_i32[0] = -1023541248;
    vector_1.m128_i32[1] = -1023541248;
    vector_1.m128_i32[2] = -1023541248;
    vector_1.m128_i32[3] = -1023541248;
    while (value_1 != 31) {
        vector_2 = (Vec128) * (uint32 *)(arg_1 + 4 * value_1);
        vector_3 = (Vec128)0x3F800000u;
        vector_3.m128_f32[0] = minf(1.0, vector_2.m128_f32[0]) * 127.0;
        *(uint8 *)(arg_2 + value_1++ + 12) = (int)v_blendvps(vector_3, vector_1, v_cmpltss(vector_2, (Vec128)0xBF800000)).m128_f32[0];
    }
    AT(uint8, arg_2, 43) = *(uint8 *)arg_1;
    value_2 = (AT(uint8, arg_1, 4385) != 0) | (2 * (AT(uint8, arg_1, 4386) != 0)) | (4 * (AT(uint8, arg_1, 4387) != 0)) |
              (8 * (AT(uint8, arg_1, 4388) != 0));
    result = value_2 | (16 * is_instant_hit_weapon(AT(uint32, arg_1, 8024)));
    AT(uint8, arg_2, 44) = result;
    return result;
}

// Probably: packs two vehicle boolean states into a byte.
char read_vehicle_engine_bits(int64 recorded_vehicle) {
    char is_entity_on_fire;
    int128 buffer_1[2];

    get_entity_script_handle(recorded_vehicle, buffer_1);
    is_entity_on_fire = call_native_int(NATIVE_IS_ENTITY_ON_FIRE, buffer_1, 2, 0, 0, 0) & 1;
    return is_entity_on_fire | (2 * is_ped_aiming_or_armed(recorded_vehicle));
}

// Reads a player's car position when the car has the expected physics type.
int64 read_remote_car_pose(uint8 arg_1) {
    int64 remote_player_record;
    uint32 value_1;
    float buffer_1[5];
    float buffer_2[7];

    remote_player_record = find_remote_player_record(arg_1);
    value_1 = 0;
    if (remote_player_record && has_vehicle_physics_type(*(uint64 **)(remote_player_record + 16)))
        return (uint32)sample_remote_car_pose(arg_1, 0, buffer_2, buffer_1);
    return value_1;
}

// Records owner, seat, motion and speed data of a synced car.
void capture_local_car_extras(int64 monotonic_time_us) {
    int64 ped_network_object, value_1, i, value_2;
    int model_variation_index, current_weapon_hash;
    float amount_1;
    Vec128 vector_1;
    int128 wide_1;
    Vec256 vector_2;

    ped_network_object = AT(uint64, monotonic_time_us, 112);
    if (ped_network_object && AT(uint8, monotonic_time_us, 51)) {
        AT(uint8, monotonic_time_us, 168) |= 1u;
        AT(uint8, monotonic_time_us, 175) = 1;
        AT(uint32, monotonic_time_us, 192) = get_entity_model_hash(ped_network_object);
        model_variation_index = get_model_variation_index(ped_network_object);
        AT(uint8, monotonic_time_us, 173) = model_variation_index & ~(uint8)(model_variation_index >> 31);
        AT(uint8, monotonic_time_us, 174) = get_ped_seat_in_vehicle(ped_network_object, AT(uint64, monotonic_time_us, 24));
        get_entity_world_position(ped_network_object, monotonic_time_us + 240);
        convert_axes_to_quaternion(ped_network_object + 64, ped_network_object + 80, ped_network_object + 96, monotonic_time_us + 264);
        value_2 = 0;
        wide_1 = 0u;
        memset(&vector_2, 0, sizeof(vector_2));
        if ((uint32)is_car_sync_enabled()) {
            get_entity_script_handle(ped_network_object, &wide_1);
            call_native_with_result(NATIVE_GET_ENTITY_VELOCITY, &wide_1, 3, (char *)&vector_2);
        } else {
            vector_2.m256_f32[2] = AT(float, monotonic_time_us, 108);
            *(uint64 *)vector_2.m256_f32 = AT(uint64, monotonic_time_us, 100);
        }
        value_1 = monotonic_time_us + 280;
        AT(float, monotonic_time_us, 288) = vector_2.m256_f32[2];
        AT(uint64, monotonic_time_us, 280) = *(uint64 *)vector_2.m256_f32;
        for (i = 0; i != 3; ++i) {
            amount_1 = *(float *)(value_1 + 4 * i);
            vector_1 = (Vec128)LOW32(amount_1);
            vector_1.m128_f32[0] = amount_1 - amount_1;
            *(uint32 *)(value_1 + 4 * i) = v_cmpeqss(vector_1, (Vec128)0LL).m128_u32[0] & LOW32(amount_1);
        }
        current_weapon_hash = get_current_weapon_hash(ped_network_object);
        if (current_weapon_hash) {
            AT(uint8, monotonic_time_us, 176) = 1;
            AT(uint32, monotonic_time_us, 180) = current_weapon_hash;
        }
    }
}

// Maps a plate code back to a digit, letter or space.
int64 decode_plate_character(int arg_1) {
    int64 result;

    if ((uint32)(arg_1 - 1) <= 9)
        return (uint32)(arg_1 + 47);
    result = 32;
    if ((uint32)(arg_1 - 11) < 0x1A)
        return (uint32)(char)(arg_1 + 54);
    return result;
}

// Centres the text within an eight-character plate.
int64 center_plate_text(int64 text, int64 text_2) {
    int64 value_1, result, value_3, value_5;
    int value_2;
    uint64 i, j;
    int64 value_4;
    char value_6;

    value_1 = 0;
    value_2 = 8;
    while (value_1 != 8) {
        if (AT(uint8, text, value_1) != 32) {
            value_2 = value_1;
            break;
        }
        ++value_1;
    }
    for (i = 8; i > value_2; --i) {
        if (*(uint8 *)(text + i - 1) != 32)
            goto LABEL_11;
    }
    LOW32(i) = value_2;
LABEL_11:
    result = (value_2 - (int)i + 8) / 2;
    value_3 = value_2 - (int)result;
    value_4 = (int)result + (int)i - value_2;
    value_5 = value_3 + text;
    for (j = 0; j != 8; ++j) {
        value_6 = 32;
        if (j >= (int)result && (int64)j < value_4)
            value_6 = AT(uint8, value_5, j);
        AT(uint8, text_2, j) = value_6;
    }
    return result;
}

// Hashes eight plate characters to a number from 1 to 255.
int64 hash_plate_text(int64 text, int64 text_2, int64 arg_1) {
    uint32 value_1;
    int64 i;
    int value_2, value_3;

    value_1 = 0;
    for (i = 0; i != 8; ++i) {
        value_2 = 31 * value_1;
        value_3 = AT(uint8, text, i);
        value_1 = value_2 + value_3;
    }
    return value_1 % 0xFF + 1;
}

// Returns a mod record's hash and whether it is of kind 1.
int64 get_mod_hash_and_kind(int64 arg_1, uint32 *pointer_1) {
    int64 vehicle_model_info;
    int value_1;

    vehicle_model_info = find_vehicle_model_info(arg_1);
    value_1 = 0;
    if (vehicle_model_info)
        LOW8(value_1) = AT(uint8, vehicle_model_info, 25) == 1;
    *pointer_1 = value_1;
    return get_model_info_type_hash(vehicle_model_info);
}

// Probably: resolves a named vehicle property and reads its bit.
int64 read_vehicle_light_bit(int64 entity, int arg_1) {
    int64 value_1, entity_extension, value_2;
    int name_index;

    LOW32(value_1) = -1;
    if (!*((uint16 *)&remote_car_records + arg_1 + 1412)) {
        value_2 = (*(uint64 *)GAME_D056530);
        if (!(uint32)is_valid_pointer((*(uint64 *)GAME_D056530)))
            return (uint32)value_1;
        name_index = find_name_index_in_table(value_2, (*(uint64 *)GAME_D056528), online_vehicles_data_273030[arg_1]);
        if (name_index < 0)
            return (uint32)value_1;
        *((uint16 *)&remote_car_records + arg_1 + 1412) = name_index + 1;
    }
    if (entity && (uint32)is_entity_vehicle(entity))
        entity_extension = get_entity_extension(entity, 0x1Cu);
    else
        entity_extension = 0;
    if ((uint32)is_valid_pointer(entity_extension))
        return (AT(uint64, entity_extension, 32) >> (*((uint8 *)&remote_car_records + 2 * arg_1 + 2824) - 1)) & 1LL;
    return (uint32)value_1;
}

// Probably: binary searches a hash table and checks the entry's kind is 1.
int64 is_recipe_hash_kind_one(uint32 arg_1) {
    int64 game_global_pointer, game_global_pointer_2, value_2, value_6, value_7;
    bool value_1;
    int is_valid;
    uint32 value_3, value_4, value_5, value_8;
    int64 result;

    game_global_pointer = read_game_global_pointer(GAME_DC27220);
    game_global_pointer_2 = read_game_global_pointer(GAME_EA7DAC0);
    value_1 = 0;
    if (game_global_pointer)
        value_2 = AT(uint64, game_global_pointer, 24);
    else
        value_2 = 0;
    is_valid = is_valid_pointer(value_2);
    if (!arg_1 || !is_valid) {
    LABEL_14:
        value_3 = 0;
        goto LABEL_15;
    }
    value_3 = 0;
    if (game_global_pointer_2) {
        value_4 = AT(uint32, game_global_pointer, 20);
        if (value_4) {
            value_3 = 0;
            value_1 = 0;
            if (AT(uint8, game_global_pointer, 32) == 1)
                value_1 = AT(uint8, game_global_pointer, 33) != 1;
            if (value_4 < 0x10000)
                value_3 = AT(uint32, game_global_pointer, 20);
            goto LABEL_15;
        }
        value_1 = 0;
        goto LABEL_14;
    }
LABEL_15:
    result = 0;
    value_5 = 0;
    while (value_5 < value_3) {
        value_6 = (value_5 + value_3) >> 1;
        if (!value_1)
            value_6 = value_5;
        value_7 = *(uint32 *)(value_2 + 4 * value_6);
        if (*(uint32 *)(value_2 + 4 * value_6))
            value_8 = *(uint32 *)(game_global_pointer_2 + value_7 + 28);
        else
            value_8 = 0;
        if (value_8 == arg_1)
            return *(uint8 *)(game_global_pointer_2 + (uint32)(value_7 + 25)) == 1;
        if (value_8 > arg_1 && value_1)
            value_3 = value_6;
        else
            value_5 = value_6 + 1;
    }
    return result;
}

// ============================================================================
//  Damage And Glass
// ============================================================================

// Reads or writes the three damage values of a part record.
int64 serialize_part_damage_values(int64 arg_1, int64 arg_2) {
    uint32 value_1, value_2, value_5;
    int value_3, value_9, transfer_packet_bits_2, transfer_packet_bits_4, transfer_packet_bits_5;
    int64 value_4, value_10, result;
    int64 value_6, value_7;
    int value_8;
    char value_11, transfer_packet_bits_3;

    value_1 = AT(uint16, arg_2, 22);
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    while (value_4 != 3) {
        LOW32(value_6) = 1;
        if (*(uint8 *)(arg_2 + value_4 + 32) >= 0xFu)
            value_6 = *(uint8 *)(arg_2 + value_4 + 35) != 0;
        value_2 |= value_6 << value_4;
        value_7 = ((value_1 >> value_3) & 0x1F) != 0;
        value_3 += 5;
        value_8 = value_7 << value_4++;
        value_5 |= value_8;
    }
    transfer_packet_bits_4 = 0;
    transfer_packet_bits_5 = 0;
    if ((uint32)transfer_packet_bits((int64 *)arg_1, value_2 != 0, 1))
        transfer_packet_bits_5 = transfer_packet_bits((int64 *)arg_1, value_2, 3);
    value_9 = 0;
    if ((uint32)transfer_packet_bits((int64 *)arg_1, AT(uint16, arg_2, 22) >> 15, 1)) {
        value_9 = 0x8000;
        transfer_packet_bits_4 = transfer_packet_bits((int64 *)arg_1, value_5, 3) | 8;
    }
    value_10 = 0;
    value_11 = 0;
    while (value_10 != 3) {
        transfer_packet_bits_2 = transfer_packet_bits_5;
        if (_bittest(&transfer_packet_bits_2, value_10)) {
            *(uint8 *)(arg_2 + value_10 + 32) = transfer_packet_bits((int64 *)arg_1, *(uint8 *)(arg_2 + value_10 + 32), 4);
            transfer_packet_bits_3 = transfer_packet_bits((int64 *)arg_1, *(uint8 *)(arg_2 + value_10 + 35), 3);
        } else {
            *(uint8 *)(arg_2 + value_10 + 32) = 15;
            transfer_packet_bits_3 = 0;
        }
        *(uint8 *)(arg_2 + value_10 + 35) = transfer_packet_bits_3;
        if (((1 << value_10) & transfer_packet_bits_4) != 0)
            value_9 |= (uint32)transfer_packet_bits((int64 *)arg_1, (AT(uint16, arg_2, 22) >> value_11) & 0x1F, 5) << value_11;
        ++value_10;
        value_11 += 5;
    }
    AT(uint16, arg_2, 22) = value_9;
    if (AT(uint32, arg_1, 24) && (uint32)transfer_packet_bits((int64 *)arg_1, AT(uint8, arg_2, 38) != 0, 1))
        result = transfer_packet_bits((int64 *)arg_1, AT(uint8, arg_2, 38), 2);
    else
        result = 0;
    AT(uint8, arg_2, 38) = result;
    return result;
}

// Tells whether a vehicle copy should be treated as wrecked.
int64 should_copy_be_wreck(int64 arg_1, int arg_2) {
    int64 result;
    uint64 value_1;

    if (AT(uint8, arg_1, 75))
        return 1;
    result = AT(uint64, arg_1, 32);
    if (!result) {
        if (arg_2) {
            LOW8(result) = AT(uint64, synced_vehicle_table, 19168) - AT(uint64, arg_1, 24) >= 0x7D0u;
            return (uint8)result;
        }
        goto LABEL_9;
    }
    value_1 = AT(uint64, synced_vehicle_table, 19168) - result;
    LOW8(result) = 1;
    if (value_1 <= 0x5DB) {
        if (arg_2) {
            LOW8(result) = is_vehicle_look_idle(arg_1 + 8);
            return (uint8)result;
        }
    LABEL_9:
        LOW8(result) = 0;
    }
    return (uint8)result;
}

// Records a vehicle handle and position in a 24 entry list and unfreezes it.
int64 remember_wrecked_vehicle(int64 vehicle, uint128 *pointer_1, int64 arg_1) {
    int64 result, i, current_synced_vehicle_table;
    int value_1, value_2;
    uint32 buffer_1[11];

    buffer_1[0] = HIGH32(result);
    for (i = 0; i != 960; i += 40) {
        result = synced_vehicle_table;
        if (!*(uint64 *)((char *)0x3C0D0LL + synced_vehicle_table + i)) {
            result = is_live_vehicle_pointer(vehicle, buffer_1);
            if ((uint32)result) {
                current_synced_vehicle_table = synced_vehicle_table;
                value_1 = buffer_1[0];
                value_2 = AT(uint32, synced_vehicle_table, 19168);
                *(uint64 *)((char *)0x3C0D0LL + synced_vehicle_table + i) = vehicle;
                *(uint128 *)(current_synced_vehicle_table + i + 245976) = *pointer_1;
                *(uint64 *)(current_synced_vehicle_table + i + 245992) = arg_1;
                *(uint32 *)(current_synced_vehicle_table + i + 246000) = value_1;
                *(uint32 *)(current_synced_vehicle_table + i + 246004) = value_2;
                return set_wreck_frozen_state(pointer_1, 0);
            }
        }
    }
    return result;
}

// Freezes a vehicle or restores it.
int64 set_wreck_frozen_state(int64 tracked_entity_slot, int arg_1) {
    int64 entity, value_1, value_2;

    if (arg_1) {
        entity = get_entity_from_handle((uint64 *)tracked_entity_slot);
        if ((uint32)is_entity_vehicle(entity))
            return release_vehicle_to_game(tracked_entity_slot);
        value_1 = 2;
        value_2 = NATIVE_RESET_ENTITY_ALPHA;
    } else {
        value_1 = 4;
        value_2 = NATIVE_SET_ENTITY_ALPHA;
    }
    return call_native_int(value_2, (int128 *)tracked_entity_slot, value_1, 0, 0, 0);
}

// Records when a vehicle copy was first seen wrecked.
int64 mark_copy_wrecked_time(int64 vehicle_copy) {
    if (AT(uint8, vehicle_copy, 75))
        return 1;
    if (!AT(uint64, vehicle_copy, 32) && (uint32)is_remote_entity_still_ours((int64 *)vehicle_copy)) {
        if ((uint32)is_entity_vehicle(*(uint64 *)vehicle_copy))
            AT(uint64, vehicle_copy, 32) = (AT(uint64, synced_vehicle_table, 19168) == 0) + AT(uint64, synced_vehicle_table, 19168);
        else
            ++online_vehicles_int_2cee2c;
    }
    return AT(uint64, vehicle_copy, 32) != 0;
}

// Records a vehicle's doors, windows, tyres and engine flags into a few bytes.
char read_vehicle_damage_state(int64 text, int64 arg_1) {
    int64 entity, entity_2;
    uint64 value_1;
    char is_ped_aiming_or_armed_2, is_entity_on_fire, result;

    entity = get_entity_from_handle((uint64 *)text);
    *(uint32 *)arg_1 = 0;
    AT(uint16, arg_1, 4) = 0;
    entity_2 = entity;
    AT(uint8, arg_1, 4) = read_health_as_byte(NATIVE_GET_VEHICLE_BODY_HEALTH, text);
    value_1 = 0;
    AT(uint8, arg_1, 5) = read_health_as_byte(NATIVE_GET_VEHICLE_ENGINE_HEALTH, text);
    while (value_1 != 6) {
        *(uint8 *)arg_1 |= (call_native_int(NATIVE_IS_VEHICLE_DOOR_FULLY_OPEN, (int128 *)text, 3, value_1, 0, 0) & 1) << value_1;
        AT(uint8, arg_1, 1) |= (call_native_int(NATIVE_IS_VEHICLE_DOOR_BROKEN, (int128 *)text, 3, value_1, 0, 0) & 1) << value_1;
        AT(uint8, arg_1, 2) |= (call_native_int(NATIVE_IS_VEHICLE_TYRE_BURST, (int128 *)text, 4, value_1, 0, 0) & 1) << value_1;
        if (value_1 <= 3 && (call_native_int(NATIVE_IS_VEHICLE_WINDOW_INTACT, (int128 *)text, 3, value_1, 0, 0) & 1) == 0 &&
            (!entity_2 || get_vehicle_wheel_damage(entity_2, (uint32)value_1) <= 0.30000001))
            AT(uint8, arg_1, 3) |= 1 << value_1;
        ++value_1;
    }
    is_ped_aiming_or_armed_2 = 0;
    is_entity_on_fire = call_native_int(NATIVE_IS_ENTITY_ON_FIRE, (int128 *)text, 2, 0, 0, 0);
    if (entity_2)
        is_ped_aiming_or_armed_2 = (uint8)is_ped_aiming_or_armed(entity_2) << 7;
    *(uint8 *)arg_1 |= is_ped_aiming_or_armed_2 | (is_entity_on_fire << 6) & 0x40;
    result = ((uint32)call_native_int(NATIVE_GET_CONVERTIBLE_ROOF_STATE, (int128 *)text, 2, 0, 0, 0) - 1 < 2) << 6;
    AT(uint8, arg_1, 1) |= result;
    return result;
}

// Compares two damage records, allowing small drift in the health bytes.
int64 has_vehicle_damage_changed(int64 arg_1, int64 text) {
    int64 value_1;

    LOW32(value_1) = 1;
    if (!(uint32)memcmp((uint64 *)arg_1, (uint64 *)text, 4u) && (int)abs_byte_difference(AT(uint8, arg_1, 4), AT(uint8, text, 4)) <= 7)
        return (int)abs_byte_difference(AT(uint8, arg_1, 5), AT(uint8, text, 5)) >= 8;
    return (uint32)value_1;
}

// Reads a float from a native and scales it from 0..1 to 0..250.
char read_health_as_byte(int64 arg_1, int64 text) {
    float amount_1;
    Vec128 vector_1, vector_2;
    int value_1;

    amount_1 = AS_FLOAT(call_native_int(arg_1, (int128 *)text, 2, 0, 0, 0));
    if ((float)(amount_1 - amount_1) == 0.0) {
        vector_1 = (Vec128)0x437A0000u;
        vector_1.m128_f32[0] = (float)(minf(1.0, amount_1) * 250.0) + 0.5;
        vector_2.m128_i32[0] = 1056964608;
        vector_2.m128_i32[1] = 1056964608;
        vector_2.m128_i32[2] = 1056964608;
        vector_2.m128_i32[3] = 1056964608;
        return (int)v_blendvps(vector_1, vector_2, v_cmpltss((Vec128)LOW32(amount_1), (Vec128)0LL)).m128_f32[0];
    } else {
        LOW8(value_1) = -6;
    }
    return value_1;
}

// Returns a 0..1 damage value for one of a vehicle's parts.
int128 get_vehicle_wheel_damage(int64 entity, int arg_1) {
    int64 entity_extension, entity_extension_2, value_2, value_3;
    int128 result;
    int64 value_1;
    uint64 i;
    Vec128 vector_1, vector_2;

    entity_extension = get_entity_extension(entity, 0xFu);
    entity_extension_2 = get_entity_extension(entity, 0x1Fu);
    if (entity_extension && *(uint8 *)(entity_extension + (uint32)(1227 - arg_1)))
        return 0x3F800000u;
    if (entity_extension_2)
        value_1 = AT(int, entity_extension_2, 368);
    else
        value_1 = 0;
    for (i = 0;; ++i) {
        result = 0u;
        if ((int64)i >= value_1 || i > 0x1F)
            break;
        value_2 = *(uint64 *)(entity_extension_2 + 8 * i + 112);
        if ((uint32)is_valid_pointer(value_2))
            value_3 = AT(uint64, value_2, 16);
        else
            value_3 = 0;
        if ((uint32)is_valid_pointer(value_3) && AT(uint32, value_3, 16) == online_vehicles_data_2423d0[arg_1]) {
            vector_1 = (Vec128)AT(uint32, value_2, 252);
            vector_2 = vector_1;
            vector_2.m128_i32[0] = minf(vector_1.m128_f32[0], 1.0);
            return *(uint128 *)&PUT_DOWN(v_cmpltss((Vec128)0, vector_1)) & *(uint128 *)&vector_2;
        }
    }
    return result;
}

// Probably: finds an entity's part of one type that has a per-piece state array.
int64 find_breakable_glass_part(int64 ped_weapon_manager) {
    int64 value_1, value_3, i, value_4, value_5;
    uint32 value_2;

    value_1 = AT(uint64, ped_weapon_manager, 1864);
    if ((uint32)is_valid_pointer(value_1)) {
        value_2 = AT(uint32, ped_weapon_manager, 1860);
        value_3 = 32;
        if (value_2 < 0x20)
            value_3 = value_2;
        for (i = 0; value_3 != i; ++i) {
            value_4 = *(uint64 *)(value_1 + 8 * i);
            if ((uint32)is_valid_pointer(value_4)) {
                if ((*(uint32(**)(int64))(*(uint64 *)value_4 + 24LL))(value_4) == 788389526) {
                    value_5 = *(uint64 *)(value_1 + 8 * i);
                    if ((uint32)is_valid_pointer(AT(uint64, value_5, 144)))
                        return value_5;
                }
            }
        }
    }
    return 0;
}

// Probably: breaks a given number of intact pieces of a breakable part.
int64 shatter_more_glass_pieces(int64 ped_weapon_manager, int64 arg_1, int arg_2) {
    int64 breakable_glass_part, value_1, breakable_glass_part_2;
    uint64 i;

    breakable_glass_part = find_breakable_glass_part(ped_weapon_manager);
    if (breakable_glass_part) {
        value_1 = AT(uint64, breakable_glass_part, 144);
        breakable_glass_part_2 = breakable_glass_part;
        game_401050(GAME_EAB6F10);
        for (i = 0; arg_2 && i < AT(uint32, breakable_glass_part_2, 140) && i < 0x40; ++i) {
            if (AT(uint8, value_1, i) == 2) {
                game_3E6ADB0(ped_weapon_manager, arg_1, 0, i, -1);
                AT(uint8, value_1, i) = 0;
                --arg_2;
                ++AT(uint32, online_scale_table, 680);
            }
        }
    } else {
        game_401050(GAME_EAB6F10);
    }
    return game_401000(GAME_EAB6F10);
}

// Probably: marks a broken piece and breaks the part at the received point. Careful: this C does not know where
// the original gets rax from; the ELF uses the exact code.
int64 apply_remote_glass_break(int64 ped_weapon_manager, int64 text) {
    int64 value_1, value_2, breakable_glass_part, value_3, value_4;
    uint32 value_5;
    uint16 value_6;
    double amount_1, amount_2;
    uint32 buffer_1[7];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    buffer_1[0] = HIGH32(value_1);
    breakable_glass_part = find_breakable_glass_part(ped_weapon_manager);
    buffer_1[0] = AT(uint32, text, 24);
    if (breakable_glass_part) {
        if (AT(uint8, text, 16)) {
            value_3 = AT(uint32, breakable_glass_part, 40);
            if ((uint32)value_3 < AT(uint32, breakable_glass_part, 140))
                *(uint8 *)(AT(uint64, breakable_glass_part, 144) + value_3) = 2;
        }
    }
    value_4 = AT(uint32, text, 20);
    value_5 = 0;
    if ((uint32)value_4) {
        value_6 = AT(uint16, text, 28);
        if (value_6) {
            value_5 = 0;
            HIGH32(amount_1) = HIGH32(value_2);
            *(float *)&amount_1 = (float)value_6 / 1000.0;
            HIGH32(amount_2) = HIGH32(value_2);
            *(float *)&amount_2 = (float)AT(uint16, text, 18) / 65535.0;
            if ((uint32)game_86A3CF0(ped_weapon_manager, value_4, buffer_1, 0, 0.0, amount_1, amount_2)) {
                ++AT(uint32, online_scale_table, 684);
                return 1;
            }
        }
    }
    return value_5;
}

// Fixes a copied car when its damage data changed, at most three times.
int64 repair_remote_vehicle(int entity_network_id, int64 radio_station_list, uint32 arg_1, int64 arg_2, uint32 entity_model_hash) {
    int hash_damage_blob_2, entity_network_id_2;
    uint32 value_1;
    int64 current_online_part_tables, keyed_table_entry;
    int128 wide_1;
    uint32 *vehicle_damage_record;

    entity_network_id_2 = entity_network_id;
    vehicle_damage_record = (uint32 *)find_vehicle_damage_record(entity_network_id, radio_station_list);
    hash_damage_blob_2 = hash_damage_blob(arg_1, arg_2, entity_model_hash);
    if (hash_damage_blob_2 == vehicle_damage_record[5]) {
        if (vehicle_damage_record[4] > 2u)
            return 1;
    } else {
        vehicle_damage_record[5] = hash_damage_blob_2;
        vehicle_damage_record[4] = 0;
    }
    value_1 = 0;
    if ((uint32)(AT(uint32, online_part_tables, 8068) - vehicle_damage_record[3]) >= 0x3E8) {
        get_entity_script_handle(radio_station_list, &wide_1);
        set_car_copy_frozen(radio_station_list, 1);
        value_1 = 0;
        call_native_int(NATIVE_SET_VEHICLE_FIXED, &wide_1, 2, 0, 0, 0);
        set_car_copy_frozen(radio_station_list, 0);
        current_online_part_tables = online_part_tables;
        vehicle_damage_record[3] = AT(uint32, online_part_tables, 8068);
        ++vehicle_damage_record[4];
        ++AT(uint32, current_online_part_tables, 10676);
        keyed_table_entry = find_keyed_table_entry(synced_vehicle_table + 43824, radio_station_list, 0);
        if (keyed_table_entry)
            AT(uint8, keyed_table_entry, 24) &= 0xC0u;
        remove_synced_object_by_id((uint16)entity_network_id_2);
    }
    return value_1;
}

// Resets the repair counter after a delay or when the data changed.
int64 update_repair_attempt_count(int64 entity_network_id, int64 radio_station_list, uint8 arg_1, int64 arg_2, uint32 entity_model_hash) {
    int64 result, value_2;
    int value_1, value_3, value_4;

    result = find_vehicle_damage_record(entity_network_id, radio_station_list);
    value_1 = AT(uint32, result, 16);
    value_2 = result;
    if (!value_1 || (result = (uint32)(AT(uint32, online_part_tables, 8068) - AT(uint32, result, 12)), (uint32)result < 0x1771) ||
        (value_4 = AT(uint32, value_2, 20), result = hash_damage_blob(arg_1, arg_2, entity_model_hash), value_3 = 0,
         value_4 != (uint32)result)) {
        value_3 = value_1;
    }
    AT(uint32, value_2, 16) = value_3;
    return result;
}

// Probably: calls a game function on a vehicle with fixed values and counts it.
int64 apply_vehicle_damage_event(int64 arg_1, int64 arg_2) {
    int64 result;

    game_3126350(arg_1, arg_2, 0, 0, 0, 0.25, 0.0);
    result = online_part_tables;
    ++AT(uint32, online_part_tables, 10668);
    return result;
}

// Finds, or recycles, the damage record of a vehicle and part.
int64 find_vehicle_damage_record(int16 entity_network_id, int64 radio_station_list) {
    int64 value_1, radio_station_list_2, current_online_part_tables, value_3;
    int value_2;
    uint32 buffer_1[11];

    value_1 = 5120;
    buffer_1[0] = 0;
    radio_station_list_2 = online_part_tables + 5120;
    is_live_vehicle_pointer(radio_station_list, buffer_1);
    value_2 = buffer_1[0];
    while (1) {
        if (value_1 == 7040) {
            AT(uint128, radio_station_list_2, 8) = 0u;
            AT(uint128, radio_station_list_2, 24) = 0u;
            *(uint64 *)radio_station_list_2 = radio_station_list;
            AT(uint32, radio_station_list_2, 8) = value_2;
            AT(uint16, radio_station_list_2, 32) = entity_network_id;
            AT(uint32, radio_station_list_2, 12) = AT(uint32, online_part_tables, 8068) - 1000;
            return radio_station_list_2;
        }
        current_online_part_tables = online_part_tables;
        value_3 = AT(uint64, online_part_tables, value_1);
        if (value_3 == radio_station_list && *(uint32 *)(online_part_tables + value_1 + 8) == value_2)
            break;
        if (!value_3)
            goto LABEL_11;
        if (!is_live_vehicle_pointer(value_3, 0)) {
            current_online_part_tables = online_part_tables;
        LABEL_11:
            radio_station_list_2 = value_1 + current_online_part_tables;
            goto LABEL_12;
        }
        if (*(uint64 *)radio_station_list_2) {
            current_online_part_tables = online_part_tables;
            if (*(uint32 *)(online_part_tables + value_1 + 12) - AT(uint32, radio_station_list_2, 12) < 0)
                goto LABEL_11;
        }
    LABEL_12:
        value_1 += 40;
    }
    radio_station_list_2 = online_part_tables + value_1;
    *(uint16 *)(online_part_tables + value_1 + 32) = entity_network_id;
    return radio_station_list_2;
}

// Computes a hash over a block of damage data.
int64 hash_damage_blob(int arg_1, int64 arg_2, uint32 entity_model_hash) {
    uint32 value_1;
    int64 entity_model_hash_2, value_2, result;
    int i, value_3;

    value_1 = entity_model_hash + 1;
    entity_model_hash_2 = entity_model_hash;
    value_2 = 0;
    for (i = arg_1 ^ value_1;; i = value_3 ^ result) {
        result = (uint32)(16777619 * i);
        if (entity_model_hash_2 == value_2)
            break;
        value_3 = *(uint8 *)(arg_2 + value_2++);
    }
    return result;
}

// Calls a native with a point and two strengths to dent a car.
int64 apply_vehicle_dent(int128 *pointer_1, uint32 arg_1, float amount_1) {
    int64 result, value_1, value_2, value_3;
    int128 wide_1, wide_2, wide_3;

    wide_1 = *pointer_1;
    value_1 = arg_1;
    value_2 = LOW32(amount_1);
    wide_2 = 0u;
    wide_3 = 0u;
    value_3 = 0;
    call_native_no_result_buffer(GAME_4EF2F30, &wide_1, 9);
    result = online_part_tables;
    ++AT(uint32, online_part_tables, 10660);
    return result;
}

// ============================================================================
//  Mods And Lights
// ============================================================================

// Returns a vehicle's component of type 28.
int64 get_vehicle_light_component(int64 entity) {
    int64 entity_extension, value_1;
    int is_valid;

    if (entity)
        entity_extension = get_entity_extension(entity, 0x1Cu);
    else
        entity_extension = 0;
    is_valid = is_valid_pointer(entity_extension);
    value_1 = 0;
    if (is_valid)
        return entity_extension;
    return value_1;
}

// Applies changed on and off bits of a vehicle's parts from another player.
void apply_vehicle_light_bits(int64 arg_1, uint32 arg_2, uint32 arg_3) {
    int64 value_1, value_5;
    uint64 cached_part_bit_index, value_2, value_3;
    uint32 value_4, value_7;
    Vec256 vector_1, vector_2, vector_3, vector_4;
    int value_6;
    int *pointer_1;

    pointer_1 = (int *)&online_vehicles_data_2727a0;
    value_1 = 0;
    value_7 = arg_2;
    while (value_1 != 16) {
        cached_part_bit_index = get_cached_part_bit_index(value_1);
        if ((cached_part_bit_index & 0x80000000) == 0LL) {
            value_2 = AT(uint64, arg_1, 32);
            value_3 = value_2 >> cached_part_bit_index;
            if (arg_3)
                LOW8(value_3) = value_7 >> value_1;
            value_4 = value_3 & 1;
            if (value_4 != _bittest64((const int64 *)&value_2, cached_part_bit_index) ||
                (value_5 = AT(uint64, arg_1, 40), arg_3 != _bittest64(&value_5, (uint32)cached_part_bit_index))) {
                value_6 = *pointer_1;
                if ((uint32)is_online_feature_enabled(9)) {
                    memset(&vector_4, 0, sizeof(vector_4));
                    memset(&vector_3, 0, sizeof(vector_3));
                    memset(&vector_2, 0, sizeof(vector_2));
                    memset(&vector_1, 0, sizeof(vector_1));
                    ((void (*)(int64, int *, int64, uint64, int64, uint64, uint64, uint64, Vec256 *, uint64))game_68BF90)(
                        arg_1, &value_6, 4, value_4, 1, arg_3, 0, 0, &vector_1, 0);
                }
            }
        }
        ++value_1;
        ++pointer_1;
    }
}

// Returns and caches the bit index of a named vehicle part.
int64 get_cached_part_bit_index(int arg_1) {
    int64 current_online_part_cache, value_1;
    char name_index;

    current_online_part_cache = online_part_cache;
    name_index = *(uint8 *)(online_part_cache + arg_1 + 8576);
    if (!name_index) {
        value_1 = (*(uint64 *)GAME_D056530);
        if ((uint32)is_valid_pointer((*(uint64 *)GAME_D056530)))
            name_index = find_name_index_in_table(value_1, (*(uint64 *)GAME_D056528), online_vehicles_data_2727a0[arg_1]) + 1;
        else
            name_index = 0;
        *(uint8 *)(current_online_part_cache + arg_1 + 8576) = name_index;
    }
    return (uint32)(name_index - 1);
}

// Probably: undoes lights, doors and parts applied to a remote player's vehicle and clears the record.
char reset_remote_vehicle_effects(char *text_1) {
    int64 entity, ped_network_object, vehicle_audio_component, vehicle_audio_component_2, value_1;
    char result;
    int value_2;

    if (*((uint64 *)text_1 + 2)) {
        entity = get_entity_from_handle((uint64 *)text_1 + 4);
        ped_network_object = *((uint64 *)text_1 + 2);
        if (entity == ped_network_object) {
            if (!entity)
                goto LABEL_24;
            if (text_1[1]) {
                if ((uint32)is_online_feature_enabled(9)) {
                    vehicle_audio_component = get_vehicle_audio_component(ped_network_object);
                    if (vehicle_audio_component) {
                        vehicle_audio_component_2 = vehicle_audio_component;
                        set_vehicle_named_parameter(vehicle_audio_component, 0x74D5E091u, 0.0);
                        set_vehicle_named_parameter(vehicle_audio_component_2, 0xEA0151DC, 0.0);
                        set_vehicle_named_parameter(vehicle_audio_component_2, 0xE83633Cu, 0.0);
                        set_vehicle_named_parameter(vehicle_audio_component_2, 0x281E61A5u, 0.0);
                    }
                }
            }
            if (text_1[7])
                call_native_int(NATIVE_STOP_VEHICLE_HORN, (int128 *)text_1 + 2, 2, 0, 0, 0);
            if (text_1[8])
                call_native_int(NATIVE_SET_VEHICLE_BURNOUT, (int128 *)text_1 + 2, 3, 0, 0, 0);
            if (text_1[12]) {
                call_native_int(NATIVE_SET_VEHICLE_INDICATOR_LIGHTS, (int128 *)text_1 + 2, 4, 1, 0, 0);
                call_native_int(NATIVE_SET_VEHICLE_INDICATOR_LIGHTS, (int128 *)text_1 + 2, 4, 0, 0, 0);
            }
            if (text_1[10])
                call_native_int(NATIVE_SET_VEHICLE_FULLBEAM, (int128 *)text_1 + 2, 3, 0, 0, 0);
            if (text_1[9])
                set_ped_movement_override((int64)(text_1 + 32), 0);
            if (text_1[11] && text_1[6])
                call_native_int(NATIVE_SET_VEHICLE_SPECIAL_LIGHTS, (int128 *)text_1 + 2, 3, 0, 0, 0);
            ped_network_object = *((uint64 *)text_1 + 2);
        }
        if (ped_network_object)
            ++online_vehicles_int_2ceed8;
    }
LABEL_24:
    result = *text_1;
    value_1 = *((uint64 *)text_1 + 3);
    value_2 = *((uint32 *)text_1 + 18);
    *(uint128 *)text_1 = 0u;
    *((uint128 *)text_1 + 1) = 0u;
    AT(uint128, text_1, 56) = 0u;
    AT(uint128, text_1, 72) = 0u;
    *((uint128 *)text_1 + 2) = 0u;
    *((uint128 *)text_1 + 3) = 0u;
    *text_1 = result;
    *((uint64 *)text_1 + 3) = value_1;
    *((uint32 *)text_1 + 18) = value_2;
    return result;
}

// Probably: returns a vehicle's component of type 12.
int64 get_vehicle_audio_component(int64 ped_network_object) {
    int64 entity_extension, value_1;
    int is_valid;

    if (ped_network_object && (uint32)is_entity_vehicle(ped_network_object))
        entity_extension = get_entity_extension(ped_network_object, 0xCu);
    else
        entity_extension = 0;
    is_valid = is_valid_pointer(entity_extension);
    value_1 = 0;
    if (is_valid)
        return entity_extension;
    return value_1;
}

// Frees all eight part records of a synced vehicle.
int64 free_vehicle_entry_parts(int64 synced_object) {
    int64 value_1, value_2, result;

    value_1 = synced_object + 152;
    value_2 = 8;
    while (value_2-- != 0) {
        free_entry_part_blocks(value_1);
        AT(uint16, value_1, 28) = 0;
        value_1 += 36;
    }
    AT(uint128, synced_object, 120) = 0u;
    AT(uint128, synced_object, 136) = 0u;
    AT(uint128, synced_object, 88) = 0u;
    AT(uint128, synced_object, 104) = 0u;
    AT(uint128, synced_object, 56) = 0u;
    AT(uint128, synced_object, 72) = 0u;
    return result;
}

// Returns the address of a record's data block.
int64 get_part_data_block(uint16 *pointer_1, int arg_1) {
    int64 result, value_1;

    result = (int64)(pointer_1 + 2);
    if (*pointer_1 >= 0x19u) {
        value_1 = *(uint16 *)(result + 2LL * arg_1);
        if (value_1)
            return online_receive_state + 460LL * (uint32)(value_1 - 1) + 131880;
        else
            return 0;
    }
    return result;
}

// Tells whether a list contains a given mod value.
int64 contains_recipe_value(int64 text, int arg_1, int16 arg_2, int arg_3) {
    int64 value_1, value_2, result;
    uint32 value_3;

    value_1 = 0;
    value_2 = arg_1 & (uint32) ~(arg_1 >> 31);
    result = 0;
    while (value_2 != value_1) {
        value_3 = *(uint32 *)(text + 4 * value_1++);
        if (arg_2 == (uint16)value_3 && (arg_3 == 0 || value_3 >= 0x1000000))
            return 1;
    }
    return result;
}

// Probably: tests whether a vehicle query returns 1 or 4.
int64 is_vehicle_engine_state_on(int64 entity, int64 tracked_entity_slot) {
    int landing_gear_state;

    if (get_entity_extension(entity, 0x1Au))
        landing_gear_state = call_native_int(NATIVE_GET_LANDING_GEAR_STATE, (int128 *)tracked_entity_slot, 2, 0, 0, 0);
    else
        landing_gear_state = 0;
    return (landing_gear_state == 1) | (uint8)(landing_gear_state == 4);
}

// Sets a remote vehicle's engine and light or siren state.
char apply_vehicle_engine_state(int64 arg_1, int64 text, int64 arg_2, int arg_3) {
    int64 value_1, vehicle_light_component;
    char value_2;

    value_1 = AT(uint16, arg_2, 2) & 1;
    if ((call_entity_bool_native(NATIVE_GET_IS_VEHICLE_ENGINE_RUNNING, text) & 1) != (uint32)value_1 &&
        (!(uint16)value_1 || read_health_as_byte(NATIVE_GET_VEHICLE_ENGINE_HEALTH, text)))
        call_native_int(NATIVE_SET_VEHICLE_ENGINE_ON, (int128 *)text, 5, value_1, arg_3 ^ 1u, 1);
    vehicle_light_component = get_vehicle_light_component(arg_1);
    if (vehicle_light_component) {
        value_2 = AT(uint8, arg_2, 4);
        LOW8(vehicle_light_component) = (value_2 != 0) ^ ((AT(uint8, vehicle_light_component, 96) & 0x38) == 0);
        if (!(uint8)vehicle_light_component) {
            if (value_2)
                call_native_int(NATIVE_SET_SIREN_WITH_NO_DRIVER, (int128 *)text, 3, 1, 0, 0);
            LOW8(vehicle_light_component) = call_native_int(NATIVE_SET_VEHICLE_SPECIAL_LIGHTS, (int128 *)text, 3, value_2 != 0, 0, 0);
        }
    }
    return vehicle_light_component;
}

// Resolves each mod token and notes which ones still need loading. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
uint64 check_vehicle_mods_loaded(int64 entity, int64 arg_1) {
    int64 value_1, current_synced_vehicle_table;
    uint64 i, result;
    int mod_hash;
    bool value_2;
    char is_protagonist_model_vehicle_2;
    uint32 buffer_1[11];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    for (i = 0;; ++i) {
        result = AT(uint32, arg_1, 8);
        if (i >= result)
            break;
        if ((*(uint32 *)(arg_1 + 4 * i + 16) & 0xFFFF0000) == 0xFEED0000) {
            current_synced_vehicle_table = synced_vehicle_table;
            *(uint32 *)(synced_vehicle_table + 4 * i + 233556) = 0;
        } else {
            mod_hash = get_mod_hash_and_kind(*(uint32 *)(arg_1 + 4 * i + 16), buffer_1);
            value_2 = buffer_1[0] == 0;
            current_synced_vehicle_table = synced_vehicle_table;
            *(uint32 *)(synced_vehicle_table + 4 * i + 233556) = mod_hash;
            if (!value_2) {
                is_protagonist_model_vehicle_2 = is_protagonist_model_vehicle(entity, mod_hash) ^ 1;
                goto LABEL_8;
            }
        }
        is_protagonist_model_vehicle_2 = 0;
    LABEL_8:
        *((uint8 *)0x39374LL + current_synced_vehicle_table + i) = is_protagonist_model_vehicle_2;
    }
    return result;
}

// Adds received mods to a remote car that does not have them yet.
int64 add_missing_vehicle_mods(int64 tracked_entity_slot, int64 arg_1, uint32 arg_2, int64 arg_3, int arg_4) {
    int is_vehicle_mod_ready_2, mod_hash_2, value_7, value_9;
    int64 mod_hash, vehicle_model_info, result, value_1, value_2, value_6, mod_hash_3;
    uint64 i, value_3, k, value_5;
    bool j;
    uint32 value_4, value_8;

    value_9 = arg_4;
    value_8 = arg_2;
    is_vehicle_mod_ready_2 = is_vehicle_mod_ready(tracked_entity_slot);
    mod_hash = 0;
    for (i = 0; is_vehicle_mod_ready_2 && !(uint32)mod_hash && i < arg_2; ++i) {
        vehicle_model_info = find_vehicle_model_info(*(uint32 *)(arg_1 + 4 * i));
        mod_hash = 0;
        if (vehicle_model_info) {
            if ((AT(uint8, vehicle_model_info, 102) & 8) != 0)
                mod_hash = (uint32)get_mod_hash_and_kind(*(uint32 *)(arg_1 + 4 * i), &value_7);
        }
    }
    result = 0;
    value_1 = 0;
    mod_hash_3 = mod_hash;
    while (value_1 != arg_2) {
        value_2 = result;
        mod_hash_2 = get_mod_hash_and_kind(*(uint32 *)(arg_1 + 4 * value_1), &value_7);
        LOW32(mod_hash) = mod_hash_3;
        value_3 = 0;
        for (j = mod_hash_2 == 0 || mod_hash_2 == (uint32)mod_hash_3; value_3 < AT(uint32, arg_3, 8) && !j;
             j = *(uint32 *)(synced_vehicle_table + 4 * value_3++ + 233556) == mod_hash_2)
            ;
        if (!j) {
            result = (uint32)(value_2 + 1);
            if (value_9 == 0 || (uint32)value_2 == -1)
                goto LABEL_19;
            value_2 = (uint32)(value_2 + 1);
            call_native_int(NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE, (int128 *)tracked_entity_slot, 3, *(uint32 *)(arg_1 + 4 * value_1), 0, 0);
            LOW32(mod_hash) = mod_hash_3;
        }
        result = value_2;
    LABEL_19:
        ++value_1;
    }
    value_4 = 0;
    for (k = 0; k < AT(uint32, arg_3, 8); ++k) {
        value_5 = value_4;
        if (value_4 <= value_8)
            value_4 = value_8;
        while (value_5 < arg_2) {
            if (*(uint32 *)(arg_1 + 4 * value_5) >= *(uint32 *)(arg_3 + 4 * k + 16)) {
                value_4 = value_5;
                break;
            }
            ++value_5;
        }
        if (*((uint8 *)0x39374LL + synced_vehicle_table + k) &&
            (!(uint32)mod_hash || *(uint32 *)(synced_vehicle_table + 4 * k + 233556) != (uint32)mod_hash) &&
            (value_5 >= arg_2 || *(uint32 *)(arg_1 + 4LL * value_4) != *(uint32 *)(arg_3 + 4 * k + 16))) {
            result = (uint32)(result + 1);
            if (value_9) {
                if ((uint32)result) {
                    value_6 = result;
                    call_native_int(NATIVE_ADD_MOD_ITEM_TO_VEHICLE, (int128 *)tracked_entity_slot, 3, *(uint32 *)(arg_3 + 4 * k + 16), 0,
                                    0);
                    result = value_6;
                    LOW32(mod_hash) = mod_hash_3;
                }
            }
        }
    }
    return result;
}

// Asks a boolean native about a vehicle before adding mods.
int64 is_vehicle_mod_ready(int64 tracked_entity_slot) {
    return call_native_int(NATIVE_IS_VEHICLE_ATTACHED_TO_TRAILER, (int128 *)tracked_entity_slot, 2, 0, 0, 0) & 1;
}

// Checks whether a record's chunk lists a given hash.
int64 has_synced_part_entry(int64 entity_network_id, uint8 arg_1, int arg_2) {
    int64 synced_object, value_1, part_data_block, value_6;
    uint16 value_2;
    uint64 value_3, value_5, value_7;
    int value_4;
    uint16 *pointer_1;

    synced_object = find_synced_object(entity_network_id);
    if (synced_object && (value_1 = 36LL * arg_1, *(uint8 *)(synced_object + value_1 + 155)) &&
        (pointer_1 = (uint16 *)(synced_object + value_1 + 152), (value_2 = *pointer_1) != 0)) {
        part_data_block = get_part_data_block(pointer_1, 0);
        LOW16(value_3) = 460;
        if (value_2 < 0x1CCu)
            LOW16(value_3) = value_2;
        value_3 = (uint16)value_3;
    } else {
        part_data_block = 0;
        value_3 = 0;
    }
    value_4 = arg_1 != 2;
    value_5 = (uint32)(4 * value_4);
    value_6 = (uint32)(16 * value_4) | 4LL;
    do {
        value_7 = value_5;
        value_5 += value_6;
    } while (value_5 <= value_3 &&
             (AT(uint32, part_data_block, value_7) != arg_2 || arg_1 != 2 && *(uint8 *)(part_data_block + value_7 + 16) != 1));
    return value_5 <= value_3;
}

// Probably: takes a vehicle flag from the synced data, else asks the game.
int64 get_synced_siren_state(int64 entity_network_id, int64 radio_station_list) {
    int64 synced_object;
    uint16 *pointer_1;

    synced_object = find_synced_object(entity_network_id);
    if (synced_object && AT(uint8, synced_object, 299) && (pointer_1 = (uint16 *)(synced_object + 296), *pointer_1) &&
        (*(uint8 *)(get_part_data_block(pointer_1, 0) + 1) & 2) != 0)
        return 1;
    else
        return is_ped_aiming_or_armed(radio_station_list);
}

// Loops a car's parts through a game function once per car and logs it.
int64 turn_on_vehicle_lights(int64 text, int64 arg_1) {
    int64 entity, entity_2, entity_extension, result, value_1, value_2, i, value_3;
    int value_4;

    entity = get_entity_from_handle((uint64 *)text);
    entity_2 = entity;
    if (entity && AT(uint8, entity, 48) == 2)
        entity_extension = get_entity_extension(entity, 0x1Cu);
    else
        entity_extension = 0;
    result = is_valid_pointer(entity_extension);
    if (!(uint32)result)
        return result;
    if (AT(uint32, entity_extension, 108))
        return result;
    result = AT(uint32, entity_2, 156);
    if ((uint32)result == online_vehicles_data_2eba10[(uint32)arg_1])
        return result;
    result = is_vehicle_look_idle(text);
    if (!(uint32)result)
        return result;
    value_1 = game_A9CB50(AT(uint32, entity_2, 156));
    if (!(uint32)is_valid_pointer(value_1)) {
        value_4 = 0;
        goto LABEL_14;
    }
    value_4 = AT(uint32, value_1, 772);
    if ((uint32)(value_4 - 1) > 0x3FE) {
    LABEL_14:
        value_2 = 0;
        goto LABEL_15;
    }
    value_2 = AT(uint64, value_1, 776);
LABEL_15:
    online_vehicles_data_2eba10[(uint32)arg_1] = AT(uint32, entity_2, 156);
    if ((uint32)is_valid_pointer(value_2)) {
        for (i = 0; value_4 != i; ++i) {
            value_3 = *(uint64 *)(value_2 + 8 * i);
            if ((uint32)is_valid_pointer(value_3))
                game_269B7E0(entity_extension, value_3, 1);
        }
    }
    return write_log_line("veh lights: %u from %u parts", AT(uint32, entity_extension, 108), value_4);
}

// ============================================================================
//  Vehicle Checks
// ============================================================================

// Checks whether an entity is one of the session's shared vehicles.
int64 is_entity_synced_vehicle(int64 vehicle) {
    int64 current_synced_vehicle_table;
    int vehicle_pool_handle;
    uint64 value_1;
    bool value_2;

    current_synced_vehicle_table = synced_vehicle_table;
    if (!synced_vehicle_table)
        return 0;
    if ((uint32)is_entity_shared_car(vehicle))
        return 1;
    vehicle_pool_handle = 0;
    if (AT(uint32, current_synced_vehicle_table, 247184) &&
        AT(uint64, current_synced_vehicle_table, 19168) - *(uint64 *)((char *)0x3C598LL + current_synced_vehicle_table) <= 0x7CFu) {
        vehicle_pool_handle = get_vehicle_pool_handle(vehicle);
        current_synced_vehicle_table = synced_vehicle_table;
    }
    value_1 = 0;
    do {
        value_2 = vehicle_pool_handle != 0 && value_1 < 0x40;
        if (!value_2)
            break;
    } while (*(uint32 *)(current_synced_vehicle_table + 4 * value_1++ + 246928) != vehicle_pool_handle);
    return value_2;
}

// Searches the three shared car tables for an entity.
int64 is_entity_shared_car(int64 vehicle) {
    int64 result, i;

    if (!vehicle)
        return 0;
    result = 0;
    for (i = 0; i != 3200; i += 200) {
        if (*(uint8 *)(synced_vehicle_table + i + 72) && AT(uint64, synced_vehicle_table, i) == vehicle ||
            *(uint8 *)(synced_vehicle_table + i + 6472) && *(uint64 *)(synced_vehicle_table + i + 6400) == vehicle ||
            *(uint8 *)(synced_vehicle_table + i + 12872) && *(uint64 *)(synced_vehicle_table + i + 12800) == vehicle) {
            return 1;
        }
    }
    return result;
}

// Tells whether the local player sits in any seat of a vehicle.
int64 is_player_inside_vehicle(int64 entity) {
    int64 game_global_pointer, value_2;
    int value_1, vehicle_seat_occupant;
    uint32 vehicle_seat_count, value_3;
    bool value_4;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    if (!game_global_pointer)
        return 0;
    value_1 = AT(uint32, game_global_pointer, 156) & 0x1FFFF;
    vehicle_seat_count = get_vehicle_seat_count(entity);
    value_3 = 0;
    do {
        value_4 = value_3 <= vehicle_seat_count && value_3 < 0x10;
        if (!value_4)
            break;
        vehicle_seat_occupant = get_vehicle_seat_occupant(entity, value_3++, value_2);
    } while (vehicle_seat_occupant != value_1);
    return value_4;
}

// Tells whether any seat holds a ped, optionally only players or dead ones.
int64 is_vehicle_occupied(int64 vehicle, int arg_1) {
    int64 value_1, game_global_pointer;
    uint32 vehicle_seat_count, i, vehicle_seat_occupant;
    bool value_2;
    uint64 ped;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    vehicle_seat_count = get_vehicle_seat_count(vehicle);
    for (i = 0;; ++i) {
        value_2 = i <= vehicle_seat_count && i < 0x10;
        if (!value_2)
            break;
        vehicle_seat_occupant = get_vehicle_seat_occupant(vehicle, i, value_1);
        if (vehicle_seat_occupant != 0x1FFFF) {
            ped = get_ped_by_pool_index(vehicle_seat_occupant);
            if (!arg_1 || ped && (ped == game_global_pointer || is_entity_type_state_three(ped)))
                break;
        }
    }
    return value_2;
}

// Thunk to the player-in-vehicle test.
int64 thunk_is_player_inside(int64 entity) {
    return is_player_inside_vehicle(entity);
}

// Tells whether a car copy is old enough to delete.
int64 is_vehicle_copy_expired(int64 arg_1) {
    int64 result;
    int64 value_1;

    if (AT(uint8, arg_1, 75))
        return 1;
    result = 0;
    if (AT(uint64, synced_vehicle_table, 19168) - AT(uint64, arg_1, 24) >= 0x1388u) {
        value_1 = AT(uint64, arg_1, 32);
        result = 1;
        if (value_1)
            return (uint64)(AT(uint64, synced_vehicle_table, 19168) - value_1) >= 0x7D0;
    }
    return result;
}

// Tells whether a copy is destroyed or has been wrecked for 1.5 seconds.
int64 is_copy_dead_long(int64 car_copy) {
    int64 value_1;

    if (AT(uint8, car_copy, 75))
        return 1;
    value_1 = AT(uint64, car_copy, 32);
    return value_1 && (uint64)(AT(uint64, synced_vehicle_table, 19168) - value_1) >= 0x5DC;
}

// Tells whether a vehicle was touched within 350 ms.
int64 is_vehicle_recently_hit(int64 arg_1) {
    int64 result;
    int64 i, value_1;

    result = 0;
    if (online_hit_table != 0 && arg_1 != 0) {
        result = 0;
        for (i = 0;; i += 16) {
            value_1 = i + 16;
            if (i == 128)
                break;
            if (*(uint64 *)(online_hit_table + i + 7648) == arg_1)
                return (uint32)(get_monotonic_time_us() / 0x3E8) - *(uint32 *)(online_hit_table + value_1 + 7640) < 0x15E;
        }
    }
    return result;
}

// Tells whether another record used the vehicle within three frames.
int64 is_vehicle_touched_by_other(int64 arg_1, uint32 arg_2, int64 arg_3) {
    int64 result, i;

    result = 0;
    for (i = 0; i != 10240; i += 320) {
        if (arg_1 && 320LL * arg_2 != i && *(uint64 *)((char *)&remote_vehicle_records + i) == arg_1 &&
            (uint32)(online_update_counter - *(uint32 *)((char *)&remote_vehicle_records + i + 132)) < 3)
            return 1;
    }
    return result;
}

// Tells whether an entity is free to be taken over.
int64 can_copy_replace_entity(int64 ped, int64 arg_1) {
    uint32 value_1;

    value_1 = 0;
    if (ped != AT(uint64, arg_1, 112) && !is_entity_type_state_three(ped) && !(uint32)is_entity_synced_vehicle(ped))
        return (uint32)is_entity_in_exempt_list(ped) ^ 1;
    return value_1;
}

// Tells whether an entity is a vehicle with its needed components.
int64 is_vehicle_with_physics(int64 entity) {
    int64 value_1;

    LOW32(value_1) = 0;
    if ((uint32)is_entity_vehicle(entity) && get_entity_extension(entity, 0xCu))
        return get_entity_extension(entity, 0) != 0;
    return (uint32)value_1;
}

// Stores a handle in a slot grouped by category, out of 296.
int64 store_remote_attachment(uint32 arg_1, uint64 *pointer_1) {
    int64 current_online_shared_props, result, value_1;
    int16 value_2;

    current_online_shared_props = online_shared_props;
    result = 0;
    if (online_shared_props != 0 && arg_1 < 0x128) {
        value_1 = online_shared_props + 24LL * arg_1 + 11536;
        *(uint64 *)value_1 = *pointer_1;
        AT(uint64, value_1, 8) = pointer_1[1];
        AT(uint32, value_1, 16) = AT(uint32, current_online_shared_props, 11520);
        if (arg_1 >= 0x20) {
            value_2 = 32;
            if (arg_1 >= 0x40) {
                value_2 = 64;
                if (arg_1 >= 0x98) {
                    value_2 = 152;
                    if (arg_1 >= 0xB0) {
                        value_2 = 176;
                        if (arg_1 >= 0xC8)
                            value_2 = (32 * (arg_1 >= 0xE8)) | 0xC8;
                    }
                }
            }
        } else {
            value_2 = 0;
        }
        AT(uint16, value_1, 20) = value_2;
        AT(uint16, value_1, 22) = 0;
        return 1;
    }
    return result;
}

// Checks an object's vtable offset against the expected one.
int64 has_vehicle_physics_type(uint64 *pointer_1) {
    int64 value_1;

    value_1 = *pointer_1;
    return (uint32)is_valid_pointer(*pointer_1) && AT(uint64, value_1, 376) == GAME_CODE_57BA70;
}

// Remembers when a condition was set and stays true for 700 ms.
int64 is_within_hold_window(int arg_1, int *pointer_1, int arg_2) {
    int value_1, value_2;

    if (arg_1) {
        value_1 = arg_2 + 1;
        value_2 = value_1;
        *pointer_1 = value_1;
    } else {
        value_2 = *pointer_1;
        value_1 = arg_2 + 1;
    }
    return (value_2 != 0) & (uint8)((uint32)(value_1 - value_2) < 0x2BC);
}

// Stores a vehicle's handle and id in the table.
int64 remember_vehicle_record(uint32 arg_1, int64 radio_station_list) {
    int64 vehicle_record_slot, vehicle_record_slot_2, value_1;
    int128 wide_1;

    get_entity_script_handle(radio_station_list, &wide_1);
    vehicle_record_slot = find_vehicle_record_slot(arg_1, radio_station_list);
    if (!vehicle_record_slot)
        return 0;
    vehicle_record_slot_2 = vehicle_record_slot;
    value_1 = wide_1;
    if (wide_1 == 0)
        return 0;
    if (*(uint64 *)vehicle_record_slot_2 && *(uint64 *)vehicle_record_slot_2 != radio_station_list) {
        release_borrowed_vehicle_entry(vehicle_record_slot_2);
        value_1 = wide_1;
    }
    *(uint64 *)vehicle_record_slot_2 = radio_station_list;
    AT(uint64, vehicle_record_slot_2, 8) = value_1;
    AT(uint64, vehicle_record_slot_2, 16) = *((uint64 *)&wide_1 + 1);
    AT(uint16, vehicle_record_slot_2, 24) = arg_1;
    return vehicle_record_slot_2;
}

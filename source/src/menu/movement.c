// ============================================================================
//  Movement
//  Movement features: the slow motion dive, super jump, speed, dodging and
//  launching.
//
//  In this file:
//    Diving                                       14
//    Dive Animation                               6
//    Dodging And Launching                        2
//    Speed And Jumping                            10
//    Movement History                             5
// ============================================================================

#include "functions.h"

// ============================================================================
//  Diving
// ============================================================================

// Runs the dive and slide move with its animation and feet handling.
char update_dive_move() {
    int64 value_1, value_3, value_14, text_2, text_3, text_4, entity;
    int current_pressed_pad_buttons, value_2, current_dive_move_mode, value_6, vehicle_ped_is_2, value_7, current_dive_state, value_11,
        value_15, current_menu_frame_counter_2, is_ped_aiming, value_17, value_18, current_dive_state_2;
    int move_dive, move_dive_2, current_dive_state_3, current_dive_state_4, move_dive_3, move_dive_4, value_20, value_21,
        current_dive_animation_name_id, value_22, move_dive_5, value_24, current_dive_heading, value_26;
    bool value_4, value_5, value_8, is_dive_weapon_allowed_2, value_10, value_13, value_19;
    uint128 wide_1;
    uint32 vehicle_ped_is, value_9, current_menu_frame_counter, value_16, current_pressed_pad_buttons_2;
    float amount_1, amount_2, amount_3, amount_4, amount_5, cos_approx_2, atan2_approx_2, amount_9, amount_10, animation_progress,
        amount_11, smoothstep_dive_2, amount_12, amount_13;
    float smoothstep_dive_3, amount_14, amount_15, atan2_approx_3, atan2_approx_4, amount_16;
    int128 wide_2, wide_3, model_hash_3;
    Vec128 vector_1, vector_2, vector_3, vector_4, current_dive_blend_value, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10,
        vector_11, vector_12, vector_13;
    Vec128 vector_14, vector_16, vector_17;
    uint64 i, model_hash, model_hash_2;
    uint8 value_12;
    double wrap_angle_radians_2, amount_6, sine_wrapped_2, wrap_angle_radians_3, amount_7, amount_8, wrap_angle_radians_4;
    int64 value_23;
    Vec256 vector_15;
    int32 value_25;
    uint32 *pointer_1;
    int *pointer_2;
    const char *text;
    uint16 *weapon_flags_pointer;
    uint8 *weapon_flags_pointer_2;
    uint32 buffer_1[11];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    current_pressed_pad_buttons = 0;
    memset(&vector_15, 0, sizeof(vector_15));
    if (!is_menu_open)
        current_pressed_pad_buttons = pressed_pad_buttons;
    value_2 = movement_int_2f4270;
    current_dive_move_mode = dive_move_mode;
    LOW32(value_3) = 0x4000;
    if (dive_move_mode == 2)
        LOW32(value_3) = 2;
    amount_16 = *(float *)&value_3;
    value_4 = (is_dive_move_enabled || dive_move_mode) && integrity_block_frame == 0;
    movement_int_2f4270 = current_pressed_pad_buttons;
    if (!value_4 && !(uint32)dive_state) {
        LOW32(wide_1) = 0x7FFFFFFF;
        DWORD1(wide_1) = 0x7FFFFFFF;
        DWORD2(wide_1) = 0x7FFFFFFF;
        HIGH32(wide_1) = 0x7FFFFFFF;
        if (v_haddps((Vec128)((uint64)dive_aim_offsets & wide_1), (Vec128)((uint64)dive_aim_offsets & wide_1)).m128_f32[0] < 0.02) {
            dive_blend_value = 0;
            dive_aim_offsets = 0;
            return value_3;
        }
    }
    if ((uint32)get_player_position(&model_hash_3, &text_4))
        entity = get_entity_from_handle(&model_hash_3);
    else
        entity = 0;
    call_native_guarded(NATIVE_GET_FRAME_TIME, 0, 0, &vector_15);
    vector_17 = AS(Vec128, 0u);
    if ((game_blocking_state_flags & 2) == 0) {
        if (vector_15.m256_f32[0] <= 0.0 || (vector_17 = (Vec128)LOW32(vector_15.m256_f32[0]), vector_15.m256_f32[0] >= 0.1))
            vector_17 = (Vec128) * ((uint32 *)&data_2438b8 + (is_frame_rate_high == 0));
    }
    if (entity && (game_blocking_state_flags & 0xFFFFFFFD) == 0) {
        value_5 = 0;
        if (!get_ped_vehicle(&model_hash_3, &text_2) && !is_dive_move_active && !is_scenario_on_ped_active) {
            value_5 = 0;
            if (!is_spooner_camera_active && !(uint32)long_2f1bf8 && !int_2ebbe8)
                value_5 = is_emote_targeting_active == 0;
        }
    } else {
        value_5 = 0;
    }
    buffer_1[0] = current_pressed_pad_buttons & ~value_2;
    update_dive_arm_offsets(&model_hash_3, entity != 0);
    current_pressed_pad_buttons_2 = current_pressed_pad_buttons;
    if (!(uint32)dive_state) {
        if ((value_5 & BYTE1(current_pressed_pad_buttons) & 1) != 0) {
            vehicle_ped_is = get_vehicle_ped_is_in(&model_hash_3);
            dive_lean_offset = 0;
            amount_1 = 0.0;
            if (vehicle_ped_is) {
                vehicle_ped_is_2 = vehicle_ped_is;
                if (is_dive_weapon_allowed(vehicle_ped_is) && (call_native_int(NATIVE_IS_PED_AIMING, &model_hash_3, 2, 0, 0, 0) & 1) != 0 &&
                    (call_native_int(NATIVE_IS_PED_RELOADING, &model_hash_3, 2, 0, 0, 0) & 1) == 0)
                    amount_1 = vector_17.m128_f32[0] + *(float *)&dive_start_move_speed;
                else
                    amount_1 = 0.0;
                goto LABEL_61;
            }
        } else {
            dive_lean_offset = 0;
            amount_1 = 0.0;
        }
        vehicle_ped_is_2 = 0;
    LABEL_61:
        dive_start_move_speed = LOW32(amount_1);
        if (amount_1 <= 0.30000001 || amount_1 >= 0.80000001 || dive_pose_state[0] || flip_pose_data[0]) {
            if (dive_pose_skeleton)
                dive_pose_skeleton = 0;
        } else {
            dive_weapon_hash = vehicle_ped_is_2;
            dive_lean_offset = 1;
            dive_aim_rotation_weight = 0;
            compute_dive_aim_rotation(&model_hash_3, &text_4, *(float *)&value_26 + 0.40000001, vector_17.m128_f32[0]);
            pose_body_during_dive(entity, 0.0);
        }
        vector_2 = (Vec128)(uint64)movement_long_2f4250;
        movement_long_2f4250 = text_4;
        vector_3 = v_subps((Vec128)(uint64)text_4, vector_2);
        vector_16 = (Vec128)(uint64)text_4;
        movement_int_2f4258 = value_26;
        amount_2 = sqrtf((float)(vector_3.m128_f32[0] * vector_3.m128_f32[0]) + (float)(vector_3.m128_f32[1] * vector_3.m128_f32[1]));
        vector_4.m128_f32[0] = amount_2;
        amount_3 = amount_2 / (float)(vector_17.m128_f32[0] + 0.000099999997);
        if (amount_3 < 15.0) {
            if (amount_3 > *(float *)&dive_entry_flat_speed)
                goto LABEL_73;
            value_9 = 15;
            if (!is_frame_rate_high)
                value_9 = 8;
            if (menu_frame_counter - movement_int_2f4274 > value_9) {
            LABEL_73:
                vector_4.m128_f32[1] = amount_2;
                vector_4.m128_f32[2] = amount_2;
                vector_4.m128_f32[3] = amount_2;
                *(float *)&dive_entry_flat_speed = amount_2 / (float)(vector_17.m128_f32[0] + 0.000099999997);
                current_menu_frame_counter = menu_frame_counter;
                movement_int_2f4274 = menu_frame_counter;
                LOW8(current_menu_frame_counter) = amount_2 > 0.001;
                movement_long_2f4260 = v_blendvps((Vec128)0x3F80000000000000uLL, v_divps(vector_3, vector_4),
                                                  (Vec128)v_pslld(v_pbroadcastb((Vec128)current_menu_frame_counter), 31))
                                           .m128_u64[0];
            }
        }
        if (*(float *)&dive_blend_value > 0.0) {
            current_dive_blend_value = (Vec128)(uint32)dive_blend_value;
            current_dive_blend_value.m128_f32[0] = *(float *)&dive_blend_value / 0.30000001;
            *(float *)&entity = vector_17.m128_f32[0] + 0.000099999997;
            vector_5 = (Vec128)0x3F800000u;
            *(uint64 *)&wide_3 = 0;
            amount_4 =
                (float)(vector_3.m128_f32[0] * *(float *)&dive_direction) + (float)(vector_3.m128_f32[1] * *((float *)&dive_direction + 1));
            amount_5 = *(float *)&dive_blend_value - vector_17.m128_f32[0];
            atan2_approx_3 = amount_4;
            vector_5.m128_i32[0] = minf(1.0, *(float *)&dive_blend_value / 0.30000001);
            *(float *)&dive_blend_value = *(float *)&dive_blend_value - vector_17.m128_f32[0];
            atan2_approx_4 =
                v_andnps(v_cmpltss(current_dive_blend_value, (Vec128)0LL), vector_5).m128_f32[0] * *(float *)&movement_int_2f42d8;
            if (BYTE1(current_pressed_pad_buttons) & 1 | (!value_5 || !value_4))
                goto LABEL_79;
            if (!(uint32)is_ped_free_to_act(&model_hash_3, 0))
                goto LABEL_79;
            get_stick_direction_in_world(&wide_3);
            if (amount_5 < 0.5 || (float)((float)(*(float *)&wide_3 * *(float *)&dive_direction) +
                                          (float)(*((float *)&wide_3 + 1) * *((float *)&dive_direction + 1))) < 0.5)
                goto LABEL_79;
            if (atan2_approx_4 > (float)(atan2_approx_3 / *(float *)&entity)) {
                dive_current_height = value_26;
                *((uint64 *)&dive_direction + 1) = text_4;
                *(float *)&dive_height_above_start = *(float *)&value_26 - *(float *)&dive_ground_height;
                LOW32(dive_height_correction) = 0;
                *(float *)&dive_speed = atan2_approx_4 - maxf(atan2_approx_3 / *(float *)&entity, 0.0);
                LOW32(dive_animation_phase) = 1064849900;
                if ((uint32)move_dive_with_collision(&model_hash_3, 0, vector_17.m128_f32[0], 0.89999998, 0.5) != 1) {
                LABEL_79:
                    dive_blend_value = 0;
                    goto LABEL_80;
                }
                movement_int_2f4258 = dive_current_height;
                movement_long_2f4250 = *((uint64 *)&dive_direction + 1);
            }
        }
    LABEL_80:
        if ((is_dive_move_enabled == 0) | BYTE1(current_pressed_pad_buttons) & 1 | !value_5)
            value_10 = 0;
        else
            value_10 = *(float *)&dive_entry_flat_speed > 4.5;
        value_11 = movement_int_2f4294;
        value_12 = (dive_move_mode != 0) & BYTE1(current_pressed_pad_buttons) & 1 & value_5;
        if (value_10) {
            movement_int_2f4294 = 1;
            dive_start_lean_value = 0;
        } else {
            movement_int_2f4294 = 2 * value_12;
            dive_start_lean_value = 0;
            if (!value_12) {
                LOW32(value_3) = 0;
                if (current_dive_move_mode != 2 || (current_pressed_pad_buttons & 4) == 0)
                    goto LABEL_100;
                goto LABEL_99;
            }
        }
        vector_17.m128_i32[0] = current_dive_move_mode;
        value_13 = value_10;
        pointer_2 = (int *)&movement_data_27d054;
        value_14 = 0;
        LOW32(entity) = value_11;
        while (value_14 != 3) {
            if (value_14 == (menu_frame_counter & 0xF)) {
                value_15 = *pointer_2;
                if (!(uint32)call_native_one_argument(NATIVE_HAS_ANIM_DICT_LOADED, *pointer_2))
                    call_native_one_argument(NATIVE_REQUEST_ANIM_DICT, value_15);
            }
            ++value_14;
            ++pointer_2;
        }
        LOW32(value_3) = 0;
        value_10 = value_13;
        if (value_13) {
            weapon_effect_flags |= 0x2000u;
            LOW32(value_3) = (uint8)(buffer_1[0] >> 13) & ((uint32)entity == 1);
        }
        current_pressed_pad_buttons = current_pressed_pad_buttons_2;
        if (vector_17.m128_i32[0] != 2 || (current_pressed_pad_buttons_2 & 4) == 0) {
            if (value_12) {
                weapon_effect_flags |= LOW32(amount_16);
                if ((uint32)entity == 2 && (LOW32(amount_16) & buffer_1[0]) != 0) {
                    current_menu_frame_counter_2 = menu_frame_counter;
                    dive_step_started_at = menu_frame_counter;
                } else {
                    current_menu_frame_counter_2 = dive_step_started_at;
                }
                LOW32(value_3) = 0;
                if (vector_17.m128_i32[0] != 2 || current_menu_frame_counter_2 == 0) {
                    LOW8(value_3) = current_menu_frame_counter_2 != 0;
                } else if ((current_pressed_pad_buttons_2 & 2) != 0) {
                    value_3 = menu_frame_counter - current_menu_frame_counter_2 >= 2 * (uint32)(is_frame_rate_high != 0) + 2;
                } else {
                    LOW32(value_3) = 1;
                }
            }
        LABEL_100:
            if ((value_12 & ((current_pressed_pad_buttons & LOW32(amount_16)) != 0)) != 1 || (uint32)value_3) {
                dive_step_started_at = 0;
                if ((uint32)value_3) {
                    LOW32(value_3) = menu_frame_counter - movement_int_2f4278;
                    value_16 = 20;
                    if (!is_frame_rate_high)
                        value_16 = 10;
                    if ((uint32)value_3 >= value_16) {
                        LOW32(value_3) = is_ped_free_to_act(&model_hash_3, 0);
                        if ((uint32)value_3) {
                            LOW8(value_3) = call_native_int(NATIVE_IS_PED_RELOADING, &model_hash_3, 2, 0, 0, 0);
                            if ((value_3 & 1) == 0) {
                                LOW8(value_3) = call_native_int(NATIVE_IS_PED_PERFORMING_MELEE_ACTION, &model_hash_3, 4, -1, 0, 0);
                                if ((value_3 & 1) == 0) {
                                    model_hash_2 = vector_16.m128_u64[0];
                                    vector_17.m128_i32[0] = value_26;
                                    amount_15 = *(float *)&value_26 + -1.8;
                                    LOW32(value_3) = cast_ray((int)&text_4, (int)&model_hash_2, 19, (int)&model_hash_3, (int)&wide_3, 0);
                                    if ((uint32)value_3) {
                                        LOW32(entity) = DWORD2(wide_3);
                                        if (value_10) {
                                            *(uint64 *)&dive_direction = movement_long_2f4260;
                                            movement_int_2f424c = dive_entry_flat_speed;
                                            dive_state = 0u;
                                            dive_speed = minf(11.0, *(float *)&dive_entry_flat_speed * 0.92000002);
                                            dive_progress_values = 0u;
                                            LOW32(dive_animation_phase) = 1064849900;
                                            dive_blend_weights = 0;
                                            *(uint128 *)((char *)&dive_animation_phase + 4) = 0u;
                                            set_dive_state(5);
                                        } else {
                                            get_stick_direction_in_world(&dive_direction);
                                            vector_9.m128_i32[0] = 1067030938;
                                            vector_9.m128_i32[1] = 1067030938;
                                            vector_9.m128_i32[2] = 1067030938;
                                            vector_9.m128_i32[3] = 1067030938;
                                            is_dive_second_mode = dive_move_mode == 2;
                                            model_hash = v_fmadd213ps(vector_9, (Vec128)(uint64)dive_direction, vector_16).m128_u64[0];
                                            value_25 = vector_17.m128_i32[0];
                                            LOW32(value_3) =
                                                cast_ray((int)&text_4, (int)&model_hash, 19, (int)&model_hash_3, (int)&wide_3, 0);
                                            if ((uint32)value_3)
                                                return value_3;
                                            amount_10 = (float)movement_int_2cb4f4 * movement_data_243eb0[is_dive_second_mode == 0];
                                            dive_state = 0u;
                                            dive_speed = maxf(
                                                (float)((float)(*(float *)&movement_long_2f4260 * *(float *)&dive_direction) +
                                                        (float)(*((float *)&movement_long_2f4260 + 1) * *((float *)&dive_direction + 1))) *
                                                    *(float *)&dive_entry_flat_speed,
                                                0.0);
                                            dive_progress_values = 0u;
                                            LOW32(dive_animation_phase) = 1064849900;
                                            *(uint128 *)((char *)&dive_animation_phase + 4) = 0u;
                                            dive_blend_weights = 0;
                                            *((float *)&dive_progress_values + 2) = (float)((float)(amount_10 + -1.0) * 1.05) + 2.3;
                                            *((float *)&dive_progress_values + 1) =
                                                (float)(amount_10 * 4.4200001) /
                                                (float)((float)((float)((float)((float)(amount_10 + -1.0) * 1.05) + 2.3) +
                                                                sqrtf((float)((float)((float)((float)(amount_10 + -1.0) * 1.05) + 2.3) *
                                                                              (float)((float)((float)(amount_10 + -1.0) * 1.05) + 2.3)) +
                                                                      11.772001)) /
                                                        9.8100004);
                                            set_dive_state(1);
                                            movement_int_2f4288 = LOW32(amount_16);
                                            text_3 = 0x3F80000000000000LL;
                                            get_player_facing_direction(&text_3);
                                            DWORD1(dive_state) =
                                                (float)((float)(*((float *)&text_3 + 1) * *(float *)&dive_direction) -
                                                        (float)(*(float *)&text_3 * *((float *)&dive_direction + 1))) < 0.0;
                                            if (!is_dive_second_mode && !movement_int_2f4868)
                                                manage_focus_meter(&model_hash_3, 1);
                                        }
                                        start_dive((int64 *)&model_hash_3, &text_4, *(float *)&entity);
                                        LOW8(value_3) = menu_frame_counter;
                                        dive_last_active_frame = menu_frame_counter;
                                    }
                                }
                            }
                        }
                    }
                }
            }
            return value_3;
        }
    LABEL_99:
        dive_step_started_at = 0;
        goto LABEL_100;
    }
    vector_16.m128_i32[0] = dive_state;
    if (!integrity_block_frame) {
        value_7 = 0;
        if ((int)dive_state > 4) {
            value_8 = is_dive_move_enabled != 0;
            if (is_dive_move_enabled == 0 || !value_5)
                goto LABEL_41;
        } else {
            value_8 = dive_move_mode != 0;
            if (!value_5 || dive_move_mode == 0) {
            LABEL_41:
                LOW8(value_7) = value_8;
                value_6 = value_7 + 1;
                goto LABEL_48;
            }
        }
        if (are_handles_equal(&model_hash_3, &diving_ped)) {
            LOW32(wide_2) = 0x7FFFFFFF;
            DWORD1(wide_2) = 0x7FFFFFFF;
            DWORD2(wide_2) = 0x7FFFFFFF;
            HIGH32(wide_2) = 0x7FFFFFFF;
            vector_1 =
                (Vec128)(*(uint128 *)&PUT_DOWN(v_subps((Vec128)(uint64)text_4, (Vec128) * ((uint64 *)&dive_direction + 1))) & wide_2);
            value_6 =
                3 * ((float)(v_haddps(vector_1, vector_1).m128_f32[0] + fabs(*(float *)&value_26 - *(float *)&dive_current_height)) > 2.0);
            goto LABEL_48;
        }
        value_24 = 2;
        goto LABEL_25;
    }
    value_24 = 1;
LABEL_25:
    value_6 = value_24;
LABEL_48:
    pointer_1 = (uint32 *)&movement_data_27d048;
    for (i = 0; i <= 2 && !value_6; ++i) {
        value_6 = i + 4;
        if ((call_native_int(*pointer_1, &model_hash_3, 2, 0, 0, 0) & 1) == 0)
            value_6 = 0;
        ++pointer_1;
    }
    if (value_6)
        goto LABEL_242;
    if (dive_focus_drain_state == 2 && vector_17.m128_f32[0] > 0.0)
        drain_focus_during_dive(&model_hash_3);
    movement_int_2f4288 &= current_pressed_pad_buttons_2;
    weapon_effect_flags |= movement_int_2f4288 | 0x7800;
    current_dive_state = dive_state;
    is_dive_weapon_allowed_2 =
        is_dive_weapon_allowed((uint32)dive_weapon_hash) && (uint32)get_vehicle_ped_is_in(&model_hash_3) == dive_weapon_hash;
    amount_16 = *(float *)&dive_height_above_start + *(float *)&dive_animation_phase;
    cos_approx_2 = cos_approx(*((float *)&dive_animation_phase + 1));
    compute_dive_aim_rotation(&model_hash_3, &text_4, (float)(cos_approx_2 * 0.40000001) + amount_16, vector_17.m128_f32[0]);
    is_ped_aiming = call_native_int(NATIVE_IS_PED_AIMING, &model_hash_3, 2, 0, 0, 0) & 1;
    movement_int_2f42c8 = is_ped_aiming;
    if (vector_17.m128_f32[0] > 0.0 && (current_pressed_pad_buttons_2 & 0x100) != 0 && is_dive_weapon_allowed_2 && !is_ped_aiming &&
        (uint32)dive_state != 4)
        fire_weapon_during_dive(&model_hash_3, current_pressed_pad_buttons_2, buffer_1[0]);
    get_stick_direction_in_world(&model_hash_2);
    amount_16 = 0.0;
    atan2_approx_3 = AS(float, atan2_approx(AS(vec_f4, AS_DOUBLE((*(uint64 *)GAME_DC26980) ^ 0x8000000080000000LL)),
                                            AS(vec_f4, AS_DOUBLE((uint64)(*(uint64 *)GAME_DC26984)))));
    current_dive_heading = dive_heading;
    atan2_approx_4 = AS(float, atan2_approx(AS(vec_f4, AS_DOUBLE((uint32)dive_direction ^ 0x8000000080000000LL)),
                                            AS(vec_f4, AS_DOUBLE((uint64)DWORD1(dive_direction)))));
    if (current_dive_state > 4 || (int)dive_state > 3) {
        if (dive_time_scale_divisor)
            set_dive_slow_motion(0);
        if (current_dive_state > 4) {
            vector_6 = (Vec128)LOW32(atan2_approx_3);
            *(double *)vector_6.m128_u64 = AS(double, wrap_angle_radians_18665d(AS(vec_f4, atan2_approx_3 - atan2_approx_4)));
            if (_bittest((const int32 *)&current_pressed_pad_buttons_2, 8u) && AS_FLOAT(vector_6.m128_i32[0] & 0x7FFFFFFF) > 1.05) {
                vector_7.m128_i32[0] = 1065772646;
                vector_7.m128_i32[1] = 1065772646;
                vector_7.m128_i32[2] = 1065772646;
                vector_7.m128_i32[3] = 1065772646;
                vector_8.m128_i32[0] = -1081711002;
                vector_8.m128_i32[1] = -1081711002;
                vector_8.m128_i32[2] = -1081711002;
                vector_8.m128_i32[3] = -1081711002;
                wrap_angle_radians_2 = AS(
                    double,
                    wrap_angle_radians_18665d(AS(vec_f4, (float)(vector_6.m128_f32[0] + atan2_approx_4) -
                                                             v_blendvps(vector_8, vector_7, v_cmpltss((Vec128)0, vector_6)).m128_f32[0])));
                atan2_approx_4 = *(float *)&wrap_angle_radians_2;
            }
            turn_dive_heading(AS(vec_f4, atan2_approx_4), AS(vec_f4, vector_17.m128_f32[0] * 7.0));
            HIGH32(amount_6) = HIGH32(value_1);
            *(float *)&amount_6 = (float)movement_int_2cb4f4 * 0.0099999998;
            ((void (*)())update_dive_physics)(*(double *)vector_17.m128_u64, amount_6, AS_DOUBLE((uint64)HIGH32(dive_height_correction)));
            current_dive_state_2 = dive_state;
            if (_bittest((const int32 *)buffer_1, 0xDu) && (int)dive_state <= 6 && *((float *)&dive_state + 3) > 0.15000001) {
                manage_focus_meter(&model_hash_3, 1);
                current_dive_state_2 = dive_state;
            }
            if (current_dive_state_2 == 7 && vector_16.m128_i32[0] != 7) {
                manage_focus_meter(&model_hash_3, 0);
                current_dive_state_2 = dive_state;
            }
            if (current_dive_state_2) {
                move_dive = move_dive_with_collision(&model_hash_3, 0, vector_17.m128_f32[0], 0.34999999, 0.5);
                value_19 = move_dive == 1;
                move_dive_2 = move_dive;
                current_dive_state_3 = dive_state;
                if (!value_19 && (int)dive_state < 7) {
                    dive_speed = 0;
                    set_dive_state(7);
                    text = "an edge";
                    if (!move_dive_2)
                        text = "a wall";
                    write_log_line("dive: slide stopped, %s", text);
                    current_dive_state_3 = dive_state;
                } else if (move_dive_2 != 1) {
                    dive_speed = 0;
                }
                if (current_dive_state_3 > 6)
                    goto LABEL_205;
            }
            goto LABEL_204;
        }
    } else {
        value_17 = 0;
        if ((BYTE1(current_pressed_pad_buttons_2) & 1 | (is_dive_second_mode == 0)) == 1) {
            if (movement_int_2f4868)
                value_18 = movement_int_2f4868 & 7;
            else
                value_18 = 3 * (is_dive_second_mode != 0);
            value_17 = movement_data_244200[value_18];
        }
        set_dive_slow_motion(value_17);
    }
    amount_14 = *(float *)&dive_heading;
    buffer_1[0] = cos_approx(*(float *)&dive_heading);
    sine_wrapped_2 = AS(double, sine_wrapped(AS(vec_f4, amount_14)));
    *(float *)buffer_1 =
        (float)(*(float *)buffer_1 * *((float *)&dive_direction + 1)) - (float)(*(float *)&sine_wrapped_2 * *(float *)&dive_direction);
    if ((uint32)dive_state == 3 && (float)(*(float *)&dive_entry_speed * 0.60000002) > *(float *)&dive_speed) {
        atan2_approx_2 = atan2_approx_4;
        if (*(float *)buffer_1 <= -0.60000002) {
            wrap_angle_radians_3 = AS(double, wrap_angle_radians_18665d(AS(vec_f4, atan2_approx_4 + 3.1415927)));
            atan2_approx_2 = *(float *)&wrap_angle_radians_3;
        }
    } else {
        atan2_approx_2 = atan2_approx_3;
        if ((int)dive_state >= 3)
            atan2_approx_2 = *(float *)&current_dive_heading;
        if ((current_pressed_pad_buttons_2 & 0x100) == 0)
            atan2_approx_2 = *(float *)&current_dive_heading;
    }
    turn_dive_heading(AS(vec_f4, atan2_approx_2), AS(vec_f4, vector_17.m128_f32[0] * 14.0));
    current_dive_state_4 = dive_state;
    if ((int)dive_state > 3)
        goto LABEL_201;
    HIGH32(amount_7) = 0;
    *(uint64 *)&amount_8 = HIGH32(dive_height_correction);
    if ((uint32)dive_state == 2)
        *(uint64 *)&amount_8 =
            v_andnps(v_cmpltss((Vec128)0, (Vec128)(uint32)dive_progress_values), (Vec128)HIGH32(dive_height_correction)).m128_u64[0];
    *(float *)&amount_7 = (float)((float)(*(float *)buffer_1 * *(float *)buffer_1) * 0.13) +
                          (float)((float)(1.0 - (float)(*(float *)buffer_1 * *(float *)buffer_1)) * 0.17);
    update_dive_animation_phase(AS(vec_f4, *(double *)vector_17.m128_u64), amount_7, AS_DOUBLE((uint64)(uint32)dive_height_correction),
                                amount_8);
    current_dive_state_4 = dive_state;
    if (!((uint32)dive_state ^ 3 | vector_16.m128_i32[0] ^ 2)) {
        *(float *)&dive_height_above_start = *(float *)&dive_height_above_start - *(float *)&dive_height_correction;
        LOW32(dive_height_correction) = 0;
        write_log_line("dive: down after %d ms, %d cm", (int)(float)(*((float *)&dive_state + 3) * 1000.0),
                       (int)(float)(*((float *)&dive_progress_values + 3) * 100.0));
        current_dive_state_4 = dive_state;
    }
    if (current_dive_state_4 > 3)
        goto LABEL_201;
    vector_16.m128_i32[0] = maxf(0.30000001, *(float *)&dive_animation_phase);
    amount_9 = (float)(smoothstep_dive(AS(vec_f4, *((float *)&dive_animation_phase + 1))) * 0.5) + 0.5;
    move_dive_3 = move_dive_with_collision(&model_hash_3, 1, vector_17.m128_f32[0], vector_16.m128_f32[0], amount_9);
    if (move_dive_3 == 2) {
        value_6 = 7;
    LABEL_242:
        LOW8(value_3) = end_dive(value_6);
        return value_3;
    }
    move_dive_4 = move_dive_3;
    current_dive_state_4 = dive_state;
    if ((uint32)dive_state == 3 && *(float *)&dive_height_correction > 0.44999999) {
        LOW32(dive_progress_values) = 0;
        set_dive_state(2);
        current_dive_state_4 = dive_state;
    }
    if (!move_dive_4) {
        dive_speed = 0;
        if (current_dive_state_4 == 1) {
            LOW32(dive_progress_values) = 0;
            set_dive_state(2);
            current_dive_state_4 = dive_state;
        }
    }
    if (current_dive_state_4 != 3)
        goto LABEL_201;
    if (*(float *)&dive_speed < 0.15000001 || *((float *)&dive_state + 2) > 1.2) {
        if (*(float *)buffer_1 <= -0.60000002) {
            wrap_angle_radians_4 = AS(double, wrap_angle_radians_18665d(AS(vec_f4, atan2_approx_4 + 3.1415927)));
            vector_16.m128_i32[0] = LOW32(wrap_angle_radians_4);
            set_dive_state(4);
            dive_heading = vector_16.m128_i32[0];
            call_native_int(NATIVE_SET_ENTITY_HEADING, &model_hash_3, 3, vector_16.m128_u32[0], 0, 0);
            value_21 = 1794781103;
            value_20 = -638648721;
        } else {
            set_dive_state(4);
            dive_heading = LOW32(atan2_approx_4);
            call_native_int(NATIVE_SET_ENTITY_HEADING, &model_hash_3, 3, LOW32(atan2_approx_4), 0, 0);
            value_20 = -1857159922;
            if (amount_16 > 0.0)
                value_20 = -103370225;
            value_21 = -867791670;
            if (amount_16 > 0.0)
                value_21 = -1978676792;
        }
        dive_animation_dictionary = value_20;
        dive_animation_name_id = value_21;
        if ((uint32)call_native_one_argument(NATIVE_HAS_ANIM_DICT_LOADED, value_20) && has_free_task_slots()) {
            play_dive_animation(&model_hash_3, dive_animation_dictionary, dive_animation_name_id,
                                v_andnps(v_cmpltss((Vec128)0xBF19999A, (Vec128)buffer_1[0]), (Vec128)0x3E4CCCCDu).m128_f32[0]);
            current_dive_animation_name_id = dive_animation_name_id;
        } else {
            dive_animation_name_id = 0;
            current_dive_animation_name_id = 0;
        }
        write_log_line("dive: up, clip %x/%x", dive_animation_dictionary, current_dive_animation_name_id);
        current_dive_state_4 = dive_state;
    LABEL_201:
        if (current_dive_state_4 == 4) {
            vector_10.m128_i32[0] = vector_17.m128_i32[0];
            vector_10.m128_i32[1] = vector_17.m128_i32[0];
            vector_10.m128_i32[2] = vector_17.m128_i32[0];
            vector_10.m128_i32[3] = vector_17.m128_i32[0];
            vector_11 = v_addps(vector_10, (Vec128) * ((uint64 *)&dive_state + 1));
            *((uint64 *)&dive_state + 1) = vector_11.m128_u64[0];
            if (dive_animation_name_id) {
                animation_progress = get_animation_progress(&model_hash_3, dive_animation_dictionary, dive_animation_name_id);
                vector_11 = (Vec128)DWORD2(dive_state);
            } else {
                animation_progress = vector_11.m128_f32[0] + vector_11.m128_f32[0];
            }
            *(float *)buffer_1 = animation_progress;
            vector_16 = vector_11;
            smoothstep_dive_2 = smoothstep_dive(AS(vec_f4, (float)(vector_11.m128_f32[0] + -0.12) * 4.0));
            amount_12 = vector_16.m128_f32[0];
            *(float *)&dive_blend_weights = 1.0 - smoothstep_dive_2;
            if (vector_16.m128_f32[0] < 0.5) {
                wide_3 = 0u;
                weapon_effect_flags |= 0x200u;
                call_native_no_result_buffer(NATIVE_DISABLE_PLAYER_FIRING, &wide_3, 2);
                amount_12 = *((float *)&dive_state + 2);
            }
            amount_13 = *(float *)buffer_1;
            if (*(float *)buffer_1 < 0.5 && amount_12 < 0.80000001)
                dive_last_active_frame = menu_frame_counter;
            if (dive_animation_name_id != -1978676792 || amount_16 <= 0.5 ||
                (float)((float)(*(float *)&model_hash_2 * *(float *)&dive_direction) +
                        (float)(*((float *)&model_hash_2 + 1) * *((float *)&dive_direction + 1))) <= 0.5 ||
                (smoothstep_dive_3 = smoothstep_dive(AS(vec_f4, (float)(*(float *)buffer_1 + -0.30000001) / 0.30000001)),
                 amount_13 = *(float *)buffer_1, *(float *)&dive_speed = smoothstep_dive_3 * 3.5999999,
                 (float)(smoothstep_dive_3 * 3.5999999) <= 0.0) ||
                (move_dive_5 = move_dive_with_collision(&model_hash_3, 0, vector_17.m128_f32[0], 0.89999998, 0.5),
                 amount_13 = *(float *)buffer_1, move_dive_5 != 1)) {
                dive_speed = 0;
                *((uint64 *)&dive_direction + 1) = text_4;
                dive_current_height = value_26;
            }
            if ((amount_13 > 0.89999998 || *((float *)&dive_state + 2) > 1.5 || amount_16 > 0.0 && amount_13 > 0.62) &&
                *((float *)&dive_state + 2) > 0.40000001) {
                amount_11 = *(float *)&dive_speed;
                LOW32(value_23) = !_bittest((const int32 *)&current_pressed_pad_buttons_2, 8u) && *(float *)&dive_speed > 1.0;
            LABEL_241:
                set_dive_blend_value(value_23, amount_11);
                value_6 = 0;
                goto LABEL_242;
            }
            goto LABEL_205;
        }
    }
LABEL_204:
    dive_last_active_frame = menu_frame_counter;
LABEL_205:
    vector_12 = AS(Vec128, 0u);
    if ((uint32)dive_state != 4)
        vector_12 = (Vec128)0x3F800000u;
    if (!is_dive_weapon_allowed_2)
        vector_12 = AS(Vec128, 0u);
    if ((current_pressed_pad_buttons_2 & 0x100) == 0)
        vector_12 = AS(Vec128, 0u);
    vector_13 = vector_17;
    vector_14 = vector_17;
    vector_14.m128_f32[0] = vector_17.m128_f32[0] * -8.0;
    vector_12.m128_f32[0] = vector_12.m128_f32[0] - *(float *)&dive_start_lean_value;
    vector_13.m128_i32[0] = minf(vector_17.m128_f32[0] * 8.0, vector_12.m128_f32[0]);
    *(float *)&dive_start_lean_value =
        *(float *)&dive_start_lean_value + v_blendvps(vector_13, vector_14, v_cmpltss(vector_12, vector_14)).m128_f32[0];
    if (!(uint32)dive_state) {
        LOW32(value_23) = 0;
        if (!(BYTE1(current_pressed_pad_buttons_2) & 1 | (amount_16 <= 0.5)))
            value_23 = (float)((float)(*(float *)&model_hash_2 * *(float *)&dive_direction) +
                               (float)(*((float *)&model_hash_2 + 1) * *((float *)&dive_direction + 1))) > 0.5;
        amount_11 = *(float *)&dive_speed;
        goto LABEL_241;
    }
    weapon_flags_pointer = (uint16 *)get_weapon_flags_pointer(entity);
    if (weapon_flags_pointer) {
        weapon_flags_pointer_2 = weapon_flags_pointer;
        if (!dive_shot_count) {
            value_22 = (*weapon_flags_pointer >> 3) & 3;
            dive_shot_count = value_22 + 1;
            write_log_line("dive: feet IK mode %d", value_22);
        }
        *weapon_flags_pointer_2 &= 0xE7u;
    }
    if (current_dive_state >= 5 && (int)dive_state <= 6)
        knock_down_peds_in_dive(&model_hash_3, entity);
    LOW8(value_3) = pose_body_during_dive(entity, *(float *)&dive_blend_weights);
    return value_3;
}

// Stops the dive animation, restores state and logs the result.
int64 end_dive(int arg_1) {
    int64 entity;
    uint16 *weapon_flags_pointer;

    if (dive_animation_name_id)
        call_native_int(NATIVE_STOP_ANIM_TASK, (int128 *)&diving_ped, 5, (uint32)dive_animation_dictionary, (uint32)dive_animation_name_id,
                        1045220557);
    if (get_entity_from_handle(&diving_ped)) {
        if (dive_shot_count) {
            entity = get_entity_from_handle(&diving_ped);
            weapon_flags_pointer = (uint16 *)get_weapon_flags_pointer(entity);
            if (weapon_flags_pointer)
                *weapon_flags_pointer = *weapon_flags_pointer & 0xFFE7 | (8 * dive_shot_count - 8);
        }
    }
    dive_shot_count = 0;
    if (dive_focus_drain_state)
        manage_focus_meter(&diving_ped, 0);
    if (dive_time_scale_divisor)
        set_dive_slow_motion(0);
    if (arg_1 == 7)
        set_entity_velocity_14ed36((int128 *)&diving_ped, *(float *)&dive_speed * *(float *)&dive_direction,
                                   *(float *)&dive_speed * *((float *)&dive_direction + 1), *(float *)&dive_progress_values);
    write_log_line("dive: end %d, state %d after %d ms, %d cm, posed %u, cloth %u, no arms %u", arg_1, (uint32)dive_state,
                   (int)(float)(*((float *)&dive_state + 3) * 1000.0), (int)(float)(*((float *)&dive_progress_values + 3) * 100.0),
                   long_2cd9d4, HIGH32(long_2cd9d4), int_2cd9dc);
    dive_pose_skeleton = 0;
    int_2cd9dc = 0;
    LOW32(dive_state) = 0;
    long_2cd9d4 = 0;
    dive_animation_name_id = 0;
    movement_int_2f4278 = menu_frame_counter;
    dive_entry_flat_speed = 0;
    return (int64)memset(movement_data_2f42f0, 0, sizeof(movement_data_2f42f0));
}

// Lowers the focus meter while diving and ends focus when empty.
int64 drain_focus_during_dive(int64 tracked_entity_slot) {
    int focus_meter, focus_meter_2, value_3;
    float amount_1, amount_2, amount_3, amount_4;
    int64 value_1, result;
    bool value_2;

    amount_3 = 0.0;
    focus_meter = find_focus_meter(tracked_entity_slot, &value_3, &amount_3);
    focus_meter_2 = focus_meter;
    if (focus_meter < 0)
        amount_1 = 0.0;
    else
        LOW32(amount_1) =
            call_native_int(NATIVE_GET_PLAYER_SPECIAL_ABILITY_METER, (int128 *)tracked_entity_slot, 3, (uint32)focus_meter, 0, 0);
    value_1 = 0;
    value_2 = is_frame_rate_high == 0;
    if (focus_meter_2 < 0 || (amount_4 = amount_1, result = is_focus_meter_active(tracked_entity_slot, focus_meter_2 ^ 1u),
                              amount_1 = amount_4, (uint32)result)) {
        LOW8(value_1) = value_2;
        amount_2 = amount_1 - data_2438b8[value_1];
        if (amount_2 <= 0.0 || amount_3 <= 0.0)
            LOW8(result) = manage_focus_meter(tracked_entity_slot, 0);
        else
            return call_native_int(NATIVE_SET_PLAYER_SPECIAL_ABILITY_METER, (int128 *)tracked_entity_slot, 4, focus_meter_2,
                                   AS_UINT32(amount_2 / amount_3), 0);
    } else {
        dive_focus_drain_state = 0;
    }
    return result;
}

// Checks the weapon's type allows aiming during a dive.
int64 is_dive_weapon_allowed(int64 vehicle_ped_is) {
    return (get_weapon_type_flags(vehicle_ped_is) & 0x13) == 0;
}

// Computes the body rotation toward the camera's aim point.
void compute_dive_aim_rotation(int64 model_hash, int64 text, float amount_1, float amount_2) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    int64 i, value_1, j, value_2, model_hash_2;
    float amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, atan2_approx_2, cos_approx_2;
    int cast_ray_2, value_4, value_5;
    double amount_11;
    int128 sine_wrapped_2, atan2_approx_3, wide_1, sine_wrapped_3, atan2_approx_4;
    uint32 value_3;
    float buffer_1[3];
    float buffer_2[3];
    float buffer_3[3];

    *(float *)&atan2_approx_4 = amount_1;
    vector_7.m128_f32[0] = amount_2;
    wide_1 = 0u;
    ((int64 (*)())get_camera_position_rotation)(buffer_3, buffer_2);
    vector_1 = AS(Vec128, 0u);
    for (i = 0; i != 3; ++i)
        vector_1.m128_f32[0] = (float)((float)(*(float *)(text + 4 * i) - buffer_3[i]) * buffer_2[i]) + vector_1.m128_f32[0];
    vector_2 = (Vec128)0x41000000u;
    value_1 = 0;
    vector_2.m128_i32[0] = minf(8.0, vector_1.m128_f32[0]);
    LOW32(amount_3) = v_andnps(v_cmpltss(vector_1, (Vec128)0), vector_2).m128_u32[0];
    while (value_1 != 3) {
        amount_4 = buffer_3[value_1];
        amount_5 = buffer_2[value_1];
        buffer_1[value_1] = (float)(amount_5 * amount_3) + amount_4;
        *((float *)&model_hash_2 + value_1++) = (float)(amount_5 * 100.0) + amount_4;
    }
    cast_ray_2 = ((int64 (*)())cast_ray)((int)buffer_1, (int)&model_hash_2, 31, model_hash, (int)&wide_1, 0);
    vector_3 = (Vec128)0x42700000u;
    amount_6 = *(float *)&atan2_approx_4;
    vector_4 = (Vec128)0x42700000u;
    if (cast_ray_2) {
        vector_4 = AS(Vec128, 0u);
        for (j = 0; j != 3; ++j) {
            amount_7 = buffer_2[j - 2];
            *((float *)&model_hash_2 + j) = amount_7;
            amount_8 = amount_7 - buffer_3[j];
            vector_4.m128_f32[0] = (float)(amount_8 * amount_8) + vector_4.m128_f32[0];
        }
        vector_4.m128_i32[0] = sqrtf(vector_4.m128_f32[0]);
    }
    vector_3.m128_i32[0] = minf(60.0, vector_4.m128_f32[0]);
    vector_5.m128_i32[0] = 1084227584;
    vector_5.m128_i32[1] = 1084227584;
    vector_5.m128_i32[2] = 1084227584;
    vector_5.m128_i32[3] = 1084227584;
    movement_long_2f42dc = model_hash_2;
    vector_3.m128_i32[0] = v_blendvps(vector_3, vector_5, v_cmpltss(vector_4, (Vec128)0x40A00000u)).m128_u32[0];
    if (*(float *)&dive_aim_rotation_weight > 0.0) {
        amount_9 = vector_3.m128_f32[0] - *(float *)&dive_aim_rotation_weight;
        vector_3 = (Vec128)vector_7.m128_u32[0];
        vector_6 = (Vec128)0x3F800000u;
        vector_3.m128_f32[0] = vector_7.m128_f32[0] * 10.0;
        vector_6.m128_i32[0] = minf(1.0, vector_7.m128_f32[0] * 10.0);
        vector_3.m128_f32[0] =
            (float)(amount_9 * v_andnps(v_cmpltss(vector_3, (Vec128)0LL), vector_6).m128_f32[0]) + *(float *)&dive_aim_rotation_weight;
    }
    value_2 = 0;
    dive_aim_rotation_weight = vector_3.m128_i32[0];
    while (value_2 != 3) {
        amount_10 = amount_6;
        if (value_2 != 2)
            amount_10 = *(float *)(text + value_2 * 4);
        *(float *)((char *)&value_3 + value_2 * 4) =
            (float)((float)(vector_3.m128_f32[0] * buffer_2[value_2]) + buffer_3[value_2]) - amount_10;
        ++value_2;
    }
    atan2_approx_4 = value_3;
    LOW32(sine_wrapped_3) = value_4;
    atan2_approx_2 =
        AS(float, ((Vec128 (*)())atan2_approx)(AS(Vec128, AS_DOUBLE(value_3 ^ 0x8000000080000000LL)), AS(Vec128, AS_DOUBLE(value_4))));
    *(uint64 *)&amount_11 = (uint32)sine_wrapped_3;
    vector_7.m128_f32[0] = atan2_approx_2 * 0.5;
    LOW32(amount_11) =
        sqrtf((float)(*(float *)&atan2_approx_4 * *(float *)&atan2_approx_4) + (float)(*(float *)&amount_11 * *(float *)&amount_11));
    *(float *)&atan2_approx_4 = AS(double, ((Vec128 (*)())atan2_approx)(AS(Vec128, AS_DOUBLE(value_5)), AS(Vec128, amount_11))) * 0.5;
    sine_wrapped_2 = vector_7.m128_u32[0];
    *(double *)&sine_wrapped_2 = AS(double, ((Vec128 (*)())sine_wrapped)(AS(Vec128, vector_7.m128_f32[0])));
    sine_wrapped_3 = sine_wrapped_2;
    cos_approx_2 = ((float (*)())cos_approx)(vector_7.m128_f32[0]);
    LOW32(sine_wrapped_2) = sine_wrapped_3;
    *((float *)&sine_wrapped_2 + 1) = cos_approx_2;
    vector_7 = v_movlhps((Vec128)0, (Vec128)(uint64)sine_wrapped_2);
    atan2_approx_3 = (uint32)atan2_approx_4;
    *(double *)&atan2_approx_3 = AS(double, ((Vec128 (*)())sine_wrapped)(AS(Vec128, *(float *)&atan2_approx_4)));
    sine_wrapped_3 = atan2_approx_3;
    ((float (*)())cos_approx)(*(float *)&atan2_approx_4);
    *((uint64 *)&atan2_approx_3 + 1) = vector_7.m128_u64[1];
    *(double *)&atan2_approx_3 = AS(double, ((double (*)())multiply_quaternions)(AS(Vec128, *(double *)vector_7.m128_u64),
                                                                                 AS(Vec128, AS_DOUBLE((uint64)(uint32)sine_wrapped_3))));
    movement_block_2f42b0 = atan2_approx_3;
}

// Fires the held weapon at the aim point while diving.
int64 fire_weapon_during_dive(int128 *tracked_entity_slot, uint32 arg_1, int16 arg_2) {
    int weapon_index, value_1, value_4, value_5;
    bool value_2;
    int64 result, value_3;
    int128 wide_1;
    Vec256 vector_1;

    weapon_index = find_weapon_index(dive_weapon_hash);
    if (weapon_index < 0) {
        value_2 = 1;
    } else {
        value_1 = 148;
        value_2 = !_bittest(&value_1, *((uint32 *)&data_26f930 + 7 * (uint32)weapon_index + 6));
    }
    if ((arg_2 & 0x200) != 0)
        dive_last_shot_at = menu_frame_counter;
    if ((!value_2 & (uint8)(arg_1 >> 9)) != 0 ||
        (result = (uint32)dive_last_shot_at, dive_last_shot_at) && (uint32)(menu_frame_counter - dive_last_shot_at) <= 7) {
        result = call_native_int(NATIVE_IS_PED_WEAPON_READY_TO_SHOOT, tracked_entity_slot, 2, 0, 0, 0);
        if ((result & 1) != 0) {
            wide_1 = *tracked_entity_slot;
            vector_1 = movement_block_244dc0;
            value_3 = movement_long_2f42dc;
            value_4 = movement_int_2f42e4;
            value_5 = 0;
            result = call_native_no_result_buffer(NATIVE_SHOOT_TRIGGER_AT_COORDS, &wide_1, 8);
            dive_last_shot_at = 0;
        }
    }
    return result;
}

// Turns the dive heading toward a target with a limited step.
void turn_dive_heading(vec_f4 atan2_approx_2_in, vec_f4 vector_1_in) {
    Vec128 atan2_approx_2 = {.f4 = atan2_approx_2_in};
    Vec128 vector_1 = {.f4 = vector_1_in};
    int128 wide_1;
    Vec128 vector_2;
    double wrap_angle_radians_2;
    float amount_1;

    amount_1 = *(float *)&dive_heading;
    *(double *)atan2_approx_2.m128_u64 =
        AS(double, wrap_angle_radians_18665d(AS(vec_f4, atan2_approx_2.m128_f32[0] - *(float *)&dive_heading)));
    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    vector_2 = vector_1;
    vector_2.m128_i32[0] = minf(vector_1.m128_f32[0], atan2_approx_2.m128_f32[0]);
    wrap_angle_radians_2 =
        AS(double, wrap_angle_radians_18665d(AS(vec_f4, v_blendvps(vector_2, (Vec128)(*(uint128 *)&vector_1 ^ wide_1),
                                                                   v_cmpltss(atan2_approx_2, (Vec128)(*(uint128 *)&vector_1 ^ wide_1)))
                                                                .m128_f32[0] +
                                                            amount_1)));
    dive_heading = LOW32(wrap_angle_radians_2);
}

// Moves the diving player along the path and detects what it hits.
int64 move_dive_with_collision(int128 *model_hash, int arg_1, float amount_1, float amount_2, float amount_3) {
    int value_1, value_3, current_dive_height_above_start, value_8;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11;
    float amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14, amount_15;
    uint32 value_2;
    int64 value_4;
    int32 value_5;
    char value_6;
    uint64 value_7, model_hash_2;
    int128 *model_hash_3;

    amount_15 = amount_1;
    value_1 = 0;
    value_8 = arg_1;
    amount_14 = amount_2;
    model_hash_3 = model_hash;
    *(float *)&value_5 = amount_1 * *(float *)&dive_speed;
    vector_1.m128_f32[0] = amount_3 + (float)(amount_1 * *(float *)&dive_speed);
    vector_1.m128_i32[1] = vector_1.m128_i32[0];
    vector_1.m128_i32[2] = vector_1.m128_i32[0];
    vector_1.m128_i32[3] = vector_1.m128_i32[0];
    vector_11 = vector_1;
    while (!value_1) {
        amount_4 = amount_14 + *(float *)&dive_height_above_start;
    LABEL_6:
        value_2 = 0;
        value_7 = *((uint64 *)&dive_direction + 1);
        amount_12 = amount_4;
        model_hash_2 = v_fmadd132ps((Vec128)(uint64)dive_direction, (Vec128) * ((uint64 *)&dive_direction + 1), vector_11).m128_u64[0];
        amount_13 = amount_4;
        ++value_1;
        if ((uint32)cast_ray((int)&value_7, (int)&model_hash_2, 19, (int)model_hash_3, (int)&value_6, 0) &&
            *(float *)&raycast_hit_position_z < 0.60000002)
            return value_2;
    }
    if (value_1 != 2) {
        amount_4 = (float)(*(float *)&dive_current_height - *(float *)&dive_ground_height) + 1.0;
        goto LABEL_6;
    }
    vector_2.m128_i32[0] = value_5;
    vector_2.m128_i32[1] = value_5;
    vector_2.m128_i32[2] = value_5;
    vector_2.m128_i32[3] = value_5;
    value_3 = value_8;
    value_4 = 4 * (uint32)(value_8 == 0);
    vector_3 = v_fmadd213ps(vector_2, (Vec128)(uint64)dive_direction, (Vec128) * ((uint64 *)&dive_direction + 1));
    amount_5 = *(float *)&dive_height_above_start + *(float *)((char *)&movement_data_244438 + value_4);
    amount_6 = *(float *)&dive_height_above_start - *(float *)((char *)&movement_data_242d98 + value_4);
    value_7 = vector_3.m128_u64[0];
    model_hash_2 = vector_3.m128_u64[0];
    vector_11 = vector_3;
    amount_12 = amount_5;
    amount_13 = amount_6;
    if ((uint32)cast_ray((int)&value_7, (int)&model_hash_2, 19, (int)model_hash_3, (int)&value_6, 0)) {
        if (*(float *)&raycast_hit_position_z <= 0.30000001) {
            current_dive_height_above_start = dive_height_above_start;
            amount_7 = *(float *)&dive_height_above_start - *(float *)&dive_height_correction;
        } else {
            vector_4 = (Vec128)HIGH32(raycast_hit_position_xy);
            vector_5 = (Vec128)0x3F800000u;
            vector_4.m128_f32[0] = (float)(*(float *)&raycast_hit_position_xy * *(float *)&dive_direction) +
                                   (float)(*((float *)&raycast_hit_position_xy + 1) * *((float *)&dive_direction + 1));
            vector_6 = (Vec128)0x3F333333u;
            vector_7 = vector_4;
            vector_7.m128_f32[0] = vector_4.m128_f32[0] / *(float *)&raycast_hit_position_z;
            vector_4.m128_i32[0] = -1087163597;
            vector_4.m128_i32[1] = -1087163597;
            vector_4.m128_i32[2] = -1087163597;
            vector_4.m128_i32[3] = -1087163597;
            vector_6.m128_i32[0] = minf(0.69999999, vector_7.m128_f32[0]);
            vector_7.m128_f32[0] = v_blendvps(vector_6, vector_4, v_cmpltss(vector_7, (Vec128)0xBF333333)).m128_f32[0];
            vector_8 = (Vec128)LOW32(amount_15);
            vector_8.m128_f32[0] = amount_15 * 10.0;
            vector_5.m128_i32[0] = minf(1.0, amount_15 * 10.0);
            *((float *)&dive_height_correction + 1) = (float)((float)(vector_7.m128_f32[0] - *((float *)&dive_height_correction + 1)) *
                                                              v_andnps(v_cmpltss(vector_8, (Vec128)0), vector_5).m128_f32[0]) +
                                                      *((float *)&dive_height_correction + 1);
            current_dive_height_above_start = dive_height_above_start;
        }
        value_2 = 0;
        if (amount_7 <= (float)(*(float *)&current_dive_height_above_start + 0.44999999)) {
            if ((float)(*(float *)&current_dive_height_above_start + -0.44999999) <= amount_7) {
                amount_9 = amount_7 - *(float *)&current_dive_height_above_start;
                LOW32(dive_height_correction) = 0;
                vector_9 = (Vec128)LOW32(amount_15);
                vector_9.m128_f32[0] = amount_15 * 16.0;
                vector_10 = (Vec128)0x3F800000u;
                vector_10.m128_i32[0] = minf(1.0, amount_15 * 16.0);
                amount_8 = 0.0;
                *(float *)&current_dive_height_above_start =
                    (float)(amount_9 * v_andnps(v_cmpltss(vector_9, (Vec128)0), vector_10).m128_f32[0]) +
                    *(float *)&current_dive_height_above_start;
                dive_height_above_start = current_dive_height_above_start;
            LABEL_19:
                *((uint64 *)&dive_direction + 1) = vector_11.m128_u64[0];
                if (amount_8 <= 0.0) {
                    amount_10 = (float)(*(float *)&current_dive_height_above_start - amount_8) + *(float *)&dive_ground_height;
                } else {
                    amount_10 = *(float *)&current_dive_height_above_start + *(float *)&dive_animation_phase;
                    amount_11 = (float)(*(float *)&current_dive_height_above_start - amount_8) + *(float *)&dive_ground_height;
                    if (amount_10 <= amount_11)
                        amount_10 = amount_11;
                }
                dive_current_height = LOW32(amount_10);
                call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, model_hash_3, 8, (int64 *)&dive_direction + 1, 1, 0);
                return 1;
            } else {
                value_2 = 2;
                if (value_3) {
                    amount_8 = *(float *)&current_dive_height_above_start - amount_7;
                    *(float *)&dive_height_correction = amount_8;
                    goto LABEL_19;
                }
            }
        }
    } else {
        return 2;
    }
    return value_2;
}

// Changes the dive state and saves the current values.
void set_dive_state(int arg_1) {
    LOW32(dive_state) = arg_1;
    DWORD2(dive_state) = 0;
    dive_previous_phase = dive_animation_phase;
    dive_entry_speed = dive_speed;
}

// Advances flight, landing and state changes of the dive.
void update_dive_physics(vec_f4 vector_1_in, float amount_1, double amount_2, float amount_3, float amount_4) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10;
    int current_dive_state, value_1;
    float amount_5, amount_6, amount_7, amount_8, smoothstep_dive_2, amount_9, amount_10, amount_11, amount_12, amount_13;
    uint32 value_2;

    vector_2.m128_i32[0] = vector_1.m128_i32[0];
    vector_2.m128_i32[1] = vector_1.m128_i32[0];
    vector_2.m128_i32[2] = vector_1.m128_i32[0];
    vector_2.m128_i32[3] = vector_1.m128_i32[0];
    vector_3 = v_addps(vector_2, (Vec128) * ((uint64 *)&dive_state + 1));
    *((uint64 *)&dive_state + 1) = vector_3.m128_u64[0];
    current_dive_state = dive_state;
    if ((uint32)dive_state == 7) {
        vector_4 = vector_1;
        vector_4.m128_f32[0] = vector_1.m128_f32[0] * 5.0;
        vector_5 = (Vec128)0x3F800000u;
        vector_5.m128_i32[0] = minf(1.0, vector_1.m128_f32[0] * 5.0);
        *(float *)&dive_speed =
            (float)((float)(amount_4 - *(float *)&dive_speed) * v_andnps(v_cmpltss(vector_4, (Vec128)0), vector_5).m128_f32[0]) +
            *(float *)&dive_speed;
        amount_9 = vector_3.m128_f32[0] / 0.34;
        *((float *)&dive_progress_values + 3) =
            (float)(vector_1.m128_f32[0] * *(float *)&dive_speed) + *((float *)&dive_progress_values + 3);
        amount_11 = *(float *)&dive_previous_phase;
        amount_12 = 0.97000003 - *(float *)&dive_previous_phase;
        *(float *)&dive_animation_phase = (float)(smoothstep_dive(AS(vec_f4, vector_3.m128_f32[0] / 0.34)) * amount_12) + amount_11;
        amount_13 = *((float *)&dive_previous_phase + 1);
        *((float *)&dive_animation_phase + 1) = (float)(1.0 - smoothstep_dive(AS(vec_f4, amount_9 * 1.4))) * amount_13;
        *(float *)&dive_blend_weights = 1.0 - smoothstep_dive(AS(vec_f4, (float)(amount_9 + -0.34999999) / 0.64999998));
        value_1 = 7;
        if (amount_9 >= 1.0)
            value_1 = 0;
        LOW32(dive_state) = value_1;
    } else {
        vector_10 = vector_3;
        amount_7 = maxf(*(float *)&dive_entry_speed, amount_3 + 1.0);
        value_2 = LOW32(amount_2);
        vector_6 = (Vec128)LOW32(amount_7);
        amount_5 = vector_1.m128_f32[0];
        vector_6.m128_f32[0] = (float)(AS(double, sine_wrapped(AS(vec_f4, amount_2))) * 7.8480005) -
                               (float)((float)(amount_7 - amount_3) / (float)(amount_1 * 0.81999999));
        vector_7 = (Vec128)0x41400000u;
        vector_6.m128_f32[0] = (float)(amount_5 * vector_6.m128_f32[0]) + *(float *)&dive_speed;
        vector_7.m128_i32[0] = minf(12.0, vector_6.m128_f32[0]);
        AS_FLOAT(dive_speed = v_andnps(v_cmpltss(vector_6, (Vec128)0), vector_7).m128_i32[0]);
        amount_6 = *(float *)&dive_speed;
        amount_10 = (float)(*(float *)&dive_speed * amount_5) + *((float *)&dive_progress_values + 3);
        *((float *)&dive_progress_values + 3) = amount_10;
        amount_8 = v_movshdup(vector_10).m128_f32[0];
        smoothstep_dive_2 = smoothstep_dive(AS(vec_f4, amount_8 / 0.23999999));
        LOW32(dive_blend_weights) = smoothstep_dive(AS(vec_f4, amount_8 / 0.13));
        *(float *)&dive_animation_phase = (float)(smoothstep_dive_2 * -0.77000004) + 0.97000003;
        *((float *)&dive_animation_phase + 1) = smoothstep_dive_2 * 0.63999999;
        if (current_dive_state == 5 && vector_10.m128_f32[0] >= 0.23999999) {
            vector_8 = (Vec128)LOW32(amount_1);
            LOW32(dive_state) = 6;
        } else {
            vector_8 = (Vec128)LOW32(amount_1);
            if (current_dive_state != 6)
                return;
        }
        if (amount_3 >= amount_6 ||
            (vector_9 = vector_8, vector_9.m128_f32[0] = vector_8.m128_f32[0] * 4.5999999,
             (v_cmpltss((Vec128)value_2, (Vec128)0x3D75C28Fu).m128_u8[0] & v_cmpltss(vector_9, (Vec128)LOW32(amount_10)).m128_u8[0] & 1) !=
                 0) ||
            amount_8 > (float)(vector_8.m128_f32[0] * 3.3)) {
            set_dive_state(7);
        }
    }
}

// Activates or releases the focus meter for slow motion and logs it.
char manage_focus_meter(int64 model_hash, int arg_1) {
    int focus_meter, i, value_2;
    uint32 focus_meter_2, value_1;
    float amount_1, amount_2;

    amount_1 = 0.0;
    focus_meter = find_focus_meter(model_hash, &amount_1, &value_2);
    if (focus_meter >= 0) {
        focus_meter_2 = focus_meter;
        if (arg_1 == 0 || dive_focus_drain_state != 0) {
            LOW8(focus_meter) = dive_focus_drain_state != 0;
            if (dive_focus_drain_state != 0 && arg_1 == 0) {
                focus_meter = is_focus_meter_active(model_hash, focus_meter_2 ^ (dive_focus_drain_state - 1));
                if (focus_meter)
                    LOW8(focus_meter) = call_native_int(NATIVE_SPECIAL_ABILITY_DEACTIVATE, (int128 *)model_hash, 4,
                                                        (int)(focus_meter_2 ^ (dive_focus_drain_state - 1)), 0, 0);
                dive_focus_drain_state = 0;
            }
        } else {
            focus_meter = is_focus_meter_active(model_hash, 0);
            if (!focus_meter) {
                focus_meter = is_focus_meter_active(model_hash, 1);
                if (!focus_meter) {
                    value_1 = 0;
                    LOW32(amount_2) =
                        call_native_int(NATIVE_GET_PLAYER_SPECIAL_ABILITY_METER, (int128 *)model_hash, 3, focus_meter_2, 0, 0);
                    for (i = dive_focus_drain_state; value_1 <= 1 && !i && amount_2 > 0.15000001; dive_focus_drain_state = i) {
                        call_native_int(NATIVE_SPECIAL_ABILITY_ACTIVATE, (int128 *)model_hash, 3, focus_meter_2 ^ value_1, 0, 0);
                        i = is_focus_meter_active(model_hash, focus_meter_2 ^ value_1++);
                        if (i)
                            i = value_1;
                    }
                    LOW8(focus_meter) = write_log_line("dive: focus, meter %d of %d, on %d", (int)amount_2, (int)amount_1, i);
                }
            }
        }
    }
    return focus_meter;
}

// Applies force to peds swept by the dive and logs the speed.
int64 knock_down_peds_in_dive(int128 *pointer_1, int64 arg_1) {
    int64 result, ped_2, value_1, value_2, value_3, j, text, value_4, value_5, value_6, value_7, value_8;
    uint32 i;
    uint64 ped;
    float amount_1, amount_2, entity_position, amount_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    uint8 buffer_1[112];
    int128 *tracked_entity_slot;
    int128 *model_hash;
    uint32 buffer_2[11];

    model_hash = pointer_1;
    result = read_game_global_pointer(GAME_B4F6398);
    buffer_2[0] = 2;
    value_8 = result;
    if (result) {
        result = 2;
        for (i = 0; i <= 0x257 && (uint32)result; ++i) {
            ped = get_ped_by_pool_index(i);
            ped_2 = ped;
            if (ped) {
                value_1 = 0;
                if (ped != arg_1)
                    value_1 = AT(uint64, ped, 32);
            } else {
                value_1 = 0;
            }
            if ((uint32)is_valid_pointer(value_1) && AT(uint32, value_1, 612) == -156825994 &&
                get_squared_distance_to_entity(ped_2, (float *)&dive_direction + 2, &entity_position) <= 5.0 &&
                *(uint8 *)(value_8 + (AT(uint32, ped_2, 156) & 0x1FFFF)) <= 4u) {
                value_2 = 0;
                amount_1 = (float)((float)(entity_position - *((float *)&dive_direction + 2)) * *(float *)&dive_direction) +
                           (float)((float)(amount_3 - *((float *)&dive_direction + 3)) * *((float *)&dive_direction + 1));
                while (value_2 != 12) {
                    value_3 = *(uint64 *)&((int128 *)&dive_state)[value_2 + 19];
                    if (value_3 == ped_2 || !value_3)
                        break;
                    value_2 += 2;
                }
                if (amount_1 >= -0.40000001 && amount_1 <= (float)((float)(*(float *)&dive_speed * 0.059999999) + 0.89999998)) {
                    amount_2 = (float)((float)(entity_position - *((float *)&dive_direction + 2)) * *((float *)&dive_direction + 1)) -
                               (float)((float)(amount_3 - *((float *)&dive_direction + 3)) * *(float *)&dive_direction);
                    if (value_2 != 12 && (float)(amount_2 * amount_2) <= 0.5 && !*(uint64 *)&((int128 *)&dive_state)[value_2 + 19]) {
                        if ((uint32)is_ped_safe_to_use(ped_2)) {
                            if (!(uint32)is_ped_free_to_target(ped_2, model_hash) && !(uint32)is_entity_owned_by_online(ped_2)) {
                                tracked_entity_slot = &((int128 *)&dive_state)[value_2 + 18];
                                if ((uint32)get_entity_handle_limited(ped_2, tracked_entity_slot, (int *)buffer_2)) {
                                    if (!get_ped_vehicle(&((int128 *)&dive_state)[value_2 + 18], &text)) {
                                        memset(buffer_1, 0, sizeof(buffer_1));
                                        wide_3 = 0u;
                                        wide_1 = ((int128 *)&dive_state)[value_2 + 18];
                                        *(uint64 *)buffer_1 = 0x3841D381118LL;
                                        *(uint32 *)&buffer_1[8] = 2500;
                                        wide_4 = wide_1;
                                        value_4 = 5;
                                        value_5 = 0;
                                        wide_2 = *model_hash;
                                        *(uint64 *)&((int128 *)&dive_state)[value_2 + 19] = ped_2;
                                        DWORD2(((int128 *)&dive_state)[value_2 + 19]) = 0;
                                        wide_5 = wide_2;
                                        value_6 = 0;
                                        value_7 = 1435859023;
                                        call_native_no_result_buffer(NATIVE_APPLY_DAMAGE_TO_PED, &wide_4, 8);
                                        call_native_int(NATIVE_REQUEST_RAGDOLL_FOR_PED, tracked_entity_slot, 3, buffer_1, 0, 0);
                                        write_log_line("dive: swept somebody at %d cm/s", (int)(float)(100.0 * *(float *)&dive_speed));
                                    }
                                }
                            }
                        }
                    }
                }
            }
            result = buffer_2[0];
        }
    }
    for (j = 0; j != 12; j += 2) {
        if (*(uint64 *)&((int128 *)&dive_state)[j + 19]) {
            result = get_entity_from_handle(&((int128 *)&dive_state)[j + 18]);
            if (result == *(uint64 *)&((int128 *)&dive_state)[j + 19]) {
                result = DWORD2(((int128 *)&dive_state)[j + 19]);
                DWORD2(((int128 *)&dive_state)[j + 19]) = result + 1;
                if ((int)result <= 29) {
                    result =
                        call_native_int(NATIVE_SET_ENTITY_NO_COLLISION_ENTITY, model_hash, 5, *(uint64 *)&((int128 *)&dive_state)[j + 18],
                                        *((uint64 *)&((int128 *)&dive_state)[j + 18] + 1), 1);
                    if (SDWORD2(((int128 *)&dive_state)[j + 19]) <= 5) {
                        result = call_native_int(NATIVE_IS_PED_RAGDOLL, &((int128 *)&dive_state)[j + 18], 2, 0, 0, 0);
                        if ((result & 1) != 0) {
                            vector_1 = (Vec128)0x3F000000u;
                            vector_2.m128_i32[0] = 1065353216;
                            vector_2.m128_i32[1] = 1065353216;
                            vector_2.m128_i32[2] = 1065353216;
                            vector_2.m128_i32[3] = 1065353216;
                            vector_1.m128_f32[0] = 0.5 * *(float *)&dive_speed;
                            *(uint128 *)buffer_1 = ((int128 *)&dive_state)[j + 18];
                            *(uint64 *)&buffer_1[16] = 3;
                            *(Vec256 *)&buffer_1[56] = block_244a20;
                            *(uint128 *)&buffer_1[88] = 0u;
                            vector_3 = v_shufps(vector_1, (Vec128)(*(int128 *)0x241B90LL), 224);
                            vector_4 = vector_2;
                            vector_4.m128_f32[2] = 0.5 * *(float *)&dive_speed;
                            *(Vec128 *)&buffer_1[24] = v_mulps(vector_3, v_blendps(vector_4, (Vec128)dive_direction, 3));
                            *(uint128 *)&buffer_1[40] = movement_block_241500;
                            result = call_native_no_result_buffer(NATIVE_APPLY_FORCE_TO_ENTITY, buffer_1, 13);
                        }
                    }
                }
            }
        }
    }
    return result;
}

extern Vec256 ymmword_2CDB10;

// Initialises a dive or slide from position and speed and logs it.
int64 start_dive(int64 *remote_player_record, int64 arg_1, float amount_1) {
    uint128 wide_1;
    int vehicle_ped_is;
    int128 wide_2;
    int64 text_3;
    char *text;
    const char *text_2;

    diving_ped = *remote_player_record;
    movement_long_2f4218 = remote_player_record[1];
    dive_height_above_start = LOW32(amount_1);
    *(float *)&dive_ground_height = AT(float, arg_1, 8) - amount_1;
    dive_height_correction = 0;
    *((uint64 *)&dive_direction + 1) = *(uint64 *)arg_1;
    dive_current_height = AT(uint32, arg_1, 8);
    text_3 = 0x3F80000000000000LL;
    get_player_facing_direction(&text_3);
    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    dive_heading = AS(Vec128, atan2_approx(AS(vec_f4, (Vec128)((uint32)text_3 ^ wide_1)), AS(vec_f4, (Vec128)HIGH32(text_3)))).m128_u32[0];
    vehicle_ped_is = get_vehicle_ped_is_in((int128 *)remote_player_record);
    if (vehicle_ped_is != dive_weapon_hash && (uint32)try_lock_spinlock(&int_2cdb5c)) {
        *(uint64 *)&wide_2 = 3184315597LL;
        *((uint64 *)&wide_2 + 1) = 3184315597LL;
        movement_block_2cdaf0 = movement_block_241df0;
        movement_block_2cdb00 = movement_block_242380;
        *(uint128 *)ymmword_2CDB10.m256_f32 = 0u;
        *(uint128 *)&ymmword_2CDB10.m256_f32[4] = 0u;
        dive_start_rotation = movement_block_2416f0;
        movement_block_2cdb40 = wide_2;
        int_2cdb5c = 0;
        dive_start_move_speed = 0;
    }
    text = "Payne";
    text_2 = "slide";
    dive_start_lean_value = v_cmpltss((Vec128)0x3E99999Au, (Vec128)(uint32)dive_start_move_speed).m128_u32[0] & 0x3F800000;
    dive_weapon_hash = vehicle_ped_is;
    dive_lean_offset = 0;
    dive_last_shot_at = 0;
    dive_aim_rotation_weight = 0;
    if (!is_dive_second_mode)
        text = "shootdodge";
    if ((uint32)dive_state != 5)
        text_2 = text;
    return write_log_line("dive: %s, speed %d cm/s, way %d %d, stands %d mm above the ground", text_2,
                          (uint32)(int)(float)(100.0 * *(float *)&dive_speed), (uint32)(int)(float)(100.0 * *(float *)&dive_direction),
                          (uint32)(int)(float)(100.0 * *((float *)&dive_direction + 1)),
                          (uint32)(int)(float)(*(float *)&dive_ground_height * 1000.0));
}

// Asks a native whether one meter is active.
int64 is_focus_meter_active(int64 model_hash, int arg_1) {
    return call_native_int(NATIVE_IS_SPECIAL_ABILITY_ACTIVE, (int128 *)model_hash, 3, arg_1, 0, 0) & 1;
}

// ============================================================================
//  Dive Animation
// ============================================================================

// Smooths the arm offsets used while diving.
int64 update_dive_arm_offsets(int64 model_hash, int arg_1) {
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8;
    double smoothstep_dive_2;
    int64 value_1, result;
    float model_hash_2[3];
    float buffer_1[7];
    float buffer_2[3];
    uint32 buffer_3[2];
    float buffer_4[3];

    amount_1 = 0.0;
    if ((uint32)dive_state)
        amount_2 = 0.97000003 - *(float *)&dive_animation_phase;
    else
        amount_2 = 0.0;
    if ((int)dive_state < 4 && (uint32)dive_state != 0) {
        amount_8 = amount_2;
        smoothstep_dive_2 = ((float (*)())smoothstep_dive)(*((float *)&dive_animation_phase + 1) / 1.4, 0.0);
        amount_1 = *(float *)&smoothstep_dive_2 * 0.80000001;
        amount_2 = amount_8;
    }
    amount_3 = (float)(amount_2 * 0.44999999) + amount_1;
    *(float *)buffer_3 = amount_3;
    *(float *)&buffer_3[1] = amount_2 * -0.62;
    if (arg_1) {
        if (amount_3 > 0.050000001) {
            amount_8 = amount_3;
            get_camera_position_rotation(buffer_4, buffer_2);
            amount_4 = *(float *)&dive_aim_offsets;
            value_1 = 0;
            amount_5 = amount_8 + 0.30000001;
            while (value_1 != 3) {
                amount_6 = buffer_2[value_1];
                amount_7 = (float)(amount_6 * amount_4) + buffer_4[value_1];
                buffer_4[value_1] = amount_7;
                model_hash_2[value_1++] = amount_7 - (float)(amount_5 * amount_6);
            }
            if ((uint32)cast_ray((int)buffer_4, (int)model_hash_2, 19, model_hash, (int)buffer_1, 0))
                buffer_3[0] = maxf((float)((float)((float)(buffer_4[2] - buffer_1[2]) * buffer_2[2]) +
                                           (float)((float)((float)(buffer_4[0] - buffer_1[0]) * buffer_2[0]) +
                                                   (float)((float)(buffer_4[1] - buffer_1[1]) * buffer_2[1]))) +
                                       -0.30000001,
                                   0.0);
        }
    }
    for (result = 0; result != 2; ++result)
        *((float *)&dive_state + result + 38) = (float)((float)(*(float *)&buffer_3[result] - *((float *)&dive_state + result + 38)) *
                                                        movement_data_244430[is_frame_rate_high == 0]) +
                                                *((float *)&dive_state + result + 38);
    return result;
}

// Advances timing and pose values for the current dive phase.
void update_dive_animation_phase(vec_f4 vector_1_in, float amount_1, float amount_2, float amount_3) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11;
    float amount_4, amount_5, amount_6, amount_7, amount_8;

    vector_2.m128_i32[0] = vector_1.m128_i32[0];
    vector_2.m128_i32[1] = vector_1.m128_i32[0];
    vector_2.m128_i32[2] = vector_1.m128_i32[0];
    vector_2.m128_i32[3] = vector_1.m128_i32[0];
    vector_3 = v_addps(vector_2, (Vec128) * ((uint64 *)&dive_state + 1));
    vector_5.m128_i32[0] = vector_3.m128_i32[1];
    *(uint64 *)((char *)vector_5.m128_u64 + 4) = JOIN64(vector_3.m128_u32[3], vector_3.m128_u32[1]);
    vector_5.m128_i32[3] = vector_3.m128_i32[3];
    vector_4 = vector_5;
    vector_4.m128_f32[0] = vector_3.m128_f32[1] / 0.090000004;
    *((uint64 *)&dive_state + 1) = vector_3.m128_u64[0];
    LOW32(dive_blend_weights) = smoothstep_dive(AS(vec_f4, vector_4));
    switch ((uint32)dive_state) {
    case 3:
        vector_10 = vector_1;
        vector_11 = (Vec128)0x3F800000u;
        dive_speed = maxf(
            *(float *)&dive_speed -
                (float)(vector_1.m128_f32[0] * (float)((float)(*(float *)&dive_entry_speed * *(float *)&dive_entry_speed) /
                                                       (float)((float)((float)(*(float *)&dive_entry_speed * 0.050000001) + 0.80000001) +
                                                               (float)((float)(*(float *)&dive_entry_speed * 0.050000001) + 0.80000001)))),
            0.0);
        vector_10.m128_f32[0] = vector_1.m128_f32[0] * 12.0;
        vector_11.m128_i32[0] = minf(1.0, vector_1.m128_f32[0] * 12.0);
        *((float *)&dive_progress_values + 3) =
            (float)(vector_1.m128_f32[0] * *(float *)&dive_speed) + *((float *)&dive_progress_values + 3);
        *(float *)&dive_animation_phase = amount_1;
        *((float *)&dive_animation_phase + 1) = (float)((float)((float)(amount_3 + 1.5707999) - *((float *)&dive_animation_phase + 1)) *
                                                        v_andnps(v_cmpltss(vector_10, (Vec128)0), vector_11).m128_f32[0]) +
                                                *((float *)&dive_animation_phase + 1);
        break;
    case 2:
        *((float *)&dive_progress_values + 3) =
            (float)(vector_1.m128_f32[0] * *(float *)&dive_speed) + *((float *)&dive_progress_values + 3);
        *(float *)&dive_animation_phase = (float)((float)(*(float *)&dive_progress_values * vector_1.m128_f32[0]) -
                                                  (float)((float)(vector_1.m128_f32[0] * 4.9050002) * vector_1.m128_f32[0])) +
                                          *(float *)&dive_animation_phase;
        amount_7 = *(float *)&dive_animation_phase;
        *(float *)&dive_progress_values = (float)(vector_1.m128_f32[0] * -9.8100004) + *(float *)&dive_progress_values;
        amount_5 = *(float *)&dive_progress_values;
        amount_6 = *((float *)&dive_previous_phase + 1);
        amount_8 = (float)(amount_3 + 1.5707999) - *((float *)&dive_previous_phase + 1);
        vector_9 = vector_3;
        vector_9.m128_f32[0] = (float)(vector_3.m128_f32[0] + 0.039999999) / 0.30000001;
        *((float *)&dive_animation_phase + 1) = (float)(smoothstep_dive(AS(vec_f4, vector_9)) * amount_8) + amount_6;
        if (amount_5 < 0.0 && (float)(amount_1 - amount_2) >= amount_7) {
            *(float *)&dive_animation_phase = amount_1;
            LOW32(dive_progress_values) = 0;
            set_dive_state(3);
        }
        break;
    case 1:
        vector_6 = vector_1;
        dive_speed = minf(*((float *)&dive_progress_values + 1),
                          (float)(vector_1.m128_f32[0] *
                                  maxf((float)((float)(*((float *)&dive_progress_values + 1) * *((float *)&dive_progress_values + 1)) -
                                               (float)(*(float *)&dive_entry_speed * *(float *)&dive_entry_speed)) /
                                           1.1,
                                       4.0)) +
                              *(float *)&dive_speed);
        vector_6.m128_f32[0] = (float)(*(float *)&dive_speed * vector_1.m128_f32[0]) + *((float *)&dive_progress_values + 3);
        vector_7 = vector_6;
        vector_7.m128_f32[0] = vector_6.m128_f32[0] / 0.55000001;
        *((float *)&dive_progress_values + 3) = vector_6.m128_f32[0];
        vector_8 = (Vec128)0x3F800000u;
        vector_8.m128_i32[0] = minf(1.0, vector_6.m128_f32[0] / 0.55000001);
        vector_7.m128_f32[0] = v_andnps(v_cmpltss(vector_7, (Vec128)0), vector_8).m128_f32[0];
        amount_4 = (float)((float)((float)(vector_7.m128_f32[0] * 4.0) * (float)(1.0 - vector_7.m128_f32[0])) * -0.079999998) + 0.97000003;
        LOW32(dive_animation_phase) =
            sqrtf((float)(amount_4 * amount_4) +
                  (float)((float)((float)(vector_7.m128_f32[0] * vector_7.m128_f32[0]) * 0.55000001) * -0.55000001));
        *((float *)&dive_animation_phase + 1) = vector_7.m128_f32[0] * (float)(vector_7.m128_f32[0] * 0.63999999);
        if (vector_7.m128_f32[0] >= 1.0) {
            LOW32(dive_progress_values) = DWORD2(dive_progress_values);
            set_dive_state(2);
        }
        break;
    }
}

// Fills the parameters and calls the play animation task.
int64 play_dive_animation(int128 *pointer_1, int arg_1, int arg_2, float amount_1) {
    int128 wide_1, wide_2;
    float amount_2;
    void *pointer_2;

    wide_1 = *pointer_1;
    amount_2 = amount_1;
    wide_2 = wide_1;
    pointer_2 = &movement_data_2f4870;
    memset((Vec256 *)&movement_data_2f4870, 0, 0x98u);
    movement_int_2f4878 = arg_1;
    movement_int_2f487c = arg_2;
    movement_int_2f4880 = LOW32(amount_1);
    movement_long_2f4884 = 0x3F8000003FA66666LL;
    movement_int_2f488c = 0;
    movement_int_2f48c0 = 1048576000;
    movement_long_2f4890 = 0x3E8000003CA3D70ALL;
    movement_int_2f4898 = -1;
    movement_long_2f48a8 = 2;
    movement_long_2f48b0 = 1;
    return call_native_no_result_buffer(NATIVE_PLAY_ENTITY_SCRIPTED_ANIM, &wide_2, 3);
}

// Stores a weight, a value and the start frame.
int64 set_dive_blend_value(int arg_1, float amount_1) {
    int64 result;
    int value_1;

    result = 0;
    value_1 = 0;
    if (arg_1)
        value_1 = 1058642330;
    dive_blend_value = value_1;
    movement_int_2f42d8 = LOW32(amount_1);
    if (arg_1)
        result = (uint32)menu_frame_counter;
    dive_blend_set_at = result;
    return result;
}

// Computes the body pose values for the dive from its direction.
int64 pose_body_during_dive(int64 entity, float amount_1) {
    int current_dive_state, value_4, value_6, value_7;
    int64 value_1;
    double sine_wrapped_2, sine_wrapped_3;
    float cos_approx_2, amount_2, smoothstep_dive_2, amount_3, amount_4, amount_5, cos_approx_3, cos_approx_4, amount_6, cos_approx_5;
    uint32 value_2, value_3;
    int64 result;
    int128 wide_1, current_dive_direction, sine_wrapped_4, wide_2, wide_3, current_dive_direction_2;
    uint64 value_5;
    uint128 buffer_1[9];
    double buffer_2[3];

    amount_6 = amount_1;
    current_dive_state = dive_state;
    value_1 = (int)dive_state < 5;
    LOW32(buffer_2[0]) = dive_heading;
    cos_approx_5 = ((float (*)())cos_approx)(*(float *)&dive_heading);
    sine_wrapped_2 = AS(double, ((Vec128 (*)())sine_wrapped)(AS(Vec128, *(float *)buffer_2)));
    current_dive_direction_2 = (uint32)dive_direction;
    wide_2 = DWORD1(dive_direction);
    cos_approx_2 = (float)(*((float *)&dive_direction + 1) * cos_approx_5) - (float)(*(float *)&dive_direction * *(float *)&sine_wrapped_2);
    amount_2 = (float)(*(float *)&dive_direction * cos_approx_5) + (float)(*(float *)&sine_wrapped_2 * *((float *)&dive_direction + 1));
    if (current_dive_state == 2) {
        *(float *)buffer_2 =
            (float)(*(float *)&dive_direction * cos_approx_5) + (float)(*(float *)&sine_wrapped_2 * *((float *)&dive_direction + 1));
        cos_approx_5 =
            (float)(*((float *)&dive_direction + 1) * cos_approx_5) - (float)(*(float *)&dive_direction * *(float *)&sine_wrapped_2);
        if (*(float *)&dive_progress_values >= 0.0 ||
            (smoothstep_dive_2 = ((float (*)())smoothstep_dive)(
                 AS(Vec128, (float)((float)(0.62 - *(float *)&dive_animation_phase) - *(float *)&dive_height_correction) / 0.40000001)),
             smoothstep_dive_2 <= 0.0)) {
            value_2 = 0;
            smoothstep_dive_2 =
                (float)(((float (*)())smoothstep_dive)(AS(Vec128, *((float *)&dive_state + 2) / 0.22)) * 0.64999998) + 0.34999999;
            value_7 = 3;
        } else {
            value_2 = 3;
            value_7 = 6;
        }
        value_3 = value_7;
        cos_approx_2 = cos_approx_5;
        amount_2 = *(float *)buffer_2;
        goto LABEL_12;
    }
    if (current_dive_state == 1) {
        cos_approx_5 =
            (float)(*((float *)&dive_direction + 1) * cos_approx_5) - (float)(*(float *)&dive_direction * *(float *)&sine_wrapped_2);
        *(float *)buffer_2 = amount_2;
        smoothstep_dive_2 =
            ((float (*)())smoothstep_dive)(AS(Vec128, (float)((float)(*((float *)&dive_progress_values + 3) / 0.55000001) * 1.2) + -0.5)) *
            0.34999999;
        cos_approx_2 = cos_approx_5;
        value_2 = 0;
        value_6 = 3;
    LABEL_4:
        value_3 = value_6;
        goto LABEL_12;
    }
    if (current_dive_state >= 5) {
        value_2 = 10;
        if (current_dive_state == 7) {
            cos_approx_5 =
                (float)(*((float *)&dive_direction + 1) * cos_approx_5) - (float)(*(float *)&dive_direction * *(float *)&sine_wrapped_2);
            *(float *)buffer_2 = amount_2;
            smoothstep_dive_2 =
                ((float (*)())smoothstep_dive)(AS(Vec128, (float)((float)(*((float *)&dive_state + 2) / 0.34) + -0.1) * 1.8));
            value_6 = 11;
            goto LABEL_4;
        }
        smoothstep_dive_2 = 0.0;
        if (current_dive_state == 5) {
            cos_approx_5 = cos_approx_2;
            *(float *)buffer_2 = amount_2;
            smoothstep_dive_2 =
                ((float (*)())smoothstep_dive)(AS(Vec128, (float)(*((float *)&dive_state + 2) + -0.059999999) / 0.17999999));
            value_3 = 10;
            value_2 = 9;
        } else {
            value_3 = 10;
        }
    } else {
        smoothstep_dive_2 = 1.0;
        value_3 = 6;
        value_2 = 6;
    }
LABEL_12:
    ((char (*)())blend_dive_pose)(buffer_1, value_2, value_3, value_1, SDWORD1(dive_state), smoothstep_dive_2, cos_approx_2, amount_2);
    result = ((int64 (*)())try_lock_spinlock)(&int_2cdb5c);
    if ((uint32)result) {
        LOW32(wide_1) = 0x80000000;
        DWORD1(wide_1) = 0x80000000;
        DWORD2(wide_1) = 0x80000000;
        HIGH32(wide_1) = 0x80000000;
        wide_3 = wide_1;
        copy_memory(&movement_data_2cda10, buffer_1, 0x90u);
        cos_approx_5 = 0.5 * *(float *)&dive_heading;
        *(float *)buffer_2 = 0.5 * *((float *)&dive_animation_phase + 1);
        sine_wrapped_3 = AS(double, ((Vec128 (*)())sine_wrapped)(AS(Vec128, 0.5 * *((float *)&dive_animation_phase + 1))));
        if (current_dive_state < 5) {
            value_4 = wide_3;
            LOW32(amount_3) = DWORD1(dive_direction) ^ wide_3;
        } else {
            amount_3 = *(float *)&wide_2;
            value_4 = wide_3;
        }
        if (current_dive_state < 5)
            amount_4 = *(float *)&dive_direction;
        else
            LOW32(amount_4) = value_4 ^ current_dive_direction_2;
        amount_5 = *(float *)&sine_wrapped_3 * amount_4;
        *(float *)&value_5 = *(float *)&sine_wrapped_3 * amount_3;
        *((float *)&value_5 + 1) = amount_5;
        current_dive_direction_2 = value_5;
        cos_approx_3 = ((float (*)())cos_approx)(*(float *)buffer_2);
        *(uint64 *)&current_dive_direction = current_dive_direction_2;
        *((float *)&current_dive_direction + 3) = cos_approx_3;
        DWORD2(current_dive_direction) = 0;
        *(uint128 *)buffer_2 = current_dive_direction;
        sine_wrapped_4 = LOW32(cos_approx_5);
        *(double *)&sine_wrapped_4 = AS(double, ((Vec128 (*)())sine_wrapped)(AS(Vec128, cos_approx_5)));
        current_dive_direction_2 = sine_wrapped_4;
        cos_approx_4 = ((float (*)())cos_approx)(cos_approx_5);
        LOW32(sine_wrapped_4) = current_dive_direction_2;
        *((float *)&sine_wrapped_4 + 1) = cos_approx_4;
        *((double *)&sine_wrapped_4 + 1) = buffer_2[1];
        *(double *)&sine_wrapped_4 =
            AS(double, ((double (*)())multiply_quaternions)(AS(Vec128, buffer_2[0]),
                                                            *(double *)v_movlhps((Vec128)0, (Vec128)(uint64)sine_wrapped_4).m128_u64));
        block_2cda00 = sine_wrapped_4;
        dive_pose_blend = LOW32(amount_6);
        int_2cd9e4 = dive_start_lean_value;
        *(float *)&movement_int_2cd9e8 =
            (float)(*(float *)&dive_height_above_start + *(float *)&dive_animation_phase) - *(float *)&dive_current_height;
        *(float *)&int_2cd9ec = (float)((float)(*(float *)&dive_height_above_start - *(float *)&dive_height_correction) + 0.07) -
                                *(float *)&dive_current_height;
        dive_pose_entity_matrix = entity + 64;
        int_2cd9d0 = menu_frame_counter;
        dive_target_position = movement_block_2f42b0;
        int_2cdae0 = dive_lean_offset;
        int_2cdb5c = 0;
        result = get_ped_skeleton((uint8 *)entity);
        dive_pose_skeleton = result;
    }
    return result;
}

// Blends two pose tables into bone rotations.
char blend_dive_pose(uint128 *pointer_1, uint32 arg_1, uint32 arg_2, int arg_3, int arg_4, float amount_1, float amount_2, float amount_3) {
    int64 value_1, value_2, value_4, value_5;
    float amount_4, amount_5, amount_6, amount_7, amount_8;
    int64 value_3;
    uint64 i;
    char *text_1;
    char *text_2;
    uint128 *pointer_2;

    pointer_1[7] = 0u;
    pointer_1[8] = 0u;
    pointer_1[6] = 0u;
    pointer_1[7] = 0u;
    pointer_1[4] = 0u;
    pointer_1[5] = 0u;
    pointer_1[2] = 0u;
    pointer_1[3] = 0u;
    *pointer_1 = 0u;
    pointer_1[1] = 0u;
    value_1 = 0;
    value_2 = arg_2;
    text_1 = (char *)&movement_data_27d060 + 36 * arg_1;
    text_2 = (char *)&movement_data_27d060 + 36 * value_2;
    while (value_1 != 2LL * (arg_3 != 0) + 1) {
        amount_4 = 1.0;
        if (arg_3) {
            amount_4 = amount_3 * amount_3;
            if (value_1 != 1) {
                amount_4 = amount_2 * amount_2;
                if (amount_2 > 0.0 == (value_1 != 0))
                    amount_4 = 0.0;
            }
        }
        pointer_2 = pointer_1;
        value_2 = arg_4 != 0;
        value_3 = amount_3 < 0.0;
        if (value_1 != 1)
            LOW8(value_3) = arg_4 != 0;
        if (!arg_3)
            LOW8(value_3) = arg_4 != 0;
        for (i = 0; i != 12; ++i) {
            value_4 = 0;
            value_2 = (uint8)value_3 & (i >= 2);
            value_5 = value_2 ^ (uint32)i;
            while (value_4 != 3) {
                value_2 = 0;
                amount_5 = (float)((float)(1.0 - amount_1) * (float)text_1[3 * value_5 + value_4]) +
                           (float)((float)text_2[3 * value_5 + value_4] * amount_1);
                if (i > 7) {
                    if (value_3) {
                        LOW8(value_2) = value_4 == 0;
                        amount_7 = movement_data_2428d0[value_2];
                    } else {
                        amount_7 = 0.0099999998;
                    }
                    amount_8 = amount_7 * amount_5;
                } else {
                    if (value_3) {
                        LOW8(value_2) = value_4 != 2;
                        amount_6 = movement_data_244148[value_2];
                    } else {
                        amount_6 = 0.0087265996;
                    }
                    amount_8 =
                        (float)(amount_6 * amount_5) *
                        (float)((float)((float)((float)(amount_6 * amount_5) * (float)(amount_6 * amount_5)) *
                                        (float)((float)((float)(amount_6 * amount_5) * (float)((float)(amount_6 * amount_5) * 0.13330001)) +
                                                0.33329999)) +
                                1.0);
                }
                *((float *)pointer_2 + value_4) = (float)(amount_4 * amount_8) + *((float *)pointer_2 + value_4);
                ++value_4;
            }
            pointer_2 = (uint128 *)((char *)pointer_2 + 12);
        }
        ++value_1;
        text_1 += 36;
        text_2 += 36;
    }
    return value_2;
}

// ============================================================================
//  Dodging And Launching
// ============================================================================

// Sets an entity's facing and velocity from the given direction.
int64 launch_entity_with_velocity(int128 *pointer_1, vec_f4 vector_1_in, vec_f4 vector_2_in, vec_f4 vector_3_in, float amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    int128 wide_1, wide_2, wide_3;
    Vec128 vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11;
    float amount_2;
    uint8 buffer_1[32];

    vector_9 = vector_2;
    vector_10 = vector_1;
    vector_8 = vector_3;
    wide_1 = *pointer_1;
    amount_2 = amount_1;
    vector_2.m128_f32[0] = (float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) + (float)(vector_2.m128_f32[0] * vector_2.m128_f32[0]);
    vector_4 = vector_2;
    wide_2 = wide_1;
    wide_3 = 0u;
    vector_4.m128_f32[0] = sqrtf(vector_2.m128_f32[0]) + 0.0099999998;
    vector_11 = vector_4;
    call_native_guarded(NATIVE_ACTIVATE_PHYSICS, &wide_2, 2u, buffer_1);
    vector_5 = vector_10;
    vector_6.m128_i32[0] = vector_11.m128_i32[0];
    vector_6.m128_i32[1] = vector_11.m128_i32[0];
    vector_6.m128_i32[2] = vector_11.m128_i32[0];
    vector_6.m128_i32[3] = vector_11.m128_i32[0];
    vector_5.m128_i32[1] = vector_9.m128_i32[0];
    vector_7 = v_divps(vector_5, vector_6);
    vector_6.m128_i32[0] = vector_8.m128_i32[0];
    vector_6.m128_i32[1] = vector_8.m128_i32[0];
    vector_6.m128_i32[2] = vector_8.m128_i32[0];
    vector_6.m128_i32[3] = vector_8.m128_i32[0];
    *(uint64 *)&wide_3 = v_mulps(vector_6, vector_7).m128_u64[0];
    *((uint64 *)&wide_3 + 1) = LOW32(amount_2);
    return call_native_guarded(NATIVE_SET_ENTITY_VELOCITY, &wide_2, 4u, buffer_1);
}

// Detects an incoming attack and plays a dodge. Careful: this C does not know where the original gets r8, r9,
// rcx, rdx from; the ELF uses the exact code.
int64 update_auto_dodge(int64 arg_1, float *pointer_1, int arg_2) {
    int64 entity, ped_2, motion_node_data, entity_2, value_11, value_12, value_13, value_14, value_15, result, motion_node_data_2,
        motion_node_data_3, entity_3, motion_node_data_4;
    int64 motion_node_data_5, text_2, value_23, entity_4, value_26, value_27, value_28;
    bool value_1, value_2, value_5, is_ped_free_to_act_2, value_10, value_31, value_32;
    uint32 vehicle_seat_occupant, value_7, atan2, value_17, value_19;
    uint64 ped;
    int value_3, value_4, value_8, value_9, insert_clip, value_16, current_auto_dodge_count, value_20, value_21, value_22, value_24,
        current_is_frame_rate_high, value_25, value_30;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8;
    char value_6, value_18;
    Vec256 vector_1;
    int128 tracked_entity_slot;
    int value_29;
    uint32 *pointer_2;
    const char *text;
    float *pointer_3;
    float entity_position[2];
    int128 *model_hash;
    float *pointer_4;

    // Never set in the original either: leftovers of the registers.
    value_12 = 0;
    value_13 = 0;
    value_14 = 0;
    value_15 = 0;
    pointer_4 = pointer_1;
    model_hash = (int128 *)arg_1;
    entity = get_entity_from_handle((uint64 *)arg_1);
    value_1 = arg_2 == 0;
    entity_4 = entity;
    value_2 = 0;
    value_24 = 2;
    vehicle_seat_occupant = 0;
    current_is_frame_rate_high = is_frame_rate_high;
    if (!value_1 && entity != 0)
        value_2 = (game_blocking_state_flags & 0x28) == 0;
    amount_6 = 0.0;
    amount_8 = 4.8400002;
    value_26 = 0;
    value_27 = 0;
    value_29 = 0;
    value_30 = 0;
    value_23 = 0;
    value_28 = 0;
    amount_7 = 0.0;
    while (vehicle_seat_occupant < 0x258 && value_2) {
        ped = get_ped_by_pool_index(vehicle_seat_occupant);
        memset(&vector_1, 0, sizeof(vector_1));
        if (ped) {
            ped_2 = ped;
            if (ped != entity_4 && AT(uint8, ped, 48) == 3 && get_squared_distance_to_entity(ped, pointer_4, entity_position) <= 20.25) {
                if ((uint32)is_ped_safe_to_use(ped_2)) {
                    if (!(uint32)is_entity_owned_by_online(ped_2)) {
                        motion_node_data = get_motion_node_data(ped_2);
                        if (motion_node_data) {
                            value_3 = AT(uint32, motion_node_data, 120);
                            if ((value_3 & 0x4000008) != 0 ||
                                (value_4 = 0, (value_3 & 0x3000050) == 0) && AT(uint16, motion_node_data, 112))
                                value_4 = ((value_3 & 0x4000020) == 0) + 1;
                            value_5 = (value_3 & 0x4000020) == 0x4000000;
                            if (value_4) {
                                value_32 = value_5;
                                value_25 = value_4;
                                value_31 = movement_data_2c9050 != 0;
                                motion_node_data_5 = motion_node_data;
                                if ((uint32)get_entity_handle_limited(ped_2, &tracked_entity_slot, &value_24)) {
                                    if ((call_native_int(NATIVE_IS_PED_HUMAN, &tracked_entity_slot, 2, 0, 0, 0) & 1) != 0) {
                                        call_native_with_result(NATIVE_GET_MELEE_TARGET_FOR_PED, &tracked_entity_slot, 2,
                                                                (char *)&vector_1);
                                        entity_2 = get_entity_from_handle(&vector_1);
                                        if (entity_2 == entity_4) {
                                            if ((!value_32 || !value_31) && value_25 != 2 ||
                                                (amount_1 = entity_position[1] - pointer_4[1], amount_2 = entity_position[0] - *pointer_4,
                                                 amount_8 <= (float)((float)(amount_2 * amount_2) + (float)(amount_1 * amount_1)))) {
                                                value_30 = 1;
                                            } else {
                                                amount_3 = (float)(amount_5 - pointer_4[2]) * (float)(amount_5 - pointer_4[2]);
                                                value_30 = 1;
                                                if (amount_3 < 0.36000001) {
                                                    value_29 = value_32 && value_31;
                                                    value_26 = *((uint64 *)&tracked_entity_slot + 1);
                                                    value_27 = tracked_entity_slot;
                                                    value_30 = 1;
                                                    amount_8 = (float)(amount_2 * amount_2) + (float)(amount_1 * amount_1);
                                                    amount_6 = amount_1;
                                                    amount_7 = amount_2;
                                                    value_28 = ped_2;
                                                    value_23 = motion_node_data_5;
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
        ++vehicle_seat_occupant;
    }
    *(uint64 *)&vector_1.m256_f32[2] = value_26;
    *(uint64 *)vector_1.m256_f32 = value_27;
    if (value_28)
        is_ped_free_to_act_2 = (uint32)is_ped_free_to_act(model_hash, value_29) == 0;
    else
        is_ped_free_to_act_2 = 1;
    value_6 = current_is_frame_rate_high != 0;
    value_7 = 10 << (current_is_frame_rate_high != 0);
    if (value_30) {
        movement_int_2f1b28 = menu_frame_counter;
        value_8 = 1;
    LABEL_32:
        int_2f1b34 = value_8;
        goto LABEL_33;
    }
    value_8 = 0;
    if (menu_frame_counter - movement_int_2f1b28 >= value_7)
        goto LABEL_32;
LABEL_33:
    if (is_ped_free_to_act_2 || (value_9 = auto_dodge_count) != 0 && menu_frame_counter - auto_dodge_started_at < value_7) {
        int_2f1b38 = (uint8)int_2f1b34 & value_2;
    } else {
        auto_dodge_started_at = menu_frame_counter;
        ++auto_dodge_count;
        int_2f1b38 = (uint8)int_2f1b34 & value_2;
        value_10 = 0;
        pointer_2 = (uint32 *)((char *)&data_27b650 + 12 * ((value_9 + 1) % 5u));
        LOW32(pointer_4) = sqrtf(amount_8);
        if ((uint32)get_player_facing_direction(&text_2))
            value_10 = (float)(*(float *)&pointer_4 * 0.5) >
                       (float)((float)(amount_7 * *(float *)&text_2) + (float)(amount_6 * *((float *)&text_2 + 1)));
        value_11 = value_28;
        insert_clip = insert_clip_into_network(&vector_1, value_28, pointer_2);
        if (insert_clip && value_10) {
            *(float *)&atan2 =
                AS(float, ((Vec128 (*)())compute_atan2)(&vector_1, value_11, value_12, value_13, value_14, value_15, amount_7, amount_6,
                                                        *(uint64 *)vector_1.m256_f32, *(uint64 *)&vector_1.m256_f32[2],
                                                        *(uint64 *)&vector_1.m256_f32[4], *(uint64 *)&vector_1.m256_f32[6]));
            call_native_int(NATIVE_SET_ENTITY_HEADING, model_hash, 3, atan2, 0, 0);
        }
        value_16 = 0;
        if (int_2f1ad0 <= 39)
            value_16 = pointer_2[1];
        amount_4 = *(float *)&pointer_4;
        movement_int_2f1b20 = value_16;
        movement_long_2f1b08 = value_27;
        movement_long_2f1b10 = value_26;
        if (value_16) {
            text = "grab";
            ++int_2f1ad0;
            LOW32(value_26) = value_10;
            LOW32(value_27) = auto_dodge_count;
            if (!value_29)
                text = "blow";
            if (value_23)
                value_28 = AT(uint32, value_23, 16);
            else
                value_28 = 0;
            pointer_3 = (float *)*pointer_2;
            value_17 = pointer_2[2];
            pointer_4 = pointer_3;
            value_18 = game_1A66760(value_17, 0, 0);
            write_log_line("auto dodge %u: %s %x %d cm, turn %d, ok %d, %x set %x loaded %d", value_27, text, value_28,
                           (int)(float)(amount_4 * 100.0), value_26, insert_clip, (uint32)pointer_4, value_17, value_18 & 1);
        }
    }
    result = (uint32)menu_frame_counter;
    if (movement_int_2f1b20) {
        if (entity_4) {
            result = (uint32)(menu_frame_counter - auto_dodge_started_at);
            value_19 = (uint32)result >> value_6;
            if ((uint32)result >> value_6) {
                motion_node_data_2 = get_motion_node_data(entity_4);
                motion_node_data_3 = motion_node_data_2;
                result = motion_node_data_2 ? AT(uint32, motion_node_data_2, 16) : 0LL;
                if ((uint32)result == movement_int_2f1b20 || value_19 >= 9) {
                    current_auto_dodge_count = auto_dodge_count;
                    entity_3 = get_entity_from_handle(&movement_long_2f1b08);
                    motion_node_data_4 = get_motion_node_data(entity_3);
                    if (motion_node_data_4)
                        value_20 = AT(uint32, motion_node_data_4, 16);
                    else
                        value_20 = 0;
                    if (motion_node_data_3) {
                        value_21 = AT(uint32, motion_node_data_3, 16);
                        value_22 = AT(uint32, motion_node_data_3, 120);
                    } else {
                        value_21 = 0;
                        value_22 = 0;
                    }
                    result = write_log_line("auto dodge %u: frame %u, attacker in %x, player in %x, types %x", current_auto_dodge_count,
                                            value_19, value_20, value_21, value_22);
                    movement_int_2f1b20 = 0;
                }
            }
        }
    }
    return result;
}

// ============================================================================
//  Speed And Jumping
// ============================================================================

// Manages the super jump fall window and restores it, with a log line.
int64 update_super_jump_fall_guard(uint32 arg_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 result, entity, value_1, value_2, value_3;
    int ped_model_flag_bit, ped_model_flag_bit_2;
    float movement_data_float;
    int128 current_super_jump_guard_ped;
    uint32 value_4;

    result = arg_1 | HIGH32(super_jump_guard_state);
    if (!(arg_1 | HIGH32(super_jump_guard_state)))
        return result;
    entity = get_entity_from_handle(&super_jump_guard_ped);
    result = is_valid_pointer(entity);
    if (!(uint32)result) {
        super_jump_guard_state = 0;
        movement_int_2edf68 = 0;
        return result;
    }
    ped_model_flag_bit = get_ped_model_flag_bit(entity);
    if (ped_model_flag_bit >= 0) {
        if (arg_1 == 0 || ped_model_flag_bit != 0) {
            if (arg_1)
                goto LABEL_14;
            if (!movement_int_2edf68)
                goto LABEL_14;
            movement_int_2edf68 = 0;
            if (!ped_model_flag_bit)
                goto LABEL_14;
        } else {
            movement_int_2edf68 = 1;
        }
        vector_1 = (Vec128)super_jump_guard_ped;
        value_1 = NATIVE_SET_RAGDOLL_BLOCKING_FLAGS;
        if (!arg_1)
            value_1 = NATIVE_CLEAR_RAGDOLL_BLOCKING_FLAGS;
        current_super_jump_guard_ped = super_jump_guard_ped;
        value_2 = 512;
        call_native_no_result_buffer(value_1, &current_super_jump_guard_ped, 3);
    }
LABEL_14:
    result = is_menu_blocking_game_input();
    if ((uint32)result) {
        LOW32(super_jump_guard_state) = 0;
    } else {
        movement_data_float = get_movement_data_float(entity, 0xAu);
        result = latch_fall_window_value(&super_jump_guard_state, arg_1, &value_4, AS(vec_f4, movement_data_float));
        if ((uint32)result) {
            vector_1 = (Vec128)super_jump_guard_ped;
            current_super_jump_guard_ped = super_jump_guard_ped;
            value_2 = 10;
            value_3 = value_4;
            result = call_native_no_result_buffer(NATIVE_SET_PED_DAMAGE_TYPE_MODIFIER, &current_super_jump_guard_ped, 4);
        }
    }
    if (HIGH32(super_jump_guard_state) != arg_1) {
        vector_1.m128_f32[0] = get_movement_data_float(entity, 0xAu);
        ped_model_flag_bit_2 = get_ped_model_flag_bit(entity);
        result = write_log_line("super jump: fall window %d zero %d blocked %d own %d", arg_1,
                                v_cmpeqss(vector_1, (Vec128)0).m128_u8[0] & 1, ped_model_flag_bit_2, movement_int_2edf68);
    }
    HIGH32(super_jump_guard_state) = arg_1;
    return result;
}

extern Vec256 ymmword_2EE004;

// Probably: records the game's top value and overrides it on the player's movement data.
uint64 raise_movement_speed_value(int64 arg_1, uint32 arg_2) {
    uint64 result;
    int64 ped_movement_data;
    float amount_1;

    if (movement_speed_mode == 10) {
        if (movement_speed_option) {
            result = is_valid_pointer(arg_1);
            if ((uint32)result) {
                ped_movement_data = get_ped_movement_data(arg_1);
                result = is_valid_pointer(ped_movement_data);
                if ((uint32)result) {
                    if (arg_1) {
                        if (ped_movement_data) {
                            if (movement_speed_mode == 10) {
                                if (movement_speed_option) {
                                    result = AT(uint64, ped_movement_data, 8) & 0xFFFFFFFFFFFFFFF0LL;
                                    if (result == arg_1) {
                                        amount_1 = AT(float, ped_movement_data, 27936);
                                        if (amount_1 > 0.0 && amount_1 < 100.0 &&
                                            LOW_INT32(ymmword_2EE004.m256_f32[6]) < (int)(float)(amount_1 * 100.0))
                                            LOW32(ymmword_2EE004.m256_f32[6]) = (int)(float)(amount_1 * 100.0);
                                        apply_capped_value_override(&ymmword_2EE004.m256_f32[2], (float *)(ped_movement_data + 27944),
                                                                    arg_2);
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

extern Vec256 ymmword_2EE004;
extern Vec256 ymmword_2EE024;

// Probably: for the player's task of type 0x1B6, overrides one float while remembering the original.
int64 override_move_task_value(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result;
    float amount_1;

    result = arg_1;
    if (arg_1 != 0 && arg_2 != 0 && movement_speed_mode == 10 && movement_speed_option != 0 && LOW32(ymmword_2EE004.m256_f32[5]) != 0 &&
        *(uint64 *)arg_1 == GAME_A62A0F8 && AT(uint64, arg_1, 16) == arg_2 && (AT(uint32, arg_1, 208) & 0x7FF) == 0x1B6 &&
        (!*(uint64 *)&ymmword_2EE024.m256_f32[3] || *(uint64 *)&ymmword_2EE024.m256_f32[3] == arg_1)) {
        amount_1 = AT(float, arg_1, 1020);
        if (!(uint32)arg_3) {
            ++int_2ee044;
            ymmword_2EE024.m256_f32[7] = amount_1;
        }
        if ((LOW16(amount_1) & 0xC10) == 0xC00 &&
            (*(uint64 *)&ymmword_2EE024.m256_f32[3] || LOW_INT32(ymmword_2EE004.m256_f32[5]) < 5 && (uint32)arg_3 == 0)) {
            *(uint64 *)&ymmword_2EE024.m256_f32[3] = result;
            apply_capped_value_override(&ymmword_2EE024.m256_f32[5], (float *)(result + 1532), arg_3);
        }
    }
    return result;
}

extern Vec256 ymmword_2EE024;
extern Vec256 ymmword_2EE004;
extern Vec256 ymmword_2EDFE4;

// Probably: adjusts values and flags of the player's task of type 0x1B5.
char tune_jump_task_values(int64 arg_1, int64 arg_2, int arg_3, int64 arg_4) {
    uint32 current_movement_speed_option;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7;
    int current_movement_speed_option_2, current_movement_speed_mode, value_4, value_5, value_6;
    int32 value_7;
    volatile int32 *value_1;
    volatile int32 *value_2;
    volatile int32 value_3;

    LOW8(current_movement_speed_option) = arg_1 == 0;
    if (arg_1 == 0 || arg_2 == 0)
        return current_movement_speed_option;
    if (*(uint64 *)arg_1 != GAME_A6269C8)
        return current_movement_speed_option;
    if (AT(uint64, arg_1, 16) != arg_2)
        return current_movement_speed_option;
    current_movement_speed_option = AT(uint32, arg_1, 208);
    if ((current_movement_speed_option & 0x7FF) != 0x1B5 || jump_task_address && jump_task_address != arg_1)
        return current_movement_speed_option;
    amount_1 = AT(float, arg_1, 1904);
    current_movement_speed_option = (current_movement_speed_option >> 18) & 0x7F;
    if (ymmword_2EE024.m256_f32[1] == 0.0 ||
        !(uint32)arg_4 && current_movement_speed_option == 1 && !LOW32(ymmword_2EDFE4.m256_f32[5]) && AT(float, arg_1, 1900) == 0.0) {
        amount_2 = ymmword_2EE024.m256_f32[1];
    } else {
        amount_2 = 0.0;
        if (AT(float, arg_1, 1900) == 0.0)
            AT(float, arg_1, 1900) = ymmword_2EE024.m256_f32[1];
        ymmword_2EE024.m256_f32[1] = 0.0;
    }
    value_1 = (volatile int32 *)(arg_1 + 2080);
    value_2 = (volatile int32 *)(arg_1 + 2144);
    if (LOW32(ymmword_2EDFE4.m256_f32[6])) {
        if (!((uint32)arg_4 | LOW32(ymmword_2EDFE4.m256_f32[5])))
            goto LABEL_33;
        atomic_or(value_2, LOW32(ymmword_2EDFE4.m256_f32[6]));
        ymmword_2EDFE4.m256_f32[6] = 0.0;
    }
    if ((uint32)arg_4) {
        current_movement_speed_option = movement_speed_option;
        if (int_2ee048 && movement_speed_option)
            atomic_or(value_2, 0x80u);
        int_2ee048 = 0;
        if (current_movement_speed_option && LOW32(ymmword_2EE004.m256_f32[1]) && AT(uint64, arg_1, 1440) == arg_2) {
            amount_7 = amount_1;
            apply_capped_value_override(ymmword_2EE004.m256_f32, (float *)(arg_1 + 1300), 1);
            amount_1 = amount_7;
        }
        if (LOW32(ymmword_2EDFE4.m256_f32[0]))
            atomic_and(value_1, 0xFFFFFFEF);
        ymmword_2EDFE4.m256_f32[0] = 0.0;
        if (movement_speed_option && amount_1 >= *(float *)&jump_original_value_low && *(float *)&jump_override_value_cap > amount_1)
            AT(uint32, arg_1, 1904) = jump_override_value_cap;
        return current_movement_speed_option;
    }
LABEL_33:
    jump_task_address = arg_1;
    ++HIGH32(jump_override_value_cap);
    if (arg_3 && amount_1 > *(float *)&jump_original_value_low && (float)(amount_1 - *(float *)&jump_original_value_low) < 100.0) {
        current_movement_speed_option_2 = movement_speed_option;
        if (!movement_speed_option || amount_1 > *(float *)&jump_override_value_cap)
            *(float *)&jump_override_value_cap = amount_1;
        AT(uint32, arg_1, 1904) = jump_original_value_low;
        movement_speed_option = current_movement_speed_option_2 + 1;
    }
    LOW32(ymmword_2EDFE4.m256_f32[2]) = current_movement_speed_option;
    value_3 = *value_2;
    LOW32(ymmword_2EDFE4.m256_f32[3]) = *value_2;
    current_movement_speed_mode = movement_speed_mode;
    if (!(movement_speed_mode ^ 0xA | current_movement_speed_option ^ 1)) {
        current_movement_speed_mode = 10;
        current_movement_speed_option = 1;
        if (arg_3) {
            if (movement_speed_option) {
                amount_3 = AT(float, arg_1, 1932);
                value_4 = 9999;
                if (AS_FLOAT(LOW32(amount_3) & 0x7FFFFFFF) <= 180.0)
                    value_4 = (int)(float)(amount_3 * 10.0);
                int_2ee04c = value_4;
                amount_4 = ymmword_2EDFE4.m256_f32[5];
                if (!(LOW32(ymmword_2EDFE4.m256_f32[5]) | value_3 & 0x4000081 ^ 0x4000080) && _interlockedbittestandreset(value_2, 7u))
                    int_2ee048 = 1;
                amount_5 = AT(float, arg_1, 1884);
                amount_6 = AT(float, arg_1, 1900);
                value_5 = (int)(float)(amount_5 * 1000.0);
                if (amount_5 >= 100.0)
                    value_5 = -1;
                if (amount_5 < 0.0)
                    value_5 = -1;
                LOW32(ymmword_2EE004.m256_f32[7]) = value_5;
                if (amount_2 == 0.0) {
                    value_6 = (int)(float)(amount_6 * 1000.0);
                    if (amount_6 >= 100.0)
                        value_6 = -1;
                    if (amount_6 < 0.0)
                        value_6 = -1;
                    LOW32(ymmword_2EE024.m256_f32[0]) = value_6;
                }
                if (amount_4 == 0.0 && LOW_INT32(ymmword_2EDFE4.m256_f32[4]) >= 126 && amount_6 > 0.0 && amount_6 <= 1.0 &&
                    amount_5 <= 1.0 && amount_5 >= amount_6 && (*(uint8 *)value_1 & 0x10) != 0) {
                    ymmword_2EE024.m256_f32[1] = amount_6;
                    AT(uint32, arg_1, 1900) = 0;
                }
                LOW32(ymmword_2EE004.m256_f32[4]) = AT(uint8, arg_1, 1332);
                if (AT(uint64, arg_1, 1440) == arg_2) {
                    apply_capped_value_override(ymmword_2EE004.m256_f32, (float *)(arg_1 + 1300), 0);
                    current_movement_speed_mode = movement_speed_mode;
                    current_movement_speed_option = LOW32(ymmword_2EDFE4.m256_f32[2]);
                }
            }
        }
    }
    LOW8(current_movement_speed_option) = (current_movement_speed_mode ^ 0xA | current_movement_speed_option ^ 1) == 0;
    if ((uint8)current_movement_speed_option && LOW_INT32(ymmword_2EDFE4.m256_f32[4]) > 500 ||
        arg_3 && current_movement_speed_mode >= 7 && movement_speed_option) {
        if (((LOW32(ymmword_2EDFE4.m256_f32[5]) == 0) & (uint8)current_movement_speed_option) == 1 &&
            (BYTE2(ymmword_2EDFE4.m256_f32[3]) & 0x1C) != 0) {
            value_7 = atomic_and(value_2, 0xFFE3FFFF);
            LOW32(ymmword_2EDFE4.m256_f32[6]) |= value_7 & 0x1C0000;
            LOW32(ymmword_2EDFE4.m256_f32[7]) |= LOW32(ymmword_2EDFE4.m256_f32[6]);
        }
        current_movement_speed_option = *value_1;
        if ((*value_1 & 0x10) == 0 && !_interlockedbittestandset(value_1, 4u))
            LOW32(ymmword_2EDFE4.m256_f32[0]) = 1;
        ++LOW32(ymmword_2EDFE4.m256_f32[1]);
    }
    return current_movement_speed_option;
}

// Adds horizontal velocity toward a stored direction up to a target speed.
int64 accelerate_along_wish_direction(float *pointer_1, float amount_1) {
    int64 result;
    float amount_2, amount_3, amount_4;

    result = 0;
    if (amount_1 > 0.0) {
        amount_2 = pointer_1[1];
        amount_3 = (float)(*pointer_1 * *(float *)&int_2ee068) + (float)(amount_2 * *(float *)&int_2ee06c);
        if (amount_3 >= -0.25 && amount_1 > amount_3) {
            amount_4 = amount_1 - amount_3;
            *pointer_1 = (float)(amount_4 * *(float *)&int_2ee068) + *pointer_1;
            pointer_1[1] = (float)(amount_4 * *(float *)&int_2ee06c) + amount_2;
            return 1;
        }
    }
    return result;
}

// Returns bit 5 of a flags word in the ped's model data, or -1.
int64 get_ped_model_flag_bit(int64 entity) {
    int64 value_1;

    value_1 = game_9875E0(AT(uint32, entity, 156));
    if ((uint32)is_valid_pointer(value_1))
        return (AT(uint32, value_1, 520) >> 5) & 1;
    else
        return -1;
}

// Zeroes a value while remembering it, and puts it back later.
int64 latch_fall_window_value(uint32 *pointer_1, int arg_1, uint32 *pointer_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 result;

    if (arg_1 == 0 || vector_1.m128_f32[0] <= 0.0) {
        result = 0;
        if (!arg_1 && *(float *)pointer_1 > 0.0) {
            *pointer_2 = *pointer_1;
            *pointer_1 = 0;
            return v_cmpeqss(vector_1, (Vec128)0LL).m128_u8[0] & 1;
        }
    } else {
        *pointer_1 = vector_1.m128_i32[0];
        *pointer_2 = 0;
        return 1;
    }
    return result;
}

// Reads an indexed float from the ped model's movement data, default 1.
float get_movement_data_float(int64 entity, uint32 arg_1) {
    int64 value_1, value_2;
    float result;

    value_1 = game_48DB50(AT(uint32, entity, 156));
    result = 1.0;
    if (value_1) {
        value_2 = AT(uint64, value_1, 272);
        if (value_2)
            return *(float *)(value_2 + 12LL * arg_1 + 228);
    }
    return result;
}

// Replaces a game value with a stored one, or restores it, counting uses.
void apply_capped_value_override(float *pointer_1, float *pointer_2, int arg_1) {
    float amount_1;
    int current_jump_original_value_low;

    amount_1 = *pointer_2;
    if (arg_1) {
        if (*((uint32 *)pointer_1 + 1)) {
            if (amount_1 == *(float *)&jump_original_value_low)
                *pointer_2 = *pointer_1;
        }
        pointer_1[1] = 0.0;
    } else {
        current_jump_original_value_low = jump_original_value_low;
        if (amount_1 > *(float *)&jump_original_value_low && *(float *)&jump_override_value_cap >= amount_1) {
            *pointer_1 = amount_1;
            ++*((uint32 *)pointer_1 + 1);
            *(uint32 *)pointer_2 = current_jump_original_value_low;
        }
    }
}

// Turns the left stick into a world direction relative to the camera.
int64 get_stick_direction_in_world(uint64 *pointer_1) {
    int64 result;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    float amount_1, amount_2, amount_3, amount_4, amount_5;
    uint64 value_1;

    result = (uint8)left_stick_y;
    amount_1 = sqrtf((float)((*(uint64 *)GAME_DC26980) * (*(uint64 *)GAME_DC26980)) +
                     (float)((*(uint64 *)GAME_DC26984) * (*(uint64 *)GAME_DC26984)));
    vector_1.m128_f32[0] = amount_1;
    if (amount_1 >= 0.050000001) {
        vector_2 = (Vec128)(*(uint64 *)GAME_DC26980);
        vector_2.m128_i32[1] = (*(uint64 *)GAME_DC26984);
        vector_1.m128_f32[1] = amount_1;
        vector_1.m128_f32[2] = amount_1;
        vector_1.m128_f32[3] = amount_1;
        amount_2 = (float)((uint8)left_stick_x - 128) / 127.0;
        amount_3 = (float)(128 - (uint8)left_stick_y) / 127.0;
        amount_4 = sqrtf((float)(amount_2 * amount_2) + (float)(amount_3 * amount_3));
        if (amount_4 < 0.30000001)
            vector_3.m128_i32[0] = 1065353216;
        else
            vector_3.m128_f32[0] = amount_3 / amount_4;
        vector_4 = v_divps(vector_2, vector_1);
        amount_5 = 0.0;
        if (amount_4 >= 0.30000001)
            amount_5 = amount_2 / amount_4;
        vector_3.m128_i32[1] = vector_3.m128_i32[0];
        vector_3.m128_i32[2] = vector_3.m128_i32[0];
        vector_3.m128_i32[3] = vector_3.m128_i32[0];
        *(float *)&value_1 = amount_5;
        HIGH32(value_1) = LOW32(amount_5) ^ 0x80000000;
        *pointer_1 = v_fmadd213ps(vector_3, vector_4, v_mulps(v_shufps(vector_4, vector_4, 225), (Vec128)value_1)).m128_u64[0];
    }
    return result;
}

// ============================================================================
//  Movement History
// ============================================================================

// Stores a normalised two dimensional stick direction if it is in range.
int64 store_normalized_direction(int64 arg_1, float amount_1, float amount_2) {
    int64 result;
    float amount_3, amount_4;

    result = 0;
    amount_3 = (float)(amount_1 * amount_1) + (float)(amount_2 * amount_2);
    if (amount_3 > 0.001 && amount_3 < 4.0) {
        amount_4 = 1.0 / sqrtf(amount_3);
        AT(float, arg_1, 12) = amount_1 * amount_4;
        AT(float, arg_1, 16) = amount_2 * amount_4;
        return 1;
    }
    return result;
}

// Fetches the oldest recorded entry of a history buffer.
double get_oldest_history_point(int64 arg_1) {
    int value_1;
    double result;
    float amount_1;

    value_1 = AT(uint32, arg_1, 8212);
    if (!value_1)
        return 0.0;
    amount_1 = AT(float, arg_1, 8204);
    *(uint64 *)&result = LOW32(amount_1);
    *(float *)&result = amount_1 - *(float *)(get_history_entry(arg_1, value_1 - 1) + 12);
    return result;
}

// Returns the entry a given number of steps back in a 512 ring buffer.
int64 get_history_entry(int64 arg_1, int arg_2) {
    return arg_1 + 16LL * ((AT(uint32, arg_1, 8208) - arg_2 + 512) % 512);
}

// Interpolates the recorded position at a time in the past.
int64 sample_history_position(int64 arg_1, int64 arg_2, float amount_1) {
    int value_1, value_3;
    int value_2;
    int64 history_entry, history_entry_2, value_5, i;
    uint32 value_4;
    float amount_2, amount_3, amount_4, amount_5, amount_6;

    value_1 = AT(uint32, arg_1, 8212);
    if (value_1) {
        value_2 = value_1 - 1;
        history_entry = arg_1 + 0x2000;
        amount_6 = AT(float, arg_1, 8204) - maxf(amount_1, 0.0);
        value_3 = 0;
        amount_5 = *(float *)(get_history_entry(arg_1, value_2) + 12);
        while (value_3 < value_2) {
            if (amount_6 < *(float *)(get_history_entry(arg_1, (uint32)(value_3 + value_2) >> 1) + 12))
                value_3 = ((uint32)(value_3 + value_2) >> 1) + 1;
            else
                value_2 = (uint32)(value_3 + value_2) >> 1;
        }
        value_4 = 0;
        history_entry_2 = get_history_entry(arg_1, value_3);
        if (value_3)
            history_entry = get_history_entry(arg_1, value_3 - 1);
        amount_2 = 0.0;
        if (amount_6 < amount_5) {
            value_5 = arg_2;
        } else {
            amount_3 = AT(float, history_entry, 12);
            amount_4 = AT(float, history_entry_2, 12);
            value_5 = arg_2;
            if (amount_3 > amount_4)
                amount_2 = (float)(amount_6 - amount_4) / (float)(amount_3 - amount_4);
        }
        LOW8(value_4) = amount_6 >= amount_5;
        for (i = 0; i != 3; ++i)
            *(float *)(value_5 + 4 * i) =
                (float)(amount_2 * (float)(*(float *)(history_entry + 4 * i) - *(float *)(history_entry_2 + 4 * i))) +
                *(float *)(history_entry_2 + 4 * i);
    } else {
        return 0;
    }
    return value_4;
}

// Derives horizontal velocity from recorded positions around a time.
int64 get_history_velocity(int64 arg_1, uint64 *pointer_1, float amount_1) {
    Vec128 vector_1;
    uint64 value_1, value_2;
    float amount_2;

    if (!AT(uint32, arg_1, 8212))
        return 0;
    amount_2 = amount_1;
    sample_history_position(arg_1, &value_1, amount_1 + 0.25);
    sample_history_position(arg_1, &value_2, amount_2 + -0.25);
    vector_1 = v_subps((Vec128)value_2, (Vec128)value_1);
    *pointer_1 = vector_1.m128_u64[0];
    return (float)((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) + AS_FLOAT(v_mulps(vector_1, vector_1).m128_i32[1])) >
           0.000099999997;
}

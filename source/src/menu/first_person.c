// ============================================================================
//  First Person
//  The first person and follow cameras: setting them up, updating them and
//  their motion effects.
//
//  In this file:
//    Camera Setup                                 5
//    Camera Updates                               8
//    Surroundings                                 5
//    Effects And Smoothing                        3
// ============================================================================

#include "functions.h"

// ============================================================================
//  Camera Setup
// ============================================================================

// Loads and checks the fpv.bin data file.
int64 load_fpv_data(void) {
    int value_1, value_2, value_3, value_7, value_11, value_12, value_15;
    int64 i, value_4, value_8, value_9, value_10, value_13, value_17;
    uint32 value_5, value_6, value_14, value_18, value_19;
    uint64 value_16;
    uint32 *data_file_entry;
    uint32 *data_file_entry_2;
    uint8 *pointer_1;

    if (!fpv_drone_data && (first_person_byte_2eba78 & 1) == 0) {
        data_file_entry = (uint32 *)get_data_file_entry("fpv", 0, (int *)&value_19);
        if (data_file_entry) {
            data_file_entry_2 = data_file_entry;
            if (value_19 - 262145 < 0xFFFC004F)
                goto LABEL_33;
            if (*data_file_entry != 827740230)
                goto LABEL_33;
            if (data_file_entry[1] != 1)
                goto LABEL_33;
            if (data_file_entry[2] != value_19)
                goto LABEL_33;
            value_1 = data_file_entry[3];
            value_2 = -2128831035;
            for (i = 16; value_19 != (uint32)i; ++i) {
                value_3 = *((uint8 *)data_file_entry_2 + i);
                value_2 = 16777619 * (value_3 ^ value_2);
            }
            if (value_1 == value_2) {
                value_4 = 0;
                while (value_4 != 8) {
                    value_5 = data_file_entry_2[2 * value_4 + 4];
                    if (value_5 <= value_19 && value_5 >= 0x50 && (value_5 & 3) == 0) {
                        value_6 = first_person_data_243688[value_4];
                        value_7 = data_file_entry_2[2 * value_4++ + 5];
                        if (value_7 - 1 < (value_19 - value_5) / value_6)
                            continue;
                    }
                    goto LABEL_33;
                }
                value_8 = (uint32)data_file_entry_2[13];
                value_9 = 0;
                value_10 = (int64)data_file_entry_2 + (uint32)data_file_entry_2[12] + 4;
                while (value_8 != value_9) {
                    if (*(uint16 *)(value_10 + 8 * value_9)) {
                        value_11 = *(uint16 *)((char *)&data_file_entry_2[2 * value_9] + (uint32)data_file_entry_2[12]);
                        value_12 = *(uint16 *)(value_10 + 8 * value_9++ - 2);
                        if ((uint32)(value_11 + value_12) <= data_file_entry_2[15])
                            continue;
                    }
                    goto LABEL_33;
                }
                value_13 = 0;
                while (data_file_entry_2[15] != value_13) {
                    value_14 = *(uint16 *)((char *)&data_file_entry_2[value_13] + (uint32)data_file_entry_2[14] + 2);
                    if (value_14 >= 3) {
                        value_15 = *(uint16 *)((char *)&data_file_entry_2[value_13++] + (uint32)data_file_entry_2[14]);
                        if (value_14 + value_15 <= data_file_entry_2[17])
                            continue;
                    }
                    goto LABEL_33;
                }
                value_16 = (uint32)data_file_entry_2[11];
                pointer_1 = (uint8 *)data_file_entry_2 + (uint32)data_file_entry_2[10] + 18;
                value_17 = 1;
                while (value_16 + value_17 != 1) {
                    value_18 = *pointer_1;
                    --value_17;
                    pointer_1 += 32;
                    if ((uint32)value_8 <= value_18) {
                        if (-value_17 < value_16)
                            goto LABEL_33;
                        break;
                    }
                }
                if (data_file_entry_2[5] == 11 && data_file_entry_2[7] >= 4u && data_file_entry_2[9] >= 0x11u)
                    fpv_drone_data = (int64)data_file_entry_2;
            } else {
            LABEL_33:
                first_person_byte_2eba78 = 1;
                write_log_line("fpv: fpv.bin is not usable (%u bytes)", value_19);
            }
        }
    }
    return fpv_drone_data;
}

// Creates a camera and registers its handle for later cleanup.
int64 create_first_person_camera() {
    int128 wide_1;
    int buffer_1[8];

    wide_1 = first_person_block_240ef0;
    memset(buffer_1, 0, sizeof(buffer_1));
    call_native_guarded(NATIVE_CREATE_CAMERA, &wide_1, 2u, buffer_1);
    camera_working_data = buffer_1[0];
    camera_view_setup_step = 0;
    return call_native_one_argument(NATIVE_DOES_CAM_EXIST, buffer_1[0]);
}

// Probably: releases the stored handle of the camera's subject entity.
int64 release_camera_subject(void) {
    return restore_entity_physics(&camera_subject_handle, camera_subject_saved_physics);
}

// Makes the menu's camera active and starts rendering it.
int64 activate_custom_camera() {
    int64 i;
    Vec256 vector_1;
    int128 wide_1;
    uint8 buffer_1[32];

    *(uint64 *)vector_1.m256_f32 = camera_working_data;
    *(uint64 *)&vector_1.m256_f32[2] = 1;
    for (i = 4; i != 12; i += 2)
        *(uint64 *)&vector_1.m256_f32[i] = 0;
    memset(buffer_1, 0, sizeof(buffer_1));
    call_native_guarded(NATIVE_SET_CAM_ACTIVE, &vector_1, 2u, buffer_1);
    vector_1 = block_244d80;
    wide_1 = 0u;
    return call_native_guarded(NATIVE_RENDER_SCRIPT_CAMS, &vector_1, 6u, buffer_1);
}

extern Vec256 ymmword_2D8E6C;
extern Vec256 ymmword_2D7F84;

// Starts the chosen camera view, refusing when the game or the ground does not allow it.
int64 start_camera_view(uint32 arg_1) {
    int64 result, entity, entity_2, i, value_2, entity_3, entity_4, value_4, text_2;
    int value_1, value_3, current_drone_combo_score, value_5;
    double normalize_drone_vector_2;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9;
    uint32 atan2_approx_2;
    uint128 wide_1;
    Vec256 vector_1;
    int128 wide_2, model_hash_3;
    uint8 *text;
    void *pointer_1;
    float model_hash[2];
    uint32 model_hash_2[2];
    uint64 buffer_1[4];

    memset(&vector_1, 0, sizeof(vector_1));
    result = get_player_position(&model_hash_3, &text_2);
    if (!(uint32)result)
        return result;
    if (arg_1 == 5) {
        if (sky_flight_stage) {
            result = (uint32)sky_flight_stage;
            if (sky_flight_stage == 6 && drone_physics_parameters) {
                evaluate_camera_path_pose((uint32)sky_camera_path_index, &wide_2, 0.0, 0.0);
                drone_home_position_xy = *(uint64 *)ymmword_2D8E6C.m256_f32;
                drone_home_position_z = LOW32(ymmword_2D8E6C.m256_f32[2]);
                free_camera_position_xy = value_4;
                reset_drone_at_position((uint64 *)&value_4, amount_5, amount_6);
                memset(&long_2d8660, 0, 0x1FCu);
                is_drone_tick_requested = 0;
                goto LABEL_7;
            }
        } else {
            entity_2 = get_entity_from_handle(&model_hash_3);
            buffer_1[0] = (*(uint64 *)GAME_DC26980);
            if (entity_2 && drone_physics_parameters) {
                normalize_drone_vector_2 = normalize_drone_vector(buffer_1);
                if (*(float *)&normalize_drone_vector_2 < 0.050000001)
                    buffer_1[0] = 0x3F80000000000000LL;
                for (i = 0; i != 3; ++i) {
                    amount_1 = (float)(2.0 * *((float *)buffer_1 + i)) + *((float *)&text_2 + i);
                    *(float *)&model_hash_2[i] = amount_1;
                    model_hash[i] = amount_1;
                }
                amount_7 = amount_7 + 1.0;
                amount_8 = amount_8 + -8.0;
                if (!(uint32)cast_ray((int)&text_2, (int)model_hash, 23, (int)&model_hash_3, 0, 0) &&
                    (uint32)cast_ray((int)model_hash, (int)model_hash_2, 23, (int)&model_hash_3, (int)&wide_2, 0) &&
                    *(float *)&raycast_hit_position_z >= 0.5) {
                    *((float *)&wide_2 + 2) = (float)(AT(float, drone_physics_parameters, 180) + 0.02) + *((float *)&wide_2 + 2);
                    amount_9 = *((float *)&wide_2 + 2);
                    drone_home_position_xy = wide_2;
                    drone_home_position_z = DWORD2(wide_2);
                    free_camera_position_xy = wide_2;
                    free_camera_position_z = DWORD2(wide_2);
                    reset_drone_at_position((uint64 *)&wide_2, *(float *)buffer_1, *((float *)buffer_1 + 1));
                    is_drone_tick_requested = 0;
                    current_drone_combo_score = drone_combo_score;
                    memset(&long_2d8660, 0, 0x1FCu);
                    drone_combo_score = current_drone_combo_score;
                    write_log_line("fpv: %s at %d %d %d", (const char *)drone_physics_parameters, (int)*(float *)&wide_2,
                                   (int)*((float *)&wide_2 + 1), (int)amount_9);
                    goto LABEL_7;
                }
                pointer_1 = translate_text("No flat ground in front of you");
            } else {
                pointer_1 = (void *)get_data_file_status_text("fpv");
            }
            result = show_refusal_message(pointer_1);
        }
        is_custom_camera_view_active = 0;
        ++game_native_call_count;
        return result;
    }
LABEL_7:
    if (!(uint32)create_first_person_camera()) {
        is_custom_camera_view_active = 0;
        camera_first_view_state = 0;
        camera_second_view_state = 0;
        camera_third_view_state = 0;
        is_spooner_camera_active = 0;
        ++game_native_call_count;
        text = translate_text("The game refused the camera");
        return show_refusal_message(text);
    }
    camera_view_mode = arg_1;
    if (arg_1 <= 5) {
        value_1 = 42;
        if (_bittest(&value_1, arg_1)) {
            get_vehicle_or_self_entity(&model_hash_3, &wide_2);
            if (!is_camera_holding_subject) {
                entity = get_entity_from_handle(&wide_2);
                if ((uint32)is_ped_or_vehicle(entity)) {
                    set_entity_frozen(&wide_2, 1u);
                    is_camera_holding_subject = 1;
                    camera_subject_saved_physics = get_zero_value();
                    camera_subject_handle = wide_2;
                    camera_rotation_pitch_roll = text_2;
                    camera_rotation_yaw = value_5;
                }
            }
            first_person_int_2d7fdc = 0;
            is_camera_focus_moved = arg_1 != 3;
            if (arg_1 != 5) {
                switch (arg_1) {
                case 1u:
                    call_native_guarded(NATIVE_GET_FINAL_RENDERED_CAM_COORD, 0, 0, &vector_1);
                    free_camera_position_xy = *(uint64 *)vector_1.m256_f32;
                    free_camera_position_z = LOW32(vector_1.m256_f32[2]);
                    goto LABEL_26;
                case 2u:
                    goto LABEL_38;
                case 3u:
                    goto LABEL_39;
                case 4u:
                    goto LABEL_41;
                }
            }
            camera_rotation_yaw = value_5;
            camera_rotation_pitch_roll = text_2;
            goto LABEL_26;
        }
    }
    if (arg_1 == 5) {
    LABEL_26:
        amount_2 = *(float *)&free_camera_position_xy;
        amount_3 = *((float *)&free_camera_position_xy + 1);
        amount_4 = *(float *)&free_camera_position_z;
        value_2 = NATIVE_SET_CAM_COORD;
        value_3 = 0;
        goto LABEL_27;
    }
    if (arg_1 == 4) {
    LABEL_41:
        call_camera_vector_native(NATIVE_POINT_CAM_AT_ENTITY, &model_hash_3, 1u, 0.5);
        return activate_custom_camera();
    }
    if (arg_1 != 3) {
        if (arg_1 != 2)
            return activate_custom_camera();
    LABEL_38:
        applied_camera_field_of_view = camera_view_field_of_view;
        call_camera_vector_native(NATIVE_ATTACH_CAM_TO_ENTITY, &model_hash_3, 0, (float)camera_view_field_of_view);
        amount_2 = -1.55;
        value_3 = 1;
        value_2 = NATIVE_SET_CAM_ROT;
        amount_3 = 0.0;
        amount_4 = 0.0;
    LABEL_27:
        set_camera_vector(value_2, value_3, amount_2, amount_3, amount_4);
        return activate_custom_camera();
    }
LABEL_39:
    entity_3 = get_entity_from_handle(&model_hash_3);
    if (entity_3) {
        entity_4 = entity_3;
        atan2_approx_2 =
            AS(Vec128, atan2_approx(AS(vec_f4, (Vec128)AT(uint32, entity_3, 84)), AS(vec_f4, (Vec128)AT(uint32, entity_3, 80))))
                .m128_u32[0];
        camera_view_bone_index = -1;
        camera_view_yaw = atan2_approx_2;
        LOW32(wide_1) = 0x80000000;
        DWORD1(wide_1) = 0x80000000;
        DWORD2(wide_1) = 0x80000000;
        HIGH32(wide_1) = 0x80000000;
        *(uint128 *)ymmword_2D7F84.m256_f32 = 0u;
        *(uint128 *)&ymmword_2D7F84.m256_f32[4] = 0u;
        *(uint128 *)&ymmword_2D7F84.m256_f32[5] = 0u;
        data_2d7fa8 = 0u;
        camera_view_heading =
            AS(Vec128, atan2_approx(AS(vec_f4, (Vec128)(AT(uint32, entity_4, 80) ^ wide_1)), AS(vec_f4, (Vec128)AT(uint32, entity_4, 84))))
                .m128_u32[0];
        call_native_with_arguments(NATIVE_SET_CAM_FOV, 2u, camera_working_data, 1107296256, 0, 0);
        return activate_custom_camera();
    }
    camera_second_view_state = 0;
    ++game_native_call_count;
    return finish_pending_load_scene();
}

// ============================================================================
//  Camera Updates
// ============================================================================

// Computes the custom camera pose from presets, movement and input. Careful: this C does not know where the
// original gets xmm4_4, xmm5, xmm5_4 from; the ELF uses the exact code.
void update_follow_camera(float *pointer_1, uint32 arg_1, float *pointer_2) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, current_follow_camera_slip_values, vector_7, vector_8, vector_9,
        vector_10, vector_11, vector_12, vector_13;
    Vec128 vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24,
        vector_25, vector_26;
    Vec128 vector_27, vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37,
        vector_38, vector_39, vector_40;
    Vec128 vector_41, vector_42, vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51,
        vector_52, vector_53, vector_54;
    Vec128 vector_55;
    char current_is_follow_camera_active, wrap_angle_signed_2;
    int value_1, value_16, value_17, value_18, value_19, value_20, value_21, value_22, value_23, smoothstep_unit_2, value_25;
    bool value_2, value_6, value_7, value_10, value_11;
    uint128 wide_1;
    float amount_1, absolute_value_camera_2, absolute_value_camera_3, amount_4, amount_5, amount_6, amount_9, amount_10, amount_11,
        amount_13, amount_14, amount_15, amount_16, amount_17;
    float amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, amount_24, absolute_value_camera_4, absolute_value_camera_5,
        amount_26, amount_27, amount_28, amount_29, amount_30;
    float amount_31, amount_32, amount_33, amount_34, amount_35, amount_39, amount_43, amount_45, amount_46, amount_47, amount_48,
        amount_49, amount_50, amount_51;
    float amount_52, amount_53, amount_54, amount_55, amount_56, amount_57, amount_58, amount_59, amount_60, amount_61;
    uint32 value_3;
    int64 smooth_value_toward_2, value_8, sine_radians_2, value_13, value_14, value_15, smooth_value_toward_3, value_24;
    uint64 value_4, value_5, value_9, value_12;
    int128 wide_2, wide_3, current_camera_subject_length, current_camera_subject_height, current_camera_subject_height_2, wide_4,
        current_camera_subject_length_2, wide_5, wide_6, current_camera_subject_length_3, wide_7;
    double amount_2, amount_3, amount_7, amount_8, amount_12, arccosine_clamped_2, cosine_radians_2, cosine_radians_3, amount_25, amount_36,
        amount_37, amount_38, amount_40, amount_41;
    double amount_42, amount_44;
    uint32 value_26;
    uint32 *pointer_3;
    int128 *current_follow_camera_pose;
    float *pointer_4;
    float *pointer_5;
    float *pointer_6;
    int16 *pointer_7;
    int *pointer_8;
    int *pointer_9;
    float *pointer_10;
    float buffer_1[8];
    float *pointer_11;
    float *pointer_12;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    amount_13 = 0;
    memset_zero(vector_22);
    amount_26 = 0;
    amount_39 = 0;
    vector_2 = (Vec128) * (uint32 *)pointer_1;
    current_is_follow_camera_active = is_follow_camera_active;
    pointer_3 = (uint32 *)pointer_1;
    pointer_11 = pointer_2;
    vector_55 = vector_2;
    camera_frame_delta_time = vector_2.m128_i32[0];
    compute_camera_preset_pose(arg_1, (float *)&wide_6);
    value_1 = 0;
    pointer_12 = pointer_1;
    value_2 = current_is_follow_camera_active == 0;
    if (value_2) {
        LOW32(wide_1) = 0x80000000;
        DWORD1(wide_1) = 0x80000000;
        DWORD2(wide_1) = 0x80000000;
        HIGH32(wide_1) = 0x80000000;
        memset(&follow_camera_state, 0, 0x154u);
        ((int128 *)&follow_camera_pose)[0] = wide_6;
        is_follow_camera_active = 1;
        vector_3 = (Vec128)(*((uint32 *)pointer_1 + 1) ^ wide_1);
        arctangent_of_pair(*(double *)vector_3.m128_u64, AS_DOUBLE((uint64) * ((uint32 *)pointer_1 + 2)));
        first_person_int_2f40d0 = vector_3.m128_i32[0];
        first_person_int_2f4080 = vector_3.m128_i32[0];
        follow_camera_yaw_offset = vector_3.m128_i32[0];
        DWORD1(follow_camera_slip_values) = vector_3.m128_i32[0];
        sine_radians(vector_3.m128_f32[0], *(double *)vector_3.m128_u64);
        amount_1 = vector_3.m128_f32[0];
        first_person_int_2f40b4 = vector_3.m128_i32[0] ^ 0x80000000;
        LOW32(follow_camera_state) = vector_3.m128_i32[0] ^ 0x80000000;
        *(double *)vector_3.m128_u64 = cosine_radians(AS(vec_f4, vector_3));
        first_person_int_2f40b8 = vector_3.m128_i32[0];
        HIGH32(follow_camera_state) = vector_3.m128_i32[0];
        *(float *)&vehicle_camera_side_speed = pointer_1[4] / vector_55.m128_f32[0];
        *(float *)&vehicle_camera_forward_speed = pointer_1[5] / vector_55.m128_f32[0];
        follow_camera_flat_speed = sqrtf((float)(*(float *)&vehicle_camera_side_speed * *(float *)&vehicle_camera_side_speed) +
                                         (float)(*(float *)&vehicle_camera_forward_speed * *(float *)&vehicle_camera_forward_speed));
        first_person_int_2f4148 = follow_camera_flat_speed;
        *(float *)&follow_camera_slip_values = (float)(vector_3.m128_f32[0] * *(float *)&vehicle_camera_forward_speed) -
                                               (float)(*(float *)&vehicle_camera_side_speed * amount_1);
        first_person_int_2f408c = DWORD1(wide_6);
        value_3 = 0;
        if (!BYTE9(camera_probe_info)) {
            vector_4 = (Vec128) * ((uint32 *)pointer_1 + 8);
            if (vector_4.m128_f32[0] >= 8.0) {
                vector_4 = (Vec128) * ((uint32 *)pointer_1 + 3);
                *(double *)vector_4.m128_u64 = arccosine_clamped(*(double *)vector_4.m128_u64);
                pointer_3 = (uint32 *)pointer_12;
            }
            vector_5 = (Vec128)0x3EFAE148u;
            vector_6.m128_i32[0] = -1090854584;
            vector_6.m128_i32[1] = -1090854584;
            vector_6.m128_i32[2] = -1090854584;
            vector_6.m128_i32[3] = -1090854584;
            vector_5.m128_i32[0] = minf(0.49000001, vector_4.m128_f32[0]);
            value_3 = v_blendvps(vector_5, vector_6, v_cmpltss(vector_4, (Vec128)0xBEFAE148)).m128_u32[0];
        }
        follow_camera_speed_blend = value_3;
        follow_camera_last_height = pointer_3[10];
        first_person_int_2f4110 = 1065353216;
        first_person_int_2f411c = 1065353216;
        first_person_long_2f41a4 = 0x3F8000003F800000LL;
    }
    LOW8(value_1) = value_2;
    smooth_value_toward_2 = 0;
    current_follow_camera_pose = follow_camera_pose;
    while (smooth_value_toward_2 != 16)
        smooth_value_toward_2 =
            smooth_value_toward((float *)((char *)current_follow_camera_pose + smooth_value_toward_2),
                                AS_DOUBLE((uint64) * (uint32 *)((char *)&wide_6 + smooth_value_toward_2)), AS_DOUBLE(1084227584)) +
            4;
    update_vehicle_camera_motion(pointer_3, arg_1, buffer_1);
    current_follow_camera_slip_values = (Vec128)follow_camera_slip_values;
    current_follow_camera_slip_values.m128_i32[1] = first_person_data_244788[first_person_byte_2f41c5 == 0];
    LOW32(value_4) = -1072902963;
    HIGH32(value_4) = follow_camera_slip_values;
    vector_7.m128_i32[0] = vector_55.m128_i32[0];
    vector_7.m128_i32[1] = vector_55.m128_i32[0];
    vector_7.m128_i32[2] = vector_55.m128_i32[0];
    vector_7.m128_i32[3] = vector_55.m128_i32[0];
    value_5 = v_cmpltps(current_follow_camera_slip_values, (Vec128)value_4).m128_u64[0] &
              v_addps(vector_7, (Vec128)(uint64)first_person_long_2f40f0).m128_u64[0];
    first_person_long_2f40f0 = value_5;
    if (first_person_byte_2f41c5) {
        if (*((float *)&value_5 + 1) <= 0.12) {
            pointer_4 = pointer_12;
            value_6 = *((uint8 *)pointer_12 + 50) == 0;
            goto LABEL_15;
        }
    LABEL_17:
        pointer_4 = pointer_12;
        goto LABEL_18;
    }
    if (*(float *)&value_5 <= 1.0)
        goto LABEL_17;
    pointer_4 = pointer_12;
    value_6 = BYTE9(camera_probe_info) == 0 && arg_1 >= 3;
LABEL_15:
    if (value_6) {
        value_7 = *((uint8 *)pointer_4 + 49) == 0;
        goto LABEL_19;
    }
LABEL_18:
    value_7 = 0;
LABEL_19:
    first_person_byte_2f41c5 = value_7;
    vector_8 = AS(Vec128, 0u);
    if (!*((uint8 *)pointer_4 + 49)) {
        if (value_7)
            wide_2 = *(uint128 *)&PUT_DOWN(v_cmpltss((Vec128)HIGH32(first_person_long_2f40f8), (Vec128)0x3DCCCCCDu)) & 0x3F800000;
        else
            *(uint64 *)&wide_2 = 0;
        vector_9 = (Vec128)(uint32)first_person_long_2f40f8;
        if (value_7)
            value_8 = 1063675494;
        else
            value_8 = 1072064102;
        *(double *)vector_9.m128_u64 =
            ((float (*)())approach_value_exponential)(AS_DOUBLE((uint64)(uint32)first_person_long_2f40f8), *(double *)&wide_2,
                                                      *(double *)&value_8, *(double *)vector_55.m128_u64, AS_DOUBLE(1084227584));
        vector_8 = vector_9;
    }
    LOW32(first_person_long_2f40f8) = vector_8.m128_i32[0];
    *(uint64 *)&amount_2 = *((uint32 *)pointer_4 + 9);
    *(float *)&amount_2 = *(float *)&amount_2 - *((float *)&follow_camera_slip_values + 1);
    wrap_angle_signed_2 = wrap_angle_signed(amount_2);
    vector_55.m128_f32[0] = pointer_4[10] - *(float *)&follow_camera_last_height;
    if (wrap_angle_signed_2) {
        HIGH8(first_person_byte_2f41c7) = wrap_angle_signed_2;
    LABEL_46:
        wide_3 = 0x40490FDBu;
        goto LABEL_47;
    }
    value_10 = 1;
    if (!*((uint8 *)pointer_4 + 48)) {
        if (first_person_byte_2f41c7) {
            amount_61 = *(float *)&amount_2;
            LOW32(wide_7) = vector_8.m128_i32[0];
            absolute_value_camera_2 = absolute_value_camera(*(float *)&amount_2);
            vector_8 = (Vec128)(uint32)wide_7;
            value_9 = 1084227584;
            pointer_4 = pointer_12;
            if (absolute_value_camera_2 <= 0.1) {
                absolute_value_camera_3 = absolute_value_camera(vector_55.m128_f32[0]);
                vector_8 = (Vec128)(uint32)wide_7;
                value_9 = 1084227584;
                pointer_4 = pointer_12;
                value_10 = absolute_value_camera_3 > 0.059999999;
            }
        } else {
            value_10 = 0;
        }
    }
    LOW8(first_person_byte_2f41c7) = value_10;
    HIGH32(amount_3) = vector_1.m128_i32[1];
    if (value_10) {
        vector_10.m128_i32[0] = 1082130432;
        vector_10.m128_i32[1] = 1082130432;
        vector_10.m128_i32[2] = 1082130432;
        vector_10.m128_i32[3] = 1082130432;
        vector_11.m128_i32[0] = 1096810496;
        vector_11.m128_i32[1] = 1096810496;
        vector_11.m128_i32[2] = 1096810496;
        vector_11.m128_i32[3] = 1096810496;
        value_9 = v_blendvps(vector_11, vector_10, v_cmpltss((Vec128)0x3D4CCCCDu, vector_8)).m128_u64[0];
    }
    *(float *)&amount_3 = (float)value_10;
    smooth_value_toward((float *)&first_person_long_2f40f8 + 1, amount_3, *(double *)&value_9);
    if (HIGH8(first_person_byte_2f41c7)) {
        vector_12 = vector_1;
        vector_12.m128_f32[0] = (float)(uint8)first_person_byte_2f41c7;
        *((float *)&first_person_long_2f40f8 + 1) = vector_12.m128_f32[0];
    } else {
        vector_12 = (Vec128)HIGH32(first_person_long_2f40f8);
    }
    if (!(uint8)first_person_byte_2f41c7 && vector_12.m128_f32[0] < 0.02) {
        smooth_value_toward((float *)&follow_camera_last_height, AS_DOUBLE((uint64) * ((uint32 *)pointer_4 + 10)), AS_DOUBLE(0x40000000));
        vector_12 = AS(Vec128, 0u);
    }
    vector_13.m128_i32[0] = 1065353216;
    vector_13.m128_i32[1] = 1065353216;
    vector_13.m128_i32[2] = 1065353216;
    vector_13.m128_i32[3] = 1065353216;
    amount_5 = v_blendvps(vector_12, vector_13, v_cmpltss((Vec128)0x3F7EB852u, vector_12)).m128_f32[0];
    *((float *)&first_person_long_2f40f8 + 1) = amount_5;
    if (amount_5 != 1.0 && first_person_data_244650[(uint8)first_person_byte_2f41c7 == 0] <= amount_5) {
        amount_6 = *(float *)&first_person_int_2f4104;
        *(float *)&amount_7 = amount_4 - *(float *)&first_person_int_2f4104;
        wrap_angle_signed(amount_7);
        amount_4 = amount_6 + *(float *)&amount_7;
    }
    first_person_int_2f4104 = LOW32(amount_4);
    HIGH8(first_person_byte_2f41c7) = *((uint8 *)pointer_4 + 49);
    if (HIGH8(first_person_byte_2f41c7))
        goto LABEL_46;
    wide_3 = (uint32)first_person_int_2f4104;
    *(float *)&wide_3 = (float)(*(float *)&first_person_long_2f40f8 * 3.1415927) +
                        (float)(*(float *)&first_person_int_2f4104 * *((float *)&first_person_long_2f40f8 + 1));
LABEL_47:
    wide_7 = wide_3;
    if (arg_1 < 3) {
        update_camera_shake_motion(pointer_4, (void *)arg_1, buffer_1, value_1, pointer_11);
        if (arg_1 == 2) {
            value_11 = *(float *)&first_person_int_2f4198 > 0.0 &&
                       maxf(*(float *)&first_person_int_2f4140 + -1.2, *(float *)&camera_subject_length + 2.4000001) >
                           *(float *)&first_person_int_2f419c;
            amount_52 = maxf(5.1999998, *(float *)&camera_subject_height + 0.47999999);
            amount_53 = 0.0;
            amount_54 = maxf(*(float *)&camera_subject_length + 0.34999999, 1.85);
            amount_55 = amount_52 + -20.0;
            amount_56 = 0.0;
            amount_57 = amount_54 + -4.6170001;
            HIGH32(amount_8) = vector_1.m128_i32[1];
            vector_14 = (Vec128)(value_11 ? 0x3FD9999Au : 0x3F933333u);
            vector_15.m128_i32[0] = 1091567616;
            vector_15.m128_i32[1] = 1091567616;
            vector_15.m128_i32[2] = 1091567616;
            vector_15.m128_i32[3] = 1091567616;
            *(float *)&amount_8 = (float)value_11;
            smooth_value_toward(
                (float *)&first_person_int_2f41a0, amount_8,
                *(double *)v_blendvps(vector_14, vector_15, v_cmpltss((Vec128)(uint32)first_person_int_2f4120, (Vec128)0x3F19999Au))
                     .m128_u64);
            if (*(float *)&first_person_int_2f41a0 > 0.001)
                smooth_camera_offsets(pointer_11, &amount_52, AS_DOUBLE(first_person_int_2f41a0), *(float *)&follow_camera_yaw_offset,
                                      AS_DOUBLE(1116733440));
        }
    } else {
        update_camera_orientation((int *)pointer_4, arg_1, buffer_1, pointer_11, *(double *)&wide_3);
    }
    amount_9 = 0.0;
    if (*((float *)&first_person_long_2f40f8 + 1) > 0.0 && !*((uint8 *)pointer_12 + 49)) {
        vector_16 = (Vec128)0x3F32B8C2u;
        vector_17.m128_i32[0] = -1087194942;
        vector_17.m128_i32[1] = -1087194942;
        vector_17.m128_i32[2] = -1087194942;
        vector_17.m128_i32[3] = -1087194942;
        vector_16.m128_i32[0] = minf(0.69813168, vector_55.m128_f32[0]);
        amount_9 = v_blendvps(vector_16, vector_17, v_cmpltss((Vec128)vector_55.m128_u32[0], (Vec128)0xBF32B8C2)).m128_f32[0] *
                   *((float *)&first_person_long_2f40f8 + 1);
    }
    vector_54.m128_f32[0] = amount_9;
    current_camera_subject_length = (uint32)camera_subject_length;
    amount_10 = *(float *)&camera_subject_length * 0.60000002;
    amount_11 = *pointer_11;
    amount_60 = pointer_11[1];
    amount_59 = amount_11;
    *(uint64 *)&amount_12 = *((uint32 *)pointer_11 + 2);
    *(float *)&amount_12 = *(float *)&amount_12 - (float)(*(float *)&camera_subject_length * 0.60000002);
    vector_53.m128_i32[0] = sqrtf((float)(amount_11 * amount_11) + (float)(amount_60 * amount_60));
    arctangent_of_pair(amount_12, AS_DOUBLE((uint64)vector_53.m128_u32[0]));
    amount_58 = *(float *)&amount_12;
    vector_55.m128_f32[0] = amount_10;
    amount_61 = amount_13;
    current_camera_subject_height = (uint32)camera_subject_height;
    *(float *)&current_camera_subject_height = *(float *)&camera_subject_height + 0.47999999;
    if (amount_13 <= (float)((float)(*(float *)&camera_subject_height + 0.47999999) + 0.050000001)) {
        current_camera_subject_length_2 = current_camera_subject_length;
        *(float *)&current_camera_subject_length_2 =
            (float)((float)(*(float *)&current_camera_subject_length + 0.47999999) - amount_10) / amount_13;
        *(double *)&current_camera_subject_length_2 = arccosine_clamped(*(double *)&current_camera_subject_length_2);
        amount_14 = amount_61;
        amount_10 = vector_55.m128_f32[0];
    } else {
        current_camera_subject_height_2 = current_camera_subject_height;
        LOW32(current_camera_subject_height_2) = sqrtf(
            (float)(amount_13 * amount_13) - (float)(*(float *)&current_camera_subject_height * *(float *)&current_camera_subject_height));
        arctangent_of_pair(*(double *)&current_camera_subject_height_2, *(double *)&current_camera_subject_height);
        LOW32(wide_4) = 0x80000000;
        DWORD1(wide_4) = 0x80000000;
        DWORD2(wide_4) = 0x80000000;
        HIGH32(wide_4) = 0x80000000;
        current_camera_subject_length_2 = current_camera_subject_height_2 ^ wide_4;
    }
    current_camera_subject_length_3 = current_camera_subject_length_2;
    arccosine_clamped_2 = arccosine_clamped(AS_DOUBLE((uint64)AS_UINT32((float)(0.30000001 - amount_10) / amount_14)));
    value_12 = LOW32(amount_58);
    amount_15 = vector_54.m128_f32[0];
    vector_18 = (Vec128)LOW32(amount_58);
    vector_19 = (Vec128)LOW32(amount_58);
    vector_19.m128_f32[0] = amount_58 - vector_54.m128_f32[0];
    amount_16 = minf(amount_58, maxf(*(float *)&current_camera_subject_length_3, *(float *)&arccosine_clamped_2));
    vector_20 = (Vec128)LOW32(amount_58);
    vector_20.m128_f32[0] = amount_16;
    vector_18.m128_i32[0] = minf(maxf(amount_58, 1.3962634), amount_58 - vector_54.m128_f32[0]);
    vector_21 = v_blendvps(vector_18, vector_20, v_cmpltss(vector_19, vector_20));
    amount_17 = vector_53.m128_f32[0];
    if (vector_53.m128_f32[0] <= 0.0099999998) {
        amount_20 = 1.0;
        amount_19 = *(float *)&wide_7;
        amount_18 = amount_61;
    } else {
        cosine_radians_2 = cosine_radians(AS(vec_f4, vector_21));
        amount_18 = amount_61;
        amount_19 = *(float *)&wide_7;
        amount_20 = (float)(amount_61 * *(float *)&cosine_radians_2) / amount_17;
    }
    amount_21 = amount_19;
    sine_radians(amount_19, *(double *)vector_21.m128_u64);
    amount_22 = amount_21;
    cosine_radians_3 = cosine_radians(AS(vec_f4, vector_22));
    if (amount_15 == 0.0) {
        vector_21.m128_u64[0] = value_12;
        amount_20 = 1.0;
    }
    pointer_5 = pointer_11;
    amount_23 = amount_20 * (float)((float)(amount_59 * *(float *)&cosine_radians_3) - (float)(amount_60 * amount_22));
    amount_24 = amount_20 * (float)((float)(amount_59 * amount_22) + (float)(amount_60 * *(float *)&cosine_radians_3));
    *pointer_11 = amount_23;
    pointer_5[1] = amount_24;
    sine_radians_2 = sine_radians(vector_21.m128_f32[0], *(double *)vector_21.m128_u64);
    value_26 = arg_1;
    AT(float, sine_radians_2, 8) = (float)(amount_18 * vector_21.m128_f32[0]) + vector_55.m128_f32[0];
    vector_23.m128_f32[1] = *(float *)&value_12 - vector_21.m128_f32[0];
    AT(uint64, sine_radians_2, 12) = v_addps(vector_23, (Vec128)AT(uint64, sine_radians_2, 12)).m128_u64[0];
    if (arg_1 >= 3) {
        amount_61 = *((float *)&camera_probe_info + 1);
        if (BYTE11(camera_probe_info)) {
            vector_24.m128_i32[0] = 1065353216;
            vector_24.m128_i32[1] = 1065353216;
            vector_24.m128_i32[2] = 1065353216;
            vector_24.m128_i32[3] = 1065353216;
        } else {
            vector_25.m128_u64[0] = 0x3EE666663F000000LL;
            vector_25.m128_u64[1] = 0x3EE666663F000000LL;
            vector_26.m128_i32[0] = 1065353216;
            vector_26.m128_i32[1] = 1065353216;
            vector_26.m128_i32[2] = 1065353216;
            vector_26.m128_i32[3] = 1065353216;
            vector_27.m128_f32[0] = *((float *)&camera_probe_info + 1) * 0.5;
            vector_27.m128_f32[1] = *((float *)&camera_probe_info + 1) * 0.5;
            vector_27.m128_f32[2] = *((float *)&camera_probe_info + 1) * 0.5;
            vector_27.m128_f32[3] = *((float *)&camera_probe_info + 1) * 0.5;
            vector_28 = v_blendps(v_divps((Vec128)camera_probe_info, (Vec128)0x40933333u), vector_27, 2);
            vector_24 = v_blendvps(v_minps(vector_26, vector_28), vector_25, v_cmpltps(vector_28, vector_25));
        }
        vector_55 = vector_24;
        amount_59 = *(float *)&camera_subject_height;
        LOW32(wide_7) = camera_subject_length;
        amount_58 = *pointer_6;
        amount_60 = *(float *)&vehicle_camera_motion_offsets;
        vector_29 = (Vec128) * ((uint32 *)pointer_6 + 11);
        vector_29.m128_f32[0] = absolute_value_camera(vector_29.m128_f32[0]);
        vector_30 = vector_29;
        if (amount_60 > 0.44999999)
            value_13 = 1065353216;
        else
            value_13 = 0;
        vector_31.m128_i32[0] = 1067450368;
        vector_31.m128_i32[1] = 1067450368;
        vector_31.m128_i32[2] = 1067450368;
        vector_31.m128_i32[3] = 1067450368;
        vector_32.m128_i32[0] = 1070386381;
        vector_32.m128_i32[1] = 1070386381;
        vector_32.m128_i32[2] = 1070386381;
        vector_32.m128_i32[3] = 1070386381;
        vector_33 = (Vec128)0x3F000000u;
        smooth_value_toward((float *)&first_person_int_2f4118, *(double *)&value_13,
                            *(double *)v_blendvps(vector_32, vector_31, v_cmpltss((Vec128)0x3EE66666u, (Vec128)LOW32(amount_60))).m128_u64);
        if (*(float *)&first_person_int_2f4118 < 0.30000001) {
            amount_60 = vector_30.m128_f32[0];
            vector_54.m128_i32[0] = DWORD2(follow_camera_slip_values);
            absolute_value_camera_4 = absolute_value_camera(*((float *)&follow_camera_slip_values + 2));
            vector_33 = (Vec128)0x3F000000u;
            vector_32.m128_i32[0] = 1070386381;
            vector_32.m128_i32[1] = 1070386381;
            vector_32.m128_i32[2] = 1070386381;
            vector_32.m128_i32[3] = 1070386381;
            vector_31.m128_i32[0] = 1067450368;
            vector_31.m128_i32[1] = 1067450368;
            vector_31.m128_i32[2] = 1067450368;
            vector_31.m128_i32[3] = 1067450368;
            vector_30 = (Vec128)LOW32(amount_60);
            if (absolute_value_camera_4 > 0.69813168) {
                vector_34.m128_i32[0] = 1065353216;
                vector_34.m128_i32[1] = 1065353216;
                vector_34.m128_i32[2] = 1065353216;
                vector_34.m128_i32[3] = 1065353216;
                vector_35.m128_i32[0] = -1082130432;
                vector_35.m128_i32[1] = -1082130432;
                vector_35.m128_i32[2] = -1082130432;
                vector_35.m128_i32[3] = -1082130432;
                first_person_int_2f411c = v_blendvps(vector_35, vector_34, v_cmpltss((Vec128)vector_54.m128_u32[0], (Vec128)0)).m128_u32[0];
            }
        }
        vector_40 = (Vec128)LOW32(amount_61);
        vector_36 = (Vec128)0x41000000u;
        vector_37 = (Vec128)0x40800000u;
        vector_38 = (Vec128)0x40200000u;
        vector_39 = AS(Vec128, 0u);
        vector_40.m128_f32[0] = (float)(vector_33.m128_f32[0] * amount_61) + -1.0;
        vector_41 = (Vec128)LOW32(amount_59);
        vector_41.m128_f32[0] = amount_59 + -2.3;
        vector_42 = (Vec128)(uint32)wide_7;
        vector_42.m128_f32[0] = *(float *)&wide_7 + -1.5;
        if (*((uint8 *)pointer_12 + 50)) {
            if (*((uint8 *)pointer_12 + 51)) {
                if (!BYTE9(camera_probe_info)) {
                    amount_60 = vector_30.m128_f32[0];
                    amount_61 = (float)(vector_33.m128_f32[0] * amount_61) + -1.0;
                    *(float *)&wide_7 = amount_59 + -2.3;
                    amount_59 = vector_42.m128_f32[0];
                    absolute_value_camera_5 = absolute_value_camera(*(float *)&follow_camera_slip_values);
                    vector_36 = (Vec128)0x41000000u;
                    vector_38 = (Vec128)0x40200000u;
                    vector_37 = (Vec128)0x40800000u;
                    vector_42 = (Vec128)LOW32(amount_59);
                    vector_41 = (Vec128)(uint32)wide_7;
                    vector_33 = (Vec128)0x3F000000u;
                    vector_32.m128_i32[0] = 1070386381;
                    vector_32.m128_i32[1] = 1070386381;
                    vector_32.m128_i32[2] = 1070386381;
                    vector_32.m128_i32[3] = 1070386381;
                    vector_31.m128_i32[0] = 1067450368;
                    vector_31.m128_i32[1] = 1067450368;
                    vector_31.m128_i32[2] = 1067450368;
                    vector_31.m128_i32[3] = 1067450368;
                    vector_40 = (Vec128)LOW32(amount_61);
                    vector_30 = (Vec128)LOW32(amount_60);
                    vector_39 = AS(Vec128, 0u);
                    if (absolute_value_camera_5 < 8.0) {
                        vector_39 = (Vec128)LOW32(amount_58);
                        vector_39.m128_f32[0] = amount_58 + *(float *)&first_person_int_2f4108;
                    }
                }
            }
        }
        vector_38.m128_i32[0] = minf(vector_38.m128_f32[0], vector_40.m128_f32[0]);
        vector_36.m128_i32[0] = minf(vector_36.m128_f32[0], vector_41.m128_f32[0]);
        vector_37.m128_i32[0] = minf(vector_37.m128_f32[0], vector_42.m128_f32[0]);
        first_person_int_2f4108 = vector_39.m128_i32[0];
        vector_43 = v_cmpltss(vector_40, (Vec128)0);
        value_14 = 1065353216;
        vector_44 = v_cmpltss(vector_41, (Vec128)0);
        vector_45 = v_cmpltss(vector_42, (Vec128)0);
        value_15 = 1065353216;
        if (vector_39.m128_f32[0] < vector_33.m128_f32[0])
            value_15 = 0;
        vector_46 = v_andnps(vector_44, vector_36);
        *(uint64 *)&amount_25 = v_andnps(vector_45, vector_37).m128_u64[0];
        vector_47 = v_andnps(vector_43, vector_38);
        vector_48.m128_i32[0] = 0x40000000;
        vector_48.m128_i32[1] = 0x40000000;
        vector_48.m128_i32[2] = 0x40000000;
        vector_48.m128_i32[3] = 0x40000000;
        vector_49.m128_i32[0] = 1074580685;
        vector_49.m128_i32[1] = 1074580685;
        vector_49.m128_i32[2] = 1074580685;
        vector_49.m128_i32[3] = 1074580685;
        smooth_value_toward_3 = smooth_value_toward((float *)&first_person_int_2f410c, *(double *)&value_15,
                                                    *(double *)v_blendvps(vector_49, vector_48, v_cmpless(vector_33, vector_39)).m128_u64);
        if (vector_30.m128_f32[0] <= 0.40000001)
            value_14 = 0;
        pointer_7 = (int16 *)((char *)&first_person_data_27cf10 + smooth_value_toward_3);
        smooth_value_toward((float *)&first_person_int_2f4114, *(double *)&value_14,
                            *(double *)v_blendvps(vector_32, vector_31, v_cmpltss((Vec128)0x3ECCCCCDu, vector_30)).m128_u64);
        if (vector_30.m128_f32[0] <= amount_26) {
            if (*(float *)&first_person_int_2f410c < 0.0099999998)
                first_person_int_2f4110 = 1065353216;
        } else {
            vector_50.m128_i32[0] = 1065353216;
            vector_50.m128_i32[1] = 1065353216;
            vector_50.m128_i32[2] = 1065353216;
            vector_50.m128_i32[3] = 1065353216;
            vector_51.m128_i32[0] = -1082130432;
            vector_51.m128_i32[1] = -1082130432;
            vector_51.m128_i32[2] = -1082130432;
            vector_51.m128_i32[3] = -1082130432;
            smooth_value_toward(
                (float *)&first_person_int_2f4110,
                *(double *)v_blendvps(vector_51, vector_50, v_cmpltss((Vec128)0, (Vec128) * ((uint32 *)pointer_6 + 11))).m128_u64,
                AS_DOUBLE(0x40000000));
        }
        value_16 = *pointer_7;
        HIGH32(amount_36) = vector_47.m128_i32[1];
        amount_27 = *(float *)&amount_25 * 0.40000001;
        value_17 = pointer_7[7] - value_16;
        amount_28 = (float)value_16;
        value_18 = pointer_7[1];
        amount_29 = (float)value_17;
        amount_30 = (float)value_18;
        value_19 = pointer_7[8] - value_18;
        value_20 = pointer_7[2];
        amount_31 = (float)value_19;
        amount_32 = (float)value_20;
        amount_33 = (float)(pointer_7[9] - value_20);
        value_21 = pointer_7[10];
        amount_34 =
            (float)(vector_55.m128_f32[0] * (float)(0.0099999998 * (float)pointer_7[3])) + (float)(vector_46.m128_f32[0] * 0.34999999);
        amount_35 = (float)pointer_7[4];
        value_22 = pointer_7[5];
        LOW32(wide_5) = vector_55.m128_i32[1];
        *(uint64 *)((char *)&wide_5 + 4) = JOIN64(vector_55.m128_u32[3], vector_55.m128_u32[1]);
        HIGH32(wide_5) = vector_55.m128_i32[3];
        wide_7 = wide_5;
        *(float *)&amount_36 = (float)(vector_55.m128_f32[1] * (float)(0.0099999998 * amount_35)) + (float)(vector_47.m128_f32[0] * 0.25);
        HIGH32(amount_37) = HIGH32(amount_25);
        *(float *)&amount_37 = *(float *)&amount_25 * 0.2;
        amount_59 = (float)value_22;
        amount_61 = *(float *)&amount_36;
        amount_60 = (float)(value_21 - value_22);
        amount_58 = *(float *)&amount_25 * 0.2;
        value_23 = 1;
        vector_54 = vector_46;
        vector_53 = vector_47;
        *(float *)&current_camera_subject_length_3 = amount_28;
        amount_45 = amount_29;
        amount_46 = amount_30;
        amount_47 = amount_31;
        amount_48 = amount_32;
        amount_49 = amount_33;
        amount_50 = *(float *)&amount_25 * 0.40000001;
        amount_51 = amount_34;
        while (value_23 >= 0) {
            pointer_8 = &first_person_int_2f4118;
            if (!value_23)
                pointer_8 = &first_person_int_2f410c;
            value_24 = (uint32)*pointer_8;
            smoothstep_unit_2 = ((float (*)())smoothstep_unit)(*(float *)&value_24, amount_37, amount_36, amount_25, AS_DOUBLE(1065353216));
            if (*((uint8 *)pointer_6 + 49)) {
                amount_40 = 0.0;
            } else {
                vector_52.m128_i32[0] = 1065353216;
                vector_52.m128_i32[1] = 1065353216;
                vector_52.m128_i32[2] = 1065353216;
                vector_52.m128_i32[3] = 1065353216;
                *(uint64 *)&amount_40 = v_subps(vector_52, (Vec128)(uint64)first_person_long_2f40f8).m128_u64[0];
                LOW32(amount_41) = HIGH32(amount_40);
                HIGH32(amount_41) = HIGH32(amount_40);
                amount_36 = amount_41;
                *(float *)&amount_40 = *((float *)&amount_40 + 1) * *(float *)&amount_40;
            }
            HIGH32(amount_25) = HIGH32(value_24);
            *(float *)&amount_25 = *(float *)&value_24 * *(float *)&amount_40;
            pointer_9 = &first_person_int_2f411c;
            amount_42 = amount_38;
            value_25 = smoothstep_unit_2 - 1;
            if (!smoothstep_unit_2) {
                *(uint64 *)&amount_42 = (uint32)first_person_int_2f4114;
                smoothstep_unit_2 =
                    ((float (*)())smoothstep_unit)(*(float *)&first_person_int_2f4114, amount_40, amount_36, amount_25, amount_38);
                pointer_9 = &first_person_int_2f4110;
            }
            amount_43 = *(float *)pointer_9;
            amount_52 =
                (float)((float)(0.0099999998 * (float)((float)(amount_29 * *(float *)&amount_42) + amount_39)) * vector_55.m128_f32[0]) +
                vector_46.m128_f32[0];
            amount_53 = amount_43 * (float)((float)((float)(0.0099999998 * (float)((float)(amount_31 * *(float *)&amount_42) + amount_30)) *
                                                    *(float *)&wide_7) +
                                            vector_47.m128_f32[0]);
            amount_54 = (float)(0.0099999998 * (float)((float)(amount_33 * *(float *)&amount_42) + amount_32)) + amount_27;
            *(uint64 *)&amount_36 = LOW32(amount_60);
            amount_55 = amount_34 * (float)(*(float *)&amount_38 - *(float *)&amount_42);
            amount_56 = (float)(*(float *)&amount_38 - *(float *)&amount_42) * (float)(amount_43 * amount_61);
            HIGH32(amount_37) = HIGH32(amount_42);
            *(float *)&amount_37 = (float)(0.0099999998 * (float)((float)(amount_60 * *(float *)&amount_42) + amount_59)) + amount_58;
            amount_57 = *(float *)&amount_37;
            if (*(float *)&amount_25 > 0.001) {
                *(uint64 *)&amount_37 = HIGH32(((int128 *)&follow_camera_pose)[4 * (smoothstep_unit_2 != 0) + 1]);
                HIGH32(amount_36) = 0;
                *(float *)&amount_36 =
                    0.0099999998 * (float)((float)((float)(pointer_7[11] - pointer_7[6]) * *(float *)&amount_42) + (float)pointer_7[6]);
                smooth_camera_offsets(pointer_11, &amount_52, amount_25, *(float *)&amount_37, amount_36);
                amount_34 = amount_51;
                amount_27 = amount_50;
                amount_33 = amount_49;
                amount_32 = amount_48;
                amount_31 = amount_47;
                amount_30 = amount_46;
                amount_29 = amount_45;
                vector_47.m128_i32[0] = vector_53.m128_i32[0];
                vector_46.m128_i32[0] = vector_54.m128_i32[0];
                pointer_6 = pointer_12;
            }
            value_23 = value_25;
        }
    }
    pointer_10 = pointer_11;
    update_speed_camera_effects((uint32 *)pointer_6, value_26, pointer_11);
    *(uint64 *)&amount_44 = *((uint32 *)pointer_10 + 3);
    pointer_10[6] = minf(pointer_10[6], 115.0);
    wrap_angle_signed(amount_44);
    pointer_10[3] = *(float *)&amount_44;
}

// Reads a camera preset row and computes its offset for the current view size.
void compute_camera_preset_pose(int64 arg_1, float *pointer_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4, current_camera_subject_height, current_camera_subject_length,
        current_camera_subject_length_2, vector_5, vector_6, current_camera_probe_info, vector_7, vector_8, vector_9, vector_10;
    Vec128 vector_11, vector_12, vector_13, vector_14, vector_15, vector_16, vector_17;
    int64 value_1, value_4;
    double cosine_radians_2, cosine_radians_3, amount_9, amount_10, current_camera_subject_length_3;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_11, amount_12, project_to_screen_height_2;
    uint64 value_2;
    char value_3, value_5;
    uint32 value_6, value_10;
    int value_7, value_9, value_11;
    uint32 value_8;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    vector_2.m128_i32[0] = 1055286886;
    vector_2.m128_i32[1] = 1055286886;
    vector_2.m128_i32[2] = 1055286886;
    vector_2.m128_i32[3] = 1055286886;
    value_1 = 16LL * (uint32)arg_1;
    HIGH32(cosine_radians_2) = vector_1.m128_i32[1];
    *(float *)&cosine_radians_2 = (float)*(int16 *)((char *)&first_person_data_27ce10 + value_1) * 0.0099999998;
    vector_3 = vector_1;
    vector_3.m128_f32[0] = (float)*(int16 *)((char *)&first_person_data_27ce10 + value_1 + 2) * 0.0099999998;
    vector_4 = v_mulps(v_cvtdq2ps((Vec128)v_pmovsxwd((Vec128) * (uint32 *)((char *)&first_person_data_27ce10 + value_1 + 4))),
                       (Vec128)first_person_block_2418e0);
    current_camera_subject_height = (Vec128)(uint32)camera_subject_height;
    current_camera_subject_height.m128_i32[1] = camera_probe_info;
    current_camera_subject_height.m128_u64[0] = v_divps(current_camera_subject_height, (Vec128)first_person_block_240f90).m128_u64[0];
    current_camera_subject_length = (Vec128)(uint32)camera_subject_length;
    *(uint64 *)&current_camera_subject_length_3 = (uint32)camera_subject_length;
    current_camera_subject_length.m128_f32[0] = *(float *)&camera_subject_length / 1.5;
    amount_1 = maxf(current_camera_subject_height.m128_f32[0], current_camera_subject_height.m128_f32[1]);
    current_camera_subject_length_2 = current_camera_subject_length;
    current_camera_subject_length_2.m128_f32[1] = amount_1;
    value_2 = v_blendvps(v_minps((Vec128)0x4120000041000000uLL, current_camera_subject_length_2), vector_2,
                         v_cmpltps(current_camera_subject_length_2, vector_2))
                  .m128_u64[0];
    if (BYTE10(camera_probe_info)) {
        if ((uint32)arg_1 <= 2) {
        LABEL_3:
            amount_2 = *((float *)&value_2 + 1);
            if ((uint32)arg_1 == 2) {
                LOW32(value_2) = 1065353216;
                amount_2 = maxf(*((float *)&value_2 + 1), 1.0);
            }
            amount_3 = vector_3.m128_f32[0] * *(float *)&value_2;
            *pointer_1 = *(float *)&cosine_radians_2 * amount_2;
            goto LABEL_38;
        }
        value_4 = 0x3F8000003F800000LL;
        value_6 = vector_4.m128_u32[1];
        value_3 = 1;
        goto LABEL_15;
    }
    if (!BYTE8(camera_probe_info))
        goto LABEL_11;
    value_3 = 1;
    value_10 = vector_4.m128_u32[1];
    value_4 = 0x3F8000003F800000LL;
    if ((arg_1 & 0x7FFFFFFE) == 8 || (uint32)arg_1 == 3)
        goto LABEL_16;
    value_5 = 1;
    if ((uint32)arg_1 != 5) {
    LABEL_11:
        if (BYTE9(camera_probe_info) == 0 || (arg_1 & 0x7FFFFFFE) != 8 && (uint32)arg_1 != 3 || *(float *)&camera_probe_info > 10.0) {
            if ((uint32)arg_1 < 3)
                goto LABEL_3;
        } else if (*(float *)&camera_subject_length <= 2.4000001) {
            value_4 = 0x3F8000003F800000LL;
            value_6 = vector_4.m128_u32[1];
            value_3 = 0;
        LABEL_15:
            value_10 = value_6;
        LABEL_16:
            value_5 = 1;
            goto LABEL_17;
        }
        vector_13.m128_i32[0] = vector_4.m128_i32[1];
        *(uint64 *)((char *)vector_13.m128_u64 + 4) = JOIN64(vector_4.m128_u32[3], vector_4.m128_u32[1]);
        vector_13.m128_i32[3] = vector_4.m128_i32[3];
        vector_14.m128_i32[0] = 1109393408;
        vector_14.m128_i32[1] = 1109393408;
        vector_14.m128_i32[2] = 1109393408;
        vector_14.m128_i32[3] = 1109393408;
        value_5 = 0;
        value_3 = 0;
        vector_15 = vector_13;
        vector_15.m128_f32[0] = vector_4.m128_f32[1] + (float)BYTE12(camera_probe_info);
        vector_16 = (Vec128)0x42B40000u;
        vector_16.m128_i32[0] = minf(90.0, vector_15.m128_f32[0]);
        value_10 = v_blendvps(vector_16, vector_14, v_cmpltss(vector_15, (Vec128)0x42200000u)).m128_u32[0];
        value_4 = value_2;
    }
LABEL_17:
    amount_4 = 0.0;
    if (BYTE9(camera_probe_info))
        amount_4 = 0.34999999;
    if (!value_5)
        amount_4 = 0.0;
    amount_5 = *((float *)&value_4 + 1);
    amount_6 = vector_3.m128_f32[0] * *(float *)&value_4;
    vector_5 = vector_3;
    vector_5.m128_f32[0] = amount_6;
    vector_17 = vector_5;
    if (WORD4(camera_probe_info) && *(float *)&camera_subject_length < 1.2 && vector_3.m128_f32[0] > 1.39) {
        vector_5.m128_i32[0] = maxf(amount_6, 1.868);
        vector_17 = vector_5;
    }
    amount_7 = (float)(*(float *)&camera_subject_height + 0.47999999) + amount_4;
    if (!value_3) {
        vector_6 = vector_17;
        vector_6.m128_i32[0] = maxf(vector_17.m128_f32[0], *(float *)&camera_subject_length + 0.18000001);
        vector_17.m128_u64[0] = v_blendvps(vector_6, vector_17, v_cmpnless((Vec128)(uint32)camera_subject_length, vector_3)).m128_u64[0];
    }
    amount_8 = maxf(*(float *)&cosine_radians_2 * amount_5, amount_7);
    HIGH32(cosine_radians_3) = vector_1.m128_i32[1];
    *(float *)&cosine_radians_3 = amount_8;
    if (value_5) {
        LOW32(amount_10) = vector_4.m128_i32[0];
        if (((uint32)arg_1 != 8) | (uint8)value_3 ^ 1) {
            vector_9.m128_f32[0] = amount_8;
        } else {
            LOW8(value_1) = BYTE10(camera_probe_info) == 0;
            current_camera_probe_info = (Vec128)(uint32)camera_probe_info;
            current_camera_probe_info.m128_i32[1] = camera_subject_length;
            value_7 = 1062333317;
            vector_9.m128_i32[1] = 1062333317;
            vector_9.m128_i32[2] = 1062333317;
            vector_9.m128_i32[3] = 1062333317;
            vector_7 = v_divps(current_camera_probe_info, v_blendvps((Vec128)0x3FC666663FD33333uLL, (Vec128)first_person_block_241c50,
                                                                     (Vec128)v_pslld(v_pbroadcastb((Vec128)(uint32)value_1), 31)));
            vector_7.m128_i32[0] = maxf(vector_7.m128_f32[0], vector_7.m128_f32[1]);
            vector_8 = (Vec128)0x3FA8F5C3u;
            vector_8.m128_i32[0] = minf(1.3200001, vector_7.m128_f32[0]);
            vector_9.m128_i32[0] =
                maxf(amount_8 * v_blendvps(vector_8, vector_9, v_cmpltss(vector_7, (Vec128)0x3F51EB85u)).m128_f32[0], amount_7);
        }
    } else {
        *(float *)&value_8 = 0.89999998 - vector_3.m128_f32[0];
        arctangent_of_pair(AS_DOUBLE(value_8), cosine_radians_2);
        amount_11 = vector_4.m128_f32[0] - *(float *)&value_8;
        amount_12 = (float)(0.60000002 * *(float *)&current_camera_subject_length_3) - vector_17.m128_f32[0];
        value_9 = 11;
        value_11 = first_person_int_2f3fc0;
        do {
            vector_10 = (Vec128)LOW32(amount_12);
            *(double *)vector_9.m128_u64 = cosine_radians_3;
            arctangent_of_pair(AS_DOUBLE((uint64)LOW32(amount_12)), cosine_radians_3);
            vector_10.m128_f32[0] = amount_12 + amount_11;
            vector_11 = (Vec128)0x3EA0D97Cu;
            vector_12.m128_i32[0] = -1085730853;
            vector_12.m128_i32[1] = -1085730853;
            vector_12.m128_i32[2] = -1085730853;
            vector_12.m128_i32[3] = -1085730853;
            --value_9;
            vector_11.m128_i32[0] = minf(0.31415927, amount_12 + amount_11);
            *(uint64 *)&amount_9 = v_blendvps(vector_11, vector_12, v_cmpltss(vector_10, (Vec128)0xBF490FDB)).m128_u64[0];
            amount_10 = amount_9;
            if (!value_9)
                break;
            project_to_screen_height_2 =
                project_to_screen_height(*(double *)vector_9.m128_u64, *(double *)vector_17.m128_u64, AS_DOUBLE(value_11), amount_9);
            *(uint64 *)&cosine_radians_3 = vector_9.m128_u32[0];
            *(float *)&cosine_radians_3 = vector_9.m128_f32[0] * 1.08;
        } while (project_to_screen_height(AS_DOUBLE((uint64)vector_9.m128_u32[0]), *(double *)vector_17.m128_u64,
                                          current_camera_subject_length_3, amount_10) < 0.039999999 ||
                 project_to_screen_height_2 < 0.0 || project_to_screen_height_2 > 0.95999998);
    }
    vector_4.m128_i32[0] = LOW32(amount_10);
    amount_3 = vector_17.m128_f32[0];
    *pointer_1 = vector_9.m128_f32[0];
    vector_4.m128_i32[1] = value_10;
LABEL_38:
    pointer_1[1] = amount_3;
    *((uint64 *)pointer_1 + 1) = vector_4.m128_u64[0];
}

// Probably: computes camera sway and offsets from movement speed. Careful: this C does not know where the
// original gets rcx, xmm4_8, xmm5, xmm5_4, xmm5_8 from; the ELF uses the exact code.
int64 update_vehicle_camera_motion(uint32 *pointer_1, uint32 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_3, value_6, result, value_8, value_9, sine_radians_2, value_10, value_12;
    double cosine_radians_2, amount_2, cosine_radians_3, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10,
        amount_11, amount_12, amount_13;
    double amount_14, amount_15, amount_17, smoothstep_unit_2, amount_18, amount_19, amount_20, cosine_radians_4, amount_23,
        cosine_radians_5, amount_25, absolute_value_camera_2, amount_26, amount_28;
    double smoothstep_unit_3, amount_29, smoothstep_unit_4, amount_31, amount_32, amount_33;
    Vec128 vector_1, vector_2, vector_3, current_follow_camera_flat_speed, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9,
        vector_10, vector_11, vector_12, vector_13;
    Vec128 vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23;
    int value_4, value_5;
    float amount_1, amount_16, amount_21, amount_22, amount_24, amount_27, amount_30, amount_34, absolute_value_camera_4, amount_35,
        amount_36, amount_37, amount_38;
    int128 wide_1, wide_2, wide_3;
    uint8 value_7;
    uint64 value_11;
    bool absolute_value_camera_3;
    char *text_1;
    uint8 *sine_radians_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    amount_3 = 0;
    amount_4 = 0;
    amount_5 = 0;
    amount_6 = 0;
    amount_7 = 0;
    amount_8 = 0;
    amount_9 = 0;
    amount_14 = 0;
    amount_15 = 0;
    memset_zero(vector_4);
    amount_17 = 0;
    amount_19 = 0;
    memset_zero(vector_7);
    value_10 = 0;
    amount_26 = 0;
    amount_27 = 0;
    amount_29 = 0;
    amount_30 = 0;
    amount_31 = 0;
    amount_32 = 0;
    *(uint64 *)&cosine_radians_2 = pointer_1[2];
    value_2 = pointer_1[1];
    vector_1 = (Vec128)*pointer_1;
    value_3 = 16LL * arg_1;
    value_4 = *(int16 *)((char *)&first_person_data_27ce10 + value_3 + 10);
    value_5 = *(int16 *)((char *)&first_person_data_27ce10 + value_3 + 12);
    if (sqrtf((float)(*(float *)&value_2 * *(float *)&value_2) + (float)(*(float *)&cosine_radians_2 * *(float *)&cosine_radians_2)) <=
        0.050000001) {
        amount_1 = *((float *)&follow_camera_slip_values + 1);
        *(uint64 *)&amount_2 = DWORD1(follow_camera_slip_values);
    } else {
        arctangent_of_pair(AS_DOUBLE(value_2 ^ 0x8000000080000000LL), cosine_radians_2);
        amount_1 = *((float *)&follow_camera_slip_values + 1);
        *(uint64 *)&amount_2 = value_2 ^ 0x8000000080000000LL;
    }
    sine_radians(*(float *)&amount_2, cosine_radians_2);
    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    cosine_radians_3 = ((double (*)())cosine_radians)(pointer_1, arg_1, amount_2, *(float *)&cosine_radians_2, amount_2);
    vector_2 = vector_1;
    vector_2.m128_f32[0] = vector_1.m128_f32[0] + *(float *)&first_person_int_2f40a8;
    vector_3 = vector_2;
    vector_3.m128_f32[0] = (float)(vector_1.m128_f32[0] + *(float *)&first_person_int_2f40a8) + -10.0;
    first_person_int_2f40a8 = v_blendvps(vector_2, vector_3, v_cmpltss((Vec128)0x41200000u, vector_2)).m128_u32[0];
    vector_2.m128_i32[1] = HIGH32(amount_2);
    vector_2.m128_f32[0] = *(float *)&amount_2 - amount_1;
    wrap_angle_signed(*(double *)vector_2.m128_u64);
    vector_2.m128_f32[0] = (float)(*(float *)&amount_2 - amount_1) / vector_1.m128_f32[0];
    smooth_value_toward((float *)&follow_camera_slip_values + 2, *(double *)vector_2.m128_u64, AS_DOUBLE(1092616192));
    DWORD1(follow_camera_slip_values) = LOW32(amount_2);
    smooth_value_toward((float *)&follow_camera_state, amount_3, amount_4);
    smooth_value_toward((float *)&follow_camera_state + 1, cosine_radians_3, amount_5);
    vector_2.m128_u64[0] = pointer_1[4];
    vector_2.m128_f32[0] = vector_2.m128_f32[0] / vector_1.m128_f32[0];
    smooth_value_toward((float *)&vehicle_camera_side_speed, *(double *)vector_2.m128_u64, AS_DOUBLE(1086324736));
    vector_2.m128_u64[0] = pointer_1[5];
    vector_2.m128_f32[0] = vector_2.m128_f32[0] / vector_1.m128_f32[0];
    smooth_value_toward((float *)&vehicle_camera_forward_speed, *(double *)vector_2.m128_u64, amount_6);
    smooth_value_toward((float *)&first_person_int_2f40b4, amount_7, amount_8);
    smooth_value_toward((float *)&first_person_int_2f40b8, cosine_radians_3, amount_9);
    follow_camera_flat_speed = sqrtf((float)(*(float *)&vehicle_camera_side_speed * *(float *)&vehicle_camera_side_speed) +
                                     (float)(*(float *)&vehicle_camera_forward_speed * *(float *)&vehicle_camera_forward_speed));
    vector_2.m128_i32[1] = HIGH32(cosine_radians_3);
    vector_2.m128_f32[0] = (float)((float)(*(float *)&cosine_radians_3 * *((float *)pointer_1 + 5)) -
                                   (float)(*(float *)&amount_2 * *((float *)pointer_1 + 4))) /
                           vector_1.m128_f32[0];
    smooth_value_toward((float *)&follow_camera_slip_values, *(double *)vector_2.m128_u64, AS_DOUBLE(1090519040));
    current_follow_camera_flat_speed = (Vec128)(uint32)follow_camera_flat_speed;
    if (*(float *)&follow_camera_flat_speed > 1.0) {
        *(uint64 *)&amount_10 = wide_1 ^ (uint32)vehicle_camera_side_speed;
        arctangent_of_pair(amount_10, AS_DOUBLE(vehicle_camera_forward_speed));
        amount_2 = amount_10;
    }
    if (*((float *)pointer_1 + 8) >= 8.0) {
        *(uint64 *)&amount_11 = pointer_1[3];
        amount_36 = vector_1.m128_f32[0];
        wide_3 = wide_1;
        amount_38 = *(float *)&amount_2;
        amount_37 = current_follow_camera_flat_speed.m128_f32[0];
        arccosine_clamped(amount_11);
        current_follow_camera_flat_speed = (Vec128)current_follow_camera_flat_speed.m128_u32[0];
        *(uint64 *)&amount_2 = LOW32(amount_2);
        vector_1.m128_u64[0] = vector_1.m128_u32[0];
    }
    *(uint64 *)&amount_12 = wide_1 ^ (uint32)first_person_int_2f40b4;
    arctangent_of_pair(amount_12, AS_DOUBLE(first_person_int_2f40b8));
    HIGH32(amount_12) = HIGH32(amount_2);
    *(float *)&amount_12 = *(float *)&amount_2 - *(float *)&amount_12;
    wrap_angle_signed(amount_12);
    *((float *)&follow_camera_slip_values + 3) =
        *(float *)&amount_12 * AS_FLOAT(v_cmpltss((Vec128)0x3F800000u, current_follow_camera_flat_speed).m128_u32[0] & 0x3F800000);
    value_6 = (uint32)first_person_int_2f40d0;
    HIGH32(amount_12) = HIGH32(amount_2);
    *(float *)&amount_12 = *(float *)&amount_2 - *(float *)&first_person_int_2f40d0;
    wrap_angle_signed(amount_12);
    amount_13 = 0.0;
    amount_16 = *(float *)&value_6 +
                ((float (*)())approach_value_exponential)(0.0, amount_12, 8.0, *(double *)vector_1.m128_u64, amount_14, amount_15, 0.0);
    HIGH32(amount_12) = HIGH32(value_6);
    *(float *)&amount_12 = amount_16;
    wrap_angle_signed(amount_12);
    first_person_int_2f40d0 = LOW32(amount_16);
    if (!BYTE9(camera_probe_info)) {
        vector_5 = (Vec128)0x3EFA35DDu;
        vector_6.m128_i32[0] = -1090898467;
        vector_6.m128_i32[1] = -1090898467;
        vector_6.m128_i32[2] = -1090898467;
        vector_6.m128_i32[3] = -1090898467;
        vector_5.m128_i32[0] = minf(0.48869219, vector_4.m128_f32[0]);
        *(uint64 *)&amount_13 = v_blendvps(vector_5, vector_6, v_cmpltss(vector_4, (Vec128)0xBEFA35DD)).m128_u64[0];
    }
    smooth_value_toward((float *)&follow_camera_speed_blend, amount_13, AS_DOUBLE(1079613850));
    AT(uint128, arg_2, 12) = 0u;
    *(uint128 *)arg_2 = 0u;
    AT(uint32, arg_2, 28) = 1065353216;
    if (BYTE9(camera_probe_info)) {
        result = smooth_value_toward((float *)&first_person_int_2f40d8, 0.0, AS_DOUBLE(1065353216));
        camera_shake_impact_amount = 0;
        first_person_int_2f40ec = 0;
        vehicle_camera_motion_offsets = 0u;
    } else {
        wide_3 = wide_1;
        smoothstep_unit_2 = ((float (*)())smoothstep_unit)((float)(*(float *)&follow_camera_flat_speed + -15.0) / 40.0, 3.4000001, 0.0,
                                                           *(double *)vector_1.m128_u64, amount_17, (float)value_4 * 0.0099999998,
                                                           0.0099999998, (float)value_5);
        smooth_value_toward((float *)&first_person_int_2f40ec, smoothstep_unit_2, AS_DOUBLE(1069547520));
        value_7 = *((uint8 *)pointer_1 + 52);
        if (!value_7 || first_person_byte_2f41c6)
            LOW32(amount_18) =
                ((float (*)())approach_value_exponential)(AS_DOUBLE((uint64)DWORD2(vehicle_camera_motion_offsets)), 0.0, 3.0,
                                                          *(double *)vector_1.m128_u64, amount_18, amount_19, AS_DOUBLE(1008981770));
        DWORD2(vehicle_camera_motion_offsets) = LOW32(amount_18);
        first_person_byte_2f41c6 = value_7;
        amount_36 = vector_1.m128_f32[0];
        amount_37 = (float)value_5 * 0.0099999998;
        HIGH32(amount_20) = HIGH32(value_1);
        *(float *)&amount_20 = (float)value_7;
        smooth_value_toward((float *)&vehicle_camera_motion_offsets + 1, amount_20,
                            AS_DOUBLE((uint64)first_person_data_243a58[value_7 == 0]));
        smooth_value_toward((float *)&vehicle_camera_motion_offsets + 3, AS_DOUBLE((uint64)DWORD2(vehicle_camera_motion_offsets)),
                            AS_DOUBLE(1099956224));
        wide_2 = DWORD1(vehicle_camera_motion_offsets);
        vector_8 = (Vec128)HIGH32(vehicle_camera_motion_offsets);
        amount_21 = *(float *)&first_person_int_2f40ec;
        value_8 = (uint32)first_person_int_2f40a8;
        text_1 = (char *)&first_person_data_27ceb5;
        value_9 = 0;
        amount_22 = vector_7.m128_f32[0] * (float)((float)(*(float *)&first_person_int_2f40ec * 0.2) +
                                                   (float)((float)(*((float *)&vehicle_camera_motion_offsets + 3) * 0.60000002) +
                                                           *((float *)&vehicle_camera_motion_offsets + 1)));
        while (value_9 != 5) {
            HIGH32(cosine_radians_4) = HIGH32(value_8);
            *(float *)&cosine_radians_4 = *(float *)&value_8 * (float)(uint8) * (text_1 - 5);
            HIGH32(amount_23) = 0;
            *(float *)&amount_23 = (float)(0.62831855 * *(float *)&cosine_radians_4) + (float)(0.1 * (float)(uint8) * (text_1 - 2));
            sine_radians_2 = sine_radians(*(float *)&amount_23, cosine_radians_4);
            cosine_radians_5 = amount_23;
            *(float *)&amount_23 = (float)(0.62831855 * (float)(*(float *)&value_8 * (float)*(uint8 *)(sine_radians_2 - 4))) +
                                   (float)(0.1 * (float)*(uint8 *)(sine_radians_2 - 1));
            sine_radians_3 = (uint8 *)sine_radians(*(float *)&amount_23, cosine_radians_5);
            amount_24 = (float)(*(float *)&cosine_radians_5 * 0.5) + (float)(0.30000001 * *(float *)&amount_23);
            HIGH32(cosine_radians_5) = HIGH32(value_8);
            *(float *)&cosine_radians_5 = *(float *)&value_8 * (float)*(sine_radians_3 - 3);
            *(float *)&amount_23 = (float)(0.62831855 * *(float *)&cosine_radians_5) + (float)(0.1 * (float)*sine_radians_3);
            text_1 = (char *)(sine_radians(*(float *)&amount_23, cosine_radians_5) + 6);
            vector_23.m128_f32[value_10] = amount_22 * (float)((float)(*(float *)&amount_23 * 0.2) + amount_24);
            value_9 = value_10 + 1;
        }
        vector_10 = (Vec128)0x3F800000u;
        vector_9 = vector_8;
        vector_9.m128_f32[0] = (float)(*(float *)&wide_2 * 0.64999998) + (float)(vector_8.m128_f32[0] * 0.55000001);
        vector_10.m128_i32[0] = minf(1.0, vector_9.m128_f32[0]);
        *(uint64 *)&amount_25 = v_andnps(v_cmpltss(vector_9, (Vec128)0), vector_10).m128_u64[0];
        vector_11.m128_u64[1] = *((uint64 *)&wide_2 + 1);
        vector_11.m128_f32[0] = (float)(vector_8.m128_f32[0] * 1.8) + (float)(*(float *)&wide_2 * 0.60000002);
        *(float *)arg_2 = (float)((float)(vector_7.m128_f32[0] * 6.0) * amount_21) +
                          (float)((float)(minf(1.0, vector_7.m128_f32[0]) * 3.0) * *(float *)&amount_25);
        vector_12 = v_blendps(vector_7, (Vec128)(*(int128 *)0x241DE0LL), 14);
        vector_11.m128_f32[1] = (float)(amount_34 * 0.025) - (float)((float)(vector_7.m128_f32[0] * 0.40000001) * vector_8.m128_f32[0]);
        AT(Vec128, arg_2, 4) = v_mulps(vector_12, v_shufps(vector_11, vector_23, 52));
        AT(uint64, arg_2, 20) =
            v_mulps((Vec128) * (uint64 *)((char *)vector_23.m128_u64 + 4), (Vec128)first_person_block_240d80).m128_u64[0];
        HIGH32(absolute_value_camera_2) = 0;
        *(float *)&absolute_value_camera_2 = absolute_value_camera(*((float *)&follow_camera_slip_values + 3)) / 0.017453292;
        vector_13 = (Vec128)LOW32(amount_36);
        vector_13.m128_f32[0] = amount_36 * 0.27925268;
        vector_22 = vector_13;
        amount_28 = 0.0;
        if (*(float *)&absolute_value_camera_2 < 120.0 && !first_person_byte_2f41c5) {
            smoothstep_unit_3 = ((float (*)())smoothstep_unit)((float)(*(float *)&absolute_value_camera_2 + -12.0) / 18.0,
                                                               vector_12.m128_f32[0], absolute_value_camera_2, *(double *)&wide_2,
                                                               amount_26, amount_27, *(float *)&amount_25, vector_10.m128_f32[0]);
            smoothstep_unit_4 = ((float (*)())smoothstep_unit)((float)(*(float *)&follow_camera_flat_speed + -8.0) * 0.25,
                                                               *(float *)&smoothstep_unit_3, absolute_value_camera_2, *(double *)&wide_2,
                                                               amount_29, amount_30, *(float *)&amount_25, vector_10.m128_f32[0]);
            HIGH32(amount_28) = HIGH32(smoothstep_unit_3);
            *(float *)&amount_28 = *(float *)&smoothstep_unit_3 * *(float *)&smoothstep_unit_4;
        }
        amount_35 = *(float *)&absolute_value_camera_2;
        smooth_value_toward((float *)&camera_shake_impact_amount, amount_28, AS_DOUBLE(1082130432));
        vector_14 = (Vec128)LOW32(amount_37);
        vector_15 = (Vec128)0x3EC49809u;
        vector_16.m128_i32[0] = -1094412279;
        vector_16.m128_i32[1] = -1094412279;
        vector_16.m128_i32[2] = -1094412279;
        vector_16.m128_i32[3] = -1094412279;
        vector_14.m128_f32[0] = (float)(amount_37 * *((float *)&follow_camera_slip_values + 3)) * *(float *)&camera_shake_impact_amount;
        vector_15.m128_i32[0] = minf(0.38397244, vector_14.m128_f32[0]);
        *(uint64 *)&amount_33 = v_blendvps(vector_15, vector_16, v_cmpltss(vector_14, (Vec128)0xBEC49809)).m128_u64[0];
        amount_38 = *(float *)&first_person_int_2f40d8;
        absolute_value_camera_4 = absolute_value_camera(*(float *)&amount_33);
        vector_17 = (Vec128)LOW32(amount_38);
        vector_17.m128_f32[0] = absolute_value_camera(amount_38);
        vector_15.m128_i32[0] = 1067869798;
        vector_15.m128_i32[1] = 1067869798;
        vector_15.m128_i32[2] = 1067869798;
        vector_15.m128_i32[3] = 1067869798;
        vector_16.m128_i32[0] = 1065353216;
        vector_16.m128_i32[1] = 1065353216;
        vector_16.m128_i32[2] = 1065353216;
        vector_16.m128_i32[3] = 1065353216;
        vector_16.m128_i32[0] = v_blendvps(vector_16, vector_15, v_cmpltss(vector_17, (Vec128)LOW32(absolute_value_camera_4))).m128_u32[0];
        vector_18 = (Vec128)LOW32(amount_38);
        vector_18.m128_f32[0] =
            ((float (*)())approach_value_exponential)(AS_DOUBLE((uint64)LOW32(amount_38)), amount_33, vector_16.m128_f32[0],
                                                      AS_DOUBLE((uint64)LOW32(amount_36)), amount_31, amount_32, amount_25);
        vector_19 = vector_22;
        vector_18.m128_f32[0] = vector_18.m128_f32[0] - amount_38;
        vector_19.m128_i32[0] = minf(vector_22.m128_f32[0], vector_18.m128_f32[0]);
        value_11 = 1072064102;
        *(float *)&first_person_int_2f40d8 = amount_38 + v_blendvps(vector_19, (Vec128)(*(uint128 *)&vector_22 ^ wide_3),
                                                                    v_cmpltss(vector_18, (Vec128)(*(uint128 *)&vector_22 ^ wide_3)))
                                                             .m128_f32[0];
        if (first_person_byte_2f41c5 || *(float *)&follow_camera_flat_speed <= 6.0) {
            value_12 = 0;
        } else {
            absolute_value_camera_3 = absolute_value_camera(*((float *)&follow_camera_slip_values + 2)) <= 1.3089969;
            value_11 = 1072064102;
            value_12 = 0;
            if (!absolute_value_camera_3) {
                if (amount_35 <= 25.0) {
                    if (*(float *)&vehicle_camera_motion_offsets > 0.34999999)
                        value_12 = 1065353216;
                    else
                        value_12 = 0;
                    vector_20.m128_i32[0] = 1078774989;
                    vector_20.m128_i32[1] = 1078774989;
                    vector_20.m128_i32[2] = 1078774989;
                    vector_20.m128_i32[3] = 1078774989;
                    vector_21.m128_i32[0] = 1072064102;
                    vector_21.m128_i32[1] = 1072064102;
                    vector_21.m128_i32[2] = 1072064102;
                    vector_21.m128_i32[3] = 1072064102;
                    value_11 =
                        v_blendvps(vector_21, vector_20, v_cmpltss((Vec128)0x3EB33333u, (Vec128)(uint32)vehicle_camera_motion_offsets))
                            .m128_u64[0];
                } else {
                    value_11 = 1078774989;
                    value_12 = 1065353216;
                }
            }
        }
        result = smooth_value_toward((float *)&vehicle_camera_motion_offsets, *(double *)&value_12, *(double *)&value_11);
        AT(float, arg_2, 28) = (float)((float)((float)(*(float *)&camera_shake_impact_amount * -0.18000001) * amount_37) + 1.0) *
                               (float)((float)(*(float *)&vehicle_camera_motion_offsets * -0.34999999) + 1.0);
    }
    return result;
}

// Probably: builds the camera position and rotation with smoothed turning. Careful: this C does not know where
// the original gets cl, xmm4, xmm4_4, xmm5, xmm5_4, xmm5_8 from; the ELF uses the exact code.
int64 update_camera_orientation(int *pointer_1, uint32 arg_1, float *pointer_2, int64 arg_2, double amount_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13;
    Vec128 vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22;
    double cosine_radians_2, amount_2, smoothstep_unit_2, amount_5, amount_6, amount_8, approach_value_exponential_2, amount_10, amount_11,
        amount_13, amount_15, amount_17, approach_value_exponential_3, amount_21;
    double current_follow_camera_pose, approach_value_exponential_4, arccosine_clamped_2, smoothstep_unit_3, amount_28, cosine_radians_3,
        current_follow_camera_yaw_offset_2;
    int128 wide_1, wide_2, wide_3;
    int64 value_1, current_follow_camera_yaw_offset, value_3, value_5, result;
    char value_2;
    float amount_3, amount_4, amount_7, amount_9, amount_12, amount_14, amount_16, amount_18, amount_19, amount_20, amount_22, amount_23,
        amount_24, amount_25;
    float amount_26, amount_27, amount_29, amount_30, amount_31, amount_32, amount_33, amount_34, amount_35, amount_36, amount_37;
    int value_4, current_follow_camera_yaw_offset_3;
    uint8 smooth_value_toward_2, value_6;
    int32 value_7, value_9;
    uint32 value_8, current_follow_camera_yaw_offset_4, value_10;

    // Never set in the original either: leftovers of the registers.
    amount_4 = 0;
    amount_7 = 0;
    amount_8 = 0;
    amount_12 = 0;
    amount_13 = 0;
    memset_zero(vector_10);
    memset_zero(vector_13);
    memset_zero(vector_14);
    amount_20 = 0;
    amount_26 = 0;
    value_6 = 0;
    amount_30 = 0;
    value_10 = *pointer_1;
    cosine_radians_2 = ((double (*)())cosine_radians)(pointer_1, arg_1, amount_1, AS_DOUBLE((uint64)*pointer_1));
    value_8 = LOW32(cosine_radians_2);
    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    wide_3 = wide_1;
    *(uint64 *)&amount_2 = (uint32)follow_camera_state ^ (uint64)wide_1;
    arctangent_of_pair(amount_2, AS_DOUBLE((uint64)HIGH32(follow_camera_state)));
    amount_35 = *(float *)&amount_2;
    *(float *)&amount_2 = *(float *)&amount_2 - *(float *)&first_person_int_2f4080;
    wrap_angle_signed(amount_2);
    absolute_value_camera(*(float *)&amount_2);
    value_1 = LOW32(amount_35);
    value_2 = BYTE8(camera_probe_info);
    vector_1.m128_f32[0] = (float)first_person_data_27ce10[8 * arg_1 + 4];
    vector_2 = vector_1;
    vector_2.m128_f32[0] = vector_1.m128_f32[0] * 0.0099999998;
    first_person_int_2f4080 = LOW32(amount_35);
    if (BYTE8(camera_probe_info)) {
        amount_3 = *(float *)&follow_camera_flat_speed;
        if (*(float *)&follow_camera_flat_speed > 0.60000002) {
            *(uint64 *)&smoothstep_unit_2 = (uint32)vehicle_camera_side_speed ^ (uint64)wide_1;
            arctangent_of_pair(smoothstep_unit_2, AS_DOUBLE(vehicle_camera_forward_speed));
            *(float *)&smoothstep_unit_2 = *(float *)&smoothstep_unit_2 - amount_4;
            wrap_angle_signed(smoothstep_unit_2);
            HIGH32(amount_5) = HIGH32(smoothstep_unit_2);
            *(float *)&amount_5 = *(float *)&smoothstep_unit_2 *
                                  ((float (*)())smoothstep_unit)(amount_3 + -0.60000002, smoothstep_unit_2, vector_2.m128_f32[0]);
            *(float *)&smoothstep_unit_2 = ((float (*)())smoothstep_unit)(
                *(float *)&follow_camera_slip_values / (float)(amount_3 * 0.34999999), amount_5, vector_2.m128_f32[0]);
            *(float *)&value_1 = (float)(*(float *)&amount_5 * *(float *)&smoothstep_unit_2) + *(float *)&value_1;
        }
        vector_3 = vector_2;
        vector_3.m128_f32[0] = vector_2.m128_f32[0] * 0.125;
        vector_4 = (Vec128)0x3F99999Au;
        vector_5.m128_i32[0] = 1079823564;
        vector_5.m128_i32[1] = 1079823564;
        vector_5.m128_i32[2] = 1079823564;
        vector_5.m128_i32[3] = 1079823564;
        vector_4.m128_f32[0] = minf(1.2, vector_3.m128_f32[0]) * 4.5999999;
        amount_36 = v_blendvps(vector_4, vector_5, v_cmpltss(vector_3, (Vec128)0x3F400000u)).m128_f32[0];
        current_follow_camera_yaw_offset_4 = follow_camera_yaw_offset;
        vector_3.m128_i32[1] = HIGH32(value_1);
        vector_3.m128_f32[0] = *(float *)&value_1 - *(float *)&follow_camera_yaw_offset;
        wrap_angle_signed(*(double *)vector_3.m128_u64);
        value_9 = vector_3.m128_i32[0];
        vector_3.m128_f32[0] = absolute_value_camera(vector_3.m128_f32[0]);
        current_follow_camera_yaw_offset = current_follow_camera_yaw_offset_4;
        vector_3.m128_f32[0] = ((float (*)())smoothstep_unit)((float)((float)(vector_3.m128_f32[0] / 0.017453292) + -7.0) / 11.0,
                                                              AS_DOUBLE((uint64)AS_UINT32(11.0 - amount_36)), 3.4499998);
        *(uint64 *)&amount_6 = value_10;
        approach_value_exponential_2 = ((float (*)())approach_value_exponential)(
            0.0, AS_DOUBLE(value_9), (float)(vector_3.m128_f32[0] * (float)(11.0 - amount_36)) + amount_36, AS_DOUBLE(value_10), amount_7,
            amount_8);
        vector_6 = (Vec128)value_8;
    } else {
        if (*((float *)&follow_camera_pose + 1) >= 7.0) {
            vector_6 = (Vec128)value_8;
            *(uint64 *)&amount_6 = value_10;
        } else {
            vector_6 = (Vec128)value_8;
            *(uint64 *)&amount_6 = value_10;
            if (*((float *)&follow_camera_pose + 2) > -0.41887903) {
                amount_9 = amount_35 + *(float *)&first_person_int_2f40d8;
                *(uint64 *)&amount_10 = (uint32)first_person_int_2f40d0;
                *(float *)&amount_10 = *(float *)&first_person_int_2f40d0 - (float)(amount_35 + *(float *)&first_person_int_2f40d8);
                wrap_angle_signed(amount_10);
                HIGH32(value_1) = HIGH32(amount_10);
                *(float *)&value_1 = (float)(*(float *)&amount_10 * *(float *)&vehicle_camera_motion_offsets) + amount_9;
            }
        }
        current_follow_camera_yaw_offset = (uint32)follow_camera_yaw_offset;
        HIGH32(amount_11) = HIGH32(value_1);
        *(float *)&amount_11 = *(float *)&value_1 - *(float *)&follow_camera_yaw_offset;
        wrap_angle_signed(amount_11);
        amount_14 = vector_2.m128_f32[0] * pointer_2[7];
        if ((float)(*(float *)&amount_6 * 0.10471976) <= amount_12) {
            approach_value_exponential_2 = ((float (*)())approach_value_exponential)(
                0.0, amount_11, amount_14, amount_6, (float)(*(float *)&amount_6 * 1.2566371) + amount_12, amount_13);
            vector_8 = vector_7;
            vector_8.m128_i32[0] = minf(vector_7.m128_f32[0], *(float *)&approach_value_exponential_2);
            LOW32(approach_value_exponential_2) =
                v_blendvps(vector_8, (Vec128)(*(uint128 *)&vector_7 ^ wide_3),
                           v_cmpltss((Vec128) * (uint64 *)&approach_value_exponential_2, (Vec128)(*(uint128 *)&vector_7 ^ wide_3)))
                    .m128_u32[0];
        } else {
            approach_value_exponential_2 =
                ((float (*)())approach_value_exponential)(0.0, amount_11, maxf(amount_14, 3.4000001), amount_6, amount_12, amount_13);
        }
    }
    HIGH32(approach_value_exponential_2) = HIGH32(current_follow_camera_yaw_offset);
    *(float *)&approach_value_exponential_2 = *(float *)&current_follow_camera_yaw_offset + *(float *)&approach_value_exponential_2;
    wrap_angle_signed(approach_value_exponential_2);
    follow_camera_yaw_offset = LOW32(approach_value_exponential_2);
    *(uint64 *)&amount_15 = (uint32)pointer_1[6];
    *(float *)&amount_15 = *(float *)&amount_15 / *(float *)&amount_6;
    smooth_value_toward((float *)&first_person_int_2f4090, amount_15, AS_DOUBLE(1090519040));
    vector_9 = (Vec128)(uint32)pointer_1[6];
    amount_16 = 0.0;
    *(uint64 *)&amount_17 = (uint32)first_person_int_2f4088;
    *(float *)&amount_17 = *(float *)&first_person_int_2f4088 - vector_9.m128_f32[0];
    approach_value_exponential_3 = ((float (*)())approach_value_exponential)(
        amount_17, 0.0,
        v_blendvps(vector_10, (Vec128)0x41800000u, v_cmpltss((Vec128)(uint32)first_person_int_2f4088, vector_9)).m128_f32[0], amount_6,
        vector_10.m128_f32[0], AS_DOUBLE(1098907648));
    first_person_int_2f4088 = LOW32(approach_value_exponential_3);
    amount_18 = *(float *)&approach_value_exponential_3 + *((float *)&follow_camera_pose + 1);
    vector_11 = AS(Vec128, 0u);
    vector_11.m128_f32[0] = (float)(maxf(0.0, *(float *)&first_person_int_2f4090) * 0.12) + amount_18;
    vector_12 = (Vec128)(uint32)first_person_int_2f408c;
    *(float *)&first_person_int_2f408c = *(float *)&first_person_int_2f408c - *((float *)pointer_1 + 6);
    vector_12.m128_f32[0] = *(float *)&first_person_int_2f408c;
    vector_12.m128_u64[0] = v_blendvps(vector_13, vector_14, v_cmpltss(vector_12, vector_11)).m128_u64[0];
    smooth_value_toward((float *)&first_person_int_2f408c, *(double *)vector_11.m128_u64, *(double *)vector_12.m128_u64);
    amount_19 = vector_6.m128_f32[0] * *(float *)&follow_camera_speed_blend;
    sine_radians(vector_6.m128_f32[0] * *(float *)&follow_camera_speed_blend, *(double *)vector_12.m128_u64);
    amount_22 = maxf(0.0, amount_19);
    HIGH32(amount_21) = 0;
    *(float *)&amount_21 = amount_22;
    *(uint64 *)&current_follow_camera_pose = (uint32)follow_camera_pose;
    *(float *)&current_follow_camera_pose = *(float *)&follow_camera_pose + pointer_2[1];
    amount_23 = maxf(0.0, AS_FLOAT(LOW32(amount_19) ^ wide_3));
    if ((float)(*(float *)&current_follow_camera_pose * amount_23) > 0.0099999998) {
        vector_15 = (Vec128)0x3F400000u;
        vector_16.m128_i32[0] = 1055286886;
        vector_16.m128_i32[1] = 1055286886;
        vector_16.m128_i32[2] = 1055286886;
        vector_16.m128_i32[3] = 1055286886;
        vector_15.m128_i32[0] = minf(0.75, *((float *)&follow_camera_pose + 1));
        amount_16 =
            (float)((float)((float)(*(float *)&current_follow_camera_pose * amount_23) * 0.55000001) +
                    v_blendvps(vector_15, vector_16, v_cmpltss((Vec128)DWORD1(follow_camera_pose), (Vec128)0x3EE66666u)).m128_f32[0]) -
            *((float *)&follow_camera_pose + 1);
    }
    amount_24 = amount_22;
    if (amount_22 <= *(float *)&first_person_int_2f409c) {
        amount_24 = amount_22;
        if (vector_6.m128_f32[0] >= 0.94999999) {
            approach_value_exponential_4 = ((float (*)())approach_value_exponential)(AS_DOUBLE(first_person_int_2f409c), amount_21, 1.6,
                                                                                     amount_6, amount_20, amount_21);
            amount_24 = *(float *)&approach_value_exponential_4;
        }
    }
    amount_25 = 0.0;
    first_person_int_2f409c = LOW32(amount_24);
    HIGH32(value_3) = HIGH32(current_follow_camera_pose);
    *(float *)&value_3 = *(float *)&current_follow_camera_pose *
                         (float)((float)(*(float *)&amount_21 * 0.16) + (float)((float)(amount_24 - *(float *)&amount_21) * 0.38));
    smooth_value_toward((float *)&first_person_int_2f4098, AS_DOUBLE(v_cmpltss((Vec128)0, vector_6).m128_u64[0] & value_3),
                        AS_DOUBLE(1069547520));
    amount_27 = *((float *)&follow_camera_pose + 1);
    if (!value_2 || amount_26 <= *((float *)pointer_1 + 8))
        goto LABEL_23;
    amount_34 = *((float *)pointer_1 + 8);
    amount_37 = *(float *)&camera_subject_length + -0.02;
    arccosine_clamped_2 = arccosine_clamped(AS_DOUBLE((uint64)pointer_1[3]));
    value_4 = HIGH32(arccosine_clamped_2);
    amount_25 = *(float *)&arccosine_clamped_2 - amount_34;
    if ((float)(*(float *)&arccosine_clamped_2 - amount_34) <= 0.20999999) {
        *(uint64 *)&current_follow_camera_pose = LOW32(current_follow_camera_pose);
    LABEL_23:
        HIGH32(smoothstep_unit_3) = 0;
        value_5 = 1058977874;
        *(float *)&smoothstep_unit_3 = -0.20999999 - amount_25;
        goto LABEL_24;
    }
    *(uint64 *)&current_follow_camera_pose = LOW32(current_follow_camera_pose);
    smoothstep_unit_3 = 0.0;
    if (amount_37 > amount_27)
        goto LABEL_25;
    HIGH32(smoothstep_unit_3) = value_4;
    *(float *)&smoothstep_unit_3 = amount_25 + -0.20999999;
    value_5 = 3203777167LL;
LABEL_24:
    *(float *)&smoothstep_unit_3 =
        ((float (*)())smoothstep_unit)(*(float *)&smoothstep_unit_3 / 0.28, *(double *)&value_5, amount_25) * *(float *)&value_5;
LABEL_25:
    smooth_value_toward_2 = smooth_value_toward((float *)&first_person_int_2f40a0, smoothstep_unit_3, AS_DOUBLE(1086324736));
    amount_28 = 0.0;
    if (!(smooth_value_toward_2 | value_6)) {
        vector_17 = (Vec128)(uint32)pointer_1[7];
        *(double *)vector_17.m128_u64 = arccosine_clamped(*(double *)vector_17.m128_u64);
        vector_17.m128_f32[0] = vector_17.m128_f32[0] * -0.22;
        vector_18 = (Vec128)0x3DFA35DDu;
        vector_19.m128_i32[0] = -1107675683;
        vector_19.m128_i32[1] = -1107675683;
        vector_19.m128_i32[2] = -1107675683;
        vector_19.m128_i32[3] = -1107675683;
        *(uint64 *)&current_follow_camera_pose = LOW32(current_follow_camera_pose);
        vector_18.m128_i32[0] = minf(0.12217305, vector_17.m128_f32[0]);
        *(uint64 *)&amount_28 = v_blendvps(vector_18, vector_19, v_cmpltss(vector_17, (Vec128)0xBDFA35DD)).m128_u64[0];
    }
    smooth_value_toward((float *)&first_person_int_2f40a4, amount_28, AS_DOUBLE(1078774989));
    HIGH32(cosine_radians_3) = 0;
    LOW32(cosine_radians_3) = maxf(0.0, amount_16);
    *(uint64 *)&current_follow_camera_yaw_offset_2 = (uint32)follow_camera_yaw_offset;
    current_follow_camera_yaw_offset_3 = follow_camera_yaw_offset;
    sine_radians(*(float *)&follow_camera_yaw_offset, cosine_radians_3);
    amount_29 = *(float *)&current_follow_camera_yaw_offset_3;
    *(double *)vector_20.m128_u64 =
        ((double (*)())cosine_radians)(&first_person_int_2f40a4, arg_1, current_follow_camera_yaw_offset_2, cosine_radians_3);
    amount_31 = (float)(amount_29 * amount_30) - (float)(*(float *)&current_follow_camera_pose * vector_20.m128_f32[0]);
    amount_32 = (float)(vector_20.m128_f32[0] * amount_30) + (float)(*(float *)&current_follow_camera_pose * amount_29);
    amount_33 = (float)(amount_19 * 0.89999998) + *((float *)&follow_camera_pose + 2);
    arctangent_of_pair(cosine_radians_3, current_follow_camera_pose);
    vector_20.m128_f32[0] = amount_33 - *(float *)&cosine_radians_3;
    wide_2 = *(uint128 *)pointer_2;
    result = arg_2;
    value_7 = vector_20.m128_i32[0];
    vector_20.m128_i32[0] = HIGH32(follow_camera_pose);
    vector_20.m128_i32[1] = value_7;
    vector_21 = (Vec128) * ((uint64 *)pointer_2 + 2);
    vector_21.m128_f32[2] = pointer_2[6];
    vector_20.m128_i32[2] = LOW32(current_follow_camera_yaw_offset_2);
    vector_20.m128_i32[3] = first_person_int_2f40a4;
    *(float *)arg_2 = amount_32;
    AT(float, arg_2, 4) = amount_31;
    vector_22.m128_u64[1] = vector_21.m128_u64[1];
    vector_22.m128_u64[0] = wide_2;
    AT(Vec128, arg_2, 12) = v_addps(v_shufps(vector_20, vector_20, 54), v_shufps(vector_21, vector_22, 33));
    return result;
}

// Shows button hints, blocks game controls and handles leaving the camera view.
int64 update_camera_controls() {
    uint32 value_1;
    int64 result, current_camera_working_data, value_2, value_3, current_free_camera_position_xy;
    int128 wide_1, wide_2;
    int current_free_camera_position_z, value_4;
    Vec256 vector_1;
    uint32 buffer_1[3];

    memset(&vector_1, 0, sizeof(vector_1));
    if (!is_menu_open && !is_game_input_blocked) {
        call_native_for_hash_list(&first_person_data_27da40, 45);
        call_native_for_hash_list(&first_person_data_27db00, 39);
    }
    weapon_effect_flags |= 0xC02u;
    value_1 = 0;
    if (!is_menu_open && !is_game_input_blocked && (game_blocking_state_flags & 0xC) == 0)
        value_1 = ((uint32)pressed_pad_buttons >> 15) & 1;
    if (!value_1 || first_person_int_2d7fb8) {
        first_person_int_2d7fb8 = value_1;
        result = (uint32)(menu_frame_counter - int_2d8010);
        if ((uint32)result >= 3) {
            buffer_1[0] = (*(uint64 *)GAME_DC26980);
            buffer_1[1] = (*(uint64 *)GAME_DC26984);
            buffer_1[2] = (*(uint64 *)GAME_DC26988);
            call_native_guarded(NATIVE_GET_FRAME_TIME, 0, 0, &vector_1);
            move_free_camera(buffer_1, AS(vec_f4, vector_1.m256_f32[0]));
            set_camera_vector(NATIVE_SET_CAM_COORD, 0, *(float *)&free_camera_position_xy, *((float *)&free_camera_position_xy + 1),
                              *(float *)&free_camera_position_z);
            current_free_camera_position_xy = 2;
            call_native_guarded(NATIVE_GET_GAMEPLAY_CAM_ROT, &current_free_camera_position_xy, 1u, &vector_1);
            current_camera_working_data = camera_working_data;
            wide_1 = *(uint128 *)vector_1.m256_f32;
            value_2 = 2;
            value_3 = 0;
            result = call_native_guarded(NATIVE_SET_CAM_ROT, &current_camera_working_data, 5u, &vector_1);
        }
        if (!(uint32)teleport_state) {
            current_free_camera_position_xy = free_camera_position_xy;
            current_free_camera_position_z = free_camera_position_z;
            value_4 = 0;
            wide_2 = 0u;
            return call_native_guarded(NATIVE_SET_FOCUS_POS_AND_VEL, &current_free_camera_position_xy, 4u, &vector_1);
        }
    } else {
        first_person_int_2d7fb8 = 1;
        return teleport_to_free_camera();
    }
    return result;
}

// Computes and applies the camera position and angle around the subject.
void update_orbit_camera(void) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_10, vector_11, vector_12, vector_13;
    float cos_approx_2, amount_1;
    Vec256 vector_9;
    int128 model_hash;
    int64 text, value_1;

    text = 2;
    memset(&vector_9, 0, sizeof(vector_9));
    if ((uint32)get_player_position(&model_hash, &value_1)) {
        if (applied_camera_field_of_view != camera_view_field_of_view) {
            applied_camera_field_of_view = camera_view_field_of_view;
            call_camera_vector_native(NATIVE_ATTACH_CAM_TO_ENTITY, &model_hash, 0, (float)camera_view_field_of_view);
        }
        call_native_guarded(NATIVE_GET_GAMEPLAY_CAM_ROT, &text, 1u, &vector_9);
        vector_10.m128_i32[0] = LOW32(vector_9.m256_f32[0]);
        vector_13 = (Vec128)LOW32(vector_9.m256_f32[2]);
        set_camera_vector(NATIVE_SET_CAM_ROT, 1, -1.55, 0.0, vector_9.m256_f32[2]);
        if (vector_13.m128_f32[0] <= 3.1415927) {
            vector_2 = vector_13;
            vector_2.m128_f32[0] = vector_13.m128_f32[0] + 6.2831855;
            vector_1 = v_blendvps(vector_13, vector_2, v_cmpltss(vector_13, (Vec128)0xC0490FDB));
        } else {
            vector_1 = vector_13;
            vector_1.m128_f32[0] = vector_13.m128_f32[0] + -6.2831855;
        }
        vector_13 = vector_1;
        vector_3 = (Vec128)0xBFC00000;
        vector_4.m128_i32[0] = 1069547520;
        vector_4.m128_i32[1] = 1069547520;
        vector_4.m128_i32[2] = 1069547520;
        vector_4.m128_i32[3] = 1069547520;
        vector_3.m128_i32[0] = maxf(-1.5, vector_10.m128_f32[0]);
        vector_5 = v_blendvps(vector_3, vector_4, v_cmpltss((Vec128)0x3FC00000u, (Vec128)vector_10.m128_u32[0]));
        vector_11 = vector_5;
        vector_5.m128_f32[0] = cos_approx(vector_5.m128_f32[0]) * 50.0;
        vector_6.m128_i32[0] = 1065353216;
        vector_6.m128_i32[1] = 1065353216;
        vector_6.m128_i32[2] = 1065353216;
        vector_6.m128_i32[3] = 1065353216;
        vector_7.m128_i32[0] = -1069547520;
        vector_7.m128_i32[1] = -1069547520;
        vector_7.m128_i32[2] = -1069547520;
        vector_7.m128_i32[3] = -1069547520;
        vector_10 = vector_5;
        vector_8 = v_blendvps(vector_7, vector_6, v_cmpltss((Vec128)0xBFC90FDB, vector_13));
        vector_8.m128_f32[0] = cos_approx((float)(-1.5707964 * vector_8.m128_f32[0]) + vector_13.m128_f32[0]);
        vector_12 = vector_8;
        vector_11.m128_i32[0] = cos_approx(vector_11.m128_f32[0] + -1.5707964);
        vector_8.m128_i32[0] = 0x80000000;
        vector_8.m128_i32[1] = 0x80000000;
        vector_8.m128_i32[2] = 0x80000000;
        vector_8.m128_i32[3] = 0x80000000;
        orbit_guide_target_point = value_1;
        first_person_int_2d8000 = LOW32(amount_1);
        *(uint128 *)&vector_12 ^= *(uint128 *)&vector_8;
        cos_approx_2 = cos_approx(vector_13.m128_f32[0]);
        vector_8.m128_i32[0] = vector_12.m128_i32[0];
        vector_8.m128_f32[1] = cos_approx_2;
        vector_7.m128_i32[0] = vector_10.m128_i32[0];
        vector_7.m128_i32[1] = vector_10.m128_i32[0];
        vector_7.m128_i32[2] = vector_10.m128_i32[0];
        vector_7.m128_i32[3] = vector_10.m128_i32[0];
        first_person_long_2d8004 = v_fmadd213ps(vector_7, (Vec128)vector_8.m128_u64[0], (Vec128)(uint64)value_1).m128_u64[0];
        *(float *)&first_person_int_2d800c = (float)(50.0 * vector_11.m128_f32[0]) + amount_1;
    }
}

// Changes camera distance from input and repositions it.
int64 update_camera_zoom_position() {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_6;
    int64 result;
    float amount_1, cos_approx_2, cos_approx_3, amount_2;
    int128 model_hash;
    Vec256 vector_5;
    float buffer_1[3];

    memset(&vector_5, 0, sizeof(vector_5));
    result = get_player_position(&model_hash, buffer_1);
    if ((uint32)result) {
        call_native_guarded(NATIVE_GET_FRAME_TIME, 0, 0, &vector_5);
        vector_1.m128_f32[0] = (float)(v_blendvps((Vec128)0x3D088889u,
                                                  v_blendvps((Vec128)0x3D088889u, (Vec128)LOW32(vector_5.m256_f32[0]),
                                                             v_cmpless((Vec128)LOW32(vector_5.m256_f32[0]), (Vec128)0x3DCCCCCDu)),
                                                  v_cmpltss((Vec128)0, (Vec128)LOW32(vector_5.m256_f32[0])))
                                           .m128_f32[0] *
                                       (float)((float)first_person_int_2cb610 * 0.017453292)) +
                               *(float *)&first_person_int_2d7f74;
        if (first_person_int_2cb614 >= 2)
            amount_1 = (float)first_person_int_2cb614;
        else
            amount_1 = 2.0;
        amount_2 = amount_1;
        if (vector_1.m128_f32[0] <= 3.1415927) {
            vector_2 = vector_1;
            vector_2.m128_f32[0] = vector_1.m128_f32[0] + 6.2831855;
            vector_1 = v_blendvps(vector_1, vector_2, v_cmpltss(vector_1, (Vec128)0xC0490FDB));
        } else {
            vector_1.m128_f32[0] = vector_1.m128_f32[0] + -6.2831855;
        }
        first_person_int_2d7f74 = vector_1.m128_i32[0];
        vector_6 = vector_1;
        vector_3.m128_i32[0] = 1065353216;
        vector_3.m128_i32[1] = 1065353216;
        vector_3.m128_i32[2] = 1065353216;
        vector_3.m128_i32[3] = 1065353216;
        vector_4.m128_i32[0] = -1069547520;
        vector_4.m128_i32[1] = -1069547520;
        vector_4.m128_i32[2] = -1069547520;
        vector_4.m128_i32[3] = -1069547520;
        cos_approx_3 = cos_approx(vector_1.m128_f32[0]);
        cos_approx_2 =
            cos_approx((float)(-1.5707964 * v_blendvps(vector_4, vector_3, v_cmpltss((Vec128)0xBFC90FDB, vector_6)).m128_f32[0]) +
                       vector_6.m128_f32[0]);
        return set_camera_vector(NATIVE_SET_CAM_COORD, 0, (float)(amount_2 * cos_approx_3) + buffer_1[0],
                                 (float)(cos_approx_2 * amount_2) + buffer_1[1], buffer_1[2] + 1.5);
    }
    return result;
}

// Per frame places the first person camera at the player and turns the player with it.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/menu/first_person.s.
void update_first_person_camera() {
    Vec128 vector_1, vector_2, vector_3, current_menu_left_edge, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10,
        vector_11, vector_12;
    Vec128 vector_13, vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23,
        vector_24, vector_25, vector_26;
    Vec128 vector_27, vector_28, vector_30, vector_31, vector_32, vector_33, vector_34;
    uint64 value_1, value_5, value_11, value_17;
    int64 value_2, value_3, value_4, drawable_bounds_cache_2, value_6, value_7, value_8, value_9, current_first_person_group_id, value_16,
        i, value_19, value_21, value_26;
    int64 value_27, value_28;
    float amount_1, amount_2, amount_3, amount_4, apply_stick_deadzone_2, amount_5, wrap_angle_2, amount_6, amount_7, amount_8, amount_9,
        amount_10, amount_11, amount_12;
    float wrap_angle_3, wrap_angle_4, cos_approx_2, wrap_angle_5, amount_13, amount_14, amount_15, amount_16, apply_stick_deadzone_3;
    int joaat_hash, finish_joaat_hash_2, current_camera_view_bone_index, current_first_person_option_choice, value_13, value_18, value_20,
        value_22, value_24, value_25;
    bool value_10;
    char value_12;
    uint32 current_camera_view_bone_index_2, value_14, value_15, current_open_submenu_index, value_23;
    int128 wide_1, wide_2, model_hash, wide_3;
    double atan2_approx_2;
    Vec256 vector_29;
    uint8 *entity;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 buffer_1[20];

    // Never set in the original either: leftovers of the registers.
    value_11 = 0;
    memset(&vector_29, 0, sizeof(vector_29));
    if (!(uint32)get_player_position(&model_hash, &value_26))
        return;
    entity = (uint8 *)get_entity_from_handle(&model_hash);
    if (!entity || (value_1 = (uint64)entity, is_camera_holding_subject) && model_hash != camera_subject_handle) {
        camera_second_view_state = 0;
        ++game_native_call_count;
        finish_pending_load_scene();
        return;
    }
    memset(buffer_1, 0, sizeof(buffer_1));
    if ((entity[176] & 0x10) != 0 && (value_2 = (*(int64(**)(uint8 *))(*(uint64 *)entity + 176LL))(entity)) != 0) {
        value_3 = *(uint64 *)value_2;
        value_4 = AT(uint64, value_2, 24);
        value_5 = AT(uint32, value_2, 472);
    } else {
        value_4 = 0;
        value_3 = 0;
        value_5 = 0;
    }
    vector_31.m128_u64[0] = value_1;
    vector_32.m128_u64[0] = 0;
    if (value_3 != 0 && value_4 != 0 && (uint32)(value_5 - 1) < 0xFFF)
        drawable_bounds_cache_2 = get_drawable_bounds_cache(value_4);
    else
        drawable_bounds_cache_2 = 0;
    amount_1 = 0.0;
    value_6 = 0;
    vector_34.m128_u64[0] = value_5;
    vector_33.m128_i32[0] = 0;
    value_27 = value_26;
    vector_30.m128_u64[0] = value_3 + (uint32)(96 * value_5) + 48;
    value_7 = value_3 + (uint32)(48 * value_5) + 64;
    while (1) {
        if (!drawable_bounds_cache_2) {
            *(uint64 *)&buffer_1[12] = 0;
            value_10 = 1;
            LOW32(wide_3) = 0;
        LABEL_37:
            *(uint64 *)buffer_1 = value_27;
            *(float *)&buffer_1[8] = amount_13 + 0.62;
            goto LABEL_38;
        }
        if (value_6 >= AT(int16, drawable_bounds_cache_2, 18))
            break;
        value_8 = *(uint16 *)(drawable_bounds_cache_2 + 2 * value_6 + 22);
        value_9 = AT(uint64, drawable_bounds_cache_2, 8);
        *(float *)&wide_3 = amount_1;
        pointer_1 = *(uint8 **)(value_9 + 80 * value_8 + 48);
        if (pointer_1) {
            joaat_hash = update_joaat_hash(0, pointer_1);
            finish_joaat_hash_2 = finish_joaat_hash(joaat_hash);
        } else {
            finish_joaat_hash_2 = 0;
        }
        if ((value_6 == AT(int16, drawable_bounds_cache_2, 20) || finish_joaat_hash_2 == -2127307239 || finish_joaat_hash_2 == 1053014839 ||
             finish_joaat_hash_2 == -1345440909) &&
            vector_34.m128_i32[0] > (uint32) * (int16 *)(vector_30.m128_u64[0] + 2 * value_8) &&
            (transform_bound_vertex(vector_31.m128_i64[0], (float *)&value_28,
                                    *(float *)(value_7 + 48LL * *(int16 *)(vector_30.m128_u64[0] + 2 * value_8)),
                                    *(float *)(value_7 + 48LL * *(int16 *)(vector_30.m128_u64[0] + 2 * value_8) + 4),
                                    *(float *)(value_7 + 48LL * *(int16 *)(vector_30.m128_u64[0] + 2 * value_8) + 8)),
             AS_INT32(fabs((float)(*(float *)&value_28 + *((float *)&value_28 + 1)) + amount_16)) <= 2139095039)) {
            amount_1 = *(float *)&wide_3;
            if (value_6 == AT(int16, drawable_bounds_cache_2, 20)) {
                *(float *)&buffer_1[8] = amount_16;
                *(uint64 *)buffer_1 = value_28;
                vector_32.m128_u64[0] = 1;
            } else if (finish_joaat_hash_2 == -2127307239) {
                amount_13 = amount_16;
                value_27 = value_28;
            } else {
                ++vector_33.m128_i32[0];
                amount_1 = amount_16 + *(float *)&wide_3;
            }
        } else {
            amount_1 = *(float *)&wide_3;
        }
        ++value_6;
    }
    *(float *)&buffer_1[12] = amount_1;
    *(uint32 *)&buffer_1[16] = vector_33.m128_i32[0];
    value_10 = vector_33.m128_i32[0] == 0;
    if (vector_33.m128_i32[0]) {
        amount_1 = amount_1 / (float)vector_33.m128_i32[0];
        *(float *)&buffer_1[12] = amount_1;
    }
    *(float *)&wide_3 = amount_1;
    if (!vector_32.m128_i32[0])
        goto LABEL_37;
LABEL_38:
    call_native_guarded(NATIVE_GET_FRAME_TIME, 0, 0, &vector_29);
    vector_1 = (Vec128)0x3D088889u;
    vector_2 = v_blendvps((Vec128)0x3D088889u, (Vec128)LOW32(vector_29.m256_f32[0]),
                          v_cmpless((Vec128)LOW32(vector_29.m256_f32[0]), (Vec128)0x3DCCCCCDu));
    vector_30 = 0u;
    vector_3 = v_cmpltss((Vec128)0, (Vec128)LOW32(vector_29.m256_f32[0]));
    if (!is_menu_open) {
        vector_32 = 0u;
        goto LABEL_49;
    }
    amount_2 = *(double *)&screen_stage_width;
    vector_33 = vector_3;
    vector_34 = vector_2;
    amount_3 = *(double *)&screen_stage_height;
    vector_32.m128_f32[0] = amount_2;
    apply_stick_deadzone_3 = (float)(3840.0 - amount_2) - amount_3;
    if ((uint32)is_special_menu_row_kind(menu_page_number)) {
        current_menu_left_edge = (Vec128)vector_32.m128_u32[0];
        if (vector_32.m128_f32[0] <= *(double *)&menu_left_edge) {
            amount_4 = *(double *)&menu_left_edge + *(double *)&menu_panel_width;
            vector_4 = (Vec128)0x45700000u;
            vector_4.m128_f32[0] = 3840.0 - amount_4;
            goto LABEL_46;
        }
        current_menu_left_edge = (Vec128)(uint64)menu_left_edge;
        current_menu_left_edge.m128_f32[0] = *(double *)&menu_left_edge;
    } else {
        current_menu_left_edge = (Vec128)vector_32.m128_u32[0];
    }
    vector_4 = (Vec128)LOW32(apply_stick_deadzone_3);
LABEL_46:
    vector_5 = vector_4;
    vector_6 = (Vec128)0x3F800000u;
    vector_7 = (Vec128)0x3F800000u;
    vector_7.m128_f32[0] = 1.0 - (float)(current_menu_left_edge.m128_f32[0] / 3840.0);
    vector_5.m128_f32[0] = (float)(vector_4.m128_f32[0] / 3840.0) + -1.0;
    vector_8 = v_blendvps(vector_7, vector_5, v_cmpnless(vector_4, current_menu_left_edge));
    vector_6.m128_i32[0] = minf(1.0, vector_8.m128_f32[0]);
    vector_9.m128_i32[0] = -1082130432;
    vector_9.m128_i32[1] = -1082130432;
    vector_9.m128_i32[2] = -1082130432;
    vector_9.m128_i32[3] = -1082130432;
    vector_32 = v_blendvps(vector_6, vector_9, v_cmpltss(vector_8, (Vec128)0xBF800000));
    if (!is_game_input_blocked) {
        vector_10.m128_f32[0] = (float)(((pressed_pad_buttons & 0x200) != 0) + (pressed_pad_buttons << 23 >> 31));
        vector_30 = vector_10;
    }
    vector_1 = (Vec128)0x3D088889u;
    vector_2 = vector_34;
    vector_3 = vector_33;
LABEL_49:
    vector_34 = v_blendvps(vector_1, vector_2, vector_3);
    if (!is_menu_open) {
        current_camera_view_bone_index = 2;
        if (camera_view_bone_index >= 0)
            current_camera_view_bone_index = camera_view_bone_index;
        goto LABEL_66;
    }
    current_camera_view_bone_index = 0;
    if ((uint32)(menu_page_number - 157) < 2)
        goto LABEL_66;
    if (menu_page_number == 27) {
        if (selected_menu_row < 4)
            goto LABEL_65;
        current_first_person_option_choice = first_person_option_choice;
        LOW32(current_first_person_group_id) = find_active_toggle_entry(selected_menu_row - 4, 0, value_11);
        if (current_first_person_option_choice) {
            if ((int)current_first_person_group_id < 6)
                goto LABEL_65;
            if ((uint32)current_first_person_group_id < 0x14) {
                current_camera_view_bone_index = 1;
                goto LABEL_66;
            }
            current_camera_view_bone_index = 2;
            if ((uint32)current_first_person_group_id < 0x1C)
                goto LABEL_66;
            if ((uint32)current_first_person_group_id >= 0x21) {
                current_camera_view_bone_index = 1;
                if ((uint32)current_first_person_group_id >= 0x2A)
                    current_camera_view_bone_index = 5 * ((uint32)current_first_person_group_id < 0x2D);
                goto LABEL_66;
            }
        LABEL_133:
            value_25 = 3;
        } else {
            if ((uint32)current_first_person_group_id <= 0x26) {
                current_first_person_group_id = (uint32)current_first_person_group_id;
                pointer_2 = (uint8 *)&first_person_data_27e380;
            LABEL_138:
                current_camera_view_bone_index = pointer_2[current_first_person_group_id];
                goto LABEL_66;
            }
            value_23 = current_first_person_group_id - 70;
            if (value_23 > 0x17)
                goto LABEL_65;
            value_24 = 12582913;
            if (!_bittest(&value_24, value_23))
                goto LABEL_65;
        LABEL_130:
            value_25 = 1;
        }
    LABEL_142:
        current_camera_view_bone_index = value_25;
        goto LABEL_66;
    }
    if (menu_page_number == 120) {
        if ((uint32)(selected_menu_row - 11) >= 0xFFFFFFF6) {
            value_12 = data_222860[24 * selected_menu_row - 8];
            if (value_12)
                current_camera_view_bone_index = (value_12 == 2) | 2;
        }
        goto LABEL_66;
    }
    if (dress_target_mode) {
    LABEL_65:
        current_camera_view_bone_index = 2;
        goto LABEL_66;
    }
    switch (menu_page_number) {
    case 22:
        current_camera_view_bone_index = 2;
        LOW32(current_first_person_group_id) = selected_menu_row + (dress_target_mode != 0 && selected_menu_row >= 3) - 4;
        if ((uint32)current_first_person_group_id > 9)
            goto LABEL_66;
        current_first_person_group_id = (uint32)current_first_person_group_id;
        goto LABEL_137;
    case 23:
    case 31:
        goto LABEL_102;
    case 24:
    case 26:
    case 27:
    case 28:
    case 29:
    case 30:
        goto LABEL_65;
    case 25:
        if (selected_menu_row >= (uint32)first_person_row_count)
            goto LABEL_65;
        current_open_submenu_index = data_27df70[first_person_row_offset + (int64)selected_menu_row];
        goto LABEL_103;
    default:
        if (menu_page_number == 68)
            goto LABEL_102;
        if (menu_page_number == 214) {
            current_first_person_group_id = (uint32)first_person_group_id;
            current_camera_view_bone_index = 2;
            if ((uint32)first_person_group_id > 9uLL)
                goto LABEL_66;
            goto LABEL_137;
        }
        if (menu_page_number != 255)
            goto LABEL_65;
    LABEL_102:
        current_open_submenu_index = open_submenu_index;
    LABEL_103:
        if (current_open_submenu_index > 0x202)
            goto LABEL_65;
        value_21 = 20LL * current_open_submenu_index;
        value_22 = AT(uint32, item_info_records, value_21);
        switch (value_22) {
        case -1874085938:
            goto LABEL_133;
        case -1870114129:
            goto LABEL_65;
        case -1838184347:
            goto LABEL_133;
        case -1815054210:
            goto LABEL_66;
        case -1400722069:
            goto LABEL_65;
        case -1313761904:
            goto LABEL_66;
        case -1208750943:
            goto LABEL_130;
        case -971837919:
        case -918119893:
            value_25 = 4;
            goto LABEL_142;
        case -530089825:
            goto LABEL_65;
        case -510427106:
            goto LABEL_133;
        case -466639113:
        case -356646862:
        case 422456331:
            goto LABEL_130;
        case 455796588:
            goto LABEL_66;
        case 530786418:
            goto LABEL_65;
        case 676272421:
            goto LABEL_130;
        }
        if (value_22 != 1063893902) {
            switch (value_22) {
            case 2145930910:
                goto LABEL_130;
            case 1500363448:
                goto LABEL_65;
            case 2033822249:
                goto LABEL_130;
            }
            if (value_22 != 1358575123) {
                current_first_person_group_id = *(uint8 *)(item_info_records + value_21 + 18);
                current_camera_view_bone_index = 2;
                if ((uint8)current_first_person_group_id <= 9u) {
                LABEL_137:
                    pointer_2 = (uint8 *)&first_person_data_27e3e3;
                    goto LABEL_138;
                }
            }
        }
    LABEL_66:
        apply_stick_deadzone_3 = apply_stick_deadzone((uint8)right_stick_x - 128);
        apply_stick_deadzone_2 = apply_stick_deadzone(128 - (uint8)right_stick_y);
        current_camera_view_bone_index_2 = camera_view_bone_index;
        vector_33.m128_f32[0] = apply_stick_deadzone_2;
        if (current_camera_view_bone_index == camera_view_bone_index) {
            amount_15 = ymmword_2D7F84.m256_f32[0];
            amount_5 = ymmword_2D7F84.m256_f32[1];
        } else {
            if ((current_camera_view_bone_index == 5) == (camera_view_bone_index != 5))
                camera_view_yaw = wrap_angle(*(float *)&camera_view_yaw + 3.1415927);
            camera_view_bone_index = current_camera_view_bone_index;
            value_13 = first_person_data_27df5e[current_camera_view_bone_index];
            amount_15 = (float)first_person_data_27df58[current_camera_view_bone_index] * 0.017453292;
            amount_5 = (float)value_13 * 0.1;
        }
        amount_14 = amount_5;
        value_14 = current_camera_view_bone_index_2 >> 31;
        wrap_angle_2 =
            wrap_angle((float)((float)(vector_34.m128_f32[0] * apply_stick_deadzone_3) * -2.4434609) + *(float *)&camera_view_yaw);
        vector_11 = vector_30;
        camera_view_yaw = LOW32(wrap_angle_2);
        value_15 = current_camera_view_bone_index - 3;
        value_16 = 0;
        vector_11.m128_f32[0] = (float)(vector_34.m128_f32[0] * vector_30.m128_f32[0]) + amount_15;
        vector_12.m128_u64[0] = 0x3E99999ABF1C61AALL;
        vector_12.m128_u64[1] = 0x3E99999ABF1C61AALL;
        vector_13 = vector_11;
        vector_13.m128_f32[1] =
            (float)((float)((float)(vector_34.m128_f32[0] * (float)(vector_33.m128_f32[0] * -0.63916683)) *
                            (float)((float)((float)(vector_34.m128_f32[0] * (float)(vector_33.m128_f32[0] * -0.63916683)) *
                                            (float)((float)((float)(vector_34.m128_f32[0] * (float)(vector_33.m128_f32[0] * -0.63916683)) *
                                                            0.16666667) +
                                                    0.5)) +
                                    1.0)) +
                    1.0) *
            amount_14;
        vector_14 = v_blendvps(v_minps((Vec128)0x40C000003FA78D36uLL, vector_13), vector_12, v_cmpltps(vector_13, vector_12));
        vector_15 = (Vec128) * (uint32 *)&buffer_1[8];
        vector_17.m128_i32[0] = vector_14.m128_i32[1];
        *(uint64 *)((char *)vector_17.m128_u64 + 4) = JOIN64(vector_14.m128_u32[3], vector_14.m128_u32[1]);
        vector_17.m128_i32[3] = vector_14.m128_i32[3];
        vector_16 = vector_17;
        vector_33 = vector_14;
        *(uint64 *)ymmword_2D7F84.m256_f32 = vector_14.m128_u64[0];
        amount_6 = amount_13;
        vector_30 = vector_17;
        vector_16.m128_f32[0] = (float)(vector_14.m128_f32[1] + -0.89999998) / 3.2;
        vector_18 = (Vec128)0x3F800000u;
        vector_18.m128_i32[0] = minf(1.0, vector_16.m128_f32[0]);
        LOW32(amount_7) = v_andnps(v_cmpltss(vector_16, (Vec128)0), vector_18).m128_u32[0];
        while (value_16 != 3) {
            if (value_15 > 1)
                amount_8 = (float)(amount_7 * (float)(*((float *)&value_27 + value_16) - *(float *)&buffer_1[4 * value_16])) +
                           *(float *)&buffer_1[4 * value_16];
            else
                amount_8 = *((float *)&value_27 + value_16);
            *((float *)&value_28 + value_16++) = amount_8;
        }
        amount_9 = vector_15.m128_f32[0] - amount_6;
        vector_19 = vector_15;
        vector_19.m128_f32[0] = amount_9;
        if (value_15 >= 2) {
            amount_10 = (float)((float)(amount_7 + 1.0) * -0.039999999) + amount_16;
            goto LABEL_81;
        }
        if (value_10) {
            vector_20 = (Vec128)0x3F99999Au;
            vector_21.m128_i32[0] = 1053609165;
            vector_21.m128_i32[1] = 1053609165;
            vector_21.m128_i32[2] = 1053609165;
            vector_21.m128_i32[3] = 1053609165;
            vector_20.m128_i32[0] = minf(1.2, amount_9);
            amount_10 = amount_16 - (float)(first_person_data_242a18[current_camera_view_bone_index == 3] *
                                            v_blendvps(vector_20, vector_21, v_cmpltss(vector_19, (Vec128)0x3ECCCCCDu)).m128_f32[0]);
        LABEL_81:
            value_17 = vector_31.m128_u64[0];
            amount_16 = amount_10;
            goto LABEL_86;
        }
        if (current_camera_view_bone_index == 3)
            amount_11 = (float)((float)(*(float *)&wide_3 + amount_16) * 0.5) + -0.050000001;
        else
            amount_11 = *(float *)&wide_3 + 0.12;
        value_17 = vector_31.m128_u64[0];
        amount_16 = amount_11;
    LABEL_86:
        value_18 = ((float)((float)((float)(*(float *)&value_28 - ymmword_2D7F84.m256_f32[7]) *
                                    (float)(*(float *)&value_28 - ymmword_2D7F84.m256_f32[7])) +
                            (float)((float)(*((float *)&value_28 + 1) - *(float *)&first_person_int_2d7fa4) *
                                    (float)(*((float *)&value_28 + 1) - *(float *)&first_person_int_2d7fa4))) >= 1.0) |
                   value_14;
        vector_22 = (Vec128) * ((uint32 *)&data_243cb0 + (value_18 == 0));
        for (i = 0; i != 3; ++i) {
            value_19 = 0;
            if (value_18) {
                amount_12 = 1.0;
            } else {
                LOW8(value_19) = i == 2;
                amount_12 = first_person_data_2434f0[value_19];
            }
            wide_1 = (uint32)((int *)&camera_working_data)[i + 16];
            wide_2 = (uint32)((int *)&camera_working_data)[i + 19];
            *(float *)&value_20 = (float)(amount_12 * (float)(*((float *)&value_28 + i) - *(float *)&wide_1)) + *(float *)&wide_1;
            ((int *)&camera_working_data)[i + 16] = value_20;
            *(float *)&((int *)&camera_working_data)[i + 19] =
                (float)(vector_22.m128_f32[0] * (float)(*(float *)&value_20 - *(float *)&wide_2)) + *(float *)&wide_2;
        }
        vector_23 = vector_19;
        vector_23.m128_f32[0] = amount_9 / 0.63999999;
        vector_24 = (Vec128)0x3FCCCCCDu;
        vector_25.m128_i32[0] = 1065353216;
        vector_25.m128_i32[1] = 1065353216;
        vector_25.m128_i32[2] = 1065353216;
        vector_25.m128_i32[3] = 1065353216;
        vector_34 = vector_22;
        vector_24.m128_i32[0] = minf(1.6, amount_9 / 0.63999999);
        vector_26 = v_blendvps(vector_24, vector_25, v_cmpltss(vector_23, (Vec128)0x3F800000u));
        vector_26.m128_f32[0] =
            (float)((float)(vector_26.m128_f32[0] - ymmword_2D7F84.m256_f32[6]) * first_person_data_2428d8[value_18 == 0]) +
            ymmword_2D7F84.m256_f32[6];
        LOW32(ymmword_2D7F84.m256_f32[6]) = vector_26.m128_i32[0];
        vector_31 = vector_26;
        *(float *)&wide_3 = ymmword_2D7F84.m256_f32[2];
        wrap_angle_3 = wrap_angle(wrap_angle_2 - ymmword_2D7F84.m256_f32[2]);
        ymmword_2D7F84.m256_f32[2] = wrap_angle((float)(wrap_angle_3 * vector_34.m128_f32[0]) + *(float *)&wide_3);
        apply_stick_deadzone_3 = ymmword_2D7F84.m256_f32[2];
        ymmword_2D7F84.m256_f32[3] =
            (float)(vector_34.m128_f32[0] * (float)(vector_33.m128_f32[0] - ymmword_2D7F84.m256_f32[3])) + ymmword_2D7F84.m256_f32[3];
        *(float *)&wide_3 = ymmword_2D7F84.m256_f32[3];
        vector_27 = vector_30;
        vector_27.m128_i32[1] = vector_32.m128_i32[0];
        vector_28 = v_fmsub213ps(v_blendps(vector_31, (Vec128)(*(int128 *)0x2410B0LL), 14), vector_27,
                                 (Vec128) * (uint64 *)&ymmword_2D7F84.m256_f32[4]);
        vector_27.m128_i32[0] = vector_34.m128_i32[0];
        vector_27.m128_i32[1] = vector_34.m128_i32[0];
        vector_27.m128_i32[2] = vector_34.m128_i32[0];
        vector_27.m128_i32[3] = vector_34.m128_i32[0];
        vector_34 = v_fmadd213ps(vector_27, vector_28, (Vec128) * (uint64 *)&ymmword_2D7F84.m256_f32[4]);
        *(uint64 *)&ymmword_2D7F84.m256_f32[4] = vector_34.m128_u64[0];
        vector_30.m128_i32[0] = cos_approx(ymmword_2D7F84.m256_f32[2]);
        wrap_angle_4 = wrap_angle(apply_stick_deadzone_3 + -1.5707964);
        vector_31.m128_i32[0] = cos_approx(wrap_angle_4);
        vector_32.m128_f32[0] = vector_34.m128_f32[0] * cos_approx(*(float *)&wide_3);
        vector_33.m128_f32[0] = vector_34.m128_f32[0] * vector_34.m128_f32[1];
        cos_approx_2 = cos_approx(*(float *)&wide_3 + -1.5707964);
        set_camera_vector(NATIVE_SET_CAM_COORD, 0,
                          (float)((float)(vector_32.m128_f32[0] * vector_30.m128_f32[0]) + *(float *)&first_person_int_2d7fac) -
                              (float)(vector_33.m128_f32[0] * vector_31.m128_f32[0]),
                          (float)(vector_33.m128_f32[0] * vector_30.m128_f32[0]) +
                              (float)((float)(vector_32.m128_f32[0] * vector_31.m128_f32[0]) + *(float *)&int_2d7fb0),
                          (float)(cos_approx_2 * vector_34.m128_f32[0]) + *(float *)&first_person_int_2d7fb4);
        vector_27.m128_i32[0] = 0x80000000;
        vector_27.m128_i32[1] = 0x80000000;
        vector_27.m128_i32[2] = 0x80000000;
        vector_27.m128_i32[3] = 0x80000000;
        wide_3 = LOW32(ymmword_2D7F84.m256_f32[3]) ^ *(uint128 *)&vector_27;
        wrap_angle_5 = wrap_angle(ymmword_2D7F84.m256_f32[2] + 1.5707964);
        set_camera_vector(NATIVE_SET_CAM_ROT, 1, *(float *)&wide_3, 0.0, wrap_angle_5);
        call_native_with_arguments(NATIVE_SET_CAM_NEAR_CLIP, 2u, ((int *)&camera_working_data)[0],
                                   AS_UINT32(maxf(ymmword_2D7F84.m256_f32[4] + -0.89999998, 0.050000001)), 0, 0);
        vector_27.m128_i32[0] = 0x80000000;
        vector_27.m128_i32[1] = 0x80000000;
        atan2_approx_2 = atan2_approx(AS_DOUBLE(AT(uint32, value_17, 80) ^ vector_27.m128_u64[0]), AT(float, value_17, 84));
        LOW32(wide_3) = camera_view_heading;
        if (AS_FLOAT(AS_UINT32(wrap_angle(*(float *)&atan2_approx_2 - *(float *)&camera_view_heading)) & 0x7FFFFFFF) > 0.02)
            call_native_int(NATIVE_SET_ENTITY_HEADING, &model_hash, 3, (uint32)wide_3, 0, 0);
        return;
    }
}
#endif

// ============================================================================
//  Surroundings
// ============================================================================

// Probably: spreads raycasts around the camera over frames within a time budget. Careful: this C does not know
// where the original gets xmm4_4, xmm5_4 from; the ELF uses the exact code.
int64 probe_camera_surroundings(int arg_1) {
    int64 result, value_1, entity, is_entity_vehicle_2, value_2, value_8, entity_2, value_12, value_14, value_17, i, value_19, entity_3,
        value_23;
    int64 value_24, value_25, text, value_27, entity_4, value_28, value_30;
    int current_camera_preset_index, vehicle_kind, vehicle_kind_2, value_9, interior, value_11, is_valid_2, raycast, raycast_2, value_18,
        raycast_3, value_22;
    uint32 vehicle_seat_occupant, value_4, value_7, value_21, random_below, random_below_2;
    uint64 ped, value_15, j, value_29;
    float amount_1, amount_2, amount_3, clamped_camera_distance, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10,
        amount_11, amount_12, amount_13;
    float amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_24, cosine_radians_4, amount_25, amount_27, amount_28,
        amount_29, amount_30, amount_31;
    float clamped_camera_distance_2, amount_32, amount_33, amount_34, clamped_camera_distance_3, amount_35, amount_36;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25,
        vector_26, vector_27, vector_28;
    Vec128 vector_29, vector_30, vector_31, vector_32, vector_33;
    bool value_3, value_13, value_16, value_20, clock_hours, value_31;
    char value_5, value_6, ground_z, value_10, is_valid, value_26;
    double cosine_radians_2, current_speed_effect_velocity, amount_14, amount_15, amount_22, cosine_radians_3, amount_23, amount_26;
    int128 wide_1, wide_2, wide_3, wide_4, job_entity, wide_5, wide_6;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    amount_27 = 0;
    amount_28 = 0;
    wide_6 = 0u;
    result = read_cpu_timestamp();
    current_camera_preset_index = camera_preset_index;
    is_camera_pool_flag_wanted = 0;
    if (camera_preset_index <= 4) {
        HIGH8(camera_short_2f405e) = 0;
        return result;
    }
    if (!arg_1)
        return result;
    if (is_spooner_camera_active)
        return result;
    if (camera_first_view_state)
        return result;
    if (camera_third_view_state)
        return result;
    if (camera_second_view_state)
        return result;
    value_1 = result;
    result = get_player_ped(&job_entity);
    if (!result)
        return result;
    result = get_ped_vehicle(&job_entity, &wide_6);
    if (!result)
        return result;
    entity = get_entity_from_handle(&wide_6);
    is_entity_vehicle_2 = (uint32)is_entity_vehicle(entity) ? AT(uint64, entity, 32) : 0LL;
    result = is_valid_pointer(is_entity_vehicle_2);
    if (!(uint32)result)
        return result;
    vehicle_seat_occupant = get_vehicle_seat_occupant(entity, 0, value_2);
    ped = get_ped_by_pool_index(vehicle_seat_occupant);
    result = get_entity_from_handle(&job_entity);
    if (ped != result)
        return result;
    vehicle_kind = get_vehicle_kind(entity);
    amount_1 = AT(float, is_entity_vehicle_2, 72);
    amount_2 = AT(float, is_entity_vehicle_2, 56);
    vector_1.m128_i32[0] = 0x80000000;
    vector_1.m128_i32[1] = 0x80000000;
    vector_1.m128_i32[2] = 0x80000000;
    vector_1.m128_i32[3] = 0x80000000;
    vehicle_kind_2 = vehicle_kind;
    value_3 = vehicle_kind == 2;
    vector_2 = v_subps((Vec128)AT(uint64, is_entity_vehicle_2, 64), (Vec128)AT(uint64, is_entity_vehicle_2, 48));
    vector_3 = (Vec128)LOW32(amount_1);
    vector_3.m128_f32[0] = amount_1 - amount_2;
    value_4 = AT(uint32, is_entity_vehicle_2, 52) ^ 0x80000000;
    vector_33 = vector_1;
    vector_4.m128_i32[0] = vector_2.m128_i32[1];
    *(uint64 *)((char *)vector_4.m128_u64 + 4) = JOIN64(vector_2.m128_u32[3], vector_2.m128_u32[1]);
    vector_4.m128_i32[3] = vector_2.m128_i32[3];
    if (vehicle_kind_2 == 1) {
        value_5 = 4;
        value_6 = 2;
        if (vector_2.m128_f32[1] < 6.8000002 && vector_3.m128_f32[0] < 3.0999999) {
            value_6 = (v_cmpless((Vec128)0x40B33333u, vector_4).m128_u8[0] | v_cmpless((Vec128)0x3FE00000u, vector_3).m128_u8[0]) & 1;
        LABEL_23:
            value_5 = 2 * ((v_cmpless((Vec128)0x4009999Au, vector_3).m128_u8[0] | v_cmpltss(vector_4, (Vec128)0x40866666u).m128_u8[0]) & 1);
        }
    } else {
        value_6 = 0;
        value_5 = (vehicle_kind_2 == 2) ^ 3;
        if (vehicle_kind_2 != 2) {
            if (vehicle_kind_2 == 3) {
                value_5 = 4;
                value_6 = 0;
                goto LABEL_25;
            }
            if (vehicle_kind_2 != 4)
                goto LABEL_23;
        }
    }
LABEL_25:
    camera_subject_height = value_4;
    camera_subject_length = LOW32(amount_1);
    first_person_int_2f3fc0 = LOW32(amount_2);
    *(uint64 *)&camera_probe_info = v_shufps(vector_2, vector_2, 225).m128_u64[0];
    BYTE8(camera_probe_info) = value_3;
    BYTE9(camera_probe_info) = vehicle_kind_2 == 4;
    BYTE10(camera_probe_info) = value_3 && vector_2.m128_f32[1] < 1.7;
    BYTE11(camera_probe_info) = value_6;
    BYTE12(camera_probe_info) = value_5;
    *(uint16 *)((char *)&camera_probe_info + 13) = 0;
    HIGH8(camera_probe_info) = 0;
    camera_target_vehicle[0] = entity;
    camera_pool_object_one = find_pool_object_by_hash(-1679572804);
    camera_pool_object_two = find_pool_object_by_hash(1358684908);
    byte_2f4061 = call_native_int(NATIVE_IS_NITROUS_ACTIVE, &wide_6, 2, 0, 0, 0) & 1;
    byte_2f4062 = call_native_int(NATIVE_IS_SPECIAL_ABILITY_ACTIVE, &job_entity, 3, 0, 0, 0) & 1;
    get_entity_speed(&wide_6);
    amount_36 = amount_1;
    int_2f4028 = 1091567616;
    if (vehicle_kind_2 == 2) {
        wide_3 = 0u;
        wide_4 = 0u;
        LOW32(value_30) =
            sqrtf((float)(AT(float, entity, 80) * AT(float, entity, 80)) + (float)(AT(float, entity, 84) * AT(float, entity, 84)));
        get_entity_coords_2d(entity, (float *)&text);
        *(float *)&value_7 = AT(float, entity, 120) + 0.80000001;
        *(uint64 *)&wide_3 = text;
        *((uint64 *)&wide_3 + 1) = value_7;
        *(uint64 *)&wide_4 = &value_26;
        *((uint64 *)&wide_4 + 1) = &amount_29;
        ground_z = call_native_no_result_buffer(NATIVE_GET_GROUND_Z_AND_NORMAL_FOR_3D_COORD, &wide_3, 4);
        if (*(float *)&value_30 > 0.050000001 && (ground_z & 1) != 0 && amount_31 > 0.25) {
            value_8 = LOW32(amount_30);
            *(uint64 *)&cosine_radians_2 = (uint32)value_30;
            *(float *)&cosine_radians_2 = *(float *)&value_30 * amount_31;
            *(float *)&value_8 = (float)(amount_29 * AT(float, entity, 80)) + (float)(amount_30 * AT(float, entity, 84));
            value_9 = value_8 ^ vector_33.m128_i32[0];
            arctangent_of_pair(AS_DOUBLE(value_8 ^ vector_33.m128_u64[0]), cosine_radians_2);
            int_2f4028 = value_9;
        }
    }
    entity_4 = entity;
    if ((menu_frame_counter & 7) != 0) {
        value_10 = first_person_byte_2f405d;
    } else {
        value_10 = 0;
        interior = call_native_int(NATIVE_GET_INTERIOR_FROM_ENTITY, &wide_6, 2, 0, 0, 0);
        if (first_person_int_2f4058 == interior)
            value_11 = first_person_int_2f4054;
        else
            *(float *)&value_11 = amount_36;
        first_person_int_2f4054 = value_11;
        first_person_int_2f4058 = interior;
        if (interior && *(float *)&value_11 < 12.0)
            value_10 = first_person_byte_2f405d != 0 || amount_36 < 7.0;
        first_person_byte_2f405d = value_10;
    }
    if (value_10) {
        entity_2 = entity_4;
    } else {
        is_valid_2 = is_valid_pointer(camera_pool_object_one);
        entity_2 = entity_4;
        if (is_valid_2) {
            is_valid = is_valid_pointer(camera_pool_object_two);
            goto LABEL_44;
        }
    }
    is_valid = 0;
LABEL_44:
    is_camera_pool_flag_wanted = is_valid;
    if (is_follow_camera_active) {
        value_30 = (uint8)byte_2f4063;
        amount_36 = *(float *)&camera_subject_length + 0.050000001;
        amount_34 = *(float *)&follow_camera_flat_speed;
        value_12 = (uint8)first_person_byte_2f4064;
        value_13 = camera_preset_index == 7 && *(float *)&first_person_int_2f41a0 < 0.5;
        ++first_person_byte_2f4064;
        amount_35 = maxf(maxf(*(float *)&first_person_int_2f4184, *(float *)&camera_subject_length + 2.4000001), 9.0) + 1.0;
        get_entity_coords_2d(entity_2, (float *)&camera_subject_position);
        camera_subject_base_z = AT(uint32, entity_2, 120);
        floor_height_ahead = get_floor_height_ahead(0.0, 0.0, amount_36, amount_35);
        value_28 = value_12;
        if ((value_12 & 1) != 0) {
            if ((value_28 & 2) != 0) {
                vector_8 = (Vec128)0x41200000u;
            } else {
                vector_5 = (Vec128)0x3F866666u;
                vector_6.m128_i32[0] = 1102053376;
                vector_6.m128_i32[1] = 1102053376;
                vector_6.m128_i32[2] = 1102053376;
                vector_6.m128_i32[3] = 1102053376;
                vector_5.m128_f32[0] = (float)(amount_34 * 1.05) + 8.0;
                vector_7 = (Vec128)0x42340000u;
                vector_7.m128_i32[0] = minf(45.0, vector_5.m128_f32[0]);
                vector_8 = v_blendvps(vector_7, vector_6, v_cmpltss(vector_5, (Vec128)0x41B00000u));
            }
            vector_9 = vector_8;
            vector_9.m128_f32[0] =
                get_floor_height_ahead(vector_8.m128_f32[0] * *(float *)&follow_camera_state,
                                       vector_8.m128_f32[0] * *((float *)&follow_camera_state + 1), amount_36, amount_35);
            vector_10.m128_i32[0] = 1109393408;
            vector_10.m128_i32[1] = 1109393408;
            vector_10.m128_i32[2] = 1109393408;
            vector_10.m128_i32[3] = 1109393408;
            *(int *)((char *)&first_person_int_2f44a0 + 2 * (value_28 & 2)) =
                v_blendvps(vector_10, vector_9, v_cmpltss((Vec128)0x40533333u, vector_9)).m128_u32[0];
            first_person_int_2cb4a4 = minf(*(float *)&first_person_int_2f44a0, *(float *)&first_person_int_2f44a4);
        }
        if (value_13) {
            amount_3 = *(float *)&first_person_int_2f4184;
            clamped_camera_distance = *(float *)&first_person_int_2f4184;
        } else {
            clamped_camera_distance = get_clamped_camera_distance();
            amount_3 = *(float *)&first_person_int_2f4184;
        }
        amount_4 = amount_3 - clamped_camera_distance;
        text = 0;
        clamped_camera_distance_2 = clamped_camera_distance;
        amount_36 = clamped_camera_distance;
        amount_5 = (float)(*(float *)&speed_effect_velocity * *(float *)&speed_effect_velocity) +
                   AS_FLOAT(v_mulps((Vec128)(uint64)speed_effect_velocity, (Vec128)(uint64)speed_effect_velocity).m128_i32[1]);
        amount_6 = sqrtf((float)(amount_4 * amount_4) + amount_5);
        if (amount_6 > 0.5) {
            vector_11.m128_i32[0] = 1050253722;
            vector_11.m128_i32[1] = 1050253722;
            vector_11.m128_i32[2] = 1050253722;
            vector_11.m128_i32[3] = 1050253722;
            value_14 = value_28;
            value_31 = value_13;
            value_15 = 0;
            amount_35 = amount_6;
            LOW8(value_14) = value_28 & 1;
            value_28 = value_14;
            vector_12 = (Vec128)0x3F800000u;
            vector_12.m128_f32[0] = (float)(amount_4 / amount_6) + 1.0;
            amount_7 = minf(2.4000001, amount_34 * 0.079999998);
            vector_13 = (Vec128)0x3F800000u;
            vector_13.m128_i32[0] = minf(1.0, vector_12.m128_f32[0]);
            vector_14.m128_i32[0] = maxf(sqrtf(amount_5), 0.0099999998);
            vector_14.m128_i32[1] = vector_14.m128_i32[0];
            vector_14.m128_i32[2] = vector_14.m128_i32[0];
            vector_14.m128_i32[3] = vector_14.m128_i32[0];
            amount_8 = (float)((float)((float)(amount_7 + 0.89999998) *
                                       v_blendvps(vector_13, vector_11, v_cmpltss(vector_12, (Vec128)0x3E99999Au)).m128_f32[0]) /
                               amount_6) +
                       1.0;
            wide_1 = 0x3F800000u;
            vector_15.m128_f32[0] = amount_8;
            vector_15.m128_f32[1] = amount_8;
            vector_15.m128_f32[2] = amount_8;
            vector_15.m128_f32[3] = amount_8;
            *(float *)&wide_1 = (float)(amount_4 * amount_8) + clamped_camera_distance;
            wide_5 = wide_1;
            vector_32 = v_fmadd231ps((Vec128)0, (Vec128)(uint64)speed_effect_velocity, vector_15);
            vector_17.m128_i32[0] = HIGH32(speed_effect_velocity);
            vector_17.m128_i32[1] = HIGH32(speed_effect_velocity);
            vector_17.m128_i32[2] = (uint128)(uint64)speed_effect_velocity >> 96;
            vector_17.m128_i32[3] = vector_17.m128_i32[2];
            vector_16 = vector_17;
            amount_32 = amount_7 / amount_6;
            vector_16.m128_i32[1] = speed_effect_velocity ^ vector_33.m128_i32[0];
            vector_31 = v_divps(vector_16, vector_14);
            vector_18.m128_i32[0] = 1065353216;
            vector_18.m128_i32[1] = 1065353216;
            vector_18.m128_i32[2] = 1065353216;
            vector_18.m128_i32[3] = 1065353216;
            while (1) {
                amount_9 = 0.0;
                if (!value_15)
                    goto LABEL_59;
                if (value_15 == 5) {
                    value_16 = !value_31;
                    value_17 = value_30;
                    camera_probe_distances[value_30] = vector_18.m128_i32[0];
                    camera_probe_distances[value_17 + 2] = vector_18.m128_u32[1];
                    if (!value_16) {
                        for (i = 0; i != 2; ++i) {
                            value_27 = 0;
                            vector_26.m128_i32[0] =
                                minf((float)(0.12 * (float)(int)i) + *((float *)&follow_camera_pose + value_30 + 79), 1.0);
                            vector_26.m128_i32[1] = vector_26.m128_i32[0];
                            vector_26.m128_i32[2] = vector_26.m128_i32[0];
                            vector_26.m128_i32[3] = vector_26.m128_i32[0];
                            value_29 = v_mulps((Vec128)(uint64)speed_effect_velocity, vector_26).m128_u64[0];
                            clamped_camera_distance_3 = clamped_camera_distance;
                            amount_33 = *(float *)&camera_subject_length + 0.5;
                            raycast_2 = raycast_in_scaled_space(&value_29, &value_27, &wide_3);
                            clamped_camera_distance = amount_36;
                            *(float *)&camera_probe_distances[i + 4] = (float)(raycast_2 ^ 1);
                        }
                    }
                    goto LABEL_70;
                }
                if (value_15 < 3 != (uint8)value_28)
                    break;
            LABEL_65:
                vector_25 = (Vec128) * (uint64 *)((char *)&camera_target_vehicle[value_15++ + 17] + 4);
                vector_18 = v_minps(vector_18, vector_25);
            }
            amount_9 = first_person_data_243bb8[(value_15 & 1) == 0];
        LABEL_59:
            vector_33 = vector_18;
            if (value_15 < 3) {
                vector_19.m128_f32[0] = amount_9;
                amount_9 = 0.0;
            } else {
                vector_19.m128_i32[0] = 0;
            }
            vector_19.m128_i32[1] = vector_19.m128_i32[0];
            vector_19.m128_i32[2] = vector_19.m128_i32[0];
            vector_19.m128_i32[3] = vector_19.m128_i32[0];
            value_29 = v_fmadd213ps(vector_19, vector_31, vector_32).m128_u64[0];
            clamped_camera_distance_3 = amount_9 + *(float *)&wide_5;
            *(int64 *)((char *)&camera_target_vehicle[value_15 + 17] + 4) = 0x3F8000003F800000LL;
            raycast = raycast_in_scaled_space(&text, &value_29, &wide_3);
            clamped_camera_distance = amount_36;
            if (raycast) {
                vector_20 = (Vec128)DWORD1(wide_3);
                vector_20.m128_f32[0] =
                    (float)((float)(*((float *)&wide_3 + 2) - amount_36) * (float)(*((float *)&wide_3 + 2) - amount_36)) +
                    (float)((float)(*(float *)&wide_3 * *(float *)&wide_3) + (float)(vector_20.m128_f32[0] * vector_20.m128_f32[0]));
                vector_21 = vector_20;
                vector_21.m128_f32[0] = (float)(sqrtf(vector_20.m128_f32[0]) + -0.55000001) / amount_35;
                vector_22 = (Vec128)0x3F800000u;
                vector_22.m128_i32[0] = minf(1.0, vector_21.m128_f32[0]);
                vector_23 = v_andnps(v_cmpltss(vector_21, (Vec128)0), vector_22);
                amount_10 = amount_32;
                HIGH32(camera_target_vehicle[value_15 + 17]) = vector_23.m128_i32[0];
                vector_21.m128_f32[0] = vector_21.m128_f32[0] - amount_10;
                vector_23.m128_f32[0] = vector_23.m128_f32[0] - amount_10;
                vector_24 = (Vec128)0x3F800000u;
                vector_24.m128_i32[0] = minf(1.0, vector_21.m128_f32[0]);
                LOW32(camera_target_vehicle[value_15 + 18]) = v_blendvps(vector_24, vector_23, v_cmpltss(vector_21, vector_23)).m128_u32[0];
            }
            vector_18 = vector_33;
            goto LABEL_65;
        }
    LABEL_70:
        value_18 = current_camera_preset_index - 5;
        value_19 = 16;
        for (j = 0; camera_preset_index != 7 && j < 2; ++j) {
            amount_11 = *((float *)&follow_camera_pose + value_30 + 84);
            value_29 = first_person_long_2f4188;
            if (j)
                amount_12 = minf(amount_11, 0.60000002);
            else
                amount_12 = 0.0;
            value_27 = 0;
            clamped_camera_distance_3 = *(float *)&first_person_int_2f4190 - amount_12;
            amount_33 = 0.60000002 * *(float *)&camera_subject_length;
            if (!j || (value_20 = amount_11 > 0.0, amount_13 = 1.0, value_20)) {
                raycast_3 = raycast_in_scaled_space(&value_29, &value_27, &wide_3);
                clamped_camera_distance = amount_36;
                amount_13 = (float)(raycast_3 ^ 1);
            }
            *(float *)&camera_probe_distances[j + 4] = amount_13;
        }
        obstacle_clearance_factor = 1065353216;
        current_speed_effect_velocity = *(double *)&speed_effect_velocity;
        LOW32(amount_15) = HIGH32(speed_effect_velocity);
        HIGH32(amount_15) = HIGH32(speed_effect_velocity);
        amount_14 = amount_15;
        if (amount_34 < 2.0 || *(float *)&speed_effect_amount > 1.0) {
            vector_33.m128_i32[0] = maxf(sqrtf((float)(*(float *)&speed_effect_velocity * *(float *)&speed_effect_velocity) +
                                               (float)(*((float *)&speed_effect_velocity + 1) * *((float *)&speed_effect_velocity + 1))),
                                         0.1);
            vector_27.m128_f32[0] = (float)(*(float *)&camera_subject_height * 0.85000002) / vector_33.m128_f32[0];
            vector_27.m128_f32[1] = vector_27.m128_f32[0];
            vector_27.m128_f32[2] = vector_27.m128_f32[0];
            vector_27.m128_f32[3] = vector_27.m128_f32[0];
            value_29 = v_mulps((Vec128)(uint64)speed_effect_velocity, vector_27).m128_u64[0];
            clamped_camera_distance_3 = (float)(*(float *)&first_person_int_2f3fc0 + *(float *)&camera_subject_length) * 0.5;
            if ((uint32)raycast_in_scaled_space(&value_29, &speed_effect_velocity, &wide_3)) {
                vector_28 = (Vec128)DWORD1(wide_3);
                vector_28.m128_f32[0] =
                    (float)(*(float *)&wide_3 * *(float *)&wide_3) + (float)(vector_28.m128_f32[0] * vector_28.m128_f32[0]);
                amount_16 = sqrtf(vector_28.m128_f32[0]);
                vector_29 = vector_28;
                vector_30 = (Vec128)0x3F7D70A4u;
                vector_29.m128_f32[0] = (float)(amount_16 + -0.55000001) / vector_33.m128_f32[0];
                vector_30.m128_i32[0] = minf(0.99000001, vector_29.m128_f32[0]);
                obstacle_clearance_factor = v_andnps(v_cmpltss(vector_29, (Vec128)0), vector_30).m128_u32[0];
            }
            *(uint64 *)&current_speed_effect_velocity = (uint32)speed_effect_velocity;
            *(uint64 *)&amount_14 = HIGH32(speed_effect_velocity);
            clamped_camera_distance = amount_36;
        }
        amount_17 = *(float *)&camera_world_scale * *((float *)&follow_camera_pose + value_30 + 79);
        *(float *)&current_speed_effect_velocity =
            (float)(amount_17 * *(float *)&current_speed_effect_velocity) + *(float *)&camera_subject_position;
        *(float *)&amount_14 = (float)(amount_17 * *(float *)&amount_14) + *(float *)&int_2f4498;
        amount_18 = (float)(*(float *)&camera_world_scale * clamped_camera_distance) + *(float *)&camera_subject_base_z;
        if ((uint32)get_ground_height_at(&value_29, current_speed_effect_velocity, amount_14, amount_18))
            amount_19 = (float)(*(float *)&value_29 - *(float *)&camera_subject_base_z) / *(float *)&camera_world_scale;
        else
            amount_19 = -40.0;
        clock_hours = 1;
        first_person_int_2cb4a8 = LOW32(amount_19);
        if (value_18 == 2)
            clock_hours = (uint32)call_native_no_result_buffer(NATIVE_GET_CLOCK_HOURS, 0, 0) - 6 < 0xE;
        LOW32(wide_5) = esp_box_style;
        vector_32.m128_i32[0] = selection_box_kind;
        if (*(float *)&first_person_int_2f41a0 < 0.5 && !clock_hours) {
            entity_3 = entity_4;
            get_entity_coords_2d(entity_4, (float *)&text);
            amount_18 = *(float *)&text;
            *(float *)&value_21 = (float)(*(float *)&camera_world_scale * 7.0) + AT(float, entity_3, 120);
            *(uint64 *)&wide_3 = text;
            *((uint64 *)&wide_3 + 1) = value_21;
            *(uint64 *)&wide_4 = 255;
            *((uint64 *)&wide_4 + 1) = 250;
            value_23 = 235;
            value_24 = AS_UINT32(*(float *)&camera_world_scale * 18.0);
            value_25 = 1106247680;
            call_native_no_result_buffer(NATIVE_DRAW_LIGHT_WITH_RANGE, &wide_3, 7);
        }
        if (*((float *)&vehicle_camera_motion_offsets + 1) >= 0.02) {
            esp_box_style = 28;
            selection_box_kind = 4;
            selection_box_color_index = -1;
            amount_36 = minf(1.5, (float)first_person_data_27ce10[8 * value_18 + 5] * 0.0099999998);
            while (value_19 != 576) {
                amount_20 = *(float *)&camera_frame_delta_time + *(float *)((char *)&camera_probe_angles + value_19 - 4);
                *(float *)((char *)&camera_probe_angles + value_19 - 4) = amount_20;
                amount_21 = *(float *)((char *)&camera_probe_angles + value_19);
                if (amount_20 >= amount_21) {
                    vector_33.m128_f32[0] = (float)(uint32)get_random_below_1049e0(0x274u) * 0.0099999998;
                    *(float *)((char *)&camera_probe_angles + value_19 - 16) = vector_33.m128_f32[0];
                    *(float *)&value_30 = (float)((float)(uint32)get_random_below_1049e0(0x19u) * 0.0099999998) + 0.55000001;
                    *(float *)((char *)&camera_probe_angles + value_19 - 12) = *(float *)&value_30;
                    random_below = get_random_below_1049e0(0xAu);
                    *(float *)((char *)&camera_probe_angles + value_19 - 8) = (float)(0.0099999998 * (float)random_below) + 0.079999998;
                    *(uint32 *)((char *)&camera_probe_angles + value_19 - 4) = 0;
                    amount_35 = (float)(0.0099999998 * (float)random_below) + 0.079999998;
                    random_below_2 = get_random_below_1049e0(0xEu);
                    amount_18 = 0.0099999998;
                    *(uint64 *)&amount_22 = vector_33.m128_u32[0];
                    *(uint64 *)&amount_23 = LOW32(amount_35);
                    *(uint64 *)&cosine_radians_3 = (uint32)value_30;
                    amount_20 = 0.0;
                    amount_21 = (float)(0.0099999998 * (float)random_below_2) + 0.18000001;
                    *(float *)((char *)&camera_probe_angles + value_19) = amount_21;
                } else {
                    *(uint64 *)&amount_22 = *(uint32 *)((char *)&camera_probe_angles + value_19 - 16);
                    *(uint64 *)&cosine_radians_3 = *(uint32 *)((char *)&camera_probe_angles + value_19 - 12);
                    *(uint64 *)&amount_23 = *(uint32 *)((char *)&camera_probe_angles + value_19 - 8);
                }
                amount_24 = amount_20 / amount_21;
                *(float *)&cosine_radians_3 = (float)((float)(amount_20 / amount_21) * 0.5) + *(float *)&cosine_radians_3;
                *(float *)&amount_23 =
                    (float)(*((float *)&vehicle_camera_motion_offsets + 1) * *(float *)&amount_23) + *(float *)&cosine_radians_3;
                cosine_radians_4 = ((double (*)())cosine_radians)(amount_22, cosine_radians_3, amount_18, amount_23) * 0.588;
                sine_radians(*(float *)&amount_22, cosine_radians_3);
                amount_25 = *(float *)&amount_22 * 1.045;
                HIGH32(amount_26) = HIGH32(cosine_radians_3);
                *(float *)&amount_26 = (float)(cosine_radians_4 * *(float *)&cosine_radians_3) + amount_27;
                amount_18 = (float)(*(float *)&amount_23 * cosine_radians_4) + amount_27;
                *(float *)&cosine_radians_3 = (float)(amount_25 * *(float *)&cosine_radians_3) + 0.55000001;
                sine_radians(amount_24 * 3.1415927, cosine_radians_3);
                ((void (*)())draw_screen_line)(0, (uint32)(int)(float)(amount_28 * (float)(amount_24 * 3.1415927)), amount_26);
                value_19 += 20;
            }
            esp_box_style = wide_5;
            selection_box_kind = vector_32.m128_i32[0];
        }
    }
    value_22 = first_person_int_2cec9c;
    wide_2 = (int64)(read_cpu_timestamp() - ((uint32)first_person_int_2cec9c + value_1));
    result = value_22 + (uint32)(wide_2 / 16);
    first_person_int_2cec9c = value_22 + wide_2 / 16;
    return result;
}

// Samples three points ahead and returns the floor height, or 40 when steep.
float get_floor_height_ahead(float amount_1, float amount_2, float amount_3, float amount_4) {
    int value_1;
    float result, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14;
    int64 value_2;
    uint8 buffer_1[8];
    float buffer_2[3];

    amount_13 = amount_1;
    value_1 = 0;
    result = 0.0;
    amount_10 = amount_4;
    amount_11 = amount_3;
    amount_12 = amount_2;
    while (value_1 != 3) {
        value_2 = 0;
        amount_14 = result;
        amount_5 = 0.0;
        if (value_1) {
            LOW8(value_2) = value_1 == 1;
            amount_5 = first_person_data_243010[value_2];
        }
        amount_7 = (float)(amount_5 * *((float *)&follow_camera_state + 1)) + amount_13;
        buffer_2[0] = amount_7;
        amount_8 = amount_12 - (float)(amount_5 * *(float *)&follow_camera_state);
        buffer_2[1] = amount_8;
        amount_9 = amount_11;
        buffer_2[2] = amount_10;
        if (!(uint32)raycast_in_scaled_space(&amount_7, buffer_2, buffer_1))
            return 40.0;
        if (value_1) {
            if (absolute_value_camera(amount_6 - amount_14) > 1.15)
                return 40.0;
        } else {
            amount_14 = amount_6;
        }
        result = amount_14;
        ++value_1;
    }
    return result;
}

// Passes a vector to a camera native for position or rotation.
int64 set_camera_vector(int64 arg_1, int arg_2, float amount_1, float amount_2, float amount_3) {
    int64 current_camera_working_data, value_2, value_3;
    float amount_4, amount_5, amount_6;
    int value_1;

    current_camera_working_data = camera_working_data;
    value_2 = 2 * (uint32)(arg_2 != 0);
    value_3 = 0;
    amount_4 = amount_1;
    amount_5 = amount_2;
    amount_6 = amount_3;
    value_1 = 0;
    return call_native_no_result_buffer(arg_1, &current_camera_working_data, (arg_2 == 0) ^ 5u);
}

// Draws a line between two world points while the camera mode is active.
void draw_camera_guide_line(void) {
    int current_esp_box_style, current_selection_box_kind;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6;
    float buffer_1[14];

    current_esp_box_style = esp_box_style;
    current_selection_box_kind = selection_box_kind;
    if ((*(uint64 *)GAME_EAB6FE8) <= 1u && !is_game_input_blocked && (game_blocking_state_flags & 0xC) == 0) {
        get_camera_view_matrix(buffer_1, (*(uint64 *)GAME_EAB6FE8), 0.0);
        box_world_position_z = 0;
        box_world_position_xy = 0;
        selection_box_color_index = -1;
        esp_box_style = 24;
        if (camera_view_mode == 2) {
            selection_box_kind = 4;
            if ((uint32)project_world_to_screen(buffer_1, (float *)&orbit_guide_target_point, &amount_1, &amount_2)) {
                if ((uint32)project_world_to_screen(buffer_1, (float *)&first_person_long_2d8004, &amount_3, &amount_4)) {
                    amount_5 = amount_1;
                    amount_6 = amount_2;
                    set_world_draw_origin((float *)&orbit_guide_target_point, amount_1, amount_2);
                    draw_screen_line(1, 220, amount_5, AS(vec_f4, amount_6), amount_3, amount_4);
                    selection_box_color_index = -1;
                }
            }
        }
        esp_box_style = current_esp_box_style;
        selection_box_kind = current_selection_box_kind;
    }
}

// Calls a native with the camera handle, a vector and two extra values.
int64 call_camera_vector_native(int64 arg_1, int128 *model_hash, uint32 arg_2, float amount_1) {
    int64 current_camera_working_data, value_1, value_3;
    int128 wide_1;
    float amount_2;
    int value_2;

    current_camera_working_data = camera_working_data;
    wide_1 = *model_hash;
    value_3 = arg_2;
    value_1 = 0;
    amount_2 = amount_1;
    value_2 = 0;
    return call_native_no_result_buffer(arg_1, &current_camera_working_data, 6);
}

// ============================================================================
//  Effects And Smoothing
// ============================================================================

// Probably: adds head bob, sway and lean to the camera from speed. Careful: this C does not know where the
// original gets al, cl, r8, r8d, r9, rcx, rdx, xmm4_4, xmm4_8, xmm5, xmm5_4 from; the ELF uses the exact code.
void update_camera_shake_motion(float *pointer_1, void *pointer_2, int64 arg_1, int arg_2, int64 arg_3) {
    float amount_1, amount_3, cosine_radians_2, amount_4, amount_5, cosine_radians_3, amount_6, amount_7, amount_8, amount_9, amount_10,
        amount_11, amount_12;
    float amount_13, amount_14, amount_15, amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23,
        amount_24, amount_25, amount_29;
    float amount_30, amount_31, amount_32, amount_33, amount_36, amount_37, amount_38, amount_39, amount_40, amount_41, amount_44,
        amount_46, amount_47;
    float amount_48, amount_49, amount_50, amount_51, amount_54, amount_55, amount_56, amount_57, amount_58, amount_59, amount_60,
        absolute_value_camera_4, amount_61, amount_62;
    float amount_63, amount_64, amount_65, amount_67, amount_69, amount_70, amount_71, amount_72, amount_73, amount_74, amount_75,
        amount_76, amount_77, amount_78;
    float cosine_radians_10, amount_79, amount_80, amount_81, amount_82, amount_83, amount_84;
    double absolute_value_camera_2, absolute_value_camera_3, current_camera_probe_info, amount_2, cosine_radians_4, smoothstep_unit_2,
        smoothstep_unit_3, smoothstep_unit_4, cosine_radians_5, cosine_radians_6, amount_26, amount_27, amount_28, cosine_radians_7;
    double amount_34, amount_35, cosine_radians_8, amount_42, amount_43, amount_45, amount_52, amount_53, smoothstep_unit_5,
        smoothstep_unit_6, smoothstep_unit_7, amount_66, amount_68, cosine_radians_9;
    Vec128 vector_1, vector_2, vector_3, current_follow_camera_pose, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10,
        vector_11, vector_12, vector_13;
    Vec128 vector_14, vector_15, vector_16, current_follow_camera_pose_3, vector_17, vector_18, vector_19, current_follow_camera_pose_4,
        vector_20, vector_21, vector_22, vector_23, vector_24, vector_25;
    Vec128 vector_26, vector_27, vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36,
        vector_37, vector_38, vector_39;
    Vec128 vector_40, vector_41, vector_42, vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50,
        vector_51, vector_52, vector_53;
    Vec128 vector_54, vector_55, vector_56, vector_57, vector_58, vector_59, vector_60, vector_61;
    uint32 value_1;
    char value_2, value_5, value_7, sine_radians_2;
    uint64 value_3, value_22, value_29, value_30, value_32;
    int64 value_4, value_10, i, value_13, value_14, value_15, value_19, value_20, value_23, value_24, value_25, arctangent, value_27,
        wrap_angle_signed_2;
    int64 value_33, value_34, value_36;
    bool value_6, value_8, value_11;
    uint8 value_9;
    int value_12, value_16, value_17, value_18, value_21, value_28, value_37;
    int128 wide_1, wide_2, wide_3;
    int32 value_26, value_35;
    uint32 value_31;
    int128 *current_follow_camera_pose_2;
    uint8 *pointer_3;
    char *text_1;
    float *pointer_4;
    float *pointer_5;
    float buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    amount_4 = 0;
    value_2 = 0;
    value_5 = 0;
    amount_9 = 0;
    memset_zero(vector_10);
    value_9 = 0;
    value_13 = 0;
    value_14 = 0;
    value_18 = 0;
    amount_33 = 0;
    amount_35 = 0;
    value_21 = 0;
    value_23 = 0;
    value_27 = 0;
    value_28 = 0;
    amount_54 = 0;
    amount_55 = 0;
    amount_68 = 0;
    value_33 = 0;
    pointer_5 = 0;
    amount_73 = 0;
    amount_74 = 0;
    amount_1 = *pointer_1;
    value_37 = arg_2;
    value_36 = arg_1;
    amount_83 = amount_1;
    amount_81 = *(float *)&follow_camera_flat_speed;
    *(float *)&first_person_int_2f4120 = amount_1 + *(float *)&first_person_int_2f4120;
    amount_82 = *(float *)&first_person_int_2f4120;
    *(uint64 *)&absolute_value_camera_2 = DWORD2(follow_camera_slip_values);
    vector_59.m128_f32[0] = *((float *)&follow_camera_slip_values + 2) / 0.95993108;
    *(float *)&absolute_value_camera_2 = absolute_value_camera(*((float *)&follow_camera_slip_values + 2) / 0.95993108);
    absolute_value_camera_3 = absolute_value_camera_2;
    vector_1.m128_i32[0] = -1082130432;
    vector_1.m128_i32[1] = -1082130432;
    vector_1.m128_i32[2] = -1082130432;
    vector_1.m128_i32[3] = -1082130432;
    *(uint64 *)&current_camera_probe_info = (uint32)camera_probe_info;
    vector_2 = (Vec128)0x3F800000u;
    vector_2.m128_i32[0] = minf(1.0, vector_59.m128_f32[0]);
    *(uint64 *)&amount_2 = DWORD1(follow_camera_slip_values);
    vector_59 = v_blendvps(vector_2, vector_1, v_cmpltss((Vec128)vector_59.m128_u32[0], (Vec128)0xBF800000));
    vector_2.m128_i32[0] = DWORD1(follow_camera_slip_values);
    sine_radians(*((float *)&follow_camera_slip_values + 1), absolute_value_camera_3);
    LOW32(amount_3) = vector_2.m128_i32[0] ^ 0x80000000;
    cosine_radians_2 = ((double (*)())cosine_radians)(amount_2, absolute_value_camera_3, *(float *)&amount_2, current_camera_probe_info);
    amount_5 = *(float *)&camera_subject_length;
    cosine_radians_3 = cosine_radians_2;
    amount_6 = maxf(*(float *)&camera_subject_length, 1.7);
    amount_84 = *(float *)&camera_subject_length;
    if (value_2) {
        vector_3 = (Vec128)0x3FF9999Au;
        amount_5 = amount_6;
    } else {
        vector_3 = (Vec128)0x400CCCCDu;
    }
    amount_8 = minf(*(float *)&absolute_value_camera_3, amount_4);
    amount_7 = amount_8;
    current_follow_camera_pose = (Vec128)(uint32)follow_camera_pose;
    vector_8 = (Vec128)DWORD1(follow_camera_pose);
    *(float *)&value_3 = amount_3;
    *((float *)&value_3 + 1) = cosine_radians_2;
    amount_80 = *((float *)&follow_camera_pose + 3);
    vector_4.m128_i32[0] = sqrtf((float)(*(float *)&follow_camera_state * *(float *)&follow_camera_state) +
                                 AS_FLOAT(v_mulps((Vec128)(uint64)follow_camera_state, (Vec128)(uint64)follow_camera_state).m128_i32[1]));
    vector_4.m128_i32[1] = vector_4.m128_i32[0];
    vector_4.m128_i32[2] = vector_4.m128_i32[0];
    vector_4.m128_i32[3] = vector_4.m128_i32[0];
    LOW8(value_1) = vector_4.m128_f32[0] > 0.050000001;
    vector_5 = v_blendvps((Vec128)value_3, v_divps((Vec128)(uint64)follow_camera_state, vector_4),
                          (Vec128)v_pslld(v_pbroadcastb((Vec128)value_1), 31));
    LOW32(cosine_radians_4) = vector_5.m128_i32[1];
    HIGH32(cosine_radians_4) = vector_5.m128_i32[1];
    vector_61 = vector_5;
    arctangent_of_pair(AS_DOUBLE(vector_5.m128_u64[0] ^ 0x8000000080000000LL), cosine_radians_4);
    vector_6 = (Vec128)LOW32(amount_81);
    follow_camera_yaw_offset = vector_5.m128_i32[0] ^ 0x80000000;
    *(double *)vector_5.m128_u64 = ((float (*)())smoothstep_unit)((float)(amount_81 + -12.0) / 34.0, vector_5.m128_f32[1], amount_3,
                                                                  *(float *)&current_camera_probe_info);
    smooth_value_toward((float *)&first_person_int_2f4150, *(double *)vector_5.m128_u64, AS_DOUBLE(1070386381));
    value_4 = 1066611507;
    smooth_value_toward((float *)&first_person_int_2f4148, AS_DOUBLE((uint64)LOW32(amount_81)), AS_DOUBLE(1066611507));
    smooth_value_toward((float *)&first_person_int_2f414c, AS_DOUBLE(first_person_int_2f4150), AS_DOUBLE(1065772646));
    vector_7 = (Vec128)LOW32(amount_83);
    vector_8.m128_i32[0] = maxf(vector_8.m128_f32[0], amount_5 + 0.30000001);
    vector_9 = vector_3;
    vector_9.m128_i32[0] = minf(vector_3.m128_f32[0], vector_8.m128_f32[0]);
    vector_60 = vector_9;
    if ((uint32)pointer_2 == 1) {
        value_6 = value_5 == 0;
        smoothstep_unit_2 =
            ((float (*)())smoothstep_unit)((float)(amount_81 + -4.0) / 10.0, 1.05, 1.15, *(float *)&current_camera_probe_info);
        amount_10 = amount_9 - *(float *)&smoothstep_unit_2;
        buffer_1[0] = amount_9 - *(float *)&smoothstep_unit_2;
        smoothstep_unit_3 = ((float (*)())smoothstep_unit)((float)(amount_81 + -22.0) / 18.0, amount_9 - *(float *)&smoothstep_unit_2, 1.15,
                                                           *(float *)&current_camera_probe_info);
        amount_11 = vector_10.m128_f32[0] - amount_10;
        vector_11 = vector_10;
        vector_11.m128_f32[0] = amount_11;
        buffer_1[2] = *(float *)&smoothstep_unit_3;
        vector_12 = (Vec128)LOW32(amount_83);
        current_follow_camera_pose_2 = &follow_camera_pose;
        pointer_3 = (uint8 *)&first_person_data_27cece;
        wide_3 = 0u;
        amount_12 = amount_11 - *(float *)&smoothstep_unit_3;
        vector_13 = vector_11;
        vector_13.m128_f32[0] = amount_12;
        vector_14 = vector_10;
        vector_14.m128_i32[0] = minf(vector_10.m128_f32[0], amount_12);
        LOW32(buffer_1[1]) = v_andnps(v_cmpltss(vector_13, (Vec128)0), vector_14).m128_u32[0];
        value_7 = v_cmpless((Vec128)0x41300000u, (Vec128)LOW32(amount_81)).m128_u8[0] &
                  v_cmpltss((Vec128)LOW32(amount_81), (Vec128)0x41C00000u).m128_u8[0];
        value_8 = amount_81 >= 24.0;
        value_10 = 0;
        text_1 = (char *)&first_person_data_27cee0 + 24 * (value_9 & value_6 ^ 1u);
        while (value_10 != 3) {
            value_11 = value_8;
            if (value_10) {
                value_11 = value_7;
                if ((uint32)value_10 != 1)
                    value_11 = vector_6.m128_f32[0] < 4.0;
            }
            amount_13 = buffer_1[value_10];
            for (i = 0; i != 4; ++i)
                *((float *)&wide_3 + i) = (float)(amount_13 * (float)*(int16 *)&text_1[2 * i]) + *((float *)&wide_3 + i);
            vector_15 = vector_7;
            if (!value_11) {
                vector_12.m128_f32[0] = vector_7.m128_f32[0] * -2.0;
                vector_15 = vector_12;
            }
            pointer_4 = (float *)current_follow_camera_pose_2 + value_10 + 65;
            vector_15.m128_f32[0] = vector_15.m128_f32[0] + *((float *)current_follow_camera_pose_2 + value_10 + 62);
            vector_16 = (Vec128)0x41200000u;
            vector_16.m128_i32[0] = minf(10.0, vector_15.m128_f32[0]);
            amount_14 = v_andnps(v_cmpltss(vector_15, (Vec128)0LL), vector_16).m128_f32[0];
            vector_16.m128_f32[0] = (float)pointer_3[2 * value_10];
            value_12 = pointer_3[2 * value_10 + 1];
            *((float *)current_follow_camera_pose_2 + value_10 + 62) = amount_14;
            smoothstep_unit_4 =
                ((float (*)())smoothstep_unit)((float)(amount_14 - (float)(0.1 * vector_16.m128_f32[0])) / (float)(0.1 * (float)value_12),
                                               amount_14 - (float)(0.1 * vector_16.m128_f32[0]), 1.15, 0.69999999);
            smooth_value_toward(pointer_4, smoothstep_unit_4, AS_DOUBLE(1060320051));
            value_10 = value_13 + 1;
            text_1 = (char *)(value_14 + 8);
        }
        HIGH32(cosine_radians_5) = 0;
        vector_17 = (Vec128)0x3EE5C8FAu;
        vector_17.m128_f32[0] = 0.44879895 * amount_82;
        sine_radians_2 = sine_radians(0.44879895 * amount_82, AS_DOUBLE(1055246586));
        if (sine_radians_2)
            amount_15 = 0.64999998;
        else
            amount_15 = 1.0;
        amount_16 = *(float *)&first_person_int_2f4174;
        amount_17 = *(float *)&first_person_int_2f4170;
        vector_17.m128_f32[0] =
            (float)(amount_15 *
                    (float)((float)(*(float *)&first_person_int_2f4174 * -0.89999998) +
                            (float)((float)(*(float *)&first_person_int_2f416c * 2.4000001) +
                                    (float)((float)(vector_17.m128_f32[0] * 0.89999998) * *(float *)&first_person_int_2f4170)))) +
            maxf(2.8, (float)(0.0099999998 * *(float *)&wide_3) + (float)(amount_8 * -0.80000001));
        vector_18 = (Vec128)(uint32)first_person_int_2f4170;
        vector_18.m128_f32[0] = (float)(amount_15 * (float)((float)(*(float *)&first_person_int_2f4174 * -0.15000001) +
                                                            (float)((float)(*(float *)&first_person_int_2f416c * 0.75) +
                                                                    (float)(*(float *)&first_person_int_2f4170 * 0.2)))) +
                                (float)((float)((float)((float)(0.0099999998 * *((float *)&wide_3 + 1)) + (float)(amount_8 * 0.18000001)) +
                                                *((float *)&follow_camera_pose + 1)) +
                                        -2.5);
        if (sine_radians_2)
            amount_18 = amount_6 + 0.12;
        else
            amount_18 = 0.0;
        vector_8 = vector_18;
        vector_8.m128_i32[0] = maxf(vector_18.m128_f32[0], maxf(amount_84 + 0.34999999, amount_18));
        current_follow_camera_pose_3 = vector_17;
        current_follow_camera_pose_3.m128_i32[0] = maxf(vector_17.m128_f32[0], 2.8);
        vector_19 = vector_60;
        value_15 = LOW32(amount_82);
        amount_19 = (float)(*(float *)&first_person_int_2f416c * 6.0) + *((float *)&wide_3 + 2);
        *(float *)&cosine_radians_5 = (float)(amount_82 * 0.44879895) + 1.3;
        vector_19.m128_i32[0] = minf(vector_60.m128_f32[0], vector_8.m128_f32[0]);
        vector_60 = vector_19;
        amount_79 = *((float *)&wide_3 + 3) + 12.0;
        sine_radians(*(float *)&cosine_radians_5, cosine_radians_5);
        vector_6 = (Vec128)LOW32(amount_81);
        amount_20 = (float)(amount_16 * 4.0) + (float)((float)((float)(*(float *)&cosine_radians_5 * 2.5) * amount_17) + amount_19);
        *(double *)vector_19.m128_u64 =
            ((float (*)())smoothstep_unit)((float)(amount_81 + -8.0) * 0.03125, *(float *)&cosine_radians_5, 1.15, amount_20);
        amount_7 = amount_8;
        amount_80 = (float)(vector_19.m128_f32[0] * 8.0) + amount_20;
    } else {
        current_follow_camera_pose_3 = current_follow_camera_pose;
        current_follow_camera_pose_3.m128_i32[0] = maxf(current_follow_camera_pose.m128_f32[0], 5.0);
        value_15 = LOW32(amount_82);
        amount_79 = 0.0;
    }
    HIGH32(cosine_radians_6) = 0;
    amount_21 = vector_59.m128_f32[0];
    *(float *)&cosine_radians_6 = (float)(amount_7 * 0.64999998) + 0.34999999;
    amount_22 = *(float *)&cosine_radians_6 * (float)(vector_59.m128_f32[0] * first_person_data_243950[(uint32)pointer_2 == 2]);
    if ((uint32)pointer_2 == 2) {
        amount_23 = *(float *)&first_person_int_2f4150;
        amount_24 = (float)(*(float *)&first_person_int_2f4150 * -8.0) - (float)(current_follow_camera_pose_3.m128_f32[0] * 1.15);
        sine_radians(*(float *)&value_15 * 0.37, AS_DOUBLE(first_person_int_2f4150));
        amount_25 =
            (float)((float)((float)(*(float *)&value_15 * 0.37) * 1.4) * (float)((float)(amount_23 * 0.55000001) + 0.44999999)) + amount_24;
        current_follow_camera_pose_4 = current_follow_camera_pose_3;
        current_follow_camera_pose_4.m128_f32[0] = current_follow_camera_pose_3.m128_f32[0] * 0.89999998;
        LOW32(wide_1) = 0x80000000;
        DWORD1(wide_1) = 0x80000000;
        DWORD2(wide_1) = 0x80000000;
        HIGH32(wide_1) = 0x80000000;
        value_16 = -1054867456;
        value_17 = -1054867456;
        current_follow_camera_pose_3.m128_i32[2] = -1054867456;
        current_follow_camera_pose_3.m128_i32[3] = -1054867456;
        current_follow_camera_pose_4.m128_i32[0] =
            v_blendvps(current_follow_camera_pose_3, (Vec128)(*(uint128 *)&current_follow_camera_pose_4 ^ wide_1),
                       v_cmpltss((Vec128)0x41200000u, current_follow_camera_pose_4))
                .m128_u32[0];
        current_follow_camera_pose_3.m128_i32[1] = 0;
        current_follow_camera_pose_3.m128_i32[0] = minf(amount_25, current_follow_camera_pose_4.m128_f32[0]);
        current_follow_camera_pose_4.m128_f32[0] = (float)(*(float *)&value_15 * 0.28999999) + 1.1;
        sine_radians(current_follow_camera_pose_4.m128_f32[0], AS_DOUBLE(1066192077));
        current_follow_camera_pose_4.m128_f32[0] =
            (float)(1.1 * current_follow_camera_pose_4.m128_f32[0]) + (float)((float)(amount_23 * 6.0) + 16.0);
        value_19 = 1005317626;
        *(uint64 *)&amount_26 = DWORD1(follow_camera_pose);
        value_20 = LOW32(amount_84);
        HIGH32(amount_27) = 0;
        *(float *)&amount_27 = amount_22 + current_follow_camera_pose_4.m128_f32[0];
        amount_28 = *(double *)vector_61.m128_u64;
    } else {
        HIGH32(cosine_radians_7) = HIGH32(value_15);
        *(float *)&cosine_radians_7 = *(float *)&value_15 * 0.57999998;
        vector_6.m128_f32[0] = vector_6.m128_f32[0] - *(float *)&first_person_int_2f4148;
        cosine_radians_10 = cosine_radians_3;
        amount_29 = *(float *)&first_person_int_2f414c;
        sine_radians(*(float *)&value_15 * 0.57999998, cosine_radians_6);
        sine_radians((float)(*(float *)&value_15 * 1.0700001) + 0.80000001, cosine_radians_7);
        sine_radians(*(float *)&value_15 * 0.47, cosine_radians_7);
        sine_radians(*(float *)&value_15 * 0.73000002, cosine_radians_7);
        current_follow_camera_pose_3.m128_f32[0] = current_follow_camera_pose_3.m128_f32[0] + 1.2;
        vector_6.m128_f32[0] = vector_6.m128_f32[0] * 0.2;
        vector_20.m128_i32[0] = -1068708659;
        vector_20.m128_i32[1] = -1068708659;
        vector_20.m128_i32[2] = -1068708659;
        vector_20.m128_i32[3] = -1068708659;
        current_follow_camera_pose_3.m128_i32[1] = (current_follow_camera_pose_3.m128_u64[0] ^ 0x8000000080000000LL) >> 32;
        vector_21 = (Vec128)0x40900000u;
        vector_21.m128_i32[0] = minf(4.5, vector_6.m128_f32[0]);
        amount_30 = v_blendvps(vector_21, vector_20, v_cmpltss(vector_6, (Vec128)0xC04CCCCD)).m128_f32[0];
        HIGH32(amount_27) = 0;
        current_follow_camera_pose_3.m128_f32[0] = AS_FLOAT(current_follow_camera_pose_3.m128_i32[0] ^ 0x80000000) - amount_30;
        *(float *)&amount_27 =
            (float)((float)(*(float *)&value_15 * 0.73000002) * (float)((float)(amount_29 * 0.12) + 0.059999999)) + amount_22;
        amount_31 = minf(maxf((float)((float)(*(float *)&value_15 * 0.47) * 0.1) +
                                  (float)((float)((float)((float)(*(float *)&value_15 * 1.0700001) + 0.80000001) * 0.029999999) +
                                          (float)((float)((float)(*(float *)&value_15 * 0.57999998) *
                                                          (float)((float)(amount_29 * 0.050000001) + 0.059999999)) +
                                                  (float)((float)(amount_29 * 0.30000001) + vector_8.m128_f32[0]))),
                              vector_60.m128_f32[0]),
                         maxf(vector_8.m128_f32[0] + 0.34999999, 3.0));
        HIGH32(amount_26) = 0;
        *(float *)&amount_26 = amount_31;
        value_19 = 1008981770;
        value_4 = 1069128090;
        if ((uint32)pointer_2 == 1) {
            vector_22 = vector_60;
            amount_32 = (float)(*(float *)&first_person_int_2f4150 * 0.44999999) + 0.55000001;
            sine_radians(*(float *)&value_15 * 0.57119864, AS_DOUBLE(1008981770));
            amount_7 = amount_33;
            *(float *)&amount_27 =
                *(float *)&amount_27 + (float)((float)(amount_33 * (float)(amount_21 * 1.4)) +
                                               (float)(amount_32 * (float)((float)(*(float *)&value_15 * 0.57119864) * 1.2)));
            vector_23 = (Vec128)0x3F3D3C19u;
            vector_23.m128_f32[0] = (float)(*(float *)&value_15 * 0.73919827) + 0.89999998;
            sine_radians(vector_23.m128_f32[0], AS_DOUBLE(1008981770));
            vector_7.m128_u64[0] = LOW32(amount_83);
            vector_23.m128_f32[0] = (float)(amount_32 * (float)(vector_23.m128_f32[0] * 0.60000002)) + amount_31;
            vector_24 = vector_8;
            vector_24.m128_i32[0] = minf(maxf(vector_8.m128_f32[0] + 0.94999999, 3.5999999), vector_23.m128_f32[0]);
            *(uint64 *)&amount_26 = v_blendvps(vector_24, vector_22, v_cmpltss(vector_23, vector_22)).m128_u64[0];
            current_follow_camera_pose_3.m128_f32[0] =
                (float)((float)(*(float *)&amount_26 - vector_8.m128_f32[0]) * -2.2) + current_follow_camera_pose_3.m128_f32[0];
        } else {
            vector_7.m128_u64[0] = LOW32(amount_83);
        }
        value_20 = LOW32(amount_84);
        amount_28 = *(double *)vector_61.m128_u64;
        cosine_radians_3 = cosine_radians_10;
    }
    HIGH32(amount_34) = HIGH32(value_19);
    *(float *)&amount_34 = *(float *)&value_19 * (float)first_person_data_27ce10[8 * (uint32)pointer_2 + 4];
    if (value_18) {
        first_person_long_2f4124 = *(uint64 *)&amount_28;
        first_person_int_2f412c = current_follow_camera_pose_3.m128_i32[0];
        first_person_int_2f4130 = LOW32(amount_27);
        first_person_int_2f4134 = LOW32(amount_26);
    }
    smooth_value_toward((float *)&first_person_long_2f4124, amount_28, *(double *)&value_4);
    smooth_value_toward((float *)&first_person_long_2f4124 + 1, amount_35, *(double *)&value_4);
    amount_36 = *(float *)&first_person_long_2f4124;
    amount_37 = *((float *)&first_person_long_2f4124 + 1);
    smooth_value_toward((float *)&first_person_int_2f412c, *(double *)current_follow_camera_pose_3.m128_u64, amount_34);
    smooth_value_toward((float *)&first_person_int_2f4130, amount_27, amount_34);
    smooth_value_toward((float *)&first_person_int_2f4134, amount_26, AS_DOUBLE(1068289229));
    amount_38 = amount_37 * amount_37;
    LOW32(value_22) = first_person_int_2f4130;
    vector_25.m128_i32[0] = first_person_int_2f412c;
    vector_25.m128_i32[1] = first_person_int_2f412c;
    vector_25.m128_i32[2] = first_person_int_2f412c;
    vector_25.m128_i32[3] = first_person_int_2f412c;
    HIGH32(value_22) = first_person_int_2f4130 ^ 0x80000000;
    vector_26 = v_fmadd231ps(
        v_mulps(v_shufps((Vec128)(uint64)first_person_long_2f4124, (Vec128)(uint64)first_person_long_2f4124, 225), (Vec128)value_22),
        vector_25, (Vec128)(uint64)first_person_long_2f4124);
    vector_27.m128_i32[0] = maxf(sqrtf((float)(amount_36 * amount_36) + amount_38), 0.050000001);
    vector_27.m128_i32[1] = vector_27.m128_i32[0];
    vector_27.m128_i32[2] = vector_27.m128_i32[0];
    vector_27.m128_i32[3] = vector_27.m128_i32[0];
    if ((uint32)pointer_2 != 2) {
        vector_28 = (Vec128)0x3EB33333u;
        vector_29.m128_i32[0] = -1095552205;
        vector_29.m128_i32[1] = -1095552205;
        vector_29.m128_i32[2] = -1095552205;
        vector_29.m128_i32[3] = -1095552205;
        *(uint64 *)&amount_26 = (uint32)first_person_int_2f4134;
        vector_28.m128_i32[0] = minf(0.34999999, *(float *)&follow_camera_speed_blend);
        amount_39 = v_blendvps(vector_28, vector_29, v_cmpltss((Vec128)(uint32)follow_camera_speed_blend, (Vec128)0xBEB33333)).m128_f32[0];
        sine_radians(amount_39, *(double *)vector_26.m128_u64);
        amount_40 = vector_25.m128_f32[0] * amount_39;
        vector_30 = vector_25;
        vector_30.m128_f32[0] = amount_40 * 0.40000001;
        vector_31 = (Vec128)0x3F99999Au;
        vector_31.m128_i32[0] = minf(1.2, amount_40 * 0.40000001);
        *(float *)&amount_26 = *(float *)&amount_26 + v_andnps(v_cmpltss(vector_30, (Vec128)0), vector_31).m128_f32[0];
    }
    vector_32 = v_divps(vector_26, vector_27);
    if (value_21) {
        first_person_long_2f4138 = vector_32.m128_u64[0];
        first_person_int_2f4140 = LOW32(amount_26);
        first_person_int_2f4144 = 0;
    }
    amount_41 = amount_81;
    if ((uint32)pointer_2 == 2) {
        first_person_long_2f4138 = vector_32.m128_u64[0];
        vector_33 = (Vec128)0x420C6666u;
        vector_34.m128_i32[0] = 1104098099;
        vector_34.m128_i32[1] = 1104098099;
        vector_34.m128_i32[2] = 1104098099;
        vector_34.m128_i32[3] = 1104098099;
        vector_35 = (Vec128)(uint32)first_person_int_2f4140;
        vector_35.m128_f32[0] = *(float *)&first_person_int_2f4140 - pointer_1[6];
        vector_33.m128_i32[0] = minf(35.099998, vector_35.m128_f32[0]);
        first_person_int_2f4140 = v_blendvps(vector_33, vector_34, v_cmpltss(vector_35, (Vec128)0x41CF3333u)).m128_u32[0];
    } else {
        *(uint64 *)&amount_42 = *((uint32 *)pointer_1 + 6);
        *(float *)&amount_42 = *(float *)&amount_42 / vector_7.m128_f32[0];
        smooth_value_toward((float *)&first_person_int_2f4144, amount_42, AS_DOUBLE(1082130432));
        smooth_value_toward((float *)&first_person_long_2f4138, *(double *)vector_32.m128_u64, AS_DOUBLE(1075419546));
        LOW32(amount_43) = vector_32.m128_i32[1];
        HIGH32(amount_43) = vector_32.m128_i32[1];
        smooth_value_toward((float *)&first_person_long_2f4138 + 1, amount_43, AS_DOUBLE(1075419546));
        first_person_int_2f4140 = approach_value_exponential(
            (float)((float)(vector_7.m128_f32[0] * *(float *)&first_person_int_2f4144) + *(float *)&first_person_int_2f4140) - pointer_1[6],
            amount_26, AS(vec_f4, 1.35), *(double *)vector_7.m128_u64);
        vector_32 = (Vec128)(uint64)first_person_long_2f4138;
        amount_44 = maxf(*((float *)&first_person_data_243ca8 + value_23), *(float *)&first_person_int_2f4140 * 0.55000001);
        value_24 = *((uint32 *)&first_person_data_243ca8 + value_23);
        if ((float)((float)(*(float *)&first_person_long_2f4138 * amount_3) +
                    (float)(cosine_radians_3 * *((float *)&first_person_long_2f4138 + 1))) > AS_FLOAT(LOW32(amount_44) ^ 0x80000000)) {
            HIGH32(amount_45) = 0;
            *(float *)&amount_45 = amount_44 * amount_78;
            smooth_value_toward((float *)&first_person_long_2f4138, amount_45, AS_DOUBLE(1078774989));
            HIGH32(amount_45) = HIGH32(value_24);
            *(float *)&amount_45 = amount_44 * AS_FLOAT(LOW32(cosine_radians_3) ^ 0x80000000);
            smooth_value_toward((float *)&first_person_long_2f4138 + 1, amount_45, AS_DOUBLE(1078774989));
            vector_32 = (Vec128)(uint64)first_person_long_2f4138;
        }
    }
    vector_36.m128_i32[0] = vector_32.m128_i32[1];
    *(uint64 *)((char *)vector_36.m128_u64 + 4) = JOIN64(vector_32.m128_u32[3], vector_32.m128_u32[1]);
    vector_36.m128_i32[3] = vector_32.m128_i32[3];
    amount_46 = minf(amount_41, 42.0);
    *(float *)&wide_2 = amount_46;
    vector_38 = vector_36;
    vector_38.m128_f32[0] = (float)(vector_32.m128_f32[0] * vector_32.m128_f32[0]) + (float)(vector_36.m128_f32[0] * vector_36.m128_f32[0]);
    amount_47 = sqrtf(vector_38.m128_f32[0]);
    vector_37 = vector_38;
    vector_37.m128_f32[0] = amount_47;
    vector_38.m128_i32[1] = 0;
    if ((uint32)pointer_2 == 2) {
        amount_48 = (float)(amount_46 * 0.016000001) + 0.95999998;
    } else {
        wide_2 = *(uint128 *)&PUT_DOWN(v_cmpltss(vector_37, (Vec128)0x40C00000u)) & 0x40C00000;
        amount_48 = (float)((float)(amount_46 * 0.41999999) + 16.0) + *(float *)&wide_2;
    }
    amount_49 = *(float *)&value_20 * 0.60000002;
    HIGH32(value_25) = 0;
    *(float *)&cosine_radians_8 = (float)(amount_48 * *(float *)&cosine_radians_8) - vector_32.m128_f32[1];
    *(float *)&value_25 = (float)(*(float *)&amount_28 * amount_48) - vector_32.m128_f32[0];
    amount_50 = *(float *)&cosine_radians_8;
    value_26 = value_25 ^ 0x80000000;
    arctangent = arctangent_of_pair(AS_DOUBLE(value_25 ^ 0x8000000080000000LL), cosine_radians_8);
    amount_51 = *(float *)&first_person_int_2f4140;
    value_29 = value_25 ^ 0x8000000080000000LL;
    if ((uint32)pointer_2 == 2) {
        HIGH32(amount_52) = HIGH32(value_15);
        *(float *)&amount_52 = (float)*(int16 *)(arctangent + value_27 + 4) * 0.00017453292;
    } else {
        HIGH32(amount_53) = HIGH32(value_20);
        *(float *)&amount_53 = amount_49 - *(float *)&first_person_int_2f4140;
        arctangent_of_pair(amount_53, *(double *)vector_37.m128_u64);
        LOW32(wide_2) = LOW32(amount_53);
        vector_39 = (Vec128)0x3F0CCCCDu;
        vector_39.m128_f32[0] = 0.55000001 - amount_55;
        vector_38.m128_i32[0] = sqrtf((float)(*(float *)&value_25 * *(float *)&value_25) + (float)(amount_54 * amount_54));
        arctangent_of_pair(*(double *)vector_39.m128_u64, *(double *)vector_38.m128_u64);
        vector_40.m128_i32[0] = -1083681130;
        vector_40.m128_i32[1] = -1083681130;
        vector_40.m128_i32[2] = -1083681130;
        vector_40.m128_i32[3] = -1083681130;
        vector_41.m128_i32[0] = -1095583550;
        vector_41.m128_i32[1] = -1095583550;
        vector_41.m128_i32[2] = -1095583550;
        vector_41.m128_i32[3] = -1095583550;
        vector_42 = v_blendvps(vector_41, vector_40, v_cmpltss(vector_37, (Vec128)0x40C00000u));
        vector_43 = (Vec128)0xBDFA35DD;
        vector_41.m128_i32[0] = 1045854032;
        vector_41.m128_i32[1] = 1045854032;
        vector_41.m128_i32[2] = 1045854032;
        vector_41.m128_i32[3] = 1045854032;
        vector_43.m128_i32[0] = minf(-0.12217305, vector_39.m128_f32[0]);
        value_30 = v_blendvps(vector_43, vector_42, v_cmpltss(vector_39, vector_42)).m128_u64[0];
        vector_43.m128_i32[0] = 1041168949;
        vector_43.m128_i32[1] = 1041168949;
        vector_43.m128_i32[2] = 1041168949;
        vector_43.m128_i32[3] = 1041168949;
        LOW32(amount_56) = v_blendvps(vector_41, vector_43, v_cmpltss(vector_37, (Vec128)0x40E00000u)).m128_u32[0];
        if (amount_47 < 7.0)
            amount_57 = -0.87266463;
        else
            amount_57 = -0.38397244;
        amount_58 = minf(*(float *)&value_30, maxf(*(float *)&wide_2 + amount_56, amount_57));
        HIGH32(amount_52) = HIGH32(value_30);
        amount_50 = amount_79;
        *(float *)&amount_52 = (float)(amount_79 * 0.017453292) + amount_58;
    }
    vector_37.m128_f32[0] = (float)(amount_47 * amount_47) + (float)((float)(amount_51 - amount_49) * (float)(amount_51 - amount_49));
    amount_59 = sqrtf(vector_37.m128_f32[0]);
    vector_44 = vector_37;
    if ((uint32)pointer_2 == 2) {
        vector_45 = (Vec128)0x41600000u;
        vector_44.m128_f32[0] = (float)(amount_59 + -18.0) * 0.31999999;
        vector_45.m128_i32[0] = minf(14.0, vector_44.m128_f32[0]);
        vector_46.m128_i32[0] = 1109393408;
        vector_46.m128_i32[1] = 1109393408;
        vector_46.m128_i32[2] = 1109393408;
        vector_46.m128_i32[3] = 1109393408;
        amount_60 = amount_80 - v_andnps(v_cmpltss(vector_44, (Vec128)0), vector_45).m128_f32[0];
        vector_47 = (Vec128)(uint32)first_person_int_2f4150;
        vector_48 = (Vec128)0x42B40000u;
        vector_47.m128_f32[0] = (float)(amount_7 * -3.0) + (float)((float)(*(float *)&first_person_int_2f4150 * 3.5) + amount_60);
        vector_48.m128_i32[0] = minf(90.0, vector_47.m128_f32[0]);
        value_31 = v_blendvps(vector_48, vector_46, v_cmpltss(vector_47, (Vec128)0x42200000u)).m128_u32[0];
    } else {
        amount_84 = amount_7;
        vector_60.m128_i32[0] = value_26;
        vector_61.m128_i32[0] = LOW32(amount_52);
        absolute_value_camera_4 = absolute_value_camera(*((float *)&follow_camera_slip_values + 2)) / 0.017453292;
        *(uint64 *)&amount_52 = vector_61.m128_u32[0];
        value_29 = vector_60.m128_u32[0];
        amount_7 = amount_84;
        vector_7.m128_u64[0] = LOW32(amount_83);
        *(float *)&value_15 = amount_82;
        smoothstep_unit_5 = ((float (*)())smoothstep_unit)((float)(absolute_value_camera_4 + -28.0) / 30.0, amount_50,
                                                           absolute_value_camera_4, *(float *)&wide_2);
        amount_61 = *(float *)&smoothstep_unit_5;
        smoothstep_unit_6 = ((float (*)())smoothstep_unit)((float)(absolute_value_camera_4 + -8.0) / 18.0, *(float *)&smoothstep_unit_5,
                                                           absolute_value_camera_4, -8.0);
        amount_62 = *(float *)&smoothstep_unit_6;
        smoothstep_unit_7 =
            ((float (*)())smoothstep_unit)((float)(amount_81 + -8.0) * 0.03125, amount_61, *(float *)&smoothstep_unit_6, -8.0);
        amount_63 = (float)((float)(*(float *)&smoothstep_unit_7 * (float)(1.0 - amount_62)) * 6.0) + amount_80;
        *(float *)&smoothstep_unit_7 = amount_62 * (float)(1.0 - amount_61);
        vector_49 = (Vec128)0x41000000u;
        amount_64 = (float)(maxf(amount_61, *(float *)&camera_shake_impact_amount) * 7.0) +
                    (float)((float)(*(float *)&smoothstep_unit_7 * -3.5) + amount_63);
        vector_50 = (Vec128)LOW32(amount_59);
        vector_50.m128_f32[0] = (float)(amount_59 + -18.0) * 0.22;
        vector_49.m128_i32[0] = minf(8.0, vector_50.m128_f32[0]);
        vector_50.m128_f32[0] = v_andnps(v_cmpltss(vector_50, (Vec128)0), vector_49).m128_f32[0];
        vector_51 = (Vec128)0x40A00000u;
        vector_50.m128_f32[0] = amount_64 - vector_50.m128_f32[0];
        vector_52 = (Vec128)0x41400000u;
        vector_52.m128_f32[0] = (float)(12.0 - amount_59) * 0.30000001;
        vector_51.m128_i32[0] = minf(5.0, vector_52.m128_f32[0]);
        vector_53 = v_andnps(v_cmpltss(vector_52, (Vec128)0), vector_51);
        vector_51.m128_i32[0] = 1111490560;
        vector_51.m128_i32[1] = 1111490560;
        vector_51.m128_i32[2] = 1111490560;
        vector_51.m128_i32[3] = 1111490560;
        amount_65 = vector_53.m128_f32[0] + vector_50.m128_f32[0];
        vector_54 = vector_53;
        vector_54.m128_f32[0] = amount_65;
        vector_55 = (Vec128)0x42A40000u;
        vector_55.m128_i32[0] = minf(82.0, amount_65);
        value_31 = v_blendvps(vector_55, vector_51, v_cmpltss(vector_54, (Vec128)0x42400000u)).m128_u32[0];
    }
    if (value_28) {
        value_32 = value_29;
        HIGH32(first_person_long_2f4154) = LOW32(amount_52);
        LOW32(first_person_int_2f415c[0]) = value_31;
    } else {
        value_32 = (uint32)first_person_long_2f4154;
    }
    HIGH32(amount_66) = HIGH32(value_29);
    *(float *)&amount_66 = *(float *)&value_29 - *(float *)&value_32;
    wrap_angle_signed_2 = wrap_angle_signed(amount_66);
    amount_67 = *(float *)&value_32 + approach_value_exponential(0.0, amount_66, AS(vec_f4, first_person_data_244030[wrap_angle_signed_2]),
                                                                 *(double *)vector_7.m128_u64);
    HIGH32(amount_66) = HIGH32(value_32);
    *(float *)&amount_66 = amount_67;
    wrap_angle_signed(amount_66);
    *(float *)&first_person_long_2f4154 = amount_67;
    smooth_value_toward((float *)&first_person_long_2f4154 + 1, amount_52, AS_DOUBLE(1089260749));
    smooth_value_toward(first_person_int_2f415c, amount_68, AS_DOUBLE(1075419546));
    if ((uint32)pointer_2 == 2) {
        amount_69 = 3.2;
        amount_70 = 0.31;
        cosine_radians_9 = 0.0;
    } else {
        *(uint64 *)&cosine_radians_9 = AT(uint32, value_33, 16);
        amount_69 = 5.0;
        amount_70 = 0.81;
    }
    value_34 = first_person_long_2f4138;
    vector_56 = (Vec128)AT(uint32, value_33, 20);
    amount_71 = *(float *)&value_15 * amount_70;
    amount_72 = AT(float, value_33, 24) - (float)(0.017453292 * (float)((float)(amount_7 * vector_59.m128_f32[0]) * amount_69));
    sine_radians(*(float *)&value_15 * amount_70, cosine_radians_9);
    if ((uint32)pointer_2 == 2)
        amount_75 = 0.44999999;
    else
        amount_75 = (float)((float)(*(float *)&first_person_int_2f414c * 0.75) + 0.25) * 3.4000001;
    amount_76 = amount_73 + amount_74;
    vector_57 = (Vec128)(uint64)first_person_long_2f4154;
    value_35 = LOW32(cosine_radians_9);
    vector_58 = vector_56;
    vector_58.m128_i32[1] = value_35;
    amount_77 = first_person_int_2f415c[0] + *pointer_5;
    *(uint64 *)arg_3 = value_34;
    AT(float, arg_3, 8) = amount_76;
    AT(uint64, arg_3, 12) = v_addps(vector_58, vector_57).m128_u64[0];
    AT(float, arg_3, 20) = (float)((float)(amount_75 * amount_71) * 0.017453292) + amount_72;
    AT(float, arg_3, 24) = amount_77;
}

// Eases the camera offset and angles toward new targets. Careful: this C does not know where the original gets
// rdx, xmm4_8, xmm5_8 from; the ELF uses the exact code.
void smooth_camera_offsets(float *pointer_1, float *pointer_2, double amount_1, float amount_2, double amount_3) {
    float amount_4, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_14;
    double amount_5, cosine_radians_2, amount_13, cosine_radians_3, cosine_radians_4;
    int64 value_1, value_2, value_4;
    int value_3;
    float buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    amount_5 = 0;
    value_1 = 0;
    value_4 = 0;
    cosine_radians_4 = 0;
    amount_4 = *(float *)&amount_1;
    sine_radians(amount_2, *(double *)&amount_2);
    cosine_radians_2 = ((double (*)())cosine_radians)(pointer_1, pointer_2, amount_5, amount_2, amount_3, amount_1);
    amount_6 = pointer_2[1];
    value_2 = 0;
    amount_7 = (float)(*(float *)&cosine_radians_2 * amount_6) + (float)(amount_2 * *pointer_2);
    amount_8 = (float)(amount_2 * amount_6) - (float)(*(float *)&cosine_radians_2 * *pointer_2);
    buffer_1[0] = amount_7;
    buffer_1[1] = amount_8;
    buffer_1[2] = pointer_2[2];
    amount_9 = *(float *)value_1;
    amount_10 = AT(float, value_1, 4);
    while (value_2 != 3) {
        pointer_1[value_2] = (float)(amount_4 * (float)(buffer_1[value_2] - pointer_1[value_2])) + pointer_1[value_2];
        ++value_2;
    }
    value_3 = HIGH32(cosine_radians_2);
    amount_11 = (float)(amount_2 * amount_10) - (float)(*(float *)&cosine_radians_2 * amount_9);
    amount_12 = (float)(*(float *)&cosine_radians_2 * amount_10) + (float)(amount_2 * amount_9);
    *(uint64 *)&amount_13 = AT(uint32, value_1, 8);
    *(float *)&amount_13 = *(float *)&amount_13 - pointer_2[2];
    HIGH32(cosine_radians_3) = value_3;
    LOW32(cosine_radians_3) = sqrtf((float)((float)(amount_12 - amount_7) * (float)(amount_12 - amount_7)) +
                                    (float)((float)(amount_11 - amount_8) * (float)(amount_11 - amount_8)));
    arctangent_of_pair(amount_13, cosine_radians_3);
    pointer_1[4] = (float)(amount_4 * (float)(*(float *)&amount_13 - pointer_1[4])) + pointer_1[4];
    LOW32(amount_14) = value_4 ^ 0x80000000;
    HIGH32(amount_13) = (value_4 ^ 0x8000000080000000LL) >> 32;
    arctangent_of_pair(AS_DOUBLE(value_4 ^ 0x8000000080000000LL), cosine_radians_4);
    *(float *)&cosine_radians_3 = pointer_1[3];
    *(float *)&amount_13 = amount_14 - *(float *)&cosine_radians_3;
    wrap_angle_signed(amount_13);
    pointer_1[3] = (float)(amount_4 * (float)(amount_14 - *(float *)&cosine_radians_3)) + *(float *)&cosine_radians_3;
    pointer_1[6] = (float)(amount_4 * (float)(*(float *)&amount_3 - pointer_1[6])) + pointer_1[6];
    pointer_1[5] = (float)(1.0 - amount_4) * pointer_1[5];
}

// Probably: adjusts camera lag and field of view from speed. Careful: this C does not know where the original
// gets rcx, rdx, xmm4_4, xmm5_4 from; the ELF uses the exact code.
void update_speed_camera_effects(uint32 *pointer_1, uint32 arg_1, int64 arg_2) {
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    float amount_15, amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, approach_value_exponential_2, amount_24,
        approach_value_exponential_3, amount_25, amount_26, amount_27;
    Vec128 vector_1, current_follow_camera_flat_speed, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9,
        vector_10, vector_11, vector_12, vector_13;
    Vec128 vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24,
        vector_25, vector_26, vector_27;
    Vec128 vector_28, vector_29, vector_30, vector_31;
    int64 value_1, value_2, value_3, value_5;
    char smooth_value_toward_2, value_4;
    double smoothstep_unit_2, amount_23, cosine_radians_2;
    uint32 value_6, value_7;
    float *pointer_2;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_3 = 0;
    amount_20 = 0;
    amount_24 = 0;
    amount_1 = 0.0;
    vector_1 = (Vec128)*pointer_1;
    current_follow_camera_flat_speed = (Vec128)(uint32)follow_camera_flat_speed;
    current_follow_camera_flat_speed.m128_f32[0] = *(float *)&follow_camera_flat_speed / 28.0;
    vector_2 = (Vec128)0x3F800000u;
    vector_2.m128_i32[0] = minf(1.0, *(float *)&follow_camera_flat_speed / 28.0);
    LOW32(amount_2) = v_andnps(v_cmpltss(current_follow_camera_flat_speed, (Vec128)0), vector_2).m128_u32[0];
    amount_3 = minf(*(float *)&floor_height_ahead, *(float *)&first_person_int_2cb4a4);
    if (amount_3 >= 39.5) {
        if (*(float *)&first_person_int_2f4198 <= 0.0)
            goto LABEL_8;
        amount_5 = *(float *)&first_person_int_2f4198 - (float)(vector_1.m128_f32[0] * maxf(*(float *)&follow_camera_flat_speed, 10.0));
    } else {
        first_person_int_2f419c = LOW32(amount_3);
        vector_3 = (Vec128)0x3EE66666u;
        vector_4 = (Vec128)0x42080000u;
        vector_5.m128_i32[0] = 1092616192;
        vector_5.m128_i32[1] = 1092616192;
        vector_5.m128_i32[2] = 1092616192;
        vector_5.m128_i32[3] = 1092616192;
        vector_3.m128_f32[0] = (float)(*(float *)&follow_camera_flat_speed * 0.44999999) + 8.0;
        vector_4.m128_i32[0] = minf(34.0, vector_3.m128_f32[0]);
        LOW32(amount_4) = v_blendvps(vector_4, vector_5, v_cmpltss(vector_3, (Vec128)0x41200000u)).m128_u32[0];
        if (*(float *)&floor_height_ahead >= 39.5) {
            vector_6 = (Vec128)0x3F866666u;
            vector_7.m128_i32[0] = 1102053376;
            vector_7.m128_i32[1] = 1102053376;
            vector_7.m128_i32[2] = 1102053376;
            vector_7.m128_i32[3] = 1102053376;
            vector_6.m128_f32[0] = (float)(*(float *)&follow_camera_flat_speed * 1.05) + 8.0;
            vector_8 = (Vec128)0x429C0000u;
            vector_8.m128_i32[0] = minf(78.0, vector_6.m128_f32[0]);
            LOW32(amount_1) = v_blendvps(vector_8, vector_7, v_cmpltss(vector_6, (Vec128)0x41B00000u)).m128_u32[0];
        }
        amount_5 = amount_4 + amount_1;
    }
    first_person_int_2f4198 = LOW32(amount_5);
LABEL_8:
    value_1 = *((uint8 *)pointer_1 + 49);
    vector_9 = (Vec128) * (uint32 *)((char *)camera_probe_distances + (uint32)(4 * value_1));
    vector_10 = vector_9;
    if (vector_9.m128_f32[0] >= 1.0)
        vector_10 = (Vec128)camera_probe_distances[value_1 + 2];
    amount_6 = 0.0;
    amount_7 = amount_2;
    if (arg_1 < 3)
        amount_7 = 0.0;
    amount_8 = 0.0;
    if (arg_1 != 2) {
        vector_11 = vector_1;
        vector_11.m128_f32[0] = vector_1.m128_f32[0] + *(float *)&first_person_int_2f41c0;
        LOW32(amount_8) = v_andnps(v_cmpltss((Vec128)(uint32)speed_effect_blend, (Vec128)0x3F800000u),
                                   v_andnps(v_cmpltss((Vec128)(uint32)first_person_int_2cb49c, (Vec128)0x3F800000u), vector_11))
                              .m128_u32[0];
    }
    amount_9 = AT(float, arg_2, 4);
    amount_10 = AT(float, arg_2, 8);
    amount_11 = *(float *)arg_2;
    first_person_int_2f41c0 = LOW32(amount_8);
    amount_27 = *(float *)&camera_subject_length;
    if (arg_1 != 2) {
        if (*(float *)&speed_effect_blend >= 1.0) {
            amount_6 = *((float *)&follow_camera_pose + value_1 + 84);
            if (amount_8 >= 0.40000001)
                amount_6 = maxf(0.0, amount_6 - (float)(vector_1.m128_f32[0] * (float)((float)(amount_7 * -0.34999999) + 1.0)));
        } else {
            amount_6 = minf(3.0, (float)(vector_1.m128_f32[0] * (float)((float)((float)(amount_7 * -0.40000001) + 1.0) * 2.5)) +
                                     *((float *)&follow_camera_pose + value_1 + 84));
        }
    }
    *((float *)&follow_camera_pose + value_1 + 84) = amount_6;
    amount_12 = amount_6 + AT(float, arg_2, 8);
    AT(float, arg_2, 8) = amount_12;
    if (arg_1 <= 2)
        amount_13 = *(float *)&first_person_int_2f419c + -0.75;
    else
        amount_13 = minf(
            *(float *)&first_person_int_2f419c + -0.30000001,
            maxf(maxf(*(float *)&camera_subject_length, 1.7) + 0.22,
                 AS_FLOAT(v_cmpltss((Vec128)0, (Vec128) * ((uint32 *)&follow_camera_pose + value_1 + 84)).m128_u32[0] & LOW32(amount_12))));
    vector_12 = AS(Vec128, 0u);
    if (arg_1 != 2 && *(float *)&first_person_int_2f4198 > 0.0) {
        vector_12 = AS(Vec128, 0u);
        vector_12.m128_i32[0] = minf(0.0, maxf(amount_13, 0.94999999) - amount_12);
    }
    vector_13.m128_i32[0] = 1077097267;
    vector_13.m128_i32[1] = 1077097267;
    vector_13.m128_i32[2] = 1077097267;
    vector_13.m128_i32[3] = 1077097267;
    vector_14.m128_i32[0] = 1065353216;
    vector_14.m128_i32[1] = 1065353216;
    vector_14.m128_i32[2] = 1065353216;
    vector_14.m128_i32[3] = 1065353216;
    smooth_value_toward_2 = smooth_value_toward(
        (float *)&first_person_int_2f4194, *(double *)vector_12.m128_u64,
        *(double *)v_blendvps(vector_14, vector_13, v_cmpltss(vector_12, (Vec128)(uint32)first_person_int_2f4194)).m128_u64);
    AT(float, arg_2, 8) = *(float *)&first_person_int_2f4194 + AT(float, arg_2, 8);
    speed_effect_velocity = *(uint64 *)arg_2;
    first_person_int_2f4184 = AT(uint32, arg_2, 8);
    if (arg_1 == 2 || *(float *)&obstacle_clearance_factor >= 1.0 ||
        (amount_14 = *(float *)&speed_effect_amount, *(float *)&follow_camera_flat_speed >= 2.0) && *(float *)&speed_effect_amount <= 1.0) {
        speed_effect_amount = 0;
    LABEL_30:
        value_4 = 0;
        goto LABEL_31;
    }
    *(float *)&speed_effect_amount = vector_1.m128_f32[0] + *(float *)&speed_effect_amount;
    if ((float)(vector_1.m128_f32[0] + amount_14) <= 1.0)
        goto LABEL_30;
    vector_10.m128_i32[0] = minf(vector_10.m128_f32[0], *(float *)&obstacle_clearance_factor);
    value_4 = 1;
LABEL_31:
    pointer_2 = (float *)(value_3 + value_2 + 316);
    if (smooth_value_toward_2) {
        amount_15 = 1.0;
        if (*(float *)&speed_effect_blend >= 1.0) {
            if (*(float *)&first_person_int_2cb49c < 1.0)
                amount_15 = *pointer_2;
        } else {
            amount_15 = (float)(vector_1.m128_f32[0] * -1.2) + *pointer_2;
        }
        vector_10 = vector_9;
        vector_10.m128_i32[0] = minf(vector_9.m128_f32[0], amount_15);
        vector_9 = vector_10;
    }
    if (*pointer_2 <= vector_10.m128_f32[0]) {
        *(float *)&first_person_int_2f41ac = *(float *)&first_person_int_2f41ac - vector_1.m128_f32[0];
        if (*(float *)&first_person_int_2f41ac <= 0.0)
            smooth_value_toward((float *)(value_3 + value_2 + 316), *(double *)vector_10.m128_u64,
                                AS_DOUBLE((uint64)AS_UINT32((float)((float)(amount_2 * -0.44999999) + 1.0) * 2.5)));
    } else {
        vector_15 = (Vec128)0xC1100000;
        vector_15.m128_f32[0] = (float)(amount_2 * -9.0) + 16.0;
        if (value_4) {
            vector_16.m128_i32[0] = 1077936128;
            vector_16.m128_i32[1] = 1077936128;
            vector_16.m128_i32[2] = 1077936128;
            vector_16.m128_i32[3] = 1077936128;
            vector_15.m128_u64[0] = v_blendvps(vector_15, vector_16, v_cmpltss(vector_10, vector_9)).m128_u64[0];
        }
        smooth_value_toward((float *)(value_3 + value_2 + 316), *(double *)vector_10.m128_u64, *(double *)vector_15.m128_u64);
        first_person_int_2f41ac = 1048576000;
    }
    vector_17 = (Vec128) * (uint32 *)pointer_2;
    vector_18.m128_i32[0] = 1028443341;
    vector_18.m128_i32[1] = 1028443341;
    vector_18.m128_i32[2] = 1028443341;
    vector_18.m128_i32[3] = 1028443341;
    vector_17.m128_i32[0] = minf(vector_17.m128_f32[0], vector_9.m128_f32[0]);
    vector_19 = (Vec128)0x3F800000u;
    vector_19.m128_i32[0] = minf(1.0, vector_17.m128_f32[0]);
    LOW32(amount_26) = v_blendvps(vector_19, vector_18, v_cmpltss(vector_17, (Vec128)0x3D4CCCCDu)).m128_u32[0];
    *pointer_2 = amount_26;
    vector_17.m128_f32[0] = get_clamped_camera_distance();
    amount_16 = AT(float, arg_2, 8);
    amount_17 = 1.0;
    vector_20 = (Vec128)LOW32(amount_16);
    vector_20.m128_f32[0] = amount_16 - vector_17.m128_f32[0];
    if (arg_1 == 2) {
        smoothstep_unit_2 = ((float (*)())smoothstep_unit)(*(float *)&first_person_int_2f41a0, vector_20.m128_f32[0], amount_16, 1.0);
        amount_17 = *(float *)&smoothstep_unit_2;
    }
    vector_21 = vector_20;
    vector_21.m128_f32[0] = vector_20.m128_f32[0] * amount_17;
    amount_18 = (float)(amount_11 * amount_11) + (float)(amount_9 * amount_9);
    vector_22 = vector_21;
    vector_22.m128_f32[0] = (float)(vector_21.m128_f32[0] * vector_21.m128_f32[0]) + amount_18;
    amount_19 = sqrtf(vector_22.m128_f32[0]);
    vector_23 = vector_22;
    if (BYTE8(camera_probe_info)) {
        vector_24 = AS(Vec128, 0u);
    } else {
        vector_24 = (Vec128)0x40000000u;
        vector_24.m128_i32[0] = minf(2.0, amount_19);
    }
    vector_23.m128_f32[0] = amount_19 * amount_26;
    if (arg_1 < 3)
        vector_24 = AS(Vec128, 0u);
    HIGH32(value_5) = vector_23.m128_i32[1];
    LOW32(value_5) = sqrtf((float)(vector_24.m128_f32[0] * vector_24.m128_f32[0]) - (float)(vector_23.m128_f32[0] * vector_23.m128_f32[0]));
    smooth_value_toward((float *)&first_person_int_2f41b0, AS_DOUBLE(v_cmpltss(vector_23, vector_24).m128_u64[0] & value_5),
                        AS_DOUBLE((uint64)AS_UINT32((float)(amount_2 * -4.0) + 8.0)));
    *(float *)arg_2 = *pointer_2 * *(float *)arg_2;
    AT(float, arg_2, 4) = *pointer_2 * AT(float, arg_2, 4);
    amount_21 = (float)((float)(amount_20 * *pointer_2) + (float)(amount_16 - amount_20)) + *(float *)&first_person_int_2f41b0;
    AT(float, arg_2, 8) = amount_21;
    if (arg_1 <= 2) {
        vector_25 = (Vec128)DWORD1(follow_camera_pose);
        vector_26.m128_i32[0] = 1058642330;
        vector_26.m128_i32[1] = 1058642330;
        vector_26.m128_i32[2] = 1058642330;
        vector_26.m128_i32[3] = 1058642330;
        vector_25.m128_f32[0] = *((float *)&follow_camera_pose + 1) + -0.64999998;
        vector_27 = (Vec128)0x3FECCCCDu;
        vector_27.m128_i32[0] = minf(1.85, *((float *)&follow_camera_pose + 1) + -0.64999998);
        LOW32(amount_22) = v_blendvps(vector_27, vector_26, v_cmpltss(vector_25, (Vec128)0x3F19999Au)).m128_u32[0];
    } else {
        amount_22 = 0.30000001;
    }
    HIGH32(amount_23) = 0;
    LOW32(amount_23) = maxf(0.0, (float)(*(float *)&first_person_int_2cb4a8 + amount_22) - amount_21);
    if (*(float *)&amount_23 <= *(float *)&first_person_int_2f41b4) {
        approach_value_exponential_3 = approach_value_exponential(*(float *)&first_person_int_2f41b4, amount_23, AS(vec_f4, 3.0),
                                                                  AS_DOUBLE((uint64)vector_1.m128_u32[0]));
    } else {
        approach_value_exponential_2 = approach_value_exponential(*(float *)&first_person_int_2f41b4, amount_23, AS(vec_f4, 20.0),
                                                                  AS_DOUBLE((uint64)vector_1.m128_u32[0]));
        approach_value_exponential_3 = maxf(approach_value_exponential_2, amount_24 + -0.15000001);
    }
    first_person_int_2f41b4 = LOW32(approach_value_exponential_3);
    AT(float, arg_2, 8) = approach_value_exponential_3 + AT(float, arg_2, 8);
    first_person_long_2f4188 = *(uint64 *)arg_2;
    first_person_int_2f4190 = AT(uint32, arg_2, 8);
    *(float *)&value_6 = (float)(amount_27 * 0.60000002) - *(float *)&first_person_int_2f4190;
    vector_28 = (Vec128)AT(uint32, arg_2, 16);
    arctangent_of_pair(AS_DOUBLE(value_6), AS_DOUBLE((uint64)AS_UINT32(sqrtf((float)(*(float *)arg_2 * *(float *)arg_2) +
                                                                             (float)(AT(float, arg_2, 4) * AT(float, arg_2, 4))))));
    vector_28.m128_f32[0] = vector_28.m128_f32[0] + *(float *)&value_6;
    *(float *)&value_7 = (float)(amount_27 * 0.60000002) - amount_10;
    HIGH32(cosine_radians_2) = 0;
    LOW32(cosine_radians_2) = sqrtf(amount_18);
    arctangent_of_pair(AS_DOUBLE(value_7), cosine_radians_2);
    vector_29 = (Vec128)0x3FB33333u;
    amount_25 = vector_28.m128_f32[0] - *(float *)&value_7;
    vector_30 = vector_28;
    vector_30.m128_f32[0] = amount_25;
    vector_31.m128_i32[0] = -1078774989;
    vector_31.m128_i32[1] = -1078774989;
    vector_31.m128_i32[2] = -1078774989;
    vector_31.m128_i32[3] = -1078774989;
    vector_29.m128_i32[0] = minf(1.4, amount_25);
    AT(uint32, arg_2, 16) = v_blendvps(vector_29, vector_31, v_cmpltss(vector_30, (Vec128)0xBFB33333)).m128_u32[0];
}

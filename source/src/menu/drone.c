// ============================================================================
//  Drone
//  Flying the drone: controls, motor and stick physics, and the trick score.
//
//  In this file:
//    Drone Control                                6
//    Flight Physics                               6
//    Tricks And Score                             4
// ============================================================================

#include "functions.h"

// ============================================================================
//  Drone Control
// ============================================================================

extern Vec256 ymmword_2D8084;
extern Vec256 ymmword_2D80E8;
extern Vec256 ymmword_2D8064;

// Simulates the FPV drone's physics, controls, collisions and tricks.
int64 update_drone_flight(int64 *pointer_1) {
    Vec128 vector_1, vector_2, current_drone_position_z, vector_3, vector_4, current_drone_position_z_2, vector_5,
        current_drone_position_z_3, vector_6, vector_7, vector_8, current_drone_hud_distance_value, vector_9, vector_10;
    Vec128 vector_11, vector_12, vector_13, vector_14, vector_15, current_drone_angle_values, vector_16, vector_17, vector_18, vector_19,
        vector_20, vector_21, vector_22, vector_23;
    Vec128 vector_24, vector_25, vector_26, vector_27, vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34,
        vector_35, vector_36, vector_37;
    Vec128 vector_38, vector_39, vector_40, current_drone_hud_distance_value_2, vector_41, vector_42, vector_43, vector_44, vector_45,
        vector_46, vector_47, vector_48, vector_49, vector_50;
    Vec128 vector_51, vector_52, vector_53, vector_54, vector_55, vector_56, vector_57, vector_58, vector_59, vector_60, vector_61,
        vector_62, vector_63, vector_64;
    Vec128 vector_65, vector_66, vector_67, current_drone_hud_distance_value_3, vector_68, vector_69, vector_70, vector_71, vector_72,
        vector_73, vector_74, vector_75, vector_76, vector_77;
    Vec128 vector_78, vector_79, vector_80, vector_81, vector_82, vector_83, vector_84, vector_85, vector_86, vector_87, vector_88,
        vector_89, vector_90, vector_91;
    Vec128 vector_92, vector_93, vector_94, vector_95, vector_96, vector_97, vector_98, vector_99, vector_100, vector_101, vector_102,
        vector_103, vector_104, vector_105;
    Vec128 vector_106, vector_107, vector_108, vector_109, vector_110, vector_111, vector_112, vector_113, vector_114, vector_115,
        vector_116, vector_117, vector_118, vector_119;
    Vec128 vector_120, vector_121, vector_122, vector_123, vector_124, current_drone_position_z_4, vector_125, vector_126, vector_127,
        vector_128, vector_129, vector_130, vector_131, vector_132;
    Vec128 vector_133, vector_134, vector_135, vector_136, vector_137, vector_138, vector_139, vector_140, vector_141,
        current_drone_position_xy, current_drone_position_z_5, vector_142, vector_143, vector_144;
    Vec128 vector_145, vector_146, vector_147, vector_148, vector_149, vector_150, vector_151, vector_152, vector_153, vector_154,
        vector_155, vector_156, vector_157, vector_159;
    Vec128 vector_160, vector_161, vector_162, vector_163, vector_164, vector_165, vector_166, vector_167, vector_168, vector_170,
        vector_171, vector_172, vector_173, current_drone_position_z_6;
    Vec128 current_drone_position_z_7, vector_174, vector_175, vector_176, vector_177, current_drone_position_z_8, vector_178, vector_179,
        vector_180, vector_181, vector_182, vector_183, vector_184, vector_185;
    Vec128 vector_186, vector_187, current_drone_orientation, vector_189, vector_190, vector_191, vector_192, vector_193, vector_194,
        vector_195, vector_196, vector_197, vector_198, vector_199;
    Vec128 vector_200, vector_201, vector_202, vector_203, vector_204, vector_205, vector_206, vector_207, vector_208, vector_209,
        vector_210, vector_211, vector_212, vector_213;
    Vec128 vector_214, vector_215, vector_216, vector_217, current_drone_velocity_z, vector_218, vector_219, vector_220, vector_221,
        vector_222, vector_225, vector_226, vector_227, vector_228;
    Vec128 vector_229, vector_230, vector_231, vector_232, vector_233, vector_234, vector_235, vector_236, current_drone_position_xy_2,
        vector_237, current_drone_position_z_9, vector_238, vector_239, current_drone_hud_distance_value_4;
    Vec128 vector_240, vector_241;
    uint64 value_1, current_drone_physics_parameters_4, value_25, value_27, value_29, value_30, value_38, value_45, value_46,
        interpolate_ten_point_curve_2, value_48, value_51, value_52, value_54;
    uint64 value_58, value_60, value_63, value_73, value_89, value_92, value_94, current_drone_angle_values_4;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    float amount_15, absolute_value_drone_3, dot_product_2, amount_16, propeller_reference_speed, amount_17, amount_18, amount_19,
        amount_20, amount_21, amount_22, amount_23, amount_24, dot_product_3;
    float amount_25, amount_26, amount_27, amount_28, amount_29, amount_30, drone_stick_magnitude, amount_31, amount_32,
        apply_stick_rate_curve_2, amount_33, dot_product_4, dot_product_5, amount_34;
    float amount_35, amount_36, amount_37, amount_38, amount_39, amount_40, amount_41, amount_42, amount_43, amount_44, amount_45,
        amount_46, amount_47, amount_48;
    float amount_49, amount_50, amount_51, amount_52, amount_53, amount_54, amount_55, amount_56, amount_57, amount_58, amount_59,
        amount_60, amount_61, amount_62;
    float amount_63, amount_64, amount_65, amount_66, dot_product_6, amount_67, amount_68, amount_69, amount_70, amount_71, amount_72,
        amount_73, amount_74, amount_75;
    float amount_76, amount_77, dot_product_7, amount_78, amount_79, amount_80, amount_81, amount_82, amount_83, amount_84, amount_85,
        amount_86, amount_87, amount_88;
    float absolute_value_drone_5, amount_89, amount_90, amount_91, amount_92, amount_93, amount_94, amount_95, amount_96, amount_97,
        amount_98, amount_99, amount_100, dot_product_8;
    float amount_101, amount_102, amount_103, amount_104, amount_105, amount_106, amount_107, amount_108, amount_109, amount_110,
        amount_111, amount_112, amount_113, amount_114;
    float amount_115, dot_product_9, dot_product_10, amount_116, amount_117, absolute_value_drone_6, amount_118, amount_119, amount_120,
        amount_121, amount_122, amount_123, amount_124, amount_125;
    float amount_126, amount_127, sine_approximation_2, absolute_value_drone_7, absolute_value_drone_8, absolute_value_drone_9, amount_128,
        amount_129, amount_130, amount_131, amount_132, absolute_value_drone_10, amount_133, absolute_value_drone_11;
    float amount_134, absolute_value_drone_12, amount_135, amount_136, absolute_value_drone_13, amount_137, amount_138, amount_139,
        amount_140, amount_141, amount_142, amount_143, amount_144, absolute_value_drone_14;
    float absolute_value_drone_15, amount_145, absolute_value_drone_16, amount_147, amount_148, amount_149, amount_150, amount_151,
        apply_stick_rate_curve_3, dot_product_12, dot_product_13, amount_152, amount_153, amount_154;
    float amount_155, amount_156, dot_product_14, amount_157, amount_158;
    int value_2, current_is_drone_hud_alternate, value_4, value_5, value_12, value_41, value_96, value_97, current_is_drone_hud_alternate_2,
        value_101;
    int16 value_3;
    bool absolute_value_drone_2, value_6, absolute_value_drone_4, value_32, value_33, value_64, value_65, value_72, value_79;
    int64 i, current_drone_physics_parameters, current_drone_physics_parameters_2, value_9, value_11, value_16, value_17, k, j, value_19,
        value_22, current_drone_physics_parameters_3, m, value_23;
    int64 current_fpv_drone_data, value_28, value_31, value_34, value_36, value_42, value_43, value_47, value_49, value_50, n, ii, jj,
        value_53;
    int64 value_56, mm, nn, value_59, i1, value_61, value_62, value_66, kk, current_fpv_drone_data_2, value_67, value_68, value_69,
        value_70;
    int64 current_drone_trick_count_2, i2, value_75, value_76, value_77, value_80, value_81, value_82, value_83, value_84, value_87,
        value_88, current_camera_rotation_pitch_roll, value_91;
    int64 value_95, value_99, value_100, current_drone_angle_values_3;
    char value_7, value_8, value_13, value_18, value_37, value_44, value_85;
    uint32 value_10, value_15, value_24, value_39, value_40, value_55, current_drone_trick_count, value_71, value_90;
    int64 value_14;
    int128 wide_1, wide_2, wide_3, wide_4, wide_7, wide_8, wide_9, wide_10, wide_12, wide_13, wide_14, wide_15;
    double normalize_drone_vector_2, normalize_drone_vector_3, amount_146;
    uint32 value_20, value_21, value_74;
    int32 value_26, value_35, value_57, value_78, value_93, value_98;
    uint128 wide_5, wide_6, wide_11;
    Vec128 vector_158, vector_169, vector_188, vector_223;
    int32 current_drone_mode_index;
    uint8 value_86;
    Vec256 vector_224;
    float *pointer_2;
    char *text_1;
    float *pointer_3;
    float *pointer_4;
    float *pointer_5;
    float *pointer_6;
    char *text_2;
    int64 *current_drone_angle_values_2;
    char *text_3;
    char *text_4;
    char *text_5;
    float *current_drone_forward_vector;
    float *pointer_7;
    float *pointer_8;
    float *pointer_9;
    char *text_6;
    char *text_7;
    float *pointer_10;
    float buffer_1[3];
    float buffer_2[3];
    float buffer_3[3];
    float buffer_4[3];
    int64 *pool_object;
    uint32 buffer_5[3];
    uint32 dot_product_11[3];
    char *text_8;
    float buffer_6[3];
    uint32 buffer_7[3];
    uint32 buffer_8[2];
    char *text_9;
    uint128 buffer_9[2];
    uint8 buffer_10[12];
    float buffer_11[9];
    char *text_10;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    value_75 = 0;
    value_82 = 0;
    value_83 = 0;
    value_84 = 0;
    value_88 = 0;
    vector_238 = (Vec128)(*(uint64 *)GAME_EB9961C);
    wide_15 = 0u;
    memset(&vector_224, 0, sizeof(vector_224));
    value_1 = (uint32)int_2d8864;
    if (!int_2d8864 || !drone_physics_parameters || !fpv_drone_data || is_menu_open || is_game_input_blocked ||
        (uint32)(menu_frame_counter - drone_last_update_frame) > 0x14 || vector_238.m128_f32[0] <= 0.0) {
        vector_238 = AS(Vec128, 0u);
    }
    int_2d8888 += is_in_first_person_view();
    amount_1 = ymmword_2D80E8.m256_f32[0];
    vector_231 = v_shufps(*(Vec128 *)ymmword_2D80E8.m256_f32, *(Vec128 *)ymmword_2D80E8.m256_f32, 147);
    memset(buffer_9, 0, 28);
    HIGH32(buffer_9[1]) = is_drone_hud_alternate;
    value_2 = drone_int_2cb4bc;
    value_96 = drone_int_2cb4bc;
    value_97 = 0;
    if (drone_int_2f43b4)
        *(uint64 *)&buffer_9[0] = drone_long_2d8148;
    value_3 = 0;
    if (vector_238.m128_f32[0] > 0.0) {
        value_3 = atomic_exchange(&drone_pending_buttons, 0);
        amount_1 = vector_231.m128_f32[1];
    }
    current_is_drone_hud_alternate = is_drone_hud_alternate;
    pool_object = pointer_1;
    vector_236.m128_u64[0] = value_1;
    if (absolute_value_drone(amount_1) <= 0.30000001 && absolute_value_drone(vector_231.m128_f32[2]) <= 0.30000001) {
        absolute_value_drone_2 = absolute_value_drone(vector_231.m128_f32[3]) <= 0.30000001;
        if (absolute_value_drone_2 && current_is_drone_hud_alternate >= 2)
            absolute_value_drone_2 = absolute_value_drone(vector_231.m128_f32[0]) <= 0.30000001;
    } else {
        absolute_value_drone_2 = 0;
    }
    if ((value_3 & 0x200) != 0 && current_is_drone_hud_alternate >= 2 && !BYTE4(drone_status_block)) {
        if (*((float *)&drone_orientation + 3) < 0.5) {
            reset_drone_attitude();
            *(float *)&drone_position_z = *(float *)&drone_position_z + 0.15000001;
        }
        arm_drone();
    }
    if ((value_3 & 0x4000) != 0 && (current_is_drone_hud_alternate < 2 || !BYTE4(drone_status_block) || BYTE6(drone_status_block))) {
        int_2d8640 = 0;
        if (BYTE4(drone_status_block) || vector_231.m128_f32[0] >= 0.050000001)
            BYTE4(drone_status_block) = 0;
        else
            arm_drone();
    }
    if ((value_3 & 0x2000) != 0) {
    LABEL_35:
        reset_drone_attitude();
        *(float *)&drone_position_z = *(float *)&drone_position_z + 0.15000001;
        drone_peak_impact_value = 0;
        goto LABEL_37;
    }
    if (is_drone_hud_alternate && *((float *)&drone_orientation + 3) < 0.5 &&
        dot_product_18378e((float *)&drone_velocity_xy, (float *)&drone_velocity_xy) < 1.0) {
        *(float *)&drone_elapsed_time = vector_238.m128_f32[0] + *(float *)&drone_elapsed_time;
        if (*(float *)&drone_elapsed_time <= 0.80000001)
            goto LABEL_37;
        goto LABEL_35;
    }
    drone_elapsed_time = 0;
LABEL_37:
    current_camera_rotation_pitch_roll = camera_rotation_pitch_roll;
    if (drone_physics_parameters)
        amount_2 = AT(float, drone_physics_parameters, 180);
    else
        amount_2 = 0.0;
    value_5 = int_2d8640;
    current_is_drone_hud_alternate_2 = current_is_drone_hud_alternate;
    amount_147 = *(float *)&drone_home_position_z - amount_2;
    if ((value_3 & 0x1000) == 0 || int_2d8640 != 0) {
        if ((value_3 & 0x1000) != 0 || (value_6 = (absolute_value_drone_2 | HIGH32(drone_button_latch)) == 0,
                                        HIGH32(drone_button_latch) |= absolute_value_drone_2, !value_6 && !absolute_value_drone_2)) {
            int_2d8640 = 0;
            value_5 = 0;
            goto LABEL_58;
        }
    } else {
        vector_241.m128_f32[0] = *(float *)&drone_home_position_z - amount_2;
        vector_2 = v_subps((Vec128)(uint64)drone_position_xy, (Vec128)(uint64)camera_rotation_pitch_roll);
        *(uint64 *)buffer_10 = vector_2.m128_u64[0];
        *(uint32 *)&buffer_10[8] = 0;
        *(double *)vector_2.m128_u64 = normalize_drone_vector(buffer_10);
        current_drone_position_z = (Vec128)(uint32)drone_position_z;
        if (*((float *)&drone_orientation + 3) < 0.34999999) {
            current_drone_hud_distance_value_4.m128_i32[0] = vector_2.m128_i32[0];
            vector_240.m128_i32[0] = drone_position_z;
            reset_drone_attitude();
            current_drone_position_z = (Vec128)vector_240.m128_u32[0];
            vector_2 = (Vec128)current_drone_hud_distance_value_4.m128_u32[0];
        }
        amount_3 = vector_241.m128_f32[0];
        for (i = 0; i != 2; ++i) {
            if (vector_2.m128_f32[0] <= 0.5)
                amount_4 = (float)(int)(i ^ 1);
            else
                amount_4 = *(float *)&buffer_10[4 * i];
            *((float *)&fpv_drone_data + i + 395) = (float)(4.0 * amount_4) + *((float *)&current_camera_rotation_pitch_roll + i);
        }
        vector_3 = vector_2;
        vector_3.m128_f32[0] = vector_2.m128_f32[0] + -4.0;
        vector_4.m128_i32[0] = 1103626240;
        vector_4.m128_i32[1] = 1103626240;
        vector_4.m128_i32[2] = 1103626240;
        vector_4.m128_i32[3] = 1103626240;
        current_drone_position_z.m128_f32[0] = current_drone_position_z.m128_f32[0] - amount_3;
        drone_int_2d864c = LOW32(amount_3);
        drone_int_2d8654 = v_blendvps(vector_4, vector_3, v_cmpltss((Vec128)0x41E80000u, vector_2)).m128_u32[0];
        current_drone_position_z_2 = current_drone_position_z;
        drone_button_latch = 0;
        int_2d8640 = 1;
        current_drone_position_z_2.m128_i32[0] = maxf(current_drone_position_z.m128_f32[0] + 10.0, 22.0);
        *(float *)&drone_int_2d8650 = amount_3 + v_blendvps(current_drone_position_z_2, current_drone_position_z,
                                                            v_cmpltss((Vec128)0x41C80000u, current_drone_position_z))
                                                     .m128_f32[0];
        arm_drone();
        value_5 = int_2d8640;
    }
    if (vector_238.m128_f32[0] > 0.0 && value_5 != 0) {
        vector_231 = AS(Vec128, 0u);
        memset((char *)buffer_9 + 8, 0, 24);
        value_2 = drone_int_2cb4bc;
        current_drone_physics_parameters = drone_physics_parameters;
        value_96 = drone_int_2cb4bc;
        value_7 = byte_2d8860;
        current_drone_hud_distance_value_4 = (Vec128)(uint32)drone_hud_distance_value;
        vector_5 = v_subps((Vec128)(uint64)long_2d8644, (Vec128)(uint64)drone_position_xy);
        *(uint64 *)buffer_10 = vector_5.m128_u64[0];
        *(uint32 *)&buffer_10[8] = 0;
        *(double *)vector_5.m128_u64 = normalize_drone_vector(buffer_10);
        current_drone_position_z_3 = (Vec128)(uint32)drone_position_z;
        amount_157 = 0.0;
        current_drone_angle_values_4 = 0;
        vector_241 = vector_5;
        if (value_5 == 1) {
            if (vector_5.m128_f32[0] >= 8.0 && *(float *)&drone_position_z < (float)(*(float *)&drone_int_2d8650 + -1.5)) {
                vector_6 = (Vec128)(uint32)drone_int_2d8650;
                vector_6.m128_f32[0] = (float)(*(float *)&drone_int_2d8650 - *(float *)&drone_position_z) * 0.80000001;
                vector_7 = (Vec128)0x40B00000u;
                vector_8.m128_i32[0] = 1069547520;
                vector_8.m128_i32[1] = 1069547520;
                vector_8.m128_i32[2] = 1069547520;
                vector_8.m128_i32[3] = 1069547520;
                vector_7.m128_i32[0] = minf(5.5, vector_6.m128_f32[0]);
                current_drone_hud_distance_value = v_blendvps(vector_7, vector_8, v_cmpltss(vector_6, (Vec128)0x3FC00000u));
                amount_157 = current_drone_hud_distance_value.m128_f32[0];
            LABEL_143:
                vector_33 = (Vec128)0x41100000u;
                LOW8(value_14) = 1;
            LABEL_144:
                LOW32(wide_4) = 0x80000000;
                DWORD1(wide_4) = 0x80000000;
                DWORD2(wide_4) = 0x80000000;
                HIGH32(wide_4) = 0x80000000;
                for (j = 0; j != 2; ++j) {
                    vector_66 = (Vec128) * ((uint32 *)&current_drone_angle_values_4 + j);
                    vector_66.m128_f32[0] = (float)(vector_66.m128_f32[0] - *((float *)&fpv_drone_data + j + 7)) * 1.2;
                    vector_67 = vector_33;
                    vector_67.m128_i32[0] = minf(vector_33.m128_f32[0], vector_66.m128_f32[0]);
                    *((uint32 *)&current_drone_angle_values_3 + j) =
                        v_blendvps(vector_67, (Vec128)(*(uint128 *)&vector_33 ^ wide_4),
                                   v_cmpltss(vector_66, (Vec128)(*(uint128 *)&vector_33 ^ wide_4)))
                            .m128_u32[0];
                }
                current_drone_hud_distance_value_3 = current_drone_hud_distance_value;
                vector_68 = (Vec128)0x41000000u;
                vector_69.m128_i32[0] = 1081333516;
                vector_69.m128_i32[1] = 1081333516;
                vector_69.m128_i32[2] = 1081333516;
                vector_69.m128_i32[3] = 1081333516;
                current_drone_hud_distance_value_3.m128_f32[0] =
                    (float)(current_drone_hud_distance_value.m128_f32[0] - *(float *)&drone_velocity_z) * 2.5;
                vector_68.m128_f32[0] = minf(8.0, current_drone_hud_distance_value_3.m128_f32[0]) + 9.8100004;
                LOW32(amount_156) =
                    v_blendvps(vector_68, vector_69, v_cmpltss(current_drone_hud_distance_value_3, (Vec128)0xC0C00000)).m128_u32[0];
                current_drone_hud_distance_value_4.m128_i32[0] = AT(uint32, current_drone_physics_parameters, 144);
                current_drone_hud_distance_value_3.m128_f32[0] =
                    dot_product_18378e((float *)&drone_velocity_xy, (float *)&drone_velocity_xy);
                value_19 = 0;
                vector_68.m128_f32[0] = AT(float, current_drone_physics_parameters, 136) * 0.61250001;
                vector_240.m128_i32[0] = AT(uint32, current_drone_physics_parameters, 72);
                amount_24 = (float)((float)(sqrtf(current_drone_hud_distance_value_3.m128_f32[0]) * vector_68.m128_f32[0]) /
                                    vector_240.m128_f32[0]) +
                            current_drone_hud_distance_value_4.m128_f32[0];
                while (value_19 != 2) {
                    *((float *)&current_drone_angle_values_3 + value_19) = (float)(amount_24 * *((float *)&fpv_drone_data + value_19 + 7)) +
                                                                           *((float *)&current_drone_angle_values_3 + value_19);
                    ++value_19;
                }
                normalize_drone_vector_2 = normalize_drone_vector(&current_drone_angle_values_3);
                current_drone_hud_distance_value_4.m128_i32[0] = LOW32(normalize_drone_vector_2);
                dot_product_3 = dot_product_18378e((float *)&current_drone_angle_values_3, (float *)&drone_orientation + 1);
                amount_25 = *(float *)&drone_button_latch;
                amount_26 = AT(float, current_drone_physics_parameters, 112);
                amount_27 = AT(float, current_drone_physics_parameters, 128);
                value_20 = 0;
                value_21 = 0;
                *((float *)&buffer_9[1] + 1) = amount_156;
                *(uint64 *)((char *)buffer_9 + 12) = current_drone_angle_values_3;
                value_97 = 1;
                if (*(float *)&drone_button_latch <= 0.1) {
                    vector_70 = (Vec128)current_drone_hud_distance_value_4.m128_u32[0];
                    current_drone_hud_distance_value_4.m128_i32[0] = drone_button_latch;
                    vector_70.m128_f32[0] = vector_70.m128_f32[0] * vector_240.m128_f32[0];
                    amount_28 = (float)(amount_26 * 4.0) * (float)(amount_27 + 1.0);
                    vector_71.m128_i32[0] = 1028443341;
                    vector_71.m128_i32[1] = 1028443341;
                    vector_71.m128_i32[2] = 1028443341;
                    vector_71.m128_i32[3] = 1028443341;
                    amount_29 = vector_70.m128_f32[0] * maxf(dot_product_3, 0.30000001);
                    vector_72 = vector_70;
                    vector_72.m128_f32[0] = amount_29 / amount_28;
                    vector_73 = (Vec128)0x3F99999Au;
                    vector_73.m128_i32[0] = sqrtf(minf(1.2, vector_72.m128_f32[0]));
                    vector_74 = v_blendvps(vector_73, vector_71, v_cmpltss(vector_72, (Vec128)0x3B23D70Au));
                    vector_74.m128_f32[0] =
                        compute_motor_thrust((float *)current_drone_physics_parameters, vector_74.m128_f32[0], ymmword_2D8084.m256_f32[0]);
                    vector_75 = (Vec128)0x3F800000u;
                    vector_71.m128_i32[0] = 1031127695;
                    vector_71.m128_i32[1] = 1031127695;
                    vector_71.m128_i32[2] = 1031127695;
                    vector_71.m128_i32[3] = 1031127695;
                    amount_25 = current_drone_hud_distance_value_4.m128_f32[0];
                    value_20 = 0;
                    vector_75.m128_i32[0] = minf(1.0, vector_74.m128_f32[0]);
                    value_21 = v_blendvps(vector_75, vector_71, v_cmpltss(vector_74, (Vec128)0x3D75C28Fu)).m128_u32[0];
                }
                vector_231.m128_i32[0] = value_21;
                if (vector_241.m128_f32[0] > 3.0) {
                    vector_76 = (Vec128)HIGH32(drone_angle_values);
                    vector_77.m128_i32[0] = 1065353216;
                    vector_77.m128_i32[1] = 1065353216;
                    vector_77.m128_i32[2] = 1065353216;
                    vector_77.m128_i32[3] = 1065353216;
                    vector_78 = (Vec128) * (uint32 *)&buffer_10[4];
                    vector_78.m128_f32[0] = (float)(*(float *)buffer_10 * *((float *)&drone_angle_values + 1)) -
                                            (float)(*(float *)&buffer_10[4] * *(float *)&drone_angle_values);
                    vector_76.m128_f32[0] = (float)(*(float *)buffer_10 * *(float *)&drone_angle_values) +
                                            (float)(*((float *)&drone_angle_values + 1) * *(float *)&buffer_10[4]);
                    vector_79.m128_i32[0] = -1082130432;
                    vector_79.m128_i32[1] = -1082130432;
                    vector_79.m128_i32[2] = -1082130432;
                    vector_79.m128_i32[3] = -1082130432;
                    vector_80 = (Vec128)0x3F19999Au;
                    vector_81 = v_blendvps(vector_78, v_blendvps(vector_77, vector_79, v_cmpltss(vector_78, (Vec128)0)),
                                           v_cmpltss(vector_76, (Vec128)0));
                    vector_82.m128_i32[0] = -1088841318;
                    vector_82.m128_i32[1] = -1088841318;
                    vector_82.m128_i32[2] = -1088841318;
                    vector_82.m128_i32[3] = -1088841318;
                    vector_80.m128_i32[0] = minf(0.60000002, vector_81.m128_f32[0]);
                    value_20 = v_blendvps(vector_80, vector_82, v_cmpltss(vector_81, (Vec128)0xBF19999A)).m128_u32[0];
                }
                vector_231.m128_i32[3] = value_20;
                value_5 = 0;
                if (value_14 || amount_25 <= 0.44999999) {
                    value_12 = vector_236.m128_i32[0];
                    value_101 = 0;
                LABEL_160:
                    drone_data_2d8120 = 0u;
                    *(uint128 *)((char *)&drone_long_2d812c + 4) = 0u;
                    drone_data_2d8108 = 0u;
                    *(uint128 *)((char *)&drone_previous_position + 4) = 0u;
                    goto LABEL_161;
                }
                BYTE4(drone_status_block) = 0;
                int_2d8640 = 0;
                value_101 = 0;
            LABEL_157:
                value_12 = vector_236.m128_i32[0];
                goto LABEL_158;
            }
            value_5 = 2;
            int_2d8640 = 2;
        }
        current_drone_position_z_3.m128_f32[0] = *(float *)&drone_position_z - *(float *)&drone_int_2d864c;
        if (value_5 != 2 || vector_5.m128_f32[0] >= 2.5) {
            if (value_5 == 2) {
                if (value_7) {
                    vector_28 = (Vec128)0x40C00000BF800000uLL;
                } else {
                    vector_56 = (Vec128)AT(uint32, current_drone_physics_parameters, 120);
                    vector_57 = (Vec128)0x41F00000u;
                    vector_58 = (Vec128)0x41C00000u;
                    vector_59.m128_i32[0] = 1094713344;
                    vector_59.m128_i32[1] = 1094713344;
                    vector_59.m128_i32[2] = 1094713344;
                    vector_59.m128_i32[3] = 1094713344;
                    vector_56.m128_f32[0] = vector_56.m128_f32[0] * 0.5;
                    vector_57.m128_i32[0] = minf(30.0, vector_56.m128_f32[0]);
                    vector_60 = vector_5;
                    vector_60.m128_f32[0] = vector_5.m128_f32[0] * 0.18000001;
                    vector_58.m128_i32[0] = minf(24.0, vector_5.m128_f32[0] * 0.18000001);
                    LOW32(amount_23) = v_blendvps(vector_58, vector_59, v_cmpltss(vector_60, (Vec128)0x41400000u)).m128_u32[0];
                    vector_61 = (Vec128)0x3F800000u;
                    vector_61.m128_f32[0] = 1.0 - (float)(vector_5.m128_f32[0] / *(float *)&drone_int_2d8654);
                    vector_62 = (Vec128)0x3F800000u;
                    vector_62.m128_i32[0] = minf(1.0, vector_61.m128_f32[0]);
                    vector_61.m128_f32[0] = v_andnps(v_cmpltss(vector_61, (Vec128)0), vector_62).m128_f32[0];
                    vector_5.m128_f32[1] = maxf((float)((float)(*(float *)&drone_int_2d8650 - *(float *)&drone_int_2d864c) *
                                                        (float)(1.0 - (float)((float)((float)(vector_61.m128_f32[0] * -2.0) + 3.0) *
                                                                              (float)(vector_61.m128_f32[0] * vector_61.m128_f32[0])))) +
                                                    (float)((float)((float)((float)(vector_61.m128_f32[0] * -2.0) + 3.0) *
                                                                    (float)(vector_61.m128_f32[0] * vector_61.m128_f32[0])) *
                                                            12.0),
                                                amount_23) -
                                           current_drone_position_z_3.m128_f32[0];
                    vector_63 = v_mulps(vector_5, (Vec128)drone_block_240bc0);
                    vector_64.m128_u64[0] = 0xC0F000003F800000LL;
                    vector_64.m128_u64[1] = 0xC0F000003F800000LL;
                    vector_28 =
                        v_blendvps(v_minps(v_blendps(v_blendvps(vector_57, (Vec128)0x40C00000u, v_cmpltss(vector_56, (Vec128)0x40C00000u)),
                                                     (Vec128)(*(int128 *)0x2411C0LL), 14),
                                           vector_63),
                                   vector_64, v_cmpltps(vector_63, vector_64));
                }
                vector_65.m128_i32[0] = vector_28.m128_i32[1];
                *(uint64 *)((char *)vector_65.m128_u64 + 4) = JOIN64(vector_28.m128_u32[3], vector_28.m128_u32[1]);
                vector_65.m128_i32[3] = vector_28.m128_i32[3];
                current_drone_hud_distance_value = vector_65;
                vector_28.m128_i32[1] = vector_28.m128_i32[0];
                vector_28.m128_i32[2] = vector_28.m128_i32[0];
                vector_28.m128_i32[3] = vector_28.m128_i32[0];
                amount_157 = vector_65.m128_f32[0];
                current_drone_angle_values_4 = v_mulps(vector_28, (Vec128) * (uint64 *)buffer_10).m128_u64[0];
                goto LABEL_143;
            }
        } else {
            int_2d8640 = 3;
            value_5 = 3;
        }
        vector_29 = v_blendvps(current_drone_position_z_3, current_drone_hud_distance_value_4,
                               v_cmpltss(current_drone_hud_distance_value_4, (Vec128)0x42200000u));
        if (vector_29.m128_f32[0] <= 15.0) {
            if (vector_29.m128_f32[0] <= 5.0) {
                vector_30.m128_i32[0] = -1081291571;
                vector_30.m128_i32[1] = -1081291571;
                vector_30.m128_i32[2] = -1081291571;
                vector_30.m128_i32[3] = -1081291571;
                vector_31.m128_i32[0] = -1090519040;
                vector_31.m128_i32[1] = -1090519040;
                vector_31.m128_i32[2] = -1090519040;
                vector_31.m128_i32[3] = -1090519040;
                current_drone_hud_distance_value = v_blendvps(vector_31, vector_30, v_cmpltss((Vec128)0x3FC00000u, vector_29));
            } else {
                current_drone_hud_distance_value = (Vec128)0xC00CCCCD;
            }
        } else {
            current_drone_hud_distance_value = (Vec128)0xC0900000;
        }
        vector_32 = (Vec128)0x40000000u;
        amount_157 = current_drone_hud_distance_value.m128_f32[0];
        vector_32.m128_i32[0] = minf(2.0, vector_5.m128_f32[0]);
        vector_32.m128_i32[0] = v_andnps(v_cmpltss(vector_5, (Vec128)0), vector_32).m128_u32[0];
        vector_32.m128_i32[1] = vector_32.m128_i32[0];
        vector_32.m128_i32[2] = vector_32.m128_i32[0];
        vector_32.m128_i32[3] = vector_32.m128_i32[0];
        amount_14 = *(float *)&drone_button_latch;
        current_drone_angle_values_4 = v_mulps(vector_32, (Vec128) * (uint64 *)buffer_10).m128_u64[0];
        if (*(float *)&drone_button_latch > 0.1)
            goto LABEL_99;
        if (BYTE6(drone_status_block))
            goto LABEL_99;
        amount_15 = 0.0;
        if (vector_29.m128_f32[0] < 0.30000001) {
            vector_240.m128_i32[0] = drone_button_latch;
            current_drone_hud_distance_value_4 = current_drone_hud_distance_value;
            absolute_value_drone_3 = absolute_value_drone(*(float *)&drone_velocity_z);
            current_drone_hud_distance_value = current_drone_hud_distance_value_4;
            amount_15 = 0.0;
            absolute_value_drone_4 = absolute_value_drone_3 >= 0.15000001;
            amount_14 = vector_240.m128_f32[0];
            if (!absolute_value_drone_4)
            LABEL_99:
                amount_15 = amount_14 + vector_238.m128_f32[0];
        }
        *(float *)&drone_button_latch = amount_15;
        value_14 = value_5 != 3;
        vector_33 = vector_1;
        vector_33.m128_f32[0] = (float)(5 * value_14 + 4);
        goto LABEL_144;
    }
LABEL_58:
    LOW8(value_4) = 1;
    value_101 = value_4;
    if (current_is_drone_hud_alternate < 2 || vector_238.m128_f32[0] <= 0.0)
        goto LABEL_157;
    vector_9 = (Vec128)0x41F00000u;
    vector_10.m128_i32[0] = 1082130432;
    vector_10.m128_i32[1] = 1082130432;
    vector_10.m128_i32[2] = 1082130432;
    vector_10.m128_i32[3] = 1082130432;
    vector_231 = AS(Vec128, 0u);
    memset((char *)buffer_9 + 8, 0, 24);
    current_drone_physics_parameters_2 = drone_physics_parameters;
    value_96 = drone_int_2cb4bc;
    vector_235.m128_i32[0] = drone_int_2cb4bc;
    value_97 = 0;
    value_8 = drone_int_2cb4c0;
    vector_240.m128_i32[0] = drone_hud_distance_value;
    vector_11 = (Vec128)AT(uint32, drone_physics_parameters, 120);
    vector_11.m128_f32[0] = vector_11.m128_f32[0] * 0.55000001;
    vector_9.m128_i32[0] = minf(30.0, vector_11.m128_f32[0]);
    current_drone_hud_distance_value_4 = v_blendvps(vector_9, vector_10, v_cmpltss(vector_11, (Vec128)0x40800000u));
    vector_241.m128_i32[0] = dot_product_18378e((float *)&drone_velocity_xy, (float *)&drone_velocity_xy);
    value_9 = 20LL * (value_8 & 3);
    vector_239.m128_i32[0] = *(uint32 *)((char *)&drone_data_27cf70 + value_9);
    vector_234.m128_i32[0] = *(uint32 *)((char *)&drone_data_27cf70 + value_9 + 16);
    current_drone_angle_values_4 = drone_angle_values;
    amount_157 = 0.0;
    *(double *)vector_11.m128_u64 = normalize_drone_vector(&current_drone_angle_values_4);
    if (vector_11.m128_f32[0] < 0.050000001) {
        current_drone_angle_values_4 = *(uint64 *)((char *)&drone_orientation + 4) ^ 0x8000000080000000LL;
        normalize_drone_vector(&current_drone_angle_values_4);
    }
    pointer_2 = (float *)((char *)&drone_data_27cf70 + value_9);
    value_11 = 0;
    amount_158 = sqrtf(vector_241.m128_f32[0]);
    vector_12 = (Vec128)vector_239.m128_u32[0];
    vector_12.m128_i32[0] = minf(vector_239.m128_f32[0], current_drone_hud_distance_value_4.m128_f32[0]);
    vector_239 = vector_12;
    while (value_11 != 4) {
        vector_241.m128_i32[0] = *((uint32 *)&fpv_drone_data + value_11 + 52);
        *(float *)&buffer_10[4 * value_11++] =
            (float)((float)(absolute_value_drone(vector_241.m128_f32[0]) * 0.64999998) + 0.34999999) * vector_241.m128_f32[0];
    }
    vector_13 = (Vec128) * (uint32 *)&buffer_10[8];
    vector_13.m128_f32[0] = (float)(*(float *)&buffer_10[8] * pointer_2[3]) - *(float *)&drone_int_2d8134;
    vector_14 = vector_238;
    vector_15 = vector_238;
    vector_15.m128_f32[0] = vector_238.m128_f32[0] * -20.0;
    vector_14.m128_i32[0] = minf(vector_238.m128_f32[0] * 20.0, vector_13.m128_f32[0]);
    vector_13.m128_f32[0] = v_blendvps(vector_14, vector_15, v_cmpltss(vector_13, vector_15)).m128_f32[0];
    current_drone_angle_values = (Vec128)current_drone_angle_values_4;
    *(float *)&drone_int_2d8134 = *(float *)&drone_int_2d8134 + vector_13.m128_f32[0];
    vector_16.m128_f32[0] = vector_238.m128_f32[0] * *(float *)&drone_int_2d8134;
    vector_16.m128_f32[1] = vector_238.m128_f32[0] * *(float *)&drone_int_2d8134;
    vector_16.m128_f32[2] = vector_238.m128_f32[0] * *(float *)&drone_int_2d8134;
    vector_16.m128_f32[3] = vector_238.m128_f32[0] * *(float *)&drone_int_2d8134;
    LOW8(value_10) = (float)((float)(*(float *)&current_drone_angle_values_4 * *(float *)&drone_long_2d812c) +
                             AS_FLOAT(v_mulps((Vec128)current_drone_angle_values_4, (Vec128)(uint64)drone_long_2d812c).m128_i32[1])) < 0.5;
    vector_17 = v_blendvps((Vec128)(uint64)drone_long_2d812c, (Vec128)current_drone_angle_values_4,
                           (Vec128)v_pslld(v_pbroadcastb((Vec128)value_10), 31));
    vector_18.m128_i32[0] = 0x80000000;
    vector_18.m128_i32[1] = 0x80000000;
    vector_18.m128_i32[2] = 0x80000000;
    vector_18.m128_i32[3] = 0x80000000;
    vector_19.m128_i32[0] = vector_17.m128_i32[1];
    *(uint64 *)((char *)vector_19.m128_u64 + 4) = JOIN64(vector_17.m128_u32[3], vector_17.m128_u32[1]);
    vector_19.m128_i32[3] = vector_17.m128_i32[3];
    vector_237 = vector_18;
    vector_20 = vector_19;
    vector_20.m128_i32[1] = vector_17.m128_i32[0] ^ 0x80000000;
    vector_21 = v_fmadd213ps(vector_16, vector_20, vector_17);
    vector_20.m128_i32[0] = -1071644672;
    vector_20.m128_i32[1] = -1071644672;
    vector_20.m128_i32[2] = -1071644672;
    vector_20.m128_i32[3] = -1071644672;
    vector_17.m128_i32[0] =
        sqrtf((float)(vector_21.m128_f32[0] * vector_21.m128_f32[0]) + AS_FLOAT(v_mulps(vector_21, vector_21).m128_i32[1]));
    vector_17.m128_i32[1] = vector_17.m128_i32[0];
    vector_17.m128_i32[2] = vector_17.m128_i32[0];
    vector_17.m128_i32[3] = vector_17.m128_i32[0];
    drone_long_2d812c = v_divps(vector_21, vector_17).m128_u64[0];
    current_drone_angle_values.m128_f32[0] =
        (float)((float)(*(float *)&drone_long_2d812c * *((float *)&current_drone_angle_values_4 + 1)) -
                (float)(*(float *)&current_drone_angle_values_4 * *((float *)&drone_long_2d812c + 1))) *
        5.0;
    vector_22 = (Vec128)0x40200000u;
    vector_22.m128_i32[0] = minf(2.5, current_drone_angle_values.m128_f32[0]);
    amount_5 = v_blendvps(vector_22, vector_20, v_cmpltss(current_drone_angle_values, (Vec128)0xC0200000)).m128_f32[0];
    vector_23 = (Vec128) * (uint32 *)&buffer_10[4];
    *((float *)&buffer_9[1] + 2) = *(float *)&drone_int_2d8134 + amount_5;
    vector_23.m128_i32[0] =
        sqrtf((float)(*(float *)buffer_10 * *(float *)buffer_10) + (float)(*(float *)&buffer_10[4] * *(float *)&buffer_10[4]));
    vector_24 = vector_239;
    vector_24.m128_f32[0] = vector_239.m128_f32[0] / vector_23.m128_f32[0];
    amount_6 = v_blendvps(vector_239, vector_24, v_cmpltss((Vec128)0x3F800000u, vector_23)).m128_f32[0];
    *(float *)&current_drone_angle_values_3 = amount_6 * (float)((float)(*(float *)&drone_long_2d812c * *(float *)&buffer_10[4]) +
                                                                 (float)(*(float *)buffer_10 * *((float *)&drone_long_2d812c + 1)));
    *((float *)&current_drone_angle_values_3 + 1) =
        amount_6 * (float)((float)(*((float *)&drone_long_2d812c + 1) * *(float *)&buffer_10[4]) -
                           (float)(*(float *)&drone_long_2d812c * *(float *)buffer_10));
    if (buffer_11[0] <= 0.0)
        amount_7 = pointer_2[2];
    else
        amount_7 = minf(pointer_2[1], current_drone_hud_distance_value_4.m128_f32[0] * 0.40000001);
    amount_8 = buffer_11[0] * amount_7;
    value_2 = vector_235.m128_i32[0];
    value_12 = vector_236.m128_i32[0];
    amount_156 = buffer_11[0] * amount_7;
    amount_9 = (float)(*(float *)&drone_velocity_xy * *(float *)&drone_velocity_xy) +
               (float)(*((float *)&drone_velocity_xy + 1) * *((float *)&drone_velocity_xy + 1));
    amount_10 = minf(sqrtf(amount_9) * 0.079999998, 1.2);
    amount_11 = amount_10 - vector_240.m128_f32[0];
    if ((float)(buffer_11[0] * amount_7) >= 0.0) {
        if (amount_11 <= 0.0)
            goto LABEL_72;
        LOW8(drone_int_2d813c) = drone_int_2d813c & 0xFD;
        amount_12 = maxf(amount_8, amount_11 * 8.0);
    } else {
        vector_25 = (Vec128)0xBF8CCCCD;
        vector_26.m128_i32[0] = -1027152281;
        vector_26.m128_i32[1] = -1027152281;
        vector_26.m128_i32[2] = -1027152281;
        vector_26.m128_i32[3] = -1027152281;
        vector_25.m128_f32[0] = (float)(vector_240.m128_f32[0] * -1.1) + -0.44999999;
        vector_27 = v_blendvps(vector_25, vector_26, v_cmpltss((Vec128)0x42B40000u, (Vec128)vector_240.m128_u32[0]));
        vector_26.m128_i32[0] = -1092196762;
        vector_26.m128_i32[1] = -1092196762;
        vector_26.m128_i32[2] = -1092196762;
        vector_26.m128_i32[3] = -1092196762;
        amount_12 = maxf(v_blendvps(vector_27, vector_26, v_cmpltss((Vec128)vector_240.m128_u32[0], (Vec128)0LL)).m128_f32[0], amount_8);
    }
    amount_156 = amount_12;
LABEL_72:
    if (ymmword_2D80E8.m256_f32[3] < 0.0) {
        value_13 = 1;
        amount_13 = vector_238.m128_f32[0] + *(float *)&drone_int_2d8138;
        if (vector_240.m128_f32[0] < 0.12 || BYTE6(drone_status_block))
            goto LABEL_104;
    LABEL_103:
        amount_13 = 0.0;
        value_13 = 0;
        goto LABEL_104;
    }
    if (ymmword_2D80E8.m256_f32[3] != 0.0 || ymmword_2D80E8.m256_f32[0] != 0.0 || ymmword_2D80E8.m256_f32[1] != 0.0)
        goto LABEL_103;
    amount_13 = *(float *)&drone_int_2d8138 + vector_238.m128_f32[0];
    if (BYTE6(drone_status_block)) {
        value_13 = 1;
        goto LABEL_104;
    }
    if (vector_240.m128_f32[0] >= 0.12)
        goto LABEL_103;
    value_13 = 1;
    if (*(float *)&drone_int_2d8138 <= 0.0)
        goto LABEL_103;
LABEL_104:
    drone_int_2d8138 = LOW32(amount_13);
    if (!value_13 && BYTE4(drone_status_block)) {
        value_15 = drone_int_2d813c;
        if (ymmword_2D80E8.m256_f32[0] == 0.0 && ymmword_2D80E8.m256_f32[1] == 0.0) {
            if ((drone_int_2d813c & 1) == 0 && amount_9 < 0.5) {
                value_15 = drone_int_2d813c | 1;
                drone_int_2d813c |= 1u;
                drone_previous_position = drone_position_xy;
            }
        } else {
            value_15 = drone_int_2d813c & 0xFFFFFFFE;
            drone_int_2d813c &= ~1u;
        }
        if (ymmword_2D80E8.m256_f32[3] == 0.0) {
            if ((value_15 & 2) == 0) {
                vector_241.m128_f32[0] = amount_10 - vector_240.m128_f32[0];
                if (absolute_value_drone(*(float *)&drone_velocity_z) < 0.5 && vector_241.m128_f32[0] <= 0.0) {
                    value_15 |= 2u;
                    drone_int_2d813c = value_15;
                    drone_int_2d811c = drone_position_z;
                }
            }
        } else {
            value_15 &= ~2u;
            drone_int_2d813c = value_15;
        }
        dot_product_12 = dot_product_18378e((float *)&drone_velocity_xy, (float *)&drone_forward_vector);
        dot_product_13 = dot_product_18378e((float *)&drone_velocity_xy, (float *)&drone_angle_values);
        dot_product_2 = dot_product_18378e((float *)&drone_velocity_xy, (float *)&drone_orientation + 1);
        amount_16 = 0.0;
        value_98 = LOW32(dot_product_2);
        if (dot_product_2 > 0.0)
            amount_16 = dot_product_2 / AT(float, current_drone_physics_parameters_2, 120);
        dot_product_14 = amount_16;
        vector_241.m128_f32[0] =
            (float)((float)((float)((float)(ymmword_2D8064.m256_f32[3] + ymmword_2D8064.m256_f32[4]) + ymmword_2D8064.m256_f32[5]) +
                            ymmword_2D8064.m256_f32[6]) *
                    0.25) /
            AT(float, current_drone_physics_parameters_2, 116);
        propeller_reference_speed = compute_propeller_reference_speed((float *)current_drone_physics_parameters_2);
        value_16 = 0;
        vector_239.m128_i32[0] = AT(uint32, current_drone_physics_parameters_2, 72);
        current_drone_position_z_9.m128_f32[0] = vector_241.m128_f32[0] / propeller_reference_speed;
        while (1) {
            amount_17 = 0.0;
            if (value_16 != 2) {
                if (value_16 == 3) {
                    value_17 = 0;
                    vector_235.m128_f32[0] = dot_product_12;
                    current_drone_position_xy_2.m128_f32[0] = dot_product_13;
                    current_drone_position_z_9.m128_f32[0] = vector_234.m128_f32[0] * vector_238.m128_f32[0];
                    vector_233.m128_i32[0] = value_98;
                    while (value_17 != 3) {
                        if ((value_15 & ((value_17 == 2) + 1)) != 0) {
                            vector_34 = (Vec128) * ((uint32 *)&fpv_drone_data + value_17 + 63);
                            vector_35.m128_i32[0] = -1071644672;
                            vector_35.m128_i32[1] = -1071644672;
                            vector_35.m128_i32[2] = -1071644672;
                            vector_35.m128_i32[3] = -1071644672;
                            vector_34.m128_f32[0] = (float)(vector_34.m128_f32[0] - *((float *)&fpv_drone_data + value_17 + 4)) * 1.4;
                            vector_36 = (Vec128)0x40200000u;
                            vector_36.m128_i32[0] = minf(2.5, vector_34.m128_f32[0]);
                            vector_37 = v_blendvps(vector_36, vector_35, v_cmpltss(vector_34, (Vec128)0xC0200000));
                            *((uint32 *)&current_drone_angle_values_3 + value_17) = vector_37.m128_i32[0];
                        } else {
                            vector_37 = (Vec128) * ((uint32 *)&current_drone_angle_values_3 + value_17);
                        }
                        wide_1 = *((uint32 *)&fpv_drone_data + value_17 + 60);
                        current_drone_hud_distance_value_4 = vector_37;
                        vector_241.m128_i32[0] = wide_1;
                        vector_240.m128_i32[0] = absolute_value_drone(vector_37.m128_f32[0]);
                        vector_38 = (Vec128)vector_241.m128_u32[0];
                        vector_38.m128_f32[0] = absolute_value_drone(vector_241.m128_f32[0]);
                        vector_39 = (Vec128)vector_241.m128_u32[0];
                        vector_39.m128_f32[0] = vector_241.m128_f32[0] * current_drone_hud_distance_value_4.m128_f32[0];
                        value_18 =
                            v_cmpltss((Vec128)vector_240.m128_u32[0], vector_38).m128_u8[0] | v_cmpltss(vector_39, (Vec128)0).m128_u8[0];
                        vector_40 = (Vec128)0x3FB33333u;
                        if ((value_18 & 1) == 0)
                            vector_40 = (Vec128)0x3F800000u;
                        vector_40.m128_f32[0] = vector_40.m128_f32[0] * current_drone_position_z_9.m128_f32[0];
                        current_drone_hud_distance_value_2 = current_drone_hud_distance_value_4;
                        current_drone_hud_distance_value_2.m128_f32[0] =
                            current_drone_hud_distance_value_4.m128_f32[0] - vector_241.m128_f32[0];
                        vector_41 = (Vec128)(*(uint128 *)&vector_40 ^ *(uint128 *)&vector_237);
                        vector_40.m128_i32[0] =
                            minf(vector_40.m128_f32[0], current_drone_hud_distance_value_4.m128_f32[0] - vector_241.m128_f32[0]);
                        amount_19 = vector_241.m128_f32[0] +
                                    v_blendvps(vector_40, vector_41, v_cmpltss(current_drone_hud_distance_value_2, vector_41)).m128_f32[0];
                        vector_42 = (Vec128)vector_241.m128_u32[0];
                        *((float *)&fpv_drone_data + value_17 + 60) = amount_19;
                        current_drone_hud_distance_value_4.m128_f32[0] = amount_19;
                        vector_42.m128_f32[0] = amount_19 - *((float *)&fpv_drone_data + value_17 + 7);
                        vector_240.m128_i32[0] = *((uint32 *)&fpv_drone_data + value_17 + 66);
                        vector_239.m128_i32[0] = vector_42.m128_i32[0];
                        vector_42.m128_f32[0] = absolute_value_drone(vector_42.m128_f32[0]);
                        wide_2 = vector_239.m128_u32[0];
                        vector_43 = vector_238;
                        vector_44.m128_i32[0] = -1065353216;
                        vector_44.m128_i32[1] = -1065353216;
                        vector_44.m128_i32[2] = -1065353216;
                        vector_44.m128_i32[3] = -1065353216;
                        wide_3 = vector_239.m128_u32[0];
                        *(float *)&wide_3 = vector_239.m128_f32[0] * 1.8;
                        vector_45 = (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpltss(vector_42, (Vec128)0x3FC00000u)) & wide_3);
                        vector_45.m128_f32[0] = (float)(vector_238.m128_f32[0] * vector_45.m128_f32[0]) + vector_240.m128_f32[0];
                        vector_46 = (Vec128)0x40800000u;
                        vector_46.m128_i32[0] = minf(4.0, vector_45.m128_f32[0]);
                        vector_45.m128_f32[0] = v_blendvps(vector_46, vector_44, v_cmpltss(vector_45, (Vec128)0xC0800000)).m128_f32[0];
                        vector_46.m128_f32[0] = current_drone_hud_distance_value_4.m128_f32[0] - vector_241.m128_f32[0];
                        *((uint32 *)&fpv_drone_data + value_17 + 66) = vector_45.m128_i32[0];
                        *((float *)&value_99 + value_17) =
                            (float)(vector_233.m128_f32[0] * *((float *)&fpv_drone_data + value_17 + 16)) +
                            (float)((float)(current_drone_position_xy_2.m128_f32[0] * *((float *)&fpv_drone_data + value_17 + 13)) +
                                    (float)((float)(vector_235.m128_f32[0] * *((float *)&fpv_drone_data + value_17 + 10)) +
                                            (float)((float)((float)(*(float *)&wide_2 * 2.5999999) +
                                                            (float)(vector_46.m128_f32[0] / vector_43.m128_f32[0])) +
                                                    vector_45.m128_f32[0])));
                        ++value_17;
                    }
                    current_is_drone_hud_alternate = current_is_drone_hud_alternate_2;
                    value_12 = vector_236.m128_i32[0];
                    amount_20 =
                        (float)(*(float *)&value_99 * *(float *)&value_99) + (float)(*((float *)&value_99 + 1) * *((float *)&value_99 + 1));
                    amount_21 = sqrtf(amount_20);
                    amount_22 = minf(amount_21, minf((float)(vector_234.m128_f32[0] * 1.5) + (float)(amount_158 * 0.25), 12.0));
                    if (amount_20 > 0.0) {
                        for (k = 0; k != 2; ++k)
                            *((float *)&value_99 + k) = (float)(amount_22 / amount_21) * *((float *)&value_99 + k);
                    }
                    vector_47 = (Vec128)0xBC656042;
                    vector_48.m128_i32[0] = 1041865114;
                    vector_48.m128_i32[1] = 1041865114;
                    vector_48.m128_i32[2] = 1041865114;
                    vector_48.m128_i32[3] = 1041865114;
                    vector_47.m128_f32[0] = (float)(amount_158 * -0.014) + 0.60000002;
                    vector_49 = (Vec128)0x3F000000u;
                    vector_49.m128_i32[0] = minf(0.5, vector_47.m128_f32[0]);
                    vector_50 = v_blendvps(vector_49, vector_48, v_cmpltss(vector_47, (Vec128)0x3E19999Au));
                    vector_50.m128_f32[0] = (float)(amount_22 * vector_50.m128_f32[0]) + -8.0;
                    vector_51 = (Vec128)0x41100000u;
                    vector_51.m128_i32[0] = minf(9.0, amount_152);
                    amount_152 = v_blendvps(vector_51, vector_50, v_cmpltss((Vec128)LOW32(amount_152), vector_50)).m128_f32[0] + 9.8100004;
                    *(uint64 *)((char *)buffer_9 + 12) = value_99;
                    *((float *)&buffer_9[1] + 1) = amount_152;
                    *(double *)vector_51.m128_u64 = normalize_drone_vector(&value_99);
                    vector_241.m128_i32[0] = vector_51.m128_i32[0];
                    vector_51.m128_f32[0] = dot_product_18378e((float *)&value_99, (float *)&drone_orientation + 1);
                    value_97 = 1;
                    vector_50.m128_i32[0] = 1028443341;
                    vector_50.m128_i32[1] = 1028443341;
                    vector_50.m128_i32[2] = 1028443341;
                    vector_50.m128_i32[3] = 1028443341;
                    vector_52 = (Vec128)LOW32(dot_product_14);
                    vector_52.m128_f32[0] =
                        (float)(vector_52.m128_f32[0] * vector_52.m128_f32[0]) +
                        (float)((float)(maxf(vector_51.m128_f32[0], 0.30000001) *
                                        (float)(vector_241.m128_f32[0] * AT(float, current_drone_physics_parameters_2, 72))) /
                                (float)((float)(AT(float, current_drone_physics_parameters_2, 112) * 4.0) *
                                        (float)(AT(float, current_drone_physics_parameters_2, 128) + 1.0)));
                    vector_53 = (Vec128)0x3F99999Au;
                    vector_53.m128_i32[0] = sqrtf(minf(1.2, vector_52.m128_f32[0]));
                    vector_54 = v_blendvps(vector_53, vector_50, v_cmpltss(vector_52, (Vec128)0x3B23D70Au));
                    vector_54.m128_f32[0] = compute_motor_thrust((float *)current_drone_physics_parameters_2, vector_54.m128_f32[0],
                                                                 ymmword_2D8084.m256_f32[0]);
                    vector_55 = (Vec128)0x3F800000u;
                    vector_50.m128_i32[0] = 1031127695;
                    vector_50.m128_i32[1] = 1031127695;
                    vector_50.m128_i32[2] = 1031127695;
                    vector_50.m128_i32[3] = 1031127695;
                    value_5 = int_2d8640;
                    value_101 = 0;
                    vector_55.m128_i32[0] = minf(1.0, vector_54.m128_f32[0]);
                    vector_231.m128_i32[0] = v_blendvps(vector_55, vector_50, v_cmpltss(vector_54, (Vec128)0x3D75C28Fu)).m128_u32[0];
                    goto LABEL_158;
                }
                amount_17 = current_drone_position_z_9.m128_f32[0] * AT(float, current_drone_physics_parameters_2, 144);
            }
            vector_241.m128_f32[0] = amount_17;
            amount_18 = 0.61250001 * *(float *)(current_drone_physics_parameters_2 + 4 * value_16 + 132);
            vector_240.m128_f32[0] = *(&dot_product_12 + value_16);
            current_drone_hud_distance_value_4.m128_f32[0] = amount_18;
            *(&dot_product_12 + value_16++) =
                (float)(vector_240.m128_f32[0] * vector_241.m128_f32[0]) +
                (float)((float)(vector_240.m128_f32[0] * (float)(absolute_value_drone(vector_240.m128_f32[0]) * amount_18)) /
                        vector_239.m128_f32[0]);
        }
    }
    data_2d8128 = 0u;
    drone_data_2d8108 = 0u;
    *(uint128 *)((char *)&drone_previous_position + 4) = 0u;
    drone_int_2d813c = 0;
    *(uint128 *)((char *)buffer_9 + 12) = block_241970;
    value_97 = 1;
    vector_231.m128_i32[0] = 0;
    if (amount_13 > 3.0)
        BYTE4(drone_status_block) = 0;
    current_is_drone_hud_alternate = current_is_drone_hud_alternate_2;
    value_101 = 0;
LABEL_158:
    if (current_is_drone_hud_alternate < 2 || value_5)
        goto LABEL_160;
LABEL_161:
    value_22 = 620LL * (value_12 & 1);
    text_10 = (char *)&fpv_drone_data + value_22 + 336;
    if (vector_238.m128_f32[0] > 0.0 && drone_int_2f43b8 != value_12) {
        drone_int_2f43b8 = value_12;
        drone_hud_distance_value = *(uint32 *)((char *)&fpv_drone_data + value_22 + 912);
        if (*((uint8 *)&fpv_drone_data + value_22 + 928)) {
            current_drone_physics_parameters_3 = drone_physics_parameters;
            text_1 = (char *)&fpv_drone_data + value_22 + 944;
            for (m = 0; m != 3; ++m) {
                amount_30 = *(float *)&text_1[4 * m - 44] - *(float *)&text_1[4 * m - 12];
                *(uint32 *)&buffer_10[4 * m] = *(uint32 *)&text_1[4 * m];
                *((float *)&current_drone_angle_values_4 + m) = amount_30;
            }
            vector_83.m128_i32[0] = -1082130432;
            vector_83.m128_i32[1] = -1082130432;
            vector_83.m128_i32[2] = -1082130432;
            vector_83.m128_i32[3] = -1082130432;
            vector_84.m128_i32[0] = 1065353216;
            vector_84.m128_i32[1] = 1065353216;
            vector_84.m128_i32[2] = 1065353216;
            vector_84.m128_i32[3] = 1065353216;
            vector_235.m128_i32[0] = value_2;
            vector_85 = (Vec128)LOW32(amount_157);
            vector_85.m128_f32[0] = (float)(amount_157 * *(float *)&buffer_10[8]) +
                                    (float)((float)(*(float *)&current_drone_angle_values_4 * *(float *)buffer_10) +
                                            (float)(*((float *)&current_drone_angle_values_4 + 1) * *(float *)&buffer_10[4]));
            vector_86 = v_blendvps(vector_84, vector_83, v_cmpltss((Vec128)0, vector_85));
            vector_241 = vector_86;
            vector_86.m128_f32[0] = dot_product_18378e((float *)&drone_velocity_xy, (float *)buffer_10);
            vector_86.m128_f32[0] = vector_86.m128_f32[0] * vector_241.m128_f32[0];
            value_23 = 0;
            current_drone_position_xy_2 = vector_86;
            vector_237.m128_f32[0] = vector_86.m128_f32[0] * 1.2;
            current_drone_position_z_9 = v_cmpltss(vector_86, (Vec128)0);
            while (value_23 != 3) {
                current_drone_hud_distance_value_4.m128_i32[0] = *(uint32 *)((char *)&fpv_drone_data + 4 * value_23 + value_22 + 932);
                vector_240.m128_i32[0] = *(uint32 *)&buffer_10[4 * value_23];
                vector_239.m128_f32[0] = vector_240.m128_f32[0] * vector_241.m128_f32[0];
                drone_stick_magnitude = get_drone_stick_magnitude(current_drone_physics_parameters_3);
                *((float *)&fpv_drone_data + value_23 + 4) = (float)(vector_239.m128_f32[0] * (float)(drone_stick_magnitude + 0.02)) +
                                                             current_drone_hud_distance_value_4.m128_f32[0];
                *((float *)&fpv_drone_data + value_23 + 7) =
                    *((float *)&fpv_drone_data + value_23 + 7) -
                    AS_FLOAT(AS_UINT32((float)(vector_240.m128_f32[0] * vector_237.m128_f32[0]) * vector_241.m128_f32[0]) &
                             current_drone_position_z_9.m128_i32[0]);
                ++value_23;
            }
            value_2 = vector_235.m128_i32[0];
            drone_peak_impact_value =
                maxf(AS_FLOAT(current_drone_position_xy_2.m128_i32[0] ^ 0x80000000), *(float *)&drone_peak_impact_value);
        }
    }
    if (vector_238.m128_f32[0] <= 0.0)
        value_91 = 0;
    else
        value_91 = AT(uint32, fpv_drone_data, 24) + fpv_drone_data + 32 * (drone_int_2cb4c0 & 3u);
    value_24 = value_101;
    amount_31 = minf(vector_238.m128_f32[0], 0.1) + *(float *)&drone_boost_timer;
    LOW8(value_24) = value_101 ^ 1;
    value_101 = value_24;
    LOW8(value_24) = value_2 == 0;
    text_9 = (char *)&fpv_drone_data + value_22 + 360;
    text_8 = (char *)&fpv_drone_data + value_22 + 348;
    vector_223 = (Vec128)value_24;
    while (2) {
        drone_boost_timer = LOW32(amount_31);
        if (vector_238.m128_f32[0] > 0.0) {
            vector_87 = (Vec128)0x3A83126Fu;
            if (amount_31 >= 0.001) {
                current_fpv_drone_data = fpv_drone_data;
                current_drone_physics_parameters_4 = drone_physics_parameters;
                amount_155 = amount_31;
                value_25 = AT(uint32, fpv_drone_data, 72);
                vector_230.m128_i32[0] = *((uint32 *)text_10 + 140);
                vector_87.m128_f32[0] = compute_propeller_reference_speed((float *)drone_physics_parameters);
                vector_226 = vector_87;
                value_26 = AT(uint32, current_drone_physics_parameters_4, 96);
                value_93 = 0;
                value_92 = 0;
                current_drone_hud_distance_value_4.m128_u64[0] = current_drone_physics_parameters_4;
                value_27 = 0;
                vector_240.m128_i32[0] = value_26;
                vector_88 = (Vec128)DWORD2(buffer_9[0]);
                vector_88.m128_f32[0] = sqrtf((float)(vector_88.m128_f32[0] * vector_88.m128_f32[0]) +
                                              (float)((float)(*(float *)buffer_9 * *(float *)buffer_9) +
                                                      (float)(*((float *)buffer_9 + 1) * *((float *)buffer_9 + 1)))) *
                                        0.34999999;
                vector_241.m128_f32[0] = vector_88.m128_f32[0];
                while (value_27 != 12) {
                    next_random_number();
                    vector_88.m128_f32[0] = (float)((float)((float)((float)(vector_88.m128_f32[0] * vector_241.m128_f32[0]) * 28.0) -
                                                            *(float *)((char *)&fpv_drone_data + value_27 + 156)) *
                                                    0.0012500001) +
                                            *(float *)((char *)&fpv_drone_data + value_27 + 156);
                    amount_32 = (float)(*(float *)((char *)&fpv_drone_data + value_27 + 28) - *(float *)((char *)buffer_9 + value_27)) -
                                (float)(vector_88.m128_f32[0] * drone_data_243800[value_27 == 8]);
                    *(uint32 *)((char *)&fpv_drone_data + value_27 + 156) = vector_88.m128_i32[0];
                    buffer_2[value_27 / 4] = amount_32;
                    value_27 += 4LL;
                }
                dot_product_14 = dot_product_18378e(buffer_2, (float *)&drone_forward_vector);
                *(float *)dot_product_11 = dot_product_14;
                LOW32(value_100) = dot_product_18378e(buffer_2, (float *)&drone_angle_values);
                dot_product_11[1] = value_100;
                vector_88.m128_f32[0] = dot_product_18378e(buffer_2, (float *)&drone_orientation + 1);
                vector_241 = vector_88;
                dot_product_11[2] = vector_88.m128_i32[0];
                vector_89 = (Vec128)vector_231.m128_u32[2];
                value_28 = value_91;
                vector_237.m128_i32[0] = vector_231.m128_i32[2];
                vector_89.m128_f32[0] = apply_stick_rate_curve(value_91, 1u, vector_231.m128_f32[2]);
                vector_239 = vector_89;
                current_drone_position_z_9.m128_i32[0] = vector_231.m128_i32[1];
                apply_stick_rate_curve_2 = apply_stick_rate_curve(value_28, 0, vector_231.m128_f32[1]);
                vector_90 = vector_239;
                vector_90.m128_f32[1] = apply_stick_rate_curve_2;
                value_94 = v_divps(vector_90, (Vec128)drone_block_241610).m128_u64[0];
                apply_stick_rate_curve_3 = apply_stick_rate_curve(value_28, 2u, vector_231.m128_f32[3]) / -57.29578;
                if ((uint8)value_101 | (HIGH32(buffer_9[1]) != 0)) {
                    vector_91 = (Vec128) * (uint64 *)((char *)buffer_9 + 12);
                    current_drone_angle_values_4 = drone_angle_values;
                    amount_157 = 0.0;
                    *(uint64 *)buffer_10 = *(uint64 *)((char *)buffer_9 + 12);
                    *(uint32 *)&buffer_10[8] = DWORD1(buffer_9[1]);
                    if (!((uint8)value_101 | (HIGH32(buffer_9[1]) == 0))) {
                        vector_92 = (Vec128)0x3F860AA6u;
                        vector_92.m128_f32[0] = 1.0472 * current_drone_position_z_9.m128_f32[0];
                        vector_239.m128_i32[0] = sine_approximation(AS(vec_f4, vector_92));
                        vector_93 = (Vec128)0x3F860AA6u;
                        vector_93.m128_f32[0] = 1.0472 * vector_237.m128_f32[0];
                        vector_237.m128_i32[0] = sine_approximation(AS(vec_f4, vector_93));
                        *(double *)vector_93.m128_u64 = normalize_drone_vector(&current_drone_angle_values_4);
                        if (vector_93.m128_f32[0] < 0.001) {
                            current_drone_angle_values_4 = *(uint64 *)((char *)&drone_orientation + 4);
                            normalize_drone_vector(&current_drone_angle_values_4);
                        }
                        vector_94 = (Vec128)vector_239.m128_u32[0];
                        *(float *)buffer_10 = (float)(*(float *)&current_drone_angle_values_4 * vector_237.m128_f32[0]) +
                                              (float)(vector_239.m128_f32[0] * *((float *)&current_drone_angle_values_4 + 1));
                        *(float *)&buffer_10[4] = (float)(*((float *)&current_drone_angle_values_4 + 1) * vector_237.m128_f32[0]) -
                                                  (float)(*(float *)&current_drone_angle_values_4 * vector_239.m128_f32[0]);
                        vector_94.m128_f32[0] = (float)(1.0 - (float)(*(float *)buffer_10 * *(float *)buffer_10)) -
                                                (float)(*(float *)&buffer_10[4] * *(float *)&buffer_10[4]);
                        amount_33 = minf(1.0, vector_94.m128_f32[0]);
                        vector_95 = (Vec128)0x3F800000u;
                        vector_96 = v_cmpltss(vector_94, (Vec128)0x3D23D70Au);
                        vector_94.m128_i32[0] = 1045220557;
                        vector_94.m128_i32[1] = 1045220557;
                        vector_94.m128_i32[2] = 1045220557;
                        vector_94.m128_i32[3] = 1045220557;
                        vector_95.m128_i32[0] = sqrtf(amount_33);
                        vector_91 = v_blendvps(vector_95, vector_94, vector_96);
                        *(uint32 *)&buffer_10[8] = vector_91.m128_i32[0];
                    }
                    vector_239.m128_u64[0] = value_25;
                    *(double *)vector_91.m128_u64 = normalize_drone_vector(buffer_10);
                    cross_product_drone(&current_drone_angle_values_3, (int64)&drone_orientation + 4, buffer_10);
                    if (dot_product_18378e((float *)&drone_orientation + 1, (float *)buffer_10) < 0.0) {
                        *(double *)vector_91.m128_u64 = normalize_drone_vector(&current_drone_angle_values_3);
                        if (vector_91.m128_f32[0] < 0.050000001) {
                            amount_156 = *(float *)&drone_orientation;
                            current_drone_angle_values_3 = drone_angle_values;
                        }
                    }
                    vector_91.m128_f32[0] = dot_product_18378e((float *)&current_drone_angle_values_3, (float *)&drone_forward_vector);
                    vector_237 = vector_91;
                    dot_product_4 = dot_product_18378e((float *)&current_drone_angle_values_3, (float *)&drone_angle_values);
                    vector_97.m128_i32[0] = -1059061760;
                    vector_97.m128_i32[1] = -1059061760;
                    vector_97.m128_i32[2] = -1059061760;
                    vector_97.m128_i32[3] = -1059061760;
                    vector_98.m128_i32[0] = 1088421888;
                    vector_98.m128_i32[1] = 1088421888;
                    vector_98.m128_i32[2] = 1088421888;
                    vector_98.m128_i32[3] = 1088421888;
                    value_25 = vector_239.m128_u64[0];
                    dot_product_5 = dot_product_4;
                    vector_99 = vector_237;
                    vector_99.m128_f32[1] = dot_product_5;
                    vector_100.m128_i32[0] = 1091567616;
                    vector_100.m128_i32[1] = 1091567616;
                    vector_100.m128_i32[2] = 1091567616;
                    vector_100.m128_i32[3] = 1091567616;
                    vector_101 = v_mulps(vector_99, vector_100);
                    value_94 = v_blendvps(v_minps(vector_98, vector_101), vector_97, v_cmpltps(vector_101, vector_97)).m128_u64[0];
                }
                vector_102.m128_i32[0] = 0x80000000;
                vector_102.m128_i32[1] = 0x80000000;
                vector_102.m128_i32[2] = 0x80000000;
                vector_102.m128_i32[3] = 0x80000000;
                vector_103 = (Vec128)0x3F800000u;
                value_29 = current_drone_hud_distance_value_4.m128_u64[0];
                value_30 = value_25 + current_fpv_drone_data;
                pointer_3 = (float *)&drone_int_2d8048;
                value_31 = 0;
                vector_235 = vector_102;
                vector_232.m128_f32[0] = 9.5493002 / vector_240.m128_f32[0];
                LOW32(amount_34) = DWORD2(buffer_9[1]) ^ 0x80000000;
                while (value_31 != 3) {
                    amount_35 = *pointer_3;
                    pointer_3 += 3;
                    *((float *)&value_94 + value_31) = (float)(amount_34 * amount_35) + *((float *)&value_94 + value_31);
                    ++value_31;
                }
                amount_36 = AT(float, value_29, 116);
                amount_37 = AT(float, value_29, 100);
                value_89 = value_30;
                vector_234.m128_i32[0] = LOW32(ymmword_2D8084.m256_f32[0]);
                vector_104 = (Vec128)0x3F800000u;
                vector_104.m128_i32[0] = minf(1.0, vector_231.m128_f32[0]);
                amount_38 = AT(float, value_29, 112);
                vector_105 = v_andnps(v_cmpltss((Vec128)vector_231.m128_u32[0], (Vec128)0), vector_104);
                vector_106 = (Vec128)LOW32(ymmword_2D8064.m256_f32[3]);
                amount_39 = AT(float, value_29, 108);
                vector_229 = vector_105;
                amount_40 = amount_38 + amount_38;
                amount_41 = amount_40 * AT(float, value_29, 124);
                vector_106.m128_f32[0] =
                    (float)((float)((float)(ymmword_2D8064.m256_f32[3] + ymmword_2D8064.m256_f32[4]) + ymmword_2D8064.m256_f32[5]) +
                            ymmword_2D8064.m256_f32[6]) *
                    0.25;
                vector_107 = vector_106;
                vector_107.m128_f32[0] = vector_106.m128_f32[0] / amount_36;
                amount_42 = amount_36 / 9.5493002;
                amount_43 = amount_36 / AT(float, value_29, 96);
                vector_227 = vector_107;
                vector_108 = v_cmpltss(vector_107, (Vec128)0x3E4CCCCDu);
                if (BYTE4(drone_status_block)) {
                    value_32 = vector_105.m128_f32[0] > 0.050000001 || BYTE5(drone_status_block) != 0;
                    value_33 = vector_105.m128_f32[0] > 0.25;
                    if (vector_105.m128_f32[0] > 0.050000001 && vector_105.m128_f32[0] <= 0.25)
                        value_33 = BYTE6(drone_status_block) == 0;
                } else {
                    value_32 = 0;
                    value_33 = 0;
                }
                vector_109 = (Vec128)0x3F99999Au;
                vector_110.m128_i32[0] = 1045220557;
                vector_110.m128_i32[1] = 1045220557;
                vector_110.m128_i32[2] = 1045220557;
                vector_110.m128_i32[3] = 1045220557;
                pointer_4 = (float *)(value_29 + 124);
                pointer_5 = (float *)(value_29 + 88);
                value_34 = 0;
                LOW8(value_95) = BYTE4(drone_status_block) & (value_33 | BYTE5(drone_status_block));
                BYTE5(drone_status_block) = value_95;
                vector_109.m128_i32[0] = minf(1.2, vector_227.m128_f32[0]);
                amount_44 = v_blendvps(vector_109, vector_110, vector_108).m128_f32[0];
                amount_45 = (float)(vector_232.m128_f32[0] * vector_232.m128_f32[0]) / amount_37;
                vector_109.m128_f32[0] = (float)(amount_37 * (float)((float)(amount_41 * amount_44) / vector_232.m128_f32[0])) + amount_43;
                vector_111 = (Vec128)0x3F800000u;
                vector_111.m128_i32[0] = minf(1.0, vector_227.m128_f32[0]);
                amount_46 =
                    4.3000002 /
                    (float)(amount_39 /
                            (float)(amount_45 +
                                    (float)((float)(amount_41 *
                                                    v_blendvps(vector_111, vector_226, v_cmpltss(vector_227, vector_226)).m128_f32[0]) /
                                            amount_42)));
                amount_47 = (float)((float)(amount_40 * amount_44) * vector_234.m128_f32[0]) / vector_109.m128_f32[0];
                amount_48 = (float)value_32;
                vector_228.m128_u64[0] = value_29 + 92;
                amount_158 = amount_48;
                vector_233.m128_f32[0] = amount_46;
                vector_236.m128_f32[0] = amount_47;
                while (value_34 != 3) {
                    vector_112 = (Vec128) * ((uint32 *)&value_94 + value_34);
                    amount_49 = *((float *)&fpv_drone_data + value_34 + 19);
                    amount_50 = 0.0;
                    amount_51 = data_243cb0[value_34 == 2];
                    vector_113 = vector_112;
                    vector_113.m128_f32[0] = vector_112.m128_f32[0] - amount_49;
                    if (value_32 && BYTE5(drone_status_block) != 0) {
                        value_35 = *((uint32 *)&fpv_drone_data + value_34 + 30);
                        vector_240.m128_i32[0] = vector_112.m128_i32[0];
                        vector_239.m128_f32[0] = amount_49;
                        vector_237 = vector_113;
                        current_drone_position_z_9.m128_f32[0] = amount_51;
                        current_drone_position_xy_2.m128_i32[0] = value_35;
                        vector_114 = vector_113;
                        vector_114.m128_f32[0] = absolute_value_drone(vector_113.m128_f32[0]);
                        vector_103 = (Vec128)0x3F800000u;
                        vector_113.m128_i32[0] = vector_237.m128_i32[0];
                        amount_46 = vector_233.m128_f32[0];
                        amount_51 = current_drone_position_z_9.m128_f32[0];
                        vector_115.m128_i32[0] = -1032847360;
                        vector_115.m128_i32[1] = -1032847360;
                        vector_115.m128_i32[2] = -1032847360;
                        vector_115.m128_i32[3] = -1032847360;
                        amount_49 = vector_239.m128_f32[0];
                        vector_112 = (Vec128)vector_240.m128_u32[0];
                        amount_48 = amount_158;
                        amount_47 = vector_236.m128_f32[0];
                        value_29 = current_drone_hud_distance_value_4.m128_u64[0];
                        amount_52 = current_drone_position_z_9.m128_f32[0] *
                                    (float)(vector_233.m128_f32[0] *
                                            AS_FLOAT(vector_237.m128_i32[0] & v_cmpltss(vector_114, (Vec128)0x3F800000u).m128_u32[0]));
                        vector_116 = (Vec128)current_drone_position_z_9.m128_u32[0];
                        vector_116.m128_f32[0] = (float)(0.001 * (float)(amount_52 * 6.0)) + current_drone_position_xy_2.m128_f32[0];
                        vector_117 = (Vec128)0x42700000u;
                        vector_117.m128_i32[0] = minf(60.0, vector_116.m128_f32[0]);
                        LOW32(amount_50) = v_blendvps(vector_117, vector_115, v_cmpltss(vector_116, (Vec128)0xC2700000)).m128_u32[0];
                    }
                    *((float *)&fpv_drone_data + value_34 + 30) = amount_50;
                    amount_53 = vector_103.m128_f32[0];
                    amount_54 = (float)(amount_49 - *((float *)&fpv_drone_data + value_34 + 33)) * 1.9;
                    if (value_34 == 2)
                        amount_53 = 0.0;
                    amount_55 = (float)((float)(amount_46 * amount_51) * vector_113.m128_f32[0]) + amount_50;
                    vector_118 = vector_112;
                    vector_118.m128_f32[0] = vector_112.m128_f32[0] - *((float *)&fpv_drone_data + value_34 + 36);
                    vector_119.m128_i32[0] = -1000275968;
                    vector_119.m128_i32[1] = -1000275968;
                    vector_119.m128_i32[2] = -1000275968;
                    vector_119.m128_i32[3] = -1000275968;
                    *((float *)&fpv_drone_data + value_34 + 33) = amount_49;
                    *((uint32 *)&fpv_drone_data + value_34 + 36) = vector_112.m128_i32[0];
                    amount_56 = (float)(amount_53 * (float)(amount_54 / -0.001)) + amount_55;
                    vector_118.m128_f32[0] = vector_118.m128_f32[0] / 0.001;
                    vector_120 = (Vec128)0x44610000u;
                    vector_120.m128_i32[0] = minf(900.0, vector_118.m128_f32[0]);
                    vector_121 = v_blendvps(vector_120, vector_119, v_cmpltss(vector_118, (Vec128)0xC4610000));
                    vector_121.m128_f32[0] = (float)(vector_121.m128_f32[0] * 0.80000001) + amount_56;
                    if ((uint32)value_34 == 1) {
                        pointer_6 = pointer_5;
                    } else {
                        pointer_6 = pointer_4;
                        if (!(uint32)value_34)
                            pointer_6 = (float *)vector_228.m128_u64[0];
                    }
                    value_36 = 4 * (uint32)(value_34 == 2);
                    vector_121.m128_f32[0] =
                        vector_121.m128_f32[0] /
                        (float)(amount_47 * (float)((float)(4.0 * *(float *)(value_29 + 4 * value_34 + 76)) * *pointer_6));
                    vector_122 = (Vec128) * (uint32 *)((char *)&drone_data_244868 + value_36);
                    vector_122.m128_i32[0] = minf(vector_122.m128_f32[0], vector_121.m128_f32[0]);
                    *(&amount_148 + value_34++) =
                        v_blendvps(vector_122, (Vec128) * (uint32 *)((char *)&drone_data_243dd8 + value_36),
                                   v_cmpltss(vector_121, (Vec128) * (uint32 *)((char *)&drone_data_243dd8 + value_36)))
                            .m128_f32[0] *
                        amount_48;
                }
                amount_57 = amount_148;
                LOW32(wide_5) = 0x80000000;
                DWORD1(wide_5) = 0x80000000;
                DWORD2(wide_5) = 0x80000000;
                HIGH32(wide_5) = 0x80000000;
                amount_58 = amount_149;
                vector_123 = (Vec128)value_90;
                value_37 = value_95;
                vector_124 = AS(Vec128, 0u);
                value_38 = 0;
                current_drone_position_z_4 = AS(Vec128, 0u);
                value_39 = LOW32(amount_148) ^ 0x80000000;
                value_40 = LOW32(amount_149) ^ 0x80000000;
                wide_6 = value_90 ^ wide_5;
                while (value_38 != 4) {
                    amount_59 = amount_57;
                    if ((value_38 & 1) != 0)
                        amount_59 = *(float *)&value_39;
                    amount_60 = *(float *)&value_40;
                    if (value_38 >= 2)
                        amount_60 = amount_58;
                    vector_125 = vector_123;
                    if (value_38 != 3)
                        vector_125 = (Vec128)wide_6;
                    vector_126 = vector_123;
                    if (value_38)
                        vector_126 = vector_125;
                    amount_61 = vector_126.m128_f32[0] + (float)(amount_60 + amount_59);
                    vector_127 = vector_126;
                    vector_127.m128_f32[0] = amount_61;
                    *(float *)&buffer_10[4 * value_38] = amount_61;
                    amount_62 = minf(amount_61, current_drone_position_z_4.m128_f32[0]);
                    current_drone_position_z_4 = vector_127;
                    current_drone_position_z_4.m128_f32[0] = amount_62;
                    amount_63 = maxf(amount_61, vector_124.m128_f32[0]);
                    vector_124 = vector_127;
                    vector_124.m128_f32[0] = amount_63;
                    ++value_38;
                }
                vector_128 = vector_124;
                vector_128.m128_f32[0] = vector_124.m128_f32[0] - current_drone_position_z_4.m128_f32[0];
                vector_129.m128_i32[0] = 1065353216;
                vector_129.m128_i32[1] = 1065353216;
                vector_129.m128_i32[2] = 1065353216;
                vector_129.m128_i32[3] = 1065353216;
                vector_130 = vector_103;
                vector_130.m128_f32[0] = vector_103.m128_f32[0] / (float)(vector_124.m128_f32[0] - current_drone_position_z_4.m128_f32[0]);
                vector_225 = v_blendvps(vector_129, vector_130, v_cmpltss(vector_103, vector_128));
                if (value_37 || vector_229.m128_f32[0] > 0.5) {
                    vector_131 = vector_225;
                    vector_132 = vector_225;
                    vector_132.m128_f32[0] =
                        vector_225.m128_f32[0] * AS_FLOAT(current_drone_position_z_4.m128_i32[0] ^ vector_235.m128_i32[0]);
                    vector_131.m128_i32[0] =
                        minf(vector_103.m128_f32[0] - (float)(vector_124.m128_f32[0] * vector_225.m128_f32[0]), vector_229.m128_f32[0]);
                    vector_229 = v_blendvps(vector_131, vector_132, v_cmpltss(vector_229, vector_132));
                }
                amount_64 = AT(float, value_29, 148);
                amount_65 = AT(float, value_29, 152);
                value_41 = vector_230.m128_i32[0];
                wide_7 = AT(uint32, value_29, 172);
                value_42 = 0;
                vector_230 = vector_103;
                vector_237.m128_i32[0] = vector_124.m128_i32[0];
                current_drone_position_z_9 = current_drone_position_z_4;
                value_43 = 28LL * (value_41 & (uint32) ~(value_41 >> 31));
                value_95 = value_41 & (uint32) ~(value_41 >> 31);
                amount_153 = amount_64;
                amount_66 = AT(float, value_29, 156);
                amount_154 = amount_65;
                vector_236.m128_i32[0] = wide_7;
                amount_158 = amount_66;
                current_drone_position_xy_2 = (Vec128)(uint64)drone_position_xy;
                vector_233.m128_i32[0] = drone_position_z;
                while (value_43 != value_42) {
                    text_2 = text_9;
                    vector_239 = v_subps(current_drone_position_xy_2, (Vec128) * (uint64 *)&text_9[value_42 - 24]);
                    current_drone_angle_values_4 = vector_239.m128_u64[0];
                    vector_240.m128_f32[0] = vector_233.m128_f32[0] - *(float *)&text_9[value_42 - 16];
                    amount_157 = vector_240.m128_f32[0];
                    dot_product_6 = dot_product_18378e((float *)&current_drone_angle_values_4, (float *)&text_8[value_42]);
                    if (*(float *)&text_2[value_42 - 4] <= 0.69999999) {
                        vector_103.m128_i32[0] = 1065353216;
                    LABEL_228:
                        vector_124 = (Vec128)vector_237.m128_u32[0];
                        current_drone_position_z_4 = current_drone_position_z_9;
                        goto LABEL_229;
                    }
                    vector_103.m128_i32[0] = 1065353216;
                    if (dot_product_6 <= 0.0)
                        goto LABEL_228;
                    vector_124 = (Vec128)vector_237.m128_u32[0];
                    current_drone_position_z_4 = current_drone_position_z_9;
                    if ((float)(*(float *)&text_9[value_42] * *(float *)&text_9[value_42]) >
                        (float)((float)((float)(vector_240.m128_f32[0] * vector_240.m128_f32[0]) +
                                        (float)((float)(vector_239.m128_f32[0] * vector_239.m128_f32[0]) +
                                                AS_FLOAT(v_mulps(vector_239, vector_239).m128_i32[1]))) -
                                (float)(dot_product_6 * dot_product_6))) {
                        vector_133 = (Vec128) * (uint32 *)pointer_5;
                        vector_134.m128_i32[0] = 1065353216;
                        vector_134.m128_i32[1] = 1065353216;
                        vector_134.m128_i32[2] = 1065353216;
                        vector_134.m128_i32[3] = 1065353216;
                        vector_133.m128_f32[0] = vector_133.m128_f32[0] * vector_133.m128_f32[0];
                        amount_67 = vector_133.m128_f32[0] / (float)(dot_product_6 * (float)(dot_product_6 * 4.0));
                        vector_135 = vector_133;
                        vector_135.m128_f32[0] = amount_67;
                        vector_136 = (Vec128)0x3F800000u;
                        vector_136.m128_f32[0] = minf(0.30000001, amount_67) + 1.0;
                        vector_230 = v_blendvps(vector_136, vector_134, v_cmpltss(vector_135, (Vec128)0));
                    }
                LABEL_229:
                    value_42 += 28;
                }
                vector_240.m128_i32[0] = 0;
                if (((v_cmpltss((Vec128)0, vector_124).m128_u8[0] | v_cmpltss(current_drone_position_z_4, (Vec128)0).m128_u8[0]) & 1) == 0)
                    vector_225 = AS(Vec128, 0u);
                vector_137 = vector_227;
                vector_137.m128_f32[1] = AS_FLOAT(vector_241.m128_i32[0] ^ vector_235.m128_i32[0]) - amount_153;
                vector_138 = vector_226;
                vector_138.m128_f32[1] = amount_154 - amount_153;
                vector_139 = v_divps(vector_137, vector_138);
                vector_140 = v_cmpltps(vector_139, (Vec128)0);
                value_44 = mm_movemask_pd((Vec128)v_shufps(vector_140, vector_140, 80));
                amount_68 = 0.0;
                if ((value_44 & 2) == 0)
                    amount_68 = minf(vector_103.m128_f32[0], vector_139.m128_f32[1]);
                amount_69 = 0.0;
                if ((value_44 & 1) == 0)
                    amount_69 = minf(vector_103.m128_f32[0], vector_139.m128_f32[0]);
                vector_239.m128_f32[0] = vector_236.m128_f32[0] / vector_234.m128_f32[0];
                current_drone_position_z_9.m128_f32[0] =
                    amount_69 * (float)((float)(amount_68 / (float)(vector_103.m128_f32[0] +
                                                                    (float)((float)((float)(dot_product_14 * dot_product_14) +
                                                                                    (float)(*(float *)&value_100 * *(float *)&value_100)) /
                                                                            30.0))) *
                                        amount_158);
                vector_141 = (Vec128)0x3F800000u;
                vector_237.m128_i32[0] = absolute_value_drone(vector_241.m128_f32[0]);
                amount_70 = vector_229.m128_f32[0];
                value_45 = current_drone_hud_distance_value_4.m128_u64[0];
                value_46 = 0;
                current_drone_position_xy = AS(Vec128, 0u);
                amount_153 = (float)(current_drone_position_z_9.m128_f32[0] * -0.2) + 1.0;
                current_drone_position_z_5 = AS(Vec128, 0u);
                amount_154 = current_drone_position_z_9.m128_f32[0] * 0.44999999;
                amount_71 = vector_241.m128_f32[0] * vector_241.m128_f32[0];
                amount_151 = vector_241.m128_f32[0] * vector_241.m128_f32[0];
                while (value_46 != 4) {
                    vector_142 = AS(Vec128, 0u);
                    vector_143 = AS(Vec128, 0u);
                    *(float *)&value_100 = amount_71;
                    current_drone_position_z_9 = current_drone_position_z_5;
                    if (BYTE4(drone_status_block)) {
                        vector_144 = (Vec128) * (uint32 *)&buffer_10[4 * value_46];
                        vector_145.m128_i32[0] = 1029785518;
                        vector_145.m128_i32[1] = 1029785518;
                        vector_145.m128_i32[2] = 1029785518;
                        vector_145.m128_i32[3] = 1029785518;
                        vector_144.m128_f32[0] = (float)(vector_144.m128_f32[0] * vector_225.m128_f32[0]) + amount_70;
                        vector_146 = vector_141;
                        vector_146.m128_i32[0] = minf(vector_141.m128_f32[0], vector_144.m128_f32[0]);
                        vector_143 = v_blendvps(vector_146, vector_145, v_cmpltss(vector_144, (Vec128)0x3D6147AEu));
                    }
                    vector_147 = (Vec128) * ((uint32 *)&fpv_drone_data + value_46 + 22);
                    if (BYTE4(drone_status_block)) {
                        vector_148 = (Vec128) * ((uint32 *)&fpv_drone_data + value_46 + 22);
                        vector_149 = (Vec128)0x43480000u;
                        vector_150.m128_i32[0] = -1032847360;
                        vector_150.m128_i32[1] = -1032847360;
                        vector_150.m128_i32[2] = -1032847360;
                        vector_150.m128_i32[3] = -1032847360;
                        vector_148.m128_f32[0] = (float)((float)(vector_143.m128_f32[0] * ymmword_2D8084.m256_f32[0]) -
                                                         (float)(vector_147.m128_f32[0] / AT(float, value_45, 96))) /
                                                 AT(float, value_45, 100);
                        vector_149.m128_i32[0] = minf(200.0, vector_148.m128_f32[0]);
                        vector_142 = v_blendvps(vector_149, vector_150, v_cmpltss(vector_148, (Vec128)0xC2700000));
                    }
                    vector_151 = (Vec128)AT(uint32, value_45, 116);
                    current_drone_position_xy_2 = current_drone_position_xy;
                    vector_236 = vector_143;
                    amount_72 = (float)(vector_147.m128_f32[0] / vector_151.m128_f32[0]) * AT(float, value_45, 120);
                    dot_product_14 = vector_147.m128_f32[0] / vector_151.m128_f32[0];
                    vector_234.m128_f32[0] = amount_72;
                    amount_73 = (float)(vector_147.m128_f32[0] / vector_151.m128_f32[0]) *
                                (float)((float)(vector_147.m128_f32[0] / vector_151.m128_f32[0]) *
                                        (float)(AT(float, value_45, 112) * AT(float, value_45, 124)));
                    amount_74 = 0.0;
                    if ((float)(vector_147.m128_f32[0] / 9.5493002) > vector_141.m128_f32[0])
                        amount_74 = vector_232.m128_f32[0] * AT(float, value_45, 104);
                    amount_75 = (float)(vector_142.m128_f32[0] * vector_232.m128_f32[0]) - amount_74;
                    vector_233 = vector_142;
                    amount_76 = (float)(amount_75 - amount_73) / AT(float, value_45, 108);
                    amount_158 = amount_75;
                    vector_147.m128_f32[0] = (float)((float)(amount_76 * 0.001) * 9.5493002) + vector_147.m128_f32[0];
                    vector_152 = vector_151;
                    vector_152.m128_i32[0] = minf(vector_151.m128_f32[0] * 1.5, vector_147.m128_f32[0]);
                    amount_77 = v_andnps(v_cmpltss(vector_147, (Vec128)0), vector_152).m128_f32[0];
                    *((float *)&fpv_drone_data + value_46 + 22) = amount_77;
                    next_random_number();
                    wide_8 = *((uint32 *)&fpv_drone_data + value_46 + 42);
                    value_45 = current_drone_hud_distance_value_4.m128_u64[0];
                    dot_product_7 = dot_product_14;
                    vector_153 = (Vec128)vector_237.m128_u32[0];
                    vector_141 = (Vec128)0x3F800000u;
                    vector_154 = vector_241;
                    vector_155 = (Vec128)vector_234.m128_u32[0];
                    absolute_value_drone_4 = vector_241.m128_f32[0] <= 0.0;
                    amount_78 = *(float *)&wide_8 + (float)((float)((float)((float)(amount_77 * 9.0) - *(float *)&wide_8) * 0.001) / 0.012);
                    *((float *)&fpv_drone_data + value_46 + 42) = amount_78;
                    amount_79 = AT(float, value_45, 112);
                    amount_80 = AT(float, value_45, 120);
                    amount_81 = (float)(dot_product_7 * (float)(dot_product_7 * amount_79)) * vector_230.m128_f32[0];
                    vector_156 = vector_153;
                    vector_156.m128_f32[0] = (float)(vector_153.m128_f32[0] / (float)(amount_80 * -0.60000002)) + 1.0;
                    vector_157 = (Vec128)0x3F800000u;
                    vector_157.m128_i32[0] = minf(1.0, vector_156.m128_f32[0]);
                    amount_82 =
                        amount_81 *
                        (float)((float)(v_andnps(v_cmpltss(vector_156, (Vec128)0), vector_157).m128_f32[0] * AT(float, value_45, 128)) +
                                1.0);
                    amount_83 = vector_155.m128_f32[0] * vector_155.m128_f32[0];
                    if (!absolute_value_drone_4)
                        amount_82 =
                            AS_FLOAT(v_cmpltss(vector_154, vector_155).m128_u32[0] & AS_UINT32(1.0 - (float)(amount_151 / amount_83))) *
                            amount_82;
                    absolute_value_drone_4 = vector_154.m128_f32[0] <= vector_155.m128_f32[0];
                    amount_70 = vector_229.m128_f32[0];
                    if (!absolute_value_drone_4)
                        amount_82 =
                            amount_82 + (float)((float)((float)((float)(vector_154.m128_f32[0] * vector_154.m128_f32[0]) - amount_83) *
                                                        (float)(amount_79 * -0.30000001)) /
                                                (float)(amount_80 * amount_80));
                    value_47 = 0;
                    amount_84 = *(float *)vector_228.m128_u64[0];
                    if ((value_46 & 1) != 0)
                        LOW32(amount_84) ^= 0x80000000;
                    amount_85 = *pointer_5;
                    if (value_46 < 2)
                        LOW32(amount_85) ^= 0x80000000;
                    amount_86 = (float)((float)(amount_154 * amount_78) + amount_153) * amount_82;
                    amount_71 = amount_86;
                    if (value_46)
                        amount_71 = amount_86 + *(float *)&value_100;
                    amount_87 = 1.0;
                    if (value_46) {
                        LOW8(value_47) = value_46 == 3;
                        amount_87 = data_2438c0[value_47];
                    }
                    ++value_46;
                    current_drone_position_xy = current_drone_position_xy_2;
                    vector_239.m128_f32[0] = vector_239.m128_f32[0] + AS_FLOAT(v_cmpltss((Vec128)0, vector_233).m128_u32[0] &
                                                                               AS_UINT32(vector_233.m128_f32[0] * vector_236.m128_f32[0]));
                    current_drone_position_xy.m128_f32[0] = (float)(amount_86 * amount_84) + current_drone_position_xy_2.m128_f32[0];
                    current_drone_position_z_5 = current_drone_position_z_9;
                    current_drone_position_z_5.m128_f32[0] = (float)(amount_86 * amount_85) + current_drone_position_z_9.m128_f32[0];
                    vector_240.m128_f32[0] = (float)(amount_87 * amount_158) + vector_240.m128_f32[0];
                }
                amount_150 = amount_71;
                value_92 = JOIN64(current_drone_position_z_5.m128_u32[0], current_drone_position_xy.m128_u32[0]);
                vector_158 = vector_223;
                value_93 = vector_240.m128_i32[0];
                *(float *)&interpolate_ten_point_curve_2 = (float)(vector_239.m128_f32[0] * 0.001) / 3.5999999;
                vector_158.m128i_i32[1] = BYTE4(drone_status_block) == 0;
                HIGH32(interpolate_ten_point_curve_2) = 981668463;
                *(uint64 *)&ymmword_2D8084.m256_f32[1] =
                    v_addps((Vec128)v_pandn(v_psrad(v_pslld(vector_158, 31), 31), (Vec128)interpolate_ten_point_curve_2),
                            (Vec128) * (uint64 *)&ymmword_2D8084.m256_f32[1])
                        .m128_u64[0];
                ymmword_2D8064.m256_f32[7] =
                    (float)((float)(vector_239.m128_f32[0] - ymmword_2D8064.m256_f32[7]) * 0.050000001) + ymmword_2D8064.m256_f32[7];
                vector_239.m128_i32[0] = LOW32(ymmword_2D8064.m256_f32[7]);
                *(float *)&interpolate_ten_point_curve_2 = ymmword_2D8084.m256_f32[1] / AT(float, value_45, 164);
                vector_240.m128_i32[0] = AT(uint32, value_45, 160);
                *(float *)&interpolate_ten_point_curve_2 =
                    interpolate_ten_point_curve(value_89, AS(vec_f4, vector_141.m128_f32[0] - *(float *)&interpolate_ten_point_curve_2));
                value_48 = current_drone_hud_distance_value_4.m128_u64[0];
                vector_159 = (Vec128)vector_239.m128_u32[0];
                vector_160 = (Vec128)vector_240.m128_u32[0];
                amount_88 = vector_241.m128_f32[0];
                value_49 = 0;
                vector_159.m128_f32[0] = (float)(vector_240.m128_f32[0] * *(float *)&interpolate_ten_point_curve_2) -
                                         (float)(vector_239.m128_f32[0] * *(float *)(current_drone_hud_distance_value_4.m128_u64[0] + 168));
                vector_161 = (Vec128)vector_240.m128_u32[0];
                vector_161.m128_f32[0] = vector_240.m128_f32[0] * 1.5;
                vector_160.m128_i32[0] = minf(vector_240.m128_f32[0] * 4.4000001, vector_159.m128_f32[0]);
                LOW32(ymmword_2D8084.m256_f32[0]) = v_blendvps(vector_160, vector_161, v_cmpltss(vector_159, vector_161)).m128_u32[0];
                current_drone_position_z_9.m128_f32[0] = (float)((float)(*(float *)(current_drone_hud_distance_value_4.m128_u64[0] + 72) *
                                                                         *(float *)(current_drone_hud_distance_value_4.m128_u64[0] + 144)) *
                                                                 AS_FLOAT(vector_227.m128_i32[0] ^ vector_235.m128_i32[0])) /
                                                         vector_226.m128_f32[0];
                while (2) {
                    if (value_49 == 2) {
                        amount_90 = amount_150;
                        absolute_value_drone_5 = vector_237.m128_f32[0];
                        amount_89 = amount_88;
                        goto LABEL_262;
                    }
                    if (value_49 != 3) {
                        vector_239.m128_i32[0] = dot_product_11[value_49];
                        vector_240.m128_f32[0] = vector_239.m128_f32[0] * current_drone_position_z_9.m128_f32[0];
                        absolute_value_drone_5 = absolute_value_drone(vector_239.m128_f32[0]);
                        amount_89 = vector_239.m128_f32[0];
                        amount_90 = vector_240.m128_f32[0];
                        amount_88 = vector_241.m128_f32[0];
                        value_48 = current_drone_hud_distance_value_4.m128_u64[0];
                    LABEL_262:
                        *(float *)&buffer_8[value_49] =
                            amount_90 - (float)(amount_89 * (float)((float)(0.61250001 * *(float *)(value_48 + 4 * value_49 + 132)) *
                                                                    absolute_value_drone_5));
                        ++value_49;
                        continue;
                    }
                    break;
                }
                amount_91 = *(float *)buffer_8;
                amount_92 = *(float *)&buffer_8[1];
                value_50 = 0;
                vector_230.m128_f32[0] = amount_150;
                while (value_50 != 3) {
                    amount_93 = 9.8100004;
                    if (value_50 != 2)
                        amount_93 = 0.0;
                    amount_94 =
                        (float)(0.001 *
                                (float)((float)((float)((float)(vector_230.m128_f32[0] * *((float *)&fpv_drone_data + value_50 + 16)) +
                                                        (float)((float)(amount_91 * *((float *)&fpv_drone_data + value_50 + 10)) +
                                                                (float)(amount_92 * *((float *)&fpv_drone_data + value_50 + 13)))) /
                                                AT(float, value_48, 72)) -
                                        amount_93)) +
                        *((float *)&fpv_drone_data + value_50 + 7);
                    amount_95 = *((float *)&value_92 + value_50);
                    *((float *)&fpv_drone_data + value_50 + 7) = amount_94;
                    *((float *)&fpv_drone_data + value_50 + 4) = (float)(0.001 * amount_94) + *((float *)&fpv_drone_data + value_50 + 4);
                    vector_162 = (Vec128) * ((uint32 *)&fpv_drone_data + value_50 + 19);
                    vector_162.m128_f32[0] = (float)(0.001 * (float)((float)(amount_95 * *(float *)(value_48 + 4 * value_50 + 76)) +
                                                                     (float)(*((float *)&fpv_drone_data + value_50 + 19) * -0.60000002))) +
                                             *((float *)&fpv_drone_data + value_50 + 19);
                    vector_163 = (Vec128)0x420C0000u;
                    vector_164.m128_i32[0] = -1039400960;
                    vector_164.m128_i32[1] = -1039400960;
                    vector_164.m128_i32[2] = -1039400960;
                    vector_164.m128_i32[3] = -1039400960;
                    vector_163.m128_i32[0] = minf(35.0, vector_162.m128_f32[0]);
                    *((uint32 *)&fpv_drone_data + value_50++ + 19) =
                        v_blendvps(vector_163, vector_164, v_cmpltss(vector_162, (Vec128)0xC20C0000)).m128_u32[0];
                }
                amount_96 = ymmword_2D8064.m256_f32[0];
                amount_97 = ymmword_2D8064.m256_f32[1];
                amount_98 = ymmword_2D8064.m256_f32[2];
                for (n = 0; n != 3; ++n)
                    buffer_3[n] = (float)((float)(amount_98 * *((float *)&fpv_drone_data + n + 16)) +
                                          (float)((float)(amount_96 * *((float *)&fpv_drone_data + n + 10)) +
                                                  (float)(amount_97 * *((float *)&fpv_drone_data + n + 13)))) *
                                  0.001;
                current_drone_angle_values_2 = &drone_angle_values;
                for (ii = 1; ii != 3; ++ii) {
                    cross_product_drone(buffer_4, buffer_3, (int64)&fpv_drone_data + 12 * ii + 40);
                    for (jj = 0; jj != 3; ++jj)
                        *((float *)current_drone_angle_values_2 + jj) = buffer_4[jj] + *((float *)current_drone_angle_values_2 + jj);
                    current_drone_angle_values_2 = (int64 *)((char *)current_drone_angle_values_2 + 12);
                }
                normalize_drone_vector((int64)&drone_orientation + 4);
                cross_product_drone(&drone_forward_vector, &drone_angle_values, (int64)&drone_orientation + 4);
                normalize_drone_vector(&drone_forward_vector);
                cross_product_drone(&drone_angle_values, (int64)&drone_orientation + 4, &drone_forward_vector);
                value_51 = current_drone_hud_distance_value_4.m128_u64[0];
                vector_165.m128_i32[0] = 1070386381;
                vector_165.m128_i32[1] = 1070386381;
                vector_165.m128_i32[2] = 1070386381;
                vector_165.m128_i32[3] = 1070386381;
                amount_99 = amount_155;
                text_3 = text_8;
                text_4 = text_10;
                value_52 = 0;
                value_53 = 0;
                vector_229.m128_u64[0] = 0;
                vector_166 = (Vec128) * (uint64 *)(current_drone_hud_distance_value_4.m128_u64[0] + 88);
                BYTE6(drone_status_block) = 0;
                vector_237 = v_mulps(vector_166, vector_165);
                vector_167 = (Vec128)(*(uint128 *)&vector_237 ^ *(uint128 *)&vector_235);
                current_drone_position_z_9 = (Vec128)(*(uint128 *)&vector_237 ^ *(uint128 *)&vector_235);
            LABEL_278:
                if (value_53 == value_95) {
                    if ((int)value_52 > 2 && (float)((float)(0.5 * AT(float, value_51, 72)) * 9.8100004) > vector_230.m128_f32[0]) {
                        dot_product_9 = dot_product_18378e((float *)&drone_velocity_xy, (float *)&drone_velocity_xy);
                        amount_99 = amount_155;
                        if (dot_product_9 < 0.0099999998) {
                            dot_product_10 = dot_product_18378e(ymmword_2D8064.m256_f32, ymmword_2D8064.m256_f32);
                            amount_99 = amount_155;
                            if (dot_product_10 < 0.5) {
                                for (kk = 0; kk != 3; ++kk) {
                                    *((uint32 *)&fpv_drone_data + kk + 19) = 0;
                                    *((uint32 *)&fpv_drone_data + kk + 7) = 0;
                                }
                            }
                        }
                    }
                    amount_31 = amount_99 + -0.001;
                    continue;
                }
                vector_232.m128_u64[0] = value_52;
                value_100 = value_53;
                text_5 = &text_10[28 * value_53];
                vector_239.m128_u64[0] = (uint64)(text_5 + 12);
                vector_167.m128_f32[0] = dot_product_18378e((float *)&drone_velocity_xy, (float *)text_5 + 3);
                value_51 = current_drone_hud_distance_value_4.m128_u64[0];
                value_54 = (uint64)text_5;
                current_drone_forward_vector = (float *)&drone_forward_vector;
                vector_168 = AS(Vec128, 0u);
                value_55 = 0;
                vector_228 = vector_167;
                vector_234.m128_i32[0] = 0;
                vector_240.m128_u64[0] = value_54;
                while (1) {
                    if (value_55 == 8) {
                        amount_99 = amount_155;
                        vector_167.m128_i32[1] = 0;
                        vector_167.m128_u64[1] = 0;
                        value_62 = value_100;
                        if (vector_168.m128_f32[0] < 0.0) {
                            value_63 = vector_229.m128_u64[0];
                            drone_peak_impact_value =
                                maxf(AS_FLOAT(vector_228.m128_i32[0] ^ 0x80000000), *(float *)&drone_peak_impact_value);
                            amount_115 = AT(float, value_54, 20);
                            value_64 = amount_115 < 0.5;
                            value_65 = amount_115 == 0.5;
                            vector_167 = (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpltss(vector_168, (Vec128)0xBA03126F)) & 0x3F800000);
                            LOW8(value_63) = (!value_64 && !value_65) | vector_229.m128_i8[0];
                            value_66 = 0;
                            vector_229.m128_u64[0] = value_63;
                            BYTE6(drone_status_block) = value_63;
                            while (value_66 != 3) {
                                *((float *)&fpv_drone_data + value_66 + 4) =
                                    (float)(vector_167.m128_f32[0] * (float)((float)-(float)(vector_168.m128_f32[0] + 0.00050000002) *
                                                                             *(float *)&text_3[4 * value_66])) +
                                    *((float *)&fpv_drone_data + value_66 + 4);
                                ++value_66;
                            }
                        }
                        value_52 = vector_232.m128_u64[0];
                        if (vector_234.m128_i32[0] > vector_232.m128_i32[0])
                            value_52 = vector_234.m128_u32[0];
                        value_53 = value_62 + 1;
                        text_4 += 28;
                        text_3 += 28;
                        goto LABEL_278;
                    }
                    vector_241.m128_i32[0] = vector_168.m128_i32[0];
                    vector_169.m128i_i64[0] = 0x200000001LL;
                    vector_169.m128i_i64[1] = 0x200000001LL;
                    vector_167.m128_i32[0] = value_55;
                    vector_167.m128_i8[4] = value_55;
                    vector_167.m128_i32[2] = value_55;
                    vector_167.m128_i8[12] = value_55;
                    vector_167.m128_u64[0] =
                        v_blendvps(current_drone_position_z_9, vector_237,
                                   (Vec128)v_pcmpeqd((Vec128)(*(uint128 *)&vector_167 & JOIN128(0x200000001LL, 0x200000001LL)), vector_169))
                            .m128_u64[0];
                    current_drone_angle_values_4 = vector_167.m128_u64[0];
                    amount_100 = AT(float, value_51, 180);
                    if (value_55 < 4)
                        LOW32(amount_100) ^= vector_235.m128_i32[0];
                    value_56 = 0;
                    amount_157 = amount_100;
                    while (value_56 != 3) {
                        *((float *)&current_drone_angle_values_3 + value_56) =
                            (float)((float)((float)(amount_100 * *((float *)&fpv_drone_data + value_56 + 16)) +
                                            (float)((float)(vector_167.m128_f32[0] * *((float *)&fpv_drone_data + value_56 + 10)) +
                                                    (float)(vector_167.m128_f32[1] * *((float *)&fpv_drone_data + value_56 + 13)))) +
                                    *((float *)&fpv_drone_data + value_56 + 4)) -
                            *(float *)&text_4[4 * value_56];
                        ++value_56;
                    }
                    dot_product_8 = dot_product_18378e((float *)&current_drone_angle_values_3, (float *)vector_239.m128_u64[0]);
                    if (dot_product_8 >= 0.0)
                        break;
                    value_51 = current_drone_hud_distance_value_4.m128_u64[0];
                    value_54 = vector_240.m128_u64[0];
                    if (dot_product_8 < -0.5 ||
                        (float)((float)((float)(amount_156 * amount_156) +
                                        (float)((float)(*(float *)&current_drone_angle_values_3 * *(float *)&current_drone_angle_values_3) +
                                                (float)(*((float *)&current_drone_angle_values_3 + 1) *
                                                        *((float *)&current_drone_angle_values_3 + 1)))) -
                                (float)(dot_product_8 * dot_product_8)) >
                            (float)(*(float *)(vector_240.m128_u64[0] + 24) * *(float *)(vector_240.m128_u64[0] + 24))) {
                        goto LABEL_293;
                    }
                    wide_9 = *(uint32 *)(vector_240.m128_u64[0] + 20);
                    vector_236.m128_f32[0] = dot_product_8;
                    current_drone_position_xy_2.m128_i32[0] = wide_9;
                    cross_product_drone(&value_99, &drone_motor_state, &current_drone_angle_values_4);
                    amount_101 = *(float *)&value_99;
                    amount_102 = *((float *)&value_99 + 1);
                    amount_103 = amount_152;
                    for (mm = -3; mm; ++mm)
                        *((float *)&value_99 + mm) = (float)(amount_103 * *((float *)&fpv_drone_data + mm + 19)) +
                                                     (float)((float)(amount_102 * *((float *)&fpv_drone_data + mm + 16)) +
                                                             (float)((float)(amount_101 * *((float *)&fpv_drone_data + mm + 13)) +
                                                                     *((float *)&fpv_drone_data + mm + 10)));
                    vector_167 = (Vec128)current_drone_position_xy_2.m128_u32[0];
                    current_drone_position_xy_2.m128_i32[0] = value_55;
                    pointer_7 = (float *)vector_239.m128_u64[0];
                    LOW8(amount_158) = vector_167.m128_f32[0] > 0.69999999;
                    vector_167.m128_f32[0] = dot_product_18378e(&dot_product_12, (float *)vector_239.m128_u64[0]);
                    vector_233 = vector_167;
                    buffer_5[0] = dot_product_18378e(pointer_7, (float *)&drone_forward_vector);
                    vector_167.m128_f32[0] = dot_product_18378e(pointer_7, (float *)&drone_angle_values);
                    pointer_8 = pointer_7;
                    value_55 = current_drone_position_xy_2.m128_i32[0];
                    buffer_5[1] = vector_167.m128_i32[0];
                    buffer_5[2] = dot_product_18378e(pointer_8, (float *)&drone_orientation + 1);
                    if (vector_233.m128_f32[0] < 0.0) {
                        cross_product_drone(buffer_7, &current_drone_angle_values_4, buffer_5);
                        vector_170 = vector_233;
                        amount_104 = *(float *)buffer_7;
                        amount_105 = *(float *)&buffer_7[1];
                        amount_106 = *(float *)&buffer_7[2];
                        value_57 = vector_233.m128_i32[0] ^ vector_235.m128_i32[0];
                        amount_107 = *(float *)(current_drone_hud_distance_value_4.m128_u64[0] + 72);
                        amount_108 = *(float *)(current_drone_hud_distance_value_4.m128_u64[0] + 76);
                        amount_109 = *(float *)(current_drone_hud_distance_value_4.m128_u64[0] + 80);
                        amount_110 = *(float *)(current_drone_hud_distance_value_4.m128_u64[0] + 84);
                        for (nn = 0; nn != 3; ++nn)
                            buffer_6[nn] = (float)(*(float *)&value_57 * *(float *)&text_3[4 * nn]) + *(&dot_product_12 + nn);
                        amount_111 = (float)((float)(amount_105 * amount_105) * amount_109) +
                                     (float)((float)((float)(amount_104 * amount_104) * amount_108) + (float)(1.0 / amount_107));
                        amount_112 = amount_106 * amount_106;
                        vector_171.m128_i32[0] = -1082130432;
                        vector_171.m128_i32[1] = -1082130432;
                        vector_171.m128_i32[2] = -1082130432;
                        vector_171.m128_i32[3] = -1082130432;
                        vector_172.m128_i32[0] = -1080452710;
                        vector_172.m128_i32[1] = -1080452710;
                        vector_172.m128_i32[2] = -1080452710;
                        vector_172.m128_i32[3] = -1080452710;
                        dot_product_14 = (float)(amount_112 * amount_110) + amount_111;
                        vector_167.m128_u64[1] = vector_170.m128_u64[1];
                        vector_233.m128_f32[0] =
                            (float)(vector_170.m128_f32[0] *
                                    v_blendvps(vector_171, vector_172, v_cmpltss(vector_170, (Vec128)0xBE99999A)).m128_f32[0]) /
                            dot_product_14;
                        *(double *)vector_167.m128_u64 = normalize_drone_vector(buffer_6);
                        vector_167.m128_f32[0] = vector_167.m128_f32[0] / dot_product_14;
                        amount_113 = vector_233.m128_f32[0];
                        value_58 = current_drone_hud_distance_value_4.m128_u64[0];
                        value_59 = 0;
                        vector_173 = (Vec128)vector_233.m128_u32[0];
                        vector_173.m128_i32[0] = minf(vector_233.m128_f32[0] * 0.55000001, vector_167.m128_f32[0]);
                        vector_167.m128_i32[0] = v_andnps(v_cmpltss(vector_167, (Vec128)0), vector_173).m128_u32[0];
                        while (value_59 != 3) {
                            amount_114 = (float)(amount_113 * *(float *)&text_3[4 * value_59]) -
                                         (float)(vector_167.m128_f32[0] * buffer_6[value_59]);
                            buffer_6[value_59] = amount_114;
                            *((float *)&fpv_drone_data + value_59 + 7) =
                                (float)(amount_114 / AT(float, value_58, 72)) + *((float *)&fpv_drone_data + value_59 + 7);
                            ++value_59;
                        }
                        for (i1 = 0; i1 != 3; ++i1) {
                            buffer_1[i1] = dot_product_18378e(buffer_6, current_drone_forward_vector);
                            current_drone_forward_vector += 3;
                        }
                        cross_product_drone(buffer_7, &current_drone_angle_values_4, buffer_1);
                        value_60 = current_drone_hud_distance_value_4.m128_u64[0];
                        value_55 = current_drone_position_xy_2.m128_i32[0];
                        value_61 = 0;
                        current_drone_forward_vector = (float *)&drone_forward_vector;
                        while (value_61 != 3) {
                            *((float *)&fpv_drone_data + value_61 + 19) =
                                (float)(*(float *)&buffer_7[value_61] * *(float *)(value_60 + 4 * value_61 + 76)) +
                                *((float *)&fpv_drone_data + value_61 + 19);
                            ++value_61;
                        }
                    }
                    value_51 = current_drone_hud_distance_value_4.m128_u64[0];
                    vector_234.m128_i32[0] += LOW8(amount_158);
                    value_54 = vector_240.m128_u64[0];
                    vector_168 = (Vec128)vector_236.m128_u32[0];
                    vector_168.m128_i32[0] = minf(vector_236.m128_f32[0], vector_241.m128_f32[0]);
                LABEL_308:
                    ++value_55;
                }
                value_51 = current_drone_hud_distance_value_4.m128_u64[0];
                value_54 = vector_240.m128_u64[0];
            LABEL_293:
                vector_168 = (Vec128)vector_241.m128_u32[0];
                goto LABEL_308;
            }
        }
        break;
    }
    if (*(float *)&drone_peak_impact_value > 9.0 && BYTE4(drone_status_block)) {
        BYTE4(drone_status_block) = 0;
        HIGH8(drone_status_block) = 1;
        int_2d8640 = 0;
    }
    if (vector_238.m128_f32[0] > 0.0 && int_2cb4c4 && !int_2d8640) {
        current_fpv_drone_data_2 = fpv_drone_data;
        value_67 = AT(uint32, fpv_drone_data, 32);
        amount_158 = vector_231.m128_f32[0];
        current_drone_mode_index = drone_mode_index;
        vector_233.m128_i32[0] = drone_hud_distance_value;
        current_drone_position_z_6 = (Vec128)(uint32)drone_position_z;
        current_drone_position_z_9 = (Vec128)(uint32)drone_position_z;
        current_drone_position_z_6.m128_f32[0] = dot_product_18378e((float *)&drone_velocity_xy, (float *)&drone_velocity_xy);
        current_drone_position_z_7 = current_drone_position_z_6;
        value_68 = 0;
        current_drone_hud_distance_value_4.m128_i32[0] = HIGH32(drone_velocity_xy);
        vector_241.m128_i32[0] = drone_velocity_xy;
        *(float *)&drone_flight_clock = vector_238.m128_f32[0] + *(float *)&drone_flight_clock;
        vector_174 = (Vec128)(uint32)int_2d8850;
        vector_174.m128_f32[0] = *(float *)&int_2d8850 - vector_238.m128_f32[0];
        vector_175 = (Vec128)0x3F800000u;
        vector_175.m128_i32[0] = minf(1.0, *(float *)&int_2d8850 - vector_238.m128_f32[0]);
        int_2d8850 = v_andnps(v_cmpltss(vector_174, (Vec128)0), vector_175).m128_u32[0];
        *(float *)&int_2d8854 = vector_238.m128_f32[0] + *(float *)&int_2d8854;
        while (value_68 != 9) {
            vector_176 = (Vec128) * ((uint32 *)&fpv_drone_data + value_68 + 436);
            vector_177 = (Vec128)0x41100000u;
            vector_176.m128_f32[0] = vector_176.m128_f32[0] - vector_238.m128_f32[0];
            vector_177.m128_i32[0] = minf(9.0, vector_176.m128_f32[0]);
            *((uint32 *)&fpv_drone_data + value_68++ + 436) = v_andnps(v_cmpltss(vector_176, (Vec128)0LL), vector_177).m128_u32[0];
        }
        current_drone_trick_count = drone_trick_count;
        if (drone_trick_count) {
            if (!drone_byte_2d8858) {
                *(float *)&drone_combo_time_left = *(float *)&drone_combo_time_left - vector_238.m128_f32[0];
                if (*(float *)&drone_combo_time_left <= 0.0) {
                    vector_240.m128_i32[0] = current_drone_position_z_6.m128_i32[0];
                    finish_trick_combo(2);
                    current_drone_position_z_7 = (Vec128)vector_240.m128_u32[0];
                    current_drone_trick_count = drone_trick_count;
                }
            }
        }
        if (!current_drone_trick_count && drone_combo_state >= 2) {
            *(float *)&drone_combo_message_time = *(float *)&drone_combo_message_time - vector_238.m128_f32[0];
            if (*(float *)&drone_combo_message_time <= 0.0)
                drone_combo_state = 0;
        }
        LOW8(pointer_9) = drone_byte_2d8859;
        if (HIGH8(drone_status_block) || !BYTE4(drone_status_block) || BYTE6(drone_status_block)) {
            if (drone_byte_2d8859) {
                finish_trick_combo(3 - (HIGH8(drone_status_block) == 0));
                drone_byte_2d8859 = 0;
            }
            drone_byte_2d8858 = 0;
            drone_int_2d86d4 = 0;
            drone_int_2d86a0 = 0;
            drone_int_2d8698 = 0;
            drone_long_2d86b0 = 0;
            *((uint64 *)&drone_block_2d8688 + 1) = 0;
            goto LABEL_366;
        }
        amount_116 = sqrtf(current_drone_position_z_7.m128_f32[0]);
        current_drone_position_z_8 = current_drone_position_z_7;
        current_drone_position_z_8.m128_f32[0] = amount_116;
        if (!drone_byte_2d8859) {
            LOW32(value_69) = 1091567616;
            drone_byte_2d8859 = 1;
            HIGH32(value_69) = current_drone_position_z_9.m128_i32[0];
            drone_long_2d86a8 = value_69;
        }
        vector_178 = (Vec128) * ((uint32 *)text_10 + 145);
        if ((v_cmpltss(vector_178, (Vec128)0x3FC00000u).m128_u8[0] & v_cmpltss((Vec128)0x41200000u, current_drone_position_z_8).m128_u8[0] &
             1) != 0)
            amount_117 = vector_238.m128_f32[0] + *((float *)&drone_long_2d86b0 + 1);
        else
            amount_117 = 0.0;
        value_70 = value_67 + current_fpv_drone_data_2;
        *((float *)&drone_long_2d86b0 + 1) = amount_117;
        current_drone_position_xy_2.m128_f32[0] = amount_116;
        if (amount_117 >= 0.30000001) {
            if (!drone_byte_2d8858) {
                drone_byte_2d8858 = 1;
                ((int64 * (*)()) record_drone_trick)(value_70, 8, pointer_9, *(double *)vector_178.m128_u64,
                                                     *(double *)current_drone_position_z_8.m128_u64);
                current_drone_trick_count = drone_trick_count;
                current_drone_position_z_8.m128_u64[0] = current_drone_position_xy_2.m128_u32[0];
                *((uint32 *)&fpv_drone_data + 3 * drone_trick_count + 443) = 0;
            }
            current_drone_trick_count_2 = current_drone_trick_count;
            value_71 = current_drone_trick_count + 1;
            text_6 = (char *)&fpv_drone_data + 12 * current_drone_trick_count_2 + 1784;
            while ((int)--value_71 > 0) {
                value_65 = *(text_6 - 16) == 8;
                pointer_9 = (float *)(text_6 - 12);
                text_6 -= 12;
                if (value_65) {
                    *pointer_9 = (float)(vector_238.m128_f32[0] * 50.0) + *pointer_9;
                    break;
                }
            }
            drone_combo_time_left = 1077936128;
        } else {
            drone_byte_2d8858 = 0;
        }
        if (*((uint32 *)text_10 + 147) && current_drone_position_z_8.m128_f32[0] > 5.0 && *(float *)&drone_int_2d86f8 == 0.0) {
            ((int64 * (*)()) record_drone_trick)(value_70, 9, pointer_9, AS_DOUBLE((uint64) * ((uint32 *)text_10 + 145)),
                                                 *(double *)current_drone_position_z_8.m128_u64);
            drone_int_2d86f8 = 0x40000000;
        }
        drone_int_2d86b8 = v_cmpltss((Vec128)vector_233.m128_u32[0], (Vec128)0x3F800000u).m128_u32[0] &
                           AS_UINT32(vector_238.m128_f32[0] + *(float *)&drone_int_2d86b8);
        if (*(float *)&drone_int_2d86b8 > 0.2)
            goto LABEL_366;
        vector_192.m128_i32[0] = 1113928499;
        vector_192.m128_i32[1] = 1113928499;
        vector_192.m128_i32[2] = 1113928499;
        vector_192.m128_i32[3] = 1113928499;
        dot_product_14 = 57.299999 * ymmword_2D8064.m256_f32[0];
        *(float *)buffer_10 = 57.299999 * ymmword_2D8064.m256_f32[0];
        vector_235.m128_f32[0] = (float)current_drone_mode_index / 57.299999;
        vector_193 = v_mulps((Vec128) * (uint64 *)&ymmword_2D8064.m256_f32[1], vector_192);
        vector_195.m128_i32[0] = vector_193.m128_i32[1];
        *(uint64 *)((char *)vector_195.m128_u64 + 4) = JOIN64(vector_193.m128_u32[3], vector_193.m128_u32[1]);
        vector_195.m128_i32[3] = vector_193.m128_i32[3];
        vector_194 = vector_195;
        *(uint64 *)&buffer_10[4] = vector_193.m128_u64[0];
        vector_234 = vector_193;
        vector_240 = vector_195;
        vector_194.m128_i32[0] =
            sqrtf((float)(vector_193.m128_f32[0] * vector_193.m128_f32[0]) + (float)(vector_240.m128_f32[0] * vector_240.m128_f32[0]));
        vector_196 = (Vec128)0x3FC90FDBu;
        vector_196.m128_f32[0] = 1.5707964 - vector_235.m128_f32[0];
        vector_237 = vector_194;
        vector_239.m128_i32[0] = sine_approximation(AS(vec_f4, vector_196));
        sine_approximation_2 = sine_approximation(AS(vec_f4, (Vec128)vector_235.m128_u32[0]));
        if (current_drone_mode_index > 0 && vector_237.m128_f32[0] > 60.0) {
            vector_197.m128_i32[0] = -1082130432;
            vector_197.m128_i32[1] = -1082130432;
            vector_197.m128_i32[2] = -1082130432;
            vector_197.m128_i32[3] = -1082130432;
            vector_235.m128_f32[0] = sine_approximation_2;
            vector_198.m128_i32[0] = 1065353216;
            vector_198.m128_i32[1] = 1065353216;
            vector_198.m128_i32[2] = 1065353216;
            vector_198.m128_i32[3] = 1065353216;
            vector_236 = v_blendvps(vector_198, vector_197, v_cmpltss(vector_234, (Vec128)0));
            absolute_value_drone_7 = absolute_value_drone(vector_234.m128_f32[0]);
            if ((float)(vector_236.m128_f32[0] * vector_240.m128_f32[0]) > (float)(absolute_value_drone_7 * -0.176) &&
                (float)((float)(absolute_value_drone_7 * (float)((float)(vector_239.m128_f32[0] * 0.176) + vector_235.m128_f32[0])) +
                        (float)(vector_237.m128_f32[0] * 0.17)) >
                    (float)((float)(vector_236.m128_f32[0] * vector_240.m128_f32[0]) * vector_239.m128_f32[0])) {
                vector_199 = vector_236;
                vector_199.m128_f32[0] = vector_236.m128_f32[0] * vector_237.m128_f32[0];
                sine_approximation_2 = vector_235.m128_f32[0];
                vector_234 = vector_199;
                vector_200 = AS(Vec128, 0u);
                vector_200.m128_f32[0] = vector_236.m128_f32[0] * vector_237.m128_f32[0];
                *(uint64 *)&buffer_10[4] = vector_200.m128_u64[0];
                vector_240 = AS(Vec128, 0u);
                goto LABEL_397;
            }
            vector_232.m128_f32[0] = vector_236.m128_f32[0] * vector_240.m128_f32[0];
            vector_236.m128_f32[0] = absolute_value_drone_7;
            absolute_value_drone_8 = absolute_value_drone(vector_240.m128_f32[0]);
            vector_201 = vector_237;
            sine_approximation_2 = vector_235.m128_f32[0];
            if ((float)(absolute_value_drone_8 * 0.176) > vector_236.m128_f32[0]) {
            LABEL_395:
                LOW32(wide_13) = 0x80000000;
                DWORD1(wide_13) = 0x80000000;
                DWORD2(wide_13) = 0x80000000;
                HIGH32(wide_13) = 0x80000000;
                vector_234 = AS(Vec128, 0u);
                vector_202 = v_blendvps(vector_201, (Vec128)(*(uint128 *)&vector_201 ^ wide_13), v_cmpltss(vector_240, (Vec128)0));
                vector_200.m128_i32[1] = vector_202.m128_i32[0];
                vector_200.m128_i32[0] = 0;
                vector_200.m128_i32[2] = 0;
                vector_200.m128_i32[3] = 0;
                vector_240 = vector_202;
                *(uint64 *)&buffer_10[4] = vector_200.m128_u64[0];
                goto LABEL_397;
            }
            if (vector_232.m128_f32[0] < 0.0) {
                vector_236.m128_f32[0] = vector_236.m128_f32[0] * vector_239.m128_f32[0];
                absolute_value_drone_9 = absolute_value_drone(vector_232.m128_f32[0]);
                sine_approximation_2 = vector_235.m128_f32[0];
                vector_201 = vector_237;
                vector_200 = vector_234;
                if ((float)((float)(vector_235.m128_f32[0] + 0.176) * absolute_value_drone_9) <= vector_236.m128_f32[0])
                    goto LABEL_397;
                goto LABEL_395;
            }
        }
        vector_200 = vector_234;
    LABEL_397:
        vector_235 = vector_200;
        LOW8(current_drone_mode_index) = 1;
        vector_236.m128_i32[0] = HIGH32(drone_orientation);
        amount_128 = maxf(sqrtf((float)(*((float *)&drone_orientation + 3) * *((float *)&drone_orientation + 3)) +
                                (float)(*(float *)&drone_int_2d8048 * *(float *)&drone_int_2d8048)),
                          0.15000001);
        if (*((float *)&drone_orientation + 3) <= 0.44999999) {
            current_drone_mode_index = v_cmpltss((Vec128)0x3E851EB8u, (Vec128)vector_236.m128_u32[0]).m128_u32[0] &
                                       v_cmpltss((Vec128)0x3F333333u, (Vec128)HIGH32(drone_orientation)).m128_u32[0];
            LOW8(current_drone_mode_index) = (*(float *)&drone_orientation < 0.0) & current_drone_mode_index;
        }
        *(float *)&value_100 = *((float *)&drone_orientation + 3) / amount_128;
        vector_232.m128_f32[0] = *(float *)&drone_orientation * sine_approximation_2;
        *(float *)&text_9 = (float)(*(float *)&drone_angle_values * *(float *)&drone_velocity_xy) +
                            (float)(*((float *)&drone_angle_values + 1) * *((float *)&drone_velocity_xy + 1));
        vector_228.m128_i32[0] = maxf(sqrtf((float)(*(float *)&drone_angle_values * *(float *)&drone_angle_values) +
                                            (float)(*((float *)&drone_angle_values + 1) * *((float *)&drone_angle_values + 1))),
                                      0.1);
        vector_230.m128_i32[0] = dot_product_18378e((float *)&drone_velocity_xy, (float *)&drone_angle_values);
        if ((uint8)current_drone_mode_index) {
            vector_203 = vector_237;
            vector_204 = vector_238;
            vector_204.m128_f32[0] = vector_238.m128_f32[0] + *(float *)&drone_int_2d866c;
            vector_203.m128_i32[0] =
                sqrtf((float)(dot_product_14 * dot_product_14) + (float)(vector_203.m128_f32[0] * vector_203.m128_f32[0]));
            wide_14 = *(uint128 *)&PUT_DOWN(v_cmpltss(vector_203, (Vec128)0x42960000u)) & *(uint128 *)&vector_204;
        } else {
            LOW32(wide_14) = 0;
        }
        drone_int_2d866c = wide_14;
        amount_129 = (float)(vector_239.m128_f32[0] * vector_236.m128_f32[0]) - vector_232.m128_f32[0];
        vector_205 = (Vec128)(uint32)text_9;
        vector_205.m128_f32[0] = *(float *)&text_9 / vector_228.m128_f32[0];
        vector_232 = vector_205;
        if (*(float *)&wide_14 > 0.34999999) {
            vector_239.m128_f32[0] = amount_129;
            reset_motor_state(current_drone_position_z_9.m128_f32[0]);
            amount_129 = vector_239.m128_f32[0];
        }
        amount_130 = maxf(vector_236.m128_f32[0], amount_129);
        vector_206.m128_i32[0] = vector_238.m128_i32[0];
        vector_206.m128_i32[1] = vector_238.m128_i32[0];
        vector_206.m128_i32[2] = vector_238.m128_i32[0];
        vector_206.m128_i32[3] = vector_238.m128_i32[0];
        vector_239.m128_f32[0] = amount_130;
        *(float *)&long_2d8660 = (float)(vector_238.m128_f32[0] * dot_product_14) + *(float *)&long_2d8660;
        vector_207 = v_fmadd132ps(vector_206, (Vec128) * (uint64 *)((char *)&long_2d8660 + 4), vector_235);
        *(int64 *)((char *)&long_2d8660 + 4) = vector_207.m128_u64[0];
        vector_237 = vector_207;
        *(float *)&drone_int_2d8684 =
            AS_FLOAT(v_cmpltss((Vec128)(uint32)value_100, (Vec128)0xBECCCCCD).m128_u32[0] & vector_238.m128_i32[0]) +
            *(float *)&drone_int_2d8684;
        vector_208.m128_f32[0] = absolute_value_drone(*(float *)&long_2d8660);
        vector_208.m128_i32[1] = vector_208.m128_i32[0];
        vector_208.m128_i32[2] = vector_208.m128_i32[0];
        vector_208.m128_i32[3] = vector_208.m128_i32[0];
        vector_209 = (Vec128)drone_block_2d8688;
        vector_209.m128_f32[1] = (float)(vector_238.m128_f32[0] * vector_240.m128_f32[0]) + *((float *)&drone_block_2d8688 + 1);
        vector_208.m128_u64[0] =
            v_blendvps(vector_209, v_blendps((Vec128)0, vector_232, 1), v_cmpltps(vector_208, (Vec128)drone_block_240e40)).m128_u64[0];
        vector_209.m128_i32[0] = current_drone_position_z_9.m128_i32[0];
        vector_209.m128_i32[1] = current_drone_position_z_9.m128_i32[0];
        vector_209.m128_i32[2] = current_drone_position_z_9.m128_i32[0];
        vector_209.m128_i32[3] = current_drone_position_z_9.m128_i32[0];
        *(uint64 *)&drone_block_2d8688 = vector_208.m128_u64[0];
        vector_210 = (Vec128)(uint64)drone_long_2d8678;
        vector_210.m128_i32[0] = current_drone_position_z_9.m128_i32[0];
        drone_long_2d8678 = v_blendvps((Vec128)(uint64)drone_long_2d8678, vector_209,
                                       v_cmpltps(vector_210, v_blendps((Vec128)(uint64)drone_long_2d8678, vector_209, 2)))
                                .m128_u64[0];
        if (vector_236.m128_f32[0] < -0.40000001) {
            amount_131 = *(float *)&drone_int_2d8670;
            if (*(float *)&drone_int_2d8670 == 0.0) {
                drone_int_2d8674 = current_drone_position_z_9.m128_i32[0];
                amount_132 = vector_237.m128_f32[0];
                vector_237.m128_i32[0] = drone_int_2d8670;
                absolute_value_drone_10 = absolute_value_drone(amount_132);
                amount_131 = vector_237.m128_f32[0];
                drone_int_2d8680 = LOW32(absolute_value_drone_10);
            }
            *(float *)&drone_int_2d8670 = amount_131 + vector_238.m128_f32[0];
        }
        amount_133 = current_drone_hud_distance_value_4.m128_f32[0] * current_drone_hud_distance_value_4.m128_f32[0];
        if (vector_239.m128_f32[0] > 0.69999999 &&
            (current_drone_hud_distance_value_4.m128_f32[0] =
                 current_drone_hud_distance_value_4.m128_f32[0] * current_drone_hud_distance_value_4.m128_f32[0],
             absolute_value_drone_11 = absolute_value_drone(vector_240.m128_f32[0]),
             amount_133 = current_drone_hud_distance_value_4.m128_f32[0], absolute_value_drone_11 >= 180.0)) {
            vector_211 = vector_240;
            vector_212 = vector_240;
            vector_212.m128_f32[0] = vector_240.m128_f32[0] * *(float *)&drone_int_2d8698;
            vector_211.m128_f32[0] = (float)(vector_240.m128_f32[0] * vector_238.m128_f32[0]) + *(float *)&drone_int_2d8698;
            value_74 = v_andnps(v_cmpltss(vector_212, (Vec128)0), vector_211).m128_u32[0];
            drone_int_2d8698 = value_74;
            drone_int_2d869c = 0;
        } else {
            *(float *)&drone_int_2d869c = vector_238.m128_f32[0] + *(float *)&drone_int_2d869c;
            if (*(float *)&drone_int_2d869c >= 0.1) {
                drone_int_2d8698 = 0;
                value_74 = 0;
            } else {
                value_74 = drone_int_2d8698;
            }
        }
        vector_235.m128_i32[0] = current_drone_mode_index;
        vector_241.m128_f32[0] = (float)(vector_241.m128_f32[0] * vector_241.m128_f32[0]) + amount_133;
        if (absolute_value_drone(*(float *)&value_74) >= 300.0 && *(float *)&drone_int_2d86f0 == 0.0) {
            ((int64 * (*)()) record_drone_trick)(value_70, 10, value_75, AS_DOUBLE((uint64) * ((uint32 *)text_10 + 145)),
                                                 AS_DOUBLE((uint64)current_drone_position_xy_2.m128_u32[0]));
            drone_int_2d86f0 = 1059481190;
            vector_213.m128_i32[0] = 1135869952;
            vector_213.m128_i32[1] = 1135869952;
            vector_213.m128_i32[2] = 1135869952;
            vector_213.m128_i32[3] = 1135869952;
            vector_214.m128_i32[0] = -1011613696;
            vector_214.m128_i32[1] = -1011613696;
            vector_214.m128_i32[2] = -1011613696;
            vector_214.m128_i32[3] = -1011613696;
            *(float *)&drone_int_2d8698 =
                *(float *)&drone_int_2d8698 -
                v_blendvps(vector_214, vector_213, v_cmpltss((Vec128)0, (Vec128)(uint32)drone_int_2d8698)).m128_f32[0];
            drone_int_2d8668 = 0;
        }
        value_76 = value_70;
        pointer_10 = (float *)&drone_block_2d86bc + 2;
        value_77 = 0;
        LOW32(value_100) = sqrtf(vector_241.m128_f32[0]);
        vector_237.m128_f32[0] = vector_238.m128_f32[0] * 250.0;
        while (value_77 != 2) {
            amount_134 = (float)(vector_238.m128_f32[0] * *(float *)&buffer_10[4 * value_77]) + *(pointer_10 - 2);
            vector_240.m128_f32[0] = vector_238.m128_f32[0] * *(float *)&buffer_10[4 * (value_77 ^ 1)];
            current_drone_hud_distance_value_4.m128_f32[0] = amount_134;
            *(pointer_10 - 2) = amount_134;
            vector_239.m128_i32[0] = absolute_value_drone(amount_134);
            vector_241.m128_f32[0] = *(pointer_10 - 1);
            absolute_value_drone_12 = absolute_value_drone(vector_241.m128_f32[0]);
            value_78 = current_drone_hud_distance_value_4.m128_i32[0];
            if (vector_239.m128_f32[0] > absolute_value_drone_12 ||
                (float)(current_drone_hud_distance_value_4.m128_f32[0] * vector_241.m128_f32[0]) < 0.0) {
                *(pointer_10 - 1) = current_drone_hud_distance_value_4.m128_f32[0];
                *pointer_10 = 0.0;
                value_79 = 1;
                vector_241.m128_i32[0] = value_78;
            } else {
                amount_135 = vector_238.m128_f32[0] + *pointer_10;
                *pointer_10 = amount_135;
                value_79 = amount_135 <= 1.2;
            }
            absolute_value_drone_4 = absolute_value_drone(vector_240.m128_f32[0]) <= vector_237.m128_f32[0];
            amount_136 = vector_241.m128_f32[0];
            if (!absolute_value_drone_4) {
                *((uint64 *)pointer_10 - 1) = 0;
                amount_136 = 0.0;
                current_drone_hud_distance_value_4.m128_i32[0] = 0;
            }
            vector_241.m128_f32[0] = amount_136;
            absolute_value_drone_13 = absolute_value_drone(amount_136);
            if (absolute_value_drone_13 >= 150.0 && absolute_value_drone_13 < 330.0 &&
                absolute_value_drone(vector_241.m128_f32[0] - current_drone_hud_distance_value_4.m128_f32[0]) >= 140.0 &&
                (vector_235.m128_i8[0] & value_79) == 1 && *(float *)&drone_int_2d86fc == 0.0) {
                ((int64 * (*)()) record_drone_trick)(value_76, 11, value_75, AS_DOUBLE((uint64) * ((uint32 *)text_10 + 145)),
                                                     AS_DOUBLE((uint64)current_drone_position_xy_2.m128_u32[0]));
                drone_int_2d86fc = 1067030938;
                drone_long_2d86e8 = 0x3F0000003F000000LL;
                reset_motor_state(current_drone_position_z_9.m128_f32[0]);
            }
            ++value_77;
            pointer_10 += 3;
        }
        if (*(float *)&drone_int_2d86d4 == 0.0) {
            value_80 = 0;
            current_drone_hud_distance_value_4.m128_i32[0] = HIGH32(drone_orientation);
            while (value_80 != 2) {
                vector_241.m128_i32[0] = *(uint32 *)&buffer_10[4 * value_80];
                if (absolute_value_drone(vector_241.m128_f32[0]) > 420.0 && current_drone_hud_distance_value_4.m128_f32[0] > 0.69999999) {
                    vector_215.m128_i32[0] = 1065353216;
                    vector_215.m128_i32[1] = 1065353216;
                    vector_215.m128_i32[2] = 1065353216;
                    vector_215.m128_i32[3] = 1065353216;
                    vector_216.m128_i32[0] = -1082130432;
                    vector_216.m128_i32[1] = -1082130432;
                    vector_216.m128_i32[2] = -1082130432;
                    vector_216.m128_i32[3] = -1082130432;
                    *(float *)&drone_int_2d86d4 = (float)(int)value_80 + 1.0;
                    drone_int_2d86d8 = v_blendvps(vector_215, vector_216, v_cmpltss((Vec128)vector_241.m128_u32[0], (Vec128)0)).m128_u32[0];
                    drone_int_2d86e4 = 0;
                    drone_long_2d86dc = 0;
                }
                ++value_80;
            }
        LABEL_447:
            vector_217 = (Vec128)current_drone_position_xy_2.m128_u32[0];
            if (vector_233.m128_f32[0] < 1.5 || current_drone_position_xy_2.m128_f32[0] < 8.0 ||
                *((float *)&drone_orientation + 3) >= 0.64999998 || *((float *)&drone_orientation + 3) <= -0.2 ||
                *((float *)text_10 + 146) >= 2.2) {
                *(float *)&drone_int_2d86a4 = vector_238.m128_f32[0] + *(float *)&drone_int_2d86a4;
                if (*(float *)&drone_int_2d86a4 >= 0.1)
                    drone_int_2d86a0 = 0;
            } else {
                *(float *)&drone_int_2d86a0 = vector_238.m128_f32[0] + *(float *)&drone_int_2d86a0;
                drone_int_2d86a4 = 0;
                if (*(float *)&drone_int_2d86a0 >= 0.55000001 &&
                    (float)(*(float *)&drone_int_2d86a0 - vector_238.m128_f32[0]) < 0.55000001 && *(float *)&drone_int_2d8708 == 0.0) {
                    ((int64 * (*)()) record_drone_trick)(value_76, 15, value_75, AS_DOUBLE((uint64) * ((uint32 *)text_10 + 145)),
                                                         AS_DOUBLE((uint64)current_drone_position_xy_2.m128_u32[0]));
                    vector_217 = (Vec128)current_drone_position_xy_2.m128_u32[0];
                    drone_int_2d8708 = 1068708659;
                }
            }
            if (vector_217.m128_f32[0] >= 10.0) {
                HIGH32(drone_long_2d86a8) = current_drone_position_z_9.m128_i32[0];
                amount_141 = 0.0;
            } else {
                amount_141 = vector_238.m128_f32[0] + *(float *)&drone_long_2d86a8;
            }
            *(float *)&drone_long_2d86a8 = amount_141;
            if (amount_158 >= 0.25 || vector_217.m128_f32[0] >= 3.0 || amount_141 > 2.5) {
                current_drone_velocity_z = (Vec128)(uint32)drone_velocity_z;
            } else {
                current_drone_velocity_z = (Vec128)(uint32)drone_velocity_z;
                if ((float)(current_drone_position_z_9.m128_f32[0] - *((float *)&drone_long_2d86a8 + 1)) >= 2.0) {
                    amount_142 = vector_238.m128_f32[0] + *(float *)&drone_long_2d86b0;
                    goto LABEL_474;
                }
            }
            amount_143 = *(float *)&drone_long_2d86b0;
            if (*(float *)&drone_long_2d86b0 <= 0.0) {
            LABEL_475:
                if (vector_233.m128_f32[0] > 3.0 && current_drone_velocity_z.m128_f32[0] < -15.0) {
                    *((float *)&drone_block_2d8688 + 2) = vector_238.m128_f32[0] + *((float *)&drone_block_2d8688 + 2);
                    *((float *)&drone_block_2d8688 + 3) =
                        AS_FLOAT(v_cmpltss((Vec128) * ((uint32 *)text_10 + 146), (Vec128)0x40C00000u).m128_u32[0] &
                                 vector_238.m128_i32[0]) +
                        *((float *)&drone_block_2d8688 + 3);
                    goto LABEL_488;
                }
                if (vector_236.m128_f32[0] > 0.44999999 && current_drone_velocity_z.m128_f32[0] > -4.0 &&
                    *((float *)&drone_block_2d8688 + 2) >= 0.89999998 && *(float *)&drone_int_2d86f4 == 0.0) {
                    value_81 = 5;
                    if (*((float *)&drone_block_2d8688 + 3) >= 0.40000001)
                        value_81 = 16;
                    ((int64 * (*)()) record_drone_trick)(value_76, value_81, value_75, AS_DOUBLE((uint64) * ((uint32 *)text_10 + 145)),
                                                         *(double *)vector_217.m128_u64);
                    drone_int_2d86f4 = 1067030938;
                } else if (current_drone_velocity_z.m128_f32[0] <= -8.0 || *((float *)&drone_block_2d8688 + 2) >= 0.89999998) {
                LABEL_488:
                    if (vector_236.m128_f32[0] < -0.40000001 && *(float *)&drone_int_2d86f0 == 0.0 &&
                        absolute_value_drone(*(float *)&drone_int_2d8668) >= 270.0) {
                        ((int64 * (*)()) record_drone_trick)(value_76, 4, value_82, AS_DOUBLE((uint64) * ((uint32 *)text_10 + 145)),
                                                             AS_DOUBLE((uint64)current_drone_position_xy_2.m128_u32[0]));
                        drone_int_2d86f0 = 1059481190;
                        drone_int_2d8668 = 0;
                    }
                    amount_144 = *(float *)&drone_long_2d86e8;
                    if (*(float *)&drone_long_2d86e8 == 0.0 && !((*((float *)&drone_long_2d86e8 + 1) != 0.0) | vector_235.m128_i8[0] ^ 1) &&
                        *(float *)&drone_int_2d8680 >= 70.0) {
                        vector_241.m128_i32[0] = drone_long_2d86e8;
                        absolute_value_drone_14 = absolute_value_drone(*((float *)&long_2d8660 + 1));
                        amount_144 = vector_241.m128_f32[0];
                        if (absolute_value_drone_14 >= 120.0 && absolute_value_drone_14 < 260.0 &&
                            *(float *)&drone_int_2d8670 >= 0.079999998) {
                            absolute_value_drone_15 = absolute_value_drone(*(float *)&long_2d8660);
                            amount_144 = vector_241.m128_f32[0];
                            if (absolute_value_drone_15 >= 110.0 &&
                                (float)(*(float *)&drone_int_2d8674 - current_drone_position_z_9.m128_f32[0]) >= 3.5 &&
                                *(float *)&drone_velocity_z < 4.0) {
                                ((int64 * (*)()) record_drone_trick)(value_76, 3, value_83, AS_DOUBLE((uint64) * ((uint32 *)text_10 + 145)),
                                                                     AS_DOUBLE((uint64)current_drone_position_xy_2.m128_u32[0]));
                                drone_long_2d86e8 = 0x3F3333333F333333LL;
                            LABEL_366:
                                reset_motor_state(current_drone_position_z_9.m128_f32[0]);
                                goto LABEL_367;
                            }
                        }
                    }
                    if (amount_144 != 0.0)
                        goto LABEL_515;
                    if (*(float *)&drone_int_2d8670 < 0.079999998)
                        goto LABEL_515;
                    vector_241.m128_i32[0] = long_2d8660;
                    if (absolute_value_drone(*(float *)&long_2d8660) < 300.0)
                        goto LABEL_515;
                    amount_145 = vector_241.m128_f32[0];
                    if (vector_241.m128_f32[0] >= 0.0 || *(float *)&drone_block_2d8688 <= 2.0 ||
                        (value_85 = 1, vector_232.m128_f32[0] >= -2.0))
                        value_85 = v_cmpltss((Vec128)0LL, (Vec128)vector_241.m128_u32[0]).m128_u8[0] &
                                   v_cmpltss((Vec128)vector_230.m128_u32[0], (Vec128)0xC0000000).m128_u8[0];
                    vector_218 = (Vec128)HIGH32(drone_long_2d8678);
                    vector_218.m128_f32[0] = *((float *)&drone_long_2d8678 + 1) - *(float *)&drone_long_2d8678;
                    value_86 = v_cmpless((Vec128)0x40900000u, vector_218).m128_u8[0] &
                               v_cmpless((Vec128)0x40B00000u, (Vec128)(uint32)value_100).m128_u8[0];
                    if (vector_241.m128_f32[0] >= 0.0) {
                        *(uint64 *)&amount_146 = current_drone_position_xy_2.m128_u32[0];
                        if ((((uint8)value_85 | value_86) & 1) != 0) {
                            value_87 = value_85 & 1 | 6u;
                        LABEL_514:
                            ((int64 * (*)()) record_drone_trick)(value_76, value_87, value_84,
                                                                 AS_DOUBLE((uint64) * ((uint32 *)text_10 + 145)), amount_146);
                            LOW32(drone_long_2d86e8) = 1058642330;
                            vector_219.m128_i32[0] = 1135869952;
                            vector_219.m128_i32[1] = 1135869952;
                            vector_219.m128_i32[2] = 1135869952;
                            vector_219.m128_i32[3] = 1135869952;
                            vector_220.m128_i32[0] = -1011613696;
                            vector_220.m128_i32[1] = -1011613696;
                            vector_220.m128_i32[2] = -1011613696;
                            vector_220.m128_i32[3] = -1011613696;
                            *(float *)&long_2d8660 =
                                *(float *)&long_2d8660 -
                                v_blendvps(vector_220, vector_219, v_cmpltss((Vec128)0, (Vec128)(uint32)long_2d8660)).m128_f32[0];
                            drone_int_2d8670 = 0;
                            HIGH32(drone_long_2d8678) = current_drone_position_z_9.m128_i32[0];
                            LOW32(drone_long_2d8678) = current_drone_position_z_9.m128_i32[0];
                        LABEL_515:
                            if (*((float *)&drone_long_2d86e8 + 1) == 0.0 && *(float *)&drone_int_2d8684 >= 0.029999999 &&
                                absolute_value_drone(*((float *)&long_2d8660 + 1)) >= 305.0) {
                                ((int64 * (*)()) record_drone_trick)(value_76, 0, value_88, AS_DOUBLE((uint64) * ((uint32 *)text_10 + 145)),
                                                                     AS_DOUBLE((uint64)current_drone_position_xy_2.m128_u32[0]));
                                HIGH32(drone_long_2d86e8) = 1057803469;
                                vector_221.m128_i32[0] = 1135869952;
                                vector_221.m128_i32[1] = 1135869952;
                                vector_221.m128_i32[2] = 1135869952;
                                vector_221.m128_i32[3] = 1135869952;
                                vector_222.m128_i32[0] = -1011613696;
                                vector_222.m128_i32[1] = -1011613696;
                                vector_222.m128_i32[2] = -1011613696;
                                vector_222.m128_i32[3] = -1011613696;
                                *((float *)&long_2d8660 + 1) =
                                    *((float *)&long_2d8660 + 1) -
                                    v_blendvps(vector_222, vector_221, v_cmpltss((Vec128)0, (Vec128)HIGH32(long_2d8660))).m128_f32[0];
                                drone_int_2d8684 = 0;
                                drone_int_2d8670 = 0;
                            }
                            goto LABEL_367;
                        }
                    } else {
                        absolute_value_drone_16 = absolute_value_drone(*((float *)&drone_block_2d8688 + 1));
                        amount_145 = vector_241.m128_f32[0];
                        value_87 = 13;
                        *(uint64 *)&amount_146 = current_drone_position_xy_2.m128_u32[0];
                        if (absolute_value_drone_16 < 130.0)
                            value_87 = value_85 & 1 | 6u;
                        if ((absolute_value_drone_16 >= 130.0) | ((uint8)value_85 | value_86) & 1)
                            goto LABEL_514;
                    }
                    value_87 = (uint32)(amount_145 > 0.0) + 1;
                    goto LABEL_514;
                }
                *((uint64 *)&drone_block_2d8688 + 1) = 0;
                goto LABEL_488;
            }
            if (*(float *)&drone_long_2d86b0 >= 0.2 && current_drone_velocity_z.m128_f32[0] < -1.5 && *(float *)&drone_int_2d8700 == 0.0) {
                ((int64 * (*)()) record_drone_trick)(value_76, 14, value_75, AS_DOUBLE((uint64) * ((uint32 *)text_10 + 145)),
                                                     *(double *)vector_217.m128_u64);
                drone_int_2d8700 = 1065353216;
                vector_217 = (Vec128)current_drone_position_xy_2.m128_u32[0];
                current_drone_velocity_z = (Vec128)(uint32)drone_velocity_z;
                amount_143 = *(float *)&drone_long_2d86b0;
            }
            amount_142 = 0.0;
            if (((v_cmpless((Vec128)0x40400000u, vector_217).m128_u8[0] |
                  v_cmpltss(current_drone_velocity_z, (Vec128)0xBFC00000).m128_u8[0]) &
                 1) == 0)
                amount_142 = amount_143;
        LABEL_474:
            *(float *)&drone_long_2d86b0 = amount_142;
            goto LABEL_475;
        }
        amount_137 = vector_238.m128_f32[0] + *(float *)&drone_int_2d86e4;
        amount_138 = *(float *)&buffer_10[4 * (int)*(float *)&drone_int_2d86d4 - 4] * *(float *)&drone_int_2d86d8;
        *(float *)&drone_int_2d86e4 = vector_238.m128_f32[0] + *(float *)&drone_int_2d86e4;
        amount_139 = vector_238.m128_f32[0] * amount_138;
        amount_140 = *((float *)&drone_long_2d86dc + 1);
        if (amount_139 <= 0.0 || *((float *)&drone_long_2d86dc + 1) >= 5.0) {
            if (amount_139 < 0.0) {
                amount_140 = *((float *)&drone_long_2d86dc + 1) - amount_139;
                *((float *)&drone_long_2d86dc + 1) = *((float *)&drone_long_2d86dc + 1) - amount_139;
            }
        } else {
            *(float *)&drone_long_2d86dc = amount_139 + *(float *)&drone_long_2d86dc;
        }
        if (amount_137 <= 0.80000001 && *(float *)&drone_long_2d86dc <= 140.0) {
            vector_241.m128_f32[0] = amount_137;
            if (*(float *)&drone_long_2d86dc < 45.0 || amount_140 <= (float)(*(float *)&drone_long_2d86dc + -25.0) ||
                absolute_value_drone(dot_product_14) >= 120.0 || absolute_value_drone(vector_234.m128_f32[0]) >= 120.0) {
                goto LABEL_447;
            }
            if (*((float *)&drone_orientation + 3) > 0.80000001 && vector_241.m128_f32[0] <= 0.64999998 &&
                *(float *)&drone_int_2d8704 == 0.0) {
                ((int64 * (*)()) record_drone_trick)(value_76, 12, value_75, AS_DOUBLE((uint64) * ((uint32 *)text_10 + 145)),
                                                     AS_DOUBLE((uint64)current_drone_position_xy_2.m128_u32[0]));
                drone_int_2d8704 = 1065353216;
            }
        }
        drone_int_2d86d4 = 0;
        goto LABEL_447;
    }
LABEL_367:
    if (drone_mode_index < -20) {
        vector_179 = (Vec128)0xBEB2B8C2;
    } else {
        vector_179 = (Vec128)0x42AA0000u;
        vector_179.m128_f32[0] = minf(85.0, (float)drone_mode_index) / 57.29578;
    }
    current_drone_hud_distance_value_4.m128_i32[0] = vector_179.m128_i32[0];
    vector_241.m128_i32[0] = sine_approximation(AS(vec_f4, vector_179));
    vector_180 = (Vec128)0x3FC90FDBu;
    vector_180.m128_f32[0] = 1.5707964 - current_drone_hud_distance_value_4.m128_f32[0];
    current_drone_hud_distance_value_4.m128_i32[0] = sine_approximation(AS(vec_f4, vector_180));
    vector_240.m128_i32[0] = LOW32(ymmword_2D80E8.m256_f32[7]);
    absolute_value_drone_6 = absolute_value_drone(ymmword_2D80E8.m256_f32[7]) * vector_240.m128_f32[0];
    vector_181 = vector_238;
    vector_182 = (Vec128)0x3F800000u;
    vector_183 = AS(Vec128, 0u);
    vector_181.m128_f32[0] = vector_238.m128_f32[0] * 10.0;
    vector_182.m128_i32[0] = minf(1.0, vector_238.m128_f32[0] * 10.0);
    vector_184 = v_andnps(v_cmpltss(vector_181, (Vec128)0), vector_182);
    vector_184.m128_f32[0] =
        (float)((float)((float)(absolute_value_drone_6 * 75.0) - *(float *)&drone_int_2d8144) * vector_184.m128_f32[0]) +
        *(float *)&drone_int_2d8144;
    drone_int_2d8144 = vector_184.m128_i32[0];
    if (current_is_drone_hud_alternate_2 >= 2) {
        vector_185.m128_i32[0] = -1029046272;
        vector_185.m128_i32[1] = -1029046272;
        vector_185.m128_i32[2] = -1029046272;
        vector_185.m128_i32[3] = -1029046272;
        vector_184.m128_f32[0] = (float)((float)(vector_238.m128_f32[0] * vector_184.m128_f32[0]) + *(float *)&drone_heading_degrees) +
                                 (float)(drone_mode_index - drone_applied_mode);
        vector_186 = (Vec128)0x42700000u;
        vector_186.m128_i32[0] = minf(60.0, vector_184.m128_f32[0]);
        vector_183 = v_blendvps(vector_186, vector_185, v_cmpltss(vector_184, (Vec128)0xC2AA0000));
    }
    drone_heading_degrees = vector_183.m128_i32[0];
    amount_118 = vector_241.m128_f32[0];
    amount_119 = current_drone_hud_distance_value_4.m128_f32[0];
    drone_applied_mode = drone_mode_index;
    value_72 = current_is_drone_hud_alternate_2 >= 2 && HIGH8(drone_status_block) == 0;
    if (value_72) {
        vector_240 = vector_183;
        vector_187.m128_i32[0] = HIGH32(drone_long_2d812c);
        vector_187.m128_i32[1] = HIGH32(drone_long_2d812c);
        vector_187.m128_i32[2] = (uint128)(uint64)drone_long_2d812c >> 96;
        vector_187.m128_i32[3] = vector_187.m128_i32[2];
        vector_188.m128i_i32[0] =
            v_cmpeqss((Vec128)(uint64)drone_long_2d812c, (Vec128)0).m128_u32[0] & v_cmpeqss(vector_187, (Vec128)0).m128_u32[0];
        vector_188.m128i_i32[1] = vector_188.m128i_i32[0];
        vector_188.m128i_i32[2] = vector_188.m128i_i32[0];
        vector_188.m128i_i32[3] = vector_188.m128i_i32[0];
        current_drone_angle_values_4 =
            v_blendvps((Vec128)(uint64)drone_long_2d812c, (Vec128)(uint64)drone_angle_values, (Vec128)v_pslld(vector_188, 31)).m128_u64[0];
        amount_157 = 0.0;
        normalize_drone_vector_3 = normalize_drone_vector(&current_drone_angle_values_4);
        if (*(float *)&normalize_drone_vector_3 < 0.050000001) {
            current_drone_angle_values_4 = *(uint64 *)((char *)&drone_orientation + 4) ^ 0x8000000080000000LL;
            normalize_drone_vector(&current_drone_angle_values_4);
        }
        current_drone_orientation = (Vec128)(uint32)drone_orientation;
        vector_189.m128_i32[0] = -1077936128;
        vector_189.m128_i32[1] = -1077936128;
        vector_189.m128_i32[2] = -1077936128;
        vector_189.m128_i32[3] = -1077936128;
        current_drone_orientation.m128_f32[0] = (float)(*(float *)&drone_orientation * 0.12) + (float)(vector_240.m128_f32[0] / 57.29578);
        vector_190 = (Vec128)0x3FC00000u;
        vector_190.m128_i32[0] = minf(1.5, current_drone_orientation.m128_f32[0]);
        vector_239 = v_blendvps(vector_190, vector_189, v_cmpltss(current_drone_orientation, (Vec128)0xBFC00000));
        vector_240.m128_i32[0] = sine_approximation(AS(vec_f4, vector_239));
        amount_120 = 1.5707964 - absolute_value_drone(vector_239.m128_f32[0]);
        vector_191 = (Vec128)0x3FC90FDBu;
        vector_191.m128_f32[0] = amount_120;
        vector_239.m128_i32[0] = sine_approximation(AS(vec_f4, vector_191));
        LOW32(value_99) = HIGH32(current_drone_angle_values_4);
        HIGH32(value_99) = current_drone_angle_values_4 ^ 0x80000000;
        amount_152 = *(float *)&drone_int_2d8048 * 0.30000001;
        normalize_drone_vector(&value_99);
        cross_product_drone(&current_drone_angle_values_3, &value_99, &current_drone_angle_values_4);
        amount_121 = vector_239.m128_f32[0];
        amount_122 = vector_240.m128_f32[0];
        amount_118 = vector_241.m128_f32[0];
        amount_119 = current_drone_hud_distance_value_4.m128_f32[0];
        for (i2 = 0; i2 != 3; ++i2) {
            wide_10 = *((uint32 *)&current_drone_angle_values_3 + i2);
            *(uint32 *)&buffer_10[4 * i2] = *((uint32 *)&value_99 + i2);
            amount_123 = *((float *)&current_drone_angle_values_4 + i2);
            buffer_11[i2] = (float)(amount_121 * amount_123) + (float)(amount_122 * *(float *)&wide_10);
            buffer_11[i2 + 3] = (float)(amount_121 * *(float *)&wide_10) - (float)(amount_122 * amount_123);
        }
    }
    value_73 = 0;
    wide_11 = *(uint128 *)&PUT_DOWN(v_cmpltss((Vec128)0, (Vec128)vector_238.m128_u32[0])) & (uint32)drone_boost_timer;
    while (value_73 != 12) {
        text_7 = (char *)&fpv_drone_data + value_73 + 40;
        if (value_72)
            text_7 = &buffer_10[value_73];
        *(uint32 *)((char *)&wide_15 + value_73) = *(uint32 *)text_7;
        if (value_72) {
            amount_124 = buffer_11[value_73 / 4];
            amount_125 = buffer_11[value_73 / 4 + 3];
        } else {
            wide_12 = *(uint32 *)((char *)&fpv_drone_data + value_73 + 64);
            amount_126 = *(float *)((char *)&fpv_drone_data + value_73 + 52);
            amount_124 = (float)(amount_119 * amount_126) + (float)(amount_118 * *(float *)&wide_12);
            amount_125 = (float)(amount_119 * *(float *)&wide_12) - (float)(amount_118 * amount_126);
        }
        amount_127 = *(float *)((char *)&fpv_drone_data + value_73 + 28);
        vector_224.m256_f32[value_73 / 4] = amount_124;
        vector_224.m256_f32[value_73 / 4 + 4] = amount_125;
        *(float *)((char *)&current_drone_angle_values_4 + value_73) =
            (float)(amount_124 * 0.029999999) +
            (float)((float)(*(float *)&wide_11 * amount_127) + *(float *)((char *)&fpv_drone_data + value_73 + 16));
        value_73 += 4LL;
    }
    long_2d815c = *(uint64 *)vector_224.m256_f32;
    return write_camera_transform(pool_object, &wide_15, &current_drone_angle_values_4);
}

// Levels the drone from its heading and zeroes its rates.
int64 reset_drone_attitude(void) {
    double normalize_drone_vector_2;
    uint32 value_1;
    Vec128 vector_1;
    int64 result, current_drone_angle_values;
    uint64 value_2;
    int value_3;

    current_drone_angle_values = drone_angle_values;
    value_3 = 0;
    normalize_drone_vector_2 = normalize_drone_vector(&current_drone_angle_values);
    LOW8(value_1) = *(float *)&normalize_drone_vector_2 < 0.001;
    drone_int_2d8048 = 0;
    vector_1 = (Vec128)value_1;
    result = 0;
    value_2 = v_blendvps((Vec128)(uint64)current_drone_angle_values, (Vec128)block_242250, (Vec128)v_pslld(v_pbroadcastb(vector_1), 31))
                  .m128_u64[0];
    drone_forward_vector = HIGH32(value_2);
    drone_int_2d8044 = value_2 ^ 0x80000000;
    drone_angle_values = value_2;
    drone_orientation = block_2414b0;
    HIGH8(drone_status_block) = 0;
    while (result != 3) {
        *((uint32 *)&fpv_drone_data + result + 7) = 0;
        *((uint32 *)&fpv_drone_data + result + 30) = 0;
        *((uint32 *)&fpv_drone_data + result++ + 19) = 0;
    }
    return result;
}

extern Vec256 ymmword_2D8084;

// Initialises the drone's motor state once.
int64 arm_drone(void) {
    int64 result;

    if (!BYTE4(drone_status_block)) {
        result = drone_physics_parameters;
        if (ymmword_2D8084.m256_f32[1] >= (float)(AT(float, drone_physics_parameters, 164) * 0.85000002))
            ymmword_2D8084.m256_f32[1] = 0.0;
    }
    HIGH8(drone_status_block) = 0;
    drone_peak_impact_value = 0;
    BYTE4(drone_status_block) = 1;
    return result;
}

// Probably: puts the player into or out of a pose when the drone mode changes.
int64 set_drone_pilot_stance(int arg_1) {
    int64 result, value_1, value_2, value_3, value_4, value_5;
    int128 wide_1, wide_2, wide_3;
    Vec256 vector_1, vector_2;
    int128 *pointer_1;
    int128 job_entity[3];

    result = 3212836864LL;
    vector_2 = drone_block_2450e0;
    value_4 = 3212836864LL;
    value_5 = 0;
    if (arg_1 != drone_int_2d8878) {
        result = get_player_ped(job_entity);
        if (result) {
            wide_1 = job_entity[0];
            wide_3 = job_entity[0];
            if (!arg_1) {
                result = call_native_int(NATIVE_IS_PED_USING_ANY_SCENARIO, job_entity, 3, 0, 0, 0);
                if ((result & 1) == 0) {
                LABEL_10:
                    drone_int_2d8878 = arg_1;
                    return result;
                }
                pointer_1 = &wide_2;
                wide_2 = wide_1;
                vector_1 = block_244a20;
                value_3 = 0;
                value_1 = 7;
                value_2 = NATIVE_CLEAR_PED_TASKS_ADVANCED;
            LABEL_9:
                result = call_native_no_result_buffer(value_2, pointer_1, value_1);
                goto LABEL_10;
            }
            result = get_ped_vehicle(job_entity, &wide_2);
            if (!result) {
                result = has_free_task_slots();
                if ((uint32)result) {
                    pointer_1 = &wide_3;
                    value_1 = 8;
                    value_2 = NATIVE_TASK_START_SCENARIO_IN_PLACE_HASH;
                    goto LABEL_9;
                }
            }
        }
    }
    return result;
}

extern Vec256 ymmword_2D8064;
extern Vec256 ymmword_2D80A4;
extern _UNKNOWN data_2d80c4;
extern Vec256 ymmword_2D8084;

// Places the drone at a position and heading and zeroes its state.
int64 reset_drone_at_position(uint64 *pointer_1, float amount_1, float amount_2) {
    int128 wide_1, wide_2;
    int64 value_1, result;
    double interpolate_ten_point_curve_2;
    float amount_3;

    wide_1 = *((uint32 *)pointer_1 + 2);
    wide_2 = *pointer_1;
    value_1 = fpv_drone_data + AT(uint32, fpv_drone_data, 72);
    drone_position_xy = wide_2;
    drone_position_z = wide_1;
    drone_velocity_xy = 0;
    drone_velocity_z = 0;
    drone_forward_vector = LOW32(amount_2);
    drone_int_2d8044 = LOW32(amount_1) ^ 0x80000000;
    drone_int_2d8048 = 0;
    *(float *)&drone_angle_values = amount_1;
    *((float *)&drone_angle_values + 1) = amount_2;
    *((uint64 *)&drone_orientation + 1) = 0x3F80000000000000LL;
    *(uint64 *)&drone_orientation = 0;
    *(uint128 *)ymmword_2D80A4.m256_f32 = 0u;
    *(uint128 *)ymmword_2D8064.m256_f32 = 0u;
    *(uint128 *)&ymmword_2D8064.m256_f32[4] = 0u;
    *(uint128 *)ymmword_2D8084.m256_f32 = 0u;
    *(uint128 *)&ymmword_2D8084.m256_f32[4] = 0u;
    *(uint128 *)&ymmword_2D80A4.m256_f32[4] = 0u;
    *(uint128 *)data_2d80c4 = 0u;
    drone_status_block = 2654435769LL;
    amount_3 = AT(float, drone_physics_parameters, 160);
    interpolate_ten_point_curve_2 = interpolate_ten_point_curve(value_1, AS(vec_f4, 1.0));
    ymmword_2D8084.m256_f32[0] = *(float *)&interpolate_ten_point_curve_2 * amount_3;
    int_2d8864 = 0;
    byte_2d886c = 1;
    int_2d8640 = 0;
    drone_pending_buttons = 0;
    drone_heading_degrees = 0;
    result = (uint32)drone_mode_index;
    drone_applied_mode = drone_mode_index;
    return result;
}

// Raycasts for the drone and returns the hit point and normal.
int64 raycast_drone(int64 text, int64 model_hash, int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int64 text_2;

    value_1 = 0;
    if ((uint32)cast_ray(text, model_hash, 23, long_2f4920, (int)&text_2, 0)) {
        *(uint64 *)arg_1 = text_2;
        AT(uint32, arg_2, 8) = raycast_hit_position_z;
        *(uint64 *)arg_2 = raycast_hit_position_xy;
        return 1;
    }
    return value_1;
}

// ============================================================================
//  Flight Physics
// ============================================================================

// Computes motor output from the craft's parameters and speed.
float compute_motor_thrust(float *pointer_1, float amount_1, float amount_2) {
    return (float)((float)((float)((float)((float)(pointer_1[24] *
                                                   (float)(amount_1 * (float)(amount_1 * (float)(pointer_1[28] * pointer_1[31])))) /
                                           9.5493002) +
                                   pointer_1[26]) *
                           pointer_1[25]) +
                   (float)((float)(amount_1 * pointer_1[29]) / pointer_1[24])) /
           amount_2;
}

// Computes a reference speed from mass and thrust factors.
float compute_propeller_reference_speed(float *pointer_1) {
    return sqrtf((float)(pointer_1[18] * 9.8100004) / (float)((float)(pointer_1[28] * 4.0) * (float)(pointer_1[32] + 1.0)));
}

// Returns a scaled magnitude of two stored components.
float get_drone_stick_magnitude(int64 arg_1) {
    return sqrtf((float)(AT(float, arg_1, 88) * AT(float, arg_1, 88)) + (float)(AT(float, arg_1, 92) * AT(float, arg_1, 92))) * 1.6;
}

// Turns a stick value into a rotation rate using the rate settings.
float apply_stick_rate_curve(int64 arg_1, uint32 arg_2, float amount_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    float absolute_value_drone_2, amount_2, amount_3, amount_4, amount_5, amount_6;
    int value_1;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    absolute_value_drone_2 = absolute_value_drone(amount_1);
    amount_2 = (float)*(uint8 *)(arg_1 + arg_2 + 27) / 100.0;
    value_1 = *(uint8 *)(arg_1 + arg_2 + 24);
    vector_2 = vector_1;
    vector_2.m128_f32[0] = (float)*(uint8 *)(arg_1 + arg_2 + 21);
    vector_3 = vector_1;
    if (AT(uint8, arg_1, 20)) {
        vector_3.m128_f32[0] = (float)value_1;
        return (float)(10.0 * (float)(amount_1 * vector_2.m128_f32[0])) +
               (float)((float)((float)(amount_2 *
                                       (float)(absolute_value_drone_2 *
                                               (float)(absolute_value_drone_2 *
                                                       (float)(absolute_value_drone_2 * (float)(amount_1 * absolute_value_drone_2))))) +
                               (float)(amount_1 * (float)(1.0 - amount_2))) *
                       (float)(absolute_value_drone_2 * AS_FLOAT(v_cmpltss(vector_2, vector_3).m128_u32[0] &
                                                                 AS_UINT32((float)((float)value_1 - vector_2.m128_f32[0]) * 10.0))));
    } else {
        amount_3 = (float)(amount_2 *
                           (float)(absolute_value_drone_2 * (float)(absolute_value_drone_2 * (float)(amount_1 * absolute_value_drone_2)))) +
                   (float)(amount_1 * (float)(1.0 - amount_2));
        vector_4 = vector_2;
        vector_4.m128_f32[0] = vector_2.m128_f32[0] / 100.0;
        amount_4 = (float)(vector_2.m128_f32[0] / 100.0) + -2.0;
        vector_5 = vector_4;
        vector_5.m128_f32[0] = (float)(amount_4 * 14.54) + vector_4.m128_f32[0];
        amount_6 = amount_3 * (float)(v_blendvps(vector_4, vector_5, v_cmpltss((Vec128)0x40000000u, vector_4)).m128_f32[0] * 200.0);
        vector_6 = (Vec128)0x3F800000u;
        vector_5.m128_i32[0] = 1008981770;
        vector_5.m128_i32[1] = 1008981770;
        vector_5.m128_i32[2] = 1008981770;
        vector_5.m128_i32[3] = 1008981770;
        amount_5 = 1.0 - (float)((float)(absolute_value_drone(amount_3) * (float)value_1) / 100.0);
        vector_7 = (Vec128)0x3F800000u;
        vector_7.m128_f32[0] = amount_5;
        vector_6.m128_i32[0] = minf(1.0, amount_5);
        return amount_6 / v_blendvps(vector_6, vector_5, v_cmpltss(vector_7, (Vec128)0x3C23D70Au)).m128_f32[0];
    }
}

// Linearly interpolates a value from a curve of points.
float interpolate_ten_point_curve(int64 arg_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2;
    float amount_1;
    int value_1;

    vector_2 = (Vec128)0x3F800000u;
    vector_2.m128_f32[0] = minf(1.0, vector_1.m128_f32[0]) * 10.0;
    amount_1 = v_andnps(v_cmpltss(vector_1, (Vec128)0), vector_2).m128_f32[0];
    value_1 = 9;
    if (amount_1 < 10.0)
        value_1 = (int)amount_1;
    return (float)((float)(*(float *)(arg_1 + 4LL * value_1 + 4) - *(float *)(arg_1 + 4LL * value_1)) *
                   (float)(amount_1 - (float)value_1)) +
           *(float *)(arg_1 + 4LL * value_1);
}

// Sets the motor speeds to a value and clears related state.
void reset_motor_state(float amount_1) {
    DWORD1(drone_block_2d8688) = 0;
    drone_int_2d8684 = 0;
    drone_int_2d8670 = 0;
    drone_int_2d8668 = 0;
    long_2d8660 = 0;
    *((float *)&drone_long_2d8678 + 1) = amount_1;
    *(float *)&drone_long_2d8678 = amount_1;
    drone_long_2d86cc = 0;
    drone_block_2d86bc = 0u;
}

// ============================================================================
//  Tricks And Score
// ============================================================================

// Banks the trick combo score and keeps the best.
void finish_trick_combo(int arg_1) {
    int combo_score, combo_score_2;
    uint32 current_drone_combo_score;

    if (drone_trick_count) {
        combo_score = compute_combo_score();
        int_2d8838 = combo_score;
        int_2d8834 = get_combo_multiplier();
        combo_score_2 = 0;
        drone_combo_state = arg_1;
        if (arg_1 == 2)
            combo_score_2 = combo_score;
        drone_combo_message_time = drone_data_244038[arg_1 == 2];
        current_drone_combo_score = int_2d883c + combo_score_2;
        int_2d883c = current_drone_combo_score;
        if (current_drone_combo_score <= drone_combo_score)
            current_drone_combo_score = drone_combo_score;
        drone_combo_score = current_drone_combo_score;
        drone_trick_count = 0;
        drone_combo_time_left = 0;
        drone_byte_2d8858 = 0;
        int_2d8854 = 0;
    }
}

// Adds a trick to the combo, reducing points for repeats.
int64 *record_drone_trick(int64 arg_1, uint32 arg_2, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int current_drone_trick_count, value_1, value_3, current_drone_flight_clock, value_6, value_8, value_11;
    int64 value_2, value_4, value_5, current_drone_trick_count_2, i, value_7, value_9;
    Vec128 vector_3, vector_4;
    float amount_1, amount_2, amount_3;
    uint8 value_10;
    int64 *result;

    current_drone_trick_count = drone_trick_count;
    value_1 = 0;
    value_2 = 0;
    result = &fpv_drone_data;
    while (12LL * (drone_trick_count & (uint32) ~(drone_trick_count >> 31)) != value_2) {
        value_3 = arg_2 == *((uint8 *)&fpv_drone_data + value_2 + 1780);
        value_2 += 12;
        value_1 += value_3;
    }
    vector_3.m128_i32[0] = 1067450368;
    vector_3.m128_i32[1] = 1067450368;
    vector_3.m128_i32[2] = 1067450368;
    vector_3.m128_i32[3] = 1067450368;
    vector_4.m128_i32[0] = 1065353216;
    vector_4.m128_i32[1] = 1065353216;
    vector_4.m128_i32[2] = 1065353216;
    vector_4.m128_i32[3] = 1065353216;
    value_4 = 20LL * arg_2;
    value_5 = arg_1 + value_4;
    amount_1 = v_blendvps(vector_4, vector_3, v_cmpltss(vector_1, (Vec128)0x40400000u)).m128_f32[0] +
               AS_FLOAT(v_cmpltss((Vec128)0x41A00000u, vector_2).m128_u32[0] & 0x3E800000);
    if (drone_trick_count > 0 && *(uint8 *)(arg_1 + value_4 + 18) &&
        (current_drone_trick_count_2 = (uint32)(drone_trick_count - 1),
         arg_2 == *((uint8 *)&fpv_drone_data + 12 * current_drone_trick_count_2 + 1780)) &&
        (current_drone_flight_clock = drone_flight_clock,
         (float)(*(float *)&drone_flight_clock - *((float *)&fpv_drone_data + 3 * current_drone_trick_count_2 + 447)) <= 1.0)) {
        value_10 = *((uint8 *)&fpv_drone_data + 12 * current_drone_trick_count_2 + 1781) + 1;
        *((uint8 *)&fpv_drone_data + 12 * current_drone_trick_count_2 + 1781) = value_10;
        if (value_10 == 2)
            amount_3 = 2.5;
        else
            amount_3 = (float)((float)(value_10 - 3) * 1.5) + 4.0;
        amount_1 = amount_1 * amount_3;
        value_11 = 1;
        if (value_1 >= 2)
            value_11 = value_1;
        value_1 = value_11 - 1;
    } else {
        if (drone_trick_count == 24) {
            for (i = 0; i != 276; i += 12) {
                *(uint32 *)((char *)&fpv_drone_data + i + 1788) = *(uint32 *)((char *)&fpv_drone_data + i + 1800);
                *(int64 *)((char *)&fpv_drone_data + i + 1780) = *(int64 *)((char *)&fpv_drone_data + i + 1792);
            }
            current_drone_trick_count = drone_trick_count - 1;
        }
        current_drone_trick_count_2 = current_drone_trick_count;
        value_6 = current_drone_trick_count + 1;
        value_7 = 12LL * current_drone_trick_count;
        drone_trick_count = value_6;
        *((uint8 *)&fpv_drone_data + value_7 + 1780) = arg_2;
        *((uint8 *)&fpv_drone_data + value_7 + 1781) = 1;
        current_drone_flight_clock = drone_flight_clock;
    }
    amount_2 = amount_1 * (float)AT(uint16, value_5, 16);
    value_8 = 2;
    if (value_1 < 2)
        value_8 = value_1;
    value_9 = 12 * current_drone_trick_count_2;
    *(float *)((char *)&fpv_drone_data + value_9 + 1784) = amount_2 * drone_data_27cfc0[value_8];
    *(uint32 *)((char *)&fpv_drone_data + value_9 + 1788) = current_drone_flight_clock;
    drone_combo_time_left = 1077936128;
    int_2d8850 = 1058642330;
    drone_combo_state = 1;
    return result;
}

// Sums trick points and multiplies by the combo multiplier.
int64 compute_combo_score() {
    float amount_1;
    int64 i;

    amount_1 = 0.0;
    for (i = 0; 12LL * (drone_trick_count & (uint32) ~(drone_trick_count >> 31)) != i; i += 12)
        amount_1 = amount_1 + *(float *)((char *)&fpv_drone_data + i + 1784);
    return (int64)(float)((float)(amount_1 * (float)(int)get_combo_multiplier()) + 0.5);
}

// Counts distinct tricks, from 1 to 10.
int64 get_combo_multiplier(void) {
    int64 value_1, result;
    uint32 value_2, value_4, value_5;
    char value_3;
    bool value_6;

    value_1 = 0;
    value_2 = 0;
    while (12LL * (drone_trick_count & (uint32) ~(drone_trick_count >> 31)) != value_1) {
        value_3 = *((uint8 *)&fpv_drone_data + value_1 + 1780);
        value_1 += 12;
        value_2 |= 1 << value_3;
    }
    value_4 = __popcnt(value_2);
    value_5 = 10;
    if (value_4 < 0xA)
        value_5 = value_4;
    value_6 = value_2 == 0;
    result = 1;
    if (!value_6)
        return value_5;
    return result;
}

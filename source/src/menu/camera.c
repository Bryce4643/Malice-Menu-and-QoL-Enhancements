// ============================================================================
//  Camera
//  The custom and free camera: reading the game camera, smoothing and
//  publishing camera overrides.
//
//  In this file:
//    Camera Updates                               8
//    Reading The Camera                           15
//    Free Camera                                  8
// ============================================================================

#include "functions.h"

// ============================================================================
//  Camera Updates
// ============================================================================

extern Vec256 ymmword_2D8E6C;
extern Vec256 ymmword_2D8E8C;
extern Vec256 ymmword_2F2060;
extern Vec256 ymmword_2F2118;
extern Vec256 ymmword_2F2030;
extern Vec256 ymmword_2F2138;

// Per frame camera hook for first person, free, portal and drone views. Careful: this C does not know where the
// original gets xmm4, xmm4_4, xmm5_4, xmm5_8 from; the ELF uses the exact code.
int64 update_custom_camera(int64 arg_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4, current_vehicle_size_scale, current_vehicle_size_scale_2, vector_5,
        current_vehicle_size_scale_3, current_vehicle_size_scale_4, vector_6, vector_8, vector_9, vector_10, vector_11;
    Vec128 vector_12, vector_13, vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22,
        vector_23, vector_24, vector_25;
    Vec128 current_vehicle_size_scale_5, vector_26, vector_27, vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34,
        vector_35, vector_36, vector_37, vector_38;
    Vec128 vector_39, vector_40, vector_41, vector_42, vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49,
        vector_50, vector_51, vector_52;
    Vec128 vector_53, vector_54, vector_55, vector_56, vector_57, vector_58, vector_59, vector_60, vector_61, vector_62, vector_63,
        vector_64, vector_65, vector_66;
    Vec128 vector_67, vector_68, vector_69, vector_70, vector_71, vector_72, vector_73, vector_74, vector_75, vector_76, vector_77,
        vector_78, vector_79, vector_80;
    Vec128 vector_81, vector_82, vector_83, vector_84, vector_85, vector_86, vector_87, current_camera_setting_floats,
        current_camera_setting_floats_2, current_camera_setting_floats_3, vector_88, vector_89, vector_90, vector_91;
    Vec128 vector_92, vector_94, vector_95, vector_96, vector_97, vector_98, vector_101, vector_102, current_vehicle_size_scale_6;
    int64 value_1, current_scaled_camera_vehicle, value_3, value_6, value_7, value_10, k, value_11, value_12, m, value_13, value_14,
        arctangent, value_19;
    int64 value_20, value_22, pool_object, pool_object_2, value_26, value_27, value_32, i, nn, n, ii, jj, mm, value_34;
    int64 value_35, value_36, value_39, value_40, value_41, value_42, game_global_pointer, i1, i2, value_47, value_48, i4, i3, value_49;
    int64 value_50, value_52, value_53, value_54, value_55, value_56, value_57, value_58, value_59, i6, value_60, value_61, i7, value_63;
    int64 i8, value_64, value_66, i9, i11, i10, value_69, value_71, value_73, game_global_pointer_2, value_75, i12, value_76, i13;
    int64 i14, i15, i16, value_79, value_80, value_82, value_83, value_85, result, value_89, j, text_3, value_94, value_95;
    int64 text_4, value_99, text_5;
    int value_2, current_is_custom_camera_applied, value_8, value_9, current_camera_preset_index, value_18,
        current_sky_flight_elapsed_seconds, value_23, value_33, value_67, value_68, value_70, value_72, current_portal_view_exit_index_3;
    int value_74, value_78, value_84, value_88, value_93, value_97, value_98, value_100;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    float amount_15, amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_24, amount_25, amount_26, amount_27,
        amount_31, amount_33, amount_34;
    float dot_product_3d_2, amount_35, amount_36, amount_37, amount_38, amount_39, amount_40, amount_41, amount_42, amount_43, amount_44,
        amount_45, amount_46, amount_47;
    float amount_48, amount_49, amount_50, amount_51, amount_52, amount_53, amount_54, amount_55, amount_56, amount_57, dot_product_3d_3,
        amount_58, dot_product_3d_4, dot_product_3d_5;
    float amount_62, amount_63, amount_64, amount_65, amount_66, amount_67, amount_68, amount_69, amount_70, amount_71, amount_72,
        dot_product_3d_7, amount_73, amount_74;
    float amount_75, amount_76, amount_77, absolute_float_2, amount_78, amount_79, dot_product_3d_8, amount_80, amount_81, amount_82,
        amount_83, amount_84, amount_85, amount_86;
    float amount_87, amount_88, amount_89, amount_90, amount_91, amount_92, amount_93, amount_94, amount_95, dot_product_3d_9, amount_96,
        amount_97, amount_98, smooth_value_double_2;
    float amount_99, amount_100, amount_101, amount_102, amount_103, amount_104, amount_105, amount_106, amount_107, amount_108, amount_109,
        amount_110, amount_111, amount_112;
    float amount_113, amount_114, amount_115, amount_116, amount_117, amount_118, amount_119, amount_120, amount_121, amount_122,
        amount_123, amount_124, amount_125, dot_product_3d_10;
    bool value_4, value_15, value_21, value_24, value_46;
    int32 value_5, value_28, value_29, value_30, value_31;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_12, wide_14, wide_15, wide_16;
    int128 wide_17, wide_18, wide_19;
    Vec128 vector_7;
    char value_16, value_25, value_45, value_62, value_65;
    uint32 value_17, current_sky_camera_path_index, value_51, value_91, value_96;
    double cosine_radians_2, arccosine_clamped_2, amount_22, amount_23, cosine_radians_3, amount_28, amount_29, cosine_radians_4,
        cosine_radians_5, amount_30, cosine_radians_6, amount_32, smootherstep_2, smootherstep_3;
    double smootherstep_4, smootherstep_5, smootherstep_6, smootherstep_7, smootherstep_8, normalize_path_vector_2, smootherstep_9,
        smootherstep_10, smootherstep_11, amount_59, smoothstep_clamped_2, amount_60, smoothstep_clamped_3, amount_61;
    double smoothstep_clamped_4;
    uint64 kk, value_37, value_38, value_43, current_portal_view_exit_index, current_portal_view_exit_index_2, value_81, value_86, value_90,
        value_92;
    uint8 value_44;
    uint128 wide_11, wide_13;
    int is_inside_portal_ellipse_2;
    uint32 value_77;
    int64 value_87;
    Vec256 vector_93, current_portal_view_frame_2, vector_99, vector_100;
    int *pointer_1;
    uint64 *pointer_2;
    uint32 *pointer_3;
    int16 *pointer_4;
    uint64 *pointer_5;
    uint8 *pointer_6;
    Vec256 *current_portal_view_frame;
    Vec256 *i5;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;
    uint8 *pointer_10;
    Vec256 *pointer_11;
    uint8 *pointer_12;
    Vec256 *pointer_13;
    uint64 *dot_product_3d_6;
    Vec256 *pointer_14;
    Vec256 *pointer_15;
    char *text_1;
    char *text;
    const char *text_2;
    Vec256 *current_portal_exit_frame;
    Vec256 *current_portal_blend_start_view;
    uint8 *pointer_16;
    float buffer_1[3];
    uint32 buffer_2[6];
    uint8 buffer_3[48];
    uint8 buffer_4[56];
    const char *text_6;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    value_30 = 0;
    memset_zero(vector_21);
    amount_32 = 0;
    amount_33 = 0;
    value_1 = arg_1;
    long_2f3f48();
    value_2 = 0;
    pointer_1 = &int_2cb424;
    if (is_portal_view_blocking)
        pointer_1 = &int_2cb420;
    LOW8(value_2) = is_portal_view_blocking != 0;
    amount_1 = (float)*pointer_1 / 50.0;
    blend_camera_mode_value(int_2cb42c, value_2, amount_1, (*(uint64 *)GAME_EB9961C));
    vector_2 = (Vec128)AT(uint32, arg_1, 464);
    if (vector_2.m128_f32[0] < 21.0) {
        amount_1 = 1.0;
    LABEL_9:
        dot_product_3d_10 = amount_1;
        goto LABEL_10;
    }
    if (vector_2.m128_f32[0] < 24.0)
        amount_1 = (float)((float)((float)(amount_1 + -1.0) * (float)(vector_2.m128_f32[0] + -21.0)) / 3.0) + 1.0;
    dot_product_3d_10 = 1.0;
    if (amount_1 != 1.0) {
        vector_3 = (Vec128)0x43020000u;
        vector_2.m128_f32[0] = vector_2.m128_f32[0] * amount_1;
        vector_4.m128_i32[0] = 1084227584;
        vector_4.m128_i32[1] = 1084227584;
        vector_4.m128_i32[2] = 1084227584;
        vector_4.m128_i32[3] = 1084227584;
        vector_3.m128_i32[0] = minf(130.0, vector_2.m128_f32[0]);
        AT(uint32, arg_1, 464) = v_blendvps(vector_3, vector_4, v_cmpltss(vector_2, (Vec128)0x40A00000u)).m128_u32[0];
        goto LABEL_9;
    }
LABEL_10:
    current_scaled_camera_vehicle = scaled_camera_vehicle;
    if (!scaled_camera_vehicle)
        current_scaled_camera_vehicle = camera_long_2f3f68;
    camera_long_2f3f68 = current_scaled_camera_vehicle;
    if (!current_scaled_camera_vehicle || *(float *)&vehicle_size_scale == 1.0 && *(float *)&camera_world_scale == 1.0) {
        camera_long_2f3f68 = 0;
        camera_blend_end_factor = 1065353216;
        camera_blend_start_factor = 1065353216;
    } else {
        pointer_2 = *(uint64 **)(arg_1 + 568);
        vector_102.m128_i32[0] = camera_world_scale;
        current_vehicle_size_scale_6 = (Vec128)(uint32)vehicle_size_scale;
        if ((uint32)is_valid_pointer(pointer_2) && (value_3 = pointer_2[75]) != 0) {
            value_4 = *pointer_2 == GAME_A6DF1D8;
        } else {
            value_3 = 0;
            value_4 = 0;
        }
        value_5 = current_vehicle_size_scale_6.m128_i32[0];
        if (value_3 == current_scaled_camera_vehicle) {
            if (value_4) {
                current_vehicle_size_scale = current_vehicle_size_scale_6;
                current_vehicle_size_scale.m128_f32[0] = current_vehicle_size_scale_6.m128_f32[0] * 0.75;
                current_vehicle_size_scale_2 = current_vehicle_size_scale_6;
                vector_5 = (Vec128)(*(uint64 *)GAME_EB9961C);
                current_vehicle_size_scale_3 = current_vehicle_size_scale_6;
                current_vehicle_size_scale_3.m128_f32[0] = current_vehicle_size_scale_6.m128_f32[0] * 0.0020000001;
                current_vehicle_size_scale_2.m128_i32[0] = minf(current_vehicle_size_scale_6.m128_f32[0] * 1.6, vector_102.m128_f32[0]);
                current_vehicle_size_scale.m128_f32[0] = v_blendvps(current_vehicle_size_scale_2, current_vehicle_size_scale,
                                                                    v_cmpltss((Vec128)vector_102.m128_u32[0], current_vehicle_size_scale))
                                                             .m128_f32[0];
                vector_5.m128_f32[0] = (float)((float)(current_vehicle_size_scale_6.m128_f32[0] - current_vehicle_size_scale.m128_f32[0]) *
                                               minf((*(uint64 *)GAME_EB9961C) * 7.0, 1.0)) +
                                       current_vehicle_size_scale.m128_f32[0];
                current_vehicle_size_scale_4 = current_vehicle_size_scale_6;
                current_vehicle_size_scale_4.m128_f32[0] = current_vehicle_size_scale_6.m128_f32[0] - vector_5.m128_f32[0];
                vector_6 = vector_5;
                vector_6.m128_f32[0] = vector_5.m128_f32[0] - current_vehicle_size_scale_6.m128_f32[0];
                value_5 = v_blendvps(vector_5,
                                     v_blendvps(vector_5, current_vehicle_size_scale_6,
                                                v_cmpltss(current_vehicle_size_scale_4, current_vehicle_size_scale_3)),
                                     v_cmpltss(vector_6, current_vehicle_size_scale_3))
                              .m128_u32[0];
            }
            current_is_custom_camera_applied = 1;
            pointer_3 = (uint32 *)(value_3 + 124);
            amount_2 = 0.0;
            value_6 = 0;
            camera_world_scale = value_5;
            while (value_6 != 3) {
                amount_3 = 0.0;
                if (value_6 != 2)
                    amount_3 = (float)(*(int16 *)(value_1 + value_6 * 2 + 444) - *(int16 *)((char *)pointer_3 + value_6 * 2)) * 32.0;
                amount_4 = (float)(*(float *)(value_1 + 1 * value_6 + 432) - *(float *)&pointer_3[value_6 - 3]) + amount_3;
                *(float *)&buffer_4[1 * value_6] = amount_4;
                amount_2 = (float)(amount_4 * amount_4) + amount_2;
                ++value_6;
            }
            if (amount_2 <= 3600.0) {
                int_2f3f70 = 0;
                if (value_4) {
                    amount_5 = 0.0;
                    value_7 = 0;
                    amount_6 = 0.0;
                    while (value_7 != 3) {
                        amount_7 = 0.0;
                        amount_8 = 0.0;
                        if (value_7 != 2) {
                            value_8 = *(int16 *)((char *)pointer_2 + value_7 * 2 + 3564);
                            amount_7 = (float)(*(int16 *)((char *)pointer_2 + value_7 * 2 + 2828) - value_8) * 32.0;
                            amount_8 = (float)(value_8 - *(int16 *)((char *)pointer_3 + value_7 * 2)) * 32.0;
                        }
                        wide_1 = *(uint32 *)((char *)pointer_2 + 1 * value_7 + 3552);
                        amount_9 = (float)(*(float *)((char *)pointer_2 + 1 * value_7 + 2816) - *(float *)&wide_1) + amount_7;
                        amount_5 = (float)(amount_9 * amount_9) + amount_5;
                        amount_10 = amount_8 + (float)(*(float *)&wide_1 - *(float *)&pointer_3[value_7 - 3]);
                        amount_11 = *(float *)&buffer_4[1 * value_7];
                        current_portal_view_frame_2.m256_f32[value_7] = amount_10;
                        amount_6 = (float)(amount_10 * amount_10) + amount_6;
                        vector_99.m256_f32[value_7++] = amount_11 - amount_10;
                    }
                    if (amount_6 >= 400.0 || amount_5 >= 3600.0) {
                        vector_14.m128_i32[0] = value_5;
                        vector_14.m128_i32[1] = value_5;
                        vector_14.m128_i32[2] = value_5;
                        vector_14.m128_i32[3] = value_5;
                        *(uint64 *)buffer_4 = v_mulps(vector_14, (Vec128) * (uint64 *)buffer_4).m128_u64[0];
                        *(float *)&buffer_4[8] = *(float *)&value_5 * *(float *)&buffer_4[8];
                    } else {
                        vector_7 = (Vec128)LOW32(vector_99.m256_f32[1]);
                        *(float *)vector_7.m128i_i32 = (float)(vector_99.m256_f32[0] * vector_99.m256_f32[0]) +
                                                       (float)(*(float *)vector_7.m128i_i32 * *(float *)vector_7.m128i_i32);
                        vector_8 = (Vec128)LOW32(vector_99.m256_f32[2]);
                        vector_8.m128_f32[0] = (float)(vector_8.m128_f32[0] * vector_8.m128_f32[0]) + *(float *)vector_7.m128i_i32;
                        amount_12 = amount_5;
                        vector_9 = vector_8;
                        vector_9.m128_f32[1] = amount_12;
                        vector_10 = v_sqrtps(vector_9);
                        vector_9.m128_i32[0] = 1028443341;
                        vector_9.m128_i32[1] = vector_10.m128_i32[0];
                        vector_11 = v_cmpltps((Vec128)vector_9.m128_u64[0], vector_10);
                        value_9 = v_testpdc((Vec128)v_shufps(vector_11, vector_11, 80), (Vec128)v_pcmpeqd(vector_7, vector_7));
                        amount_13 = *(float *)&value_5;
                        if (*(float *)&value_5 < 1.0) {
                            amount_13 = *(float *)&value_5;
                            if (value_9) {
                                amount_13 = 1.0;
                                if (vector_10.m128_f32[0] > (float)(*(float *)&value_5 * vector_10.m128_f32[1]))
                                    amount_13 = (float)(*(float *)&value_5 * vector_10.m128_f32[1]) / vector_10.m128_f32[0];
                            }
                        }
                        vector_12.m128_i32[0] = 1065353216;
                        vector_12.m128_i32[1] = 1065353216;
                        vector_12.m128_i32[2] = 1065353216;
                        vector_12.m128_i32[3] = 1065353216;
                        vector_13.m128_i32[0] = 1036831949;
                        vector_13.m128_i32[1] = 1036831949;
                        vector_13.m128_i32[2] = 1036831949;
                        vector_13.m128_i32[3] = 1036831949;
                        value_10 = 0;
                        pointer_4 = (int16 *)(value_3 + 124);
                        amount_14 = (float)((float)(*(float *)&camera_blend_end_factor - *(float *)&camera_blend_start_factor) *
                                            v_blendvps(vector_13, vector_12,
                                                       v_cmpltss((Vec128)(uint32)camera_blend_end_factor,
                                                                 (Vec128)(uint32)camera_blend_start_factor))
                                                .m128_f32[0]) +
                                    *(float *)&camera_blend_start_factor;
                        camera_blend_start_factor = LOW32(amount_14);
                        while (value_10 != 3) {
                            amount_15 = 0.0;
                            if (value_10 != 2)
                                amount_15 = (float)*pointer_4 * 32.0;
                            wide_2 = LOW32(current_portal_view_frame_2.m256_f32[value_10]);
                            wide_3 = LOW32(vector_99.m256_f32[value_10]);
                            ++pointer_4;
                            amount_16 =
                                (float)(*(float *)&wide_2 * *(float *)&value_5) + (float)(amount_15 + *(float *)&pointer_3[value_10 - 3]);
                            *(float *)((char *)&data_2f3f74 + value_10 * 4) = amount_16;
                            *(float *)((char *)&data_2f3f80 + value_10 * 4) = (float)(*(float *)&wide_3 * amount_13) + amount_16;
                            *(float *)&buffer_4[value_10 * 4] = (float)(*(float *)&value_5 * *(float *)&wide_2) +
                                                                (float)(amount_14 * (float)(amount_13 * *(float *)&wide_3));
                            ++value_10;
                        }
                        int_2f3f70 = camera_preset_index < 5;
                    }
                } else {
                    if (current_scaled_camera_vehicle != camera_long_2f3f90) {
                        is_custom_camera_applied = 0;
                        camera_long_2f3f90 = value_3;
                    }
                    if (AT(uint8, value_3, 250)) {
                        is_custom_camera_applied = 1;
                    } else if (*pointer_2 != GAME_A6DEF70 || *(float *)&value_5 == 1.0) {
                        current_is_custom_camera_applied = is_custom_camera_applied;
                    } else {
                        amount_35 = *(float *)buffer_4;
                        amount_36 = *(float *)&buffer_4[4];
                        amount_37 = *(float *)&buffer_4[8];
                        for (i = 0; i != 3; ++i)
                            current_portal_view_frame_2.m256_f32[i] = (float)(amount_37 * *(float *)(value_3 + 1 * i + 72)) +
                                                                      (float)((float)(amount_35 * *(float *)(value_3 + 1 * i + 64)) +
                                                                              (float)(amount_36 * *(float *)(value_3 + 1 * i + 68)));
                        current_is_custom_camera_applied = is_custom_camera_applied;
                        value_89 = 0;
                        vector_90 = AS(Vec128, 0u);
                        vector_91 = AS(Vec128, 0u);
                        while (value_89 != 3) {
                            amount_112 = 0.75;
                            if (value_89 != 2)
                                amount_112 = 0.0;
                            wide_15 = *(uint32 *)((char *)&long_2de7f0 + value_89 * 4);
                            amount_113 = current_portal_view_frame_2.m256_f32[value_89++];
                            amount_114 = (float)(amount_113 - (float)((float)(*(float *)&value_5 * *(float *)&wide_15) /
                                                                      (float)(1.0 - *(float *)&value_5))) -
                                         amount_112;
                            vector_90.m128_f32[0] = (float)(amount_114 * amount_114) + vector_90.m128_f32[0];
                            vector_91.m128_f32[0] =
                                (float)((float)(amount_114 - *(float *)&wide_15) * (float)(amount_114 - *(float *)&wide_15)) +
                                vector_91.m128_f32[0];
                        }
                        if (vector_90.m128_f32[0] <= 0.090000004 || (float)(vector_90.m128_f32[0] * 0.5) <= vector_91.m128_f32[0]) {
                            vector_92 = vector_91;
                            vector_92.m128_f32[0] = vector_91.m128_f32[0] * 0.5;
                            if ((v_cmpltss((Vec128)0x3DB851ECu, vector_91).m128_u8[0] & v_cmpltss(vector_90, vector_92).m128_u8[0] & 1) !=
                                0)
                                current_is_custom_camera_applied = 0;
                        } else {
                            current_is_custom_camera_applied = 1;
                        }
                        is_custom_camera_applied = current_is_custom_camera_applied;
                    }
                    amount_115 = *(float *)&long_2de7f0;
                    amount_116 = *((float *)&long_2de7f0 + 1);
                    amount_117 = *(float *)&int_2de7f8;
                    for (j = 0; j != 3; ++j) {
                        amount_118 = 0.0;
                        if (current_is_custom_camera_applied && *pointer_2 == GAME_A6DEF70)
                            amount_118 = (float)(amount_117 * *(float *)(value_3 + 4 * j + 96)) +
                                         (float)((float)(amount_115 * *(float *)(value_3 + 4 * j + 64)) +
                                                 (float)(amount_116 * *(float *)(value_3 + 4 * j + 80)));
                        *(float *)&buffer_4[4 * j] = *(float *)&value_5 * (float)(*(float *)&buffer_4[4 * j] - amount_118);
                    }
                }
                amount_17 = 0.0;
                for (k = 0; k != 3; ++k) {
                    wide_4 = *(uint32 *)&buffer_4[4 * k];
                    amount_17 = (float)(*(float *)&wide_4 * *(float *)&wide_4) + amount_17;
                    *(float *)(value_1 + 4 * k + 432) = *(float *)&wide_4 + *(float *)(value_3 + 4 * k + 112);
                }
                AT(uint32, value_1, 444) = *pointer_3;
                AT(float, value_1, 468) = maxf(*(float *)&value_5 * AT(float, value_1, 468), 0.0099999998);
                if (amount_2 > 0.000099999997)
                    AT(float, value_1, 500) = sqrtf(amount_17 / amount_2) * AT(float, value_1, 500);
                AT(float, value_1, 496) = AT(float, value_1, 496) / *(float *)&value_5;
            }
        } else {
            camera_world_scale = 1065353216;
            int_2f3f70 = 0;
        }
    }
    if (camera_preset_index >= 5) {
        pointer_5 = *(uint64 **)(value_1 + 568);
        if ((uint32)is_valid_pointer(pointer_5))
            value_11 = pointer_5[75];
        else
            value_11 = 0;
        current_camera_preset_index = camera_preset_index;
        value_15 = value_11 != 0 && value_11 == camera_target_vehicle[0];
        if (value_15) {
            value_16 = *pointer_5 == GAME_A6DF1D8;
            if (camera_preset_index < 5)
                goto LABEL_102;
        } else {
            if (camera_preset_index < 5)
                goto LABEL_102;
            if (!HIGH8(camera_short_2f405e))
                goto LABEL_102;
            value_16 = 0;
            if (!(uint8)camera_short_2f405e && *(float *)&camera_int_2f4020 >= 1.0)
                goto LABEL_102;
        }
        vector_15 = (Vec128)0x3DCCCCCDu;
        vector_16.m128_i32[0] = 973279855;
        vector_16.m128_i32[1] = 973279855;
        vector_16.m128_i32[2] = 973279855;
        vector_16.m128_i32[3] = 973279855;
        memset(&buffer_4[4], 0, 52);
        vector_15.m128_i32[0] = minf(0.1, (*(uint64 *)GAME_EB9961C));
        vector_17 = v_blendvps(vector_15, vector_16, v_cmpltss((Vec128)(*(uint64 *)GAME_EB9961C), (Vec128)0x3A03126Fu));
        *(uint32 *)buffer_4 = vector_17.m128_i32[0];
        current_vehicle_size_scale_6 = vector_17;
        *(uint32 *)&buffer_4[32] = int_2f4028;
        buffer_4[52] = byte_2f4061;
        if (!value_15) {
            vector_102.m128_i32[0] = camera_world_scale;
            goto LABEL_90;
        }
        *(uint64 *)&buffer_4[4] = AT(uint64, value_11, 80);
        *(uint32 *)&buffer_4[12] = AT(uint32, value_11, 88);
        *(uint32 *)&buffer_4[28] = AT(uint32, value_11, 72);
        value_17 = *(uint32 *)&buffer_4[4] ^ 0x80000000;
        LOW32(cosine_radians_2) = *(uint32 *)&buffer_4[8];
        HIGH32(cosine_radians_2) = *(uint32 *)&buffer_4[8];
        arctangent = arctangent_of_pair(AS_DOUBLE(*(uint64 *)&buffer_4[4] ^ 0x8000000080000000LL), cosine_radians_2);
        camera_int_2f401c = value_17;
        if (HIGH8(camera_short_2f405e)) {
            value_18 = 1107296256;
            vector_16.m128_i32[1] = 1107296256;
            vector_16.m128_i32[2] = 1107296256;
            vector_16.m128_i32[3] = 1107296256;
            *(uint64 *)&buffer_4[16] =
                v_addps(v_subps((Vec128)AT(uint64, arctangent, 112), (Vec128)(uint64)camera_block_2f400c),
                        v_mulps(v_cvtdq2ps((Vec128)v_psubd(v_pmovsxwd((Vec128)AT(uint32, arctangent, 124)),
                                                           v_pmovsxwd((Vec128) * (uint64 *)((char *)&camera_block_2f400c + 12)))),
                                vector_16))
                    .m128_u64[0];
            amount_21 = (float)(AT(float, arctangent, 120) - *((float *)&camera_block_2f400c + 2)) + 0.0;
            vector_16.m128_f32[0] =
                (float)(amount_21 * amount_21) + (float)((float)(*(float *)&buffer_4[20] * *(float *)&buffer_4[20]) +
                                                         (float)((float)(*(float *)&buffer_4[16] * *(float *)&buffer_4[16]) + 0.0));
            camera_block_2f400c = AT(uint128, arctangent, 112);
            if (vector_16.m128_f32[0] <= 900.0) {
            LABEL_89:
                vector_102.m128_i32[0] = camera_world_scale;
                *(float *)&buffer_4[24] = amount_21 / *(float *)&camera_world_scale;
            LABEL_90:
                *(uint64 *)vector_99.m256_f32 = 0;
                vector_99.m256_f32[2] = 0.0;
                value_19 = AT(uint32, value_1, 400);
                vector_101.m128_i32[0] = current_camera_preset_index - 5;
                arctangent_of_pair(AS_DOUBLE(value_19 ^ 0x8000000080000000LL), AS_DOUBLE((uint64)AT(uint32, value_1, 404)));
                LOW32(vector_99.m256_f32[3]) = value_19 ^ 0x80000000;
                arccosine_clamped_2 = arccosine_clamped(AS_DOUBLE((uint64)AT(uint32, value_1, 408)));
                vector_99.m256_f32[4] = *(float *)&arccosine_clamped_2;
                *(uint64 *)&amount_22 = AT(uint32, value_1, 392) ^ 0x8000000080000000LL;
                arctangent_of_pair(amount_22, AS_DOUBLE((uint64)AT(uint32, value_1, 424)));
                vector_99.m256_f32[5] = *(float *)&amount_22;
                *(uint64 *)&amount_23 = vector_102.m128_u32[0];
                value_20 = 0;
                vector_99.m256_f32[6] = AT(float, value_1, 464) / dot_product_3d_10;
                *(uint128 *)&vector_100.m256_f32[3] = *(uint128 *)&vector_99.m256_f32[3];
                *(uint128 *)vector_100.m256_f32 = *(uint128 *)vector_99.m256_f32;
                while (value_20 != 3) {
                    amount_24 = 0.0;
                    if (value_20 != 2)
                        amount_24 = (float)(*(int16 *)(value_1 + value_20 * 2 + 444) -
                                            *(int16 *)((char *)&camera_target_vehicle[15] + value_20 * 2)) *
                                    32.0;
                    vector_16.m128_f32[0] =
                        *(float *)(value_1 + 1 * value_20 + 432) - *(float *)((char *)&camera_target_vehicle[13] + 1 * value_20 + 4);
                    vector_99.m256_f32[value_20++] = (float)(vector_16.m128_f32[0] + amount_24) / *(float *)&amount_23;
                }
                if (value_15) {
                    if (HIGH8(camera_short_2f405e) && camera_byte_2f4060 == value_16) {
                    LABEL_99:
                        if (camera_pool_object_two)
                            value_21 = (AT(uint32, camera_pool_object_two, 36) & 2) != 0;
                        else
                            value_21 = 0;
                        byte_2f4063 = value_21;
                        if (is_camera_pool_flag_wanted && (AT(uint32, camera_pool_object_one, 340) & 4) != 0) {
                            amount_25 = maxf(*(float *)&camera_minimum_clip_value, camera_data_243710[(*(uint64 *)GAME_D05CEC0) == 0]);
                        } else {
                            amount_25 = *(float *)&camera_minimum_clip_value;
                            if (byte_2f4062)
                                amount_25 = maxf(*(float *)&camera_minimum_clip_value, 0.25);
                        }
                        amount_26 = amount_25 - current_vehicle_size_scale_6.m128_f32[0];
                        amount_27 = 0.0;
                        value_23 = current_camera_preset_index - 4;
                        camera_minimum_clip_value = LOW32(amount_26);
                        if (amount_26 > 0.0)
                            value_23 = 0;
                        if (!is_camera_pool_flag_wanted)
                            value_23 = 0;
                        if (!value_16)
                            value_23 = 0;
                        if (value_23 == (uint8)camera_short_2f405e) {
                            amount_27 = *(float *)&camera_int_2f4020;
                        } else {
                            LOW8(camera_short_2f405e) = value_23;
                            is_follow_camera_active = 0;
                            camera_block_2f3ff0 = camera_block_2f3fd4;
                            *(int128 *)((char *)&camera_block_2f3ff0 + 12) = *(int128 *)((char *)&camera_block_2f3fd4 + 12);
                        }
                        vector_18.m128_u64[1] = current_vehicle_size_scale_6.m128_u64[1];
                        vector_18.m128_f32[0] = (float)(current_vehicle_size_scale_6.m128_f32[0] / 0.60000002) + amount_27;
                        camera_int_2f4020 = vector_18.m128_i32[0];
                        if (value_23) {
                            *(uint64 *)&buffer_4[36] = *(uint64 *)&vector_99.m256_f32[3];
                            *(float *)&buffer_4[44] = (float)((uint8)left_stick_x - 128) / 127.0;
                            buffer_4[49] = value_21;
                            buffer_4[48] = (uint8)(right_stick_x + 107) < 0xD7u || (uint8)(right_stick_y + 107) < 0xD7u;
                            if (is_menu_open)
                                value_24 = 0;
                            else
                                value_24 = (pressed_pad_buttons & 0x200) != 0;
                            buffer_4[50] = value_24;
                            if (is_menu_open)
                                value_25 = 0;
                            else
                                value_25 = BYTE1(pressed_pad_buttons) & 1;
                            buffer_4[51] = value_25;
                            update_follow_camera((float *)buffer_4, vector_101.m128_u32[0], vector_100.m256_f32);
                            vector_18 = (Vec128)(uint32)camera_int_2f4020;
                        } else {
                            vector_16.m128_i32[0] = LOW32(vector_99.m256_f32[3]);
                            *(uint128 *)&vector_100.m256_f32[3] = *(uint128 *)&vector_99.m256_f32[3];
                            *(uint128 *)vector_100.m256_f32 = *(uint128 *)vector_99.m256_f32;
                        }
                        *(uint64 *)&cosine_radians_3 = (uint32)camera_int_2f401c;
                        if (vector_18.m128_f32[0] < 1.0) {
                            value_26 = value_1;
                            *(double *)vector_18.m128_u64 = ((float (*)())smoothstep_unit)(
                                vector_18.m128_f32[0], *(float *)&camera_int_2f401c, vector_16.m128_f32[0], *(float *)&amount_23);
                            vector_102 = vector_18;
                            value_27 = 0;
                            current_vehicle_size_scale_6.m128_i32[0] = LOW32(cosine_radians_3);
                            rotate_quaternion_about_axis(buffer_3, &camera_block_2f3ff0, cosine_radians_3);
                            value_28 = vector_102.m128_i32[0];
                            while (value_27 != 3) {
                                vector_100.m256_f32[value_27] = (float)(*(float *)&value_28 * (float)(vector_100.m256_f32[value_27] -
                                                                                                      *(float *)&buffer_3[4 * value_27])) +
                                                                *(float *)&buffer_3[4 * value_27];
                                ++value_27;
                            }
                            *(uint64 *)&amount_28 = LOW32(vector_100.m256_f32[3]);
                            *(uint64 *)&amount_23 = LOW32(vector_100.m256_f32[6]);
                            vector_19.m128_u64[0] = LOW32(vector_100.m256_f32[5]);
                            vector_19.m128_f32[0] = vector_100.m256_f32[5] - *(float *)&buffer_3[20];
                            *(float *)&amount_23 = vector_100.m256_f32[6] - *(float *)&buffer_3[24];
                            *(float *)&amount_28 = vector_100.m256_f32[3] - *(float *)&buffer_3[12];
                            wrap_angle_signed(amount_28);
                            value_29 = LOW32(amount_28);
                            LOW32(amount_28) = vector_19.m128_i32[0];
                            wrap_angle_signed(*(double *)vector_19.m128_u64);
                            vector_19.m128_i32[0] = value_29;
                            vector_19.m128_i32[1] = value_30;
                            value_1 = value_26;
                            value_31 = LOW32(amount_28);
                            vector_20.m128_u64[0] = vector_19.m128_u64[0];
                            vector_20.m128_i32[2] = value_31;
                            vector_19.m128_i32[0] = value_28;
                            vector_19.m128_i32[1] = value_28;
                            vector_19.m128_i32[2] = value_28;
                            vector_19.m128_i32[3] = value_28;
                            vector_20.m128_i32[3] = LOW32(amount_23);
                            *(Vec128 *)&vector_100.m256_f32[3] = v_fmadd213ps(vector_19, vector_20, vector_21);
                            *(uint64 *)&cosine_radians_3 = current_vehicle_size_scale_6.m128_u32[0];
                        }
                        rotate_quaternion_about_axis(&camera_block_2f3fd4, &vector_100, cosine_radians_3);
                        if (value_23 || *(float *)&camera_int_2f4020 < 1.0) {
                            *(uint64 *)&amount_29 = LOW32(vector_100.m256_f32[3]);
                            *(uint64 *)&cosine_radians_4 = LOW32(vector_100.m256_f32[3]);
                            sine_radians(vector_100.m256_f32[3], cosine_radians_3);
                            cosine_radians_5 = cosine_radians_4;
                            *(float *)&cosine_radians_4 =
                                ((double (*)())cosine_radians)(amount_29, cosine_radians_4, *(float *)&amount_29, amount_23);
                            *(uint64 *)&amount_30 = LOW32(vector_100.m256_f32[4]);
                            LOW32(amount_29) = LOW32(cosine_radians_4);
                            sine_radians(vector_100.m256_f32[4], cosine_radians_5);
                            HIGH32(cosine_radians_4) = HIGH32(amount_30);
                            *(float *)&cosine_radians_4 =
                                ((double (*)())cosine_radians)(amount_30, cosine_radians_5, *(float *)&cosine_radians_4, amount_30);
                            cosine_radians_6 = cosine_radians_4;
                            *(float *)&cosine_radians_4 = vector_100.m256_f32[5];
                            sine_radians(vector_100.m256_f32[5], cosine_radians_5);
                            amount_31 = *(float *)&cosine_radians_4;
                            *(float *)&cosine_radians_4 =
                                ((double (*)())cosine_radians)(amount_32, cosine_radians_5, *(float *)&amount_29, cosine_radians_6);
                            value_32 = 0;
                            current_portal_view_frame_2.m256_f32[0] = (float)(*(float *)&amount_29 * *(float *)&cosine_radians_4) -
                                                                      (float)((float)(*(float *)&cosine_radians_5 * amount_33) * amount_31);
                            current_portal_view_frame_2.m256_f32[1] = (float)(*(float *)&cosine_radians_5 * *(float *)&cosine_radians_4) +
                                                                      (float)((float)(*(float *)&amount_29 * amount_33) * amount_31);
                            current_portal_view_frame_2.m256_f32[2] = AS_FLOAT(LOW32(cosine_radians_6) ^ 0x80000000) * amount_31;
                            current_portal_view_frame_2.m256_f32[3] =
                                AS_FLOAT(LOW32(cosine_radians_5) ^ 0x80000000) * *(float *)&cosine_radians_6;
                            current_portal_view_frame_2.m256_f32[4] = *(float *)&amount_29 * *(float *)&cosine_radians_6;
                            current_portal_view_frame_2.m256_f32[5] = amount_33;
                            current_portal_view_frame_2.m256_f32[6] =
                                (float)(amount_31 * *(float *)&amount_29) +
                                (float)((float)(*(float *)&cosine_radians_5 * amount_33) * *(float *)&cosine_radians_4);
                            current_portal_view_frame_2.m256_f32[7] =
                                (float)(*(float *)&cosine_radians_5 * amount_31) -
                                (float)((float)(*(float *)&amount_29 * amount_33) * *(float *)&cosine_radians_4);
                            *(float *)&wide_17 = *(float *)&cosine_radians_6 * *(float *)&cosine_radians_4;
                            amount_34 = *(float *)&camera_world_scale;
                            while (value_32 != 3) {
                                *(float *)(value_1 + 4 * value_32 + 384) = current_portal_view_frame_2.m256_f32[value_32];
                                *(float *)(value_1 + 4 * value_32 + 400) = current_portal_view_frame_2.m256_f32[value_32 + 3];
                                *(float *)(value_1 + 4 * value_32 + 416) = current_portal_view_frame_2.m256_f32[value_32 + 6];
                                *(float *)(value_1 + 4 * value_32 + 432) = (float)(amount_34 * vector_100.m256_f32[value_32]) +
                                                                           *((float *)&camera_target_vehicle[13] + value_32 + 1);
                                ++value_32;
                            }
                            dot_product_3d_2 = dot_product_3d_10;
                            AT(uint32, value_1, 444) = HIGH32(camera_block_2f400c);
                            AT(float, value_1, 464) = minf(dot_product_3d_2 * vector_100.m256_f32[6], 130.0);
                        }
                        goto LABEL_103;
                    }
                LABEL_98:
                    rotate_quaternion_about_axis(&camera_block_2f3fd4, &vector_99, AS_DOUBLE(camera_int_2f401c));
                    camera_byte_2f4060 = value_16;
                    camera_short_2f405e = 256;
                    camera_int_2f4020 = 1065353216;
                    goto LABEL_99;
                }
                if (sqrtf((float)(vector_99.m256_f32[0] * vector_99.m256_f32[0]) +
                          (float)(vector_99.m256_f32[1] * vector_99.m256_f32[1])) <= 60.0) {
                    if (HIGH8(camera_short_2f405e))
                        goto LABEL_99;
                    goto LABEL_98;
                }
            LABEL_102:
                HIGH8(camera_short_2f405e) = 0;
                is_follow_camera_active = 0;
                goto LABEL_103;
            }
            *(uint64 *)&buffer_4[16] = 0;
            is_follow_camera_active = 0;
        } else {
            *(uint64 *)&buffer_4[16] = 0;
            camera_block_2f400c = AT(uint128, arctangent, 112);
        }
        amount_21 = 0.0;
        goto LABEL_89;
    }
    *(uint32 *)&buffer_4[8] = 0;
    *(uint64 *)buffer_4 = 0;
    if (int_2f3f64 == 2 && (uint32)(camera_preset_index - 1) < 4) {
        value_12 = 12LL * (uint32)camera_preset_index;
        *(uint64 *)buffer_4 = *(uint64 *)((char *)&camera_data_27cde0 + value_12 - 12);
        *(float *)&buffer_4[8] = *(float *)((char *)&camera_data_27cde0 + value_12 - 4) + -1.0;
    }
    for (m = 0; m != 12; m += 4)
        *(float *)((char *)&camera_smoothed_values + m) =
            (float)((float)(*(float *)&buffer_4[m] - *(float *)((char *)&camera_smoothed_values + m)) * 0.1) +
            *(float *)((char *)&camera_smoothed_values + m);
    amount_18 = *(float *)&camera_world_scale;
    amount_19 = *((float *)&camera_smoothed_values + 1);
    value_13 = 0;
    amount_20 = *(float *)&camera_world_scale * *(float *)&camera_smoothed_values;
    while (value_13 != 3) {
        *(float *)(value_1 + 4 * value_13 + 432) =
            *(float *)(value_1 + 4 * value_13 + 432) - (float)(amount_20 * *(float *)(value_1 + 4 * value_13 + 400));
        ++value_13;
    }
    value_14 = 0;
    AT(float, value_1, 440) = (float)(amount_18 * amount_19) + AT(float, value_1, 440);
    AT(float, value_1, 464) = (float)(*(float *)&int_2f3f58 + 1.0) * AT(float, value_1, 464);
    while (value_14 != 3) {
        *(float *)(value_1 + 4 * value_14 + 432) =
            *(float *)(value_1 + 4 * value_14 + 432) - (float)(*(float *)(value_1 + 4 * value_14 + 400) * *(float *)&dive_aim_offsets);
        ++value_14;
    }
    AT(float, value_1, 440) = *((float *)&dive_aim_offsets + 1) + AT(float, value_1, 440);
LABEL_103:
    pointer_6 = buffer_4;
    value_22 = value_1 + 384;
    if ((camera_view_mode & 0xFFFFFFFB) != 1)
        goto LABEL_223;
    if (!camera_view_setup_step)
        goto LABEL_223;
    pool_object = get_pool_object_by_handle(((int *)&camera_working_data)[0]);
    if (!pool_object)
        goto LABEL_223;
    pool_object_2 = pool_object;
    if (camera_view_mode != 5) {
        move_free_camera(value_1 + 400, AS(vec_f4, (*(uint64 *)GAME_EB9961C)));
        write_camera_transform(pool_object_2, (int128 *)(value_1 + 384), &free_camera_position_xy);
        int_2d8010 = menu_frame_counter;
        goto LABEL_223;
    }
    if (!is_load_stage_reached()) {
        update_drone_flight((int64 *)pool_object_2);
        goto LABEL_223;
    }
    current_sky_flight_elapsed_seconds = sky_flight_elapsed_seconds;
    if (sky_flight_stage[0] == 9 && (*(uint64 *)GAME_EB9961C) > 0.0 && !is_game_input_blocked) {
        current_vehicle_size_scale_6.m128_i32[0] = (*(uint64 *)GAME_EB9961C);
        dot_product_3d_10 = *(float *)&sky_flight_elapsed_seconds;
        if (is_in_first_person_view())
            *(float *)&current_sky_flight_elapsed_seconds = dot_product_3d_10;
        else
            *(float *)&current_sky_flight_elapsed_seconds = dot_product_3d_10 + minf(current_vehicle_size_scale_6.m128_f32[0], 0.1);
    }
    if ((sky_flight_target_status == 1 || sky_flight_target_status == 2) &&
        *(float *)&current_sky_flight_elapsed_seconds > *(float *)&sky_flight_descent_time)
        current_sky_flight_elapsed_seconds = sky_flight_descent_time;
    if (*(float *)&current_sky_flight_elapsed_seconds > *(float *)&sky_flight_end_time)
        current_sky_flight_elapsed_seconds = sky_flight_end_time;
    dot_product_3d_10 = *(float *)&current_sky_flight_elapsed_seconds;
    sky_flight_elapsed_seconds = current_sky_flight_elapsed_seconds;
    vector_22.m128_i32[0] = 1107296256;
    vector_22.m128_i32[1] = 1107296256;
    vector_22.m128_i32[2] = 1107296256;
    vector_22.m128_i32[3] = 1107296256;
    current_sky_camera_path_index = sky_camera_path_index;
    *(uint64 *)buffer_3 =
        v_fmadd213ps(vector_22, v_cvtdq2ps((Vec128)v_pmovsxwd((Vec128)AT(uint32, value_1, 444))), (Vec128)AT(uint64, value_1, 432))
            .m128_u64[0];
    *(uint32 *)&buffer_3[8] = AT(uint32, value_1, 440);
    LOW32(value_95) = AT(uint32, value_1, 464);
    amount_38 = *(float *)&current_sky_flight_elapsed_seconds - get_flight_stage_weight(sky_camera_path_index);
    if (amount_38 >= 0.0) {
        vector_98.m128_f32[0] = amount_38;
        smootherstep_3 = AS(double, smootherstep(AS(vec_f4, amount_38 / 3.5999999)));
        vector_102.m128_i32[0] = LOW32(smootherstep_3);
        vector_94.m128_f32[0] = vector_98.m128_f32[0] + -3.5999999;
        vector_101.m128_f32[0] = (float)(vector_98.m128_f32[0] + -3.5999999) / 7.5999999;
        smootherstep_4 = AS(double, smootherstep(AS(vec_f4, (float)(vector_101.m128_f32[0] + -0.14) / 0.86000001)));
        LOW32(text_6) = LOW32(smootherstep_4);
        *(uint64 *)vector_99.m256_f32 = 0;
        vector_99.m256_f32[2] = 0.51999998;
        current_vehicle_size_scale_6.m128_i32[0] = LOW32(ymmword_2D8E8C.m256_f32[2]);
        amount_124 = ymmword_2D8E6C.m256_f32[7];
        vector_95.m128_i32[0] = LOW32(ymmword_2D8E8C.m256_f32[0]);
        smootherstep_5 = AS(double, smootherstep(AS(vec_f4, vector_101.m128_f32[0] / 0.44999999)));
        amount_125 = *(float *)&smootherstep_5;
        vector_97.m128_i32[0] = LOW32(ymmword_2D8E8C.m256_f32[4]);
        smootherstep_6 =
            AS(double, smootherstep(AS(vec_f4, (float)(vector_101.m128_f32[0] + -0.5) + (float)(vector_101.m128_f32[0] + -0.5))));
        amount_41 = *(float *)&smootherstep_6;
        vector_23 = (Vec128)0x3EE66666u;
        vector_23.m128_f32[0] = 0.44999999 * vector_102.m128_f32[0];
        amount_42 = amount_124 - v_andnps(v_cmpltss((Vec128)0, (Vec128)current_vehicle_size_scale_6.m128_u32[0]), vector_23).m128_f32[0];
        if (current_vehicle_size_scale_6.m128_f32[0] <= 0.0)
            vector_97.m128_i32[0] = 1057971241;
        amount_43 =
            (float)((float)(3.2 - (float)((float)((float)(vector_95.m128_f32[0] - amount_42) * amount_125) + amount_42)) * amount_41) +
            (float)((float)((float)(vector_95.m128_f32[0] - amount_42) * amount_125) + amount_42);
        if (current_vehicle_size_scale_6.m128_f32[0] > 0.0)
            amount_44 = ymmword_2D8E8C.m256_f32[3];
        else
            amount_44 = (float)(vector_102.m128_f32[0] * -0.2) * ymmword_2D8E6C.m256_f32[6];
        compute_orbit_offset(
            current_portal_view_frame_2.m256_f32,
            (float)(amount_44 * (float)(1.0 - *(float *)&text_6)) +
                (float)(*(float *)&text_6 * (float)((float)(ymmword_2D8E6C.m256_f32[6] * 3.1415927) + ymmword_2D8E6C.m256_f32[5])),
            amount_43, (float)(*(float *)&text_6 * (float)(0.62 - vector_97.m128_f32[0])) + vector_97.m128_f32[0]);
        if (current_vehicle_size_scale_6.m128_f32[0] > 0.0) {
            smootherstep_7 = AS(double, smootherstep(AS(vec_f4, vector_101.m128_f32[0] / 0.40000001)));
            for (n = 0; n != 3; ++n)
                vector_99.m256_f32[n] = (float)((float)(1.0 - *(float *)&smootherstep_7) *
                                                (float)(*(float *)&sky_flight_stage[n + 388] - vector_99.m256_f32[n])) +
                                        vector_99.m256_f32[n];
        }
        for (ii = 0; ii != 3; ++ii) {
            amount_45 = vector_99.m256_f32[ii];
            *((uint32 *)&value_99 + ii) = 0;
            vector_100.m256_f32[ii] = amount_45 - current_portal_view_frame_2.m256_f32[ii];
        }
        normalize_path_vector(vector_100.m256_f32);
        amount_46 = current_vehicle_size_scale_6.m128_f32[0];
        amount_47 = 1.0 - vector_102.m128_f32[0];
        for (jj = 35; jj != 38; ++jj) {
            amount_48 = 0.0;
            if (amount_46 > 0.0)
                amount_48 = amount_47 * (float)(0.5 * vector_98.m128_f32[jj + 1]);
            *(float *)&buffer_3[4 * jj + 36] =
                (float)(*(float *)&((int *)&camera_working_data)[jj] + *((float *)&value_93 + jj)) - amount_48;
        }
        build_camera_axes(buffer_4, vector_100.m256_f32, 0.0);
        amount_122 = (float)((float)(50.0 - ymmword_2D8E8C.m256_f32[1]) * *(float *)&text_6) + ymmword_2D8E8C.m256_f32[1];
        if (vector_98.m128_f32[0] <= 3.5999999)
            goto LABEL_213;
        smootherstep_8 = AS(double, smootherstep(AS(vec_f4, (float)(vector_94.m128_f32[0] + -3.04) / 4.5599999)));
        for (kk = 0; kk != 12; kk += 4LL) {
            *(float *)&buffer_4[kk + 48] =
                (float)(*(float *)&smootherstep_8 * (float)(*(float *)&buffer_3[kk] - *(float *)&buffer_4[kk + 48])) +
                *(float *)&buffer_4[kk + 48];
            wide_5 = *(uint32 *)&buffer_4[kk + 32];
            current_portal_view_frame_2.m256_f32[kk / 4] =
                (float)(*(float *)&smootherstep_8 * (float)(*(float *)(value_1 + kk + 400) - *(float *)&buffer_4[kk + 16])) +
                *(float *)&buffer_4[kk + 16];
            vector_99.m256_f32[kk / 4] =
                (float)(*(float *)&smootherstep_8 * (float)(*(float *)(value_1 + kk + 416) - *(float *)&wide_5)) + *(float *)&wide_5;
        }
        if (*(float *)&smootherstep_8 < 1.0 && (current_vehicle_size_scale_6.m128_i32[0] = LOW32(smootherstep_8),
                                                normalize_path_vector_2 = normalize_path_vector(current_portal_view_frame_2.m256_f32),
                                                *(float *)&normalize_path_vector_2 >= 0.050000001)) {
            value_35 = 0;
            vector_101 = (Vec128) * (uint64 *)&current_portal_view_frame_2.m256_f32[1];
            vector_102 = (Vec128)LOW32(current_portal_view_frame_2.m256_f32[0]);
            amount_53 = -(float)((float)(current_portal_view_frame_2.m256_f32[2] * vector_99.m256_f32[2]) +
                                 (float)((float)(current_portal_view_frame_2.m256_f32[0] * vector_99.m256_f32[0]) +
                                         (float)(current_portal_view_frame_2.m256_f32[1] * vector_99.m256_f32[1])));
            while (value_35 != 3) {
                vector_99.m256_f32[value_35] =
                    (float)(amount_53 * current_portal_view_frame_2.m256_f32[value_35]) + vector_99.m256_f32[value_35];
                ++value_35;
            }
            normalize_path_vector(vector_99.m256_f32);
            value_36 = 0;
            HIGH32(value_37) = vector_102.m128_i32[0];
            vector_25.m128_i32[0] = LOW32(vector_99.m256_f32[2]);
            vector_25.m128_i32[1] = LOW32(vector_99.m256_f32[2]);
            vector_25.m128_i32[2] = (uint128) * (uint64 *)&vector_99.m256_f32[1] >> 96;
            vector_25.m128_i32[3] = vector_25.m128_i32[2];
            vector_24 = vector_25;
            LOW32(value_37) = vector_101.m128_i32[1];
            vector_24.m128_i32[1] = LOW32(vector_99.m256_f32[0]);
            value_38 =
                v_fmsub213ps(vector_24, vector_101, v_mulps((Vec128)value_37, (Vec128) * (uint64 *)&vector_99.m256_f32[1])).m128_u64[0];
            amount_54 = current_vehicle_size_scale_6.m128_f32[0];
            *(uint64 *)vector_100.m256_f32 = value_38;
            vector_100.m256_f32[2] =
                (float)(vector_102.m128_f32[0] * vector_99.m256_f32[1]) - (float)(vector_101.m128_f32[0] * vector_99.m256_f32[0]);
            while (value_36 != 3) {
                wide_6 = LOW32(current_portal_view_frame_2.m256_f32[value_36]);
                wide_7 = LOW32(vector_99.m256_f32[value_36]);
                *(float *)&buffer_4[4 * value_36] = vector_100.m256_f32[value_36];
                *(uint32 *)&buffer_4[4 * value_36 + 16] = wide_6;
                *(uint32 *)&buffer_4[4 * value_36++ + 32] = wide_7;
            }
            amount_52 = (float)((float)(*(float *)&value_95 - amount_122) * amount_54) + amount_122;
        } else {
            for (mm = 0; mm != 12; ++mm)
                *(uint32 *)&buffer_4[4 * mm] = *(uint32 *)(value_1 + 384 + 4 * mm);
            amount_52 = *(float *)&value_95;
        }
    } else {
        vector_102.m128_f32[0] = amount_38 + 9.0;
        smootherstep_2 = AS(double, smootherstep(AS(vec_f4, (float)(amount_38 + 9.0) / 6.2999997)));
        current_vehicle_size_scale_6.m128_i32[0] = LOW32(smootherstep_2);
        evaluate_camera_path_pose(current_sky_camera_path_index, buffer_4, *(float *)&sky_flight_heading + 3.1415927,
                                  AS_DOUBLE((uint64)LOW32(dot_product_3d_10)));
        if (current_vehicle_size_scale_6.m128_f32[0] <= 0.0 || *((float *)&sky_flight_heading + 1) > 0.0)
            goto LABEL_213;
        amount_39 = ymmword_2D8E8C.m256_f32[2];
        for (nn = 0; nn != 3; ++nn) {
            if (amount_39 <= 0.0) {
                amount_40 = 0.51999998;
                if (nn != 2)
                    amount_40 = 0.0;
            } else {
                amount_40 = *(float *)&sky_flight_stage[nn + 388];
            }
            current_portal_view_frame_2.m256_f32[nn] =
                (float)(amount_40 + *(float *)&((int *)&camera_working_data)[nn + 35]) - *(float *)&buffer_4[nn * 4 + 48];
        }
        normalize_path_vector(current_portal_view_frame_2.m256_f32);
        amount_49 = current_vehicle_size_scale_6.m128_f32[0];
        value_33 = *(uint32 *)&buffer_4[8];
        amount_50 = *(float *)&buffer_4[24];
        value_34 = 0;
        amount_51 = 1.0 - current_vehicle_size_scale_6.m128_f32[0];
        while (value_34 != 3) {
            current_portal_view_frame_2.m256_f32[value_34] = (float)(amount_51 * *(float *)&buffer_4[4 * value_34 + 16]) +
                                                             (float)(amount_49 * current_portal_view_frame_2.m256_f32[value_34]);
            ++value_34;
        }
        current_vehicle_size_scale_6.m128_f32[0] =
            amount_51 * (float)(AS_FLOAT(value_33 ^ 0x80000000) / sqrtf((float)(1.0 - (float)(amount_50 * amount_50)) + 0.000001));
        normalize_path_vector(current_portal_view_frame_2.m256_f32);
        build_camera_axes(buffer_4, current_portal_view_frame_2.m256_f32, current_vehicle_size_scale_6.m128_f32[0]);
        vector_101.m128_f32[0] = amount_122;
        current_vehicle_size_scale_6.m128_f32[0] = ymmword_2D8E8C.m256_f32[1] - amount_122;
        smootherstep_9 = AS(double, smootherstep(AS(vec_f4, vector_102.m128_f32[0] / 9.0)));
        amount_52 = (float)(*(float *)&smootherstep_9 * current_vehicle_size_scale_6.m128_f32[0]) + vector_101.m128_f32[0];
    }
    amount_122 = amount_52;
LABEL_213:
    value_39 = 0;
    drone_position_z = value_98;
    drone_position_xy = *(uint64 *)&buffer_4[48];
    drone_velocity_z = value_100;
    drone_velocity_xy = value_99;
    while (value_39 != 9) {
        *((uint32 *)&fpv_drone_data + value_39 + 10) = *(uint32 *)&buffer_4[4 * (uint8)(value_39 + (uint8)value_39 / 3u)];
        ++value_39;
    }
    amount_55 = 0.0;
    if (ymmword_2D8E8C.m256_f32[2] <= 0.0 && !sky_flight_target_status) {
        vector_102.m128_f32[0] = dot_product_3d_10 - *(float *)&sky_flight_descent_time;
        smootherstep_10 =
            AS(double, smootherstep(AS(vec_f4, (float)((float)(dot_product_3d_10 - *(float *)&sky_flight_descent_time) + 6.0) * 0.25)));
        current_vehicle_size_scale_6.m128_i32[0] = LOW32(smootherstep_10);
        smootherstep_11 = AS(double, smootherstep(AS(vec_f4, (float)((float)(vector_102.m128_f32[0] + -3.5999999) + -1.9) / 3.8)));
        amount_55 = (float)((float)(1.0 - *(float *)&smootherstep_11) * current_vehicle_size_scale_6.m128_f32[0]) / 100.0;
    }
    current_vehicle_size_scale_6.m128_f32[0] = amount_55;
    draw_camera_light(0xFFD2B0u, -0.60000002, 0.94999999, 4.0, amount_55 * (float)camera_int_2cb4b0);
    draw_camera_light(0x6FB4FFu, 2.5, 1.15, 3.0, (float)camera_int_2cb4b4 * current_vehicle_size_scale_6.m128_f32[0]);
    write_camera_transform(pool_object_2, (int128 *)buffer_4, (int64)&buffer_4[48]);
    wide_8 = LOW32(dot_product_3d_10);
    AT(float, pool_object_2, 112) = amount_122;
    if (*(float *)&wide_8 >= *(float *)&sky_flight_end_time && sky_flight_stage[0] == 9)
        is_sky_camera_updating = 1;
    value_22 = value_1 + 384;
LABEL_223:
    value_40 = 0;
    value_41 = value_22;
    while (value_40 != 9) {
        vector_100.m256_f32[value_40 + 2] = AT(float, value_41, 8);
        value_42 = *(uint64 *)value_41;
        value_41 += 16;
        *(uint64 *)&vector_100.m256_f32[value_40] = value_42;
        value_40 += 3;
    }
    get_world_position(value_1 + 432, (int64)&wide_19 + 4);
    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    amount_123 = 0.0;
    text_5 = 0;
    if (!game_global_pointer || (get_world_position(game_global_pointer + 112, &text_5), !(uint8)portal_view_blend_flags)) {
        camera_byte_2cb4d0 = -1;
        portal_view_roll_amount = 0;
        is_portal_view_passing = 0;
        portal_view_frame = vector_100;
        *(uint128 *)&portals_int_2f2050 = wide_19;
        LOW8(portal_view_blend_flags) = 0;
        portal_blend_offset = text_5;
        int_2f208c = LOW32(amount_123);
        goto LABEL_408;
    }
    value_95 = value_22;
    value_43 = 0;
    value_45 = BYTE2(portal_view_blend_flags);
    value_44 = BYTE1(portal_view_blend_flags);
    vector_102.m128_i32[0] = (*(uint64 *)GAME_EB9961C);
    wide_16 = 0u;
    memset(&vector_93, 0, sizeof(vector_93));
    amount_56 = 0.0;
    while (value_43 <= 2 && !*(uint16 *)((char *)&portal_view_blend_flags + 1)) {
        amount_57 = *((float *)&text_5 + value_43) - *((float *)&portal_view_spring_state + value_43 + 26);
        ++value_43;
        amount_56 = (float)(amount_57 * amount_57) + amount_56;
    }
    if (amount_56 > 9.0) {
        amount_123 = *(float *)&int_2f21e8;
        text_5 = long_2f21e0;
    }
    value_46 = 1;
    if ((uint8)right_stick_x >= 0x6Cu && (uint8)right_stick_x <= 0x94u && (uint8)right_stick_y >= 0x6Cu)
        value_46 = (uint8)right_stick_y >= 0x95u;
    value_94 = value_1;
    LOW8(text_6) = BYTE2(portal_view_blend_flags);
    wide_17 = *(uint128 *)&portals_int_2f2050;
    current_portal_view_frame_2 = portal_view_frame;
    if (BYTE1(portal_view_blend_flags) && value_46 && dot_product_3d(&ymmword_2F2060.m256_f32[3], &vector_100.m256_f32[3]) > 0.98500001) {
        vector_101.m128_u64[0] = (uint64)&vector_100.m256_f32[6];
        if (dot_product_3d(&ymmword_2F2060.m256_f32[6], &vector_100.m256_f32[6]) > 0.98500001) {
            current_portal_view_frame = &current_portal_view_frame_2;
            for (i1 = 0; i1 != 3; ++i1) {
                dot_product_3d_10 = dot_product_3d(&ymmword_2F2030.m256_f32[3 * i1], ymmword_2F2060.m256_f32);
                current_vehicle_size_scale_6.m128_i32[0] = dot_product_3d(&ymmword_2F2030.m256_f32[3 * i1], &ymmword_2F2060.m256_f32[3]);
                dot_product_3d_3 = dot_product_3d(&ymmword_2F2030.m256_f32[3 * i1], &ymmword_2F2060.m256_f32[6]);
                amount_58 = current_vehicle_size_scale_6.m128_f32[0];
                dot_product_3d_4 = dot_product_3d_10;
                for (i2 = 0; i2 != 3; ++i2)
                    current_portal_view_frame->m256_f32[i2] =
                        (float)(dot_product_3d_3 * vector_100.m256_f32[i2 + 6]) +
                        (float)((float)(dot_product_3d_4 * vector_100.m256_f32[i2]) + (float)(amount_58 * vector_100.m256_f32[i2 + 3]));
                current_portal_view_frame = (Vec256 *)((char *)current_portal_view_frame + 12);
            }
            value_45 = (char)text_6;
        }
    } else {
        vector_101.m128_u64[0] = (uint64)&vector_100.m256_f32[6];
    }
    BYTE1(portal_view_blend_flags) = (value_44 < 0xC8u) + value_44;
    camera_int_2f2080 = wide_19;
    current_vehicle_size_scale_5 = (Vec128)0x3DCCCCCDu;
    current_vehicle_size_scale_5.m128_i32[0] = minf(0.1, vector_102.m128_f32[0]);
    vector_26 = v_cmpltss((Vec128)vector_102.m128_u32[0], (Vec128)0);
    camera_block_2f2060 = vector_100;
    dot_product_3d_10 = *((float *)&block_2f20a4 + 3);
    if (*((float *)&block_2f20a4 + 3) <= 0.0) {
        current_vehicle_size_scale_6 = current_vehicle_size_scale_5;
        vector_102 = vector_26;
        vector_28 = (Vec128)LOW32(current_portal_view_frame_2.m256_f32[2]);
        vector_98.m128_f32[0] = (float)(current_portal_view_frame_2.m256_f32[2] * vector_100.m256_f32[2]) +
                                (float)((float)(current_portal_view_frame_2.m256_f32[0] * vector_100.m256_f32[0]) +
                                        (float)(current_portal_view_frame_2.m256_f32[1] * vector_100.m256_f32[1]));
        vector_28.m128_f32[0] = dot_product_3d(&current_portal_view_frame_2.m256_f32[3], &vector_100.m256_f32[3]);
        vector_98.m128_f32[0] = vector_28.m128_f32[0] + vector_98.m128_f32[0];
        vector_28.m128_f32[0] = dot_product_3d(&current_portal_view_frame_2.m256_f32[6], (float *)vector_101.m128_u64[0]);
        vector_29 = (Vec128)0x3F000000u;
        vector_26 = vector_102;
        vector_28.m128_f32[0] = (float)((float)(vector_28.m128_f32[0] + vector_98.m128_f32[0]) + -1.0) * 0.5;
        vector_29.m128_f32[0] = (float)(vector_28.m128_f32[0] * -0.2) + 0.5;
        vector_30.m128_i32[0] = 1069547520;
        vector_30.m128_i32[1] = 1069547520;
        vector_30.m128_i32[2] = 1069547520;
        vector_30.m128_i32[3] = 1069547520;
        vector_27 = v_blendvps(vector_29, vector_30, v_cmpltss((Vec128)0x3F59999Au, vector_28));
        current_vehicle_size_scale_5 = current_vehicle_size_scale_6;
        camera_int_2f20b4 = vector_27.m128_i32[0];
    } else {
        vector_27 = (Vec128)(uint32)camera_int_2f20b4;
    }
    vector_102 = vector_27;
    vector_98 = v_andnps(vector_26, current_vehicle_size_scale_5);
    *(uint64 *)&amount_59 = LOW32(dot_product_3d_10);
    *(float *)&amount_59 = dot_product_3d_10 / vector_27.m128_f32[0];
    smoothstep_clamped_2 = smoothstep_clamped(AS(vec_f4, amount_59));
    current_vehicle_size_scale_6.m128_i32[0] = LOW32(smoothstep_clamped_2);
    value_47 = DWORD1(block_2f20a4);
    amount_121 = *((float *)&block_2f20a4 + 1);
    if (dot_product_3d_10 > 0.0 || *((float *)&block_2f20a4 + 1) > 0.0 ||
        (vector_101.m128_i32[0] = 0, value_45 == 0 && camera_byte_2f2111 != 0)) {
        *(uint64 *)&amount_60 = LOW32(dot_product_3d_10);
        *(float *)&amount_60 = (float)(dot_product_3d_10 + vector_98.m128_f32[0]) / vector_102.m128_f32[0];
        smoothstep_clamped_3 = smoothstep_clamped(AS(vec_f4, amount_60));
        value_47 = LOW32(amount_121);
        vector_101.m128_i32[0] = LOW32(smoothstep_clamped_3);
    }
    wide_9 = HIGH32(portal_blend_offset);
    vector_102 = (Vec128)(uint64)text_5;
    text_3 = text_5;
    amount_124 = *(float *)&portal_blend_offset;
    wide_10 = (uint32)int_2f208c;
    portal_blend_offset = text_5;
    vector_95.m128_i32[0] = wide_9;
    int_2f208c = LOW32(amount_123);
    value_48 = 0;
    vector_97.m128_f32[0] = amount_123;
    amount_125 = *(float *)&wide_10;
    amount_120 = amount_123 + 0.40000001;
    while (value_48 != 3) {
        *((float *)&text_4 + value_48) = *((float *)&wide_19 + value_48 + 1) - *((float *)&text_5 + value_48);
        ++value_48;
    }
    HIGH32(amount_61) = HIGH32(value_47);
    *(float *)&amount_61 = *(float *)&value_47 / 1.5;
    smoothstep_clamped_4 = smoothstep_clamped(AS(vec_f4, amount_61));
    dot_product_3d_5 = *(float *)&smoothstep_clamped_4;
    dot_product_3d_10 = *(float *)&smoothstep_clamped_4;
    vector_94 = v_movshdup(vector_102);
    vector_31 = (Vec128)vector_101.m128_u32[0];
    vector_31.m128_f32[0] = (float)(vector_101.m128_f32[0] - current_vehicle_size_scale_6.m128_f32[0]) /
                            (float)(1.0 - current_vehicle_size_scale_6.m128_f32[0]);
    vector_32.m128_i32[0] = 1065353216;
    vector_32.m128_i32[1] = 1065353216;
    vector_32.m128_i32[2] = 1065353216;
    vector_32.m128_i32[3] = 1065353216;
    amount_62 =
        v_blendvps(vector_32, vector_31, v_cmpltss((Vec128)current_vehicle_size_scale_6.m128_u32[0], (Vec128)0x3F800000u)).m128_f32[0];
    if (amount_62 >= 1.0) {
        *(uint128 *)&buffer_4[32] = wide_19;
        *(Vec256 *)buffer_4 = vector_100;
        for (i3 = 9; i3 != 12; ++i3)
            *(float *)&buffer_4[4 * i3] = (float)(0.0 * (float)(vector_100.m256_f32[i3] - current_portal_view_frame_2.m256_f32[i3])) +
                                          current_portal_view_frame_2.m256_f32[i3];
    } else {
        pointer_7 = buffer_3;
        for (i4 = 0; i4 != 3; ++i4) {
            amount_63 = current_portal_view_frame_2.m256_f32[i4];
            amount_64 = current_portal_view_frame_2.m256_f32[i4 + 3];
            amount_65 = current_portal_view_frame_2.m256_f32[i4 + 6];
            for (i5 = 0; i5 != (Vec256 *)((char *)0x0LL + 3); i5 = (Vec256 *)((char *)i5 + 1))
                *(float *)&pointer_7[4 * (uint64)i5] = (float)(amount_65 * vector_100.m256_f32[(uint64)i5 + 6]) +
                                                       (float)((float)(amount_63 * vector_100.m256_f32[(uint64)i5]) +
                                                               (float)(amount_64 * vector_100.m256_f32[(uint64)i5 + 3]));
            pointer_7 += 12;
        }
        vector_33 = (Vec128) * (uint32 *)buffer_3;
        vector_33.m128_f32[0] = (float)(*(float *)buffer_3 + *(float *)&buffer_3[16]) + *(float *)&buffer_3[32];
        if (vector_33.m128_f32[0] <= 0.0) {
            value_49 = (uint32)(*(float *)&buffer_3[16] <= *(float *)&buffer_3[32]) + 1;
            if (*(float *)buffer_3 > *(float *)&buffer_3[16])
                value_49 = 2 * (uint32)(*(float *)buffer_3 <= *(float *)&buffer_3[32]);
            value_50 = (uint32)(value_49 + 1);
            if ((uint32)value_49 == 2)
                value_50 = 0;
            value_51 = ((int)value_49 + 2) % 3u;
            vector_45 = (Vec128)0x40800000u;
            vector_46.m128_i32[0] = 948216499;
            vector_46.m128_i32[1] = 948216499;
            vector_46.m128_i32[2] = 948216499;
            vector_46.m128_i32[3] = 948216499;
            value_52 = 12 * value_49;
            value_53 = 12 * value_50;
            value_54 = (uint32)(4 * value_49);
            value_55 = 12LL * value_51;
            value_56 = (uint32)(4 * value_50);
            LOW32(i5) = 4 * value_51;
            pointer_8 = &buffer_3[value_52];
            pointer_9 = &buffer_3[value_53];
            pointer_10 = &buffer_3[value_55];
            vector_47 = (Vec128) * (uint32 *)&pointer_8[value_54];
            vector_47.m128_f32[0] =
                (float)((float)(vector_47.m128_f32[0] + 1.0) - *(float *)&pointer_9[value_56]) - *(float *)&pointer_10[(uint32)i5];
            amount_67 = sqrtf(minf(4.0, vector_47.m128_f32[0]));
            vector_45.m128_f32[0] = amount_67 + amount_67;
            vector_47.m128_f32[0] = v_blendvps(vector_45, vector_46, v_cmpltss(vector_47, (Vec128)0x3089705Fu)).m128_f32[0];
            *(float *)((char *)vector_96.m128_f32 + value_54) = vector_47.m128_f32[0] * 0.25;
            vector_96.m128_f32[3] = (float)(*(float *)&pointer_10[value_56] - *(float *)&pointer_9[(uint32)i5]) / vector_47.m128_f32[0];
            *(float *)((char *)vector_96.m128_f32 + value_56) =
                (float)(*(float *)&pointer_9[value_54] + *(float *)&pointer_8[value_56]) / vector_47.m128_f32[0];
            *(float *)((char *)vector_96.m128_f32 + (uint32)i5) =
                (float)(*(float *)&pointer_10[value_54] + *(float *)&pointer_8[(uint32)i5]) / vector_47.m128_f32[0];
            vector_44 = (Vec128)vector_96.m128_u32[3];
        } else {
            vector_34 = vector_33;
            vector_34.m128_f32[0] = vector_33.m128_f32[0] + 1.0;
            vector_35.m128_i32[0] = *(uint32 *)&buffer_3[4];
            vector_35.m128_i32[1] = *(uint32 *)&buffer_3[4];
            vector_35.m128_i32[2] = *(uint32 *)&buffer_3[4];
            vector_35.m128_i32[3] = *(uint32 *)&buffer_3[4];
            vector_36 = v_blendps((Vec128) * (uint32 *)&buffer_3[28], *(Vec128 *)&buffer_3[4], 14);
            vector_36.m128_i32[2] = *(uint32 *)&buffer_3[12];
            amount_66 = sqrtf(vector_34.m128_f32[0]);
            vector_34.m128_f32[0] = amount_66;
            vector_37 = vector_34;
            vector_37.m128_f32[0] = vector_34.m128_f32[0] + vector_34.m128_f32[0];
            vector_38 = v_blendps(vector_37, (Vec128)(*(int128 *)0x241190LL), 14);
            vector_39 = vector_36;
            vector_39.m128_f32[3] = amount_66;
            vector_40 = v_subps(vector_36, v_blendps(vector_35, *(Vec128 *)&buffer_3[20], 3));
            vector_41 = v_shufps(vector_38, vector_38, 64);
            vector_42 = v_mulps(v_blendps(vector_40, v_addps(vector_39, vector_39), 8), vector_41);
            vector_43 = v_blendps(v_divps(vector_40, vector_41), vector_42, 8);
            vector_44 = v_shufps(vector_42, vector_42, 255);
            vector_96 = vector_43;
        }
        LOW32(wide_11) = 0x80000000;
        DWORD1(wide_11) = 0x80000000;
        DWORD2(wide_11) = 0x80000000;
        HIGH32(wide_11) = 0x80000000;
        value_57 = 0;
        amount_68 = 0.0;
        while (value_57 != 4) {
            amount_69 = amount_62;
            if (value_57 != 3)
                amount_69 = 0.0;
            amount_70 = (float)((float)(1.0 - amount_62) * v_blendvps((Vec128)vector_96.m128_u32[value_57],
                                                                      (Vec128)(vector_96.m128_u32[value_57] ^ wide_11),
                                                                      v_cmpltss(vector_44, (Vec128)0LL))
                                                               .m128_f32[0]) +
                        amount_69;
            vector_96.m128_f32[value_57] = amount_70;
            amount_68 = (float)(amount_70 * amount_70) + amount_68;
            ++value_57;
        }
        value_58 = 0;
        amount_71 = 1.0 / sqrtf(amount_68);
        while (value_58 != 4) {
            vector_96.m128_f32[value_58] = amount_71 * vector_96.m128_f32[value_58];
            ++value_58;
        }
        pointer_11 = &vector_100;
        value_59 = 0;
        current_vehicle_size_scale_6.m128_i32[0] = vector_96.m128_i32[3];
        while (value_59 != 3) {
            cross_product_16d853(&vector_96, (int64)&vector_100 + 12 * value_59, buffer_1);
            cross_product_16d853(&vector_96, buffer_1, buffer_2);
            amount_72 = current_vehicle_size_scale_6.m128_f32[0];
            for (i6 = 0; i6 != 3; ++i6)
                *(float *)&pointer_6[4 * i6] =
                    (float)(2.0 * (float)((float)(amount_72 * buffer_1[i6]) + *(float *)&buffer_2[i6])) + pointer_11->m256_f32[i6];
            dot_product_3d_5 = dot_product_3d_10;
            pointer_11 = (Vec256 *)((char *)pointer_11 + 12);
            pointer_6 += 12;
            *(float *)&buffer_4[4 * value_59 + 36] =
                (float)(0.0 * (float)(*((float *)&wide_19 + value_59 + 1) - *((float *)&wide_17 + value_59 + 1))) +
                *((float *)&wide_17 + value_59 + 1);
            ++value_59;
        }
    }
    pointer_12 = buffer_3;
    pointer_13 = &vector_100;
    value_60 = 0;
    dot_product_3d_6 = (uint64 *)&text_4;
    wide_18 = *(uint128 *)&buffer_4[32];
    vector_99 = *(Vec256 *)buffer_4;
    current_vehicle_size_scale_6.m128_f32[0] = vector_102.m128_f32[0] - amount_124;
    amount_124 = vector_94.m128_f32[0] - vector_95.m128_f32[0];
    vector_102.m128_f32[0] = vector_97.m128_f32[0] - amount_125;
    while (value_60 != 3) {
        dot_product_3d_7 = dot_product_3d((float *)&text_4, pointer_13->m256_f32);
        dot_product_3d_5 = dot_product_3d_10;
        *(float *)&buffer_2[value_60++ + 3] = dot_product_3d_7;
        pointer_13 = (Vec256 *)((char *)pointer_13 + 12);
    }
    amount_73 = *(float *)&long_2f209c;
    value_61 = value_94;
    value_62 = (char)text_6;
    pointer_14 = &vector_99;
    for (i7 = 0; i7 != 3; ++i7) {
        amount_74 = *((float *)&text_5 + i7);
        i5 = pointer_14;
        value_63 = 0;
        *((float *)&wide_18 + i7 + 1) = amount_74;
        while (value_63 != 3) {
            amount_75 = amount_73 * *((float *)&portal_view_frame + value_63 + 24);
            amount_76 = dot_product_3d_5 * *(float *)&buffer_2[value_63++ + 3];
            amount_74 = (float)((float)((float)((float)(1.0 - dot_product_3d_5) * amount_75) + amount_76) * i5->m256_f32[0]) + amount_74;
            i5 = (Vec256 *)((char *)i5 + 12);
            *((float *)&wide_18 + i7 + 1) = amount_74;
        }
        pointer_14 = (Vec256 *)((char *)pointer_14 + 4);
    }
    if (value_62) {
        pointer_15 = &vector_99;
        for (i8 = 0; i8 != 3; ++i8) {
            amount_77 = *((float *)&text_5 + i8);
            i5 = pointer_15;
            value_64 = 0;
            *((float *)&wide_18 + i8 + 1) = amount_77;
            while (value_64 != 3) {
                wide_12 = LOW32(i5->m256_f32[0]);
                i5 = (Vec256 *)((char *)i5 + 12);
                amount_77 = (float)(*(float *)&wide_12 * *((float *)&portal_view_frame + value_64++ + 24)) + amount_77;
                *((float *)&wide_18 + i8 + 1) = amount_77;
            }
            pointer_15 = (Vec256 *)((char *)pointer_15 + 4);
        }
        current_portal_view_exit_index = (uint8)portal_view_exit_index;
        LOW8(i5) = 1;
        LOW32(dot_product_3d_6) = 0;
        LOW32(text_1) = 0;
        *(uint128 *)&portals_int_2f2050 = wide_18;
        *(Vec256 *)buffer_3 = vector_99;
        portal_view_frame = vector_99;
        *(uint128 *)&buffer_3[32] = wide_18;
        goto LABEL_353;
    }
    dot_product_3d_10 = *((float *)&block_2f20a4 + 2);
    if (*((float *)&block_2f20a4 + 2) <= 0.0) {
        *(float *)&text_6 = amount_73;
        to_portal_local_coordinates(ymmword_2F2118.m256_f32, (float *)&wide_18 + 1, (float *)&value_92);
        to_portal_local_coordinates(ymmword_2F2118.m256_f32, (float *)&portal_view_position, (float *)buffer_4);
        dot_product_3d_6 = &value_90;
        to_portal_local_coordinates(ymmword_2F2118.m256_f32, (float *)&text_3, (float *)&value_90);
        vector_50 = (Vec128)LOW32(amount_119);
        LOW32(wide_13) = 0x80000000;
        DWORD1(wide_13) = 0x80000000;
        DWORD2(wide_13) = 0x80000000;
        HIGH32(wide_13) = 0x80000000;
        vector_51 = (Vec128)value_92;
        vector_52 = (Vec128)value_91;
        vector_52.m128_f32[0] = *(float *)&value_91 - amount_119;
        vector_53 = (Vec128)(LOW32(amount_119) ^ wide_13);
        vector_53.m128_f32[0] = vector_53.m128_f32[0] / (float)(*(float *)&value_91 - amount_119);
        vector_54.m128_i32[0] = 1065353216;
        vector_54.m128_i32[1] = 1065353216;
        vector_54.m128_i32[2] = 1065353216;
        vector_54.m128_i32[3] = 1065353216;
        vector_52.m128_i32[0] = v_blendvps(vector_54, vector_53, v_cmpltss((Vec128)0x3C23D70Au, vector_52)).m128_u32[0];
        vector_52.m128_i32[1] = vector_52.m128_i32[0];
        vector_52.m128_i32[2] = vector_52.m128_i32[0];
        vector_52.m128_i32[3] = vector_52.m128_i32[0];
        amount_82 = *((float *)&long_2f209c + 1);
        *(uint64 *)buffer_3 = v_fmadd213ps(vector_52, v_subps((Vec128)value_90, (Vec128)value_92), (Vec128)value_92).m128_u64[0];
        *(uint32 *)&buffer_3[8] = 0;
        vector_55 = (Vec128)0xC0C00000;
        if (*(float *)&value_91 > 0.0 && amount_119 < 0.0) {
            vector_97 = (Vec128)LOW32(amount_119);
            vector_95 = (Vec128)value_92;
            amount_125 = *((float *)&long_2f209c + 1);
            is_inside_portal_ellipse_2 = is_inside_portal_ellipse(&portal_exit_frame, (float *)buffer_3, 0.80000001);
            amount_82 = amount_125;
            vector_51 = vector_95;
            vector_50 = vector_97;
            value_67 = -6;
            if (!is_inside_portal_ellipse_2)
                value_67 = 6;
            vector_55 = vector_1;
            vector_55.m128_f32[0] = (float)value_67;
        }
        vector_56.m128_i32[0] = 1060655596;
        vector_56.m128_i32[1] = 1060655596;
        vector_56.m128_i32[2] = 1060655596;
        vector_56.m128_i32[3] = 1060655596;
        vector_57.m128_i32[0] = vector_51.m128_i32[1];
        *(uint64 *)((char *)vector_57.m128_u64 + 4) = JOIN64(vector_51.m128_u32[3], vector_51.m128_u32[1]);
        vector_57.m128_i32[3] = vector_51.m128_i32[3];
        value_61 = value_94;
        text_1 = (char *)&wide_18 + 4;
        vector_55.m128_f32[0] = (float)(vector_98.m128_f32[0] * vector_55.m128_f32[0]) + amount_82;
        vector_58 = (Vec128)0x40000000u;
        vector_58.m128_i32[0] = minf(2.0, vector_55.m128_f32[0]);
        amount_83 = v_andnps(v_cmpltss(vector_55, (Vec128)0), vector_58).m128_f32[0];
        vector_59 = (Vec128)(uint32)text_6;
        *((float *)&long_2f209c + 1) = amount_83;
        vector_59.m128_f32[0] = *(float *)&text_6 - (float)(vector_98.m128_f32[0] * amount_83);
        vector_60 = (Vec128)0x3F800000u;
        vector_60.m128_i32[0] = minf(1.0, vector_59.m128_f32[0]);
        LOW32(long_2f209c) = v_andnps(v_cmpltss(vector_59, (Vec128)0), vector_60).m128_u32[0];
        vector_61 = (Vec128)0x3F3851ECu;
        vector_61.m128_f32[0] = 0.72000003 - (float)(vector_50.m128_f32[0] * 0.80000001);
        vector_62 = v_blendvps(vector_56, vector_61, v_cmpltss(vector_50, (Vec128)0));
        vector_63 = v_mulps((Vec128) * (uint64 *)&ymmword_2F2138.m256_f32[6], (Vec128) * (uint64 *)&ymmword_2F2138.m256_f32[6]);
        vector_64 = v_divps(v_mulps(vector_51, vector_51), vector_63);
        vector_65 = v_haddps(vector_64, vector_64);
        amount_84 = sqrtf(vector_65.m128_f32[0]);
        vector_65.m128_f32[0] = amount_84;
        vector_66 = vector_57;
        vector_66.m128_f32[0] = vector_51.m128_f32[1] * (float)(vector_62.m128_f32[0] / amount_84);
        LOW32(amount_85) = v_blendvps(vector_57, vector_66, v_cmpltss(vector_62, vector_65)).m128_u32[0];
        if (amount_84 > vector_62.m128_f32[0])
            vector_51.m128_f32[0] = vector_51.m128_f32[0] * (float)(vector_62.m128_f32[0] / amount_84);
        vector_67 = v_divps(v_mulps((Vec128) * (uint64 *)buffer_4, (Vec128) * (uint64 *)buffer_4), vector_63);
        vector_68 = v_haddps(vector_67, vector_67);
        vector_68.m128_i32[0] = sqrtf(vector_68.m128_f32[0]);
        vector_69 = (Vec128)0x3F4CCCCDu;
        vector_69.m128_f32[0] = (float)(0.80000001 * (float)(0.80000001 - vector_68.m128_f32[0])) + -0.1;
        vector_70 = v_cmpltss((Vec128)0x3F4CCCCDu, vector_68);
        vector_68.m128_i32[0] = 1232348160;
        vector_68.m128_i32[1] = 1232348160;
        vector_68.m128_i32[2] = 1232348160;
        vector_68.m128_i32[3] = 1232348160;
        vector_71 = v_blendvps(vector_68, vector_69, vector_70);
        value_68 = *(uint32 *)&buffer_4[8];
        if ((v_cmpltss((Vec128) * (uint32 *)&buffer_4[8], (Vec128)0LL).m128_u8[0] & v_cmpltss(vector_71, vector_50).m128_u8[0] & 1) != 0)
            vector_50.m128_i32[0] = maxf(*(float *)&buffer_4[8], vector_71.m128_f32[0]);
        for (i9 = -3; i9; ++i9) {
            amount_86 = (float)(vector_50.m128_f32[0] * *((float *)&portal_view_frame + i9 + 70)) +
                        (float)((float)(amount_85 * *((float *)&portal_view_frame + i9 + 67)) +
                                (float)((float)(vector_51.m128_f32[0] * *((float *)&portal_view_frame + i9 + 64)) +
                                        *((float *)&portal_view_frame + i9 + 61)));
            vector_100.m256_f32[i9] = amount_86;
            *((float *)&value_97 + i9) = amount_86 - *((float *)&portal_view_frame + i9 + 12);
        }
        LOW32(text_6) = value_68;
        vector_72.m128_i32[0] = 1106247680;
        vector_72.m128_i32[1] = 1106247680;
        vector_72.m128_i32[2] = 1106247680;
        vector_72.m128_i32[3] = 1106247680;
        vector_73.m128_i32[0] = -1041235968;
        vector_73.m128_i32[1] = -1041235968;
        vector_73.m128_i32[2] = -1041235968;
        vector_73.m128_i32[3] = -1041235968;
        vector_74 = vector_98;
        vector_75 = (Vec128)value_96;
        amount_88 =
            sqrtf((float)(vector_75.m128_f32[0] * vector_75.m128_f32[0]) +
                  (float)((float)(*(float *)&text_4 * *(float *)&text_4) + (float)(*((float *)&text_4 + 1) * *((float *)&text_4 + 1))));
        vector_75.m128_f32[0] = amount_88;
        amount_89 = sqrtf((float)(vector_102.m128_f32[0] * vector_102.m128_f32[0]) +
                          (float)((float)(current_vehicle_size_scale_6.m128_f32[0] * current_vehicle_size_scale_6.m128_f32[0]) +
                                  (float)(amount_124 * amount_124)));
        vector_74.m128_f32[0] = (float)(*(float *)&block_2f20a4 * vector_98.m128_f32[0]) + (float)(amount_89 * 1.1);
        vector_76 = v_blendvps(vector_73, vector_72, v_cmpltss(vector_74, vector_75));
        vector_72.m128_i32[0] = 1069547520;
        vector_72.m128_i32[1] = 1069547520;
        vector_72.m128_i32[2] = 1069547520;
        vector_72.m128_i32[3] = 1069547520;
        vector_76.m128_f32[0] = (float)(vector_98.m128_f32[0] * vector_76.m128_f32[0]) + *(float *)&block_2f20a4;
        vector_77 = (Vec128)0x40E00000u;
        vector_77.m128_i32[0] = minf(7.0, vector_76.m128_f32[0]);
        amount_90 = v_blendvps(vector_77, vector_72, v_cmpltss(vector_76, (Vec128)0x3FC00000u)).m128_f32[0];
        amount_91 = (float)(amount_90 * vector_98.m128_f32[0]) + (float)(amount_89 * 1.1);
        *(float *)&block_2f20a4 = amount_90;
        if (amount_88 > amount_91) {
            for (i10 = 0; i10 != 3; ++i10)
                *((float *)&wide_18 + i10 + 1) =
                    (float)((float)(amount_91 * *((float *)&text_4 + i10)) / amount_88) + *((float *)&portal_view_frame + i10 + 9);
        }
        to_portal_local_coordinates(ymmword_2F2118.m256_f32, (float *)&wide_18 + 1, (float *)&value_92);
        dot_product_3d_8 = dot_product_3d_10;
        if (amount_119 > -0.02) {
            HIGH8(portal_view_blend_flags) = *(float *)&text_6 < 0.0;
            portal_view_frame = vector_99;
            *(uint128 *)&portals_int_2f2050 = wide_18;
            store_offset_in_view_frame((float *)&text_5);
            dot_product_3d_8 = vector_98.m128_f32[0];
            DWORD2(block_2f20a4) = vector_98.m128_i32[0];
        }
    } else {
        vector_48 = (Vec128)DWORD2(block_2f20a4);
        vector_48.m128_f32[0] = *((float *)&block_2f20a4 + 2) + -0.079999998;
        vector_49 = (Vec128)0x3E99999Au;
        current_vehicle_size_scale_6.m128_f32[0] = 1.0 - dot_product_3d_5;
        vector_49.m128_i32[0] = minf(0.30000001, *((float *)&block_2f20a4 + 2) + -0.079999998);
        vector_102 = v_andnps(v_cmpltss(vector_48, (Vec128)0LL), vector_49);
        to_portal_local_coordinates(ymmword_2F2118.m256_f32, (float *)&wide_18 + 1, (float *)&value_92);
        dot_product_3d_10 = vector_98.m128_f32[0] + dot_product_3d_10;
        *((float *)&block_2f20a4 + 2) = dot_product_3d_10;
        *((float *)&block_2f20a4 + 1) =
            amount_121 + AS_FLOAT(v_cmpltss((Vec128)0, (Vec128)LOW32(amount_121)).m128_u32[0] & vector_98.m128_i32[0]);
        value_65 = HIGH8(portal_view_blend_flags);
        if (vector_102.m128_f32[0] > amount_119 && HIGH8(portal_view_blend_flags) != 0) {
            value_69 = 0;
            amount_92 = current_vehicle_size_scale_6.m128_f32[0] * (float)(vector_102.m128_f32[0] - amount_119);
            while (value_69 != 3) {
                *((float *)&wide_18 + value_69 + 1) =
                    (float)(amount_92 * *((float *)&portal_view_frame + value_69 + 67)) + *((float *)&wide_18 + value_69 + 1);
                ++value_69;
            }
        }
        text_1 = (char *)&wide_18 + 4;
        value_96 = HIGH32(wide_18);
        text_4 = *(uint64 *)((char *)&wide_18 + 4);
        to_portal_local_coordinates(ymmword_2F2118.m256_f32, (float *)&wide_18 + 1, (float *)buffer_4);
        vector_97.m128_i32[0] = *(uint32 *)&buffer_4[4];
        LOW32(text_6) = *(uint32 *)buffer_4;
        vector_102.m128_i32[0] = sqrtf(
            (float)((float)(*(float *)&text_6 / ymmword_2F2138.m256_f32[6]) * (float)(*(float *)&text_6 / ymmword_2F2138.m256_f32[6])) +
            (float)((float)(vector_97.m128_f32[0] / ymmword_2F2138.m256_f32[7]) *
                    (float)(vector_97.m128_f32[0] / ymmword_2F2138.m256_f32[7])));
        absolute_float_2 = absolute_float_16da5d(*(float *)&buffer_4[8]);
        amount_78 = vector_97.m128_f32[0];
        amount_79 = *(float *)&text_6;
        dot_product_3d_8 = dot_product_3d_10;
        amount_80 = (float)(absolute_float_2 * 0.80000001) + 0.75;
        if (vector_102.m128_f32[0] > amount_80) {
            value_66 = 0;
            amount_81 = -(float)(1.0 - (float)(amount_80 / vector_102.m128_f32[0]));
            while (value_66 != 3) {
                *((float *)&text_4 + value_66) =
                    (float)(amount_81 * (float)((float)(amount_79 * *((float *)&portal_view_frame + value_66 + 61)) +
                                                (float)(amount_78 * *((float *)&portal_view_frame + value_66 + 64)))) +
                    *((float *)&text_4 + value_66);
                ++value_66;
            }
        }
        if (value_65) {
            amount_87 = current_vehicle_size_scale_6.m128_f32[0];
            for (i11 = 0; i11 != 3; ++i11)
                *((float *)&wide_18 + i11 + 1) = (float)(amount_87 * (float)(*((float *)&text_4 + i11) - *((float *)&wide_18 + i11 + 1))) +
                                                 *((float *)&wide_18 + i11 + 1);
        }
    }
    if (vector_101.m128_f32[0] > 0.0)
        *((float *)&block_2f20a4 + 3) = vector_98.m128_f32[0] + *((float *)&block_2f20a4 + 3);
    if (*((float *)&block_2f20a4 + 1) >= 1.5 && *((float *)&block_2f20a4 + 3) >= *(float *)&camera_int_2f20b4) {
        LOW8(portal_view_blend_flags) = 0;
        vector_99 = vector_100;
        wide_18 = wide_19;
    }
    current_portal_view_exit_index = (uint8)portal_view_exit_index;
    *(uint128 *)&portals_int_2f2050 = wide_18;
    *(Vec256 *)buffer_3 = vector_99;
    portal_view_frame = vector_99;
    *(uint128 *)&buffer_3[32] = wide_18;
    if (dot_product_3d_8 <= 0.0) {
        current_portal_view_exit_index_2 = (uint8)portal_view_exit_index;
        LOW8(dot_product_3d_6) = 1;
        if (!is_portal_seen_recently((uint8)portal_view_exit_index)) {
            LOW32(i5) = 0;
            LOW32(text_1) = 0;
            current_portal_view_exit_index = current_portal_view_exit_index_2;
            goto LABEL_353;
        }
        current_portal_view_exit_index = current_portal_view_exit_index_2;
        if (*((uint32 *)&long_2f1ef8 + 23 * (uint32)current_portal_view_exit_index_2 + 22) == camera_int_2f2114) {
            LOW8(text_1) = *((uint32 *)&long_2f1ef8 + 23 * (current_portal_view_exit_index_2 ^ 1) + 22) == camera_int_2f2170;
            LOW32(i5) = 0;
            goto LABEL_353;
        }
        LOW32(i5) = 0;
    } else {
        LOW32(dot_product_3d_6) = 0;
        LOW8(i5) = 1;
    }
    LOW32(text_1) = 0;
LABEL_353:
    value_70 = BYTE1(portal_view_blend_flags);
    if (BYTE1(portal_view_blend_flags) <= 0x59u && ((portal_view_blend_flags & 0x300) == 0 || BYTE1(portal_view_blend_flags) < 6u)) {
        text = "this side";
        text_2 = "-";
        dot_product_3d_10 = *(float *)&dot_product_3d_6;
        current_vehicle_size_scale_6.m128_i32[0] = (int)i5;
        vector_102.m128_i32[0] = (int)text_1;
        vector_101.m128_u64[0] = current_portal_view_exit_index;
        if ((uint8)i5)
            text = "through";
        if ((uint8)text_1)
            text_2 = "live";
        vector_98.m128_u64[0] = (uint64)text;
        text_6 = text_2;
        to_portal_local_coordinates(ymmword_2F2118.m256_f32, (float *)&text_5, (float *)buffer_4);
        vector_97.m128_i32[0] = (int)(float)(100.0 * *(float *)&buffer_4[8]);
        to_portal_local_coordinates(ymmword_2F2118.m256_f32, (float *)&buffer_3[36], (float *)buffer_4);
        value_61 = value_94;
        *(float *)&dot_product_3d_6 = dot_product_3d_10;
        write_log_line("portal view %d: %s %s, he %d cm behind the plane, the view %d, out %d ms, arm %d %%, angle to the game's %d",
                       value_70, (const char *)vector_98.m128_u64[0], text_6, vector_97.m128_i32[0],
                       (int)(float)(100.0 * *(float *)&buffer_4[8]), (int)(float)(1000.0 * *((float *)&block_2f20a4 + 2)),
                       (int)(float)(100.0 * *(float *)&long_2f209c),
                       (int)(float)((float)((float)(*(float *)&buffer_3[20] * vector_100.m256_f32[5]) +
                                            (float)((float)(*(float *)&buffer_3[12] * vector_100.m256_f32[3]) +
                                                    (float)(*(float *)&buffer_3[16] * vector_100.m256_f32[4]))) *
                                    1000.0));
        LOW32(current_portal_view_exit_index) = vector_101.m128_i32[0];
        LOW32(text_1) = vector_102.m128_i32[0];
        LOW32(i5) = current_vehicle_size_scale_6.m128_i32[0];
    }
    if (BYTE2(portal_view_blend_flags)) {
        value_22 = value_95;
        value_71 = 0;
        camera_byte_2cb4d0 = -1;
        while (value_71 != 48) {
            value_72 = *((uint32 *)pointer_12 + 2);
            value_73 = *(uint64 *)pointer_12;
            pointer_12 += 12;
            *(uint32 *)((char *)&wide_16 + value_71 + 8) = value_72;
            *(uint64 *)((char *)&wide_16 + value_71) = value_73;
            value_71 += 16;
        }
        write_camera_transform(value_61 + 352, &wide_16, (int64)&buffer_3[36]);
    } else {
        current_portal_view_exit_index_3 = camera_byte_2cb4d0;
        value_74 = current_portal_view_exit_index ^ (uint8)text_1 ^ 1;
        if (camera_byte_2cb4d0 < 0)
            current_portal_view_exit_index_3 = current_portal_view_exit_index;
        if (value_74 != current_portal_view_exit_index_3) {
            dot_product_3d_10 = *(float *)&dot_product_3d_6;
            current_portal_exit_frame = &portal_exit_frame;
            vector_101.m128_i32[0] = current_portal_view_exit_index ^ (uint8)text_1 ^ 1;
            current_vehicle_size_scale_6.m128_i32[0] = (int)i5;
            vector_102.m128_i32[0] = (int)text_1;
            current_portal_blend_start_view = &portal_blend_start_view;
            if ((uint8)text_1) {
                current_portal_blend_start_view = &portal_exit_frame;
                current_portal_exit_frame = &portal_blend_start_view;
            }
            game_global_pointer_2 = read_game_global_pointer(GAME_E0CA190);
            *(uint64 *)&buffer_4[32] = data_2cd970;
            *(uint128 *)&buffer_4[40] = data_2cd978;
            *(Vec256 *)buffer_4 = block_2cd950;
            if (game_global_pointer_2 && (AT(uint8, game_global_pointer_2, 2208) & 8) != 0) {
                value_75 = game_global_pointer_2 + 2096;
                for (i12 = 0; i12 != 64; i12 += 16) {
                    transform_vector_between_frames(current_portal_blend_start_view->m256_f32, current_portal_exit_frame, value_75 + i12,
                                                    i12 != 48, &current_portal_view_frame_2);
                    *(float *)(value_75 + i12 + 8) = current_portal_view_frame_2.m256_f32[2];
                    AT(uint64, value_75, i12) = *(uint64 *)current_portal_view_frame_2.m256_f32;
                }
                transform_matrix_through_portal(current_portal_blend_start_view, current_portal_exit_frame, buffer_4, &block_2cd950);
                value_61 = value_94;
            }
            *(float *)&dot_product_3d_6 = dot_product_3d_10;
            LOW8(i5) = current_vehicle_size_scale_6.m128_i8[0];
            LOW8(text_1) = vector_102.m128_i8[0];
            LOW8(value_74) = vector_101.m128_i8[0];
        }
        camera_byte_2cb4d0 = value_74;
        if ((uint8)text_1) {
            map_frame_through_portals(&portal_exit_frame, &portal_blend_start_view, buffer_3, buffer_3);
            vector_78 = AS(Vec128, 0u);
        } else {
            vector_78 = AS(Vec128, 0u);
            if (!(uint8)i5) {
                current_vehicle_size_scale_6.m128_i32[0] = AT(uint32, value_61, 464);
                to_portal_local_coordinates(ymmword_2F2118.m256_f32, (float *)&buffer_3[36], (float *)buffer_4);
                dot_product_3d_10 = *(float *)&dot_product_3d_6;
                if (!byte_2f216d && *(float *)&buffer_4[8] <= -0.050000001 && *(float *)&buffer_4[8] >= -6.0) {
                    value_76 = *(uint32 *)&buffer_4[4];
                    *(float *)&value_76 = (float)(*(float *)&buffer_4[4] + ymmword_2F2138.m256_f32[7]) + 0.12;
                    vector_102.m128_i32[0] = AS(int, compute_atan2_fast(AS_DOUBLE(value_76 ^ 0x8000000080000000LL),
                                                                        AS_FLOAT(*(uint32 *)&buffer_4[8] ^ 0x80000000)));
                    vector_79 = (Vec128)0x3F800000u;
                    vector_80 = (Vec128) * (uint32 *)&buffer_3[20];
                    vector_80.m128_f32[0] = 1.0 - (float)(*(float *)&buffer_3[20] * *(float *)&buffer_3[20]);
                    vector_79.m128_i32[0] = sqrtf(minf(1.0, vector_80.m128_f32[0]));
                    compute_atan2_fast(AS_DOUBLE((uint64) * (uint32 *)&buffer_3[20]),
                                       v_andnps(v_cmpltss(vector_80, (Vec128)0), vector_79).m128_f32[0]);
                }
                ((void (*)())compute_sine_cosine)(&current_portal_view_frame_2, &vector_99);
                amount_93 = current_portal_view_frame_2.m256_f32[0];
                amount_94 = vector_99.m256_f32[0];
                for (i13 = 0; i13 != 3; ++i13) {
                    wide_14 = *(uint32 *)&buffer_3[4 * i13 + 24];
                    amount_95 = *(float *)&buffer_3[4 * i13 + 12];
                    *(float *)&buffer_4[4 * i13] = (float)(amount_93 * amount_95) + (float)(amount_94 * *(float *)&wide_14);
                    *(float *)&buffer_3[4 * i13 + 24] = (float)(amount_93 * *(float *)&wide_14) - (float)(amount_94 * amount_95);
                }
                *(uint32 *)&buffer_3[20] = *(uint32 *)&buffer_4[8];
                *(uint64 *)&buffer_3[12] = *(uint64 *)buffer_4;
                *(uint64 *)buffer_4 = v_subps((Vec128) * (uint64 *)&buffer_3[36], (Vec128) * (uint64 *)ymmword_2F2118.m256_f32).m128_u64[0];
                *(float *)&buffer_4[8] = *(float *)&buffer_3[44] - ymmword_2F2118.m256_f32[2];
                vector_78 = AS(Vec128, 0u);
                if (dot_product_3d((float *)buffer_4, &ymmword_2F2138.m256_f32[1]) >= 0.0) {
                    LOW8(dot_product_3d_6) = LOW8(dot_product_3d_10);
                } else {
                    dot_product_3d_9 = dot_product_3d((float *)&buffer_3[12], &ymmword_2F2138.m256_f32[1]);
                    LOW8(dot_product_3d_6) = LOW8(dot_product_3d_10);
                    vector_78 = AS(Vec128, 0u);
                    if (dot_product_3d_9 >= 0.2) {
                        vector_81 = (Vec128)0x4E6E6B28u;
                        for (i14 = 0; i14 != 12; ++i14) {
                            vector_82 = AS(Vec128, 0u);
                            for (i15 = -3; i15; ++i15)
                                vector_82.m128_f32[0] = (float)((float)((float)((float)((float)(ymmword_2F2138.m256_f32[7] *
                                                                                                *((float *)&data_27b840[i14] + 1)) *
                                                                                        *((float *)&portal_view_frame + i15 + 67)) +
                                                                                (float)((float)((float)(ymmword_2F2138.m256_f32[6] *
                                                                                                        *(float *)&data_27b840[i14]) *
                                                                                                *((float *)&portal_view_frame + i15 + 64)) +
                                                                                        *((float *)&portal_view_frame + i15 + 61))) -
                                                                        *((float *)&text_4 + i15)) *
                                                                *(float *)&buffer_3[4 * i15 + 24]) +
                                                        vector_82.m128_f32[0];
                            amount_96 = minf(vector_82.m128_f32[0], vector_81.m128_f32[0]);
                            vector_81 = vector_82;
                            vector_81.m128_f32[0] = amount_96;
                        }
                        vector_83 = vector_81;
                        vector_83.m128_f32[0] = vector_81.m128_f32[0] + -0.050000001;
                        vector_78 = (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpltss((Vec128)0x3DCCCCCDu, vector_81)) & *(uint128 *)&vector_83);
                    }
                }
            }
        }
        amount_97 = *((float *)&block_2f20a4 + 1);
        current_vehicle_size_scale_6 = vector_78;
        is_portal_view_passing = (char)dot_product_3d_6;
        if (*((float *)&block_2f20a4 + 1) <= 0.0) {
            get_flat_exit_direction((int64)&ymmword_2F2030.m256_f32[3], &ymmword_2F2030.m256_f32[6], buffer_4);
            get_flat_exit_direction((int64)&vector_100.m256_f32[3], &vector_100.m256_f32[6], &current_portal_view_frame_2);
            get_heading_from_direction((float *)buffer_4);
            dot_product_3d_10 = amount_97;
            get_heading_from_direction(current_portal_view_frame_2.m256_f32);
            value_22 = value_95;
            amount_98 = dot_product_3d_10 - amount_97;
            vector_84 = (Vec128)LOW32(dot_product_3d_10);
            vector_84.m128_f32[0] = amount_98;
            if (amount_98 <= 3.1415927) {
                vector_85 = vector_84;
                vector_85.m128_f32[0] = amount_98 + 6.2831855;
                value_77 = v_blendvps(vector_84, vector_85, v_cmpltss(vector_84, (Vec128)0xC0490FDB)).m128_u32[0];
            } else {
                *(float *)&value_77 = amount_98 + -6.2831855;
            }
            portal_view_roll_amount = value_77;
        } else {
            portal_view_roll_amount = 0;
            value_22 = value_95;
        }
        pointer_16 = buffer_3;
        for (i16 = 0; i16 != 48; i16 += 16) {
            value_78 = *((uint32 *)pointer_16 + 2);
            value_79 = *(uint64 *)pointer_16;
            pointer_16 += 12;
            *(uint32 *)((char *)&wide_16 + i16 + 8) = value_78;
            *(uint64 *)((char *)&wide_16 + i16) = value_79;
        }
        write_camera_transform(value_61 + 352, &wide_16, (int64)&buffer_3[36]);
        if (current_vehicle_size_scale_6.m128_f32[0] > AT(float, value_61, 468))
            AT(uint32, value_61, 468) = current_vehicle_size_scale_6.m128_i32[0];
    }
LABEL_408:
    dot_product_3d_10 = get_frame_delta_seconds(camera_data_2cb478);
    current_vehicle_size_scale_6.m128_f32[0] =
        1.0 - smooth_value_double(camera_data_2cb464, (float)byte_2f43c8, 0.1, 0.0020000001, dot_product_3d_10);
    smooth_value_double_2 = smooth_value_double(camera_data_2cb45c, (float)byte_2f43c9, 0.050000001, 0.0020000001, dot_product_3d_10);
    vector_86 = vector_1;
    vector_86.m128_f32[0] = (float)camera_step_setting;
    vector_87 = vector_86;
    vector_87.m128_f32[0] = (float)camera_step_setting / 10.0;
    value_80 = 1;
    if ((uint32)camera_int_2cb4d4 < 5)
        value_80 = (uint32)camera_int_2cb4d4;
    amount_99 = (float)(dot_product_3d_10 * 0.69314718) / camera_data_27cfd0[2 * value_80];
    amount_100 = (float)(amount_99 + 1.0) + (float)((float)(amount_99 * amount_99) * 0.5);
    if (vector_87.m128_f32[0] <= *(float *)&camera_setting_floats) {
        current_camera_setting_floats_3 = (Vec128)(uint32)camera_setting_floats;
        current_camera_setting_floats_3.m128_f32[0] = *(float *)&camera_setting_floats / amount_100;
        current_camera_setting_floats_2 = current_camera_setting_floats_3;
        current_camera_setting_floats_2.m128_i32[0] = maxf(*(float *)&camera_setting_floats / amount_100, vector_87.m128_f32[0]);
    } else {
        current_camera_setting_floats = (Vec128)(uint32)camera_setting_floats;
        current_camera_setting_floats.m128_f32[0] = *(float *)&camera_setting_floats * amount_100;
        current_camera_setting_floats_2 = current_camera_setting_floats;
        current_camera_setting_floats_2.m128_i32[0] = minf(*(float *)&camera_setting_floats * amount_100, vector_87.m128_f32[0]);
    }
    amount_101 = 1.0 - smooth_value_double_2;
    vector_88 = (Vec128)0x3F800000u;
    vector_88.m128_f32[0] = amount_101;
    amount_102 = camera_data_27cfd0[2 * value_80 + 1];
    LOW32(camera_setting_floats) = current_camera_setting_floats_2.m128_i32[0];
    vector_102 = vector_88;
    vector_101.m128_i32[0] = smooth_value_double(
        (float *)&camera_setting_floats + 1, current_camera_setting_floats_2.m128_f32[0], amount_102,
        AS_FLOAT(v_cmpeqss(current_camera_setting_floats_2, vector_87).m128_u32[0] & AS_UINT32(vector_87.m128_f32[0] * 0.00019999999)),
        dot_product_3d_10);
    vector_98.m128_i32[0] =
        smooth_value_double((float *)&camera_setting_floats + 3, (float)camera_offset_setting, 0.13, 0.02, dot_product_3d_10);
    value_81 = camera_long_2cb470 +
               ((int64)(float)(dot_product_3d_10 * 1000000.0) | ((int64)(float)(dot_product_3d_10 * 1000000.0) >> 63) &
                                                                    (int64)(float)((float)(dot_product_3d_10 * 1000000.0) - 9.223372e18));
    camera_long_2cb470 = value_81;
    vector_88.m128_f32[0] =
        smooth_value_double((float *)&long_2cb450 + 1, (float)camera_percent_setting / 100.0, 0.15000001, 0.001, dot_product_3d_10);
    amount_103 = current_vehicle_size_scale_6.m128_f32[0];
    value_82 = 0;
    amount_104 = (float)(current_vehicle_size_scale_6.m128_f32[0] * vector_88.m128_f32[0]) *
                 (float)((float)((float)(current_vehicle_size_scale_6.m128_f32[0] * vector_88.m128_f32[0]) * 0.40000001) + 0.60000002);
    while (value_82 != 3) {
        *(uint32 *)&buffer_4[4 * value_82] = 0;
        if (amount_104 > 0.0) {
            amount_105 = 0.0;
            value_83 = 0;
            while (value_83 != 3) {
                value_85 = 0;
                amount_106 = camera_data_27d000[4 * value_83];
                amount_107 = camera_data_27d000[4 * value_83 + 1 + value_82];
                value_87 = value_81 % LOW32(amount_106);
                while (value_85 != 2) {
                    value_84 = 3 * value_82 + 1 + value_83;
                    value_86 = value_81 / LOW32(amount_106);
                    current_portal_view_frame_2.m256_f32[value_85] =
                        (float)(int)((-1028477387 * ((-2048144789 * ((-1640531527 * (value_85 + value_86)) ^ value_84 ^
                                                                     ((uint32)(-1640531527 * (value_85 + value_86)) >> 16))) ^
                                                     ((-2048144789 * ((-1640531527 * ((uint32)value_85 + (uint32)value_86)) ^ value_84 ^
                                                                      ((uint32)(-1640531527 * (value_85 + value_86)) >> 16))) >>
                                                      13))) ^
                                     ((-1028477387 * ((-2048144789 * ((-1640531527 * ((uint32)value_85 + (uint32)value_86)) ^ value_84 ^
                                                                      ((uint32)(-1640531527 * (value_85 + value_86)) >> 16))) ^
                                                      ((-2048144789 * ((-1640531527 * ((uint32)value_85 + (uint32)value_86)) ^ value_84 ^
                                                                       ((uint32)(-1640531527 * (value_85 + value_86)) >> 16))) >>
                                                       13))) >>
                                      16)) *
                        4.6566129e-10;
                    ++value_85;
                }
                if (value_87 < 0)
                    amount_108 = (float)(((value_81 % LOW32(amount_106)) >> 1) | (value_81 % LOW32(amount_106)) & 1) +
                                 (float)(((value_81 % LOW32(amount_106)) >> 1) | (value_81 % LOW32(amount_106)) & 1);
                else
                    amount_108 = (float)value_87;
                ++value_83;
                amount_109 = amount_108 / (float)LOW32(amount_106);
                amount_110 =
                    (float)(current_portal_view_frame_2.m256_f32[0] * amount_109) +
                    (float)((float)((float)(amount_109 * (float)((float)(amount_109 * 6.0) + -15.0)) + 10.0) *
                            (float)(amount_109 *
                                    (float)(amount_109 *
                                            (float)(amount_109 *
                                                    (float)((float)((float)(amount_109 + -1.0) * current_portal_view_frame_2.m256_f32[1]) -
                                                            (float)(current_portal_view_frame_2.m256_f32[0] * amount_109))))));
                amount_105 = (float)((float)(amount_107 * amount_104) * (float)(amount_110 + amount_110)) + amount_105;
            }
            *(float *)&buffer_4[4 * value_82] = amount_105;
        }
        ++value_82;
    }
    amount_111 = 1.0;
    vector_89.m128_i32[0] = vector_102.m128_i32[0];
    vector_89.m128_i32[1] = vector_102.m128_i32[0];
    vector_89.m128_i32[2] = vector_102.m128_i32[0];
    vector_89.m128_i32[3] = vector_102.m128_i32[0];
    *(uint64 *)buffer_4 = v_mulps(vector_89, (Vec128) * (uint64 *)buffer_4).m128_u64[0];
    if (camera_view_mode <= 1) {
        amount_111 = (float)(amount_103 * (float)(vector_101.m128_f32[0] + -1.0)) + 1.0;
        if (is_spooner_mode_on)
            amount_111 = 1.0;
    }
    camera_frame_scale = LOW32(amount_111);
    dot_product_3d_10 = (float)(amount_103 * (float)(vector_101.m128_f32[0] + -1.0)) + 1.0;
    current_vehicle_size_scale_6.m128_f32[0] = amount_103 * vector_98.m128_f32[0];
    result = apply_camera_zoom_and_tilt(value_22, (float *)buffer_4, AS_DOUBLE((uint64)vector_101.m128_u32[0]),
                                        amount_103 * vector_98.m128_f32[0]);
    if (camera_view_mode == 1) {
        if (camera_view_setup_step) {
            result = get_pool_object_by_handle(((int *)&camera_working_data)[0]);
            if (result) {
                if (camera_int_2cb4d8 == ((int *)&camera_working_data)[0]) {
                    value_88 = camera_int_2f43cc;
                } else {
                    camera_int_2cb4d8 = ((int *)&camera_working_data)[0];
                    value_88 = AT(uint32, result, 112);
                    camera_int_2f43cc = value_88;
                }
                AT(uint32, result, 112) = value_88;
                if (!is_spooner_mode_on)
                    return apply_camera_zoom_and_tilt(result + 32, (float *)buffer_4, AS_DOUBLE((uint64)LOW32(dot_product_3d_10)),
                                                      current_vehicle_size_scale_6.m128_f32[0]);
            }
        }
    }
    return result;
}

// Writes the camera matrix and sector based position into a structure.
int64 write_camera_transform(int64 pool_object, int128 *pointer_1, int64 arg_1) {
    int128 wide_1, wide_2, wide_3, wide_4;
    int64 value_1, result;
    int16 value_2;
    uint32 value_3;

    wide_1 = *pointer_1;
    wide_2 = pointer_1[1];
    wide_3 = pointer_1[2];
    value_1 = 0;
    AT(uint128, pool_object, 48) = wide_2;
    AT(uint128, pool_object, 64) = wide_3;
    AT(uint128, pool_object, 32) = wide_1;
    AT(uint128, pool_object, 48) = wide_2;
    while (value_1 != 2) {
        wide_4 = *(uint32 *)(arg_1 + 4 * value_1);
        value_2 = (int)(float)(*(float *)&wide_4 * 0.03125);
        *((uint16 *)&value_3 + value_1) = value_2;
        *(float *)(pool_object + 4 * value_1++ + 80) = (float)((float)value_2 * -32.0) + *(float *)&wide_4;
    }
    AT(uint32, pool_object, 88) = AT(uint32, arg_1, 8);
    result = value_3;
    AT(uint32, pool_object, 92) = value_3;
    return result;
}

// Restores the camera options to their defaults.
int64 reset_camera_settings(void) {
    int64 result;

    result = 0;
    int_2f46e4 = 0;
    camera_percent_setting = 0;
    camera_offset_setting = 0;
    int_2f46ec = 0;
    int_2f46f0 = 0;
    scripted_camera_step = 0;
    camera_step_setting = 10;
    camera_int_2cb4d4 = 1;
    ++game_native_call_count;
    return result;
}

// Manages the menu's script cameras and gives the view back when needed.
int64 update_scripted_cameras(double amount_1) {
    bool value_1, value_2, value_9;
    uint32 value_3, value_6;
    int value_4, value_5, current_camera_view_mode, current_camera_view_mode_2, current_game_blocking_state_flags, does_cam_exist,
        is_cam_rendering, value_7, current_camera_subject_saved_physics, zero_value, value_8, value_11;
    int64 current_scripted_camera_index, i, entity, result, value_10, text_4, value_12;
    float amount_2, amount_3;
    int *current_is_map_switch_streaming;
    int *current_is_map_switch_streaming_2;
    uint8 *text;
    uint8 *text_2;
    uint8 *text_3;
    int128 model_hash[3];

    value_1 = 1;
    if (!is_menu_open || !is_model_changer_camera_on || game_blocking_state_flags || integrity_block_frame ||
        (player_state_flags & 0x10) != 0)
        goto LABEL_9;
    value_2 = 0;
    if (menu_page_number == 120 || menu_page_number == 158)
        goto LABEL_14;
    if (dress_target_mode)
        goto LABEL_9;
    if (menu_page_number == 23 || menu_page_number == 255 || menu_page_number == 31 || menu_page_number == 68) {
        value_10 = 20LL * (uint32)open_submenu_index;
        if ((*(uint8 *)(item_info_records + value_10 + 19) & 2) != 0) {
        LABEL_136:
            value_2 = 0;
            goto LABEL_14;
        }
        value_1 = *(uint8 *)(value_10 + item_info_records + 18) != 1;
    } else if (menu_page_number == 25 && ((uint8)(0x183u >> open_submenu_kind) & ((uint32)open_submenu_kind < 9)) != 0) {
        goto LABEL_136;
    }
LABEL_9:
    if (value_1) {
        value_2 = value_1;
        if ((camera_byte_2f52ec & 1) != 0) {
            camera_byte_2f52ec = 0;
            camera_second_view_state = 0;
            goto LABEL_12;
        }
    } else {
        value_2 = 0;
    }
LABEL_14:
    if (value_2)
        goto LABEL_21;
    if ((camera_byte_2f52ec & 1) != 0)
        goto LABEL_21;
    if (camera_second_view_state)
        goto LABEL_21;
    if (is_spooner_camera_active)
        goto LABEL_21;
    if (camera_third_view_state)
        goto LABEL_21;
    if (camera_first_view_state | camera_view_mode)
        goto LABEL_21;
    if (is_map_switch_streaming)
        goto LABEL_21;
    if (!(uint32)get_player_position(model_hash, &amount_2))
        goto LABEL_21;
    get_vehicle_or_self_entity(model_hash, &text_4);
    if (text_4 != *(uint64 *)&model_hash[0] || value_12 != *((uint64 *)&model_hash[0] + 1))
        goto LABEL_21;
    camera_second_view_state = 1;
    camera_byte_2f52ec = 1;
LABEL_12:
    ++game_native_call_count;
LABEL_21:
    value_3 = 0;
    value_4 = ((is_spooner_camera_active != 0) + 2 * (camera_third_view_state != 0) + 4 * (camera_second_view_state != 0) +
               8 * (camera_first_view_state != 0)) |
              (16 * (is_custom_camera_view_active != 0));
    while (value_3 != 5) {
        value_5 = value_4 & ~camera_int_2d7fbc;
        if (_bittest(&value_5, value_3))
            scripted_camera_index = value_3;
        ++value_3;
    }
    value_6 = 1;
    if ((value_4 & (value_4 - 1)) != 0) {
        current_scripted_camera_index = (uint32)_tzcnt_u32(value_4);
        if (_bittest(&value_4, scripted_camera_index))
            current_scripted_camera_index = (uint32)scripted_camera_index;
        for (i = 0; i != 40; i += 8) {
            if (8 * current_scripted_camera_index != i)
                **(uint32 **)((char *)&camera_pointer_2253f0 + i) = 0;
        }
        ++game_native_call_count;
        value_4 = 1 << current_scripted_camera_index;
    }
    camera_int_2d7fbc = value_4;
    if (is_spooner_camera_active && is_map_switch_streaming) {
        current_is_map_switch_streaming = &is_map_switch_streaming;
        if (camera_view_mode == 1)
            current_is_map_switch_streaming = &is_spooner_camera_active;
        *current_is_map_switch_streaming = 0;
        ++game_native_call_count;
    }
    if (is_custom_camera_view_active) {
        current_camera_view_mode = camera_view_mode;
        if (is_map_switch_streaming) {
            current_is_map_switch_streaming_2 = &is_map_switch_streaming;
            if (camera_view_mode == 5)
                current_is_map_switch_streaming_2 = &is_custom_camera_view_active;
            *current_is_map_switch_streaming_2 = 0;
            ++game_native_call_count;
        }
    } else {
        current_camera_view_mode = camera_view_mode;
    }
    if (current_camera_view_mode == 5 && (uint32)teleport_state) {
        is_custom_camera_view_active = 0;
        ++game_native_call_count;
    }
    if ((current_camera_view_mode == 5 && is_custom_camera_view_active || current_camera_view_mode == 1 && is_spooner_camera_active) &&
        (game_blocking_state_flags & 0x70) == 0 && get_entity_from_handle(&camera_subject_handle) && is_model_loaded() &&
        !(uint32)call_native_one_argument(NATIVE_DOES_CAM_EXIST, camera_working_data) && (uint32)create_first_person_camera()) {
        current_camera_subject_saved_physics = camera_subject_saved_physics;
        zero_value = get_zero_value();
        write_log_line("cam: its script ended (%x), a new one of %x", current_camera_subject_saved_physics, zero_value);
        if (is_camera_holding_subject) {
            entity = get_entity_from_handle(&camera_subject_handle);
            if ((uint32)is_ped_or_vehicle(entity)) {
                release_camera_subject();
                set_entity_frozen(&camera_subject_handle, 1u);
                camera_subject_saved_physics = get_zero_value();
            }
        }
        set_camera_vector(NATIVE_SET_CAM_COORD, 0, *(float *)&free_camera_position_xy, *((float *)&free_camera_position_xy + 1),
                          *(float *)&free_camera_position_z);
        activate_custom_camera();
    }
    if (is_spooner_camera_active || camera_third_view_state || camera_second_view_state || camera_first_view_state ||
        is_custom_camera_view_active) {
        if ((game_blocking_state_flags & 0x70) != 0 ||
            camera_view_mode && (!(uint32)call_native_one_argument(NATIVE_DOES_CAM_EXIST, camera_working_data) ||
                                 camera_view_mode && (value_7 = camera_view_setup_step, ++camera_view_setup_step, value_7 >= 10) &&
                                     !(uint32)call_native_one_argument(NATIVE_IS_CAM_RENDERING, camera_working_data))) {
            is_custom_camera_view_active = 0;
            camera_first_view_state = 0;
            camera_second_view_state = 0;
            camera_third_view_state = 0;
            is_spooner_camera_active = 0;
            ++game_native_call_count;
            text = translate_text("The game took the view back");
            show_refusal_message(text);
            current_camera_view_mode_2 = camera_view_mode;
            current_game_blocking_state_flags = game_blocking_state_flags;
            does_cam_exist = call_native_one_argument(NATIVE_DOES_CAM_EXIST, camera_working_data);
            is_cam_rendering = call_native_one_argument(NATIVE_IS_CAM_RENDERING, camera_working_data);
            write_log_line("cam: mode %d guard %x exists %d rendering %d", current_camera_view_mode_2, current_game_blocking_state_flags,
                           does_cam_exist, is_cam_rendering);
        }
    }
    if (camera_second_view_state) {
        if ((uint32)get_player_position(model_hash, &amount_2)) {
            get_vehicle_or_self_entity(model_hash, &text_4);
            if (text_4 != *(uint64 *)&model_hash[0] || value_12 != *((uint64 *)&model_hash[0] + 1)) {
                camera_second_view_state = 0;
                ++game_native_call_count;
                text_2 = translate_text("Wardrobe cam: on foot only");
                show_refusal_message(text_2);
                text_3 = translate_text("Wardrobe cam: on foot only");
                set_game_text_translated(text_3);
            }
        }
    }
    if (!is_spooner_camera_active) {
        if (camera_third_view_state) {
            value_11 = 2;
        LABEL_87:
            value_6 = value_11;
            goto LABEL_88;
        }
        if (camera_second_view_state) {
            value_11 = 3;
            goto LABEL_87;
        }
        if (camera_first_view_state) {
            value_11 = 4;
            goto LABEL_87;
        }
        if (is_custom_camera_view_active)
            value_6 = 5 * (byte_2f490c != 0);
        else
            value_6 = 0;
    }
LABEL_88:
    release_expired_scene_handle(0);
    result = value_6;
    if (camera_view_mode != value_6) {
        finish_pending_load_scene();
        result = (uint32)camera_view_mode;
    }
    value_8 = 42;
    if (value_6 != 0 && (uint32)result == 0) {
        if (is_model_loaded() && (value_6 > 5 || !_bittest(&value_8, value_6) || !(is_dive_move_active | (uint32)teleport_state)))
            start_camera_view(value_6);
        result = (uint32)camera_view_mode;
    }
    if ((uint32)result == 1) {
        update_camera_controls();
        result = (uint32)camera_view_mode;
    }
    if ((uint32)result == 2) {
        update_orbit_camera();
        result = (uint32)camera_view_mode;
    }
    if ((uint32)result == 4) {
        update_camera_zoom_position();
        result = (uint32)camera_view_mode;
    }
    if ((uint32)result == 3) {
        update_first_person_camera();
        result = (uint32)camera_view_mode;
    }
    if (is_camera_holding_subject && ((uint32)result > 5 || !_bittest(&value_8, result))) {
        release_camera_subject();
        if ((uint32)get_player_position(model_hash, &amount_2))
            value_9 = (float)((float)((float)(amount_2 - *(float *)&camera_rotation_pitch_roll) *
                                      (float)(amount_2 - *(float *)&camera_rotation_pitch_roll)) +
                              (float)((float)(amount_3 - *((float *)&camera_rotation_pitch_roll + 1)) *
                                      (float)(amount_3 - *((float *)&camera_rotation_pitch_roll + 1)))) >= 900.0;
        else
            value_9 = 1;
        if (is_camera_focus_moved && (uint32)teleport_state == 0 && !value_9 && !is_map_switch_streaming &&
            (game_blocking_state_flags & 0x70) == 0)
            teleport_player_to_coords(AS_DOUBLE((uint64)(uint32)camera_rotation_pitch_roll),
                                      AS_DOUBLE((uint64)HIGH32(camera_rotation_pitch_roll)), AS_DOUBLE(camera_rotation_yaw),
                                      AS_DOUBLE(1315859240));
        is_camera_holding_subject = 0;
        result = (uint32)camera_view_mode;
    }
    if ((uint32)result == 2)
        draw_camera_guide_line();
    return result;
}

// Releases one camera override slot if it is in use.
int64 release_camera_override_slot(int arg_1) {
    int64 result;
    volatile int32 *value_1;

    result = camera_frame_data;
    if (camera_frame_data) {
        value_1 = (volatile int32 *)((char *)0x68F50LL + 37264 * arg_1 + camera_frame_data);
        if (*((float *)value_1 + 6) > 0.0 && !*((uint64 *)value_1 + 4657)) {
            result = try_lock_spinlock(value_1 + 2);
            if ((uint32)result) {
                result = get_time_microseconds();
                *((uint64 *)value_1 + 4657) = result;
                *((uint32 *)value_1 + 2) = 0;
            }
        }
    }
    return result;
}

// Writes a camera frame into a triple buffer read by the game.
int64 publish_camera_override(uint32 *pointer_1) {
    int64 result;
    int value_1, value_2, value_3;

    result = camera_frame_data;
    value_1 = AT(uint32, camera_frame_data, 1664);
    pointer_1[36] = value_1;
    if (pointer_1[37]) {
        value_2 = (value_1 == -1) + value_1 + 1;
        pointer_1[36] = value_2;
        AT(uint32, result, 1664) = value_2;
    }
    value_3 = camera_override_write_index | 4;
    copy_memory((void *)(result + 152LL * (uint32)camera_override_write_index + 1208), pointer_1, 0x98u);
    camera_override_write_index = atomic_exchange(&int_2c99c4, value_3) & 3;
    return result;
}

// Copies a camera frame into one of the game's camera override slots.
int64 submit_camera_frame(uint32 arg_1, int64 arg_2, const void *pointer_1) {
    int64 current_camera_frame_data, ped_skeleton, ped_skeleton_2, result, value_2;
    int value_1;
    uint32 value_3;
    char *ped_skeleton_3;

    current_camera_frame_data = camera_frame_data;
    ped_skeleton = get_ped_skeleton((uint8 *)arg_2);
    value_1 = AT(uint32, arg_2, 156);
    ped_skeleton_2 = ped_skeleton;
    result = is_valid_pointer(ped_skeleton);
    if ((uint32)result && (ped_skeleton_3 = (char *)0x68F50LL + 37264 * (int)arg_1 + current_camera_frame_data,
                           result = try_lock_spinlock((volatile int32 *)ped_skeleton_3 + 2), (uint32)result)) {
        if (*((uint32 *)ped_skeleton_3 + 4) != value_1 || *(uint64 *)ped_skeleton_3 && *(uint64 *)ped_skeleton_3 != ped_skeleton_2) {
            *(uint64 *)ped_skeleton_3 = 0;
            memset(ped_skeleton_3 + 208, 0, 0xC30u);
            *((uint64 *)ped_skeleton_3 + 5) = 0;
            *((uint32 *)ped_skeleton_3 + 4) = value_1;
            *((uint32 *)ped_skeleton_3 + 9312) = (*(uint64 *)GAME_EB99614) - 9;
        }
        value_2 = 0;
        copy_memory(ped_skeleton_3 + 4240, pointer_1, 0xD40u);
        *((uint16 *)ped_skeleton_3 + 3488) = 0;
        *((uint32 *)ped_skeleton_3 + 1062) = 1;
        *((uint128 *)ped_skeleton_3 + 269) = 0u;
        *((uint128 *)ped_skeleton_3 + 270) = block_2414b0;
        ++*((uint32 *)ped_skeleton_3 + 1040);
        *((uint32 *)ped_skeleton_3 + 3) = (*(uint64 *)GAME_EB99614);
        *((uint32 *)ped_skeleton_3 + 6) = 1065353216;
        *((uint64 *)ped_skeleton_3 + 4657) = 0;
        while (value_2 != 596224) {
            if (37264LL * arg_1 - 37264 != value_2 && *(uint64 *)(current_camera_frame_data + value_2 + 467168) == ped_skeleton_2) {
                if ((uint32)try_lock_spinlock((volatile int32 *)(current_camera_frame_data + 467176 + value_2))) {
                    *(uint32 *)(current_camera_frame_data + value_2 + 467192) = 0;
                    *(uint64 *)(current_camera_frame_data + value_2 + 504424) = 0;
                    *(uint64 *)(current_camera_frame_data + value_2 + 467168) = 0;
                    *(uint32 *)(current_camera_frame_data + value_2 + 467176) = 0;
                }
            }
            value_2 += 37264;
        }
        if (AT(uint32, current_camera_frame_data, 1084128) != (*(uint64 *)GAME_EB99614)) {
            AT(uint32, current_camera_frame_data, 1084128) = (*(uint64 *)GAME_EB99614);
            *(uint32 *)((char *)0x108AE4LL + current_camera_frame_data) = 0;
        }
        if (!*(uint64 *)ped_skeleton_3) {
            value_3 = *(uint32 *)((char *)0x108AE4LL + current_camera_frame_data);
            if (value_3 < 3 || arg_1 == 0) {
                *(uint32 *)((char *)0x108AE4LL + current_camera_frame_data) = value_3 - ((arg_1 == 0) - 1);
                *(uint64 *)ped_skeleton_3 = ped_skeleton_2;
            }
        }
        *((uint32 *)ped_skeleton_3 + 2) = 0;
        result = remote_pose_apply_callback;
        if (!remote_pose_apply_callback) {
            result = (int64)apply_pose_for_remote_ped;
            remote_pose_apply_callback = (int64)apply_pose_for_remote_ped;
        }
    } else {
        ++camera_int_2d0de0;
    }
    return result;
}

// Interpolates the recorded camera and submits it, or releases the override. Careful: this C does not know where
// the original gets r8, r9 from; the ELF uses the exact code.
int64 update_rewind_camera(uint32 arg_1, uint32 arg_2, int64 arg_3, int64 arg_4, float amount_1) {
    int64 current_camera_frame_data, value_3, i, value_4, value_5, value_6, value_7, ped_skeleton, current_camera_frame_data_2, value_8,
        value_9, current_camera_frame_data_3;
    int is_valid, value_1, value_2, is_valid_2, is_valid_3, value_10;
    double amount_2;
    float amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10;
    uint64 j;
    Vec256 vector_1, vector_2;
    int128 wide_1, wide_2, wide_3;
    int *pointer_1;
    uint32 buffer_1[9];
    float *pointer_2;

    // Never set in the original either: leftovers of the registers.
    value_8 = 0;
    value_9 = 0;
    pointer_2 = (float *)arg_3;
    if (arg_2 > 0x12D)
        return release_rewind_camera();
    if (arg_1 > 0x12D)
        return release_rewind_camera();
    current_camera_frame_data = camera_frame_data;
    if (!camera_frame_data)
        return release_rewind_camera();
    amount_10 = amount_1;
    is_valid = is_valid_pointer(pointer_2);
    if (amount_1 > 1.0 || amount_1 < 0.0 || !is_valid || AT(uint8, game_world_state, 10402))
        return release_rewind_camera();
    amount_2 = 0.0;
    amount_3 = pointer_2[39];
    value_10 = 0;
    wide_3 = 0u;
    wide_1 = 0u;
    wide_2 = 0u;
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_1, 0, sizeof(vector_1));
    current_camera_frame_data_3 = current_camera_frame_data;
    value_1 = *(uint32 *)(current_camera_frame_data + 4LL * arg_1);
    value_2 = *(uint32 *)(current_camera_frame_data + 4LL * arg_2);
    buffer_1[0] = 2;
    *(float *)&buffer_1[1] = amount_3;
    amount_9 = (*(uint64 *)GAME_EB99614);
    buffer_1[2] = (*(uint64 *)GAME_EB99614);
    amount_10 = amount_3;
    buffer_1[3] = value_1;
    buffer_1[4] = value_2;
    buffer_1[5] = arg_1;
    buffer_1[6] = arg_2;
    *(float *)&buffer_1[7] = amount_1;
    *(float *)&buffer_1[8] = amount_3;
    if (arg_4) {
        value_3 = 0;
        for (i = 0; i != 3; ++i) {
            value_4 = *(uint64 *)(arg_4 + 24 * i + 16);
            is_valid_2 = is_valid_pointer(value_4);
            if ((float *)value_4 != pointer_2) {
                if (is_valid_2) {
                    pointer_1 = (int *)(arg_4 + 24 * i);
                    if ((uint32)*pointer_1 <= 0x12D && (uint32)pointer_1[1] <= 0x12D) {
                        *(uint64 *)&amount_2 = (uint32)pointer_1[2];
                        if (*(float *)&amount_2 >= 0.0 && *(float *)&amount_2 <= 1.0) {
                            amount_4 = AT(float, value_4, 156);
                            if (LOW32(amount_4) != LOW32(amount_10) &&
                                get_ped_by_pool_index(LOW32(amount_4) & 0x1FFFF) == *((uint64 *)pointer_1 + 2)) {
                                for (j = 0; value_3 != j; j += 36LL) {
                                    if (LOW32(vector_1.m256_f32[j / 4]) && LOW32(vector_2.m256_f32[j / 4]) == LOW32(amount_4))
                                        goto LABEL_16;
                                }
                                value_5 = *pointer_1;
                                value_6 = pointer_1[1];
                                *(uint64 *)&amount_2 = (uint32)pointer_1[2];
                                value_7 = 9 * i;
                                amount_5 = amount_10;
                                amount_6 = amount_9;
                                amount_7 = *(float *)(current_camera_frame_data_3 + 4 * value_5);
                                amount_8 = *(float *)(current_camera_frame_data_3 + 4 * value_6);
                                LOW32(vector_1.m256_f32[value_7]) = 2;
                                vector_1.m256_f32[value_7 + 1] = amount_5;
                                vector_1.m256_f32[value_7 + 2] = amount_6;
                                vector_1.m256_f32[value_7 + 3] = amount_7;
                                vector_1.m256_f32[value_7 + 4] = amount_8;
                                LOW32(vector_1.m256_f32[value_7 + 5]) = value_5;
                                LOW32(vector_1.m256_f32[value_7 + 6]) = value_6;
                                vector_1.m256_f32[value_7 + 7] = *(float *)&amount_2;
                                vector_2.m256_f32[value_7] = amount_4;
                                ++HIGH32(wide_3);
                            }
                        }
                    }
                }
            }
        LABEL_16:
            value_3 += 36;
        }
    }
    ped_skeleton = get_ped_skeleton(pointer_2);
    is_valid_3 = is_valid_pointer(ped_skeleton);
    current_camera_frame_data_2 = current_camera_frame_data_3;
    if (is_valid_3 && (uint32)build_skeleton_bone_map(current_camera_frame_data_3 + 1080560, ped_skeleton) &&
        (uint32)((int64 (*)(char *, int64, uint32 *, uint64, int64, int64, double))blend_stored_pose_frames)(
            (char *)0x107DA0LL + current_camera_frame_data_2, current_camera_frame_data_2, buffer_1,
            AT(uint64, current_camera_frame_data_2, 1080560), value_8, value_9, amount_2)) {
        submit_camera_frame(0, pointer_2, (char *)0x107DA0LL + current_camera_frame_data_2);
    } else {
        release_camera_override_slot(0);
    }
    return publish_camera_override(buffer_1);
}

// ============================================================================
//  Reading The Camera
// ============================================================================

// Fills camera position and direction and the reach used for picking.
uint32 *setup_camera_aim_ray(int64 arg_1, float *pointer_1) {
    int64 value_1, value_2;
    bool ped_vehicle;
    int128 job_entity;
    uint32 *result;
    uint64 buffer_1[6];

    value_1 = 0;
    value_2 = 1840 * ((*(uint64 *)GAME_EAB6FE8) ^ 1LL);
    while (value_1 != 3) {
        *(uint32 *)(arg_1 + 4 * value_1 + 12) = *(uint32 *)(value_2 + 4 * value_1 + GAME_E0C8430) ^ 0x80000000;
        *(uint32 *)(arg_1 + 4 * value_1) = *(uint32 *)(value_2 + 4 * value_1 + GAME_E0C8440);
        ++value_1;
    }
    get_player_ped(&job_entity);
    ped_vehicle = get_ped_vehicle(&job_entity, buffer_1) == 0;
    result = camera_data_2434d8;
    AT(uint32, arg_1, 28) = camera_data_2434d8[ped_vehicle];
    AT(float, arg_1, 24) = (float)((float)(pointer_1[2] - AT(float, arg_1, 8)) * AT(float, arg_1, 20)) +
                           (float)((float)((float)(*pointer_1 - *(float *)arg_1) * AT(float, arg_1, 12)) +
                                   (float)((float)(pointer_1[1] - AT(float, arg_1, 4)) * AT(float, arg_1, 16)));
    return result;
}

// Returns how closely an entity lies along the view direction, or -1. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
float score_entity_in_view(float *pointer_1, int64 arg_1) {
    float amount_1, amount_2, amount_3, amount_4;
    uint64 buffer_1[4];

    get_entity_coords_2d(arg_1, (float *)buffer_1);
    amount_1 = *((float *)buffer_1 + 1) - pointer_1[1];
    amount_2 = *(float *)buffer_1 - *pointer_1;
    amount_3 = (float)(AT(float, arg_1, 120) + 0.30000001) - pointer_1[2];
    amount_4 = (float)(amount_3 * pointer_1[5]) + (float)((float)(amount_2 * pointer_1[3]) + (float)(amount_1 * pointer_1[4]));
    if (amount_4 <= (float)(pointer_1[6] + pointer_1[7]))
        return -1.0;
    else
        return amount_4 /
               (float)(sqrtf((float)(amount_3 * amount_3) + (float)((float)(amount_2 * amount_2) + (float)(amount_1 * amount_1))) +
                       0.0099999998);
}

// Gets the camera position and a normalized view direction.
int64 get_camera_ray(int64 text, int64 arg_1) {
    uint32 value_1;
    float amount_1;
    int64 value_2;
    uint8 buffer_1[24];
    float buffer_2[16];

    value_1 = 0;
    if ((*(uint64 *)GAME_EAB6FE8) <= 1u) {
        get_camera_view_matrix(buffer_1, (*(uint64 *)GAME_EAB6FE8), 0.0);
        amount_1 =
            sqrtf((float)(buffer_2[2] * buffer_2[2]) + (float)((float)(buffer_2[0] * buffer_2[0]) + (float)(buffer_2[1] * buffer_2[1])));
        if (amount_1 >= 0.5 && amount_1 <= 1.5) {
            value_2 = 0;
            value_1 = 1;
            while (value_2 != 3) {
                *(float *)(arg_1 + 4 * value_2) = AS_FLOAT(LOW32(buffer_2[value_2]) ^ 0x80000000) / amount_1;
                *(double *)(text + 8 * value_2) = buffer_2[value_2 + 3];
                ++value_2;
            }
        }
    }
    return value_1;
}

// Reads the current camera position, axes and projection values.
float *get_camera_view_matrix(int64 text, int arg_1, float amount_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5;
    int64 value_1, value_2, i, value_3, text_2, j, k;
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8;
    float *result;
    float *pointer_1;
    float buffer_1[3];

    vector_1 = AS(Vec128, 0u);
    value_1 = 1840LL * (arg_1 ^ 1);
    vector_2 = (Vec128) * (uint32 *)(1840LL * arg_1 + GAME_E0C8438);
    amount_2 = AT(float, value_1, GAME_E0C8430);
    amount_3 = AT(float, value_1, GAME_E0C8434);
    amount_4 = AT(float, value_1, GAME_E0C8438);
    result = (float *)(value_1 + GAME_E0C8350);
    pointer_1 = (float *)(value_1 + GAME_E0C8410);
    value_2 = 1840LL * arg_1 + GAME_E0C8410;
    for (i = 0; i != 3; ++i) {
        amount_5 = result[i + 60] - *(float *)(1840LL * arg_1 + GAME_E0C8350 + 4 * i + 240);
        vector_1.m128_f32[0] = (float)(amount_5 * amount_5) + vector_1.m128_f32[0];
    }
    vector_2.m128_f32[0] =
        (float)(amount_4 * vector_2.m128_f32[0]) + (float)((float)(amount_2 * *(float *)(1840LL * arg_1 + GAME_E0C8430)) +
                                                           (float)(amount_3 * *(float *)(1840LL * arg_1 + GAME_E0C8434)));
    amount_6 = 0.0;
    if (((v_cmpltss(vector_2, (Vec128)0x3F666666u).m128_u8[0] | v_cmpltss((Vec128)0x41C80000u, vector_1).m128_u8[0]) & 1) == 0)
        amount_6 = amount_1;
    vector_3.m128_i32[0] = 1065353216;
    vector_3.m128_i32[1] = 1065353216;
    vector_3.m128_i32[2] = 1065353216;
    vector_3.m128_i32[3] = 1065353216;
    value_3 = 0;
    text_2 = text;
    while (value_3 != 4) {
        vector_4 = AS(Vec128, 0u);
        for (j = 0; j != 3; ++j) {
            amount_7 = (float)(amount_6 * (float)(pointer_1[j] - *(float *)(value_2 + 4 * j))) + pointer_1[j];
            buffer_1[j] = amount_7;
            vector_4.m128_f32[0] = (float)(amount_7 * amount_7) + vector_4.m128_f32[0];
        }
        if (value_3 == 3) {
            amount_8 = 1.0;
        } else {
            vector_5 = (Vec128)0x3F800000u;
            vector_5.m128_f32[0] = 1.0 / sqrtf(vector_4.m128_f32[0]);
            LOW32(amount_8) = v_blendvps(vector_3, vector_5, v_cmpltss((Vec128)0x38D1B717u, vector_4)).m128_u32[0];
        }
        for (k = 0; k != 3; ++k)
            *(float *)(text_2 + 4 * k) = amount_8 * buffer_1[k];
        ++value_3;
        value_2 += 16;
        pointer_1 += 4;
        text_2 += 12;
    }
    AT(float, text, 48) = result[32];
    AT(float, text, 52) = result[37];
    return result;
}

// Probably: checks two game view-state values.
int64 is_in_first_person_view(void) {
    int64 result;

    result = 0;
    if (is_game_input_blocked == 1)
        return (*(uint64 *)GAME_EB586B2) == 2;
    return result;
}

// Reads the camera's rotation and position.
int64 get_camera_position_rotation(int64 text, int64 text_2) {
    int64 value_1, result;
    uint128 buffer_1[2];
    uint128 buffer_2[3];

    value_1 = 0;
    memset(buffer_1, 0, sizeof(buffer_1));
    result = call_native_guarded(NATIVE_GET_FINAL_RENDERED_CAM_COORD, 0, 0, buffer_1);
    buffer_2[0] = buffer_1[0];
    while (value_1 != 3) {
        *(uint32 *)(text + 4 * value_1) = *((uint32 *)buffer_2 + value_1);
        *(uint32 *)(text_2 + 4 * value_1) = *(uint32 *)(4 * value_1 + GAME_DC26980);
        ++value_1;
    }
    return result;
}

// Scales the camera direction, with a raised minimum height, to a given length.
int64 scale_camera_forward_vector(int64 arg_1, float amount_1, float amount_2, float amount_3) {
    int64 result;
    float amount_4, amount_5;
    uint32 buffer_1[2];

    result = 0;
    buffer_1[0] = (*(uint64 *)GAME_DC26980);
    buffer_1[1] = (*(uint64 *)GAME_DC26984);
    amount_5 = maxf(amount_2, amount_1 + (*(uint64 *)GAME_DC26988));
    amount_4 = amount_3 / sqrtf((float)(amount_5 * amount_5) + (float)((float)((*(uint64 *)GAME_DC26980) * (*(uint64 *)GAME_DC26980)) +
                                                                       (float)((*(uint64 *)GAME_DC26984) * (*(uint64 *)GAME_DC26984))));
    while (result != 3) {
        *(float *)(arg_1 + 4 * result) = amount_4 * *(float *)&buffer_1[result];
        ++result;
    }
    return result;
}

// Probably: checks whether either of two scale settings differs from one.
// clang-format off
int64 is_speed_scale_changed(void)
{
  Vec128 _XMM0;
  Vec128 _XMM1;
  int64 result;

  result = 0;
  if ( !integrity_block_frame )
  {
    _XMM0 = AS(Vec128, 0x3F800000u);
    __asm
    {
      vcmpneqss xmm1, xmm0, cs:camera_world_scale
      vcmpneqss xmm0, xmm0, cs:vehicle_size_scale
    }
    return ((uint8)AS(long, _XMM0) | (uint8)AS(long, _XMM1)) & 1;
  }
  return result;
}
// clang-format on

// Checks whether any camera override differs from its default.
int64 is_camera_setting_changed(void) {
    int64 result;

    result = 0;
    if (!integrity_block_frame) {
        result = 1;
        if (camera_step_setting == 10 && *((float *)&camera_setting_floats + 2) == 1.0 && !camera_offset_setting &&
            *(float *)&long_2cb450 == 0.0 && !camera_percent_setting)
            return v_cmpneqss((Vec128)0, (Vec128)(uint32)int_2cb458).m128_u8[0] & 1;
    }
    return result;
}

// Smoothly blends a value when the camera mode switches.
int64 blend_camera_mode_value(float *pointer_1, int arg_1, float amount_1, float amount_2) {
    int64 result;
    float amount_3, amount_4;

    result = *(uint32 *)pointer_1;
    if ((uint32)result == arg_1) {
        amount_3 = pointer_1[2];
    } else {
        result = (uint32)result >> 31;
        pointer_1[1] = pointer_1[3];
        amount_3 = (float)(int)result;
        *(uint32 *)pointer_1 = arg_1;
    }
    amount_4 = (float)(amount_2 / 0.60000002) + amount_3;
    pointer_1[2] = minf(amount_4, 1.0);
    if (amount_4 < 1.0)
        amount_1 =
            (float)((float)(amount_4 * (float)(amount_4 * (float)(amount_1 - pointer_1[1]))) * (float)((float)(amount_4 * -2.0) + 3.0)) +
            pointer_1[1];
    pointer_1[3] = amount_1;
    return result;
}

// Moves a value toward a target by a time based factor.
int64 smooth_value_toward(float *pointer_1, double amount_1, double amount_2) {
    int64 result;

    *pointer_1 = approach_value_exponential(*pointer_1, amount_1, AS(vec_f4, amount_2), *(float *)&camera_frame_delta_time);
    return result;
}

// Projects a point by angle and field of view, returning -1 if behind. Careful: this C does not know where the
// original gets xmm4_4, xmm5_4 from; the ELF uses the exact code.
float project_to_screen_height(double amount_1, double cosine_radians_2, double amount_2, double amount_3) {
    float amount_4, amount_5, amount_6, amount_7, amount_8;
    double cosine_radians_3;

    // Never set in the original either: leftovers of the registers.
    amount_5 = 0;
    amount_6 = 0;
    amount_8 = 0;
    amount_4 = *(float *)&amount_1;
    cosine_radians(AS(vec_f4, amount_3));
    sine_radians(*(float *)&amount_3, cosine_radians_2);
    amount_7 = (float)(amount_4 * amount_6) + (float)((float)(*(float *)&amount_2 - *(float *)&cosine_radians_2) * *(float *)&amount_3);
    if (amount_7 <= 0.1)
        return -1.0;
    *(float *)&cosine_radians_3 = (float)(amount_5 * 0.5) * 0.017453292;
    cosine_radians(AS(vec_f4, cosine_radians_3));
    sine_radians(*(float *)&cosine_radians_3, cosine_radians_3);
    return (float)(amount_8 / (float)(amount_7 * *(float *)&cosine_radians_3)) + 0.5;
}

// Returns the camera distance kept within limits.
float get_clamped_camera_distance(void) {
    return maxf(minf(maxf(*(float *)&camera_subject_length, 1.7) + 0.64999998, *(float *)&floor_height_ahead + -0.30000001),
                *(float *)&camera_subject_length * 0.60000002);
}

// Probably: checks the current mode code is 140 or 168.
int64 is_view_mode_140_or_168(void) {
    if (!is_menu_open)
        return 0;
    if (menu_page_number == 140)
        return 1;
    return menu_page_number == 168;
}

// Probably: raycasts with points scaled around an origin and maps the hit back.
int64 raycast_in_scaled_space(int64 text, int64 arg_1, int64 text_2) {
    float amount_1, amount_2, amount_3;
    int64 i, j;
    uint32 value_1;
    uint32 buffer_1[3];
    uint32 model_hash[11];

    amount_1 = *(float *)&camera_world_scale;
    for (i = 0; i != 3; ++i) {
        amount_2 = *(float *)&camera_subject_position[i];
        *(float *)&buffer_1[i] = (float)(*(float *)(text + i * 4) * amount_1) + amount_2;
        *(float *)&model_hash[i] = (float)(amount_1 * *(float *)(arg_1 + i * 4)) + amount_2;
    }
    value_1 = 0;
    if ((uint32)cast_ray((int)buffer_1, (int)model_hash, 1, 0, text_2, 0)) {
        amount_3 = *(float *)&camera_world_scale;
        for (j = 0; j != 3; ++j)
            *(float *)(text_2 + j * 4) = (float)(*(float *)(text_2 + j * 4) - *(float *)&camera_subject_position[j]) / amount_3;
        return 1;
    }
    return value_1;
}

// ============================================================================
//  Free Camera
// ============================================================================

// Moves the free camera from stick input with speed limits.
void move_free_camera(float *pointer_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, current_free_camera_speed_level_2, amount_9,
        amount_10;
    Vec128 vector_2, vector_4, vector_6, vector_10;
    Vec128 vector_3, vector_5, vector_7, vector_8, vector_9, vector_11, vector_12, vector_13, vector_14, vector_15,
        current_free_camera_speed_level_3, vector_16, vector_17, vector_18;
    int128 current_pressed_pad_buttons, wide_1;
    char value_1;
    uint32 current_free_camera_speed_level;
    int64 value_2;
    int value_3;

    if ((!is_menu_open || is_spooner_mode_on && free_camera_input_override) && !is_game_input_blocked &&
        (game_blocking_state_flags & 0xC) == 0) {
        if (atomic_exchange(&is_camera_jump_requested, 0)) {
            free_camera_position_z = int_2edb50;
            free_camera_position_xy = long_2edb48;
        }
        amount_1 = 0.0;
        vector_2.m128i_i32[1] = 128;
        vector_2.m128i_i32[2] = 128;
        vector_2.m128i_i32[3] = 128;
        vector_3.m128_i32[0] = 1041865114;
        vector_3.m128_i32[1] = 1041865114;
        vector_3.m128_i32[2] = 1041865114;
        vector_3.m128_i32[3] = 1041865114;
        vector_4.m128i_i64[0] = 0x40000000800LL;
        vector_4.m128i_i64[1] = 0x40000000800LL;
        LOW32(amount_2) =
            v_blendvps((Vec128)0x3D088889u, v_blendvps((Vec128)0x3D088889u, vector_1, v_cmpless(vector_1, (Vec128)0x3DCCCCCDu)),
                       v_cmpltss((Vec128)0, vector_1))
                .m128_u32[0];
        vector_5 = (Vec128) * (uint64 *)pointer_1;
        amount_3 = pointer_1[2];
        vector_2.m128i_i32[0] = (uint8)left_stick_y;
        LOW32(amount_4) = v_mulps(vector_5, vector_5).m128_i32[1];
        vector_6.m128i_i32[0] = 128;
        vector_6.m128i_i32[2] = 128;
        vector_6.m128i_i32[3] = 128;
        vector_6.m128i_i32[1] = (uint8)left_stick_x;
        vector_7 = (Vec128)v_psubd(vector_6, vector_2);
        vector_2.m128i_i32[0] = 1123942400;
        vector_2.m128i_i32[1] = 1123942400;
        vector_2.m128i_i32[2] = 1123942400;
        vector_2.m128i_i32[3] = 1123942400;
        vector_8 = v_divps(v_cvtdq2ps(vector_7), (Vec128)vector_2);
        vector_7.m128_i32[0] = 0x7FFFFFFF;
        vector_7.m128_i32[1] = 0x7FFFFFFF;
        vector_7.m128_i32[2] = 0x7FFFFFFF;
        vector_7.m128_i32[3] = 0x7FFFFFFF;
        vector_9 = v_cmpnltps((Vec128)(*(uint128 *)&vector_8 & *(uint128 *)&vector_7), vector_3);
        current_pressed_pad_buttons = (uint32)pressed_pad_buttons;
        wide_1 = *(uint128 *)&vector_9 & *(uint128 *)&vector_8;
        DWORD1(current_pressed_pad_buttons) = pressed_pad_buttons;
        vector_10 = v_pcmpeqd(vector_4, (Vec128)(current_pressed_pad_buttons & JOIN128(0x40000000800LL, 0x40000000800LL)));
        vector_4.m128i_i32[0] = 1065353216;
        vector_4.m128i_i32[1] = 1065353216;
        vector_4.m128i_i32[2] = 1065353216;
        vector_4.m128i_i32[3] = 1065353216;
        LOW32(amount_5) =
            v_hsubps((Vec128)(*(uint128 *)&vector_4 & *(uint128 *)&vector_10), (Vec128)(*(uint128 *)&vector_4 & *(uint128 *)&vector_10))
                .m128_u32[0];
        vector_11 = v_cmpneqps((Vec128)0, (Vec128)(*(uint128 *)&vector_9 & *(uint128 *)&vector_8));
        value_1 = mm_movemask_pd((Vec128)v_shufps(vector_11, vector_11, 80));
        if ((value_1 & 2) != 0 || (value_1 & 1) != 0 || amount_5 != 0.0)
            amount_1 = minf(amount_2 + *(float *)&camera_int_2f43c4, 2.0);
        camera_int_2f43c4 = LOW32(amount_1);
        if (is_spooner_mode_on)
            amount_6 = data_244210[is_spooner_fast_move == 0];
        else
            amount_6 = 1.0;
        amount_7 = sqrtf((float)(vector_5.m128_f32[0] * vector_5.m128_f32[0]) + amount_4);
        vector_12.m128_f32[0] = amount_7;
        amount_8 = (float)((float)((float)(amount_1 * amount_1) * 0.25) * 0.92000002) + 0.079999998;
        current_free_camera_speed_level = free_camera_speed_level;
        if (free_camera_speed_level >= 2)
            current_free_camera_speed_level_2 = (float)free_camera_speed_level;
        else
            current_free_camera_speed_level_2 = 2.0;
        vector_12.m128_f32[1] = amount_7;
        vector_12.m128_f32[2] = amount_7;
        vector_12.m128_f32[3] = amount_7;
        vector_13.m128_i32[0] = vector_5.m128_i32[1];
        *(uint64 *)((char *)vector_13.m128_u64 + 4) = JOIN64(vector_5.m128_u32[3], vector_5.m128_u32[1]);
        vector_13.m128_i32[3] = vector_5.m128_i32[3];
        amount_9 = amount_2 * (float)(amount_8 * (float)((float)(camera_data_2427a8[(pressed_pad_buttons & 2) == 0] * amount_6) *
                                                         current_free_camera_speed_level_2));
        LOW8(current_free_camera_speed_level) = amount_7 > 0.0099999998;
        vector_14 = vector_13;
        vector_14.m128_i32[1] = vector_5.m128_i32[0] ^ 0x80000000;
        vector_15 = v_divps(vector_14, vector_12);
        current_free_camera_speed_level_3 = (Vec128)current_free_camera_speed_level;
        value_2 = 0;
        vector_16.m128_i32[0] = DWORD1(wide_1);
        *(uint64 *)((char *)vector_16.m128_u64 + 4) = JOIN64(HIGH32(wide_1), DWORD1(wide_1));
        vector_16.m128_i32[3] = HIGH32(wide_1);
        vector_17 = v_mulps(
            v_blendvps((Vec128)0x3F800000u, vector_15, (Vec128)v_pslld(v_pbroadcastb((Vec128)current_free_camera_speed_level_3), 31)),
            vector_16);
        current_free_camera_speed_level_3.m128_i32[0] = wide_1;
        current_free_camera_speed_level_3.m128_i32[1] = wide_1;
        current_free_camera_speed_level_3.m128_i32[2] = wide_1;
        current_free_camera_speed_level_3.m128_i32[3] = wide_1;
        vector_18 = v_fmadd213ps(current_free_camera_speed_level_3, vector_5, vector_17);
        vector_17.m128_f32[0] = amount_9;
        vector_17.m128_f32[1] = amount_9;
        vector_17.m128_f32[2] = amount_9;
        vector_17.m128_f32[3] = amount_9;
        free_camera_position_xy = v_fmadd213ps(vector_17, vector_18, (Vec128)(uint64)free_camera_position_xy).m128_u64[0];
        *(float *)&free_camera_position_z =
            (float)(amount_9 * (float)((float)(*(float *)&wide_1 * amount_3) + amount_5)) + *(float *)&free_camera_position_z;
        while (value_2 != 2) {
            amount_10 = *(float *)&((int *)&camera_working_data)[value_2 + 32];
            value_3 = 1176256512;
            if (amount_10 <= 10000.0) {
                value_3 = -971227136;
                if (amount_10 >= -10000.0)
                    value_3 = ((int *)&camera_working_data)[value_2 + 32];
            }
            ((int *)&camera_working_data)[value_2++ + 32] = value_3;
        }
    }
}

extern Vec256 ymmword_2D8E6C;

// Draws a light in front of the camera.
int64 draw_camera_light(uint32 arg_1, float amount_1, float amount_2, float amount_3, float amount_4) {
    float fast_sine_2, amount_5, amount_6, amount_7, amount_8, fast_sine_3, amount_9, fast_sine_4, amount_10, fast_sine_5;
    Vec128 vector_1, vector_3, vector_4;
    Vec128 vector_2;
    int64 result, value_3;
    uint64 value_1;
    int value_2;
    Vec256 vector_5;

    fast_sine_5 = amount_1;
    amount_8 = amount_4;
    amount_9 = amount_3;
    amount_7 = amount_2;
    fast_sine_3 = fast_sine(AS(vec_f4, amount_1 + 1.5707963));
    fast_sine_5 = fast_sine(AS(vec_f4, fast_sine_5));
    amount_10 = ymmword_2D8E6C.m256_f32[3];
    fast_sine_4 = fast_sine(AS(vec_f4, ymmword_2D8E6C.m256_f32[3]));
    fast_sine_2 = fast_sine(AS(vec_f4, amount_10 + 1.5707963));
    vector_1 = (Vec128)LOW32(fast_sine_5);
    vector_2 = (Vec128)arg_1;
    *(float *)&vector_2.m128i_i32[1] = amount_3;
    vector_1.m128_f32[0] = (float)(fast_sine_5 * fast_sine_2) - (float)(fast_sine_4 * fast_sine_3);
    result = LOW32(amount_4);
    amount_5 = (float)(fast_sine_3 * fast_sine_2) + (float)(fast_sine_5 * fast_sine_4);
    vector_3 = vector_1;
    vector_3.m128_f32[1] = amount_5;
    vector_4.m128_i32[0] = 1067030938;
    vector_4.m128_i32[1] = 1067030938;
    vector_4.m128_i32[2] = 1067030938;
    vector_4.m128_i32[3] = 1067030938;
    vector_5 = (Vec256)v256_pmovzxdq(v_pshufb(vector_2, (Vec128)camera_block_240c90));
    value_3 = result;
    value_1 = v_fmadd213ps(vector_4, vector_3, (Vec128)(uint64)camera_rotation_pitch_roll).m128_u64[0];
    amount_6 = amount_7 + *(float *)&camera_rotation_yaw;
    value_2 = 0;
    if (amount_8 > 0.0099999998)
        return call_native_no_result_buffer(NATIVE_DRAW_LIGHT_WITH_RANGE, &value_1, 7);
    return result;
}

// Computes position, roll and field of view at a time on a camera path.
int64 evaluate_camera_path_pose(int64 arg_1, int64 text, float amount_1, double amount_2) {
    float amount_3, amount_4, smootherstep_2, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12;
    int64 i, result;
    uint8 buffer_1[12];
    uint32 buffer_2[8];
    float buffer_3[3];

    amount_11 = amount_1;
    amount_12 = *(float *)&amount_2;
    interpolate_camera_keyframes(arg_1, buffer_2, text + 60, buffer_1, *(float *)&amount_2);
    get_smoothed_path_direction(arg_1, buffer_3, amount_11, amount_12);
    amount_10 = amount_12 + -0.80000001;
    get_smoothed_path_direction(arg_1, &amount_6, amount_11, amount_12 + -0.80000001);
    get_smoothed_path_direction(arg_1, &amount_8, amount_11, amount_12 + 0.80000001);
    amount_3 = 0.0;
    if (amount_12 > 0.80000001) {
        amount_4 = sqrtf((float)((float)(amount_6 * amount_6) + (float)(amount_7 * amount_7)) *
                         (float)((float)(amount_8 * amount_8) + (float)(amount_9 * amount_9)));
        if (amount_4 > 0.0099999998) {
            amount_12 =
                (float)((float)((float)((float)(amount_7 * amount_8) - (float)(amount_6 * amount_9)) / amount_4) / 1.6) * 0.31999999;
            smootherstep_2 = AS(float, smootherstep(AS(vec_f4, amount_10 / 3.0)));
            amount_3 = smootherstep_2 * amount_12;
        }
    }
    amount_5 = *(float *)&buffer_2[4];
    for (i = 0; i != 3; ++i) {
        *(uint32 *)(text + i * 4 + 48) = buffer_2[i];
        buffer_3[i] = (float)(0.017453292 * (float)(amount_5 * *(float *)((char *)&data_27e408 + i * 4))) + buffer_3[i];
    }
    amount_12 = amount_3 / (float)((float)(maxf(AS_FLOAT(LOW32(amount_3) ^ 0x80000000), amount_3) * 4.0) + 1.0);
    normalize_path_vector(buffer_3);
    result = build_camera_axes((uint32 *)text, buffer_3, amount_12);
    AT(uint32, text, 72) = 1112014848;
    return result;
}

// Builds camera axes from a direction and roll.
int64 build_camera_axes(uint32 *pointer_1, float *pointer_2, float amount_1) {
    float amount_2, amount_3, amount_4, amount_5, fast_sine_2, fast_sine_3, amount_6, amount_7, amount_8, fast_sine_4, amount_9, amount_10,
        fast_sine_5;
    Vec128 vector_1;
    int64 result, value_1;
    float buffer_1[3];

    amount_2 = pointer_2[1];
    fast_sine_5 = amount_1;
    vector_1.m128_f32[0] = amount_1 + 1.5707963;
    *(float *)&value_1 = amount_2;
    amount_9 = amount_2;
    amount_8 = *pointer_2;
    HIGH32(value_1) = *(uint32 *)pointer_2 ^ 0x80000000;
    amount_10 = 0.0;
    fast_sine_4 = fast_sine(AS(vec_f4, vector_1));
    fast_sine_5 = fast_sine(AS(vec_f4, (Vec128)LOW32(fast_sine_5)));
    *(double *)vector_1.m128_u64 = normalize_path_vector((float *)&value_1);
    if (vector_1.m128_f32[0] >= 0.000099999997) {
        amount_4 = *(float *)&value_1;
        amount_3 = *((float *)&value_1 + 1);
    } else {
        amount_3 = 0.0;
        value_1 = 1065353216;
        amount_4 = 1.0;
    }
    amount_5 = pointer_2[2];
    result = 0;
    buffer_1[0] = (float)(amount_3 * amount_5) - (float)(amount_10 * amount_9);
    fast_sine_2 = fast_sine_4;
    buffer_1[1] = (float)(amount_10 * amount_8) - (float)(amount_4 * amount_5);
    fast_sine_3 = fast_sine_5;
    buffer_1[2] = (float)(amount_4 * amount_9) + (float)(amount_3 * AS_FLOAT(LOW32(amount_8) ^ 0x80000000));
    while (result != 3) {
        amount_6 = buffer_1[result];
        amount_7 = *((float *)&value_1 + result);
        *(float *)&pointer_1[result] = (float)(fast_sine_2 * amount_7) - (float)(fast_sine_3 * amount_6);
        pointer_1[result + 4] = LOW32(pointer_2[result]);
        *(float *)&pointer_1[result++ + 8] = (float)(fast_sine_2 * amount_6) + (float)(fast_sine_3 * amount_7);
    }
    pointer_1[11] = 0;
    pointer_1[7] = 0;
    pointer_1[3] = 0;
    return result;
}

// Spline interpolates position and tangent between keyframes.
int *interpolate_camera_keyframes(int arg_1, int64 arg_2, int64 arg_3, int64 arg_4, float amount_1) {
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7;
    int32 value_1, value_7;
    int value_2, value_3;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11;
    uint64 value_4, value_6;
    int64 value_5;
    int *result;
    int *pointer_1;

    amount_2 = amount_1 / 0.75;
    *(float *)&value_1 = 0.0;
    value_2 = 0;
    if ((float)(amount_1 / 0.75) > 0.0) {
        value_3 = arg_1 - 4;
        if (value_3 >= (int)amount_2)
            value_3 = (int)amount_2;
        value_2 = value_3;
    }
    if (amount_1 > 0.0)
        *(float *)&value_1 = minf(1.0, amount_2 - (float)value_2);
    vector_1.m128_u64[0] = 0xC040000040400000LL;
    vector_1.m128_u64[1] = 0xC040000040400000LL;
    vector_2.m128_i32[0] = value_1;
    vector_2.m128_i32[1] = value_1;
    vector_2.m128_i32[2] = value_1;
    vector_2.m128_i32[3] = value_1;
    result = &sky_flight_stage[5 * value_2 + 15];
    value_4 = 0;
    vector_3 = v_mulps(vector_2, vector_1);
    vector_4 = (Vec128)0x3F800000u;
    vector_4.m128_f32[0] = 1.0 - *(float *)&value_1;
    amount_7 = 1.0 - *(float *)&value_1;
    vector_5.m128_f32[0] = vector_4.m128_f32[0] * (float)(vector_4.m128_f32[0] * vector_4.m128_f32[0]);
    value_6 = v_fmadd213ps(vector_1, vector_2, (Vec128)(*(int128 *)0x241800LL)).m128_u64[0];
    value_7 = value_1;
    vector_5.m128_f32[1] = (float)((float)((float)(*(float *)&value_1 * vector_3.m128_f32[0]) * *(float *)&value_1) -
                                   (float)((float)(*(float *)&value_1 * 6.0) * *(float *)&value_1)) +
                           4.0;
    vector_6.m128_u64[0] = vector_5.m128_u64[0];
    vector_6.m128_f32[2] = (float)((float)(*(float *)&value_1 * 3.0) +
                                   (float)((float)(*(float *)&value_1 * (float)(vector_3.m128_f32[1] * *(float *)&value_1)) +
                                           (float)(*(float *)&value_1 * vector_3.m128_f32[0]))) +
                           1.0;
    vector_5.m128_i32[0] = 1086324736;
    vector_5.m128_i32[1] = 1086324736;
    vector_5.m128_i32[2] = 1086324736;
    vector_5.m128_i32[3] = 1086324736;
    vector_6.m128_f32[3] = *(float *)&value_1 * (float)(*(float *)&value_1 * *(float *)&value_1);
    vector_11 = v_divps(vector_6, vector_5);
    vector_7 = v_addps(v_fmadd231ps(v_mulps(vector_2, (Vec128)camera_block_2414f0), vector_2, vector_3), (Vec128)camera_block_241c60);
    vector_3.m128_i32[0] = 1056964608;
    vector_3.m128_i32[1] = 1056964608;
    vector_3.m128_i32[2] = 1056964608;
    vector_3.m128_i32[3] = 1056964608;
    vector_8 = vector_4;
    vector_8.m128_f32[0] = (float)(1.0 - *(float *)&value_1) * (float)-(float)(1.0 - *(float *)&value_1);
    vector_9 = v_shufps(v_movlhps(vector_8, vector_7), vector_7, 216);
    vector_9.m128_f32[3] = *(float *)&value_1 * *(float *)&value_1;
    vector_10 = v_mulps(vector_9, vector_3);
    while (value_4 != 5) {
        amount_3 = 0.0;
        pointer_1 = result;
        value_5 = 0;
        amount_4 = 0.0;
        amount_5 = 0.0;
        while (value_5 != 4) {
            amount_6 = *(float *)pointer_1;
            pointer_1 += 5;
            amount_3 = (float)(amount_6 * vector_11.m128_f32[value_5]) + amount_3;
            amount_4 = (float)(amount_6 * vector_10.m128_f32[value_5]) + amount_4;
            amount_5 = (float)(amount_6 * *(&amount_7 + value_5++)) + amount_5;
        }
        *(float *)(arg_2 + 4 * value_4) = amount_3;
        if (value_4 < 3) {
            *(float *)(arg_3 + 4 * value_4) = amount_4 / 0.75;
            *(float *)(arg_4 + 4 * value_4) = amount_5 / 0.5625;
        }
        ++value_4;
        ++result;
    }
    return result;
}

// Averages the path direction around a time.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/menu/camera.s.
void get_smoothed_path_direction(uint32 arg_1, int64 arg_2, float amount_1, float amount_2) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6;
    uint128 wide_1, wide_3;
    int128 fast_sine_2, wide_2, fast_sine_3;
    float amount_3, amount_4, amount_5, flight_stage_weight, amount_6, amount_7, amount_8;
    int value_1;
    double normalize_path_vector_2;
    uint64 value_2, value_3;
    uint8 buffer_1[12];
    uint8 buffer_2[12];

    amount_8 = amount_2;
    vector_6.m128_f32[0] = amount_1;
    flight_stage_weight = get_flight_stage_weight(arg_1);
    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    wide_3 = AS_UINT64(fast_sine(vector_6.m128_f32[0])) ^ wide_1;
    fast_sine_2 = vector_6.m128_u32[0];
    *(double *)&fast_sine_2 = fast_sine(vector_6.m128_f32[0] + 1.5707963);
    fast_sine_3 = fast_sine_2;
    interpolate_camera_keyframes(arg_1, &value_2, buffer_2, buffer_1, amount_8);
    amount_3 = 0.0;
    amount_4 = maxf(0.0, amount_8);
    AT(uint32, arg_2, 8) = 0;
    *(uint64 *)arg_2 = 0;
    vector_1 = 0u;
    amount_6 = amount_4;
    vector_4 = (Vec128)value_2;
    LOW32(wide_1) = wide_3;
    DWORD1(wide_1) = fast_sine_3;
    vector_5 = (Vec128)(uint64)wide_1;
    value_1 = 1;
    while (value_1 != 5) {
        amount_8 = amount_3;
        vector_6 = vector_1;
        vector_2.m128_f32[0] = (float)(0.64999998 * (float)value_1) + amount_6;
        vector_3 = vector_2;
        vector_3.m128_f32[0] = (float)(vector_2.m128_f32[0] - flight_stage_weight) * 4.0;
        wide_2 = *(uint128 *)&PUT_DOWN(v_cmpltss((Vec128)LOW32(flight_stage_weight), vector_2)) & *(uint128 *)&vector_3;
        interpolate_camera_keyframes(arg_1, &value_3, buffer_2, buffer_1, vector_2.m128_f32[0]);
        vector_3.m128_i32[0] = wide_2;
        vector_3.m128_i32[1] = wide_2;
        vector_3.m128_i32[2] = wide_2;
        vector_3.m128_i32[3] = wide_2;
        ++value_1;
        vector_1 = v_addps(vector_6, v_fmadd132ps(vector_3, v_subps((Vec128)value_3, vector_4), vector_5));
        vector_3.m128_f32[0] = amount_8;
        *(uint64 *)arg_2 = vector_1.m128_u64[0];
        amount_8 = (float)((float)(amount_5 - amount_7) * 0.80000001) + vector_3.m128_f32[0];
        amount_3 = amount_8;
        AT(float, arg_2, 8) = amount_8;
    }
    normalize_path_vector_2 = normalize_path_vector((float *)arg_2);
    if (*(float *)&normalize_path_vector_2 < 0.0099999998) {
        *(uint32 *)arg_2 = wide_3;
        AT(uint32, arg_2, 4) = fast_sine_3;
        AT(uint32, arg_2, 8) = 0;
    }
}
#endif

// Adjusts field of view for zoom and rotates the camera axes.
int64 apply_camera_zoom_and_tilt(int64 arg_1, float *pointer_1, double amount_1, float amount_2) {
    bool value_1;
    double cosine_radians_2, amount_3, amount_5, amount_6;
    Vec128 vector_1, vector_2, vector_3;
    float amount_4, amount_7;
    int64 result;

    value_1 = *(float *)&amount_1 == 1.0;
    cosine_radians_2 = amount_1;
    *(uint64 *)&amount_3 = AT(uint32, arg_1, 80);
    if (!value_1) {
        vector_1 = (Vec128)AT(uint32, arg_1, 80);
        vector_1.m128_f32[0] = *(float *)&amount_3 * 0.0087266462;
        sine_radians(*(float *)&amount_3 * 0.0087266462, cosine_radians_2);
        amount_4 = *(float *)&amount_3 * 0.0087266462;
        *(float *)&cosine_radians_2 =
            *(float *)&cosine_radians_2 * ((double (*)())cosine_radians)(*(double *)vector_1.m128_u64, cosine_radians_2,
                                                                         vector_1.m128_f32[0], *(double *)vector_1.m128_u64);
        vector_2 = vector_1;
        arctangent_of_pair(*(double *)vector_1.m128_u64, cosine_radians_2);
        vector_2.m128_f32[0] = vector_1.m128_f32[0] * 114.59156;
        vector_3 = (Vec128)0x43020000u;
        vector_1.m128_i32[0] = 0x40000000;
        vector_1.m128_i32[1] = 0x40000000;
        vector_1.m128_i32[2] = 0x40000000;
        vector_1.m128_i32[3] = 0x40000000;
        vector_3.m128_i32[0] = minf(130.0, amount_4 * 114.59156);
        *(uint64 *)&amount_3 = v_blendvps(vector_3, vector_1, v_cmpltss(vector_2, (Vec128)0x40000000u)).m128_u64[0];
        AT(uint32, arg_1, 80) = LOW32(amount_3);
    }
    LOW32(amount_3) = minf(*(float *)&amount_3 / 50.0, 1.4);
    amount_7 = sqrtf(*(float *)&amount_3 * sqrtf(*(float *)&amount_3));
    *(float *)&amount_3 = amount_7 * *pointer_1;
    rotate_axis_pair(arg_1, arg_1 + 16, amount_3);
    *(uint64 *)&amount_5 = LOW32(amount_7);
    *(float *)&amount_5 = amount_7 * pointer_1[1];
    rotate_axis_pair(arg_1 + 16, arg_1 + 32, amount_5);
    *(uint64 *)&amount_6 = LOW32(amount_2);
    *(float *)&amount_6 = (float)(amount_7 * pointer_1[2]) + amount_2;
    rotate_axis_pair(arg_1, arg_1 + 32, amount_6);
    return result;
}

// Rotates two axis vectors by an angle.
void rotate_axis_pair(int64 arg_1, int64 arg_2, double amount_1) {
    double amount_2, cosine_radians_2;
    int64 i;
    float amount_3;

    if (*(float *)&amount_1 != 0.0) {
        HIGH32(amount_2) = HIGH32(amount_1);
        *(float *)&amount_2 = *(float *)&amount_1 * 0.017453292;
        cosine_radians_2 = ((double (*)())cosine_radians)(arg_1, arg_2, amount_2);
        sine_radians(*(float *)&amount_2, cosine_radians_2);
        for (i = 0; i != 3; ++i) {
            amount_3 = *(float *)(arg_1 + 4 * i);
            *(float *)(arg_1 + 4 * i) =
                (float)(amount_3 * *(float *)&cosine_radians_2) + (float)(*(float *)&amount_2 * *(float *)(arg_2 + 4 * i));
            *(float *)(arg_2 + 4 * i) = (float)(*(float *)&cosine_radians_2 * *(float *)(arg_2 + 4 * i)) +
                                        (float)(amount_3 * AS_FLOAT(LOW32(amount_2) ^ 0x80000000));
        }
    }
}

// ============================================================================
//  Animations
//  Poses, emote frames, walk styles and game animation clips: hooking the
//  skeleton and cloth, posing bones and starting animations on peds.
//
//  In this file:
//    Pose Hooks                                   7
//    Applying Poses                               21
//    Cloth Vertices                               11
//    Playing Animations                           24
//    Motion Networks                              16
//    Scenario And Actions                         10
//    Pose Math                                    6
//    Animation Lookup                             16
// ============================================================================

#include "functions.h"

// ============================================================================
//  Pose Hooks
// ============================================================================

// Per-frame hook that applies, sends and restores ped bone poses, such as emote frames.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/menu/animations.s.
void update_ped_poses_each_frame(int arg_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8;
    int64 value_1, current_camera_frame_data, value_3, value_5, value_6, value_7, value_12, value_13, value_14, value_22,
        current_emote_clock_start_2, game_global_pointer, value_25, changed_entity;
    int64 value_28, changed_entity_2, value_30, value_31, value_32, value_33, value_34, value_35, value_36, value_37, changed_entity_3,
        value_43, changed_entity_4, value_46;
    int64 value_47, value_49, ped_skeleton_2, value_53, emote_clip_data, value_55, value_57, value_58, current_is_outfit_pose_enabled,
        game_global_pointer_2, k, ped_skeleton_3, value_61, emote_clip_data_2;
    int64 value_65, value_67, value_68, value_69, value_71, value_74, value_80, value_82, value_86, value_87, emote_clip_data_3, value_88,
        current_loaded_emotes_data, emote_clip_data_4;
    int64 value_93, value_94, j, value_101, current_is_model_group_preview_on, value_102, ped_skeleton_7, value_103, value_105, value_106,
        value_107, value_111, value_112, value_113;
    int64 value_114, value_117, value_118, value_119, value_123, value_124, emote_clip_data_5, value_132, value_133;
    uint32 swap_triple_buffer_slot_2, value_8, swap_triple_buffer_slot_3, value_11, value_15, value_20, value_42, value_63, ped_skeleton_4,
        value_75, value_76, value_79, value_97, value_99;
    uint32 value_104, value_108, swap_triple_buffer_slot_4, value_120, value_129;
    int value_4, value_10, ped_skeleton, value_17, value_19, value_21, value_23, lock_spinlock, value_41, value_44, value_48, value_51,
        pack_ped_pose_message_2, value_54;
    int lock_spinlock_2, value_56, protagonist_model_slot, value_60, is_valid, is_valid_2, is_valid_3, value_72, value_73, value_77,
        value_78, value_84, restore_original_bone_values_2, value_85;
    int value_89, value_90, lock_spinlock_3, value_92, frame_to_skeleton, value_95, value_109, value_110, value_121, value_122, value_126,
        value_130, value_131;
    bool value_9, value_24, value_26, value_38, value_40, value_59, value_64, value_96;
    uint64 value_16, value_18, time_microseconds, current_emote_clock_start, value_27, value_29, value_39, value_45, value_50, value_52,
        time_microseconds_2, time_microseconds_3, value_62, value_66;
    uint64 current_emote_clock_start_3, value_81, ped, ped_2, m, ped_3, value_116, n, value_128;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    uint16 value_70;
    char value_83, value_100;
    float amount_1, amount_2, amount_3;
    int32 value_91;
    int value_98;
    double transform_point_between_entities_2, normalize_vector4_2, amount_4;
    void (*value_2)(double);
    int *pointer_1;
    uint32 *pointer_2;
    int *pointer_3;
    uint32 *pointer_4;
    int64 *apply_emote_to_ped_2;
    char *text_1;
    uint32 *pointer_5;
    uint8 *changed_entity_5;
    char *text_2;
    char *text_3;
    int *pointer_6;
    int64 *pointer_7;
    char *text_4;
    int *i;
    int64 *ped_skeleton_5;
    int64 *ped_skeleton_6;
    uint128 *pointer_8;
    uint8 *game_global_pointer_3;
    int *pointer_9;
    int64 *ped_skeleton_8;
    uint32 *pointer_10;
    int16 *pointer_11;
    volatile int32 *value_115;
    uint32 *pointer_12;
    int16 *pointer_13;
    uint32 *pointer_14;
    uint32 *pointer_15;
    uint128 *pointer_16;
    uint32 *pointer_17;
    void (*value_125)(double);
    uint32 *pointer_18;
    double *pointer_19;
    volatile int32 *value_127;
    uint128 buffer_1[2];
    double *pointer_20;
    uint32 *pointer_21;
    int *pointer_22;
    int64 *ped_skeleton_9;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_2);
    value_94 = 0;
    value_1 = long_2cd4c8;
    if (!long_2cd4c8 || !long_2cd4d0 || is_menu_shutting_down)
        return;
    if (arg_1 != 2) {
        if (arg_1 == 1 && (*(uint64 *)GAME_EAB6FE8) < 2u) {
            value_5 = (*(uint64 *)GAME_EAB6FE8) ^ 1LL;
            value_6 = 32008LL * (*(uint64 *)GAME_EAB6FE8) + GAME_C742EE0;
            value_7 = 1040LL * (*(uint64 *)GAME_EAB6FE8) + GAME_C7528F0;
            value_8 = 400;
            if (*(uint32 *)(32008 * value_5 + GAME_C74ABE0) < 0x190u)
                value_8 = *(uint32 *)(32008 * value_5 + GAME_C74ABE0);
            if ((uint32)value_5 == animations_int_2c900c) {
                value_9 = value_8 < active_pose_ped_count;
                value_8 -= active_pose_ped_count;
                if (value_9)
                    value_8 = 0;
            }
            value_10 = 370 - value_8;
            if (value_8 > 0x172)
                value_10 = 0;
            int_2c901c = value_10;
            int_2cd50c = value_8;
            ++ped_pose_frame_counter;
            animations_int_2cd508 += (*(uint64 *)GAME_EB99614) == animations_int_2cd504;
            animations_int_2cd504 = (*(uint64 *)GAME_EB99614);
            animations_int_2c900c = (*(uint64 *)GAME_EAB6FE8);
            active_pose_ped_count = 0;
            swap_triple_buffer_slot_3 = swap_triple_buffer_slot(&int_2c9020);
            value_11 = AT(uint32, value_6, 32000);
            value_12 = AT(uint32, value_7, 1024);
            value_13 = 32908LL * swap_triple_buffer_slot_3;
            if ((uint32)(ped_pose_frame_counter - *(uint32 *)(value_1 + value_13 + 8)) < 9) {
                if (value_11 <= 0x18F && (uint32)value_12 <= 0x20) {
                    value_14 = value_1 + value_13;
                    if (*(uint32 *)(value_1 + 32908LL * swap_triple_buffer_slot_3) <= 0x190u) {
                        value_15 = AT(uint32, value_14, 4);
                        if (value_15 <= 0x1C) {
                            value_16 = (uint32)(32 - value_12);
                            value_133 = AT(uint32, value_7, 1024);
                            if (value_15 < (uint32)value_16)
                                value_16 = value_15;
                            ped_skeleton_9 = (int64 *)value_16;
                            memcpy((uint128 *)(value_7 + 32 * value_12), (char *)(value_14 + 32012), (uint32)(32 * value_16));
                            ped_skeleton = (int)ped_skeleton_9;
                            value_17 = value_133;
                            pointer_2 = (uint32 *)(value_1 + value_13);
                            pointer_3 = (int *)(value_13 + value_1 + 60);
                            value_18 = 0;
                            AT(uint32, value_7, 1024) = (uint32)ped_skeleton_9 + value_133;
                            value_19 = 0;
                            while (1) {
                                value_20 = value_19 + value_11;
                                if (value_18 >= (uint32)*pointer_2 || value_20 >= 0x190)
                                    break;
                                value_21 = *pointer_3;
                                if (*pointer_3 < ped_skeleton) {
                                    value_22 = 80 * value_20;
                                    ++value_19;
                                    wide_2 = *((uint128 *)pointer_3 - 2);
                                    wide_1 = *((uint128 *)pointer_3 - 3);
                                    wide_4 = *(uint128 *)pointer_3;
                                    wide_3 = *((uint128 *)pointer_3 - 1);
                                    wide_5 = *((uint128 *)pointer_3 + 1);
                                    *(uint128 *)(value_6 + value_22 + 48) = *(uint128 *)pointer_3;
                                    *(uint128 *)(value_6 + value_22 + 64) = wide_5;
                                    *(uint128 *)(value_6 + value_22 + 32) = wide_3;
                                    *(uint128 *)(value_6 + value_22 + 48) = wide_4;
                                    AT(uint128, value_6, value_22) = wide_1;
                                    *(uint128 *)(value_6 + value_22 + 16) = wide_2;
                                    if (value_21 >= 0)
                                        *(uint32 *)(value_6 + value_22 + 48) = value_17 + value_21;
                                }
                                ++value_18;
                                pointer_3 += 20;
                            }
                            AT(uint32, value_6, 32000) = value_20;
                            active_pose_ped_count = value_19;
                            animations_int_2cd4e4 += value_19;
                            animations_int_2cd4e8 += ped_skeleton;
                            animations_int_2cd4f8 = value_19;
                            animations_int_2cd4fc += *pointer_2 - value_19;
                        }
                    }
                }
            } else {
                ++animations_int_2cd500;
            }
        }
        return;
    }
    value_2 = (void (*)(double))online_pose_callback;
    if (is_menu_shutting_down || game_blocking_state_flags || !int_2d1184) {
        clear_emote_slots();
        goto LABEL_9;
    }
    if (!atomic_exchange(&int_2d1188, 1)) {
        if (!playing_emote_number) {
            clear_emote_slots();
            goto LABEL_287;
        }
        time_microseconds = get_time_microseconds();
        current_emote_clock_start = time_microseconds - pose_rate_last_time;
        if (time_microseconds >= pose_rate_last_time) {
            value_23 = HIGH32(long_2d1440);
            current_emote_clock_start_2 = emote_clock_start;
            if (HIGH32(long_2d1440)) {
                if (current_emote_clock_start - (uint64)emote_clock_start >= 0xF4240)
                    current_emote_clock_start = emote_clock_start;
            } else {
                value_23 = 0;
            }
        } else {
            current_emote_clock_start_2 = emote_clock_start;
            value_23 = HIGH32(long_2d1440);
            current_emote_clock_start = emote_clock_start;
        }
        value_125 = value_2;
        if (value_23 && current_emote_clock_start - current_emote_clock_start_2 < 0x186A0) {
            current_emote_clock_start_3 = *((uint64 *)&emote_clock_start + 1);
            if ((uint32)long_2d1440 == (*(uint64 *)GAME_EB99614)) {
            LABEL_229:
                value_80 = 0;
                value_81 = (current_emote_clock_start_3 + 500) / 0x3E8;
                if ((uint32)value_81 < 0xA0) {
                    vector_1 = vector_2;
                    vector_1.m128_f32[0] = (float)((int)value_81 + 1) / 161.0;
                } else {
                    vector_1 = (Vec128)0x3F800000u;
                }
                value_82 = long_2d1448;
                ped_skeleton_5 = (uint64 *)(&loc_217 + 1);
                LOW32(pointer_20) = vector_1.m128_i32[0];
                LOW32(pointer_22) = 0;
                LOW32(pointer_21) = 0;
                vector_7.m128_i32[0] = 0;
                value_128 = value_81;
                while (1) {
                    if (value_80 == 6150720) {
                        int_2d1460 = vector_7.m128_i32[0];
                        int_2d1464 = (int)pointer_21;
                        int_2d1468 = (int)pointer_22;
                        value_2 = value_125;
                    LABEL_287:
                        int_2d1188 = 0;
                        goto LABEL_9;
                    }
                    value_83 = 1;
                    value_133 = value_82;
                    value_84 = *((uint32 *)&pose_rate_last_time + (uint64)ped_skeleton_5 - 534);
                    if (value_84 && (ped = get_ped_by_pool_index(value_84 & 0x1FFFF)) != 0) {
                        ped_2 = ped;
                        if (AT(uint32, ped, 156) == value_84) {
                            ped_skeleton_9 = ped_skeleton_5;
                            goto LABEL_245;
                        }
                        value_83 = 0;
                    } else {
                        ped_2 = 0;
                    }
                    if (loaded_emotes_data)
                        AT(uint64, loaded_emotes_data, value_80) = 0;
                    if (!value_84) {
                        value_86 = value_133;
                        goto LABEL_285;
                    }
                    ped_skeleton_9 = ped_skeleton_5;
                    restore_original_bone_values_2 = 0;
                    if (value_83 || AT(uint32, ped_2, 156) != value_84)
                        goto LABEL_274;
                LABEL_245:
                    value_85 = (!value_80 || int_2d1450) && animations_int_2d13a4 != 0;
                    ped_skeleton_6 = (int64 *)get_ped_skeleton((uint8 *)ped_2);
                    vector_8.m128_i32[0] = AT(uint32, ped_2, 156);
                    value_87 = emote_table + ((playing_emote_number - 1LL) << 7) + 16;
                    emote_clip_data_3 = get_emote_clip_data(emote_table, playing_emote_number - 1, value_85);
                    if (!value_85 || (value_88 = 126, !AT(uint32, value_87, 96)))
                        value_88 = 124;
                    value_89 = AT(uint16, value_87, value_88);
                    value_90 = int_2d139c;
                    vector_1 = vector_2;
                    vector_1.m128_f32[0] = (float)value_89;
                    amount_1 = (float)value_89 * 0.001;
                    current_loaded_emotes_data = loaded_emotes_data;
                    if (!loaded_emotes_data)
                        goto LABEL_265;
                    if (!ped_skeleton_6 || !emote_clip_data_3) {
                        AT(uint64, loaded_emotes_data, value_80) = 0;
                    LABEL_265:
                        if (ped_skeleton_6)
                            goto LABEL_268;
                        restore_original_bone_values_2 = 0;
                        goto LABEL_274;
                    }
                    vector_6.m128_i32[0] = (*(uint64 *)GAME_EB99614);
                    emote_clip_data_4 = emote_clip_data_3;
                    *(float *)&value_132 = (float)value_89 * 0.001;
                    value_127 = (volatile int32 *)(loaded_emotes_data + value_80 + 16);
                    lock_spinlock_3 = try_lock_spinlock(value_127);
                    emote_clip_data_3 = emote_clip_data_4;
                    if (!lock_spinlock_3)
                        goto LABEL_268;
                    value_91 = vector_8.m128_i32[0];
                    vector_1 = (Vec128)(uint32)pointer_20;
                    *(uint64 *)(current_loaded_emotes_data + value_80 + 8) = emote_clip_data_4;
                    *(uint32 *)(current_loaded_emotes_data + value_80 + 24) = value_91;
                    value_92 = value_128;
                    *(uint32 *)(current_loaded_emotes_data + value_80 + 20) = value_90;
                    *(uint32 *)(current_loaded_emotes_data + value_80 + 28) = value_92;
                    *(uint32 *)(current_loaded_emotes_data + value_80 + 32) = vector_1.m128_i32[0];
                    *(float *)(current_loaded_emotes_data + value_80 + 36) = amount_1;
                    AT(uint64, current_loaded_emotes_data, value_80) = ped_skeleton_6;
                    if (*(uint32 *)(current_loaded_emotes_data + value_80 + 40) != value_90 ||
                        *(uint32 *)(current_loaded_emotes_data + value_80 + 44) != vector_8.m128_i32[0] ||
                        !*(uint32 *)(current_loaded_emotes_data + value_80 + 48) ||
                        (uint32)(vector_6.m128_i32[0] - *(uint32 *)(current_loaded_emotes_data + value_80 + 52)) >= 3) {
                        *value_127 = 0;
                    LABEL_268:
                        value_93 = value_133;
                        emote_clip_data_5 = emote_clip_data_3;
                        if (vector_8.m128_i32[0] != AT(uint32, value_133, 39264)) {
                            *(float *)&value_132 = amount_1;
                            end_emote_on_slot(value_133);
                        }
                        AT(uint32, value_133, 39264) = vector_8.m128_i32[0];
                        AT(float, value_93, 64) = amount_1;
                        vector_1 = (Vec128)(uint32)pointer_20;
                        restore_original_bone_values_2 = restore_original_bone_values(value_93, ped_skeleton_6);
                        frame_to_skeleton =
                            apply_emote_frame_to_skeleton(value_93, emote_clip_data_5, (uint32)ped_skeleton_6, value_128, 0, 0, 0);
                        if (frame_to_skeleton)
                            restore_original_bone_values_2 = frame_to_skeleton;
                        if (restore_original_bone_values_2 > 0)
                            game_1CFF300(ped_skeleton_6, emote_clip_data_5, value_94);
                        goto LABEL_274;
                    }
                    restore_original_bone_values_2 = *(uint32 *)(current_loaded_emotes_data + value_80 + 64);
                    *(uint32 *)(current_loaded_emotes_data + value_80 + 16) = 0;
                    if (restore_original_bone_values_2 <= 0 || animations_int_2c99c0)
                        goto LABEL_268;
                LABEL_274:
                    if (value_80) {
                        value_95 = 0;
                        value_96 = restore_original_bone_values_2 > 0;
                        if (restore_original_bone_values_2 <= 0) {
                            value_86 = value_133;
                            ped_skeleton_5 = ped_skeleton_9;
                            value_99 = 0;
                        } else {
                            ped_skeleton_5 = ped_skeleton_9;
                            value_97 = *((uint8 *)&pose_rate_last_time + (uint64)ped_skeleton_9);
                            value_98 = (char)value_97 > 0;
                            value_99 = value_97 >> 7;
                            LOW32(pointer_21) = value_98 + (uint32)pointer_21;
                            value_86 = value_133;
                        }
                        LOW8(value_95) = value_96;
                        LOW32(pointer_22) = value_99 + (uint32)pointer_22;
                        vector_7.m128_i32[0] += value_95;
                    } else {
                        value_100 = restore_original_bone_values_2 <= 0;
                        if (restore_original_bone_values_2 <= 0)
                            restore_original_bone_values_2 = 0;
                        int_2d1454 = restore_original_bone_values_2;
                        if (value_100) {
                            atomic_increment(&int_2d145c);
                        } else {
                            ++animations_int_2d1458;
                            int_2d145c = 0;
                        }
                        value_86 = value_133;
                        ped_skeleton_5 = ped_skeleton_9;
                    }
                LABEL_285:
                    ped_skeleton_5 = (int64 *)((char *)ped_skeleton_5 + 1);
                    value_80 += 47680;
                    value_82 = value_86 + 39280;
                }
            }
            HIGH32(long_2d1440) = value_23 + ((int)current_emote_clock_start - (int)current_emote_clock_start_2 - value_23) / 8;
            value_78 = ((int)current_emote_clock_start - DWORD2(emote_clock_start) - HIGH32(long_2d1440)) / 8;
            value_100 =
                (HIGH32(long_2d1440) + value_78 < 0) ^ __OFADD__(HIGH32(long_2d1440), value_78) | (HIGH32(long_2d1440) + value_78 == 0);
            value_79 = HIGH32(long_2d1440) + value_78;
            if (!value_100) {
                current_emote_clock_start_3 = value_79 + *((uint64 *)&emote_clock_start + 1);
                *((uint64 *)&emote_clock_start + 1) = current_emote_clock_start_3;
            }
        } else {
            *((uint64 *)&emote_clock_start + 1) = current_emote_clock_start;
            HIGH32(long_2d1440) = 33333;
            current_emote_clock_start_3 = current_emote_clock_start;
        }
        LOW32(long_2d1440) = (*(uint64 *)GAME_EB99614);
        *(uint64 *)&emote_clock_start = current_emote_clock_start;
        goto LABEL_229;
    }
LABEL_9:
    if (value_2)
        value_2(*(double *)vector_1.m128_u64);
    current_camera_frame_data = camera_frame_data;
    if (!camera_frame_data || atomic_exchange((volatile int32 *)(camera_frame_data + 1672), 1))
        goto LABEL_138;
    if (is_menu_shutting_down)
        goto LABEL_137;
    value_133 = current_camera_frame_data;
    swap_triple_buffer_slot_2 = swap_triple_buffer_slot(&int_2c99c4);
    value_3 = value_133;
    vector_8.m128_u64[0] = 152LL * swap_triple_buffer_slot_2;
    pointer_1 = (int *)(value_133 + vector_8.m128_u64[0] + 1208);
    int_2d0dd8 = 0;
    if ((uint32)((*(uint64 *)GAME_EB99614) - *(uint32 *)(value_133 + vector_8.m128_u64[0] + 1216)) > 2)
        goto LABEL_16;
    if (AT(uint8, game_world_state, 10402))
        goto LABEL_16;
    value_4 = *pointer_1;
    if (!*pointer_1)
        goto LABEL_16;
    if (value_4 != 1)
        goto LABEL_54;
    if (*(uint32 *)(value_133 + 1072LL * *(int *)(value_133 + vector_8.m128_u64[0] + 1228) + 1692) ==
        *(uint32 *)(value_133 + vector_8.m128_u64[0] + 1220)) {
    LABEL_16:
        value_4 = 0;
        if (!AT(uint32, value_133, 330092) && !*(uint32 *)((char *)0x51BD4LL + value_133) && !AT(uint32, value_133, 339516) &&
            !AT(uint32, value_133, 344228))
            goto LABEL_74;
        goto LABEL_54;
    }
    value_4 = 1;
LABEL_54:
    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    pointer_22 = (int *)(value_133 + vector_8.m128_u64[0] + 1208);
    if ((uint32)is_valid_pointer(game_global_pointer) &&
        AT(uint32, game_global_pointer, 156) == *(uint32 *)(value_133 + vector_8.m128_u64[0] + 1212)) {
        pointer_4 = 0;
        if (value_4)
            pointer_4 = (uint32 *)(value_133 + vector_8.m128_u64[0] + 1208);
        value_24 = value_4 == 2;
    } else {
        value_24 = 0;
        pointer_4 = 0;
    }
    value_25 = 0;
    apply_emote_to_ped_2 =
        (int64 *)apply_emote_to_ped(value_133, value_133 + 325424, (int64)0x68F50LL + value_133, pointer_4, game_global_pointer, 0);
    value_3 = value_133;
    text_1 = (char *)0x50998LL + value_133;
    animations_int_2d1988 = AT(uint32, value_133, 330092);
    animations_int_2d198c -= (animations_int_2d1988 == 0) - 1;
    ped_skeleton_9 = apply_emote_to_ped_2;
    value_26 = value_24 && apply_emote_to_ped_2 != 0;
    value_27 = vector_8.m128_u64[0] + value_133 + 1276;
    while (value_25 != 108) {
        if (*((uint32 *)text_1 + 1167) &&
            (!value_26 || !*(uint32 *)(value_27 + value_25 - 32) || AT(uint32, value_27, value_25) != *((uint32 *)text_1 + 1168))) {
            changed_entity = get_changed_entity_by_handle(*((uint32 *)text_1 + 1168), game_global_pointer);
            apply_emote_to_ped(value_133, text_1, 0, 0, changed_entity, 0);
            value_3 = value_133;
        }
        text_1 += 4712;
        value_25 += 36;
    }
    pointer_1 = pointer_22;
    if (value_26) {
        value_28 = 330136;
        pointer_5 = (uint32 *)(vector_8.m128_u64[0] + value_3 + 1244);
        while (value_28 != 344272) {
            if (*pointer_5) {
                value_29 = value_3 + value_28;
                changed_entity_2 = get_changed_entity_by_handle(pointer_5[8], game_global_pointer);
                apply_emote_to_ped(value_133, value_29, 0, pointer_5, changed_entity_2, ped_skeleton_9);
                value_3 = value_133;
            }
            pointer_5 += 9;
            value_28 += 4712;
        }
    }
LABEL_74:
    if (!pointer_1[37])
        AT(uint32, value_3, 1668) = pointer_1[36];
    vector_7.m128_u64[0] = read_game_global_pointer(GAME_E0DBCB0);
    if ((uint32)is_valid_pointer(vector_7.m128_i64[0])) {
        value_30 = value_133;
        value_31 = 0;
        vector_8.m128_i32[0] = 0;
        LOW32(ped_skeleton_9) = 0;
    LABEL_78:
        value_32 = 37264 * value_31;
        value_33 = 4712 * value_31++;
        value_34 = -467168 - value_32;
        value_35 = -344272 - value_33;
        value_36 = value_32 + 467176;
        value_37 = value_33 + 348940;
        while (value_31 != 17) {
            if (AT(uint32, value_30, value_37) ||
                (vector_1 = (Vec128) * (uint32 *)(value_30 + value_36 + 16), vector_1.m128_f32[0] >= 1.0)) {
                lock_spinlock = try_lock_spinlock((volatile int32 *)(value_30 + value_36));
                value_30 = value_133;
                if (lock_spinlock) {
                    vector_1 = (Vec128) * (uint32 *)(value_133 + value_36 + 16);
                    value_38 = vector_1.m128_f32[0] >= 1.0 && !*(uint64 *)(value_133 + value_36 + 37248) &&
                               (uint32)((*(uint64 *)GAME_EB99614) - *(uint32 *)(value_133 + value_36 + 4)) <= 2 &&
                               AT(uint8, game_world_state, 10402) == 0;
                    value_39 = value_133 - value_35;
                    value_40 = AT(uint32, value_133, value_37) == 0;
                    value_41 = value_38;
                    pointer_22 = (int *)value_39;
                    if (value_40) {
                    LABEL_93:
                        if (value_41) {
                            value_42 = *(uint32 *)(value_30 + value_36 + 8);
                            goto LABEL_95;
                        }
                    } else {
                        value_42 = *(uint32 *)(value_133 + value_37 + 4);
                        if (!value_38 || value_42 != *(uint32 *)(value_133 + value_36 + 8)) {
                            changed_entity_3 = get_changed_entity_by_handle(value_42, vector_7.m128_i64[0]);
                            apply_emote_to_ped(value_133, pointer_22, 0, 0, changed_entity_3, 0);
                            value_30 = value_133;
                            goto LABEL_93;
                        }
                    LABEL_95:
                        vector_1 = 0u;
                        LOW32(buffer_1[0]) = 3;
                        *(uint64 *)((char *)buffer_1 + 4) = value_42;
                        memset((char *)buffer_1 + 12, 0, 20);
                        value_43 = value_30 - value_34;
                        value_129 = value_42;
                        changed_entity_4 = get_changed_entity_by_handle(value_42, vector_7.m128_i64[0]);
                        apply_emote_to_ped(value_133, pointer_22, value_43, buffer_1, changed_entity_4, 0);
                        value_30 = value_133;
                    }
                    value_44 = AT(uint32, value_30, value_37) + (uint32)ped_skeleton_9;
                    vector_8.m128_i32[0] += value_41;
                    LOW32(ped_skeleton_9) = value_44;
                    AT(uint32, value_30, value_36) = 0;
                    goto LABEL_78;
                }
            }
            ++value_31;
            value_36 += 37264;
            value_34 -= 37264;
            value_35 -= 4712;
            value_37 += 4712;
        }
        value_45 = 425744;
        value_46 = 423056;
        animations_int_2d0dd4 = vector_8.m128_i32[0];
        animations_int_2d0ddc = (int)ped_skeleton_9;
        ped_skeleton_9 = 0;
        LOW32(value_132) = 0;
        emote_clip_data_5 = value_30 + 419664;
        value_47 = 5700LL * (uint32)ped_pose_write_index;
        pointer_21 = (uint32 *)(value_30 + value_47 + 1063392);
        while (value_46 != 425744) {
            value_48 = 0;
            if (!AT(uint8, game_world_state, 10402))
                value_48 = *(uint32 *)(value_30 + value_45 + 654748);
            *(uint32 *)(value_30 + value_47 + 1063396) = value_48;
            *(uint16 *)(value_30 + value_47 + 1063400) = 0;
            if (value_48) {
                value_49 = value_46;
                value_50 = value_45;
                changed_entity_5 = (uint8 *)get_changed_entity_by_handle(value_48, vector_7.m128_i64[0]);
                if (changed_entity_5)
                    ped_skeleton_2 = get_ped_skeleton(changed_entity_5);
                else
                    ped_skeleton_2 = 0;
                value_30 = value_133;
                value_45 = value_50;
                value_46 = value_49;
            } else {
                ped_skeleton_2 = 0;
            }
            value_51 = *(uint32 *)(value_30 + value_47 + 1063396);
            if (AT(uint32, value_30, value_45) != value_51) {
                AT(uint32, value_30, value_45) = value_51;
                AT(uint64, value_30, value_46) = 0;
            }
            vector_8.m128_u64[0] = value_45;
            if ((uint32)is_valid_pointer(ped_skeleton_2)) {
                value_52 = value_46;
                value_53 = value_133;
                emote_clip_data = emote_clip_data_5;
                pointer_22 = (int *)value_52;
                if ((uint32)capture_ped_bone_pose(emote_clip_data_5, value_133 + value_52, ped_skeleton_2)) {
                    AT(uint16, value_53, 422400) = 0;
                    vector_1 = 0u;
                    AT(uint128, value_53, 419712) = 0u;
                    pack_ped_pose_message_2 = pack_ped_pose_message(emote_clip_data, (uint8 *)(value_53 + value_47 + 1063402), 348);
                    *(uint16 *)(value_53 + value_47 + 1063400) = pack_ped_pose_message_2;
                    LOW32(value_132) = value_132 - ((pack_ped_pose_message_2 == 0) - 1);
                }
                value_30 = value_53;
                value_46 = (int64)pointer_22;
            } else {
                value_30 = value_133;
            }
            value_47 += 356;
            value_46 += 168;
            value_45 = vector_8.m128_u64[0] + 4;
            ped_skeleton_9 = (int64 *)(value_48 | (uint32)ped_skeleton_9);
        }
        animations_int_2d0dd0 = value_132;
        if ((uint32)ped_skeleton_9) {
            *pointer_21 = (*(uint64 *)GAME_EB99614);
            ped_pose_write_index = atomic_exchange(&int_2c99d0, ped_pose_write_index | 4) & 3;
        }
    }
    time_microseconds_2 = get_time_microseconds();
    current_camera_frame_data = value_133;
    time_microseconds_3 = time_microseconds_2;
    value_54 = 0;
    value_55 = 0;
    text_2 = (char *)0x68F58LL + value_133;
    while (value_55 != 633488) {
        if (!*(uint64 *)((char *)0x68F50LL + current_camera_frame_data + value_55)) {
            vector_1 = (Vec128) * (uint32 *)(current_camera_frame_data + value_55 + 429928);
            if (vector_1.m128_f32[0] <= 0.0)
                goto LABEL_126;
        }
        lock_spinlock_2 = try_lock_spinlock((volatile int32 *)&text_2[value_55]);
        current_camera_frame_data = value_133;
        value_56 = 1;
        if (!lock_spinlock_2)
            goto LABEL_127;
        if (AT(uint8, game_world_state, 10402))
            goto LABEL_124;
        value_57 = *(uint64 *)((char *)0x720D8LL + value_133 + value_55);
        value_58 = time_microseconds_3 - value_57;
        if (time_microseconds_3 - value_57 >= 0x30D40 && value_57 != 0)
            goto LABEL_124;
        if (value_57) {
            if (value_58 < 0) {
                vector_1 = vector_2;
                vector_1.m128_f32[0] = (float)(((uint64)value_58 >> 1) | value_58 & 1) + (float)(((uint64)value_58 >> 1) | value_58 & 1);
            } else {
                vector_1 = vector_2;
                vector_1.m128_f32[0] = (float)value_58;
            }
            vector_1.m128_f32[0] = (float)(vector_1.m128_f32[0] / -200000.0) + 1.0;
            *(uint32 *)(value_133 + value_55 + 429928) = vector_1.m128_i32[0];
            *(uint32 *)(current_camera_frame_data + value_55 + 429916) = (*(uint64 *)GAME_EB99614);
            goto LABEL_125;
        }
        if ((uint32)((*(uint64 *)GAME_EB99614) - *(uint32 *)(value_133 + value_55 + 429916)) > 8) {
        LABEL_124:
            *(uint32 *)(value_133 + value_55 + 429928) = 0;
            *(uint64 *)((char *)0x720D8LL + current_camera_frame_data + value_55) = 0;
            *(uint64 *)((char *)0x68F50LL + current_camera_frame_data + value_55) = 0;
            vector_1 = 0u;
        } else {
            vector_1 = (Vec128) * (uint32 *)(value_133 + value_55 + 429928);
        }
    LABEL_125:
        *(uint32 *)((char *)0x68F58LL + current_camera_frame_data + value_55) = 0;
        value_54 |= vector_1.m128_f32[0] > 0.0;
    LABEL_126:
        value_56 = value_54;
    LABEL_127:
        value_55 += 37264;
        value_54 = value_56;
    }
    if (!value_54)
        atomic_compare_exchange(&remote_pose_apply_callback, 0, apply_pose_for_remote_ped);
LABEL_137:
    AT(uint32, current_camera_frame_data, 1672) = 0;
LABEL_138:
    current_is_outfit_pose_enabled = (uint32)is_outfit_pose_enabled;
    if (is_menu_open)
        value_59 = menu_page_number == 157;
    else
        value_59 = 0;
    if (value_59 || is_outfit_pose_enabled || animations_long_2d1480 || is_model_group_preview_on) {
        if (is_any_feature_active()) {
            if ((uint32)current_is_outfit_pose_enabled &&
                (integrity_block_frame || is_menu_shutting_down || (player_state_flags & 0x10) != 0)) {
                is_outfit_pose_enabled = 0;
                ++game_native_call_count;
            }
            if (is_model_group_preview_on) {
                is_model_group_preview_on = 0;
                ++game_native_call_count;
            }
            goto LABEL_314;
        }
        game_global_pointer_2 = read_game_global_pointer(GAME_E0DBCB0);
        protagonist_model_slot = find_protagonist_model_slot(game_global_pointer_2);
        if (protagonist_model_slot < 0)
            value_60 = 0;
        else
            value_60 = AT(uint32, game_global_pointer_2, 156);
        k = (uint32)animated_ped_model;
        if ((uint32)(current_is_outfit_pose_enabled + 12) < 0x19 && protagonist_model_slot >= 0 && value_60 != 0 &&
            animated_ped_object == game_global_pointer_2 && animated_ped_model == value_60 &&
            animated_ped_emote_index == protagonist_model_slot) {
            animated_ped_object = game_global_pointer_2;
            animated_ped_model = value_60;
            animated_ped_emote_index = protagonist_model_slot;
            goto LABEL_163;
        }
        if ((uint32)current_is_outfit_pose_enabled) {
            is_outfit_pose_enabled = 0;
            ++game_native_call_count;
        }
        LOW8(k) = animated_ped_model == value_60;
        if (animated_ped_emote_index != protagonist_model_slot || animated_ped_model != value_60 ||
            animated_ped_object != game_global_pointer_2) {
            animations_long_2d1488 = 0;
            animations_long_2d1480 = 0;
        }
        current_is_outfit_pose_enabled = 0;
        animated_ped_object = game_global_pointer_2;
        animated_ped_model = value_60;
        animated_ped_emote_index = protagonist_model_slot;
        if (value_60) {
        LABEL_163:
            if (animations_long_2d1480 != 0 || value_59 || (uint32)current_is_outfit_pose_enabled != 0) {
                ped_skeleton_3 = get_ped_skeleton((uint8 *)game_global_pointer_2);
                goto LABEL_167;
            }
            current_is_outfit_pose_enabled = 0;
        }
        ped_skeleton_3 = 0;
    LABEL_167:
        if (!(uint32)is_valid_pointer(ped_skeleton_3)) {
            value_74 = 0;
            value_64 = 0;
            goto LABEL_300;
        }
        value_61 = AT(uint32, ped_skeleton_3, 20);
        value_62 = AT(uint32, ped_skeleton_3, 468);
        value_63 = AT(uint32, ped_skeleton_3, 472);
        value_133 = *(uint64 *)ped_skeleton_3;
        is_valid = is_valid_pointer(value_133);
        value_64 = 0;
        if (is_valid && (uint32)(value_61 - 49) >= 0xFFFFFFD0 && (uint32)value_62 <= 0xFFF && value_63 >= 2 &&
            value_63 <= (uint32)value_62) {
            emote_clip_data_2 = value_61;
            emote_clip_data_5 = value_61;
            if ((uint32)value_61 < 2 ||
                (uint32)is_valid_pointer(AT(uint64, ped_skeleton_3, 408)) &&
                    (is_valid_2 = is_valid_pointer(AT(uint64, ped_skeleton_3, 416)), emote_clip_data_2 = emote_clip_data_5, is_valid_2)) {
                k = (int64)buffer_1 + 8;
                vector_1 = 0u;
                ped_skeleton_9 = 0;
                buffer_1[0] = 0u;
                value_65 = value_133 + 96 * value_63 + 48;
                value_130 = 0;
                value_131 = 0;
                value_66 = 0;
                pointer_22 = (int *)value_62;
                vector_7.m128_u64[0] = ped_skeleton_3;
                LOW32(pointer_21) = value_63;
                value_132 = current_is_outfit_pose_enabled;
                while (1) {
                    if (value_66 == emote_clip_data_2) {
                        if ((uint32)value_62 != (uint32)ped_skeleton_9 || value_130 != 3 && value_131 != 3)
                            goto LABEL_298;
                        text_4 = (char *)buffer_1;
                        k = (int64)buffer_1 + 8;
                        if (value_130 != 3)
                            text_4 = (char *)buffer_1 + 8;
                        value_75 = *((uint32 *)buffer_1 + 2 * (value_130 != 3));
                        if (value_75 >= (uint32)pointer_21)
                            goto LABEL_298;
                        k = value_130 != 3;
                        value_76 = *((uint32 *)buffer_1 + 2 * k + 1);
                        LOW8(k) = value_76 >= (uint32)pointer_21;
                        if (value_76 >= (uint32)pointer_21 || value_75 == value_76)
                            goto LABEL_298;
                        k = 0;
                        for (i = 0; pointer_22 != i; i = (int *)((char *)i + 1)) {
                            value_77 = *(int16 *)(value_65 + 2LL * (uint64)i);
                            if (value_77 < -1 || (int)pointer_21 <= value_77)
                                goto LABEL_298;
                            k = (value_75 == value_77 || value_76 == value_77) + (uint32)k;
                        }
                        if ((uint32)k != 2)
                            goto LABEL_298;
                        vector_1 = (Vec128)0x3DCCCCCDu;
                        for (j = 0; j != 2; ++j) {
                            value_101 = value_133 + (uint32)(48 * *(uint32 *)&text_4[4 * j]) + 32;
                            k = 0;
                            (&pointer_18)[j] = (uint32 *)value_101;
                            while (k != 3) {
                                amount_2 = *(float *)(value_101 + 4 * k);
                                if (amount_2 > 0.1) {
                                    ++k;
                                    if (amount_2 < 4.0)
                                        continue;
                                }
                                goto LABEL_298;
                            }
                        }
                        if (is_any_feature_active()) {
                        LABEL_298:
                            ped_skeleton_3 = vector_7.m128_u64[0];
                            value_74 = value_133;
                            value_64 = 0;
                            goto LABEL_299;
                        }
                        ped_skeleton_3 = vector_7.m128_u64[0];
                        value_74 = value_133;
                        value_64 = value_133 == *(uint64 *)vector_7.m128_u64[0];
                    LABEL_299:
                        LOW32(current_is_outfit_pose_enabled) = value_132;
                    LABEL_300:
                        current_is_model_group_preview_on = (uint32)is_model_group_preview_on;
                        if (is_model_group_preview_on != value_64) {
                            is_model_group_preview_on = value_64;
                            ++game_native_call_count;
                        }
                        LOW8(current_is_model_group_preview_on) = (uint32)current_is_outfit_pose_enabled != 0;
                        if ((uint32)current_is_outfit_pose_enabled != 0 && value_64) {
                            vector_1 = (Vec128)0x3C23D70Au;
                            pointer_8 = buffer_1;
                            value_102 = 0;
                            vector_1.m128_f32[0] = (float)((float)(int)current_is_outfit_pose_enabled * 0.0099999998) + 1.0;
                            while (value_102 != 2) {
                                current_is_model_group_preview_on = (int64)(&pointer_18)[value_102];
                                for (k = 0; k != 3; ++k) {
                                    amount_3 = *(float *)(current_is_model_group_preview_on + 4 * k);
                                    *((float *)pointer_8 + k) = amount_3;
                                    *(float *)(current_is_model_group_preview_on + 4 * k) = vector_1.m128_f32[0] * amount_3;
                                }
                                ++value_102;
                                pointer_8 = (uint128 *)((char *)pointer_8 + 12);
                            }
                            game_1CFF300(ped_skeleton_3, k, current_is_model_group_preview_on);
                            pointer_16 = buffer_1;
                            value_123 = 0;
                            while (value_123 != 2) {
                                pointer_17 = (&pointer_18)[value_123++];
                                pointer_17[2] = *((uint32 *)pointer_16 + 2);
                                value_124 = *(uint64 *)pointer_16;
                                pointer_16 = (uint128 *)((char *)pointer_16 + 12);
                                *(uint64 *)pointer_17 = value_124;
                            }
                            animations_long_2d1480 = ped_skeleton_3;
                            animations_long_2d1488 = value_74;
                            animations_int_2d1498 = 1;
                            goto LABEL_315;
                        }
                        if (value_64 && ped_skeleton_3 == animations_long_2d1480 && value_74 == animations_long_2d1488)
                            game_1CFF300(ped_skeleton_3, k, current_is_model_group_preview_on);
                        animations_long_2d1488 = 0;
                        animations_long_2d1480 = 0;
                    LABEL_314:
                        animations_int_2d1498 = 0;
                        goto LABEL_315;
                    }
                    value_67 = *(uint64 *)(ped_skeleton_3 + 8 * value_66 + 24);
                    vector_8.m128_u64[0] = value_66;
                    value_68 = value_65;
                    if (!(uint32)is_valid_pointer(value_67))
                        goto LABEL_298;
                    value_69 = AT(uint64, value_67, 40);
                    value_70 = AT(uint16, value_67, 108);
                    if (!(uint32)is_valid_pointer(value_69))
                        goto LABEL_298;
                    if (!value_70)
                        goto LABEL_298;
                    if ((int)pointer_22 - (int)ped_skeleton_9 < (uint32)value_70)
                        goto LABEL_298;
                    value_65 = value_68;
                    if (!vector_8.m128_u64[0]) {
                        if (*(uint32 *)(vector_7.m128_u64[0] + 464) != value_70)
                            goto LABEL_298;
                        if (!(uint32)is_valid_pointer(AT(uint64, value_67, 48)))
                            goto LABEL_298;
                        is_valid_3 = is_valid_pointer(AT(uint64, value_67, 64));
                        value_65 = value_68;
                        if (!is_valid_3)
                            goto LABEL_298;
                    }
                    value_71 = 0;
                    ped_skeleton_4 = (uint32)ped_skeleton_9;
                    while (80LL * value_70 != value_71) {
                        value_72 = *(uint32 *)(value_69 + value_71 + 28);
                        k = 0;
                        if (value_72 == 687647584) {
                            text_3 = (char *)buffer_1;
                            pointer_6 = &value_130;
                        } else if (value_72 == 2138031010) {
                            text_3 = (char *)buffer_1 + 8;
                            pointer_6 = &value_131;
                        } else {
                            if (value_72 == 2032009232) {
                                text_3 = (char *)buffer_1 + 8;
                                pointer_6 = &value_131;
                            } else {
                                if (value_72 != 1737508432)
                                    goto LABEL_199;
                                text_3 = (char *)buffer_1;
                                pointer_6 = &value_130;
                            }
                            k = 1;
                        }
                        value_73 = *pointer_6;
                        if (_bittest(&value_73, k))
                            goto LABEL_298;
                        k = (uint32)k;
                        *pointer_6 = (1 << k) | value_73;
                        *(uint32 *)&text_3[4 * (uint32)k] = *(int16 *)(value_65 + 2LL * ped_skeleton_4);
                    LABEL_199:
                        value_71 += 80;
                        ++ped_skeleton_4;
                    }
                    LOW32(value_62) = (uint32)pointer_22;
                    emote_clip_data_2 = emote_clip_data_5;
                    pointer_7 = (int64 *)(value_70 + (uint32)ped_skeleton_9);
                    ped_skeleton_3 = vector_7.m128_u64[0];
                    ped_skeleton_9 = pointer_7;
                    value_66 = vector_8.m128_u64[0] + 1;
                }
            }
            value_64 = 0;
        }
        value_74 = value_133;
        goto LABEL_300;
    }
LABEL_315:
    if ((uint8)animations_byte_2d1025 | (uint8)animations_byte_2d10bd && (uint32)try_lock_spinlock(&portal_pair_state)) {
        game_global_pointer_3 = (uint8 *)read_game_global_pointer(GAME_E0DBCB0);
        if (game_global_pointer_3) {
            ped_skeleton_9 = (int64 *)get_ped_skeleton(game_global_pointer_3);
            if (ped_skeleton_9) {
                for (m = 0; m < 76; m += 38LL) {
                    pointer_9 = &portal_records[m];
                    if (BYTE1(portal_records[m + 1])) {
                        if (!*pointer_9)
                            goto LABEL_343;
                        ped_3 = get_ped_by_pool_index(*pointer_9 & 0x1FFFF);
                        if (ped_3) {
                            if (AT(uint32, ped_3, 156) == *pointer_9) {
                                ped_skeleton_7 = get_ped_skeleton((uint8 *)ped_3);
                                if (ped_skeleton_7) {
                                    ped_skeleton_8 = (int64 *)ped_skeleton_7;
                                    if ((uint32)read_skeleton_layout(ped_skeleton_9, buffer_1)) {
                                        if ((uint32)read_skeleton_layout(ped_skeleton_8, &pointer_18)) {
                                            value_103 = DWORD1(buffer_1[1]);
                                            if (DWORD1(buffer_1[1]) == value_126 && ped_skeleton_9[3] == ped_skeleton_8[3]) {
                                                pointer_10 = pointer_18;
                                                value_105 = *(uint64 *)&buffer_1[0];
                                                value_106 = 0;
                                                value_107 = 0;
                                                vector_8.m128_u64[0] = (uint64)(pointer_9 + 14);
                                                pointer_22 = pointer_9 + 26;
                                                pointer_11 = (int16 *)*((uint64 *)&buffer_1[1] + 1);
                                                value_108 = buffer_1[1];
                                                while (value_103 != value_107) {
                                                    value_109 = pointer_11[value_107];
                                                    if (value_109 >= 0) {
                                                        value_110 = *(int16 *)(value_133 + 2 * value_107);
                                                        if (value_110 >= 0 && value_108 > value_109 && value_104 > value_110) {
                                                            value_111 = (uint32)(48 * value_109);
                                                            value_112 = (uint32)(48 * value_110);
                                                            value_106 = (uint32)(value_106 + 1);
                                                            wide_6 = *(uint128 *)(value_105 + value_111 + 16);
                                                            vector_1 = AT(Vec128, value_105, value_111);
                                                            wide_7 = *(uint128 *)(value_105 + value_111 + 32);
                                                            *(uint128 *)((char *)pointer_10 + value_112 + 16) = wide_6;
                                                            *(uint128 *)((char *)pointer_10 + value_112 + 32) = wide_7;
                                                            *(Vec128 *)((char *)pointer_10 + value_112) = vector_1;
                                                            *(uint128 *)((char *)pointer_10 + value_112 + 16) = wide_6;
                                                        }
                                                    }
                                                    ++value_107;
                                                }
                                                if ((uint32)value_106) {
                                                    value_113 = *pointer_11;
                                                    if (value_113 >= 0) {
                                                        value_114 = *(int16 *)value_133;
                                                        if (value_114 >= 0) {
                                                            value_132 = value_106;
                                                            pointer_21 = pointer_10;
                                                            value_128 = value_114;
                                                            value_127 = (volatile int32 *)(48 * value_113);
                                                            pointer_20 = pointer_19;
                                                            get_entity_rotation_quaternion(pointer_19);
                                                            emote_clip_data_5 = *((uint64 *)&buffer_1[0] + 1);
                                                            vector_7 = v_mulps(vector_1, (Vec128)block_240d20);
                                                            vector_3.m128_i32[2] = *(uint32 *)(*((uint64 *)&buffer_1[0] + 1) + 8LL);
                                                            vector_3.m128_i32[3] = 0;
                                                            transform_point_between_entities_2 = transform_point_between_entities(
                                                                vector_8.m128_u64[0], pointer_22, 1, **((double **)&buffer_1[0] + 1));
                                                            *(double *)vector_3.m128_u64 =
                                                                normalize_vector4(transform_point_between_entities_2);
                                                            vector_6 = vector_3;
                                                            *(double *)vector_3.m128_u64 = transform_point_between_entities(
                                                                vector_8.m128_u64[0], pointer_22, 1, AT(double, emote_clip_data_5, 32));
                                                            normalize_vector4_2 = normalize_vector4(*(double *)vector_3.m128_u64);
                                                            vector_4 = vector_6;
                                                            make_quaternion_from_axes(*(double *)vector_6.m128_u64, normalize_vector4_2);
                                                            value_115 = value_127;
                                                            vector_6 = vector_4;
                                                            *(double *)vector_4.m128_u64 = multiply_quaternions(
                                                                *(double *)vector_4.m128_u64, *(double *)((char *)value_127 + value_105));
                                                            vector_4.m128_u64[1] = vector_7.m128_u64[1];
                                                            *(double *)vector_4.m128_u64 = multiply_quaternions(
                                                                *(double *)vector_7.m128_u64, *(double *)vector_4.m128_u64);
                                                            *(double *)vector_4.m128_u64 = normalize_vector4(*(double *)vector_4.m128_u64);
                                                            vector_5 = vector_4;
                                                            *(double *)vector_4.m128_u64 = get_entity_position(emote_clip_data_5);
                                                            value_116 = (uint64)pointer_22;
                                                            *(double *)vector_4.m128_u64 = transform_point_between_entities(
                                                                vector_8.m128_u64[0], pointer_22, 0, *(double *)vector_4.m128_u64);
                                                            vector_8 = vector_4;
                                                            *(double *)vector_4.m128_u64 = get_entity_position(pointer_20);
                                                            vector_8 = v_subps(vector_8, vector_4);
                                                            vector_4.m128_u64[1] = vector_6.m128_u64[1];
                                                            *(double *)vector_4.m128_u64 = rotate_vector_by_quaternion(
                                                                *(double *)vector_6.m128_u64,
                                                                *(double *)((char *)value_115 + value_105 + 16));
                                                            *(uint64 *)&amount_4 = v_addps(vector_4, vector_8).m128_u64[0];
                                                            vector_1.m128_u64[1] = vector_7.m128_u64[1];
                                                            *(double *)vector_1.m128_u64 =
                                                                rotate_vector_by_quaternion(*(double *)vector_7.m128_u64, amount_4);
                                                            pointer_12 = pointer_21;
                                                            pointer_13 = (int16 *)value_133;
                                                            *(Vec128 *)&pointer_21[12 * value_128] = vector_5;
                                                            value_117 = 12LL * *pointer_13;
                                                            *(uint64 *)&pointer_12[value_117 + 4] = vector_1.m128_u64[0];
                                                            pointer_12[value_117 + 6] = vector_1.m128_i32[2];
                                                            game_1CFF300(ped_skeleton_8, value_116, pointer_13);
                                                            ++int_2d0db0[4 * (m != 0) + 1];
                                                            animations_int_2d0db8 = value_132;
                                                            continue;
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        if (*((uint8 *)pointer_9 + 5))
                        LABEL_343:
                            ++animations_int_2d0dbc;
                    }
                }
            }
        }
        portal_pair_state = 0;
    }
    value_118 = long_2cd4d0;
    swap_triple_buffer_slot_4 = swap_triple_buffer_slot(&int_2c9010);
    ++ped_pose_publish_counter;
    value_119 = 9088LL * swap_triple_buffer_slot_4;
    value_120 = AT(uint32, value_118, value_119);
    if (value_120) {
        if (value_120 <= 0x51) {
            pointer_14 = (uint32 *)(value_119 + value_118);
            if (ped_pose_publish_counter - pointer_14[1] <= 8) {
                if ((*(uint64 *)GAME_D82AE20) == 1) {
                    value_121 = (*(uint64 *)GAME_D828DA8);
                    pointer_15 = pointer_14 + 4;
                    for (n = 0; n < value_120; ++n) {
                        game_856D000(pointer_15);
                        value_120 = *pointer_14;
                        pointer_15 += 28;
                    }
                    value_122 = 0;
                    if ((*(uint64 *)GAME_D828DA8) > (uint16)value_121)
                        value_122 = (*(uint64 *)GAME_D828DA8) - value_121;
                    animations_int_2cd4f0 += value_122;
                } else {
                    ++animations_int_2cd514;
                }
            }
        }
    }
}
#endif

// Runs the game's update, poses the object and clears its pose flag.
int64 hook_cloth_update_and_pose(int64 arg_1) {
    bool apply_pose_to_cloth;
    int64 result;

    atomic_increment((volatile int32 *)0x9200000DD8LL);
    if ((*(uint64 *)0x9200000DD0))
        apply_pose_to_cloth = (uint32)apply_pose_to_cloth_and_skeleton(arg_1, 0, 0, 0) == 0;
    else
        apply_pose_to_cloth = 1;
    result = game_8D4FB40(arg_1);
    if (!apply_pose_to_cloth)
        _InterlockedAnd8((volatile signed char *)(AT(uint64, arg_1, 64) + 519LL), 0xEFu);
    atomic_decrement((volatile int32 *)0x9200000DD8LL);
    return result;
}

// Installs pose hooks on a task's sub-jobs before running the game's own.
int64 hook_task_children_for_pose(int64 arg_1) {
    int64 result;

    atomic_increment((volatile int32 *)0x9200000DD8LL);
    if ((*(uint64 *)0x9200000DD0))
        hook_task_vtables_recursive(arg_1, 3);
    result = game_8D44550(arg_1);
    atomic_decrement((volatile int32 *)0x9200000DD8LL);
    return result;
}

// Replaces two known job functions in a tree of tasks with the menu's hooks.
uint64 hook_task_vtables_recursive(int64 arg_1, int arg_2) {
    uint64 i, result;
    uint64 *pointer_1;
    void *current_hook_cloth_job_first;

    for (i = 0;; ++i) {
        result = AT(uint8, arg_1, 10);
        if (i >= result || i >= 3)
            break;
        pointer_1 = *(uint64 **)(arg_1 + 8 * i + 16);
        if ((uint64)pointer_1 - arg_1 - 1 <= 0x12BFF && !((*(uint64 *)(arg_1 + 8 * i + 16) - arg_1) % 0x78uLL)) {
            current_hook_cloth_job_first = hook_cloth_job_first;
            if (*pointer_1 == GAME_CODE_8CA0350 || (current_hook_cloth_job_first = hook_cloth_job_second, *pointer_1 == GAME_CODE_8D44E60))
                *pointer_1 = current_hook_cloth_job_first;
            if (arg_2)
                hook_task_vtables_recursive(pointer_1, arg_2 - 1);
        }
    }
    return result;
}

// Runs the game job and then poses its cloth.
int64 hook_cloth_job_first(int64 arg_1) {
    uint32 value_1;

    atomic_increment((volatile int32 *)0x9200000DD8LL);
    value_1 = game_8CA0350(arg_1);
    if ((*(uint64 *)0x9200000DD0))
        apply_pose_to_cloth_and_skeleton(arg_1, 0, 0, 1u);
    atomic_decrement((volatile int32 *)0x9200000DD8LL);
    return value_1;
}

// Poses the cloth and then runs the game job.
int64 hook_cloth_job_second(uint64 *pointer_1) {
    int64 result;

    atomic_increment((volatile int32 *)0x9200000DD8LL);
    if ((*(uint64 *)0x9200000DD0))
        apply_pose_to_cloth_and_skeleton(pointer_1[6], pointer_1[5], pointer_1[7], 2u);
    result = game_8D44E60(pointer_1);
    atomic_decrement((volatile int32 *)0x9200000DD8LL);
    return result;
}

extern Vec256 ymmword_2D1560;

// Probably: tests many feature flags and tells whether any is in use.
int64 is_any_feature_active(void) {
    int64 result;

    result = 1;
    if (!game_blocking_state_flags && !integrity_block_frame && !is_menu_shutting_down && (player_state_flags & 0x10) == 0 &&
        !pending_preview_item && preview_stage != 1 && !DWORD2(outfits_block_2d1528) && !LOW32(ymmword_2D1560.m256_f32[6]) &&
        (!DWORD1(outfits_block_2d1528) || preview_stage) && !(uint32)outfit_change_busy_state && !(uint32)model_change_stage &&
        !pending_character_swap_steps && !soft_swap_stage && !soft_swap_reload_stage && !soft_swap_wait_stage && !outfit_apply_stage &&
        !(uint32)outfit_request_countdown && (is_model_change_locked & 1) == 0 && !pending_character_choice && !pending_outfit_item &&
        !selected_preview_item && !outfit_settle_until_frame && !menu_command_code) {
        return HIGH32(outfit_retry_schedule) != 0;
    }
    return result;
}

// ============================================================================
//  Applying Poses
// ============================================================================

// Finds the needed bones of a skeleton and checks that all are there. Careful: this C does not know where the
// original gets ymm0 from; the ELF uses the exact code.
int64 build_body_bone_table(int64 arg_1, uint32 arg_2) {
    Vec256 vector_1, vector_2;
    int64 value_1, value_2, value_4, j;
    int16 value_3;
    int value_5;
    int64 result;
    uint32 i;
    Vec256 *current_body_bone_indices;
    Vec256 *current_body_bone_indices_2;
    double buffer_1[2];

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    if (long_2cdc00 != arg_1) {
        long_2cdc00 = arg_1;
        root_bone_index = -1;
        body_pose_apply_count = 0;
        vector_2 = v256_pcmpeqd(vector_1, vector_1);
        value_1 = arg_2;
        animations_block_2cdc4a = *(uint128 *)vector_2.m256i_i8;
        body_bone_indices = (Vec256)vector_2;
        animations_data_2cdc2a = (Vec256)vector_2;
        animations_data_2cdc5a = (Vec256)vector_2;
        value_2 = 1;
        value_3 = -1;
        while (value_2 != value_1) {
            current_body_bone_indices = &body_bone_indices;
            value_4 = 0;
            value_5 = *(uint32 *)(arg_1 + 80 * value_2 + 28);
            while (value_4 != 224) {
                if (value_5 == *(uint32 *)((char *)&animations_data_2658c0 + value_4))
                    LOW16(current_body_bone_indices->m256_f32[0]) = value_2;
                value_4 += 4;
                current_body_bone_indices = (Vec256 *)((char *)current_body_bone_indices + 2);
            }
            if (value_5 == 725592405) {
                value_3 = value_2;
                root_bone_index = value_2;
            }
            ++value_2;
        }
        if (value_3 > 0) {
            accumulate_parent_bone_transform(0, arg_1, (uint16)value_3, (double *)body_base_rotation, buffer_1);
            ((int128 *)&body_base_rotation)[0] =
                (int128)AS(long, v_mulps((Vec128)((int128 *)&body_base_rotation)[0], (Vec128)block_240d20));
        }
    }
    current_body_bone_indices_2 = &body_bone_indices;
    result = root_bone_index > 0;
    for (i = 0; i <= 0x37; i += 28) {
        for (j = 0; j != 3; ++j) {
            if (*((int16 *)current_body_bone_indices_2->m256_f32 + j) <= 0)
                result = 0;
        }
        current_body_bone_indices_2 = (Vec256 *)((char *)current_body_bone_indices_2 + 56);
    }
    return result;
}

// Walks up the parent bones and sums their rotation and position.
int64 accumulate_parent_bone_transform(uint64 *pointer_1, int64 arg_1, uint32 arg_2, double *pointer_2, double *pointer_3) {
    uint32 value_1;
    Vec128 vector_1, vector_2;
    int64 result;

    value_1 = 0;
    *(uint128 *)pointer_2 = block_2414b0;
    vector_1 = AS(Vec128, 0u);
    *(uint128 *)pointer_3 = 0u;
    while ((int)arg_2 > 0 && value_1 < 0x40) {
        ((int64 (*)())read_bone_rotation)(pointer_1, arg_1, arg_2);
        vector_2 = vector_1;
        *(double *)vector_1.m128_u64 = AS(double, ((vec_f4 (*)())read_bone_position)(pointer_1, arg_1, arg_2));
        *(Vec128 *)pointer_3 = v_addps(
            AS(Vec128, ((vec_f4 (*)())rotate_vector_by_quaternion)(AS(vec_f4, vector_2), AS(vec_f4, *(Vec128 *)pointer_3))), vector_1);
        vector_1.m128_u64[1] = vector_2.m128_u64[1];
        *(double *)vector_1.m128_u64 =
            AS(double, ((double (*)())multiply_quaternions)(AS(vec_f4, *(double *)vector_2.m128_u64), AS(vec_f4, *pointer_2)));
        *(double *)vector_1.m128_u64 = AS(double, normalize_vector4(AS(vec_f4, *(double *)vector_1.m128_u64)));
        *(Vec128 *)pointer_2 = vector_1;
        ++value_1;
        result = 80LL * arg_2;
        arg_2 = *(int16 *)(arg_1 + result + 70);
    }
    return result;
}

// Computes new limb rotations of the flipped pose and writes them.
int64 turn_leg_bones_for_flip(uint64 *pointer_1, int64 arg_1, uint32 arg_2, vec_f4 vector_1_in, vec_f4 vector_2_in, vec_f4 vector_3_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    int64 value_1, value_3, value_5, value_6, value_7, value_8, value_9, result;
    uint32 value_2, value_4, value_11;
    double bone_position, multiply_quaternions_2, normalize_vector4_2, multiply_quaternions_3;
    Vec128 vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15,
        vector_16, vector_17;
    Vec128 vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26, vector_27;
    int value_10;
    char *text_1;

    value_1 = 7 * arg_2;
    value_11 = arg_2;
    vector_27 = vector_3;
    vector_22 = vector_2;
    vector_21 = vector_1;
    value_2 = SWORD1(dive_pose_state[value_1 + 23]);
    accumulate_parent_bone_transform(pointer_1, arg_1, *(int16 *)(arg_1 + 80LL * SWORD1(dive_pose_state[value_1 + 23]) + 70),
                                     (double *)vector_19.m128_u64, (double *)vector_18.m128_u64);
    vector_24 = vector_18;
    vector_23 = vector_19;
    bone_position = AS(double, ((vec_f4 (*)())read_bone_position)(pointer_1, arg_1, value_2));
    vector_4.m128_u64[1] = vector_23.m128_u64[1];
    *(double *)vector_4.m128_u64 =
        AS(double, rotate_vector_by_quaternion(AS(vec_f4, *(double *)vector_23.m128_u64), AS(vec_f4, bone_position)));
    value_3 = (uint32)SWORD2(dive_pose_state[value_1 + 23]);
    vector_5 = v_subps(vector_22, v_addps(vector_4, vector_24));
    vector_26 = vector_5;
    *(double *)vector_5.m128_u64 = AS(double, ((vec_f4 (*)())read_bone_position)(pointer_1, arg_1, value_3));
    value_4 = HIGH_INT16(dive_pose_state[value_1 + 23]);
    vector_24 = vector_5;
    vector_22.m128_u64[0] = (uint64)pointer_1;
    *(double *)vector_5.m128_u64 = AS(double, ((vec_f4 (*)())read_bone_position)(pointer_1, arg_1, value_4));
    vector_25 = vector_5;
    vector_6 = vector_26;
    vector_6.m128_f32[0] = dot_product_4d(AS(vec_f4, *(double *)vector_26.m128_u64), AS(vec_f4, *(double *)vector_26.m128_u64));
    vector_7 = vector_25;
    vector_6.m128_i32[0] = sqrtf(vector_6.m128_f32[0]);
    vector_7.m128_i32[0] = minf((float)(vector_25.m128_f32[0] + vector_24.m128_f32[0]) * 0.98500001, vector_6.m128_f32[0]);
    vector_20 = v_blendvps(vector_7, (Vec128)0x3E19999Au, v_cmpltss(vector_6, (Vec128)0x3E19999Au));
    vector_6.m128_u64[1] = vector_26.m128_u64[1];
    *(double *)vector_6.m128_u64 = AS(double, ((vec_f4 (*)())normalize_vector4)(AS(vec_f4, *(double *)vector_26.m128_u64)));
    vector_26 = vector_6;
    vector_6.m128_f32[0] =
        ((float (*)())dot_product_4d)(AS(vec_f4, *(double *)vector_27.m128_u64), AS(vec_f4, *(double *)vector_6.m128_u64));
    vector_6.m128_i32[1] = vector_6.m128_i32[0];
    vector_6.m128_i32[2] = vector_6.m128_i32[0];
    vector_6.m128_i32[3] = vector_6.m128_i32[0];
    vector_8 = v_fnmadd213ps(vector_6, vector_26, vector_27);
    *(double *)vector_8.m128_u64 = AS(double, ((vec_f4 (*)())normalize_vector4)(AS(vec_f4, *(double *)vector_8.m128_u64)));
    vector_9 = vector_20;
    vector_9.m128_f32[0] =
        (float)((float)((float)(vector_24.m128_f32[0] * vector_24.m128_f32[0]) + (float)(vector_20.m128_f32[0] * vector_20.m128_f32[0])) -
                (float)(vector_25.m128_f32[0] * vector_25.m128_f32[0])) /
        (float)((float)(vector_24.m128_f32[0] + vector_24.m128_f32[0]) * vector_20.m128_f32[0]);
    vector_10 = (Vec128)0x3F800000u;
    vector_10.m128_i32[0] = minf(1.0, vector_9.m128_f32[0]);
    vector_10.m128_f32[0] = v_blendvps(vector_10, (Vec128)0xBF800000, v_cmpltss(vector_9, (Vec128)0xBF800000)).m128_f32[0];
    vector_10.m128_i32[1] = vector_10.m128_i32[0];
    vector_10.m128_i32[2] = vector_10.m128_i32[0];
    vector_10.m128_i32[3] = vector_10.m128_i32[0];
    vector_9.m128_i32[0] = sqrtf(1.0 - (float)(vector_10.m128_f32[0] * vector_10.m128_f32[0]));
    vector_9.m128_i32[1] = vector_9.m128_i32[0];
    vector_9.m128_i32[2] = vector_9.m128_i32[0];
    vector_9.m128_i32[3] = vector_9.m128_i32[0];
    vector_11 = v_mulps(vector_8, vector_9);
    vector_8.m128_i32[0] = vector_24.m128_i32[0];
    vector_8.m128_i32[1] = vector_24.m128_i32[0];
    vector_8.m128_i32[2] = vector_24.m128_i32[0];
    vector_8.m128_i32[3] = vector_24.m128_i32[0];
    vector_9.m128_i32[0] = vector_20.m128_i32[0];
    vector_9.m128_i32[1] = vector_20.m128_i32[0];
    vector_9.m128_i32[2] = vector_20.m128_i32[0];
    vector_9.m128_i32[3] = vector_20.m128_i32[0];
    vector_27 = v_fmadd231ps(vector_11, vector_26, vector_10);
    vector_12 = v_fmsub231ps(v_mulps(vector_8, vector_27), vector_26, vector_9);
    *(double *)vector_12.m128_u64 = AS(double, ((vec_f4 (*)())normalize_vector4)(AS(vec_f4, *(double *)vector_12.m128_u64)));
    vector_25 = vector_12;
    vector_12.m128_u64[1] = vector_27.m128_u64[1];
    *(double *)vector_12.m128_u64 =
        ((int128 (*)())cross_product)(AS(vec_f4, *(double *)vector_27.m128_u64), AS(vec_f4, *(double *)vector_12.m128_u64));
    *(double *)vector_12.m128_u64 = AS(double, ((vec_f4 (*)())normalize_vector4)(AS(vec_f4, *(double *)vector_12.m128_u64)));
    vector_9.m128_u64[0] = vector_12.m128_u64[0];
    vector_26 = vector_12;
    vector_13 = vector_27;
    ((int64 (*)())make_quaternion_from_axes)(*(double *)vector_27.m128_u64, *(double *)vector_9.m128_u64);
    vector_24 = vector_13;
    vector_14 = vector_25;
    ((int64 (*)())make_quaternion_from_axes)(*(double *)vector_25.m128_u64, *(double *)vector_26.m128_u64);
    vector_25 = vector_14;
    vector_15 = v_mulps(vector_23, (Vec128)block_240d20);
    *(double *)vector_15.m128_u64 =
        ((long (*)())multiply_quaternions)(AS(vec_f4, *(double *)vector_15.m128_u64), AS(vec_f4, *(double *)vector_24.m128_u64));
    *(double *)vector_15.m128_u64 = AS(double, ((vec_f4 (*)())normalize_vector4)(AS(vec_f4, *(double *)vector_15.m128_u64)));
    vector_23 = vector_15;
    if (((float (*)())dot_product_4d)(AS(vec_f4, *(double *)vector_21.m128_u64), AS(vec_f4, *(double *)vector_21.m128_u64)) <= 0.0) {
        vector_16 = *(Vec128 *)(arg_1 + 80LL * (int)value_4);
    } else {
        vector_16 = v_mulps(vector_25, (Vec128)block_240d20);
        *(double *)vector_16.m128_u64 =
            ((long (*)())multiply_quaternions)(AS(vec_f4, *(double *)vector_16.m128_u64), AS(vec_f4, *(double *)vector_21.m128_u64));
    }
    *(double *)vector_16.m128_u64 = AS(double, ((vec_f4 (*)())normalize_vector4)(AS(vec_f4, *(double *)vector_16.m128_u64)));
    vector_27 = vector_16;
    value_5 = vector_22.m128_u64[0];
    ((long (*)())write_bone_rotation)(vector_22.m128_u64[0], arg_1, (uint32)(value_1 * 4), AS(vec_f4, *(double *)vector_23.m128_u64));
    multiply_quaternions_2 = ((long (*)())multiply_quaternions)(AS(vec_f4, *(double *)v_mulps(vector_24, (Vec128)block_240d20).m128_u64),
                                                                AS(vec_f4, *(double *)vector_25.m128_u64));
    *(double *)vector_17.m128_u64 = AS(double, ((vec_f4 (*)())normalize_vector4)(AS(vec_f4, multiply_quaternions_2)));
    ((long (*)())write_bone_rotation)(value_5, arg_1, (uint32)(value_1 * 4) | 1, AS(vec_f4, *(double *)vector_17.m128_u64));
    ((long (*)())write_bone_rotation)(value_5, arg_1, (uint32)(value_1 * 4) | 2, AS(vec_f4, *(double *)vector_27.m128_u64));
    ((int64 (*)())spread_twist_over_bones)(value_5, arg_1, (value_1 * 4) | 3,
                                           (double *)(arg_1 + 80LL * SWORD1(dive_pose_state[value_1 + 23])), *(double *)vector_23.m128_u64,
                                           -1.0);
    value_6 = HIGH_INT16(dive_pose_state[value_1 + 23]);
    vector_25.m128_u64[0] = arg_1;
    ((int64 (*)())spread_twist_over_bones)(value_5, arg_1, value_1 * 4 + 6, (double *)(arg_1 + 80 * value_6), *(double *)vector_27.m128_u64,
                                           1.0);
    value_7 = value_11;
    vector_17.m128_i32[0] = 0x80000000;
    vector_17.m128_i32[1] = 0x80000000;
    vector_17.m128_i32[2] = 0x80000000;
    vector_17.m128_i32[3] = 0x80000000;
    value_8 = vector_25.m128_u64[0];
    vector_24.m128_u64[0] = value_1 * 4 + 9;
    value_9 = 0;
    result = 76LL * value_11;
    text_1 = (char *)&dive_pose_state[7 * value_11 + 25] + 4;
    vector_26 = vector_17;
    while (value_9 != 19) {
        result = (int64)dive_pose_state;
        if (*((float *)&dive_pose_state[4] + value_7 + 1) < 0.0)
            break;
        value_10 = *(int16 *)&text_1[2 * value_9];
        if (value_10 > 0) {
            vector_27.m128_i32[0] = *((uint32 *)&dive_pose_state[4] + value_7 + 1);
            ((int64 (*)())read_bone_rotation)(0, value_8, value_10);
            vector_23 = AS(Vec128, 0u);
            normalize_vector4_2 = AS(double, ((vec_f4 (*)())normalize_vector4)(AS(vec_f4, 0.0)));
            multiply_quaternions_3 =
                ((long (*)())multiply_quaternions)(AS(vec_f4, *(double *)vector_23.m128_u64), AS(vec_f4, normalize_vector4_2));
            result = AS(int64, ((int64 (*)())write_bone_rotation)(vector_22.m128_u64[0], value_8, (uint32)(vector_24.m128_i32[0] + value_9),
                                                                  AS(vec_f4, multiply_quaternions_3)));
        }
        ++value_9;
    }
    return result;
}

// Reads a bone's rotation from the cloth data or the skeleton.
int64 read_bone_rotation(uint64 *pointer_1, int64 arg_1, int arg_2) {
    if (pointer_1)
        fill_missing_vector_parts(*pointer_1 + 4 * (*(uint16 *)(pointer_1[1] + 10LL * arg_2 + 2) & 0x7FFFu), 80 * arg_2 + arg_1);
    return AS(int64, ((vec_f4 (*)())normalize_vector4)());
}

// Reads a bone's position from the cloth data or the skeleton.
vec_f4 read_bone_position(uint64 *pointer_1, int64 arg_1, int arg_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    if (pointer_1)
        fill_missing_vector_parts(*pointer_1 + 4 * (*(uint16 *)(pointer_1[1] + 10LL * arg_2) & 0x7FFFu), arg_1 + 80 * arg_2 + 16);
    else
        vector_1 = *(Vec128 *)(arg_1 + 80LL * arg_2 + 16);
    return AS(vec_f4, v_blendps(vector_1, (Vec128)0, 8));
}

// Writes a changed bone rotation and remembers it.
void write_bone_rotation(uint64 *pointer_1, int64 arg_1, int arg_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 value_1, value_2, value_3;
    double multiply_quaternions_2;

    value_1 = arg_2;
    if (*((uint8 *)&dive_pose_state[37] + arg_2 + 2)) {
        multiply_quaternions_2 = *(double *)vector_1.m128_u64;
        vector_1.m128_f32[0] = dot_product_4d(AS(vec_f4, *(double *)vector_1.m128_u64), AS(vec_f4, *(double *)vector_1.m128_u64));
        if (vector_1.m128_f32[0] > 0.89999998) {
            value_2 = *((int16 *)&dive_pose_state[23] + value_1 + 1);
            read_bone_rotation(pointer_1, arg_1, *((int16 *)&dive_pose_state[23] + value_1 + 1));
            *(double *)vector_1.m128_u64 = slerp_quaternions(AS(vec_f4, vector_1.m128_f32[0]), AS(vec_f4, multiply_quaternions_2),
                                                             AS(vec_f4, *(float *)&body_pose_blend_weights));
            value_3 = 2 * value_1;
            *(Vec128 *)&dive_pose_state[value_3 + 48] = vector_1;
            *(uint128 *)(*pointer_1 + 4LL * (*(uint16 *)(pointer_1[1] + 10 * value_2 + 2) & 0x7FFF)) =
                *(uint128 *)&dive_pose_state[value_3 + 48];
        }
    }
}

// Shares a rotation in steps over three chained bones.
int64 spread_twist_over_bones(int64 arg_1, int64 arg_2, int arg_3, double *pointer_1, double normalize_vector4_2, float amount_1) {
    Vec128 vector_1, normalize_vector4_3;
    int64 result, value_1, i;
    int128 multiply_quaternions_2, multiply_quaternions_3;
    int value_2, value_3;
    double slerp_quaternions_2;
    float amount_2;

    LOW32(value_1) = arg_3;
    vector_1 = v_mulps(((Vec128 (*)())normalize_vector4)(*(Vec128 *)pointer_1), (Vec128)block_240d20);
    *(double *)vector_1.m128_u64 =
        ((long (*)())multiply_quaternions)(AS(Vec128, *(double *)vector_1.m128_u64), AS(Vec128, normalize_vector4_2));
    vector_1.m128_f32[0] = vector_1.m128_f32[0] * amount_1;
    vector_1.m128_i32[1] = 0;
    vector_1.m128_i32[2] = 0;
    normalize_vector4_3 = ((Vec128 (*)())normalize_vector4)(vector_1);
    value_1 = (uint32)value_1;
    multiply_quaternions_2 = 0x3F800000u;
    *(float *)&multiply_quaternions_2 =
        minf(1.0, AS_FLOAT(v_shufps(normalize_vector4_3, normalize_vector4_3, 255).m128_u32[0] & 0x7FFFFFFF) * 5.0) / 6.0;
    amount_2 = *(float *)&multiply_quaternions_2;
    value_2 = 3;
    for (i = 3; i-- != 0; value_2 = i) {
        value_3 = *((int16 *)&dive_pose_state + value_1 + 93);
        if (value_3 > 0) {
            ((int64 (*)())read_bone_rotation)(0, arg_2, value_3);
            multiply_quaternions_3 = multiply_quaternions_2;
            slerp_quaternions_2 = ((double (*)())slerp_quaternions)(AS(Vec128, 0.0), AS(Vec128, *(double *)normalize_vector4_3.m128_u64),
                                                                    (float)value_2 * amount_2);
            *((uint64 *)&multiply_quaternions_2 + 1) = *((uint64 *)&multiply_quaternions_3 + 1);
            *(double *)&multiply_quaternions_2 =
                ((long (*)())multiply_quaternions)(AS(Vec128, *(double *)&multiply_quaternions_3), AS(Vec128, slerp_quaternions_2));
            result = AS(int64,
                        ((int64 (*)())write_bone_rotation)(arg_1, arg_2, (uint32)value_1, AS(Vec128, *(double *)&multiply_quaternions_2)));
        }
        ++value_1;
    }
    return result;
}

// Reads the rotation and position of a bone's parent.
int64 read_parent_bone_transform(int64 *pointer_1, uint32 arg_1, double *pointer_2, uint128 *pointer_3) {
    int64 value_1, value_5, value_6;
    uint32 value_2, value_4;
    uint8 value_3;
    int64 result;
    int128 normalize_vector4_2;

    value_1 = *pointer_1;
    value_2 = *((uint32 *)pointer_1 + 118);
    value_3 = (value_2 < 0x1000) & is_valid_pointer(*pointer_1) & ((arg_1 & 0x80000000) == 0);
    result = 0;
    if ((value_3 & (arg_1 < value_2)) == 1) {
        value_4 = *(int16 *)(value_1 + 96LL * value_2 + 2LL * arg_1 + 48);
        if (*(uint16 *)(value_1 + 96LL * value_2 + 2LL * arg_1 + 48) >= 0 && value_2 > value_4) {
            value_5 = 48LL * value_2 + value_1;
            value_6 = 48LL * value_4;
            normalize_vector4_2 = *(uint128 *)(value_6 + value_5 + 48);
            *(double *)&normalize_vector4_2 = AS(double, normalize_vector4(AS(vec_f4, *(double *)&normalize_vector4_2)));
            *(uint128 *)pointer_2 = normalize_vector4_2;
            *(uint64 *)&normalize_vector4_2 = *(uint64 *)(value_6 + value_5 + 64);
            DWORD2(normalize_vector4_2) = *(uint32 *)(value_6 + value_5 + 72);
            HIGH32(normalize_vector4_2) = 0;
            *pointer_3 = normalize_vector4_2;
            return dot_product_4d(AS(vec_f4, *pointer_2), AS(vec_f4, *pointer_2)) > 0.0;
        }
    }
    return result;
}

// Writes one frame of an emote clip onto a ped's bones, with secondary motion.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/menu/animations.s.
int64 apply_emote_frame_to_skeleton(int64 arg_1, uint32 *pointer_1, int64 arg_2, uint32 arg_3, uint64 arg_4, uint64 arg_5,
                                    vec_f4 vector_1_in, Vec128 *pointer_2) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_5, normalize_vector4_2, normalize_vector4_3, normalize_vector4_4, vector_6, vector_7, vector_8, vector_9,
        normalize_vector4_5, normalize_vector4_6, vector_10, vector_11, vector_12;
    Vec128 normalize_vector4_7, vector_13, vector_14, vector_15, vector_16, normalize_vector4_9, vector_17, vector_18, normalize_vector4_11,
        vector_19, normalize_vector4_12, vector_20, normalize_vector4_13, normalize_vector4_14;
    Vec128 vector_21, normalize_vector4_15, normalize_vector4_16, vector_22, vector_23, vector_24, vector_25, vector_26, vector_27,
        vector_28, vector_29, vector_30, vector_31, vector_32;
    Vec128 vector_33, vector_34, vector_35, normalize_vector4_17, vector_36, vector_37, normalize_vector4_18, normalize_vector4_19,
        vector_38, vector_39, normalize_vector4_20, normalize_vector4_21, vector_40, normalize_vector4_22;
    Vec128 vector_41, vector_42, vector_43, vector_44, normalize_vector4_23, vector_45, vector_46, vector_47, normalize_vector4_24,
        normalize_vector4_25, vector_48, normalize_vector4_26, vector_49, vector_50;
    Vec128 vector_51, normalize_vector4_27, vector_52, vector_53, normalize_vector4_28, normalize_vector4_29, vector_54,
        normalize_vector4_30, vector_55, normalize_vector4_31, vector_56, normalize_vector4_32, vector_57, vector_58;
    Vec128 vector_59, normalize_vector4_33, normalize_vector4_34, normalize_vector4_35, normalize_vector4_36, normalize_vector4_37,
        normalize_vector4_38, normalize_vector4_39, normalize_vector4_40, normalize_vector4_41, normalize_vector4_42, normalize_vector4_43,
        normalize_vector4_44;
    uint32 value_1, value_2, value_70, value_71, value_73, value_97, value_98, value_102, value_106, value_117, value_121, value_122,
        value_123, value_124;
    uint32 value_125;
    int is_valid, value_8, value_16, value_17, value_18, value_19, value_37, value_43, value_72, value_74, value_80, value_104, value_105,
        value_129;
    int value_130, value_131, value_133, value_136;
    Vec256 vector_3, vector_4;
    int64 value_3, value_7, value_14, value_20, value_21, value_22, value_23, value_24, value_25, value_28, value_29, value_31, value_32,
        value_33;
    int64 ii, value_34, jj, value_36, value_38, value_39, value_40, value_42, value_44, i, value_45, value_47, value_49, value_51;
    int64 value_52, value_53, value_55, value_56, value_59, j, value_61, value_63, value_64, value_66, value_67, value_75, value_76,
        value_79;
    int64 value_81, value_82, value_83, value_86, value_88, value_89, value_90, value_93, value_94, value_95, k, value_99, value_103,
        value_107;
    int64 value_108, value_110, value_111, value_119, value_120, value_127, value_128, value_134, value_135, value_137, value_139,
        value_143;
    int32 value_4, value_91, m;
    uint32 value_5, value_65, value_115;
    uint64 value_6, value_10, value_11, value_12, value_13, value_15, n, value_27, value_35, value_41, value_46, value_50, value_62,
        value_68;
    uint64 value_69, value_77, value_78, value_84, value_85, value_87, value_92, value_100, value_101, value_112, value_113, value_114,
        value_126, value_138;
    uint64 value_140, value_141, value_142;
    char value_9, value_60;
    int16 value_26, value_48, value_54, value_96, value_109, value_132;
    bool value_30, value_57, value_58, value_116;
    double rotate_vector, normalize_vector4_8, amount_2, amount_6;
    float dot_product_4d_2, dot_product_4d_3, amount_1, amount_3, amount_4, amount_5, dot_product_4d_4, dot_product_4d_5, dot_product_4d_6,
        dot_product_4d_7, amount_7, dot_product_4d_8;
    int128 rotate_vector_2, rotate_vector_3, normalize_vector4_10, wide_1;
    uint16 value_118;
    Vec256 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;
    uint16 *pointer_6;
    uint32 *pointer_7;
    uint16 *pointer_8;
    uint16 *pointer_9;
    Vec128 *pointer_10;
    uint16 *pointer_11;
    Vec128 *pointer_12;
    Vec128 *pointer_13;
    Vec128 *pointer_14;
    Vec128 *pointer_15;
    Vec128 *pointer_16;
    Vec128 *pointer_17;
    uint32 *pointer_18;
    uint32 *pointer_19;
    Vec128 *pointer_20;
    uint128 *pointer_21;
    Vec128 *pointer_22;
    Vec128 *pointer_23;
    Vec128 *pointer_24;
    Vec128 *pointer_25;
    Vec128 *pointer_26;
    Vec128 *pointer_27;
    Vec128 *pointer_28;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_2);
    value_1 = 0;
    if (!pointer_1)
        return value_1;
    value_143 = arg_1;
    normalize_vector4_32.m128_u64[0] = arg_5;
    vector_56 = vector_1;
    is_valid = is_valid_pointer(arg_2);
    if (vector_1.m128_f32[0] > 1.0)
        return value_1;
    if (vector_56.m128_f32[0] <= 0.0)
        return value_1;
    if (!is_valid)
        return value_1;
    if (*pointer_1 != 1312901462)
        return value_1;
    if (pointer_1[1] != 3)
        return value_1;
    *(uint128 *)vector_3.m256i_i8 = (uint32)pointer_1[2];
    vector_3.m256i_i64[2] = 0;
    vector_3.m256i_i64[3] = 0;
    if (*(float *)vector_3.m256i_i32 != 30.0)
        return value_1;
    if (pointer_1[4] != 66)
        return value_1;
    value_2 = pointer_1[3];
    if (value_2 > 0x800 || pointer_1[6] >= value_2)
        return value_1;
    value_3 = AT(uint64, arg_2, 24);
    if (!arg_4)
        arg_4 = *(uint64 *)arg_2;
    normalize_vector4_38.m128_u64[0] = *(uint64 *)arg_2;
    value_4 = AT(uint32, arg_2, 468);
    normalize_vector4_41.m128_u64[0] = value_3;
    value_141 = arg_4;
    value_5 = AT(uint32, arg_2, 472);
    vector_58.m128_i32[0] = value_4;
    if (!(uint32)is_valid_pointer(value_3))
        return value_1;
    if (((uint8)is_valid_pointer(normalize_vector4_38.m128_i64[0]) & (value_5 != 0)) != 1)
        return value_1;
    if (value_5 > vector_58.m128_i32[0] || vector_58.m128_i32[0] >= 0x1000u)
        return value_1;
    LOW32(value_139) = value_5;
    value_6 = *(uint16 *)(normalize_vector4_41.m128_u64[0] + 108);
    value_140 = *(uint64 *)(normalize_vector4_41.m128_u64[0] + 40);
    if (!(uint32)is_valid_pointer(value_140))
        return value_1;
    if ((uint16)(value_6 - 2049) < 0xF800u)
        return value_1;
    normalize_vector4_33.m128_u64[0] = value_6;
    if (vector_58.m128_i32[0] < (uint32)value_6)
        return value_1;
    value_7 = value_143;
    if (pointer_1 == *(uint32 **)(value_143 + 40) && *(uint64 *)value_143 == arg_2 &&
        AT(uint64, value_143, 16) == normalize_vector4_41.m128_u64[0] && AT(uint64, value_143, 24) == value_140 &&
        AT(uint32, value_143, 48) == normalize_vector4_33.m128_i32[0]) {
        value_8 = AT(uint32, value_143, 52);
        value_9 = 0;
    LABEL_77:
        value_38 = value_8 & (uint32) ~(value_8 >> 31);
        value_39 = 0;
        value_40 = value_38 << 7;
        value_41 = normalize_vector4_38.m128_u64[0] + (uint32)(96 * value_139) + 48;
        value_42 = value_143;
        value_142 = value_143 + 2320;
        while (value_40 != value_39) {
            value_1 = 0;
            value_43 = *(int16 *)(value_41 + 2LL * *(int16 *)(value_42 + value_39 + 2320));
            if (value_43 < -1 || (int)value_139 <= value_43)
                return value_1;
            *(uint16 *)(value_42 + value_39 + 2326) = value_43;
            value_39 += 128;
        }
        value_30 = AT(int16, value_42, 2326) < 0;
        pointer_28 = (Vec128 *)value_41;
        if (!value_30) {
            if (value_9) {
                value_44 = value_143;
                for (i = 0; i != 13; ++i) {
                    value_45 = animations_data_265bf4[i];
                    if (*(int16 *)(value_143 + 2 * value_45 + 128) <= 0)
                        return 0;
                }
                value_1 = 0;
                normalize_vector4_44.m128_u64[0] = AT(int16, value_143, 128);
                if (*(uint16 *)(value_142 + (normalize_vector4_44.m128_u64[0] << 7) + 2))
                    return value_1;
                if (*(uint16 *)(value_142 + ((int64)AT(int16, value_143, 130) << 7) + 2))
                    return value_1;
                if (AT(int16, value_143, 2324) >= 0)
                    return value_1;
                if (pointer_1[17] != -2127307239)
                    return value_1;
                if (pointer_1[105] != 885341815)
                    return value_1;
                value_46 = AT(int16, value_143, 150);
                vector_8 = *(Vec128 *)(value_142 + (normalize_vector4_44.m128_u64[0] << 7) + 112);
                pointer_25 = (Vec128 *)(value_142 + (normalize_vector4_44.m128_u64[0] << 7));
                value_46 <<= 7;
                vector_9 = *(Vec128 *)(value_142 + value_46 + 112);
                vector_59.m128_u64[0] = value_46;
                normalize_vector4_40 = vector_8;
                normalize_vector4_5 = v_subps(vector_9, vector_8);
                *(double *)normalize_vector4_5.m128_u64 = normalize_vector4(*(double *)normalize_vector4_5.m128_u64);
                normalize_vector4_39 = normalize_vector4_5;
                pointer_27 = (Vec128 *)((int64)AT(int16, value_143, 208) << 7);
                normalize_vector4_6 = v_subps(*(Vec128 *)((char *)pointer_27 + value_142 + 112),
                                              *(Vec128 *)(value_142 + ((int64)AT(int16, value_143, 154) << 7) + 112));
                pointer_26 = (Vec128 *)((int64)AT(int16, value_143, 154) << 7);
                normalize_vector4_5.m128_f32[0] = dot_product_4d(normalize_vector4_6, normalize_vector4_5);
                normalize_vector4_5.m128_i32[1] = normalize_vector4_5.m128_i32[0];
                normalize_vector4_5.m128_i32[2] = normalize_vector4_5.m128_i32[0];
                normalize_vector4_5.m128_i32[3] = normalize_vector4_5.m128_i32[0];
                vector_10 = v_fnmadd132ps(normalize_vector4_5, normalize_vector4_6, normalize_vector4_39);
                *(double *)vector_10.m128_u64 = normalize_vector4(*(double *)vector_10.m128_u64);
                normalize_vector4_35 = vector_10;
                if (*(float *)v_permilpd((Vec128)normalize_vector4_39, 1).m128i_i32 <= 0.69999999 ||
                    dot_product_4d(normalize_vector4_35, normalize_vector4_35) <= 0.99000001)
                    return value_1;
                vector_11.m128_u64[1] = 1065353216;
                vector_59.m128_u64[0] += value_142;
                pointer_27 = (Vec128 *)((char *)pointer_27 + value_142);
                pointer_26 = (Vec128 *)((char *)pointer_26 + value_142);
                *(double *)vector_11.m128_u64 =
                    get_rotation_between_vectors(value_41, value_143, 0.0, *(double *)normalize_vector4_39.m128_u64);
                normalize_vector4_43 = vector_11;
                rotate_vector = rotate_vector_by_quaternion(*(double *)v_mulps(vector_11, (Vec128)block_240d20).m128_u64,
                                                            *(double *)normalize_vector4_35.m128_u64);
                vector_12 = (Vec128)0x3F800000u;
                *(double *)vector_12.m128_u64 = get_rotation_between_vectors(value_41, value_143, AS_DOUBLE(1065353216), rotate_vector);
                normalize_vector4_7 = vector_12;
                vector_12.m128_u64[1] = normalize_vector4_43.m128_u64[1];
                multiply_quaternions(normalize_vector4_43, normalize_vector4_7);
                *(double *)vector_12.m128_u64 = normalize_vector4(*(double *)normalize_vector4_43.m128_u64);
                normalize_vector4_31 = vector_12;
                value_47 = value_143;
                AT(Vec128, value_143, 96) = normalize_vector4_39;
                normalize_vector4_37.m128_i32[0] = 0;
                normalize_vector4_34.m128_u64[0] = value_47 + 198;
                value_138 = 35;
                vector_57.m128_i32[0] = 1092616192;
                normalize_vector4_36.m128_i32[0] = 1092616192;
                while (value_138 <= 0x3E) {
                    value_48 = normalize_vector4_44.m128_i16[0];
                    normalize_vector4_43.m128_u64[0] = 0;
                    while (normalize_vector4_43.m128_u64[0] != 8) {
                        normalize_vector4_42.m128_u64[0] = *(int16 *)(normalize_vector4_34.m128_u64[0] + normalize_vector4_43.m128_u64[0]);
                        if (value_48 != *(uint16 *)(value_142 + (normalize_vector4_42.m128_u64[0] << 7) + 2))
                            return 0;
                        pointer_10 = (Vec128 *)(value_142 + (normalize_vector4_42.m128_u64[0] << 7));
                        if (normalize_vector4_43.m128_u64[0] == 2 || normalize_vector4_43.m128_u64[0] == 4)
                            normalize_vector4_37.m128_f32[0] =
                                normalize_vector4_37.m128_f32[0] + sqrtf(dot_product_4d(pointer_10[2], pointer_10[2]));
                        dot_product_4d_2 = dot_product_4d(v_subps(pointer_10[7], normalize_vector4_40), normalize_vector4_39);
                        if (normalize_vector4_43.m128_u64[0] == 4)
                            normalize_vector4_36.m128_i32[0] = minf(dot_product_4d_2, normalize_vector4_36.m128_f32[0]);
                        if (normalize_vector4_43.m128_u64[0] == 6)
                            vector_57.m128_i32[0] = minf(dot_product_4d_2, vector_57.m128_f32[0]);
                        normalize_vector4_43.m128_u64[0] += 2LL;
                        value_48 = normalize_vector4_42.m128_i16[0];
                    }
                    value_138 += 27LL;
                    normalize_vector4_34.m128_u64[0] += 54LL;
                }
                vector_13 = (Vec128)normalize_vector4_37.m128_u32[0];
                vector_14 = (Vec128)0x3FA66666u;
                vector_15.m128_i32[0] = 1060320051;
                vector_15.m128_i32[1] = 1060320051;
                vector_15.m128_i32[2] = 1060320051;
                vector_15.m128_i32[3] = 1060320051;
                normalize_vector4_44.m128_u64[0] = 0;
                vector_13.m128_f32[0] = normalize_vector4_37.m128_f32[0] / 1.72;
                normalize_vector4_43.m128_u64[0] = (uint64)(pointer_1 + 20);
                vector_14.m128_i32[0] = minf(1.3, normalize_vector4_37.m128_f32[0] / 1.72);
                AT(uint32, value_143, 56) = v_blendvps(vector_14, vector_15, v_cmpltss(vector_13, (Vec128)0x3F333333u)).m128_u32[0];
                while (normalize_vector4_44.m128_u64[0] != 66) {
                    value_49 = *(int16 *)(value_143 + 2 * normalize_vector4_44.m128_u64[0] + 128);
                    if (value_49 >= 0) {
                        pointer_11 = (uint16 *)(value_142 + (value_49 << 7));
                        value_50 = *(uint32 *)(normalize_vector4_43.m128_u64[0] - 4);
                        value_51 = *(uint32 *)normalize_vector4_43.m128_u64[0];
                        if (normalize_vector4_44.m128_u64[0] > value_50) {
                            value_52 = *(int16 *)(value_143 + 2 * value_50 + 128);
                            if (value_52 >= 0)
                                *((uint128 *)pointer_11 + 3) = *(uint128 *)(value_142 + (value_52 << 7) + 48);
                        }
                        if ((uint32)value_51 <= 0x41) {
                            value_53 = *(int16 *)(value_143 + 2 * value_51 + 128);
                            if (value_53 >= 0) {
                                normalize_vector4_42 = v_subps(*(Vec128 *)(value_142 + (value_53 << 7) + 112), *((Vec128 *)pointer_11 + 7));
                                if (dot_product_4d(normalize_vector4_42, normalize_vector4_42) > 0.000001) {
                                    normalize_vector4_40 = v_mulps((Vec128)block_240d20, *((Vec128 *)pointer_11 + 4));
                                    normalize_vector4_8 = normalize_vector4(*(double *)normalize_vector4_42.m128_u64);
                                    *((uint64 *)&rotate_vector_2 + 1) = normalize_vector4_40.m128_u64[1];
                                    *(double *)&rotate_vector_2 =
                                        rotate_vector_by_quaternion(*(double *)normalize_vector4_40.m128_u64, normalize_vector4_8);
                                    rotate_vector_3 = block_2414b0;
                                    if (*(float *)&rotate_vector_2 <= 0.70710677) {
                                        rotate_vector_3 = block_241970;
                                        if (*(float *)&rotate_vector_2 >= -0.70710677) {
                                            *(double *)&rotate_vector_2 = get_rotation_between_vectors(
                                                value_41, value_44, *(double *)&rotate_vector_2, AS_DOUBLE(1065353216));
                                            rotate_vector_3 = rotate_vector_2;
                                        }
                                    }
                                    *((uint128 *)pointer_11 + 3) = rotate_vector_3;
                                }
                            }
                        }
                    }
                    ++normalize_vector4_44.m128_u64[0];
                    normalize_vector4_43.m128_u64[0] += 32LL;
                }
                normalize_vector4_44.m128_u64[0] = 0;
                AT(uint128, value_143, 112) = AT(uint128, value_143, 2352);
                while (value_40 != normalize_vector4_44.m128_u64[0]) {
                    if (value_141 && (value_54 = *(uint16 *)(value_143 + normalize_vector4_44.m128_u64[0] + 2326), value_54 >= 0)) {
                        value_55 = 48LL * (uint16)value_54;
                        vector_16.m128_u64[0] = *(uint64 *)(value_141 + value_55 + 16);
                        pointer_12 = (Vec128 *)(value_141 + value_55);
                        vector_16.m128_i32[2] = *(uint32 *)(value_141 + value_55 + 24);
                        vector_16.m128_i32[3] = 0;
                    } else {
                        pointer_12 = (Vec128 *)(value_143 + normalize_vector4_44.m128_u64[0] + 2336);
                        vector_16 = *(Vec128 *)(value_143 + normalize_vector4_44.m128_u64[0] + 2352);
                    }
                    normalize_vector4_43 = vector_16;
                    normalize_vector4_42 = *pointer_12;
                    dot_product_4d_3 = dot_product_4d(normalize_vector4_42, normalize_vector4_42);
                    value_1 = 0;
                    if (dot_product_4d_3 <= 0.5 || dot_product_4d_3 >= 1.5 ||
                        dot_product_4d(normalize_vector4_43, normalize_vector4_43) >= 16.0)
                        return value_1;
                    if (normalize_vector4_44.m128_u64[0]) {
                        value_56 = (int64) * (int16 *)(value_143 + normalize_vector4_44.m128_u64[0] + 2322) << 7;
                        normalize_vector4_9 = *(Vec128 *)(value_142 + value_56 + 64);
                        multiply_quaternions(normalize_vector4_9, normalize_vector4_42);
                        *(double *)normalize_vector4_9.m128_u64 = normalize_vector4(*(double *)normalize_vector4_9.m128_u64);
                        *(Vec128 *)(value_143 + normalize_vector4_44.m128_u64[0] + 2384) = normalize_vector4_9;
                        vector_17 = *(Vec128 *)(value_142 + value_56 + 64);
                        normalize_vector4_42 = *(Vec128 *)(value_142 + value_56 + 112);
                        *(double *)vector_17.m128_u64 =
                            rotate_vector_by_quaternion(*(double *)vector_17.m128_u64, *(double *)normalize_vector4_43.m128_u64);
                        *(Vec128 *)(value_143 + normalize_vector4_44.m128_u64[0] + 2432) = v_addps(vector_17, normalize_vector4_42);
                    } else {
                        *((uint64 *)&normalize_vector4_10 + 1) = normalize_vector4_42.m128_u64[1];
                        *(double *)&normalize_vector4_10 = normalize_vector4(*(double *)normalize_vector4_42.m128_u64);
                        pointer_13 = (Vec128 *)value_143;
                        AT(uint128, value_143, 2384) = normalize_vector4_10;
                        vector_18 = normalize_vector4_43;
                        pointer_13[152] = normalize_vector4_43;
                        normalize_vector4_11 = v_subps(vector_18, pointer_13[147]);
                        if (dot_product_4d(normalize_vector4_11, normalize_vector4_11) < 0.0144)
                            AT(Vec128, value_143, 112) = normalize_vector4_43;
                    }
                    normalize_vector4_44.m128_u64[0] += 128LL;
                }
                vector_19 = v_subps(pointer_27[7], pointer_26[7]);
                normalize_vector4_44 = v_subps(*(Vec128 *)(value_142 + ((int64)AT(int16, value_143, 252) << 7) + 112),
                                               *(Vec128 *)(value_142 + ((int64)AT(int16, value_143, 198) << 7) + 112));
                *(double *)vector_19.m128_u64 = normalize_vector4(*(double *)vector_19.m128_u64);
                normalize_vector4_43 = vector_19;
                vector_19.m128_u64[1] = normalize_vector4_44.m128_u64[1];
                *(double *)vector_19.m128_u64 = normalize_vector4(*(double *)normalize_vector4_44.m128_u64);
                if (dot_product_4d(normalize_vector4_35, v_addps(vector_19, normalize_vector4_43)) < -0.5) {
                    multiply_quaternions(normalize_vector4_39, normalize_vector4_31);
                    normalize_vector4_31 = normalize_vector4_39;
                }
                pointer_14 = (Vec128 *)vector_59.m128_u64[0];
                pointer_15 = pointer_25;
                AT(Vec128, value_143, 80) = normalize_vector4_31;
                normalize_vector4_12 = v_subps(pointer_14[7], pointer_15[7]);
                normalize_vector4_40 = pointer_15[7];
                *(double *)normalize_vector4_12.m128_u64 = normalize_vector4(*(double *)normalize_vector4_12.m128_u64);
                normalize_vector4_12.m128_f32[0] = dot_product_4d(normalize_vector4_12, normalize_vector4_39);
                value_57 = normalize_vector4_12.m128_f32[0] < 0.89999998;
                value_58 = normalize_vector4_12.m128_f32[0] == 0.89999998;
                *(float *)&pointer_27 = normalize_vector4_37.m128_f32[0] * 0.625;
                normalize_vector4_12.m128_i32[0] = 1092616192;
                normalize_vector4_12.m128_i32[1] = 1092616192;
                normalize_vector4_12.m128_i32[2] = 1092616192;
                normalize_vector4_12.m128_i32[3] = 1092616192;
                normalize_vector4_35.m128_i32[0] = !value_57 && !value_58;
                vector_59.m128_f32[0] = normalize_vector4_37.m128_f32[0] * 0.32499999;
                normalize_vector4_42 = normalize_vector4_12;
                normalize_vector4_12.m128_i32[0] = 0x80000000;
                normalize_vector4_12.m128_i32[1] = 0x80000000;
                normalize_vector4_12.m128_i32[2] = 0x80000000;
                normalize_vector4_12.m128_i32[3] = 0x80000000;
                normalize_vector4_44.m128_u64[0] = 102;
                normalize_vector4_37 = normalize_vector4_12;
                while (normalize_vector4_44.m128_u64[0] - 67 < 0x3F) {
                    value_59 = (int64) * (int16 *)(value_143 + 2 * normalize_vector4_44.m128_u64[0]) << 7;
                    vector_20 =
                        *(Vec128 *)(value_142 + ((int64) * (int16 *)(value_143 + 2 * normalize_vector4_44.m128_u64[0] - 2) << 7) + 112);
                    normalize_vector4_34.m128_u64[0] = (int64) * (int16 *)(value_143 + 2 * normalize_vector4_44.m128_u64[0] - 2) << 7;
                    normalize_vector4_13 = v_subps(vector_20, normalize_vector4_40);
                    normalize_vector4_13.m128_f32[0] = dot_product_4d(normalize_vector4_13, normalize_vector4_39);
                    normalize_vector4_43 = normalize_vector4_13;
                    normalize_vector4_14 = v_subps(*(Vec128 *)(value_142 + value_59 + 112), normalize_vector4_40);
                    normalize_vector4_14.m128_f32[0] = dot_product_4d(normalize_vector4_14, normalize_vector4_39);
                    if (*(int16 *)(value_142 + normalize_vector4_34.m128_u64[0] + 6) < 0 || *(int16 *)(value_142 + value_59 + 6) < 0 ||
                        vector_59.m128_f32[0] > AS_FLOAT(normalize_vector4_43.m128_i32[0] ^ normalize_vector4_37.m128_i32[0]) ||
                        AS_FLOAT(normalize_vector4_43.m128_i32[0] ^ normalize_vector4_37.m128_i32[0]) > *(float *)&pointer_27) {
                        normalize_vector4_35.m128_i32[0] = 0;
                    }
                    normalize_vector4_14.m128_i32[1] = normalize_vector4_43.m128_i32[0];
                    normalize_vector4_44.m128_u64[0] += 27LL;
                    normalize_vector4_42 = v_minps(normalize_vector4_14, normalize_vector4_42);
                }
                amount_1 = v_movshdup(normalize_vector4_42).m128_f32[0];
                value_60 = (normalize_vector4_35.m128_i32[0] != 0) & (fabs(amount_1 - normalize_vector4_36.m128_f32[0]) <= 0.1);
                if (value_60) {
                    normalize_vector4_36.m128_f32[0] = amount_1;
                    vector_57.m128_i32[0] = normalize_vector4_42.m128_i32[0];
                }
                if (pointer_2) {
                    for (j = 0; j != 2; ++j) {
                        pointer_16 = (Vec128 *)(value_142 + ((int64) * (int16 *)(value_143 + j * 2 + 128) << 7));
                        if (value_60 && (value_61 = pointer_16->m128_i16[3], value_61 >= 0)) {
                            vector_21.m128_u64[0] = *(uint64 *)(value_141 + 48 * value_61 + 16);
                            vector_21.m128_i32[2] = *(uint32 *)(value_141 + 48 * value_61 + 24);
                            vector_21.m128_i32[3] = 0;
                        } else {
                            vector_21 = pointer_16[2];
                        }
                        pointer_2[j] = vector_21;
                    }
                }
                pointer_17 = (Vec128 *)(uint32)pointer_1[3];
                vector_59.m128_u64[0] = 0;
                pointer_27 = pointer_17;
                pointer_26 = (Vec128 *)(value_143 + 198);
                normalize_vector4_37.m128_i32[0] = 1232348160;
                while ((Vec128 *)vector_59.m128_u64[0] != pointer_27) {
                    pointer_18 = &pointer_1[8 * pointer_1[4] + 17];
                    value_62 = (uint32)(267 * vector_59.m128_i32[0]);
                    amount_2 = *(double *)&pointer_18[value_62];
                    normalize_vector4_44.m128_u64[0] = value_62;
                    normalize_vector4_15.m128_i32[2] = pointer_18[value_62 + 2];
                    normalize_vector4_15.m128_i32[3] = 0;
                    *(double *)normalize_vector4_15.m128_u64 = clamp_scaled_offset_vector(value_143, amount_2);
                    normalize_vector4_35.m128_i32[0] = dot_product_4d(normalize_vector4_15, AT(Vec128, value_143, 96));
                    if (normalize_vector4_35.m128_f32[0] >= -0.2 || (pointer_1[7] & 2) == 0) {
                        normalize_vector4_39.m128_u64[0] = (uint64)pointer_26;
                        normalize_vector4_34.m128_u64[0] = (uint64)&pointer_18[normalize_vector4_44.m128_u64[0]];
                        normalize_vector4_42.m128_u64[0] = 35;
                        while (normalize_vector4_42.m128_u64[0] <= 0x3E) {
                            normalize_vector4_44.m128_u64[0] = 0;
                            normalize_vector4_40.m128_u64[0] = normalize_vector4_42.m128_u64[0] + 2;
                            normalize_vector4_43.m128_i32[0] = normalize_vector4_35.m128_i32[0];
                            while (normalize_vector4_44.m128_u64[0] != 4) {
                                value_63 = (int64) * (int16 *)(normalize_vector4_39.m128_u64[0] + 2 * normalize_vector4_44.m128_u64[0])
                                           << 7;
                                value_64 = (int64) * (int16 *)(value_142 + value_63 + 2) << 7;
                                normalize_vector4_16 =
                                    *(Vec128 *)(normalize_vector4_34.m128_u64[0] + 16LL * *(int16 *)(value_142 + value_64 + 4) + 12);
                                multiply_quaternions(normalize_vector4_16, *(Vec128 *)(value_142 + value_64 + 48));
                                *(double *)normalize_vector4_16.m128_u64 = rotate_vector_by_quaternion(
                                    *(double *)normalize_vector4_16.m128_u64, *(double *)(value_142 + value_63 + 32));
                                amount_3 = normalize_vector4_36.m128_f32[0];
                                if (normalize_vector4_44.m128_u64[0] != 2)
                                    amount_3 = vector_57.m128_f32[0];
                                normalize_vector4_43.m128_f32[0] =
                                    normalize_vector4_43.m128_f32[0] +
                                    *(float *)v_shufpd((Vec128)normalize_vector4_16, (Vec128)normalize_vector4_16, 1).m128d_f64;
                                if (normalize_vector4_44.m128_u64[0] + normalize_vector4_42.m128_u64[0] >= normalize_vector4_40.m128_u64[0])
                                    normalize_vector4_37.m128_i32[0] =
                                        minf(normalize_vector4_43.m128_f32[0] - amount_3, normalize_vector4_37.m128_f32[0]);
                                ++normalize_vector4_44.m128_u64[0];
                            }
                            normalize_vector4_42.m128_u64[0] += 27LL;
                            normalize_vector4_39.m128_u64[0] += 54LL;
                        }
                    }
                    ++vector_59.m128_u64[0];
                }
                value_65 = 0;
                if (normalize_vector4_37.m128_f32[0] < 100000.0) {
                    vector_22 = (Vec128)0x3E19999Au;
                    vector_23.m128_i32[0] = -1107967345;
                    vector_23.m128_i32[1] = -1107967345;
                    vector_23.m128_i32[2] = -1107967345;
                    vector_23.m128_i32[3] = -1107967345;
                    vector_22.m128_i32[0] = minf(0.15000001, normalize_vector4_37.m128_f32[0]);
                    value_65 = v_blendvps(vector_22, vector_23, v_cmpltss((Vec128)normalize_vector4_37.m128_u32[0], (Vec128)0xBDF5C28F))
                                   .m128_u32[0];
                }
                AT(uint32, value_143, 60) = value_65;
            }
            if (*(int16 *)(value_142 + ((int64)AT(int16, value_143, 128) << 7) + 6) >= 0) {
                value_66 = value_143;
                value_1 = 0;
                value_67 = value_140;
                if (*(int16 *)(value_142 + ((int64)AT(int16, value_143, 130) << 7) + 6) < 0)
                    return value_1;
                value_68 = normalize_vector4_41.m128_u64[0];
                AT(uint64, value_143, 40) = pointer_1;
                AT(uint64, value_66, 16) = value_68;
                AT(uint64, value_66, 24) = value_67;
                AT(uint32, value_66, 48) = normalize_vector4_33.m128_i32[0];
                *(uint64 *)value_66 = arg_2;
                value_69 = 30 * (uint64)arg_3 / 0x3E8;
                value_70 = pointer_1[3];
                value_71 = pointer_1[6];
                vector_24 = vector_2;
                if (value_70 <= (uint32)value_69) {
                    if (pointer_1[5])
                        LOW32(value_69) = value_71 + ((uint32)value_69 - value_71) % (value_70 - value_71);
                    else
                        LOW32(value_69) = value_70 - 1;
                }
                value_72 = pointer_1[5];
                value_73 = value_69 + 1;
                value_74 = pointer_1[6];
                if (!value_72)
                    value_74 = value_69;
                if (value_73 < value_70)
                    value_74 = value_69 + 1;
                vector_24.m128_f32[0] = (float)(30 * (uint64)arg_3 % 0x3E8) * 0.001;
                normalize_vector4_33 = vector_24;
                if (value_72 && (uint32)value_69 >= value_71) {
                    normalize_vector4_44 = 0u;
                    amount_4 = AT(float, value_143, 64);
                    if (amount_4 <= 0.0)
                        goto LABEL_195;
                    if (amount_4 > 10.0)
                        goto LABEL_195;
                    amount_5 = 1.0 - (float)((float)((float)(value_70 - value_69) - normalize_vector4_33.m128_f32[0]) / amount_4);
                    vector_25 = (Vec128)0x3F800000u;
                    vector_25.m128_f32[0] = amount_5;
                    normalize_vector4_44 = 0u;
                    if (amount_5 <= 0.0)
                        goto LABEL_195;
                    vector_26 = vector_25;
                    vector_26.m128_f32[0] = amount_5 * amount_5;
                    if (value_73 == value_70)
                        value_74 = value_69;
                    vector_27 = vector_26;
                    vector_27.m128_f32[0] = vector_26.m128_f32[0] * (float)((float)(amount_5 * -2.0) + 3.0);
                } else {
                    vector_27 = 0u;
                }
                normalize_vector4_44 = vector_27;
            LABEL_195:
                value_75 = (uint32)pointer_1[4];
                vector_28.m128_i32[0] = normalize_vector4_33.m128_i32[0];
                vector_28.m128_i32[1] = normalize_vector4_33.m128_i32[0];
                vector_28.m128_i32[2] = normalize_vector4_33.m128_i32[0];
                vector_28.m128_i32[3] = normalize_vector4_33.m128_i32[0];
                normalize_vector4_43.m128_u64[0] = (uint32)(267 * value_69);
                normalize_vector4_42.m128_u64[0] = (uint32)(267 * value_74);
                pointer_19 = &pointer_1[8 * value_75];
                vector_29.m128_u64[0] = *(uint64 *)&pointer_19[normalize_vector4_43.m128_u64[0] + 17];
                vector_30.m128_u64[0] = *(uint64 *)&pointer_19[normalize_vector4_42.m128_u64[0] + 17];
                vector_29.m128_i32[2] = pointer_19[normalize_vector4_43.m128_u64[0] + 19];
                vector_29.m128_i32[3] = 0;
                vector_30.m128_i32[2] = pointer_19[normalize_vector4_42.m128_u64[0] + 19];
                vector_30.m128_i32[3] = 0;
                normalize_vector4_39.m128_u64[0] = (uint64)&pointer_19[267 * value_71 + 17];
                normalize_vector4_41 = v_fmadd213ps(v_subps(vector_30, vector_29), vector_28, vector_29);
                if (normalize_vector4_44.m128_f32[0] > 0.0) {
                    vector_31.m128_i32[0] = normalize_vector4_44.m128_i32[0];
                    vector_31.m128_i32[1] = normalize_vector4_44.m128_i32[0];
                    vector_31.m128_i32[2] = normalize_vector4_44.m128_i32[0];
                    vector_31.m128_i32[3] = normalize_vector4_44.m128_i32[0];
                    vector_32.m128_u64[0] = *(uint64 *)normalize_vector4_39.m128_u64[0];
                    vector_32.m128_i32[2] = *(uint32 *)(normalize_vector4_39.m128_u64[0] + 8);
                    vector_32.m128_i32[3] = 0;
                    normalize_vector4_41 = v_fmadd231ps(normalize_vector4_41, vector_31, v_subps(vector_32, normalize_vector4_41));
                }
                value_1 = 0;
                if (dot_product_4d(normalize_vector4_41, normalize_vector4_41) >= 1000000.0)
                    return value_1;
                vector_33.m128_u64[1] = normalize_vector4_41.m128_u64[1];
                *(double *)vector_33.m128_u64 = clamp_scaled_offset_vector(value_143, *(double *)normalize_vector4_41.m128_u64);
                vector_34.m128_i32[0] = AT(uint32, value_143, 60);
                vector_34.m128_i32[1] = vector_34.m128_i32[0];
                vector_34.m128_i32[2] = vector_34.m128_i32[0];
                vector_34.m128_i32[3] = vector_34.m128_i32[0];
                vector_35 = v_fnmadd132ps(vector_34, vector_33, AT(Vec128, value_143, 96));
                value_76 = 48LL * AT(int16, value_143, 2326);
                normalize_vector4_17 = AT(Vec128, value_141, value_76);
                vector_57 = vector_35;
                *(double *)normalize_vector4_17.m128_u64 = normalize_vector4(*(double *)normalize_vector4_17.m128_u64);
                value_77 = value_141;
                AT(Vec128, value_143, 2384) = normalize_vector4_17;
                normalize_vector4_35.m128_u64[0] = value_76;
                vector_34.m128_u64[0] = *(uint64 *)(value_77 + value_76 + 16);
                vector_34.m128_i32[2] = *(uint32 *)(value_77 + value_76 + 24);
                vector_34.m128_i32[3] = 0;
                normalize_vector4_34 = vector_34;
                if (dot_product_4d(normalize_vector4_17, normalize_vector4_17) <= 0.99000001 ||
                    dot_product_4d(normalize_vector4_34, normalize_vector4_34) >= 16.0)
                    return value_1;
                vector_36.m128_i32[0] = vector_56.m128_i32[0];
                vector_36.m128_i32[1] = vector_56.m128_i32[0];
                vector_36.m128_i32[2] = vector_56.m128_i32[0];
                vector_36.m128_i32[3] = vector_56.m128_i32[0];
                pointer_20 = (Vec128 *)(value_143 + 2448);
                normalize_vector4_40.m128_i32[0] = 0;
                vector_37 = v_addps(vector_57, AT(Vec128, value_143, 112));
                value_78 = (uint64)&pointer_19[normalize_vector4_43.m128_u64[0] + 17];
                normalize_vector4_37.m128_u64[0] = (uint64)&pointer_19[normalize_vector4_42.m128_u64[0] + 17];
                normalize_vector4_36.m128_u64[0] = AT(int, value_143, 52);
                vector_59 = v_fmadd213ps(v_subps(vector_37, normalize_vector4_34), vector_36, normalize_vector4_34);
                normalize_vector4_43.m128_u64[0] = 1;
                while (1) {
                    if (normalize_vector4_43.m128_i64[0] >= normalize_vector4_36.m128_i64[0]) {
                        value_1 = 0;
                        if (!normalize_vector4_40.m128_i32[0])
                            return value_1;
                        value_83 = value_143;
                        if (*(uint64 *)arg_2 != normalize_vector4_38.m128_u64[0])
                            return value_1;
                        vector_42 = vector_59;
                        vector_43 = vector_59;
                        value_84 = value_141;
                        value_85 = normalize_vector4_35.m128_u64[0];
                        AT(Vec128, value_143, 2416) = normalize_vector4_34;
                        AT(Vec128, value_83, 2400) = vector_43;
                        *(uint32 *)(value_84 + value_85 + 24) = vector_42.m128_i32[2];
                        *(uint64 *)(value_84 + value_85 + 16) = vector_42.m128_u64[0];
                        pointer_21 = (uint128 *)(value_83 + 2544);
                        value_86 = 1;
                        value_87 = value_141;
                        while (value_86 < AT(int, value_143, 52)) {
                            value_88 = *((int16 *)pointer_21 - 45);
                            if (value_88 >= 0) {
                                value_89 = 48 * value_88;
                                *pointer_21 = AT(uint128, value_87, value_89);
                                AT(uint128, value_87, value_89) = *(pointer_21 - 1);
                            }
                            ++value_86;
                            pointer_21 += 8;
                        }
                        value_90 = value_143;
                        value_91 = vector_58.m128_i32[0];
                        value_92 = value_141;
                        AT(uint32, value_143, 32) = value_139;
                        AT(uint32, value_90, 36) = value_91;
                        AT(uint64, value_90, 8) = value_92;
                        if (pointer_2) {
                            vector_44 = vector_57;
                            AT(uint64, value_143, 14676) = 0;
                            pointer_2[2] = vector_44;
                            pointer_2[3].m128_i32[0] = vector_56.m128_i32[0];
                            return normalize_vector4_40.m128_u32[0];
                        }
                        value_93 = value_143;
                        value_94 = (int64)pointer_28;
                        AT(uint32, value_143, 14676) = 0;
                        count_child_bones(value_93, value_94);
                        AT(uint128, value_93, 2432) = AT(uint128, value_93, 2384);
                        value_95 = AT(int, value_93, 52);
                        pointer_22 = (Vec128 *)(value_93 + 2448);
                        for (k = 1; k < value_95; ++k) {
                            normalize_vector4_23 = *(Vec128 *)(value_142 + ((int64)pointer_22->m128_i16[1] << 7) + 112);
                            pointer_23 = pointer_22 + 6;
                            if (pointer_22->m128_i16[3] < 0)
                                pointer_23 = pointer_22 + 1;
                            multiply_quaternions(normalize_vector4_23, *pointer_23);
                            *(double *)normalize_vector4_23.m128_u64 = normalize_vector4(*(double *)normalize_vector4_23.m128_u64);
                            pointer_22[7] = normalize_vector4_23;
                            pointer_22 += 8;
                        }
                        value_96 = AT(uint16, value_143, 146);
                        value_97 = AT(int16, value_143, 14608);
                        if ((value_97 & 0x80000000) == 0 && value_96 > 0 && *(uint16 *)(value_140 + 80LL * value_97 + 70) == 0xFFFF) {
                            value_98 = pointer_28->m128_i16[value_97];
                            if (AT(uint32, value_143, 32) > value_98 && has_single_child_bone(value_143, pointer_28, value_97)) {
                                if ((uint32)compose_bone_chain_transform(value_143, value_141, (uint32)pointer_28, value_140, 0,
                                                                         *(int16 *)(value_142 + ((int64)value_96 << 7)), -1,
                                                                         &normalize_vector4_29, &normalize_vector4_30)) {
                                    value_99 = 48LL * (int)value_98;
                                    vector_45.m128_u64[0] = *(uint64 *)(value_141 + value_99 + 16);
                                    vector_45.m128_i32[2] = *(uint32 *)(value_141 + value_99 + 24);
                                    vector_45.m128_i32[3] = 0;
                                    normalize_vector4_32 = AT(Vec128, value_141, value_99);
                                    normalize_vector4_38 = v_subps(vector_45, vector_54);
                                    if (dot_product_4d(normalize_vector4_38, normalize_vector4_38) < 0.039999999) {
                                        dot_product_4d_6 = dot_product_4d(normalize_vector4_32, normalize_vector4_32);
                                        if (dot_product_4d_6 > 0.98000002 && dot_product_4d_6 < 1.02) {
                                            vector_46 = normalize_vector4_30;
                                            multiply_quaternions(normalize_vector4_30, v_mulps(normalize_vector4_29, (Vec128)block_240d20));
                                            *(double *)vector_46.m128_u64 = normalize_vector4(*(double *)vector_46.m128_u64);
                                            normalize_vector4_41 = vector_46;
                                            vector_58 = vector_55;
                                            *(double *)vector_46.m128_u64 = rotate_vector_by_quaternion(
                                                *(double *)vector_46.m128_u64, *(double *)normalize_vector4_38.m128_u64);
                                            normalize_vector4_38 = v_addps(vector_46, vector_58);
                                            if (dot_product_4d(normalize_vector4_38, normalize_vector4_38) < 4.0) {
                                                amount_6 = *(double *)normalize_vector4_41.m128_u64;
                                                multiply_quaternions(normalize_vector4_41, normalize_vector4_32);
                                                add_secondary_motion_point(value_143, value_141, value_97, value_98, 0, 0, amount_6,
                                                                           *(double *)normalize_vector4_38.m128_u64, 1.0, 1.0);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        vector_47.m128_i32[0] = 0x7FFFFFFF;
                        vector_47.m128_i32[1] = 0x7FFFFFFF;
                        vector_47.m128_i32[2] = 0x7FFFFFFF;
                        vector_47.m128_i32[3] = 0x7FFFFFFF;
                        value_100 = 0;
                        normalize_vector4_42 = vector_47;
                        while (value_100 != 32) {
                            value_101 = value_100++;
                            value_102 = *(int16 *)(value_143 + 2 * value_101 + 14610);
                            if ((value_102 & 0x80000000) == 0) {
                                normalize_vector4_32.m128_i32[0] = pointer_28->m128_i16[value_102];
                                if (AT(uint32, value_143, 32) > normalize_vector4_32.m128_i32[0] &&
                                    has_single_child_bone(value_143, pointer_28, value_102)) {
                                    value_103 = 80LL * value_102;
                                    value_104 = 13;
                                    if (value_100 >= 0x11)
                                        value_104 = 40;
                                    normalize_vector4_38 = *(Vec128 *)(value_140 + 80LL * value_102);
                                    if ((char)value_101 % 16 > 8)
                                        goto LABEL_271;
                                    value_105 = (char)value_101 % 16;
                                    value_106 = value_104;
                                    if ((char)value_105 >= 3) {
                                        if ((uint8)value_105 > 5u) {
                                            value_106 = 35;
                                            if (value_100 >= 0x11)
                                                value_106 = 62;
                                        } else {
                                            value_106 = value_104 | 2;
                                        }
                                    }
                                    value_107 = (uint32)(value_104 + 1);
                                    value_108 = *(int16 *)(value_143 + 2LL * value_106 + 128);
                                    if ((uint32)(value_105 - 3) >= 3)
                                        value_107 = value_106;
                                    if (value_108 > 0) {
                                        value_109 = *(uint16 *)(value_143 + 2 * value_107 + 128);
                                        if (value_109 > 0) {
                                            value_110 = value_108 << 7;
                                            if (*(int16 *)(value_142 + value_110 + 6) >= 0) {
                                                value_111 = (int64)value_109 << 7;
                                                if (*(int16 *)(value_142 + value_111 + 6) >= 0 &&
                                                    *(uint16 *)(value_140 + value_103 + 70) == AT(uint16, value_142, value_111)) {
                                                    pointer_24 = (Vec128 *)(value_142 + value_110);
                                                    normalize_vector4_24 = v_mulps((Vec128)block_240d20, pointer_24[1]);
                                                    multiply_quaternions(normalize_vector4_24, pointer_24[5]);
                                                    normalize_vector4_25 = v_blendps(normalize_vector4_24, (Vec128)0, 6);
                                                    *(double *)normalize_vector4_25.m128_u64 =
                                                        normalize_vector4(*(double *)normalize_vector4_25.m128_u64);
                                                    vector_58 = normalize_vector4_25;
                                                    if (dot_product_4d(normalize_vector4_25, normalize_vector4_25) > 0.99000001) {
                                                        value_112 = v_mulps(vector_58, (Vec128)block_240d20).m128_u64[0];
                                                        if ((uint32)(value_105 - 6) >= 0xFFFFFFFD)
                                                            value_112 = vector_58.m128_u64[0];
                                                        vector_48.m128_u64[1] = 0x3F80000000000000LL;
                                                        *(double *)vector_48.m128_u64 = slerp_quaternions(0.0, *(double *)&value_112);
                                                        normalize_vector4_26 = vector_48;
                                                        vector_49 = normalize_vector4_38;
                                                        multiply_quaternions(normalize_vector4_38, normalize_vector4_26);
                                                        normalize_vector4_38 = vector_49;
                                                    LABEL_271:
                                                        add_secondary_motion_point(value_143, value_141, value_102,
                                                                                   normalize_vector4_32.m128_u32[0], 0, 0,
                                                                                   *(double *)normalize_vector4_38.m128_u64,
                                                                                   *(double *)(value_140 + value_103 + 16),
                                                                                   vector_56.m128_f32[0], vector_56.m128_f32[0]);
                                                        continue;
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        value_113 = AT(uint32, arg_2, 20);
                        value_114 = AT(uint32, value_143, 48);
                        AT(uint32, value_143, 14680) = 0;
                        normalize_vector4_39.m128_u64[0] = value_113;
                        normalize_vector4_38.m128_u64[0] = value_114;
                        if ((uint32)(value_113 - 49) < 0xFFFFFFD1)
                            return normalize_vector4_40.m128_u32[0];
                        if (normalize_vector4_38.m128_i32[0] != AT(uint32, arg_2, 464))
                            return normalize_vector4_40.m128_u32[0];
                        if (normalize_vector4_38.m128_i32[0] >= AT(uint32, value_143, 36))
                            return normalize_vector4_40.m128_u32[0];
                        normalize_vector4_32.m128_u64[0] = AT(uint64, arg_2, 408);
                        if (!(uint32)is_valid_pointer(normalize_vector4_32.m128_i64[0]))
                            return normalize_vector4_40.m128_u32[0];
                        value_139 = 1;
                        while (2) {
                            if (value_139 == normalize_vector4_39.m128_u64[0])
                                return normalize_vector4_40.m128_u32[0];
                            value_115 = AT(uint32, value_143, 36);
                            value_116 = value_115 <= normalize_vector4_38.m128_i32[0];
                            value_117 = value_115 - normalize_vector4_38.m128_i32[0];
                            if (value_116)
                                return normalize_vector4_40.m128_u32[0];
                            normalize_vector4_33.m128_u64[0] = *(uint64 *)(arg_2 + 8 * value_139 + 24);
                            if (!(uint32)is_valid_pointer(normalize_vector4_33.m128_i64[0]))
                                return normalize_vector4_40.m128_u32[0];
                            value_118 = *(uint16 *)(normalize_vector4_33.m128_u64[0] + 108);
                            normalize_vector4_43.m128_u64[0] = *(uint64 *)(normalize_vector4_33.m128_u64[0] + 40);
                            if (!(uint32)is_valid_pointer(normalize_vector4_43.m128_i64[0]))
                                return normalize_vector4_40.m128_u32[0];
                            if (!value_118)
                                return normalize_vector4_40.m128_u32[0];
                            vector_58.m128_u64[0] = value_118;
                            if (value_117 < value_118)
                                return normalize_vector4_40.m128_u32[0];
                            value_119 = 0;
                            value_120 = 80LL * vector_58.m128_u32[0];
                            value_121 = normalize_vector4_38.m128_i32[0];
                        LABEL_284:
                            if (value_120 == value_119) {
                                value_129 = 0;
                                normalize_vector4_44.m128_i32[0] = vector_58.m128_i32[0] + normalize_vector4_38.m128_i32[0];
                                value_130 = -1;
                                while (value_129 != vector_58.m128_i32[0]) {
                                    value_131 = AT(uint32, value_143, 48);
                                    value_132 = *(uint16 *)(normalize_vector4_32.m128_u64[0] +
                                                            2LL * (uint32)(value_129 + normalize_vector4_38.m128_i32[0] - value_131));
                                    value_133 = value_132;
                                    if (value_132 >= 0 && value_131 > value_133 && value_130 != value_133 &&
                                        *(char *)(value_143 + (uint32)value_132 + 260) < 0) {
                                        normalize_vector4_41.m128_i32[0] = *(int16 *)(value_140 + 80LL * (uint32)value_132 + 70);
                                        if (normalize_vector4_41.m128_i32[0] == -1 ||
                                            normalize_vector4_41.m128_i16[0] == *(uint16 *)value_142) {
                                            normalize_vector4_43.m128_i32[0] = pointer_28->m128_i16[value_132];
                                            if (AT(uint32, value_143, 32) > normalize_vector4_43.m128_i32[0]) {
                                                normalize_vector4_34.m128_i32[0] = AT(uint32, value_143, 14676);
                                                value_134 = -80;
                                                while (80LL * (normalize_vector4_34.m128_i32[0] &
                                                               (uint32) ~(normalize_vector4_34.m128_i32[0] >> 31)) !=
                                                       value_134 + 80) {
                                                    value_58 = value_132 == *(uint16 *)(value_143 + value_134 + 18936);
                                                    value_134 += 80;
                                                    if (value_58)
                                                        goto LABEL_326;
                                                }
                                                if (has_single_child_bone(value_143, pointer_28, value_132)) {
                                                    value_135 = 48LL * normalize_vector4_43.m128_i32[0];
                                                    vector_52.m128_u64[0] = *(uint64 *)(value_141 + value_135 + 16);
                                                    vector_52.m128_i32[2] = *(uint32 *)(value_141 + value_135 + 24);
                                                    vector_52.m128_i32[3] = 0;
                                                    normalize_vector4_36 = AT(Vec128, value_141, value_135);
                                                    normalize_vector4_33 = vector_52;
                                                    dot_product_4d_8 = dot_product_4d(normalize_vector4_36, normalize_vector4_36);
                                                    if (dot_product_4d_8 > 0.98000002 && dot_product_4d_8 < 1.02 &&
                                                        dot_product_4d(normalize_vector4_33, normalize_vector4_33) < 4.0) {
                                                        vector_53.m128_u64[1] = normalize_vector4_36.m128_u64[1];
                                                        *(double *)vector_53.m128_u64 =
                                                            normalize_vector4(*(double *)normalize_vector4_36.m128_u64);
                                                        value_136 = 0;
                                                        normalize_vector4_37 = vector_53;
                                                        for (m = normalize_vector4_38.m128_i32[0]; m < normalize_vector4_44.m128_i32[0];
                                                             ++m) {
                                                            if ((uint32)compose_bone_chain_transform(
                                                                    value_143, value_141, (uint32)pointer_28, value_140,
                                                                    normalize_vector4_32.m128_i32[0], m, normalize_vector4_41.m128_i32[0],
                                                                    (int64)&normalize_vector4_29, (int64)&normalize_vector4_30)) {
                                                                normalize_vector4_36 = v_subps(normalize_vector4_33, vector_54);
                                                                if (dot_product_4d(normalize_vector4_36, normalize_vector4_36) <
                                                                    0.00039999999) {
                                                                    vector_57 = normalize_vector4_29;
                                                                    if (AS_FLOAT(AS_UINT32(dot_product_4d(normalize_vector4_29,
                                                                                                          normalize_vector4_37)) &
                                                                                 normalize_vector4_42.m128_i32[0]) > 0.995) {
                                                                        if (value_136)
                                                                            goto LABEL_326;
                                                                        normalize_vector4_28 = normalize_vector4_30;
                                                                        multiply_quaternions(normalize_vector4_30,
                                                                                             v_mulps(vector_57, (Vec128)block_240d20));
                                                                        *(double *)normalize_vector4_28.m128_u64 =
                                                                            normalize_vector4(*(double *)normalize_vector4_28.m128_u64);
                                                                        vector_57 = normalize_vector4_28;
                                                                        multiply_quaternions(normalize_vector4_28, normalize_vector4_37);
                                                                        vector_59 = normalize_vector4_28;
                                                                        normalize_vector4_35 = vector_55;
                                                                        normalize_vector4_28.m128_u64[1] = vector_57.m128_u64[1];
                                                                        *(double *)normalize_vector4_28.m128_u64 =
                                                                            rotate_vector_by_quaternion(
                                                                                *(double *)vector_57.m128_u64,
                                                                                *(double *)normalize_vector4_36.m128_u64);
                                                                        normalize_vector4_35 =
                                                                            v_addps(normalize_vector4_28, normalize_vector4_35);
                                                                        value_136 = 1;
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        if (value_136 && dot_product_4d(normalize_vector4_35, normalize_vector4_35) < 4.0) {
                                                            value_137 = value_143;
                                                            add_secondary_motion_point(value_143, value_141, (uint32)value_133,
                                                                                       normalize_vector4_43.m128_u32[0], 0, 0,
                                                                                       *(double *)vector_59.m128_u64,
                                                                                       *(double *)normalize_vector4_35.m128_u64, 1.0, 1.0);
                                                            AT(uint32, value_137, 14680) +=
                                                                AT(uint32, value_137, 14676) - normalize_vector4_34.m128_i32[0];
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    LABEL_326:
                                        value_130 = value_133;
                                    }
                                    ++value_129;
                                }
                                ++value_139;
                                normalize_vector4_38.m128_u64[0] = normalize_vector4_44.m128_u32[0];
                                continue;
                            }
                            break;
                        }
                        value_122 = AT(uint32, value_143, 48);
                        value_123 = *(int16 *)(normalize_vector4_32.m128_u64[0] + 2LL * (value_121 - value_122));
                        if (value_122 > value_123) {
                            value_124 = pointer_28->m128_i16[value_121];
                            value_125 = AT(uint32, value_143, 32);
                            if (value_125 > value_124 && value_125 > pointer_28->m128_i16[value_123]) {
                                value_126 = value_143;
                                LOW8(value_126) = *(uint8 *)(value_143 + value_123 + 260);
                                normalize_vector4_41.m128_u64[0] = value_126;
                                if ((value_126 & 0x80u) != 0LL) {
                                    value_128 = *(int16 *)(value_140 + 80 * value_123 + 70);
                                    if (value_128 >= 0 && (uint16)value_128 < (uint16)value_123) {
                                        normalize_vector4_41.m128_u64[0] = *(char *)(value_143 + value_128 + 260);
                                        if (normalize_vector4_41.m128_i64[0] > 0 &&
                                            *(uint16 *)(value_143 + (normalize_vector4_41.m128_u64[0] << 7) + 2324) != 11)
                                            goto LABEL_290;
                                    }
                                } else if ((uint8)value_126) {
                                LABEL_290:
                                    value_127 = 48LL * (int)value_124;
                                    vector_50.m128_u64[0] = *(uint64 *)(normalize_vector4_43.m128_u64[0] + value_119 + 16);
                                    vector_50.m128_i32[2] = *(uint32 *)(normalize_vector4_43.m128_u64[0] + value_119 + 24);
                                    vector_50.m128_i32[3] = 0;
                                    vector_51.m128_u64[0] = *(uint64 *)(value_141 + value_127 + 16);
                                    vector_51.m128_i32[2] = *(uint32 *)(value_141 + value_127 + 24);
                                    vector_51.m128_i32[3] = 0;
                                    normalize_vector4_36 = vector_50;
                                    normalize_vector4_27 = v_subps(vector_51, vector_50);
                                    normalize_vector4_44.m128_i32[0] = dot_product_4d(normalize_vector4_27, normalize_vector4_27);
                                    if (normalize_vector4_44.m128_f32[0] > 0.000001 && normalize_vector4_44.m128_f32[0] < 1.0 &&
                                        has_single_child_bone(value_143, pointer_28, value_121)) {
                                        dot_product_4d_7 =
                                            dot_product_4d(*(Vec128 *)(value_142 + (normalize_vector4_41.m128_u8[0] << 7) + 112),
                                                           *(Vec128 *)(value_142 + (normalize_vector4_41.m128_u8[0] << 7) + 64));
                                        amount_7 = (float)(1.0 - minf(0.039999999 / sqrtf(normalize_vector4_44.m128_f32[0]),
                                                                      minf(1.0, dot_product_4d_7 * dot_product_4d_7))) *
                                                   vector_56.m128_f32[0];
                                        if ((float)(normalize_vector4_44.m128_f32[0] * (float)(amount_7 * amount_7)) > 0.000001)
                                            add_secondary_motion_point(value_143, value_141, value_121, value_124, value_139,
                                                                       normalize_vector4_33.m128_u64[0],
                                                                       *(double *)(normalize_vector4_43.m128_u64[0] + value_119),
                                                                       *(double *)normalize_vector4_36.m128_u64, amount_7, amount_7);
                                    }
                                }
                            }
                        }
                        ++value_121;
                        value_119 += 80;
                        goto LABEL_284;
                    }
                    normalize_vector4_41 = *(Vec128 *)(value_142 + ((int64)pointer_20->m128_i16[1] << 7) + 64);
                    if (normalize_vector4_32.m128_u64[0] && (value_79 = pointer_20->m128_i16[3], value_79 >= 0) &&
                        *(uint8 *)(normalize_vector4_32.m128_u64[0] + pointer_20->m128_i16[0])) {
                        normalize_vector4_42 = *(Vec128 *)(value_141 + 48 * value_79);
                        dot_product_4d_4 = dot_product_4d(normalize_vector4_42, normalize_vector4_42);
                        value_1 = 0;
                        if (dot_product_4d_4 <= 0.98000002 || dot_product_4d_4 >= 1.02)
                            return value_1;
                        normalize_vector4_18 = normalize_vector4_42;
                        normalize_vector4_19 = normalize_vector4_41;
                        pointer_20[5] = normalize_vector4_42;
                        multiply_quaternions(normalize_vector4_19, normalize_vector4_18);
                        *(double *)normalize_vector4_19.m128_u64 = normalize_vector4(*(double *)normalize_vector4_19.m128_u64);
                        pointer_20[4] = normalize_vector4_19;
                    } else {
                        value_80 = pointer_20->m128_u16[2];
                        value_81 = pointer_20->m128_u16[3];
                        if (((value_80 | pointer_20->m128_i16[3]) & 0x8000u) != 0) {
                            vector_40.m128_u64[1] = normalize_vector4_41.m128_u64[1];
                            multiply_quaternions(normalize_vector4_41, pointer_20[1]);
                            *(double *)vector_40.m128_u64 = normalize_vector4(*(double *)normalize_vector4_41.m128_u64);
                            normalize_vector4_21 = vector_40;
                            pointer_20[4] = vector_40;
                            if ((value_81 & 0x8000u) != 0LL)
                                goto LABEL_221;
                        } else {
                            value_82 = (uint32)(16 * value_80);
                            vector_38 = *(Vec128 *)(value_78 + value_82 + 12);
                            *(double *)vector_38.m128_u64 = slerp_quaternions(
                                *(double *)vector_38.m128_u64, *(double *)(normalize_vector4_37.m128_u64[0] + value_82 + 12));
                            normalize_vector4_42 = vector_38;
                            if (normalize_vector4_44.m128_f32[0] > 0.0) {
                                vector_39.m128_u64[1] = normalize_vector4_42.m128_u64[1];
                                *(double *)vector_39.m128_u64 =
                                    slerp_quaternions(*(double *)normalize_vector4_42.m128_u64,
                                                      *(double *)(normalize_vector4_39.m128_u64[0] + 4LL * (uint32)(4 * value_80) + 12));
                                normalize_vector4_42 = vector_39;
                            }
                            if (dot_product_4d(normalize_vector4_42, normalize_vector4_42) <= 0.99000001)
                                return 0;
                            normalize_vector4_20 = AT(Vec128, value_143, 80);
                            multiply_quaternions(normalize_vector4_20, normalize_vector4_42);
                            multiply_quaternions(normalize_vector4_20, pointer_20[3]);
                            *(double *)normalize_vector4_20.m128_u64 = normalize_vector4(*(double *)normalize_vector4_20.m128_u64);
                            normalize_vector4_21 = normalize_vector4_20;
                            pointer_20[4] = normalize_vector4_20;
                        }
                        normalize_vector4_22 = v_mulps(normalize_vector4_41, (Vec128)block_240d20);
                        multiply_quaternions(normalize_vector4_22, normalize_vector4_21);
                        *(double *)normalize_vector4_22.m128_u64 = normalize_vector4(*(double *)normalize_vector4_22.m128_u64);
                        normalize_vector4_41 = normalize_vector4_22;
                        if (vector_56.m128_f32[0] < 1.0) {
                            vector_41 = *(Vec128 *)(value_141 + 48 * value_81);
                            *(double *)vector_41.m128_u64 =
                                slerp_quaternions(*(double *)vector_41.m128_u64, *(double *)normalize_vector4_41.m128_u64);
                            normalize_vector4_41 = vector_41;
                        }
                        dot_product_4d_5 = dot_product_4d(normalize_vector4_41, normalize_vector4_41);
                        value_1 = 0;
                        if (dot_product_4d_5 <= 0.99000001 || dot_product_4d_5 >= 1.01)
                            return value_1;
                        if (dot_product_4d(normalize_vector4_41, pointer_20[1]) < 0.0) {
                            LOW32(wide_1) = 0x80000000;
                            DWORD1(wide_1) = 0x80000000;
                            DWORD2(wide_1) = 0x80000000;
                            HIGH32(wide_1) = 0x80000000;
                            *(uint128 *)&normalize_vector4_41 ^= wide_1;
                        }
                        ++normalize_vector4_40.m128_i32[0];
                        pointer_20[5] = normalize_vector4_41;
                    }
                LABEL_221:
                    ++normalize_vector4_43.m128_u64[0];
                    pointer_20 += 8;
                }
            }
        }
        return 0;
    }
    value_10 = normalize_vector4_33.m128_u32[0];
    AT(uint64, value_143, 40) = 0;
    value_11 = value_7 + 260;
    pointer_3 = (Vec256 *)value_7;
    value_142 = value_10;
    memset((Vec256 *)(value_7 + 260), 0xFFu, value_10);
    vector_4 = v256_pcmpeqd(vector_3, vector_3);
    pointer_3[8].m256i_i32[0] = -1;
    value_12 = value_11;
    pointer_3[4] = vector_4;
    pointer_3[5] = vector_4;
    pointer_3[6] = vector_4;
    pointer_3[7] = vector_4;
    pointer_3[1].m256i_i32[5] = 0;
    value_13 = value_140;
    value_14 = 0;
    normalize_vector4_43.m128_u64[0] = value_11;
    pointer_4 = (uint32 *)(value_140 + 28);
    while (1) {
        value_15 = value_142;
        if (value_14 == 66) {
            value_20 = value_143;
            for (n = 0; value_15 != n; ++n) {
                value_21 = AT(char, value_12, n);
                if (value_21 != -1) {
                    value_22 = AT(int, value_20, 52);
                    value_1 = 0;
                    if (value_22 == 96)
                        return value_1;
                    value_23 = AT(int16, value_13, 70);
                    if (((uint32)value_22 != 0) == value_23 < 0)
                        return value_1;
                    value_24 = value_20 + 2320;
                    value_25 = value_22 << 7;
                    AT(uint16, value_24, value_25) = n;
                    *(uint16 *)(value_24 + value_25 + 4) = value_21;
                    if ((value_23 & 0x8000u) != 0LL)
                        value_26 = -1;
                    else
                        value_26 = AT(char, value_12, value_23);
                    normalize_vector4_39.m128_u64[0] = value_23;
                    pointer_28 = (Vec128 *)(value_20 + 2320 + value_25);
                    pointer_28->m128_i16[1] = value_26;
                    if ((value_21 & 0x80u) == 0LL)
                        *(uint16 *)(value_20 + 128 + 2 * value_21) = value_22;
                    normalize_vector4_42.m128_u64[0] = n;
                    value_27 = value_13;
                    AT(uint32, value_20, 52) = value_22 + 1;
                    *(uint8 *)(value_20 + n + 260) = value_22;
                    vector_5 = *(Vec128 *)value_13;
                    *(double *)vector_5.m128_u64 = normalize_vector4(*(double *)value_13);
                    value_28 = (int64)pointer_28;
                    normalize_vector4_2 = vector_5;
                    normalize_vector4_3 = vector_5;
                    normalize_vector4_36.m128_u64[0] = value_27;
                    normalize_vector4_40 = vector_5;
                    pointer_28[1] = vector_5;
                    vector_5.m128_u64[0] = AT(uint64, value_27, 16);
                    vector_5.m128_i32[2] = AT(uint32, value_27, 24);
                    vector_5.m128_i32[3] = 0;
                    value_29 = value_28;
                    normalize_vector4_44 = vector_5;
                    AT(Vec128, value_28, 32) = vector_5;
                    if (dot_product_4d(normalize_vector4_3, normalize_vector4_2) <= 0.99000001)
                        return value_1;
                    value_12 = value_143 + 260;
                    if (dot_product_4d(normalize_vector4_44, normalize_vector4_44) >= 16.0)
                        return value_1;
                    value_30 = normalize_vector4_39.m128_i16[0] < 0;
                    AT(uint128, value_29, 48) = block_2414b0;
                    if (value_30) {
                        value_15 = value_142;
                        n = normalize_vector4_42.m128_u64[0];
                        value_20 = value_143;
                        value_13 = normalize_vector4_36.m128_u64[0];
                        AT(Vec128, value_29, 64) = normalize_vector4_40;
                        vector_7 = normalize_vector4_44;
                    } else {
                        value_31 = AT(int16, value_29, 2);
                        value_32 = value_143;
                        value_31 <<= 7;
                        normalize_vector4_4 = *(Vec128 *)(value_143 + 2320 + value_31 + 64);
                        normalize_vector4_34.m128_u64[0] = value_143 + 2320;
                        multiply_quaternions(normalize_vector4_4, normalize_vector4_40);
                        *(double *)normalize_vector4_4.m128_u64 = normalize_vector4(*(double *)normalize_vector4_4.m128_u64);
                        value_33 = value_143 + 2320;
                        pointer_28[4] = normalize_vector4_4;
                        vector_6 = *(Vec128 *)(value_33 + value_31 + 64);
                        normalize_vector4_39 = *(Vec128 *)(value_33 + value_31 + 112);
                        *(double *)vector_6.m128_u64 =
                            rotate_vector_by_quaternion(*(double *)vector_6.m128_u64, *(double *)normalize_vector4_44.m128_u64);
                        vector_7 = v_addps(vector_6, normalize_vector4_39);
                        value_20 = value_32;
                        value_29 = (int64)pointer_28;
                        value_15 = value_142;
                        n = normalize_vector4_42.m128_u64[0];
                        value_13 = normalize_vector4_36.m128_u64[0];
                        value_12 = value_20 + 260;
                    }
                    AT(Vec128, value_29, 112) = vector_7;
                }
                value_13 += 80LL;
            }
            pointer_8 = (uint16 *)(value_20 + 14608);
            for (ii = 0; ii != 33; ++ii)
                pointer_8[ii] = -1;
            value_34 = value_140;
            value_35 = value_142;
            for (jj = 0; jj != value_35; ++jj) {
                if (*(char *)(normalize_vector4_43.m128_u64[0] + jj) < 0) {
                    pointer_9 = pointer_8;
                    value_36 = 0;
                    value_37 = *(uint32 *)(value_34 + 80 * jj + 28);
                    while (value_36 != 132) {
                        if (value_37 == *(uint32 *)((char *)&animations_data_265b70 + value_36))
                            *pointer_9 = jj;
                        value_36 += 4;
                        ++pointer_9;
                    }
                }
            }
            value_8 = AT(uint32, value_143, 52);
            value_9 = 1;
            if (value_8 < 9)
                return 0;
            goto LABEL_77;
        }
        pointer_5 = pointer_4;
        pointer_6 = 0;
        pointer_7 = &pointer_1[8 * value_14 + 17];
        value_16 = -1;
        while (1) {
            if ((uint16 *)value_142 == pointer_6) {
                value_12 = value_143 + 260;
                if (value_16 >= 0)
                    goto LABEL_39;
                goto LABEL_40;
            }
            if (*pointer_5 == *pointer_7)
                break;
            value_17 = pointer_7[1];
            value_18 = value_16;
            if (*pointer_5 == value_17)
                value_18 = (int)pointer_6;
            if (value_17)
                value_16 = value_18;
            pointer_6 = (uint16 *)((char *)pointer_6 + 1);
            pointer_5 += 20;
        }
        value_16 = (int)pointer_6;
        value_12 = value_143 + 260;
    LABEL_39:
        if (*(char *)(value_12 + (uint32)value_16) < 0)
            break;
    LABEL_40:
        ++value_14;
    }
    *(uint8 *)(value_12 + (uint32)value_16) = value_14;
    while (1) {
        value_1 = 0;
        value_19 = *(int16 *)(value_13 + (uint32)(80 * value_16) + 70);
        if (value_19 < -1 || value_16 <= value_19)
            return value_1;
        if ((value_19 & 0x8000u) != 0 || *(uint8 *)(value_12 + (uint32)value_19) != 0xFF)
            goto LABEL_40;
        *(uint8 *)(value_12 + (uint32)value_19) = -2;
        value_16 = value_19;
    }
}
#endif

// Counts up to two children for every bone.
int64 count_child_bones(int64 arg_1, int64 arg_2) {
    uint64 value_1;
    int64 value_2, value_3, result;
    uint32 value_4;
    uint8 value_5;

    value_1 = AT(uint32, arg_1, 32);
    value_2 = arg_1 + 14684;
    value_3 = 0;
    memset((Vec256 *)(arg_1 + 14684), 0, value_1);
    result = AT(uint32, arg_1, 36);
    while (result != value_3) {
        value_4 = *(int16 *)(arg_2 + 2 * value_3);
        if ((uint32)value_1 > value_4) {
            value_5 = AT(uint8, value_2, value_4);
            if (value_5 <= 1u)
                AT(uint8, value_2, value_4) = value_5 + 1;
        }
        ++value_3;
    }
    return result;
}

// Tells whether a bone has exactly one child.
int64 has_single_child_bone(int64 arg_1, int64 arg_2, int arg_3) {
    uint32 value_1;
    int64 result;

    value_1 = *(int16 *)(arg_2 + 2LL * arg_3);
    result = 0;
    if (AT(uint32, arg_1, 32) > value_1)
        return *(uint8 *)(arg_1 + value_1 + 14684) == 1;
    return result;
}

// Combines the transforms along a chain of parent bones.
int64 compose_bone_chain_transform(Vec128 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int arg_5, int arg_6,
                                   double *pointer_2, double *pointer_3) {
    uint32 value_1, value_2, value_12;
    int128 wide_1;
    int64 value_3, value_4, value_5, value_6;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8;
    int value_7, value_11;
    int8 value_8;
    float dot_product_4d_2, dot_product_4d_3;
    int32 value_9;
    bool value_10;
    int16 *pointer_4;

    value_1 = 0;
    value_12 = 0;
    *(uint128 *)pointer_3 = block_2414b0;
    *((uint128 *)pointer_3 + 1) = 0u;
    wide_1 = *((uint128 *)pointer_3 + 1);
    *(uint128 *)pointer_2 = *(uint128 *)pointer_3;
    *((uint128 *)pointer_2 + 1) = wide_1;
    while (arg_5 != arg_6 && value_1 <= 0x5F) {
        value_2 = 0;
        if ((uint32)arg_5 >= pointer_1[2].m128_i32[1] || pointer_1[2].m128_i32[0] <= (uint32) * (int16 *)(arg_2 + 2LL * arg_5))
            return value_2;
        value_3 = 48LL * *(int16 *)(arg_2 + 2LL * arg_5);
        vector_2.m128_u64[0] = *(uint64 *)(arg_1 + value_3 + 16);
        vector_1 = AT(Vec128, arg_1, value_3);
        vector_2.m128_i32[2] = *(uint32 *)(arg_1 + value_3 + 24);
        vector_2.m128_i32[3] = 0;
        vector_5 = vector_2;
        if (arg_5 >= pointer_1[3].m128_i32[0]) {
        LABEL_10:
            value_5 = 0;
            do {
                value_6 = value_5 * 16 + 80;
                if (80LL * (pointer_1[917].m128_i32[1] & (uint32) ~(pointer_1[917].m128_i32[1] >> 31)) + 80 == value_5 * 16 + 80) {
                    vector_7 = *(Vec128 *)(arg_1 + 48LL * *(int16 *)(arg_2 + 2LL * arg_5));
                    goto LABEL_18;
                }
                value_7 = pointer_1[value_5 + 1178].m128_i16[4];
                value_5 += 5;
            } while (arg_5 != value_7);
            value_8 = pointer_1[1173].m128_i8[value_6 + 12];
            vector_7 = vector_1;
            if ((value_8 & 1) != 0)
                vector_7 = *(Vec128 *)((char *)pointer_1 + value_6 + 18704);
            if ((value_8 & 2) != 0)
                vector_2 = *(Vec128 *)((char *)pointer_1 + value_6 + 18736);
            goto LABEL_18;
        }
        value_4 = pointer_1[16].m128_i8[arg_5 + 4];
        if (value_4 <= 0) {
            if ((uint8)value_4)
                goto LABEL_10;
            vector_2 = pointer_1[151];
            vector_7 = *(Vec128 *)(arg_1 + 48LL * *(int16 *)(arg_2 + 2LL * arg_5));
        } else {
            vector_7 = pointer_1[8 * value_4 + 151];
            value_12 = 1;
        }
    LABEL_18:
        vector_6 = vector_2;
        dot_product_4d_2 =
            ((float (*)())dot_product_4d)(AS(Vec128, *(double *)vector_1.m128_u64), AS(Vec128, *(double *)vector_1.m128_u64));
        if (dot_product_4d_2 > 0.98000002 && dot_product_4d_2 < 1.02) {
            dot_product_4d_3 =
                ((float (*)())dot_product_4d)(AS(Vec128, *(double *)vector_7.m128_u64), AS(Vec128, *(double *)vector_7.m128_u64));
            if (dot_product_4d_3 > 0.98000002 && dot_product_4d_3 < 1.02 &&
                ((float (*)())dot_product_4d)(AS(Vec128, *(double *)vector_5.m128_u64), AS(Vec128, *(double *)vector_5.m128_u64)) < 16.0 &&
                ((float (*)())dot_product_4d)(AS(Vec128, *(double *)vector_6.m128_u64), AS(Vec128, *(double *)vector_6.m128_u64)) < 16.0) {
                vector_3.m128_u64[1] = vector_1.m128_u64[1];
                *(double *)vector_3.m128_u64 = AS(double, ((Vec128 (*)())normalize_vector4)(AS(Vec128, *(double *)vector_1.m128_u64)));
                vector_4 = vector_3;
                vector_3.m128_u64[1] = vector_7.m128_u64[1];
                *(double *)vector_3.m128_u64 = AS(double, ((Vec128 (*)())normalize_vector4)(AS(Vec128, *(double *)vector_7.m128_u64)));
                vector_8 = vector_3;
                *(double *)vector_3.m128_u64 =
                    AS(double,
                       ((Vec128 (*)())rotate_vector_by_quaternion)(AS(Vec128, *(double *)vector_3.m128_u64), AS(Vec128, pointer_2[2])));
                *((Vec128 *)pointer_2 + 1) = v_addps(vector_3, vector_6);
                vector_3.m128_u64[1] = vector_8.m128_u64[1];
                *(double *)vector_3.m128_u64 =
                    AS(double, ((double (*)())multiply_quaternions)(AS(Vec128, *(double *)vector_8.m128_u64), AS(Vec128, *pointer_2)));
                *(Vec128 *)pointer_2 = vector_3;
                vector_3.m128_u64[1] = vector_4.m128_u64[1];
                *(double *)vector_3.m128_u64 =
                    AS(double,
                       ((Vec128 (*)())rotate_vector_by_quaternion)(AS(Vec128, *(double *)vector_4.m128_u64), AS(Vec128, pointer_3[2])));
                *((Vec128 *)pointer_3 + 1) = v_addps(vector_3, vector_5);
                vector_3.m128_u64[1] = vector_4.m128_u64[1];
                *(double *)vector_3.m128_u64 =
                    AS(double, ((double (*)())multiply_quaternions)(AS(Vec128, *(double *)vector_4.m128_u64), AS(Vec128, *pointer_3)));
                *(Vec128 *)pointer_3 = vector_3;
                value_9 = pointer_1[3].m128_i32[0];
                value_10 = arg_5 < value_9;
                pointer_4 = (int16 *)(arg_4 + 2LL * (uint32)(arg_5 - value_9));
                if (value_10)
                    pointer_4 = (int16 *)(arg_3 + 80 * arg_5 + 70);
                value_11 = *pointer_4;
                if (value_11 >= -1) {
                    ++value_1;
                    value_10 = arg_5 <= value_11;
                    arg_5 = *pointer_4;
                    if (!value_10)
                        continue;
                }
            }
        }
        return value_2;
    }
    value_2 = 0;
    if (arg_5 == arg_6)
        return value_12;
    return value_2;
}

// Reads the bone arrays and counts of a skeleton and checks them.
int64 read_skeleton_layout(int64 *ped_skeleton, int64 arg_1) {
    int64 value_1, value_2, value_3;
    int value_4, is_valid, is_valid_2;
    uint32 value_5;

    value_1 = *ped_skeleton;
    *(uint64 *)arg_1 = *ped_skeleton;
    value_2 = ped_skeleton[1];
    AT(uint64, arg_1, 8) = value_2;
    value_3 = *((uint32 *)ped_skeleton + 118);
    AT(uint32, arg_1, 16) = value_3;
    value_4 = *((uint32 *)ped_skeleton + 117);
    AT(uint32, arg_1, 20) = value_4;
    is_valid = is_valid_pointer(value_1);
    value_5 = 0;
    if (is_valid) {
        is_valid_2 = is_valid_pointer(value_2);
        value_5 = 0;
        if (is_valid_2 != 0 && (uint32)(value_3 - 4096) >= 0xFFFFF001 && (uint32)(value_4 - 2049) >= 0xFFFFF800) {
            AT(uint64, arg_1, 24) = value_1 + 96 * value_3 + 48;
            return 1;
        }
    }
    return value_5;
}

// Transforms a point from one frame into another and returns it as a vector.
vec_f4 transform_point_between_entities(float *pointer_1, int64 arg_1, int arg_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2;
    uint32 buffer_1[6];

    *(uint64 *)buffer_1 = vector_1.m128_u64[0];
    buffer_1[2] = vector_1.m128_u32[2];
    transform_vector_between_frames(pointer_1, arg_1, buffer_1, arg_2, buffer_1);
    vector_2 = v_shufps((Vec128)buffer_1[0], (Vec128) * (uint64 *)&buffer_1[1], 76);
    return AS(vec_f4, v_shufps(vector_2, vector_2, 120));
}

// Writes the saved bone values back where the menu's values still stand.
int64 restore_original_bone_values(int64 arg_1, int64 *ped_skeleton) {
    int64 value_1, value_3, value_4, value_6, i, value_7, value_8, j, value_10, value_11, value_13;
    uint32 value_2;
    int value_5;
    char value_9, value_14;
    uint64 value_12;
    uint8 *pointer_1;
    uint64 *pointer_2;
    char *text;
    uint128 *pointer_3;
    uint128 *pointer_4;
    uint64 *pointer_5;

    value_1 = AT(uint64, arg_1, 8);
    AT(uint64, arg_1, 8) = 0;
    value_2 = 0;
    if (value_1) {
        if ((uint32)is_valid_pointer(ped_skeleton)) {
            if (*(int64 **)arg_1 == ped_skeleton) {
                value_3 = *ped_skeleton;
                if (value_1 == *ped_skeleton) {
                    value_4 = ped_skeleton[3];
                    if (AT(uint64, arg_1, 16) == value_4) {
                        value_5 = *((uint32 *)ped_skeleton + 118);
                        if (value_5 == AT(uint32, arg_1, 32) && *((uint32 *)ped_skeleton + 117) == AT(uint32, arg_1, 36) &&
                            AT(uint32, arg_1, 48) == AT(uint16, value_4, 108) && AT(uint64, value_4, 40) == AT(uint64, arg_1, 24)) {
                            value_11 = *ped_skeleton;
                            value_6 = value_3 + (uint32)(96 * value_5) + 48;
                            value_13 = value_6;
                            if (AT(uint32, arg_1, 14676)) {
                                count_child_bones(arg_1, value_6);
                                value_6 = value_13;
                            }
                            pointer_1 = (uint8 *)(arg_1 + 18861);
                            value_2 = 0;
                            for (i = 0; i < AT(int, arg_1, 14676); ++i) {
                                value_7 = *(int16 *)(value_6 + 2LL * *(int16 *)(pointer_1 - 5));
                                if ((uint16)value_7 == *(uint16 *)(pointer_1 - 3) && *(uint8 *)(arg_1 + value_7 + 14684) == 1) {
                                    value_8 = (uint8)*pointer_1;
                                    if (!*pointer_1 || *((uint32 *)ped_skeleton + 5) > (uint32)value_8 &&
                                                           ped_skeleton[value_8 + 3] == *(uint64 *)(pointer_1 - 13)) {
                                        pointer_2 = (uint64 *)(value_11 + 48 * value_7);
                                        value_9 = *(pointer_1 - 1);
                                        if ((value_9 & 1) != 0) {
                                            value_14 = *(pointer_1 - 1);
                                            pointer_4 = pointer_2;
                                            if (!(uint32)memcmp(pointer_2, pointer_1 - 61, 0x10u)) {
                                                value_6 = value_13;
                                                ++value_2;
                                                pointer_2 = pointer_4;
                                                *pointer_4 = *(uint128 *)(pointer_1 - 77);
                                                value_9 = *(pointer_1 - 1);
                                            } else {
                                                value_6 = value_13;
                                                pointer_2 = pointer_4;
                                                value_9 = value_14;
                                            }
                                        }
                                        if ((value_9 & 2) != 0) {
                                            pointer_5 = pointer_2 + 2;
                                            if (!(uint32)memcmp(pointer_2 + 2, pointer_1 - 29, 0xCu)) {
                                                ++value_2;
                                                *((uint32 *)pointer_5 + 2) = *(uint32 *)(pointer_1 - 37);
                                                *pointer_5 = *(uint64 *)(pointer_1 - 45);
                                            }
                                            value_6 = value_13;
                                        }
                                    }
                                }
                                pointer_1 += 80;
                            }
                            AT(uint32, arg_1, 14676) = 0;
                            text = (char *)(arg_1 + 2416);
                            for (j = 0; j < AT(int, arg_1, 52); ++j) {
                                value_10 = *((int16 *)text - 45);
                                if (value_10 >= 0 && (uint16)value_10 == *(uint16 *)(value_6 + 2LL * *((int16 *)text - 48))) {
                                    value_12 = 4LL * (j != 0) + 12;
                                    pointer_3 = (uint128 *)(48 * value_10 + value_11 + 16 * (uint32)(j == 0));
                                    if (!(uint32)memcmp(pointer_3, (uint64 *)text - 2, value_12) &&
                                        (uint32)memcmp(pointer_3, text, value_12)) {
                                        memcpy(pointer_3, text, value_12);
                                        ++value_2;
                                    }
                                    value_6 = value_13;
                                }
                                text += 128;
                            }
                        }
                    }
                }
            }
        }
    }
    return value_2;
}

// Builds and caches the table from bone tags to a skeleton's bone indices. Careful: this C does not know where
// the original gets ymm0 from; the ELF uses the exact code.
int64 build_skeleton_bone_map(int64 arg_1, int64 ped_skeleton) {
    Vec256 vector_1, vector_2;
    int64 value_1, value_2, value_3, value_5, value_6;
    uint32 value_4;
    int value_7;
    uint16 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    value_1 = AT(uint64, ped_skeleton, 24);
    LOW32(value_2) = 0;
    if ((uint32)is_valid_pointer(value_1))
        value_3 = AT(uint64, value_1, 40);
    else
        value_3 = 0;
    if ((uint32)is_valid_pointer(value_3)) {
        value_4 = AT(uint16, value_1, 108);
        if ((uint16)(value_4 - 2049) >= 0xF800u && AT(uint32, ped_skeleton, 468) >= value_4) {
            if (*(uint64 *)arg_1 != value_3 || AT(uint32, arg_1, 8) != value_4) {
                vector_2 = v256_pcmpeqd(vector_1, vector_1);
                value_5 = 0;
                AT(Vec256, arg_1, 130) = vector_2;
                AT(Vec256, arg_1, 108) = vector_2;
                AT(Vec256, arg_1, 76) = vector_2;
                AT(Vec256, arg_1, 44) = vector_2;
                AT(Vec256, arg_1, 12) = vector_2;
                while (value_5 != value_4) {
                    pointer_1 = (uint16 *)(arg_1 + 12);
                    value_6 = 0;
                    value_7 = *(uint32 *)(value_3 + 80 * value_5 + 28);
                    while (value_6 != 600) {
                        if (value_7 == *(uint32 *)((char *)&data_265c90 + value_6))
                            *pointer_1 = value_5;
                        value_6 += 8;
                        ++pointer_1;
                    }
                    ++value_5;
                }
                *(uint64 *)arg_1 = value_3;
                AT(uint32, arg_1, 8) = value_4;
            }
            if (!AT(uint16, arg_1, 12))
                return AT(uint16, arg_1, 14) > 0;
        }
    }
    return (uint32)value_2;
}

// Adapts the current pose to a ped's skeleton and applies it.
char fit_pose_to_skeleton(int64 arg_1, int64 *ped_skeleton) {
    int64 value_1, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_11, value_12, value_15, value_17, value_18,
        value_19;
    int64 value_20, value_21;
    uint32 value_2, value_13;
    int skeleton_bone_map, value_14, value_22, value_23, value_24;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    int16 value_10;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5;
    float amount_1;
    double normalize_vector4_2, dot_product_4d_2;
    uint64 value_16;
    int128 *pointer_1;
    Vec128 *pointer_2;
    uint8 buffer_1[16];
    uint8 buffer_2[16];
    int64 *pointer_3;

    value_1 = *ped_skeleton;
    value_2 = *((uint32 *)ped_skeleton + 118);
    value_3 = arg_1;
    LOW8(skeleton_bone_map) = (uint32)is_valid_pointer(*ped_skeleton) == 0;
    if (!((uint8)skeleton_bone_map | (value_2 - 4096 < 0xFFFFF001))) {
        skeleton_bone_map = build_skeleton_bone_map(arg_1 + 40, ped_skeleton);
        if (skeleton_bone_map) {
            value_4 = ped_skeleton[1];
            value_21 = value_1;
            pointer_3 = ped_skeleton;
            value_20 = value_2;
            value_18 = value_1 + 96LL * value_2 + 48;
            compute_pose_root_transform(arg_1 + 4240, value_4, buffer_1, buffer_2);
            LOW32(wide_1) = 0x7FFFFFFF;
            DWORD1(wide_1) = 0x7FFFFFFF;
            DWORD2(wide_1) = 0x7FFFFFFF;
            HIGH32(wide_1) = 0x7FFFFFFF;
            value_6 = 0;
            value_7 = 4576;
            value_8 = 5776;
            value_24 = 0;
            value_22 = 0;
            value_23 = 0;
            value_19 = arg_1;
            wide_6 = wide_1;
            while (value_6 != 75) {
                value_9 = *(int16 *)(value_3 + 2 * value_6 + 52);
                if (value_9 >= 0) {
                    if (*(uint8 *)(value_3 + value_6 + 4496)) {
                        value_10 = *(uint16 *)(value_18 + 2 * value_9);
                        LOW8(value_5) = value_10 >= 0 && (uint32)value_20 > value_10;
                        if ((uint8)value_5 == 1) {
                            pointer_1 = (int128 *)(value_3 + value_7);
                            pointer_2 = (Vec128 *)(value_3 + value_8);
                            value_11 = value_21;
                            if (!value_6)
                                pointer_1 = (int128 *)buffer_1;
                            value_4 = (int64)buffer_2;
                            if (!value_6)
                                pointer_2 = (Vec128 *)buffer_2;
                            value_12 = 48LL * (uint32)value_10;
                            vector_1 = *pointer_2;
                            wide_2 = AT(uint128, value_21, value_12);
                            wide_5 = *pointer_1;
                            vector_5 = vector_1;
                            vector_1.m128_u64[0] = *(uint64 *)(value_21 + value_12 + 16);
                            vector_1.m128_i32[2] = *(uint32 *)(value_21 + value_12 + 24);
                            vector_1.m128_i32[3] = 0;
                            vector_4 = vector_1;
                            vector_1.m128_u64[1] = *((uint64 *)&wide_5 + 1);
                            *(double *)vector_1.m128_u64 = dot_product_4d(AS(vec_f4, *(double *)&wide_5), AS(vec_f4, *(double *)&wide_2));
                            vector_2 = (Vec128)(*(uint128 *)&vector_1 & wide_6);
                            wide_3 = 0x3F800000u;
                            LOW32(wide_3) = sqrtf((float)(1.0 - vector_2.m128_f32[0]) * 8.0);
                            wide_4 = *(uint128 *)&PUT_DOWN(v_cmpltss(vector_2, (Vec128)0x3F800000u)) & wide_3;
                            if (*(float *)&wide_4 > 0.0020000001) {
                                amount_1 = *(float *)&wide_4 * 5729.6001;
                                value_13 = value_23;
                                value_14 = value_22;
                                AT(uint128, value_11, value_12) = wide_5;
                                value_15 = (int64)amount_1;
                                if (value_13 > (uint32)(int64)amount_1)
                                    LOW32(value_15) = value_13;
                                if (value_13 < (uint32)(int64)amount_1)
                                    value_14 = value_6;
                                ++value_24;
                                value_23 = value_15;
                                value_22 = value_14;
                            }
                            vector_3 = vector_5;
                            value_3 = value_19;
                            if (!data_265c90[8 * value_6 + 5]) {
                                vector_3 = vector_4;
                                if ((uint32)value_20 >= AT(uint32, value_19, 48)) {
                                    value_4 = (uint32)value_6;
                                    get_bone_byte_offset(value_19, value_6);
                                }
                            }
                            vector_5 = vector_3;
                            *(uint64 *)&normalize_vector4_2 = v_subps(vector_3, vector_4).m128_u64[0];
                            dot_product_4d_2 = dot_product_4d(AS(vec_f4, normalize_vector4_2), AS(vec_f4, normalize_vector4_2));
                            if (*(float *)&dot_product_4d_2 > 0.000001) {
                                value_16 = vector_5.m128_u64[0];
                                value_17 = value_21;
                                ++value_24;
                                *(uint32 *)(value_21 + value_12 + 24) = vector_5.m128_i32[2];
                                *(uint64 *)(value_17 + value_12 + 16) = value_16;
                            }
                        }
                    }
                }
                ++value_6;
                value_7 += 16;
                value_8 += 16;
            }
            if (value_24) {
                game_1CFF300(pointer_3, value_4, value_5);
                ++animations_int_2ceda0;
            }
            animations_int_2ceda4 = value_23;
            LOW8(skeleton_bone_map) = value_22;
            animations_int_2ceda8 = value_22;
        }
    }
    return skeleton_bone_map;
}

// Reads a ped's position, rotation and tracked bones into a pose record.
int64 capture_ped_bone_pose(Vec128 *pointer_1, int64 arg_1, int64 ped_skeleton, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    uint32 value_1, value_5;
    double dot_product_4d_2, dot_product_4d_3, dot_product_4d_4, dot_product_4d_5, normalize_vector4_2;
    int64 value_2, value_4, value_6, value_7, value_8;
    int32 value_3;
    Vec128 vector_2, vector_3, vector_4;
    int128 wide_1;
    double *pointer_2;
    Vec128 *pointer_3;
    Vec128 *pointer_4;

    pointer_2 = *(double **)(ped_skeleton + 8);
    value_8 = AT(uint32, ped_skeleton, 472);
    value_7 = *(uint64 *)ped_skeleton;
    value_1 = 0;
    if ((uint32)is_valid_pointer(*(uint64 *)ped_skeleton)) {
        if ((uint32)is_valid_pointer(pointer_2)) {
            if ((uint32)(value_8 - 4096) >= 0xFFFFF001) {
                if ((uint32)build_skeleton_bone_map(arg_1, ped_skeleton)) {
                    pointer_1->m128_i32[3] = 0;
                    *(double *)vector_1.m128_u64 = get_entity_position(pointer_2);
                    pointer_1[1] = vector_1;
                    get_entity_rotation_quaternion(pointer_2);
                    pointer_1[2] = vector_1;
                    normalize_vector4_2 = *(double *)vector_1.m128_u64;
                    pointer_1->m128_i32[2] = 0;
                    dot_product_4d_2 = dot_product_4d(AS(vec_f4, *(double *)vector_1.m128_u64), AS(vec_f4, *(double *)vector_1.m128_u64));
                    if (*(float *)&dot_product_4d_2 < 800000000.0) {
                        dot_product_4d_3 = dot_product_4d(AS(vec_f4, normalize_vector4_2), AS(vec_f4, normalize_vector4_2));
                        if (*(float *)&dot_product_4d_3 > 0.89999998) {
                            pointer_3 = pointer_1;
                            value_2 = 0;
                            pointer_4 = pointer_1 + 21;
                            value_3 = 0;
                            while (value_2 != 75) {
                                value_4 = *(int16 *)(arg_1 + 2 * value_2 + 12);
                                value_5 = -1;
                                if (value_4 >= 0)
                                    value_5 = *(int16 *)(value_7 + 96 * value_8 + 48 + 2 * value_4);
                                pointer_3[16].m128_i8[value_2] = 0;
                                if ((value_5 & 0x80000000) == 0 && value_5 < (uint32)value_8) {
                                    value_6 = 48LL * value_5;
                                    vector_2.m128_u64[0] = *(uint64 *)(value_7 + value_6 + 16);
                                    vector_2.m128_i32[2] = *(uint32 *)(value_7 + value_6 + 24);
                                    vector_2.m128_i32[3] = 0;
                                    wide_1 = AT(uint128, value_7, value_6);
                                    vector_4 = vector_2;
                                    dot_product_4d_4 = dot_product_4d(AS(vec_f4, *(double *)&wide_1), AS(vec_f4, *(double *)&wide_1));
                                    value_1 = 0;
                                    if (*(float *)&dot_product_4d_4 <= 0.5)
                                        return value_1;
                                    if (*(float *)&dot_product_4d_4 >= 1.5)
                                        return value_1;
                                    dot_product_4d_5 =
                                        dot_product_4d(AS(vec_f4, *(double *)vector_4.m128_u64), AS(vec_f4, *(double *)vector_4.m128_u64));
                                    if (*(float *)&dot_product_4d_5 >= 16.0)
                                        return value_1;
                                    vector_3.m128_u64[1] = *((uint64 *)&wide_1 + 1);
                                    *(double *)vector_3.m128_u64 = AS(double, normalize_vector4(AS(vec_f4, *(double *)&wide_1)));
                                    pointer_3 = pointer_1;
                                    ++value_3;
                                    *pointer_4 = vector_3;
                                    pointer_4[75] = vector_4;
                                    pointer_1[16].m128_i8[value_2] = 1;
                                    pointer_1->m128_i32[3] = value_3;
                                }
                                ++value_2;
                                ++pointer_4;
                            }
                            return pointer_3[16].m128_i8[0] && pointer_3[16].m128_i8[1] != 0;
                        }
                    }
                }
            }
        }
    }
    return value_1;
}

// Works out the root rotation and position of a pose on a ped.
void compute_pose_root_transform(int64 arg_1, double *pointer_1, Vec128 *pointer_2, Vec128 *pointer_3) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11;
    int value_1;
    double multiply_quaternions_2, amount_1;

    *pointer_2 = AT(Vec128, arg_1, 336);
    vector_1 = AT(Vec128, arg_1, 1536);
    *pointer_3 = vector_1;
    if ((uint32)is_valid_pointer(pointer_1)) {
        *(double *)vector_1.m128_u64 = AS(double, ((vec_f4 (*)())predict_position_by_velocity)(arg_1));
        vector_10 = vector_1;
        *(double *)vector_1.m128_u64 = ((double (*)())get_entity_position)(pointer_1);
        vector_2 = v_subps(vector_10, vector_1);
    } else {
        vector_2 = (Vec128)0x41100000u;
    }
    value_1 = AT(uint32, arg_1, 8);
    vector_11 = vector_2;
    if ((value_1 & 1) != 0) {
        vector_3 = AT(Vec128, arg_1, 80);
        *(double *)vector_3.m128_u64 =
            AS(double, ((double (*)())multiply_quaternions)(AS(vec_f4, *(double *)vector_3.m128_u64), AS(vec_f4, AT(double, arg_1, 336))));
        *pointer_2 = AS(Vec128, ((vec_f4 (*)())normalize_vector4)(AS(vec_f4, vector_3)));
        vector_8 = AT(Vec128, arg_1, 64);
        vector_4 = AT(Vec128, arg_1, 80);
        *(double *)vector_4.m128_u64 = AS(double, ((vec_f4 (*)())rotate_vector_by_quaternion)(AS(vec_f4, *(double *)vector_4.m128_u64),
                                                                                              AS(vec_f4, AT(double, arg_1, 1536))));
        *pointer_3 = v_addps(vector_4, vector_8);
        value_1 = AT(uint32, arg_1, 8);
    }
    if ((value_1 & 1) == 0) {
        vector_5 = vector_11;
        vector_5.m128_f32[0] =
            ((float (*)())dot_product_4d)(AS(vec_f4, *(double *)vector_11.m128_u64), AS(vec_f4, *(double *)vector_11.m128_u64));
        if (vector_5.m128_f32[0] < 9.0) {
            ((int64 (*)())get_entity_rotation_quaternion)(pointer_1);
            vector_9 = v_mulps(vector_5, (Vec128)block_240d20);
            multiply_quaternions_2 =
                AS(double, ((double (*)())multiply_quaternions)(AS(vec_f4, AT(double, arg_1, 32)), AS(vec_f4, AT(double, arg_1, 336))));
            vector_6.m128_u64[1] = vector_9.m128_u64[1];
            *(double *)vector_6.m128_u64 = AS(
                double, ((double (*)())multiply_quaternions)(AS(vec_f4, *(double *)vector_9.m128_u64), AS(vec_f4, multiply_quaternions_2)));
            *pointer_2 = AS(Vec128, normalize_vector4(AS(vec_f4, vector_6)));
            vector_7 = AT(Vec128, arg_1, 32);
            *(double *)vector_7.m128_u64 =
                AS(double, rotate_vector_by_quaternion(AS(vec_f4, *(double *)vector_7.m128_u64), AS(vec_f4, AT(double, arg_1, 1536))));
            *(uint64 *)&amount_1 = v_addps(vector_7, vector_11).m128_u64[0];
            vector_7.m128_u64[1] = vector_9.m128_u64[1];
            *(double *)vector_7.m128_u64 =
                AS(double, rotate_vector_by_quaternion(AS(vec_f4, *(double *)vector_9.m128_u64), AS(vec_f4, amount_1)));
            *pointer_3 = vector_7;
        }
    }
}

// Returns the byte offset of a mapped bone.
int64 get_bone_byte_offset(int64 arg_1, int arg_2) {
    return 80LL * *(int16 *)(arg_1 + 2LL * arg_2 + 52);
}

// Sets which ped is flipped and by what angle.
int64 set_flip_pose_target(uint8 *pointer_1, vec_f4 vector_1_in, float amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int128 wide_1;
    Vec128 vector_2, vector_3, vector_4;
    float amount_2;
    int64 result;

    if (!pointer_1 && flip_pose_data) {
        write_log_line("flip pose: %u body frames, %u cloth frames turned, %u about the hips", flip_frame_counts, HIGH32(flip_frame_counts),
                       flip_hip_frame_count);
        flip_hip_frame_count = 0;
        flip_frame_counts = 0;
    }
    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    amount_2 = maxf(AS_FLOAT(vector_1.m128_i32[0] ^ 0x80000000), vector_1.m128_f32[0]);
    vector_3 = (Vec128)(*(uint128 *)&vector_1 ^ wide_1);
    vector_2 = vector_3;
    vector_3.m128_f32[0] = cos_approx(amount_2 + -1.5707963);
    vector_4 = vector_3;
    vector_3.m128_f32[0] = cos_approx(amount_2);
    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    flip_pose_weight = LOW32(amount_1);
    int_2ce064 = menu_frame_counter;
    flip_rotation_values =
        ((uint64)vector_3.m128_u32[0] << 32) |
        v_blendvps(vector_4, (Vec128)(*(uint128 *)&vector_4 ^ wide_1), v_cmpltss(vector_1, (Vec128)vector_2.m128_u32[0])).m128_u32[0];
    result = get_ped_skeleton(pointer_1);
    flip_pose_data[0] = result;
    return result;
}

// ============================================================================
//  Cloth Vertices
// ============================================================================

// Hook body that rewrites cloth and skeleton transforms for the menu's pose changes.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/menu/animations.s.
int64 apply_pose_to_cloth_and_skeleton(uint64 arg_1, uint64 arg_2, uint64 arg_3, uint32 arg_4) {
    uint32 value_1, value_17, value_23, value_28, value_29, value_34, value_52, highest_vertex_index, value_68, value_81, value_82,
        value_83, value_84, value_85;
    uint32 value_86, track_posed_cloth_object_2, value_95, value_96, value_105, value_109, value_110, value_122;
    uint64 value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_26,
        fill_missing_vector_parts_2;
    uint64 value_44, value_48, i, value_54, value_55, k, value_61, j, value_64, value_71, value_73, value_74, value_92,
        highest_vertex_index_3;
    uint64 value_99, value_104, value_113, value_115;
    int is_valid, is_valid_2, is_valid_3, value_14, lock_spinlock, value_41, value_42, value_53, current_body_pose_apply_count,
        current_cloth_pose_apply_count, value_80, value_93, value_103, value_107;
    int to_drawable_mesh_2, value_114, value_116, value_117, value_119;
    int64 value_15, value_16, value_18, value_19, value_20, value_21, value_22, value_24, value_25, value_27, value_30, value_31, value_32,
        value_33;
    int64 value_36, current_loaded_emotes_data, value_37, value_38, value_40, value_45, value_46, value_47, value_49, value_50, value_57,
        value_58, value_62, value_63;
    int64 value_65, value_66, value_67, value_69, value_70, value_75, value_76, value_78, value_79, value_87, value_88, value_89, value_90,
        value_91;
    int64 value_94, highest_vertex_index_2, value_97, value_98, value_101, value_102, value_106, value_111, value_112, value_118, value_121,
        value_123, value_124, value_125;
    int32 value_35, value_39, value_72, to_drawable_mesh, value_100;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11,
        current_body_pose_blend_weights, vector_12, vector_13;
    Vec128 vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24,
        vector_25, vector_34, vector_35;
    Vec128 vector_36, vector_37, vector_38, vector_41, vector_42, vector_43, vector_44, vector_45, vector_46, vector_47, vector_48,
        vector_49, vector_50, vector_51;
    Vec128 fill_missing_vector_parts_3;
    int16 value_43, value_51, value_60;
    int128 multiply_quaternions_2, wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, rotate_vector_2, wide_9, wide_10,
        wide_11, wide_12;
    int128 wide_13, wide_14, wide_15, wide_16, wide_17, rotate_vector_3, wide_18;
    double multiply_quaternions_3, amount_1, dot_product_4d_2, multiply_quaternions_4, normalize_vector4_2, dot_product_4d_3,
        dot_product_4d_4, rotate_vector, amount_2, amount_3, normalize_vector4_3;
    int64 value_56;
    bool value_59, value_77, value_108;
    float amount_4, amount_5, amount_6;
    char value_120;
    Vec256 vector_26, vector_27, vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_39, vector_40;
    Vec256 *pointer_1;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;
    int128 *pointer_6;
    uint128 *pointer_7;
    uint128 *pointer_8;
    uint32 *pointer_9;
    uint32 *pointer_10;
    uint32 *pointer_11;
    int *pointer_12;
    uint128 *pointer_13;
    Vec256 *pointer_14;
    Vec128 *pointer_15;
    double buffer_1[2];
    Vec256 *pointer_16;

    // Never set in the original either: leftovers of the registers.
    value_46 = 0;
    if (arg_4 > 2)
        return 0;
    value_2 = arg_4;
    value_3 = arg_2;
    value_4 = arg_1;
    is_valid = is_valid_pointer(arg_1);
    if ((uint32)value_2 == 2) {
        if (!is_valid)
            return 0;
        is_valid_2 = is_valid_pointer(arg_2);
        if ((arg_2 & 0xF) != 0)
            return 0;
        if (!is_valid_2)
            return 0;
        is_valid_3 = is_valid_pointer(arg_3);
        value_5 = 0;
        if (!is_valid_3)
            return 0;
        value_6 = arg_1;
        value_7 = 0;
    } else {
        if (!is_valid)
            return 0;
        value_3 = AT(uint64, arg_1, 40);
        value_15 = *(uint64 *)(arg_1 + 8LL * ((uint32)value_2 == 0) + 48);
        if ((uint32)is_valid_pointer(value_3) == 0 || (value_3 & 0xF) != 0 || !(uint32)is_valid_pointer(value_15))
            return 0;
        value_16 = (uint32)value_2 ? value_15 + 8 : AT(uint64, arg_1, 48);
        value_18 = AT(uint64, value_15, 136);
        value_19 = AT(uint64, value_15, 152);
        fill_missing_vector_parts_3.m128_u64[0] = value_16;
        if (!(uint32)is_valid_pointer(value_16) || !(uint32)is_valid_pointer(value_19) || !(uint32)is_valid_pointer(value_18))
            return 0;
        value_20 = *(uint8 *)(value_19 + (*(uint64 *)GAME_EA7D9F0) + 192);
        if (value_20 == 255)
            value_21 = 0;
        else
            value_21 = *(uint64 *)(value_19 + 8 * value_20 + 16);
        vector_50.m128_u64[0] = value_18;
        value_1 = 0;
        if ((uint32)is_valid_pointer(value_21))
            value_30 = AT(uint64, value_21, 96);
        else
            value_30 = 0;
        if (!(uint32)is_valid_pointer(value_30))
            return value_1;
        value_31 = AT(uint64, value_30, 440);
        vector_49.m128_u64[0] = value_30;
        value_32 = *(uint64 *)(fill_missing_vector_parts_3.m128_u64[0] + 40);
        vector_51.m128_u64[0] = *(uint64 *)vector_50.m128_u64[0];
        if (vector_51.m128_u64[0] != hash_two_values(value_32, value_31))
            return value_1;
        arg_3 = vector_50.m128_u64[0] + 32;
        if ((uint32)value_2) {
            value_7 = 0;
            value_5 = *(uint16 *)(fill_missing_vector_parts_3.m128_u64[0] + 52);
        } else {
            value_7 = AT(uint64, value_4, 64);
            value_5 = *(uint32 *)(fill_missing_vector_parts_3.m128_u64[0] + 52);
        }
        value_6 = vector_49.m128_u64[0];
    }
    if (remote_pose_apply_callback) {
        if ((uint32)value_2 == 2)
            value_4 = 0;
        value_8 = value_6;
        value_9 = value_3;
        fill_missing_vector_parts_3.m128_u64[0] = value_3;
        value_10 = value_6;
        value_11 = value_7;
        value_12 = value_4;
        value_13 = value_5;
        value_14 = remote_pose_apply_callback(value_12, value_8, value_9, arg_3);
        value_7 = value_11;
        value_6 = value_10;
        value_3 = fill_missing_vector_parts_3.m128_u64[0];
        value_5 = value_13;
        if (value_14)
            return value_14 == 2;
    }
    if (dive_pose_skeleton == value_6) {
        if ((uint32)value_2 == 1)
            return 0;
        value_17 = value_5;
        if (!(uint32)try_lock_spinlock(&int_2cdb5c))
            return 0;
        apply_pose_to_skeleton_cloth(value_6, value_3, arg_3, value_17, value_2 == 0);
    LABEL_24:
        int_2cdb5c = 0;
        return 0;
    }
    if (flip_pose_data[0] == value_6) {
        if ((uint32)value_2 != 1) {
            vector_51.m128_u64[0] = value_5;
            if ((uint32)try_lock_spinlock(&animations_int_2ce068)) {
                value_22 = AT(uint64, value_6, 24);
                vector_50.m128_u64[0] = arg_3;
                fill_missing_vector_parts_3.m128_i8[0] = (uint32)value_2 == 0;
                if ((uint32)is_valid_pointer(value_22)) {
                    value_23 = AT(uint32, value_6, 468);
                    if (AT(uint64, value_22, 40)) {
                        value_24 = AT(uint64, value_22, 40);
                        LOW32(value_125) = AT(uint16, value_22, 108);
                    } else {
                        value_24 = 0;
                        LOW32(value_125) = 0;
                    }
                } else {
                    value_23 = AT(uint32, value_6, 468);
                    value_24 = 0;
                    LOW32(value_125) = 0;
                }
                vector_48.m128_u64[0] = value_24;
                memset(&vector_33, 0, sizeof(vector_33));
                memset(&vector_32, 0, sizeof(vector_32));
                memset(&vector_31, 0, sizeof(vector_31));
                memset(&vector_30, 0, sizeof(vector_30));
                memset(&vector_29, 0, sizeof(vector_29));
                memset(&vector_28, 0, sizeof(vector_28));
                memset(&vector_27, 0, sizeof(vector_27));
                memset(&vector_26, 0, sizeof(vector_26));
                if ((uint32)is_valid_pointer(value_24) && (uint32)value_125 && value_23 <= 0xFFF && (uint32)value_125 <= value_23 &&
                    (uint32)value_125 <= 0x800 &&
                    (!vector_51.m128_i32[0] ||
                     4 * (uint32)find_highest_vertex_index(vector_50.m128_i64[0], value_23) <= vector_51.m128_i32[0])) {
                    vector_1.m128_i32[0] = flip_rotation_values;
                    if ((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) >= 0.000001) {
                        vector_49.m128_u64[0] = value_6;
                        *(uint64 *)vector_39.m256_f32 = value_3;
                        vector_1.m128_i32[3] = HIGH32(flip_rotation_values);
                        vector_1.m128_i32[1] = 0;
                        vector_1.m128_i32[2] = 0;
                        *(uint64 *)&vector_39.m256_f32[2] = vector_50.m128_u64[0];
                        LOW32(vector_39.m256_f32[4]) = value_23;
                        LOW32(vector_39.m256_f32[5]) = fill_missing_vector_parts_3.m128_u8[0];
                        *(uint64 *)&vector_39.m256_f32[6] = 0;
                        vector_51 = vector_1;
                        *(Vec128 *)vector_40.m256_f32 = vector_1;
                        LOW32(pointer_16) = fill_missing_vector_parts_3.m128_u8[0];
                        vector_42 = 0u;
                        *(double *)&fill_missing_vector_parts_2 = fill_missing_vector_parts(
                            value_3 + 4LL * (*(uint16 *)(vector_50.m128_u64[0] + 2) & 0x7FFF), vector_48.m128_u64[0]);
                        normalize_vector4();
                        value_43 = *(uint16 *)vector_50.m128_u64[0];
                        fill_missing_vector_parts_3 = (Vec128)fill_missing_vector_parts_2;
                        value_44 = value_3 + 4LL * (value_43 & 0x7FFF);
                        value_45 = vector_48.m128_u64[0];
                        vector_50 = (Vec128)AS_UINT64(fill_missing_vector_parts(value_44, vector_48.m128_u64[0] + 16));
                        *((uint64 *)&multiply_quaternions_2 + 1) = fill_missing_vector_parts_3.m128_u64[1];
                        multiply_quaternions_3 =
                            multiply_quaternions(*(double *)fill_missing_vector_parts_3.m128_u64, *(double *)vector_51.m128_u64);
                        *(double *)&multiply_quaternions_2 = multiply_quaternions(
                            multiply_quaternions_3, *(double *)v_mulps(fill_missing_vector_parts_3, (Vec128)block_240d20).m128_u64);
                        *(uint128 *)&vector_40.m256_f32[4] = multiply_quaternions_2;
                        vector_47.m128_u64[0] = value_2;
                        vector_41 = v_blendps((Vec128)0, vector_50, 7);
                        if (value_43 >= 0 && (uint32)is_vertex_used_once(&vector_39, (uint16)value_43, value_46)) {
                            vector_2 = vector_50;
                            vector_2.m128_i32[3] = 0x40000000;
                            vector_50 = vector_2;
                            if (!(uint32)was_quaternion_written_recently()) {
                                vector_3.m128_i32[0] = flip_pose_weight;
                                vector_3.m128_i32[1] = flip_pose_weight;
                                vector_3.m128_i32[2] = flip_pose_weight;
                                vector_3.m128_i32[3] = flip_pose_weight;
                                vector_4.m128_u64[1] = vector_51.m128_u64[1];
                                *(double *)vector_4.m128_u64 = rotate_vector_by_quaternion(
                                    *(double *)vector_51.m128_u64,
                                    *(double *)v_fmadd132ps(vector_3, (Vec128)animations_block_241eb0, (Vec128)block_2413b0).m128_u64);
                                *(uint64 *)&amount_1 = v_subps((Vec128)animations_block_241eb0, vector_4).m128_u64[0];
                                vector_4.m128_u64[1] = fill_missing_vector_parts_3.m128_u64[1];
                                *(double *)vector_4.m128_u64 =
                                    rotate_vector_by_quaternion(*(double *)fill_missing_vector_parts_3.m128_u64, amount_1);
                                vector_42 = vector_4;
                                vector_5 = v_addps(vector_4, vector_50);
                                vector_6 = vector_5;
                                vector_6.m128_i32[3] = 0x40000000;
                                *(uint64 *)value_44 = vector_5.m128_u64[0];
                                AT(uint32, value_44, 8) = vector_5.m128_i32[2];
                                value_47 = 2 * (cloth_save_ring_index++ & 0x7Fu);
                                *(Vec128 *)&flip_pose_data[value_47 + 6] = vector_6;
                            }
                        } else {
                            flip_hip_frame_count += (uint32)pointer_16 ^ 1;
                        }
                        vector_51.m128_u64[0] = (uint32)value_125;
                        for (i = 1; i < vector_51.m128_u64[0]; ++i) {
                            value_53 = *(int16 *)(value_45 + 80 * i + 70);
                            value_54 = value_45 + 80 * i;
                            pointer_2 = (uint32 *)&animations_data_265a44;
                            value_55 = 0;
                            fill_missing_vector_parts_3.m128_i32[0] = 1 << i;
                            vector_50.m128_u64[0] = i >> 5;
                            while (value_55 != 19) {
                                if (AT(uint32, value_54, 28) == *(pointer_2 - 1) && ((uint16)value_53 == 0 || value_55 >= 2)) {
                                    pointer_3 = 0;
                                    LOW32(vector_26.m256_f32[vector_50.m128_u64[0]]) |= fill_missing_vector_parts_3.m128_i32[0];
                                    if (value_55 >= 2)
                                        pointer_3 = pointer_2;
                                    flip_cloth_vertex_pair(&vector_39, i, (int128 *)value_54, value_53, pointer_3);
                                }
                                ++value_55;
                                pointer_2 += 4;
                            }
                            value_45 = vector_48.m128_u64[0];
                        }
                        value_56 = vector_47.m128_i32[0] == 0;
                        apply_pose_to_cloth_pieces(&vector_39, vector_49.m128_i64[0], value_45, value_125, &vector_26);
                        atomic_increment((volatile int32 *)&flip_pose_data[4] + value_56);
                    }
                }
                animations_int_2ce068 = 0;
            }
        }
        return 0;
    }
    if (dive_pose_state[0] == value_6) {
        if ((uint32)value_2 == 1)
            return 0;
        vector_51.m128_u64[0] = value_5;
        if (!(uint32)try_lock_spinlock(&int_2cdb5c))
            return 0;
        value_25 = AT(uint64, value_6, 24);
        vector_50.m128_u64[0] = arg_3;
        fill_missing_vector_parts_3.m128_i8[0] = (uint32)value_2 == 0;
        if ((uint32)is_valid_pointer(value_25)) {
            value_26 = value_6;
            value_27 = AT(uint64, value_25, 40);
            value_28 = AT(uint32, value_26, 468);
            if (value_27) {
                value_29 = AT(uint16, value_25, 108);
                goto LABEL_86;
            }
        } else {
            value_28 = AT(uint32, value_6, 468);
        }
        value_27 = 0;
        value_29 = 0;
    LABEL_86:
        if ((uint32)is_valid_pointer(value_27) && value_29 && value_28 <= 0xFFF && value_29 <= value_28 && value_29 <= 0x800 &&
            (!vector_51.m128_i32[0] || 4 * (uint32)find_highest_vertex_index(vector_50.m128_i64[0], value_28) <= vector_51.m128_i32[0]) &&
            build_body_bone_table(value_27, value_29)) {
            *(uint128 *)&vector_26.m256_f32[4] = 0u;
            memset(&vector_27, 0, sizeof(vector_27));
            memset(&vector_28, 0, sizeof(vector_28));
            *(uint64 *)vector_26.m256_f32 = value_3;
            *(uint64 *)&vector_26.m256_f32[2] = vector_50.m128_u64[0];
            LOW32(vector_26.m256_f32[4]) = value_28;
            LOW32(vector_26.m256_f32[5]) = fill_missing_vector_parts_3.m128_u8[0];
            check_bone_vertex_coverage(&vector_26);
            if ((uint32)value_2) {
                value_48 = 0;
                while (value_48 <= 0x37) {
                    value_77 = ((uint8)(*((uint8 *)&dive_pose_state[37] + value_48 + 2) & *((uint8 *)&dive_pose_state[37] + value_48 + 3)) &
                                *((uint8 *)&dive_pose_state[37] + value_48 + 4)) == 0;
                    value_48 += 28LL;
                    if (value_77) {
                        ++int_2cdb68;
                        goto LABEL_24;
                    }
                }
                accumulate_parent_bone_transform(&vector_26, value_27, root_bone_index, (double *)vector_39.m256_f32,
                                                 (double *)vector_35.m128_u64);
                multiply_quaternions_4 = multiply_quaternions(*(double *)vector_39.m256_f32, *(double *)&body_base_rotation);
                normalize_vector4();
                vector_7.m128_u64[1] = 0x3F80000000000000LL;
                *(double *)vector_7.m128_u64 = slerp_quaternions(0.0, multiply_quaternions_4, *((float *)&body_pose_blend_weights + 1));
                vector_48 = vector_7;
                *(double *)vector_7.m128_u64 = multiply_quaternions(*(double *)vector_7.m128_u64, *(double *)&block_2cdb90);
                normalize_vector4();
                fill_missing_vector_parts_3 = vector_7;
                vector_7.m128_u64[1] = vector_48.m128_u64[1];
                *(double *)vector_7.m128_u64 = rotate_vector_by_quaternion(*(double *)vector_48.m128_u64, *(double *)&block_2cdb80);
                pointer_6 = &block_2cdbe0;
                value_63 = 0;
                vector_51 = v_addps(vector_7, vector_35);
                while (value_63 != 2) {
                    vector_8.m128_u64[1] = fill_missing_vector_parts_3.m128_u64[1];
                    *(double *)vector_8.m128_u64 =
                        multiply_quaternions(*(double *)fill_missing_vector_parts_3.m128_u64, *((double *)pointer_6 - 8));
                    vector_50 = vector_8;
                    vector_8.m128_u64[1] = fill_missing_vector_parts_3.m128_u64[1];
                    *(double *)vector_8.m128_u64 =
                        rotate_vector_by_quaternion(*(double *)fill_missing_vector_parts_3.m128_u64, *((double *)pointer_6 - 4));
                    wide_1 = *pointer_6;
                    vector_49 = v_addps(vector_8, vector_51);
                    *(double *)vector_8.m128_u64 = rotate_vector_by_quaternion(*(double *)vector_48.m128_u64, *(double *)&wide_1);
                    turn_leg_bones_for_flip(&vector_26, value_27, (uint32)value_63, *(double *)vector_50.m128_u64,
                                            *(double *)vector_49.m128_u64, *(double *)vector_8.m128_u64);
                    if (!value_63) {
                        accumulate_parent_bone_transform(&vector_26, value_27, LOW_INT16(ymmword_2CDC0A.m256_f32[1]),
                                                         (double *)vector_39.m256_f32, (double *)vector_35.m128_u64);
                        vector_9.m128_u64[1] = *(uint64 *)&vector_39.m256_f32[2];
                        *(double *)vector_9.m128_u64 = multiply_quaternions(
                            *(double *)vector_39.m256_f32, *(double *)v_mulps((Vec128)block_240d20, (Vec128)block_2cdba0).m128_u64);
                        normalize_vector4();
                        *(Vec128 *)vector_39.m256_f32 = vector_9;
                        fill_missing_vector_parts_3 = vector_9;
                        *(double *)vector_9.m128_u64 = rotate_vector_by_quaternion(*(double *)vector_9.m128_u64, *(double *)&block_2cdbc0);
                        vector_51 = v_subps(vector_35, vector_9);
                        vector_35 = vector_51;
                    }
                    ++value_63;
                    ++pointer_6;
                }
                ++body_pose_apply_count;
            } else {
                current_body_pose_apply_count = body_pose_apply_count;
                value_61 = vector_50.m128_u64[0];
                value_62 = 0;
                for (j = 0; current_body_pose_apply_count && j < 0x38; ++j) {
                    if (*((uint8 *)&dive_pose_state[37] + j + 2)) {
                        *(uint128 *)(value_3 + 4LL * (*(uint16 *)(value_61 + 10LL * *((int16 *)&dive_pose_state[23] + j + 1) + 2) &
                                                      0x7FFF)) = *(uint128 *)&dive_pose_state[value_62 + 48];
                        current_body_pose_apply_count = body_pose_apply_count;
                    }
                    value_62 += 2;
                }
                ++int_2cdb64;
            }
        }
        goto LABEL_24;
    }
    if (((int64 *)&long_2c9180)[0] == value_6) {
        if ((uint32)value_2 == 1)
            return 0;
        vector_51.m128_u64[0] = value_5;
        if (!(uint32)try_lock_spinlock(&int_2cdb5c))
            return 0;
        value_33 = AT(uint64, value_6, 24);
        vector_50.m128_u64[0] = arg_3;
        fill_missing_vector_parts_3.m128_i8[0] = (uint32)value_2 == 0;
        if ((uint32)is_valid_pointer(value_33)) {
            value_34 = AT(uint32, value_6, 468);
            if (AT(uint64, value_33, 40)) {
                value_35 = AT(uint16, value_33, 108);
                value_36 = AT(uint64, value_33, 40);
                vector_48.m128_i32[0] = value_35;
            } else {
                value_36 = 0;
                vector_48.m128_i32[0] = 0;
            }
        } else {
            value_34 = AT(uint32, value_6, 468);
            value_36 = 0;
            vector_48.m128_i32[0] = 0;
        }
        if ((uint32)is_valid_pointer(value_36) && vector_48.m128_i32[0] && value_34 <= 0xFFF && vector_48.m128_i32[0] <= value_34 &&
            vector_48.m128_i32[0] <= 0x800u &&
            (!vector_51.m128_i32[0] || 4 * (uint32)find_highest_vertex_index(vector_50.m128_i64[0], value_34) <= vector_51.m128_i32[0]) &&
            build_body_bone_table(value_36, vector_48.m128_u32[0])) {
            value_125 = value_36;
            vector_49.m128_u64[0] = value_6;
            *(uint128 *)&vector_26.m256_f32[4] = 0u;
            memset(&vector_27, 0, sizeof(vector_27));
            memset(&vector_28, 0, sizeof(vector_28));
            *(uint64 *)vector_26.m256_f32 = value_3;
            *(uint64 *)&vector_26.m256_f32[2] = vector_50.m128_u64[0];
            LOW32(vector_26.m256_f32[4]) = value_34;
            LOW32(vector_26.m256_f32[5]) = fill_missing_vector_parts_3.m128_u8[0];
            check_bone_vertex_coverage(&vector_26);
            value_49 = -28;
            value_50 = 104;
            pointer_16 = &vector_39;
            while (value_49) {
                if (*((uint8 *)&dive_pose_state[44] + value_49 + 2)) {
                    value_51 = *(uint16 *)(vector_50.m128_u64[0] + 10LL * *((int16 *)&dive_pose_state[37] + value_49 + 1) + 2);
                    fill_missing_vector_parts_3.m128_u64[0] = (uint64) & ((int64 *)&long_2c9180)[value_50 - 60];
                    value_52 = value_51 & 0x7FFF;
                    vector_51 = *(Vec128 *)(value_3 + 4LL * value_52);
                    *(Vec128 *)vector_39.m256_f32 = vector_51;
                    if (!(uint32)memcmp(&vector_39, &dive_pose_state[value_50], 0x10u)) {
                        dot_product_4d_2 = dot_product_4d(*(double *)fill_missing_vector_parts_3.m128_u64[0],
                                                          *(double *)fill_missing_vector_parts_3.m128_u64[0]);
                        if (*(float *)&dot_product_4d_2 > 0.0)
                            *(uint128 *)(value_3 + 4LL * value_52) = *(uint128 *)fill_missing_vector_parts_3.m128_u64[0];
                    } else {
                        *(Vec128 *)fill_missing_vector_parts_3.m128_u64[0] = vector_51;
                    }
                }
                ++value_49;
                value_50 += 2;
            }
            if ((uint32)value_2) {
                if (long_2c94a8 == value_125) {
                    value_60 = animations_short_2c94b0;
                } else {
                    long_2c94a8 = value_125;
                    animations_short_2c94b0 = -1;
                    pointer_5 = (uint32 *)(value_125 + 108);
                    value_60 = -1;
                    for (k = 1; k < vector_48.m128_u32[0]; ++k) {
                        if (*pointer_5 == int_2c94a4) {
                            value_60 = k;
                            animations_short_2c94b0 = k;
                        }
                        pointer_5 += 20;
                    }
                }
                if (value_60 >= 0 && ((uint8)(animations_byte_2cdc96 & animations_byte_2cdc97) & (uint8)animations_byte_2cdc98) != 0) {
                    vector_50.m128_i32[0] = body_pose_blend_weights;
                    value_101 = 104;
                    wide_8 = HIGH32(body_pose_blend_weights);
                    value_102 = value_125;
                    vector_51.m128_i32[0] = HIGH32(body_pose_blend_weights);
                    while (value_101 != 160) {
                        value_103 = *(int16 *)((char *)&dive_pose_state[17] + value_101 + 2);
                        if (value_103 > 0) {
                            read_bone_rotation(&vector_26, value_102, value_103);
                            *(uint128 *)&dive_pose_state[value_101] = wide_8;
                        }
                        value_101 += 2;
                    }
                    current_body_pose_blend_weights = (Vec128)(uint32)int_2c9198;
                    LOW32(body_pose_blend_weights) = int_2c9198;
                    value_104 = 9;
                    value_105 = 37;
                    value_106 = 0;
                    while (value_104 <= 0x1B && current_body_pose_blend_weights.m128_f32[0] > 0.0) {
                        value_107 = *(int16 *)((char *)&dive_pose_state[25] + value_106 + 4);
                        if (value_107 > 0 && *(int16 *)((char *)&dive_pose_state[32] + value_106 + 4) > 0) {
                            if (int_2c91a0 || (fill_missing_vector_parts_3 = *(Vec128 *)&((int64 *)&long_2c9180)[value_106 + 6],
                                               dot_product_4d_4 = dot_product_4d(*(double *)fill_missing_vector_parts_3.m128_u64,
                                                                                 *(double *)fill_missing_vector_parts_3.m128_u64),
                                               value_108 = *(float *)&dot_product_4d_4 <= 0.0,
                                               current_body_pose_blend_weights = fill_missing_vector_parts_3, value_108)) {
                                read_bone_rotation(&vector_26, value_102, value_107);
                                current_body_pose_blend_weights = v_mulps(current_body_pose_blend_weights, (Vec128)block_241b20);
                                *(Vec128 *)&((int64 *)&long_2c9180)[value_106 + 6] = current_body_pose_blend_weights;
                            }
                            write_bone_rotation(&vector_26, value_102, value_105, *(double *)current_body_pose_blend_weights.m128_u64);
                            current_body_pose_blend_weights = (Vec128)(uint32)body_pose_blend_weights;
                        }
                        ++value_104;
                        value_106 += 2;
                        ++value_105;
                    }
                    vector_41 = 0u;
                    memset(&vector_40, 0, sizeof(vector_40));
                    memset(&vector_39, 0, sizeof(vector_39));
                    LOW32(vector_39.m256_f32[0]) = (*(uint64 *)GAME_EB99610);
                    fill_missing_vector_parts_3.m128_i32[0] = int_2c919c;
                    if (*(float *)&int_2c919c > 0.0 &&
                        read_parent_bone_transform((int64 *)vector_49.m128_u64[0], 0, (double *)vector_34.m128_u64, &wide_16)) {
                        value_109 = LOW_INT16(ymmword_2CDC0A.m256_f32[0]);
                        if (read_parent_bone_transform((int64 *)vector_49.m128_u64[0], LOW_INT16(ymmword_2CDC0A.m256_f32[0]),
                                                       (double *)&wide_18, &vector_35)) {
                            value_110 = animations_short_2cdc42;
                            if (read_parent_bone_transform((int64 *)vector_49.m128_u64[0], animations_short_2cdc42, (double *)&wide_18,
                                                           &vector_36)) {
                                vector_48.m128_i32[0] = HIGH_INT16(ymmword_2CDC0A.m256_f32[0]);
                                if (read_parent_bone_transform((int64 *)vector_49.m128_u64[0], HIGH_INT16(ymmword_2CDC0A.m256_f32[0]),
                                                               (double *)&wide_18, &vector_40.m256_f32[4])) {
                                    LOW32(value_124) = LOW_INT16(ymmword_2CDC0A.m256_f32[1]);
                                    if (read_parent_bone_transform((int64 *)vector_49.m128_u64[0], LOW_INT16(ymmword_2CDC0A.m256_f32[1]),
                                                                   (double *)vector_40.m256_f32, &vector_39.m256_f32[4]) &&
                                        read_parent_bone_transform((int64 *)vector_49.m128_u64[0], animations_short_2c94b0,
                                                                   (double *)&wide_18, &wide_17)) {
                                        vector_12.m128_i32[0] = 1056964608;
                                        vector_12.m128_i32[1] = 1056964608;
                                        vector_12.m128_i32[2] = 1056964608;
                                        vector_12.m128_i32[3] = 1056964608;
                                        value_111 = value_125;
                                        vector_43 = vector_35;
                                        vector_38 = v_mulps(v_addps(vector_35, vector_36), vector_12);
                                        vector_47 = v_mulps(vector_34, (Vec128)block_240d20);
                                        accumulate_parent_bone_transform(&vector_26, value_125, value_109, buffer_1,
                                                                         (double *)vector_24.m128_u64);
                                        accumulate_parent_bone_transform(&vector_26, value_111, value_110, buffer_1,
                                                                         (double *)vector_25.m128_u64);
                                        vector_45 = vector_25;
                                        vector_37 = v_addps(vector_25, vector_24);
                                        rotate_vector = rotate_vector_by_quaternion(*(double *)&wide_18, AS_DOUBLE(1065353216));
                                        *((uint64 *)&rotate_vector_2 + 1) = vector_47.m128_u64[1];
                                        *(double *)&rotate_vector_2 =
                                            rotate_vector_by_quaternion(*(double *)vector_47.m128_u64, rotate_vector);
                                        rotate_vector_3 = rotate_vector_2;
                                        vector_49 = (Vec128)(uint64)rotate_vector_2;
                                        *(double *)&rotate_vector_2 =
                                            dot_product_4d(*(double *)&rotate_vector_2, *(double *)&rotate_vector_2);
                                        if (*(float *)&rotate_vector_2 <= 0.0099999998) {
                                            vector_13 = (Vec128)block_2414b0;
                                        } else {
                                            amount_2 = *(double *)vector_49.m128_u64;
                                            normalize_vector4();
                                            amount_3 = amount_2;
                                            vector_13 = (Vec128)0x3F80000000000000uLL;
                                            get_rotation_between_vectors(0.0078125, amount_3);
                                        }
                                        vector_49 = vector_13;
                                        vector_14 = v_mulps(vector_13, (Vec128)block_240d20);
                                        vector_46 = vector_14;
                                        *(double *)vector_14.m128_u64 =
                                            multiply_quaternions(*(double *)vector_14.m128_u64, *(double *)vector_47.m128_u64);
                                        vector_47 = vector_14;
                                        vector_44 = *(Vec128 *)&vector_39.m256_f32[4];
                                        *(uint64 *)&normalize_vector4_3 = v_subps(*(Vec128 *)&vector_39.m256_f32[4], vector_43).m128_u64[0];
                                        vector_15.m128_i32[0] = -1090519040;
                                        vector_15.m128_i32[1] = -1090519040;
                                        vector_15.m128_i32[2] = -1090519040;
                                        vector_15.m128_i32[3] = -1090519040;
                                        vector_39.m256_f32[1] =
                                            sqrtf(AS_FLOAT(AS_UINT64(dot_product_4d(normalize_vector4_3, normalize_vector4_3))));
                                        vector_14.m128_u64[1] = vector_47.m128_u64[1];
                                        *(double *)vector_14.m128_u64 = rotate_vector_by_quaternion(
                                            *(double *)vector_47.m128_u64, *(double *)v_fmadd213ps(vector_15, v_addps(vector_43, vector_44),
                                                                                                   *(Vec128 *)&vector_40.m256_f32[4])
                                                                                .m128_u64);
                                        *(Vec128 *)&vector_40.m256_f32[4] = vector_14;
                                        vector_14.m128_u64[1] = vector_47.m128_u64[1];
                                        *(double *)vector_14.m128_u64 = rotate_vector_by_quaternion(
                                            *(double *)vector_47.m128_u64, *(double *)v_subps(vector_44, vector_38).m128_u64);
                                        vector_43 = vector_14;
                                        *(Vec128 *)&vector_39.m256_f32[4] = vector_14;
                                        vector_14.m128_u64[1] = vector_46.m128_u64[1];
                                        *(double *)vector_14.m128_u64 =
                                            rotate_vector_by_quaternion(*(double *)vector_46.m128_u64, *(double *)&rotate_vector_3);
                                        vector_41 = vector_14;
                                        vector_44 = vector_14;
                                        vector_14.m128_u64[1] = vector_47.m128_u64[1];
                                        *(double *)vector_14.m128_u64 =
                                            multiply_quaternions(*(double *)vector_47.m128_u64, *(double *)vector_40.m256_f32);
                                        LOW8(value_117) = animations_int_2c94b8;
                                        *(Vec128 *)vector_40.m256_f32 = vector_14;
                                        vector_16 = vector_14;
                                        amount_6 = vector_39.m256_f32[0];
                                        if (LOW32(((int64 *)&long_2c9180)[10 * (animations_int_2c94b8 & 0xF) + 104]) ==
                                            LOW32(vector_39.m256_f32[0])) {
                                            amount_6 = *(float *)&((int64 *)&long_2c9180)[10 * (animations_int_2c94b8 & 0xF) + 104];
                                        } else {
                                            wide_13 = *(uint128 *)&vector_39.m256_f32[4];
                                            wide_12 = *(uint128 *)vector_39.m256_f32;
                                            wide_15 = *(uint128 *)&vector_40.m256_f32[4];
                                            wide_14 = *(uint128 *)vector_40.m256_f32;
                                            vector_17 = vector_41;
                                            value_117 = animations_int_2c94b8 + 1;
                                            animations_int_2c94b8 = value_117;
                                            value_118 = 10LL * (value_117 & 0xF);
                                            *(uint128 *)&((int64 *)&long_2c9180)[value_118 + 110] = *(uint128 *)&vector_40.m256_f32[4];
                                            *(Vec128 *)&((int64 *)&long_2c9180)[value_118 + 112] = vector_17;
                                            *(uint128 *)&((int64 *)&long_2c9180)[value_118 + 108] = wide_14;
                                            *(uint128 *)&((int64 *)&long_2c9180)[value_118 + 110] = wide_15;
                                            *(uint128 *)&((int64 *)&long_2c9180)[value_118 + 104] = wide_12;
                                            *(uint128 *)&((int64 *)&long_2c9180)[value_118 + 106] = wide_13;
                                        }
                                        vector_18.m128_i32[0] = 1056964608;
                                        vector_18.m128_i32[1] = 1056964608;
                                        vector_18.m128_i32[2] = 1056964608;
                                        vector_18.m128_i32[3] = 1056964608;
                                        value_119 = 0;
                                        vector_37 = v_mulps(vector_18, vector_37);
                                        while (value_119 != -16) {
                                            value_120 = value_117 + value_119--;
                                            value_121 = 10LL * (value_120 & 0xF);
                                            value_122 = LOW32(amount_6) - LOW32(((int64 *)&long_2c9180)[value_121 + 104]);
                                            if (value_122 >= int_2c94b4) {
                                                pointer_14 = &vector_39;
                                                if (value_122 < int_2c94b4 + 100)
                                                    pointer_14 = (Vec256 *)&((int64 *)&long_2c9180)[value_121 + 104];
                                                vector_19 = *(Vec128 *)&pointer_14->m256_f32[4];
                                                vector_16 = *(Vec128 *)pointer_14[1].m256_f32;
                                                vector_20 = *(Vec128 *)pointer_14[2].m256_f32;
                                                pointer_16 = pointer_14;
                                                vector_43 = vector_19;
                                                vector_44 = vector_20;
                                                break;
                                            }
                                        }
                                        vector_38 = vector_16;
                                        vector_47 = v_mulps((Vec128)animations_block_240e10, vector_44);
                                        vector_21.m128_u64[1] = vector_16.m128_u64[1];
                                        *(double *)vector_21.m128_u64 =
                                            rotate_vector_by_quaternion(*(double *)vector_16.m128_u64, AS_DOUBLE(1065353216));
                                        vector_44 = v_mulps(vector_21, (Vec128)animations_block_240e10);
                                        vector_21.m128_u64[1] = vector_38.m128_u64[1];
                                        *(double *)vector_21.m128_u64 = rotate_vector_by_quaternion(*(double *)vector_38.m128_u64, 0.0);
                                        vector_38 = v_mulps(vector_21, (Vec128)animations_block_240e10);
                                        vector_22 = v_mulps((Vec128)animations_block_240e10, vector_43);
                                        vector_22.m128_i32[0] = minf(vector_22.m128_f32[0], AS_FLOAT(int_2c94a0 ^ 0x80000000));
                                        vector_43 = vector_22;
                                        vector_22.m128_u64[1] = vector_46.m128_u64[1];
                                        *(double *)vector_22.m128_u64 = rotate_vector_by_quaternion(
                                            *(double *)vector_46.m128_u64, *(double *)v_subps(vector_45, vector_37).m128_u64);
                                        vector_46 = v_subps(vector_43, vector_22);
                                        *(double *)vector_22.m128_u64 =
                                            dot_product_4d(*(double *)vector_46.m128_u64, *(double *)vector_47.m128_u64);
                                        vector_22.m128_i32[1] = vector_22.m128_i32[0];
                                        vector_22.m128_i32[2] = vector_22.m128_i32[0];
                                        vector_22.m128_i32[3] = vector_22.m128_i32[0];
                                        value_123 = value_125;
                                        vector_23 = v_fnmadd132ps(vector_22, vector_46, vector_47);
                                        vector_46 = vector_23;
                                        *(double *)vector_23.m128_u64 = read_bone_position(&vector_26, value_125, vector_48.m128_u32[0]);
                                        vector_48 = vector_23;
                                        *(double *)vector_23.m128_u64 = read_bone_position(&vector_26, value_123, (uint32)value_124);
                                        pointer_15 = (Vec128 *)pointer_16;
                                        vector_48.m128_i32[0] = minf(pointer_16->m256_f32[1],
                                                                     (float)(vector_23.m128_f32[0] + vector_48.m128_f32[0]) * 0.98000002);
                                        *(double *)vector_23.m128_u64 =
                                            dot_product_4d(*(double *)vector_46.m128_u64, *(double *)vector_46.m128_u64);
                                        vector_23.m128_i32[0] = sqrtf(
                                            maxf((float)(vector_48.m128_f32[0] * vector_48.m128_f32[0]) - vector_23.m128_f32[0], 0.0));
                                        vector_23.m128_i32[1] = vector_23.m128_i32[0];
                                        vector_23.m128_i32[2] = vector_23.m128_i32[0];
                                        vector_23.m128_i32[3] = vector_23.m128_i32[0];
                                        vector_48 = v_fmadd132ps(vector_23, vector_46, vector_47);
                                        LOW32(body_pose_blend_weights) = fill_missing_vector_parts_3.m128_i32[0];
                                        vector_23.m128_u64[0] = vector_44.m128_u64[0];
                                        HIGH32(body_pose_blend_weights) = -1082130432;
                                        make_quaternion_from_axes(*(double *)vector_44.m128_u64, *(double *)vector_38.m128_u64);
                                        vector_23.m128_u64[1] = vector_49.m128_u64[1];
                                        *(double *)vector_23.m128_u64 =
                                            multiply_quaternions(*(double *)vector_49.m128_u64, *(double *)vector_23.m128_u64);
                                        fill_missing_vector_parts_3 = vector_23;
                                        vector_23.m128_u64[1] = vector_49.m128_u64[1];
                                        *(double *)vector_23.m128_u64 =
                                            rotate_vector_by_quaternion(*(double *)vector_49.m128_u64, *(double *)vector_48.m128_u64);
                                        vector_48 = v_addps(vector_23, vector_45);
                                        *(double *)vector_23.m128_u64 = rotate_vector_by_quaternion(
                                            *(double *)vector_49.m128_u64,
                                            *(double *)v_mulps((Vec128)animations_block_240e10, pointer_15[3]).m128_u64);
                                        turn_leg_bones_for_flip(&vector_26, value_123, 1, *(double *)fill_missing_vector_parts_3.m128_u64,
                                                                *(double *)vector_48.m128_u64, *(double *)vector_23.m128_u64);
                                    }
                                }
                            }
                        }
                    }
                    ++cloth_pose_apply_count;
                    LOW32(body_pose_blend_weights) = vector_50.m128_i32[0];
                    HIGH32(body_pose_blend_weights) = vector_51.m128_i32[0];
                } else {
                    ++int_2c9194;
                }
            } else {
                current_cloth_pose_apply_count = cloth_pose_apply_count;
                value_64 = vector_50.m128_u64[0];
                value_65 = 326;
                value_66 = 104;
                while (current_cloth_pose_apply_count && (uint64)(value_65 - 298) < 0x38) {
                    if (*((uint8 *)dive_pose_state + value_65) &&
                        *((float *)&((int64 *)&long_2c9180)[3] + ((uint64)(value_65 - 298) < 0x25)) > 0.0) {
                        *(uint128 *)(value_3 + 4LL * (*(uint16 *)(value_64 + 10LL * *((int16 *)&dive_pose_state[-51] + value_65 - 1) + 2) &
                                                      0x7FFF)) = *(uint128 *)&dive_pose_state[value_66];
                        current_cloth_pose_apply_count = cloth_pose_apply_count;
                    }
                    ++value_65;
                    value_66 += 2;
                }
                ++int_2c9190;
            }
        }
        goto LABEL_24;
    }
    current_loaded_emotes_data = loaded_emotes_data;
    vector_49.m128_u64[0] = value_6;
    value_1 = 0;
    if (loaded_emotes_data) {
        vector_50.m128_u64[0] = arg_3;
        value_1 = 0;
        value_37 = 0;
        do {
            if (value_37 == 6150720)
                return value_1;
            value_38 = AT(uint64, loaded_emotes_data, value_37);
            value_37 += 47680;
        } while (value_38 != vector_49.m128_u64[0]);
        vector_48.m128_u64[0] = value_7;
        vector_51.m128_u64[0] = value_5;
        atomic_increment(&animations_data_2ce888[(uint32)value_2]);
        if (value_37 == 47680)
            animations_int_2ce894 = value_2 + 16 * animations_int_2ce894 + 1;
        lock_spinlock = try_lock_spinlock((volatile int32 *)(current_loaded_emotes_data + value_37 - 47664));
        value_39 = vector_51.m128_i32[0];
        value_40 = vector_48.m128_u64[0];
        if (lock_spinlock) {
            value_1 = 0;
            if (*(uint64 *)(current_loaded_emotes_data + value_37 - 47680) != vector_49.m128_u64[0])
                goto LABEL_223;
            pointer_1 = (Vec256 *)(*(uint64 *)GAME_EB99614);
            value_41 = *(uint32 *)(current_loaded_emotes_data + value_37 - 47660);
            if (*(uint32 *)(current_loaded_emotes_data + value_37 - 47640) == value_41) {
                value_42 = *(uint32 *)(current_loaded_emotes_data + value_37 - 47656);
                if (*(uint32 *)(current_loaded_emotes_data + value_37 - 47636) == value_42) {
                LABEL_133:
                    value_1 = 0;
                    value_77 = *(uint64 *)(current_loaded_emotes_data + value_37 - 47672) == 0;
                    value_125 = current_loaded_emotes_data;
                    if (value_77 || (uint32)(*(uint32 *)(vector_49.m128_u64[0] + 468) - 4096) < 0xFFFFF001)
                        goto LABEL_217;
                    vector_45.m128_u64[0] = *(uint32 *)(vector_49.m128_u64[0] + 468);
                    pointer_16 = pointer_1;
                    if (!(uint32)value_2)
                        goto LABEL_216;
                    vector_47.m128_u64[0] = value_2;
                    fill_missing_vector_parts_3.m128_u64[0] = value_3;
                    value_57 = *(uint32 *)(current_loaded_emotes_data + value_37 - 47632);
                    value_124 = current_loaded_emotes_data + value_37 - 4096;
                    if (value_57) {
                        pointer_4 = (uint32 *)value_124;
                        value_3 = fill_missing_vector_parts_3.m128_u64[0];
                        value_58 = value_57;
                        do {
                            value_59 = value_58-- == 0;
                            if (value_59)
                                goto LABEL_212;
                            value_77 =
                                *(uint32 *)(fill_missing_vector_parts_3.m128_u64[0] + 4LL * (uint32) * (pointer_4 - 1024)) == *pointer_4;
                            ++pointer_4;
                        } while (value_77);
                    } else {
                        value_3 = fill_missing_vector_parts_3.m128_u64[0];
                        LOW32(value_57) = 0;
                        if (*(uint32 *)(value_125 + value_37 - 47624) == (uint32)pointer_16)
                            goto LABEL_212;
                    }
                    value_67 = value_125 + value_37 - 47680;
                    AT(uint32, value_67, 56) = (uint32)pointer_16;
                    if (value_67 == loaded_emotes_data)
                        animations_int_2ce894 |= 8u;
                    highest_vertex_index = find_highest_vertex_index(vector_50.m128_i64[0], vector_45.m128_u32[0]);
                    value_68 = 0;
                    value_69 = 0;
                    while (!value_69 && value_68 <= 0xFFFF) {
                        value_70 = 0;
                        value_71 = 0;
                        value_69 = 0;
                        while (!value_69 && value_71 < 4) {
                            value_72 = atomic_exchange((volatile int32 *)(emote_frame_memory + value_70 + 277168), 1);
                            value_69 = value_70 + emote_frame_memory;
                            if (value_72)
                                value_69 = 0;
                            ++value_71;
                            value_70 += 408272;
                        }
                        ++value_68;
                    }
                    if (!value_69) {
                        atomic_increment(&int_2ce8b0);
                        goto LABEL_270;
                    }
                    LOW32(value_57) = 0;
                    to_drawable_mesh = 0;
                    pointer_7 = (uint128 *)(value_125 + value_37 - 47520);
                    pointer_8 = pointer_7;
                    copy_memory((void *)value_69, pointer_7, 0x9960u);
                    wide_3 = pointer_7[2455];
                    wide_2 = pointer_7[2454];
                    wide_4 = pointer_7[2457];
                    AT(uint128, value_69, 39296) = pointer_7[2456];
                    AT(uint128, value_69, 39312) = wide_4;
                    AT(uint128, value_69, 39264) = wide_2;
                    AT(uint128, value_69, 39280) = wide_3;
                    if (highest_vertex_index <= 0x8004)
                        to_drawable_mesh = apply_emote_to_drawable_mesh(
                            value_69, *(uint64 *)(value_125 + value_37 - 47672), (int64 *)vector_49.m128_u64[0], vector_50.m128_i64[0],
                            vector_45.m128_u32[0], fill_missing_vector_parts_3.m128_u64[0], *(float *)(value_125 + value_37 - 47648),
                            *(float *)(value_125 + value_37 - 47644));
                    copy_memory(pointer_8, (const void *)value_69, 0x9960u);
                    wide_6 = AT(uint128, value_69, 39280);
                    wide_5 = AT(uint128, value_69, 39264);
                    wide_7 = AT(uint128, value_69, 39312);
                    value_73 = 0;
                    pointer_8[2456] = AT(uint128, value_69, 39296);
                    pointer_8[2457] = wide_7;
                    pointer_8[2454] = wide_5;
                    pointer_8[2455] = wide_6;
                    value_74 = fill_missing_vector_parts_3.m128_u64[0];
                    while (1) {
                        if (!to_drawable_mesh || value_73 >= highest_vertex_index) {
                            AT(uint32, value_69, 277168) = 0;
                            value_77 = to_drawable_mesh == 0;
                            if (to_drawable_mesh)
                                to_drawable_mesh = value_57;
                            vector_45.m128_i32[0] = to_drawable_mesh;
                            *(uint32 *)(value_125 + value_37 - 47632) = to_drawable_mesh;
                            if (!value_77) {
                                value_78 = value_125;
                                *(uint32 *)(value_125 + value_37 - 47616) = *(uint32 *)(value_125 + value_37 - 47468);
                                atomic_increment(&animations_int_2ce8a0);
                                if (*(float *)(value_78 + value_37 - 47648) >= 1.0 && !*(uint8 *)(value_125 + value_37 - 47612)) {
                                    value_79 = value_125;
                                    *(uint8 *)(value_125 + value_37 - 47612) = 1;
                                    ++*(uint32 *)(value_79 + value_37 - 47608);
                                }
                                pointer_9 = *(uint32 **)(value_125 + value_37 - 47672);
                                value_80 = pointer_9[5];
                                value_81 = pointer_9[3];
                                value_82 = pointer_9[6];
                                value_83 = 30 * (uint64) * (uint32 *)(value_125 + value_37 - 47652) / 0x3E8;
                                value_84 = 0;
                                value_59 = value_83 < value_81;
                                value_85 = value_83 - value_81;
                                if (!value_59 && value_80 != 0 && value_81 > value_82)
                                    value_84 = value_85 / (value_81 - value_82) + 1;
                                if (value_84 == *(uint32 *)(value_125 + value_37 - 47620))
                                    goto LABEL_211;
                                *(uint32 *)(value_125 + value_37 - 47620) = value_84;
                                if (!value_84)
                                    goto LABEL_211;
                                value_3 = fill_missing_vector_parts_3.m128_u64[0];
                                value_86 = value_81 - 1;
                                if (*(float *)(value_125 + value_37 - 47644) <= 0.0 && value_80 != 0 && value_86 >= value_82 + 45) {
                                    value_87 = (uint32)pointer_9[4];
                                    value_88 = 267 * value_82;
                                    vector_46.m128_u64[0] = 267 * value_86;
                                    value_89 = 8 * value_87;
                                    vector_10.m128_u64[0] = *(uint64 *)&pointer_9[value_89 + 17 + vector_46.m128_u64[0]];
                                    vector_11.m128_u64[0] = *(uint64 *)&pointer_9[value_89 + 17 + value_88];
                                    vector_10.m128_i32[2] = pointer_9[value_89 + 19 + vector_46.m128_u64[0]];
                                    vector_10.m128_i32[3] = 0;
                                    vector_11.m128_i32[2] = pointer_9[value_89 + 19 + value_88];
                                    vector_11.m128_i32[3] = 0;
                                    *(uint64 *)&normalize_vector4_2 = v_subps(vector_10, vector_11).m128_u64[0];
                                    *(double *)vector_10.m128_u64 = dot_product_4d(normalize_vector4_2, normalize_vector4_2);
                                    if (vector_10.m128_f32[0] > 0.0099999998) {
                                    LABEL_209:
                                        ++*(uint32 *)(value_125 + value_37 - 47608);
                                    } else {
                                        pointer_10 = &pointer_9[value_88 + value_89];
                                        pointer_11 = &pointer_9[vector_46.m128_u64[0] + value_89];
                                        value_90 = 80;
                                        while (1) {
                                            value_91 = value_90 + 16;
                                            if (value_90 == 1136)
                                                break;
                                            dot_product_4d_3 = dot_product_4d(*(double *)((char *)pointer_11 + value_90),
                                                                              *(double *)((char *)pointer_10 + value_90));
                                            value_90 = value_91;
                                            if ((float)(*(float *)&dot_product_4d_3 * *(float *)&dot_product_4d_3) < 0.93300003)
                                                goto LABEL_209;
                                        }
                                    }
                                    LOW32(value_57) = vector_45.m128_i32[0];
                                LABEL_211:
                                    value_3 = fill_missing_vector_parts_3.m128_u64[0];
                                }
                            LABEL_212:
                                current_loaded_emotes_data = value_125;
                                pointer_12 = (int *)value_124;
                                value_92 = 0;
                                while (value_92 < (uint32)value_57) {
                                    value_93 = *pointer_12;
                                    value_94 = (uint32) * (pointer_12 - 1024);
                                    ++value_92;
                                    ++pointer_12;
                                    *(uint32 *)(value_3 + 4 * value_94) = value_93;
                                    LOW32(value_57) = *(uint32 *)(current_loaded_emotes_data + value_37 - 47632);
                                }
                                *(uint32 *)(current_loaded_emotes_data + value_37 - 47628) = (uint32)pointer_16;
                                atomic_increment(&animations_int_2ce8a4);
                                value_40 = vector_48.m128_u64[0];
                                LOW32(value_2) = vector_47.m128_i32[0];
                            LABEL_216:
                                track_posed_cloth_object_2 =
                                    track_posed_cloth_object((int *)(current_loaded_emotes_data + value_37 - 47608), value_40);
                                value_39 = vector_51.m128_i32[0];
                                value_1 = track_posed_cloth_object_2;
                            LABEL_217:
                                if (!(uint32)value_2 && animations_int_2c9054 && *(uint64 *)(value_125 + value_37 - 47672) &&
                                    *(uint32 *)(value_125 + value_37 - 47632) &&
                                    (value_95 = *(uint32 *)(vector_49.m128_u64[0] + 468),
                                     highest_vertex_index_2 = find_highest_vertex_index(vector_50.m128_i64[0], value_95),
                                     value_39 = vector_51.m128_i32[0], atomic_increment(&animations_int_2d101c),
                                     (uint32)highest_vertex_index_2 <= 0x8004)) {
                                    highest_vertex_index_3 = highest_vertex_index_2;
                                    if (!vector_51.m128_i32[0] || (uint32)(4 * highest_vertex_index_2) <= vector_51.m128_i32[0]) {
                                        value_96 = 0;
                                        value_97 = 0;
                                        while (!value_97 && value_96 <= 0xFFFF) {
                                            value_98 = 0;
                                            value_99 = 0;
                                            value_97 = 0;
                                            while (!value_97 && value_99 < 4) {
                                                value_100 = atomic_exchange((volatile int32 *)(emote_frame_memory + value_98 + 277168), 1);
                                                value_97 = value_98 + emote_frame_memory;
                                                if (value_100)
                                                    value_97 = 0;
                                                ++value_99;
                                                value_98 += 408272;
                                            }
                                            ++value_96;
                                        }
                                        value_39 = vector_51.m128_i32[0];
                                        if (value_97) {
                                            pointer_13 = (uint128 *)(value_125 + value_37 - 47520);
                                            copy_memory((void *)value_97, pointer_13, 0x9960u);
                                            wide_9 = pointer_13[2454];
                                            wide_10 = pointer_13[2455];
                                            wide_11 = pointer_13[2457];
                                            AT(uint128, value_97, 39296) = pointer_13[2456];
                                            AT(uint128, value_97, 39312) = wide_11;
                                            AT(uint128, value_97, 39264) = wide_9;
                                            AT(uint128, value_97, 39280) = wide_10;
                                            AT(uint8, value_97, 277155) = 1;
                                            amount_4 = *((float *)pointer_13 - 32);
                                            amount_5 = *((float *)pointer_13 - 31);
                                            value_112 = *((uint64 *)pointer_13 - 19);
                                            fill_missing_vector_parts_3.m128_u64[0] = highest_vertex_index_3;
                                            to_drawable_mesh_2 =
                                                apply_emote_to_drawable_mesh(value_97, value_112, (int64 *)vector_49.m128_u64[0],
                                                                             vector_50.m128_i64[0], value_95, value_3, amount_4, amount_5);
                                            value_113 = fill_missing_vector_parts_3.m128_u32[0];
                                            value_114 = 0;
                                            value_115 = 0;
                                            AT(uint8, value_97, 277155) = 0;
                                            while (to_drawable_mesh_2 && value_115 < value_113) {
                                                value_116 = *(uint32 *)(value_97 + 277184 + 4 * value_115);
                                                if (value_116 != *(uint32 *)(value_3 + 4 * value_115)) {
                                                    ++value_114;
                                                    *(uint32 *)(value_3 + 4 * value_115) = value_116;
                                                }
                                                ++value_115;
                                            }
                                            AT(uint32, value_97, 277168) = 0;
                                            atomic_increment((volatile int32 *)&animations_data_2d1010 + (to_drawable_mesh_2 == 0));
                                            value_39 = vector_51.m128_i32[0];
                                            if (to_drawable_mesh_2)
                                                animations_int_2d1018 = value_114;
                                        }
                                        goto LABEL_218;
                                    }
                                LABEL_220:
                                    if (4 * (uint32)find_highest_vertex_index(vector_50.m128_i64[0], value_95) > vector_51.m128_i32[0])
                                        atomic_increment(&animations_int_2ce8b4);
                                } else {
                                LABEL_218:
                                    if (value_39) {
                                        value_95 = *(uint32 *)(vector_49.m128_u64[0] + 468);
                                        goto LABEL_220;
                                    }
                                }
                                current_loaded_emotes_data = value_125;
                            LABEL_223:
                                *(uint32 *)(current_loaded_emotes_data + value_37 - 47664) = 0;
                                return value_1;
                            }
                            *(uint32 *)(value_125 + value_37 - 47616) = 0;
                        LABEL_270:
                            atomic_increment(&animations_int_2ce8a8);
                            value_1 = 0;
                            value_39 = vector_51.m128_i32[0];
                            value_3 = fill_missing_vector_parts_3.m128_u64[0];
                            LOW32(value_2) = vector_47.m128_i32[0];
                            goto LABEL_217;
                        }
                        if (*(uint32 *)(value_69 + 4 * value_73 + 277184) != *(uint32 *)(value_74 + 4 * value_73)) {
                            if ((uint32)value_57 == 1024) {
                                LOW32(value_57) = 1024;
                                to_drawable_mesh = 0;
                                goto LABEL_193;
                            }
                            value_75 = (uint32)value_57;
                            LOW32(value_57) = value_57 + 1;
                            value_76 = value_125 + 4 * value_75;
                            *(uint32 *)(value_37 + value_76 - 0x2000) = value_73;
                            *(uint32 *)(value_37 + value_76 - 4096) = *(uint32 *)(value_69 + 4 * value_73 + 277184);
                        }
                        to_drawable_mesh = 1;
                    LABEL_193:
                        ++value_73;
                    }
                }
            } else {
                value_42 = *(uint32 *)(current_loaded_emotes_data + value_37 - 47656);
            }
            *(uint32 *)(current_loaded_emotes_data + value_37 - 47640) = value_41;
            *(uint32 *)(current_loaded_emotes_data + value_37 - 47636) = value_42;
            *(uint64 *)(current_loaded_emotes_data + value_37 - 47480) = 0;
            *(uint8 *)(current_loaded_emotes_data + value_37 - 47612) = 0;
            *(uint32 *)(current_loaded_emotes_data + value_37 - 47620) = 0;
            *(uint32 *)(current_loaded_emotes_data + value_37 - 47632) = 0;
            *(uint32 *)(current_loaded_emotes_data + value_37 - 47624) = (uint32)pointer_1 - 1;
            goto LABEL_133;
        }
    }
    return value_1;
}
#endif

extern Vec256 ymmword_2CDC0A;

// Rebuilds bone and cloth transforms of one skeleton for the flipped pose.
void apply_pose_to_skeleton_cloth(uint64 arg_1, int64 arg_2, uint64 arg_3, uint32 arg_4, int arg_5) {
    int64 value_1, value_2, value_4, value_5, value_9, value_16, value_18, value_19, value_20, value_23, value_24, value_26, value_27,
        value_29;
    int64 value_30, value_31, value_33, value_36, value_41, value_42, value_43;
    uint32 value_3, value_17, value_25, value_34, value_39;
    uint64 value_6, i, value_8, value_11, value_13, value_14, value_22, value_32, value_35, value_37, value_38, value_40;
    double fill_missing_vector_parts_2, normalize_vector4_2, amount_5, amount_6, amount_7;
    int16 value_7, value_21;
    Vec128 vector_1, vector_2, normalize_vector4_3, vector_3, vector_4, vector_6, vector_7, normalize_vector4_4, vector_10, vector_11,
        vector_12, vector_14, vector_15, vector_16;
    Vec128 vector_17, vector_19, vector_20, normalize_vector4_6, vector_21, vector_22, vector_23, vector_27, vector_28, vector_29,
        normalize_vector4_7, vector_30, vector_31, vector_32;
    Vec128 vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39, vector_40, vector_41, vector_42, vector_43,
        vector_52, vector_54, vector_56;
    Vec128 vector_57, normalize_vector4_8, vector_58, vector_59, normalize_vector4_9, vector_60, vector_61, vector_62, normalize_vector4_10,
        vector_64, normalize_vector4_12, normalize_vector4_13;
    float amount_1, amount_2, dot_product_4d_2, amount_3, amount_4, dot_product_4d_3;
    uint16 value_10;
    Vec128 vector_5, vector_8, vector_9, vector_13, normalize_vector4_5, vector_18, vector_24, vector_25, vector_26, vector_63,
        normalize_vector4_11, normalize_vector4_14;
    int value_12, is_vertex_used_once_2, value_15, is_vertex_used_once_3;
    int128 rotate_vector, rotate_vector_2, current_dive_pose_blend, wide_1, current_dive_pose_blend_2;
    int32 value_28;
    Vec256 vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_53, vector_55;
    int64 *current_dive_pose_skeleton;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint16 *pointer_3;
    float *pointer_4;
    Vec128 *pointer_5;
    Vec128 *pointer_6;
    Vec128 *pointer_7;
    Vec256 *pointer_8;
    int128 *current_dive_start_rotation;
    int128 *current_dive_start_rotation_2;
    uint16 *pointer_9;
    uint16 *pointer_10;
    uint64 *pointer_11;
    double *pointer_12;
    uint64 *pointer_13;
    uint128 buffer_1[2];
    uint64 buffer_2[2];
    uint128 buffer_3[2];
    double buffer_4[2];
    Vec128 buffer_5[2];

    // Never set in the original either: leftovers of the registers.
    value_9 = 0;
    value_1 = AT(uint64, arg_1, 24);
    LOW32(dot_product_4d_3) = arg_5;
    vector_64.m128_u64[0] = arg_3;
    value_42 = arg_2;
    vector_58.m128_u64[0] = arg_1;
    if (!(uint32)is_valid_pointer(value_1)) {
        value_3 = AT(uint32, arg_1, 468);
        goto LABEL_5;
    }
    value_2 = AT(uint64, value_1, 40);
    value_3 = AT(uint32, arg_1, 468);
    if (!value_2) {
    LABEL_5:
        value_2 = 0;
        normalize_vector4_13.m128_i32[0] = 0;
        goto LABEL_6;
    }
    normalize_vector4_13.m128_i32[0] = AT(uint16, value_1, 108);
LABEL_6:
    memset(&vector_51, 0, sizeof(vector_51));
    memset(&vector_50, 0, sizeof(vector_50));
    memset(&vector_49, 0, sizeof(vector_49));
    memset(&vector_48, 0, sizeof(vector_48));
    memset(&vector_47, 0, sizeof(vector_47));
    memset(&vector_46, 0, sizeof(vector_46));
    memset(&vector_45, 0, sizeof(vector_45));
    memset(&vector_44, 0, sizeof(vector_44));
    if ((uint32)is_valid_pointer(value_2) && normalize_vector4_13.m128_i32[0] && value_3 <= 0xFFF &&
        normalize_vector4_13.m128_i32[0] <= value_3 && normalize_vector4_13.m128_i32[0] <= 0x800u &&
        (!arg_4 || 4 * (uint32)find_highest_vertex_index(vector_64.m128_i64[0], value_3) <= arg_4)) {
        current_dive_pose_skeleton = (int64 *)normalize_vector4_13.m128_u32[0];
        value_4 = value_2;
        if (build_body_bone_table(value_2, normalize_vector4_13.m128_u32[0])) {
            if (animations_long_2cdaa0 != value_2) {
                value_6 = normalize_vector4_13.m128_u32[0];
                value_5 = 0;
                current_dive_pose_skeleton = dive_pose_skeleton;
                animations_long_2cdaa0 = value_2;
                value_4 = 1;
                pointer_1 = animations_data_265830;
                while (value_5 != 17) {
                    *((uint16 *)&((int64 *)&dive_pose_skeleton)[29] + value_5) = -1;
                    pointer_2 = (uint32 *)(value_2 + 108);
                    for (i = 1; i < value_6; ++i) {
                        if (*pointer_2 == animations_data_265830[2 * value_5])
                            *((uint16 *)&((int64 *)&dive_pose_skeleton)[29] + value_5) = i;
                        pointer_2 += 20;
                    }
                    ++value_5;
                }
            }
            value_41 =
                animations_short_2cdaa8 <= 0 ? 0LL : *(uint16 *)(vector_64.m128_u64[0] + 10LL * animations_short_2cdaa8 + 2) & 0x7FFFu;
            if (LOW32(dot_product_4d_3) ||
                !(uint32)((int64 (*)())was_quaternion_written_recently)(
                    value_4, current_dive_pose_skeleton, value_5, value_41, pointer_1, pointer_2, *(double *)(value_42 + 4 * value_41),
                    *(uint64 *)vector_44.m256_f32, *(uint64 *)&vector_44.m256_f32[2], *(uint64 *)&vector_44.m256_f32[4],
                    *(uint64 *)&vector_44.m256_f32[6], *(uint64 *)vector_45.m256_f32, *(uint64 *)&vector_45.m256_f32[2],
                    *(uint64 *)&vector_45.m256_f32[4], *(uint64 *)&vector_45.m256_f32[6], *(uint64 *)vector_46.m256_f32,
                    *(uint64 *)&vector_46.m256_f32[2], *(uint64 *)&vector_46.m256_f32[4], *(uint64 *)&vector_46.m256_f32[6],
                    *(uint64 *)vector_47.m256_f32, *(uint64 *)&vector_47.m256_f32[2], *(uint64 *)&vector_47.m256_f32[4],
                    *(uint64 *)&vector_47.m256_f32[6], *(uint64 *)vector_48.m256_f32, *(uint64 *)&vector_48.m256_f32[2],
                    *(uint64 *)&vector_48.m256_f32[4], *(uint64 *)&vector_48.m256_f32[6], *(uint64 *)vector_49.m256_f32,
                    *(uint64 *)&vector_49.m256_f32[2], *(uint64 *)&vector_49.m256_f32[4], *(uint64 *)&vector_49.m256_f32[6],
                    *(uint64 *)vector_50.m256_f32, *(uint64 *)&vector_50.m256_f32[2], *(uint64 *)&vector_50.m256_f32[4],
                    *(uint64 *)&vector_50.m256_f32[6], *(uint64 *)vector_51.m256_f32, *(uint64 *)&vector_51.m256_f32[2],
                    *(uint64 *)&vector_51.m256_f32[4], *(uint64 *)&vector_51.m256_f32[6])) {
                value_43 = value_2;
                *(uint128 *)&vector_53.m256_f32[4] = 0u;
                vector_54 = AS(Vec128, 0u);
                memset(&vector_55, 0, sizeof(vector_55));
                buffer_2[0] = value_42;
                buffer_2[1] = vector_64.m128_u64[0];
                *(uint128 *)vector_53.m256_f32 = JOIN64(LOW32(dot_product_4d_3), value_3);
                pointer_3 = (uint16 *)vector_64.m128_u64[0];
                fill_missing_vector_parts_2 = ((int128 (*)())fill_missing_vector_parts)(
                    value_42 + 4LL * (*(uint16 *)(vector_64.m128_u64[0] + 2) & 0x7FFF), value_2, 0.0);
                normalize_vector4_2 = AS(double, normalize_vector4(AS(vec_f4, fill_missing_vector_parts_2)));
                value_7 = *(uint16 *)vector_64.m128_u64[0];
                normalize_vector4_9 = (Vec128) * (uint64 *)&normalize_vector4_2;
                vector_1 = (Vec128)0x3F800000u;
                normalize_vector4_11 = (Vec128)AS_UINT64(
                    ((int128 (*)())fill_missing_vector_parts)(value_42 + 4LL * (value_7 & 0x7FFF), value_2 + 16, normalize_vector4_2));
                vector_2 = (Vec128)0x3F800000u;
                vector_2.m128_f32[0] = (float)(AT(float, dive_pose_entity_matrix, 20) + 1.0) * 0.5;
                vector_1.m128_i32[0] = sqrtf(minf(1.0, vector_2.m128_f32[0]));
                amount_1 = v_andnps(v_cmpltss(vector_2, (Vec128)0), vector_1).m128_f32[0];
                if (amount_1 <= 0.0099999998) {
                    normalize_vector4_3 = (Vec128)block_241970;
                } else {
                    amount_2 = amount_1;
                    *(float *)&value_8 = AS_FLOAT(AT(uint32, dive_pose_entity_matrix, 16) ^ 0x80000000) / (float)(amount_1 + amount_1);
                    *((float *)&value_8 + 1) = amount_2;
                    normalize_vector4_3 = v_movlhps((Vec128)0, (Vec128)value_8);
                    *(double *)normalize_vector4_3.m128_u64 =
                        AS(double, normalize_vector4(AS(vec_f4, *(double *)normalize_vector4_3.m128_u64)));
                }
                multiply_quaternions(AS(vec_f4, normalize_vector4_3), AS(vec_f4, normalize_vector4_9));
                normalize_vector4_12 = v_mulps(normalize_vector4_3, (Vec128)block_240d20);
                multiply_quaternions(AS(vec_f4, normalize_vector4_12), AS(vec_f4, (Vec128)block_2cda00));
                vector_59 = normalize_vector4_12;
                *(Vec128 *)vector_55.m256_f32 = v_blendps((Vec128)0, (Vec128)normalize_vector4_11, 7);
                vector_60 = *(Vec128 *)vector_55.m256_f32;
                *(uint128 *)&vector_53.m256_f32[4] = block_2414b0;
                check_bone_vertex_coverage(buffer_2);
                if (LOW32(dot_product_4d_3)) {
                    if (*(float *)&dive_pose_blend <= 0.0)
                        return;
                    value_10 = *pointer_3;
                    current_dive_pose_blend_2 = (uint32)dive_pose_blend;
                LABEL_49:
                    is_vertex_used_once_2 = is_vertex_used_once(buffer_2, value_10, value_9);
                    if (!is_vertex_used_once_2) {
                        vector_16 = vector_60;
                        current_dive_pose_blend = current_dive_pose_blend_2;
                        goto LABEL_53;
                    }
                    current_dive_pose_blend = current_dive_pose_blend_2;
                    LOW8(is_vertex_used_once_2) = 1;
                    is_vertex_used_once_3 = is_vertex_used_once_2;
                    vector_14.m128_i32[0] = current_dive_pose_blend_2;
                    vector_14.m128_i32[1] = current_dive_pose_blend_2;
                    vector_14.m128_i32[2] = current_dive_pose_blend_2;
                    vector_14.m128_i32[3] = current_dive_pose_blend_2;
                    vector_15.m128_i32[2] = movement_int_2cd9e8;
                    vector_15.m128_i32[0] = 0;
                    vector_15.m128_i32[1] = 0;
                    vector_15.m128_i32[3] = 0;
                    vector_62 = v_fmadd213ps(v_subps(vector_15, vector_60), vector_14, vector_60);
                LABEL_54:
                    normalize_vector4_5 = (Vec128)block_2414b0;
                    vector_17.m128_i32[0] = current_dive_pose_blend;
                    vector_17.m128_i32[1] = current_dive_pose_blend;
                    vector_17.m128_i32[2] = current_dive_pose_blend;
                    vector_17.m128_i32[3] = current_dive_pose_blend;
                    value_14 = 0;
                    current_dive_pose_blend_2 = current_dive_pose_blend;
                    vector_52 = vector_17;
                    while (1) {
                        if (value_14 == 17) {
                            normalize_vector4_11 = normalize_vector4_5;
                            vector_23 = v_mulps(normalize_vector4_9, (Vec128)block_240d20);
                            normalize_vector4_10 = vector_23;
                            *(double *)vector_23.m128_u64 =
                                AS(double, rotate_vector_by_quaternion(AS(vec_f4, *(double *)vector_23.m128_u64), AS(vec_f4, 0.0)));
                            normalize_vector4_12 = vector_23;
                            if (LOW32(dot_product_4d_3)) {
                                vector_24 = (Vec128)vector_62;
                                vector_25 = v_shufpd((Vec128)vector_62, (Vec128)vector_62, 1);
                                *(float *)vector_25.m128d_f64 = *(float *)vector_25.m128d_f64 + *(float *)&animations_int_2cd9f0;
                            } else {
                                vector_24 = (Vec128)vector_62;
                                vector_26 = (Vec128)0LL;
                                vector_63 = v_shufpd((Vec128)vector_62, (Vec128)vector_62, 1);
                                if ((uint8)is_vertex_used_once_3) {
                                    value_26 = 0;
                                    vector_61.m128_f32[0] = *(float *)&int_2cd9ec + -0.015;
                                    while (value_26 != 4) {
                                        normalize_vector4_14 = vector_26;
                                        accumulate_parent_bone_transform(buffer_2, value_43,
                                                                         *((int16 *)&((int64 *)&dive_pose_skeleton)[32] + value_26 + 1),
                                                                         buffer_4, (double *)normalize_vector4_8.m128_u64);
                                        dot_product_4d_2 =
                                            dot_product_4d(AS(vec_f4, normalize_vector4_8), AS(vec_f4, normalize_vector4_12));
                                        vector_24 = (Vec128)vector_62;
                                        ++value_26;
                                        amount_3 = vector_61.m128_f32[0] - dot_product_4d_2;
                                        vector_27 = (Vec128)vector_61.m128_u32[0];
                                        vector_27.m128_f32[0] = amount_3 - *(float *)vector_63.m128d_f64;
                                        vector_28 = (Vec128)0x3E19999Au;
                                        vector_28.m128_i32[0] = minf(0.15000001, amount_3 - *(float *)vector_63.m128d_f64);
                                        vector_26 = (Vec128)v_blendvps(vector_28, (Vec128)normalize_vector4_14,
                                                                       v_cmpltss(vector_27, (Vec128)normalize_vector4_14));
                                        animations_int_2cd9f0 = LOW32(vector_26.m128d_f64[0]);
                                    }
                                    pointer_3 = (uint16 *)vector_64.m128_u64[0];
                                }
                                vector_25 = vector_26;
                                *(float *)&animations_int_2cd9f0 = *(float *)vector_26.m128d_f64 * *(float *)&current_dive_pose_blend_2;
                                *(float *)vector_25.m128d_f64 =
                                    (float)(*(float *)vector_26.m128d_f64 * *(float *)&current_dive_pose_blend_2) +
                                    *(float *)vector_63.m128d_f64;
                            }
                            value_27 = value_43;
                            normalize_vector4_14 = vector_25;
                            value_28 = LOW32(vector_25.m128d_f64[0]);
                            vector_29 = (Vec128)vector_24;
                            vector_29.m128_i32[2] = value_28;
                            if ((uint8)is_vertex_used_once_3) {
                                value_29 = value_42;
                                value_30 = *pointer_3 & 0x7FFF;
                                *(uint32 *)(value_42 + 4 * value_30 + 8) = value_28;
                                *(double *)(value_29 + 4 * value_30) = vector_24.m128d_f64[0];
                            }
                            vector_64 = vector_29;
                            normalize_vector4_7 = normalize_vector4_9;
                            multiply_quaternions(AS(vec_f4, normalize_vector4_9), AS(vec_f4, (Vec128)normalize_vector4_11));
                            multiply_quaternions(AS(vec_f4, normalize_vector4_7), AS(vec_f4, normalize_vector4_10));
                            vector_54 = normalize_vector4_7;
                            *(Vec128 *)&vector_55.m256_f32[4] = v_subps(vector_64, vector_60);
                            apply_pose_to_cloth_pieces(buffer_2, vector_58.m128_i64[0], value_27, normalize_vector4_13.m128_u32[0],
                                                       &vector_44);
                            if (LOW32(dot_product_4d_3)) {
                                if ((uint32)long_2cd9d4) {
                                    value_31 = value_42;
                                    value_32 = 0;
                                    value_33 = 0;
                                    while (value_32 != 56) {
                                        value_34 = value_32 - 28;
                                        if (value_32 < 0x1C)
                                            value_34 = value_32;
                                        if (*((uint8 *)&dive_pose_state[37] + value_32 + 2) && value_34 <= 8)
                                            *(uint128 *)(value_31 +
                                                         4LL * (pointer_3[5 * *((int16 *)&dive_pose_state[23] + value_32 + 1) + 1] &
                                                                0x7FFF)) = *(uint128 *)&dive_pose_state[value_33 + 48];
                                        ++value_32;
                                        value_33 += 2;
                                    }
                                }
                                ++HIGH32(long_2cd9d4);
                            } else {
                                pointer_12 = (double *)&vector_56;
                                pointer_13 = (uint64 *)&animations_data_2cda98;
                                value_35 = 0;
                                wide_1 = *(uint128 *)(value_42 + 4 * value_41);
                                value_36 = 2 * (cloth_save_ring_index++ & 0x7Fu);
                                *(uint128 *)&flip_pose_data[value_36 + 6] = wide_1;
                                LOW32(vector_63.m128d_f64[0]) = body_pose_blend_weights;
                                vector_61 = (Vec128) * ((uint64 *)&body_pose_blend_weights + 1);
                                *(float *)&value_42 = *(float *)&int_2cd9ec - *(float *)normalize_vector4_14.m128d_f64;
                                LOW32(wide_1) = -1082130432;
                                DWORD1(wide_1) = -1082130432;
                                *((uint64 *)&body_pose_blend_weights + 1) = wide_1;
                                vector_58 = v_subps(buffer_5[1], buffer_5[0]);
                                while (value_35 != 4) {
                                    amount_4 = *(float *)&dive_pose_blend;
                                    if (value_35 >= 2)
                                        amount_4 = *(float *)&dive_pose_blend * *(float *)&int_2cd9e4;
                                    *(float *)&body_pose_blend_weights = amount_4;
                                    value_37 = value_35 & 1;
                                    if ((*((uint8 *)&dive_pose_state[37] + 28 * value_37 + 4) &
                                         (uint8)(*((uint8 *)&dive_pose_state[37] + 28 * value_37 + 2) &
                                                 *((uint8 *)&dive_pose_state[37] + 28 * value_37 + 3))) != 0 &&
                                        amount_4 > 0.0) {
                                        if (value_35 > 1) {
                                            value_38 = value_35 & 1;
                                            vector_34.m128_i32[0] = 1056964608;
                                            vector_34.m128_i32[1] = 1056964608;
                                            vector_34.m128_i32[2] = 1056964608;
                                            vector_34.m128_i32[3] = 1056964608;
                                            value_39 = value_35 & 1;
                                            vector_35 = v_fmadd213ps(v_addps(vector_56, vector_57), vector_34, buffer_5[value_39]);
                                            vector_34.m128_u64[1] = *(uint64 *)&normalize_vector4_11.m128d_f64[1];
                                            normalize_vector4_13 = vector_35;
                                            vector_64 = (Vec128)buffer_1[value_39];
                                            *(double *)vector_34.m128_u64 =
                                                AS(double, rotate_vector_by_quaternion(AS(vec_f4, normalize_vector4_11.m128d_f64[0]),
                                                                                       AS(vec_f4, *(double *)vector_64.m128_u64)));
                                            vector_64 = v_addps(vector_34, vector_64);
                                            if ((value_35 & 1) != 0) {
                                                accumulate_parent_bone_transform(buffer_2, value_43, LOW_INT16(ymmword_2CDC0A.m256_f32[1]),
                                                                                 buffer_4, (double *)normalize_vector4_8.m128_u64);
                                                normalize_vector4_13 = v_addps(vector_58, normalize_vector4_8);
                                            }
                                        } else {
                                            accumulate_parent_bone_transform(buffer_2, value_43, SWORD1(dive_pose_state[7 * value_37 + 23]),
                                                                             buffer_4, pointer_12);
                                            vector_30 = (Vec128) * ((uint32 *)pointer_13 - 7);
                                            normalize_vector4_13 = *(Vec128 *)pointer_12;
                                            vector_31 = v_shufps(vector_30, (Vec128) * (pointer_13 - 3), 76);
                                            *(uint64 *)&amount_5 = v_shufps(vector_31, vector_31, 120).m128_u64[0];
                                            vector_31.m128_u64[1] = vector_59.m128_u64[1];
                                            *(double *)vector_31.m128_u64 =
                                                AS(double, rotate_vector_by_quaternion(AS(vec_f4, *(double *)vector_59.m128_u64),
                                                                                       AS(vec_f4, amount_5)));
                                            vector_32 = (Vec128) * ((uint32 *)pointer_13 - 1);
                                            normalize_vector4_13 = v_addps(vector_31, normalize_vector4_13);
                                            vector_33 = v_shufps(vector_32, (Vec128)*pointer_13, 76);
                                            *(uint64 *)&amount_6 = v_shufps(vector_33, vector_33, 120).m128_u64[0];
                                            vector_33.m128_u64[1] = vector_59.m128_u64[1];
                                            *(double *)vector_33.m128_u64 =
                                                AS(double, rotate_vector_by_quaternion(AS(vec_f4, *(double *)vector_59.m128_u64),
                                                                                       AS(vec_f4, amount_6)));
                                            vector_64 = vector_33;
                                            value_38 = value_35;
                                        }
                                        value_40 = value_38;
                                        LOW32(normalize_vector4_14.m128d_f64[0]) = dot_product_4d(
                                            AS(vec_f4, *(Vec128 *)((char *)&vector_56 + value_40 * 16)), AS(vec_f4, normalize_vector4_12));
                                        dot_product_4d_3 =
                                            dot_product_4d(AS(vec_f4, normalize_vector4_13), AS(vec_f4, normalize_vector4_12));
                                        vector_36.m128_u64[1] = normalize_vector4_10.m128_u64[1];
                                        *(double *)vector_36.m128_u64 =
                                            AS(double, rotate_vector_by_quaternion(
                                                           AS(vec_f4, *(double *)normalize_vector4_10.m128_u64),
                                                           AS(vec_f4, *(double *)v_blendps((Vec128) * ((uint32 *)&animations_data_243698 +
                                                                                                       ((uint32)value_37 == 0)),
                                                                                           (Vec128)(*(int128 *)0x2412A0LL), 14)
                                                                           .m128_u64)));
                                        vector_37 = vector_36;
                                        vector_39 = (Vec128)LOW32(normalize_vector4_14.m128d_f64[0]);
                                        vector_39.m128_f32[0] = *(float *)normalize_vector4_14.m128d_f64 - *(float *)&value_42;
                                        vector_38 = vector_39;
                                        vector_38.m128_f32[0] =
                                            (float)(*(float *)normalize_vector4_14.m128d_f64 - *(float *)&value_42) / 0.40000001;
                                        vector_39.m128_u64[0] = 0;
                                        if (value_35 >= 2)
                                            vector_39 = (Vec128)buffer_3[value_40];
                                        vector_40 = (Vec128)0x3F800000u;
                                        vector_40.m128_i32[0] = minf(1.0, vector_38.m128_f32[0]);
                                        vector_41.m128_f32[0] = v_andnps(v_cmpltss(vector_38, (Vec128)0), vector_40).m128_f32[0];
                                        vector_41.m128_i32[1] = vector_41.m128_i32[0];
                                        vector_41.m128_i32[2] = vector_41.m128_i32[0];
                                        vector_41.m128_i32[3] = vector_41.m128_i32[0];
                                        vector_42.m128_f32[0] = 1.0 - vector_41.m128_f32[0];
                                        vector_42.m128_f32[1] = 1.0 - vector_41.m128_f32[0];
                                        vector_42.m128_f32[2] = 1.0 - vector_41.m128_f32[0];
                                        vector_42.m128_f32[3] = 1.0 - vector_41.m128_f32[0];
                                        *(uint64 *)&amount_7 =
                                            v_fmadd213ps(vector_64, vector_41, v_mulps(vector_37, vector_42)).m128_u64[0];
                                        vector_43.m128_i32[0] = maxf(*(float *)&value_42 - dot_product_4d_3, 0.0);
                                        vector_43.m128_i32[1] = vector_43.m128_i32[0];
                                        vector_43.m128_i32[2] = vector_43.m128_i32[0];
                                        vector_43.m128_i32[3] = vector_43.m128_i32[0];
                                        turn_leg_bones_for_flip(
                                            buffer_2, value_43, value_35 & 1, AS(vec_f4, *(double *)vector_39.m128_u64),
                                            AS(vec_f4,
                                               *(double *)v_fmadd132ps(vector_43, normalize_vector4_13, normalize_vector4_12).m128_u64),
                                            AS(vec_f4, amount_7));
                                    } else {
                                        int_2cd9dc += (*((uint8 *)&dive_pose_state[37] + 28 * value_37 + 4) &
                                                       (uint8)(*((uint8 *)&dive_pose_state[37] + 28 * value_37 + 2) &
                                                               *((uint8 *)&dive_pose_state[37] + 28 * value_37 + 3))) == 0;
                                    }
                                    ++value_35;
                                    pointer_12 += 2;
                                    pointer_13 = (uint64 *)((char *)pointer_13 - 12);
                                }
                                LOW32(long_2cd9d4) = long_2cd9d4 + 1;
                                LOW32(body_pose_blend_weights) = LOW32(vector_63.m128d_f64[0]);
                                *((uint64 *)&body_pose_blend_weights + 1) = vector_61.m128_u64[0];
                            }
                            return;
                        }
                        value_15 = *((int16 *)&((int64 *)&dive_pose_skeleton)[29] + value_14);
                        if (value_15 >= 0) {
                            pointer_9 = pointer_3;
                            normalize_vector4_11 = normalize_vector4_5;
                            *(uint64 *)&normalize_vector4_14.m128d_f64[0] = animations_data_265830[2 * value_14 + 1];
                            value_16 = 5LL * (uint32)value_15;
                            value_17 = pointer_3[value_16 + 1];
                            if (!(uint32)is_vertex_used_once(buffer_2, value_17, value_9)) {
                                pointer_3 = pointer_9;
                                goto LABEL_66;
                            }
                            pointer_10 = &pointer_9[value_16];
                            value_18 = (uint32)(80 * value_15);
                            value_19 = value_42;
                            LOW32(vector_44.m256_f32[(uint32)value_15 >> 5]) |= 1 << value_15;
                            value_20 = value_43;
                            value_21 = *pointer_10;
                            value_22 = value_19 + 4LL * (value_17 & 0x7FFF);
                            normalize_vector4_10.m128_u64[0] = value_22;
                            *(uint64 *)&vector_63.m128d_f64[0] = value_43 + value_18;
                            value_23 = value_19 + 4LL * (value_21 & 0x7FFF);
                            normalize_vector4_5.m128d_f64[0] =
                                ((int128 (*)())fill_missing_vector_parts)(value_22, value_43 + value_18, normalize_vector4_5.m128d_f64[0]);
                            normalize_vector4_5.m128d_f64[0] = AS(double, normalize_vector4(AS(vec_f4, normalize_vector4_5.m128d_f64[0])));
                            pointer_11 = (uint64 *)(value_20 + value_18 + 16);
                            normalize_vector4_12 = (Vec128)normalize_vector4_5;
                            value_24 = value_23;
                            normalize_vector4_5.m128d_f64[0] =
                                ((int128 (*)())fill_missing_vector_parts)(value_23, pointer_11, normalize_vector4_5.m128d_f64[0]);
                            vector_61 = (Vec128)normalize_vector4_5;
                            vector_18 = (Vec128)vector_59;
                            if (value_14 >= 2) {
                                vector_19 = v_shufps(v_blendps((Vec128) * ((uint32 *)&((int64 *)&dive_pose_skeleton)[10] +
                                                                           3 * *(uint64 *)&normalize_vector4_14.m128d_f64[0]),
                                                               (Vec128)block_2414b0, 12),
                                                     (Vec128) * (uint64 *)((char *)&((int64 *)&dive_pose_skeleton)[10] +
                                                                           12 * *(uint64 *)&normalize_vector4_14.m128d_f64[0] + 4),
                                                     76);
                                vector_18 = (Vec128)v_shufps(vector_19, vector_19, 120);
                                vector_18.m128d_f64[0] = AS(double, normalize_vector4(AS(vec_f4, vector_18.m128d_f64[0])));
                            }
                            normalize_vector4_14 = vector_18;
                            vector_20 = **(Vec128 **)&vector_63.m128d_f64[0];
                            *(double *)vector_20.m128_u64 = AS(double, normalize_vector4(AS(vec_f4, **(double **)&vector_63.m128d_f64[0])));
                            normalize_vector4_6 = vector_20;
                            vector_20.m128_u64[0] = *(uint64 *)&normalize_vector4_14.m128d_f64[0];
                            multiply_quaternions(AS(vec_f4, (Vec128)normalize_vector4_14), AS(vec_f4, normalize_vector4_6));
                            *(uint64 *)&normalize_vector4_5.m128d_f64[1] = normalize_vector4_12.m128_u64[1];
                            normalize_vector4_5.m128d_f64[0] =
                                ((double (*)())slerp_quaternions)(*(double *)normalize_vector4_12.m128_u64, *(double *)vector_20.m128_u64);
                            if (!value_14) {
                                normalize_vector4_14 = normalize_vector4_5;
                                multiply_quaternions(AS(vec_f4, (Vec128)normalize_vector4_5),
                                                     AS(vec_f4, v_mulps(normalize_vector4_12, (Vec128)block_240d20)));
                                normalize_vector4_5.m128d_f64[0] =
                                    AS(double, normalize_vector4(AS(vec_f4, normalize_vector4_5.m128d_f64[0])));
                                pointer_3 = (uint16 *)vector_64.m128_u64[0];
                                *(Vec128 *)&vector_53.m256_f32[4] = normalize_vector4_5;
                                *(Vec128 *)normalize_vector4_10.m128_u64[0] = normalize_vector4_14;
                            LABEL_64:
                                value_25 = *pointer_10;
                                normalize_vector4_11 = normalize_vector4_5;
                                if ((uint32)is_vertex_used_once(buffer_2, value_25, value_9)) {
                                    vector_21 = (Vec128)*pointer_11;
                                    vector_21.m128_i32[2] = *((uint32 *)pointer_11 + 2);
                                    vector_22 = v_fmadd132ps(v_subps(vector_21, vector_61), vector_61, vector_52);
                                    AT(uint32, value_24, 8) = vector_22.m128_i32[2];
                                    *(uint64 *)value_24 = vector_22.m128_u64[0];
                                }
                            LABEL_66:
                                normalize_vector4_5 = normalize_vector4_11;
                                goto LABEL_67;
                            }
                            pointer_3 = (uint16 *)vector_64.m128_u64[0];
                            *(Vec128 *)normalize_vector4_10.m128_u64[0] = normalize_vector4_5;
                            normalize_vector4_5 = normalize_vector4_11;
                            if (value_14 <= 1)
                                goto LABEL_64;
                        }
                    LABEL_67:
                        ++value_14;
                    }
                }
                pointer_4 = &ymmword_2CDC0A.m256_f32[1];
                value_11 = 0;
                while (value_11 != 32) {
                    accumulate_parent_bone_transform(buffer_2, value_2, *((int16 *)pointer_4 - 2), (double *)&buffer_3[value_11 / 0x10],
                                                     (double *)&vector_56.m128_u64[value_11 / 8]);
                    pointer_5 = (Vec128 *)&buffer_1[value_11 / 0x10];
                    accumulate_parent_bone_transform(buffer_2, value_2, *((int16 *)pointer_4 - 1), (double *)&buffer_3[value_11 / 0x10],
                                                     (double *)&buffer_1[value_11 / 0x10]);
                    pointer_6 = &buffer_5[value_11 / 0x10];
                    accumulate_parent_bone_transform(buffer_2, value_43, *(int16 *)pointer_4, (double *)&buffer_3[value_11 / 0x10],
                                                     (double *)buffer_5[value_11 / 0x10].m128_u64);
                    pointer_7 = (Vec128 *)((char *)&vector_56 + value_11);
                    vector_3.m128_i32[0] = -1090519040;
                    vector_3.m128_i32[1] = -1090519040;
                    vector_3.m128_i32[2] = -1090519040;
                    vector_3.m128_i32[3] = -1090519040;
                    pointer_4 += 14;
                    value_11 += 16LL;
                    vector_4 = v_addps(*pointer_7, *pointer_6);
                    value_2 = value_43;
                    *pointer_5 = v_fmadd213ps(vector_4, vector_3, *pointer_5);
                }
                vector_5 = (Vec128)normalize_vector4_12;
                multiply_quaternions(AS(vec_f4, normalize_vector4_12), AS(vec_f4, (Vec128)dive_target_position));
                vector_5.m128d_f64[0] = AS(double, normalize_vector4(AS(vec_f4, vector_5.m128d_f64[0])));
                normalize_vector4_14 = vector_5;
                vector_6.m128_i32[0] = 1056964608;
                vector_6.m128_i32[1] = 1056964608;
                vector_6.m128_i32[2] = 1056964608;
                vector_6.m128_i32[3] = 1056964608;
                value_12 = int_2cdae0;
                value_13 = 0;
                normalize_vector4_11 = (Vec128)v_mulps((Vec128)vector_5, (Vec128)block_240d20);
                normalize_vector4_10 = v_mulps(v_addps(vector_56, vector_57), vector_6);
                while (1) {
                    if (value_13 == 32) {
                        current_dive_pose_blend = (uint32)dive_pose_blend;
                        pointer_3 = (uint16 *)vector_64.m128_u64[0];
                        if (*(float *)&dive_pose_blend <= 0.0)
                            return;
                        value_10 = *(uint16 *)vector_64.m128_u64[0];
                        if (*(int16 *)vector_64.m128_u64[0] >= 0) {
                            current_dive_pose_blend_2 = (uint32)dive_pose_blend;
                            goto LABEL_49;
                        }
                        vector_16 = vector_60;
                    LABEL_53:
                        is_vertex_used_once_3 = 0;
                        vector_62 = vector_16;
                        goto LABEL_54;
                    }
                    vector_7 = v_subps(buffer_5[value_13 / 0x10], normalize_vector4_10);
                    buffer_5[value_13 / 0x10] = vector_7;
                    if (value_12) {
                        *((uint64 *)&rotate_vector + 1) = *(uint64 *)&normalize_vector4_11.m128d_f64[1];
                        *(double *)&rotate_vector = AS(double, rotate_vector_by_quaternion(AS(vec_f4, normalize_vector4_11.m128d_f64[0]),
                                                                                           AS(vec_f4, *(double *)vector_7.m128_u64)));
                        normalize_vector4_4 = (Vec128)buffer_3[value_13 / 0x10];
                        *(uint128 *)&((int64 *)&dive_pose_skeleton)[value_13 / 8 + 38] = rotate_vector;
                        vector_8 = normalize_vector4_11;
                        multiply_quaternions(AS(vec_f4, (Vec128)normalize_vector4_11), AS(vec_f4, normalize_vector4_4));
                        vector_9 = normalize_vector4_11;
                        pointer_8 = &block_2cdb10;
                        current_dive_start_rotation = buffer_1;
                        current_dive_start_rotation_2 = &dive_start_rotation;
                    } else {
                        vector_10.m128_u64[1] = *(uint64 *)&normalize_vector4_14.m128d_f64[1];
                        *(double *)vector_10.m128_u64 = AS(
                            double, rotate_vector_by_quaternion(AS(vec_f4, normalize_vector4_14.m128d_f64[0]),
                                                                AS(vec_f4, *(double *)&((int64 *)&dive_pose_skeleton)[value_13 / 8 + 38])));
                        buffer_5[value_13 / 0x10] = vector_10;
                        normalize_vector4_12 = *(Vec128 *)&((int64 *)&dive_pose_skeleton)[value_13 / 8 + 42];
                        vector_11 = normalize_vector4_12;
                        vector_11.m128_f32[0] = dot_product_4d(AS(vec_f4, normalize_vector4_12), AS(vec_f4, normalize_vector4_12));
                        vector_12 = vector_11;
                        vector_8 = (Vec128)0LL;
                        pointer_8 = (Vec256 *)buffer_3;
                        current_dive_start_rotation = &dive_start_rotation;
                        current_dive_start_rotation_2 = buffer_1;
                        vector_13 = normalize_vector4_14;
                        if (vector_12.m128_f32[0] <= 0.0)
                            goto LABEL_45;
                        vector_8 = normalize_vector4_14;
                        multiply_quaternions(AS(vec_f4, (Vec128)normalize_vector4_14), AS(vec_f4, normalize_vector4_12));
                        vector_9 = normalize_vector4_14;
                        current_dive_start_rotation = &dive_start_rotation;
                    }
                    normalize_vector4_12 = (Vec128)vector_9;
                    vector_8.m128d_f64[0] = AS(double, normalize_vector4(AS(vec_f4, vector_8.m128d_f64[0])));
                    vector_13 = (Vec128)normalize_vector4_12;
                LABEL_45:
                    *(Vec128 *)&pointer_8->m256_f32[value_13 / 4] = vector_8;
                    *((uint64 *)&rotate_vector_2 + 1) = *(uint64 *)&vector_13.m128d_f64[1];
                    *(double *)&rotate_vector_2 =
                        AS(double, rotate_vector_by_quaternion(AS(vec_f4, vector_13.m128d_f64[0]),
                                                               AS(vec_f4, *(double *)&current_dive_start_rotation[value_13 / 0x10])));
                    current_dive_start_rotation_2[value_13 / 0x10] = rotate_vector_2;
                    value_13 += 16LL;
                }
            }
        }
    }
}

// Returns the highest vertex index used by a list of triangles.
int64 find_highest_vertex_index(int64 arg_1, uint32 arg_2) {
    Vec128 vector_1;
    int64 value_1, result, i, j;
    uint32 value_2;
    uint64 value_3;
    int value_4;

    vector_1 = v_pbroadcastw((Vec128)0x7FFFu);
    value_1 = arg_2;
    result = 0;
    for (i = 0; i != value_1; ++i) {
        value_3 = v_pmovzxwd((Vec128)(*(uint32 *)(arg_1 + 10 * i) & *(uint128 *)&vector_1)).m128i_u64[0];
        value_4 = *(uint16 *)(arg_1 + 10 * i + 4) & 0x7FFF;
        for (j = 0; j != 3; ++j) {
            value_2 = *((uint32 *)&value_3 + j) + 4;
            if (value_2 > (uint32)result)
                result = value_2;
        }
    }
    return result;
}

// Probably: marks which of the 56 tracked bones have usable cloth vertex data.
int64 *check_bone_vertex_coverage(int64 text) {
    int64 value_1, value_5, j, value_6, k, m, value_8, n;
    int16 value_2, value_9;
    int value_3, value_12;
    uint32 i, value_4, value_7;
    Vec128 vector_1;
    bool value_10;
    uint64 value_11;
    Vec256 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8;
    int128 wide_1;
    int64 *result;

    value_1 = 0;
    result = &dive_pose_state;
    memset(&vector_5, 0, sizeof(vector_5));
    memset(&vector_4, 0, sizeof(vector_4));
    memset(&vector_3, 0, sizeof(vector_3));
    memset(&vector_2, 0, sizeof(vector_2));
    wide_1 = 0u;
    memset(&vector_8, 0, sizeof(vector_8));
    memset(&vector_7, 0, sizeof(vector_7));
    memset(&vector_6, 0, sizeof(vector_6));
    while (value_1 != 56) {
        value_2 = *((uint16 *)&dive_pose_state + value_1 + 93);
        if (value_2 >= 0) {
            value_3 = *(uint16 *)(AT(uint64, text, 8) + 10LL * (uint16)value_2 + 2);
            for (i = 0; i < 4; i += 3) {
                value_4 = value_3 + i;
                LOW32(vector_2.m256_f32[(value_4 >> 7) & 0x1F]) |= 1 << ((uint8)value_4 >> 2);
            }
        }
        ++value_1;
    }
    vector_1 = v_pbroadcastw((Vec128)0x7FFFu);
    value_5 = AT(uint32, text, 16);
    for (j = 0; j != value_5; ++j) {
        value_6 = AT(uint64, text, 8);
        value_11 = v_pmovzxwd((Vec128)(*(uint32 *)(value_6 + 10 * j) & *(uint128 *)&vector_1)).m128i_u64[0];
        value_12 = *(uint16 *)(value_6 + 10 * j + 4) & 0x7FFF;
        for (k = 0; k != 3; ++k) {
            value_7 = *((uint32 *)&value_11 + k);
            if ((((uint8)(LOW32(vector_2.m256_f32[(value_7 >> 7) & 0x1F]) >> ((uint8)value_7 >> 2)) |
                  (uint8)(LOW32(vector_2.m256_f32[((value_7 + 3) >> 7) & 0x1F]) >> ((uint8)(value_7 + 3) >> 2))) &
                 1) != 0) {
                for (m = 0; m != 56; ++m) {
                    value_8 = *((int16 *)&dive_pose_state + m + 93);
                    value_9 = value_8 >= 0 && (*(uint16 *)(value_6 + 10 * value_8 + 2) & 0x7FFF) - value_7 + 3 < 7;
                    *((uint16 *)vector_6.m256_f32 + m) += value_9;
                }
            }
        }
    }
    for (n = 0; n != 56; ++n) {
        if (*((uint16 *)vector_6.m256_f32 + n) == 1) {
            value_10 = 1;
            if (!AT(uint32, text, 20))
                value_10 = *(uint16 *)(AT(uint64, text, 8) + 10LL * *((int16 *)&dive_pose_state + n + 93) + 2) >= 0;
        } else {
            value_10 = 0;
        }
        *((uint8 *)&dive_pose_state + n + 298) = value_10;
    }
    return result;
}

// Checks that a cloth vertex appears in only one nearby triangle corner.
int64 is_vertex_used_once(int64 arg_1, uint32 arg_2, int64 arg_3) {
    int64 value_1, result;
    int value_2;

    value_1 = 0;
    value_2 = 0;
    while (10LL * AT(uint32, arg_1, 16) != value_1) {
        value_2 += ((arg_2 & 0x7FFF) + 3 - (*(uint16 *)(AT(uint64, arg_1, 8) + value_1 + 2) & 0x7FFF) < 7) +
                   ((arg_2 & 0x7FFF) + 3 - (*(uint16 *)(AT(uint64, arg_1, 8) + value_1 + 4) & 0x7FFF) < 7) +
                   ((arg_2 & 0x7FFF) + 3 - (*(uint16 *)(AT(uint64, arg_1, 8) + value_1) & 0x7FFF) < 7);
        value_1 += 10;
    }
    result = 0;
    if (value_2 == 1)
        return (AT(uint32, arg_1, 20) != 0) | (uint8)(arg_2 < 0x8000);
    return result;
}

// Poses the vertices of every extra cloth piece of a character.
int64 apply_pose_to_cloth_pieces(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4, int64 text) {
    int64 result, value_1, value_3, is_valid, value_5, value_8, value_10, value_12;
    uint64 value_2, value_13, value_14;
    uint32 value_4, i, value_6, value_7, value_15, value_16;
    int value_9, value_11;
    int128 *is_valid_2;

    result = AT(uint32, arg_2, 20);
    if ((uint32)result <= 0x30) {
        value_14 = (uint32)result;
        result = arg_4;
        value_1 = AT(uint64, arg_2, 408);
        value_2 = 1;
        value_16 = arg_4;
        while (1) {
            if (value_2 >= value_14)
                return result;
            result = is_valid_pointer(value_1);
            if (!(uint32)result)
                return result;
            value_3 = *(uint64 *)(arg_2 + (uint32)(8 * value_2) + 24);
            is_valid = (uint32)is_valid_pointer(value_3) ? AT(uint64, value_3, 40) : 0LL;
            result = is_valid_pointer(is_valid);
            if (!(uint32)result)
                return result;
            if (!AT(uint16, value_3, 108))
                return result;
            result = AT(uint32, arg_1, 16) - value_16;
            if ((uint32)result < AT(uint16, value_3, 108))
                return result;
            value_4 = arg_4;
            value_13 = value_2;
            value_5 = AT(uint16, value_3, 108);
            value_15 = AT(uint16, value_3, 108);
            for (i = value_16; value_5-- != 0; ++i) {
                value_6 = *(int16 *)(value_1 + 2LL * (i - arg_4));
                value_7 = *(uint16 *)(value_1 + 2LL * (i - arg_4));
                if (value_4 <= value_6 || (int)value_6 <= 0) {
                    if (*(uint16 *)(value_1 + 2LL * (i - arg_4)))
                        goto LABEL_20;
                    value_12 = arg_1;
                    value_6 = i;
                    is_valid_2 = (int128 *)is_valid;
                    value_9 = 0;
                    goto LABEL_19;
                }
                value_8 = 80LL * value_6;
                value_9 = *(int16 *)(arg_3 + value_8 + 70);
                if (value_9 <= 0) {
                    value_10 = (uint16)value_6 >> 5;
                    value_11 = *(uint32 *)(text + 4 * value_10);
                    if (!_bittest(&value_11, value_7)) {
                        is_valid_2 = (int128 *)(arg_3 + value_8);
                        *(uint32 *)(text + 4 * value_10) = (1 << value_7) | value_11;
                        value_12 = arg_1;
                    LABEL_19:
                        flip_cloth_vertex_pair(value_12, value_6, is_valid_2, value_9, 0);
                        value_4 = arg_4;
                    }
                }
            LABEL_20:
                is_valid += 80;
            }
            result = value_15;
            value_16 += value_15;
            value_2 = value_13 + 1;
        }
    }
    return result;
}

// Turns one cloth particle's position and rotation into the flipped pose.
int64 flip_cloth_vertex_pair(int64 arg_1, uint32 arg_2, int128 *pointer_1, int arg_3, uint32 *pointer_2) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12;
    int64 value_1, value_2, value_4, result, value_5, value_6, value_7;
    uint32 value_3, value_8;
    float dot_product_4d_2, amount_1;
    double normalize_vector4_2, multiply_quaternions_2, normalize_vector4_3, normalize_vector4_4;
    double buffer_1[3];
    double *pointer_3;

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    value_6 = 0;
    value_1 = AT(uint64, arg_1, 8);
    value_2 = 10LL * arg_2;
    value_3 = *(uint16 *)(value_1 + value_2 + 2);
    value_8 = AT(uint16, value_1, value_2);
    value_4 = *(uint64 *)arg_1 + 4LL * (value_8 & 0x7FFF);
    pointer_3 = (double *)(*(uint64 *)arg_1 + 4LL * (value_3 & 0x7FFF));
    *(double *)vector_1.m128_u64 = ((int128 (*)())fill_missing_vector_parts)(pointer_3, pointer_1);
    vector_11 = vector_1;
    *(double *)vector_1.m128_u64 = ((int128 (*)())fill_missing_vector_parts)(value_4, pointer_1 + 1);
    vector_9 = vector_1;
    if (!pointer_2 || *(float *)&flip_pose_weight > 0.0) {
        amount_1 = *(float *)&flip_pose_weight;
        result = ((int64 (*)())was_quaternion_written_recently)(AS(vec_f4, *pointer_3));
        if (!(uint32)result) {
            dot_product_4d_2 =
                ((float (*)())dot_product_4d)(AS(vec_f4, *(double *)vector_11.m128_u64), AS(vec_f4, *(double *)vector_11.m128_u64));
            if (dot_product_4d_2 > 0.98000002 && dot_product_4d_2 < 1.02) {
                result = ((int64 (*)())is_vertex_used_once)(arg_1, value_3, value_5);
                if ((uint32)result) {
                    if (pointer_2) {
                        vector_2 = v_shufps(v_blendps((Vec128)*pointer_2, (Vec128)(*(int128 *)0x2414B0LL), 12),
                                            (Vec128)AT(uint64, pointer_2, 1), 76);
                        normalize_vector4_4 = AS(
                            double, ((vec_f4 (*)())normalize_vector4)(AS(vec_f4, *(double *)v_shufps(vector_2, vector_2, 120).m128_u64)));
                        normalize_vector4_2 = AS(double, ((vec_f4 (*)())normalize_vector4)(AS(vec_f4, *(double *)pointer_1)));
                        multiply_quaternions_2 = AS(
                            double, ((double (*)())multiply_quaternions)(AS(vec_f4, normalize_vector4_4), AS(vec_f4, normalize_vector4_2)));
                        vector_3.m128_u64[1] = vector_11.m128_u64[1];
                        *(double *)vector_3.m128_u64 = ((double (*)())slerp_quaternions)(
                            AS(vec_f4, *(double *)vector_11.m128_u64), AS(vec_f4, multiply_quaternions_2), AS(vec_f4, amount_1));
                    } else {
                        vector_4 = AS(Vec128, 0u);
                        vector_5 = *(Vec128 *)(arg_1 + 16 * ((uint32)arg_3 >> 31) + 32);
                        if (arg_3 < 0)
                            vector_4 = AT(Vec128, arg_1, 64);
                        *(uint128 *)buffer_1 = *(uint128 *)(arg_1 + 16 * ((uint32)arg_3 >> 31) + 32);
                        *(double *)vector_5.m128_u64 =
                            AS(double, ((double (*)())multiply_quaternions)(AS(vec_f4, *(double *)vector_5.m128_u64),
                                                                            AS(vec_f4, *(double *)vector_11.m128_u64)));
                        vector_12 = vector_5;
                        *(double *)&vector_6.m128_u64[1] = buffer_1[1];
                        *(double *)vector_6.m128_u64 =
                            AS(double, rotate_vector_by_quaternion(AS(vec_f4, buffer_1[0]),
                                                                   AS(vec_f4, *(double *)v_subps(vector_9, vector_4).m128_u64)));
                        vector_7 = v_addps(vector_6, vector_4);
                        vector_8 = AS(Vec128, 0u);
                        if (arg_3 < 0)
                            vector_8 = AT(Vec128, arg_1, 80);
                        vector_10 = v_addps(vector_7, vector_8);
                        *(uint64 *)&normalize_vector4_3 = v_blendps(vector_10, (Vec128)0, 8).m128_u64[0];
                        if (dot_product_4d(AS(vec_f4, normalize_vector4_3), AS(vec_f4, normalize_vector4_3)) < 16.0) {
                            if ((uint32)is_vertex_used_once(arg_1, value_8, value_6)) {
                                AT(uint32, value_4, 8) = vector_10.m128_i32[2];
                                *(uint64 *)value_4 = vector_10.m128_u64[0];
                            }
                        }
                        vector_3 = vector_12;
                    }
                    *(double *)vector_3.m128_u64 = AS(double, normalize_vector4(AS(vec_f4, *(double *)vector_3.m128_u64)));
                    *(Vec128 *)pointer_3 = vector_3;
                    result = (int64)flip_pose_data;
                    value_7 = 2 * (cloth_save_ring_index++ & 0x7Fu);
                    *(Vec128 *)&flip_pose_data[value_7 + 6] = vector_3;
                }
            }
        }
    }
    return result;
}

// Adds a cloth object to a short list and sets its flag bit.
int64 track_posed_cloth_object(int *pointer_1, int64 arg_1) {
    int value_1;
    uint32 value_2;
    int64 value_3, value_4;
    signed char value_5, value_6;

    value_1 = *pointer_1;
    if (pointer_1[1] != *pointer_1) {
        pointer_1[1] = value_1;
        pointer_1[2] = 0;
    }
    value_2 = 0;
    if (value_1) {
        if ((uint32)is_valid_pointer(arg_1)) {
            if ((uint32)is_valid_pointer(AT(uint64, arg_1, 96))) {
                value_3 = (uint32)pointer_1[2];
                if (value_3 != 8) {
                    value_4 = 0;
                    while (value_3 != value_4) {
                        if (*(uint64 *)&pointer_1[2 * value_4++ + 4] == arg_1)
                            return 0;
                    }
                    pointer_1[2] = value_3 + 1;
                    *(uint64 *)&pointer_1[2 * value_3 + 4] = arg_1;
                    atomic_increment(&animations_int_2ce8ac);
                    value_5 = AT(uint8, arg_1, 519);
                    do {
                        value_6 = value_5;
                        value_5 = atomic_compare_exchange((volatile signed char *)(arg_1 + 519), value_5 | 0x10, value_5);
                    } while (value_6 != value_5);
                    return (value_5 & 0x10) == 0;
                }
            }
        }
    }
    return value_2;
}

// Carries the posed skeleton over to an extra drawable's bones and cloth.
int64 apply_emote_to_drawable_mesh(int64 arg_1, int64 arg_2, int64 *pointer_1, int64 arg_3, uint32 arg_4, uint64 arg_5, float amount_1,
                                   float amount_2) {
    uint32 value_1, value_4, value_16, value_58;
    int value_2, value_5, value_23, value_26, value_29, value_41, value_59;
    int64 value_3, value_6, value_8, value_9, value_12, value_13, value_14, value_15, value_17, value_18, value_19, value_20, value_21,
        value_22;
    int64 value_24, value_25, value_27, value_28, is_vertex_used_exactly_once_2, value_30, value_31, value_32, value_33, value_34, value_35,
        value_36, value_37, value_39;
    int64 value_40, value_43, value_46, value_47, value_48, value_49, value_51, value_52, value_53, value_54, value_55, i, value_56;
    uint64 value_7, k, value_42, value_45, value_50, value_57;
    uint16 value_10, value_44;
    int32 value_11;
    int128 wide_1;
    double dot_product_4d_2;
    float amount_3;
    char value_38;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_7, vector_8;
    Vec128 vector_6;
    char *text_1;
    char *text_2;
    double *pointer_2;
    char *j;
    uint16 *pointer_3;
    uint8 *pointer_4;
    int16 *pointer_5;
    uint64 buffer_1[6];
    char *text_3;

    value_1 = 0;
    if (arg_2) {
        value_56 = arg_1;
        value_2 = arg_2;
        *(float *)&i = amount_2;
        *(float *)&value_50 = amount_1;
        value_55 = arg_3;
        text_3 = (char *)arg_5;
        if ((uint32)is_valid_pointer(pointer_1) != 0 && arg_3 != 0 && arg_5 != 0 && arg_4 - 4096 >= 0xFFFFF001 && value_58 >= 4 &&
            arg_4 == *((uint32 *)pointer_1 + 117)) {
            value_3 = *pointer_1;
            value_4 = *((uint32 *)pointer_1 + 118);
            value_54 = *((uint32 *)pointer_1 + 5);
            value_52 = value_3;
            if (((uint8)is_valid_pointer(value_3) & (value_4 != 0)) == 1 && value_4 <= arg_4 && (uint32)(value_54 - 49) >= 0xFFFFFFD0) {
                vector_8.m128_u64[0] = 0;
                value_46 = value_4;
                value_51 = value_52 + 96LL * value_4 + 48;
                value_48 = value_56 + 235936;
                memset((Vec256 *)(value_56 + 235936), 0, value_4);
                value_5 = i;
                value_6 = value_55;
                value_49 = value_56 + 39328;
                value_7 = 0;
                vector_6 = v_pbroadcastw((Vec128)0x7FFFu);
                while (value_7 != value_54) {
                    value_8 = pointer_1[value_7 + 3];
                    vector_7.m128_u64[0] = value_7;
                    value_1 = 0;
                    if (!(uint32)is_valid_pointer(value_8))
                        return value_1;
                    value_9 = AT(uint64, value_8, 40);
                    value_10 = AT(uint16, value_8, 108);
                    value_53 = value_9;
                    if (!(uint32)is_valid_pointer(value_9))
                        return value_1;
                    if (!value_10)
                        return value_1;
                    value_11 = vector_8.m128_i32[0];
                    if (arg_4 - vector_8.m128_i32[0] < value_10 || !vector_7.m128_u64[0] && *((uint32 *)pointer_1 + 116) != value_10)
                        return value_1;
                    value_5 = i;
                    value_6 = value_55;
                    value_12 = value_48;
                    value_13 = value_10;
                    value_14 = 0;
                    value_47 = value_10;
                    while (value_14 != value_13) {
                        value_15 = (uint32)(value_11 + value_14);
                        value_16 = *(int16 *)(value_51 + 2 * value_15);
                        if (value_16 != -1) {
                            if ((uint32)value_46 <= value_16 || *(uint8 *)(value_12 + *(int16 *)(value_51 + 2 * value_15)))
                                return value_1;
                            *(uint8 *)(value_12 + *(int16 *)(value_51 + 2 * value_15)) = 1;
                            value_17 = 0;
                            wide_1 = *(uint32 *)(value_6 + 10 * value_15);
                            value_18 = value_53;
                            value_19 = value_49 + (int)(48 * value_16);
                            buffer_1[0] = v_pshufb((Vec128)(wide_1 & *(uint128 *)&vector_6), (Vec128)animations_block_2415f0).m128i_u64[0];
                            value_20 = 4;
                            while (value_17 != 2) {
                                value_21 = *((uint32 *)buffer_1 + value_17);
                                if ((int)value_21 + 4 > value_58)
                                    return value_1;
                                value_22 = 0;
                                text_1 = &text_3[4 * value_21];
                                while (value_20 != value_22) {
                                    value_23 = *(uint32 *)&text_1[4 * value_22];
                                    if (value_23 == -1)
                                        value_23 = *(uint32 *)(value_18 + 4 * value_22);
                                    if ((~value_23 & 0x7F800000) == 0)
                                        return value_1;
                                    *(uint32 *)(value_19 + 4 * value_22++) = value_23;
                                }
                                ++value_17;
                                --value_20;
                                value_18 += 16;
                                value_19 += 16;
                            }
                            value_6 = value_55;
                            value_11 = vector_8.m128_i32[0];
                            value_12 = value_48;
                        }
                        value_53 += 80;
                        value_13 = value_47;
                        ++value_14;
                    }
                    vector_8.m128_u64[0] = (uint32)value_10 + value_11;
                    value_7 = vector_7.m128_u64[0] + 1;
                }
                value_1 = 0;
                if (arg_4 == vector_8.m128_i32[0] && *pointer_1 == value_52) {
                    value_24 = value_56;
                    value_25 = value_56;
                    AT(uint32, value_56, 64) = value_5;
                    if ((uint32)find_single_triangle_vertices(value_25, value_6, arg_4, value_58)) {
                        value_26 = (int)pointer_1;
                        value_27 = value_24 + 240032;
                        if ((uint32)((int64 (*)())apply_emote_frame_to_skeleton)(value_24, value_2, value_26, value_59, value_49,
                                                                                 (int)value_24 + 240032, value_24 + 39264)) {
                            if (AT(uint64, value_24, 40) && AT(uint64, value_24, 8) && arg_4 == AT(uint32, value_56, 36) &&
                                (uint32)(AT(uint32, value_56, 52) - 97) >= 0xFFFFFFA1 && AT(int16, value_56, 2326) >= 0 &&
                                AT(uint32, value_56, 14676) <= 0x100u) {
                                text_2 = (char *)(value_57 - (uint64)text_3);
                                if (value_57 < (uint64)text_3)
                                    text_2 = &text_3[-value_57];
                                value_50 = 4 * value_58;
                                if ((uint64)text_2 >= value_50) {
                                    if ((uint32)find_single_triangle_vertices(value_56, value_55, arg_4, value_58)) {
                                        value_52 = value_56 + 2320;
                                        if (arg_4 > AT(int16, value_56, 2320) && !AT(uint32, value_56, 14676)) {
                                            value_28 = value_56;
                                            is_vertex_used_exactly_once_2 = is_vertex_used_exactly_once(
                                                value_56, *(uint16 *)(value_55 + 10LL * AT(int16, value_56, 2320)));
                                            value_29 = AT(uint32, value_28, 52);
                                            value_53 = is_vertex_used_exactly_once_2;
                                            pointer_2 = (double *)(value_28 + 2416);
                                            i = 0;
                                            LOW32(value_51) = value_29;
                                            value_54 = value_29 & (uint32) ~(value_29 >> 31);
                                            while (value_54 != i) {
                                                if (*((int16 *)pointer_2 - 45) >= 0) {
                                                    value_1 = 0;
                                                    if (arg_4 <= *((int16 *)pointer_2 - 48))
                                                        return value_1;
                                                    value_30 = *((int16 *)pointer_2 - 48);
                                                    if (!(uint32)do_floats_match_ignoring_nan(
                                                            (int64)&text_3[4 * (*(uint16 *)(value_55 + 10 * value_30 + 2LL * (i != 0)) &
                                                                                0x7FFF)],
                                                            (int64)pointer_2, (uint32)(i != 0) + 3) ||
                                                        i && AT(uint8, value_27, value_30) &&
                                                            (uint32)memcmp((uint64 *)pointer_2 - 2, pointer_2, 0x10u)) {
                                                        return value_1;
                                                    }
                                                    dot_product_4d_2 =
                                                        dot_product_4d(AS(vec_f4, *(pointer_2 - 2)), AS(vec_f4, *(pointer_2 - 2)));
                                                    if (i) {
                                                        if (*(float *)&dot_product_4d_2 <= 0.98000002)
                                                            return value_1;
                                                        amount_3 = 1.02;
                                                    } else {
                                                        amount_3 = 16.0;
                                                    }
                                                    if (amount_3 <= *(float *)&dot_product_4d_2)
                                                        return value_1;
                                                }
                                                ++i;
                                                pointer_2 += 16;
                                            }
                                            value_31 = 0;
                                            if (!(uint32)value_53) {
                                                vector_1 = v_mulps(AT(Vec128, value_56, 2384), (Vec128)block_240d20);
                                                *(double *)vector_1.m128_u64 =
                                                    AS(double, rotate_vector_by_quaternion(AS(vec_f4, *(double *)vector_1.m128_u64),
                                                                                           AS(vec_f4, AT(double, value_56, 39296))));
                                                vector_7 = vector_1;
                                                for (i = -4;; i += 2) {
                                                    value_40 = (uint32)value_31;
                                                    if (!i)
                                                        break;
                                                    value_1 = 0;
                                                    value_41 = *(int16 *)(value_56 + i + 132);
                                                    if (value_41 <= 0)
                                                        return value_1;
                                                    if ((int)value_51 <= value_41)
                                                        return value_1;
                                                    value_42 = (uint64)(uint32)value_41 << 7;
                                                    if (*(uint16 *)(value_52 + value_42 + 2))
                                                        return value_1;
                                                    pointer_5 = (int16 *)(value_52 + value_42);
                                                    value_43 = pointer_5[3];
                                                    if (value_43 >= 0) {
                                                        value_44 = *(uint16 *)(value_55 + 10LL * *pointer_5);
                                                        LOW32(value_54) = value_44;
                                                        if ((uint32)is_vertex_used_exactly_once(value_56, value_44)) {
                                                            vector_2.m128_u64[0] = *(uint64 *)(value_56 + 48 * value_43 + 39344);
                                                            vector_2.m128_i32[2] = *(uint32 *)(value_56 + 48 * value_43 + 39352);
                                                            vector_2.m128_i32[3] = 0;
                                                            vector_8 = vector_2;
                                                            vector_5 = vector_2;
                                                            if (!(uint32)do_floats_match_ignoring_nan((int64)&text_3[4 * (uint32)value_54],
                                                                                                      &vector_5, 3u))
                                                                return value_1;
                                                            vector_3.m128_i32[0] = AT(uint32, value_56, 39312);
                                                            vector_3.m128_i32[1] = vector_3.m128_i32[0];
                                                            vector_3.m128_i32[2] = vector_3.m128_i32[0];
                                                            vector_3.m128_i32[3] = vector_3.m128_i32[0];
                                                            vector_8 = v_fmadd213ps(
                                                                v_subps(v_addps(vector_7, *(Vec128 *)(value_56 + 8 * i + 39296)), vector_8),
                                                                vector_3, vector_8);
                                                            *(double *)vector_3.m128_u64 =
                                                                dot_product_4d(AS(vec_f4, *(double *)vector_8.m128_u64),
                                                                               AS(vec_f4, *(double *)vector_8.m128_u64));
                                                            if (vector_3.m128_f32[0] >= 16.0)
                                                                return value_1;
                                                            vector_4 = vector_8;
                                                            LOW32(value_31) = value_31 + 1;
                                                            *((uint32 *)&buffer_1[5] + value_40) = value_54;
                                                            *(Vec128 *)&buffer_1[2 * value_40] = vector_4;
                                                        }
                                                    }
                                                }
                                                value_31 = (uint32)value_31;
                                            }
                                            memcpy((uint128 *)value_57, text_3, value_50);
                                            value_32 = (uint32)value_53 ^ 1;
                                            for (j = (char *)((uint32)((uint32)value_32 << 7) + value_56 + 2320);; j += 128) {
                                                if (value_32 >= AT(int, value_56, 52)) {
                                                    value_34 = 4 * value_31;
                                                    for (k = 0; value_34 != k; k += 4LL) {
                                                        value_35 = *(uint32 *)((char *)&buffer_1[5] + k);
                                                        *(uint32 *)(value_57 + 4 * value_35 + 8) = buffer_1[k / 2 + 1];
                                                        value_36 = buffer_1[k / 2];
                                                        *(uint64 *)(value_57 + 4 * value_35) = value_36;
                                                    }
                                                    value_37 = 0;
                                                    pointer_4 = (uint8 *)(value_56 + 18860);
                                                    value_1 = 1;
                                                    while (value_37 < AT(int, value_56, 14676)) {
                                                        if (*((uint8 *)0x3B9A0LL + value_56 + value_37)) {
                                                            value_38 = *pointer_4;
                                                            if ((*pointer_4 & 1) != 0) {
                                                                *(uint128 *)(value_57 +
                                                                             4LL * (*(uint16 *)(value_55 +
                                                                                                10LL * *((int16 *)pointer_4 - 2) + 2) &
                                                                                    0x7FFF)) = *(uint128 *)(pointer_4 - 60);
                                                                value_38 = *pointer_4;
                                                            }
                                                            if ((value_38 & 2) != 0) {
                                                                value_39 =
                                                                    *(uint16 *)(value_55 + 10LL * *((int16 *)pointer_4 - 2)) & 0x7FFF;
                                                                *(uint32 *)(value_57 + 4 * value_39 + 8) = *((uint32 *)pointer_4 - 5);
                                                                *(uint64 *)(value_57 + 4 * value_39) = *(uint64 *)(pointer_4 - 28);
                                                            }
                                                        }
                                                        ++value_37;
                                                        pointer_4 += 80;
                                                    }
                                                    return value_1;
                                                }
                                                if (*((int16 *)j + 3) >= 0) {
                                                    value_33 = *(int16 *)j;
                                                    if (value_32) {
                                                        if (AT(uint8, value_27, value_33))
                                                            goto LABEL_73;
                                                        pointer_3 = (uint16 *)(value_55 + 10 * value_33 + 2);
                                                        value_45 = 16;
                                                    } else {
                                                        pointer_3 = (uint16 *)(value_55 + 10 * value_33);
                                                        value_45 = 12;
                                                    }
                                                    memcpy((uint128 *)(value_57 + 4LL * *pointer_3), j + 80, value_45);
                                                }
                                            LABEL_73:
                                                ++value_32;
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
    return value_1;
}

// Counts vertex use in triangles and marks which can be moved safely.
int64 find_single_triangle_vertices(int64 arg_1, int64 arg_2, uint32 arg_3, uint32 arg_4) {
    Vec128 vector_1;
    int64 value_1, value_2, value_3, i, j, value_5, value_8;
    int value_4, value_10;
    uint8 value_6;
    uint32 value_7;
    char is_vertex_used_exactly_once_2;
    uint64 value_9;
    int16 *pointer_1;

    vector_1 = v_pbroadcastw((Vec128)0x7FFFu);
    value_1 = arg_1 + 244384;
    value_2 = 0;
    value_3 = arg_3;
    memset((void *)(arg_1 + 244384), 0, 0x8003u);
LABEL_2:
    if (value_2 == value_3) {
        pointer_1 = (int16 *)(arg_2 + 2);
        value_8 = 0;
        value_7 = 1;
        while (value_3 != value_8) {
            is_vertex_used_exactly_once_2 = is_vertex_used_exactly_once(arg_1, *pointer_1);
            pointer_1 += 5;
            *(uint8 *)(arg_1 + value_8++ + 240032) = is_vertex_used_exactly_once_2 ^ 1;
        }
    } else {
        value_9 = v_pmovzxwd((Vec128)(*(uint32 *)(arg_2 + 10 * value_2) & *(uint128 *)&vector_1)).m128i_u64[0];
        value_10 = *(uint16 *)(arg_2 + 10 * value_2 + 4) & 0x7FFF;
        for (i = 0;; ++i) {
            if (i == 3) {
                ++value_2;
                goto LABEL_2;
            }
            value_4 = *((uint32 *)&value_9 + i);
            if (value_4 + 4 > arg_4)
                break;
            for (j = 0; j != 4; ++j) {
                value_5 = (uint32)(value_4 + j);
                value_6 = AT(uint8, value_1, value_5);
                if (value_6 <= 1u)
                    AT(uint8, value_1, value_5) = value_6 + 1;
            }
        }
        return 0;
    }
    return value_7;
}

// Checks that all four slots of a vertex have a use count of one.
int64 is_vertex_used_exactly_once(int64 arg_1, int16 arg_2) {
    int64 value_1, result;

    if (arg_2 < 0 && !AT(uint8, arg_1, 277155))
        return 0;
    value_1 = 0;
    result = 1;
    while (value_1 != 4) {
        if (*(uint8 *)(arg_1 + (uint16)arg_2 + 244384 + value_1++) != 1)
            return 0;
    }
    return result;
}

// ============================================================================
//  Playing Animations
// ============================================================================

// Stops the menu's animations on all recorded peds and releases the dictionary.
char stop_running_animations() {
    int64 value_1, current_animated_spooner_ped_mask;
    int64 i;
    int current_animation_request_state, current_previous_animation_id, current_playing_animation_key;
    char result;
    int128 wide_1;
    uint8 buffer_1[32];
    uint64 buffer_2[2];

    value_1 = 0;
    memset(buffer_1, 0, sizeof(buffer_1));
    for (i = 0;; ++i) {
        current_animation_request_state = animation_request_state;
        if ((int)animation_request_state < 2 || DWORD1(animation_request_state) || i >= animation_run_stage)
            break;
        if (get_entity_from_handle((uint64 *)(value_1 + animated_ped_handles))) {
            buffer_2[0] = AT(uint64, animated_ped_handles, value_1);
            buffer_2[1] = *(uint64 *)(animated_ped_handles + value_1 + 8);
            wide_1 = 0u;
            call_native_guarded(NATIVE_CLEAR_PED_TASKS, buffer_2, 4u, buffer_1);
            current_animated_spooner_ped_mask = animated_spooner_ped_mask;
            if (_bittest64(&current_animated_spooner_ped_mask, i))
                call_native_guarded(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, buffer_2, 3u, buffer_1);
        }
        value_1 += 16;
    }
    if ((uint32)animation_request_state == 2) {
        write_log_line("anim stop %x/%x on %d", playing_animation_key, HIGH32(playing_animation_key), animation_run_stage);
        current_animation_request_state = animation_request_state;
    }
    animated_spooner_ped_mask = 0;
    is_animation_requested = 0;
    animation_target_selection = 0;
    animation_play_variant = 0;
    animation_run_stage = 0;
    current_previous_animation_id = previous_animation_id;
    current_playing_animation_key = playing_animation_key;
    if (current_animation_request_state) {
        if ((uint32)playing_animation_key == previous_animation_id) {
            result = 0;
            current_playing_animation_key = previous_animation_id;
        } else {
            call_native_one_argument(NATIVE_REMOVE_ANIM_DICT, playing_animation_key);
            current_previous_animation_id = previous_animation_id;
            current_playing_animation_key = playing_animation_key;
            result = (uint32)animation_request_state == 0;
        }
    } else {
        result = 1;
    }
    if (!result) {
        result = animation_primary_id;
        if (animation_primary_id) {
            if (animation_primary_id != current_previous_animation_id && animation_primary_id != current_playing_animation_key)
                result = call_native_one_argument(NATIVE_REMOVE_ANIM_DICT, animation_primary_id);
        }
    }
    LOW32(animation_request_state) = 0;
    animation_primary_id = 0;
    paired_animation_index = 0;
    return result;
}

// Requests an animation dictionary and queues the clip, with partner sync.
int64 request_animation_play(uint32 arg_1, int arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    uint32 value_1, value_3;
    int does_anim_dict_exist, value_2, value_4, current_is_animation_requested, value_5;
    int64 result;
    uint8 *text;
    uint8 *text_2;

    current_is_animation_requested = is_animation_requested;
    value_4 = animations_int_2e2d84;
    value_5 = animations_int_2e2d88;
    start_selected_animation(arg_1, arg_2);
    animation_request_kind = arg_4;
    animation_loop_option = arg_5;
    value_1 = arg_1;
    does_anim_dict_exist = call_native_one_argument(NATIVE_DOES_ANIM_DICT_EXIST, arg_1);
    write_log_line("anim req dict %x clip %x facial %d exists %d target %d sync %d", arg_1, arg_2, arg_3, does_anim_dict_exist, arg_4,
                   arg_6);
    if (does_anim_dict_exist) {
        if (arg_6 == 0 || arg_3 != 0 || current_is_animation_requested) {
            if (arg_6 == 0 || arg_3 != 0) {
                value_2 = arg_2;
                value_3 = arg_1;
            } else {
                animation_primary_id = arg_1;
                animation_secondary_id = arg_2;
                call_native_one_argument(NATIVE_REQUEST_ANIM_DICT, arg_1);
                value_3 = value_4;
                value_2 = value_5;
                value_1 = value_4;
            }
            call_native_one_argument(NATIVE_REQUEST_ANIM_DICT, value_1);
            result = value_2 == 0;
            int_2e2dd4 = value_2 == 0;
            LOW32(playing_animation_key) = value_3;
            HIGH32(playing_animation_key) = value_2;
            DWORD1(animation_request_state) = arg_3;
            *((uint64 *)&animation_request_state + 1) = 0;
            LOW32(animation_request_state) = 1;
        } else {
            is_animation_requested = 1;
            animations_int_2e2d84 = arg_1;
            animations_int_2e2d88 = arg_2;
            text = translate_text("Sync: now pick the partner's animation");
            set_game_text_translated(text);
            return play_ui_sound(3);
        }
    } else {
        text_2 = translate_text("Animation not found in the game");
        return show_refusal_message(text_2);
    }
    return result;
}

// Stops the previous animation and records the chosen one's display name.
int64 start_selected_animation(uint32 arg_1, uint32 arg_2) {
    int current_is_animation_requested, free_slot;
    int64 result, j;
    int animation_table_index;
    uint64 value_1, i;
    char *text;
    uint8 *text_2;
    uint8 *current_animation_row_flags;
    char *text_1;

    current_is_animation_requested = is_animation_requested;
    if (int_2ca894 && (uint64)animation_request_state == 2 && !paired_animation_index && animation_run_stage)
        park_running_animations();
    LOW8(result) = stop_running_animations();
    if (arg_1) {
        text = (char *)&animation_status_names + 30 * (current_is_animation_requested != 0);
        animation_table_index = find_animation_table_index(arg_1, arg_2);
        if (animation_table_index < 0) {
            value_1 = 256;
            if (DWORD1(selected_animation_state) < 0x100)
                value_1 = DWORD1(selected_animation_state);
            text_2 = 0;
            if ((uint32)animation_play_state == 2 && (uint32)selected_animation_state == arg_1) {
                current_animation_row_flags = (uint8 *)animation_row_flags;
                text_2 = 0;
                for (i = 0; i < value_1 && !text_2; ++i) {
                    if (menu_page_key_cache_id[i + 134] == arg_2) {
                        text_2 = 0;
                        if (*current_animation_row_flags)
                            text_2 = current_animation_row_flags;
                    } else {
                        text_2 = 0;
                    }
                    current_animation_row_flags += 32;
                }
            }
            free_slot = find_free_slot_of_six();
            text_1 = (char *)&animations_data_2e2e7c;
            for (j = 0; j < free_slot && !text_2; ++j) {
                if (*((uint32 *)text_1 - 3) == arg_1) {
                    text_2 = 0;
                    if (*((uint32 *)text_1 - 2) == arg_2)
                        text_2 = text_1;
                } else {
                    text_2 = 0;
                }
                text_1 += 32;
            }
            if (!text_2)
                text_2 = translate_text("Animation");
            return (int64)copy_utf8_string(text, (int64)(text + 30), text_2);
        } else {
            return copy_animation_label(text, 0x1Eu, animation_table_index);
        }
    }
    return result;
}

// Moves running animations to a saved list before they are replaced.
int64 park_running_animations() {
    char value_1;
    int value_2, current_playing_animation_key, parked_animation_index, value_7, value_9;
    int64 value_3, current_animated_spooner_ped_mask, value_5, current_parked_animation_count, current_parked_animation_list, value_8,
        value_10;
    int64 value_4;
    uint64 value_6;
    int128 wide_1, wide_2, wide_3, wide_4;
    int128 *pointer_1;
    int *current_animation_secondary_id;
    uint8 current_playing_animation_key_2[48];

    value_1 = parked_animation_group_id + 2;
    value_2 = (uint8)(parked_animation_group_id + 1);
    if (parked_animation_group_id != -1)
        value_1 = parked_animation_group_id + 1;
    if ((uint8)value_2 < 2u)
        value_2 = 1;
    pointer_1 = &wide_4;
    value_3 = 0;
    value_4 = 0;
    parked_animation_group_id = value_1;
    value_10 = 0;
    value_9 = value_2;
    while (value_4 < animation_run_stage) {
        wide_4 = AT(uint128, animated_ped_handles, value_3);
        current_playing_animation_key = playing_animation_key;
        if (animation_primary_id != 0 && value_3 != 0)
            current_playing_animation_key = animation_primary_id;
        current_animation_secondary_id = (int *)&playing_animation_key + 1;
        *(uint32 *)current_playing_animation_key_2 = current_playing_animation_key;
        if (animation_primary_id != 0 && value_3 != 0)
            current_animation_secondary_id = &animation_secondary_id;
        *(uint32 *)&current_playing_animation_key_2[4] = *current_animation_secondary_id;
        current_animated_spooner_ped_mask = animated_spooner_ped_mask;
        current_playing_animation_key_2[8] = _bittest64(&current_animated_spooner_ped_mask, value_4);
        current_playing_animation_key_2[9] = value_9;
        current_playing_animation_key_2[10] = BYTE4(animation_target_selection);
        memset(&current_playing_animation_key_2[12], 0, 33);
        current_playing_animation_key_2[47] = 0;
        current_playing_animation_key_2[11] = current_playing_animation_key != previous_animation_id;
        *(uint32 *)&current_playing_animation_key_2[43] =
            (uint8)((animation_loop_option != 0) | (2 * ((animation_play_variant == 0) + animation_play_variant - 1)));
        if (get_entity_from_handle(pointer_1)) {
            value_5 = (int64)pointer_1;
            parked_animation_index = find_parked_animation_index(pointer_1);
            if (parked_animation_index >= 0) {
                value_6 = (uint64)(uint32)parked_animation_index << 6;
                current_playing_animation_key_2[8] |= *(uint8 *)(parked_animation_list + value_6 + 24);
                *(uint8 *)(parked_animation_list + value_6 + 24) = 0;
                remove_parked_animation(parked_animation_index, 0);
            }
            current_parked_animation_count = parked_animation_count;
            if (parked_animation_count == 32) {
                pointer_1 = (int128 *)value_5;
                stop_animation_entry(value_5, 1);
            } else {
                copy_utf8_string((uint64)&current_playing_animation_key_2[13], (int64)&current_playing_animation_key_2[43],
                                 (int64)&animation_status_names + 30 * ((value_3 != 0) & (uint8)(animation_primary_id != 0)));
                wide_2 = *(uint128 *)current_playing_animation_key_2;
                wide_1 = wide_4;
                wide_3 = *(uint128 *)&current_playing_animation_key_2[32];
                current_parked_animation_list = parked_animation_list;
                value_7 = current_parked_animation_count + 1;
                value_8 = current_parked_animation_count << 6;
                parked_animation_count = value_7;
                *(uint128 *)(parked_animation_list + value_8 + 32) = *(uint128 *)&current_playing_animation_key_2[16];
                *(uint128 *)(current_parked_animation_list + value_8 + 48) = wide_3;
                AT(uint128, current_parked_animation_list, value_8) = wide_1;
                *(uint128 *)(current_parked_animation_list + value_8 + 16) = wide_2;
                pointer_1 = (int128 *)value_5;
                value_10 = (uint32)(value_10 + 1);
            }
        }
        ++value_4;
        value_3 += 16;
    }
    animation_run_stage = 0;
    if ((uint32)value_10)
        LOW32(animation_request_state) = 0;
    has_parked_animations_changed = 1;
    return write_log_line("r46b anim: %d parked (%d in the list)", value_10, parked_animation_count);
}

// Finds a ped's entry in the parked animation list.
int64 find_parked_animation_index(int64 arg_1) {
    int64 value_1, value_2;
    uint32 value_3;
    uint64 *current_parked_animation_list;

    current_parked_animation_list = (uint64 *)parked_animation_list;
    value_1 = 0;
    value_2 = parked_animation_count & (uint32) ~(parked_animation_count >> 31);
    value_3 = -1;
    while (value_2 != value_1) {
        if (are_handles_equal((uint64 *)arg_1, current_parked_animation_list))
            return (uint32)value_1;
        ++value_1;
        current_parked_animation_list += 8;
    }
    return value_3;
}

// Stops one parked animation, removes it and releases its dictionary if unused.
int64 remove_parked_animation(int parked_animation_index, int64 arg_1) {
    int64 parked_animation_index_2, result, value_1, value_2, value_3, value_5;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int value_4;
    int value_6;
    int128 *pointer_1;

    parked_animation_index_2 = parked_animation_index;
    wide_1 = *(uint128 *)(parked_animation_list + ((int64)parked_animation_index << 6) + 16);
    wide_3 = *(uint128 *)(parked_animation_list + ((int64)parked_animation_index << 6) + 48);
    wide_2 = *(uint128 *)(parked_animation_list + ((int64)parked_animation_index << 6) + 32);
    wide_7 = *(uint128 *)(parked_animation_list + ((int64)parked_animation_index << 6));
    wide_8 = wide_1;
    wide_9 = wide_2;
    wide_10 = wide_3;
    stop_animation_entry(&wide_7, arg_1);
    result = parked_animation_list;
    value_1 = parked_animation_count - 1LL;
    pointer_1 = (int128 *)(((int64)parked_animation_index << 6) + parked_animation_list + 64);
    while (parked_animation_index_2 < value_1) {
        wide_5 = pointer_1[1];
        wide_4 = *pointer_1;
        wide_6 = pointer_1[3];
        ++parked_animation_index_2;
        *(pointer_1 - 2) = pointer_1[2];
        *(pointer_1 - 1) = wide_6;
        *(pointer_1 - 4) = wide_4;
        *(pointer_1 - 3) = wide_5;
        pointer_1 += 4;
    }
    parked_animation_count = value_1;
    value_2 = 0;
    value_3 = (uint32)value_1 & ~((int)value_1 >> 31);
    value_4 = 0;
    value_5 = value_3 << 6;
    while (value_5 != value_2) {
        value_6 = *(uint32 *)(result + value_2 + 16) == wide_8;
        value_2 += 64;
        value_4 |= value_6;
    }
    if (BYTE11(wide_8) && !value_4 &&
        (!(uint32)animation_request_state || (uint32)playing_animation_key != (uint32)wide_8 && animation_primary_id != (uint32)wide_8))
        result = call_native_one_argument(NATIVE_REMOVE_ANIM_DICT, wide_8);
    has_parked_animations_changed = 1;
    return result;
}

// Stops the animation and props of one entry.
int64 stop_animation_entry(int64 arg_1, int arg_2) {
    int64 result;
    Vec256 vector_1;
    uint128 buffer_1[3];

    buffer_1[0] = *(uint128 *)arg_1;
    buffer_1[1] = 0u;
    memset(&vector_1, 0, sizeof(vector_1));
    result = get_entity_from_handle((uint64 *)arg_1);
    if (result) {
        if (arg_2)
            result = call_native_guarded(NATIVE_CLEAR_PED_TASKS, buffer_1, 4u, &vector_1);
        if ((AT(uint8, arg_1, 24) & 1) != 0)
            return call_native_guarded(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, buffer_1, 3u, &vector_1);
    }
    return result;
}

// Plays a motion by its own tree when possible, else through a task native.
int64 play_move_on_ped(uint128 *tracked_entity_slot, int128 *tracked_entity_slot_2, int arg_1, int arg_2, int arg_3) {
    int64 entity, value_1, result, value_2;
    int128 wide_1, wide_2, wide_3, wide_4;
    int value_3;
    uint128 buffer_1[2];
    uint32 buffer_2[3];
    uint128 *pointer_1;

    value_3 = arg_3;
    entity = get_entity_from_handle(tracked_entity_slot);
    if (!entity ||
        (value_1 = entity, !find_vehicle_motion_node(entity)) &&
            (uint32)call_native_int(NATIVE_GET_PED_GRAPPLE_STATE, tracked_entity_slot, 2, 0, 0, 0) == -1 ||
        (buffer_2[0] = arg_1, buffer_2[1] = 0, buffer_2[2] = arg_2,
         result = insert_clip_into_network(tracked_entity_slot, value_1, buffer_2), !(uint32)result)) {
        value_2 = NATIVE_TASK_PUT_PED_DIRECTLY_INTO_GRAPPLE;
        buffer_1[0] = *tracked_entity_slot;
        wide_2 = 0u;
        wide_3 = 0u;
        wide_4 = 0u;
        wide_1 = *tracked_entity_slot_2;
        pointer_1 = buffer_1;
        buffer_1[1] = wide_1;
        DWORD1(wide_2) = arg_1;
        LOW16(wide_2) = 257;
        BYTE2(wide_2) = 1;
        if (!value_3)
            value_2 = NATIVE_TASK_PUT_PED_DIRECTLY_INTO_MELEE;
        return call_native_no_result_buffer(value_2, &pointer_1, 1);
    }
    return result;
}

// Plays a clip on a ped's motion network through a native.
int64 play_clip_on_ped(int64 arg_1, int128 *pointer_1, uint32 arg_2) {
    int64 value_1, value_3, value_4;
    uint32 value_2;
    int128 wide_1;
    uint8 buffer_1[64];

    value_1 = game_411360(AT(uint32, arg_1, 156));
    value_2 = 0;
    if ((uint32)is_valid_pointer(value_1) && (uint32)is_valid_pointer(AT(uint64, value_1, 1616))) {
        wide_1 = *pointer_1;
        value_3 = arg_2;
        value_4 = 0;
        call_native_guarded(NATIVE_TASK_KNOCKED_OUT, &wide_1, 4u, buffer_1);
        return 1;
    }
    return value_2;
}

// Stops the animal attack animation and releases its dictionary.
int64 end_animal_attack(uint64 *pointer_1, int arg_1) {
    int64 result, value_1;
    Vec256 vector_1;
    int128 current_animal_attacker_ped;

    memset(&vector_1, 0, sizeof(vector_1));
    current_animal_attacker_ped = animal_attacker_ped;
    value_1 = 0;
    call_native_with_arguments(NATIVE_CLEAR_PED_TASKS, 4u, *pointer_1, pointer_1[1], 0, 0);
    if (get_entity_from_handle(&animal_attacker_ped))
        call_native_guarded(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, &current_animal_attacker_ped, 3u, &vector_1);
    call_native_one_argument(NATIVE_REMOVE_ANIM_DICT, data_279cb0[8 * animal_attack_type]);
    result = write_log_line("animal attack end (%s) after %d frames", arg_1, menu_frame_counter - animal_attack_started_at);
    animal_attack_state = 0;
    return result;
}

// Plays an animation with default speed settings.
int64 play_animation_default(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return play_task_animation((int128 *)arg_1, arg_2, arg_3, arg_4, 0, 1.0, 0.25);
}

// Returns the current time of an entity's animation.
float get_animation_progress(int128 *model_hash, uint32 arg_1, uint32 arg_2) {
    int128 wide_1;
    int64 value_1, value_2;
    float buffer_1[12];

    wide_1 = *model_hash;
    value_1 = arg_1;
    value_2 = arg_2;
    memset(buffer_1, 0, 32);
    call_native_guarded(NATIVE_GET_ENTITY_ANIM_CURRENT_TIME, &wide_1, 4u, buffer_1);
    return buffer_1[0];
}

// Fills the parameters and calls the play animation task.
int64 play_task_animation(int128 *pointer_1, int arg_1, int arg_2, int64 arg_3, int64 arg_4, float amount_1, float amount_2) {
    int128 wide_1, wide_2;
    uint32 value_1;
    float amount_3, amount_4;
    void *pointer_2;
    uint8 buffer_1[32];

    amount_4 = amount_1;
    wide_1 = *pointer_1;
    value_1 = arg_4;
    amount_3 = amount_2;
    wide_2 = wide_1;
    pointer_2 = &animations_data_2ee928;
    memset(buffer_1, 0, sizeof(buffer_1));
    memset((Vec256 *)&animations_data_2ee928, 0, 0x98u);
    animations_int_2ee930 = arg_1;
    animations_int_2ee934 = arg_2;
    animations_int_2ee93c = LOW32(amount_4);
    animations_int_2ee940 = 1065353216;
    animations_int_2ee948 = LOW32(amount_2);
    animations_long_2ee94c = -3246391296LL;
    animations_int_2ee978 = 1048576000;
    animations_long_2ee960 = arg_3;
    animations_long_2ee968 = value_1;
    return call_native_guarded(NATIVE_PLAY_ENTITY_SCRIPTED_ANIM, &wide_2, 3u, buffer_1);
}

// Checks whether a ped is still playing the animation the menu started.
int64 is_playing_menu_animation(uint64 *pointer_1) {
    int64 result, value_1, value_2, current_playing_animation_key, value_3;
    int *current_animation_secondary_id;
    uint8 buffer_1[32];
    uint64 buffer_2[7];

    result = 0;
    if ((int)animation_request_state >= 2 && DWORD1(animation_request_state) == 0) {
        value_1 = 0;
        result = 0;
        while (16LL * (animation_run_stage & (uint32) ~(animation_run_stage >> 31)) != value_1) {
            if (AT(uint64, animated_ped_handles, value_1) == *pointer_1) {
                value_2 = *(uint64 *)(animated_ped_handles + value_1 + 8);
                if (value_2 == pointer_1[1]) {
                    buffer_2[0] = AT(uint64, animated_ped_handles, value_1);
                    buffer_2[1] = value_2;
                    current_playing_animation_key = (uint32)playing_animation_key;
                    if (animation_primary_id != 0 && value_1 != 0)
                        current_playing_animation_key = (uint32)animation_primary_id;
                    current_animation_secondary_id = (int *)&playing_animation_key + 1;
                    buffer_2[2] = current_playing_animation_key;
                    if (animation_primary_id != 0 && value_1 != 0)
                        current_animation_secondary_id = &animation_secondary_id;
                    value_3 = (uint32)*current_animation_secondary_id;
                    memset(buffer_1, 0, sizeof(buffer_1));
                    buffer_2[3] = value_3;
                    buffer_2[4] = 1;
                    if ((uint32)animation_request_state == 3)
                        return 1;
                    call_native_guarded(NATIVE_IS_ENTITY_PLAYING_ANIM, buffer_2, 5u, buffer_1);
                    return buffer_1[0] & 1;
                }
            }
            value_1 += 16;
        }
    }
    return result;
}

// Probably: drives the "bp" animation on a ped, with outfit and state checks.
char update_body_prop_animation(void) {
    bool value_1, is_playing_menu_animation_2, ped_vehicle, value_4;
    int64 value_2, entity, value_5, entity_2, current_body_prop_slots, i, value_9, value_10;
    int current_body_prop_started_at, value_6, value_7, value_8;
    uint32 value_3;
    char result;
    int128 current_body_prop_ped, wide_1;
    uint8 *text;
    uint64 buffer_1[3];
    uint8 buffer_2[12];
    int128 model_hash[4];

    value_1 = 0;
    if (body_prop_request_id && (uint32)animation_request_state && (uint32)playing_animation_key == body_prop_request_id)
        value_1 = DWORD1(animation_request_state) == 0;
    value_2 = int_2eef50;
    current_body_prop_started_at = body_prop_started_at;
    if ((uint32)animation_request_state == 2 && value_1 && body_prop_started_at == 0) {
        current_body_prop_started_at = menu_frame_counter;
        body_prop_started_at = menu_frame_counter;
    }
    if (current_body_prop_started_at)
        value_3 = menu_frame_counter - current_body_prop_started_at;
    else
        value_3 = 0;
    is_playing_menu_animation_2 = 1;
    ped_vehicle = 1;
    if (int_2eef78 && !integrity_block_frame && (uint32)get_player_position(model_hash, buffer_2) &&
        (call_native_int(NATIVE_IS_PED_RAGDOLL, model_hash, 2, 0, 0, 0) & 1) == 0)
        ped_vehicle = get_ped_vehicle(model_hash, buffer_1) != 0;
    if (!value_1)
        goto LABEL_21;
    if (!body_prop_started_at) {
        is_playing_menu_animation_2 = (uint32)(menu_frame_counter - int_2eef54) >= 0x97;
        goto LABEL_21;
    }
    if (value_3 >= HIGH32(long_2eef64)) {
    LABEL_21:
        result = ped_vehicle || is_body_prop_active != 0;
        if (ped_vehicle || is_body_prop_active != 0)
            goto LABEL_48;
        value_4 = !is_playing_menu_animation_2;
        is_playing_menu_animation_2 = 1;
        if (!value_4)
            goto LABEL_26;
        result = body_prop_started_at == 0;
    LABEL_24:
        is_playing_menu_animation_2 = 0;
        if (result || value_3 < (uint32)long_2eef64) {
        LABEL_48:
            if (!is_playing_menu_animation_2 && !ped_vehicle)
                return result;
            if (!value_1)
                goto LABEL_51;
            goto LABEL_50;
        }
    LABEL_26:
        entity = get_entity_from_handle(&body_prop_ped);
        value_5 = value_2 - 1;
        value_10 = value_2 - 1;
        if (!entity) {
            is_body_prop_active = 1;
            value_7 = 0;
            value_8 = 0;
        LABEL_47:
            result = write_log_line("bp: %s on ped %x: %d (clip %x frame %d)", *((const char **)&data_224e20 + 5 * value_10 + 1), value_8,
                                    value_7, body_prop_request_id, value_3);
            goto LABEL_48;
        }
        entity_2 = entity;
        value_6 = *((uint32 *)&data_224e20 + 10 * value_5 + 4);
        if (value_6 == 1) {
            current_body_prop_ped = body_prop_ped;
            value_9 = 1065353216;
            wide_1 = 0u;
            call_native_no_result_buffer(NATIVE_START_ENTITY_FIRE, &current_body_prop_ped, 5);
            current_body_prop_slots = body_prop_slots;
            for (i = 0; i != 360 && (AT(uint64, body_prop_slots, i) || *(uint64 *)(body_prop_slots + i + 8)); i += 24)
                ;
            AT(uint128, body_prop_slots, i) = body_prop_ped;
            *(uint32 *)(current_body_prop_slots + i + 16) = menu_frame_counter;
            goto LABEL_42;
        }
        if (value_6) {
            if ((uint32)request_outfit_change_if_idle(&body_prop_ped))
                goto LABEL_42;
            text = translate_text("Outfit unavailable right now");
            show_refusal_message(text);
        } else if ((uint32)start_copy_outfit_from_ped(&body_prop_ped)) {
            block_2eef40 = body_prop_ped;
            int_2eef70 = menu_frame_counter;
        LABEL_42:
            value_7 = 1;
        LABEL_46:
            is_body_prop_active = 1;
            value_8 = AT(uint32, entity_2, 156);
            goto LABEL_47;
        }
        value_7 = 0;
        goto LABEL_46;
    }
    if (int_2eef60 == 0 && value_3 >= 0x10) {
        is_playing_menu_animation_2 = (uint32)is_playing_menu_animation(model_hash) == 0;
        goto LABEL_21;
    }
    result = ped_vehicle || is_body_prop_active != 0;
    if (!ped_vehicle && is_body_prop_active == 0) {
        result = 0;
        goto LABEL_24;
    }
    if (ped_vehicle) {
    LABEL_50:
        result = stop_running_animations();
    LABEL_51:
        int_2eef50 = 0;
    }
    return result;
}

// Probably: removes the added rows from a ped and logs why.
int64 remove_body_prop_rows(int64 arg_1) {
    int64 result;

    if (HIGH32(body_prop_effect_handle)) {
        call_native_with_arguments(NATIVE_UNREGISTER_INTERACTION_GROUP, 1u, HIGH32(body_prop_effect_handle), 0, 0, 0);
        result = write_log_line("bp: rows removed from ped %x (%s)", body_prop_effect_handle, (const char *)arg_1);
    }
    body_prop_effect_handle = 0;
    return result;
}

// Frees the tracked partner entities and resets the list.
int64 release_scene_partners(void) {
    int64 result, i, current_animated_spooner_ped_mask, entity;
    int64 value_1;
    int marked_ped_index, j;

    result = has_releasable_scene_partners();
    if ((uint32)result) {
        value_1 = 1;
        for (i = 16;; i += 16) {
            result = animation_run_stage;
            if (value_1 >= animation_run_stage)
                break;
            current_animated_spooner_ped_mask = animated_spooner_ped_mask;
            if (_bittest64(&current_animated_spooner_ped_mask, value_1))
                entity = get_entity_from_handle((uint64 *)(i + animated_ped_handles));
            else
                entity = 0;
            marked_ped_index = find_marked_ped_index(entity);
            if (marked_ped_index < 0) {
                if (entity)
                    call_native_int(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, (int128 *)(i + animated_ped_handles), 3, 0, 0, 0);
            } else {
                *(uint8 *)(tracked_prop_list + 72LL * (uint32)marked_ped_index + 8284) = 1;
            }
            ++value_1;
        }
        animated_spooner_ped_mask &= 1u;
        animation_run_stage = 1;
        block_2e2d68 &= JOIN128(1, 1);
    }
    for (j = 0; j < tracked_prop_count; ++j)
        result = remove_prop_from_tracking(j, 0);
    return result;
}

// Checks there are partners and nothing is busy.
int64 has_releasable_scene_partners(void) {
    return (animation_run_stage >= 2) & (uint8)((animation_primary_id | animation_request_kind | paired_animation_index) == 0);
}

// Checks an animation dictionary and requests it periodically.
int64 ensure_anim_dictionary_loaded(uint32 arg_1) {
    uint32 value_1;

    if ((uint32)call_native_one_argument(NATIVE_HAS_ANIM_DICT_LOADED, arg_1)) {
        return 1;
    } else {
        value_1 = 0;
        if ((menu_frame_counter & 0xF) == 0)
            call_native_one_argument(NATIVE_REQUEST_ANIM_DICT, arg_1);
    }
    return value_1;
}

// Removes the newest queued entries of one group, or stops the animation.
int64 remove_last_animation_group() {
    int64 result, parked_animation_index;
    char value_1;

    if (parked_animation_count != 0 && (uint32)animation_request_state == 0) {
        result = parked_animation_list;
        parked_animation_index = parked_animation_count - 1LL;
        value_1 = *(uint8 *)(parked_animation_list + (parked_animation_index << 6) + 25);
        while ((int)parked_animation_index >= 0) {
            result = parked_animation_list;
            if (*(uint8 *)(parked_animation_list + ((uint64)(uint32)parked_animation_index << 6) + 25) == value_1)
                result = remove_parked_animation(parked_animation_index, 1);
            LOW32(parked_animation_index) = parked_animation_index - 1;
        }
    } else {
        LOW8(result) = stop_running_animations();
        has_parked_animations_changed = 1;
    }
    return result;
}

// Checks whether a menu animation entry is the one now playing.
int *is_animation_entry_active(int arg_1) {
    int64 value_1;
    int value_2;
    int *result;
    int128 *pointer_1;
    int128 *pointer_2;

    if (!int_2ef03c)
        goto LABEL_14;
    if ((arg_1 & 0xFFFFF800) == 0x800) {
        LOW8(result) = paired_animation_index == arg_1 - 2047;
        return (int *)(uint8)result;
    }
    if (paired_animation_index || animation_request_kind != animation_flag_choice || arg_1 >= 4096 && !animation_list_category ||
        ((pointer_1 = &selected_animation_state, value_1 = 24LL * arg_1, pointer_2 = (int128 *)&data_223360[value_1 - 384],
          result = (int *)&data_223360[value_1 - 380], arg_1 >= 4096)
             ? (result = &menu_page_key_cache_id[arg_1 - 3962])
             : (int *)(pointer_1 = pointer_2),
         (uint32)playing_animation_key != *(uint32 *)pointer_1)) {
    LABEL_14:
        LOW8(result) = 0;
        return (int *)(uint8)result;
    }
    value_2 = *result;
    LOW8(result) = 1;
    if (HIGH32(playing_animation_key) != value_2)
        LOW8(result) = value_2 == 0 && int_2e2dd4 != 0;
    return (int *)(uint8)result;
}

// Starts an animation using the current play settings.
int64 start_animation_with_options(int64 arg_1, int64 arg_2, int64 arg_3) {
    return request_animation_play(arg_1, arg_2, arg_3, animation_flag_choice, animation_option_second, int_2f2fa4);
}

// Picks the dictionary of an animation pair and queues it to play.
int64 play_paired_animation(int arg_1) {
    int64 value_1, game_global_pointer;
    uint32 value_2;
    int *pointer_1;
    uint8 *text;

    value_1 = 0;
    start_selected_animation(0, 0);
    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    if (game_global_pointer)
        value_1 = AT(uint64, game_global_pointer, 32);
    if ((uint32)is_valid_pointer(value_1) && (AT(uint8, value_1, 660) & 4) != 0)
        pointer_1 = (int *)((char *)&data_224d80 + 16 * arg_1);
    else
        pointer_1 = (int *)((char *)&data_224d80 + 16 * arg_1 + 4);
    value_2 = *pointer_1;
    if ((uint32)call_native_one_argument(NATIVE_DOES_ANIM_DICT_EXIST, *pointer_1)) {
        call_native_one_argument(NATIVE_REQUEST_ANIM_DICT, value_2);
        animation_primary_id = value_2;
        animation_secondary_id = 0;
        playing_animation_key = value_2;
        animation_loop_option = animation_option_second;
        paired_animation_index = arg_1 + 1;
        animation_request_state = 1u;
        return write_log_line("anim pair %d: %x, play on %d", arg_1, value_2, animation_flag_choice);
    } else {
        text = translate_text("Animation not found in the game");
        return show_refusal_message(text);
    }
}

// Gathers the peds an animation should play on, by target kind and radius.
int64 choose_animation_targets(uint64 *pointer_1, uint64 *pointer_2, float *pointer_3, int64 arg_1) {
    uint32 value_1, value_6, value_10, vehicle_seat_occupant, value_12, value_18;
    int64 value_2, value_3, nearby_ped_handles, value_4, entity, value_5, entity_2, value_9, entity_3, game_global_pointer,
        game_global_pointer_2, game_global_pointer_3, game_global_pointer_4, ped_2;
    int64 value_13, value_14, value_15, value_17, value_22, value_24, entity_4, game_global_pointer_5, value_25, value_26, value_27,
        value_28;
    int value_7, i, value_8, value_11, is_valid, value_16, value_19, value_21, value_23;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9;
    uint64 ped;
    bool value_20;
    int128 wide_1, wide_2;
    float *pointer_4;
    uint64 *bodyguard_handle;
    uint64 *bodyguard_handle_2;
    uint64 *pointer_5;
    uint64 *bodyguard_slot;
    uint64 *pointer_6;
    uint64 *pointer_7;
    float tracked_entity_slot[256];
    uint64 buffer_1[4];
    float *pointer_8;
    uint64 *entity_5;
    uint64 *pointer_9;

    value_1 = arg_1;
    if ((uint32)(arg_1 - 8) <= 0xFFFFFFF8) {
        *pointer_1 = *pointer_2;
        pointer_1[1] = pointer_2[1];
        LOW32(value_2) = 1;
        return (uint32)value_2;
    }
    pointer_9 = pointer_1;
    if ((uint32)arg_1 == 7) {
        value_2 = 0;
        if (is_apply_to_all_peds && get_entity_from_handle(pointer_2)) {
            *pointer_1 = *pointer_2;
            pointer_1[1] = pointer_2[1];
            value_2 = 1;
        }
        pointer_4 = tracked_entity_slot;
        entity_5 = pointer_2;
        value_3 = 0;
        nearby_ped_handles = (int)get_nearby_ped_handles(tracked_entity_slot, 0);
        while (value_3 < nearby_ped_handles && (int)value_2 < 64) {
            value_4 = value_2;
            entity = get_entity_from_handle(pointer_4);
            if (entity && (value_5 = entity, (uint32)is_ped_safe_to_use(entity)) && value_5 != get_entity_from_handle(entity_5)) {
                value_2 = (uint32)(value_4 + 1);
                *(uint128 *)&pointer_9[2 * (int)value_4] = *(uint128 *)pointer_4;
            } else {
                value_2 = value_4;
            }
            ++value_3;
            pointer_4 += 4;
        }
        write_log_line("anim targets: inspector -> %d peds", value_2);
        return (uint32)value_2;
    }
    if ((uint32)arg_1 >= 5) {
        value_6 = arg_1;
        value_7 = 0;
        for (i = -((uint32)arg_1 != 6); value_7 <= 63; ++i) {
            value_8 = animation_target_selection - 1;
            if (!(uint32)animation_target_selection)
                value_8 = i;
            if (i >= 0)
                value_8 = i;
            bodyguard_handle = (uint64 *)get_bodyguard_handle(value_8);
            if (!bodyguard_handle)
                break;
            bodyguard_handle_2 = bodyguard_handle;
            entity_2 = get_entity_from_handle(bodyguard_handle);
            if (i >= 0 && value_6 == 5)
                break;
            if (entity_2 && (uint32)is_ped_safe_to_use(entity_2)) {
                pointer_5 = pointer_9;
                value_9 = value_7++;
                value_9 *= 16;
                *(uint64 *)((char *)pointer_9 + value_9) = *bodyguard_handle_2;
                *(uint64 *)((char *)pointer_5 + value_9 + 8) = bodyguard_handle_2[1];
            }
        }
        LOW32(value_2) = value_7;
        write_log_line("anim targets: kind %d -> %d spooner peds", value_6, (uint32)value_7);
        return (uint32)value_2;
    }
    if ((uint32)arg_1 == 3 && animation_target_limit > 0 && animation_target_limit <= 50) {
        bodyguard_slot = (uint64 *)get_bodyguard_slot(animation_target_limit - 1);
        entity_3 = get_entity_from_handle(bodyguard_slot);
        game_global_pointer = read_game_global_pointer(GAME_B4F6398);
        value_10 = 0;
        if (entity_3) {
            game_global_pointer_2 = game_global_pointer;
            if ((uint32)is_ped_safe_to_use(entity_3)) {
                if (!game_global_pointer_2 || *(uint8 *)(game_global_pointer_2 + (AT(uint32, entity_3, 156) & 0x1FFFF)) <= 4u) {
                    *pointer_1 = *bodyguard_slot;
                    pointer_1[1] = bodyguard_slot[1];
                    value_10 = 1;
                }
            }
        }
        LOW32(value_2) = value_10;
        write_log_line("anim targets: guard %d -> %d", (uint32)animation_target_limit, value_10);
        return (uint32)value_2;
    }
    pointer_8 = pointer_3;
    memset(buffer_1, 0, sizeof(buffer_1));
    call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, buffer_1);
    entity_5 = (uint64 *)get_entity_from_handle(pointer_2);
    entity_4 = get_entity_from_handle(buffer_1);
    game_global_pointer_3 = read_game_global_pointer(GAME_B4F6398);
    game_global_pointer_4 = read_game_global_pointer(GAME_E0ECE80);
    if (int_2cb3b4 <= 0)
        amount_1 = 15.0;
    else
        amount_1 = (float)int_2cb3b4;
    amount_8 = amount_1;
    if (value_1 < 3)
        amount_2 = amount_8 * amount_8;
    else
        amount_2 = 1.0e12;
    vehicle_seat_occupant = 0;
    value_11 = 0;
    amount_9 = amount_2;
    game_global_pointer_5 = game_global_pointer_3;
    if (game_global_pointer_4) {
        value_12 = AT(uint32, game_global_pointer_4, 12);
        value_11 = 4096;
        if (value_12 < 0x1000)
            value_11 = value_12;
    }
    value_2 = 0;
    value_26 = 0;
    value_27 = 0;
    value_28 = 0;
    while (vehicle_seat_occupant != value_11 && (value_1 == 2 || (int)value_2 < 64)) {
        ped = get_ped_by_pool_index(vehicle_seat_occupant);
        ped_2 = ped;
        if (ped)
            value_13 = AT(uint64, ped, 32);
        else
            value_13 = 0;
        if (value_13 && (uint64 *)ped_2 != entity_5 && ped_2 != entity_4 && AT(uint8, ped_2, 48) == 3 &&
            AT(uint32, value_13, 612) == -156825994 &&
            (!game_global_pointer_5 || *(uint8 *)(game_global_pointer_5 + (AT(uint32, ped_2, 156) & 0x1FFFF)) <= 4u) &&
            (uint32)is_ped_safe_to_use(ped_2)) {
            value_14 = AT(uint32, ped_2, 156);
            value_25 = value_2;
            value_15 = game_73A3C0(value_14);
            is_valid = is_valid_pointer(value_15);
            value_16 = 0;
            if (is_valid) {
                value_17 = 0;
                while (value_17 != 3) {
                    value_18 = data_27c9f0[value_17++];
                    value_19 = *(uint32 *)(value_15 + 4LL * (value_18 >> 5) + 5576);
                    if (!_bittest(&value_19, value_18))
                        goto LABEL_71;
                }
                value_16 = 2 - (AT(uint8, value_15, 5576) >= 0);
            }
        LABEL_71:
            value_2 = value_25;
            if ((value_16 == 2 || value_1 != 3) && (value_16 == 1 || value_1 != 4) &&
                (value_1 > 2 || !value_16 && !is_entity_type_state_three(ped_2))) {
                get_entity_coords_2d(ped_2, &amount_5);
                amount_3 = AT(float, ped_2, 120) - pointer_8[2];
                if (value_1 > 2 ||
                    (float)((float)(amount_3 * amount_3) +
                            (float)((float)((float)(amount_5 - *pointer_8) * (float)(amount_5 - *pointer_8)) +
                                    (float)((float)(amount_6 - pointer_8[1]) * (float)(amount_6 - pointer_8[1])))) <= amount_9) {
                    amount_7 = (float)(amount_3 * amount_3) +
                               (float)((float)((float)(amount_5 - *pointer_8) * (float)(amount_5 - *pointer_8)) +
                                       (float)((float)(amount_6 - pointer_8[1]) * (float)(amount_6 - pointer_8[1])));
                    wide_2 = 0u;
                    get_entity_script_handle(ped_2, &wide_2);
                    if (value_1 == 2 || paired_animation_index) {
                        get_ped_vehicle(&wide_2, &wide_1);
                        if (wide_1 != 0)
                            goto LABEL_96;
                        value_20 = paired_animation_index != 0;
                    } else {
                        value_20 = 0;
                    }
                    amount_4 = amount_7;
                    if (value_1 == 1 || value_20) {
                        if (amount_9 > amount_7) {
                            amount_9 = amount_7;
                            value_26 = ped_2;
                            value_27 = *((uint64 *)&wide_2 + 1);
                            value_28 = wide_2;
                        }
                    } else {
                        if ((int)value_2 < 64) {
                            pointer_6 = pointer_9;
                            value_21 = value_2;
                            value_2 = (uint32)(value_2 + 1);
                        LABEL_95:
                            *(uint128 *)&pointer_6[2 * value_21] = wide_2;
                            tracked_entity_slot[value_21] = amount_4;
                            goto LABEL_96;
                        }
                        value_21 = 0;
                        value_22 = 1;
                        pointer_6 = pointer_9;
                        while (value_22 != 64) {
                            value_23 = value_22;
                            if (tracked_entity_slot[value_22] <= tracked_entity_slot[value_21])
                                value_23 = value_21;
                            ++value_22;
                            value_21 = value_23;
                        }
                        if (amount_7 < tracked_entity_slot[value_21])
                            goto LABEL_95;
                    }
                }
            }
        }
    LABEL_96:
        ++vehicle_seat_occupant;
    }
    if ((value_1 == 1 || paired_animation_index != 0) && value_26) {
        pointer_7 = pointer_9;
        value_24 = value_27;
        *pointer_9 = value_28;
        pointer_7[1] = value_24;
        LOW32(value_2) = 1;
    }
    write_log_line("anim targets: kind %d radius %d -> %d peds", value_1, (int)amount_8, value_2);
    return (uint32)value_2;
}

// ============================================================================
//  Motion Networks
// ============================================================================

// Swaps a field of the player's ped animation component and restores it later.
int64 override_ped_anim_component(int64 entity) {
    int64 result, entity_2, entity_3, ped_motion_component, value_1;

    if (overridden_anim_ped) {
        entity_2 = get_entity_from_handle(override_ped_handle);
        entity_3 = entity_2;
        if (entity_2 && AT(uint8, entity_2, 48) == 3 && AT(uint64, entity_2, 32) == long_2e2560)
            result = get_ped_motion_component(entity_2);
        else
            result = 0;
        if (result == overridden_anim_ped && AT(uint64, result, 88) == replaced_anim_value) {
            if (entity_3 == entity)
                return result;
            AT(uint64, result, 88) = override_anim_value;
        }
        overridden_anim_ped = 0;
    }
    if (entity) {
        if (AT(uint8, entity, 48) == 3) {
            result = AT(uint64, entity, 32);
            if (result == long_2e2560) {
                ped_motion_component = get_ped_motion_component(entity);
                result = is_valid_pointer(ped_motion_component);
                if ((uint32)result) {
                    value_1 = AT(uint64, ped_motion_component, 88);
                    if (value_1 != replaced_anim_value) {
                        if (value_1 == override_anim_value) {
                            get_entity_script_handle(entity, override_ped_handle);
                            result = get_entity_from_handle(override_ped_handle);
                            if (result == entity) {
                                overridden_anim_ped = ped_motion_component;
                                result = replaced_anim_value;
                                AT(uint64, ped_motion_component, 88) = replaced_anim_value;
                            }
                        } else {
                            if (ped_motion_component != long_2e2570)
                                result = write_log_line("player anims: ped comp %x +0x58 = %x, not %x: not written", ped_motion_component,
                                                        value_1, override_anim_value);
                            long_2e2570 = ped_motion_component;
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Returns the ped component looked up by its handle index.
int64 get_ped_motion_component(int64 entity) {
    if (entity)
        return game_4226D0(AT(uint32, entity, 156));
    else
        return 0;
}

// Turns the player's copied walking animation set on or off.
char update_walk_style_override(int *entity, int64 arg_1, int64 arg_2) {
    int *ped_anim_set_field;
    int *entity_2;
    int *entity_3;
    uint32 *ped_anim_set_field_2;
    int *ped_anim_set_field_3;
    uint32 buffer_1[11];

    LOW32(ped_anim_set_field) = walk_override_setting;
    if (walk_override_setting | (uint32)arg_1) {
        if (arg_2) {
            entity_2 = (int *)get_entity_from_handle((uint64 *)arg_2);
            LOW32(ped_anim_set_field) = walk_override_setting;
        } else {
            entity_2 = 0;
        }
        if ((uint32)ped_anim_set_field) {
            entity_3 = (int *)get_entity_from_handle(&walk_override_ped_handle);
            LOW8(ped_anim_set_field) = entity_3 != 0;
            if (entity_3 != 0 && entity_3 == entity_2) {
                if (copied_walk_anim_set == walk_override_setting)
                    copied_walk_anim_set = walk_override_anim_set;
            } else if (entity_3) {
                if (entity_3 == entity && (uint32)arg_1 == walk_override_setting)
                    return (char)ped_anim_set_field;
                ped_anim_set_field_2 = (uint32 *)get_ped_anim_set_field(entity_3, buffer_1);
                if (ped_anim_set_field_2 && *ped_anim_set_field_2 == walk_override_setting) {
                    set_ped_anim_set(entity_3, ped_anim_set_field_2, walk_override_anim_set);
                    write_log_line("player anims walk off: ped %x -> %x", walk_override_ped_handle, walk_override_anim_set);
                }
            }
            walk_override_setting = 0;
        }
        LOW8(ped_anim_set_field) = (uint32)arg_1 != 0 && entity != 0 && entity != entity_2;
        if ((uint8)ped_anim_set_field == 1) {
            LOW32(ped_anim_set_field) = is_ped_safe_to_use(entity);
            if ((uint32)ped_anim_set_field) {
                ped_anim_set_field = (int *)get_ped_anim_set_field(entity, buffer_1);
                if (ped_anim_set_field) {
                    if (!buffer_1[0]) {
                        ped_anim_set_field_3 = ped_anim_set_field;
                        if (*ped_anim_set_field != (uint32)arg_1) {
                            get_entity_script_handle(entity, &walk_override_ped_handle);
                            ped_anim_set_field = (int *)get_entity_from_handle(&walk_override_ped_handle);
                            if (ped_anim_set_field == entity) {
                                walk_override_anim_set = *ped_anim_set_field_3;
                                walk_override_setting = arg_1;
                                set_ped_anim_set(entity, ped_anim_set_field_3, arg_1);
                                LOW8(ped_anim_set_field) = write_log_line("player anims walk on: ped %x, %x -> %x",
                                                                          walk_override_ped_handle, walk_override_anim_set, arg_1);
                            }
                        }
                    }
                }
            }
        }
    }
    return (char)ped_anim_set_field;
}

// Returns the address and value of a ped's animation set field.
int64 get_ped_anim_set_field(int64 entity, uint32 *pointer_1) {
    int64 ped_motion_component, value_2, value_3, result;
    int is_valid, value_1;

    ped_motion_component = get_ped_motion_component(entity);
    is_valid = is_valid_pointer(ped_motion_component);
    value_1 = 0;
    if (is_valid)
        value_2 = AT(uint64, ped_motion_component, 136);
    else
        value_2 = 0;
    if ((uint32)is_valid_pointer(value_2))
        value_1 = AT(uint32, value_2, 100);
    value_3 = ped_motion_component + 292;
    result = 0;
    *pointer_1 = value_1;
    if (is_valid)
        return value_3;
    return result;
}

// Writes a ped's animation set and marks it for refresh.
int64 set_ped_anim_set(int64 entity, uint32 *pointer_1, int arg_1) {
    int64 value_1, result;

    value_1 = game_411500(AT(uint32, entity, 156));
    *pointer_1 = arg_1;
    result = is_valid_pointer(value_1);
    if ((uint32)result)
        AT(uint8, value_1, 25145) = 1;
    return result;
}

// Gives a ped back its own walk set after a copied one. Careful: this C does not know where the original gets
// rax from; the ELF uses the exact code.
int64 restore_copied_walk_style() {
    int64 value_1, entity, entity_2, result;
    char value_2;
    int value_3;
    int *ped_anim_set_field;
    int *ped_anim_set_field_2;
    uint32 buffer_1[7];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    entity = get_entity_from_handle(&walk_style_source_ped);
    entity_2 = entity;
    value_2 = 1;
    if (entity && (ped_anim_set_field = (int *)get_ped_anim_set_field(entity, buffer_1)) != 0) {
        ped_anim_set_field_2 = ped_anim_set_field;
        if (*ped_anim_set_field == walk_style_original_model)
            set_ped_anim_set(entity_2, ped_anim_set_field, copied_walk_anim_set);
        value_2 = 0;
    } else {
        ped_anim_set_field_2 = 0;
    }
    if (is_walk_copy_requested)
        walk_copy_scheduled_value = 0;
    if (entity_2 && HIGH8(walk_copy_state_bytes))
        schedule_walk_copy_update(0);
    if (value_2)
        value_3 = 0;
    else
        value_3 = *ped_anim_set_field_2;
    result = write_log_line("walk copy off: ped %x, set %x back to %x (now %x)", (uint32)walk_style_source_ped, walk_style_original_model,
                            copied_walk_anim_set, value_3);
    walk_copy_state_bytes = 0;
    return result;
}

// Cancels the pending walk task and schedules applying a walk style.
int64 schedule_walk_copy_update(int arg_1) {
    int value_1;
    int64 result;

    value_1 = arg_1;
    if (HIGH8(walk_copy_state_bytes)) {
        call_native_int(NATIVE_CLEAR_PED_DESIRED_LOCO_MOTION_TYPE, &walk_style_source_ped, 2, 0, 0, 0);
        HIGH8(walk_copy_state_bytes) = 0;
    }
    if (!arg_1)
        value_1 = int_2ceae8;
    walk_copy_scheduled_value = value_1;
    is_walk_copy_requested = arg_1 != 0;
    result = (uint32)(menu_frame_counter + 15);
    int_2ceaf0 = menu_frame_counter + 15;
    return result;
}

// Finds the motion tree node of type 139 in an entity's animation tree.
int64 find_vehicle_motion_node(int64 entity) {
    int64 ped_motion_network;
    uint64 value_1;

    if (entity && (ped_motion_network = get_ped_motion_network(entity)) != 0 &&
        (value_1 = AT(uint32, ped_motion_network, 16), value_1 <= 7))
        return find_tree_node_by_type(*(uint64 *)(ped_motion_network + 8 * value_1 + 32), 6);
    else
        return 0;
}

// Returns the validated data pointer of the entity's found motion node.
int64 get_motion_node_data(int64 entity) {
    int64 vehicle_motion_node, value_1, value_2;
    int is_valid;

    vehicle_motion_node = find_vehicle_motion_node(entity);
    if (vehicle_motion_node)
        value_1 = AT(uint64, vehicle_motion_node, 296);
    else
        value_1 = 0;
    is_valid = is_valid_pointer(value_1);
    value_2 = 0;
    if (is_valid)
        return value_1;
    return value_2;
}

// Returns a table value for the front, side or back quarter of an angle.
int64 pick_direction_from_angle(float amount_1) {
    int64 value_1;

    if (AS_FLOAT(LOW32(amount_1) & 0x7FFFFFFF) >= 0.78539997) {
        if (AS_FLOAT(LOW32(amount_1) & 0x7FFFFFFF) <= 2.3562)
            value_1 = 2LL * (amount_1 <= 0.0) + 1;
        else
            value_1 = 2;
    } else {
        value_1 = 0;
    }
    return animations_data_2415a0[value_1];
}

// Returns a ped's validated animation network pointer.
int64 get_ped_motion_network(int64 arg_1) {
    int64 value_1, value_2, value_3;
    int is_valid;

    value_1 = game_411360(AT(uint32, arg_1, 156));
    if ((uint32)is_valid_pointer(value_1))
        value_2 = AT(uint64, value_1, 1616);
    else
        value_2 = 0;
    is_valid = is_valid_pointer(value_2);
    value_3 = 0;
    if (is_valid)
        return value_2;
    return value_3;
}

// Searches an animation tree recursively for a node of type 139.
int64 find_tree_node_by_type(int64 arg_1, int arg_2) {
    int64 result, value_2, value_3;
    int value_1;

    if (!(uint32)is_valid_pointer(arg_1))
        return 0;
    if ((AT(uint32, arg_1, 208) & 0x7FF) == 0x8B)
        return arg_1;
    value_1 = AT(uint32, arg_1, 104) & ~(AT(int, arg_1, 104) >> 31);
    value_2 = 8;
    if (value_1 < 8)
        value_2 = (uint32)value_1;
    value_3 = 0;
    for (result = 0; arg_2 && !result; result = find_tree_node_by_type(*(uint64 *)(arg_1 + 8 * value_3++ + 32), arg_2 - 1)) {
        if (value_2 == value_3)
            return 0;
    }
    return result;
}

// Checks a clip is loaded and plays it on the ped's motion network.
int64 insert_clip_into_network(int64 tracked_entity_slot, int64 arg_1, uint32 *pointer_1) {
    int64 ped_motion_network, ped_motion_network_2, value_2;
    uint32 value_1, value_3;

    ped_motion_network = get_ped_motion_network(arg_1);
    value_1 = 0;
    if (ped_motion_network) {
        ped_motion_network_2 = ped_motion_network;
        value_2 = 0;
        if ((call_native_int(NATIVE_SET_PED_MELEE_ACTION, (int128 *)tracked_entity_slot, 3, *pointer_1, 0, 0) & 1) != 0)
            value_2 = game_337BD50(ped_motion_network_2);
    } else {
        value_2 = 0;
    }
    if ((uint32)is_valid_pointer(value_2)) {
        value_3 = pointer_1[2];
        if (value_3)
            AT(uint32, value_2, 1568) = value_3;
        AT(uint8, value_2, 2694) |= 0x40u;
        return 1;
    }
    return value_1;
}

// Reads a float motion parameter by its name hash.
int64 read_motion_parameter(int64 arg_1, int64 arg_2, uint32 *pointer_1) {
    uint32 *motion_parameter_pointer;

    motion_parameter_pointer = (uint32 *)find_motion_parameter_pointer(arg_1, arg_2);
    if (motion_parameter_pointer)
        *pointer_1 = *motion_parameter_pointer;
    return motion_parameter_pointer != 0;
}

// Finds the value slot of a parameter hash in a motion network.
int64 find_motion_parameter_pointer(int64 arg_1, uint32 arg_2) {
    uint32 value_1, value_4, mix_hash_bits_2, mix_hash_bits_3, value_10;
    int64 value_2, value_3, value_5, value_6, value_12, value_13, value_15;
    int value_7, value_8, value_9, value_11, value_14;
    uint8 *i;

    if (!(uint32)is_valid_pointer(arg_1))
        return 0;
    value_1 = 0;
    if (AT(uint32, arg_1, 40))
        return 0;
    value_3 = AT(uint64, arg_1, 32);
    value_4 = 64;
    if (AT(uint32, arg_1, 28) < 0x40u)
        value_4 = AT(uint32, arg_1, 28);
    value_2 = value_3 + 8;
    while ((uint32)is_valid_pointer(value_3) && value_1 < value_4) {
        if (!*(uint32 *)(value_2 - 8) && *(uint32 *)(value_2 - 4) == arg_2) {
            if ((AT(uint8, value_2, 6) & 3) != 0)
                return value_2;
            break;
        }
        ++value_1;
        value_2 += 16;
        value_3 += 16;
    }
    value_5 = AT(uint64, arg_1, 16);
    if ((uint32)is_valid_pointer(value_5) && (value_6 = AT(uint64, value_5, 8)) != 0) {
        value_7 = *(uint32 *)value_5;
    } else {
        value_6 = 0;
        value_7 = 0;
    }
    mix_hash_bits_2 = mix_hash_bits(arg_2);
    value_2 = 0;
    if ((uint32)is_valid_pointer(value_6)) {
        if ((uint32)(value_7 - 4097) >= 0xFFFFF000) {
            value_2 = 0;
            if (((value_7 - 1) & value_7) == 0) {
                mix_hash_bits_3 = mix_hash_bits_2;
                value_8 = mix_hash_bits_2 & 0x7F;
                value_9 = 0;
                value_10 = mix_hash_bits_3 >> 7;
            LABEL_22:
                if (value_9 != value_7) {
                    value_11 = 0;
                    value_12 = 0;
                    value_13 = (value_7 - 1) & value_10;
                    for (i = (uint8 *)(value_6 + 1168 * value_13);; ++i) {
                        if (value_12 == 1152) {
                            if (value_11)
                                return value_2;
                            ++value_9;
                            ++value_10;
                            goto LABEL_22;
                        }
                        value_14 = *i;
                        if (value_8 == value_14 && *(uint32 *)(value_6 + 1168 * value_13 + value_12 + 16) == arg_2)
                            break;
                        value_12 += 72;
                        value_11 |= __OFSUB__(-(char)value_14, 1);
                    }
                    if (*(uint32 *)(value_12 + value_6 + 1168LL * (uint32)value_13 + 24))
                        return 0;
                    value_2 = 0;
                    value_15 = 1168LL * (uint32)value_13 + value_6;
                    if (!*(uint64 *)(value_12 + value_15 + 72))
                        return value_12 + value_15 + 28;
                }
            }
        }
    }
    return value_2;
}

// Stops the animation on a listed ped and unfreezes it once.
int64 stop_spooner_ped_animation(uint32 arg_1, int arg_2) {
    uint64 value_1;
    int64 value_2, entity, entity_2, value_3, result, value_5, value_6;
    uint32 value_4;
    int128 wide_1;
    Vec256 vector_1, vector_2;
    uint64 buffer_1[2];
    uint64 buffer_2[8];

    value_1 = arg_1;
    value_2 = 16LL * (int)arg_1;
    entity = get_entity_from_handle((uint64 *)(value_2 + animated_ped_handles));
    entity_2 = entity;
    if (entity)
        value_3 = game_AC5720(AT(uint32, entity, 156));
    else
        value_3 = 0;
    buffer_1[0] = *(uint64 *)(animated_ped_handles + 16LL * (int)arg_1);
    result = *(uint64 *)(animated_ped_handles + value_2 + 8);
    value_6 = 0;
    buffer_2[0] = buffer_1[0];
    buffer_1[1] = result;
    vector_1 = block_244a20;
    buffer_2[1] = result;
    buffer_2[2] = 1;
    memset(&vector_2, 0, sizeof(vector_2));
    if (entity_2) {
        result = is_ped_safe_to_use(entity_2);
        if ((uint32)result) {
            if (arg_2 && (get_ped_vehicle((int128 *)(animated_ped_handles + value_2), &wide_1), wide_1 == 0)) {
                *(uint128 *)&vector_1.m256_f32[4] = 0u;
                value_4 = 4;
                value_5 = NATIVE_CLEAR_PED_TASKS_IMMEDIATELY;
            } else {
                value_4 = 7;
                value_5 = NATIVE_CLEAR_PED_TASKS_ADVANCED;
            }
            call_native_guarded(value_5, buffer_1, value_4, &vector_2);
            result = is_valid_pointer(value_3);
            if ((uint32)result && (AT(uint8, value_3, 16) & 0x10) == 0) {
                result = animated_spooner_ped_mask;
                if (!_bittest64(&result, value_1)) {
                    result = call_native_guarded(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, buffer_2, 3u, &vector_2);
                    animated_spooner_ped_mask |= 1LL << value_1;
                }
            }
        }
    }
    return result;
}

// ============================================================================
//  Scenario And Actions
// ============================================================================

// Starts and stops the peeing action on foot.
char update_pee_action() {
    int current_pee_action_request, current_game_blocking_state_flags, is_any_ped_state_active_2;
    int64 entity, game_timer, ped_2, entity_2, value_5, value_6, game_timer_2;
    uint8 current_pee_witness_count;
    uint64 i, ped;
    char value_1;
    uint32 value_2, value_4, value_7;
    bool value_3;
    double atan2_approx_2;
    int128 wide_1, wide_2, model_hash;
    Vec256 vector_1;
    float amount_1, amount_2;
    char *text;
    uint8 *text_2;
    uint8 *text_3;
    float buffer_1[3];

    current_pee_action_request = pee_action_request;
    LOW8(entity) = pee_action_stage;
    LOW8(amount_1) = pee_action_request != 0;
    LOW8(amount_2) = (uint8)pee_action_stage == 1;
    if (!pee_action_request && !(uint8)pee_action_stage && !pee_witness_count)
        return entity;
    pee_action_request = 0;
    current_game_blocking_state_flags = game_blocking_state_flags;
    game_timer = call_native_no_result_buffer(NATIVE_GET_GAME_TIMER, 0, 0);
    LOW8(entity) = current_game_blocking_state_flags == 0;
    if (current_game_blocking_state_flags != 0 && (current_game_blocking_state_flags & 0xFFFFFFDD) == 0 && !integrity_block_frame)
        return entity;
    current_pee_witness_count = pee_witness_count;
    value_7 = game_timer - pee_action_frame_state[0];
    if ((uint8)pee_action_stage == 0 && pee_witness_count != 0 && (uint32)(game_timer - animations_int_2eefb4) >= 0xFA1) {
        game_timer_2 = game_timer;
        for (i = 0; i < current_pee_witness_count; ++i) {
            if (*((uint8 *)&pee_action_frame_state[28] + i)) {
                ped = get_ped_by_pool_index(pee_action_frame_state[i + 3] & 0x1FFFF);
                if (ped) {
                    ped_2 = ped;
                    if (AT(uint32, ped, 156) == pee_action_frame_state[i + 3]) {
                        if ((uint32)is_ped_a_free_target(ped, 0, 0)) {
                            get_entity_script_handle(ped_2, &wide_2);
                            call_entity_task_native(&wide_2);
                        }
                    }
                }
            }
            current_pee_witness_count = pee_witness_count;
        }
        LOW32(game_timer) = game_timer_2;
        pee_witness_count = 0;
    }
    LOW32(entity) = get_player_position(&model_hash, buffer_1);
    if (current_game_blocking_state_flags)
        goto LABEL_20;
    if (!(uint32)entity)
        goto LABEL_20;
    if (integrity_block_frame)
        goto LABEL_20;
    entity = get_entity_from_handle(&model_hash);
    if (!entity)
        goto LABEL_20;
    if (!(uint8)pee_action_stage) {
        if (!current_pee_action_request)
            return entity;
    LABEL_34:
        if (get_ped_vehicle(&model_hash, &wide_2) || (uint32)is_any_ped_state_active(&model_hash, 2u, 9u) || !has_free_task_slots()) {
            text = "Not now: on foot, standing on the ground";
        } else {
            if (!animations_int_2cb160 ||
                (uint32)get_player_character_number() == 1 && (uint32)is_any_ped_state_active(&model_hash, 9u, 0xAu)) {
                wide_1 = model_hash;
                vector_1 = animations_block_2454a0;
                value_5 = 3212836864LL;
                value_6 = 0;
                LOW8(entity) = call_native_no_result_buffer(NATIVE_TASK_START_SCENARIO_IN_PLACE_HASH, &wide_1, 8);
                if (!animations_byte_2ef01b) {
                    animations_byte_2ef01b = 1;
                    text_3 = translate_text("Left stick: zip up and walk away. Cross / Square: stop at once.");
                    LOW8(entity) = set_game_text_translated(text_3);
                }
                pee_action_stage = 1;
                pee_step_started_at = game_timer;
                goto LABEL_59;
            }
            text = "Jason only (switch Jason only off)";
        }
        text_2 = translate_text(text);
        LOW8(entity) = show_refusal_message(text_2);
        return entity;
    }
    entity_2 = entity;
    entity = get_ped_vehicle(&model_hash, &wide_2);
    if (entity || (LOW32(entity) = is_any_ped_state_active(&model_hash, 2u, 5u), (uint32)entity)) {
    LABEL_20:
        if (!(uint8)pee_action_stage)
            return entity;
    LABEL_21:
        LOW8(pee_action_stage) = 0;
        animations_int_2eefb4 = game_timer;
        return entity;
    }
    LOW8(entity) = pee_action_stage;
    if ((uint8)pee_action_stage == 0 && current_pee_action_request != 0)
        goto LABEL_34;
    if (!(uint8)pee_action_stage)
        return entity;
    value_1 = LOW8(amount_2) & LOW8(amount_1);
    is_any_ped_state_active_2 = is_any_ped_state_active(&model_hash, 0, 2u);
    if ((uint8)pee_action_stage != 2) {
        value_4 = value_7;
        if (is_any_ped_state_active_2) {
            if (!is_menu_open && (pressed_pad_buttons & 0xC000) != 0) {
                LOW8(entity) = call_entity_task_native(&model_hash);
                if (value_1) {
                    LOW8(entity) = call_native_int(NATIVE_SET_PED_SHOULD_PLAY_NORMAL_SCENARIO_EXIT, &model_hash, 2, 0, 0, 0);
                    pee_action_frame_state[0] = game_timer;
                }
                goto LABEL_21;
            }
            LOW8(entity) = is_menu_open == 0;
            if (is_menu_open == 0 && value_7 >= 0x4B0) {
                if ((uint8)left_stick_y < 0x4Eu)
                    goto LABEL_58;
                LOW8(entity) = left_stick_y;
                if ((uint8)left_stick_y > 0xB2u)
                    goto LABEL_58;
            }
            if (animations_int_2cb164) {
                LOW8(entity) = game_timer - pee_step_started_at;
                if ((uint32)(game_timer - pee_step_started_at) >= 0xFA) {
                    pee_step_started_at = game_timer;
                    LOW8(entity) = react_witnesses_to_peeing(&model_hash, entity_2, buffer_1, value_7);
                }
            }
        } else {
            LOW8(entity) = HIGH8(pee_action_stage) == 0;
            if (HIGH8(pee_action_stage) != 0 || value_7 < 0x28A ||
                (LOW32(entity) = has_free_task_slots(), value_4 = value_7, !(uint32)entity)) {
                value_3 = value_4 >= 0xDAD;
                goto LABEL_61;
            }
            amount_1 = buffer_1[0];
            amount_2 = buffer_1[1];
            value_7 = LOW32(buffer_1[2]);
            atan2_approx_2 = AS(double, atan2_approx(AS(vec_f4, AS_FLOAT(AT(uint32, entity_2, 80) ^ 0x80000000)),
                                                     AS(vec_f4, AS_DOUBLE((uint64)AT(uint32, entity_2, 84)))));
            create_explosion_at(&model_hash, 0xA1FE7ED0, amount_1, amount_2, *(float *)&value_7, *(float *)&atan2_approx_2);
            HIGH8(pee_action_stage) = 1;
            pee_action_frame_state[0] = game_timer;
            LOW8(entity) = write_log_line("pee: at position");
        }
        if (!value_1)
            return entity;
    LABEL_58:
        LOW8(entity) = call_native_int(NATIVE_SET_PED_SHOULD_PLAY_NORMAL_SCENARIO_EXIT, &model_hash, 2, 0, 0, 0);
        LOW8(pee_action_stage) = 2;
    LABEL_59:
        pee_action_frame_state[0] = game_timer;
        return entity;
    }
    value_2 = value_7;
    if (((uint8)is_any_ped_state_active_2 & (value_7 >= 0x709)) == 1) {
        call_entity_task_native(&model_hash);
        value_2 = value_7;
    }
    LOW8(entity) = value_2 >= 0x709;
    value_3 = value_2 >= 0x709 || is_any_ped_state_active_2 == 0;
LABEL_61:
    if (value_1) {
        LOW8(entity) = call_native_int(NATIVE_SET_PED_SHOULD_PLAY_NORMAL_SCENARIO_EXIT, &model_hash, 2, 0, 0, 0);
        LOW8(pee_action_stage) = 2;
        pee_action_frame_state[0] = game_timer;
    }
    if (value_3)
        goto LABEL_21;
    return entity;
}

// Loads or releases the auto dodge clip sets.
int64 request_dodge_clip_sets(int arg_1) {
    int64 i, value_1, result;
    char *text_1;

    if (arg_1 != animations_int_2f1b60) {
        text_1 = (char *)&animations_data_2f1b40;
        animations_int_2f1b60 = arg_1;
        for (i = 8; i != 32; i += 12) {
            if (arg_1)
                value_1 = *(uint32 *)((char *)&data_27b650 + i);
            else
                value_1 = 0;
            game_1FC1010(text_1, value_1, 7, 1, 0xFFFF);
            text_1 += 16;
        }
        return write_log_line("auto dodge: clip sets held %d", arg_1);
    }
    return result;
}

// Sets ped flags for auto dodge and restores them later.
int64 set_dodge_ped_flags(int64 tracked_entity_slot, int arg_1) {
    int value_1, value_2, value_3;

    value_1 = 1;
    value_2 = 1;
    if (!arg_1)
        value_2 = int_2f1abc;
    call_native_int(NATIVE_SET_PED_CONFIG_FLAG, (int128 *)tracked_entity_slot, 4, 1033, value_2, 0);
    value_3 = 1;
    if (!arg_1)
        value_3 = int_2f1ac0;
    call_native_int(NATIVE_SET_ENTITY_GHOSTED, (int128 *)tracked_entity_slot, 3, value_3, 0, 0);
    if (!arg_1)
        value_1 = int_2f1ac4;
    return call_native_int(NATIVE_SET_SHOULD_PED_REACT_TO_EVENTS, (int128 *)tracked_entity_slot, 3, value_1, 0, 0);
}

// Returns why an action cannot start, such as no control or in a vehicle.
char *get_action_block_reason(int64 job_entity) {
    int64 value_2, value_3;
    char native_result;
    char *value_1;
    uint64 buffer_1[8];

    if ((game_blocking_state_flags & 0xFFFFFFFD) != 0)
        return "no control";
    value_1 = "dance, flip or prone";
    if (!is_emote_targeting_active && !int_2ebbe8 && !(uint32)long_2f1bf8) {
        if (get_ped_vehicle((int128 *)job_entity, buffer_1)) {
            return "vehicle";
        } else {
            value_1 = 0;
            value_2 = 0;
            while (1) {
                value_3 = value_2 + 16;
                if (value_2 == 112)
                    break;
                native_result = call_native_int(*(uint64 *)((char *)&animations_data_2251b0 + value_2), (int128 *)job_entity, 3, 0, 0, 0);
                value_2 = value_3;
                if ((native_result & 1) != 0)
                    return *(char **)((char *)&animations_data_2251b0 + value_3 - 8);
            }
        }
    }
    return value_1;
}

// Releases a held ped state and clears its flags.
int64 end_scripted_ped_pose(int128 *pointer_1, int arg_1) {
    int64 entity, value_1, result;
    int value_2;

    entity = get_entity_from_handle(pointer_1);
    if (entity)
        value_1 = game_4788D0(AT(uint32, entity, 156));
    else
        value_1 = 0;
    result = is_valid_pointer(value_1);
    value_2 = result;
    if (int_2f1c00)
        result = set_ped_state_flag_hash(pointer_1, 0);
    if (arg_1) {
        call_ped_flag_native(pointer_1, 0, 0);
        result = call_ped_hash_native(pointer_1, 0x9072A713);
    } else if (value_2) {
        AT(uint8, value_1, 31) &= ~8u;
    }
    int_2f1c00 = 0;
    LOW32(long_2f1bf8) = 0;
    return result;
}

// Adds or removes a hashed flag on the ped's component. Careful: this C does not know where the original gets
// rax from; the ELF uses the exact code.
int64 set_ped_state_flag_hash(int64 arg_1, int arg_2) {
    int64 value_1, entity, value_2, result, value_3;
    char buffer_1[25];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH8(value_1);
    entity = get_entity_from_handle((uint64 *)arg_1);
    if (entity)
        value_2 = game_4145D0(AT(uint32, entity, 156));
    else
        value_2 = 0;
    buffer_1[0] = 1;
    result = is_valid_pointer(value_2);
    if ((uint32)result) {
        game_401050(GAME_EAB6F10);
        value_3 = value_2 + 64;
        if (arg_2)
            game_9E59D0(value_3, 0x1D9ED3EEFLL, buffer_1, 250);
        else
            game_22CEC70(value_3, 0x1D9ED3EEFLL);
        return game_401000(GAME_EAB6F10);
    }
    return result;
}

// Restores the ped's collision, freeze and animation and clears the state.
int64 end_scenario_on_ped(void) {
    int64 result;

    if (is_dive_move_active)
        scenario_restore_ped = scenario_ped;
    if (get_entity_from_handle(&scenario_ped)) {
        set_ped_collision_state(&scenario_ped, 1u);
        set_ped_scenario_freeze(&scenario_ped, 1);
    }
    result = update_idle_scenario_animation(&scenario_ped, 0);
    is_scenario_on_ped_active = 0;
    return result;
}

// Sets collision on a ped entity.
int64 set_ped_collision_state(int64 tracked_entity_slot, uint32 arg_1) {
    int64 result;

    result = get_entity_from_handle((uint64 *)tracked_entity_slot);
    if (result) {
        result = game_4113B0(AT(uint32, result, 156));
        if (result)
            return call_native_int(NATIVE_SET_PED_GRAVITY, (int128 *)tracked_entity_slot, 3, arg_1, 0, 0);
    }
    return result;
}

// Freezes or unfreezes a ped unless a setting forbids it.
int64 set_ped_scenario_freeze(int64 model_hash, int arg_1) {
    int64 value_1;

    value_1 = 0;
    if (arg_1)
        LOW8(value_1) = is_special_ped_state_active == 0;
    return call_native_int(NATIVE_SET_PED_CAN_RAGDOLL, (int128 *)model_hash, 3, value_1, 0, 0);
}

// Loads, plays or removes a specific animation on a ped.
int64 update_idle_scenario_animation(int128 *tracked_entity_slot, int arg_1) {
    int64 result, anim_dictionary, value_2, value_3, value_4;
    uint32 value_1;
    Vec256 vector_1;
    int128 wide_1;

    result = (uint32)idle_scenario_state;
    memset(&vector_1, 0, sizeof(vector_1));
    if (arg_1) {
        if (idle_scenario_state) {
            result = idle_scenario_frame_count / 0xFu;
            if (idle_scenario_frame_count % 0xFu == 2) {
                result = call_native_one_argument(NATIVE_HAS_ANIM_DICT_LOADED, 2060301562);
                if ((uint32)result) {
                    value_1 = animations_int_2f1eac;
                    if (!animations_int_2f1eac) {
                        result = find_anim_dictionary(2060301562);
                        if (!result)
                            return result;
                        anim_dictionary = result;
                        result = list_dictionary_clips(result, &wide_1, 1u);
                        if ((int)result <= 0)
                            return result;
                        value_1 = 1155669136;
                        if (!dictionary_has_clip(anim_dictionary, 1155669136))
                            value_1 = wide_1;
                        animations_int_2f1eac = value_1;
                    }
                    wide_1 = *tracked_entity_slot;
                    value_2 = 2060301562;
                    value_3 = value_1;
                    value_4 = 1;
                    result = call_native_guarded(NATIVE_IS_ENTITY_PLAYING_ANIM, &wide_1, 5u, &vector_1);
                    if ((LOW8(vector_1.m256_f32[0]) & 1) == 0) {
                        result = has_free_task_slots();
                        if ((uint32)result) {
                            result = play_animation_default(tracked_entity_slot, 2060301562, (uint32)animations_int_2f1eac, 1);
                            idle_scenario_state = 2;
                        }
                    }
                }
            }
        } else {
            idle_scenario_state = 1;
            animations_int_2f1eac = 0;
            result = call_native_one_argument(NATIVE_DOES_ANIM_DICT_EXIST, 2060301562);
            if ((uint32)result)
                return call_native_one_argument(NATIVE_REQUEST_ANIM_DICT, 2060301562);
        }
    } else {
        if (idle_scenario_state == 2) {
            if (get_entity_from_handle(tracked_entity_slot) &&
                !call_native_int(NATIVE_GET_VEHICLE_PED_IS_USING, tracked_entity_slot, 3, 0, 0, 0))
                call_native_int(NATIVE_CLEAR_PED_TASKS, tracked_entity_slot, 4, 0, 0, 0);
            result = (uint32)idle_scenario_state;
        }
        if ((uint32)result)
            result = call_native_one_argument(NATIVE_REMOVE_ANIM_DICT, 2060301562);
        idle_scenario_state = 0;
    }
    return result;
}

// ============================================================================
//  Pose Math
// ============================================================================

// Checks a rotation against the ring of rotations the menu wrote lately.
int64 was_quaternion_written_recently(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 value_1;
    uint32 value_2;
    int memcmp_2;
    Vec128 buffer_1[4];

    buffer_1[0] = vector_1;
    value_1 = 6;
    value_2 = 1;
    while (value_1 != 262) {
        memcmp_2 = memcmp(buffer_1, &flip_pose_data[value_1], 0x10u);
        value_1 += 2;
        if (!memcmp_2)
            return value_2;
    }
    return 0;
}

// Takes parts marked as missing from a fallback vector.
int128 fill_missing_vector_parts(int128 *pointer_1, int128 *pointer_2) {
    int64 value_1;
    int128 value_2, wide_1;

    value_1 = 0;
    value_2 = *pointer_1;
    wide_1 = *pointer_2;
    while (value_1 != 4) {
        if (*((uint32 *)&value_2 + value_1) == -1)
            *((uint32 *)&value_2 + value_1) = *((uint32 *)&wide_1 + value_1);
        ++value_1;
    }
    return value_2;
}

// Scales a rotated offset and limits its first two parts to 0.45.
int64 clamp_scaled_offset_vector(Vec128 *pointer_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_5, vector_6;
    Vec128 vector_4;
    int64 result;
    uint128 buffer_1[2];

    vector_2.m128_i32[0] = pointer_1[3].m128_i32[2];
    vector_2.m128_i32[1] = vector_2.m128_i32[0];
    vector_2.m128_i32[2] = vector_2.m128_i32[0];
    vector_2.m128_i32[3] = vector_2.m128_i32[0];
    buffer_1[1] = AS(uint128, vector_2);
    vector_3 = v_mulps(AS(Vec128, rotate_vector_by_quaternion(AS(vec_f4, pointer_1[5]), AS(vec_f4, vector_1))), vector_2);
    vector_4 = v_pmovsxbd((Vec128)0x3020100u);
    result = 0;
    while ((uint32)result != 2) {
        buffer_1[0] = AS(uint128, vector_3);
        vector_5 = (Vec128) * ((uint32 *)buffer_1 + (result & 3));
        vector_6 = (Vec128)0x3EE66666u;
        vector_6.m128_i32[0] = minf(0.44999999, vector_5.m128_f32[0]);
        vector_5.m128_i32[0] = v_blendvps(vector_6, (Vec128)0xBEE66666, v_cmpltss(vector_5, (Vec128)0xBEE66666)).m128_u32[0];
        vector_6.m128_i32[0] = result;
        result = (uint32)(result + 1);
        vector_5.m128_i32[1] = vector_5.m128_i32[0];
        vector_5.m128_i32[2] = vector_5.m128_i32[0];
        vector_5.m128_i32[3] = vector_5.m128_i32[0];
        vector_6.m128_i32[1] = vector_6.m128_i32[0];
        vector_6.m128_i32[2] = vector_6.m128_i32[0];
        vector_6.m128_i32[3] = vector_6.m128_i32[0];
        vector_3 = v_blendvps(vector_3, vector_5, (Vec128)v_pcmpeqd((Vec128)vector_6, vector_4));
    }
    return result;
}

// Adds a swinging bone with its target position to the simulation list.
void add_secondary_motion_point(int64 arg_1, int64 arg_2, int16 arg_3, uint32 arg_4, char arg_5, int64 arg_6, double multiply_quaternions_2,
                                vec_f4 vector_1_in, double amount_1, double amount_2) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 value_1, value_3, value_5, value_7, value_8, value_11;
    int16 value_2;
    Vec128 vector_2, vector_3, vector_4;
    int128 wide_1, slerp_quaternions_2, wide_2;
    double dot_product_4d_2, dot_product_4d_3, normalize_vector4_2, dot_product_4d_4, dot_product_4d_5, dot_product_4d_6,
        normalize_vector4_3, dot_product_4d_7, normalize_vector4_4, normalize_vector4_5;
    char value_4, value_6, value_9, value_10, value_12;

    value_1 = AT(int, arg_1, 14676);
    value_2 = arg_4;
    if (value_1 >= 256 || (arg_4 & 0x80000000) != 0 || arg_4 >= AT(uint32, arg_1, 32))
        return;
    value_3 = 48LL * arg_4;
    vector_2.m128_u64[0] = *(uint64 *)(arg_2 + value_3 + 16);
    wide_1 = AT(uint128, arg_2, value_3);
    value_8 = value_3;
    vector_2.m128_i32[2] = *(uint32 *)(arg_2 + value_3 + 24);
    vector_2.m128_i32[3] = 0;
    vector_4 = vector_2;
    value_9 = 2;
    normalize_vector4_5 = multiply_quaternions_2;
    value_11 = arg_6;
    value_12 = arg_5;
    wide_2 = wide_1;
    value_10 = 1;
    if (*(float *)&amount_1 > 0.0) {
        dot_product_4d_2 = dot_product_4d(AS(vec_f4, *(double *)&wide_1), AS(vec_f4, *(double *)&wide_1));
        if (*(float *)&dot_product_4d_2 > 0.98000002) {
            multiply_quaternions_2 = normalize_vector4_5;
            if (*(float *)&dot_product_4d_2 >= 1.02) {
                *(uint64 *)&amount_1 = LOW32(amount_1);
                goto LABEL_12;
            }
            dot_product_4d_3 = dot_product_4d(AS(vec_f4, normalize_vector4_5), AS(vec_f4, normalize_vector4_5));
            if (*(float *)&dot_product_4d_3 > 0.98000002) {
                wide_1 = wide_2;
                if (*(float *)&dot_product_4d_3 < 1.02) {
                    normalize_vector4_4 = AS(double, normalize_vector4(AS(vec_f4, *(double *)&wide_2)));
                    normalize_vector4_2 = AS(double, normalize_vector4(AS(vec_f4, normalize_vector4_5)));
                    dot_product_4d_4 = dot_product_4d(AS(vec_f4, normalize_vector4_4), AS(vec_f4, normalize_vector4_2));
                    wide_1 = wide_2;
                    multiply_quaternions_2 = normalize_vector4_5;
                    *(uint64 *)&amount_1 = LOW32(amount_1);
                    arg_6 = value_11;
                    arg_5 = value_12;
                    if (AS_FLOAT(LOW32(dot_product_4d_4) & 0x7FFFFFFF) < 0.99998999) {
                        value_9 = 3;
                        value_10 = 0;
                    }
                    goto LABEL_14;
                }
                *(uint64 *)&amount_1 = LOW32(amount_1);
                multiply_quaternions_2 = normalize_vector4_5;
            LABEL_13:
                arg_6 = value_11;
                arg_5 = value_12;
                goto LABEL_14;
            }
        }
        *(uint64 *)&amount_1 = LOW32(amount_1);
        multiply_quaternions_2 = normalize_vector4_5;
    LABEL_12:
        wide_1 = wide_2;
        goto LABEL_13;
    }
LABEL_14:
    if (*(float *)&amount_2 <= 0.0)
        goto LABEL_21;
    dot_product_4d_5 = dot_product_4d(AS(vec_f4, *(double *)vector_4.m128_u64), AS(vec_f4, *(double *)vector_4.m128_u64));
    wide_1 = wide_2;
    multiply_quaternions_2 = normalize_vector4_5;
    *(uint64 *)&amount_1 = LOW32(amount_1);
    arg_5 = value_12;
    arg_6 = value_11;
    if (*(float *)&dot_product_4d_5 >= 4.0 ||
        (dot_product_4d_6 = dot_product_4d(AS(vec_f4, *(double *)vector_1.m128_u64), AS(vec_f4, *(double *)vector_1.m128_u64)),
         wide_1 = wide_2, multiply_quaternions_2 = normalize_vector4_5, *(uint64 *)&amount_1 = LOW32(amount_1), arg_5 = value_12,
         arg_6 = value_11, *(float *)&dot_product_4d_6 >= 4.0)) {
    LABEL_21:
        if (value_10)
            return;
        value_4 = 1;
        goto LABEL_23;
    }
    *(uint64 *)&normalize_vector4_3 = v_subps(vector_4, vector_1).m128_u64[0];
    dot_product_4d_7 = dot_product_4d(AS(vec_f4, normalize_vector4_3), AS(vec_f4, normalize_vector4_3));
    wide_1 = wide_2;
    multiply_quaternions_2 = normalize_vector4_5;
    *(uint64 *)&amount_1 = LOW32(amount_1);
    arg_5 = value_12;
    arg_6 = value_11;
    value_4 = value_9;
    if (*(float *)&dot_product_4d_7 <= 0.000001)
        value_4 = 1;
    if (((*(float *)&dot_product_4d_7 <= 0.000001) & (uint8)value_10) == 0) {
    LABEL_23:
        AT(uint32, arg_1, 14676) = value_1 + 1;
        value_5 = arg_1 + 80 * value_1 + 18784;
        AT(uint16, value_5, 72) = arg_3;
        AT(uint16, value_5, 74) = value_2;
        AT(uint8, value_5, 77) = arg_5;
        AT(uint64, value_5, 64) = arg_6;
        AT(uint8, value_5, 76) = value_4;
        if ((value_4 & 1) != 0) {
            *((uint64 *)&slerp_quaternions_2 + 1) = *((uint64 *)&wide_1 + 1);
            *(uint128 *)value_5 = wide_1;
            value_6 = value_4;
            *(double *)&slerp_quaternions_2 =
                ((double (*)())slerp_quaternions)(*(double *)&wide_1, multiply_quaternions_2, amount_1, amount_2);
            *(uint128 *)(arg_1 + 80 * value_1 + 18800) = slerp_quaternions_2;
            value_4 = value_6;
            AT(uint128, arg_2, value_8) = *(uint128 *)(arg_1 + 80 * value_1 + 18800);
        }
        if ((value_4 & 2) != 0) {
            vector_3.m128_i32[0] = LOW32(amount_2);
            vector_3.m128_i32[1] = LOW32(amount_2);
            vector_3.m128_i32[2] = LOW32(amount_2);
            vector_3.m128_i32[3] = LOW32(amount_2);
            value_7 = arg_2 + value_8 + 16;
            *(Vec128 *)(arg_1 + 80 * value_1 + 18816) = vector_4;
            *(Vec128 *)(arg_1 + 80 * value_1 + 18832) = v_fmadd213ps(v_subps(vector_1, vector_4), vector_3, vector_4);
            AT(uint32, value_7, 8) = *(uint32 *)(arg_1 + 80 * value_1 + 18840);
            *(uint64 *)value_7 = *(uint64 *)(arg_1 + 80 * value_1 + 18832);
        }
    }
}

// Compares values against a repeating vector, skipping NaN entries.
int64 do_floats_match_ignoring_nan(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 value_1, value_2, result;
    float amount_1;

    value_1 = arg_3;
    value_2 = 0;
    result = 1;
    while (value_1 != value_2) {
        amount_1 = *(float *)(arg_1 + 4 * value_2);
        if (amount_1 != NAN && *(float *)(arg_2 + 4 * (value_2 & 3)) != amount_1)
            return 0;
        ++value_2;
    }
    return result;
}

// Adds velocity times a set delay to a position.
vec_f4 predict_position_by_velocity(Vec128 *pointer_1) {
    Vec128 result, vector_1, vector_2;

    result = pointer_1[1];
    if (remote_car_rotation_percent) {
        vector_2 = pointer_1[1];
        vector_1 = pointer_1[2];
        *(double *)vector_1.m128_u64 =
            AS(double, rotate_vector_by_quaternion(AS(vec_f4, *(double *)vector_1.m128_u64),
                                                   AS(vec_f4, (float)remote_car_rotation_percent * 0.0099999998)));
        return AS(vec_f4, v_addps(vector_2, vector_1));
    }
    return AS(vec_f4, result);
}

// ============================================================================
//  Animation Lookup
// ============================================================================

// Finds a dictionary and clip pair in the built-in animation table.
int64 find_animation_table_index(int arg_1, int arg_2) {
    int value_1;
    int64 result, value_2;

    value_1 = 180;
    result = -1;
    while (value_1 >= 0) {
        value_2 = 24LL * (uint32)value_1;
        if (*(uint32 *)((char *)&data_223360 + value_2) == arg_1 && *(uint32 *)((char *)&data_223360 + value_2 + 4) == arg_2)
            return (uint32)value_1;
        --value_1;
    }
    return result;
}

// Writes an animation's menu name with its gender tag.
int64 copy_animation_label(int64 text, uint32 arg_1, uint32 animation_table_index) {
    int64 value_1;
    char value_2;
    int value_3, value_4;
    uint8 *text_2;

    value_1 = 24LL * animation_table_index;
    text_2 = translate_text(*(uint8 **)&data_223360[value_1 + 16]);
    copy_utf8_string(text, text + arg_1 - 4, text_2);
    value_2 = data_223360[value_1 + 8];
    value_3 = 70;
    if (value_2 >= 0)
        value_3 = 0;
    value_4 = 77;
    if ((value_2 & 0x40) == 0)
        value_4 = value_3;
    return append_gender_tag(text, value_4);
}

// Returns the value pointer of entry N when the entry has the expected type hash.
int64 find_typed_variable_slot(int64 entity_weapon_object, uint32 arg_1, uint32 *pointer_1) {
    int64 value_1, value_2;

    value_1 = AT(uint64, entity_weapon_object, 32);
    value_2 = 12LL * arg_1;
    *pointer_1 = AT(uint32, value_1, value_2);
    if (*(uint32 *)(value_1 + value_2 + 4) == 770636509)
        return AT(uint64, entity_weapon_object, 104) + 4 * (uint32) * (uint16 *)(value_1 + value_2 + 10);
    else
        return 0;
}

// Adds a table offset for the given kind to a base pointer.
int64 get_data_offset_by_kind(int64 arg_1, int64 arg_2, int arg_3) {
    if (arg_3 == 9)
        arg_1 = arg_2;
    if (arg_1)
        return *((uint16 *)&animations_data_2727e0 + 3 * arg_3) + arg_1;
    else
        return 0;
}

// Returns the hash of entry N in a validated clip list.
int64 get_clip_hash_by_index(int64 arg_1, int arg_2) {
    int64 ped_skeleton, value_1, value_3;
    uint32 value_2;
    int is_valid;

    ped_skeleton = get_ped_skeleton((uint8 *)arg_1);
    if (ped_skeleton)
        value_1 = AT(uint64, ped_skeleton, 24);
    else
        value_1 = 0;
    value_2 = 0;
    if ((uint32)is_valid_pointer(value_1))
        value_3 = AT(uint64, value_1, 40);
    else
        value_3 = 0;
    is_valid = is_valid_pointer(value_3);
    if (arg_2 >= 0 && is_valid && arg_2 < (uint32)AT(uint16, value_1, 108))
        return *(uint32 *)(value_3 + 80LL * (uint32)arg_2 + 28);
    return value_2;
}

// Walks several clip lists to find the hash at an overall index.
int64 get_clip_by_flat_index(int64 entity_pool_handle, int arg_1, uint32 *pointer_1, int arg_2) {
    int64 value_1, value_4, value_6, i, value_10;
    int is_valid, value_8, is_valid_2;
    int value_2, value_5;
    uint64 value_3;
    uint32 value_7;
    int64 value_9;
    uint32 *pointer_2;

    value_1 = (*(int64(**)(int64))(*(uint64 *)entity_pool_handle + 176LL))(entity_pool_handle);
    is_valid = is_valid_pointer(value_1);
    value_2 = 0;
    if (is_valid)
        value_9 = AT(int, value_1, 20);
    else
        value_9 = 0;
    value_3 = 0;
    value_10 = value_1;
    while (1) {
        if ((int64)value_3 >= value_9 || value_3 > 0x3F)
            return -1;
        value_4 = *(uint64 *)(value_1 + 8 * value_3 + 24);
        value_5 = value_2;
        is_valid_2 = is_valid_pointer(value_4);
        if (is_valid_2)
            value_6 = AT(uint64, value_4, 40);
        else
            value_6 = 0;
        if ((uint32)is_valid_pointer(value_6))
            value_7 = AT(uint16, value_4, 108);
        else
            value_7 = 0;
        if (arg_2) {
            pointer_2 = (uint32 *)(value_6 + 28);
            for (i = 0; -(int64)value_7 != i; --i) {
                if (*pointer_2 == *pointer_1)
                    return (uint32)(value_5 - i);
                pointer_2 += 20;
            }
        }
        if (!arg_2 && arg_1 >= value_5 && arg_1 < (int)(value_5 + value_7))
            break;
        if (is_valid_2)
            value_8 = AT(uint16, value_4, 108);
        else
            value_8 = 0;
        value_1 = value_10;
        value_2 = value_8 + value_5;
        ++value_3;
    }
    *pointer_1 = *(uint32 *)(value_6 + 80LL * (uint32)(arg_1 - value_5) + 28);
    return (uint32)arg_1;
}

// Collects the name hashes of up to 40 loaded sets of an object.
int64 collect_clip_set_hashes(int64 ped_task_data, uint32 *pointer_1, int64 arg_1, uint32 arg_2) {
    int64 value_1, value_6, value_8;
    uint32 value_2, value_3;
    int is_valid, value_4, value_7;
    uint64 value_5, i;

    value_1 = AT(uint64, ped_task_data, 40);
    value_2 = AT(uint32, ped_task_data, 68);
    is_valid = is_valid_pointer(value_1);
    value_3 = 0;
    value_4 = 0;
    if (is_valid)
        value_4 = AT(uint32, value_1, 28);
    *pointer_1 = value_4;
    value_5 = 40;
    if (value_2 < 0x28)
        value_5 = value_2;
    for (i = 0; i < value_5 && value_3 < arg_2; ++i) {
        value_6 = *(uint64 *)(ped_task_data + 8 * i + 72);
        if ((uint32)is_valid_pointer(value_6)) {
            value_7 = AT(uint32, value_6, 28);
            if (value_7) {
                value_8 = value_3++;
                *(uint32 *)(arg_1 + 4 * value_8) = value_7;
            }
        }
    }
    return value_3;
}

// Looks up a loaded animation dictionary object by hash.
int64 find_anim_dictionary(int arg_1) {
    int value_1, value_4, i, value_5, value_7, is_valid, value_12, value_13, value_17, is_valid_2;
    uint32 value_2, value_8, j, value_15;
    int64 value_3, value_6, value_9, value_10, value_11, value_14, value_16, value_18;
    int *pointer_1;
    uint32 *pointer_2;

    value_1 = (*(uint64 *)GAME_EA3DF00);
    value_2 = arg_1;
    if (__popcnt((*(uint64 *)GAME_EA3DF00)) == 1) {
        value_3 = (*(uint64 *)GAME_EA3DF08);
        if ((uint32)is_valid_pointer((*(uint64 *)GAME_EA3DF08))) {
            value_4 = value_1 - 1;
            for (i = arg_1; value_1-- != 0; i = value_5 + 1) {
                value_5 = value_4 & i;
                value_6 = (uint32)(2 * value_5);
                value_7 = *(uint32 *)(value_3 + 4 * value_6);
                if (!value_7)
                    break;
                if (value_7 == arg_1) {
                    value_2 = *(uint32 *)(value_3 + 4LL * (uint32)value_6 + 4);
                    break;
                }
            }
        }
    }
    value_8 = (*(uint64 *)GAME_EAB7A18);
    if (!(*(uint64 *)GAME_EAB7A18))
        return 0;
    value_9 = (*(uint64 *)GAME_EAB7A10);
    value_10 = (*(uint64 *)GAME_EAB7A00);
    if (!(uint32)is_valid_pointer((*(uint64 *)GAME_EAB7A10)))
        return 0;
    is_valid = is_valid_pointer(value_10);
    value_11 = 0;
    if (is_valid) {
        pointer_1 = (int *)(value_9 + 4LL * (value_2 % value_8));
        for (j = 0;; ++j) {
            value_12 = *pointer_1;
            if (value_12 == -1 || j > 0xFFF)
                break;
            pointer_2 = (uint32 *)(value_10 + (uint32)(12 * value_12));
            if (*pointer_2 == value_2) {
                value_13 = pointer_2[1];
                value_14 = (*(uint64 *)GAME_EAB79E0);
                value_15 = value_13 & 0x3FFFFF;
                if ((value_13 & 0x3FFFFFu) >= (*(uint64 *)GAME_EAB79CC) || (*(uint64 *)GAME_EAB79E0) == 0)
                    return 0;
                value_16 = (*(uint64 *)GAME_EAB79C0);
                if (!(uint32)is_valid_pointer((*(uint64 *)GAME_EAB79C0)))
                    return 0;
                value_17 = *(uint8 *)(value_14 + (value_15 >> 3));
                if (!_bittest(&value_17, value_13 & 7))
                    return 0;
                value_18 = *(uint64 *)(value_16 + value_15 * (uint64)(*(uint64 *)GAME_EAB79C8));
                is_valid_2 = is_valid_pointer(value_18);
                value_11 = 0;
                if (is_valid_2)
                    return value_18;
                return value_11;
            }
            pointer_1 = pointer_2 + 2;
        }
    }
    return value_11;
}

// Collects the clip hashes of an animation dictionary.
int64 list_dictionary_clips(int64 anim_dictionary, int64 arg_1, uint32 arg_2) {
    uint32 value_1;
    int64 value_2, value_3, value_4, value_5, value_6, value_7, value_8;

    value_1 = AT(uint32, anim_dictionary, 80);
    value_7 = AT(uint64, anim_dictionary, 72);
    LOW32(value_2) = 0;
    if ((uint32)is_valid_pointer(value_7) != 0 && value_1 < 0x10001) {
        value_3 = value_1;
        value_4 = arg_2;
        LOW32(value_2) = 0;
        value_5 = 0;
        value_8 = value_3;
        while (value_5 != value_8) {
            value_2 = (int)value_2;
            value_6 = *(uint64 *)(value_7 + 8 * value_5);
            while ((uint32)is_valid_pointer(value_6) && value_2 < 4096) {
                if (value_2 < value_4)
                    *(uint32 *)(arg_1 + 4 * value_2) = *(uint32 *)value_6;
                value_6 = AT(uint64, value_6, 16);
                ++value_2;
            }
            ++value_5;
        }
    }
    return (uint32)value_2;
}

// Logs a ped's animation state, events and task slots.
int64 log_animation_diagnostics(const char *text_1, int128 *pointer_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 result, value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_9, value_10, value_12, value_13, value_14, value_15;
    int64 value_18, value_25, value_30, value_31, value_32, value_33, value_34, value_35, value_36, value_37, value_38, value_39;
    int is_valid, value_8, value_16, value_17, value_19, value_20, value_21, value_22, value_23, value_24, value_26, value_27, value_28,
        value_29;
    int128 wide_1, wide_2;
    uint32 value_11;
    Vec128 vector_2;
    int128 *pointer_2;
    int64 *pointer_3;
    uint32 buffer_1[8];
    int128 *pointer_4;
    const char *text_2;

    text_2 = text_1;
    pointer_2 = pointer_1;
    result = get_entity_from_handle(pointer_1);
    if (result) {
        value_1 = AT(uint32, result, 156);
        value_32 = game_4226D0(value_1);
        value_2 = game_AC5720(value_1);
        value_38 = game_4788D0(value_1);
        value_37 = game_411560(value_1);
        value_3 = game_411360(value_1);
        value_39 = value_3;
        if (value_3)
            value_4 = AT(uint64, value_3, 1616);
        else
            value_4 = 0;
        value_36 = value_2;
        if ((uint32)is_valid_pointer(value_4)) {
            pointer_4 = pointer_1;
            value_33 = value_1;
            value_5 = AT(uint32, value_4, 16);
            value_35 = -1;
            value_6 = 0;
            vector_2 = v_pcmpeqd(vector_1, vector_1);
            value_34 = value_5;
            while (value_6 != 6) {
                value_7 = *(uint64 *)(value_4 + 8 * value_6 + 32);
                is_valid = is_valid_pointer(value_7);
                value_8 = -1;
                if (is_valid)
                    value_8 = AT(uint32, value_7, 208) & 0x7FF;
                vector_2.m128i_i32[value_6++] = value_8;
            }
            LOW32(value_1) = value_33;
            pointer_2 = pointer_4;
        } else {
            value_35 = -1;
            vector_2 = v_pcmpeqd(vector_1, vector_1);
            value_34 = -9;
        }
        if (value_39)
            value_9 = AT(uint64, value_39, 1624);
        else
            value_9 = 0;
        if ((uint32)is_valid_pointer(value_9))
            value_10 = AT(uint32, value_9, 80);
        else
            value_10 = -1;
        wide_1 = *pointer_2;
        value_39 = value_10;
        wide_2 = wide_1;
        value_30 = 151;
        value_31 = 0;
        memset(buffer_1, 0, sizeof(buffer_1));
        call_native_guarded(NATIVE_GET_SCRIPT_TASK_STATUS, &wide_2, 4u, buffer_1);
        value_11 = *(uint8 *)(((uint64)(*(uint64 *)GAME_E94F410) << 7) + GAME_E94F310);
        value_12 = game_543510(value_1);
        value_13 = game_6864E0(value_1);
        value_14 = value_36;
        value_15 = value_13;
        if (value_36) {
            value_16 = AT(uint32, value_36, 32);
            value_17 = -1;
            if (*(uint32 *)(value_36 + 4LL * (((uint8)value_16 - 1) & 0x1F) + 40) == value_16) {
                pointer_3 = *(int64 **)(value_36 + 8LL * (((uint8)value_16 - 1) & 0x1F) + 168);
                if ((uint32)is_valid_pointer(pointer_3))
                    value_18 = *pointer_3;
                else
                    value_18 = 0;
                if ((uint32)is_valid_pointer(value_18)) {
                    value_21 = -1;
                    value_17 = -1;
                    if (*(uint64 *)value_18 == GAME_A3EFEA0) {
                        value_17 = AT(uint32, value_18, 140);
                        value_21 = AT(uint16, value_18, 152) | (AT(uint8, value_18, 154) << 16);
                    }
                } else {
                    value_21 = -1;
                    value_17 = -1;
                }
            } else {
                value_21 = -1;
            }
            write_log_line("anim %s: poptype %d event 8c %d flags %x", text_2, *(uint8 *)((*(uint64 *)GAME_B4F6398) + (value_1 & 0x1FFFF)),
                           value_17, value_21);
            value_14 = value_36;
            value_20 = AT(uint32, value_36, 424);
        } else {
            value_19 = *(uint8 *)((*(uint64 *)GAME_B4F6398) + (value_1 & 0x1FFFF));
            value_20 = -1;
            write_log_line("anim %s: poptype %d event 8c %d flags %x", text_2, value_19, -1, -1);
        }
        if (value_12)
            value_22 = AT(uint8, value_12, 320) & 1;
        else
            value_22 = -1;
        if (value_15) {
            value_23 = AT(uint32, value_15, 16);
            value_24 = AT(uint32, value_15, 20);
        } else {
            value_24 = 0;
            value_23 = 0;
        }
        LOW32(value_25) = 0;
        write_log_line("anim %s: events %d (max 32) refuse543 %d minpri %d c686 %x/%d", text_2, value_20, value_22,
                       (*(uint64 *)GAME_B2FBE38), value_24, value_23);
        if (value_32)
            value_25 = AT(uint64, value_32, 16);
        value_26 = -1;
        value_27 = -1;
        if (value_14)
            value_27 = AT(uint32, value_14, 764);
        if (value_38) {
            value_28 = AT(uint32, value_38, 296);
            value_26 = AT(uint8, value_38, 300);
        } else {
            value_28 = 0;
        }
        value_38 = (value_11 >> 1) & 1;
        value_36 = buffer_1[0];
        if (value_37) {
            value_29 = AT(uint8, value_37, 16) & 0x20;
            value_37 = AT(uint64, value_37, 2216);
        } else {
            value_29 = 0;
            value_37 = 0;
        }
        return write_log_line("anim %s: c9 %x queued %d cmd %x st %d status %d scr %x/%x slots act %d: %d %d %d %d %d %d sec %d acc %u",
                              text_2, value_25, value_27, value_28, value_26, value_36, value_29, value_37, value_34, vector_2.m128i_i32[0],
                              vector_2.m128i_i32[1], vector_2.m128i_i32[2], vector_2.m128i_i32[3], value_35, HIGH32(value_35), value_39,
                              value_38);
    }
    return result;
}

// Unpacks an animation table entry and checks its dictionary and clip.
int64 load_packed_animation_entry(void) {
    uint32 value_1;
    int64 value_2;
    int value_3, value_4;

    if (int_2e2da8 <= 3LL && (value_1 = *(uint16 *)(long_2e2db8 + 2LL * int_2e2da8), value_2 = value_1 & 0x3F, (value_1 & 0x3F) != 0) &&
        (value_3 = animations_data_27c870[2 * value_2 - 2], value_4 = animations_data_27c870[2 * value_2 - 1],
         HIGH32(playing_animation_key) = value_3, animation_secondary_id = value_4, *(float *)&int_2e2dac = (float)(value_1 >> 6) / 30.0,
         (uint32)check_animation_clip(playing_animation_key, (char)&playing_animation_key + 4))) {
        return check_animation_clip(playing_animation_key, (char)&animation_secondary_id);
    } else {
        return 0;
    }
}

// Waits for a dictionary and verifies the wanted clip is in it.
int64 check_animation_clip(int arg_1, char arg_2) {
    int64 anim_dictionary, anim_dictionary_2;
    int list_dictionary_clips_2, value_2, value_3, value_4;
    uint32 value_1;
    int dictionary_has_clip_2;

    anim_dictionary = find_anim_dictionary(arg_1);
    anim_dictionary_2 = anim_dictionary;
    if (anim_dictionary)
        list_dictionary_clips_2 = list_dictionary_clips(anim_dictionary, &animations_int_2f37a4, 1u);
    else
        list_dictionary_clips_2 = -1;
    value_1 = 1;
    write_log_line("anim dict %x loaded after %d frames, table %x, %d clips", arg_1, DWORD2(animation_request_state), anim_dictionary_2,
                   list_dictionary_clips_2);
    value_2 = *(uint32 *)arg_2;
    if (anim_dictionary_2) {
        if (!value_2) {
            value_2 = 1155669136;
            dictionary_has_clip_2 = dictionary_has_clip(anim_dictionary_2, 1155669136);
            value_3 = 0;
            if (list_dictionary_clips_2 > 0)
                value_3 = animations_int_2f37a4;
            if (!dictionary_has_clip_2)
                value_2 = value_3;
            *(uint32 *)arg_2 = value_2;
        }
        if (!dictionary_has_clip(anim_dictionary_2, value_2)) {
            value_4 = *(uint32 *)arg_2;
        LABEL_15:
            value_1 = 0;
            write_log_line("anim clip %x not in dict %x", value_4, arg_1);
        }
    } else if (!value_2) {
        value_4 = 0;
        goto LABEL_15;
    }
    return value_1;
}

// Checks whether a dictionary contains a clip hash.
int64 dictionary_has_clip(int64 anim_dictionary, int arg_1) {
    int64 value_1, value_3, value_4;
    int value_2, list_dictionary_clips_2;

    value_1 = long_2f37a8;
    value_2 = 512;
    list_dictionary_clips_2 = list_dictionary_clips(anim_dictionary, long_2f37a8, 0x200u);
    if (list_dictionary_clips_2 < 512)
        value_2 = list_dictionary_clips_2;
    value_3 = 0;
    do {
        value_4 = value_3;
        if ((value_2 & ~(value_2 >> 31)) == value_3)
            break;
        ++value_3;
    } while (*(uint32 *)(value_1 + 4 * value_4) != arg_1);
    return value_4 < value_2;
}

// Returns the 12 byte entry for a list index.
char *get_animation_entry(int arg_1) {
    return (char *)&data_273090 + 12 * data_280980[arg_1];
}

// Looks up the custom name of an animation entry.
int64 lookup_animation_name(uint32 arg_1, int64 text) {
    return get_data_table_record(5u, arg_1, (uint32 *)text);
}

// Returns the custom name of the current animation if any.
uint8 *get_current_animation_name(int64 arg_1) {
    int64 animation_name;
    char *hash_table_entry;
    uint8 *animation_name_2;
    uint8 *result;
    uint8 buffer_1[4];

    hash_table_entry = find_hash_table_entry(arg_1);
    if (!hash_table_entry)
        return 0;
    animation_name = lookup_animation_name((hash_table_entry - (char *)&data_273090) / 12, buffer_1);
    if (!animation_name)
        return 0;
    animation_name_2 = (uint8 *)animation_name;
    result = 0;
    if (*animation_name_2)
        return animation_name_2;
    return result;
}

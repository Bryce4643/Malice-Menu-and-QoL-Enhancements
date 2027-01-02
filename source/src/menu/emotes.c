// ============================================================================
//  Emotes
//  Loading the emote clips, playing them on peds and drawing the emote wheel.
//
//  In this file:
//    Loading Emotes                               7
//    Playing Emotes                               8
//    Wheel Drawing                                14
// ============================================================================

#include "functions.h"

// ============================================================================
//  Loading Emotes
// ============================================================================

// Returns the address of one clip in the emote file.
int64 get_emote_clip_data(int64 arg_1, uint32 arg_2, int arg_3) {
    uint32 value_1;

    if (!arg_1 || arg_2 >= AT(uint32, arg_1, 12))
        return 0;
    if (!arg_3 || (value_1 = *(uint32 *)(arg_1 + ((uint64)arg_2 << 7) + 112)) == 0)
        value_1 = *(uint32 *)(arg_1 + ((uint64)arg_2 << 7) + 104);
    return value_1 + arg_1;
}

// Returns how many emotes are loaded.
int64 get_emote_count(void) {
    if (emote_table)
        return AT(uint32, emote_table, 12);
    else
        return 0;
}

// Computes how much memory the emote data needs.
uint64 get_emote_memory_size(uint32 arg_1) {
    return ((arg_1 + 63LL) & 0xFFFFFFFFFFFFFFC0LL) + 12850928;
}

// Checks the loaded emotes.bin and takes its dances into use.
int64 load_emotes_file(uint32 arg_1) {
    uint64 emote_memory_size;
    int64 value_1, value_2, value_10, value_11;
    float amount_1;
    uint32 value_3, value_5, value_7, value_8;
    int value_4, value_6, value_9;
    int is_range_inside_emote_file_2;
    uint32 *pointer_1;
    void *pointer_2;

    pointer_1 = (uint32 *)(*(uint64 *)0x9200000718);
    if ((uint32)is_valid_pointer((*(uint64 *)0x9200000718)) && (*(uint64 *)0x9200000710) == 0x31564B504D454CLL &&
        (emote_memory_size = get_emote_memory_size(arg_1), emote_memory_size <= (*(uint64 *)0x9200000720)) && pointer_1 != 0 &&
        arg_1 >= 0x10 && *pointer_1 == 827344214 && pointer_1[1] == 1 && pointer_1[2] == arg_1 &&
        (value_1 = (uint32)pointer_1[3], (uint32)(value_1 - 257) >= 0xFFFFFF00) && arg_1 >= (((uint32)value_1 << 7) | 0x10u)) {
        value_2 = 0;
        value_11 = (value_1 << 7) + 128;
        while (value_11 != value_2 * 4 + 128) {
            if (!LOW8(pointer_1[value_2 + 4]))
                goto LABEL_10;
            if (!LOW8(pointer_1[value_2 + 10]))
                goto LABEL_10;
            if (HIGH8(pointer_1[value_2 + 9]))
                goto LABEL_10;
            if (HIGH8(pointer_1[value_2 + 21]))
                goto LABEL_10;
            amount_1 = *(float *)&pointer_1[value_2 + 23];
            if (amount_1 < 0.0)
                goto LABEL_10;
            if (amount_1 > 2184.5)
                goto LABEL_10;
            if (!(uint32)is_emote_clip_valid(pointer_1, pointer_1[value_2 + 26], pointer_1[value_2 + 27]))
                goto LABEL_10;
            value_3 = pointer_1[value_2 + 28];
            value_4 = pointer_1[value_2 + 22];
            if ((value_3 != 0) == ((value_4 & 2) == 0))
                goto LABEL_10;
            value_5 = pointer_1[value_2 + 29];
            if (value_5 | value_3) {
                if (!(uint32)is_emote_clip_valid(pointer_1, value_3, value_5))
                    goto LABEL_10;
            }
            value_6 = pointer_1[value_2 + 33];
            if (value_6) {
                if (value_6 < 0 || pointer_1[value_2 + 34] > (uint32)value_6)
                    goto LABEL_10;
                value_7 = value_6 + 255;
                value_8 = 2 * value_6;
                value_9 = 132 * (value_7 >> 8);
                if ((value_4 & 0x20) != 0)
                    value_8 = value_9;
                is_range_inside_emote_file_2 = is_range_inside_emote_file(pointer_1, pointer_1[value_2 + 32], value_8);
            } else {
                if (pointer_1[value_2 + 32] || pointer_1[value_2 + 34])
                    goto LABEL_10;
                is_range_inside_emote_file_2 = (value_4 & 0x20) == 0;
            }
            value_2 += 32;
            if (!is_range_inside_emote_file_2)
                goto LABEL_10;
        }
        (*(uint64 *)0x9200000724) = arg_1;
        value_10 = (*(uint64 *)0x9200000718);
        pointer_2 = (void *)((*(uint64 *)0x9200000718) + emote_memory_size - 12850928);
        memset(pointer_2, 0, 0xC416F0u);
        long_2d1448 = (int64)pointer_2;
        emote_frame_memory = value_10 + emote_memory_size - 1633088;
        loaded_emotes_data = value_10 + emote_memory_size - 7783808;
        emote_table = (int64)pointer_1;
        emote_load_error_state = 0;
        ++game_native_call_count;
        return write_log_line("VI-Emotes loaded %u dances, %u bytes", pointer_1[3], arg_1);
    } else {
    LABEL_10:
        (*(uint64 *)0x9200000724) = 0;
        return report_missing_emotes_file();
    }
}

// Clears the emote state and says that emotes.bin is missing.
int64 report_missing_emotes_file(void) {
    uint8 *text;

    emote_load_error_state = 0;
    is_emote_file_loaded = 0;
    block_2d3a9c = 0u;
    long_2d3aac = 0;
    ++game_native_call_count;
    text = translate_text("Emotes file missing: put emotes.bin into /data/leonida/mods/vi_emotes/");
    return show_refusal_message(text);
}

// Validates header, size and bone parents of one emote clip.
int64 is_emote_clip_valid(int64 arg_1, uint32 arg_2, uint32 arg_3) {
    int64 value_1, value_5;
    uint32 value_2;
    uint64 value_3, value_4;
    int value_6;
    int *pointer_1;

    LOW32(value_1) = 0;
    if (arg_3 >= 0x44 && is_range_inside_emote_file(arg_1, arg_2, arg_3) && AT(uint32, arg_1, arg_2) == 1312901462 &&
        *(uint32 *)(arg_1 + arg_2 + 4) == 3 && *(float *)(arg_1 + arg_2 + 8) == 30.0 && *(uint32 *)(arg_1 + arg_2 + 16) == 66) {
        value_2 = *(uint32 *)(arg_1 + arg_2 + 12);
        if (*(uint32 *)(arg_1 + arg_2 + 24) < value_2 && value_2 <= 0xFFFF && *(uint32 *)(arg_1 + arg_2 + 20) <= 1u &&
            arg_3 == 1068 * value_2 + 2180) {
            pointer_1 = (int *)(arg_2 + arg_1 + 80);
            value_3 = 0;
            do {
                value_4 = value_3;
                if (value_3 == 66)
                    break;
                value_5 = *(pointer_1 - 1);
                if (value_5 < -1)
                    break;
                if ((int64)value_4 <= value_5)
                    break;
                value_6 = *pointer_1;
                value_3 = value_4 + 1;
                pointer_1 += 8;
            } while ((uint32)(value_6 - 66) > 0xFFFFFFBC);
            return value_4 >= 0x42;
        }
    }
    return (uint32)value_1;
}

// Checks that an offset and size lie aligned within the data.
int64 is_range_inside_emote_file(int64 arg_1, uint32 arg_2, uint32 arg_3) {
    int64 result;
    uint32 value_1, value_3;
    bool value_2;

    result = 0;
    if ((arg_2 & 0xF) == 0 && (uint64)AT(uint32, arg_1, 12) << 7 < arg_2) {
        value_1 = AT(uint32, arg_1, 8);
        value_2 = value_1 < arg_2;
        value_3 = value_1 - arg_2;
        if (!value_2)
            return arg_3 <= value_3;
    }
    return result;
}

// ============================================================================
//  Playing Emotes
// ============================================================================

// Clears the state of all 129 emote slots.
int64 clear_emote_slots(void) {
    int64 result;
    uint64 value_1;
    uint64 *current_loaded_emotes_data;

    result = loaded_emotes_data;
    value_1 = 0;
    current_loaded_emotes_data = (uint64 *)loaded_emotes_data;
    while (result && value_1 < 0x81) {
        *current_loaded_emotes_data = 0;
        ++value_1;
        current_loaded_emotes_data += 5960;
    }
    return result;
}

// Restores a ped's bones when its emote ends and frees the slot.
void end_emote_on_slot(int64 arg_1) {
    int value_1;
    uint64 ped;
    int64 value_2;
    int64 *ped_skeleton;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_1 = AT(uint32, arg_1, 39264);
    if (value_1) {
        ped = get_ped_by_pool_index(value_1 & 0x1FFFF);
        if (ped && AT(uint32, ped, 156) == AT(uint32, arg_1, 39264))
            ped_skeleton = (int64 *)get_ped_skeleton((uint8 *)ped);
        else
            ped_skeleton = 0;
        AT(uint64, arg_1, 40) = 0;
        if ((int)restore_original_bone_values(arg_1, ped_skeleton) > 0)
            game_1CFF300(ped_skeleton, ped_skeleton, value_2);
        AT(uint32, arg_1, 39264) = 0;
    }
}

// Poses one ped for the current emote, blending in body, head and root.
int64 apply_emote_to_ped(int64 arg_1, uint64 arg_2, int64 arg_3, uint32 *pointer_1, int64 changed_entity, int64 arg_4) {
    int64 value_1, ped_skeleton, value_3, value_4, ped_skeleton_2, value_6, value_7, ii, value_8, value_9, j, value_12, memcmp_2, value_13;
    int64 value_15, value_17, value_18, value_19, value_20, value_21, value_23, value_24, value_25, k, m, n, value_26, value_28;
    int64 value_29, value_30, memcmp_3, value_32, value_38, value_39, value_40, value_42, value_43, ped_skeleton_5, value_44, memcmp_4;
    int value_2, value_10, value_16, value_22, blend_stored_pose_frames_2, value_31, value_33;
    uint64 value_5, i, value_14, value_27, value_35, value_36, value_41;
    int64 ped_skeleton_3, ped_skeleton_4;
    char value_11;
    int128 wide_1, wide_2;
    int16 value_34;
    uint32 value_37, value_45;
    char *text_1;
    uint64 *pointer_2;
    uint64 *pointer_3;
    char *text_2;

    value_1 = AT(uint32, arg_2, 4668);
    AT(uint32, arg_2, 4668) = 0;
    value_42 = arg_1;
    value_43 = arg_3;
    if (!(uint32)is_valid_pointer(changed_entity) || pointer_1 == 0 && (uint32)value_1 == 0)
        return 0;
    value_2 = AT(uint32, changed_entity, 156);
    if ((!value_1 || AT(uint32, arg_2, 4672) != value_2) && (!pointer_1 || pointer_1[8] != value_2))
        return 0;
    value_45 = AT(uint32, changed_entity, 156);
    ped_skeleton = get_ped_skeleton((uint8 *)changed_entity);
    if (!(uint32)is_valid_pointer(ped_skeleton))
        return 0;
    value_3 = *(uint64 *)ped_skeleton;
    value_4 = AT(uint32, ped_skeleton, 468);
    value_5 = AT(uint32, ped_skeleton, 472);
    ped_skeleton_2 = ped_skeleton;
    if (arg_4) {
        value_6 = 0;
        value_7 = 0;
        for (i = value_42 + 325424; i < arg_2; i += 4712LL) {
            if ((!value_7 || AT(uint32, i, 4668)) && (AT(uint64, i, 4688) == ped_skeleton_2 || AT(uint64, i, 4696) == value_3))
                return value_6;
            value_7 -= 4712;
        }
    }
    value_41 = value_5;
    value_38 = value_4;
    ped_skeleton_5 = ped_skeleton_2;
    if (AT(uint32, arg_2, 4672) != value_45)
        *(uint64 *)arg_2 = 0;
    value_44 = value_3;
    if (((uint8)is_valid_pointer(value_3) & ((uint32)value_41 != 0)) != 1 || (uint32)value_41 > (uint32)value_38 ||
        (uint32)value_38 >= 0x1000 || !(uint32)build_skeleton_bone_map(arg_2, ped_skeleton_5)) {
        return 0;
    }
    value_6 = 0;
    value_39 = value_44 + (uint32)(96 * value_41) + 48;
    text_2 = (char *)0x67F50LL + value_42;
    memset((Vec256 *)((char *)0x67F50LL + value_42), 0, value_41);
    text_1 = (char *)0x67F50LL + value_42;
    value_8 = value_39;
    ped_skeleton_3 = ped_skeleton_5;
    value_9 = value_38;
    for (j = 0; value_9 != j; ++j) {
        value_10 = *(int16 *)(value_8 + 2 * j);
        if (value_10 < -1 || (int)value_41 <= value_10)
            return value_6;
        if ((value_10 & 0x8000u) == 0) {
            value_11 = text_1[value_10];
            if ((uint8)value_11 <= 1u)
                text_1[value_10] = value_11 + 1;
        }
    }
    value_6 = *(uint64 *)arg_2;
    value_12 = value_44;
    if (!pointer_1) {
        memcmp_2 = value_45;
        goto LABEL_42;
    }
    memcmp_2 = value_45;
    if (pointer_1[8] != value_45) {
    LABEL_42:
        ii = 0;
        goto LABEL_43;
    }
    LOW8(ii) = *pointer_1 != 1;
    memcmp_2 = value_45;
    if (*pointer_1 != 1 && value_43 != 0) {
        LOW8(ii) = 1;
        if (*(uint64 *)value_43 == ped_skeleton_3) {
            memcmp_2 = value_45;
            if ((uint32)((*(uint64 *)GAME_EB99614) - AT(uint32, value_43, 37248)) <= 1) {
                AT(uint64, arg_2, 4688) = ped_skeleton_3;
                AT(uint64, arg_2, 4696) = value_12;
                if (*pointer_1 == 3 || (ped_skeleton_3 = ped_skeleton_5, (uint32)try_lock_spinlock((volatile int32 *)(value_43 + 8)))) {
                    fit_pose_to_skeleton(value_43, (int64 *)ped_skeleton_3);
                    if (*pointer_1 != 3)
                        AT(uint32, value_43, 8) = 0;
                }
                ++int_2d0dd8;
                return value_6;
            }
        }
    }
LABEL_43:
    if (value_1 && (uint32)memcmp_2 == AT(uint32, arg_2, 4672) && AT(uint64, arg_2, 4688) == ped_skeleton_3 &&
        AT(uint64, arg_2, 4696) == value_44 && AT(uint64, arg_2, 4704) == value_6 && AT(uint32, arg_2, 4680) == (uint32)value_9) {
        memcmp_4 = 0;
        if (AT(uint32, arg_2, 4676) == (uint32)value_41) {
            ped_skeleton_3 = arg_2;
            value_13 = 0;
            value_37 = ii;
            while (value_13 != value_1) {
                memcmp_2 = *(int16 *)(arg_2 + 168 + 60 * value_13);
                if (*(uint16 *)(value_8 + 2LL * *(int16 *)(arg_2 + 168 + 60 * value_13 + 2)) == (uint16)memcmp_2 && text_2[memcmp_2] == 1) {
                    value_14 = 0;
                    ped_skeleton_4 = ped_skeleton_3;
                    value_40 = value_13;
                    memcmp_2 = value_12 + 48 * memcmp_2;
                    memcmp_3 = memcmp_2;
                    while (value_14 <= 0x1B) {
                        value_35 = value_14;
                        value_36 = 4LL * (value_14 == 0) + 12;
                        pointer_3 = (uint64 *)(memcmp_3 + value_14);
                        memcmp_2 = memcmp((uint64 *)(memcmp_3 + value_14), (uint64 *)(ped_skeleton_3 + value_14 + 200), value_36);
                        if (!(uint32)memcmp_2) {
                            memcmp_2 = memcmp(pointer_3, (uint64 *)(ped_skeleton_4 + value_35 + 172), value_36);
                            if ((uint32)memcmp_2) {
                                memcpy(pointer_3, (char *)(ped_skeleton_4 + value_35 + 172), value_36);
                                memcmp_2 = (uint32)(memcmp_4 + 1);
                                memcmp_4 = memcmp_2;
                            }
                        }
                        value_12 = value_44;
                        ped_skeleton_3 = ped_skeleton_4;
                        value_13 = value_40;
                        value_8 = value_39;
                        value_14 = value_35 + 16;
                    }
                }
                ++value_13;
                ped_skeleton_3 += 60LL;
            }
            LOW32(value_9) = value_38;
            ii = value_37;
            LOW8(memcmp_2) = (uint32)memcmp_4 != 0;
            memcmp_4 = memcmp_2;
            LOW32(memcmp_2) = value_45;
        }
    } else {
        memcmp_4 = 0;
    }
    value_15 = value_43;
    if (!pointer_1 || pointer_1[8] != (uint32)memcmp_2)
        goto LABEL_93;
    AT(uint32, arg_2, 4672) = memcmp_2;
    if (!(uint8)ii) {
        ped_skeleton_3 = arg_2;
        if ((uint32)((int64 (*)())capture_ped_bone_pose)(value_42 + 419664, arg_2, ped_skeleton_5)) {
            value_18 = value_42;
            value_19 = 0;
            value_20 = 1072LL * (int)pointer_1[5];
            ped_skeleton_3 = (int64)0x66D50LL + value_42;
            value_21 = value_20 + value_42 + 1680;
            AT(uint32, value_21, 12) = 0;
            value_22 = pointer_1[1];
            value_43 = value_21;
            AT(uint32, value_21, 8) = value_22;
            value_23 = value_20 + value_18 + 1696;
            *(uint64 *)value_21 = value_6;
            ii = value_18 + 420000;
            value_24 = value_20 + value_18 + 1704;
            value_25 = value_23;
            while (value_19 != 75) {
                if (*((uint8 *)0x66850LL + value_42 + value_19)) {
                    for (k = 0; k != 4; ++k)
                        *(uint16 *)(value_25 + 2 * k) = (int)(float)(32767.0 * *(float *)(ii + 16 * value_19 + 4 * (k & 3)));
                    for (m = 0; m != 3; ++m)
                        *(uint16 *)(value_24 + 2 * m) = (int)(float)(8192.0 * *(float *)(ped_skeleton_3 + 16 * value_19 + 4 * (m & 3)));
                } else {
                    LOW16(value_32) = 0;
                    pointer_2 = (uint64 *)(value_23 + 14 * value_19);
                    for (n = 2; n != 8; n += 2)
                        *(uint16 *)((char *)&value_32 + n) = 0;
                    value_34 = 0;
                    value_33 = 0;
                    value_26 = value_32;
                    *(uint64 *)((char *)pointer_2 + 6) = HIGH16(value_32);
                    *pointer_2 = value_26;
                }
                ++value_19;
                value_25 += 14;
                value_24 += 14;
            }
            AT(uint32, value_43, 12) = pointer_1[3];
            ++emotes_int_2d1994;
        }
        goto LABEL_93;
    }
    AT(uint64, arg_2, 4688) = ped_skeleton_5;
    value_16 = value_41;
    AT(uint64, arg_2, 4696) = value_12;
    AT(uint64, arg_2, 4704) = value_6;
    AT(uint32, arg_2, 4680) = value_9;
    AT(uint32, arg_2, 4676) = value_16;
    if (*pointer_1 == 3) {
        value_17 = value_15 + 4240;
    } else {
        ped_skeleton_3 = value_42;
        if (!arg_4)
            arg_4 = value_6;
        value_17 = value_42 + 419664;
        blend_stored_pose_frames_2 = ((int64 (*)())blend_stored_pose_frames)(value_42 + 419664, value_42, pointer_1, arg_4);
        value_8 = value_39;
        value_12 = value_44;
        if (!blend_stored_pose_frames_2)
            goto LABEL_93;
    }
    value_27 = arg_2 + 168;
    value_28 = value_17 + 336;
    for (ii = 0; ii != 75; ++ii) {
        ped_skeleton_3 = *(int16 *)(arg_2 + 2 * ii + 12);
        if (ped_skeleton_3 >= 0) {
            value_29 = *(int16 *)(value_8 + 2 * ped_skeleton_3);
            if (value_29 >= 0 && text_2[value_29] == 1 && *(uint8 *)(value_17 + ii + 256)) {
                value_30 = AT(uint32, arg_2, 4668);
                value_31 = value_30 + 1;
                value_30 *= 60;
                AT(uint32, arg_2, 4668) = value_31;
                AT(uint16, value_27, value_30) = value_29;
                *(uint16 *)(value_27 + value_30 + 2) = ped_skeleton_3;
                ped_skeleton_3 = 48 * value_29;
                wide_1 = *(uint128 *)(value_12 + 48 * value_29);
                *(uint128 *)(value_27 + value_30 + 16) = *(uint128 *)(value_12 + 48 * value_29 + 12);
                *(uint128 *)(value_27 + value_30 + 4) = wide_1;
                wide_2 = *(uint128 *)value_28;
                *(uint128 *)(value_27 + value_30 + 32) = *(uint128 *)value_28;
                *(uint64 *)(value_27 + value_30 + 48) = AT(uint64, value_28, 1200);
                *(uint32 *)(value_27 + value_30 + 56) = AT(uint32, value_28, 1208);
                AT(uint128, value_12, ped_skeleton_3) = wide_2;
                *(uint128 *)(value_12 + ped_skeleton_3 + 12) = *(uint128 *)(value_27 + value_30 + 44);
            }
        }
        value_28 += 16;
    }
LABEL_93:
    if ((uint8)memcmp_4 || AT(uint32, arg_2, 4668))
        game_1CFF300(ped_skeleton_5, ped_skeleton_3, ii);
    return value_6;
}

// Probably: clears the stored ped targets and related selections.
void reset_emote_targets(int arg_1) {
    int64 i;

    int_2d3ff0 = 0;
    selected_time_effect_entry = 0;
    if (arg_1 || !is_emote_group_mode_on) {
        for (i = -128; i; ++i) {
            *((uint8 *)&emote_target_list + i + 665) = 0;
            *((uint32 *)&emote_target_list + i + 131) = 0;
        }
        is_emote_targeting_active = 0;
        int_2d42b0 = 0;
    }
    ++game_native_call_count;
}

// Checks that a ped is the right one, free and safe to animate.
int64 is_ped_usable_for_emote(int64 ped, int arg_1) {
    uint64 *bodyguard_slot;

    if (arg_1 <= 0) {
        if (arg_1 < 0 && !is_entity_type_state_three(ped))
            return 0;
    } else {
        if ((uint32)arg_1 > 0x32)
            return 0;
        bodyguard_slot = (uint64 *)get_bodyguard_slot(arg_1 - 1);
        if (get_entity_from_handle(bodyguard_slot) != ped)
            return 0;
    }
    if (!(uint32)is_ped_table_value_below_five(ped) || (uint32)is_entity_owned_by_online(ped))
        return 0;
    return is_ped_safe_to_use(ped);
}

// Asks the game whether a ped is in a state to be animated.
int64 can_ped_play_emote(int64 arg_1) {
    uint32 value_1;
    int128 buffer_1[2];

    get_entity_script_handle(arg_1, buffer_1);
    value_1 = 0;
    if (get_entity_from_handle(buffer_1) == arg_1) {
        value_1 = 0;
        if ((call_native_int(NATIVE_IS_PED_A_PLAYER, buffer_1, 2, 0, 0, 0) & 1) == 0) {
            value_1 = 0;
            if ((call_native_int(NATIVE_IS_PED_HUMAN, buffer_1, 2, 0, 0, 0) & 1) != 0)
                return call_native_int(NATIVE_IS_PED_ON_FOOT, buffer_1, 2, 0, 0, 0) & 1;
        }
    }
    return value_1;
}

// Puts a ped into the list of emote targets by priority.
int64 add_ped_to_emote_targets(int64 arg_1, uint32 arg_2, int arg_3, int64 arg_4, float amount_1) {
    int emote_target_rank, value_3, value_4;
    uint32 value_1;
    int64 result, value_2, i;

    emote_target_rank = get_emote_target_rank(arg_2);
    value_1 = 0;
    result = arg_3 & (uint32) ~(arg_3 >> 31);
    value_4 = AT(uint32, arg_1, 156);
    value_2 = 1;
    for (i = 0; (arg_3 & ~(arg_3 >> 31)) != i; ++i) {
        value_3 = *((uint32 *)&emote_target_list + i + 3);
        if (value_3 == value_4) {
            if ((int)arg_2 <= 0)
                return result;
            goto LABEL_16;
        }
        result = -1;
        if (value_3)
            result = get_emote_target_rank(*((char *)&emote_target_list + i + 537));
        if ((int)result < emote_target_rank) {
            emote_target_rank = result;
            value_1 = value_2;
        }
        ++value_2;
    }
    if (value_1) {
        result = get_ped_by_pool_index(value_4 & 0x1FFFF);
        if (result == arg_1) {
            result = is_ped_usable_for_emote(arg_1, arg_2);
            if ((uint32)result) {
                result = is_entity_within_range(arg_1, (float *)arg_4, amount_1);
                if ((uint32)result) {
                    result = can_ped_play_emote(arg_1);
                    if ((uint32)result) {
                        value_2 = value_1;
                        *((uint32 *)&emote_target_list + value_1 + 2) = value_4;
                    LABEL_16:
                        result = arg_2;
                        *((uint8 *)&emote_target_list + value_2 + 536) = arg_2;
                    }
                }
            }
        }
    }
    return result;
}

// Turns a stored target kind into a priority number.
int64 get_emote_target_rank(int arg_1) {
    int64 result;

    result = 2;
    if (arg_1 <= 0)
        return (uint32)-arg_1;
    return result;
}

// ============================================================================
//  Wheel Drawing
// ============================================================================

// Draws and runs the radial emote wheel with pictures and labels.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/menu/emotes.s.
int64 draw_emote_wheel(int64 row_alpha) {
    int64 current_emote_wheel_clip, row_alpha_2, current_emote_wheel_owner_key, value_5, value_6, value_7, j, value_10, row_alpha_3,
        value_14, value_15, n, wheel_picture_2, row_alpha_4;
    int64 wheel_picture_3, row_alpha_5, value_25, texture_data_buffer, texture_data_buffer_2, result, value_30, value_33, row_alpha_6,
        value_40, value_42, value_48, value_49, value_50;
    int64 emote_clip_data, value_52, value_54, i4, value_56, value_57, value_59, value_64, value_66, value_79, value_82, value_84, value_85,
        value_86;
    int64 value_87, value_89, value_90, row_alpha_8, draw_wrapped_wheel_label_2, value_96, value_97, value_98, row_alpha_9, text_18,
        row_alpha_10, value_99, text_19, value_107;
    int64 value_110, value_112, kk, row_alpha_11, value_123, value_124, value_125, row_alpha_13, value_130, value_131, value_132,
        row_alpha_14, text_27, row_alpha_15;
    int64 value_135, current_emote_wheel_rotation, value_136, row_alpha_16, row_alpha_17, value_137, value_138, value_139, value_140,
        row_alpha_18, nn, smoothstep_clamped_4, value_141, value_143;
    int64 value_144, value_145, current_emote_wheel_selected_index_4, value_147, value_149, value_150, value_153, value_154, value_155,
        value_156, row_alpha_19;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9;
    bool value_1, value_2, value_27, value_29, value_34, value_67, value_117, value_122, value_126;
    int current_emote_wheel_selected_index, invoke_flash_method_2, flash_text_field, draw_live_overlay_picture_2, i, child_object, value_18,
        value_22, value_28, i2, value_36, value_41, value_43, value_44;
    int button_icon_index, value_45, value_51, value_53, value_55, value_60, value_63, value_65, value_68, shifted_accent_color_4, value_70,
        has_entry_flag_2, value_73, value_74;
    int i5, value_76, value_77, time_microseconds, value_78, value_81, value_83, value_88, value_95, value_101, value_103, value_104,
        value_113, value_118;
    int draw_centered_wheel_text_3, value_127, value_128, value_129, value_133, emote_count_4, value_134, value_142, value_146, value_148,
        value_151, current_is_emote_group_mode_on;
    uint32 current_emote_wheel_stick_position, value_11, value_17, value_26, value_31, shifted_accent_color, shifted_accent_color_2,
        value_39, value_47, value_58, shifted_accent_color_3, value_69, value_71, value_72;
    uint32 emote_count, current_emote_wheel_selected_index_3, value_80, value_92, value_105, value_108, value_111, value_120;
    uint64 value_3, value_8, value_9, k, m, value_13, value_16, value_19, value_20, ii, jj, value_23, value_46, value_61;
    uint64 emote_count_2, value_91, value_100, value_102, value_114, value_115, value_116, append_string_7, shifted_accent_color_5, i1,
        emote_count_5, value_152;
    int64 value_4, value_93;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_15, vector_16;
    Vec128 vector_17, vector_18, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26, vector_27, vector_28,
        vector_29, vector_33, normalize_vector4_2;
    Vec128 vector_34;
    float cos_approx_2, cos_approx_3, cos_approx_4, cos_approx_5, amount_1, amount_2, amount_3, amount_4, amount_5, dot_product_4d_2,
        amount_6, amount_7, amount_8, amount_9;
    float amount_10, amount_11, amount_12, amount_14, amount_15, approach_value_2, amount_16, amount_17, amount_18, amount_20,
        smoothstep_clamped_2, round_to_nearest_float_2, round_to_nearest_float_3, round_to_nearest_float_4;
    float round_to_nearest_float_5, amount_21, smoothstep_clamped_3, amount_22, amount_23, amount_24, amount_25;
    int8 value_12, value_21;
    int child_object_2, value_75;
    int32 wheel_picture, value_24, value_32, i3, value_35, value_37, value_38, value_62, value_119, value_121;
    char current_emote_wheel_selected_index_2, value_106;
    double theme_opacity, theme_opacity_2, amount_13, row_alpha_7, amount_19, draw_centered_wheel_text_2, row_alpha_12,
        wheel_item_angle_size, mm;
    Vec128 vector_13, vector_19, current_emote_wheel_stick_position_2;
    Vec128 vector_14;
    int emote_count_3;
    int16 value_94;
    uint16 value_109;
    uint8 current_button_glyph_count;
    Vec256 vector_30, vector_31, vector_32;
    char *text_1;
    uint32 *pointer_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    const char *text;
    char *text_7;
    char *text_8;
    float *pointer_2;
    uint8 *pointer_3;
    char *text_9;
    uint8 *pointer_4;
    const char *text_10;
    const char *text_11;
    char *text_12;
    uint8 *text_13;
    uint8 *text_14;
    uint8 *append_string_2;
    uint8 *append_string_3;
    uint8 *append_number_2;
    uint8 *append_string_4;
    const char *text_15;
    const char *text_16;
    void *pointer_5;
    float *pointer_6;
    char *text_17;
    int128 *pointer_7;
    char *text_20;
    char *text_21;
    uint8 *text_22;
    uint8 *text_23;
    int128 *append_string_5;
    uint8 *append_string_6;
    char *text_24;
    uint8 *text_25;
    uint8 *append_number_3;
    uint8 *append_string_8;
    char *text_26;
    char *text_28;
    char *text_29;
    uint32 buffer_1[4];
    uint32 buffer_2[5];

    // Never set in the original either: leftovers of the registers.
    value_135 = 0;
    value_137 = 0;
    value_138 = 0;
    value_139 = 0;
    value_140 = 0;
    amount_25 = 0.0;
    row_alpha_2 = row_alpha;
    if (is_emote_wheel_enabled && is_emote_file_loaded && !is_game_input_blocked && !is_menu_open && !is_menu_hidden_by_layout &&
        !integrity_block_frame)
        LOW32(amount_25) = get_emote_count();
    value_1 = 1;
    value_2 = 1;
    if (!integrity_block_frame)
        value_2 = is_menu_shutting_down != 0;
    row_alpha_19 = row_alpha;
    if (emotes_int_2f64a8)
        goto LABEL_27;
    value_1 = emote_wheel_last_movie == (*(uint64 *)0x92000008F8);
    if (emote_wheel_last_movie == (*(uint64 *)0x92000008F8) || value_2)
        goto LABEL_27;
    if (!is_emote_file_loaded) {
        value_1 = 0;
    LABEL_27:
        if (has_emote_wheel_textures || emote_wheel_textures[0]) {
            hide_wheel_overlay(row_alpha);
            release_wheel_textures(row_alpha);
        }
        if (value_1) {
            if (LOW_INT32(amount_25) <= 0)
                goto LABEL_143;
            create_button_glyphs(row_alpha);
            if (int_30c190) {
                if (button_glyph_objects[0] == (*(uint64 *)0x9200001008)) {
                    current_emote_wheel_owner_key = emote_wheel_owner_key;
                    if (emote_wheel_movie == emote_wheel_owner_key && is_flash_object_valid(&emote_wheel_root_layer)) {
                        invoke_flash_method_2 = emotes_int_3104a0;
                    } else {
                        memset(&emote_wheel_root_layer, 0, 0x588u);
                        emote_wheel_movie = current_emote_wheel_owner_key;
                        if (!(uint32)create_wheel_layer(row_alpha, &emote_wheel_root_layer, &emote_wheel_ring_layer) ||
                            !(uint32)create_wheel_layer(row_alpha, &emotes_data_30ff80, &emote_wheel_segment_layer) ||
                            !(uint32)create_wheel_layer(row_alpha, &emotes_data_30ffe0, &emote_wheel_second_segment_layer)) {
                            goto LABEL_142;
                        }
                        value_5 = 0;
                        while (1) {
                            value_6 = value_5 + 48;
                            if (value_5 == 912)
                                break;
                            flash_text_field = create_flash_text_field(row_alpha, &emote_wheel_root_layer,
                                                                       (int64)&emote_wheel_movie + value_5 + 296, 0x92000010A8LL);
                            value_5 = value_6;
                            if (!flash_text_field)
                                goto LABEL_142;
                        }
                        if (create_picture_loader(row_alpha, &emotes_data_3103d0, &emote_wheel_picture_loader,
                                                  "img://7862371198674901435/"))
                            invoke_flash_method(row_alpha, &emote_wheel_root_layer, "addChild", &emote_wheel_picture_loader, 1u);
                        invoke_flash_method_2 =
                            invoke_flash_method(row_alpha, &button_glyph_container, "addChild", &emote_wheel_root_layer, 1u);
                        emotes_int_3104a0 = invoke_flash_method_2;
                    }
                    if (invoke_flash_method_2)
                        goto LABEL_143;
                }
            }
        }
    LABEL_142:
        amount_25 = 0.0;
        goto LABEL_143;
    }
    value_1 = 0;
    if ((int)get_emote_count() <= 0 || !long_3104a8)
        goto LABEL_27;
    current_emote_wheel_selected_index = emote_wheel_selected_index;
    current_emote_wheel_stick_position = emote_wheel_stick_position;
    value_3 = (uint64)(uint32)menu_frame_counter << 32;
    value_4 = LOW_INT32(amount_25) > 0;
    if ((value_3 | (uint32)value_4 | (emote_wheel_stick_position << 16) | (2 * emote_wheel_selected_index)) == emotes_long_2ff420)
        goto LABEL_142;
    emotes_long_2ff420 = value_3 | (uint32)value_4 | (emote_wheel_stick_position << 16) | (2 * emote_wheel_selected_index);
    if (!is_emote_wheel_drawn) {
        if (has_emote_wheel_textures) {
        LABEL_46:
            LOW32(value_155) = LOW_INT32(amount_25) > 0;
            text_1 = (char *)&emotes_data_2feaf4;
            draw_live_overlay_picture_2 = draw_live_overlay_picture(row_alpha, &emote_wheel_overlay, 1, &emotes_data_2feaf4,
                                                                    (uint32)emote_wheel_loaded_count, 0, 1920.0, 1095.0, 1.0, -1.0);
            vector_33.m128_i8[0] = 1;
            if (draw_live_overlay_picture_2 != 2) {
            LABEL_121:
                value_126 = draw_live_overlay_picture_2 == 0;
                value_21 = vector_33.m128_i8[0];
                if (value_126 || !vector_33.m128_i8[0])
                    goto LABEL_435;
                value_22 = 4000;
                if (amount_25 == 0.0)
                    value_22 = 64;
                value_23 = 0;
                value_24 = 0;
                while (value_23 != 22) {
                    normalize_vector4_2.m128_i32[0] = value_24;
                    get_panel_preset_size(value_23, &wide_5, (int *)&vector_30);
                    value_25 = emote_wheel_textures[value_23];
                    vector_34.m128_i32[0] = LOW32(vector_30.m256_f32[0]);
                    texture_data_buffer = get_texture_data_buffer(value_25, wide_5, LOW32(vector_30.m256_f32[0]), buffer_2);
                    value_26 = buffer_2[0];
                    texture_data_buffer_2 = texture_data_buffer;
                    value_27 = texture_data_buffer != 0 && value_23 < 6;
                    while (value_27 && value_22 > 0) {
                        value_28 = *((uint32 *)&emote_wheel_textures[25] + value_23);
                        if (value_28 >= vector_34.m128_i32[0])
                            break;
                        rasterize_wheel_texture(value_23, value_28, texture_data_buffer_2 + value_26 * value_28);
                        --value_22;
                        ++*((uint32 *)&emote_wheel_textures[25] + value_23);
                    }
                    value_29 = texture_data_buffer_2 == 0;
                    if (value_27)
                        value_29 = *((uint32 *)&emote_wheel_textures[25] + value_23) < vector_34.m128_i32[0];
                    row_alpha_2 = row_alpha_19;
                    ++value_23;
                    value_24 = value_29 + normalize_vector4_2.m128_i32[0];
                }
                value_126 = value_24 == 0;
                value_21 = vector_33.m128_i8[0];
                if (!value_126 ||
                    (amount_25 = 0.0, value_126 = (uint32)render_emote_icon(0, 0) == 0, value_21 = vector_33.m128_i8[0], value_126)) {
                LABEL_435:
                    if (!value_21 || (amount_25 = 0.0, emote_wheel_elapsed_time += value_155, emote_wheel_elapsed_time >= 91)) {
                        amount_25 = 0.0;
                        emote_wheel_last_movie = (*(uint64 *)0x92000008F8);
                        write_log_line("emote wheel: no pictures here, the classic look");
                    }
                } else {
                    hide_wheel_overlay(row_alpha_2);
                    is_emote_wheel_drawn = 1;
                    write_log_line("emote wheel: its pictures are ready after %u frames", menu_frame_counter - emotes_int_2feaa4);
                }
                goto LABEL_143;
            }
            value_7 = 0;
            LOW32(value_154) = 2;
            while (value_7 != 4512) {
                clear_flash_value((int64)emote_wheel_overlay + value_7);
                value_7 += 48;
            }
            value_8 = 0;
            memset(&emote_wheel_text_field_cache, 0, 0x8D0u);
            emotes_block_2feab8 = 0u;
            emotes_long_2feac8 = 0;
            *(uint128 *)ymmword_2FF3A8.m256_f32 = 0u;
            *(uint128 *)&ymmword_2FF3A8.m256_f32[4] = 0u;
            *(uint128 *)&ymmword_2FF3A8.m256_f32[6] = 0u;
            *(uint128 *)&emote_wheel_fade_amount = 0u;
            emotes_int_2feaa4 = menu_frame_counter;
            emote_wheel_elapsed_time = 0;
            emotes_block_2fead0 = emotes_block_242300;
            for (i = 16;; --i) {
                if (value_8 == 17) {
                    for (j = 0; j != 8; ++j) {
                        amount_1 = *(float *)&emotes_data_2c46c0[2 * j + 1];
                        amount_2 = *(float *)&emotes_data_2c46c0[2 * j];
                        *(uint32 *)text_1 = 1107820544;
                        pointer_1 = text_1 + 4;
                        value_9 = 0;
                        value_10 = 33;
                        for (k = 0; k != 34; ++k) {
                            if (k > 0x10) {
                                value_11 = value_10;
                                LOW32(amount_3) = *((uint32 *)&wide_5 + 2 * value_10) ^ 0x80000000;
                            } else {
                                amount_3 = *((float *)&wide_5 + 2 * k);
                                value_11 = k;
                            }
                            --value_10;
                            value_9 -= 8LL;
                            amount_4 = *((float *)&wide_5 + 2 * value_11 + 1);
                            *(float *)&pointer_1[2 * k] = (float)(amount_3 * amount_1) + (float)(amount_2 * amount_4);
                            *(float *)&pointer_1[2 * k + 1] =
                                (float)(amount_2 * amount_3) + (float)(amount_4 * AS_FLOAT(LOW32(amount_1) ^ 0x80000000));
                        }
                        text_1 = (char *)&pointer_1[value_9 / 0xFFFFFFFFFFFFFFFCLL];
                    }
                    *(uint128 *)text_1 = emotes_block_242130;
                    emote_wheel_loaded_count = (uint64)(text_1 - (char *)emote_wheel_textures - 244) >> 2;
                    child_object = 0;
                    if ((uint32)create_url_request(row_alpha_2, &emotes_data_3104b0, "img://0/0")) {
                        if ((uint32)create_flash_object(row_alpha_2, &emotes_data_3104e0, "flash.geom.ColorTransform")) {
                            if (create_child_shape(row_alpha_2, &emote_wheel_shape, &emotes_data_310540)) {
                                child_object = 0;
                                if ((uint32)create_wheel_picture(row_alpha_2, &emote_wheel_shape, &emotes_data_3105a0, 5, 0))
                                    child_object =
                                        create_child_object(row_alpha_2, &emote_wheel_shape, &emotes_data_3105d0, "flash.display.Sprite");
                            }
                        }
                    }
                    text_2 = (char *)&emotes_data_310600;
                    for (m = 0;; ++m) {
                        value_12 = child_object != 0;
                        if (m > 7 || !child_object)
                            break;
                        child_object = create_wheel_picture(row_alpha_19, &emotes_data_3105d0, text_2, 0, m);
                        text_2 += 48;
                    }
                    value_13 = 0;
                    row_alpha_3 = row_alpha_19;
                    while (1) {
                        value_14 = row_alpha_3;
                        if (value_13 > 7 || (value_12 & 1) == 0)
                            break;
                        value_15 = 48 * value_13;
                        vector_34.m128_u64[0] = value_13;
                        normalize_vector4_2.m128_u64[0] = (uint64)&emotes_data_3104b0 + 48 * value_13 + 720;
                        child_object_2 =
                            create_child_object(value_14, &emotes_data_3105d0, normalize_vector4_2.m128_i64[0], "flash.display.Sprite");
                        vector_33.m128_u64[0] = 48 * value_13;
                        if (child_object_2 &&
                            (uint32)create_wheel_picture(value_14, (int64)&emotes_data_3104b0 + value_15 + 720,
                                                         (int64)&emotes_data_3104b0 + value_15 + 1104, 1, vector_34.m128_i32[0])) {
                            value_16 = vector_34.m128_u64[0];
                            wheel_picture = create_wheel_picture(value_14, normalize_vector4_2.m128_i64[0],
                                                                 (int64)&emotes_data_3104b0 + value_15 + 1488, 2, vector_34.m128_i32[0]);
                            LOW8(wheel_picture) = wheel_picture != 0;
                            normalize_vector4_2.m128_i32[0] = wheel_picture;
                        } else {
                            value_16 = vector_34.m128_u64[0];
                            normalize_vector4_2.m128_i32[0] = 0;
                        }
                        value_17 = emotes_data_244b20[value_16];
                        value_18 = 16;
                        for (n = 0; n != 3; ++n) {
                            set_flash_property(row_alpha_19, &emotes_data_3104e0, (int64)pointer_23faa0[n], 5u,
                                               COERCE__INT64((double)(uint8)(value_17 >> value_18) / 255.0));
                            value_18 -= 8;
                        }
                        row_alpha_3 = row_alpha_19;
                        if (normalize_vector4_2.m128_i8[0] &&
                            (uint32)get_flash_member(row_alpha_19, (int64)&emotes_data_3104b0 + vector_33.m128_u64[0] + 1104, "transform",
                                                     &emotes_data_310510))
                            set_flash_member(row_alpha_3, &emotes_data_310510, "colorTransform", &emotes_data_3104e0);
                        release_flash_value(&emotes_data_310510);
                        value_12 = normalize_vector4_2.m128_i8[0];
                        value_13 = vector_34.m128_u64[0] + 1;
                    }
                    LOW32(wheel_picture_2) = 0;
                    if ((value_12 & 1) != 0)
                        wheel_picture_2 = (uint32)create_wheel_picture(row_alpha_3, &emotes_data_3105d0, &emotes_data_310c00, 3, 0) != 0;
                    text_3 = (char *)&emotes_data_310c60;
                    vector_34.m128_u64[0] = 6;
                    value_19 = 0;
                    while (value_19 <= 7 && (uint32)wheel_picture_2) {
                        vector_33.m128_u64[0] = value_19;
                        text_4 = (char *)&emotes_data_3104b0 + 240 * value_19 + 1920;
                        LOW32(wheel_picture_2) = create_child_object(row_alpha_19, &emote_wheel_shape, text_4, "flash.display.Sprite");
                        value_20 = 0;
                        normalize_vector4_2.m128_u64[0] = (uint64)text_3;
                        while (value_20 <= 1 && (uint32)wheel_picture_2) {
                            row_alpha_4 = row_alpha_19;
                            LOW32(wheel_picture_2) = 0;
                            if ((uint32)create_wheel_picture(row_alpha_19, text_4, text_3, vector_34.m128_i32[0] + (int)value_20, 0))
                                wheel_picture_2 =
                                    (uint32)create_flash_text_field(row_alpha_4, text_4, (int64)(text_3 + 96), 0x92000010A8LL) != 0;
                            ++value_20;
                            text_3 += 48;
                        }
                        vector_34.m128_u64[0] += 2LL;
                        value_19 = vector_33.m128_u64[0] + 1;
                        text_3 = (char *)(normalize_vector4_2.m128_u64[0] + 240);
                    }
                    text_5 = (char *)&emotes_data_3113b0;
                    for (ii = 0; ii <= 3 && (uint32)wheel_picture_2; ++ii) {
                        LOW32(wheel_picture_2) = create_flash_text_field(row_alpha_19, &emote_wheel_shape, text_5, 0x92000010A8LL);
                        text_5 += 48;
                    }
                    LOW32(wheel_picture_3) = 0;
                    if ((uint32)wheel_picture_2) {
                        row_alpha_5 = row_alpha_19;
                        if (create_child_shape(row_alpha_19, &emote_wheel_shape, &emotes_data_311470) &&
                            create_child_shape(row_alpha_5, &emote_wheel_shape, &emotes_data_3114d0) &&
                            create_child_shape(row_alpha_5, &emote_wheel_shape, &emotes_data_311530)) {
                            wheel_picture_3 =
                                (uint32)create_wheel_picture(row_alpha_19, &emote_wheel_shape, &emotes_data_311620, 4, 0) != 0;
                        }
                    }
                    text_6 = (char *)&emotes_data_311590;
                    for (jj = 0; jj <= 2 && (uint32)wheel_picture_3; ++jj) {
                        LOW32(wheel_picture_3) = create_flash_text_field(row_alpha_19, &emote_wheel_shape, text_6, 0x92000010A8LL);
                        text_6 += 48;
                    }
                    row_alpha_2 = row_alpha_19;
                    vector_33.m128_i8[0] = (uint32)wheel_picture_3 != 0;
                    if ((uint32)wheel_picture_3) {
                        draw_filled_rect(row_alpha_19, &emotes_data_310570, 0, 0.34, -1928.0, -1103.0, 3856.0, 2176.0);
                        draw_pill(1.0, -13.0, -4.5, 26.0, 9.0, row_alpha_2, &emotes_data_311500, 0xFFFFFF);
                        set_flash_property(row_alpha_2, &emotes_data_3114d0, "y", 5u, 0x4065400000000000LL);
                    }
                    set_flash_property(row_alpha_2, &emote_wheel_shape, "alpha", 5u, 0x3F847AE147AE147BLL);
                    draw_live_overlay_picture_2 = value_154;
                    goto LABEL_121;
                }
                if (value_8 <= 4)
                    break;
                if (value_8 > 9) {
                    if (value_8 > 0xD) {
                        vector_12 = (Vec128)0x3FC90FDAu;
                        vector_34.m128_f32[0] = (float)((float)i * 0.30504334) / 3.0;
                        vector_12.m128_f32[0] = cos_approx(1.5707963 - vector_34.m128_f32[0]);
                        normalize_vector4_2 = vector_12;
                        cos_approx_5 = cos_approx(vector_34.m128_f32[0]);
                        vector_2 = normalize_vector4_2;
                        vector_2.m128_f32[1] = cos_approx_5;
                        vector_3.m128_i32[0] = 1135502950;
                        vector_3.m128_i32[1] = 1135502950;
                        vector_3.m128_i32[2] = 1135502950;
                        vector_3.m128_i32[3] = 1135502950;
                        goto LABEL_54;
                    }
                    vector_9 = (Vec128)0x3FC90FDAu;
                    vector_34.m128_f32[0] = (float)((float)((float)((int)value_8 - 10) * 1.4831408) / 3.0) + -1.1780974;
                    vector_9.m128_f32[0] = cos_approx(1.5707963 - vector_34.m128_f32[0]);
                    normalize_vector4_2 = vector_9;
                    cos_approx_4 = cos_approx(vector_34.m128_f32[0]);
                    vector_10 = normalize_vector4_2;
                    vector_10.m128_f32[1] = cos_approx_4;
                    vector_11.m128_i32[0] = -1045797274;
                    vector_11.m128_i32[1] = -1045797274;
                    vector_11.m128_i32[2] = -1045797274;
                    vector_11.m128_i32[3] = -1045797274;
                    vector_5 = v_mulps(vector_10, vector_11);
                    vector_4 = (Vec128)0x43B081C842DE4EC1uLL;
                } else {
                    vector_6 = (Vec128)0x3FC90FDAu;
                    vector_34.m128_f32[0] = (float)((float)((float)((int)value_8 - 5) * 1.6153961) * 0.25) + 0.3480992;
                    vector_6.m128_f32[0] = cos_approx(1.5707963 - vector_34.m128_f32[0]);
                    normalize_vector4_2 = vector_6;
                    cos_approx_3 = cos_approx(vector_34.m128_f32[0]);
                    vector_7 = normalize_vector4_2;
                    vector_7.m128_f32[1] = cos_approx_3;
                    vector_8.m128_i32[0] = 1101686374;
                    vector_8.m128_i32[1] = 1101686374;
                    vector_8.m128_i32[2] = 1101686374;
                    vector_8.m128_i32[3] = 1101686374;
                    vector_5 = v_mulps(vector_7, vector_8);
                    vector_4 = (Vec128)0x442AC7554377E2CAuLL;
                }
            LABEL_59:
                *((uint64 *)&wide_5 + value_8++) = v_addps(vector_5, vector_4).m128_u64[0];
            }
            vector_1 = (Vec128)0x3FC90FDAu;
            vector_34.m128_f32[0] = (float)((float)(int)value_8 * 0.3480992) / 5.0;
            vector_1.m128_f32[0] = cos_approx(1.5707963 - vector_34.m128_f32[0]);
            normalize_vector4_2 = vector_1;
            cos_approx_2 = cos_approx(vector_34.m128_f32[0]);
            vector_2 = normalize_vector4_2;
            vector_2.m128_f32[1] = cos_approx_2;
            vector_3.m128_i32[0] = 1144717312;
            vector_3.m128_i32[1] = 1144717312;
            vector_3.m128_i32[2] = 1144717312;
            vector_3.m128_i32[3] = 1144717312;
        LABEL_54:
            vector_4 = v_mulps(vector_2, vector_3);
            vector_5 = 0u;
            goto LABEL_59;
        }
    LABEL_45:
        hide_wheel_overlay(row_alpha);
        release_wheel_textures(row_alpha);
        goto LABEL_46;
    }
    if (emotes_long_2cbd58 != (*(uint64 *)0x92000008F8) || !is_flash_object_valid(&emote_wheel_shape))
        goto LABEL_45;
    if (is_game_input_blocked || is_menu_open || is_menu_hidden_by_layout || amount_25 == 0.0 && ymmword_2FF3A8.m256_f32[0] <= 0.0) {
        if (is_emote_wheel_text_ready)
            hide_wheel_overlay(row_alpha);
        goto LABEL_142;
    }
    time_microseconds = get_time_microseconds_1cde3c();
    emote_count = get_emote_count();
    emote_count_2 = emote_count;
    current_emote_wheel_selected_index_3 = current_emote_wheel_selected_index;
    value_78 = current_emote_wheel_selected_index & 0xF;
    amount_14 = 0.0;
    value_149 = (uint32)((int)(emote_count + 7) / 8);
    value_79 = current_emote_wheel_selected_index_3 >> 4;
    value_80 = value_78 - 1;
    LOW8(amount_24) = is_emote_wheel_text_ready;
    if (is_emote_wheel_text_ready)
        amount_14 = (float)(uint32)(time_microseconds - emotes_int_2feaa8) * 0.000001;
    value_81 = value_78 + 8 * value_79 - 1;
    emotes_int_2feaa8 = time_microseconds;
    value_82 = -1;
    vector_19.m128i_i32[0] = -128;
    vector_19.m128i_i32[1] = -128;
    vector_19.m128i_i32[2] = -128;
    vector_19.m128i_i32[3] = -128;
    vector_20.m128_i32[0] = 1123942400;
    vector_20.m128_i32[1] = 1123942400;
    vector_20.m128_i32[2] = 1123942400;
    vector_20.m128_i32[3] = 1123942400;
    if (value_81 < (int)emote_count_2)
        value_82 = value_80;
    value_83 = DWORD1(emotes_block_2fead0);
    current_emote_wheel_stick_position_2 = (Vec128)(uint8)current_emote_wheel_stick_position;
    current_emote_wheel_stick_position_2.m128i_i32[1] = current_emote_wheel_stick_position >> 8;
    vector_21 = v_divps(v_cvtdq2ps((Vec128)v_paddd(current_emote_wheel_stick_position_2, vector_19)), vector_20);
    vector_22 = v_mulps(vector_21, vector_21);
    vector_23.m128_i32[0] = vector_22.m128_i32[1];
    *(uint64 *)((char *)vector_23.m128_u64 + 4) = JOIN64(vector_22.m128_u32[3], vector_22.m128_u32[1]);
    vector_23.m128_i32[3] = vector_22.m128_i32[3];
    vector_24 = vector_23;
    vector_24.m128_i32[0] = maxf(sqrtf((float)(vector_21.m128_f32[0] * vector_21.m128_f32[0]) + vector_23.m128_f32[0]), 1.0);
    if ((uint32)value_79 != DWORD1(emotes_block_2fead0) &&
        *((uint32 *)&emote_wheel_textures[29] + ((uint32)emotes_block_2fead0 == 0)) != (uint32)value_79) {
        current_emote_wheel_clip = (uint32)value_79;
        vector_34.m128_f32[0] = amount_14;
        normalize_vector4_2 = vector_21;
        vector_33 = vector_24;
        render_emote_icon(emotes_block_2fead0 == 0, value_79);
        vector_21 = normalize_vector4_2;
    }
    vector_25.m128_i32[0] = vector_24.m128_i32[0];
    vector_25.m128_i32[1] = vector_24.m128_i32[0];
    vector_25.m128_i32[2] = vector_24.m128_i32[0];
    vector_25.m128_i32[3] = vector_24.m128_i32[0];
    amount_15 = 1.0;
    value_84 = 0;
    emote_count_5 = emote_count_2;
    vector_34.m128_i32[0] = minf(0.050000001, amount_14);
    if (LOW_INT32(amount_25) <= 0)
        amount_15 = 0.0;
    LOW8(value_84) = LOW_INT32(amount_25) > 0;
    value_156 = value_79;
    value_152 = (uint32)(8 * value_79);
    amount_23 = (float)(int)value_79;
    normalize_vector4_2 = v_divps(vector_21, vector_25);
    approach_value_2 = approach_value(ymmword_2FF3A8.m256_f32[0], amount_15, vector_34.m128_f32[0] / emotes_data_2432b0[value_84]);
    value_153 = value_82;
    value_85 = (uint32)value_82;
    value_86 = 0;
    ymmword_2FF3A8.m256_f32[0] = approach_value_2;
    while (value_86 != 8) {
        amount_16 = 1.0;
        value_87 = 0;
        if (value_85 != value_86)
            amount_16 = 0.0;
        LOW8(value_87) = value_85 == value_86;
        *((float *)&emote_wheel_textures[311] + value_86 + 1) = approach_value(
            *((float *)&emote_wheel_textures[311] + value_86 + 1), amount_16, vector_34.m128_f32[0] / emotes_data_244880[value_87]);
        ++value_86;
    }
    amount_17 = 1.0;
    value_88 = value_156;
    LOW8(current_is_emote_group_mode_on) = LOW_INT32(amount_25) <= 0;
    value_89 = 0;
    if ((uint32)value_156 != value_83)
        amount_17 = 0.0;
    LOW8(value_89) = (uint32)value_156 == value_83;
    emote_wheel_blend_amount =
        approach_value(*(float *)&emote_wheel_blend_amount, amount_17, vector_34.m128_f32[0] / emotes_data_244580[value_89]);
    vector_33.m128_i32[0] = emote_wheel_blend_amount;
    emote_wheel_fade_amount = approach_value(*(float *)&emote_wheel_fade_amount, 1.0, vector_34.m128_f32[0] / 0.1);
    if ((int)value_153 >= 0 && (float)((float)(normalize_vector4_2.m128_f32[0] * normalize_vector4_2.m128_f32[0]) +
                                       AS_FLOAT(v_mulps(normalize_vector4_2, normalize_vector4_2).m128_i32[1])) < 0.090000004) {
        vector_26 = (Vec128)emotes_data_2c46c0[2 * value_85];
        vector_26.m128_i32[1] = emotes_data_2c46c0[2 * value_85 + 1] ^ 0x80000000;
        normalize_vector4_2 = vector_26;
    }
    vector_27.m128_f32[0] = exp_decay_factor(vector_34.m128_f32[0] / 0.022);
    vector_27.m128_i32[1] = vector_27.m128_i32[0];
    vector_27.m128_i32[2] = vector_27.m128_i32[0];
    vector_27.m128_i32[3] = vector_27.m128_i32[0];
    emote_wheel_smoothed_vector =
        v_fmadd213ps(vector_27, v_subps((Vec128)(uint64)emote_wheel_smoothed_vector, normalize_vector4_2), normalize_vector4_2).m128_u64[0];
    normalize_vector4_2.m128_i32[0] = emote_wheel_smoothed_angle;
    *(float *)&emote_wheel_smoothed_angle =
        (float)(exp_decay_factor(vector_34.m128_f32[0] / 0.050000001) * (float)(normalize_vector4_2.m128_f32[0] - amount_23)) + amount_23;
    if ((uint32)value_156 == value_83)
        goto LABEL_293;
    if (!LOW8(amount_24) || vector_33.m128_f32[0] <= 0.0) {
        value_88 = value_156;
        if (*((uint32 *)&emote_wheel_textures[29] + ((uint32)emotes_block_2fead0 == 0)) == (uint32)value_156) {
            LOW32(value_150) = 0;
            LOW32(emotes_block_2fead0) = emotes_block_2fead0 ^ 1;
            emote_wheel_blend_amount = 0;
            emotes_int_2ff404 = -1082130432;
            goto LABEL_295;
        }
    LABEL_293:
        LOW32(value_150) = value_88 != value_83;
        if (LOW8(amount_24))
            goto LABEL_294;
    LABEL_295:
        pointer_5 = &emotes_data_310c60;
        value_91 = 0;
        while (value_91 != 8) {
            emote_count_3 = get_emote_count();
            value_92 = value_91 | value_152;
            value_93 = (int)(value_91 | value_152) < emote_count_3 && get_wheel_texture_data(emote_table, value_92) != 0;
            vector_33.m128_i32[0] = emote_count_3;
            vector_34.m128_u64[0] = value_91;
            LOW32(value_155) = value_92;
            pointer_6 = (float *)((char *)&emotes_data_2c4880 + 42 * value_93);
            amount_18 = pointer_6[1];
            value_94 = *((uint16 *)pointer_6 + 4);
            vector_30.m256_f32[0] = *(float *)((char *)&pointer_6[value_91 + 2] + 2);
            LOW32(vector_30.m256_f32[1]) = 2490406;
            vector_30.m256_f32[2] = amount_18;
            LOW16(vector_30.m256_f32[3]) = value_94;
            if ((int)value_92 >= emote_count_3) {
                draw_wrapped_wheel_label_2 = 0;
            } else {
                escape_html_text(value_92, &wide_5, &vector_30);
                text_17 = (char *)&emotes_data_3104b0 + 240 * value_91 + 2064;
                value_91 = vector_34.m128_u64[0];
                draw_wrapped_wheel_label_2 = (uint32)draw_wrapped_wheel_label(row_alpha_19, text_17, &wide_5, (int16 *)&vector_30) - 1;
            }
            value_95 = *((int16 *)pointer_6 + draw_wrapped_wheel_label_2);
            value_96 = 240 * value_91;
            normalize_vector4_2.m128_u64[0] = (uint64)pointer_5;
            value_97 = (int64)pointer_5;
            value_98 = 0;
            value_154 = (int64)&emotes_data_3104b0 + value_96 + 1920;
            amount_19 = (double)(value_95 - 112);
            while (value_98 != 2) {
                row_alpha_9 = row_alpha_19;
                set_flash_property(row_alpha_19, value_97, "y", 5u, *(int64 *)&amount_19);
                set_flash_property(row_alpha_9, value_97, "visible", 2u, value_98++ == (uint32)emotes_block_2fead0);
                value_97 += 48;
            }
            text_18 = 0;
            row_alpha_10 = row_alpha_19;
            value_99 = 0x3FE3333333333333LL;
            if ((int)value_155 < vector_33.m128_i32[0])
                value_99 = 0x3FF0000000000000LL;
            LOW8(text_18) = (int)value_155 < vector_33.m128_i32[0];
            set_flash_property(row_alpha_19, value_154, "visible", 2u, text_18);
            text_19 = value_99;
            value_100 = vector_34.m128_u64[0];
            current_emote_wheel_clip = (int64)&emotes_data_3104b0 + 48 * vector_34.m128_u64[0] + 336;
            set_flash_property(row_alpha_10, current_emote_wheel_clip, "alpha", 5u, text_19);
            value_91 = value_100 + 1;
            pointer_5 = (void *)(normalize_vector4_2.m128_u64[0] + 240);
        }
        DWORD1(emotes_block_2fead0) = value_156;
        if (!LOW8(amount_24)) {
            emote_wheel_smoothed_angle = LOW32(amount_23);
            if ((uint32)value_150)
                value_101 = 0;
            else
                value_101 = 1065353216;
            emote_wheel_blend_amount = value_101;
            emote_wheel_fade_amount = 1065353216;
            emote_wheel_shown_key = 0;
            emote_wheel_font_size = 36;
        }
        row_alpha_8 = row_alpha_19;
        value_90 = value_156;
        goto LABEL_315;
    }
    LOW32(value_150) = 1;
LABEL_294:
    value_90 = DWORD1(emotes_block_2fead0);
    row_alpha_8 = row_alpha_19;
LABEL_315:
    value_102 = value_152;
    value_103 = 1;
    if ((int)value_153 >= 0)
        value_103 = value_153 + value_152 + 2;
    value_104 = (is_emote_group_mode_on != 0) + 2 * value_90 + 1;
    if (value_103 != (uint32)emote_wheel_shown_key) {
        value_105 = value_103 - 2;
        *(uint64 *)vector_30.m256_f32 = 0x30423841384123LL;
        if (value_103 >= 2) {
            value_106 = 0;
            value_107 = 0;
            value_108 = emotes_data_244b20[value_105 & 7];
            while (value_107 != 6) {
                value_109 = 4 * (uint8)(value_108 >> (16 - (value_106 & 0x18))) + 255;
                value_110 = (uint16)(value_109 / 5u) >> 4;
                value_111 = (value_109 / 5u) & 0xF;
                if ((value_107 & 1) != 0)
                    value_110 = value_111;
                value_106 += 4;
                *((uint8 *)vector_30.m256_f32 + ++value_107) = a0123456789abcd_1[value_110];
            }
            pointer_7 = &wide_5;
            escape_html_text(value_105, &wide_5, &vector_30);
        } else {
            pointer_7 = (int128 *)translate_text("VI-Emotes");
        }
        draw_wrapped_wheel_label(row_alpha_19, &emotes_data_3113b0, pointer_7, emotes_data_2c48d4);
        if (value_103 >= 2) {
            text_21 = "Let go to play";
            if ((uint32)has_entry_flag(value_105)) {
                text_20 = "You can walk";
            } else {
                text_20 = "On the spot";
                if ((*(uint8 *)(emote_table + ((uint64)value_105 << 7) + 88) & 1) == 0)
                    text_20 = "Plays once";
            }
        } else {
            text_20 = "Point with the right stick";
            text_21 = "Circle to cancel";
        }
        text_22 = translate_text(text_20);
        value_112 = row_alpha_19;
        draw_wheel_text_fitted(row_alpha_19, &emotes_data_311410, text_22, 48, 36, 530);
        text_23 = translate_text(text_21);
        current_emote_wheel_clip = (int64)&emotes_data_311440;
        draw_wheel_text_fitted(value_112, &emotes_data_311440, text_23, 100, 34, 480);
        value_90 = value_144;
        if (LOW8(amount_24))
            value_113 = 0;
        else
            value_113 = 1065353216;
        row_alpha_8 = row_alpha_19;
        emote_wheel_fade_amount = value_113;
        LOW32(emote_wheel_shown_key) = value_103;
    }
    if (value_104 != HIGH32(emote_wheel_shown_key)) {
        LOW32(value_153) = value_104;
        create_button_glyphs(row_alpha_8);
        *(uint128 *)vector_32.m256_f32 = 0u;
        memset(&vector_31, 0, sizeof(vector_31));
        memset(&vector_30, 0, sizeof(vector_30));
        for (kk = 2 * (uint32)((int)emote_count_5 < 9); kk != 4; ++kk)
            buffer_2[kk] = get_button_icon_index(row_alpha_19, emotes_data_240914[kk], 102, (int64 *)&vector_30);
        value_114 = "visible";
        vector_34.m128_u64[0] = 0;
        value_115 = (int)emote_count_5 < 9;
        value_116 = 0;
        normalize_vector4_2.m128_u64[0] = value_115;
        while (1) {
            while (value_116 != 3) {
                if (value_116 >= value_115) {
                    value_117 = (buffer_2[value_116 + 1] & 0x80000000) != 0;
                    vector_33.m128_u64[0] = value_116 + 1;
                    append_string_5 = &wide_5;
                    if (value_117) {
                        append_string_6 =
                            append_string(&wide_5, (uint8 *)&emotes_data_2c48e4 + *((int *)&emotes_data_2c48e4 + value_116 + 1));
                        append_string_5 = (int128 *)append_string(append_string_6, "  ");
                    }
                    if (value_116) {
                        text_24 = "Stop";
                        append_string_7 = (uint64)append_string_5;
                        if (value_116 == 2)
                            text_24 = "Party";
                        text_25 = translate_text(text_24);
                        copy_utf8_string(append_string_7, &vector_30, text_25);
                        value_118 = 106;
                    } else {
                        append_number_3 = append_number(append_string_5, DWORD1(emotes_block_2fead0) + 1);
                        append_string_8 = append_string(append_number_3, " / ");
                        append_number(append_string_8, value_149);
                        value_118 = 166;
                    }
                    draw_centered_wheel_text_2 = draw_centered_wheel_text(row_alpha_19, (int64)&emotes_data_3104b0 + 48 * value_116 + 4320,
                                                                          &wide_5, 878, emote_wheel_font_size, "#FFFFFF");
                    draw_centered_wheel_text_3 = 116;
                    if (draw_centered_wheel_text_2 > 116.0)
                        draw_centered_wheel_text_3 = (int)draw_centered_wheel_text_2;
                    value_119 = vector_34.m128_i32[0];
                    if (value_116)
                        draw_centered_wheel_text_3 = (int)draw_centered_wheel_text_2;
                    value_120 = value_118 + draw_centered_wheel_text_3;
                    value_115 = normalize_vector4_2.m128_u64[0];
                    buffer_1[value_116] = value_120;
                    value_121 = value_119 + 14;
                    value_122 = value_116 <= value_115;
                    value_116 = vector_33.m128_u64[0];
                    if (value_122)
                        value_121 = value_119;
                    vector_34.m128_u64[0] = value_120 + value_121;
                } else {
                    set_flash_property(row_alpha_19, &emotes_data_311590, "visible", 2u, 0);
                    value_116 = 1;
                }
            }
            if (vector_34.m128_i32[0] < 761 || emote_wheel_font_size < 27)
                break;
            vector_34.m128_u64[0] = 0;
            value_116 = 0;
            emote_wheel_font_size -= 2;
        }
        row_alpha_11 = row_alpha_19;
        value_123 = (uint32)(vector_34.m128_i32[0] / -2);
        invoke_flash_method(row_alpha_19, &emotes_data_311560, "clear", 0, 0);
        vector_34.m128_u64[0] = *(uint64 *)&vector_30.m256_f32[2];
        while (1) {
            if (value_115 == 2) {
                value_124 = 15146640;
                if (!is_emote_group_mode_on)
                    value_124 = 1119261;
                LOW32(value_114) = 0;
                row_alpha_12 = emotes_data_241360[is_emote_group_mode_on == 0];
            } else {
                if (value_115 == 3) {
                    *(uint64 *)&vector_30.m256_f32[2] = vector_34.m128_u64[0];
                    hide_unused_button_glyphs(row_alpha_11, 102, &vector_30);
                    is_emote_overlay_shown = 1;
                    row_alpha_14 = row_alpha_11;
                    invoke_flash_method(row_alpha_11, &emotes_data_3114a0, "clear", 0, 0);
                    emote_count_4 = emote_count_5;
                    if ((int)emote_count_5 >= 9) {
                        value_142 = value_149;
                        *(double *)vector_29.m128_u64 = -(double)((int)value_149 - 1);
                        vector_29.m128_u64[1] = *((uint64 *)&wide_1 + 1) ^ 0x8000000000000000LL;
                        normalize_vector4_2 = vector_29;
                        vector_33.m128_u64[0] = get_wheel_item_angle_size(value_149);
                        for (mm = 0.0;; mm = *(double *)vector_34.m128_u64 + 1.0) {
                            value_34 = value_142-- == 0;
                            if (value_34)
                                break;
                            *(double *)vector_34.m128_u64 = mm;
                            draw_filled_circle(row_alpha_14, &emotes_data_3114a0, 0.34,
                                               (0.5 * *(double *)normalize_vector4_2.m128_u64 + mm) * *(double *)vector_33.m128_u64, 170.0,
                                               4.0, 0xFFFFFF);
                        }
                    }
                    current_emote_wheel_clip = (int64)&emotes_data_3114d0;
                    row_alpha_8 = row_alpha_14;
                    set_flash_property(row_alpha_14, &emotes_data_3114d0, "visible", 2u, emote_count_4 >= 9);
                    HIGH32(emote_wheel_shown_key) = value_153;
                    ymmword_2FF3E0.m256_f32[0] = -1.0;
                    break;
                }
                row_alpha_12 = 0.8;
                value_124 = 1119261;
                LOW8(value_114) = value_115 == 0;
            }
            shifted_accent_color_5 = buffer_1[value_115];
            draw_pill(row_alpha_12, (double)(int)value_123, 840.0, (double)(int)shifted_accent_color_5, 76.0, row_alpha_11,
                      &emotes_data_311560, value_124);
            value_125 = 48 * value_115;
            row_alpha_13 = row_alpha_11;
            ++value_115;
            value_126 = (uint8)value_114 == 0;
            vector_33.m128_i32[0] = value_114;
            value_114 = 0;
            value_152 = shifted_accent_color_5;
            if (value_126)
                value_114 = value_115;
            text_26 = (char *)&emotes_data_3104b0 + value_125 + 4320;
            value_127 = 2 * value_123 + 66;
            if (!value_126)
                value_127 = 2 * value_123 + 126;
            value_128 = ((int)shifted_accent_color_5 + value_127) / 2 - 480;
            *(float *)&value_155 = (float)value_128;
            set_flash_property(row_alpha_13, text_26, "x", 5u, COERCE__INT64((double)value_128));
            wide_2 = (uint32)value_155;
            value_129 = 60 * value_114;
            value_154 = value_123;
            normalize_vector4_2.m128_u64[0] = value_115;
            LOW32(value_155) = value_123 + 1940;
            *(uint32 *)((char *)&emote_wheel_text_field_cache + ((text_26 - (char *)emote_wheel_overlay) >> 1) + 8) = wide_2;
            while (value_114 <= value_115) {
                value_130 = (int)buffer_2[value_114];
                if (value_130 >= 0) {
                    value_131 = row_alpha_19;
                    invoke_flash_method(row_alpha_19, &button_glyph_container, "addChild",
                                        (int64)&button_glyph_objects[6 * value_130 + 124], 1u);
                    value_132 = value_131;
                    value_115 = normalize_vector4_2.m128_u64[0];
                    value_133 = 0;
                    if (vector_33.m128_i8[0])
                        value_133 = value_129;
                    place_row_glyph(value_132, (int64)&button_glyph_objects[6 * value_130 + 124],
                                    (char *)&button_glyph_objects[508] + value_130, 102, (double)((int)value_155 + value_133), 1947.0,
                                    0.8125);
                    vector_34.m128_u64[0] |= 1LL << value_130;
                }
                ++value_114;
                value_129 += 60;
            }
            row_alpha_11 = row_alpha_19;
            value_123 = (uint32)(value_154 + value_152 + 14);
        }
    }
    value_134 = 0;
    if (LOW_INT32(amount_25) > 0)
        LOW8(value_134) = ymmword_2FF3A8.m256_f32[0] >= 1.0;
    else
        value_134 = emotes_int_2feaf0;
    LOW8(value_90) = emote_wheel_input_flag;
    if (value_134)
        amount_20 = (float)(1.0 - ymmword_2FF3A8.m256_f32[0]) * -0.050000001;
    else
        amount_20 = (float)((float)(1.0 - ymmword_2FF3A8.m256_f32[0]) * 0.07) * (float)(1.0 - ymmword_2FF3A8.m256_f32[0]);
    if ((emote_wheel_input_flag & 1) == 0)
        amount_20 = (float)((float)(1.0 - ymmword_2FF3A8.m256_f32[0]) * 0.07) * (float)(1.0 - ymmword_2FF3A8.m256_f32[0]);
    if (!(uint8)current_is_emote_group_mode_on)
        amount_20 = (float)((float)(1.0 - ymmword_2FF3A8.m256_f32[0]) * 0.07) * (float)(1.0 - ymmword_2FF3A8.m256_f32[0]);
    emotes_int_2feaf0 = value_134;
    *(float *)&value_156 = 1.0 - (float)(amount_20 * (float)(1.0 - ymmword_2FF3A8.m256_f32[0]));
    amount_23 = *(float *)&emotes_int_2ff3a4;
    if (!LOW8(amount_24) || (float)(1.0 - (float)(amount_20 * (float)(1.0 - ymmword_2FF3A8.m256_f32[0]))) != amount_23) {
        *(double *)&text_27 = *(float *)&value_156;
        row_alpha_15 = row_alpha_19;
        set_flash_property(row_alpha_19, &emotes_data_3105d0, "scaleX", 5u, COERCE__INT64(*(float *)&value_156));
        set_flash_property(row_alpha_15, &emotes_data_3105d0, "scaleY", 5u, text_27);
        set_flash_property(row_alpha_15, &emote_wheel_clip, "scaleX", 5u, text_27);
        row_alpha_8 = row_alpha_15;
        current_emote_wheel_clip = (int64)&emote_wheel_clip;
        set_flash_property(row_alpha_15, &emote_wheel_clip, "scaleY", 5u, text_27);
    }
    LOW32(emote_count_5) =
        smoothstep_clamped_202f8d(row_alpha_8, current_emote_wheel_clip, value_102, value_90, *(float *)&emote_wheel_blend_amount);
    text_28 = (char *)&emotes_data_310780;
    text_29 = (char *)&emotes_data_310c30;
    current_emote_wheel_rotation = (uint32)-emote_wheel_rotation;
    if (!(uint32)value_150)
        current_emote_wheel_rotation = (uint32)emote_wheel_rotation;
    value_136 = 0;
    *(float *)&value_154 = (float)((float)(1.0 - *(float *)&emote_count_5) * 0.14) * (float)(int)current_emote_wheel_rotation;
    *(float *)&value_152 = (float)(*(float *)&value_156 + -1.0) * 548.0;
    while (value_136 != 16) {
        LOW32(value_153) = *(uint32 *)((char *)&emote_wheel_textures[311] + value_136 * 2 + 4);
        smoothstep_clamped_2 =
            smoothstep_clamped_202f8d(row_alpha_8, current_emote_wheel_clip, value_135, current_emote_wheel_rotation, *(float *)&value_153);
        wide_3 = emotes_data_2c46c0[value_136];
        wide_4 = emotes_data_2c46c0[value_136 + 1];
        vector_34.m128_f32[0] = smoothstep_clamped_2;
        normalize_vector4_2.m128_i32[0] = wide_3;
        vector_33.m128_i32[0] = wide_4;
        *(float *)&value_155 = (float)(*(float *)&value_156 * 548.0) + (float)(smoothstep_clamped_2 * 12.0);
        if (!LOW8(amount_24) || *(float *)&value_153 != *(float *)((char *)&emote_wheel_textures[318] + value_136 * 2 + 4)) {
            row_alpha_16 = row_alpha_19;
            set_flash_property(row_alpha_19, text_28, "visible", 2u, smoothstep_clamped_2 > 0.0);
            set_flash_property(row_alpha_16, text_28, "alpha", 5u, COERCE__INT64(vector_34.m128_f32[0]));
        LABEL_402:
            round_to_nearest_float_2 = round_to_nearest_float(548.0 * normalize_vector4_2.m128_f32[0]);
            *(float *)&value_153 = (float)(normalize_vector4_2.m128_f32[0] * *(float *)&value_152) + round_to_nearest_float_2;
            round_to_nearest_float_3 = round_to_nearest_float(normalize_vector4_2.m128_f32[0] * 12.0);
            *(float *)&value_153 = (float)(round_to_nearest_float_3 * vector_34.m128_f32[0]) + *(float *)&value_153;
            round_to_nearest_float_4 = round_to_nearest_float(vector_33.m128_f32[0] * 548.0);
            amount_25 = (float)(vector_33.m128_f32[0] * *(float *)&value_152) + round_to_nearest_float_4;
            round_to_nearest_float_5 = round_to_nearest_float(vector_33.m128_f32[0] * 12.0);
            row_alpha_17 = row_alpha_19;
            amount_25 = (float)(round_to_nearest_float_5 * vector_34.m128_f32[0]) + amount_25;
            set_flash_property(row_alpha_19, (int64)text_29, "x", 5u,
                               COERCE__INT64((float)((float)(*(float *)&value_155 * (float)(vector_33.m128_f32[0] * *(float *)&value_154)) +
                                                     *(float *)&value_153)));
            set_flash_property(
                row_alpha_17, text_29, "y", 5u,
                COERCE__INT64(
                    (float)((float)(*(float *)&value_155 * (float)(*(float *)&value_154 * normalize_vector4_2.m128_f32[0])) - amount_25)));
            row_alpha_8 = row_alpha_17;
            current_emote_wheel_clip = (int64)text_29;
            set_flash_property(
                row_alpha_17, text_29, "alpha", 5u,
                COERCE__INT64((float)((float)((float)(vector_34.m128_f32[0] * 0.07) + 0.93000001) * *(float *)&emote_count_5)));
            goto LABEL_403;
        }
        if (*(float *)&value_156 != amount_23 || *(float *)&emote_wheel_blend_amount != *(float *)&emotes_int_2ff404)
            goto LABEL_402;
    LABEL_403:
        value_136 += 2;
        text_28 += 48;
        text_29 += 240;
    }
    LOW32(value_155) = HIGH32(emote_wheel_smoothed_vector);
    vector_33.m128_i32[0] = emote_wheel_smoothed_vector;
    vector_34.m128_i32[0] = sqrtf((float)(*(float *)&emote_wheel_smoothed_vector * *(float *)&emote_wheel_smoothed_vector) +
                                  (float)(*(float *)&value_155 * *(float *)&value_155));
    amount_21 = (float)((float)(smoothstep_clamped_202f8d(row_alpha_8, current_emote_wheel_clip, value_135, current_emote_wheel_rotation,
                                                          vector_34.m128_f32[0]) *
                                0.30000001) +
                        0.69999999) *
                297.0;
    normalize_vector4_2.m128_i32[0] = 0;
    if (vector_34.m128_f32[0] >= 0.02)
        normalize_vector4_2.m128_f32[0] = amount_21 * (float)(vector_33.m128_f32[0] / vector_34.m128_f32[0]);
    *(float *)&value_152 = amount_21;
    LOW32(value_154) = smoothstep_clamped_202f8d(row_alpha_8, current_emote_wheel_clip, value_137, value_138,
                                                 (float)(vector_34.m128_f32[0] + -0.25) / 0.34999999);
    if (!LOW8(amount_24) || vector_33.m128_f32[0] != *(float *)&emotes_int_2ff40c || *(float *)&value_156 != amount_23 ||
        *(float *)&value_155 != *(float *)&emotes_int_2ff410) {
        vector_28 = (Vec128)(uint32)value_155;
        vector_28.m128_f32[0] = (float)(*(float *)&value_155 / vector_34.m128_f32[0]) * *(float *)&value_152;
        vector_34 = v_andnps(v_cmpltss((Vec128)vector_34.m128_u32[0], (Vec128)0x3CA3D70Au), vector_28);
        row_alpha_18 = row_alpha_19;
        set_flash_property(row_alpha_19, &emotes_data_311620, "x", 5u,
                           COERCE__INT64((float)((float)(normalize_vector4_2.m128_f32[0] * *(float *)&value_156) + -48.0)));
        set_flash_property(row_alpha_18, &emotes_data_311620, "y", 5u,
                           COERCE__INT64((float)((float)(vector_34.m128_f32[0] * *(float *)&value_156) + -48.0)));
        row_alpha_8 = row_alpha_18;
        current_emote_wheel_clip = (int64)&emotes_data_311620;
        set_flash_property(row_alpha_18, &emotes_data_311620, "alpha", 5u, COERCE__INT64(*(float *)&value_154));
    }
    for (nn = 0; nn != 144; nn += 48) {
        if (LOW8(amount_24) && *(float *)&emote_wheel_fade_amount == *(float *)&emotes_int_2ff408) {
            amount_22 = *(float *)&emote_wheel_smoothed_angle;
            goto LABEL_421;
        }
        smoothstep_clamped_3 =
            smoothstep_clamped_202f8d(row_alpha_8, current_emote_wheel_clip, value_139, value_140, *(float *)&emote_wheel_fade_amount);
        row_alpha_8 = row_alpha_19;
        current_emote_wheel_clip = (int64)&emotes_data_3104b0 + nn + 3840;
        set_flash_property(row_alpha_19, current_emote_wheel_clip, "alpha", 5u,
                           COERCE__INT64((float)((float)(0.5 * smoothstep_clamped_3) + 0.5)));
    }
    amount_22 = *(float *)&emote_wheel_smoothed_angle;
    if (!LOW8(amount_24))
        goto LABEL_422;
LABEL_421:
    if (amount_22 == *(float *)&emotes_int_2ff414)
        goto LABEL_423;
LABEL_422:
    *(double *)vector_34.m128_u64 = (double)((int)value_149 - 1) * -0.5 + amount_22;
    wheel_item_angle_size = get_wheel_item_angle_size(value_149);
    current_emote_wheel_clip = (int64)&emotes_data_3114d0;
    row_alpha_8 = row_alpha_19;
    set_flash_property(row_alpha_19, &emotes_data_3114d0, "x", 5u, COERCE__INT64(wheel_item_angle_size * *(double *)vector_34.m128_u64));
LABEL_423:
    if (ymmword_2FF3A8.m256_f32[0] != ymmword_2FF3E0.m256_f32[0]) {
        *(double *)&smoothstep_clamped_4 =
            smoothstep_clamped_202f8d(row_alpha_8, current_emote_wheel_clip, value_139, value_140, ymmword_2FF3A8.m256_f32[0]);
        set_flash_property(row_alpha_19, &emote_wheel_shape, "alpha", 5u, smoothstep_clamped_4);
        current_button_glyph_count = button_glyph_count;
        value_141 = 124;
        for (i1 = 0; i1 < current_button_glyph_count; ++i1) {
            if (*((uint8 *)&button_glyph_objects[508] + i1) == 102) {
                set_flash_property(row_alpha_19, (int64)&button_glyph_objects[value_141], "alpha", 5u, smoothstep_clamped_4);
                current_button_glyph_count = button_glyph_count;
            }
            value_141 += 6;
        }
    }
    emotes_int_2ff3a4 = value_156;
    emotes_block_2ff3e0 = emote_wheel_state_values;
    *(uint128 *)&ymmword_2FF3E0.m256_f32[6] = *(uint128 *)&ymmword_2FF3A8.m256_f32[6];
    *(uint128 *)&emotes_int_2ff408 = *(uint128 *)&emote_wheel_fade_amount;
    row_alpha_2 = row_alpha_19;
    amount_25 = 0.0;
    draw_live_overlay_picture(row_alpha_19, &emote_wheel_overlay, 1, &emotes_data_2feaf4, (uint32)emote_wheel_loaded_count, 0, 1920.0,
                              1095.0, 1.0, -1.0);
LABEL_143:
    if (is_emote_wheel_dimming_panel != LOW_INT32(amount_25) > 0 || emotes_int_310498 == 0 && LOW_INT32(amount_25) > 0) {
        is_emote_wheel_dimming_panel = LOW_INT32(amount_25) > 0;
        result = 2 * (uint32)(LOW_INT32(amount_25) > 0);
    LABEL_149:
        emotes_int_311f3c = result;
        if ((is_menu_open || is_menu_hidden_by_layout) && !is_game_input_blocked)
            goto LABEL_162;
        value_30 = 0;
        draw_menu_panel_background(row_alpha_2, 0, 0);
        result = (uint32)menu_frame_counter;
        emotes_int_311f38 = menu_frame_counter;
        if ((*(uint64 *)0x9200000800))
            value_30 = (*(uint64 *)0x9200000800) + 31744LL;
        if (!is_emote_wheel_open || !(*(uint64 *)0x92000008A0) || !value_30 ||
            (result = 0x52554C4258464748LL, *(uint64 *)value_30 != 0x52554C4258464748LL) ||
            (result = AT(uint64, value_30, 8), result != (*(uint64 *)0x9200001008)) || !AT(uint32, value_30, 232) ||
            !AT(uint32, value_30, 328) || AT(uint32, value_30, 404)) {
        LABEL_162:
            emotes_int_311f3c = 0;
        }
    } else {
        result = (uint32)emotes_int_311f3c;
        if (emotes_int_311f3c && (uint32)(menu_frame_counter - emotes_int_311f38) >= 8) {
            result = (uint32)(emotes_int_311f3c - 1);
            goto LABEL_149;
        }
    }
    if (LOW_INT32(amount_25) <= 0) {
        if (emotes_int_310498) {
            wide_9 = 0u;
            wide_7 = 0u;
            wide_8 = 0u;
            wide_5 = 0u;
            wide_6 = 0u;
            hide_unused_button_glyphs(row_alpha_2, 102, &wide_5);
            result = emote_wheel_movie;
            if (emote_wheel_movie == emote_wheel_owner_key) {
                result = is_flash_object_valid(&emote_wheel_root_layer);
                if ((uint32)result)
                    result = set_flash_property(row_alpha_2, &emote_wheel_root_layer, "visible", 2u, 0);
            }
            emotes_int_310498 = 0;
        }
    } else {
        if (emotes_int_310418 && !emotes_int_310490)
            update_tinted_picture(row_alpha_2, &emotes_data_3103d0, &emote_wheel_picture_loader, &emotes_data_310430, &emotes_data_310460,
                                  &emotes_int_310490);
        current_emote_wheel_selected_index_2 = emote_wheel_selected_index;
        current_is_emote_group_mode_on = is_emote_group_mode_on;
        result = (uint32)emotes_int_310498;
        if (emotes_int_310498 != (emote_wheel_selected_index | (LOW32(amount_25) << 16) | ((is_emote_group_mode_on != 0) << 15))) {
            value_151 = LOW32(amount_25) << 16;
            value_148 = emote_wheel_selected_index | (LOW32(amount_25) << 16) | ((is_emote_group_mode_on != 0) << 15);
            value_31 = (uint32)emote_wheel_selected_index >> 4;
            value_147 = (uint32)emote_wheel_selected_index >> 4;
            if (!emotes_int_31049c) {
                current_emote_wheel_selected_index_4 = (uint32)emote_wheel_selected_index;
                value_32 = 2;
                for (i2 = 0; i2 != 8; ++i2)
                    draw_emote_wheel_segment(row_alpha_2, i2, 0);
                value_33 = row_alpha_2;
                shifted_accent_color = get_shifted_accent_color(27);
                theme_opacity = get_theme_opacity(27);
                draw_pill(theme_opacity, 1672.0, 195.0, 496.0, 72.0, value_33, &emote_wheel_ring_layer, shifted_accent_color);
                row_alpha_6 = row_alpha_19;
                for (i3 = 0;; i3 = value_37 + 1) {
                    value_34 = value_32 == 0;
                    value_35 = value_32 - 1;
                    if (value_34)
                        break;
                    set_line_style(row_alpha_6, &emote_wheel_ring_layer, 3.0, 0.32, 0xFFFFFF);
                    shifted_accent_color_2 = get_shifted_accent_color(27);
                    theme_opacity_2 = get_theme_opacity(27);
                    value_126 = i3 == 0;
                    value_36 = 466;
                    vector_34.m128_i32[0] = i3;
                    text = "Party";
                    normalize_vector4_2.m128_i32[0] = value_35;
                    if (value_126) {
                        value_36 = 217;
                        text = "Stop";
                    }
                    draw_filled_round_rect(row_alpha_6, &emote_wheel_ring_layer, theme_opacity_2, (double)(value_36 - 110), 1796.0, 220.0,
                                           228.0, 26.0, shifted_accent_color_2);
                    set_line_style(row_alpha_6, &emote_wheel_ring_layer, 0.0, 0.0, 0);
                    draw_filled_round_rect(row_alpha_6, &emote_wheel_ring_layer, 0.22, (double)(value_36 - 109), 1797.0, 218.0, 154.0, 23.0,
                                           0xFFFFFF);
                    text_7 = (char *)text;
                    value_37 = vector_34.m128_i32[0];
                    value_32 = normalize_vector4_2.m128_i32[0];
                    value_38 = vector_34.m128_i32[0] | 6;
                    value_39 = (uint32)translate_text(text_7);
                    draw_wheel_center_label(row_alpha_6, value_38, value_39, value_36, 1986, 208, 46, "#FFFFFF");
                }
                row_alpha_2 = row_alpha_19;
                draw_filled_circle(row_alpha_19, &emote_wheel_ring_layer, 0.96, 217.0, 1875.0, 55.0, 16738428);
                draw_filled_round_rect(row_alpha_2, &emote_wheel_ring_layer, 1.0, 190.0, 1848.0, 54.0, 54.0, 8.0, 16774905);
                LOW32(result) = emotes_int_310498;
                value_31 = value_147;
                current_emote_wheel_selected_index_2 = current_emote_wheel_selected_index_4;
            }
            value_40 = current_emote_wheel_selected_index_2 & 0xF;
            current_emote_wheel_selected_index_4 = value_40;
            value_41 = value_31 | value_151;
            value_151 |= value_31;
            if (!(uint32)result) {
                set_flash_property(row_alpha_2, &emote_wheel_root_layer, "visible", 2u, 1);
                value_42 = 0;
                wide_9 = 0u;
                wide_7 = 0u;
                wide_8 = 0u;
                wide_5 = 0u;
                wide_6 = 0u;
                vector_34.m128_u64[0] = (uint64)&emotes_data_2c4904;
                while (value_42 != 3) {
                    value_43 = 466;
                    value_44 = 2090;
                    button_icon_index = get_button_icon_index(row_alpha_2, emotes_data_2c4900[value_42], 102, (int64 *)&wide_5);
                    if (value_42 == 1)
                        value_43 = 217;
                    if (!value_42) {
                        value_44 = 143;
                        value_43 = 1920;
                    }
                    if (button_icon_index < 0)
                        text_8 = (char *)&emotes_data_2c4904 + *(int *)vector_34.m128_u64[0];
                    else
                        LOW32(text_8) = 0;
                    draw_wheel_center_label(row_alpha_2, value_42 | 8, (uint32)text_8, value_43, value_44, 214, 40, "#FFFFFF");
                    if (button_icon_index >= 0) {
                        normalize_vector4_2.m128_u64[0] = (uint64)&button_glyph_objects[6 * (uint32)button_icon_index + 124];
                        invoke_flash_method(row_alpha_19, &button_glyph_container, "addChild", normalize_vector4_2.m128_i64[0], 1u);
                        row_alpha_2 = row_alpha_19;
                        place_row_glyph(row_alpha_19, normalize_vector4_2.m128_i64[0],
                                        (char *)&button_glyph_objects[508] + (uint32)button_icon_index, 102, (double)(value_43 - 34),
                                        (double)(value_44 - 34), 1.0625);
                        *((uint64 *)&wide_5 + 1) |= 1LL << button_icon_index;
                    }
                    vector_34.m128_u64[0] += 4LL;
                    ++value_42;
                }
                hide_unused_button_glyphs(row_alpha_2, 102, &wide_5);
                value_31 = value_147;
                LOW32(value_40) = current_emote_wheel_selected_index_4;
                value_41 = value_151;
            }
            value_146 = value_40 - 1;
            if (emotes_int_31049c == value_41) {
                value_45 = 8 * value_31;
            } else {
                invoke_flash_method(row_alpha_2, &emote_wheel_second_segment_layer, "clear", 0, 0);
                value_46 = 0;
                value_156 = 8 * value_31;
                emote_count_5 = LOW32(amount_25);
                while (value_46 != 8) {
                    value_47 = value_156 | value_46;
                    value_152 = value_46;
                    value_48 = (uint32)emotes_data_2413a0[value_46];
                    value_49 = ((uint8)value_46 + 6) & 7;
                    value_50 = (uint32)emotes_data_2413a0[value_49];
                    vector_13 = (Vec128)(uint32)value_48;
                    vector_13.m128i_i32[1] = emotes_data_2413a0[value_49];
                    vector_34 = (Vec128)v_paddd(vector_13, (Vec128)emotes_block_241bc0);
                    if ((value_156 | value_46) >= emote_count_5) {
                        row_alpha_2 = row_alpha_19;
                        set_line_style(row_alpha_19, &emote_wheel_second_segment_layer, 4.0, 0.95, 0xFFFFFF);
                        *(uint64 *)&amount_13 = *(uint128 *)&PUT_DOWN(v_cvtdq2pd((Vec128)v_permilps((Vec128)vector_34, 85)));
                        draw_line(row_alpha_2, &emote_wheel_second_segment_layer, (double)((int)value_48 + 1901), amount_13,
                                  (double)((int)value_48 + 1939), amount_13);
                        *(uint64 *)&row_alpha_7 = *(uint128 *)&PUT_DOWN(v_cvtdq2pd((Vec128)vector_34.m128_u64[0]));
                        draw_line(row_alpha_2, &emote_wheel_second_segment_layer, row_alpha_7, (double)((int)value_50 + 1076), row_alpha_7,
                                  (double)((int)value_50 + 1114));
                        set_line_style(row_alpha_2, &emote_wheel_second_segment_layer, 0.0, 0.0, 0);
                        LOW32(text_9) = 0;
                        value_60 = value_50;
                    } else {
                        value_154 = value_50;
                        LOW32(amount_23) = has_entry_flag(value_47);
                        emote_clip_data = get_emote_clip_data(emote_table, value_47, 0);
                        value_51 = AT(uint32, emote_clip_data, 12);
                        value_52 = emote_clip_data + 32LL * AT(uint32, emote_clip_data, 16);
                        vector_33 = v_cvtdq2ps(vector_34);
                        value_53 = 1;
                        value_155 = value_48;
                        LOW32(value_149) = value_51;
                        value_150 = value_52;
                        amount_24 = -1.0;
                        while (value_53 != 5) {
                            LOW32(value_153) = value_53;
                            value_145 = 0;
                            *(uint64 *)buffer_2 = 0;
                            *(uint64 *)buffer_1 = 0;
                            amount_5 = 0.0;
                            pointer_2 = &vector_30.m256_f32[2];
                            memset(&vector_32, 0, sizeof(vector_32));
                            memset(&vector_31, 0, sizeof(vector_31));
                            memset(&vector_30, 0, sizeof(vector_30));
                            value_54 = value_52 + 1068LL * (value_51 * value_53 / 5u) + 80;
                            for (i4 = 1; i4 != 13; ++i4) {
                                vector_34.m128_f32[0] = amount_5;
                                normalize_vector4_2 = *(Vec128 *)(value_54 + 16 * (uint32)emotes_data_2c4910[3 * i4 - 2]);
                                dot_product_4d_2 = dot_product_4d(normalize_vector4_2, normalize_vector4_2);
                                if (dot_product_4d_2 <= 0.89999998 || dot_product_4d_2 >= 1.1) {
                                    LOW32(value_48) = value_155;
                                    value_60 = value_154;
                                    goto LABEL_229;
                                }
                                *(uint64 *)&vector_14.m128d_f64[1] = normalize_vector4_2.m128_u64[1];
                                vector_14.m128d_f64[0] =
                                    rotate_vector_by_quaternion(*(double *)normalize_vector4_2.m128_u64, AS_DOUBLE(1065353216));
                                *(float *)&value_55 = 9.0;
                                amount_6 = (float)(*(float *)vector_14.m128d_f64 * 0.91000003) +
                                           (float)(*((float *)vector_14.m128d_f64 + 1) * 0.41499999);
                                if (i4 != 11)
                                    *(float *)&value_55 = 0.0;
                                amount_7 = -9.0;
                                pointer_3 = &emotes_data_2c4910[3 * i4];
                                value_56 = *(pointer_3 - 3);
                                amount_8 = (float)*(pointer_3 - 1);
                                if (i4 != 9)
                                    amount_7 = *(float *)&value_55;
                                amount_9 = *(float *)v_shufpd(vector_14, vector_14, 1).m128d_f64;
                                amount_10 = vector_34.m128_f32[0];
                                vector_30.m256_f32[2 * i4] =
                                    amount_7 + (float)((float)(amount_8 * amount_6) + vector_30.m256_f32[2 * value_56]);
                                amount_11 = vector_30.m256_f32[2 * value_56 + 1] - (float)(amount_9 * amount_8);
                                value_57 = 0;
                                vector_30.m256_f32[2 * i4 + 1] = amount_11;
                                while (value_57 != 2) {
                                    value_58 = LOW32(pointer_2[value_57]);
                                    if (*(float *)&buffer_2[value_57] > *(float *)&value_58)
                                        buffer_2[value_57] = value_58;
                                    if (*(float *)&value_58 > *(float *)&buffer_1[value_57])
                                        buffer_1[value_57] = value_58;
                                    ++value_57;
                                }
                                pointer_2 += 2;
                                amount_5 = amount_10 + (float)((float)(amount_6 * amount_6) + (float)(amount_9 * amount_9));
                            }
                            vector_15 = (Vec128)buffer_1[0];
                            vector_16 = (Vec128)buffer_2[0];
                            LOW32(value_48) = value_155;
                            value_51 = value_149;
                            value_52 = value_150;
                            amount_12 = (float)((float)(*(float *)buffer_1 - *(float *)buffer_2) * 0.025) + amount_5;
                            if (amount_24 < amount_12) {
                                vector_15.m128_i32[1] = buffer_2[1];
                                vector_16.m128_i32[1] = buffer_1[1];
                                vector_17.m128_i32[0] = -1090519040;
                                vector_17.m128_i32[1] = -1090519040;
                                vector_17.m128_i32[2] = -1090519040;
                                vector_17.m128_i32[3] = -1090519040;
                                value_59 = 0;
                                vector_18 = v_addps(vector_15, vector_16);
                                while (value_59 != 13) {
                                    *((uint64 *)&wide_5 + value_59) =
                                        v_fmadd231ps(v_addps((Vec128) * (uint64 *)&vector_30.m256_f32[2 * value_59], vector_33), vector_18,
                                                     vector_17)
                                            .m128_u64[0];
                                    ++value_59;
                                }
                                amount_24 = amount_12;
                            }
                            value_53 = value_153 + 1;
                        }
                        value_62 = 0;
                        *(double *)normalize_vector4_2.m128_u64 = *(float *)&wide_6;
                        *(double *)vector_33.m128_u64 = *((float *)&wide_6 + 1);
                        while (1) {
                            value_60 = value_154;
                            if (value_62 == 2)
                                break;
                            vector_34.m128_i32[0] = value_62;
                            shifted_accent_color_3 = 16775666;
                            pointer_4 = emotes_data_2c4910;
                            if (!value_62)
                                shifted_accent_color_3 = 2169899;
                            value_63 = 9 * (value_62 == 0);
                            value_64 = 1;
                            while (value_64 != 13) {
                                value_65 = 28;
                                switch ((int)value_64) {
                                case 1:
                                    goto LABEL_241;
                                case 2:
                                    goto LABEL_243;
                                case 3:
                                case 9:
                                    value_65 = 4 * (value_64 == 9) + 14;
                                LABEL_241:
                                    set_line_style(row_alpha_19, &emote_wheel_second_segment_layer, (double)(value_63 + value_65), 1.0,
                                                   shifted_accent_color_3);
                                    goto LABEL_242;
                                default:
                                LABEL_242:
                                    draw_line(row_alpha_19, (int64)&emote_wheel_second_segment_layer, *((float *)&wide_5 + 2 * *pointer_4),
                                              *((float *)&wide_5 + 2 * *pointer_4 + 1), *((float *)&wide_5 + 2 * value_64),
                                              *((float *)&wide_5 + 2 * value_64 + 1));
                                LABEL_243:
                                    ++value_64;
                                    pointer_4 += 3;
                                    break;
                                }
                            }
                            value_66 = row_alpha_19;
                            set_line_style(row_alpha_19, &emote_wheel_second_segment_layer, 0.0, 0.0, 0);
                            draw_filled_circle(value_66, &emote_wheel_second_segment_layer, 1.0, *(double *)normalize_vector4_2.m128_u64,
                                               *(double *)vector_33.m128_u64, (double)value_63 * 0.5 + 17.0, shifted_accent_color_3);
                            LOW32(value_48) = value_155;
                            value_62 = vector_34.m128_i32[0] + 1;
                        }
                    LABEL_229:
                        row_alpha_2 = row_alpha_19;
                        if (amount_23 == 0.0) {
                            LOW32(text_9) = 0;
                        } else {
                            draw_filled_circle(row_alpha_19, &emote_wheel_second_segment_layer, 0.9, (double)((int)value_48 + 2005),
                                               (double)(value_60 + 1168), 26.0, 1459273);
                            value_60 = value_154;
                            text_9 = "W";
                        }
                    }
                    value_61 = value_152;
                    draw_wheel_center_label(row_alpha_2, value_152 + 11, (uint32)text_9, value_48 + 2005, value_60 + 1168, 56, 38,
                                            "#73FFE2");
                    value_46 = value_61 + 1;
                }
                value_45 = value_156;
                emotes_int_31049c = value_151;
            }
            invoke_flash_method(row_alpha_2, &emote_wheel_segment_layer, "clear", 0, 0);
            value_156 = (uint32)(value_146 + value_45);
            value_67 = (uint32)current_emote_wheel_selected_index_4 != 0 && (int)value_156 < LOW_INT32(amount_25);
            if (value_67)
                draw_emote_wheel_segment(row_alpha_2, value_146, 1);
            value_68 = 1964;
            shifted_accent_color_4 = 204;
            if (!current_is_emote_group_mode_on) {
                value_68 = 1672;
                shifted_accent_color_4 = 292;
            }
            draw_pill(1.0, (double)value_68, 195.0, (double)shifted_accent_color_4, 72.0, row_alpha_2, &emote_wheel_segment_layer,
                      0xFFFFFF);
            if (!emotes_int_310498 || ((value_148 ^ emotes_int_310498) & 0x8000u) != 0) {
                value_69 = (uint32)translate_text("Emotes");
                text_10 = "#101019";
                text_11 = "#FFFFFF";
                if (!current_is_emote_group_mode_on) {
                    text_11 = "#101019";
                    text_10 = "#FFFFFF";
                }
                value_70 = row_alpha_19;
                draw_wheel_center_label(row_alpha_19, 4, value_69, 1818, 231, 262, 50, text_11);
                value_71 = (uint32)translate_text("Party");
                draw_wheel_center_label(value_70, 5, value_71, 2066, 231, 180, 50, text_10);
            }
            emotes_int_310498 = value_148;
            if (value_67) {
                value_72 = value_156;
                vector_34.m128_u64[0] = (uint64)get_entry_name((uint32)value_156);
                has_entry_flag_2 = has_entry_flag(value_72);
                value_73 = value_147;
                if (has_entry_flag_2) {
                    text_12 = "Walk";
                    goto LABEL_261;
                }
            } else {
                text_13 = translate_text("VI-Emotes");
                value_73 = value_147;
                vector_34.m128_u64[0] = (uint64)text_13;
            }
            text_12 = "Party";
            if (!current_is_emote_group_mode_on)
                text_12 = "Emotes";
        LABEL_261:
            text_14 = translate_text(text_12);
            append_string_2 = append_string(&wide_5, text_14);
            append_string_3 = append_string(append_string_2, "   ");
            append_number_2 = append_number(append_string_3, value_73 + 1);
            append_string_4 = append_string(append_number_2, " / ");
            result = (int64)append_number(append_string_4, (uint32)(LOW32(amount_25) + 7) >> 3);
            value_74 = row_alpha_19;
            for (i5 = 0; i5 != 4; i5 += 2) {
                text_15 = "#FFFFFF";
                text_16 = "#D5D0D6";
                value_75 = i5 == 0;
                if (!i5) {
                    text_15 = "#12101A";
                    text_16 = "#12101A";
                }
                value_76 = 4 * value_75 + 1920;
                value_77 = 4 * value_75 + 1107;
                draw_wheel_center_label(value_74, i5, vector_34.m128_i32[0], value_76, 4 * value_75 + 1026, 732, 75, text_15);
                draw_wheel_center_label(value_74, i5 + 1, (uint32)&wide_5, value_76, value_77, 680, 54, text_16);
                result = value_143;
            }
        }
    }
    return result;
}
#endif

// Draws the curved segment shapes of the wheel from an angle table.
double draw_emote_wheel_segment(int64 row_alpha, int arg_1, int arg_2) {
    int128 wide_1, wide_2, wide_3, wide_4;
    double amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, result, amount_7, amount_8, amount_9, amount_10, amount_11,
        amount_12, amount_13;
    double amount_14, amount_15, amount_16;
    int64 value_1, value_3, i, value_8, value_9, value_10;
    uint64 value_2;
    int value_4, value_7;
    uint32 value_5, value_6;
    double *pointer_1;
    void *current_emote_wheel_segment_layer;
    uint128 buffer_1[49];
    double buffer_2[3];

    amount_1 = emotes_data_244c00[arg_1];
    *((uint64 *)&wide_2 + 1) = *((uint64 *)&wide_1 + 1);
    *(double *)&wide_2 = emotes_data_244c00[((uint8)arg_1 + 2) & 7];
    *(double *)&wide_3 = -*(double *)&wide_2;
    value_1 = 48;
    pointer_1 = (double *)buffer_1 + 1;
    value_2 = 0;
    while (value_1 != -1) {
        value_3 = 0;
        value_4 = value_2;
        if (value_2 >= 0x19)
            value_4 = value_1;
        LOW8(value_3) = value_2++ >= 0x19;
        --value_1;
        amount_2 = (double)emotes_data_2c4940[2 * value_4] * emotes_data_241220[value_3];
        amount_3 = (double)emotes_data_2c4940[2 * value_4 + 1] * 0.1;
        *(pointer_1 - 1) = *(double *)&wide_2 * amount_2 + amount_1 * amount_3 + 1920.0;
        *pointer_1 = amount_1 * amount_2 + *(double *)&wide_3 * amount_3 + 1095.0;
        pointer_1 += 2;
    }
    current_emote_wheel_segment_layer = &emote_wheel_segment_layer;
    amount_16 = amount_1;
    wide_4 = wide_2;
    *((uint64 *)&wide_3 + 1) = *((uint64 *)&wide_1 + 1) ^ 0x8000000000000000LL;
    *(uint128 *)buffer_2 = wide_3;
    if (!arg_2)
        current_emote_wheel_segment_layer = &emote_wheel_ring_layer;
    value_5 = 8 * (arg_2 == 0);
    set_line_style(row_alpha, current_emote_wheel_segment_layer, *(double *)((char *)&emotes_data_241130 + value_5),
                   *(double *)((char *)&emotes_data_241020 + value_5), 0xFFFFFF);
    fill_polygon(row_alpha, current_emote_wheel_segment_layer, *(double *)((char *)&emotes_data_240de0 + value_5), 0xFFFFFF, buffer_1,
                 0x31u);
    value_6 = 0;
    set_line_style(row_alpha, current_emote_wheel_segment_layer, 0.0, 0.0, 0);
    amount_4 = buffer_2[0];
    amount_5 = *(double *)&wide_4;
    amount_6 = amount_16;
    result = 0.0;
    if (arg_2) {
        while (value_6 != 18) {
            amount_7 = result / 18.0;
            amount_15 = result;
            amount_8 = result / 18.0 * 50.0 + 550.0;
            amount_9 = (amount_7 * -0.52 + 1.0) * 116.0;
            amount_10 = (1.0 - amount_7) * 156.0 + 9.0;
            value_7 = -7;
            for (i = 8; i != 248; i += 16) {
                amount_11 = (double)value_7++;
                amount_12 = amount_11 / 7.0;
                amount_13 = amount_9 * amount_12 + amount_8;
                amount_14 =
                    amount_10 * (1.0 - amount_12 * amount_12) * (amount_12 * (amount_12 * 0.4) + 1.0) + amount_13 * -0.41421356 + 10.0;
                *(double *)((char *)&value_10 + i) = amount_5 * amount_14 + amount_6 * amount_13 + 1920.0;
                *(double *)((char *)buffer_1 + i) = amount_6 * amount_14 + amount_4 * amount_13 + 1095.0;
            }
            value_8 = 0;
            value_9 = 16729739;
            if (value_6 < 5)
                value_9 = 16775672;
            LOW8(value_8) = value_6 < 5;
            buffer_1[15] = buffer_1[0];
            fill_polygon(row_alpha, current_emote_wheel_segment_layer, emotes_data_240ea0[value_8], value_9, buffer_1, 0x10u);
            amount_4 = buffer_2[0];
            amount_5 = *(double *)&wide_4;
            amount_6 = amount_16;
            ++value_6;
            result = amount_15 + 1.0;
        }
    }
    return result;
}

// Shows an upper case centred label, shrunk to fit its width.
int64 draw_wheel_center_label(int64 row_alpha, int arg_1, int64 text, int arg_2, int arg_3, int64 arg_4, int arg_5, int64 text_2) {
    int value_1, value_3, value_5;
    int64 result, text_3, value_4;
    char value_2;
    double set_text_field_2, amount_1, amount_2, amount_3;
    int64 *row_label_object;
    char *text_1;
    char buffer_1[152];
    char buffer_2[8];

    value_5 = arg_3;
    value_4 = arg_4;
    row_label_object = &emote_wheel_movie[6 * arg_1 + 37];
    value_1 = 2;
    result = set_flash_property(row_alpha, row_label_object, "visible", 2u, text != 0);
    if (text) {
        text_3 = text;
        LOW32(amount_3) = arg_2;
        text_1 = buffer_1;
        copy_utf8_string(buffer_1, buffer_2, text_3);
        while (1) {
            value_2 = *text_1;
            if (!*text_1)
                break;
            if ((uint8)(value_2 - 97) <= 0x19u)
                *text_1 = value_2 - 32;
            ++text_1;
        }
        result = (uint32)(value_4 - 6);
        amount_3 = (double)(int)(LOW32(amount_3) - ((uint32)value_4 >> 1));
        value_3 = value_4 - 8;
        amount_1 = (double)(int)value_4;
        amount_2 = (double)(int)result;
        while (value_1-- != 0) {
            build_html_text((uint8 *)menu_html_text_buffer, menu_html_text_buffer + 1000, "center", 0x1Eu, arg_5, text_2);
            set_text_field_2 = set_text_field(row_alpha, row_label_object, (uint8 *)menu_html_text_buffer, amount_3, amount_1,
                                              (double)(value_5 - arg_5), (double)(2 * arg_5));
            result = get_flash_number_member(row_alpha, row_label_object, "textWidth");
            if (set_text_field_2 <= amount_2 || set_text_field_2 >= 10000.0)
                break;
            arg_5 = (int)((double)(value_3 * arg_5) / set_text_field_2);
            result = 20;
            if (arg_5 < 21)
                arg_5 = 20;
        }
    }
    return result;
}

extern Vec256 ymmword_2FF3A8;

// Hides the wheel's picture overlay and button icon and clears its state.
int64 hide_wheel_overlay(int64 row_alpha) {
    int64 result;
    uint8 buffer_1[96];

    result =
        draw_live_overlay_picture(row_alpha, &emote_wheel_overlay, 0, 0, 0, 0, AS(vec_f4, 0.0), AS(vec_f4, 0.0), AS(vec_f4, 1.0), -1.0);
    if (is_emote_overlay_shown) {
        memset(buffer_1, 0, 80);
        LOW8(result) = hide_unused_button_glyphs(row_alpha, 102, buffer_1);
        is_emote_overlay_shown = 0;
    }
    *(uint128 *)&ymmword_2FF3A8.m256_f32[6] = 0u;
    *(uint128 *)&emote_wheel_fade_amount = 0u;
    *(uint128 *)ymmword_2FF3A8.m256_f32 = 0u;
    *(uint128 *)&ymmword_2FF3A8.m256_f32[4] = 0u;
    return result;
}

// Destroys the wheel overlay objects and frees its pending textures.
int64 release_wheel_textures(int64 arg_1) {
    uint64 cpu_timestamp;
    int64 value_1, result, value_3;
    uint32 value_2;

    if (has_emote_wheel_textures)
        destroy_overlay_objects(arg_1, &emote_wheel_overlay);
    LOW32(cpu_timestamp) = emote_wheel_picture_set;
    if (!emote_wheel_picture_set)
        cpu_timestamp = read_cpu_timestamp() >> 21;
    value_1 = 0;
    value_2 = ((int)cpu_timestamp + 1) % 0x7918u;
    result = ((int)cpu_timestamp + 1) / 0x7918u;
    emote_wheel_picture_set = value_2;
    while (value_1 != 22) {
        value_3 = atomic_exchange(&emote_wheel_textures[value_1], 0);
        if (value_3)
            result = call_object_method_24(value_3);
        ++value_1;
    }
    is_emote_wheel_drawn = 0;
    return result;
}

// Reads the emote_icons data and paints an icon into pixels. Careful: this C does not know where the original
// gets ymm4, ymm5 from; the ELF uses the exact code.
int64 render_emote_icon(uint32 arg_1, uint32 arg_2) {
    Vec128 vector_1, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12;
    uint32 value_1, value_5, value_7, value_15, value_26, value_31, value_34;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22;
    int64 value_2, value_3, value_4, texture_data_buffer, wheel_texture_data, value_6, wheel_texture_data_2, value_9, value_10, value_11,
        value_12, value_13, value_14, value_16;
    int64 value_18, value_22, value_24, value_25, value_27, value_28, j, value_30, value_32, value_33, value_35, value_36, value_37,
        current_emote_table;
    int64 value_38;
    int emote_count, hash_string_fnv_2, hash_string_fnv_3, value_20, value_21, value_23;
    uint64 value_8, i, value_19, value_29;
    Vec256 vector_2, vector_3, vector_4, vector_35, vector_36;
    Vec256 vector_5, vector_6, vector_13, vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22,
        vector_23, vector_24;
    Vec256 vector_25, vector_26, vector_27, vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_38;
    int32 value_17;
    float amount_1, amount_2, amount_3, amount_4, amount_5;
    Vec128 vector_37;
    uint64 *data_file_entry;
    uint64 *data_file_entry_2;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint64 *data_file_entry_3;
    uint32 *pointer_4;
    int64 *pointer_5;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_15);
    memset_zero(vector_16);
    value_1 = 0;
    data_file_entry = (uint64 *)get_data_file_entry("emote_icons", 0, (int *)&value_31);
    if (data_file_entry) {
        value_32 = value_31;
        if (value_31 >= 8) {
            data_file_entry_2 = data_file_entry;
            if (!(uint32)memcmp(data_file_entry, "EIC1", 4u) && *((uint32 *)data_file_entry_2 + 1) <= ((int)value_32 - 8) / 0xCu)
                goto LABEL_10;
        }
        goto LABEL_9;
    }
    if ((uint32)find_data_entry_index("emote_icons") == -1 || data_file_error_code) {
        value_32 = value_31;
    LABEL_9:
        data_file_entry_2 = 0;
    LABEL_10:
        LOW32(wide_1) = 0xFFFFFF;
        DWORD1(wide_1) = 0xFFFFFF;
        DWORD2(wide_1) = 0xFFFFFF;
        HIGH32(wide_1) = 0xFFFFFF;
        LOW32(wide_2) = 0xFFFFFF;
        DWORD1(wide_2) = 0xFFFFFF;
        DWORD2(wide_2) = 0xFFFFFF;
        HIGH32(wide_2) = 0xFFFFFF;
        data_file_entry_3 = data_file_entry_2;
        value_36 = arg_2;
        value_2 = 8 * arg_2;
        current_emote_table = emote_table;
        value_37 = emote_table + 16;
        pointer_1 = data_file_entry_2 + 1;
        value_3 = long_3104a8;
        pointer_4 = pointer_1;
        value_35 = arg_1;
        pointer_5 = &emote_wheel_textures[arg_1];
        value_4 = 0;
        vector_37 = v_pbroadcastw((Vec128)0xFFFEu);
        *(uint128 *)vector_38.m256_f32 = wide_1;
        *(uint128 *)&vector_38.m256_f32[4] = wide_2;
        while (1) {
            if (value_4 == 8) {
                *((uint32 *)&emote_wheel_textures[29] + value_35) = value_36;
                return 1;
            }
            value_38 = value_4;
            texture_data_buffer = get_texture_data_buffer(pointer_5[2 * value_4 + 6], 224, 0xE0u, &value_34);
            emote_count = get_emote_count();
            value_33 = value_2;
            if (value_2 >= emote_count)
                wheel_texture_data = 0;
            else
                wheel_texture_data = get_wheel_texture_data(current_emote_table, value_2);
            wide_3 = *(uint128 *)vector_38.m256_f32;
            wide_4 = *(uint128 *)&vector_38.m256_f32[4];
            if (!texture_data_buffer)
                goto LABEL_69;
            value_5 = value_34;
            value_6 = 0;
            wheel_texture_data_2 = wheel_texture_data;
            value_7 = 0;
            while (value_6 != 224) {
                value_8 = 0;
                value_9 = texture_data_buffer + value_7;
                while (value_8 < 0xE0) {
                    if (wheel_texture_data) {
                        vector_2 = v256_pmovzxbw(AT(Vec128, wheel_texture_data_2, value_8));
                        vector_3 = v256_pslld(v256_pmovzxwd(*(Vec128 *)vector_2.m256i_i8), 24);
                        vector_4 = v256_pslld(v256_pmovzxwd(*(Vec128 *)&vector_2.m256i_u64[2]), 24);
                        *(uint64 *)&wide_7 = vector_3.m256i_i64[0] | wide_3;
                        *((uint64 *)&wide_7 + 1) = vector_3.m256i_i64[1] | *((uint64 *)&wide_3 + 1);
                        *(uint64 *)&wide_8 = vector_3.m256i_i64[2] | wide_4;
                        *((uint64 *)&wide_8 + 1) = vector_3.m256i_i64[3] | *((uint64 *)&wide_4 + 1);
                        wide_5 = wide_7;
                        wide_6 = wide_8;
                        *(uint64 *)&wide_11 = vector_4.m256i_i64[0] | wide_3;
                        *((uint64 *)&wide_11 + 1) = vector_4.m256i_i64[1] | *((uint64 *)&wide_3 + 1);
                        *(uint64 *)&wide_12 = vector_4.m256i_i64[2] | wide_4;
                        *((uint64 *)&wide_12 + 1) = vector_4.m256i_i64[3] | *((uint64 *)&wide_4 + 1);
                        wide_9 = wide_11;
                        wide_10 = wide_12;
                    } else {
                        wide_5 = wide_3;
                        wide_6 = wide_4;
                        wide_9 = wide_3;
                        wide_10 = wide_4;
                    }
                    *(uint128 *)(value_9 + 4 * value_8) = wide_5;
                    *(uint128 *)(value_9 + 4 * value_8 + 16) = wide_6;
                    *(uint128 *)(value_9 + 4 * value_8 + 32) = wide_9;
                    *(uint128 *)(value_9 + 4 * value_8 + 48) = wide_10;
                    value_8 += 16LL;
                }
                ++value_6;
                value_7 += value_5;
                wheel_texture_data_2 += 224;
            }
            if (!data_file_entry_3 || wheel_texture_data || value_33 >= (int)get_emote_count())
                goto LABEL_69;
            hash_string_fnv_2 = hash_string_fnv((uint8 *)(value_37 + (value_33 << 7)));
            hash_string_fnv_3 = hash_string_fnv("note");
            pointer_2 = pointer_4;
            pointer_3 = 0;
            value_10 = *((uint32 *)data_file_entry_3 + 1);
            while (value_10-- != 0) {
                if (*pointer_2 == hash_string_fnv_2)
                    goto LABEL_31;
                if (!pointer_3) {
                    if (*pointer_2 == hash_string_fnv_3) {
                    LABEL_31:
                        pointer_3 = pointer_2;
                        goto LABEL_35;
                    }
                    pointer_3 = 0;
                }
            LABEL_35:
                pointer_2 += 3;
            }
            LOW32(wide_13) = 1091567616;
            DWORD1(wide_13) = 1091567616;
            DWORD2(wide_13) = 1091567616;
            HIGH32(wide_13) = 1091567616;
            LOW32(wide_14) = 1091567616;
            DWORD1(wide_14) = 1091567616;
            DWORD2(wide_14) = 1091567616;
            HIGH32(wide_14) = 1091567616;
            vector_5.m256_f32[0] = 1.0;
            vector_5.m256_f32[1] = 1.0;
            vector_5.m256_f32[2] = 1.0;
            vector_5.m256_f32[3] = 1.0;
            vector_5.m256_f32[4] = 1.0;
            vector_5.m256_f32[5] = 1.0;
            vector_5.m256_f32[6] = 1.0;
            vector_5.m256_f32[7] = 1.0;
            *(uint128 *)vector_6.m256_f32 = 0u;
            *(uint64 *)&vector_6.m256_f32[4] = 0;
            *(uint64 *)&vector_6.m256_f32[6] = 0;
            if (pointer_3 && (value_11 = (uint32)pointer_3[1], (uint32)value_32 >= (uint32)value_11)) {
                value_12 = (uint32)pointer_3[2];
                if ((int)value_12 - 1 >= (uint32)(value_32 - value_11) >> 2) {
                    value_12 = 0;
                    value_11 = 0;
                }
            } else {
                value_12 = 0;
                value_11 = 0;
            }
            for (i = 0; i < 0x4000; i += 16LL) {
                *(uint128 *)(value_3 + 4 * i + 32) = wide_13;
                *(uint128 *)(value_3 + 4 * i + 48) = wide_14;
                *(uint128 *)(value_3 + 4 * i) = wide_13;
                *(uint128 *)(value_3 + 4 * i + 16) = wide_14;
            }
            value_13 = (int64)data_file_entry_3 + value_11;
            value_14 = 0;
            while (value_14 != value_12) {
                value_15 = *(uint16 *)(value_13 + 4 * value_14);
                value_16 = value_14;
                *(float *)&value_17 = 4.8000002;
                if ((value_15 & 1) != 0) {
                    *(float *)&value_17 = 6.0;
                    ++value_14;
                    if (value_16 + 1 != value_12) {
                        *(float *)&value_17 = 6.0;
                        if ((*(uint8 *)(value_13 + 4 * value_16 + 4) & 1) == 0)
                            continue;
                    }
                }
                vector_7 = (Vec128)value_15;
                vector_8.m128_i32[0] = 1016699290;
                vector_8.m128_i32[1] = 1016699290;
                vector_8.m128_i32[2] = 1016699290;
                vector_8.m128_i32[3] = 1016699290;
                wide_15 = 0x3F800000u;
                value_18 = (uint32)value_16 - ((value_15 & 1) == 0);
                amount_1 = (float)(0.018750001 * (float)*(int16 *)(value_13 + 4 * value_18 + 2)) + 6.3999977;
                vector_9 = v_cvtdq2ps((Vec128)v_pmovsxwd(
                    (Vec128)(*(uint128 *)&PUT_DOWN(v_pinsrw((Vec128)vector_7, (Vec128) * (uint16 *)(value_13 + 4 * value_18), 1)) &
                             *(uint128 *)&vector_37)));
                vector_7.m128_i32[0] = 1087163592;
                vector_7.m128_i32[1] = 1087163592;
                vector_7.m128_i32[2] = 1087163592;
                vector_7.m128_i32[3] = 1087163592;
                vector_10 = vector_1;
                value_19 = v_fmadd213ps(vector_9, vector_8, vector_7).m128_u64[0];
                vector_10.m128_f32[0] = (float)(0.018750001 * (float)*(int16 *)(value_13 + 4 * value_16 + 2)) + 6.3999977;
                vector_11 = vector_10;
                vector_11.m128_f32[0] = vector_10.m128_f32[0] - amount_1;
                vector_12 = vector_11;
                vector_13.m256_f32[0] = vector_10.m128_f32[0] - amount_1;
                vector_13.m256_f32[1] = vector_10.m128_f32[0] - amount_1;
                vector_13.m256_f32[2] = vector_10.m128_f32[0] - amount_1;
                vector_13.m256_f32[3] = vector_10.m128_f32[0] - amount_1;
                vector_13.m256_f32[4] = vector_10.m128_f32[0] - amount_1;
                vector_13.m256_f32[5] = vector_10.m128_f32[0] - amount_1;
                vector_13.m256_f32[6] = vector_10.m128_f32[0] - amount_1;
                vector_13.m256_f32[7] = vector_10.m128_f32[0] - amount_1;
                vector_12.m128_f32[0] = (float)((float)(*(float *)&value_19 - *((float *)&value_19 + 1)) *
                                                (float)(*(float *)&value_19 - *((float *)&value_19 + 1))) +
                                        (float)(vector_11.m128_f32[0] * vector_11.m128_f32[0]);
                vector_14.m256_f32[0] = *(float *)&value_19 - *((float *)&value_19 + 1);
                vector_14.m256_f32[1] = *(float *)&value_19 - *((float *)&value_19 + 1);
                vector_14.m256_f32[2] = *(float *)&value_19 - *((float *)&value_19 + 1);
                vector_14.m256_f32[3] = *(float *)&value_19 - *((float *)&value_19 + 1);
                vector_14.m256_f32[4] = *(float *)&value_19 - *((float *)&value_19 + 1);
                vector_14.m256_f32[5] = *(float *)&value_19 - *((float *)&value_19 + 1);
                vector_14.m256_f32[6] = *(float *)&value_19 - *((float *)&value_19 + 1);
                vector_14.m256_f32[7] = *(float *)&value_19 - *((float *)&value_19 + 1);
                *(float *)&wide_15 = 1.0 / vector_12.m128_f32[0];
                wide_16 = wide_15 & *(uint128 *)&PUT_DOWN(v_cmpltss((Vec128)0, vector_12));
                amount_2 = (float)(minf(*((float *)&value_19 + 1), *(float *)&value_19) - *(float *)&value_17) + -1.0;
                value_20 = (int)(float)((float)(*(float *)&value_17 + maxf(*(float *)&value_19, *((float *)&value_19 + 1))) + 2.0);
                value_21 = (int)(float)((float)(minf(amount_1, vector_10.m128_f32[0]) - *(float *)&value_17) + -1.0);
                LOW32(vector_15.m256_f32[0]) = value_17;
                LOW32(vector_15.m256_f32[1]) = value_17;
                LOW32(vector_15.m256_f32[2]) = value_17;
                LOW32(vector_15.m256_f32[3]) = value_17;
                LOW32(vector_15.m256_f32[4]) = value_17;
                LOW32(vector_15.m256_f32[5]) = value_17;
                LOW32(vector_15.m256_f32[6]) = value_17;
                LOW32(vector_15.m256_f32[7]) = value_17;
                amount_3 = (float)(*(float *)&value_17 + maxf(vector_10.m128_f32[0], amount_1)) + 2.0;
                value_22 = value_21 & (uint32) ~(value_21 >> 31);
                if (value_20 >= 128)
                    value_20 = 128;
                value_23 = (int)amount_3;
                LOW32(vector_16.m256_f32[0]) = wide_16;
                LOW32(vector_16.m256_f32[1]) = wide_16;
                LOW32(vector_16.m256_f32[2]) = wide_16;
                LOW32(vector_16.m256_f32[3]) = wide_16;
                LOW32(vector_16.m256_f32[4]) = wide_16;
                LOW32(vector_16.m256_f32[5]) = wide_16;
                LOW32(vector_16.m256_f32[6]) = wide_16;
                LOW32(vector_16.m256_f32[7]) = wide_16;
                if ((int)amount_3 >= 128)
                    value_23 = 128;
                value_24 = value_3 + (value_22 << 9);
                while (value_22 < value_23) {
                    if (value_22 < 0) {
                        amount_5 = (float)(((uint64)value_22 >> 1) | value_22 & 1);
                        amount_4 = amount_5 + amount_5;
                    } else {
                        amount_4 = (float)value_22;
                    }
                    value_25 = (int)amount_2 & ~((int)amount_2 >> 31) & 0x7FFFFFF0;
                    vector_17.m256_f32[0] = (float)((float)(amount_4 + 0.5) - amount_1) + 0.0;
                    vector_17.m256_f32[1] = vector_17.m256_f32[0];
                    vector_17.m256_f32[2] = vector_17.m256_f32[0];
                    vector_17.m256_f32[3] = vector_17.m256_f32[0];
                    vector_17.m256_f32[4] = vector_17.m256_f32[0];
                    vector_17.m256_f32[5] = vector_17.m256_f32[0];
                    vector_17.m256_f32[6] = vector_17.m256_f32[0];
                    vector_17.m256_f32[7] = vector_17.m256_f32[0];
                    vector_18 = v256_mulps(vector_13, vector_17);
                    while (value_25 < value_20) {
                        vector_19.m256_f32[0] = (float)((float)(int)value_25 + 0.5) - *((float *)&value_19 + 1);
                        vector_19.m256_f32[1] = vector_19.m256_f32[0];
                        vector_19.m256_f32[2] = vector_19.m256_f32[0];
                        vector_19.m256_f32[3] = vector_19.m256_f32[0];
                        vector_19.m256_f32[4] = vector_19.m256_f32[0];
                        vector_19.m256_f32[5] = vector_19.m256_f32[0];
                        vector_19.m256_f32[6] = vector_19.m256_f32[0];
                        vector_19.m256_f32[7] = vector_19.m256_f32[0];
                        vector_20 = v256_addps(vector_19, emotes_block_245300);
                        vector_21 = v256_addps(vector_19, emotes_block_244e60);
                        vector_22 = v256_minps(
                            v256_maxps(v256_mulps(v256_fmadd213ps(vector_14, vector_21, vector_18), vector_16), vector_6), vector_5);
                        vector_23 = v256_fnmadd231ps(vector_21, vector_22, vector_14);
                        vector_24 = v256_fnmadd213ps(vector_22, vector_13, vector_17);
                        vector_25 =
                            v256_subps(v256_sqrtps(v256_fmadd231ps(v256_mulps(vector_24, vector_24), vector_23, vector_23)), vector_15);
                        vector_26 = *(Vec256 *)(value_24 + 4 * value_25);
                        *(Vec256 *)(value_24 + 4 * value_25 + 32) = v256_blendvps(
                            v256_minps(vector_25, *(Vec256 *)(value_24 + 4 * value_25 + 32)), vector_25,
                            v256_cmpunordps(*(Vec256 *)(value_24 + 4 * value_25 + 32), *(Vec256 *)(value_24 + 4 * value_25 + 32)));
                        vector_27 = v256_minps(
                            v256_maxps(v256_mulps(v256_fmadd213ps(vector_14, vector_20, vector_18), vector_16), vector_6), vector_5);
                        vector_28 = v256_fnmadd231ps(vector_20, vector_27, vector_14);
                        vector_29 = v256_fnmadd213ps(vector_27, vector_13, vector_17);
                        vector_30 =
                            v256_subps(v256_sqrtps(v256_fmadd231ps(v256_mulps(vector_29, vector_29), vector_28, vector_28)), vector_15);
                        vector_31 = v256_minps(vector_30, vector_26);
                        vector_32 = v256_cmpunordps(vector_26, vector_26);
                        vector_1 = *(Vec128 *)vector_32.m256_f32;
                        *(Vec256 *)(value_24 + 4 * value_25) = v256_blendvps(vector_31, vector_30, vector_32);
                        value_25 += 16;
                    }
                    ++value_22;
                    value_24 += 512;
                }
                value_14 = value_16 + 1;
            }
            vector_33.m256_f32[0] = 0.5;
            vector_33.m256_f32[1] = 0.5;
            vector_33.m256_f32[2] = 0.5;
            vector_33.m256_f32[3] = 0.5;
            vector_33.m256_f32[4] = 0.5;
            vector_33.m256_f32[5] = 0.5;
            vector_33.m256_f32[6] = 0.5;
            vector_33.m256_f32[7] = 0.5;
            vector_34.m256_f32[0] = 255.0;
            vector_34.m256_f32[1] = 255.0;
            vector_34.m256_f32[2] = 255.0;
            vector_34.m256_f32[3] = 255.0;
            vector_34.m256_f32[4] = 255.0;
            vector_34.m256_f32[5] = 255.0;
            vector_34.m256_f32[6] = 255.0;
            vector_34.m256_f32[7] = 255.0;
            wide_17 = *(uint128 *)vector_38.m256_f32;
            wide_18 = *(uint128 *)&vector_38.m256_f32[4];
            value_26 = 0;
            value_27 = value_3;
            value_28 = 48 * value_5 + 192 + texture_data_buffer;
            for (j = 0; j != 128; ++j) {
                value_29 = 0;
                value_30 = value_28 + value_26;
                while (value_29 < 0x80) {
                    vector_35 = v256_pslld(
                        v256_cvttps2dq(v256_fmadd213ps(
                            v256_minps(v256_maxps(v256_subps(vector_33, *(Vec256 *)(value_27 + 4 * value_29 + 32)), vector_6), vector_5),
                            vector_34, vector_33)),
                        24);
                    vector_36 = v256_pslld(
                        v256_cvttps2dq(v256_fmadd213ps(
                            v256_minps(v256_maxps(v256_subps(vector_33, *(Vec256 *)(value_27 + 4 * value_29)), vector_6), vector_5),
                            vector_34, vector_33)),
                        24);
                    *(uint64 *)&wide_19 = vector_36.m256i_i64[0] | wide_17;
                    *((uint64 *)&wide_19 + 1) = vector_36.m256i_i64[1] | *((uint64 *)&wide_17 + 1);
                    *(uint64 *)&wide_20 = vector_36.m256i_i64[2] | wide_18;
                    *((uint64 *)&wide_20 + 1) = vector_36.m256i_i64[3] | *((uint64 *)&wide_18 + 1);
                    *(uint64 *)&wide_21 = vector_35.m256i_i64[0] | wide_17;
                    *((uint64 *)&wide_21 + 1) = vector_35.m256i_i64[1] | *((uint64 *)&wide_17 + 1);
                    *(uint64 *)&wide_22 = vector_35.m256i_i64[2] | wide_18;
                    *((uint64 *)&wide_22 + 1) = vector_35.m256i_i64[3] | *((uint64 *)&wide_18 + 1);
                    *(uint128 *)(value_30 + 4 * value_29 + 32) = wide_21;
                    *(uint128 *)(value_30 + 4 * value_29 + 48) = wide_22;
                    *(uint128 *)(value_30 + 4 * value_29) = wide_19;
                    *(uint128 *)(value_30 + 4 * value_29 + 16) = wide_20;
                    value_29 += 16LL;
                }
                value_27 += 512;
                value_26 += value_5;
            }
        LABEL_69:
            value_4 = value_38 + 1;
            value_2 = value_33 + 1;
        }
    }
    return value_1;
}

// Returns a size of 20, or 300 split over the items when there are many.
double get_wheel_item_angle_size(int arg_1) {
    if (arg_1 >= 17)
        return 300.0 / (double)(arg_1 - 1);
    else
        return 20.0;
}

// Creates a rotated and scaled Loader for a wheel picture.
int64 create_wheel_picture(int64 row_alpha, int64 arg_1, int64 arg_2, int arg_3, int arg_4) {
    int value_1;
    double amount_1, amount_2, amount_3, amount_4, amount_5, amount_6;
    uint8 *append_string_2;

    if (!create_child_object(row_alpha, arg_1, arg_2, "flash.display.Loader"))
        return 0;
    value_1 = 1;
    if (arg_3 == 5)
        value_1 = 8;
    amount_1 = (double)value_1;
    amount_4 = (double)value_1;
    if (arg_3 > 5) {
        amount_2 = -112.0;
        amount_3 = -112.0;
    } else {
        amount_2 = amount_1 * (double)data_2c0c20[4 * arg_3 + 2];
        amount_3 = amount_1 * (double)-data_2c0c20[4 * arg_3 + 3];
    }
    amount_5 = emotes_data_2c46c0[2 * arg_4];
    amount_6 = emotes_data_2c46c0[2 * arg_4 + 1];
    set_flash_property(row_alpha, arg_2, "x", 5u, COERCE__INT64(amount_2 * amount_6 - amount_3 * amount_5));
    set_flash_property(row_alpha, arg_2, "y", 5u, COERCE__INT64(amount_2 * amount_5 + amount_6 * amount_3));
    if (arg_4)
        set_flash_property(row_alpha, arg_2, "rotation", 5u, COERCE__INT64((double)arg_4 * 45.0));
    if (arg_3 == 5) {
        set_flash_property(row_alpha, arg_2, "scaleX", 5u, *(int64 *)&amount_4);
        set_flash_property(row_alpha, arg_2, "scaleY", 5u, *(int64 *)&amount_4);
    }
    append_string_2 = append_string(emotes_data_311f20, "img://0/");
    append_number(append_string_2, arg_3 + 32 * emote_wheel_picture_set + 1944000000);
    set_flash_property(row_alpha, &emotes_data_3104b0, "url", 6u, emotes_data_311f20);
    return invoke_flash_method(row_alpha, arg_2, "load", &emotes_data_3104b0, 1u);
}

// Probably: computes wheel pixels with vector arithmetic.
int64 rasterize_wheel_texture(int arg_1, int arg_2, int64 arg_3) {
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec256 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25,
        vector_26, vector_27, vector_28;
    Vec256 vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39,
        vector_40, vector_41, vector_42;
    Vec256 vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53,
        vector_54, vector_55, vector_56;
    Vec256 vector_57, vector_58, vector_59, vector_60, vector_61, vector_62, vector_63, vector_64, vector_65, vector_66, vector_67,
        vector_68, vector_69, vector_70;
    Vec256 vector_71, vector_72, vector_73, vector_74, vector_75, vector_76, vector_77, vector_78, vector_79, vector_80, vector_81,
        vector_82, vector_83, vector_84;
    Vec256 vector_85, vector_86, vector_87, vector_88, vector_89, vector_90, vector_91, vector_92, vector_93, vector_94, vector_95,
        vector_96, vector_97, vector_98;
    Vec256 vector_99, vector_100, vector_101, vector_102, vector_103, vector_104, vector_105, vector_106, vector_107, vector_108,
        vector_109, vector_110, vector_111, vector_112;
    Vec256 vector_113, vector_114, vector_115, vector_116, vector_117, vector_118, vector_119, vector_120, vector_121, vector_122,
        vector_123, vector_124, vector_125, vector_126;
    Vec256 vector_127, vector_128, vector_129, vector_130, vector_131, vector_132, vector_133, vector_134, vector_135, vector_136,
        vector_137, vector_138, vector_139, vector_140;
    Vec256 vector_141, vector_142, vector_143, vector_144, vector_145, vector_146, vector_147, vector_148, vector_149, vector_150,
        vector_151, vector_152, vector_153, vector_154;
    Vec256 vector_155, vector_156, vector_157, vector_158, vector_159, vector_160, vector_161, vector_162, vector_163, vector_164,
        vector_165, vector_166, vector_168, vector_169;
    Vec256 vector_170, vector_171, vector_172, vector_173, vector_174, vector_175, vector_176, vector_177, vector_178, vector_179,
        vector_180, vector_181, vector_182, vector_183;
    Vec256 vector_184, vector_185, vector_186, vector_187, vector_188, vector_189, vector_190, vector_191, vector_192, vector_193,
        vector_194, vector_195, vector_196, vector_197;
    Vec256 vector_198, vector_199, vector_200, vector_201, vector_202, vector_203, vector_204, vector_205, vector_206, vector_207,
        vector_208, vector_209, vector_210, vector_211;
    Vec256 vector_212, vector_213, vector_214, vector_215, vector_216, vector_217, vector_218, vector_219, vector_220, vector_221,
        vector_222, vector_223, vector_224, vector_225;
    Vec256 vector_226, vector_227, vector_228, vector_229, vector_230, vector_231, vector_232, vector_233, vector_234, vector_235,
        vector_236, vector_237, vector_238, vector_239;
    Vec256 vector_240, vector_241, vector_242, vector_243, vector_244, vector_245, vector_246, vector_247, vector_248, vector_249,
        vector_250, vector_251, vector_252, vector_253;
    Vec256 vector_254, vector_255, vector_256, vector_257, vector_258, vector_259, vector_260, vector_261, vector_262, vector_263,
        vector_264, vector_265, vector_266, vector_267;
    Vec256 vector_268, vector_269, vector_270, vector_271, vector_272, vector_273, vector_274, vector_275, vector_276, vector_277,
        vector_278, vector_279, vector_280, vector_281;
    Vec256 vector_282, vector_283, vector_284, vector_285, vector_286, vector_287, vector_288, vector_289, vector_290, vector_291,
        vector_292, vector_293, vector_294, vector_295;
    Vec256 vector_296, vector_297, vector_298, vector_299, vector_300, vector_301, vector_302, vector_303, vector_304, vector_305,
        vector_306, vector_307, vector_308, vector_309;
    Vec256 vector_310, vector_311, vector_312, vector_313, vector_314, vector_315, vector_316, vector_321, vector_322, vector_326,
        vector_329, vector_334, vector_335, vector_336;
    Vec256 vector_337, vector_338, vector_339, vector_340, vector_341, vector_342, vector_343, vector_344, vector_345, vector_346,
        vector_347, vector_348, vector_349, vector_350;
    Vec256 vector_351, vector_352, vector_353;
    int64 result, value_1, value_2, value_3, value_4, value_5, value_6, value_7;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22, wide_23, wide_24, wide_25, wide_26, wide_27, wide_28;
    int128 wide_29, wide_30, wide_31, wide_32, wide_33, wide_34, wide_35, wide_36, wide_37, wide_38, wide_39, wide_40, wide_41, wide_42;
    int128 wide_43, wide_44, wide_45, wide_46, wide_47, wide_48, wide_49, wide_50, wide_51, wide_52, wide_53;
    Vec256 vector_167, vector_317, vector_318, vector_319, vector_320, vector_323, vector_324, vector_325, vector_327, vector_328,
        vector_330, vector_331, vector_332, vector_333;
    Vec256 *pointer_1;
    Vec256 *pointer_2;
    Vec256 *pointer_3;

    vector_1.m256_f32[0] = 0.5;
    vector_1.m256_f32[1] = 0.5;
    vector_1.m256_f32[2] = 0.5;
    vector_1.m256_f32[3] = 0.5;
    vector_1.m256_f32[4] = 0.5;
    vector_1.m256_f32[5] = 0.5;
    vector_1.m256_f32[6] = 0.5;
    vector_1.m256_f32[7] = 0.5;
    vector_2.m256_f32[0] = 1.0;
    vector_2.m256_f32[1] = 1.0;
    vector_2.m256_f32[2] = 1.0;
    vector_2.m256_f32[3] = 1.0;
    vector_2.m256_f32[4] = 1.0;
    vector_2.m256_f32[5] = 1.0;
    vector_2.m256_f32[6] = 1.0;
    vector_2.m256_f32[7] = 1.0;
    vector_3.m256_f32[0] = 255.0;
    vector_3.m256_f32[1] = 255.0;
    vector_3.m256_f32[2] = 255.0;
    vector_3.m256_f32[3] = 255.0;
    vector_3.m256_f32[4] = 255.0;
    vector_3.m256_f32[5] = 255.0;
    vector_3.m256_f32[6] = 255.0;
    vector_3.m256_f32[7] = 255.0;
    *(uint128 *)vector_4.m256_f32 = 0u;
    *(uint64 *)&vector_4.m256_f32[4] = 0;
    *(uint64 *)&vector_4.m256_f32[6] = 0;
    result = data_2c0c20[4 * arg_1];
    vector_5.m256_f32[0] = (float)data_2c0c20[4 * arg_1 + 2];
    vector_5.m256_f32[1] = vector_5.m256_f32[0];
    vector_5.m256_f32[2] = vector_5.m256_f32[0];
    vector_5.m256_f32[3] = vector_5.m256_f32[0];
    vector_5.m256_f32[4] = vector_5.m256_f32[0];
    vector_5.m256_f32[5] = vector_5.m256_f32[0];
    vector_5.m256_f32[6] = vector_5.m256_f32[0];
    vector_5.m256_f32[7] = vector_5.m256_f32[0];
    vector_6 = v256_addps(v256_addps(vector_5, emotes_block_244e60), vector_1);
    amount_1 = (float)(data_2c0c20[4 * arg_1 + 3] - arg_2) + -0.5;
    vector_7 = v256_addps(v256_addps(vector_5, emotes_block_245300), vector_1);
    LOW32(vector_1.m256_f32[0]) = emotes_data_243538[arg_1 == 2];
    vector_1.m256_f32[1] = vector_1.m256_f32[0];
    vector_1.m256_f32[2] = vector_1.m256_f32[0];
    vector_1.m256_f32[3] = vector_1.m256_f32[0];
    vector_1.m256_f32[4] = vector_1.m256_f32[0];
    vector_1.m256_f32[5] = vector_1.m256_f32[0];
    vector_1.m256_f32[6] = vector_1.m256_f32[0];
    vector_1.m256_f32[7] = vector_1.m256_f32[0];
    pointer_1 = (Vec256 *)((char *)&emotes_data_2c4780 + 64 * (arg_2 & 3));
    value_1 = 0;
    vector_352 = vector_1;
    amount_2 = amount_1 + 0.0;
    vector_8.m256_f32[0] = amount_1 + 0.0;
    vector_8.m256_f32[1] = amount_1 + 0.0;
    vector_8.m256_f32[2] = amount_1 + 0.0;
    vector_8.m256_f32[3] = amount_1 + 0.0;
    vector_8.m256_f32[4] = amount_1 + 0.0;
    vector_8.m256_f32[5] = amount_1 + 0.0;
    vector_8.m256_f32[6] = amount_1 + 0.0;
    vector_8.m256_f32[7] = amount_1 + 0.0;
    vector_348 = vector_8;
    *(float *)&wide_1 = amount_2 * amount_2;
    *((float *)&wide_1 + 1) = amount_2 * amount_2;
    *((float *)&wide_1 + 2) = amount_2 * amount_2;
    *((float *)&wide_1 + 3) = amount_2 * amount_2;
    *(float *)&wide_2 = amount_2 * amount_2;
    *((float *)&wide_2 + 1) = amount_2 * amount_2;
    *((float *)&wide_2 + 2) = amount_2 * amount_2;
    *((float *)&wide_2 + 3) = amount_2 * amount_2;
    *(uint128 *)vector_353.m256_f32 = wide_1;
    *(uint128 *)&vector_353.m256_f32[4] = wide_2;
    *(float *)&wide_1 = (float)(amount_1 + 0.0) * -0.38268343;
    *((float *)&wide_1 + 1) = *(float *)&wide_1;
    *((float *)&wide_1 + 2) = *(float *)&wide_1;
    *((float *)&wide_1 + 3) = *(float *)&wide_1;
    *(float *)&wide_2 = *(float *)&wide_1;
    *((float *)&wide_2 + 1) = *(float *)&wide_1;
    *((float *)&wide_2 + 2) = *(float *)&wide_1;
    *((float *)&wide_2 + 3) = *(float *)&wide_1;
    *(uint128 *)vector_349.m256_f32 = wide_1;
    *(uint128 *)&vector_349.m256_f32[4] = wide_2;
    vector_5.m256_f32[0] = (float)((float)(amount_2 + -548.0) * 1.15) * (float)((float)(amount_2 + -548.0) * 1.15);
    vector_5.m256_f32[1] = vector_5.m256_f32[0];
    vector_5.m256_f32[2] = vector_5.m256_f32[0];
    vector_5.m256_f32[3] = vector_5.m256_f32[0];
    vector_5.m256_f32[4] = vector_5.m256_f32[0];
    vector_5.m256_f32[5] = vector_5.m256_f32[0];
    vector_5.m256_f32[6] = vector_5.m256_f32[0];
    vector_5.m256_f32[7] = vector_5.m256_f32[0];
    vector_350 = vector_5;
    while (value_1 < result) {
        vector_9 = v256_sqrtps(v256_fmadd213ps(vector_7, vector_7, vector_353));
        vector_10 = v256_sqrtps(v256_fmadd213ps(vector_6, vector_6, vector_353));
        switch (arg_1) {
        case 0:
        case 2:
            LOW32(wide_3) = 0x7FFFFFFF;
            DWORD1(wide_3) = 0x7FFFFFFF;
            DWORD2(wide_3) = 0x7FFFFFFF;
            HIGH32(wide_3) = 0x7FFFFFFF;
            LOW32(wide_4) = 0x7FFFFFFF;
            DWORD1(wide_4) = 0x7FFFFFFF;
            DWORD2(wide_4) = 0x7FFFFFFF;
            HIGH32(wide_4) = 0x7FFFFFFF;
            vector_11.m256_f32[0] = 0.9238795;
            vector_11.m256_f32[1] = 0.9238795;
            vector_11.m256_f32[2] = 0.9238795;
            vector_11.m256_f32[3] = 0.9238795;
            vector_11.m256_f32[4] = 0.9238795;
            vector_11.m256_f32[5] = 0.9238795;
            vector_11.m256_f32[6] = 0.9238795;
            vector_11.m256_f32[7] = 0.9238795;
            vector_334 = vector_7;
            vector_344 = vector_6;
            vector_330 = (Vec256)vector_10;
            *(uint64 *)&wide_5 = *(uint64 *)vector_6.m256_f32 & wide_3;
            *((uint64 *)&wide_5 + 1) = *(uint64 *)&vector_6.m256_f32[2] & *((uint64 *)&wide_3 + 1);
            *(uint64 *)&wide_6 = *(uint64 *)&vector_6.m256_f32[4] & wide_4;
            *((uint64 *)&wide_6 + 1) = *(uint64 *)&vector_6.m256_f32[6] & *((uint64 *)&wide_4 + 1);
            *(uint128 *)vector_12.m256_f32 = wide_5;
            *(uint128 *)&vector_12.m256_f32[4] = wide_6;
            *(uint64 *)&wide_7 = *(uint64 *)vector_7.m256_f32 & wide_3;
            *((uint64 *)&wide_7 + 1) = *(uint64 *)&vector_7.m256_f32[2] & *((uint64 *)&wide_3 + 1);
            *(uint64 *)&wide_8 = *(uint64 *)&vector_7.m256_f32[4] & wide_4;
            *((uint64 *)&wide_8 + 1) = *(uint64 *)&vector_7.m256_f32[6] & *((uint64 *)&wide_4 + 1);
            *(uint128 *)vector_13.m256_f32 = wide_7;
            *(uint128 *)&vector_13.m256_f32[4] = wide_8;
            vector_14 = v256_fmadd213ps(vector_11, vector_13, vector_349);
            vector_15 = v256_fmadd213ps(vector_11, vector_12, vector_349);
            vector_16.m256_f32[0] = 9.1000004;
            vector_16.m256_f32[1] = 9.1000004;
            vector_16.m256_f32[2] = 9.1000004;
            vector_16.m256_f32[3] = 9.1000004;
            vector_16.m256_f32[4] = 9.1000004;
            vector_16.m256_f32[5] = 9.1000004;
            vector_16.m256_f32[6] = 9.1000004;
            vector_16.m256_f32[7] = 9.1000004;
            *(uint128 *)vector_343.m256_f32 = wide_5;
            *(uint128 *)&vector_343.m256_f32[4] = wide_6;
            vector_12.m256_f32[0] = 23.299999;
            vector_12.m256_f32[1] = 23.299999;
            vector_12.m256_f32[2] = 23.299999;
            vector_12.m256_f32[3] = 23.299999;
            vector_12.m256_f32[4] = 23.299999;
            vector_12.m256_f32[5] = 23.299999;
            vector_12.m256_f32[6] = 23.299999;
            vector_12.m256_f32[7] = 23.299999;
            vector_17 = v256_addps(vector_15, vector_16);
            vector_18 = v256_addps(vector_14, vector_16);
            *(uint128 *)vector_19.m256_f32 = 0u;
            *(uint64 *)&vector_19.m256_f32[4] = 0;
            *(uint64 *)&vector_19.m256_f32[6] = 0;
            vector_20 = v256_addps(vector_17, vector_12);
            vector_21 = v256_cmpunordps(vector_20, vector_20);
            vector_22 = v256_addps(vector_18, vector_12);
            vector_23 = v256_addps(v256_subps(vector_9, vector_352), vector_12);
            vector_24 = v256_addps(v256_subps(vector_10, vector_352), vector_12);
            vector_25 = v256_cmpunordps(vector_22, vector_22);
            vector_26 = v256_blendvps(v256_maxps(vector_23, vector_22), vector_23, vector_25);
            vector_27 = v256_maxps(vector_23, vector_19);
            vector_28 = v256_blendvps(v256_maxps(vector_24, vector_20), vector_24, vector_21);
            vector_29 = v256_maxps(vector_24, vector_19);
            vector_30 = v256_minps(vector_28, vector_19);
            vector_326 = v256_maxps(vector_22, vector_19);
            vector_28.m256_f32[0] = 346.79999;
            vector_28.m256_f32[1] = 346.79999;
            vector_28.m256_f32[2] = 346.79999;
            vector_28.m256_f32[3] = 346.79999;
            vector_28.m256_f32[4] = 346.79999;
            vector_28.m256_f32[5] = 346.79999;
            vector_28.m256_f32[6] = 346.79999;
            vector_28.m256_f32[7] = 346.79999;
            vector_31 = v256_addps(v256_minps(vector_26, vector_19),
                                   v256_sqrtps(v256_fmadd231ps(v256_mulps(vector_27, vector_27), vector_326, vector_326)));
            vector_32 = v256_maxps(vector_20, vector_19);
            vector_33 = v256_addps(vector_30, v256_sqrtps(v256_fmadd231ps(v256_mulps(vector_29, vector_29), vector_32, vector_32)));
            vector_34 = v256_subps(vector_28, vector_10);
            vector_35.m256_f32[0] = 2.2;
            vector_35.m256_f32[1] = 2.2;
            vector_35.m256_f32[2] = 2.2;
            vector_35.m256_f32[3] = 2.2;
            vector_35.m256_f32[4] = 2.2;
            vector_35.m256_f32[5] = 2.2;
            vector_35.m256_f32[6] = 2.2;
            vector_35.m256_f32[7] = 2.2;
            vector_36 = v256_addps(vector_34, vector_12);
            vector_37 = v256_blendvps(v256_maxps(vector_36, vector_20), vector_36, vector_21);
            vector_38 = v256_addps(v256_subps(vector_28, vector_9), vector_12);
            vector_12.m256_f32[0] = -23.299999;
            vector_12.m256_f32[1] = -23.299999;
            vector_12.m256_f32[2] = -23.299999;
            vector_12.m256_f32[3] = -23.299999;
            vector_12.m256_f32[4] = -23.299999;
            vector_12.m256_f32[5] = -23.299999;
            vector_12.m256_f32[6] = -23.299999;
            vector_12.m256_f32[7] = -23.299999;
            vector_39 = v256_blendvps(v256_maxps(vector_38, vector_22), vector_38, vector_25);
            vector_40 = v256_maxps(vector_36, vector_19);
            vector_41 = v256_maxps(vector_38, vector_19);
            vector_42 = v256_addps(vector_31, vector_12);
            vector_43 = v256_addps(vector_33, vector_12);
            vector_44 = v256_addps(v256_sqrtps(v256_fmadd231ps(v256_mulps(vector_40, vector_40), vector_32, vector_32)),
                                   v256_minps(vector_37, vector_19));
            vector_45 = v256_addps(v256_addps(v256_sqrtps(v256_fmadd231ps(v256_mulps(vector_41, vector_41), vector_326, vector_326)),
                                              v256_minps(vector_39, vector_19)),
                                   vector_12);
            vector_46 = v256_addps(vector_44, vector_12);
            vector_47 = v256_blendvps(v256_maxps(vector_46, vector_43), vector_46, v256_cmpunordps(vector_43, vector_43));
            vector_48.m256_f32[0] = 1.0;
            vector_48.m256_f32[1] = 1.0;
            vector_48.m256_f32[2] = 1.0;
            vector_48.m256_f32[3] = 1.0;
            vector_48.m256_f32[4] = 1.0;
            vector_48.m256_f32[5] = 1.0;
            vector_48.m256_f32[6] = 1.0;
            vector_48.m256_f32[7] = 1.0;
            vector_49 = v256_blendvps(v256_maxps(vector_45, vector_42), vector_45, v256_cmpunordps(vector_42, vector_42));
            vector_44.m256_f32[0] = 0.5;
            vector_44.m256_f32[1] = 0.5;
            vector_44.m256_f32[2] = 0.5;
            vector_44.m256_f32[3] = 0.5;
            vector_44.m256_f32[4] = 0.5;
            vector_44.m256_f32[5] = 0.5;
            vector_44.m256_f32[6] = 0.5;
            vector_44.m256_f32[7] = 0.5;
            vector_327 = (Vec256)vector_47;
            vector_50 = v256_minps(v256_maxps(v256_subps(vector_44, vector_49), vector_19), vector_48);
            *(uint64 *)&wide_9 = *(uint64 *)vector_47.m256_f32 & wide_3;
            *((uint64 *)&wide_9 + 1) = *(uint64 *)&vector_47.m256_f32[2] & *((uint64 *)&wide_3 + 1);
            *(uint64 *)&wide_10 = *(uint64 *)&vector_47.m256_f32[4] & wide_4;
            *((uint64 *)&wide_10 + 1) = *(uint64 *)&vector_47.m256_f32[6] & *((uint64 *)&wide_4 + 1);
            *(uint128 *)vector_42.m256_f32 = wide_9;
            *(uint128 *)&vector_42.m256_f32[4] = wide_10;
            vector_51 = v256_minps(v256_maxps(v256_subps(vector_44, vector_47), vector_19), vector_48);
            *(uint64 *)&wide_11 = *(uint64 *)vector_49.m256_f32 & wide_3;
            *((uint64 *)&wide_11 + 1) = *(uint64 *)&vector_49.m256_f32[2] & *((uint64 *)&wide_3 + 1);
            *(uint64 *)&wide_12 = *(uint64 *)&vector_49.m256_f32[4] & wide_4;
            *((uint64 *)&wide_12 + 1) = *(uint64 *)&vector_49.m256_f32[6] & *((uint64 *)&wide_4 + 1);
            *(uint128 *)vector_44.m256_f32 = wide_11;
            *(uint128 *)&vector_44.m256_f32[4] = wide_12;
            vector_52 = v256_minps(v256_maxps(v256_subps(vector_35, vector_44), vector_19), vector_48);
            vector_53 = v256_minps(v256_maxps(v256_subps(vector_35, vector_42), vector_19), vector_48);
            if (arg_1 == 2) {
                vector_54.m256_f32[0] = 99.0;
                vector_54.m256_f32[1] = 99.0;
                vector_54.m256_f32[2] = 99.0;
                vector_54.m256_f32[3] = 99.0;
                vector_54.m256_f32[4] = 99.0;
                vector_54.m256_f32[5] = 99.0;
                vector_54.m256_f32[6] = 99.0;
                vector_54.m256_f32[7] = 99.0;
                value_2 = 0;
                vector_345 = vector_51;
                vector_346 = vector_53;
                vector_347 = vector_50;
                vector_331 = (Vec256)vector_52;
                vector_55 = vector_54;
                while (value_2 != 6) {
                    LOW32(vector_56.m256_f32[0]) = emotes_data_2c4730[2 * value_2];
                    vector_56.m256_f32[1] = vector_56.m256_f32[0];
                    vector_56.m256_f32[2] = vector_56.m256_f32[0];
                    vector_56.m256_f32[3] = vector_56.m256_f32[0];
                    vector_56.m256_f32[4] = vector_56.m256_f32[0];
                    vector_56.m256_f32[5] = vector_56.m256_f32[0];
                    vector_56.m256_f32[6] = vector_56.m256_f32[0];
                    vector_56.m256_f32[7] = vector_56.m256_f32[0];
                    *(uint128 *)vector_57.m256_f32 = 0u;
                    *(uint64 *)&vector_57.m256_f32[4] = 0;
                    *(uint64 *)&vector_57.m256_f32[6] = 0;
                    vector_58.m256_f32[0] = -1.7;
                    vector_58.m256_f32[1] = -1.7;
                    vector_58.m256_f32[2] = -1.7;
                    vector_58.m256_f32[3] = -1.7;
                    vector_58.m256_f32[4] = -1.7;
                    vector_58.m256_f32[5] = -1.7;
                    vector_58.m256_f32[6] = -1.7;
                    vector_58.m256_f32[7] = -1.7;
                    amount_3 = (float)((float)((float)((float)(value_2 * value_2) / -30.0) + 1.0) * 5.0) + 7.5;
                    LOW32(vector_59.m256_f32[0]) = emotes_data_2c4730[2 * value_2 + 1];
                    vector_59.m256_f32[1] = vector_59.m256_f32[0];
                    vector_59.m256_f32[2] = vector_59.m256_f32[0];
                    vector_59.m256_f32[3] = vector_59.m256_f32[0];
                    vector_59.m256_f32[4] = vector_59.m256_f32[0];
                    vector_59.m256_f32[5] = vector_59.m256_f32[0];
                    vector_59.m256_f32[6] = vector_59.m256_f32[0];
                    vector_59.m256_f32[7] = vector_59.m256_f32[0];
                    ++value_2;
                    vector_60 = v256_mulps(vector_8, vector_59);
                    vector_61 = v256_fmadd213ps(vector_56, vector_13, vector_60);
                    vector_62 = v256_fmadd231ps(vector_60, vector_343, vector_56);
                    vector_63 = v256_mulps(vector_8, vector_56);
                    vector_64 = v256_fmsub213ps(vector_59, vector_343, vector_63);
                    vector_65 = v256_fmsub213ps(vector_59, vector_13, vector_63);
                    vector_66.m256_f32[0] = amount_3 + 781.5;
                    vector_66.m256_f32[1] = amount_3 + 781.5;
                    vector_66.m256_f32[2] = amount_3 + 781.5;
                    vector_66.m256_f32[3] = amount_3 + 781.5;
                    vector_66.m256_f32[4] = amount_3 + 781.5;
                    vector_66.m256_f32[5] = amount_3 + 781.5;
                    vector_66.m256_f32[6] = amount_3 + 781.5;
                    vector_66.m256_f32[7] = amount_3 + 781.5;
                    vector_67.m256_f32[0] = amount_3 + -1.7;
                    vector_67.m256_f32[1] = amount_3 + -1.7;
                    vector_67.m256_f32[2] = amount_3 + -1.7;
                    vector_67.m256_f32[3] = amount_3 + -1.7;
                    vector_67.m256_f32[4] = amount_3 + -1.7;
                    vector_67.m256_f32[5] = amount_3 + -1.7;
                    vector_67.m256_f32[6] = amount_3 + -1.7;
                    vector_67.m256_f32[7] = amount_3 + -1.7;
                    vector_68 = v256_subps(vector_62, vector_66);
                    vector_69 = v256_subps(vector_61, vector_66);
                    *(uint64 *)&wide_13 = *(uint64 *)vector_68.m256_f32 & wide_3;
                    *((uint64 *)&wide_13 + 1) = *(uint64 *)&vector_68.m256_f32[2] & *((uint64 *)&wide_3 + 1);
                    *(uint64 *)&wide_14 = *(uint64 *)&vector_68.m256_f32[4] & wide_4;
                    *((uint64 *)&wide_14 + 1) = *(uint64 *)&vector_68.m256_f32[6] & *((uint64 *)&wide_4 + 1);
                    *(uint128 *)vector_68.m256_f32 = wide_13;
                    *(uint128 *)&vector_68.m256_f32[4] = wide_14;
                    *(uint64 *)&wide_15 = *(uint64 *)vector_69.m256_f32 & wide_3;
                    *((uint64 *)&wide_15 + 1) = *(uint64 *)&vector_69.m256_f32[2] & *((uint64 *)&wide_3 + 1);
                    *(uint64 *)&wide_16 = *(uint64 *)&vector_69.m256_f32[4] & wide_4;
                    *((uint64 *)&wide_16 + 1) = *(uint64 *)&vector_69.m256_f32[6] & *((uint64 *)&wide_4 + 1);
                    *(uint128 *)vector_69.m256_f32 = wide_15;
                    *(uint128 *)&vector_69.m256_f32[4] = wide_16;
                    vector_70 = v256_maxps(v256_subps(vector_68, vector_67), vector_57);
                    vector_71 = v256_maxps(v256_subps(vector_69, vector_67), vector_57);
                    vector_72 = v256_addps(v256_sqrtps(v256_fmadd231ps(v256_mulps(vector_70, vector_70), vector_64, vector_64)), vector_58);
                    vector_73 = v256_addps(v256_sqrtps(v256_fmadd231ps(v256_mulps(vector_71, vector_71), vector_65, vector_65)), vector_58);
                    vector_54 = v256_blendvps(v256_minps(vector_72, vector_54), vector_72, v256_cmpunordps(vector_54, vector_54));
                    vector_55 = v256_blendvps(v256_minps(vector_73, vector_55), vector_73, v256_cmpunordps(vector_55, vector_55));
                }
                vector_117.m256_f32[0] = 26.0;
                vector_117.m256_f32[1] = 26.0;
                vector_117.m256_f32[2] = 26.0;
                vector_117.m256_f32[3] = 26.0;
                vector_117.m256_f32[4] = 26.0;
                vector_117.m256_f32[5] = 26.0;
                vector_117.m256_f32[6] = 26.0;
                vector_117.m256_f32[7] = 26.0;
                vector_2.m256_f32[0] = 1.0;
                vector_2.m256_f32[1] = 1.0;
                vector_2.m256_f32[2] = 1.0;
                vector_2.m256_f32[3] = 1.0;
                vector_2.m256_f32[4] = 1.0;
                vector_2.m256_f32[5] = 1.0;
                vector_2.m256_f32[6] = 1.0;
                vector_2.m256_f32[7] = 1.0;
                vector_7 = vector_334;
                *(uint128 *)vector_4.m256_f32 = 0u;
                *(uint64 *)&vector_4.m256_f32[4] = 0;
                *(uint64 *)&vector_4.m256_f32[6] = 0;
                vector_118.m256_f32[0] = -190.0;
                vector_118.m256_f32[1] = -190.0;
                vector_118.m256_f32[2] = -190.0;
                vector_118.m256_f32[3] = -190.0;
                vector_118.m256_f32[4] = -190.0;
                vector_118.m256_f32[5] = -190.0;
                vector_118.m256_f32[6] = -190.0;
                vector_118.m256_f32[7] = -190.0;
                vector_119.m256_f32[0] = 3.0;
                vector_119.m256_f32[1] = 3.0;
                vector_119.m256_f32[2] = 3.0;
                vector_119.m256_f32[3] = 3.0;
                vector_119.m256_f32[4] = 3.0;
                vector_119.m256_f32[5] = 3.0;
                vector_119.m256_f32[6] = 3.0;
                vector_119.m256_f32[7] = 3.0;
                vector_120.m256_f32[0] = -2.0;
                vector_120.m256_f32[1] = -2.0;
                vector_120.m256_f32[2] = -2.0;
                vector_120.m256_f32[3] = -2.0;
                vector_120.m256_f32[4] = -2.0;
                vector_120.m256_f32[5] = -2.0;
                vector_120.m256_f32[6] = -2.0;
                vector_120.m256_f32[7] = -2.0;
                vector_121.m256_f32[0] = 0.30000001;
                vector_121.m256_f32[1] = 0.30000001;
                vector_121.m256_f32[2] = 0.30000001;
                vector_121.m256_f32[3] = 0.30000001;
                vector_121.m256_f32[4] = 0.30000001;
                vector_121.m256_f32[5] = 0.30000001;
                vector_121.m256_f32[6] = 0.30000001;
                vector_121.m256_f32[7] = 0.30000001;
                vector_122.m256_f32[0] = 0.13;
                vector_122.m256_f32[1] = 0.13;
                vector_122.m256_f32[2] = 0.13;
                vector_122.m256_f32[3] = 0.13;
                vector_122.m256_f32[4] = 0.13;
                vector_122.m256_f32[5] = 0.13;
                vector_122.m256_f32[6] = 0.13;
                vector_122.m256_f32[7] = 0.13;
                vector_123 = v256_divps(vector_49, vector_117);
                vector_6 = vector_344;
                vector_124 = v256_minps(v256_maxps(v256_addps(vector_2, vector_123), vector_4), vector_2);
                vector_125 = v256_minps(v256_maxps(v256_addps(vector_2, v256_divps((Vec256)vector_327, vector_117)), vector_4), vector_2);
                vector_126 =
                    v256_minps(v256_maxps(v256_addps(vector_2, v256_divps(v256_sqrtps(v256_fmadd213ps(vector_334, vector_334, vector_350)),
                                                                          vector_118)),
                                          vector_4),
                               vector_2);
                vector_127 = v256_fmadd231ps(
                    v256_mulps(v256_mulps(v256_mulps(vector_126, vector_126), v256_fmadd213ps(vector_126, vector_120, vector_119)),
                               vector_122),
                    vector_124, v256_mulps(vector_124, v256_mulps(vector_121, vector_124)));
                vector_117.m256_f32[0] = -190.0;
                vector_117.m256_f32[1] = -190.0;
                vector_117.m256_f32[2] = -190.0;
                vector_117.m256_f32[3] = -190.0;
                vector_117.m256_f32[4] = -190.0;
                vector_117.m256_f32[5] = -190.0;
                vector_117.m256_f32[6] = -190.0;
                vector_117.m256_f32[7] = -190.0;
                vector_128 = v256_divps(v256_sqrtps(v256_fmadd213ps(vector_344, vector_344, vector_350)), vector_117);
                vector_117.m256_f32[0] = 0.72000003;
                vector_117.m256_f32[1] = 0.72000003;
                vector_117.m256_f32[2] = 0.72000003;
                vector_117.m256_f32[3] = 0.72000003;
                vector_117.m256_f32[4] = 0.72000003;
                vector_117.m256_f32[5] = 0.72000003;
                vector_117.m256_f32[6] = 0.72000003;
                vector_117.m256_f32[7] = 0.72000003;
                vector_129 = v256_minps(v256_maxps(v256_addps(vector_2, vector_128), vector_4), vector_2);
                vector_130 = v256_mulps(vector_129, vector_129);
                vector_131 = v256_fmadd213ps(vector_129, vector_120, vector_119);
                vector_3.m256_f32[0] = 255.0;
                vector_3.m256_f32[1] = 255.0;
                vector_3.m256_f32[2] = 255.0;
                vector_3.m256_f32[3] = 255.0;
                vector_3.m256_f32[4] = 255.0;
                vector_3.m256_f32[5] = 255.0;
                vector_3.m256_f32[6] = 255.0;
                vector_3.m256_f32[7] = 255.0;
                vector_132 = v256_mulps(v256_mulps(vector_130, vector_131), vector_122);
                vector_122.m256_f32[0] = 0.5;
                vector_122.m256_f32[1] = 0.5;
                vector_122.m256_f32[2] = 0.5;
                vector_122.m256_f32[3] = 0.5;
                vector_122.m256_f32[4] = 0.5;
                vector_122.m256_f32[5] = 0.5;
                vector_122.m256_f32[6] = 0.5;
                vector_122.m256_f32[7] = 0.5;
                vector_133 = v256_mulps(v256_fmadd231ps(vector_132, vector_125, v256_mulps(vector_125, v256_mulps(vector_121, vector_125))),
                                        vector_345);
                vector_130.m256_f32[0] = 0.75;
                vector_130.m256_f32[1] = 0.75;
                vector_130.m256_f32[2] = 0.75;
                vector_130.m256_f32[3] = 0.75;
                vector_130.m256_f32[4] = 0.75;
                vector_130.m256_f32[5] = 0.75;
                vector_130.m256_f32[6] = 0.75;
                vector_130.m256_f32[7] = 0.75;
                vector_134 = v256_fmadd132ps(v256_subps(vector_117, vector_133), vector_133, vector_346);
                vector_135 = v256_mulps(vector_127, vector_347);
                vector_136 = v256_fmadd132ps(v256_subps(vector_117, vector_135), vector_135, (Vec256)vector_331);
                vector_137 = v256_mulps(v256_minps(v256_maxps(v256_subps(vector_122, vector_55), vector_4), vector_2), vector_130);
                vector_138 = v256_blendvps(v256_maxps(vector_137, vector_136), vector_137, v256_cmpunordps(vector_136, vector_136));
                vector_139 = v256_mulps(v256_minps(v256_maxps(v256_subps(vector_122, vector_54), vector_4), vector_2), vector_130);
                vector_140 = v256_blendvps(v256_maxps(vector_139, vector_134), vector_139, v256_cmpunordps(vector_134, vector_134));
                goto LABEL_20;
            }
            *(uint128 *)vector_345.m256_f32 = wide_7;
            *(uint128 *)&vector_345.m256_f32[4] = wide_8;
            vector_74.m256_f32[0] = -346.79999;
            vector_74.m256_f32[1] = -346.79999;
            vector_74.m256_f32[2] = -346.79999;
            vector_74.m256_f32[3] = -346.79999;
            vector_74.m256_f32[4] = -346.79999;
            vector_74.m256_f32[5] = -346.79999;
            vector_74.m256_f32[6] = -346.79999;
            vector_74.m256_f32[7] = -346.79999;
            vector_75 = vector_48;
            *(uint128 *)vector_351.m256_f32 = wide_3;
            *(uint128 *)&vector_351.m256_f32[4] = wide_4;
            pointer_2 = &vector_337;
            value_3 = 0;
            vector_76 = vector_48;
            vector_77 = v256_addps((Vec256)vector_330, vector_74);
            vector_78 = v256_addps(vector_9, vector_74);
            vector_74.m256_f32[0] = 403.20001;
            vector_74.m256_f32[1] = 403.20001;
            vector_74.m256_f32[2] = 403.20001;
            vector_74.m256_f32[3] = 403.20001;
            vector_74.m256_f32[4] = 403.20001;
            vector_74.m256_f32[5] = 403.20001;
            vector_74.m256_f32[6] = 403.20001;
            vector_74.m256_f32[7] = 403.20001;
            vector_79 = v256_divps(vector_77, vector_74);
            vector_80 = v256_divps(vector_78, vector_74);
            vector_74.m256_f32[0] = 120.0;
            vector_74.m256_f32[1] = 120.0;
            vector_74.m256_f32[2] = 120.0;
            vector_74.m256_f32[3] = 120.0;
            vector_74.m256_f32[4] = 120.0;
            vector_74.m256_f32[5] = 120.0;
            vector_74.m256_f32[6] = 120.0;
            vector_74.m256_f32[7] = 120.0;
            vector_81 = v256_minps(v256_maxps(vector_79, vector_19), vector_75);
            vector_79.m256_f32[0] = -750.0;
            vector_79.m256_f32[1] = -750.0;
            vector_79.m256_f32[2] = -750.0;
            vector_79.m256_f32[3] = -750.0;
            vector_79.m256_f32[4] = -750.0;
            vector_79.m256_f32[5] = -750.0;
            vector_79.m256_f32[6] = -750.0;
            vector_79.m256_f32[7] = -750.0;
            vector_82 = v256_minps(v256_maxps(vector_80, vector_19), vector_75);
            vector_83 = v256_addps((Vec256)vector_330, vector_79);
            vector_84 = v256_addps(vector_9, vector_79);
            vector_85 = vector_82;
            vector_86 = v256_divps(vector_84, vector_74);
            vector_87 = v256_divps(vector_83, vector_74);
            vector_346 = vector_83;
            vector_83.m256_f32[0] = 0.86000001;
            vector_83.m256_f32[1] = 0.86000001;
            vector_83.m256_f32[2] = 0.86000001;
            vector_83.m256_f32[3] = 0.86000001;
            vector_83.m256_f32[4] = 0.86000001;
            vector_83.m256_f32[5] = 0.86000001;
            vector_83.m256_f32[6] = 0.86000001;
            vector_83.m256_f32[7] = 0.86000001;
            vector_347 = vector_84;
            vector_88 = v256_maxps(v256_addps(vector_76, vector_86), vector_19);
            vector_89 = v256_maxps(v256_addps(vector_76, vector_87), vector_19);
            LOW32(wide_17) = -1113336054;
            DWORD1(wide_17) = -1113336054;
            DWORD2(wide_17) = -1113336054;
            HIGH32(wide_17) = -1113336054;
            LOW32(wide_18) = -1113336054;
            DWORD1(wide_18) = -1113336054;
            DWORD2(wide_18) = -1113336054;
            HIGH32(wide_18) = -1113336054;
            vector_90 = v256_minps(vector_89, vector_76);
            vector_91 = v256_minps(vector_88, vector_76);
            *(uint128 *)vector_89.m256_f32 = wide_17;
            *(uint128 *)&vector_89.m256_f32[4] = wide_18;
            *(uint128 *)vector_84.m256_f32 = wide_17;
            *(uint128 *)&vector_84.m256_f32[4] = wide_18;
            vector_92 = v256_fmadd213ps(vector_84, vector_81, vector_83);
            vector_93 = v256_mulps(vector_50, v256_fmadd213ps(vector_89, vector_82, vector_83));
            vector_94.m256_f32[0] = 0.17;
            vector_94.m256_f32[1] = 0.17;
            vector_94.m256_f32[2] = 0.17;
            vector_94.m256_f32[3] = 0.17;
            vector_94.m256_f32[4] = 0.17;
            vector_94.m256_f32[5] = 0.17;
            vector_94.m256_f32[6] = 0.17;
            vector_94.m256_f32[7] = 0.17;
            vector_95 = v256_mulps(vector_51, vector_92);
            wide_19 = *(uint128 *)vector_81.m256_f32;
            wide_20 = *(uint128 *)&vector_81.m256_f32[4];
            vector_96 = vector_93;
            vector_97 = v256_fmadd213ps(vector_94, vector_82, vector_94);
            vector_98 = v256_fmadd213ps(vector_94, vector_81, vector_94);
            vector_99 = v256_mulps(vector_90, vector_90);
            vector_100 = v256_mulps(vector_52, vector_97);
            vector_101 = v256_mulps(vector_98, vector_53);
            vector_102 = v256_mulps(vector_91, vector_91);
            vector_103.m256_f32[0] = 0.001;
            vector_103.m256_f32[1] = 0.001;
            vector_103.m256_f32[2] = 0.001;
            vector_103.m256_f32[3] = 0.001;
            vector_103.m256_f32[4] = 0.001;
            vector_103.m256_f32[5] = 0.001;
            vector_103.m256_f32[6] = 0.001;
            vector_103.m256_f32[7] = 0.001;
            vector_104 = v256_subps(vector_76, vector_101);
            vector_105 = v256_subps(vector_76, vector_100);
            vector_106 = v256_fmadd213ps(vector_105, vector_93, vector_100);
            vector_107 = v256_fmadd213ps(vector_104, vector_95, vector_101);
            vector_108 = v256_maxps(vector_106, vector_103);
            vector_109 = v256_maxps(vector_107, vector_103);
            vector_328 = (Vec256)vector_106;
            vector_332 = (Vec256)vector_107;
            while (value_3 != 12) {
                vector_110.m256_f32[0] = *(float *)((char *)&emotes_data_2c4700 + value_3);
                vector_110.m256_f32[1] = vector_110.m256_f32[0];
                vector_110.m256_f32[2] = vector_110.m256_f32[0];
                vector_110.m256_f32[3] = vector_110.m256_f32[0];
                vector_110.m256_f32[4] = vector_110.m256_f32[0];
                vector_110.m256_f32[5] = vector_110.m256_f32[0];
                vector_110.m256_f32[6] = vector_110.m256_f32[0];
                vector_110.m256_f32[7] = vector_110.m256_f32[0];
                wide_21 = *(uint128 *)vector_110.m256_f32;
                amount_4 = *(float *)((char *)&emotes_data_2c470c + value_3);
                vector_111.m256_f32[0] = 17.0;
                vector_111.m256_f32[1] = 17.0;
                vector_111.m256_f32[2] = 17.0;
                vector_111.m256_f32[3] = 17.0;
                vector_111.m256_f32[4] = 17.0;
                vector_111.m256_f32[5] = 17.0;
                vector_111.m256_f32[6] = 17.0;
                vector_111.m256_f32[7] = 17.0;
                *(uint128 *)vector_112.m256_f32 = wide_19;
                *(uint128 *)&vector_112.m256_f32[4] = wide_20;
                value_3 += 4;
                vector_113.m256_f32[0] = amount_4 - *(float *)&wide_21;
                vector_113.m256_f32[1] = amount_4 - *(float *)&wide_21;
                vector_113.m256_f32[2] = amount_4 - *(float *)&wide_21;
                vector_113.m256_f32[3] = amount_4 - *(float *)&wide_21;
                vector_113.m256_f32[4] = amount_4 - *(float *)&wide_21;
                vector_113.m256_f32[5] = amount_4 - *(float *)&wide_21;
                vector_113.m256_f32[6] = amount_4 - *(float *)&wide_21;
                vector_113.m256_f32[7] = amount_4 - *(float *)&wide_21;
                vector_114 = v256_fmadd213ps(vector_112, vector_113, vector_110);
                vector_115 = v256_fmadd231ps(v256_fmadd213ps(vector_113, vector_85, vector_110), vector_102, vector_111);
                vector_116 = v256_mulps(v256_fmadd231ps(vector_114, vector_99, vector_111), vector_95);
                vector_114.m256_f32[0] = 255.0;
                vector_114.m256_f32[1] = 255.0;
                vector_114.m256_f32[2] = 255.0;
                vector_114.m256_f32[3] = 255.0;
                vector_114.m256_f32[4] = 255.0;
                vector_114.m256_f32[5] = 255.0;
                vector_114.m256_f32[6] = 255.0;
                vector_114.m256_f32[7] = 255.0;
                pointer_2[1] = v256_divps(v256_fmadd231ps(v256_mulps(vector_104, vector_116), vector_101, vector_114), vector_109);
                *pointer_2 = v256_divps(v256_fmadd231ps(v256_mulps(vector_105, v256_mulps(vector_96, vector_115)), vector_100, vector_114),
                                        vector_108);
                pointer_2 += 2;
            }
            vector_141.m256_f32[0] = 99.0;
            vector_141.m256_f32[1] = 99.0;
            vector_141.m256_f32[2] = 99.0;
            vector_141.m256_f32[3] = 99.0;
            vector_141.m256_f32[4] = 99.0;
            vector_141.m256_f32[5] = 99.0;
            vector_141.m256_f32[6] = 99.0;
            vector_141.m256_f32[7] = 99.0;
            vector_8 = vector_348;
            wide_22 = *(uint128 *)vector_351.m256_f32;
            wide_23 = *(uint128 *)&vector_351.m256_f32[4];
            value_4 = 0;
            *(uint128 *)vector_4.m256_f32 = 0u;
            *(uint64 *)&vector_4.m256_f32[4] = 0;
            *(uint64 *)&vector_4.m256_f32[6] = 0;
            vector_142 = vector_141;
            while (value_4 != 6) {
                LOW32(vector_143.m256_f32[0]) = emotes_data_2c4730[2 * value_4];
                vector_143.m256_f32[1] = vector_143.m256_f32[0];
                vector_143.m256_f32[2] = vector_143.m256_f32[0];
                vector_143.m256_f32[3] = vector_143.m256_f32[0];
                vector_143.m256_f32[4] = vector_143.m256_f32[0];
                vector_143.m256_f32[5] = vector_143.m256_f32[0];
                vector_143.m256_f32[6] = vector_143.m256_f32[0];
                vector_143.m256_f32[7] = vector_143.m256_f32[0];
                vector_144.m256_f32[0] = -1.5;
                vector_144.m256_f32[1] = -1.5;
                vector_144.m256_f32[2] = -1.5;
                vector_144.m256_f32[3] = -1.5;
                vector_144.m256_f32[4] = -1.5;
                vector_144.m256_f32[5] = -1.5;
                vector_144.m256_f32[6] = -1.5;
                vector_144.m256_f32[7] = -1.5;
                amount_5 = (float)(0.0 * (float)((float)((float)(value_4 * value_4) / -30.0) + 1.0)) + 7.5;
                LOW32(vector_145.m256_f32[0]) = emotes_data_2c4730[2 * value_4 + 1];
                vector_145.m256_f32[1] = vector_145.m256_f32[0];
                vector_145.m256_f32[2] = vector_145.m256_f32[0];
                vector_145.m256_f32[3] = vector_145.m256_f32[0];
                vector_145.m256_f32[4] = vector_145.m256_f32[0];
                vector_145.m256_f32[5] = vector_145.m256_f32[0];
                vector_145.m256_f32[6] = vector_145.m256_f32[0];
                vector_145.m256_f32[7] = vector_145.m256_f32[0];
                ++value_4;
                vector_146 = v256_mulps(vector_348, vector_145);
                vector_147 = v256_fmadd213ps(vector_143, vector_345, vector_146);
                vector_148 = v256_fmadd231ps(vector_146, vector_343, vector_143);
                vector_149 = v256_mulps(vector_348, vector_143);
                vector_150 = v256_fmsub213ps(vector_145, vector_343, vector_149);
                vector_151 = v256_fmsub213ps(vector_145, vector_345, vector_149);
                vector_152.m256_f32[0] = amount_5 + 781.5;
                vector_152.m256_f32[1] = amount_5 + 781.5;
                vector_152.m256_f32[2] = amount_5 + 781.5;
                vector_152.m256_f32[3] = amount_5 + 781.5;
                vector_152.m256_f32[4] = amount_5 + 781.5;
                vector_152.m256_f32[5] = amount_5 + 781.5;
                vector_152.m256_f32[6] = amount_5 + 781.5;
                vector_152.m256_f32[7] = amount_5 + 781.5;
                vector_153.m256_f32[0] = amount_5 + -1.5;
                vector_153.m256_f32[1] = amount_5 + -1.5;
                vector_153.m256_f32[2] = amount_5 + -1.5;
                vector_153.m256_f32[3] = amount_5 + -1.5;
                vector_153.m256_f32[4] = amount_5 + -1.5;
                vector_153.m256_f32[5] = amount_5 + -1.5;
                vector_153.m256_f32[6] = amount_5 + -1.5;
                vector_153.m256_f32[7] = amount_5 + -1.5;
                vector_154 = v256_subps(vector_148, vector_152);
                vector_155 = v256_subps(vector_147, vector_152);
                *(uint64 *)&wide_24 = *(uint64 *)vector_154.m256_f32 & *(uint64 *)vector_351.m256_f32;
                *((uint64 *)&wide_24 + 1) = *(uint64 *)&vector_154.m256_f32[2] & *((uint64 *)&wide_22 + 1);
                *(uint64 *)&wide_25 = *(uint64 *)&vector_154.m256_f32[4] & *(uint64 *)&vector_351.m256_f32[4];
                *((uint64 *)&wide_25 + 1) = *(uint64 *)&vector_154.m256_f32[6] & *((uint64 *)&wide_23 + 1);
                *(uint128 *)vector_154.m256_f32 = wide_24;
                *(uint128 *)&vector_154.m256_f32[4] = wide_25;
                *(uint64 *)&wide_26 = *(uint64 *)vector_155.m256_f32 & *(uint64 *)vector_351.m256_f32;
                *((uint64 *)&wide_26 + 1) = *(uint64 *)&vector_155.m256_f32[2] & *((uint64 *)&wide_22 + 1);
                *(uint64 *)&wide_27 = *(uint64 *)&vector_155.m256_f32[4] & *(uint64 *)&vector_351.m256_f32[4];
                *((uint64 *)&wide_27 + 1) = *(uint64 *)&vector_155.m256_f32[6] & *((uint64 *)&wide_23 + 1);
                *(uint128 *)vector_155.m256_f32 = wide_26;
                *(uint128 *)&vector_155.m256_f32[4] = wide_27;
                vector_156 = v256_maxps(v256_subps(vector_154, vector_153), vector_4);
                vector_157 = v256_maxps(v256_subps(vector_155, vector_153), vector_4);
                vector_158 =
                    v256_addps(v256_sqrtps(v256_fmadd231ps(v256_mulps(vector_156, vector_156), vector_150, vector_150)), vector_144);
                vector_159 =
                    v256_addps(v256_sqrtps(v256_fmadd231ps(v256_mulps(vector_157, vector_157), vector_151, vector_151)), vector_144);
                vector_141 = v256_blendvps(v256_minps(vector_158, vector_141), vector_158, v256_cmpunordps(vector_141, vector_141));
                vector_142 = v256_blendvps(v256_minps(vector_159, vector_142), vector_159, v256_cmpunordps(vector_142, vector_142));
            }
            vector_160.m256_f32[0] = -8.0;
            vector_160.m256_f32[1] = -8.0;
            vector_160.m256_f32[2] = -8.0;
            vector_160.m256_f32[3] = -8.0;
            vector_160.m256_f32[4] = -8.0;
            vector_160.m256_f32[5] = -8.0;
            vector_160.m256_f32[6] = -8.0;
            vector_160.m256_f32[7] = -8.0;
            vector_161.m256_f32[0] = 0.125;
            vector_161.m256_f32[1] = 0.125;
            vector_161.m256_f32[2] = 0.125;
            vector_161.m256_f32[3] = 0.125;
            vector_161.m256_f32[4] = 0.125;
            vector_161.m256_f32[5] = 0.125;
            vector_161.m256_f32[6] = 0.125;
            vector_161.m256_f32[7] = 0.125;
            vector_2.m256_f32[0] = 1.0;
            vector_2.m256_f32[1] = 1.0;
            vector_2.m256_f32[2] = 1.0;
            vector_2.m256_f32[3] = 1.0;
            vector_2.m256_f32[4] = 1.0;
            vector_2.m256_f32[5] = 1.0;
            vector_2.m256_f32[6] = 1.0;
            vector_2.m256_f32[7] = 1.0;
            vector_7 = vector_334;
            vector_3.m256_f32[0] = 255.0;
            vector_3.m256_f32[1] = 255.0;
            vector_3.m256_f32[2] = 255.0;
            vector_3.m256_f32[3] = 255.0;
            vector_3.m256_f32[4] = 255.0;
            vector_3.m256_f32[5] = 255.0;
            vector_3.m256_f32[6] = 255.0;
            vector_3.m256_f32[7] = 255.0;
            value_5 = 0;
            vector_162 = v256_addps(vector_160, vector_346);
            vector_163 = v256_mulps(v256_addps(vector_160, vector_347), vector_161);
            vector_164 = v256_maxps(v256_mulps(vector_162, vector_161), vector_4);
            vector_165 = v256_minps(v256_maxps(vector_163, vector_4), vector_2);
            vector_166 = v256_minps(vector_164, vector_2);
            while (value_5 != 192) {
                vector_167 = (Vec256)v256_fmadd213ps(v256_subps(vector_3, *(Vec256 *)((char *)&vector_338 + value_5)), vector_166,
                                                     *(Vec256 *)((char *)&vector_338 + value_5));
                *(Vec256 *)((char *)&vector_337 + value_5) =
                    v256_fmadd213ps(v256_subps(vector_3, *(Vec256 *)((char *)&vector_337 + value_5)), vector_165,
                                    *(Vec256 *)((char *)&vector_337 + value_5));
                *(Vec256 *)((char *)&vector_338 + value_5) = vector_167;
                value_5 += 64;
            }
            vector_168.m256_f32[0] = 0.5;
            vector_168.m256_f32[1] = 0.5;
            vector_168.m256_f32[2] = 0.5;
            vector_168.m256_f32[3] = 0.5;
            vector_168.m256_f32[4] = 0.5;
            vector_168.m256_f32[5] = 0.5;
            vector_168.m256_f32[6] = 0.5;
            vector_168.m256_f32[7] = 0.5;
            vector_169.m256_f32[0] = 0.23999999;
            vector_169.m256_f32[1] = 0.23999999;
            vector_169.m256_f32[2] = 0.23999999;
            vector_169.m256_f32[3] = 0.23999999;
            vector_169.m256_f32[4] = 0.23999999;
            vector_169.m256_f32[5] = 0.23999999;
            vector_169.m256_f32[6] = 0.23999999;
            vector_169.m256_f32[7] = 0.23999999;
            vector_170 = v256_subps(vector_168, vector_142);
            vector_171 = v256_subps(vector_168, vector_141);
            vector_6 = vector_344;
            vector_172 = v256_mulps(v256_minps(v256_maxps(vector_170, vector_4), vector_2), vector_169);
            vector_173 = v256_mulps(v256_minps(v256_maxps(vector_171, vector_4), vector_2), vector_169);
            vector_138 = v256_blendvps(v256_maxps(vector_172, (Vec256)vector_328), vector_172,
                                       v256_cmpunordps((Vec256)vector_328, (Vec256)vector_328));
            vector_140 = v256_blendvps(v256_maxps(vector_173, (Vec256)vector_332), vector_173,
                                       v256_cmpunordps((Vec256)vector_332, (Vec256)vector_332));
            break;
        case 1:
            vector_343 = vector_9;
            vector_182.m256_f32[0] = 99.0;
            vector_182.m256_f32[1] = 99.0;
            vector_182.m256_f32[2] = 99.0;
            vector_182.m256_f32[3] = 99.0;
            vector_182.m256_f32[4] = 99.0;
            vector_182.m256_f32[5] = 99.0;
            vector_182.m256_f32[6] = 99.0;
            vector_182.m256_f32[7] = 99.0;
            vector_344 = vector_6;
            value_6 = 0;
            vector_335 = vector_7;
            *(uint64 *)&wide_28 = *(uint64 *)vector_7.m256_f32 & 0x7FFFFFFF7FFFFFFFLL;
            *((uint64 *)&wide_28 + 1) = *(uint64 *)&vector_7.m256_f32[2] & 0x7FFFFFFF7FFFFFFFLL;
            *(uint64 *)&wide_29 = *(uint64 *)&vector_7.m256_f32[4] & 0x7FFFFFFF7FFFFFFFLL;
            *((uint64 *)&wide_29 + 1) = *(uint64 *)&vector_7.m256_f32[6] & 0x7FFFFFFF7FFFFFFFLL;
            *(uint128 *)vector_183.m256_f32 = wide_28;
            *(uint128 *)&vector_183.m256_f32[4] = wide_29;
            *(uint64 *)&wide_30 = *(uint64 *)vector_6.m256_f32 & 0x7FFFFFFF7FFFFFFFLL;
            *((uint64 *)&wide_30 + 1) = *(uint64 *)&vector_6.m256_f32[2] & 0x7FFFFFFF7FFFFFFFLL;
            *(uint64 *)&wide_31 = *(uint64 *)&vector_6.m256_f32[4] & 0x7FFFFFFF7FFFFFFFLL;
            *((uint64 *)&wide_31 + 1) = *(uint64 *)&vector_6.m256_f32[6] & 0x7FFFFFFF7FFFFFFFLL;
            *(uint128 *)vector_184.m256_f32 = wide_30;
            *(uint128 *)&vector_184.m256_f32[4] = wide_31;
            vector_185 = vector_182;
            while (value_6 != 6) {
                LOW32(vector_186.m256_f32[0]) = emotes_data_2c4730[2 * value_6];
                vector_186.m256_f32[1] = vector_186.m256_f32[0];
                vector_186.m256_f32[2] = vector_186.m256_f32[0];
                vector_186.m256_f32[3] = vector_186.m256_f32[0];
                vector_186.m256_f32[4] = vector_186.m256_f32[0];
                vector_186.m256_f32[5] = vector_186.m256_f32[0];
                vector_186.m256_f32[6] = vector_186.m256_f32[0];
                vector_186.m256_f32[7] = vector_186.m256_f32[0];
                *(uint128 *)vector_187.m256_f32 = 0u;
                *(uint64 *)&vector_187.m256_f32[4] = 0;
                *(uint64 *)&vector_187.m256_f32[6] = 0;
                vector_188.m256_f32[0] = -1.7;
                vector_188.m256_f32[1] = -1.7;
                vector_188.m256_f32[2] = -1.7;
                vector_188.m256_f32[3] = -1.7;
                vector_188.m256_f32[4] = -1.7;
                vector_188.m256_f32[5] = -1.7;
                vector_188.m256_f32[6] = -1.7;
                vector_188.m256_f32[7] = -1.7;
                amount_6 = (float)((float)((float)((float)(value_6 * value_6) / -30.0) + 1.0) * 5.0) + 7.5;
                LOW32(vector_189.m256_f32[0]) = emotes_data_2c4730[2 * value_6 + 1];
                vector_189.m256_f32[1] = vector_189.m256_f32[0];
                vector_189.m256_f32[2] = vector_189.m256_f32[0];
                vector_189.m256_f32[3] = vector_189.m256_f32[0];
                vector_189.m256_f32[4] = vector_189.m256_f32[0];
                vector_189.m256_f32[5] = vector_189.m256_f32[0];
                vector_189.m256_f32[6] = vector_189.m256_f32[0];
                vector_189.m256_f32[7] = vector_189.m256_f32[0];
                ++value_6;
                vector_190 = v256_mulps(vector_8, vector_189);
                vector_191 = v256_fmadd213ps(vector_186, vector_183, vector_190);
                vector_192 = v256_fmadd231ps(vector_190, vector_184, vector_186);
                vector_193 = v256_mulps(vector_8, vector_186);
                vector_194 = v256_fmsub213ps(vector_189, vector_184, vector_193);
                vector_195 = v256_fmsub213ps(vector_189, vector_183, vector_193);
                vector_196.m256_f32[0] = amount_6 + 781.5;
                vector_196.m256_f32[1] = amount_6 + 781.5;
                vector_196.m256_f32[2] = amount_6 + 781.5;
                vector_196.m256_f32[3] = amount_6 + 781.5;
                vector_196.m256_f32[4] = amount_6 + 781.5;
                vector_196.m256_f32[5] = amount_6 + 781.5;
                vector_196.m256_f32[6] = amount_6 + 781.5;
                vector_196.m256_f32[7] = amount_6 + 781.5;
                vector_197.m256_f32[0] = amount_6 + -1.7;
                vector_197.m256_f32[1] = amount_6 + -1.7;
                vector_197.m256_f32[2] = amount_6 + -1.7;
                vector_197.m256_f32[3] = amount_6 + -1.7;
                vector_197.m256_f32[4] = amount_6 + -1.7;
                vector_197.m256_f32[5] = amount_6 + -1.7;
                vector_197.m256_f32[6] = amount_6 + -1.7;
                vector_197.m256_f32[7] = amount_6 + -1.7;
                vector_198 = v256_subps(vector_192, vector_196);
                vector_199 = v256_subps(vector_191, vector_196);
                *(uint64 *)&wide_32 = *(uint64 *)vector_198.m256_f32 & 0x7FFFFFFF7FFFFFFFLL;
                *((uint64 *)&wide_32 + 1) = *(uint64 *)&vector_198.m256_f32[2] & 0x7FFFFFFF7FFFFFFFLL;
                *(uint64 *)&wide_33 = *(uint64 *)&vector_198.m256_f32[4] & 0x7FFFFFFF7FFFFFFFLL;
                *((uint64 *)&wide_33 + 1) = *(uint64 *)&vector_198.m256_f32[6] & 0x7FFFFFFF7FFFFFFFLL;
                *(uint128 *)vector_198.m256_f32 = wide_32;
                *(uint128 *)&vector_198.m256_f32[4] = wide_33;
                *(uint64 *)&wide_34 = *(uint64 *)vector_199.m256_f32 & 0x7FFFFFFF7FFFFFFFLL;
                *((uint64 *)&wide_34 + 1) = *(uint64 *)&vector_199.m256_f32[2] & 0x7FFFFFFF7FFFFFFFLL;
                *(uint64 *)&wide_35 = *(uint64 *)&vector_199.m256_f32[4] & 0x7FFFFFFF7FFFFFFFLL;
                *((uint64 *)&wide_35 + 1) = *(uint64 *)&vector_199.m256_f32[6] & 0x7FFFFFFF7FFFFFFFLL;
                *(uint128 *)vector_199.m256_f32 = wide_34;
                *(uint128 *)&vector_199.m256_f32[4] = wide_35;
                vector_200 = v256_maxps(v256_subps(vector_198, vector_197), vector_187);
                vector_201 = v256_maxps(v256_subps(vector_199, vector_197), vector_187);
                vector_202 =
                    v256_addps(v256_sqrtps(v256_fmadd231ps(v256_mulps(vector_200, vector_200), vector_194, vector_194)), vector_188);
                vector_203 =
                    v256_addps(v256_sqrtps(v256_fmadd231ps(v256_mulps(vector_201, vector_201), vector_195, vector_195)), vector_188);
                vector_182 = v256_blendvps(v256_minps(vector_202, vector_182), vector_202, v256_cmpunordps(vector_182, vector_182));
                vector_185 = v256_blendvps(v256_minps(vector_203, vector_185), vector_203, v256_cmpunordps(vector_185, vector_185));
            }
            vector_204.m256_f32[0] = 0.9238795;
            vector_204.m256_f32[1] = 0.9238795;
            vector_204.m256_f32[2] = 0.9238795;
            vector_204.m256_f32[3] = 0.9238795;
            vector_204.m256_f32[4] = 0.9238795;
            vector_204.m256_f32[5] = 0.9238795;
            vector_204.m256_f32[6] = 0.9238795;
            vector_204.m256_f32[7] = 0.9238795;
            vector_205.m256_f32[0] = -764.0;
            vector_205.m256_f32[1] = -764.0;
            vector_205.m256_f32[2] = -764.0;
            vector_205.m256_f32[3] = -764.0;
            vector_205.m256_f32[4] = -764.0;
            vector_205.m256_f32[5] = -764.0;
            vector_205.m256_f32[6] = -764.0;
            vector_205.m256_f32[7] = -764.0;
            *(uint128 *)vector_206.m256_f32 = 0u;
            *(uint64 *)&vector_206.m256_f32[4] = 0;
            *(uint64 *)&vector_206.m256_f32[6] = 0;
            vector_333 = (Vec256)vector_10;
            vector_207 = v256_fmadd213ps(vector_183, vector_204, vector_349);
            vector_208 = v256_fmadd213ps(vector_184, vector_204, vector_349);
            vector_204.m256_f32[0] = 9.1000004;
            vector_204.m256_f32[1] = 9.1000004;
            vector_204.m256_f32[2] = 9.1000004;
            vector_204.m256_f32[3] = 9.1000004;
            vector_204.m256_f32[4] = 9.1000004;
            vector_204.m256_f32[5] = 9.1000004;
            vector_204.m256_f32[6] = 9.1000004;
            vector_204.m256_f32[7] = 9.1000004;
            vector_209 = v256_addps(vector_208, vector_204);
            vector_210 = v256_addps(vector_207, vector_204);
            vector_211 = v256_addps(vector_10, vector_205);
            vector_212 = v256_addps(vector_343, vector_205);
            vector_205.m256_f32[0] = 23.299999;
            vector_205.m256_f32[1] = 23.299999;
            vector_205.m256_f32[2] = 23.299999;
            vector_205.m256_f32[3] = 23.299999;
            vector_205.m256_f32[4] = 23.299999;
            vector_205.m256_f32[5] = 23.299999;
            vector_205.m256_f32[6] = 23.299999;
            vector_205.m256_f32[7] = 23.299999;
            vector_213 = v256_addps(vector_210, vector_205);
            vector_214 = v256_addps(vector_212, vector_205);
            vector_215 = v256_addps(vector_209, vector_205);
            vector_216 = v256_addps(vector_211, vector_205);
            vector_217 = v256_cmpunordps(vector_213, vector_213);
            vector_218 = v256_cmpunordps(vector_215, vector_215);
            vector_219 = v256_blendvps(v256_maxps(vector_214, vector_213), vector_214, vector_217);
            vector_220 = v256_maxps(vector_214, vector_206);
            vector_221 = v256_blendvps(v256_maxps(vector_216, vector_215), vector_216, vector_218);
            vector_222 = v256_maxps(vector_216, vector_206);
            vector_223 = v256_minps(vector_221, vector_206);
            vector_329 = v256_maxps(vector_213, vector_206);
            vector_221.m256_f32[0] = 346.79999;
            vector_221.m256_f32[1] = 346.79999;
            vector_221.m256_f32[2] = 346.79999;
            vector_221.m256_f32[3] = 346.79999;
            vector_221.m256_f32[4] = 346.79999;
            vector_221.m256_f32[5] = 346.79999;
            vector_221.m256_f32[6] = 346.79999;
            vector_221.m256_f32[7] = 346.79999;
            vector_224 = v256_addps(v256_minps(vector_219, vector_206),
                                    v256_sqrtps(v256_fmadd231ps(v256_mulps(vector_220, vector_220), vector_329, vector_329)));
            vector_225 = v256_maxps(vector_215, vector_206);
            vector_226 = v256_addps(vector_223, v256_sqrtps(v256_fmadd231ps(v256_mulps(vector_222, vector_222), vector_225, vector_225)));
            vector_227 = v256_subps(vector_221, vector_10);
            vector_228.m256_f32[0] = -62.0;
            vector_228.m256_f32[1] = -62.0;
            vector_228.m256_f32[2] = -62.0;
            vector_228.m256_f32[3] = -62.0;
            vector_228.m256_f32[4] = -62.0;
            vector_228.m256_f32[5] = -62.0;
            vector_228.m256_f32[6] = -62.0;
            vector_228.m256_f32[7] = -62.0;
            vector_229 = v256_addps(vector_227, vector_205);
            vector_230 = v256_blendvps(v256_maxps(vector_229, vector_215), vector_229, vector_218);
            vector_231 = v256_addps(v256_subps(vector_221, vector_343), vector_205);
            vector_205.m256_f32[0] = -23.299999;
            vector_205.m256_f32[1] = -23.299999;
            vector_205.m256_f32[2] = -23.299999;
            vector_205.m256_f32[3] = -23.299999;
            vector_205.m256_f32[4] = -23.299999;
            vector_205.m256_f32[5] = -23.299999;
            vector_205.m256_f32[6] = -23.299999;
            vector_205.m256_f32[7] = -23.299999;
            vector_232 = v256_blendvps(v256_maxps(vector_231, vector_213), vector_231, vector_217);
            vector_233 = v256_maxps(vector_229, vector_206);
            *(uint128 *)vector_4.m256_f32 = 0u;
            *(uint64 *)&vector_4.m256_f32[4] = 0;
            *(uint64 *)&vector_4.m256_f32[6] = 0;
            vector_234 = v256_maxps(vector_231, vector_4);
            vector_235 = v256_addps(vector_226, vector_205);
            vector_236 = v256_addps(vector_224, vector_205);
            vector_237 = v256_sqrtps(v256_fmadd231ps(v256_mulps(vector_234, vector_234), vector_329, vector_329));
            vector_2.m256_f32[0] = 1.0;
            vector_2.m256_f32[1] = 1.0;
            vector_2.m256_f32[2] = 1.0;
            vector_2.m256_f32[3] = 1.0;
            vector_2.m256_f32[4] = 1.0;
            vector_2.m256_f32[5] = 1.0;
            vector_2.m256_f32[6] = 1.0;
            vector_2.m256_f32[7] = 1.0;
            vector_238 = v256_addps(v256_sqrtps(v256_fmadd231ps(v256_mulps(vector_233, vector_233), vector_225, vector_225)),
                                    v256_minps(vector_230, vector_4));
            vector_239 = v256_addps(vector_237, v256_minps(vector_232, vector_4));
            vector_237.m256_f32[0] = 15.0;
            vector_237.m256_f32[1] = 15.0;
            vector_237.m256_f32[2] = 15.0;
            vector_237.m256_f32[3] = 15.0;
            vector_237.m256_f32[4] = 15.0;
            vector_237.m256_f32[5] = 15.0;
            vector_237.m256_f32[6] = 15.0;
            vector_237.m256_f32[7] = 15.0;
            vector_240 = v256_addps(vector_239, vector_205);
            vector_241 = v256_addps(vector_238, vector_205);
            vector_205.m256_f32[0] = 0.30000001;
            vector_205.m256_f32[1] = 0.30000001;
            vector_205.m256_f32[2] = 0.30000001;
            vector_205.m256_f32[3] = 0.30000001;
            vector_205.m256_f32[4] = 0.30000001;
            vector_205.m256_f32[5] = 0.30000001;
            vector_205.m256_f32[6] = 0.30000001;
            vector_205.m256_f32[7] = 0.30000001;
            vector_242 = v256_blendvps(v256_maxps(vector_241, vector_235), vector_241, v256_cmpunordps(vector_235, vector_235));
            vector_243 = v256_blendvps(v256_maxps(vector_240, vector_236), vector_240, v256_cmpunordps(vector_236, vector_236));
            vector_244 = v256_minps(v256_maxps(v256_subps(vector_2, v256_divps(vector_243, vector_237)), vector_4), vector_2);
            vector_245 = v256_minps(v256_maxps(v256_subps(vector_2, v256_divps(vector_242, vector_237)), vector_4), vector_2);
            vector_246 = v256_minps(v256_maxps(v256_addps(vector_2, v256_divps(vector_242, vector_228)), vector_4), vector_2);
            vector_247 = v256_mulps(vector_246, v256_mulps(vector_246, v256_mulps(vector_246, vector_205)));
            vector_246.m256_f32[0] = 0.46000001;
            vector_246.m256_f32[1] = 0.46000001;
            vector_246.m256_f32[2] = 0.46000001;
            vector_246.m256_f32[3] = 0.46000001;
            vector_246.m256_f32[4] = 0.46000001;
            vector_246.m256_f32[5] = 0.46000001;
            vector_246.m256_f32[6] = 0.46000001;
            vector_246.m256_f32[7] = 0.46000001;
            vector_248 = v256_fmadd231ps(vector_247, vector_245, v256_mulps(vector_245, vector_246));
            vector_249 = v256_divps(vector_243, vector_228);
            vector_228.m256_f32[0] = 764.0;
            vector_228.m256_f32[1] = 764.0;
            vector_228.m256_f32[2] = 764.0;
            vector_228.m256_f32[3] = 764.0;
            vector_228.m256_f32[4] = 764.0;
            vector_228.m256_f32[5] = 764.0;
            vector_228.m256_f32[6] = 764.0;
            vector_228.m256_f32[7] = 764.0;
            vector_250 = v256_minps(v256_maxps(v256_addps(vector_2, vector_249), vector_4), vector_2);
            vector_251 = v256_mulps(vector_250, vector_205);
            vector_252 = v256_subps(vector_228, vector_343);
            vector_253.m256_f32[0] = -0.37;
            vector_253.m256_f32[1] = -0.37;
            vector_253.m256_f32[2] = -0.37;
            vector_253.m256_f32[3] = -0.37;
            vector_253.m256_f32[4] = -0.37;
            vector_253.m256_f32[5] = -0.37;
            vector_253.m256_f32[6] = -0.37;
            vector_253.m256_f32[7] = -0.37;
            vector_254 =
                v256_fmadd231ps(v256_mulps(vector_250, v256_mulps(vector_250, vector_251)), vector_244, v256_mulps(vector_244, vector_246));
            vector_244.m256_f32[0] = 0.5;
            vector_244.m256_f32[1] = 0.5;
            vector_244.m256_f32[2] = 0.5;
            vector_244.m256_f32[3] = 0.5;
            vector_244.m256_f32[4] = 0.5;
            vector_244.m256_f32[5] = 0.5;
            vector_244.m256_f32[6] = 0.5;
            vector_244.m256_f32[7] = 0.5;
            vector_255 = v256_minps(v256_maxps(v256_subps(vector_244, vector_243), vector_4), vector_2);
            vector_251.m256_f32[0] = 417.20001;
            vector_251.m256_f32[1] = 417.20001;
            vector_251.m256_f32[2] = 417.20001;
            vector_251.m256_f32[3] = 417.20001;
            vector_251.m256_f32[4] = 417.20001;
            vector_251.m256_f32[5] = 417.20001;
            vector_251.m256_f32[6] = 417.20001;
            vector_251.m256_f32[7] = 417.20001;
            vector_256 = v256_minps(v256_maxps(v256_subps(vector_244, vector_242), vector_4), vector_2);
            vector_257 = v256_divps(v256_subps(vector_228, (Vec256)vector_333), vector_251);
            vector_258 = v256_fmadd213ps(v256_mulps(vector_255, vector_253),
                                         v256_minps(v256_maxps(v256_divps(vector_252, vector_251), vector_4), vector_2), vector_2);
            vector_259 = v256_mulps(vector_253, vector_256);
            vector_3.m256_f32[0] = 255.0;
            vector_3.m256_f32[1] = 255.0;
            vector_3.m256_f32[2] = 255.0;
            vector_3.m256_f32[3] = 255.0;
            vector_3.m256_f32[4] = 255.0;
            vector_3.m256_f32[5] = 255.0;
            vector_3.m256_f32[6] = 255.0;
            vector_3.m256_f32[7] = 255.0;
            vector_260 = v256_fmadd213ps(vector_259, v256_minps(v256_maxps(vector_257, vector_4), vector_2), vector_2);
            vector_261 = v256_divps(vector_182, vector_237);
            vector_341 = v256_mulps(vector_3, vector_258);
            vector_342 = v256_mulps(vector_3, vector_260);
            vector_339 = vector_341;
            vector_340 = vector_342;
            vector_337 = vector_341;
            vector_262 = v256_divps(vector_185, vector_237);
            vector_338 = vector_342;
            vector_7 = vector_335;
            vector_263 = v256_minps(v256_maxps(v256_subps(vector_2, vector_261), vector_4), vector_2);
            vector_264 = v256_minps(v256_maxps(v256_subps(vector_2, vector_262), vector_4), vector_2);
            vector_265 =
                v256_fmadd213ps(v256_mulps(vector_264, v256_mulps(v256_subps(vector_2, vector_254), vector_264)), vector_244, vector_254);
            vector_264.m256_f32[0] = 0.97000003;
            vector_264.m256_f32[1] = 0.97000003;
            vector_264.m256_f32[2] = 0.97000003;
            vector_264.m256_f32[3] = 0.97000003;
            vector_264.m256_f32[4] = 0.97000003;
            vector_264.m256_f32[5] = 0.97000003;
            vector_264.m256_f32[6] = 0.97000003;
            vector_264.m256_f32[7] = 0.97000003;
            vector_266 = v256_maxps(
                v256_fmadd213ps(v256_mulps(vector_263, v256_mulps(v256_subps(vector_2, vector_248), vector_263)), vector_244, vector_248),
                v256_minps(v256_maxps(v256_subps(vector_244, vector_182), vector_4), vector_2));
            vector_138 = v256_fmadd231ps(
                v256_mulps(v256_subps(vector_2, vector_255),
                           v256_maxps(vector_265, v256_minps(v256_maxps(v256_subps(vector_244, vector_185), vector_4), vector_2))),
                vector_264, vector_255);
            vector_6 = vector_344;
            vector_140 = v256_fmadd231ps(v256_mulps(v256_subps(vector_2, vector_256), vector_266), vector_264, vector_256);
            break;
        case 3:
            vector_267.m256_f32[0] = -317.39999;
            vector_267.m256_f32[1] = -317.39999;
            vector_267.m256_f32[2] = -317.39999;
            vector_267.m256_f32[3] = -317.39999;
            vector_267.m256_f32[4] = -317.39999;
            vector_267.m256_f32[5] = -317.39999;
            vector_267.m256_f32[6] = -317.39999;
            vector_267.m256_f32[7] = -317.39999;
            vector_268.m256_f32[0] = 0.5;
            vector_268.m256_f32[1] = 0.5;
            vector_268.m256_f32[2] = 0.5;
            vector_268.m256_f32[3] = 0.5;
            vector_268.m256_f32[4] = 0.5;
            vector_268.m256_f32[5] = 0.5;
            vector_268.m256_f32[6] = 0.5;
            vector_268.m256_f32[7] = 0.5;
            vector_269 = vector_10;
            vector_270 = vector_9;
            wide_36 = *(uint128 *)vector_6.m256_f32;
            wide_37 = *(uint128 *)&vector_6.m256_f32[4];
            vector_336 = vector_7;
            vector_271.m256_f32[0] = -2.0;
            vector_271.m256_f32[1] = -2.0;
            vector_271.m256_f32[2] = -2.0;
            vector_271.m256_f32[3] = -2.0;
            vector_271.m256_f32[4] = -2.0;
            vector_271.m256_f32[5] = -2.0;
            vector_271.m256_f32[6] = -2.0;
            vector_271.m256_f32[7] = -2.0;
            pointer_3 = &vector_337;
            value_7 = 0;
            vector_272 = v256_addps(vector_269, vector_267);
            vector_273 = v256_addps(vector_270, vector_267);
            vector_267.m256_f32[0] = 2.2;
            vector_267.m256_f32[1] = 2.2;
            vector_267.m256_f32[2] = 2.2;
            vector_267.m256_f32[3] = 2.2;
            vector_267.m256_f32[4] = 2.2;
            vector_267.m256_f32[5] = 2.2;
            vector_267.m256_f32[6] = 2.2;
            vector_267.m256_f32[7] = 2.2;
            vector_274 = v256_subps(vector_268, vector_272);
            vector_275 = v256_minps(v256_maxps(v256_subps(vector_268, vector_273), vector_4), vector_2);
            vector_268.m256_f32[0] = NAN;
            vector_268.m256_f32[1] = NAN;
            vector_268.m256_f32[2] = NAN;
            vector_268.m256_f32[3] = NAN;
            vector_268.m256_f32[4] = NAN;
            vector_268.m256_f32[5] = NAN;
            vector_268.m256_f32[6] = NAN;
            vector_268.m256_f32[7] = NAN;
            *(uint64 *)&wide_38 = *(uint64 *)vector_272.m256_f32 & *(uint64 *)vector_268.m256_f32;
            *((uint64 *)&wide_38 + 1) = *(uint64 *)&vector_272.m256_f32[2] & *(uint64 *)&vector_268.m256_f32[2];
            *(uint64 *)&wide_39 = *(uint64 *)&vector_272.m256_f32[4] & *(uint64 *)&vector_268.m256_f32[4];
            *((uint64 *)&wide_39 + 1) = *(uint64 *)&vector_272.m256_f32[6] & *(uint64 *)&vector_268.m256_f32[6];
            *(uint128 *)vector_272.m256_f32 = wide_38;
            *(uint128 *)&vector_272.m256_f32[4] = wide_39;
            *(uint64 *)&wide_40 = *(uint64 *)vector_273.m256_f32 & *(uint64 *)vector_268.m256_f32;
            *((uint64 *)&wide_40 + 1) = *(uint64 *)&vector_273.m256_f32[2] & *(uint64 *)&vector_268.m256_f32[2];
            *(uint64 *)&wide_41 = *(uint64 *)&vector_273.m256_f32[4] & *(uint64 *)&vector_268.m256_f32[4];
            *((uint64 *)&wide_41 + 1) = *(uint64 *)&vector_273.m256_f32[6] & *(uint64 *)&vector_268.m256_f32[6];
            *(uint128 *)vector_273.m256_f32 = wide_40;
            *(uint128 *)&vector_273.m256_f32[4] = wide_41;
            vector_276 = v256_subps(vector_267, vector_273);
            vector_277 = v256_subps(vector_267, vector_272);
            vector_267.m256_f32[0] = 0.34;
            vector_267.m256_f32[1] = 0.34;
            vector_267.m256_f32[2] = 0.34;
            vector_267.m256_f32[3] = 0.34;
            vector_267.m256_f32[4] = 0.34;
            vector_267.m256_f32[5] = 0.34;
            vector_267.m256_f32[6] = 0.34;
            vector_267.m256_f32[7] = 0.34;
            vector_278 = v256_mulps(v256_minps(v256_maxps(vector_276, vector_4), vector_2), vector_267);
            vector_276.m256_f32[0] = 0.88;
            vector_276.m256_f32[1] = 0.88;
            vector_276.m256_f32[2] = 0.88;
            vector_276.m256_f32[3] = 0.88;
            vector_276.m256_f32[4] = 0.88;
            vector_276.m256_f32[5] = 0.88;
            vector_276.m256_f32[6] = 0.88;
            vector_276.m256_f32[7] = 0.88;
            vector_279 = v256_mulps(v256_minps(v256_maxps(vector_277, vector_4), vector_2), vector_267);
            vector_267.m256_f32[0] = -330.0;
            vector_267.m256_f32[1] = -330.0;
            vector_267.m256_f32[2] = -330.0;
            vector_267.m256_f32[3] = -330.0;
            vector_267.m256_f32[4] = -330.0;
            vector_267.m256_f32[5] = -330.0;
            vector_267.m256_f32[6] = -330.0;
            vector_267.m256_f32[7] = -330.0;
            vector_280 = v256_mulps(vector_275, vector_276);
            vector_281 = v256_mulps(v256_minps(v256_maxps(vector_274, vector_4), vector_2), vector_276);
            vector_282 = v256_divps(vector_269, vector_267);
            vector_269.m256_f32[0] = 3.0;
            vector_269.m256_f32[1] = 3.0;
            vector_269.m256_f32[2] = 3.0;
            vector_269.m256_f32[3] = 3.0;
            vector_269.m256_f32[4] = 3.0;
            vector_269.m256_f32[5] = 3.0;
            vector_269.m256_f32[6] = 3.0;
            vector_269.m256_f32[7] = 3.0;
            vector_283 = v256_maxps(v256_addps(vector_2, vector_282), vector_4);
            vector_284 = v256_maxps(v256_addps(vector_2, v256_divps(vector_270, vector_267)), vector_4);
            vector_285.m256_f32[0] = 0.001;
            vector_285.m256_f32[1] = 0.001;
            vector_285.m256_f32[2] = 0.001;
            vector_285.m256_f32[3] = 0.001;
            vector_285.m256_f32[4] = 0.001;
            vector_285.m256_f32[5] = 0.001;
            vector_285.m256_f32[6] = 0.001;
            vector_285.m256_f32[7] = 0.001;
            vector_286 = v256_minps(vector_284, vector_2);
            vector_287 = v256_minps(vector_283, vector_2);
            vector_288 = v256_mulps(vector_287, vector_287);
            vector_289 = v256_fmadd213ps(vector_287, vector_271, vector_269);
            vector_290 = v256_mulps(vector_286, vector_286);
            vector_291 = v256_fmadd213ps(vector_286, vector_271, vector_269);
            vector_292 = v256_subps(vector_2, vector_278);
            vector_293 = v256_subps(vector_2, vector_279);
            vector_294 = v256_mulps(vector_288, vector_289);
            vector_295 = v256_mulps(vector_290, vector_291);
            vector_138 = v256_fmadd213ps(vector_292, vector_280, vector_278);
            vector_140 = v256_fmadd213ps(vector_293, vector_281, vector_279);
            vector_296 = v256_maxps(vector_138, vector_285);
            vector_297 = v256_maxps(vector_140, vector_285);
            while (value_7 != 12) {
                vector_298.m256_f32[0] = 8.0;
                vector_298.m256_f32[1] = 8.0;
                vector_298.m256_f32[2] = 8.0;
                vector_298.m256_f32[3] = 8.0;
                vector_298.m256_f32[4] = 8.0;
                vector_298.m256_f32[5] = 8.0;
                vector_298.m256_f32[6] = 8.0;
                vector_298.m256_f32[7] = 8.0;
                vector_299.m256_f32[0] = *(float *)((char *)&emotes_data_2c4718 + value_7);
                vector_299.m256_f32[1] = vector_299.m256_f32[0];
                vector_299.m256_f32[2] = vector_299.m256_f32[0];
                vector_299.m256_f32[3] = vector_299.m256_f32[0];
                vector_299.m256_f32[4] = vector_299.m256_f32[0];
                vector_299.m256_f32[5] = vector_299.m256_f32[0];
                vector_299.m256_f32[6] = vector_299.m256_f32[0];
                vector_299.m256_f32[7] = vector_299.m256_f32[0];
                value_7 += 4;
                vector_300 = v256_fmadd213ps(vector_298, vector_295, vector_299);
                vector_301 = v256_fmadd231ps(vector_299, vector_294, vector_298);
                vector_298.m256_f32[0] = 255.0;
                vector_298.m256_f32[1] = 255.0;
                vector_298.m256_f32[2] = 255.0;
                vector_298.m256_f32[3] = 255.0;
                vector_298.m256_f32[4] = 255.0;
                vector_298.m256_f32[5] = 255.0;
                vector_298.m256_f32[6] = 255.0;
                vector_298.m256_f32[7] = 255.0;
                pointer_3[1] = v256_divps(
                    v256_fmadd231ps(v256_mulps(vector_293, v256_mulps(vector_281, vector_301)), vector_279, vector_298), vector_297);
                *pointer_3 = v256_divps(v256_fmadd231ps(v256_mulps(vector_292, v256_mulps(vector_300, vector_280)), vector_278, vector_298),
                                        vector_296);
                pointer_3 += 2;
            }
            vector_7 = vector_336;
            vector_8 = vector_348;
            vector_2.m256_f32[0] = 1.0;
            vector_2.m256_f32[1] = 1.0;
            vector_2.m256_f32[2] = 1.0;
            vector_2.m256_f32[3] = 1.0;
            vector_2.m256_f32[4] = 1.0;
            vector_2.m256_f32[5] = 1.0;
            vector_2.m256_f32[6] = 1.0;
            vector_2.m256_f32[7] = 1.0;
            vector_3.m256_f32[0] = 255.0;
            vector_3.m256_f32[1] = 255.0;
            vector_3.m256_f32[2] = 255.0;
            vector_3.m256_f32[3] = 255.0;
            vector_3.m256_f32[4] = 255.0;
            vector_3.m256_f32[5] = 255.0;
            vector_3.m256_f32[6] = 255.0;
            vector_3.m256_f32[7] = 255.0;
            *(uint128 *)vector_6.m256_f32 = wide_36;
            *(uint128 *)&vector_6.m256_f32[4] = wide_37;
            *(uint128 *)vector_4.m256_f32 = 0u;
            *(uint64 *)&vector_4.m256_f32[4] = 0;
            *(uint64 *)&vector_4.m256_f32[6] = 0;
            break;
        case 5:
            vector_302.m256_f32[0] = -8.0;
            vector_302.m256_f32[1] = -8.0;
            vector_302.m256_f32[2] = -8.0;
            vector_302.m256_f32[3] = -8.0;
            vector_302.m256_f32[4] = -8.0;
            vector_302.m256_f32[5] = -8.0;
            vector_302.m256_f32[6] = -8.0;
            vector_302.m256_f32[7] = -8.0;
            vector_303.m256_f32[0] = 1024.0;
            vector_303.m256_f32[1] = 1024.0;
            vector_303.m256_f32[2] = 1024.0;
            vector_303.m256_f32[3] = 1024.0;
            vector_303.m256_f32[4] = 1024.0;
            vector_303.m256_f32[5] = 1024.0;
            vector_303.m256_f32[6] = 1024.0;
            vector_303.m256_f32[7] = 1024.0;
            vector_304.m256_f32[0] = 3.0;
            vector_304.m256_f32[1] = 3.0;
            vector_304.m256_f32[2] = 3.0;
            vector_304.m256_f32[3] = 3.0;
            vector_304.m256_f32[4] = 3.0;
            vector_304.m256_f32[5] = 3.0;
            vector_304.m256_f32[6] = 3.0;
            vector_304.m256_f32[7] = 3.0;
            vector_305.m256_f32[0] = -2.0;
            vector_305.m256_f32[1] = -2.0;
            vector_305.m256_f32[2] = -2.0;
            vector_305.m256_f32[3] = -2.0;
            vector_305.m256_f32[4] = -2.0;
            vector_305.m256_f32[5] = -2.0;
            vector_305.m256_f32[6] = -2.0;
            vector_305.m256_f32[7] = -2.0;
            vector_342 = vector_4;
            vector_341 = vector_4;
            vector_340 = vector_4;
            vector_339 = vector_4;
            vector_338 = vector_4;
            vector_337 = vector_4;
            vector_306 = v256_fmadd213ps(vector_9, vector_302, vector_303);
            vector_307 = v256_fmadd213ps(vector_10, vector_302, vector_303);
            vector_303.m256_f32[0] = 244.0;
            vector_303.m256_f32[1] = 244.0;
            vector_303.m256_f32[2] = 244.0;
            vector_303.m256_f32[3] = 244.0;
            vector_303.m256_f32[4] = 244.0;
            vector_303.m256_f32[5] = 244.0;
            vector_303.m256_f32[6] = 244.0;
            vector_303.m256_f32[7] = 244.0;
            vector_308 = v256_minps(v256_maxps(v256_divps(vector_307, vector_303), vector_4), vector_2);
            vector_309 = v256_minps(v256_maxps(v256_divps(vector_306, vector_303), vector_4), vector_2);
            vector_310 = v256_mulps(vector_309, vector_309);
            vector_311 = v256_fmadd213ps(vector_309, vector_305, vector_304);
            vector_312 = v256_mulps(vector_308, vector_308);
            vector_313 = v256_fmadd213ps(vector_308, vector_305, vector_304);
            vector_304.m256_f32[0] = 0.41999999;
            vector_304.m256_f32[1] = 0.41999999;
            vector_304.m256_f32[2] = 0.41999999;
            vector_304.m256_f32[3] = 0.41999999;
            vector_304.m256_f32[4] = 0.41999999;
            vector_304.m256_f32[5] = 0.41999999;
            vector_304.m256_f32[6] = 0.41999999;
            vector_304.m256_f32[7] = 0.41999999;
            vector_138 = v256_mulps(v256_mulps(vector_310, vector_311), vector_304);
            vector_140 = v256_mulps(v256_mulps(vector_312, vector_313), vector_304);
            break;
        default:
            vector_174.m256_f32[0] = -14.8;
            vector_174.m256_f32[1] = -14.8;
            vector_174.m256_f32[2] = -14.8;
            vector_174.m256_f32[3] = -14.8;
            vector_174.m256_f32[4] = -14.8;
            vector_174.m256_f32[5] = -14.8;
            vector_174.m256_f32[6] = -14.8;
            vector_174.m256_f32[7] = -14.8;
            vector_175.m256_f32[0] = -0.03125;
            vector_175.m256_f32[1] = -0.03125;
            vector_175.m256_f32[2] = -0.03125;
            vector_175.m256_f32[3] = -0.03125;
            vector_175.m256_f32[4] = -0.03125;
            vector_175.m256_f32[5] = -0.03125;
            vector_175.m256_f32[6] = -0.03125;
            vector_175.m256_f32[7] = -0.03125;
            vector_176.m256_f32[0] = 0.41999999;
            vector_176.m256_f32[1] = 0.41999999;
            vector_176.m256_f32[2] = 0.41999999;
            vector_176.m256_f32[3] = 0.41999999;
            vector_176.m256_f32[4] = 0.41999999;
            vector_176.m256_f32[5] = 0.41999999;
            vector_176.m256_f32[6] = 0.41999999;
            vector_176.m256_f32[7] = 0.41999999;
            vector_177 = v256_addps(vector_9, vector_174);
            vector_178 = v256_mulps(v256_addps(vector_10, vector_174), vector_175);
            vector_179 = v256_mulps(vector_177, vector_175);
            vector_175.m256_f32[0] = 15.3;
            vector_175.m256_f32[1] = 15.3;
            vector_175.m256_f32[2] = 15.3;
            vector_175.m256_f32[3] = 15.3;
            vector_175.m256_f32[4] = 15.3;
            vector_175.m256_f32[5] = 15.3;
            vector_175.m256_f32[6] = 15.3;
            vector_175.m256_f32[7] = 15.3;
            vector_180 = v256_minps(v256_maxps(v256_addps(vector_2, vector_179), vector_4), vector_2);
            vector_181 = v256_minps(v256_maxps(v256_addps(vector_2, vector_178), vector_4), vector_2);
            vector_140 = v256_maxps(v256_mulps(vector_181, v256_mulps(vector_181, v256_mulps(vector_181, vector_176))),
                                    v256_minps(v256_maxps(v256_subps(vector_175, vector_10), vector_4), vector_2));
            vector_138 = v256_maxps(v256_mulps(vector_180, v256_mulps(vector_180, v256_mulps(vector_180, vector_176))),
                                    v256_minps(v256_maxps(v256_subps(vector_175, vector_9), vector_4), vector_2));
        LABEL_20:
            vector_342 = vector_3;
            vector_341 = vector_3;
            vector_340 = vector_3;
            vector_339 = vector_3;
            vector_338 = vector_3;
            vector_337 = vector_3;
            break;
        }
        vector_314.m256_f32[0] = 0.0625;
        vector_314.m256_f32[1] = 0.0625;
        vector_314.m256_f32[2] = 0.0625;
        vector_314.m256_f32[3] = 0.0625;
        vector_314.m256_f32[4] = 0.0625;
        vector_314.m256_f32[5] = 0.0625;
        vector_314.m256_f32[6] = 0.0625;
        vector_314.m256_f32[7] = 0.0625;
        vector_315 = v256_mulps(vector_314, pointer_1[1]);
        vector_316 = v256_mulps(vector_314, *pointer_1);
        vector_317 = v256_cvttps2dq(v256_minps(v256_maxps(v256_addps(vector_315, vector_338), vector_4), vector_3));
        vector_318 = v256_cvttps2dq(v256_minps(v256_maxps(v256_addps(vector_316, vector_337), vector_4), vector_3));
        vector_319 = v256_pslld(v256_cvttps2dq(v256_minps(v256_maxps(v256_addps(vector_315, vector_340), vector_4), vector_3)), 8);
        *(uint64 *)&wide_42 = vector_319.m256i_i64[0] | vector_317.m256i_i64[0];
        *((uint64 *)&wide_42 + 1) = vector_319.m256i_i64[1] | vector_317.m256i_i64[1];
        *(uint64 *)&wide_43 = vector_319.m256i_i64[2] | vector_317.m256i_i64[2];
        *((uint64 *)&wide_43 + 1) = vector_319.m256i_i64[3] | vector_317.m256i_i64[3];
        *(uint128 *)vector_317.m256i_i8 = wide_42;
        *(uint128 *)&vector_317.m256i_u64[2] = wide_43;
        vector_320 = v256_pslld(v256_cvttps2dq(v256_minps(v256_maxps(v256_addps(vector_316, vector_339), vector_4), vector_3)), 8);
        *(uint64 *)&wide_44 = vector_320.m256i_i64[0] | vector_318.m256i_i64[0];
        *((uint64 *)&wide_44 + 1) = vector_320.m256i_i64[1] | vector_318.m256i_i64[1];
        *(uint64 *)&wide_45 = vector_320.m256i_i64[2] | vector_318.m256i_i64[2];
        *((uint64 *)&wide_45 + 1) = vector_320.m256i_i64[3] | vector_318.m256i_i64[3];
        *(uint128 *)vector_318.m256i_i8 = wide_44;
        *(uint128 *)&vector_318.m256i_u64[2] = wide_45;
        vector_321 = v256_addps(vector_316, vector_341);
        vector_322 = (Vec256)v256_pslld(
            v256_cvttps2dq(v256_minps(v256_maxps(v256_fmadd213ps(vector_140, vector_3, vector_315), vector_4), vector_3)), 24);
        vector_323 =
            v256_pslld(v256_cvttps2dq(v256_minps(v256_maxps(v256_fmadd213ps(vector_138, vector_3, vector_316), vector_4), vector_3)), 24);
        vector_324 = v256_pslld(v256_cvttps2dq(v256_minps(v256_maxps(vector_321, vector_4), vector_3)), 16);
        *(uint64 *)&wide_46 = wide_44 | vector_324.m256i_i64[0];
        *((uint64 *)&wide_46 + 1) = vector_318.m256i_i64[1] | vector_324.m256i_i64[1];
        *(uint64 *)&wide_47 = wide_45 | vector_324.m256i_i64[2];
        *((uint64 *)&wide_47 + 1) = vector_318.m256i_i64[3] | vector_324.m256i_i64[3];
        *(uint128 *)vector_318.m256i_i8 = wide_46;
        *(uint128 *)&vector_318.m256i_u64[2] = wide_47;
        vector_325 = v256_pslld(v256_cvttps2dq(v256_minps(v256_maxps(v256_addps(vector_315, vector_342), vector_4), vector_3)), 16);
        *(uint64 *)&wide_48 = wide_42 | vector_325.m256i_i64[0];
        *((uint64 *)&wide_48 + 1) = vector_317.m256i_i64[1] | vector_325.m256i_i64[1];
        *(uint64 *)&wide_49 = wide_43 | vector_325.m256i_i64[2];
        *((uint64 *)&wide_49 + 1) = vector_317.m256i_i64[3] | vector_325.m256i_i64[3];
        *(uint128 *)vector_317.m256i_i8 = wide_48;
        *(uint128 *)&vector_317.m256i_u64[2] = wide_49;
        *(uint64 *)&wide_50 = wide_46 | vector_323.m256i_i64[0];
        *((uint64 *)&wide_50 + 1) = vector_318.m256i_i64[1] | vector_323.m256i_i64[1];
        *(uint64 *)&wide_51 = wide_47 | vector_323.m256i_i64[2];
        *((uint64 *)&wide_51 + 1) = vector_318.m256i_i64[3] | vector_323.m256i_i64[3];
        *(uint64 *)&wide_52 = wide_42 | vector_325.m256i_i64[0] | *(uint64 *)vector_322.m256_f32;
        *((uint64 *)&wide_52 + 1) = vector_317.m256i_i64[1] | *(uint64 *)&vector_322.m256_f32[2];
        *(uint64 *)&wide_53 = wide_43 | vector_325.m256i_i64[2] | *(uint64 *)&vector_322.m256_f32[4];
        *((uint64 *)&wide_53 + 1) = vector_317.m256i_i64[3] | *(uint64 *)&vector_322.m256_f32[6];
        *(uint128 *)(arg_3 + 4 * value_1) = wide_50;
        *(uint128 *)(arg_3 + 4 * value_1 + 16) = wide_51;
        *(uint128 *)(arg_3 + 4 * value_1 + 32) = wide_52;
        *(uint128 *)(arg_3 + 4 * value_1 + 48) = wide_53;
        vector_322.m256_f32[0] = 16.0;
        vector_322.m256_f32[1] = 16.0;
        vector_322.m256_f32[2] = 16.0;
        vector_322.m256_f32[3] = 16.0;
        vector_322.m256_f32[4] = 16.0;
        vector_322.m256_f32[5] = 16.0;
        vector_322.m256_f32[6] = 16.0;
        vector_322.m256_f32[7] = 16.0;
        value_1 += 16;
        vector_7 = v256_addps(vector_7, vector_322);
        vector_6 = v256_addps(vector_6, vector_322);
    }
    return result;
}

// Returns the checked pixel data of one texture entry.
int64 get_wheel_texture_data(int64 arg_1, uint32 arg_2) {
    uint64 value_1;
    int64 value_2;

    value_1 = (uint64)arg_2 << 7;
    if (*(uint32 *)(arg_1 + value_1 + 124) == 50176 &&
        (value_2 = *(uint32 *)(arg_1 + value_1 + 120), is_range_inside_emote_file(arg_1, *(uint32 *)(arg_1 + value_1 + 120), 0xC400u)))
        return value_2 + arg_1;
    else
        return 0;
}

// Draws a label, splitting it into two lines if too wide.
int64 draw_wrapped_wheel_label(int64 arg_1, int64 arg_2, int64 text, int16 *pointer_1) {
    int64 value_1, value_5, i, value_6, value_7, value_8, value_10, value_11, text_2, value_15, row_alpha, value_17, value_18;
    int value_2, value_3, value_12, value_13, value_14, value_16;
    uint64 value_4;
    uint32 value_9;
    double draw_centered_wheel_text_2, draw_centered_wheel_text_3, amount_1, draw_centered_wheel_text_4;
    uint8 buffer_1[248];

    value_1 = -1;
    while (*(uint8 *)(text + value_1++ + 1) != 0)
        ;
    value_2 = pointer_1[4];
    value_3 = pointer_1[2];
    row_alpha = arg_1;
    if (draw_centered_wheel_text(arg_1, arg_2, text, value_2, value_3, "#FFFFFF") * 0.88 <= (double)*pointer_1) {
        value_5 = 0;
    } else {
        value_4 = text + value_1;
        value_5 = 0;
        for (i = 0; text + i < value_4; ++i) {
            if (AT(uint8, text, i) == 32) {
                if (!value_5)
                    goto LABEL_13;
                value_6 = value_1;
                if (i > value_1)
                    value_6 = i;
                value_7 = value_4 - value_5;
                if (value_5 - text > (int64)(value_4 - value_5))
                    value_7 = value_5 - text;
                if (value_6 < value_7)
                LABEL_13:
                    value_5 = text + i;
            }
            --value_1;
        }
    }
    value_8 = arg_2 + 48;
    value_18 = arg_2;
    value_9 = 2;
    value_10 = row_alpha;
    value_17 = value_8;
    set_flash_property(row_alpha, value_8, "visible", 2u, value_5 != 0);
    if (value_5) {
        value_11 = value_5 - text;
        if (value_5 - text >= 239)
            value_11 = 239;
        copy_utf8_string(buffer_1, (int64)&buffer_1[value_11 + 1], text);
        draw_centered_wheel_text_2 = draw_centered_wheel_text(value_10, value_18, buffer_1, pointer_1[5], pointer_1[3], "#FFFFFF");
        value_12 = pointer_1[6];
        value_13 = pointer_1[3];
        text_2 = value_5 + 1;
        draw_centered_wheel_text_4 = draw_centered_wheel_text_2;
        draw_centered_wheel_text_3 = draw_centered_wheel_text(value_10, value_17, text_2, value_12, value_13, "#FFFFFF");
        amount_1 = (double)pointer_1[1] / max_double(draw_centered_wheel_text_4, draw_centered_wheel_text_3);
        if (amount_1 < 1.0) {
            value_14 = pointer_1[3];
            value_15 = value_18;
            value_16 = pointer_1[5];
            *(double *)&value_18 = amount_1;
            draw_centered_wheel_text(value_10, value_15, buffer_1, value_16, (int)(amount_1 * (double)value_14), "#FFFFFF");
            draw_centered_wheel_text(value_10, value_17, text_2, pointer_1[6], (int)((double)pointer_1[3] * *(double *)&value_18),
                                     "#FFFFFF");
        }
    } else {
        draw_wheel_text_fitted(row_alpha, value_18, text, (uint32)pointer_1[4], (uint32)pointer_1[2], *pointer_1);
        return 1;
    }
    return value_9;
}

// Shows a centred text in the wheel and returns its width.
double draw_centered_wheel_text(int64 row_alpha, int64 row_label_object, int64 text, int arg_1, int arg_2, int64 text_2) {
    double result;

    build_html_text((uint8 *)menu_html_text_buffer, menu_html_text_buffer + 1000, "center", 0xEu, arg_2, text_2);
    result = -480.0;
    update_cached_text_field(row_alpha, row_label_object,
                             (int64)&emote_wheel_text_field_cache + ((row_label_object - (int64)emote_wheel_overlay) >> 1),
                             (uint8 *)menu_html_text_buffer, -480.0, 960.0, (double)(arg_1 - arg_2), (double)(2 * arg_2));
    set_flash_property(row_alpha, row_label_object, "visible", 2u, 1);
    get_flash_number_member(row_alpha, row_label_object, "textWidth");
    return result;
}

// Draws centred text and redraws it smaller if too wide.
double draw_wheel_text_fitted(int64 arg_1, int64 arg_2, int64 text, int64 arg_3, int64 arg_4, int arg_5) {
    int value_1, value_2;
    double result;
    int64 text_2;

    value_1 = arg_4;
    value_2 = arg_3;
    result = draw_centered_wheel_text(arg_1, arg_2, text, arg_3, arg_4, text_2);
    if (result > (double)arg_5)
        return draw_centered_wheel_text(arg_1, arg_2, text, value_2, (int)((double)(value_1 * arg_5) / result), text_2);
    return result;
}

// Creates a sprite layer with graphics under the wheel root.
int64 create_wheel_layer(int64 row_alpha, void *pointer_1, int64 text) {
    int64 value_1;

    LOW32(value_1) = 0;
    if ((uint32)create_flash_object(row_alpha, pointer_1, "flash.display.Sprite") &&
        (uint32)get_flash_member(row_alpha, pointer_1, "graphics", text)) {
        if (pointer_1 == &emote_wheel_root_layer)
            LOW32(value_1) = 1;
        else
            return (uint32)invoke_flash_method(row_alpha, &emote_wheel_root_layer, "addChild", pointer_1, 1u) != 0;
    }
    return (uint32)value_1;
}

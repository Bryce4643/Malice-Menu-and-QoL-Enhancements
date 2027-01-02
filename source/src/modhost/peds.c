// ============================================================================
//  Peds
//  People for the mods: making, moving, clothes, bones.
//
//  In this file:
//    Peds                                         109
// ============================================================================

#include "functions.h"

// ============================================================================
//  Peds
// ============================================================================

// Stores the game base used for changing people's poses.
void set_pose_base(int64 arg_1) {
    peds_long_2aa230 = arg_1;
    peds_byte_2aa238 = 0;
}

// Returns the stand-in for one of five pose function ids.
void *get_pose_standin_by_id(int arg_1) {
    int64 (*result)();

    switch (arg_1) {
    case '9':
        result = inside_5903c;
        break;
    case ':':
        result = inside_59048;
        break;
    case ';':
        result = inside_59054;
        break;
    case '<':
        result = inside_59060;
        break;
    case '=':
        result = inside_5906c;
        break;
    default:
        result = 0;
        break;
    }
    return result;
}

// Tells whether a range lies inside the watched pose field.
bool is_range_in_pose_field(uint64 arg_1, uint64 arg_2) {
    bool result;

    result = 0;
    if (peds_long_2aa230 && arg_2 <= 0x18 && peds_long_2aa230 + 81418048 <= arg_1)
        return arg_1 + arg_2 <= peds_long_2aa230 + 81418072;
    return result;
}

// Adds a frame turn for pose changes once a mod hooked the pose function.
void start_pose_turn_if_hooked(void) {
    if (!peds_byte_2aa238 && peds_long_2aa230 && (is_function_redirected(81418048) || AT(uint8, peds_long_2aa230, 81418048) == 0xE9)) {
        peds_byte_2aa238 = forward_two_argument_call(run_pose_turn, 0);
        if (!peds_byte_2aa238 && !peds_byte_2aa239) {
            peds_byte_2aa239 = 1;
            write_log_line_cc1cc(aNoRoomForTheTu);
        }
    }
}

// Every frame lets the mod pose nearby people and logs timing and counts. Careful: this C does not know where
// the original gets edx from; the ELF uses the exact code.
int64 run_pose_turn(int64 arg_1, int64 arg_2) {
    int64 main_thread_block, result, pose_report_value, value_14, value_15;
    int value_1, value_3, value_5, value_6, value_7, text_length_import, current_caller_mod, value_9, mod_tick_count, value_18, value_22,
        mod_tick_count_2, value_24;
    uint32 value_2, value_10, value_16, value_19, value_23;
    uint64 value_4, value_8, value_11, value_12, value_13, value_20, value_21;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    double amount_1;
    char value_17;
    const char *text_1;
    char *text_2;
    int buffer_1[81];
    uint32 buffer_2[2];

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    main_thread_block = get_main_thread_block();
    result = switch_thread_block_start(main_thread_block);
    if ((uint8)result) {
        text_1 = aButThatIsNotPo;
        if ((uint8)are_bone_overrides_available())
            text_1 = (const char *)&data_15b0c2;
        write_log_line_cc1cc("a mod changes people's poses%s", text_1);
        value_21 = 0;
        mod_tick_count_2 = 0;
        LOW32(vector_7.m128d_f64[0]) = 0;
        value_23 = 0;
        value_20 = 0;
        value_1 = 0;
        value_22 = 0;
        value_2 = 0;
        value_3 = 0;
        do {
            value_4 = __rdtsc();
            peds_long_2aa240 = value_4 + (uint32)(int)(*(double *)&peds_long_1ea190 * *(double *)&peds_long_16d2b8);
            get_pose_report_value();
            value_18 = value_5;
            if (value_5 != value_1 && value_2 <= 2 && ++value_22 == peds_data_19e0c4[value_2]) {
                value_24 = value_3;
                value_19 = value_2;
                get_pose_statistics(buffer_2);
                value_6 = 0;
                memset();
                if (value_16) {
                    value_7 = 0;
                    value_8 = 1;
                    text_2 = &value_17;
                    do {
                        text_length_import = measure_text_length_import();
                        value_6 = value_16;
                        if (value_8 >= value_16)
                            break;
                        value_7 += text_length_import;
                        if (value_7 < 0)
                            break;
                        ++value_8;
                        text_2 += 20;
                    } while (value_7 < 320);
                }
                value_2 = value_19 + 1;
                write_log_line_cc1cc("the first body has %u of the %u turns the mod gave it. Trees: %u.%s", buffer_2[1], buffer_2[0],
                                     value_6, (const char *)buffer_1);
                value_3 = value_24;
            }
            if (peds_long_2aa230 && (is_function_redirected(81418048) || AT(uint8, peds_long_2aa230, 81418048) == 0xE9)) {
                find_redirect_target(81418048);
                current_caller_mod = find_current_caller_mod();
                enter_mod_context(buffer_1, current_caller_mod, 7);
                report_followed_ped_poses(call_pose_callback_within_time);
                leave_mod_context(buffer_1);
            }
            pose_report_value = get_pose_report_value();
            if ((uint32)pose_report_value) {
                value_24 = value_3;
                value_10 = value_2;
                value_11 = __rdtsc();
                value_12 = ((uint32)value_11 | ((uint64)HIGH32(value_11) << 32)) - value_4;
                if (LOW32(vector_7.m128d_f64[0])) {
                    value_20 += value_12;
                    if ((uint32)(LOW32(vector_7.m128d_f64[0]) + 1) >= 0x12C) {
                        vector_1 = mm_sub_pd((Vec128)mm_unpacklo_epi32((Vec128)(__rdtsc() - value_21), (Vec128)block_16b380),
                                             (Vec128)block_16b100);
                        vector_7 = mm_hadd_pd(vector_1, vector_1);
                        amount_1 =
                            vector_7.m128d_f64[0] / ((double)(int)(get_mod_tick_count() - mod_tick_count_2 + 1) * *(double *)&long_16d310);
                        if (amount_1 > *(double *)&peds_long_16d240 && *(double *)&peds_long_16d058 > amount_1)
                            peds_long_1ea190 = *(uint64 *)&amount_1;
                        value_13 = __rdtsc();
                        value_14 = HIGH32(value_13);
                        value_15 = (uint32)value_13;
                        mod_tick_count = get_mod_tick_count();
                        if (value_23 >= (uint32)pose_report_value) {
                            LOW32(vector_7.m128d_f64[0]) = 0;
                        } else {
                            vector_2 = AS(Vec128, 0);
                            vector_2.m128d_f64[0] = (double)(mod_tick_count - mod_tick_count_2);
                            vector_3 = mm_sub_pd((Vec128)mm_unpacklo_ps((Vec128)value_20, (Vec128)block_16b380), (Vec128)block_16b100);
                            vector_4 = mm_unpacklo_pd(mm_hadd_pd(vector_3, vector_3), vector_2);
                            vector_5 = mm_sub_pd(
                                (Vec128)mm_unpacklo_epi32((Vec128)(((value_14 << 32) | value_15) - value_21), (Vec128)block_16b380),
                                (Vec128)block_16b100);
                            vector_6 = mm_div_pd(vector_4, mm_blend_pd(mm_hadd_pd(vector_5, vector_5), (Vec128)(*(int128 *)0x16B9E0LL), 2));
                            vector_5.m128d_f64[0] = mm_unpackhi_pd(vector_6, vector_6).m128d_f64[0];
                            LOW32(vector_7.m128d_f64[0]) = 0;
                            write_log_line_cc1cc("posing %u people: %d us of every frame, which takes %d", pose_report_value,
                                                 (int)(vector_6.m128d_f64[0] * vector_5.m128d_f64[0] * *(double *)&long_16d310),
                                                 (int)(vector_5.m128d_f64[0] * *(double *)&long_16d310));
                            value_23 = pose_report_value;
                        }
                    } else {
                        ++LOW32(vector_7.m128d_f64[0]);
                    }
                } else {
                    value_21 = __rdtsc();
                    LOW32(vector_7.m128d_f64[0]) = 1;
                    mod_tick_count_2 = get_mod_tick_count();
                    value_20 = value_12;
                }
                value_2 = value_10;
                value_3 = value_24;
            }
            if (value_9) {
                if (value_3) {
                    ++value_3;
                } else {
                    write_log_line_cc1cc("first pose of a mod in place: %u followed, %u seen", pose_report_value,
                                         HIGH32(pose_report_value));
                    value_3 = 1;
                }
            }
            result = give_mods_frame_turn(0);
            value_1 = value_18;
        } while ((uint8)result);
    }
    return result;
}

// Probably: hands a pose record to a callback and tells whether time remains.
bool call_pose_callback_within_time(int64 arg_1, uint64 arg_2) {
    int64 value_1, value_3;
    uint64 value_2;
    int16 value_4;
    uint16 *pointer_1;

    if (AT(uint32, arg_1, 8)) {
        value_1 = 4;
        pointer_1 = &peds_data_2aa25a;
        value_2 = 0;
        do {
            value_3 = AT(uint64, arg_1, 24);
            value_4 = AT(uint16, value_3, value_1);
            *(uint32 *)(pointer_1 - 5) = *(uint32 *)(value_3 + value_1 - 4);
            *(pointer_1 - 3) = value_4;
            *((uint32 *)pointer_1 - 1) = 0;
            *pointer_1 = 0;
            ++value_2;
            arg_2 = AT(uint32, arg_1, 8);
            value_1 += 10;
            pointer_1 += 6;
        } while (value_2 < arg_2);
    }
    ((void (*)(int64, uint64, uint64, uint64, void *, void *))(peds_long_2aa230 + 81418048))(
        arg_1, arg_2, AT(uint64, arg_1, 16), *(uint64 *)arg_1, &peds_data_2aa250, &peds_data_19e0d0);
    return __rdtsc() < peds_long_2aa240;
}

// Resolves a ped and passes a bone index to a skeleton query.
int64 get_ped_bone_position_index(int64 arg_1, uint32 arg_2) {
    char handle;
    int64 result;
    uint8 buffer_1[24];

    handle = read_handle_by_index(arg_1, buffer_1);
    result = 0xFFFFFFFFLL;
    if (handle)
        return find_ped_bone_index(buffer_1, arg_2);
    return result;
}

// Probably: reads an entry of one of two skeleton tables for a bone index.
int64 get_bone_parent_index(int64 arg_1, int arg_2) {
    uint32 value_1;
    int value_2, value_3;
    uint64 *pointer_1;

    value_1 = -1;
    if (arg_1 && arg_2 >= 0 && (uint32)count_skeleton_bones(arg_1) > arg_2) {
        value_2 = AT(uint32, arg_1, 464);
        pointer_1 = (uint64 *)(value_2 <= arg_2 ? arg_1 + 408 : AT(uint64, arg_1, 24) + 64LL);
        if (*pointer_1) {
            value_3 = 0;
            if (value_2 <= arg_2)
                value_3 = AT(uint32, arg_1, 464);
            return (uint32) * (int16 *)(*pointer_1 + 2LL * (arg_2 - value_3));
        }
    }
    return value_1;
}

// Resolves a ped, optionally holds its pose and returns a skeleton value.
int64 refresh_ped_skeleton(int64 arg_1) {
    int64 buffer_1[2];

    if (!(uint8)read_handle_by_index(arg_1, buffer_1))
        return 0;
    if (peds_byte_2aa238)
        follow_ped_pose(buffer_1, 5000);
    return get_ped_skeleton_object(buffer_1);
}

// Writes 16 bytes of a resolved ped, zeros if it cannot be found.
int64 get_ped_skeleton_data(int64 arg_1, uint128 *pointer_1) {
    int64 result;

    if (pointer_1) {
        result = read_handle_by_index(arg_1, pointer_1);
        if (!(uint8)result)
            *pointer_1 = 0;
    }
    return result;
}

// Spawns a person at a position.
int64 PC_CALL spawnPed(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return ((int64 (*)())spawn_third_model_kind)(arg_1, arg_4, *(double *)arg_2, AT(double, arg_2, 8));
}

// Always returns -1.
int64 wardrobeItems(void) {
    return 0xFFFFFFFFLL;
}

// Scans persons for clothing changes and sends ped_dressed.
int64 detect_dressed_peds(void) {
    int64 value_1, value_2, value_3, result, value_6, value_7, value_11, value_13, value_17, value_19, value_20, value_22;
    int value_4, value_8, value_9, value_10, value_12, value_14, value_15, value_16, value_18, game_tick_time, value_21;
    uint32 value_5, i;
    char ped_clothing_block;
    char *text_1;
    uint64 *pointer_1;
    char *text_2;
    char *text_3;
    int *pointer_2;
    int *pointer_3;
    uint128 *pointer_4;

    value_1 = (uint32)peds_int_37dae0;
    value_2 = (uint32)peds_int_37dae0 ^ 1LL;
    peds_int_37dae0 ^= 1u;
    value_3 = 12296 * value_2;
    value_4 = 0;
    result = list_catalogue_keys(0, &peds_data_37bae0, 512);
    peds_int_379ad4 = 0;
    *(uint32 *)((char *)&peds_data_37daf0 + value_3 + 12288) = 0;
    if ((int)result <= 0) {
        peds_byte_383b00 = 1;
    } else {
        text_1 = (char *)&peds_data_37daf0 + 12296 * value_1;
        text_3 = (char *)&peds_data_37daf0 + value_3;
        pointer_2 = (int *)((char *)&peds_data_37daf0 + value_3 + 12288);
        value_5 = result - 1;
        if (value_5 >= 0x1FF)
            value_5 = 511;
        pointer_3 = (int *)((char *)&peds_data_37daf0 + 12296 * value_1 + 12288);
        value_6 = 0;
        value_22 = value_5 + 1;
        do {
            value_7 = 16 * value_6;
            pointer_4 = (uint128 *)((char *)&peds_data_37bae0 + 16 * value_6);
            ped_clothing_block = get_ped_clothing_block(pointer_4, &value_20);
            value_8 = 0;
            if (ped_clothing_block && value_21) {
                value_9 = -2128831035;
                value_10 = 0;
                for (i = 0; i != value_21; ++i) {
                    value_11 = *(uint64 *)(*(uint64 *)(value_20 + 8 * (i / 3) + 360) + value_10 - 120 * (i / 3));
                    value_12 = 0;
                    if (value_11)
                        value_12 = AT(uint32, value_11, 80);
                    value_9 = 16777619 * (value_9 ^ value_12);
                    value_10 += 40;
                }
                value_8 = (value_9 == 0) + value_9;
            }
            value_13 = *pointer_2;
            *pointer_2 = value_13 + 1;
            value_13 *= 3;
            pointer_1 = pointer_4;
            text_2 = text_3;
            *(uint128 *)&text_3[8 * value_13] = *pointer_4;
            *(uint32 *)&text_2[8 * value_13 + 16] = value_8;
            value_14 = *pointer_3;
            value_15 = 0;
            if (*pointer_3 > 0) {
                while (1) {
                    value_16 = (value_4 + value_15) % value_14;
                    if (*(uint64 *)&text_1[24 * value_16] == *pointer_1 &&
                        *(uint64 *)&text_1[24 * value_16 + 8] == *(uint64 *)((char *)&peds_data_37bae0 + value_7 + 8))
                        break;
                    if (value_14 == ++value_15) {
                        LOW8(value_15) = 0;
                        goto LABEL_18;
                    }
                }
                LOW8(value_15) = *(uint32 *)&text_1[24 * value_16 + 16] == value_8;
                value_4 = (value_16 + 1) % value_14;
            }
        LABEL_18:
            if (value_8 && !(uint8)value_15 && peds_byte_383b00 == 1) {
                value_17 = 0;
                while (*(uint64 *)((char *)&peds_data_379840 + 4 * value_17) != *pointer_1 ||
                       *(uint64 *)((char *)&peds_data_379840 + 4 * value_17 + 8) != *(uint64 *)((char *)&peds_data_37bae0 + value_7 + 8)) {
                    value_17 += 4;
                    if (value_17 == 128)
                        goto LABEL_27;
                }
                value_18 = *(uint32 *)((char *)&peds_data_379a50 + value_17);
                game_tick_time = get_game_tick_time();
                pointer_1 = pointer_4;
                if (value_18 - game_tick_time > 0)
                    goto LABEL_28;
            LABEL_27:
                value_19 = peds_int_379ad4++;
                peds_data_379ae0[value_19] = *(uint128 *)pointer_1;
            }
        LABEL_28:
            ++value_6;
            result = value_22;
        } while (value_6 != value_22);
        peds_byte_383b00 = 1;
        if (peds_int_379ad4) {
            measure_text_length_import();
            return export_queue_event(aPedDressed, &value_20);
        }
    }
    return result;
}

// Returns the items a person wears.
int64 PC_CALL pedWorn(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, value_4, value_11;
    int value_2, value_6;
    int64 value_3, value_5, value_7, value_8, value_9, value_10;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;

    wide_1 = *(uint128 *)arg_1;
    value_1 = -1;
    if ((int)arg_3 >= 0) {
        value_2 = arg_3;
        if (arg_2 || !(uint32)arg_3) {
            if ((uint8)get_ped_clothing_block(&wide_1, &value_10)) {
                value_1 = value_11;
                if (value_2) {
                    if (value_11) {
                        value_3 = value_10;
                        value_4 = value_2 - 1;
                        if (value_11 - 1 < value_4)
                            value_4 = value_11 - 1;
                        value_5 = value_4 + 1;
                        value_6 = 0;
                        value_7 = 0;
                        do {
                            value_8 =
                                *(uint64 *)(*(uint64 *)(value_3 + 8 * ((uint32)value_7 / 3) + 360) + value_6 - 120 * ((uint32)value_7 / 3));
                            if (value_8)
                                value_9 = AT(uint64, value_8, 80);
                            else
                                value_9 = 0;
                            *(uint64 *)(arg_2 + 8 * value_7++) = value_9;
                            value_6 += 40;
                        } while (value_5 != value_7);
                    }
                }
            }
        }
    }
    return value_1;
}

// Returns the keys of the worn items.
int64 PC_CALL pedWornKeys(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, value_4, value_13;
    int64 value_2, value_5, value_7, value_8, value_9, value_10, vehicle_component_value, value_12, value_14, value_15, value_16, value_17,
        value_18;
    int value_3, value_6, value_19;
    bool value_11;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;

    wide_1 = *(uint128 *)arg_1;
    value_1 = -1;
    if ((int)arg_3 >= 0) {
        value_2 = arg_2;
        value_3 = arg_3;
        if (arg_2 || !(uint32)arg_3) {
            if ((uint8)get_ped_clothing_block(&wide_1, &value_12)) {
                value_1 = value_13;
                if (value_3) {
                    if (value_13) {
                        value_17 = value_13;
                        value_4 = value_3 - 1;
                        if (value_13 - 1 < value_4)
                            value_4 = value_13 - 1;
                        value_5 = value_12;
                        value_15 = value_4 + 1;
                        value_6 = 0;
                        value_7 = 0;
                        value_16 = value_12;
                        do {
                            value_8 = 8 * ((uint32)value_7 / 3);
                            value_9 = *(uint64 *)(*(uint64 *)(value_5 + value_8 + 360) + value_6 - 120 * ((uint32)value_7 / 3));
                            if (value_9)
                                value_10 = AT(uint64, value_9, 80);
                            else
                                value_10 = 0;
                            *(uint64 *)value_2 = value_10;
                            AT(uint128, value_2, 8) = 0;
                            value_14 = *(uint64 *)(value_5 + value_8 + 360);
                            vehicle_component_value = get_vehicle_component_value(&wide_1);
                            value_11 = 0;
                            if ((uint32)value_10) {
                                if (vehicle_component_value) {
                                    read_vehicle_vector_value(&value_18);
                                    BYTE2(value_19) = 15;
                                    value_11 = (uint32)value_18 == (uint32)value_10 && HIGH8(value_19) == 0xFF;
                                    if (value_11) {
                                        AT(uint32, value_2, 16) = value_19;
                                        AT(uint64, value_2, 8) = value_18;
                                    }
                                }
                            }
                            AT(uint32, value_2, 20) = value_11;
                            ++value_7;
                            value_2 += 24;
                            value_6 += 40;
                            value_5 = value_16;
                        } while (value_15 != value_7);
                        return (uint32)value_17;
                    }
                }
            }
        }
    }
    return value_1;
}

// Removes one worn item. Careful: this C does not know where the original gets r8, r9, rcx from; the ELF uses
// the exact code.
int64 PC_CALL pedWornRemove(int64 arg_1, int64 arg_2) {
    uint32 value_1, value_2, handle_pair;
    int64 value_3, value_4, value_5;
    int128 player_person_handle, wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;

    // Never set in the original either: leftovers of the registers.
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    player_person_handle = *(uint128 *)arg_1;
    if ((uint32)arg_2) {
        value_1 = arg_2;
        value_2 = 0;
        if ((int)count_worn_items_matching(&player_person_handle, arg_2, 0, 0) > 0) {
            handle_pair = resolve_handle_pair(&player_person_handle);
            ((void *(*)())set_vehicle_part_value)(
                handle_pair, value_1, 0, value_3, value_4, value_5, player_person_handle, *((uint64 *)&player_person_handle + 1), wide_1,
                *((uint64 *)&wide_1 + 1), wide_2, *((uint64 *)&wide_2 + 1), wide_3, *((uint64 *)&wide_3 + 1), wide_4,
                *((uint64 *)&wide_4 + 1), wide_5, *((uint64 *)&wide_5 + 1), wide_6, *((uint64 *)&wide_6 + 1), wide_7,
                *((uint64 *)&wide_7 + 1), wide_8, *((uint64 *)&wide_8 + 1), wide_9, *((uint64 *)&wide_9 + 1), wide_10,
                *((uint64 *)&wide_10 + 1));
            return wait_until_items_removed(&player_person_handle, value_1, 0, 0);
        }
    } else {
        return 0;
    }
    return value_2;
}

// Removes worn items of given categories.
int64 PC_CALL pedWornRemoveCategories(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, value_2, handle_pair;
    int128 player_person_handle, wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 buffer_1[256];

    player_person_handle = *(uint128 *)arg_1;
    value_1 = 0;
    if (arg_2) {
        value_2 = arg_3;
        if ((uint32)(arg_3 - 65) >= 0xFFFFFFC0) {
            memcpy_import();
            value_1 = 0;
            if ((int)count_worn_items_matching(&player_person_handle, 0, buffer_1, value_2) > 0) {
                handle_pair = resolve_handle_pair(&player_person_handle);
                apply_vehicle_data_buffer(handle_pair, buffer_1, value_2, 0);
                return wait_until_items_removed(&player_person_handle, 0, buffer_1, value_2);
            }
        }
    }
    return value_1;
}

// Puts an item on a person.
int64 PC_CALL pedWornEquip(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_3, value_6, value_7, value_8, value_9, value_10;
    int worn_items_matching, value_4, value_5;
    int128 wide_1, player_person_handle, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    uint32 value_11;

    // Never set in the original either: leftovers of the registers.
    value_3 = 0;
    player_person_handle = *(uint128 *)arg_1;
    if (arg_2) {
        value_11 = AT(uint32, arg_2, 8);
        value_1 = *(uint64 *)arg_2;
        value_10 = value_1;
        worn_items_matching = -1;
        if ((uint32)value_1 && HIGH8(value_11) == 0xFF &&
            (worn_items_matching = count_worn_items_matching(&player_person_handle, value_1, 0, 0)) == 0) {
            if ((uint8)apply_vehicle_vector_value(&value_10) ||
                (LOW32(value_2) = 0, test_vehicle_at_position(&value_10, value_1, value_3))) {
                if ((uint8)apply_vehicle_vector_value(&value_10)) {
                LABEL_14:
                    wide_1 = player_person_handle;
                    value_6 = value_10;
                    value_7 = value_11;
                    value_8 = 1;
                    value_9 = 0;
                    call_game_native(0x33E80177B03DA5B6LL, &wide_1, 5);
                    value_5 = 60;
                    LOW32(value_2) = 0;
                    while ((int)count_worn_items_matching(&player_person_handle, value_10, 0, 0) <= 0) {
                        give_mods_frame_turn(0);
                        if (!--value_5)
                            return (uint32)value_2;
                    }
                    LOW32(value_2) = 1;
                } else {
                    value_4 = 361;
                    LOW32(value_2) = 0;
                    while (--value_4) {
                        give_mods_frame_turn(0);
                        if ((uint8)apply_vehicle_vector_value(&value_10))
                            goto LABEL_14;
                    }
                }
            }
        } else {
            return worn_items_matching > 0;
        }
    } else {
        LOW32(value_2) = 0;
    }
    return (uint32)value_2;
}

// Saves a person's outfit and returns its number.
int64 PC_CALL outfitSave(int64 arg_1) {
    int64 value_1, value_2, value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12;

    wide_2 = *(uint128 *)arg_1;
    LOW32(value_1) = 0;
    if ((uint8)is_on_script_thread() && is_entity_vehicle_component(&wide_2)) {
        *(uint64 *)&wide_1 = 0;
        value_1 = *(uint64 *)call_game_native(0xF3C87E2F9F2FF6B1LL, &wide_1, 0);
        if (!(uint32)value_1 || (uint16)value_1 == 0xFFFF)
            goto LABEL_7;
        wide_1 = wide_2;
        value_2 = (uint32)value_1;
        value_3 = 0;
        if (!*(uint8 *)call_game_native(0xB50C7619AE6B8700LL, &wide_1, 3)) {
            wide_1 = (uint32)value_1;
            call_game_native(0x8D7FC24751107432LL, &wide_1, 1);
        LABEL_7:
            LOW32(value_1) = 0;
        }
    }
    return (uint32)value_1;
}

// Puts a saved outfit on a person.
int64 PC_CALL outfitApply(int64 arg_1, int64 arg_2) {
    return apply_outfit_to_person(*(uint128 *)arg_1, arg_2);
}

// Spawns a person wearing a saved outfit. Careful: this C does not know where the original gets xmm2_4 from; the
// ELF uses the exact code.
int64 PC_CALL spawnPedOutfit(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    float amount_1;
    uint32 value_1;
    int128 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    if (pointer_1 && (value_1 = arg_4, (uint32)spawn_third_model_kind(arg_1, pointer_1, AS(vec_f4, (Vec128) * (uint64 *)arg_2),
                                                                      AS(vec_f4, (Vec128)AT(uint64, arg_2, 8)), amount_1)))
        return apply_outfit_to_person(*pointer_1, value_1);
    else
        return 0;
}

// Reads a body value of a person.
int64 PC_CALL pedBody(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;

    wide_1 = *(uint128 *)arg_1;
    value_1 = -1;
    if ((int)arg_3 >= 0) {
        value_2 = arg_3;
        if (arg_2 || !(uint32)arg_3) {
            if ((uint8)is_on_script_thread())
                return (uint32)list_vehicle_extra_entries(&wide_1, arg_2, value_2);
        }
    }
    return value_1;
}

// Sets a body value of a person.
int64 PC_CALL pedBodySet(int64 arg_1, int64 arg_2, double amount_1) {
    uint32 value_1, value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    float amount_2;

    wide_1 = *(uint128 *)arg_1;
    value_1 = 0;
    if (*(float *)&int_16c5b0 >= *(float *)&amount_1) {
        value_2 = arg_2;
        if ((uint32)arg_2) {
            if (*(float *)&amount_1 >= *(float *)&peds_int_16c8fc) {
                amount_2 = *(float *)&amount_1;
                if ((uint8)is_on_script_thread())
                    return set_vehicle_entry_value(&wide_1, value_2, amount_2);
            }
        }
    }
    return value_1;
}

// Fetches a person's clothing data and item count.
int64 get_ped_clothing_block(int64 player_person_handle, int64 arg_1) {
    uint32 value_1;
    int handle_pair;
    int64 vehicle;

    if ((uint8)is_on_script_thread()) {
        value_1 = 0;
        if (is_entity_vehicle_component(player_person_handle)) {
            handle_pair = resolve_handle_pair((uint128 *)player_person_handle);
            vehicle = get_vehicle_by_handle(handle_pair);
            *(uint64 *)arg_1 = vehicle;
            if (vehicle)
                value_1 = AT(uint32, vehicle, 352);
            AT(uint32, arg_1, 8) = value_1;
            LOW8(value_1) = vehicle != 0 && value_1 < 0x201;
        }
    } else {
        return 0;
    }
    return value_1;
}

// Counts and collects worn items of given categories.
int64 count_worn_items_matching(int64 player_person_handle, int arg_1, int64 arg_2, int arg_3) {
    char ped_clothing_block;
    int64 result, value_2, value_5, value_6;
    uint32 value_1;
    uint64 value_3, value_4;
    int value_7;

    ped_clothing_block = get_ped_clothing_block(player_person_handle, &value_6);
    result = 0xFFFFFFFFLL;
    if (ped_clothing_block) {
        if (value_7) {
            value_1 = 0;
            LOW32(result) = 0;
            do {
                value_2 = *(uint64 *)(*(uint64 *)(8 * (value_1 / 3) + value_6 + 360) + 40LL * (value_1 % 3));
                if (value_2)
                    value_3 = AT(uint64, value_2, 80);
                else
                    value_3 = 0;
                result = (arg_1 != 0 && (uint32)value_3 == arg_1) + (uint32)result;
                if (arg_3 > 0) {
                    value_4 = HIGH32(value_3);
                    value_5 = 0;
                    do
                        result = (*(uint32 *)(arg_2 + 4 * value_5++) == (uint32)value_4) + (uint32)result;
                    while (arg_3 != value_5);
                }
                ++value_1;
            } while (value_1 != value_7);
        } else {
            return 0;
        }
    }
    return result;
}

// Waits up to 60 tries until the items are gone.
int64 wait_until_items_removed(int64 player_person_handle, int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1, worn_items_matching;
    uint32 value_2, value_3;

    value_1 = arg_3;
    if (!(uint32)count_worn_items_matching(player_person_handle, arg_1, arg_2, arg_3))
        return 1;
    value_2 = 0;
    do {
        value_3 = value_2;
        give_mods_frame_turn(0);
        if (value_3 == 59)
            break;
        worn_items_matching = count_worn_items_matching(player_person_handle, arg_1, arg_2, value_1);
        value_2 = value_3 + 1;
    } while (worn_items_matching);
    return value_3 < 0x3B;
}

extern _UNKNOWN inside_7f77a;

// Returns on an empty id, else releases it. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
int64 release_outfit_start(int arg_1) {
    if (!arg_1)
        continue_at(inside_7f77a);
    return release_saved_outfit(*(int64 *)&arg_1);
}

// Calls the game to free an outfit number.
int64 release_saved_outfit(int64 arg_1) {
    int64 result;
    uint64 buffer_1[4];

    result = (uint16)arg_1;
    if ((uint16)arg_1 != 0xFFFF) {
        result = is_on_script_thread();
        if ((uint8)result) {
            buffer_1[0] = (uint32)arg_1;
            buffer_1[1] = 0;
            return call_game_native(0x8D7FC24751107432LL, buffer_1, 1);
        }
    }
    return result;
}

// Waits for an outfit to load and applies it.
int64 apply_outfit_to_person(int128 wide_1, uint32 arg_1) {
    int64 value_1, call_game_native_2, value_3, value_4, value_6, value_7;
    int value_2, value_5;
    int128 wide_2, wide_3;
    uint128 buffer_1[4];

    buffer_1[0] = wide_1;
    LOW32(value_1) = 0;
    if (arg_1 && (uint16)arg_1 != 0xFFFF && (uint8)is_on_script_thread() && is_entity_vehicle_component(buffer_1)) {
        remember_recently_dressed_person(buffer_1);
        value_2 = 60;
        if ((uint8)start_game_task_by_id(arg_1))
            value_2 = 300;
        wide_2 = arg_1;
        call_game_native_2 = call_game_native(0xAFA09F8BEEEE7FB7LL, &wide_2, 1);
        value_3 = *(uint64 *)call_game_native_2;
        value_4 = AT(uint32, call_game_native_2, 8);
        *(uint64 *)&wide_2 = *(uint64 *)call_game_native_2;
        *((uint64 *)&wide_2 + 1) = value_4;
        value_6 = 0;
        if (*(uint8 *)call_game_native(0xFCB8DFE9665755DBLL, &wide_2, 2)) {
        LABEL_11:
            remember_recently_dressed_person(buffer_1);
            wide_2 = buffer_1[0];
            value_6 = value_3;
            value_7 = value_4;
            wide_3 = 0;
            return *(uint8 *)call_game_native(0x33E80177B03DA5B6LL, &wide_2, 5) != 0;
        } else {
            value_5 = value_2 + 1;
            LOW32(value_1) = 0;
            while (--value_5) {
                give_mods_frame_turn(0);
                *(uint64 *)&wide_2 = value_3;
                *((uint64 *)&wide_2 + 1) = value_4;
                value_6 = 0;
                if (*(uint8 *)call_game_native(0xFCB8DFE9665755DBLL, &wide_2, 2))
                    goto LABEL_11;
            }
        }
    }
    return (uint32)value_1;
}

// Notes a person as just dressed for three seconds.
int64 remember_recently_dressed_person(uint64 *pointer_1) {
    int64 value_1, value_4, result;
    int value_2, value_3;
    uint64 *pointer_2;

    pointer_2 = &peds_data_379848;
    value_1 = 0;
    while (*(pointer_2 - 1) != *pointer_1 || *pointer_2 != pointer_1[1]) {
        ++value_1;
        pointer_2 += 2;
        if (value_1 == 32) {
            value_2 = peds_int_379a40++;
            value_3 = value_2 + 31;
            if (value_2 >= 0)
                value_3 = value_2;
            LOW32(value_1) = value_2 - (value_3 & 0xFFFFFFE0);
            break;
        }
    }
    value_4 = (int)value_1;
    *((uint128 *)&peds_data_379840 + (int)value_1) = *(uint128 *)pointer_1;
    result = (uint32)get_game_tick_time() + 3000;
    peds_data_379a50[value_4] = result;
    return result;
}

// Copies the list of persons seen by the dressing scan. Careful: this C does not know where the original gets
// rax from; the ELF uses the exact code.
int64 list_dressed_peds(int64 arg_1, int arg_2) {
    uint32 value_1;
    int value_2;
    uint64 buffer_1[4];

    value_1 = -1;
    if (arg_2 >= 0) {
        value_2 = arg_2;
        if ((arg_1 || !arg_2) && (uint8)is_on_script_thread() && (uint8)get_catalogue_data_and_count(0, buffer_1, (uint32 *)buffer_1 + 1)) {
            byte_379ad0 = 1;
            value_1 = peds_int_379ad4;
            if (arg_2 >= peds_int_379ad4)
                value_2 = peds_int_379ad4;
            if (value_2 > 0)
                memcpy_import();
        }
    }
    return value_1;
}

// Probably: only forwards to the helper at the ped bone code.
int64 forward_ped_bone_check(void) {
    return are_bone_overrides_available();
}

// Script function that sets a rotation override on a ped bone.
int64 PC_CALL pedBoneRotationSet(int64 arg_1, int64 arg_2, double amount_1, double amount_2) {
    uint32 value_1;
    char is_on_script_thread_2;
    int64 result;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    float amount_3, amount_4, amount_5;
    float buffer_1[3];

    value_1 = arg_2;
    wide_1 = *(uint128 *)arg_1;
    amount_4 = *(float *)&amount_1;
    buffer_1[0] = *(float *)&amount_1;
    amount_3 = *(float *)&amount_2;
    buffer_1[1] = *(float *)&amount_2;
    buffer_1[2] = amount_5;
    is_on_script_thread_2 = is_on_script_thread();
    result = 0;
    if ((float)(amount_5 - amount_5) == 0.0 && (float)(amount_3 - amount_3) == 0.0 && (float)(amount_4 - amount_4) == 0.0) {
        if (is_on_script_thread_2)
            return (uint32)set_ped_bone_override(&wide_1, value_1, 1, buffer_1, 0, 0, 0.0) == 0;
    }
    return result;
}

// Script function that clears a ped bone rotation override.
int64 PC_CALL pedBoneRotationClear(int64 arg_1, int64 arg_2) {
    int value_1, value_2;
    int64 result;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    int *pointer_1;

    value_1 = arg_2;
    wide_1 = *(uint128 *)arg_1;
    result = is_on_script_thread();
    if ((uint8)result) {
        pointer_1 = &value_2;
        value_2 = value_1;
        if (!value_1)
            pointer_1 = 0;
        return clear_ped_bone_overrides_fb6d0(0, &wide_1, 0, pointer_1, 1u);
    }
    return result;
}

// Script function that sets a full transform override on a ped bone.
int64 PC_CALL pedBoneTransformSet(int64 arg_1, int64 arg_2, double amount_1, double amount_2) {
    uint32 value_1, value_8;
    char is_on_script_thread_2;
    int64 result;
    uint64 value_2, value_3, value_6;
    float amount_3, amount_4;
    int64 value_4;
    int value_5, value_7;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint128 buffer_1[2];

    buffer_1[1] = *(uint128 *)&amount_1;
    value_1 = arg_2;
    buffer_1[0] = *(uint128 *)arg_1;
    LOW32(value_4) = LOW32(amount_1);
    HIGH32(value_4) = LOW32(amount_2);
    value_6 = JOIN64(value_8, LOW32(amount_4));
    is_on_script_thread_2 = is_on_script_thread();
    result = 0;
    if (*(float *)&int_16c594 >= AS_FLOAT(LOW32(amount_1) & block_16bde0) && is_on_script_thread_2 && amount_4 >= *(float *)&int_16c900 &&
        *(float *)&int_16c7a8 >= amount_4) {
        value_2 = 0;
        while (value_2 != 2) {
            value_3 = value_2;
            if (*(float *)&int_16c594 >= AS_FLOAT(*((uint32 *)&value_4 + value_2 + 1) & block_16bde0)) {
                amount_3 = *((float *)&value_6 + value_2 + 1);
                if (amount_3 >= *(float *)&int_16c900) {
                    ++value_2;
                    if (*(float *)&int_16c7a8 >= amount_3)
                        continue;
                }
            }
            result = 0;
            if (value_3 < 2)
                return result;
            return (uint32)set_ped_bone_override(buffer_1, value_1, 6, 0, &value_4, (int64 *)&value_6, AS_DOUBLE(int_16c594)) == 0;
        }
        return (uint32)set_ped_bone_override(buffer_1, value_1, 6, 0, &value_4, (int64 *)&value_6, AS_DOUBLE(int_16c594)) == 0;
    }
    return result;
}

// Script function that clears a ped bone transform override.
int64 PC_CALL pedBoneTransformClear(int64 arg_1, int64 arg_2) {
    int value_1, value_2;
    int64 result;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    int *pointer_1;

    value_1 = arg_2;
    wide_1 = *(uint128 *)arg_1;
    result = is_on_script_thread();
    if ((uint8)result) {
        pointer_1 = &value_2;
        value_2 = value_1;
        if (!value_1)
            pointer_1 = 0;
        return clear_ped_bone_overrides_fb6d0(0, &wide_1, 0, pointer_1, 6u);
    }
    return result;
}

// Script function that sets overrides on many ped bones at once.
int64 PC_CALL pedBonesSet(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_2, value_3;
    int64 value_4, value_5, value_6, value_11;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17;
    int value_7, value_8, set_ped_bone_override_2;
    uint64 value_9, value_10;

    wide_4 = *(uint128 *)arg_1;
    value_1 = 0;
    if ((int)arg_4 >= 48) {
        if (arg_2) {
            value_2 = arg_3;
            if ((uint32)(arg_3 - 1025) >= 0xFFFFFC00) {
                value_3 = arg_4;
                value_1 = -1;
                if ((uint8)is_on_script_thread()) {
                    if ((uint8)are_bone_overrides_available()) {
                        value_11 = value_3;
                        value_4 = value_2;
                        value_5 = 0;
                        value_1 = 0;
                        do {
                            value_6 = value_11 * value_5;
                            wide_1 = *(uint128 *)(arg_2 + value_11 * value_5);
                            wide_2 = *(uint128 *)(arg_2 + value_11 * value_5 + 16);
                            wide_3 = *(uint128 *)(arg_2 + value_11 * value_5 + 32);
                            wide_5 = wide_1;
                            wide_7 = wide_3;
                            wide_6 = wide_2;
                            value_7 = BYTE4(wide_1) & 1 | ((int)(DWORD1(wide_1) << 30) >> 31) & 6;
                            HIGH32(wide_7) = 0;
                            if ((BYTE4(wide_1) & 4) != 0) {
                                if (!(uint8)value_7)
                                    LOW8(value_7) = 7;
                                clear_ped_bone_overrides_fb6d0(0, &wide_4, 0, &wide_5, value_7);
                                value_8 = 1;
                                goto LABEL_16;
                            }
                            value_8 = 0;
                            if ((uint8)value_7) {
                                if ((BYTE4(wide_1) & 1) == 0 ||
                                    (float)(*((float *)&wide_5 + 2) - *((float *)&wide_5 + 2)) == 0.0 &&
                                        (float)(*((float *)&wide_5 + 3) - *((float *)&wide_5 + 3)) == 0.0 &&
                                        (*(uint64 *)&wide_1 = (uint32)wide_6, *(float *)&wide_1 = *(float *)&wide_1 - *(float *)&wide_1,
                                         *(float *)&wide_1 == 0.0)) {
                                    if ((uint8)value_7 != 1) {
                                        if (*(float *)&int_16c594 < AS_FLOAT(DWORD1(wide_6) & block_16bde0))
                                            goto LABEL_16;
                                        *(uint64 *)&wide_1 = (uint32)wide_7;
                                        if (*(float *)&wide_7 < *(float *)&int_16c900 || *(float *)&int_16c7a8 < *(float *)&wide_7)
                                            goto LABEL_16;
                                        value_9 = 0;
                                        while (value_9 != 2) {
                                            value_10 = value_9;
                                            *(uint64 *)&wide_1 = *((uint32 *)&wide_6 + value_9 + 2) & (uint32)block_16bde0;
                                            if (*(float *)&int_16c594 >= *(float *)&wide_1) {
                                                *(uint64 *)&wide_1 = *((uint32 *)&wide_7 + value_9 + 1);
                                                if (*(float *)&wide_1 >= *(float *)&int_16c900) {
                                                    ++value_9;
                                                    if (*(float *)&int_16c7a8 >= *(float *)&wide_1)
                                                        continue;
                                                }
                                            }
                                            if (value_10 >= 2)
                                                break;
                                            goto LABEL_16;
                                        }
                                    }
                                    set_ped_bone_override_2 =
                                        set_ped_bone_override(&wide_4, wide_5, value_7, (float *)&wide_5 + 2,
                                                              (int64 *)((char *)&wide_6 + 4), (int64 *)&wide_7, *(double *)&wide_1);
                                    if (set_ped_bone_override_2 == 4)
                                        return (uint32)-1;
                                    value_8 = set_ped_bone_override_2 == 0;
                                }
                            }
                        LABEL_16:
                            value_1 += value_8;
                            *(uint32 *)(arg_2 + value_6 + 44) = value_8;
                            ++value_5;
                        } while (value_5 != value_4);
                    }
                }
            }
        }
    }
    return value_1;
}

// Builds a bone override record, finds the bone index and applies it.
int64 set_ped_bone_override(int64 arg_1, uint32 arg_2, char arg_3, float *pointer_1, int64 *pointer_2, int64 *pointer_3, double amount_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, inserted, vector_7, vector_8, vector_9, vector_10;
    int128 wide_1, wide_2;
    uint32 ped_bone_index, value_5;
    int64 value_1, value_3;
    int value_2, value_4;
    float amount_2, amount_3, amount_4;
    int64 *pointer_4;
    uint8 buffer_1[4];
    uint8 buffer_2[20];
    int64 *pointer_5;

    value_5 = arg_2;
    buffer_1[0] = arg_3;
    buffer_1[1] = 0;
    *(uint128 *)buffer_2 = (uint32)int_16c594;
    *(uint32 *)&buffer_2[16] = 1065353216;
    value_1 = 0;
    value_2 = 0;
    value_3 = block_16b8d0;
    value_4 = 1065353216;
    if ((arg_3 & 1) != 0) {
        vector_1 = (Vec128) * (uint32 *)pointer_1;
        vector_1.m128_f32[0] = vector_1.m128_f32[0] * *(float *)&int_16ca34;
        LOW32(wide_2) = vector_1.m128_i32[0];
        pointer_5 = pointer_3;
        pointer_4 = pointer_2;
        import_thunk_math_1e0();
        vector_9 = vector_1;
        import_thunk_math_268();
        vector_10 = (Vec128)vector_1.m128_u32[0];
        *(float *)&wide_2 = pointer_1[1] * *(float *)&int_16ca34;
        import_thunk_math_1e0();
        amount_2 = *(float *)&wide_2;
        import_thunk_math_268();
        amount_3 = *(float *)&wide_2;
        wide_1 = (uint32)int_16ca34;
        amount_4 = *(float *)&int_16ca34 * pointer_1[2];
        *(float *)&wide_1 = amount_4;
        import_thunk_math_1e0();
        wide_2 = wide_1;
        import_thunk_math_268();
        pointer_2 = pointer_4;
        pointer_3 = pointer_5;
        vector_2 = vector_10;
        vector_3 = vector_10;
        vector_3.m128_f32[0] = vector_10.m128_f32[0] * amount_2;
        vector_4 = vector_9;
        vector_5 = vector_9;
        vector_5.m128_f32[0] = vector_9.m128_f32[0] * amount_3;
        vector_6 = mm_xor_ps(vector_3, (Vec128)block_16c1e0);
        vector_4.m128_f32[0] = vector_9.m128_f32[0] * amount_2;
        vector_2.m128_f32[0] = vector_10.m128_f32[0] * amount_3;
        inserted = mm_insert_ps(vector_3, vector_5, 16);
        vector_7 = mm_insert_ps(mm_insert_ps(vector_5, (Vec128)LOW32(amount_4), 16), vector_2, 32);
        vector_8 = mm_insert_ps(mm_insert_ps((Vec128)LOW32(amount_4), vector_6, 16), (Vec128)LOW32(amount_4), 32);
        *(Vec128 *)&buffer_2[4] = mm_add_ps(
            mm_mul_ps(mm_shuffle_ps(vector_8, vector_8, 138), mm_shuffle_ps(inserted, vector_4, 4)),
            mm_mul_ps(mm_insert_ps(vector_8, mm_xor_ps((Vec128)block_16c1e0, vector_2), 48), mm_shuffle_ps(vector_7, vector_7, 100)));
    }
    if ((arg_3 & 6) != 0) {
        value_2 = *((uint32 *)pointer_2 + 2);
        value_1 = *pointer_2;
        value_4 = *((uint32 *)pointer_3 + 2);
        value_3 = *pointer_3;
    }
    ped_bone_index = find_ped_bone_index(arg_1, arg_2);
    if (ped_bone_index == -1)
        return 2;
    else
        return set_ped_bone_override_fb1c0(0, (int64 *)arg_1, ped_bone_index, &value_5, (int128 *)buffer_1, 0);
}

// Built-in that keeps a rotation override on a ped bone.
int64 _PED_BONE_SET_ROTATION(int64 arg_1) {
    int64 value_1, value_3, value_4, i, bone_override_slot, bone_override_slot_2, value_5, value_6, value_7;
    int value_2;
    float amount_1, amount_2, amount_3, amount_4;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    int value_8;
    uint32 buffer_1[3];

    if (AT(uint32, arg_1, 4) < 7u)
        goto LABEL_21;
    value_1 = AT(uint64, arg_1, 24);
    if (AT(uint128, arg_1, 16) == 0)
        goto LABEL_21;
    value_6 = AT(uint64, arg_1, 16);
    value_7 = value_1;
    if (!(uint8)are_bone_overrides_available())
        goto LABEL_21;
    value_2 = AT(uint32, arg_1, 32);
    amount_1 = AT(float, arg_1, 40);
    *(float *)buffer_1 = amount_1;
    amount_2 = AT(float, arg_1, 48);
    *(float *)&buffer_1[1] = amount_2;
    amount_3 = AT(float, arg_1, 56);
    *(float *)&buffer_1[2] = amount_3;
    if (value_2 < 0)
        goto LABEL_21;
    if ((float)(amount_1 - amount_1) != 0.0)
        goto LABEL_21;
    if ((float)(amount_2 - amount_2) != 0.0)
        goto LABEL_21;
    amount_4 = AT(float, arg_1, 64);
    if (*(float *)&int_16c594 < amount_4 || (float)(amount_3 - amount_3) != 0.0 || amount_4 < 0.0)
        goto LABEL_21;
    value_8 = AT(uint32, arg_1, 64);
    if (!(uint32)count_ped_bone_overrides(-1, &value_6)) {
        value_3 = value_6;
        value_4 = value_7;
        for (i = 20; i != 9236; i += 72) {
            if (peds_data_3b6fb0[i] && *(uint64 *)&peds_data_3b6fb0[i - 20] == value_3 && *(uint64 *)&peds_data_3b6fb0[i - 12] == value_4)
                peds_data_3b6fb0[i] = 0;
        }
    }
    bone_override_slot = find_bone_override_slot(&value_6, (uint32)value_2);
    if (bone_override_slot) {
        bone_override_slot_2 = bone_override_slot;
        wide_1 = AT(uint128, bone_override_slot, 40);
        wide_2 = AT(uint128, bone_override_slot, 56);
        wide_5 = AT(uint128, bone_override_slot, 24);
        wide_7 = wide_2;
        wide_6 = wide_1;
        LOW8(wide_5) = wide_5 | 1;
        DWORD1(wide_5) = value_8;
        ((int64 (*)())convert_euler_to_quaternion)(buffer_1);
        value_5 = 0;
        if (!(uint32)set_ped_bone_override_fb1c0(0x564953454F574E31LL, &value_6, value_2, 0, &wide_5, 0)) {
            wide_3 = wide_5;
            wide_4 = wide_6;
            AT(uint128, bone_override_slot_2, 56) = wide_7;
            AT(uint128, bone_override_slot_2, 40) = wide_4;
            AT(uint128, bone_override_slot_2, 24) = wide_3;
            AT(uint8, bone_override_slot_2, 20) = 1;
            value_5 = 1;
        }
        AT(uint64, arg_1, 272) = value_5;
    } else {
    LABEL_21:
        AT(uint64, arg_1, 272) = 0;
    }
    AT(uint32, arg_1, 8) = 1;
    return 0;
}

// Built-in that keeps an offset override on a ped bone.
int64 _PED_BONE_SET_OFFSET(int64 arg_1) {
    int64 value_1, value_3, value_4, i, bone_override_slot, bone_override_slot_2, value_5, value_6, value_7;
    int value_2;
    float amount_1, amount_2, amount_3, amount_4;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    uint64 value_8;
    int value_9;

    if (AT(uint32, arg_1, 4) < 7u)
        goto LABEL_21;
    value_1 = AT(uint64, arg_1, 24);
    if (AT(uint128, arg_1, 16) == 0)
        goto LABEL_21;
    value_6 = AT(uint64, arg_1, 16);
    value_7 = value_1;
    if (!(uint8)are_bone_overrides_available())
        goto LABEL_21;
    value_2 = AT(uint32, arg_1, 32);
    if (value_2 < 0)
        goto LABEL_21;
    amount_1 = AT(float, arg_1, 40);
    if ((float)(amount_1 - amount_1) != 0.0)
        goto LABEL_21;
    amount_2 = AT(float, arg_1, 48);
    if ((float)(amount_2 - amount_2) != 0.0)
        goto LABEL_21;
    amount_3 = AT(float, arg_1, 64);
    if (*(float *)&int_16c594 < amount_3 || (float)(AT(float, arg_1, 56) - AT(float, arg_1, 56)) != 0.0 || amount_3 < 0.0)
        goto LABEL_21;
    value_9 = AT(uint32, arg_1, 56);
    amount_4 = amount_3;
    value_8 = JOIN64(LOW32(amount_2), LOW32(amount_1));
    if (!(uint32)count_ped_bone_overrides(-1, &value_6)) {
        value_3 = value_6;
        value_4 = value_7;
        for (i = 20; i != 9236; i += 72) {
            if (peds_data_3b6fb0[i] && *(uint64 *)&peds_data_3b6fb0[i - 20] == value_3 && *(uint64 *)&peds_data_3b6fb0[i - 12] == value_4)
                peds_data_3b6fb0[i] = 0;
        }
    }
    bone_override_slot = find_bone_override_slot(&value_6, (uint32)value_2);
    if (bone_override_slot) {
        bone_override_slot_2 = bone_override_slot;
        wide_1 = AT(uint128, bone_override_slot, 40);
        wide_2 = AT(uint128, bone_override_slot, 56);
        wide_5 = AT(uint128, bone_override_slot, 24);
        *(uint64 *)&wide_6 = wide_1;
        wide_7 = wide_2;
        LOW8(wide_5) = wide_5 | 2;
        *((float *)&wide_5 + 1) = amount_4;
        *((uint64 *)&wide_6 + 1) = value_8;
        LOW32(wide_7) = value_9;
        value_5 = 0;
        if (!(uint32)set_ped_bone_override_fb1c0(0x564953454F574E31LL, &value_6, value_2, 0, &wide_5, 0)) {
            wide_3 = wide_5;
            wide_4 = wide_6;
            AT(uint128, bone_override_slot_2, 56) = wide_7;
            AT(uint128, bone_override_slot_2, 40) = wide_4;
            AT(uint128, bone_override_slot_2, 24) = wide_3;
            AT(uint8, bone_override_slot_2, 20) = 1;
            value_5 = 1;
        }
        AT(uint64, arg_1, 272) = value_5;
    } else {
    LABEL_21:
        AT(uint64, arg_1, 272) = 0;
    }
    AT(uint32, arg_1, 8) = 1;
    return 0;
}

// Built-in that keeps a scale override on a ped bone.
int64 _PED_BONE_SET_SCALE(int64 arg_1) {
    int64 value_1, value_3, value_4, i, bone_override_slot, bone_override_slot_2, value_5, value_6, value_7;
    int value_2;
    float amount_1, amount_2, amount_3, amount_4;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    uint64 value_8;
    int value_9;

    if (AT(uint32, arg_1, 4) < 7u)
        goto LABEL_21;
    value_1 = AT(uint64, arg_1, 24);
    if (AT(uint128, arg_1, 16) == 0)
        goto LABEL_21;
    value_6 = AT(uint64, arg_1, 16);
    value_7 = value_1;
    if (!(uint8)are_bone_overrides_available())
        goto LABEL_21;
    value_2 = AT(uint32, arg_1, 32);
    if (value_2 < 0)
        goto LABEL_21;
    amount_1 = AT(float, arg_1, 40);
    if ((float)(amount_1 - amount_1) != 0.0)
        goto LABEL_21;
    amount_2 = AT(float, arg_1, 48);
    if ((float)(amount_2 - amount_2) != 0.0)
        goto LABEL_21;
    amount_3 = AT(float, arg_1, 64);
    if (*(float *)&int_16c594 < amount_3 || (float)(AT(float, arg_1, 56) - AT(float, arg_1, 56)) != 0.0 || amount_3 < 0.0)
        goto LABEL_21;
    value_9 = AT(uint32, arg_1, 56);
    amount_4 = amount_3;
    value_8 = JOIN64(LOW32(amount_2), LOW32(amount_1));
    if (!(uint32)count_ped_bone_overrides(-1, &value_6)) {
        value_3 = value_6;
        value_4 = value_7;
        for (i = 20; i != 9236; i += 72) {
            if (peds_data_3b6fb0[i] && *(uint64 *)&peds_data_3b6fb0[i - 20] == value_3 && *(uint64 *)&peds_data_3b6fb0[i - 12] == value_4)
                peds_data_3b6fb0[i] = 0;
        }
    }
    bone_override_slot = find_bone_override_slot(&value_6, (uint32)value_2);
    if (bone_override_slot) {
        bone_override_slot_2 = bone_override_slot;
        wide_1 = AT(uint128, bone_override_slot, 40);
        wide_2 = AT(uint128, bone_override_slot, 56);
        wide_5 = AT(uint128, bone_override_slot, 24);
        LOW32(wide_7) = wide_2;
        wide_6 = wide_1;
        LOW8(wide_5) = wide_5 | 4;
        *((float *)&wide_5 + 1) = amount_4;
        *(uint64 *)((char *)&wide_7 + 4) = value_8;
        HIGH32(wide_7) = value_9;
        value_5 = 0;
        if (!(uint32)set_ped_bone_override_fb1c0(0x564953454F574E31LL, &value_6, value_2, 0, &wide_5, 0)) {
            wide_3 = wide_5;
            wide_4 = wide_6;
            AT(uint128, bone_override_slot_2, 56) = wide_7;
            AT(uint128, bone_override_slot_2, 40) = wide_4;
            AT(uint128, bone_override_slot_2, 24) = wide_3;
            AT(uint8, bone_override_slot_2, 20) = 1;
            value_5 = 1;
        }
        AT(uint64, arg_1, 272) = value_5;
    } else {
    LABEL_21:
        AT(uint64, arg_1, 272) = 0;
    }
    AT(uint32, arg_1, 8) = 1;
    return 0;
}

// Built-in that clears one bone's override.
int64 clear_ped_bone_builtin(int64 arg_1) {
    int64 value_1, value_2, value_4, i;
    int value_3;

    value_1 = AT(uint64, arg_1, 16);
    value_2 = AT(uint64, arg_1, 24);
    if (AT(uint128, arg_1, 16) == 0 || (value_3 = AT(uint32, arg_1, 32), value_3 < 0) ||
        (uint32)clear_ped_bone_override(arg_1, AT(uint64, arg_1, 16), AT(uint64, arg_1, 24), (uint32)value_3)) {
        value_4 = 0;
    } else {
        for (i = 20; i != 9236; i += 72) {
            if (peds_data_3b6fb0[i] && *(uint64 *)&peds_data_3b6fb0[i - 20] == value_1 && *(uint64 *)&peds_data_3b6fb0[i - 12] == value_2 &&
                *(uint32 *)&peds_data_3b6fb0[i - 4] == value_3)
                peds_data_3b6fb0[i] = 0;
        }
        value_4 = 1;
    }
    AT(uint64, arg_1, 272) = value_4;
    AT(uint32, arg_1, 8) = 1;
    return 0;
}

// Built-in that clears all bone overrides of a ped.
int64 clear_ped_bones_builtin(int64 arg_1) {
    int64 value_1, value_2, i, value_3;

    value_1 = AT(uint64, arg_1, 16);
    value_2 = AT(uint64, arg_1, 24);
    if (AT(uint128, arg_1, 16) == 0) {
        value_3 = 0;
    } else {
        clear_ped_bone_overrides(arg_1, AT(uint64, arg_1, 16), AT(uint64, arg_1, 24));
        for (i = 20; i != 9236; i += 72) {
            if (peds_data_3b6fb0[i] && *(uint64 *)&peds_data_3b6fb0[i - 20] == value_1 && *(uint64 *)&peds_data_3b6fb0[i - 12] == value_2)
                peds_data_3b6fb0[i] = 0;
        }
        value_3 = 1;
    }
    AT(uint64, arg_1, 272) = value_3;
    AT(uint32, arg_1, 8) = 1;
    return 0;
}

// Built-in that returns how many bones of a ped are overridden.
int64 _PED_BONE_OVERRIDE_COUNT(int64 arg_1) {
    int64 value_1, value_2;
    int ped_bone_overrides;
    int64 buffer_1[5];

    value_1 = 0xFFFFFFFFLL;
    if (AT(uint32, arg_1, 4) >= 2u) {
        value_2 = AT(uint64, arg_1, 24);
        if (AT(uint128, arg_1, 16) != 0) {
            buffer_1[0] = AT(uint64, arg_1, 16);
            buffer_1[1] = value_2;
            ped_bone_overrides = count_ped_bone_overrides(-1, buffer_1);
            if (ped_bone_overrides || (uint32)get_ped_bone_count_fb000(buffer_1))
                value_1 = ped_bone_overrides;
        }
    }
    AT(uint64, arg_1, 272) = value_1;
    AT(uint32, arg_1, 8) = 1;
    return 0;
}

// Built-in that returns a ped's bone count.
int64 _PED_BONE_COUNT(int64 arg_1) {
    int64 value_1;
    uint32 ped_bone_count;
    uint64 buffer_1[3];

    if (AT(uint32, arg_1, 4) < 2u || (value_1 = AT(uint64, arg_1, 24), AT(uint128, arg_1, 16) == 0) ||
        (buffer_1[0] = AT(uint64, arg_1, 16), buffer_1[1] = value_1, (ped_bone_count = get_ped_bone_count_fb000(buffer_1)) == 0)) {
        ped_bone_count = -1;
    }
    AT(uint64, arg_1, 272) = ped_bone_count;
    AT(uint32, arg_1, 8) = 1;
    return 0;
}

// Table function that applies one bone transform.
int64 set_ped_bone_table_entry(int arg_1, int arg_2, int arg_3, int arg_4, int arg_5, int64 arg_6, double amount_1, double amount_2,
                               double amount_3, double amount_4) {
    return apply_ped_bone_transform(*(int64 *)&arg_4, *(int64 *)&arg_3, 0, *(int64 *)&arg_5);
}

// Table function that clears all bone overrides of one owner.
int64 PC_CALL clear_all_bone_overrides(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint64 buffer_1[2];

    value_1 = 1;
    if (arg_1 && arg_2) {
        buffer_1[0] = arg_2;
        buffer_1[1] = 0;
        value_1 = 0;
        clear_ped_bone_overrides_fb6d0(-1, buffer_1, 0, 0, 7u);
    }
    return value_1;
}

// Probably: clears bone overrides with handle minus one or zero.
int64 PC_CALL clear_bone_overrides_by_type(int64 arg_1, int64 arg_2) {
    uint32 value_1;

    value_1 = 1;
    if (arg_1 && (uint64)(arg_2 + 1) >= 2) {
        value_1 = 0;
        clear_ped_bone_overrides_fb6d0(arg_2, 0, 0, 0, 7u);
    }
    return value_1;
}

// Forwards to the ped check only when a pointer is given.
int64 check_bone_ped_if_set(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    if (arg_4)
        return is_ped_bone_ready();
    else
        return 0;
}

// Returns whether the ped bone system answers.
int64 PC_CALL is_ped_bone_ready() {
    return (uint8)are_bone_overrides_available();
}

// Table function that applies a transform with an extra value.
int64 set_ped_bone_table_blended(int arg_1, int arg_2, int arg_3, int arg_4, int arg_5, int arg_6, double amount_1, double amount_2,
                                 double amount_3, double amount_4) {
    return apply_ped_bone_transform(*(int64 *)&arg_4, *(int64 *)&arg_3, *(int64 *)&arg_5, *(int64 *)&arg_6);
}

// Clears all overrides of one ped.
int64 PC_CALL clear_ped_bone_overrides(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint64 buffer_1[2];

    value_1 = 1;
    if (arg_1 && arg_2 | arg_3) {
        buffer_1[0] = arg_2;
        buffer_1[1] = arg_3;
        value_1 = 0;
        clear_ped_bone_overrides_fb6d0(-1, buffer_1, 0, 0, 7u);
    }
    return value_1;
}

// Clears the override of one bone after checking its index.
int64 PC_CALL clear_ped_bone_override(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_2;
    int value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint64 buffer_1[2];

    value_3 = arg_4;
    value_1 = 1;
    if (arg_1) {
        if (arg_2 | arg_3) {
            value_2 = arg_4;
            buffer_1[0] = arg_2;
            buffer_1[1] = arg_3;
            if (!(uint8)is_on_script_thread() || (value_1 = 6, (uint32)get_ped_bone_count_fb000(buffer_1) - 1 >= value_2)) {
                value_1 = 0;
                clear_ped_bone_overrides_fb6d0(-1, buffer_1, &value_3, 0, 7u);
            }
        }
    }
    return value_1;
}

extern _UNKNOWN inside_9df8b;

// Forwards to the bone count getter when arguments are set. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 get_bone_count_if_valid(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    int64 value_1, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!(arg_3 | arg_5) || !arg_4)
        continue_at(inside_9df8b);
    get_ped_bone_count(arg_4, arg_3, arg_5, value_1);
    return result;
}

// Writes a ped's bone count.
void PC_CALL get_ped_bone_count(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int ped_bone_count;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint64 buffer_1[2];

    if (arg_4 && (uint8)is_on_script_thread()) {
        buffer_1[0] = arg_2;
        buffer_1[1] = arg_3;
        ped_bone_count = get_ped_bone_count_fb000(buffer_1);
        if (ped_bone_count)
            *(uint32 *)arg_4 = ped_bone_count;
    }
}

// Probably: checks arguments and returns only an error code.
int64 reject_bone_batch_call(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 result, value_1;

    result = 5 * (uint32)((arg_5 | arg_3) != 0) + 1;
    if (!value_1)
        result = 1;
    if (!arg_4)
        return 1;
    return result;
}

// Validates rotation, offset and scale and applies them to a bone.
int64 PC_CALL apply_ped_bone_transform(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_3, ped_bone_count, value_8, value_19;
    int64 value_2, value_5, value_6, value_7, value_11, value_13, value_15, value_17, value_18;
    float amount_1, amount_2;
    uint64 value_4;
    int value_9, set_ped_bone_override_2, value_12, value_14, value_16;
    char value_10;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    int64 buffer_1[2];
    uint8 buffer_2[4];

    value_1 = 1;
    if (arg_1 && (uint64)(arg_4 + 1) >= 2 && arg_2 | arg_3 && value_18 && value_19 - 1 <= 0xFFF) {
        value_2 = 0;
        while (1) {
            value_3 = *(uint32 *)(value_18 + value_2 + 8);
            if (value_3 > 0xF)
                return value_1;
            if ((value_3 & 0xB) == 0)
                return value_1;
            if (2 * (uint64)(value_3 & 8) + 56 > AT(uint32, value_18, value_2))
                return value_1;
            amount_1 = *(float *)(value_18 + value_2 + 12);
            if (amount_1 < 0.0)
                return value_1;
            if (*(float *)&int_16c594 < amount_1)
                return value_1;
            value_4 = *(uint64 *)(value_18 + value_2 + 48);
            if (value_4 > 0x757B12C00LL ||
                (value_3 & 1) != 0 && ((float)(*(float *)(value_18 + value_2 + 16) - *(float *)(value_18 + value_2 + 16)) != 0.0 ||
                                       (float)(*(float *)(value_18 + value_2 + 20) - *(float *)(value_18 + value_2 + 20)) != 0.0 ||
                                       (float)(*(float *)(value_18 + value_2 + 24) - *(float *)(value_18 + value_2 + 24)) != 0.0 ||
                                       (float)(*(float *)(value_18 + value_2 + 28) - *(float *)(value_18 + value_2 + 28)) != 0.0)) {
                return value_1;
            }
            if ((value_3 & 2) != 0)
                break;
            if ((value_3 & 8) != 0)
                goto LABEL_25;
        LABEL_29:
            if (AT(float, value_18, 12) != amount_1 || AT(uint64, value_18, 48) != value_4 ||
                ((AT(uint8, value_18, 8) ^ (uint8)value_3) & 4) != 0)
                return value_1;
            value_2 += 72;
            if (72LL * value_19 == value_2) {
                value_11 = 72LL * value_19;
                value_17 = value_19;
                value_1 = 7;
                if ((uint8)is_on_script_thread() && (uint8)are_bone_overrides_available()) {
                    buffer_1[0] = arg_2;
                    buffer_1[1] = arg_3;
                    ped_bone_count = get_ped_bone_count_fb000(buffer_1);
                    value_5 = 0;
                    value_1 = 6;
                    while (*(uint32 *)(value_18 + value_5 + 4) < ped_bone_count) {
                        value_5 += 72;
                        if (value_11 == value_5) {
                            value_17 *= 72;
                            value_6 = 0;
                            while (1) {
                                value_7 = *(uint64 *)(value_18 + value_6 + 48);
                                if (value_7 > 0x7FFFFFFF)
                                    LOW32(value_7) = 0;
                                value_8 = *(uint32 *)(value_18 + value_6 + 4);
                                buffer_2[0] = 0;
                                value_9 = *(uint32 *)(value_18 + value_6 + 8);
                                buffer_2[1] = ((value_9 & 4) == 0) + 1;
                                value_12 = *(uint32 *)(value_18 + value_6 + 12);
                                wide_1 = peds_block_16b730;
                                value_14 = 0;
                                value_13 = 0;
                                value_15 = block_16b8d0;
                                value_16 = 1065353216;
                                value_10 = 0;
                                if ((value_9 & 1) != 0) {
                                    buffer_2[0] = 1;
                                    wide_1 = *(uint128 *)(value_18 + value_6 + 16);
                                    value_10 = 1;
                                }
                                if ((value_9 & 2) != 0) {
                                    value_10 |= 2u;
                                    buffer_2[0] = value_10;
                                    value_13 = *(uint64 *)(value_18 + value_6 + 32);
                                    value_14 = *(uint32 *)(value_18 + value_6 + 40);
                                }
                                if ((value_9 & 8) != 0) {
                                    buffer_2[0] = value_10 | 4;
                                    value_15 = *(uint64 *)(value_18 + value_6 + 56);
                                    value_16 = *(uint32 *)(value_18 + value_6 + 64);
                                }
                                set_ped_bone_override_2 =
                                    set_ped_bone_override_fb1c0(arg_4, buffer_1, value_8, 0, (int128 *)buffer_2, value_7);
                                if (set_ped_bone_override_2)
                                    break;
                                value_6 += 72;
                                if (value_17 == value_6)
                                    return 0;
                            }
                            if ((uint32)(set_ped_bone_override_2 - 1) >= 2) {
                                if (set_ped_bone_override_2 == 3)
                                    return 1;
                                else
                                    return 7;
                            }
                            return value_1;
                        }
                    }
                }
                return value_1;
            }
        }
        if ((float)(*(float *)(value_18 + value_2 + 32) - *(float *)(value_18 + value_2 + 32)) != 0.0 ||
            (float)(*(float *)(value_18 + value_2 + 36) - *(float *)(value_18 + value_2 + 36)) != 0.0)
            return value_1;
        amount_2 = *(float *)(value_18 + value_2 + 40) - *(float *)(value_18 + value_2 + 40);
        if ((value_3 & 8) != 0 && amount_2 == 0.0) {
        LABEL_25:
            if ((float)(*(float *)(value_18 + value_2 + 56) - *(float *)(value_18 + value_2 + 56)) != 0.0 ||
                (float)(*(float *)(value_18 + value_2 + 60) - *(float *)(value_18 + value_2 + 60)) != 0.0)
                return value_1;
            amount_2 = *(float *)(value_18 + value_2 + 64) - *(float *)(value_18 + value_2 + 64);
        }
        if (amount_2 != 0.0)
            return value_1;
        goto LABEL_29;
    }
    return value_1;
}

extern _UNKNOWN inside_9e4e7;

// Finds the slot of a ped's bone override or a free one. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 find_bone_override_slot(int64 *pointer_1, int64 arg_1) {
    int64 i;
    char value_1;
    uint8 *pointer_2;
    uint8 *pointer_3;

    pointer_2 = 0;
    for (i = 0; i != 9216; i += 72) {
        pointer_3 = pointer_2;
        pointer_2 = &peds_data_3b6fb0[i];
        value_1 = peds_data_3b6fb0[i + 20];
        if (value_1 && *(uint32 *)&peds_data_3b6fb0[i + 16] == (uint32)arg_1 && *(uint64 *)&peds_data_3b6fb0[i] == *pointer_1 &&
            *(uint64 *)&peds_data_3b6fb0[i + 8] == pointer_1[1])
            continue_at(inside_9e4e7);
        if (pointer_3)
            pointer_2 = pointer_3;
        if (value_1)
            pointer_2 = pointer_3;
    }
    if (pointer_2)
        return init_bone_override_slot(pointer_1, arg_1);
    else
        return 0;
}

// Fills a new slot with an identity transform.
int64 init_bone_override_slot(uint128 *pointer_1, int arg_1) {
    int64 result;

    *(uint128 *)result = *pointer_1;
    AT(uint32, result, 16) = arg_1;
    AT(uint8, result, 20) = 0;
    AT(uint16, result, 24) = 512;
    AT(uint128, result, 28) = (uint32)int_16c594;
    AT(uint32, result, 44) = 1065353216;
    AT(uint64, result, 48) = 0;
    AT(uint32, result, 56) = 0;
    AT(uint64, result, 60) = block_16b8d0;
    AT(uint32, result, 68) = 1065353216;
    return result;
}

// Stores the functions and detour for skeleton updates used by bone poses.
int64 install_skeleton_update_hook(int64 arg_1) {
    int64 result;

    memcpy_import();
    set_cloth_pose_functions((int128 *)(arg_1 + 72), detour_skeleton_update);
    return result;
}

// Detour that applies the bone overrides while the game updates a skeleton.
int64 detour_skeleton_update(int64 arg_1, int64 arg_2, int16 *pointer_1, uint32 arg_3) {
    uint32 value_1, value_6, value_10, value_39, value_48;
    int64 result, value_2, value_3, value_4, value_8, value_11, value_13, value_14, value_15, value_16, value_17, value_23, value_24,
        value_25;
    int64 value_33, value_35, value_36, value_37, value_38, value_41, value_44, value_49;
    int value_5, value_7, value_9, value_12, value_18, value_30, memcmp_2, value_34, value_40, value_47;
    Vec128 vector_1, si128, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12;
    int16 value_19, value_20, value_21, value_27, value_28, value_29, value_31, value_32, value_42, value_43, value_46;
    bool value_22;
    char value_26;
    uint64 i, value_45;
    int16 *pointer_2;
    int16 *pointer_3;
    int16 *pointer_4;
    int16 *pointer_5;
    int16 *pointer_6;
    int16 *pointer_7;
    int16 *pointer_8;
    int16 *pointer_9;
    int16 *pointer_10;
    int16 *pointer_11;
    int16 *pointer_12;
    int16 *pointer_13;
    uint32 *pointer_14;

    value_1 = arg_3;
    if (!peds_int_3ed0c0) {
        result = (uint32)peds_int_3ed0a8;
        if (!peds_int_3ed0a8)
            return result;
    }
    value_2 = arg_2;
    if (peds_int_3ed0a8) {
        value_3 = 264;
        value_4 = peds_long_3ed098;
        while (1) {
            if (*(uint64 *)(peds_long_3ed098 + value_3 - 264) == arg_1) {
                value_3 -= 264;
                if (arg_3 > 0x400)
                    goto LABEL_77;
                goto LABEL_15;
            }
            if (*(uint64 *)(peds_long_3ed098 + value_3 - 176) == arg_1) {
                value_3 -= 176;
            LABEL_14:
                if (arg_3 > 0x400)
                    goto LABEL_77;
                goto LABEL_15;
            }
            if (*(uint64 *)(peds_long_3ed098 + value_3 - 88) == arg_1)
                break;
            if (AT(uint64, peds_long_3ed098, value_3) == arg_1)
                goto LABEL_14;
            value_3 += 352;
            if (value_3 == 5896)
                goto LABEL_77;
        }
        value_3 -= 88;
        if (arg_3 > 0x400)
            goto LABEL_77;
    LABEL_15:
        if (!atomic_exchange((volatile int32 *)(peds_long_3ed098 + value_3 + 28), 1))
            goto LABEL_32;
        value_5 = 0;
        while (1) {
            mm_pause();
            if (!atomic_exchange((volatile int32 *)(value_4 + value_3 + 28), 1)) {
                value_6 = -value_5;
                goto LABEL_31;
            }
            mm_pause();
            if (!atomic_exchange((volatile int32 *)(value_4 + value_3 + 28), 1)) {
                value_7 = 1;
                goto LABEL_30;
            }
            mm_pause();
            if (!atomic_exchange((volatile int32 *)(value_4 + value_3 + 28), 1)) {
                value_7 = 2;
                goto LABEL_30;
            }
            mm_pause();
            if (!atomic_exchange((volatile int32 *)(value_4 + value_3 + 28), 1))
                break;
            mm_pause();
            if (value_5 == -199995)
                goto LABEL_77;
            value_5 -= 5;
            if (!atomic_exchange((volatile int32 *)(value_4 + value_3 + 28), 1)) {
                value_6 = ~value_5;
                goto LABEL_31;
            }
        }
        value_7 = 3;
    LABEL_30:
        value_6 = value_7 - value_5;
    LABEL_31:
        if (value_6 <= 0x30D3E) {
        LABEL_32:
            if (AT(uint64, value_4, value_3) != arg_1) {
            LABEL_76:
                *(uint32 *)(value_4 + value_3 + 28) = 0;
                goto LABEL_77;
            }
            value_8 = arg_1;
            value_9 = (peds_int_3ed0a4 == 0) + peds_int_3ed0a4;
            pointer_2 = *(int16 **)(value_4 + value_3 + 48);
            value_10 = 0;
            if (value_1 && pointer_2 != pointer_1) {
                if (value_1 >= 9) {
                    value_13 = 8;
                    if ((value_1 & 7) != 0)
                        value_13 = value_1 & 7;
                    value_11 = value_1 - value_13;
                    pointer_3 = pointer_1 + 37;
                    vector_1 = AS(Vec128, 0);
                    si128 = mm_load_si128((const Vec128 *)&block_16b810);
                    value_14 = value_11;
                    vector_2 = AS(Vec128, 0);
                    do {
                        vector_3 =
                            mm_cmpgt_epi16(mm_insert_epi16(mm_insert_epi16(mm_insert_epi16(mm_cvtsi32_si128((uint16) * (pointer_3 - 37)),
                                                                                           (uint16) * (pointer_3 - 32), 1),
                                                                           (uint16) * (pointer_3 - 27), 2),
                                                           (uint16) * (pointer_3 - 22), 3),
                                           (Vec128)-1LL);
                        vector_4 = mm_add_epi32(mm_and_si128(mm_unpacklo_epi16(vector_3, vector_3), si128), vector_1);
                        vector_5 =
                            mm_cmpgt_epi16(mm_insert_epi16(mm_insert_epi16(mm_insert_epi16(mm_cvtsi32_si128((uint16) * (pointer_3 - 17)),
                                                                                           (uint16) * (pointer_3 - 12), 1),
                                                                           (uint16) * (pointer_3 - 7), 2),
                                                           (uint16) * (pointer_3 - 2), 3),
                                           (Vec128)-1LL);
                        vector_6 = mm_add_epi32(mm_and_si128(mm_unpacklo_epi16(vector_5, vector_5), si128), vector_2);
                        vector_7 =
                            mm_cmpgt_epi16(mm_insert_epi16(mm_insert_epi16(mm_insert_epi16(mm_cvtsi32_si128((uint16) * (pointer_3 - 36)),
                                                                                           (uint16) * (pointer_3 - 31), 1),
                                                                           (uint16) * (pointer_3 - 26), 2),
                                                           (uint16) * (pointer_3 - 21), 3),
                                           (Vec128)-1LL);
                        vector_8 =
                            mm_cmpgt_epi16(mm_insert_epi16(mm_insert_epi16(mm_insert_epi16(mm_cvtsi32_si128((uint16) * (pointer_3 - 16)),
                                                                                           (uint16) * (pointer_3 - 11), 1),
                                                                           (uint16) * (pointer_3 - 6), 2),
                                                           (uint16) * (pointer_3 - 1), 3),
                                           (Vec128)-1LL);
                        vector_9 =
                            mm_cmpgt_epi16(mm_insert_epi16(mm_insert_epi16(mm_insert_epi16(mm_cvtsi32_si128((uint16) * (pointer_3 - 35)),
                                                                                           (uint16) * (pointer_3 - 30), 1),
                                                                           (uint16) * (pointer_3 - 25), 2),
                                                           (uint16) * (pointer_3 - 20), 3),
                                           (Vec128)-1LL);
                        vector_1 = mm_add_epi32(mm_add_epi32(mm_and_si128(mm_unpacklo_epi16(vector_9, vector_9), si128),
                                                             mm_and_si128(mm_unpacklo_epi16(vector_7, vector_7), si128)),
                                                vector_4);
                        vector_10 =
                            mm_cmpgt_epi16(mm_insert_epi16(mm_insert_epi16(mm_insert_epi16(mm_cvtsi32_si128((uint16) * (pointer_3 - 15)),
                                                                                           (uint16) * (pointer_3 - 10), 1),
                                                                           (uint16) * (pointer_3 - 5), 2),
                                                           (uint16)*pointer_3, 3),
                                           (Vec128)-1LL);
                        vector_2 = mm_add_epi32(mm_add_epi32(mm_and_si128(mm_unpacklo_epi16(vector_10, vector_10), si128),
                                                             mm_and_si128(mm_unpacklo_epi16(vector_8, vector_8), si128)),
                                                vector_6);
                        pointer_3 += 40;
                        value_14 -= 8;
                    } while (value_14);
                    vector_11 = mm_add_epi32(vector_2, vector_1);
                    vector_12 = mm_add_epi32(mm_shuffle_epi32(vector_11, 238), vector_11);
                    value_12 = mm_cvtsi128_si32(mm_add_epi32(mm_shuffle_epi32(vector_12, 85), vector_12));
                } else {
                    value_11 = 0;
                    value_12 = 0;
                }
                value_15 = value_1 - value_11;
                pointer_4 = &pointer_1[5 * value_11 + 2];
                do {
                    value_10 = (*(pointer_4 - 1) >= 0) + (*pointer_4 >= 0) + value_12 + (*(pointer_4 - 2) >= 0);
                    pointer_4 += 5;
                    value_12 = value_10;
                    --value_15;
                } while (value_15);
            }
            arg_1 = value_8;
            value_48 = value_1;
            value_36 = value_8;
            value_37 = value_3;
            value_38 = value_4;
            value_40 = (peds_int_3ed0a4 == 0) + peds_int_3ed0a4;
            if (pointer_2 != pointer_1) {
                if (pointer_2 && value_10 <= *(uint32 *)(value_4 + value_3 + 56) &&
                    (uint32)(value_9 - *(uint32 *)(value_4 + value_3 + 60)) < 0xC9) {
                    value_49 = *(uint64 *)(value_4 + value_3 + 80);
                    if (!*(uint8 *)(value_4 + value_3 + 64)) {
                    LABEL_75:
                        *(uint32 *)(value_4 + value_3 + 44) = value_9;
                        goto LABEL_76;
                    }
                LABEL_59:
                    value_47 = *(uint32 *)(value_4 + value_3 + 32);
                    value_23 = value_49;
                    if (value_1 && value_47 == value_48) {
                        value_24 = value_49 + 49152;
                        pointer_6 = pointer_1 + 2;
                        value_25 = 0;
                        do {
                            value_26 = *((uint8 *)0x1A800LL + value_23 + value_25);
                            if (value_26) {
                                value_27 = *(pointer_6 - 1);
                                value_28 = *pointer_6;
                                if ((value_26 & 1) != 0 && *(pointer_6 - 2) >= 0) {
                                    value_42 = *pointer_6;
                                    pointer_7 = pointer_1;
                                    memcpy_import();
                                    value_28 = value_42;
                                    pointer_1 = pointer_7;
                                    value_2 = arg_2;
                                    value_26 = *((uint8 *)0x1A800LL + value_49 + value_25);
                                }
                                if ((value_26 & 2) != 0 && value_27 >= 0) {
                                    value_29 = value_28;
                                    pointer_8 = pointer_1;
                                    memcpy_import();
                                    value_28 = value_29;
                                    value_2 = arg_2;
                                    pointer_1 = pointer_8;
                                    value_26 = *((uint8 *)0x1A800LL + value_49 + value_25);
                                }
                                value_23 = value_49;
                                if ((value_26 & 4) != 0 && value_28 >= 0) {
                                    pointer_9 = pointer_1;
                                    memcpy_import();
                                    pointer_1 = pointer_9;
                                    value_23 = value_49;
                                }
                            }
                            ++value_25;
                            value_24 += 48;
                            pointer_6 += 5;
                        } while (value_48 != value_25);
                    }
                    value_1 = value_48;
                    arg_1 = value_36;
                    value_3 = value_37;
                    value_4 = value_38;
                    value_9 = value_40;
                    if (value_47 == value_48) {
                        atomic_increment(&peds_int_3ed0b8);
                        atomic_increment(&peds_int_3ed0bc);
                    }
                    goto LABEL_75;
                }
                *(uint64 *)(value_4 + value_3 + 48) = pointer_1;
                *(uint32 *)(value_4 + value_3 + 56) = value_10;
            }
            value_49 = *(uint64 *)(value_4 + value_3 + 80);
            *(uint32 *)(value_4 + value_3 + 60) = value_9;
            if (*(uint32 *)(value_4 + value_3 + 40) == *(uint32 *)(value_4 + value_3 + 36) ||
                *(uint32 *)(value_4 + value_3 + 32) != value_1) {
                pointer_5 = pointer_1;
                memcpy_import();
                memcpy_import();
                if (value_1) {
                    value_16 = value_33 + 96LL * value_39 + 48;
                    value_18 = 16 * value_1;
                    value_35 = 48LL * value_1;
                    value_17 = 49156;
                    LOW16(value_18) = 8;
                    value_44 = 0;
                    pointer_12 = pointer_5;
                    do {
                        value_34 = value_18;
                        value_41 = value_16;
                        value_19 = pointer_12[value_17 - 49156];
                        value_46 = pointer_12[value_17 - 49155];
                        value_20 = pointer_12[value_17 - 49154];
                        memcpy_import();
                        memcpy_import();
                        memcpy_import();
                        memcpy_import();
                        value_21 = (value_43 == -1) << 15;
                        *(uint16 *)(value_49 + value_17 * 2 - 8) = value_21 | (value_34 - 8) | value_19 & 0x8000;
                        pointer_5 = pointer_12;
                        *(uint16 *)(value_49 + value_17 * 2 - 6) = value_21 | value_46 & 0x8000 | (value_34 - 4);
                        *(uint16 *)(value_49 + value_17 * 2 - 4) = value_21 | value_34 | value_20 & 0x8000;
                        *(uint32 *)(value_49 + value_17 * 2 - 2) = 0;
                        value_16 = value_41 + 2;
                        value_17 += 5;
                        value_18 = value_34 + 12;
                        value_44 += 48;
                    } while (value_35 != value_44);
                }
                pointer_1 = pointer_5;
                value_3 = value_37;
                if (*(uint8 *)(value_4 + value_37 + 64)) {
                    value_1 = value_48;
                    value_22 = *(uint32 *)(value_4 + value_37 + 32) == value_48;
                    value_2 = arg_2;
                } else {
                    value_22 = 0;
                    value_2 = arg_2;
                    value_1 = value_48;
                }
                *(uint8 *)(value_4 + value_37 + 64) = value_22;
                *(uint32 *)(value_4 + value_37 + 32) = value_1;
                ++*(uint32 *)(value_4 + value_37 + 36);
                atomic_increment((uint32 *)&peds_long_3ed0b0 + 1);
                arg_1 = value_36;
                value_9 = value_40;
            }
            if (!*(uint8 *)(value_4 + value_3 + 64))
                goto LABEL_75;
            goto LABEL_59;
        }
    }
LABEL_77:
    pointer_10 = pointer_1;
    result = (int64)build_overridden_pose(arg_1, value_2, pointer_1, 1);
    pointer_14 = (uint32 *)result;
    if (result && value_1) {
        value_45 = value_1;
        pointer_11 = pointer_10 + 2;
        value_30 = 0;
        for (i = 0; i < value_45; ++i) {
            if (*(uint64 *)&pointer_14[2 * i + 14852]) {
                value_31 = *(pointer_11 - 1);
                pointer_13 = pointer_11;
                value_32 = *pointer_11;
                if (*(pointer_11 - 2) >= 0 && (uint32)memcmp())
                    memcpy_import();
                if (value_31 >= 0 && (uint32)memcmp())
                    memcpy_import();
                pointer_11 = pointer_13;
                if (value_32 >= 0) {
                    memcmp_2 = memcmp();
                    pointer_11 = pointer_13;
                    if (memcmp_2) {
                        memcpy_import();
                        pointer_11 = pointer_13;
                    }
                }
            }
            value_30 += 3;
            pointer_11 += 5;
        }
    } else if (!result) {
        return result;
    }
    result = (int64)pointer_14;
    *pointer_14 = 0;
    return result;
}

// Tells whether all addresses needed for bone overrides are present.
int64 are_bone_overrides_available(void) {
    bool value_1, value_2;

    value_1 = (uint64)peds_block_3ed000 != 0 && *((uint64 *)&peds_block_3ed000 + 1) != 0;
    if (peds_byte_3ed088) {
        value_2 = value_1 && are_cloth_pose_functions_set();
    } else {
        value_2 = 0;
        if ((uint64)peds_block_3ed010 != 0 && value_1 && *((uint64 *)&peds_block_3ed010 + 1) && peds_block_3ed020 &&
            (uint64)peds_data_3ed028)
            value_2 = *((uint64 *)&peds_data_3ed028 + 1) != 0;
    }
    return value_2 & (uint8)(peds_byte_3ed090 ^ 1);
}

// Resolves a ped and returns the number of bones.
int64 get_ped_bone_count_fb000(int64 arg_1) {
    int64 object, value_1;

    if (peds_block_3ed000 && (object = resolve_object_of_type((uint128 *)arg_1, DWORD2(peds_block_3ed030))) != 0 &&
        (value_1 = peds_block_3ed000(object), (uint64)(value_1 - 0x800000000000LL) >= 0xFFFF800000010000LL)) {
        return count_skeleton_bones(value_1);
    } else {
        return 0;
    }
}

// Finds the index of a bone on a ped from its tag number.
int64 find_ped_bone_index(int64 arg_1, uint32 arg_2) {
    bool value_2;
    uint32 value_3;
    int64 object, value_4, value_7, value_8, value_9;
    uint64 value_6, value_10;
    int64 (*value_1)(uint64);
    int64 (*value_5)(int64, int64, int64, int64);
    uint32 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_7 = 0;
    value_1 = peds_block_3ed000;
    value_2 = peds_block_3ed000 != 0 && *(&peds_block_3ed000 + 1) != 0;
    if (peds_byte_3ed088) {
        value_3 = -1;
        if (!value_2 || !are_cloth_pose_functions_set())
            return value_3;
        value_1 = peds_block_3ed000;
    } else {
        value_3 = -1;
        if ((uint64)peds_block_3ed010 == 0 || !value_2 || !*((uint64 *)&peds_block_3ed010 + 1) || !(uint64)peds_block_3ed020 ||
            !*((uint64 *)&peds_block_3ed020 + 1) || !(uint64)peds_block_3ed030) {
            return value_3;
        }
    }
    if (value_1) {
        object = resolve_object_of_type((uint128 *)arg_1, DWORD2(peds_block_3ed030));
        if (object) {
            value_4 = peds_block_3ed000(object);
            if ((uint64)(value_4 - 0x800000000000LL) >= 0xFFFF800000010000LL) {
                value_5 = (int64 (*)(int64, int64, int64, int64)) * (&peds_block_3ed000 + 1);
                value_6 = ((int64 (*)(int64, uint64)) * (&peds_block_3ed000 + 1))(value_4, arg_2);
                if ((value_6 & 1) != 0)
                    goto LABEL_24;
                pointer_1 = &peds_data_1bc810;
                value_8 = 648;
                do {
                    if (*(pointer_1 - 4) == arg_2) {
                        pointer_1 -= 4;
                        goto LABEL_22;
                    }
                    if (*(pointer_1 - 2) == arg_2)
                        break;
                    if (*pointer_1 == arg_2)
                        goto LABEL_22;
                    pointer_1 += 6;
                    value_8 -= 24;
                } while (value_8);
                pointer_1 -= 2;
            LABEL_22:
                value_9 = (uint32)pointer_1[1];
                if ((uint32)value_9) {
                    value_6 = value_5(value_4, value_9, value_7, value_8);
                    if ((value_6 & 1) != 0) {
                    LABEL_24:
                        value_10 = HIGH32(value_6);
                        value_3 = -1;
                        if ((uint32)count_skeleton_bones(value_4) > HIGH32(value_6))
                            return (uint32)value_10;
                    }
                }
            }
        }
    }
    return value_3;
}

// Adds or updates an override for one bone of a ped.
int64 set_ped_bone_override_fb1c0(int64 arg_1, int64 *pointer_1, uint32 arg_2, uint32 *pointer_2, int128 *pointer_3, int arg_3) {
    bool value_2;
    uint32 value_3, value_4, value_12;
    int64 value_5, object, value_6, value_7, value_8, value_9, value_10, value_13, value_14, i, value_17;
    char value_11;
    int128 wide_1, wide_2, wide_3;
    int value_15, value_16;
    int64 (*value_1)(uint64);
    int128 *pointer_4;
    uint32 *pointer_5;

    value_1 = peds_block_3ed000;
    value_2 = peds_block_3ed000 != 0 && *(&peds_block_3ed000 + 1) != 0;
    if (peds_byte_3ed088) {
        value_3 = 4;
        if (!value_2)
            return value_3;
        value_16 = arg_3;
        pointer_5 = pointer_2;
        value_4 = arg_2;
        value_5 = arg_1;
        pointer_4 = pointer_3;
        if (!are_cloth_pose_functions_set())
            return value_3;
        value_1 = peds_block_3ed000;
    } else {
        value_3 = 4;
        if ((uint64)peds_block_3ed010 == 0 || !value_2)
            return value_3;
        if (!*((uint64 *)&peds_block_3ed010 + 1))
            return value_3;
        if (!peds_block_3ed020)
            return value_3;
        if (!(uint64)peds_data_3ed028)
            return value_3;
        value_16 = arg_3;
        pointer_5 = pointer_2;
        value_4 = arg_2;
        value_5 = arg_1;
        pointer_4 = pointer_3;
        if (!*((uint64 *)&peds_data_3ed028 + 1))
            return value_3;
    }
    value_3 = 1;
    if (value_1) {
        object = resolve_object_of_type(pointer_1, peds_data_3ed038);
        if (object) {
            value_6 = peds_block_3ed000(object);
            if ((uint64)(value_6 - 0x800000000000LL) >= 0xFFFF800000010000LL) {
                value_17 = value_6;
                value_3 = 2;
                if ((uint32)count_skeleton_bones(value_6) > value_4) {
                    value_3 = 4;
                    if (install_bone_override_hooks()) {
                        value_7 = peds_long_3ed098 + 5632;
                        value_8 = 0;
                        value_9 = 0;
                        while (1) {
                            value_10 = value_9;
                            value_9 = value_7 + value_8;
                            value_11 = AT(uint8, value_7, value_8);
                            if (value_11) {
                                if (*(uint64 *)(value_7 + value_8 + 8) == value_5 && *(uint32 *)(value_7 + value_8 + 40) == value_4 &&
                                    *(uint64 *)(value_7 + value_8 + 16) == *pointer_1 &&
                                    *(uint64 *)(value_7 + value_8 + 24) == pointer_1[1]) {
                                    break;
                                }
                            }
                            if (value_10)
                                value_9 = value_10;
                            if (value_11)
                                value_9 = value_10;
                            value_8 += 104;
                            if (value_8 == 66560) {
                                if (!value_9)
                                    return 3;
                                if (!*(uint8 *)value_9) {
                                    wide_3 = *(uint128 *)pointer_1;
                                    if (pointer_5)
                                        value_12 = *pointer_5;
                                    else
                                        value_12 = 0;
                                    *(uint8 *)value_9 = 1;
                                    AT(uint8, value_9, 1) = pointer_5 != 0;
                                    AT(uint64, value_9, 8) = value_5;
                                    AT(uint128, value_9, 16) = wide_3;
                                    AT(uint64, value_9, 32) = value_6;
                                    AT(uint32, value_9, 40) = value_4;
                                    AT(uint32, value_9, 44) = value_12;
                                    AT(uint32, value_9, 48) = 0;
                                    AT(uint128, value_9, 52) = 0;
                                    AT(uint128, value_9, 68) = 0;
                                    AT(uint128, value_9, 84) = 0;
                                    ++peds_int_3ed094;
                                }
                                break;
                            }
                        }
                        if (value_5) {
                            wide_1 = *pointer_4;
                            wide_2 = pointer_4[1];
                            AT(uint128, value_9, 84) = pointer_4[2];
                            AT(uint128, value_9, 68) = wide_2;
                            AT(uint128, value_9, 52) = wide_1;
                            value_13 = peds_long_3ed098;
                            value_14 = *pointer_1;
                            value_15 = value_16 + (peds_int_3ed0a4 + value_16 == 0) + peds_int_3ed0a4;
                            if (!value_16)
                                value_15 = 0;
                            for (i = 5688; i != 72248; i += 104) {
                                if (*(uint8 *)(value_13 + i - 56) && *(uint64 *)(value_13 + i - 48) == value_5 &&
                                    *(uint64 *)(value_13 + i - 40) == value_14 && *(uint64 *)(value_13 + i - 32) == pointer_1[1]) {
                                    *(uint8 *)(value_13 + i - 3) = *((uint8 *)pointer_4 + 1);
                                    AT(uint32, value_13, i) = *((uint32 *)pointer_4 + 1);
                                    *(uint32 *)(value_13 + i - 8) = value_15;
                                }
                            }
                        } else {
                            AT(uint8, value_9, 53) = *((uint8 *)pointer_4 + 1);
                            AT(uint32, value_9, 56) = *((uint32 *)pointer_4 + 1);
                            merge_bone_override_parts((uint8 *)(value_9 + 52), (uint8 *)pointer_4);
                        }
                        AT(uint64, value_9, 32) = value_17;
                        peds_byte_3ed0a0 = 1;
                        return 0;
                    }
                }
            }
        }
    }
    return value_3;
}

// Installs the three pose detours and remembers if that failed.
char install_bone_override_hooks(void) {
    bool value_1;
    char result;
    int install_hook_2, install_hook_3, install_hook_4;

    value_1 = peds_block_3ed000 != 0 && *(&peds_block_3ed000 + 1) != 0;
    if (peds_byte_3ed088) {
        if (!value_1 || !are_cloth_pose_functions_set())
            return 0;
    } else {
        result = 0;
        if ((uint64)peds_block_3ed010 == 0 || !value_1 || !*((uint64 *)&peds_block_3ed010 + 1) || !(uint64)peds_block_3ed020 ||
            !*((uint64 *)&peds_block_3ed020 + 1) || !(uint64)peds_block_3ed030) {
            return result;
        }
    }
    if (peds_byte_3ed090)
        return 0;
    if (peds_long_3ed098 || (peds_long_3ed098 = peds_block_3ed040(457280)) != 0 && (memset(), peds_long_3ed098)) {
        if (!peds_byte_3ed088) {
            install_hook_2 = install_hook(peds_block_3ed020, detour_pose_job);
            install_hook_3 = install_hook(*((int64 *)&peds_block_3ed020 + 1), detour_pose_batch);
            install_hook_4 = install_hook(peds_block_3ed030, detour_pose_draw_input);
            if (!install_hook_2 || install_hook_2 == 3 || !install_hook_3 || install_hook_3 == 3 || install_hook_4 == 3 || !install_hook_4)
                peds_byte_3ed090 = 1;
        }
    }
    return (peds_long_3ed098 != 0) & (peds_byte_3ed090 ^ 1);
}

// Combines the flag bits that say which parts of a bone are overridden.
int64 merge_bone_override_parts(uint8 *pointer_1, uint8 *pointer_2) {
    int64 result;

    result = *pointer_2;
    if ((result & 1) == 0) {
        if ((result & 2) == 0)
            goto LABEL_3;
    LABEL_7:
        memcpy_import();
        result = *pointer_2;
        if ((result & 4) == 0)
            goto LABEL_5;
        goto LABEL_4;
    }
    memcpy_import();
    result = *pointer_2;
    if ((result & 2) != 0)
        goto LABEL_7;
LABEL_3:
    if ((result & 4) != 0) {
    LABEL_4:
        memcpy_import();
        result = *pointer_2;
    }
LABEL_5:
    *pointer_1 |= result;
    return result;
}

// Removes matching bone overrides of a ped from the table.
int64 clear_ped_bone_overrides_fb6d0(int64 arg_1, uint64 *pointer_1, uint32 *pointer_2, uint32 *pointer_3, uint8 arg_2) {
    int value_1;
    int64 value_2, value_3, result, value_4, value_8;
    bool value_5;
    uint8 value_6;
    char value_7;

    value_1 = peds_int_3ed094;
    if (!peds_int_3ed094)
        return 0;
    value_2 = peds_long_3ed098 + 5632;
    value_3 = 0;
    result = 0;
    do {
        if (AT(uint8, value_2, value_3)) {
            value_4 = *(uint64 *)(value_2 + value_3 + 8);
            value_5 = value_4 == arg_1;
            if (arg_1 == -1)
                value_5 = value_4 != 0;
            if (value_5 &&
                (!pointer_1 || *(uint64 *)(value_2 + value_3 + 16) == *pointer_1 && *(uint64 *)(value_2 + value_3 + 24) == pointer_1[1]) &&
                (!pointer_2 || *(uint32 *)(value_2 + value_3 + 40) == *pointer_2) &&
                (!pointer_3 || *(uint8 *)(value_2 + value_3 + 1) && *(uint32 *)(value_2 + value_3 + 44) == *pointer_3)) {
                value_6 = *(uint8 *)(value_2 + value_3 + 52);
                if ((arg_2 & value_6) != 0) {
                    result = (uint32)(result + 1);
                    peds_byte_3ed0a0 = 1;
                    value_7 = ~arg_2 & value_6;
                    *(uint8 *)(value_2 + value_3 + 52) = value_7;
                    if (!value_7) {
                        value_8 = value_2 + value_3;
                        AT(uint128, value_8, 80) = 0;
                        AT(uint128, value_8, 64) = 0;
                        AT(uint128, value_8, 48) = 0;
                        AT(uint128, value_8, 32) = 0;
                        AT(uint128, value_8, 16) = 0;
                        *(uint128 *)value_8 = 0;
                        AT(uint64, value_8, 96) = 0;
                        peds_int_3ed094 = --value_1;
                    }
                }
            }
        }
        value_3 += 104;
    } while (value_3 != 66560);
    return result;
}

// Counts the bone overrides held for a ped.
int64 count_ped_bone_overrides(int64 arg_1, int64 *pointer_1) {
    int64 value_1, value_2, value_3, value_4, result, value_5, value_8, value_9;
    bool value_6, value_10;
    int value_7;

    if (!peds_int_3ed094)
        return 0;
    value_1 = *pointer_1;
    value_2 = pointer_1[1];
    value_3 = 5632;
    value_4 = 0;
    result = 0;
    do {
        if (AT(uint8, peds_long_3ed098, value_3)) {
            value_5 = *(uint64 *)(peds_long_3ed098 + value_3 + 8);
            value_6 = value_5 == arg_1;
            if (arg_1 == -1)
                value_6 = value_5 != 0;
            if (value_6 && *(uint64 *)(peds_long_3ed098 + value_3 + 16) == value_1 &&
                *(uint64 *)(peds_long_3ed098 + value_3 + 24) == value_2) {
                value_7 = 1;
                if (value_3 != 5632) {
                    value_8 = 0;
                    while (1) {
                        if (*(uint8 *)(peds_long_3ed098 + value_8 + 5632)) {
                            value_9 = *(uint64 *)(peds_long_3ed098 + value_8 + 5640);
                            value_10 = value_9 == arg_1;
                            if (arg_1 == -1)
                                value_10 = value_9 != 0;
                            if (value_10 && *(uint64 *)(peds_long_3ed098 + value_8 + 5648) == value_1 &&
                                *(uint64 *)(peds_long_3ed098 + value_8 + 5656) == value_2 &&
                                *(uint32 *)(peds_long_3ed098 + value_8 + 5672) == *(uint32 *)(peds_long_3ed098 + value_3 + 40)) {
                                break;
                            }
                        }
                        value_8 += 104;
                        if (value_4 == value_8)
                            goto LABEL_4;
                    }
                    value_7 = 0;
                }
            LABEL_4:
                result = (uint32)(value_7 + result);
            }
        }
        value_3 += 104;
        value_4 += 104;
    } while (value_3 != 72192);
    return result;
}

// Each tick maintains override and follow records and applies cloth poses.
void update_bone_overrides_tick(int arg_1) {
    int64 value_1, value_3, i, value_6, object, value_9, value_11, j, value_13, k, value_14, m, value_17, object_2;
    int64 value_20, value_21, value_22, value_23, value_24, value_25, value_27, value_28, value_29, value_31, value_35, value_36, value_37,
        n;
    int64 value_38, ii, value_39, value_40, value_41, jj, value_42, object_3, value_46, value_47, value_48, value_49, value_50, value_51;
    int64 object_4, value_53;
    int value_2, value_4, value_5, value_7, value_8, value_10, value_12, value_16, value_26, value_30, value_44;
    uint64 value_15, value_19, value_45;
    uint32 value_18, value_32, value_33, value_34;
    bool apply_pose_to_cloth_2, value_43;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint64 *pointer_4;
    uint8 buffer_1[51];
    int64 (*value_52)(int64, int64, int64, int64);

    // Never set in the original either: leftovers of the registers.
    value_20 = 0;
    peds_int_3ed0a4 = arg_1;
    if (!peds_int_3ed094 && !peds_byte_3ed0a0 && !peds_int_3ed0a8 && peds_byte_3ed0ac != 1)
        return;
    value_1 = peds_long_3ed098;
    value_2 = arg_1;
    value_3 = peds_long_3ed098;
    value_4 = 0;
    for (i = 0; i != 5632; i += 88) {
        value_5 = AT(uint32, value_3, 24);
        if (!value_5)
            goto LABEL_4;
        if (value_2 - value_5 < 0) {
            if (peds_block_3ed000 && (object = resolve_object_of_type((uint128 *)(value_3 + 8), DWORD2(peds_block_3ed030))) != 0)
                value_6 = peds_block_3ed000(object);
            else
                value_6 = 0;
            if ((uint64)(value_6 - 0x10000) >= 0x7FFFFFFF0000LL)
                value_6 = 0;
            if (value_6 != AT(uint64, value_1, i)) {
            LABEL_16:
                if (atomic_exchange((volatile int32 *)(value_3 + 28), 1)) {
                    value_7 = 0;
                    while (1) {
                        mm_pause();
                        if (!atomic_exchange((volatile int32 *)(value_3 + 28), 1)) {
                            if ((uint32)-value_7 <= 0x30D3E)
                                goto LABEL_32;
                            goto LABEL_33;
                        }
                        mm_pause();
                        if (!atomic_exchange((volatile int32 *)(value_3 + 28), 1)) {
                            value_8 = 1;
                            goto LABEL_31;
                        }
                        mm_pause();
                        if (!atomic_exchange((volatile int32 *)(value_3 + 28), 1)) {
                            value_8 = 2;
                            goto LABEL_31;
                        }
                        mm_pause();
                        if (!atomic_exchange((volatile int32 *)(value_3 + 28), 1))
                            break;
                        mm_pause();
                        if (value_7 == -199995)
                            goto LABEL_33;
                        value_7 -= 5;
                        if (!atomic_exchange((volatile int32 *)(value_3 + 28), 1)) {
                            if ((uint32)~value_7 <= 0x30D3E)
                                goto LABEL_32;
                            goto LABEL_33;
                        }
                    }
                    value_8 = 3;
                LABEL_31:
                    if ((uint32)(value_8 - value_7) > 0x30D3E)
                        goto LABEL_33;
                }
            LABEL_32:
                AT(uint32, value_3, 68) = 0;
                AT(uint128, value_3, 32) = 0;
                AT(uint8, value_3, 72) = 0;
                AT(uint8, value_3, 64) = 0;
                AT(uint64, value_1, i) = value_6;
                AT(uint32, value_3, 28) = 0;
            }
        } else {
            value_6 = 0;
            if (AT(uint64, value_1, i))
                goto LABEL_16;
        }
    LABEL_33:
        value_2 = peds_int_3ed0a4;
        if (peds_int_3ed0a4 - AT(uint32, value_3, 24) >= 0)
            AT(uint32, value_3, 24) = 0;
        value_4 -= (AT(uint64, value_1, i) == 0) - 1;
    LABEL_4:
        value_3 = value_1 + i + 88;
    }
    LOW32(peds_long_3ed0b0) = value_4;
    peds_int_3ed0a8 = value_4;
    value_9 = peds_long_3ed098;
    value_10 = peds_int_3ed094;
    value_11 = peds_long_3ed098 + 5632;
    for (j = 0; j != 66560; j += 104) {
        if (AT(uint8, value_11, j)) {
            value_12 = *(uint32 *)(value_11 + j + 48);
            if (value_12) {
                if (arg_1 - value_12 >= 0) {
                    value_13 = j + value_11;
                    AT(uint128, value_13, 80) = 0;
                    AT(uint128, value_13, 64) = 0;
                    AT(uint128, value_13, 48) = 0;
                    AT(uint128, value_13, 32) = 0;
                    AT(uint128, value_13, 16) = 0;
                    *(uint128 *)value_13 = 0;
                    AT(uint64, value_13, 96) = 0;
                    peds_int_3ed094 = --value_10;
                    peds_byte_3ed0a0 = 1;
                }
            }
        }
    }
    if (value_10) {
        for (k = 5632; k != 72192; k += 104) {
            if (*(uint8 *)value_11) {
                for (m = peds_long_3ed098 + 5632; m != value_11; m += 104) {
                    if (*(uint8 *)m && AT(uint64, m, 16) == AT(uint64, value_11, 16) && AT(uint64, m, 24) == AT(uint64, value_11, 24)) {
                        value_17 = AT(uint64, m, 32);
                        if (value_17 == AT(uint64, value_11, 32))
                            goto LABEL_47;
                        goto LABEL_64;
                    }
                }
                if (peds_block_3ed000 && (object_2 = resolve_object_of_type((uint128 *)(value_11 + 16), DWORD2(peds_block_3ed030))) != 0)
                    value_17 = peds_block_3ed000(object_2);
                else
                    value_17 = 0;
                if ((uint64)(value_17 - 0x10000) >= 0x7FFFFFFF0000LL)
                    value_17 = 0;
                if (value_17 == AT(uint64, value_11, 32))
                    goto LABEL_47;
            LABEL_64:
                peds_byte_3ed0a0 = 1;
                AT(uint64, value_11, 32) = value_17;
                if (value_17 && AT(uint8, value_11, 1)) {
                    value_18 = AT(uint32, value_11, 44);
                    value_52 = (int64 (*)(int64, int64, int64, int64)) * (&peds_block_3ed000 + 1);
                    value_19 = ((int64 (*)(int64, uint64, double)) * (&peds_block_3ed000 + 1))(value_17, value_18, 0.0);
                    if ((value_19 & 1) != 0)
                        goto LABEL_43;
                    value_21 = 648;
                    pointer_1 = &peds_data_1bc810;
                    while (1) {
                        if (*(pointer_1 - 4) == value_18) {
                            pointer_1 -= 4;
                            goto LABEL_75;
                        }
                        if (*(pointer_1 - 2) == value_18)
                            break;
                        if (*pointer_1 == value_18)
                            goto LABEL_75;
                        pointer_1 += 6;
                        value_21 -= 24;
                        if (!value_21) {
                            value_16 = -1;
                            goto LABEL_46;
                        }
                    }
                    pointer_1 -= 2;
                LABEL_75:
                    value_22 = (uint32)pointer_1[1];
                    value_16 = -1;
                    if ((uint32)value_22) {
                        value_19 = value_52(value_17, value_22, value_20, value_21);
                        if ((value_19 & 1) != 0) {
                        LABEL_43:
                            value_14 = value_17;
                            value_15 = HIGH32(value_19);
                            if ((uint32)count_skeleton_bones(value_14) <= HIGH32(value_19))
                                LOW32(value_15) = -1;
                            value_16 = value_15;
                        }
                    }
                LABEL_46:
                    AT(uint32, value_11, 40) = value_16;
                }
            }
        LABEL_47:
            value_11 = value_9 + k + 104;
        }
    }
    if (peds_byte_3ed0a0) {
        value_23 = 1LL - (uint32)peds_int_3ed0c4;
        value_24 = peds_long_3ed098;
        value_25 = 36872 * value_23;
        value_26 = *(uint32 *)((char *)0x11A00LL + 36872 * value_23 + peds_long_3ed098);
        if (!value_26) {
            pointer_2 = (uint32 *)(value_25 + peds_long_3ed098 + 72196);
            *pointer_2 = 0;
            value_27 = peds_long_3ed098;
            value_28 = peds_long_3ed098 + 5632;
            value_29 = 5632;
            value_30 = 0;
            value_31 = value_25 + value_24;
            value_32 = 0;
            value_33 = 0;
            value_34 = 0;
            do {
                if (*(uint8 *)value_28) {
                    value_35 = AT(uint64, value_28, 32);
                    if (value_35) {
                        if (value_33) {
                            value_36 = 0;
                            while (*(uint64 *)&pointer_2[value_36 + 1] != value_35) {
                                value_36 += 4;
                                if (4LL * value_33 == value_36)
                                    goto LABEL_89;
                            }
                        } else {
                        LABEL_89:
                            value_33 = 64;
                            if (value_32 == 64) {
                                value_32 = 64;
                            } else {
                                value_37 = 16LL * value_32;
                                *(uint64 *)(value_37 + value_31 + 72200) = value_35;
                                *(uint32 *)((char *)0x11A10LL + value_37 + value_31) = value_34;
                                *(uint32 *)((char *)0x11A14LL + value_37 + value_31) = 0;
                                for (n = 5684; n != 72244; n += 104) {
                                    if (*(uint8 *)(value_27 + n - 52) && *(uint64 *)(value_27 + n - 20) == AT(uint64, value_28, 32) &&
                                        *(uint64 *)(value_27 + n - 44)) {
                                        *(uint128 *)&buffer_1[35] = *(uint128 *)(value_27 + n + 32);
                                        *(uint128 *)&buffer_1[19] = *(uint128 *)(value_27 + n + 16);
                                        *(uint128 *)&buffer_1[3] = AT(uint128, value_27, n);
                                        value_38 = value_34++;
                                        value_38 *= 56;
                                        *(uint32 *)((char *)0x11E08LL + value_38 + value_31) = *(uint32 *)(value_27 + n - 12);
                                        *(uint8 *)(value_38 + value_31 + 73228) = 1;
                                        *(uint128 *)(value_38 + value_31 + 73229) = *(uint128 *)buffer_1;
                                        *(uint128 *)(value_38 + value_31 + 73245) = *(uint128 *)&buffer_1[16];
                                        *(uint128 *)(value_38 + value_31 + 73261) = *(uint128 *)&buffer_1[32];
                                        *(uint32 *)(value_38 + value_31 + 73276) = *(uint32 *)&buffer_1[47];
                                    }
                                }
                                for (ii = 5684; ii != 72244; ii += 104) {
                                    if (*(uint8 *)(value_27 + ii - 52) && *(uint64 *)(value_27 + ii - 20) == AT(uint64, value_28, 32) &&
                                        !*(uint64 *)(value_27 + ii - 44)) {
                                        *(uint128 *)&buffer_1[35] = *(uint128 *)(value_27 + ii + 32);
                                        *(uint128 *)&buffer_1[19] = *(uint128 *)(value_27 + ii + 16);
                                        *(uint128 *)&buffer_1[3] = AT(uint128, value_27, ii);
                                        value_39 = value_34++;
                                        value_39 *= 56;
                                        *(uint32 *)((char *)0x11E08LL + value_39 + value_31) = *(uint32 *)(value_27 + ii - 12);
                                        *(uint8 *)(value_39 + value_31 + 73228) = 0;
                                        *(uint128 *)(value_39 + value_31 + 73229) = *(uint128 *)buffer_1;
                                        *(uint128 *)(value_39 + value_31 + 73245) = *(uint128 *)&buffer_1[16];
                                        *(uint128 *)(value_39 + value_31 + 73261) = *(uint128 *)&buffer_1[32];
                                        *(uint32 *)(value_39 + value_31 + 73276) = *(uint32 *)&buffer_1[47];
                                    }
                                }
                                *(uint32 *)(value_37 + value_31 + 72212) = value_34 - *(uint32 *)(value_37 + value_31 + 72208);
                                *pointer_2 = ++value_30;
                                value_32 = value_30;
                                value_33 = value_30;
                            }
                        }
                    }
                }
                value_28 = value_27 + value_29 + 104;
                value_29 += 104;
            } while (value_29 != 72192);
            atomic_exchange(&peds_int_3ed0c4, value_23);
            peds_int_3ed0c0 = value_30;
            value_26 = 0;
        }
        peds_byte_3ed0a0 = value_26 != 0;
    }
    if (are_cloth_pose_functions_set() && (peds_byte_3ed088 || peds_int_3ed0a8 || peds_byte_3ed0ac == 1)) {
        init_cloth_pose_table();
        value_40 = peds_long_3ed098;
        value_53 = (uint32)peds_int_3ed0c4;
        peds_byte_3ed0ac = 0;
        value_41 = peds_long_3ed098 + 8;
        for (jj = 0; jj != 5632; jj += 88) {
            value_42 = AT(uint64, value_40, jj);
            if (value_42) {
                value_43 = !*(uint8 *)(value_40 + jj + 72) && (value_44 = *(uint32 *)(value_40 + jj + 68)) != 0 &&
                           (uint32)(peds_int_3ed0a4 - value_44) >= 0x1C2;
                object_3 = resolve_object_of_type((uint128 *)(value_41 + jj), DWORD2(peds_block_3ed030));
                if (object_3) {
                    peds_byte_3ed0ac = 1;
                    apply_pose_to_cloth_2 = (uint32)apply_pose_to_cloth(object_3, value_42, value_43) == 2;
                } else {
                    apply_pose_to_cloth_2 = 0;
                }
                *(uint8 *)(value_40 + jj + 72) |= apply_pose_to_cloth_2;
            }
        }
        if (peds_byte_3ed088) {
            pointer_3 = (uint32 *)(value_40 + 36872 * value_53 + 72196);
            value_45 = 0;
            value_46 = 36872 * value_53 + value_40;
            do {
                if (value_45 >= *pointer_3)
                    break;
                value_47 = *(uint64 *)(16 * value_45 + value_46 + 72200);
                if (peds_int_3ed0a8) {
                    value_48 = 0;
                    while (AT(uint64, peds_long_3ed098, value_48) != value_47 &&
                           *(uint64 *)(peds_long_3ed098 + value_48 + 88) != value_47 &&
                           *(uint64 *)(peds_long_3ed098 + value_48 + 176) != value_47 &&
                           *(uint64 *)(peds_long_3ed098 + value_48 + 264) != value_47) {
                        value_48 += 352;
                        if (value_48 == 5632)
                            goto LABEL_136;
                    }
                } else {
                LABEL_136:
                    pointer_4 = (uint64 *)(value_46 + 16 * value_45 + 72200);
                    value_49 = peds_long_3ed098 + 5632;
                    value_50 = 66560;
                    while (1) {
                        if (*(uint8 *)value_49) {
                            value_51 = AT(uint64, value_49, 32);
                            if (value_51 == *pointer_4)
                                break;
                        }
                        if (AT(uint8, value_49, 104)) {
                            value_51 = AT(uint64, value_49, 136);
                            if (value_51 == *pointer_4) {
                                value_49 += 104;
                                break;
                            }
                        }
                        value_49 += 208;
                        value_50 -= 208;
                        if (!value_50)
                            goto LABEL_127;
                    }
                    object_4 = resolve_object_of_type((uint128 *)(value_49 + 16), DWORD2(peds_block_3ed030));
                    if (object_4) {
                        peds_byte_3ed0ac = 1;
                        apply_pose_to_cloth(object_4, value_51, 0);
                    }
                }
            LABEL_127:
                ++value_45;
            } while (peds_byte_3ed088);
        }
        age_pose_tree_records();
    }
}

// Resolves a ped handle to its underlying object pointer if valid.
int64 get_ped_skeleton_object(int64 arg_1) {
    int64 object, value_1, value_2;

    if (peds_block_3ed000) {
        object = resolve_object_of_type((uint128 *)arg_1, DWORD2(peds_block_3ed030));
        if (object)
            value_1 = peds_block_3ed000(object);
        else
            value_1 = 0;
    } else {
        value_1 = 0;
    }
    value_2 = 0;
    if ((uint64)(value_1 - 0x10000) >> 16 < 0x7FFFFFFF)
        return value_1;
    return value_2;
}

// Registers a ped so its pose is reported for a limited time.
char follow_ped_pose(int64 *pointer_1, int arg_1) {
    int64 object, value_1, value_2, value_3, value_4, i, value_5, value_7;
    int value_6, value_8, value_10, value_11;
    uint32 value_9;

    if (!peds_block_3ed000)
        return 0;
    object = resolve_object_of_type(pointer_1, DWORD2(peds_block_3ed030));
    if (object) {
        value_1 = peds_block_3ed000(object);
        if ((uint64)(value_1 - 0x800000000000LL) >= 0xFFFF800000010000LL) {
            if (install_bone_override_hooks()) {
                value_2 = *pointer_1;
                value_3 = pointer_1[1];
                value_4 = 0;
                for (i = 0; i != 5632; i += 88) {
                    value_5 = value_4;
                    value_6 = *(uint32 *)(peds_long_3ed098 + i + 24);
                    if (value_6 && *(uint64 *)(peds_long_3ed098 + i + 8) == value_2 && *(uint64 *)(peds_long_3ed098 + i + 16) == value_3) {
                        if (arg_1)
                            *(uint32 *)(peds_long_3ed098 + i + 24) = arg_1 + (peds_int_3ed0a4 + arg_1 == 0) + peds_int_3ed0a4;
                        else
                            *(uint32 *)(peds_long_3ed098 + i + 24) = 0;
                        return 1;
                    }
                    value_4 = peds_long_3ed098 + i;
                    if (value_5)
                        value_4 = value_5;
                    if (value_6)
                        value_4 = value_5;
                }
                if (value_4) {
                    if (AT(uint64, value_4, 80) || (value_7 = peds_block_3ed040(109568), (AT(uint64, value_4, 80) = value_7) != 0)) {
                        if (!atomic_exchange((volatile int32 *)(value_4 + 28), 1))
                            goto LABEL_36;
                        value_8 = 0;
                        while (1) {
                            mm_pause();
                            if (!atomic_exchange((volatile int32 *)(value_4 + 28), 1)) {
                                value_9 = -value_8;
                                goto LABEL_35;
                            }
                            mm_pause();
                            if (!atomic_exchange((volatile int32 *)(value_4 + 28), 1)) {
                                value_10 = 1;
                                goto LABEL_34;
                            }
                            mm_pause();
                            if (!atomic_exchange((volatile int32 *)(value_4 + 28), 1)) {
                                value_10 = 2;
                                goto LABEL_34;
                            }
                            mm_pause();
                            if (!atomic_exchange((volatile int32 *)(value_4 + 28), 1))
                                break;
                            mm_pause();
                            if (value_8 == -199995)
                                return 0;
                            value_8 -= 5;
                            if (!atomic_exchange((volatile int32 *)(value_4 + 28), 1)) {
                                value_9 = ~value_8;
                                goto LABEL_35;
                            }
                        }
                        value_10 = 3;
                    LABEL_34:
                        value_9 = value_10 - value_8;
                    LABEL_35:
                        if (value_9 <= 0x30D3E) {
                        LABEL_36:
                            AT(uint128, value_4, 8) = *(uint128 *)pointer_1;
                            if (arg_1)
                                value_11 = arg_1 + (peds_int_3ed0a4 + arg_1 == 0) + peds_int_3ed0a4;
                            else
                                value_11 = 0;
                            AT(uint32, value_4, 24) = value_11;
                            AT(uint128, value_4, 32) = 0;
                            AT(uint8, value_4, 64) = 0;
                            AT(uint128, value_4, 48) = 0;
                            AT(uint32, value_4, 68) = 0;
                            AT(uint8, value_4, 72) = 0;
                            *(uint64 *)value_4 = value_1;
                            AT(uint32, value_4, 28) = 0;
                            atomic_increment(&peds_int_3ed0a8);
                            return 1;
                        }
                    }
                }
            }
        }
    }
    return 0;
}

// Calls a callback with the captured pose of each followed ped.
int64 report_followed_ped_poses(int64 (*pointer_1)(int64 *, int64)) {
    int64 value_1, value_2, value_3, value_6, value_8, value_9, value_13, value_14, value_15, value_16, value_17, value_18, value_20,
        value_24;
    int64 value_25, value_26, value_29, value_30, value_31, value_33, value_35, value_36, value_37, value_39, value_40, value_42, value_43,
        value_44;
    int64 value_45, value_46, value_47, value_48, value_49;
    int value_4, value_7, value_11, value_12, value_22, value_23, value_32, value_34;
    char value_5, value_50;
    int32 value_21;
    int16 value_27;
    bool value_28;
    volatile int32 *value_10;
    volatile int32 *value_19;
    uint8 *pointer_2;
    uint16 *pointer_3;
    uint128 *pointer_4;
    uint128 *pointer_5;
    uint32 *pointer_6;
    uint128 *pointer_7;
    int64 (*value_38)(int64 *, int64);
    uint16 *pointer_8;
    volatile int32 *value_41;
    uint8 *pointer_9;

    value_38 = pointer_1;
    value_1 = peds_long_3ed098 + 397888;
    value_2 = peds_long_3ed098 + 348736;
    value_3 = peds_long_3ed098 + 447040;
    if (!peds_long_3ed098)
        value_1 = 0;
    value_46 = value_1;
    if (!peds_long_3ed098)
        value_2 = 0;
    value_47 = value_2;
    if (!peds_long_3ed098)
        value_3 = 0;
    if (peds_int_3ed0a8) {
        value_4 = peds_int_1fa1a0 - 2;
        pointer_8 = (uint16 *)(value_3 + 4);
        value_5 = 1;
        value_49 = 0;
        value_6 = 0;
        value_39 = value_3;
        value_42 = (uint32)(peds_int_1fa1a0 - 2);
        while (1) {
            value_7 = 0;
            if ((uint32)value_6)
                value_7 = (value_4 + (int)value_6) % 63 + 1;
            value_8 = peds_long_3ed098;
            value_9 = 88LL * value_7;
            if (!AT(uint64, peds_long_3ed098, value_9) ||
                *(uint32 *)(peds_long_3ed098 + value_9 + 36) == *(uint32 *)(peds_long_3ed098 + value_9 + 40))
                goto LABEL_72;
            value_10 = (volatile int32 *)(peds_long_3ed098 + value_9 + 28);
            if (atomic_exchange(value_10, 1)) {
                value_11 = 0;
                while (1) {
                    mm_pause();
                    if (!atomic_exchange(value_10, 1)) {
                        if ((uint32)-value_11 <= 0x30D3E)
                            goto LABEL_29;
                        goto LABEL_72;
                    }
                    mm_pause();
                    if (!atomic_exchange(value_10, 1)) {
                        value_12 = 1;
                        goto LABEL_28;
                    }
                    mm_pause();
                    if (!atomic_exchange(value_10, 1)) {
                        value_12 = 2;
                        goto LABEL_28;
                    }
                    mm_pause();
                    if (!atomic_exchange(value_10, 1))
                        break;
                    mm_pause();
                    if (value_11 == -199995)
                        goto LABEL_72;
                    value_11 -= 5;
                    if (!atomic_exchange(value_10, 1)) {
                        if ((uint32)~value_11 <= 0x30D3E)
                            goto LABEL_29;
                        goto LABEL_72;
                    }
                }
                value_12 = 3;
            LABEL_28:
                if ((uint32)(value_12 - value_11) > 0x30D3E)
                    goto LABEL_72;
            }
        LABEL_29:
            value_41 = (volatile int32 *)(value_8 + value_9 + 28);
            value_40 = value_6;
            value_13 = *(uint32 *)(value_8 + value_9 + 32);
            pointer_9 = (uint8 *)(value_8 + value_9);
            value_43 = *(uint64 *)(value_8 + 88LL * value_7);
            *(uint32 *)(value_8 + value_9 + 40) = *(uint32 *)(value_8 + value_9 + 36);
            if (value_7)
                peds_int_1fa1a0 = value_7 % 63 + 1;
            value_44 = value_8;
            value_45 = 88LL * value_7;
            value_14 = *(uint64 *)(value_8 + value_9 + 80);
            memcpy_import();
            value_15 = value_47;
            value_16 = value_13;
            memcpy_import();
            value_48 = value_14;
            value_17 = value_14 + 98304;
            value_18 = value_39;
            memcpy_import();
            value_19 = value_41;
            *value_41 = 0;
            value_20 = value_43;
            value_33 = value_43;
            value_34 = value_16;
            value_35 = value_15;
            value_36 = value_18;
            value_5 = value_38(&value_33, value_17);
            value_21 = atomic_exchange(value_19, 1);
            value_4 = value_42;
            LOW32(value_6) = value_40;
            if (value_21) {
                value_22 = 0;
                while (1) {
                    mm_pause();
                    if (!atomic_exchange(value_19, 1)) {
                        if ((uint32)-value_22 <= 0x30D3E)
                            goto LABEL_47;
                        goto LABEL_72;
                    }
                    mm_pause();
                    if (!atomic_exchange(value_19, 1)) {
                        value_23 = 1;
                        goto LABEL_46;
                    }
                    mm_pause();
                    if (!atomic_exchange(value_19, 1)) {
                        value_23 = 2;
                        goto LABEL_46;
                    }
                    mm_pause();
                    if (!atomic_exchange(value_19, 1))
                        break;
                    mm_pause();
                    if (value_22 == -199995)
                        goto LABEL_72;
                    value_22 -= 5;
                    if (!atomic_exchange(value_19, 1)) {
                        if ((uint32)~value_22 <= 0x30D3E)
                            goto LABEL_47;
                        goto LABEL_72;
                    }
                }
                value_23 = 3;
            LABEL_46:
                if ((uint32)(value_23 - value_22) > 0x30D3E)
                    goto LABEL_72;
            }
        LABEL_47:
            if (*(uint64 *)pointer_9 == value_20) {
                value_24 = value_44;
                value_25 = value_45;
                if (*(uint32 *)(value_44 + value_45 + 32) != (uint32)value_16)
                    goto LABEL_64;
                *(uint8 *)(value_44 + value_45 + 64) = 0;
                value_49 = (uint32)(value_49 + 1);
                if (!(uint32)value_16)
                    goto LABEL_64;
                value_50 = value_5;
                pointer_9 = (uint8 *)(value_24 + value_25 + 64);
                pointer_2 = (uint8 *)(value_48 + 108544);
                value_37 = 3 * value_16;
                pointer_3 = pointer_8;
                value_26 = 0;
                do {
                    value_27 = *(pointer_3 - 1);
                    LOW16(value_43) = *pointer_3;
                    value_28 = (int16) * (pointer_3 - 2) < 0;
                    *pointer_2 = 0;
                    if (!value_28) {
                        value_29 = 16LL * (uint32)value_26;
                        pointer_7 = (uint128 *)(value_47 + value_29);
                        if ((uint32)memcmp()) {
                            *(uint128 *)(value_48 + value_29 + 49152) = *pointer_7;
                            *pointer_2 |= 1u;
                            *pointer_9 = 1;
                        }
                    }
                    if (value_27 >= 0) {
                        value_30 = 16LL * (uint32)(value_26 + 1);
                        pointer_4 = (uint128 *)(value_47 + value_30);
                        if ((uint32)memcmp()) {
                            *(uint128 *)(value_48 + value_30 + 49152) = *pointer_4;
                            *pointer_2 |= 2u;
                            *pointer_9 = 1;
                        }
                    }
                    if ((value_43 & 0x8000u) == 0LL) {
                        value_31 = 16LL * (uint32)(value_26 + 2);
                        pointer_5 = (uint128 *)(value_47 + value_31);
                        if ((uint32)memcmp()) {
                            *(uint128 *)(value_48 + value_31 + 49152) = *pointer_5;
                            *pointer_2 |= 4u;
                            *pointer_9 = 1;
                        }
                    }
                    value_26 += 3;
                    pointer_3 += 5;
                    ++pointer_2;
                } while (value_37 != value_26);
                value_4 = value_42;
                LOW32(value_6) = value_40;
                value_5 = value_50;
                value_24 = value_44;
                value_19 = value_41;
            } else {
                value_24 = value_44;
            }
            value_25 = value_45;
        LABEL_64:
            pointer_6 = (uint32 *)(value_24 + value_25 + 68);
            if (*(uint8 *)(value_24 + value_25 + 64)) {
                if (!*pointer_6)
                    *pointer_6 = (peds_int_3ed0a4 == 0) + peds_int_3ed0a4;
                value_32 = *(uint32 *)(value_24 + value_25 + 24);
                if (value_32 && (uint32)(value_32 - peds_int_3ed0a4) <= 0x3E7)
                    *(uint32 *)(value_24 + value_25 + 24) = (peds_int_3ed0a4 == -1000) + peds_int_3ed0a4 + 1000;
            } else {
                *pointer_6 = 0;
                *(uint8 *)(value_24 + value_25 + 72) = 0;
            }
            *value_19 = 0;
        LABEL_72:
            if (peds_int_3ed0a8) {
                if ((uint32)value_6 <= 0x3E) {
                    value_6 = (uint32)(value_6 + 1);
                    if ((value_5 & 1) != 0)
                        continue;
                }
            }
            return value_49;
        }
    }
    return 0;
}

// Probably: returns one stored pose system value.
int64 get_pose_report_value(void) {
    return peds_long_3ed0b0;
}

// Fills a structure with counters and per-ped figures of the pose system.
int64 get_pose_statistics(int64 arg_1) {
    int64 value_1, value_8, value_9;
    int value_2, value_4, value_6;
    uint32 value_3, value_5;
    uint64 value_7, value_10, value_11;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15;
    float fmaxf_2, amount_1, amount_2, amount_3, amount_4;

    AT(uint128, arg_1, 112) = 0;
    AT(uint128, arg_1, 96) = 0;
    AT(uint128, arg_1, 80) = 0;
    AT(uint128, arg_1, 64) = 0;
    AT(uint128, arg_1, 48) = 0;
    AT(uint128, arg_1, 32) = 0;
    AT(uint128, arg_1, 16) = 0;
    *(uint128 *)arg_1 = 0;
    AT(uint32, arg_1, 128) = 0;
    if (peds_int_3ed0a8) {
        value_1 = peds_long_3ed098;
        if (*(uint64 *)peds_long_3ed098) {
            if (!atomic_exchange((volatile int32 *)(peds_long_3ed098 + 28), 1))
                goto LABEL_18;
            value_2 = 0;
            while (1) {
                mm_pause();
                if (!atomic_exchange((volatile int32 *)(value_1 + 28), 1)) {
                    value_3 = -value_2;
                    goto LABEL_17;
                }
                mm_pause();
                if (!atomic_exchange((volatile int32 *)(value_1 + 28), 1)) {
                    value_4 = 1;
                    goto LABEL_16;
                }
                mm_pause();
                if (!atomic_exchange((volatile int32 *)(value_1 + 28), 1)) {
                    value_4 = 2;
                    goto LABEL_16;
                }
                mm_pause();
                if (!atomic_exchange((volatile int32 *)(value_1 + 28), 1))
                    break;
                mm_pause();
                if (value_2 == -199995)
                    return arg_1;
                value_2 -= 5;
                if (!atomic_exchange((volatile int32 *)(value_1 + 28), 1)) {
                    value_3 = ~value_2;
                    goto LABEL_17;
                }
            }
            value_4 = 3;
        LABEL_16:
            value_3 = value_4 - value_2;
        LABEL_17:
            if (value_3 <= 0x30D3E) {
            LABEL_18:
                AT(uint32, arg_1, 8) = list_ped_pose_trees(*(uint64 *)value_1, arg_1 + 12, 6u);
                memcpy_import();
                memcpy_import();
                memcpy_import();
                if (AT(uint8, value_1, 64)) {
                    value_5 = 1;
                    value_6 = 0;
                    value_7 = 0;
                    do {
                        if (value_7 >= AT(uint32, value_1, 32))
                            break;
                        if ((*((uint8 *)0x1A800LL + AT(uint64, value_1, 80) + value_7) & 2) != 0) {
                            memcpy_import();
                            if ((value_10 & 0x8000u) == 0LL) {
                                ++*(uint32 *)arg_1;
                                memcpy_import();
                                amount_1 = mm_shuffle_ps((Vec128)value_11, (Vec128)value_11, 85).m128_f32[0];
                                vector_2 = mm_mul_ps((Vec128)value_10, (Vec128)value_10);
                                amount_2 =
                                    (float)(amount_1 * amount_1) + (float)((float)(*(float *)&value_11 * *(float *)&value_11) +
                                                                           (float)((float)(*(float *)&value_10 * *(float *)&value_10) +
                                                                                   mm_shuffle_ps(vector_2, vector_2, 85).m128_f32[0]));
                                vector_3 = AS(Vec128, 0);
                                vector_4 = AS(Vec128, 0);
                                vector_5 = (Vec128)block_16c170;
                                if (amount_2 > 0.0) {
                                    vector_6 = (Vec128) * ((uint32 *)&peds_data_16d2a8 + (amount_1 < 0.0));
                                    vector_6.m128_f32[0] = vector_6.m128_f32[0] / fsqrt(amount_2);
                                    vector_7 = mm_shuffle_ps(vector_6, vector_6, 0);
                                    vector_8 = mm_add_ps(mm_mul_ps((Vec128)value_10, vector_7), mm_mul_ps((Vec128)value_10, (Vec128)0LL));
                                    vector_5 = mm_add_ps(mm_mul_ps(vector_7, (Vec128)value_11), mm_mul_ps((Vec128)value_11, (Vec128)0LL));
                                    vector_4 = vector_8;
                                }
                                value_8 = AT(uint64, value_1, 80);
                                value_9 = 16LL * value_5;
                                vector_9 = (Vec128) * (uint64 *)(value_8 + value_9 + 49152);
                                vector_10 = (Vec128) * (uint64 *)(value_8 + value_9 + 49160);
                                vector_11 = mm_mul_ps(vector_9, vector_9);
                                amount_3 = mm_shuffle_ps(vector_10, vector_10, 85).m128_f32[0];
                                amount_4 =
                                    (float)(amount_3 * amount_3) +
                                    (float)((float)(AS_FLOAT(*(uint64 *)(value_8 + value_9 + 49160)) * vector_10.m128_f32[0]) +
                                            (float)((float)(AS_FLOAT(*(uint64 *)(value_8 + value_9 + 49152)) * vector_9.m128_f32[0]) +
                                                    mm_shuffle_ps(vector_11, vector_11, 85).m128_f32[0]));
                                vector_12 = (Vec128)block_16c170;
                                if (amount_4 > 0.0) {
                                    vector_13 = (Vec128) * ((uint32 *)&peds_data_16d2a8 + (amount_3 < 0.0));
                                    vector_13.m128_f32[0] = vector_13.m128_f32[0] / fsqrt(amount_4);
                                    vector_14 = mm_shuffle_ps(vector_13, vector_13, 0);
                                    vector_15 = mm_add_ps(mm_mul_ps(vector_9, vector_14), mm_mul_ps(vector_9, (Vec128)0LL));
                                    vector_12 = mm_add_ps(mm_mul_ps(vector_14, vector_10), mm_mul_ps(vector_10, (Vec128)0LL));
                                    vector_3 = vector_15;
                                }
                                vector_1 = mm_mul_ps(vector_4, vector_3);
                                fmaxf_2 = (float)(mm_shuffle_ps(vector_12, vector_12, 85).m128_f32[0] *
                                                  mm_shuffle_ps(vector_5, vector_5, 85).m128_f32[0]) +
                                          (float)((float)(vector_5.m128_f32[0] * vector_12.m128_f32[0]) +
                                                  (float)((float)(vector_4.m128_f32[0] * vector_3.m128_f32[0]) +
                                                          mm_shuffle_ps(vector_1, vector_1, 85).m128_f32[0]));
                                AT(uint32, arg_1, 4) += AS(uint32, fmaxf(AS(vec_f4, AS_FLOAT(LOW32(fmaxf_2) ^ block_16c1e0)),
                                                                         AS(vec_f4, fmaxf_2)) > *(float *)&peds_int_16c798);
                            }
                        }
                        ++value_7;
                        value_5 += 3;
                        value_6 += 2;
                    } while (AT(uint8, value_1, 64));
                }
                AT(uint32, value_1, 28) = 0;
            }
        }
    }
    return arg_1;
}

// Probably: returns one pose system counter.
int64 get_pose_counter(void) {
    return (uint32)peds_int_3ed0bc;
}

// Clears all pose and override globals.
int64 reset_bone_override_state(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 result;
    int128 buffer_1[4];

    if (peds_long_3ed098)
        memset();
    peds_data_3ed080 = 0;
    peds_block_3ed070 = 0;
    peds_block_3ed060 = 0;
    peds_block_3ed050 = 0;
    peds_block_3ed040 = 0;
    peds_block_3ed030 = 0;
    peds_block_3ed020 = 0;
    peds_block_3ed010 = 0;
    peds_block_3ed000 = 0;
    peds_int_3ed0a8 = 0;
    peds_int_3ed0bc = 0;
    peds_int_3ed0a4 = 0;
    peds_int_3ed094 = 0;
    peds_int_3ed0c0 = 0;
    peds_int_3ed0c4 = 0;
    peds_byte_3ed0ac = 0;
    peds_byte_3ed090 = 0;
    peds_byte_3ed0a0 = 0;
    peds_long_3ed0b0 = 0;
    peds_int_3ed0b8 = 0;
    ((int64 (*)())memset)(buffer_1, 0, sizeof(buffer_1));
    set_cloth_pose_functions(buffer_1, 0);
    peds_long_3ed0c8 = 0;
    peds_long_3ed0d0 = 0;
    peds_long_3ed0d8 = 0;
    return result;
}

// Copies a skeleton's bone matrices into a buffer and applies the overrides.
uint32 *build_overridden_pose(int64 arg_1, int64 arg_2, int64 arg_3, char arg_4) {
    Vec128 vector_1, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13,
        vector_14, vector_15;
    Vec128 vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26,
        vector_27, vector_28, vector_29;
    Vec128 vector_30, vector_31, vector_32, vector_33;
    int value_2, value_11, value_21, value_31, value_33, value_34, value_43, value_48, value_52, value_53, value_54, value_70;
    int64 value_3, value_4, value_6, value_7, value_8, value_9, value_12, value_16, skeleton_bones, value_18, value_20, value_24, value_28,
        value_29;
    int64 value_30, value_35, value_39, value_40, value_49, value_50, value_51, value_57, value_61, value_62, value_63, value_66, value_67,
        value_68;
    int64 value_69, skeleton_bones_3, value_71, value_73, value_74, value_75;
    uint64 value_10, value_13, value_14, value_15, value_17, value_19, value_23, value_26, value_27, value_38, value_46, value_55, value_56,
        value_58;
    uint64 value_59, value_60, value_64, value_65, value_72;
    int16 value_22, value_41, value_42;
    bool value_25, value_76;
    uint32 skeleton_bones_2, value_32, value_45;
    char value_36, value_44, value_47;
    Vec128 si128, vector_2;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11;
    uint32 *value_1;
    volatile int32 *value_5;
    uint64 *pointer_1;
    uint32 *pointer_2;
    uint64 *pointer_3;
    uint64 *pointer_4;
    volatile int32 *value_37;
    void *pointer_5;
    char *text_1;
    float *pointer_6;
    Vec128 *write_bone_matrix_translation_2;
    double *write_bone_matrix_translation_3;
    float *pointer_7;
    Vec128 *write_bone_matrix_translation_4;
    float *pointer_8;
    Vec128 *write_bone_matrix_translation_5;
    uint64 *buffer_1[2];
    uint32 *pointer_9;
    uint64 *pointer_10;
    uint32 *pointer_11;
    float *i;

    value_1 = 0;
    if (arg_1 && arg_2 && arg_3) {
        while (1) {
            value_2 = peds_int_3ed0c4;
            value_3 = peds_long_3ed098;
            value_4 = 36872LL * (uint32)peds_int_3ed0c4;
            atomic_increment((volatile int32 *)((char *)0x11A00LL + peds_long_3ed098 + value_4));
            value_5 = (volatile int32 *)(value_3 + value_4 + 72192);
            if (peds_int_3ed0c4 == value_2)
                break;
            atomic_decrement(value_5);
        }
        if ((!arg_4 || peds_byte_3ed088) && (value_6 = *(uint32 *)(value_3 + value_4 + 72196), *(uint32 *)(value_3 + value_4 + 72196))) {
            pointer_1 = (uint64 *)(value_3 + value_4 + 72200);
            while (*pointer_1 != arg_1) {
                pointer_1 += 2;
                if (!--value_6) {
                    pointer_1 = 0;
                    break;
                }
            }
            if (arg_4)
                goto LABEL_23;
        } else {
            pointer_1 = 0;
            if (arg_4)
                goto LABEL_23;
        }
        if (peds_int_3ed0a8) {
            value_7 = 264;
            while (1) {
                if (*(uint64 *)(peds_long_3ed098 + value_7 - 264) == arg_1) {
                    value_7 -= 264;
                    goto LABEL_29;
                }
                if (*(uint64 *)(peds_long_3ed098 + value_7 - 176) == arg_1) {
                    value_7 -= 176;
                    goto LABEL_29;
                }
                if (*(uint64 *)(peds_long_3ed098 + value_7 - 88) == arg_1)
                    break;
                if (AT(uint64, peds_long_3ed098, value_7) == arg_1)
                    goto LABEL_29;
                value_7 += 352;
                if (value_7 == 5896)
                    goto LABEL_23;
            }
            value_7 -= 88;
        LABEL_29:
            value_66 = arg_2;
            value_8 = arg_1;
            value_73 = value_3 + value_4 + 72192;
            value_74 = value_7 + peds_long_3ed098;
            value_76 = pointer_1 != 0;
            LOW8(value_7) = 1;
            goto LABEL_30;
        }
    LABEL_23:
        if (!pointer_1) {
            value_1 = 0;
            goto LABEL_138;
        }
        value_66 = arg_2;
        value_8 = arg_1;
        value_74 = 0;
        value_73 = value_3 + value_4 + 72192;
        value_76 = 1;
        value_7 = 0;
    LABEL_30:
        value_67 = value_7;
        value_9 = 213536;
        value_10 = 1;
        value_11 = 200000;
        value_12 = 145936;
        value_1 = 0;
        value_13 = 0;
        while (1) {
            value_14 = value_13;
            value_15 = value_12 - 202800 * (value_13 / 3);
            value_16 = peds_long_3ed098;
            if (!atomic_exchange((volatile int32 *)(peds_long_3ed098 + value_15), 1)) {
                pointer_10 = pointer_1;
                value_72 = value_14 % 3;
                pointer_2 = (uint32 *)(value_16 + value_12 - 202800 * (value_14 / 3));
                goto LABEL_37;
            }
            mm_pause();
            value_16 = peds_long_3ed098;
            if (!atomic_exchange((volatile int32 *)(peds_long_3ed098 + value_9 - 202800 * (value_10 / 3)), 1))
                break;
            mm_pause();
            value_9 += 135200;
            value_10 += 2LL;
            value_13 = value_14 + 2;
            value_12 += 135200;
            value_11 -= 2;
            if (!value_11)
                goto LABEL_50;
        }
        pointer_10 = pointer_1;
        value_72 = value_10 % 3;
        pointer_2 = (uint32 *)(value_16 + value_9 - 202800 * (value_10 / 3));
    LABEL_37:
        skeleton_bones = count_skeleton_bones(value_8);
        if ((uint32)(skeleton_bones - 1) <= 0x3FF) {
            skeleton_bones_3 = skeleton_bones;
            pointer_11 = pointer_2;
            value_75 = arg_3;
            memcpy_import();
            memcpy_import();
            value_68 = value_8;
            value_62 = value_8 + 20;
            memcpy_import();
            value_69 = value_16;
            if (vector_31.m128_i32[0]) {
                value_58 = vector_31.m128_u64[0] + 96LL * vector_31.m128_u32[0] + 48;
                value_63 = value_68 + 24;
                value_17 = 0;
                value_59 = value_16 + 67600 * value_72;
                value_18 = 0;
                do {
                    memcpy_import();
                    memcpy_import();
                    value_19 = vector_31.m128_u64[0];
                    value_56 = vector_31.m128_u64[0] + 108;
                    memcpy_import();
                    if (vector_31.m128_i16[0]) {
                        value_60 = value_17;
                        value_57 = (uint32)value_18;
                        value_20 = (uint32)(3 * value_18);
                        value_21 = 2 * value_18;
                        value_61 = value_18;
                        value_22 = 12 * value_18;
                        value_23 = 0;
                        do {
                            value_71 = value_20;
                            value_24 = (uint32)(value_57 + value_23);
                            value_70 = value_21;
                            memcpy_import();
                            value_25 = vector_31.m128_i16[0] == -1;
                            value_26 = 0;
                            value_55 = value_19;
                            if (vector_31.m128_i16[0] != -1)
                                value_26 = value_19;
                            value_27 = value_59;
                            *(uint64 *)(value_59 + 8 * value_24 + 205344) = value_26;
                            value_28 = 5 * value_24;
                            *(uint16 *)(value_27 + 2 * value_28 + 195104) = value_22;
                            *(uint16 *)(value_27 + 2 * value_28 + 195106) = value_22 + 4;
                            *(uint16 *)(value_27 + 2 * value_28 + 195108) = value_22 + 8;
                            *(uint32 *)(value_27 + 2 * value_28 + 195110) = 0;
                            if (!value_25) {
                                memcpy_import();
                                memcpy_import();
                                memcpy_import();
                                memcpy_import();
                            }
                            ++value_23;
                            memcpy_import();
                            value_19 = value_55 + 80;
                            value_20 = (uint32)(value_71 + 3);
                            value_21 = value_70 + 2;
                            value_22 += 12;
                        } while (value_23 < vector_31.m128_u16[0]);
                        value_18 = (uint32)(value_23 + value_61);
                        value_17 = value_60;
                    }
                    ++value_17;
                    memcpy_import();
                } while (value_17 < vector_31.m128_u32[0]);
            }
            value_29 = value_75;
            value_5 = (volatile int32 *)value_73;
            value_1 = pointer_11;
            skeleton_bones_2 = skeleton_bones_3;
            pointer_3 = pointer_10;
            value_30 = value_74;
            if (!(uint8)value_67)
                goto LABEL_101;
            if (atomic_exchange((volatile int32 *)(value_74 + 28), 1)) {
                value_31 = 0;
                while (1) {
                    mm_pause();
                    if (!atomic_exchange((volatile int32 *)(value_74 + 28), 1)) {
                        value_32 = -value_31;
                        goto LABEL_66;
                    }
                    mm_pause();
                    if (!atomic_exchange((volatile int32 *)(value_74 + 28), 1)) {
                        value_33 = 1;
                        goto LABEL_65;
                    }
                    mm_pause();
                    if (!atomic_exchange((volatile int32 *)(value_74 + 28), 1)) {
                        value_33 = 2;
                        goto LABEL_65;
                    }
                    mm_pause();
                    if (!atomic_exchange((volatile int32 *)(value_74 + 28), 1))
                        break;
                    mm_pause();
                    if (value_31 == -199995)
                        goto LABEL_101;
                    value_31 -= 5;
                    if (!atomic_exchange((volatile int32 *)(value_74 + 28), 1)) {
                        value_32 = ~value_31;
                        goto LABEL_66;
                    }
                }
                value_33 = 3;
            LABEL_65:
                value_32 = value_33 - value_31;
            LABEL_66:
                if (value_32 > 0x30D3E)
                    goto LABEL_101;
            }
            if (*(uint64 *)value_74 != value_68) {
            LABEL_100:
                AT(uint32, value_30, 28) = 0;
            LABEL_101:
                if (value_76) {
                    value_48 = *((uint32 *)pointer_3 + 3);
                    value_49 = 14LL * *((uint32 *)pointer_3 + 2);
                    value_73 = (int64)value_5;
                    pointer_6 = (float *)&value_5[value_49 + 258];
                    pointer_9 = value_1;
                    for (i = pointer_6; value_48; --value_48) {
                        value_50 = *(uint32 *)pointer_6;
                        if ((uint32)value_50 >= skeleton_bones_2 || !*(uint64 *)&pointer_9[2 * value_50 + 14852])
                            goto LABEL_106;
                        value_51 = 5 * value_50;
                        memcpy_import();
                        buffer_1[0] = &pointer_9;
                        buffer_1[1] = &i;
                        write_bone_matrix_translation_2 =
                            write_bone_matrix_translation(buffer_1, 1u, 1, *(uint16 *)(value_29 + 2 * value_51 + 2), &vector_31);
                        if (write_bone_matrix_translation_2) {
                            write_bone_matrix_translation_3 = (double *)write_bone_matrix_translation_2;
                            pointer_7 = i;
                            memcpy_import();
                            value_52 = *((uint8 *)pointer_7 + 9);
                            if (value_52 == 2) {
                                vector_30 = (Vec128) * ((uint32 *)pointer_7 + 3);
                                *(double *)vector_30.m128_u64 =
                                    rotate_bone_matrix(write_bone_matrix_translation_3, &value_64, AS(vec_f4, vector_30.m128_f32[0]));
                                *(Vec128 *)write_bone_matrix_translation_3 = mm_movelh_ps(vector_30, vector_1);
                            LABEL_118:
                                value_29 = value_75;
                                goto LABEL_119;
                            }
                            if (value_52 == 1) {
                                vector_10 = (Vec128) * ((uint32 *)pointer_7 + 3);
                                *(double *)vector_10.m128_u64 =
                                    rotate_bone_matrix(&peds_data_1bc7f0, &value_64, AS(vec_f4, vector_10.m128_f32[0]));
                                vector_11 =
                                    mm_unpacklo_ps(mm_xor_ps((Vec128) * (uint32 *)write_bone_matrix_translation_3, (Vec128)block_16c1e0),
                                                   (Vec128) * (uint32 *)write_bone_matrix_translation_3);
                                vector_12 = mm_mul_ps(vector_11, vector_1);
                                vector_13 = mm_shuffle_ps((Vec128) * ((uint32 *)write_bone_matrix_translation_3 + 3),
                                                          (Vec128) * ((uint32 *)write_bone_matrix_translation_3 + 3), 0);
                                vector_14 = mm_shuffle_ps((Vec128) * ((uint32 *)write_bone_matrix_translation_3 + 1),
                                                          (Vec128) * ((uint32 *)write_bone_matrix_translation_3 + 1), 0);
                                vector_15 = mm_mul_ps(vector_14, vector_1);
                                vector_16 = mm_mul_ps(vector_13, vector_1);
                                vector_17 = mm_shuffle_ps(vector_1, vector_1, 225);
                                vector_18 = mm_mul_ps(vector_13, vector_10);
                                vector_19 = mm_mul_ps(vector_11, vector_10);
                                vector_20 = mm_mul_ps(vector_14, vector_10);
                                vector_21 = mm_shuffle_ps(vector_10, vector_10, 225);
                                vector_22 = (Vec128) * ((uint32 *)write_bone_matrix_translation_3 + 2);
                                vector_23 = mm_xor_ps(vector_22, (Vec128)block_16c1e0);
                                vector_1 = mm_add_ps(mm_mul_ps(mm_unpacklo_ps(vector_23, vector_22), vector_21),
                                                     mm_add_ps(vector_15, mm_add_ps(vector_18, mm_shuffle_ps(vector_12, vector_12, 225))));
                                vector_24 = mm_add_ps(mm_mul_ps(mm_unpacklo_ps(vector_22, vector_23), vector_17),
                                                      mm_sub_ps(mm_add_ps(vector_16, mm_shuffle_ps(vector_19, vector_19, 225)), vector_20));
                                amount_2 = mm_shuffle_ps(vector_24, vector_24, 85).m128_f32[0];
                                vector_25 = mm_mul_ps(vector_1, vector_1);
                                amount_3 =
                                    (float)(amount_2 * amount_2) + (float)((float)(vector_24.m128_f32[0] * vector_24.m128_f32[0]) +
                                                                           (float)((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) +
                                                                                   mm_shuffle_ps(vector_25, vector_25, 85).m128_f32[0]));
                                vector_26 = AS(Vec128, 0);
                                vector_27 = (Vec128)block_16c170;
                                if (amount_3 > *(float *)&int_16c598) {
                                    vector_28 = (Vec128) * ((uint32 *)&peds_data_16d2a8 + (amount_2 < 0.0));
                                    vector_28.m128_f32[0] = vector_28.m128_f32[0] / fsqrt(amount_3);
                                    vector_29 = mm_shuffle_ps(vector_28, vector_28, 0);
                                    vector_1 = mm_add_ps(mm_mul_ps(vector_1, vector_29), mm_mul_ps(vector_1, (Vec128)0LL));
                                    vector_27 = mm_add_ps(mm_mul_ps(vector_29, vector_24), mm_mul_ps(vector_24, (Vec128)0LL));
                                    vector_26 = vector_1;
                                }
                                *(Vec128 *)write_bone_matrix_translation_3 = mm_movelh_ps(vector_26, vector_27);
                                goto LABEL_118;
                            }
                            value_29 = value_75;
                            if (!value_52) {
                                vector_3 = (Vec128) * ((uint32 *)write_bone_matrix_translation_3 + 2);
                                vector_4 = mm_xor_ps(vector_3, (Vec128)block_16c1e0);
                                vector_5 = mm_shuffle_ps((Vec128) * ((uint32 *)write_bone_matrix_translation_3 + 3),
                                                         (Vec128) * ((uint32 *)write_bone_matrix_translation_3 + 3), 0);
                                vector_6 = mm_shuffle_ps((Vec128) * ((uint32 *)write_bone_matrix_translation_3 + 1),
                                                         (Vec128) * ((uint32 *)write_bone_matrix_translation_3 + 1), 0);
                                vector_7 = mm_shuffle_ps((Vec128)value_65, (Vec128)value_65, 225);
                                vector_8 = mm_shuffle_ps((Vec128)value_64, (Vec128)value_64, 225);
                                vector_9 =
                                    mm_unpacklo_ps((Vec128) * (uint32 *)write_bone_matrix_translation_3,
                                                   mm_xor_ps((Vec128) * (uint32 *)write_bone_matrix_translation_3, (Vec128)block_16c1e0));
                                vector_1 = mm_sub_ps(mm_add_ps(mm_mul_ps(vector_5, (Vec128)value_65), mm_mul_ps(vector_9, vector_8)),
                                                     mm_mul_ps(vector_6, (Vec128)value_64));
                                mm_storel_ps(
                                    write_bone_matrix_translation_3,
                                    mm_add_ps(mm_mul_ps(mm_unpacklo_ps(vector_4, vector_3), vector_8),
                                              mm_add_ps(mm_mul_ps(vector_6, (Vec128)value_65),
                                                        mm_add_ps(mm_mul_ps(vector_5, (Vec128)value_64), mm_mul_ps(vector_9, vector_7)))));
                                mm_storel_ps(write_bone_matrix_translation_3 + 1,
                                             mm_add_ps(mm_mul_ps(mm_unpacklo_ps(vector_3, vector_4), vector_7), vector_1));
                            }
                        }
                    LABEL_119:
                        write_bone_matrix_translation_4 =
                            write_bone_matrix_translation(buffer_1, 2u, 0, *(uint16 *)(value_29 + 2 * value_51), &vector_32);
                        value_1 = pointer_11;
                        if (!write_bone_matrix_translation_4)
                            goto LABEL_129;
                        pointer_8 = i;
                        value_53 = *((uint8 *)i + 9);
                        vector_1 = (Vec128) * ((uint32 *)i + 3);
                        amount_4 = i[3];
                        if (value_53 != 1)
                            amount_4 = *(float *)&int_16c594;
                        amount_5 = i[8];
                        amount_6 = write_bone_matrix_translation_4->m128_f32[0];
                        if (!*((uint8 *)i + 9)) {
                            write_bone_matrix_translation_4->m128_f32[0] = amount_5 + amount_6;
                            vector_1 = (Vec128) * ((uint32 *)pointer_8 + 9);
                        LABEL_127:
                            vector_1.m128_f32[0] = vector_1.m128_f32[0] + write_bone_matrix_translation_4->m128_f32[1];
                            write_bone_matrix_translation_4->m128_i32[1] = vector_1.m128_i32[0];
                            amount_8 = (float)(amount_4 * pointer_8[10]) + write_bone_matrix_translation_4->m128_f32[2];
                            goto LABEL_128;
                        }
                        if (value_53 != 2) {
                            write_bone_matrix_translation_4->m128_f32[0] = (float)(amount_5 * amount_4) + amount_6;
                            vector_1 = (Vec128) * ((uint32 *)pointer_8 + 9);
                            vector_1.m128_f32[0] = vector_1.m128_f32[0] * amount_4;
                            goto LABEL_127;
                        }
                        write_bone_matrix_translation_4->m128_f32[0] =
                            (float)((float)(amount_5 - amount_6) * vector_1.m128_f32[0]) + amount_6;
                        amount_7 = write_bone_matrix_translation_4->m128_f32[2];
                        write_bone_matrix_translation_4->m128_f32[1] =
                            (float)((float)(pointer_8[9] - write_bone_matrix_translation_4->m128_f32[1]) * vector_1.m128_f32[0]) +
                            write_bone_matrix_translation_4->m128_f32[1];
                        amount_8 = (float)((float)(pointer_8[10] - amount_7) * vector_1.m128_f32[0]) + amount_7;
                    LABEL_128:
                        write_bone_matrix_translation_4->m128_f32[2] = amount_8;
                    LABEL_129:
                        write_bone_matrix_translation_5 =
                            write_bone_matrix_translation(buffer_1, 4u, 2, *(uint16 *)(value_29 + 2 * value_51 + 4), &vector_33);
                        pointer_6 = i;
                        skeleton_bones_2 = skeleton_bones_3;
                        if (write_bone_matrix_translation_5) {
                            value_54 = *((uint8 *)i + 9);
                            vector_1 = (Vec128) * ((uint32 *)i + 11);
                            amount_9 = write_bone_matrix_translation_5->m128_f32[0];
                            if (*((uint8 *)i + 9)) {
                                amount_10 = i[3];
                                if (value_54 == 2) {
                                    write_bone_matrix_translation_5->m128_f32[0] =
                                        (float)((float)(vector_1.m128_f32[0] - amount_9) * amount_10) + amount_9;
                                    amount_11 = write_bone_matrix_translation_5->m128_f32[2];
                                    write_bone_matrix_translation_5->m128_f32[1] =
                                        (float)((float)(pointer_6[12] - write_bone_matrix_translation_5->m128_f32[1]) * amount_10) +
                                        write_bone_matrix_translation_5->m128_f32[1];
                                    vector_1 = (Vec128) * ((uint32 *)pointer_6 + 13);
                                    vector_1.m128_f32[0] = (float)((float)(vector_1.m128_f32[0] - amount_11) * amount_10) + amount_11;
                                    write_bone_matrix_translation_5->m128_i32[2] = vector_1.m128_i32[0];
                                    goto LABEL_106;
                                }
                                if ((uint8)value_54 != 1)
                                    amount_10 = *(float *)&int_16c594;
                                write_bone_matrix_translation_5->m128_f32[0] = (float)(vector_1.m128_f32[0] * amount_10) + amount_9;
                                vector_1 = (Vec128) * ((uint32 *)pointer_6 + 12);
                                vector_1.m128_f32[0] =
                                    (float)(vector_1.m128_f32[0] * amount_10) + write_bone_matrix_translation_5->m128_f32[1];
                                write_bone_matrix_translation_5->m128_i32[1] = vector_1.m128_i32[0];
                                amount_1 = (float)(amount_10 * pointer_6[13]) + write_bone_matrix_translation_5->m128_f32[2];
                            } else {
                                vector_1.m128_f32[0] = vector_1.m128_f32[0] * amount_9;
                                write_bone_matrix_translation_5->m128_i32[0] = vector_1.m128_i32[0];
                                write_bone_matrix_translation_5->m128_f32[1] = pointer_6[12] * write_bone_matrix_translation_5->m128_f32[1];
                                amount_1 = pointer_6[13] * write_bone_matrix_translation_5->m128_f32[2];
                            }
                            write_bone_matrix_translation_5->m128_f32[2] = amount_1;
                        }
                    LABEL_106:
                        pointer_6 += 14;
                        i = pointer_6;
                    }
                    value_5 = (volatile int32 *)value_73;
                }
                atomic_increment(&peds_int_3ed0bc);
                goto LABEL_138;
            }
            value_34 = AT(uint32, value_74, 44);
            if (value_34 && (uint32)(peds_int_3ed0a4 - value_34) < 0xC8) {
                value_35 = AT(uint64, value_74, 80);
                value_36 = 1;
                if (AT(uint32, value_74, 32) == (uint32)skeleton_bones_3) {
                LABEL_81:
                    if (AT(uint8, value_30, 64)) {
                        value_43 = AT(uint32, value_30, 32);
                        value_44 = value_43 == skeleton_bones_2;
                        AT(uint8, value_30, 64) = value_43 == skeleton_bones_2;
                        if (skeleton_bones_2 && value_43 == skeleton_bones_2) {
                            text_1 = (char *)0x1A800LL;
                            value_45 = 2;
                            value_46 = 67600 * value_72 + value_69;
                            while (1) {
                                value_47 = text_1[value_35];
                                if ((value_47 & 1) != 0) {
                                    *(Vec128 *)(16LL * (value_45 - 2) + value_46 + 145952) =
                                        mm_loadu_si128((const Vec128 *)(value_35 + 16LL * (value_45 - 2) + 49152));
                                    value_47 = text_1[value_35];
                                    if ((value_47 & 2) == 0) {
                                    LABEL_87:
                                        if ((value_47 & 4) == 0)
                                            goto LABEL_89;
                                    LABEL_88:
                                        *(Vec128 *)(16LL * value_45 + value_46 + 145952) =
                                            mm_loadu_si128((const Vec128 *)(value_35 + 16LL * value_45 + 49152));
                                        goto LABEL_89;
                                    }
                                } else if ((value_47 & 2) == 0) {
                                    goto LABEL_87;
                                }
                                *(Vec128 *)(16LL * (value_45 - 1) + value_46 + 145952) =
                                    mm_loadu_si128((const Vec128 *)(value_35 + 16LL * (value_45 - 1) + 49152));
                                if ((text_1[value_35] & 4) != 0)
                                    goto LABEL_88;
                            LABEL_89:
                                value_44 = AT(uint8, value_74, 64);
                                if ((uint64)(text_1 - 108543) < skeleton_bones_2) {
                                    ++text_1;
                                    value_45 += 3;
                                    if (value_44)
                                        continue;
                                }
                                break;
                            }
                        }
                    } else {
                        AT(uint8, value_30, 64) = 0;
                        value_44 = 0;
                    }
                    value_30 = value_74;
                    AT(uint32, value_74, 32) = skeleton_bones_2;
                    if (!value_36)
                        ++AT(uint32, value_30, 36);
                    atomic_increment((uint32 *)&peds_long_3ed0b0 + 1);
                    value_1 = pointer_11;
                    if (value_44)
                        atomic_increment(&peds_int_3ed0b8);
                    goto LABEL_100;
                }
            } else {
                value_35 = AT(uint64, value_74, 80);
            }
            pointer_4 = pointer_10;
            value_37 = (volatile int32 *)value_73;
            memcpy_import();
            skeleton_bones_2 = skeleton_bones_3;
            if ((uint32)skeleton_bones_3) {
                value_38 = value_69 + 67600 * value_72;
                pointer_5 = 0x18000LL;
                value_39 = 0;
                si128 = mm_load_si128((const Vec128 *)&peds_block_16b540);
                value_40 = value_75;
                do {
                    value_41 = *(uint16 *)((uint8 *)pointer_5 + value_40 - 98300) & 0x8000;
                    if (!*(uint64 *)(value_38 + 8 * value_39 + 205344))
                        value_41 = 0x8000;
                    value_42 = *(uint16 *)((char *)0x17A24LL + (uint64)pointer_5 + value_38) | value_41;
                    vector_1 = (Vec128)mm_cvtsi32_si128(*(uint32 *)((char *)0x17A20LL + (uint64)pointer_5 + value_38));
                    vector_2 =
                        mm_slli_epi16(mm_shufflelo_epi16(mm_cvtsi32_si128(*(uint64 *)(value_38 + 8 * value_39 + 205344) == 0), 0), 0xFu);
                    *(uint32 *)((char *)pointer_5 + value_35) = mm_cvtsi128_si32(mm_or_si128(
                        mm_and_si128(
                            mm_or_si128(mm_andnot_si128(vector_2, mm_cvtsi32_si128(*(uint32 *)((char *)pointer_5 + value_40 - 98304))),
                                        vector_2),
                            si128),
                        (Vec128)vector_1));
                    *(uint16 *)((char *)pointer_5 + value_35 + 4) = value_42;
                    *(uint32 *)((char *)pointer_5 + value_35 + 6) = 0;
                    ++value_39;
                    pointer_5 = (char *)pointer_5 + 10;
                } while (skeleton_bones_2 != value_39);
                value_36 = 0;
                value_29 = value_40;
            } else {
                value_36 = 0;
                value_29 = value_75;
            }
            value_5 = value_37;
            pointer_3 = pointer_4;
            value_30 = value_74;
            goto LABEL_81;
        }
        *pointer_2 = 0;
        value_1 = 0;
    LABEL_50:
        value_5 = (volatile int32 *)value_73;
    LABEL_138:
        atomic_decrement(value_5);
    }
    return value_1;
}

// Probably: replaces selected parts of one bone's matrix row in the pose buffer.
Vec128 *write_bone_matrix_translation(uint64 **pointer_1, uint8 arg_1, int arg_2, int16 arg_3, Vec128 *pointer_2) {
    int64 value_1;
    Vec128 vector_1, vector_3;
    Vec128 vector_2;
    Vec128 vector_4;
    Vec128 *value_2;
    Vec128 *pointer_3;
    uint32 *pointer_4;
    uint64 *pointer_5;
    uint32 *pointer_6;

    value_1 = *pointer_1[1];
    if ((arg_1 & AT(uint8, value_1, 8)) == 0)
        return 0;
    value_2 = (Vec128 *)(**pointer_1 + 16LL * (uint32)(arg_2 + 3 * *(uint32 *)value_1) + 16);
    if (AT(uint8, value_1, 4)) {
        if (arg_3 < 0)
            return 0;
        memcpy_import();
        if (mm_movemask_ps((Vec128)mm_cmpeq_epi32((Vec128)-1LL, vector_4)) == 0xF)
            return 0;
    }
    memcpy_import();
    pointer_3 = value_2;
    if (vector_4.m128i_i32[0] == -1)
        pointer_3 = pointer_2;
    vector_2 = (Vec128)*pointer_3;
    memcpy_import();
    pointer_4 = &pointer_2->m128_u32[1];
    if (vector_4.m128i_i32[0] != -1)
        pointer_4 = &value_2->m128_u32[1];
    vector_3 = (Vec128)mm_unpacklo_pd((Vec128)*pointer_4, vector_2);
    memcpy_import();
    pointer_5 = &pointer_2->m128_u64[1];
    if (vector_4.m128i_i32[0] != -1)
        pointer_5 = &value_2->m128_u64[1];
    vector_1 = (Vec128) * (uint32 *)pointer_5;
    memcpy_import();
    pointer_6 = &pointer_2->m128_u32[3];
    if (vector_4.m128i_i32[0] != -1)
        pointer_6 = &value_2->m128_u32[3];
    *value_2 = mm_shuffle_ps(vector_3, mm_unpacklo_ps(vector_1, (Vec128)*pointer_6), 66);
    return value_2;
}

// Probably: normalizes a quaternion and applies it to a bone matrix.
double rotate_bone_matrix(uint64 *pointer_1, uint64 *pointer_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13,
        vector_14, vector_15;
    Vec128 vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26,
        vector_27, vector_28, vector_29;
    Vec128 vector_30, vector_31;
    float amount_1, amount_2, amount_3, amount_4, fmaxf_2, fmaxf_3, amount_5, amount_6, amount_7, amount_8;
    double result;

    vector_2 = (Vec128)*pointer_1;
    vector_3 = (Vec128)pointer_1[1];
    vector_4 = mm_mul_ps(vector_2, vector_2);
    amount_1 = mm_shuffle_ps(vector_3, vector_3, 85).m128_f32[0];
    amount_2 = (float)(amount_1 * amount_1) +
               (float)((float)(AS_FLOAT(pointer_1[1]) * vector_3.m128_f32[0]) +
                       (float)((float)(AS_FLOAT(*pointer_1) * vector_2.m128_f32[0]) + mm_shuffle_ps(vector_4, vector_4, 85).m128_f32[0]));
    vector_5 = (Vec128)block_16c170;
    vector_6 = AS(Vec128, 0);
    vector_7 = AS(Vec128, 0);
    vector_8 = (Vec128)block_16c170;
    if (amount_2 > 0.0) {
        vector_9 = (Vec128) * ((uint32 *)&peds_data_16d2a8 + (amount_1 < 0.0));
        vector_9.m128_f32[0] = vector_9.m128_f32[0] / fsqrt(amount_2);
        vector_10 = mm_shuffle_ps(vector_9, vector_9, 0);
        vector_11 = mm_add_ps(mm_mul_ps(vector_2, vector_10), mm_mul_ps(vector_2, (Vec128)0LL));
        vector_8 = mm_add_ps(mm_mul_ps(vector_10, vector_3), mm_mul_ps((Vec128)0LL, vector_3));
        vector_7 = vector_11;
    }
    vector_12 = (Vec128)*pointer_2;
    vector_13 = (Vec128)pointer_2[1];
    vector_14 = mm_mul_ps(vector_12, vector_12);
    amount_3 = mm_shuffle_ps(vector_13, vector_13, 85).m128_f32[0];
    amount_4 =
        (float)(amount_3 * amount_3) +
        (float)((float)(AS_FLOAT(pointer_2[1]) * vector_13.m128_f32[0]) +
                (float)((float)(AS_FLOAT(*pointer_2) * vector_12.m128_f32[0]) + mm_shuffle_ps(vector_14, vector_14, 85).m128_f32[0]));
    if (amount_4 > 0.0) {
        vector_15 = (Vec128) * ((uint32 *)&peds_data_16d2a8 + (amount_3 < 0.0));
        vector_15.m128_f32[0] = vector_15.m128_f32[0] / fsqrt(amount_4);
        vector_16 = mm_shuffle_ps(vector_15, vector_15, 0);
        vector_17 = mm_add_ps(mm_mul_ps(vector_12, vector_16), mm_mul_ps(vector_12, (Vec128)0LL));
        vector_5 = mm_add_ps(mm_mul_ps(vector_16, vector_13), mm_mul_ps((Vec128)0LL, vector_13));
        vector_6 = vector_17;
    }
    vector_18 = mm_mul_ps(vector_7, vector_6);
    fmaxf_2 = (float)(mm_shuffle_ps(vector_5, vector_5, 85).m128_f32[0] * mm_shuffle_ps(vector_8, vector_8, 85).m128_f32[0]) +
              (float)((float)(vector_8.m128_f32[0] * vector_5.m128_f32[0]) +
                      (float)((float)(vector_7.m128_f32[0] * vector_6.m128_f32[0]) + mm_shuffle_ps(vector_18, vector_18, 85).m128_f32[0]));
    fmaxf_3 = AS(float, fmaxf(AS(vec_f4, AS_FLOAT(block_16c1e0 ^ LOW32(fmaxf_2))), AS(vec_f4, fmaxf_2)));
    if (AS_FLOAT(block_16c1e0 ^ LOW32(fmaxf_2)) > fmaxf_2) {
        vector_6 = mm_sub_ps(mm_mul_ps(vector_6, (Vec128)0LL), vector_6);
        vector_5 = mm_sub_ps(mm_mul_ps((Vec128)0LL, vector_5), vector_5);
    }
    amount_5 = 0.0;
    if (*(float *)&peds_int_16c6e0 > fmaxf_3)
        amount_5 =
            (float)((float)((float)((float)((float)((float)(*(float *)&peds_int_16c810 * fmaxf_3) + *(float *)&peds_int_16c640) * fmaxf_3) +
                                    *(float *)&peds_int_16c5bc) *
                            fmaxf_3) +
                    *(float *)&peds_int_16c6f8) *
            fsqrt(*(float *)&int_16c594 - fmaxf_3);
    amount_6 = (float)((float)((float)((float)(amount_5 * amount_5) / *(float *)&peds_int_16c588) *
                               (float)((float)((float)((float)(amount_5 * amount_5) / *(float *)&peds_int_16c838) *
                                               (float)((float)((float)((float)(amount_5 * amount_5) / *(float *)&peds_int_16c79c) *
                                                               (float)((float)((float)(amount_5 * amount_5) / *(float *)&peds_int_16ca44) +
                                                                       *(float *)&int_16c594)) +
                                                       *(float *)&int_16c594)) +
                                       *(float *)&int_16c594)) +
                       *(float *)&int_16c594) *
               amount_5;
    vector_19 = (Vec128)(uint32)int_16c594;
    vector_19.m128_f32[0] = *(float *)&int_16c594 - vector_1.m128_f32[0];
    if (amount_6 <= 0.0) {
        vector_27 = mm_shuffle_ps(vector_1, vector_1, 0);
        vector_28 = mm_shuffle_ps(vector_19, vector_19, 0);
        vector_24 = mm_add_ps(mm_mul_ps(vector_7, vector_28), mm_mul_ps(vector_6, vector_27));
        vector_29 = mm_add_ps(mm_mul_ps(vector_8, vector_28), mm_mul_ps(vector_5, vector_27));
        amount_7 = mm_shuffle_ps(vector_29, vector_29, 85).m128_f32[0];
        vector_30 = mm_mul_ps(vector_24, vector_24);
        amount_8 =
            (float)(amount_7 * amount_7) +
            (float)((float)(vector_29.m128_f32[0] * vector_29.m128_f32[0]) +
                    (float)((float)(vector_24.m128_f32[0] * vector_24.m128_f32[0]) + mm_shuffle_ps(vector_30, vector_30, 85).m128_f32[0]));
        if (amount_8 > 0.0) {
        LABEL_13:
            vector_31 = (Vec128) * ((uint32 *)&peds_data_16d2a8 + (amount_7 < 0.0));
            vector_31.m128_f32[0] = vector_31.m128_f32[0] / fsqrt(amount_8);
            *(uint64 *)&result =
                mm_add_ps(mm_mul_ps(vector_24, mm_shuffle_ps(vector_31, vector_31, 0)), mm_mul_ps(vector_24, (Vec128)0LL)).m128_u64[0];
            return result;
        }
    } else {
        vector_19.m128_f32[0] = vector_19.m128_f32[0] * amount_5;
        vector_20 = vector_19;
        vector_20.m128_f32[0] =
            (float)((float)((float)((float)((float)(vector_19.m128_f32[0] * vector_19.m128_f32[0]) / *(float *)&peds_int_16c588) *
                                    (float)((float)((float)((float)(vector_19.m128_f32[0] * vector_19.m128_f32[0]) /
                                                            *(float *)&peds_int_16c838) *
                                                    (float)((float)((float)((float)(vector_19.m128_f32[0] * vector_19.m128_f32[0]) /
                                                                            *(float *)&peds_int_16c79c) *
                                                                    (float)(*(float *)&int_16c594 -
                                                                            (float)((float)(vector_19.m128_f32[0] * vector_19.m128_f32[0]) /
                                                                                    *(float *)&int_16c710))) +
                                                            *(float *)&int_16c594)) +
                                            *(float *)&int_16c594)) +
                            *(float *)&int_16c594) *
                    vector_19.m128_f32[0]) /
            amount_6;
        vector_1.m128_f32[0] = vector_1.m128_f32[0] * amount_5;
        vector_21 = vector_1;
        vector_21.m128_f32[0] =
            (float)((float)((float)((float)((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) / *(float *)&peds_int_16c588) *
                                    (float)((float)((float)((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) /
                                                            *(float *)&peds_int_16c838) *
                                                    (float)((float)((float)((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) /
                                                                            *(float *)&peds_int_16c79c) *
                                                                    (float)(*(float *)&int_16c594 -
                                                                            (float)((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) /
                                                                                    *(float *)&int_16c710))) +
                                                            *(float *)&int_16c594)) +
                                            *(float *)&int_16c594)) +
                            *(float *)&int_16c594) *
                    vector_1.m128_f32[0]) /
            amount_6;
        vector_22 = mm_shuffle_ps(vector_21, vector_21, 0);
        vector_23 = mm_shuffle_ps(vector_20, vector_20, 0);
        vector_24 = mm_add_ps(mm_mul_ps(vector_7, vector_23), mm_mul_ps(vector_6, vector_22));
        vector_25 = mm_add_ps(mm_mul_ps(vector_8, vector_23), mm_mul_ps(vector_5, vector_22));
        amount_7 = mm_shuffle_ps(vector_25, vector_25, 85).m128_f32[0];
        vector_26 = mm_mul_ps(vector_24, vector_24);
        amount_8 =
            (float)(amount_7 * amount_7) +
            (float)((float)(vector_25.m128_f32[0] * vector_25.m128_f32[0]) +
                    (float)((float)(vector_24.m128_f32[0] * vector_24.m128_f32[0]) + mm_shuffle_ps(vector_26, vector_26, 85).m128_f32[0]));
        if (amount_8 > 0.0)
            goto LABEL_13;
    }
    return 0.0;
}

// Detour around a pose function that passes it the overridden bone buffer.
int64 detour_pose_job(uint64 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    bool value_1;
    int value_2;
    int64 value_3, value_4, value_5, value_6, value_7, result, value_9, value_10, value_11;
    uint32 *overridden_pose;
    uint32 *overridden_pose_2;
    int64 (*value_8)(uint64 *, int64, int64, int64, int64);
    uint64 buffer_1[6];

    value_1 = 1;
    if (peds_int_3ed0c0) {
        if (arg_2)
            goto LABEL_28;
    } else {
        value_1 = peds_int_3ed0a8 != 0;
        if (arg_2)
            goto LABEL_28;
    }
    if (!value_1 || !pointer_1[2]) {
    LABEL_28:
        value_8 = (int64 (*)(uint64 *, int64, int64, int64, int64))peds_long_3ed0d8;
        if (!peds_long_3ed0d8) {
            value_9 = arg_3;
            value_10 = arg_2;
            value_8 = (int64 (*)(uint64 *, int64, int64, int64, int64))get_hook_original(peds_block_3ed020);
            arg_2 = value_10;
            arg_3 = value_9;
            peds_long_3ed0d8 = (int64)value_8;
        }
        return value_8(pointer_1, arg_1, arg_2, arg_3, arg_4);
    }
    while (1) {
        value_2 = peds_int_3ed0c4;
        value_3 = peds_long_3ed098;
        value_4 = 36872LL * (uint32)peds_int_3ed0c4;
        atomic_increment((volatile int32 *)((char *)0x11A00LL + peds_long_3ed098 + value_4));
        value_5 = value_4 + value_3 + 72192;
        arg_4 = (uint32)peds_int_3ed0c4;
        if (peds_int_3ed0c4 == value_2)
            break;
        atomic_decrement((volatile int32 *)value_5);
    }
    if (AT(uint32, value_5, 4)) {
        arg_4 = 0;
        while (*(uint64 *)(value_5 + arg_4 + 8) != arg_1) {
            arg_4 += 16;
            if (16LL * AT(uint32, value_5, 4) == arg_4)
                goto LABEL_14;
        }
    } else {
    LABEL_14:
        if (!peds_int_3ed0a8) {
        LABEL_21:
            atomic_decrement((volatile int32 *)value_5);
            goto LABEL_28;
        }
        arg_4 = 0;
        while (AT(uint64, peds_long_3ed098, arg_4) != arg_1 && *(uint64 *)(peds_long_3ed098 + arg_4 + 88) != arg_1 &&
               *(uint64 *)(peds_long_3ed098 + arg_4 + 176) != arg_1 && *(uint64 *)(peds_long_3ed098 + arg_4 + 264) != arg_1) {
            arg_4 += 352;
            if (arg_4 == 5632)
                goto LABEL_21;
        }
    }
    value_6 = arg_2;
    value_7 = arg_3;
    atomic_decrement((volatile int32 *)value_5);
    buffer_1[0] = 0;
    ((void (*)(uint64, uint64 *, uint64, int64)) * (&peds_block_3ed010 + 1))(pointer_1[2], buffer_1, pointer_1[1], arg_1);
    if (!buffer_1[0]) {
        arg_3 = value_7;
        arg_2 = value_6;
        goto LABEL_28;
    }
    overridden_pose = build_overridden_pose(arg_1, *pointer_1, buffer_1[0] + 32LL, 0);
    overridden_pose_2 = overridden_pose;
    if (overridden_pose) {
        ((long (*)())peds_block_3ed010)(arg_1, overridden_pose + 4, overridden_pose + 12292);
        *overridden_pose_2 = 0;
    }
    memcpy_import();
    result = value_11;
    _InterlockedDecrement16((volatile int16 *)(value_11 + 8));
    arg_3 = value_7;
    arg_2 = value_6;
    if (!overridden_pose_2)
        goto LABEL_28;
    return result;
}

// Detour that calls the original pose function for each entry when overrides exist.
int64 detour_pose_batch(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result, value_1, value_2;
    int64 (*value_3)(int64, int64, int64);
    int64 (*value_4)(uint64, int64, uint64, int64);

    if (peds_int_3ed0c0 || peds_int_3ed0a8) {
        result = memcpy_import();
        value_1 = (uint32)value_4;
        if ((int)value_4 > 0) {
            value_2 = arg_1 + 16;
            do {
                memcpy_import();
                memcpy_import();
                memcpy_import();
                result = value_4(value_4, arg_2, 0, arg_3);
                value_2 += 8;
                --value_1;
            } while (value_1);
        }
    } else {
        value_3 = (int64 (*)(int64, int64, int64))peds_long_3ed0d0;
        if (!peds_long_3ed0d0) {
            value_3 = (int64 (*)(int64, int64, int64))get_hook_original(*((int64 *)&peds_block_3ed020 + 1));
            peds_long_3ed0d0 = (int64)value_3;
        }
        return value_3(arg_1, arg_2, arg_3);
    }
    return result;
}

// Detour that swaps in modified bone buffers before calling the original.
int64 detour_pose_draw_input(int128 *pointer_1) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    int64 result, value_3;
    int64 (*value_1)(int128 *);
    int64 (*value_2)(int128 *);
    uint32 *overridden_pose;
    uint32 *overridden_pose_2;
    uint128 buffer_1[2];

    value_1 = (int64 (*)(int128 *))peds_long_3ed0c8;
    if (!peds_long_3ed0c8) {
        value_1 = (int64 (*)(int128 *))get_hook_original(peds_block_3ed030);
        peds_long_3ed0c8 = (int64)value_1;
    }
    if (!peds_int_3ed0c0 && !peds_int_3ed0a8)
        return value_1(pointer_1);
    value_2 = value_1;
    overridden_pose = build_overridden_pose(*((uint64 *)pointer_1 + 6), *((uint64 *)pointer_1 + 5), *((uint64 *)pointer_1 + 7), 0);
    value_1 = value_2;
    if (!overridden_pose)
        return value_1(pointer_1);
    wide_1 = *pointer_1;
    wide_2 = pointer_1[1];
    wide_3 = pointer_1[3];
    wide_4 = pointer_1[2];
    wide_5 = wide_3;
    value_3 = *((uint64 *)pointer_1 + 8);
    buffer_1[1] = wide_2;
    buffer_1[0] = wide_1;
    *((uint64 *)&wide_4 + 1) = overridden_pose + 4;
    *((uint64 *)&wide_5 + 1) = overridden_pose + 12292;
    overridden_pose_2 = overridden_pose;
    result = value_2(buffer_1);
    *overridden_pose_2 = 0;
    return result;
}

// Sums the bone counts over the skeleton's sub-parts.
int64 count_skeleton_bones(int64 arg_1) {
    int64 value_1, value_3, value_4;
    uint32 value_2, value_5;

    memcpy_import();
    value_1 = value_5;
    value_2 = 0;
    if (value_5 - 1 <= 0x3F) {
        value_3 = arg_1 + 24;
        value_2 = 0;
        while (1) {
            memcpy_import();
            if ((uint64)(value_4 - 0x10000) >> 16 > 0x7FFFFFFE || (value_4 & 7) != 0)
                break;
            memcpy_import();
            value_3 += 8;
            if (!--value_1)
                return value_2;
        }
        return 0;
    }
    return value_2;
}

// Stores the game functions used for cloth and tree poses.
void set_cloth_pose_functions(int128 *pointer_1, int64 arg_1) {
    int128 wide_1, wide_2, wide_3;

    wide_1 = *pointer_1;
    wide_2 = pointer_1[1];
    wide_3 = pointer_1[2];
    peds_block_3ed110 = pointer_1[3];
    peds_block_3ed100 = wide_3;
    peds_block_3ed0f0 = wide_2;
    peds_block_3ed0e0 = wide_1;
    peds_long_3ed120 = arg_1;
    peds_long_3ed128 = 0;
    peds_block_3ed130 = 0;
}

// Tells whether all cloth pose functions are present.
bool are_cloth_pose_functions_set(void) {
    bool result;

    result = 0;
    if ((uint64)peds_block_3ed0e0 && *((uint64 *)&peds_block_3ed0e0 + 1) && (uint64)peds_block_3ed0f0) {
        if (*((uint64 *)&peds_block_3ed100 + 1))
            return peds_long_3ed120 != 0;
    }
    return result;
}

// Allocates or finds the table of cloth pose records and prepares it.
uint8 *init_cloth_pose_table(void) {
    uint64 value_1;
    uint32 value_2;
    int64 value_3;
    uint8 *result;

    result = (uint8 *)peds_long_3ed128;
    if (!peds_long_3ed128) {
        if (!(uint64)peds_block_3ed0e0)
            return result;
        if (!*((uint64 *)&peds_block_3ed0e0 + 1))
            return result;
        if (!(uint64)peds_block_3ed0f0)
            return result;
        result = (uint8 *)*((uint64 *)&peds_block_3ed100 + 1);
        if (!*((uint64 *)&peds_block_3ed100 + 1))
            return result;
        if (!peds_long_3ed120)
            return result;
        result = (uint8 *)(*((int64(**)(int64)) & peds_block_3ed100 + 1))(19968);
        peds_long_3ed128 = (int64)result;
        if (!result)
            return result;
        memset();
        value_3 = 588;
        result = (uint8 *)peds_long_3ed128;
        do {
            *(uint32 *)&result[value_3 - 520] = 4;
            *(uint32 *)&result[value_3 - 416] = 4;
            *(uint32 *)&result[value_3 - 312] = 4;
            *(uint32 *)&result[value_3 - 208] = 4;
            *(uint32 *)&result[value_3 - 104] = 4;
            *(uint32 *)&result[value_3] = 4;
            value_3 += 624;
        } while (value_3 != 20556);
    }
    result += 92;
    value_1 = -1;
    do {
        *result = 0;
        if (!*(uint64 *)(result - 84)) {
            value_2 = *((uint32 *)result - 6);
            if (value_2 <= 3)
                *((uint32 *)result - 6) = value_2 + 1;
        }
        ++value_1;
        result += 104;
    } while (value_1 < 0xBF);
    return result;
}

// Feeds a ped's posed bones into its cloth simulation records.
int64 apply_pose_to_cloth(int64 object, int64 arg_1, int arg_2) {
    uint32 value_1, value_63;
    int64 value_3, value_4, value_5, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15, value_17,
        value_18;
    int64 value_20, value_21, value_22, value_23, value_24, value_25, value_26, value_27, value_28, value_29, value_30, value_31, value_33,
        value_34;
    int64 value_35, value_37, value_38, value_39, value_40, value_42, value_44, value_47, value_48, value_49, value_50, value_51, value_52,
        value_53;
    int64 value_54, value_55, value_57, value_58, value_59, value_60, value_61, value_62;
    int value_6, value_19, i, value_32, value_36, j, value_56;
    char value_16;
    uint8 value_41;
    bool value_43;
    int64 value_45, value_46;
    int64 (*value_2)(uint64, int64);
    int64 *pointer_1;
    uint64 *pointer_2;
    int64 *pointer_3;
    int64 *pointer_4;
    uint64 buffer_1[65];
    uint64 *pointer_5;
    uint32 *pointer_6;
    int64 *pointer_7;

    value_1 = 0;
    if (object) {
        if (peds_long_3ed128) {
            value_2 = (int64 (*)(uint64, int64))peds_block_3ed0e0;
            memcpy_import();
            value_3 = value_2(LOW32(buffer_1[0]), object + 156);
            if ((uint64)(value_3 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_3 & 7) == 0) {
                memcpy_import();
                if ((uint64)(buffer_1[0] - 0x10000LL) < 0x7FFFFFFF0000LL && (buffer_1[0] & 7) == 0) {
                    value_54 = arg_1;
                    value_56 = arg_2;
                    memcpy_import();
                    if (LOW32(buffer_1[0])) {
                        value_4 = 30;
                        if (LOW32(buffer_1[0]) < 0x1E)
                            value_4 = LOW32(buffer_1[0]);
                        value_51 = value_4;
                        value_1 = 0;
                        value_5 = 0;
                        value_52 = buffer_1[0] + 160LL;
                        while (1) {
                            memcpy_import();
                            value_7 = buffer_1[0];
                            if ((uint64)(buffer_1[0] - 0x10000LL) < 0x7FFFFFFF0000LL && (buffer_1[0] & 7) == 0) {
                                memcpy_import();
                                if ((uint64)(buffer_1[0] - 0x10000LL) < 0x7FFFFFFF0000LL && (buffer_1[0] & 7) == 0) {
                                    memcpy_import();
                                    if (buffer_1[0] == *((uint64 *)&peds_block_3ed0e0 + 1))
                                        break;
                                }
                            }
                        LABEL_16:
                            if (++value_5 == value_51)
                                return value_1;
                        }
                        value_63 = value_1;
                        value_8 = AT(uint64, value_7, 200);
                        if ((uint64)(value_8 - 0x10000) >= 0x7FFFFFFF0000LL || (value_8 & 7) != 0 ||
                            (memcpy_import(), buffer_1[0] != value_7 + 56)) {
                            HIGH32(peds_block_3ed130) -= (value_8 == 0) - 1;
                            goto LABEL_12;
                        }
                        value_57 = value_7 + 56;
                        value_60 = 0;
                        if ((uint64)peds_block_3ed110) {
                            value_58 = value_8;
                            LOW32(value_59) = 0;
                            if (*((uint64 *)&peds_block_3ed110 + 1)) {
                                pointer_1 = 0;
                                value_9 = value_8;
                                LOW32(value_59) = 0;
                                value_58 = value_8;
                                value_60 = 0;
                                value_62 = value_8;
                                while (1) {
                                    pointer_7 = pointer_1;
                                    memcpy_import();
                                    value_10 = buffer_1[0] & 0x7FFFFFFF;
                                    if ((buffer_1[0] & 0x7FFFFFFF) == 0)
                                        break;
                                    memcpy_import();
                                    if ((uint64)(buffer_1[0] + value_10 - 0x10000) >= 0x7FFFFFFF0000LL)
                                        break;
                                    value_11 = value_10 + buffer_1[0];
                                    if ((((uint8)value_10 + LOW8(buffer_1[0])) & 7) != 0)
                                        break;
                                    memcpy_import();
                                    if (buffer_1[0] != value_57)
                                        break;
                                    memcpy_import();
                                    if ((buffer_1[0] & 0x7FFFFFFF) != 0)
                                        break;
                                    memcpy_import();
                                    if ((uint64)(buffer_1[0] - 0x10000LL) >= 0x7FFFFFFF0000LL || (buffer_1[0] & 7) != 0) {
                                        value_12 = peds_block_3ed110;
                                        value_8 = value_62;
                                    } else {
                                        memcpy_import();
                                        value_12 = buffer_1[0];
                                        value_8 = value_62;
                                        if (buffer_1[0] == (uint64)peds_block_3ed110) {
                                            LOW32(value_59) = value_59 + 1;
                                            value_60 = value_9;
                                            value_58 = value_11;
                                        } else {
                                            value_12 = peds_block_3ed110;
                                        }
                                    }
                                    if (value_12) {
                                        if (*((uint64 *)&peds_block_3ed110 + 1)) {
                                            value_9 = value_11;
                                            pointer_1 = (int64 *)(uint32)((uint32)pointer_7 + 1);
                                            if ((uint32)pointer_7 < 0xF)
                                                continue;
                                        }
                                    }
                                    goto LABEL_45;
                                }
                                value_8 = value_62;
                            }
                        } else {
                            value_58 = value_8;
                            LOW32(value_59) = 0;
                        }
                    LABEL_45:
                        value_13 = peds_long_3ed128;
                        pointer_2 = (uint64 *)(peds_long_3ed128 + 136);
                        value_14 = 1;
                        while (1) {
                            value_15 = *(pointer_2 - 16);
                            if (value_15) {
                                if (*(pointer_2 - 13) == value_57)
                                    break;
                            }
                            value_15 = *(pointer_2 - 3);
                            if (value_15 && *pointer_2 == value_57)
                                goto LABEL_54;
                            value_14 += 2;
                            pointer_2 += 26;
                            if (value_14 == 193) {
                                value_16 = 0;
                                value_17 = 0;
                                goto LABEL_62;
                            }
                        }
                        --value_14;
                    LABEL_54:
                        value_18 = 104 * value_14;
                        if (value_15 == value_58) {
                            *(uint64 *)(peds_long_3ed128 + value_18 + 40) = value_54;
                            *(uint8 *)(value_13 + value_18 + 92) = 1;
                            value_6 = 1;
                            if ((uint8)value_56) {
                                value_1 = value_63;
                                if (!AT(uint8, value_7, 462)) {
                                    if (value_60) {
                                        memcpy_import();
                                        if ((uint64)(buffer_1[0] - 0x10000LL) < 0x7FFFFFFF0000LL && (buffer_1[0] & 7) == 0) {
                                            _InterlockedOr8((volatile signed char *)(buffer_1[0] + 519LL), 0x10u);
                                            value_6 = 2;
                                        }
                                    }
                                }
                                goto LABEL_14;
                            }
                        LABEL_13:
                            value_1 = value_63;
                        LABEL_14:
                            if (value_6 > (int)value_1)
                                value_1 = value_6;
                            goto LABEL_16;
                        }
                        value_17 = value_18 + peds_long_3ed128;
                        value_16 = 1;
                    LABEL_62:
                        value_19 = peds_int_3ed140 + 1;
                        if (!AT(uint8, value_7, 462))
                            value_19 = 0;
                        peds_int_3ed140 = value_19;
                        if ((uint32)(value_19 - 1) <= 0x58) {
                            ++DWORD2(peds_block_3ed130);
                            value_6 = 0;
                            value_1 = value_63;
                            if (value_16) {
                                AT(uint8, value_17, 92) = 1;
                                value_6 = 1;
                            }
                            goto LABEL_14;
                        }
                        if (value_16) {
                            pointer_3 = (int64 *)(AT(uint64, value_17, 8) + 48LL);
                            for (i = 256; i; i -= 2) {
                                value_20 = *pointer_3;
                                if (!*pointer_3)
                                    break;
                                if (value_20 == value_17)
                                    goto LABEL_77;
                                value_21 = AT(uint64, value_20, 16);
                                if (!value_21)
                                    break;
                                if (value_21 == value_17) {
                                    pointer_3 = (int64 *)(value_20 + 16);
                                LABEL_77:
                                    *pointer_3 = AT(uint64, value_17, 16);
                                    break;
                                }
                                pointer_3 = (int64 *)(value_21 + 16);
                            }
                            AT(uint64, value_17, 8) = 0;
                            AT(uint32, value_17, 68) = 0;
                        }
                        value_62 = value_8;
                        value_22 = 1;
                        value_23 = peds_long_3ed128;
                        value_24 = 0;
                        while (*(uint64 *)(peds_long_3ed128 + value_24 + 8) || *(uint32 *)(peds_long_3ed128 + value_24 + 68) <= 3u) {
                            if (!*(uint64 *)(peds_long_3ed128 + value_24 + 112) && *(uint32 *)(peds_long_3ed128 + value_24 + 172) > 3u) {
                                pointer_5 = (uint64 *)(peds_long_3ed128 + value_24 + 112);
                                pointer_6 = (uint32 *)(peds_long_3ed128 + value_24 + 172);
                                goto LABEL_96;
                            }
                            value_22 += 2;
                            value_24 += 208;
                            if (value_24 == 19968) {
                                value_25 = peds_long_3ed128 + 112;
                                value_26 = 1;
                                while (1) {
                                    value_27 = *(uint64 *)(value_25 - 104);
                                    if (value_27) {
                                        if (!*(uint8 *)(value_25 - 20) && !*(uint64 *)(value_25 - 72))
                                            break;
                                    }
                                    value_27 = *(uint64 *)value_25;
                                    if (*(uint64 *)value_25 && !AT(uint8, value_25, 84) && !AT(uint64, value_25, 32))
                                        goto LABEL_131;
                                    value_26 += 2;
                                    value_25 += 208;
                                    if (value_26 == 193)
                                        goto LABEL_12;
                                }
                                --value_26;
                                value_25 -= 104;
                            LABEL_131:
                                value_47 = 104 * value_26;
                                value_48 = peds_long_3ed128 + value_47;
                                pointer_4 = (int64 *)(value_27 + 48);
                                for (j = 256; j; j -= 2) {
                                    value_49 = *pointer_4;
                                    if (!*pointer_4)
                                        break;
                                    if (value_49 == value_48)
                                        goto LABEL_139;
                                    value_50 = AT(uint64, value_49, 16);
                                    if (!value_50)
                                        break;
                                    if (value_50 == value_48) {
                                        pointer_4 = (int64 *)(value_49 + 16);
                                    LABEL_139:
                                        *pointer_4 = *(uint64 *)(peds_long_3ed128 + value_47 + 16);
                                        break;
                                    }
                                    pointer_4 = (int64 *)(value_50 + 16);
                                }
                                *(uint64 *)value_25 = 0;
                                *(uint32 *)(value_23 + value_47 + 68) = 0;
                                goto LABEL_12;
                            }
                        }
                        --value_22;
                        pointer_6 = (uint32 *)(peds_long_3ed128 + value_24 + 68);
                        pointer_5 = (uint64 *)(peds_long_3ed128 + value_24 + 8);
                    LABEL_96:
                        value_28 = 104 * value_22;
                        if (value_16) {
                            value_29 = *(uint64 *)(peds_long_3ed128 + value_28 + 96);
                            *(uint64 *)(peds_long_3ed128 + value_28 + 96) = AT(uint64, value_17, 96);
                            AT(uint64, value_17, 96) = value_29;
                        }
                        if (!*(uint64 *)(value_23 + value_28 + 96)) {
                            pointer_7 = (int64 *)(value_23 + value_28 + 96);
                            value_30 = (*((int64(**)(int64)) & peds_block_3ed100 + 1))(10240);
                            *pointer_7 = value_30;
                            if (!value_30) {
                            LABEL_12:
                                value_6 = 0;
                                goto LABEL_13;
                            }
                        }
                        value_55 = value_28;
                        memcpy_import();
                        value_31 = value_55;
                        *(uint32 *)(value_23 + value_55 + 72) = LOW8(buffer_1[0]);
                        *(uint32 *)(value_23 + value_31 + 84) = value_59;
                        value_32 = 0;
                        if (!peds_int_3ed140) {
                            value_32 = 0;
                            memset();
                            buffer_1[0] = value_62;
                            if ((uint64)peds_block_3ed110 && *((uint64 *)&peds_block_3ed110 + 1)) {
                                value_32 = 0;
                                value_33 = 1;
                                value_59 = 0;
                                while (1) {
                                    LOW32(pointer_7) = value_32;
                                    value_53 = value_33;
                                    value_34 = (uint32)(value_33 - 1);
                                    value_35 = buffer_1[value_34];
                                    memcpy_import();
                                    value_36 = 0;
                                    if ((uint64)(value_61 - 0x10000) < 0x7FFFFFFF0000LL && (value_61 & 7) == 0) {
                                        memcpy_import();
                                        LOW8(value_36) = value_61 == (uint64)peds_block_3ed110;
                                    }
                                    LOW32(value_60) = value_36;
                                    memcpy_import();
                                    value_37 = value_61 & 0x7FFFFFFF;
                                    if ((value_61 & 0x7FFFFFFF) != 0) {
                                        memcpy_import();
                                        value_38 = value_61 + value_37;
                                        if (value_35 == value_62)
                                            goto LABEL_113;
                                    } else {
                                        value_38 = 0;
                                        if (value_35 == value_62)
                                            goto LABEL_113;
                                    }
                                    memcpy_import();
                                    value_39 = value_61 & 0x7FFFFFFF;
                                    if ((value_61 & 0x7FFFFFFF) != 0) {
                                        memcpy_import();
                                        value_40 = value_61 + value_39;
                                        goto LABEL_114;
                                    }
                                LABEL_113:
                                    value_40 = 0;
                                LABEL_114:
                                    value_41 = value_60;
                                    if ((uint32)value_34 <= 0x3F && (uint64)(value_38 - 0x10000) < 0x7FFFFFFF0000LL &&
                                        (value_38 & 7) == 0) {
                                        buffer_1[value_34] = value_38;
                                        LOW32(value_34) = value_53;
                                    }
                                    if ((uint64)(value_40 - 0x10000) < 0x7FFFFFFF0000LL && (value_40 & 7) == 0 &&
                                        (uint32)value_34 <= 0x3F) {
                                        value_42 = (uint32)value_34;
                                        LOW32(value_34) = value_34 + 1;
                                        buffer_1[value_42] = value_40;
                                    }
                                    value_33 = (uint32)value_34;
                                    value_32 = value_41 + (uint32)pointer_7;
                                    if ((uint64)peds_block_3ed110) {
                                        if (*((uint64 *)&peds_block_3ed110 + 1)) {
                                            if ((uint32)value_33) {
                                                value_43 = (uint32)value_59 < 0xFF;
                                                value_59 = (uint32)(value_59 + 1);
                                                if (value_43)
                                                    continue;
                                            }
                                        }
                                    }
                                    break;
                                }
                            }
                            value_31 = value_55;
                        }
                        *(uint32 *)(value_23 + value_31 + 88) = value_32;
                        AT(uint64, value_23, value_31) = &peds_data_1fa1b0;
                        *(uint32 *)(value_23 + value_31 + 24) = 2;
                        *(uint64 *)(value_23 + value_31 + 32) = value_57;
                        *(uint64 *)(value_23 + value_31 + 76) = 0;
                        *pointer_6 = 0;
                        *(uint32 *)(value_23 + value_31 + 64) = 0;
                        value_44 = value_58;
                        *pointer_5 = value_58;
                        *(uint64 *)(value_23 + value_31 + 40) = value_54;
                        value_45 = AT(uint64, value_44, 48);
                        do {
                            *(uint64 *)(value_23 + value_31 + 16) = value_45;
                            value_46 = value_45;
                            value_45 = atomic_compare_exchange((volatile int64 *)(value_44 + 48), value_23 + value_31, value_45);
                        } while (value_46 != value_45);
                        _InterlockedOr16((volatile int16 *)(value_44 + 22), 0x80u);
                        *(uint8 *)(value_23 + value_31 + 92) = 1;
                        value_6 = 1;
                        goto LABEL_13;
                    }
                }
            }
        }
    }
    return value_1;
}

// Lists up to a maximum of pose tree records that belong to one ped.
int64 list_ped_pose_trees(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 result, value_2, value_4;
    uint64 value_1;
    int value_3;
    uint64 *pointer_1;

    result = 0;
    if (peds_long_3ed128 && arg_3) {
        pointer_1 = (uint64 *)(peds_long_3ed128 + 84);
        value_1 = 0;
        result = 0;
        do {
            if (*(uint64 *)((char *)pointer_1 - 76) && *(uint64 *)((char *)pointer_1 - 44) == arg_1) {
                value_2 = (uint32)result;
                result = (uint32)(result + 1);
                value_2 *= 5;
                value_3 = *((uint32 *)pointer_1 - 1);
                value_4 = *pointer_1;
                *(uint64 *)(arg_2 + 4 * value_2) = *(uint64 *)((char *)pointer_1 - 12);
                *(uint32 *)(arg_2 + 4 * value_2 + 8) = value_3;
                *(uint64 *)(arg_2 + 4 * value_2 + 12) = value_4;
            }
            if (value_1 > 0xBE)
                break;
            ++value_1;
            pointer_1 += 13;
        } while ((uint32)result < arg_3);
    }
    return result;
}

extern _UNKNOWN inside_ff47f;

// Resets the active count and starts aging the pose tree records. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 age_pose_tree_records(void) {
    LOW32(peds_block_3ed130) = 0;
    if (!peds_long_3ed128)
        continue_at(inside_ff47f);
    return (int64)expire_pose_tree_records();
}

// Counts live tree records and frees those whose lifetime ran out. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
uint8 *expire_pose_tree_records() {
    int64 value_1;
    uint64 value_2;
    int value_3;
    uint8 *result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    result = (uint8 *)(value_1 + 92);
    value_2 = -1;
    do {
        if (*(uint64 *)(result - 84)) {
            value_3 = *result;
            LOW32(peds_block_3ed130) = value_3 + peds_block_3ed130;
            if (!value_3)
                *(uint64 *)(result - 52) = 0;
        }
        ++value_2;
        result += 104;
    } while (value_2 < 0xBF);
    return result;
}

// Returns the number of active pose tree records.
int64 get_active_pose_tree_count(void) {
    return peds_block_3ed130;
}

// Sets the changed bit on a pose tree and returns it.
int64 mark_pose_tree_changed(int64 arg_1, int64 *pointer_1) {
    int64 result;

    result = *pointer_1;
    _InterlockedOr16((volatile int16 *)(*pointer_1 + 22), 0x80u);
    return result;
}

// Empty function.
void ignore_pose_tree_event(void) {
    ;
}

// Detour that substitutes recorded pose data into the game's tree evaluation.
uint64 detour_pose_tree_evaluation(int64 arg_1, int64 ***pointer_1) {
    uint64 result, value_1, value_5, value_8, value_10, value_14, value_28, value_29, value_33;
    int64 value_2, value_3, value_4, value_6, value_11, value_12, value_15, value_16, value_17, value_18, value_19, value_20, value_21,
        value_22;
    int64 value_23, value_24, value_25, value_26, value_30, value_31, value_32, value_34, value_35;
    bool value_7, value_9;
    int memcmp_2, value_27;
    uint32 value_13, value_36;
    int64 *pointer_2;
    uint16 *pointer_3;

    if (*(uint64 *)result) {
        value_1 = AT(uint64, arg_1, 40);
        if (value_1) {
            result = (uint64)*pointer_1;
            pointer_2 = **pointer_1;
            value_2 = *pointer_2;
            if (*pointer_2) {
                value_3 = pointer_2[1];
                if ((uint64)(value_3 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_3 & 7) == 0) {
                    value_4 = AT(uint64, result, 8);
                    result = value_4 - 0x10000;
                    if ((uint64)(value_4 - 0x10000) < 0x7FFFFFFF0000LL) {
                        result = value_4 & 7;
                        if ((value_4 & 7) == 0) {
                            memcpy_import();
                            result = (uint32)value_34;
                            if ((uint32)value_34) {
                                value_32 = value_2;
                                value_33 = value_1;
                                value_5 = 32;
                                if ((uint32)value_34 < 0x20)
                                    value_5 = (uint32)value_34;
                                value_6 = value_4 + 16;
                                value_7 = 1;
                                value_8 = 1;
                                do {
                                    memcpy_import();
                                    if ((uint64)(value_34 - 0x10000) < 0x7FFFFFFF0000LL && (value_34 & 7) == 0) {
                                        memcpy_import();
                                        result = value_33;
                                        if (value_34 == value_33)
                                            break;
                                    }
                                    value_7 = value_8 < value_5;
                                    value_6 += 8;
                                    result = value_8 - value_5 + 1;
                                    ++value_8;
                                } while (result != 1);
                                value_9 = !value_7;
                                value_10 = value_33;
                                if (!value_9) {
                                    memcpy_import();
                                    memcpy_import();
                                    if (AT(uint32, arg_1, 64) && (memcmp_2 = memcmp(), value_11 = arg_1, !memcmp_2)) {
                                        value_13 = AT(uint32, arg_1, 64);
                                    } else {
                                        memcpy_import();
                                        value_12 = (uint32)value_35;
                                        value_13 = 0;
                                        if ((uint32)(value_35 - 1) <= 0x3F) {
                                            value_14 = value_33 + 24;
                                            value_13 = 0;
                                            while (1) {
                                                memcpy_import();
                                                if ((uint64)(value_35 - 0x10000) >= 0x7FFFFFFF0000LL || (value_35 & 7) != 0)
                                                    break;
                                                memcpy_import();
                                                value_13 += (uint16)value_35;
                                                value_14 += 8LL;
                                                if (!--value_12)
                                                    goto LABEL_27;
                                            }
                                            value_13 = 0;
                                        }
                                    LABEL_27:
                                        memcpy_import();
                                        value_15 = (uint32)value_35;
                                        memcpy_import();
                                        memcpy_import();
                                        value_16 = value_35;
                                        result = arg_1;
                                        AT(uint32, arg_1, 76) = 0;
                                        AT(uint32, arg_1, 64) = 0;
                                        if (value_13 - 1025 < 0xFFFFFC00 || (uint32)value_35 > 0x2000 ||
                                            (int)value_35 - 32 > (uint32)0x1FFDFLL || (uint64)(value_35 - 0x10000) >= 0x7FFFFFFF0000LL) {
                                            atomic_increment((uint32 *)&peds_block_3ed130 + 3);
                                            return result;
                                        }
                                        value_17 = 0x100010001LL * ((uint16)(((uint32)value_35 >> 2) + 32760) | 0x8000LL);
                                        value_18 = value_13 & 3;
                                        if ((uint64)value_13 - 1 >= 3) {
                                            value_20 = 0;
                                            value_19 = 0;
                                            do {
                                                value_21 = AT(uint64, arg_1, 96);
                                                AT(uint64, value_21, value_20) = value_17;
                                                *(uint16 *)(value_21 + value_20 + 8) = 0;
                                                value_22 = AT(uint64, arg_1, 96);
                                                *(uint64 *)(value_22 + value_20 + 10) = value_17;
                                                *(uint16 *)(value_22 + value_20 + 18) = 0;
                                                value_23 = AT(uint64, arg_1, 96);
                                                *(uint64 *)(value_23 + value_20 + 20) = value_17;
                                                *(uint16 *)(value_23 + value_20 + 28) = 0;
                                                value_24 = AT(uint64, arg_1, 96);
                                                *(uint64 *)(value_24 + value_20 + 30) = value_17;
                                                *(uint16 *)(value_24 + value_20 + 38) = 0;
                                                value_19 += 4;
                                                value_20 += 40;
                                            } while ((value_13 & 0x7FFFFFFC) != value_19);
                                        } else {
                                            value_19 = 0;
                                        }
                                        if ((value_13 & 3) != 0) {
                                            value_25 = 10 * value_19;
                                            do {
                                                value_26 = AT(uint64, arg_1, 96);
                                                AT(uint64, value_26, value_25) = value_17;
                                                *(uint16 *)(value_26 + value_25 + 8) = 0;
                                                value_25 += 10;
                                                --value_18;
                                            } while (value_18);
                                        }
                                        if ((uint32)value_35) {
                                            do {
                                                memcpy_import();
                                                value_27 = 0;
                                                if (*((uint32 *)&peds_block_3ed0f0 + 2) == HIGH32(value_35) ||
                                                    (value_27 = 1, *((uint32 *)&peds_block_3ed0f0 + 3) == HIGH32(value_35)) ||
                                                    (value_27 = 2, (uint32)peds_block_3ed100 == HIGH32(value_35))) {
                                                    if (HIGH16(value_36) + 4 <= (uint32)value_35 >> 2) {
                                                        value_28 = ((long (*)())peds_block_3ed0f0)(value_33);
                                                        if ((value_28 & 1) != 0) {
                                                            value_29 = HIGH32(value_28);
                                                            if (value_13 > (uint32)value_29) {
                                                                value_30 = AT(uint64, arg_1, 96);
                                                                value_31 = 5 * value_29;
                                                                if (value_27 == 1) {
                                                                    pointer_3 = (uint16 *)(value_30 + 2 * value_31 + 2);
                                                                } else if (value_27) {
                                                                    pointer_3 = (uint16 *)(value_30 + 2 * value_31 + 4);
                                                                } else {
                                                                    pointer_3 = (uint16 *)(value_30 + 2 * value_31);
                                                                }
                                                                *pointer_3 = HIGH16(value_36);
                                                                ++AT(uint32, arg_1, 76);
                                                            }
                                                        }
                                                    }
                                                }
                                                value_16 += 12;
                                                --value_15;
                                            } while (value_15);
                                        }
                                        memcpy_import();
                                        value_11 = arg_1;
                                        AT(uint32, arg_1, 64) = value_13;
                                        value_10 = value_33;
                                        value_2 = value_32;
                                    }
                                    atomic_increment((uint32 *)&peds_block_3ed130 + 1);
                                    atomic_increment((volatile int32 *)(value_11 + 80));
                                    return ((long (*)())peds_long_3ed120)(value_10, value_2, AT(uint64, value_11, 96), value_13);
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

// Probably: returns zero.
int64 return_zero_pose_stub(void) {
    return 0;
}

// Checks an unfinished creation and returns done, failed or still waiting.
int64 poll_pending_object_build(int64 arg_1, uint64 *pointer_1) {
    int release_reference_get_state_2;
    uint32 value_1;
    uint64 value_2, value_3;

    release_reference_get_state_2 = release_reference_get_state((int *)arg_1, (int64)&script_threads_block_47a1c8 + 8);
    value_1 = 0;
    if ((uint32)(release_reference_get_state_2 - 8) >= 0xFFFFFFFD) {
        value_2 = *((uint64 *)&block_47a1f8 + 1);
        value_3 = block_47a1f8;
        *pointer_1 = block_47a1f8;
        pointer_1[1] = value_2;
        if (release_reference_get_state_2 != 5 || *((uint64 *)&script_threads_block_47a1e8 + 1) || JOIN128(value_3, value_2) == 0) {
            *(uint128 *)pointer_1 = 0;
            DWORD1(script_threads_block_47a1c8) = 6;
            return 2;
        } else {
            ++*((uint64 *)&script_threads_block_47a208 + 1);
            return 1;
        }
    }
    return value_1;
}

// Makes a ped and keeps a reference for a later build.
char start_ped_creation_10ecf0(int64 arg_1, int64 arg_2, int64 arg_3, double amount_1) {
    int64 ped;
    uint8 buffer_1[24];

    ped = make_ped_for_creation(arg_1, arg_2, buffer_1, *(float *)&amount_1);
    if (ped) {
        *(uint64 *)&block_47a1b8 = ped;
        if ((uint64)(ped - 0x10000) >> 16 > 0x7FFFFFFE || (ped & 3) != 0) {
            DWORD1(script_threads_block_47a1c8) = 4;
        } else {
            if (hold_script_object_reference(ped, arg_3)) {
                HIGH32(block_47a1b8) = AT(uint32, arg_3, 8);
                return 1;
            }
            DWORD1(script_threads_block_47a1c8) = 5;
        }
    }
    return 0;
}

// Resolves the ped maker and returns the new ped handle.
int64 make_ped_for_creation(int64 object_creation, int64 arg_1, int64 arg_2, float amount_1) {
    uint32 object_creation_2;
    int64 object_creation_3;

    object_creation_2 = begin_object_creation(0x50C400F33D4A0D55LL, (uint128 *)arg_2);
    if (!object_creation_2)
        return 0;
    object_creation_3 = object_creation_2;
    memcpy_import();
    memcpy_import();
    begin_native_call_context(0x84FAC91ED5FE7B56LL);
    add_native_call_argument(object_creation);
    add_native_call_argument(0);
    add_native_call_argument(0);
    add_native_call_argument(0);
    add_native_call_argument(1);
    add_native_call_argument(0);
    add_native_call_argument(1);
    add_native_call_argument(0);
    add_native_call_argument(0);
    add_native_call_argument(4279174147LL);
    add_native_call_argument(1);
    add_native_call_argument(0);
    add_native_call_argument(0);
    add_native_call_argument(object_creation_3);
    return *(uint64 *)run_prepared_native_handler();
}

// Creates a ped in one go and returns its reference.
char create_ped_directly(int64 arg_1, int64 arg_2, int64 *pointer_1, double amount_1) {
    int64 ped, object_creation, object_creation_2;

    ped = make_ped_for_creation(arg_1, arg_2, pointer_1, *(float *)&amount_1);
    if (DWORD1(script_threads_block_47a1c8) || !finish_object_creation(ped, pointer_1))
        return 0;
    object_creation = *pointer_1;
    object_creation_2 = pointer_1[1];
    begin_native_call_context(0x37B27ED0E86B4B03LL);
    add_native_call_argument(object_creation);
    add_native_call_argument(object_creation_2);
    add_native_call_argument(1);
    run_prepared_native_handler();
    return 1;
}

// Spawns a ped, deferring its build when many are requested in quick succession.
int64 create_ped_in_steps(int64 arg_1, float *pointer_1, uint128 *pointer_2, float amount_1) {
    uint32 value_1, object_creation_2;
    bool value_2;
    int value_3, value_4, value_5, value_6;
    int64 ped_build_slot_2;
    float amount_2, amount_3, amount_4;
    int128 object_creation;
    int128 *ped_build_slot;
    int128 *run_prepared_native_handler_2;

    amount_4 = amount_1;
    value_1 = (uint32)pointer_1;
    value_2 = (uint64)(get_frame_count() - peds_long_47a290) < 0x2E;
    value_3 = 1;
    if (value_2)
        value_3 = peds_int_47a298 + 1;
    peds_int_47a298 = value_3;
    peds_long_47a290 = get_frame_count();
    if (peds_long_47a4f0[0] != arg_1 && peds_long_47a4f8 != arg_1 && peds_long_47a500 != arg_1 && peds_long_47a508 != arg_1 &&
        peds_long_47a510 != arg_1 && peds_long_47a518 != arg_1 && peds_long_47a520 != arg_1 && peds_long_47a528 != arg_1 &&
        peds_long_47a530 != arg_1 && peds_long_47a538 != arg_1 && peds_long_47a540 != arg_1 && peds_long_47a548 != arg_1) {
        value_4 = peds_int_47a550++;
        peds_long_47a4f0[value_4 % 12] = arg_1;
    }
    object_creation = 0;
    ped_build_slot = find_ped_build_slot(arg_1);
    if (ped_build_slot) {
        ped_build_slot_2 = (int64)ped_build_slot;
        value_5 = 300;
        while (1) {
            value_6 = *(uint32 *)ped_build_slot_2;
            if (*(uint32 *)ped_build_slot_2 != 1)
                break;
            if (AT(uint64, ped_build_slot_2, 8) != arg_1)
                goto LABEL_30;
            advance_ped_build_slot(ped_build_slot_2);
            if (*(uint32 *)ped_build_slot_2 == 1 && !(uint8)peds_pointer_1fa218())
                goto LABEL_30;
            if (!--value_5) {
                value_6 = *(uint32 *)ped_build_slot_2;
                break;
            }
        }
        if (value_6 == 2 && AT(uint64, ped_build_slot_2, 8) == arg_1) {
            object_creation = AT(uint128, ped_build_slot_2, 32);
            *(uint128 *)ped_build_slot_2 = 0;
            AT(uint128, ped_build_slot_2, 16) = 0;
            AT(uint128, ped_build_slot_2, 32) = 0;
            begin_native_call_context(0xD1F0E9882BD42914LL);
            add_native_call_argument(object_creation);
            add_native_call_argument(*((int64 *)&object_creation + 1));
            run_prepared_native_handler_2 = run_prepared_native_handler();
            if (run_prepared_native_handler_2) {
                if (*(uint32 *)run_prepared_native_handler_2) {
                    memcpy_import();
                    memcpy_import();
                    begin_native_call_context(0x53E25C7ADC65CCAELL);
                    add_native_call_argument(object_creation);
                    add_native_call_argument(*((int64 *)&object_creation + 1));
                    add_native_call_argument(0);
                    add_native_call_argument(0);
                    add_native_call_argument(0);
                    add_native_call_argument(0);
                    add_native_call_argument(0);
                    add_native_call_argument(object_creation_2);
                    run_prepared_native_handler();
                    amount_3 = amount_4;
                    memcpy_import();
                    begin_native_call_context(0xBA3B9AE430D463F9LL);
                    add_native_call_argument(object_creation);
                    add_native_call_argument(*((int64 *)&object_creation + 1));
                    add_native_call_argument(object_creation_2);
                    run_prepared_native_handler();
                    begin_native_call_context(0x294E68AB82610485LL);
                    add_native_call_argument(object_creation);
                    add_native_call_argument(*((int64 *)&object_creation + 1));
                    add_native_call_argument(0);
                    run_prepared_native_handler();
                    begin_native_call_context(0x37B27ED0E86B4B03LL);
                    add_native_call_argument(object_creation);
                    add_native_call_argument(*((int64 *)&object_creation + 1));
                    add_native_call_argument(1);
                    run_prepared_native_handler();
                    LOW32(peds_long_47a2a0) = peds_long_47a2a0 + 1;
                    queue_ped_build(pointer_1, AS_DOUBLE((uint64)LOW32(amount_4)));
                    peds_pointer_1fa218();
                    LOW8(value_1) = 1;
                    goto LABEL_49;
                }
            }
        }
    }
LABEL_30:
    queue_ped_build(pointer_1, 0.0);
    if (!(uint8)peds_data_1fa200(arg_1, pointer_1, &object_creation, amount_4)) {
        if (peds_long_47a4f0[0] == arg_1) {
            peds_long_47a4f0[0] = 0;
            if (peds_long_47a4f8 != arg_1) {
            LABEL_37:
                if (peds_long_47a500 != arg_1)
                    goto LABEL_38;
                goto LABEL_52;
            }
        } else if (peds_long_47a4f8 != arg_1) {
            goto LABEL_37;
        }
        peds_long_47a4f8 = 0;
        if (peds_long_47a500 != arg_1) {
        LABEL_38:
            if (peds_long_47a508 != arg_1)
                goto LABEL_39;
            goto LABEL_53;
        }
    LABEL_52:
        peds_long_47a500 = 0;
        if (peds_long_47a508 != arg_1) {
        LABEL_39:
            if (peds_long_47a510 != arg_1)
                goto LABEL_40;
            goto LABEL_54;
        }
    LABEL_53:
        peds_long_47a508 = 0;
        if (peds_long_47a510 != arg_1) {
        LABEL_40:
            if (peds_long_47a518 != arg_1)
                goto LABEL_41;
            goto LABEL_55;
        }
    LABEL_54:
        peds_long_47a510 = 0;
        if (peds_long_47a518 != arg_1) {
        LABEL_41:
            if (peds_long_47a520 != arg_1)
                goto LABEL_42;
            goto LABEL_56;
        }
    LABEL_55:
        peds_long_47a518 = 0;
        if (peds_long_47a520 != arg_1) {
        LABEL_42:
            if (peds_long_47a528 != arg_1)
                goto LABEL_43;
            goto LABEL_57;
        }
    LABEL_56:
        peds_long_47a520 = 0;
        if (peds_long_47a528 != arg_1) {
        LABEL_43:
            if (peds_long_47a530 != arg_1)
                goto LABEL_44;
            goto LABEL_58;
        }
    LABEL_57:
        peds_long_47a528 = 0;
        if (peds_long_47a530 != arg_1) {
        LABEL_44:
            if (peds_long_47a538 != arg_1)
                goto LABEL_45;
            goto LABEL_59;
        }
    LABEL_58:
        peds_long_47a530 = 0;
        if (peds_long_47a538 != arg_1) {
        LABEL_45:
            if (peds_long_47a540 != arg_1)
                goto LABEL_46;
            goto LABEL_60;
        }
    LABEL_59:
        peds_long_47a538 = 0;
        if (peds_long_47a540 != arg_1) {
        LABEL_46:
            if (peds_long_47a548 != arg_1) {
            LABEL_48:
                value_1 = 0;
                goto LABEL_49;
            }
        LABEL_47:
            peds_long_47a548 = 0;
            goto LABEL_48;
        }
    LABEL_60:
        peds_long_47a540 = 0;
        if (peds_long_47a548 != arg_1)
            goto LABEL_48;
        goto LABEL_47;
    }
    amount_4 = pointer_1[2];
    begin_native_call_context(0x6C660BB25792A0F9LL);
    add_native_call_argument(object_creation);
    add_native_call_argument(*((int64 *)&object_creation + 1));
    add_native_call_argument(1);
    LOW8(value_1) = 1;
    if (run_prepared_native_handler()) {
        memcpy_import();
        if ((float)(amount_2 - amount_4) > *(float *)&peds_int_16c870 && *(float *)&int_16c910 > (float)(amount_2 - amount_4)) {
            *(float *)&peds_int_47a558 = amount_2 - amount_4;
            peds_byte_47a554 = 1;
        }
    }
LABEL_49:
    peds_long_47a290 = get_frame_count();
    *pointer_2 = object_creation;
    return value_1;
}

// Places a ped awaiting its build in a free slot when spawns come fast.
double queue_ped_build(int64 arg_1, double amount_1) {
    int value_1, value_4;
    int64 i, value_2, value_3;
    int128 *pointer_1;

    if (peds_int_47a298 >= 6 && peds_byte_47a554 == 1) {
        value_3 = *(uint64 *)arg_1;
        *(uint64 *)&amount_1 = AT(uint32, arg_1, 8);
        *(float *)&amount_1 = *(float *)&amount_1 + *(float *)&peds_int_16c6ac;
        value_4 = LOW32(amount_1);
        value_1 = 0;
        for (i = 0; i != 12; ++i) {
            value_2 = peds_long_47a4f0[i];
            if (!value_2 || find_ped_build_slot(peds_long_47a4f0[i]))
                continue;
            if (value_1 == 4)
                return amount_1;
            amount_1 = 0.0;
            if ((uint32)peds_pointer_1fa220() < 0x11)
                return amount_1;
            ++value_1;
            pointer_1 = &peds_block_47a2b0;
            if ((uint32)peds_block_47a2b0) {
                pointer_1 = &peds_block_47a2e0;
                if ((uint32)peds_block_47a2e0) {
                    pointer_1 = &peds_block_47a310;
                    if ((uint32)peds_block_47a310) {
                        pointer_1 = &peds_block_47a340;
                        if ((uint32)peds_block_47a340) {
                            pointer_1 = &peds_block_47a370;
                            if ((uint32)peds_block_47a370) {
                                pointer_1 = &peds_block_47a3a0;
                                if ((uint32)peds_block_47a3a0) {
                                    pointer_1 = &peds_block_47a3d0;
                                    if ((uint32)peds_block_47a3d0) {
                                        pointer_1 = &peds_block_47a400;
                                        if ((uint32)peds_block_47a400) {
                                            pointer_1 = &peds_block_47a430;
                                            if ((uint32)peds_block_47a430) {
                                                pointer_1 = &peds_block_47a460;
                                                if ((uint32)peds_block_47a460) {
                                                    pointer_1 = &peds_block_47a490;
                                                    if ((uint32)peds_block_47a490) {
                                                        pointer_1 = &peds_block_47a4c0;
                                                        if ((uint32)peds_block_47a4c0)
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
                }
            }
            *(uint64 *)pointer_1 = 1;
            *((uint64 *)pointer_1 + 1) = value_2;
            pointer_1[1] = 0;
            pointer_1[2] = 0;
            amount_1 = 0.0;
            if (peds_pointer_1fa208(value_2, &value_3, (int64)(pointer_1 + 1), 0.0))
                continue;
            amount_1 = 0.0;
            pointer_1[2] = 0;
            pointer_1[1] = 0;
            *pointer_1 = 0;
            if (peds_long_47a4f0[0] == value_2) {
                peds_long_47a4f0[0] = 0;
                if (peds_long_47a4f8 != value_2) {
                LABEL_24:
                    if (peds_long_47a500 != value_2)
                        goto LABEL_25;
                    goto LABEL_37;
                }
            } else if (peds_long_47a4f8 != value_2) {
                goto LABEL_24;
            }
            peds_long_47a4f8 = 0;
            if (peds_long_47a500 != value_2) {
            LABEL_25:
                if (peds_long_47a508 != value_2)
                    goto LABEL_26;
                goto LABEL_38;
            }
        LABEL_37:
            peds_long_47a500 = 0;
            if (peds_long_47a508 != value_2) {
            LABEL_26:
                if (peds_long_47a510 != value_2)
                    goto LABEL_27;
                goto LABEL_39;
            }
        LABEL_38:
            peds_long_47a508 = 0;
            if (peds_long_47a510 != value_2) {
            LABEL_27:
                if (peds_long_47a518 != value_2)
                    goto LABEL_28;
                goto LABEL_40;
            }
        LABEL_39:
            peds_long_47a510 = 0;
            if (peds_long_47a518 != value_2) {
            LABEL_28:
                if (peds_long_47a520 != value_2)
                    goto LABEL_29;
                goto LABEL_41;
            }
        LABEL_40:
            peds_long_47a518 = 0;
            if (peds_long_47a520 != value_2) {
            LABEL_29:
                if (peds_long_47a528 != value_2)
                    goto LABEL_30;
                goto LABEL_42;
            }
        LABEL_41:
            peds_long_47a520 = 0;
            if (peds_long_47a528 != value_2) {
            LABEL_30:
                if (peds_long_47a530 != value_2)
                    goto LABEL_31;
                goto LABEL_43;
            }
        LABEL_42:
            peds_long_47a528 = 0;
            if (peds_long_47a530 != value_2) {
            LABEL_31:
                if (peds_long_47a538 != value_2)
                    goto LABEL_32;
                goto LABEL_44;
            }
        LABEL_43:
            peds_long_47a530 = 0;
            if (peds_long_47a538 != value_2) {
            LABEL_32:
                if (peds_long_47a540 != value_2)
                    goto LABEL_33;
                goto LABEL_45;
            }
        LABEL_44:
            peds_long_47a538 = 0;
            if (peds_long_47a540 != value_2) {
            LABEL_33:
                if (peds_long_47a548 == value_2)
                    goto LABEL_46;
                continue;
            }
        LABEL_45:
            peds_long_47a540 = 0;
            if (peds_long_47a548 == value_2)
            LABEL_46:
                peds_long_47a548 = 0;
        }
    }
    return amount_1;
}

// Each tick works through the twelve pending ped slots.
int64 advance_pending_ped_builds() {
    uint64 frame_count;
    int value_1;
    int64 i, result;
    int128 *pointer_1;
    int128 *run_prepared_native_handler_2;

    frame_count = get_frame_count() - peds_long_47a290;
    value_1 = 0;
    pointer_1 = peds_block_47a2b0;
    for (i = 0;; pointer_1 = &peds_block_47a2b0[i]) {
        advance_ped_build_slot(pointer_1);
        result = LOW32(peds_block_47a2b0[i]);
        if (frame_count >= 0x2E)
            break;
        value_1 -= ((uint32)result == 0) - 1;
        i += 3;
        if (i == 36) {
            HIGH32(peds_long_47a2a0) = value_1;
            return result;
        }
    LABEL_4:;
    }
    if ((uint32)result == 2) {
        begin_native_call_context(0xD1F0E9882BD42914LL);
        add_native_call_argument(*((uint64 *)pointer_1 + 4));
        add_native_call_argument(*((uint64 *)pointer_1 + 5));
        run_prepared_native_handler_2 = run_prepared_native_handler();
        if (run_prepared_native_handler_2 && *(uint32 *)run_prepared_native_handler_2) {
            begin_native_call_context(0xF7D1A79123E63D77LL);
            add_native_call_argument(*((uint64 *)pointer_1 + 4));
            add_native_call_argument(*((uint64 *)pointer_1 + 5));
            add_native_call_argument(1);
            add_native_call_argument(1);
            run_prepared_native_handler();
            begin_native_call_context(0x42E65B68B32C7387LL);
            add_native_call_argument((int64)(pointer_1 + 2));
            run_prepared_native_handler();
            ++peds_int_47a2a8;
        }
        pointer_1[2] = 0;
        pointer_1[1] = 0;
        *pointer_1 = 0;
        LOW32(result) = 0;
    }
    value_1 -= ((uint32)result == 0) - 1;
    i += 3;
    if (i != 36)
        goto LABEL_4;
    HIGH32(peds_long_47a2a0) = value_1;
    result = memset();
    peds_int_47a298 = 0;
    return result;
}

// Runs the next step of one pending ped and frees the slot when done.
int64 advance_ped_build_slot(int64 arg_1) {
    int64 result;

    if (*(uint32 *)arg_1 == 1) {
        result = peds_data_1fa210(arg_1 + 16, arg_1 + 32);
        if ((uint32)result) {
            if ((uint32)result != 2) {
                *(uint32 *)arg_1 = 2;
                begin_native_call_context(0x294E68AB82610485LL);
                add_native_call_argument(AT(uint64, arg_1, 32));
                add_native_call_argument(AT(uint64, arg_1, 40));
                add_native_call_argument(1);
                return (int64)run_prepared_native_handler();
            }
            result = AT(uint64, arg_1, 8);
            if (peds_long_47a4f0 == result) {
                peds_long_47a4f0[0] = 0;
                if (peds_long_47a4f8 != result) {
                LABEL_6:
                    if (peds_long_47a500 != result)
                        goto LABEL_7;
                    goto LABEL_22;
                }
            } else if (peds_long_47a4f8 != result) {
                goto LABEL_6;
            }
            peds_long_47a4f8 = 0;
            if (peds_long_47a500 != result) {
            LABEL_7:
                if (peds_long_47a508 != result)
                    goto LABEL_8;
                goto LABEL_23;
            }
        LABEL_22:
            peds_long_47a500 = 0;
            if (peds_long_47a508 != result) {
            LABEL_8:
                if (peds_long_47a510 != result)
                    goto LABEL_9;
                goto LABEL_24;
            }
        LABEL_23:
            peds_long_47a508 = 0;
            if (peds_long_47a510 != result) {
            LABEL_9:
                if (peds_long_47a518 != result)
                    goto LABEL_10;
                goto LABEL_25;
            }
        LABEL_24:
            peds_long_47a510 = 0;
            if (peds_long_47a518 != result) {
            LABEL_10:
                if (peds_long_47a520 != result)
                    goto LABEL_11;
                goto LABEL_26;
            }
        LABEL_25:
            peds_long_47a518 = 0;
            if (peds_long_47a520 != result) {
            LABEL_11:
                if (peds_long_47a528 != result)
                    goto LABEL_12;
                goto LABEL_27;
            }
        LABEL_26:
            peds_long_47a520 = 0;
            if (peds_long_47a528 != result) {
            LABEL_12:
                if (peds_long_47a530 != result)
                    goto LABEL_13;
                goto LABEL_28;
            }
        LABEL_27:
            peds_long_47a528 = 0;
            if (peds_long_47a530 != result) {
            LABEL_13:
                if (peds_long_47a538 != result)
                    goto LABEL_14;
                goto LABEL_29;
            }
        LABEL_28:
            peds_long_47a530 = 0;
            if (peds_long_47a538 != result) {
            LABEL_14:
                if (peds_long_47a540 != result)
                    goto LABEL_15;
                goto LABEL_30;
            }
        LABEL_29:
            peds_long_47a538 = 0;
            if (peds_long_47a540 != result) {
            LABEL_15:
                if (peds_long_47a548 != result) {
                LABEL_17:
                    AT(uint128, arg_1, 32) = 0;
                    AT(uint128, arg_1, 16) = 0;
                    *(uint128 *)arg_1 = 0;
                    return result;
                }
            LABEL_16:
                peds_long_47a548 = 0;
                goto LABEL_17;
            }
        LABEL_30:
            peds_long_47a540 = 0;
            if (peds_long_47a548 != result)
                goto LABEL_17;
            goto LABEL_16;
        }
    }
    return result;
}

// Returns the stored pending build counters.
int64 get_pending_ped_counts(void) {
    return peds_long_47a2a0;
}

// Stores the build functions and clears all slots.
int64 init_ped_build_queue(int64 (**pointer_1)()) {
    int128 wide_1;
    int64 result;
    int64 (**value_1)();

    value_1 = (int64(**)()) & peds_data_1fa228;
    if (pointer_1)
        value_1 = pointer_1;
    ((long *)peds_pointer_1fa220)[0] = value_1[4];
    wide_1 = *(uint128 *)value_1;
    peds_data_1fa210 = *((uint128 *)value_1 + 1);
    peds_data_1fa200 = wide_1;
    peds_block_47a2b0[0] = 0;
    peds_block_47a2c0 = 0;
    peds_block_47a2d0 = 0;
    peds_block_47a2e0 = 0;
    peds_block_47a2f0 = 0;
    peds_block_47a300 = 0;
    peds_block_47a310 = 0;
    peds_block_47a320 = 0;
    peds_block_47a330 = 0;
    peds_block_47a340 = 0;
    peds_block_47a350 = 0;
    peds_block_47a360 = 0;
    peds_block_47a370 = 0;
    peds_block_47a380 = 0;
    peds_block_47a390 = 0;
    peds_block_47a3c0 = 0;
    peds_block_47a3b0 = 0;
    peds_block_47a3a0 = 0;
    peds_block_47a3d0 = 0;
    peds_block_47a3e0 = 0;
    peds_block_47a3f0 = 0;
    peds_block_47a400 = 0;
    peds_block_47a410 = 0;
    peds_block_47a420 = 0;
    peds_block_47a430 = 0;
    peds_block_47a440 = 0;
    peds_block_47a450 = 0;
    peds_block_47a460 = 0;
    peds_block_47a470 = 0;
    peds_block_47a480 = 0;
    peds_block_47a490 = 0;
    peds_block_47a4a0 = 0;
    peds_block_47a4b0 = 0;
    peds_block_47a4e0 = 0;
    peds_block_47a4d0 = 0;
    peds_block_47a4c0 = 0;
    result = memset();
    peds_long_47a290 = 0;
    peds_int_47a550 = 0;
    peds_int_47a298 = 0;
    peds_byte_47a554 = 0;
    peds_long_47a2a0 = 0;
    peds_int_47a2a8 = 0;
    return result;
}

// Returns the pending slot that holds a given ped.
int128 *find_ped_build_slot(int64 arg_1) {
    if (*((uint64 *)&peds_block_47a2b0[0] + 1) == arg_1 && (uint32)(LOW32(peds_block_47a2b0[0]) - 1) < 2)
        return peds_block_47a2b0;
    if (*((uint64 *)&peds_block_47a2e0 + 1) == arg_1 && (uint32)(peds_block_47a2e0 - 1) < 2)
        return &peds_block_47a2e0;
    if (*((uint64 *)&peds_block_47a310 + 1) == arg_1 && (uint32)(peds_block_47a310 - 1) < 2)
        return &peds_block_47a310;
    if (*((uint64 *)&peds_block_47a340 + 1) == arg_1 && (uint32)(peds_block_47a340 - 1) < 2)
        return &peds_block_47a340;
    if (*((uint64 *)&peds_block_47a370 + 1) == arg_1 && (uint32)(peds_block_47a370 - 1) < 2)
        return &peds_block_47a370;
    if (*((uint64 *)&peds_block_47a3a0 + 1) == arg_1 && (uint32)(peds_block_47a3a0 - 1) < 2)
        return &peds_block_47a3a0;
    if (*((uint64 *)&peds_block_47a3d0 + 1) == arg_1 && (uint32)(peds_block_47a3d0 - 1) < 2)
        return &peds_block_47a3d0;
    if (*((uint64 *)&peds_block_47a400 + 1) == arg_1 && (uint32)(peds_block_47a400 - 1) < 2)
        return &peds_block_47a400;
    if (*((uint64 *)&peds_block_47a430 + 1) == arg_1 && (uint32)(peds_block_47a430 - 1) < 2)
        return &peds_block_47a430;
    if (*((uint64 *)&peds_block_47a460 + 1) == arg_1 && (uint32)(peds_block_47a460 - 1) < 2)
        return &peds_block_47a460;
    if (*((uint64 *)&peds_block_47a490 + 1) == arg_1 && (uint32)(peds_block_47a490 - 1) < 2)
        return &peds_block_47a490;
    if (*((uint64 *)&peds_block_47a4c0 + 1) == arg_1 && (uint32)(peds_block_47a4c0 - 1) < 2)
        return &peds_block_47a4c0;
    return 0;
}

// Schedules a test that spawns a small number of people.
int64 start_spawn_measurement(int64 arg_1, int arg_2) {
    int64 result;
    int value_1;

    if (arg_2 > 0 && !peds_byte_47a560) {
        value_1 = 8;
        if (arg_2 < 8)
            value_1 = arg_2;
        peds_int_47a564 = value_1;
        memcpy_import();
        peds_byte_47a560 = create_script_routine(run_spawn_time_measurement, 0);
    }
    nullsub_1();
    return result;
}

// Spawns people one by one and at once and logs frames and time.
char run_spawn_time_measurement(double amount_1, double amount_2, double amount_3, double amount_4) {
    int64 object_creation, object_creation_2, value_3, value_6, value_7, value_8, value_9, value_10, value_12, value_14, value_16, value_17,
        value_18, value_19;
    int64 value_21, value_22, value_25, value_27, value_28, value_30, value_31, value_32, value_34, value_35;
    int128 object_creation_3;
    int value_1, value_2, value_4, value_5, value_11, value_13, poll_pending_object_build_2, text_length_import, text_length_import_2,
        text_length_import_3, value_20, elapsed_milliseconds, value_33, value_36;
    char result;
    bool value_15, value_24;
    uint64 value_23, value_26;
    float amount_5;
    uint32 value_29;
    int64 *run_prepared_native_handler_2;
    char *text_1;
    uint8 *pointer_1;
    char *text_2;
    char *text_3;
    int *pointer_2;
    uint8 *pointer_3;
    char *text_4;
    uint128 object_creation_4[5];
    char *text_5;

    begin_native_call_context(0x6471F11FF69D8A77LL);
    run_prepared_native_handler_2 = (int64 *)run_prepared_native_handler();
    if (run_prepared_native_handler_2) {
        object_creation = *run_prepared_native_handler_2;
        object_creation_2 = run_prepared_native_handler_2[1];
        begin_native_call_context(0x6C660BB25792A0F9LL);
        add_native_call_argument(object_creation);
        add_native_call_argument(object_creation_2);
        add_native_call_argument(1);
        if (run_prepared_native_handler()) {
            memcpy_import();
            *(uint64 *)&object_creation_3 = HIGH32(value_28);
            *(float *)&object_creation_3 = *((float *)&value_28 + 1) + *(float *)&peds_int_16c6ac;
            *((float *)&value_28 + 1) = *((float *)&value_28 + 1) + *(float *)&peds_int_16c6ac;
            value_1 = 0;
            while (1) {
                elapsed_milliseconds = get_elapsed_milliseconds();
                value_2 = peds_int_47a564;
                value_33 = value_1;
                if (peds_int_47a564 > 0)
                    break;
                value_35 = 0;
            LABEL_38:
                get_elapsed_milliseconds();
                text_length_import = measure_text_length_import();
                if (peds_int_47a564 > 0) {
                    text_length_import_2 = text_length_import;
                    if (text_length_import <= 187) {
                        value_19 = 1;
                        text_3 = (char *)&peds_data_47a5d4;
                        do {
                            text_length_import_3 = measure_text_length_import();
                            if (value_19 >= peds_int_47a564)
                                break;
                            text_length_import_2 += text_length_import_3;
                            ++value_19;
                            text_3 += 48;
                        } while (text_length_import_2 < 188);
                    }
                }
                write_log_line(object_creation_4);
                value_20 = peds_int_47a564;
                if (peds_int_47a564 > 0) {
                    pointer_2 = (int *)&peds_data_47a5d4;
                    value_21 = 0;
                    do {
                        if (*pointer_2 >= 0) {
                            object_creation_3 = *(uint128 *)(pointer_2 - 5);
                            object_creation_4[0] = object_creation_3;
                            begin_native_call_context(0xF7D1A79123E63D77LL);
                            add_native_call_argument(object_creation_3);
                            add_native_call_argument(*((int64 *)&object_creation_3 + 1));
                            add_native_call_argument(1);
                            add_native_call_argument(1);
                            run_prepared_native_handler();
                            begin_native_call_context(0x42E65B68B32C7387LL);
                            add_native_call_argument(object_creation_4);
                            run_prepared_native_handler();
                            value_20 = peds_int_47a564;
                        }
                        ++value_21;
                        pointer_2 += 12;
                    } while (value_21 < value_20);
                    if (value_20 > 0) {
                        if (peds_byte_47a5d8)
                            goto LABEL_55;
                        value_22 = 1;
                        pointer_3 = &peds_data_47a608;
                        do {
                            value_23 = value_22;
                            if (value_20 == value_22)
                                break;
                            ++value_22;
                            value_24 = *pointer_3 == 0;
                            pointer_3 += 48;
                        } while (value_24);
                        if (value_23 < (uint32)value_20) {
                        LABEL_55:
                            text_4 = aMeasureOneOfTh;
                            goto LABEL_56;
                        }
                    }
                }
                wait_in_script_routine(0, *(double *)&object_creation_3);
                wait_in_script_routine(0, *(double *)&object_creation_3);
                wait_in_script_routine(0, *(double *)&object_creation_3);
                wait_in_script_routine(0, *(double *)&object_creation_3);
                wait_in_script_routine(0, *(double *)&object_creation_3);
                wait_in_script_routine(0, *(double *)&object_creation_3);
                wait_in_script_routine(0, *(double *)&object_creation_3);
                wait_in_script_routine(0, *(double *)&object_creation_3);
                wait_in_script_routine(0, *(double *)&object_creation_3);
                wait_in_script_routine(0, *(double *)&object_creation_3);
                wait_in_script_routine(0, *(double *)&object_creation_3);
                wait_in_script_routine(0, *(double *)&object_creation_3);
                wait_in_script_routine(0, *(double *)&object_creation_3);
                wait_in_script_routine(0, *(double *)&object_creation_3);
                wait_in_script_routine(0, *(double *)&object_creation_3);
                wait_in_script_routine(0, *(double *)&object_creation_3);
                wait_in_script_routine(0, *(double *)&object_creation_3);
                wait_in_script_routine(0, *(double *)&object_creation_3);
                wait_in_script_routine(0, *(double *)&object_creation_3);
                result = wait_in_script_routine(0, *(double *)&object_creation_3);
                value_1 = value_33 + 1;
                if (value_33 == 3)
                    goto LABEL_57;
            }
            value_35 = 0;
            value_3 = 0;
            while (1) {
                value_5 = value_3 + 1;
                value_34 = (uint32)value_3;
                if ((value_1 & 1) == 0)
                    value_5 = value_2;
                value_27 = value_3;
                value_6 = (int)value_3;
                value_36 = value_5;
                value_32 = value_5;
                value_31 = 48LL * (int)value_3;
                text_1 = (char *)&peds_data_47a5b0 + value_31;
                value_7 = (int)value_3;
                text_5 = (char *)&peds_data_47a5b0 + value_31;
                value_8 = 0;
                do {
                    value_9 = peds_data_47a570[value_8 + value_7];
                    *(float *)object_creation_4 = (float)(value_8 + value_34) + amount_5;
                    *(uint64 *)((char *)object_creation_4 + 4) = value_28;
                    *((uint128 *)text_1 + 2) = 0;
                    *((uint128 *)text_1 + 1) = 0;
                    *(uint128 *)text_1 = 0;
                    *((uint64 *)text_1 + 4) = -1;
                    *(uint64 *)&object_creation_3 = 0;
                    text_1[40] = start_ped_creation_10ecf0(value_9, object_creation_4, text_1, 0.0);
                    value_10 = value_6 + value_8++ + 1;
                    text_1 += 48;
                } while (value_10 < value_32);
                value_30 = value_6;
                if ((int)value_34 < value_36)
                    break;
            LABEL_8:
                LOW8(value_1) = value_33;
                value_2 = peds_int_47a564;
                value_4 = 1;
                if ((value_33 & 1) == 0)
                    value_4 = peds_int_47a564;
                value_3 = (uint32)(value_4 + value_27);
                if ((int)value_3 >= peds_int_47a564)
                    goto LABEL_38;
            }
            value_29 = value_35 + 300;
            value_26 = value_30 - value_32;
            value_11 = value_36 - value_34;
            value_31 += (int64)&peds_data_47a5b0 + 184;
            value_34 = ((uint8)value_32 - (uint8)value_30) & 3;
            value_12 = 3LL * (uint32)(16 * value_34);
            value_13 = 0;
            value_36 = value_11;
            value_32 = -(int64)((value_32 - value_30) & 0xFFFFFFFFFFFFFFFCLL);
            while (1) {
                value_14 = (int64)text_5;
                do {
                    if (AT(uint8, value_14, 40)) {
                        poll_pending_object_build_2 = poll_pending_object_build(value_14, (uint64 *)(value_14 + 16));
                        if (AT(int, value_14, 32) < 0) {
                            get_spawn_diagnostics(object_creation_4);
                            if (value_25)
                                AT(uint32, value_14, 32) = value_13;
                        }
                        if (poll_pending_object_build_2) {
                            AT(uint8, value_14, 40) = 0;
                            if (poll_pending_object_build_2 == 1)
                                AT(uint32, value_14, 36) = value_13;
                        }
                    }
                    value_14 += 48;
                    --value_11;
                } while (value_11);
                if (value_26 <= 0xFFFFFFFFFFFFFFFCLL)
                    break;
                value_15 = 0;
                value_16 = value_30;
                value_11 = value_36;
                if (value_34)
                    goto LABEL_32;
            LABEL_34:
                if (!value_15)
                    goto LABEL_8;
                wait_in_script_routine(0, 0.0);
                ++value_13;
                value_35 = (uint32)(value_35 + 1);
                if (value_13 == 300) {
                    value_35 = value_29;
                    goto LABEL_8;
                }
            }
            value_17 = 0;
            pointer_1 = (uint8 *)value_31;
            value_15 = 0;
            value_11 = value_36;
            do {
                value_15 = (*pointer_1 | (uint8)(*(pointer_1 - 48) | *(pointer_1 - 96) | *(pointer_1 - 144) | value_15)) != 0;
                value_17 -= 4;
                pointer_1 += 192;
            } while (value_32 != value_17);
            value_16 = value_30 - value_17;
            if (!value_34)
                goto LABEL_34;
        LABEL_32:
            text_2 = (char *)&peds_data_47a5b0 + 48 * value_16 + 40;
            value_18 = 0;
            do {
                value_15 = ((uint8)text_2[value_18] | value_15) != 0;
                value_18 += 48;
            } while (value_12 != value_18);
            goto LABEL_34;
        }
    }
    text_4 = aMeasurePlayerN;
LABEL_56:
    result = write_log_line(text_4);
LABEL_57:
    peds_byte_47a560 = 0;
    return result;
}

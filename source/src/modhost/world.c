// ============================================================================
//  World
//  Weather, time and the surroundings.
//
//  In this file:
//    World                                        64
// ============================================================================

#include "functions.h"

// ============================================================================
//  World
// ============================================================================

// Implements worldGetNear, collecting entities near with their distances.
int64 PC_CALL get_nearby_world_entities(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_2;
    int64 value_3, value_5, person_object, person_object_2, call_game_native_2, i, value_6, value_7, value_8, value_9, value_11, value_12;
    int value_4, value_10, value_13;
    float amount_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    char *text_1;
    int64 (*value_1)(char *, int64, int64, uint64, int64, int128 *);

    value_11 = arg_4;
    if (world_byte_2a6a58 == 1) {
        value_1 = (int64 (*)(char *, int64, int64, uint64, int64, int128 *))world_long_2a6a50;
    } else {
        text_1 = aWorldgetnear;
        value_1 = (int64 (*)(char *, int64, int64, uint64, int64, int128 *))find_script_api_function(aWorldgetnear);
        world_long_2a6a50 = (int64)value_1;
        world_byte_2a6a58 = 1;
    }
    value_2 = 0;
    if (value_13 > 0 && value_11 && arg_2 && (uint8 *)arg_1 == &data_189d80 && value_1) {
        value_3 = 500;
        if (value_13 < 500)
            value_3 = (uint32)value_13;
        value_2 = 0;
        value_4 = value_1(text_1, value_3, arg_2, 0, arg_3, world_data_2a6a60);
        if (value_4 < (int)value_3)
            LOW32(value_3) = value_4;
        if ((int)value_3 > 0) {
            value_12 = (uint32)value_3;
            value_5 = 0;
            value_2 = 0;
            do {
                person_object = get_person_object_of_handle(&world_data_2a6a60[value_5]);
                if (person_object) {
                    person_object_2 = person_object;
                    wide_1 = world_data_2a6a60[value_5];
                    value_8 = 0;
                    call_game_native_2 = call_game_native(0x6C660BB25792A0F9LL, &wide_1, 3);
                    value_9 = *(uint64 *)call_game_native_2;
                    value_10 = AT(uint32, call_game_native_2, 8);
                    amount_1 = 0.0;
                    for (i = 0; i != 3; ++i)
                        amount_1 = amount_1 + (float)((float)(*((float *)&value_9 + i) - *(float *)(arg_2 + 4 * i)) *
                                                      (float)(*((float *)&value_9 + i) - *(float *)(arg_2 + 4 * i)));
                    value_6 = (int)value_2++;
                    value_6 *= 16;
                    value_7 = value_11;
                    AT(uint64, value_11, value_6) = person_object_2 + 2032;
                    *(float *)(value_7 + value_6 + 8) = amount_1;
                    *(uint32 *)(value_7 + value_6 + 12) = 0;
                }
                ++value_5;
            } while (value_5 != value_12);
        }
    }
    return value_2;
}

// Sets weather fields and hooks the native that sets weather so it can be undone.
int16 watch_script_weather(int64 arg_1) {
    int16 result;
    int64 savedregs;

    long_2d96a8 = arg_1;
    world_byte_2d96b0 = 0;
    byte_2d96b1 = 0;
    AT(uint32, arg_1, 165640744) = 3;
    AT(uint64, long_2d96a8, 165640752) = 0;
    AT(uint64, long_2d96a8, 139912000) = 0;
    add_patched_game_range(0x98F84A8u, 1u);
    add_patched_game_range(0x9DF7A28u, 0x10u);
    result = (uint16)add_patched_game_range(0x856E340u, 8u);
    savedregs = (int64)&savedregs;
    if (long_2d96a8) {
        AT(uint8, long_2d96a8, 160400552) = is_weather_watch_possible();
        result = AT(uint16, long_2d96a8, 65622337) ^ 0x8841 | AT(uint8, long_2d96a8, 65622339) ^ 0xD8;
        byte_2d96b1 = result == 0;
        if (!result && !world_byte_2d96b0) {
            world_byte_2d96b0 = 1;
            result = add_hook_listener(0x1F6A4A5A6E8B0E5LL, clear_flag_on_game_object);
            if (!(uint8)result)
                return write_log_line_cc1cc(aTheWeatherSetB);
        }
    }
    return result;
}

extern _UNKNOWN inside_5bd3c;

// Applies the police sheet changes unless the given range overlaps the game image end block. Careful: it goes on
// inside of another function, and this C does not show what it hands over; the ELF uses the exact code.
int64 apply_police_sheets_if_outside(uint64 arg_1, uint64 arg_2) {
    if (!long_2d96c0 || long_2d96c0 >= arg_2 || long_2d96c0 + 0x4000 <= arg_1)
        continue_at(inside_5bd3c);
    return apply_police_sheets(arg_1);
}

// Writes the changed police values into the game's sheets and logs conflicts.
int64 apply_police_sheets(int64 arg_1) {
    int128 player_handle, player_handle_2;
    int64 value_1, value_2, i, value_14, value_15, result, value_17, value_18, value_19, savedregs;
    uint64 value_3, value_16;
    int32 value_4, value_5;
    char change_police_sheet_value_2;
    bool value_6;
    int value_7, value_8, value_9, value_10, value_11, value_12, value_13, handle_pair;
    char *text_1;
    const char *text_2;
    uint64 *pointer_1;
    uint64 *pointer_2;
    uint64 *pointer_3;

    byte_2d9ae0 = 1;
    int_2d9ae4 = get_mod_tick_count();
    savedregs = (int64)&savedregs;
    int_2d9ae8 = get_mod_tick_count();
    *(uint64 *)&player_handle = get_player_handle();
    player_handle_2 = player_handle;
    handle_pair = resolve_handle_pair(&player_handle_2);
    text_1 = (char *)&world_data_2da990;
    value_1 = 0;
    do {
        value_19 = value_1;
        if (world_data_2da910[value_1]) {
            value_2 = 224 * value_19;
            value_3 = 0;
            do {
                value_4 = *(uint32 *)&text_1[value_3];
                value_5 = *(uint32 *)(value_3 + value_2 + long_2d96c0);
                if (value_4 != value_5) {
                    change_police_sheet_value_2 =
                        change_police_sheet_value(handle_pair, world_data_2da910[value_19], value_3, value_4, value_5);
                    if (world_int_2db710 <= 19) {
                        ++world_int_2db710;
                        text_2 = (const char *)&data_15b0c2;
                        if (!change_police_sheet_value_2)
                            text_2 = aButTheGameHadC;
                        write_log_line_cc1cc("police sheet: +%#x from %08X to %08X%s", value_3, value_4, value_5, text_2);
                    }
                }
                value_6 = value_3 < 0xD4;
                value_3 += 4LL;
            } while (value_6);
        }
        value_1 = value_19 + 1;
        text_1 += 216;
    } while (value_19 != 15);
    if (read_police_sheet(handle_pair, world_data_2d9b00)) {
        value_7 = world_int_2da900;
        if (world_int_2da900 != world_int_2db714) {
            world_int_2db714 = world_int_2da900;
            if (world_int_2da900) {
                value_8 = world_int_2d9b80;
                value_9 = world_int_2d9b84;
                value_10 = world_int_2d9c40;
                value_11 = world_int_2d9c44;
                value_12 = world_int_2d9c50;
                value_13 = world_int_2d9c54;
                goto LABEL_18;
            }
        LABEL_17:
            value_7 = 0;
            value_8 = 0;
            value_9 = 0;
            value_10 = 0;
            value_11 = 0;
            value_12 = 0;
            value_13 = 0;
        LABEL_18:
            if (world_int_2db718 <= 19) {
                ++world_int_2db718;
                write_log_line_cc1cc("police sheets: %u; the first %u/%u, %u/%u, level %08X %08X", value_7, value_8, value_9, value_10,
                                     value_11, value_12, value_13);
            }
        }
    } else {
        world_int_2da900 = 0;
        if (world_int_2db714) {
            world_int_2db714 = 0;
            goto LABEL_17;
        }
    }
    for (i = 0; i != 16; ++i) {
        value_14 = world_data_2da910[i];
        if (value_14) {
            if (!world_int_2da900)
                goto LABEL_28;
            pointer_1 = world_data_2d9b00;
            value_15 = 0;
            while (*pointer_1 != value_14) {
                ++value_15;
                ++pointer_1;
                if (world_int_2da900 == value_15)
                    goto LABEL_28;
            }
            if ((int)value_15 < 0) {
            LABEL_28:
                world_data_2da910[i] = 0;
                memset();
                memset();
            }
        }
    }
    result = (uint32)world_int_2da900;
    if (world_int_2da900) {
        value_16 = 0;
        do {
            value_17 = world_data_2d9b00[value_16];
            pointer_2 = world_data_2da910;
            value_18 = 0;
            while (*pointer_2 != value_17) {
                ++value_18;
                ++pointer_2;
                if (value_18 == 16)
                    goto LABEL_37;
            }
            if ((int)value_18 >= 0) {
            LABEL_42:
                world_data_2da910[(uint32)value_18] = value_17;
                memcpy_import();
                memcpy_import();
                result = (uint32)world_int_2da900;
                goto LABEL_43;
            }
        LABEL_37:
            pointer_3 = world_data_2da910;
            value_18 = 0;
            while (*pointer_3) {
                ++value_18;
                ++pointer_3;
                if (value_18 == 16)
                    goto LABEL_43;
            }
            if ((int)value_18 >= 0)
                goto LABEL_42;
        LABEL_43:
            ++value_16;
        } while (value_16 < (uint32)result);
        if ((uint32)result) {
            result = (uint32)int_2d9ae8;
            int_2d9ae4 = int_2d9ae8;
        }
    }
    return result;
}

// Spawns an object at a position.
int64 PC_CALL spawnObject(int64 arg_1, int64 arg_2, int64 arg_3) {
    return spawn_model_without_heading(arg_1, arg_3, AS(vec_f4, *(double *)arg_2), AS(vec_f4, AT(double, arg_2, 8)));
}

// Runs a command on the game's flow graph: start, stop, post or jump.
int64 flowRun(uint8 *pointer_1, int64 arg_1, uint32 arg_2) {
    int64 value_1, value_3, value_4, forward_to_libc_1a8_3, value_5, value_7, value_8, value_11, value_12, forward_to_libc_1a8_6, value_14;
    int value_2, strstr_2, strstr_3, forward_to_libc_1a8_2, strstr_4, story_node_state, strstr_5, value_6, forward_to_libc_1a8_4,
        story_node_state_2, forward_to_libc_1a8_5, story_node_state_3, story_node_state_4;
    uint32 append_flow_state_text_2, value_13;
    uint8 append_flow_state_text_3;
    uint64 malloc_2, malloc_3;
    uint16 value_9;
    int16 value_10;
    int128 wide_1, wide_2;
    uint8 *pointer_2;
    void *pointer_3;
    int64 *append_text_to_builder_2;
    char *story_error_text;
    int64 *append_text_to_builder_3;
    void *story_error_text_2;
    int64 *append_text_to_builder_4;
    void *story_error_text_3;
    char *story_error_text_4;
    int64 *append_text_to_builder_5;
    int64 *append_text_to_builder_6;
    char *story_error_text_5;
    int64 *pointer_4;
    void *story_error_text_6;
    int64 *append_text_to_builder_7;
    int64 *append_number_to_builder_2;
    int64 *append_text_to_builder_8;
    int64 *append_number_to_builder_3;
    int64 *append_text_to_builder_9;
    int64 *append_number_to_builder_4;
    char story_error_text_7[12];
    uint128 story_error_text_8[4];

    value_1 = arg_1;
    pointer_2 = pointer_1;
    if (!(uint8)is_on_script_thread()) {
        copy_text_to_buffer(aRefusedFlowrun, arg_1, arg_2);
        return 0;
    }
    story_error_text_8[0] = 0;
    pointer_3 = &data_15b0c2;
    if (!pointer_1)
        pointer_2 = &data_15b0c2;
    while (1) {
        value_2 = (uint8)*pointer_2;
        if (value_2 != 9 && value_2 != 32)
            break;
        ++pointer_2;
    }
    value_3 = 0;
    value_4 = 0x100000201LL;
    while ((uint8)value_2 > 0x20u || !_bittest64(&value_4, (uint8)value_2)) {
        if ((uint64)(value_3 + 1) <= 0xF)
            *((uint8 *)story_error_text_8 + value_3++) = value_2;
        LOW8(value_2) = *++pointer_2;
    }
    while ((uint8)value_2 == 32 || (uint8)value_2 == 9)
        LOW8(value_2) = *++pointer_2;
    wide_2 = 0;
    value_14 = 0;
    if (LOW8(story_error_text_8[0]) && (uint32)strstr()) {
        if ((uint32)strstr() && (uint32)strstr()) {
            strstr_2 = strstr();
            if (!strstr_2 && (!(uint8)value_2 || !(uint32)strstr())) {
                story_error_text_5 = aNoNodeArmed;
                pointer_4 = (int64 *)&wide_2;
            LABEL_57:
                append_text_to_builder(pointer_4, story_error_text_5);
                append_flow_state_text_3 = 1;
            LABEL_75:
                pointer_3 = &data_15b0c2;
                goto LABEL_76;
            }
            if ((uint32)strstr() && (uint32)strstr()) {
                if ((uint32)strstr() && (strstr_3 = strstr(), strstr_2) && strstr_3 && (uint32)strstr()) {
                    append_text_to_builder_2 = append_text_to_builder((int64 *)&wide_2, aFlowNothingDon);
                    story_error_text = aActiveFinished;
                    append_text_to_builder_3 = append_text_to_builder(append_text_to_builder_2, story_error_text_8);
                } else {
                    story_error_text = aRefusedOnPs5It;
                    append_text_to_builder_3 = (int64 *)&wide_2;
                }
            } else {
                strstr_5 = strstr();
                if ((uint8)jump_story_flow(strstr_5 == 0)) {
                    story_error_text_4 = aStopflow;
                    if (!(uint32)strstr())
                        story_error_text_4 = aStartflow;
                    append_text_to_builder_5 = append_text_to_builder((int64 *)&wide_2, story_error_text_4);
                    value_5 = value_1;
                    append_text_to_builder_6 = append_text_to_builder(append_text_to_builder_5, aDoneIsrunning);
                    story_error_text_5 = aFalse;
                    if (!(uint32)strstr())
                        story_error_text_5 = aTrue;
                    pointer_4 = append_text_to_builder_6;
                    value_1 = value_5;
                    goto LABEL_57;
                }
                append_text_to_builder_3 = (int64 *)&wide_2;
                story_error_text = (char *)get_story_error_text_110610();
            }
            append_text_to_builder(append_text_to_builder_3, story_error_text);
            append_flow_state_text_3 = 0;
            goto LABEL_75;
        }
        forward_to_libc_1a8_2 = forward_to_libc_1a8(pointer_2);
        wide_1 = 0;
        value_11 = 0;
        if (!(uint8)append_flow_state_text(&wide_1)) {
            story_error_text_3 = (void *)wide_1;
            if (!(uint64)wide_1)
                story_error_text_3 = &data_15b0c2;
            append_text_to_builder((int64 *)&wide_2, story_error_text_3);
            append_flow_state_text_3 = 0;
            goto LABEL_71;
        }
        if (!(uint32)strstr()) {
            story_error_text_2 = (void *)wide_1;
            if (!(uint64)wide_1)
                story_error_text_2 = &data_15b0c2;
            append_text_to_builder_4 = append_text_to_builder((int64 *)&wide_2, story_error_text_2);
            append_text_to_builder(append_text_to_builder_4, &data_1632a9);
        }
        strstr_4 = strstr();
        if (forward_to_libc_1a8_2 < 0)
            forward_to_libc_1a8_2 = 300;
        if (!*pointer_2)
            forward_to_libc_1a8_2 = 300;
        malloc_2 = malloc(0x4000);
        value_13 = arg_2;
        value_12 = value_1;
        forward_to_libc_1a8_5 = forward_to_libc_1a8_2;
        malloc_3 = malloc_2;
        if (malloc_2) {
            story_node_state = get_story_node_state(strstr_4 == 0, malloc_2, 0x1000u);
            forward_to_libc_1a8_3 = (uint32)forward_to_libc_1a8_2;
            if (story_node_state < forward_to_libc_1a8_2)
                forward_to_libc_1a8_3 = (uint32)story_node_state;
            forward_to_libc_1a8_6 = forward_to_libc_1a8_3;
            story_node_state_3 = story_node_state;
            if (story_node_state >= 0) {
                LOW8(story_node_state) = 1;
                story_node_state_4 = story_node_state;
                if (!strstr_4) {
                    append_text_to_builder_9 = append_text_to_builder((int64 *)&wide_2, aFinishedNodes);
                    append_number_to_builder_4 = (int64 *)append_number_to_builder(append_text_to_builder_9, (uint32)story_node_state_3);
                    append_text_to_builder(append_number_to_builder_4, &data_1632a9);
                }
                goto LABEL_60;
            }
        } else {
            story_node_state_3 = -1;
            forward_to_libc_1a8_6 = 0xFFFFFFFFLL;
        }
        story_error_text_6 = get_story_error_text_110610();
        append_text_to_builder((int64 *)&wide_2, story_error_text_6);
        story_node_state_4 = 0;
    LABEL_60:
        if ((int)forward_to_libc_1a8_6 > 0) {
            value_6 = 4095;
            if ((uint32)(forward_to_libc_1a8_6 - 1) < 0xFFFuLL)
                value_6 = forward_to_libc_1a8_6 - 1;
            value_7 = (uint32)(4 * value_6);
            value_8 = -4;
            value_9 = 0;
            value_10 = 0;
            do {
                if (value_8 != -4 && !(value_10 + 5 * ((value_9 / 5u) & 0xFFFE)))
                    append_text_to_builder((int64 *)&wide_2, &data_1632a9);
                measure_text_length_import();
                append_text_to_builder((int64 *)&wide_2, story_error_text_7);
                value_8 += 4;
                --value_10;
                ++value_9;
            } while (value_7 != value_8);
        }
        forward_to_libc_1a8_4 = forward_to_libc_1a8_5;
        story_node_state_2 = story_node_state_3;
        if (story_node_state_3 > forward_to_libc_1a8_5) {
            append_text_to_builder_7 = append_text_to_builder((int64 *)&wide_2, aListed);
            append_number_to_builder_2 = (int64 *)append_number_to_builder(append_text_to_builder_7, (int)forward_to_libc_1a8_6);
            append_text_to_builder_8 = append_text_to_builder(append_number_to_builder_2, aOf);
            append_number_to_builder_3 = (int64 *)append_number_to_builder(append_text_to_builder_8, story_node_state_2);
            append_text_to_builder(append_number_to_builder_3, aGiveALargerN);
        }
        free();
        append_flow_state_text_3 = (story_node_state_2 <= forward_to_libc_1a8_4) & story_node_state_4;
        arg_2 = value_13;
        value_1 = value_12;
        pointer_3 = &data_15b0c2;
    LABEL_71:
        free();
        goto LABEL_76;
    }
    append_flow_state_text_3 = append_flow_state_text(&wide_2);
LABEL_76:
    if ((uint64)wide_2)
        pointer_3 = (void *)wide_2;
    copy_text_to_buffer(pointer_3, value_1, arg_2);
    append_flow_state_text_2 = append_flow_state_text_3;
    free();
    return append_flow_state_text_2;
}

// Writes the flow's node counts and running state into a text.
int64 append_flow_state_text(int64 arg_1) {
    uint32 value_1, value_2;
    int story_node_state;
    int64 *append_text_to_builder_2;
    int64 *append_number_to_builder_2;
    int64 *append_text_to_builder_3;
    int64 *append_number_to_builder_3;
    int64 *append_text_to_builder_4;
    char *story_error_text;
    int64 *append_text_to_builder_5;
    int64 *append_text_to_builder_6;
    void *story_error_text_2;
    uint8 buffer_1[4];

    LOW8(value_1) = read_story_flow_state(buffer_1);
    value_2 = value_1;
    if ((uint8)value_1) {
        append_text_to_builder_2 = append_text_to_builder((int64 *)arg_1, aActiveNodes);
        append_number_to_builder_2 = (int64 *)append_number_to_builder(append_text_to_builder_2, story_node_state);
        append_text_to_builder_3 = append_text_to_builder(append_number_to_builder_2, aBusy);
        append_number_to_builder_3 = (int64 *)append_number_to_builder(append_text_to_builder_3, buffer_1[2]);
        append_text_to_builder_4 = append_text_to_builder(append_number_to_builder_3, aIsrunning);
        story_error_text = aTrue;
        if (!buffer_1[0])
            story_error_text = aFalse;
        append_text_to_builder_5 = append_text_to_builder(append_text_to_builder_4, story_error_text);
        append_text_to_builder_6 = append_text_to_builder(append_text_to_builder_5, aTicking);
        append_number_to_builder(append_text_to_builder_6, buffer_1[1]);
    } else {
        story_error_text_2 = get_story_error_text_110610();
        append_text_to_builder((int64 *)arg_1, story_error_text_2);
    }
    return value_2;
}

// Returns the state of the game's flow. Careful: this C does not know where the original gets rax from; the ELF
// uses the exact code.
int64 getFlowState(int64 arg_1) {
    int64 value_4;
    uint32 value_1;
    uint8 story_flow_state;
    int value_2, value_3;

    value_1 = 0;
    if (arg_1) {
        *(uint128 *)arg_1 = 0;
        if ((uint8)is_on_script_thread()) {
            story_flow_state = read_story_flow_state(&value_4);
            log_flow_error(aGetflowstate, story_flow_state);
            if (story_flow_state) {
                value_2 = BYTE2(value_4);
                value_3 = HIGH32(value_4);
                *(uint64 *)arg_1 = mm_cvtepu8_epi32(value_4).m128i_u64[0];
                AT(uint32, arg_1, 8) = value_2;
                AT(uint32, arg_1, 12) = value_3;
                return 1;
            }
        }
    }
    return value_1;
}

// Logs and stores the last flow error.
int64 log_flow_error(int64 arg_1, uint32 arg_2) {
    const char *story_error_text;

    if (arg_2)
        story_error_text = (const char *)&data_15b0c2;
    else
        story_error_text = (const char *)get_story_error_text_110610();
    if (*story_error_text && (uint32)strcmp())
        write_log_line_cc1cc("%s: %s", (const char *)arg_1, story_error_text);
    world_pointer_1eb6d8 = story_error_text;
    return arg_2;
}

// Starts or stops the flow.
int64 setFlowRunning(int arg_1) {
    uint32 jump_story_flow_2;

    jump_story_flow_2 = 0;
    if ((uint8)is_on_script_thread()) {
        jump_story_flow_2 = (uint8)jump_story_flow(arg_1 != 0);
        log_flow_error(aSetflowrunning, jump_story_flow_2);
    }
    return jump_story_flow_2;
}

// Lists the active nodes of the flow.
int64 getFlowActiveNodes(int64 arg_1, uint32 arg_2) {
    uint32 value_1;
    int story_node_state;

    value_1 = -1;
    story_node_state = -1;
    if ((uint8)is_on_script_thread())
        story_node_state = get_story_node_state(0, arg_1, arg_2);
    log_flow_error(aGetflowactiven, story_node_state >= 0);
    if (story_node_state >= 0)
        return (uint32)story_node_state;
    return value_1;
}

// True if a gravity value pointer is present.
bool is_gravity_available(void) {
    return *((uint64 *)get_game_setting_addresses() + 6) != 0;
}

// Sets the game's gravity to a strength within limits.
int64 PC_CALL gravitySet(int64 arg_1, double amount_1) {
    int64 value_1, value_2, value_3, value_4;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    if (*(float *)&world_int_16c548 >= *(float *)&amount_1 && arg_1 && *(float *)&amount_1 >= *(float *)&int_16c87c)
        return (uint8)apply_gravity_value(aGravityset, arg_1, *(float *)&amount_1);
    write_log_line_cc1cc(aGravitysetNeed, value_2, value_1, arg_1, value_3, value_4, *(double *)&world_long_16d368,
                         *(double *)&world_long_16d338);
    return 0;
}

// Writes the gravity on the script thread and logs it.
int64 apply_gravity_value(int64 arg_1, int64 arg_2, float amount_1) {
    uint32 value_1;
    float game_gravity;
    const char *text_1;
    char *text;

    value_1 = arg_2;
    if (!(uint8)is_on_script_thread()) {
        text = aSRefusedOffThe;
    LABEL_9:
        value_1 = 0;
        write_log_line_cc1cc(text, arg_1);
        return value_1;
    }
    game_gravity = read_game_gravity();
    if (!(uint8)write_game_gravity(AS(vec_f4, amount_1))) {
        text = aSTheGameSGravi;
        goto LABEL_9;
    }
    world_long_369860 = arg_2;
    LOW8(value_1) = 1;
    if (AS_FLOAT(AS_UINT32(game_gravity - amount_1) & block_16bde0) >= *(float *)&int_16c7c0) {
        text_1 = aTheGameSOwn;
        if (amount_1 != *(float *)&world_int_16c548)
            text_1 = (const char *)&data_15b0c2;
        LOW8(value_1) = 1;
        write_log_line_cc1cc("gravity: %.1f m/s2%s", amount_1, text_1);
    }
    return value_1;
}

extern _UNKNOWN inside_776e3;

// Resets gravity if the given owner had changed it. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 reset_gravity_of_owner(int64 arg_1) {
    double amount_1;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    if (!arg_1 || world_long_369860 != arg_1)
        continue_at(inside_776e3);
    return gravityReset(amount_1);
}

// Puts back the game's own gravity.
int64 gravityReset(double amount_1) {
    return (uint8)apply_gravity_value(aGravityreset, 0, *(float *)&world_int_16c548);
}

// Returns the game's marker object for a handle.
int64 find_map_marker_object(uint32 arg_1) {
    int64 result, value_1, value_2, value_3, savedregs;

    result = 0;
    if (arg_1) {
        savedregs = (int64)&savedregs;
        if ((*(uint64 *)0xEB69488)) {
            value_1 = *(_QWORD *)((*(uint64 *)0xEB69488));
            if (*(_QWORD *)((*(uint64 *)0xEB69488)) && *(uint32 *)((*(uint64 *)0xEB69488) + 8LL) == 336 &&
                arg_1 >> 8 < *(uint32 *)((*(uint64 *)0xEB69488) + 12LL) &&
                (value_2 = 336LL * (arg_1 >> 8), *(uint32 *)(value_1 + value_2 + 320) == arg_1)) {
                value_3 = value_2 + value_1;
                result = 0;
                if (!AT(uint8, value_3, 330))
                    return value_3;
            } else {
                return 0;
            }
        }
    }
    return result;
}

// Moves markers attached to entities.
int64 follow_entities_with_markers(double amount_1) {
    int64 value_1, result, value_2;
    int128 wide_1, wide_2;
    uint32 *pointer_1;

    pointer_1 = (uint32 *)&world_data_373010;
    value_1 = 0;
    do {
        if (*((float *)pointer_1 + 7) > *(float *)&int_16c598)
            write_marker_scale((float *)pointer_1);
        if (*((uint64 *)pointer_1 + 1) || *((uint64 *)pointer_1 + 2)) {
            if ((uint8)get_entity_position((uint64 *)pointer_1 + 1, &wide_1)) {
                value_2 = *pointer_1;
                wide_2 = wide_1;
                call_game_native(0x1DC2B631B0098B0ALL, &value_2, 3);
            } else {
                AT(uint128, pointer_1, 2) = 0;
            }
        }
        ++value_1;
        result = world_int_373008;
        pointer_1 += 12;
    } while (value_1 < world_int_373008);
    return result;
}

// Adds a map marker at a position.
int64 PC_CALL mapMarkerAdd(int64 arg_1, int64 arg_2) {
    char is_on_script_thread_2;
    int64 result;

    is_on_script_thread_2 = is_on_script_thread();
    result = 0;
    if (is_on_script_thread_2)
        return add_marker_if_room();
    return result;
}

// Adds a map marker that follows an entity.
int64 PC_CALL mapMarkerAddForEntity(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12;

    wide_2 = *(uint128 *)arg_1;
    value_1 = 0;
    if ((uint8)is_on_script_thread() && (uint8)get_entity_position(&wide_2, &wide_1))
        return (uint32)add_marker_if_room();
    return value_1;
}

// Moves a map marker.
int64 PC_CALL mapMarkerMove(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int marker_index;
    int64 value_2;
    Vec128 vector_1, vector_2, vector_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;

    value_1 = arg_1;
    vector_2 = (Vec128) * (uint64 *)arg_2;
    vector_3 = (Vec128)AT(uint64, arg_2, 8);
    marker_index = find_marker_index(arg_1);
    if (marker_index < 0)
        return 0;
    *(uint128 *)((char *)&world_data_373010 + 48 * (uint32)marker_index + 8) = 0;
    value_2 = value_1;
    vector_1 = mm_unpacklo_pd(vector_2, vector_3);
    return *(uint8 *)call_game_native(0x1DC2B631B0098B0ALL, &value_2, 3) != 0;
}

// Changes a marker's size.
int64 PC_CALL mapMarkerScale(int64 arg_1, double amount_1) {
    uint32 value_1;
    int marker_index, value_3;
    int64 value_2;

    value_1 = 0;
    if (*(float *)&amount_1 > 0.0 && *(float *)&int_16c5b0 >= *(float *)&amount_1) {
        marker_index = find_marker_index(arg_1);
        if (marker_index >= 0) {
            value_2 = 48LL * (uint32)marker_index;
            value_3 = *(uint32 *)((char *)&world_data_373010 + value_2 + 28);
            *(uint32 *)((char *)&world_data_373010 + value_2 + 28) = LOW32(amount_1);
            value_1 = 1;
            if (!(uint8)write_marker_scale((float *)((char *)&world_data_373010 + value_2))) {
                *(uint32 *)((char *)&world_data_373010 + value_2 + 28) = value_3;
                return 0;
            }
        }
    }
    return value_1;
}

extern _UNKNOWN inside_7d432;

// Stops at 256 markers, else creates one. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
int64 add_marker_if_room(void) {
    int64 value_1, value_3, value_4;
    uint32 value_2;
    uint128 *pointer_1;
    int128 *pointer_2;

    // Never set in the original either: leftovers of the registers.
    pointer_1 = 0;
    value_1 = 0;
    memset_zero(pointer_2);
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    if (world_int_373008 == 256)
        continue_at(inside_7d432);
    return create_map_marker_entry(pointer_2, value_2, pointer_1, value_1, value_3, value_4);
}

// Creates a marker through a native and records it.
int64 create_map_marker_entry(int128 *pointer_1, uint32 arg_1, uint128 *pointer_2, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, result, value_2, value_3;
    int128 wide_1;
    uint8 buffer_1[20];

    value_1 = 2244253819LL;
    if (arg_1)
        value_1 = arg_1;
    value_3 = value_1;
    wide_1 = *pointer_1;
    result = *(uint32 *)call_game_native(0x9692FFDAAB262ACLL, &value_3, 3);
    if ((uint32)result) {
        *(uint128 *)&buffer_1[4] = *pointer_2;
        value_2 = world_int_373008++;
        value_2 *= 48;
        *(uint32 *)((char *)&world_data_373010 + value_2) = result;
        *(uint128 *)((char *)&world_data_373010 + value_2 + 4) = *(uint128 *)buffer_1;
        *(uint32 *)((char *)&world_data_373010 + value_2 + 20) = *(uint32 *)&buffer_1[16];
        *(uint64 *)((char *)&world_data_373010 + value_2 + 24) = 0;
        *(uint128 *)((char *)&world_data_373010 + value_2 + 32) = 0;
    }
    return result;
}

// Returns the list index of an own marker.
int64 find_marker_index(int arg_1) {
    uint32 value_1;
    int64 value_2;
    uint32 *pointer_1;

    value_1 = -1;
    if (arg_1 && (uint8)is_on_script_thread() && world_int_373008 > 0) {
        pointer_1 = &world_data_373010;
        value_2 = 0;
        while (*pointer_1 != arg_1) {
            if ((uint8)is_on_script_thread()) {
                ++value_2;
                pointer_1 += 12;
                if (value_2 < world_int_373008)
                    continue;
            }
            return value_1;
        }
        return (uint32)value_2;
    }
    return value_1;
}

// Deletes a marker and closes the gap in the list.
int64 remove_map_marker(uint32 arg_1) {
    int marker_index;
    uint32 marker_index_2;
    int64 result, value_1, value_2, value_3;
    int128 wide_1, wide_2;
    uint64 buffer_1[3];

    marker_index = find_marker_index(arg_1);
    if (marker_index < 0)
        return 0;
    marker_index_2 = marker_index;
    value_3 = arg_1;
    buffer_1[0] = &value_3;
    buffer_1[1] = 0;
    call_game_native(0xB8555AB50D3C3625LL, buffer_1, 1);
    result = 0;
    if (!(uint32)value_3) {
        value_1 = --world_int_373008;
        value_1 *= 48;
        value_2 = 48LL * marker_index_2;
        wide_1 = *(uint128 *)((char *)&world_data_373010 + value_1);
        wide_2 = *(uint128 *)((char *)&world_data_373010 + value_1 + 16);
        *(uint128 *)((char *)&world_data_373010 + value_2 + 32) = *(uint128 *)((char *)&world_data_373010 + value_1 + 32);
        *(uint128 *)((char *)&world_data_373010 + value_2 + 16) = wide_2;
        *(uint128 *)((char *)&world_data_373010 + value_2) = wide_1;
        return 1;
    }
    return result;
}

// Probably: calls a two-value marker native on an own marker.
int64 apply_marker_property(uint32 arg_1, uint32 arg_2) {
    uint32 value_1;
    uint64 buffer_1[6];

    value_1 = 0;
    if (arg_2 && (int)find_marker_index(arg_1) >= 0) {
        buffer_1[0] = arg_1;
        buffer_1[1] = arg_2;
        buffer_1[2] = 0;
        call_game_native(0xDDBB343E2839E45ELL, buffer_1, 2);
        return 1;
    }
    return value_1;
}

// Probably: calls a marker native with a flag set.
int64 apply_marker_flagged_property(uint32 arg_1, uint32 arg_2) {
    uint32 value_1;
    uint64 buffer_1[8];

    value_1 = 0;
    if (arg_2 && (int)find_marker_index(arg_1) >= 0) {
        buffer_1[0] = arg_1;
        buffer_1[1] = arg_2;
        buffer_1[2] = 1;
        buffer_1[3] = 0;
        call_game_native(0xF812ADA38B08B2CDLL, buffer_1, 3);
        return 1;
    }
    return value_1;
}

// Removes a marker's previous modifier and adds a new one.
int64 replace_marker_modifier(uint32 arg_1, uint32 arg_2) {
    int marker_index;
    uint32 value_1;
    int64 value_2, value_3, value_4, value_5;
    uint32 *pointer_1;

    marker_index = find_marker_index(arg_1);
    value_1 = 0;
    if (marker_index >= 0) {
        pointer_1 = (uint32 *)((char *)&world_data_373010 + 48 * (uint32)marker_index + 24);
        value_2 = *pointer_1;
        if (*pointer_1) {
            value_3 = arg_1;
            value_4 = value_2;
            value_5 = 0;
            call_game_native(0xC2873E904FA62842LL, &value_3, 2);
            *pointer_1 = 0;
        }
        if (!arg_2)
            return 1;
        value_3 = arg_1;
        value_4 = arg_2;
        value_5 = 0;
        if (*(uint8 *)call_game_native(0x40E921D099D2C9B5LL, &value_3, 2)) {
            *pointer_1 = arg_2;
            return 1;
        }
    }
    return value_1;
}

// Writes the chosen size into the marker object. Careful: this C does not know where the original gets rax from;
// the ELF uses the exact code.
int64 write_marker_scale(float *pointer_1) {
    int64 value_1, value_3;
    char value_2;
    Vec128 vector_1, vector_2;
    uint32 value_4;
    bool value_5;
    float amount_1, amount_2, amount_3, amount_4;
    uint64 buffer_1[2];

    value_1 = ((int64 (*)(uint64))inside_7ce64)(*(uint32 *)pointer_1);
    if (value_1) {
        value_2 = 1;
        value_3 = 0;
        vector_1 = (Vec128)(uint32)int_16c9f0;
        while (1) {
            vector_2 = (Vec128) * (uint32 *)(value_1 + 4 * value_3 + 232);
            if (vector_2.m128_f32[0] == pointer_1[value_3 + 10])
                vector_2 = (Vec128)LOW32(pointer_1[value_3 + 8]);
            *((uint32 *)buffer_1 + value_3) = vector_2.m128_i32[0];
            value_4 = mm_cvtsi128_si32((Vec128)mm_and_ps(mm_cmple_ps(vector_2, vector_1), mm_cmplt_ps((Vec128)0LL, vector_2)));
            if ((value_4 & 1) == 0)
                break;
            value_3 = 1;
            value_5 = (value_2 & 1) == 0;
            value_2 = 0;
            if (value_5) {
                amount_1 = *(float *)buffer_1;
                pointer_1[8] = *(float *)buffer_1;
                amount_2 = amount_1 * pointer_1[7];
                pointer_1[10] = amount_2;
                AT(float, value_1, 232) = amount_2;
                amount_3 = *((float *)buffer_1 + 1);
                pointer_1[9] = *((float *)buffer_1 + 1);
                amount_4 = amount_3 * pointer_1[7];
                pointer_1[11] = amount_4;
                AT(float, value_1, 236) = amount_4;
                break;
            }
        }
    } else {
        value_4 = 0;
    }
    LOW8(value_4) = value_4 & 1;
    return value_4;
}

// Returns four values of a marker object.
int64 read_marker_info(int64 arg_1, uint32 *pointer_1) {
    uint32 value_1;
    int64 value_2, value_3;
    int value_4, value_5, value_6;

    value_1 = 0;
    if (pointer_1) {
        value_2 = ((int64 (*)(int64))inside_7ce64)(arg_1);
        if (value_2) {
            value_3 = AT(uint64, value_2, 296);
            if (value_3)
                value_4 = AT(uint32, value_3, 8);
            else
                value_4 = 0;
            value_5 = AT(uint32, value_2, 272);
            value_6 = AT(uint32, value_2, 232);
            *pointer_1 = AT(uint32, value_2, 136);
            pointer_1[1] = value_4;
            pointer_1[2] = value_5;
            pointer_1[3] = value_6;
            return 1;
        }
    }
    return value_1;
}

// Tests whether the natives needed by a named world function exist.
bool check_world_natives_present(int64 arg_1) {
    int strcmp_2;
    bool result;
    int64 value_1;

    if ((uint32)strcmp()) {
        strcmp_2 = strcmp();
        result = 1;
        if (strcmp_2)
            return result;
        value_1 = 0x3374F13934AF2850LL;
        return is_native_hash_known(value_1);
    }
    if (is_native_hash_known(0x5CE1AA79C886F927LL)) {
        value_1 = 0xAEF704E212175383LL;
        return is_native_hash_known(value_1);
    }
    return 0;
}

// Script function that casts a ray and returns what it hit.
int64 PC_CALL raycast(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19;
    int64 value_2, value_3, value_4, value_5, value_6;
    uint128 buffer_1[2];
    uint64 buffer_2[5];
    uint128 *pointer_1;

    value_1 = arg_3;
    wide_1 = *(uint128 *)arg_4;
    if (pointer_1) {
        pointer_1[2] = 0;
        pointer_1[1] = 0;
        *pointer_1 = 0;
    }
    if (arg_1 && (float)(*(float *)arg_1 - *(float *)arg_1) == 0.0 && (float)(AT(float, arg_1, 4) - AT(float, arg_1, 4)) == 0.0 && arg_2 &&
        (float)(AT(float, arg_1, 8) - AT(float, arg_1, 8)) == 0.0 && (float)(*(float *)arg_2 - *(float *)arg_2) == 0.0 &&
        (float)(AT(float, arg_2, 4) - AT(float, arg_2, 4)) == 0.0 && (float)(AT(float, arg_2, 8) - AT(float, arg_2, 8)) == 0.0) {
        wide_9 = wide_1;
        if ((uint8)is_on_script_thread()) {
            if (is_native_hash_known(0x5CE1AA79C886F927LL) && is_native_hash_known(0xAEF704E212175383LL)) {
                value_4 = value_1;
                wide_4 = wide_9;
                buffer_1[0] = *(uint128 *)arg_1;
                buffer_1[1] = *(uint128 *)arg_2;
                value_2 = *(uint32 *)call_game_native(0x5CE1AA79C886F927LL, buffer_1, 8);
                if (value_2) {
                    value_6 = 0;
                    wide_8 = 0;
                    wide_7 = 0;
                    wide_6 = 0;
                    buffer_2[0] = value_2;
                    buffer_2[1] = &value_6;
                    buffer_2[2] = &wide_6;
                    buffer_2[3] = &wide_7;
                    buffer_2[4] = &wide_8;
                    wide_5 = 0;
                    if (*(uint32 *)call_game_native(0xAEF704E212175383LL, buffer_2, 6) == 2) {
                        value_3 = (uint8)value_6 != 0;
                        if (pointer_1 && (uint8)value_6) {
                            wide_2 = wide_6;
                            wide_3 = wide_7;
                            pointer_1[2] = wide_8;
                            pointer_1[1] = wide_3;
                            *pointer_1 = wide_2;
                            LOW32(value_3) = 1;
                        }
                    } else {
                        LOW32(value_3) = -1;
                        if (world_int_384fc4 <= 9) {
                            ++world_int_384fc4;
                            write_log_line_cc1cc("raycast: %s", aTheGameGivesNo);
                        }
                    }
                } else {
                    LOW32(value_3) = -1;
                    if (world_int_384fc4 <= 9) {
                        ++world_int_384fc4;
                        write_log_line_cc1cc("raycast: %s", aAllRaysOfTheGa);
                    }
                }
            } else {
                LOW32(value_3) = -1;
                if (world_int_384fc4 <= 9) {
                    ++world_int_384fc4;
                    write_log_line_cc1cc("raycast: %s", aThisGameDoesNo);
                }
            }
        } else {
            LOW32(value_3) = -1;
            if (world_int_384fc4 <= 9) {
                ++world_int_384fc4;
                write_log_line_cc1cc("raycast: %s", aOutsideOfAScri);
            }
        }
    } else {
        LOW32(value_3) = -1;
        if (world_int_384fc4 <= 9) {
            ++world_int_384fc4;
            write_log_line_cc1cc("raycast: %s", aAPointThatIsNo);
        }
    }
    return (uint32)value_3;
}

// Script function that lists world objects near a point. Careful: this C does not know where the original gets
// xmm2_4 from; the ELF uses the exact code.
int64 PC_CALL worldGetNear(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    float amount_1, amount_2, amount_3, amount_4, amount_5;
    uint32 value_1, value_2, list_catalogue_keys_2;
    int64 list_catalogue_keys_3, list_catalogue_keys_4, value_3, list_catalogue_keys_5, value_4, value_6, value_8, value_9,
        list_catalogue_keys_7, value_10, value_11, list_catalogue_keys_8;
    uint64 malloc_2, malloc_3, malloc_4, malloc_5, malloc_6;
    int list_catalogue_keys_6, value_5, value_12, value_13;
    bool value_7;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint128 *pointer_1;
    float *call_game_native_2;
    uint128 *pointer_2;
    uint128 buffer_1[2];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    value_1 = -1;
    if ((uint32)arg_1 <= 2) {
        if (arg_2) {
            if ((float)(*(float *)arg_2 - *(float *)arg_2) == 0.0 && (float)(AT(float, arg_2, 4) - AT(float, arg_2, 4)) == 0.0 &&
                (float)(AT(float, arg_2, 8) - AT(float, arg_2, 8)) == 0.0 && amount_1 >= 0.0 && (float)(amount_1 - amount_1) == 0.0 &&
                value_13 >= 0) {
                value_2 = arg_1;
                if (arg_4 || !value_13) {
                    value_10 = arg_4;
                    amount_5 = amount_1;
                    if ((uint8)is_on_script_thread()) {
                        list_catalogue_keys_2 = list_catalogue_keys(value_2, 0, 0);
                        list_catalogue_keys_3 = list_catalogue_keys_2;
                        if ((int)list_catalogue_keys_2 <= 0) {
                            return list_catalogue_keys_2;
                        } else {
                            malloc_6 = malloc(16LL * list_catalogue_keys_2);
                            list_catalogue_keys_4 = (uint32)value_13;
                            list_catalogue_keys_8 = list_catalogue_keys_3;
                            if ((int)list_catalogue_keys_3 < value_13)
                                list_catalogue_keys_4 = (uint32)list_catalogue_keys_3;
                            malloc_2 = malloc(4 * list_catalogue_keys_4 + 4);
                            if (malloc_6 && malloc_2) {
                                malloc_5 = malloc_2;
                                value_3 = value_2;
                                list_catalogue_keys_5 = list_catalogue_keys_8;
                                list_catalogue_keys_6 = list_catalogue_keys(value_3, malloc_6, list_catalogue_keys_8);
                                if (list_catalogue_keys_6 <= 0) {
                                    value_1 = 0;
                                } else {
                                    if (list_catalogue_keys_6 < (int)list_catalogue_keys_8)
                                        list_catalogue_keys_5 = (uint32)list_catalogue_keys_6;
                                    value_4 = 0;
                                    value_1 = 0;
                                    value_12 = 0;
                                    malloc_3 = malloc_6;
                                    list_catalogue_keys_8 = list_catalogue_keys_5;
                                    value_11 = (uint32)value_13;
                                    do {
                                        if ((uint8)check_entity_exists(*(uint128 *)(malloc_3 + 16 * value_4))) {
                                            pointer_1 = (uint128 *)(malloc_3 + 16 * value_4);
                                            buffer_1[0] = *pointer_1;
                                            buffer_1[1] = 0;
                                            call_game_native_2 = (float *)call_game_native(0x6C660BB25792A0F9LL, buffer_1, 3);
                                            amount_2 = call_game_native_2[1] - AT(float, arg_2, 4);
                                            amount_3 = fsqrt((float)((float)(call_game_native_2[2] - AT(float, arg_2, 8)) *
                                                                     (float)(call_game_native_2[2] - AT(float, arg_2, 8))) +
                                                             (float)((float)((float)(*call_game_native_2 - *(float *)arg_2) *
                                                                             (float)(*call_game_native_2 - *(float *)arg_2)) +
                                                                     (float)(amount_2 * amount_2)));
                                            if (amount_5 >= amount_3) {
                                                value_5 = 0;
                                                LOW32(value_6) = value_13;
                                                value_7 = value_12 < value_13;
                                                if (value_12 < value_13)
                                                    LOW32(value_6) = value_12;
                                                value_8 = value_10;
                                                malloc_4 = malloc_5;
                                                value_9 = value_11;
                                                if ((int)value_6 > 0) {
                                                    value_6 = (uint32)value_6;
                                                    pointer_2 = (uint128 *)(value_10 + 16LL * (uint32)value_6);
                                                    while (1) {
                                                        amount_4 = *(float *)(malloc_4 + 4 * value_6 - 4);
                                                        if (amount_4 <= amount_3)
                                                            break;
                                                        if (value_6 < value_9) {
                                                            *(float *)(malloc_4 + 4 * value_6) = amount_4;
                                                            *pointer_2 = *(pointer_2 - 1);
                                                        }
                                                        --value_6;
                                                        --pointer_2;
                                                        if ((uint64)(value_6 + 1) <= 1) {
                                                            LOW32(value_6) = 0;
                                                            break;
                                                        }
                                                    }
                                                }
                                                ++value_1;
                                                LOW8(value_5) = value_7;
                                                value_12 += value_5;
                                                if ((int)value_6 < value_13) {
                                                    *(float *)(malloc_4 + 4LL * (int)value_6) = amount_3;
                                                    *(uint128 *)(value_8 + 16LL * (int)value_6) = *pointer_1;
                                                }
                                            }
                                            list_catalogue_keys_7 = list_catalogue_keys_8;
                                            malloc_3 = malloc_6;
                                        } else {
                                            list_catalogue_keys_7 = list_catalogue_keys_8;
                                        }
                                        ++value_4;
                                    } while (value_4 != list_catalogue_keys_7);
                                }
                                free();
                            } else {
                                free();
                            }
                            free();
                        }
                    }
                }
            }
        }
    }
    return value_1;
}

// Calls a native that turns a world position into screen coordinates.
int64 project_world_to_screen(float *pointer_1, float *pointer_2, float *pointer_3, double amount_1, double amount_2, double amount_3,
                              double amount_4) {
    float amount_5, amount_6;
    bool value_1;
    int64 result;
    int128 wide_1;
    uint64 *pointer_4;
    char *text_1;
    uint64 buffer_1[6];

    buffer_1[0] = 0xBF800000BF800000LL;
    amount_5 = *(float *)&int_16c684;
    if (pointer_1 && (float)(*pointer_1 - *pointer_1) == 0.0 && (float)(pointer_1[1] - pointer_1[1]) == 0.0 &&
        (float)(pointer_1[2] - pointer_1[2]) == 0.0) {
        if ((uint8)is_on_script_thread() && is_native_hash_known(0x3374F13934AF2850LL)) {
            pointer_4 = buffer_1;
            text_1 = (char *)buffer_1 + 4;
            wide_1 = *(uint128 *)pointer_1;
            value_1 = *(uint8 *)call_game_native(0x3374F13934AF2850LL, &wide_1, 4) != 0;
            amount_6 = *(float *)buffer_1;
            amount_5 = *((float *)buffer_1 + 1);
            goto LABEL_10;
        }
        value_1 = 0;
        amount_5 = *(float *)&int_16c684;
    } else {
        value_1 = 0;
    }
    amount_6 = amount_5;
LABEL_10:
    LOW8(result) = value_1 && amount_6 >= 0.0 && *(float *)&int_16c594 >= amount_6 && amount_5 >= 0.0 && *(float *)&int_16c594 >= amount_5;
    if (pointer_2) {
        if (!(uint8)result)
            amount_6 = *(float *)&int_16c684;
        *pointer_2 = amount_6;
    }
    if (pointer_3) {
        if (!(uint8)result)
            amount_5 = *(float *)&int_16c684;
        *pointer_3 = amount_5;
    }
    return (uint8)result;
}

// Script function that sets a timecycle modifier.
int64 PC_CALL timecycleSet(int64 arg_1, double amount_1) {
    uint32 value_1, value_2, value_3, value_4;
    char is_on_script_thread_2;
    int64 value_5;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    float amount_2;

    amount_2 = *(float *)&amount_1;
    value_1 = arg_1;
    is_on_script_thread_2 = is_on_script_thread();
    value_2 = 0;
    if ((float)(amount_2 - amount_2) == 0.0) {
        if (is_on_script_thread_2) {
            value_5 = value_1;
            wide_1 = 0;
            call_game_native(0xB7E27F3006D85F6LL, &value_5, 2);
            value_5 = (uint32)mm_cvtsi128_si32(mm_cvtsi32_si128(LOW32(amount_2)));
            value_3 = 0;
            *(uint64 *)&wide_1 = 0;
            value_2 = 1;
            call_game_native(0x3AB3C0C80248B363LL, &value_5, 1);
            give_mods_frame_turn(0);
            value_5 = 0;
            if (*(char *)(call_game_native(0x6C1D4C2C58FAC6BDLL, &value_5, 0) + 3) < 0) {
                do {
                    value_4 = value_3;
                    if (value_3 == 9)
                        break;
                    give_mods_frame_turn(0);
                    value_5 = 0;
                    ++value_3;
                } while (*(char *)(call_game_native(0x6C1D4C2C58FAC6BDLL, &value_5, 0) + 3) < 0);
                return value_4 < 9;
            }
        }
    }
    return value_2;
}

// Sets a timecycle value from a number.
int64 PC_CALL set_timecycle_strength(int64 arg_1, double amount_1) {
    return (uint8)set_timecycle_override(arg_1, *(float *)&amount_1);
}

// Probably: calls two natives, the second with the value 1.0.
int64 reset_world_setting(int64 arg_1) {
    int64 result;
    uint64 buffer_1[4];

    result = is_on_script_thread();
    if ((uint8)result) {
        buffer_1[0] = 0;
        call_game_native(0x29CB6E04F1C0B50DLL, buffer_1, 0);
        buffer_1[0] = 1065353216;
        buffer_1[1] = 0;
        return call_game_native(0x3AB3C0C80248B363LL, buffer_1, 1);
    }
    return result;
}

// Creates a map object through the script function and holds a reference.
int64 create_world_object(int64 object_creation, int64 arg_1, int64 arg_2) {
    uint32 object_creation_2;
    int64 result, object_creation_3;
    int64 *run_prepared_native_handler_2;

    object_creation_2 = begin_object_creation(0x5A67CA801EB43EC7LL, (uint128 *)arg_2);
    if (!object_creation_2)
        return 0;
    object_creation_3 = object_creation_2;
    memcpy_import();
    begin_native_call_context(0xB5D931480F975EE7LL);
    add_native_call_argument(object_creation);
    add_native_call_argument(0);
    add_native_call_argument(0);
    add_native_call_argument(0);
    add_native_call_argument(1);
    add_native_call_argument(0);
    add_native_call_argument(0);
    add_native_call_argument(0);
    add_native_call_argument(0);
    add_native_call_argument(0);
    add_native_call_argument(object_creation_3);
    run_prepared_native_handler_2 = (int64 *)run_prepared_native_handler();
    LOW8(result) = finish_object_creation(*run_prepared_native_handler_2, (uint64 *)arg_2);
    return result;
}

// Stores the addresses used for weather, gravity and related values.
int64 set_game_setting_addresses(int64 arg_1) {
    int64 result;
    int128 wide_1, wide_2, wide_3;

    result = AT(uint64, arg_1, 64);
    world_long_484670 = result;
    wide_1 = *(uint128 *)arg_1;
    wide_2 = AT(uint128, arg_1, 16);
    wide_3 = AT(uint128, arg_1, 32);
    world_block_484660 = AT(uint128, arg_1, 48);
    block_484650 = wide_3;
    block_484640 = wide_2;
    world_block_484630 = wide_1;
    return result;
}

// Returns the block of stored game addresses.
int128 *get_game_setting_addresses(void) {
    return &world_block_484630;
}

// Tells whether the needed weather address is present.
bool is_weather_watch_possible(void) {
    char value_1;

    if (!*((uint64 *)&block_484640 + 1))
        return 0;
    memcpy_import();
    return value_1 != 0;
}

// Reads the gravity value and returns it only if it looks right.
float read_game_gravity(void) {
    float result, amount_1;

    result = 0.0;
    if ((uint64)world_block_484660) {
        if (*((uint64 *)&world_block_484660 + 1)) {
            if (world_long_484670) {
                memcpy_import();
                memcpy_import();
                memcpy_import();
                memcpy_import();
                result = 0.0;
                if (amount_1 > 0.0 && *(float *)&int_16c9f0 > amount_1 &&
                    *(float *)&int_16c9ac > (float)((float)((float)(amount_1 + amount_1) * (float)(amount_1 + amount_1)) +
                                                    (float)((float)(amount_1 * amount_1) + (float)(amount_1 * amount_1)))) {
                    return amount_1;
                }
            }
        }
    }
    return result;
}

// Writes a new gravity into the game's related values.
bool write_game_gravity(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    float game_gravity;
    Vec128 vector_2;
    int64 value_1;

    game_gravity = read_game_gravity();
    if (game_gravity > 0.0) {
        vector_2 = mm_mul_ps(mm_shuffle_ps(vector_1, vector_1, 0), (Vec128)world_block_16bfd0);
        value_1 = world_long_484670;
        mm_storel_ps((double *)world_long_484670, mm_mul_ps(vector_2, vector_2));
        AT(float, value_1, 8) =
            (float)(*(float *)&world_int_16c6fc * vector_1.m128_f32[0]) * (float)(*(float *)&world_int_16c6fc * vector_1.m128_f32[0]);
        *(uint32 *)(*((uint64 *)&world_block_484660 + 1) + 8LL) = block_16c1e0 ^ vector_1.m128_i32[0];
        *(uint32 *)world_block_484660 = vector_1.m128_i32[0];
    }
    return game_gravity > 0.0;
}

// Probably: validates and returns a game state pointer from the address block.
int64 find_weather_state_pointer(void) {
    int64 result;
    uint64 value_1;

    if (!(uint64)world_block_484630)
        return 0;
    memcpy_import();
    result = 0;
    if (value_1 >= 0x10000 && (value_1 & 7) == 0) {
        memcpy_import();
        memcpy_import();
        result = 0;
        if ((uint32)value_1 <= 0x64) {
            memcpy_import();
            result = 0;
            if ((uint8)value_1 < 2u)
                return value_1;
        }
    }
    return result;
}

// Probably: returns the stored address of the script weather handler.
int64 get_weather_watch_target(void) {
    return world_long_489258;
}

// Reads the entries of a police settings sheet into a buffer.
char read_police_sheet(int arg_1, int64 arg_2) {
    char result;
    int64 value_1, value_2, value_4, value_5, value_7, value_8, value_9, value_10, value_12;
    uint64 value_3, value_6;
    uint32 value_11;

    AT(uint32, arg_2, 3584) = 0;
    result = 0;
    if (arg_1 && world_long_489208) {
        value_1 = world_long_489208();
        if ((uint64)(value_1 - 0x10000) >> 16 > 0x7FFFFFFE) {
            return 0;
        } else {
            world_long_489218(world_long_489210);
            memcpy_import();
            value_2 = value_1 + 96;
            memcpy_import();
            if ((uint32)value_12 <= 0x40uLL) {
                value_2 = (uint32)value_12;
                if ((uint32)value_12) {
                    if ((uint64)(value_12 - 0x800000000000LL) >= 0xFFFF800000010000LL || (uint32)value_12 == 0) {
                        value_3 = 0;
                        while (1) {
                            value_4 = value_12 + 272 * (value_3 >> 4);
                            value_5 = value_3 & 0xF;
                            value_2 = value_4 + value_5;
                            memcpy_import();
                            if ((uint8)value_12 != 0x80) {
                                value_2 = (uint32)(16 * value_5) + value_4 + 24;
                                memcpy_import();
                                if ((uint64)(value_12 - 0x10000) < 0x7FFFFFFF0000LL) {
                                    memcpy_import();
                                    value_2 = value_12 + 8;
                                    memcpy_import();
                                    if ((uint32)value_12 <= 0x40uLL) {
                                        value_2 = value_12;
                                        if ((uint64)(value_12 - 0x800000000000LL) >= 0xFFFF800000010000LL || (uint32)value_12 == 0)
                                            break;
                                    }
                                }
                            }
                        LABEL_11:
                            if (++value_3 == 16LL * (uint32)value_12)
                                goto LABEL_5;
                        }
                        value_6 = 0;
                        while (1) {
                            value_7 = value_12 + 272 * (value_6 >> 4);
                            value_8 = value_6 & 0xF;
                            value_2 = value_7 + value_8;
                            memcpy_import();
                            if ((uint8)value_12 != 0x80) {
                                value_2 = (uint32)(16 * value_8) + value_7 + 24;
                                memcpy_import();
                                if ((uint64)(value_12 - 0x10000) < 0x7FFFFFFF0000LL)
                                    break;
                            }
                        LABEL_17:
                            if (++value_6 == 16LL * (uint32)value_12)
                                goto LABEL_11;
                        }
                        memcpy_import();
                        memcpy_import();
                        value_9 = value_12;
                        value_10 = 8;
                        if ((uint32)value_12 < 8)
                            value_10 = (uint32)value_12;
                        while (1) {
                            memcpy_import();
                            value_2 = value_12;
                            if ((uint64)(value_12 - 0x10000) < 0x7FFFFFFF0000LL) {
                                *(uint64 *)(arg_2 + 8LL * AT(uint32, arg_2, 3584)) = value_12;
                                memcpy_import();
                                value_11 = AT(uint32, arg_2, 3584) + 1;
                                AT(uint32, arg_2, 3584) = value_11;
                                if (value_11 > 0xF)
                                    break;
                            }
                            value_9 += 8;
                            if (!--value_10)
                                goto LABEL_17;
                        }
                    }
                }
            }
        LABEL_5:
            world_long_489220(world_long_489210, value_2);
            return 1;
        }
    }
    return result;
}

// Atomically replaces one value in a police sheet if it is unchanged.
int64 change_police_sheet_value(int arg_1, int64 arg_2, uint32 arg_3, int32 arg_4, int32 arg_5) {
    int64 value_1, value_2, value_3, value_4, value_6, value_7, value_9, value_10, value_11, value_12, value_13, value_17;
    uint64 value_5, value_8;
    uint32 value_14;
    int32 value_15, value_16;

    LOW32(value_1) = 0;
    if (arg_1) {
        if (world_long_489208) {
            value_2 = world_long_489208();
            LOW32(value_1) = 0;
            if ((uint64)(value_2 - 0x10000) >> 16 <= 0x7FFFFFFE && arg_3 <= 0xD7 && (arg_3 & 3) == 0) {
                value_14 = arg_3;
                value_3 = value_2;
                world_long_489218(world_long_489210);
                memcpy_import();
                value_4 = value_3 + 96;
                memcpy_import();
                if ((uint32)value_17 <= 0x40uLL) {
                    value_4 = (uint32)value_17;
                    LOW32(value_1) = 0;
                    if ((uint32)value_17 && ((uint64)(value_17 - 0x800000000000LL) >= 0xFFFF800000010000LL || (uint32)value_17 == 0)) {
                        value_13 = arg_2;
                        value_16 = arg_4;
                        value_15 = arg_5;
                        value_1 = 16LL * (uint32)value_17;
                        value_5 = 0;
                        while (1) {
                            value_6 = value_17 + 272 * (value_5 >> 4);
                            value_7 = value_5 & 0xF;
                            value_4 = value_6 + value_7;
                            memcpy_import();
                            if ((uint8)value_17 != 0x80) {
                                value_4 = (uint32)(16 * value_7) + value_6 + 24;
                                memcpy_import();
                                if ((uint64)(value_17 - 0x10000) < 0x7FFFFFFF0000LL) {
                                    memcpy_import();
                                    value_4 = value_17 + 8;
                                    memcpy_import();
                                    if ((uint32)value_17 <= 0x40uLL) {
                                        value_4 = value_17;
                                        if ((uint64)(value_17 - 0x800000000000LL) >= 0xFFFF800000010000LL || (uint32)value_17 == 0)
                                            break;
                                    }
                                }
                            }
                        LABEL_13:
                            if (++value_5 == value_1)
                                goto LABEL_7;
                        }
                        value_8 = 0;
                        while (1) {
                            value_9 = value_17 + 272 * (value_8 >> 4);
                            value_10 = value_8 & 0xF;
                            value_4 = value_9 + value_10;
                            memcpy_import();
                            if ((uint8)value_17 != 0x80) {
                                value_4 = (uint32)(16 * value_10) + value_9 + 24;
                                memcpy_import();
                                if ((uint64)(value_17 - 0x10000) < 0x7FFFFFFF0000LL)
                                    break;
                            }
                        LABEL_19:
                            if (++value_8 == 16LL * (uint32)value_17)
                                goto LABEL_13;
                        }
                        memcpy_import();
                        memcpy_import();
                        value_11 = value_17;
                        value_12 = 8;
                        if ((uint32)value_17 < 8)
                            value_12 = (uint32)value_17;
                        while (1) {
                            value_4 = value_11;
                            memcpy_import();
                            if (value_17 == value_13 && (uint64)(value_17 - 0x10000) < 0x7FFFFFFF0000LL)
                                break;
                            value_11 += 8;
                            if (!--value_12)
                                goto LABEL_19;
                        }
                        value_4 = value_13;
                        LOW8(value_1) = value_16 == atomic_compare_exchange((volatile int32 *)(value_14 + value_13), value_15, value_16);
                    }
                } else {
                LABEL_7:
                    LOW32(value_1) = 0;
                }
                world_long_489220(world_long_489210, value_4);
            }
        }
    }
    return (uint32)value_1;
}

// Stores the addresses for catalogues and time cycle and clears overrides.
void set_game_table_functions(int128 *pointer_1) {
    int128 wide_1, wide_2, wide_3;

    world_block_4892c0 = pointer_1[4];
    wide_1 = *pointer_1;
    wide_2 = pointer_1[1];
    wide_3 = pointer_1[2];
    world_block_4892b0 = pointer_1[3];
    world_block_4892a0 = wide_3;
    world_block_489290 = wide_2;
    block_489280 = wide_1;
    world_int_4892d0 = 0;
}

// Tells whether a time cycle variable with that hash exists.
bool has_timecycle_variable(int64 arg_1) {
    return (int)find_timecycle_variable(arg_1) >= 0;
}

// Searches the game's variable table for a name hash. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
int64 find_timecycle_variable(int arg_1) {
    int64 value_2, i, value_3;
    uint32 value_1;

    value_1 = -1;
    if ((uint64)world_block_4892a0) {
        if (*((uint64 *)&world_block_4892a0 + 1)) {
            memcpy_import();
            if (arg_1) {
                value_2 = value_3;
                if ((uint64)(value_3 - 0x10000) >> 16 <= 0x7FFFFFFE) {
                    for (i = 0; i != 4096; ++i) {
                        memcpy_import();
                        if (i != (uint32)value_3)
                            break;
                        memcpy_import();
                        if ((uint32)value_3 == arg_1)
                            return (uint32)i;
                        value_2 += 24;
                    }
                }
            }
        }
    }
    return value_1;
}

// Returns a value of a found time cycle variable.
bool get_timecycle_variable_default(int64 arg_1, uint32 *pointer_1) {
    int timecycle_variable;

    timecycle_variable = find_timecycle_variable(arg_1);
    if (timecycle_variable >= 0) {
        memcpy_import();
    }
    return timecycle_variable >= 0;
}

// Finds a variable by hash and reads its description.
int64 get_timecycle_variable_info(int64 timecycle_variable_hash, int64 arg_1) {
    uint32 timecycle_variable;
    int64 result;

    timecycle_variable = find_timecycle_variable(timecycle_variable_hash);
    LOW8(result) = read_timecycle_variable(timecycle_variable, (uint32 *)arg_1);
    return result;
}

// Reads the description of the variable at an index.
char read_timecycle_variable(uint32 timecycle_variable, uint32 *pointer_1) {
    char result;
    int64 value_1;

    result = 0;
    if ((timecycle_variable & 0x80000000) == 0) {
        if ((uint64)world_block_4892a0) {
            if (*((uint64 *)&world_block_4892a0 + 1)) {
                memcpy_import();
                result = 0;
                if (timecycle_variable <= 0xFFF && (uint64)(value_1 - 0x10000) >> 16 <= 0x7FFFFFFE) {
                    memcpy_import();
                    if ((uint32)value_1 == timecycle_variable) {
                        memcpy_import();
                        memcpy_import();
                        memcpy_import();
                        *pointer_1 = timecycle_variable;
                        pointer_1[1] = value_1;
                        pointer_1[2] = value_1;
                        pointer_1[3] = value_1;
                        return 1;
                    } else {
                        return 0;
                    }
                }
            }
        }
    }
    return result;
}

// Returns 1.0 for one variable type and otherwise the given value.
vec_f4 get_variable_override_scale(int64 arg_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    if (AT(uint32, arg_1, 4) == 3)
        return AS(vec_f4, mm_cvtsi32_si128(int_16c594));
    return AS(vec_f4, vector_1);
}

// Fills a record with type, defaults and scale for a variable value.
int64 init_variable_value_record(int64 arg_1, int64 arg_2, int arg_3, int arg_4) {
    int64 result;

    result = arg_1;
    *(uint32 *)arg_1 = 1;
    AT(uint32, arg_1, 4) = arg_3;
    AT(uint64, arg_1, 8) = arg_2;
    AT(uint128, arg_1, 16) = 0;
    AT(uint128, arg_1, 32) = 0;
    AT(uint128, arg_1, 48) = 0;
    AT(uint64, arg_1, 64) = 0;
    AT(uint64, arg_1, 72) = 4;
    AT(uint32, arg_1, 80) = arg_4;
    AT(uint32, arg_1, 84) = -1;
    mm_storel_ps((double *)(arg_1 + 88), (Vec128)(uint32)int_16c594);
    return result;
}

// Calls the stored game function when present.
void *call_timecycle_apply_function() {
    int64 (*result)(void);

    result = world_block_4892b0;
    if (world_block_4892b0)
        return (int64 (*)(void))((long (*)())world_block_4892b0)();
    return result;
}

// Returns the address and count of the game's modifier list.
int64 get_timecycle_modifier_list(int64 *pointer_1) {
    uint32 value_1;
    int64 value_2;
    uint16 value_3;

    value_1 = 0;
    if ((uint64)world_block_4892c0) {
        memcpy_import();
        if ((uint64)(value_2 - 0x10000) >> 16 <= 0x7FFFFFFE) {
            *pointer_1 = value_2;
            memcpy_import();
            return value_3;
        }
    }
    return value_1;
}

// Returns one of two lists of the time cycle by index.
int64 get_timecycle_cycle_list(uint8 arg_1, int64 *pointer_1) {
    uint32 value_1;
    int64 value_2;
    uint16 value_3;

    value_1 = 0;
    if ((uint64)world_block_4892c0) {
        if ((uint64)world_block_4892c0 + 16 * (arg_1 ^ 1u) != -5792) {
            memcpy_import();
            if ((uint64)(value_2 - 0x10000) >> 16 <= 0x7FFFFFFE) {
                *pointer_1 = value_2;
                memcpy_import();
                return value_3;
            }
        }
    }
    return value_1;
}

// Reads the current time cycle values and active ids into a structure.
bool read_timecycle_state(int64 arg_1) {
    int value_1;
    int64 value_2, value_3;
    uint32 value_4;

    value_3 = *((uint64 *)&world_block_4892c0 + 1);
    if (*((uint64 *)&world_block_4892c0 + 1)) {
        memcpy_import();
        memcpy_import();
        memcpy_import();
        memcpy_import();
        memcpy_import();
        memcpy_import();
        memcpy_import();
        memcpy_import();
        memcpy_import();
        *(uint32 *)arg_1 = value_4;
        AT(uint32, arg_1, 4) = value_4;
        AT(uint32, arg_1, 8) = value_4;
        AT(uint32, arg_1, 12) = value_4;
        AT(uint32, arg_1, 16) = value_4;
        AT(uint8, arg_1, 20) = value_4;
        AT(uint32, arg_1, 24) = value_4;
        AT(uint32, arg_1, 28) = value_4;
        AT(uint128, arg_1, 32) = 0;
        AT(uint128, arg_1, 48) = 0;
        AT(uint32, arg_1, 64) = value_4;
        if (value_4 < 5) {
            if (value_4) {
                value_1 = 0;
                value_2 = 0;
                do {
                    memcpy_import();
                    *(uint32 *)(arg_1 + 4 * value_2 + 32) = value_4;
                    memcpy_import();
                    *(uint32 *)(arg_1 + 4 * value_2++ + 48) = value_4;
                    value_1 += 8;
                } while (value_2 < AT(int, arg_1, 64));
            }
        } else {
            AT(uint32, arg_1, 64) = 0;
        }
    }
    return value_3 != 0;
}

// Adds or changes a forced value for a time cycle variable.
char set_timecycle_override(int arg_1, float amount_1) {
    uint32 timecycle_variable;
    int64 value_1, value_2, value_3;
    float amount_2, amount_3;
    int128 wide_1;
    float *pointer_1;

    if (!world_block_4892b0)
        return 0;
    amount_3 = amount_1;
    timecycle_variable = find_timecycle_variable(arg_1);
    if (!read_timecycle_variable(timecycle_variable, (uint32 *)&wide_1))
        return 0;
    value_1 = world_int_4892d0;
    amount_2 = amount_3;
    if (world_int_4892d0 <= 0) {
    LABEL_10:
        ++world_int_4892d0;
        value_3 = 3 * value_1;
        world_data_4892e0[2 * value_3] = arg_1;
        *(uint128 *)&world_data_4892e0[2 * value_3 + 1] = wide_1;
        pointer_1 = (float *)&world_data_4892e0[2 * value_3 + 5];
    } else {
        pointer_1 = (float *)&world_data_4892f4;
        value_2 = (uint32)world_int_4892d0;
        while (*((uint32 *)pointer_1 - 5) != arg_1) {
            pointer_1 += 6;
            if (!--value_2) {
                if (world_int_4892d0 != 256)
                    goto LABEL_10;
                return 0;
            }
        }
    }
    *pointer_1 = amount_2;
    return 1;
}

extern _UNKNOWN inside_121d8f;

// Removes one forced value, or forwards to the list removal. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 clear_timecycle_override(int arg_1) {
    int64 value_1, value_2, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    result = 0;
    if (arg_1 && world_int_4892d0 > 0) {
        if (world_int_4892d0 == 1)
            continue_at(inside_121d8f);
        return remove_timecycle_override_entry(arg_1, value_2, value_1, world_int_4892d0);
    } else {
        world_int_4892d0 = 0;
    }
    return result;
}

extern _UNKNOWN inside_121d02;

// Compacts the override list without the given hash. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 remove_timecycle_override_entry(int arg_1, int64 arg_2, int64 arg_3, int arg_4) {
    int64 value_1, value_3, value_4, value_5, value_6, result;
    int value_2;
    char *text_1;
    char *text_2;

    value_1 = 0;
    text_1 = (char *)&world_data_4892e0;
    value_2 = 0;
    do {
        if (*(uint32 *)text_1 != arg_1) {
            value_3 = value_2++;
            value_3 *= 3;
            *((uint64 *)&world_data_4892e0 + value_3 + 2) = *((uint64 *)text_1 + 2);
            *(uint128 *)((char *)&world_data_4892e0 + 8 * value_3) = *(uint128 *)text_1;
        }
        if (*((uint32 *)text_1 + 6) != arg_1) {
            value_4 = value_2++;
            value_4 *= 3;
            *((uint64 *)&world_data_4892e0 + value_4 + 2) = *((uint64 *)text_1 + 5);
            *(uint128 *)((char *)&world_data_4892e0 + 8 * value_4) = AT(uint128, text_1, 24);
        }
        value_1 += 2;
        text_1 += 48;
    } while ((arg_4 & 0x7FFFFFFE) != value_1);
    if ((arg_4 & 1) == 0 || (value_5 = 3 * value_1, *((uint32 *)&world_data_4892e0 + 2 * value_5) == arg_1))
        continue_at(inside_121d02);
    text_2 = (char *)&world_data_4892e0 + 8 * value_5;
    value_6 = value_2;
    result = (uint32)(value_2 + 1);
    value_6 *= 3;
    *((uint64 *)&world_data_4892e0 + value_6 + 2) = *((uint64 *)text_2 + 2);
    *(uint128 *)((char *)&world_data_4892e0 + 8 * value_6) = *(uint128 *)text_2;
    world_int_4892d0 = result;
    return result;
}

// Each frame writes all forced values through the game's function.
int64 apply_timecycle_overrides(double amount_1) {
    int64 result, value_1, value_2;
    int value_3, value_4, value_5;

    result = (uint32)world_int_4892d0;
    if (world_int_4892d0) {
        if (world_int_4892d0 > 0) {
            value_1 = 12LL * (uint32)world_int_4892d0;
            value_2 = 0;
            value_3 = int_16c594;
            do {
                value_4 = *(uint32 *)((char *)&world_data_4892e0 + 2 * value_2 + 20);
                value_5 = value_3;
                if (*(uint32 *)((char *)&world_data_4892e0 + 2 * value_2 + 8) != 3)
                    value_5 = *(uint32 *)((char *)&world_data_4892e0 + 2 * value_2 + 20);
                *(uint32 *)((char *)&world_data_48aae0 + value_2) = *(uint32 *)((char *)&world_data_4892e0 + 2 * value_2 + 4);
                *(uint32 *)((char *)&world_data_48aae0 + value_2 + 4) = value_4;
                *(uint32 *)((char *)&world_data_48aae0 + value_2 + 8) = value_5;
                value_2 += 12;
            } while (value_1 != value_2);
        }
        world_int_48b6e0 = 1;
        world_int_48b6e4 = result;
        world_long_48b6e8 = (int64)&world_data_48aae0;
        world_block_48b6f0 = 0;
        world_block_48b700 = 0;
        world_block_48b710 = 0;
        world_long_48b720 = 0;
        world_block_48b728 = world_block_16c4b0;
        mm_storel_ps(world_long_48b738, (Vec128)(uint32)int_16c594);
        result = (int64)world_block_4892b0;
        if (world_block_4892b0)
            return ((long (*)())world_block_4892b0)(&world_int_48b6e0, 0xFFFFFFFFLL, *(float *)&int_16c594);
    }
    return result;
}

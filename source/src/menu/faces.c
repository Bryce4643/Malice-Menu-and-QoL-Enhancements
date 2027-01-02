// ============================================================================
//  Faces
//  Blending face poses onto the face controls and correcting skin tone and
//  head values.
//
//  In this file:
//    Face Poses                                   5
//    Skin And Head                                8
// ============================================================================

#include "functions.h"

// ============================================================================
//  Face Poses
// ============================================================================

// Finds the facial animation data of a ped and checks it.
int64 find_face_pose_buffer(int64 skeleton_bone_data, uint64 *pointer_1) {
    int64 value_1, value_2, value_4, result, value_6, value_7, value_12, value_13, is_valid;
    uint32 value_3;
    int value_5, value_8, value_9, value_10, value_11, is_valid_2;
    char *i;
    int64 *pointer_2;

    if (!(uint32)is_valid_pointer(skeleton_bone_data) ||
        (value_1 = *(uint8 *)(skeleton_bone_data + (*(uint64 *)GAME_EA7DA48) + 192), value_1 == 255))
        value_2 = 0;
    else
        value_2 = *(uint64 *)(skeleton_bone_data + 8 * value_1 + 16);
    value_3 = 0;
    if ((uint32)is_valid_pointer(value_2))
        value_4 = AT(uint64, value_2, 40);
    else
        value_4 = 0;
    if ((uint32)is_valid_pointer(value_4)) {
        value_3 = AT(uint32, value_2, 32);
        if (value_3 > 0x10)
            return 0;
    }
    result = 0;
    value_5 = 0;
LABEL_11:
    if (value_5 != value_3) {
        value_6 = 40;
        for (i = (char *)value_4;; ++i) {
            if (value_6 == 680) {
                ++value_5;
                value_4 += 656;
                goto LABEL_11;
            }
            if (*i >= 0 && *(uint32 *)(value_4 + value_6 - 24) == -2047821412)
                break;
            value_6 += 40;
        }
        value_7 = *(uint64 *)(value_4 + value_6 - 16);
        value_8 = *(uint16 *)(value_4 + value_6 - 8);
        value_9 = AT(uint32, value_4, value_6);
        pointer_2 = 0;
        value_10 = value_8;
        if (value_9 > 0)
            value_10 = 0;
        if ((uint32)is_valid_pointer(value_7)) {
            value_11 = value_9 + value_10 - 1;
            if (value_11 >= 0 && value_11 < value_8)
                pointer_2 = *(int64 **)(value_7 + 8LL * (uint32)value_11);
        }
        if ((uint32)is_valid_pointer(pointer_2)) {
            value_12 = *pointer_2;
            value_13 = pointer_2[1];
        } else {
            value_12 = 0;
            value_13 = 0;
        }
        is_valid = (uint32)is_valid_pointer(value_13) ? *(uint64 *)value_13 : 0LL;
        is_valid_2 = is_valid_pointer(value_12);
        result = 0;
        if ((value_12 & 0xF) == 0) {
            if (is_valid_2) {
                if ((uint32)is_valid_pointer(is_valid) && AT(uint32, value_13, 48) <= 0x2000u) {
                    *pointer_1 = value_12;
                    return value_13;
                }
                return 0;
            }
        }
    }
    return result;
}

// Indexes the facial controls of a face rig and hashes its layout.
int64 build_face_control_map(int64 arg_1, int64 *pose_buffer) {
    int64 result, value_2, i, value_6, value_14;
    uint32 value_1, value_3;
    int value_4, value_7, value_8, value_9, value_10, value_11, value_12;
    uint16 value_5;
    bool value_13;
    int16 value_15;

    result = *pose_buffer;
    value_1 = *((uint32 *)pose_buffer + 13);
    if (!*(uint64 *)arg_1 || *(uint64 *)arg_1 != pose_buffer[5]) {
        value_2 = *((uint32 *)pose_buffer + 12);
        AT(uint16, arg_1, 8) = 0;
        value_3 = value_1 >> 2;
        value_4 = 0;
        value_5 = 0;
        for (i = 0; i != value_2; ++i) {
            value_6 = (uint32)(12 * i);
            value_7 = 3;
            value_8 = *(uint8 *)(result + (uint32)(value_6 + 8));
            if (value_8 != 2) {
                if (value_8 == 3)
                    value_7 = 2;
                else
                    value_7 = (uint8)value_8 == 4;
            }
            value_9 = AT(uint32, result, value_6);
            value_10 = *(uint32 *)(result + value_6 + 4);
            value_11 = *(uint16 *)(result + value_6 + 10);
            if ((value_10 == 911031259 || value_10 == 770636509 && value_9 == -762928799) && value_7 &&
                value_7 + (uint32)(uint16)value_11 <= value_3 && value_7 + (uint32)value_5 <= 0x80) {
                value_12 = value_7;
                value_13 = value_10 == 911031259;
                while (value_12-- != 0) {
                    value_14 = value_5++;
                    *(uint8 *)(arg_1 + value_14 + 268) = value_13;
                    AT(uint16, arg_1, 8) = value_5;
                    *(uint16 *)(arg_1 + 2 * value_14 + 12) = value_11++;
                }
                value_4 = 16777619 * (value_4 ^ value_9) + value_7;
            }
        }
        value_15 = 1;
        if ((uint16)value_4 != HIGH16(value_4))
            value_15 = value_4 ^ HIGH16(value_4);
        AT(uint16, arg_1, 10) = value_15;
        result = pose_buffer[5];
        *(uint64 *)arg_1 = result;
    }
    return result;
}

// Blends the received facial values onto a ped's face.
int64 blend_face_pose_values(int64 arg_1, int arg_2) {
    int64 result, value_1, value_2, value_3, is_valid, pose_buffer, i, value_4, value_5;
    int is_finite_float_2;
    float amount_1, amount_2, amount_3;

    result = (uint32)(2 * arg_2);
    if (((uint32)result & remote_pose_part_mask) != 0) {
        value_1 = AT(uint64, arg_1, 4128);
        if ((uint32)is_valid_pointer(value_1) && (*(uint64 *)GAME_EB99614) == AT(uint32, arg_1, 4136) &&
            (value_2 = *(uint8 *)(value_1 + (*(uint64 *)GAME_EA7DA38) + 192), value_2 != 255))
            value_3 = *(uint64 *)(value_1 + 8 * value_2 + 16);
        else
            value_3 = 0;
        is_valid = (uint32)is_valid_pointer(value_3) ? AT(uint64, value_3, 168) : 0LL;
        pose_buffer = ((uint32)is_valid_pointer(is_valid) == 0) | (uint8)((is_valid & 3) != 0) ? 0LL : AT(uint64, value_3, 176);
        result = is_valid_pointer(pose_buffer);
        if ((uint32)result) {
            result = is_valid_pointer(*(uint64 *)pose_buffer);
            if ((uint32)result) {
                if (AT(uint32, pose_buffer, 48) <= 0x2000u) {
                    result = build_face_control_map(arg_1 + 3728, (int64 *)pose_buffer);
                    if (is_valid) {
                        if (AT(float, arg_1, 24) > 0.0) {
                            result = AT(uint16, arg_1, 6976);
                            value_5 = result;
                            if ((uint16)result == AT(uint16, arg_1, 3736)) {
                                result = AT(uint16, arg_1, 6978);
                                if ((uint16)result == AT(uint16, arg_1, 3738)) {
                                    for (i = 0;; ++i) {
                                        if (value_5 == i) {
                                            result = 16 * (uint32)(arg_2 != 1);
                                            ++*(int *)((char *)&input_event_counters + result + 48);
                                            return result;
                                        }
                                        value_4 = *(uint16 *)(arg_1 + 2 * i + 3740);
                                        amount_3 = *(float *)(is_valid + 4 * value_4);
                                        is_finite_float_2 = is_finite_float(amount_3);
                                        amount_1 = 0.0;
                                        if (is_finite_float_2)
                                            amount_1 = amount_3;
                                        if (*(uint8 *)(arg_1 + i + 3996)) {
                                            if (*(uint8 *)(arg_1 + i + 6980)) {
                                                amount_2 = *(float *)(arg_1 + 4 * i + 7108);
                                            } else {
                                                amount_2 = 0.0;
                                                if (!is_finite_float_2)
                                                    continue;
                                            }
                                            *(float *)(is_valid + 4 * value_4) =
                                                (float)((float)(amount_2 - amount_1) * AT(float, arg_1, 24)) + amount_1;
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
    return result;
}

// Checks that the sender's face layout hash fits this face rig.
int64 does_face_map_match(int64 *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1, value_2;
    int64 result;

    value_1 = *pointer_1;
    result = 0;
    if (value_1) {
        if (*((uint16 *)pointer_1 + 4)) {
            value_2 = *(uint64 *)(arg_2 - 32);
            return value_2 == hash_two_values(value_1, AT(uint64, arg_1, 440));
        }
    }
    return result;
}

// Probably: runs a chosen face clip or effect action, with explosion and notices.
int64 handle_face_and_effect_action(int arg_1) {
    int64 alive_player_target, result, current_tornado_effect_state, value_2, value_3, current_tornado_effect_state_2, value_8, value_9,
        value_11;
    int value_1, value_4, value_5, value_6;
    uint32 effect_color_index, value_7, value_10;
    int128 wide_1;
    Vec256 vector_1;
    int *pointer_1;
    uint8 *text;
    char *text_2;
    char *text_3;
    uint8 *text_4;
    uint8 *text_5;
    uint8 buffer_1[64];
    int128 job_entity[4];

    memset(&vector_1, 0, sizeof(vector_1));
    alive_player_target = get_alive_player_target(job_entity);
    if (arg_1 == 1) {
        if (get_effect_target_entity(&wide_1))
            return start_particle_effect(0, data_27d380[2 * particle_effect_choice], data_27d380[2 * particle_effect_choice + 1], &wide_1,
                                         data_27a0f0[int_2f4c74], 0, (float)particle_effect_scale_tenths * 0.1);
        if (alive_player_target && effect_target_mode) {
            text = translate_text(pointer_2253a0[effect_target_mode == 2]);
            set_game_text_translated(text);
            text_2 = pointer_2253a0[effect_target_mode == 2];
        LABEL_25:
            text_5 = translate_text(text_2);
            return show_refusal_message(text_5);
        }
        goto LABEL_51;
    }
    if (alive_player_target != 0 && arg_1 == 8) {
        if (faces_int_2f4c7c <= 0 || !is_model_loaded() || !has_free_effect_slots(9))
            goto LABEL_51;
        current_tornado_effect_state = tornado_effect_state;
        value_1 = AT(uint32, tornado_effect_state, 828);
        memset(&buffer_1[32], 0, 32);
        value_11 = 0;
        value_2 = value_1 & 7;
        pointer_1 = (int *)(tornado_effect_state + 4LL * (uint32)value_2 + 836);
        *(uint64 *)&wide_1 = data_27d3d0[faces_int_2f4c7c - 1];
        transform_bound_vertex(alive_player_target, (float *)&value_9, 0.0, 1.5, -0.94999999);
        *((uint64 *)&wide_1 + 1) = value_9;
        *(uint32 *)buffer_1 = value_10;
        memset(&buffer_1[4], 0, 20);
        *(uint64 *)&buffer_1[24] = AS_UINT32((float)particle_effect_scale_tenths * 0.1);
        if (AT(uint32, current_tornado_effect_state, 800)) {
            update_effect_asset_states();
            current_tornado_effect_state = tornado_effect_state;
            value_2 = AT(uint32, tornado_effect_state, 828) & 7;
        }
        remove_tornado_effect(pointer_1, *(uint64 *)(current_tornado_effect_state + 8 * value_2 + 872), 8);
        value_3 = game_2CD14D0(pointer_1);
        current_tornado_effect_state_2 = tornado_effect_state;
        value_4 = AT(uint32, tornado_effect_state, 828) + 1;
        *(uint64 *)(tornado_effect_state + 8LL * (AT(uint32, tornado_effect_state, 828) & 7) + 872) = value_3;
        AT(uint32, current_tornado_effect_state_2, 828) = value_4;
        result = request_particle_asset(0xB7B61ED2);
        if ((uint32)result) {
            call_native_guarded(NATIVE_START_PTFX_LOOPED_AT_COORD, &wide_1, 0xBu, &vector_1);
            value_5 = LOW32(vector_1.m256_f32[0]);
            *pointer_1 = LOW32(vector_1.m256_f32[0]);
            effect_color_index = resolve_effect_color_index(7, effect_color_choice);
            LOW8(result) = set_looped_effect_color(value_5, effect_color_index);
        }
    } else {
        switch (arg_1) {
        case 2:
            if (animation_flag_choice) {
                text_3 = "Animations: set Play on = me for face clips";
            } else {
                if (faces_int_2cb5e4 <= 0 ||
                    faces_int_2cb5e4 > faces_data_27d40c[face_preset_group + 1] - faces_data_27d40c[face_preset_group])
                    goto LABEL_51;
                if (!(uint32)animation_request_state || DWORD1(animation_request_state))
                    goto LABEL_41;
                value_6 = AT(uint32, tornado_effect_state, 820);
                if (value_6) {
                    value_7 = 180;
                    if (!is_frame_rate_high)
                        value_7 = 90;
                    if (menu_frame_counter - value_6 < value_7) {
                    LABEL_41:
                        AT(uint32, tornado_effect_state, 820) = 0;
                        start_animation_with_options(faces_data_27d420[face_preset_group],
                                                     faces_data_27d440[faces_data_27d40c[face_preset_group] - 1 + (int64)faces_int_2cb5e4],
                                                     1);
                        result = (uint32)animation_request_state != 0;
                        AT(uint32, tornado_effect_state, 784) = result;
                        return result;
                    }
                }
                text_3 = "Face clip stops the Animations clip: press again";
                AT(uint32, tornado_effect_state, 820) = menu_frame_counter | 1;
            }
            text_4 = translate_text(text_3);
            set_game_text_translated(text_4);
            text_2 = text_3;
            goto LABEL_25;
        case 7:
            if (AT(uint32, tornado_effect_state, 784)) {
                stop_running_animations();
                result = tornado_effect_state;
                AT(uint32, tornado_effect_state, 784) = 0;
                return result;
            }
            goto LABEL_51;
        case 9:
            result = tornado_effect_state;
            if (AT(uint32, tornado_effect_state, 828)) {
                AT(uint32, tornado_effect_state, 800) = 1;
                return result;
            }
            goto LABEL_51;
        }
        if (alive_player_target != 0 && arg_1 == 3) {
            if (!AT(uint32, tornado_effect_state, 792) && has_free_task_slots()) {
                wide_1 = job_entity[0];
                *(uint64 *)buffer_1 = faces_data_27d610[faces_int_2f4c88];
                *(Vec256 *)&buffer_1[8] = block_244f80;
                *(uint64 *)&buffer_1[40] = 0;
                call_native_guarded(NATIVE_TASK_START_SCENARIO_IN_PLACE_HASH, &wide_1, 8u, &vector_1);
                result = tornado_effect_state;
                AT(uint32, tornado_effect_state, 788) = 1;
                return result;
            }
            goto LABEL_51;
        }
        if (alive_player_target != 0 && arg_1 == 4) {
            if (AT(uint32, tornado_effect_state, 788)) {
                wide_1 = job_entity[0];
                *(Vec256 *)buffer_1 = block_244a20;
                *(uint64 *)&buffer_1[32] = 0;
                call_native_guarded(NATIVE_CLEAR_PED_TASKS_ADVANCED, &wide_1, 7u, &vector_1);
                result = tornado_effect_state;
                AT(uint32, tornado_effect_state, 788) = 0;
                return result;
            }
            goto LABEL_51;
        }
        if (alive_player_target == 0 || arg_1 != 5) {
            if (alive_player_target != 0 && arg_1 == 6) {
                wide_1 = job_entity[0];
                *(uint64 *)buffer_1 = faces_int_2cb5e8;
                *(uint128 *)&buffer_1[8] = 0u;
                return call_native_guarded(NATIVE_PLAY_PAIN, &wide_1, 5u, &vector_1);
            }
            goto LABEL_51;
        }
        if (face_preset_choice <= 0 || face_preset_choice > 58) {
        LABEL_51:
            text_5 = 0;
            return show_refusal_message(text_5);
        }
        wide_1 = job_entity[0];
        *(uint64 *)&buffer_1[16] = data_27a040[2 * face_preset_choice];
        *(Vec256 *)&buffer_1[24] = faces_block_244960;
        transform_bound_vertex(alive_player_target, (float *)&value_9, 0.0, 0.0, 0.0);
        *(uint64 *)buffer_1 = value_9;
        *(uint64 *)&buffer_1[8] = value_10;
        call_native_guarded(NATIVE_ADD_OWNED_EXPLOSION, &wide_1, 9u, &vector_1);
        result = is_menu_blocking_game_input();
        if (!(uint32)result && !is_invisibility_enabled) {
            result = (uint32)face_preset_choice;
            value_8 = 0x3F940003DC00000LL;
            if (!_bittest64(&value_8, (uint32)face_preset_choice)) {
                result = menu_frame_counter | 1u;
                AT(uint32, tornado_effect_state, 832) = result;
            }
        }
    }
    return result;
}

// ============================================================================
//  Skin And Head
// ============================================================================

// Probably: walks a chain of checked structures to one data block.
char *find_nested_ped_data(int64 pointer, int arg_1) {
    int64 pointer_2, pointer_3, pointer_4, value_3;
    int value_1, value_6;
    uint32 value_2, value_4;
    uint32 *pointer_5;
    char *value_5;

    pointer_2 = read_pointer_at_offset(pointer, 8 * arg_1 + 544);
    if (!pointer_2)
        return 0;
    if (AT(uint32, pointer_2, 464) > 0x1Du)
        return 0;
    pointer_3 = read_pointer_at_offset(pointer_2, 0x1E0u);
    if (!pointer_3)
        return 0;
    pointer_4 = pointer_3;
    if ((AT(uint16, pointer_3, 12) & 0xFFF) != 4)
        return 0;
    if ((AT(uint16, pointer_3, 16) & 0x1F80) != 0x1380)
        return 0;
    pointer_5 = (uint32 *)read_pointer_at_offset(pointer_3, 0x18u);
    value_1 = AT(uint32, pointer_4, 8);
    if (pointer_5 == 0 || (uint32)(value_1 - 1025) < 0xFFFFFC09)
        return 0;
    if ((pointer_5[2] & 0xCFFFFFFF) != 0x300028)
        return 0;
    value_2 = pointer_5[3];
    value_3 = (uint16)value_2;
    if ((uint16)value_2 != 48 * (pointer_5[2] >> 28) + 40)
        return 0;
    if ((value_2 & 0xFFF0000) != 0x200000 || value_2 >> 28 == 0 || value_2 >= 0x40000000)
        return 0;
    value_4 = (uint16)value_2 + 32 * (value_2 >> 28);
    if (value_4 > 4 * value_1)
        return 0;
    value_6 = pointer_5[4];
    value_5 = 0;
    if (value_4 == (uint16)value_6 && (value_6 & 0xFFF0000) == 0x5C0000)
        return (char *)pointer_5 + value_3;
    return value_5;
}

// Finds a record by address and 24-byte key.
int64 find_keyed_record(int64 arg_1, uint32 arg_2, uint64 *pointer_1) {
    int64 i, value_1;

    for (i = 0; 32LL * arg_2 != i; i += 32) {
        value_1 = arg_1 + ((uint32)i & 0xFFFFFFE0);
        if (value_1 == *pointer_1 && are_keys_equal(arg_1 + ((uint32)i & 0xFFFFFFE0), (int64)(pointer_1 + 4)))
            return value_1;
    }
    return 0;
}

// Compares two 24-byte keys.
int64 are_keys_equal(int64 arg_1, int64 text) {
    return (uint32)memcmp((uint64 *)arg_1, (uint64 *)text, 0x18u) == 0;
}

// Returns a correction from the brightness difference of two colors.
vec_f4 compute_skin_brightness_correction(uint8 *pointer_1, uint8 *pointer_2) {
    Vec128 result, vector_1, vector_2, vector_3;
    int value_1, value_2;

    value_1 = 54 * pointer_1[4] + 183 * pointer_1[5] + 19 * pointer_1[6];
    value_2 = 54 * pointer_2[4] + 183 * pointer_2[5] + 19 * pointer_2[6];
    if (value_1 - value_2 > 1536 || (result = AS(Vec128, 0u), value_2 - value_1 >= 1537)) {
        vector_2.m128_i32[0] = -1100920914;
        vector_2.m128_i32[1] = -1100920914;
        vector_2.m128_i32[2] = -1100920914;
        vector_2.m128_i32[3] = -1100920914;
        vector_1.m128_f32[0] = (float)((float)(value_1 - value_2) * 0.52999997) / (float)(value_1 + value_2);
        vector_3 = (Vec128)0x3E6147AEu;
        vector_3.m128_i32[0] = minf(0.22, vector_1.m128_f32[0]);
        return AS(vec_f4, v_blendvps(vector_3, vector_2, v_cmpltss(vector_1, (Vec128)0xBE6147AE)));
    }
    return AS(vec_f4, result);
}

// Returns green as a share of the color.
float get_green_share_of_color(uint8 *pointer_1) {
    int value_1, value_2;
    float result;

    value_1 = pointer_1[5];
    result = 0.0;
    value_2 = value_1 + pointer_1[4] + pointer_1[6];
    if (value_2)
        return (float)value_1 / (float)value_2;
    return result;
}

// Turns a value into a weight that fades around 0.21.
vec_f4 get_tone_blend_weight(int arg_1) {
    int128 wide_1, wide_2;
    Vec128 vector_1, vector_2;

    wide_1 = 0x3A83126Fu;
    *(float *)&wide_1 = (float)((float)arg_1 * 0.001) + -0.20999999;
    LOW32(wide_2) = 0x7FFFFFFF;
    DWORD1(wide_2) = 0x7FFFFFFF;
    DWORD2(wide_2) = 0x7FFFFFFF;
    HIGH32(wide_2) = 0x7FFFFFFF;
    vector_1 = (Vec128)(wide_1 & wide_2);
    vector_2 = (Vec128)0x3F800000u;
    vector_1.m128_f32[0] = (float)(vector_1.m128_f32[0] * -10.0) + 1.0;
    vector_2.m128_i32[0] = minf(1.0, vector_1.m128_f32[0]);
    return AS(vec_f4, v_andnps(v_cmpltss(vector_1, (Vec128)0), vector_2));
}

// Probably: reads an id and count from a ped's appearance data.
int64 read_ped_head_values(int64 entity, int64 text) {
    int64 value_1, value_4;
    uint32 value_2, value_3;
    int64 *pointer_1;

    value_1 = game_985520(AT(uint32, entity, 156));
    value_2 = 0;
    if (!(uint32)is_valid_pointer(value_1)) {
        value_3 = 0;
        goto LABEL_5;
    }
    value_3 = AT(uint32, value_1, 340);
    if (value_3 - 1 > 0x16) {
    LABEL_5:
        pointer_1 = 0;
        goto LABEL_6;
    }
    pointer_1 = *(int64 **)(value_1 + 344);
LABEL_6:
    if ((uint32)is_valid_pointer(pointer_1)) {
        value_4 = *pointer_1;
        if ((uint32)is_valid_pointer(value_4)) {
            value_2 = value_3;
            *(uint64 *)text = AT(uint64, value_4, 992);
            AT(uint32, text, 8) = AT(uint32, value_4, 1000);
        }
    }
    return value_2;
}

// Captures the face items without their kits.
int64 strip_face_kits(int64 arg_1, int arg_2) {
    int64 value_1, current_worn_item_buffer, value_3, i, value_4, value_6, value_8, j, current_worn_item_buffer_2, item_info_record,
        value_11, current_outfit_work_buffer, k, current_outfit_kit_count_pointer;
    int64 value_16, value_19, ii, item_info_record_2, value_23, value_24, current_ped_appearance_data_3, jj, value_28,
        current_ped_appearance_data_4, value_30, value_32;
    int value_2, worn_items, value_5, value_9, save_outfit_tag_maps_2, value_12, value_13, item_category_hash, value_17, value_18,
        current_ped_appearance_data_2, n, item_category_hash_2, value_21;
    int value_25, value_26, item_category_hash_3, value_29, value_31, value_33;
    uint32 value_7, value_10, value_14, value_15, m, value_20, value_27;
    uint64 capture_ped_appearance_2, current_ped_appearance_data, kk;
    uint8 value_22;
    uint32 *pointer_1;

    LOW32(value_1) = 0;
    if (get_entity_from_handle(preview_ped_handle) != preview_applied_ped)
        return (uint32)value_1;
    value_2 = DWORD1(outfits_block_2d1528);
    worn_items = 0;
    if (!DWORD1(outfits_block_2d1528))
        worn_items = read_worn_items(preview_ped_handle, worn_item_buffer);
    value_31 = 0;
    value_30 = 0;
    value_28 = 0;
    value_29 = 0;
    if (!value_2) {
        if ((uint32)(worn_items - 256) >= 0xFFFFFF03)
            goto LABEL_10;
    LABEL_8:
        LOW32(value_1) = 0;
        return (uint32)value_1;
    }
    if (!AT(uint32, outfit_kit_count_pointer, 4))
        goto LABEL_8;
LABEL_10:
    current_worn_item_buffer = worn_item_buffer;
    value_3 = worn_items & (uint32) ~(worn_items >> 31);
    for (i = 0; i != value_3; ++i) {
        value_4 = 0;
        pointer_1 = (uint32 *)(current_worn_item_buffer + 16 * i);
        value_5 = pointer_1[2];
        while (value_4 != 12) {
            if (value_5 == *(uint32 *)((char *)&faces_data_26c480 + value_4)) {
                if (*(uint32 *)((char *)&value_30 + value_4))
                    goto LABEL_8;
                *(uint32 *)((char *)&value_30 + value_4) = *pointer_1;
                *(uint32 *)((char *)&value_28 + value_4) = pointer_1[1];
            }
            value_4 += 4;
        }
    }
    value_32 = arg_1;
    value_6 = 0;
    value_33 = value_2;
    while (value_6 != 12) {
        if (!value_2 && !*(uint32 *)((char *)&value_30 + value_6))
            goto LABEL_8;
        if (!arg_2 || value_6 == 4) {
            LOW32(value_1) = 0;
            value_7 = AT(uint32, value_32, value_6);
            if (!value_7 || (uint32)get_item_category_hash(value_7) != *(uint32 *)((char *)&faces_data_26c480 + value_6))
                return (uint32)value_1;
        }
        value_2 = value_33;
        value_6 += 4;
    }
    value_8 = 16 * value_3;
    for (j = 0; value_8 != j; j += 16) {
        current_worn_item_buffer_2 = worn_item_buffer;
        item_info_record = find_item_info_record(*(uint32 *)(worn_item_buffer + j + 8));
        if (item_info_record) {
            if ((uint8)(AT(uint8, item_info_record, 18) - 2) <= 4u) {
                value_9 = *(uint32 *)(current_worn_item_buffer_2 + j + 12);
                if (value_9) {
                    current_ped_appearance_data_4 = ped_appearance_data;
                    if ((uint32)does_list_contain_item(ped_appearance_data, value_9)) {
                        value_10 = AT(uint32, current_worn_item_buffer_2, j);
                        if (!(uint32)does_list_contain_item(current_ped_appearance_data_4, value_10))
                            remove_outfit_kit(preview_ped_handle, captured_outfit_header, value_10);
                    }
                }
            }
        }
    }
    LOW32(value_1) = 0;
    capture_ped_appearance_2 = AT(uint32, ped_appearance_data, 76);
    if ((uint32)(capture_ped_appearance_2 - 256) >= 0xFFFFFF01) {
        value_11 = AT(uint64, ped_appearance_data, 80);
        if (value_11) {
            current_outfit_work_buffer = outfit_work_buffer;
            for (k = 0; capture_ped_appearance_2 != k; ++k) {
                *(uint32 *)(current_outfit_work_buffer + 8 * k) = *(uint32 *)(value_11 + 8 * k);
                *(uint32 *)(current_outfit_work_buffer + 8 * k + 4) = *(uint32 *)(value_11 + 8 * k + 4);
            }
            if (!value_33) {
                write_log_line("face unkit: captured %d items", capture_ped_appearance_2);
                save_outfit_tag_maps_2 = save_outfit_tag_maps(ped_appearance_data, capture_ped_appearance_2);
                current_outfit_kit_count_pointer = outfit_kit_count_pointer;
                *(uint32 *)outfit_kit_count_pointer = save_outfit_tag_maps_2;
                AT(uint32, current_outfit_kit_count_pointer, 4) = 1;
                current_outfit_work_buffer = outfit_work_buffer;
                memcpy((uint128 *)(current_outfit_kit_count_pointer + 8), (char *)outfit_work_buffer, 8LL * save_outfit_tag_maps_2);
            }
            if (arg_2) {
                current_ped_appearance_data = 0;
                value_12 = 0;
                value_13 = 0;
            LABEL_46:
                if (current_ped_appearance_data != capture_ped_appearance_2) {
                    value_14 = *(uint32 *)(current_outfit_work_buffer + 8 * current_ped_appearance_data);
                    current_ped_appearance_data_4 = current_ped_appearance_data;
                    item_category_hash = get_item_category_hash(value_14);
                    current_ped_appearance_data = current_ped_appearance_data_4;
                    value_15 = value_14;
                    current_outfit_work_buffer = outfit_work_buffer;
                    value_16 = 0;
                    for (m = 0;; ++m) {
                        if (value_16 == 12) {
                            ++current_ped_appearance_data;
                            goto LABEL_46;
                        }
                        if (item_category_hash != *(uint32 *)((char *)&faces_data_26c480 + value_16)) {
                            current_ped_appearance_data_2 = value_12;
                            goto LABEL_61;
                        }
                        if (_bittest(&value_13, m))
                            goto LABEL_83;
                        value_17 = 1 << m;
                        if (!value_33)
                            break;
                        value_18 = value_13 | value_17;
                        current_ped_appearance_data_2 = current_ped_appearance_data;
                        value_13 = value_18;
                        if (value_16 != 4)
                            goto LABEL_59;
                    LABEL_61:
                        value_16 += 4;
                        value_12 = current_ped_appearance_data_2;
                    }
                    if (value_15 != *(uint32 *)((char *)&value_30 + value_16))
                        goto LABEL_83;
                    value_18 = value_13 | value_17;
                    if (value_16 == 4) {
                        current_ped_appearance_data_2 = current_ped_appearance_data;
                    } else {
                        if (*(uint32 *)(current_outfit_work_buffer + 8 * current_ped_appearance_data + 4) !=
                            *(uint32 *)((char *)&value_28 + value_16)) {
                            value_13 = value_18;
                            goto LABEL_83;
                        }
                    LABEL_59:
                        AT(uint32, value_32, value_16) = value_15;
                        *(uint32 *)((char *)&preview_item_pair + value_16 + 44) =
                            *(uint32 *)(current_outfit_work_buffer + 8 * current_ped_appearance_data + 4);
                        current_ped_appearance_data_2 = value_12;
                    }
                    value_13 = value_18;
                    goto LABEL_61;
                }
            LABEL_83:
                LOW32(value_1) = 0;
                if (current_ped_appearance_data >= capture_ped_appearance_2 && value_13 == 7) {
                    value_23 = (uint32)(2 * value_12);
                    LOW32(value_1) = 1;
                    value_24 = AT(uint64, ped_appearance_data, 80);
                    *(uint32 *)(value_24 + 4 * value_23) = AT(uint32, value_32, 4);
                    faces_int_2de9a8 = 1155669136;
                    *(uint32 *)(value_24 + 4 * value_23 + 4) = 1155669136;
                }
            } else {
                value_19 = 0;
                AT(uint32, ped_appearance_data, 76) = 0;
                while (value_19 != 3) {
                    if (!(uint32)append_item_to_list(ped_appearance_data, *(uint32 *)(value_32 + 4 * value_19++), 1155669136))
                        goto LABEL_8;
                }
                for (n = 0; n != 2; ++n) {
                    for (ii = 0; capture_ped_appearance_2 != ii; ++ii) {
                        value_20 = *(uint32 *)(outfit_work_buffer + 8 * ii);
                        item_category_hash_2 = get_item_category_hash(value_20);
                        if (value_20 && item_category_hash_2 != -1762808228 && item_category_hash_2 != -366693282 &&
                            item_category_hash_2 != 931844364) {
                            item_info_record_2 = find_item_info_record(item_category_hash_2);
                            value_21 = 0;
                            if (item_info_record_2) {
                                value_22 = AT(uint8, item_info_record_2, 18);
                                if (value_22 >= 2u)
                                    value_21 = value_22 < 7u;
                            }
                            if (value_21 == n &&
                                !(uint32)append_item_to_list(ped_appearance_data, value_20, *(uint32 *)(outfit_work_buffer + 8 * ii + 4)))
                                goto LABEL_8;
                        }
                    }
                }
                current_ped_appearance_data_3 = ped_appearance_data;
                for (jj = 0; jj != 3; ++jj) {
                    value_25 = *(uint32 *)(value_32 + 4 * jj);
                    LOW32(value_1) = 0;
                    if (!(uint32)does_list_contain_item(current_ped_appearance_data_3, value_25))
                        return (uint32)value_1;
                    value_26 = *((uint32 *)&value_30 + jj);
                    if (value_26 != value_25) {
                        if ((uint32)does_list_contain_item(current_ped_appearance_data_3, value_26))
                            return (uint32)value_1;
                    }
                }
                for (kk = 0; capture_ped_appearance_2 != kk; ++kk) {
                    value_27 = *(uint32 *)(outfit_work_buffer + 8 * kk);
                    item_category_hash_3 = get_item_category_hash(value_27);
                    if (item_category_hash_3 != -1762808228 && item_category_hash_3 != -366693282 && item_category_hash_3 != 931844364 &&
                        !(uint32)does_list_contain_item(ped_appearance_data, value_27))
                        break;
                }
                return kk >= capture_ped_appearance_2;
            }
        }
    }
    return (uint32)value_1;
}

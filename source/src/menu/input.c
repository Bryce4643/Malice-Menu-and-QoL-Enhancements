// ============================================================================
//  Input
//  Controller, stick, motion, mouse and hotkey input, and keeping it from the
//  game while the menu is used.
//
//  In this file:
//    Reading Buttons                              10
//    Sticks And Triggers                          9
//    Motion And USB                               7
//    Hotkeys And Repeats                          7
//    Blocking Game Input                          9
//    Pointer And Loader                           4
// ============================================================================

#include "functions.h"

// ============================================================================
//  Reading Buttons
// ============================================================================

// Tells whether a button was pressed and marks it as used.
int64 take_button_press(int arg_1) {
    if ((arg_1 & player_state_flags) == 0)
        return 0;
    taken_button_mask |= arg_1;
    return 1;
}

// Tracks a button and reports a tap or a hold.
int64 detect_tap_or_hold(int64 arg_1, int arg_2, int arg_3) {
    int64 result;
    uint32 value_1;

    if (arg_2) {
        AT(uint32, arg_1, 4) = 0;
        if (AT(uint8, arg_1, 8)) {
            result = 0;
            if (!AT(uint8, arg_1, 9) && (uint32)(arg_3 - *(uint32 *)arg_1) >= 0xF) {
                AT(uint8, arg_1, 9) = 1;
                return 1;
            }
        } else {
            result = 0;
            AT(uint16, arg_1, 8) = 1;
            *(uint32 *)arg_1 = arg_3;
        }
    } else {
        result = 0;
        if (AT(uint8, arg_1, 8)) {
            value_1 = AT(uint32, arg_1, 4) + 1;
            AT(uint32, arg_1, 4) = value_1;
            if (value_1 >= 4)
                AT(uint16, arg_1, 8) = 0;
        }
    }
    return result;
}

// Returns which of three particular keys is down.
int64 get_special_key_pressed(void) {
    if (!(int_2f3834 | int_2cb3b8))
        return 0;
    if ((uint32)is_key_down(230))
        return 2;
    if ((uint32)is_key_down(233))
        return 4;
    return is_key_down(244);
}

extern Vec256 ymmword_2DF5C0;

// Checks a key code against the currently pressed keys.
int64 is_key_down(int arg_1) {
    int64 result;
    int value_1, value_3;
    uint64 value_2;
    bool value_4;

    if (!is_menu_open)
        return 0;
    result = 1;
    if (menu_page_number != arg_1) {
        value_1 = 8;
        if ((menu_tab_depth & ~(menu_tab_depth >> 31)) < 8)
            value_1 = menu_tab_depth & ~(menu_tab_depth >> 31);
        value_2 = 0;
        value_3 = 4 * value_1;
        while (value_3 != value_2) {
            value_4 = LOW32(ymmword_2DF5C0.m256_f32[value_2 / 4]) == arg_1;
            value_2 += 4LL;
            if (value_4)
                return result;
        }
        return 0;
    }
    return result;
}

// Probably: chooses a state code from four flags.
int64 get_key_state_code(int arg_1, int arg_2, int arg_3, int arg_4) {
    int64 result;

    result = 0;
    if (!arg_4) {
        if (arg_2) {
            return 3;
        } else {
            result = (uint32)(arg_3 == 1) + 1;
            if (!arg_1)
                return 0;
        }
    }
    return result;
}

// Returns the button bits of the current step of a sequence.
int64 get_scripted_button_mask(void) {
    int64 result;

    result = 0;
    if (!int_2f46ec && (uint32)scripted_camera_step <= 7)
        return (uint8)(data_243e98[scripted_camera_step] | byte_2f46e0);
    return result;
}

// Returns the button mask for the configured key combination.
int64 get_bound_button_mask(void) {
    int configured_button_code;
    int64 result;

    configured_button_code = get_configured_button_code(1);
    result = 0;
    if (configured_button_code == 4)
        result = get_configured_button_code(0);
    if (!bound_button_choice_two)
        return data_27d726[bound_button_choice_one] | (uint32)result;
    return result;
}

// Returns the button code for one of the two configurable bindings.
int64 get_configured_button_code(int arg_1) {
    int64 current_menu_open_first_button, current_menu_open_second_button;
    char *text_1;

    current_menu_open_first_button = (uint32)menu_open_first_button;
    current_menu_open_second_button = (uint32)menu_open_second_button;
    if ((uint32)menu_open_first_button >= 7uLL || (uint32)menu_open_second_button >= 5uLL) {
        current_menu_open_first_button = 0;
        current_menu_open_second_button = 0;
    }
    text_1 = (char *)&data_27d726 + 2 * current_menu_open_first_button;
    if (arg_1)
        text_1 = (char *)&data_27d71c + 2 * current_menu_open_second_button;
    return *(uint16 *)text_1;
}

// Gathers newly pressed buttons from the pad history.
int64 collect_new_button_presses(int64 arg_1, int arg_2) {
    uint64 value_1, value_5, value_6;
    int value_2, value_3, value_7;
    int64 result, value_4;

    value_1 = input_long_301e50;
    value_2 = input_int_301e40;
    value_3 = 120 * arg_2;
    result = 0;
    value_4 = 0;
    value_5 = 0;
    while (value_3 != (uint32)value_4) {
        if (*(uint8 *)(arg_1 + value_4 + 76) > 1u)
            return 0xFFFFFFFFLL;
        value_6 = *(uint64 *)(arg_1 + value_4 + 80);
        if (value_6 < value_5)
            return 0xFFFFFFFFLL;
        if (value_6 > value_1) {
            value_7 = AT(uint32, arg_1, value_4);
            input_long_301e50 = *(uint64 *)(arg_1 + value_4 + 80);
            input_int_301e40 = value_7;
            result = value_7 & ~value_2 | (uint32)result;
            value_2 = value_7;
            value_1 = value_6;
        }
        value_4 += 120;
        value_5 = value_6;
    }
    return result;
}

// Returns the text name of a controller button.
char *get_button_name_text(int arg_1) {
    int64 value_1;
    int value_2;
    char *result;

    result = (char *)&input_data_27b048;
    value_1 = 22;
    while (--value_1) {
        value_2 = (uint8)result[46];
        result += 24;
        if (arg_1 == value_2)
            return result;
    }
    result = "R";
    if (arg_1 == 17)
        return "L";
    return result;
}

// ============================================================================
//  Sticks And Triggers
// ============================================================================

// Probably: returns one of two constants by a device flag bit.
float get_axis_dead_zone(int64 arg_1) {
    return input_data_242cd0[(AT(uint8, arg_1, 8) & 1) == 0];
}

// Converts a stick byte to -1..1 and zeroes values inside the deadzone. Careful: this C does not know where the
// original gets xmm0 from; the ELF uses the exact code.
// clang-format off
int128  read_stick_axis_deadzoned(int arg_1)
{
  Vec128 _XMM1;
  int128 wide_1, wide_2, result;

  // Never set in the original either: leftovers of the registers.
  memset_zero(result);
  LOW32(wide_2) = 0x7FFFFFFF;
  DWORD1(wide_2) = 0x7FFFFFFF;
  DWORD2(wide_2) = 0x7FFFFFFF;
  HIGH32(wide_2) = 0x7FFFFFFF;
  *(float *)&wide_1 = (float)((float)arg_1 + -128.0) / 127.0;
  _XMM1 = AS(Vec128, wide_1 & wide_2);
  __asm
  {
    vcmpltss xmm1, xmm1, cs:int_240234
    vandnps xmm0, xmm1, xmm0
  }
  return result;
}
// clang-format on

// Reads a game control value and zeroes it inside the deadzone.
vec_f4 read_control_axis_deadzoned(uint32 arg_1) {
    uint32 control_normal;
    uint128 wide_1;

    control_normal = call_native_with_arguments(NATIVE_GET_CONTROL_NORMAL, 2u, 0, arg_1, 0, 0);
    LOW32(wide_1) = 0x7FFFFFFF;
    DWORD1(wide_1) = 0x7FFFFFFF;
    DWORD2(wide_1) = 0x7FFFFFFF;
    HIGH32(wide_1) = 0x7FFFFFFF;
    return AS(vec_f4, v_andnps(v_cmpltss((Vec128)(control_normal & wide_1), (Vec128)0x3E19999Au), (Vec128)control_normal));
}

// Turns a raw stick value into -1..1 with a 0.15 dead zone.
float apply_stick_deadzone(int arg_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6;

    vector_1.m128_f32[0] = (float)arg_1 / 127.0;
    vector_2 = (Vec128)0x3F800000u;
    vector_3.m128_i32[0] = -1082130432;
    vector_3.m128_i32[1] = -1082130432;
    vector_3.m128_i32[2] = -1082130432;
    vector_3.m128_i32[3] = -1082130432;
    vector_4.m128_i32[0] = -1105618534;
    vector_4.m128_i32[1] = -1105618534;
    vector_4.m128_i32[2] = -1105618534;
    vector_4.m128_i32[3] = -1105618534;
    vector_2.m128_i32[0] = minf(1.0, vector_1.m128_f32[0]);
    vector_5 = v_blendvps(vector_2, vector_3, v_cmpltss(vector_1, (Vec128)0xBF800000));
    vector_6 = (Vec128)0x3E19999Au;
    vector_6.m128_i32[0] = minf(0.15000001, vector_5.m128_f32[0]);
    return (float)(vector_5.m128_f32[0] - v_blendvps(vector_6, vector_4, v_cmpltss(vector_5, (Vec128)0xBE19999A)).m128_f32[0]) / 0.85000002;
}

// Converts a stick byte to -1..1 with a dead zone.
int64 read_stick_axis(int arg_1) {
    int64 result;

    result = (uint32)(arg_1 - 113);
    if ((uint8)(arg_1 - 113) >= 0x1Fu)
        return AS(int64, clamp_symmetric(AS(vec_f4, (float)((uint8)arg_1 - 128) / 127.0), AS(vec_f4, 1.0)));
    return result;
}

// Turns a stick byte into -1 to 1 with a 0.15 dead zone.
vec_f4 apply_stick_deadzone_1cd31d(int arg_1) {
    Vec128 result, vector_1;
    float amount_1;

    amount_1 = maxf(-1.0, (float)(arg_1 - 128) / 127.0);
    result = (Vec128)0xBF800000;
    result.m128_f32[0] = amount_1;
    if (amount_1 <= 0.15000001) {
        vector_1 = result;
        vector_1.m128_f32[0] = (float)(amount_1 + 0.15000001) / 0.85000002;
        return AS(vec_f4, (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpltss(result, (Vec128)0xBE19999A)) & *(uint128 *)&vector_1));
    } else {
        result.m128_f32[0] = (float)(amount_1 + -0.15000001) / 0.85000002;
    }
    return AS(vec_f4, result);
}

// Turns a stick value into -1 to 1 with a 0.08 dead zone.
float normalize_trigger_axis(int arg_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    float result;
    int128 wide_1;

    vector_1.m128_f32[0] = (float)arg_1 / 127.0;
    vector_2 = (Vec128)0x3F800000u;
    vector_3.m128_i32[0] = -1082130432;
    vector_3.m128_i32[1] = -1082130432;
    vector_3.m128_i32[2] = -1082130432;
    vector_3.m128_i32[3] = -1082130432;
    vector_2.m128_i32[0] = minf(1.0, vector_1.m128_f32[0]);
    vector_4 = v_blendvps(vector_2, vector_3, v_cmpltss(vector_1, (Vec128)0xBF800000));
    vector_7 = vector_4;
    vector_4.m128_f32[0] = absolute_value_drone(vector_4.m128_f32[0]);
    vector_5 = vector_4;
    result = 0.0;
    if (vector_5.m128_f32[0] >= 0.079999998) {
        vector_6 = vector_5;
        vector_6.m128_f32[0] = vector_5.m128_f32[0] + -0.079999998;
        LOW32(wide_1) = 0x80000000;
        DWORD1(wide_1) = 0x80000000;
        DWORD2(wide_1) = 0x80000000;
        HIGH32(wide_1) = 0x80000000;
        return v_blendvps(vector_6, (Vec128)(*(uint128 *)&vector_6 ^ wide_1), v_cmpltss(vector_7, (Vec128)0)).m128_f32[0] / 0.92000002;
    }
    return result;
}

// Turns a trigger byte into 0 to 1 with a dead zone of 16.
vec_f4 normalize_trigger_pressure(int arg_1) {
    Vec128 vector_1, vector_2;

    vector_1 = (Vec128)0x3F800000u;
    vector_2.m128_f32[0] = (float)(arg_1 - 16) / 230.0;
    vector_1.m128_i32[0] = minf(1.0, vector_2.m128_f32[0]);
    return AS(vec_f4, v_andnps(v_cmpltss(vector_2, (Vec128)0), vector_1));
}

// Raises a stick value toward full according to a second input past a threshold.
int64 merge_analog_override(int arg_1, float amount_1, float amount_2, float amount_3) {
    int64 result;
    float amount_4, amount_5, amount_6;
    uint32 value_1;

    result = 0;
    amount_4 = maxf(AS_FLOAT(LOW32(amount_1) ^ 0x80000000), amount_1);
    if (amount_4 > amount_2) {
        amount_5 = amount_3 * (float)(amount_4 - amount_2);
        if (amount_5 >= 1.0) {
            value_1 = 127;
        } else {
            value_1 = 127;
            amount_6 = (float)(amount_5 * (float)(127 - arg_1)) + (float)arg_1;
            if (((int)(float)(amount_6 + 0.5) & ~((int)(float)(amount_6 + 0.5) >> 31)) < 127)
                value_1 = (int)(float)(amount_6 + 0.5) & ~((int)(float)(amount_6 + 0.5) >> 31);
        }
        result = -value_1;
        if (amount_1 >= 0.0)
            return value_1;
    }
    return result;
}

// ============================================================================
//  Motion And USB
// ============================================================================

// Probably: records a new device in a slot table and forwards the call.
int64 hook_device_open_call(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, uint32 arg_6) {
    int64 current_motion_device_state, value_1, value_2, value_3, value_5, value_6, skeleton_bone_data, value_8, value_9, value_11,
        value_12, value_13, value_14, value_15;
    int64 value_17;
    uint64 value_4;
    int does_map_match, is_finite_float_2;
    int value_7, value_16, value_18;
    int128 wide_1, wide_2;
    bool value_10;
    float amount_1;
    int64 *pose_buffer;
    float buffer_1[6];

    current_motion_device_state = motion_device_state;
    value_15 = arg_4;
    value_14 = arg_3;
    value_1 = arg_6;
    value_2 = arg_1;
    value_3 = 13472;
    value_4 = 0;
    value_5 = 0;
    while (current_motion_device_state && value_4 <= 0x1F && !value_5) {
        value_6 = AT(uint64, current_motion_device_state, value_3);
        current_motion_device_state = motion_device_state;
        value_5 = motion_device_state + value_3;
        if (value_6 != arg_2)
            value_5 = 0;
        ++value_4;
        value_3 += 37248;
    }
    if (current_motion_device_state && AT(uint64, current_motion_device_state, 11440) == arg_2) {
        value_17 = arg_1;
        if (value_18 != 1 || arg_1 == 0) {
            if (value_18 == 2) {
                does_map_match = does_face_map_match((int64 *)(current_motion_device_state + 10392), arg_2, value_15);
                value_2 = value_17;
                if (does_map_match) {
                    value_7 = AT(uint32, current_motion_device_state, 10792);
                    value_13 = arg_5;
                    value_12 = value_1;
                    LOW32(wide_1) = 0x7FFFFFFF;
                    DWORD1(wide_1) = 0x7FFFFFFF;
                    DWORD2(wide_1) = 0x7FFFFFFF;
                    HIGH32(wide_1) = 0x7FFFFFFF;
                    value_8 = 0;
                    value_16 = value_7 | 1;
                    AT(uint32, current_motion_device_state, 10792) = value_7 | 1;
                    wide_2 = wide_1;
                    AT(uint32, current_motion_device_state, 10796) = (*(uint64 *)GAME_EB99614);
                    value_9 = AT(uint16, current_motion_device_state, 10400);
                    while (value_9 != value_8) {
                        *(uint128 *)buffer_1 = *(uint32 *)(value_14 + 4LL * *(uint16 *)(current_motion_device_state + 2 * value_8 + 10404));
                        is_finite_float_2 = is_finite_float(buffer_1[0]);
                        value_10 = 0;
                        amount_1 = 0.0;
                        if (is_finite_float_2)
                            amount_1 = buffer_1[0];
                        value_2 = value_17;
                        *(float *)(current_motion_device_state + 4 * value_8 + 10800) = amount_1;
                        if (is_finite_float_2) {
                            if (*(uint8 *)(current_motion_device_state + value_8 + 10660))
                                value_10 = (remote_pose_part_mask & 6) != 0 && AS_FLOAT(LOW32(buffer_1[0]) & wide_2) > 0.0049999999;
                            else
                                value_10 = 1;
                        }
                        *(uint8 *)(current_motion_device_state + value_8++ + 11312) = value_10;
                    }
                    AT(uint32, current_motion_device_state, 10792) = value_16 + 1;
                    arg_5 = value_13;
                }
            }
        } else {
            skeleton_bone_data = get_skeleton_bone_data(arg_1);
            AT(uint64, current_motion_device_state, 11456) = skeleton_bone_data;
            pose_buffer = (int64 *)find_face_pose_buffer(skeleton_bone_data, &value_11);
            AT(uint32, current_motion_device_state, 11464) = (*(uint64 *)GAME_EB99614);
            if (pose_buffer)
                build_face_control_map(current_motion_device_state + 10392, pose_buffer);
            value_2 = value_17;
        }
    }
    if (value_5)
        return apply_remote_pose_to_ped(value_5, value_2, arg_2, value_14, value_15, arg_5);
    else
        return 0;
}

// Probably: per-frame processing of connected input device slots and their timers.
int64 poll_usb_input_devices(void) {
    int64 result, ped_skeleton, value_4, value_6, ped_skeleton_2, ped_network_object, ped_network_object_2, value_13, value_14,
        game_global_pointer_3;
    uint64 value_1, value_3, value_5, value_7, value_8, value_9, value_12, ped, ped_2, ped_skeleton_3;
    Vec128 vector_1, vector_2;
    int32 value_2, value_11;
    int value_10, value_15, value_16;
    Vec128 *current_motion_device_state;
    uint8 *game_global_pointer;
    uint8 *game_global_pointer_2;
    Vec128 *pointer_1;

    current_motion_device_state = (Vec128 *)motion_device_state;
    if (!motion_device_state || !is_online_look_sync_enabled || !AT(uint8, game_world_state, 10402) || is_menu_shutting_down ||
        !AT(uint64, motion_device_state, 11472))
        goto LABEL_5;
    game_global_pointer = (uint8 *)read_game_global_pointer(GAME_E0DBCB0);
    game_global_pointer_2 = game_global_pointer;
    if (game_global_pointer)
        ped_skeleton = get_ped_skeleton(game_global_pointer);
    else
        ped_skeleton = 0;
    value_1 = current_motion_device_state[717].m128_u64[0] + get_time_microseconds();
    vector_1 = (Vec128)(*(uint64 *)GAME_EB9961C);
    value_2 = (*(uint64 *)GAME_EB99614);
    value_3 = current_motion_device_state[717].m128_u64[1];
    value_4 = 1;
    if (current_motion_device_state[718].m128_i32[2] == (*(uint64 *)GAME_EB99614)) {
        if (value_3) {
            value_5 = current_motion_device_state[718].m128_u64[0];
            goto LABEL_24;
        }
        goto LABEL_17;
    }
    if (!value_3) {
    LABEL_17:
        value_3 = 0;
        goto LABEL_18;
    }
    vector_2 = (Vec128)0x3E4CCCCDu;
    vector_2.m128_f32[0] = minf(0.2, (*(uint64 *)GAME_EB9961C)) * 1000000.0;
    vector_1 = v_andnps(v_cmpltss((Vec128)(*(uint64 *)GAME_EB9961C), (Vec128)0), vector_2);
    value_6 = (int64)vector_1.m128_f32[0];
    vector_1.m128_f32[0] = vector_1.m128_f32[0] - 9.223372e18;
    value_4 = value_6 | (value_6 >> 63) & (int64)vector_1.m128_f32[0];
LABEL_18:
    value_3 += value_4;
    current_motion_device_state[717].m128_u64[1] = value_3;
    value_7 = current_motion_device_state[718].m128_u64[0];
    value_8 = value_1 - value_3 - value_7;
    if (value_8 - 250001 >= 0xFFFFFFFFFFF85EDFLL) {
        if (value_8 - 45001 > 0xFFFFFFFFFFFEA06ELL)
            value_15 = 16;
        else
            value_15 = 2;
        value_8 = (int)value_8 / value_15;
    }
    value_5 = value_7 + value_8;
    current_motion_device_state[718].m128_u64[0] = value_5;
    current_motion_device_state[718].m128_i32[2] = value_2;
LABEL_24:
    value_9 = value_3 + value_5;
    if ((uint32)is_valid_pointer(ped_skeleton)) {
        game_global_pointer_3 = (int64)game_global_pointer_2;
        ped_skeleton_2 = ped_skeleton;
        pointer_1 = current_motion_device_state + 225;
        value_10 = current_motion_device_state[649].m128_i32[0] | 1;
        current_motion_device_state[649].m128_i32[0] = value_10;
        ped_skeleton_3 = ped_skeleton_2;
        if ((uint32)((int64 (*)())capture_ped_bone_pose)(&current_motion_device_state[225], current_motion_device_state,
                                                         *(double *)vector_1.m128_u64)) {
            if (input_int_2ca8cc)
                value_1 = value_9;
            pointer_1->m128_u64[0] = value_1;
            if (!value_1)
                goto LABEL_38;
            ped_network_object = get_ped_network_object(game_global_pointer_3);
            if (ped_network_object) {
                value_16 = 1;
            LABEL_35:
                value_11 = value_16;
                ped_network_object_2 = ped_network_object;
                compute_motion_rotation_delta((double *)(ped_network_object + 64), *(double **)(ped_skeleton_3 + 8),
                                              current_motion_device_state + 230, current_motion_device_state + 229, AS(vec_f4, vector_1));
                current_motion_device_state[225].m128_i32[2] = value_16;
                current_motion_device_state[715].m128_u64[1] = ped_network_object_2;
                if (motion_capture_callback)
                    value_11 = current_motion_device_state[225].m128_i32[2] |
                               (16 * capture_ped_motion_state((int64)&current_motion_device_state[231], ped_network_object_2));
                current_motion_device_state[225].m128_i32[2] = value_11;
                goto LABEL_38;
            }
            if (pointer_1->m128_u64[0]) {
                ped_network_object = long_2e6398;
                if (long_2e6398) {
                    value_16 = 32;
                    goto LABEL_35;
                }
            }
        } else {
            pointer_1->m128_u64[0] = 0;
        }
    LABEL_38:
        current_motion_device_state[649].m128_i32[0] = value_10 + 1;
        ++input_event_counters[0];
        current_motion_device_state[715].m128_u64[0] = ped_skeleton_3;
    }
    value_12 = value_9 - 100000;
    current_motion_device_state[719].m128_i32[0] = (*(uint64 *)GAME_EB99614);
    value_13 = (int64)&current_motion_device_state[842];
    value_14 = 32;
    while (value_14-- != 0) {
        if (*(uint64 *)value_13) {
            if ((uint32)((*(uint64 *)GAME_EB99614) - AT(uint32, value_13, 12)) <= 2) {
                ped = get_ped_by_pool_index(AT(uint32, value_13, 16) & 0x1FFFF);
                if (ped) {
                    ped_2 = ped;
                    if (AT(uint32, ped, 156) == AT(uint32, value_13, 16) && *(uint64 *)value_13 == get_ped_skeleton((uint8 *)ped) &&
                        (uint32)try_lock_spinlock((volatile int32 *)(value_13 + 8))) {
                        if (input_int_2ca8d0 && AT(float, value_13, 24) >= 1.0)
                            fit_pose_to_skeleton(value_13, *(int64 **)value_13);
                        blend_face_pose_values(value_13, 2);
                        process_motion_input_reports(value_13, ped_2, value_12);
                        AT(uint32, value_13, 8) = 0;
                    }
                }
            }
        }
        value_13 += 37248;
    }
    if (remote_move_callback)
        apply_remote_move_parameters();
LABEL_5:
    result = online_hit_table;
    if (online_hit_table) {
        AT(uint32, online_hit_table, 7184) = (*(uint64 *)GAME_EB99614);
        LOW8(result) = collect_world_events();
    }
    return result;
}

// Records the longest interval between reports in milliseconds.
uint64 measure_report_interval(int arg_1, uint64 arg_2, uint64 *pointer_1) {
    uint64 value_1, value_3, result;
    bool value_2, value_4;

    value_1 = *pointer_1;
    value_2 = *pointer_1 == 0;
    value_3 = arg_2 - *pointer_1;
    value_4 = arg_2 < value_1 || value_3 == 0;
    result = 0;
    if (!value_2 && !value_4)
        result = value_3 / 0x3E8;
    if ((uint32)result <= 0xEA5F && (uint32)result > input_event_counters[arg_1])
        input_event_counters[arg_1] = result;
    *pointer_1 = arg_2;
    return result;
}

// Probably: derives rotation and movement differences from two motion samples.
void compute_motion_rotation_delta(double *pointer_1, double *pointer_2, Vec128 *pointer_3, Vec128 *pointer_4, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_4;
    double amount_1;

    get_entity_rotation_quaternion(pointer_1);
    vector_4 = v_mulps(vector_1, (Vec128)block_240d20);
    get_entity_rotation_quaternion(pointer_2);
    vector_2.m128_u64[1] = vector_4.m128_u64[1];
    multiply_quaternions(AS(vec_f4, *(double *)vector_4.m128_u64), AS(vec_f4, *(double *)vector_4.m128_u64));
    ((vec_f4 (*)())normalize_vector4)();
    *pointer_3 = vector_4;
    *(double *)vector_2.m128_u64 = get_entity_position(pointer_2);
    vector_3 = vector_2;
    *(double *)vector_2.m128_u64 = get_entity_position(pointer_1);
    *(uint64 *)&amount_1 = v_subps(vector_3, vector_2).m128_u64[0];
    vector_2.m128_u64[1] = vector_4.m128_u64[1];
    *(double *)vector_2.m128_u64 = AS(double, rotate_vector_by_quaternion(AS(vec_f4, *(double *)vector_4.m128_u64), AS(vec_f4, amount_1)));
    *pointer_4 = vector_2;
}

// Probably: reads queued device reports and turns motion into aim or steering.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/menu/input.s.
void process_motion_input_reports(int64 arg_1, uint64 arg_2, uint64 arg_3) {
    Vec128 vector_1, vector_2, vector_3, vector_4, normalize_vector4_2, normalize_vector4_3, vector_5, vector_6, normalize_vector4_4,
        normalize_vector4_5, normalize_vector4_6, vector_7, vector_8;
    Vec128 vector_9, vector_10, vector_11, normalize_vector4_7, vector_12, vector_13, vector_14, normalize_vector4_8, vector_15, vector_16,
        vector_17, normalize_vector4_9, normalize_vector4_10, normalize_vector4_11;
    int64 value_1, value_2, i, m, value_13, value_14, value_15, value_16, value_19, k, value_24, value_26, value_31, value_38;
    int64 value_44, value_46, value_50, value_51, value_53, n, value_56;
    uint64 value_3, j, value_6, value_7, value_8, time_microseconds, value_12, value_18, value_20, value_23, value_25, value_29, value_30,
        value_32;
    uint64 value_33, value_34, value_35, value_36, time_microseconds_2, value_37, value_39, value_41, value_43, value_45, value_55,
        value_58, value_60;
    char value_4, value_5, value_57;
    uint32 value_9, value_28, value_52;
    int value_10, value_11, value_21, value_22, value_27, value_47, value_49;
    int32 value_17;
    float amount_1, interpolate_pose_snapshots_2, amount_3, amount_4, amount_5;
    bool value_40, value_54, dot_product_4d_2;
    int8 value_42, value_48;
    double amount_2;
    uint32 value_59;
    uint128 *pointer_1;
    char *text_1;
    uint64 *pointer_2;
    uint128 *pointer_3;
    uint64 *pointer_4;
    const void *pointer_5;
    uint32 *pointer_6;
    uint32 *pointer_7;
    uint128 *pointer_8;

    value_1 = motion_device_state + 11508;
    normalize_vector4_11.m128_u64[0] = motion_device_state;
    if (!(uint32)try_lock_spinlock((volatile int32 *)(motion_device_state + 11508)))
        return;
    value_58 = arg_2;
    value_2 = arg_1 + 7632;
    value_3 = 0;
    for (i = 0; i != 27136; i += 3392) {
        if (AT(uint64, value_2, i) > value_3)
            value_3 = AT(uint64, value_2, i);
    }
    pointer_7 = (uint32 *)value_1;
    value_60 = arg_3;
    pointer_8 = (uint128 *)(normalize_vector4_11.m128_u64[0] + 12500);
    for (j = 0;; j = (uint32)(normalize_vector4_9.m128_i32[0] + 1)) {
        normalize_vector4_9.m128_u64[0] = j;
        if ((uint32)j == 8)
            break;
        value_4 = AT(uint8, arg_1, 20);
        if (!value_4 || !online_shared_props || !remote_interpolation_data)
            break;
        value_5 = AT(uint8, remote_interpolation_data, 16920);
        if (value_4 == value_5 || value_5 && remote_input_mode == 2) {
            if (normalize_vector4_9.m128_i32[0] >= AT(uint32, remote_interpolation_data, 10768))
                break;
            pointer_1 = pointer_8;
            text_1 = (char *)(remote_interpolation_data +
                              976LL * (~(normalize_vector4_9.m128_i8[0] - AT(uint8, remote_interpolation_data, 10768)) & 7) + 2972);
            value_6 = normalize_vector4_11.m128_u64[0];
            value_7 = *(uint64 *)(remote_interpolation_data +
                                  976LL * (~(normalize_vector4_9.m128_i8[0] - AT(uint8, remote_interpolation_data, 10768)) & 7) + 2960);
            *(uint64 *)(normalize_vector4_11.m128_u64[0] + 12488) = value_7;
            value_8 = *((uint32 *)text_1 - 1);
            AT(uint32, value_6, 12496) = value_8;
            memcpy(pointer_1, text_1, value_8);
            value_2 = arg_1 + 7632;
        } else {
            value_15 = online_shared_props + 166868;
            value_16 = 0;
            normalize_vector4_10.m128_u64[0] = online_shared_props + 166864;
            value_17 = normalize_vector4_9.m128_i32[0] + 1;
        LABEL_27:
            if (value_16 == 32)
                break;
            value_18 = normalize_vector4_10.m128_u64[0] + 7808 * value_16;
            value_19 = value_15;
            for (k = 0; k != 8; ++k) {
                if (AT(uint8, value_19, 2) == value_4 && *(uint16 *)value_19 && *(uint16 *)value_19 <= 0x3C0u)
                    value_20 = AT(uint64, value_19, 4);
                else
                    value_20 = 0;
                vector_16.m128_u64[k] = value_20;
                value_19 += 976;
            }
            value_21 = 0;
            value_22 = -1;
            value_23 = -1;
            while (value_21 != value_17) {
                value_24 = 0;
                value_22 = -1;
                while (value_24 != 8) {
                    value_25 = vector_16.m128_u64[value_24];
                    if (value_25 && value_25 < value_23 && (value_22 < 0 || value_25 > vector_16.m128_u64[value_22]))
                        value_22 = value_24;
                    ++value_24;
                }
                if (value_22 < 0)
                    goto LABEL_49;
                value_23 = vector_16.m128_u64[value_22];
                ++value_21;
            }
            if (value_22 < 0) {
            LABEL_49:
                ++value_16;
                value_15 += 7808;
                value_2 = arg_1 + 7632;
                goto LABEL_27;
            }
            value_26 = 976LL * (uint32)value_22;
            value_27 = AT(uint32, value_18, value_26);
            value_28 = *(uint16 *)(value_18 + value_26 + 4);
            if ((value_27 & 1) != 0 || (uint16)(value_28 - 961) < 0xFC40u ||
                (value_29 = value_26 + value_18, AT(uint8, value_29, 6) != value_4)) {
                value_2 = arg_1 + 7632;
                break;
            }
            value_30 = normalize_vector4_11.m128_u64[0];
            pointer_3 = pointer_8;
            *(uint64 *)(normalize_vector4_11.m128_u64[0] + 12488) = AT(uint64, value_29, 8);
            AT(uint32, value_30, 12496) = value_28;
            memcpy(pointer_3, (char *)(value_29 + 16), value_28);
            value_2 = arg_1 + 7632;
            if (*(uint32 *)value_29 != value_27)
                break;
            value_7 = *(uint64 *)(normalize_vector4_11.m128_u64[0] + 12488);
        }
        if (value_7 <= value_3)
            break;
        time_microseconds = get_time_microseconds();
        value_2 = arg_1 + 7632;
        if ((int64)(value_7 - (*(uint64 *)(normalize_vector4_11.m128_u64[0] + 11472) + time_microseconds)) <= 1000000) {
            value_9 = 0;
            value_10 = 1;
            for (m = 0; m != 23744; m += 3392) {
                value_11 = value_10;
                if (*(uint64 *)(arg_1 + m + 11024) >= *(uint64 *)(value_2 + 3392LL * value_9))
                    value_11 = value_9;
                ++value_10;
                value_9 = value_11;
            }
            value_12 = normalize_vector4_11.m128_u64[0];
            pointer_2 = (uint64 *)(value_2 + 3392LL * value_9);
            if ((uint32)decode_input_hid_report(pointer_2, pointer_8, *(uint32 *)(normalize_vector4_11.m128_u64[0] + 12496))) {
                value_13 = AT(uint64, value_12, 12488);
                value_14 = 3;
            } else {
                value_14 = 4;
                value_13 = 0;
            }
            *pointer_2 = value_13;
            value_2 = arg_1 + 7632;
            ++input_event_counters[value_14];
        }
    }
    value_31 = 0;
    value_32 = value_3;
    while (value_31 != 8) {
        pointer_4 = (uint64 *)value_2;
        value_33 = 0;
        value_34 = *(uint64 *)(value_2 + 3392 * value_31);
        value_35 = 0;
        while (value_34 > value_3 && value_33 < 8) {
            value_36 = value_35;
            if (*pointer_4 > value_35)
                value_36 = *pointer_4;
            if (*pointer_4 < value_34)
                value_35 = value_36;
            ++value_33;
            pointer_4 += 424;
        }
        vector_16.m128_u64[0] = value_35;
        if (value_35) {
            measure_report_interval(14, value_34, (uint64 *)&vector_16);
            value_2 = arg_1 + 7632;
        }
        if (value_34 > value_32)
            value_32 = value_34;
        ++value_31;
    }
    if (value_32 > value_3) {
        time_microseconds_2 = get_time_microseconds();
        measure_report_interval(15, time_microseconds_2, (uint64 *)(arg_1 + 34768));
        value_2 = arg_1 + 7632;
    }
    amount_1 = AT(float, arg_1, 24);
    value_37 = value_60;
    value_38 = 0;
    value_39 = 0;
    vector_17 = AT(Vec128, arg_1, 4256);
    amount_5 = amount_1;
    while (value_38 != 27136) {
        if (AT(uint64, value_2, value_38) > value_39)
            value_39 = AT(uint64, value_2, value_38);
        value_38 += 3392;
    }
    value_40 = AT(uint32, arg_1, 34804) == 0;
    vector_1.m128_u64[0] = 0;
    pointer_5 = (const void *)(arg_1 + 4240);
    vector_3.m128_f32[0] = (float)(int64)(value_60 - AT(uint64, arg_1, 34784));
    vector_2 = vector_3;
    vector_2.m128_f32[0] = vector_3.m128_f32[0] * 0.000001;
    *(float *)&pointer_8 = vector_3.m128_f32[0] * 0.000001;
    value_41 = v_cmpltss((Vec128)0, vector_2).m128_u64[0] & v_cmpltss(vector_2, (Vec128)0x3E4CCCCDu).m128_u64[0];
    vector_3.m128_i32[1] = HIGH32(value_41);
    value_42 = value_41;
    if (!value_40 && (value_41 & 1) != 0 && value_39 > AT(uint64, arg_1, 34792)) {
        normalize_vector4_10.m128_i32[0] = value_41;
        copy_memory((void *)(normalize_vector4_11.m128_u64[0] + 208), pointer_5, 0xD40u);
        interpolate_pose_snapshots_2 = interpolate_pose_snapshots(value_2, 8, AT(uint64, arg_1, 34784), arg_1 + 4240);
        value_42 = normalize_vector4_10.m128_i8[0];
        value_2 = arg_1 + 7632;
        if (interpolate_pose_snapshots_2 > 0.0) {
            value_43 = normalize_vector4_11.m128_u64[0];
            vector_4 = v_subps(*(Vec128 *)(normalize_vector4_11.m128_u64[0] + 224), AT(Vec128, arg_1, 4256));
            AT(Vec128, arg_1, 34816) = vector_4;
            normalize_vector4_9 = vector_4;
            normalize_vector4_2 = AT(Vec128, value_43, 240);
            multiply_quaternions(normalize_vector4_2, v_mulps(AT(Vec128, arg_1, 4272), (Vec128)block_240d20));
            AT(Vec128, arg_1, 34832) = normalize_vector4_2;
            value_44 = -75;
            value_45 = normalize_vector4_11.m128_u64[0];
            value_46 = 36048;
            while (value_44) {
                if (*(uint8 *)(value_45 + value_44 + 539) && *(uint8 *)(arg_1 + value_44 + 4571)) {
                    normalize_vector4_3 = *(Vec128 *)(value_45 + value_46 - 35504);
                    multiply_quaternions(normalize_vector4_3, v_mulps((Vec128)block_240d20, *(Vec128 *)(arg_1 + value_46 - 31472)));
                    *(Vec128 *)(arg_1 + value_46 - 1200) = normalize_vector4_3;
                    vector_5 = v_subps(*(Vec128 *)(value_45 + value_46 - 34304), *(Vec128 *)(arg_1 + value_46 - 30272));
                } else {
                    *(uint128 *)(arg_1 + value_46 - 1200) = block_2414b0;
                    vector_5 = 0u;
                }
                AT(Vec128, arg_1, value_46) = vector_5;
                ++value_44;
                value_46 += 16;
            }
            vector_3.m128_i32[1] = normalize_vector4_9.m128_i32[1];
            vector_3.m128_f32[0] = dot_product_4d(normalize_vector4_9, normalize_vector4_9);
            value_47 = 350000;
            value_37 = value_60;
            value_2 = arg_1 + 7632;
            pointer_5 = (const void *)(arg_1 + 4240);
            if (vector_3.m128_f32[0] >= 25.0)
                value_47 = 0;
            value_42 = normalize_vector4_10.m128_i8[0];
            AT(uint32, arg_1, 34800) = value_47;
        }
    }
    value_48 = value_42;
    vector_3.m128_f32[0] = interpolate_pose_snapshots(value_2, 8, value_37, pointer_5);
    value_49 = 0;
    if (((uint8)value_48 & (vector_3.m128_f32[0] > 0.0)) == 1) {
        if (!AT(uint32, arg_1, 34800))
            goto LABEL_105;
        value_59 = vector_3.m128_i32[0];
        vector_1 = (Vec128)0x3D8F5C29u;
        vector_1.m128_f32[0] = 0.07 / (float)(*(float *)&pointer_8 + 0.07);
        vector_6.m128_f32[0] = vector_1.m128_f32[0];
        vector_6.m128_f32[1] = vector_1.m128_f32[0];
        vector_6.m128_f32[2] = vector_1.m128_f32[0];
        vector_6.m128_f32[3] = vector_1.m128_f32[0];
        normalize_vector4_11 = vector_1;
        normalize_vector4_9 = vector_6;
        normalize_vector4_4 = v_mulps(vector_6, AT(Vec128, arg_1, 34816));
        AT(Vec128, arg_1, 34816) = normalize_vector4_4;
        normalize_vector4_10 = normalize_vector4_4;
        normalize_vector4_4.m128_u64[1] = 0x3F80000000000000LL;
        *(double *)normalize_vector4_4.m128_u64 = slerp_quaternions(0.0, AT(double, arg_1, 34832));
        AT(Vec128, arg_1, 34832) = normalize_vector4_4;
        AT(Vec128, arg_1, 4256) = v_addps(normalize_vector4_10, AT(Vec128, arg_1, 4256));
        normalize_vector4_5 = AT(Vec128, arg_1, 4272);
        multiply_quaternions(normalize_vector4_4, normalize_vector4_5);
        *(double *)normalize_vector4_4.m128_u64 = normalize_vector4(*(double *)normalize_vector4_4.m128_u64,
                                                                    *(double *)normalize_vector4_5.m128_u64, *(double *)vector_1.m128_u64);
        value_50 = arg_1 + 4576;
        value_51 = 0;
        AT(Vec128, arg_1, 4272) = normalize_vector4_4;
        while (value_51 != 75) {
            normalize_vector4_6.m128_u64[1] = 0x3F80000000000000LL;
            vector_1.m128_u64[0] = normalize_vector4_11.m128_u64[0];
            *(double *)normalize_vector4_6.m128_u64 = slerp_quaternions(0.0, AT(double, value_50, 30272));
            AT(Vec128, value_50, 30272) = normalize_vector4_6;
            vector_7 = v_mulps(normalize_vector4_9, AT(Vec128, value_50, 31472));
            AT(Vec128, value_50, 31472) = vector_7;
            if (*(uint8 *)(arg_1 + value_51 + 4496)) {
                normalize_vector4_10 = vector_7;
                vector_8 = *(Vec128 *)value_50;
                multiply_quaternions(normalize_vector4_6, *(Vec128 *)value_50);
                *(double *)normalize_vector4_6.m128_u64 =
                    normalize_vector4(*(double *)normalize_vector4_6.m128_u64, *(double *)vector_8.m128_u64, *(double *)vector_1.m128_u64);
                vector_7 = normalize_vector4_10;
                *(Vec128 *)value_50 = normalize_vector4_6;
            }
            ++value_51;
            AT(Vec128, value_50, 1200) = v_addps(vector_7, AT(Vec128, value_50, 1200));
            value_50 += 16;
        }
        value_52 = AT(uint32, arg_1, 34800);
        value_37 = value_60;
        value_53 = (int64)(float)(*(float *)&pointer_8 * 1000000.0);
        vector_3.m128_u64[0] = value_59;
        value_54 = value_52 < (uint32)value_53;
        value_49 = value_52 - value_53;
        if (value_54)
            value_49 = 0;
    }
    AT(uint32, arg_1, 34800) = value_49;
LABEL_105:
    vector_9.m128_i32[0] = -1065353216;
    vector_9.m128_i32[1] = -1065353216;
    vector_9.m128_i32[2] = -1065353216;
    vector_9.m128_i32[3] = -1065353216;
    vector_10.m128_i32[0] = 1082130432;
    vector_10.m128_i32[1] = 1082130432;
    vector_10.m128_i32[2] = 1082130432;
    vector_10.m128_i32[3] = 1082130432;
    for (n = 0; n != 1200; n += 16) {
        vector_1 = v_minps(v_maxps(*(Vec128 *)(arg_1 + n + 5776), vector_9), vector_10);
        *(Vec128 *)(arg_1 + n + 5776) = vector_1;
    }
    pointer_6 = pointer_7;
    AT(uint32, arg_1, 34804) = vector_3.m128_f32[0] > 0.0 && value_37 > value_39;
    AT(uint64, arg_1, 34784) = value_37;
    AT(uint64, arg_1, 34792) = value_39;
    AT(uint32, arg_1, 28) = vector_3.m128_i32[0];
    *pointer_6 = 0;
    if ((AT(uint8, arg_1, 4248) & 1) != 0 && (value_55 = value_58, (value_56 = get_ped_network_object(value_58)) != 0)) {
        compute_motion_rotation_delta(value_56 + 64, value_55 + 64, &vector_16, &vector_15, *(double *)vector_3.m128_u64);
        vector_11 = v_mulps(vector_16, (Vec128)block_240d20);
        *(uint64 *)&amount_2 = v_subps(AT(Vec128, arg_1, 4304), vector_15).m128_u64[0];
        normalize_vector4_11 = vector_11;
        *(double *)vector_11.m128_u64 = rotate_vector_by_quaternion(*(double *)vector_11.m128_u64, amount_2);
        normalize_vector4_10 = vector_11;
        normalize_vector4_7 = AT(Vec128, arg_1, 4320);
        vector_12 = normalize_vector4_11;
        multiply_quaternions(normalize_vector4_11, normalize_vector4_7);
        *(double *)vector_12.m128_u64 =
            normalize_vector4(*(double *)vector_12.m128_u64, *(double *)normalize_vector4_7.m128_u64, *(double *)vector_1.m128_u64);
        normalize_vector4_11 = vector_12;
        dot_product_4d_2 = dot_product_4d(normalize_vector4_10, normalize_vector4_10) >= 1.0;
        vector_13 = normalize_vector4_10;
        if (dot_product_4d_2)
            vector_13 = 0u;
        AT(Vec128, arg_1, 4304) = vector_13;
        vector_14 = normalize_vector4_11;
        if (dot_product_4d_2)
            vector_14 = (Vec128)block_2414b0;
        value_57 = 1;
        AT(Vec128, arg_1, 4320) = vector_14;
    } else {
        value_57 = 0;
    }
    if ((AT(uint8, arg_1, 4248) & 1) == 0 || (amount_3 = 0.0, !((input_int_2ca8d4 == 0) | (uint8)value_57 ^ 1)))
        amount_3 = (float)(1.0 - AT(float, arg_1, 32)) * AT(float, arg_1, 28);
    AT(float, arg_1, 24) = amount_3;
    if (amount_3 > 0.0) {
        if (amount_5 <= 0.0 || AT(uint8, arg_1, 21) ||
            (normalize_vector4_8 = v_subps(vector_17, AT(Vec128, arg_1, 4256)),
             normalize_vector4_10.m128_i32[0] = dot_product_4d(normalize_vector4_8, normalize_vector4_8),
             amount_4 = get_axis_dead_zone(pointer_5), normalize_vector4_10.m128_f32[0] > amount_4)) {
            ++AT(uint32, arg_1, 4160);
        }
    }
    AT(uint8, arg_1, 21) = 0;
}
#endif

// Parses a report's button bits and analog values into input state.
int64 decode_input_hid_report(int64 arg_1, int64 arg_2, int64 arg_3) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_7, packed_vector3, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15;
    uint32 value_1;
    uint8 value_2, value_8, stream_bits_4;
    int value_3, value_5, value_6, value_7, value_13, value_15, value_16;
    uint64 value_4;
    int32 value_9;
    Vec128 vector_6;
    int64 value_10, stream_bits_2, value_11, i, j, k, value_14;
    char stream_bits, stream_bits_5;
    uint16 stream_bits_3;
    uint32 value_12;
    Vec128 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    value_1 = 0;
    if ((uint32)arg_3 >= 2) {
        value_2 = AT(uint8, arg_2, 1);
        value_3 = 190;
        if ((value_2 & 0x21) == 0)
            value_3 = 83;
        if ((uint32)arg_3 >= 0x23 && *(uint8 *)arg_2 == 6 && value_2 < 0x40u && (value_2 & 0x31) != 0x10 && (value_2 & 0x21) != 0x21) {
            value_4 = 0;
            value_5 = 0;
            while (value_4 != 80) {
                value_6 = (*(uint8 *)(arg_2 + ((uint32)value_4 >> 3) + 2) >> (value_4 & 7)) & 1;
                if (value_6 != 0 && value_4 >= 0x4B)
                    return 0;
                if (value_4 <= 0x4A)
                    *(uint8 *)(arg_1 + value_4 + 256) = value_6;
                if (value_6) {
                    ++value_5;
                    value_3 += 3 * ((uint8)data_265c90[8 * value_4 + 4] + (uint8)data_265c90[8 * value_4 + 5]) + 2;
                }
                ++value_4;
            }
            value_1 = 0;
            if (value_5) {
                value_7 = AT(uint8, arg_2, 1);
                if ((uint32)arg_3 >= ((((value_7 << 28 >> 31) & 0x18) + ((value_7 << 27 >> 31) & 0x2Au) + value_3 + 7) >> 3) + 24) {
                    vector_2 = (Vec128)AT(uint64, arg_2, 12);
                    vector_3.m128_i32[0] = 1304345632;
                    vector_3.m128_i32[1] = 1304345632;
                    vector_3.m128_i32[2] = 1304345632;
                    vector_3.m128_i32[3] = 1304345632;
                    vector_4 = v_cmpltps(v_mulps(vector_2, vector_2), vector_3);
                    value_8 = mm_movemask_pd((Vec128)v_shufps(vector_4, vector_4, 80));
                    if ((value_8 & 1) != 0 && value_8 >> 1 && (float)(AT(float, arg_2, 20) * AT(float, arg_2, 20)) < 400000000.0) {
                        vector_2.m128_i32[2] = AT(uint32, arg_2, 20);
                        vector_2.m128_i32[3] = 0;
                        value_13 = arg_3;
                        value_14 = arg_2;
                        value_15 = 192;
                        value_16 = 8 * arg_3;
                        AT(uint32, arg_1, 8) = value_7;
                        AT(uint32, arg_1, 12) = value_5;
                        AT(Vec128, arg_1, 16) = vector_2;
                        *(double *)vector_2.m128_u64 = read_packed_quaternion(&value_14, 0xFu);
                        AT(Vec128, arg_1, 32) = vector_2;
                        vector_5 = AS(Vec128, 0u);
                        value_9 = 0;
                        AT(uint128, arg_1, 48) = 0u;
                        while (value_9 != 3) {
                            vector_15 = vector_5;
                            vector_6.m128i_i32[0] = value_9++;
                            vector_6.m128i_i32[1] = vector_6.m128i_i32[0];
                            vector_6.m128i_i32[2] = vector_6.m128i_i32[0];
                            vector_6.m128i_i32[3] = vector_6.m128i_i32[0];
                            vector_7.m128_f32[0] = AS(float, read_signed_unit_float(&value_14, 12) * 64.0);
                            vector_7.m128_i32[1] = vector_7.m128_i32[0];
                            vector_7.m128_i32[2] = vector_7.m128_i32[0];
                            vector_7.m128_i32[3] = vector_7.m128_i32[0];
                            vector_5 = v_blendvps(vector_15, vector_7, (Vec128)v_pcmpeqd(vector_6, (Vec128)block_2412c0));
                            AT(Vec128, arg_1, 48) = vector_5;
                        }
                        if ((AT(uint8, arg_2, 1) & 0x21) != 0)
                            *(double *)vector_5.m128_u64 = read_packed_quaternion(&value_14, 0xFu);
                        else
                            vector_5 = (Vec128)block_2414b0;
                        AT(Vec128, arg_1, 80) = vector_5;
                        packed_vector3 = AS(Vec128, 0u);
                        if ((AT(uint8, arg_2, 1) & 0x21) != 0)
                            packed_vector3 = AS(Vec128, read_packed_vector3(&value_14, 0x14u));
                        pointer_1 = (Vec128 *)(arg_1 + 336);
                        value_10 = 0;
                        AT(Vec128, arg_1, 64) = packed_vector3;
                        while (value_10 != 75) {
                            *pointer_1 = (Vec128)block_2414b0;
                            vector_8.m128_u64[1] = 0;
                            pointer_1[75] = AS(Vec128, 0u);
                            if (*(uint8 *)(arg_1 + value_10 + 256)) {
                                *(double *)vector_8.m128_u64 = read_packed_quaternion(&value_14, (uint8)data_265c90[8 * value_10 + 4]);
                                *pointer_1 = vector_8;
                                if (data_265c90[8 * value_10 + 5])
                                    pointer_1[75] = AS(Vec128, read_packed_vector3(&value_14, (uint8)data_265c90[8 * value_10 + 5]));
                            }
                            ++value_10;
                            ++pointer_1;
                        }
                        AT(uint16, arg_1, 96) = 0;
                        AT(uint32, arg_1, 2736) = 0;
                        if ((AT(uint8, arg_2, 1) & 0x10) == 0)
                            goto LABEL_51;
                        stream_bits_4 = read_stream_bits(&value_14, 4);
                        AT(uint8, arg_1, 96) = stream_bits_4;
                        stream_bits = read_stream_bits(&value_14, 4);
                        AT(uint8, arg_1, 97) = stream_bits;
                        stream_bits_2 = 10;
                        AT(float, arg_1, 100) = AS(float, read_signed_unit_float(&value_14, 10));
                        AT(float, arg_1, 104) = AS(float, read_signed_unit_float(&value_14, 8));
                        AT(float, arg_1, 108) = AS(float, read_signed_unit_float(&value_14, 8));
                        vector_9.m128_u64[1] = vector_1.m128_u64[1];
                        value_11 = 0;
                        AT(float, arg_1, 112) = (float)(int)read_stream_bits(&value_14, 8) / 204.0;
                        while (value_11 != 3) {
                            vector_9.m128_i32[0] = 0;
                            vector_9.m128_u64[1] = 0;
                            if ((stream_bits & 4) != 0)
                                vector_9.m128_f32[0] = AS(float, read_signed_unit_float(&value_14, 8));
                            *(uint32 *)(arg_1 + 4 * value_11++ + 116) = vector_9.m128_i32[0];
                        }
                        stream_bits_5 = stream_bits;
                        if (stream_bits_4 < 0xAu)
                            stream_bits_2 = stream_bits_4;
                        for (i = 0; stream_bits_2 != i; ++i) {
                            vector_10 = (Vec128)0x447A0000u;
                            vector_11.m128_i32[0] = -998637568;
                            vector_11.m128_i32[1] = -998637568;
                            vector_11.m128_i32[2] = -998637568;
                            vector_11.m128_i32[3] = -998637568;
                            vector_9 = vector_1;
                            vector_9.m128_f32[0] = (float)(int16)read_stream_bits(&value_14, 16) * 0.03125;
                            vector_10.m128_i32[0] = minf(1000.0, vector_9.m128_f32[0]);
                            *(uint32 *)(arg_1 + 4 * i + 128) =
                                v_blendvps(vector_10, vector_11, v_cmpltss(vector_9, (Vec128)0xC47A0000)).m128_u32[0];
                            vector_9.m128_u64[1] = vector_1.m128_u64[1];
                            *(float *)(arg_1 + 4 * i + 168) = (float)(char)read_stream_bits(&value_14, 8) / 40.743664;
                        }
                        if ((stream_bits_5 & 8) != 0) {
                            AT(uint16, arg_1, 208) = read_stream_bits(&value_14, 16);
                            *(double *)vector_9.m128_u64 = read_packed_quaternion(&value_14, 0xFu);
                            AT(Vec128, arg_1, 240) = vector_9;
                            AT(Vec128, arg_1, 224) = AS(Vec128, read_packed_vector3(&value_14, 0x14u));
                        }
                        value_1 = 0;
                        if (stream_bits_4 <= 0xAu) {
                        LABEL_51:
                            value_1 = 0;
                            stream_bits_3 = 0;
                            if ((AT(uint8, arg_2, 1) & 8) == 0 ||
                                (stream_bits_3 = read_stream_bits(&value_14, 8), AT(uint16, arg_1, 2736) = stream_bits_3,
                                 AT(uint16, arg_1, 2738) = read_stream_bits(&value_14, 16),
                                 (((uint16)(stream_bits_3 - 129) < 0xFF80u) & (AT(uint8, arg_2, 1) >> 3)) == 0)) {
                                for (j = 0; stream_bits_3 != j; ++j)
                                    *(uint8 *)(arg_1 + j + 2740) = read_stream_bits(&value_14, 1);
                                for (k = 0; stream_bits_3 != k; ++k) {
                                    if (*(uint8 *)(arg_1 + k + 2740)) {
                                        vector_12 = (Vec128)0x3FA28F5Cu;
                                        vector_13.m128_i32[0] = -1079865508;
                                        vector_13.m128_i32[1] = -1079865508;
                                        vector_13.m128_i32[2] = -1079865508;
                                        vector_13.m128_i32[3] = -1079865508;
                                        vector_14 = vector_1;
                                        vector_14.m128_f32[0] = (float)(int)(read_stream_bits(&value_14, 8) - 127) * 0.0099999998;
                                        vector_12.m128_i32[0] = minf(1.27, vector_14.m128_f32[0]);
                                        value_12 = v_blendvps(vector_12, vector_13, v_cmpltss(vector_14, (Vec128)0xBFA28F5C)).m128_u32[0];
                                    } else {
                                        value_12 = 0;
                                    }
                                    *(uint32 *)(arg_1 + 4 * k + 2868) = value_12;
                                }
                                return ((uint32)(value_15 - 185) >> 3) + 24 == value_13;
                            }
                        }
                    }
                }
            }
        }
    }
    return value_1;
}

// Applies a dead zone of 20 and a squared response curve to a signed input.
float curve_mouse_motion(int arg_1) {
    int value_1;
    float amount_1, result;

    value_1 = -arg_1;
    if (arg_1 > 0)
        value_1 = arg_1;
    amount_1 = (float)value_1 + -20.0;
    result = 0.0;
    if (amount_1 > 0.0)
        return (float)((float)((float)(amount_1 * amount_1) * 0.00085733883) + 0.40000001) * (float)((arg_1 >> 31) | 1);
    return result;
}

// ============================================================================
//  Hotkeys And Repeats
// ============================================================================

// Probably: true when the same held item has lasted at least 199999 microseconds.
int64 is_hold_repeat_complete(int arg_1, int arg_2, uint32 arg_3) {
    return (arg_1 != 0 && arg_1 == arg_2) & (uint8)(arg_3 >= 0x30D3F);
}

// Tracks how long an item is held and says when the next repeat step is due.
int64 should_fire_repeat_step(int arg_1, uint32 *pointer_1, uint32 *pointer_2) {
    uint32 value_1, value_2, repeat_step_number;

    if (arg_1) {
        value_1 = 0;
        if (arg_1 == *pointer_1)
            value_1 = *pointer_2;
        *pointer_1 = arg_1;
        value_2 = value_1 + frame_time_microseconds;
        *pointer_2 = value_1 + frame_time_microseconds;
        if (value_1) {
            repeat_step_number = get_repeat_step_number(value_2);
            return repeat_step_number > (uint32)get_repeat_step_number(value_1);
        } else {
            return 1;
        }
    } else {
        *pointer_1 = 0;
        *pointer_2 = 0;
        return 0;
    }
}

// Sets the repeat interval and time to the next step from how long a button is held.
void update_repeat_phase_timing(uint32 arg_1) {
    uint32 value_1, value_2;

    value_1 = 0;
    if (arg_1 >= 0x30D3F) {
        value_2 = arg_1 - 199998;
        value_1 = 33333;
        if (arg_1 < 0x71EE7)
            value_1 = 66666;
        else
            value_2 = arg_1 - 466662;
        menu_repeat_phase_remaining = value_1 + ~((value_2 - 1) % value_1);
    }
    menu_scroll_repeat_phase = value_1;
}

// Probably: returns the first of ten button slots that no binding uses.
int64 find_free_shortcut_key() {
    int64 i, value_3, value_4, value_5, j, k;
    int value_1, bound_button_mask, value_2, free_slot;
    int value_6, value_7;

    for (i = 0;; ++i) {
        if (i == 10)
            return 10;
        value_1 = data_2c4030[i];
        bound_button_mask = get_bound_button_mask();
        value_2 = 1;
        if ((value_1 & bound_button_mask) == 0) {
            free_slot = find_free_slot_of_six();
            value_3 = 0;
            value_4 = 4LL * (free_slot & (uint32) ~(free_slot >> 31));
            while (value_4 != value_3) {
                value_5 = *(uint32 *)((char *)&hotkey_slot_values + value_3);
                value_3 += 4;
                if (i == value_5) {
                    value_2 = 1;
                    goto LABEL_9;
                }
            }
            value_2 = 0;
        }
    LABEL_9:
        for (j = 0; j != 16; j += 4) {
            value_6 = i == *(uint32 *)((char *)&option_shortcut_keys + j);
            value_2 |= value_6;
        }
        for (k = 0; k != 24 && *(uint32 *)((char *)&favourite_slot_targets + k); k += 4) {
            value_7 = i == *(uint32 *)((char *)&favourite_slot_values + k);
            value_2 |= value_7;
        }
        if (!value_2)
            break;
    }
    return (uint32)i;
}

extern Vec256 ymmword_2E2F10;

// Probably: removes one of six saved bindings, shifts the rest and saves.
int64 remove_hotkey_slot(int arg_1) {
    int64 value_1;
    int128 wide_1;
    uint128 *pointer_1;

    value_1 = arg_1;
    pointer_1 = (uint128 *)((char *)&saved_place_slots + 32 * arg_1 + 32);
    while (value_1 <= 4) {
        wide_1 = pointer_1[1];
        *(pointer_1 - 2) = *pointer_1;
        *(pointer_1 - 1) = wide_1;
        pointer_1 += 2;
        hotkey_slot_values[value_1] = hotkey_slot_values[value_1 + 1];
        ++value_1;
    }
    *(uint128 *)ymmword_2E2F10.m256_f32 = 0u;
    *(uint128 *)&ymmword_2E2F10.m256_f32[4] = 0u;
    input_int_2f68b4 = 10;
    ++game_native_call_count;
    return play_ui_sound(4);
}

// Turns a hold time into the number of repeat steps passed.
int64 get_repeat_step_number(uint32 arg_1) {
    if (arg_1 < 0x30D3F)
        return 1;
    if (arg_1 > 0x71EE6)
        return (arg_1 - 466663) / 0x8235 + 6;
    return (arg_1 - 199999) / 0x1046A + 2;
}

// Checks whether pressed buttons match a stored combination and key.
int64 is_hotkey_match(uint16 *pointer_1, int arg_1, int arg_2) {
    int value_1;
    int64 result;

    value_1 = *pointer_1;
    result = 0;
    if (((uint8)value_1 & (uint8)arg_1 & 0xF) != 0 && (value_1 & (uint32)~arg_1) <= 0xF)
        return arg_2 == *((uint8 *)pointer_1 + 2);
    return result;
}

// ============================================================================
//  Blocking Game Input
// ============================================================================

// Packs buttons and stick values into one 64 bit state.
uint64 pack_pad_state(uint32 arg_1, uint32 *pointer_1) {
    uint64 result;
    int64 value_1;

    result = 0x8000;
    if (pointer_1) {
        value_1 = (((arg_1 >> 1) & 3) + 4 * ((uint16)arg_1 >> 4)) | (arg_1 >> 6) & 0x4000;
        if (!value_1 || packed_pad_state != 0x8000)
            result = value_1 | ((uint64)*pointer_1 << 16) | ((uint64) * ((uint16 *)pointer_1 + 2) << 48);
    }
    packed_pad_state = result;
    return result;
}

// Removes buttons from the game's pad state while the menu uses them.
int64 block_game_input_for_menu(int64 arg_1, int arg_2, int arg_3) {
    bool value_1, value_3;
    int is_tab_bar_page_2, value_2, page_row_count, visible_row_count, current_blocked_input_text, value_4;
    int64 result;

    if (is_menu_open)
        value_1 = is_game_input_blocked == 0;
    else
        value_1 = 0;
    if (is_portal_view_blocking) {
        is_tab_bar_page_2 = is_tab_bar_page();
        value_2 = -769;
        if (!is_tab_bar_page_2 && menu_page_number != 77 && menu_page_number != 95 && menu_page_number != 98) {
            value_2 = -3841;
            if (menu_page_number != 77 && menu_page_number != 95 && menu_page_number != 98) {
                page_row_count = get_page_row_count(menu_page_number);
                visible_row_count = get_visible_row_count((uint32)menu_page_number);
                value_2 = -3841;
                if (page_row_count > visible_row_count)
                    value_2 = -769;
            }
        }
    } else {
        value_2 = -1;
    }
    result = value_1;
    if (arg_3) {
        current_blocked_input_text = value_2 & arg_2 & 0x10EFF5;
        if (value_1)
            current_blocked_input_text = arg_2 & blocked_input_text;
        value_3 = input_int_3038d4 == 0;
        input_int_3038d4 = value_1;
        if (value_3)
            current_blocked_input_text = arg_2 & blocked_input_text;
        blocked_input_text = current_blocked_input_text;
    } else {
        current_blocked_input_text = blocked_input_text;
    }
    if (value_1) {
        value_4 = value_2 & 0x10EFF5;
        current_blocked_input_text = value_4 + 4096;
        if (!is_menu_input_captured)
            current_blocked_input_text = value_4;
    } else if (!current_blocked_input_text) {
        return result;
    }
    *(uint32 *)arg_1 &= ~current_blocked_input_text;
    if ((current_blocked_input_text & 0x100) != 0)
        AT(uint8, arg_1, 8) = 0;
    if ((current_blocked_input_text & 0x200) != 0)
        AT(uint8, arg_1, 9) = 0;
    if (value_1)
        AT(uint8, arg_1, 52) = 0;
    return result;
}

// Probably: adjusts pad input for a mode that needs a vehicle.
int64 filter_input_in_vehicle(uint8 *pointer_1, int arg_1) {
    char value_1;
    int value_2, value_3;
    int64 result;
    uint32 value_4;
    uint8 *text;

    if (!arg_1)
        goto LABEL_21;
    if (int_2f34f0) {
        if (integrity_block_frame || is_menu_shutting_down || menu_page_number != int_2f3504 || is_menu_input_captured ||
            colour_picker_owner || (game_blocking_state_flags & ~int_2f3520 & 0xFFFFFFFD) != 0) {
            value_1 = 0;
        } else {
            if (!is_menu_open) {
                if (int_2f3544) {
                    value_4 = menu_frame_counter - long_2f3534;
                    if (value_4 <= (uint32)scale_by_frame_rate(3)) {
                        colour_picker_state = block_2f3570;
                        int_2f350c = int_2f3590;
                    }
                }
            }
            if (is_menu_open)
                goto LABEL_11;
            value_1 = 1;
        }
        open_colour_picker((uint8)value_1 & (int_2f350c != 0));
    LABEL_11:
        if (colour_picker_owner == 1 && is_menu_open) {
            text = translate_text("Not in a vehicle");
            show_refusal_message(text);
        }
    }
    value_2 = HIGH32(long_2f3534);
    if (int_2f34f0 == 0 && HIGH32(long_2f3534) != 0) {
        if (AS(double, apply_stick_deadzone_1cd31d((uint8)pointer_1[4])) == 0.0 &&
                AS(double, apply_stick_deadzone_1cd31d((uint8)pointer_1[5])) == 0.0 ||
            value_2 >= (int)scale_by_frame_rate(45))
            value_3 = 0;
        else
            value_3 = HIGH32(long_2f3534) + 1;
        HIGH32(long_2f3534) = value_3;
    }
LABEL_21:
    result = 0;
    if (!is_game_input_blocked) {
        if (int_2f34f0 | HIGH32(long_2f3534)) {
            *((uint16 *)pointer_1 + 2) = -32640;
            *pointer_1 &= ~2u;
            return 2;
        }
    }
    return result;
}

// Keeps swallowed buttons hidden until they are released.
int64 mask_consumed_buttons(int *pointer_1, int arg_1, int arg_2, int arg_3) {
    int value_1, value_3, value_4;
    bool value_2;
    int64 result;

    value_1 = 24816;
    if (int_2ff728 == 0 || int_2ff728 - arg_3 <= 0)
        value_1 = 0;
    value_2 = arg_2 == 0;
    value_3 = *pointer_1;
    if (!value_2)
        value_1 = 0;
    value_4 = input_int_30ba50;
    if (arg_1) {
        value_4 = value_3 & (value_1 | input_int_30ba50);
        input_int_30ba50 = value_4;
    }
    result = value_3 & ~(value_1 | (uint32)value_4);
    *pointer_1 = result;
    return result;
}

// Removes given buttons from a pad state and centers a stick if asked.
void clear_pad_buttons(int64 arg_1, int arg_2) {
    if ((arg_2 & 2) != 0) {
        AT(uint16, arg_1, 4) = -32640;
        AT(uint16, arg_1, 8) = 0;
    }
    *(uint32 *)arg_1 &= ~arg_2;
}

// Sets a pad state to no buttons and centered sticks.
uint64 neutralize_pad_state(int64 arg_1) {
    uint64 result;

    result = 0x8080808000000000LL;
    *(uint64 *)arg_1 = 0x8080808000000000LL;
    AT(uint16, arg_1, 8) = 0;
    AT(uint8, arg_1, 52) = 0;
    return result;
}

// Clears most buttons and centers sticks.
int64 clear_pad_except_basics(int64 arg_1) {
    int64 result;

    *(uint32 *)arg_1 &= 0xFFFF0009;
    AT(uint16, arg_1, 8) = 0;
    AT(uint16, arg_1, 4) = -32640;
    if (spooner_pad_button_bits) {
        result = (uint32)spooner_pad_button_bits;
        if (spooner_pad_button_bits != 4)
            AT(uint16, arg_1, 6) = -32640;
    }
    return result;
}

// Clears buttons except a few and centers both sticks.
void clear_pad_and_sticks(int64 arg_1) {
    *(uint32 *)arg_1 &= 0xFFFF0009;
    AT(uint16, arg_1, 8) = 0;
    AT(uint32, arg_1, 4) = -2139062144;
}

// Probably: says whether an input flag is set while a game screen state does not forbid it.
int64 is_menu_input_blocked() {
    uint32 value_1;
    int value_2;

    value_1 = 0;
    if ((game_blocking_state_flags & 0x40) != 0) {
        if (menu_input_block_value) {
            return 1;
        } else if (script_time_offset_level || int_2f4724) {
            LOW8(value_2) = is_game_flag_set();
            if (!value_2)
                return (*(uint64 *)GAME_D05CEC0) == 0;
        }
    }
    return value_1;
}

// ============================================================================
//  Pointer And Loader
// ============================================================================

// Probably: reads a shared 16 bit value from the loader block, default 432.
int64 get_pointer_x_from_loader() {
    uint32 value_1;
    int64 current_phone_browser_shared_data;

    current_phone_browser_shared_data = phone_browser_shared_data;
    LOW16(value_1) = 432;
    if (phone_browser_shared_data && is_valid_picture_header(phone_browser_shared_data + 4096, 0xFE000u))
        return AT(uint16, current_phone_browser_shared_data, 4124);
    return value_1;
}

// Probably: reads a second shared 16 bit value from the loader block, default 600.
int64 get_pointer_y_from_loader() {
    uint32 value_1;
    int64 current_phone_browser_shared_data;

    current_phone_browser_shared_data = phone_browser_shared_data;
    LOW16(value_1) = 600;
    if (phone_browser_shared_data && is_valid_picture_header(phone_browser_shared_data + 4096, 0xFE000u))
        return AT(uint16, current_phone_browser_shared_data, 4126);
    return value_1;
}

// Appends an event record to the shared ring buffer unless it is full.
int64 push_input_event_to_loader(int arg_1, int16 arg_2, int16 arg_3, int16 arg_4, int arg_5) {
    int64 current_phone_browser_shared_data, result;
    uint32 value_1, value_3;
    int value_2;
    Vec128 current_browser_cursor_x;

    current_phone_browser_shared_data = phone_browser_shared_data;
    value_1 = 64;
    value_2 = AT(uint32, phone_browser_shared_data, 28);
    if (arg_1 != 1)
        value_1 = ((arg_1 != 4) << 6) + 64;
    result = 0;
    if (AT(uint32, phone_browser_shared_data, 28) - AT(uint32, phone_browser_shared_data, 4116) < value_1) {
        current_browser_cursor_x = (Vec128)(uint32)browser_cursor_x;
        current_browser_cursor_x.m128_i32[1] = browser_cursor_y;
        value_3 = 16 * (AT(uint32, phone_browser_shared_data, 28) & 0x7F);
        *(uint8 *)(phone_browser_shared_data + value_3 + 64) = arg_1;
        *(uint8 *)(current_phone_browser_shared_data + value_3 + 65) = 0;
        *(uint16 *)(current_phone_browser_shared_data + value_3 + 66) = arg_2;
        *(uint32 *)(current_phone_browser_shared_data + value_3 + 68) =
            v_pshuflw((Vec128)v_cvttps2dq(current_browser_cursor_x), 232).m128i_u32[0];
        *(uint16 *)(current_phone_browser_shared_data + value_3 + 72) = arg_3;
        *(uint16 *)(current_phone_browser_shared_data + value_3 + 74) = arg_4;
        *(uint32 *)(current_phone_browser_shared_data + value_3 + 76) = arg_5;
        result = 1;
        AT(uint32, current_phone_browser_shared_data, 28) = value_2 + 1;
    }
    return result;
}

// Probably: calls a release method on a held object and clears a shared flag.
int64 release_loader_pointer_state(void) {
    int64 result;

    if (browser_cursor_picture) {
        (*(void (**)(int64))(*(uint64 *)browser_cursor_picture + 24LL))(browser_cursor_picture);
        browser_cursor_picture = 0;
    }
    result = phone_browser_shared_data;
    if (phone_browser_shared_data)
        AT(uint32, phone_browser_shared_data, 24) = 0;
    return result;
}

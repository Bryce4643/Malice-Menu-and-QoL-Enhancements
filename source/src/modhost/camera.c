// ============================================================================
//  Camera
//  The camera, for the mods.
//
//  In this file:
//    Camera                                       12
// ============================================================================

#include "functions.h"

// ============================================================================
//  Camera
// ============================================================================

// Probably: reads the game's camera data through shared pointers and computes view vectors. Careful: this C does
// not know where the original gets edx from; the ELF uses the exact code.
char read_camera_view_vectors(Vec128 *pointer_1, vec_f4 vector_1_in, vec_f4 vector_2_in, vec_f4 vector_3_in, vec_f4 vector_4_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4 = {.f4 = vector_4_in};
    int value_1, value_2;
    int64 value_3, value_4;
    char result;
    Vec128 vector_5, vector_6, vector_7, vector_8, vector_9;

    if (!*((uint64 *)get_game_global_pointers() + 6) || !*((uint64 *)get_game_global_pointers() + 7) || !(uint8)create_own_game_textures())
        return 0;
    camera_int_1fbd34 = camera_int_1fbd30;
    if (!camera_byte_1fbd38) {
        value_1 = atomic_fetch_add(*((volatile int32 **)get_game_global_pointers() + 6), 1u);
        value_2 = camera_int_1fbd30 - 4;
        camera_byte_1fbd38 = 1;
        if (value_1 <= 0)
            value_2 = camera_int_1fbd30;
        camera_int_1fbd3c = value_2;
    }
    get_game_global_pointers();
    memcpy_import();
    value_3 = 0;
    if ((uint64)(value_4 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_4 & 7) == 0) {
        memcpy_import();
        value_3 = value_4;
    }
    if ((uint32)(camera_int_1fbd30 - camera_int_1fbd3c) < 4)
        return 0;
    result = 0;
    if ((uint64)(value_3 - 0x10000) < 0x7FFFFFFF0000LL && (value_3 & 7) == 0) {
        vector_5 = mm_unpacklo_ps(vector_1, vector_2);
        vector_8 = mm_unpacklo_ps(vector_3, vector_4);
        vector_6 = mm_movelh_ps(vector_5, mm_add_ps(vector_5, vector_8));
        vector_7 = mm_cmplt_ps(vector_6, (Vec128)block_16b1a0);
        vector_7.m128_u64[0] = mm_cmplt_ps((Vec128)block_16b1a0, vector_6).m128_u64[0];
        vector_9 = mm_or_ps(mm_andnot_ps(vector_7, (Vec128)block_16b1a0), mm_and_ps(vector_6, vector_7));
        memcpy_import();
        result = 0;
        if (mm_shuffle_ps(vector_9, vector_9, 85).m128_f32[0] < mm_shuffle_ps(vector_9, vector_9, 255).m128_f32[0] &&
            vector_9.m128_f32[0] < *(float *)mm_unpackhi_pd((Vec128)vector_9, (Vec128)vector_9).m128d_f64 &&
            (uint64)(value_4 - 0x10000) < 0x7FFFFFFF0000LL && (value_4 & 7) == 0) {
            set_own_texture_pointer(15, value_3);
            pointer_1->m128_u64[0] = get_own_texture_handle(15);
            pointer_1[1] = vector_9;
            pointer_1[2] =
                mm_div_ps(mm_sub_ps(vector_9, mm_shuffle_ps((Vec128)mm_unpacklo_pd((Vec128)vector_2, (Vec128)vector_1), vector_9, 66)),
                          mm_movelh_ps(vector_8, vector_8));
            pointer_1[3].m128_i32[0] = 1065353216;
            return 1;
        }
    }
    return result;
}

// Counts frames and drops the camera data reference after 61 idle frames.
volatile int32 *advance_camera_read_frame(void) {
    volatile int32 *result;

    result = (volatile int32 *)(uint32)++camera_int_1fbd30;
    if (camera_byte_1fbd38 == 1) {
        result = (volatile int32 *)(uint32)((uint32)result - camera_int_1fbd34);
        if ((uint32)result >= 0x3D) {
            camera_byte_1fbd38 = 0;
            result = (volatile int32 *)*((uint64 *)get_game_global_pointers() + 6);
            atomic_decrement(result);
        }
    }
    return result;
}

// Returns whether the camera part of the game is set up.
int64 is_camera_director_ready(void) {
    int64 result;

    if (!long_2a6320)
        return 0;
    LOW8(result) = is_camera_value_set();
    return result;
}

// Tells whether a field of the game is no longer its unset marker. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
bool is_camera_value_set() {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    return AT(uint32, value_1, 69354584) != -58213228;
}

// Tells whether an address range lies inside a small watched game field.
bool is_range_in_camera_field(uint64 arg_1, uint64 arg_2) {
    bool result;

    result = 0;
    if (long_2a6320 && arg_2 <= 9 && long_2a6320 + 69354583 <= arg_1)
        return arg_1 + arg_2 <= long_2a6320 + 69354592;
    return result;
}

// Watches the camera component and view and applies or logs changes.
int64 update_camera_view_state(void) {
    int64 result, value_1;
    uint32 value_2, mod_tick_count;
    uint64 value_3, value_5, value_9;
    int value_4, value_6, value_7, value_8, value_10;

    if (!camera_byte_2a6328) {
        result = long_2a6320;
        if (!long_2a6320) {
            camera_byte_2a6328 = 0;
            return result;
        }
        camera_byte_2a6328 = AT(uint32, long_2a6320, 69354584) != -58213228;
        if (!camera_byte_2a6328)
            return result;
    }
    result = walk_entity_pool_entries(is_memory_readable);
    value_1 = camera_long_2a6330;
    if (result == camera_long_2a6330) {
        if (result) {
            apply_wanted_camera_view();
        LABEL_20:
            value_5 = (uint64)(uint32)camera_int_2a6540 << 8;
            value_6 = *(uint32 *)((char *)&camera_data_2a6340 + value_5 + 152);
            memcpy_import();
            camera_long_2a6558 = *(uint64 *)((char *)&camera_data_2a6340 + value_5 + 164);
            value_7 = *(uint32 *)((char *)&camera_data_2a6340 + value_5 + 152);
            if (value_7 != value_6) {
                value_8 = camera_int_2a6550;
                if (camera_int_2a6550 <= 59) {
                    ++camera_int_2a6550;
                    if (value_8 != -1)
                        write_log_line_cc1cc("camera: the game goes from view %d to %d", value_6, value_7);
                }
            }
            if (camera_int_1e9b48 == -1) {
                if (camera_byte_2a6548) {
                    value_9 = (uint64)(uint32)camera_int_2a6540 << 8;
                    if (*(uint32 *)((char *)&camera_data_2a6340 + value_9 + 152)) {
                        mod_tick_count = get_mod_tick_count() - camera_int_2a654c;
                        value_10 = 0;
                        if (mod_tick_count >= 0xBB9)
                            value_10 = camera_int_1e9b4c;
                        *((uint32 *)&camera_data_2a6340 + 64 * (uint64)(uint32)camera_int_2a6540 + 42) = value_10;
                        if (mod_tick_count <= 0xBB8)
                            return apply_wanted_camera_view();
                    } else {
                        *(uint32 *)((char *)&camera_data_2a6340 + value_9 + 168) = camera_int_1e9b4c;
                    }
                    camera_int_1e9b48 = -1;
                    camera_int_1e9b4c = -1;
                    camera_byte_2a6544 = 0;
                    camera_byte_2a6548 = 0;
                    camera_int_2a654c = 0;
                }
            } else {
                if (!camera_byte_2a6544) {
                    camera_int_1e9b4c = *((uint32 *)&camera_data_2a6340 + 64 * (uint64)(uint32)camera_int_2a6540 + 42);
                    camera_byte_2a6544 = 1;
                }
                *((uint32 *)&camera_data_2a6340 + 64 * (uint64)(uint32)camera_int_2a6540 + 42) = camera_int_1e9b48;
            }
            return apply_wanted_camera_view();
        }
    } else {
        value_2 = camera_int_2a6540;
        *((uint64 *)&camera_data_2a6340 + 32 * (uint64)(uint32)camera_int_2a6540) = 0;
        if (value_1) {
            value_2 ^= 1u;
            camera_int_2a6540 = value_2;
        }
        camera_long_2a6330 = result;
        if (result) {
            value_3 = (uint64)value_2 << 8;
            *(uint32 *)((char *)&camera_data_2a6340 + value_3 + 152) = AT(uint32, result, 152);
            *(uint64 *)((char *)&camera_data_2a6340 + value_3) = long_2a6320 + 106659184;
        }
        value_4 = camera_int_2a6550;
        if (camera_int_2a6550 > 59 || (++camera_int_2a6550, value_4 == -1)) {
            if (result)
                goto LABEL_20;
        } else {
            if (result) {
                write_log_line_cc1cc("camera: component %llx, view %d", result,
                                     *((uint32 *)&camera_data_2a6340 + 64 * (uint64)value_2 + 38));
                goto LABEL_20;
            }
            return write_log_line_cc1cc(aCameraTheGameN);
        }
    }
    return result;
}

// Writes the wanted view into the camera component and logs it.
int64 apply_wanted_camera_view(void) {
    char value_1;
    int64 value_2, value_3, result;
    int32 value_4, value_5;
    bool value_6;
    const char *text_1;

    value_1 = 1;
    text_1 = aOneFrame;
    value_2 = 0;
    do {
        value_3 = *((uint32 *)&camera_data_16d0b8 + value_2);
        result = (int64)&camera_data_2a6340 + 256 * (uint64)(uint32)camera_int_2a6540;
        value_4 = AT(uint32, value_3, result);
        value_5 = *((uint32 *)&camera_long_2a6558 + value_2);
        if (value_4 != value_5) {
            result = update_pool_entry_state(camera_long_2a6330, value_3, value_5, value_4);
            if ((uint8)result) {
                result = (uint32)camera_int_2a6550;
                if (camera_int_2a6550 <= 59) {
                    result = (uint32)(camera_int_2a6550 + 1);
                    camera_int_2a6550 = result;
                    if ((uint32)result)
                        result = write_log_line_cc1cc("camera: view %d wanted (before %d)%s", value_4,
                                                      *((uint32 *)&camera_long_2a6558 + value_2), text_1);
                }
                *((uint32 *)&camera_long_2a6558 + value_2) = value_4;
            }
        }
        value_2 = 1;
        text_1 = (const char *)&data_15b0c2;
        value_6 = (value_1 & 1) == 0;
        value_1 = 0;
    } while (!value_6);
    return result;
}

extern _UNKNOWN inside_560d4;

// Continues only when the camera component and game field are set. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 run_camera_apply_if_ready(void) {
    int64 value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (!camera_long_2a6330 || !long_2a6320 || AT(uint32, long_2a6320, 69354584) == -58213228)
        continue_at(inside_560d4);
    return call_game_camera_update(value_1, value_2);
}

// Calls the game function with the current camera component record. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 call_game_camera_update(int64 arg_1, int64 arg_2) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    return ((int64 (*)(int64, int64, uint64, char *))(value_1 + 69353696))(
        arg_1, arg_2, (uint64)(uint32)camera_int_2a6540 << 8, (char *)&camera_data_2a6340 + 256 * (uint64)(uint32)camera_int_2a6540);
}

// Returns the current view mode, -1 without component and -2 if unavailable.
int64 get_camera_view_mode(int64 arg_1) {
    uint32 value_1;

    value_1 = -2;
    if (is_entity_pool_layout_valid()) {
        if (!camera_byte_2a6328) {
            camera_byte_2a6328 = 1;
            update_camera_view_state();
        }
        if (camera_long_2a6330)
            return camera_data_2a6340[64 * (uint64)(uint32)camera_int_2a6540 + 38];
        else
            return (uint32)-1;
    }
    return value_1;
}

// Implements cameraViewModeSet, forcing or releasing a camera view.
int64 set_camera_view_mode(int64 arg_1, int64 arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    uint32 value_1;

    if ((uint32)(arg_1 + 1) > 3 || (uint32)arg_1 == 1) {
        value_1 = 0;
        write_log_line_cc1cc("cameraViewModeSet: there is no view %d", arg_1);
    } else {
        value_1 = 0;
        if (is_entity_pool_layout_valid()) {
            if ((uint32)arg_1 == -1) {
                camera_byte_2a6548 = camera_byte_2a6544;
                camera_int_2a654c = get_mod_tick_count();
            } else {
                camera_byte_2a6328 = 1;
                camera_byte_2a6548 = 0;
            }
            camera_int_1e9b48 = arg_1;
            return 1;
        }
    }
    return value_1;
}

// Runs the camera watch when no mod turn exists and the game is ready.
int64 update_camera_without_mod_turn(void) {
    if (!byte_2d5249 && (uint8)is_game_world_ready())
        start_mod_turn_if_needed();
    return update_camera_view_state();
}

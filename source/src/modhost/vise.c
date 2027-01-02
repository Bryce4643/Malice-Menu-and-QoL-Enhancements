// ============================================================================
//  Vise
//  The interface of VISE for its scripts and plugins.
//
//  In this file:
//    Vise                                         234
// ============================================================================

#include "functions.h"

// ============================================================================
//  Vise
// ============================================================================

// Reads plugins and packages with their vise.mod.json and loads the listed scripts.
int64 load_vise_packages(void) {
    int64 result, whole_file, whole_file_2, value_1, whole_file_3, value_2, value_3, value_4, value_6, value_7, whole_file_4;
    int128 wide_1, wide_2, wide_3, wide_4;
    char value_5;
    uint8 *pointer_1;
    int64 buffer_1[12];
    int buffer_2[11];

    list_mod_files_in_folder(&wide_1, (int64 *)aPlugins, 0);
    if ((uint64)wide_1) {
        do {
            ensure_vise_core_ready();
            load_plugin_dll(&wide_1);
            list_mod_files_in_folder(&wide_2, (int64 *)aPlugins, wide_1);
            wide_1 = wide_2;
        } while ((uint64)wide_2);
    }
    buffer_2[0] = 0;
    for (LOW8(result) = find_next_directory_entry(aPackages, buffer_2, &wide_1); (uint8)result;
         LOW8(result) = find_next_directory_entry(aPackages, buffer_2, &wide_1)) {
        if (value_5) {
            if ((uint8)wide_1 != 46 && (int)measure_text_length_import() <= 95) {
                ensure_vise_core_ready();
                if ((int)measure_text_length_import() <= 95) {
                    value_7 = 0;
                    whole_file = load_whole_file(&wide_2, &value_7);
                    if (whole_file) {
                        whole_file_4 = whole_file;
                        if (value_7 >= 10) {
                            whole_file_2 = whole_file_4;
                            value_1 = value_7 - 8;
                            do {
                                whole_file_3 = whole_file_2;
                                value_2 = *(uint64 *)whole_file_2 ^ 0x736E6967756C7022LL | AT(uint8, whole_file_2, 8) ^ 0x22LL;
                                ++whole_file_2;
                                --value_1;
                            } while (whole_file_3 + 11 <= (uint64)(value_7 + whole_file_4) && value_2);
                            if (!value_2) {
                                if (snprintf()) {
                                    if (snprintf()) {
                                        while (snprintf()) {
                                            if (!snprintf() || (int)measure_text_length_import() > 95)
                                                break;
                                            pointer_1 = (char *)buffer_1 + strrchr() - (uint64)&wide_2 + 1;
                                            memset();
                                            memcpy_import();
                                            *pointer_1 = 0;
                                            list_mod_files_in_folder(&wide_4, buffer_1, 0);
                                            while (1) {
                                                value_3 = wide_4;
                                                if (!(uint64)wide_4) {
                                                    write_log_line_cc1cc("%s is missing from the package", (const char *)&wide_2);
                                                    goto LABEL_28;
                                                }
                                                if (!(uint32)strstr())
                                                    break;
                                                list_mod_files_in_folder(&wide_3, buffer_1, value_3);
                                                wide_4 = wide_3;
                                            }
                                            load_plugin_dll(&wide_4);
                                        LABEL_28:;
                                        }
                                    }
                                }
                            }
                        }
                        free();
                    }
                }
            }
        }
    }
    if (vise_byte_2a3378) {
        create_virtual_folder(aScripts);
        return start_vise_script();
    }
    return result;
}

// Sets up vise_core.dll unless it is already there. Careful: this C does not know where the original gets rdi
// from; the ELF uses the exact code.
int64 ensure_vise_core_ready(void) {
    int64 value_1, value_2, value_3, value_4, value_5, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    if (!vise_byte_2a3378)
        return install_vise_core(value_3, value_4, value_1, value_2, value_5);
    return result;
}

// Installs the built-in vise_core.dll module.
int64 install_vise_core(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    int64 result;

    get_vise_export_table();
    result = add_loaded_module();
    vise_byte_2a3378 = result;
    return result;
}

// Probably: forwards to a getter only when the output pointer is set.
int64 get_value_if_output(int64 arg_1, int64 arg_2) {
    if (arg_2)
        return forward_world_getter(arg_1, arg_2);
    else
        return 0;
}

// Probably: forwards an id and output pointer to a getter.
int64 forward_world_getter(int64 arg_1, int64 arg_2) {
    return get_timecycle_variable_default(arg_1, (uint32 *)arg_2);
}

// Probably: only forwards one argument to another function.
int64 forward_world_action(int64 arg_1) {
    return clear_timecycle_override(arg_1);
}

// Per frame blends the active timecycle overrides into the game.
int64 update_timecycle_overrides(double amount_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4;
    double amount_2, amount_3, amount_4;
    int64 result, value_4, value_5, value_6, value_7, value_11;
    int value_1, value_2, value_3, value_9, value_10;
    uint64 value_8;
    float amount_5, amount_6, fminf_2;
    float *pointer_1;
    int64 buffer_1[12];

    result = get_game_tick_time();
    value_1 = result - vise_int_38eec0;
    vise_int_38eec0 = result;
    value_2 = vise_int_38eec4;
    if (vise_int_38eec4) {
        ++vise_long_38eec8;
        if (vise_int_38eec4 > 0) {
            fminf_2 = AS(float, fminf(AS(vec_f4, (float)value_1 / *(float *)&int_16c578), AS(vec_f4, *(float *)&int_16c6b0)));
            value_3 = 0;
            do {
                value_4 = vise_long_38eed0;
                result = value_3;
                value_5 = vise_data_38eee0[value_3];
                value_6 = 240 * value_5;
                vector_2.m128_u64[0] = *(uint32 *)(vise_long_38eed0 + 240 * value_5 + 84);
                vector_3 = (Vec128) * (uint32 *)(vise_long_38eed0 + 240 * value_5 + 88);
                if (vector_3.m128_f32[0] > 0.0) {
                    vector_3.m128_f32[0] = vector_3.m128_f32[0] * fminf_2;
                    vector_1 = (Vec128) * (uint32 *)(vise_long_38eed0 + value_6 + 80);
                    value_7 = *(uint32 *)(vise_long_38eed0 + 240 * value_5 + 84);
                    *(float *)&value_7 = vector_2.m128_f32[0] - vector_1.m128_f32[0];
                    *(uint64 *)&amount_2 = value_7 & block_16bde0;
                    if (vector_3.m128_f32[0] < *(float *)&amount_2) {
                        vector_4 = mm_cmplt_ss(vector_1, vector_2);
                        value_8 = vector_4.m128_u64[0] & vector_3.m128_u64[0];
                        vector_3 = mm_xor_ps(vector_3, (Vec128)block_16c1e0);
                        *(uint64 *)&amount_2 = mm_andnot_ps(vector_4, vector_3).m128_u64[0] | value_8;
                        *(float *)&amount_2 = *(float *)&amount_2 + vector_1.m128_f32[0];
                        *(double *)vector_2.m128_u64 = amount_2;
                    }
                }
                *(uint32 *)(vise_long_38eed0 + value_6 + 80) = vector_2.m128_i32[0];
                if (*(uint8 *)(value_4 + value_6 + 78) && vector_2.m128_f32[0] <= 0.0) {
                    *(uint8 *)(value_4 + value_6 + 76) = 0;
                    vise_int_38eec4 = --value_2;
                    result = memmove();
                } else {
                    pointer_1 = (float *)(value_6 + value_4 + 80);
                    if (*(uint8 *)(value_6 + value_4 + 77)) {
                        value_9 = *(uint32 *)(value_6 + value_4 + 100);
                        if (value_9 == 2) {
                            *(uint64 *)(value_4 + value_6 + 128) = AS(uint64, ((vec_f4 (*)())get_variable_override_scale)(0.0));
                            *(uint32 *)(value_4 + value_6 + 136) = 0;
                            *(uint64 *)&amount_3 = (uint32)int_16c594;
                            *(float *)&amount_3 = (float)(*(float *)&int_16c594 - *(float *)(value_4 + value_6 + 104)) * *pointer_1;
                        } else if (value_9 == 1) {
                            vector_2.m128_f32[0] =
                                (float)(vector_2.m128_f32[0] * *(float *)(value_4 + value_6 + 104)) / *(float *)&int_16ca18;
                            *(uint64 *)(value_4 + value_6 + 128) =
                                AS(uint64, ((vec_f4 (*)())get_variable_override_scale)(*(double *)vector_2.m128_u64));
                            *(uint32 *)(value_4 + value_6 + 136) = vector_2.m128_i32[0];
                            amount_3 = 0.0;
                            if (*pointer_1 > 0.0)
                                *(uint64 *)&amount_3 = (uint32)int_16ca18;
                        } else {
                            *(uint64 *)&amount_4 = *(uint32 *)(value_4 + value_6 + 104);
                            *(uint64 *)(value_4 + value_6 + 128) = AS(uint64, ((vec_f4 (*)())get_variable_override_scale)(amount_4));
                            *(uint32 *)(value_4 + value_6 + 136) = LOW32(amount_4);
                            *(uint64 *)&amount_3 = *(uint32 *)pointer_1;
                        }
                        amount_6 = *(float *)&amount_3;
                        init_variable_value_record(buffer_1, value_6 + value_4 + 128, 1, value_3 + 13200);
                        amount_5 = amount_6;
                        result = value_6 + value_4 + 144;
                        copy_memory((void *)result, buffer_1, 0x60u);
                        if (amount_5 > 0.0) {
                            result = ((void *(*)())call_timecycle_apply_function)(value_6 + value_4 + 144, 0xFFFFFFFFLL, amount_5, amount_3,
                                                                                  *(double *)vector_1.m128_u64, amount_2, 0.0);
                            ++vise_long_38f2e0;
                        }
                    } else if (vector_2.m128_f32[0] > 0.0) {
                        result = resolve_timecycle_index(*(uint32 *)(value_4 + value_6 + 72));
                        if ((int)result >= 0) {
                            value_10 = result;
                            result = get_timecycle_modifier_list(buffer_1);
                            if ((int)result > value_10) {
                                result = buffer_1[0];
                                value_11 = *(uint64 *)(buffer_1[0] + 8LL * (uint32)value_10);
                                if (value_11) {
                                    result = ((void *(*)())call_timecycle_apply_function)(value_11, *(uint32 *)(value_4 + value_6 + 96),
                                                                                          *pointer_1, *(double *)vector_3.m128_u64,
                                                                                          *(double *)vector_1.m128_u64, amount_2, 0.0);
                                    ++vise_long_38f2e8;
                                }
                            }
                        }
                    }
                    ++value_3;
                    value_2 = vise_int_38eec4;
                }
            } while (value_3 < value_2);
        }
    }
    return result;
}

// Probably: finds a timecycle modifier entry that matches an id.
int64 resolve_timecycle_index(int arg_1) {
    int value_1, timecycle_modifier_list, value_7;
    int64 value_2, value_3, timecycle_modifier_list_2, value_5, value_6;
    uint32 value_4;
    uint32 buffer_1[4];
    uint32 buffer_2[16];
    int64 buffer_3[4];

    value_1 = arg_1;
    if (read_timecycle_state(buffer_2) && value_7 > 0) {
        value_2 = 12;
        while (buffer_1[value_2] != arg_1) {
            if (read_timecycle_state(buffer_2)) {
                value_3 = value_2 - 11;
                ++value_2;
                if (value_3 < value_7)
                    continue;
            }
            goto LABEL_9;
        }
        value_1 = buffer_2[value_2];
    }
LABEL_9:
    value_4 = -1;
    if (value_1) {
        timecycle_modifier_list = get_timecycle_modifier_list(buffer_3);
        if (timecycle_modifier_list > 0) {
            timecycle_modifier_list_2 = (uint32)timecycle_modifier_list;
            value_5 = 0;
            while (1) {
                value_6 = *(uint64 *)(buffer_3[0] + 8 * value_5);
                if (value_6) {
                    if (AT(uint32, value_6, 56) == value_1)
                        break;
                }
                if (timecycle_modifier_list_2 == ++value_5)
                    return value_4;
            }
            return (uint32)value_5;
        }
    }
    return value_4;
}

// Forwards two values to the size writing helper.
int64 write_timecycle_count_size(int64 arg_1, int64 arg_2) {
    return write_capped_size(arg_1, arg_2);
}

// Fetches the game's timecycle modifier list in a script.
int64 PC_CALL get_timecycle_list() {
    uint32 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 buffer_1[68];

    value_1 = 0;
    if ((uint8)is_on_script_thread())
        return read_timecycle_state(buffer_1);
    return value_1;
}

// Returns whether the timecycle feature is ready, armed or offline.
int64 PC_CALL get_timecycle_status(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 buffer_1[68];

    value_1 = 1;
    if (arg_2 && (uint32)arg_3) {
        if ((uint8)is_on_script_thread())
            read_timecycle_state(buffer_1);
        value_1 = 0;
        measure_text_length_import();
    }
    return value_1;
}

// Probably: fills a structure about a timecycle modifier.
int64 PC_CALL get_timecycle_current_info(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int value_2, timecycle_id, value_3, timecycle_id_2, value_4, value_5;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int buffer_1[2];

    value_1 = 1;
    if (arg_2) {
        if (*(uint32 *)arg_2 >= 0x30u) {
            value_1 = 7;
            if ((uint8)is_on_script_thread()) {
                if (read_timecycle_state(buffer_1)) {
                    value_2 = buffer_1[0];
                    timecycle_id = get_timecycle_id_at(buffer_1[0]);
                    value_5 = buffer_1[1];
                    value_3 = value_4;
                    timecycle_id_2 = get_timecycle_id_at(value_4);
                    *(uint32 *)arg_2 = 48;
                    AT(uint32, arg_2, 4) = value_2;
                    AT(uint32, arg_2, 8) = timecycle_id;
                    AT(uint32, arg_2, 12) = value_5;
                    AT(uint32, arg_2, 16) = value_3;
                    AT(uint32, arg_2, 20) = timecycle_id_2;
                    AT(uint8, arg_2, 35) = 0;
                    AT(uint16, arg_2, 33) = 0;
                    AT(uint32, arg_2, 44) = 0;
                    return 0;
                }
            }
        }
    }
    return value_1;
}

// Fills the information of the timecycle modifier at an index.
int64 PC_CALL get_timecycle_entry_at(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1;
    int hash_name_lowercase_2;
    int timecycle_index;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 buffer_1[68];

    value_1 = 1;
    if (arg_4) {
        if (*(uint32 *)arg_4 >= 0x28u) {
            hash_name_lowercase_2 = arg_2;
            if ((uint32)arg_2 || arg_3 && *(uint8 *)arg_3 && (hash_name_lowercase_2 = hash_name_lowercase((uint8 *)arg_3)) != 0) {
                if ((uint8)is_on_script_thread()) {
                    value_1 = 7;
                    if (read_timecycle_state(buffer_1)) {
                        timecycle_index = resolve_timecycle_index(hash_name_lowercase_2);
                        if (timecycle_index < 0) {
                            return 6;
                        } else {
                            fill_timecycle_entry_info(timecycle_index, arg_4);
                            return 0;
                        }
                    }
                } else {
                    return 7;
                }
            }
        }
    }
    return value_1;
}

// Searches the timecycle modifiers and fills the matching entry.
int64 PC_CALL find_timecycle_entry(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_2, value_4;
    int timecycle_modifier_list;
    int64 value_3, value_5, value_6, value_7, timecycle_modifier_list_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int64 buffer_1[9];
    uint32 *pointer_1;

    value_1 = 1;
    if (arg_4) {
        value_2 = arg_3;
        if (arg_2 || !(uint32)arg_3) {
            if (!(uint8)is_on_script_thread())
                return 7;
            value_1 = 7;
            if (read_timecycle_state(buffer_1)) {
                timecycle_modifier_list = get_timecycle_modifier_list(&value_7);
                if (value_2) {
                    value_3 = 0;
                    while (AT(uint32, arg_2, value_3) >= 0x28u) {
                        value_3 += 40;
                        if (40LL * value_2 == value_3)
                            goto LABEL_10;
                    }
                    return 1;
                }
            LABEL_10:
                pointer_1 = (uint32 *)arg_4;
                value_1 = 0;
                value_4 = 0;
                if (timecycle_modifier_list <= 0) {
                LABEL_26:
                    *pointer_1 = value_4;
                    return value_1;
                }
                timecycle_modifier_list_2 = (uint32)timecycle_modifier_list;
                value_5 = 0;
                value_4 = 0;
                while (1) {
                    if (value_2) {
                        if (value_4 >= value_2 || value_5 >= (int)get_timecycle_modifier_list(buffer_1))
                            goto LABEL_21;
                        value_6 = *(uint64 *)(buffer_1[0] + 8 * value_5);
                        if (arg_2 && value_6) {
                            fill_timecycle_entry_info(value_5, arg_2 + 40LL * value_4);
                        } else if (!value_6) {
                            goto LABEL_21;
                        }
                    } else if (value_5 >= (int)get_timecycle_modifier_list(buffer_1) || !*(uint64 *)(buffer_1[0] + 8 * value_5)) {
                        goto LABEL_21;
                    }
                    ++value_4;
                LABEL_21:
                    if (timecycle_modifier_list_2 == ++value_5)
                        goto LABEL_26;
                }
            }
        }
    }
    return value_1;
}

// Probably: collects the variables of a timecycle modifier into an array.
void PC_CALL list_timecycle_variables(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_4, value_26;
    int timecycle_cycle_list, value_3, value_5, timecycle_cycle_list_2, timecycle_index, value_17, value_18, value_19,
        timecycle_cycle_list_3, value_25, timecycle_cycle_list_4;
    int64 value_2, value_6, value_7, value_8, value_11, value_12, value_14, value_15, value_16, value_23, value_24;
    uint64 value_9, value_22;
    bool value_10, value_13, value_20, value_21;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int64 *pointer_1;
    int64 *pointer_2;
    int64 buffer_1[9];
    uint32 *pointer_3;

    value_1 = arg_3;
    if (!arg_2 && (uint32)arg_3 || !(uint8)is_on_script_thread() || !read_timecycle_state(buffer_1))
        return;
    pointer_3 = (uint32 *)arg_4;
    timecycle_cycle_list_4 = get_timecycle_cycle_list(0, buffer_1);
    timecycle_cycle_list = get_timecycle_cycle_list(1u, &value_23);
    if (!value_1) {
    LABEL_9:
        value_3 = timecycle_cycle_list_4 + timecycle_cycle_list;
        value_4 = 0;
        if (value_3 <= 0) {
        LABEL_40:
            *pointer_3 = value_4;
            return;
        }
        value_5 = 0;
        value_4 = 0;
        value_25 = value_3;
        while (1) {
            if (value_1) {
                if (value_4 >= value_1)
                    goto LABEL_39;
                timecycle_cycle_list_2 = timecycle_cycle_list_4;
                if (timecycle_cycle_list_4 > value_5)
                    timecycle_cycle_list_2 = 0;
                pointer_1 = &value_23;
                if (timecycle_cycle_list_4 > value_5)
                    pointer_1 = buffer_1;
                value_6 = *pointer_1;
                value_7 = value_5 - timecycle_cycle_list_2;
                value_8 = 3 * value_7;
                value_9 = *(uint64 *)(*pointer_1 + 24 * value_7);
                if (!value_9)
                    goto LABEL_39;
                timecycle_index = -1;
                value_10 = vise_long_38eed0 != 0 && value_9 >= vise_long_38eed0 && value_9 < vise_long_38eed0 + 61440;
                value_24 = value_6;
                if (!value_10) {
                    value_26 = value_4;
                    timecycle_index = resolve_timecycle_index(AT(uint32, value_9, 56));
                    value_6 = value_24;
                    value_4 = value_26;
                }
                value_11 = value_6 + 8 * value_8;
                if (vise_int_38eec4 > 0) {
                    value_12 = 0;
                    do {
                        value_13 = !value_10;
                        value_10 = 1;
                        if (value_13) {
                            value_14 = 240LL * *(int *)((char *)&vise_data_38eee0 + value_12);
                            if (*(uint8 *)(vise_long_38eed0 + value_14 + 77))
                                value_10 = 0;
                            else
                                value_10 = *(uint32 *)(vise_long_38eed0 + value_14 + 72) == *(uint32 *)(*(uint64 *)value_11 + 56LL);
                        }
                        value_12 += 4;
                    } while (4LL * (uint32)vise_int_38eec4 != value_12);
                }
                if (arg_2) {
                    value_15 = arg_2 + 32LL * value_4;
                    value_16 = *(uint64 *)value_11;
                    value_17 = *(uint32 *)(value_24 + 8 * value_8 + 8);
                    value_18 = *(uint32 *)(value_24 + 8 * value_8 + 12);
                    value_19 = AT(uint32, value_16, 56);
                    LOW32(value_16) = AT(uint32, value_16, 72);
                    value_21 = __OFSUB__(timecycle_cycle_list_4, value_5);
                    value_13 = timecycle_cycle_list_4 == value_5;
                    value_20 = timecycle_cycle_list_4 - value_5 < 0;
                    *(uint32 *)value_15 = 32;
                    AT(uint32, value_15, 4) = value_19;
                    AT(uint32, value_15, 8) = timecycle_index;
                    AT(uint32, value_15, 12) = value_17;
                    AT(uint32, value_15, 16) = value_18;
                    AT(uint32, value_15, 20) = value_16;
                    AT(uint8, value_15, 24) = value_20 ^ value_21 | value_13;
                    AT(uint8, value_15, 25) = value_10;
                    AT(uint16, value_15, 26) = 0;
                    AT(uint32, value_15, 28) = 0;
                }
            } else {
                timecycle_cycle_list_3 = timecycle_cycle_list_4;
                if (timecycle_cycle_list_4 > value_5)
                    timecycle_cycle_list_3 = 0;
                pointer_2 = &value_23;
                if (timecycle_cycle_list_4 > value_5)
                    pointer_2 = buffer_1;
                value_22 = *(uint64 *)(*pointer_2 + 24LL * (value_5 - timecycle_cycle_list_3));
                if (!value_22)
                    goto LABEL_39;
                if (!vise_long_38eed0 || value_22 < vise_long_38eed0 || value_22 >= vise_long_38eed0 + 61440)
                    resolve_timecycle_index(AT(uint32, value_22, 56));
            }
            ++value_4;
            value_3 = value_25;
        LABEL_39:
            if (++value_5 == value_3)
                goto LABEL_40;
        }
    }
    value_2 = 0;
    while (AT(uint32, arg_2, value_2) >= 0x20u) {
        value_2 += 32;
        if (32LL * value_1 == value_2)
            goto LABEL_9;
    }
}

// Probably: looks up one variable of a modifier by name or hash.
int64 PC_CALL get_timecycle_variable(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, timecycle_variable_hash, timecycle_variable_hash_2;
    int64 value_2, value_3, value_4;
    Vec128 vector_1;
    int value_5, value_6, value_8, value_10, value_11;
    char value_7;
    uint64 value_9;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;

    value_1 = 1;
    if (arg_4) {
        if (*(uint32 *)arg_4 >= 0x20u) {
            timecycle_variable_hash = resolve_timecycle_variable_hash(arg_2, (uint8 *)arg_3);
            if (timecycle_variable_hash) {
                timecycle_variable_hash_2 = timecycle_variable_hash;
                if ((uint8)is_on_script_thread()) {
                    value_1 = 7;
                    if (read_timecycle_state(&value_9)) {
                        value_1 = 6;
                        if ((uint8)get_timecycle_variable_info(timecycle_variable_hash_2, &value_9)) {
                            if (vise_int_38eec4 <= 0) {
                                vector_1 = (Vec128)value_9;
                                value_5 = value_10;
                            } else {
                                value_2 = 0;
                                value_3 = 0;
                                do {
                                    value_4 = 240LL * vise_data_38eee0[value_2];
                                    if (*(uint8 *)(vise_long_38eed0 + value_4 + 77) &&
                                        *(uint32 *)(vise_long_38eed0 + value_4 + 72) == timecycle_variable_hash_2)
                                        value_3 = vise_long_38eed0 + value_4;
                                    ++value_2;
                                } while (vise_int_38eec4 != value_2);
                                vector_1 = (Vec128)value_9;
                                value_5 = value_10;
                                if (value_3) {
                                    value_6 = AT(uint32, value_3, 108);
                                    value_7 = 1;
                                    value_8 = value_11;
                                LABEL_19:
                                    *(uint32 *)arg_4 = 32;
                                    AT(uint32, arg_4, 4) = timecycle_variable_hash_2;
                                    mm_storel_ps((double *)(arg_4 + 8), vector_1);
                                    AT(uint32, arg_4, 16) = value_5;
                                    AT(uint32, arg_4, 20) = value_6;
                                    AT(uint32, arg_4, 24) = value_8;
                                    AT(uint8, arg_4, 28) = value_7;
                                    AT(uint16, arg_4, 29) = 0;
                                    AT(uint8, arg_4, 31) = 0;
                                    return 0;
                                }
                            }
                            value_8 = value_11;
                            value_7 = 0;
                            value_6 = value_11;
                            goto LABEL_19;
                        }
                    }
                } else {
                    return 7;
                }
            }
        }
    }
    return value_1;
}

// Checks a named override and stores it for a timecycle variable.
int64 add_timecycle_override(double amount_1, double amount_2, double amount_3, double amount_4, double amount_5, double amount_6,
                             vec_f4 vector_1_in, vec_f4 vector_2_in, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    uint32 value_1;
    float amount_7, amount_8, amount_9;
    int value_2;
    int64 value_3;
    uint8 *pointer_1;
    uint8 buffer_1[240];
    uint64 buffer_2[30];
    uint128 buffer_3[14];

    // Never set in the original either: leftovers of the registers.
    value_3 = 0;
    buffer_3[1] = AS(uint128, vector_2);
    buffer_3[0] = AS(uint128, vector_1);
    value_1 = 1;
    if (arg_5) {
        if (*(uint32 *)arg_5 >= 0x60u && is_valid_override_name(arg_5 + 24)) {
            amount_7 = AT(float, arg_5, 8);
            if (amount_7 >= 0.0 && *(float *)&int_16c5b0 >= amount_7) {
                amount_8 = AT(float, arg_5, 12);
                if (amount_8 >= 0.0 && *(float *)&vise_int_16c9f8 >= amount_8 && AT(int, arg_5, 16) >= -1) {
                    value_2 = AT(uint32, arg_5, 4);
                    if (value_2 ||
                        (pointer_1 = *(uint8 **)(arg_5 + 88)) != 0 && *pointer_1 && (value_2 = hash_name_lowercase(pointer_1)) != 0) {
                        if ((uint32)get_timecycle_list()) {
                            memset();
                            buffer_2[0] = arg_3;
                            LOW32(buffer_2[9]) = value_2;
                            HIGH32(buffer_2[10]) = AT(uint32, arg_5, 8);
                            *(uint64 *)((char *)&buffer_2[11] + 4) =
                                mm_shuffle_epi32(mm_loadl_epi64((const Vec128 *)(arg_5 + 16)), 225).m128i_u64[0];
                            copy_string_bounded_import();
                            amount_9 = AT(float, arg_5, 12);
                            copy_memory(buffer_1, buffer_2, sizeof(buffer_1));
                            return (uint32)store_timecycle_override(amount_9, buffer_2, buffer_3, value_3, 0);
                        } else {
                            return 7;
                        }
                    }
                }
            }
        }
    }
    return value_1;
}

// Changes the strength of a named timecycle override.
int64 PC_CALL set_timecycle_override_strength(int64 arg_1, int64 arg_2, int64 arg_3, double amount_1) {
    return modify_timecycle_override(arg_2, arg_3, 0, 0, *(float *)&amount_1);
}

// Stores a named override after checking the variable's type filter.
int64 PC_CALL add_timecycle_variable_override(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, timecycle_variable_hash, timecycle_variable_hash_2;
    float amount_1, amount_2, amount_3, amount_4, amount_5;
    int64 value_2, value_3;
    int value_4;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 buffer_1[240];
    uint64 buffer_2[30];

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_1 = 1;
    if (arg_3) {
        if (*(uint32 *)arg_3 >= 0x68u && is_valid_override_name(arg_3 + 32) && (float)(AT(float, arg_3, 8) - AT(float, arg_3, 8)) == 0.0) {
            amount_1 = AT(float, arg_3, 12);
            if (amount_1 >= 0.0 && *(float *)&int_16c594 >= amount_1) {
                amount_2 = AT(float, arg_3, 16);
                if (amount_2 >= 0.0 && *(float *)&vise_int_16c9f8 >= amount_2 && AT(uint32, arg_3, 20) <= 4u) {
                    timecycle_variable_hash = resolve_timecycle_variable_hash(AT(uint32, arg_3, 4), *(uint8 **)(arg_3 + 96));
                    if (timecycle_variable_hash) {
                        timecycle_variable_hash_2 = timecycle_variable_hash;
                        if ((uint32)get_timecycle_list()) {
                            memset();
                            value_1 = 6;
                            if ((uint8)get_timecycle_variable_info(timecycle_variable_hash_2, (int64)&buffer_2[14])) {
                                amount_3 = AT(float, arg_3, 8);
                                value_4 = AT(uint32, arg_3, 20);
                                amount_5 = amount_3;
                                value_1 = 3;
                                if (matches_timecycle_variable_filter((int64)&buffer_2[14], value_4, amount_3)) {
                                    buffer_2[0] = arg_2;
                                    LOW32(buffer_2[9]) = timecycle_variable_hash_2;
                                    BYTE5(buffer_2[9]) = 1;
                                    HIGH32(buffer_2[10]) = AT(uint32, arg_3, 12);
                                    HIGH32(buffer_2[11]) = AT(uint32, arg_3, 24);
                                    HIGH32(buffer_2[12]) = value_4;
                                    buffer_2[13] = JOIN64(HIGH32(buffer_2[15]), LOW32(amount_5));
                                    copy_string_bounded_import();
                                    amount_4 = AT(float, arg_3, 16);
                                    copy_memory(buffer_1, buffer_2, sizeof(buffer_1));
                                    return (uint32)store_timecycle_override(amount_4, &value_3, &value_4, value_2, 0);
                                }
                            }
                        } else {
                            return 7;
                        }
                    }
                }
            }
        }
    }
    return value_1;
}

// Changes a named override of one timecycle variable.
int64 PC_CALL change_timecycle_variable_override(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int timecycle_variable_hash;
    float amount_1;
    uint8 *pointer_1;

    timecycle_variable_hash = resolve_timecycle_variable_hash(arg_4, pointer_1);
    return modify_timecycle_override(arg_2, arg_3, 1, timecycle_variable_hash, amount_1);
}

// Logs that JSON timecycle presets are not read and returns an error.
int64 PC_CALL load_timecycle_preset_json(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;
    int value_2;

    if (value_1 && value_2)
        measure_text_length_import();
    return 2 * (uint32)(arg_3 != 0) + 1;
}

// Probably: walks the active overrides and copies or counts them.
int64 PC_CALL list_timecycle_overrides(int64 arg_1, int64 arg_2) {
    char is_on_script_thread_2;
    int value_1, value_3, value_6, value_8;
    uint32 value_2, value_10;
    int64 value_4, value_7, value_9;
    uint64 value_5;

    is_on_script_thread_2 = is_on_script_thread();
    value_1 = vise_int_38eec4;
    value_2 = 0;
    value_3 = 0;
    if (is_on_script_thread_2)
        value_3 = vise_int_38eec4;
    if (value_3 > 0) {
        value_4 = vise_long_38eed0;
        value_5 = (uint32)value_3 + 1LL;
        value_6 = -value_3;
        value_2 = 0;
        value_9 = arg_2;
        do {
            value_7 = 240LL * vise_data_38eee0[value_5 - 2];
            if (AT(uint64, value_4, value_7) == arg_2) {
                *(uint8 *)(value_4 + value_7 + 76) = 0;
                value_8 = value_1 - 1;
                vise_int_38eec4 = value_1 - 1;
                value_10 = value_2;
                memmove();
                value_2 = value_10 + 1;
                value_1 = value_8;
                arg_2 = value_9;
            }
            --value_5;
            ++value_6;
        } while (value_5 > 1);
    }
    return value_2;
}

// Fills a structure with timecycle override counters.
void PC_CALL get_timecycle_statistics(int64 arg_1, int64 arg_2) {
    int64 value_1, value_5, value_6, value_7, value_8;
    int value_2, timecycle_modifier_list, value_3, timecycle_cycle_list, value_4;
    bool timecycle_state;
    uint32 timecycle_variable;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int64 buffer_1[9];
    uint32 buffer_2[6];

    if (*(uint32 *)arg_2 >= 0x40u) {
        *(uint128 *)buffer_2 = 0;
        if (vise_int_38eec4 <= 0) {
            value_2 = 0;
        } else {
            value_1 = 0;
            value_2 = 0;
            do {
                value_2 += *(uint8 *)(vise_long_38eed0 + 240LL * *(int *)((char *)&vise_data_38eee0 + value_1) + 77) ^ 1;
                value_1 += 4;
            } while (4LL * (uint32)vise_int_38eec4 != value_1);
        }
        if ((uint8)is_on_script_thread()) {
            timecycle_state = read_timecycle_state(buffer_1);
            timecycle_variable = 0;
            timecycle_modifier_list = 0;
            value_3 = 0;
            if (timecycle_state) {
                timecycle_variable = -1;
                do
                    ++timecycle_variable;
                while (read_timecycle_variable(timecycle_variable, buffer_2));
                timecycle_modifier_list = get_timecycle_modifier_list(buffer_1);
                timecycle_cycle_list = get_timecycle_cycle_list(0, &value_8);
                value_3 = timecycle_cycle_list + get_timecycle_cycle_list(1u, &value_8);
            }
        } else {
            timecycle_variable = 0;
            timecycle_modifier_list = 0;
            value_3 = 0;
        }
        value_4 = vise_int_38eec4 - value_2;
        value_5 = vise_long_38eec8;
        value_6 = vise_long_38f2e8;
        value_7 = vise_long_38f2e0;
        *(uint32 *)arg_2 = 64;
        AT(uint32, arg_2, 4) = timecycle_modifier_list;
        AT(uint32, arg_2, 8) = timecycle_variable;
        AT(uint32, arg_2, 12) = value_3;
        AT(uint32, arg_2, 16) = value_2;
        AT(uint32, arg_2, 20) = value_4;
        AT(uint64, arg_2, 24) = 0;
        AT(uint64, arg_2, 32) = value_5;
        AT(uint64, arg_2, 40) = value_6;
        AT(uint64, arg_2, 48) = value_7;
        AT(uint64, arg_2, 56) = 0;
    }
}

// Returns the id of the modifier at an index. Careful: this C does not know where the original gets rax from;
// the ELF uses the exact code.
int64 get_timecycle_id_at(int arg_1) {
    int64 value_1, value_2;

    if (arg_1 >= 0 && (int)get_timecycle_modifier_list(&value_2) > arg_1 && (value_1 = *(uint64 *)(value_2 + 8LL * (uint32)arg_1)) != 0)
        return AT(uint32, value_1, 56);
    else
        return 0;
}

// Copies a modifier's fields into a 40 byte information structure. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 fill_timecycle_entry_info(uint32 arg_1, int64 arg_2) {
    int64 value_1, result;
    int value_2, value_3, value_4, value_5;
    uint16 value_6;
    int64 buffer_1[4];

    get_timecycle_modifier_list(buffer_1);
    value_1 = *(uint64 *)(buffer_1[0] + 8LL * arg_1);
    value_2 = AT(uint32, value_1, 56);
    value_3 = AT(uint32, value_1, 4);
    value_4 = AT(uint32, value_1, 72);
    value_5 = AT(uint32, value_1, 88);
    value_6 = AT(uint16, value_1, 48);
    result = AT(uint64, value_1, 80);
    *(uint32 *)arg_2 = 40;
    AT(uint32, arg_2, 4) = value_2;
    AT(uint32, arg_2, 8) = arg_1;
    AT(uint32, arg_2, 12) = value_3;
    AT(uint32, arg_2, 16) = value_4;
    AT(uint64, arg_2, 20) = result;
    AT(uint32, arg_2, 28) = value_5;
    AT(uint32, arg_2, 32) = value_6;
    AT(uint32, arg_2, 36) = 0;
    return result;
}

// Turns a variable name into its hash using a name table.
int64 resolve_timecycle_variable_hash(uint32 arg_1, uint8 *pointer_1) {
    uint32 value_1;
    int64 i;

    value_1 = arg_1;
    for (i = 1; i != 85; i += 2) {
        if (arg_1 == 0 && pointer_1 != 0 && !(uint32)strstr())
            return LOW32((&vise_pointer_1ecca0)[i]);
    }
    if (!arg_1) {
        value_1 = 0;
        if (pointer_1) {
            if (*pointer_1)
                return hash_name_lowercase(pointer_1);
        }
    }
    return value_1;
}

// Checks an override name's characters and length.
bool is_valid_override_name(int64 arg_1) {
    uint64 value_1, value_4, value_5;
    int64 value_2;
    uint8 value_3;

    if (!arg_1)
        return 0;
    value_1 = 0;
    value_2 = 0x4000000002003LL;
    while (1) {
        value_3 = AT(uint8, arg_1, value_1);
        if (!value_3)
            break;
        if ((uint8)(value_3 - 48) >= 0xAu && (uint8)((value_3 & 0xDF) - 65) >= 0x1Au) {
            value_4 = (uint32)value_3 - 45;
            if ((uint32)value_4 > 0x32 || !_bittest64(&value_2, value_4))
                return 0;
        }
        value_5 = value_1 + 1;
        if (value_1++ >= 0x3F)
            return value_5 - 1 < 0x3F;
    }
    value_5 = value_1;
    return value_5 - 1 < 0x3F;
}

// Adds or updates an entry in the override array.
int64 store_timecycle_override(float amount_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 calloc_2, value_1, value_2, value_4, value_5, value_6, calloc_3, i, calloc_4, result, value_11, value_12, a5a, value_14;
    uint8 value_3;
    int strcmp_2, value_7, value_8, value_9, value_13, value_15;
    bool value_10;
    int *pointer_1;
    uint8 *pointer_2;

    calloc_2 = vise_long_38eed0;
    if (!vise_long_38eed0) {
        calloc_2 = calloc(0x100u, 0xF0u);
        vise_long_38eed0 = calloc_2;
        if (!calloc_2)
            return 5;
    }
    value_1 = (uint32)vise_int_38eec4;
    pointer_1 = vise_data_38eee0;
    if (vise_int_38eec4 > 0) {
        value_2 = a5a;
        value_3 = BYTE5(value_14);
        value_4 = 0;
        while (1) {
            value_5 = 240LL * *pointer_1;
            if (AT(uint64, calloc_2, value_5) == value_2 && *(uint8 *)(calloc_2 + value_5 + 77) == value_3) {
                value_6 = value_1;
                calloc_3 = calloc_2;
                strcmp_2 = strcmp();
                value_2 = a5a;
                value_3 = BYTE5(value_14);
                calloc_2 = calloc_3;
                value_1 = value_6;
                if (!strcmp_2 && (!BYTE5(value_14) || *(uint32 *)(calloc_3 + value_5 + 72) == (uint32)value_14))
                    break;
            }
            ++value_4;
            ++pointer_1;
            if (value_1 == value_4) {
                LOW32(value_4) = -1;
                break;
            }
        }
        value_7 = 0;
        if ((int)value_1 > 0) {
            for (i = 0; i != value_1; ++i)
                value_7 += *(uint8 *)(calloc_2 + 240LL * vise_data_38eee0[i] + 77) == value_3;
            LOW8(value_7) = value_7 == 64;
        }
        if ((int)value_4 < 0) {
            result = 5;
            if ((uint32)value_1 == 256 || ((uint8)value_7 & (value_3 == 0)) != 0)
                return result;
        } else {
            *(uint8 *)(calloc_2 + 240LL * vise_data_38eee0[(uint32)value_4] + 76) = 0;
            value_8 = value_1 - 1;
            calloc_4 = calloc_2;
            memmove();
            calloc_2 = calloc_4;
            LOW32(value_1) = value_8;
        }
    }
    pointer_2 = (uint8 *)(calloc_2 + 76);
    value_9 = -1;
    do {
        ++value_9;
        value_10 = *pointer_2 == 0;
        pointer_2 += 240;
    } while (!value_10);
    LOW32(value_11) = value_1;
    if ((int)value_1 > 0) {
        value_11 = (uint32)value_1;
        while (1) {
            value_12 = vise_data_38eee0[value_11 - 1];
            if (*(uint32 *)(calloc_2 + 240 * value_12 + 92) <= value_15)
                break;
            vise_data_38eee0[value_11--] = value_12;
            if ((uint64)(value_11 + 1) <= 1) {
                LOW32(value_11) = 0;
                break;
            }
        }
    }
    value_13 = value_1;
    memcpy_import();
    vise_data_38eee0[(int)value_11] = value_9;
    vise_int_38eec4 = value_13 + 1;
    return 0;
}

// Finds overrides by name and changes their strength.
int64 modify_timecycle_override(int64 arg_1, int64 arg_2, char arg_3, int arg_4, float amount_1) {
    uint32 value_1;
    int64 value_2, value_5;
    uint64 value_3;
    int value_4, value_6, value_7;
    float amount_2;
    char value_8, value_9;

    value_1 = 1;
    if (is_valid_override_name(arg_2) && amount_1 >= 0.0 && *(float *)&vise_int_16c9f8 >= amount_1) {
        value_1 = 7;
        if ((uint8)is_on_script_thread()) {
            if (vise_int_38eec4 <= 0) {
                return 6;
            } else {
                value_2 = vise_long_38eed0;
                value_7 = arg_4;
                value_9 = arg_3 & (arg_4 != 0);
                value_3 = (uint32)vise_int_38eec4 + 1LL;
                value_6 = vise_int_38eec4;
                value_4 = -vise_int_38eec4;
                value_8 = 0;
                do {
                    value_5 = 240LL * vise_data_38eee0[value_3 - 2];
                    if (AT(uint64, value_2, value_5) == arg_1 && *(uint8 *)(value_2 + value_5 + 77) == arg_3 && !(uint32)strcmp() &&
                        (!value_9 || *(uint32 *)(value_2 + value_5 + 72) == value_7)) {
                        if (amount_1 <= 0.0 || (amount_2 = *(float *)(value_2 + value_5 + 80), amount_2 <= 0.0)) {
                            *(uint8 *)(value_2 + value_5 + 76) = 0;
                            vise_int_38eec4 = value_6 - 1;
                            memmove();
                            value_8 = 1;
                            --value_6;
                        } else {
                            *(uint32 *)(value_2 + value_5 + 84) = 0;
                            *(float *)(value_2 + value_5 + 88) = amount_2 / amount_1;
                            *(uint8 *)(value_2 + value_5 + 78) = 1;
                            value_8 = 1;
                        }
                    }
                    --value_3;
                    ++value_4;
                } while (value_3 > 1);
                value_1 = 6;
                if ((value_8 & 1) != 0)
                    return 0;
            }
        }
    }
    return value_1;
}

// Tests whether a variable passes the requested filter kind.
char matches_timecycle_variable_filter(int64 arg_1, int arg_2, float amount_1) {
    if (arg_2 == 2)
        return is_fraction_variable_match(arg_1, amount_1);
    if (arg_2 == 1)
        return (AT(uint32, arg_1, 4) & 0xFFFFFFFE) == 2;
    if (arg_2)
        return 0;
    return AT(uint32, arg_1, 4) != 6 || AT(float, arg_1, 12) >= amount_1;
}

// Tests a variable type and that the value lies from 0 to 1.
bool is_fraction_variable_match(int64 arg_1, float amount_1) {
    return (AT(uint32, arg_1, 4) & 0xFFFFFFFE) == 2 && amount_1 >= 0.0 && *(float *)&int_16c594 >= amount_1;
}

// Applies, blends and restores float overrides kept per entity.
void update_entity_value_overrides(void) {
    uint64 value_1;
    int64 value_2, value_4, value_6, value_7, savedregs;
    int list_catalogue_keys_2, value_3, value_5;
    bool value_8;
    int64 *pointer_1;

    if (((uint32)vise_int_38f2f4 || JOIN64(HIGH32(vise_int_38f2f4), 0) != vise_int_38f2fc) && (++vise_int_38f300 & 7) == 0) {
        savedregs = (int64)&savedregs;
        if (vise_int_38f2fc > 0) {
            value_1 = (uint32)vise_int_38f2fc + 1LL;
            pointer_1 = (int64 *)((char *)&vise_data_38f310 + 24 * (uint32)vise_int_38f2fc - 24);
            do {
                apply_entity_value_override(pointer_1, (float *)pointer_1);
                if (*((float *)pointer_1 + 5) == *((float *)pointer_1 + 4) || !get_entity_float_field(pointer_1)) {
                    value_2 = --vise_int_38f2fc;
                    value_2 *= 3;
                    pointer_1[2] = *((uint64 *)&vise_data_38f310 + value_2 + 2);
                    *(uint128 *)pointer_1 = *(uint128 *)((char *)&vise_data_38f310 + 8 * value_2);
                }
                --value_1;
                pointer_1 -= 3;
            } while (value_1 > 1);
        }
        if (vise_int_38f2f4) {
            list_catalogue_keys_2 = list_catalogue_keys(1, vise_data_390b10, 256);
            if (list_catalogue_keys_2 > 0) {
                value_3 = list_catalogue_keys_2 - 1;
                if ((uint32)(list_catalogue_keys_2 - 1) >= 0xFF)
                    value_3 = 255;
                value_4 = (uint32)(value_3 + 1);
                value_5 = vise_int_38f2fc;
                value_6 = 0;
                do {
                    if (value_5 <= 0)
                        goto LABEL_23;
                    value_7 = 0;
                    value_8 = 0;
                    do {
                        while (value_8) {
                            ++value_7;
                            value_8 = 1;
                            if (value_7 == value_5)
                                goto LABEL_24;
                        }
                        value_8 = *(uint128 *)&vise_data_390b10[2 * value_6] == *(uint128 *)((char *)&vise_data_38f310 + 24 * value_7++);
                    } while (value_7 != value_5);
                    if (!value_8) {
                    LABEL_23:
                        apply_entity_value_override(&vise_data_390b10[2 * value_6], 0);
                        value_5 = vise_int_38f2fc;
                    }
                LABEL_24:
                    ++value_6;
                } while (value_6 != value_4);
            }
        }
    }
}

// Forwards two values to the size writing helper.
int64 write_override_value_size(int64 arg_1, int64 arg_2) {
    return write_capped_size(arg_1, arg_2);
}

// Writes an entity's overridden float and returns its location.
float *apply_entity_value_override(int64 *pointer_1, float *pointer_2) {
    Vec128 vector_1, vector_2;
    int64 value_1, value_2, value_3, value_4, value_6, value_7;
    float amount_1, amount_2;
    int value_5;
    int128 wide_1;
    int32 value_8, value_9;
    float *pointer_3;
    float *result;
    float *pointer_4;
    float *pointer_5;

    pointer_3 = pointer_2;
    result = get_entity_float_field(pointer_1);
    if (!result)
        return result;
    pointer_4 = result;
    if (pointer_2) {
        pointer_4 = result;
        if (*result == pointer_2[5])
            pointer_4 = pointer_2 + 4;
    }
    vector_1 = (Vec128) * (uint32 *)pointer_4;
    value_1 = (uint32)vise_int_38f2f8;
    if (vise_int_38f2f8 > 0) {
        value_2 = *pointer_1;
        value_3 = pointer_1[1];
        pointer_5 = (float *)&vise_data_391b20;
        while (*((uint64 *)pointer_5 - 2) != value_2 || *((uint64 *)pointer_5 - 1) != value_3) {
            pointer_5 += 6;
            if (!--value_1)
                goto LABEL_10;
        }
        goto LABEL_17;
    }
LABEL_10:
    value_4 = (uint32)vise_int_38f2f4;
    vector_2 = vector_1;
    if (vise_int_38f2f4 > 0) {
        pointer_5 = (float *)&vise_data_392120;
        while (1) {
            if (*(float *)vector_1.m128i_i32 >= *(pointer_5 - 2)) {
                amount_1 = *(pointer_5 - 1);
                if (amount_1 == 0.0 || amount_1 > *(float *)vector_1.m128i_i32)
                    break;
            }
            pointer_5 += 22;
            if (!--value_4) {
                vector_2 = vector_1;
                goto LABEL_19;
            }
        }
    LABEL_17:
        vector_2 = vector_1;
        if (*pointer_5 != *(float *)&int_16c594) {
            vector_2 = vector_1;
            *(float *)vector_2.m128i_i32 =
                AS(float, *(float *)vector_1.m128i_i32 / fmaxf(AS(vec_f4, *pointer_5), AS(vec_f4, *(float *)&int_16c9ac)));
        }
    }
LABEL_19:
    amount_2 = *result;
    if (!pointer_3) {
        if (*(float *)vector_2.m128i_i32 == amount_2)
            return result;
        value_5 = vise_int_38f2fc;
        if (vise_int_38f2fc > 255)
            return result;
        ++vise_int_38f2fc;
        pointer_3 = (float *)((char *)&vise_data_38f310 + 24 * value_5);
        *(uint128 *)pointer_3 = *(uint128 *)pointer_1;
        amount_2 = *result;
    }
    if (*(float *)vector_2.m128i_i32 != amount_2) {
        wide_1 = *(uint128 *)pointer_1;
        value_6 = (uint32)mm_cvtsi128_si32(vector_2);
        value_7 = 0;
        value_8 = vector_1.m128i_i32[0];
        value_9 = vector_2.m128i_i32[0];
        result = (float *)call_game_native(0x900563B76B45FEF7LL, &wide_1, 3);
        vector_2.m128i_i32[0] = value_9;
        vector_1.m128i_i32[0] = value_8;
    }
    pointer_3[4] = *(float *)vector_1.m128i_i32;
    pointer_3[5] = *(float *)vector_2.m128i_i32;
    return result;
}

// Probably: returns whether the caller is in a script.
int64 PC_CALL is_entity_override_ready() {
    return (uint8)is_on_script_thread();
}

// Adds a named override for an entity and checks its owner. Careful: this C does not know where the original
// gets r8, r9, rcx, rdx from; the ELF uses the exact code.
int64 PC_CALL add_entity_value_override(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    float amount_1, amount_2, amount_3;
    int64 value_2, value_4, value_5, value_6, value_7, value_8, value_9, value_11;
    int value_3, value_10;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int64 *pointer_1;
    int64 *pointer_2;
    int64 *pointer_3;
    int128 *pointer_4;
    uint32 *pointer_5;
    uint32 *pointer_6;
    uint32 *pointer_7;
    int64 *pointer_8;
    int64 *pointer_9;

    // Never set in the original either: leftovers of the registers.
    value_6 = 0;
    value_7 = 0;
    value_8 = 0;
    value_9 = 0;
    value_1 = 1;
    if (arg_3) {
        if (*(uint32 *)arg_3 >= 0x50u && is_valid_entity_override_name(arg_3 + 16)) {
            amount_1 = AT(float, arg_3, 4);
            if ((float)(amount_1 - amount_1) == 0.0) {
                amount_2 = AT(float, arg_3, 8);
                if (amount_2 >= 0.0 && amount_1 >= 0.0 && (float)(amount_2 - amount_2) == 0.0 && (amount_2 <= 0.0 || amount_1 < amount_2)) {
                    amount_3 = AT(float, arg_3, 12);
                    if (amount_3 >= 0.0 && *(float *)&int_16c594 >= amount_3) {
                        value_1 = 7;
                        if ((uint8)is_on_script_thread()) {
                            pointer_1 = (int64 *)&vise_data_392110;
                            pointer_2 = 0;
                            pointer_8 = (int64 *)((char *)&vise_data_392110 + 88 * vise_int_38f2f4);
                            if (vise_int_38f2f4 < 32LL)
                                pointer_2 = (int64 *)((char *)&vise_data_392110 + 88 * vise_int_38f2f4);
                            pointer_9 = pointer_2;
                            value_2 = (uint32)vise_int_38f2f4;
                            value_11 = (uint32)vise_int_38f2f4;
                            if (vise_int_38f2f4 <= 0LL) {
                            LABEL_20:
                                pointer_3 = pointer_9;
                                if (pointer_9) {
                                    if (pointer_9 == pointer_8)
                                        vise_int_38f2f4 = value_11 + 1;
                                    pointer_4 = &wide_1;
                                    wide_4 = 0;
                                    wide_3 = 0;
                                    wide_2 = 0;
                                    wide_1 = 0;
                                    value_10 = 0;
                                    value_3 = AT(uint32, arg_3, 12);
                                    value_4 = AT(uint64, arg_3, 4);
                                    *pointer_9 = arg_2;
                                    pointer_3[1] = value_4;
                                    *((uint32 *)pointer_3 + 4) = value_3;
                                    pointer_5 = (uint32 *)pointer_3 + 5;
                                    value_5 = 17;
                                    pointer_6 = pointer_5;
                                    while (value_5) {
                                        *pointer_6 = *(uint32 *)pointer_4;
                                        pointer_4 = (int128 *)((char *)pointer_4 + 4);
                                        ++pointer_6;
                                        --value_5;
                                    }
                                    pointer_7 = pointer_5;
                                    copy_string_bounded_import();
                                    ((void (*)(uint32 *, int64, int64, int64, int64, int64, uint64, uint64, uint64, uint64, uint64, uint64,
                                               uint64, uint64, int))inside_8fbfa)(
                                        pointer_7, arg_3 + 16, value_6, value_7, value_8, value_9, wide_1, *((uint64 *)&wide_1 + 1), wide_2,
                                        *((uint64 *)&wide_2 + 1), wide_3, *((uint64 *)&wide_3 + 1), wide_4, *((uint64 *)&wide_4 + 1),
                                        value_10);
                                    return 0;
                                } else {
                                    return 5;
                                }
                            } else {
                                while (1) {
                                    if (!(uint32)strcmp()) {
                                        pointer_9 = pointer_1;
                                        if (*pointer_1 != arg_2)
                                            return 4;
                                    }
                                    pointer_1 += 11;
                                    if (!--value_2)
                                        goto LABEL_20;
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

// Removes an entity's override with a given name.
int64 PC_CALL remove_entity_named_override(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    text_1 = 0;
    value_1 = 1;
    if (is_valid_entity_override_name(arg_3)) {
        value_1 = 7;
        if ((uint8)is_on_script_thread()) {
            value_1 = 6;
            if ((uint32)erase_entity_overrides((char *)arg_2, (char *)arg_3, text_1))
                return 0;
        }
    }
    return value_1;
}

// Removes all entity overrides of one owner.
int64 PC_CALL remove_owner_overrides(int64 arg_1, int64 arg_2) {
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    text_1 = 0;
    if ((uint8)is_on_script_thread())
        return erase_entity_overrides((char *)arg_2, 0, text_1);
    else
        return 0;
}

// Stores or updates an entity's override value and original.
int64 PC_CALL set_entity_value_override(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1;
    int value_2;
    uint64 value_3, value_5;
    int64 value_4, value_7, value_8, value_9;
    float amount_1, amount_2, amount_3;
    bool value_6;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    char *text_1;
    char *text_2;
    char *text_3;

    value_1 = 1;
    if (!(arg_3 | arg_4))
        return value_1;
    if (amount_3 < 0.0)
        return value_1;
    if (*(float *)&int_16c594 < amount_3)
        return value_1;
    *(uint64 *)&wide_1 = arg_3;
    *((uint64 *)&wide_1 + 1) = arg_4;
    value_1 = 7;
    if (!(uint8)is_on_script_thread())
        return value_1;
    if (!get_entity_float_field(&wide_1))
        return 6;
    value_2 = vise_int_38f2f8;
    if (vise_int_38f2f8 <= 0) {
        amount_1 = amount_3;
        amount_2 = *(float *)&int_16c594;
        goto LABEL_16;
    }
    value_3 = (uint32)vise_int_38f2f8 + 1LL;
    text_1 = (char *)&vise_long_391b10 + 24 * (uint32)vise_int_38f2f8 - 24;
    do {
        if (!get_entity_float_field(text_1)) {
            value_4 = --vise_int_38f2f8;
            value_4 *= 3;
            *((uint64 *)text_1 + 2) = *((uint64 *)&vise_long_391b10 + value_4 + 2);
            *(uint128 *)text_1 = *(int128 *)((char *)&vise_long_391b10 + 8 * value_4);
        }
        --value_3;
        text_1 -= 24;
    } while (value_3 > 1);
    value_2 = vise_int_38f2f8;
    amount_1 = amount_3;
    amount_2 = *(float *)&int_16c594;
    if (vise_int_38f2f8 <= 0) {
    LABEL_16:
        LOW32(value_5) = 0;
        if (amount_2 <= amount_1)
            goto LABEL_26;
        goto LABEL_25;
    }
    if (vise_long_391b10 == wide_1) {
        LOW32(value_5) = 0;
        value_6 = 1;
    } else {
        text_2 = (char *)&vise_data_391b30;
        value_5 = 0;
        while ((uint32)vise_int_38f2f8 - 1LL != value_5) {
            text_3 = text_2;
            text_2 += 24;
            ++value_5;
            if (*(uint128 *)(text_3 - 8) == wide_1) {
                value_6 = value_5 < (uint32)vise_int_38f2f8;
                goto LABEL_23;
            }
        }
        value_6 = value_5 + 1 < (uint32)vise_int_38f2f8;
        LOW32(value_5) = vise_int_38f2f8;
    }
LABEL_23:
    value_1 = 5;
    if ((uint32)value_5 != 64) {
        amount_1 = amount_3;
        if (*(float *)&int_16c594 <= amount_3) {
            if (value_6) {
                value_8 = --vise_int_38f2f8;
                value_9 = 3LL * (uint32)value_5;
                *((uint64 *)&vise_long_391b10 + value_9 + 2) = *((uint64 *)&vise_long_391b10 + 3 * value_8 + 2);
                *(int128 *)((char *)&vise_long_391b10 + 8 * value_9) = *(int128 *)((char *)&vise_long_391b10 + 24 * value_8);
            }
            goto LABEL_26;
        }
    LABEL_25:
        value_7 = 3LL * (uint32)value_5;
        *(int128 *)((char *)&vise_long_391b10 + 8 * value_7) = wide_1;
        *((float *)&vise_long_391b10 + 2 * value_7 + 4) = amount_1;
        vise_int_38f2f8 = value_2 + ((uint32)value_5 == value_2);
    LABEL_26:
        ((void (*)(void))inside_8fbfa)();
        return 0;
    }
    return value_1;
}

// Probably: returns zero if the fifth argument is zero, else error 7.
int64 report_override_argument(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int arg_5) {
    int64 result;

    result = 7;
    if (!arg_5)
        return 0;
    return result;
}

// Fills a 112 byte structure with override counts.
int64 get_override_statistics(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result;

    result = 1;
    if (arg_3) {
        if (*(uint32 *)arg_3 >= 0x70u) {
            AT(uint128, arg_3, 88) = 0;
            AT(uint128, arg_3, 72) = 0;
            AT(uint128, arg_3, 56) = 0;
            AT(uint128, arg_3, 40) = 0;
            AT(uint128, arg_3, 24) = 0;
            AT(uint128, arg_3, 8) = 0;
            AT(uint64, arg_3, 104) = 0;
            *(uint32 *)arg_3 = 112;
            AT(uint32, arg_3, 4) = vise_int_38f2f4;
            AT(uint32, arg_3, 16) = 1;
            return 0;
        }
    }
    return result;
}

// Checks a name's characters and length.
bool is_valid_entity_override_name(int64 arg_1) {
    uint64 value_1, value_4, value_5;
    int64 value_2;
    uint8 value_3;

    if (!arg_1)
        return 0;
    value_1 = 0;
    value_2 = 0x4000000002003LL;
    while (1) {
        value_3 = AT(uint8, arg_1, value_1);
        if (!value_3)
            break;
        if ((uint8)(value_3 - 48) >= 0xAu && (uint8)((value_3 & 0xDF) - 65) >= 0x1Au) {
            value_4 = (uint32)value_3 - 45;
            if ((uint32)value_4 > 0x32 || !_bittest64(&value_2, value_4))
                return 0;
        }
        value_5 = value_1 + 1;
        if (value_1++ >= 0x3F)
            return value_5 - 1 < 0x3F;
    }
    value_5 = value_1;
    return value_5 - 1 < 0x3F;
}

// Removes matching override records and returns how many.
int64 erase_entity_overrides(char *text_1, char *text_2, char *text_3) {
    int64 value_1, value_4;
    int value_2, value_3, value_5, value_6;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;

    value_1 = (uint32)vise_int_38f2f4;
    value_5 = vise_int_38f2f4;
    if (vise_int_38f2f4 <= 0) {
        value_2 = 0;
    } else {
        text_4 = text_2;
        text_5 = text_1;
        value_2 = 0;
        text_6 = (char *)&vise_data_392124;
        text_3 = (char *)&vise_data_392110;
        do {
            if (*(char **)(text_6 - 20) != text_5 || text_4 && (text_1 = text_6, text_2 = text_4, value_6 = value_2, text_7 = text_3,
                                                                value_3 = strcmp(), text_3 = text_7, value_2 = value_6, value_3)) {
                value_4 = value_2++;
                text_8 = &text_3[88 * value_4];
                copy_memory(text_8, text_6 - 20, 0x58u);
                text_2 = text_6 + 68;
                text_1 = text_8 + 88;
            }
            text_6 += 88;
            --value_1;
        } while (value_1);
    }
    vise_int_38f2f4 = value_2;
    if (value_5 != value_2)
        ((void (*)(char *, char *, char *))inside_8fbfa)(text_1, text_2, text_3);
    return (uint32)(value_5 - value_2);
}

// Returns the table of VISE exports.
char ***get_vise_export_table(void) {
    return &vise_pointer_1ecf90;
}

// Records a VISE plugin in a list of up to 16.
int64 add_vise_plugin(int64 arg_1, int64 arg_2, int arg_3) {
    int64 value_1, value_2, result;

    value_1 = vise_int_392c14;
    if (vise_int_392c14 > 15LL)
        return write_log_line_cc1cc("VISE: no room for more plug-ins: %s", (const char *)arg_2);
    ++vise_int_392c14;
    value_2 = 264 * value_1;
    result = memset();
    *(uint64 *)((char *)&vise_data_392c20 + value_2 + 240) = arg_1;
    *(uint64 *)((char *)&vise_data_392c20 + value_2 + 248) = arg_2;
    *(uint64 *)((char *)&vise_data_392c20 + value_2 + 256) = 0;
    return result;
}

// Creates the VISE script thread and logs a failure.
int64 start_vise_script(void) {
    int64 result;

    result = forward_two_argument_call(run_vise_script, 0);
    if (!(uint8)result)
        return write_log_line_cc1cc(aViseDoesNotSta);
    return result;
}

extern _UNKNOWN loc_F05D;

// Starts the VISE plugins and then runs their frame work. Careful: this C does not know where the original gets
// rdx from; the ELF uses the exact code.
int64 run_vise_script(double amount_1, int64 arg_1, int64 arg_2) {
    int64 main_thread_block;
    const char *text_1;
    uint64 *builtin_export_list_cached;
    void (*value_1)(uint64 *, char *, int64, int64 (*)(int64), double);
    int64 value_2;
    double amount_2;
    int64 value_3;
    char *text_2;
    int64 (*value_4)(char *, void *, int128 *, char *);
    int current_caller_mod;
    uint32 value_5;
    uint32 value_6;
    uint32 current_caller_mod_2;
    const char *text_3;
    int64 value_7;
    double amount_3;
    uint8 *pointer_1;
    int value_8;
    const char *text_4;
    int value_9;
    const char *text_5;
    int value_10;
    int64 value_11;
    int value_12;
    uint8 *pointer_2;
    int64 value_13;
    void (*value_14)(uint64, uint64, uint64, uint64);
    uint8 *pointer_3;
    int64 i;
    int64 export_table;
    int64 check_vise_plugins_present_2;
    int64 (*value_15)(char *, const char *, int64, int64);
    int64 vise_api_table;
    int64 value_16;
    uint32 value_17;
    int64 check_vise_plugins_present_3;
    void (*value_18)(char *, const char *, int64, void *);
    void *vise_draw_table;
    int64 value_19;
    char *text_6;
    int64 check_vise_plugins_present_4;
    void (*value_20)(char *, const char *, int64, int64 *);
    int64 *vise_ped_bone_table;
    int64 value_21;
    int value_22;
    uint8 *pointer_4;
    int64 j;
    int64 (*value_23)(char *, char *);
    uint32 value_24;
    const char *text_7;
    int64 value_25;
    char value_26;
    bool value_27;
    int64 forward_to_game_query;
    int value_28;
    int64 *pointer_5;
    int64 value_29;
    int64 value_30;
    int64 value_31;
    int mod_tick_count;
    int64 k;
    int value_32;
    double amount_4;
    uint32 current_caller_mod_3;
    int64 current_caller_mod_4;
    int64 value_33;
    int forward_to_query;
    int value_34;
    int64 value_35;
    int64 m;
    int value_36;
    int current_caller_mod_5;
    uint32 (*value_37)(int *, uint64, uint64, uint64, int128 *);
    bool value_38;
    int64 n;
    uint32 current_caller_mod_6;
    int64 current_caller_mod_7;
    void (*value_39)(int128 *, int64, void *, int64);
    int64 value_40;
    void *reset_vise_draw_context_2;
    int64 value_41;
    float *reset_vise_draw_context_3;
    bool value_42;
    char vise_script_windows;
    int64 ii;
    uint32 current_caller_mod_8;
    int64 current_caller_mod_9;
    int64 value_43;
    uint32 current_caller_mod_10;
    int64 current_caller_mod_11;
    int64 value_44;
    int64 value_45;
    int64 thread_block_pointer;
    int value_46;
    int128 wide_1;
    int128 wide_2;
    int128 wide_3;
    int64 value_47;
    void (*value_48)(uint64, uint64, uint64, uint64);
    int value_49;
    double amount_5;
    int64 value_50;
    int64 value_51;
    uint32 (*value_52)(char *, float *, int64, int64);
    bool value_53;
    char value_54;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_16 = 0;
    value_19 = 0;
    value_21 = 0;
    value_33 = 0;
    value_41 = 0;
    value_43 = 0;
    value_44 = 0;
    main_thread_block = get_main_thread_block();
    if ((uint8)switch_thread_block_start(main_thread_block)) {
        text_1 = aKeyboardhandle;
        builtin_export_list_cached = (uint64 *)get_builtin_export_list_cached();
        value_1 = (void (*)(uint64 *, char *, int64, int64 (*)(int64), double))find_name_in_export_table(builtin_export_list_cached,
                                                                                                         aKeyboardhandle);
        if (value_1)
            value_1(builtin_export_list_cached, aKeyboardhandle, value_2, run_vise_draw_callbacks, amount_1);
        if (vise_int_392c14 <= 0)
            goto LABEL_43;
        amount_2 = 0.0;
        while (1) {
            amount_5 = amount_2;
            value_3 = 264LL * *(uint64 *)&amount_2;
            text_2 = (char *)&vise_data_392c20 + value_3;
            value_4 = (int64 (*)(char *, void *, int128 *, char *))find_export_table_if_present(
                *(uint64 *)((char *)&vise_data_392c20 + value_3 + 240));
            current_caller_mod = find_current_caller_mod();
            enter_mod_context(&value_50, current_caller_mod, 0);
            if (value_4) {
                value_51 = value_3;
                memcpy_import();
                *((uint64 *)text_2 + 1) = text_2;
                amount_1 = 0.0;
                wide_1 = 0;
                wide_3 = 0;
                wide_2 = 0;
                value_47 = 0;
                LOW32(wide_1) = 56;
                value_5 = value_4((char *)&vise_data_392c20 + value_3, &vise_data_1ed0e0, &wide_1, (char *)&vise_data_392c20 + value_3);
                if (!value_5) {
                    text_4 = (const char *)*((uint64 *)&wide_1 + 1);
                    value_9 = wide_2;
                    if (!*((uint64 *)&wide_1 + 1))
                        value_9 = 0;
                    text_5 = (const char *)&data_15b0c2;
                    if (!*((uint64 *)&wide_1 + 1))
                        text_4 = (const char *)&data_15b0c2;
                    value_10 = 0;
                    if (*((uint64 *)&wide_2 + 1)) {
                        value_10 = wide_3;
                        text_5 = (const char *)*((uint64 *)&wide_2 + 1);
                    }
                    value_11 = value_51;
                    text_1 = *(const char **)((char *)&vise_data_392c20 + value_51 + 248);
                    write_log_line_cc1cc("VISE: %s runs: %.*s %.*s", text_1, value_9, text_4, value_10, text_5);
                    leave_mod_context((int *)&value_50);
                    *((uint8 *)&vise_data_392c20 + value_11 + 256) = 1;
                    amount_3 = amount_5;
                    goto LABEL_28;
                }
                value_6 = value_5;
                current_caller_mod_2 = find_current_caller_mod();
                text_3 = aUnknown;
                if (value_6 <= 8)
                    text_3 = (char *)vise_data_1bb368 + vise_data_1bb368[value_6 - 1];
                text_1 = aVisePlugInItsS;
                report_mod_not_running(current_caller_mod_2, "VISE plug-in, its start says: %s", text_3);
                leave_mod_context((int *)&value_50);
                value_3 = value_51;
            } else {
                text_1 = *(const char **)((char *)&vise_data_392c20 + value_3 + 248);
                write_log_line_cc1cc("VISE: %s is not a VISE plug-in (it has no vise_plugin_init)", text_1);
                leave_mod_context((int *)&value_50);
            }
            *((uint8 *)&vise_data_392c20 + value_3 + 256) = 2;
            value_7 = 0;
            amount_3 = amount_5;
            do {
                if (*(char **)&data_393cb0[value_7 + 8] == text_2) {
                    pointer_1 = &data_393cb0[value_7];
                    value_8 = (uint8)data_393cb0[value_7];
                    if (value_8 == 8) {
                        release_vise_menu_entry(pointer_1);
                    } else if (value_8 == 7) {
                        remove_function_redirect(*(uint64 *)&data_393cb0[value_7 + 24]);
                        data_393cb0[value_7] = 0;
                    } else {
                        *pointer_1 = 0;
                    }
                }
                value_7 += 184;
            } while (value_7 != 58880);
        LABEL_28:
            *(uint64 *)&amount_2 = *(uint64 *)&amount_3 + 1LL;
            value_12 = vise_int_392c14;
            if (*(int64 *)&amount_2 >= vise_int_392c14) {
                if (vise_int_392c14 > 0) {
                    pointer_2 = &vise_data_392d20;
                    value_13 = 0;
                    do {
                        if (*pointer_2 != 2) {
                            text_1 = aViseLuauDispat;
                            value_14 = (void (*)(uint64, uint64, uint64, uint64))find_export_table_if_present(*((uint64 *)pointer_2 - 2));
                            value_12 = vise_int_392c14;
                            if (value_14)
                                goto LABEL_35;
                        }
                        ++value_13;
                        pointer_2 += 264;
                    } while (value_13 < value_12);
                    value_14 = 0;
                LABEL_35:
                    if (value_12 > 0) {
                        pointer_3 = &vise_data_392d20;
                        for (i = 0; i < value_12; ++i) {
                            if (*pointer_3 != 2) {
                                text_1 = aViseLuauHasUiH;
                                export_table = find_export_table_if_present(*((uint64 *)pointer_3 - 2));
                                if (export_table)
                                    goto LABEL_45;
                                value_12 = vise_int_392c14;
                            }
                            pointer_3 += 264;
                        }
                    }
                LABEL_44:
                    export_table = 0;
                LABEL_45:
                    value_52 = (uint32 (*)(char *, float *, int64, int64))export_table;
                    check_vise_plugins_present_2 = check_vise_plugins_present();
                    if (check_vise_plugins_present_2) {
                        value_15 = (int64 (*)(char *, const char *, int64, int64))check_vise_plugins_present_2;
                        vise_api_table = get_vise_api_table();
                        value_17 = value_15(aViseLuauSetGam, text_1, value_16, vise_api_table);
                        if (value_17 > 8)
                            text_1 = aUnknown;
                        else
                            text_1 = vise_pointer_1ed230[value_17];
                        write_log_line_cc1cc("VISE: the scripts' game UI: %s", text_1);
                    }
                    check_vise_plugins_present_3 = check_vise_plugins_present();
                    if (check_vise_plugins_present_3) {
                        value_18 = (void (*)(char *, const char *, int64, void *))check_vise_plugins_present_3;
                        vise_draw_table = get_vise_draw_table();
                        value_18(aViseLuauSetUiB, text_1, value_19, vise_draw_table);
                    }
                    text_6 = aViseLuauSetAni;
                    check_vise_plugins_present_4 = check_vise_plugins_present();
                    if (check_vise_plugins_present_4) {
                        value_20 = (void (*)(char *, const char *, int64, int64 *))check_vise_plugins_present_4;
                        vise_ped_bone_table = get_vise_ped_bone_table();
                        value_20(aViseLuauSetAni, text_1, value_21, vise_ped_bone_table);
                    }
                    value_22 = vise_int_392c14;
                    if (vise_int_392c14 > 0) {
                        pointer_4 = &vise_data_392d20;
                        for (j = 0; j < value_22; ++j) {
                            if (*pointer_4 != 2) {
                                text_6 = (char *)*((uint64 *)pointer_4 - 2);
                                value_23 = (int64 (*)(char *, char *))find_export_table_if_present(text_6);
                                if (value_23) {
                                    value_24 = value_23(text_6, aViseLuauWatchD);
                                    vise_int_393ca8 = value_24 == 0;
                                    if (value_24 > 8)
                                        text_7 = aUnknown;
                                    else
                                        text_7 = vise_pointer_1ed230[value_24];
                                    text_6 = aViseScriptsInS;
                                    write_log_line_cc1cc("VISE: scripts in scripts/: %s", text_7);
                                    break;
                                }
                                value_22 = vise_int_392c14;
                            }
                            pointer_4 += 264;
                        }
                    }
                    value_53 = value_14 != 0 && value_52 != 0;
                    value_51 = 0;
                    value_48 = value_14;
                    while (1) {
                        if ((value_51 & 1) == 0) {
                            value_25 = 0;
                            do {
                                value_26 = data_393cb0[value_25];
                                if (value_26 == 8)
                                    break;
                                value_27 = value_25 == 58696;
                                value_25 += 184;
                            } while (!value_27);
                            if (value_26 == 8) {
                                return_without_effect();
                                forward_to_game_query = forward_to_game_query_118d50();
                                LOW8(forward_to_game_query) = 1;
                                value_51 = forward_to_game_query;
                            }
                        }
                        if (!(uint8)forward_to_game_query_118d70()) {
                            if (vise_int_3a6304 > 0) {
                                value_28 = vise_int_3a6304 + 1;
                                do {
                                    pointer_5 = (int64 *)vise_long_3a6308;
                                    vise_long_3a6308 = *(uint64 *)vise_long_3a6308;
                                    --vise_int_3a6304;
                                    if (!vise_long_3a6308)
                                        vise_pointer_1ed228 = (int64)&vise_long_3a6308;
                                    value_29 = pointer_5[2];
                                    value_30 = pointer_5[3];
                                    value_31 = (int64)pointer_5 + value_29 + 32;
                                    if (!value_30)
                                        value_31 = 0;
                                    dispatch_vise_event((int64)(pointer_5 + 4), value_29, value_31, value_30, pointer_5[1]);
                                    text_6 = (char *)pointer_5;
                                    free();
                                    --value_28;
                                } while (value_28 > 1);
                            }
                            value_54 = vise_byte_3a6301;
                            vise_byte_3a6301 = 1;
                            mod_tick_count = get_mod_tick_count();
                            for (k = 32; k != 58912; k += 184) {
                                if (data_393cb0[k - 32] == 1 && *(uint8 *)(*(uint64 *)&data_393cb0[k - 24] + 256LL) == 1) {
                                    value_32 = *(uint32 *)&data_393cb0[k];
                                    amount_1 = (double)(mod_tick_count - value_32) / *(double *)&long_16d310;
                                    amount_4 = 0.0;
                                    if (value_32)
                                        amount_4 = (double)(mod_tick_count - value_32) / *(double *)&long_16d310;
                                    amount_5 = amount_4;
                                    *(uint32 *)&data_393cb0[k] = (mod_tick_count == 0) + mod_tick_count;
                                    current_caller_mod_3 = find_current_caller_mod();
                                    current_caller_mod_4 = current_caller_mod_3;
                                    enter_mod_context(&wide_1, current_caller_mod_3, 3);
                                    (*(void (**)(int128 *, int64, int64, uint64, double, double))&data_393cb0[k - 16])(
                                        &wide_1, current_caller_mod_4, value_33, *(uint64 *)&data_393cb0[k - 8], amount_1, amount_5);
                                    text_6 = (char *)&wide_1;
                                    leave_mod_context((int *)&wide_1);
                                }
                            }
                            vise_byte_3a6301 = value_54 & 1;
                            update_entity_value_overrides();
                            update_timecycle_overrides(amount_1);
                            value_14 = value_48;
                        }
                        forward_to_query = forward_to_query_2a930();
                        value_34 = forward_to_query & ~vise_int_3a6328;
                        if (vise_long_3a6330 != vise_long_3a6320)
                            value_34 = 0;
                        vise_int_3a6328 = forward_to_query;
                        vise_long_3a6330 = vise_long_3a6320;
                        if (vise_long_3a6320) {
                            text_6 = (uint8 *)(&loc_F05D + 3);
                            ignore_value_hook(61536);
                            value_50 = 0x2000000040LL;
                            value_35 = vise_long_3a6320;
                            for (m = 0; m != 8; m += 4) {
                                if (value_35) {
                                    value_36 = *(uint32 *)((char *)&value_50 + m);
                                    if ((value_34 & value_36) != 0) {
                                        LOW32(wide_1) = 32;
                                        DWORD1(wide_1) = value_36 == 64;
                                        *((uint64 *)&wide_1 + 1) = (uint32)(32 * DWORD1(wide_1)) + 103907696LL;
                                        ++vise_int_3a22b0;
                                        wide_2 = 0;
                                        current_caller_mod_5 = find_current_caller_mod();
                                        enter_mod_context(&value_49, current_caller_mod_5, 4);
                                        value_37 = *(uint32(**)(int *, uint64, uint64, uint64, int128 *))(value_35 + 176);
                                        if (value_37)
                                            value_38 =
                                                value_37(&value_49, (uint64)AT(uint32, value_35, 4) << 32,
                                                         ((uint64)AT(uint32, value_35, 4) << 32) |
                                                             (-373475417 * (uint32)((uint64)(value_35 - (uint64)data_393cb0) >> 3) + 1),
                                                         AT(uint64, value_35, 24), &wide_1) != 0;
                                        else
                                            value_38 = 0;
                                        if (!value_38 && value_36 == 32 && vise_long_3a6320 == value_35)
                                            vise_long_3a6320 = 0;
                                        text_6 = (char *)&value_49;
                                        leave_mod_context(&value_49);
                                        --vise_int_3a22b0;
                                        value_35 = vise_long_3a6320;
                                    }
                                }
                            }
                            value_14 = value_48;
                        }
                        ++vise_int_3a22b0;
                        for (n = 24; n != 58904; n += 184) {
                            if (data_393cb0[n - 24] == 5 && *(uint8 *)(*(uint64 *)&data_393cb0[n - 16] + 256LL) == 1) {
                                current_caller_mod_6 = find_current_caller_mod();
                                current_caller_mod_7 = current_caller_mod_6;
                                enter_mod_context(&wide_1, current_caller_mod_6, 6);
                                value_39 = *(void (**)(int128 *, int64, void *, int64))&data_393cb0[n - 8];
                                value_40 = *(uint64 *)&data_393cb0[n];
                                reset_vise_draw_context_2 = reset_vise_draw_context();
                                value_39(&wide_1, current_caller_mod_7, reset_vise_draw_context_2, value_40);
                                text_6 = (char *)&wide_1;
                                leave_mod_context((int *)&wide_1);
                            }
                        }
                        reset_vise_draw_context_3 = (float *)reset_vise_draw_context();
                        value_42 = value_53 && value_52(text_6, reset_vise_draw_context_3, value_41, 1) != 0;
                        *(uint64 *)&amount_1 = *((uint32 *)reset_vise_draw_context_3 + 4);
                        vise_script_windows =
                            update_vise_script_windows((char *)value_42, *(float *)&amount_1, reset_vise_draw_context_3[5]);
                        vise_byte_3a6302 = vise_script_windows;
                        for (ii = 24; ii != 58904; ii += 184) {
                            if (vise_script_windows) {
                                if (data_393cb0[ii - 24] == 2 && *(uint8 *)(*(uint64 *)&data_393cb0[ii - 16] + 256LL) == 1) {
                                    current_caller_mod_8 = find_current_caller_mod();
                                    current_caller_mod_9 = current_caller_mod_8;
                                    enter_mod_context(&wide_1, current_caller_mod_8, 6);
                                    (*(void (**)(int128 *, int64, int64, uint64))&data_393cb0[ii - 8])(
                                        &wide_1, current_caller_mod_9, value_43, *(uint64 *)&data_393cb0[ii]);
                                    leave_mod_context((int *)&wide_1);
                                    vise_script_windows = vise_byte_3a6302;
                                }
                            } else {
                                vise_script_windows = 0;
                            }
                        }
                        if (value_14) {
                            current_caller_mod_10 = find_current_caller_mod();
                            current_caller_mod_11 = current_caller_mod_10;
                            enter_mod_context(&wide_1, current_caller_mod_10, 6);
                            value_14(&wide_1, current_caller_mod_11, value_44, (uint8)vise_byte_3a6302);
                        } else {
                            if (LOW32(long_203d40[0])) {
                                value_45 = long_203d68;
                                thread_block_pointer = get_thread_block_pointer();
                                value_46 = 0;
                                if (value_45 == thread_block_pointer)
                                    value_46 = long_203d40[0];
                            } else {
                                value_46 = 0;
                            }
                            LOW32(wide_1) = value_46;
                        }
                        leave_mod_context((int *)&wide_1);
                        --vise_int_3a22b0;
                        text_6 = 0;
                        give_mods_frame_turn(0);
                        ++vise_long_393ca0;
                    }
                }
            LABEL_43:
                value_14 = 0;
                goto LABEL_44;
            }
        }
    }
    return write_log_line_cc1cc(aViseDoesNotSta_0, arg_2, amount_1);
}

// Returns one.
int64 return_one_vise_stub(void) {
    return 1;
}

// Does nothing.
void do_nothing_vise_stub(void) {
    ;
}

extern _UNKNOWN inside_91300;

// Fills the status only when a pointer is given. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
int64 get_vise_status_if_set(int64 arg_1) {
    int64 value_1, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!arg_1)
        continue_at(inside_91300);
    fill_vise_status((uint32 *)arg_1, value_1);
    return result;
}

// Fills a structure with VISE version and plugin counts.
void fill_vise_status(uint32 *pointer_1, int64 arg_1) {
    int64 value_1, value_2, value_4, game_image_base, value_6;
    int64 value_3;
    int value_5, value_7, value_8;

    if (*pointer_1 >= 0x18) {
        HIGH32(value_4) = 0;
        value_5 = 0;
        game_image_base = get_game_image_base();
        value_6 = vise_long_393ca0;
        value_7 = vise_int_393ca8;
        value_8 = 0;
        if (vise_int_392c14 > 0) {
            value_1 = 264LL * (uint32)vise_int_392c14;
            value_2 = 0;
            do {
                value_3 = *((uint8 *)&vise_data_392c20 + value_2 + 256) == 2;
                ++*((uint32 *)&value_4 + value_3 + 1);
                value_2 += 264;
            } while (value_1 != value_2);
        }
        memcpy_import();
    }
}

// Probably: stores a boolean that later reports a menu as open.
void set_vise_menu_open_flag(int arg_1) {
    vise_byte_393cac = arg_1 != 0;
}

// Returns zero.
int64 return_zero_vise_first(void) {
    return 0;
}

// Returns zero.
int64 return_zero_vise_second(void) {
    return 0;
}

// Returns zero.
int64 return_zero_vise_third(void) {
    return 0;
}

// Returns zero.
int64 return_zero_vise_fourth(void) {
    return 0;
}

// Returns zero.
int64 return_zero_vise_fifth(void) {
    return 0;
}

// Forwards to the size writing helper.
int64 write_vise_table_size(int64 arg_1, uint32 arg_2) {
    get_vise_api_table();
    get_vise_api_table();
    return write_capped_size(arg_1, arg_2);
}

// Forwards to the size writing helper.
int64 write_vise_draw_size(int64 arg_1, uint32 arg_2) {
    get_vise_draw_table();
    return write_capped_size(arg_1, arg_2);
}

// Calls every registered callback of one kind.
int64 PC_CALL run_vise_draw_callbacks(int64 arg_1) {
    int64 result, i, current_caller_mod_2;
    uint32 value_1, current_caller_mod, value_3;
    int value_2, value_4, value_5, value_6;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;

    ++vise_int_3a22b0;
    result = 4 * (uint32)(value_4 != 0);
    value_3 = arg_1;
    value_1 = result + 8 * (value_6 == 0 && value_5 != 0);
    for (i = 24; i != 58904; i += 184) {
        if (data_393cb0[i - 24] == 6) {
            result = *(uint64 *)&data_393cb0[i - 16];
            if (AT(uint8, result, 256) == 1) {
                current_caller_mod = find_current_caller_mod();
                current_caller_mod_2 = current_caller_mod;
                enter_mod_context(&value_2, current_caller_mod, 4);
                (*(void (**)(int *, int64, uint64, uint64, bool, uint64))&data_393cb0[i - 8])(
                    &value_2, current_caller_mod_2, value_3, *(uint64 *)&data_393cb0[i], value_6 == 0, value_1);
                result = leave_mod_context(&value_2);
            }
        }
    }
    --vise_int_3a22b0;
    return result;
}

// Removes the menu or pause row behind a registration.
int64 release_vise_menu_entry(int64 arg_1) {
    int settings_item_kind1;
    int64 result;

    if (vise_long_3a6320 == arg_1)
        vise_long_3a6320 = 0;
    settings_item_kind1 = AT(uint32, arg_1, 168);
    if (AT(uint8, arg_1, 172))
        LOW8(result) = remove_pause_menu_row(settings_item_kind1);
    else
        result = remove_mod_settings_entry(settings_item_kind1);
    *(uint8 *)arg_1 = 0;
    return result;
}

// Probably: runs the plugin scan only if plugins exist. Careful: this C does not know where the original gets
// rdi from; the ELF uses the exact code.
int64 check_vise_plugins_present(void) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (vise_int_392c14 <= 0)
        return 0;
    else
        return find_running_vise_plugin(value_1);
}

// Probably: queries each plugin not marked failed until one answers.
int64 find_running_vise_plugin(int64 arg_1) {
    int value_1;
    int64 value_2, result;
    uint8 *pointer_1;

    pointer_1 = &vise_data_392d20;
    value_2 = 0;
    do {
        if (*pointer_1 != 2) {
            result = find_export_table_if_present(*((uint64 *)pointer_1 - 2));
            if (result)
                return result;
            value_1 = vise_int_392c14;
        }
        ++value_2;
        pointer_1 += 264;
    } while (value_2 < value_1);
    return 0;
}

// Registers a plugin callback of type 1 in a free slot.
int64 PC_CALL register_vise_frame_callback(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1;
    int value_2, value_4, value_5;
    int64 value_3;

    value_1 = 1;
    if (arg_4) {
        *(uint64 *)arg_4 = 0;
        if (arg_1) {
            if (arg_2) {
                value_1 = 7;
                if (AT(uint8, arg_1, 256) != 2) {
                    value_2 = 1;
                    value_3 = 0;
                    while (data_393cb0[value_3]) {
                        value_3 += 184;
                        ++value_2;
                        if (value_3 == 58880)
                            return 5;
                    }
                    value_5 = *(uint32 *)&data_393cb0[value_3 + 4];
                    value_1 = 0;
                    memset();
                    data_393cb0[value_3] = 1;
                    value_4 = (value_5 == -1) + value_5 + 1;
                    *(uint32 *)&data_393cb0[value_3 + 4] = value_4;
                    *(uint64 *)&data_393cb0[value_3 + 8] = arg_1;
                    *(uint64 *)&data_393cb0[value_3 + 16] = arg_2;
                    *(uint64 *)&data_393cb0[value_3 + 24] = arg_3;
                    *(uint32 *)arg_4 = value_2;
                    AT(uint32, arg_4, 4) = value_4;
                }
            }
        }
    }
    return value_1;
}

// Removes a type 1 callback.
int64 PC_CALL unregister_vise_frame_callback(int64 arg_1, int64 arg_2) {
    return unregister_vise_slot(arg_1, 1, arg_2);
}

// Probably: checks eleven entries and returns a bit mask.
int64 PC_CALL read_vise_key_states(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, strlen_2;
    int value_3, strncasecmp_2;
    bool value_4;

    *(uint32 *)arg_3 = 0;
    if (arg_1) {
        value_1 = AT(uint64, arg_2, 8);
        if (!*(uint64 *)arg_2) {
            if (value_1)
                return (uint32)arg_4;
            value_1 = 0;
        }
        value_2 = 0;
        value_3 = 0;
        do {
            strlen_2 = strlen();
            LOW32(arg_4) = 0;
            value_4 = 0;
            if (strlen_2 == value_1) {
                strncasecmp_2 = strncasecmp();
                LOW32(arg_4) = 0;
                value_4 = strncasecmp_2 == 0;
            }
            value_3 |= value_4;
            *(uint32 *)arg_3 = value_3;
            value_2 += 8;
        } while (value_2 != 88);
    }
    return (uint32)arg_4;
}

// Probably: registers a type 2 callback for a given value.
int64 PC_CALL register_vise_key_callback(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1;
    int value_2, value_4, value_5;
    int64 value_3, value_6;

    if (!value_6)
        return 1;
    *(uint64 *)value_6 = 0;
    if (!arg_1 || !arg_3)
        return 1;
    value_1 = 7;
    if (AT(uint8, arg_1, 256) == 2)
        return value_1;
    if (!*(uint64 *)arg_2)
        return 1;
    value_1 = 1;
    if ((uint64)(AT(uint64, arg_2, 8) - 129LL) >= 0xFFFFFFFFFFFFFF80LL) {
        value_2 = 1;
        value_3 = 0;
        value_1 = 5;
        while (data_393cb0[value_3]) {
            value_3 += 184;
            ++value_2;
            if (value_3 == 58880)
                return value_1;
        }
        value_5 = *(uint32 *)&data_393cb0[value_3 + 4];
        value_1 = 0;
        memset();
        data_393cb0[value_3] = 2;
        value_4 = (value_5 == -1) + value_5 + 1;
        *(uint32 *)&data_393cb0[value_3 + 4] = value_4;
        *(uint64 *)&data_393cb0[value_3 + 8] = arg_1;
        *(uint64 *)&data_393cb0[value_3 + 16] = arg_3;
        *(uint64 *)&data_393cb0[value_3 + 24] = arg_4;
        *(uint32 *)value_6 = value_2;
        AT(uint32, value_6, 4) = value_4;
    }
    return value_1;
}

// Removes a type 2 callback.
int64 PC_CALL unregister_vise_key_callback(int64 arg_1, int64 arg_2) {
    return unregister_vise_slot(arg_1, 2, arg_2);
}

// Invokes a game native or built-in function for a plugin.
void PC_CALL call_vise_native(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2, value_3;
    uint64 value_4;
    int value_5;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint128 *pointer_1;
    uint64 *builtin_export_list_cached;
    uint64 *builtin_export_list_cached_2;
    uint64 *builtin_export_list_cached_3;
    uint64 *builtin_export_list_cached_4;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (arg_3 && *(uint32 *)arg_3 >= 0x130u && AT(uint32, arg_3, 4) <= 0x20u && arg_2 && !AT(uint32, arg_3, 12) &&
        AT(uint8, arg_1, 256) == 1 && (vise_byte_3a6301 & 1) != 0 && !vise_int_3a22b0) {
        if (!vise_byte_3a62d0) {
            builtin_export_list_cached = (uint64 *)get_builtin_export_list_cached();
            vise_long_3a62c8 =
                (int64 (*)(uint64, uint64, uint64, uint64))find_name_in_export_table(builtin_export_list_cached, aNativeexists);
            vise_byte_3a62d0 = 1;
        }
        if (!vise_byte_3a62e0) {
            builtin_export_list_cached_2 = (uint64 *)get_builtin_export_list_cached();
            vise_long_3a62d8 =
                (int64 (*)(uint64, uint64, uint64, uint64))find_name_in_export_table(builtin_export_list_cached_2, aNativeinit);
            vise_byte_3a62e0 = 1;
        }
        if (!vise_byte_3a62f0) {
            builtin_export_list_cached_3 = (uint64 *)get_builtin_export_list_cached();
            vise_long_3a62e8 =
                (int64 (*)(uint64, uint64, uint64, uint64))find_name_in_export_table(builtin_export_list_cached_3, aNativepush64);
            vise_byte_3a62f0 = 1;
        }
        if (!vise_byte_3a6300) {
            builtin_export_list_cached_4 = (uint64 *)get_builtin_export_list_cached();
            vise_long_3a62f8 = (int64 (*)(void))find_name_in_export_table(builtin_export_list_cached_4, aNativecall);
            vise_byte_3a6300 = 1;
        }
        AT(uint128, arg_3, 288) = 0;
        AT(uint128, arg_3, 272) = 0;
        AT(uint32, arg_3, 8) = 0;
        if (!(uint8)call_vise_builtin(arg_2, arg_3, &value_5) && (uint32)vise_long_3a62c8(arg_2, arg_3, value_1, arg_2)) {
            vise_long_3a62d8(arg_2, arg_3, value_2, arg_2);
            if (AT(uint32, arg_3, 4)) {
                value_4 = 0;
                do {
                    vise_long_3a62e8(arg_2, value_4, value_3, *(uint64 *)(arg_3 + 8 * value_4 + 16));
                    ++value_4;
                } while (value_4 < AT(uint32, arg_3, 4));
            }
            pointer_1 = (uint128 *)vise_long_3a62f8();
            if (pointer_1) {
                AT(uint128, arg_3, 272) = *pointer_1;
                AT(uint32, arg_3, 8) = 4;
            }
        }
    }
}

// Checks a call structure and returns not supported.
int64 reject_vise_native_call(int64 arg_1, int64 arg_2, int arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 result;

    result = 1;
    if (arg_4 && arg_6 && *(uint32 *)arg_6 >= 0x130u && AT(uint32, arg_6, 4) <= 0x20u && arg_3 && !AT(uint32, arg_6, 12)) {
        AT(uint128, arg_6, 288) = 0;
        AT(uint128, arg_6, 272) = 0;
        AT(uint32, arg_6, 8) = 0;
        return 6;
    }
    return result;
}

// Looks up a function name in a sorted hash table.
void PC_CALL resolve_vise_native_hash(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint64 value_1, value_2, value_4;
    int64 builtin_name_checked, value_3, i, value_8;
    int value_5, value_6, value_7;

    *(uint64 *)arg_3 = 0;
    if (arg_1) {
        if (*(uint64 *)arg_2) {
            value_1 = AT(uint64, arg_2, 8);
            if (value_1) {
                builtin_name_checked = resolve_builtin_name_checked(*(uint64 *)arg_2, value_1);
                *(uint64 *)arg_3 = builtin_name_checked;
                if (!builtin_name_checked) {
                    value_2 = 0xCBF29CE484222325LL;
                    value_3 = AT(uint64, arg_2, 8);
                    if (value_3) {
                        for (i = 0; i != value_3; ++i) {
                            value_4 = 0x100000001B3LL * (value_2 ^ *(uint8 *)(*(uint64 *)arg_2 + i));
                            value_2 = value_4;
                        }
                    } else {
                        value_4 = 0xCBF29CE484222325LL;
                    }
                    value_5 = 0;
                    value_6 = 6828;
                    do {
                        value_7 = (value_6 + value_5) / 2;
                        if (vise_data_1a08a0[2 * value_7] < value_4)
                            value_5 = value_7 + 1;
                        else
                            value_6 = (value_6 + value_5) / 2;
                    } while (value_5 < value_6);
                    if (value_5 != 6828) {
                        value_8 = 2LL * value_5;
                        if (vise_data_1a08a0[value_8] == value_4)
                            *(uint64 *)arg_3 = vise_data_1a08a0[value_8 + 1];
                    }
                }
            }
        }
    }
}

// Returns whether a menu or overlay is open.
void PC_CALL get_vise_input_blocked(int64 arg_1, int64 arg_2) {
    char call_extra_callback_2;
    int value_1;

    *(uint32 *)arg_2 = 0;
    if (arg_1) {
        call_extra_callback_2 = call_extra_callback();
        value_1 = (uint8)vise_byte_3a6302;
        if (vise_byte_393cac)
            value_1 = 1;
        if (call_extra_callback_2)
            value_1 = 1;
        *(uint32 *)arg_2 = value_1;
    }
}

extern _UNKNOWN arg_3;

// Fills game version information with 1.0.2.1.
void PC_CALL get_vise_game_version(int64 arg_1, int64 arg_2) {
    if (arg_2) {
        if (*(uint32 *)arg_2 >= 0x28u) {
            AT(uint32, arg_2, 4) = 1794606036;
            AT(uint64, arg_2, 8) = get_game_image_base();
            AT(uint64, arg_2, 16) = get_game_image_size();
            AT(uint64, arg_2, 24) = arg_3;
            AT(uint64, arg_2, 32) = 7;
        }
    }
}

// Registers a type 3 event callback under a name.
int64 PC_CALL register_vise_named_callback(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1;
    uint64 value_2;
    int64 value_3, snprintf_2, value_4, value_5, value_7, value_9, value_11, value_12;
    int value_6, value_8, value_10;
    uint8 *pointer_1;
    uint8 *pointer_2;

    if (!value_12)
        return 1;
    *(uint64 *)value_12 = 0;
    if (!arg_1 || !arg_3)
        return 1;
    value_1 = 7;
    if (AT(uint8, arg_1, 256) == 2)
        return value_1;
    if (!*(uint64 *)arg_2)
        return 1;
    value_2 = AT(uint64, arg_2, 8);
    if (!value_2 || value_2 > 0x80)
        return 1;
    value_3 = arg_2;
    snprintf_2 = snprintf();
    value_4 = arg_4;
    value_1 = 1;
    if (!snprintf_2) {
        value_5 = value_3;
        value_6 = 1;
        value_7 = 0;
        value_1 = 5;
        while (data_393cb0[value_7]) {
            value_7 += 184;
            ++value_6;
            if (value_7 == 58880)
                return value_1;
        }
        pointer_1 = &data_393cb0[value_7];
        pointer_2 = &data_393cb0[value_7 + 37];
        value_10 = *(uint32 *)&data_393cb0[value_7 + 4];
        value_1 = 0;
        value_9 = value_5;
        value_11 = value_4;
        memset();
        *(pointer_2 - 37) = 3;
        value_8 = (value_10 == -1) + value_10 + 1;
        *(uint32 *)(pointer_2 - 33) = value_8;
        *(uint64 *)(pointer_2 - 29) = arg_1;
        *(uint64 *)(pointer_2 - 21) = arg_3;
        *(uint64 *)(pointer_2 - 13) = value_11;
        *(uint32 *)value_12 = value_6;
        AT(uint32, value_12, 4) = value_8;
        memcpy_import();
        pointer_1[AT(uint64, value_9, 8) + 37] = 0;
    }
    return value_1;
}

// Removes a type 3 callback.
int64 PC_CALL unregister_vise_named_callback(int64 arg_1, int64 arg_2) {
    return unregister_vise_slot(arg_1, 3, arg_2);
}

// Checks an event name and dispatches or queues it.
int64 PC_CALL send_vise_event(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_2;
    int64 value_3, value_4, value_5, snprintf_2, value_7, malloc_3, value_8, value_9, value_11;
    uint64 value_6, value_10;
    uint64 *malloc_2;

    value_1 = 1;
    if (!arg_1)
        return value_1;
    value_2 = arg_4;
    value_3 = arg_1;
    value_4 = *(uint64 *)arg_2;
    value_10 = AT(uint64, arg_2, 8);
    if (!(uint8)is_valid_vise_event_name(*(uint8 **)arg_2, value_10, 0))
        return value_1;
    value_5 = *(uint64 *)arg_3;
    value_6 = AT(uint64, arg_3, 8);
    if (*(uint64 *)arg_3) {
        if (value_2 > 3 || value_6 > 0x8000)
            return value_1;
        if (value_6) {
            value_11 = *(uint64 *)arg_3;
            value_9 = AT(uint64, arg_3, 8);
            snprintf_2 = snprintf();
            value_7 = value_9;
            value_5 = value_11;
            if (snprintf_2)
                return value_1;
            goto LABEL_12;
        }
    } else if (value_6 || value_2 >= 4) {
        return value_1;
    }
    value_7 = 0;
LABEL_12:
    if (value_2 < 2)
        value_3 = 0;
    if (vise_byte_3a6301 == 1 && !(vise_int_3a22b0 | value_2 & 1)) {
        dispatch_vise_event(value_4, value_10, value_5, value_7, value_3);
        return 0;
    }
    value_1 = 5;
    if (vise_int_3a6304 <= 255) {
        malloc_2 = (uint64 *)malloc(value_10 + value_7 + 40);
        if (malloc_2) {
            malloc_3 = (int64)malloc_2;
            *malloc_2 = 0;
            malloc_2[1] = value_3;
            malloc_2[2] = AT(uint64, arg_2, 8);
            value_8 = AT(uint64, arg_3, 8);
            malloc_2[3] = value_8;
            memcpy_import();
            if (value_8)
                memcpy_import();
            *(uint64 *)vise_pointer_1ed228 = malloc_3;
            vise_pointer_1ed228 = malloc_3;
            ++vise_int_3a6304;
            return 0;
        }
    }
    return value_1;
}

// Registers a plugin script of type 4 with its own thread.
int64 PC_CALL register_vise_script(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1;
    int value_2, value_4;
    int64 value_3;

    value_1 = 1;
    if (arg_4) {
        *(uint64 *)arg_4 = 0;
        if (arg_1) {
            if (arg_2) {
                value_1 = 7;
                if (AT(uint8, arg_1, 256) != 2) {
                    value_2 = 1;
                    value_3 = 0;
                    while (data_393cb0[value_3]) {
                        value_3 += 184;
                        ++value_2;
                        if (value_3 == 58880)
                            return 5;
                    }
                    value_4 = *(uint32 *)&data_393cb0[value_3 + 4];
                    value_1 = 0;
                    memset();
                    data_393cb0[value_3] = 4;
                    *(uint32 *)&data_393cb0[value_3 + 4] = (value_4 == -1) + value_4 + 1;
                    *(uint64 *)&data_393cb0[value_3 + 8] = arg_1;
                    *(uint64 *)&data_393cb0[value_3 + 16] = arg_2;
                    *(uint64 *)&data_393cb0[value_3 + 24] = arg_3;
                    *(uint32 *)arg_4 = value_2;
                    AT(uint32, arg_4, 4) = (value_4 == -1) + value_4 + 1;
                    if ((uint8)forward_two_argument_call(run_vise_script_thread, 0))
                        return value_1;
                    unregister_vise_slot(arg_1, 4, *(uint64 *)arg_4);
                    *(uint64 *)arg_4 = 0;
                    return 5;
                }
            }
        }
    }
    return value_1;
}

// Removes a type 4 script registration.
int64 PC_CALL unregister_vise_script(int64 arg_1, int64 arg_2) {
    return unregister_vise_slot(arg_1, 4, arg_2);
}

// Suspends the current plugin script for some milliseconds.
int64 PC_CALL wait_vise_script(int64 arg_1, double amount_1) {
    int64 result, value_2;
    char value_1;
    uint32 *pointer_1;

    result = 1;
    if (*(double *)&vise_long_16d090 >= amount_1 && arg_1 && amount_1 >= 0.0) {
        pointer_1 = (uint32 *)vise_long_3a6310;
        if (vise_long_3a6310) {
            value_1 = vise_byte_3a6301;
            vise_long_3a6310 = 0;
            vise_byte_3a6301 = 0;
            give_mods_frame_turn((int)(amount_1 + *(double *)&vise_long_16d2c0));
            while (1) {
                value_2 = 184LL * *pointer_1;
                if (*(uint32 *)&data_393cb0[value_2 + 4] == pointer_1[1] && data_393cb0[value_2] == 4)
                    break;
                give_mods_frame_turn(0x7FFFFFFFu);
            }
            vise_long_3a6310 = (int64)pointer_1;
            vise_byte_3a6301 = value_1 & 1;
            return 0;
        } else {
            return 7;
        }
    }
    return result;
}

// Probably: registers a plugin callback of type 5.
int64 PC_CALL register_vise_type5_callback(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1;
    int value_2, value_4, value_5;
    int64 value_3;

    value_1 = 1;
    if (arg_4) {
        *(uint64 *)arg_4 = 0;
        if (arg_1) {
            if (arg_2) {
                value_1 = 7;
                if (AT(uint8, arg_1, 256) != 2) {
                    value_2 = 1;
                    value_3 = 0;
                    while (data_393cb0[value_3]) {
                        value_3 += 184;
                        ++value_2;
                        if (value_3 == 58880)
                            return 5;
                    }
                    value_5 = *(uint32 *)&data_393cb0[value_3 + 4];
                    value_1 = 0;
                    memset();
                    data_393cb0[value_3] = 5;
                    value_4 = (value_5 == -1) + value_5 + 1;
                    *(uint32 *)&data_393cb0[value_3 + 4] = value_4;
                    *(uint64 *)&data_393cb0[value_3 + 8] = arg_1;
                    *(uint64 *)&data_393cb0[value_3 + 16] = arg_2;
                    *(uint64 *)&data_393cb0[value_3 + 24] = arg_3;
                    *(uint32 *)arg_4 = value_2;
                    AT(uint32, arg_4, 4) = value_4;
                }
            }
        }
    }
    return value_1;
}

// Removes a type 5 callback.
int64 PC_CALL unregister_vise_type5_callback(int64 arg_1, int64 arg_2) {
    return unregister_vise_slot(arg_1, 5, arg_2);
}

// Probably: registers a plugin callback of type 6.
int64 PC_CALL register_vise_type6_callback(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1;
    int value_2, value_4, value_5;
    int64 value_3;

    value_1 = 1;
    if (arg_4) {
        *(uint64 *)arg_4 = 0;
        if (arg_1) {
            if (arg_2) {
                value_1 = 7;
                if (AT(uint8, arg_1, 256) != 2) {
                    value_2 = 1;
                    value_3 = 0;
                    while (data_393cb0[value_3]) {
                        value_3 += 184;
                        ++value_2;
                        if (value_3 == 58880)
                            return 5;
                    }
                    value_5 = *(uint32 *)&data_393cb0[value_3 + 4];
                    value_1 = 0;
                    memset();
                    data_393cb0[value_3] = 6;
                    value_4 = (value_5 == -1) + value_5 + 1;
                    *(uint32 *)&data_393cb0[value_3 + 4] = value_4;
                    *(uint64 *)&data_393cb0[value_3 + 8] = arg_1;
                    *(uint64 *)&data_393cb0[value_3 + 16] = arg_2;
                    *(uint64 *)&data_393cb0[value_3 + 24] = arg_3;
                    *(uint32 *)arg_4 = value_2;
                    AT(uint32, arg_4, 4) = value_4;
                }
            }
        }
    }
    return value_1;
}

// Removes a type 6 callback.
int64 PC_CALL unregister_vise_type6_callback(int64 arg_1, int64 arg_2) {
    return unregister_vise_slot(arg_1, 6, arg_2);
}

// Registers a type 8 entry and adds it to a menu.
int64 PC_CALL register_vise_menu_item(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, value_2, value_7;
    int64 value_3, value_4, value_5, value_8, value_10, value_12, value_13, value_14, value_15;
    uint8 value_6;
    int value_9, value_11, add_pause_menu_row_2, add_vise_menu_entry_2, value_16;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 buffer_1[264];
    uint8 *pointer_3;

    value_1 = 1;
    if (arg_3) {
        *(uint64 *)arg_3 = 0;
        if (arg_1) {
            if (arg_2) {
                value_2 = *(uint32 *)arg_2;
                if (*(uint32 *)arg_2 >= 0x30u && AT(uint32, arg_2, 4) <= 1u) {
                    if (AT(uint64, arg_2, 24)) {
                        value_3 = AT(uint64, arg_2, 8);
                        if (value_3) {
                            value_4 = AT(uint64, arg_2, 16);
                            if ((uint64)(value_4 - 256) >= 0xFFFFFFFFFFFFFF01LL) {
                                value_5 = 0;
                                while (1) {
                                    value_6 = AT(uint8, value_3, value_5);
                                    if (value_6 < 0x20u || value_6 == 127)
                                        break;
                                    if (value_4 == ++value_5) {
                                        if (value_2 < 0x40 || (value_7 = AT(uint32, arg_2, 48), value_7 <= 3) &&
                                                                  (value_1 = 3, value_7 != 1) && value_7 != 3 &&
                                                                  (value_7 != 2 || (value_1 = 1, AT(uint32, arg_2, 52) <= 6u))) {
                                            value_1 = 7;
                                            if (AT(uint8, arg_1, 256) != 2) {
                                                value_13 = AT(uint64, arg_2, 24);
                                                memcpy_import();
                                                buffer_1[value_4] = 0;
                                                value_8 = AT(uint64, arg_2, 40);
                                                value_9 = 1;
                                                value_10 = 0;
                                                while (data_393cb0[value_10]) {
                                                    value_10 += 184;
                                                    ++value_9;
                                                    if (value_10 == 58880)
                                                        return 5;
                                                }
                                                pointer_3 = &data_393cb0[value_10 + 37];
                                                value_14 = *(uint32 *)&data_393cb0[value_10 + 4];
                                                value_16 = value_14 + 1;
                                                value_15 = value_8;
                                                memset();
                                                pointer_1 = pointer_3;
                                                *(pointer_3 - 37) = 8;
                                                value_11 = (value_16 == 0) + (uint32)value_14 + 1;
                                                *(uint32 *)(pointer_1 - 33) = value_11;
                                                *(uint64 *)(pointer_1 - 29) = arg_1;
                                                *(uint64 *)(pointer_1 - 21) = value_13;
                                                *(uint64 *)(pointer_1 - 13) = value_15;
                                                pointer_2 = pointer_1;
                                                *(uint32 *)arg_3 = value_9;
                                                AT(uint32, arg_3, 4) = value_11;
                                                measure_text_length_import();
                                                AT(uint64, pointer_2, 139) = AT(uint64, arg_2, 32);
                                                if ((AT(uint8, arg_2, 4) & 1) != 0) {
                                                    add_pause_menu_row_2 = add_pause_menu_row(buffer_1, 0, call_vise_menu_callback, 0);
                                                    *(uint32 *)&data_393cb0[value_10 + 168] = add_pause_menu_row_2;
                                                    LOW8(value_12) = add_pause_menu_row_2 != 0;
                                                } else {
                                                    add_pause_menu_row_2 = *(uint32 *)&data_393cb0[value_10 + 168];
                                                    value_12 = 0;
                                                }
                                                data_393cb0[value_10 + 172] = value_12;
                                                value_1 = 0;
                                                if (!add_pause_menu_row_2) {
                                                    value_1 = 0;
                                                    add_vise_menu_entry_2 = add_vise_menu_entry(buffer_1, 0, data_393cb0, value_12);
                                                    *(uint32 *)&data_393cb0[value_10 + 168] = add_vise_menu_entry_2;
                                                    if (!add_vise_menu_entry_2) {
                                                        data_393cb0[value_10] = 0;
                                                        *(uint64 *)arg_3 = 0;
                                                        return 5;
                                                    }
                                                }
                                            }
                                        }
                                        return value_1;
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

// Removes a type 8 menu entry.
int64 PC_CALL unregister_vise_menu_item(int64 arg_1, int64 arg_2) {
    int64 value_1, result;

    value_1 = 184LL * (uint32)(arg_2 - 1);
    if (data_393cb0[value_1] == 8 && *(uint32 *)&data_393cb0[value_1 + 4] == HIGH32(arg_2) &&
        *(uint64 *)&data_393cb0[value_1 + 8] == arg_1) {
        release_vise_menu_entry((int64)&data_393cb0[value_1]);
        return 0;
    }
    return result;
}

// Takes or gives up the single focus for a type 8 entry.
int64 set_vise_window_focus(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int arg_5) {
    int64 result, value_1;
    uint8 *pointer_1;

    if (!arg_4)
        return 1;
    result = 6;
    if ((uint32)(arg_3 - 321) >= 0xFFFFFEC0) {
        value_1 = 184LL * (uint32)(arg_3 - 1);
        if (data_393cb0[value_1] == 8 && *(uint32 *)&data_393cb0[value_1 + 4] == HIGH32(arg_3) &&
            *(uint64 *)&data_393cb0[value_1 + 8] == arg_4) {
            pointer_1 = &data_393cb0[value_1];
            if (!arg_5 || !vise_long_3a6320 || (result = 4, (uint8 *)vise_long_3a6320 == pointer_1)) {
                if (arg_5 || (result = 0, (uint8 *)vise_long_3a6320 == pointer_1)) {
                    result = 0;
                    if (!arg_5)
                        pointer_1 = 0;
                    vise_long_3a6320 = (int64)pointer_1;
                }
            }
        }
    }
    return result;
}

// Probably: releases the focus of a plugin's entry.
int64 PC_CALL release_vise_window_focus(int64 arg_1, int64 arg_2) {
    int value_1;
    uint32 set_vise_window_focus_2;
    int64 value_2;
    char *text_1;

    value_1 = arg_2;
    set_vise_window_focus_2 = set_vise_window_focus(arg_2, arg_1, arg_2, arg_1, 0);
    if (!set_vise_window_focus_2) {
        value_2 = (uint32)(value_1 - 1);
        text_1 = 0;
        if (*((uint64 *)&data_393cb0 + 23 * value_2 + 1) == arg_1)
            text_1 = (char *)&data_393cb0 + 184 * value_2;
        if (!text_1[172])
            select_mod_settings_page(vise_int_3a6318);
    }
    return set_vise_window_focus_2;
}

// Clears a registration that matches type, id and owner.
int64 unregister_vise_slot(int64 arg_1, char arg_2, int64 arg_3) {
    int64 result, value_1;

    if (!arg_1)
        return 1;
    result = 6;
    if ((uint32)(arg_3 - 321) >= 0xFFFFFEC0) {
        value_1 = 184LL * (uint32)(arg_3 - 1);
        if (data_393cb0[value_1] == arg_2 && *(uint32 *)&data_393cb0[value_1 + 4] == HIGH32(arg_3) &&
            *(uint64 *)&data_393cb0[value_1 + 8] == arg_1) {
            data_393cb0[value_1] = 0;
            return 0;
        }
    }
    return result;
}

// Checks an event name's length and the wildcard case.
int64 is_valid_vise_event_name(uint8 *pointer_1, uint64 arg_1, char arg_2) {
    uint32 value_1;

    value_1 = 0;
    if (pointer_1) {
        if (arg_1) {
            if (arg_1 <= 0x80) {
                value_1 = 0;
                if (!snprintf()) {
                    LOW8(value_1) = 1;
                    if (!arg_2 && arg_1 == 1)
                        LOW8(value_1) = *pointer_1 != 42;
                }
            }
        }
    }
    return value_1;
}

// Calls all callbacks subscribed to an event.
char dispatch_vise_event(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    int64 i, j, current_caller_mod_2, value_2, value_4, value_5;
    bool strncasecmp_2;
    uint32 current_caller_mod;
    char result, value_6;
    int value_3;
    uint8 *pointer_1;
    uint64 *pointer_2;
    void (*value_1)(int *, int64, uint64 *, int64, uint64 *);
    uint32 buffer_1[402];
    uint64 buffer_2[2];
    uint64 buffer_3[2];

    value_4 = arg_4;
    value_5 = arg_3;
    value_6 = vise_byte_3a6301;
    vise_byte_3a6301 = 1;
    pointer_1 = &vise_data_393cd5;
    for (i = 0; i != 320; ++i) {
        buffer_1[i] = *(uint32 *)(pointer_1 - 33);
        if (*(pointer_1 - 37) != 3 || *(uint64 *)(pointer_1 - 29) == arg_5)
            goto LABEL_8;
        if (*pointer_1 != 42 || pointer_1[1]) {
            if (strlen() == arg_2) {
                strncasecmp_2 = (uint32)strncasecmp() == 0;
                goto LABEL_9;
            }
        LABEL_8:
            strncasecmp_2 = 0;
            goto LABEL_9;
        }
        strncasecmp_2 = 1;
    LABEL_9:
        *((uint8 *)&buffer_1[320] + i) = strncasecmp_2;
        pointer_1 += 184;
    }
    pointer_2 = &data_393cb0;
    for (j = 0; j != 320; ++j) {
        if (*((uint8 *)&buffer_1[320] + j) && *(uint8 *)pointer_2 == 3 && *((uint32 *)pointer_2 + 1) == buffer_1[j] &&
            *(uint8 *)(pointer_2[1] + 256LL) != 2) {
            current_caller_mod = find_current_caller_mod();
            current_caller_mod_2 = current_caller_mod;
            enter_mod_context(&value_3, current_caller_mod, 5);
            value_1 = (void (*)(int *, int64, uint64 *, int64, uint64 *))pointer_2[2];
            value_2 = pointer_2[3];
            buffer_2[0] = arg_1;
            buffer_2[1] = arg_2;
            buffer_3[0] = value_5;
            buffer_3[1] = value_4;
            value_1(&value_3, current_caller_mod_2, buffer_2, value_2, buffer_3);
            leave_mod_context(&value_3);
        }
        pointer_2 += 23;
    }
    result = value_6 & 1;
    vise_byte_3a6301 = value_6 & 1;
    return result;
}

// Script thread body that repeatedly calls one registered plugin script.
int64 run_vise_script_thread(void) {
    int64 result, value_1, main_thread_block, current_caller_mod_2, value_4;
    int value_2, value_5, value_6, value_7;
    char value_3;
    uint32 current_caller_mod;

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    LOW32(result) = 0;
    value_1 = 0;
    while (data_393cb0[value_1] != 4 || data_393cb0[value_1 + 36]) {
        value_1 += 184;
        result = (uint32)(result + 1);
        if (value_1 == 58880)
            return result;
    }
    data_393cb0[value_1 + 36] = 1;
    value_6 = result;
    value_2 = *(uint32 *)&data_393cb0[value_1 + 4];
    value_7 = value_2;
    main_thread_block = get_main_thread_block();
    result = switch_thread_block_start(main_thread_block);
    if ((uint8)result) {
        while (data_393cb0[value_1] == 4 && *(uint32 *)&data_393cb0[value_1 + 4] == value_2) {
            if (*(uint8 *)(*(uint64 *)&data_393cb0[value_1 + 8] + 256LL)) {
                vise_long_3a6310 = (int64)&value_6;
                value_3 = vise_byte_3a6301;
                vise_byte_3a6301 = 1;
                current_caller_mod = find_current_caller_mod();
                current_caller_mod_2 = current_caller_mod;
                enter_mod_context(&value_5, current_caller_mod, 1);
                (*(void (**)(int *, int64, int64, uint64))&data_393cb0[value_1 + 16])(&value_5, current_caller_mod_2, value_4,
                                                                                      *(uint64 *)&data_393cb0[value_1 + 24]);
                result = leave_mod_context(&value_5);
                vise_byte_3a6301 = value_3;
                vise_long_3a6310 = 0;
                if (data_393cb0[value_1] == 4) {
                    result = *(uint32 *)&data_393cb0[value_1 + 4];
                    if ((uint32)result == value_7)
                        data_393cb0[value_1] = 0;
                }
                return result;
            }
            result = give_mods_frame_turn(0);
        }
    }
    return result;
}

// Puts a plugin entry in the pause menu or the VISE Plugins menu.
int64 add_vise_menu_entry(int64 arg_1, int arg_2, int64 arg_3, int64 arg_4) {
    int value_1;
    uint32 settings_item_kind1;
    int64 value_2, value_3;
    uint8 buffer_1[48];
    int64 (*current_handle_vise_menu_select)(int64);

    if (arg_2)
        return add_pause_menu_row(arg_1, 0, call_vise_menu_callback, 0);
    value_1 = vise_int_3a6318;
    if (!vise_int_3a6318) {
        value_1 = 0;
        settings_item_kind1 = add_mod_settings_item_kind1(0, aVisePlugins);
        vise_int_3a6318 = settings_item_kind1;
        if (settings_item_kind1) {
            add_mod_settings_item_kind2(settings_item_kind1, aChooseAPlugIn);
            value_1 = vise_int_3a6318;
        }
    }
    ((int64 (*)())memset)(buffer_1, 0, sizeof(buffer_1));
    value_2 = 0;
    value_3 = 0;
    buffer_1[0] = 4;
    current_handle_vise_menu_select = handle_vise_menu_select;
    return add_mod_settings_value_item(value_1 + 1, arg_1, 0, buffer_1);
}

// Finds a menu entry's registration and calls its callback.
int64 call_vise_menu_callback(int arg_1, int64 arg_2) {
    uint32 value_1, current_caller_mod;
    int64 value_2, main_thread_block, current_caller_mod_2, savedregs;
    char *text_1;
    int buffer_1[7];

    text_1 = 0;
    value_2 = 0;
    while (*((uint8 *)&data_393cb0 + value_2) != 8 || *(uint32 *)((char *)&data_393cb0 + value_2 + 168) != arg_1 ||
           !*((uint8 *)&data_393cb0 + value_2 + 172)) {
        value_2 += 184;
        if (value_2 == 58880)
            goto LABEL_8;
    }
    text_1 = (char *)&data_393cb0 + value_2;
LABEL_8:
    savedregs = (int64)&savedregs;
    LOW8(value_1) = 1;
    if (text_1) {
        main_thread_block = get_main_thread_block();
        if ((uint8)switch_thread_block_start(main_thread_block)) {
            ++vise_int_3a22b0;
            current_caller_mod = find_current_caller_mod();
            current_caller_mod_2 = current_caller_mod;
            enter_mod_context(buffer_1, current_caller_mod, 4);
            LOW8(value_1) =
                (*((uint32(**)(int *, int64, uint64, uint64))text_1 + 2))(
                    buffer_1, current_caller_mod_2,
                    ((uint64) * ((uint32 *)text_1 + 1) << 32) | (-373475417 * (uint32)((uint64)(text_1 - (char *)&data_393cb0) >> 3) + 1),
                    *((uint64 *)text_1 + 3)) != 0;
            leave_mod_context(buffer_1);
            --vise_int_3a22b0;
        }
    }
    return value_1;
}

// Finds the entry of a selected item and runs it.
int64 handle_vise_menu_select(int64 arg_1) {
    int64 value_1, value_2, result;

    value_1 = 172;
    value_2 = 0;
    while (data_393cb0[value_1 - 172] != 8 || *(uint32 *)&data_393cb0[value_1 - 4] != (uint32)arg_1 || data_393cb0[value_1]) {
        value_2 -= 184;
        value_1 += 184;
        if (value_2 == -58880) {
            close_mod_settings_page();
            return result;
        }
    }
    close_mod_settings_page();
    result = ((int64 (*)(uint8 *))inside_93e42)(&data_393cb0[-value_2]);
    if (!(uint8)result)
        return open_mod_choice_list((int64)&data_393cb0[-value_2 + 37], text_1583d9, 0);
    return result;
}

// Returns the address of the drawing function table.
void *get_vise_draw_table(void) {
    return &vise_data_1ed310;
}

// Plugin drawing function for a box from coordinates.
int64 PC_CALL draw_vise_filled_rect(double amount_1, double amount_2, double amount_3, double amount_4) {
    Vec128 vector_1, inserted, vector_2;
    int64 result;
    uint32 pack_float_color_2, value_1, value_2, value_3, value_4;
    double amount_5;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    float amount_6, amount_7;
    uint32 buffer_1[2];
    uint32 buffer_2[4];

    vector_1 = mm_and_ps(mm_insert_ps(mm_insert_ps(mm_insert_ps(*(Vec128 *)&amount_3, *(Vec128 *)&amount_2, 16), *(Vec128 *)&amount_4, 32),
                                      (Vec128)LOW32(amount_6), 48),
                         (Vec128)block_16bde0);
    result = (uint32)mm_movemask_ps(mm_or_ps(mm_cmpunord_ps(vector_1, (Vec128)block_16b970), mm_cmpeq_ps(vector_1, (Vec128)block_16b970)));
    if (!(uint32)result && AS_FLOAT(value_1 & block_16bde0) != *(float *)&int_16c7dc &&
        AS_FLOAT(value_2 & block_16bde0) != *(float *)&int_16c7dc && AS_FLOAT(block_16bde0 & value_3) != *(float *)&int_16c7dc &&
        amount_6 > 0.0 && *(float *)&amount_4 > 0.0 && AS_FLOAT(block_16bde0 & value_4) != *(float *)&int_16c7dc) {
        buffer_1[0] = LOW32(amount_2);
        buffer_1[1] = LOW32(amount_3);
        inserted = mm_insert_ps(*(Vec128 *)&amount_2, *(Vec128 *)&amount_3, 16);
        vector_2 = mm_add_ps(mm_insert_ps(*(Vec128 *)&amount_4, (Vec128)LOW32(amount_6), 16), inserted);
        mm_storel_ps(&amount_5, vector_2);
        buffer_2[0] = value_1;
        buffer_2[1] = value_2;
        buffer_2[2] = value_3;
        buffer_2[3] = value_4;
        pack_float_color_2 = pack_float_color(buffer_2, AS_DOUBLE((uint64)LOW32(amount_6)), *(double *)inserted.m128_u64, amount_3,
                                              *(double *)vector_2.m128_u64, AS_DOUBLE(value_1));
        return ((int64 (*)(uint32 *, uint64, float))inside_93f8c)(buffer_1, pack_float_color_2, amount_7);
    }
    return result;
}

// Probably: plugin drawing function for another kind of rectangle. Careful: this C does not know where the
// original gets edi from; the ELF uses the exact code.
int64 PC_CALL draw_vise_rect_outline(double amount_1, double amount_2, double amount_3, double amount_4) {
    int value_1, value_3;
    int64 result;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11;
    uint32 pack_float_color_2, value_6, value_7;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    uint64 value_2, value_4;
    float amount_5, amount_6, fminf_2, fmaxf_2, fmaxf_3;
    int32 value_5, value_8;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    fminf_2 = *(float *)&amount_4;
    vector_10 = *(Vec128 *)&amount_2;
    vector_11 = *(Vec128 *)&amount_3;
    result = ((char (*)())are_draw_values_finite)(value_1);
    if (fmaxf_2 > 0.0 && *(float *)&amount_4 > 0.0) {
        if ((uint8)result) {
            vector_1 = (Vec128)LOW32(fmaxf_3);
            vector_1.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, fmaxf_3), AS(vec_f4, *(float *)&int_16c594)));
            vector_2 = mm_cmpunord_ss((Vec128)LOW32(fminf_2), (Vec128)LOW32(fminf_2));
            vector_3 = (Vec128)LOW32(fmaxf_2);
            vector_3.m128_f32[0] = AS(float, fminf(AS(vec_f4, fmaxf_2), AS(vec_f4, fminf_2)));
            vector_4 = mm_or_ps(mm_andnot_ps(vector_2, vector_3), mm_and_ps(vector_2, (Vec128)LOW32(fmaxf_2)));
            vector_4.m128_f32[0] = vector_4.m128_f32[0] * *(float *)&int_16c700;
            vector_5 = mm_cmpunord_ss(vector_1, vector_1);
            vector_6 = mm_and_ps(vector_5, vector_4);
            vector_4.m128_f32[0] = AS(float, fminf(AS(vec_f4, vector_4.m128_f32[0]), AS(vec_f4, vector_1.m128_f32[0])));
            vector_9 = mm_or_ps(mm_andnot_ps(vector_5, vector_4), vector_6);
            value_4 = JOIN64(value_7, value_6);
            value_5 = value_8;
            pack_float_color_2 =
                pack_float_color((uint32 *)&value_4, AS_DOUBLE(value_8), *(double *)vector_6.m128_u64, *(double *)vector_9.m128_u64,
                                 AS_DOUBLE((uint64)LOW32(fmaxf_2)), *(double *)vector_1.m128_u64);
            vector_5.m128_u64[0] = vector_10.m128_u64[0];
            value_4 = JOIN64(vector_11.m128_u32[0], vector_10.m128_u32[0]);
            fminf_2 = fminf_2 + vector_10.m128_f32[0];
            amount_6 = fminf_2;
            wide_1 = LOW32(fmaxf_2);
            *(float *)&wide_1 = fmaxf_2 + vector_11.m128_f32[0];
            wide_3 = wide_1;
            wide_2 = wide_1;
            *(float *)&wide_2 = (float)(fmaxf_2 + vector_11.m128_f32[0]) - vector_9.m128_f32[0];
            wide_4 = wide_2;
            vector_7 = mm_moveldup_ps(vector_9);
            vector_8 = mm_add_ps(mm_insert_ps(vector_11, vector_10, 16), vector_7);
            vector_11 = vector_8;
            value_5 = vector_8.m128_i32[0];
            draw_clipped_rect(&value_4, pack_float_color_2, *(double *)vector_7.m128_u64, *(double *)vector_8.m128_u64,
                              *(double *)vector_10.m128_u64);
            value_2 = JOIN64(wide_4, vector_10.m128_u32[0]);
            amount_5 = fminf_2;
            value_3 = wide_3;
            draw_clipped_rect(&value_2, pack_float_color_2, *(double *)&wide_3, *(double *)vector_8.m128_u64, *(double *)vector_5.m128_u64);
            LOW32(value_4) = vector_10.m128_i32[0];
            mm_storel_ps((double *)((char *)&value_4 + 4), vector_11);
            value_5 = wide_4;
            draw_clipped_rect(&value_4, pack_float_color_2, *(double *)&wide_4, *(double *)vector_8.m128_u64, *(double *)vector_5.m128_u64);
            *(float *)&value_2 = fminf_2 - vector_9.m128_f32[0];
            HIGH32(value_2) = vector_11.m128_i32[0];
            amount_5 = fminf_2;
            value_3 = wide_4;
            return draw_clipped_rect(&value_2, pack_float_color_2, *(double *)&wide_4, AS_DOUBLE((uint64)LOW32(fminf_2)),
                                     *(double *)vector_5.m128_u64);
        }
    }
    return result;
}

// Plugin drawing function for a line. Careful: this C does not know where the original gets xmm4_8, xmm5_8 from;
// the ELF uses the exact code.
int64 PC_CALL draw_vise_line(double amount_1, double amount_2, double amount_3, double amount_4) {
    int value_1, value_2, value_3, value_4, value_5, value_6, value_15, value_16, value_17, value_22, value_23, value_24;
    Vec128 vector_1, inserted, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11,
        vector_12, vector_13;
    Vec128 vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_22, vector_24, vector_25, vector_26,
        vector_27, vector_28, vector_29;
    Vec128 vector_30, vector_31, vector_32, vector_33, vector_34;
    float amount_5, fmaxf_2, fmaxf_3, fmaxf_4;
    int64 result, value_7, value_8, value_18, value_19;
    Vec128 vector_21, vector_23;
    bool value_9, rounded_mask;
    char value_10;
    double amount_6, amount_7, amount_8, amount_9;
    uint32 value_14, value_20, value_21;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    char *text_1;
    int64 (*value_11)(double, double, double, double, double, double, double, double, double);
    int64 (*value_12)(double, double, double, double);
    int64 (*value_13)(void);

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    amount_6 = 0;
    amount_7 = 0;
    amount_8 = 0;
    vector_1 = *(Vec128 *)&amount_2;
    amount_5 = fmaxf_4;
    vector_32 = *(Vec128 *)&amount_4;
    vector_33 = *(Vec128 *)&amount_3;
    vector_34 = vector_1;
    if (!vise_byte_3af528) {
        text_1 = aDrawline;
        amount_5 = fmaxf_4;
        vise_long_3af520 = find_script_api_function(aDrawline);
        vise_byte_3af528 = 1;
    }
    *(float *)&amount_9 = amount_5;
    result = ((char (*)())are_draw_values_finite)((uint32)text_1, value_3, value_1, value_2, value_4, value_5);
    if ((uint8)result) {
        fmaxf_2 = AS(float, fmaxf(AS(vec_f4, fmaxf_4), AS(vec_f4, *(float *)&int_16c594)));
        inserted = mm_insert_ps(vector_33, vector_34, 16);
        vector_2 = (Vec128)value_20;
        vector_3 = mm_insert_ps((Vec128)value_20, vector_32, 16);
        vector_4 = mm_blendv_ps(mm_min_ps(vector_3, inserted), vector_3, mm_cmpunord_ps(inserted, inserted));
        vector_5 = (Vec128)(uint32)int_16c700;
        vector_5.m128_f32[0] = *(float *)&int_16c700 * fmaxf_2;
        vector_6 = mm_moveldup_ps(vector_5);
        vector_7 = mm_insert_ps(vector_34, vector_33, 16);
        vector_8 = mm_insert_ps(vector_32, (Vec128)value_20, 16);
        vector_9 = mm_blendv_ps(mm_max_ps(vector_8, vector_7), vector_8, mm_cmpunord_ps(vector_7, vector_7));
        vector_10 = vector_32;
        vector_11 = vector_33;
        vector_12 = vector_34;
        if (!vise_byte_3af538) {
            fmaxf_3 = fmaxf_2;
            vector_31 = vector_4;
            vector_29 = vector_9;
            vector_30 = vector_6;
            value_13 = (int64 (*)(void))find_script_api_function(aEndmask);
            vector_2 = (Vec128)value_20;
            vector_12 = vector_34;
            vector_11 = vector_33;
            vector_10 = vector_32;
            vise_long_3af530 = value_13;
            vise_byte_3af538 = 1;
        }
        vector_13 = mm_sub_ps(vector_4, vector_6);
        vector_14 = mm_add_ps(vector_9, vector_6);
        result = (uint32)int_3a63cc;
        if (int_3a63cc) {
            value_6 = 16;
            if (int_3a63cc < 16)
                value_6 = int_3a63cc;
            value_7 = 16LL * value_6;
            value_8 = *(uint64 *)((char *)&data_3a63e0 + value_7 - 16);
            vector_15 = (Vec128) * (uint64 *)((char *)&data_3a63e0 + value_7 - 8);
        } else {
            vector_15 = mm_insert_ps((Vec128)(uint32)int_1ed278, (Vec128)(uint32)int_1ed27c, 16);
            value_8 = 0;
        }
        value_18 = value_8;
        vector_16 = (Vec128)mm_insert_epi32(mm_cvtsi32_si128(HIGH32(value_8)), value_8, 1);
        mm_storel_ps((double *)&value_19, vector_15);
        vector_17 = mm_cmpunord_ps(vector_14, vector_14);
        vector_18 = mm_blendv_ps(mm_min_ps(vector_15, vector_14), vector_15, vector_17);
        vector_19 = mm_shuffle_ps(vector_18, vector_18, 225);
        vector_20 = mm_cmpnlt_ps(mm_blendv_ps(mm_max_ps(vector_16, vector_13), vector_16, mm_cmpunord_ps(vector_13, vector_13)), vector_19);
        vector_21 = (Vec128)mm_unpacklo_ps(vector_20, vector_20);
        if (!mm_movemask_pd(vector_21)) {
            vector_22 = mm_cmpnle_ps(vector_16, vector_13);
            vector_23 = (Vec128)mm_unpacklo_ps(vector_22, vector_22);
            value_9 = mm_movemask_pd(vector_23) != 0;
            if ((uint32)result &&
                (vector_24 = mm_cmpnle_ps(vector_14, vector_15), value_10 = mm_movemask_pd((Vec128)mm_unpacklo_ps(vector_24, vector_24)),
                 value_10 & 1 | ((value_10 & 2) != 0) | value_9)) {
                vector_31 = vector_2;
                fmaxf_3 = fmaxf_2;
                rounded_mask = begin_rounded_mask((char *)&value_18, *(double *)vector_17.m128_u64, *(double *)vector_15.m128_u64,
                                                  vector_23.m128d_f64[0], vector_21.m128d_f64[0]);
                value_11 = (int64 (*)(double, double, double, double, double, double, double, double, double))vise_long_3af520;
                vector_25 = vector_34;
                vector_25.m128_f32[0] = vector_34.m128_f32[0] / *(float *)&int_1ed278;
                vector_34 = vector_25;
                vector_26 = vector_33;
                vector_26.m128_f32[0] = vector_33.m128_f32[0] / *(float *)&int_1ed27c;
                vector_33 = vector_26;
                vector_27 = vector_32;
                vector_27.m128_f32[0] = vector_32.m128_f32[0] / *(float *)&int_1ed278;
                vector_32 = vector_27;
                vector_28 = vector_31;
                vector_28.m128_f32[0] = vector_31.m128_f32[0] / *(float *)&int_1ed27c;
                vector_31 = vector_28;
                fmaxf_3 = fmaxf_3 / *(float *)&int_1ed27c;
                value_14 = value_21;
                value_15 = value_22;
                value_16 = value_23;
                value_17 = value_24;
                pack_float_color(&value_14, AS_DOUBLE(value_24), AS_DOUBLE(int_1ed27c), *(double *)vector_27.m128_u64,
                                 vector_21.m128d_f64[0], amount_6);
                result = value_11(*(double *)vector_34.m128_u64, *(double *)vector_33.m128_u64, *(double *)vector_32.m128_u64,
                                  *(double *)vector_31.m128_u64, amount_7, amount_8, *(double *)vector_11.m128_u64,
                                  *(double *)vector_12.m128_u64, amount_9);
                if (rounded_mask)
                    return vise_long_3af530();
            } else {
                value_12 = (int64 (*)(double, double, double, double))vise_long_3af520;
                vector_12.m128_f32[0] = vector_12.m128_f32[0] / *(float *)&int_1ed278;
                vector_34 = vector_12;
                vector_11.m128_f32[0] = vector_11.m128_f32[0] / *(float *)&int_1ed27c;
                vector_33 = vector_11;
                vector_10.m128_f32[0] = vector_10.m128_f32[0] / *(float *)&int_1ed278;
                vector_32 = vector_10;
                vector_2.m128_f32[0] = vector_2.m128_f32[0] / *(float *)&int_1ed27c;
                vector_31 = vector_2;
                fmaxf_3 = fmaxf_2 / *(float *)&int_1ed27c;
                value_14 = value_21;
                value_15 = value_22;
                value_16 = value_23;
                value_17 = value_24;
                pack_float_color(&value_14, AS_DOUBLE(value_24), AS_DOUBLE(int_1ed27c), vector_23.m128d_f64[0], vector_21.m128d_f64[0],
                                 *(double *)vector_19.m128_u64);
                return value_12(*(double *)vector_34.m128_u64, *(double *)vector_33.m128_u64, *(double *)vector_32.m128_u64,
                                *(double *)vector_31.m128_u64);
            }
        }
    }
    return result;
}

// Plugin drawing function that draws a text. Careful: this C does not know where the original gets xmm1_8,
// xmm2_8 from; the ELF uses the exact code.
int64 PC_CALL draw_vise_text(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    double amount_1, amount_2;
    int64 value_1, value_2, value_3;
    Vec128 vector_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    float amount_3;
    uint32 value_4;
    uint32 buffer_1[4];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    value_1 = LOW32(amount_3);
    value_2 = *(uint64 *)arg_4;
    value_3 = AT(uint64, arg_4, 8);
    vector_1 = mm_cmplt_ss((Vec128)0LL, (Vec128)LOW32(amount_3));
    *(float *)&value_1 = amount_3 * *(float *)&int_16c6d0;
    return ((int64 (*)(int64, int64, uint32 *, uint64, int64, double, double, double))inside_94278)(
        value_2, value_3, buffer_1, value_4, arg_3, amount_1, amount_2,
        AS_DOUBLE(mm_andnot_ps(vector_1, (Vec128)(uint32)int_16c6d0).m128_u64[0] | value_1 & vector_1.m128_u64[0]));
}

// Measures a text at a given size for a plugin.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/vise.s.
int64 PC_CALL measure_vise_text_sized(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    Vec128 vector_1, vector_2;
    int64 value_1;

    vector_2 = mm_cmplt_ss((Vec128)0LL, vector_1);
    vector_1.m128_f32[0] = vector_1.m128_f32[0] * *(float *)&int_16c6d0;
    return measure_text_size(
        *(uint64 *)arg_2, AT(uint64, arg_2, 8), arg_4, value_1, arg_3,
        AS_DOUBLE(mm_andnot_ps(vector_2, (Vec128)(uint32)int_16c6d0).m128_u64[0] | vector_1.m128_u64[0] & vector_2.m128_u64[0]));
}
#endif

// Plugin drawing function for a text given as a string view. Careful: this C does not know where the original
// gets xmm1_8, xmm2_8 from; the ELF uses the exact code.
int64 PC_CALL draw_vise_text_string(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    double amount_1, amount_2;
    int64 value_1, value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    float amount_3;
    uint32 value_3;
    uint32 buffer_1[4];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    amount_2 = 0;
    value_1 = *(uint64 *)arg_4;
    value_2 = AT(uint64, arg_4, 8);
    return ((int64 (*)(int64, int64, uint32 *, uint64, int64, double, double, float))inside_94278)(value_1, value_2, buffer_1, value_3,
                                                                                                   arg_3, amount_1, amount_2, amount_3);
}

// Measures a text for a plugin.
int64 PC_CALL measure_vise_text(int64 arg_1, int64 arg_2, double amount_1) {
    int64 value_1, value_2;

    {
        measure_text_size(*(uint64 *)arg_2, AT(uint64, arg_2, 8), value_1, value_2, AS(vec_f4, amount_1));
        return 0;
    }
}

// Draws a round shape from 16 rectangles.
int64 PC_CALL draw_vise_circle(double amount_1, double amount_2, double amount_3, double amount_4) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, inserted, vector_11;
    int64 result;
    double amount_5, amount_6, amount_7, amount_8, amount_10, amount_11, amount_12, amount_13;
    int value_1, value_10;
    uint32 pack_float_color_2, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9;
    float amount_9, amount_14, amount_15;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;

    inserted = mm_insert_ps((Vec128)value_2, (Vec128)value_3, 16);
    vector_1 = mm_and_ps(mm_insert_ps(mm_insert_ps(mm_insert_ps(*(Vec128 *)&amount_3, *(Vec128 *)&amount_2, 16), *(Vec128 *)&amount_4, 32),
                                      (Vec128)LOW32(amount_15), 48),
                         (Vec128)block_16bde0);
    vector_2 = mm_and_ps(mm_insert_ps(mm_insert_ps(inserted, (Vec128)value_4, 32), (Vec128)value_5, 48), (Vec128)block_16bde0);
    result = (uint32)mm_movemask_epi8(
        mm_packs_epi32((Vec128)mm_or_ps(mm_cmpunord_ps(vector_1, (Vec128)block_16b970), mm_cmpeq_ps(vector_1, (Vec128)block_16b970)),
                       (Vec128)mm_or_ps(mm_cmpunord_ps(vector_2, (Vec128)block_16b970), mm_cmpeq_ps(vector_2, (Vec128)block_16b970))));
    if (!(uint32)result && AS_FLOAT(value_6 & block_16bde0) != *(float *)&int_16c7dc) {
        *(uint64 *)&amount_5 = value_7;
        if (AS_FLOAT(value_7 & block_16bde0) != *(float *)&int_16c7dc && AS_FLOAT(block_16bde0 & value_8) != *(float *)&int_16c7dc &&
            amount_15 > 0.0 && *(float *)&amount_4 > 0.0) {
            *(uint64 *)&amount_6 = (uint32)block_16bde0 & value_9;
            if (*(float *)&amount_6 != *(float *)&int_16c7dc) {
                vector_3 = mm_sub_ps(mm_insert_ps((Vec128)value_6, (Vec128)value_7, 16), inserted);
                vector_9 = vector_3;
                vector_8 = mm_insert_ps((Vec128)value_4, (Vec128)value_5, 16);
                vector_10 = mm_sub_ps(mm_insert_ps((Vec128)value_8, (Vec128)value_9, 16), vector_8);
                HIGH32(amount_7) = HIGH32(amount_3);
                *(float *)&amount_7 = *(float *)&amount_3 + amount_15;
                amount_12 = amount_7;
                HIGH32(amount_8) = HIGH32(amount_2);
                *(float *)&amount_8 = *(float *)&amount_2 + *(float *)&amount_4;
                amount_13 = amount_8;
                value_1 = 0;
                do {
                    vector_4 = AS(Vec128, 0);
                    amount_14 = (float)value_1++;
                    vector_4.m128_f32[0] = amount_14 / *(float *)&int_16c550;
                    vector_5 = mm_moveldup_ps(vector_4);
                    vector_6 = mm_add_ps(mm_mul_ps(vector_9, vector_5), inserted);
                    vector_7 = mm_add_ps(mm_mul_ps(vector_5, vector_10), vector_8);
                    vector_11 = mm_movelh_ps(vector_6, vector_7);
                    pack_float_color_2 = pack_float_color((uint32 *)&vector_11, *(double *)vector_7.m128_u64, *(double *)vector_11.m128_u64,
                                                          amount_5, amount_6, *(double *)vector_3.m128_u64);
                    HIGH32(amount_10) = 0;
                    amount_9 = amount_14 * *(float *)&int_16c8a8;
                    *(float *)&amount_10 = (float)value_1 * *(float *)&int_16c8a8;
                    if (value_10 == 1) {
                        vector_11.m128_i32[0] = LOW32(amount_2);
                        *(uint64 *)&amount_5 = LOW32(amount_15);
                        amount_11 = amount_3;
                        vector_11.m128_f32[1] = (float)(amount_9 * amount_15) + *(float *)&amount_3;
                        amount_6 = amount_13;
                        vector_11.m128_i32[2] = LOW32(amount_13);
                        *(float *)&amount_10 = (float)(*(float *)&amount_10 * amount_15) + *(float *)&amount_3;
                    } else {
                        amount_11 = amount_4;
                        amount_6 = amount_2;
                        vector_11.m128_f32[0] = (float)(amount_9 * *(float *)&amount_4) + *(float *)&amount_2;
                        amount_5 = amount_3;
                        vector_11.m128_i32[1] = LOW32(amount_3);
                        vector_11.m128_f32[2] = (float)(*(float *)&amount_10 * *(float *)&amount_4) + *(float *)&amount_2;
                        amount_10 = amount_12;
                    }
                    vector_11.m128_i32[3] = LOW32(amount_10);
                    result = draw_clipped_rect((uint64 *)&vector_11, pack_float_color_2, amount_10, amount_11, amount_5);
                } while (value_1 != 16);
            }
        }
    }
    return result;
}

// Takes one of 32 texture slots with a given size.
int64 reserve_vise_texture_slot(int64 arg_1, int64 arg_2, int arg_3, int64 arg_4, int arg_5) {
    int64 result, i, value_2;
    char value_1;

    result = 0;
    if ((uint32)(arg_3 - 4097) >= 0xFFFFF000 && (uint32)(arg_5 - 4097) >= 0xFFFFF000) {
        value_1 = vise_byte_3af539;
        for (i = 0; i != 512; i += 16) {
            if ((value_1 & 1) == 0)
                *(uint32 *)&vise_data_3af540[i + 8] = -1;
        }
        vise_byte_3af539 = 1;
        result = 1;
        value_2 = 0;
        while (vise_data_3af540[value_2 + 12]) {
            value_2 += 16;
            result = (uint32)(result + 1);
            if (value_2 == 512)
                return 0;
        }
        *(uint32 *)&vise_data_3af540[value_2] = arg_3;
        *(uint32 *)&vise_data_3af540[value_2 + 4] = arg_5;
        *(uint16 *)&vise_data_3af540[value_2 + 12] = 1;
    }
    return result;
}

// Creates a texture from pixels or updates it.
int64 PC_CALL upload_vise_texture_pixels(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int value_1, value_18, value_20, value_21;
    uint32 value_2, value_3, value_7, value_8, value_12, value_15, value_28;
    int64 value_4, value_6, value_9, value_10, value_11, value_13, value_14, value_16, value_17, value_19, value_22, value_24, value_26,
        value_27;
    char value_5;
    uint64 malloc_2, malloc_3;
    uint32 *pointer_1;
    uint8 *pointer_2;
    uint32 *pointer_3;
    int64 (*value_23)(uint64, uint64, uint64, uint64, uint64);
    int64 (*value_25)(uint64, uint64, uint64, uint64, uint64);
    uint8 *pointer_4;

    value_1 = arg_2;
    if (!vise_byte_3af748) {
        value_22 = arg_3;
        value_23 = (int64 (*)(uint64, uint64, uint64, uint64, uint64))find_script_api_function(aCreatetexturef);
        arg_3 = value_22;
        vise_long_3af740 = value_23;
        vise_byte_3af748 = 1;
    }
    if (!vise_byte_3af758) {
        value_24 = arg_3;
        value_25 = (int64 (*)(uint64, uint64, uint64, uint64, uint64))find_script_api_function(aSettexturepixe);
        arg_3 = value_24;
        vise_long_3af750 = value_25;
        vise_byte_3af758 = 1;
    }
    value_2 = value_1 - 1;
    value_3 = 0;
    if (value_2 <= 0x1F) {
        value_4 = 16LL * value_2;
        pointer_1 = (uint32 *)&vise_data_3af540[value_4];
        value_5 = vise_data_3af540[value_4 + 12];
        value_3 = 0;
        pointer_2 = 0;
        if (value_5)
            pointer_2 = &vise_data_3af540[value_4];
        if (arg_3) {
            if (value_5) {
                value_6 = *pointer_1;
                value_7 = 4 * value_6;
                value_8 = 4 * value_6;
                if (!value_28 || (value_8 = value_28, value_7 <= value_28)) {
                    value_9 = *(uint32 *)&vise_data_3af540[value_4 + 4];
                    value_26 = value_8;
                    if (value_8 * (uint64)(uint32)(value_9 - 1) + value_7 <= arg_4) {
                        pointer_4 = pointer_2;
                        value_27 = arg_3;
                        malloc_2 = malloc(4 * value_9 * value_6);
                        if (malloc_2) {
                            malloc_3 = malloc_2;
                            pointer_3 = &vise_data_3af540[value_4 + 4];
                            value_10 = (uint32)*pointer_3;
                            value_11 = *pointer_1;
                            if (*pointer_3) {
                                value_12 = 0;
                                value_13 = 0;
                                do {
                                    if (value_11) {
                                        value_14 = value_27 + value_26 * value_13;
                                        value_15 = value_12;
                                        value_16 = 0;
                                        do {
                                            value_17 = (uint32)value_16 & 0xFFFFFFFC;
                                            value_18 = *(uint8 *)(value_14 + value_17 + 3);
                                            *(uint32 *)(malloc_3 + 4LL * value_15) =
                                                (value_18 << 24) |
                                                ((32897 * (uint32)(uint16)(value_18 * AT(uint8, value_14, value_17) + 127)) >> 7) &
                                                    0x1FF0000 |
                                                ((32897 * (uint32)(uint16)(value_18 * *(uint8 *)(value_14 + value_17 + 1) + 127)) >> 15) &
                                                    0x1FF00 |
                                                ((uint16)(value_18 * *(uint8 *)(value_14 + value_17 + 2) + 127) / 0xFFu);
                                            value_16 += 4;
                                            ++value_15;
                                        } while (4 * value_11 != value_16);
                                    }
                                    ++value_13;
                                    value_12 += value_11;
                                } while (value_13 != value_10);
                            }
                            value_19 = *((uint32 *)pointer_4 + 2);
                            if ((int)value_19 < 0) {
                                value_21 = vise_long_3af740(malloc_3, pointer_4, (uint32)value_11, malloc_3, (uint32)value_10);
                                *((uint32 *)pointer_4 + 2) = value_21;
                                free();
                                value_3 = 0;
                                if (value_21 < 0)
                                    return value_3;
                                goto LABEL_22;
                            }
                            value_20 = vise_long_3af750(malloc_3, pointer_4, malloc_3, value_19, value_11);
                            free();
                            value_3 = 0;
                            if (value_20) {
                            LABEL_22:
                                pointer_4[13] = 1;
                                return 1;
                            }
                        }
                    }
                }
            }
        }
    }
    return value_3;
}

// Draws a texture held in a slot. Careful: this C does not know where the original gets rax from; the ELF uses
// the exact code.
int64 PC_CALL draw_vise_texture(int64 arg_1, double amount_1, double amount_2, double amount_3) {
    int64 value_1;
    float amount_4, amount_5, amount_6;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    return ((int64 (*)())draw_image_clipped)(*(uint32 *)(value_1 + arg_1 + 8), amount_2, amount_3, amount_4, amount_5, amount_6);
}

// Frees a texture slot.
void release_vise_texture_slot(int64 arg_1, int64 arg_2, int arg_3) {
    uint32 value_1;
    int64 value_2;

    value_1 = arg_3 - 1;
    if (value_1 <= 0x1F) {
        value_2 = 16LL * value_1;
        if (vise_data_3af540[value_2 + 12])
            vise_data_3af540[value_2 + 12] = 0;
    }
}

// Returns zero.
int64 return_zero_draw_stub(void) {
    return 0;
}

// Draws text using a chosen font size entry. Careful: this C does not know where the original gets xmm1_4,
// xmm2_4 from; the ELF uses the exact code.
int64 PC_CALL draw_vise_text_with_font(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    float amount_2, amount_3;
    int64 strlen_2;
    double amount_1;
    uint32 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint32 buffer_1[4];

    if (arg_4)
        strlen_2 = strlen();
    else
        strlen_2 = 0;
    *(uint64 *)&amount_1 = (uint32)int_16c6d0;
    if (int_3a63c8) {
        value_1 = vise_data_3af780[int_3a63c8 - 1] - 1;
        if (value_1 < vise_int_3af7c0)
            *(uint64 *)&amount_1 = vise_data_3af7d0[value_1];
    }
    return ((int64 (*)(int64, int64, uint32 *, uint64, float, float, double))inside_94278)(arg_4, strlen_2, buffer_1, 0, amount_3, amount_2,
                                                                                           amount_1);
}

// Creates a texture from a file and draws it. Careful: this C does not know where the original gets xmm0_8,
// xmm1_8, xmm4_8, xmm5_8 from; the ELF uses the exact code.
int64 PC_CALL draw_vise_image_file(int64 arg_1, int64 arg_2, double amount_1, double amount_2) {
    int64 value_1, value_3;
    double amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13;
    int value_2;
    uint32 value_4, value_5, value_6, value_7, value_8;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    char *text_1;
    char buffer_1[520];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    amount_3 = 0;
    amount_4 = 0;
    amount_5 = 0;
    amount_6 = 0;
    value_3 = 0;
    amount_12 = 0;
    amount_13 = 0;
    amount_7 = amount_2;
    amount_8 = amount_1;
    if (!vise_byte_3af858) {
        text_1 = aCreatetexture;
        value_4 = LOW32(amount_2);
        value_5 = LOW32(amount_1);
        *(uint64 *)&amount_8 = LOW32(amount_1);
        *(uint64 *)&amount_7 = LOW32(amount_2);
        vise_long_3af850 = (int64 (*)(uint64, uint64, uint64, uint64, double, double, double, double, double, double, double,
                                      double))find_script_api_function(aCreatetexture);
        vise_byte_3af858 = 1;
    }
    if (!arg_2)
        return 0;
    *(uint64 *)&amount_9 = value_8;
    *(uint64 *)&amount_10 = value_7;
    *(uint64 *)&amount_11 = value_6;
    value_2 =
        vise_long_3af850(text_1, value_1, arg_2, arg_2, amount_3, amount_4, amount_1, amount_2, amount_5, amount_6, amount_7, amount_8);
    if (value_2 < 0) {
        value_4 = LOW32(amount_7);
        value_5 = LOW32(amount_8);
        *(uint64 *)&amount_11 = value_6;
        *(uint64 *)&amount_10 = value_7;
        *(uint64 *)&amount_9 = value_8;
        *(uint64 *)&amount_8 = LOW32(amount_8);
        *(uint64 *)&amount_7 = LOW32(amount_7);
        if ((uint64)(strlen() + 9) <= 0x200) {
            strcpy(buffer_1, "scripts/");
            import_thunk_libc_2e8();
            *(uint64 *)&amount_11 = value_6;
            *(uint64 *)&amount_10 = value_7;
            *(uint64 *)&amount_9 = value_8;
            *(uint64 *)&amount_8 = value_5;
            *(uint64 *)&amount_7 = value_4;
            value_2 = vise_long_3af850(buffer_1, arg_2, value_3, buffer_1, amount_3, amount_4, amount_1, amount_2, amount_12, amount_13,
                                       AS_DOUBLE(value_4), AS_DOUBLE(value_5));
        }
    }
    return ((int64 (*)())draw_image_clipped)((uint32)value_2, amount_8, amount_7, amount_11, amount_10, amount_9);
}

// Adds a font size to a list of up to 32.
int64 add_vise_font(double amount_1, double amount_2, vec_f4 vector_1_in, int64 arg_1, int64 arg_2, int64 arg_3) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 result, value_2, value_3;
    int value_1;

    result = 0;
    if (arg_3) {
        value_1 = mm_cvtsi128_si32(vector_1);
        if (value_1 >= 0 && (value_1 & 0x7FFFFFFFu) - 0x800000 < 0x7F000000 || (uint32)(value_1 - 1) < 0x7FFFFF) {
            value_2 = vise_int_3af7c0;
            if (vise_int_3af7c0 <= 0) {
            LABEL_8:
                result = (uint32)++vise_int_3af7c0;
                vise_data_3af7d0[value_2] = vector_1.m128i_i32[0];
            } else {
                result = 1;
                value_3 = 0;
                while (*(float *)&vise_data_3af7d0[value_3] != *(float *)vector_1.m128i_i32) {
                    result = (uint32)(result + 1);
                    if (vise_int_3af7c0 == ++value_3) {
                        result = 0;
                        if (vise_int_3af7c0 == 32)
                            return result;
                        goto LABEL_8;
                    }
                }
            }
        }
    }
    return result;
}

// Pushes a font on the font stack.
int64 push_vise_font(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 result;
    int value_1;

    result = 0;
    if (arg_3 && vise_int_3af7c0 >= arg_3) {
        value_1 = int_3a63c8;
        if (int_3a63c8 != 16) {
            ++int_3a63c8;
            vise_data_3af780[value_1] = arg_3;
            return 1;
        }
    }
    return result;
}

// Pops the font stack.
int64 pop_vise_font(void) {
    int64 result;

    result = (uint32)int_3a63c8;
    if (int_3a63c8)
        return (uint32)--int_3a63c8;
    return result;
}

// Measures text using a chosen or current font.
int64 PC_CALL measure_vise_text_with_font(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int value_1;
    int64 strlen_2, value_3;
    uint32 value_2;
    double amount_1;

    value_1 = arg_3;
    if (arg_2)
        strlen_2 = strlen();
    else
        strlen_2 = 0;
    if (value_1) {
        value_2 = value_1 - 1;
        if (value_2 >= vise_int_3af7c0) {
            *(uint64 *)&amount_1 = (uint32)int_16c6d0;
            {
                measure_text_size(arg_2, strlen_2, arg_4, value_3, AS(vec_f4, amount_1));
                return 0;
            }
        }
    LABEL_9:
        *(uint64 *)&amount_1 = vise_data_3af7d0[value_2];
        {
            measure_text_size(arg_2, strlen_2, arg_4, value_3, AS(vec_f4, amount_1));
            return 0;
        }
    }
    *(uint64 *)&amount_1 = (uint32)int_16c6d0;
    if (int_3a63c8) {
        value_2 = vise_data_3af780[int_3a63c8 - 1] - 1;
        if (value_2 < vise_int_3af7c0)
            goto LABEL_9;
    }
    {
        measure_text_size(arg_2, strlen_2, arg_4, value_3, AS(vec_f4, amount_1));
        return 0;
    }
}

// Draws text with the pushed font size. Careful: this C does not know where the original gets xmm1_8, xmm2_8
// from; the ELF uses the exact code.
int64 PC_CALL draw_vise_text_current_font(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    double amount_1, amount_2, amount_3, amount_4, amount_5;
    int64 strlen_2, strlen_3;
    uint32 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int value_2;
    uint32 buffer_1[6];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    amount_2 = 0;
    amount_3 = amount_2;
    amount_4 = amount_1;
    if (arg_4) {
        buffer_1[4] = LOW32(amount_2);
        buffer_1[5] = LOW32(amount_1);
        strlen_2 = strlen();
        *(uint64 *)&amount_4 = LOW32(amount_1);
        *(uint64 *)&amount_3 = LOW32(amount_2);
        strlen_3 = strlen_2;
    } else {
        strlen_3 = 0;
    }
    if (value_2) {
        value_1 = value_2 - 1;
        if (value_2 - 1 >= (uint32)vise_int_3af7c0) {
            *(uint64 *)&amount_5 = (uint32)int_16c6d0;
            goto LABEL_10;
        }
    LABEL_9:
        *(uint64 *)&amount_5 = vise_data_3af7d0[value_1];
        goto LABEL_10;
    }
    *(uint64 *)&amount_5 = (uint32)int_16c6d0;
    if (int_3a63c8) {
        value_1 = vise_data_3af780[int_3a63c8 - 1] - 1;
        if (value_1 < vise_int_3af7c0)
            goto LABEL_9;
    }
LABEL_10:
    return ((int64 (*)(int64, int64, uint32 *, uint64, double, double, double))inside_94278)(arg_4, strlen_3, buffer_1, 0, amount_4,
                                                                                             amount_3, amount_5);
}

// Returns screen width and height.
int64 PC_CALL get_vise_screen_size(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result;

    result = get_screen_size_floats((float *)&int_1ed278, (float *)&int_1ed27c);
    if (arg_2)
        *(uint32 *)arg_2 = int_1ed278;
    if (arg_3)
        *(uint32 *)arg_3 = int_1ed27c;
    return result;
}

// Returns zero.
int64 return_zero_font_stub(void) {
    return 0;
}

// Probably: another plugin text drawing function with extra options. Careful: this C does not know where the
// original gets xmm1_8, xmm2_8 from; the ELF uses the exact code.
int64 PC_CALL draw_vise_text_aligned(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    double amount_1, amount_2, amount_3;
    int value_1, value_2, value_3, value_4, value_6, value_7, value_8, value_9;
    int64 strlen_2, strlen_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint32 value_5, value_10;
    uint32 buffer_1[6];

    value_1 = value_9;
    value_2 = value_8;
    value_3 = value_7;
    value_4 = value_6;
    *(uint64 *)&amount_3 = value_5;
    if (arg_4) {
        buffer_1[4] = LOW32(amount_1);
        buffer_1[5] = LOW32(amount_2);
        strlen_2 = strlen();
        value_4 = value_6;
        value_3 = value_7;
        value_2 = value_8;
        value_1 = value_9;
        *(uint64 *)&amount_3 = value_5;
        *(uint64 *)&amount_2 = LOW32(amount_2);
        *(uint64 *)&amount_1 = LOW32(amount_1);
        strlen_3 = strlen_2;
    } else {
        strlen_3 = 0;
    }
    buffer_1[0] = value_4;
    buffer_1[1] = value_3;
    buffer_1[2] = value_2;
    buffer_1[3] = value_1;
    return ((int64 (*)(int64, int64, uint32 *, uint64, double, double, double))inside_94278)(arg_4, strlen_3, buffer_1, value_10, amount_2,
                                                                                             amount_1, amount_3);
}

// Measures a string given with its end.
int64 PC_CALL measure_vise_text_range(int64 arg_1, int64 arg_2, double amount_1) {
    double amount_2;
    int64 strlen_2, value_1, value_2;

    amount_2 = amount_1;
    if (arg_2) {
        *(uint64 *)&amount_2 = LOW32(amount_1);
        strlen_2 = strlen();
    } else {
        strlen_2 = 0;
    }
    {
        measure_text_size(arg_2, strlen_2, value_1, value_2, AS(vec_f4, amount_2));
        return 0;
    }
}

extern _UNKNOWN inside_97338;

// Returns the VISE function table, building it once. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 get_vise_api_table(void) {
    if (vise_int_3af860)
        continue_at(inside_97338);
    return (int64)build_vise_api_table();
}

// Fills the table of functions offered to VISE plugins.
int *build_vise_api_table(void) {
    int64 value_1, value_2;
    Vec128 vector_1;
    int value_3;
    void *pointer_1;
    int64 (*current_get_vise_hud_status)(int64, int64, uint64 *);
    int64 (*current_show_vise_hud_message)(int64, int64, int64, int64);
    int64 (*current_remove_vise_hud_message)(int64, int64);
    int64 (*current_show_vise_hud_by_kind)(int, int, uint32, int64, int, int);
    int64 (*current_get_vise_prompt_result)(int64, int64, int64);
    int64 (*current_add_vise_default_prompt)(int64, int64, int64, int64, int64);
    int64 (*current_is_vise_prompt_pressed)(int64, int64, int64);
    int64 (*current_delete_vise_prompt)(int64, int64);
    int64 (*current_create_vise_prompt_group)(int64, int64, int64, int64);
    int64 (*current_get_vise_group_pressed)(int64, int64, int64);
    int64 (*current_delete_vise_prompt_group)(int64, int64);
    int64 (*current_create_vise_hud_page)(int64, int64, int64, int64);
    int64 (*current_close_vise_hud_page)(int64, int64);
    int64 (*current_update_vise_hud_page)(int64, int64, int64, int64);
    int64 (*current_get_vise_page_result_if_set)(int64, int64, int64);
    int64 (*current_add_vise_phone_app)(int64, int64, int64, int64);
    int64 (*current_remove_vise_phone_app)(int64, int64);
    int64 (*current_add_vise_pause_row)(int64, int64, int64);
    int64 (*current_remove_vise_pause_row)(int64, int64);
    int64 (*current_create_vise_menu)(int64, int64, int64);
    int64 (*current_destroy_vise_menu)(int64, int64);
    int64 (*current_add_vise_item_thunk)(int, int, int, int, int, int64);
    int64 (*current_destroy_vise_menu_2)(int64, int64);
    int64 (*current_add_vise_menu_action)(int64, int64, int64, int64);
    int64 (*current_check_vise_item_output)(int64, int64, int64, int64, int64);
    int64 (*current_add_vise_radio_station)(int64, int64, int64, int64);
    int64 (*current_remove_vise_radio_station)(int64, int64);
    int64 (*current_set_vise_station_icon)(int64, int64, int64);
    int64 (*current_load_vise_ui_image)(int64, int64, int64, int64);
    int64 (*current_find_vise_image)(int64, int64);
    int64 (*current_open_vise_phone_screen_if_set)(int64, int64, int64);
    int64 (*current_check_vise_layout_outputs)(int, int, int64, int, int64, int64);
    int64 (*current_check_vise_layout_values)(int, int, int, int, int, int, double, float, float, float);
    int64 (*current_take_vise_phone_app_press)(int64, int64, int64);
    int64 (*current_get_vise_game_flag)(int64, int64);
    int64 (*current_refuse_vise_save_data)(int64, int64, int64);
    int64 (*current_refuse_vise_save_again)(void);
    int64 (*current_set_vise_page_content)(int64, int64, int64, int64);
    int64 (*current_subscribe_vise_game_event)(int64, int64, int64);
    int64 (*current_release_vise_game_event)(int64, int64);
    int64 (*current_set_vise_image_pixels)(int64, int64, int64, int64);
    int64 (*current_add_vise_text_label)(int64, int64, int64);
    int64 (*current_remove_vise_text_label)(int64, int64);
    int64 (*current_add_vise_prompt)(int64, int64, int64, int64);
    int64 (*current_is_vise_prompt_shown)(int64, int64, int64);
    int64 (*current_check_vise_name_nonempty)(int64, int64, uint8 *);
    int64 (*current_get_vise_image_name)(int64, int64, int64, int64);
    int64 (*current_set_vise_text_label)(int64, int64, int64);
    int64 (*current_refuse_vise_save_read)(int64, int64, uint64 *);
    int64 (*current_set_vise_phone_app_badge)(int64, int64, int64);
    int64 (*current_find_vise_menu_by_title)(int64, int64, int64);
    int64 (*current_destroy_vise_menu_3)(int64, int64);
    int64 (*current_add_vise_submenu)(int64, int64, int64, int64);
    int64 (*current_set_vise_menu_subtitle)(int64, int64, int64, int64);
    int64 (*current_add_vise_menu_item)(int64, int64, int64, int64);
    int64 (*current_set_vise_item_value)(int64, int64, int64);
    int64 (*current_set_vise_item_number)(int64, int64, double);
    int64 (*current_set_vise_item_range)(int64, int64, int64, int64);
    int64 (*current_get_vise_item_value)(int64, int64, int64, int64);
    int64 (*current_open_vise_menu)(int64, int64);
    int64 (*current_is_vise_menu_open)(int64, int64, int64);
    int64 (*current_set_vise_item_text)(int64, int64, int64);
    int64 (*current_get_vise_selected_row)(int64, int64, int64);
    int64 (*current_switch_vise_submenu)(int64, int64, int64);
    int64 (*current_get_vise_time_if_set)(int64, int64, int64);

    memset();
    value_1 = 3;
    vector_1 = mm_shuffle_epi32((Vec128)(uint64)return_three_vise_stub, 68);
    do {
        *(Vec128 *)(&value_2 + value_1) = vector_1;
        value_1 += 2;
    } while (value_1 != 115);
    value_2 = 0x100000398LL;
    value_3 = 1;
    pointer_1 = &vise_data_3afbf8;
    current_get_vise_hud_status = get_vise_hud_status;
    current_show_vise_hud_message = show_vise_hud_message;
    current_remove_vise_hud_message = remove_vise_hud_message;
    current_show_vise_hud_by_kind = show_vise_hud_by_kind;
    current_get_vise_prompt_result = get_vise_prompt_result;
    current_add_vise_default_prompt = add_vise_default_prompt;
    current_add_vise_prompt = add_vise_prompt;
    current_is_vise_prompt_pressed = is_vise_prompt_pressed;
    current_is_vise_prompt_shown = is_vise_prompt_shown;
    current_delete_vise_prompt = delete_vise_prompt;
    current_create_vise_prompt_group = create_vise_prompt_group;
    current_get_vise_group_pressed = get_vise_group_pressed;
    current_delete_vise_prompt_group = delete_vise_prompt_group;
    current_create_vise_hud_page = create_vise_hud_page;
    current_close_vise_hud_page = close_vise_hud_page;
    current_update_vise_hud_page = update_vise_hud_page;
    current_set_vise_page_content = set_vise_page_content;
    current_get_vise_page_result_if_set = get_vise_page_result_if_set;
    current_add_vise_pause_row = add_vise_pause_row;
    current_remove_vise_pause_row = remove_vise_pause_row;
    current_create_vise_menu = create_vise_menu;
    current_destroy_vise_menu = destroy_vise_menu;
    current_add_vise_item_thunk = add_vise_item_thunk;
    current_add_vise_menu_action = add_vise_menu_action;
    current_destroy_vise_menu_2 = destroy_vise_menu;
    current_check_vise_item_output = check_vise_item_output;
    current_find_vise_menu_by_title = find_vise_menu_by_title;
    current_destroy_vise_menu_3 = destroy_vise_menu;
    current_add_vise_submenu = add_vise_submenu;
    current_set_vise_menu_subtitle = set_vise_menu_subtitle;
    current_add_vise_menu_item = add_vise_menu_item;
    current_set_vise_item_value = set_vise_item_value;
    current_set_vise_item_number = set_vise_item_number;
    current_set_vise_item_range = set_vise_item_range;
    current_get_vise_item_value = get_vise_item_value;
    current_set_vise_item_text = set_vise_item_text;
    current_open_vise_menu = open_vise_menu;
    current_is_vise_menu_open = is_vise_menu_open;
    current_get_vise_selected_row = get_vise_selected_row;
    current_switch_vise_submenu = switch_vise_submenu;
    current_add_vise_radio_station = add_vise_radio_station;
    current_remove_vise_radio_station = remove_vise_radio_station;
    current_set_vise_station_icon = set_vise_station_icon;
    current_load_vise_ui_image = load_vise_ui_image;
    current_set_vise_image_pixels = set_vise_image_pixels;
    current_find_vise_image = find_vise_image;
    current_check_vise_name_nonempty = check_vise_name_nonempty;
    current_get_vise_image_name = get_vise_image_name;
    current_open_vise_phone_screen_if_set = open_vise_phone_screen_if_set;
    current_add_vise_phone_app = add_vise_phone_app;
    current_remove_vise_phone_app = remove_vise_phone_app;
    current_take_vise_phone_app_press = take_vise_phone_app_press;
    current_set_vise_phone_app_badge = set_vise_phone_app_badge;
    current_check_vise_layout_outputs = check_vise_layout_outputs;
    current_check_vise_layout_values = check_vise_layout_values;
    current_subscribe_vise_game_event = subscribe_vise_game_event;
    current_release_vise_game_event = release_vise_game_event;
    current_add_vise_text_label = add_vise_text_label;
    current_set_vise_text_label = set_vise_text_label;
    current_remove_vise_text_label = remove_vise_text_label;
    current_get_vise_game_flag = get_vise_game_flag;
    current_get_vise_time_if_set = get_vise_time_if_set;
    current_refuse_vise_save_data = refuse_vise_save_data;
    current_refuse_vise_save_again = refuse_vise_save_again;
    current_refuse_vise_save_read = refuse_vise_save_read;
    memcpy_import();
    return &vise_int_3af860;
}

extern _UNKNOWN inside_97374;

// Checks a pointer and size, then writes a capped size. Careful: it goes on inside of another function, and this
// C does not show what it hands over; the ELF uses the exact code.
int64 write_capped_size(int64 arg_1, uint32 arg_2) {
    int64 value_1;
    uint32 value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (!arg_1 || arg_2 < 4)
        continue_at(inside_97374);
    return store_smaller_value((uint32 *)arg_1, arg_2, value_1, value_2);
}

// Returns three.
int64 return_three_vise_stub(void) {
    return 3;
}

// Returns a text saying which HUD features are ready.
int64 get_vise_hud_status(int64 arg_1, int64 arg_2, uint64 *pointer_1) {
    if (!pointer_1)
        return 1;
    *pointer_1 = aHudReadyPrompt;
    return 0;
}

// Shows a hint, notice or prompt group by kind.
int64 PC_CALL show_vise_hud_message(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_2, value_11;
    char is_valid_optional_text_2;
    bool value_3, value_4;
    double amount_1;
    int64 value_5, value_7, value_9, value_10;
    int value_6, value_8, vise_image_texture;
    float amount_2, amount_3;
    int *pointer_1;

    value_1 = arg_2;
    if (!vise_byte_3afc08) {
        vise_long_3afc00 = (int64 (*)(uint64, uint64, uint64, uint64, double, double, float))find_script_api_function(aHudhint);
        vise_byte_3afc08 = 1;
    }
    if (!vise_byte_3afc18) {
        vise_long_3afc10 = (int64 (*)(uint64, uint64, uint64, uint64, double, double, float))find_script_api_function(aHudnotice);
        vise_byte_3afc18 = 1;
    }
    value_2 = 1;
    if (value_1 > 5)
        return value_2;
    if (!pointer_1)
        return value_2;
    if (!(uint8)is_valid_optional_text(arg_3, 1))
        return value_2;
    is_valid_optional_text_2 = is_valid_optional_text(arg_4, 1);
    amount_2 = amount_3;
    if (*(float *)&int_16c768 < amount_3 || !is_valid_optional_text_2)
        return value_2;
    if (value_1 == 5) {
        if (!(uint8)check_label_array_arguments(value_10, value_11))
            return value_2;
    } else if (value_11) {
        return value_2;
    }
    value_2 = 7;
    if ((uint8)is_on_script_thread()) {
        *pointer_1 = 0;
        value_3 = arg_3 && *(uint8 *)arg_3 != 0;
        value_4 = arg_4 && *(uint8 *)arg_4 != 0;
        value_2 = 1;
        if (value_4 || value_3) {
            amount_1 = 0.0;
            if (amount_3 <= 0.0) {
                *(uint64 *)&amount_1 = vise_data_1bb390[value_1];
                amount_2 = *(float *)&vise_data_1bb390[value_1];
            }
            if (value_1 > 1 || value_4 && value_3) {
                value_7 = 0;
                if (value_4)
                    value_7 = arg_3;
                else
                    arg_4 = arg_3;
                value_6 = vise_long_3afc00(value_10, value_11, arg_4, value_7, amount_1, AS_DOUBLE((uint64)LOW32(amount_3)), amount_2);
            } else {
                value_5 = 11;
                if (!value_1)
                    value_5 = 4;
                if (value_4)
                    arg_3 = arg_4;
                value_6 = vise_long_3afc10(value_10, value_11, arg_3, value_5, amount_1, AS_DOUBLE((uint64)LOW32(amount_3)), amount_2);
            }
            value_8 = value_6;
            if (value_6) {
                if (value_1 == 5)
                    return create_prompt_group(0, value_10, value_11, value_6, pointer_1);
                if (value_1 == 4 || value_1 == 2) {
                    vise_image_texture = get_vise_image_texture(value_9);
                    set_hud_message_result(value_8, vise_image_texture);
                }
                *pointer_1 = value_8;
                return 0;
            } else {
                return 5;
            }
        }
    }
    return value_2;
}

// Removes a prompt group or HUD message by id.
int64 PC_CALL remove_vise_hud_message(int64 arg_1, int64 arg_2) {
    int value_1;
    uint32 value_2;
    int64 i;

    if ((uint32)arg_2) {
        value_1 = arg_2;
        value_2 = 7;
        if ((uint8)is_on_script_thread()) {
            for (i = 0; i != 256; i += 32) {
                if (*(uint32 *)&vise_data_3afc30[i] == value_1) {
                    destroy_prompt_group(&vise_data_3afc30[i]);
                    return 0;
                }
            }
            value_2 = 6;
            if (remove_hud_message_by_id(value_1))
                return 0;
        }
    } else {
        return 1;
    }
    return value_2;
}

// Maps a HUD message kind and passes it on.
int64 show_vise_hud_by_kind(int arg_1, int arg_2, uint32 arg_3, int64 arg_4, int arg_5, int arg_6) {
    int64 result, value_2;
    uint64 value_1;

    result = 1;
    if (arg_3 <= 0xD && arg_3 != 2) {
        value_1 = arg_3;
        result = 3;
        value_2 = 9764;
        if (!_bittest64(&value_2, value_1))
            return show_vise_hud_message(value_1, (uint32)vise_data_1bb3a8[value_1], *(int64 *)&arg_5, *(int64 *)&arg_6);
    }
    return result;
}

// Returns which prompt of a group was pressed.
int64 PC_CALL get_vise_prompt_result(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int value_2;
    int64 i;

    value_1 = 1;
    if ((uint32)arg_2) {
        if (arg_3) {
            value_2 = arg_2;
            value_1 = 7;
            if ((uint8)is_on_script_thread()) {
                for (i = 0; i != 256; i += 32) {
                    if (*(uint32 *)&vise_data_3afc30[i] == value_2) {
                        *(uint32 *)arg_3 = get_group_pressed_index(&vise_data_3afc30[i]);
                        return 0;
                    }
                }
                *(uint32 *)arg_3 = 0;
                value_1 = 6;
                if (!is_hud_message_present(value_2))
                    return value_1;
                return 0;
            }
        }
    }
    return value_1;
}

// Creates a prompt with a fixed code.
int64 add_vise_default_prompt(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return add_vise_prompt(arg_4, arg_3, 1367437629, arg_5);
}

// Creates a button prompt with hudPromptFor.
int64 PC_CALL add_vise_prompt(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_2;
    char is_valid_optional_text_2;
    int64 value_3;
    int value_4;

    value_1 = arg_3;
    if (!vise_byte_3b4578) {
        vise_long_3b4570 = (int64 (*)(uint64, uint64, uint64, uint64))find_script_api_function(aHudpromptfor);
        vise_byte_3b4578 = 1;
    }
    value_2 = 1;
    if (arg_4) {
        is_valid_optional_text_2 = is_valid_optional_text(arg_2, 0);
        if (value_1) {
            if (is_valid_optional_text_2) {
                value_2 = 7;
                if ((uint8)is_on_script_thread()) {
                    value_3 = 0;
                    while (*(uint32 *)((char *)&vise_data_16c260 + value_3) != value_1) {
                        value_3 += 4;
                        if (value_3 == 16) {
                            *(uint32 *)arg_4 = 0;
                            return 3;
                        }
                    }
                    value_4 = vise_long_3b4570(arg_2, 0, value_1, arg_2);
                    *(uint32 *)arg_4 = value_4;
                    return 5 * (uint32)(value_4 == 0);
                }
            }
        }
    }
    return value_2;
}

// Asks whether a prompt was pressed.
int64 PC_CALL is_vise_prompt_pressed(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_4, value_5;
    uint32 value_2, value_3;
    char *text_1;
    uint32 (*value_6)(char *, int64, int64, uint64);

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_4 = 0;
    value_5 = 0;
    value_2 = arg_2;
    if (!vise_byte_3b4588) {
        text_1 = aHudpromptpress;
        vise_long_3b4580 = (int64 (*)(uint64, uint64, uint64, uint64))find_script_api_function(aHudpromptpress);
        vise_byte_3b4588 = 1;
    }
    value_3 = 1;
    if (value_2) {
        if (arg_3) {
            value_3 = 7;
            if ((uint8)is_on_script_thread()) {
                *(uint32 *)arg_3 = vise_long_3b4580(text_1, value_1, value_4, value_2);
                if (vise_byte_3b4598 == 1) {
                    value_6 = (uint32 (*)(char *, int64, int64, uint64))vise_long_3b4590;
                } else {
                    text_1 = aHudpromptshown;
                    value_6 = (uint32 (*)(char *, int64, int64, uint64))find_script_api_function(aHudpromptshown);
                    vise_long_3b4590 = (int64)value_6;
                    vise_byte_3b4598 = 1;
                }
                value_3 = 6;
                if (value_6(text_1, value_1, value_5, value_2))
                    return 0;
            }
        }
    }
    return value_3;
}

// Asks whether a prompt is shown.
int64 PC_CALL is_vise_prompt_shown(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_4;
    uint32 value_2, value_3;
    char *text_1;
    int64 (*value_5)(char *, int64, int64, uint64);

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_4 = 0;
    value_2 = 1;
    if ((uint32)arg_2) {
        if (arg_3) {
            value_3 = arg_2;
            value_2 = 7;
            if ((uint8)is_on_script_thread()) {
                if (vise_byte_3b4598 == 1) {
                    value_5 = (int64 (*)(char *, int64, int64, uint64))vise_long_3b4590;
                } else {
                    text_1 = aHudpromptshown;
                    value_5 = (int64 (*)(char *, int64, int64, uint64))find_script_api_function(aHudpromptshown);
                    vise_long_3b4590 = (int64)value_5;
                    vise_byte_3b4598 = 1;
                }
                *(uint32 *)arg_3 = value_5(text_1, value_1, value_4, value_3);
                return 0;
            }
        }
    }
    return value_2;
}

// Deletes a button prompt.
int64 PC_CALL delete_vise_prompt(int64 arg_1, int64 arg_2) {
    int64 value_1, value_4, value_7;
    uint32 value_2, value_3, value_6;
    char *text_1;
    int64 (*value_5)(char *, int64, int64, uint64);

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_4 = 0;
    value_7 = 0;
    value_2 = arg_2;
    if (!vise_byte_3b45a8) {
        text_1 = aHudpromptdelet;
        vise_long_3b45a0 = (int64 (*)(uint64, uint64, uint64, uint64))find_script_api_function(aHudpromptdelet);
        vise_byte_3b45a8 = 1;
    }
    if (value_2) {
        value_3 = 7;
        if ((uint8)is_on_script_thread()) {
            if (vise_byte_3b4598 == 1) {
                value_5 = (int64 (*)(char *, int64, int64, uint64))vise_long_3b4590;
            } else {
                text_1 = aHudpromptshown;
                value_5 = (int64 (*)(char *, int64, int64, uint64))find_script_api_function(aHudpromptshown);
                vise_long_3b4590 = (int64)value_5;
                vise_byte_3b4598 = 1;
            }
            value_6 = value_5(text_1, value_1, value_4, value_2);
            vise_long_3b45a0(text_1, value_6, value_7, value_2);
            value_3 = 6;
            if (value_6)
                return 0;
        }
    } else {
        return 1;
    }
    return value_3;
}

// Checks labels and creates a group of prompts.
int64 PC_CALL create_vise_prompt_group(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_2;
    int *pointer_1;

    if (pointer_1) {
        value_1 = arg_4;
        value_2 = 1;
        if ((uint8)is_valid_optional_text(arg_2, 1)) {
            if ((uint8)check_label_array_arguments(arg_3, value_1)) {
                value_2 = 7;
                if ((uint8)is_on_script_thread()) {
                    *pointer_1 = 0;
                    return create_prompt_group((const char *)arg_2, arg_3, value_1, 0, pointer_1);
                }
            }
        }
    } else {
        return 1;
    }
    return value_2;
}

// Returns the pressed prompt number of a group.
int64 PC_CALL get_vise_group_pressed(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int value_2, group_pressed_index;
    int64 value_3;

    value_1 = 1;
    if ((uint32)arg_2) {
        if (arg_3) {
            value_2 = arg_2;
            value_1 = 7;
            if ((uint8)is_on_script_thread()) {
                value_3 = 0;
                while (*(uint32 *)&vise_data_3afc30[value_3] != value_2) {
                    value_3 += 32;
                    if (value_3 == 256) {
                        value_1 = 6;
                        group_pressed_index = 0;
                        goto LABEL_9;
                    }
                }
                group_pressed_index = get_group_pressed_index(&vise_data_3afc30[value_3]);
                value_1 = 0;
            LABEL_9:
                *(uint32 *)arg_3 = group_pressed_index;
            }
        }
    }
    return value_1;
}

// Deletes a prompt group by id.
int64 PC_CALL delete_vise_prompt_group(int64 arg_1, int64 arg_2) {
    int value_1;
    uint32 value_2;
    int64 value_3;

    if ((uint32)arg_2) {
        value_1 = arg_2;
        value_2 = 7;
        if ((uint8)is_on_script_thread()) {
            value_3 = 0;
            while (*(uint32 *)&vise_data_3afc30[value_3] != value_1) {
                value_3 += 32;
                if (value_3 == 256)
                    return 6;
            }
            destroy_prompt_group(&vise_data_3afc30[value_3]);
            return 0;
        }
    } else {
        return 1;
    }
    return value_2;
}

// Joins lines into a page and shows it.
int64 PC_CALL create_vise_hud_page(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_3, value_4, value_5;
    char is_valid_optional_text_2;
    int mod_choice_list;
    uint64 value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    char *text_1;
    char *text_2;
    uint8 buffer_1[336];
    uint64 *pointer_1;

    value_1 = 1;
    if (pointer_1) {
        if ((uint8)is_valid_optional_text(arg_2, 0)) {
            is_valid_optional_text_2 = is_valid_optional_text(arg_3, 1);
            if (value_5 <= 6 && value_4 <= 0xFF) {
                if (is_valid_optional_text_2) {
                    if ((uint8)join_page_lines(arg_4, value_3, buffer_1)) {
                        value_1 = 7;
                        if ((uint8)is_on_script_thread()) {
                            if (arg_3) {
                                text_1 = text_1583d9;
                                if (*(uint8 *)arg_3)
                                    text_1 = (char *)arg_3;
                            } else {
                                text_1 = text_1583d9;
                            }
                            text_2 = buffer_1;
                            if (!value_3)
                                text_2 = 0;
                            mod_choice_list = open_mod_choice_list(arg_2, text_1, text_2);
                            value_2 = mod_choice_list | ((uint64)(value_3 == 0) << 32);
                            value_1 = 5 * (mod_choice_list == 0);
                            if (!mod_choice_list)
                                value_2 = 0;
                            *pointer_1 = value_2;
                        }
                    }
                }
            }
        }
    }
    return value_1;
}

// Removes a shown page by id.
int64 PC_CALL close_vise_hud_page(int64 arg_1, int64 arg_2) {
    uint32 value_1, value_2;

    if (arg_2) {
        value_1 = arg_2;
        value_2 = 7;
        if ((uint8)is_on_script_thread()) {
            value_2 = 6;
            if (has_choice_list(value_1))
                return 0;
        }
    } else {
        return 1;
    }
    return value_2;
}

// Changes title and text of a shown page.
int64 PC_CALL update_vise_hud_page(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_2;
    int64 value_3;
    char *text_1;

    if (arg_2) {
        value_1 = arg_2;
        value_2 = 1;
        if ((uint8)is_valid_optional_text(arg_3, 1)) {
            if ((uint8)is_valid_optional_text(arg_4, 1)) {
                value_2 = 7;
                if ((uint8)is_on_script_thread()) {
                    value_3 = 0;
                    if (arg_3 && *(uint8 *)arg_3)
                        value_3 = arg_3;
                    if (arg_4) {
                        text_1 = text_1583d9;
                        if (*(uint8 *)arg_4)
                            text_1 = (char *)arg_4;
                    } else {
                        text_1 = text_1583d9;
                    }
                    value_2 = 6;
                    if (update_choice_list_default(value_1, value_3, text_1, 0))
                        return 0;
                }
            }
        }
    } else {
        return 1;
    }
    return value_2;
}

// Updates a page's lines and buttons including Back.
int64 PC_CALL set_vise_page_content(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_2, value_5;
    int64 value_3, value_4;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    char *text_1;
    char *text_2;
    uint8 buffer_1[336];

    if (arg_2) {
        value_1 = arg_2;
        value_2 = 1;
        if ((uint8)is_valid_optional_text(arg_3, 1)) {
            if ((uint8)is_valid_optional_text(arg_4, 1)) {
                text_1 = buffer_1;
                if ((uint8)join_page_lines(value_4, value_5, buffer_1)) {
                    value_2 = 7;
                    if ((uint8)is_on_script_thread()) {
                        value_3 = 0;
                        if (arg_3 && *(uint8 *)arg_3)
                            value_3 = arg_3;
                        if (arg_4) {
                            text_2 = text_1583d9;
                            if (*(uint8 *)arg_4)
                                text_2 = (char *)arg_4;
                        } else {
                            text_2 = text_1583d9;
                        }
                        if (!value_5)
                            text_1 = aBack;
                        value_2 = 6;
                        if (update_choice_list_default(value_1, value_3, text_2, text_1))
                            return 0;
                    }
                }
            }
        }
    } else {
        return 1;
    }
    return value_2;
}

extern _UNKNOWN inside_9860c;

// Reads a page result only when an output pointer is given. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 get_vise_page_result_if_set(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (!arg_3)
        continue_at(inside_9860c);
    get_vise_page_result(value_1, arg_3, value_2);
    return result;
}

// Returns the selected button of a page.
void PC_CALL get_vise_page_result(int64 arg_1, int64 arg_2, int64 arg_3) {
    int choice_list_result, choice_list_result_2;

    if (arg_3) {
        choice_list_result = take_choice_list_result(arg_2);
        choice_list_result_2 = 0;
        if (choice_list_result > 0)
            choice_list_result_2 = choice_list_result;
        if ((arg_2 & 0x100000000LL) != 0)
            choice_list_result_2 = 0;
        *(uint32 *)arg_3 = choice_list_result_2;
    }
}

// Plugin function that adds a pause menu row.
int64 PC_CALL add_vise_pause_row(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int add_pause_menu_row_2;

    value_1 = 1;
    if (arg_3) {
        if ((uint8)is_valid_optional_text(arg_2, 0)) {
            value_1 = 7;
            if ((uint8)is_on_script_thread()) {
                add_pause_menu_row_2 = add_pause_menu_row(arg_2, arg_2, 0, 0);
                *(uint32 *)arg_3 = add_pause_menu_row_2;
                return 5 * (uint32)(add_pause_menu_row_2 == 0);
            }
        }
    }
    return value_1;
}

// Plugin function that removes a pause menu row.
int64 PC_CALL remove_vise_pause_row(int64 arg_1, int64 arg_2) {
    int value_1;
    uint32 value_2;

    if ((uint32)arg_2) {
        value_1 = arg_2;
        value_2 = 7;
        if ((uint8)is_on_script_thread()) {
            value_2 = 6;
            if (remove_pause_menu_row(value_1))
                return 0;
        }
    } else {
        return 1;
    }
    return value_2;
}

// Creates a menu with a title for a plugin.
int64 PC_CALL create_vise_menu(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, settings_item_kind1;
    int settings_item_kind1_2;

    value_1 = 1;
    if (arg_3) {
        if ((uint8)is_valid_optional_text(arg_2, 0)) {
            value_1 = 7;
            if ((uint8)is_on_script_thread()) {
                settings_item_kind1 = add_mod_settings_item_kind1(0, arg_2);
                settings_item_kind1_2 = settings_item_kind1;
                value_1 = 5;
                if (settings_item_kind1) {
                    if ((uint32)add_mod_settings_item_kind2(settings_item_kind1, arg_2)) {
                        value_1 = 0;
                    } else {
                        remove_mod_settings_entry(settings_item_kind1_2);
                        settings_item_kind1_2 = 0;
                    }
                }
                *(uint32 *)arg_3 = settings_item_kind1_2;
            }
        }
    }
    return value_1;
}

// Removes a plugin's menu or item by id.
int64 PC_CALL destroy_vise_menu(int64 arg_1, int64 arg_2) {
    int settings_item_kind1;
    uint32 value_1;

    if ((uint32)arg_2) {
        settings_item_kind1 = arg_2;
        value_1 = 7;
        if ((uint8)is_on_script_thread()) {
            value_1 = 6;
            if ((uint8)remove_mod_settings_entry(settings_item_kind1))
                return 0;
        }
    } else {
        return 1;
    }
    return value_1;
}

// Forwards to the menu item adder.
int64 add_vise_item_thunk(int arg_1, int arg_2, int arg_3, int arg_4, int arg_5, int64 arg_6) {
    return add_vise_menu_action(*(int64 *)&arg_4, *(int64 *)&arg_3, *(int64 *)&arg_5, 0);
}

// Adds a menu item with a callback.
int64 PC_CALL add_vise_menu_action(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1;
    int value_2, value_3, settings_value_item;
    int64 value_4;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint128 buffer_1[4];
    uint32 *settings_value_item_2;

    value_1 = 1;
    if ((uint32)arg_2) {
        if (settings_value_item_2) {
            value_2 = arg_4;
            value_3 = arg_2;
            if ((uint8)is_valid_optional_text(arg_3, 0)) {
                value_1 = 7;
                if ((uint8)is_on_script_thread()) {
                    ((int64 (*)())memset)(buffer_1, 0, sizeof(buffer_1));
                    value_4 = 0;
                    value_1 = 3;
                    if (!value_2) {
                        settings_value_item = add_mod_settings_value_item(value_3 + 1, arg_3, 0, buffer_1);
                        *settings_value_item_2 = settings_value_item;
                        value_1 = 6;
                        if (settings_value_item)
                            return 0;
                    }
                }
            }
        }
    }
    return value_1;
}

// Forwards only when the output pointer is set.
int64 check_vise_item_output(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_5)
        return forward_vise_item_value(arg_1, arg_2, arg_3, arg_4, arg_5, value_1);
    else
        return 1;
}

// Forwards to the menu item value getter.
int64 forward_vise_item_value(int arg_1, int arg_2, int arg_3, int arg_4, int arg_5, int64 arg_6) {
    return get_vise_item_value(*(int64 *)&arg_4, *(int64 *)&arg_3, *(int64 *)&arg_5, 0);
}

// Returns the id of the menu with a given title.
int64 PC_CALL find_vise_menu_by_title(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int add_mod_settings_page_2;

    value_1 = 1;
    if (arg_3) {
        if ((uint8)is_valid_optional_text(arg_2, 0)) {
            value_1 = 7;
            if ((uint8)is_on_script_thread()) {
                add_mod_settings_page_2 = add_mod_settings_page(arg_2);
                *(uint32 *)arg_3 = add_mod_settings_page_2;
                return 5 * (uint32)(add_mod_settings_page_2 == 0);
            }
        }
    }
    return value_1;
}

// Creates a submenu under a menu.
int64 PC_CALL add_vise_submenu(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_2;
    int settings_item_kind1;

    value_1 = 1;
    if ((uint32)arg_2) {
        if (arg_4) {
            value_2 = arg_2;
            if ((uint8)is_valid_optional_text(arg_3, 0)) {
                value_1 = 7;
                if ((uint8)is_on_script_thread()) {
                    settings_item_kind1 = add_mod_settings_item_kind1(value_2, arg_3);
                    *(uint32 *)arg_4 = settings_item_kind1;
                    value_1 = 6;
                    if (settings_item_kind1)
                        return 0;
                }
            }
        }
    }
    return value_1;
}

// Sets a menu's subtitle text.
int64 PC_CALL set_vise_menu_subtitle(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, settings_item_kind1;
    int settings_item_kind2;

    value_1 = 1;
    if ((uint32)arg_2) {
        if (arg_4) {
            settings_item_kind1 = arg_2;
            if ((uint8)is_valid_optional_text(arg_3, 0)) {
                value_1 = 7;
                if ((uint8)is_on_script_thread()) {
                    settings_item_kind2 = add_mod_settings_item_kind2(settings_item_kind1, arg_3);
                    *(uint32 *)arg_4 = settings_item_kind2;
                    value_1 = 6;
                    if (settings_item_kind2)
                        return 0;
                }
            }
        }
    }
    return value_1;
}

// Adds a menu item with a description and options.
int64 PC_CALL add_vise_menu_item(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_2;
    int value_3, value_4, value_5, settings_value_item;
    Vec128 vector_1, vector_2;
    uint64 value_6, value_7;
    int128 wide_1, wide_2, wide_3, duplicate_text_2, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13;
    int128 wide_14;
    int64 value_8;
    void *pointer_1;
    void *pointer_2;
    char *text_1;
    char *text_2;

    value_1 = 1;
    if (!arg_3)
        return value_1;
    value_2 = arg_2;
    if (!(uint32)arg_2)
        return value_1;
    if (!arg_4)
        return value_1;
    if (*(uint32 *)arg_3 < 0x50u)
        return value_1;
    if (AT(uint32, arg_3, 4) > 4u)
        return value_1;
    if (AT(uint32, arg_3, 76))
        return value_1;
    if (!(uint8)is_valid_optional_text(AT(uint64, arg_3, 8), 0))
        return value_1;
    if (!(uint8)is_valid_optional_text(AT(uint64, arg_3, 16), 1))
        return value_1;
    if ((float)(AT(float, arg_3, 44) - AT(float, arg_3, 44)) != 0.0)
        return value_1;
    if ((float)(AT(float, arg_3, 48) - AT(float, arg_3, 48)) != 0.0)
        return value_1;
    if ((float)(AT(float, arg_3, 52) - AT(float, arg_3, 52)) != 0.0)
        return value_1;
    if ((float)(AT(float, arg_3, 56) - AT(float, arg_3, 56)) != 0.0)
        return value_1;
    if ((float)(AT(float, arg_3, 60) - AT(float, arg_3, 60)) != 0.0)
        return value_1;
    value_1 = 7;
    if (!(uint8)is_on_script_thread())
        return value_1;
    duplicate_text_2 = 0;
    wide_3 = 0;
    wide_2 = 0;
    wide_1 = 0;
    value_8 = 0;
    LOW8(wide_1) = AT(uint8, arg_3, 4);
    DWORD1(wide_1) = AT(uint32, arg_3, 24);
    DWORD1(wide_2) = AT(uint32, arg_3, 40);
    if ((uint8)wide_1 == 2) {
        *((uint64 *)&wide_2 + 1) = AT(uint64, arg_3, 44);
        LOW32(wide_3) = AT(uint32, arg_3, 52);
        vector_1.m128_i32[0] = AT(uint32, arg_3, 56);
        vector_2 = mm_cmplt_ss((Vec128)0LL, vector_1);
        DWORD1(wide_3) = mm_andnot_ps(vector_2, (Vec128)(uint32)int_16c900).m128_u32[0] | vector_1.m128_i32[0] & vector_2.m128_i32[0];
        DWORD2(wide_3) = AT(uint32, arg_3, 60);
        value_1 = 1;
        if (mm_movehdup_ps((Vec128) * ((uint64 *)&wide_2 + 1)).m128_f32[0] > *(float *)&wide_3)
            return value_1;
        goto LABEL_41;
    }
    if ((uint8)wide_1 == 1) {
        value_3 = AT(uint32, arg_3, 28);
        DWORD2(wide_1) = value_3;
        value_4 = AT(uint32, arg_3, 32);
        HIGH32(wide_1) = value_4;
        value_5 = AT(uint32, arg_3, 36);
        value_1 = 1;
        if (value_5 < 2)
            value_5 = 1;
        LOW32(wide_2) = value_5;
        if (value_3 > value_4)
            return value_1;
    LABEL_41:
        settings_value_item = add_mod_settings_value_item(value_2, AT(uint64, arg_3, 8), *(const char **)(arg_3 + 16), &wide_1);
        value_1 = 0;
        if (!settings_value_item) {
            free();
            value_1 = 6;
        }
        *(uint32 *)arg_4 = settings_value_item;
        return value_1;
    }
    if ((uint8)wide_1 != 3)
        goto LABEL_41;
    value_1 = 1;
    if (AT(uint64, arg_3, 64) && (uint32)(AT(uint32, arg_3, 72) - 129) >= 0xFFFFFF80) {
        wide_4 = 0;
        text_2 = 0;
        value_6 = 0;
        while ((uint8)is_valid_optional_text(*(uint64 *)(AT(uint64, arg_3, 64) + 8 * value_6), 1)) {
            pointer_1 = &data_1632a9;
            if (!value_6)
                pointer_1 = &data_15b0c2;
            string_append_cstring(&wide_4, pointer_1);
            pointer_2 = *(void **)(AT(uint64, arg_3, 64) + 8 * value_6);
            if (!pointer_2)
                pointer_2 = &data_15b0c2;
            string_append_cstring(&wide_4, pointer_2);
            ++value_6;
            value_7 = AT(uint32, arg_3, 72);
            if (value_6 >= value_7) {
                HIGH32(wide_1) = value_7 - 1;
                if ((wide_4 & 1) != 0)
                    text_1 = text_2;
                else
                    text_1 = (char *)&wide_4 + 1;
                *(uint64 *)&duplicate_text_2 = duplicate_text(text_1);
                if ((wide_4 & 1) != 0)
                    operator_delete();
                goto LABEL_41;
            }
        }
        if ((wide_4 & 1) != 0)
            operator_delete();
        return 1;
    }
    return value_1;
}

// Sets a menu item's integer value.
int64 PC_CALL set_vise_item_value(int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1, value_2;
    uint32 value_3;
    int64 setting_value_data;

    if ((uint32)arg_2) {
        value_1 = arg_3;
        value_2 = arg_2;
        value_3 = 7;
        if ((uint8)is_on_script_thread()) {
            setting_value_data = find_setting_value_data(value_2);
            if (setting_value_data) {
                set_clamped_setting_value(setting_value_data, value_1, AT(float, setting_value_data, 24));
                return 0;
            } else {
                return 6;
            }
        }
    } else {
        return 1;
    }
    return value_3;
}

// Sets a menu item's float value.
int64 PC_CALL set_vise_item_number(int64 arg_1, int64 arg_2, double amount_1) {
    uint32 value_1;
    int value_2;
    int64 setting_value_data;

    value_1 = 1;
    if ((uint32)arg_2) {
        if ((float)(*(float *)&amount_1 - *(float *)&amount_1) == 0.0) {
            value_2 = arg_2;
            value_1 = 7;
            if ((uint8)is_on_script_thread()) {
                setting_value_data = find_setting_value_data(value_2);
                if (setting_value_data) {
                    set_clamped_setting_value(setting_value_data, AT(uint32, setting_value_data, 4), *(float *)&amount_1);
                    return 0;
                } else {
                    return 6;
                }
            }
        }
    }
    return value_1;
}

// Sets a menu item's minimum, maximum and step.
int64 PC_CALL set_vise_item_range(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1;
    int value_2, value_3, value_4, value_5, value_6, value_7;
    Vec128 vector_1;
    float amount_1, amount_2, amount_3;
    uint8 *setting_value_data;

    value_1 = 1;
    if ((uint32)arg_2) {
        value_2 = arg_4;
        value_3 = arg_3;
        if ((int)arg_3 <= (int)arg_4 && amount_2 >= amount_1 && (float)(amount_3 - amount_3) == 0.0) {
            value_4 = arg_2;
            value_1 = 7;
            if ((uint8)is_on_script_thread()) {
                setting_value_data = (uint8 *)find_setting_value_data(value_4);
                if (setting_value_data) {
                    value_5 = *setting_value_data;
                    if (value_5 == 2) {
                        *((float *)setting_value_data + 7) = amount_1;
                        *((float *)setting_value_data + 8) = amount_2;
                        vector_1 = mm_cmplt_ss((Vec128)0LL, (Vec128)LOW32(amount_3));
                        *((uint32 *)setting_value_data + 9) =
                            mm_andnot_ps(vector_1, (Vec128)(uint32)int_16c900).m128_u32[0] | LOW32(amount_3) & vector_1.m128_i32[0];
                    LABEL_14:
                        set_clamped_setting_value(setting_value_data, *((uint32 *)setting_value_data + 1),
                                                  *((float *)setting_value_data + 6));
                        return 0;
                    }
                    value_1 = 1;
                    if (value_5 == 1) {
                        *((uint32 *)setting_value_data + 2) = value_3;
                        *((uint32 *)setting_value_data + 3) = value_2;
                        value_6 = 1;
                        if (value_7 >= 2)
                            value_6 = value_7;
                        *((uint32 *)setting_value_data + 4) = value_6;
                        goto LABEL_14;
                    }
                } else {
                    return 6;
                }
            }
        }
    }
    return value_1;
}

// Reads a value from a menu item.
int64 PC_CALL get_vise_item_value(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1;
    int value_2;
    int64 setting_value_data, setting_value_data_2;
    uint8 check_changed_flag_start_2;
    bool value_3;
    uint32 *check_changed_flag_start_3;

    value_1 = 1;
    if ((uint32)arg_2) {
        if (check_changed_flag_start_3) {
            value_2 = arg_2;
            value_1 = 7;
            if ((uint8)is_on_script_thread()) {
                setting_value_data = find_setting_value_data(value_2);
                setting_value_data_2 = setting_value_data;
                if (arg_3 && setting_value_data)
                    *(uint32 *)arg_3 = AT(uint32, setting_value_data, 4);
                if (arg_4 && setting_value_data)
                    *(uint32 *)arg_4 = AT(uint32, setting_value_data, 24);
                check_changed_flag_start_2 = check_changed_flag_start();
                value_3 = setting_value_data_2 == 0;
                *check_changed_flag_start_3 = check_changed_flag_start_2;
                value_1 = 6;
                if (!value_3)
                    return 0;
            }
        }
    }
    return value_1;
}

// Sets a menu item's text.
int64 PC_CALL set_vise_item_text(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;

    if ((uint32)arg_2) {
        value_1 = 1;
        if ((uint8)is_valid_optional_text(arg_3, 1)) {
            value_1 = 7;
            if ((uint8)is_on_script_thread()) {
                value_1 = 6;
                if ((uint8)check_value_item_start())
                    return 0;
            }
        }
    } else {
        return 1;
    }
    return value_1;
}

// Opens a menu by id.
int64 PC_CALL open_vise_menu(int64 arg_1, int64 arg_2) {
    int value_1;
    uint32 value_2;

    if ((uint32)arg_2) {
        value_1 = arg_2;
        value_2 = 7;
        if ((uint8)is_on_script_thread()) {
            value_2 = 6;
            if (select_mod_settings_page(value_1))
                return 0;
        }
    } else {
        return 1;
    }
    return value_2;
}

// Tells whether a menu is the open one.
int64 PC_CALL is_vise_menu_open(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int value_2;

    value_1 = 1;
    if ((uint32)arg_2) {
        if (arg_3) {
            value_2 = arg_2;
            value_1 = 7;
            if ((uint8)is_on_script_thread()) {
                *(uint32 *)arg_3 = get_open_settings_page() == value_2;
                return 0;
            }
        }
    }
    return value_1;
}

// Returns the selected row of the open menu.
int64 PC_CALL get_vise_selected_row(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int value_2, settings_page, settings_cursor;

    value_1 = 1;
    if ((uint32)arg_2) {
        if (arg_3) {
            value_2 = arg_2;
            value_1 = 7;
            if ((uint8)is_on_script_thread()) {
                settings_page = get_open_settings_page();
                value_1 = 0;
                settings_cursor = 0;
                if (settings_page == value_2)
                    settings_cursor = get_settings_cursor_if_open();
                *(uint32 *)arg_3 = settings_cursor;
            }
        }
    }
    return value_1;
}

// Opens another menu when a given one is open.
int64 PC_CALL switch_vise_submenu(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int value_2, value_3;

    value_1 = 1;
    if ((uint32)arg_2) {
        value_2 = arg_3;
        if ((uint32)arg_3) {
            value_3 = arg_2;
            value_1 = 7;
            if ((uint8)is_on_script_thread()) {
                if ((uint32)get_open_settings_page() == value_3) {
                    value_1 = 6;
                    if (select_mod_settings_page(value_2))
                        return 0;
                }
            }
        }
    }
    return value_1;
}

// Plugin function that adds a radio station with an icon.
int64 PC_CALL add_vise_radio_station(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_2;
    int64 value_3;

    if (!vise_byte_3b45b8) {
        vise_long_3b45b0 = (int64 (*)(uint64, uint64, uint64, uint64, uint64))find_script_api_function(aRadiostationad_2);
        vise_byte_3b45b8 = 1;
    }
    value_1 = 1;
    if (arg_4) {
        if ((uint8)is_valid_optional_text(arg_2, 0)) {
            value_1 = 7;
            if ((uint8)is_on_script_thread()) {
                value_2 = vise_long_3b45b0(arg_2, 0, arg_2, arg_2, 0);
                *(uint32 *)arg_4 = value_2;
                value_3 = value_2 == 0;
                value_1 = 3 * value_3;
                if (arg_3) {
                    if (value_2) {
                        set_vise_station_icon(value_3, value_2, arg_3);
                        return 0;
                    }
                }
            }
        }
    }
    return value_1;
}

// Plugin function that removes a radio station.
int64 PC_CALL remove_vise_radio_station(int64 arg_1, int64 arg_2) {
    int64 value_1, value_4;
    uint32 value_2, value_3;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_4 = 0;
    value_2 = arg_2;
    if (!vise_byte_3b45c8) {
        text_1 = aRadiostationre;
        vise_long_3b45c0 = (int64 (*)(uint64, uint64, uint64, uint64))find_script_api_function(aRadiostationre);
        vise_byte_3b45c8 = 1;
    }
    if (value_2) {
        value_3 = 7;
        if ((uint8)is_on_script_thread()) {
            value_3 = 6;
            if ((uint32)vise_long_3b45c0(text_1, value_1, value_4, value_2))
                return 0;
        }
    } else {
        return 1;
    }
    return value_3;
}

// Sets a radio station's icon from a picture.
int64 PC_CALL set_vise_station_icon(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, vise_image_data;
    uint32 value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = arg_2;
    if (!vise_byte_3b45d8) {
        vise_long_3b45d0 = (int64 (*)(uint64, uint64, uint64, uint64))find_script_api_function(aRadiostationic);
        vise_byte_3b45d8 = 1;
    }
    value_3 = 1;
    if (value_2) {
        if (arg_3) {
            value_3 = 7;
            if ((uint8)is_on_script_thread()) {
                vise_image_data = get_vise_image_data(arg_3);
                if (vise_image_data) {
                    value_3 = 6;
                    if ((uint32)vise_long_3b45d0(arg_3, value_1, vise_image_data, value_2))
                        return 0;
                } else {
                    return 5;
                }
            }
        }
    }
    return value_3;
}

// Loads a picture file for a plugin's game UI.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/vise.s.
int64 PC_CALL load_vise_ui_image(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 register_vise_image_2;
    int64 strrchr_2, value_1, value_2, value_3, c_file_stream, c_file_stream_2, stbi_load, value_6;
    uint64 hash_string_2, tell_c_stream_2, value_4, from_c_stream, value_5, value_7, value_8;
    int value_9;
    int value_10;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int64 *pointer_1;
    uint8 *pointer_2;
    char *text_1;
    char malloc_2[544];
    char buffer_1[272];
    char buffer_2[256];
    char buffer_3[272];
    int64 *pointer_3;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    register_vise_image_2 = 1;
    if (arg_4 && (uint8)is_valid_optional_text(arg_2, 0) && (uint8)is_valid_optional_text(arg_3, 1)) {
        value_6 = arg_3;
        pointer_3 = (int64 *)arg_4;
        strrchr_2 = strrchr();
        value_1 = 0;
        while (!strrchr_2 || (uint32)strstr()) {
            value_1 += 8;
            if (value_1 == 40)
                return register_vise_image_2;
        }
        register_vise_image_2 = 7;
        pointer_1 = pointer_3;
        pointer_2 = (uint8 *)value_6;
        if ((uint8)is_on_script_thread()) {
            *pointer_3 = 0;
            measure_text_length_import();
            register_vise_image_2 = 1;
            if (!import_thunk_libc_1b8() && !strchr() && (int)convert_utf8_to_utf16(65001, 0, buffer_1, -1, malloc_2, 271) > 0 &&
                (uint8)translate_windows_path(malloc_2, buffer_3, 0x104u)) {
                strrchr();
                if (pointer_2) {
                    measure_text_length_import();
                    if (*pointer_2)
                        goto LABEL_20;
                } else {
                    measure_text_length_import();
                }
                *(uint8 *)strrchr() = 0;
            LABEL_20:
                hash_string_2 = hash_string_64(buffer_2);
                value_3 = 0;
                while (!hash_string_2 || *(uint64 *)((char *)&vise_data_3afd60 + value_3) != hash_string_2) {
                    value_3 += 288;
                    if (value_3 == 18432) {
                        c_file_stream = open_c_file_stream(buffer_3, aRb_0, value_2, &vise_data_3afd60);
                        if (!c_file_stream)
                            return register_vise_image_2;
                        c_file_stream_2 = c_file_stream;
                        seek_c_stream(c_file_stream, 0, 2);
                        tell_c_stream_2 = tell_c_stream(c_file_stream_2);
                        seek_c_stream(c_file_stream_2, 0, 0);
                        if (tell_c_stream_2 - 1 >= 0x1000000)
                            tell_c_stream_2 = 0;
                        assign_string_bytes(&value_7, tell_c_stream_2, 0);
                        if ((value_7 & 1) != 0)
                            value_4 = value_8;
                        else
                            value_4 = (uint8)value_7 >> 1;
                        if (value_4) {
                            if ((value_7 & 1) != 0)
                                else text_1 = (char *)&value_7 + 1;
                            from_c_stream = read_from_c_stream(text_1, 1u, value_4, c_file_stream_2);
                            if ((value_7 & 1) != 0)
                                value_5 = value_8;
                            else
                                value_5 = (uint8)value_7 >> 1;
                            close_c_stream_if_set(c_file_stream_2);
                            value_9 = 0;
                            value_10 = 0;
                            if (from_c_stream == value_5 && stbi_info_from_memory(&value_7, &value_9, &value_10) && value_9 > 0 &&
                                value_10 > 0 && value_9 <= 4096 && value_10 < 4097) {
                                stbi_load = stbi_load_from_memory(&value_7, &value_9, &value_10, yield_if_running_too_long);
                                if (stbi_load) {
                                    register_vise_image_2 =
                                        register_vise_image(hash_string_2, buffer_3, stbi_load, value_9, value_10, pointer_3);
                                    free();
                                    goto LABEL_49;
                                }
                            }
                        } else {
                            close_c_stream_if_set(c_file_stream_2);
                            value_9 = 0;
                            value_10 = 0;
                        }
                        write_log_line_cc1cc("game UI: %s is no picture that can be read here", buffer_3);
                        register_vise_image_2 = 1;
                    LABEL_49:
                        if ((value_7 & 1) != 0)
                            operator_delete();
                        return register_vise_image_2;
                    }
                }
                if (!(uint32)strcmp()) {
                    *pointer_1 = hash_string_2;
                    return 0;
                }
            }
        }
    }
    return register_vise_image_2;
}
#endif

// Registers a picture from raw pixels, converting colors.
int64 PC_CALL set_vise_image_pixels(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 register_vise_image_2, value_1, value_2;
    char is_valid_optional_text_2;
    uint64 hash_string_2, malloc_2, value_5, malloc_3, value_7;
    int64 value_3, value_4, value_6;
    uint8 *pointer_1;
    char *text_1;
    char *text_2;
    int64 *pointer_2;

    register_vise_image_2 = 1;
    if (pointer_2) {
        value_1 = arg_4;
        value_2 = arg_3;
        is_valid_optional_text_2 = is_valid_optional_text(arg_2, 0);
        if (value_1 <= 0x1000 && value_2 <= 0x1000) {
            if (value_1) {
                if (value_2) {
                    pointer_1 = (uint8 *)value_6;
                    if (value_6) {
                        if (is_valid_optional_text_2) {
                            if (4 * value_2 * (uint64)value_1 == value_7) {
                                register_vise_image_2 = 7;
                                if ((uint8)is_on_script_thread()) {
                                    hash_string_2 = hash_string_64(arg_2);
                                    register_vise_image_2 =
                                        register_vise_image(hash_string_2, &data_15b0c2, value_6, value_2, value_1, pointer_2);
                                    if (!register_vise_image_2) {
                                        value_3 = *pointer_2;
                                        text_1 = 0;
                                        value_4 = 0;
                                        while (!value_3 || *(uint64 *)((char *)&vise_data_3afd60 + value_4) != value_3) {
                                            value_4 += 288;
                                            if (value_4 == 18432)
                                                goto LABEL_17;
                                        }
                                        text_1 = (char *)&vise_data_3afd60 + value_4;
                                    LABEL_17:
                                        text_2 = text_1;
                                        malloc_2 = malloc(value_7);
                                        if (malloc_2 && value_7 >= 4) {
                                            value_5 = 0;
                                            do {
                                                malloc_3 = malloc_2;
                                                *(uint32 *)(malloc_2 + 4 * value_5) = premultiply_pixel_color(pointer_1);
                                                malloc_2 = malloc_3;
                                                ++value_5;
                                                pointer_1 += 4;
                                            } while (value_5 < value_7 >> 2);
                                        } else if (!malloc_2) {
                                        LABEL_24:
                                            free();
                                            return 0;
                                        }
                                        *((uint32 *)text_2 + 4) =
                                            upload_picture_pixels(*((uint32 *)text_2 + 4), malloc_2, value_2, value_1);
                                        goto LABEL_24;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return register_vise_image_2;
}

// Returns whether a registered picture name exists.
int64 PC_CALL find_vise_image(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int64 value_2;

    if (arg_2) {
        value_1 = 7;
        if ((uint8)is_on_script_thread()) {
            value_2 = 0;
            while (*(uint64 *)&vise_data_3afd60[value_2] != arg_2) {
                value_2 += 288;
                if (value_2 == 18432)
                    return 6;
            }
            free();
            value_1 = 0;
            memset();
        }
    } else {
        return 1;
    }
    return value_1;
}

// Forwards only when the string is not empty.
int64 check_vise_name_nonempty(int64 arg_1, int64 arg_2, uint8 *pointer_1) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (pointer_1 && *pointer_1)
        return get_vise_name_hash(value_1, pointer_1);
    else
        return 0;
}

// Returns the hash of a string.
int64 PC_CALL get_vise_name_hash(int64 arg_1, int64 arg_2) {
    return hash_string_64(arg_2);
}

// Copies the stored string of a registered picture.
int64 PC_CALL get_vise_image_name(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1;
    int64 value_2;

    value_1 = 1;
    if (arg_3 && (uint32)arg_4) {
        value_2 = 20;
        while (!arg_2 || *(uint64 *)&vise_data_3afd60[value_2 - 20] != arg_2) {
            value_2 += 288;
            if (value_2 == 18452) {
                *(uint8 *)arg_3 = 0;
                return 3;
            }
        }
        *(uint8 *)arg_3 = 0;
        if (!vise_data_3afd60[value_2])
            return 3;
        if (strlen() < (uint64)(uint32)arg_4) {
            copy_string_bounded_import();
            return 0;
        }
    }
    return value_1;
}

extern _UNKNOWN inside_9a86d;

// Opens a phone screen only when an output pointer is given. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 open_vise_phone_screen_if_set(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!arg_3)
        continue_at(inside_9a86d);
    return open_vise_phone_screen(value_1, arg_3);
}

// Opens a phone screen and returns its id.
int64 PC_CALL open_vise_phone_screen(int64 arg_1, int64 arg_2) {
    int64 value_1;
    char *text_1;
    int64 (*value_2)(char *, int64, int64, int64);

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (vise_byte_3b45e8 == 1) {
        value_2 = (int64 (*)(char *, int64, int64, int64))vise_long_3b45e0;
    } else {
        text_1 = aPhonescreenope;
        value_2 = (int64 (*)(char *, int64, int64, int64))find_script_api_function(aPhonescreenope);
        vise_long_3b45e0 = (int64)value_2;
        vise_byte_3b45e8 = 1;
    }
    *(uint32 *)arg_2 = value_2(text_1, value_1, arg_2, arg_1);
    return 0;
}

// Adds an app to the in game phone.
int64 PC_CALL add_vise_phone_app(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, hash_name_lowercase_2, hash_name_lowercase_4, hash_name_lowercase_5;
    char is_valid_optional_text_2;
    int64 string_append_cstring_2, value_2, i, vise_image_data;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    uint8 *pointer_1;
    char *hash_name_lowercase_3;
    uint8 *pointer_2;
    uint32 (*value_3)(void);
    int64 buffer_1[2];
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint32 *pointer_5;

    if (!vise_byte_3b45f8) {
        vise_long_3b45f0 = (int64 (*)(uint64, uint64, uint64, uint64))find_script_api_function(aPhoneappadd);
        vise_byte_3b45f8 = 1;
    }
    if (!vise_byte_3b4608) {
        vise_long_3b4600 = (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_script_api_function(aEventsubscribe);
        vise_byte_3b4608 = 1;
    }
    value_1 = 1;
    if (pointer_5) {
        pointer_4 = (uint8 *)arg_3;
        if ((uint8)is_valid_optional_text(arg_2, 0)) {
            is_valid_optional_text_2 = is_valid_optional_text(pointer_4, 1);
            if (arg_4) {
                if (is_valid_optional_text_2) {
                    value_1 = 7;
                    if ((uint8)is_on_script_thread()) {
                        *pointer_5 = 0;
                        hash_name_lowercase_2 = hash_name_lowercase((uint8 *)arg_2);
                        string_assign_from_cstring(buffer_1, arg_2);
                        string_append_cstring_2 = string_append_cstring(buffer_1, aViseApp);
                        pointer_3 = *(uint8 **)(string_append_cstring_2 + 16);
                        wide_1 = *(uint128 *)string_append_cstring_2;
                        *(uint128 *)string_append_cstring_2 = 0;
                        AT(uint64, string_append_cstring_2, 16) = 0;
                        if ((wide_1 & 1) != 0)
                            pointer_1 = pointer_3;
                        else
                            pointer_1 = (uint8 *)&wide_1 + 1;
                        hash_name_lowercase_5 = hash_name_lowercase(pointer_1);
                        if ((wide_1 & 1) != 0)
                            operator_delete();
                        if ((buffer_1[0] & 1) != 0)
                            operator_delete();
                        hash_name_lowercase_3 = 0;
                        value_2 = 0;
                        while (!hash_name_lowercase_2 || *(uint32 *)((char *)&data_3b4610 + value_2) != hash_name_lowercase_2) {
                            value_2 += 12;
                            if (value_2 == 168)
                                goto LABEL_23;
                        }
                        hash_name_lowercase_3 = (char *)&data_3b4610 + value_2;
                    LABEL_23:
                        for (i = 0; i != 168; i += 12) {
                            if (!hash_name_lowercase_3) {
                                hash_name_lowercase_3 = (char *)&data_3b4610 + i;
                                if (*(uint32 *)((char *)&data_3b4610 + i))
                                    hash_name_lowercase_3 = 0;
                            }
                        }
                        vise_image_data = get_vise_image_data(arg_4);
                        value_1 = 5;
                        if (hash_name_lowercase_3 && vise_image_data &&
                            (uint32)vise_long_3b45f0(arg_4, aViseApp, vise_image_data, hash_name_lowercase_2)) {
                            if (!vise_int_3b460c)
                                vise_int_3b460c = vise_long_3b4600(arg_4, aViseApp, aPhoneSelect, 0, inside_9c5ae, 0);
                            *(uint32 *)hash_name_lowercase_3 = hash_name_lowercase_2;
                            hash_name_lowercase_4 = hash_name_lowercase_5;
                            AT(uint64, hash_name_lowercase_3, 4) = hash_name_lowercase_5;
                            pointer_2 = pointer_4;
                            if (!pointer_4 || !*pointer_4)
                                pointer_2 = (uint8 *)arg_2;
                            if ((uint8)request_game_texture(hash_name_lowercase_4, pointer_2, 1u))
                                set_phone_app_value(hash_name_lowercase_2, hash_name_lowercase_4);
                            *pointer_5 = hash_name_lowercase_2;
                            if (vise_byte_3b45e8 == 1) {
                                value_3 = (uint32 (*)(void))vise_long_3b45e0;
                            } else {
                                value_3 = (uint32 (*)(void))find_script_api_function(aPhonescreenope);
                                vise_long_3b45e0 = (int64)value_3;
                                vise_byte_3b45e8 = 1;
                            }
                            value_1 = 7;
                            if (value_3())
                                return 0;
                        }
                    }
                }
            }
        }
    }
    return value_1;
}

// Removes a phone app.
int64 PC_CALL remove_vise_phone_app(int64 arg_1, int64 arg_2) {
    int64 value_1, value_4, value_5;
    uint32 value_2, value_3;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_4 = 0;
    value_2 = arg_2;
    if (!vise_byte_3b46c0) {
        text_1 = aPhoneappremove;
        vise_long_3b46b8 = (int64 (*)(uint64, uint64, uint64, uint64))find_script_api_function(aPhoneappremove);
        vise_byte_3b46c0 = 1;
    }
    if (value_2) {
        value_3 = 7;
        if ((uint8)is_on_script_thread()) {
            value_5 = 0;
            while (*(uint32 *)((char *)&data_3b4610 + value_5) != value_2) {
                value_5 += 12;
                if (value_5 == 168)
                    return 6;
            }
            vise_long_3b46b8(text_1, value_1, value_4, value_2);
            release_game_texture(*(uint32 *)((char *)&data_3b4610 + value_5 + 4));
            *(uint64 *)((char *)&data_3b4610 + value_5) = 0;
            *(uint32 *)((char *)&data_3b4610 + value_5 + 8) = 0;
            return 0;
        }
    } else {
        return 1;
    }
    return value_3;
}

// Returns a phone app that was opened and counts it down.
int64 PC_CALL take_vise_phone_app_press(int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1, value_4, value_5;
    uint32 value_2;
    int64 value_3, value_6;

    if (!arg_3)
        return 1;
    value_1 = arg_2;
    value_2 = 7;
    if ((uint8)is_on_script_thread()) {
        *(uint32 *)arg_3 = 0;
        value_3 = 8;
        while (1) {
            value_4 = *(uint32 *)((char *)&data_3b4610 + value_3 - 8);
            if (value_4) {
                value_5 = *(uint32 *)((char *)&data_3b4610 + value_3);
                if (value_5) {
                    if (value_4 == value_1 || value_1 == 0)
                        break;
                }
            }
            value_3 += 12;
            if (value_3 == 176) {
                if (value_1) {
                    value_2 = 0;
                    value_6 = 0;
                    while (*(uint32 *)((char *)&data_3b4610 + value_6) != value_1) {
                        value_6 += 12;
                        if (value_6 == 168)
                            return 6;
                    }
                    return value_2;
                }
                return 0;
            }
        }
        *(uint32 *)((char *)&data_3b4610 + value_3) = value_5 - 1;
        *(uint32 *)arg_3 = value_4;
        return 0;
    }
    return value_2;
}

// Sets or clears a phone app's badge.
int64 PC_CALL set_vise_phone_app_badge(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_5;
    int value_2;
    uint32 value_3, value_4;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = arg_3;
    value_3 = arg_2;
    if (!vise_byte_3b46d0) {
        text_1 = aPhoneappbadge;
        vise_long_3b46c8 = (int64 (*)(uint64, uint64, uint64, uint64))find_script_api_function(aPhoneappbadge);
        vise_byte_3b46d0 = 1;
    }
    if (value_3) {
        value_4 = 7;
        if ((uint8)is_on_script_thread()) {
            value_5 = 0;
            while (*(uint32 *)((char *)&data_3b4610 + value_5) != value_3) {
                value_5 += 12;
                if (value_5 == 168)
                    return 6;
            }
            value_4 = 6;
            if ((uint32)vise_long_3b46c8(text_1, value_1, value_2 != 0, value_3))
                return 0;
        }
    } else {
        return 1;
    }
    return value_4;
}

extern _UNKNOWN inside_9afdc;

// Probably: forwards only when all output pointers are set. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 check_vise_layout_outputs(int arg_1, int arg_2, int64 arg_3, int arg_4, int64 arg_5, int64 arg_6) {
    double amount_1, amount_2;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    amount_2 = 0;
    if (!arg_3 || !arg_5 || !arg_6)
        continue_at(inside_9afdc);
    return get_vise_layout_values(*(int64 *)&arg_1, *(int64 *)&arg_2, (uint32 *)arg_3, *(int64 *)&arg_4, (uint32 *)arg_5, (uint32 *)arg_6,
                                  amount_1, amount_2);
}

// Probably: returns four stored floats.
int64 get_vise_layout_values(int64 arg_1, int64 arg_2, uint32 *pointer_1, int64 arg_3, uint32 *pointer_2, uint32 *pointer_3,
                             double amount_1, double amount_2) {
    float amount_3;
    int64 result;
    uint32 *pointer_4;

    if (pointer_4) {
        *pointer_1 = vise_int_3b46e0;
        *pointer_2 = vise_int_3b46f0;
        amount_3 = *(float *)&vise_int_3b46f8;
        *pointer_3 = vise_int_3b46f8;
        *pointer_4 = vise_int_3b4700;
        result = 7;
        if (amount_3 > 0.0)
            return 0;
    }
    return result;
}

extern _UNKNOWN inside_9b059;

// Probably: rejects numbers that are not finite before storing. Careful: it goes on inside of another function,
// and this C does not show what it hands over; the ELF uses the exact code.
int64 check_vise_layout_values(int arg_1, int arg_2, int arg_3, int arg_4, int arg_5, int arg_6, double amount_1, float amount_2,
                               float amount_3, float amount_4) {
    double amount_5, amount_6, amount_7, amount_8;
    int value_1;

    // Never set in the original either: leftovers of the registers.
    amount_5 = 0;
    amount_6 = 0;
    amount_7 = 0;
    if ((float)(amount_2 - amount_2) != 0.0 || (float)(amount_3 - amount_3) != 0.0 ||
        (HIGH32(amount_8) = value_1, (float)(amount_4 - amount_4) != 0.0))
        continue_at(inside_9b059);
    *(float *)&amount_8 = amount_4 - amount_4;
    return set_vise_layout_values(amount_8, amount_2, amount_3, amount_4, 0.0, amount_5, amount_6, amount_7, *(int64 *)&arg_1,
                                  *(int64 *)&arg_2, *(int64 *)&arg_3, *(int64 *)&arg_4, *(int64 *)&arg_5, *(int64 *)&arg_6);
}

// Probably: stores four floats.
int64 set_vise_layout_values(double amount_1, float amount_2, float amount_3, float amount_4, float amount_5, double amount_6,
                             double amount_7, double amount_8, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5,
                             int64 arg_6) {
    int64 result;
    float a9a;

    if (amount_5 < a9a && amount_4 > 0.0 && (float)(a9a - a9a) == 0.0) {
        vise_int_3b46e0 = LOW32(amount_2);
        vise_int_3b46f0 = LOW32(amount_3);
        vise_int_3b46f8 = LOW32(amount_4);
        vise_int_3b4700 = LOW32(a9a);
        return 0;
    }
    return result;
}

// Registers a vise: prefixed event and counts its users.
int64 PC_CALL subscribe_vise_game_event(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, hash_name_lowercase_2, hash_name_lowercase_4;
    int64 string_append_cstring_2, i, j;
    int value_2;
    bool request_game_texture_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    uint8 *pointer_1;
    char *hash_name_lowercase_3;
    int64 buffer_1[2];
    uint8 *pointer_2;

    value_1 = 1;
    if (arg_3) {
        if ((uint8)is_valid_optional_text(arg_2, 0)) {
            value_1 = 7;
            if ((uint8)is_on_script_thread()) {
                string_assign_from_cstring(buffer_1, aVise);
                string_append_cstring_2 = string_append_cstring(buffer_1, arg_2);
                pointer_2 = *(uint8 **)(string_append_cstring_2 + 16);
                wide_1 = *(uint128 *)string_append_cstring_2;
                *(uint128 *)string_append_cstring_2 = 0;
                AT(uint64, string_append_cstring_2, 16) = 0;
                if ((wide_1 & 1) != 0)
                    pointer_1 = pointer_2;
                else
                    pointer_1 = (uint8 *)&wide_1 + 1;
                hash_name_lowercase_2 = hash_name_lowercase(pointer_1);
                if ((wide_1 & 1) != 0)
                    operator_delete();
                if ((buffer_1[0] & 1) != 0)
                    operator_delete();
                hash_name_lowercase_3 = 0;
                for (i = 0; i != 4096; i += 8) {
                    if (*(uint32 *)((char *)&vise_data_3b4710 + i) == hash_name_lowercase_2)
                        hash_name_lowercase_3 = (char *)&vise_data_3b4710 + i;
                }
                for (j = 0; j != 4096; j += 8) {
                    if (!hash_name_lowercase_3) {
                        hash_name_lowercase_3 = (char *)&vise_data_3b4710 + j;
                        if (*(uint32 *)((char *)&vise_data_3b4710 + j))
                            hash_name_lowercase_3 = 0;
                    }
                }
                value_1 = 5;
                if (!hash_name_lowercase_3) {
                    hash_name_lowercase_4 = 0;
                    goto LABEL_26;
                }
                value_2 = *((uint32 *)hash_name_lowercase_3 + 1);
                if (!value_2) {
                    request_game_texture_2 = (uint8)request_game_texture(hash_name_lowercase_2, arg_2, 0) == 0;
                    hash_name_lowercase_4 = 0;
                    if (request_game_texture_2) {
                    LABEL_26:
                        *(uint32 *)arg_3 = hash_name_lowercase_4;
                        return value_1;
                    }
                    value_2 = *((uint32 *)hash_name_lowercase_3 + 1);
                }
                *(uint32 *)hash_name_lowercase_3 = hash_name_lowercase_2;
                *((uint32 *)hash_name_lowercase_3 + 1) = value_2 + 1;
                value_1 = 0;
                hash_name_lowercase_4 = hash_name_lowercase_2;
                goto LABEL_26;
            }
        }
    }
    return value_1;
}

// Lowers an event's use count and frees it at zero.
int64 PC_CALL release_vise_game_event(int64 arg_1, int64 arg_2) {
    int hash_name_lowercase_2;
    uint32 value_1;
    int64 value_2;

    if ((uint32)arg_2) {
        hash_name_lowercase_2 = arg_2;
        value_1 = 7;
        if ((uint8)is_on_script_thread()) {
            value_2 = 0;
            while (*(uint32 *)((char *)&vise_data_3b4710 + value_2) != hash_name_lowercase_2) {
                value_2 += 8;
                if (value_2 == 4096)
                    return 6;
            }
            value_1 = 0;
            if ((*(uint32 *)((char *)&vise_data_3b4710 + value_2 + 4))-- == 1) {
                release_game_texture(hash_name_lowercase_2);
                *(uint64 *)((char *)&vise_data_3b4710 + value_2) = 0;
            }
        }
    } else {
        return 1;
    }
    return value_1;
}

// Finds a free label slot and sets a text for an id.
int64 PC_CALL add_vise_text_label(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, value_2;
    int64 value_3;
    void *pointer_1;
    uint8 *label;

    value_1 = 1;
    if ((uint32)arg_2) {
        value_2 = arg_2;
        if ((uint8)is_valid_optional_text(arg_3, 0)) {
            value_1 = 7;
            if ((uint8)is_on_script_thread()) {
                value_3 = 0;
                pointer_1 = &vise_data_3b5710;
                do {
                    if (*(uint32 *)((char *)&vise_data_3b5710 + value_3) == value_2)
                        return set_vise_text_label(pointer_1, value_2, arg_3);
                    value_3 += 4;
                } while (value_3 != 2048);
                label = (uint8 *)get_label_for_hash(value_2);
                if (!label)
                    return set_vise_text_label(pointer_1, value_2, arg_3);
                value_1 = 1;
                if (!*label)
                    return set_vise_text_label(pointer_1, value_2, arg_3);
            }
        }
    }
    return value_1;
}

// Remembers a label id and sets its game text.
int64 PC_CALL set_vise_text_label(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, hash_name_lowercase_2;
    int64 value_2, value_3;

    value_1 = 1;
    if ((uint32)arg_2) {
        hash_name_lowercase_2 = arg_2;
        if ((uint8)is_valid_optional_text(arg_3, 0)) {
            value_1 = 7;
            if ((uint8)is_on_script_thread()) {
                value_2 = 0;
                while (*(uint32 *)((char *)&vise_data_3b5710 + value_2) != hash_name_lowercase_2) {
                    value_2 += 4;
                    if (value_2 == 2048) {
                        value_3 = 0;
                        while (*(uint32 *)((char *)&vise_data_3b5710 + value_3)) {
                            value_3 += 4;
                            if (value_3 == 2048)
                                return 5;
                        }
                        *(uint32 *)((char *)&vise_data_3b5710 + value_3) = hash_name_lowercase_2;
                        return 5 * ((uint8)request_game_texture(hash_name_lowercase_2, arg_3, 0) ^ 1u);
                    }
                }
                return 5 * ((uint8)request_game_texture(hash_name_lowercase_2, arg_3, 0) ^ 1u);
            }
        }
    }
    return value_1;
}

// Forgets a label id.
int64 PC_CALL remove_vise_text_label(int64 arg_1, int64 arg_2) {
    int hash_name_lowercase_2;
    uint32 value_1;
    int64 value_2;

    if ((uint32)arg_2) {
        hash_name_lowercase_2 = arg_2;
        value_1 = 7;
        if ((uint8)is_on_script_thread()) {
            value_2 = 0;
            while (*(uint32 *)((char *)&vise_data_3b5710 + value_2) != hash_name_lowercase_2) {
                value_2 += 4;
                if (value_2 == 2048)
                    return 6;
            }
            release_game_texture(hash_name_lowercase_2);
            *(uint32 *)((char *)&vise_data_3b5710 + value_2) = 0;
            return 0;
        }
    } else {
        return 1;
    }
    return value_1;
}

// Probably: returns a boolean obtained from one helper.
int64 PC_CALL get_vise_game_flag(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    bool game_name_flag;
    char value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;

    if (arg_2) {
        value_1 = 7;
        if ((uint8)is_on_script_thread()) {
            value_2 = 0;
            game_name_flag = read_game_name_flag(&value_2);
            *(uint32 *)arg_2 = value_2 != 0;
            return 3 * !game_name_flag;
        }
    } else {
        return 1;
    }
    return value_1;
}

extern _UNKNOWN inside_9b881;

// Fills the time structure only when a pointer is given. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 get_vise_time_if_set(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!arg_3)
        continue_at(inside_9b881);
    get_vise_time_info(value_1, arg_3);
    return result;
}

// Probably: fills a 28 byte structure with a tick value and constants.
void PC_CALL get_vise_time_info(int64 arg_1, int64 arg_2) {
    uint32 game_tick_time;

    if (*(uint32 *)arg_2 >= 0x1Cu) {
        game_tick_time = get_game_tick_time();
        *(uint32 *)arg_2 = 28;
        AT(uint32, arg_2, 4) = game_tick_time >> 4;
        AT(uint128, arg_2, 8) = vise_block_16be20;
        AT(uint32, arg_2, 24) = 0;
    }
}

// Creates up to eight stored groups of button prompts.
int64 create_prompt_group(const char *text_1, int64 arg_1, uint32 arg_2, int arg_3, int *pointer_1) {
    int64 i, result, value_3, value_5, value_6, value_7;
    int value_1, value_2, value_4;
    char *text_2;
    char *text_3;
    void *pointer_2;
    void *pointer_3;
    uint8 buffer_1[520];
    int *pointer_4;
    const char *text_4;

    value_6 = arg_1;
    text_4 = text_1;
    if (vise_byte_3afc28 != 1) {
        vise_long_3afc20 = (int64 (*)(uint64, uint64, uint64, uint64))find_script_api_function(aHudpromptfor);
        vise_byte_3afc28 = 1;
    }
    text_2 = 0;
    for (i = 0; i != 256; i += 32) {
        text_3 = text_2;
        text_2 = &vise_data_3afc30[i];
        if (text_3)
            text_2 = text_3;
        if (*(uint32 *)&vise_data_3afc30[i])
            text_2 = text_3;
    }
    result = 5;
    if (text_2) {
        value_1 = vise_int_3afd30++;
        value_2 = value_1 + 1073741825;
        *(uint32 *)text_2 = value_2;
        *((uint32 *)text_2 + 1) = arg_3;
        AT(uint128, text_2, 8) = 0;
        *((uint32 *)text_2 + 6) = 0;
        text_2[28] = arg_3 != 0;
        if (arg_2) {
            pointer_4 = pointer_1;
            pointer_2 = &data_15b0c2;
            value_7 = 4LL * arg_2;
            value_3 = 0;
            while (1) {
                pointer_3 = pointer_2;
                measure_text_length_import();
                value_4 = vise_long_3afc20(buffer_1, 512, *(uint32 *)((char *)&vise_data_16c260 + value_3), buffer_1);
                if (!value_4)
                    break;
                value_5 = *((uint32 *)text_2 + 6);
                *((uint32 *)text_2 + 6) = value_5 + 1;
                *(uint32 *)&text_2[4 * value_5 + 8] = value_4;
                value_3 += 4;
                pointer_2 = pointer_3;
                if (value_7 == value_3) {
                    value_2 = *(uint32 *)text_2;
                    pointer_1 = pointer_4;
                    goto LABEL_15;
                }
            }
            destroy_prompt_group(text_2);
            return 5;
        } else {
        LABEL_15:
            *pointer_1 = value_2;
            return 0;
        }
    }
    return result;
}

// Creates the texture of a registered picture when first needed.
int64 get_vise_image_texture(int64 arg_1) {
    int64 value_1, value_2, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!vise_byte_3afd50) {
        vise_long_3afd48 = (int64 (*)(uint64, uint64, uint64, uint64))find_script_api_function(aCreatetexture);
        vise_byte_3afd50 = 1;
    }
    value_2 = 20;
    while (!arg_1 || *(uint64 *)&vise_data_3afd60[value_2 - 20] != arg_1) {
        value_2 += 288;
        if (value_2 == 18452)
            return 0xFFFFFFFFLL;
    }
    result = *(uint32 *)&vise_data_3afd60[value_2 - 4];
    if ((int)result < 0) {
        if (vise_data_3afd60[value_2]) {
            result = vise_long_3afd48(vise_data_3afd60, value_2, value_1, &vise_data_3afd60[value_2]);
            *(uint32 *)&vise_data_3afd60[value_2 - 4] = result;
        }
    }
    return result;
}

// Deletes all prompts of a group and clears it.
int64 destroy_prompt_group(char *text_1) {
    int64 value_1, result;
    uint64 value_2;
    char *text_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    text_2 = text_1;
    if (!vise_byte_3afd40) {
        text_1 = aHudpromptdelet;
        vise_long_3afd38 = (int64 (*)(uint64, uint64, uint64, uint64))find_script_api_function(aHudpromptdelet);
        vise_byte_3afd40 = 1;
    }
    if (*((uint32 *)text_2 + 6)) {
        value_2 = 0;
        do {
            vise_long_3afd38(text_1, value_2, value_1, *(uint32 *)&text_2[4 * value_2 + 8]);
            ++value_2;
        } while (value_2 < *((uint32 *)text_2 + 6));
    }
    LOW8(result) = remove_hud_message_by_id(*((uint32 *)text_2 + 1));
    *(uint128 *)text_2 = 0;
    *((uint128 *)text_2 + 1) = 0;
    return result;
}

// Returns the number of the pressed prompt in a group.
int64 get_group_pressed_index(char *text_1) {
    int64 value_1, value_2, value_3;
    uint32 value_4;
    char *text_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    text_2 = text_1;
    if (!vise_byte_3b4568) {
        text_1 = aHudpromptpress;
        vise_long_3b4560 = (int64 (*)(uint64, uint64, uint64, uint64))find_script_api_function(aHudpromptpress);
        vise_byte_3b4568 = 1;
    }
    if (*((uint32 *)text_2 + 6)) {
        value_3 = 0;
        while (!(uint32)vise_long_3b4560(text_1, value_2, value_1, *(uint32 *)&text_2[4 * value_3 + 8])) {
            if (++value_3 >= (uint64) * ((uint32 *)text_2 + 6))
                goto LABEL_7;
        }
        destroy_prompt_group(text_2);
        return (uint32)(value_3 + 1);
    } else {
    LABEL_7:
        value_4 = 0;
        if (text_2[28] && !is_hud_message_present(*((uint32 *)text_2 + 1)))
            destroy_prompt_group(text_2);
    }
    return value_4;
}

// Loads a registered picture's resource once and returns it.
int64 get_vise_image_data(int64 arg_1) {
    int64 result, value_1;

    result = arg_1;
    value_1 = 0;
    while (!arg_1 || *(uint64 *)((char *)&vise_data_3afd60 + value_1) != arg_1) {
        value_1 += 288;
        if (value_1 == 18432)
            return result;
    }
    result = *(uint64 *)((char *)&vise_data_3afd60 + value_1 + 8);
    if (!result) {
        result =
            load_packed_picture_table(*(uint64 *)((char *)&vise_data_3afd60 + value_1 + 280), (void (*)(void))yield_if_running_too_long);
        *(uint64 *)((char *)&vise_data_3afd60 + value_1 + 8) = result;
    }
    return result;
}

// Stores picture data under a name in a table of 64.
int64 register_vise_image(int64 hash_string, uint8 *pointer_1, int64 arg_1, uint32 arg_2, int arg_3, int64 *pointer_2) {
    int64 value_1, i, value_4, value_7, value_11, value_17, hash_string_2, value_23, value_24, value_25, value_28, value_29, hash_string_3;
    uint32 value_2, value_3, value_5, value_8, value_9, value_12, value_14, value_15, value_20, value_30, value_32, value_33;
    int value_6, value_31, value_34;
    uint64 value_10, value_13, value_16, value_18, value_19, value_21, value_22, value_26, value_27, malloc_2;
    Vec128 vector_1, vector_2;
    char *text_1;
    uint8 *pointer_3;
    int64 *pointer_4;
    char *text_2;

    text_1 = 0;
    value_1 = 0;
    while (!hash_string || *(uint64 *)((char *)&vise_data_3afd60 + value_1) != hash_string) {
        value_1 += 288;
        if (value_1 == 18432)
            goto LABEL_7;
    }
    text_1 = (char *)&vise_data_3afd60 + value_1;
LABEL_7:
    for (i = 0; i != 18432; i += 288) {
        if (!text_1) {
            text_1 = (char *)&vise_data_3afd60 + i;
            if (*(uint64 *)((char *)&vise_data_3afd60 + i))
                text_1 = 0;
        }
    }
    value_2 = 5;
    if (text_1) {
        value_33 = arg_2;
        value_34 = arg_3;
        malloc_2 = malloc((int64)0x10000LL);
        if (malloc_2) {
            text_2 = text_1;
            hash_string_3 = hash_string;
            pointer_4 = pointer_2;
            value_3 = value_33;
            value_29 = value_33;
            value_23 = 4LL * value_33;
            value_4 = 0;
            value_5 = 0;
            value_6 = value_34;
            do {
                value_7 = value_4;
                value_32 = value_5;
                value_27 = value_5 >> 7;
                value_8 = (uint32)(value_6 * value_4) >> 7;
                value_28 = value_4 + 1;
                value_9 = (uint32)(value_6 * (value_4 + 1)) >> 7;
                value_10 = value_8 + 1;
                if (value_9 > value_8)
                    value_10 = value_9;
                value_22 = value_10;
                value_31 = value_10 - value_8;
                value_26 = malloc_2 + (value_7 << 9);
                value_11 = 0;
                value_12 = 0;
                do {
                    value_30 = value_12;
                    value_13 = value_12 >> 7;
                    value_14 = (value_3 * (uint32)value_11) >> 7;
                    value_24 = value_11;
                    value_25 = value_11 + 1;
                    value_15 = (value_3 * ((uint32)value_11 + 1)) >> 7;
                    value_16 = value_14 + 1;
                    if (value_15 > value_14)
                        value_16 = value_15;
                    value_21 = value_13;
                    value_17 = arg_1 + 4 * (value_13 + value_27 * value_29);
                    vector_1 = AS(Vec128, 0);
                    value_18 = value_27;
                    do {
                        pointer_3 = (uint8 *)value_17;
                        value_19 = value_21;
                        do {
                            vector_2 = vector_1;
                            vector_2 = mm_add_epi32(mm_load_si128(&vector_2),
                                                    mm_cvtepu8_epi32(mm_cvtsi32_si128(premultiply_pixel_color(pointer_3))));
                            vector_1 = mm_load_si128(&vector_2);
                            ++value_19;
                            pointer_3 += 4;
                        } while (value_19 < value_16);
                        ++value_18;
                        value_17 += value_23;
                    } while (value_18 < value_22);
                    value_20 = value_31 * (value_16 - value_14);
                    *(uint32 *)(value_26 + 4 * value_24) = ((((value_20 >> 1) + mm_extract_epi32(vector_1, 3)) / value_20) << 24) |
                                                           ((((value_20 >> 1) + mm_extract_epi32(vector_1, 2)) / value_20) << 16) |
                                                           ((((value_20 >> 1) + mm_extract_epi32(vector_1, 1)) / value_20) << 8) |
                                                           (((value_20 >> 1) + mm_cvtsi128_si32(vector_1)) / value_20);
                    value_3 = value_33;
                    value_12 = value_33 + value_30;
                    value_11 = value_25;
                } while (value_25 != 128);
                value_6 = value_34;
                value_5 = value_34 + value_32;
                value_4 = value_28;
            } while (value_28 != 128);
            if (!*(uint64 *)text_2 || *pointer_1 || text_2[20] || *((int *)text_2 + 4) < 0) {
                free();
                memset();
                hash_string_2 = hash_string_3;
                *(uint64 *)text_2 = hash_string_3;
                *((uint64 *)text_2 + 1) = 0;
                *((uint32 *)text_2 + 4) = -1;
                memcpy_import();
                *((uint64 *)text_2 + 35) = malloc_2;
                copy_string_bounded_import();
            } else {
                free();
                *((uint64 *)text_2 + 35) = malloc_2;
                *((uint64 *)text_2 + 1) = 0;
                hash_string_2 = hash_string_3;
            }
            *pointer_4 = hash_string_2;
            return 0;
        }
    }
    return value_2;
}

// Forwards names of at least seven bytes to the built-in lookup.
int64 resolve_builtin_name_checked(int64 arg_1, uint64 arg_2) {
    if (arg_2 >= 7)
        return resolve_vise_builtin(arg_1, arg_2);
    else
        return 0;
}

// Maps a VISE:: name to a built-in function id.
int64 resolve_vise_builtin(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_3, value_4;
    int64 *pointer_1;

    if (!(*(uint32 *)arg_1 ^ 0x45534956 | AT(uint16, arg_1, 4) ^ 0x3A3A)) {
        value_1 = arg_2 - 6;
        value_2 = 0;
        while (strlen() != value_1 || (uint32)strncasecmp()) {
            value_2 += 32;
            if (value_2 == 416) {
                value_3 = vise_data_1bb3c8;
                if ((int)vise_data_1bb3c8 > 0) {
                    pointer_1 = (int64 *)&vise_data_1ed5f0;
                    while (strlen() != value_1 || (uint32)strncasecmp()) {
                        pointer_1 += 3;
                        if (!--value_3)
                            return 0;
                    }
                    if ((uint8)are_bone_overrides_available())
                        return *pointer_1;
                }
                return 0;
            }
        }
        pointer_1 = (int64 *)((char *)&vise_data_1ed450 + value_2);
        value_4 = *(uint64 *)((char *)&vise_data_1ed450 + value_2 + 24);
        if (!value_4 || find_script_api_function(value_4))
            return *pointer_1;
    }
    return 0;
}

// Runs the built-in function behind an id.
bool call_vise_builtin(int64 (*pointer_1)(int64, int64, uint64), int64 arg_1, uint32 *pointer_2) {
    int64 i, value_1;
    uint64 value_3;
    int value_4;
    int64 (**value_2)(int64, int64, uint64);

    for (i = 24; i != 440; i += 32) {
        if (*(int64(**)(int64, int64, uint64))((char *)&vise_data_1ed450 + i - 24) == pointer_1) {
            value_1 = *(uint64 *)((char *)&vise_data_1ed450 + i);
            if (!value_1 || find_script_api_function(value_1)) {
                value_4 = (*(int64(**)(int64))((char *)&vise_data_1ed450 + i - 8))(arg_1);
                goto LABEL_14;
            }
        }
    }
    if ((int)vise_data_1bb3c8 <= 0)
        return 0;
    value_2 = (int64(**)(int64, int64, uint64)) & data_1ed600;
    value_3 = 0;
    while (*(value_2 - 2) != pointer_1) {
        ++value_3;
        value_2 += 3;
        if (vise_data_1bb3c8 == value_3)
            return vise_data_1bb3c8 > value_3;
    }
    value_4 = (*value_2)(arg_1, arg_1, value_3);
LABEL_14:
    *pointer_2 = value_4;
    return 1;
}

// Built-in that queues a ped spawn and marks it pending.
void start_ped_creation(int64 arg_1, int64 arg_2, int64 arg_3, int arg_4, double amount_1, double amount_2) {
    uint64 value_1;
    int32 value_2;
    uint32 queue_spawn_request_2;
    int128 wide_1, wide_2;
    Vec256 vector_1;

    value_1 = AT(uint64, arg_1, 16);
    if (value_1) {
        wide_2 = 0;
        *(uint128 *)&vector_1.m256i_u64[2] = 0;
        wide_1 = 0;
        *(uint128 *)vector_1.m256i_i8 = value_1;
        *(uint128 *)&vector_1.m256i_u64[1] = AT(uint128, arg_1, 24);
        value_2 = 0;
        if (arg_4 != 3)
            value_2 = AT(uint32, arg_1, 40);
        vector_1.m256i_i32[6] = value_2;
        if (AS_FLOAT(vector_1.m256i_i32[2] & block_16bde0) != *(float *)&int_16c7dc &&
            AS_FLOAT(vector_1.m256i_i32[3] & block_16bde0) != *(float *)&int_16c7dc &&
            AS_FLOAT(value_2 & block_16bde0) != *(float *)&int_16c7dc &&
            AS_FLOAT(vector_1.m256i_i32[4] & block_16bde0) != *(float *)&int_16c7dc) {
            queue_spawn_request_2 = queue_spawn_request(&wide_1);
            AT(uint64, arg_1, 280) = queue_spawn_request_2;
            AT(uint64, arg_1, 272) = queue_spawn_request_2 != 0;
            AT(uint32, arg_1, 8) = 2;
        }
    }
}

// Built-in that returns the ped of a spawn request.
int64 _CREATE_PED_POLL(int64 arg_1) {
    int64 value_1;
    int value_2;

    if (!AT(uint32, arg_1, 4))
        return 1;
    value_1 = 0;
    while (1) {
        value_2 = *(uint32 *)((char *)&data_3b5f20 + value_1);
        if (value_2) {
            if (value_2 == AT(uint32, arg_1, 16))
                break;
        }
        value_1 += 64;
        if (value_1 == 4096)
            goto LABEL_10;
    }
    if (*(uint32 *)((char *)&data_3b5f20 + value_1 + 8) == 2)
        AT(uint128, arg_1, 272) = *(uint128 *)((char *)&data_3b5f20 + value_1 + 48);
LABEL_10:
    AT(uint32, arg_1, 8) = 2;
    return 0;
}

// Probably: built-in that queues a spawn of kind 1.
void start_vehicle_creation(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, double amount_1,
                            double amount_2) {
    uint64 value_1;
    int32 value_2;
    uint32 queue_spawn_request_2;
    int128 wide_1, wide_2;
    Vec256 vector_1;

    value_1 = AT(uint64, arg_1, 16);
    if (value_1) {
        wide_1 = 0;
        wide_2 = 0;
        *(uint128 *)&vector_1.m256i_u64[2] = 0;
        BYTE4(wide_1) = 1;
        *(uint128 *)vector_1.m256i_i8 = value_1;
        *(uint128 *)&vector_1.m256i_u64[1] = AT(uint128, arg_1, 24);
        value_2 = 0;
        if ((uint32)arg_4 != 3)
            value_2 = AT(uint32, arg_1, 40);
        vector_1.m256i_i32[6] = value_2;
        if (AS_FLOAT(vector_1.m256i_i32[2] & block_16bde0) != *(float *)&int_16c7dc &&
            AS_FLOAT(vector_1.m256i_i32[3] & block_16bde0) != *(float *)&int_16c7dc &&
            AS_FLOAT(value_2 & block_16bde0) != *(float *)&int_16c7dc &&
            AS_FLOAT(vector_1.m256i_i32[4] & block_16bde0) != *(float *)&int_16c7dc) {
            queue_spawn_request_2 = queue_spawn_request(&wide_1);
            AT(uint64, arg_1, 280) = queue_spawn_request_2;
            AT(uint64, arg_1, 272) = queue_spawn_request_2 != 0;
            AT(uint32, arg_1, 8) = 2;
        }
    }
}

// Probably: built-in that queues a spawn of kind 2.
void start_object_creation(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    uint64 value_1;
    uint32 queue_spawn_request_2;
    int128 wide_1, wide_2;
    Vec256 vector_1;

    value_1 = AT(uint64, arg_1, 16);
    if (value_1) {
        wide_1 = 0;
        wide_2 = 0;
        *(uint128 *)&vector_1.m256i_u64[2] = 0;
        BYTE4(wide_1) = 2;
        *(uint128 *)vector_1.m256i_i8 = value_1;
        *(uint128 *)&vector_1.m256i_u64[1] = AT(uint128, arg_1, 24);
        if (AS_FLOAT(vector_1.m256i_i32[2] & block_16bde0) != *(float *)&int_16c7dc &&
            AS_FLOAT(vector_1.m256i_i32[3] & block_16bde0) != *(float *)&int_16c7dc &&
            AS_FLOAT(vector_1.m256i_i32[4] & block_16bde0) != *(float *)&int_16c7dc) {
            queue_spawn_request_2 = queue_spawn_request(&wide_1);
            AT(uint64, arg_1, 280) = queue_spawn_request_2;
            AT(uint64, arg_1, 272) = queue_spawn_request_2 != 0;
            AT(uint32, arg_1, 8) = 2;
        }
    }
}

// Built-in that queues an asynchronous spawn and returns its ticket.
void request_ped_spawn_async(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, double amount_1,
                             double amount_2) {
    uint64 value_1;
    int32 value_2;
    int128 wide_1, wide_2;
    Vec256 vector_1;

    value_1 = AT(uint64, arg_1, 16);
    if (value_1) {
        wide_1 = 0;
        wide_2 = 0;
        *(uint128 *)&vector_1.m256i_u64[2] = 0;
        *(uint128 *)vector_1.m256i_i8 = value_1;
        BYTE12(wide_1) = 1;
        *(uint128 *)&vector_1.m256i_u64[1] = AT(uint128, arg_1, 24);
        value_2 = 0;
        if ((uint32)arg_4 != 3)
            value_2 = AT(uint32, arg_1, 40);
        vector_1.m256i_i32[6] = value_2;
        if (AS_FLOAT(vector_1.m256i_i32[2] & block_16bde0) != *(float *)&int_16c7dc &&
            AS_FLOAT(vector_1.m256i_i32[3] & block_16bde0) != *(float *)&int_16c7dc &&
            AS_FLOAT(value_2 & block_16bde0) != *(float *)&int_16c7dc &&
            AS_FLOAT(vector_1.m256i_i32[4] & block_16bde0) != *(float *)&int_16c7dc) {
            AT(uint64, arg_1, 272) = (uint32)queue_spawn_request(&wide_1);
            AT(uint32, arg_1, 8) = 1;
        }
    }
}

// Probably: built-in that queues an asynchronous spawn of kind 1.
void request_vehicle_spawn_async(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, double amount_1,
                                 double amount_2) {
    uint64 value_1;
    int32 value_2;
    int128 wide_1, wide_2;
    Vec256 vector_1;

    value_1 = AT(uint64, arg_1, 16);
    if (value_1) {
        wide_1 = 0;
        wide_2 = 0;
        *(uint128 *)&vector_1.m256i_u64[2] = 0;
        BYTE4(wide_1) = 1;
        *(uint128 *)vector_1.m256i_i8 = value_1;
        BYTE12(wide_1) = 1;
        *(uint128 *)&vector_1.m256i_u64[1] = AT(uint128, arg_1, 24);
        value_2 = 0;
        if ((uint32)arg_4 != 3)
            value_2 = AT(uint32, arg_1, 40);
        vector_1.m256i_i32[6] = value_2;
        if (AS_FLOAT(vector_1.m256i_i32[2] & block_16bde0) != *(float *)&int_16c7dc &&
            AS_FLOAT(vector_1.m256i_i32[3] & block_16bde0) != *(float *)&int_16c7dc &&
            AS_FLOAT(value_2 & block_16bde0) != *(float *)&int_16c7dc &&
            AS_FLOAT(vector_1.m256i_i32[4] & block_16bde0) != *(float *)&int_16c7dc) {
            AT(uint64, arg_1, 272) = (uint32)queue_spawn_request(&wide_1);
            AT(uint32, arg_1, 8) = 1;
        }
    }
}

// Probably: built-in that queues an asynchronous spawn of kind 2.
void request_object_spawn_async(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    uint64 value_1;
    int128 wide_1, wide_2;
    Vec256 vector_1;

    value_1 = AT(uint64, arg_1, 16);
    if (value_1) {
        wide_1 = 0;
        wide_2 = 0;
        *(uint128 *)&vector_1.m256i_u64[2] = 0;
        BYTE4(wide_1) = 2;
        *(uint128 *)vector_1.m256i_i8 = value_1;
        BYTE12(wide_1) = 1;
        *(uint128 *)&vector_1.m256i_u64[1] = AT(uint128, arg_1, 24);
        if (AS_FLOAT(vector_1.m256i_i32[2] & block_16bde0) != *(float *)&int_16c7dc &&
            AS_FLOAT(vector_1.m256i_i32[3] & block_16bde0) != *(float *)&int_16c7dc &&
            AS_FLOAT(vector_1.m256i_i32[4] & block_16bde0) != *(float *)&int_16c7dc) {
            AT(uint64, arg_1, 272) = (uint32)queue_spawn_request(&wide_1);
            AT(uint32, arg_1, 8) = 1;
        }
    }
}

// Built-in that returns the state and result of a spawn request.
int64 _CREATE_RESULT(int64 arg_1) {
    int64 value_1, value_3;
    int value_2;

    if (!AT(uint32, arg_1, 4))
        return 1;
    value_1 = 0;
    while (1) {
        value_2 = *(uint32 *)&data_3b5f20[value_1];
        if (value_2) {
            if (value_2 == AT(uint32, arg_1, 16))
                break;
        }
        value_1 += 64;
        if (value_1 == 4096)
            goto LABEL_11;
    }
    if (!data_3b5f20[value_1 + 12]) {
    LABEL_11:
        AT(uint64, arg_1, 272) = 0;
        goto LABEL_12;
    }
    value_3 = *(int *)&data_3b5f20[value_1 + 8];
    AT(uint64, arg_1, 272) = value_3;
    if (value_3 == 2)
        AT(uint128, arg_1, 280) = *(uint128 *)&data_3b5f20[value_1 + 48];
LABEL_12:
    AT(uint32, arg_1, 8) = 3;
    return 0;
}

// Built-in that frees a spawn request.
int64 _CREATE_RELEASE(int64 arg_1) {
    int64 value_1, value_2;
    int value_3;
    uint128 *pointer_1;

    if (!AT(uint32, arg_1, 4))
        return 1;
    value_1 = 0;
    value_2 = 0;
    while (1) {
        value_3 = *(uint32 *)&data_3b5f20[value_2];
        if (value_3) {
            if (value_3 == AT(uint32, arg_1, 16))
                break;
        }
        value_2 += 64;
        if (value_2 == 4096)
            goto LABEL_14;
    }
    if (data_3b5f20[value_2 + 12]) {
        if (*(uint32 *)&data_3b5f20[value_2 + 8] == 1) {
            data_3b5f20[value_2 + 12] = 0;
        } else {
            pointer_1 = &data_3b5f20[value_2];
            pointer_1[3] = 0;
            pointer_1[2] = 0;
            pointer_1[1] = 0;
            *pointer_1 = 0;
        }
        value_1 = 1;
    } else {
        value_1 = 0;
    }
LABEL_14:
    AT(uint64, arg_1, 272) = value_1;
    AT(uint32, arg_1, 8) = 1;
    return 0;
}

// Built-in that queues giving a weapon to an entity.
void request_give_weapon(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 value_1;
    int128 wide_1, wide_2, wide_3, wide_4;

    if (AT(uint128, arg_1, 16) != 0) {
        value_1 = AT(uint32, arg_1, 32);
        if (AT(uint32, arg_1, 32)) {
            if ((uint32)(AT(uint32, arg_1, 40) - 0x10000) >= 0xFFFF0001) {
                wide_1 = 0;
                wide_2 = 0;
                wide_3 = 0;
                BYTE4(wide_1) = 3;
                *(uint64 *)&wide_2 = value_1;
                wide_4 = AT(uint128, arg_1, 16);
                AT(uint64, arg_1, 272) = (uint32)queue_spawn_request(&wide_1) != 0;
                AT(uint32, arg_1, 8) = 1;
            }
        }
    }
}

// Built-in that shows a subtitle for some time.
int64 _SHOW_SUBTITLE(char *text_1) {
    int64 value_1, result, value_2;
    int value_3;
    char *text_2;

    text_2 = text_1;
    if (!vise_byte_3b6f38) {
        text_1 = aHudsubtitle;
        vise_long_3b6f30 = (int64 (*)(uint64, uint64, uint64))find_script_api_function(aHudsubtitle);
        vise_byte_3b6f38 = 1;
    }
    value_1 = *((uint32 *)text_2 + 1);
    result = 1;
    if ((uint32)value_1 && *((uint64 *)text_2 + 2)) {
        value_2 = 5000;
        if ((uint32)value_1 != 1) {
            value_3 = *((uint32 *)text_2 + 6);
            value_1 = 30000;
            if (value_3 < 30000)
                value_1 = (uint32)value_3;
            if (value_3 > 0)
                value_2 = (uint32)value_1;
        }
        vise_int_3b6f3c = vise_long_3b6f30(text_1, value_1, value_2);
        *((uint64 *)text_2 + 34) = (uint32)vise_int_3b6f3c;
        *((uint32 *)text_2 + 2) = 1;
        return 0;
    }
    return result;
}

// Built-in that clears a subtitle.
int64 _CLEAR_SUBTITLE(char *text_1, int64 arg_1, int64 arg_2) {
    int64 value_1;
    char *text_2;

    text_2 = text_1;
    if (!vise_byte_3b6f48) {
        text_1 = aHudsubtitlecle;
        vise_long_3b6f40 = (int64 (*)(uint64, uint64, uint64, uint64))find_script_api_function(aHudsubtitlecle);
        vise_byte_3b6f48 = 1;
    }
    if (!*((uint32 *)text_2 + 1) || (value_1 = *((uint64 *)text_2 + 2), !(uint32)value_1))
        value_1 = (uint32)vise_int_3b6f3c;
    *((uint64 *)text_2 + 34) = (uint32)vise_long_3b6f40(text_1, arg_1, arg_2, value_1) != 0;
    *((uint32 *)text_2 + 2) = 1;
    return 0;
}

// Builds and returns the ped bone function table.
int64 *get_vise_ped_bone_table(void) {
    if (!(uint32)vise_long_3b6f50) {
        vise_long_3b6f50 = 96;
        vise_long_3b6f58 = (int64)&vise_long_3b6f50;
        vise_long_3b6f60 = (int64)set_ped_bone_table_entry;
        vise_long_3b6f68 = (int64)clear_all_bone_overrides;
        vise_long_3b6f70 = (int64)clear_bone_overrides_by_type;
        vise_long_3b6f78 = (int64)check_bone_ped_if_set;
        vise_long_3b6f80 = (int64)set_ped_bone_table_blended;
        vise_long_3b6f88 = (int64)clear_ped_bone_overrides;
        vise_long_3b6f90 = (int64)clear_ped_bone_override;
        vise_long_3b6f98 = (int64)get_bone_count_if_valid;
        vise_long_3b6fa0 = (int64)reject_bone_batch_call;
        vise_long_3b6fa8 = (int64)apply_ped_bone_transform;
    }
    return &vise_long_3b6f50;
}

// Writes a size when the buffer has at least 16 bytes.
int64 write_weapon_table_size(int64 arg_1, int64 arg_2) {
    if ((uint32)arg_2 >= 0x10)
        return write_capped_size(arg_1, arg_2);
    else
        return 0;
}

// Handles opening, input and drawing of the plugins' script windows.
bool update_vise_script_windows(char *text_1, float amount_1, float amount_2) {
    int64 value_1, value_3, value_8, value_9, value_10, value_11, value_12, value_18, value_19;
    int forward_to_query, value_5, move_vise_widget_focus_2, value_13, game_tick_time, value_15, value_16;
    bool value_4;
    char value_6, forward_to_query_2, value_7;
    double amount_3, text_width;
    uint32 value_14, move_vise_widget_focus_3;
    int64 value_17;
    float amount_4, amount_5, amount_6, amount_7, text_width_2, amount_8, amount_9, amount_10, amount_11;
    void (*value_2)(char *, int64, int64, char *);
    uint32 *pointer_1;
    uint32 *pointer_2;
    float buffer_1[4];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_3 = 0;
    amount_11 = amount_2;
    amount_10 = amount_1;
    if ((uint32)text_1 && !vise_byte_3b93d5) {
        vise_byte_3b93d5 = 1;
        write_log_line_cc1cc(aTheScriptsWind);
        value_2 = (void (*)(char *, int64, int64, char *))find_script_api_function(aShownotificati);
        value_2(aShownotificati, value_1, value_3, aScriptWindowsT);
    }
    forward_to_query = forward_to_query_2a930();
    value_4 = vise_byte_3b93d6 && (uint32)(vise_int_1ed7b0 - vise_int_3b93d8) >= 3 && vise_int_3b93dc == 0;
    value_5 = forward_to_query & ~vise_int_3b93d0;
    value_6 = vise_byte_3b93d4;
    vise_int_3b93d0 = forward_to_query;
    if ((uint8)text_1) {
        forward_to_query_2 = forward_to_query_13de0(45);
        vise_byte_3b93d4 = forward_to_query_2;
        if (!value_6 && forward_to_query_2) {
            value_7 = vise_byte_3b93d6 ^ 1;
            vise_byte_3b93d6 ^= 1u;
            vise_int_3b93d8 = vise_int_1ed7b0;
            vise_int_3b93e0 = 0;
            vise_int_3b93e4 = 0;
            vise_int_3b93e8 = 0;
            goto LABEL_20;
        }
    } else {
        vise_byte_3b93d4 = 0;
    }
    if (value_4) {
        vise_byte_3b93d6 = 0;
        write_log_line_cc1cc(aNoScriptHasAWi);
        value_7 = vise_byte_3b93d6;
        goto LABEL_20;
    }
    if (!vise_byte_3b93d6)
        goto LABEL_19;
    if (!(uint8)text_1 || (value_7 = 1, (value_5 & 0x20) != 0)) {
        vise_byte_3b93d6 = 0;
    LABEL_19:
        value_7 = 0;
    }
LABEL_20:
    ++vise_int_1ed7b0;
    value_8 = (uint32)vise_int_3b93ec ^ 1LL;
    vise_int_3b93ec ^= 1u;
    vise_data_3b93f0[2562 * value_8 + 2560] = 0;
    vise_int_3b93dc = 0;
    vise_int_3be400 = 0;
    vise_int_3be404 = 0;
    copy_memory(&vise_data_3be410, &vise_data_1bb400, 0x60u);
    vise_int_1ed7b8 = LOW32(amount_11);
    vise_int_1ed7b4 = LOW32(amount_10);
    *(float *)&vise_int_1ed7bc = (float)(amount_11 * *(float *)&vise_int_16c6a0) / *(float *)&int_16c76c;
    *(float *)&vise_int_3be470 = *(float *)&vise_int_1ed7bc * *(float *)&int_16c658;
    *(float *)&vise_int_3be474 = *(float *)&vise_int_1ed7bc * *(float *)&int_16c658;
    vise_int_3be478 = 0;
    if (value_7) {
        ignore_value_hook(0xFFFFFFFFLL);
        value_9 = 2562 * ((uint32)vise_int_3b93ec ^ 1LL);
        vise_byte_3be47c = (value_5 & 0x40) != 0;
        vise_int_3be480 = 0;
        value_10 = 0;
        if ((forward_to_query & 4) != 0) {
            *(uint64 *)&amount_3 = (uint32)int_16c900;
        } else {
            LOW8(value_10) = (forward_to_query & 8) == 0;
            *(uint64 *)&amount_3 = *((uint32 *)&vise_data_16d260 + value_10);
        }
        vise_int_3be4b0 = LOW32(amount_3);
        value_11 = (uint32)vise_data_3b93f0[value_9 + 2560];
        if (!vise_data_3b93f0[value_9 + 2560]) {
            *(uint64 *)&text_width = (uint32)vise_int_1ed7bc;
        LABEL_54:
            *(float *)&text_width = *(float *)&text_width * *(float *)&int_16c6d0;
            amount_11 = *(float *)&text_width;
            text_width_2 = get_text_width(aArrowsGoXChoos, 72, text_width);
            amount_8 = (float)(*(float *)&vise_int_1ed7b4 - text_width_2) * *(float *)&int_16c700;
            amount_10 = amount_8;
            buffer_1[0] = amount_8 - amount_11;
            amount_9 = (float)(*(float *)&vise_int_16c964 * amount_11) + *(float *)&vise_int_1ed7b8;
            buffer_1[1] = (float)(*(float *)&vise_int_16c584 * amount_11) + amount_9;
            buffer_1[2] = (float)(text_width_2 + amount_8) + amount_11;
            buffer_1[3] = (float)(*(float *)&vise_int_16c8b4 * amount_11) + amount_9;
            ((int64 (*)())draw_bordered_box)(buffer_1, &vise_data_1bb4ac, *(float *)&vise_int_1ed7bc * *(float *)&int_16c680);
            draw_overlay_text_9426c(aArrowsGoXChoos, 72, &vise_data_1bb410, AS(vec_f4, amount_10), AS(vec_f4, amount_9),
                                    AS(vec_f4, amount_11));
            return value_7 != 0;
        }
        pointer_1 = &vise_data_3b93f0[value_9];
        if ((int)value_11 <= 0) {
            LOW32(value_12) = 0;
        } else {
            value_12 = 0;
            pointer_2 = pointer_1;
            while (*pointer_2 != vise_int_3b93e0) {
                ++value_12;
                pointer_2 += 10;
                if (value_11 == value_12) {
                    LOW32(value_12) = value_11;
                    break;
                }
            }
        }
        move_vise_widget_focus_2 = value_11 - 1;
        if (vise_int_3b93e4 < (int)value_11)
            move_vise_widget_focus_2 = vise_int_3b93e4;
        if ((uint32)value_12 != (uint32)value_11)
            move_vise_widget_focus_2 = value_12;
        value_13 = forward_to_query & 0xF000;
        game_tick_time = get_game_tick_time();
        if (value_13 == vise_int_3be9c0) {
            value_14 = 0;
            if (value_13 && game_tick_time - vise_int_3be9c4 >= 0) {
                vise_int_3be9c4 = game_tick_time + 70;
                value_14 = value_13;
            }
        } else {
            vise_int_3be9c0 = value_13;
            vise_int_3be9c4 = game_tick_time + 350;
            value_14 = value_5 & 0xF000;
        }
        value_15 = (value_14 < 0x8000) - 1;
        if ((value_14 & 0x2000) != 0)
            value_15 = 1;
        value_16 = (int)(value_14 << 19) >> 31;
        if ((value_14 & 0x4000) != 0)
            value_16 = 1;
        if (value_16) {
            value_17 = (value_5 & value_14) != 0;
            value_18 = (int64)pointer_1;
            move_vise_widget_focus_3 = move_vise_widget_focus_2;
            value_15 = 0;
        LABEL_48:
            move_vise_widget_focus_2 = move_vise_widget_focus(value_18, move_vise_widget_focus_3, value_15, value_16, value_17, amount_3);
            goto LABEL_49;
        }
        if (value_15) {
            if (!LOW8(pointer_1[10 * move_vise_widget_focus_2 + 8])) {
                value_17 = (value_5 & value_14) != 0;
                value_18 = (int64)pointer_1;
                move_vise_widget_focus_3 = move_vise_widget_focus_2;
                value_16 = 0;
                goto LABEL_48;
            }
            vise_int_3be480 = value_15;
        }
    LABEL_49:
        vise_int_3b93e0 = pointer_1[10 * move_vise_widget_focus_2];
        vise_int_3b93e4 = move_vise_widget_focus_2;
        value_19 = *(uint64 *)&pointer_1[10 * move_vise_widget_focus_2 + 2];
        *(uint64 *)&text_width = (uint32)vise_int_1ed7bc;
        if (AT(uint8, value_19, 41)) {
            amount_4 = *(float *)&int_16c658 * *(float *)&vise_int_1ed7bc;
            amount_5 = AT(float, value_19, 8);
            amount_6 = AT(float, value_19, 16) + amount_5;
            amount_7 = *(float *)&vise_int_1ed7b4 - (float)(*(float *)&int_16c658 * *(float *)&vise_int_1ed7bc);
            if (amount_6 > amount_7)
                *(float *)&vise_int_3b93e8 = (float)(amount_6 - amount_7) + *(float *)&vise_int_3b93e8;
            if (amount_4 > amount_5)
                *(float *)&vise_int_3b93e8 = *(float *)&vise_int_3b93e8 - (float)(amount_4 - amount_5);
        }
        goto LABEL_54;
    }
    vise_byte_3be47c = 0;
    vise_int_3be480 = 0;
    vise_int_3b93e8 = 0;
    return value_7 != 0;
}

// Draws one script window with its title and content.
int64 PC_CALL draw_vise_window(int64 arg_1, int64 arg_2, double amount_1, double amount_2) {
    int value_1, value_3, value_4, value_6, value_7, value_14, value_15;
    uint8 value_2;
    int64 i, label_visible_length;
    uint32 value_5, value_8, value_17, value_18;
    Vec128 vector_1, vector_2, inserted, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11,
        vector_12, vector_13;
    Vec128 vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24,
        vector_25, vector_26, vector_27;
    Vec128 vector_28, vector_29;
    char value_9, value_10, value_11, value_12, value_19;
    float amount_3, amount_4, amount_5, amount_6, amount_7, amount_8;
    bool value_13;
    int32 value_16;
    double text_width;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    char *text_1;
    uint8 *import_thunk_libc_1b8_2;
    uint8 *pointer_1;
    char *text_2;
    uint128 buffer_1[2];

    text_1 = aVise_0;
    if (arg_2)
        text_1 = (char *)arg_2;
    value_1 = vise_int_3be400;
    if (vise_int_3be400 >= 4) {
        ++vise_int_3be400;
        return 0;
    }
    vector_26 = *(Vec128 *)&amount_2;
    vector_29 = *(Vec128 *)&amount_1;
    import_thunk_libc_1b8_2 = (uint8 *)import_thunk_libc_1b8();
    if (!import_thunk_libc_1b8_2)
        import_thunk_libc_1b8_2 = (uint8 *)text_1;
    value_2 = *import_thunk_libc_1b8_2;
    if (*import_thunk_libc_1b8_2) {
        pointer_1 = import_thunk_libc_1b8_2 + 1;
        value_3 = -2128831035;
        do {
            value_3 = 16777619 * (value_3 ^ value_2);
            value_2 = *pointer_1++;
        } while (value_2);
    } else {
        value_3 = -2128831035;
    }
    value_4 = (value_3 == 0) + value_3;
    text_2 = 0;
    for (i = 0; i != 3072; i += 96) {
        if (*(uint32 *)((char *)&vise_data_3be9d0 + i) == value_4) {
            text_2 = (char *)&vise_data_3be9d0 + i;
            goto LABEL_23;
        }
        value_5 = *(uint32 *)((char *)&vise_data_3be9d0 + i + 4);
        if (value_5 != vise_int_1ed7b0 && (!text_2 || value_5 < *((uint32 *)text_2 + 1)))
            text_2 = (char *)&vise_data_3be9d0 + i;
    }
    if (text_2) {
        *((uint128 *)text_2 + 5) = 0;
        AT(uint128, text_2, 68) = 0;
        AT(uint128, text_2, 52) = 0;
        AT(uint128, text_2, 36) = 0;
        AT(uint128, text_2, 20) = 0;
        AT(uint128, text_2, 4) = 0;
        *(uint32 *)text_2 = value_4;
        value_1 = vise_int_3be400;
    } else {
        text_2 = 0;
    }
LABEL_23:
    vise_int_3be400 = value_1 + 1;
    if (value_1 <= 3)
        vise_data_3be490[value_1] = text_2;
    if (!text_2)
        return 0;
    ++vise_int_3b93dc;
    value_6 = *((uint32 *)text_2 + 1);
    value_7 = vise_int_1ed7b0;
    value_8 = 1;
    if (value_6 != vise_int_1ed7b0) {
        vector_27 = (Vec128)(uint32)vise_int_1ed7bc;
        if ((value_19 & 1) != 0)
            amount_8 = 0.0;
        else
            amount_8 = *(float *)&vise_int_16c6d4 * *(float *)&vise_int_1ed7bc;
        label_visible_length = get_label_visible_length(text_1);
        if (value_6 + 1 != value_7) {
            *((uint32 *)text_2 + 8) = 0;
            *((uint64 *)text_2 + 3) = 0;
        }
        vector_2 = (Vec128)(uint32)int_16c658;
        vector_1 = vector_27;
        vector_2.m128_f32[0] = *(float *)&int_16c658 * vector_27.m128_f32[0];
        *((uint32 *)text_2 + 1) = value_7;
        value_9 = value_19;
        value_10 =
            mm_cvtsi128_si32((Vec128)mm_and_ps(mm_cmplt_ps((Vec128)0LL, (Vec128)value_17), mm_cmplt_ps((Vec128)0LL, (Vec128)value_18))) &
            ((value_19 & 0x10) == 0);
        text_2[40] = value_10;
        if (value_10) {
            inserted = mm_mul_ps(mm_insert_ps((Vec128)value_17, (Vec128)value_18, 16), mm_moveldup_ps(vector_1));
            *((uint32 *)text_2 + 4) = inserted.m128_i32[0];
        } else {
            vector_3 = (Vec128) * ((uint32 *)text_2 + 6);
            vector_4 = (Vec128) * ((uint32 *)text_2 + 7);
            *((uint32 *)text_2 + 4) = vector_3.m128_i32[0];
            vector_5 = (Vec128)(uint32)vise_int_1ed7b8;
            vector_5.m128_f32[0] = *(float *)&vise_int_1ed7b8 - (float)(vector_2.m128_f32[0] + vector_2.m128_f32[0]);
            vector_6 = mm_cmpunord_ss(vector_4, vector_4);
            vector_7 = mm_and_ps(vector_6, vector_5);
            vector_5.m128_f32[0] = AS(float, fminf(AS(vec_f4, vector_5.m128_f32[0]), AS(vec_f4, vector_4.m128_f32[0])));
            inserted = mm_insert_ps(vector_3, mm_or_ps(mm_andnot_ps(vector_6, vector_5), vector_7), 16);
        }
        amount_3 = amount_8;
        vector_8 = vector_29;
        vector_9 = vector_26;
        LOW32(amount_4) = mm_movehdup_ps(inserted).m128_u32[0];
        *((float *)text_2 + 5) = amount_4;
        value_11 = inserted.m128_f32[0] <= 0.0;
        text_2[42] = inserted.m128_f32[0] <= 0.0;
        value_12 = mm_cvtsi128_si32((Vec128)mm_or_ps(mm_cmpnle_ps((Vec128)0LL, vector_8), mm_cmpnle_ps((Vec128)0LL, vector_9))) & 1;
        text_2[41] = value_12;
        if (value_12) {
            vector_10 = (Vec128)(uint32)vise_int_3be470;
            if (*(float *)&vise_int_3be470 <= vector_2.m128_f32[0]) {
                vector_11 = (Vec128)(uint32)vise_int_3be474;
            } else {
                vector_11 = (Vec128)(uint32)vise_int_3be474;
                if ((float)(amount_4 + *(float *)&vise_int_3be470) > (float)(*(float *)&vise_int_1ed7b8 - vector_2.m128_f32[0])) {
                    vector_11.m128_f32[0] = *(float *)&vise_int_3be474 +
                                            (float)((float)(*(float *)&int_16c6d0 * vector_1.m128_f32[0]) + *(float *)&vise_int_3be478);
                    vise_int_3be474 = vector_11.m128_i32[0];
                    vise_int_3be470 = vector_2.m128_i32[0];
                    vise_int_3be478 = 0;
                    vector_10 = vector_2;
                }
            }
            vector_11.m128_f32[0] = vector_11.m128_f32[0] - *(float *)&vise_int_3b93e8;
            *((uint32 *)text_2 + 2) = vector_11.m128_i32[0];
            *((uint32 *)text_2 + 3) = vector_10.m128_i32[0];
            vector_15 = mm_insert_ps(vector_11, vector_10, 16);
            if (inserted.m128_f32[0] > 0.0) {
                *(float *)&vise_int_3be470 =
                    vector_10.m128_f32[0] + (float)((float)(*(float *)&int_16c6d0 * vector_1.m128_f32[0]) + amount_4);
                vector_16 = inserted;
                vector_16.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, inserted.m128_f32[0]), AS(vec_f4, *(float *)&vise_int_3be478)));
                vector_17 = mm_cmpunord_ss((Vec128)(uint32)vise_int_3be478, (Vec128)(uint32)vise_int_3be478);
                vise_int_3be478 = mm_andnot_ps(vector_17, vector_16).m128_u32[0] | vector_17.m128_i32[0] & inserted.m128_i32[0];
            }
        } else {
            vector_12 = mm_mul_ps(mm_insert_ps(vector_8, vector_9, 16), mm_moveldup_ps(vector_1));
            vector_13 = mm_sub_ps(mm_insert_ps((Vec128)(uint32)vise_int_1ed7b4, (Vec128)(uint32)vise_int_1ed7b8, 16), inserted);
            vector_14 = mm_blendv_ps(mm_min_ps(vector_13, vector_12), vector_13, mm_cmpunord_ps(vector_12, vector_12));
            vector_15 = mm_and_ps(mm_cmpord_ps(vector_14, vector_14), mm_max_ps((Vec128)0LL, vector_14));
            mm_storel_ps((double *)text_2 + 1, vector_15);
        }
        value_13 = inserted.m128_f32[0] <= 0.0;
        vector_18 = mm_movehdup_ps(vector_15);
        vector_19 = mm_add_ps(inserted, vector_15);
        vector_28 = mm_movelh_ps(vector_15, vector_19);
        vector_18.m128_f32[0] = vector_18.m128_f32[0] + amount_3;
        vector_20 = mm_shuffle_ps(vector_1, vector_1, 0);
        vector_21 = mm_add_ps(mm_mul_ps((Vec128)vise_block_16b430, vector_20), mm_insert_ps(vector_28, vector_18, 16));
        AT(Vec128, text_2, 44) = vector_21;
        if (value_13) {
            value_14 = vise_int_1ed7b4;
            value_15 = vise_int_1ed7b8;
            *((uint32 *)text_2 + 12) = mm_extract_ps(vector_21, 1);
            *((uint32 *)text_2 + 13) = value_14;
            *((uint32 *)text_2 + 14) = value_15;
        }
        vector_22 = (Vec128) * ((uint32 *)text_2 + 7);
        vector_23 = (Vec128) * ((uint32 *)text_2 + 8);
        vector_22.m128_f32[0] = vector_22.m128_f32[0] - amount_4;
        vector_24 = mm_cmpunord_ss(vector_23, vector_23);
        value_16 = vector_24.m128_i32[0] & vector_22.m128_i32[0];
        vector_22.m128_f32[0] = AS(float, fminf(AS(vec_f4, vector_22.m128_f32[0]), AS(vec_f4, vector_23.m128_f32[0])));
        vector_24.m128_f32[0] =
            AS(float, fmaxf(AS(vec_f4, AS_FLOAT(mm_andnot_ps(vector_24, vector_22).m128_u32[0] | value_16)), AS(vec_f4, 0.0)));
        *((uint32 *)text_2 + 8) = vector_24.m128_i32[0];
        *((uint32 *)text_2 + 16) = vector_21.m128_i32[0];
        *((uint32 *)text_2 + 15) = vector_21.m128_i32[0];
        *((uint32 *)text_2 + 9) = vector_24.m128_i32[0];
        amount_5 = mm_movehdup_ps(vector_21).m128_f32[0] - vector_24.m128_f32[0];
        *((float *)text_2 + 17) = amount_5;
        *((uint32 *)text_2 + 18) = 0;
        *((uint32 *)text_2 + 19) = vector_21.m128_i32[0];
        *((float *)text_2 + 20) = amount_5;
        *((uint32 *)text_2 + 21) = 0;
        amount_6 = vector_15.m128_f32[0];
        if (amount_3 > 0.0) {
            *(uint64 *)&text_width = (uint32)int_16c6d0;
            *(float *)&text_width = *(float *)&int_16c6d0 * vector_1.m128_f32[0];
            amount_7 = (float)(*(float *)&int_16c6d0 * vector_1.m128_f32[0]) + vector_15.m128_f32[0];
            vector_29 = vector_19;
            vector_26 = vector_15;
            buffer_1[1] = AS(uint128, vector_20);
            *(float *)&text_width = get_text_width(text_1, label_visible_length, text_width);
            amount_3 = amount_8;
            vector_1.m128_i32[0] = vector_27.m128_i32[0];
            value_9 = value_19;
            amount_6 = *(float *)&text_width + amount_7;
            amount_5 = *((float *)text_2 + 17);
            value_11 = text_2[42];
        }
        *((float *)text_2 + 22) = amount_6;
        *((float *)text_2 + 23) = amount_5;
        if (!value_11) {
            if ((value_9 & 8) == 0) {
                vector_25 = mm_add_ps((Vec128)mm_movedup_pd((Vec128)vector_19), vector_20);
                vector_25.m128_u64[0] = mm_sub_ps(vector_15, vector_20).m128_u64[0];
                buffer_1[0] = AS(uint128, vector_25);
                vector_29.m128_f32[0] = *(float *)&int_16c680 * vector_1.m128_f32[0];
                ((int64 (*)())draw_bordered_box)(buffer_1, &vise_data_3be450);
                ((int64 (*)())draw_bordered_box)(&vector_28, &vise_data_3be410);
                amount_3 = amount_8;
            }
            if (amount_3 > 0.0) {
                *(uint64 *)&buffer_1[0] = vector_28.m128_u64[0];
                DWORD2(buffer_1[0]) = vector_28.m128_i32[2];
                *((float *)buffer_1 + 3) = amount_3 + mm_movehdup_ps((Vec128)vector_28.m128_u64[0]).m128_f32[0];
                ((int64 (*)())draw_bordered_box)(buffer_1, &vise_data_3be460);
                draw_overlay_text_9426c(text_1, label_visible_length, &vise_data_3be420,
                                        AS(vec_f4, (float)(*(float *)&int_16c5f8 * vector_27.m128_f32[0]) + vector_28.m128_f32[0]),
                                        AS(vec_f4, (float)(*(float *)&int_16c7a8 * vector_27.m128_f32[0]) + vector_28.m128_f32[1]),
                                        AS(vec_f4, vector_27.m128_f32[0] * *(float *)&int_16c6d0));
            }
        }
    }
    return value_8;
}

// Returns a widget label's length before its id marker.
int64 get_label_visible_length(int64 arg_1) {
    int64 import_thunk_libc_1b8_2;

    import_thunk_libc_1b8_2 = import_thunk_libc_1b8();
    if (import_thunk_libc_1b8_2)
        return import_thunk_libc_1b8_2 - arg_1;
    else
        return strlen();
}

// Probably: pops the window stack and updates the layout cursor.
int64 end_vise_window_group(double amount_1, double amount_2) {
    int64 result;
    float amount_3;
    float *pointer_1;

    result = (uint32)(vise_int_3be400 - 1);
    if ((uint32)result > 3) {
        if (vise_int_3be400 <= 0)
            return result;
    } else {
        pointer_1 = (float *)vise_data_3be490[(uint32)result];
        if (pointer_1) {
            amount_3 = *(float *)&vise_int_1ed7bc;
            pointer_1[6] =
                AS(float,
                   fmaxf(AS(vec_f4, (float)((float)(*(float *)&int_16ca00 * *(float *)&vise_int_1ed7bc) + pointer_1[22]) - pointer_1[2]),
                         AS(vec_f4, 0.0)));
            pointer_1[7] = (float)((float)(amount_3 * *(float *)&int_16c5b0) + (float)(pointer_1[23] + pointer_1[9])) - pointer_1[3];
        }
    }
    vise_int_3be400 = result;
    return result;
}

// Widget function that draws text in the current window. Careful: this C does not know where the original gets
// xmm4_8, xmm5_8 from; the ELF uses the exact code.
int64 PC_CALL draw_vise_window_text(int64 arg_1, int64 arg_2, double amount_1) {
    int64 result, value_1, leading_delimiter_chars;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, inserted;
    Vec128 vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22;
    int i;
    double amount_2, amount_3, amount_4, amount_5, amount_7, amount_8;
    float amount_6, amount_9, amount_10;
    int32 value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    char *text_1;
    uint64 buffer_1[4];
    char *text_2;

    // Never set in the original either: leftovers of the registers.
    amount_7 = 0;
    amount_8 = 0;
    result = (uint32)result;
    value_1 = vise_data_3be490[(uint32)result];
    if (value_1) {
        text_1 = (char *)&data_15b0c2;
        if (arg_2)
            text_1 = (char *)arg_2;
        text_2 = text_1;
        vector_1 = (Vec128)(uint32)int_16c6d0;
        vector_1.m128_f32[0] = *(float *)&int_16c6d0 * *(float *)&vise_int_1ed7bc;
        vector_20 = vector_1;
        amount_9 = *(float *)&int_16c6d0 * *(float *)&vise_int_1ed7bc;
        vector_2 = (Vec128)(uint32)vise_int_16c6d4;
        vector_2.m128_f32[0] = *(float *)&vise_int_16c6d4 * *(float *)&vise_int_1ed7bc;
        vector_3 = (Vec128)(uint32)int_16c7a8;
        amount_10 = *(float *)&vise_int_1ed7bc;
        vector_3.m128_f32[0] = *(float *)&int_16c7a8 * *(float *)&vise_int_1ed7bc;
        vector_4.m128_i32[0] = AT(uint32, value_1, 72);
        vector_21 = mm_and_ps(mm_cmple_ss(vector_2, vector_4), vector_3);
        value_2 = vector_21.m128_i32[0];
        vector_22 = AS(Vec128, 0);
        for (i = 1;; ++i) {
            leading_delimiter_chars = count_leading_delimiter_chars(text_1, &data_1632a9);
            vector_5 = (Vec128)LOW32(amount_10);
            vector_5.m128_f32[0] = amount_10 * *(float *)&int_16c6d0;
            vector_5.m128_f32[0] = get_text_width(text_1, leading_delimiter_chars, *(double *)vector_5.m128_u64);
            vector_6 = mm_cmpunord_ss(vector_22, vector_22);
            vector_7 = mm_and_ps(vector_6, vector_5);
            vector_5.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, vector_5.m128_f32[0]), AS(vec_f4, vector_22.m128_f32[0])));
            vector_8 = mm_or_ps(mm_andnot_ps(vector_6, vector_5), vector_7);
            vector_9 = vector_8;
            if (!text_1[leading_delimiter_chars])
                break;
            vector_22 = vector_8;
            text_1 += leading_delimiter_chars + 1;
            amount_10 = *(float *)&vise_int_1ed7bc;
        }
        vector_10 = vector_20;
        vector_10.m128_f32[0] = (float)(vector_20.m128_f32[0] * (float)i) + vector_21.m128_f32[0];
        vector_11 = (Vec128)AT(uint64, value_1, 64);
        vector_12 = mm_movehdup_ps(vector_11);
        vector_13 = mm_add_ps(mm_insert_ps(vector_9, vector_10, 16), vector_11);
        AT(uint32, value_1, 76) = vector_13.m128_i32[0];
        AT(uint32, value_1, 80) = vector_12.m128_i32[0];
        inserted = mm_insert_ps((Vec128)AT(uint32, value_1, 72), (Vec128)AT(uint32, value_1, 88), 16);
        vector_14 = mm_insert_ps(vector_10, vector_13, 28);
        vector_15 = mm_blendv_ps(mm_max_ps(vector_14, inserted), vector_14, mm_cmpunord_ps(inserted, inserted));
        mm_storel_ps((double *)(value_1 + 84), vector_15);
        vector_16 = (Vec128)AT(uint32, value_1, 92);
        vector_17 = vector_12;
        vector_18 = mm_cmpunord_ss(vector_16, vector_16);
        vector_17.m128_f32[0] =
            AS(float, fmaxf(AS(vec_f4, vector_12.m128_f32[0] + vector_15.m128_f32[0]), AS(vec_f4, vector_16.m128_f32[0])));
        AT(uint32, value_1, 92) = mm_andnot_ps(vector_18, vector_17).m128_u32[0] |
                                  vector_18.m128_i32[0] & AS_UINT32(vector_12.m128_f32[0] + vector_15.m128_f32[0]);
        AT(uint32, value_1, 64) = AT(uint32, value_1, 60);
        AT(float, value_1, 68) =
            (float)((float)(*(float *)&vise_int_1ed7bc * *(float *)&int_16c680) + vector_15.m128_f32[0]) + vector_12.m128_f32[0];
        AT(uint32, value_1, 72) = 0;
        vector_19 = mm_movelh_ps(vector_11, vector_13);
        buffer_1[0] = &vector_19;
        buffer_1[1] = &value_2;
        buffer_1[2] = &text_2;
        result = (int64)&amount_9;
        buffer_1[3] = &amount_9;
        if (!AT(uint8, value_1, 42)) {
            *(uint64 *)&amount_2 = AT(uint32, value_1, 44);
            if (*(float *)&amount_2 < vector_13.m128_f32[0]) {
                *(uint64 *)&amount_3 = AT(uint32, value_1, 52);
                if (vector_11.m128_f32[0] < *(float *)&amount_3) {
                    *(uint64 *)&amount_4 = AT(uint32, value_1, 48);
                    *(uint64 *)&amount_5 = mm_movehdup_ps(vector_13).m128_u64[0];
                    if (*(float *)&amount_4 < *(float *)&amount_5) {
                        amount_6 = AT(float, value_1, 56);
                        if (vector_12.m128_f32[0] < amount_6) {
                            if (*(float *)&amount_2 > vector_11.m128_f32[0] || vector_13.m128_f32[0] > *(float *)&amount_3 ||
                                *(float *)&amount_4 > vector_12.m128_f32[0] || *(float *)&amount_5 > amount_6) {
                                push_clip_rect((float *)(value_1 + 44), amount_5, *(double *)vector_12.m128_u64,
                                               *(double *)vector_11.m128_u64, amount_2, amount_3, amount_4);
                                draw_text_widget_contents(buffer_1, amount_5);
                                return push_clip_rect(0, amount_5, *(double *)vector_12.m128_u64, *(double *)vector_11.m128_u64, amount_2,
                                                      amount_7, amount_8);
                            } else {
                                return draw_text_widget_contents(buffer_1, amount_5);
                            }
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Widget function for a button. Careful: this C does not know where the original gets xmm4_8, xmm5_8 from; the
// ELF uses the exact code.
void PC_CALL draw_vise_button(int64 arg_1, int64 arg_2) {
    int64 value_1, label_visible_length;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, inserted, vector_7, vector_8, vector_9, vector_10, vector_11,
        vector_12, vector_13;
    Vec128 vector_14, vector_15;
    double amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7;
    int value_2;
    char add_vise_widget_item_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 *pointer_1;
    float *buffer_1[5];
    uint8 *pointer_2;

    // Never set in the original either: leftovers of the registers.
    amount_6 = 0;
    amount_7 = 0;
    value_1 = vise_data_3be490[(uint32)arg_1];
    if (value_1) {
        pointer_1 = (uint8 *)&data_15b0c2;
        if (arg_2)
            pointer_1 = (uint8 *)arg_2;
        pointer_2 = pointer_1;
        vector_15 = (Vec128)(uint32)vise_int_1ed7bc;
        value_2 = vise_int_1ed7bc;
        label_visible_length = get_label_visible_length(pointer_1);
        vector_1 = (Vec128)(uint32)int_16c6d0;
        vector_1.m128_f32[0] = *(float *)&int_16c6d0 * vector_15.m128_f32[0];
        vector_14.m128_f32[0] = *(float *)&int_16c6d0 * vector_15.m128_f32[0];
        vector_1.m128_f32[0] = get_text_width(pointer_1, label_visible_length, *(double *)vector_1.m128_u64);
        vector_2 = vector_1;
        vector_2.m128_f32[0] = vector_1.m128_f32[0] + vector_14.m128_f32[0];
        vector_3 = vector_15;
        vector_3.m128_f32[0] = vector_15.m128_f32[0] * *(float *)&vise_int_16c6d4;
        vector_4 = (Vec128)AT(uint64, value_1, 64);
        vector_5 = mm_movehdup_ps(vector_4);
        vector_6 = mm_add_ps(mm_insert_ps(vector_2, vector_3, 16), vector_4);
        AT(uint32, value_1, 76) = vector_6.m128_i32[0];
        AT(uint32, value_1, 80) = vector_5.m128_i32[0];
        inserted = mm_insert_ps((Vec128)AT(uint32, value_1, 72), (Vec128)AT(uint32, value_1, 88), 16);
        vector_7 = mm_insert_ps(vector_3, vector_6, 28);
        vector_8 = mm_blendv_ps(mm_max_ps(vector_7, inserted), vector_7, mm_cmpunord_ps(inserted, inserted));
        mm_storel_ps((double *)(value_1 + 84), vector_8);
        vector_9 = (Vec128)AT(uint32, value_1, 92);
        vector_10 = vector_5;
        vector_11 = mm_cmpunord_ss(vector_9, vector_9);
        vector_10.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, vector_5.m128_f32[0] + vector_8.m128_f32[0]), AS(vec_f4, vector_9.m128_f32[0])));
        AT(uint32, value_1, 92) =
            mm_andnot_ps(vector_11, vector_10).m128_u32[0] | vector_11.m128_i32[0] & AS_UINT32(vector_5.m128_f32[0] + vector_8.m128_f32[0]);
        AT(uint32, value_1, 64) = AT(uint32, value_1, 60);
        vector_13 = vector_5;
        AT(float, value_1, 68) =
            (float)((float)(*(float *)&vise_int_1ed7bc * *(float *)&int_16c680) + vector_8.m128_f32[0]) + vector_5.m128_f32[0];
        AT(uint32, value_1, 72) = 0;
        vector_14 = vector_4;
        vector_15 = vector_6;
        vector_12 = mm_movelh_ps(vector_4, vector_6);
        add_vise_widget_item_2 = add_vise_widget_item(value_1, pointer_1, vector_12.m128_f32, 0);
        buffer_1[0] = (float *)&vector_12;
        buffer_1[1] = (float *)&add_vise_widget_item_2;
        buffer_1[2] = (float *)&value_2;
        buffer_1[3] = (float *)&pointer_2;
        buffer_1[4] = (float *)&label_visible_length;
        if (!AT(uint8, value_1, 42)) {
            *(uint64 *)&amount_1 = AT(uint32, value_1, 44);
            if (*(float *)&amount_1 < vector_15.m128_f32[0]) {
                *(uint64 *)&amount_2 = AT(uint32, value_1, 52);
                if (vector_14.m128_f32[0] < *(float *)&amount_2) {
                    *(uint64 *)&amount_3 = AT(uint32, value_1, 48);
                    *(uint64 *)&amount_4 = mm_movehdup_ps(vector_15).m128_u64[0];
                    if (*(float *)&amount_3 < *(float *)&amount_4) {
                        *(uint64 *)&amount_5 = AT(uint32, value_1, 56);
                        if (vector_13.m128_f32[0] < *(float *)&amount_5) {
                            if (*(float *)&amount_1 > vector_14.m128_f32[0] || vector_15.m128_f32[0] > *(float *)&amount_2 ||
                                *(float *)&amount_3 > vector_13.m128_f32[0] || *(float *)&amount_4 > *(float *)&amount_5) {
                                push_clip_rect((float *)(value_1 + 44), amount_4, amount_1, amount_2, amount_3, amount_5,
                                               *(double *)vector_15.m128_u64);
                                draw_button_contents(buffer_1, amount_4, amount_1, amount_2);
                                push_clip_rect(0, amount_4, amount_1, amount_2, amount_3, amount_6, amount_7);
                            } else {
                                draw_button_contents(buffer_1, amount_4, amount_1, amount_2);
                            }
                        }
                    }
                }
            }
        }
    }
}

// Registers a widget by id in the window and moves the cursor.
char add_vise_widget_item(int64 arg_1, uint8 *pointer_1, float *pointer_2, char arg_2) {
    int64 value_1, value_2, value_9;
    int value_3, value_5, value_6, value_7, value_8;
    uint8 value_4;
    char result;
    float amount_1, amount_2, amount_3, amount_4;
    int128 wide_1;
    uint8 *import_thunk_libc_1b8_2;
    uint8 *pointer_3;
    char *text_1;
    uint32 *pointer_4;

    value_1 = 10248LL * (uint32)vise_int_3b93ec;
    value_2 = *(int *)((char *)&vise_data_3b93f0 + value_1 + 10240);
    if (value_2 == 256)
        return 0;
    import_thunk_libc_1b8_2 = (uint8 *)import_thunk_libc_1b8();
    if (!import_thunk_libc_1b8_2)
        import_thunk_libc_1b8_2 = pointer_1;
    value_3 = *(uint32 *)arg_1;
    value_4 = *import_thunk_libc_1b8_2;
    if (*import_thunk_libc_1b8_2) {
        pointer_3 = import_thunk_libc_1b8_2 + 1;
        do {
            value_3 = 16777619 * (value_3 ^ value_4);
            value_4 = *pointer_3++;
        } while (value_4);
    }
    text_1 = (char *)&vise_data_3b93f0 + value_1;
    pointer_4 = (uint32 *)((char *)&vise_data_3b93f0 + value_1 + 10240);
    value_5 = (value_3 == 0) + value_3;
    if ((int)value_2 > 0) {
        value_6 = 0;
        do {
            value_7 = 0;
            value_8 = 0;
            if (*(uint32 *)&text_1[40 * value_6] != value_5)
                value_8 = value_6 + 1;
            LOW8(value_7) = *(uint32 *)&text_1[40 * value_6] == value_5;
            value_5 += value_7;
            value_6 = value_8;
        } while (value_8 < (int)value_2);
    }
    wide_1 = *(uint128 *)pointer_2;
    *pointer_4 = value_2 + 1;
    value_9 = 5 * value_2;
    *(uint32 *)&text_1[8 * value_9] = value_5;
    *(uint64 *)&text_1[8 * value_9 + 8] = arg_1;
    *(uint128 *)&text_1[8 * value_9 + 16] = wide_1;
    text_1[8 * value_9 + 32] = arg_2;
    if (!vise_byte_3b93d6)
        return 0;
    if (vise_int_3b93e0) {
        if (vise_int_3b93e0 != value_5)
            return 0;
    } else {
        vise_int_3b93e0 = value_5;
        vise_int_3b93e4 = *pointer_4 - 1;
    }
    amount_1 = *(float *)&vise_int_1ed7bc * *(float *)&int_16c710;
    amount_2 = pointer_2[3] + (float)(*(float *)&vise_int_1ed7bc * *(float *)&int_16c710);
    amount_3 = AT(float, arg_1, 56);
    if (amount_2 > amount_3)
        AT(float, arg_1, 32) = (float)(amount_2 - amount_3) + AT(float, arg_1, 32);
    amount_4 = AT(float, arg_1, 48);
    result = 1;
    if (amount_4 > (float)(pointer_2[1] - amount_1))
        AT(float, arg_1, 32) = AT(float, arg_1, 32) - (float)(amount_1 + (float)(amount_4 - pointer_2[1]));
    return result;
}

// Widget function for a check box. Careful: this C does not know where the original gets xmm4_8, xmm5_8 from;
// the ELF uses the exact code.
int64 PC_CALL draw_vise_checkbox(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result, value_1, label_visible_length, value_4, label_visible_length_2;
    Vec128 vector_1, vector_2, vector_3, inserted, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11,
        vector_12, vector_13;
    Vec128 vector_14, vector_15, vector_16, vector_17, vector_18;
    double text_width, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9;
    float amount_1, amount_2, amount_10;
    int value_2, value_5;
    uint8 value_3;
    char add_vise_widget_item_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 *pointer_1;
    uint64 buffer_1[8];
    uint8 *pointer_2;

    // Never set in the original either: leftovers of the registers.
    amount_8 = 0;
    amount_9 = 0;
    value_4 = arg_3;
    result = 0;
    if ((uint32)(vise_int_3be400 - 1) <= 3) {
        if (arg_3) {
            value_1 = vise_data_3be490[vise_int_3be400 - 1];
            if (value_1) {
                pointer_1 = (uint8 *)&data_15b0c2;
                if (arg_2)
                    pointer_1 = (uint8 *)arg_2;
                pointer_2 = pointer_1;
                value_5 = vise_int_1ed7bc;
                vector_1 = (Vec128)(uint32)vise_int_16c6d4;
                vector_18.m128_i32[0] = vise_int_1ed7bc;
                vector_1.m128_f32[0] = *(float *)&vise_int_16c6d4 * *(float *)&vise_int_1ed7bc;
                vector_17 = vector_1;
                amount_10 = (float)(*(float *)&vise_int_16c6d4 * *(float *)&vise_int_1ed7bc) / *(float *)&int_16c888;
                label_visible_length = get_label_visible_length(pointer_1);
                label_visible_length_2 = label_visible_length;
                if (label_visible_length) {
                    *(uint64 *)&text_width = (uint32)int_16c6d0;
                    *(float *)&text_width = *(float *)&int_16c6d0 * vector_18.m128_f32[0];
                    *(float *)&text_width = get_text_width(pointer_1, label_visible_length, text_width);
                    vector_2 = (Vec128)vector_18.m128_u32[0];
                    vector_2.m128_f32[0] = (float)(vector_18.m128_f32[0] * *(float *)&int_16c7a8) + *(float *)&text_width;
                    amount_1 = *(float *)&vise_int_1ed7bc;
                } else {
                    vector_2 = AS(Vec128, 0);
                    amount_1 = vector_18.m128_f32[0];
                }
                vector_3 = vector_17;
                vector_2.m128_f32[0] = vector_2.m128_f32[0] + vector_17.m128_f32[0];
                inserted = mm_insert_ps((Vec128)AT(uint32, value_1, 72), (Vec128)AT(uint32, value_1, 88), 16);
                vector_4 = (Vec128)AT(uint32, value_1, 92);
                value_2 = AT(uint32, value_1, 60);
                AT(uint32, value_1, 72) = 0;
                vector_5 = (Vec128)AT(uint64, value_1, 64);
                vector_2.m128_f32[0] = vector_2.m128_f32[0] + vector_5.m128_f32[0];
                vector_18 = vector_2;
                vector_6 = mm_add_ps(mm_moveldup_ps(vector_3), vector_5);
                vector_7 = mm_blend_ps(vector_2, vector_6, 2);
                AT(uint32, value_1, 76) = vector_2.m128_i32[0];
                vector_8 = mm_movehdup_ps(vector_5);
                AT(uint32, value_1, 80) = vector_8.m128_i32[0];
                vector_9 = mm_insert_ps(vector_3, vector_2, 16);
                vector_10 = mm_blendv_ps(mm_max_ps(vector_9, inserted), vector_9, mm_cmpunord_ps(inserted, inserted));
                mm_storel_ps((double *)(value_1 + 84), vector_10);
                vector_11 = vector_8;
                vector_12 = mm_cmpunord_ss(vector_4, vector_4);
                vector_11.m128_f32[0] =
                    AS(float, fmaxf(AS(vec_f4, vector_8.m128_f32[0] + vector_10.m128_f32[0]), AS(vec_f4, vector_4.m128_f32[0])));
                AT(uint32, value_1, 92) = mm_andnot_ps(vector_12, vector_11).m128_u32[0] |
                                          vector_12.m128_i32[0] & AS_UINT32(vector_8.m128_f32[0] + vector_10.m128_f32[0]);
                amount_2 = amount_1 * *(float *)&int_16c680;
                AT(uint32, value_1, 64) = value_2;
                vector_16 = vector_8;
                AT(float, value_1, 68) = (float)(amount_2 + vector_10.m128_f32[0]) + vector_8.m128_f32[0];
                vector_13 = mm_movelh_ps(vector_5, vector_7);
                vector_17 = vector_5;
                vector_15 = vector_6;
                vector_14 = mm_movelh_ps(vector_5, vector_6);
                add_vise_widget_item_2 = add_vise_widget_item(value_1, pointer_1, vector_13.m128_f32, 0);
                value_3 = add_vise_widget_item_2 & (vise_byte_3be47c != 0);
                *(uint32 *)arg_3 = (uint8)(value_3 ^ (*(uint32 *)arg_3 != 0));
                buffer_1[0] = &vector_14;
                buffer_1[1] = &add_vise_widget_item_2;
                buffer_1[2] = &value_4;
                buffer_1[3] = &amount_10;
                buffer_1[4] = &value_5;
                buffer_1[5] = &vector_13;
                buffer_1[6] = &pointer_2;
                buffer_1[7] = &label_visible_length_2;
                if (!AT(uint8, value_1, 42)) {
                    *(uint64 *)&amount_3 = AT(uint32, value_1, 44);
                    if (*(float *)&amount_3 < vector_18.m128_f32[0]) {
                        *(uint64 *)&amount_4 = AT(uint32, value_1, 52);
                        if (vector_17.m128_f32[0] < *(float *)&amount_4) {
                            *(uint64 *)&amount_5 = AT(uint32, value_1, 48);
                            *(uint64 *)&amount_6 = mm_movehdup_ps(vector_15).m128_u64[0];
                            if (*(float *)&amount_5 < *(float *)&amount_6) {
                                *(uint64 *)&amount_7 = AT(uint32, value_1, 56);
                                if (vector_16.m128_f32[0] < *(float *)&amount_7) {
                                    if (*(float *)&amount_3 > vector_17.m128_f32[0] || vector_18.m128_f32[0] > *(float *)&amount_4 ||
                                        *(float *)&amount_5 > vector_16.m128_f32[0] || *(float *)&amount_6 > *(float *)&amount_7) {
                                        push_clip_rect((float *)(value_1 + 44), amount_6, amount_3, amount_4, amount_5, amount_7,
                                                       *(double *)vector_18.m128_u64);
                                        draw_checkbox_contents(buffer_1, amount_6, amount_3, amount_4);
                                        push_clip_rect(0, amount_6, amount_3, amount_4, amount_5, amount_8, amount_9);
                                    } else {
                                        draw_checkbox_contents(buffer_1, amount_6, amount_3, amount_4);
                                    }
                                }
                            }
                        }
                    }
                }
                return value_3;
            }
        }
    }
    return result;
}

// Widget function that changes a float value.
int64 PC_CALL draw_vise_float_slider(int64 arg_1, int64 arg_2, int64 arg_3, double amount_1) {
    int64 value_1, result;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12;
    double amount_2, amount_3, amount_4;
    uint64 value_2;
    Vec128 vector_1, vector_3, vector_5;
    Vec128 vector_2;
    int32 value_3, value_4;
    Vec128 vector_4;
    char value_5;
    float amount_5;
    void *pointer_1;
    char buffer_1[48];

    if (arg_3) {
        value_1 = vise_data_3be490[(uint32)arg_1];
        if (value_1) {
            wide_1 = *(uint32 *)arg_3;
            if (AS_FLOAT(block_16bde0 & wide_1) != *(float *)&int_16c7dc) {
                value_4 = LOW32(amount_1);
                amount_2 = *(float *)&amount_1;
                *(double *)&value_2 = amount_5 - *(float *)&amount_1;
                wide_2 = value_2;
                vector_1.m128d_f64[1] = *((double *)&wide_1 + 1);
                amount_4 = amount_2;
                vector_1.m128d_f64[0] = (*(float *)&wide_1 - amount_2) / *(double *)&value_2;
                vector_5 = mm_and_pd(mm_cmpneq_sd((Vec128)value_2, (Vec128)0LL), vector_1);
                measure_text_length_import();
                pointer_1 = &data_15b0c2;
                if (arg_2)
                    pointer_1 = (void *)arg_2;
                amount_3 = vector_5.m128d_f64[0];
                draw_vise_slider(value_1, pointer_1, buffer_1, &value_5, vector_5.m128d_f64[0], 0.0,
                                 AS(vec_f4, *(float *)&vise_int_3be4b0 * *(double *)&vise_long_16d060));
                vector_2.m128_u64[1] = *((uint64 *)&wide_2 + 1);
                result = 0;
                if (*(double *)&wide_2 != *(double *)&long_16d148 && value_5 && vise_int_3be480) {
                    if (amount_3 < *(double *)&long_16d138) {
                        *(double *)vector_2.m128_u64 = (*(double *)&wide_2 * amount_3 + amount_4) * *(double *)&long_16d310;
                        vector_3 = mm_or_pd(mm_and_pd((Vec128)block_16c180, (Vec128)vector_2), (Vec128)vise_block_16b290);
                        vector_3.m128d_f64[0] = vector_3.m128d_f64[0] + *(double *)vector_2.m128_u64;
                        vector_2.m128_f32[0] = mm_round_sd(vector_3, vector_3, 11).m128d_f64[0] / *(double *)&long_16d310;
                        value_3 = value_4;
                    } else {
                        value_3 = value_4;
                        vector_2.m128_f32[0] = amount_5;
                    }
                    if (amount_3 <= 0.0)
                        vector_2.m128_i32[0] = value_3;
                    vector_4 = (Vec128)mm_cmpneq_ss((Vec128) * (uint32 *)arg_3, vector_2);
                    *(uint32 *)arg_3 = vector_2.m128_i32[0];
                    return mm_cvtsi128_si32(vector_4) & 1;
                }
            }
        }
    }
    return result;
}

// Draws a slider with its label and value.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/vise.s.
double draw_vise_slider(int64 arg_1, uint8 *pointer_1, int64 arg_2, char *text_1, double amount_1, float amount_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    bool value_1;
    Vec128 vector_2, vector_3, vector_4, inserted, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_16;
    Vec128 vector_17, vector_18, vector_19, vector_20, vector_21;
    int64 label_visible_length, value_3, label_visible_length_2;
    double text_width, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, value_4, amount_11;
    float amount_3, amount_12;
    int value_2, value_5;
    char add_vise_widget_item_2;
    Vec128 vector_14, vector_15;
    int32 value_6;
    float *pointer_2;
    float *buffer_1[9];
    uint8 *pointer_3;
    char *text_2;

    // Never set in the original either: leftovers of the registers.
    amount_9 = 0;
    amount_10 = 0;
    pointer_3 = pointer_1;
    amount_11 = amount_1;
    value_4 = amount_1;
    value_3 = arg_2;
    amount_12 = amount_2;
    text_2 = text_1;
    value_5 = vise_int_1ed7bc;
    value_1 = AT(uint8, arg_1, 40) == 0;
    vector_17 = vector_1;
    if (value_1) {
        vector_2 = (Vec128)(uint32)int_16c54c;
        vector_2.m128_f32[0] = *(float *)&int_16c54c * *(float *)&vise_int_1ed7bc;
    } else {
        vector_2 = (Vec128)AT(uint32, arg_1, 52);
        vector_2.m128_f32[0] = (float)(vector_2.m128_f32[0] - AT(float, arg_1, 44)) * *(float *)&vise_int_16c7e0;
    }
    vector_3 = (Vec128)(uint32)vise_int_16c6d4;
    vector_3.m128_f32[0] = *(float *)&vise_int_16c6d4 * *(float *)&vise_int_1ed7bc;
    vector_20 = vector_3;
    vector_19 = vector_2;
    value_6 = vector_2.m128_i32[0];
    vector_21.m128_i32[0] = vise_int_1ed7bc;
    label_visible_length = get_label_visible_length(pointer_1);
    label_visible_length_2 = label_visible_length;
    if (label_visible_length) {
        *(uint64 *)&text_width = (uint32)int_16c6d0;
        *(float *)&text_width = *(float *)&int_16c6d0 * vector_21.m128_f32[0];
        *(float *)&text_width = get_text_width(pointer_1, label_visible_length, text_width);
        vector_4 = (Vec128)vector_21.m128_u32[0];
        vector_4.m128_f32[0] = (float)(vector_21.m128_f32[0] * *(float *)&int_16c7a8) + *(float *)&text_width;
        amount_3 = *(float *)&vise_int_1ed7bc;
    } else {
        vector_4 = 0;
        amount_3 = vector_21.m128_f32[0];
    }
    inserted = mm_insert_ps(AT(Vec128, arg_1, 72), (Vec128)AT(uint32, arg_1, 88), 16);
    vector_5 = vector_19;
    vector_4.m128_f32[0] = vector_4.m128_f32[0] + vector_19.m128_f32[0];
    vector_6 = (Vec128)AT(uint32, arg_1, 92);
    value_2 = AT(uint32, arg_1, 60);
    AT(uint32, arg_1, 72) = 0;
    vector_7 = (Vec128)AT(uint64, arg_1, 64);
    vector_4.m128_f32[0] = vector_4.m128_f32[0] + vector_7.m128_f32[0];
    AT(uint32, arg_1, 76) = vector_4.m128_i32[0];
    vector_8 = mm_movehdup_ps(vector_7);
    vector_9 = vector_20;
    vector_21 = vector_4;
    vector_10 = mm_insert_ps(vector_20, vector_4, 16);
    vector_11 = mm_blendv_ps(mm_max_ps(vector_10, inserted), vector_10, mm_cmpunord_ps(inserted, inserted));
    AT(uint32, arg_1, 80) = vector_8.m128_i32[0];
    mm_storel_ps((double *)(arg_1 + 84), vector_11);
    vector_12 = vector_8;
    vector_13 = mm_cmpunord_ss(vector_6, vector_6);
    vector_12.m128_f32[0] = fmaxf(vector_8.m128_f32[0] + vector_11.m128_f32[0], vector_6.m128_f32[0]);
    AT(uint32, arg_1, 92) =
        mm_andnot_ps(vector_13, vector_12).m128_u32[0] | vector_13.m128_i32[0] & AS_UINT32(vector_8.m128_f32[0] + vector_11.m128_f32[0]);
    AT(uint32, arg_1, 64) = value_2;
    vector_18 = vector_8;
    AT(float, arg_1, 68) = (float)((float)(amount_3 * *(float *)&int_16c680) + vector_11.m128_f32[0]) + vector_8.m128_f32[0];
    vector_20 = vector_7;
    vector_19 = mm_add_ps(mm_insert_ps(vector_5, vector_9, 16), vector_7);
    vector_16 = mm_movelh_ps(vector_7, vector_19);
    add_vise_widget_item_2 = add_vise_widget_item(arg_1, pointer_1, vector_16.m128_f32, 1);
    *text_1 = add_vise_widget_item_2;
    if (vise_int_3be480) {
        *(uint64 *)&vector_15.m128d_f64[1] = vector_17.m128_u64[1];
        vector_14 = (Vec128) * (uint64 *)&amount_11;
        vector_15.m128d_f64[0] = *(double *)vector_17.m128_u64 * (double)vise_int_3be480 + amount_11;
    } else {
        vector_14 = (Vec128) * (uint64 *)&amount_11;
        vector_15 = (Vec128) * (uint64 *)&amount_11;
    }
    if (!add_vise_widget_item_2)
        vector_15 = vector_14;
    *(uint64 *)&value_4 =
        ~(uint64) * (uint128 *)&mm_cmplt_sd(vector_15, (Vec128)0LL) & AS_UINT64(fmin(*(double *)&long_16d138, vector_15.m128d_f64[0]));
    buffer_1[0] = (float *)&value_5;
    buffer_1[1] = (float *)&value_6;
    buffer_1[2] = &amount_12;
    buffer_1[3] = (float *)&vector_16;
    buffer_1[4] = (float *)&value_4;
    buffer_1[5] = (float *)&value_3;
    buffer_1[6] = (float *)&text_2;
    buffer_1[7] = (float *)&pointer_3;
    buffer_1[8] = (float *)&label_visible_length_2;
    if (!AT(uint8, arg_1, 42)) {
        pointer_2 = (float *)(arg_1 + 44);
        *(uint64 *)&amount_4 = AT(uint32, arg_1, 44);
        if (*(float *)&amount_4 < vector_21.m128_f32[0]) {
            *(uint64 *)&amount_5 = AT(uint32, arg_1, 52);
            if (vector_20.m128_f32[0] < *(float *)&amount_5) {
                *(uint64 *)&amount_6 = AT(uint32, arg_1, 48);
                *(uint64 *)&amount_7 = mm_movehdup_ps(vector_19).m128_u64[0];
                if (*(float *)&amount_6 < *(float *)&amount_7) {
                    *(uint64 *)&amount_8 = AT(uint32, arg_1, 56);
                    if (vector_18.m128_f32[0] < *(float *)&amount_8) {
                        if (*(float *)&amount_4 > vector_20.m128_f32[0] ||
                            (amount_4 = *(double *)vector_21.m128_u64, vector_21.m128_f32[0] > *(float *)&amount_5) ||
                            *(float *)&amount_6 > vector_18.m128_f32[0] || *(float *)&amount_7 > *(float *)&amount_8) {
                            push_clip_rect(pointer_2, amount_7, amount_4, amount_5, amount_6, amount_8, *(double *)vector_18.m128_u64);
                            draw_slider_contents(buffer_1, amount_7, amount_4);
                            push_clip_rect(0, amount_7, amount_4, amount_5, amount_6, amount_9, amount_10);
                        } else {
                            draw_slider_contents(buffer_1, amount_7, *(double *)vector_21.m128_u64);
                        }
                    }
                }
            }
        }
    }
    return value_4;
}
#endif

// Widget function that changes an integer value.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/vise.s.
int64 PC_CALL draw_vise_int_slider(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6;
    int64 value_1;
    double amount_1, amount_2, amount_3, amount_5;
    float amount_4;
    int64 result;
    int value_2, value_3, value_5;
    char value_4;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    void *pointer_1;
    uint8 buffer_1[16];

    if (arg_3) {
        value_1 = vise_data_3be490[(uint32)arg_1];
        if (value_1) {
            amount_5 = (double)(int)arg_4;
            vector_1.m128d_f64[0] = (double)value_5 - (double)(int)arg_4;
            vector_5 = vector_1;
            vector_6 = mm_and_pd((Vec128)block_16b0e0, vector_1);
            measure_text_length_import();
            vector_2 = 0;
            if (vector_1.m128d_f64[0] == 0.0) {
                amount_1 = vector_6.m128d_f64[0];
            } else {
                vector_2.m128d_f64[1] = 0.0;
                amount_1 = vector_6.m128d_f64[0];
                vector_2.m128d_f64[0] = *(double *)&long_16d138 / vector_6.m128d_f64[0];
            }
            if (*(double *)&vise_long_16d1d8 >= amount_1 || *(float *)&int_16c594 > *(float *)&vise_int_3be4b0) {
                amount_3 = vector_2.m128d_f64[0] * vise_data_16b4f0[*(float *)&vise_int_3be4b0 > *(float *)&int_16c594];
            } else {
                amount_2 = mm_cmpunord_sd(vector_2, vector_2).m128d_f64[0];
                *(uint64 *)&amount_3 = ~*(uint64 *)&amount_2 & AS_UINT64(fmax(*(float *)&vise_int_3be4b0 * *(double *)&vise_long_16d060,
                                                                              vector_2.m128d_f64[0])) |
                                       *(uint64 *)&amount_2 & AS_UINT64(*(float *)&vise_int_3be4b0 * *(double *)&vise_long_16d060);
            }
            pointer_1 = &data_15b0c2;
            if (arg_2)
                pointer_1 = (void *)arg_2;
            vector_3 = 0;
            if (vector_5.m128d_f64[0] != 0.0) {
                vector_3 = 0;
                vector_3.m128d_f64[0] = ((double)*(int *)arg_3 - amount_5) / vector_5.m128d_f64[0];
            }
            amount_4 = *(double *)&long_16d138 / (amount_1 + *(double *)&long_16d138);
            draw_vise_slider(value_1, pointer_1, buffer_1, &value_4, vector_3.m128d_f64[0], amount_4, amount_3);
            result = 0;
            if (vector_5.m128d_f64[0] != *(double *)&long_16d148 && value_4) {
                if (vise_int_3be480) {
                    value_2 = *(uint32 *)arg_3;
                    vector_3.m128d_f64[0] = vector_3.m128d_f64[0] * vector_5.m128d_f64[0] + amount_5;
                    vector_4 = mm_or_pd(mm_and_pd((Vec128)block_16c180, vector_3), (Vec128)vise_block_16b290);
                    vector_4.m128d_f64[0] = vector_4.m128d_f64[0] + vector_3.m128d_f64[0];
                    value_3 = (int)mm_round_sd((Vec128)0LL, vector_4, 11).m128d_f64[0];
                    *(uint32 *)arg_3 = value_3;
                    return value_2 != value_3;
                }
            }
        }
    }
    return result;
}
#endif

// Probably: widget function drawing a bar in the window. Careful: this C does not know where the original gets
// xmm4_8, xmm5_8 from; the ELF uses the exact code.
int64 PC_CALL draw_vise_progress_bar(double amount_1, double amount_2, double amount_3, double amount_4) {
    int64 result, value_1;
    float amount_5, amount_8, amount_9;
    Vec128 vector_1, vector_2, vector_3, inserted, vector_4, vector_5, vector_6, vector_7, vector_8;
    double amount_6, amount_7, amount_10, amount_11, amount_12, amount_13;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint32 buffer_1[4];

    // Never set in the original either: leftovers of the registers.
    amount_12 = 0;
    amount_13 = 0;
    result = (uint32)result;
    value_1 = vise_data_3be490[(uint32)result];
    if (value_1) {
        amount_5 = *(float *)&vise_int_1ed7bc;
        vector_1 = (Vec128)(uint32)vise_int_1ed7bc;
        vector_1.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, *(float *)&vise_int_1ed7bc), AS(vec_f4, *(float *)&int_16c594)));
        *(uint64 *)&amount_6 = AT(uint32, value_1, 60);
        vector_2 = (Vec128)AT(uint32, value_1, 68);
        vector_3 = AS(Vec128, 0);
        vector_3.m128_f32[0] = AT(float, value_1, 64) + 0.0;
        AT(uint32, value_1, 76) = vector_3.m128_i32[0];
        AT(uint32, value_1, 80) = vector_2.m128_i32[0];
        inserted = mm_insert_ps((Vec128)AT(uint32, value_1, 72), (Vec128)AT(uint32, value_1, 88), 16);
        amount_7 = *(double *)vector_1.m128_u64;
        vector_4 = mm_insert_ps(vector_1, vector_3, 16);
        vector_5 = mm_blendv_ps(mm_max_ps(vector_4, inserted), vector_4, mm_cmpunord_ps(inserted, inserted));
        *(float *)&amount_7 = *(float *)&amount_7 + vector_2.m128_f32[0];
        mm_storel_ps((double *)(value_1 + 84), vector_5);
        vector_6 = (Vec128)AT(uint32, value_1, 92);
        vector_8 = vector_2;
        vector_7 = mm_cmpunord_ss(vector_6, vector_6);
        vector_8.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, vector_2.m128_f32[0] + vector_5.m128_f32[0]), AS(vec_f4, vector_6.m128_f32[0])));
        AT(uint32, value_1, 92) =
            mm_andnot_ps(vector_7, vector_8).m128_u32[0] | vector_7.m128_i32[0] & AS_UINT32(vector_2.m128_f32[0] + vector_5.m128_f32[0]);
        AT(uint32, value_1, 64) = LOW32(amount_6);
        AT(float, value_1, 68) = (float)((float)(amount_5 * *(float *)&int_16c680) + vector_5.m128_f32[0]) + vector_2.m128_f32[0];
        AT(uint32, value_1, 72) = 0;
        amount_8 = AT(float, value_1, 44);
        *(float *)buffer_1 = amount_8;
        buffer_1[1] = vector_2.m128_i32[0];
        amount_9 = AT(float, value_1, 52);
        *(float *)&buffer_1[2] = amount_9;
        buffer_1[3] = LOW32(amount_7);
        if (!AT(uint8, value_1, 42) && amount_8 < amount_9) {
            *(uint64 *)&amount_10 = AT(uint32, value_1, 48);
            if (*(float *)&amount_10 < *(float *)&amount_7) {
                *(uint64 *)&amount_11 = AT(uint32, value_1, 56);
                if (vector_2.m128_f32[0] < *(float *)&amount_11) {
                    if (*(float *)&amount_10 > vector_2.m128_f32[0] || *(float *)&amount_7 > *(float *)&amount_11) {
                        push_clip_rect((float *)(value_1 + 44), amount_10, *(double *)vector_2.m128_u64, amount_7, amount_11, amount_6,
                                       *(double *)vector_8.m128_u64);
                        ((int64 (*)())draw_bordered_box)(buffer_1, &vise_data_1bb4fc, 0.0);
                        return push_clip_rect(0, 0.0, *(double *)vector_2.m128_u64, amount_7, amount_11, amount_12, amount_13);
                    } else {
                        return ((int64 (*)())draw_bordered_box)(buffer_1, &vise_data_1bb4fc, 0.0);
                    }
                }
            }
        }
    }
    return result;
}

// Moves the layout cursor next to the previous widget. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
int64 set_window_cursor_same_line(double amount_1) {
    int64 result;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    AT(float, result, 64) = (float)(*(float *)&vise_int_1ed7bc * *(float *)&int_16c5f8) + AT(float, result, 76);
    AT(uint64, result, 68) = AT(uint64, result, 80);
    return result;
}

// Saves a style color and sets a new one. Careful: this C does not know where the original gets rax from; the
// ELF uses the exact code.
int64 push_vise_style_color(double amount_1, double amount_2, float amount_3, float amount_4, int64 arg_1, int64 arg_2, uint32 arg_3,
                            int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 value_1, value_2, value_3, value_4, result;
    int a9a, a10a;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 1;
    if (arg_3 < 6)
        value_2 = arg_3;
    value_3 = 5 * value_1;
    vise_data_3be4c0[value_3] = value_2;
    value_4 = 16 * value_2;
    *(uint128 *)&vise_data_3be4c0[value_3 + 1] = *(uint128 *)((char *)&vise_data_3be410 + value_4);
    *(float *)((char *)&vise_data_3be410 + value_4) = amount_3;
    *(float *)((char *)&vise_data_3be410 + value_4 + 4) = amount_4;
    *(uint32 *)((char *)&vise_data_3be410 + value_4 + 8) = a9a;
    *(uint32 *)((char *)&vise_data_3be410 + value_4 + 12) = a10a;
    result = (uint32)(value_1 + 1);
    vise_int_3be404 = result;
    return result;
}

// Restores a number of saved style colors.
uint64 pop_vise_style_colors(int64 arg_1, int64 arg_2, int arg_3) {
    uint64 result;
    int value_1;
    uint128 *pointer_1;

    pointer_1 = (uint128 *)((char *)&vise_data_3be4c0 + 20 * result - 16);
    do {
        if (result <= 0x40)
            vise_data_3be410[*((uint32 *)pointer_1 - 1)] = *pointer_1;
        value_1 = result - 1;
        if (arg_3 < 2)
            break;
        --arg_3;
        pointer_1 = (uint128 *)((char *)pointer_1 - 20);
    } while (result-- > 1);
    vise_int_3be404 = value_1;
    return result;
}

// Moves the focus to the nearest widget in a direction.
int64 move_vise_widget_focus(int64 arg_1, uint32 arg_2, int arg_3, int arg_4, char arg_5, double amount_1) {
    int64 result, value_1, value_2, i;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6;
    float amount_2, amount_3;
    float *pointer_1;
    float *pointer_2;
    float *pointer_3;
    float *pointer_4;
    float *pointer_5;
    float *pointer_6;
    float *pointer_7;

    result = arg_2;
    value_1 = AT(uint32, arg_1, 10240);
    if ((int)value_1 > 0) {
        value_2 = (uint32)result;
        pointer_1 = (float *)(arg_1 + 40LL * (int)result + 16);
        pointer_2 = (float *)(arg_1 + 40LL * (int)result + 20);
        pointer_3 = (float *)(arg_1 + 40LL * (int)result + 28);
        pointer_4 = (float *)(arg_1 + 40LL * (int)result + 24);
        pointer_5 = (float *)(arg_1 + 16);
        vector_1 = AS(Vec128, 0);
        for (i = 0; i != value_1; ++i) {
            pointer_6 = pointer_4;
            pointer_7 = pointer_5;
            if (arg_3 <= 0) {
                if (arg_3 < 0) {
                    pointer_6 = (float *)(arg_1 + 40 * i + 24);
                    pointer_7 = pointer_1;
                } else if (arg_4 <= 0) {
                    pointer_6 = pointer_5 + 3;
                    pointer_7 = pointer_2;
                } else {
                    pointer_7 = (float *)(arg_1 + 40 * i + 20);
                    pointer_6 = pointer_3;
                }
            }
            if (value_2 != i) {
                amount_2 = *pointer_7 - *pointer_6;
                if (*(float *)&int_16c684 <= amount_2 && (arg_5 || *((uint64 *)pointer_5 - 1) == *((uint64 *)pointer_1 - 1))) {
                    if (arg_3) {
                        vector_3 = (Vec128) * (uint32 *)pointer_2;
                        vector_2 = (Vec128) * ((uint32 *)pointer_5 + 1);
                        vector_2.m128_f32[0] = vector_2.m128_f32[0] - *pointer_3;
                        vector_3.m128_f32[0] = vector_3.m128_f32[0] - pointer_5[3];
                    } else {
                        vector_3 = (Vec128) * (uint32 *)pointer_1;
                        vector_2 = (Vec128) * (uint32 *)pointer_5;
                        vector_2.m128_f32[0] = vector_2.m128_f32[0] - *pointer_4;
                        vector_3.m128_f32[0] = vector_3.m128_f32[0] - pointer_5[2];
                    }
                    vector_4 = mm_cmpunord_ss(vector_2, vector_2);
                    vector_5 = mm_and_ps(vector_4, vector_3);
                    vector_3.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, vector_3.m128_f32[0]), AS(vec_f4, vector_2.m128_f32[0])));
                    vector_6 = mm_or_ps(mm_andnot_ps(vector_4, vector_3), vector_5);
                    amount_3 = 0.0;
                    vector_6.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, vector_6.m128_f32[0]), AS(vec_f4, 0.0)) * *(float *)&int_16c910);
                    if (*((uint64 *)pointer_5 - 1) != *((uint64 *)pointer_1 - 1))
                        amount_3 = *(float *)&int_16c9f4;
                    vector_6.m128_f32[0] = (float)(vector_6.m128_f32[0] + amount_2) + amount_3;
                    if ((uint32)result == (uint32)value_2 || vector_1.m128_f32[0] > vector_6.m128_f32[0])
                        result = (uint32)i;
                    else
                        vector_6 = vector_1;
                    vector_1 = vector_6;
                }
            }
            pointer_5 += 10;
        }
    }
    return result;
}

// Draws the slider bar, fill and texts.
int64 draw_slider_contents(float **pointer_1, double amount_1, double amount_2) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10;
    float amount_3, amount_4, amount_9, amount_10;
    int64 strlen_2;
    double amount_5, text_width, amount_6, amount_7, amount_8;
    int32 value_1;
    float *pointer_2;
    float *pointer_3;
    void *pointer_4;
    int32 *pointer_5;
    float *pointer_6;

    vector_1 = (Vec128) * (uint32 *)*pointer_1;
    vector_2 = vector_1;
    vector_2.m128_f32[0] = vector_1.m128_f32[0] + vector_1.m128_f32[0];
    vector_3 = (Vec128)(uint32)int_16ca00;
    vector_3.m128_f32[0] = *(float *)&int_16ca00 * vector_1.m128_f32[0];
    amount_3 = **pointer_1;
    vector_1.m128_f32[0] = *pointer_1[1];
    amount_4 = vector_2.m128_f32[0];
    vector_10 = vector_2;
    vector_1.m128_f32[0] = vector_1.m128_f32[0] - (float)(vector_2.m128_f32[0] + vector_2.m128_f32[0]);
    vector_4 = (Vec128) * (uint32 *)pointer_1[2];
    vector_4.m128_f32[0] = vector_4.m128_f32[0] * vector_1.m128_f32[0];
    vector_5 = mm_cmpunord_ss(vector_3, vector_3);
    vector_6 = mm_and_ps(vector_5, vector_4);
    vector_4.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, vector_4.m128_f32[0]), AS(vec_f4, vector_3.m128_f32[0])));
    vector_9 = mm_or_ps(mm_andnot_ps(vector_5, vector_4), vector_6);
    pointer_2 = pointer_1[3];
    vector_7 = AS(Vec128, 0);
    vector_7.m128_f32[0] = *(double *)pointer_1[4];
    vector_7.m128_f32[0] =
        (float)(vector_7.m128_f32[0] * (float)(vector_1.m128_f32[0] - vector_9.m128_f32[0])) + (float)(*pointer_2 + amount_4);
    vector_8 = vector_7;
    amount_10 = amount_3 * *(float *)&int_16c6d0;
    strlen_2 = strlen();
    draw_widget_frame(pointer_2, **(uint8 **)pointer_1[6], &vise_data_1bb4bc, &vise_data_1bb4cc);
    value_1 = vector_7.m128_i32[0];
    pointer_3 = pointer_1[3];
    vector_7.m128_i32[0] = vector_10.m128_i32[0];
    mm_storel_ps(&amount_8, mm_add_ps(mm_insert_ps((Vec128) * ((uint32 *)pointer_3 + 1), vector_8, 16),
                                      mm_insert_ps(vector_10, (Vec128)vector_9.m128_u32[0], 16)));
    amount_9 = pointer_3[3] - vector_7.m128_f32[0];
    *(uint64 *)&amount_5 = *(uint32 *)*pointer_1;
    *(float *)&amount_5 = *(float *)&amount_5 * *(float *)&int_16c910;
    pointer_4 = &vise_data_1bb4dc;
    if (!**(uint8 **)pointer_1[6])
        pointer_4 = &vise_data_1bb4ec;
    ((int64 (*)())draw_bordered_box)(&value_1, pointer_4, amount_5);
    pointer_5 = (int32 *)pointer_1[1];
    vector_9.m128_f32[0] = *pointer_1[3];
    vector_10.m128_i32[0] = *pointer_5;
    *(uint64 *)&text_width = (uint32)int_16c6d0;
    *(float *)&text_width = *(float *)&int_16c6d0 * *(float *)&vise_int_1ed7bc;
    *(float *)&text_width = get_text_width(*(uint64 *)pointer_1[5], strlen_2, text_width);
    *(uint64 *)&amount_6 = vector_10.m128_u32[0];
    *(float *)&amount_6 = (float)((float)(vector_10.m128_f32[0] - *(float *)&text_width) * *(float *)&int_16c700) + vector_9.m128_f32[0];
    draw_overlay_text_9426c(*(uint64 *)pointer_1[5], strlen_2, &vise_data_3be420, AS(vec_f4, amount_6),
                            AS(vec_f4, (float)(**pointer_1 * *(float *)&int_16c7a8) + pointer_1[3][1]), AS(vec_f4, amount_10));
    pointer_6 = pointer_1[3];
    *(float *)&amount_6 = *(float *)&int_16c7a8 * **pointer_1;
    *(uint64 *)&amount_7 = *((uint32 *)pointer_6 + 2);
    *(float *)&amount_7 = *(float *)&amount_7 + *(float *)&amount_6;
    {
        draw_overlay_text_9426c(*(uint64 *)pointer_1[7], *(uint64 *)pointer_1[8], &vise_data_3be420, AS(vec_f4, amount_7),
                                AS(vec_f4, *(float *)&amount_6 + pointer_6[1]), AS(vec_f4, amount_10));
        return 0;
    }
}

// Draws a widget's background with focus highlight.
int64 draw_widget_frame(Vec128 *pointer_1, int arg_1, int64 arg_2, int64 arg_3) {
    float amount_1;
    Vec128 vector_1;
    uint128 buffer_1[2];

    amount_1 = *(float *)&vise_int_1ed7bc;
    if (arg_1) {
        vector_1 = mm_add_ps(
            mm_mul_ps(mm_shuffle_ps((Vec128)(uint32)vise_int_1ed7bc, (Vec128)(uint32)vise_int_1ed7bc, 0), (Vec128)vise_block_16c490),
            *pointer_1);
        buffer_1[0] = (uint32)vise_int_1ed7bc;
        ((int64 (*)())draw_bordered_box)(&vector_1, &vise_data_1bb4dc, *(float *)&int_16c888 * *(float *)&vise_int_1ed7bc);
        if (*(float *)&int_16c594 > AT(float, arg_3, 12)) {
            vector_1 = (Vec128)vise_block_16ba50;
            ((int64 (*)())draw_bordered_box)(pointer_1, &vector_1, *(float *)&int_16c7a8 * *(float *)buffer_1);
        }
        arg_2 = arg_3;
        amount_1 = *(float *)buffer_1;
    }
    return ((int64 (*)())draw_bordered_box)(pointer_1, arg_2, amount_1 * *(float *)&int_16c7a8);
}

// Draws the text of a text widget.
int64 draw_text_widget_contents(int64 arg_1, double amount_1) {
    int64 value_1, strlen_2;
    float amount_2, amount_3;

    amount_2 = **(float **)arg_1;
    amount_3 = *(float *)(*(uint64 *)arg_1 + 4LL) + **(float **)(arg_1 + 8);
    value_1 = **(uint64 **)(arg_1 + 16);
    strlen_2 = strlen();
    {
        draw_overlay_text_9426c(value_1, strlen_2, &vise_data_3be420, AS(vec_f4, amount_2), AS(vec_f4, amount_3),
                                AS(vec_f4, **(float **)(arg_1 + 24)));
        return 0;
    }
}

// Draws a button's frame and label.
int64 draw_button_contents(float **pointer_1, double amount_1, double amount_2, double amount_3) {
    ((int64 (*)())draw_widget_frame)(*pointer_1, *(uint8 *)pointer_1[1], &vise_data_3be430, &vise_data_3be440, amount_1, amount_2,
                                     amount_3);
    return ((long (*)())draw_overlay_text_9426c)(*(uint64 *)pointer_1[3], *(uint64 *)pointer_1[4], &vise_data_3be420,
                                                 AS(vec_f4, (float)(*(float *)&int_16c5f8 * *pointer_1[2]) + **pointer_1),
                                                 AS(vec_f4, (float)(*(float *)&int_16c7a8 * *pointer_1[2]) + (*pointer_1)[1]),
                                                 AS(vec_f4, *pointer_1[2] * *(float *)&int_16c6d0));
}

// Draws a check box with its mark and label.
int64 draw_checkbox_contents(int64 arg_1, double amount_1, double amount_2, double amount_3) {
    Vec128 vector_1, vector_2;
    Vec128 buffer_1[2];

    ((int64 (*)())draw_widget_frame)(*(uint64 *)arg_1, **(uint8 **)(arg_1 + 8), &vise_data_1bb4bc, &vise_data_1bb4cc, amount_1, amount_2,
                                     amount_3);
    if (***(uint32 ***)(arg_1 + 16)) {
        vector_1 = mm_shuffle_ps((Vec128) * *(uint32 **)(arg_1 + 24), (Vec128) * *(uint32 **)(arg_1 + 24), 0);
        vector_2 = mm_sub_ps(*(Vec128 *)*(uint64 *)arg_1, vector_1);
        vector_2.m128_u64[0] = mm_add_ps(*(Vec128 *)*(uint64 *)arg_1, vector_1).m128_u64[0];
        buffer_1[0] = vector_2;
        ((int64 (*)())draw_bordered_box)(buffer_1, &vise_data_1bb4dc, **(float **)(arg_1 + 32) * *(float *)&int_16c910);
    }
    return ((long (*)())draw_overlay_text_9426c)(
        **(uint64 **)(arg_1 + 48), **(uint64 **)(arg_1 + 56), &vise_data_3be420,
        AS(vec_f4, *(float *)(*(uint64 *)arg_1 + 8LL) + (float)(*(float *)&int_16c7a8 * **(float **)(arg_1 + 32))),
        AS(vec_f4, (float)(*(float *)&int_16c7a8 * **(float **)(arg_1 + 32)) + *(float *)(AT(uint64, arg_1, 40) + 4LL)),
        AS(vec_f4, **(float **)(arg_1 + 32) * *(float *)&int_16c6d0));
}

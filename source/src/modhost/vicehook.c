// ============================================================================
//  Vicehook
//  The interface of ViceHook for its plugins.
//
//  In this file:
//    Vicehook                                     44
// ============================================================================

#include "functions.h"

// ============================================================================
//  Vicehook
// ============================================================================

// Copies game memory to a mod buffer after range checks.
int64 read_game_memory_for_mod(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    uint64 translate_image_address_2;
    const void *translate_image_address_3;

    value_1 = 0;
    if (arg_2) {
        if ((uint64)(arg_3 - 67108865) >= 0xFFFFFFFFFC000000LL) {
            translate_image_address_2 = translate_image_address(arg_1, arg_3);
            if (translate_image_address_2) {
                translate_image_address_3 = (const void *)translate_image_address_2;
                if (is_memory_readable(translate_image_address_2, arg_3)) {
                    if ((uint32)copy_bytes_and_succeed((void *)arg_2, translate_image_address_3, arg_3)) {
                        replace_person_pointers_in_copy(translate_image_address_3, arg_2, arg_3);
                        return 1;
                    }
                }
            }
        }
    }
    return value_1;
}

// Copies mod data into the game image after range checks.
int64 write_game_image_memory(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;
    uint64 value_2;

    LOW32(value_1) = 0;
    if (arg_2) {
        if ((uint64)(arg_3 - 67108865) >= 0xFFFFFFFFFC000000LL) {
            value_2 = arg_1 - get_game_image_base();
            if (value_2 >= get_game_image_size()) {
                if ((uint8)is_memory_writable())
                    return (uint32)copy_bytes_and_succeed((void *)arg_1, (const void *)arg_2, arg_3) != 0;
            }
        }
    }
    return (uint32)value_1;
}

// Stores a mod callback in one of eight slots and subscribes it.
int64 register_event_callback(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, result;

    value_1 = 0;
    while (!arg_3 || *(uint64 *)((char *)&vicehook_data_3603b0 + value_1)) {
        value_1 += 24;
        if (value_1 == 192)
            return 0;
    }
    result = export_register_event_callback(arg_1, arg_2, dispatch_event_callback, (int64)&vicehook_data_3603b0 + value_1);
    *(uint64 *)((char *)&vicehook_data_3603b0 + value_1) = arg_3;
    *(uint64 *)((char *)&vicehook_data_3603b0 + value_1 + 8) = arg_4;
    *(uint32 *)((char *)&vicehook_data_3603b0 + value_1 + 16) = result;
    if ((uint32)result)
        return result;
    *(uint64 *)((char *)&vicehook_data_3603b0 + value_1) = 0;
    return 0;
}

// Switches to a mod thread block and calls the stored callback.
int64 dispatch_event_callback(int64 arg_1, int64 arg_2, uint64 *pointer_1) {
    uint32 current_caller_mod;
    int64 current_caller_mod_2, main_thread_block;
    int buffer_1[7];

    current_caller_mod = find_current_caller_mod();
    current_caller_mod_2 = current_caller_mod;
    enter_mod_context(buffer_1, current_caller_mod, 5);
    if (*pointer_1) {
        main_thread_block = get_main_thread_block();
        if ((uint8)switch_thread_block_start(main_thread_block))
            ((void (*)(int64, int64, int64, int64, uint64))*pointer_1)(main_thread_block, current_caller_mod_2, arg_2, arg_1, pointer_1[1]);
    }
    return leave_mod_context(buffer_1);
}

// Frees the callback slot with the given id.
int64 unregister_event_callback(int arg_1) {
    int64 value_1;

    value_1 = 0;
    while (!*(uint64 *)((char *)&vicehook_data_3603b0 + value_1) || *(uint32 *)((char *)&vicehook_data_3603b0 + value_1 + 16) != arg_1) {
        value_1 += 24;
        if (value_1 == 192)
            return 0;
    }
    *(uint64 *)((char *)&vicehook_data_3603b0 + value_1) = 0;
    return export_unregister_event_callback(*(int64 *)&arg_1);
}

// Logs that watching natives is not possible for DLLs.
int64 refuse_native_watch(int arg_1, int64 arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    write_log_line_cc1cc("nativeWatch 0x%llx: not for DLLs", arg_1);
    return 0;
}

// False when the name is one of the two plugin reload functions.
bool is_not_reload_function_name(int64 arg_1) {
    int64 value_1;
    int strcmp_2;
    bool value_2;

    value_1 = 0;
    do {
        strcmp_2 = strcmp();
        if (!strcmp_2)
            break;
        value_2 = value_1 == 8;
        value_1 += 8;
    } while (!value_2);
    return strcmp_2 != 0;
}

// Always returns zero.
int64 gameStoryKnown(void) {
    return 0;
}

// Returns the loader and game version text.
int64 get_host_description_text(int64 arg_1, uint32 arg_2) {
    return copy_text_to_buffer(aGoodloaderEboo, arg_1, arg_2);
}

// Returns the path of the ViceHook log.
int64 get_log_file_path(int64 arg_1, int64 arg_2) {
    return copy_text_to_buffer(aCGoodloaderVic, arg_1, arg_2);
}

// Returns the game edition and version text.
int64 get_game_edition_text(int64 arg_1, uint32 arg_2) {
    return copy_text_to_buffer(aXboxSeries1021, arg_1, arg_2);
}

// Returns a fixed number.
int64 get_fixed_build_number(void) {
    return 1794606036;
}

// Formats the loader version.
int64 get_loader_version_text(int64 arg_1, uint32 arg_2) {
    uint8 buffer_1[80];

    export_get_game_version();
    measure_text_length_import();
    return copy_text_to_buffer(buffer_1, arg_1, arg_2);
}

// Returns a fixed text about engine patterns.
int64 get_pattern_status_text(int64 arg_1, int64 arg_2) {
    return copy_text_to_buffer(a0Of0EnginePatt, arg_1, arg_2);
}

// Returns the game base and also its size if wanted.
int64 get_game_module_range(int64 arg_1) {
    if (arg_1)
        return store_size_return_base((uint64 *)arg_1);
    else
        return get_game_image_base();
}

// Stores the game image size and returns its base.
int64 store_size_return_base(uint64 *pointer_1) {
    *pointer_1 = get_game_image_size();
    return get_game_image_base();
}

// Loads a built-in module by name.
int64 load_api_module_by_name(int64 arg_1) {
    return load_builtin_module_by_name(arg_1);
}

// Copies the name of a loaded module and a status number.
int64 get_module_name_text(int64 arg_1, int64 arg_2, uint32 arg_3, int *pointer_1) {
    int value_1;
    int64 *loaded_mod;

    loaded_mod = (int64 *)get_loaded_mod_by_index(arg_1);
    if (pointer_1) {
        value_1 = 127;
        if (loaded_mod)
            value_1 = 0;
        *pointer_1 = value_1;
    }
    if (loaded_mod)
        return copy_text_to_buffer(*loaded_mod, arg_2, arg_3);
    copy_text_to_buffer(&data_15b0c2, arg_2, arg_3);
    return 0xFFFFFFFFLL;
}

// Returns an empty text.
int64 return_empty_text_first(int64 arg_1, int64 arg_2, int64 arg_3) {
    return copy_text_to_buffer(&data_15b0c2, arg_2, arg_3);
}

// Logs that reloading mods is not possible.
int64 refuse_mod_reload(int64 arg_1, int arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    return write_log_line_cc1cc(aTheModAsksToRe, arg_2, arg_3, arg_4, arg_5, arg_6);
}

// Does nothing.
void ignore_reload_call(void) {
    ;
}

extern _UNKNOWN inside_6baf5;

// Checks size and version of a structure before using it. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 check_mod_info_header(uint32 *pointer_1) {
    if (!pointer_1 || *pointer_1 < 0x20u || pointer_1[1] != 1)
        continue_at(inside_6baf5);
    return check_mod_info_base(pointer_1);
}

// Returns 3 if the structure names another game base.
int64 check_mod_info_base(int64 arg_1) {
    int64 value_1;

    value_1 = AT(uint64, arg_1, 8);
    return 3 * (uint32)(value_1 != get_game_image_base());
}

// Returns zero.
int64 return_zero_first(void) {
    return 0;
}

// Returns zero.
int64 return_zero_second(void) {
    return 0;
}

// Sets the output count to zero.
int64 report_empty_count(int64 arg_1, uint32 *pointer_1) {
    if (pointer_1)
        *pointer_1 = 0;
    return 0;
}

// Handles a reload request or reload key for a ViceHook plugin.
int64 request_plugin_reload(int arg_1, int64 arg_2, int arg_3) {
    uint32 value_1;
    int value_2;
    void (*value_3)(void);

    ensure_vicehook_keys_loaded();
    if (arg_3) {
        value_1 = 0;
        if (arg_1 && vicehook_int_3865d4 == arg_1) {
            vicehook_int_3865d4 = 0;
            LOW8(value_1) = 1;
        }
    } else {
        value_2 = vicehook_int_3865d8;
        value_1 = 0;
        if (arg_1 && (vicehook_int_3865d8 == arg_1 || vicehook_int_3865dc == arg_1)) {
            vicehook_int_3865d4 = arg_1;
            if (!(uint8)arg_2 && vicehook_int_3865dc == arg_1) {
                value_3 = (void (*)(void))find_script_api_function(aRequestpluginr);
                value_3();
            }
            LOW8(value_1) = 1;
            if (!(uint8)arg_2 && value_2 == arg_1)
                write_log_line_cc1cc(aTheKeyOfViceho);
        }
    }
    return value_1;
}

extern _UNKNOWN inside_86bd6;

// Loads the ViceHook key settings once. Careful: it goes on inside of another function, and this C does not show
// what it hands over; the ELF uses the exact code.
int64 ensure_vicehook_keys_loaded(void) {
    if (vicehook_byte_3865e0)
        continue_at(inside_86bd6);
    return (int64)load_vicehook_keys();
}

// Reads the reload and console keys from ViceHook.ini.
int *load_vicehook_keys(void) {
    char value_1, value_3, value_6, value_7;
    int64 value_2, import_thunk_libc_1a8_2, value_4;
    uint32 import_thunk_libc_1a8_3;
    bool value_5;
    int *result;
    uint8 buffer_1[32];

    value_1 = 0;
    value_2 = 0;
    do {
        LOW8(result) = read_ini_string(aCGoodloaderVic_0, aKeys, (int64)vicehook_pointer_1ec7f0[value_2], &value_6, 0x20u);
        if (!(uint8)result)
            goto LABEL_25;
        value_3 = value_6;
        if (value_6 == 48) {
            if ((value_7 & 0xDF) != 0x58)
                goto LABEL_15;
            import_thunk_libc_1a8_2 = import_thunk_libc_1a8();
            value_4 = 255;
        } else {
            if ((value_6 & 0xDF) != 0x46 || !value_7) {
            LABEL_15:
                if ((uint32)strstr()) {
                    if ((uint32)strstr() && (uint32)strstr()) {
                        import_thunk_libc_1a8_3 = 8;
                        while (1) {
                            if (import_thunk_libc_1a8_3 - 219 <= 0xFFFFFFE7) {
                                format_key_name(import_thunk_libc_1a8_3, buffer_1, 0x18u);
                                if (!(uint32)strstr())
                                    break;
                            }
                            if (++import_thunk_libc_1a8_3 == 255)
                                goto LABEL_22;
                        }
                    } else {
                        import_thunk_libc_1a8_3 = 9 * ((value_3 & 0xDF) == 73) + 36;
                    }
                } else {
                LABEL_22:
                    import_thunk_libc_1a8_3 = 0;
                }
                goto LABEL_24;
            }
            import_thunk_libc_1a8_2 = import_thunk_libc_1a8() + 111;
            value_4 = 136;
        }
        import_thunk_libc_1a8_3 = 0;
        if (import_thunk_libc_1a8_2 > 0 && import_thunk_libc_1a8_2 < value_4 && (uint32)(import_thunk_libc_1a8_2 - 8) <= 0xF6) {
            if ((uint32)(import_thunk_libc_1a8_2 - 219) >= 0xFFFFFFE8)
                LOW32(import_thunk_libc_1a8_2) = 0;
            import_thunk_libc_1a8_3 = import_thunk_libc_1a8_2;
        }
    LABEL_24:
        result = vicehook_int_3865d8;
        vicehook_int_3865d8[value_2] = import_thunk_libc_1a8_3;
    LABEL_25:
        value_2 = 1;
        value_5 = (((uint8)vicehook_byte_3865e0 | (uint8)value_1) & 1) == 0;
        value_1 = 1;
    } while (value_5);
    vicehook_byte_3865e0 = 1;
    return result;
}

// Per frame work for ViceHook: timing of mods and update checks.
int64 update_vicehook_frame(char *text_1) {
    uint64 value_1, value_7, value_9, value_14, value_16;
    int64 value_2, value_3, crash_time_stamp, crash_time_stamp_2, i, value_6, value_8, value_10, value_11, value_12, value_20, value_21,
        value_22, value_25;
    int64 value_26, value_27, j, result, value_30, value_33, crash_time_stamp_3;
    int value_4, value_17, value_18, value_24, value_28, package_file_index, value_35;
    uint32 value_5, value_34, value_36;
    Vec128 si128, vector_6, vector_12;
    Vec128 vector_1, vector_2, vector_4, vector_5, vector_7, vector_9, vector_10, vector_11, vector_13, vector_14;
    double amount_1, amount_4, amount_5, amount_8;
    Vec128 vector_3, vector_8;
    float amount_2, amount_3, amount_6, amount_7, amount_9;
    bool value_13, value_19, value_23;
    char value_15, value_31, value_37;
    int16 value_32;
    uint128 *pointer_1;
    uint64 *pointer_2;
    uint64 *pointer_3;
    const char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    uint64 *pointer_4;
    const char *text_6;
    uint64 *pointer_5;
    int *pointer_6;
    void (*value_29)(void);
    const char *file_slot_table;
    const char *package_file_name;
    char buffer_1[112];
    char buffer_2[160];
    int64 buffer_3[5];

    if (!vicehook_byte_386d30 && read_ini_string(aCGoodloaderVic_0, aD_1, &vicehook_data_1a05fe, &value_32, 8u) && value_32 == 49) {
        if (!vicehook_byte_386d10)
            write_log_line_cc1cc(aPerfOnTheTimeE);
        vicehook_byte_386d10 = 1;
    }
    vicehook_byte_386d30 = 1;
    value_1 = __rdtsc();
    value_2 = HIGH32(value_1);
    value_3 = (uint32)value_1;
    crash_time_stamp = get_crash_time_stamp();
    crash_time_stamp_2 = crash_time_stamp;
    value_4 = int_203d50;
    value_5 = 32;
    if ((uint32)int_203d50 < 0x20)
        value_5 = int_203d50;
    if ((uint64)(crash_time_stamp - vicehook_long_386d38) >= 0x7A121) {
        pointer_1 = &vicehook_data_386618;
        for (i = 0; i != 32; ++i) {
            *((uint64 *)pointer_1 - 1) = data_2a3260[i];
            *pointer_1 = 0;
            pointer_1[1] = 0;
            pointer_1 = (uint128 *)((char *)pointer_1 + 56);
        }
        vicehook_long_386d40 = 0;
        vicehook_int_386d48 = 0;
        vicehook_int_386d4c = 0;
    }
    vicehook_long_386d38 = crash_time_stamp;
    if (value_4) {
        pointer_2 = (uint64 *)&vicehook_data_386630;
        value_6 = 0;
        do {
            value_7 = data_2a3260[value_6] - *(pointer_2 - 4);
            *(pointer_2 - 4) = data_2a3260[value_6];
            *(pointer_2 - 3) += value_7;
            *(pointer_2 - 1) += value_7;
            if (value_7 > *(pointer_2 - 2))
                *(pointer_2 - 2) = value_7;
            if (value_7 > *pointer_2)
                *pointer_2 = value_7;
            ++value_6;
            pointer_2 += 7;
        } while (value_5 != value_6);
    }
    ++vicehook_int_386d4c;
    ++vicehook_int_386d48;
    value_8 = vicehook_long_386d40;
    value_9 = crash_time_stamp_2 - vicehook_long_386d40;
    if (!vicehook_long_386d40 || value_9 >= 0xF4240) {
        value_10 = (value_2 << 32) | value_3;
        if (vicehook_long_386d40) {
            si128 = mm_load_si128((const Vec128 *)&block_16b380);
            vector_1 = mm_sub_pd((Vec128)mm_unpacklo_epi32((Vec128)(uint64)(value_10 - vicehook_long_386d50), si128), (Vec128)block_16b100);
            vector_2 = mm_sub_pd((Vec128)mm_unpacklo_epi32((Vec128)value_9, si128), (Vec128)block_16b100);
            *(double *)&vicehook_long_386d58 =
                mm_hadd_pd(vector_1, vector_1).m128d_f64[0] * *(double *)&long_16d310 / mm_hadd_pd(vector_2, vector_2).m128d_f64[0];
        }
        crash_time_stamp_3 = crash_time_stamp_2;
        value_33 = value_10;
        value_36 = value_5;
        value_35 = value_4;
        if (value_4) {
            value_11 = value_5;
            pointer_3 = (uint64 *)&vicehook_data_386618;
            text_2 = (const char *)&data_203ea0;
            amount_1 = *(double *)&vicehook_long_386d58;
            vector_3 = (Vec128)block_16b380;
            vector_4 = (Vec128)block_16b100;
            amount_2 = *(float *)&int_16c888;
            text_3 = (char *)&vicehook_data_386610;
            value_12 = 0;
            do {
                if (amount_1 <= 0.0) {
                    text_4 = &text_3[56 * value_12 + 8];
                    vector_6 = AS(Vec128, 0);
                    amount_3 = 0.0;
                } else {
                    vector_5 = mm_sub_pd((Vec128)mm_unpacklo_ps((Vec128)pointer_3[1], vector_3), vector_4);
                    vector_6 = (Vec128)mm_hadd_pd(vector_5, vector_5);
                    *(double *)vector_6.m128i_i64 = *(double *)vector_6.m128i_i64 / amount_1;
                    *(float *)vector_6.m128i_i32 = *(double *)vector_6.m128i_i64;
                    if (vicehook_int_386d4c) {
                        vector_7 = mm_sub_pd((Vec128)mm_unpacklo_ps((Vec128)*pointer_3, vector_3), vector_4);
                        amount_3 = mm_hadd_pd(vector_7, vector_7).m128d_f64[0] / amount_1 / (double)vicehook_int_386d4c;
                    } else {
                        amount_3 = 0.0;
                    }
                    text_4 = (char *)pointer_3;
                }
                *((float *)pointer_3 + 8) = amount_3;
                *((float *)pointer_3 + 9) =
                    AS(float, fmaxf(AS(vec_f4, *(float *)vector_6.m128i_i32), AS(vec_f4, *((float *)pointer_3 + 10))));
                *((uint32 *)pointer_3 + 10) = mm_cvtsi128_si32(vector_6);
                pointer_3[1] = 0;
                *(uint64 *)text_4 = 0;
                if (amount_3 > amount_2 && !*((uint8 *)pointer_3 + 44)) {
                    *((uint8 *)pointer_3 + 44) = 1;
                    text_5 = text_3;
                    measure_text_length_import();
                    write_log_line_cc1cc("%s takes %s ms of every frame", text_2, buffer_2);
                    text_3 = text_5;
                    amount_2 = *(float *)&int_16c888;
                    vector_4 = (Vec128)block_16b100;
                    vector_3 = (Vec128)block_16b380;
                    amount_1 = *(double *)&vicehook_long_386d58;
                }
                ++value_12;
                pointer_3 += 7;
                text_2 += 192;
                --value_11;
            } while (value_11);
            value_8 = vicehook_long_386d40;
            value_10 = value_33;
            crash_time_stamp_2 = crash_time_stamp_3;
            value_4 = value_35;
        }
        if (value_8) {
            if ((uint32)get_game_tick_time() - vicehook_int_386d60 < 0x2710) {
            LABEL_66:
                vicehook_int_386d4c = 0;
                vicehook_long_386d40 = crash_time_stamp_2;
                vicehook_long_386d50 = value_10;
                goto LABEL_67;
            }
            value_13 = vicehook_long_386d40 != 0;
            if (value_4 && vicehook_byte_386d10 && vicehook_long_386d40) {
                value_14 = value_36;
                value_15 = 1;
                value_16 = 1;
                pointer_4 = &vicehook_data_386630;
                text_6 = (const char *)&data_203ea0;
                do {
                    if (*(pointer_4 - 1)) {
                        measure_text_length_import();
                        measure_text_length_import();
                        write_log_line_cc1cc("perf: %s: %s ms a frame, at most %s, over %u frames", text_6, buffer_2, buffer_1,
                                             vicehook_int_386d48);
                        value_15 = vicehook_byte_386d10;
                    }
                    value_13 = 1;
                    if (!value_15)
                        break;
                    pointer_4 += 7;
                    text_6 += 192;
                } while (value_16++ < value_14);
            }
        } else {
            value_13 = 0;
        }
        value_17 = vicehook_int_386d48;
        amount_4 = *(double *)&vicehook_long_386d58;
        value_18 = vicehook_int_386d48;
        if (value_35) {
            amount_5 = (double)vicehook_int_386d48;
            value_19 = *(double *)&vicehook_long_386d58 > 0.0 && vicehook_int_386d48 != 0;
            value_20 = value_36;
            pointer_5 = (uint64 *)&vicehook_data_386628;
            value_21 = 0;
            vector_8 = (Vec128)block_16b380;
            vector_9 = (Vec128)block_16b100;
            amount_6 = *(float *)&int_16c578;
            do {
                amount_7 = 0.0;
                if (value_19) {
                    vector_10 = mm_sub_pd((Vec128)mm_unpacklo_ps((Vec128)*pointer_5, vector_8), vector_9);
                    amount_7 = mm_hadd_pd(vector_10, vector_10).m128d_f64[0] / amount_4 / amount_5;
                }
                *((uint32 *)&long_203d40 + value_21++ + 12) = (int)(float)(amount_7 * amount_6);
                pointer_5 += 7;
            } while (value_20 != value_21);
        }
        value_22 = vicehook_long_386d68;
        vicehook_long_386d68 = long_2056d0;
        value_23 = amount_4 > 0.0 && value_17 != 0;
        if (value_23) {
            vector_11 =
                mm_sub_pd((Vec128)mm_unpacklo_epi32((Vec128)(uint64)(long_2056d0 - value_22), (Vec128)block_16b380), (Vec128)block_16b100);
            amount_8 = (double)value_18;
            *(float *)vector_11.m128d_f64 = mm_hadd_pd(vector_11, vector_11).m128d_f64[0] / amount_4 / (double)value_18;
            value_24 = (int)(float)(*(float *)vector_11.m128d_f64 * *(float *)&int_16c578);
        } else {
            amount_8 = (double)value_18;
            value_24 = 0;
        }
        vicehook_int_203df0 = value_24;
        pointer_6 = (int *)&vicehook_data_203df4;
        value_25 = 0;
        vector_12 = mm_load_si128((const Vec128 *)&block_16b380);
        vector_13 = (Vec128)block_16b100;
        amount_9 = *(float *)&int_16c578;
        crash_time_stamp_2 = crash_time_stamp_3;
        value_10 = value_33;
        do {
            value_26 = ((int64 *)&long_299940)[value_25];
            value_27 = *(uint64 *)((char *)&vicehook_data_386d70 + value_25 * 8);
            *(uint64 *)((char *)&vicehook_data_386d70 + value_25 * 8) = value_26;
            value_28 = 0;
            if (value_23) {
                vector_14 = mm_sub_pd((Vec128)mm_unpacklo_epi32((Vec128)(uint64)(value_26 - value_27), vector_12), vector_13);
                *(float *)vector_14.m128d_f64 = mm_hadd_pd(vector_14, vector_14).m128d_f64[0] / amount_4 / amount_8;
                value_28 = (int)(float)(*(float *)vector_14.m128d_f64 * amount_9);
            }
            *pointer_6 = value_28;
            ++value_25;
            ++pointer_6;
        } while (value_25 != 3);
        if (value_13)
            atomic_increment(&vicehook_int_203d5c);
        for (j = 24; j != 1816; j += 56)
            *(uint128 *)((char *)&vicehook_data_386610 + j) = 0;
        vicehook_int_386d48 = 0;
        vicehook_int_386d60 = get_game_tick_time();
        goto LABEL_66;
    }
LABEL_67:
    if (!vicehook_byte_386d8c) {
        vicehook_int_386d88 = get_game_tick_time();
        vicehook_byte_386d8c = 1;
    }
    result = (uint32)vicehook_int_386d24;
    if (!vicehook_int_386d24) {
        if ((uint32)get_game_tick_time() - vicehook_int_386d88 >= 0x3A98)
            should_start_update_check();
        result = (uint32)vicehook_int_386d24;
    }
    if ((uint32)result == 1) {
        result = (uint32)get_game_tick_time() - vicehook_int_386d28;
        if ((uint32)result >= 0x3E8) {
            vicehook_int_386d24 = 2;
            value_29 = (void (*)(void))find_script_api_function(aGethookversion);
            value_29();
            value_30 = 0;
            measure_text_length_import();
            value_34 = 1;
            write_log_line_cc1cc("update check: no answer from GitHub for %s", aVicehook);
            buffer_3[0] = (int64)buffer_1;
            buffer_3[1] = (int64)&value_31;
            buffer_3[2] = (int64)buffer_2;
            buffer_3[3] = (int64)&value_37;
            buffer_3[4] = (int64)&value_34;
            do {
                file_slot_table = (const char *)get_file_slot_table();
                if (file_slot_table[value_30] && !*(uint32 *)&file_slot_table[value_30 + 116])
                    report_unanswered_update_check(buffer_3, &file_slot_table[value_30]);
                value_30 += 136;
            } while (value_30 != 34816);
            if ((int)get_package_file_count() > 0) {
                package_file_index = 0;
                do {
                    if ((*(uint8 *)(get_package_record(package_file_index) + 32) & 2) == 0) {
                        package_file_name = (const char *)get_package_file_name(package_file_index);
                        get_package_record(package_file_index);
                        report_unanswered_update_check(buffer_3, package_file_name);
                    }
                    ++package_file_index;
                } while (package_file_index < (int)get_package_file_count());
            }
            result = value_34;
            vicehook_int_386d2c += value_34;
        }
    }
    return result;
}

// Returns the configured reload or console key.
int64 get_vicehook_key(int64 arg_1) {
    ensure_vicehook_keys_loaded();
    return (uint32)vicehook_int_3865d8[(uint32)arg_1];
}

// Changes a ViceHook key and saves it to the INI.
int64 set_vicehook_key(uint32 arg_1, int arg_2) {
    char is_on_script_thread_2;
    int64 result;
    bool write_vicehook_ini_value_2;
    const char *text_1;
    const char *text_2;
    char buffer_1[24];

    ensure_vicehook_keys_loaded();
    is_on_script_thread_2 = is_on_script_thread();
    result = 0;
    if (arg_1 <= 1 && is_on_script_thread_2) {
        if (arg_2) {
            if ((uint32)(arg_2 - 8) > 0xF6 || (uint32)(arg_2 - 219) > 0xFFFFFFE7 || vicehook_int_3865d8[1 - arg_1] == arg_2)
                return result;
            *(uint64 *)buffer_1 = 1701736302;
            measure_text_length_import();
        } else {
            *(uint64 *)buffer_1 = 1701736302;
        }
        vicehook_int_3865d8[arg_1] = arg_2;
        write_vicehook_ini_value_2 = write_vicehook_ini_value(aKeys, (int64)vicehook_pointer_1ec7f0[arg_1], buffer_1);
        text_1 = aConsoleKey;
        if (arg_1 == 1)
            text_1 = aReloadKey;
        text_2 = aVicehookIniCou;
        if (write_vicehook_ini_value_2)
            text_2 = (const char *)&data_15b0c2;
        write_log_line_cc1cc("%s: %s%s", text_1, buffer_1, text_2);
        return 1;
    }
    return result;
}

// Returns the average and peak frame time measured for a mod.
float get_mod_frame_time(int64 arg_1, uint32 *pointer_1) {
    int64 loaded_mod, value_1;
    float result;
    int current_caller_mod;

    loaded_mod = get_loaded_mod_by_index(arg_1);
    result = *(float *)&int_16c684;
    if (loaded_mod) {
        current_caller_mod = find_current_caller_mod();
        result = *(float *)&int_16c684;
        if (current_caller_mod) {
            value_1 = (uint32)(current_caller_mod - 1);
            if (pointer_1)
                *pointer_1 = *((uint32 *)&vicehook_data_386610 + 14 * value_1 + 11);
            return *((float *)&vicehook_data_386610 + 14 * value_1 + 10);
        }
    }
    return result;
}

// Turns the per mod performance logging on or off.
int64 set_perf_logging(int arg_1, int arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    int64 result;
    bool value_1, value_2;
    char *text;

    value_1 = arg_1 != 0;
    if (vicehook_byte_386d10 != (arg_1 != 0)) {
        value_2 = arg_1 == 0;
        text = aPerfOff;
        if (!value_2)
            text = aPerfOnTheTimeE;
        result = write_log_line_cc1cc(text, arg_2, arg_3, arg_4, arg_5, arg_6);
    }
    vicehook_byte_386d10 = value_1;
    return result;
}

// Writes a zip with a system report and logs for support.
int64 create_support_bundle(char *text_1, uint32 arg_1, int64 arg_2) {
    int text_length_import, text_length_import_3, text_length_import_5, text_length_import_7, text_length_import_9, text_length_import_11,
        package_file_index, package_file_index_2, value_15, value_17, value_18, value_20;
    int64 text_length_import_2, value_3, value_4, text_length_import_4, text_length_import_6, text_length_import_8, text_length_import_10,
        text_length_import_12, i, j, value_9, value_10, value_11, value_12;
    int64 value_13, finish_zip_archive_2, value_14, value_16, value_19, value_21, value_23, value_25, value_27, value_29;
    uint64 value_7;
    uint32 value_8, value_31;
    char value_22, value_24, value_26, value_28, value_30;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    void (*value_1)(char *, int128 *, int64, int128 *);
    void (*value_2)(char *, int128 **, int64, char *, int64, int64, int, int, int);
    void (*value_5)(char *, int128 **, int64, char *);
    void (*value_6)(char *, int128 **, int64, char *);
    char *text_2;
    char *text_3;
    uint8 *file_slot_table;
    const char *file_slot_table_2;
    const char *package_file_name;
    uint64 *package_record;
    char *text_4;
    int128 *pointer_1;
    int64 *pointer_2;
    uint32 *pointer_3;
    char buffer_1[256];
    uint32 buffer_2[8];
    char buffer_3[24];
    char *text_5;
    char *text_6;

    // Never set in the original either: leftovers of the registers.
    value_3 = 0;
    value_4 = 0;
    value_10 = 0;
    value_11 = 0;
    value_12 = 0;
    value_13 = 0;
    value_31 = arg_1;
    text_6 = text_1;
    strcpy(buffer_3, "logs/ViceHook-support-");
    if (vicehook_byte_386d20 == 1) {
        value_1 = (void (*)(char *, int128 *, int64, int128 *))vicehook_long_386d18;
    } else {
        text_1 = aGetlocaltime;
        value_1 = (void (*)(char *, int128 *, int64, int128 *))find_builtin_windows_function(aGetlocaltime);
        vicehook_long_386d18 = (int64)value_1;
        vicehook_byte_386d20 = 1;
    }
    wide_5 = 0;
    value_1(text_1, &wide_5, arg_2, &wide_5);
    buffer_2[0] = (((uint16)wide_5 << 25) - 2013265920) | (WORD1(wide_5) << 21) | (WORD3(wide_5) << 16) | (WORD4(wide_5) << 11) |
                  (32 * WORD5(wide_5)) | (WORD6(wide_5) >> 1);
    ((int64 (*)())memset)(&buffer_2[1], 0, 28);
    value_22 = 1;
    wide_1 = 0;
    value_23 = 0;
    value_24 = 1;
    value_25 = 0;
    wide_2 = 0;
    value_26 = 1;
    value_27 = 0;
    wide_3 = 0;
    value_28 = 1;
    value_29 = 0;
    wide_4 = 0;
    value_30 = 1;
    value_18 = WORD6(wide_5);
    value_17 = WORD5(wide_5);
    value_15 = WORD4(wide_5);
    text_length_import = measure_text_length_import();
    text_length_import_2 = 511;
    if ((uint32)text_length_import < 0x1FF)
        text_length_import_2 = (uint32)text_length_import;
    if (text_length_import < 0)
        text_length_import_2 = 0;
    append_to_zip_buffer((int64 *)&wide_2, &pointer_1, text_length_import_2);
    value_2 = (void (*)(char *, int128 **, int64, char *, int64, int64, int, int, int))find_script_api_function(aGethookbuild);
    value_2(aGethookbuild, &pointer_1, 256, buffer_1, value_3, value_4, value_15, value_17, value_18);
    text_length_import_3 = measure_text_length_import();
    text_length_import_4 = 511;
    if ((uint32)text_length_import_3 < 0x1FF)
        text_length_import_4 = (uint32)text_length_import_3;
    if (text_length_import_3 < 0)
        text_length_import_4 = 0;
    append_to_zip_buffer((int64 *)&wide_2, &pointer_1, text_length_import_4);
    value_5 = (void (*)(char *, int128 **, int64, char *))find_script_api_function(aGetgamebuildna);
    value_5(aGetgamebuildna, &pointer_1, 256, buffer_1);
    text_length_import_5 = measure_text_length_import();
    text_length_import_6 = 511;
    if ((uint32)text_length_import_5 < 0x1FF)
        text_length_import_6 = (uint32)text_length_import_5;
    if (text_length_import_5 < 0)
        text_length_import_6 = 0;
    append_to_zip_buffer((int64 *)&wide_2, &pointer_1, text_length_import_6);
    value_6 = (void (*)(char *, int128 **, int64, char *))find_script_api_function(aGetlayername);
    value_6(aGetlayername, &pointer_1, 256, buffer_1);
    text_length_import_7 = measure_text_length_import();
    text_length_import_8 = 511;
    if ((uint32)text_length_import_7 < 0x1FF)
        text_length_import_8 = (uint32)text_length_import_7;
    if (text_length_import_7 < 0)
        text_length_import_8 = 0;
    append_to_zip_buffer((int64 *)&wide_2, &pointer_1, text_length_import_8);
    forward_to_host_query_270();
    text_length_import_9 = measure_text_length_import();
    text_length_import_10 = 511;
    if ((uint32)text_length_import_9 < 0x1FF)
        text_length_import_10 = (uint32)text_length_import_9;
    if (text_length_import_9 < 0)
        text_length_import_10 = 0;
    append_to_zip_buffer((int64 *)&wide_2, &pointer_1, text_length_import_10);
    if (int_203d50) {
        text_2 = (char *)&vicehook_data_386638;
        text_3 = (char *)&vicehook_data_203f04;
        value_7 = 0;
        do {
            text_5 = text_3 - 100;
            measure_text_length_import();
            text_4 = buffer_1;
            HIGH32(value_16) = HIGH32(text_3);
            text_length_import_11 = measure_text_length_import();
            text_length_import_12 = 511;
            if ((uint32)text_length_import_11 < 0x1FF)
                text_length_import_12 = (uint32)text_length_import_11;
            if (text_length_import_11 < 0)
                text_length_import_12 = 0;
            append_to_zip_buffer((int64 *)&wide_2, &pointer_1, text_length_import_12);
            if (value_7 > 0x1E)
                break;
            ++value_7;
            text_2 += 56;
            text_3 += 192;
        } while (value_7 < (uint32)int_203d50);
    }
    add_zip_entry(buffer_2, aInfoTxt, (uint8 *)wide_2, *((uint8 **)&wide_2 + 1));
    add_zip_entry(buffer_2, aVicehookLog, (uint8 *)wide_4, *((uint8 **)&wide_4 + 1));
    ((int64 (*)())memset)(buffer_1, 0, 96);
    for (i = 0; i != 34816; i += 136) {
        file_slot_table = get_file_slot_table();
        if (file_slot_table[i] && !*(uint32 *)&file_slot_table[i + 116] && !(uint32)strncmp())
            copy_string_bounded_import();
    }
    if ((int)get_package_file_count() > 0) {
        package_file_index = 0;
        do {
            if ((*(uint8 *)(get_package_record(package_file_index) + 32) & 2) == 0) {
                get_package_file_name(package_file_index);
                get_package_record(package_file_index);
                if (!(uint32)strncmp())
                    copy_string_bounded_import();
            }
            ++package_file_index;
        } while (package_file_index < (int)get_package_file_count());
    }
    if (buffer_1[0])
        delete_virtual_file(buffer_1);
    value_21 = 0;
    pointer_1 = &wide_3;
    pointer_2 = &value_21;
    pointer_3 = buffer_2;
    for (j = 0; j != 34816; j += 136) {
        file_slot_table_2 = (const char *)get_file_slot_table();
        if (file_slot_table_2[j] && !*(uint32 *)&file_slot_table_2[j + 116])
            add_file_to_support_bundle(&pointer_1, &file_slot_table_2[j], *(uint32 *)&file_slot_table_2[j + 104]);
    }
    if ((int)get_package_file_count() > 0) {
        package_file_index_2 = 0;
        do {
            if ((*(uint8 *)(get_package_record(package_file_index_2) + 32) & 2) == 0) {
                package_file_name = (const char *)get_package_file_name(package_file_index_2);
                package_record = (uint64 *)get_package_record(package_file_index_2);
                add_file_to_support_bundle(&pointer_1, package_file_name, *package_record);
            }
            ++package_file_index_2;
        } while (package_file_index_2 < (int)get_package_file_count());
    }
    add_zip_entry(buffer_2, aModsTxt, (uint8 *)wide_3, *((uint8 **)&wide_3 + 1));
    value_20 = WORD6(wide_5);
    LOW32(value_19) = WORD5(wide_5);
    LOW32(text_4) = WORD4(wide_5);
    LOW32(value_16) = WORD3(wide_5);
    value_8 = 0;
    value_9 = 96;
    measure_text_length_import();
    if (value_26 && value_28 && value_30 && (finish_zip_archive_2 = finish_zip_archive(buffer_2)) != 0 &&
        (value_14 = finish_zip_archive_2, value_9 = *(uint64 *)finish_zip_archive_2,
         write_virtual_file(buffer_1, *(uint64 *)finish_zip_archive_2, AT(uint64, finish_zip_archive_2, 8)))) {
        strrchr();
        measure_text_length_import();
        write_log_line_cc1cc("supportBundle: %s, %u files, %u bytes", buffer_1, buffer_2[1], AT(uint32, value_14, 8));
        copy_text_to_buffer(&pointer_1, text_6, value_31);
        value_8 = 1;
    } else {
        write_log_line_cc1cc(aSupportbundleN, value_9, value_10, value_11, value_12, value_13, value_16, text_4, value_19, value_20,
                             pointer_1, pointer_2, pointer_3);
        copy_text_to_buffer(&data_15b0c2, text_6, value_31);
    }
    free();
    free();
    free();
    free();
    free();
    return value_8;
}

// Reads once whether update checks are allowed from ViceHook.ini.
int64 read_update_check_choice(void) {
    int64 result;
    bool ini_string;
    int16 value_1;

    result = (uint32)vicehook_int_1ec800;
    if (vicehook_int_1ec800 == -2) {
        ini_string = read_ini_string(aCGoodloaderVic_0, aUpdates, aCheck, &value_1, 8u);
        result = 0xFFFFFFFFLL;
        if (ini_string && (value_1 == 48 || value_1 == 49))
            result = (uint32)((char)value_1 - 48);
        vicehook_int_1ec800 = result;
    }
    return result;
}

extern _UNKNOWN arg_1;

// Saves the yes or no answer for update checks.
int64 set_update_check_choice(int arg_2) {
    char *current_a1_0;
    const char *text_1;

    vicehook_int_1ec800 = arg_2 != 0;
    current_a1_0 = arg_1;
    if (arg_2)
        current_a1_0 = a1_0;
    text_1 = aNo;
    if (arg_2)
        text_1 = aYes;
    write_vicehook_ini_value(aUpdates, aCheck, current_a1_0);
    return write_log_line_cc1cc("update check: the answer is %s (ViceHook.ini [updates] check)", text_1);
}

// Starts an update check if allowed and not done recently.
int64 should_start_update_check() {
    uint32 value_1;

    value_1 = 0;
    if ((uint32)read_update_check_choice() == 1 && vicehook_int_386d24 != 1 &&
        (vicehook_int_386d24 != 2 || (uint32)get_game_tick_time() - vicehook_int_386d28 >= 0xEA60)) {
        vicehook_int_386d24 = 1;
        vicehook_int_386d28 = get_game_tick_time();
        return 1;
    }
    return value_1;
}

// Returns the update check state and number of results.
int64 get_update_check_state(uint32 *pointer_1) {
    if (pointer_1)
        *pointer_1 = vicehook_int_386d2c;
    return (uint32)vicehook_int_386d24;
}

// Probably: collects plugin versions and release links after an update check.
int64 build_update_notice_text(char *text_1, int arg_1) {
    int64 i;
    int package_file_index, value_6;
    char value_2, value_3, value_4;
    uint32 value_5;
    void (*value_1)(void);
    char *text_2;
    const char *file_slot_table;
    const char *package_file_name;
    int64 buffer_1[5];
    uint64 buffer_2[2];
    char *text_3;

    text_3 = text_1;
    value_6 = arg_1;
    if (!vicehook_int_386d2c)
        return 0;
    buffer_2[0] = &text_3;
    buffer_2[1] = &value_6;
    value_1 = (void (*)(void))find_script_api_function(aGethookversion);
    value_1();
    measure_text_length_import();
    value_5 = 1;
    text_2 = text_3;
    if (text_3 && value_6 > 0) {
        memset();
        strcpy(text_2, "ViceHook");
        measure_text_length_import();
        measure_text_length_import();
    }
    buffer_1[0] = (int64)&value_3;
    buffer_1[1] = (int64)&value_4;
    buffer_1[2] = (int64)&value_2;
    buffer_1[3] = (int64)buffer_2;
    buffer_1[4] = (int64)&value_5;
    for (i = 0; i != 34816; i += 136) {
        file_slot_table = (const char *)get_file_slot_table();
        if (file_slot_table[i] && !*(uint32 *)&file_slot_table[i + 116])
            read_plugin_update_manifest(buffer_1, &file_slot_table[i]);
    }
    if ((int)get_package_file_count() > 0) {
        package_file_index = 0;
        do {
            if ((*(uint8 *)(get_package_record(package_file_index) + 32) & 2) == 0) {
                package_file_name = (const char *)get_package_file_name(package_file_index);
                get_package_record(package_file_index);
                read_plugin_update_manifest(buffer_1, package_file_name);
            }
            ++package_file_index;
        } while (package_file_index < (int)get_package_file_count());
    }
    return value_5;
}

// Reads version and GitHub repository from a plugin's manifest file. Careful: this C does not know where the
// original gets xmm0_8 from; the ELF uses the exact code.
double read_plugin_update_manifest(int64 *pointer_1, const char *text_1) {
    int64 value_1;
    int value_2;
    double result;
    uint32 *pointer_2;
    uint8 buffer_1[64];

    // Never set in the original either: leftovers of the registers.
    result = 0;
    if (has_file_suffix(text_1, aManifestIni)) {
        strlen();
        measure_text_length_import();
        if (find_file_info(*pointer_1, buffer_1)) {
            strrchr();
            copy_string_bounded_import();
            measure_text_length_import();
            read_ini_string(*pointer_1, aP, aV_0, (uint8 *)pointer_1[1], 0x18u);
            read_ini_string(*pointer_1, aP, aGithub, (uint8 *)pointer_1[2], 0xA0u);
            if ((uint8)is_valid_version_string((uint8 *)pointer_1[1])) {
                if (is_valid_github_repo(pointer_1[2])) {
                    value_1 = pointer_1[3];
                    pointer_2 = (uint32 *)pointer_1[4];
                    value_2 = (*pointer_2)++;
                    if (**(uint64 **)value_1) {
                        if (**(uint32 **)(value_1 + 8) > value_2) {
                            memset();
                            measure_text_length_import();
                            measure_text_length_import();
                            measure_text_length_import();
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Checks that a string is a dotted version number.
int64 is_valid_version_string(uint8 *pointer_1) {
    uint64 import_thunk_libc_1a8_2;
    uint32 value_1, value_2;
    int64 import_thunk_libc_1a8_3;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;

    pointer_2 = &pointer_1[(*pointer_1 & 0xDF) == 86];
    import_thunk_libc_1a8_2 = import_thunk_libc_1a8();
    pointer_3 = pointer_5;
    value_1 = 0;
    if (pointer_5 != pointer_2 && import_thunk_libc_1a8_2 < 0x100) {
        value_2 = 0;
        value_1 = 0;
        while (value_2 != 2) {
            if (*pointer_3 == 46) {
                pointer_4 = pointer_3 + 1;
                LOW8(value_1) = value_2 >= 2;
                import_thunk_libc_1a8_3 = import_thunk_libc_1a8();
                pointer_3 = pointer_5;
                if (pointer_5 != pointer_4 && import_thunk_libc_1a8_3 >= 0) {
                    ++value_2;
                    if (import_thunk_libc_1a8_3 <= 255)
                        continue;
                }
            }
            goto LABEL_11;
        }
        LOW8(value_1) = 1;
    }
LABEL_11:
    LOW8(value_1) = value_1 & 1;
    return value_1;
}

// Checks that a string looks like owner slash repository.
bool is_valid_github_repo(int64 arg_1) {
    int64 strchr_2;
    bool result;

    strchr_2 = strchr();
    result = 0;
    if (strchr_2 && strchr_2 != arg_1)
        return AT(uint8, strchr_2, 1) && strchr() == 0;
    return result;
}

// Logs plugins whose GitHub update check got no answer.
int64 report_unanswered_update_check(int64 *pointer_1, const char *text_1) {
    int64 result;
    char buffer_1[96];
    uint8 buffer_2[48];

    LOW8(result) = has_file_suffix(text_1, aManifestIni);
    if ((uint8)result) {
        strlen();
        measure_text_length_import();
        LOW8(result) = find_file_info(*pointer_1, buffer_2);
        if ((uint8)result) {
            strrchr();
            copy_string_bounded_import();
            measure_text_length_import();
            read_ini_string(*pointer_1, aP, aV_0, (uint8 *)pointer_1[1], 0x18u);
            read_ini_string(*pointer_1, aP, aGithub, (uint8 *)pointer_1[2], 0xA0u);
            result = is_valid_version_string((uint8 *)pointer_1[1]);
            if ((uint8)result) {
                LOW8(result) = is_valid_github_repo(pointer_1[2]);
                if ((uint8)result) {
                    ++*(uint32 *)pointer_1[4];
                    return write_log_line_cc1cc("update check: no answer from GitHub for %s", buffer_1);
                }
            }
        }
    }
    return result;
}

// ============================================================================
//  Cpp Exceptions
//  C++ exceptions of Windows programs.
//
//  In this file:
//    Cpp Exceptions                               131
// ============================================================================

#include "functions.h"

// ============================================================================
//  Cpp Exceptions
// ============================================================================

// Raises the out of range error for basic_string.
int64 throw_string_out_of_range(void) {
    int64 result;

    result = throw_out_of_range(aBasicString);
    if ((aBasicString[0] & 1) != 0)
        return operator_delete();
    return result;
}

// Reports that bad_array_new_length was thrown with exceptions off.
int64 throw_bad_array_new_length(void) {
    ((void (*)(char *))inside_37813)(aBadArrayNewLen);
    return throw_out_of_range(aBadArrayNewLen);
}

// Reports an out_of_range error with a message, with exceptions off.
int64 throw_out_of_range(const char *text_1) {
    ((void (*)(const char *, ...))inside_37813)("out_of_range was thrown in -fno-exceptions mode with message \"%s\"", text_1);
    return throw_length_error(aOutOfRangeWasT);
}

// Reports a length_error with a message, with exceptions off.
int64 throw_length_error(const char *whole_file) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    ((void (*)(const char *, ...))inside_37813)("length_error was thrown in -fno-exceptions mode with message \"%s\"", whole_file);
    return string_init_with_length((uint64 *)aLengthErrorWas, whole_file, value_1);
}

// Handles a fault of a mod, emulating calls into missing game code and resuming.
int64 handle_mod_crash(int64 arg_1, int64 arg_2, int arg_3, uint64 *pointer_1) {
    int64 value_1, value_7, value_13, value_16, value_17, module, value_20, value_22, module_2, value_23, value_24, value_26, value_27,
        value_29;
    uint64 value_2, value_8, value_14, value_15, value_19, game_image_size, value_21;
    bool value_3, value_18;
    int value_4, value_5, value_9, pc_game_call, value_11, value_12, pc_game_call_2, run_vectored_exception_search_2, value_25, value_28,
        value_30, pc_game_call_3, value_31;
    uint32 value_10;
    char run_exception_handlers_once_2;
    uint32 *pointer_2;
    int64 (*value_6)(void);
    uint64 buffer_1[15];
    uint128 buffer_2[8];
    uint32 buffer_3[4];
    uint128 buffer_4[2];
    uint64 buffer_5[2];

    value_31 = arg_3;
    value_1 = pointer_1[16];
    pointer_2 = (uint32 *)(value_1 - get_game_image_base());
    value_28 = arg_1;
    if ((uint64)pointer_2 >= get_game_image_size()) {
        LOW32(pointer_2) = 0;
    } else {
        value_2 = pointer_1[16];
        if ((uint32)arg_1 == -1073741795) {
            value_3 = 0;
            LOW8(pointer_2) = 1;
        LABEL_9:
            value_5 = 0;
            goto LABEL_11;
        }
        LOW8(value_4) = is_listed_image_page(pointer_1[16]);
        LOW32(pointer_2) = value_4;
        LOW8(pointer_2) = value_4 ^ 1;
    }
    value_5 = 0;
    value_2 = pointer_1[16];
    value_3 = (uint32)arg_1 == -1073741819;
    if ((uint32)arg_1 == -1073741819 && arg_2) {
        value_3 = 1;
        if (!((uint8)pointer_2 | (value_2 == arg_2))) {
            LOW8(value_5) = is_address_in_heap_region(arg_2, value_31);
            value_2 = pointer_1[16];
            LOW32(pointer_2) = 0;
            goto LABEL_11;
        }
        goto LABEL_9;
    }
LABEL_11:
    if (value_2 >= (uint64)copy_bytes_and_succeed && value_2 < (uint64)&cpp_exceptions_data_44afe) {
        value_6 = return_zero_stub_44b04;
    LABEL_14:
        pointer_1[16] = value_6;
        LOW8(pointer_2) = 1;
        return (uint32)pointer_2;
    }
    value_30 = value_5;
    value_29 = arg_2;
    buffer_5[0] = 0;
    buffer_4[0] = AT(uint128, pointer_1, 1);
    buffer_4[1] = AS(uint128, mm_load_si128((const Vec128 *)pointer_1 + 4));
    value_7 = pointer_1[4];
    value_8 = value_2 - get_game_image_base();
    if (value_8 < get_game_image_size() &&
        (value_9 = *((uint32 *)pointer_1 + 32), value_10 = value_9 - get_game_image_base(), find_native_by_offset(value_10, buffer_1))) {
        pointer_1[2] = buffer_1[0];
        pointer_1[16] = get_native_caller_standin();
        pc_game_call = 2;
    } else {
        pc_game_call = 0;
        if ((uint8)pointer_2) {
            value_11 = *((uint32 *)pointer_1 + 32);
            LOW32(pointer_2) = value_11 - get_game_image_base();
            pc_game_call = resolve_pc_game_call((uint32)pointer_2, buffer_4, value_7 + 40, buffer_5);
        }
    }
    if (buffer_5[0]) {
        *pointer_1 = buffer_5[0];
        pointer_1[16] = get_game_call_bridge();
    }
    LOW8(pointer_2) = 1;
    if (pc_game_call != 2) {
        value_12 = 2 * value_3;
        if (!value_3 || (uint8)value_31 ||
            (value_13 = pointer_1[16], value_14 = value_13 - get_game_image_base(), value_12 = 2, value_14 < get_game_image_size()) ||
            !(uint8)map_zero_page_for_missing_game(value_29)) {
            pc_game_call_3 = pc_game_call;
            memset();
            copy_memory(buffer_2, pointer_1, sizeof(buffer_2));
            buffer_5[1] = pointer_1 + 18;
            memcpy_import();
            value_23 = pointer_1[16];
            value_15 = value_23;
            pointer_2 = buffer_3;
            memset();
            buffer_3[0] = value_28;
            value_24 = value_15;
            value_25 = value_12;
            value_26 = (uint8)value_31;
            value_27 = value_29;
            if (value_15 < (uint64)memcpy || value_15 >= (uint64)copy_bytes_and_succeed) {
                value_19 = value_15 - get_game_image_base();
                game_image_size = get_game_image_size();
                pc_game_call_2 = pc_game_call_3;
                if (value_19 < game_image_size || (module = find_module_by_address()) != 0 && AT(uint64, module, 32)) {
                    if ((uint8)run_exception_handlers_once())
                        goto LABEL_52;
                }
                value_20 = value_23;
                value_21 = value_20 - get_game_image_base();
                value_18 = value_21 < get_game_image_size();
                value_17 = value_23;
            } else {
                run_exception_handlers_once_2 = run_exception_handlers_once();
                pc_game_call_2 = pc_game_call_3;
                if (run_exception_handlers_once_2)
                    goto LABEL_52;
                buffer_2[3] = AS(uint128, mm_shuffle_epi32(*(Vec128 *)((char *)&buffer_2[4] + 8), 78));
                value_16 = **(uint64 **)&buffer_2[2];
                *(uint64 *)&buffer_2[2] += 8LL;
                value_17 = value_16 - 1;
                value_23 = value_17;
                value_18 = 1;
            }
            pointer_2 = (uint32 *)(value_17 - get_game_image_base());
            if ((uint64)pointer_2 < get_game_image_size()) {
                if (!pc_game_call_2) {
                    value_22 = value_23;
                    pointer_2 = (uint32 *)(value_22 - get_game_image_base());
                    write_log_line_cc1cc("the mod calls a function of the PC game that is not here: +%#llx", pointer_2);
                }
                value_23 = **(uint64 **)&buffer_2[2] - 1LL;
                *(uint64 *)&buffer_2[2] += 8LL;
            }
            module_2 = find_module_by_address();
            if (!module_2 || !AT(uint64, module_2, 32)) {
                if (!(uint8)value_30 || !is_below_host_limit(pointer_1[16]))
                    goto LABEL_49;
                goto LABEL_48;
            }
            value_24 = value_23;
            run_vectored_exception_search_2 = run_vectored_exception_search(buffer_3, buffer_1, 1);
            if (run_vectored_exception_search_2 != 2) {
                if (!run_vectored_exception_search_2) {
                    if (!(uint8)value_30) {
                    LABEL_49:
                        LOW32(pointer_2) = 0;
                        return (uint32)pointer_2;
                    }
                LABEL_48:
                    LOW32(pointer_2) = note_freed_game_memory(value_29, pointer_1);
                    return (uint32)pointer_2;
                }
                LOW8(pointer_2) = 1;
                if (value_18)
                    return (uint32)pointer_2;
            }
        LABEL_52:
            copy_memory(pointer_1, buffer_2, 0x80u);
            memcpy_import();
            value_6 = (int64 (*)(void))value_23;
            goto LABEL_14;
        }
    }
    return (uint32)pointer_2;
}

// Logs once per thread that reading memory the game gave back returns zeros.
int64 note_freed_game_memory(int arg_1, int64 arg_2) {
    uint32 patch_faulting_instruction_2, value_2;
    int64 value_1, thread_block_pointer;

    patch_faulting_instruction_2 = patch_faulting_instruction(arg_2);
    if ((uint8)patch_faulting_instruction_2) {
        if ((uint32)long_203d40) {
            value_1 = long_203d68;
            thread_block_pointer = get_thread_block_pointer();
            value_2 = 0;
            if (value_1 == thread_block_pointer)
                value_2 = long_203d40;
        } else {
            value_2 = 0;
        }
        if (!_interlockedbittestandset((volatile int32 *)((char *)&cpp_exceptions_data_2a3148 + ((value_2 >> 3) & 0x1C)), value_2 & 0x1F))
            write_log_line_cc1cc(
                "the game has just given back the memory at %#llx, and our list still had it: what is read there is zeros (said once)",
                arg_1);
    }
    return patch_faulting_instruction_2;
}

// Walks frames calling language handlers until one takes the exception.
int64 run_vectored_exception_search(int64 arg_1, int64 arg_2, int arg_3) {
    char value_1, value_7, value_9, value_11, value_12;
    uint32 value_2, value_3;
    int64 value_4, result, value_6, value_8, value_10, value_13, value_14, value_16, value_17, value_18, value_19, savedregs;
    bool value_5;
    int value_15, value_20, value_21;
    int128 wide_1;
    char *text_1;
    char *text_2;
    uint64 buffer_1[6];
    uint8 buffer_2[152];
    void *pointer_1;
    uint64 *pointer_2;
    uint64 *pointer_3;
    uint64 buffer_3[3];

    value_20 = arg_3;
    value_19 = arg_1;
    wide_1 = 0;
    value_18 = arg_2;
    value_17 = arg_2;
    buffer_3[0] = &savedregs;
    buffer_3[2] = buffer_1;
    buffer_3[1] = &cpp_exceptions_data_419a1;
    value_11 = 0;
    value_1 = arg_3;
    value_12 = arg_3;
    value_13 = arg_2;
    pointer_3 = buffer_3;
    value_2 = 0;
    value_14 = 0;
    value_15 = 0;
    value_16 = 0;
    value_21 = AT(uint32, arg_1, 4) & 1;
    memcpy_import();
    value_9 = value_1;
    pointer_2 = buffer_3;
    value_10 = 0;
    text_1 = &value_7;
    value_3 = 0;
    while (1) {
        if (!advance_stack_frame(buffer_2, 1u, buffer_1))
            return 0;
        if (buffer_1[4]) {
            value_4 = value_19;
            AT(uint32, value_19, 4) = value_21;
            if (!(uint32)call_language_handler(buffer_1, buffer_2, value_4, value_18, text_1, 0))
                break;
        }
        memcpy_import();
        value_9 = 0;
        value_10 = 0;
        result = 0;
        value_5 = 0;
        if (pointer_1 == &cpp_exceptions_data_44a9f) {
            text_2 = text_1;
            value_10 = AT(uint64, value_8, 32);
            value_6 = value_10;
            memcpy_import();
            value_9 = AT(uint8, value_6, 1);
            if (AT(uint64, value_6, 16))
                pointer_2 = *(uint64 **)(value_6 + 16);
            if (value_6)
                value_5 = *(uint8 *)value_6 == 0;
            else
                value_5 = 0;
            text_1 = text_2;
            result = 0;
        }
        if (value_3 <= 0x270E) {
            value_2 += value_5;
            ++value_3;
            if (value_2 < 0x10)
                continue;
        }
        return result;
    }
    return value_21 ^ 1u;
}

// Builds the C++ exception record from the thrown object and dispatches it.
void __noreturn throw_cpp_exception(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    int64 module, value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    uint64 buffer_1[2];

    module = find_module_by_address();
    buffer_1[0] = 0x1E06D7363LL;
    buffer_1[1] = 0;
    value_1 = AT(uint64, arg_5, 248);
    value_3 = value_1;
    value_4 = 4;
    value_5 = 429065504;
    value_6 = arg_1;
    value_7 = arg_2;
    if (module)
        value_2 = AT(uint64, module, 16);
    else
        value_2 = 0;
    value_8 = value_2;
    wide_1 = 0;
    wide_2 = 0;
    wide_3 = 0;
    wide_4 = 0;
    wide_5 = 0;
    value_9 = 0;
    if (!arg_2) {
        if (!find_unhandled_filter_frame(arg_5) || (memcpy_import(), value_3 = value_1, HIGH32(buffer_1[0]) = 1, !value_7))
            report_unhandled_exception(buffer_1);
    }
    dispatch_exception(buffer_1, arg_5, 0.0);
    report_unhandled_exception(buffer_1);
}

// Logs an exception nobody handles with its module and offset, then stops.
void __noreturn report_unhandled_exception(int64 arg_1) {
    int64 module, value_1;
    const char *text_1;

    module = find_module_by_address();
    if (module) {
        text_1 = *(const char **)module;
        value_1 = AT(uint64, arg_1, 16) - AT(uint64, module, 16);
    } else {
        value_1 = AT(uint64, arg_1, 16);
        text_1 = text_158a67;
    }
    write_log_line_cc1cc("exception %#x that nobody handles, at %s+%#llx", *(uint32 *)arg_1, text_1, value_1);
    BUG();
}

// Gives an exception to the handlers and reports it if none takes it. Careful: this C does not know where the
// original gets r12, r15, r8, rcx, rdx from; the ELF uses the exact code.
int64 *dispatch_exception(int64 arg_1, int64 arg_2, double amount_1) {
    int64 value_1, value_2, value_4, value_5, value_6, value_7, savedregs;
    int128 wide_1, wide_2, wide_3;
    uint64 value_3;
    uint32 buffer_1[2];
    uint128 buffer_2[7];

    // Never set in the original either: leftovers of the registers.
    value_6 = 0;
    if (!(uint8)run_exception_handlers_once() && !(uint32)run_vectored_exception_search(arg_1, arg_2, 0))
        report_unhandled_exception(arg_1);
    load_context_registers(arg_2);
    *((uint64 *)&wide_3 + 1) = &savedregs;
    *((uint64 *)&wide_2 + 1) = arg_1;
    *(uint64 *)&wide_1 = arg_2;
    *(uint64 *)&wide_2 = arg_2;
    memset();
    buffer_1[0] = arg_2;
    buffer_1[1] = arg_2;
    value_7 = AT(uint64, value_1, 248);
    LOW32(buffer_2[0]) = value_3;
    value_4 = 15;
    if (value_3 < 0xF)
        value_4 = value_3;
    if (value_2 && value_3) {
        value_5 = 0;
        do {
            *((uint64 *)buffer_2 + value_5 + 1) = *(uint64 *)(value_2 + 8 * value_5);
            ++value_5;
        } while (value_4 != value_5);
    }
    dispatch_exception(buffer_1, value_1, amount_1);
    cpp_exceptions_long_2a3138 = find_unhandled_filter_frame(value_6);
    return &cpp_exceptions_long_2a3138;
}

// Walks frames to find the handler's catch data for the current context.
int64 find_unhandled_filter_frame(int64 arg_1) {
    int value_1;
    int64 value_2, result, value_3;
    char value_4;
    int128 wide_1;
    uint64 buffer_1[6];
    uint8 buffer_2[152];
    void *pointer_1;

    memcpy_import();
    value_4 = 0;
    wide_1 = 0;
    value_1 = 10000;
    do {
        if (!advance_stack_frame(buffer_2, 0, buffer_1))
            break;
        memcpy_import();
        value_4 = 0;
        *((uint64 *)&wide_1 + 1) = 0;
        if (pointer_1 == &cpp_exceptions_data_44a9f) {
            *((uint64 *)&wide_1 + 1) = AT(uint64, value_3, 32);
            value_2 = *((uint64 *)&wide_1 + 1);
            memcpy_import();
            value_4 = AT(uint8, value_2, 1);
            if (AT(uint64, value_2, 16))
                *(uint64 *)&wide_1 = AT(uint64, value_2, 16);
            if (value_2) {
                result = AT(uint64, value_2, 40);
                if (result)
                    return result;
            }
        }
        --value_1;
    } while (value_1);
    return 0;
}

extern _UNKNOWN inside_42132;
extern _UNKNOWN inside_420d3;
extern _UNKNOWN STACK;

// Sets up an unwind record and starts unwinding to a target frame. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 unwind_to_target_frame(uint64 arg_1, int64 arg_2, uint64 *pointer_1, uint64 *pointer_2, int64 arg_3, int64 arg_4) {
    int value_1, value_3, value_4;
    bool value_2;
    uint64 value_5;
    int64 value_6, a5a;
    uint64 *pointer_3;
    uint64 buffer_1[158];
    uint64 buffer_2[158];
    uint64 *pointer_4;
    uint64 *pointer_5;
    uint64 *pointer_6;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    memcpy_import();
    LOW8(buffer_2[154]) = 0;
    *(uint128 *)&buffer_2[155] = 0;
    value_5 = arg_1;
    value_6 = arg_2;
    pointer_4 = pointer_2;
    pointer_5 = pointer_1;
    pointer_6 = 0;
    copy_memory(buffer_1, buffer_2, sizeof(buffer_1));
    memset();
    LOW32(buffer_2[135]) = -1073741785;
    pointer_4 = pointer_5;
    pointer_3 = pointer_5;
    if (!pointer_5)
        pointer_3 = &buffer_2[135];
    pointer_6 = pointer_3;
    HIGH32(pointer_5) = (*((uint32 *)pointer_3 + 1) & 1) + 4 * (value_5 == 0);
    if (!advance_stack_frame(&a5a, 2u, &buffer_1[132]) || value_5 && buffer_1[134] && buffer_1[135] > value_5)
        continue_at(inside_42132);
    value_2 = buffer_1[135] == value_5 && value_5 != 0;
    if (!buffer_1[136])
        continue_at(inside_420d3);
    LOW8(buffer_2[154]) = 1;
    BYTE1(buffer_2[154]) = (&STACK)[0xF10];
    buffer_2[155] = &a5a;
    buffer_2[156] = (&STACK)[0xF18];
    value_3 = 0;
    buffer_2[157] = 0;
    LOW32(value_5) = 0;
    value_6 = 0;
    if ((&STACK)[0xF20])
        value_3 = (*(uint8 *)(&STACK)[0xF20] == 1) << 6;
    value_4 = (int)pointer_6;
    *((uint32 *)pointer_6 + 1) = (HIGH32(pointer_5) | (32 * value_2)) + value_3 + 2;
    return run_unwind_frames((uint32)&a5a, 2, value_4, (uint32)&buffer_2[154], value_1, value_6, a5a);
}

extern _UNKNOWN inside_41fed;

// Unwinds frame by frame calling handlers until the target frame is reached. Careful: it goes on inside of
// another function, and this C does not show what it hands over; the ELF uses the exact code.
int64 run_unwind_frames(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7) {
    int64 value_1, value_2, value_4, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13;
    int value_3;
    char value_5;
    uint64 *pointer_1;
    int64 *pointer_2;
    uint8 *retaddr;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    pointer_1 = 0;
    value_11 = 0;
    value_12 = 0;
    value_13 = 0;
    call_language_handler(value_4, value_1, *(uint64 *)(value_2 - 48), value_1, value_1, arg_6);
    if (value_5) {
        AT(uint64, value_1, 120) = pointer_1[2];
        pointer_2 = (int64 *)pointer_1[4];
        if (**(uint32 **)(value_2 - 48) != -2147483607 && !pointer_2)
            AT(uint64, value_1, 248) = pointer_1[1];
        restore_context_and_resume(value_1, AT(uint8, value_1, 1232), *(uint64 *)(value_2 - 48), AT(uint64, value_1, 1240), pointer_2);
    } else {
        read_handler_from_nested_frame(value_1, value_4);
        value_6 = AT(uint64, value_1, 1248);
        if (value_6) {
            value_7 = AT(uint64, value_6, 40);
            if (value_7) {
                if (AT(uint64, value_7, 40) != *(uint64 *)(*(uint64 *)(value_2 - 48) + 40LL) && *(uint32 *)value_7 == -529697949) {
                    value_8 = AT(uint64, value_7, 48);
                    if (value_8) {
                        value_9 = AT(uint32, value_8, 4);
                        if (value_9)
                            ((void (*)(void))(AT(uint64, value_7, 56) + value_9))();
                    }
                }
            }
        }
        if (value_3 != 1)
            continue_at(inside_41fed);
        AT(uint64, value_1, 120) = pointer_1[2];
        if (**(uint32 **)(value_2 - 48) != -2147483610)
            goto LABEL_14;
        value_10 = value_2 - 264;
        if (*(uint64 *)(value_2 - 64))
            value_10 = *(uint64 *)(value_2 - 64);
        if (!AT(uint32, value_10, 24)) {
        LABEL_14:
            write_log_line_cc1cc(aAnUnwindDidNot);
            report_unhandled_exception(*(uint64 *)(value_2 - 48));
        }
    }
    restore_context_and_resume(value_1, 0, *(uint64 *)(value_2 - 48), AT(uint64, value_1, 1240), 0);
    return unwind_for_long_jump((uint64 *)value_1, 0, value_11, value_12, value_13);
}

// Unwinds for a long jump using a saved jump buffer.
int64 unwind_for_long_jump(uint64 *pointer_1, uint32 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6;
    int value_7;
    int64 *pointer_2;
    uint8 buffer_1[1264];
    uint64 buffer_2[158];
    uint32 buffer_3[4];
    uint64 *pointer_3;
    uint64 buffer_4[10];

    // Never set in the original either: leftovers of the registers.
    value_3 = 0;
    value_4 = 0;
    pointer_2 = 0;
    memset();
    buffer_3[0] = -2147483610;
    value_6 = AT(uint64, arg_4, 248);
    value_7 = 1;
    pointer_3 = pointer_1;
    value_1 = 1;
    if (arg_1 >= 2)
        value_1 = arg_1;
    value_2 = *pointer_1;
    if (!*pointer_1) {
        AT(uint64, arg_4, 120) = value_1;
        restore_context_and_resume(arg_4, 0, buffer_3, 0, 0);
    }
    memcpy_import();
    LOW8(buffer_2[154]) = 0;
    *(uint128 *)&buffer_2[155] = 0;
    buffer_4[0] = value_2;
    buffer_4[1] = pointer_1[10];
    buffer_4[2] = value_1;
    buffer_4[3] = buffer_3;
    buffer_4[4] = 0;
    copy_memory(buffer_1, buffer_2, sizeof(buffer_1));
    ((void (*)(uint64 *))inside_41f75)(buffer_4);
    return restore_context_and_resume(buffer_4, &value_5, value_3, value_4, pointer_2);
}

// Restores registers from the context or jump buffer and continues there.
int64 restore_context_and_resume(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 *pointer_1) {
    bool value_1;
    int64 value_2, value_3, value_4, value_5, value_6;
    int128 wide_1, wide_2;
    uint64 call_funclet_2, call_funclet_3;

    if (!arg_3)
        goto LABEL_7;
    if (*(uint32 *)arg_3 == -2147483610) {
        if (AT(uint32, arg_3, 24)) {
            value_2 = AT(uint64, arg_3, 32);
            wide_1 = AT(uint128, value_2, 48);
            wide_2 = AT(uint128, value_2, 64);
            AT(uint64, arg_1, 144) = AT(uint64, value_2, 8);
            AT(uint64, arg_1, 152) = AT(uint64, value_2, 16);
            AT(uint64, arg_1, 160) = AT(uint64, value_2, 24);
            AT(uint64, arg_1, 168) = AT(uint64, value_2, 32);
            AT(uint64, arg_1, 176) = AT(uint64, value_2, 40);
            AT(uint64, arg_1, 248) = AT(uint64, value_2, 80);
            AT(uint128, arg_1, 216) = wide_1;
            AT(uint128, arg_1, 232) = wide_2;
            memcpy_import();
            AT(uint32, arg_1, 52) = AT(uint32, value_2, 88);
            AT(uint8, arg_1, 48) |= 8u;
        }
        goto LABEL_7;
    }
    if (*(uint32 *)arg_3 != -2147483607) {
    LABEL_7:
        value_1 = 0;
        goto LABEL_8;
    }
    value_1 = AT(uint32, arg_3, 24) != 0;
LABEL_8:
    if (pointer_1 || value_1) {
        if (pointer_1) {
            value_3 = *pointer_1;
            call_funclet_2 = call_funclet(*pointer_1, pointer_1[1], pointer_1[1], 0, 0);
            value_4 = pointer_1[3];
            if (*(uint32 *)value_4 == -529697949) {
                value_5 = AT(uint64, value_4, 48);
                if (value_5) {
                    if (AT(uint32, value_5, 4))
                        ((void (*)(int64, uint64, uint64, uint64))(AT(uint64, value_4, 56) + AT(uint32, value_5, 4)))(
                            value_3, call_funclet_2, AT(uint64, value_4, 56) + AT(uint32, value_5, 4), AT(uint64, value_4, 40));
                }
            }
            if (*((uint32 *)pointer_1 + 8)) {
                call_funclet_3 = 0;
                if (call_funclet_2 < *((uint32 *)pointer_1 + 8))
                    call_funclet_3 = call_funclet_2;
                call_funclet_2 = pointer_1[call_funclet_3 + 5];
            }
        } else {
            call_funclet_2 = call_funclet(AT(uint64, arg_3, 32), arg_3, 0, 0, 0);
        }
        AT(uint64, arg_1, 248) = call_funclet_2;
    }
    if (!arg_4)
        load_context_registers(arg_1);
    value_6 = AT(uint64, arg_4, 40);
    memcpy_import();
    return (*(int64(**)(int64, int64))(arg_4 + 8))(value_6, arg_1);
}

// Passes the unwind of one frame to the implementation.
int64 PC_CALL RtlVirtualUnwind(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())unwind_one_frame)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

extern _UNKNOWN inside_434d7;

// Handles structured exception scopes with filters and finally blocks. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 PC_CALL __C_specific_handler(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 result, value_2, value_7, value_11, value_12, value_13, value_14, value_15, value_16;
    uint64 value_1, value_9;
    int value_3, value_6, call_funclet_2, value_18;
    uint32 value_4, value_5, value_8, value_17;
    bool value_10;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint64 buffer_1[5];
    uint64 buffer_2[2];
    uint32 *pointer_4;
    uint32 *pointer_5;

    result = 1;
    if (AT(uint64, arg_4, 80) == arg_4) {
        pointer_1 = *(uint32 **)(arg_4 + 56);
        value_1 = *pointer_1;
        value_2 = AT(uint32, arg_4, 72);
        if ((uint32)value_2 < (uint32)value_1) {
            value_14 = arg_3;
            value_3 = AT(uint32, arg_4, 8);
            value_4 = *(uint32 *)arg_4 - value_3;
            value_5 = AT(uint32, arg_4, 32) - value_3;
            pointer_2 = pointer_1 + 1;
            pointer_5 = (uint32 *)arg_1;
            value_6 = AT(uint32, arg_1, 4);
            pointer_4 = pointer_1 + 4;
            value_15 = arg_2;
            value_16 = arg_4;
            value_17 = value_4;
            value_18 = value_6;
            while (1) {
                value_7 = 4 * value_2;
                if (pointer_2[4 * value_2] <= value_4 && pointer_2[value_7 + 1] > value_4) {
                    value_8 = pointer_2[value_7 + 3];
                    if ((value_6 & 6) != 0) {
                        if ((value_6 & 0x20) != 0) {
                            if (value_8 && value_8 == value_5)
                                return 1;
                            value_9 = 1;
                            pointer_3 = pointer_4;
                            do {
                                value_10 = *(pointer_3 - 3) <= value_5 && *(pointer_3 - 2) > value_5 &&
                                           *(pointer_3 - 1) == pointer_2[value_7 + 2] && *pointer_3 == value_8;
                                if (value_9 >= value_1)
                                    break;
                                pointer_3 += 4;
                                ++value_9;
                            } while (!value_10);
                            if (value_10)
                                return 1;
                        }
                        if (!value_8) {
                            AT(uint32, arg_4, 72) = value_2 + 1;
                            call_funclet(AT(uint64, arg_4, 8) + pointer_2[value_7 + 2], 1, arg_2, 0, 0);
                            LOW8(value_6) = value_18;
                            value_4 = value_17;
                            arg_4 = value_16;
                            arg_2 = value_15;
                        }
                    } else if (value_8) {
                        buffer_2[0] = pointer_5;
                        buffer_2[1] = value_14;
                        value_11 = pointer_2[value_7 + 2];
                        value_12 = AT(uint64, arg_4, 8);
                        if (value_11 == 1)
                            goto LABEL_31;
                        call_funclet_2 = call_funclet(value_11 + value_12, buffer_2, arg_2, 0, 0);
                        if (call_funclet_2 < 0)
                            return 0;
                        if (call_funclet_2) {
                            value_12 = AT(uint64, value_16, 8);
                            value_8 = pointer_2[value_7 + 3];
                        LABEL_31:
                            value_13 = AT(uint64, value_16, 88);
                            buffer_1[0] = value_15;
                            buffer_1[1] = value_12 + value_8;
                            buffer_1[2] = *pointer_5;
                            buffer_1[3] = pointer_5;
                            buffer_1[4] = 0;
                            call_catch_block(value_13, buffer_1);
                            continue_at(inside_434d7);
                        }
                        arg_2 = value_15;
                        arg_4 = value_16;
                        value_4 = value_17;
                        LOW8(value_6) = value_18;
                    }
                }
                if (++value_2 == value_1)
                    return 1;
            }
        }
    }
    return result;
}

// Finds the catch block or destructors for a C++ exception in a frame. Careful: this C does not know where the
// original gets edx, r8, r9, rcx, rdx from; the ELF uses the exact code.
int64 PC_CALL __CxxFrameHandler(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_4, value_5, value_7, value_8, value_9, value_10, value_12, value_14, value_15, value_16, value_17,
        value_21;
    int64 value_24, value_26, value_27, value_31, value_32, value_34, value_35, value_37, value_38, value_39, value_40, value_41, value_42;
    int64 value_43, value_47, value_48, value_50, value_52, value_53, value_55, value_58, value_60, value_66;
    bool value_3, value_18;
    int value_6, value_11, value_19, value_25, value_28, value_30, value_33, decode_compressed_uint_2, decode_compressed_uint_3,
        decode_compressed_uint_4, decode_compressed_uint_5, decode_compressed_uint_8, decode_compressed_uint_9, value_61;
    int value_62, value_64, value_65, state_2, value_67;
    uint32 value_13, value_22, value_29, value_36, value_51, state, value_54, value_56, value_57;
    char value_20;
    uint64 value_23, value_59, blocks;
    Vec128 vector_1;
    int8 value_44;
    int32 value_45, value_49, decode_compressed_uint_6, decode_compressed_uint_7, value_63;
    uint32 value_46;
    char *text_1;
    uint32 *pointer_1;
    char *text_2;
    uint32 *pointer_2;
    uint32 *matching_catch_type;
    char *thread_exception_slot;
    char *text_3;
    char *thread_exception_slot_2;
    uint32 *pointer_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    uint32 *pointer_4;
    char *thread_exception_slot_3;
    int value_68; // rdx^4
    uint64 value_69;
    int64 (*value_70)(uint64, int64, int64, int64, int64, int64);
    char *text_8;
    char *text_9;
    int blocks_2;
    char *thread_exception_slot_4;
    int64 value_71;
    int64 value_72;
    int64 value_73;
    char *text_10;
    char *text_11;
    int64 value_74;
    uint32 *pointer_5;
    uint32 *pointer_6;
    char **pointer_7;
    char *text_12;
    char *text_13;
    int64 value_75;
    uint32 *pointer_8;
    uint32 *pointer_9;
    uint8 buffer_1[24];
    int64 value_76;
    int64 value_77;
    int64 value_78;
    uint64 buffer_2[4];
    int64 value_79;
    Vec256 vector_2;
    int decode_compressed_uint_10;
    int decode_compressed_uint_11;
    char *text_14;
    uint32 *pointer_10;
    uint32 value_80;
    char *text_15;
    uint32 *pointer_11;
    char *text_16;
    bool value_81;
    bool value_82;
    bool value_83;
    char value_84;
    int128 wide_1;
    int128 wide_2;
    int128 wide_3;
    int128 wide_4;
    int128 wide_5;
    int128 wide_6;
    int128 wide_7;
    int128 wide_8;
    int128 wide_9;
    int128 wide_10;

    // Never set in the original either: leftovers of the registers.
    value_42 = 0;
    value_67 = 0;
    value_72 = 0;
    value_73 = 0;
    if (AT(uint64, arg_4, 80) != arg_4)
        return 1;
    text_1 = (char *)arg_4;
    buffer_2[0] = arg_4;
    value_1 = AT(uint64, arg_4, 8);
    value_2 = value_1 + **(uint32 **)(arg_4 + 56);
    buffer_2[1] = value_2;
    value_3 = *(uint32 *)arg_1 == -529697949;
    if (*(uint32 *)arg_1 != -2147483610 && *(uint32 *)arg_1 != -529697949 && (*(uint32 *)value_2 & 0x1FFFFFFEu) >= 0x19930522 &&
        (AT(uint8, value_2, 36) & 1) != 0)
        return 1;
    value_80 = *(uint32 *)arg_1;
    buffer_2[2] = arg_3;
    value_4 = AT(uint32, value_2, 12);
    value_5 = value_1 + AT(uint32, value_2, 16);
    value_6 = -1;
    text_16 = (char *)arg_4;
    if (value_4) {
        value_7 = 0;
        while (!*(uint32 *)(value_5 + 20 * value_7 + 12)) {
        LABEL_12:
            if (++value_7 == value_4) {
                text_15 = (char *)arg_2;
                text_1 = text_16;
                value_6 = -1;
                goto LABEL_16;
            }
        }
        value_8 = value_1 + *(uint32 *)(value_5 + 20 * value_7 + 16);
        value_9 = 0;
        while (*(uint32 *)(value_8 + value_9 + 12) != **((uint32 **)text_16 + 2)) {
            value_9 += 20;
            if (20LL * *(uint32 *)(value_5 + 20 * value_7 + 12) == value_9)
                goto LABEL_12;
        }
        value_6 = *(uint32 *)(value_5 + 20 * value_7 + 4);
        text_15 = *(char **)(*(uint32 *)(value_8 + value_9 + 16) + arg_2);
        text_1 = text_16;
    } else {
        text_15 = (char *)arg_2;
    }
LABEL_16:
    value_10 = *((uint64 *)text_1 + 12);
    HIGH32(pointer_11) = value_6;
    vector_2.m256i_i64[1] = arg_2;
    if (value_10 && AT(uint64, value_10, 40)) {
        value_11 = AT(uint32, value_10, 32);
    } else {
        value_12 = AT(uint32, value_2, 20);
        value_11 = -1;
        if (AT(uint32, value_2, 20)) {
            value_13 = *(uint32 *)text_1 - value_1;
            pointer_1 = (uint32 *)(value_1 + AT(uint32, value_2, 24));
            if (*pointer_1 <= value_13) {
                value_14 = 1 - value_12;
                value_15 = value_12 - 1;
                value_16 = -1;
                while (value_14 + value_16 != -1) {
                    value_17 = value_16 + 1;
                    value_18 = pointer_1[2 * value_16++ + 4] <= value_13;
                    if (!value_18)
                        goto LABEL_26;
                }
                value_17 = value_15;
            LABEL_26:
                value_11 = pointer_1[2 * value_17 + 1];
                text_1 = text_16;
                value_6 = HIGH32(pointer_11);
            }
        }
    }
    value_19 = AT(uint32, arg_1, 4);
    LOW32(pointer_11) = value_11;
    if ((value_19 & 2) != 0) {
        if ((value_19 & 0x20) != 0) {
            value_27 = *((uint64 *)text_1 + 13);
            if (value_27) {
                value_6 = AT(uint32, value_27, 16) - 1;
            } else {
                value_35 = AT(uint32, value_2, 20);
                value_6 = -1;
                if (AT(uint32, value_2, 20)) {
                    value_36 = *((uint32 *)text_1 + 8) - value_1;
                    pointer_3 = (uint32 *)(value_1 + AT(uint32, value_2, 24));
                    if (*pointer_3 <= value_36) {
                        value_37 = 1 - value_35;
                        value_38 = value_35 - 1;
                        value_39 = -1;
                        while (value_37 + value_39 != -1) {
                            value_40 = value_39 + 1;
                            value_18 = pointer_3[2 * value_39++ + 4] <= value_36;
                            if (!value_18)
                                goto LABEL_69;
                        }
                        value_40 = value_38;
                    LABEL_69:
                        value_6 = pointer_3[2 * value_40 + 1];
                    }
                }
            }
        }
        thread_exception_slot = get_thread_exception_slot();
        text_3 = text_16;
        ++*((uint32 *)thread_exception_slot + 4);
        value_28 = -1;
        if (value_6 >= 0)
            value_28 = value_6;
        value_29 = (uint32)pointer_11;
        if ((int)pointer_11 > value_28) {
            do {
                value_30 = -1;
                if (AT(uint32, value_2, 4) > (int)value_29) {
                    value_31 = *((uint64 *)text_3 + 1);
                    value_32 = value_31 + AT(uint32, value_2, 8);
                    value_33 = *(uint32 *)(value_32 + 8LL * value_29);
                    value_34 = *(uint32 *)(value_32 + 8LL * value_29 + 4);
                    value_30 = value_33;
                    if (value_34) {
                        call_funclet((int64 (*)(uint64, int64, int64, int64, int64, int64))(value_34 + value_31), text_15, text_15, 0, 0);
                        text_3 = text_16;
                    }
                }
                value_29 = value_30;
            } while (value_28 < value_30);
        }
        thread_exception_slot_2 = get_thread_exception_slot();
        --*((uint32 *)thread_exception_slot_2 + 4);
        return 1;
    }
    if (!(uint32)value_4) {
    LABEL_46:
        if (value_80 == -529697949 && (*(uint32 *)value_2 & 0x1FFFFFFEu) >= 0x19930522 && (AT(uint8, value_2, 36) & 4) != 0)
            terminate_f50f2();
        return 1;
    }
    value_20 = value_3;
    vector_2.m256i_i8[16] = value_80 != -529697949;
    value_21 = 0;
    pointer_10 = (uint32 *)arg_1;
    value_79 = value_2;
    vector_2.m256i_i64[0] = value_5;
    while (1) {
        value_22 = *(uint32 *)(value_5 + 20 * value_21 + 12);
        if (value_22)
            break;
    LABEL_45:
        if (++value_21 >= (uint64)(uint32)value_4)
            goto LABEL_46;
    }
    buffer_2[3] = value_21;
    text_2 = (char *)(value_5 + 20 * value_21);
    pointer_2 = (uint32 *)(*((uint64 *)text_1 + 1) + *((uint32 *)text_2 + 4) + 16LL);
    value_23 = 0;
    text_14 = text_2;
    while (1) {
        value_24 = *(uint64 *)text_2;
        vector_1 = (Vec128) * (uint64 *)text_2;
        value_25 = *(pointer_2 - 3);
        *(Vec128 *)&buffer_1[8] = mm_insert_epi32(mm_insert_epi32(vector_1, *(pointer_2 - 4), 2), value_25, 3);
        value_26 = *((uint64 *)pointer_2 - 1);
        value_76 = value_26;
        value_77 = *pointer_2;
        value_78 = 0;
        if ((int)value_24 <= value_6 || value_11 < (int)value_24 || value_11 > mm_extract_epi32(vector_1, 1))
            goto LABEL_43;
        if (!value_20) {
            destroy_exception_object(pointer_10, buffer_2[2]);
            text_2 = text_14;
            value_11 = (int)pointer_11;
            value_6 = HIGH32(pointer_11);
            text_1 = text_16;
            value_20 = 1;
        }
        if (vector_2.m256i_i8[16] | (value_25 == 0)) {
            matching_catch_type = 0;
        } else {
            value_84 = value_20;
            matching_catch_type = find_matching_catch_type(pointer_10, text_1, (int64)&buffer_1[8]);
            text_2 = text_14;
            value_11 = (int)pointer_11;
            value_20 = value_84;
            value_6 = HIGH32(pointer_11);
            text_1 = text_16;
        }
        if (!value_25 || matching_catch_type)
            break;
        value_22 = *((uint32 *)text_2 + 3);
    LABEL_43:
        ++value_23;
        pointer_2 += 5;
        if (value_23 >= value_22) {
            value_2 = value_79;
            LOW32(value_4) = AT(uint32, value_79, 12);
            value_5 = vector_2.m256i_i64[0];
            value_21 = buffer_2[3];
            goto LABEL_45;
        }
    }
    *(uint128 *)&vector_2.m256i_u64[2] = (uint64)value_26;
    if (matching_catch_type)
        copy_exception_to_catch(pointer_10, text_16, (int64)&buffer_1[8], matching_catch_type, text_15);
    text_4 = text_16;
    text_5 = (char *)*((uint64 *)text_16 + 1);
    text_10 = &text_5[mm_extract_ps(*(Vec128 *)&vector_2.m256i_u64[2], 1)];
    text_11 = text_15;
    LOW32(value_74) = value_24;
    HIGH32(value_74) = get_unwind_map_state(buffer_2, value_24);
    pointer_5 = pointer_10;
    LOW32(pointer_6) = 0;
    pointer_7 = (char **)text_5;
    text_12 = text_5;
    value_41 = *((uint64 *)text_4 + 11);
    text_13 = (char *)vector_2.m256i_i64[1];
    value_75 = 0;
    pointer_8 = (uint32 *)*pointer_10;
    pointer_9 = pointer_10;
    *(uint64 *)buffer_1 = &text_10;
    call_catch_block(value_41, &text_13);
    if (AT(uint64, value_42, 80) != value_42)
        return 1;
    value_43 = value_42;
    value_79 = value_42;
    *(uint128 *)((char *)vector_2.m256i_i64 + 4) = 0;
    text_6 = (char *)(AT(uint64, value_42, 8) + **(uint32 **)(value_42 + 56) + 1LL);
    text_12 = text_6;
    value_44 = *(text_6 - 1);
    vector_2.m256i_i8[0] = value_44;
    value_84 = value_44;
    if ((value_44 & 4) != 0) {
        decode_compressed_uint(&text_12);
        value_44 = value_84;
        text_6 = text_12;
    }
    if ((value_44 & 8) != 0) {
        value_45 = *(uint32 *)text_6;
        text_6 += 4;
        text_12 = text_6;
        vector_2.m256i_i32[1] = value_45;
    }
    value_46 = 0;
    if ((value_44 & 0x10) != 0) {
        value_46 = *(uint32 *)text_6;
        text_6 += 4;
        text_12 = text_6;
        vector_2.m256i_i32[2] = value_46;
    }
    value_47 = *(uint32 *)text_6;
    text_12 = text_6 + 4;
    vector_2.m256i_i32[3] = value_47;
    if ((value_44 & 2) != 0) {
        text_11 = (char *)(AT(uint64, value_43, 8) + value_47);
        vector_2.m256i_i32[3] = 0;
        decode_compressed_uint_2 = decode_compressed_uint(&text_11);
        if (decode_compressed_uint_2) {
            value_48 = 0;
            value_49 = 0;
            do {
                if (*(uint32 *)&text_11[8 * value_48] == **(uint32 **)(value_43 + 16))
                    value_49 = *(uint32 *)&text_11[8 * value_48 + 4];
                ++value_48;
            } while (decode_compressed_uint_2 != (uint32)value_48);
            vector_2.m256i_i32[3] = value_49;
        }
        value_44 = value_84;
    }
    if ((value_44 & 1) != 0) {
        LOW32(value_50) = decode_compressed_uint(&text_12);
        value_44 = value_84;
        vector_2.m256i_i32[4] = value_50;
        value_50 = (uint32)value_50;
    } else {
        value_50 = 0;
    }
    value_51 = *pointer_11;
    value_83 = *pointer_11 == -529697949;
    if ((value_44 & 0x20) != 0 && value_51 != -529697949 && value_51 != -2147483610)
        return 1;
    value_80 = value_51;
    text_15 = (char *)pointer_10;
    if ((value_44 & 1) != 0)
        text_15 = *(char **)((char *)pointer_10 + value_50);
    value_52 = AT(uint64, value_43, 96);
    if (value_52 && AT(uint64, value_52, 40)) {
        value_53 = AT(uint32, value_52, 32);
    } else {
        state = get_state_from_address((uint32 *)&value_79, *(uint64 *)value_43);
        value_44 = value_84;
        value_53 = state;
    }
    value_54 = pointer_11[1];
    if ((value_54 & 2) != 0) {
        value_64 = value_53;
        value_65 = -1;
        state_2 = -1;
        if ((value_54 & 0x20) != 0) {
            value_66 = AT(uint64, value_43, 104);
            if (value_66)
                state_2 = AT(uint32, value_66, 16) - 1;
            else
                state_2 = get_state_from_address((uint32 *)&value_79, AT(uint64, value_43, 32));
        }
        thread_exception_slot_3 = get_thread_exception_slot();
        ++*((uint32 *)thread_exception_slot_3 + 4);
        if (state_2 >= 0)
            value_65 = state_2;
        LOW32(blocks) = value_64;
        if (value_64 > value_65) {
            while (1) {
                blocks = find_try_blocks_for_state((uint32 *)&value_79, blocks);
                value_69 = HIGH32(blocks);
                if (HIGH32(blocks)) {
                    if (!value_68)
                        break;
                }
                if (value_69) {
                    text_9 = &text_15[value_67];
                    blocks_2 = blocks;
                    if (value_68 != 1)
                        text_9 = *(char **)text_9;
                    value_70 = (int64 (*)(uint64, int64, int64, int64, int64, int64))(AT(uint64, value_43, 8) + value_69);
                    text_8 = 0;
                    goto LABEL_148;
                }
            LABEL_149:
                if (value_65 >= (int)blocks)
                    goto LABEL_150;
            }
            value_70 = (int64 (*)(uint64, int64, int64, int64, int64, int64))(AT(uint64, value_43, 8) + value_69);
            text_8 = text_15;
            text_9 = text_15;
            blocks_2 = blocks;
        LABEL_148:
            call_funclet(value_70, text_9, text_8, 0, 0);
            LOW32(blocks) = blocks_2;
            goto LABEL_149;
        }
    LABEL_150:
        thread_exception_slot_4 = get_thread_exception_slot();
        --*((uint32 *)thread_exception_slot_4 + 4);
        return 1;
    }
    if (!value_46) {
    LABEL_131:
        if ((value_44 & 0x40) != 0 && value_80 == -529697949)
            terminate_f50f2();
        return 1;
    }
    value_77 = value_53;
    text_14 = (char *)(AT(uint64, value_43, 8) + value_46);
    decode_compressed_uint_3 = decode_compressed_uint(&text_14);
    if (!decode_compressed_uint_3) {
    LABEL_130:
        value_44 = value_84;
        goto LABEL_131;
    }
    value_82 = value_80 != -529697949;
    while (1) {
        decode_compressed_uint_10 = decode_compressed_uint_3;
        ((int64 (*)())memset)((char *)buffer_2 + 4, 0, 28);
        decode_compressed_uint_4 = decode_compressed_uint(&text_14);
        LOW32(value_78) = decode_compressed_uint_4;
        decode_compressed_uint_5 = decode_compressed_uint(&text_14);
        HIGH32(value_78) = decode_compressed_uint_5;
        decode_compressed_uint(&text_14);
        value_55 = *(uint32 *)text_14;
        text_14 += 4;
        text_16 = (char *)(AT(uint64, value_43, 8) + value_55);
        decode_compressed_uint_6 = decode_compressed_uint(&text_16);
        if (decode_compressed_uint_6)
            break;
    LABEL_129:
        decode_compressed_uint_3 = decode_compressed_uint_10 - 1;
        if (decode_compressed_uint_10 == 1)
            goto LABEL_130;
    }
    decode_compressed_uint_7 = decode_compressed_uint_6;
    value_81 = (int)value_77 > decode_compressed_uint_5 || decode_compressed_uint_4 < 0 || (int)value_77 < decode_compressed_uint_4;
    decode_compressed_uint_11 = decode_compressed_uint_4;
    while (1) {
        text_7 = text_16++;
        value_56 = (uint8)*text_7;
        value_57 = 0;
        decode_compressed_uint_8 = 0;
        if ((value_56 & 1) != 0)
            decode_compressed_uint_8 = decode_compressed_uint(&text_16);
        LOW32(buffer_2[0]) = decode_compressed_uint_8;
        if ((value_56 & 2) != 0) {
            value_57 = *(uint32 *)text_16;
            text_16 += 4;
        }
        vector_2.m256i_i64[3] = JOIN64(value_57, decode_compressed_uint_7);
        HIGH32(buffer_2[0]) = value_57;
        decode_compressed_uint_9 = 0;
        if ((value_56 & 4) != 0)
            decode_compressed_uint_9 = decode_compressed_uint(&text_16);
        LOW32(buffer_2[1]) = decode_compressed_uint_9;
        value_58 = *(uint32 *)text_16;
        text_16 += 4;
        *(uint64 *)&buffer_1[16] = value_58;
        HIGH32(buffer_2[1]) = value_58;
        HIGH32(buffer_2[2]) = (value_56 >> 4) & 3;
        if (HIGH32(buffer_2[2])) {
            value_59 = 0;
            do {
                if ((value_56 & 8) != 0) {
                    value_62 = *(uint32 *)text_16;
                    text_16 += 4;
                } else {
                    value_60 = value_43;
                    value_61 = **(uint32 **)(value_43 + 16);
                    value_62 = value_61 + decode_compressed_uint(&text_16);
                    value_43 = value_60;
                }
                if (value_59 <= 1)
                    *((uint32 *)&buffer_2[3] + value_59) = value_62;
                ++value_59;
            } while (((value_56 >> 4) & 3) != value_59);
        }
        if (!value_81) {
            if (!value_83) {
                destroy_exception_object(pointer_11, value_76);
                value_83 = 1;
            }
            value_63 = vector_2.m256i_i32[7];
            pointer_4 = value_82 | (uint8)(vector_2.m256i_i32[7] == 0) ? 0LL : find_matching_catch_type(pointer_11, value_43, &value_78);
            if (!value_63 || pointer_4)
                break;
        }
        decode_compressed_uint_7 = vector_2.m256i_i32[6] - 1;
        if (vector_2.m256i_i32[6] == 1)
            goto LABEL_129;
    }
    if (pointer_4)
        copy_exception_to_catch(pointer_11, value_43, &value_78, pointer_4, text_15);
    text_12 = (char *)(AT(uint64, value_43, 8) + *(uint64 *)&buffer_1[16]);
    text_13 = text_15;
    LOW32(value_75) = decode_compressed_uint_11;
    HIGH32(value_75) = find_try_blocks_for_state((uint32 *)&value_79, decode_compressed_uint_11);
    pointer_8 = pointer_11;
    LOW32(pointer_9) = (value_56 >> 4) & 3;
    *(Vec128 *)buffer_1 =
        mm_add_epi64(mm_shuffle_epi32(mm_loadl_epi64((const Vec128 *)(value_43 + 8)), 68), mm_cvtepu32_epi64((__m64)buffer_2[3]));
    value_71 = AT(uint64, value_43, 88);
    text_11 = (char *)pointer_10;
    value_74 = 0;
    pointer_5 = (uint32 *)*pointer_11;
    pointer_6 = pointer_11;
    pointer_7 = &text_12;
    call_catch_block(value_71, &text_11);
    return adjust_virtual_base_if_set(value_73, value_72);
}

// Looks up the module of an address and unwinds one frame with its tables.
int64 unwind_one_frame(uint8 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, uint64 *pointer_1) {
    int value_1;
    int64 module;
    int64 *pointer_2;
    uint64 buffer_1[8];
    uint64 *a5a;

    value_1 = arg_3;
    module = find_module_by_address();
    if (module && arg_4 && (pointer_2 = *(int64 **)(module + 32)) != 0) {
        apply_unwind_codes(buffer_1, pointer_2, value_1, (uint32 *)arg_4, arg_1, arg_5);
        *pointer_1 = buffer_1[2];
        *a5a = buffer_1[0];
        return buffer_1[1];
    } else {
        AT(uint64, arg_5, 248) = 0;
        return 0;
    }
}

// Calls a function pointer passing many arguments across the calling convention.
int64 PC_CALL call_function_with_windows_args(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11;
    int64 (*value_1)(int64, int64, int64, int64, int64, int64, int64, int64, int64, int64, int64, int64, int64, int64);

    return value_1(arg_1, arg_2, arg_3, arg_4, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11);
}

// Interprets x64 unwind codes to restore registers of the caller.
int64 apply_unwind_codes(int64 arg_1, int64 *pointer_1, int arg_2, uint32 *pointer_2, uint8 arg_3, int64 arg_4) {
    uint32 value_1, value_8, value_16;
    int64 value_2, value_4, value_5, value_7, value_15, value_18, value_20, result, value_22, value_23, value_24;
    char value_3, value_25;
    uint64 value_6, value_10;
    bool value_9, value_26;
    uint8 value_11;
    int value_12, value_14, value_17, value_19;
    uint16 value_13;
    int64 value_21;
    uint64 *pointer_3;

    AT(uint128, arg_1, 8) = 0;
    value_24 = *pointer_1;
    value_1 = arg_2 - *pointer_1 - *pointer_2;
    value_26 = 1;
    value_2 = 0;
    value_25 = 0;
    value_3 = 0;
    do {
        value_4 = pointer_2[2];
        value_5 = value_24 + value_4 + 4;
        value_6 = *(uint8 *)(value_24 + value_4 + 2);
        value_7 = *(uint8 *)(value_24 + value_4 + 3) & 0xF;
        if ((value_3 & 1) == 0) {
            value_8 = *(uint8 *)(value_24 + value_4 + 1);
            value_9 = value_1 >= value_8;
            value_26 = value_1 >= value_8;
            if (*(uint8 *)(value_24 + value_4 + 2)) {
                value_9 = value_1 >= value_8;
                if (value_1 < value_8) {
                    value_10 = 1;
                    do {
                        value_9 = (*(uint16 *)(value_5 + 2 * value_10 - 2) & 0xF00) == 768 &&
                                  value_1 >= (uint8) * (uint16 *)(value_5 + 2 * value_10 - 2);
                        if (value_10 >= value_6)
                            break;
                        ++value_10;
                    } while (!value_9);
                }
            }
            if ((uint8)value_7 && value_9)
                value_2 = *(uint64 *)(arg_4 + 8 * value_7 + 120) - (*(uint8 *)(value_24 + value_4 + 3) & 0xF0);
            else
                value_2 = AT(uint64, arg_4, 152);
        }
        value_11 = AT(uint8, value_24, value_4);
        if (*(uint8 *)(value_24 + value_4 + 2)) {
            value_22 = (uint8)value_7;
            value_23 = *(uint8 *)(value_24 + value_4 + 3) & 0xF0;
            value_12 = 0;
            do {
                value_13 = *(uint16 *)(value_5 + 2LL * value_12);
                value_14 = HIGH8(value_13) & 0xF;
                value_15 = value_13 >> 12;
                if (value_14 == 5 || value_14 == 9 || (value_16 = 0, (uint16)value_14 == 1) && (uint8)value_15)
                    value_16 = *(uint32 *)(value_5 + 2LL * value_12 + 2);
                value_17 = value_12 + 1;
                switch (HIGH8(*(uint16 *)(value_5 + 2LL * value_12)) & 0xF) {
                case 0:
                    if (value_1 >= (uint8)value_13) {
                        *(uint64 *)(arg_4 + 8 * value_15 + 120) = **(uint64 **)(arg_4 + 152);
                        AT(uint64, arg_4, 152) += 8LL;
                    }
                    break;
                case 1:
                    if (value_1 >= (uint8)value_13) {
                        if (!(uint8)value_15)
                            value_16 = 8 * *(uint16 *)(value_5 + 2LL * value_12 + 2);
                        AT(uint64, arg_4, 152) += value_16;
                    }
                    value_17 = value_17 - ((uint8)value_15 == 0) + 2;
                    break;
                case 2:
                    if (value_1 >= (uint8)value_13) {
                        value_18 = AT(uint64, arg_4, 152) + 8LL * (value_13 >> 12) + 8;
                        goto LABEL_28;
                    }
                    break;
                case 3:
                    if (value_1 >= (uint8)value_13) {
                        value_18 = *(uint64 *)(arg_4 + 8 * value_22 + 120) - value_23;
                    LABEL_28:
                        AT(uint64, arg_4, 152) = value_18;
                    }
                    break;
                case 4:
                    if (value_1 >= (uint8)value_13)
                        *(uint64 *)(arg_4 + 8LL * (value_13 >> 12) + 120) =
                            *(uint64 *)(value_2 + 8LL * *(uint16 *)(value_5 + 2LL * value_12 + 2));
                    goto LABEL_43;
                case 5:
                    if (value_1 >= (uint8)value_13)
                        *(uint64 *)(arg_4 + 8LL * (value_13 >> 12) + 120) = AT(uint64, value_2, value_16);
                    goto LABEL_31;
                case 6:
                    goto LABEL_43;
                case 7:
                    goto LABEL_31;
                case 8:
                    if (value_1 >= (uint8)value_13)
                        *(uint128 *)(arg_4 + 16 * (uint32)(value_13 >> 12) + 416) =
                            *(uint128 *)(16 * (uint32) * (uint16 *)(value_5 + 2LL * value_12 + 2) + value_2);
                LABEL_43:
                    value_19 = value_12 + 2;
                    goto LABEL_44;
                case 9:
                    if (value_1 >= (uint8)value_13)
                        *(uint128 *)(arg_4 + 16 * (uint32)(value_13 >> 12) + 416) = AT(uint128, value_2, value_16);
                LABEL_31:
                    value_19 = value_12 + 3;
                LABEL_44:
                    value_17 = value_19;
                    break;
                case 0xA:
                    if (value_1 >= (uint8)value_13) {
                        value_20 = AT(uint64, arg_4, 152);
                        value_21 = (uint8)value_15 != 0;
                        AT(uint64, arg_4, 248) = *(uint64 *)(value_20 + 8 * value_21);
                        AT(uint64, arg_4, 152) = *(uint64 *)(value_20 + 8 * value_21 + 24);
                        value_25 = 1;
                    }
                    break;
                default:
                    break;
                }
                value_12 = value_17;
            } while (value_17 < (int)value_6);
        }
        pointer_2 = (uint32 *)(((2 * (uint32)value_6 + 2) & 0xFFFFFFFC) + value_5);
        value_1 = -1;
        value_3 = 1;
    } while ((value_11 & 0x20) != 0);
    result = arg_1;
    *(uint64 *)arg_1 = value_2;
    if (((value_11 >> 3) & arg_3) != 0 && value_26) {
        AT(uint64, arg_1, 8) = *pointer_1 + *pointer_2;
        AT(uint64, arg_1, 16) = pointer_2 + 1;
    }
    if ((value_25 & 1) == 0) {
        pointer_3 = *(uint64 **)(arg_4 + 152);
        AT(uint64, arg_4, 248) = *pointer_3;
        AT(uint64, arg_4, 152) = pointer_3 + 1;
    }
    return result;
}

// Restores a context and continues execution there without return.
void __noreturn resume_at_context(uint64 *pointer_1, int64 arg_1) {
    restore_context_and_resume(pointer_1, 0, arg_1, 0, 0);
    report_unhandled_exception(*pointer_1);
}

// Calls a catch funclet with a prepared record.
int64 call_catch_block(int64 arg_1, int64 arg_2) {
    uint8 buffer_1[1264];
    uint64 buffer_2[158];

    memcpy_import();
    LOW8(buffer_2[154]) = AT(uint8, arg_1, 1);
    buffer_2[155] = AT(uint64, arg_1, 16);
    buffer_2[156] = 0;
    copy_memory(buffer_1, buffer_2, sizeof(buffer_1));
    ((void (*)(int64))inside_41f75)(arg_2);
    return (int64)get_exception_state_slot();
}

// Returns the address of the current exception state.
void *get_exception_state_slot(void) {
    return &cpp_exceptions_data_2a3140;
}

// Returns a state number from a function's compressed table.
int64 get_unwind_map_state(uint64 *pointer_1, int arg_1) {
    int64 value_1, result;

    value_1 = pointer_1[1];
    result = 0xFFFFFFFFLL;
    if (AT(uint32, value_1, 4) > arg_1)
        return *(uint64 *)(*(uint64 *)(*pointer_1 + 8LL) + AT(uint32, value_1, 8) + 8LL * arg_1);
    return result;
}

// Calls the thrown object's destructor if it has one.
char *destroy_exception_object(uint32 *pointer_1, int64 arg_1) {
    char *result;
    int64 (*value_1)(uint64, int64, int64, int64, int64, int64);
    uint64 buffer_1[5];

    result = get_thread_exception_slot();
    value_1 = *(int64(**)(uint64, int64, int64, int64, int64, int64))result;
    if (*(uint64 *)result) {
        if ((pointer_1[1] & 1) == 0) {
            buffer_1[0] = pointer_1;
            buffer_1[1] = arg_1;
            return (char *)call_funclet(value_1, *pointer_1, buffer_1, 0, 0);
        }
    }
    return result;
}

// Compares catch handlers with the thrown type and returns the fitting one.
uint32 *find_matching_catch_type(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_8, value_9;
    int value_10;
    uint32 *value_7;

    value_1 = AT(uint64, arg_1, 56);
    value_9 = AT(uint64, arg_1, 48);
    value_2 = AT(uint32, value_9, 12);
    value_8 = AT(uint32, value_1, value_2);
    if (!AT(uint32, value_1, value_2))
        return 0;
    value_3 = value_1 + value_2;
    value_10 = AT(uint32, arg_3, 8);
    value_4 = 0;
    while (1) {
        value_5 = value_3;
        value_6 = *(uint32 *)(value_3 + 4 * value_4 + 4);
        if (!(uint32)strcmp() && ((uint8) ~(uint8)value_10 & *(uint8 *)value_9 & 7) == 0) {
            value_7 = (uint32 *)(value_1 + value_6);
            if ((value_10 & 8) != 0 || (*value_7 & 2) == 0)
                break;
        }
        ++value_4;
        value_3 = value_5;
        if (value_8 == value_4)
            return 0;
    }
    return value_7;
}

// Copies or constructs the thrown object into the catch variable.
void copy_exception_to_catch(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8;
    int64 *pointer_1;

    if (!AT(uint32, arg_3, 16))
        return;
    pointer_1 = (int64 *)(arg_5 + AT(int, arg_3, 16));
    value_1 = AT(uint64, arg_1, 40);
    if ((AT(uint8, arg_3, 8) & 8) != 0) {
        value_5 = value_1 + AT(int, arg_4, 8);
        value_6 = AT(uint32, arg_4, 12);
        if ((int)value_6 >= 0)
            value_5 += *(int *)(AT(uint64, value_1, value_6) + AT(int, arg_4, 16)) + value_6;
        goto LABEL_10;
    }
    if ((*(uint8 *)arg_4 & 1) != 0 || !AT(uint32, arg_4, 24)) {
        memcpy_import();
        if ((*(uint8 *)arg_4 & 1) == 0)
            return;
        if (AT(uint32, arg_4, 20) != 8)
            return;
        value_7 = *pointer_1;
        if (!*pointer_1)
            return;
        value_5 = value_7 + AT(int, arg_4, 8);
        value_8 = AT(uint32, arg_4, 12);
        if ((int)value_8 >= 0)
            value_5 += *(int *)(AT(uint64, value_7, value_8) + AT(int, arg_4, 16)) + value_8;
    LABEL_10:
        *pointer_1 = value_5;
        return;
    }
    value_2 = AT(uint64, arg_1, 56) + AT(uint32, arg_4, 24);
    value_3 = value_1 + AT(int, arg_4, 8);
    value_4 = AT(uint32, arg_4, 12);
    if ((int)value_4 >= 0)
        value_3 += *(int *)(AT(uint64, value_1, value_4) + AT(int, arg_4, 16)) + value_4;
    ((int64 (*)())call_funclet)(value_2, pointer_1, value_3, 1, 0, AT(uint64, arg_2, 88));
}

// Maps a code offset to its exception state using compressed tables. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 get_state_from_address(uint32 *pointer_1, int arg_1) {
    int64 value_1;
    uint32 value_2, value_3, decode_compressed_uint_4, decode_compressed_uint_5;
    int decode_compressed_uint_2, decode_compressed_uint_3, decode_compressed_uint_6;
    char *buffer_1[6];

    if (pointer_1[5]) {
        value_1 = *(uint64 *)(*(uint64 *)pointer_1 + 8LL);
        value_2 = arg_1 - value_1 - **(uint32 **)(*(uint64 *)pointer_1 + 16LL);
        buffer_1[0] = (char *)(value_1 + pointer_1[5]);
        decode_compressed_uint_2 = decode_compressed_uint(buffer_1);
        value_3 = -1;
        if (decode_compressed_uint_2) {
            decode_compressed_uint_3 = decode_compressed_uint_2;
            decode_compressed_uint_4 = decode_compressed_uint(buffer_1);
            if (decode_compressed_uint_4 <= value_2) {
                decode_compressed_uint_5 = decode_compressed_uint_4;
                do {
                    decode_compressed_uint_6 = decode_compressed_uint(buffer_1);
                    if (!--decode_compressed_uint_3)
                        break;
                    decode_compressed_uint_5 += decode_compressed_uint(buffer_1);
                } while (decode_compressed_uint_5 <= value_2);
                return (uint32)(decode_compressed_uint_6 - 1);
            }
        }
    } else {
        return (uint32)-1;
    }
    return value_3;
}

// Finds the range of try blocks that cover a state.
int64 find_try_blocks_for_state(uint32 *pointer_1, int arg_1) {
    int64 value_1;
    int value_2, value_3;
    int128 wide_1;
    char *text_1;
    char *decode_unwind_map_entry_2;
    char *text_2;
    uint32 buffer_1[4];
    char *buffer_2[6];

    value_1 = 0xFFFFFFFFLL;
    wide_1 = block_16bbe0;
    if (pointer_1[3]) {
        buffer_2[0] = (char *)(*(uint64 *)(*(uint64 *)pointer_1 + 8LL) + pointer_1[3]);
        if ((int)decode_compressed_uint(buffer_2) > arg_1) {
            text_1 = buffer_2[0];
            if (arg_1 < 0) {
                value_3 = -1;
                text_2 = 0;
            } else {
                value_2 = arg_1 + 1;
                do {
                    decode_unwind_map_entry_2 = decode_unwind_map_entry((int64 *)buffer_2, &wide_1);
                    --value_2;
                } while (value_2);
                text_2 = decode_unwind_map_entry_2;
                value_3 = wide_1;
                buffer_2[0] = text_1;
                if (text_1 < decode_unwind_map_entry_2) {
                    value_3 = 0;
                    do {
                        decode_unwind_map_entry((int64 *)buffer_2, buffer_1);
                        ++value_3;
                    } while (buffer_2[0] < text_2);
                }
            }
            if (text_2 == text_1)
                value_3 = 0;
            LOW32(wide_1) = value_3;
            return wide_1;
        }
    }
    return value_1;
}

// Reads a variable-length integer of the exception tables.
int64 decode_compressed_uint(char **pointer_1) {
    char value_1;
    uint32 value_2;
    uint8 value_3;
    int64 value_4;
    char *text_1;

    text_1 = *pointer_1;
    value_1 = **pointer_1;
    value_2 = 1;
    if ((value_1 & 1) != 0) {
        value_3 = value_1 & 0xF;
        value_2 = 2;
        if ((value_3 & 2) != 0) {
            value_2 = 3;
            if ((value_3 & 4) != 0)
                value_2 = 5 - (value_3 < 8u);
        }
    }
    value_4 = value_2;
    memcpy_import();
    *pointer_1 = &text_1[value_4];
    return 0;
}

// Decodes one unwind map entry and returns the previous one.
char *decode_unwind_map_entry(int64 *pointer_1, uint32 *pointer_2) {
    int64 value_1;
    uint32 decode_compressed_uint_2;
    int decode_compressed_uint_3, value_2, value_3, value_4;

    value_1 = *pointer_1;
    decode_compressed_uint_2 = decode_compressed_uint((char **)pointer_1);
    decode_compressed_uint_3 = 0;
    value_2 = 0;
    value_3 = decode_compressed_uint_2 & 3;
    if ((decode_compressed_uint_2 & 3) != 0) {
        value_2 = *(uint32 *)*pointer_1;
        *pointer_1 += 4;
    }
    value_4 = 2 * (value_3 == 2);
    if (value_3 == 1)
        value_4 = 1;
    pointer_2[1] = value_2;
    pointer_2[3] = value_4;
    if ((uint32)(value_3 - 1) <= 1)
        decode_compressed_uint_3 = decode_compressed_uint((char **)pointer_1);
    pointer_2[2] = decode_compressed_uint_3;
    return (char *)(value_1 - (decode_compressed_uint_2 >> 2));
}

extern _UNKNOWN inside_43f2e;

// Adjusts an object pointer for a virtual base when the offset is set. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 adjust_virtual_base_if_set(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = AT(uint32, arg_2, 4);
    if ((int)value_2 < 0)
        continue_at(inside_43f2e);
    return compute_virtual_base_pointer(arg_1, arg_2, value_1, value_2);
}

// Computes the object pointer through the virtual base table. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
int64 compute_virtual_base_pointer(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    return *(int *)(AT(uint64, arg_4, arg_1) + AT(int, arg_2, 8)) + arg_4 + value_1;
}

extern _UNKNOWN inside_43fce;

// Calls the thrown object cleanup when a record is given. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 destroy_thrown_if_present(int64 arg_1, int64 arg_2) {
    int64 result;

    if (!arg_2)
        continue_at(inside_43fce);
    cleanup_caught_exception(arg_1, (int64 *)arg_2);
    return result;
}

// Checks a C++ exception record and runs the destructor for its type.
void cleanup_caught_exception(int64 arg_1, int64 *pointer_1) {
    int64 value_1, value_2, value_3, value_4;

    if (arg_1) {
        value_1 = *pointer_1;
        if (*pointer_1) {
            if (*(uint32 *)value_1 == -529697949) {
                value_2 = AT(uint64, value_1, 48);
                if (value_2) {
                    value_3 = *(uint32 *)(AT(uint64, value_1, 56) + AT(uint32, value_2, 12));
                    value_4 = 0;
                    do {
                        if (value_3 == value_4)
                            break;
                        ++value_4;
                    } while ((uint32)strcmp());
                }
            }
        }
    }
}

// Looks up the function of the current frame and steps to its caller.
bool advance_stack_frame(int64 arg_1, uint8 arg_2, uint64 *pointer_1) {
    int64 module, value_1;
    uint64 value_2;
    int128 wide_1;
    uint32 *function_table_entry;

    *pointer_1 = AT(char, arg_1, 1232) + AT(uint64, arg_1, 248) - 1LL;
    module = find_module_by_address();
    if (!module) {
        pointer_1[1] = 0;
        return 0;
    }
    value_1 = AT(uint64, module, 32);
    pointer_1[1] = value_1;
    if (!value_1)
        return 0;
    memcpy_import();
    AT(uint128, pointer_1, 3) = 0;
    pointer_1[5] = 0;
    function_table_entry = find_function_table_entry(value_1, *pointer_1);
    pointer_1[2] = function_table_entry;
    if (function_table_entry) {
        apply_unwind_codes(&wide_1, (int64 *)pointer_1[1], *pointer_1, function_table_entry, arg_2, (int64)(pointer_1 + 6));
        AT(uint128, pointer_1, 3) = wide_1;
        value_2 = pointer_1[25];
    } else {
        pointer_1[37] = **(uint64 **)(arg_1 + 152);
        value_2 = pointer_1[25] + 8LL;
        pointer_1[25] = value_2;
    }
    return value_2 > AT(uint64, arg_1, 152);
}

// Builds the dispatcher context and calls a frame's language handler.
int64 call_language_handler(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_7, a5a, a6a;
    Vec128 si128, vector_1;
    int128 wide_1;
    uint64 buffer_1[6];
    uint64 *pointer_1;

    value_1 = **(uint64 **)(arg_1 + 8);
    value_2 = AT(uint64, arg_1, 16);
    value_3 = AT(uint64, arg_1, 24);
    buffer_1[0] = *(uint64 *)arg_1;
    buffer_1[1] = value_1;
    buffer_1[2] = value_2;
    buffer_1[3] = value_3;
    buffer_1[4] = arg_6;
    buffer_1[5] = arg_5;
    si128 = mm_load_si128((const Vec128 *)(arg_1 + 32));
    vector_1 = si128;
    wide_1 = 0;
    value_4 = AT(uint64, arg_2, 1248);
    if (value_4 && *(uint8 *)value_4 == 1)
        DWORD2(wide_1) = *(uint32 *)(AT(uint64, value_4, 24) + 72LL);
    pointer_1 = buffer_1;
    value_5 = a6a;
    value_6 = value_4;
    value_7 = a5a;
    if (*(uint8 *)a6a == 1)
        AT(uint64, a6a, 24) = buffer_1;
    return ((int64 (*)())call_funclet)(si128.m128i_i64[0], arg_3, value_3, arg_4, buffer_1, a6a);
}

// Takes handler data from a nested exception frame.
void *read_handler_from_nested_frame(int64 arg_1, int64 arg_2) {
    int64 value_1;
    void *result;

    memcpy_import();
    AT(uint8, arg_1, 1232) = 0;
    AT(uint64, arg_1, 1248) = 0;
    result = &cpp_exceptions_data_44a9f;
    if (*(uint8 **)(arg_1 + 248) == &cpp_exceptions_data_44a9f) {
        value_1 = *(uint64 *)(AT(uint64, arg_1, 152) + 32LL);
        AT(uint64, arg_1, 1248) = value_1;
        memcpy_import();
        AT(uint8, arg_1, 1232) = AT(uint8, value_1, 1);
        result = *(void **)(value_1 + 16);
        if (result)
            AT(uint64, arg_1, 1240) = result;
    }
    return result;
}

// Captures registers and throws a C++ exception. Careful: this C does not know where the original gets r10, rax
// from; the ELF uses the exact code.
void __noreturn _CxxThrowException(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, vec_f4 vector_1_in,
                                   vec_f4 vector_2_in, vec_f4 vector_3_in, vec_f4 vector_4_in, vec_f4 vector_5_in, vec_f4 vector_6_in,
                                   vec_f4 vector_7_in, vec_f4 vector_8_in, char arg_7) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4 = {.f4 = vector_4_in};
    Vec128 vector_5 = {.f4 = vector_5_in};
    Vec128 vector_6 = {.f4 = vector_6_in};
    Vec128 vector_7 = {.f4 = vector_7_in};
    Vec128 vector_8 = {.f4 = vector_8_in};
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    int128 wide_7, wide_8;
    Vec128 vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_16;
    uint32 buffer_1[30];
    char *text_1;
    void *pointer_1;
    void *retaddr;

    value_2 = arg_4;
    value_3 = arg_3;
    text_1 = &arg_7;
    value_4 = arg_2;
    value_5 = arg_1;
    value_6 = arg_5;
    value_7 = arg_6;
    pointer_1 = retaddr;
    buffer_1[12] = (uint32)0x10000BLL;
    buffer_1[13] = mm_getcsr();
    vector_9 = vector_1;
    vector_10 = vector_2;
    vector_11 = vector_3;
    vector_12 = vector_4;
    vector_13 = vector_5;
    vector_14 = vector_6;
    vector_15 = vector_7;
    vector_16 = vector_8;
    throw_cpp_exception(arg_4, arg_3, arg_5, arg_6, buffer_1);
}

// Captures registers and raises a Windows exception. Careful: this C does not know where the original gets r10,
// rax from; the ELF uses the exact code.
void __noreturn RaiseException(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, vec_f4 vector_1_in,
                               vec_f4 vector_2_in, vec_f4 vector_3_in, vec_f4 vector_4_in, vec_f4 vector_5_in, vec_f4 vector_6_in,
                               vec_f4 vector_7_in, vec_f4 vector_8_in, char arg_7) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4 = {.f4 = vector_4_in};
    Vec128 vector_5 = {.f4 = vector_5_in};
    Vec128 vector_6 = {.f4 = vector_6_in};
    Vec128 vector_7 = {.f4 = vector_7_in};
    Vec128 vector_8 = {.f4 = vector_8_in};
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    int128 wide_7, wide_8;
    Vec128 vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_16;
    uint32 buffer_1[30];
    char *text_1;
    void *pointer_1;
    void *retaddr;

    value_2 = arg_4;
    value_3 = arg_3;
    text_1 = &arg_7;
    value_4 = arg_2;
    value_5 = arg_1;
    value_6 = arg_5;
    value_7 = arg_6;
    pointer_1 = retaddr;
    buffer_1[12] = (uint32)0x10000BLL;
    buffer_1[13] = mm_getcsr();
    vector_9 = vector_1;
    vector_10 = vector_2;
    vector_11 = vector_3;
    vector_12 = vector_4;
    vector_13 = vector_5;
    vector_14 = vector_6;
    vector_15 = vector_7;
    vector_16 = vector_8;
    ((void (*)(int64, int64, int64, int64, uint32 *))inside_41ce0)(arg_4, arg_3, arg_5, arg_6, buffer_1);
    BUG();
}

// Captures registers and unwinds to a target frame. Careful: this C does not know where the original gets r10,
// rax from; the ELF uses the exact code.
void __noreturn RtlUnwind(int64 arg_1, int64 arg_2, int64 arg_3, uint64 arg_4, uint64 *pointer_1, uint64 *pointer_2, vec_f4 vector_1_in,
                          vec_f4 vector_2_in, vec_f4 vector_3_in, vec_f4 vector_4_in, vec_f4 vector_5_in, vec_f4 vector_6_in,
                          vec_f4 vector_7_in, vec_f4 vector_8_in, char arg_5) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4 = {.f4 = vector_4_in};
    Vec128 vector_5 = {.f4 = vector_5_in};
    Vec128 vector_6 = {.f4 = vector_6_in};
    Vec128 vector_7 = {.f4 = vector_7_in};
    Vec128 vector_8 = {.f4 = vector_8_in};
    int64 value_1, value_3, value_4, value_5, value_6;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    int128 wide_7, wide_8;
    uint64 value_2;
    Vec128 vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_16;
    uint32 buffer_1[30];
    char *text_1;
    uint64 *pointer_3;
    uint64 *pointer_4;
    void *pointer_5;
    void *retaddr;

    value_2 = arg_4;
    value_3 = arg_3;
    text_1 = &arg_5;
    value_4 = arg_2;
    value_5 = arg_1;
    pointer_3 = pointer_1;
    pointer_4 = pointer_2;
    pointer_5 = retaddr;
    buffer_1[12] = (uint32)0x10000BLL;
    buffer_1[13] = mm_getcsr();
    vector_9 = vector_1;
    vector_10 = vector_2;
    vector_11 = vector_3;
    vector_12 = vector_4;
    vector_13 = vector_5;
    vector_14 = vector_6;
    vector_15 = vector_7;
    vector_16 = vector_8;
    unwind_to_target_frame(arg_4, arg_3, pointer_1, pointer_2, buffer_1, pointer_2);
    BUG();
}

// Captures registers and unwinds to a saved jump point. Careful: this C does not know where the original gets
// r10, rax from; the ELF uses the exact code.
void __noreturn longjmp(int64 arg_1, int64 arg_2, int64 arg_3, uint64 *pointer_1, int64 arg_4, int64 arg_5, vec_f4 vector_1_in,
                        vec_f4 vector_2_in, vec_f4 vector_3_in, vec_f4 vector_4_in, vec_f4 vector_5_in, vec_f4 vector_6_in,
                        vec_f4 vector_7_in, vec_f4 vector_8_in, char arg_6) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4 = {.f4 = vector_4_in};
    Vec128 vector_5 = {.f4 = vector_5_in};
    Vec128 vector_6 = {.f4 = vector_6_in};
    Vec128 vector_7 = {.f4 = vector_7_in};
    Vec128 vector_8 = {.f4 = vector_8_in};
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_7;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    int128 wide_7, wide_8;
    Vec128 vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_16;
    uint32 buffer_1[30];
    uint64 *pointer_2;
    char *text_1;
    void *pointer_3;
    void *retaddr;

    pointer_2 = pointer_1;
    value_2 = arg_3;
    text_1 = &arg_6;
    value_3 = arg_2;
    value_4 = arg_1;
    value_5 = arg_4;
    value_6 = arg_5;
    pointer_3 = retaddr;
    buffer_1[12] = (uint32)0x10000BLL;
    buffer_1[13] = mm_getcsr();
    vector_9 = vector_1;
    vector_10 = vector_2;
    vector_11 = vector_3;
    vector_12 = vector_4;
    vector_13 = vector_5;
    vector_14 = vector_6;
    vector_15 = vector_7;
    vector_16 = vector_8;
    unwind_for_long_jump(pointer_1, arg_3, arg_4, arg_5, buffer_1);
    BUG();
}

// Captures registers and returns the current exception slot. Careful: this C does not know where the original
// gets r10, r12, r13, r14, r15, rax, rbp, rbx from; the ELF uses the exact code.
int64 __current_exception(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, vec_f4 vector_1_in,
                          vec_f4 vector_2_in, vec_f4 vector_3_in, vec_f4 vector_4_in, vec_f4 vector_5_in, vec_f4 vector_6_in,
                          vec_f4 vector_7_in, vec_f4 vector_8_in, char arg_7) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4 = {.f4 = vector_4_in};
    Vec128 vector_5 = {.f4 = vector_5_in};
    Vec128 vector_6 = {.f4 = vector_6_in};
    Vec128 vector_7 = {.f4 = vector_7_in};
    Vec128 vector_8 = {.f4 = vector_8_in};
    int64 value_1, value_2, value_3, value_4, value_5, value_6;
    int64 value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    int128 wide_7, wide_8;
    Vec128 vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_16;
    uint32 buffer_1[30];
    char *text_1;
    void *pointer_1;
    void *retaddr;

    value_2 = arg_4;
    value_3 = arg_3;
    text_1 = &arg_7;
    value_6 = arg_2;
    value_7 = arg_1;
    value_8 = arg_5;
    value_9 = arg_6;
    pointer_1 = retaddr;
    buffer_1[12] = (uint32)0x10000BLL;
    buffer_1[13] = mm_getcsr();
    vector_9 = vector_1;
    vector_10 = vector_2;
    vector_11 = vector_3;
    vector_12 = vector_4;
    vector_13 = vector_5;
    vector_14 = vector_6;
    vector_15 = vector_7;
    vector_16 = vector_8;
    return ((int64 (*)(int64, int64, int64, uint32 *))inside_41d71)(arg_1, arg_2, arg_3, buffer_1);
}

// Loads floating point state and pushes saved registers from a context.
int64 load_context_registers(int64 arg_1) {
    int64 value_1;

    if ((AT(uint32, arg_1, 48) & 8) != 0 && AT(uint32, arg_1, 52)) {
        AT(uint32, arg_1, 52) = (uint16)AT(uint32, arg_1, 52);
        mm_setcsr(AT(uint32, arg_1, 52));
    }
    value_1 = AT(uint64, arg_1, 152);
    *(uint64 *)(value_1 - 8) = AT(uint64, arg_1, 248);
    *(uint64 *)(value_1 - 16) = AT(uint64, arg_1, 128);
    *(uint64 *)(value_1 - 24) = AT(uint64, arg_1, 176);
    return AT(uint64, arg_1, 120);
}

// Calls an exception funclet with the function pointer as first argument.
int64 call_funclet(int64 (*pointer_1)(uint64, int64, int64, int64, int64, int64), int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return pointer_1(pointer_1, arg_1, arg_2, arg_1, arg_3, arg_4);
}

// Saves the registers and vector state of the caller into a context record. Careful: this C does not know where
// the original gets rdi from; the ELF uses the exact code.
int64 PC_CALL save_full_cpu_context(int64 arg_1, int64 arg_2) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16;
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14;
    int64 value_15, result, value_16, value_17;
    int64 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    pointer_1 = 0;
    *(uint64 *)arg_2 = &value_17;
    wide_1 = *((uint128 *)pointer_1 + 9);
    wide_2 = *((uint128 *)pointer_1 + 10);
    wide_3 = *((uint128 *)pointer_1 + 11);
    wide_4 = *((uint128 *)pointer_1 + 12);
    wide_5 = *((uint128 *)pointer_1 + 13);
    wide_6 = *((uint128 *)pointer_1 + 14);
    wide_7 = *((uint128 *)pointer_1 + 15);
    wide_8 = *((uint128 *)pointer_1 + 16);
    wide_9 = *((uint128 *)pointer_1 + 17);
    wide_10 = *((uint128 *)pointer_1 + 18);
    wide_11 = *((uint128 *)pointer_1 + 19);
    wide_12 = *((uint128 *)pointer_1 + 20);
    wide_13 = *((uint128 *)pointer_1 + 21);
    wide_14 = *((uint128 *)pointer_1 + 22);
    wide_15 = *((uint128 *)pointer_1 + 23);
    wide_16 = *((uint128 *)pointer_1 + 24);
    value_1 = *pointer_1;
    value_2 = pointer_1[1];
    value_3 = pointer_1[2];
    value_4 = pointer_1[3];
    value_5 = pointer_1[5];
    value_6 = pointer_1[6];
    value_7 = pointer_1[8];
    value_8 = pointer_1[9];
    value_9 = pointer_1[10];
    value_10 = pointer_1[11];
    value_11 = pointer_1[12];
    value_12 = pointer_1[13];
    value_13 = pointer_1[14];
    value_14 = pointer_1[15];
    value_15 = pointer_1[7];
    value_16 = value_1;
    result = value_17;
    AT(uint64, value_17, 8) = value_2;
    AT(uint64, result, 16) = value_3;
    AT(uint64, result, 24) = value_4;
    AT(uint64, result, 40) = value_5;
    AT(uint64, result, 48) = value_6;
    AT(uint64, result, 56) = value_15;
    AT(uint64, result, 64) = value_7;
    AT(uint64, result, 72) = value_8;
    AT(uint64, result, 80) = value_9;
    AT(uint64, result, 88) = value_10;
    AT(uint64, result, 96) = value_11;
    AT(uint64, result, 104) = value_12;
    AT(uint64, result, 112) = value_13;
    AT(uint64, result, 120) = value_14;
    *(uint64 *)result = value_16;
    AT(uint128, result, 144) = wide_1;
    AT(uint128, result, 160) = wide_2;
    AT(uint128, result, 176) = wide_3;
    AT(uint128, result, 192) = wide_4;
    AT(uint128, result, 208) = wide_5;
    AT(uint128, result, 224) = wide_6;
    AT(uint128, result, 240) = wide_7;
    AT(uint128, result, 256) = wide_8;
    AT(uint128, result, 272) = wide_9;
    AT(uint128, result, 288) = wide_10;
    AT(uint128, result, 304) = wide_11;
    AT(uint128, result, 320) = wide_12;
    AT(uint128, result, 336) = wide_13;
    AT(uint128, result, 352) = wide_14;
    AT(uint128, result, 368) = wide_15;
    AT(uint128, result, 384) = wide_16;
    return result;
}

// Small stub that forwards to the C++ frame handler.
int64 PC_CALL cpp_frame_handler_stub_a(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                       int64 arg_8) {
    return ((int64 (*)())standin_return_zero)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Second small stub that forwards to the C++ frame handler.
int64 PC_CALL cpp_frame_handler_stub_b(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                       int64 arg_8) {
    return ((int64 (*)())release_reference_count)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Returns one of three frame handler stubs by id.
void *get_frame_handler_standin(int arg_1) {
    switch (arg_1) {
    case 23:
        return cpp_frame_handler_stub_c;
    case 25:
        return cpp_frame_handler_stub_e;
    case 24:
        return cpp_frame_handler_stub_d;
    }
    return 0;
}

// Stub forwarding to the C++ frame handler.
int64 PC_CALL cpp_frame_handler_stub_c(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                       int64 arg_8) {
    return ((int64 (*)())build_script_program_types)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Stub forwarding to the C++ frame handler.
int64 PC_CALL cpp_frame_handler_stub_d(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                       int64 arg_8) {
    return ((int64 (*)())start_mod_task_if_output)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Stub forwarding to the C++ frame handler.
int64 PC_CALL cpp_frame_handler_stub_e(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                       int64 arg_8) {
    return ((int64 (*)())release_mod_task)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Calls the vectored handlers unless already inside one. Careful: this C does not know where the original gets
// rdi from; the ELF uses the exact code.
int64 run_exception_handlers_once(void) {
    int64 value_1, value_2, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (cpp_exceptions_byte_35e874)
        return 0;
    LOW8(result) = call_vectored_exception_handlers(value_1, value_2);
    return result;
}

// Calls the registered handlers until one handles the fault.
bool call_vectored_exception_handlers(int64 arg_1, int64 arg_2) {
    uint64 value_1, value_3;
    int64 value_2;
    bool value_4, result;
    uint32 (*value_5)(uint64, uint64 *, int64, uint64 *);
    uint64 buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    cpp_exceptions_byte_35e874 = 1;
    buffer_1[0] = arg_1;
    buffer_1[1] = arg_2;
    value_1 = (uint32)cpp_exceptions_int_35e878;
    if (cpp_exceptions_int_35e878 <= 0) {
        result = 0;
    } else {
        memcpy_import();
        value_3 = 1;
        value_4 = 0;
        do {
            value_5 = *(uint32(**)(uint64, uint64 *, int64, uint64 *))buffer_1[value_3 + 16];
            if (value_5)
                value_4 = value_5(value_3, buffer_1, value_2, buffer_1) == -1;
            result = value_4;
            if (value_3 >= value_1)
                break;
            ++value_3;
        } while (!result);
    }
    cpp_exceptions_byte_35e874 = 0;
    return result;
}

// Inserts a handler first or last in the list.
uint64 *add_vectored_exception_handler(int arg_1, int64 arg_2, int64 arg_3, uint64 *pointer_1) {
    int value_1, value_2;
    int64 value_3;

    *pointer_1 = arg_2;
    value_1 = 0;
    value_2 = cpp_exceptions_int_35e878;
    if (!arg_1)
        value_1 = cpp_exceptions_int_35e878;
    if (cpp_exceptions_int_35e878 > value_1) {
        value_3 = cpp_exceptions_int_35e878;
        do {
            cpp_exceptions_data_35e880[value_3] = cpp_exceptions_data_35e880[value_3 - 1];
            --value_3;
        } while (value_3 > value_1);
    }
    cpp_exceptions_data_35e880[value_1] = pointer_1;
    cpp_exceptions_int_35e878 = value_2 + 1;
    return pointer_1;
}

// Removes a handler from the list.
int64 remove_vectored_exception_handler(int64 arg_1) {
    int value_1, value_4;
    int64 result, value_2, value_3;
    uint64 *pointer_1;

    value_1 = cpp_exceptions_int_35e878;
    result = 0;
    LOW32(value_2) = 0;
    if (cpp_exceptions_int_35e878 > 0) {
        pointer_1 = &cpp_exceptions_data_35e880;
        value_2 = 0;
        while (*pointer_1 != arg_1) {
            ++value_2;
            ++pointer_1;
            if (cpp_exceptions_int_35e878 == value_2)
                return 0;
        }
    }
    if ((uint32)value_2 != cpp_exceptions_int_35e878) {
        value_3 = (uint32)value_2;
        **((uint64 **)&cpp_exceptions_data_35e880 + (uint32)value_2) = 0;
        value_4 = value_1 - 1;
        cpp_exceptions_int_35e878 = value_4;
        result = 1;
        if ((int)value_2 < value_4) {
            do {
                *((uint64 *)&cpp_exceptions_data_35e880 + value_3) = *((uint64 *)&cpp_exceptions_data_35e880 + value_3 + 1);
                ++value_3;
            } while (value_4 > (int)value_3);
        }
    }
    return result;
}

// Calls the terminate handler and stops for an unhandled C++ exception.
void __noreturn terminate(void) {
    void (*value_1)(void);

    value_1 = (void (*)(void))cpp_exceptions_long_3c4b48;
    cpp_exceptions_long_3c4b48 = 0;
    if (value_1)
        value_1();
    stop_game_for_mod_failure((int)aACExceptionTha);
}

// Installs the terminate handler and returns the old one.
int64 set_terminate(int64 arg_1) {
    int64 result;

    result = cpp_exceptions_long_3c4b48;
    cpp_exceptions_long_3c4b48 = arg_1;
    return result;
}

// Returns the terminate handler.
int64 _get_terminate(void) {
    return cpp_exceptions_long_3c4b48;
}

// Handles a call of a pure virtual function.
void __noreturn _purecall(void) {
    if (cpp_exceptions_long_3c4b50)
        ((long (*)())cpp_exceptions_long_3c4b50)();
    stop_game_for_mod_failure((int)aAPureVirtualFu);
}

// Installs the pure call handler.
int64 _set_purecall_handler(int64 arg_1) {
    int64 result;

    result = cpp_exceptions_long_3c4b50;
    cpp_exceptions_long_3c4b50 = arg_1;
    return result;
}

// Returns the pure call handler.
int64 _get_purecall_handler(void) {
    return cpp_exceptions_long_3c4b50;
}

// Turns a decorated C++ name into readable text in a work buffer. Careful: this C does not know where the
// original gets rdx from; the ELF uses the exact code.
uint64 undecorate_symbol_name(uint8 *malloc_2, int64 arg_1, uint64 arg_2, int arg_3) {
    uint64 value_1, strlen_2;
    char value_2, value_3, value_6;
    bool value_4;
    int value_5;
    char *malloc_3;
    char *text_1;
    char *demangle_type_2;
    uint8 *pointer_1;
    uint8 *pointer_2;
    char *text_2;
    char *buffer_1[3];
    uint64 buffer_2[7];

    // Never set in the original either: leftovers of the registers.
    pointer_1 = 0;
    value_1 = 0;
    if (malloc_2 && arg_1 && arg_2) {
        malloc_3 = (char *)malloc(49152);
        if (malloc_3) {
            value_2 = *malloc_2;
            text_1 = &malloc_2[*malloc_2 == 46];
            buffer_1[0] = text_1;
            buffer_1[1] = malloc_3;
            buffer_1[2] = malloc_3 + 49152;
            value_5 = arg_3;
            value_6 = 0;
            buffer_2[0] = 0;
            *(uint64 *)((char *)buffer_2 + 7) = 0;
            if ((arg_3 & 0x10000) != 0 || value_2 == 46) {
                demangle_type_2 = demangle_type(buffer_1, 1);
                if (!value_6) {
                    pointer_2 = pointer_1;
                    if (!*buffer_1[0]) {
                        value_3 = *pointer_1;
                        if (*pointer_2) {
                            value_4 = value_3 == 91;
                            text_2 = (char *)&data_15b0c2;
                            if (value_4)
                                text_2 = text_1583d9;
                            join_three_name_texts(buffer_1, demangle_type_2, text_2, pointer_2);
                        }
                    }
                }
            } else if (*text_1 == 63) {
                buffer_1[0] = text_1 + 1;
                demangle_symbol_name(buffer_1);
            }
            strlen_2 = strlen();
            value_1 = arg_2 - 1;
            if (strlen_2 < arg_2)
                value_1 = strlen_2;
            memcpy_import();
            AT(uint8, arg_1, value_1) = 0;
            free();
        } else {
            return 0;
        }
    }
    return value_1;
}

// Decodes one type of a decorated name, with a depth limit.
char *demangle_type(char **pointer_1, char arg_1) {
    int value_1, value_4;
    uint8 value_2;
    int16 qualifier_code, qualifier_code_2;
    int64 value_3, value_6, demangle_pointer_type_3, value_7;
    char value_5;
    char *demangle_pointer_type_2;
    char *text_1;
    char *demangle_type_2;
    char *text_2;
    char *text_3;
    char *demangle_type_3;
    char *text_4;
    char *text_5;
    char *demangle_name_fragment_2;
    void *demangle_qualified_name_2;
    char *demangle_name_fragment_3;
    char *demangle_name_fragment_4;
    char *text_6;
    char *demangle_name_fragment_5;
    void *pointer_modifiers;
    char *text_7;
    char *text_8;
    void *join_two_name_texts_2;

    // Never set in the original either: leftovers of the registers.
    value_7 = 0;
    value_1 = *((uint32 *)pointer_1 + 70);
    *((uint32 *)pointer_1 + 70) = value_1 + 1;
    if (value_1 < 200) {
        text_1 = *pointer_1;
        value_2 = **pointer_1;
        if (arg_1 && value_2 == 63) {
            *pointer_1 = text_1 + 1;
            goto LABEL_6;
        }
        value_4 = value_2;
        if (value_2) {
            text_4 = text_1 + 1;
            *pointer_1 = text_1 + 1;
            switch (value_4) {
            case '$':
                if (consume_expected_prefix(pointer_1, aQ)) {
                    text_5 = cpp_exceptions_text_15d0d8;
                LABEL_46:
                    text_6 = (char *)&data_15b0c2;
                LABEL_47:
                    demangle_pointer_type_3 = (int64)demangle_pointer_type((uint8 **)pointer_1, text_5, text_6);
                LABEL_48:
                    demangle_pointer_type_2 = (char *)demangle_pointer_type_3;
                    goto LABEL_72;
                }
                if (consume_expected_prefix(pointer_1, aR_1)) {
                    text_5 = cpp_exceptions_text_15d0d8;
                LABEL_36:
                    text_6 = aVolatile;
                    goto LABEL_47;
                }
                if (consume_expected_prefix(pointer_1, aT_0)) {
                    demangle_pointer_type_2 = aStdNullptrT;
                LABEL_72:
                    --*((uint32 *)pointer_1 + 70);
                    return demangle_pointer_type_2;
                }
                if (consume_expected_prefix(pointer_1, aBy)) {
                LABEL_57:
                    demangle_pointer_type_3 = demangle_array_type(pointer_1);
                    goto LABEL_48;
                }
                if (consume_expected_prefix(pointer_1, aB_1)) {
                    demangle_pointer_type_3 = (int64)demangle_type(pointer_1, 0);
                    goto LABEL_48;
                }
                if (consume_expected_prefix(pointer_1, aC_4)) {
                LABEL_6:
                    qualifier_code = read_qualifier_code(pointer_1);
                    demangle_type_2 = demangle_type(pointer_1, 0);
                    text_2 = aConstVolatile;
                    if ((qualifier_code & 0xFF00) == 0)
                        text_2 = aConst;
                    text_3 = aVolatile;
                    if ((qualifier_code & 0xFF00) == 0)
                        text_3 = (char *)&data_15b0c2;
                    if ((uint8)qualifier_code)
                        text_3 = text_2;
                    demangle_type_3 = demangle_type_2;
                    value_3 = (int64)text_3;
                LABEL_13:
                    demangle_pointer_type_2 = (char *)join_two_name_texts(pointer_1, demangle_type_3, value_3);
                    goto LABEL_72;
                }
                if (consume_expected_prefix(pointer_1, aA6)) {
                    demangle_pointer_type_3 = demangle_function_type(pointer_1);
                    goto LABEL_48;
                }
                if (consume_expected_prefix(pointer_1, aA8)) {
                    pointer_modifiers = read_pointer_modifiers((uint8 **)pointer_1);
                    qualifier_code_2 = read_qualifier_code(pointer_1);
                    text_7 = aConstVolatile;
                    if ((qualifier_code_2 & 0xFF00) == 0)
                        text_7 = aConst;
                    text_8 = aVolatile;
                    if ((qualifier_code_2 & 0xFF00) == 0)
                        text_8 = (char *)&data_15b0c2;
                    if ((uint8)qualifier_code_2)
                        text_8 = text_7;
                    join_two_name_texts_2 = join_two_name_texts(pointer_1, text_8, pointer_modifiers);
                    demangle_pointer_type_2 = (char *)demangle_function_type(pointer_1);
                    join_two_name_texts(pointer_1, value_7, join_two_name_texts_2);
                    goto LABEL_72;
                }
                break;
            case 'A':
                text_5 = cpp_exceptions_text_15d0d6;
                goto LABEL_46;
            case 'B':
                text_5 = cpp_exceptions_text_15d0d6;
                goto LABEL_36;
            case 'C':
                demangle_pointer_type_2 = aSignedChar;
                goto LABEL_72;
            case 'D':
                demangle_pointer_type_2 = aChar;
                goto LABEL_72;
            case 'E':
                demangle_pointer_type_2 = aUnsignedChar;
                goto LABEL_72;
            case 'F':
                demangle_pointer_type_2 = aShort;
                goto LABEL_72;
            case 'G':
                demangle_pointer_type_2 = aUnsignedShort;
                goto LABEL_72;
            case 'H':
                demangle_pointer_type_2 = aInt;
                goto LABEL_72;
            case 'I':
                demangle_pointer_type_2 = aUnsignedInt;
                goto LABEL_72;
            case 'J':
                demangle_pointer_type_2 = aLong;
                goto LABEL_72;
            case 'K':
                demangle_pointer_type_2 = aUnsignedLong;
                goto LABEL_72;
            case 'M':
                demangle_pointer_type_2 = aFloat;
                goto LABEL_72;
            case 'N':
                demangle_pointer_type_2 = aDouble;
                goto LABEL_72;
            case 'O':
                demangle_pointer_type_2 = aLongDouble;
                goto LABEL_72;
            case 'P':
                text_5 = cpp_exceptions_text_165066;
                goto LABEL_46;
            case 'Q':
                text_5 = cpp_exceptions_text_165066;
                text_6 = aConst;
                goto LABEL_47;
            case 'R':
                text_5 = cpp_exceptions_text_165066;
                goto LABEL_36;
            case 'S':
                text_5 = cpp_exceptions_text_165066;
                text_6 = aConstVolatile;
                goto LABEL_47;
            case 'T':
                demangle_name_fragment_5 = demangle_name_fragment(pointer_1);
                demangle_qualified_name_2 = demangle_qualified_name(pointer_1, demangle_name_fragment_5);
                demangle_type_3 = aUnion;
                goto LABEL_50;
            case 'U':
                demangle_name_fragment_2 = demangle_name_fragment(pointer_1);
                demangle_qualified_name_2 = demangle_qualified_name(pointer_1, demangle_name_fragment_2);
                demangle_type_3 = aStruct;
                goto LABEL_50;
            case 'V':
                demangle_name_fragment_4 = demangle_name_fragment(pointer_1);
                demangle_qualified_name_2 = demangle_qualified_name(pointer_1, demangle_name_fragment_4);
                demangle_type_3 = aClass;
                goto LABEL_50;
            case 'W':
                if ((*text_4 & 0xF8) != 0x30)
                    break;
                *pointer_1 = text_1 + 2;
                demangle_name_fragment_3 = demangle_name_fragment(pointer_1);
                demangle_qualified_name_2 = demangle_qualified_name(pointer_1, demangle_name_fragment_3);
                demangle_type_3 = aEnum;
            LABEL_50:
                value_3 = (int64)demangle_qualified_name_2;
                goto LABEL_13;
            case 'X':
                demangle_pointer_type_2 = aVoid;
                goto LABEL_72;
            case 'Y':
                goto LABEL_57;
            case '_':
                value_5 = *text_4;
                value_6 = 8;
                while (value_5 != cpp_exceptions_data_1f9280[value_6 - 8]) {
                    value_6 += 16;
                    if (value_6 == 280)
                        goto LABEL_71;
                }
                *pointer_1 = text_1 + 2;
                demangle_pointer_type_2 = *(char **)&cpp_exceptions_data_1f9280[value_6];
                goto LABEL_72;
            default:
                break;
            }
        }
    LABEL_71:
        *((uint8 *)pointer_1 + 28) = 1;
        demangle_pointer_type_2 = (char *)&data_15b0c2;
        goto LABEL_72;
    }
    *((uint8 *)pointer_1 + 28) = 1;
    return (char *)&data_15b0c2;
}

// Reads the const and volatile code letters.
int64 read_qualifier_code(char **pointer_1) {
    char value_1;
    bool value_2;
    int value_3;
    char *text_1;
    void *pointer_2;

    text_1 = *pointer_1;
    value_1 = **pointer_1;
    if ((uint8)(value_1 - 65) <= 3u) {
        *pointer_1 = text_1 + 1;
        value_2 = ((value_1 - 66) & 0xFD) == 0;
        LOW32(pointer_2) = 0;
        value_3 = 0;
        if ((uint8)(value_1 - 67) >= 2u)
            return value_3 | (uint32)pointer_2 | value_2;
    LABEL_6:
        value_3 = 256;
        return value_3 | (uint32)pointer_2 | value_2;
    }
    if ((uint8)(value_1 - 81) >= 4u) {
        *((uint8 *)pointer_1 + 28) = 1;
        LOW32(pointer_2) = 0;
        value_2 = 0;
        value_3 = 0;
        return value_3 | (uint32)pointer_2 | value_2;
    }
    *pointer_1 = text_1 + 1;
    value_2 = ((value_1 - 82) & 0xFD) == 0;
    value_3 = 0;
    pointer_2 = 0x10000LL;
    if ((uint8)(value_1 - 83) <= 1u)
        goto LABEL_6;
    return value_3 | (uint32)pointer_2 | value_2;
}

// Joins two pieces into the demangler buffer.
void *join_two_name_texts(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 strlen_2, value_2, strlen_3;
    uint64 value_1;
    void *pointer_1;
    uint8 *pointer_2;

    pointer_1 = *(void **)(arg_1 + 8);
    strlen_2 = strlen();
    value_1 = AT(uint64, arg_1, 16) - (uint64)pointer_1;
    if (value_1 <= strlen_2 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        value_2 = AT(uint64, arg_1, 8) + strlen_2;
        AT(uint64, arg_1, 8) = value_2;
        value_1 = AT(uint64, arg_1, 16) - value_2;
    }
    strlen_3 = strlen();
    if (value_1 <= strlen_3 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        pointer_2 = (uint8 *)(AT(uint64, arg_1, 8) + strlen_3);
        AT(uint64, arg_1, 8) = pointer_2;
        if (!AT(uint8, arg_1, 28)) {
            AT(uint64, arg_1, 8) = pointer_2 + 1;
            *pointer_2 = 0;
            return pointer_1;
        }
    }
    return &data_15b0c2;
}

// Decodes a pointer or reference type, including function pointers. Careful: this C does not know where the
// original gets rdx from; the ELF uses the exact code.
void *demangle_pointer_type(uint8 **pointer_1, int64 arg_1, int64 arg_2) {
    int value_1, value_2, qualifier_code_3, value_3;
    int16 qualifier_code, qualifier_code_4;
    int64 qualifier_code_2, add_space_after_type_2, join_three_name_texts_2, add_const_volatile_words_2, add_space_after_type_3,
        add_space_after_type_4, join_two_name_texts_5;
    uint8 value_4;
    char value_5;
    uint8 *pointer_2;
    char *demangle_name_fragment_2;
    void *demangle_qualified_name_2;
    void *join_two_name_texts_2;
    void *pointer_modifiers;
    char *text_1;
    char *text_2;
    uint8 *calling_convention;
    uint8 *pointer_3;
    char *demangle_type_2;
    void *join_two_name_texts_3;
    char *parameter_list;
    char *text_3;
    char *text_4;
    void *join_five_spaced_texts_2;
    char *demangle_name_fragment_3;
    void *demangle_qualified_name_3;
    char *demangle_type_3;
    uint8 *pointer_4;
    void *join_two_name_texts_4;
    void *pointer_modifiers_2;
    uint8 *join_three_name_texts_3;

    pointer_2 = *pointer_1;
    value_1 = **pointer_1;
    if (value_1 != 56 && value_1 != 54) {
        pointer_modifiers_2 = read_pointer_modifiers(pointer_1);
        qualifier_code_2 = read_qualifier_code((char **)pointer_1);
        qualifier_code_4 = qualifier_code_2;
        value_5 = BYTE2(qualifier_code_2);
        if (((uint32)qualifier_code_2 & 0xFFFFFF) >= (uint32)0x10000LL) {
            demangle_name_fragment_3 = demangle_name_fragment((char **)pointer_1);
            demangle_qualified_name_3 = demangle_qualified_name(pointer_1, demangle_name_fragment_3);
            join_two_name_texts_3 = join_two_name_texts(pointer_1, demangle_qualified_name_3, cpp_exceptions_text_1589c0);
        } else {
            join_two_name_texts_3 = &data_15b0c2;
        }
        join_two_name_texts_5 = (int64)join_two_name_texts_3;
        value_4 = **pointer_1;
        demangle_type_3 = demangle_type((char **)pointer_1, 0);
        add_const_volatile_words_2 = add_const_volatile_words(pointer_1, demangle_type_3, (char *)&qualifier_code_4);
        if (value_4 == 89 || *pointer_4 == 91 || demangle_type_3 && *pointer_4 == 40) {
            add_space_after_type_3 = add_space_after_type(pointer_1, add_const_volatile_words_2);
            join_five_spaced_texts_2 = join_five_spaced_texts(pointer_1, add_space_after_type_3, cpp_exceptions_text_160d1f,
                                                              join_two_name_texts_5, arg_1, pointer_modifiers_2);
            join_two_name_texts(pointer_1, text_15dc7c, pointer_4);
        } else {
            add_space_after_type_4 = add_space_after_type(pointer_1, add_const_volatile_words_2);
            return join_five_name_texts(pointer_1, add_space_after_type_4, join_two_name_texts_5, arg_1, pointer_modifiers_2, arg_2);
        }
        return join_five_spaced_texts_2;
    }
    *pointer_1 = pointer_2 + 1;
    if (*pointer_2 == 56) {
        demangle_name_fragment_2 = demangle_name_fragment((char **)pointer_1);
        demangle_qualified_name_2 = demangle_qualified_name(pointer_1, demangle_name_fragment_2);
        join_two_name_texts_2 = join_two_name_texts(pointer_1, demangle_qualified_name_2, cpp_exceptions_text_1589c0);
        pointer_modifiers = read_pointer_modifiers(pointer_1);
        qualifier_code = read_qualifier_code((char **)pointer_1);
        text_1 = aConstVolatile;
        if ((qualifier_code & 0xFF00) == 0)
            text_1 = aConst;
        text_2 = aVolatile;
        if ((qualifier_code & 0xFF00) == 0)
            text_2 = (char *)&data_15b0c2;
        if ((uint8)qualifier_code)
            text_2 = text_1;
        join_two_name_texts_4 = join_two_name_texts(pointer_1, text_2, pointer_modifiers);
    } else {
        join_two_name_texts_2 = &data_15b0c2;
        join_two_name_texts_4 = &data_15b0c2;
    }
    join_three_name_texts_3 = join_three_name_texts(pointer_1, join_two_name_texts_2, arg_1, arg_2);
    calling_convention = read_calling_convention((char **)pointer_1);
    pointer_3 = *pointer_1;
    value_2 = **pointer_1;
    if (value_2 == 63) {
        *pointer_1 = pointer_3 + 1;
        qualifier_code_3 = read_qualifier_code((char **)pointer_1);
        *((uint16 *)pointer_1 + 142) = qualifier_code_3;
        *((uint8 *)pointer_1 + 286) = BYTE2(qualifier_code_3);
        goto LABEL_18;
    }
    if (value_2 != 64) {
    LABEL_18:
        demangle_type_2 = demangle_type((char **)pointer_1, 1);
        goto LABEL_19;
    }
    *pointer_1 = pointer_3 + 1;
    demangle_type_2 = (char *)&data_15b0c2;
LABEL_19:
    parameter_list = read_parameter_list(pointer_1);
    if (consume_expected_prefix(pointer_1, aE_1)) {
        text_3 = aNoexcept;
    } else {
        if (**pointer_1 == 90)
            ++*pointer_1;
        else
            *((uint8 *)pointer_1 + 28) = 1;
        text_3 = (char *)&data_15b0c2;
    }
    add_space_after_type_2 = add_space_after_type(pointer_1, demangle_type_2);
    text_4 = (char *)&data_15b0c2;
    if (*calling_convention) {
        join_three_name_texts_2 = (int64)join_three_name_texts_3;
        value_3 = (uint8)*join_three_name_texts_3;
        if (*join_three_name_texts_3) {
            if (value_3 != 42) {
                text_4 = text_1583d9;
                if ((uint8)value_3 == 38)
                    text_4 = (char *)&data_15b0c2;
            }
        }
    } else {
        join_three_name_texts_2 = (int64)join_three_name_texts_3;
    }
    join_five_spaced_texts_2 = join_five_name_texts(pointer_1, add_space_after_type_2, cpp_exceptions_text_160d1f, calling_convention,
                                                    text_4, join_three_name_texts_2);
    join_five_spaced_texts(pointer_1, cpp_exceptions_text_161e2f, parameter_list, text_15dc7c, join_two_name_texts_4, text_3);
    return join_five_spaced_texts_2;
}

// Decodes array dimensions and the element type. Careful: this C does not know where the original gets rdx from;
// the ELF uses the exact code.
int64 demangle_array_type(int64 arg_1) {
    int64 encoded_number, value_2;
    uint64 encoded_number_2, value_1;
    int16 qualifier_code;
    void *join_four_name_texts_2;
    void *number_as_text;
    char *text_1;
    char *text_2;
    char *demangle_type_2;
    void *join_two_name_texts_2;
    char *text_3;

    encoded_number = read_encoded_number((char **)arg_1, 0);
    join_four_name_texts_2 = &data_15b0c2;
    text_3 = (char *)&data_15b0c2;
    if (encoded_number) {
        join_four_name_texts_2 = &data_15b0c2;
        if (!AT(uint8, arg_1, 28)) {
            encoded_number_2 = encoded_number;
            join_four_name_texts_2 = &data_15b0c2;
            value_1 = 1;
            do {
                number_as_text = read_number_as_text(arg_1);
                join_four_name_texts_2 = join_four_name_texts(arg_1, join_four_name_texts_2, text_15d2fa, number_as_text, text_162ac5);
                if (value_1 >= encoded_number_2)
                    break;
                ++value_1;
            } while (!AT(uint8, arg_1, 28));
        }
    }
    if (consume_expected_prefix((uint64 *)arg_1, aC_6)) {
        qualifier_code = read_qualifier_code((char **)arg_1);
        text_1 = aConstVolatile;
        if ((qualifier_code & 0xFF00) == 0)
            text_1 = aConst;
        text_2 = aVolatile;
        if ((qualifier_code & 0xFF00) == 0)
            text_2 = (char *)&data_15b0c2;
        if ((uint8)qualifier_code)
            text_2 = text_1;
        text_3 = text_2;
    }
    demangle_type_2 = demangle_type((char **)arg_1, 0);
    join_two_name_texts_2 = join_two_name_texts(arg_1, demangle_type_2, text_3);
    join_two_name_texts(arg_1, join_four_name_texts_2, value_2);
    return (int64)join_two_name_texts_2;
}

// Skips a given prefix of the decorated name if present.
bool consume_expected_prefix(uint64 *pointer_1, int64 arg_1) {
    int64 strlen_2, value_1;
    int strncmp_2;

    strlen_2 = strlen();
    value_1 = *pointer_1;
    strncmp_2 = strncmp();
    if (!strncmp_2)
        *pointer_1 = strlen_2 + value_1;
    return strncmp_2 == 0;
}

// Decodes a function type with calling convention and parameters. Careful: this C does not know where the
// original gets rdx from; the ELF uses the exact code.
int64 demangle_function_type(char **pointer_1) {
    int value_1;
    int64 add_space_after_type_2, calling_convention_2;
    void *calling_convention;
    char *text_1;
    char *demangle_type_2;
    void *pointer_2;
    char *parameter_list;
    char *text_2;
    void *join_two_name_texts_2;

    calling_convention = read_calling_convention(pointer_1);
    text_1 = *pointer_1;
    value_1 = (uint8) * *pointer_1;
    calling_convention_2 = (int64)calling_convention;
    if (value_1 == 63) {
        *pointer_1 = text_1 + 1;
        read_qualifier_code(pointer_1);
    } else if (value_1 == 64) {
        *pointer_1 = text_1 + 1;
        demangle_type_2 = (char *)&data_15b0c2;
        pointer_2 = &data_15b0c2;
        goto LABEL_6;
    }
    demangle_type_2 = demangle_type(pointer_1, 1);
LABEL_6:
    parameter_list = read_parameter_list((uint8 **)pointer_1);
    if (consume_expected_prefix(pointer_1, aE_1)) {
        text_2 = aNoexcept;
    } else {
        if (**pointer_1 == 90)
            ++*pointer_1;
        else
            *((uint8 *)pointer_1 + 28) = 1;
        text_2 = (char *)&data_15b0c2;
    }
    add_space_after_type_2 = add_space_after_type(pointer_1, demangle_type_2);
    join_two_name_texts_2 = join_two_name_texts(pointer_1, add_space_after_type_2, calling_convention_2);
    join_five_name_texts(pointer_1, cpp_exceptions_text_160d1f, parameter_list, text_15dc7c, text_2, pointer_2);
    return (int64)join_two_name_texts_2;
}

// Reads __ptr64, __restrict and __unaligned markers.
void *read_pointer_modifiers(uint8 **pointer_1) {
    int value_1, value_2;
    void *result;
    uint8 *pointer_2;

    result = &data_15b0c2;
LABEL_2:
    while (1) {
        value_1 = *((uint32 *)pointer_1 + 6);
        pointer_2 = *pointer_1;
        while (1) {
            while (1) {
                value_2 = *pointer_2;
                if (value_2 != 69)
                    break;
                *pointer_1 = ++pointer_2;
                if ((value_1 & 2) == 0) {
                    result = join_two_name_texts(pointer_1, result, aPtr64);
                    goto LABEL_2;
                }
            }
            if (value_2 != 73)
                break;
            *pointer_1 = ++pointer_2;
            if ((value_1 & 2) == 0) {
                result = join_two_name_texts(pointer_1, result, aRestrict);
                goto LABEL_2;
            }
        }
        if (value_2 != 70)
            return result;
        *pointer_1 = pointer_2 + 1;
        result = join_two_name_texts(pointer_1, aUnaligned, result);
    }
}

// Reads scope parts up to the end mark and joins them.
void *demangle_qualified_name(int64 arg_1, void *demangle_name_fragment_2) {
    int value_1;
    void *demangle_name_fragment_3;
    char *demangle_name_fragment_4;

    value_1 = AT(uint32, arg_1, 280);
    AT(uint32, arg_1, 280) = value_1 + 1;
    if (value_1 <= 199) {
        demangle_name_fragment_3 = demangle_name_fragment_2;
        if (!AT(uint8, arg_1, 28)) {
            while (**(uint8 **)arg_1) {
                if (**(uint8 **)arg_1 == 64) {
                    ++*(uint64 *)arg_1;
                    goto LABEL_4;
                }
                demangle_name_fragment_4 = demangle_name_fragment((char **)arg_1);
                demangle_name_fragment_3 =
                    join_three_name_texts(arg_1, demangle_name_fragment_4, cpp_exceptions_text_1589c0, demangle_name_fragment_3);
                if (AT(uint8, arg_1, 28))
                    goto LABEL_4;
            }
            AT(uint8, arg_1, 28) = 1;
            demangle_name_fragment_3 = &data_15b0c2;
        }
    LABEL_4:
        --AT(uint32, arg_1, 280);
    } else {
        AT(uint8, arg_1, 28) = 1;
        return &data_15b0c2;
    }
    return demangle_name_fragment_3;
}

// Reads one name part, back reference, namespace or template. Careful: this C does not know where the original
// gets xmm0_8 from; the ELF uses the exact code.
char *demangle_name_fragment(char **pointer_1) {
    double amount_1;
    int value_1;
    bool consume_expected_prefix_2;
    char *text_1;
    char *text_2;
    char *text_3;
    void *demangle_symbol_name_2;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    text_1 = *pointer_1;
    if ((uint8)(**pointer_1 - 48) <= 9u) {
        *pointer_1 = text_1 + 1;
        value_1 = *text_1;
        if (value_1 - 48 < *((uint32 *)pointer_1 + 68))
            return pointer_1[value_1 - 44];
    LABEL_10:
        *((uint8 *)pointer_1 + 28) = 1;
        return (char *)&data_15b0c2;
    }
    if (consume_expected_prefix(pointer_1, cpp_exceptions_text_1699f3))
        return (char *)demangle_template_name((uint64 *)pointer_1, 1, amount_1);
    consume_expected_prefix_2 = consume_expected_prefix(pointer_1, aA);
    text_3 = *pointer_1;
    if (consume_expected_prefix_2) {
        while (*text_3++) {
            if (*(text_3 - 1) == 64) {
                *pointer_1 = text_3;
                text_2 = aAnonymousNames;
                remember_name_for_reference(pointer_1, aAnonymousNames);
                return text_2;
            }
            *pointer_1 = text_3;
        }
        goto LABEL_10;
    }
    if (*text_3 != 63)
        return read_literal_name((int64 *)pointer_1, 1);
    if (text_3[1] == 63) {
        *pointer_1 = text_3 + 2;
        demangle_symbol_name_2 = demangle_symbol_name(pointer_1);
    } else {
        *pointer_1 = text_3 + 1;
        demangle_symbol_name_2 = read_number_as_text(pointer_1);
    }
    return (char *)join_three_name_texts(pointer_1, cpp_exceptions_text_15cf31, demangle_symbol_name_2, cpp_exceptions_text_15b9c2);
}

// Joins three pieces into the demangler buffer.
void *join_three_name_texts(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 strlen_2, value_2, strlen_3, value_3, strlen_4;
    uint64 value_1;
    void *pointer_1;
    uint8 *pointer_2;

    pointer_1 = *(void **)(arg_1 + 8);
    strlen_2 = strlen();
    value_1 = AT(uint64, arg_1, 16) - (uint64)pointer_1;
    if (value_1 <= strlen_2 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        value_2 = AT(uint64, arg_1, 8) + strlen_2;
        AT(uint64, arg_1, 8) = value_2;
        value_1 = AT(uint64, arg_1, 16) - value_2;
    }
    strlen_3 = strlen();
    if (value_1 <= strlen_3 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        value_3 = AT(uint64, arg_1, 8) + strlen_3;
        AT(uint64, arg_1, 8) = value_3;
        value_1 = AT(uint64, arg_1, 16) - value_3;
    }
    strlen_4 = strlen();
    if (value_1 <= strlen_4 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        pointer_2 = (uint8 *)(AT(uint64, arg_1, 8) + strlen_4);
        AT(uint64, arg_1, 8) = pointer_2;
        if (!AT(uint8, arg_1, 28)) {
            AT(uint64, arg_1, 8) = pointer_2 + 1;
            *pointer_2 = 0;
            return pointer_1;
        }
    }
    return &data_15b0c2;
}

// Decodes a template name with its arguments. Careful: this C does not know where the original gets rdx from;
// the ELF uses the exact code.
int64 demangle_template_name(uint64 *pointer_1, int arg_1, double amount_1) {
    bool value_1, consume_expected_prefix_2;
    int64 value_2, value_4, value_8, strlen_2, join_four_name_texts_3;
    int value_3, value_6, value_7, value_10;
    uint64 value_5, join_two_name_texts_3;
    char value_9;
    Vec128 vector_1;
    uint64 *pointer_2;
    char *operator_name;
    char *text_1;
    char *number_as_text;
    char *text_2;
    char *demangle_symbol_name_2;
    void *number_as_text_2;
    uint64 *pointer_3;
    char *text_3;
    char *demangle_name_fragment_2;
    uint8 *pointer_4;
    char *demangle_symbol_name_3;
    uint8 *join_two_name_texts_2;
    char *text_4;
    void *number_as_text_3;
    char *text_5;
    char *text_6;
    char *text_7;
    void *join_four_name_texts_2;
    uint8 buffer_1[80];
    char *demangle_symbol_name_4;
    char *operator_name_2;
    char *text_8;

    // Never set in the original either: leftovers of the registers.
    text_5 = 0;
    vector_1 = (Vec128)pointer_1[34];
    pointer_2 = pointer_1 + 4;
    copy_memory(buffer_1, pointer_1 + 4, sizeof(buffer_1));
    memcpy_import();
    pointer_1[34] = 0;
    if (*(uint8 *)*pointer_1 == 63) {
        ++*pointer_1;
        operator_name = read_operator_name((uint8 **)pointer_1, 0);
    } else {
        operator_name = read_literal_name((int64 *)pointer_1, 1);
    }
    operator_name_2 = operator_name;
    if (!*((uint8 *)pointer_1 + 28)) {
        text_1 = (char *)&data_15b0c2;
        while (1) {
            if (*(uint8 *)*pointer_1 == 64)
                goto LABEL_6;
            if (!*(uint8 *)*pointer_1)
                goto LABEL_59;
            if (!consume_expected_prefix(pointer_1, aS_6) && !consume_expected_prefix(pointer_1, aV_1) &&
                !consume_expected_prefix(pointer_1, aV) && !consume_expected_prefix(pointer_1, aZ)) {
                if (consume_expected_prefix(pointer_1, a0_0)) {
                    number_as_text = (char *)read_number_as_text(pointer_1);
                    goto LABEL_22;
                }
                if (consume_expected_prefix(pointer_1, pointer_1) || consume_expected_prefix(pointer_1, aE_3)) {
                    value_1 = *(uint8 *)(*pointer_1 - 2) == 49;
                    value_10 = arg_1;
                    text_2 = (char *)&data_15b0c2;
                    if (value_1)
                        text_2 = cpp_exceptions_text_15d0d6;
                    demangle_symbol_name_2 = demangle_symbol_name((char **)pointer_1);
                    value_2 = (int64)text_2;
                    arg_1 = value_10;
                    number_as_text = (char *)join_two_name_texts(pointer_1, value_2, demangle_symbol_name_2);
                    goto LABEL_22;
                }
                consume_expected_prefix_2 = consume_expected_prefix(pointer_1, a1_1);
                number_as_text = aNullptr;
                if (consume_expected_prefix_2)
                    goto LABEL_22;
                if (consume_expected_prefix(pointer_1, aD)) {
                    number_as_text_2 = read_number_as_text(pointer_1);
                    pointer_3 = pointer_1;
                    text_3 = aTemplateParame;
                    goto LABEL_32;
                }
                if (consume_expected_prefix(pointer_1, aQ)) {
                    number_as_text_2 = read_number_as_text(pointer_1);
                    pointer_3 = pointer_1;
                    text_3 = aNonTypeTemplat;
                LABEL_32:
                    number_as_text = (char *)join_three_name_texts(pointer_3, text_3, number_as_text_2, cpp_exceptions_text_15b9c2);
                LABEL_22:
                    if (*text_1)
                        number_as_text = (char *)join_three_name_texts(pointer_1, text_1, text_15d5d4, number_as_text);
                    text_1 = number_as_text;
                    goto LABEL_25;
                }
                if (!consume_expected_prefix(pointer_1, aM)) {
                    if (consume_expected_prefix(pointer_1, aY)) {
                        demangle_name_fragment_2 = demangle_name_fragment((char **)pointer_1);
                        number_as_text = (char *)demangle_qualified_name(pointer_1, demangle_name_fragment_2);
                    } else {
                        value_10 = arg_1;
                        if (*(uint8 *)*pointer_1 == 36 &&
                            (value_3 = *(char *)(*pointer_1 + 1), join_two_name_texts_3 = *pointer_1, value_4 = snprintf(),
                             value_5 = join_two_name_texts_3, (LOW32(text_8) = value_3) != 0) &&
                            value_4) {
                            pointer_4 = (uint8 *)(join_two_name_texts_3 + 2);
                            *pointer_1 = join_two_name_texts_3 + 2;
                            demangle_symbol_name_3 = (char *)&data_15b0c2;
                            if ((char)text_8 >= 72) {
                                demangle_symbol_name_3 = (char *)&data_15b0c2;
                                if (*pointer_4 == 63) {
                                    *pointer_1 = value_5 + 3;
                                    demangle_symbol_name_3 = demangle_symbol_name((char **)pointer_1);
                                }
                            }
                            demangle_symbol_name_4 = demangle_symbol_name_3;
                            join_two_name_texts_2 = join_two_name_texts(pointer_1, cpp_exceptions_text_16a4bb, demangle_symbol_name_3);
                            value_6 = (uint32)text_8 - 71;
                            if ((uint8)text_8 == 71)
                                value_6 = 3;
                            if ((uint8)text_8 == 70)
                                value_6 = 2;
                            if (value_6 > 0) {
                                value_7 = value_6 + 1;
                                do {
                                    if (*demangle_symbol_name_4 || (text_4 = (char *)&data_15b0c2, join_two_name_texts_2[1]))
                                        text_4 = text_15d5d4;
                                    text_8 = text_4;
                                    join_two_name_texts_3 = (uint64)join_two_name_texts_2;
                                    number_as_text_3 = read_number_as_text(pointer_1);
                                    join_two_name_texts_2 =
                                        join_three_name_texts(pointer_1, join_two_name_texts_3, text_8, number_as_text_3);
                                    --value_7;
                                } while (value_7 > 1);
                            }
                            number_as_text = (char *)join_two_name_texts(pointer_1, join_two_name_texts_2, text_157929);
                        } else {
                            number_as_text = read_template_type_argument((char **)pointer_1);
                            value_8 = (int64)text_5;
                            value_9 = *text_5;
                            if (value_9) {
                                value_1 = value_9 == 91;
                                text_6 = (char *)&data_15b0c2;
                                if (value_1)
                                    text_6 = text_1583d9;
                                number_as_text = (char *)join_three_name_texts(pointer_1, number_as_text, text_6, value_8);
                            }
                        }
                        arg_1 = value_10;
                    }
                    goto LABEL_22;
                }
                demangle_type((char **)pointer_1, 0);
            }
        LABEL_25:
            if (*((uint8 *)pointer_1 + 28))
                goto LABEL_6;
        }
    }
    text_1 = (char *)&data_15b0c2;
LABEL_6:
    if (*(uint8 *)*pointer_1 == 64) {
        ++*pointer_1;
    } else {
    LABEL_59:
        *((uint8 *)pointer_1 + 28) = 1;
        text_1 = (char *)&data_15b0c2;
    }
    copy_memory(pointer_2, buffer_1, 0x50u);
    memcpy_import();
    mm_storel_ps((double *)pointer_1 + 34, vector_1);
    strlen_2 = strlen();
    if (strlen_2) {
        text_7 = cpp_exceptions_text_15bbce;
        if (text_1[strlen_2 - 1] == 62)
            text_7 = cpp_exceptions_text_16a496;
    } else {
        text_7 = cpp_exceptions_text_15bbce;
    }
    join_four_name_texts_2 = join_four_name_texts(pointer_1, operator_name_2, cpp_exceptions_text_15ebb2, text_1, text_7);
    join_four_name_texts_3 = (int64)join_four_name_texts_2;
    if ((uint8)arg_1)
        remember_name_for_reference(pointer_1, join_four_name_texts_2);
    return join_four_name_texts_3;
}

// Stores a name in the back reference list once.
int64 remember_name_for_reference(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, result;

    value_1 = AT(int, arg_1, 272);
    if (value_1 <= 0) {
    LABEL_6:
        result = (uint32)(value_1 + 1);
        AT(uint32, arg_1, 272) = result;
        *(uint64 *)(arg_1 + 8 * value_1 + 32) = arg_2;
    } else {
        value_2 = 0;
        while (1) {
            result = strcmp();
            if (!(uint32)result)
                break;
            if ((uint32)value_1 == ++value_2) {
                if ((int)value_1 > 9)
                    return result;
                goto LABEL_6;
            }
        }
    }
    return result;
}

// Decodes a whole symbol, including special compiler names. Careful: this C does not know where the original
// gets rdx, xmm0_8 from; the ELF uses the exact code.
char *demangle_symbol_name(char **pointer_1) {
    double amount_1;
    int value_1, value_6;
    bool value_2, consume_expected_prefix_2;
    int64 value_3, join_two_name_texts_2, join_two_name_texts_3, i;
    char value_4, value_5, value_7;
    char *result;
    char *text_1;
    char *text_2;
    void *demangle_type_2;
    char *text_3;
    char *text_4;
    void *demangle_symbol_name_2;
    char *demangle_name_fragment_2;
    char *text_5;
    void *join_three_name_texts_2;
    uint8 *demangle_qualified_name_2;
    char *join_two_name_texts_4;
    uint8 *demangle_qualified_name_3;
    char *demangle_name_fragment_3;
    char *join_two_name_texts_5;
    uint8 *name_part;
    char *text_6;
    int64 buffer_1[5];
    int buffer_2[9];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    text_3 = 0;
    value_1 = *((uint32 *)pointer_1 + 70);
    *((uint32 *)pointer_1 + 70) = value_1 + 1;
    if (value_1 >= 200) {
        *((uint8 *)pointer_1 + 28) = 1;
        return (char *)&data_15b0c2;
    }
    buffer_2[0] = 0;
    if (consume_expected_prefix(pointer_1, aC_2)) {
        result = aString;
        if (**pointer_1) {
            text_1 = *pointer_1 + 1;
            do {
                *pointer_1 = text_1;
                value_2 = *text_1++ == 0;
            } while (!value_2);
        }
        goto LABEL_52;
    }
    consume_expected_prefix_2 = consume_expected_prefix(pointer_1, aR_0);
    if (consume_expected_prefix_2) {
        text_2 = *pointer_1;
        switch (**pointer_1) {
        case '0':
            *pointer_1 = text_2 + 1;
            demangle_type_2 = demangle_type(pointer_1, 1);
            value_3 = (int64)text_3;
            value_4 = *text_3;
            if (value_4) {
                value_2 = value_4 == 91;
                text_4 = (char *)&data_15b0c2;
                if (value_2)
                    text_4 = text_1583d9;
                demangle_type_2 = join_three_name_texts(pointer_1, demangle_type_2, text_4, value_3);
            }
            join_two_name_texts_2 = (int64)join_two_name_texts(pointer_1, demangle_type_2, aRttiTypeDescri);
            goto LABEL_39;
        case '1':
            *pointer_1 = text_2 + 1;
            for (i = 0; i != 4; ++i)
                buffer_1[i] = (int64)read_number_as_text(pointer_1);
            join_two_name_texts_2 =
                (int64)join_long_name_texts(pointer_1, aRttiBaseClassD, buffer_1[0], buffer_1[1], buffer_1[2], buffer_1[3]);
            goto LABEL_39;
        case '2':
            *pointer_1 = text_2 + 1;
            join_two_name_texts_4 = aRttiBaseClassA;
            break;
        case '3':
            *pointer_1 = text_2 + 1;
            join_two_name_texts_4 = aRttiClassHiera;
            break;
        case '4':
            *pointer_1 = text_2 + 1;
            join_two_name_texts_4 = aRttiCompleteOb;
            break;
        default:
            *((uint8 *)pointer_1 + 28) = 1;
            join_two_name_texts_4 = (char *)&data_15b0c2;
            break;
        }
    LABEL_40:
        if (**pointer_1 == 64) {
            ++*pointer_1;
            demangle_qualified_name_3 = (uint8 *)&data_15b0c2;
        } else {
            demangle_name_fragment_3 = demangle_name_fragment(pointer_1);
            demangle_qualified_name_3 = (uint8 *)demangle_qualified_name(pointer_1, demangle_name_fragment_3);
        }
        if (buffer_2[0] == 2) {
            name_part = find_last_name_part(demangle_qualified_name_3);
            join_two_name_texts_5 = (char *)join_two_name_texts(pointer_1, cpp_exceptions_text_168f39, name_part);
        } else {
            if (buffer_2[0] != 1)
                goto LABEL_48;
            join_two_name_texts_5 = (char *)find_last_name_part(demangle_qualified_name_3);
        }
        join_two_name_texts_4 = join_two_name_texts_5;
    LABEL_48:
        if (consume_expected_prefix_2 && !**pointer_1) {
            text_6 = cpp_exceptions_text_1589c0;
            if (!*demangle_qualified_name_3)
                text_6 = (char *)&data_15b0c2;
            result = (char *)join_three_name_texts(pointer_1, demangle_qualified_name_3, text_6, join_two_name_texts_4);
            goto LABEL_52;
        }
        value_6 = buffer_2[0];
        join_two_name_texts_3 = (int64)join_two_name_texts_4;
        demangle_qualified_name_2 = demangle_qualified_name_3;
        goto LABEL_51;
    }
    if (!consume_expected_prefix(pointer_1, aE_0) && !consume_expected_prefix(pointer_1, cpp_exceptions_text_1645cd)) {
        if (consume_expected_prefix(pointer_1, cpp_exceptions_text_1699f3)) {
            join_two_name_texts_2 = demangle_template_name((uint64 *)pointer_1, 0, amount_1);
        } else {
            value_7 = **pointer_1;
            if (value_7 == 63) {
                ++*pointer_1;
                join_two_name_texts_2 = (int64)read_operator_name((uint8 **)pointer_1, buffer_2);
            } else if ((uint8)(value_7 - 48) > 9u) {
                join_two_name_texts_2 = (int64)read_literal_name((int64 *)pointer_1, 1);
            } else {
                join_two_name_texts_2 = (int64)demangle_name_fragment(pointer_1);
            }
        }
    LABEL_39:
        join_two_name_texts_4 = (char *)join_two_name_texts_2;
        goto LABEL_40;
    }
    value_5 = *(*pointer_1 - 1);
    if (**pointer_1 == 63) {
        ++*pointer_1;
        demangle_symbol_name_2 = demangle_symbol_name(pointer_1);
    } else {
        demangle_name_fragment_2 = demangle_name_fragment(pointer_1);
        demangle_symbol_name_2 = demangle_qualified_name(pointer_1, demangle_name_fragment_2);
    }
    if (**pointer_1 == 64)
        *pointer_1 += ((*pointer_1)[1] == 64) + 1;
    text_5 = aDynamicAtexitD;
    if (value_5 == 69)
        text_5 = aDynamicInitial;
    join_three_name_texts_2 = join_three_name_texts(pointer_1, text_5, demangle_symbol_name_2, cpp_exceptions_text_1663f5);
    demangle_qualified_name_2 = (uint8 *)&data_15b0c2;
    join_two_name_texts_3 = (int64)join_three_name_texts_2;
    value_6 = 0;
LABEL_51:
    result = (char *)demangle_declaration(pointer_1, join_two_name_texts_3, demangle_qualified_name_2, value_6);
LABEL_52:
    --*((uint32 *)pointer_1 + 70);
    return result;
}

// Reads an encoded number and writes it in decimal.
void *read_number_as_text(int64 arg_1) {
    uint64 encoded_number;
    bool value_1, value_3;
    int64 strlen_2;
    uint8 *pointer_1;
    void *value_2;
    uint8 *pointer_2;
    uint8 buffer_1[9];

    encoded_number = read_encoded_number((char **)arg_1, &value_3);
    pointer_1 = buffer_1;
    buffer_1[1] = 0;
    do {
        *pointer_1-- = (encoded_number % 0xA) | 0x30;
        value_1 = encoded_number <= 9;
        encoded_number /= 0xAu;
    } while (!value_1);
    if (value_3)
        *pointer_1 = 45;
    value_2 = *(void **)(arg_1 + 8);
    strlen_2 = strlen();
    if (AT(uint64, arg_1, 16) - (uint64)value_2 <= (uint64)(strlen_2 + 1)) {
        AT(uint8, arg_1, 28) = 1;
        return &data_15b0c2;
    }
    memcpy_import();
    pointer_2 = (uint8 *)(AT(uint64, arg_1, 8) + strlen_2);
    AT(uint64, arg_1, 8) = pointer_2;
    if (AT(uint8, arg_1, 28))
        return &data_15b0c2;
    AT(uint64, arg_1, 8) = pointer_2 + 1;
    *pointer_2 = 0;
    return value_2;
}

// Reads a name ending with an at sign.
char *read_literal_name(int64 *pointer_1, char arg_1) {
    int64 value_1;
    uint64 i;
    char value_2;
    char *value_3;

    value_1 = *pointer_1;
    for (i = 1;; ++i) {
        value_2 = *(uint8 *)(value_1 + i - 1);
        if ((value_2 & 0xBF) == 0)
            break;
        *pointer_1 = value_1 + i;
    }
    if (value_2 != 64 || i == 1) {
        *((uint8 *)pointer_1 + 28) = 1;
        return (char *)&data_15b0c2;
    } else {
        *pointer_1 = value_1 + i;
        value_3 = (char *)pointer_1[1];
        if (pointer_1[2] - (int64)value_3 <= i) {
            *((uint8 *)pointer_1 + 28) = 1;
            value_3 = (char *)&data_15b0c2;
        } else {
            memcpy_import();
            value_3[i - 1] = 0;
            pointer_1[1] += i;
        }
        if (arg_1)
            remember_name_for_reference(pointer_1, value_3);
    }
    return value_3;
}

// Decodes an operator or constructor code into its name.
char *read_operator_name(uint8 **pointer_1, int *pointer_2) {
    int value_1, value_3, value_5, value_6;
    bool value_4, consume_expected_prefix_2;
    int64 i, value_7;
    uint8 *pointer_3;
    int64 (*value_2)(int64, uint64);
    uint8 *pointer_4;
    char *literal_name;

    pointer_3 = *pointer_1;
    value_1 = **pointer_1;
    if (pointer_2) {
        if ((uint32)(value_1 - 48) <= 0x12) {
            value_2 = 0x40003LL;
            if (_bittest((const int *)&value_2, value_1 - 48)) {
                value_3 = (value_1 == 49) ^ 3;
                value_4 = value_1 == 48;
                value_5 = 1;
                if (!value_4)
                    value_5 = value_3;
                *pointer_2 = value_5;
                ++*pointer_1;
                return (char *)&data_15b0c2;
            }
        }
    }
    for (i = 8; i != 536; i += 16) {
        if ((uint8)value_1 == cpp_exceptions_data_1f9390[i - 8]) {
            *pointer_1 = pointer_3 + 1;
            return *(char **)&cpp_exceptions_data_1f9390[i];
        }
    }
    consume_expected_prefix_2 = consume_expected_prefix(pointer_1, cpp_exceptions_text_16aff8);
    pointer_4 = *pointer_1;
    value_6 = **pointer_1;
    if (consume_expected_prefix_2) {
        switch (value_6) {
        case 'K':
            *pointer_1 = pointer_4 + 1;
            literal_name = read_literal_name((int64 *)pointer_1, 0);
            return (char *)join_two_name_texts(pointer_1, aOperator_0, literal_name);
        case 'M':
            *pointer_1 = pointer_4 + 1;
            return aOperator;
        case 'L':
            *pointer_1 = pointer_4 + 1;
            return aOperatorCoAwai;
        }
        goto LABEL_20;
    }
    if (value_6 != 95) {
    LABEL_20:
        *((uint8 *)pointer_1 + 28) = 1;
        return (char *)&data_15b0c2;
    }
    *pointer_1 = pointer_4 + 1;
    value_7 = 8;
    while (pointer_4[1] != cpp_exceptions_data_1f95a0[value_7 - 8]) {
        value_7 += 16;
        if (value_7 == 504)
            goto LABEL_20;
    }
    *pointer_1 = pointer_4 + 2;
    return *(char **)&cpp_exceptions_data_1f95a0[value_7];
}

// Joins four pieces into the demangler buffer.
void *join_four_name_texts(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    int64 strlen_2, value_2, strlen_3, value_3, strlen_4, value_4, strlen_5;
    uint64 value_1;
    void *pointer_1;
    uint8 *pointer_2;

    pointer_1 = *(void **)(arg_1 + 8);
    strlen_2 = strlen();
    value_1 = AT(uint64, arg_1, 16) - (uint64)pointer_1;
    if (value_1 <= strlen_2 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        value_2 = AT(uint64, arg_1, 8) + strlen_2;
        AT(uint64, arg_1, 8) = value_2;
        value_1 = AT(uint64, arg_1, 16) - value_2;
    }
    strlen_3 = strlen();
    if (value_1 <= strlen_3 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        value_3 = AT(uint64, arg_1, 8) + strlen_3;
        AT(uint64, arg_1, 8) = value_3;
        value_1 = AT(uint64, arg_1, 16) - value_3;
    }
    strlen_4 = strlen();
    if (value_1 <= strlen_4 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        value_4 = AT(uint64, arg_1, 8) + strlen_4;
        AT(uint64, arg_1, 8) = value_4;
        value_1 = AT(uint64, arg_1, 16) - value_4;
    }
    strlen_5 = strlen();
    if (value_1 <= strlen_5 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        pointer_2 = (uint8 *)(AT(uint64, arg_1, 8) + strlen_5);
        AT(uint64, arg_1, 8) = pointer_2;
        if (!AT(uint8, arg_1, 28)) {
            AT(uint64, arg_1, 8) = pointer_2 + 1;
            *pointer_2 = 0;
            return pointer_1;
        }
    }
    return &data_15b0c2;
}

// Reads a type argument or a back reference to one. Careful: this C does not know where the original gets rdx
// from; the ELF uses the exact code.
char *read_template_type_argument(char **pointer_1) {
    int64 value_1, value_2, value_3;
    char *text_1;
    char *result;

    text_1 = *pointer_1;
    if ((uint8)(**pointer_1 - 48) > 9u) {
        result = demangle_type(pointer_1, 0);
        if (*pointer_1 - text_1 >= 2) {
            value_2 = *((int *)pointer_1 + 69);
            if (value_2 <= 9) {
                *((uint32 *)pointer_1 + 69) = value_2 + 1;
                value_3 = 2 * value_2;
                pointer_1[value_3 + 14] = result;
            }
        }
    } else {
        *pointer_1 = text_1 + 1;
        value_1 = *text_1 - 48LL;
        if ((int)value_1 >= *((uint32 *)pointer_1 + 69)) {
            *((uint8 *)pointer_1 + 28) = 1;
            return (char *)&data_15b0c2;
        } else {
            return pointer_1[2 * value_1 + 14];
        }
    }
    return result;
}

// Decodes access, storage and signature of a symbol. Careful: this C does not know where the original gets rdx
// from; the ELF uses the exact code.
void *demangle_declaration(char **pointer_1, int64 arg_1, uint8 *pointer_2, int arg_2) {
    int value_1, value_2, value_4, value_7, value_11, value_13, value_14;
    uint8 value_3, value_5;
    int64 value_6, qualifier_code, add_const_volatile_words_2, add_space_after_type_2, add_space_after_type_4, value_15,
        join_three_name_texts_6, value_16, value_17, value_18, value_19;
    int16 qualifier_code_2, qualifier_code_3;
    uint32 value_8;
    char value_9, value_10, value_12;
    void *join_three_name_texts_2;
    char *text_1;
    char *text_2;
    char *demangle_type_2;
    char *demangle_name_fragment_2;
    char *text_3;
    char *text_4;
    uint8 *join_five_name_texts_2;
    char *text_5;
    void *join_three_name_texts_3;
    void *join_two_name_texts_2;
    char *text_6;
    char *demangle_name_fragment_3;
    void *demangle_qualified_name_2;
    char *text_7;
    char *text_8;
    void *pointer_3;
    void *number_as_text;
    char *text_9;
    char *calling_convention_name;
    void *add_space_after_type_3;
    void *join_three_name_texts_4;
    void *join_two_name_texts_3;
    void *number_as_text_2;
    void *join_long_name_texts_2;
    void *pointer_modifiers;
    char *text_10;
    char *text_11;
    char *text_12;
    void *pointer_4;
    void *demangle_type_3;
    uint8 *pointer_5;
    char *text_13;
    char *text_14;
    void *join_three_name_texts_5;
    void *pointer_6;
    char *text_15;
    void *join_five_spaced_texts_2;
    uint8 *calling_convention;
    char *parameter_list;
    void *pointer_7;
    char *text_16;
    void *join_three_name_texts_7;
    void *join_three_name_texts_8;
    void *join_long_name_texts_3;

    join_three_name_texts_2 = (void *)arg_1;
    if (*pointer_2)
        join_three_name_texts_2 = join_three_name_texts(pointer_1, pointer_2, cpp_exceptions_text_1589c0, arg_1);
    text_1 = *pointer_1;
    value_1 = (uint8) * *pointer_1;
    if (**pointer_1) {
        value_2 = *((uint32 *)pointer_1 + 6);
        if ((value_2 & 0x1000) == 0) {
            value_3 = value_1;
            goto LABEL_15;
        }
        value_4 = *((uint32 *)pointer_1 + 70);
        if (value_4 != 1) {
            value_3 = value_1;
            goto LABEL_13;
        }
        text_2 = text_1 + 1;
        do
            *pointer_1 = text_2;
        while (*text_2++ != 0);
        text_1 = text_2 - 1;
    } else {
        value_4 = *((uint32 *)pointer_1 + 70);
    }
    value_3 = 0;
LABEL_13:
    value_2 = *((uint32 *)pointer_1 + 6);
    if ((value_2 & 0x1000) == 0 || value_4 < 2)
        return join_three_name_texts_2;
LABEL_15:
    value_5 = value_1 - 48;
    if ((uint8)(value_1 - 48) <= 5u) {
        *pointer_1 = text_1 + 1;
        demangle_type_2 = demangle_type(pointer_1, 1);
        read_pointer_modifiers((uint8 **)pointer_1);
        qualifier_code = read_qualifier_code(pointer_1);
        LOW16(value_16) = qualifier_code;
        BYTE2(value_16) = BYTE2(qualifier_code);
        if (((uint32)qualifier_code & 0xFFFFFF) >= (uint32)0x10000LL) {
            demangle_name_fragment_2 = demangle_name_fragment(pointer_1);
            demangle_qualified_name(pointer_1, demangle_name_fragment_2);
        }
        if (*((char *)pointer_1 + 24) < 0)
            text_3 = (char *)&data_15b0c2;
        else
            text_3 = (char *)cpp_exceptions_data_1bc774 + cpp_exceptions_data_1bc774[value_5];
        add_const_volatile_words_2 = add_const_volatile_words(pointer_1, demangle_type_2, (char *)&value_16);
        add_space_after_type_2 = add_space_after_type(pointer_1, add_const_volatile_words_2);
        return join_four_name_texts(pointer_1, text_3, add_space_after_type_2, join_three_name_texts_2, value_6);
    }
    if ((value_1 & 0xFE) == 0x36) {
        join_three_name_texts_8 = join_three_name_texts_2;
        *pointer_1 = text_1 + 1;
        qualifier_code_2 = read_qualifier_code(pointer_1);
        text_4 = aConstVolatile;
        if ((qualifier_code_2 & 0xFF00) == 0)
            text_4 = aConst;
        join_five_name_texts_2 = &data_15b0c2;
        text_5 = aVolatile;
        if ((qualifier_code_2 & 0xFF00) == 0)
            text_5 = (char *)&data_15b0c2;
        if ((uint8)qualifier_code_2)
            text_5 = text_4;
        if (!*((uint8 *)pointer_1 + 28)) {
            join_five_name_texts_2 = &data_15b0c2;
            do {
                if ((**pointer_1 & 0xBF) == 0)
                    break;
                text_6 = (char *)&data_15b0c2;
                if (*join_five_name_texts_2)
                    text_6 = aS_2;
                demangle_name_fragment_3 = demangle_name_fragment(pointer_1);
                demangle_qualified_name_2 = demangle_qualified_name(pointer_1, demangle_name_fragment_3);
                join_five_name_texts_2 = join_five_name_texts(pointer_1, join_five_name_texts_2, text_6, cpp_exceptions_text_15cf31,
                                                              demangle_qualified_name_2, cpp_exceptions_text_15b9c2);
            } while (!*((uint8 *)pointer_1 + 28));
        }
        if (**pointer_1 == 64)
            ++*pointer_1;
        join_three_name_texts_3 = &data_15b0c2;
        join_two_name_texts_2 = &data_15b0c2;
        if (*text_5)
            join_two_name_texts_2 = join_two_name_texts(pointer_1, (int64)(text_5 + 1), text_1583d9);
        if (*join_five_name_texts_2)
            join_three_name_texts_3 = join_three_name_texts(pointer_1, aFor, join_five_name_texts_2, text_157929);
        return join_three_name_texts(pointer_1, join_two_name_texts_2, join_three_name_texts_8, join_three_name_texts_3);
    }
    if (value_1 == 57) {
        *pointer_1 = text_1 + 1;
        return join_two_name_texts(pointer_1, aExternC, join_three_name_texts_2);
    }
    if (value_1 == 56) {
        *pointer_1 = text_1 + 1;
        return join_three_name_texts_2;
    }
    if (!value_3)
        goto LABEL_112;
    text_7 = text_1 + 1;
    *pointer_1 = text_1 + 1;
    if ((uint8)(value_3 - 65) > 0x17u) {
        if (value_3 == 36) {
            value_9 = *text_7;
            value_10 = *text_7;
            if (*text_7 == 82) {
                text_7 = text_1 + 2;
                *pointer_1 = text_1 + 2;
                value_10 = text_1[2];
            }
            if (value_10) {
                *pointer_1 = text_7 + 1;
                value_11 = *text_7;
                if (value_11 == 66) {
                    number_as_text = read_number_as_text(pointer_1);
                    text_9 = *pointer_1;
                    value_12 = **pointer_1;
                    if (value_12 == 65) {
                        *pointer_1 = text_9 + 1;
                        value_12 = *++text_9;
                    }
                    if (get_calling_convention_name(value_12)) {
                        *pointer_1 = text_9 + 1;
                        calling_convention_name = get_calling_convention_name(*text_9);
                        add_space_after_type_3 = (void *)add_space_after_type(pointer_1, calling_convention_name);
                    } else {
                        add_space_after_type_3 = &data_15b0c2;
                    }
                    return join_five_spaced_texts(pointer_1, aThunk, add_space_after_type_3, join_three_name_texts_2,
                                                  cpp_exceptions_text_16a4bb, number_as_text);
                }
                if ((uint32)(value_11 - 54) > 0xFFFFFFF9) {
                    join_three_name_texts_8 = join_three_name_texts_2;
                    LOW8(join_long_name_texts_3) = value_9;
                    value_15 = 0;
                    do
                        *(&value_16 + value_15++) = (int64)read_number_as_text(pointer_1);
                    while (2LL * (value_9 == 82) + 2 != value_15);
                    join_three_name_texts_7 = join_three_name_texts(
                        pointer_1, aThunk, (int64)cpp_exceptions_pointer_1f9790[(uint32)(value_11 - 48) >> 1], aVirtual);
                    if ((uint8)join_long_name_texts_3 == 82)
                        join_long_name_texts_2 = join_long_name_texts(pointer_1, aVtordispex, value_16, value_17, value_18, value_19);
                    else
                        join_long_name_texts_2 =
                            join_five_name_texts(pointer_1, aVtordisp, value_16, text_15d5d4, value_17, cpp_exceptions_text_169a00);
                    goto LABEL_69;
                }
            }
        } else if ((uint8)(value_3 - 91) > 0xFDu) {
            join_three_name_texts_8 = join_three_name_texts_2;
            join_three_name_texts_4 = &data_15b0c2;
            join_long_name_texts_3 = &data_15b0c2;
            join_three_name_texts_7 = &data_15b0c2;
            goto LABEL_87;
        }
    LABEL_112:
        *((uint8 *)pointer_1 + 28) = 1;
        return &data_15b0c2;
    }
    value_7 = value_3 - 65;
    text_8 = (char *)&data_15b0c2;
    pointer_3 = &data_15b0c2;
    if ((value_2 & 0x80u) == 0)
        pointer_3 = *(char **)((char *)cpp_exceptions_pointer_1f9790 + (value_7 & 0xFFFFFFF8));
    value_8 = value_7 & 7;
    if ((value_2 & 0x200) == 0) {
        if ((value_7 & 6) == 2) {
            text_8 = aStatic;
        } else {
            text_8 = (char *)&data_15b0c2;
            if (value_8 >= 4)
                text_8 = aVirtual;
        }
    }
    join_three_name_texts_8 = join_three_name_texts_2;
    join_two_name_texts_3 = join_two_name_texts(pointer_1, pointer_3, text_8);
    if (value_8 >= 6) {
        join_three_name_texts_7 = join_two_name_texts(pointer_1, aThunk, join_two_name_texts_3);
        number_as_text_2 = read_number_as_text(pointer_1);
        join_long_name_texts_2 = join_three_name_texts(pointer_1, aAdjustor, number_as_text_2, cpp_exceptions_text_169a00);
    LABEL_69:
        join_long_name_texts_3 = join_long_name_texts_2;
        goto LABEL_71;
    }
    join_three_name_texts_7 = join_two_name_texts_3;
    join_three_name_texts_4 = &data_15b0c2;
    join_long_name_texts_3 = &data_15b0c2;
    if (value_8 - 4 <= 0xFFFFFFFD) {
    LABEL_71:
        pointer_modifiers = read_pointer_modifiers((uint8 **)pointer_1);
        value_13 = (uint8) * *pointer_1;
        if (value_13 == 71) {
            text_10 = cpp_exceptions_text_163180;
        } else {
            text_10 = (char *)&data_15b0c2;
            if (value_13 != 72) {
            LABEL_76:
                qualifier_code_3 = read_qualifier_code(pointer_1);
                text_11 = aConstVolatile;
                if ((qualifier_code_3 & 0xFF00) == 0)
                    text_11 = aConst;
                text_12 = aVolatile;
                if ((qualifier_code_3 & 0xFF00) == 0)
                    text_12 = (char *)&data_15b0c2;
                if ((uint8)qualifier_code_3)
                    text_12 = text_11;
                pointer_4 = text_12 + 1;
                if (!*text_12)
                    pointer_4 = &data_15b0c2;
                if (((uint8)pointer_1[3] & 0x60) != 0)
                    pointer_modifiers = &data_15b0c2;
                join_three_name_texts_4 = join_three_name_texts(pointer_1, pointer_4, pointer_modifiers, text_10);
                goto LABEL_87;
            }
            text_10 = cpp_exceptions_text_160d1b;
        }
        ++*pointer_1;
        goto LABEL_76;
    }
LABEL_87:
    join_three_name_texts_6 = (int64)join_three_name_texts_4;
    calling_convention = read_calling_convention(pointer_1);
    if (**pointer_1 == 64) {
        ++*pointer_1;
        demangle_type_3 = &data_15b0c2;
        pointer_5 = &data_15b0c2;
    } else {
        demangle_type_3 = demangle_type(pointer_1, 1);
    }
    parameter_list = read_parameter_list((uint8 **)pointer_1);
    if (consume_expected_prefix(pointer_1, aE_1)) {
        text_13 = aNoexcept;
    } else {
        if (**pointer_1 == 90)
            ++*pointer_1;
        else
            *((uint8 *)pointer_1 + 28) = 1;
        text_13 = (char *)&data_15b0c2;
    }
    text_16 = text_13;
    if (arg_2 == 3) {
        if (*pointer_5) {
            text_14 = (char *)&data_15b0c2;
            if (*pointer_5 == 91)
                text_14 = text_1583d9;
            demangle_type_3 = join_three_name_texts(pointer_1, demangle_type_3, text_14, pointer_5);
        }
        join_three_name_texts_5 = join_three_name_texts(pointer_1, join_three_name_texts_8, aOperator_1, demangle_type_3);
        demangle_type_3 = &data_15b0c2;
        pointer_7 = &data_15b0c2;
    } else {
        pointer_7 = pointer_5;
        join_three_name_texts_5 = join_three_name_texts_8;
    }
    value_14 = *((uint32 *)pointer_1 + 6);
    pointer_6 = &data_15b0c2;
    if ((value_14 & 4) != 0)
        demangle_type_3 = &data_15b0c2;
    add_space_after_type_4 = add_space_after_type(pointer_1, demangle_type_3);
    text_15 = text_1583d9;
    if (!*calling_convention)
        text_15 = (char *)&data_15b0c2;
    join_five_spaced_texts_2 = join_five_spaced_texts(pointer_1, join_three_name_texts_7, add_space_after_type_4, calling_convention,
                                                      text_15, join_three_name_texts_5);
    join_three_name_texts_2 = join_five_spaced_texts_2;
    if ((*((uint8 *)pointer_1 + 25) & 0x20) != 0)
        return join_three_name_texts_2;
    if ((value_14 & 4) == 0)
        pointer_6 = pointer_7;
    return join_declaration_parts(pointer_1, join_five_spaced_texts_2, parameter_list, join_three_name_texts_6, text_16, pointer_6);
}

// Finds the start of the last scope part outside angle brackets.
uint8 *find_last_name_part(uint8 *demangle_qualified_name_2) {
    int value_1;
    uint32 value_2;
    uint8 *result;
    uint8 *i;

    result = demangle_qualified_name_2;
    value_1 = 0;
    for (i = demangle_qualified_name_2;; ++i) {
        value_2 = *i;
        if (value_2 > 0x3B) {
            if (value_2 == 60) {
                ++value_1;
            } else if (value_2 == 62) {
                --value_1;
            }
            continue;
        }
        if (value_2 != 58)
            break;
        if (i[1] == 58 && !value_1) {
            value_1 = 0;
            result = i + 2;
            ++i;
        }
    LABEL_12:;
    }
    if (*i)
        goto LABEL_12;
    return result;
}

// Joins several pieces into the demangler buffer.
uint8 *join_long_name_texts(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 strlen_2, strlen_3, value_2, value_3, strlen_4, value_4, strlen_5, value_5, value_6, strlen_6, value_7, strlen_7, value_8;
    uint64 value_1;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;

    pointer_1 = *(uint8 **)(arg_1 + 8);
    strlen_2 = strlen();
    value_1 = AT(uint64, arg_1, 16) - (uint64)pointer_1;
    value_8 = arg_1;
    if (value_1 <= strlen_2 + 1) {
        AT(uint8, arg_1, 28) = 1;
        pointer_2 = pointer_1;
    } else {
        memcpy_import();
        pointer_2 = (uint8 *)(AT(uint64, arg_1, 8) + strlen_2);
        AT(uint64, arg_1, 8) = pointer_2;
        value_1 = AT(uint64, arg_1, 16) - (uint64)pointer_2;
    }
    strlen_3 = strlen();
    if (value_1 <= strlen_3 + 1) {
        value_2 = arg_1;
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        value_2 = arg_1;
        pointer_3 = (uint8 *)(AT(uint64, arg_1, 8) + strlen_3);
        AT(uint64, arg_1, 8) = pointer_3;
        value_1 = AT(uint64, arg_1, 16) - (uint64)pointer_3;
        pointer_2 = pointer_3;
    }
    if (value_1 <= 2) {
        AT(uint8, value_2, 28) = 1;
    } else {
        *pointer_2 = 44;
        value_3 = AT(uint64, value_2, 16);
        pointer_2 = (uint8 *)(AT(uint64, value_2, 8) + 1LL);
        AT(uint64, value_2, 8) = pointer_2;
        value_1 = value_3 - (uint64)pointer_2;
    }
    strlen_4 = strlen();
    if (value_1 <= strlen_4 + 1) {
        AT(uint8, value_2, 28) = 1;
    } else {
        memcpy_import();
        pointer_4 = (uint8 *)(AT(uint64, value_2, 8) + strlen_4);
        AT(uint64, value_2, 8) = pointer_4;
        value_1 = AT(uint64, value_2, 16) - (uint64)pointer_4;
        pointer_2 = pointer_4;
    }
    if (value_1 <= 2) {
        AT(uint8, value_2, 28) = 1;
    } else {
        *pointer_2 = 44;
        value_4 = AT(uint64, value_2, 16);
        pointer_2 = (uint8 *)(AT(uint64, value_2, 8) + 1LL);
        AT(uint64, value_2, 8) = pointer_2;
        value_1 = value_4 - (uint64)pointer_2;
    }
    strlen_5 = strlen();
    if (value_1 <= strlen_5 + 1) {
        AT(uint8, value_2, 28) = 1;
    } else {
        memcpy_import();
        pointer_5 = (uint8 *)(AT(uint64, value_2, 8) + strlen_5);
        AT(uint64, value_2, 8) = pointer_5;
        value_1 = AT(uint64, value_2, 16) - (uint64)pointer_5;
        pointer_2 = pointer_5;
    }
    if (value_1 <= 2) {
        AT(uint8, value_2, 28) = 1;
    } else {
        *pointer_2 = 44;
        value_5 = AT(uint64, value_2, 16);
        value_6 = AT(uint64, value_2, 8) + 1LL;
        AT(uint64, value_2, 8) = value_6;
        value_1 = value_5 - value_6;
    }
    strlen_6 = strlen();
    if (value_1 <= strlen_6 + 1) {
        AT(uint8, value_2, 28) = 1;
    } else {
        memcpy_import();
        value_7 = AT(uint64, value_2, 8) + strlen_6;
        AT(uint64, value_2, 8) = value_7;
        value_1 = AT(uint64, value_2, 16) - value_7;
    }
    strlen_7 = strlen();
    if (value_1 <= strlen_7 + 1) {
        AT(uint8, value_8, 28) = 1;
    } else {
        memcpy_import();
        pointer_6 = (uint8 *)(AT(uint64, value_8, 8) + strlen_7);
        AT(uint64, value_8, 8) = pointer_6;
        if (!AT(uint8, value_8, 28)) {
            AT(uint64, value_8, 8) = pointer_6 + 1;
            *pointer_6 = 0;
            return pointer_1;
        }
    }
    return &data_15b0c2;
}

// Appends a space after a type unless it ends in a symbol.
int64 add_space_after_type(int64 arg_1, int64 arg_2) {
    int64 strlen_2, value_2;
    uint64 value_1;

    strlen_2 = strlen();
    if (strlen_2 &&
        ((value_1 = *(uint8 *)(arg_2 + strlen_2 - 1), value_1 > 0x3C) || (value_2 = 0x1000010100000000LL, !_bittest64(&value_2, value_1))))
        return (int64)join_two_name_texts(arg_1, arg_2, text_1583d9);
    else
        return arg_2;
}

// Appends const or volatile words to a type.
int64 add_const_volatile_words(int64 arg_1, int64 demangle_type_2, char *text_1) {
    uint64 strlen_2;
    char value_1, value_2;
    bool value_3;
    char *text_2;
    char *text_3;

    strlen_2 = strlen();
    value_1 = *text_1;
    value_2 = text_1[1];
    if (*text_1 && !value_2 && strlen_2 >= 7) {
        if (!(uint32)strcmp())
            return demangle_type_2;
        value_2 = 0;
    }
    value_3 = value_2 == 0;
    text_2 = aConstVolatile;
    if (value_3)
        text_2 = aConst;
    text_3 = aVolatile;
    if (value_3)
        text_3 = (char *)&data_15b0c2;
    if (value_1)
        text_3 = text_2;
    return (int64)join_two_name_texts(arg_1, demangle_type_2, text_3);
}

// Joins five pieces into the demangler buffer.
void *join_five_name_texts(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 strlen_2, strlen_3, value_2, strlen_4, value_3, strlen_5, value_4, strlen_6, value_5, strlen_7;
    uint64 value_1;
    void *pointer_1;
    void *pointer_2;
    uint8 *pointer_3;

    pointer_1 = *(void **)(arg_1 + 8);
    strlen_2 = strlen();
    pointer_2 = pointer_1;
    value_1 = AT(uint64, arg_1, 16) - (uint64)pointer_1;
    if (value_1 <= strlen_2 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        strlen_3 = strlen_2;
        memcpy_import();
        value_2 = AT(uint64, arg_1, 8) + strlen_3;
        AT(uint64, arg_1, 8) = value_2;
        value_1 = AT(uint64, arg_1, 16) - value_2;
    }
    strlen_4 = strlen();
    if (value_1 <= strlen_4 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        value_3 = AT(uint64, arg_1, 8) + strlen_4;
        AT(uint64, arg_1, 8) = value_3;
        value_1 = AT(uint64, arg_1, 16) - value_3;
    }
    strlen_5 = strlen();
    if (value_1 <= strlen_5 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        value_4 = AT(uint64, arg_1, 8) + strlen_5;
        AT(uint64, arg_1, 8) = value_4;
        value_1 = AT(uint64, arg_1, 16) - value_4;
    }
    strlen_6 = strlen();
    if (value_1 <= strlen_6 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        value_5 = AT(uint64, arg_1, 8) + strlen_6;
        AT(uint64, arg_1, 8) = value_5;
        value_1 = AT(uint64, arg_1, 16) - value_5;
    }
    strlen_7 = strlen();
    if (value_1 <= strlen_7 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        pointer_3 = (uint8 *)(AT(uint64, arg_1, 8) + strlen_7);
        AT(uint64, arg_1, 8) = pointer_3;
        if (!AT(uint8, arg_1, 28)) {
            AT(uint64, arg_1, 8) = pointer_3 + 1;
            *pointer_3 = 0;
            return pointer_2;
        }
    }
    return &data_15b0c2;
}

// Probably: second joiner for five pieces.
void *join_five_spaced_texts(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 strlen_2, strlen_3, value_2, strlen_4, value_3, strlen_5, value_4, strlen_6, value_5, strlen_7, value_6, strlen_8;
    uint64 value_1;
    void *pointer_1;
    void *pointer_2;
    uint8 *pointer_3;

    pointer_1 = *(void **)(arg_1 + 8);
    strlen_2 = strlen();
    pointer_2 = pointer_1;
    value_1 = AT(uint64, arg_1, 16) - (uint64)pointer_1;
    if (value_1 <= strlen_2 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        strlen_3 = strlen_2;
        memcpy_import();
        value_2 = AT(uint64, arg_1, 8) + strlen_3;
        AT(uint64, arg_1, 8) = value_2;
        value_1 = AT(uint64, arg_1, 16) - value_2;
    }
    strlen_4 = strlen();
    if (value_1 <= strlen_4 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        value_3 = AT(uint64, arg_1, 8) + strlen_4;
        AT(uint64, arg_1, 8) = value_3;
        value_1 = AT(uint64, arg_1, 16) - value_3;
    }
    strlen_5 = strlen();
    if (value_1 <= strlen_5 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        value_4 = AT(uint64, arg_1, 8) + strlen_5;
        AT(uint64, arg_1, 8) = value_4;
        value_1 = AT(uint64, arg_1, 16) - value_4;
    }
    strlen_6 = strlen();
    if (value_1 <= strlen_6 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        value_5 = AT(uint64, arg_1, 8) + strlen_6;
        AT(uint64, arg_1, 8) = value_5;
        value_1 = AT(uint64, arg_1, 16) - value_5;
    }
    strlen_7 = strlen();
    if (value_1 <= strlen_7 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        value_6 = AT(uint64, arg_1, 8) + strlen_7;
        AT(uint64, arg_1, 8) = value_6;
        value_1 = AT(uint64, arg_1, 16) - value_6;
    }
    strlen_8 = strlen();
    if (value_1 <= strlen_8 + 1) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        pointer_3 = (uint8 *)(AT(uint64, arg_1, 8) + strlen_8);
        AT(uint64, arg_1, 8) = pointer_3;
        if (!AT(uint8, arg_1, 28)) {
            AT(uint64, arg_1, 8) = pointer_3 + 1;
            *pointer_3 = 0;
            return pointer_2;
        }
    }
    return &data_15b0c2;
}

// Maps a code letter to a calling convention word.
char *get_calling_convention_name(char arg_1) {
    uint8 value_1;

    value_1 = arg_1 - 65;
    if (value_1 > 0x16u)
        return 0;
    else
        return cpp_exceptions_pointer_1f97a8[value_1];
}

// Reads the calling convention letter.
void *read_calling_convention(char **pointer_1) {
    char *text_1;
    char *calling_convention_name;
    void *value_1;

    text_1 = *pointer_1;
    calling_convention_name = get_calling_convention_name(**pointer_1);
    if (calling_convention_name) {
        *pointer_1 = text_1 + 1;
        value_1 = &data_15b0c2;
        if (((uint8)pointer_1[3] & 2) == 0)
            return calling_convention_name;
    } else {
        *((uint8 *)pointer_1 + 28) = 1;
        return &data_15b0c2;
    }
    return value_1;
}

// Decodes the parameter list, including void and varargs. Careful: this C does not know where the original gets
// rdx from; the ELF uses the exact code.
char *read_parameter_list(uint8 **pointer_1) {
    int value_1;
    int64 value_3, value_4, value_5, value_6;
    uint8 *pointer_2;
    char *value_2;
    uint8 *demangle_type_2;
    uint8 *pointer_3;
    char *text_1;

    pointer_2 = *pointer_1;
    LOW8(value_1) = **pointer_1;
    if ((uint8)value_1 == 88) {
        *pointer_1 = pointer_2 + 1;
        return aVoid;
    } else {
        if (*((uint8 *)pointer_1 + 28)) {
            value_2 = (char *)&data_15b0c2;
        } else {
            value_2 = (char *)&data_15b0c2;
            while (1) {
                pointer_2 = *pointer_1;
                value_1 = **pointer_1;
                if (!**pointer_1 || value_1 == 64 || value_1 == 90)
                    break;
                if ((uint8)(value_1 - 48) > 9u) {
                    demangle_type_2 = (uint8 *)demangle_type((char **)pointer_1, 0);
                    if (*pointer_1 - pointer_2 >= 2) {
                        value_5 = *((int *)pointer_1 + 69);
                        if (value_5 <= 9) {
                            *((uint32 *)pointer_1 + 69) = value_5 + 1;
                            value_6 = 2 * value_5;
                            pointer_1[value_6 + 14] = demangle_type_2;
                            pointer_1[value_6 + 15] = pointer_3;
                        }
                    }
                } else {
                    *pointer_1 = pointer_2 + 1;
                    value_3 = (char)*pointer_2 - 48LL;
                    if ((int)value_3 >= *((uint32 *)pointer_1 + 69)) {
                        *((uint8 *)pointer_1 + 28) = 1;
                        demangle_type_2 = (uint8 *)&data_15b0c2;
                        pointer_3 = (uint8 *)&data_15b0c2;
                    } else {
                        value_4 = 2 * value_3;
                        demangle_type_2 = pointer_1[value_4 + 14];
                        pointer_3 = pointer_1[value_4 + 15];
                    }
                }
                if (*pointer_3) {
                    text_1 = text_1583d9;
                    if (*pointer_3 != 91)
                        text_1 = (char *)&data_15b0c2;
                    demangle_type_2 = (uint8 *)join_three_name_texts(pointer_1, demangle_type_2, text_1, pointer_3);
                }
                if (*value_2)
                    demangle_type_2 = (uint8 *)join_three_name_texts(pointer_1, value_2, text_15d5d4, demangle_type_2);
                value_2 = (char *)demangle_type_2;
                if (*((uint8 *)pointer_1 + 28)) {
                    pointer_2 = *pointer_1;
                    LOW8(value_1) = **pointer_1;
                    break;
                }
            }
        }
        if ((uint8)value_1 == 64) {
            *pointer_1 = pointer_2 + 1;
        } else if ((uint8)value_1 == 90) {
            *pointer_1 = pointer_2 + 1;
            if (*value_2)
                return (char *)join_two_name_texts(pointer_1, value_2, cpp_exceptions_text_1589c3);
            return text_15d2b1;
        } else {
            *((uint8 *)pointer_1 + 28) = 1;
            return (char *)&data_15b0c2;
        }
    }
    return value_2;
}

// Joins the parts of a full declaration.
uint8 *join_declaration_parts(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 strlen_2, value_2, strlen_3, value_3, value_4, value_5, strlen_4, value_6, strlen_5, value_7, strlen_6;
    uint64 value_1;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;

    pointer_1 = *(uint8 **)(arg_1 + 8);
    strlen_2 = strlen();
    value_1 = AT(uint64, arg_1, 16) - (uint64)pointer_1;
    if (value_1 <= strlen_2 + 1) {
        AT(uint8, arg_1, 28) = 1;
        pointer_2 = pointer_1;
    } else {
        memcpy_import();
        pointer_2 = (uint8 *)(AT(uint64, arg_1, 8) + strlen_2);
        AT(uint64, arg_1, 8) = pointer_2;
        value_1 = AT(uint64, arg_1, 16) - (uint64)pointer_2;
    }
    if (value_1 <= 2) {
        AT(uint8, arg_1, 28) = 1;
    } else {
        *pointer_2 = 40;
        value_2 = AT(uint64, arg_1, 16);
        pointer_2 = (uint8 *)(AT(uint64, arg_1, 8) + 1LL);
        AT(uint64, arg_1, 8) = pointer_2;
        value_1 = value_2 - (uint64)pointer_2;
    }
    strlen_3 = strlen();
    if (value_1 <= strlen_3 + 1) {
        value_3 = arg_1;
        AT(uint8, arg_1, 28) = 1;
    } else {
        memcpy_import();
        pointer_3 = (uint8 *)(AT(uint64, arg_1, 8) + strlen_3);
        AT(uint64, arg_1, 8) = pointer_3;
        value_1 = AT(uint64, arg_1, 16) - (uint64)pointer_3;
        pointer_2 = pointer_3;
        value_3 = arg_1;
    }
    if (value_1 <= 2) {
        AT(uint8, value_3, 28) = 1;
    } else {
        *pointer_2 = 41;
        value_4 = AT(uint64, value_3, 16);
        value_5 = AT(uint64, value_3, 8) + 1LL;
        AT(uint64, value_3, 8) = value_5;
        value_1 = value_4 - value_5;
    }
    strlen_4 = strlen();
    if (value_1 <= strlen_4 + 1) {
        AT(uint8, value_3, 28) = 1;
    } else {
        memcpy_import();
        value_6 = AT(uint64, value_3, 8) + strlen_4;
        AT(uint64, value_3, 8) = value_6;
        value_1 = AT(uint64, value_3, 16) - value_6;
    }
    strlen_5 = strlen();
    if (value_1 <= strlen_5 + 1) {
        AT(uint8, value_3, 28) = 1;
    } else {
        memcpy_import();
        value_7 = AT(uint64, value_3, 8) + strlen_5;
        AT(uint64, value_3, 8) = value_7;
        value_1 = AT(uint64, value_3, 16) - value_7;
    }
    strlen_6 = strlen();
    if (value_1 <= strlen_6 + 1) {
        AT(uint8, value_3, 28) = 1;
    } else {
        memcpy_import();
        pointer_4 = (uint8 *)(AT(uint64, value_3, 8) + strlen_6);
        AT(uint64, value_3, 8) = pointer_4;
        if (!AT(uint8, value_3, 28)) {
            AT(uint64, value_3, 8) = pointer_4 + 1;
            *pointer_4 = 0;
            return pointer_1;
        }
    }
    return &data_15b0c2;
}

extern _UNKNOWN inside_f50b7;

// Reads a signed number in the decorated name encoding. Careful: it goes on inside of another function, and this
// C does not show what it hands over; the ELF uses the exact code.
int64 read_encoded_number(char **pointer_1, bool *pointer_2) {
    char value_1, value_2;
    char *text_1;

    text_1 = *pointer_1;
    value_1 = **pointer_1;
    if (value_1 == 63)
        *pointer_1 = ++text_1;
    if (pointer_2)
        *pointer_2 = value_1 == 63;
    value_2 = *text_1;
    if ((uint8)(*text_1 - 48) >= 0xAu) {
        if ((uint8)(value_2 - 65) > 0xFu)
            continue_at(inside_f50b7);
        return read_letter_hex_number(pointer_1, pointer_2, value_2, text_1);
    } else {
        *pointer_1 = text_1 + 1;
        return *text_1 - 47LL;
    }
}

// Reads a base sixteen number written in letters.
int64 read_letter_hex_number(int64 arg_1, int64 arg_2, char arg_3, int64 arg_4) {
    int64 result;
    char *text_1;
    char *text_2;

    text_1 = (char *)(arg_4 + 1);
    result = 0;
    do {
        result = (16 * result) | (uint8)(arg_3 - 65);
        *(uint64 *)arg_1 = text_1;
        arg_3 = *text_1++;
    } while ((uint8)(arg_3 - 65) < 0x10u);
    text_2 = text_1 - 1;
    if (arg_3 == 64) {
        *(uint64 *)arg_1 = text_2 + 1;
    } else {
        AT(uint8, arg_1, 28) = 1;
        return 0;
    }
    return result;
}

// Returns the exception state slot of this thread.
char *get_thread_exception_slot(void) {
    return (char *)&cpp_exceptions_data_3e4070 + 24 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F);
}

// Calls the program terminate routine by name and never returns.
void __noreturn terminate_f50f2(void) {
    void (*value_1)(void);

    value_1 = (void (*)(void))look_up_function_by_name(aTerminate);
    value_1();
    BUG();
}

// Looks up a function by its name.
int64 look_up_function_by_name(int64 arg_1) {
    return find_builtin_windows_function(arg_1);
}

// Returns the table of C++ runtime functions.
char ***get_cpp_runtime_export_table(void) {
    return &cpp_exceptions_pointer_1f9860;
}

// Tells whether an exception is in flight on this thread.
bool PC_CALL __uncaught_exception() {
    return cpp_exceptions_data_3e4070[6 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 4] > 0;
}

// Undecorates a C++ name.
int64 PC_CALL __unDName(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return forward_undecorate_request(arg_1, arg_2);
}

// Forwards to the extended undecoration.
int64 PC_CALL __unDNameEx(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())forward_extended_undecorate)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Compares two type records by their names.
int64 __std_type_info_compare(int64 arg_1, int64 arg_2) {
    if (arg_1 == arg_2)
        return 0;
    else
        return strcmp();
}

extern _UNKNOWN inside_f53dd;

// Starts hashing the name of a type record. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
int64 __std_type_info_hash(int64 arg_1, int64 arg_2) {
    uint8 value_1;

    value_1 = AT(uint8, arg_1, 9);
    if (!value_1)
        continue_at(inside_f53dd);
    return hash_type_name(arg_1, arg_2, 0xCBF29CE484222325LL, value_1);
}

// Computes an FNV hash of a type name.
uint64 hash_type_name(int64 arg_1, int64 arg_2, uint64 arg_3, uint8 arg_4) {
    uint64 value_1;
    uint8 *pointer_1;

    pointer_1 = (uint8 *)(arg_1 + 10);
    do {
        value_1 = 0x100000001B3LL * (arg_3 ^ arg_4);
        arg_4 = *pointer_1++;
        arg_3 = value_1;
    } while (arg_4);
    return value_1 ^ HIGH32(value_1);
}

// Undecorates a type name once and caches it.
int64 *__std_type_info_name(int64 *pointer_1) {
    uint64 undecorate_symbol_name_2;
    int64 malloc_2;
    int64 *value_1;
    int64 *malloc_3;
    uint8 buffer_1[4128];

    value_1 = (int64 *)*pointer_1;
    if (!*pointer_1) {
        value_1 = pointer_1 + 1;
        undecorate_symbol_name_2 = undecorate_symbol_name((uint8 *)pointer_1 + 8, buffer_1, 0x1000u, 0);
        malloc_2 = malloc_a8935(undecorate_symbol_name_2 + 1);
        if (malloc_2) {
            malloc_3 = (int64 *)malloc_2;
            memcpy_import();
            *pointer_1 = (int64)malloc_3;
            return malloc_3;
        }
    }
    return value_1;
}

// Probably: returns zero.
int64 return_zero_runtime_stub_f5463(void) {
    return 0;
}

extern _UNKNOWN inside_f54cf;

// Copies exception data, duplicating an owned message. Careful: it goes on inside of another function, and this
// C does not show what it hands over; the ELF uses the exact code.
int64 __std_exception_copy(int64 arg_1, int64 arg_2) {
    int64 result;

    *(uint64 *)arg_2 = *(uint64 *)arg_1;
    AT(uint8, arg_2, 8) = 0;
    if (!AT(uint8, arg_1, 8))
        continue_at(inside_f54cf);
    duplicate_exception_message((uint64 *)arg_1, arg_2);
    return result;
}

// Makes an own copy of the exception message.
void duplicate_exception_message(uint64 *pointer_1, int64 arg_1) {
    int64 strlen_2, malloc_2;

    if (*pointer_1) {
        strlen_2 = strlen();
        malloc_2 = malloc_a8935(strlen_2 + 1);
        if (malloc_2)
            memcpy_import();
        *(uint64 *)arg_1 = malloc_2;
        AT(uint8, arg_1, 8) = malloc_2 != 0;
    }
}

// Frees an owned exception message.
int64 __std_exception_destroy(int64 arg_1) {
    int64 result;

    if (AT(uint8, arg_1, 8))
        result = free_a8957(*(uint64 *)arg_1);
    *(uint64 *)arg_1 = 0;
    AT(uint8, arg_1, 8) = 0;
    return result;
}

// Returns the count of exceptions in flight.
int64 __uncaught_exceptions(void) {
    return cpp_exceptions_data_3e4070[6 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 4];
}

// Returns the address of the throw counter.
uint32 *__processing_throw(void) {
    return &cpp_exceptions_data_3e4070[6 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 4];
}

// Probably: swaps the first handler of this thread.
int64 set_unexpected(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    value_1 = cpp_exceptions_data_3e4070[3 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F)];
    cpp_exceptions_data_3e4070[3 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F)] = arg_1;
    return value_1;
}

// Returns the terminate handler of this thread.
int64 _get_terminate_f559d(void) {
    return cpp_exceptions_data_3e4070[3 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 1];
}

// Swaps the terminate handler of this thread.
int64 set_terminate_f55c4(int64 arg_1) {
    int64 value_1;

    value_1 = cpp_exceptions_data_3e4070[3 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 1];
    cpp_exceptions_data_3e4070[3 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 1] = arg_1;
    return value_1;
}

// Calls the thread terminate handler, then ends.
void __noreturn run_terminate_handler(int64 arg_1) {
    void (*value_1)(int64);

    value_1 = (void (*)(int64))cpp_exceptions_data_3e4070[3 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 1];
    if (value_1)
        value_1(arg_1);
    terminate_f50f2();
}

extern _UNKNOWN inside_f571a;

// Passes an undecorate call on when a name is given. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 forward_undecorate_request(int64 arg_1, int64 arg_2) {
    if (!arg_2)
        continue_at(inside_f571a);
    return ((int64 (*)())write_undecorated_name)(arg_1);
}

// Undecorates into a given or allocated buffer.
int64 write_undecorated_name(int64 arg_1, uint8 *malloc_2, uint32 arg_2, int64 (*pointer_1)(uint8 *, uint8 *, int64, uint64),
                             uint16 arg_3) {
    uint64 undecorate_symbol_name_2, undecorate_symbol_name_3, value_2;
    int64 value_1, malloc_4, result, undecorate_symbol_name_4;
    uint8 *malloc_3;
    uint8 *pointer_2;
    uint8 buffer_1[4096];
    int64 (*value_3)(uint8 *, uint8 *, int64, uint64);

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    malloc_3 = malloc_2;
    value_3 = pointer_1;
    if ((arg_3 & 0x2000) == 0 || (undecorate_symbol_name_2 = undecorate_symbol_name(malloc_2, buffer_1, 0x1000u, (int)0x10000LL)) == 0 ||
        (undecorate_symbol_name_3 = undecorate_symbol_name_2, pointer_2 = buffer_1, !(uint32)strcmp())) {
        malloc_2 = buffer_1;
        pointer_2 = malloc_3;
        undecorate_symbol_name_3 = undecorate_symbol_name(malloc_3, buffer_1, 0x1000u, arg_3);
    }
    if (!arg_1) {
        arg_2 = undecorate_symbol_name_3 + 1;
        if (value_3)
            malloc_4 = value_3(pointer_2, malloc_2, value_1, undecorate_symbol_name_3 + 1);
        else
            malloc_4 = malloc_a8935(undecorate_symbol_name_3 + 1);
        arg_1 = malloc_4;
    }
    result = 0;
    if (arg_1 && (int)arg_2 > 0) {
        value_2 = arg_2;
        undecorate_symbol_name_4 = arg_2 - 1LL;
        if (undecorate_symbol_name_3 < value_2)
            undecorate_symbol_name_4 = undecorate_symbol_name_3;
        memcpy_import();
        AT(uint8, arg_1, undecorate_symbol_name_4) = 0;
        return arg_1;
    }
    return result;
}

// Passes the extended call to the basic one.
int64 forward_extended_undecorate(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    return forward_undecorate_request(arg_1, arg_2);
}

// Undecorates a narrow symbol into a narrow buffer.
uint64 UnDecorateSymbolName(int64 environment_value, int64 malloc_2, int64 arg_1, uint32 arg_2) {
    uint32 value_1, value_3;
    uint64 strlen_2, result, undecorate_symbol_name_2, value_2;
    uint8 environment_value_2[4096];
    uint8 malloc_3[2080];

    if (!environment_value)
        goto LABEL_7;
    if (!malloc_2)
        goto LABEL_7;
    value_1 = arg_1;
    if (!(uint32)arg_1)
        goto LABEL_7;
    strlen_2 = -1;
    while (*(uint8 *)(environment_value + strlen_2++ + 1) != 0)
        ;
    if (copy_utf8_text_bounded(environment_value, strlen_2, malloc_3, 0x800u) < 0x800) {
        undecorate_symbol_name_2 = undecorate_symbol_name(malloc_3, environment_value_2, 0x1000u, arg_2);
        value_2 = value_1;
        result = copy_utf8_text_bounded(environment_value_2, undecorate_symbol_name_2, malloc_2, value_1);
        value_3 = value_1 - 1;
        if (result >= value_2)
            return value_3;
    } else {
    LABEL_7:
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    return result;
}

// Undecorates a wide symbol into a wide buffer.
uint64 UnDecorateSymbolNameW(int64 arg_1, int64 malloc_2, uint32 arg_2, uint32 arg_3) {
    uint64 value_1, result, undecorate_symbol_name_2, value_2;
    uint32 value_3;
    uint8 buffer_1[4096];
    uint8 malloc_3[2080];

    if (!arg_1)
        goto LABEL_7;
    if (!malloc_2)
        goto LABEL_7;
    if (!arg_2)
        goto LABEL_7;
    value_1 = -1;
    while (*(uint16 *)(arg_1 + 2 * value_1++ + 2) != 0)
        ;
    if (convert_utf16_to_utf8_a7116(arg_1, value_1, malloc_3, 0x800u) < 0x800) {
        undecorate_symbol_name_2 = undecorate_symbol_name(malloc_3, buffer_1, 0x1000u, arg_3);
        value_2 = arg_2;
        result = convert_utf8_to_utf16_a81b7(buffer_1, undecorate_symbol_name_2, malloc_2, arg_2);
        value_3 = arg_2 - 1;
        if (result >= value_2)
            return value_3;
    } else {
    LABEL_7:
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    return result;
}

// Returns the readable name of a type record.
int64 get_type_info_name(int64 arg_1) {
    return (int64)__std_type_info_name((int64 *)(arg_1 + 8));
}

// Returns the address of the decorated type name.
int64 get_type_raw_name(int64 arg_1) {
    return arg_1 + 16;
}

// Returns false for the same record, else compares names.
int64 is_type_ordered_before(int64 arg_1, int64 arg_2) {
    if (arg_1 == arg_2)
        return 0;
    else
        return compare_type_order(arg_1, arg_2);
}

// Tests whether one type name sorts before another.
int64 compare_type_order(int64 arg_1, int64 arg_2) {
    return (uint32)strcmp() >> 31;
}

// True when two type records are the same or share a name.
int64 are_types_equal(int64 arg_1, int64 arg_2) {
    return arg_1 == arg_2 || are_type_names_equal(arg_1, arg_2);
}

// Compares two type names for equality.
int64 are_type_names_equal(int64 arg_1, int64 arg_2) {
    return (uint32)strcmp() == 0;
}

// True when two type records differ.
int64 are_types_different(int64 arg_1, int64 arg_2) {
    return arg_1 != arg_2 && are_type_names_different(arg_1, arg_2);
}

// Compares two type names for difference.
int64 are_type_names_different(int64 arg_1, int64 arg_2) {
    return (uint32)strcmp() != 0;
}

// Logs that the mod overwrote its stack and ends the game.
void __noreturn __report_gsfailure(int64 arg_1, int arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    write_log_line_cc1cc(aTheModWroteOve, arg_2, arg_3, arg_4, arg_5, arg_6);
    BUG();
}

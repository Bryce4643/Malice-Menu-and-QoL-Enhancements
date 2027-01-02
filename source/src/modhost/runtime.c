// ============================================================================
//  Runtime
//  Small helpers that everything uses.
//
//  In this file:
//    Runtime                                      224
// ============================================================================

#include "functions.h"

// ============================================================================
//  Runtime
// ============================================================================

// mod_host_header could not be turned into C (512 bytes). The ELF has it from exact/modhost/runtime.s.

// Returns true when the current stack address is a multiple of 16.
bool is_stack_aligned_16(void) {
    int64 savedregs;

    return ((uint8)&savedregs & 0xF) == 0;
}

// Always returns 0.
int64 return_zero_stub(void) {
    return 0;
}

// Ignores its arguments and returns 0.
int64 return_zero_two_args_stub(uint64 arg_1, int64 arg_2) {
    query_memory_region_import();
    return 0;
}

extern _UNKNOWN inside_6790;

// Empty routine. Careful: it goes on inside of another function, and this C does not show what it hands over;
// the ELF uses the exact code.
int64 do_nothing_stub(void) {
    continue_at(inside_6790);
}

// Probably: writes the address of a local into the given location.
int64 store_stack_frame_pointer(uint64 *pointer_1, int64 arg_1) {
    int64 result, value_1;

    *pointer_1 = &value_1;
    return result;
}

// Calls a function under fault protection and counts successes and faults.
char guard_call_with_fault_catch(int64 (*pointer_1)(int64, uint64), int64 arg_1, uint32 arg_2) {
    int16 value_1;

    runtime_long_20f830 = 0;
    if (pointer_1(arg_1, arg_2)) {
        memcpy_import();
        if (value_1 == 512) {
            memcpy_import();
            memcpy_import();
            if ((uint8)value_1 == 1)
                memcpy_import();
        }
        ++runtime_long_20f848;
    } else {
        ++*((uint64 *)&runtime_block_20f838 + 1);
    }
    return 0;
}

// Returns true while a guarded call is running.
bool is_inside_guarded_call(void) {
    return runtime_long_20f830 != 0;
}

// Returns the pointer of the active guarded call.
int64 get_guard_context(void) {
    return runtime_long_20f830;
}

// Copies the counters of guarded calls and faults.
int64 get_guard_statistics(int64 arg_1) {
    int64 result;

    result = arg_1;
    AT(uint64, arg_1, 16) = runtime_long_20f848;
    *(uint128 *)arg_1 = runtime_block_20f838;
    return result;
}

// Clears the active guard context.
int64 reset_guard_state(void) {
    runtime_long_20f830 = 0;
    return memset();
}

// Empty callback.
void do_nothing_callback(void) {
    ;
}

// Always returns 0.
int64 return_zero_texture_stub(void) {
    return 0;
}

// Callback that always returns true.
char accept_texture_callback(int64 arg_1, int64 arg_2, int64 arg_3) {
    memcpy_import();
    return 1;
}

// Always returns 2.
int64 return_two_stub(void) {
    return 2;
}

// Calls the function passed in.
int64 call_given_callback(int64 (*arg_1)(void)) {
    return arg_1();
}

// Exported wrapper that does nothing.
int64 export_empty_wrapper(void) {
    int64 result;

    do_nothing_callback();
    return result;
}

// Calls the given function with one argument.
int64 call_routine_with_context(int64 (*pointer_1)(int64), int64 arg_1) {
    return pointer_1(arg_1);
}

// Probably: exported wrapper that forwards two values to a helper.
int64 export_two_argument_helper(int64 arg_1, int64 arg_2) {
    return (uint8)add_after_hook_listener(arg_1, arg_2);
}

// Reallocates a long std::string with more capacity and copies old parts around an inserted gap.
int64 string_grow_and_replace(int64 arg_1, uint64 arg_2, uint64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 value_1, value_3, operator_new_2, result, value_4, value_5, value_6, a5a;
    uint64 value_2;

    if (-10LL - arg_2 < arg_3) {
        basic_string_append(arg_1, arg_2);
        __debugbreak();
    }
    value_1 = -9;
    if (arg_2 <= 0x7FFFFFFFFFFFFFF2LL) {
        value_2 = arg_2 + arg_3;
        if (value_2 <= 2 * arg_2)
            value_2 = 2 * arg_2;
        value_3 = 26;
        if ((value_2 | 7) != 0x17)
            value_3 = (value_2 | 7) + 1;
        value_1 = 23;
        if (value_2 >= 0x17)
            value_1 = value_3;
    }
    operator_new_2 = operator_new(value_1);
    if (arg_5)
        memmove();
    if (a5a)
        memcpy_import();
    result = arg_6 + arg_5;
    value_4 = arg_4 - (arg_6 + arg_5);
    value_6 = value_4;
    if (value_4) {
        result = memmove();
        value_4 = value_6;
    }
    if (arg_2 != 22) {
        result = operator_delete();
        value_4 = value_6;
    }
    AT(uint64, arg_1, 16) = operator_new_2;
    *(uint64 *)arg_1 = value_1 | 1;
    value_5 = value_4 + arg_5 + a5a;
    AT(uint64, arg_1, 8) = value_5;
    AT(uint8, operator_new_2, value_5) = 0;
    return result;
}

// Probably: small string helper with two arguments, likely appending a C string to a std::string. Careful: it
// goes on inside of another function, and this C does not show what it hands over; the ELF uses the exact code.
int64 string_append_cstring(int64 arg_1, int64 arg_2) {
    strlen();
    continue_at(inside_370bc);
}

// Appends one character to a std::string, growing it when full.
uint64 string_push_back(uint64 *pointer_1, char arg_1) {
    uint32 value_1;
    uint64 value_2, result;
    char *text_1;

    value_1 = *(uint8 *)pointer_1;
    if ((value_1 & 1) != 0) {
        result = pointer_1[1];
        value_2 = (*pointer_1 & 0xFFFFFFFFFFFFFFFELL) - 1;
        if (result != value_2) {
        LABEL_6:
            text_1 = (char *)pointer_1[2];
            pointer_1[1] = result + 1;
            goto LABEL_7;
        }
    LABEL_5:
        string_insert_buffer(pointer_1, value_2, 1u, value_2, value_2, 0);
        result = value_2;
        goto LABEL_6;
    }
    value_2 = 22;
    if (value_1 == 44)
        goto LABEL_5;
    result = value_1 >> 1;
    *(uint8 *)pointer_1 = value_1 + 2;
    text_1 = (char *)pointer_1 + 1;
LABEL_7:
    text_1[result] = arg_1;
    text_1[result + 1] = 0;
    return result;
}

// Replaces a std::string's contents with a buffer of given length, reallocating if needed.
uint64 *string_assign_buffer(uint64 *pointer_1, int64 arg_1, uint64 arg_2) {
    int64 value_1, value_4, savedregs;
    uint64 value_2, value_3;
    char *text_1;

    savedregs = (int64)&savedregs;
    value_1 = *pointer_1;
    value_2 = 22;
    if ((*(uint8 *)pointer_1 & 1) != 0)
        value_2 = (*pointer_1 & 0xFFFFFFFFFFFFFFFELL) - 1;
    value_3 = arg_2 - value_2;
    if (arg_2 <= value_2) {
        if ((value_1 & 1) != 0)
            text_1 = (char *)pointer_1[2];
        else
            text_1 = (char *)pointer_1 + 1;
        if (arg_2) {
            memmove();
            LOW8(value_1) = *(uint8 *)pointer_1;
        }
        if ((value_1 & 1) != 0)
            pointer_1[1] = arg_2;
        else
            *(uint8 *)pointer_1 = 2 * arg_2;
        text_1[arg_2] = 0;
    } else {
        if ((value_1 & 1) != 0)
            value_4 = pointer_1[1];
        else
            value_4 = (uint8)value_1 >> 1;
        string_grow_and_replace(pointer_1, value_2, value_3, value_4, 0, value_4);
    }
    return pointer_1;
}

extern _UNKNOWN inside_37372;

// Probably: two-argument wrapper that likely assigns a C string to a std::string. Careful: it goes on inside of
// another function, and this C does not show what it hands over; the ELF uses the exact code.
double string_assign_cstring(int64 arg_1, int64 arg_2) {
    int64 savedregs;

    savedregs = (int64)&savedregs;
    strlen();
    continue_at(inside_37372);
}

// Replaces a range inside a std::string with new characters, growing if needed.
uint64 *string_replace_range(uint64 *pointer_1, uint64 arg_1, uint64 arg_2, uint64 arg_3) {
    uint32 value_1;
    uint64 value_2, value_3, value_4;
    char *text_1;
    char *text_2;

    value_1 = *(uint8 *)pointer_1;
    if ((value_1 & 1) != 0)
        value_2 = pointer_1[1];
    else
        value_2 = value_1 >> 1;
    if (value_2 < arg_1) {
        throw_string_out_of_range();
        __debugbreak();
    }
    value_3 = 22;
    if ((value_1 & 1) != 0)
        value_3 = (*pointer_1 & 0xFFFFFFFFFFFFFFFELL) - 1;
    if (value_3 - value_2 >= arg_3) {
        if (arg_3) {
            if ((*pointer_1 & 1) != 0)
                text_1 = (char *)pointer_1[2];
            else
                text_1 = (char *)pointer_1 + 1;
            text_2 = text_1;
            if (value_2 != arg_1)
                memmove();
            memmove();
            value_4 = arg_3 + value_2;
            if ((*(uint8 *)pointer_1 & 1) != 0)
                pointer_1[1] = value_4;
            else
                *(uint8 *)pointer_1 = 2 * value_4;
            text_2[value_4] = 0;
        }
    } else {
        string_grow_and_replace(pointer_1, value_3, value_2 + arg_3 - value_3, value_2, arg_1, 0);
    }
    return pointer_1;
}

// Measures a C string and replaces a range of a std::string with it.
int64 string_replace_with_cstring(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint64 strlen_2;

    strlen_2 = strlen();
    return (int64)string_replace_range((uint64 *)arg_1, arg_2, arg_3, strlen_2);
}

extern _UNKNOWN inside_375d6;

// Gets a std::string's data and size and searches backwards for a character. Careful: it goes on inside of
// another function, and this C does not show what it hands over; the ELF uses the exact code.
int64 string_rfind_char(uint8 *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1;
    uint8 *pointer_2;

    pointer_2 = pointer_1 + 1;
    value_1 = *pointer_1 >> 1;
    if ((*pointer_1 & 1) != 0) {
        pointer_2 = (uint8 *)*((uint64 *)pointer_1 + 2);
        value_1 = *((uint64 *)pointer_1 + 1);
    }
    if (!value_1)
        continue_at(inside_375d6);
    return memory_rfind_byte(pointer_1, arg_1, arg_2, pointer_2);
}

// Searches backwards from a position for a byte and returns its index or -1. Careful: this C does not know where
// the original gets rax from; the ELF uses the exact code.
uint64 memory_rfind_byte(int64 arg_1, uint8 arg_2, uint64 arg_3, int64 arg_4) {
    uint64 value_1, value_2, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = arg_3 + 1;
    if (value_1 <= arg_3)
        value_2 = value_1;
    while (value_2) {
        result = value_2 - 1;
        if (*(uint8 *)(arg_4 + value_2-- - 1) == arg_2)
            return result;
    }
    return -1;
}

// Inserts a C string into a std::string at a position, growing the buffer when needed. Careful: this C does not
// know where the original gets rdx from; the ELF uses the exact code.
int64 string_insert_buffer(int64 arg_1, uint64 arg_2, uint64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 value_1, value_2, value_4, operator_new_2, result, strlen_2, strlen_3, value_9, value_10, value_11, value_12;
    uint64 value_3;
    int value_5, value_6, value_7;
    uint32 value_8;
    uint8 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    value_6 = 0;
    value_7 = 0;
    if (-9LL - arg_2 < arg_3) {
        basic_string_append(arg_1, arg_2);
        strlen_2 = strlen();
        strlen_3 = strlen_2;
        value_8 = *pointer_1;
        if ((value_8 & 1) != 0)
            value_9 = *((uint64 *)pointer_1 + 1);
        else
            value_9 = value_8 >> 1;
        ((int64 (*)())string_resize_or_reserve)(arg_1, value_9 + strlen_2, (uint32)&value_12 + 7, value_5, value_6, value_7);
        if ((*(uint8 *)arg_1 & 1) != 0)
            value_10 = AT(uint64, arg_1, 16);
        else
            value_10 = arg_1 + 1;
        if (strlen_3)
            memmove();
        value_11 = strlen_3 + value_10;
        if (value_9)
            memmove();
        AT(uint8, value_11, value_9) = 0;
        return arg_1;
    } else {
        if ((*(uint8 *)arg_1 & 1) != 0)
            value_1 = AT(uint64, arg_1, 16);
        else
            value_1 = arg_1 + 1;
        HIGH8(value_12) = HIGH8(value_1);
        value_2 = -9;
        if (arg_2 <= 0x7FFFFFFFFFFFFFF2LL) {
            value_3 = arg_2 + arg_3;
            if (value_3 <= 2 * arg_2)
                value_3 = 2 * arg_2;
            value_4 = 26;
            if ((value_3 | 7) != 0x17)
                value_4 = (value_3 | 7) + 1;
            value_2 = 23;
            if (value_3 >= 0x17)
                value_2 = value_4;
        }
        operator_new_2 = operator_new(value_2);
        if (arg_5)
            memmove();
        result = arg_6 + arg_5;
        if (arg_4 != arg_6 + arg_5)
            result = memmove();
        if (arg_2 != 22)
            result = operator_delete();
        AT(uint64, arg_1, 16) = operator_new_2;
        *(uint64 *)arg_1 = value_2 | 1;
    }
    return result;
}

// Probably: changes a std::string's capacity or size, moving between short and long form. Careful: this C does
// not know where the original gets r8, r9, rcx, rdx, xmm4, xmm5 from; the ELF uses the exact code.
int64 string_resize_or_reserve(int64 *pointer_1, uint64 arg_1, vec_f4 vector_1_in, vec_f4 vector_2_in, vec_f4 vector_3_in,
                               vec_f4 vector_4_in, double amount_1, double amount_2, vec_f4 vector_5_in, vec_f4 vector_6_in, int64 arg_2,
                               int64 arg_3, int64 arg_4, int64 arg_5, char arg_6) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4 = {.f4 = vector_4_in};
    Vec128 vector_5 = {.f4 = vector_5_in};
    Vec128 vector_6 = {.f4 = vector_6_in};
    int64 result, value_1, value_4, value_5, value_6, value_7, value_8, savedregs;
    uint8 basic_string_append_2;
    int128 wide_1, wide_2;
    char value_2;
    uint64 value_3;
    Vec128 vector_7, vector_8, vector_9, vector_10, vector_11, vector_12;
    uint8 buffer_1[256];
    char *text_1;
    char *text_2;

    value_8 = result;
    if (arg_1 >= 0xFFFFFFFFFFFFFFF8LL) {
        basic_string_append_2 = (uint8)basic_string_append(pointer_1, arg_1);
        vector_12.m128_u64[1] = (uint64)&savedregs;
        vector_12.m128_u64[0] = (uint64)pointer_1;
        value_3 = arg_1;
        if (basic_string_append_2) {
            vector_7 = vector_1;
            vector_8 = vector_2;
            vector_9 = vector_3;
            vector_10 = vector_4;
            vector_11 = vector_5;
            vector_12 = vector_6;
        }
        text_2 = &value_2;
        text_1 = &arg_6;
        value_8 = 0x3000000008LL;
        import_thunk_libc_0e0();
        write_log_line_39870(buffer_1);
        BUG();
    }
    if (arg_1 > 0x16) {
        value_1 = 26;
        if ((arg_1 | 7) != 0x17)
            value_1 = (arg_1 | 7) + 1;
        result = operator_new(value_1);
        *pointer_1 = value_1 | 1;
        pointer_1[2] = result;
        pointer_1[1] = arg_1;
    } else {
        *(uint128 *)pointer_1 = 0;
        pointer_1[2] = 0;
        *(uint8 *)pointer_1 = 2 * arg_1;
    }
    return result;
}

// Constructs a std::string from a C string by measuring it and copying.
int64 string_construct_from_cstring(int64 arg_1, int64 arg_2) {
    int text_length_import;
    uint8 whole_file[48];

    text_length_import = measure_text_length_import();
    string_init_with_length((uint64 *)arg_1, whole_file, text_length_import);
    return arg_1;
}

// Returns the next prime at or above the given number, as hash tables need it.
uint64 next_prime_number(uint64 arg_1) {
    uint64 value_1, value_2, value_3;

    if (arg_1 >= 3) {
        value_1 = arg_1 | 1;
        do {
            arg_1 = value_1;
            if (value_1 < 9)
                break;
            value_2 = 3;
            do {
                value_3 = value_1 % value_2;
                if (!(value_1 % value_2))
                    break;
                value_2 += 2LL;
            } while (value_2 * value_2 <= value_1);
            value_1 += 2LL;
        } while (!value_3);
    }
    return arg_1;
}

// Heap-sorts an array of 64-bit values.
int64 sort_heap_u64(uint64 *pointer_1, uint64 *pointer_2) {
    int64 result, value_1, value_5, value_6, value_7, value_11;
    uint64 value_2, value_3, value_4, value_8, value_9, value_12, value_13, value_14;
    bool value_10;
    uint64 *pointer_3;
    uint64 *pointer_4;
    uint64 *pointer_5;
    uint64 *pointer_6;
    uint64 *pointer_7;
    uint64 *pointer_8;
    uint64 *pointer_9;
    char buffer_1[41];

    buffer_1[0] = HIGH8(result);
    value_1 = pointer_2 - pointer_1;
    if (value_1 > 1) {
        pointer_3 = pointer_2;
        value_2 = (uint64)(value_1 - 2) >> 1;
        pointer_4 = &pointer_1[value_2];
        value_3 = value_2 + 1;
        do {
            heap_sift_down(pointer_1, buffer_1, value_1, (int64)pointer_4--);
            --value_3;
        } while (value_3);
        do {
            value_4 = *pointer_1;
            pointer_5 = pointer_1;
            value_5 = 0;
            do {
                pointer_6 = &pointer_5[value_5 + 1];
                value_6 = 2 * value_5 + 1;
                value_7 = 2 * value_5 + 2;
                if (value_7 >= value_1) {
                    value_9 = *pointer_6;
                } else {
                    pointer_7 = &pointer_5[value_5];
                    pointer_8 = pointer_7 + 2;
                    value_8 = pointer_7[1];
                    value_9 = pointer_7[2];
                    value_10 = value_8 < value_9;
                    if (value_8 > value_9)
                        value_9 = value_8;
                    if (value_10) {
                        pointer_6 = pointer_8;
                        value_6 = value_7;
                    }
                }
                *pointer_5 = value_9;
                pointer_5 = pointer_6;
                value_5 = value_6;
            } while (value_6 <= (int64)((uint64)(value_1 - 2) >> 1));
            if (pointer_6 == --pointer_3) {
                *pointer_6 = value_4;
            } else {
                *pointer_6 = *pointer_3;
                *pointer_3 = value_4;
                value_11 = ((char *)pointer_6 - (char *)pointer_1 + 8) >> 3;
                if (value_11 >= 2) {
                    value_12 = (uint64)(value_11 - 2) >> 1;
                    value_13 = pointer_1[value_12];
                    value_14 = *pointer_6;
                    if (value_13 < *pointer_6) {
                        pointer_9 = &pointer_1[value_12];
                        do {
                            *pointer_6 = value_13;
                            pointer_6 = pointer_9;
                            if (!value_12)
                                break;
                            value_12 = (value_12 - 1) >> 1;
                            pointer_9 = &pointer_1[value_12];
                            value_13 = *pointer_9;
                        } while (*pointer_9 < value_14);
                        *pointer_6 = value_14;
                    }
                }
            }
            result = value_1 - 1;
        } while (value_1-- > 2);
    }
    return result;
}

// Initializes a std::string with a copy of a buffer of known length.
int64 string_init_with_length(uint64 *pointer_1, int64 whole_file, uint64 arg_1) {
    int64 result, value_1, operator_new_3, value_2, value_3;
    char *operator_new_2;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_3 = 0;
    if (arg_1 < 0xFFFFFFFFFFFFFFF8LL) {
        if (arg_1 >= 0x17) {
            value_1 = 26;
            if ((arg_1 | 7) != 0x17)
                value_1 = (arg_1 | 7) + 1;
            operator_new_3 = operator_new(value_1);
            pointer_1[2] = operator_new_3;
            *pointer_1 = value_1 | 1;
            pointer_1[1] = arg_1;
            operator_new_2 = (char *)operator_new_3;
        } else {
            result = (uint32)(2 * arg_1);
            *(uint8 *)pointer_1 = 2 * arg_1;
            operator_new_2 = (char *)pointer_1 + 1;
            if (!arg_1)
                goto LABEL_9;
        }
        result = memmove();
    LABEL_9:
        operator_new_2[arg_1] = 0;
        return result;
    }
    basic_string_append(pointer_1, whole_file);
    return heap_sift_down(pointer_1, whole_file, value_2, value_3);
}

extern _UNKNOWN inside_37bf1;

// Checks whether a heap node has children and sifts it down. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 heap_sift_down(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;
    int64 value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_3 < 2 || (value_2 = (arg_4 - arg_1) >> 3, (int64)((uint64)(arg_3 - 2) >> 1) < value_2))
        continue_at(inside_37bf1);
    return sift_down_heap_element(arg_1, value_2, arg_3, (uint64 *)arg_4, value_1, arg_4 - arg_1);
}

// Moves one element down a max-heap of 64-bit values until it fits. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 sift_down_heap_element(int64 arg_1, int64 arg_2, int64 arg_3, uint64 *pointer_1, int64 arg_4, int64 arg_5) {
    int64 result, value_1, value_2, value_3, value_7, value_8;
    uint64 value_4, value_6;
    bool value_5, value_9;
    uint64 *pointer_2;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    value_1 = arg_5 >> 2;
    value_2 = value_1 + 1;
    pointer_2 = (uint64 *)(arg_1 + 8 * value_1 + 8);
    value_3 = value_1 + 2;
    if (value_3 >= arg_3) {
        value_4 = *pointer_2;
    } else {
        value_4 = pointer_2[1];
        value_5 = *pointer_2 < value_4;
        if (*pointer_2 > value_4)
            value_4 = *pointer_2;
        if (value_5) {
            ++pointer_2;
            value_2 = value_3;
        }
    }
    value_6 = *pointer_1;
    if (value_4 >= *pointer_1) {
        do {
            *pointer_1 = value_4;
            pointer_1 = pointer_2;
            if (result < value_2)
                break;
            value_7 = 2 * value_2 + 1;
            pointer_2 = (uint64 *)(arg_1 + 16 * value_2 + 8);
            value_8 = 2 * value_2 + 2;
            if (value_8 >= arg_3) {
                value_4 = *pointer_2;
            } else {
                value_4 = pointer_2[1];
                value_9 = *pointer_2 < value_4;
                if (*pointer_2 > value_4)
                    value_4 = *pointer_2;
                if (value_9) {
                    ++pointer_2;
                    value_7 = value_8;
                }
            }
            value_2 = value_7;
        } while (value_4 >= value_6);
        *pointer_1 = value_6;
    }
    return result;
}

// Probably: empty function that only returns.
void do_nothing_stub_37bf2(void) {
    ;
}

// Sort comparison that returns the difference of two leading integers.
int64 compare_first_int(uint32 *pointer_1, uint32 *pointer_2) {
    return (uint32)(*pointer_1 - *pointer_2);
}

// Probably: stub with one argument that does nothing visible.
int64 ignore_one_argument(int64 arg_1) {
    int64 result;

    set_frame_count_source(arg_1);
    return result;
}

// Probably: stub with one argument that does nothing visible.
int64 ignore_value_hook(int64 arg_1) {
    int64 result;

    block_keys_for_frames(arg_1);
    return result;
}

// Probably: stub that does nothing visible.
int64 return_without_effect(void) {
    int64 result;

    set_main_routine_marker(has_nonempty_host_text);
    return result;
}

// Allocates memory and aborts with out of memory when that fails.
int64 operator_new(int64 arg_1) {
    int64 result, savedregs;

    savedregs = (int64)&savedregs;
    result = malloc((arg_1 == 0) + arg_1);
    if (!result)
        fail_out_of_memory(aOutOfMemory);
    return result;
}

// Releases memory allocated with operator new.
int64 operator_delete(void) {
    return free();
}

// Ends the program after a failed allocation.
void __noreturn fail_out_of_memory(int64 arg_1) {
    write_log_line_39870(arg_1);
    BUG();
}

// Stub that returns zero.
int64 return_zero(void) {
    return 0;
}

// Stub that returns one.
int64 return_one(void) {
    return 1;
}

// Stub that returns zero.
int64 return_zero_stub_44b04(void) {
    return 0;
}

// Returns a text from an offset table by index.
char *get_message_by_index(int arg_1) {
    return (char *)runtime_data_186cac + runtime_data_186cac[arg_1];
}

// Constructs a std::string from a C string.
int64 string_assign_from_cstring(int64 *pointer_1, int64 arg_1) {
    uint64 strlen_2;
    int64 strlen_3, result, value_1, operator_new_3;
    char *operator_new_2;

    strlen_2 = strlen();
    if (strlen_2 >= 0xFFFFFFFFFFFFFFF8LL) {
        basic_string_append(pointer_1, arg_1);
        __debugbreak();
    }
    strlen_3 = strlen_2;
    if (strlen_2 >= 0x17) {
        value_1 = 26;
        if ((strlen_2 | 7) != 0x17)
            value_1 = (strlen_2 | 7) + 1;
        operator_new_3 = operator_new(value_1);
        pointer_1[2] = operator_new_3;
        *pointer_1 = value_1 | 1;
        pointer_1[1] = strlen_3;
        operator_new_2 = (char *)operator_new_3;
    } else {
        result = (uint32)(2 * strlen_2);
        *(uint8 *)pointer_1 = 2 * strlen_3;
        operator_new_2 = (char *)pointer_1 + 1;
        if (!strlen_3)
            goto LABEL_9;
    }
    result = memmove();
LABEL_9:
    operator_new_2[strlen_3] = 0;
    return result;
}

// Throws the vector length error for a list of 4-byte items.
int64 throw_vector_length_error_u32(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_u32_array(aVector, value_1);
}

// Checks the count and allocates an array of 4-byte items.
int64 allocate_u32_array(int64 arg_1, uint64 arg_2) {
    if (!(arg_2 >> 62))
        return operator_new(4 * arg_2);
    throw_bad_array_new_length();
    return throw_vector_length_error_u64();
}

// Throws the vector length error for a list of 8-byte items.
int64 throw_vector_length_error_u64(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_u64_array(aVector, value_1);
}

// Checks the count and allocates an array of 8-byte items.
int64 allocate_u64_array(int64 arg_1, uint64 arg_2) {
    int64 value_1;
    uint16 *pointer_1;
    uint16 **pointer_2;

    // Never set in the original either: leftovers of the registers.
    pointer_1 = 0;
    value_1 = 0;
    pointer_2 = 0;
    if (!(arg_2 >> 61))
        return operator_new(8 * arg_2);
    throw_bad_array_new_length();
    return map_insert_shape_by_id(arg_1, arg_2, pointer_1, value_1, pointer_2);
}

// Links a new node into a tree map and rebalances it.
int64 tree_link_shape_node(int64 ***pointer_1, int64 arg_1, int64 *pointer_2, int64 arg_2) {
    int64 result;
    int64 *pointer_3;

    *(uint128 *)arg_2 = 0;
    AT(uint64, arg_2, 16) = arg_1;
    *pointer_2 = arg_2;
    pointer_3 = **pointer_1;
    if (pointer_3) {
        *pointer_1 = (int64 **)pointer_3;
        arg_2 = *pointer_2;
    }
    result = tree_rebalance_after_insert_checked((int64)pointer_1[1], arg_2);
    pointer_1[2] = (int64 **)((char *)pointer_1[2] + 1);
    return result;
}

extern _UNKNOWN inside_4b7fe;

// Colors a new tree node and rebalances unless it is the root. Careful: it goes on inside of another function,
// and this C does not show what it hands over; the ELF uses the exact code.
int64 tree_rebalance_after_insert_checked(int64 arg_1, int64 arg_2) {
    int64 result;

    AT(uint8, arg_2, 24) = arg_2 == arg_1;
    if (arg_2 == arg_1)
        continue_at(inside_4b7fe);
    tree_rebalance_after_insert((int64 *)arg_1, (int64 *)arg_2);
    return result;
}

// Restores red-black tree balance after an insert with rotations.
void tree_rebalance_after_insert(int64 *pointer_1, int64 *pointer_2) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_7;
    int64 *pointer_3;
    int64 *pointer_4;
    uint64 *pointer_5;
    int64 *pointer_6;
    int64 **pointer_7;
    int64 **pointer_8;

    do {
        value_1 = pointer_2[2];
        if (AT(uint8, value_1, 24))
            break;
        pointer_3 = *(int64 **)(value_1 + 16);
        value_2 = *pointer_3;
        if (*pointer_3 == value_1) {
            value_2 = pointer_3[1];
            if (!value_2 || AT(uint8, value_2, 24)) {
                if (*(int64 **)value_1 == pointer_2) {
                    value_3 = pointer_2[2];
                } else {
                    value_3 = AT(uint64, value_1, 8);
                    value_4 = *(uint64 *)value_3;
                    AT(uint64, value_1, 8) = *(uint64 *)value_3;
                    value_5 = value_1;
                    if (value_4) {
                        AT(uint64, value_4, 16) = value_1;
                        pointer_3 = *(int64 **)(value_1 + 16);
                        value_5 = *pointer_3;
                    }
                    AT(uint64, value_3, 16) = pointer_3;
                    pointer_4 = pointer_3 + 1;
                    if (value_5 == value_1)
                        pointer_4 = pointer_3;
                    *pointer_4 = value_3;
                    *(uint64 *)value_3 = value_1;
                    AT(uint64, value_1, 16) = value_3;
                    pointer_3 = *(int64 **)(value_3 + 16);
                    value_1 = *pointer_3;
                }
                AT(uint8, value_3, 24) = 1;
                *((uint8 *)pointer_3 + 24) = 0;
                value_7 = AT(uint64, value_1, 8);
                *pointer_3 = value_7;
                if (value_7)
                    AT(uint64, value_7, 16) = pointer_3;
                pointer_8 = (int64 **)pointer_3[2];
                AT(uint64, value_1, 16) = pointer_8;
                pointer_8[*pointer_8 != pointer_3] = (int64 *)value_1;
                AT(uint64, value_1, 8) = pointer_3;
                goto LABEL_30;
            }
        } else if (!value_2 || AT(uint8, value_2, 24)) {
            if (*(int64 **)value_1 == pointer_2) {
                value_6 = pointer_2[1];
                *(uint64 *)value_1 = value_6;
                if (value_6) {
                    AT(uint64, value_6, 16) = value_1;
                    pointer_3 = *(int64 **)(value_1 + 16);
                }
                pointer_2[2] = (int64)pointer_3;
                pointer_5 = pointer_3 + 1;
                if (*pointer_3 == value_1)
                    pointer_5 = pointer_3;
                *pointer_5 = pointer_2;
                pointer_2[1] = value_1;
                AT(uint64, value_1, 16) = pointer_2;
                pointer_3 = (int64 *)pointer_2[2];
            } else {
                pointer_2 = (int64 *)pointer_2[2];
            }
            *((uint8 *)pointer_2 + 24) = 1;
            *((uint8 *)pointer_3 + 24) = 0;
            value_1 = pointer_3[1];
            pointer_6 = *(int64 **)value_1;
            pointer_3[1] = *(uint64 *)value_1;
            if (pointer_6)
                pointer_6[2] = (int64)pointer_3;
            pointer_7 = (int64 **)pointer_3[2];
            AT(uint64, value_1, 16) = pointer_7;
            pointer_7[*pointer_7 != pointer_3] = (int64 *)value_1;
            *(uint64 *)value_1 = pointer_3;
        LABEL_30:
            pointer_3[2] = value_1;
            return;
        }
        AT(uint8, value_1, 24) = 1;
        pointer_2 = pointer_3;
        *((uint8 *)pointer_3 + 24) = pointer_3 == pointer_1;
        AT(uint8, value_2, 24) = 1;
    } while (pointer_3 != pointer_1);
}

// Links a new node into a tree map and rebalances it.
int64 tree_link_placement_node(int64 ***pointer_1, int64 arg_1, int64 *pointer_2, int64 arg_2) {
    int64 result;
    int64 *pointer_3;

    *(uint128 *)arg_2 = 0;
    AT(uint64, arg_2, 16) = arg_1;
    *pointer_2 = arg_2;
    pointer_3 = **pointer_1;
    if (pointer_3) {
        *pointer_1 = (int64 **)pointer_3;
        arg_2 = *pointer_2;
    }
    result = tree_rebalance_after_insert_checked((int64)pointer_1[1], arg_2);
    pointer_1[2] = (int64 **)((char *)pointer_1[2] + 1);
    return result;
}

// Throws the vector length error for a list of 60-byte items.
int64 throw_vector_length_error_60b(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_array_60b(aVector, value_1);
}

// Checks the count and allocates an array of 60-byte items.
int64 allocate_array_60b(int64 arg_1, uint64 arg_2) {
    if (arg_2 < 0x444444444444445LL)
        return operator_new(60 * arg_2);
    throw_bad_array_new_length();
    return destroy_tree_if_set(arg_1, arg_2);
}

// Destroys a tree when the node pointer is not null.
int64 destroy_tree_if_set(int64 arg_1, int64 arg_2) {
    int64 result;

    if (arg_2)
        return destroy_tree_nodes(arg_1, (uint64 *)arg_2);
    nullsub_2();
    return result;
}

// Recursively frees both children and the node of a tree.
int64 destroy_tree_nodes(int64 arg_1, uint64 *pointer_1) {
    destroy_tree_if_set(arg_1, *pointer_1);
    destroy_tree_if_set(arg_1, pointer_1[1]);
    return operator_delete();
}

// Empty function.
void nullsub_2(void) {
    ;
}

// Links a new node into a tree map and rebalances it.
int64 tree_link_font_node(int64 ***pointer_1, int64 arg_1, int64 *pointer_2, int64 arg_2) {
    int64 result;
    int64 *pointer_3;

    *(uint128 *)arg_2 = 0;
    AT(uint64, arg_2, 16) = arg_1;
    *pointer_2 = arg_2;
    pointer_3 = **pointer_1;
    if (pointer_3) {
        *pointer_1 = (int64 **)pointer_3;
        arg_2 = *pointer_2;
    }
    result = tree_rebalance_after_insert_checked((int64)pointer_1[1], arg_2);
    pointer_1[2] = (int64 **)((char *)pointer_1[2] + 1);
    return result;
}

// Links a new string node into a tree map and rebalances it.
int64 tree_link_name_node(int64 ***pointer_1, int64 arg_1, int64 *pointer_2, int64 arg_2) {
    int64 result;
    int64 *pointer_3;

    *(uint128 *)arg_2 = 0;
    AT(uint64, arg_2, 16) = arg_1;
    *pointer_2 = arg_2;
    pointer_3 = **pointer_1;
    if (pointer_3) {
        *pointer_1 = (int64 **)pointer_3;
        arg_2 = *pointer_2;
    }
    result = tree_rebalance_after_insert_checked((int64)pointer_1[1], arg_2);
    pointer_1[2] = (int64 **)((char *)pointer_1[2] + 1);
    return result;
}

// Tells whether one std::string sorts before another.
int64 compare_strings_less(int64 arg_1, uint8 *pointer_1, uint8 *pointer_2) {
    uint64 value_1, value_3;
    uint32 value_2;
    int memcmp_2;
    BOOL value_4;

    value_1 = *pointer_2 >> 1;
    if ((*pointer_2 & 1) != 0)
        value_1 = *((uint64 *)pointer_2 + 1);
    value_2 = *pointer_1;
    if ((value_2 & 1) != 0)
        value_3 = *((uint64 *)pointer_1 + 1);
    else
        value_3 = value_2 >> 1;
    memcmp_2 = memcmp();
    value_4 = memcmp_2 < 0;
    if (!memcmp_2)
        return value_3 < value_1;
    return value_4;
}

extern _UNKNOWN inside_4c454;

// Grows or shrinks a list of 4-byte items. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
uint64 vector_resize_u32(uint64 *pointer_1, uint64 arg_1) {
    uint64 value_1, result;

    value_1 = (int64)(pointer_1[1] - *pointer_1) >> 2;
    result = arg_1 - value_1;
    if (arg_1 > value_1)
        continue_at(inside_4c454);
    if (arg_1 < value_1) {
        result = *pointer_1 + 4 * arg_1;
        pointer_1[1] = result;
    }
    return result;
}

// Throws the vector length error for a list of 88-byte items.
int64 throw_vector_length_error_88b(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_array_88b(aVector, value_1);
}

// Checks the count and allocates an array of 88-byte items.
int64 allocate_array_88b(int64 arg_1, uint64 arg_2) {
    if (arg_2 < 0x2E8BA2E8BA2E8BBLL)
        return operator_new(88 * arg_2);
    throw_bad_array_new_length();
    return destroy_buffer_items_88b((uint64 *)arg_1);
}

// Throws the vector length error for a list of integers.
int64 throw_vector_length_error_int(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return vector_append_zero_u32((int64 *)aVector, value_1);
}

// Checks size and appends zeroed 4-byte items to a list, growing it. Careful: this C does not know where the
// original gets rdx from; the ELF uses the exact code.
int64 vector_append_zero_u32(int64 *pointer_1, uint64 arg_1) {
    int64 result, value_1, value_2, value_5, vector_append_zero_u32_2, value_7, value_9, value_10, value_11, value_14, value_15, i,
        value_17;
    uint64 value_3, value_4, value_6, value_13;
    int value_8, value_12, value_16;
    int *pointer_2;
    int *pointer_3;

    // Never set in the original either: leftovers of the registers.
    pointer_2 = 0;
    value_17 = 0;
    if (!(arg_1 >> 62))
        return operator_new(4 * arg_1);
    throw_bad_array_new_length();
    pointer_3 = pointer_2;
    value_1 = pointer_1[1];
    result = pointer_1[2];
    if ((result - value_1) >> 2 >= arg_1) {
        if (arg_1) {
            result = value_1 + 4 * arg_1;
            value_8 = *pointer_2;
            value_9 = 0;
            do {
                AT(uint32, value_1, value_9) = value_8;
                value_9 += 4;
            } while (4 * arg_1 != value_9);
            value_1 += 4 * arg_1;
        }
        pointer_1[1] = value_1;
    } else {
        value_2 = (value_1 - *pointer_1) >> 2;
        value_3 = value_2 + arg_1;
        value_4 = (value_2 + arg_1) >> 62;
        if ((value_2 + arg_1) >> 62) {
            throw_vector_length_error_int();
            return move_construct_font_record(pointer_1, value_4, value_17);
        } else {
            value_5 = result - *pointer_1;
            value_6 = value_5 >> 1;
            if (value_5 >> 1 <= value_3)
                value_6 = value_2 + arg_1;
            if ((uint64)value_5 >= 0x7FFFFFFFFFFFFFFCLL)
                value_6 = 0x3FFFFFFFFFFFFFFFLL;
            if (value_6) {
                vector_append_zero_u32_2 = vector_append_zero_u32(pointer_1 + 2, value_6);
            } else {
                vector_append_zero_u32_2 = 0;
                value_7 = 0;
            }
            value_10 = vector_append_zero_u32_2 + 4 * value_2;
            value_11 = value_10 + 4 * arg_1;
            value_12 = *pointer_3;
            value_13 = 4 * arg_1;
            value_14 = 0;
            do {
                AT(uint32, value_10, value_14) = value_12;
                value_14 += 4;
            } while (value_13 != value_14);
            result = vector_append_zero_u32_2 + 4 * value_7;
            value_15 = *pointer_1;
            for (i = pointer_1[1]; i != value_15; i -= 4) {
                value_16 = *(uint32 *)(i - 4);
                *(uint32 *)(value_10 - 4) = value_16;
                value_10 -= 4;
            }
            *pointer_1 = value_10;
            pointer_1[1] = value_11;
            pointer_1[2] = result;
            if (value_15)
                return operator_delete();
        }
    }
    return result;
}

// Throws the vector length error for a list of 112-byte items.
int64 throw_vector_length_error_112b(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_array_112b(aVector, value_1);
}

// Checks the count and allocates an array of 112-byte items.
int64 allocate_array_112b(int64 arg_1, uint64 arg_2) {
    if (arg_2 < 0x24924924924924ALL)
        return operator_new(112 * arg_2);
    throw_bad_array_new_length();
    return destroy_buffer_font_items((uint64 *)arg_1);
}

// Throws the vector length error for a list of 72-byte items.
int64 throw_vector_length_error_72b(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_array_72b(aVector, value_1);
}

// Checks the count and allocates an array of 72-byte items.
int64 allocate_array_72b(int64 arg_1, uint64 arg_2) {
    if (arg_2 < 0x38E38E38E38E38FLL)
        return operator_new(72 * arg_2);
    throw_bad_array_new_length();
    return throw_vector_length_error_28b();
}

// Throws the vector length error for a list of 28-byte items.
int64 throw_vector_length_error_28b(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_array_28b(aVector, value_1);
}

// Checks the count and allocates an array of 28-byte items.
int64 allocate_array_28b(int64 arg_1, uint64 arg_2) {
    if (arg_2 >= 0x924924924924925LL) {
        throw_bad_array_new_length();
        __debugbreak();
    }
    return operator_new(28 * arg_2);
}

// Allocates a list's storage for a number of 4-byte items. Careful: this C does not know where the original gets
// rdx from; the ELF uses the exact code.
int64 vector_allocate_u32(int64 *pointer_1, uint64 arg_1) {
    int64 u32_array, value_1, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_1 >> 62) {
        throw_vector_length_error_u32();
        __debugbreak();
    }
    u32_array = allocate_u32_array((int64)(pointer_1 + 2), arg_1);
    *pointer_1 = u32_array;
    pointer_1[1] = u32_array;
    result = u32_array + 4 * value_1;
    pointer_1[2] = result;
    return result;
}

// Throws the vector length error for a byte list.
int64 throw_vector_length_error_byte(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return vector_append_zero_bytes((int64 *)aVector, value_1);
}

// Extends a byte list with zeros, growing the buffer when needed.
int64 vector_append_zero_bytes(int64 *pointer_1, uint64 arg_1) {
    int64 value_1, result, value_2, value_3, value_6, operator_new_2, operator_new_3, value_8, operator_new_4, value_9, value_10;
    uint64 value_4, value_5;
    char value_7;
    uint8 *pointer_2;

    value_1 = pointer_1[1];
    result = pointer_1[2];
    if (result - value_1 >= arg_1) {
        if (arg_1) {
            result = memset();
            value_1 += arg_1;
        }
        pointer_1[1] = value_1;
    } else {
        value_2 = *pointer_1;
        value_3 = value_1 - *pointer_1;
        value_4 = arg_1 + value_3;
        if ((int64)(arg_1 + value_3) < 0) {
            throw_vector_length_error_byte();
            return relocate_records_64b_checked(pointer_1, arg_1);
        } else {
            value_5 = result - value_2;
            if (2 * value_5 > value_4)
                value_4 = 2 * value_5;
            value_6 = 0x7FFFFFFFFFFFFFFFLL;
            if (value_5 < 0x3FFFFFFFFFFFFFFFLL)
                value_6 = value_4;
            if (value_6) {
                value_9 = value_6;
                operator_new_2 = operator_new(value_6);
                value_6 = value_9;
            } else {
                operator_new_2 = 0;
            }
            operator_new_4 = operator_new_2;
            operator_new_3 = operator_new_2 + value_3;
            value_10 = operator_new_2 + value_6;
            value_8 = arg_1 + operator_new_3;
            memset();
            if (value_1 != value_2) {
                operator_new_3 = operator_new_4;
                pointer_2 = (uint8 *)(value_1 + operator_new_4 + ~value_2);
                do {
                    value_7 = *(uint8 *)--value_1;
                    *pointer_2-- = value_7;
                } while (value_1 != value_2);
                value_1 = *pointer_1;
            }
            result = value_10;
            *pointer_1 = operator_new_3;
            pointer_1[1] = value_8;
            pointer_1[2] = value_10;
            if (value_1)
                return operator_delete();
        }
    }
    return result;
}

// Throws the vector length error for a list of 64-byte items.
int64 throw_vector_length_error_64b(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_array_64b(aVector, value_1);
}

// Checks the count and allocates an array of 64-byte items.
int64 allocate_array_64b(int64 arg_1, uint64 arg_2) {
    if (arg_2 >> 58) {
        throw_bad_array_new_length();
        __debugbreak();
    }
    return operator_new(arg_2 << 6);
}

// Move-assigns one list into another, freeing the old one.
int64 move_assign_vector_in_sort(int64 *pointer_1, int64 arg_1) {
    int64 value_1, result;

    value_1 = *pointer_1;
    if (value_1) {
        pointer_1[1] = value_1;
        operator_delete();
        *(uint128 *)pointer_1 = 0;
        pointer_1[2] = 0;
    }
    *(uint128 *)pointer_1 = *(uint128 *)arg_1;
    result = AT(uint64, arg_1, 16);
    pointer_1[2] = result;
    *(uint128 *)arg_1 = 0;
    AT(uint64, arg_1, 16) = 0;
    return result;
}

// Move-assigns a list, releasing the previous contents.
int64 move_assign_vector(int64 *pointer_1, int64 arg_1) {
    int64 value_1, result;

    value_1 = *pointer_1;
    if (value_1) {
        pointer_1[1] = value_1;
        operator_delete();
        *(uint128 *)pointer_1 = 0;
        pointer_1[2] = 0;
    }
    *(uint128 *)pointer_1 = *(uint128 *)arg_1;
    result = AT(uint64, arg_1, 16);
    pointer_1[2] = result;
    *(uint128 *)arg_1 = 0;
    AT(uint64, arg_1, 16) = 0;
    return result;
}

// Grows or shrinks a list of 28-byte items.
uint64 vector_resize_28b(int64 *pointer_1, uint64 arg_1) {
    uint64 value_1, result, value_2, value_3, value_5, value_7, value_8;
    int64 value_4, value_6, value_9, array_28b_checked, value_10, value_11, value_12, value_13, savedregs;
    int128 wide_1;

    value_1 = 0x6DB6DB6DB6DB6DB7LL * ((pointer_1[1] - *pointer_1) >> 2);
    result = arg_1 - value_1;
    if (arg_1 <= value_1) {
        if (arg_1 < value_1) {
            result = 28 * arg_1;
            pointer_1[1] = 28 * arg_1 + *pointer_1;
        }
    } else {
        value_2 = arg_1 - value_1;
        savedregs = (int64)&savedregs;
        value_3 = result;
        value_4 = pointer_1[1];
        result = pointer_1[2];
        if (0x6DB6DB6DB6DB6DB7LL * ((int64)(result - value_4) >> 2) >= value_2) {
            if (value_2) {
                result = memset();
                value_4 += 28 * ((28 * value_2 - 28) / 0x1C) + 28;
            }
            pointer_1[1] = value_4;
        } else {
            value_5 = 0x924924924924924LL;
            value_6 = 0x6DB6DB6DB6DB6DB7LL * ((value_4 - *pointer_1) >> 2);
            value_7 = value_6 + value_3;
            if (value_6 + value_3 > 0x924924924924924LL) {
                throw_vector_length_error_28b_points();
                __debugbreak();
            }
            value_8 = 0x6DB6DB6DB6DB6DB7LL * ((int64)(result - *pointer_1) >> 2);
            if (2 * value_8 > value_7)
                value_7 = 2 * value_8;
            if (value_8 < 0x492492492492492LL)
                value_5 = value_7;
            if (value_5) {
                array_28b_checked = allocate_array_28b_checked((int64)(pointer_1 + 2), value_5);
            } else {
                array_28b_checked = 0;
                value_9 = 0;
            }
            value_10 = 27 * value_6 + array_28b_checked + value_6;
            value_11 = 27 * value_9 + value_9 + array_28b_checked;
            memset();
            value_12 = value_10 + 28 * ((28 * value_3 - 28) / 0x1C) + 28;
            result = *pointer_1;
            value_13 = pointer_1[1];
            if (value_13 != *pointer_1) {
                do {
                    wide_1 = *(uint128 *)(value_13 - 28);
                    *(uint128 *)(value_10 - 16) = *(uint128 *)(value_13 - 16);
                    *(uint128 *)(value_10 - 28) = wide_1;
                    value_10 -= 28;
                    value_13 -= 28;
                } while (value_13 != result);
                value_13 = *pointer_1;
            }
            *pointer_1 = value_10;
            pointer_1[1] = value_12;
            pointer_1[2] = value_11;
            if (value_13)
                return operator_delete();
        }
    }
    return result;
}

// Throws the vector length error when resizing a 28-byte list.
int64 throw_vector_length_error_28b_points(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_array_28b_checked(aVector, value_1);
}

// Checks the count and allocates 28-byte items for a list.
int64 allocate_array_28b_checked(int64 arg_1, uint64 arg_2) {
    if (arg_2 < 0x924924924924925LL)
        return operator_new(28 * arg_2);
    throw_bad_array_new_length();
    return get_temporary_sort_buffer(arg_1, arg_2);
}

// Allocates the largest temporary buffer it can for stable sorting.
int64 get_temporary_sort_buffer(int64 arg_1, int64 arg_2) {
    uint64 value_1;
    int64 value_2;
    bool value_3;

    *(uint128 *)arg_1 = 0;
    if (arg_2 <= 0) {
    LABEL_6:
        *(uint64 *)arg_1 = 0;
    } else {
        value_1 = 0x492492492492492LL;
        if (arg_2 < 0x492492492492492LL)
            value_1 = arg_2;
        while (1) {
            value_2 = ((int64 (*)(uint64, void *))inside_3ea8d)(28 * value_1, &runtime_data_186c48);
            if (value_2)
                break;
            value_3 = value_1 <= 1;
            value_1 >>= 1;
            if (value_3)
                goto LABEL_6;
        }
        *(uint64 *)arg_1 = value_2;
        AT(uint64, arg_1, 8) = value_1;
    }
    return arg_1;
}

// Rotates a range of 28-byte records and returns the new bounds.
char **rotate_record_range(char **pointer_1, char *text_1, char *text_2, char *text_3) {
    int64 value_1;
    char *rotate_records_general_2;
    uint8 buffer_1[28];
    uint8 buffer_2[28];

    if (text_1 == text_2) {
        *pointer_1 = text_3;
    LABEL_13:
        pointer_1[1] = text_3;
        return pointer_1;
    }
    if (text_2 != text_3) {
        if (text_1 + 28 == text_2) {
            *(uint128 *)&buffer_1[12] = AT(uint128, text_1, 12);
            *(uint128 *)buffer_1 = *(uint128 *)text_1;
            value_1 = text_3 - text_2;
            memmove();
            rotate_records_general_2 = &text_1[value_1];
            *(uint128 *)&text_1[value_1] = *(uint128 *)buffer_1;
            *(uint128 *)&text_1[value_1 + 12] = *(uint128 *)&buffer_1[12];
        } else if (text_2 + 28 == text_3) {
            rotate_records_general_2 = text_1 + 28;
            *(uint128 *)&buffer_2[12] = *((uint128 *)text_3 - 1);
            *(uint128 *)buffer_2 = *(uint128 *)(text_3 - 28);
            if (text_3 - 28 != text_1)
                memmove();
            AT(uint128, text_1, 12) = *(uint128 *)&buffer_2[12];
            *(uint128 *)text_1 = *(uint128 *)buffer_2;
        } else {
            rotate_records_general_2 = (char *)rotate_records_general(text_1, text_2, text_3);
        }
        *pointer_1 = rotate_records_general_2;
        goto LABEL_13;
    }
    *pointer_1 = text_1;
    pointer_1[1] = text_2;
    return pointer_1;
}

// Rotates 28-byte records by cycles or block swaps.
int64 rotate_records_general(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result, value_1, value_2, value_3, value_4, value_5, value_6, value_8, value_9, value_10, value_11, value_12, value_13;
    int128 wide_1, wide_2, wide_3, wide_4;
    bool value_7;
    uint128 *pointer_1;
    uint128 *pointer_2;
    uint8 buffer_1[28];
    uint8 buffer_2[28];

    result = arg_2;
    value_1 = arg_2 - arg_1;
    value_2 = 0x6DB6DB6DB6DB6DB7LL * (value_1 >> 2);
    value_3 = arg_3 - result;
    value_4 = 0x6DB6DB6DB6DB6DB7LL * ((arg_3 - result) >> 2);
    if (value_2 == value_4) {
        if (arg_1 != result && result != arg_3) {
            value_5 = arg_1 + 28;
            value_6 = result + 28;
            do {
                *(uint128 *)&buffer_1[12] = *(uint128 *)(value_5 - 16);
                *(uint128 *)buffer_1 = *(uint128 *)(value_5 - 28);
                wide_1 = *(uint128 *)(value_6 - 28);
                *(uint128 *)(value_5 - 16) = *(uint128 *)(value_6 - 16);
                *(uint128 *)(value_5 - 28) = wide_1;
                *(uint128 *)(value_6 - 16) = *(uint128 *)&buffer_1[12];
                *(uint128 *)(value_6 - 28) = *(uint128 *)buffer_1;
                if (value_5 == result)
                    break;
                value_5 += 28;
                value_7 = value_6 == arg_3;
                value_6 += 28;
            } while (!value_7);
        }
    } else {
        value_8 = 0x6DB6DB6DB6DB6DB7LL * (value_1 >> 2);
        do {
            value_9 = value_8;
            value_8 = value_4;
            value_4 = value_9 % value_4;
        } while (value_4);
        value_10 = 27 * value_8 + arg_1 + value_8;
        do {
            wide_2 = *(uint128 *)(value_10 - 28);
            wide_3 = *(uint128 *)(value_10 - 16);
            value_11 = value_10 + value_1 - 28;
            value_10 -= 28;
            *(uint128 *)&buffer_2[12] = wide_3;
            *(uint128 *)buffer_2 = wide_2;
            pointer_1 = (uint128 *)value_10;
            do {
                pointer_2 = (uint128 *)value_11;
                value_12 = 0x6DB6DB6DB6DB6DB7LL * ((arg_3 - value_11) >> 2);
                value_13 = value_11 + 4 * (value_1 >> 2);
                value_11 = arg_1 + 28 * (value_2 - value_12);
                wide_4 = *pointer_2;
                *(uint128 *)((char *)pointer_1 + 12) = *(uint128 *)((char *)pointer_2 + 12);
                *pointer_1 = wide_4;
                if (value_2 < value_12)
                    value_11 = value_13;
                pointer_1 = pointer_2;
            } while (value_11 != value_10);
            *(uint128 *)((char *)pointer_2 + 12) = *(uint128 *)&buffer_2[12];
            *pointer_2 = *(uint128 *)buffer_2;
        } while (value_10 != arg_1);
        return value_3 + arg_1;
    }
    return result;
}

// Throws the vector length error for a list of 56-byte items.
int64 throw_vector_length_error_56b(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_array_56b(aVector, value_1);
}

// Checks the count and allocates an array of 56-byte items.
int64 allocate_array_56b(int64 arg_1, uint64 arg_2) {
    if (arg_2 < 0x492492492492493LL)
        return operator_new(56 * arg_2);
    throw_bad_array_new_length();
    return destroy_buffer_items_56b((uint64 *)arg_1);
}

// Fills a list with a number of copies of one value. Careful: this C does not know where the original gets
// xmm1_8, xmm2_8, xmm3_8, xmm4_8 from; the ELF uses the exact code.
uint64 vector_assign_u32_value(int64 *pointer_1, uint64 arg_1, int *pointer_2) {
    double amount_1, amount_2, amount_3, amount_4, amount_5;
    int64 value_1, value_2, value_4, value_7, i, value_14;
    uint64 value_3, result, value_6, value_8, value_9, value_11, value_13, value_15, value_17;
    int value_5, value_10, value_12;
    uint32 value_16;
    int64 *pointer_3;

    // Never set in the original either: leftovers of the registers.
    amount_2 = 0;
    amount_3 = 0;
    amount_4 = 0;
    value_15 = 0;
    value_16 = 0;
    value_17 = 0;
    pointer_3 = 0;
    amount_5 = 0;
    value_1 = *pointer_1;
    value_2 = pointer_1[2];
    if ((value_2 - value_1) >> 2 < arg_1) {
        if (value_1) {
            pointer_1[1] = value_1;
            operator_delete();
            amount_1 = 0.0;
            *(uint128 *)pointer_1 = 0;
            pointer_1[2] = 0;
            value_2 = 0;
        }
        if (arg_1 >> 62) {
            throw_vector_length_error_u32();
            return rasterize_edges_coverage(pointer_1, (const double *)arg_1, value_15, value_16, value_17, pointer_3, amount_1, amount_2,
                                            amount_3, amount_4, amount_5);
        }
        value_3 = value_2 >> 1;
        if (value_2 >> 1 <= arg_1)
            value_3 = arg_1;
        if ((uint64)value_2 >= 0x7FFFFFFFFFFFFFFCLL)
            value_3 = 0x3FFFFFFFFFFFFFFFLL;
        vector_allocate_u32(pointer_1, value_3);
        value_4 = pointer_1[1];
        result = value_4 + 4 * arg_1;
        value_5 = *pointer_2;
        value_6 = 4 * arg_1;
        value_7 = 0;
        do {
            AT(uint32, value_4, value_7) = value_5;
            value_7 += 4;
        } while (value_6 != value_7);
        goto LABEL_22;
    }
    result = pointer_1[1];
    value_8 = (int64)(result - value_1) >> 2;
    value_9 = arg_1;
    if (value_8 < arg_1)
        value_9 = (pointer_1[1] - value_1) >> 2;
    if (value_9) {
        value_10 = *pointer_2;
        for (i = 0; i != value_9; ++i)
            *(uint32 *)(value_1 + 4 * i) = value_10;
    }
    if (arg_1 <= value_8) {
        result = value_1 + 4 * arg_1;
    LABEL_22:
        pointer_1[1] = result;
        return result;
    }
    value_11 = result + 4 * (arg_1 - value_8);
    value_12 = *pointer_2;
    value_13 = 4 * arg_1 - 4 * value_8;
    value_14 = 0;
    do {
        AT(uint32, result, value_14) = value_12;
        value_14 += 4;
    } while (value_13 != value_14);
    pointer_1[1] = value_11;
    return result;
}

// Throws the vector length error for a list of 20-byte items.
int64 throw_vector_length_error_20b(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_array_20b(aVector, value_1);
}

// Checks the count and allocates an array of 20-byte items. Careful: this C does not know where the original
// gets xmm0_8 from; the ELF uses the exact code.
int64 allocate_array_20b(int64 arg_1, uint64 arg_2) {
    double amount_1;
    int *pointer_1;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    pointer_1 = 0;
    if (arg_2 < 0xCCCCCCCCCCCCCCDLL)
        return operator_new(20 * arg_2);
    throw_bad_array_new_length();
    return vector_assign_int_value((int64 *)arg_1, arg_2, pointer_1, amount_1);
}

// Fills a list with a number of copies of one integer.
uint64 vector_assign_int_value(int64 *pointer_1, uint64 arg_1, int *pointer_2, double amount_1) {
    int64 value_1, value_2, value_4, value_7, i, value_14;
    uint64 value_3, result, value_6, value_8, value_9, value_11, value_13;
    int value_5, value_10, value_12;

    value_1 = *pointer_1;
    value_2 = pointer_1[2];
    if ((value_2 - value_1) >> 2 < arg_1) {
        if (value_1) {
            pointer_1[1] = value_1;
            operator_delete();
            *(uint128 *)pointer_1 = 0;
            pointer_1[2] = 0;
            value_2 = 0;
        }
        if (arg_1 >> 62) {
            throw_vector_length_error_int();
            __debugbreak();
        }
        value_3 = value_2 >> 1;
        if (value_2 >> 1 <= arg_1)
            value_3 = arg_1;
        if ((uint64)value_2 >= 0x7FFFFFFFFFFFFFFCLL)
            value_3 = 0x3FFFFFFFFFFFFFFFLL;
        vector_allocate_int(pointer_1, value_3);
        value_4 = pointer_1[1];
        result = value_4 + 4 * arg_1;
        value_5 = *pointer_2;
        value_6 = 4 * arg_1;
        value_7 = 0;
        do {
            AT(uint32, value_4, value_7) = value_5;
            value_7 += 4;
        } while (value_6 != value_7);
        goto LABEL_22;
    }
    result = pointer_1[1];
    value_8 = (int64)(result - value_1) >> 2;
    value_9 = arg_1;
    if (value_8 < arg_1)
        value_9 = (pointer_1[1] - value_1) >> 2;
    if (value_9) {
        value_10 = *pointer_2;
        for (i = 0; i != value_9; ++i)
            *(uint32 *)(value_1 + 4 * i) = value_10;
    }
    if (arg_1 <= value_8) {
        result = value_1 + 4 * arg_1;
    LABEL_22:
        pointer_1[1] = result;
        return result;
    }
    value_11 = result + 4 * (arg_1 - value_8);
    value_12 = *pointer_2;
    value_13 = 4 * arg_1 - 4 * value_8;
    value_14 = 0;
    do {
        AT(uint32, result, value_14) = value_12;
        value_14 += 4;
    } while (value_13 != value_14);
    pointer_1[1] = value_11;
    return result;
}

// Allocates a list's storage for a number of integers. Careful: this C does not know where the original gets rdx
// from; the ELF uses the exact code.
int64 vector_allocate_int(int64 *pointer_1, uint64 arg_1) {
    int64 vector_append_zero_u32_2, value_1, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_1 >> 62) {
        throw_vector_length_error_int();
        __debugbreak();
    }
    vector_append_zero_u32_2 = vector_append_zero_u32(pointer_1 + 2, arg_1);
    *pointer_1 = vector_append_zero_u32_2;
    pointer_1[1] = vector_append_zero_u32_2;
    result = vector_append_zero_u32_2 + 4 * value_1;
    pointer_1[2] = result;
    return result;
}

// Throws the vector length error for a list of edge crossings.
int64 throw_vector_length_error_edges(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_edge_array(aVector, value_1);
}

// Checks the count and allocates 8-byte crossing items. Careful: this C does not know where the original gets
// xmm0_8 from; the ELF uses the exact code.
int64 allocate_edge_array(int64 arg_1, uint64 arg_2) {
    double amount_1;
    int64 value_1, value_2;
    int value_3;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (!(arg_2 >> 61))
        return operator_new(8 * arg_2);
    throw_bad_array_new_length();
    return sort_edge_crossings(arg_1, arg_2, value_1, value_2, value_3, amount_1);
}

// Empty function.
void nullsub_3(void) {
    ;
}

// Throws the vector length error for a list of points.
int64 throw_vector_length_error_points(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_point_array(aVector, value_1);
}

// Checks the count and allocates 8-byte point items.
int64 allocate_point_array(int64 arg_1, uint64 arg_2) {
    if (!(arg_2 >> 61))
        return operator_new(8 * arg_2);
    throw_bad_array_new_length();
    return throw_vector_length_error_glyphs();
}

// Throws the vector length error while laying out glyphs.
int64 throw_vector_length_error_glyphs(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_glyph_run_array(aVector, value_1);
}

// Checks the count and allocates 8-byte items.
int64 allocate_glyph_run_array(int64 arg_1, uint64 arg_2) {
    if (!(arg_2 >> 61))
        return operator_new(8 * arg_2);
    throw_bad_array_new_length();
    return get_temporary_index_buffer(arg_1, arg_2);
}

// Allocates the largest temporary buffer it can for stable sorting of indexes.
int64 get_temporary_index_buffer(int64 arg_1, int64 arg_2) {
    uint64 value_1;
    int64 value_2;
    bool value_3;

    *(uint128 *)arg_1 = 0;
    if (arg_2 <= 0) {
    LABEL_6:
        *(uint64 *)arg_1 = 0;
    } else {
        value_1 = 0x1FFFFFFFFFFFFFFFLL;
        if (arg_2 < 0x1FFFFFFFFFFFFFFFLL)
            value_1 = arg_2;
        while (1) {
            value_2 = ((int64 (*)(uint64, void *))inside_3ea8d)(4 * value_1, &runtime_data_186c48);
            if (value_2)
                break;
            value_3 = value_1 <= 1;
            value_1 >>= 1;
            if (value_3)
                goto LABEL_6;
        }
        *(uint64 *)arg_1 = value_2;
        AT(uint64, arg_1, 8) = value_1;
    }
    return arg_1;
}

// Rotates a range of 32-bit indexes and returns the new bounds.
char **rotate_index_range(char **pointer_1, char *text_1, char *text_2, char *text_3) {
    int64 value_1;
    int value_2, value_3;
    char *rotate_indexes_general_2;

    if (text_1 == text_2) {
        *pointer_1 = text_3;
    LABEL_13:
        pointer_1[1] = text_3;
        return pointer_1;
    }
    if (text_2 != text_3) {
        if (text_1 + 4 == text_2) {
            value_3 = *(uint32 *)text_1;
            value_1 = text_3 - text_2;
            memmove();
            rotate_indexes_general_2 = &text_1[value_1];
            *(uint32 *)&text_1[value_1] = value_3;
        } else if (text_2 + 4 == text_3) {
            rotate_indexes_general_2 = text_1 + 4;
            value_2 = *((uint32 *)text_3 - 1);
            if (text_3 - 4 != text_1)
                memmove();
            *(uint32 *)text_1 = value_2;
        } else {
            rotate_indexes_general_2 = rotate_indexes_general(text_1, text_2, text_3);
        }
        *pointer_1 = rotate_indexes_general_2;
        goto LABEL_13;
    }
    *pointer_1 = text_1;
    pointer_1[1] = text_2;
    return pointer_1;
}

// Rotates 32-bit indexes by cycles.
char *rotate_indexes_general(char *text_1, char *text_2, char *text_3) {
    int64 value_1, value_3, value_4;
    int64 value_2, value_7, value_8, value_10, value_11;
    int value_5, value_9;
    bool value_6, value_12;
    char *result;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;

    result = text_2;
    value_1 = text_2 - text_1;
    value_2 = value_1 >> 2;
    value_3 = text_3 - result;
    value_4 = (text_3 - result) >> 2;
    if (value_1 >> 2 == value_4) {
        if (text_1 != result && result != text_3) {
            text_4 = text_1 + 4;
            text_5 = result + 4;
            do {
                value_5 = *((uint32 *)text_4 - 1);
                *((uint32 *)text_4 - 1) = *((uint32 *)text_5 - 1);
                *((uint32 *)text_5 - 1) = value_5;
                if (text_4 == result)
                    break;
                text_4 += 4;
                value_6 = text_5 == text_3;
                text_5 += 4;
            } while (!value_6);
        }
    } else {
        value_7 = value_1 >> 2;
        do {
            value_8 = value_7;
            value_7 = value_4;
            value_4 = value_8 % value_4;
        } while (value_4);
        text_6 = &text_1[4 * value_7];
        do {
            value_9 = *((uint32 *)text_6 - 1);
            value_10 = (int64)&text_6[value_1 - 4];
            text_6 -= 4;
            text_7 = text_6;
            do {
                text_8 = (char *)value_10;
                *(uint32 *)text_7 = *(uint32 *)value_10;
                value_11 = (int64)&text_3[-value_10] >> 2;
                value_12 = value_2 < value_11;
                value_10 = (int64)&text_1[4 * (value_2 - value_11)];
                if (value_12)
                    value_10 = (int64)&text_8[4 * value_2];
                text_7 = text_8;
            } while ((char *)value_10 != text_6);
            *(uint32 *)text_8 = value_9;
        } while (text_6 != text_1);
        return &text_1[value_3];
    }
    return result;
}

// Grows the capacity of a byte vector.
uint64 reserve_byte_vector(uint64 *pointer_1, int64 arg_1) {
    uint64 value_1, result, value_2, value_3, value_4, value_5;
    char value_6;
    uint8 *pointer_2;

    value_1 = *pointer_1;
    result = pointer_1[2] - *pointer_1;
    if (result < arg_1) {
        if (arg_1 < 0) {
            throw_vector_length_error_byte();
            __debugbreak();
        }
        value_2 = pointer_1[1];
        result = operator_new(arg_1);
        value_3 = result + arg_1;
        value_4 = result + value_2 - value_1;
        value_5 = value_4;
        if (value_2 != value_1) {
            pointer_2 = (uint8 *)(~value_1 + value_2 + result);
            do {
                value_6 = *(uint8 *)--value_2;
                *pointer_2-- = value_6;
            } while (value_2 != value_1);
            value_5 = result;
        }
        *pointer_1 = value_5;
        pointer_1[1] = value_4;
        pointer_1[2] = value_3;
        if (value_1)
            return operator_delete();
    }
    return result;
}

// Raises the vector length error.
int64 throw_vector_length_error(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_vector_of_16(aVector, value_1);
}

// Allocates room for vector elements of 16 bytes.
int64 allocate_vector_of_16(int64 arg_1, uint64 arg_2) {
    if (arg_2 >> 60) {
        throw_bad_array_new_length();
        __debugbreak();
    }
    return operator_new(16 * arg_2);
}

// Probably: passes the text vector on to the heap push routine.
int64 push_heap_with_vector_name(void) {
    int64 value_1, value_2, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    throw_length_error(aVector);
    push_heap_of_nodes(aVector, value_1, value_2);
    return result;
}

// Sifts a new 16-byte element up a heap.
void push_heap_of_nodes(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint64 value_1, value_2, value_4, value_5, value_10, value_12;
    int64 value_3, value_8, value_9, value_11;
    int value_6, value_7, value_13;

    if (arg_3 >= 2) {
        value_1 = arg_3 - 2;
        value_2 = value_1 >> 1;
        value_3 = 16 * (value_1 >> 1);
        value_4 = *(uint64 *)(arg_2 - 16);
        value_5 = AT(uint64, arg_1, value_3);
        if (value_4 >= value_5) {
            if (value_4 > value_5)
                return;
            value_6 = *(uint32 *)(arg_2 - 8);
            value_7 = *(uint32 *)(arg_1 + value_3 + 8);
            if (value_6 >= value_7)
                return;
        } else {
            value_6 = *(uint32 *)(arg_2 - 8);
            value_7 = *(uint32 *)(arg_1 + value_3 + 8);
        }
        value_8 = arg_1 + value_3;
        *(uint64 *)(arg_2 - 16) = value_5;
        *(uint32 *)(arg_2 - 8) = value_7;
        if (value_1 >= 2) {
            while (1) {
                value_10 = value_2 - 1;
                value_2 = (value_2 - 1) >> 1;
                value_11 = 16 * value_2;
                value_12 = *(uint64 *)(arg_1 + 16 * value_2);
                if (value_4 >= value_12) {
                    if (value_4 > value_12)
                        break;
                    value_13 = *(uint32 *)(arg_1 + value_11 + 8);
                    if (value_6 >= value_13)
                        break;
                } else {
                    value_13 = *(uint32 *)(arg_1 + value_11 + 8);
                }
                value_9 = arg_1 + value_11;
                *(uint64 *)value_8 = value_12;
                AT(uint32, value_8, 8) = value_13;
                value_8 = value_9;
                if (value_10 <= 1)
                    goto LABEL_11;
            }
        }
        value_9 = value_8;
    LABEL_11:
        *(uint64 *)value_9 = value_4;
        AT(uint32, value_9, 8) = value_6;
    }
}

// Raises the vector length error for 8-byte elements.
int64 throw_vector_length_error_8(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_vector_of_8(aVector, value_1);
}

// Allocates room for 8-byte vector elements.
int64 allocate_vector_of_8(int64 arg_1, uint64 arg_2) {
    int64 value_1, value_2;
    int value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (!(arg_2 >> 61))
        return operator_new(8 * arg_2);
    throw_bad_array_new_length();
    return sort_pairs_introsort((char *)arg_1, (char *)arg_2, value_1, value_2, value_3);
}

// Sorts an array of integer pairs.
uint64 sort_pairs_introsort(char *text_1, char *text_2, int64 arg_1, int64 arg_2, int arg_3) {
    int64 value_1, value_3, value_4, value_8;
    uint64 result, value_2;
    uint32 value_5, value_6;
    char value_7;
    int value_9;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;
    char *text_3;
    char *text_4;
    char *text_5;
    uint32 *pointer_5;
    uint32 *pointer_6;
    uint32 *pointer_7;

    value_9 = arg_3;
LABEL_2:
    pointer_7 = (uint32 *)(text_2 - 8);
    pointer_5 = (uint32 *)(text_2 - 16);
    pointer_6 = (uint32 *)(text_2 - 24);
    value_1 = 1 - arg_2;
    text_5 = text_2;
    while (2) {
        result = (text_2 - text_1) >> 3;
        switch (result) {
        case 0uLL:
        case 1uLL:
            return result;
        case 2uLL:
            result = *((uint32 *)text_2 - 2);
            value_6 = *(uint32 *)text_1;
            if ((uint32)result < *(uint32 *)text_1 || (uint32)result <= value_6 && *((uint32 *)text_2 - 1) < *((uint32 *)text_1 + 1)) {
                *(uint32 *)text_1 = result;
                *((uint32 *)text_2 - 2) = value_6;
                result = *((uint32 *)text_1 + 1);
                *((uint32 *)text_1 + 1) = *((uint32 *)text_2 - 1);
                *((uint32 *)text_2 - 1) = result;
            }
            return result;
        case 3uLL:
            return sort_three_pairs((uint32 *)text_1, (uint32 *)text_1 + 2, pointer_7);
        case 4uLL:
            return sort_four_pairs((uint32 *)text_1, (uint32 *)text_1 + 2, (uint32 *)text_1 + 4, pointer_7, arg_1);
        case 5uLL:
            return sort_five_pairs((uint32 *)text_1, (uint32 *)text_1 + 2, (uint32 *)text_1 + 4, (uint32 *)text_1 + 6, pointer_7, arg_1);
        default:
            if ((int64)result <= 23) {
                if ((value_9 & 1) != 0)
                    return insertion_sort_pairs_guarded(text_1, text_2);
                else
                    return insertion_sort_unguarded_check(text_1, text_2);
            } else {
                if (value_1 != 1) {
                    value_8 = value_1;
                    value_2 = result >> 1;
                    pointer_1 = (uint32 *)&text_1[8 * (result >> 1)];
                    if (result < 0x81) {
                        sort_three_pairs((uint32 *)&text_1[8 * (result >> 1)], (uint32 *)text_1, pointer_7);
                    } else {
                        sort_three_pairs((uint32 *)text_1, (uint32 *)&text_1[8 * (result >> 1)], pointer_7);
                        pointer_2 = (uint32 *)&text_1[8 * value_2 - 8];
                        sort_three_pairs((uint32 *)text_1 + 2, pointer_2, pointer_5);
                        pointer_3 = (uint32 *)&text_1[8 * value_2 + 8];
                        sort_three_pairs((uint32 *)text_1 + 4, pointer_3, pointer_6);
                        pointer_4 = pointer_2;
                        text_2 = text_5;
                        sort_three_pairs(pointer_4, pointer_1, pointer_3);
                        value_3 = *(uint64 *)text_1;
                        *(uint64 *)text_1 = *((uint64 *)pointer_3 - 1);
                        *((uint64 *)pointer_3 - 1) = value_3;
                    }
                    value_4 = value_8;
                    if ((value_9 & 1) == 0) {
                        value_5 = *((uint32 *)text_1 - 2);
                        if (value_5 >= *(uint32 *)text_1 &&
                            (value_5 > *(uint32 *)text_1 || *((uint32 *)text_1 - 1) >= *((uint32 *)text_1 + 1))) {
                            text_1 = (char *)partition_pairs_equal_left((uint32 *)text_1, (uint32 *)text_2);
                            value_1 = value_4 + 1;
                            continue;
                        }
                    }
                    partition_pairs_equal_right(&text_4, (uint32 *)text_1, (uint32 *)text_2);
                    text_3 = text_4;
                    arg_2 = -value_4;
                    if (value_7) {
                        LOW8(value_8) = try_insertion_sort_pairs((uint32 *)text_1, (uint32 *)text_4, arg_1);
                        pointer_7 = (uint32 *)(text_3 + 8);
                        result = try_insertion_sort_pairs((uint32 *)text_3 + 2, (uint32 *)text_2, arg_1);
                        if ((uint8)result) {
                            if ((uint8)value_8)
                                return result;
                        LABEL_21:
                            text_2 = text_3;
                            goto LABEL_2;
                        }
                        if ((uint8)value_8) {
                            text_3 = text_2;
                            text_1 = (char *)pointer_7;
                            goto LABEL_21;
                        }
                    }
                    sort_pairs_introsort(text_1, text_3, arg_1, arg_2, value_9 & 1);
                    text_1 = text_3 + 8;
                    value_9 = 0;
                    text_3 = text_2;
                    goto LABEL_21;
                }
                if (text_1 != text_2)
                    return heap_sort_range_check(text_1, text_2, text_2);
            }
            return result;
        }
    }
}

extern _UNKNOWN inside_61190;

// Skips ranges under two elements, else runs the insertion sort. Careful: it goes on inside of another function,
// and this C does not show what it hands over; the ELF uses the exact code.
int64 insertion_sort_pairs_guarded(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (arg_1 == arg_2 || arg_1 + 8 == arg_2)
        continue_at(inside_61190);
    return insertion_sort_pairs((uint32 *)arg_1, (uint32 *)arg_2, value_1, value_2, (uint32 *)(arg_1 + 8));
}

// Sorts a short range of integer pairs by insertion.
int64 insertion_sort_pairs(uint32 *pointer_1, uint32 *pointer_2, int64 arg_1, int64 arg_2, uint32 *pointer_3) {
    int64 result, value_3, value_4;
    uint32 value_1, value_2, value_5;
    int value_6;
    uint32 *pointer_4;
    uint32 *pointer_5;
    uint32 *pointer_6;

    result = 0;
    pointer_4 = pointer_1;
    do {
        pointer_5 = pointer_4;
        pointer_4 = pointer_3;
        value_1 = *pointer_5;
        value_2 = pointer_5[2];
        if (value_2 >= *pointer_5 && (value_2 > value_1 || (int)pointer_5[3] >= (int)pointer_5[1]))
            goto LABEL_17;
        value_3 = *((uint64 *)pointer_5 + 1);
        pointer_5[2] = value_1;
        pointer_4[1] = pointer_5[1];
        pointer_6 = pointer_1;
        if (pointer_5 == pointer_1)
            goto LABEL_16;
        value_4 = result;
        while (1) {
            value_5 = *(uint32 *)((char *)pointer_1 + value_4 - 8);
            if (value_5 > (uint32)value_3) {
                value_6 = *(uint32 *)((char *)pointer_1 + value_4 - 4);
                goto LABEL_9;
            }
            if (value_5 < (uint32)value_3) {
                pointer_6 = pointer_5;
                goto LABEL_16;
            }
            value_6 = *(uint32 *)((char *)pointer_1 + value_4 - 4);
            if (value_6 <= HIGH_INT32(value_3))
                break;
        LABEL_9:
            pointer_5 -= 2;
            *(uint32 *)((char *)pointer_1 + value_4) = value_5;
            *(uint32 *)((char *)pointer_1 + value_4 + 4) = value_6;
            value_4 -= 8;
            if (!value_4) {
                pointer_6 = pointer_1;
                goto LABEL_16;
            }
        }
        pointer_6 = (uint32 *)((char *)pointer_1 + value_4);
    LABEL_16:
        *(uint64 *)pointer_6 = value_3;
    LABEL_17:
        pointer_3 = pointer_4 + 2;
        result += 8;
    } while (pointer_4 + 2 != pointer_2);
    return result;
}

extern _UNKNOWN inside_611f9;

// Skips ranges under two elements, else runs the unguarded insertion sort. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 insertion_sort_unguarded_check(int64 arg_1, int64 arg_2) {
    if (arg_1 == arg_2 || arg_1 + 8 == arg_2)
        continue_at(inside_611f9);
    return (int64)insertion_sort_pairs_unguarded((uint64 *)arg_1, (uint64 *)arg_2);
}

// Insertion sort of pairs without a lower bound check.
uint64 *insertion_sort_pairs_unguarded(uint64 *pointer_1, uint64 *pointer_2) {
    uint32 value_1, value_2;
    int64 value_3, value_4;
    uint64 *result;
    uint32 *pointer_3;
    uint32 *pointer_4;

    do {
        pointer_3 = (uint32 *)pointer_1;
        pointer_1 = result;
        value_1 = *pointer_3;
        value_2 = pointer_3[2];
        if (value_2 < *pointer_3 || value_2 <= value_1 && (int)pointer_3[3] < (int)pointer_3[1]) {
            value_3 = *pointer_1;
            value_4 = HIGH32(*pointer_1);
            do {
                do {
                    pointer_4 = pointer_3;
                    pointer_3[2] = value_1;
                    value_1 = *(pointer_3 - 2);
                    pointer_3[3] = pointer_3[1];
                    pointer_3 -= 2;
                } while (value_1 > (uint32)value_3);
            } while (value_1 >= (uint32)value_3 && (int)*(pointer_4 - 1) > (int)value_4);
            *pointer_4 = value_3;
            pointer_4[1] = value_4;
        }
        result = pointer_1 + 1;
    } while (pointer_1 + 1 != pointer_2);
    return result;
}

// Puts three integer pairs in order.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/runtime.s.
int64 sort_three_pairs(uint32 *pointer_1, uint32 *pointer_2, uint32 *pointer_3) {
    uint32 value_1, value_2, value_3, value_4, value_5, value_7, value_9, value_10;
    int64 value_6, result;
    int value_8;
    uint32 *pointer_4;
    int *pointer_5;
    int *pointer_6;

    value_1 = *pointer_2;
    value_2 = *pointer_1;
    if (*pointer_2 < *pointer_1 || value_1 <= value_2 && (int)pointer_2[1] < (int)pointer_1[1]) {
        value_3 = *pointer_3;
        if (*pointer_3 < value_1 || value_3 <= value_1 && (int)pointer_3[1] < (int)pointer_2[1]) {
            *pointer_1 = value_3;
            *pointer_3 = value_2;
            pointer_4 = pointer_1 + 1;
            pointer_5 = (int *)(pointer_3 + 1);
        } else {
            *pointer_1 = value_1;
            *pointer_2 = value_2;
            value_8 = pointer_1[1];
            pointer_1[1] = pointer_2[1];
            pointer_2[1] = value_8;
            value_9 = *pointer_3;
            value_10 = *pointer_2;
            if (*pointer_3 >= *pointer_2 && (value_9 > value_10 || (int)pointer_3[1] >= value_8))
                goto LABEL_22;
            *pointer_2++ = value_9;
            *pointer_3 = value_10;
            pointer_5 = (int *)(pointer_3 + 1);
            pointer_4 = pointer_2;
        }
        swap_two_integers((int *)pointer_4, pointer_2, pointer_5, pointer_5);
    } else {
        value_4 = *pointer_3;
        if (*pointer_3 >= value_1 && (value_1 < value_4 || (int)pointer_3[1] >= (int)pointer_2[1]))
            goto LABEL_22;
        *pointer_2 = value_4;
        *pointer_3 = value_1;
        pointer_6 = (int *)(pointer_2 + 1);
        value_5 = pointer_2[1];
        pointer_2[1] = pointer_3[1];
        pointer_3[1] = value_5;
        value_6 = *pointer_2;
        value_7 = *pointer_1;
        if ((uint32)value_6 >= *pointer_1 && ((uint32)value_6 > value_7 || *pointer_6 >= (int)pointer_1[1]))
        LABEL_22:
            JUMPOUT(0x612AD);
        *pointer_1 = value_6;
        *pointer_2 = value_7;
        swap_two_integers((int *)pointer_1 + 1, pointer_2, value_6, pointer_6);
    }
    return result;
}
#endif

// Swaps two integers.
void swap_two_integers(int *pointer_1, int64 arg_1, int64 arg_2, int *pointer_2) {
    int value_1;

    value_1 = *pointer_1;
    *pointer_1 = *pointer_2;
    *pointer_2 = value_1;
}

// Partitions pairs around the first element, equal ones to the left.
uint32 *partition_pairs_equal_left(uint32 *pointer_1, uint32 *pointer_2) {
    int64 value_1, value_2;
    uint32 value_3, value_4, value_5, value_6, value_7;
    uint32 *result;

    value_1 = *(uint64 *)pointer_1;
    value_2 = HIGH32(*(uint64 *)pointer_1);
    value_3 = *(pointer_2 - 2);
    if (value_3 > (uint32) * (uint64 *)pointer_1 || value_3 >= (uint32) * (uint64 *)pointer_1 && (int)*(pointer_2 - 1) > (int)value_2) {
        result = pointer_1 + 2;
        value_4 = pointer_1[2];
        while (value_4 <= (uint32)value_1 && (value_4 < (uint32)value_1 || (int)result[1] <= (int)value_2)) {
            value_4 = result[2];
            result += 2;
        }
    } else {
        for (result = pointer_1 + 2;
             result < pointer_2 && *result <= (uint32)value_1 && (*result < (uint32)value_1 || (int)result[1] <= (int)value_2); result += 2)
            ;
    }
    if (result < pointer_2) {
        while (1) {
            pointer_2 -= 2;
            if (value_3 <= (uint32)value_1 && (value_3 < (uint32)value_1 || (int)pointer_2[1] <= (int)value_2))
                break;
            value_3 = *(pointer_2 - 2);
        }
    }
    if (result < pointer_2) {
        value_5 = *result;
        value_6 = *pointer_2;
        do {
            *result = value_6;
            *pointer_2 = value_5;
            value_7 = result[1];
            result[1] = pointer_2[1];
            pointer_2[1] = value_7;
            do {
                value_5 = result[2];
                result += 2;
            } while (value_5 <= (uint32)value_1 && (value_5 < (uint32)value_1 || (int)result[1] <= (int)value_2));
            do {
                do {
                    pointer_2 -= 2;
                    value_6 = *pointer_2;
                } while (*pointer_2 > (uint32)value_1);
            } while (value_6 >= (uint32)value_1 && (int)pointer_2[1] > (int)value_2);
        } while (result < pointer_2);
    }
    if (result - 2 != pointer_1) {
        *pointer_1 = *(result - 2);
        pointer_1[1] = *(result - 1);
    }
    *(result - 2) = value_1;
    *(result - 1) = value_2;
    return result;
}

// Partitions pairs around a pivot and tells whether they were already in order.
int64 partition_pairs_equal_right(int64 arg_1, uint32 *pointer_1, uint32 *pointer_2) {
    int64 result, value_1, value_2, i;
    uint32 value_3, value_4, value_5, value_6, value_7;
    uint32 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;

    result = arg_1;
    value_1 = *(uint64 *)pointer_1;
    value_2 = HIGH32(*(uint64 *)pointer_1);
    for (i = 2;; i += 2) {
        value_3 = pointer_1[i];
        if (value_3 >= (uint32)value_1 && (value_3 > (uint32)value_1 || (int)pointer_1[i + 1] >= (int)value_2))
            break;
    }
    pointer_3 = &pointer_1[i];
    if (i == 2) {
        do {
            if (pointer_3 >= pointer_2)
                break;
            value_5 = *(pointer_2 - 2);
            pointer_2 -= 2;
            if (value_5 < (uint32)value_1)
                break;
        } while (value_5 > (uint32)value_1 || (int)pointer_2[1] >= (int)value_2);
    } else {
        do {
            value_4 = *(pointer_2 - 2);
            pointer_2 -= 2;
        } while (value_4 >= (uint32)value_1 && (value_4 > (uint32)value_1 || (int)pointer_2[1] >= (int)value_2));
    }
    pointer_4 = pointer_3;
    if (pointer_3 < pointer_2) {
        value_6 = *pointer_2;
        pointer_4 = pointer_3;
        pointer_5 = pointer_2;
        do {
            *pointer_4 = value_6;
            *pointer_5 = value_3;
            value_7 = pointer_4[1];
            pointer_4[1] = pointer_5[1];
            pointer_5[1] = value_7;
            do {
                do {
                    pointer_4 += 2;
                    value_3 = *pointer_4;
                } while (*pointer_4 < (uint32)value_1);
            } while (value_3 <= (uint32)value_1 && (int)pointer_4[1] < (int)value_2);
            do {
                value_6 = *(pointer_5 - 2);
                pointer_5 -= 2;
            } while (value_6 >= (uint32)value_1 && (value_6 > (uint32)value_1 || (int)pointer_5[1] >= (int)value_2));
        } while (pointer_4 < pointer_5);
    }
    if (pointer_4 - 2 != pointer_1) {
        *pointer_1 = *(pointer_4 - 2);
        pointer_1[1] = *(pointer_4 - 1);
    }
    *(pointer_4 - 2) = value_1;
    *(pointer_4 - 1) = value_2;
    *(uint64 *)result = pointer_4 - 2;
    AT(uint8, result, 8) = pointer_3 >= pointer_2;
    return result;
}

// Sorts small or nearly sorted pair ranges and reports whether it finished.
int64 try_insertion_sort_pairs(uint32 *pointer_1, uint32 *pointer_2, int64 arg_1) {
    uint32 value_1, value_2, value_3, value_4, value_6, value_10;
    int value_5, value_11;
    int64 i, value_7, value_8, value_9;
    uint32 *pointer_3;
    uint32 *pointer_4;

    LOW8(value_1) = 1;
    switch (((char *)pointer_2 - (char *)pointer_1) >> 3) {
    case 0LL:
    case 1LL:
        return value_1;
    case 2LL:
        value_2 = *(pointer_2 - 2);
        value_3 = *pointer_1;
        if (value_2 < *pointer_1 || value_2 <= value_3 && (int)*(pointer_2 - 1) < (int)pointer_1[1]) {
            *pointer_1 = value_2;
            *(pointer_2 - 2) = value_3;
            value_4 = pointer_1[1];
            pointer_1[1] = *(pointer_2 - 1);
            *(pointer_2 - 1) = value_4;
        }
        break;
    case 3LL:
        sort_three_pairs(pointer_1, pointer_1 + 2, pointer_2 - 2);
        break;
    case 4LL:
        sort_four_pairs(pointer_1, pointer_1 + 2, pointer_1 + 4, pointer_2 - 2, arg_1);
        break;
    case 5LL:
        sort_five_pairs(pointer_1, pointer_1 + 2, pointer_1 + 4, pointer_1 + 6, pointer_2 - 2, arg_1);
        break;
    default:
        pointer_3 = pointer_1 + 4;
        sort_three_pairs(pointer_1, pointer_1 + 2, pointer_1 + 4);
        pointer_4 = pointer_1 + 6;
        if (pointer_1 + 6 != pointer_2) {
            value_5 = 0;
            for (i = -16;; i -= 8) {
                value_6 = *pointer_3;
                if (*pointer_4 < *pointer_3 || *pointer_4 <= value_6 && (int)pointer_4[1] < (int)pointer_3[1]) {
                    value_7 = *(uint64 *)pointer_4;
                    value_8 = HIGH32(*(uint64 *)pointer_4);
                    *pointer_4 = value_6;
                    pointer_4[1] = pointer_3[1];
                    value_9 = i;
                    do {
                        value_10 = *(pointer_3 - 2);
                        if (value_10 <= (uint32)value_7) {
                            if (value_10 < (uint32)value_7)
                                goto LABEL_16;
                            value_11 = *(pointer_3 - 1);
                            if (value_11 <= (int)value_8)
                                goto LABEL_16;
                        } else {
                            value_11 = *(pointer_3 - 1);
                        }
                        *pointer_3 = value_10;
                        pointer_3[1] = value_11;
                        pointer_3 -= 2;
                        value_9 += 8;
                    } while (value_9);
                    pointer_3 = pointer_1;
                LABEL_16:
                    *pointer_3 = value_7;
                    pointer_3[1] = value_8;
                    if (++value_5 == 8)
                        break;
                }
                pointer_3 = pointer_4;
                pointer_4 += 2;
                if (pointer_4 == pointer_2)
                    return value_1;
            }
            LOW8(value_1) = pointer_4 + 2 == pointer_2;
        }
        break;
    }
    return value_1;
}

// Puts four integer pairs in order.
int64 sort_four_pairs(uint32 *pointer_1, uint32 *pointer_2, uint32 *pointer_3, uint32 *pointer_4, int64 arg_1) {
    int64 result;
    uint32 value_1, value_2, value_3, value_4, value_5;

    sort_three_pairs(pointer_1, pointer_2, pointer_3);
    result = *pointer_4;
    value_1 = *pointer_3;
    if ((uint32)result < *pointer_3 || (uint32)result <= value_1 && (int)pointer_4[1] < (int)pointer_3[1]) {
        *pointer_3 = result;
        *pointer_4 = value_1;
        value_2 = pointer_3[1];
        pointer_3[1] = pointer_4[1];
        pointer_4[1] = value_2;
        result = *pointer_3;
        value_3 = *pointer_2;
        if ((uint32)result < *pointer_2 || (uint32)result <= value_3 && (int)pointer_3[1] < (int)pointer_2[1]) {
            *pointer_2 = result;
            *pointer_3 = value_3;
            value_4 = pointer_2[1];
            pointer_2[1] = pointer_3[1];
            pointer_3[1] = value_4;
            result = *pointer_2;
            value_5 = *pointer_1;
            if ((uint32)result < *pointer_1 || (uint32)result <= value_5 && (int)pointer_2[1] < (int)pointer_1[1]) {
                *pointer_1 = result;
                *pointer_2 = value_5;
                result = pointer_1[1];
                pointer_1[1] = pointer_2[1];
                pointer_2[1] = result;
            }
        }
    }
    return result;
}

// Puts five integer pairs in order.
int64 sort_five_pairs(uint32 *pointer_1, uint32 *pointer_2, uint32 *pointer_3, uint32 *pointer_4, uint32 *pointer_5, int64 arg_1) {
    int64 result;
    uint32 value_1, value_2, value_3, value_4, value_5, value_6, value_7;

    sort_four_pairs(pointer_1, pointer_2, pointer_3, pointer_4, arg_1);
    result = *pointer_5;
    value_1 = *pointer_4;
    if ((uint32)result < *pointer_4 || (uint32)result <= value_1 && (int)pointer_5[1] < (int)pointer_4[1]) {
        *pointer_4 = result;
        *pointer_5 = value_1;
        value_2 = pointer_4[1];
        pointer_4[1] = pointer_5[1];
        pointer_5[1] = value_2;
        result = *pointer_4;
        value_3 = *pointer_3;
        if ((uint32)result < *pointer_3 || (uint32)result <= value_3 && (int)pointer_4[1] < (int)pointer_3[1]) {
            *pointer_3 = result;
            *pointer_4 = value_3;
            value_4 = pointer_3[1];
            pointer_3[1] = pointer_4[1];
            pointer_4[1] = value_4;
            result = *pointer_3;
            value_5 = *pointer_2;
            if ((uint32)result < *pointer_2 || (uint32)result <= value_5 && (int)pointer_3[1] < (int)pointer_2[1]) {
                *pointer_2 = result;
                *pointer_3 = value_5;
                value_6 = pointer_2[1];
                pointer_2[1] = pointer_3[1];
                pointer_3[1] = value_6;
                result = *pointer_2;
                value_7 = *pointer_1;
                if ((uint32)result < *pointer_1 || (uint32)result <= value_7 && (int)pointer_2[1] < (int)pointer_1[1]) {
                    *pointer_1 = result;
                    *pointer_2 = value_7;
                    result = pointer_1[1];
                    pointer_1[1] = pointer_2[1];
                    pointer_2[1] = result;
                }
            }
        }
    }
    return result;
}

extern _UNKNOWN inside_61959;

// Skips an empty range, else runs the heap sort. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
int64 heap_sort_range_check(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_1 == arg_2)
        continue_at(inside_61959);
    return (int64)heap_sort_pairs((char *)arg_1, (char *)arg_2, arg_3, value_1);
}

// Sorts integer pairs with a heap sort. Careful: this C does not know where the original gets rax from; the ELF
// uses the exact code.
char *heap_sort_pairs(char *text_1, char *text_2, int64 arg_1, int64 arg_2) {
    int64 value_1, value_5;
    uint64 value_2, value_3;
    int64 value_4, value_6, value_7, value_11, value_12, value_13, value_14;
    uint32 value_8, value_9;
    int value_10;
    char *text_3;
    char *result;
    char *text_4;
    char *text_5;
    char *text_6;
    char *move_heap_hole_down_2;
    char *text_7;
    char *text_8;

    value_1 = (text_2 - text_1) >> 3;
    if (value_1 >= 2) {
        value_2 = (uint64)(value_1 - 2) >> 1;
        text_3 = &text_1[8 * value_2];
        value_3 = value_2 + 1;
        do {
            value_4 = value_1;
            value_5 = value_1;
            value_6 = arg_2;
            sift_down_pairs_check(text_1, arg_2, value_4, text_3);
            arg_2 = value_6;
            value_1 = value_5;
            text_3 -= 8;
            --value_3;
        } while (value_3);
    }
    result = text_2;
    text_4 = text_8;
    value_7 = arg_2;
    if (text_2 != text_8) {
        text_5 = text_2;
        do {
            value_8 = *(uint32 *)text_5;
            value_9 = *(uint32 *)text_1;
            if (*(uint32 *)text_5 < *(uint32 *)text_1 || value_8 <= value_9 && *((uint32 *)text_5 + 1) < *((uint32 *)text_1 + 1)) {
                *(uint32 *)text_5 = value_9;
                *(uint32 *)text_1 = value_8;
                value_10 = *((uint32 *)text_5 + 1);
                *((uint32 *)text_5 + 1) = *((uint32 *)text_1 + 1);
                *((uint32 *)text_1 + 1) = value_10;
                sift_down_pairs_check(text_1, value_7, value_1, text_1);
                text_4 = text_8;
            }
            text_5 += 8;
        } while (text_5 != text_4);
        result = text_4;
    }
    if (value_1 >= 2) {
        text_7 = result;
        value_13 = value_7;
        text_6 = text_2 - 8;
        do {
            value_11 = *(uint64 *)text_1;
            value_12 = HIGH32(*(uint64 *)text_1);
            value_14 = value_1;
            move_heap_hole_down_2 = (char *)move_heap_hole_down(text_1, value_13, value_1);
            if (text_6 == move_heap_hole_down_2) {
                *(uint32 *)move_heap_hole_down_2 = value_11;
                *((uint32 *)move_heap_hole_down_2 + 1) = value_12;
            } else {
                *(uint32 *)move_heap_hole_down_2 = *(uint32 *)text_6;
                *((uint32 *)move_heap_hole_down_2 + 1) = *((uint32 *)text_6 + 1);
                *(uint32 *)text_6 = value_11;
                *((uint32 *)text_6 + 1) = value_12;
                sift_up_pairs_check(text_1, (int64)(move_heap_hole_down_2 + 8), value_13, (move_heap_hole_down_2 + 8 - text_1) >> 3);
            }
            --value_1;
            text_6 -= 8;
        } while (value_14 > 2);
        return text_7;
    }
    return result;
}

extern _UNKNOWN inside_61a02;

// Checks whether an element needs sifting down the heap. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 sift_down_pairs_check(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;
    int64 value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_3 < 2 || (value_2 = (arg_4 - arg_1) >> 3, (int64)((uint64)(arg_3 - 2) >> 1) < value_2))
        continue_at(inside_61a02);
    return sift_down_pairs(arg_1, value_2, arg_3, (uint64 *)arg_4, value_1, arg_4 - arg_1);
}

// Sifts an element down a heap of pairs. Careful: this C does not know where the original gets rax from; the ELF
// uses the exact code.
int64 sift_down_pairs(int64 arg_1, int64 arg_2, int64 arg_3, uint64 *pointer_1, int64 arg_4, int64 arg_5) {
    int64 result, value_1, value_2, value_7;
    uint32 value_3, value_4, value_8, value_9;
    uint64 value_5, value_6;
    uint32 *pointer_2;
    uint32 *pointer_3;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    value_1 = arg_5 >> 2;
    pointer_2 = (uint32 *)(arg_1 + 8 * value_1 + 8);
    value_2 = value_1 + 2;
    if (value_1 + 2 < arg_3 && ((value_3 = *(uint32 *)(arg_1 + 8 * value_1 + 16), *pointer_2 < value_3) ||
                                *pointer_2 <= value_3 && *(uint32 *)(arg_1 + 8 * value_1 + 12) < *(uint32 *)(arg_1 + 8 * value_1 + 20)))
        pointer_2 = (uint32 *)(arg_1 + 8 * value_1 + 16);
    else
        value_2 = value_1 + 1;
    value_4 = *pointer_2;
    if (*pointer_2 >= *(uint32 *)pointer_1 && (value_4 > *(uint32 *)pointer_1 || (int)pointer_2[1] >= *((uint32 *)pointer_1 + 1))) {
        value_5 = *pointer_1;
        value_6 = HIGH32(*pointer_1);
        *(uint32 *)pointer_1 = value_4;
        *((uint32 *)pointer_1 + 1) = pointer_2[1];
        if (result >= value_2) {
            while (1) {
                value_7 = 2 * value_2 + 1;
                pointer_3 = (uint32 *)(arg_1 + 16 * value_2 + 8);
                value_2 = 2 * value_2 + 2;
                if (value_2 < arg_3 &&
                    ((value_8 = pointer_3[2], *pointer_3 < value_8) ||
                     *pointer_3 <= value_8 && *(uint32 *)(arg_1 + 8 * value_7 + 4) < *(uint32 *)(arg_1 + 8 * value_7 + 12)))
                    pointer_3 += 2;
                else
                    value_2 = value_7;
                value_9 = *pointer_3;
                if (*pointer_3 < (uint32)value_5 || value_9 <= (uint32)value_5 && (int)pointer_3[1] < (int)value_6)
                    break;
                *pointer_2 = value_9;
                pointer_2[1] = pointer_3[1];
                pointer_2 = pointer_3;
                if (result < value_2)
                    goto LABEL_12;
            }
        }
        pointer_3 = pointer_2;
    LABEL_12:
        *pointer_3 = value_5;
        pointer_3[1] = value_6;
    }
    return result;
}

// Moves the hole at the top of a heap down to a leaf.
uint32 *move_heap_hole_down(uint32 *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_3;
    uint32 value_4, value_5;
    uint32 *result;
    uint32 *pointer_2;
    uint32 *pointer_3;

    result = pointer_1;
    value_1 = 0;
    do {
        pointer_2 = result;
        result += 2 * value_1 + 2;
        value_2 = 2 * value_1 + 1;
        value_3 = 2 * value_1 + 2;
        if (value_3 < arg_2) {
            pointer_3 = &pointer_2[2 * value_1];
            value_4 = pointer_3[2];
            value_5 = pointer_3[4];
            if (value_4 < value_5 || value_4 <= value_5 && pointer_3[3] < pointer_3[5]) {
                result = pointer_3 + 4;
                value_2 = value_3;
            }
        }
        *pointer_2 = *result;
        pointer_2[1] = result[1];
        value_1 = value_2;
    } while (value_2 <= (int64)(arg_2 + ((uint64)(arg_2 - 2) >> 63) - 2) >> 1);
    return result;
}

// Checks whether the last heap element must move up.
int64 sift_up_pairs_check(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint64 value_1;
    uint32 value_2;
    int64 value_3, result;

    if (arg_4 >= 2) {
        value_1 = arg_4 - 2;
        value_2 = *(uint32 *)(arg_1 + 8 * (value_1 >> 1));
        value_3 = *(uint32 *)(arg_2 - 8);
        if (value_2 < (uint32)value_3)
            return sift_up_pairs(arg_1, arg_2, value_3, value_1);
        if (value_2 <= (uint32)value_3) {
            value_3 = *(uint32 *)(arg_1 + 8 * (value_1 >> 1) + 4);
            if ((int)value_3 < *(uint32 *)(arg_2 - 4))
                return sift_up_pairs(arg_1, arg_2, value_3, value_1);
        }
    }
    empty_after_pair_sift();
    return result;
}

// Moves an element up a heap of pairs. Careful: this C does not know where the original gets r10d from; the ELF
// uses the exact code.
uint64 sift_up_pairs(int64 arg_1, int64 arg_2, int64 arg_3, uint64 arg_4) {
    uint64 result, value_2;
    int value_4;
    int64 value_1;
    uint32 value_3;
    uint32 *pointer_1;
    uint32 *pointer_2;

    pointer_1 = (uint32 *)(arg_1 + 8 * result);
    value_1 = *(uint64 *)(arg_2 - 8);
    *(uint32 *)(arg_2 - 4) = pointer_1[1];
    if (arg_4 >= 2) {
        while (1) {
            value_2 = result - 1;
            result = (result - 1) >> 1;
            value_3 = *(uint32 *)(arg_1 + 8 * result);
            if (value_3 >= (uint32)value_1) {
                if (value_3 > (uint32)value_1)
                    break;
                value_4 = *(uint32 *)(arg_1 + 8 * result + 4);
                if (value_4 >= HIGH_INT32(value_1))
                    break;
            } else {
                value_4 = *(uint32 *)(arg_1 + 8 * result + 4);
            }
            pointer_2 = (uint32 *)(arg_1 + 8 * result);
            *pointer_1 = value_3;
            pointer_1[1] = value_4;
            pointer_1 = pointer_2;
            if (value_2 <= 1)
                goto LABEL_8;
        }
    }
    pointer_2 = pointer_1;
LABEL_8:
    *(uint64 *)pointer_2 = value_1;
    return result;
}

// Does nothing.
void empty_after_pair_sift(void) {
    ;
}

// Probably: passes the text vector on to a heap push routine.
int64 push_distance_tree_heap(void) {
    int64 value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    throw_length_error(aVector);
    return push_heap_distance_nodes(aVector, value_1, value_2);
}

// Checks a new node against its heap parent and sifts it up.
int64 push_heap_distance_nodes(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint64 value_1, value_2, value_4, value_5;
    int64 value_3, result;
    int value_6;

    if (arg_3 < 2)
        goto LABEL_6;
    value_1 = arg_3 - 2;
    value_2 = value_1 >> 1;
    value_3 = 16 * (value_1 >> 1);
    value_4 = *(uint64 *)(arg_2 - 16);
    value_5 = AT(uint64, arg_1, value_3);
    if (value_4 < value_5)
        return sift_up_distance_node(arg_1, arg_2, value_1, value_3, value_2, *(uint32 *)(arg_2 - 8));
    if (value_4 <= value_5) {
        value_6 = *(uint32 *)(arg_2 - 8);
        if (value_6 < *(uint32 *)(arg_1 + value_3 + 8))
            return sift_up_distance_node(arg_1, arg_2, value_1, value_3, value_2, value_6);
    }
LABEL_6:
    empty_after_node_push();
    return result;
}

// Moves a node up the heap. Careful: this C does not know where the original gets r10, r11d, rax from; the ELF
// uses the exact code.
uint64 sift_up_distance_node(int64 arg_1, int64 arg_2, uint64 arg_3, int64 arg_4, uint64 arg_5, int arg_6) {
    uint64 result, value_2, value_3, value_4, value_5;
    int64 value_1;
    int value_6;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    value_1 = arg_1 + arg_4;
    if (arg_3 >= 2) {
        while (1) {
            value_3 = arg_5 - 1;
            arg_5 = (arg_5 - 1) >> 1;
            value_4 = 16 * arg_5;
            value_5 = *(uint64 *)(arg_1 + 16 * arg_5);
            if (result >= value_5) {
                if (result > value_5)
                    break;
                value_6 = *(uint32 *)(arg_1 + value_4 + 8);
                if (arg_6 >= value_6)
                    break;
            } else {
                value_6 = *(uint32 *)(arg_1 + value_4 + 8);
            }
            value_2 = arg_1 + value_4;
            *(uint64 *)value_1 = value_5;
            AT(uint32, value_1, 8) = value_6;
            value_1 = value_2;
            if (value_3 <= 1)
                goto LABEL_8;
        }
    }
    value_2 = value_1;
LABEL_8:
    *(uint64 *)value_2 = result;
    AT(uint32, value_2, 8) = arg_6;
    return result;
}

// Does nothing.
void empty_after_node_push(void) {
    ;
}

// Allocates a byte vector of a given size.
int64 initialize_byte_vector(int64 *pointer_1, int64 arg_1) {
    int64 operator_new_2, result;

    if (arg_1 < 0) {
        throw_vector_length_error_byte();
        __debugbreak();
    }
    operator_new_2 = operator_new(arg_1);
    *pointer_1 = operator_new_2;
    pointer_1[1] = operator_new_2;
    result = arg_1 + operator_new_2;
    pointer_1[2] = result;
    return result;
}

// Inserts a range of bytes into a vector.
int64 insert_range_into_vector_first(int64 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3, value_5, value_6, value_7, value_9, operator_new_2, value_10, value_11, value_12, value_13, value_14,
        value_15;
    int64 value_16, value_17, value_18, operator_new_4, value_19, value_20, value_21, value_22, value_23, value_24, value_25, value_26;
    uint64 value_4, value_8;
    uint8 *pointer_2;
    uint8 *pointer_3;
    int64 *operator_new_3;
    int64 *operator_new_5;
    int64 *pointer_4;

    value_1 = arg_1;
    value_2 = arg_1;
    if (arg_4 <= 0)
        return value_2;
    value_3 = arg_2;
    value_4 = pointer_1[1];
    if ((int64)(pointer_1[2] - value_4) < arg_4) {
        value_5 = *pointer_1;
        value_6 = arg_4 + value_4 - *pointer_1;
        if (value_6 < 0) {
            throw_vector_length_error_byte();
            __debugbreak();
        }
        value_23 = value_1;
        value_7 = value_1 - value_5;
        value_8 = pointer_1[2] - value_5;
        if (2 * value_8 > value_6)
            value_6 = 2 * value_8;
        value_9 = 0x7FFFFFFFFFFFFFFFLL;
        if (value_8 < 0x3FFFFFFFFFFFFFFFLL)
            value_9 = value_6;
        pointer_4 = pointer_1;
        if (value_9)
            operator_new_2 = operator_new(value_9);
        else
            operator_new_2 = 0;
        value_26 = operator_new_2 + value_7;
        memcpy_import();
        if (value_5 == value_23) {
            value_18 = value_4;
            value_17 = operator_new_2 + value_7;
            operator_new_4 = operator_new_2 + value_7;
            operator_new_3 = pointer_4;
        } else {
            value_17 = operator_new_2 + value_7;
            operator_new_3 = pointer_4;
            do {
                *(uint8 *)(operator_new_2 + value_7 - 1) = *(uint8 *)(value_5 + value_7 - 1);
                --value_7;
            } while (value_7);
            value_18 = pointer_4[1];
            operator_new_4 = operator_new_2;
            value_4 = value_18;
        }
        value_19 = value_9 + operator_new_2;
        value_20 = value_17 + arg_4;
        value_21 = value_18 - value_23;
        if (value_4 != value_23) {
            operator_new_5 = operator_new_3;
            memmove();
            operator_new_3 = operator_new_5;
        }
        value_22 = *operator_new_3;
        *operator_new_3 = operator_new_4;
        operator_new_3[1] = value_21 + value_20;
        operator_new_3[2] = value_19;
        if (value_22)
            operator_delete();
        return value_26;
    }
    value_10 = value_4 - value_1;
    if ((int64)(value_4 - value_1) >= arg_4) {
        value_14 = arg_2 + arg_4;
        value_13 = pointer_1[1];
        goto LABEL_16;
    }
    value_11 = arg_2 + value_10;
    value_12 = arg_3 - (arg_2 + value_10);
    if (value_12) {
        value_24 = value_1;
        value_25 = arg_2 + value_10;
        memmove();
        value_11 = value_25;
        value_3 = arg_2;
        value_1 = value_24;
    }
    value_13 = value_4 + value_12;
    pointer_1[1] = value_13;
    if (value_10 > 0) {
        value_14 = value_11;
    LABEL_16:
        value_15 = arg_4 + value_1;
        pointer_2 = (uint8 *)(value_13 - arg_4);
        pointer_3 = (uint8 *)value_13;
        if (value_13 - arg_4 < value_4) {
            pointer_3 = (uint8 *)value_13;
            do
                *pointer_3++ = *pointer_2++;
            while ((uint64)pointer_2 < value_4);
        }
        pointer_1[1] = (int64)pointer_3;
        if (value_13 != value_15) {
            value_16 = value_3;
            memmove();
            value_3 = value_16;
        }
        if (value_14 != value_3)
            memmove();
    }
    return value_2;
}

// Passes the vector name to the next routine.
int64 throw_code_length_vector_error(void) {
    throw_length_error(aVector);
    return build_length_code_huffman_codes(aVector);
}

// Probably: passes the text vector on to a heap push routine.
int64 push_code_length_heap(void) {
    int64 value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    throw_length_error(aVector);
    return push_heap_length_nodes(aVector, value_1, value_2);
}

// Checks a new node against its heap parent and sifts it up.
int64 push_heap_length_nodes(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint64 value_1, value_2, value_4, value_5;
    int64 value_3, result;
    int value_6;

    if (arg_3 < 2)
        goto LABEL_6;
    value_1 = arg_3 - 2;
    value_2 = value_1 >> 1;
    value_3 = 16 * (value_1 >> 1);
    value_4 = *(uint64 *)(arg_2 - 16);
    value_5 = AT(uint64, arg_1, value_3);
    if (value_4 < value_5)
        return sift_up_length_node(arg_1, arg_2, value_1, value_3, value_2, *(uint32 *)(arg_2 - 8));
    if (value_4 <= value_5) {
        value_6 = *(uint32 *)(arg_2 - 8);
        if (value_6 < *(uint32 *)(arg_1 + value_3 + 8))
            return sift_up_length_node(arg_1, arg_2, value_1, value_3, value_2, value_6);
    }
LABEL_6:
    empty_after_length_push();
    return result;
}

// Moves a node up the heap. Careful: this C does not know where the original gets r10, r11d, rax from; the ELF
// uses the exact code.
uint64 sift_up_length_node(int64 arg_1, int64 arg_2, uint64 arg_3, int64 arg_4, uint64 arg_5, int arg_6) {
    uint64 result, value_2, value_3, value_4, value_5;
    int64 value_1;
    int value_6;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    value_1 = arg_1 + arg_4;
    if (arg_3 >= 2) {
        while (1) {
            value_3 = arg_5 - 1;
            arg_5 = (arg_5 - 1) >> 1;
            value_4 = 16 * arg_5;
            value_5 = *(uint64 *)(arg_1 + 16 * arg_5);
            if (result >= value_5) {
                if (result > value_5)
                    break;
                value_6 = *(uint32 *)(arg_1 + value_4 + 8);
                if (arg_6 >= value_6)
                    break;
            } else {
                value_6 = *(uint32 *)(arg_1 + value_4 + 8);
            }
            value_2 = arg_1 + value_4;
            *(uint64 *)value_1 = value_5;
            AT(uint32, value_1, 8) = value_6;
            value_1 = value_2;
            if (value_3 <= 1)
                goto LABEL_8;
        }
    }
    value_2 = value_1;
LABEL_8:
    *(uint64 *)value_2 = result;
    AT(uint32, value_2, 8) = arg_6;
    return result;
}

// Does nothing.
void empty_after_length_push(void) {
    ;
}

// Inserts a range of bytes into a vector.
int64 insert_range_into_vector(int64 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3, value_5, value_6, value_7, value_9, operator_new_2, value_10, value_11, value_12, value_13, value_14,
        value_15;
    int64 value_16, value_17, value_18, operator_new_4, value_19, value_20, value_21, value_22, value_23, value_24, value_25, value_26;
    uint64 value_4, value_8;
    uint8 *pointer_2;
    uint8 *pointer_3;
    int64 *operator_new_3;
    int64 *operator_new_5;
    int64 *pointer_4;

    value_1 = arg_1;
    value_2 = arg_1;
    if (arg_4 <= 0)
        return value_2;
    value_3 = arg_2;
    value_4 = pointer_1[1];
    if ((int64)(pointer_1[2] - value_4) < arg_4) {
        value_5 = *pointer_1;
        value_6 = arg_4 + value_4 - *pointer_1;
        if (value_6 < 0) {
            throw_vector_length_error_byte();
            __debugbreak();
        }
        value_23 = value_1;
        value_7 = value_1 - value_5;
        value_8 = pointer_1[2] - value_5;
        if (2 * value_8 > value_6)
            value_6 = 2 * value_8;
        value_9 = 0x7FFFFFFFFFFFFFFFLL;
        if (value_8 < 0x3FFFFFFFFFFFFFFFLL)
            value_9 = value_6;
        pointer_4 = pointer_1;
        if (value_9)
            operator_new_2 = operator_new(value_9);
        else
            operator_new_2 = 0;
        value_26 = operator_new_2 + value_7;
        memcpy_import();
        if (value_5 == value_23) {
            value_18 = value_4;
            value_17 = operator_new_2 + value_7;
            operator_new_4 = operator_new_2 + value_7;
            operator_new_3 = pointer_4;
        } else {
            value_17 = operator_new_2 + value_7;
            operator_new_3 = pointer_4;
            do {
                *(uint8 *)(operator_new_2 + value_7 - 1) = *(uint8 *)(value_5 + value_7 - 1);
                --value_7;
            } while (value_7);
            value_18 = pointer_4[1];
            operator_new_4 = operator_new_2;
            value_4 = value_18;
        }
        value_19 = value_9 + operator_new_2;
        value_20 = value_17 + arg_4;
        value_21 = value_18 - value_23;
        if (value_4 != value_23) {
            operator_new_5 = operator_new_3;
            memmove();
            operator_new_3 = operator_new_5;
        }
        value_22 = *operator_new_3;
        *operator_new_3 = operator_new_4;
        operator_new_3[1] = value_21 + value_20;
        operator_new_3[2] = value_19;
        if (value_22)
            operator_delete();
        return value_26;
    }
    value_10 = value_4 - value_1;
    if ((int64)(value_4 - value_1) >= arg_4) {
        value_14 = arg_2 + arg_4;
        value_13 = pointer_1[1];
        goto LABEL_16;
    }
    value_11 = arg_2 + value_10;
    value_12 = arg_3 - (arg_2 + value_10);
    if (value_12) {
        value_24 = value_1;
        value_25 = arg_2 + value_10;
        memmove();
        value_11 = value_25;
        value_3 = arg_2;
        value_1 = value_24;
    }
    value_13 = value_4 + value_12;
    pointer_1[1] = value_13;
    if (value_10 > 0) {
        value_14 = value_11;
    LABEL_16:
        value_15 = arg_4 + value_1;
        pointer_2 = (uint8 *)(value_13 - arg_4);
        pointer_3 = (uint8 *)value_13;
        if (value_13 - arg_4 < value_4) {
            pointer_3 = (uint8 *)value_13;
            do
                *pointer_3++ = *pointer_2++;
            while ((uint64)pointer_2 < value_4);
        }
        pointer_1[1] = (int64)pointer_3;
        if (value_13 != value_15) {
            value_16 = value_3;
            memmove();
            value_3 = value_16;
        }
        if (value_14 != value_3)
            memmove();
    }
    return value_2;
}

// Replaces the content of a byte vector with a given range.
char assign_bytes_to_vector(uint64 *pointer_1, uint128 *pointer_2, int64 arg_1, uint64 arg_2) {
    int64 value_1;
    int64 value_2, value_4, value_5, value_6, value_7, value_13;
    uint64 value_3, value_10;
    int value_8, value_12;
    uint16 value_9;
    uint32 value_11;
    int128 wide_1, wide_2, wide_3;
    char value_14;
    char *text_1;
    uint128 *pointer_3;
    int128 *pointer_4;

    value_1 = arg_2;
    value_2 = *pointer_1;
    value_3 = pointer_1[2];
    if (value_3 - *pointer_1 >= arg_2) {
        value_5 = pointer_1[1];
        if (value_5 - value_2 < arg_2) {
            text_1 = (char *)pointer_2 + value_5 - value_2;
            if (value_5 != value_2) {
                LOW8(value_5) = memmove();
                value_2 = pointer_1[1];
            }
            value_6 = arg_1 - (uint64)text_1;
            if (!value_6)
                goto LABEL_17;
            goto LABEL_16;
        }
    LABEL_15:
        value_6 = arg_1 - (uint64)pointer_2;
        if (!value_6) {
        LABEL_17:
            pointer_1[1] = value_6 + value_2;
            return value_5;
        }
    LABEL_16:
        LOW8(value_5) = memmove();
        goto LABEL_17;
    }
    if (value_2) {
        pointer_1[1] = value_2;
        operator_delete();
        *(uint128 *)pointer_1 = 0;
        pointer_1[2] = 0;
        value_3 = 0;
    }
    if (value_1 >= 0) {
        if (2 * value_3 > value_1)
            value_1 = 2 * value_3;
        value_4 = 0x7FFFFFFFFFFFFFFFLL;
        if (value_3 < 0x3FFFFFFFFFFFFFFFLL)
            value_4 = value_1;
        LOW8(value_5) = initialize_byte_vector(pointer_1, value_4);
        value_2 = pointer_1[1];
        goto LABEL_15;
    }
    throw_vector_length_error_byte();
    pointer_3 = pointer_2;
    value_7 = 0;
    value_8 = 0;
    value_9 = 0;
    value_10 = 0;
    value_14 = 0;
    do {
        value_13 = value_7;
        value_11 = 30 * ((uint8)value_7 / 0xCu);
        value_12 = value_8 - 30;
        if (value_10 < 6)
            value_12 = value_8;
        pointer_4 = (int128 *)((char *)&pointer_1[0x2000 * value_11 + 248 + 0x2000 * value_12] + (value_9 & 0xF000));
        mm_clflush(pointer_4);
        mm_mfence();
        if ((uint32)strncasecmp()) {
            wide_1 = *pointer_4;
            wide_2 = pointer_4[1];
            wide_3 = pointer_4[2];
            pointer_3[3] = pointer_4[3];
            pointer_3[2] = wide_3;
            pointer_3[1] = wide_2;
            *pointer_3 = wide_1;
            value_14 = 1;
        }
        ++value_10;
        value_9 += 28672;
        value_8 += 5;
        value_7 = value_13;
        LOW8(value_7) = value_13 + 17;
        pointer_3 += 4;
    } while (value_10 != 12);
    LOW8(value_5) = value_14;
    return value_5;
}

// Destroys an object holding three vectors.
int64 free_three_vectors(int64 *pointer_1) {
    int64 value_1, result, value_2;

    value_1 = pointer_1[6];
    if (value_1) {
        pointer_1[7] = value_1;
        result = operator_delete();
    }
    value_2 = pointer_1[3];
    if (value_2) {
        pointer_1[4] = value_2;
        result = operator_delete();
    }
    if (*pointer_1) {
        pointer_1[1] = *pointer_1;
        return operator_delete();
    }
    return result;
}

// Creates a vector of 24-byte entries of a given length.
uint64 resize_store_entry_vector(int64 arg_1, int64 arg_2) {
    int64 value_1;
    uint64 result;

    *(uint128 *)arg_1 = 0;
    AT(uint64, arg_1, 16) = 0;
    if (arg_2) {
        reserve_entry_vector((int64 *)arg_1, arg_2);
        value_1 = AT(uint64, arg_1, 8);
        memset();
        result = value_1 + 24 * ((24 * arg_2 - 24) / 0x18uLL) + 24;
        AT(uint64, arg_1, 8) = result;
    }
    return result;
}

// Passes the vector name on to the error routine.
int64 throw_font_vector_error(void) {
    uint8 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    pointer_1 = 0;
    throw_length_error(aVector);
    return get_bc7_mode_precision((uint8 *)aVector, pointer_1);
}

// Raises the vector length error.
int64 throw_entry_vector_length_error(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_pointer_vector(aVector, value_1);
}

// Allocates room for 8-byte elements.
int64 allocate_pointer_vector(int64 arg_1, uint64 arg_2) {
    if (!(arg_2 >> 61))
        return operator_new(8 * arg_2);
    throw_bad_array_new_length();
    return reserve_entry_vector((int64 *)arg_1, arg_2);
}

// Allocates a vector of 24-byte elements. Careful: this C does not know where the original gets rdx from; the
// ELF uses the exact code.
int64 reserve_entry_vector(int64 *pointer_1, uint64 arg_1) {
    int64 store_entries, value_1, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_1 >= 0xAAAAAAAAAAAAAABLL) {
        throw_entry_vector_error();
        __debugbreak();
    }
    store_entries = allocate_store_entries((int64)(pointer_1 + 2), arg_1);
    *pointer_1 = store_entries;
    pointer_1[1] = store_entries;
    result = store_entries + 24 * value_1;
    pointer_1[2] = result;
    return result;
}

// Passes the vector name to the allocator.
int64 throw_entry_vector_error(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_store_entries(aVector, value_1);
}

// Allocates room for 24-byte elements. Careful: this C does not know where the original gets cl from; the ELF
// uses the exact code.
int64 allocate_store_entries(int64 arg_1, uint64 arg_2) {
    int64 result, value_1;
    char value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (arg_2 < 0xAAAAAAAAAAAAAABLL)
        return operator_new(24 * arg_2);
    throw_bad_array_new_length();
    LOW8(result) = sort_store_entries((int128 *)arg_1, arg_2, value_1, value_2);
    return result;
}

// Sorts 24-byte entries by their first value.
char sort_store_entries(int128 *pointer_1, uint64 arg_1, int64 arg_2, char arg_3) {
    uint64 value_1, value_3, value_6, value_9, value_10, value_11, value_12, value_13, value_16, value_17, value_18, value_19, value_20,
        value_21;
    uint64 value_25, value_27, value_30, value_41, value_42, value_44, value_45, value_46, value_47, value_50, value_51;
    int64 value_2, value_4, value_5, value_7, value_8, value_14, value_24, value_28, value_29, value_33, value_34, value_35, value_36,
        value_37;
    int64 value_38, value_39, value_40, value_43, value_48, value_49, value_52, value_53, value_54, value_55;
    char insertion_sort_entries;
    bool value_15, value_26, value_31;
    int64 value_22, value_23, value_32;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15;
    int128 *pointer_2;
    uint64 *pointer_3;
    uint64 *pointer_4;
    uint64 *pointer_5;
    uint64 *pointer_6;
    int128 *pointer_7;
    int128 *pointer_8;
    int128 *pointer_9;
    char *text_1;
    int128 *pointer_10;
    int128 *pointer_11;
    char *text_2;
    int128 *pointer_12;
    int128 *pointer_13;
    int128 *pointer_14;
    int128 *pointer_15;
    int128 *pointer_16;
    int128 *pointer_17;
    int128 *pointer_18;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    int128 *pointer_19;
    uint64 *pointer_20;
    uint64 *pointer_21;
    char *text_7;
    uint64 *pointer_22;

LABEL_1:
    pointer_22 = (uint64 *)(arg_1 - 24);
    pointer_20 = (uint64 *)(arg_1 - 48);
    pointer_21 = (uint64 *)(arg_1 - 72);
    pointer_2 = pointer_1;
    text_7 = (char *)arg_1;
    while (2) {
        pointer_1 = pointer_2;
        value_1 = arg_1 - (uint64)pointer_2;
        value_2 = 0xAAAAAAAAAAAAAAABLL * ((int64)(arg_1 - (uint64)pointer_2) >> 3);
        switch (value_2) {
        case 0LL:
        case 1LL:
            return value_1;
        case 2LL:
            value_1 = *(uint64 *)(arg_1 - 24);
            if (value_1 < *(uint64 *)pointer_2) {
                value_50 = *((uint64 *)pointer_2 + 2);
                wide_7 = *pointer_2;
                *((uint64 *)pointer_2 + 2) = pointer_22[2];
                *pointer_2 = *(uint128 *)pointer_22;
                LOW8(value_1) = value_50;
                pointer_22[2] = value_50;
                *(uint128 *)pointer_22 = wide_7;
            }
            return value_1;
        case 3LL:
            LOW8(value_1) = sort_three_entries(pointer_2, (uint64 *)pointer_2 + 3, pointer_22);
            return value_1;
        case 4LL:
            LOW8(value_1) = sort_four_entries(pointer_2, (int128 *)((char *)pointer_2 + 24), pointer_2 + 3, pointer_22);
            return value_1;
        case 5LL:
            pointer_12 = (int128 *)((char *)pointer_2 + 24);
            pointer_13 = pointer_1 + 3;
            pointer_14 = (int128 *)((char *)pointer_1 + 72);
            sort_four_entries(pointer_1, (int128 *)((char *)pointer_1 + 24), pointer_1 + 3, (uint64 *)pointer_1 + 9);
            value_1 = *(uint64 *)(arg_1 - 24);
            if (value_1 < *((uint64 *)pointer_1 + 9)) {
                value_51 = *((uint64 *)pointer_1 + 11);
                wide_8 = *pointer_14;
                *((uint64 *)pointer_1 + 11) = pointer_22[2];
                *pointer_14 = *(uint128 *)pointer_22;
                pointer_22[2] = value_51;
                *(uint128 *)pointer_22 = wide_8;
                value_1 = *(uint64 *)pointer_14;
                if (*(uint64 *)pointer_14 < *(uint64 *)pointer_13) {
                    value_52 = *((uint64 *)pointer_1 + 8);
                    wide_9 = *pointer_13;
                    *((uint64 *)pointer_1 + 8) = *((uint64 *)pointer_1 + 11);
                    *pointer_13 = *pointer_14;
                    *((uint64 *)pointer_1 + 11) = value_52;
                    *pointer_14 = wide_9;
                    value_1 = *(uint64 *)pointer_13;
                    if (*(uint64 *)pointer_13 < *(uint64 *)pointer_12) {
                        value_53 = *((uint64 *)pointer_1 + 5);
                        wide_10 = *pointer_12;
                        *((uint64 *)pointer_1 + 5) = *((uint64 *)pointer_1 + 8);
                        *pointer_12 = *pointer_13;
                        *((uint64 *)pointer_1 + 8) = value_53;
                        *pointer_13 = wide_10;
                        value_1 = *((uint64 *)pointer_1 + 3);
                        if (value_1 < *(uint64 *)pointer_1) {
                            value_54 = *((uint64 *)pointer_1 + 2);
                            wide_11 = *pointer_1;
                            *((uint64 *)pointer_1 + 2) = *((uint64 *)pointer_1 + 5);
                            *pointer_1 = *pointer_12;
                            LOW8(value_1) = value_54;
                            *((uint64 *)pointer_1 + 5) = value_54;
                            *pointer_12 = wide_11;
                        }
                    }
                }
            }
            return value_1;
        default:
            if ((int64)value_1 <= 575) {
                pointer_15 = (int128 *)((char *)pointer_2 + 24);
                LOW8(value_1) = pointer_2 == (int128 *)arg_1 || (int128 *)((char *)pointer_2 + 24) == (int128 *)arg_1;
                if (arg_3) {
                    if (!(uint8)value_1) {
                        value_1 = 24;
                        pointer_16 = pointer_2;
                        do {
                            pointer_17 = pointer_15;
                            value_19 = *((uint64 *)pointer_16 + 3);
                            if (value_19 < *(uint64 *)pointer_16) {
                                wide_12 = pointer_16[2];
                                value_20 = value_1;
                                while (1) {
                                    *(uint64 *)((char *)pointer_2 + value_20 + 16) = *(uint64 *)((char *)pointer_2 + value_20 - 8);
                                    *(int128 *)((char *)pointer_2 + value_20) = *(int128 *)((char *)pointer_2 + value_20 - 24);
                                    if (value_20 == 24)
                                        break;
                                    value_21 = value_20 - 24;
                                    value_26 = value_19 < *(uint64 *)((char *)pointer_2 + value_20 - 48);
                                    value_20 -= 24LL;
                                    if (!value_26) {
                                        pointer_18 = (int128 *)((char *)pointer_2 + value_21);
                                        goto LABEL_71;
                                    }
                                }
                                pointer_18 = pointer_2;
                            LABEL_71:
                                *(uint64 *)pointer_18 = value_19;
                                *(int128 *)((char *)pointer_18 + 8) = wide_12;
                            }
                            pointer_15 = (int128 *)((char *)pointer_17 + 24);
                            value_1 += 24LL;
                            pointer_16 = pointer_17;
                        } while ((int128 *)((char *)pointer_17 + 24) != (int128 *)arg_1);
                    }
                } else if (!(uint8)value_1) {
                    value_1 = (uint64)(pointer_2 + 2);
                    do {
                        pointer_19 = pointer_15;
                        value_44 = *((uint64 *)pointer_1 + 3);
                        if (value_44 < *(uint64 *)pointer_1) {
                            wide_15 = pointer_1[2];
                            value_45 = value_1;
                            do {
                                value_46 = value_45;
                                AT(uint64, value_45, 8) = *(uint64 *)(value_45 - 16);
                                *(uint128 *)(value_45 - 8) = *(uint128 *)(value_45 - 32);
                                value_45 -= 24LL;
                            } while (value_44 < *(uint64 *)(value_46 - 56));
                            *(uint64 *)(value_45 - 8) = value_44;
                            *(uint128 *)value_45 = wide_15;
                        }
                        pointer_15 = (int128 *)((char *)pointer_19 + 24);
                        value_1 += 24LL;
                        pointer_1 = pointer_19;
                    } while ((int128 *)((char *)pointer_19 + 24) != (int128 *)arg_1);
                }
                return value_1;
            }
            if (!arg_2) {
                if (pointer_2 != (int128 *)arg_1) {
                    value_22 = (uint64)(value_2 - 2) >> 1;
                    value_23 = value_22;
                    do {
                        if (value_22 >= value_23) {
                            value_24 = 2 * value_23 + 1;
                            text_3 = (char *)pointer_2 + 24 * value_24;
                            if (2 * value_23 + 2 >= value_2) {
                                value_25 = *(uint64 *)text_3;
                            } else {
                                value_25 = *((uint64 *)text_3 + 3);
                                value_26 = *(uint64 *)text_3 < value_25;
                                if (*(uint64 *)text_3 > value_25)
                                    value_25 = *(uint64 *)text_3;
                                if (value_26) {
                                    text_3 += 24;
                                    value_24 = 2 * value_23 + 2;
                                }
                            }
                            text_4 = (char *)pointer_2 + 24 * value_23;
                            value_27 = *(uint64 *)text_4;
                            if (value_25 >= *(uint64 *)text_4) {
                                wide_13 = AT(uint128, text_4, 8);
                                do {
                                    text_5 = text_4;
                                    text_4 = text_3;
                                    *((uint64 *)text_5 + 2) = *((uint64 *)text_3 + 2);
                                    *(uint128 *)text_5 = *(uint128 *)text_3;
                                    if (value_22 < value_24)
                                        break;
                                    value_28 = 2 * value_24 + 1;
                                    text_3 = (char *)pointer_2 + 24 * value_28;
                                    value_29 = 2 * value_24 + 2;
                                    if (value_29 >= value_2) {
                                        value_30 = *(uint64 *)text_3;
                                    } else {
                                        value_30 = *((uint64 *)text_3 + 3);
                                        value_31 = *(uint64 *)text_3 < value_30;
                                        if (*(uint64 *)text_3 > value_30)
                                            value_30 = *(uint64 *)text_3;
                                        if (value_31) {
                                            text_3 += 24;
                                            value_28 = value_29;
                                        }
                                    }
                                    value_24 = value_28;
                                } while (value_30 >= value_27);
                                *(uint64 *)text_4 = value_27;
                                AT(uint128, text_4, 8) = wide_13;
                            }
                        }
                        value_26 = value_23-- == 0;
                    } while (!value_26);
                    value_32 = value_1 / 0x18;
                    do {
                        value_55 = *((uint64 *)pointer_2 + 2);
                        wide_14 = *pointer_2;
                        value_33 = (int64)pointer_2;
                        value_34 = 0;
                        do {
                            value_35 = 3 * value_34;
                            value_36 = value_33 + 24 * value_34 + 24;
                            value_37 = 2 * value_34 + 1;
                            value_38 = 2 * value_34 + 2;
                            if (value_38 < value_32) {
                                value_39 = value_33 + 8 * value_35;
                                if (AT(uint64, value_39, 24) < AT(uint64, value_39, 48)) {
                                    value_36 = value_39 + 48;
                                    value_37 = value_38;
                                }
                            }
                            AT(uint64, value_33, 16) = AT(uint64, value_36, 16);
                            *(uint128 *)value_33 = *(uint128 *)value_36;
                            value_33 = value_36;
                            value_34 = value_37;
                        } while (value_37 <= (int64)((uint64)(value_32 - 2) >> 1));
                        arg_1 -= 24LL;
                        if (value_36 == arg_1) {
                            AT(uint64, value_36, 16) = value_55;
                            *(uint128 *)value_36 = wide_14;
                        } else {
                            AT(uint64, value_36, 16) = AT(uint64, arg_1, 16);
                            *(uint128 *)value_36 = *(uint128 *)arg_1;
                            *(uint128 *)arg_1 = wide_14;
                            AT(uint64, arg_1, 16) = value_55;
                            value_40 = value_36 - (uint64)pointer_2 + 24;
                            if (value_40 >= 25) {
                                value_41 = (value_40 / 0x18uLL - 2) >> 1;
                                value_42 = *(uint64 *)value_36;
                                if (*((uint64 *)pointer_2 + 3 * value_41) < *(uint64 *)value_36) {
                                    text_6 = (char *)pointer_2 + 24 * value_41;
                                    wide_3 = AT(uint128, value_36, 8);
                                    do {
                                        value_43 = value_36;
                                        value_36 = (int64)text_6;
                                        AT(uint64, value_43, 16) = *((uint64 *)text_6 + 2);
                                        *(uint128 *)value_43 = *(uint128 *)text_6;
                                        if (!value_41)
                                            break;
                                        value_41 = (value_41 - 1) >> 1;
                                        text_6 = (char *)pointer_2 + 24 * value_41;
                                    } while (*(uint64 *)text_6 < value_42);
                                    *(uint64 *)value_36 = value_42;
                                    AT(uint128, value_36, 8) = wide_3;
                                }
                            }
                        }
                        LOW8(value_1) = value_32 - 1;
                    } while (value_32-- > 2);
                }
                return value_1;
            }
            value_3 = (uint64)value_2 >> 1;
            pointer_3 = (uint64 *)pointer_2 + 3 * value_3;
            if (value_1 < 0xC01) {
                sort_three_entries((int128 *)((char *)pointer_1 + 24 * value_3), (uint64 *)pointer_1, pointer_22);
            } else {
                sort_three_entries(pointer_1, (uint64 *)pointer_1 + 3 * value_3, pointer_22);
                value_4 = arg_2;
                value_5 = 24 * value_3;
                pointer_4 = (uint64 *)pointer_1 + 3 * value_3 - 3;
                sort_three_entries((int128 *)((char *)pointer_1 + 24), pointer_4, pointer_20);
                pointer_5 = (uint64 *)((char *)pointer_1 + value_5 + 24);
                sort_three_entries(pointer_1 + 3, pointer_5, pointer_21);
                pointer_6 = pointer_5;
                arg_2 = value_4;
                arg_1 = (uint64)text_7;
                sort_three_entries((int128 *)pointer_4, pointer_3, pointer_6);
                value_47 = *((uint64 *)pointer_1 + 2);
                wide_4 = *pointer_1;
                *((uint64 *)pointer_1 + 2) = pointer_3[2];
                *pointer_1 = *(uint128 *)pointer_3;
                pointer_3[2] = value_47;
                *(uint128 *)pointer_3 = wide_4;
            }
            --arg_2;
            value_6 = *(uint64 *)pointer_1;
            if (!arg_3 && *((uint64 *)pointer_1 - 3) >= value_6) {
                wide_2 = *(int128 *)((char *)pointer_1 + 8);
                if (value_6 >= *(uint64 *)(arg_1 - 24)) {
                    pointer_10 = (int128 *)((char *)pointer_1 + 24);
                    do {
                        pointer_2 = pointer_10;
                        if ((uint64)pointer_10 >= arg_1)
                            break;
                        pointer_10 = (int128 *)((char *)pointer_10 + 24);
                    } while (value_6 >= *(uint64 *)pointer_2);
                } else {
                    pointer_8 = pointer_1;
                    do {
                        pointer_2 = (int128 *)((char *)pointer_8 + 24);
                        value_26 = value_6 < *((uint64 *)pointer_8 + 3);
                        pointer_8 = (int128 *)((char *)pointer_8 + 24);
                    } while (!value_26);
                }
                value_16 = arg_1;
                if ((uint64)pointer_2 < arg_1) {
                    value_17 = arg_1;
                    do {
                        value_16 = value_17 - 24;
                        value_26 = value_6 < *(uint64 *)(value_17 - 24);
                        value_17 -= 24LL;
                    } while (value_26);
                }
                while ((uint64)pointer_2 < value_16) {
                    value_49 = *((uint64 *)pointer_2 + 2);
                    wide_6 = *pointer_2;
                    *((uint64 *)pointer_2 + 2) = AT(uint64, value_16, 16);
                    *pointer_2 = *(uint128 *)value_16;
                    AT(uint64, value_16, 16) = value_49;
                    *(uint128 *)value_16 = wide_6;
                    do {
                        pointer_11 = pointer_2;
                        pointer_2 = (int128 *)((char *)pointer_2 + 24);
                    } while (value_6 >= *((uint64 *)pointer_11 + 3));
                    do {
                        value_18 = value_16;
                        value_16 -= 24LL;
                    } while (value_6 < *(uint64 *)(value_18 - 24));
                }
                text_2 = (char *)pointer_2 - 24;
                if ((int128 *)((char *)pointer_2 - 24) != pointer_1) {
                    *((uint64 *)pointer_1 + 2) = *((uint64 *)text_2 + 2);
                    *pointer_1 = *(uint128 *)text_2;
                }
                *((uint64 *)pointer_2 - 3) = value_6;
                *(pointer_2 - 1) = wide_2;
                continue;
            }
            wide_1 = *(int128 *)((char *)pointer_1 + 8);
            value_7 = 0;
            do {
                value_8 = value_7;
                value_7 += 24;
            } while (*(uint64 *)((char *)pointer_1 + value_8 + 24) < value_6);
            pointer_7 = (int128 *)((char *)pointer_1 + value_7);
            value_9 = arg_1;
            if (value_7 == 24) {
                value_11 = arg_1;
                while ((uint64)pointer_7 < value_11) {
                    value_10 = value_11 - 24;
                    value_26 = *(uint64 *)(value_11 - 24) < value_6;
                    value_11 -= 24LL;
                    if (value_26)
                        goto LABEL_24;
                }
                value_10 = value_11;
            } else {
                do {
                    value_10 = value_9 - 24;
                    value_26 = *(uint64 *)(value_9 - 24) < value_6;
                    value_9 -= 24LL;
                } while (!value_26);
            }
        LABEL_24:
            pointer_2 = pointer_7;
            if ((uint64)pointer_7 < value_10) {
                pointer_2 = pointer_7;
                value_12 = value_10;
                do {
                    value_48 = *((uint64 *)pointer_2 + 2);
                    wide_5 = *pointer_2;
                    *((uint64 *)pointer_2 + 2) = AT(uint64, value_12, 16);
                    *pointer_2 = *(uint128 *)value_12;
                    AT(uint64, value_12, 16) = value_48;
                    *(uint128 *)value_12 = wide_5;
                    do {
                        pointer_9 = pointer_2;
                        pointer_2 = (int128 *)((char *)pointer_2 + 24);
                    } while (*((uint64 *)pointer_9 + 3) < value_6);
                    do {
                        value_13 = value_12;
                        value_12 -= 24LL;
                    } while (*(uint64 *)(value_13 - 24) >= value_6);
                } while ((uint64)pointer_2 < value_12);
            }
            text_1 = (char *)pointer_2 - 24;
            if ((int128 *)((char *)pointer_2 - 24) != pointer_1) {
                *((uint64 *)pointer_1 + 2) = *((uint64 *)text_1 + 2);
                *pointer_1 = *(uint128 *)text_1;
            }
            *((uint64 *)pointer_2 - 3) = value_6;
            *(pointer_2 - 1) = wide_1;
            if ((uint64)pointer_7 < value_10) {
            LABEL_35:
                sort_store_entries(pointer_1, (uint64)pointer_2 - 24, arg_2, arg_3 != 0);
                arg_3 = 0;
                continue;
            }
            value_14 = arg_2;
            insertion_sort_entries = try_insertion_sort_entries(pointer_1, (char *)pointer_2 - 24);
            LOW8(value_1) = try_insertion_sort_entries(pointer_2, text_7);
            if (!(uint8)value_1) {
                value_15 = insertion_sort_entries == 0;
                arg_2 = value_14;
                arg_1 = (uint64)text_7;
                if (!value_15)
                    continue;
                goto LABEL_35;
            }
            value_15 = insertion_sort_entries == 0;
            arg_2 = value_14;
            arg_1 = (uint64)pointer_2 - 24;
            if (value_15)
                goto LABEL_1;
            return value_1;
        }
    }
}

// Puts three 24-byte entries in order.
uint64 sort_three_entries(int128 *pointer_1, uint64 *pointer_2, uint64 *pointer_3) {
    uint64 result, value_1, value_2, value_3, value_4, value_5;
    int128 wide_1, wide_2, wide_3, wide_4;

    result = *pointer_2;
    value_1 = *pointer_3;
    if (*pointer_2 >= *(uint64 *)pointer_1) {
        if (value_1 < result) {
            value_3 = pointer_2[2];
            wide_2 = *(uint128 *)pointer_2;
            pointer_2[2] = pointer_3[2];
            *(uint128 *)pointer_2 = *(uint128 *)pointer_3;
            pointer_3[2] = value_3;
            *(uint128 *)pointer_3 = wide_2;
            result = *pointer_2;
            if (*pointer_2 < *(uint64 *)pointer_1) {
                value_4 = *((uint64 *)pointer_1 + 2);
                wide_3 = *pointer_1;
                *((uint64 *)pointer_1 + 2) = pointer_2[2];
                *pointer_1 = *(uint128 *)pointer_2;
                result = value_4;
                pointer_2[2] = value_4;
                *(uint128 *)pointer_2 = wide_3;
            }
        }
    } else {
        if (value_1 >= result) {
            value_5 = *((uint64 *)pointer_1 + 2);
            wide_4 = *pointer_1;
            *((uint64 *)pointer_1 + 2) = pointer_2[2];
            *pointer_1 = *(uint128 *)pointer_2;
            pointer_2[2] = value_5;
            *(uint128 *)pointer_2 = wide_4;
            result = *pointer_3;
            if (*pointer_3 >= *pointer_2)
                return result;
            value_2 = pointer_2[2];
            wide_1 = *(uint128 *)pointer_2;
            pointer_2[2] = pointer_3[2];
            *(uint128 *)pointer_2 = *(uint128 *)pointer_3;
        } else {
            value_2 = *((uint64 *)pointer_1 + 2);
            wide_1 = *pointer_1;
            *((uint64 *)pointer_1 + 2) = pointer_3[2];
            *pointer_1 = *(uint128 *)pointer_3;
        }
        result = value_2;
        pointer_3[2] = value_2;
        *(uint128 *)pointer_3 = wide_1;
    }
    return result;
}

// Sorts small or nearly sorted entry ranges and reports success.
int64 try_insertion_sort_entries(int128 *pointer_1, char *text_1) {
    uint32 value_1;
    int value_2;
    int64 i, value_4, value_5, value_7, value_8, value_9, value_10, value_11;
    uint64 value_3;
    bool value_6;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    char *text_2;
    int128 *pointer_2;
    int128 *pointer_3;
    char *text_3;
    int128 *pointer_4;
    int128 *pointer_5;
    int128 *pointer_6;
    int128 *pointer_7;

    LOW8(value_1) = 1;
    switch (0xAAAAAAAAAAAAAAABLL * ((text_1 - (char *)pointer_1) >> 3)) {
    case 0uLL:
    case 1uLL:
        return value_1;
    case 2uLL:
        if (*((uint64 *)text_1 - 3) < *(uint64 *)pointer_1) {
            text_2 = text_1 - 24;
            value_7 = *((uint64 *)pointer_1 + 2);
            wide_1 = *pointer_1;
            *((uint64 *)pointer_1 + 2) = *((uint64 *)text_1 - 1);
            *pointer_1 = *(uint128 *)(text_1 - 24);
            *((uint64 *)text_2 + 2) = value_7;
            *(uint128 *)text_2 = wide_1;
        }
        break;
    case 3uLL:
        sort_three_entries(pointer_1, (uint64 *)pointer_1 + 3, (uint64 *)text_1 - 3);
        break;
    case 4uLL:
        sort_four_entries(pointer_1, (int128 *)((char *)pointer_1 + 24), pointer_1 + 3, (uint64 *)text_1 - 3);
        break;
    case 5uLL:
        pointer_2 = pointer_1 + 3;
        pointer_3 = (int128 *)((char *)pointer_1 + 72);
        pointer_7 = (int128 *)((char *)pointer_1 + 24);
        sort_four_entries(pointer_1, (int128 *)((char *)pointer_1 + 24), pointer_1 + 3, (uint64 *)pointer_1 + 9);
        if (*((uint64 *)text_1 - 3) < *((uint64 *)pointer_1 + 9)) {
            text_3 = text_1 - 24;
            value_8 = *((uint64 *)pointer_1 + 11);
            wide_2 = *pointer_3;
            *((uint64 *)pointer_1 + 11) = *((uint64 *)text_1 - 1);
            *pointer_3 = *(uint128 *)(text_1 - 24);
            *((uint64 *)text_3 + 2) = value_8;
            *(uint128 *)text_3 = wide_2;
            if (*(uint64 *)pointer_3 < *(uint64 *)pointer_2) {
                value_9 = *((uint64 *)pointer_1 + 8);
                wide_3 = *pointer_2;
                *((uint64 *)pointer_1 + 8) = *((uint64 *)pointer_1 + 11);
                *pointer_2 = *pointer_3;
                *((uint64 *)pointer_1 + 11) = value_9;
                *pointer_3 = wide_3;
                if (*(uint64 *)pointer_2 < *(uint64 *)pointer_7) {
                    value_10 = *((uint64 *)pointer_1 + 5);
                    wide_4 = *pointer_7;
                    *((uint64 *)pointer_1 + 5) = *((uint64 *)pointer_1 + 8);
                    *pointer_7 = *pointer_2;
                    *((uint64 *)pointer_1 + 8) = value_10;
                    *pointer_2 = wide_4;
                    if (*((uint64 *)pointer_1 + 3) < *(uint64 *)pointer_1) {
                        value_11 = *((uint64 *)pointer_1 + 2);
                        wide_5 = *pointer_1;
                        *((uint64 *)pointer_1 + 2) = *((uint64 *)pointer_1 + 5);
                        *pointer_1 = *pointer_7;
                        *((uint64 *)pointer_1 + 5) = value_11;
                        *pointer_7 = wide_5;
                    }
                }
            }
        }
        break;
    default:
        pointer_4 = pointer_1 + 3;
        sort_three_entries(pointer_1, (uint64 *)pointer_1 + 3, (uint64 *)pointer_1 + 6);
        pointer_5 = (int128 *)((char *)pointer_1 + 72);
        if ((char *)pointer_1 + 72 != text_1) {
            value_2 = 0;
            for (i = 72;; i += 24) {
                value_3 = *(uint64 *)pointer_5;
                if (*(uint64 *)pointer_5 < *(uint64 *)pointer_4) {
                    wide_6 = *(int128 *)((char *)pointer_5 + 8);
                    value_4 = i;
                    while (1) {
                        *(uint64 *)((char *)pointer_1 + value_4 + 16) = *(uint64 *)((char *)pointer_1 + value_4 - 8);
                        *(int128 *)((char *)pointer_1 + value_4) = *(int128 *)((char *)pointer_1 + value_4 - 24);
                        if (value_4 == 24)
                            break;
                        value_5 = value_4 - 24;
                        value_6 = value_3 < *(uint64 *)((char *)pointer_1 + value_4 - 48);
                        value_4 -= 24;
                        if (!value_6) {
                            pointer_6 = (int128 *)((char *)pointer_1 + value_5);
                            goto LABEL_18;
                        }
                    }
                    pointer_6 = pointer_1;
                LABEL_18:
                    *(uint64 *)pointer_6 = value_3;
                    *(int128 *)((char *)pointer_6 + 8) = wide_6;
                    if (++value_2 == 8)
                        break;
                }
                pointer_4 = pointer_5;
                pointer_5 = (int128 *)((char *)pointer_5 + 24);
                if (pointer_5 == (int128 *)text_1)
                    return value_1;
            }
            LOW8(value_1) = (char *)pointer_5 + 24 == text_1;
        }
        break;
    }
    return value_1;
}

// Puts four 24-byte entries in order.
uint64 sort_four_entries(int128 *pointer_1, int128 *pointer_2, int128 *pointer_3, uint64 *pointer_4) {
    uint64 result, value_1, value_3;
    int128 wide_1, wide_2, wide_3;
    int64 value_2;

    sort_three_entries(pointer_1, (uint64 *)pointer_2, (uint64 *)pointer_3);
    result = *pointer_4;
    if (*pointer_4 < *(uint64 *)pointer_3) {
        value_1 = *((uint64 *)pointer_3 + 2);
        wide_1 = *pointer_3;
        *((uint64 *)pointer_3 + 2) = pointer_4[2];
        *pointer_3 = *(uint128 *)pointer_4;
        pointer_4[2] = value_1;
        *(uint128 *)pointer_4 = wide_1;
        result = *(uint64 *)pointer_3;
        if (*(uint64 *)pointer_3 < *(uint64 *)pointer_2) {
            value_2 = *((uint64 *)pointer_2 + 2);
            wide_2 = *pointer_2;
            *((uint64 *)pointer_2 + 2) = *((uint64 *)pointer_3 + 2);
            *pointer_2 = *pointer_3;
            *((uint64 *)pointer_3 + 2) = value_2;
            *pointer_3 = wide_2;
            result = *(uint64 *)pointer_2;
            if (*(uint64 *)pointer_2 < *(uint64 *)pointer_1) {
                value_3 = *((uint64 *)pointer_1 + 2);
                wide_3 = *pointer_1;
                *((uint64 *)pointer_1 + 2) = *((uint64 *)pointer_2 + 2);
                *pointer_1 = *pointer_2;
                result = value_3;
                *((uint64 *)pointer_2 + 2) = value_3;
                *pointer_2 = wide_3;
            }
        }
    }
    return result;
}

// Clears some globals and registers an exit handler.
int64 initialize_timer_globals(void) {
    runtime_block_35d368 = 0;
    runtime_block_35d358 = 0;
    runtime_block_35d348 = 0;
    runtime_block_35d338 = 0;
    runtime_block_35d328 = 0;
    return_zero();
    return_zero();
    return return_zero();
}

// Frees a vector's storage.
int64 *free_vector_storage_first(int64 *pointer_1) {
    int64 value_1;
    int64 *result;

    result = pointer_1;
    value_1 = *pointer_1;
    if (value_1) {
        result[1] = value_1;
        return (int64 *)operator_delete();
    }
    return result;
}

// Destroys a tree node if it exists.
int64 destroy_string_tree_check(int64 arg_1, int64 arg_2) {
    int64 result;

    if (arg_2)
        return destroy_string_tree(arg_1, arg_2);
    empty_after_string_tree();
    return result;
}

// Recursively frees a tree with strings.
int64 destroy_string_tree(int64 arg_1, int64 arg_2) {
    destroy_string_tree_check(arg_1, *(uint64 *)arg_2);
    destroy_string_tree_check(arg_1, AT(uint64, arg_2, 8));
    if ((AT(uint8, arg_2, 32) & 1) != 0)
        operator_delete();
    return operator_delete();
}

// Does nothing.
void empty_after_string_tree(void) {
    ;
}

// Destroys a tree node if it exists.
int64 destroy_vector_tree_check(int64 arg_1, int64 arg_2) {
    int64 result;

    if (arg_2)
        return destroy_vector_tree(arg_1, (uint64 *)arg_2);
    empty_after_vector_tree();
    return result;
}

// Recursively frees a tree whose nodes hold vectors.
int64 destroy_vector_tree(int64 arg_1, uint64 *pointer_1) {
    int64 value_1;

    destroy_vector_tree_check(arg_1, *pointer_1);
    destroy_vector_tree_check(arg_1, pointer_1[1]);
    value_1 = pointer_1[5];
    if (value_1) {
        pointer_1[6] = value_1;
        operator_delete();
    }
    return operator_delete();
}

// Does nothing.
void empty_after_vector_tree(void) {
    ;
}

// Destroys a tree node if it exists.
int64 destroy_object_tree_check(int64 arg_1, int64 arg_2) {
    int64 result;

    if (arg_2)
        return destroy_object_tree(arg_1, (uint64 *)arg_2);
    empty_after_object_tree();
    return result;
}

// Recursively frees a tree whose nodes hold objects.
int64 destroy_object_tree(int64 arg_1, uint64 *pointer_1) {
    destroy_object_tree_check(arg_1, *pointer_1);
    destroy_object_tree_check(arg_1, pointer_1[1]);
    destroy_shape_record(pointer_1 + 4);
    return operator_delete();
}

// Does nothing.
void empty_after_object_tree(void) {
    ;
}

// Raises the vector length error.
int64 throw_font_index_vector_error(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_integer_vector(aVector, value_1);
}

extern _UNKNOWN inside_4821e;

// Allocates room for 4-byte elements. Careful: it goes on inside of another function, and this C does not show
// what it hands over; the ELF uses the exact code.
int64 allocate_integer_vector(int64 arg_1, uint64 arg_2) {
    if (arg_2 >> 62) {
        throw_bad_array_new_length();
        continue_at(inside_4821e);
    }
    return operator_new(4 * arg_2);
}

// Recursively frees a tree of strings.
int64 destroy_name_tree(int64 arg_1) {
    int64 result;

    if (arg_1) {
        destroy_name_tree(*(uint64 *)arg_1);
        destroy_name_tree(AT(uint64, arg_1, 8));
        if ((AT(uint8, arg_1, 32) & 1) != 0)
            operator_delete();
        return operator_delete();
    }
    return result;
}

// Builds a string object from a character range.
char construct_string_from_range(int64 *pointer_1, uint8 *picture_name_table, uint8 *strchr_2, uint64 arg_1) {
    int64 value_1, operator_new_2;
    uint8 *strchr_3;
    uint8 *picture_name_table_2;
    int64 *pointer_2;

    pointer_2 = pointer_1;
    if (arg_1 >= 0xFFFFFFFFFFFFFFF8LL) {
        basic_string_append(pointer_1, picture_name_table);
        goto LABEL_8;
    }
    strchr_3 = strchr_2;
    picture_name_table_2 = picture_name_table;
    if (arg_1 > 0x16) {
        value_1 = 26;
        if ((arg_1 | 7) != 0x17)
            value_1 = (arg_1 | 7) + 1;
        operator_new_2 = operator_new(value_1);
        pointer_1[2] = operator_new_2;
        *pointer_1 = value_1 | 1;
        pointer_1[1] = arg_1;
        pointer_2 = (int64 *)operator_new_2;
        goto LABEL_10;
    }
    *(uint8 *)pointer_1 = 2 * arg_1;
    while (1) {
        pointer_2 = (int64 *)((char *)pointer_2 + 1);
    LABEL_10:
        if (picture_name_table_2 == strchr_3)
            break;
    LABEL_8:
        LOW8(operator_new_2) = *picture_name_table_2;
        *(uint8 *)pointer_2 = *picture_name_table_2++;
    }
    *(uint8 *)pointer_2 = 0;
    return operator_new_2;
}

// Creates a vector of 24-byte elements of a given length.
uint64 create_string_vector(int64 arg_1, int64 arg_2) {
    int64 value_1;
    uint64 result;

    *(uint128 *)arg_1 = 0;
    AT(uint64, arg_1, 16) = 0;
    if (arg_2) {
        reserve_string_vector((int64 *)arg_1, arg_2);
        value_1 = AT(uint64, arg_1, 8);
        memset();
        result = value_1 + 24 * ((24 * arg_2 - 24) / 0x18uLL) + 24;
        AT(uint64, arg_1, 8) = result;
    }
    return result;
}

extern _UNKNOWN inside_6eee4;

// Grows or shrinks a vector of 24-byte elements. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
uint64 resize_string_vector(uint64 *pointer_1, uint64 arg_1) {
    uint64 value_1, result;

    value_1 = 0xAAAAAAAAAAAAAAABLL * ((int64)(pointer_1[1] - *pointer_1) >> 3);
    result = arg_1 - value_1;
    if (arg_1 > value_1)
        continue_at(inside_6eee4);
    if (arg_1 < value_1) {
        result = *pointer_1 + 24 * arg_1;
        pointer_1[1] = result;
    }
    return result;
}

// Allocates a vector of 24-byte elements. Careful: this C does not know where the original gets rdx from; the
// ELF uses the exact code.
int64 reserve_string_vector(int64 *pointer_1, uint64 arg_1) {
    uint64 append_default_strings_2;
    int64 value_1, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_1 >= 0xAAAAAAAAAAAAAABLL) {
        throw_string_vector_error();
        __debugbreak();
    }
    append_default_strings_2 = append_default_strings((uint64 *)pointer_1 + 2, arg_1);
    *pointer_1 = append_default_strings_2;
    pointer_1[1] = append_default_strings_2;
    result = append_default_strings_2 + 24 * value_1;
    pointer_1[2] = result;
    return result;
}

// Raises the vector length error.
int64 throw_string_vector_error(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return append_default_strings((uint64 *)aVector, value_1);
}

// Adds empty elements to the vector, growing if needed.
uint64 append_default_strings(uint64 *pointer_1, uint64 arg_1) {
    uint64 result, value_1, value_2, value_3, value_4, append_default_strings_2, value_6, value_7, value_8, value_9;
    int64 value_5, value_10;
    char *text_1;

    if (arg_1 < 0xAAAAAAAAAAAAAABLL)
        return operator_new(24 * arg_1);
    throw_bad_array_new_length();
    value_1 = pointer_1[1];
    if (0xAAAAAAAAAAAAAAABLL * ((int64)(pointer_1[2] - value_1) >> 3) >= arg_1) {
        result = memset();
        pointer_1[1] = value_1 + 24 * ((24 * arg_1 - 24) / 0x18) + 24;
    } else {
        value_2 = 0xAAAAAAAAAAAAAAALL;
        value_3 = 0xAAAAAAAAAAAAAAABLL * ((int64)(value_1 - *pointer_1) >> 3);
        value_4 = value_3 + arg_1;
        if (value_3 + arg_1 > 0xAAAAAAAAAAAAAAALL) {
            throw_string_vector_error();
            if ((block_366680 & 1) != 0)
                value_10 = *((uint64 *)&block_366680 + 1);
            else
                value_10 = (uint8)block_366680 >> 1;
            if (value_10) {
                if ((block_366680 & 1) != 0)
                    text_1 = (char *)long_366690;
                else
                    text_1 = (char *)&block_366680 + 1;
                return copy_text_to_buffer(text_1, pointer_1, 0xAAAAAAAA);
            } else {
                return 0;
            }
        } else {
            if (0x5555555555555556LL * ((int64)(pointer_1[2] - *pointer_1) >> 3) > value_4)
                value_4 = 0x5555555555555556LL * ((int64)(pointer_1[2] - *pointer_1) >> 3);
            if (0xAAAAAAAAAAAAAAABLL * ((int64)(pointer_1[2] - *pointer_1) >> 3) < 0x555555555555555LL)
                value_2 = value_4;
            if (value_2) {
                append_default_strings_2 = append_default_strings(pointer_1 + 2, value_2);
            } else {
                append_default_strings_2 = 0;
                value_5 = 0;
            }
            value_6 = append_default_strings_2 + 24 * value_3;
            value_7 = append_default_strings_2 + 24 * value_5;
            memset();
            result = value_6 + 24 * ((24 * arg_1 - 24) / 0x18) + 24;
            value_8 = *pointer_1;
            value_9 = pointer_1[1];
            if (value_9 != *pointer_1) {
                do {
                    *(uint64 *)(value_6 - 8) = *(uint64 *)(value_9 - 8);
                    *(uint128 *)(value_6 - 24) = *(uint128 *)(value_9 - 24);
                    value_6 -= 24LL;
                    value_9 -= 24LL;
                } while (value_9 != value_8);
                value_9 = *pointer_1;
            }
            *pointer_1 = value_6;
            pointer_1[1] = result;
            pointer_1[2] = value_7;
            if (value_9)
                return operator_delete();
        }
    }
    return result;
}

// Clears a static vector and registers cleanup.
int64 initialize_catalog_globals(void) {
    return_zero();
    block_366680 = 0;
    long_366690 = 0;
    return return_zero();
}

// Frees a vector held inside an object.
int64 free_vector_at_offset_first(int64 arg_1) {
    int64 result, value_1;

    result = arg_1;
    value_1 = AT(uint64, arg_1, 24);
    if (value_1) {
        AT(uint64, result, 32) = value_1;
        return operator_delete();
    }
    return result;
}

// Clears a static vector and registers cleanup.
int64 initialize_capture_globals(void) {
    block_367ae8 = 0;
    long_367af8 = 0;
    return return_zero();
}

// Frees a vector held inside an object.
int64 free_vector_at_offset_second(int64 arg_1) {
    int64 result, value_1;

    result = arg_1;
    value_1 = AT(uint64, arg_1, 24);
    if (value_1) {
        AT(uint64, result, 32) = value_1;
        return operator_delete();
    }
    return result;
}

// Frees the nodes and buckets of a hash map.
int64 destroy_picture_hash_map(void) {
    int64 result, value_1;
    uint64 *pointer_1;
    uint64 *pointer_2;

    result = throw_length_error(aVector);
    pointer_1 = *(uint64 **)&aNoRoomForS[9];
    if (*(uint64 *)&aNoRoomForS[9]) {
        do {
            pointer_2 = (uint64 *)*pointer_1;
            result = operator_delete();
            pointer_1 = pointer_2;
        } while (pointer_2);
    }
    value_1 = *(uint64 *)aVector;
    *(uint64 *)aVector = 0;
    if (value_1)
        return operator_delete();
    return result;
}

extern _UNKNOWN inside_82f96;

// Looks up a number in a hash map. Careful: it goes on inside of another function, and this C does not show what
// it hands over; the ELF uses the exact code.
int64 find_picture_map_node(int64 arg_1, int *pointer_1) {
    uint64 value_1, value_2, value_4;
    int64 value_3;

    value_1 = AT(uint64, arg_1, 8);
    if (!value_1)
        continue_at(inside_82f96);
    value_2 = *pointer_1;
    value_3 = ((value_1 - ((value_1 >> 1) & 0x5555555555555555LL)) & 0x3333333333333333LL) +
              (((value_1 - ((value_1 >> 1) & 0x5555555555555555LL)) >> 2) & 0x3333333333333333LL) +
              ((((value_1 - ((value_1 >> 1) & 0x5555555555555555LL)) & 0x3333333333333333LL) +
                (((value_1 - ((value_1 >> 1) & 0x5555555555555555LL)) >> 2) & 0x3333333333333333LL)) >>
               4);
    value_4 = (0x101010101010101LL * (value_3 & 0xF0F0F0F0F0F0F0FuLL)) >> 56;
    if (value_4 <= 1)
        return (int64)find_hash_table_node((uint64 *)arg_1, value_2 & (value_1 - 1), value_3, value_2, value_1, value_4);
    if (value_1 > value_2)
        return (int64)find_hash_table_node((uint64 *)arg_1, value_2, value_3, value_2, value_1, value_4);
    return (int64)find_hash_table_node((uint64 *)arg_1, value_2 % value_1, value_2 % value_1, value_2, value_1, value_4);
}

// Probably: walks one hash bucket and returns the node whose key matches.
int64 *find_hash_table_node(uint64 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, uint64 arg_4, uint32 arg_5) {
    int64 i;
    uint64 value_1;
    int64 *pointer_2;

    pointer_2 = *(int64 **)(*pointer_1 + 8 * arg_1);
    if (pointer_2) {
        for (i = *pointer_2; i; i = *(uint64 *)i) {
            value_1 = AT(uint64, i, 8);
            if (value_1 == arg_3) {
                if (AT(uint32, i, 16) == (uint32)arg_3)
                    return (int64 *)i;
            } else {
                if (arg_5 > 1) {
                    if (value_1 >= arg_4)
                        value_1 %= arg_4;
                } else {
                    value_1 &= arg_4 - 1;
                }
                if (value_1 != arg_1)
                    return 0;
            }
        }
    }
    return 0;
}

// Probably: inserts a key into a hash table if missing and returns the node and an inserted flag.
int64 insert_unique_hash_entry(int64 arg_1, int64 *pointer_1, int *pointer_2, vec_f4 vector_1_in, double amount_1, double amount_2,
                               int64 arg_2, uint32 **pointer_3) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    uint64 value_1, value_2, value_3, value_4, value_5, value_7, value_9, value_10, value_11, value_13, value_15;
    int64 operator_new_2, value_6, value_12, result;
    double amount_3;
    int64 value_8;
    char value_14;
    int64 *pointer_4;
    uint32 **pointer_5;
    int64 *pointer_6;
    int64 *operator_new_3;

    value_1 = *pointer_2;
    value_2 = pointer_1[1];
    if (!value_2) {
        pointer_4 = pointer_1;
        pointer_5 = pointer_3;
        goto LABEL_19;
    }
    value_3 = (0x101010101010101LL * ((((value_2 - ((value_2 >> 1) & 0x5555555555555555LL)) & 0x3333333333333333LL) +
                                       (((value_2 - ((value_2 >> 1) & 0x5555555555555555LL)) >> 2) & 0x3333333333333333LL) +
                                       ((((value_2 - ((value_2 >> 1) & 0x5555555555555555LL)) & 0x3333333333333333LL) +
                                         (((value_2 - ((value_2 >> 1) & 0x5555555555555555LL)) >> 2) & 0x3333333333333333LL)) >>
                                        4)) &
                                      0xF0F0F0F0F0F0F0FLL)) >>
              56;
    if (value_3 > 1) {
        value_4 = *pointer_2;
        if (value_2 <= value_1)
            value_4 = value_1 % value_2;
    } else {
        value_4 = value_1 & (value_2 - 1);
    }
    pointer_6 = *(int64 **)(*pointer_1 + 8 * value_4);
    value_15 = value_4;
    if (!pointer_6 || (operator_new_2 = *pointer_6) == 0) {
    LABEL_18:
        pointer_4 = pointer_1;
        pointer_5 = pointer_3;
    LABEL_19:
        operator_new_2 = operator_new(24);
        *(uint64 *)operator_new_2 = 0;
        AT(uint64, operator_new_2, 8) = value_1;
        AT(uint32, operator_new_2, 16) = **pointer_5;
        AT(uint32, operator_new_2, 20) = 0;
        value_6 = pointer_4[3] + 1;
        if (value_6 < 0)
            vector_1.m128_f32[0] = (float)(int)(((uint64)value_6 >> 1) | value_6 & 1) + (float)(int)(((uint64)value_6 >> 1) | value_6 & 1);
        else
            vector_1.m128_f32[0] = (float)(int)value_6;
        value_7 = value_15;
        if ((value_2 & 0x8000000000000000LL) != 0LL)
            *(float *)&amount_2 = (float)(int)((value_2 >> 1) | value_2 & 1) + (float)(int)((value_2 >> 1) | value_2 & 1);
        else
            *(float *)&amount_2 = (float)(int)value_2;
        *(uint64 *)&amount_3 = *((uint32 *)pointer_4 + 8);
        if (!value_2 || (*(float *)&amount_2 = *(float *)&amount_2 * *(float *)&amount_3, vector_1.m128_f32[0] > *(float *)&amount_2)) {
            value_8 = 1;
            if (value_2 >= 3)
                value_8 = ((value_2 - 1) & value_2) != 0;
            value_9 = (2 * value_2) | value_8;
            vector_1.m128_f32[0] = vector_1.m128_f32[0] / *(float *)&amount_3;
            vector_1.m128_u64[0] = mm_round_ss(vector_1, vector_1, 10).m128_u64[0];
            value_10 = (uint32)(int)vector_1.m128_f32[0];
            vector_1.m128_f32[0] = vector_1.m128_f32[0] - *(float *)&int_16c770;
            value_11 = value_10;
            if (value_9 > value_10)
                value_11 = value_9;
            ((uint64 (*)())rehash_hash_table)(pointer_4, value_11, *(double *)vector_1.m128_u64, amount_3, amount_2);
            value_2 = pointer_4[1];
            if (((value_2 - 1) & value_2) != 0) {
                if (value_2 <= value_1)
                    value_7 = value_1 % value_2;
                else
                    value_7 = value_1;
            } else {
                value_7 = value_1 & (value_2 - 1);
            }
        }
        value_12 = *pointer_4;
        operator_new_3 = *(int64 **)(*pointer_4 + 8 * value_7);
        if (operator_new_3) {
            *(uint64 *)operator_new_2 = *operator_new_3;
        } else {
            *(uint64 *)operator_new_2 = pointer_4[2];
            pointer_4[2] = operator_new_2;
            *(uint64 *)(value_12 + 8 * value_7) = pointer_4 + 2;
            if (!*(uint64 *)operator_new_2) {
            LABEL_45:
                ++pointer_4[3];
                value_14 = 1;
                goto LABEL_46;
            }
            value_13 = *(uint64 *)(*(uint64 *)operator_new_2 + 8LL);
            if (((value_2 - 1) & value_2) != 0) {
                if (value_13 >= value_2)
                    value_13 %= value_2;
            } else {
                value_13 &= value_2 - 1;
            }
            operator_new_3 = (int64 *)(*pointer_4 + 8 * value_13);
        }
        *operator_new_3 = operator_new_2;
        goto LABEL_45;
    }
    while (1) {
        value_5 = AT(uint64, operator_new_2, 8);
        if (value_5 == value_1)
            break;
        if ((uint32)value_3 > 1) {
            if (value_5 >= value_2)
                value_5 %= value_2;
        } else {
            value_5 &= value_2 - 1;
        }
        if (value_5 != value_4)
            goto LABEL_18;
    LABEL_17:
        operator_new_2 = *(uint64 *)operator_new_2;
        if (!operator_new_2)
            goto LABEL_18;
    }
    if (AT(uint32, operator_new_2, 16) != (uint32)value_1)
        goto LABEL_17;
    value_14 = 0;
LABEL_46:
    result = arg_1;
    *(uint64 *)arg_1 = operator_new_2;
    AT(uint8, arg_1, 8) = value_14;
    return result;
}

// Changes a hash table's bucket count and relinks every node.
uint64 rehash_hash_table(int64 arg_1, uint64 arg_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    uint64 result, value_1, value_2, value_5, value_6, value_7, value_8, value_9, value_10, value_11;
    int64 value_3, value_4, operator_new_2, savedregs;
    uint64 *pointer_1;
    uint64 *pointer_2;

    value_1 = 2;
    if (arg_2 != 1) {
        result = arg_2 - 1;
        if (((arg_2 - 1) & arg_2) != 0) {
            result = next_prime_number(arg_2);
            value_1 = result;
        } else {
            value_1 = arg_2;
        }
    }
    value_2 = AT(uint64, arg_1, 8);
    if (value_1 > value_2)
        goto LABEL_51;
    if (value_1 < value_2) {
        value_3 = AT(uint64, arg_1, 24);
        if (value_3 < 0) {
            value_4 = (AT(uint64, arg_1, 24) >> 1) | AT(uint64, arg_1, 24) & 1LL;
            vector_1.m128_f32[0] = (float)(int)value_4 + (float)(int)value_4;
        } else {
            vector_1.m128_f32[0] = (float)(int)value_3;
        }
        vector_1.m128_f32[0] = vector_1.m128_f32[0] / AT(float, arg_1, 32);
        value_5 = (uint32)(int)mm_round_ss(vector_1, vector_1, 10).m128_f32[0];
        value_6 = value_5;
        if (value_2 < 3 ||
            (uint32)((0x101010101010101LL * ((((value_2 - ((value_2 >> 1) & 0x5555555555555555LL)) & 0x3333333333333333LL) +
                                              (((value_2 - ((value_2 >> 1) & 0x5555555555555555LL)) >> 2) & 0x3333333333333333LL) +
                                              ((((value_2 - ((value_2 >> 1) & 0x5555555555555555LL)) & 0x3333333333333333LL) +
                                                (((value_2 - ((value_2 >> 1) & 0x5555555555555555LL)) >> 2) & 0x3333333333333333LL)) >>
                                               4)) &
                                             0xF0F0F0F0F0F0F0FLL)) >>
                     32) >>
                24 > 1) {
            result = next_prime_number(value_5);
        } else {
            _BitScanReverse64(&value_7, value_5 - 1);
            result = 1LL << -(value_7 ^ 0x3F);
            if (value_6 < 2)
                result = value_6;
        }
        if (value_1 <= result)
            value_1 = result;
        if (value_1 < value_2) {
        LABEL_51:
            savedregs = (int64)&savedregs;
            if (!value_1) {
                value_11 = *(uint64 *)arg_1;
                *(uint64 *)arg_1 = 0;
                if (value_11)
                    result = operator_delete();
                AT(uint64, arg_1, 8) = 0;
                return result;
            }
            if (value_1 >> 61) {
                throw_bad_array_new_length();
                block_383b90 = 0;
                long_383ba0 = 0;
                return_zero();
                block_383ba8 = 0;
                runtime_data_383bb8 = 0;
                block_383bc8 = 0;
                return_zero();
                block_383bd8 = 0;
                long_383be8 = 0;
                return_zero();
                block_383bf0 = 0;
                long_383c00 = 0;
                return return_zero();
            }
            operator_new_2 = operator_new(8 * value_1);
            value_8 = *(uint64 *)arg_1;
            *(uint64 *)arg_1 = operator_new_2;
            if (value_8)
                operator_delete();
            AT(uint64, arg_1, 8) = value_1;
            for (result = 0; result != value_1; ++result)
                *(uint64 *)(*(uint64 *)arg_1 + 8 * result) = 0;
            pointer_1 = *(uint64 **)(arg_1 + 16);
            if (pointer_1) {
                value_9 = pointer_1[1];
                value_10 =
                    (0x101010101010101LL * ((((value_1 - ((value_1 >> 1) & 0x5555555555555555LL)) & 0x3333333333333333LL) +
                                             (((value_1 - ((value_1 >> 1) & 0x5555555555555555LL)) >> 2) & 0x3333333333333333LL) +
                                             ((((value_1 - ((value_1 >> 1) & 0x5555555555555555LL)) & 0x3333333333333333LL) +
                                               (((value_1 - ((value_1 >> 1) & 0x5555555555555555LL)) >> 2) & 0x3333333333333333LL)) >>
                                              4)) &
                                            0xF0F0F0F0F0F0F0FLL)) >>
                    56;
                if (value_10 > 1) {
                    if (value_9 >= value_1)
                        value_9 %= value_1;
                } else {
                    value_9 &= value_1 - 1;
                }
                result = *(uint64 *)arg_1;
                *(uint64 *)(*(uint64 *)arg_1 + 8 * value_9) = arg_1 + 16;
                pointer_2 = (uint64 *)*pointer_1;
                if (*pointer_1) {
                    do {
                        result = pointer_2[1];
                        if ((uint32)value_10 > 1) {
                            if (result >= value_1)
                                result %= value_1;
                        } else {
                            result &= value_1 - 1;
                        }
                        if (result != value_9) {
                            if (!*(uint64 *)(*(uint64 *)arg_1 + 8 * result)) {
                                *(uint64 *)(*(uint64 *)arg_1 + 8 * result) = pointer_1;
                                goto LABEL_44;
                            }
                            *pointer_1 = *pointer_2;
                            *pointer_2 = **(uint64 **)(*(uint64 *)arg_1 + 8 * result);
                            **(uint64 **)(*(uint64 *)arg_1 + 8 * result) = pointer_2;
                            pointer_2 = pointer_1;
                        }
                        result = value_9;
                    LABEL_44:
                        pointer_1 = pointer_2;
                        pointer_2 = (uint64 *)*pointer_2;
                        value_9 = result;
                    } while (pointer_2);
                }
            }
        }
    }
    return result;
}

// Returns true.
char return_true_stub(void) {
    return 1;
}

// Returns true in a script when the argument is zero.
int64 is_null_id_in_script(int64 arg_1) {
    return (uint8)is_on_script_thread() & ((uint32)arg_1 == 0);
}

// Returns zero.
int64 return_zero_stub_8a9cc(void) {
    return 0;
}

// Returns minus one.
int64 return_minus_one_stub_8a9d4(void) {
    return 0xFFFFFFFFLL;
}

// Frees the storage of a vector.
int64 *destroy_picture_vector(int64 *pointer_1) {
    int64 value_1;
    int64 *result;

    result = pointer_1;
    value_1 = *pointer_1;
    if (value_1) {
        result[1] = value_1;
        return (int64 *)operator_delete();
    }
    return result;
}

// Frees the storage of another vector.
int64 *destroy_sprite_swap_vector(int64 *pointer_1) {
    int64 value_1;
    int64 *result;

    result = pointer_1;
    value_1 = *pointer_1;
    if (value_1) {
        result[1] = value_1;
        return (int64 *)operator_delete();
    }
    return result;
}

// Probably: enumerates items and writes their names and values into a caller's array.
int64 fill_enumerated_entry_list(int arg_1, int64 arg_2, int arg_3) {
    int64 value_1, value_6, value_7;
    int value_2, value_3, value_4, value_5, value_10, value_11, value_12;
    char value_8, value_9;

    value_10 = arg_3;
    value_1 = arg_2;
    value_2 = arg_1;
    value_3 = 0;
    if (get_loose_file_info(0, &value_7)) {
        value_4 = 1;
        value_3 = 0;
        value_11 = arg_1;
        do {
            value_5 = 67;
            if (!value_8)
                if (!value_2 || value_5 == value_2) {
                    if (value_1 && value_3 < value_10) {
                        value_12 = value_3;
                        strrchr();
                        if (!strrchr())
                            strlen();
                        value_6 = 280LL * value_12;
                        value_1 = arg_2;
                        measure_text_length_import();
                        *(uint32 *)(arg_2 + value_6 + 256) = hash_name_if_present((uint8 *)(arg_2 + value_6));
                        *(uint32 *)(arg_2 + value_6 + 260) = value_5;
                        value_3 = value_12;
                        *(uint64 *)(arg_2 + value_6 + 264) = hash_picture_name(arg_2 + value_6);
                        *(uint32 *)(arg_2 + value_6 + 276) = 2 - (value_9 == 0);
                        value_2 = value_11;
                    }
                    ++value_3;
                }
        } while (get_loose_file_info(value_4++, &value_7));
    }
    return (uint32)value_3;
}

// Probably: small thunk raising the vector length error.
int64 throw_vector_length_error_8c2fc(void) {
    uint64 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    pointer_1 = 0;
    throw_length_error(aVector);
    return swap_game_texture(aVector, pointer_1);
}

// Probably: small thunk raising the vector length error.
int64 throw_swap_list_length_error(void) {
    uint64 value_1;
    int64 value_2;
    uint32 value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    throw_length_error(aVector);
    return apply_store_replacements(aVector, value_1, value_2, value_3);
}

// Inserts a range of pointers into a vector.
int64 insert_pointer_range(uint64 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_3, value_5, value_6, value_8, value_9, pointer_vector, value_10, value_11, value_12, value_13, value_14, value_15,
        value_16;
    int64 value_17, value_18, value_19, value_20, value_21, value_22, value_23, value_24, value_25, value_26, value_27, value_28;
    uint64 value_2, value_4, value_7;
    uint64 *pointer_2;
    uint64 *pointer_3;
    uint64 *pointer_4;
    uint64 *pointer_5;
    int64 *pointer_6;

    value_1 = arg_1;
    if (arg_4 <= 0)
        return value_1;
    pointer_2 = pointer_1;
    value_2 = pointer_1[1];
    if ((int64)(pointer_1[2] - value_2) >> 3 >= arg_4) {
        value_11 = (int64)(value_2 - arg_1) >> 3;
        if (value_11 >= arg_4) {
            value_12 = arg_2 + 8 * arg_4;
            pointer_3 = (uint64 *)pointer_1[1];
        } else {
            value_12 = arg_2 + value_2 - arg_1;
            value_13 = arg_3 - value_12;
            if (arg_3 != value_12) {
                value_28 = arg_2 + value_2 - arg_1;
                memmove();
                value_12 = value_28;
                pointer_2 = pointer_1;
                value_1 = arg_1;
            }
            pointer_3 = (uint64 *)(value_2 + value_13);
            pointer_2[1] = pointer_3;
            if (value_11 <= 0)
                return value_1;
        }
        pointer_4 = &pointer_3[-arg_4];
        pointer_5 = pointer_3;
        if ((uint64)pointer_4 < value_2) {
            pointer_5 = pointer_3;
            do
                *pointer_5++ = *pointer_4++;
            while ((uint64)pointer_4 < value_2);
        }
        pointer_2[1] = pointer_5;
        if (pointer_3 != (uint64 *)(value_1 + 8 * arg_4)) {
            value_14 = value_1;
            value_15 = value_12;
            memmove();
            value_12 = value_15;
            value_1 = value_14;
        }
        if (value_12 != arg_2) {
            value_16 = value_1;
            memmove();
            return value_16;
        }
        return value_1;
    }
    value_3 = *pointer_1;
    value_4 = arg_4 + ((int64)(value_2 - *pointer_1) >> 3);
    if (!(value_4 >> 61)) {
        value_5 = arg_1 - value_3;
        value_6 = pointer_1[2] - value_3;
        value_7 = value_6 >> 2;
        if (value_6 >> 2 <= value_4)
            value_7 = value_4;
        if ((uint64)value_6 >= 0x7FFFFFFFFFFFFFF8LL)
            value_7 = 0x1FFFFFFFFFFFFFFFLL;
        value_8 = value_5 >> 3;
        if (value_7) {
            value_9 = value_1;
            pointer_vector = allocate_pointer_vector((int64)(pointer_1 + 2), value_7);
            value_1 = value_9;
        } else {
            pointer_vector = 0;
            value_10 = 0;
        }
        value_17 = pointer_vector + 8 * value_8;
        value_18 = value_17 + 8 * arg_4;
        value_19 = 8 * arg_4;
        value_20 = 0;
        do {
            AT(uint64, value_17, value_20) = AT(uint64, arg_2, value_20);
            value_20 += 8;
        } while (value_19 != value_20);
        pointer_6 = pointer_1;
        value_21 = *pointer_1;
        value_22 = value_17;
        if (*pointer_1 != value_1) {
            value_22 = value_17;
            value_23 = value_1;
            do {
                value_24 = *(uint64 *)(value_23 - 8);
                value_23 -= 8;
                *(uint64 *)(value_22 - 8) = value_24;
                value_22 -= 8;
            } while (value_23 != value_21);
        }
        value_25 = pointer_vector + 8 * value_10;
        value_26 = pointer_1[1] - value_1;
        if (value_26) {
            memmove();
            pointer_6 = pointer_1;
        }
        value_27 = *pointer_6;
        *pointer_6 = value_22;
        pointer_6[1] = value_26 + value_18;
        pointer_6[2] = value_25;
        if (value_27)
            operator_delete();
        return value_17;
    }
    throw_entry_vector_length_error();
    return reset_replacement_pointer(pointer_1, arg_1);
}

// Fills a C++ string object with a number of bytes.
int64 assign_string_bytes(uint64 *hash_string, uint64 arg_1, uint8 arg_2) {
    int64 result, value_1, operator_new_3, value_2;
    uint32 value_3;
    int value_4;
    char *operator_new_2;
    int64 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    pointer_1 = 0;
    if (arg_1 < 0xFFFFFFFFFFFFFFF8LL) {
        if (arg_1 >= 0x17) {
            value_1 = 26;
            if ((arg_1 | 7) != 0x17)
                value_1 = (arg_1 | 7) + 1;
            operator_new_3 = operator_new(value_1);
            hash_string[2] = operator_new_3;
            *hash_string = value_1 | 1;
            hash_string[1] = arg_1;
            operator_new_2 = (char *)operator_new_3;
        } else {
            result = (uint32)(2 * arg_1);
            *(uint8 *)hash_string = 2 * arg_1;
            operator_new_2 = (char *)hash_string + 1;
            if (!arg_1)
                goto LABEL_9;
        }
        result = memset();
    LABEL_9:
        operator_new_2[arg_1] = 0;
        return result;
    }
    basic_string_append(hash_string, arg_1);
    return register_vise_image(hash_string, (uint8 *)arg_1, value_2, value_3, value_4, pointer_1);
}

// Copies a vector of bits.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/runtime.s.
int64 *copy_bit_vector(int64 arg_1, int64 arg_2) {
    int64 value_1, value_8, value_9, value_10;
    uint64 value_2, value_3, value_5, value_7;
    int value_4, value_6;
    bool value_11;
    int64 *result;
    int64 *pointer_1;
    int64 *pointer_2;

    *(uint128 *)arg_1 = 0;
    AT(uint64, arg_1, 16) = 0;
    value_1 = AT(uint64, arg_2, 8);
    if (value_1) {
        if (value_1 < 0) {
            fill_graphics_path(arg_1, (uint32 *)arg_2);
            JUMPOUT(0xC4E01);
        }
        value_2 = (uint64)(value_1 - 1) >> 6;
        result = (int64 *)operator_new(8 * value_2 + 8);
        *(uint64 *)arg_1 = result;
        AT(uint64, arg_1, 8) = 0;
        AT(uint64, arg_1, 16) = value_2 + 1;
        pointer_1 = *(int64 **)arg_2;
        value_3 = AT(uint64, arg_2, 8);
        value_4 = value_3 & 0x3F;
        AT(uint64, arg_1, 8) = value_3;
        value_5 = 0;
        if (value_3 >= 0x41)
            value_5 = (value_3 - 1) >> 6;
        result[value_5] = 0;
        if (value_3 > 0x3F || (value_3 & 0x3F) != 0) {
            pointer_2 = &pointer_1[value_3 >> 6];
            value_6 = 0;
            value_7 = 0;
            do {
                value_8 = *pointer_1;
                value_9 = 1LL << value_6;
                if (_bittest64(&value_8, value_7))
                    value_10 = *result | value_9;
                else
                    value_10 = *result & ~value_9;
                *result = value_10;
                value_11 = (uint32)value_7 == 63;
                value_7 = (uint32)(value_7 + 1);
                pointer_1 += value_11;
                if (value_11)
                    value_7 = 0;
                value_11 = value_6++ == 63;
                result += value_11;
                if (value_11)
                    value_6 = 0;
            } while ((uint32)value_7 != value_4 || pointer_1 != pointer_2);
        }
    }
    return result;
}
#endif

// Raises the length error of a vector.
int64 throw_vector_length_error_c4e10(void) {
    uint32 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    pointer_1 = 0;
    throw_length_error(aVector);
    return fill_graphics_path(aVector, pointer_1);
}

// Copies a vector of 24-byte items.
int64 copy_vector_24_byte_items(int64 arg_1, int64 *pointer_1) {
    int64 value_1, value_2, result;

    *(uint128 *)arg_1 = 0;
    AT(uint64, arg_1, 16) = 0;
    value_1 = pointer_1[1] - *pointer_1;
    if (value_1) {
        reserve_24_byte_items((int64 *)arg_1, 0xAAAAAAAAAAAAAAABLL * (value_1 >> 3));
        value_2 = AT(uint64, arg_1, 8);
        result = memmove();
        AT(uint64, arg_1, 8) = value_1 + value_2;
    }
    return result;
}

// Copies a vector of 28-byte items.
int64 copy_vector_28_byte_items(int64 arg_1, int64 *pointer_1) {
    int64 value_1, value_2, result;

    *(uint128 *)arg_1 = 0;
    AT(uint64, arg_1, 16) = 0;
    value_1 = pointer_1[1] - *pointer_1;
    if (value_1) {
        reserve_28_byte_items((int64 *)arg_1, 0x6DB6DB6DB6DB6DB7LL * (value_1 >> 2));
        value_2 = AT(uint64, arg_1, 8);
        result = memmove();
        AT(uint64, arg_1, 8) = value_1 + value_2;
    }
    return result;
}

// Copies a vector of 20-byte items.
int64 copy_vector_20_byte_items(int64 arg_1, int64 *pointer_1) {
    int64 value_1, value_2, result;

    *(uint128 *)arg_1 = 0;
    AT(uint64, arg_1, 16) = 0;
    value_1 = pointer_1[1] - *pointer_1;
    if (value_1) {
        reserve_20_byte_items((int64 *)arg_1, 0xCCCCCCCCCCCCCCCDLL * (value_1 >> 2));
        value_2 = AT(uint64, arg_1, 8);
        result = memmove();
        AT(uint64, arg_1, 8) = value_1 + value_2;
    }
    return result;
}

// Copies a vector of 12-byte items.
int64 copy_vector_12_byte_items(int64 arg_1, int64 *pointer_1) {
    int64 value_1, value_2, result;

    *(uint128 *)arg_1 = 0;
    AT(uint64, arg_1, 16) = 0;
    value_1 = pointer_1[1] - *pointer_1;
    if (value_1) {
        reserve_12_byte_items((int64 *)arg_1, 0xAAAAAAAAAAAAAAABLL * (value_1 >> 2));
        value_2 = AT(uint64, arg_1, 8);
        result = memmove();
        AT(uint64, arg_1, 8) = value_1 + value_2;
    }
    return result;
}

// Allocates storage for a vector of 112-byte items. Careful: this C does not know where the original gets rdx
// from; the ELF uses the exact code.
int64 reserve_glyph_entry_vector(int64 *pointer_1, uint64 arg_1) {
    int64 result, value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_1 >= 0x24924924924924ALL) {
        throw_length_error(aVector);
        return allocate_112_byte_items(aVector, arg_1);
    } else {
        result = allocate_112_byte_items((int64)(pointer_1 + 2), arg_1);
        *pointer_1 = result;
        pointer_1[1] = result;
        pointer_1[2] = result + 112 * value_1;
    }
    return result;
}

// Allocates an array of 112-byte items.
int64 allocate_112_byte_items(int64 arg_1, uint64 arg_2) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_2 < 0x24924924924924ALL)
        return operator_new(112 * arg_2);
    throw_bad_array_new_length();
    return copy_glyph_entry(arg_1, arg_2, value_1);
}

// Copies a vector of 16-byte items.
int64 copy_vector_16_byte_items(int64 arg_1, int64 *pointer_1) {
    int64 value_1, value_2, result;

    *(uint128 *)arg_1 = 0;
    AT(uint64, arg_1, 16) = 0;
    value_1 = pointer_1[1] - *pointer_1;
    if (value_1) {
        reserve_16_byte_items((int64 *)arg_1, value_1 >> 4);
        value_2 = AT(uint64, arg_1, 8);
        result = memmove();
        AT(uint64, arg_1, 8) = value_1 + value_2;
    }
    return result;
}

// Allocates storage for a vector of 16-byte items. Careful: this C does not know where the original gets rdx
// from; the ELF uses the exact code.
int64 reserve_16_byte_items(int64 *pointer_1, uint64 arg_1) {
    int64 result, value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_1 >> 60) {
        throw_length_error(aVector);
        return allocate_16_byte_items(aVector, arg_1);
    } else {
        result = allocate_16_byte_items((int64)(pointer_1 + 2), arg_1);
        *pointer_1 = result;
        pointer_1[1] = result;
        pointer_1[2] = result + 16 * value_1;
    }
    return result;
}

// Allocates an array of 16-byte items.
int64 allocate_16_byte_items(int64 arg_1, uint64 arg_2) {
    if (arg_2 >> 60) {
        throw_bad_array_new_length();
        __debugbreak();
    }
    return operator_new(16 * arg_2);
}

// Allocates storage for a vector of 24-byte items. Careful: this C does not know where the original gets rdx
// from; the ELF uses the exact code.
int64 reserve_24_byte_items(int64 *pointer_1, uint64 arg_1) {
    int64 value_1, value_2, result;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    if (arg_1 >= 0xAAAAAAAAAAAAAABLL) {
        throw_length_error_24_byte_items();
        __debugbreak();
    }
    value_1 = allocate_24_byte_items((int64)(pointer_1 + 2), arg_1);
    *pointer_1 = value_1;
    pointer_1[1] = value_1;
    result = value_1 + 24 * value_2;
    pointer_1[2] = result;
    return result;
}

// Raises the vector length error for 24-byte items.
int64 throw_length_error_24_byte_items(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_24_byte_items(aVector, value_1);
}

// Allocates an array of 24-byte items.
int64 allocate_24_byte_items(int64 arg_1, uint64 arg_2) {
    if (arg_2 < 0xAAAAAAAAAAAAAABLL)
        return operator_new(24 * arg_2);
    throw_bad_array_new_length();
    return reserve_28_byte_items((int64 *)arg_1, arg_2);
}

// Allocates storage for a vector of 28-byte items. Careful: this C does not know where the original gets rdx
// from; the ELF uses the exact code.
int64 reserve_28_byte_items(int64 *pointer_1, uint64 arg_1) {
    int64 value_1, value_2, result;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    if (arg_1 >= 0x924924924924925LL) {
        throw_length_error_28_byte_items();
        __debugbreak();
    }
    value_1 = allocate_28_byte_items((int64)(pointer_1 + 2), arg_1);
    *pointer_1 = value_1;
    pointer_1[1] = value_1;
    result = 27 * value_2 + value_2 + value_1;
    pointer_1[2] = result;
    return result;
}

// Raises the vector length error for 28-byte items.
int64 throw_length_error_28_byte_items(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_28_byte_items(aVector, value_1);
}

// Allocates an array of 28-byte items.
int64 allocate_28_byte_items(int64 arg_1, uint64 arg_2) {
    if (arg_2 >= 0x924924924924925LL) {
        throw_bad_array_new_length();
        __debugbreak();
    }
    return operator_new(28 * arg_2);
}

// Allocates storage for a vector of 20-byte items. Careful: this C does not know where the original gets rdx
// from; the ELF uses the exact code.
int64 reserve_20_byte_items(int64 *pointer_1, uint64 arg_1) {
    int64 value_1, value_2, result;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    if (arg_1 >= 0xCCCCCCCCCCCCCCDLL) {
        throw_length_error_20_byte_items();
        __debugbreak();
    }
    value_1 = allocate_20_byte_items((int64)(pointer_1 + 2), arg_1);
    *pointer_1 = value_1;
    pointer_1[1] = value_1;
    result = value_1 + 20 * value_2;
    pointer_1[2] = result;
    return result;
}

// Raises the vector length error for 20-byte items.
int64 throw_length_error_20_byte_items(void) {
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    return allocate_20_byte_items(aVector, value_1);
}

// Allocates an array of 20-byte items.
int64 allocate_20_byte_items(int64 arg_1, uint64 arg_2) {
    if (arg_2 < 0xCCCCCCCCCCCCCCDLL)
        return operator_new(20 * arg_2);
    throw_bad_array_new_length();
    return reserve_12_byte_items((int64 *)arg_1, arg_2);
}

// Allocates storage for a vector of 12-byte items. Careful: this C does not know where the original gets rdx
// from; the ELF uses the exact code.
int64 reserve_12_byte_items(int64 *pointer_1, uint64 arg_1) {
    int64 gdiplus_string, value_1, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_1 >= 0x1555555555555556LL) {
        throw_length_error_12_byte_items(pointer_1, arg_1);
        __debugbreak();
    }
    gdiplus_string = measure_gdiplus_string((uint32 *)pointer_1 + 4, arg_1);
    *pointer_1 = gdiplus_string;
    pointer_1[1] = gdiplus_string;
    result = gdiplus_string + 12 * value_1;
    pointer_1[2] = result;
    return result;
}

// Raises the vector length error for 12-byte items.
int64 throw_length_error_12_byte_items(int64 arg_1, int arg_2) {
    throw_length_error(aVector);
    return measure_gdiplus_string(aVector, *(uint64 *)&arg_2);
}

// Never returns: raises a standard library error with a fixed text.
void __noreturn throw_length_error_127580(void) {
    throw_length_error((const char *)&pointer_1bd4d0 + 4293960901LL);
    BUG();
}

// Finds a key in a standard hash map or inserts a new node. Careful: this C does not know where the original
// gets xmm1, xmm3 from; the ELF uses the exact code.
int64 hash_map_find_or_insert(int64 arg_1, float *pointer_1, uint64 *pointer_2, double amount_1, int64 arg_2, uint64 **pointer_3) {
    uint64 value_1, value_2, value_3, value_4, value_5, value_6, value_8, value_9, prime_number, value_13, prime_number_2, value_15,
        value_16;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    int64 operator_new_2, value_7, value_11, value_14, result;
    float amount_2, amount_3, amount_4, amount_5;
    bool value_10;
    char value_12;
    float *pointer_4;
    uint64 **pointer_5;
    uint64 **pointer_6;
    uint64 *pointer_7;
    uint64 *pointer_8;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    memset_zero(vector_2);
    value_2 = *pointer_2;
    value_3 = *((uint64 *)pointer_1 + 1);
    value_16 = *pointer_2;
    if (!value_3) {
        pointer_4 = pointer_1;
        pointer_5 = pointer_3;
        goto LABEL_19;
    }
    value_4 = __popcnt(value_3);
    if (value_4 > 1) {
        value_1 = *pointer_2;
        if (value_2 >= value_3)
            value_1 = value_2 % value_3;
    } else {
        value_1 = value_2 & (value_3 - 1);
    }
    pointer_6 = *(uint64 ***)(*(uint64 *)pointer_1 + 8 * value_1);
    if (!pointer_6 || (pointer_7 = *pointer_6) == 0) {
    LABEL_18:
        pointer_4 = pointer_1;
        pointer_5 = pointer_3;
    LABEL_19:
        operator_new_2 = operator_new(64);
        value_6 = value_16;
        *(uint64 *)operator_new_2 = 0;
        pointer_7 = (uint64 *)operator_new_2;
        AT(uint64, operator_new_2, 8) = value_16;
        AT(uint64, operator_new_2, 16) = **pointer_5;
        AT(uint128, operator_new_2, 24) = 0u;
        AT(uint128, operator_new_2, 40) = 0u;
        AT(uint64, operator_new_2, 56) = 0;
        value_7 = *((uint64 *)pointer_4 + 3) + 1LL;
        if (value_7 < 0) {
            vector_3 = vector_1;
            vector_3.m128_f32[0] = (float)(((uint64)value_7 >> 1) | value_7 & 1) + (float)(((uint64)value_7 >> 1) | value_7 & 1);
        } else {
            vector_3 = vector_1;
            vector_3.m128_f32[0] = (float)value_7;
        }
        if ((value_3 & 0x8000000000000000LL) != 0LL) {
            amount_2 = (float)((value_3 >> 1) | value_3 & 1) + (float)((value_3 >> 1) | value_3 & 1);
            amount_3 = pointer_4[8];
        } else {
            amount_2 = (float)(int64)value_3;
            amount_3 = pointer_4[8];
            if (!value_3)
                goto LABEL_27;
        }
        if (vector_3.m128_f32[0] <= (float)(amount_3 * amount_2))
            goto LABEL_54;
    LABEL_27:
        vector_3.m128_f32[0] = vector_3.m128_f32[0] / amount_3;
        value_8 = 2;
        amount_4 = v_roundss(vector_3, vector_3, 10).m128_f32[0];
        value_9 = (int64)amount_4 | ((int64)amount_4 >> 63) & (int64)(float)(amount_4 - *(float *)&int_16c770);
        if (((value_3 < 3) | (uint8)((value_3 & (value_3 - 1)) != 0)) + 2 * value_3 > value_9)
            value_9 = ((value_3 < 3) | (uint8)((value_3 & (value_3 - 1)) != 0)) + 2 * value_3;
        if (value_9 != 1) {
            if ((value_9 & (value_9 - 1)) != 0) {
                prime_number = next_prime_number(value_9);
                value_6 = value_16;
                value_3 = *((uint64 *)pointer_4 + 1);
                value_8 = prime_number;
                value_10 = prime_number < value_3;
                if (prime_number > value_3)
                    goto LABEL_33;
                goto LABEL_35;
            }
            value_8 = value_9;
        }
        value_10 = value_8 < value_3;
        if (value_8 > value_3) {
        LABEL_33:
            hash_map_rehash((int64 *)pointer_4, value_8);
            value_6 = value_16;
        LABEL_49:
            value_3 = *((uint64 *)pointer_4 + 1);
            if ((value_3 & (value_3 - 1)) != 0) {
                if (value_6 >= value_3)
                    value_1 = value_6 % value_3;
                else
                    value_1 = value_6;
            } else {
                value_1 = value_6 & (value_3 - 1);
            }
        LABEL_54:
            value_14 = *(uint64 *)pointer_4;
            pointer_8 = *(uint64 **)(*(uint64 *)pointer_4 + 8 * value_1);
            if (pointer_8) {
                *pointer_7 = *pointer_8;
            } else {
                *pointer_7 = *((uint64 *)pointer_4 + 2);
                *((uint64 *)pointer_4 + 2) = pointer_7;
                *(uint64 *)(value_14 + 8 * value_1) = pointer_4 + 4;
                if (!*pointer_7) {
                LABEL_63:
                    ++*((uint64 *)pointer_4 + 3);
                    value_12 = 1;
                    goto LABEL_64;
                }
                value_15 = *(uint64 *)(*pointer_7 + 8LL);
                if ((value_3 & (value_3 - 1)) != 0) {
                    if (value_15 >= value_3)
                        value_15 %= value_3;
                } else {
                    value_15 &= value_3 - 1;
                }
                pointer_8 = (uint64 *)(*(uint64 *)pointer_4 + 8 * value_15);
            }
            *pointer_8 = pointer_7;
            goto LABEL_63;
        }
    LABEL_35:
        if (!value_10)
            goto LABEL_49;
        value_11 = *((uint64 *)pointer_4 + 3);
        if (value_11 < 0) {
            amount_5 = (float)((*((uint64 *)pointer_4 + 3) >> 1) | *((uint64 *)pointer_4 + 3) & 1uLL);
            vector_4 = vector_2;
            vector_4.m128_f32[0] = amount_5 + amount_5;
        } else {
            vector_4 = vector_2;
            vector_4.m128_f32[0] = (float)value_11;
        }
        vector_4.m128_f32[0] = vector_4.m128_f32[0] / pointer_4[8];
        vector_4.m128_f32[0] = v_roundss(vector_4, vector_4, 10).m128_f32[0];
        value_13 = (int64)vector_4.m128_f32[0] |
                   ((int64)vector_4.m128_f32[0] >> 63) & (int64)(float)(vector_4.m128_f32[0] - *(float *)&int_16c770);
        if (value_3 < 3 || (uint32)__popcnt(value_3) > 1) {
            prime_number_2 = next_prime_number(value_13);
            value_6 = value_16;
        } else {
            prime_number_2 = 1LL << -(char)__lzcnt(value_13 - 1);
            if (value_13 < 2)
                prime_number_2 = (int64)vector_4.m128_f32[0] |
                                 ((int64)vector_4.m128_f32[0] >> 63) & (int64)(float)(vector_4.m128_f32[0] - *(float *)&int_16c770);
        }
        if (value_8 <= prime_number_2)
            value_8 = prime_number_2;
        if (value_8 >= value_3)
            goto LABEL_49;
        goto LABEL_33;
    }
    while (1) {
        value_5 = pointer_7[1];
        if (value_5 == value_2)
            break;
        if ((uint32)value_4 > 1) {
            if (value_5 >= value_3)
                value_5 %= value_3;
        } else {
            value_5 &= value_3 - 1;
        }
        if (value_5 != value_1)
            goto LABEL_18;
    LABEL_11:
        pointer_7 = (uint64 *)*pointer_7;
        if (!pointer_7)
            goto LABEL_18;
    }
    if (pointer_7[2] != value_2)
        goto LABEL_11;
    value_12 = 0;
LABEL_64:
    result = arg_1;
    *(uint64 *)arg_1 = pointer_7;
    AT(uint8, arg_1, 8) = value_12;
    return result;
}

// Allocates a new bucket array and relinks all nodes. Careful: this C does not know where the original gets
// xmm0_8 from; the ELF uses the exact code.
double hash_map_rehash(int64 *pointer_1, uint64 arg_1) {
    int64 operator_new_2, value_1, value_2, value_3, value_6;
    uint64 value_4, value_5, value_7;
    double result;
    uint64 *pointer_2;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    if (arg_1) {
        if (arg_1 >> 61) {
            throw_bad_array_new_length();
            BUG();
        }
        operator_new_2 = operator_new(8 * arg_1);
        value_1 = *pointer_1;
        *pointer_1 = operator_new_2;
        if (value_1)
            operator_delete();
        value_2 = 0;
        pointer_1[1] = arg_1;
        do
            *(uint64 *)(*pointer_1 + 8 * value_2++) = 0;
        while (arg_1 != value_2);
        value_3 = pointer_1[2];
        if (value_3) {
            value_4 = AT(uint64, value_3, 8);
            value_5 = __popcnt(arg_1);
            if (value_5 > 1) {
                if (value_4 >= arg_1)
                    value_4 %= arg_1;
            } else {
                value_4 &= arg_1 - 1;
            }
            *(uint64 *)(*pointer_1 + 8 * value_4) = pointer_1 + 2;
            pointer_2 = *(uint64 **)value_3;
            if (*(uint64 *)value_3) {
                do {
                    value_7 = pointer_2[1];
                    if ((uint32)value_5 > 1) {
                        if (value_7 >= arg_1)
                            value_7 %= arg_1;
                    } else {
                        value_7 &= arg_1 - 1;
                    }
                    if (value_7 != value_4) {
                        if (!*(uint64 *)(*pointer_1 + 8 * value_7)) {
                            *(uint64 *)(*pointer_1 + 8 * value_7) = value_3;
                            goto LABEL_19;
                        }
                        *(uint64 *)value_3 = *pointer_2;
                        *pointer_2 = **(uint64 **)(*pointer_1 + 8 * value_7);
                        **(uint64 **)(*pointer_1 + 8 * value_7) = pointer_2;
                        pointer_2 = (uint64 *)value_3;
                    }
                    value_7 = value_4;
                LABEL_19:
                    value_3 = (int64)pointer_2;
                    pointer_2 = (uint64 *)*pointer_2;
                    value_4 = value_7;
                } while (pointer_2);
            }
        }
    } else {
        value_6 = *pointer_1;
        *pointer_1 = 0;
        if (value_6)
            operator_delete();
        pointer_1[1] = 0;
    }
    return result;
}

// Grows the storage of a bit array.
int64 *reserve_bit_vector(int64 **pointer_1, uint64 arg_1) {
    uint64 value_1, value_3, value_4, value_7;
    int64 value_2, value_8, value_9, value_10;
    int value_5, value_6;
    bool value_11, value_12;
    int64 *result;
    int64 *pointer_2;
    int64 *pointer_3;
    int64 *pointer_4;
    int64 *pointer_5;
    int64 *pointer_6;

    result = (int64 *)((uint64)pointer_1[2] << 6);
    if ((uint64)result < arg_1) {
        if ((arg_1 & 0x8000000000000000LL) != 0LL) {
            fill_graphics_path(pointer_1, (uint32 *)arg_1);
            BUG();
        }
        value_1 = (arg_1 - 1) >> 6;
        value_2 = 8 * value_1 + 8;
        pointer_2 = (int64 *)(value_1 + 1);
        result = (int64 *)operator_new(value_2);
        value_3 = (uint64)pointer_1[1];
        pointer_3 = *pointer_1;
        value_4 = 0;
        value_5 = value_3 & 0x3F;
        if (value_3 >= 0x41)
            value_4 = (value_3 - 1) >> 6;
        result[value_4] = 0;
        if (value_3 > 0x3F || (value_3 & 0x3F) != 0) {
            pointer_4 = result;
            value_6 = 0;
            pointer_5 = pointer_3;
            value_7 = 0;
            pointer_6 = &pointer_3[value_3 >> 6];
            do {
                value_8 = *pointer_5;
                value_9 = 1LL << value_6;
                if (_bittest64(&value_8, value_7))
                    value_10 = *pointer_4 | value_9;
                else
                    value_10 = *pointer_4 & ~value_9;
                *pointer_4 = value_10;
                value_11 = (uint32)value_7 == 63;
                value_7 = (uint32)(value_7 + 1);
                if (value_11)
                    value_7 = 0;
                pointer_5 += value_11;
                value_12 = value_6++ == 63;
                if (value_12)
                    value_6 = 0;
                pointer_4 += value_12;
            } while ((uint32)value_7 != value_5 || pointer_5 != pointer_6);
        }
        *pointer_1 = result;
        pointer_1[2] = pointer_2;
        if (pointer_3)
            return (int64 *)operator_delete();
    }
    return result;
}

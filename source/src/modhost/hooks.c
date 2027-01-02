// ============================================================================
//  Hooks
//  Changes in the code of the game that let the host take part.
//
//  In this file:
//    Hooks                                        137
// ============================================================================

#include "functions.h"

// ============================================================================
//  Hooks
// ============================================================================

// Stores the addresses used by the hooked frame call and clears its counters.
void set_frame_present_hooks(int128 *pointer_1) {
    int128 wide_1;

    wide_1 = *pointer_1;
    hooks_block_20c930 = pointer_1[1];
    hooks_block_20c920 = wide_1;
    hooks_block_20c940 = 0;
    hooks_block_20c950 = 0;
    hooks_block_20c960 = 0;
    hooks_long_20c970 = 0;
    int_20c978 = 0;
    int_20c97c = 0;
}

// Copies the counters of the hooked call into the caller's record.
int64 get_present_hook_counters(int64 arg_1) {
    int64 result;

    result = arg_1;
    AT(uint64, arg_1, 48) = hooks_long_20c970;
    AT(uint128, arg_1, 32) = hooks_block_20c960;
    AT(uint128, arg_1, 16) = hooks_block_20c950;
    *(uint128 *)arg_1 = hooks_block_20c940;
    return result;
}

// Swaps one entry of an object's method table for the host's own routine.
char install_present_vtable_hook(int64 arg_1) {
    char result;
    volatile int64 *value_1;
    int16 *pointer_1;

    result = 0;
    if (arg_1) {
        if (hooks_block_20c920) {
            if (*(&hooks_block_20c920 + 1)) {
                value_1 = (volatile int64 *)((long (*)())hooks_block_20c920)(arg_1, 1);
                result = 0;
                if ((uint64)(value_1 - 0x2000) >> 16 <= 0x7FFFFFFE && ((uint8)value_1 & 7) == 0) {
                    memcpy_import();
                    result = 1;
                    if (pointer_1 != aTComTypography) {
                        result = 0;
                        if ((uint64)(pointer_1 - 0x8000) < 0x7FFFFFFF0000LL && ((uint8)pointer_1 & 7) == 0) {
                            memcpy_import();
                            if (pointer_1 == (int16 *)*(&hooks_block_20c920 + 1)) {
                                memcpy_import();
                                memcpy_import();
                                atomic_exchange(value_1, aTComTypography);
                                return 1;
                            } else {
                                return 0;
                            }
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Waits with a time limit around a 16-argument call and records it in the ring.
int64 wait_and_record_present_call(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, uint32 arg_5) {
    int value_1, value_7;
    uint64 value_2, value_3, value_4, value_9, value_10, value_11;
    int64 handle_present_call_2, handle_present_call_3, value_6, handle_present_call_4, value_13;
    char value_5;
    uint32 value_8, value_12;

    value_1 = 0;
    if (arg_3 == 16 && (uint64)hooks_block_20c930 && *((uint64 *)&hooks_block_20c930 + 1) &&
        **((uint64 **)&hooks_block_20c930 + 1) < *(uint64 *)hooks_block_20c930) {
        value_1 = 0;
        while (value_1 != 500) {
            value_2 = __rdtsc();
            value_3 = __rdtsc();
            if (((uint32)value_3 | ((uint64)HIGH32(value_3) << 32)) - value_2 <= 0x16E35F) {
                do {
                    mm_pause();
                    value_4 = __rdtsc();
                } while (((uint32)value_4 | ((uint64)HIGH32(value_4) << 32)) - value_2 < 0x16E360);
            }
            ++value_1;
            if (**((uint64 **)&hooks_block_20c930 + 1) >= *(uint64 *)hooks_block_20c930)
                goto LABEL_12;
        }
        atomic_increment((uint32 *)&hooks_block_20c950 + 2);
        value_1 = 500;
    }
LABEL_12:
    handle_present_call_2 = handle_present_call(arg_1, arg_2, arg_3, arg_4, arg_5);
    if (arg_3 == 16 && (int)arg_5 >= 4096) {
        value_12 = arg_5;
        if (handle_present_call_2 == arg_5) {
            memcpy_import();
            if ((value_13 & 0xFFFFFFFFF0000000LL) == 0x50000000) {
                value_5 = atomic_fetch_add(&int_20c97c, 1u);
                LOW32(handle_present_call_3) = handle_present_call_2;
                goto LABEL_20;
            }
            atomic_increment((volatile int32 *)&hooks_block_20c950);
            value_8 = 0;
            do {
                memcpy_import();
                if ((value_13 & 0xFFFFFFFFF0000000LL) == 0x50000000) {
                    handle_present_call_3 = handle_present_call_2;
                    goto LABEL_33;
                }
                value_9 = __rdtsc();
                value_10 = __rdtsc();
                if (((uint32)value_10 | ((uint64)HIGH32(value_10) << 32)) - value_9 <= 0x16E35F) {
                    do {
                        mm_pause();
                        value_11 = __rdtsc();
                    } while (((uint32)value_11 | ((uint64)HIGH32(value_11) << 32)) - value_9 < 0x16E360);
                }
                handle_present_call_4 = handle_present_call(arg_1, arg_2, 16, arg_4, value_12);
                handle_present_call_3 = handle_present_call_4;
                if (value_8 > 4)
                    break;
                ++value_8;
            } while (handle_present_call_4 == handle_present_call_2);
            if (handle_present_call_4 != handle_present_call_2)
                goto LABEL_18;
        LABEL_33:
            memcpy_import();
            if ((value_13 & 0xFFFFFFFFF0000000LL) == 0x50000000)
                atomic_increment((uint32 *)&hooks_block_20c950 + 1);
        } else {
            handle_present_call_3 = handle_present_call_2;
        }
    LABEL_18:
        value_5 = atomic_fetch_add(&int_20c97c, 1u);
        if (handle_present_call_3 < 17) {
            value_6 = 0;
            handle_present_call_2 = handle_present_call_3;
            goto LABEL_22;
        }
        handle_present_call_2 = handle_present_call_3;
    LABEL_20:
        memcpy_import();
        value_6 = value_13;
    LABEL_22:
        value_7 = 32 * (value_5 & 0x1F);
        *(uint32 *)&aOrporationWwwM[value_7] = value_12;
        *(uint32 *)&aOrporationWwwM[value_7 + 4] = handle_present_call_3;
        *(uint32 *)&aOrporationWwwM[value_7 + 8] = value_1;
        *(uint64 *)&aOrporationWwwM[value_7 + 16] = arg_4;
        *(uint64 *)&aOrporationWwwM[value_7 + 24] = value_6;
    }
    return handle_present_call_2;
}

// Hooked routine that calls the original, counts results and retries on errors.
int64 handle_present_call(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, uint32 arg_5) {
    int64 result, value_2, value_5, value_6, value_11;
    int value_1;
    int value_3, value_4;
    uint64 value_7, value_8, value_9;
    char value_12;
    int64 (*value_10)(int64, int64, int64, int64, uint64);

    value_10 = (int64 (*)(int64, int64, int64, int64, uint64)) * ((uint64 *)&hooks_block_20c920 + 1);
    result = (*((int64(**)(void)) & hooks_block_20c920 + 1))();
    atomic_increment((volatile int32 *)&hooks_block_20c940);
    if (arg_3 == 16)
        atomic_increment((uint32 *)&hooks_block_20c940 + 1);
    if ((int)arg_5 > 0 && result != arg_5) {
        if (result <= 0 || result > (int)arg_5) {
            if ((result & 0xFFFF0000) != 0x80020000)
                return result;
            if ((result & 0x7FFFFFFFFFFF0000LL) != 2147614720LL && result >= 0)
                return result;
            if ((uint16)result > 0x23u)
                return result;
            value_2 = 0x800015030LL;
            if (!_bittest64(&value_2, (uint16)result))
                return result;
            atomic_increment((uint32 *)&hooks_block_20c940 + 2);
            value_1 = 0;
            value_12 = 1;
            if (!atomic_exchange(&hooks_int_20d1b8, 1)) {
                HIGH32(hooks_block_20c950) = result;
                *((uint64 *)&hooks_block_20c960 + 1) = arg_3;
                hooks_long_20c970 = arg_4;
                *(uint64 *)&hooks_block_20c960 = arg_5;
                hooks_int_20d1b8 = 0;
            }
        } else {
            value_12 = 0;
            value_1 = result;
        }
        value_11 = result;
        if (value_1 < arg_5) {
            value_3 = 0;
            do {
                value_4 = arg_5 - value_1;
                if ((int)(arg_5 - value_1) >= 0x4000)
                    value_4 = 0x4000;
                value_5 = value_10(arg_1, arg_2, value_1 + arg_3, arg_4 + (uint32)value_1, (uint32)value_4);
                if (value_5 <= 0 || value_5 > value_4) {
                    if ((value_5 & 0x7FFFFFFFFFFF0000LL) != 2147614720LL && value_5 >= 0)
                        break;
                    if ((value_5 & 0xFFFF0000) != 0x80020000)
                        break;
                    if ((uint16)value_5 > 0x23u)
                        break;
                    value_6 = 0x800015030LL;
                    if (!_bittest64(&value_6, (uint16)value_5))
                        break;
                    if ((value_12 & 1) == 0) {
                        atomic_increment((uint32 *)&hooks_block_20c940 + 2);
                        value_12 = 1;
                        if (!atomic_exchange(&hooks_int_20d1b8, 1)) {
                            HIGH32(hooks_block_20c950) = value_5;
                            *((uint64 *)&hooks_block_20c960 + 1) = arg_3;
                            hooks_long_20c970 = arg_4;
                            LOW32(hooks_block_20c960) = arg_5;
                            DWORD1(hooks_block_20c960) = value_1;
                            hooks_int_20d1b8 = 0;
                        }
                    }
                    ++value_3;
                    value_7 = __rdtsc();
                    value_8 = __rdtsc();
                    if (((uint32)value_8 | ((uint64)HIGH32(value_8) << 32)) - value_7 <= 0x16E35F) {
                        do {
                            mm_pause();
                            value_9 = __rdtsc();
                        } while (((uint32)value_9 | ((uint64)HIGH32(value_9) << 32)) - value_7 < 0x16E360);
                    }
                } else {
                    value_1 += value_5;
                    value_3 = 0;
                }
            } while (value_1 < (int)arg_5 && value_3 < 400);
        }
        if ((value_12 & 1) != 0 && value_1 == arg_5)
            atomic_increment((uint32 *)&hooks_block_20c940 + 3);
        result = value_11;
        if (value_1)
            return value_1;
    }
    return result;
}

// Stores the hook description and marks both draw buffers as empty.
int64 set_game_draw_hook_data(int128 *pointer_1) {
    int128 wide_1;
    int64 result;

    wide_1 = *pointer_1;
    hooks_block_20ec00 = pointer_1[1];
    hooks_block_20ebf0 = wide_1;
    result = hooks_long_20ebe8;
    AT(uint64, hooks_long_20ebe8, 208000) = 0xFFFFFFFF00000000LL;
    AT(uint64, result, 416012) = 0xFFFFFFFF00000000LL;
    return result;
}

// Asks whether the game's call was replaced by the host's routine.
bool is_game_draw_call_hooked(void) {
    return (uint64)hooks_block_20ebf0 && (uint32)install_hook(hooks_block_20ebf0, run_hooked_draw_call) == 2;
}

// Calls the original and then repeats it for the host's own queued entries.
int64 run_hooked_draw_call(int64 arg_1, uint32 arg_2, uint32 arg_3) {
    uint64 value_2, value_4, value_5;
    int64 result, value_3, value_7, value_8;
    int value_6;
    int64 (*value_1)(uint64, uint64, uint64, uint64);
    int *pointer_1;

    value_1 = hooks_long_20ec10;
    if (!hooks_long_20ec10) {
        value_1 = (int64 (*)(uint64, uint64, uint64, uint64))get_hook_original(hooks_block_20ebf0);
        hooks_long_20ec10 = value_1;
    }
    ((void (*)(int64, uint64, uint64))value_1)(arg_1, arg_2, arg_3);
    value_2 = arg_1 - *((uint64 *)&hooks_block_20ebf0 + 1);
    result = 2LL * DWORD2(hooks_block_20ec00);
    if (arg_1 - *((uint64 *)&hooks_block_20ebf0 + 1) < (uint64)result) {
        value_3 = hooks_long_20ebe8;
        if (HIGH32(value_2)) {
            value_4 = value_2 / DWORD2(hooks_block_20ec00);
            value_5 = value_2 % DWORD2(hooks_block_20ec00);
        } else {
            value_5 = (uint32)value_2 % DWORD2(hooks_block_20ec00);
            value_4 = (uint32)value_2 / DWORD2(hooks_block_20ec00);
        }
        result = 208012 * value_4;
        value_6 = *(uint32 *)((char *)0x32C84LL + hooks_long_20ebe8 + result);
        if (value_6 != -1 && value_5 == 80 * value_6 && *(int *)((char *)0x32C7DLL + hooks_long_20ebe8 + result + 3) > 0) {
            value_7 = hooks_long_20ebe8 + result;
            pointer_1 = (int *)(hooks_long_20ebe8 + result + 208000);
            value_8 = 0;
            do {
                hooks_long_20ec10(value_7 + 80 * value_8++, arg_2, arg_3, value_3);
                result = *pointer_1;
            } while (value_8 < result);
        }
    }
    return result;
}

extern _UNKNOWN inside_c590;

// Probably: marks the current draw buffer empty unless a flag says to keep it. Careful: it goes on inside of
// another function, and this C does not show what it hands over; the ELF uses the exact code.
int64 close_draw_queue_if_idle(char arg_1) {
    if (!(uint64)hooks_block_20ebf0 || arg_1)
        continue_at(inside_c590);
    return mark_draw_queue_empty();
}

// Marks the current half of the double draw buffer as empty.
int64 mark_draw_queue_empty(void) {
    int64 result;

    result = 208012LL * (*(uint32 *)hooks_block_20ec00 & 1);
    *(uint64 *)(hooks_long_20ebe8 + result + 208000) = 0xFFFFFFFF00000000LL;
    return result;
}

// Resets the count and flag of the current draw buffer half.
int64 begin_draw_queue(void) {
    int64 result, value_1;

    result = hooks_long_20ebe8;
    value_1 = 208012LL * (*(uint32 *)hooks_block_20ec00 & 1);
    *(uint32 *)((char *)0x32C7DLL + hooks_long_20ebe8 + value_1 + 3) = 0;
    *((uint8 *)0x32C84LL + result + value_1 + 4) = 0;
    return result;
}

// Notes the game's current item count so that the host's items can be appended.
int64 record_draw_queue_start(void) {
    int64 value_1, result, value_2, value_4, value_5, value_7;
    int value_3, value_6;
    uint32 *pointer_1;

    value_1 = *(uint32 *)hooks_block_20ec00 & 1;
    result = *((uint64 *)&hooks_block_20ebf0 + 1) + (uint32)(value_1 * DWORD2(hooks_block_20ec00));
    value_2 = HIGH32(hooks_block_20ec00);
    value_3 = *(uint32 *)(HIGH32(hooks_block_20ec00) + result);
    if (value_3) {
        value_4 = hooks_long_20ebe8;
        value_5 = 208012 * value_1;
        value_6 = value_3 - 1;
        if (*((uint8 *)0x32C84LL + hooks_long_20ebe8 + value_5 + 4)) {
            value_7 = *(int *)((char *)0x32C7DLL + hooks_long_20ebe8 + value_5 + 3);
            if (value_7 > 2599)
                return result;
            *(uint32 *)(value_5 + hooks_long_20ebe8 + 208000) = value_7 + 1;
        } else {
            *(uint8 *)(hooks_long_20ebe8 + value_5 + 208008) = 1;
            if (*(uint32 *)((char *)0x32C84LL + value_4 + value_5) == 0xFFFFFFFFLL) {
                pointer_1 = (uint32 *)(value_4 + value_5 + 208004);
                goto LABEL_8;
            }
        }
        pointer_1 = (uint32 *)(result + value_2);
        result = memcpy_import();
    LABEL_8:
        *pointer_1 = value_6;
    }
    return result;
}

// Closes the current draw buffer half when it was started and not yet flagged.
int64 finish_draw_queue(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result;

    result = *(uint32 *)hooks_block_20ec00 & 1;
    if (!*((uint8 *)0x32C84LL + 208012 * result + hooks_long_20ebe8 + 4) &&
        *(uint32 *)((char *)0x32C84LL + 208012 * result + hooks_long_20ebe8) != 0xFFFFFFFFLL)
        return memset();
    return result;
}

// Returns the count of the current draw buffer half.
int64 get_draw_queue_count(void) {
    return *(uint32 *)((char *)0x32C7DLL + 208012 * (*(uint32 *)hooks_block_20ec00 & 1) + hooks_long_20ebe8 + 3);
}

// Clears the hook description globals.
int64 clear_game_draw_hook_data(void) {
    hooks_block_20ec00 = 0;
    hooks_block_20ebf0 = 0;
    return memset();
}

// Allocates the double draw buffer and flags a failure.
int64 allocate_draw_queue(void) {
    int64 result;

    result = malloc((int64)0x65917LL + 1);
    hooks_long_20ebe8 = result;
    if (result)
        return memset();
    byte_2056c1 = 1;
    return result;
}

// Stores the function used to map memory pages.
void set_page_mapping_function(int64 arg_1) {
    hooks_long_2a6008 = arg_1;
    hooks_int_2a6010 = 0;
}

// Maps zero pages when a mod reads a part of the PC game that is absent. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 map_zero_page_for_missing_game(int64 arg_1) {
    int64 game_image_base, value_5, value_6, game_image_base_2, value_9;
    uint64 value_1, value_2, value_7, value_8;
    uint32 value_3;
    bool value_4;
    uint32 *pc_image_descriptor;

    if (!hooks_long_2a6008)
        return 0;
    value_1 = arg_1 - get_game_image_base();
    if (value_1 >= get_game_image_size())
        return 0;
    game_image_base = get_game_image_base();
    pc_image_descriptor = (uint32 *)get_pc_image_descriptor();
    value_2 = pc_image_descriptor[5];
    if (pc_image_descriptor[5]) {
        if (arg_1 - game_image_base - (uint64)pc_image_descriptor[6] < pc_image_descriptor[7])
            return 0;
        value_5 = 0;
        do {
            value_6 = value_5;
            if (value_2 - 1 == value_5)
                break;
            value_7 = pc_image_descriptor[2 * value_5 + 9];
            value_8 = arg_1 - game_image_base - pc_image_descriptor[2 * value_5++ + 8];
        } while (value_8 >= value_7);
        value_4 = value_6 + 1 < value_2;
    } else {
        value_4 = 0;
    }
    value_3 = 0;
    if (!value_4 && hooks_int_2a6010 != 64) {
        ++hooks_int_2a6010;
        value_3 = 0;
        if (hooks_long_2a6008(arg_1 & 0xFFFFFFFFFFFFC000LL, 0x4000, 3, 20498, 0xFFFFFFFFLL, 0, value_9) == (arg_1 & 0xFFFFFFFFFFFFC000LL)) {
            game_image_base_2 = get_game_image_base();
            write_log_line_cc1cc("the mod reads +%#llx of the PC game, which is not here: it sees zeros", arg_1 - game_image_base_2);
            LOW8(value_3) = 1;
        }
    }
    return value_3;
}

// Tells whether an address is a game function start that needs a stand-in.
int64 is_game_address_needing_standin(int64 arg_1) {
    int64 module, result;
    uint32 value_1, value_2;
    int64 *pointer_1;
    uint64 buffer_1[5];

    module = find_module_by_address();
    if (module && (pointer_1 = *(int64 **)(module + 32)) != 0) {
        LOW8(result) = is_function_start_address(pointer_1, arg_1);
    } else {
        value_1 = 0;
        if ((uint8)describe_code_address(arg_1, 0, buffer_1)) {
            if ((uint32)strcmp()) {
                return 0;
            } else {
                LOW8(value_2) = is_builtin_library_name(arg_1);
                return value_2;
            }
        }
        return value_1;
    }
    return result;
}

// Returns a logging stand-in for a game function a mod wants to call, up to 64.
void *get_standin_for_game_call(uint64 arg_1) {
    int64 value_2, value_3;
    int64 value_4;
    int64 (*value_1)();
    const char *buffer_1[5];

    if (!(uint8)is_game_address_needing_standin(arg_1))
        return (int64 (*)())arg_1;
    value_1 = inside_54fd0;
    value_2 = 0;
    while (1) {
        value_3 = *(uint64 *)((char *)&hooks_data_2a6020 + value_2);
        if (value_3) {
            if (value_3 == arg_1)
                return value_1;
            goto LABEL_8;
        }
        value_4 = atomic_compare_exchange((volatile int64 *)((char *)&hooks_data_2a6020 + value_2), arg_1, 0);
        if (!value_4 || value_4 == arg_1)
            break;
    LABEL_8:
        value_1 = (int64 (*)())((char *)value_1 + 16);
        value_2 += 8;
        if (value_2 == 512)
            return 0;
    }
    if (!value_4 && (uint8)describe_code_address(arg_1, 0, buffer_1))
        write_log_line_cc1cc("the game gets %s+%#llx to call, through a stand-in of ours", buffer_1[0], buffer_1[1]);
    return value_1;
}

// Stand-in that calls the real game function while marking the current mod.
int64 call_game_function_for_mod(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    uint32 current_caller_mod;
    int64 current_caller_mod_2, value_2, a5a;
    int64 (*value_1)(int *, int64, int64, int64, int64, int64);
    int buffer_1[11];

    value_1 = (int64 (*)(int *, int64, int64, int64, int64, int64))hooks_data_2a6020[a5a];
    current_caller_mod = find_current_caller_mod();
    current_caller_mod_2 = current_caller_mod;
    enter_mod_context(buffer_1, current_caller_mod, 7);
    value_2 = value_1(buffer_1, current_caller_mod_2, arg_2, arg_1, arg_3, arg_4);
    leave_mod_context(buffer_1);
    return value_2;
}

// Returns the host's replacement function for one PC game function id.
void *get_standin_function_by_id(int arg_1) {
    int64 (*result)(int64, int64, int64);

    switch (arg_1) {
    case '?':
        result = (int64 (*)(int64, int64, int64))inside_5549c;
        break;
    case '@':
        result = (int64 (*)(int64, int64, int64))inside_554a8;
        break;
    case 'A':
        result = forward_call_if_ready;
        break;
    case 'B':
        result = (int64 (*)(int64, int64, int64))inside_5558e;
        break;
    case 'C':
        result = (int64 (*)(int64, int64, int64))inside_5559a;
        break;
    default:
        result = 0;
        break;
    }
    return result;
}

// Clears the output and calls the game function when the game is ready.
int64 PC_CALL forward_call_if_ready(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint8 value_1;

    if (arg_1) {
        value_1 = arg_3;
        *(uint64 *)arg_1 = 0;
        AT(uint32, arg_1, 8) = 0;
        if ((uint8)is_on_script_thread())
            ((int64 (*)())0x8FCDA30)(arg_1, arg_2, value_1);
    }
    return arg_1;
}

// Returns a game value when the game is ready, else zero.
int64 query_value_if_ready(int64 arg_1) {
    if ((uint8)is_on_script_thread())
        return find_map_marker_object(arg_1);
    else
        return 0;
}

// Sets a byte in the game when it is ready.
int64 set_game_flag_if_ready(void) {
    int64 result;

    result = is_on_script_thread();
    if ((uint8)result)
        (*(uint64 *)0xB308870) = 1;
    return result;
}

// Probably: checks two pointers and game readiness before a call.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/hooks.s.
void guard_two_argument_call(int64 arg_1, int64 arg_2) {
    if (arg_1 && arg_2) {
        if ((uint8)is_on_script_thread())
            JUMPOUT(0x25FEBF0);
    }
}
#endif

// Probably: checks a pointer and game readiness before a call.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/hooks.s.
int64 guard_one_argument_call(int64 arg_1) {
    int64 result;

    if (arg_1) {
        result = is_on_script_thread();
        if ((uint8)result)
            JUMPOUT(0x25F4C60);
    }
    return result;
}
#endif

// Returns the address of the bridge used for stand-in calls.
void *get_game_call_bridge() {
    return bridge_call_with_registers;
}

// Saves registers and stack arguments, runs checks, calls the target and returns. Careful: this C does not know
// where the original gets rax, rdx, xmm0, xmm1, xmm2, xmm3 from; the ELF uses the exact code.
int64 PC_CALL bridge_call_with_registers(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, i, value_2, value_3, value_4, value_5, value_6, value_7, value_9, value_10, value_11;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    double amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7;
    char value_12;
    int64 buffer_1[4];
    int64 (*value_8)(int64, int64, int64, int64, int64, int64, double, double, double, double, double, double, double, double);

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = arg_1;
    buffer_1[1] = arg_2;
    buffer_1[2] = arg_3;
    buffer_1[3] = arg_4;
    enter_bridged_call(buffer_1, value_1, &value_12);
    for (i = value_9; i; --i)
        ;
    wide_1 = wide_6;
    value_10 = value_8(value_2, value_3, value_4, value_5, value_6, value_7, *(double *)&wide_6, amount_1, amount_2, amount_3, amount_4,
                       amount_5, amount_6, amount_7);
    wide_7 = wide_1;
    return leave_bridged_call(buffer_1);
}

// Finds the calling thread's slot of 16 and returns its stored value.
int64 get_current_thread_bridge_value(void) {
    int64 value_1, thread_block_pointer, value_2;
    int64 *pointer_1;

    pointer_1 = (int64 *)&hooks_data_2a6228;
    value_1 = 0;
    thread_block_pointer = get_thread_block_pointer();
    value_2 = 0;
    while (*(pointer_1 - 1) != thread_block_pointer) {
        ++value_2;
        pointer_1 += 2;
        if (value_2 == 16)
            return value_1;
    }
    if ((int)value_2 < 0)
        return 0;
    else
        return *pointer_1;
}

// Records the arguments of a bridged call in the thread's slot before it runs.
int64 enter_bridged_call(int64 *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1, value_3, value_4, value_5, value_10, standin, value_11, value_12, value_14, value_15, value_17, value_18, value_20,
        value_21;
    int64 value_22, value_23, value_24, result, value_26;
    uint8 value_2;
    uint64 value_6;
    int value_7, value_8, value_9, value_13, value_16, value_19, value_27, value_28;
    int64 thread_block_pointer;
    int64 *pointer_2;
    int64 *pointer_3;
    int64 *standin_2;
    int64 *pointer_4;
    volatile int64 *value_25;

    pointer_2 = pointer_1;
    *((uint128 *)pointer_1 + 8) = 0;
    *((uint128 *)pointer_1 + 7) = 0;
    *((uint128 *)pointer_1 + 6) = 0;
    pointer_1[56] = arg_1;
    pointer_1[18] = *(uint64 *)arg_1;
    pointer_1[58] = 0;
    value_2 = AT(uint8, arg_1, 8);
    value_26 = arg_1;
    if (value_2) {
        value_3 = arg_1;
        value_4 = arg_2 - 32;
        value_5 = 0;
        value_6 = 0;
        value_7 = 0;
        value_8 = 0;
        value_9 = 0;
        while (1) {
            value_10 = value_4;
            if (value_6 < 4)
                value_10 = (int64)pointer_2;
            pointer_3 = *(int64 **)(value_10 + value_5 * 4);
            if (value_2 > 0x61u) {
                switch (value_2) {
                case 'b':
                    standin = (uint8)pointer_3;
                    goto LABEL_29;
                case 'c':
                    standin = (uint32)(char)pointer_3;
                    goto LABEL_29;
                case 'd':
                case 'e':
                case 'g':
                case 'h':
                case 'i':
                case 'j':
                    goto LABEL_19;
                case 'f':
                    if (value_6 > 3) {
                        value_14 = 0;
                    } else {
                        pointer_3 = (int64 *)pointer_2[value_5 + 4];
                        value_14 = pointer_2[value_5 + 5];
                    }
                    if (value_9 > 7) {
                        value_21 = value_8++;
                        pointer_2[value_21 + 36] = (int64)pointer_3;
                    } else {
                        value_20 = value_9++;
                        value_20 *= 16;
                        *(int64 *)((char *)pointer_2 + value_20 + 160) = (int64)pointer_3;
                        *(int64 *)((char *)pointer_2 + value_20 + 168) = value_14;
                    }
                    goto LABEL_32;
                case 'k':
                    value_28 = value_9;
                    value_15 = value_4;
                    value_27 = value_7;
                    value_16 = value_8;
                    value_17 = value_1;
                    standin = ((void *(*)())get_standin_for_game_call)(pointer_3, arg_1, value_4, (uint32)value_2 - 98, value_3);
                    value_1 = value_17;
                    pointer_2 = pointer_1;
                    value_8 = value_16;
                    value_7 = value_27;
                    value_4 = value_15;
                    value_9 = value_28;
                    value_3 = value_26;
                    goto LABEL_29;
                default:
                    if (value_2 == 115) {
                        standin = (uint32)(int16)pointer_3;
                    } else {
                        if (value_2 != 119)
                            goto LABEL_19;
                        standin = (uint16)pointer_3;
                    }
                LABEL_29:
                    value_19 = 0;
                    arg_1 = (int64)&pointer_2[value_7 + 12];
                    standin_2 = &pointer_2[value_8 + 36];
                    if (value_7 < 6)
                        standin_2 = &pointer_2[value_7 + 12];
                    LOW8(value_19) = value_7 >= 6;
                    value_8 += value_19;
                    value_7 += value_7 < 6;
                    *standin_2 = standin;
                    break;
                }
                goto LABEL_32;
            }
            if (value_2 > 0x55u)
                break;
            if (value_2 == 48)
                goto LABEL_18;
            if (value_2 != 72)
                goto LABEL_19;
            value_11 = *pointer_3;
            value_12 = pointer_3[1];
            if (value_7 > 4) {
                arg_1 = value_8;
                pointer_2[value_8 + 36] = value_11;
                value_8 += 2;
                pointer_2[arg_1 + 37] = value_12;
            } else {
                arg_1 = value_7;
                pointer_2[value_7 + 12] = value_11;
                value_7 += 2;
                pointer_2[arg_1 + 13] = value_12;
            }
        LABEL_32:
            value_2 = *(uint8 *)(value_3 + value_6++ + 9);
            value_5 += 2;
            if (!value_2) {
                if ((value_8 & 1) != 0) {
                    value_23 = value_8++;
                    pointer_2[value_23 + 36] = 0;
                }
                goto LABEL_43;
            }
        }
        if (value_2 == 86) {
            if (value_9 > 7) {
                value_22 = value_8++;
                pointer_2[value_22 + 36] = *pointer_3;
            } else {
                value_18 = value_9++;
                *(uint128 *)&pointer_2[2 * value_18 + 20] = *(uint128 *)pointer_3;
            }
            goto LABEL_32;
        }
        if (value_2 != 88) {
        LABEL_19:
            value_13 = 0;
            arg_1 = (int64)&pointer_2[value_8 + 36];
            if (value_7 < 6)
                arg_1 = (int64)&pointer_2[value_7 + 12];
            LOW8(value_13) = value_7 >= 6;
            value_8 += value_13;
            value_7 += value_7 < 6;
            *(uint64 *)arg_1 = pointer_3;
            goto LABEL_32;
        }
    LABEL_18:
        pointer_2[58] = (int64)pointer_3;
        goto LABEL_32;
    }
    value_8 = 0;
LABEL_43:
    pointer_2[19] = value_8;
    pointer_4 = (int64 *)&hooks_data_2a6220;
    value_24 = 0;
    thread_block_pointer = get_thread_block_pointer();
    while (1) {
        result = *pointer_4;
        if (*pointer_4 == thread_block_pointer)
            break;
        ++value_24;
        pointer_4 += 2;
        if (value_24 == 16) {
            value_25 = (volatile int64 *)&hooks_data_2a6220;
            value_24 = 0;
            while (1) {
                result = atomic_compare_exchange(value_25, thread_block_pointer, 0);
                if (!result)
                    break;
                ++value_24;
                value_25 += 2;
                if (value_24 == 16) {
                    *((uint32 *)pointer_2 + 118) = -1;
                    return result;
                }
            }
            *((uint32 *)pointer_2 + 118) = value_24;
            goto LABEL_53;
        }
    }
    *((uint32 *)pointer_2 + 118) = value_24;
    if ((int)value_24 < 0)
        return result;
LABEL_53:
    result = 16LL * (uint32)value_24;
    pointer_2[57] = *(uint64 *)((char *)&hooks_data_2a6220 + result + 8);
    *(uint64 *)((char *)&hooks_data_2a6220 + result + 8) = value_26;
    return result;
}

// Restores the thread slot after a bridged call and picks the return value.
int64 leave_bridged_call(int64 arg_1) {
    int64 value_1, value_2, value_3;
    uint128 *pointer_1;

    value_1 = AT(uint32, arg_1, 472);
    if ((int)value_1 >= 0) {
        value_2 = AT(uint64, arg_1, 456);
        value_3 = 16 * value_1;
        *(uint64 *)((char *)&hooks_data_2a6220 + value_3 + 8) = value_2;
        if (!value_2)
            *(uint64 *)((char *)&hooks_data_2a6220 + value_3) = 0;
    }
    pointer_1 = *(uint128 **)(arg_1 + 464);
    if (!pointer_1)
        return AT(uint64, arg_1, 416);
    *pointer_1 = *(uint128 *)(arg_1 + 16 * (uint32)(strchr() != 0) + 416);
    return AT(uint64, arg_1, 464);
}

// Stores the game base and fills six pointers into the game data.
int64 set_game_base_pointers(int64 arg_1) {
    int64 i, value_1;

    long_2a6320 = arg_1;
    for (i = 0; i != 48; i += 8) {
        value_1 = arg_1 + 17280;
        if (i == 40)
            value_1 = arg_1 + 69353696;
        *(uint64 *)(arg_1 + i + 106659184) = value_1;
    }
    return (int64)add_patched_game_range(0x65B7D70u, 0x30u);
}

extern _UNKNOWN inside_56331;

// Probably: continues only when the built image exists. Careful: it goes on inside of another function, and this
// C does not show what it hands over; the ELF uses the exact code.
int64 store_hooked_pointer_if_ready(void) {
    int64 value_1, value_2, value_3, result;
    uint32 value_4;
    uint64 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    pointer_1 = 0;
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    if (!hooks_long_1e9b58)
        continue_at(inside_56331);
    set_original_function_pointer(value_2, value_3, pointer_1, value_1, value_4);
    return result;
}

// Finds a PC function by id and writes the mod's replacement into its slot.
void set_original_function_pointer(int64 arg_1, int64 arg_2, uint64 *pointer_1, int64 arg_3, uint32 arg_4) {
    int64 value_1, value_4, value_6, value_7, value_8, value_10, value_12;
    uint8 value_2;
    int value_3, value_5;
    uint64 value_9, value_11;
    int64 *pointer_2;
    uint64 *pointer_3;

    pointer_2 = (int64 *)&hooks_data_2a67a0;
    value_1 = 0;
    while (*((uint32 *)&hooks_data_186dc0 + 2 * value_1) != arg_1) {
        ++value_1;
        ++pointer_2;
        if (value_1 == 86)
            return;
    }
    if ((int)value_1 >= 0) {
        value_2 = *((uint8 *)&hooks_data_186dc0 + 8 * value_1 + 4) - 54;
        if (value_2 < 5u) {
            value_3 = 23;
            if (_bittest(&value_3, value_2)) {
                value_4 = 0;
                while (!*(uint32 *)((char *)&hooks_data_2a6560 + value_4) || *(uint32 *)((char *)&hooks_data_2a6560 + value_4) != arg_1) {
                    value_4 += 16;
                    if (value_4 == 64) {
                        if (!arg_4 || (value_12 = arg_2, pointer_3 = pointer_1, apply_mod_function_patches(arg_3, arg_4),
                                       value_5 = strncasecmp(), pointer_1 = pointer_3, arg_2 = value_12, !value_5)) {
                            value_6 = 0;
                            while (*(uint32 *)((char *)&hooks_data_2a6560 + value_6)) {
                                value_6 += 16;
                                if (value_6 == 64)
                                    return;
                            }
                            value_7 = *((uint32 *)&hooks_data_186dc0 + 2 * value_1);
                            value_8 = *pointer_2;
                            if (*pointer_2)
                                value_9 = AT(uint8, value_8, 4) + (uint64)AT(uint8, value_8, 5);
                            else
                                value_9 = 0;
                            value_10 = *(uint64 *)(value_9 + value_7 + hooks_long_1e9b58 + 6);
                            *(uint32 *)((char *)&hooks_data_2a6560 + value_6) = value_7;
                            *(uint64 *)((char *)&hooks_data_2a6560 + value_6 + 8) = value_10;
                            if (pointer_1)
                                *pointer_1 = value_10;
                            if (value_8)
                                value_11 = AT(uint8, value_8, 4) + (uint64)AT(uint8, value_8, 5);
                            else
                                value_11 = 0;
                            *(uint64 *)(value_11 + hooks_long_1e9b58 + value_7 + 6) = arg_2;
                        }
                        return;
                    }
                }
            }
        }
    }
}

// Compares mods' changes to PC function bytes with the table and notes which to redirect.
int64 apply_mod_function_patches(int64 arg_1, uint64 arg_2) {
    int64 result, i, value_1, j, value_5, value_8, value_9, value_10, value_11, value_13, value_14, value_16, value_19;
    uint64 value_2, value_3, value_4, value_6, value_17, value_18;
    uint32 value_7;
    int value_12;
    bool value_15;

    result = hooks_long_1e9b58;
    if (arg_2 >= 0xC && hooks_long_1e9b58) {
        for (i = 8; i != 2120; i += 24)
            hooks_data_2a65a0[*(uint64 *)((char *)&hooks_data_187070 + i) >> 58] |= (uint64)(*((uint8 *)&hooks_data_187070 + i - 8) != 0)
                                                                                    << (*(uint64 *)((char *)&hooks_data_187070 + i) >> 52);
        value_1 = 0;
        value_2 = 0;
        do
            value_2 = *(uint8 *)(arg_1 + value_1++) - 0x61C8864680B583EBLL * value_2 + 1;
        while ((uint32)value_1 != 12);
        value_19 = 0;
        for (j = arg_1;; ++j) {
            value_16 = 1LL << (value_2 >> 52);
            value_17 = value_2 >> 58;
            result = hooks_data_2a65a0[value_2 >> 58];
            if (_bittest64(&result, value_2 >> 52))
                break;
        LABEL_34:
            if (value_19 == arg_2 - 12)
                return result;
            value_2 = 0x4114E3439EEBF211LL * ~(uint64)AT(uint8, arg_1, value_19) + 0x9E3779B97F4A7C15LL * value_2 +
                      *(uint8 *)(arg_1 + value_19 + 12) + 1;
            ++value_19;
        }
        value_18 = arg_2 - value_19;
        value_3 = 0;
        while (1) {
            value_4 = *((uint8 *)&hooks_data_187070 + 24 * value_3);
            if (!*((uint8 *)&hooks_data_187070 + 24 * value_3))
                goto LABEL_32;
            value_5 = *((uint64 *)&hooks_data_187070 + 3 * value_3 + 1);
            value_6 = value_2;
            if (value_5 != value_2)
                break;
            value_7 = hooks_data_187ab0[20 * value_3];
            value_8 = 0;
            value_9 = 0;
            while (*(uint32 *)((char *)&hooks_data_186dc0 + value_8) != value_7) {
                ++value_9;
                value_8 += 8;
                if (value_9 == 86)
                    goto LABEL_21;
            }
            if ((int)value_9 < 0)
                break;
            value_10 = *(uint64 *)((char *)&hooks_data_2a67a0 + value_8);
            if ((!value_10 || AT(uint8, value_10, 4) < (uint8)value_4) && value_18 >= value_4)
                goto LABEL_24;
        LABEL_20:
            value_2 = value_6;
        LABEL_32:
            if ((result & value_16) != 0 && value_3++ < 0x57)
                continue;
            goto LABEL_34;
        }
    LABEL_21:
        value_2 = value_6;
        if (value_5 != value_6 || value_18 < value_4)
            goto LABEL_32;
        value_7 = hooks_data_187ab0[20 * value_3];
    LABEL_24:
        value_11 = 0;
        while (1) {
            value_12 = *(uint32 *)((char *)&hooks_data_2a6560 + value_11);
            if (value_12) {
                if (value_12 == value_7)
                    goto LABEL_20;
            }
            value_11 += 16;
            if (value_11 == 64) {
                value_13 = 0;
                value_14 = 0;
                do
                    value_14 = *(uint8 *)(j + value_13++) - 0x61C8864680B583EBLL * value_14 + 1;
                while ((uint32)value_4 != (uint32)value_13);
                value_15 = value_14 == *((uint64 *)&hooks_data_187070 + 3 * value_3 + 2);
                value_2 = value_6;
                if (value_15) {
                    install_function_standin(&hooks_data_187ab0[20 * value_3], value_19 + arg_1);
                    value_2 = value_6;
                    result = hooks_data_2a65a0[value_17];
                }
                goto LABEL_32;
            }
        }
    }
    return result;
}

extern _UNKNOWN inside_56680;
extern _UNKNOWN inside_56682;

// Finds the pending redirect of a function id and restores its slot. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 remove_function_redirect(int64 arg_1) {
    int64 value_1, value_2, value_4, result;
    uint64 value_3;
    char *text_1;

    value_1 = 0;
    while (!*(uint32 *)((char *)&hooks_data_2a6560 + value_1) || *(uint32 *)((char *)&hooks_data_2a6560 + value_1) != arg_1) {
        value_1 += 16;
        if (value_1 == 64)
            goto LABEL_14;
    }
    text_1 = (char *)&hooks_data_2a67a0;
    value_2 = 0;
    while (*((uint32 *)&hooks_data_186dc0 + 2 * value_2) != arg_1) {
        ++value_2;
        text_1 += 8;
        if (value_2 == 86)
            goto LABEL_14;
    }
    if ((int)value_2 < 0)
    LABEL_14:
        continue_at(inside_56680);
    value_3 = *((uint8 *)&hooks_data_186dc0 + 8 * value_2 + 4);
    if (value_3 > 0x3A || (value_4 = 0x5C0000000000000LL, !_bittest64(&value_4, value_3)))
        continue_at(inside_56682);
    LOW8(result) = restore_function_slot(value_3, value_2, &hooks_data_2a6560, value_1, text_1, &hooks_data_186dc0);
    return result;
}

// Writes a saved pointer back into the image and clears the redirect record.
char restore_function_slot(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 value_1;
    uint64 value_2;

    value_1 = *(uint32 *)(arg_6 + 8 * arg_2);
    if (*(uint64 *)arg_5)
        value_2 = *(uint8 *)(*(uint64 *)arg_5 + 4LL) + (uint64) * (uint8 *)(*(uint64 *)arg_5 + 5LL);
    else
        value_2 = 0;
    *(uint64 *)(value_2 + value_1 + hooks_long_1e9b58 + 6) = *(uint64 *)(arg_4 + arg_3 + 8);
    AT(uint32, arg_4, arg_3) = 0;
    *(uint64 *)(arg_4 + arg_3 + 8) = 0;
    return 1;
}

// Tells whether a function id has an active redirect.
bool is_function_redirected(int64 arg_1) {
    int64 value_1;
    bool result, value_2;

    value_1 = 0;
    do {
        result = *(uint32 *)((char *)&hooks_data_2a6560 + value_1) != 0 && *(uint32 *)((char *)&hooks_data_2a6560 + value_1) == arg_1;
        if (result)
            break;
        value_2 = value_1 == 48;
        value_1 += 16;
    } while (!value_2);
    return result;
}

// Follows a function's jump chain to the code that currently handles it.
uint8 *find_redirect_target(int64 arg_1) {
    int64 value_1, value_2, value_4, value_5;
    uint64 value_3, value_6, value_8;
    int i, value_9;
    char *text_1;
    uint8 *value_7;

    value_1 = 0;
    while (!*(uint32 *)((char *)&hooks_data_2a6560 + value_1) || *(uint32 *)((char *)&hooks_data_2a6560 + value_1) != arg_1) {
        value_1 += 16;
        if (value_1 == 64)
            goto LABEL_15;
    }
    text_1 = (char *)&hooks_data_2a67a0;
    value_2 = 0;
    while (*((uint32 *)&hooks_data_186dc0 + 2 * value_2) != arg_1) {
        ++value_2;
        text_1 += 8;
        if (value_2 == 86)
            goto LABEL_15;
    }
    if ((int)value_2 < 0 || (value_3 = *((uint8 *)&hooks_data_186dc0 + 8 * value_2 + 4), value_3 > 0x3A) ||
        (value_4 = 0x5C0000000000000LL, !_bittest64(&value_4, value_3))) {
    LABEL_15:
        value_7 = (uint8 *)(hooks_long_1e9b58 + arg_1);
        goto LABEL_16;
    }
    value_5 = *((uint32 *)&hooks_data_186dc0 + 2 * value_2);
    if (*(uint64 *)text_1)
        value_6 = *(uint8 *)(*(uint64 *)text_1 + 4LL) + (uint64) * (uint8 *)(*(uint64 *)text_1 + 5LL);
    else
        value_6 = 0;
    value_7 = *(uint8 **)(value_6 + value_5 + hooks_long_1e9b58 + 6);
LABEL_16:
    for (i = 4; i; --i) {
        value_8 = (uint64)&value_7[-get_game_image_base()];
        if (value_8 >= get_game_image_size())
            break;
        value_9 = *value_7;
        if ((uint32)(value_9 - 232) >= 2) {
            if (value_9 != 255 || value_7[1] != 37)
                return value_7;
            value_7 = *(uint8 **)&value_7[AT(int, value_7, 2) + 6];
        } else {
            value_7 += AT(int, value_7, 1) + 5;
        }
    }
    return value_7;
}

// Writes the stand-in for one PC function into the image and records the range.
int64 install_function_standin(uint32 *pointer_1, int64 arg_1) {
    int64 value_1, select_standin, value_4, i, result;
    uint32 value_2, value_5;
    uint8 value_3;
    uint32 *pointer_2;

    pointer_2 = hooks_data_186dc0;
    value_1 = 0;
    while (*pointer_2 != *pointer_1) {
        ++value_1;
        pointer_2 += 2;
        if (value_1 == 86) {
            LOW32(value_1) = -1;
            break;
        }
    }
    memcpy_import();
    memcpy_import();
    add_patched_game_range(*pointer_1, *((uint8 *)pointer_1 + 4) + *((uint8 *)pointer_1 + 5));
    if (!*((uint8 *)pointer_1 + 6)) {
        value_2 = *pointer_1 + *((uint8 *)pointer_1 + 4) + *((uint8 *)pointer_1 + 5);
        value_3 = 69;
        if (*pointer_1 != 81386160)
            value_3 = hooks_data_186dc0[8 * (int)value_1 + 4];
        select_standin = ((void *(*)())select_standin_by_id)(value_3);
        value_4 = hooks_long_1e9b58;
        AT(uint32, hooks_long_1e9b58, value_2) = 9727;
        *(uint16 *)(value_4 + value_2 + 4) = 0;
        *(uint64 *)(value_2 + hooks_long_1e9b58 + 6) = select_standin;
    }
    if ((int)value_1 >= 0)
        hooks_data_2a67a0[(uint32)value_1] = pointer_1;
    for (i = 0; i != 512; i += 16) {
        result = *(uint32 *)((char *)&hooks_data_1878b0 + i);
        value_5 = *pointer_1 + *((uint8 *)pointer_1 + 4);
        if ((uint32)result > value_5 && (uint32)result < *((uint8 *)pointer_1 + 5) + value_5)
            result = write_jump_standin((uint32 *)((char *)&hooks_data_1878b0 + i));
    }
    return result;
}

// Counts the table slots that have a function.
int64 count_provided_functions(void) {
    int64 result, i, value_1;
    bool value_2;

    LOW32(result) = 0;
    for (i = 0; i != 688; i += 8) {
        value_1 = *(uint64 *)((char *)&hooks_data_2a67a0 + i);
        if (value_1)
            value_2 = AT(uint8, value_1, 4) != 0;
        else
            value_2 = 0;
        result = value_2 + (uint32)result;
    }
    return result;
}

// Returns the descriptor of the built PC image.
void *get_pc_image_descriptor(void) {
    return &hooks_data_1e9b50;
}

// Builds the image of PC game function stand-ins that mods can read and call.
bool build_pc_function_image(void) {
    int64 value_1, value_2, value_5, value_7, i, j, k, value_14, m, n, ii, jj, value_18, select_standin;
    int64 value_19, value_20, kk, mm, value_23, value_24;
    Vec128 vector_1, si128, vector_2, vector_3, vector_4, vector_5, vector_6, inserted, vector_7, vector_8, vector_9, vector_10, vector_11,
        vector_12;
    Vec128 vector_13, vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23,
        vector_24, vector_25, vector_26;
    Vec128 vector_27, vector_28, vector_29, vector_30;
    uint32 value_3, value_4, value_6, value_11, value_12, value_13, value_21, value_22, value_25, value_26;
    uint8 value_8, value_15;
    char value_9, value_16;
    uint64 value_10;
    bool value_17;

    value_1 = hooks_long_1e9b58;
    if (hooks_long_1e9b58) {
        value_24 = hooks_long_1e9b58;
        if (hooks_int_1e9b64) {
            value_2 = 0;
            vector_1 = AS(Vec128, 0);
            si128 = mm_load_si128((const Vec128 *)&hooks_block_16b280);
            vector_2 = (Vec128)-1LL;
            vector_3 = mm_load_si128((const Vec128 *)&block_16b5b0);
            do {
                value_3 = *((uint32 *)&hooks_data_1e9b50 + 2 * value_2 + 6);
                value_23 = value_2;
                value_26 = value_3 + *((uint32 *)&hooks_data_1e9b50 + 2 * value_2 + 7);
                if (value_3 < value_26) {
                    do {
                        value_4 = value_3;
                        value_5 = value_24 + value_3;
                        value_6 = value_3 + 0x4000;
                        value_7 = 0;
                        value_8 = 0;
                        do {
                            value_8 |=
                                value_6 > *(uint32 *)&hooks_data_186dc0[value_7] && *(uint32 *)&hooks_data_186dc0[value_7] + 14 > value_4;
                            value_7 += 8;
                        } while (value_7 != 688);
                        vector_4 = mm_cvtsi32_si128(value_8);
                        vector_5 = mm_shuffle_epi32(mm_cvtsi32_si128(value_6), 0);
                        vector_6 = mm_shuffle_epi32(mm_cvtsi32_si128(value_4), 0);
                        for (i = 246; i != 7286; i += 320) {
                            inserted =
                                mm_insert_epi32(mm_insert_epi32(mm_insert_epi32(mm_cvtsi32_si128(*(uint32 *)&hooks_data_187ab0[i - 246]),
                                                                                *(uint32 *)&hooks_data_187ab0[i - 166], 1),
                                                                *(uint32 *)&hooks_data_187ab0[i - 86], 2),
                                                *(uint32 *)&hooks_data_187ab0[i - 6], 3);
                            vector_7 = mm_add_epi32(
                                mm_and_si128(mm_cvtepi8_epi32(mm_cmpeq_epi8(
                                                 mm_insert_epi8(mm_insert_epi8(mm_insert_epi8(mm_cvtsi32_si128(hooks_data_187ab0[i - 240]),
                                                                                              hooks_data_187ab0[i - 160], 1),
                                                                               hooks_data_187ab0[i - 80], 2),
                                                                hooks_data_187ab0[i], 3),
                                                 vector_1)),
                                             si128),
                                mm_add_epi32(
                                    mm_insert_epi8(mm_insert_epi8(mm_insert_epi8(mm_cvtsi32_si128(hooks_data_187ab0[i - 241]),
                                                                                 hooks_data_187ab0[i - 161], 4),
                                                                  hooks_data_187ab0[i - 81], 8),
                                                   hooks_data_187ab0[i - 1], 12),
                                    mm_add_epi32(mm_insert_epi8(mm_insert_epi8(mm_insert_epi8(mm_cvtsi32_si128(hooks_data_187ab0[i - 242]),
                                                                                              hooks_data_187ab0[i - 162], 4),
                                                                               hooks_data_187ab0[i - 82], 8),
                                                                hooks_data_187ab0[i - 2], 12),
                                                 inserted)));
                            vector_8 = mm_srli_epi32(mm_xor_si128(mm_or_si128(mm_cmpeq_epi32(mm_min_epu32(vector_7, vector_6), vector_7),
                                                                              mm_cmpeq_epi32(mm_min_epu32(inserted, vector_5), vector_5)),
                                                                  vector_2),
                                                     0x1Fu);
                            vector_9 = mm_packus_epi32(vector_8, vector_8);
                            vector_4 = mm_or_si128(vector_4, mm_packus_epi16(vector_9, vector_9));
                        }
                        vector_10 = mm_or_si128(mm_srli_epi32(vector_4, 0x10u), vector_4);
                        vector_11 = mm_cvtepu8_epi64(mm_or_si128(mm_srli_epi16(vector_10, 8u), vector_10));
                        for (j = 0; j != 512; j += 64) {
                            vector_12 = mm_insert_epi32(mm_insert_epi32(mm_insert_epi32(mm_cvtsi32_si128(*(uint32 *)&hooks_data_1878b0[j]),
                                                                                        *(uint32 *)&hooks_data_1878b0[j + 16], 1),
                                                                        *(uint32 *)&hooks_data_1878b0[j + 32], 2),
                                                        *(uint32 *)&hooks_data_1878b0[j + 48], 3);
                            vector_13 = mm_add_epi32(
                                mm_add_epi32(
                                    mm_add_epi32(mm_insert_epi8(mm_insert_epi8(mm_insert_epi8(mm_cvtsi32_si128(hooks_data_1878b0[j + 8]),
                                                                                              hooks_data_1878b0[j + 24], 4),
                                                                               hooks_data_1878b0[j + 40], 8),
                                                                hooks_data_1878b0[j + 56], 12),
                                                 vector_12),
                                    mm_insert_epi8(mm_insert_epi8(mm_insert_epi8(mm_cvtsi32_si128(hooks_data_1878b0[j + 9]),
                                                                                 hooks_data_1878b0[j + 25], 4),
                                                                  hooks_data_1878b0[j + 41], 8),
                                                   hooks_data_1878b0[j + 57], 12)),
                                vector_3);
                            vector_14 = mm_srli_epi32(mm_xor_si128(mm_or_si128(mm_cmpeq_epi32(mm_min_epu32(vector_13, vector_6), vector_13),
                                                                               mm_cmpeq_epi32(mm_min_epu32(vector_12, vector_5), vector_5)),
                                                                   vector_2),
                                                      0x1Fu);
                            vector_15 = mm_packus_epi32(vector_14, vector_14);
                            vector_11 = mm_or_si128(vector_11, mm_packus_epi16(vector_15, vector_15));
                        }
                        vector_16 = mm_or_si128(mm_srli_epi32(vector_11, 0x10u), vector_11);
                        value_9 = mm_cvtsi128_si32(mm_or_si128(mm_srli_epi16(vector_16, 8u), vector_16));
                        for (k = 4; k != 1876; k += 72)
                            value_9 |= value_6 > *(uint32 *)&hooks_data_189630[k - 4] &&
                                       *(uint32 *)&hooks_data_189630[k - 4] + (uint32)hooks_data_189630[k] > value_4;
                        value_25 = value_6;
                        if (value_9) {
                            value_10 = -2;
                            do {
                                *(uint16 *)(value_5 + value_10 + 2) = 2831;
                                value_10 += 2LL;
                            } while (value_10 < 0x3FFE);
                            value_11 = 0;
                            do {
                                value_12 = value_11 + value_4;
                                value_13 = value_11 + value_4 + 4096;
                                value_14 = 0;
                                value_15 = 0;
                                do {
                                    value_15 |= value_13 > *(uint32 *)&hooks_data_186dc0[value_14] &&
                                                *(uint32 *)&hooks_data_186dc0[value_14] + 14 > value_12;
                                    value_14 += 8;
                                } while (value_14 != 688);
                                vector_17 = mm_cvtsi32_si128(value_15);
                                vector_18 = mm_shuffle_epi32(mm_cvtsi32_si128(value_13), 0);
                                vector_19 = mm_shuffle_epi32(mm_cvtsi32_si128(value_12), 0);
                                for (m = 246; m != 7286; m += 320) {
                                    vector_20 = mm_insert_epi32(
                                        mm_insert_epi32(mm_insert_epi32(mm_cvtsi32_si128(*(uint32 *)&hooks_data_187ab0[m - 246]),
                                                                        *(uint32 *)&hooks_data_187ab0[m - 166], 1),
                                                        *(uint32 *)&hooks_data_187ab0[m - 86], 2),
                                        *(uint32 *)&hooks_data_187ab0[m - 6], 3);
                                    vector_21 = mm_add_epi32(
                                        mm_and_si128(
                                            mm_cvtepi8_epi32(mm_cmpeq_epi8(
                                                mm_insert_epi8(mm_insert_epi8(mm_insert_epi8(mm_cvtsi32_si128(hooks_data_187ab0[m - 240]),
                                                                                             hooks_data_187ab0[m - 160], 1),
                                                                              hooks_data_187ab0[m - 80], 2),
                                                               hooks_data_187ab0[m], 3),
                                                vector_1)),
                                            si128),
                                        mm_add_epi32(
                                            mm_insert_epi8(mm_insert_epi8(mm_insert_epi8(mm_cvtsi32_si128(hooks_data_187ab0[m - 241]),
                                                                                         hooks_data_187ab0[m - 161], 4),
                                                                          hooks_data_187ab0[m - 81], 8),
                                                           hooks_data_187ab0[m - 1], 12),
                                            mm_add_epi32(
                                                mm_insert_epi8(mm_insert_epi8(mm_insert_epi8(mm_cvtsi32_si128(hooks_data_187ab0[m - 242]),
                                                                                             hooks_data_187ab0[m - 162], 4),
                                                                              hooks_data_187ab0[m - 82], 8),
                                                               hooks_data_187ab0[m - 2], 12),
                                                vector_20)));
                                    vector_22 = mm_srli_epi32(
                                        mm_xor_si128(mm_or_si128(mm_cmpeq_epi32(mm_min_epu32(vector_21, vector_19), vector_21),
                                                                 mm_cmpeq_epi32(mm_min_epu32(vector_20, vector_18), vector_18)),
                                                     vector_2),
                                        0x1Fu);
                                    vector_23 = mm_packus_epi32(vector_22, vector_22);
                                    vector_17 = mm_or_si128(vector_17, mm_packus_epi16(vector_23, vector_23));
                                }
                                vector_24 = mm_or_si128(mm_srli_epi32(vector_17, 0x10u), vector_17);
                                vector_25 = mm_cvtepu8_epi64(mm_or_si128(mm_srli_epi16(vector_24, 8u), vector_24));
                                for (n = 0; n != 512; n += 64) {
                                    vector_26 =
                                        mm_insert_epi32(mm_insert_epi32(mm_insert_epi32(mm_cvtsi32_si128(*(uint32 *)&hooks_data_1878b0[n]),
                                                                                        *(uint32 *)&hooks_data_1878b0[n + 16], 1),
                                                                        *(uint32 *)&hooks_data_1878b0[n + 32], 2),
                                                        *(uint32 *)&hooks_data_1878b0[n + 48], 3);
                                    vector_27 = mm_add_epi32(
                                        mm_add_epi32(
                                            mm_add_epi32(
                                                mm_insert_epi8(mm_insert_epi8(mm_insert_epi8(mm_cvtsi32_si128(hooks_data_1878b0[n + 8]),
                                                                                             hooks_data_1878b0[n + 24], 4),
                                                                              hooks_data_1878b0[n + 40], 8),
                                                               hooks_data_1878b0[n + 56], 12),
                                                vector_26),
                                            mm_insert_epi8(mm_insert_epi8(mm_insert_epi8(mm_cvtsi32_si128(hooks_data_1878b0[n + 9]),
                                                                                         hooks_data_1878b0[n + 25], 4),
                                                                          hooks_data_1878b0[n + 41], 8),
                                                           hooks_data_1878b0[n + 57], 12)),
                                        vector_3);
                                    vector_28 = mm_srli_epi32(
                                        mm_xor_si128(mm_or_si128(mm_cmpeq_epi32(mm_min_epu32(vector_27, vector_19), vector_27),
                                                                 mm_cmpeq_epi32(mm_min_epu32(vector_26, vector_18), vector_18)),
                                                     vector_2),
                                        0x1Fu);
                                    vector_29 = mm_packus_epi32(vector_28, vector_28);
                                    vector_25 = mm_or_si128(vector_25, mm_packus_epi16(vector_29, vector_29));
                                }
                                vector_30 = mm_or_si128(mm_srli_epi32(vector_25, 0x10u), vector_25);
                                value_16 = mm_cvtsi128_si32(mm_or_si128(mm_srli_epi16(vector_30, 8u), vector_30));
                                for (ii = 4; ii != 1876; ii += 72)
                                    value_16 |= value_13 > *(uint32 *)&hooks_data_189630[ii - 4] &&
                                                *(uint32 *)&hooks_data_189630[ii - 4] + (uint32)hooks_data_189630[ii] > value_12;
                                if (value_16) {
                                    add_game_code_page(value_12);
                                    vector_3 = mm_load_si128((const Vec128 *)&block_16b5b0);
                                    vector_2 = (Vec128)-1LL;
                                    si128 = mm_load_si128((const Vec128 *)&hooks_block_16b280);
                                    vector_1 = AS(Vec128, 0);
                                }
                                value_17 = value_11 < 0x3000;
                                value_11 += 4096;
                            } while (value_17);
                        }
                        value_3 = value_25;
                    } while (value_25 < value_26);
                }
                value_2 = value_23 + 1;
            } while (value_23 + 1 < (uint64)(uint32)hooks_int_1e9b64);
        }
        for (jj = 4; jj != 692; jj += 8) {
            value_18 = *(uint32 *)&hooks_data_186dc0[jj - 4];
            select_standin = ((void *(*)())select_standin_by_id)(hooks_data_186dc0[jj]);
            value_19 = hooks_long_1e9b58;
            AT(uint32, hooks_long_1e9b58, value_18) = 9727;
            *(uint16 *)(value_19 + value_18 + 4) = 0;
            *(uint64 *)(value_18 + hooks_long_1e9b58 + 6) = select_standin;
        }
        value_20 = 0;
        value_1 = value_24;
        do {
            if (!hooks_data_187ab0[value_20 + 4])
                install_function_standin((uint32 *)&hooks_data_187ab0[value_20], 0);
            value_20 += 80;
        } while (value_20 != 7040);
        for (kk = 5; kk != 1877; kk += 72) {
            value_21 = *(uint32 *)&hooks_data_189630[kk - 5];
            value_22 = hooks_data_189630[kk - 1];
            memcpy_import();
            add_patched_game_range(value_21, value_22);
        }
        for (mm = 0; mm != 512; mm += 16)
            write_jump_standin((uint32 *)&hooks_data_1878b0[mm]);
        AT(uint64, value_24, 179662392) = 0;
        AT(uint32, value_24, 179555712) = -1;
        AT(uint128, value_24, 180054272) = 0;
        AT(uint64, value_24, 180057504) = 0;
        AT(uint64, value_24, 180054296) = 0;
        AT(uint64, value_24, 179777032) = get_standin_descriptor_table();
        AT(uint128, value_24, 179846840) = 0;
        add_patched_game_range(0xAB56E38u, 8u);
        add_patched_game_range(0xAB3CD80u, 4u);
        add_patched_game_range(0xABB6900u, 0x10u);
        add_patched_game_range(0xABB6918u, 8u);
        add_patched_game_range(0xAB72E08u, 8u);
        add_patched_game_range(0xAB83EB8u, 0x10u);
        add_patched_game_range(0xAB46140u, 0x410u);
        add_patched_game_range(0xABCE178u, 8u);
        add_patched_game_range(0xABCE1B0u, 8u);
        add_patched_game_range(0xABBE2E8u, 8u);
        add_patched_game_range(0xABBE8C8u, 8u);
        add_patched_game_range(0xAAD44E0u, 0x20u);
        init_game_lock_field(value_24);
        set_up_game_image_addresses(value_24);
        init_script_hook_fields(value_24);
        set_player_base(value_24);
        set_game_base_pointers(value_24);
        init_pad_action_patches(value_24);
        init_frame_timer_field(value_24);
        watch_script_weather(value_24);
        set_menu_hook_base(value_24);
        set_pose_base(value_24);
        set_game_image_copy(value_24);
    }
    return value_1 != 0;
}

// Picks the replacement function for an id across several tables.
void *select_standin_by_id(int64 arg_1, int64 arg_2) {
    void (*result)(void);

    if ((uint8)arg_1 < 0x48u) {
        if ((uint8)arg_1 <= 0x16u)
            return (void (*)(void))get_low_standin_by_id((uint8)arg_1);
        if ((uint8)arg_1 <= 0x19u)
            return (void (*)(void))get_frame_handler_standin((uint8)arg_1);
        if ((uint8)arg_1 <= 0x1Du)
            return (void (*)(void))get_frame_standin_by_id((uint8)arg_1);
        if ((uint8)arg_1 == 53)
            return (void (*)(void))((void *(*)())get_name_lookup_standin)(arg_1, arg_2);
        if ((uint8)arg_1 >= 0x46u)
            return (void (*)(void))get_replacement_native_function((uint8)arg_1);
        if ((uint8)arg_1 >= 0x44u)
            return (void (*)(void))((void *(*)())get_release_standin)((uint8)arg_1, arg_2);
        if ((uint8)arg_1 >= 0x3Fu)
            return (void (*)(void))get_standin_function_by_id((uint8)arg_1);
        if ((uint8)arg_1 == 62)
            return (void (*)(void))((void *(*)())get_world_get_near_standin)(arg_1, arg_2);
        if ((uint8)arg_1 >= 0x39u)
            return (void (*)(void))get_pose_standin_by_id((uint8)arg_1);
        if ((uint8)arg_1 < 0x36u)
            return (void (*)(void))get_replacement_native_function((uint8)arg_1);
        return (void (*)(void))get_lock_standin_by_id((uint8)arg_1);
    } else {
        switch ((char)arg_1) {
        case 'I':
            result = cpp_frame_handler_stub_a;
            break;
        case 'J':
            result = cpp_frame_handler_stub_b;
            break;
        case 'K':
            result = (void (*)(void))inside_57358;
            break;
        case 'L':
            result = (void (*)(void))inside_57364;
            break;
        case 'M':
            result = (void (*)(void))inside_57370;
            break;
        case 'N':
            result = (void (*)(void))inside_5737c;
            break;
        case 'O':
            result = (void (*)(void))inside_57388;
            break;
        default:
            result = (void (*)(void))inside_57394;
            break;
        }
    }
    return result;
}

// Writes a relative offset for a stand-in and records the changed range.
int64 write_jump_standin(uint32 *pointer_1) {
    uint32 value_1, value_2, value_3;

    value_1 = *pointer_1;
    value_2 = *((uint8 *)pointer_1 + 9) + *pointer_1 + *((uint8 *)pointer_1 + 8) + 4;
    value_3 = value_2 - *pointer_1;
    memset();
    memcpy_import();
    *(uint32 *)(*((uint8 *)pointer_1 + 8) + hooks_long_1e9b58 + *pointer_1) = pointer_1[3] - value_2;
    return (int64)add_patched_game_range(value_1, value_3);
}

// Stand-in that returns zero.
int64 standin_return_zero(void) {
    return 0;
}

// Decrements a reference count and calls on when it reaches zero.
int64 release_reference_count(int64 arg_1) {
    int64 value_1, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if ((AT(uint32, arg_1, 16))-- == 1)
        return call_release_function(arg_1, value_1);
    return result;
}

// Looks up function 69 and calls it for the object.
int64 call_release_function(int64 arg_1, int64 arg_2) {
    int64 value_2;
    int64 (*value_1)(int64, int64, int64, int64);

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_1 = (int64 (*)(int64, int64, int64, int64))((void *(*)())get_release_standin)(69, arg_2);
    return value_1(69, arg_2, value_2, arg_1);
}

// Copies a 32-bit value if the destination is given.
int64 copy_dword_if_destination(uint32 *pointer_1, uint32 *pointer_2) {
    int64 result;

    if (pointer_1) {
        result = *pointer_2;
        *pointer_1 = result;
    }
    return result;
}

// Copies 16 bytes if the destination is given.
void copy_16_bytes_if_set(uint128 *pointer_1, uint128 *pointer_2) {
    if (pointer_1)
        *pointer_1 = *pointer_2;
}

// Copies a 20-byte value if the destination is given.
int64 copy_20_bytes_if_set(int64 arg_1, int64 arg_2) {
    int64 result;

    if (arg_1) {
        result = AT(uint32, arg_2, 16);
        AT(uint32, arg_1, 16) = result;
        *(uint128 *)arg_1 = *(uint128 *)arg_2;
    }
    return result;
}

// Looks up function 41 and calls it with reordered arguments.
int64 call_original_function_41(int64 arg_1, int64 arg_2) {
    int64 value_2;
    int64 (*value_1)(int64, int64, uint64, int64, int64);

    value_1 = (int64 (*)(int64, int64, uint64, int64, int64))get_replacement_native_function(41);
    LOW8(value_2) = 2;
    return value_1(41, arg_2, (uint32)arg_2, arg_1, value_2);
}

// Looks up function 45 and calls it with a dereferenced value.
int64 call_original_function_45(uint32 *pointer_1, int64 arg_1) {
    int64 value_2;
    int64 (*value_1)(int64, int64, int64, uint64);

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_1 = (int64 (*)(int64, int64, int64, uint64))((void *(*)())get_replacement_native_function)(45, arg_1);
    return value_1(45, arg_1, value_2, *pointer_1);
}

// Stand-in that does nothing.
void standin_do_nothing_a(void) {
    ;
}

// Returns the address of a static table used when building the image.
void *get_standin_descriptor_table(void) {
    return &data_189d80;
}

// Returns the address of the worldGetNear replacement.
void *get_world_get_near_standin() {
    return get_nearby_world_entities;
}

// Points at a lock-like field in the game image and clears it.
uint64 init_game_lock_field(int64 arg_1) {
    uint64 result;

    hooks_long_2a89a0 = arg_1 + 179127520;
    result = 0xFFFFFFFF00000000LL;
    AT(uint64, arg_1, 179127520) = 0xFFFFFFFF00000000LL;
    AT(uint128, arg_1, 179127528) = 0;
    AT(uint64, arg_1, 179127544) = 0;
    return result;
}

// Probably: clears a flag that was set while the watched lock was held.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/hooks.s.
void clear_menu_busy_flag(void) {
    if (hooks_byte_2a89a8 == 1) {
        hooks_byte_2a89a8 = 0;
        JUMPOUT(0x401000);
    }
}
#endif

extern _UNKNOWN inside_57751;

// Probably: continues only when the watched lock is held and not yet flagged. Careful: it goes on inside of
// another function, and this C does not show what it hands over; the ELF uses the exact code.
int64 check_lock_free_to_flag(void) {
    if (!hooks_long_2a89a0 || AT(int, hooks_long_2a89a0, 16) <= 0 || (hooks_byte_2a89a8 & 1) != 0)
        continue_at(inside_57751);
    return flag_lock_if_game_ready();
}

// Sets the flag when the game is ready.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/hooks.s.
int64 flag_lock_if_game_ready(void) {
    int64 result;

    result = is_on_script_thread();
    if ((uint8)result) {
        hooks_byte_2a89a8 = 1;
        JUMPOUT(0x401050);
    }
    return result;
}
#endif

// Returns one of two release routines by function id.
void *get_release_standin(int arg_1) {
    int64 (*result)();

    result = inside_5777a;
    if (arg_1 == 68)
        return inside_5776e;
    return result;
}

// Stand-in that takes a recursive lock owned by the current thread.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/hooks.s.
int64 enter_game_lock_standin(int64 arg_1) {
    int64 result;
    int value_1;

    if (arg_1) {
        value_1 = AT(uint32, arg_1, 16);
        if (value_1 <= 0) {
            AT(uint32, arg_1, 16) = 0;
            *(uint64 *)arg_1 = ((uint64) * (uint32 *)(get_current_thread_block() + 7816) << 32) | 1;
            value_1 = AT(uint32, arg_1, 16);
        }
        result = (uint32)(value_1 + 1);
        AT(uint32, arg_1, 16) = result;
        if (hooks_long_2a89a0 == arg_1 && (hooks_byte_2a89a8 & 1) == 0) {
            result = is_on_script_thread();
            if ((uint8)result) {
                hooks_byte_2a89a8 = 1;
                JUMPOUT(0x401050);
            }
        }
    }
    return result;
}
#endif

// Stand-in that resets a lock to its free value and clears the flag.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/hooks.s.
uint64 reset_game_lock_standin(uint64 *pointer_1) {
    uint64 result;

    result = 0xFFFFFFFF00000000LL;
    *pointer_1 = 0xFFFFFFFF00000000LL;
    if ((uint64 *)hooks_long_2a89a0 == pointer_1 && (hooks_byte_2a89a8 & 1) != 0) {
        hooks_byte_2a89a8 = 0;
        JUMPOUT(0x401000);
    }
    return result;
}
#endif

// Returns the stand-in for function ids 54 to 56.
void *get_lock_standin_by_id(int arg_1) {
    switch (arg_1) {
    case '6':
        return inside_57882;
    case '8':
        return inside_5789a;
    case '7':
        return inside_5788e;
    }
    return 0;
}

extern _UNKNOWN inside_57919;

// Runs the range check only when the game base is set. Careful: it goes on inside of another function, and this
// C does not show what it hands over; the ELF uses the exact code.
int64 is_range_in_menu_fields_if_set(void) {
    uint64 value_1, value_2;
    int64 result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (!long_2a89b0)
        continue_at(inside_57919);
    LOW8(result) = is_range_in_menu_fields(value_1, value_2);
    return result;
}

// Tells whether a range lies inside one of three watched game fields.
bool is_range_in_menu_fields(uint64 arg_1, uint64 arg_2) {
    int64 value_1;
    bool value_2, value_3;

    if (!are_web_page_hooks_available())
        return 0;
    value_1 = 0;
    do {
        value_2 = arg_2 >= 0x21 || long_2a89b0 + (uint64) * (uint32 *)((char *)&hooks_data_189e80 + value_1) > arg_1 ||
                  arg_2 + arg_1 > long_2a89b0 + (uint64) * (uint32 *)((char *)&hooks_data_189e80 + value_1) + 32;
        if (!value_2)
            break;
        value_3 = value_1 == 8;
        value_1 += 4;
    } while (!value_3);
    return !value_2;
}

// Stand-in that returns zero.
int64 standin_return_zero_b(void) {
    return 0;
}

// Returns a function from a table by id.
int64 get_low_standin_by_id(int arg_1) {
    return hooks_data_1ea070[arg_1];
}

// Stand-in that returns zero.
int64 standin_return_zero_c(void) {
    return 0;
}

// Stand-in that does nothing.
void standin_do_nothing_b(void) {
    ;
}

// Stand-in that returns zero.
int64 standin_return_zero_d(void) {
    return 0;
}

// Stand-in that does nothing.
void standin_do_nothing_c(void) {
    ;
}

// Stand-in that does nothing.
void standin_do_nothing_d(void) {
    ;
}

// Stand-in that does nothing.
void standin_do_nothing_e(void) {
    ;
}

// Stand-in that does nothing.
void standin_do_nothing_f(void) {
    ;
}

// Stand-in that returns zero.
int64 standin_return_zero_e(void) {
    return 0;
}

// Checks and indexes the table of PC game functions, marking switched-off rows.
char load_pc_function_table(int64 arg_1, uint64 arg_2, int64 arg_3, uint8 *pointer_1, int64 arg_4) {
    int value_1, value_4, value_6;
    int64 value_2, value_5, value_10;
    uint64 value_3;
    uint8 value_7, value_8;
    char value_9, result;
    uint8 *pointer_2;
    uint8 *pointer_3;

    hooks_long_2ad250 = 0;
    hooks_long_2ad258 = arg_3;
    value_1 = 0;
    hooks_int_2ad260 = 0;
    memset();
    hooks_int_2c9288 = 0;
    if (arg_4 <= 0)
        goto LABEL_26;
    pointer_2 = &pointer_1[arg_4];
    value_2 = 0x80100000200LL;
    do {
        do {
            value_3 = *pointer_1;
            if (value_3 > 0x2B)
                break;
            if (!_bittest64(&value_2, value_3))
                break;
            ++pointer_1;
        } while (pointer_1 < pointer_2);
        if (pointer_2 - pointer_1 >= 2 && *pointer_1 == 48)
            pointer_1 += 2 * ((pointer_1[1] & 0xDF) == 88);
        if (pointer_1 >= pointer_2) {
            pointer_3 = pointer_1;
            goto LABEL_21;
        }
        value_4 = (uint32)pointer_2 - (uint32)pointer_1;
        pointer_3 = pointer_2;
        value_5 = 0;
        value_6 = 0;
        while (1) {
            value_7 = pointer_1[value_5];
            value_8 = value_7 - 48;
            if ((uint8)(value_7 - 48) >= 0xAu)
                break;
        LABEL_14:
            value_6 = value_8 | (16 * value_6);
            if (pointer_2 - pointer_1 == ++value_5)
                goto LABEL_18;
        }
        value_9 = value_7 | 0x20;
        if ((uint8)(value_9 - 97) <= 5u) {
            value_8 = value_9 - 87;
            goto LABEL_14;
        }
        value_4 = value_5;
        pointer_3 = &pointer_1[value_5];
    LABEL_18:
        if ((uint32)(value_4 - 1) <= 7 && value_1 <= 511) {
            hooks_int_2c9288 = value_1 + 1;
            hooks_int_2c9290[value_1++] = value_6;
        }
    LABEL_21:
        while (pointer_3 < pointer_2) {
            pointer_1 = pointer_3 + 1;
            if (*pointer_3++ == 10)
                goto LABEL_25;
        }
        pointer_1 = pointer_3;
    LABEL_25:;
    } while (pointer_1 < pointer_2);
LABEL_26:
    result = 0;
    if (arg_1) {
        if (arg_2 >= 0x18) {
            hooks_block_2c9270 = *(uint128 *)arg_1;
            hooks_long_2c9280 = AT(uint64, arg_1, 16);
            result = 0;
            if ((uint32)hooks_block_2c9270 == 827474768) {
                if (DWORD2(hooks_block_2c9270)) {
                    result = 0;
                    if (DWORD2(hooks_block_2c9270) == (uint32)(DWORD1(hooks_block_2c9270) + 63) >> 6) {
                        value_10 = 16LL * HIGH32(hooks_block_2c9270) + 8LL * DWORD2(hooks_block_2c9270) + 24;
                        if (value_10 == (uint32)hooks_long_2c9280) {
                            if (HIGH32(hooks_long_2c9280) + value_10 == arg_2) {
                                hooks_long_2ad250 = arg_1;
                                return 1;
                            } else {
                                return 0;
                            }
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Searches the table for a PC offset and returns its console address and name.
char find_pc_function_row(uint32 arg_1, int64 arg_2) {
    uint32 value_1, value_3, value_8, value_9, value_11, value_16, value_17, value_19, value_23;
    int value_2, value_10;
    int64 value_4, value_6, value_20, value_21, value_22;
    uint64 value_5, value_7;
    char result, value_12, value_15, value_18;
    bool value_13;
    uint8 value_14;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;

    if (!hooks_long_2ad250 || AT(uint32, hooks_long_2ad250, 24) > arg_1)
        return 0;
    value_1 = DWORD2(hooks_block_2c9270);
    value_2 = 0;
    if (DWORD2(hooks_block_2c9270) < 2) {
        value_4 = 0;
    } else {
        value_3 = 0;
        do {
            if (*(uint32 *)(hooks_long_2ad250 + 8LL * ((value_3 + value_1) >> 1) + 24) > arg_1)
                value_1 = (value_3 + value_1) >> 1;
            else
                value_3 = (value_3 + value_1) >> 1;
        } while (value_1 - value_3 > 1);
        value_4 = 8LL * value_3;
    }
    value_5 = *(uint64 *)(hooks_long_2ad250 + value_4 + 24);
    value_6 = hooks_long_2ad250 + (uint32)hooks_long_2c9280;
    value_23 = HIGH32(hooks_block_2c9270);
    pointer_1 = (uint8 *)(value_6 + HIGH32(value_5));
    value_7 = value_6 + HIGH32(hooks_long_2c9280);
    value_22 = value_6 - (uint32)(16 * HIGH32(hooks_block_2c9270));
    value_8 = 0;
    while (1) {
        result = 0;
        if ((uint64)pointer_1 >= value_7 || (uint32)value_5 > arg_1)
            return result;
        pointer_2 = pointer_1 + 1;
        value_9 = 0;
        value_10 = 0;
        if ((uint64)(pointer_1 + 1) < value_7) {
            pointer_3 = pointer_1 + 2;
            value_10 = 0;
            value_11 = 0;
            do {
                pointer_2 = pointer_3;
                value_12 = *(pointer_3 - 1);
                value_10 |= (value_12 & 0x7F) << value_11;
                if (value_12 >= 0)
                    break;
                if ((uint64)pointer_2 >= value_7)
                    break;
                pointer_3 = pointer_2 + 1;
                value_13 = value_11 <= 0x1B;
                value_11 += 7;
            } while (value_13);
        }
        value_14 = *pointer_1;
        value_15 = *pointer_1 & 3;
        if (value_15 == 3)
            goto LABEL_33;
        value_9 = 0;
        if ((uint64)pointer_2 >= value_7) {
            value_16 = 0;
        } else {
            value_16 = 0;
            pointer_4 = pointer_2 + 1;
            value_17 = 0;
            do {
                pointer_2 = pointer_4;
                value_18 = *(pointer_4 - 1);
                value_16 |= (value_18 & 0x7F) << value_17;
                if (value_18 >= 0)
                    break;
                if ((uint64)pointer_2 >= value_7)
                    break;
                pointer_4 = pointer_2 + 1;
                value_13 = value_17 <= 0x1B;
                value_17 += 7;
            } while (value_13);
        }
        value_8 += (value_16 >> 1) ^ -(value_16 & 1);
        if ((uint64)pointer_2 >= value_7) {
        LABEL_33:
            pointer_1 = pointer_2;
        } else {
            pointer_5 = pointer_2 + 1;
            value_9 = 0;
            value_19 = 0;
            do {
                pointer_1 = pointer_5;
                value_9 |= (*(pointer_5 - 1) & 0x7F) << value_19;
                if ((*(pointer_5 - 1) & 0x80u) == 0)
                    break;
                if ((uint64)pointer_5 >= value_7)
                    break;
                ++pointer_5;
                value_13 = value_19 <= 0x1B;
                value_19 += 7;
            } while (value_13);
        }
        LOW32(value_5) = value_10 + value_5;
        if ((uint32)value_5 == arg_1) {
            *(uint128 *)arg_2 = 0;
            AT(uint64, arg_2, 16) = 0;
            AT(uint32, arg_2, 24) = arg_1;
            AT(uint8, arg_2, 28) = value_15;
            AT(uint8, arg_2, 29) = (value_14 >> 2) & 7;
            AT(uint8, arg_2, 30) = value_14 >> 5;
            AT(uint8, arg_2, 31) = 0;
            result = 1;
            if (value_15 == 3)
                return result;
            if (value_9 < value_23) {
                value_20 = 16 * value_9;
                value_21 = AT(uint64, value_22, value_20);
                AT(uint64, arg_2, 15) = *(uint64 *)(value_22 + value_20 + 7);
                AT(uint64, arg_2, 8) = value_21;
                *(uint64 *)arg_2 = 16LL * value_8 + hooks_long_2ad258 - 0x400000;
                return is_likely_hex_or_code_name((uint8 *)(arg_2 + 8));
            }
            return 0;
        }
        if (++value_2 == 64)
            return 0;
    }
}

// Decides which console function serves a mod's call into PC code, logging once.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/hooks.s.
int64 resolve_pc_game_call(uint32 arg_1, int64 arg_2, int64 arg_3, uint64 *pointer_1) {
    uint32 value_1;
    int value_2, value_19, value_22;
    int64 value_3, value_8, value_10, value_13, snprintf_2, value_18, value_23, value_24;
    int32 value_5;
    uint32 value_6, value_21;
    int128 wide_1, wide_2, wide_3, wide_4;
    bool value_7;
    uint64 value_9, value_12, value_14, value_15, value_16, value_17, translate_image_address_2, translate_image_address_3, value_25,
        value_26;
    char value_11;
    uint8 value_20;
    volatile int32 *value_4;
    char *text_1;
    const char *text_2;
    uint64 *pointer_2;

    pointer_2 = pointer_1;
    value_24 = arg_3;
    value_23 = arg_2;
    value_1 = (-1640531535 * (arg_1 >> 4)) >> 21;
    value_2 = 2048;
    while (1) {
        value_3 = 56LL * value_1;
        value_4 = (volatile int32 *)&hooks_data_2ad270[value_3];
        value_5 = *(uint32 *)&hooks_data_2ad270[value_3];
        if (!value_5) {
            if (!find_pc_function_row(arg_1, &wide_3))
                return 0;
            value_5 = atomic_compare_exchange(value_4, arg_1, 0);
            if (!value_5)
                break;
        }
        if (value_5 == arg_1) {
            while (!*(uint32 *)&hooks_data_2ad270[value_3 + 4])
                mm_pause();
            goto LABEL_26;
        }
        value_1 = ((uint16)value_1 + 1) & 0x7FF;
        if (!--value_2)
            return 0;
    }
    wide_1 = wide_3;
    *(uint128 *)&hooks_data_2ad270[value_3 + 24] = wide_4;
    *(uint128 *)&hooks_data_2ad270[value_3 + 8] = wide_1;
    if (hooks_int_2c9288 <= 0) {
        value_7 = 0;
    } else {
        value_7 = 1;
        if (hooks_int_2c9290[0] != arg_1) {
            value_8 = 0;
            while ((uint32)hooks_int_2c9288 - 1LL != value_8) {
                value_9 = value_8 + 1;
                if (hooks_int_2c9290[++value_8] == arg_1)
                    goto LABEL_19;
            }
            value_9 = (uint32)hooks_int_2c9288;
        LABEL_19:
            value_7 = value_9 < (uint32)hooks_int_2c9288;
        }
    }
    text_1 = &hooks_data_2ad270[value_3 + 40];
    *text_1 = value_7;
    *((uint32 *)text_1 - 9) = 1;
    atomic_increment(hooks_int_2ad260);
    if (LOW32(long_203d40[0]) && (value_10 = long_203d68, value_10 == get_thread_block_pointer()) && LOW8(long_203d40[0]))
        text_2 = (const char *)&long_203d40[24 * (uint32)LOW8(long_203d40[0]) + 20];
    else
        text_2 = aAMod;
    if (*text_1) {
        write_log_line_cc1cc("%s calls +%#x of the PC game: that row is switched off in rows_off.txt, the call fails", text_2,
                             *(uint32 *)&hooks_data_2ad270[value_3 + 32]);
    } else {
        value_19 = (uint8)hooks_data_2ad270[value_3 + 36];
        if (value_19 == 2) {
            write_log_line_cc1cc("%s calls +%#x of the PC game: %#llx of the console's does it (level %u, \"%s\"), a row nobody has looked "
                                 "at yet. If the game closes now, write "
                                 "%#x into rows_off.txt",
                                 text_2, *(uint32 *)&hooks_data_2ad270[value_3 + 32],
                                 *(uint64 *)&hooks_data_2ad270[value_3 + 8] - hooks_long_2ad258 + 0x400000,
                                 (uint8)hooks_data_2ad270[value_3 + 37], &hooks_data_2ad270[value_3 + 16],
                                 *(uint32 *)&hooks_data_2ad270[value_3 + 32]);
        } else if (value_19 == 3) {
            value_20 = hooks_data_2ad270[value_3 + 38];
            if (value_20 >= 8u)
                value_20 = 0;
            write_log_line_cc1cc("%s calls +%#x of the PC game: known, but not used, because %s. The call fails", text_2,
                                 *(uint32 *)&hooks_data_2ad270[value_3 + 32],
                                 (const char *)&hooks_data_19e10c + *((int *)&hooks_data_19e10c + value_20));
        }
    }
LABEL_26:
    _InterlockedIncrement64((volatile int64 *)&hooks_data_2ad270[value_3 + 48]);
    value_6 = 1;
    if (hooks_data_2ad270[value_3 + 40] || hooks_data_2ad270[value_3 + 36] == 3)
        return value_6;
    value_11 = hooks_data_2ad270[value_3 + 16];
    if (!value_11) {
    LABEL_56:
        *pointer_2 = &hooks_data_2ad270[value_3 + 8];
        return 2;
    }
    value_24 -= 32;
    value_12 = 0;
    while (1) {
        value_13 = value_24;
        if (value_12 < 4)
            value_13 = value_23;
        value_25 = value_12;
        value_14 = *(uint64 *)(value_13 + 8 * value_12);
        snprintf_2 = snprintf();
        value_26 = value_14;
        value_15 = value_14 - 0x10000;
        if (snprintf_2 && value_15 >> 16 > 0x7FFFFFFE)
            return 1;
        if ((value_11 & 0xFD) != 0x69)
            goto LABEL_55;
        if (value_11 == 107)
            break;
        if ((uint8)is_address_in_game_or_host(value_26))
            goto LABEL_66;
        if (value_11 == 105) {
            value_17 = value_15;
            translate_image_address_2 = value_26;
            if ((uint8)is_game_address_needing_standin(value_26))
                goto LABEL_65;
            if ((translate_image_address_2 & 7) == 0 && value_17 >> 16 <= 0x7FFFFFFE && is_memory_readable(translate_image_address_2, 32)) {
                wide_2 = *(uint128 *)translate_image_address_2;
                wide_4 = AT(uint128, translate_image_address_2, 16);
                wide_3 = wide_2;
                value_18 = 0;
                while (!(uint8)is_game_address_needing_standin(*(uint64 *)((char *)&wide_3 + value_18))) {
                    value_18 += 8;
                    if (value_18 == 32) {
                        translate_image_address_3 = wide_3;
                        if (!is_address_in_game_data_part(wide_3) &&
                            ((translate_image_address_3 & 7) != 0 || !find_module_by_address() ||
                             !is_memory_readable(translate_image_address_3, 8) ||
                             !(uint8)is_game_address_needing_standin(*(uint64 *)translate_image_address_3)))
                            goto LABEL_55;
                        break;
                    }
                }
            LABEL_65:
                value_21 = 1;
                goto LABEL_67;
            }
        }
    LABEL_55:
        value_11 = *((uint8 *)value_4 + value_25 + 17);
        value_12 = value_25 + 1;
        if (!value_11)
            goto LABEL_56;
    }
    value_16 = value_26;
    if ((uint8)is_game_address_needing_standin(value_26)) {
        if (!get_standin_for_game_call(value_16, (uint32)value_11)) {
            value_21 = 2;
            goto LABEL_67;
        }
        goto LABEL_55;
    }
    if (!(uint8)is_address_in_game_or_host(value_16))
        goto LABEL_55;
LABEL_66:
    value_21 = 0;
LABEL_67:
    value_22 = (uint8)hooks_data_2ad270[value_3 + 41];
    value_6 = 1;
    if (!_bittest(&value_22, value_21)) {
        hooks_data_2ad270[value_3 + 41] = value_22 | (1 << value_21);
        write_log_line_cc1cc("+%#x of the PC game cannot be called with this argument (%d): %s. The call fails", arg_1, value_25 + 1,
                             (const char *)&hooks_data_19e100 + *((int *)&hooks_data_19e100 + value_21));
    }
    return value_6;
}
#endif

// Forwards to the lookup of the current thread's bridge value.
int64 get_bridge_value_for_thread(void) {
    return get_current_thread_bridge_value();
}

// Sums counters of the function table rows and usage.
int64 get_function_table_stats(int64 arg_1) {
    int64 result, i;
    int value_1;
    Vec128 vector_1;

    result = arg_1;
    value_1 = 0;
    if (hooks_long_2ad250)
        value_1 = DWORD1(hooks_block_2c9270);
    *(uint32 *)arg_1 = value_1;
    AT(uint32, arg_1, 4) = hooks_int_2ad260;
    AT(uint32, arg_1, 8) = hooks_int_2c9288;
    vector_1 = AS(Vec128, 0);
    for (i = 104; i != 114792; i += 112)
        vector_1 = mm_add_epi64(vector_1, mm_unpacklo_epi64(mm_loadl_epi64((const Vec128 *)((char *)&hooks_data_2ad270 + i - 56)),
                                                            mm_loadl_epi64((const Vec128 *)((char *)&hooks_data_2ad270 + i))));
    AT(uint64, arg_1, 16) = mm_add_epi64(mm_shuffle_epi32(vector_1, 238), vector_1).m128i_u64[0];
    return result;
}

// Stand-in that returns zero.
int64 standin_return_zero_f(void) {
    return 0;
}

// Returns the stand-in for function ids 26 to 29.
void *get_frame_standin_by_id(int arg_1) {
    int64 (*result)();

    switch (arg_1) {
    case 26:
        result = inside_5b38e;
        break;
    case 27:
        result = inside_5b39a;
        break;
    case 28:
        result = inside_5b3a6;
        break;
    case 29:
        result = (int64 (*)())get_player_ped_standin(29);
        break;
    default:
        result = 0;
        break;
    }
    return result;
}

// Tells whether a range lies in any of the watched game fields.
int64 is_range_in_watched_fields(uint64 arg_1, uint64 arg_2) {
    uint32 value_1;
    int64 value_2;

    value_2 = long_2d4a40;
    LOW8(value_1) = 1;
    if (!is_range_in_player_field(arg_1, arg_2) && !is_range_in_camera_field(arg_1, arg_2)) {
        if (long_2d4a40) {
            value_1 = 0;
            if (arg_2 <= 5 && value_2 + 43962519 <= arg_1)
                LOW8(value_1) = arg_1 + arg_2 <= value_2 + 43962524;
        } else {
            return 0;
        }
    }
    return value_1;
}

// Stores a given or default object pointer into a record.
void fill_record_default_pointer(void *pointer_1, int64 arg_1, int64 arg_2) {
    void *pointer_2;

    if (arg_2) {
        pointer_2 = &data_2d4a48;
        if (pointer_1)
            pointer_2 = pointer_1;
        AT(uint64, arg_2, 24) = pointer_2;
    }
}

// Zeroes the pointer field of a record.
void clear_record_pointer(int64 arg_1) {
    if (arg_1)
        AT(uint64, arg_1, 24) = 0;
}

// Returns the default object only for argument one.
void *get_default_object_for_one(int arg_1) {
    void *result;

    result = 0;
    if (arg_1 == 1)
        return &data_2d4a48;
    return result;
}

// Stores the game base and writes a current value into one game field.
int64 init_frame_timer_field(int64 arg_1) {
    int64 result;

    hooks_long_2d5290 = arg_1;
    result = (int64)add_patched_game_range(0xA94B7A8u, 8u);
    if (hooks_long_2d5290) {
        result = find_weather_state_pointer();
        AT(uint64, hooks_long_2d5290, 177518504) = result;
    }
    return result;
}

extern _UNKNOWN inside_5b8b9;

// Refreshes the field only when the base is set. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
int64 update_timer_field_if_ready(void) {
    if (!hooks_long_2d5290)
        continue_at(inside_5b8b9);
    return update_timer_field();
}

// Writes the current value into the game field.
int64 update_timer_field(void) {
    int64 result;

    result = find_weather_state_pointer();
    AT(uint64, hooks_long_2d5290, 177518504) = result;
    return result;
}

// Returns the address of the stand-in for function 53.
void *get_name_lookup_standin() {
    return inside_5b8c8;
}

// Probably: looks up a game item by id and caches a 272-byte record for it.
char *get_converted_name_record(int64 arg_1) {
    int64 validated_float_record, i, value_3;
    int value_1, value_2;
    char *text_1;
    char *result;

    if ((int)measure_structure_shift() < 0)
        return 0;
    validated_float_record = get_validated_float_record(arg_1);
    if (!validated_float_record)
        return 0;
    text_1 = 0;
    for (i = 0; i != 17408; i += 272) {
        if (*(uint32 *)((char *)&hooks_data_2d52a0 + i) == (uint32)arg_1)
            text_1 = (char *)&hooks_data_2d52a0 + i;
    }
    if (!text_1) {
        value_1 = hooks_int_2d96a0++;
        value_2 = value_1 + 63;
        if (value_1 >= 0)
            value_2 = value_1;
        text_1 = (char *)&hooks_data_2d52a0 + 272 * (int)(value_1 - (value_2 & 0xFFFFFFC0));
    }
    *(uint32 *)text_1 = arg_1;
    value_3 = validated_float_record - (int)measure_structure_shift();
    result = text_1 + 16;
    *((uint64 *)text_1 + 7) = text_1 + 144;
    *((uint64 *)text_1 + 31) = value_3;
    return result;
}

// Checks that several field offsets of a game structure moved by the same amount.
int64 measure_structure_shift(void) {
    uint32 value_1, value_3, value_4;
    int64 result;
    bool value_2;
    uint8 *game_setting_addresses;

    game_setting_addresses = (uint8 *)get_game_setting_addresses();
    value_1 = game_setting_addresses[17];
    result = 0xFFFFFFFFLL;
    value_2 = value_1 <= 0x24;
    value_3 = value_1 - 36;
    if (value_2) {
        value_4 = -value_3;
        if (80 - game_setting_addresses[18] == value_4 && 88 - game_setting_addresses[19] == value_4) {
            result = 0xFFFFFFFFLL;
            if (92 - game_setting_addresses[20] == value_4)
                return value_4;
        }
    }
    return result;
}

// Probably: true if the first value is the game image plus a fixed offset and the second is 3.
bool match_special_game_address(int64 arg_1, int64 arg_2) {
    return long_2d96a8 != 0 && (arg_1 ^ (long_2d96a8 + 65622337) | arg_2 ^ 3) == 0;
}

// Hooks a PC game function address for a plugin and logs the result.
int64 PC_CALL hook_game_function_for_vise(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, value_3;
    int64 value_2, value_4, value_6, value_8, value_10, value_11;
    int value_5, value_7, value_9, value_12;
    char store_hooked_pointer;
    const char *text_1;
    char *text_2;
    char *text_3;
    uint64 *pointer_1;

    value_1 = 1;
    if (arg_3) {
        *(uint64 *)arg_3 = 0;
        if (arg_1) {
            if (arg_2) {
                if (*(uint32 *)arg_2 >= 0x30u && !AT(uint32, arg_2, 4) && !AT(uint32, arg_2, 44)) {
                    value_2 = AT(uint64, arg_2, 16);
                    if (value_2) {
                        value_3 = AT(uint32, arg_2, 40);
                        if (value_3 <= 0x20 && (!value_3 || AT(uint64, arg_2, 32))) {
                            value_1 = 7;
                            if (AT(uint8, arg_1, 256) != 2) {
                                value_4 = AT(uint64, arg_2, 8);
                                value_5 = 1;
                                value_6 = 0;
                                value_1 = 5;
                                while (data_393cb0[value_6]) {
                                    value_6 += 184;
                                    ++value_5;
                                    if (value_6 == 58880)
                                        return value_1;
                                }
                                value_9 = *(uint32 *)&data_393cb0[value_6 + 4];
                                value_1 = 0;
                                value_12 = value_5;
                                value_11 = value_2;
                                value_10 = value_4;
                                memset();
                                data_393cb0[value_6] = 7;
                                value_7 = (value_9 == -1) + value_9 + 1;
                                *(uint32 *)&data_393cb0[value_6 + 4] = value_7;
                                *(uint64 *)&data_393cb0[value_6 + 8] = arg_1;
                                *(uint64 *)&data_393cb0[value_6 + 16] = value_11;
                                *(uint64 *)&data_393cb0[value_6 + 24] = value_10;
                                *(uint32 *)arg_3 = value_12;
                                AT(uint32, arg_3, 4) = value_7;
                                store_hooked_pointer = store_hooked_pointer_if_ready();
                                text_1 = *(const char **)(arg_1 + 248);
                                value_8 = AT(uint64, arg_2, 8);
                                if (store_hooked_pointer) {
                                    text_2 = aItIsNotTheOneI;
                                    if (store_hooked_pointer == 3)
                                        text_2 = aAnotherOneHasI;
                                    text_3 = aNotPossibleHer;
                                    if (store_hooked_pointer != 1)
                                        text_3 = text_2;
                                    value_1 = 3;
                                    if (store_hooked_pointer != 1)
                                        value_1 = 2 * (store_hooked_pointer != 3) + 4;
                                    write_log_line_cc1cc(aViseSSFunction, text_1, aWantsToHook, value_8, text_3);
                                    unregister_vise_slot(arg_1, 7, *(uint64 *)arg_3);
                                    *(uint64 *)arg_3 = 0;
                                } else {
                                    write_log_line_cc1cc("VISE: %s %s function 0x%llx of the PC game%s", text_1, aHooks, value_8,
                                                         (const char *)&data_15b0c2);
                                    pointer_1 = *(uint64 **)(arg_2 + 24);
                                    if (pointer_1)
                                        *pointer_1 = 0;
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

// Removes a plugin's hook and clears its record.
int64 PC_CALL remove_vise_hook(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint8 *pointer_1;

    pointer_1 = (uint8 *)(arg_4 + arg_3);
    remove_function_redirect(*(uint64 *)(arg_3 + arg_4 + 24));
    *pointer_1 = 0;
    return 0;
}

// Probably: decodes the instruction at a fault and builds a replacement stub to jump to.
char patch_faulting_instruction(Vec128 *pointer_1) {
    int64 value_1, value_2, value_27, value_28, value_30, value_31, value_35, value_36, value_37;
    char value_3, value_4, result, value_29;
    uint8 value_5, value_39;
    int value_6, value_8, value_9, value_10, value_12, value_13, value_16, value_17, value_18, value_19, value_23, value_25, value_33,
        value_34;
    int value_38;
    uint32 value_7, value_15, value_22;
    bool value_11, value_14, value_20, value_24, value_40;
    BOOL value_21, value_41;
    uint64 value_26, i;
    uint16 value_32;
    uint8 *pointer_2;
    uint8 *pointer_3;

    value_1 = pointer_1[8].m128i_i64[0];
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    while (1) {
        value_5 = AT(uint8, value_1, value_2);
        if ((uint32)value_5 - 242 < 2) {
            value_4 = AT(uint8, value_1, value_2);
            goto LABEL_6;
        }
        if (value_5 != 102)
            break;
        value_3 = 1;
    LABEL_6:
        ++value_2;
    }
    pointer_2 = (uint8 *)(value_1 + value_2 + 1);
    if (value_5 == 196) {
        value_17 = *pointer_2 & 0x1F;
        if ((uint8)(value_17 - 1) < 3u) {
            value_18 = 0;
            value_3 &= 1u;
            pointer_2 = (uint8 *)(value_1 + value_2 + 4);
            value_5 = *(uint8 *)(value_1 + value_2 + 3);
            value_4 = hooks_data_16c628[*(uint8 *)(value_1 + value_2 + 2) & 3];
            value_6 = *pointer_2 >> 6;
            value_7 = (*pointer_2 >> 3) & 7;
            value_39 = *pointer_2;
            value_12 = *pointer_2 & 7;
            value_10 = value_2 + 4;
            switch (value_17) {
            case 0:
                LOW8(value_18) = value_3 == 0;
                value_19 = 2 * value_18 + 2;
                value_40 = 1;
                value_9 = value_10;
                goto LABEL_45;
            case 1:
                value_8 = *pointer_2 & 7;
                value_9 = value_10;
                goto LABEL_11;
            case 2:
                value_9 = value_10;
                goto LABEL_61;
            case 3:
                value_9 = value_10;
                goto LABEL_66;
            default:
                return 0;
            }
        }
        return 0;
    }
    if (value_5 != 197) {
        if ((value_5 & 0xF0) == 0x40) {
            value_20 = (value_5 & 8) != 0;
            pointer_2 = (uint8 *)(value_1 + value_2 + 2);
            value_5 = *(uint8 *)(value_1 + value_2 + 1);
        } else {
            value_20 = 0;
        }
        if (value_5 == 15) {
            value_5 = *pointer_2;
            if ((*pointer_2 | 2) != 0x3A) {
                ++pointer_2;
                goto LABEL_10;
            }
            value_6 = pointer_2[2] >> 6;
            value_39 = pointer_2[2];
            value_12 = value_39 & 7;
            value_9 = (uint32)pointer_2 + 2 - value_1;
            value_10 = value_9;
            value_24 = value_5 == 56;
            value_5 = pointer_2[1];
            pointer_2 += 2;
            if (value_24) {
            LABEL_61:
                result = 0;
                if ((uint32)value_5 - 46 >= 2 && value_5 != 142) {
                    value_21 = 0;
                    result = 0;
                    if ((value_5 & 0xFC) != 0x90) {
                        value_11 = value_5 != 0xF1 || value_4 == -14;
                        goto LABEL_82;
                    }
                }
                return result;
            }
        LABEL_66:
            value_11 = (value_5 & 0xFC) != 20 && (value_5 & 0xFB) != 25 && value_5 != 57;
        LABEL_81:
            value_21 = 1;
            goto LABEL_82;
        }
        value_6 = *pointer_2 >> 6;
        value_7 = (*pointer_2 >> 3) & 7;
        value_39 = *pointer_2;
        value_12 = *pointer_2 & 7;
        value_40 = !value_20;
        value_19 = 4;
        if ((value_3 & 1) != 0)
            value_19 = 2 * value_20 + 2;
        value_9 = (uint32)pointer_2 - value_1;
        value_10 = (uint32)pointer_2 - value_1;
    LABEL_45:
        value_11 = 1;
        if (value_5 <= 0x83u) {
            if (value_5 <= 0x6Au) {
                if ((uint32)value_5 - 56 < 2 || value_5 == 99)
                    goto LABEL_54;
                if (value_5 != 105)
                    goto LABEL_107;
            LABEL_110:
                value_21 = value_19;
                goto LABEL_82;
            }
            if (value_5 <= 0x80u) {
                if (value_5 == 107)
                    goto LABEL_81;
                if (value_5 != 128)
                    goto LABEL_107;
            LABEL_80:
                value_11 = value_7 == 7;
                goto LABEL_81;
            }
            if (value_5 == 129) {
                value_11 = value_7 == 7;
                goto LABEL_110;
            }
            if (value_5 == 131)
                goto LABEL_80;
        LABEL_107:
            value_11 = (value_5 & 0xC6) == 2;
            goto LABEL_54;
        }
        value_38 = value_19;
        value_25 = value_12;
        value_26 = (uint32)value_5 - 132;
        if ((uint32)value_26 <= 0x21) {
            value_27 = 195;
            if (_bittest64(&value_27, value_26)) {
                value_12 = value_25;
            LABEL_54:
                value_21 = 0;
                goto LABEL_82;
            }
            value_28 = 1;
            if (value_26 == 32) {
            LABEL_72:
                value_30 = pointer_1[8].m128i_i64[1];
                value_31 = pointer_1[3].m128i_i64[0] & 0x3FFF;
                value_32 = 1;
                if ((uint32)(value_31 + value_28) <= 0x4000) {
                    if ((value_30 & 0x400) != 0)
                        value_32 = (uint16)value_31 / (uint16)value_28 + 1;
                    else
                        value_32 = (uint16)(value_28 - value_31 + 0x3FFF) / (uint16)value_28;
                }
                if (value_4) {
                    value_36 = value_32;
                    if (pointer_1->m128i_i64[1] < (uint64)value_32)
                        value_36 = pointer_1->m128i_i64[1];
                } else {
                    value_36 = 1;
                }
                if ((value_30 & 0x400) != 0)
                    value_37 = -(value_28 * value_36);
                else
                    value_37 = value_28 * value_36;
                memset();
                pointer_1[3] = mm_add_epi64(mm_shuffle_epi32((Vec128)(uint64)value_37, 68), pointer_1[3]);
                if (value_4)
                    pointer_1->m128i_i64[1] -= value_36;
                else
                    pointer_1[8].m128i_i64[0] += value_10;
                return 1;
            }
            if (value_26 == 33) {
                value_29 = ~value_3;
                value_28 = 8;
                if (value_40)
                    value_28 = 2LL * (value_29 & 1) + 2;
                goto LABEL_72;
            }
        }
        if (value_5 == 246) {
            value_11 = value_7 < 2;
            value_21 = 1;
            value_12 = value_25;
            goto LABEL_82;
        }
        value_12 = value_25;
        value_21 = value_38;
        if (value_5 == 247) {
            value_11 = value_7 < 2;
            goto LABEL_82;
        }
        goto LABEL_107;
    }
    pointer_2 = (uint8 *)(value_1 + value_2 + 3);
    value_4 = hooks_data_16c628[*(uint8 *)(value_1 + value_2 + 1) & 3];
    value_5 = *(uint8 *)(value_1 + value_2 + 2);
LABEL_10:
    value_6 = *pointer_2 >> 6;
    value_7 = (*pointer_2 >> 3) & 7;
    value_39 = *pointer_2;
    value_8 = *pointer_2 & 7;
    value_9 = (uint32)pointer_2 - value_1;
    value_10 = (uint32)pointer_2 - value_1;
LABEL_11:
    value_11 = 1;
    if ((value_5 & 0xFC) == 0x2C || (value_5 & 0xFD) == 0x28 || (value_5 & 0xFD) != 17 && (uint8)(value_5 - 16) < 7u) {
        value_12 = value_8;
        goto LABEL_33;
    }
    value_12 = value_8;
    if ((uint8)(value_5 - 64) < 0x37u || (value_5 & 0xFE) == 0x7C)
        goto LABEL_33;
    if (value_5 == 126 && value_4 == -13)
        goto LABEL_36;
    if ((uint8)(value_5 + 81) >= 0xAu || (value_13 = 897, value_14 = _bittest(&value_13, (uint8)(value_5 + 81)), value_11 = 1, !value_14)) {
        if ((value_5 & 0xFC) != 0xBC) {
            value_15 = value_5 - 194;
            if (value_15 > 4 || (value_16 = 21, !_bittest(&value_16, value_15))) {
                if ((uint8)(value_5 + 48) > 0x2Eu || value_5 == 0xE7 || value_5 == 214)
                    value_11 = value_5 == 0xBA && value_7 == 4;
            }
        }
    }
LABEL_33:
    value_21 = 1;
    value_22 = value_5 - 186;
    if (value_22 > 0xA || (value_23 = 1281, !_bittest(&value_23, value_22))) {
        if (value_5 != 112)
        LABEL_36:
            value_21 = value_5 == 0xC6;
    }
LABEL_82:
    result = 0;
    if (!value_11 || value_6 == 3)
        return result;
    value_33 = 4;
    if (value_6 != 2) {
        if (value_39 > 0x3Fu)
            goto LABEL_91;
        value_33 = value_6;
        if (value_12 == 5)
            value_33 = 4;
        if (value_12 == 4) {
            if ((pointer_2[1] & 7) == 5)
                value_6 = 4;
        LABEL_91:
            value_33 = value_6;
        }
    }
    value_41 = value_21;
    value_34 = value_33 + (value_12 == 4) + value_21 + value_9 + 1;
    if (value_34 >= 16)
        return 0;
    while (atomic_exchange(hooks_int_3e9918, 1))
        mm_pause();
    for (i = 0;; i += 64LL) {
        value_35 = *(uint64 *)&hooks_data_3ea000[i];
        if (!value_35)
            break;
        if (value_35 == value_1 && value_34 == hooks_data_3ea000[i + 23] && !(uint32)strncasecmp())
            goto LABEL_104;
        value_14 = i < 0x1FC0;
        if (!value_14) {
            hooks_int_3e9918[0] = 0;
            return 0;
        }
    }
    memcpy_import();
    pointer_3 = &hooks_data_3ea000[i + value_10];
    pointer_3[24] = AT(uint8, value_1, value_10) & 0x38 | 5;
    AT(uint32, pointer_3, 25) = 8163 - i - (value_41 + value_10);
    memcpy_import();
    *(uint32 *)&pointer_3[value_41 + 29] = 9727;
    *(uint16 *)&pointer_3[value_41 + 33] = 0;
    *(uint64 *)&pointer_3[value_41 + 35] = value_1 + value_34;
    memcpy_import();
    hooks_data_3ea000[i + 23] = value_34;
    *(uint64 *)&hooks_data_3ea000[i] = value_1;
LABEL_104:
    hooks_int_3e9918[0] = 0;
    pointer_1[8].m128i_i64[0] = (int64)&hooks_data_3ea000[i + 24];
    return 1;
}

// Passes the saved original to the hooked tick runner.
int64 run_tick_with_original(int64 arg_1) {
    return run_hooked_script_tick(arg_1, hooks_long_1fa258);
}

// Calls the original function between two entry and exit counters.
int64 call_hooked_original_counted(void) {
    int64 result;

    _InterlockedIncrement64(&data_38);
    result = hooks_long_1fa258();
    _InterlockedIncrement64(&data_48);
    return result;
}

// Calls a saved original function and returns its result.
int64 call_hooked_original(void) {
    int64 value_1;

    value_1 = hooks_long_1fa260();
    drive_host_startup_state();
    return value_1;
}

extern _UNKNOWN inside_11239f;

// Calls the initializer only when not yet done. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
int64 init_hook_state_once(void) {
    int64 value_1, value_2, value_3, value_4, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    if (!byte_480080)
        continue_at(inside_11239f);
    init_hook_state(value_2, value_1, value_3, value_4);
    return result;
}

// Probably: one-time initialization whose body is not shown.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/hooks.s.
void PC_CALL init_hook_state(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    run_host_frame_once();
    JUMPOUT(0);
}
#endif

// Stub that forwards to the shared hook slot handler.
int64 enter_hook_slot_0(int64 arg_1) {
    return run_hook_slot(arg_1);
}

// Stub that forwards to the shared hook slot handler.
int64 enter_hook_slot_1(int64 arg_1) {
    return run_hook_slot(arg_1);
}

// Stub that forwards to the shared hook slot handler.
int64 enter_hook_slot_2(int64 arg_1) {
    return run_hook_slot(arg_1);
}

// Stub that forwards to the shared hook slot handler.
int64 enter_hook_slot_3(int64 arg_1) {
    return run_hook_slot(arg_1);
}

// Stub that forwards to the shared hook slot handler.
int64 enter_hook_slot_4(int64 arg_1) {
    return run_hook_slot(arg_1);
}

// Stub that forwards to the shared hook slot handler.
int64 enter_hook_slot_5(int64 arg_1) {
    return run_hook_slot(arg_1);
}

// Stub that forwards to the shared hook slot handler.
int64 enter_hook_slot_6(int64 arg_1) {
    return run_hook_slot(arg_1);
}

// Stub that forwards to the shared hook slot handler.
int64 enter_hook_slot_7(int64 arg_1) {
    return run_hook_slot(arg_1);
}

// Stub that forwards to the shared hook slot handler.
int64 enter_hook_slot_8(int64 arg_1) {
    return run_hook_slot(arg_1);
}

// Stub that forwards to the shared hook slot handler.
int64 enter_hook_slot_9(int64 arg_1) {
    return run_hook_slot(arg_1);
}

// Stub that forwards to the shared hook slot handler.
int64 enter_hook_slot_10(int64 arg_1) {
    return run_hook_slot(arg_1);
}

// Stub that forwards to the shared hook slot handler.
int64 enter_hook_slot_11(int64 arg_1) {
    return run_hook_slot(arg_1);
}

// Stub that forwards to the shared hook slot handler.
int64 enter_hook_slot_12(int64 arg_1) {
    return run_hook_slot(arg_1);
}

// Stub that forwards to the shared hook slot handler.
int64 enter_hook_slot_13(int64 arg_1) {
    return run_hook_slot(arg_1);
}

// Stub that forwards to the shared hook slot handler.
int64 enter_hook_slot_14(int64 arg_1) {
    return run_hook_slot(arg_1);
}

// Stub that forwards to the shared hook slot handler.
int64 enter_hook_slot_15(int64 arg_1) {
    return run_hook_slot(arg_1);
}

// Calls the slot's original function and then its listeners. Careful: this C does not know where the original
// gets r11d from; the ELF uses the exact code.
int64 run_hook_slot(int64 arg_1) {
    uint32 value_1, value_2;
    int64 value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = value_1;
    value_3 = (*(int64(**)(void))(long_1fa268 + 32 * value_1 + 24))();
    forward_to_thread_helper(value_2, arg_1);
    return value_3;
}

// Stores two game function addresses and a data pointer for hooks.
void set_sprite_hook_addresses(int128 *pointer_1, int64 arg_1) {
    hooks_block_484880 = *pointer_1;
    hooks_long_484890 = arg_1;
}

// Installs the two detours and reports whether both are in place.
bool install_sprite_hooks(void) {
    bool result;

    result = 0;
    if ((uint64)hooks_block_484880 && *((uint64 *)&hooks_block_484880 + 1))
        return (uint32)install_hook(hooks_block_484880, detour_sprite_first) == 2 &&
               (uint32)install_hook(*((int64 *)&hooks_block_484880 + 1), detour_sprite_adjust) == 2;
    return result;
}

// Counts the call and runs the original function.
int64 detour_sprite_first(int64 arg_1) {
    int value_1;
    int64 (*value_2)(int64, int64);

    value_1 = hooks_int_4848a0;
    memcpy_import();
    hooks_int_4848a0 = value_1 + 1;
    value_2 = (int64 (*)(int64, int64))get_hook_original(hooks_block_484880);
    return value_2(arg_1, arg_1);
}

// Runs the original and then, within a limit, adjusts the pending sprite values.
int64 detour_sprite_adjust(int64 arg_1) {
    int64 result, value_3, value_5, value_9, value_10, value_11, value_12;
    int value_2, value_4, value_6, value_7, value_13, value_14;
    int128 wide_1;
    int64 (*value_1)(int64);
    void (*value_8)(uint64 *, int64 *);
    uint64 buffer_1[484];

    value_1 = (int64 (*)(int64))get_hook_original(*((int64 *)&hooks_block_484880 + 1));
    result = value_1(arg_1);
    value_2 = hooks_int_48489c;
    if (hooks_int_48489c) {
        result = (uint32)atomic_fetch_add(&hooks_int_484898, 1u);
        if ((uint32)result <= 9) {
            result = (int64)hooks_long_484890;
            if (hooks_long_484890) {
                result = ((long (*)())hooks_long_484890)((uint32)hooks_int_48489c);
                if (result) {
                    value_3 = result;
                    value_4 = hooks_int_4848a0;
                    get_thread_block_pointer();
                    result = memcpy_import();
                    if (buffer_1[0]) {
                        if (value_4) {
                            wide_1 = 0;
                            value_10 = 0;
                            value_11 = value_3;
                            value_12 = value_3;
                            value_13 = value_2;
                            value_14 = 0;
                            memcpy_import();
                            buffer_1[468] = &wide_1;
                            buffer_1[469] = 0x200000000LL;
                            memcpy_import();
                            value_5 = value_9;
                            memcpy_import();
                            value_6 = value_9;
                            if (value_9) {
                                memcpy_import();
                                value_7 = value_9;
                            } else {
                                value_7 = 0;
                            }
                            LOW32(value_9) = 18;
                            memcpy_import();
                            value_8 = (void (*)(uint64 *, int64 *))get_hook_original(hooks_block_484880);
                            value_8(buffer_1, &value_9);
                            LOW32(value_9) = value_6;
                            result = memcpy_import();
                            if (value_5) {
                                LOW32(value_9) = value_7;
                                return memcpy_import();
                            }
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Sets the target id and clears the adjusted count.
void set_sprite_adjust_target(int arg_1) {
    hooks_int_484898 = 0;
    hooks_int_48489c = arg_1;
}

// Clears the sprite hook globals.
void reset_sprite_hooks(void) {
    hooks_block_484880 = 0;
    hooks_long_484890 = 0;
    hooks_int_48489c = 0;
    hooks_int_484898 = 0;
    hooks_int_4848a0 = 0;
}

// Stores the functions for hooking and resolving natives.
void set_hook_installer_functions(int64 arg_1, int64 arg_2) {
    hooks_long_488c60 = arg_1;
    hooks_long_488c68 = arg_2;
}

// Returns the address of the hook record table.
void *get_hook_table(void) {
    return &hooks_data_488c70;
}

// Registers a callback run after a hooked function.
int64 add_after_hook_listener(int64 arg_1, int64 arg_2) {
    int or_add_hook_record;
    int64 or_add_hook_record_2, value_1, value_2, value_3, result;
    int64 *pointer_1;
    int64 *pointer_2;

    if (!arg_2)
        return 0;
    or_add_hook_record = find_or_add_hook_record(arg_1);
    if (or_add_hook_record < 0)
        return 0;
    or_add_hook_record_2 = (uint32)or_add_hook_record;
    pointer_1 = (int64 *)&hooks_block_488e70 + 7 * (uint32)or_add_hook_record + 3;
    if (!*pointer_1 || *pointer_1 == arg_2) {
        pointer_2 = pointer_1;
    } else {
        pointer_2 = pointer_1 + 1;
        value_1 = pointer_1[1];
        if (value_1) {
            if (value_1 != arg_2) {
                pointer_2 = pointer_1 + 2;
                value_2 = pointer_1[2];
                if (value_2) {
                    if (value_2 != arg_2) {
                        value_3 = pointer_1[3];
                        pointer_2 = pointer_1 + 3;
                        if (value_3) {
                            if (value_3 != arg_2)
                                return 0;
                        }
                    }
                }
            }
        }
    }
    *pointer_2 = arg_2;
    result = (uint32)atomic_compare_exchange((volatile int32 *)&hooks_data_488c70 + 8 * or_add_hook_record_2, 1, 0);
    LOW8(result) = (uint32)result == 0 || (uint32)result != 3;
    return result;
}

// Finds the record of a target address or claims a free one.
int64 find_or_add_hook_record(int64 arg_1) {
    int64 result, value_12, value_13, value_15, value_16, value_17, value_18;
    int value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10;
    uint32 value_11, value_14;

    result = 15;
    if ((uint64)hooks_block_4891b8 != arg_1) {
        result = 14;
        if ((uint64)hooks_block_489180 != arg_1) {
            result = 13;
            if ((uint64)hooks_block_489148 != arg_1) {
                result = 12;
                if ((uint64)hooks_block_489110 != arg_1) {
                    result = 11;
                    if ((uint64)hooks_block_4890d8 != arg_1) {
                        result = 10;
                        if ((uint64)hooks_block_4890a0 != arg_1) {
                            result = 9;
                            if ((uint64)hooks_block_489068 != arg_1) {
                                result = 8;
                                if ((uint64)hooks_block_489030 != arg_1) {
                                    result = 7;
                                    if ((uint64)hooks_block_488ff8 != arg_1) {
                                        result = 6;
                                        if ((uint64)hooks_block_488fc0 != arg_1) {
                                            result = 5;
                                            if ((uint64)hooks_block_488f88 != arg_1) {
                                                result = 4;
                                                if ((uint64)hooks_block_488f50 != arg_1) {
                                                    result = 3;
                                                    if ((uint64)hooks_block_488f18 != arg_1) {
                                                        result = 2;
                                                        if ((uint64)hooks_block_488ee0 != arg_1) {
                                                            result = 1;
                                                            if ((uint64)hooks_block_488ea8 != arg_1) {
                                                                result = 0;
                                                                if ((uint64)hooks_block_488e70 != arg_1) {
                                                                    value_1 = 14;
                                                                    if ((uint64)hooks_block_489180)
                                                                        value_1 = (uint64)hooks_block_4891b8 != 0 ? -1 : 0xF;
                                                                    value_2 = 13;
                                                                    if ((uint64)hooks_block_489148)
                                                                        value_2 = value_1;
                                                                    value_3 = 12;
                                                                    if ((uint64)hooks_block_489110)
                                                                        value_3 = value_2;
                                                                    value_4 = 11;
                                                                    if ((uint64)hooks_block_4890d8)
                                                                        value_4 = value_3;
                                                                    value_5 = 10;
                                                                    if ((uint64)hooks_block_4890a0)
                                                                        value_5 = value_4;
                                                                    value_6 = 9;
                                                                    if ((uint64)hooks_block_489068)
                                                                        value_6 = value_5;
                                                                    value_7 = 8;
                                                                    if ((uint64)hooks_block_489030)
                                                                        value_7 = value_6;
                                                                    value_8 = 7;
                                                                    if ((uint64)hooks_block_488ff8)
                                                                        value_8 = value_7;
                                                                    value_9 = 6;
                                                                    if ((uint64)hooks_block_488fc0)
                                                                        value_9 = value_8;
                                                                    value_10 = 5;
                                                                    if ((uint64)hooks_block_488f88)
                                                                        value_10 = value_9;
                                                                    value_11 = 4;
                                                                    if ((uint64)hooks_block_488f50)
                                                                        value_11 = value_10;
                                                                    value_12 = 3;
                                                                    if ((uint64)hooks_block_488f18)
                                                                        value_12 = value_11;
                                                                    value_13 = 2;
                                                                    if ((uint64)hooks_block_488ee0)
                                                                        value_13 = (uint32)value_12;
                                                                    value_14 = 1;
                                                                    if ((uint64)hooks_block_488ea8)
                                                                        value_14 = value_13;
                                                                    if (!(uint64)hooks_block_488e70)
                                                                        value_14 = 0;
                                                                    if (arg_1 && hooks_long_488c68 &&
                                                                        (value_15 = ((long (*)())hooks_long_488c68)(
                                                                             arg_1, hooks_block_489148, value_13, value_12),
                                                                         (value_14 & 0x80000000) == 0) &&
                                                                        (value_16 = value_15) != 0) {
                                                                        value_17 = hooks_long_488c60;
                                                                        result = 0xFFFFFFFFLL;
                                                                        if (hooks_long_488c60) {
                                                                            *((uint64 *)&hooks_block_488e70 + 7 * value_14) = arg_1;
                                                                            value_18 = 32LL * value_14;
                                                                            *(uint64 *)((char *)&hooks_data_488c70 + value_18 + 8) =
                                                                                value_16;
                                                                            *(uint32 *)((char *)&hooks_data_488c70 + value_18 + 4) = 1;
                                                                            *(uint64 *)((char *)&hooks_data_488c70 + value_18 + 16) =
                                                                                *(uint64 *)(value_17 + 8LL * value_14);
                                                                            return value_14;
                                                                        }
                                                                    } else {
                                                                        return 0xFFFFFFFFLL;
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
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Registers a callback for a hooked function.
int64 add_hook_listener(int64 arg_1, int64 arg_2) {
    int or_add_hook_record;
    int64 or_add_hook_record_2, value_1, result;
    int64 *pointer_1;

    if (!arg_2)
        return 0;
    or_add_hook_record = find_or_add_hook_record(arg_1);
    if (or_add_hook_record < 0)
        return 0;
    or_add_hook_record_2 = (uint32)or_add_hook_record;
    pointer_1 = (int64 *)&hooks_block_488e70 + 7 * (uint32)or_add_hook_record + 1;
    if (*pointer_1) {
        if (*pointer_1 != arg_2) {
            value_1 = pointer_1[1];
            ++pointer_1;
            if (value_1) {
                if (value_1 != arg_2)
                    return 0;
            }
        }
    }
    *pointer_1 = arg_2;
    result = (uint32)atomic_compare_exchange((volatile int32 *)&hooks_data_488c70 + 8 * or_add_hook_record_2, 1, 0);
    LOW8(result) = (uint32)result == 0 || (uint32)result != 3;
    return result;
}

// Installs a detour on an address and returns the hook state.
int64 install_hook(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15;
    int64 value_16;

    if (arg_1) {
        value_1 = 15;
        if (hooks_long_488e58 == arg_1)
            return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
        value_1 = 14;
        if (hooks_long_488e38 == arg_1)
            return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
        value_1 = 13;
        if (hooks_long_488e18 == arg_1)
            return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
        value_1 = 12;
        if (hooks_long_488df8 == arg_1)
            return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
        value_1 = 11;
        if (hooks_long_488dd8 == arg_1)
            return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
        value_1 = 10;
        if (hooks_long_488db8 == arg_1)
            return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
        value_1 = 9;
        if (hooks_long_488d98 == arg_1)
            return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
        value_1 = 8;
        if (hooks_long_488d78 == arg_1)
            return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
        value_1 = 7;
        if (hooks_long_488d58 == arg_1)
            return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
        value_1 = 6;
        if (hooks_long_488d38 == arg_1)
            return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
        value_1 = 5;
        if (hooks_long_488d18 == arg_1)
            return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
        value_1 = 4;
        if (hooks_long_488cf8 == arg_1)
            return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
        value_1 = 3;
        if (hooks_long_488cd8 == arg_1)
            return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
        value_1 = 2;
        if (hooks_long_488cb8 == arg_1)
            return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
        value_1 = 1;
        if (hooks_long_488c98 == arg_1)
            return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
        value_1 = 0;
        if (hooks_long_488c78 == arg_1) {
            return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
        } else {
            value_2 = 14;
            if ((uint64)hooks_block_489180)
                value_2 = (uint64)hooks_block_4891b8 != 0 ? -1 : 0xF;
            value_3 = 13;
            if ((uint64)hooks_block_489148)
                value_3 = value_2;
            value_4 = 12;
            if ((uint64)hooks_block_489110)
                value_4 = value_3;
            value_5 = 11;
            if ((uint64)hooks_block_4890d8)
                value_5 = value_4;
            value_6 = 10;
            if ((uint64)hooks_block_4890a0)
                value_6 = value_5;
            value_7 = 9;
            if ((uint64)hooks_block_489068)
                value_7 = value_6;
            value_8 = 8;
            if ((uint64)hooks_block_489030)
                value_8 = value_7;
            value_9 = 7;
            if ((uint64)hooks_block_488ff8)
                value_9 = value_8;
            value_10 = 6;
            if ((uint64)hooks_block_488fc0)
                value_10 = value_9;
            value_11 = 5;
            if ((uint64)hooks_block_488f88)
                value_11 = value_10;
            value_12 = 4;
            if ((uint64)hooks_block_488f50)
                value_12 = value_11;
            value_13 = 3;
            if ((uint64)hooks_block_488f18)
                value_13 = value_12;
            value_14 = 2;
            if ((uint64)hooks_block_488ee0)
                value_14 = value_13;
            value_15 = 1;
            if ((uint64)hooks_block_488ea8)
                value_15 = value_14;
            if (!(uint64)hooks_block_488e70)
                value_15 = 0;
            if (arg_2 && value_15 >= 0) {
                *((uint64 *)&hooks_block_488e70 + 7 * (uint32)value_15) = arg_1;
                value_16 = 32LL * (uint32)value_15;
                *(uint64 *)((char *)&hooks_data_488c70 + value_16 + 8) = arg_1;
                *(uint64 *)((char *)&hooks_data_488c70 + value_16 + 16) = arg_2;
                *(uint32 *)((char *)&hooks_data_488c70 + value_16 + 4) = 0;
                value_1 = 1;
                atomic_compare_exchange((volatile int32 *)((char *)&hooks_data_488c70 + value_16), 1, 0);
            }
        }
    } else {
        return 0;
    }
    return value_1;
}

// Resolves a script function by hash and installs a detour on it.
int64 install_native_hook(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int64 value_2, value_17;
    int value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15, value_16;

    value_1 = 0;
    if (arg_1) {
        if (hooks_long_488c68) {
            value_2 = ((long (*)())hooks_long_488c68)();
            if (value_2) {
                value_1 = 15;
                if (hooks_long_488e58 == value_2)
                    return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
                value_1 = 14;
                if (hooks_long_488e38 == value_2)
                    return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
                value_1 = 13;
                if (hooks_long_488e18 == value_2)
                    return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
                value_1 = 12;
                if (hooks_long_488df8 == value_2)
                    return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
                value_1 = 11;
                if (hooks_long_488dd8 == value_2)
                    return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
                value_1 = 10;
                if (hooks_long_488db8 == value_2)
                    return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
                value_1 = 9;
                if (hooks_long_488d98 == value_2)
                    return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
                value_1 = 8;
                if (hooks_long_488d78 == value_2)
                    return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
                value_1 = 7;
                if (hooks_long_488d58 == value_2)
                    return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
                value_1 = 6;
                if (hooks_long_488d38 == value_2)
                    return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
                value_1 = 5;
                if (hooks_long_488d18 == value_2)
                    return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
                value_1 = 4;
                if (hooks_long_488cf8 == value_2)
                    return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
                value_1 = 3;
                if (hooks_long_488cd8 == value_2)
                    return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
                value_1 = 2;
                if (hooks_long_488cb8 == value_2)
                    return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
                value_1 = 1;
                if (hooks_long_488c98 == value_2)
                    return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
                value_1 = 0;
                if (hooks_long_488c78 == value_2) {
                    return *((uint32 *)&hooks_data_488c70 + 8 * value_1);
                } else {
                    value_3 = 14;
                    if ((uint64)hooks_block_489180)
                        value_3 = (uint64)hooks_block_4891b8 != 0 ? -1 : 0xF;
                    value_4 = 13;
                    if ((uint64)hooks_block_489148)
                        value_4 = value_3;
                    value_5 = 12;
                    if ((uint64)hooks_block_489110)
                        value_5 = value_4;
                    value_6 = 11;
                    if ((uint64)hooks_block_4890d8)
                        value_6 = value_5;
                    value_7 = 10;
                    if ((uint64)hooks_block_4890a0)
                        value_7 = value_6;
                    value_8 = 9;
                    if ((uint64)hooks_block_489068)
                        value_8 = value_7;
                    value_9 = 8;
                    if ((uint64)hooks_block_489030)
                        value_9 = value_8;
                    value_10 = 7;
                    if ((uint64)hooks_block_488ff8)
                        value_10 = value_9;
                    value_11 = 6;
                    if ((uint64)hooks_block_488fc0)
                        value_11 = value_10;
                    value_12 = 5;
                    if ((uint64)hooks_block_488f88)
                        value_12 = value_11;
                    value_13 = 4;
                    if ((uint64)hooks_block_488f50)
                        value_13 = value_12;
                    value_14 = 3;
                    if ((uint64)hooks_block_488f18)
                        value_14 = value_13;
                    value_15 = 2;
                    if ((uint64)hooks_block_488ee0)
                        value_15 = value_14;
                    value_16 = 1;
                    if ((uint64)hooks_block_488ea8)
                        value_16 = value_15;
                    if (!(uint64)hooks_block_488e70)
                        value_16 = 0;
                    if (arg_2 && value_16 >= 0) {
                        *((uint64 *)&hooks_block_488e70 + 7 * (uint32)value_16) = value_2;
                        value_17 = 32LL * (uint32)value_16;
                        *(uint64 *)((char *)&hooks_data_488c70 + value_17 + 8) = value_2;
                        *(uint64 *)((char *)&hooks_data_488c70 + value_17 + 16) = arg_2;
                        *(uint32 *)((char *)&hooks_data_488c70 + value_17 + 4) = 1;
                        value_1 = 1;
                        atomic_compare_exchange((volatile int32 *)((char *)&hooks_data_488c70 + value_17), 1, 0);
                    }
                }
            }
        }
    }
    return value_1;
}

// Returns the code address of a script function hash.
int64 resolve_native_address(int64 arg_1) {
    if (arg_1 && hooks_long_488c68)
        return ((long (*)())hooks_long_488c68)();
    else
        return 0;
}

// Returns the saved original of a hooked address.
int64 get_hook_original(int64 arg_1) {
    uint64 *pointer_1;

    if (hooks_long_488c78 == arg_1) {
        pointer_1 = &hooks_data_488c70;
        return pointer_1[3];
    }
    if (hooks_long_488c98 == arg_1) {
        pointer_1 = &hooks_data_488c90;
        return pointer_1[3];
    }
    if (hooks_long_488cb8 == arg_1) {
        pointer_1 = &hooks_data_488cb0;
        return pointer_1[3];
    }
    if (hooks_long_488cd8 == arg_1) {
        pointer_1 = &hooks_data_488cd0;
        return pointer_1[3];
    }
    if (hooks_long_488cf8 == arg_1) {
        pointer_1 = &hooks_data_488cf0;
        return pointer_1[3];
    }
    if (hooks_long_488d18 == arg_1) {
        pointer_1 = &hooks_data_488d10;
        return pointer_1[3];
    }
    if (hooks_long_488d38 == arg_1) {
        pointer_1 = &hooks_data_488d30;
        return pointer_1[3];
    }
    if (hooks_long_488d58 == arg_1) {
        pointer_1 = &hooks_data_488d50;
        return pointer_1[3];
    }
    if (hooks_long_488d78 == arg_1) {
        pointer_1 = &hooks_data_488d70;
        return pointer_1[3];
    }
    if (hooks_long_488d98 == arg_1) {
        pointer_1 = &hooks_data_488d90;
        return pointer_1[3];
    }
    if (hooks_long_488db8 == arg_1) {
        pointer_1 = &hooks_data_488db0;
        return pointer_1[3];
    }
    if (hooks_long_488dd8 == arg_1) {
        pointer_1 = &hooks_data_488dd0;
        return pointer_1[3];
    }
    if (hooks_long_488df8 == arg_1) {
        pointer_1 = &hooks_data_488df0;
        return pointer_1[3];
    }
    if (hooks_long_488e18 == arg_1) {
        pointer_1 = &hooks_data_488e10;
        return pointer_1[3];
    }
    if (hooks_long_488e38 == arg_1) {
        pointer_1 = &hooks_data_488e30;
        return pointer_1[3];
    }
    if (hooks_long_488e58 == arg_1) {
        pointer_1 = &hooks_data_488e50;
        return pointer_1[3];
    }
    return 0;
}

// Calls the registered callbacks of a hook slot with the call's data.
char run_hook_listeners(uint32 arg_1, uint64 *pointer_1) {
    int64 value_2;
    int64 (*value_1)(uint64, uint64, uint64, uint64);
    uint64 *pointer_2;
    void (*value_3)(uint64 *, uint64);
    void (*value_4)(uint64 *, uint64);
    uint64 *pointer_3;
    void (*value_5)(uint64, uint64, uint64, uint64);
    void (*value_6)(uint64, uint64, uint64, uint64);
    void (*value_7)(uint64, uint64, uint64, uint64);

    if (arg_1 <= 0xF) {
        if (pointer_1) {
            LOW8(value_1) = is_current_native_context(pointer_1);
            if (!(uint8)value_1) {
                value_2 = 56LL * arg_1;
                pointer_2 = (uint64 *)((char *)&hooks_data_488c70 + 32 * arg_1 + 24);
                value_3 = *(void (**)(uint64 *, uint64))((char *)&hooks_block_488e70 + value_2 + 8);
                if (value_3)
                    value_3(pointer_1, *pointer_2);
                value_4 = *(void (**)(uint64 *, uint64))((char *)&hooks_block_488e70 + value_2 + 16);
                if (value_4)
                    value_4(pointer_1, *pointer_2);
                pointer_3 = (uint64 *)((char *)&hooks_block_488e70 + value_2);
                value_5 = *(void (**)(uint64, uint64, uint64, uint64))((char *)&hooks_block_488e70 + value_2 + 24);
                if (value_5)
                    value_5(*pointer_3, *pointer_1, *((uint32 *)pointer_1 + 4), pointer_1[1]);
                value_6 = *(void (**)(uint64, uint64, uint64, uint64))((char *)&hooks_block_488e70 + value_2 + 32);
                if (value_6)
                    value_6(*pointer_3, *pointer_1, *((uint32 *)pointer_1 + 4), pointer_1[1]);
                value_7 = *(void (**)(uint64, uint64, uint64, uint64))((char *)&hooks_block_488e70 + value_2 + 40);
                if (value_7)
                    value_7(*pointer_3, *pointer_1, *((uint32 *)pointer_1 + 4), pointer_1[1]);
                value_1 = *(int64(**)(uint64, uint64, uint64, uint64))((char *)&hooks_block_488e70 + value_2 + 48);
                if (value_1)
                    LOW8(value_1) = value_1(*pointer_3, *pointer_1, *((uint32 *)pointer_1 + 4), pointer_1[1]);
            }
        }
    }
    return (char)value_1;
}

// Clears all hook records and listeners.
void reset_hook_table(void) {
    hooks_block_488c80 = 0;
    hooks_data_488c70 = 0;
    hooks_block_488e70 = 0;
    hooks_block_488e80 = 0;
    hooks_block_488e90 = 0;
    hooks_long_488ea0 = 0;
    hooks_data_488c90 = 0;
    hooks_block_488ca0 = 0;
    hooks_block_488ea8 = 0;
    hooks_block_488eb8 = 0;
    hooks_block_488ec8 = 0;
    hooks_long_488ed8 = 0;
    hooks_data_488cb0 = 0;
    hooks_block_488cc0 = 0;
    hooks_block_488f00 = 0;
    hooks_block_488ef0 = 0;
    hooks_block_488ee0 = 0;
    hooks_long_488f10 = 0;
    hooks_block_488ce0 = 0;
    hooks_data_488cd0 = 0;
    hooks_block_488f38 = 0;
    hooks_block_488f28 = 0;
    hooks_block_488f18 = 0;
    hooks_long_488f48 = 0;
    hooks_block_488d00 = 0;
    hooks_data_488cf0 = 0;
    hooks_block_488f70 = 0;
    hooks_block_488f60 = 0;
    hooks_block_488f50 = 0;
    hooks_long_488f80 = 0;
    hooks_block_488d20 = 0;
    hooks_data_488d10 = 0;
    hooks_block_488fa8 = 0;
    hooks_block_488f98 = 0;
    hooks_block_488f88 = 0;
    hooks_long_488fb8 = 0;
    hooks_block_488d40 = 0;
    hooks_data_488d30 = 0;
    hooks_block_488fe0 = 0;
    hooks_block_488fd0 = 0;
    hooks_block_488fc0 = 0;
    hooks_long_488ff0 = 0;
    hooks_block_488d60 = 0;
    hooks_data_488d50 = 0;
    hooks_block_489018 = 0;
    hooks_block_489008 = 0;
    hooks_block_488ff8 = 0;
    hooks_long_489028 = 0;
    hooks_block_488d80 = 0;
    hooks_data_488d70 = 0;
    hooks_block_489050 = 0;
    hooks_block_489040 = 0;
    hooks_block_489030 = 0;
    hooks_long_489060 = 0;
    hooks_block_488da0 = 0;
    hooks_data_488d90 = 0;
    hooks_block_489088 = 0;
    hooks_block_489078 = 0;
    hooks_block_489068 = 0;
    hooks_long_489098 = 0;
    hooks_block_488dc0 = 0;
    hooks_data_488db0 = 0;
    hooks_block_4890c0 = 0;
    hooks_block_4890b0 = 0;
    hooks_block_4890a0 = 0;
    hooks_long_4890d0 = 0;
    hooks_block_488de0 = 0;
    hooks_data_488dd0 = 0;
    hooks_block_4890f8 = 0;
    hooks_block_4890e8 = 0;
    hooks_block_4890d8 = 0;
    hooks_long_489108 = 0;
    hooks_block_488e00 = 0;
    hooks_data_488df0 = 0;
    hooks_block_489130 = 0;
    hooks_block_489120 = 0;
    hooks_block_489110 = 0;
    hooks_long_489140 = 0;
    hooks_block_488e20 = 0;
    hooks_data_488e10 = 0;
    hooks_block_489168 = 0;
    hooks_block_489158 = 0;
    hooks_block_489148 = 0;
    hooks_long_489178 = 0;
    hooks_block_488e40 = 0;
    hooks_data_488e30 = 0;
    hooks_block_4891a0 = 0;
    hooks_block_489190 = 0;
    hooks_block_489180 = 0;
    hooks_long_4891b0 = 0;
    hooks_block_488e60 = 0;
    hooks_data_488e50 = 0;
    hooks_block_4891d8 = 0;
    hooks_block_4891c8 = 0;
    hooks_block_4891b8 = 0;
    hooks_long_4891e8 = 0;
    hooks_long_488c60 = 0;
    hooks_long_488c68 = 0;
}

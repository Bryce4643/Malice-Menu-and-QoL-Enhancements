// ============================================================================
//  Windows Threads
//  Windows threads, events, locks and waiting.
//
//  In this file:
//    Windows Threads                              185
// ============================================================================

#include "functions.h"

// ============================================================================
//  Windows Threads
// ============================================================================

// Stores the system function used to set the thread register.
void set_thread_register_function(int64 arg_1) {
    long_35d3c0 = arg_1;
}

// Returns the first mod thread block, creating it if needed.
int64 get_main_thread_block(void) {
    int64 result;

    result = long_35d3d0;
    if (!long_35d3d0)
        return return_main_thread_block();
    return result;
}

// Returns the stored first thread block.
int64 return_main_thread_block(void) {
    create_thread_block();
    return long_35d3d0;
}

// Allocates a Windows thread block with its thread-local data.
int64 create_thread_block(void) {
    int64 value_1, value_2;
    uint64 malloc_2;
    Vec128 si128, vector_1, vector_2, vector_3, vector_4;
    int value_3;
    int64 *i;

    value_1 = 4096;
    for (i = &long_35d3d0;; ++i) {
        malloc_2 = *i;
        if (!*i)
            break;
        if (!AT(uint8, malloc_2, 7836))
            goto LABEL_7;
        value_1 += 4;
        if (value_1 == 4224)
            return 0;
    }
    malloc_2 = malloc(7888);
    *i = malloc_2;
    if (!malloc_2)
        return 0;
LABEL_7:
    memset();
    AT(uint8, malloc_2, 7836) = 1;
    AT(uint32, malloc_2, 7816) = value_1;
    AT(uint64, malloc_2, 48) = malloc_2;
    AT(uint64, malloc_2, 72) = value_1;
    AT(uint64, malloc_2, 8) = -1;
    AT(uint64, malloc_2, 88) = malloc_2 + 6656;
    if (!windows_threads_long_35e048) {
        windows_threads_long_35db90 = 0x44000000440LL;
        windows_threads_int_35db98 = 1;
        windows_threads_block_35dc00 = windows_threads_block_1ea778;
        windows_threads_block_35dbf0 = windows_threads_block_1ea778;
        windows_threads_long_35dfd0[0] = 0x100000058LL;
        si128 = mm_load_si128((const Vec128 *)&block_16b670);
        value_2 = 2;
        vector_1 = mm_load_si128((const Vec128 *)&windows_threads_block_16b4e0);
        vector_2 = mm_shuffle_epi32((Vec128)(uint64)windows_threads_long_35dfd0, 68);
        vector_3 = mm_load_si128((const Vec128 *)&block_16c0b0);
        vector_4 = mm_load_si128((const Vec128 *)&block_16b5c0);
        do {
            *(Vec128 *)&windows_threads_long_35dfd0[value_2] =
                mm_add_epi64(mm_add_epi64(mm_and_si128(mm_slli_epi64(si128, 3u), vector_1), vector_2), vector_3);
            si128 = mm_add_epi64(si128, vector_4);
            value_2 += 2;
        } while (value_2 != 8);
        windows_threads_long_35e038 = get_game_image_base();
        windows_threads_long_35e040 = (int64)windows_threads_long_35dfd0;
        windows_threads_long_35e048 = (int64)&windows_threads_long_35db90;
        windows_threads_int_35e140 = 10;
        windows_threads_short_35e148 = 22631;
        windows_threads_int_35e14c = 2;
        malloc_2 = *i;
    }
    AT(uint64, malloc_2, 96) = &windows_threads_data_35e028;
    if (int_35d4d8 > 0) {
        malloc_2 = 0;
        value_3 = 0;
        while (copy_thread_storage_for_block(*i, value_3)) {
            if (++value_3 >= int_35d4d8)
                return *i;
        }
    }
    return malloc_2;
}

// Returns the current thread block, else the first one.
int64 get_current_thread_block(void) {
    int64 result;

    result = long_35d4d0;
    if (!long_35d4d0) {
        result = long_35d3d0;
        if (!long_35d3d0)
            return return_first_thread_block();
    }
    return result;
}

// Returns the first thread block.
int64 return_first_thread_block(void) {
    create_thread_block();
    return long_35d3d0;
}

// Zeroes one thread-local slot in every thread block.
int64 clear_thread_local_slot(uint32 arg_1) {
    int64 result, i, value_1;

    result = arg_1;
    for (i = 0; i != 32; ++i) {
        value_1 = ((int64 *)&long_35d3d0)[i];
        if (value_1 && arg_1 <= 0x7F) {
            if (AT(uint8, value_1, 7836))
                *(uint64 *)(value_1 + 8LL * arg_1 + 6792) = 0;
        }
    }
    return result;
}

// Returns on a null block, else makes it current. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 switch_thread_block_start(int64 main_thread_block) {
    int64 value_1, value_2, value_3, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (!main_thread_block)
        continue_at(inside_69430);
    LOW8(result) = switch_current_thread_block(main_thread_block, value_3, value_1, value_2);
    return result;
}

// Sets the processor's thread register to the given block.
char switch_current_thread_block(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 frame_count, value_1, value_2, thread_block_pointer;
    int128 wide_1;
    uint64 buffer_1[4];

    frame_count = get_frame_count() + (uint32)int_203d58;
    *(uint64 *)&wide_1 = arg_1;
    buffer_1[0] = 0;
    if (long_35e7f8 != arg_1 || (value_1 = windows_threads_long_35e800, value_1 != get_thread_block_pointer()) ||
        windows_threads_long_35e808 != frame_count) {
        long_35e7f8 = 0;
        if (!long_35d3c0 || (uint32)((long (*)())long_35d3c0)(131, &wide_1) ||
            !windows_threads_byte_35e810 && ((uint32)((long (*)())long_35d3c0)(130, buffer_1) || buffer_1[0] != (uint64)wide_1))
            return 0;
        give_thread_signal_stack();
        value_2 = wide_1;
        thread_block_pointer = get_thread_block_pointer();
        long_35e7f8 = value_2;
        windows_threads_long_35e800 = thread_block_pointer;
        windows_threads_long_35e808 = frame_count;
        windows_threads_byte_35e810 = 1;
    }
    long_35d4d0 = arg_1;
    wide_1 = 0;
    snprintf_import();
    long_35d388 = 1000000 * wide_1 + DWORD2(wide_1);
    return 1;
}

// Converts the name and calls OpenEventW.
int64 open_event_ansi(uint32 arg_1, uint32 arg_2, int64 arg_3) {
    int64 value_2;
    int64 (*value_1)(uint8 *, int64, uint64, uint64, uint8 *);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    if (windows_threads_byte_3bf6f8 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint64, uint64, uint8 *))windows_threads_long_3bf6f0;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint64, uint64, uint8 *))find_builtin_windows_function(aOpeneventw);
        windows_threads_long_3bf6f0 = (int64)value_1;
        windows_threads_byte_3bf6f8 = 1;
    }
    convert_ansi_argument(buffer_1, arg_3);
    value_2 = value_1(buffer_1, arg_3, arg_2, arg_1, pointer_1);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_2;
}

// Converts the name and calls CreateWaitableTimerExW.
int64 create_waitable_timer_ansi(int64 arg_1, int64 arg_2, uint32 arg_3, uint32 arg_4) {
    int64 value_2;
    uint32 value_3;
    int64 (*value_1)(uint8 *, int64, uint8 *, int64, uint64, uint64);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    value_3 = arg_4;
    if (windows_threads_byte_3bf708 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, int64, uint64, uint64))windows_threads_long_3bf700;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, int64, uint64, uint64))find_builtin_windows_function(aCreatewaitable);
        windows_threads_long_3bf700 = (int64)value_1;
        windows_threads_byte_3bf708 = 1;
    }
    convert_ansi_argument(buffer_1, arg_2);
    value_2 = value_1(buffer_1, arg_2, pointer_1, arg_1, arg_3, value_3);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_2;
}

// Starts a thread in a process.
int64 PC_CALL CreateRemoteThread(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())CreateRemoteThreadEx)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Checks the thread and mask and returns a previous mask.
int64 SetThreadAffinityMask(int64 arg_1, char arg_2) {
    int64 result;
    int value_1;

    if (!get_thread_from_handle(arg_1)) {
        value_1 = 6;
        goto LABEL_5;
    }
    result = 1;
    value_1 = 87;
    if ((arg_2 & 1) == 0) {
    LABEL_5:
        *(uint32 *)(get_current_thread_block() + 7820) = value_1;
        return 0;
    }
    return result;
}

// Probably: returns the constant 32.
int64 return_thirty_two(void) {
    return 32;
}

// Checks the thread and reports boost as not disabled.
int64 GetThreadPriorityBoost(int64 arg_1, uint32 *pointer_1) {
    int64 thread;

    thread = get_thread_from_handle(arg_1);
    if (pointer_1 && thread) {
        *pointer_1 = 0;
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
}

// Probably: succeeds when the thread handle is valid.
int64 SetThreadPriorityBoost(int64 arg_1) {
    int64 thread;
    int64 value_1;
    int value_2;

    thread = get_thread_from_handle(arg_1);
    value_1 = thread != 0;
    value_2 = 6;
    if (thread)
        value_2 = 0;
    *(uint32 *)(get_current_thread_block() + 7820) = value_2;
    return value_1;
}

// Returns processor 0 for a valid thread.
int64 SetThreadIdealProcessor(int64 arg_1) {
    int64 thread, result;

    thread = get_thread_from_handle(arg_1);
    result = 0;
    if (!thread) {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0xFFFFFFFFLL;
    }
    return result;
}

// Clears the previous processor and checks the thread.
int64 SetThreadIdealProcessorEx(int64 arg_1, int64 arg_2, uint32 *pointer_1) {
    if (pointer_1)
        *pointer_1 = 0;
    return check_thread_handle_result(arg_1);
}

// Sets success or invalid handle for a thread handle.
int64 check_thread_handle_result(int64 arg_1) {
    int64 thread;
    int64 value_1;
    int value_2;

    thread = get_thread_from_handle(arg_1);
    value_1 = thread != 0;
    value_2 = 6;
    if (thread)
        value_2 = 0;
    *(uint32 *)(get_current_thread_block() + 7820) = value_2;
    return value_1;
}

// Clears the output and reports not implemented.
int64 GetThreadDescription(int64 arg_1, uint64 *pointer_1) {
    if (pointer_1)
        *pointer_1 = 0;
    return 2147500033LL;
}

// Creates a thread only in the own process, else logs and refuses.
int64 CreateRemoteThreadEx(char *text_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    int64 retaddr;
    int64 (*value_1)(char *, int64, int64, int64, int64, int64);

    if (text_1 == (char *)-1LL) {
        if (windows_threads_byte_3d7a48 == 1) {
            value_1 = (int64 (*)(char *, int64, int64, int64, int64, int64))windows_threads_long_3d7a40;
        } else {
            text_1 = aCreatethread;
            value_1 = (int64 (*)(char *, int64, int64, int64, int64, int64))find_builtin_windows_function(aCreatethread);
            windows_threads_long_3d7a40 = (int64)value_1;
            windows_threads_byte_3d7a48 = 1;
        }
        return value_1(text_1, arg_1, arg_2, arg_1, arg_3, arg_4);
    } else {
        log_refused_action_once(aAThreadInAnoth, retaddr);
        *(uint32 *)(get_current_thread_block() + 7820) = 5;
        return 0;
    }
}

// Checks the thread and outputs and calls GetProcessTimes.
int64 GetThreadTimes(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    int64 thread;

    if (!windows_threads_byte_3d7a58) {
        windows_threads_long_3d7a50 =
            (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aGetprocesstime);
        windows_threads_byte_3d7a58 = 1;
    }
    thread = get_thread_from_handle(arg_1);
    if (arg_5 && arg_4 && arg_3 && arg_2 && thread)
        return windows_threads_long_3d7a50(arg_1, arg_2, arg_2, -1, arg_3, arg_4);
    *(uint32 *)(get_current_thread_block() + 7820) = 6;
    return 0;
}

// Runs a fiber's storage callbacks and frees the fiber if it has no stack of its own.
int64 retire_fiber_data(int64 arg_1) {
    int64 result, value_1;

    run_fiber_storage_callbacks(arg_1 + 6792);
    value_1 = AT(uint64, arg_1, 32);
    AT(uint64, arg_1, 32) = 0;
    if (value_1) {
        if (!AT(uint64, value_1, 16))
            return unlink_and_free_fiber(value_1);
    }
    return result;
}

// Clears each used fiber-local slot and calls its registered callback on the value.
void run_fiber_storage_callbacks(int64 arg_1) {
    int64 i, value_1;
    void (*value_2)(void);

    for (i = 0; i != 1024; i += 8) {
        if (windows_threads_data_3d7ab0[2 * i]) {
            if (windows_threads_data_3d7ab0[2 * i + 1]) {
                value_1 = AT(uint64, arg_1, i);
                AT(uint64, arg_1, i) = 0;
                if (value_1) {
                    value_2 = *(void (**)(void))&windows_threads_data_3d7ab0[2 * i + 8];
                    if (value_2)
                        value_2();
                }
            }
        }
    }
}

// Removes a fiber from the fiber list and frees it.
int64 unlink_and_free_fiber(int64 arg_1) {
    int64 value_1, value_2;
    int64 *pointer_1;

    value_1 = windows_threads_long_3d82b0;
    if (windows_threads_long_3d82b0) {
        if (windows_threads_long_3d82b0 == arg_1) {
            pointer_1 = &windows_threads_long_3d82b0;
        LABEL_7:
            *pointer_1 = AT(uint64, arg_1, 1080);
        } else {
            while (1) {
                value_2 = value_1;
                value_1 = AT(uint64, value_1, 1080);
                if (!value_1)
                    break;
                if (value_1 == arg_1) {
                    pointer_1 = (int64 *)(value_2 + 1080);
                    goto LABEL_7;
                }
            }
        }
    }
    if (AT(uint64, arg_1, 16))
        release_mod_stack_start();
    return free();
}

// Returns the table of exported functions for this group, used by the import lookup.
char ***get_fiber_export_table(void) {
    return &windows_threads_pointer_1f26b8;
}

// Creates a fiber with its own stack and start routine.
uint64 *create_fiber_with_stack(char *text_1, int64 arg_1, int64 arg_2) {
    bool value_1;
    uint64 value_2, guarded_mod_stack, value_3;
    int64 savedregs;
    char *text_2;
    uint64 *fiber_record;
    uint64 *fiber_record_2;
    char *text_3;
    char *text_4;
    char *text_5;

    savedregs = (int64)&savedregs;
    if (!arg_1) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    text_2 = 0;
    fiber_record = allocate_fiber_record(arg_2);
    if (!fiber_record)
        return 0;
    fiber_record_2 = fiber_record;
    if (text_1)
        text_2 = text_1;
    text_3 = (char *)0x100000LL;
    if (text_2 < (char *)0x100000LL)
        text_3 = text_2;
    text_4 = (char *)0x10000LL;
    if ((uint64)text_3 >= 0x10001)
        text_4 = text_3;
    text_5 = text_4 + 0x4000;
    value_1 = text_2 == 0;
    value_2 = 278528;
    if (!value_1)
        value_2 = (uint64)text_5;
    guarded_mod_stack = allocate_guarded_mod_stack(value_2);
    fiber_record_2[2] = guarded_mod_stack;
    if (!guarded_mod_stack) {
        unlink_and_free_fiber(fiber_record_2);
        *(uint32 *)(get_current_thread_block() + 7820) = 8;
        return 0;
    }
    fiber_record_2[3] = value_2;
    fiber_record_2[4] = arg_1;
    fiber_record_2[6] = guarded_mod_stack + 0x4000;
    value_3 = (guarded_mod_stack + value_2) & 0xFFFFFFFFFFFFFFF0LL;
    fiber_record_2[5] = value_3;
    *(uint64 *)(value_3 - 8) = 0;
    *(uint64 *)(value_3 - 16) = run_fiber_start_routine;
    *(uint128 *)(value_3 - 64) = 0;
    *(uint128 *)(value_3 - 48) = 0;
    *(uint128 *)(value_3 - 32) = 0;
    fiber_record_2[1] = value_3 - 64;
    return fiber_record_2;
}

// Allocates a zeroed fiber record, stores its parameter and links it into the list.
uint64 *allocate_fiber_record(int64 arg_1) {
    uint64 *calloc_2;
    uint64 *calloc_3;

    calloc_2 = (uint64 *)calloc(1u, 0x440u);
    calloc_3 = calloc_2;
    if (calloc_2) {
        *calloc_2 = arg_1;
        calloc_2[135] = windows_threads_long_3d82b0;
        windows_threads_long_3d82b0 = (int64)calloc_2;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 8;
    }
    return calloc_3;
}

// Entry of a new fiber: calls its start routine and ends the thread when it returns.
int64 run_fiber_start_routine(int64 arg_1, int64 arg_2) {
    int64 current_fiber_record, value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    current_fiber_record = get_current_fiber_record();
    (*(void (**)(int64, int64, int64, uint64))(current_fiber_record + 32))(arg_1, arg_2, value_1, *(uint64 *)current_fiber_record);
    ((void (*)(uint64))inside_69860)(0);
    return get_current_fiber_record();
}

// Returns the current fiber record of this thread.
int64 get_current_fiber_record(void) {
    return *(uint64 *)(get_current_thread_block() + 32);
}

// Turns the calling thread into a fiber, failing if it already is one.
int64 convert_thread_to_fiber(int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1;
    int64 value_2, savedregs;
    uint64 *fiber_record;

    savedregs = (int64)&savedregs;
    if (*(uint64 *)(get_current_thread_block() + 32)) {
        value_1 = 1280;
        value_2 = 0;
    } else {
        fiber_record = allocate_fiber_record(arg_1);
        value_1 = 0;
        if (!fiber_record)
            return 0;
        value_2 = (int64)fiber_record;
        *(uint64 *)(get_current_thread_block() + 32) = fiber_record;
    }
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return value_2;
}

// Turns the current fiber back into a plain thread.
int64 convert_fiber_to_thread(int64 arg_1) {
    int64 value_1, current_thread_block;
    uint32 value_2;

    value_1 = *(uint64 *)(get_current_thread_block() + 32);
    current_thread_block = get_current_thread_block();
    if (value_1) {
        AT(uint64, current_thread_block, 32) = 0;
        value_2 = 1;
        if (!AT(uint64, value_1, 16))
            unlink_and_free_fiber(value_1);
    } else {
        AT(uint32, current_thread_block, 7820) = 1282;
        return 0;
    }
    return value_2;
}

// Saves the current fiber and switches execution to another one.
int64 switch_to_fiber(int64 arg_1, int64 arg_2) {
    int64 result, value_1, value_2, value_3, current_thread_block, value_4;
    int64 *pointer_1;

    result = get_current_thread_block();
    value_1 = AT(uint64, result, 32);
    if (value_1 && value_1 != arg_1) {
        pointer_1 = &windows_threads_long_3d82b0;
        do {
            value_2 = *pointer_1;
            if (*pointer_1 == arg_1)
                break;
            pointer_1 = (int64 *)(value_2 + 1080);
        } while (value_2);
        if (value_2 && AT(uint64, arg_1, 8)) {
            value_3 = 0;
            current_thread_block = get_current_thread_block();
            do {
                if (windows_threads_data_3d7ab0[2 * value_3 + 1]) {
                    *(uint64 *)(value_1 + value_3 + 56) = *(uint64 *)(current_thread_block + value_3 + 6792);
                    *(uint64 *)(current_thread_block + value_3 + 6792) = *(uint64 *)(arg_1 + value_3 + 56);
                    *(uint64 *)(arg_1 + value_3 + 56) = 0;
                }
                value_3 += 8;
            } while (value_3 != 1024);
            AT(uint128, value_1, 40) = AT(uint128, current_thread_block, 8);
            AT(uint128, current_thread_block, 8) = AT(uint128, arg_1, 40);
            AT(uint64, current_thread_block, 32) = arg_1;
            value_4 = AT(uint64, arg_1, 8);
            AT(uint64, arg_1, 8) = 0;
            return store_stack_frame_pointer((uint64 *)(value_1 + 8), value_4);
        } else {
            result = get_current_thread_block();
            AT(uint32, result, 7820) = 87;
        }
    }
    return result;
}

// Deletes a fiber after checking it is in the list and running its storage callbacks.
int64 delete_fiber(int64 arg_1) {
    int64 value_1, result;
    int64 *pointer_1;
    uint64 *pointer_2;

    pointer_1 = &windows_threads_long_3d82b0;
    do {
        value_1 = *pointer_1;
        if (*pointer_1 == arg_1)
            break;
        pointer_1 = (int64 *)(value_1 + 1080);
    } while (value_1);
    result = get_current_thread_block();
    if (value_1) {
        if (AT(uint64, result, 32) == arg_1) {
            ((void (*)(int64))inside_69860)(1);
            pointer_2 = &windows_threads_data_3d7ab0;
            result = 0;
            while (*(uint8 *)pointer_2) {
                ++result;
                pointer_2 += 2;
                if (result == 128) {
                    *(uint32 *)(get_current_thread_block() + 7820) = 259;
                    return 0xFFFFFFFFLL;
                }
            }
            *(uint16 *)pointer_2 = 257;
            pointer_2[1] = 1;
        } else {
            run_fiber_storage_callbacks(arg_1 + 56);
            return unlink_and_free_fiber(arg_1);
        }
    } else {
        AT(uint32, result, 7820) = 87;
    }
    return result;
}

// Frees a fiber-local storage index and calls its callback on stored values.
int64 free_fiber_local_slot(int64 arg_1) {
    int64 value_1, current_thread_block, value_2, value_4, value_5, i, savedregs;
    void (*value_3)(int64, int64);
    uint8 *pointer_1;
    void (**value_6)(int64, int64);
    uint8 *pointer_2;

    savedregs = (int64)&savedregs;
    if ((uint32)arg_1 <= 0x7F && (value_1 = 16LL * (uint32)arg_1, windows_threads_data_3d7ab0[value_1]) &&
        windows_threads_data_3d7ab0[value_1 + 1] == 1) {
        pointer_2 = &windows_threads_data_3d7ab0[value_1 + 1];
        current_thread_block = get_current_thread_block();
        value_2 = *(uint64 *)(current_thread_block + 8LL * (uint32)arg_1 + 6792);
        *(uint64 *)(current_thread_block + 8LL * (uint32)arg_1 + 6792) = 0;
        if (value_2) {
            if (*pointer_2) {
                value_3 = *(void (**)(int64, int64))&windows_threads_data_3d7ab0[value_1 + 8];
                if (value_3)
                    value_3(arg_1, 1);
            }
        }
        value_4 = windows_threads_long_3d82b0;
        if (windows_threads_long_3d82b0) {
            value_6 = (void (**)(int64, int64))&windows_threads_data_3d7ab0[value_1 + 8];
            do {
                if (value_4 != *(uint64 *)(get_current_thread_block() + 32)) {
                    value_5 = *(uint64 *)(value_4 + 8LL * (uint32)arg_1 + 56);
                    *(uint64 *)(value_4 + 8LL * (uint32)arg_1 + 56) = 0;
                    if (value_5) {
                        if (*pointer_2 && *value_6)
                            (*value_6)(arg_1, 1);
                    }
                }
                value_4 = AT(uint64, value_4, 1080);
            } while (value_4);
        }
        pointer_1 = &windows_threads_data_3d7ab0[value_1];
        clear_thread_local_slot(arg_1);
        for (i = windows_threads_long_3d82b0; i; i = AT(uint64, i, 1080))
            *(uint64 *)(i + 8LL * (uint32)arg_1 + 56) = 0;
        *(uint16 *)pointer_1 = 0;
        *((uint64 *)pointer_1 + 1) = 0;
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
}

// Stores a value in a fiber-local slot below index 128.
int64 set_fiber_local_value(uint32 arg_1, int64 arg_2) {
    int64 current_thread_block;

    current_thread_block = get_current_thread_block();
    if (arg_1 < 0x80) {
        *(uint64 *)(current_thread_block + 8LL * arg_1 + 6792) = arg_2;
        return 1;
    } else {
        AT(uint32, current_thread_block, 7820) = 87;
        return 0;
    }
}

// Reads the value of a fiber-local slot below index 128.
int64 get_fiber_local_value(uint32 arg_1) {
    int64 current_thread_block;

    current_thread_block = get_current_thread_block();
    if (arg_1 < 0x80) {
        AT(uint32, current_thread_block, 7820) = 0;
        return *(uint64 *)(get_current_thread_block() + 8LL * arg_1 + 6792);
    } else {
        AT(uint32, current_thread_block, 7820) = 87;
        return 0;
    }
}

// Takes the first free fiber-local index of 128 and records its callback.
int64 allocate_fiber_local_slot(int64 arg_1) {
    int64 result;
    uint64 *pointer_1;

    pointer_1 = &windows_threads_data_3d7ab0;
    result = 0;
    while (*(uint8 *)pointer_1) {
        ++result;
        pointer_1 += 2;
        if (result == 128) {
            *(uint32 *)(get_current_thread_block() + 7820) = 259;
            return 0xFFFFFFFFLL;
        }
    }
    *(uint16 *)pointer_1 = 1;
    pointer_1[1] = 0;
    return result;
}

extern _UNKNOWN inside_bd824;

// Jumps on to the routine that frees a fiber-local slot. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
void free_fiber_local_slot_thunk(void) {
    continue_at(inside_bd824);
}

// Returns the low and high limits of the current fiber or thread stack. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
uint64 get_current_thread_stack_limits(char *text_1, uint64 *pointer_1) {
    uint64 value_1, value_2, result, mod_stack_top;
    uint64 *pointer_2;
    uint64 buffer_1[4];

    pointer_2 = *(uint64 **)(get_current_thread_block() + 32);
    if (pointer_2 && (value_1 = pointer_2[2]) != 0 && (uint64)buffer_1 + 7 >= value_1 &&
        (int64)((int64)buffer_1 - value_1 + 7) < pointer_2[3]) {
        value_2 = pointer_2[5];
        result = pointer_2[6];
    } else {
        mod_stack_top = find_mod_stack_top((int64)buffer_1 + 7);
        value_2 = (((uint64)buffer_1 + 7) & 0xFFFFFFFFFFFF0000LL) + 0x10000;
        if (mod_stack_top)
            value_2 = mod_stack_top;
        result = value_2 - 0x80000;
    }
    if (text_1)
        *(uint64 *)text_1 = result;
    if (pointer_1)
        *pointer_1 = value_2;
    return result;
}

// Handles NtQueryInformationThread for two information classes.
int64 query_information_thread_native(int64 arg_1, int arg_2, int64 arg_3, uint32 arg_4, uint32 *pointer_1) {
    int64 result;
    uint32 value_1;

    if (!get_thread_from_handle(arg_1))
        return 3221225480LL;
    value_1 = 48;
    if (arg_2)
        value_1 = 8 * (arg_2 == 9);
    if (!value_1)
        return 3221225475LL;
    result = 3221225476LL;
    if (value_1 <= arg_4) {
        memcpy_import();
        result = 0;
        if (pointer_1)
            *pointer_1 = value_1;
    }
    return result;
}

// Returns the table of exported timer and thread pool functions.
char ***get_thread_pool_export_table(void) {
    return &windows_threads_pointer_1f5fe0;
}

// Table entry that forwards CreateTimerQueueTimer to the common trampoline.
int64 PC_CALL CreateTimerQueueTimer(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                    int64 arg_8) {
    return ((int64 (*)())register_wait_for_object)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Allocates a thread pool job with callback, context and environment.
int64 create_pool_job(const char *text_1, int64 arg_1, uint64 *pointer_1) {
    int64 calloc_2, calloc_3, value_1, thread_block_pointer, savedregs;
    int value_2, value_3;
    int64 *calloc_4;

    savedregs = (int64)&savedregs;
    if (!text_1) {
        value_3 = 87;
    LABEL_8:
        *(uint32 *)(get_current_thread_block() + 7820) = value_3;
        return 0;
    }
    calloc_2 = calloc(1u, 0x70u);
    if (!calloc_2) {
        value_3 = 8;
        goto LABEL_8;
    }
    calloc_3 = calloc_2;
    *(uint64 *)calloc_2 = text_1;
    AT(uint64, calloc_2, 8) = arg_1;
    AT(uint32, calloc_2, 16) = 0;
    if ((uint32)long_203d40) {
        value_1 = long_203d68;
        thread_block_pointer = get_thread_block_pointer();
        value_2 = 0;
        if (value_1 == thread_block_pointer)
            value_2 = long_203d40;
    } else {
        value_2 = 0;
    }
    AT(uint32, calloc_3, 32) = value_2;
    if (pointer_1) {
        AT(uint64, calloc_3, 72) = pointer_1[6];
        AT(uint64, calloc_3, 64) = pointer_1[3];
        calloc_4 = (int64 *)pointer_1[2];
        if (calloc_4) {
            AT(uint64, calloc_3, 40) = calloc_4;
            AT(uint64, calloc_3, 48) = *calloc_4;
            *calloc_4 = calloc_3;
        }
    }
    return calloc_3;
}

// Appends a job to the work queue and makes sure a worker runs it.
int64 queue_pool_job(int64 arg_1) {
    int64 result, savedregs;

    savedregs = (int64)&savedregs;
    result = malloc(24);
    if (result) {
        *(uint64 *)result = 0;
        AT(uint64, result, 8) = arg_1;
        AT(uint32, result, 16) = 0;
        *windows_threads_pointer_1f6280 = result;
        windows_threads_pointer_1f6280 = (int64 *)result;
        ++AT(uint32, arg_1, 24);
        result = start_pool_worker();
        if (!(uint8)result) {
            windows_threads_long_3e1b38 = 0;
            windows_threads_pointer_1f6280 = &windows_threads_long_3e1b38;
            free();
            return run_pool_job((char *)arg_1, 0);
        }
    }
    return result;
}

// Starts another worker thread for jobs when needed.
int64 start_pool_worker() {
    uint32 value_1;
    bool value_2;

    LOW8(value_1) = 1;
    if (windows_threads_long_3e1b38 != 0 && windows_threads_int_3e1b48 != 8 && windows_threads_int_3e1b48 <= windows_threads_int_3e1b4c) {
        ++windows_threads_int_3e1b48;
        if (!create_mod_thread(run_pool_worker_thread, 0, 0)) {
            write_log_line_cc1cc(aCouldNotCreate_1);
            value_2 = windows_threads_int_3e1b48-- == 1;
            LOW8(value_1) = !value_2;
        }
    }
    return value_1;
}

// Runs one job's callback and then its requested completion actions.
int64 run_pool_job(char *text_1, uint64 arg_1) {
    uint32 value_1, value_15;
    int64 value_2, thread_block_pointer, value_8, value_10, value_11, value_13, value_14, value_17, value_19, value_20, value_22,
        thread_block_pointer_2, result, value_25;
    int value_3, value_4;
    uint64 value_5, value_23, value_24;
    int128 wide_1, wide_2, wide_3;
    char *text_2;
    void (*value_6)(char *, uint64, uint64, uint64);
    void (*value_7)(char *, uint64, uint64, char **);
    void (*value_9)(char *, uint64, int64, int64);
    void (*value_12)(char *, uint64, int64, int64);
    void (*value_16)(char *, uint64, uint64, int64, uint64);
    void (*value_18)(char *, uint64, int64, int64);
    void (*value_21)(char *, uint64, int64, int64);
    char *text_3;

    // Never set in the original either: leftovers of the registers.
    value_10 = 0;
    value_13 = 0;
    value_19 = 0;
    value_22 = 0;
    text_2 = text_1;
    wide_3 = 0;
    wide_2 = 0;
    wide_1 = 0;
    value_25 = 0;
    text_3 = text_1;
    value_1 = arg_1;
    *((uint64 *)text_1 + 3) =
        mm_add_epi32(mm_loadl_epi64((const Vec128 *)(text_1 + 24)), (Vec128)windows_threads_block_16c300).m128i_u64[0];
    if ((uint32)long_203d40) {
        value_2 = long_203d68;
        value_3 = 0;
        if (value_2 == get_thread_block_pointer())
            value_3 = long_203d40;
    } else {
        value_3 = 0;
    }
    value_4 = *((uint32 *)text_1 + 8);
    thread_block_pointer = get_thread_block_pointer();
    value_5 = __rdtsc();
    if (long_203d68 == thread_block_pointer && (uint8)long_203d40) {
        arg_1 = value_5 - long_2a3250;
        text_1 = (char *)data_2a3260;
        data_2a3260[(uint32)(uint8)long_203d40 - 1] += value_5 - long_2a3250;
        long_2056c8 += arg_1;
    }
    long_2a3250 = value_5;
    long_203d68 = thread_block_pointer;
    LOW32(long_203d40) = value_4;
    if (value_4)
        HIGH32(long_203d40[0]) = value_4;
    value_6 = *(void (**)(char *, uint64, uint64, uint64))text_2;
    if (*((uint32 *)text_2 + 4))
        value_6(text_1, arg_1, value_1, *((uint64 *)text_2 + 1));
    else
        ((void (*)(char *, uint64, uint64, char **, char *, uint64))value_6)(text_1, arg_1, *((uint64 *)text_2 + 1), &text_3, text_2,
                                                                             value_1);
    value_7 = (void (*)(char *, uint64, uint64, char **)) * ((uint64 *)text_2 + 9);
    if (value_7)
        value_7(text_1, arg_1, *((uint64 *)text_2 + 1), &text_3);
    value_8 = wide_3;
    if ((uint64)wide_3) {
        value_9 = (void (*)(char *, uint64, int64, int64))find_builtin_windows_function(aLeavecriticals);
        value_9(aLeavecriticals, arg_1, value_10, value_8);
    }
    value_11 = *((uint64 *)&wide_2 + 1);
    if (*((uint64 *)&wide_2 + 1)) {
        value_12 = (void (*)(char *, uint64, int64, int64))find_builtin_windows_function(aReleasemutex);
        value_12(aReleasemutex, arg_1, value_13, value_11);
    }
    value_14 = wide_2;
    if ((uint64)wide_2) {
        value_15 = value_25;
        value_16 = (void (*)(char *, uint64, uint64, int64, uint64))find_builtin_windows_function(aReleasesemapho);
        value_16(aReleasesemapho, arg_1, value_15, value_14, 0);
    }
    value_17 = *((uint64 *)&wide_1 + 1);
    if (*((uint64 *)&wide_1 + 1)) {
        value_18 = (void (*)(char *, uint64, int64, int64))find_builtin_windows_function(aSetevent);
        value_18(aSetevent, arg_1, value_19, value_17);
    }
    value_20 = *((uint64 *)&wide_3 + 1);
    if (*((uint64 *)&wide_3 + 1)) {
        value_21 = (void (*)(char *, uint64, int64, int64))find_builtin_windows_function(aFreelibrary);
        value_21(aFreelibrary, arg_1, value_22, value_20);
    }
    thread_block_pointer_2 = get_thread_block_pointer();
    value_23 = __rdtsc();
    if (long_203d68 == thread_block_pointer_2 && (uint8)long_203d40) {
        value_24 = value_23 - long_2a3250;
        data_2a3260[(uint32)(uint8)long_203d40 - 1] += value_23 - long_2a3250;
        long_2056c8 += value_24;
    }
    long_2a3250 = value_23;
    long_203d68 = thread_block_pointer_2;
    LOW32(long_203d40) = value_3;
    if (value_3)
        HIGH32(long_203d40[0]) = value_3;
    if (!(uint8)wide_1)
        --*((uint32 *)text_2 + 7);
    finish_deleted_timer(text_2);
    return result;
}

// Worker loop that takes jobs from the queue until idle.
int64 PC_CALL run_pool_worker_thread() {
    int64 value_1;
    uint32 value_2;
    char *text_1;

    for (; (uint8)wait_until_condition_true(service_timers_if_idle, 0, windows_threads_long_3e1b40 != 0 ? -1 : 0x2710) ||
           windows_threads_long_3e1b40;
         --windows_threads_int_3e1b4c) {
        value_1 = windows_threads_long_3e1b38;
        if (!windows_threads_long_3e1b38)
            break;
        windows_threads_long_3e1b38 = *(uint64 *)windows_threads_long_3e1b38;
        if (!windows_threads_long_3e1b38)
            windows_threads_pointer_1f6280 = &windows_threads_long_3e1b38;
        text_1 = *(char **)(value_1 + 8);
        value_2 = AT(uint32, value_1, 16);
        free();
        ++windows_threads_int_3e1b4c;
        start_pool_worker();
        run_pool_job(text_1, value_2);
    }
    --windows_threads_int_3e1b48;
    return 0;
}

extern _UNKNOWN inside_da5eb;

// Checks timers and waits unless that is already in progress. Careful: it goes on inside of another function,
// and this C does not show what it hands over; the ELF uses the exact code.
int64 service_timers_if_idle(void) {
    int64 value_1, result;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    text_1 = 0;
    value_1 = 0;
    if (windows_threads_byte_3e1b50)
        continue_at(inside_da5eb);
    LOW8(result) = check_due_timers(text_1, value_1);
    return result;
}

// Queues jobs of timers that are due or whose waited object is signaled.
bool check_due_timers(char *text_1, int64 arg_1) {
    int64 value_1, value_2, value_3, value_7, value_8;
    int value_5, mod_tick_count, value_9, value_10;
    char value_6;
    uint32 (*value_4)(char *, int64, uint64, int64);
    int64 *pointer_1;

    windows_threads_byte_3e1b50 = 1;
    value_1 = windows_threads_long_3e1b40;
    while (value_1) {
        value_2 = value_1;
        value_1 = AT(uint64, value_1, 56);
        value_3 = AT(uint64, value_2, 96);
        if (!value_3)
            goto LABEL_6;
        value_4 = (uint32 (*)(char *, int64, uint64, int64))find_builtin_windows_function(aWaitforsingleo);
        if (!value_4(aWaitforsingleo, arg_1, 0, value_3)) {
            value_6 = 1;
        LABEL_9:
            mod_tick_count = get_mod_tick_count();
            if (AT(uint8, value_2, 22)) {
            LABEL_10:
                value_8 = windows_threads_long_3e1b40;
                if (windows_threads_long_3e1b40) {
                    pointer_1 = &windows_threads_long_3e1b40;
                    if (windows_threads_long_3e1b40 == value_2) {
                    LABEL_15:
                        *pointer_1 = AT(uint64, value_2, 56);
                    } else {
                        while (1) {
                            pointer_1 = (int64 *)value_8;
                            value_8 = AT(uint64, value_8, 56);
                            if (!value_8)
                                break;
                            if (value_8 == value_2) {
                                pointer_1 += 7;
                                goto LABEL_15;
                            }
                        }
                    }
                }
                AT(uint8, value_2, 21) = 0;
            } else {
                if (AT(uint64, value_2, 96)) {
                    value_9 = AT(uint32, value_2, 84) + get_mod_tick_count();
                } else {
                    pointer_1 = (int64 *)AT(uint32, value_2, 84);
                    if (!(uint32)pointer_1)
                        goto LABEL_10;
                    value_10 = AT(uint32, value_2, 80);
                    value_7 = (mod_tick_count - value_10) % (uint32)pointer_1;
                    value_9 = value_10 + (uint32)pointer_1 * ((mod_tick_count - value_10) / (uint32)pointer_1 + 1);
                }
                AT(uint32, value_2, 80) = value_9;
            }
            if (AT(uint32, value_2, 16) == 2) {
                arg_1 = (uint8)value_6 ^ 1u;
            } else {
                arg_1 = 258;
                if (!AT(uint64, value_2, 96))
                    arg_1 = 0;
                if (value_6)
                    arg_1 = 0;
            }
            if (!AT(uint32, value_2, 24))
                ((void (*)(int64, int64, int64, int64 *))inside_da015)(value_2, arg_1, value_7, pointer_1);
            continue;
        }
        if (!AT(uint64, value_2, 96) || AT(uint8, value_2, 88)) {
        LABEL_6:
            value_5 = AT(uint32, value_2, 80);
            if ((int)(get_mod_tick_count() - value_5) >= 0) {
                value_6 = 0;
                goto LABEL_9;
            }
        }
    }
    windows_threads_byte_3e1b50 = 0;
    return windows_threads_long_3e1b38 != 0;
}

// Unlinks a finished deleted job and signals its completion event.
void finish_deleted_timer(int64 arg_1) {
    int64 value_1, value_2, value_3, value_4, value_6;
    int64 *pointer_1;
    void (*value_5)(char *, int64, int64, int64);

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_6 = 0;
    if (AT(uint8, arg_1, 20) && !AT(uint32, arg_1, 24) && !AT(uint32, arg_1, 28)) {
        pointer_1 = *(int64 **)(arg_1 + 40);
        if (pointer_1) {
            value_2 = *pointer_1;
            if (*pointer_1) {
                if (value_2 == arg_1) {
                LABEL_11:
                    *pointer_1 = AT(uint64, arg_1, 48);
                } else {
                    while (1) {
                        value_3 = value_2;
                        value_2 = AT(uint64, value_2, 48);
                        if (!value_2)
                            break;
                        if (value_2 == arg_1) {
                            pointer_1 = (int64 *)(value_3 + 48);
                            goto LABEL_11;
                        }
                    }
                }
            }
            AT(uint64, arg_1, 40) = 0;
        }
        value_4 = AT(uint64, arg_1, 104);
        if (value_4) {
            value_5 = (void (*)(char *, int64, int64, int64))find_builtin_windows_function(aSetevent);
            value_5(aSetevent, value_1, value_6, value_4);
        }
        free();
    }
}

// Tells whether a job has no queued or running callbacks.
bool is_pool_job_idle(int64 arg_1) {
    return !AT(uint32, arg_1, 24) && AT(uint32, arg_1, 28) == 0;
}

extern _UNKNOWN inside_da6d6;

// Removes a job from the timer list when the list is not empty. Careful: it goes on inside of another function,
// and this C does not show what it hands over; the ELF uses the exact code.
int64 disarm_timer_if_listed(void) {
    int64 value_1, value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (!windows_threads_long_3e1b40)
        continue_at(inside_da6d6);
    return unlink_timer(value_2, value_3, value_1, windows_threads_long_3e1b40);
}

// Takes a job out of the timer list.
int64 unlink_timer(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, result;
    int64 *pointer_1;

    if (arg_4 == arg_1) {
        pointer_1 = &windows_threads_long_3e1b40;
    LABEL_6:
        *pointer_1 = AT(uint64, arg_1, 56);
    } else {
        while (1) {
            value_1 = arg_4;
            arg_4 = AT(uint64, arg_4, 56);
            if (!arg_4)
                break;
            if (arg_4 == arg_1) {
                pointer_1 = (int64 *)(value_1 + 56);
                goto LABEL_6;
            }
        }
    }
    AT(uint16, arg_1, 20) = 1;
    finish_deleted_timer(arg_1);
    return result;
}

// Waits for a job's callbacks, optionally cancelling pending ones.
int64 wait_for_pool_callbacks(int64 arg_1, int arg_2) {
    if (arg_2)
        cancel_queued_jobs(arg_1);
    return wait_until_condition_true(is_pool_job_idle, arg_1, 0xFFFFFFFFLL);
}

// Removes all queued entries of a job.
int64 *cancel_queued_jobs(int64 arg_1) {
    int64 *pointer_1;
    int64 *pointer_2;
    int64 *result;
    int64 *pointer_3;

    pointer_1 = (int64 *)windows_threads_long_3e1b38;
    if (windows_threads_long_3e1b38) {
        pointer_2 = &windows_threads_long_3e1b38;
        do {
            if (pointer_1[1] == arg_1) {
                *pointer_2 = *pointer_1;
                --AT(uint32, arg_1, 24);
                free();
            } else {
                pointer_2 = pointer_1;
            }
            pointer_1 = (int64 *)*pointer_2;
        } while (*pointer_2);
    }
    result = &windows_threads_long_3e1b38;
    do {
        pointer_3 = result;
        result = (int64 *)*result;
    } while (result);
    windows_threads_pointer_1f6280 = pointer_3;
    return result;
}

// Creates a one-time job for a callback and queues it.
int64 submit_pool_callback(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int64 value_2;

    value_1 = 0;
    value_2 = ((int64 (*)(int64, int64, int64, uint64))inside_d9f46)(arg_1, arg_2, arg_3, 0);
    if (value_2) {
        AT(uint8, value_2, 20) = 1;
        ((void (*)(int64, uint64))inside_da015)(value_2, 0);
        return 1;
    }
    return value_1;
}

// Arms or disarms a thread pool timer with due time and period.
int64 set_pool_timer(int64 arg_1, int64 arg_2, int arg_3) {
    uint32 value_1;
    int64 value_2, value_3, savedregs;
    int64 *pointer_1;

    savedregs = (int64)&savedregs;
    value_1 = AT(uint8, arg_1, 21);
    if (arg_2) {
        AT(uint32, arg_1, 80) = convert_due_time_to_tick((int64 *)arg_2);
        AT(uint32, arg_1, 84) = arg_3;
        if (!AT(uint8, arg_1, 21)) {
            AT(uint64, arg_1, 56) = windows_threads_long_3e1b40;
            windows_threads_long_3e1b40 = arg_1;
            AT(uint8, arg_1, 21) = 1;
        }
        start_pool_worker();
    } else {
        cancel_queued_jobs(arg_1);
        value_2 = windows_threads_long_3e1b40;
        if (windows_threads_long_3e1b40) {
            if (windows_threads_long_3e1b40 == arg_1) {
                pointer_1 = &windows_threads_long_3e1b40;
            LABEL_11:
                *pointer_1 = AT(uint64, arg_1, 56);
            } else {
                while (1) {
                    value_3 = value_2;
                    value_2 = AT(uint64, value_2, 56);
                    if (!value_2)
                        break;
                    if (value_2 == arg_1) {
                        pointer_1 = (int64 *)(value_3 + 56);
                        goto LABEL_11;
                    }
                }
            }
        }
        AT(uint8, arg_1, 21) = 0;
    }
    return value_1;
}

// Turns a relative or absolute file time into a tick deadline.
int64 convert_due_time_to_tick(int64 *pointer_1) {
    int64 value_2, value_3;
    int mod_tick_count;
    uint64 value_4;
    void (*value_1)(char *, uint64 *, int64, uint64 *);
    uint64 buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    if (*pointer_1 <= 0) {
        value_3 = -*pointer_1;
    } else {
        value_1 = (void (*)(char *, uint64 *, int64, uint64 *))find_builtin_windows_function(aGetsystemtimea);
        value_1(aGetsystemtimea, buffer_1, value_2, buffer_1);
        value_3 = *pointer_1 - buffer_1[0];
    }
    mod_tick_count = get_mod_tick_count();
    if (value_3 <= 0)
        LOW32(value_4) = 0;
    else
        value_4 = (value_3 + 9999) / 0x2710uLL;
    return (uint32)(mod_tick_count + value_4);
}

// Tells whether a timer is armed.
int64 is_pool_timer_set(int64 arg_1) {
    return AT(uint8, arg_1, 21);
}

// Arms or disarms a wait on a handle with a timeout.
int64 set_pool_wait(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint8 value_1;
    uint32 value_2;
    int64 value_3, value_4, savedregs;
    int64 *pointer_1;

    savedregs = (int64)&savedregs;
    value_1 = AT(uint8, arg_1, 21);
    value_2 = value_1;
    if (arg_2) {
        AT(uint64, arg_1, 96) = arg_2;
        AT(uint8, arg_1, 88) = arg_3 != 0;
        AT(uint8, arg_1, 22) = 1;
        if (arg_3) {
            AT(uint32, arg_1, 80) = convert_due_time_to_tick((int64 *)arg_3);
            value_1 = AT(uint8, arg_1, 21);
        }
        if (!value_1) {
            AT(uint64, arg_1, 56) = windows_threads_long_3e1b40;
            windows_threads_long_3e1b40 = arg_1;
            AT(uint8, arg_1, 21) = 1;
        }
        start_pool_worker();
    } else {
        cancel_queued_jobs(arg_1);
        value_3 = windows_threads_long_3e1b40;
        if (windows_threads_long_3e1b40) {
            if (windows_threads_long_3e1b40 == arg_1) {
                pointer_1 = &windows_threads_long_3e1b40;
            LABEL_13:
                *pointer_1 = AT(uint64, arg_1, 56);
            } else {
                while (1) {
                    value_4 = value_3;
                    value_3 = AT(uint64, value_3, 56);
                    if (!value_3)
                        break;
                    if (value_3 == arg_1) {
                        pointer_1 = (int64 *)(value_4 + 56);
                        goto LABEL_13;
                    }
                }
            }
        }
        AT(uint8, arg_1, 21) = 0;
    }
    return value_2;
}

// Tells whether more worker threads can be started.
int64 callback_may_run_long(void) {
    return windows_threads_int_3e1b48 < 8;
}

// Detaches the current callback from its job once.
int64 disassociate_callback_if_needed(int64 arg_1) {
    int64 result;

    if (!AT(uint8, arg_1, 8))
        return detach_callback_from_job((uint8 *)arg_1);
    return result;
}

// Marks the instance detached and lowers the running count.
int64 detach_callback_from_job(uint8 *pointer_1) {
    int64 result;

    pointer_1[8] = 1;
    result = *(uint64 *)pointer_1;
    --*(uint32 *)(*(uint64 *)pointer_1 + 28LL);
    return result;
}

// Probably: records a critical section to leave when the callback returns.
void leave_section_on_callback_return(int64 arg_1, int64 arg_2) {
    AT(uint64, arg_1, 16) = arg_2;
}

// Records a semaphore and count to release when the callback returns.
void release_semaphore_on_callback_return(int64 arg_1, int64 arg_2, int arg_3) {
    AT(uint64, arg_1, 24) = arg_2;
    AT(uint32, arg_1, 56) = arg_3;
}

// Probably: records a mutex to release when the callback returns.
void release_mutex_on_callback_return(int64 arg_1, int64 arg_2) {
    AT(uint64, arg_1, 32) = arg_2;
}

// Probably: records an event to set when the callback returns.
void set_event_on_callback_return(int64 arg_1, int64 arg_2) {
    AT(uint64, arg_1, 40) = arg_2;
}

// Probably: records a library to free when the callback returns.
void free_library_on_callback_return(int64 arg_1, int64 arg_2) {
    AT(uint64, arg_1, 48) = arg_2;
}

// Allocates an 8-byte pool or cleanup group object.
int64 create_thread_pool_object(void) {
    return calloc(1u, 8u);
}

// Cancels or waits for all jobs of a cleanup group.
void close_cleanup_group_members(int64 *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1, value_4, value_5, value_6, value_7;
    uint32 value_2;
    int64 *pointer_2;
    void (*value_3)(int64 *, int64, int64, uint64);
    int64 *pointer_3;
    int64 *pointer_4;

    value_1 = *pointer_1;
    if (*pointer_1) {
        value_2 = arg_1;
        pointer_2 = pointer_1;
        do {
            if (value_2 && AT(uint32, value_1, 24)) {
                value_3 = *(void (**)(int64 *, int64, int64, uint64))(value_1 + 64);
                if (value_3)
                    value_3(pointer_1, arg_1, arg_2, AT(uint64, value_1, 8));
            }
            AT(uint8, value_1, 20) = 0;
            value_4 = windows_threads_long_3e1b40;
            if (windows_threads_long_3e1b40) {
                pointer_3 = &windows_threads_long_3e1b40;
                if (windows_threads_long_3e1b40 == value_1) {
                LABEL_12:
                    *pointer_3 = AT(uint64, value_1, 56);
                } else {
                    while (1) {
                        value_5 = value_4;
                        value_4 = AT(uint64, value_4, 56);
                        if (!value_4)
                            break;
                        if (value_4 == value_1) {
                            pointer_3 = (int64 *)(value_5 + 56);
                            goto LABEL_12;
                        }
                    }
                }
            }
            AT(uint8, value_1, 21) = 0;
            arg_1 = value_2;
            wait_for_pool_callbacks(value_1, value_2);
            pointer_4 = *(int64 **)(value_1 + 40);
            if (pointer_4) {
                value_6 = *pointer_4;
                if (*pointer_4) {
                    if (value_6 == value_1) {
                    LABEL_19:
                        *pointer_4 = AT(uint64, value_1, 48);
                    } else {
                        while (1) {
                            value_7 = value_6;
                            value_6 = AT(uint64, value_6, 48);
                            if (!value_6)
                                break;
                            if (value_6 == value_1) {
                                pointer_4 = (int64 *)(value_7 + 48);
                                goto LABEL_19;
                            }
                        }
                    }
                }
                AT(uint64, value_1, 40) = 0;
            }
            pointer_1 = (int64 *)value_1;
            disarm_timer_if_listed();
            value_1 = *pointer_2;
        } while (*pointer_2);
    }
}

// Frees a pool or cleanup group object.
int64 close_thread_pool_object(void) {
    return free();
}

// Probably: returns a fixed placeholder object.
void *get_default_pool_handle(void) {
    return &windows_threads_data_3e1b51;
}

// Accepts a thread pool setting and does nothing.
void skip_pool_setting(void) {
    ;
}

// Stub that returns true.
int64 return_true_pool_stub(void) {
    return 1;
}

// Queues a function with its context to a worker thread.
int64 queue_user_work_item(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int64 value_2;

    value_1 = 0;
    value_2 = ((int64 (*)(int64, int64, uint64, int64))inside_d9f46)(arg_1, arg_2, 0, 1);
    if (value_2) {
        AT(uint8, value_2, 20) = 1;
        ((void (*)(int64, uint64))inside_da015)(value_2, 0);
        return 1;
    }
    return value_1;
}

// Creates and arms a timer queue timer.
int64 create_queue_timer(int64 *pointer_1, int64 arg_1, int64 *pointer_2, int64 arg_2, int arg_3, char arg_4) {
    int64 value_1, value_2;

    if (pointer_1 && arg_1 && (value_1 = ((int64 (*)(int64 *, int64, uint64, int64))inside_d9f46)(pointer_2, arg_2, 0, 2)) != 0) {
        value_2 = value_1;
        AT(uint64, value_1, 96) = arg_1;
        AT(uint8, value_1, 88) = arg_3 != -1;
        AT(uint32, value_1, 84) = arg_3;
        AT(uint32, value_1, 80) = arg_3 + get_mod_tick_count();
        AT(uint8, value_2, 22) = (arg_4 & 8) != 0;
        *pointer_1 = value_2;
        if (!AT(uint8, value_2, 21)) {
            AT(uint64, value_2, 56) = windows_threads_long_3e1b40;
            windows_threads_long_3e1b40 = value_2;
            AT(uint8, value_2, 21) = 1;
        }
        start_pool_worker();
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
}

// Disarms and releases a timer or wait job.
int64 delete_queue_timer(int64 arg_1) {
    BOOL value_1;
    int64 value_2, value_3, savedregs;
    int value_4, value_5;
    int64 *pointer_1;

    savedregs = (int64)&savedregs;
    value_1 = 0;
    if (arg_1) {
        value_2 = windows_threads_long_3e1b40;
        if (windows_threads_long_3e1b40) {
            if (windows_threads_long_3e1b40 == arg_1) {
                pointer_1 = &windows_threads_long_3e1b40;
            LABEL_9:
                *pointer_1 = AT(uint64, arg_1, 56);
            } else {
                while (1) {
                    value_3 = value_2;
                    value_2 = AT(uint64, value_2, 56);
                    if (!value_2)
                        break;
                    if (value_2 == arg_1) {
                        pointer_1 = (int64 *)(value_3 + 56);
                        goto LABEL_9;
                    }
                }
            }
        }
        AT(uint8, arg_1, 21) = 0;
        cancel_queued_jobs(arg_1);
        AT(uint64, arg_1, 104) = 0;
        if (AT(uint32, arg_1, 24)) {
            disarm_timer_if_listed();
            value_4 = 997;
        } else {
            value_5 = AT(uint32, arg_1, 28);
            disarm_timer_if_listed();
            value_1 = value_5 == 0;
            value_4 = 997;
            if (!value_5)
                value_4 = 0;
        }
    } else {
        value_4 = 6;
    }
    *(uint32 *)(get_current_thread_block() + 7820) = value_4;
    return value_1;
}

// Arms a callback that fires when a handle is signaled or times out.
int64 register_wait_for_object(char *text_1, void *pointer_1, char *text_2, void *pointer_2, int64 arg_1, int64 arg_2) {
    int value_1, value_2;
    int64 value_3, value_4;
    int128 wide_1, wide_2;
    char a5a;
    void *pointer_3;
    uint64 buffer_1[3];

    buffer_1[0] = 3;
    buffer_1[1] = 0;
    pointer_3 = &windows_threads_data_3e1b58;
    if (pointer_1)
        pointer_3 = pointer_1;
    buffer_1[2] = pointer_3;
    wide_1 = 0;
    wide_2 = 0;
    if (text_1 && (value_1 = arg_2, value_2 = arg_1,
                   (value_3 = ((int64 (*)(char *, void *, uint64 *, int64))inside_d9f46)(text_2, pointer_2, buffer_1, 2)) != 0)) {
        value_4 = value_3;
        AT(uint32, value_3, 80) = value_2 + get_mod_tick_count();
        AT(uint32, value_4, 84) = value_1;
        AT(uint8, value_4, 22) = (a5a & 8) != 0;
        *(uint64 *)text_1 = value_4;
        if (!AT(uint8, value_4, 21)) {
            AT(uint64, value_4, 56) = windows_threads_long_3e1b40;
            windows_threads_long_3e1b40 = value_4;
            AT(uint8, value_4, 21) = 1;
        }
        start_pool_worker();
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
}

// Sets a new due time and period for a timer.
int64 change_queue_timer(int64 arg_1, int64 arg_2, int arg_3, int arg_4) {
    if (arg_2) {
        AT(uint32, arg_2, 80) = arg_3 + get_mod_tick_count();
        AT(uint32, arg_2, 84) = arg_4;
        if (!AT(uint8, arg_2, 21)) {
            AT(uint64, arg_2, 56) = *((uint64 *)&windows_threads_long_3e1b38 + 1);
            *((uint64 *)&windows_threads_long_3e1b38 + 1) = arg_2;
            AT(uint8, arg_2, 21) = 1;
        }
        start_pool_worker();
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
}

extern _UNKNOWN inside_dabf6;

// Passes its arguments on to the job deletion. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
void unregister_wait_thunk(int64 arg_1, int64 arg_2, int64 arg_3) {
    continue_at(inside_dabf6);
}

// Deletes all timers of a queue and signals the event.
int64 delete_timer_queue(int64 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2, savedregs;
    int64 *pointer_2;

    savedregs = (int64)&savedregs;
    if (pointer_1) {
        value_1 = *pointer_1;
        if (value_1) {
            do {
                pointer_2 = *(int64 **)(value_1 + 40);
                if (pointer_2) {
                    arg_3 = *pointer_2;
                    if (*pointer_2) {
                        if (arg_3 == value_1) {
                        LABEL_9:
                            arg_3 = AT(uint64, value_1, 48);
                            *pointer_2 = arg_3;
                        } else {
                            while (1) {
                                value_2 = arg_3;
                                arg_3 = AT(uint64, arg_3, 48);
                                if (!arg_3)
                                    break;
                                if (arg_3 == value_1) {
                                    pointer_2 = (int64 *)(value_2 + 48);
                                    goto LABEL_9;
                                }
                            }
                        }
                    }
                    AT(uint64, value_1, 40) = 0;
                }
                ((void (*)(int64, uint64, int64, int64))windows_threads_data_dabf6)(value_1, 0, arg_2, arg_3);
                value_1 = *pointer_1;
            } while (*pointer_1);
        }
        free();
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
}

// Returns the thread record behind a handle, including the current one.
int64 get_thread_from_handle(int64 arg_1) {
    uint32 *up_thread_object;

    up_thread_object = look_up_thread_object(arg_1);
    if (arg_1 == -2)
        return get_current_thread_block();
    if (up_thread_object)
        return *((uint64 *)up_thread_object + 3);
    return 0;
}

// Looks up a handle and accepts only thread objects.
uint32 *look_up_thread_object(uint64 arg_1) {
    uint64 value_1;
    int value_2;
    uint32 *pointer_1;
    uint32 *result;

    value_1 = arg_1 - 256;
    value_2 = (arg_1 & 3) != 0 ? -1 : (arg_1 - 256) >> 2;
    if (arg_1 < 0x100)
        value_2 = -1;
    if (value_1 >= 0x400)
        value_2 = -1;
    if (value_2 >= 0) {
        pointer_1 = (uint32 *)data_3e3860[value_2];
        if (pointer_1)
            return check_thread_object_tag(arg_1, 0xFFFFFFFFLL, value_1, pointer_1);
    }
    empty_thread_lookup_stub();
    return result;
}

// Returns the object if it carries the thread tag.
uint32 *check_thread_object_tag(int64 arg_1, int64 arg_2, int64 arg_3, uint32 *pointer_1) {
    uint32 *result;

    result = 0;
    if (*pointer_1 == 1448083460)
        return pointer_1;
    return result;
}

// Does nothing.
void empty_thread_lookup_stub(void) {
    ;
}

// Returns the table of thread functions.
char **get_synchronization_export_table(void) {
    return &windows_threads_pointer_1f8c20;
}

// Forwards to the timer setting routine.
int64 PC_CALL SetWaitableTimerEx(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())forward_set_timer)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Returns the entry count of a lock free list.
int64 QueryDepthSList(int64 arg_1, int64 arg_2, int64 arg_3, uint16 *pointer_1) {
    return *pointer_1;
}

// Takes the lock only if it is free.
char TryAcquireSRWLockExclusive(int64 arg_1, int64 arg_2, int64 arg_3, uint64 *pointer_1) {
    if (*pointer_1)
        return 0;
    *pointer_1 = 1;
    return 1;
}

// Adds a reader unless a writer holds the lock.
char TryAcquireSRWLockShared(int64 arg_1, int64 arg_2, int64 arg_3, uint64 *pointer_1) {
    if ((*pointer_1 & 1) != 0)
        return 0;
    *pointer_1 += 2LL;
    return 1;
}

// Waits for one handle with a timeout.
int64 WaitForSingleObject(const char *text_1, uint32 arg_1) {
    int value_1, value_4;
    uint32 value_2, value_5;
    int64 value_3, value_6, value_7, savedregs;
    char waitable_object, block_thread;

    // Never set in the original either: leftovers of the registers.
    value_6 = 0;
    value_7 = 0;
    savedregs = (int64)&savedregs;
    value_1 = ((uint8)text_1 & 3) != 0 ? -1 : (uint64)(text_1 - 256) >> 2;
    value_2 = -1;
    if ((uint64)text_1 < 0x100)
        value_1 = -1;
    if ((uint64)(text_1 - 256) >= 0x400)
        value_1 = -1;
    if (value_1 >= 0 && (value_3 = data_3e3860[value_1]) != 0) {
        if (*(uint32 *)value_3 == 1448083459 && AT(uint8, value_3, 25) && !AT(uint8, value_3, 26) &&
            (value_4 = AT(uint32, value_3, 28), value_5 = value_4 - get_mod_tick_count(), (int)value_5 > 0) && value_5 < arg_1) {
            block_thread = block_thread_until_ready(try_take_waitable_object, value_3, value_5);
            value_2 = 0;
            if (block_thread)
                return value_2;
            AT(uint32, value_3, 28) = get_mod_tick_count();
            waitable_object = try_take_waitable_object(value_3, value_3, value_6, value_7);
        } else {
            if (!arg_1)
                throttle_busy_polling_thread();
            waitable_object = wait_until_condition_true(try_take_waitable_object, value_3, arg_1);
        }
        value_2 = 258;
        if (waitable_object)
            return 0;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
    }
    return value_2;
}

// Tests and claims an event, mutex or other object by its type.
int64 try_take_waitable_object(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1;
    int64 value_2;
    int value_3;

    LOW8(value_1) = 1;
    switch (*(uint32 *)arg_1) {
    case 0x56500001:
        LOW8(value_1) = AT(uint8, arg_1, 25) != 0;
        if (!AT(uint8, arg_1, 24))
            AT(uint8, arg_1, 25) = 0;
        break;
    case 0x56500002:
        value_2 = AT(uint64, arg_1, 24);
        if (value_2 && value_2 != get_current_thread_block())
            goto LABEL_16;
        AT(uint64, arg_1, 24) = get_current_thread_block();
        ++AT(uint32, arg_1, 32);
        break;
    case 0x56500003:
        if (AT(uint8, arg_1, 25)) {
            if ((int)(get_mod_tick_count() - AT(uint32, arg_1, 28)) >= 0) {
                AT(uint8, arg_1, 26) = 1;
                value_1 = AT(uint32, arg_1, 32);
                AT(uint8, arg_1, 25) = value_1 != 0;
                if (value_1)
                    AT(uint32, arg_1, 28) += value_1 * (((uint32)get_mod_tick_count() - AT(uint32, arg_1, 28)) / AT(uint32, arg_1, 32) + 1);
            }
        }
        LOW8(value_1) = AT(uint8, arg_1, 26) != 0;
        if (!AT(uint8, arg_1, 24))
            AT(uint8, arg_1, 26) = 0;
        break;
    case 0x56500004:
        LOW8(value_1) = *(uint8 *)(AT(uint64, arg_1, 24) + 7837LL) != 0;
        break;
    case 0x5650000A:
        value_3 = AT(uint32, arg_1, 24);
        if (value_3 <= 0)
        LABEL_16:
            value_1 = 0;
        else
            AT(uint32, arg_1, 24) = value_3 - 1;
        break;
    default:
        return value_1;
    }
    return value_1;
}

// Waits for any or all of up to 64 handles.
int64 WaitForMultipleObjects(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, result, value_4, savedregs;
    uint64 value_2;
    int value_3, value_5;
    char wait;
    bool value_6;
    uint32 value_7;

    savedregs = (int64)&savedregs;
    if ((uint32)(arg_1 - 1) <= 0x3F && arg_2) {
        value_1 = 0;
        do {
            value_2 = *(uint64 *)(arg_2 + 8 * value_1);
            value_3 = (value_2 & 3) != 0 ? -1 : (value_2 - 256) >> 2;
            if (value_2 < 0x100)
                value_3 = -1;
            if (value_2 - 256 >= 0x400)
                value_3 = -1;
            if (value_3 < 0 || !data_3e3860[value_3]) {
                *(uint32 *)(get_current_thread_block() + 7820) = 6;
                return 0xFFFFFFFFLL;
            }
            ++value_1;
        } while ((uint32)arg_1 != value_1);
        value_4 = arg_2;
        value_5 = arg_1;
        value_6 = (uint32)arg_3 != 0;
        value_7 = 0;
        wait = wait_until_condition_true(poll_multiple_wait_objects, &value_4, (uint32)arg_4);
        result = 258;
        if (wait)
            return value_7;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0xFFFFFFFFLL;
    }
    return result;
}

// Checks whether the awaited objects are ready and claims them.
char poll_multiple_wait_objects(int64 arg_1) {
    int64 value_1, value_3, value_7;
    uint32 value_2;
    uint64 value_4, value_5;
    int value_6;
    char waitable_object, result;
    bool value_8;

    LOW8(value_1) = AT(uint8, arg_1, 12);
    if ((uint8)value_1)
        value_2 = AT(uint32, arg_1, 16);
    else
        value_2 = 0;
    if (value_2 >= AT(uint32, arg_1, 8)) {
    LABEL_19:
        result = 1;
        LOW32(value_3) = 0;
        if (!(uint8)value_1)
            return 0;
    } else {
        value_3 = value_2;
        while (1) {
            value_4 = *(uint64 *)(*(uint64 *)arg_1 + 8 * value_3);
            value_5 = value_4 - 256;
            value_6 = (value_4 & 3) != 0 ? -1 : (value_4 - 256) >> 2;
            if (value_4 < 0x100)
                value_6 = -1;
            if (value_5 >= 0x400)
                value_6 = -1;
            if (value_6 >= 0 && (value_7 = data_3e3860[value_6]) != 0) {
                waitable_object = try_take_waitable_object(value_7, value_5, value_4, value_1);
                LOW8(value_1) = AT(uint8, arg_1, 12);
                value_8 = (uint8)value_1 == 0;
                if (waitable_object && !(uint8)value_1) {
                    result = 1;
                    goto LABEL_22;
                }
            } else {
                value_8 = (uint8)value_1 == 0;
                waitable_object = 0;
            }
            if (!value_8 && !waitable_object)
                break;
            if (++value_3 >= (uint64)AT(uint32, arg_1, 8))
                goto LABEL_19;
        }
        result = 0;
    }
LABEL_22:
    AT(uint32, arg_1, 16) = value_3;
    return result;
}

extern _UNKNOWN inside_efdb6;

// Signals one object by type and then waits on another. Careful: it goes on inside of another function, and this
// C does not show what it hands over; the ELF uses the exact code.
int64 SignalObjectAndWait(uint64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1, value_2;
    int64 value_3;
    int *pointer_1;

    value_1 = (arg_1 & 3) != 0 ? -1 : (arg_1 - 256) >> 2;
    if (arg_1 < 0x100)
        value_1 = -1;
    if (arg_1 - 256 >= 0x400)
        value_1 = -1;
    if (value_1 < 0 || (pointer_1 = (int *)data_3e3860[value_1]) == 0) {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0xFFFFFFFFLL;
    }
    value_2 = *pointer_1;
    switch (value_2) {
    case 1448083466:
        value_3 = (uint32)ReleaseSemaphore(arg_1, 1, 0) != 0;
        break;
    case 1448083458:
        LOW32(value_3) = ReleaseMutex((const char *)arg_1);
        break;
    case 1448083457:
        LOW32(value_3) = SetEvent(arg_1);
        break;
    default:
        return 0xFFFFFFFFLL;
    }
    if ((uint32)value_3)
        continue_at(inside_efdb6);
    return 0xFFFFFFFFLL;
}

// Marks an event as signalled.
int64 SetEvent(int64 arg_1) {
    int value_1;
    int64 value_2;
    uint32 *up_event_object;

    up_event_object = look_up_event_object(arg_1);
    if (up_event_object) {
        *((uint8 *)up_event_object + 25) = 1;
        value_1 = 0;
    } else {
        value_1 = 6;
    }
    value_2 = up_event_object != 0;
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return value_2;
}

// Lowers the ownership count of a mutex held by this thread.
int64 ReleaseMutex(const char *text_1) {
    uint32 value_1;
    int value_2, value_3;
    int64 value_4, value_5;
    bool value_6;

    value_1 = 0;
    value_2 = ((uint8)text_1 & 3) != 0 ? -1 : (uint64)(text_1 - 256) >> 2;
    if ((uint64)text_1 < 0x100)
        value_2 = -1;
    if ((uint64)(text_1 - 256) >= 0x400)
        value_2 = -1;
    value_3 = 6;
    if (value_2 >= 0 && (value_4 = data_3e3860[value_2]) != 0 && *(uint32 *)value_4 == 1448083458 &&
        (value_5 = AT(uint64, value_4, 24), value_3 = 288, value_5 == get_current_thread_block())) {
        value_6 = (AT(uint32, value_4, 32))-- == 1;
        value_1 = 1;
        if (value_6)
            AT(uint64, value_4, 24) = 0;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = value_3;
    }
    return value_1;
}

// Adds to a semaphore count and returns the old one.
int64 ReleaseSemaphore(uint64 arg_1, int64 arg_2, uint32 *pointer_1) {
    int value_1, value_2, value_3;
    uint32 *pointer_2;
    uint32 *pointer_3;

    value_1 = (arg_1 & 3) != 0 ? -1 : (arg_1 - 256) >> 2;
    if (arg_1 < 0x100)
        value_1 = -1;
    if (arg_1 - 256 >= 0x400)
        value_1 = -1;
    if (value_1 < 0 || (pointer_2 = (uint32 *)data_3e3860[value_1]) == 0) {
    LABEL_16:
        value_3 = 6;
        goto LABEL_17;
    }
    pointer_3 = 0;
    if (*pointer_2 == 1448083466)
        pointer_3 = pointer_2;
    if ((int)arg_2 <= 0 || !pointer_3) {
        value_3 = 298;
        if ((int)arg_2 <= 0)
            value_3 = 87;
        if (pointer_3)
            goto LABEL_17;
        goto LABEL_16;
    }
    value_2 = pointer_3[6];
    if (pointer_3[7] - value_2 < (int)arg_2) {
        value_3 = 298;
    LABEL_17:
        *(uint32 *)(get_current_thread_block() + 7820) = value_3;
        return 0;
    }
    if (pointer_1) {
        *pointer_1 = value_2;
        value_2 = pointer_3[6];
    }
    pointer_3[6] = arg_2 + value_2;
    return 1;
}

// Looks up a handle and accepts only events.
uint32 *look_up_event_object(uint64 arg_1) {
    uint64 value_1;
    int value_2;
    uint32 *pointer_1;
    uint32 *result;

    value_1 = arg_1 - 256;
    value_2 = (arg_1 & 3) != 0 ? -1 : (arg_1 - 256) >> 2;
    if (arg_1 < 0x100)
        value_2 = -1;
    if (value_1 >= 0x400)
        value_2 = -1;
    if (value_2 >= 0) {
        pointer_1 = (uint32 *)data_3e3860[value_2];
        if (pointer_1)
            return check_event_object_tag(arg_1, 0xFFFFFFFFLL, value_1, pointer_1);
    }
    empty_event_lookup_stub();
    return result;
}

// Returns the object if it carries the event tag.
uint32 *check_event_object_tag(int64 arg_1, int64 arg_2, int64 arg_3, uint32 *pointer_1) {
    uint32 *result;

    result = 0;
    if (*pointer_1 == 1448083457)
        return pointer_1;
    return result;
}

// Does nothing.
void empty_event_lookup_stub(void) {
    ;
}

// Sets up a barrier for a thread count.
int64 InitializeSynchronizationBarrier(int64 arg_1, int64 arg_2) {
    if (!arg_1 || (int)arg_2 <= 0)
        return report_bad_barrier_setup();
    *(uint32 *)arg_1 = arg_2;
    AT(uint128, arg_1, 4) = 0;
    AT(uint128, arg_1, 16) = 0;
    return 1;
}

// Sets the bad parameter error.
int64 report_bad_barrier_setup(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Waits until all threads reach the barrier.
int64 EnterSynchronizationBarrier(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;
    int value_2;
    uint64 buffer_1[2];

    if (!arg_1) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    buffer_1[0] = arg_1;
    value_1 = AT(uint64, arg_1, 8);
    buffer_1[1] = value_1;
    value_2 = AT(uint32, arg_1, 4) + 1;
    AT(uint32, arg_1, 4) = value_2;
    if (value_2 < *(uint32 *)arg_1) {
        wait_until_condition_true(has_barrier_phase_changed, buffer_1, 0xFFFFFFFFLL);
        return 0;
    }
    AT(uint32, arg_1, 4) = 0;
    AT(uint64, arg_1, 8) = value_1 + 1;
    return 1;
}

// Tests whether the barrier moved to the next phase.
bool has_barrier_phase_changed(uint64 *pointer_1) {
    return *(uint64 *)(*pointer_1 + 8LL) != pointer_1[1];
}

// Accepts any valid barrier.
int64 DeleteSynchronizationBarrier(int64 arg_1) {
    int64 result;

    result = 1;
    if (!arg_1)
        return report_bad_barrier_delete();
    return result;
}

// Sets the bad parameter error.
int64 report_bad_barrier_delete(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Allocates a thread object and gives it a handle slot.
int64 create_thread_object(int64 arg_1, int64 arg_2) {
    int64 result, value_1;

    result = malloc(32);
    if (!result)
        return 0;
    AT(uint128, result, 8) = 0;
    AT(uint64, result, 24) = 0;
    *(uint64 *)result = 0x156500004LL;
    value_1 = 0;
    while (data_3e3860[value_1]) {
        if (++value_1 == 256) {
            free();
            return 0;
        }
    }
    data_3e3860[value_1] = result;
    return result;
}

// Creates a thread with its handle object, optionally suspended.
int64 CreateThread(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, uint32 *pointer_1) {
    char value_1;
    int64 thread_object, thread_object_2, mod_thread, value_2, result, value_3;
    uint64 handle;
    int value_4;
    uint64 *pointer_2;
    uint64 *pointer_3;

    value_1 = arg_5;
    thread_object = create_thread_object(arg_1, arg_2);
    if (!thread_object) {
        write_log_line_cc1cc(aCouldNotCreate_2);
    LABEL_19:
        *(uint32 *)(get_current_thread_block() + 7820) = 5;
        return 0;
    }
    thread_object_2 = thread_object;
    mod_thread = create_mod_thread(arg_3, arg_4, (uint8)(value_1 & 4) >> 2);
    if (!mod_thread) {
        handle = 0;
        write_log_line_cc1cc(aCouldNotCreate_2);
        value_3 = 256;
        pointer_3 = data_3e3860;
        while (*pointer_3 != thread_object_2) {
            value_3 += 4;
            ++pointer_3;
            if (value_3 == 1280)
                goto LABEL_16;
        }
        handle = value_3;
    LABEL_16:
        value_4 = 6;
        if ((uint8)release_handle_object(handle))
            value_4 = 0;
        *(uint32 *)(get_current_thread_block() + 7820) = value_4;
        goto LABEL_19;
    }
    AT(uint64, thread_object_2, 24) = mod_thread;
    AT(uint64, thread_object_2, 8) = mark_thread_object_closed;
    if (pointer_1)
        *pointer_1 = AT(uint32, mod_thread, 7816);
    value_2 = 256;
    pointer_2 = data_3e3860;
    result = 0;
    while (*pointer_2 != thread_object_2) {
        value_2 += 4;
        ++pointer_2;
        if (value_2 == 1280)
            return result;
    }
    return value_2;
}

// Probably: sets flags in the thread record of an object.
uint8 *mark_thread_object_closed(int64 arg_1) {
    uint8 *result;

    result = *(uint8 **)(arg_1 + 24);
    result[7838] = 1;
    if (result[7837])
        result[7836] = 0;
    return result;
}

// Returns the exit code of a thread or still active.
int64 GetExitCodeThread(int64 arg_1, int *pointer_1) {
    int64 value_1;
    int value_2;
    uint32 *up_thread_object;

    ((void (*)(int64, int *))inside_69860)(arg_1, pointer_1);
    up_thread_object = look_up_thread_object(arg_1);
    if (up_thread_object) {
        value_1 = *((uint64 *)up_thread_object + 3);
        if (AT(uint8, value_1, 7837))
            value_2 = AT(uint32, value_1, 7824);
        else
            value_2 = 259;
        *pointer_1 = value_2;
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
}

// Probably: runs a helper with an argument and returns the thread id.
int64 get_current_thread_id_after_call(int64 arg_1, uint32 arg_2) {
    ((void (*)(uint64))inside_69860)(arg_2);
    return *(uint32 *)(get_current_thread_block() + 7816);
}

// Returns the pseudo handle of this thread.
int64 GetCurrentThread(void) {
    return -2;
}

// Tests a field of the thread record.
int64 IsThreadAFiber(void) {
    return *(uint64 *)(get_current_thread_block() + 32) != 0;
}

// Stores the priority of a thread.
int64 SetThreadPriority(int64 arg_1, int arg_2) {
    int64 thread;

    thread = get_thread_from_handle(arg_1);
    if (thread) {
        AT(uint32, thread, 7828) = arg_2;
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
}

// Returns the stored thread priority.
int64 GetThreadPriority(int64 arg_1) {
    int64 thread;

    thread = get_thread_from_handle(arg_1);
    if (thread)
        return AT(uint32, thread, 7828);
    *(uint32 *)(get_current_thread_block() + 7820) = 6;
    return 0x7FFFFFFF;
}

// Returns the id of a thread handle.
int64 GetThreadId(int64 arg_1) {
    int64 thread;

    thread = get_thread_from_handle(arg_1);
    if (thread)
        return AT(uint32, thread, 7816);
    *(uint32 *)(get_current_thread_block() + 7820) = 6;
    return 0;
}

// Raises the suspend count of a thread.
int64 SuspendThread(int64 arg_1, int64 arg_2) {
    int64 thread;
    uint32 value_1;

    thread = get_thread_from_handle(arg_1);
    if (thread) {
        value_1 = AT(uint32, thread, 7832);
        AT(uint32, thread, 7832) = value_1 + 1;
        if (thread == get_current_thread_block())
            give_mods_frame_turn(0);
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return (uint32)-1;
    }
    return value_1;
}

// Lowers the suspend count of a thread.
int64 ResumeThread(int64 arg_1) {
    int64 thread, thread_2, result;

    thread = get_thread_from_handle(arg_1);
    if (thread) {
        thread_2 = thread;
        result = AT(uint32, thread, 7832);
        if ((uint32)result)
            AT(uint32, thread_2, 7832) = result - 1;
        else
            return 0;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0xFFFFFFFFLL;
    }
    return result;
}

// Marks another thread to end with an exit code.
int64 TerminateThread(const char *text_1, uint32 arg_1) {
    int64 thread, thread_2, result;
    int value_1;

    thread = get_thread_from_handle(text_1);
    if (!thread) {
        value_1 = 6;
    LABEL_8:
        *(uint32 *)(get_current_thread_block() + 7820) = value_1;
        return 0;
    }
    thread_2 = thread;
    if (thread == get_main_thread_block()) {
        value_1 = 5;
        goto LABEL_8;
    }
    if (thread_2 == get_current_thread_block()) {
        ((void (*)(uint64))inside_69860)(arg_1);
        if (arg_1)
            return block_thread_until_ready(return_zero_thread_stub, 0, arg_1);
        else
            return give_mods_frame_turn(0);
    } else {
        result = 1;
        if (!AT(uint8, thread_2, 7837)) {
            AT(uint32, thread_2, 7824) = arg_1;
            AT(uint8, thread_2, 7839) = 1;
        }
    }
    return result;
}

// Probably: returns zero.
int64 return_zero_thread_stub(void) {
    return 0;
}

// Probably: calls into the thread ending code and returns zero.
int64 run_thread_end_request(void) {
    ((void (*)(void))windows_kernel_data_f0aaa)();
    return 0;
}

// Yields to other threads.
int64 SwitchToThread(void) {
    return (uint8)give_mods_frame_turn(0);
}

// Creates or reopens a named event.
int64 create_event_object(int64 arg_1, int64 arg_2, int arg_3, uint16 *pointer_1) {
    int64 add_handle, add_handle_2, value_1, skip_object_name_prefix_2, value_2, value_4;
    uint64 malloc_2, malloc_3, malloc_4;
    bool value_3;
    int value_5;
    uint32 *object;
    uint64 *pointer_2;

    if (pointer_1) {
        if (*pointer_1) {
            object = (uint32 *)find_object_by_name(pointer_1);
            if (object) {
                if (*object == 1448083457) {
                    add_handle = add_handle_for_object(object);
                    if (add_handle) {
                        add_handle_2 = add_handle;
                        *(uint32 *)(get_current_thread_block() + 7820) = 183;
                        return add_handle_2;
                    }
                } else {
                    *(uint32 *)(get_current_thread_block() + 7820) = 6;
                }
                return 0;
            }
        }
    }
    malloc_2 = malloc(32);
    if (!malloc_2) {
    LABEL_12:
        *(uint32 *)(get_current_thread_block() + 7820) = 5;
        return 0;
    }
    malloc_3 = malloc_2;
    value_5 = arg_3;
    AT(uint128, malloc_2, 8) = 0;
    AT(uint64, malloc_2, 24) = 0;
    *(uint64 *)malloc_2 = 0x156500001LL;
    value_1 = 0;
    pointer_2 = data_3e3860;
    while (data_3e3860[value_1]) {
        if (++value_1 == 256) {
            free();
            goto LABEL_12;
        }
    }
    data_3e3860[value_1] = malloc_3;
    if (pointer_1) {
        if (*pointer_1) {
            skip_object_name_prefix_2 = skip_object_name_prefix(pointer_1);
            value_2 = 0;
            do {
                value_3 = AT(uint16, skip_object_name_prefix_2, value_2) == 0;
                value_2 += 2;
            } while (!value_3);
            malloc_4 = malloc(value_2);
            AT(uint64, malloc_3, 16) = malloc_4;
            if (malloc_4) {
                skip_object_name_prefix(pointer_1);
                memcpy_import();
            }
        }
    }
    AT(uint8, malloc_3, 24) = (uint32)arg_2 != 0;
    AT(uint8, malloc_3, 25) = value_5 != 0;
    *(uint32 *)(get_current_thread_block() + 7820) = 0;
    value_4 = 256;
    add_handle_2 = 0;
    while (*pointer_2 != malloc_3) {
        value_4 += 4;
        ++pointer_2;
        if (value_4 == 1280)
            return add_handle_2;
    }
    return value_4;
}

// Opens a new handle to a named object of the wanted type.
int64 open_object_by_name(int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1;
    int64 savedregs;
    uint32 *object;

    savedregs = (int64)&savedregs;
    if (arg_3) {
        object = (uint32 *)find_object_by_name(arg_3);
        if (object) {
            value_1 = 6;
            if (*object == 1448083457)
                return add_handle_for_object(object);
        } else {
            value_1 = 2;
        }
    } else {
        value_1 = 87;
    }
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return 0;
}

// Creates or reopens a named mutex.
int64 create_mutex_object(int64 arg_1, int arg_2, uint16 *pointer_1) {
    int64 add_handle, add_handle_2, value_1, skip_object_name_prefix_2, value_2, value_4;
    uint64 malloc_2, malloc_3, malloc_4;
    bool value_3;
    uint32 *object;
    uint64 *pointer_2;

    if (pointer_1) {
        if (*pointer_1) {
            object = (uint32 *)find_object_by_name(pointer_1);
            if (object) {
                if (*object == 1448083458) {
                    add_handle = add_handle_for_object(object);
                    if (add_handle) {
                        add_handle_2 = add_handle;
                        *(uint32 *)(get_current_thread_block() + 7820) = 183;
                        return add_handle_2;
                    }
                } else {
                    *(uint32 *)(get_current_thread_block() + 7820) = 6;
                }
                return 0;
            }
        }
    }
    malloc_2 = malloc(40);
    if (!malloc_2) {
    LABEL_12:
        *(uint32 *)(get_current_thread_block() + 7820) = 5;
        return 0;
    }
    malloc_3 = malloc_2;
    AT(uint128, malloc_2, 24) = 0;
    AT(uint128, malloc_2, 8) = 0;
    *(uint64 *)malloc_2 = 0x156500002LL;
    value_1 = 0;
    pointer_2 = data_3e3860;
    while (data_3e3860[value_1]) {
        if (++value_1 == 256) {
            free();
            goto LABEL_12;
        }
    }
    data_3e3860[value_1] = malloc_3;
    if (pointer_1) {
        if (*pointer_1) {
            skip_object_name_prefix_2 = skip_object_name_prefix(pointer_1);
            value_2 = 0;
            do {
                value_3 = AT(uint16, skip_object_name_prefix_2, value_2) == 0;
                value_2 += 2;
            } while (!value_3);
            malloc_4 = malloc(value_2);
            AT(uint64, malloc_3, 16) = malloc_4;
            if (malloc_4) {
                skip_object_name_prefix(pointer_1);
                memcpy_import();
            }
        }
    }
    if (arg_2) {
        AT(uint64, malloc_3, 24) = get_current_thread_block();
        AT(uint32, malloc_3, 32) = 1;
    }
    *(uint32 *)(get_current_thread_block() + 7820) = 0;
    value_4 = 256;
    add_handle_2 = 0;
    while (*pointer_2 != malloc_3) {
        value_4 += 4;
        ++pointer_2;
        if (value_4 == 1280)
            return add_handle_2;
    }
    return value_4;
}

// Clears the signalled state of an event.
int64 ResetEvent(int64 arg_1) {
    int value_1;
    int64 value_2;
    uint32 *up_event_object;

    up_event_object = look_up_event_object(arg_1);
    if (up_event_object) {
        *((uint8 *)up_event_object + 25) = 0;
        value_1 = 0;
    } else {
        value_1 = 6;
    }
    value_2 = up_event_object != 0;
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return value_2;
}

// Converts the name and creates a mutex.
int64 CreateMutexA(int64 arg_1, uint32 arg_2, int64 arg_3) {
    uint16 *pointer_1;
    uint8 malloc_2[520];
    uint16 *pointer_2;

    pointer_1 = 0;
    if (arg_3) {
        arg_1 = 65001;
        if ((int)convert_utf8_to_utf16(65001, 0, arg_3, -1, malloc_2, 260) > 0)
            pointer_1 = malloc_2;
    }
    pointer_2 = pointer_1;
    return create_mutex_object(arg_1, arg_2, pointer_1);
}

// Creates or reopens a named waitable timer.
int64 create_timer_object(int64 arg_1, uint16 *pointer_1, char arg_2) {
    int value_1;
    int64 add_handle, add_handle_2, value_2, skip_object_name_prefix_2, value_3, value_5, savedregs;
    uint64 malloc_2, malloc_3, malloc_4;
    bool value_4;
    uint16 *pointer_2;
    uint32 *object;
    uint64 *pointer_3;

    value_1 = arg_2 & 1;
    savedregs = (int64)&savedregs;
    pointer_2 = pointer_1;
    if (pointer_1) {
        if (*pointer_1) {
            object = (uint32 *)find_object_by_name(pointer_1);
            if (object) {
                if (*object == 1448083459) {
                    add_handle = add_handle_for_object(object);
                    if (add_handle) {
                        add_handle_2 = add_handle;
                        *(uint32 *)(get_current_thread_block() + 7820) = 183;
                        return add_handle_2;
                    }
                } else {
                    *(uint32 *)(get_current_thread_block() + 7820) = 6;
                }
                return 0;
            }
        }
    }
    malloc_2 = malloc(40);
    if (!malloc_2) {
    LABEL_12:
        *(uint32 *)(get_current_thread_block() + 7820) = 5;
        return 0;
    }
    malloc_3 = malloc_2;
    AT(uint128, malloc_2, 24) = 0;
    AT(uint128, malloc_2, 8) = 0;
    *(uint64 *)malloc_2 = 0x156500003LL;
    value_2 = 0;
    pointer_3 = data_3e3860;
    while (data_3e3860[value_2]) {
        if (++value_2 == 256) {
            free();
            goto LABEL_12;
        }
    }
    data_3e3860[value_2] = malloc_3;
    if (pointer_2) {
        if (*pointer_2) {
            skip_object_name_prefix_2 = skip_object_name_prefix(pointer_2);
            value_3 = 0;
            do {
                value_4 = AT(uint16, skip_object_name_prefix_2, value_3) == 0;
                value_3 += 2;
            } while (!value_4);
            malloc_4 = malloc(value_3);
            AT(uint64, malloc_3, 16) = malloc_4;
            if (malloc_4) {
                skip_object_name_prefix(pointer_2);
                memcpy_import();
            }
        }
    }
    AT(uint8, malloc_3, 24) = value_1 != 0;
    *(uint32 *)(get_current_thread_block() + 7820) = 0;
    value_5 = 256;
    add_handle_2 = 0;
    while (*pointer_3 != malloc_3) {
        value_5 += 4;
        ++pointer_3;
        if (value_5 == 1280)
            return add_handle_2;
    }
    return value_5;
}

// Sets due time and period of a timer.
int64 SetWaitableTimer(const char *text_1, int64 *pointer_1, int arg_1) {
    int64 up_timer_object, value_1, up_timer_object_2, value_2;
    int value_3, mod_tick_count;
    uint64 value_4;
    uint64 buffer_1[5];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!windows_threads_byte_3e4068) {
        windows_threads_long_3e4060 = (int64 (*)(uint64, uint64, uint64, uint64))find_builtin_windows_function(aGetsystemtimea);
        windows_threads_byte_3e4068 = 1;
    }
    up_timer_object = look_up_timer_object(text_1);
    up_timer_object_2 = up_timer_object;
    if (pointer_1 && arg_1 >= 0 && up_timer_object) {
        if (*pointer_1 <= 0) {
            value_2 = -*pointer_1;
        } else {
            windows_threads_long_3e4060(text_1, buffer_1, value_1, buffer_1);
            value_2 = *pointer_1 - buffer_1[0];
        }
        mod_tick_count = get_mod_tick_count();
        if (value_2 <= 0)
            LOW32(value_4) = 0;
        else
            value_4 = (value_2 + 9999) / 0x2710uLL;
        AT(uint32, up_timer_object_2, 28) = mod_tick_count + value_4;
        AT(uint16, up_timer_object_2, 25) = 1;
        AT(uint32, up_timer_object_2, 32) = arg_1;
        return 1;
    } else {
        value_3 = 87;
        if (!up_timer_object)
            value_3 = 6;
        *(uint32 *)(get_current_thread_block() + 7820) = value_3;
        return 0;
    }
}

// Looks up a handle and accepts only timers.
int64 look_up_timer_object(uint64 arg_1) {
    uint64 value_1;
    int value_2;
    int64 result;
    uint32 *pointer_1;

    value_1 = arg_1 - 256;
    value_2 = (arg_1 & 3) != 0 ? -1 : (arg_1 - 256) >> 2;
    if (arg_1 < 0x100)
        value_2 = -1;
    if (value_1 >= 0x400)
        value_2 = -1;
    if (value_2 >= 0) {
        pointer_1 = (uint32 *)data_3e3860[value_2];
        if (pointer_1)
            return (int64)check_timer_object_tag(arg_1, 0xFFFFFFFFLL, value_1, pointer_1);
    }
    empty_timer_lookup_stub();
    return result;
}

// Returns the object if it carries the timer tag.
uint32 *check_timer_object_tag(int64 arg_1, int64 arg_2, int64 arg_3, uint32 *pointer_1) {
    uint32 *result;

    result = 0;
    if (*pointer_1 == 1448083459)
        return pointer_1;
    return result;
}

// Does nothing.
void empty_timer_lookup_stub(void) {
    ;
}

// Passes three arguments to the timer setter.
int64 forward_set_timer(int64 arg_1, int64 arg_2, int64 arg_3) {
    return SetWaitableTimer((const char *)arg_1, (int64 *)arg_2, arg_3);
}

// Stops a waitable timer.
int64 CancelWaitableTimer(int64 arg_1) {
    int64 up_timer_object;
    int value_1;
    int64 value_2;

    up_timer_object = look_up_timer_object(arg_1);
    if (up_timer_object) {
        AT(uint8, up_timer_object, 25) = 0;
        value_1 = 0;
    } else {
        value_1 = 6;
    }
    value_2 = up_timer_object != 0;
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return value_2;
}

// Converts the name and creates a timer.
int64 CreateWaitableTimerA(int64 arg_1, uint32 arg_2, int64 arg_3) {
    uint8 *pointer_1;
    uint8 malloc_2[520];
    uint8 *pointer_2;

    pointer_1 = 0;
    if (arg_3) {
        arg_1 = 65001;
        if ((int)convert_utf8_to_utf16(65001, 0, arg_3, -1, malloc_2, 260) > 0)
            pointer_1 = malloc_2;
    }
    pointer_2 = pointer_1;
    return ((int64 (*)(int64, uint64, uint8 *))windows_threads_data_f0fdb)(arg_1, arg_2, pointer_1);
}

// Opens a named event. Careful: it goes on inside of another function, and this C does not show what it hands
// over; the ELF uses the exact code.
void OpenEventW(int64 arg_1, int64 arg_2, int64 arg_3) {
    continue_at(inside_f0d5b);
}

// Creates an event from flag bits, wide name.
int64 CreateEventExW(int64 arg_1, int64 arg_2, char arg_3) {
    return create_event_object(arg_1, arg_3 & 1, arg_3 & 2, (uint16 *)arg_2);
}

// Creates an event from flag bits, narrow name.
int64 CreateEventExA(int64 arg_1, int64 arg_2, char arg_3) {
    uint16 *pointer_1;
    uint8 malloc_2[520];
    uint16 *pointer_2;

    if (arg_2) {
        pointer_1 = 0;
        arg_1 = 65001;
        if ((int)convert_utf8_to_utf16(65001, 0, arg_2, -1, malloc_2, 260) > 0)
            pointer_1 = malloc_2;
    } else {
        pointer_1 = 0;
    }
    pointer_2 = pointer_1;
    return create_event_object(arg_1, arg_3 & 1, arg_3 & 2, pointer_1);
}

// Sets an event and resets it again.
int64 PulseEvent(int64 arg_1) {
    if (!SetEvent(arg_1))
        return 0;
    give_mods_frame_turn(0);
    return ResetEvent(arg_1);
}

// Creates a mutex from flag bits, wide name.
int64 CreateMutexExW(int64 arg_1, int64 arg_2, char arg_3) {
    return create_mutex_object(arg_1, arg_3 & 1, (uint16 *)arg_2);
}

// Creates a mutex from flag bits, narrow name.
int64 CreateMutexExA(int64 arg_1, int64 arg_2, char arg_3) {
    uint16 *pointer_1;
    uint8 malloc_2[520];
    uint16 *pointer_2;

    if (arg_2) {
        pointer_1 = 0;
        arg_1 = 65001;
        if ((int)convert_utf8_to_utf16(65001, 0, arg_2, -1, malloc_2, 260) > 0)
            pointer_1 = malloc_2;
    } else {
        pointer_1 = 0;
    }
    pointer_2 = pointer_1;
    return create_mutex_object(arg_1, arg_3 & 1, pointer_1);
}

// Opens a named mutex, wide name. Careful: it goes on inside of another function, and this C does not show what
// it hands over; the ELF uses the exact code.
void OpenMutexW(int64 arg_1, int64 arg_2, int64 arg_3) {
    continue_at(inside_f0d5b);
}

// Opens a named mutex, narrow name.
int64 OpenMutexA(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint8 *pointer_1;
    uint8 malloc_2[520];
    uint8 *pointer_2;

    pointer_1 = 0;
    if (arg_3 && (int)convert_utf8_to_utf16(65001, 0, arg_3, -1, malloc_2, 260) > 0)
        pointer_1 = malloc_2;
    pointer_2 = pointer_1;
    return ((int64 (*)(int64, uint8 *))inside_f0d5b)(1448083458, pointer_1);
}

// Creates or reopens a named semaphore.
int64 create_semaphore_object(int64 arg_1, int64 arg_2, int64 arg_3, uint16 *pointer_1) {
    int value_1;
    int64 add_handle, add_handle_2, value_2, skip_object_name_prefix_2, value_3, value_5;
    uint64 malloc_2, malloc_3, malloc_4;
    bool value_4;
    uint32 *object;
    uint64 *pointer_2;
    uint16 *pointer_3;

    if ((int)arg_2 > (int)arg_3 || (int)arg_2 < 0 || (value_1 = arg_3, (int)arg_3 <= 0)) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    if (pointer_1) {
        if (*pointer_1) {
            object = (uint32 *)find_object_by_name(pointer_1);
            if (object) {
                if (*object == 1448083466) {
                    add_handle = add_handle_for_object(object);
                    if (add_handle) {
                        add_handle_2 = add_handle;
                        *(uint32 *)(get_current_thread_block() + 7820) = 183;
                        return add_handle_2;
                    }
                } else {
                    *(uint32 *)(get_current_thread_block() + 7820) = 6;
                }
                return 0;
            }
        }
    }
    malloc_2 = malloc(32);
    if (!malloc_2) {
    LABEL_16:
        *(uint32 *)(get_current_thread_block() + 7820) = 5;
        return 0;
    }
    malloc_3 = malloc_2;
    AT(uint128, malloc_2, 8) = 0;
    AT(uint64, malloc_2, 24) = 0;
    *(uint64 *)malloc_2 = 0x15650000ALL;
    value_2 = 0;
    pointer_2 = data_3e3860;
    while (data_3e3860[value_2]) {
        if (++value_2 == 256) {
            free();
            goto LABEL_16;
        }
    }
    data_3e3860[value_2] = malloc_3;
    if (pointer_1) {
        if (*pointer_1) {
            pointer_3 = pointer_1;
            skip_object_name_prefix_2 = skip_object_name_prefix(pointer_1);
            value_3 = 0;
            do {
                value_4 = AT(uint16, skip_object_name_prefix_2, value_3) == 0;
                value_3 += 2;
            } while (!value_4);
            malloc_4 = malloc(value_3);
            AT(uint64, malloc_3, 16) = malloc_4;
            if (malloc_4) {
                skip_object_name_prefix(pointer_3);
                memcpy_import();
            }
        }
    }
    AT(uint32, malloc_3, 24) = arg_2;
    AT(uint32, malloc_3, 28) = value_1;
    *(uint32 *)(get_current_thread_block() + 7820) = 0;
    value_5 = 256;
    add_handle_2 = 0;
    while (*pointer_2 != malloc_3) {
        value_5 += 4;
        ++pointer_2;
        if (value_5 == 1280)
            return add_handle_2;
    }
    return value_5;
}

// Converts the name and creates a semaphore.
int64 CreateSemaphoreA(int64 arg_1, uint32 arg_2, uint32 arg_3, int64 arg_4) {
    uint16 *pointer_1;
    uint8 malloc_2[520];
    uint16 *pointer_2;

    pointer_1 = 0;
    if (arg_4) {
        arg_1 = 65001;
        if ((int)convert_utf8_to_utf16(65001, 0, arg_4, -1, malloc_2, 260) > 0)
            pointer_1 = malloc_2;
    }
    pointer_2 = pointer_1;
    return create_semaphore_object(arg_1, arg_2, arg_3, pointer_1);
}

// Forwards a wide name semaphore creation.
int64 CreateSemaphoreW(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return create_semaphore_object(arg_1, arg_2, arg_3, (uint16 *)arg_4);
}

// Opens a named semaphore, wide name. Careful: it goes on inside of another function, and this C does not show
// what it hands over; the ELF uses the exact code.
void OpenSemaphoreW(int64 arg_1, int64 arg_2, int64 arg_3) {
    continue_at(inside_f0d5b);
}

// Opens a named semaphore, narrow name.
int64 OpenSemaphoreA(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint8 *pointer_1;
    uint8 malloc_2[520];
    uint8 *pointer_2;

    pointer_1 = 0;
    if (arg_3 && (int)convert_utf8_to_utf16(65001, 0, arg_3, -1, malloc_2, 260) > 0)
        pointer_1 = malloc_2;
    pointer_2 = pointer_1;
    return ((int64 (*)(int64, uint8 *))inside_f0d5b)(1448083466, pointer_1);
}

// Waits until a value at an address changes or time runs out.
int64 WaitOnAddress(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4) {
    uint8 wait;
    int value_1;
    uint64 buffer_1[5];

    buffer_1[0] = arg_1;
    buffer_1[1] = arg_2;
    buffer_1[2] = arg_3;
    wait = wait_until_condition_true(has_address_value_changed, buffer_1, arg_4);
    value_1 = 1460;
    if (wait)
        value_1 = 0;
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return wait;
}

// Compares the watched value with the old one.
bool has_address_value_changed(uint64 *pointer_1) {
    return (uint32)strncasecmp() != 0;
}

// Does nothing because waiters poll.
void WakeByAddressSingle(void) {
    ;
}

// Does nothing because waiters poll.
void WakeByAddressAll(void) {
    ;
}

// Clears a list head.
void InitializeSListHead(uint128 *pointer_1) {
    *pointer_1 = 0;
}

// Empties the list and returns its first entry.
int64 InterlockedFlushSList(int64 arg_1) {
    int64 result;

    result = AT(uint64, arg_1, 8);
    *(uint128 *)arg_1 = 0;
    return result;
}

// Pushes one entry onto the list.
int64 InterlockedPushEntrySList(int64 arg_1, uint64 *pointer_1) {
    int64 result;

    result = AT(uint64, arg_1, 8);
    *pointer_1 = result;
    AT(uint64, arg_1, 8) = pointer_1;
    ++*(uint16 *)arg_1;
    return result;
}

// Pushes a chain of entries onto the list.
int64 InterlockedPushListSListEx(int64 arg_1, int64 arg_2, uint64 *pointer_1, int16 arg_3) {
    int64 result;

    result = AT(uint64, arg_1, 8);
    *pointer_1 = result;
    AT(uint64, arg_1, 8) = arg_2;
    *(uint16 *)arg_1 += arg_3;
    return result;
}

extern _UNKNOWN inside_f1848;

// Pops the first entry if there is one. Careful: it goes on inside of another function, and this C does not show
// what it hands over; the ELF uses the exact code.
int64 InterlockedPopEntrySList(int64 arg_1) {
    if (!AT(uint64, arg_1, 8))
        continue_at(inside_f1848);
    return (int64)remove_first_list_entry(arg_1);
}

// Unlinks the first entry and lowers the count. Careful: this C does not know where the original gets rax from;
// the ELF uses the exact code.
uint64 *remove_first_list_entry(int64 arg_1) {
    uint64 *result;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    AT(uint64, arg_1, 8) = *result;
    --*(uint16 *)arg_1;
    return result;
}

// Waits for the lock and takes it for writing.
int64 AcquireSRWLockExclusive(uint64 *pointer_1) {
    int64 result;

    result = wait_for_exclusive_lock(pointer_1);
    *pointer_1 = 1;
    return result;
}

// Waits until a lock is free, logging when waiting is impossible.
int64 wait_for_exclusive_lock(uint64 *pointer_1) {
    int64 result;

    result = wait_until_condition_true(is_lock_free, pointer_1, 0xFFFFFFFFLL);
    if (!(uint8)result) {
        if (*pointer_1)
            return write_log_line_cc1cc(aLockTakenWhere);
    }
    return result;
}

// Tests that a lock word is zero.
bool is_lock_free(uint64 *pointer_1) {
    return *pointer_1 == 0;
}

// Zeroes a lock word.
void InitializeSRWLock(uint64 *pointer_1) {
    *pointer_1 = 0;
}

// Zeroes a lock word to release it.
void ReleaseSRWLockExclusive(uint64 *pointer_1) {
    *pointer_1 = 0;
}

// Runs an initialisation callback once.
int64 InitOnceExecuteOnce(int64 *pointer_1, int64 (*pointer_2)(int64 *, uint64, int64, int64 *, uint64 *), int64 arg_1, uint64 *pointer_3) {
    int value_1, value_3;
    int64 value_2;
    uint64 buffer_1[6];

    buffer_1[0] = 0;
    ((int64 (*)())InitOnceBeginInitialize)(pointer_1, 0, &value_3);
    if (!value_3)
        return 1;
    value_1 = pointer_2(pointer_1, 0, arg_1, pointer_1, buffer_1);
    if (*pointer_1 == 1) {
        value_2 = 0;
        if (value_1)
            value_2 = buffer_1[0] | 2LL;
        *pointer_1 = value_2;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
    }
    if (pointer_3) {
        if (value_1)
            *pointer_3 = *pointer_1 & 0xFFFFFFFFFFFFFFFCLL;
    }
    return value_1 != 0;
}

// Claims a one time initialisation or returns its result.
int64 InitOnceBeginInitialize(int64 *pointer_1, char arg_1, uint32 *pointer_2, uint64 *pointer_3) {
    int64 value_1, result;

    value_1 = *pointer_1;
    if ((arg_1 & 3) == 0 && value_1 == 1) {
        wait_until_condition_true(is_init_once_settled, pointer_1, 0xFFFFFFFFLL);
        value_1 = *pointer_1;
    }
    if (pointer_2)
        *pointer_2 = (value_1 & 2) == 0;
    if ((value_1 & 2) != 0) {
        result = 1;
        if (pointer_3)
            *pointer_3 = value_1 & 0xFFFFFFFFFFFFFFFCLL;
    } else if ((arg_1 & 1) != 0) {
        *(uint32 *)(get_current_thread_block() + 7820) = 31;
        return 0;
    } else {
        *pointer_1 = 1;
        return 1;
    }
    return result;
}

// Stores the result and state of a one time initialisation.
int64 InitOnceComplete(int64 *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1, value_2;

    if (*pointer_1 != 1)
        return report_bad_init_once_completion();
    value_1 = arg_2 | 2;
    value_2 = 0;
    if ((arg_1 & 4) == 0)
        value_2 = value_1;
    *pointer_1 = value_2;
    return 1;
}

// Sets the bad parameter error.
int64 report_bad_init_once_completion(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Tests that initialisation is no longer pending.
bool is_init_once_settled(uint64 *pointer_1) {
    return *pointer_1 != 1;
}

// Converts the name and creates an event.
int64 CreateEventA(int64 arg_1, uint32 arg_2, uint32 arg_3, int64 arg_4) {
    uint16 *pointer_1;
    uint8 malloc_2[520];
    uint16 *pointer_2;

    pointer_1 = 0;
    if (arg_4) {
        arg_1 = 65001;
        if ((int)convert_utf8_to_utf16(65001, 0, arg_4, -1, malloc_2, 260) > 0)
            pointer_1 = malloc_2;
    }
    pointer_2 = pointer_1;
    return create_event_object(arg_1, arg_2, arg_3, pointer_1);
}

// Waits for writers and adds a reader.
int64 AcquireSRWLockShared(int64 *pointer_1) {
    int64 result, value_1;

    result = wait_until_condition_true(is_lock_without_writer, pointer_1, 0xFFFFFFFFLL);
    value_1 = *pointer_1;
    if (!(uint8)result) {
        result = *pointer_1 & 1;
        if ((value_1 & 1) != 0) {
            result = write_log_line_cc1cc(aLockTakenWhere);
            value_1 = *pointer_1;
        }
    }
    *pointer_1 = value_1 + 2;
    return result;
}

// Tests the writer bit of a lock.
bool is_lock_without_writer(uint64 *pointer_1) {
    return (*pointer_1 & 1LL) == 0;
}

// Removes one reader from a lock.
uint64 ReleaseSRWLockShared(uint64 *pointer_1) {
    uint64 result;

    result = *pointer_1;
    if (*pointer_1 >= 2) {
        result -= 2LL;
        *pointer_1 = result;
    }
    return result;
}

// Clears a critical section.
void InitializeCriticalSection(int64 arg_1) {
    *(uint64 *)arg_1 = 0;
    AT(uint32, arg_1, 8) = -1;
    AT(uint128, arg_1, 12) = 0;
    AT(uint128, arg_1, 24) = 0;
}

// Clears a critical section and returns success.
int64 InitializeCriticalSectionAndSpinCount(int64 arg_1) {
    *(uint64 *)arg_1 = 0;
    AT(uint32, arg_1, 8) = -1;
    AT(uint128, arg_1, 12) = 0;
    AT(uint128, arg_1, 24) = 0;
    return 1;
}

// Clears a critical section and returns success.
int64 InitializeCriticalSectionEx(int64 arg_1) {
    *(uint64 *)arg_1 = 0;
    AT(uint32, arg_1, 8) = -1;
    AT(uint128, arg_1, 12) = 0;
    AT(uint128, arg_1, 24) = 0;
    return 1;
}

// Takes a critical section, counting recursion.
int64 EnterCriticalSection(int64 arg_1) {
    int64 value_1, result;

    value_1 = AT(uint64, arg_1, 16);
    if (value_1 != *(uint32 *)(get_current_thread_block() + 7816)) {
        wait_for_exclusive_lock((uint64 *)(arg_1 + 16));
        AT(uint32, arg_1, 12) = 0;
    }
    result = *(uint32 *)(get_current_thread_block() + 7816);
    AT(uint64, arg_1, 16) = result;
    ++AT(uint32, arg_1, 12);
    return result;
}

// Takes a critical section only if free or owned.
int64 TryEnterCriticalSection(int64 arg_1) {
    int64 value_1, value_2, result;

    throttle_busy_polling_thread();
    value_1 = AT(uint64, arg_1, 16);
    if (!value_1 || (value_2 = *(uint32 *)(get_current_thread_block() + 7816), result = 0, value_1 == value_2)) {
        EnterCriticalSection(arg_1);
        return 1;
    }
    return result;
}

// Lowers the recursion count and releases at zero.
int64 LeaveCriticalSection(int64 arg_1) {
    int64 result;

    result = AT(uint32, arg_1, 12);
    AT(uint32, arg_1, 12) = result - 1;
    if ((int)result <= 1) {
        AT(uint64, arg_1, 16) = 0;
        AT(uint32, arg_1, 12) = 0;
    }
    return result;
}

// Clears a critical section.
void DeleteCriticalSection(int64 arg_1) {
    *(uint64 *)arg_1 = 0;
    AT(uint32, arg_1, 8) = -1;
    AT(uint128, arg_1, 12) = 0;
    AT(uint128, arg_1, 24) = 0;
}

// Raises the condition counter to wake waiters.
void WakeConditionVariable(uint64 *pointer_1) {
    ++*pointer_1;
}

// Releases a lock and waits for the condition counter.
int64 SleepConditionVariableSRW(uint64 *pointer_1, uint64 *pointer_2, int64 arg_1) {
    uint8 wait;
    int value_1;
    uint64 buffer_1[4];

    buffer_1[0] = pointer_1;
    buffer_1[1] = *pointer_1;
    *pointer_2 = 0;
    wait = wait_until_condition_true(has_condition_been_signalled, buffer_1, arg_1);
    wait_for_exclusive_lock(pointer_2);
    *pointer_2 = 1;
    value_1 = 1460;
    if (wait)
        value_1 = 0;
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return wait;
}

// Tests whether the condition counter moved.
bool has_condition_been_signalled(int64 arg_1) {
    return **(uint64 **)arg_1 != AT(uint64, arg_1, 8);
}

// Leaves a critical section and waits for the condition.
int64 SleepConditionVariableCS(uint64 *pointer_1, int64 arg_1, int64 arg_2) {
    int value_1, value_2;
    uint8 wait;
    uint64 buffer_1[4];

    buffer_1[0] = pointer_1;
    buffer_1[1] = *pointer_1;
    value_1 = AT(uint32, arg_1, 12);
    AT(uint32, arg_1, 12) = value_1 - 1;
    if (value_1 <= 1) {
        AT(uint64, arg_1, 16) = 0;
        AT(uint32, arg_1, 12) = 0;
    }
    wait = wait_until_condition_true(has_condition_been_signalled, buffer_1, arg_2);
    EnterCriticalSection(arg_1);
    value_2 = 1460;
    if (wait)
        value_2 = 0;
    *(uint32 *)(get_current_thread_block() + 7820) = value_2;
    return wait;
}

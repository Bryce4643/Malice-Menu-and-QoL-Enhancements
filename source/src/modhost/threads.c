// ============================================================================
//  Threads
//  The host's own threads.
//
//  In this file:
//    Threads                                      7
// ============================================================================

#include "functions.h"

// ============================================================================
//  Threads
// ============================================================================

// Forwards the second argument to a runtime helper with zero.
int64 lock_from_second_argument(int64 arg_1, int64 arg_2) {
    return create_script_routine(arg_2, 0);
}

// Forwards one argument to a runtime helper. Careful: this C does not know where the original gets xmm0_8 from;
// the ELF uses the exact code.
int64 forward_wait_helper(int64 arg_1) {
    double amount_1;
    int64 result;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    LOW8(result) = wait_in_script_routine(arg_1, amount_1);
    return result;
}

// Atomically exchanges two related fields of a record, ordering by their old values.
bool swap_shared_state_pair(int64 arg_1, int32 arg_2, int32 arg_3) {
    int32 value_1, value_3, value_4, value_5;
    int64 value_2;

    value_1 = AT(uint32, arg_1, 12);
    value_2 = AT(uint64, arg_1, 16);
    if (value_1 <= arg_3) {
        if (value_1 == atomic_compare_exchange((volatile int32 *)(value_2 + 16), arg_3, value_1)) {
            value_5 = AT(uint32, arg_1, 8);
            return value_5 == atomic_compare_exchange((volatile int32 *)(AT(uint64, arg_1, 16) + 12LL), arg_2, value_5);
        }
    } else {
        value_3 = AT(uint32, arg_1, 8);
        if (value_3 == atomic_compare_exchange((volatile int32 *)(value_2 + 12), arg_2, value_3)) {
            value_4 = AT(uint32, arg_1, 12);
            return value_4 == atomic_compare_exchange((volatile int32 *)(AT(uint64, arg_1, 16) + 16LL), arg_3, value_4);
        }
    }
    return 0;
}

// Exported wrapper that forwards two arguments to the lock helper.
int64 export_lock_wrapper(int64 arg_1, int64 arg_2) {
    return lock_from_second_argument(arg_1, arg_2);
}

// Exported wrapper around the wait helper.
int64 export_wait_wrapper(int64 arg_1) {
    close_draw_recording_list();
    return forward_wait_helper((uint32)arg_1);
}

// Waits the given milliseconds and tells whether the host should keep running. Careful: this C does not know
// where the original gets xmm0_8 from; the ELF uses the exact code.
int64 sleep_or_keep_waiting(int64 arg_1) {
    double amount_1;
    int64 result;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    LOW8(result) = wait_in_script_routine(arg_1, amount_1);
    return result;
}

// Yields once and tells whether the host should keep running.
int64 sleep_zero_and_check(void) {
    return sleep_or_keep_waiting(0);
}
